import functools
import hashlib
import os
import tempfile
from pathlib import Path

from dataclasses import dataclass
from types import ModuleType
from typing import Any, Dict, Optional, Tuple

from triton._C.libtriton import cpu, ir, llvm, passes, getenv_bool
from triton.backends.compiler import BaseBackend, GPUTarget, Language
from triton.runtime.build import _build
import triton.backends.cpu.driver as cpu_driver


def min_dot_size(target: GPUTarget):
    # Other architectures will only support 16,16,16
    return lambda lhsType, rhsType: (1, 1, 1)


VecLib = cpu.passes.ttcpuir.VecLib

# Elements per iteration are this many times vscale. For f32 this is LMUL=2,
# matching LLVM's default RISC-V autovectorization setting. Keep the policy
# explicit until a target-aware register-pressure cost model replaces it.
RVV_DEFAULT_MIN_ELEMENTS = 4
# LLVM defines AArch64 vscale in 128-bit quanta, so vector<[4]xf32> maps to one
# SVE Z register.  Keep this explicit and separately tunable from RVV even
# though both initial defaults are four.
SVE_DEFAULT_MIN_ELEMENTS = 4
Ukernels = cpu.passes.ttcpuir.Ukernels


def _enabled_target_features(features: str) -> set[str]:
    """Return explicitly enabled LLVM target features without their '+' prefix."""
    return {
        feature[1:] for item in features.split(",")
        if (feature := item.strip()).startswith("+")
    }


def scalable_vectorize_config(opt):
    """Return (minimum lanes per vscale, fold prefix masks), or None."""
    if opt.rvv_scalable and opt.sve_scalable:
        raise ValueError("rvv_scalable and sve_scalable are mutually exclusive")
    features = _enabled_target_features(opt.target_features)
    if opt.rvv_scalable:
        if not opt.target_triple.startswith("riscv") or "v" not in features:
            raise ValueError("rvv_scalable requires target_triple='riscv...' "
                             "and target_features containing '+v'")
        return (opt.rvv_scalable_min_elements or RVV_DEFAULT_MIN_ELEMENTS,
                opt.rvv_fold_prefix_mask)
    if opt.sve_scalable:
        if (not opt.target_triple.startswith(("aarch64", "arm64"))
                or not ({"sve", "sve2"} & features)):
            raise ValueError("sve_scalable requires target_triple='aarch64...' "
                             "and target_features containing '+sve' or '+sve2'")
        return (opt.sve_scalable_min_elements or SVE_DEFAULT_MIN_ELEMENTS,
                opt.sve_fold_prefix_mask)
    return None


def effective_codegen_target(opt, host_arch: str, host_features) -> tuple[str, set[str]]:
    """Do not leak host ISA choices into an explicitly cross-compiled target."""
    if not opt.target_triple:
        return host_arch, set(host_features)
    arch = opt.target_triple.split("-", 1)[0]
    return arch, _enabled_target_features(opt.target_features)


@dataclass(frozen=True)
class CPUOptions:
    # GPU-specific options are used in several places.
    # For now, we just provide dummy values.
    backend_name: str = "cpu"
    # These options provide compatibility with GPU kernel calls.
    # All of them are ignored.
    num_warps: int = 0
    num_stages: int = 0
    num_ctas: int = 0
    # Max number of threads to be used for a kernel call.
    # Zero value is used to utilize all available CPU cores.
    num_cpu_threads: int = 0
    cluster_dims: tuple = (1, 1, 1)
    extern_libs: dict = None
    debug: bool = False
    supported_fp8_dtypes: Tuple[str] = ("fp8e5", "fp8e5b16", "fp8e4nv")
    deprecated_fp8_dtypes: Tuple[str] = ()
    allowed_dot_input_precisions: Tuple[str] = ("ieee", "tf32", "tf32x3")
    deprecated_fp8_dot_operand_dtypes: Tuple[str, ...] = ()
    allow_fp8e4nv: bool = True
    allow_fp8e4b15: bool = True
    enable_fp_fusion: bool = True
    launch_cooperative_grid: bool = False
    max_num_imprecise_acc_default: int = 0
    enable_fast_math: bool = True
    vec_lib: Optional[str] = 'libsleef'
    # TODO: Try to enable it.
    sanitize_overflow: bool = False
    instrumentation_mode: str = ""

    # TODO: We may introduce CPU-specific options like # of cores.
    ukernels: str = None
    assume_in_bounds: bool = False
    # An empty triple preserves native-host behavior. Cross-codegen requires
    # the corresponding LLVM target to be present in the Triton build.
    target_triple: str = ""
    target_cpu: str = ""
    target_features: str = ""
    # Experimental VLEN-agnostic strip-mined RVV lowering.
    rvv_scalable: bool = False
    # Elements per iteration are rvv_scalable_min_elements * vscale.  Zero asks
    # for the default below rather than disabling anything; use rvv_scalable
    # for that.
    rvv_scalable_min_elements: int = 0
    # Mask conjuncts the analysis proves prefix-shaped fold into the RVV AVL
    # instead of a mask register. Set to False for the A/B control.
    rvv_fold_prefix_mask: bool = True
    # The TTIR transformation is shared with RVV; this option only selects it
    # for an AArch64 target whose feature set enables SVE.
    sve_scalable: bool = False
    sve_scalable_min_elements: int = 0
    # On SVE the same fold removes explicit lane-index/mask construction and
    # leaves the EVL to become a whilelo predicate.
    sve_fold_prefix_mask: bool = True

    def __post_init__(self):
        pass

    # Launch/GPU-only knobs that don't affect the generated x86 code; excluding
    # them from the cache key avoids redundant recompiles during autotuning.
    _RUNTIME_ONLY_FIELDS = frozenset({"num_warps", "num_stages", "num_ctas", "num_cpu_threads"})

    def hash(self):
        hash_dict = {k: v for k, v in self.__dict__.items() if k not in self._RUNTIME_ONLY_FIELDS}
        key = "_".join([f"{name}-{val}" for name, val in sorted(hash_dict.items())])
        return hashlib.sha256(key.encode("utf-8")).hexdigest()

    def get_vec_lib(self) -> VecLib:
        if self.vec_lib is None:
            return None
        # Parse enum from str here (instead of in parse_options()) because the options have to be JSON-serializable,
        # and pybind enums are not serializable.
        vec_lib = VecLib.__members__.get(self.vec_lib, None)
        if vec_lib is None:
            raise ValueError(
                f"Unexpected value for vec_lib: {self.vec_lib}, should be one of {{{', '.join(VecLib.__members__.keys())}}}"
            )
        return vec_lib

    def get_ukernels(self) -> Ukernels:
        raw_ukernels = os.getenv("TRITON_CPU_UKERNELS_LIB", self.ukernels)
        if raw_ukernels is None or raw_ukernels == "None":
            return None
        ukernels = Ukernels.__members__.get(raw_ukernels, None)
        if ukernels is None:
            raise ValueError(
                f"Unexpected value for ukernels: {raw_ukernels}, should be one of {{{', '.join(Ukernels.__members__.keys())}}}"
            )

        if ukernels == Ukernels.OneDNN and not cpu.onednn_available():
            import warnings
            # Warns on each compileation
            warnings.simplefilter('once', category=UserWarning)
            warnings.warn(
                "Warning! Triton build was made without OneDNN support. Check if \"CMAKE_PREFIX_PATH\" contains path to OneDNN during build. \n\t -------OneDNN will NOT be used-------",
                stacklevel=1)
            return None

        if ukernels == Ukernels.XSMM and not cpu.xsmm_available():
            import warnings
            # Warns on each compileation
            warnings.simplefilter('once', category=UserWarning)
            warnings.warn(
                "Warning! Triton build was made without XSMM support. Check if \"CMAKE_PREFIX_PATH\" contains path to XSMM during build. \n\t -------XSMM will NOT be used-------",
                stacklevel=1)
            return None

        return ukernels


class CPUBackend(BaseBackend):

    # Implements the generic BaseBackend.autotune_option_names hook: on CPU the
    # GPU parallelism knobs (num_warps/num_ctas/num_stages/maxnreg) are ignored,
    # and the only tunable launch option is the OpenMP thread count.
    autotune_option_names = ("num_cpu_threads", )

    @staticmethod
    def supports_target(target: GPUTarget):
        return target.backend == "cpu"

    def __init__(self, target: tuple) -> None:
        super().__init__(target)
        self.binary_ext = "so"
        self.cpu_arch = llvm.get_cpu_tripple().split("-")[0]
        self.cpu_name = llvm.get_cpu_name()
        self.cpu_features = llvm.get_cpu_features()
        if 'amx-tile' in self.cpu_features:
            if not cpu.enable_amx():
                import warnings
                warnings.warn("Warning! Couldn't enable AMX for the process. AMX optimizations are disabled.")
                self.cpu_features.discard('amx-tile')
                self.cpu_features.discard('amx-int8')
                self.cpu_features.discard('amx-fp16')
                self.cpu_features.discard('amx-bf16')

    def parse_options(self, opts) -> Any:
        args = {k: opts[k] for k in CPUOptions.__dataclass_fields__.keys() if k in opts}
        if "enable_fast_math" not in args:
            args["enable_fast_math"] = os.getenv("TRITON_CPU_FAST_MATH", "1") != "0"
        if "supported_fp8_dtypes" not in args:
            supported_fp8_dtypes = set(CPUOptions.supported_fp8_dtypes)
            args["supported_fp8_dtypes"] = tuple(sorted(supported_fp8_dtypes))
        if "assume_in_bounds" not in args:
            args["assume_in_bounds"] = getenv_bool("TRITON_CPU_ASSUME_IN_BOUNDS", False)
        return CPUOptions(**args)

    def pack_metadata(self, metadata):
        return metadata

    def get_codegen_implementation(self, options):
        codegen_fns = {"min_dot_size": min_dot_size(self.target)}
        return codegen_fns

    def get_module_map(self) -> Dict[str, ModuleType]:
        from triton.language.extra.cpu import libdevice
        return {"triton.language.extra.libdevice": libdevice}

    def load_dialects(self, ctx):
        cpu.load_dialects(ctx)

    @staticmethod
    def make_ttir(mod, metadata, opt):
        # This is the same as the Nvidia backend.
        pm = ir.pass_manager(mod.context)
        pm.enable_debug()
        passes.common.add_inliner(pm)
        passes.ttir.add_combine(pm)
        passes.common.add_canonicalizer(pm)
        passes.ttir.add_reorder_broadcast(pm)
        passes.common.add_cse(pm)
        passes.common.add_licm(pm)
        passes.common.add_symbol_dce(pm)
        pm.run(mod, "make_ttir")
        return mod

    @staticmethod
    def make_ttcir(mod, metadata, opt):
        # TTIR -> TTCIR
        pm = ir.pass_manager(mod.context)
        pm.enable_debug()
        # Strip-mining runs on clean TTIR, before any pass rewrites tensors:
        # it needs the whole block-sized computation visible at once.  It
        # silently leaves behind any function it cannot prove convertible, so
        # the fixed-width path below still handles everything else.
        if scalable_config := scalable_vectorize_config(opt):
            cpu.passes.ttcpuir.add_scalable_vectorize(pm, *scalable_config)
        cpu.passes.ttcpuir.add_scalarize(pm, True)
        cpu.passes.ttcpuir.add_convert_memory_ops(pm, True, opt.assume_in_bounds)
        cpu.passes.ttcpuir.add_convert_ptr_ops(pm)
        cpu.passes.ttcpuir.add_convert_elementwise_ops(pm)
        cpu.passes.ttcpuir.add_convert_elem_manip_ops(pm)
        cpu.passes.ttcpuir.add_convert_dot_op(pm)
        cpu.passes.ttcpuir.add_convert_histogram_op(pm)
        cpu.passes.ttcpuir.add_convert_reduction_op(pm, True, False)
        cpu.passes.ttcpuir.add_convert_scan_op(pm)
        cpu.passes.ttcpuir.add_convert_cf_ops(pm)
        cpu.passes.ttcpuir.add_convert_atomic_ops(pm)
        cpu.passes.ttcpuir.add_convert_debug_ops(pm)
        passes.common.add_cse(pm)
        passes.common.add_symbol_dce(pm)
        passes.common.add_canonicalizer(pm)
        pm.run(mod, "make_ttcir")
        metadata["cluster_dims"] = (opt.cluster_dims[0], opt.cluster_dims[1], opt.cluster_dims[2])
        return mod

    def make_tttcir(self, mod, metadata, opt):
        # TTCIR -> Target TTCIR
        pm = ir.pass_manager(mod.context)
        pm.enable_debug()
        target_arch, target_features = effective_codegen_target(
            opt, self.cpu_arch, self.cpu_features)
        cpu.passes.ttcpuir.add_triton_cpu_canonicalizer(pm)
        cpu.passes.ttcpuir.add_optimize_masks(pm)
        passes.common.add_canonicalizer(pm)
        if (ukernels := opt.get_ukernels()):
            # For further analysis simplification
            cpu.passes.ttcpuir.add_loop_invariant_code_motion(pm)
            cpu.passes.ttcpuir.add_convert_dot_to_ukernels(pm, ukernels)
            passes.common.add_canonicalizer(pm)
            passes.common.add_cse(pm)
        else:
            cpu.passes.ttcpuir.add_convert_dot_to_nanokernel(pm, ",".join(sorted(target_features)))
        convert_bf16_dot_product = ((target_arch == "aarch64" or target_arch == "armv8")
                                    and 'fp-armv8' in target_features and 'neon' in target_features)
        if convert_bf16_dot_product:
            use_horizontal_sum = os.getenv("TRITON_CPU_DOT_PROD_HORIZ_SUM", "1") == "1"
            cpu.passes.ttcpuir.add_convert_dot_product(pm, use_horizontal_sum)
        if 'amx-tile' in target_features:
            amx_int8 = 'amx-int8' in target_features
            # amx_fp16 = 'amx-fp16' in self.cpu_features
            # FP16 support is not in AMX dialect yet
            amx_fp16 = False
            amx_bf16 = 'amx-bf16' in target_features
            cpu.passes.ttcpuir.add_convert_dot_to_amx(pm, amx_int8, amx_fp16, amx_bf16)
        if 'avx512f' in target_features:
            cpu.passes.ttcpuir.add_convert_dot_to_fma(pm)
        cpu.passes.ttcpuir.add_convert_dot_generic(pm)
        promote_bf16_to_fp32 = target_arch == "x86_64" and "avx512bf16" not in target_features
        # We don't have any lowering for mixed precision matmuls, so always use casts for now
        convert_mixed_precision_matmul = True
        # We don't have math lib functions for FP8, FP16, BF16. Promote such operations to FP32.
        promote_lib_math_to_fp32 = True
        cpu.passes.ttcpuir.add_convert_unsupported_ops(pm, promote_bf16_to_fp32, convert_mixed_precision_matmul,
                                                       promote_lib_math_to_fp32)
        decompose_bf16_conv = target_arch == "x86_64" and "avx512bf16" not in target_features
        decompose_fp8_conv = True
        cpu.passes.ttcpuir.add_decompose_fp_conversions(pm, decompose_bf16_conv, decompose_fp8_conv)
        if os.getenv("TRITON_CPU_UNROLL_AND_REORDER_ELEMENTWISE_OPS", "0") == "1":
            cpu.passes.ttcpuir.add_unroll_and_reorder_elementwise_ops(pm, ",".join(sorted(target_features)))
        passes.common.add_cse(pm)
        passes.common.add_symbol_dce(pm)
        passes.common.add_canonicalizer(pm)
        pm.run(mod, "make_tttcir")
        return mod

    def make_llir(self, src, metadata, options):
        # warp-specialization mutates num_warps
        num_warp_groups = src.get_int_attr("triton_gpu.num-warp-groups-per-cta")
        if num_warp_groups is not None:
            metadata["num_warps"] *= num_warp_groups
        metadata["threads_per_warp"] = 1
        mod = src
        _, target_features = effective_codegen_target(
            options, self.cpu_arch, self.cpu_features)
        # TritonCPU -> LLVM-IR (MLIR)
        pm = ir.pass_manager(mod.context)
        pm.enable_debug()
        if options.get_ukernels() == Ukernels.OneDNN:
            cpu.passes.ttcpuir.add_ukernels_to_onednn_llvmir(pm)
        if options.get_ukernels() == Ukernels.XSMM:
            cpu.passes.ttcpuir.add_ukernels_to_xsmm_llvmir(pm)
        cpu.passes.ttcpuir.add_lower_vector_multi_dim(pm)
        cpu.passes.ttcpuir.add_expand_strided_metadata(pm)
        cpu.passes.ttcpuir.add_vector_to_scf(pm, True, 1, False)
        cpu.passes.ttcpuir.add_lower_affine(pm)
        passes.convert.add_scf_to_cf(pm)
        passes.convert.add_index_to_llvmir(pm)
        cpu.passes.ttcpuir.add_func_op_to_llvmir(pm)
        cpu.passes.ttcpuir.add_program_id_to_llvmir(pm)
        cpu.passes.ttcpuir.add_memory_op_to_llvmir(pm)
        cpu.passes.ttcpuir.add_atomic_ops_to_llvmir(pm)
        cpu.passes.ttcpuir.add_debug_ops_to_llvmir(pm)

        vec_lib_requirements = {
            VecLib.libsleef: {"neon", "sse", "avx"},
            VecLib.libmvec: {"avx512f"},
        }
        if (vec_lib := options.get_vec_lib()) and vec_lib_requirements[vec_lib] & target_features:
            cpu.passes.ttcpuir.add_math_to_vec_lib(pm, vec_lib, target_features)

        passes.convert.add_math_to_llvmir(pm)
        cpu.passes.ttcpuir.add_math_to_libm(pm)
        use_x86_vector_lowering = (not options.target_triple
                                   or options.target_triple.startswith(
                                       ("x86", "i386")))
        cpu.passes.ttcpuir.add_vector_to_llvmir(pm, options.enable_fast_math,
                                                 use_x86_vector_lowering)
        cpu.passes.ttcpuir.add_memref_to_llvmir(pm)
        passes.convert.add_reconcile_unrealized_casts(pm)
        passes.convert.add_arith_to_llvmir(pm)
        # passes.convert.add_cf_to_llvmir(pm)
        cpu.passes.ttcpuir.add_func_to_llvmir(pm)
        cpu.passes.ttcpuir.add_ub_to_llvmir(pm)
        passes.common.add_canonicalizer(pm)
        passes.common.add_cse(pm)
        passes.common.add_symbol_dce(pm)
        if os.environ.get("TRITON_DISABLE_LINE_INFO", "0") == "0":
            passes.llvmir.add_di_scope(pm)
        pm.run(mod, "make_llir")

        # Find kernel fn
        kernel_names = cpu.find_kernel_names(mod)
        assert len(kernel_names) == 1, f"expected exactly 1 kernel in a module, got {kernel_names}"

        # LLVM-IR (MLIR) -> LLVM-IR (LLVM)
        llvm.init_targets()
        context = llvm.context()
        llvm_mod = llvm.to_module(mod, context)
        if llvm_mod is None:
            raise RuntimeError("Failed to convert to LLVM IR")
        if options.target_triple:
            llvm.set_target(llvm_mod, options.target_triple, options.target_cpu,
                            options.target_features)
        else:
            llvm.set_host_target(llvm_mod)
        #if options.extern_libs:
        #    paths = [path for (name, path) in options.extern_libs]
        #   llvm.link_extern_libs(llvm_mod, paths)
        llvm.optimize_module(llvm_mod, llvm.OPTIMIZE_O3)
        # Get some metadata
        metadata["shared"] = 0
        metadata["name"] = kernel_names[0]
        ret = str(llvm_mod)
        del llvm_mod
        del context
        return ret

    @staticmethod
    def make_asm(src, metadata, options):
        if options.target_triple:
            return llvm.translate_to_asm(src, options.target_triple,
                                         options.target_cpu,
                                         options.target_features, [],
                                         options.enable_fp_fusion, False, False)
        return llvm.translate_to_host_asm(src, options.enable_fp_fusion,
                                          options.enable_fast_math)

    @staticmethod
    def make_so(src, metadata, options):
        with tempfile.TemporaryDirectory() as tmpdir:
            asm_path = os.path.join(tmpdir, "kernel.s")
            Path(asm_path).write_text(src)
            lib_dirs = cpu_driver.library_dirs
            libs = ["m", "TritonCPURuntime", "sleef"]
            ccflags = []
            so = _build("kernel", asm_path, tmpdir, lib_dirs, cpu_driver.include_dirs, libs, ccflags)
            with open(so, "rb") as f:
                return f.read()

    def add_stages(self, stages, options, language):
        assert language == Language.TRITON
        stages["ttir"] = lambda src, metadata: self.make_ttir(src, metadata, options)
        stages["ttcir"] = lambda src, metadata: self.make_ttcir(src, metadata, options)
        stages["tttcir"] = lambda src, metadata: self.make_tttcir(src, metadata, options)
        stages["llir"] = lambda src, metadata: self.make_llir(src, metadata, options)
        stages["asm"] = lambda src, metadata: self.make_asm(src, metadata, options)
        stages["so"] = lambda src, metadata: self.make_so(src, metadata, options)

    @functools.lru_cache()
    def hash(self):
        # TODO: Get more detailed CPU info like raw brand name with supported ISAs.
        # Right now it would only return a simple string like "x86_64" or "aarch64".
        import platform

        return f"{platform.machine()}"
