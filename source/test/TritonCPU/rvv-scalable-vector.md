# RVV scalable-vector smoke test

This test intentionally starts in the Vector dialect, rather than in Triton
elementwise lowering.  It proves the first RVV building block only:

```
vector<[4]xf32> -> LLVM <vscale x 4 x float> -> RVV
```

`rvv-scalable-vector.mlir` uses `tt.func`, which is the function dialect
registered by `triton-opt` in this repository.  `vector.broadcast` is the
spelling of `vector.splat` accepted by the bundled MLIR version.

## MLIR lowering

```bash
triton-opt test/TritonCPU/rvv-scalable-vector.mlir -split-input-file \
  --convert-vector-to-scf='target-rank=1 full-unroll=1 lower-tensors=0' \
  --convert-vector-to-llvm --finalize-memref-to-llvm \
  --convert-arith-to-llvm --triton-cpu-func-op-to-llvm \
  --reconcile-unrealized-casts
```

The important output for the unmasked function is:

```mlir
llvm.load ... -> vector<[4]xf32>
llvm.fadd ... : vector<[4]xf32>
llvm.store ... : vector<[4]xf32>, !llvm.ptr
```

The tail function additionally yields `llvm.intr.stepvector`, a scalable
`vector<[4]xi1>` comparison mask, `llvm.intr.masked.load`, and
`llvm.intr.masked.store`.  `convert-vector-to-scf` does not rewrite these
one-dimensional contiguous loads/stores; it only handles transfer operations.

## LLVM IR and RVV assembly

Use a Triton LLVM build configured with the RISC-V target, then run:

```bash
triton-opt test/TritonCPU/rvv-scalable-vector.mlir -split-input-file \
  --convert-vector-to-scf='target-rank=1 full-unroll=1 lower-tensors=0' \
  --convert-vector-to-llvm --finalize-memref-to-llvm \
  --convert-arith-to-llvm --triton-cpu-func-op-to-llvm \
  --reconcile-unrealized-casts | mlir-translate --mlir-to-llvmir > rvv.ll
llc -mtriple=riscv64-unknown-linux-gnu -mattr=+v rvv.ll -o rvv.s
```

The LLVM IR contains, for example:

```llvm
%sum = fadd <vscale x 4 x float> %a, %b
```

and for the tail path `llvm.masked.load/store.nxv4f32`.  RVV lowering emits
`vsetvli`, `vle32.v`, `vfadd.vv`, and `vse32.v` (the unmasked load may instead
use an equivalent whole-register `vl2re32.v`).

The packaged LLVM used by the current native x86 build is deliberately built
without the RISC-V backend.  The CPU options added for this test are therefore
for a Triton build configured with `LLVM_TARGETS_TO_BUILD` including `RISCV`:

```python
triton.compile(kernel, target_triple="riscv64-unknown-linux-gnu",
               target_features="+v")
```

Cross-target assembly cannot be linked into Triton's host `.so` launcher; it
is an assembly artifact until run by a RISC-V runtime.
