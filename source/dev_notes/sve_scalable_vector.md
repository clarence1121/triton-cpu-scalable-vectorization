# VLEN-agnostic SVE lowering

Date: 2026-08-09

## Objective and scope

Extend the existing legality-driven scalable-vector strip-mining path from RVV
to Arm SVE without forking the TTIR transformation. The intended boundary is:

- target-neutral Triton/MLIR: scalable vector types, EVL, residual masks, and
  reduction legality;
- target-specific LLVM: map the same VP/scalable-vector IR to RVV or SVE.

This step targets cross-code-generation and structural tests. It does not claim
SVE runtime performance on the x86 development host.

## Baseline

- Triton-CPU base: `a00d6c44ec55906cf2e66107621265d410b5f6a0`, branch `main`.
- Existing RVV/scalable-vector work is uncommitted; it must be preserved.
- The clean `triton-opt` uses pinned LLVM 23 for MLIR translation.
- The LLVM 24 evidence build currently contains X86 and RISCV only.

## Decisions and rationale

The strip-mining pass remains shared. SVE does not need a second legality
analysis: `vector<[K]xT>`, LLVM VP load/store/merge, EVL, and residual masks are
target-neutral. Backend options will select the same pass only for a compatible
target triple/feature combination.

Use `min-elements=4` for f32 initially. On SVE, LLVM `vscale` is measured in
128-bit quanta, so `vector<[4]xf32>` occupies one scalable Z register. This is
a structural baseline, not a tuned cost-model result.

The LLVM 24 build will be extended with AArch64 so SVE assembly and llvm-mca
evidence use the same LLVM revision as the standardized RVV run.

## Limitations and blockers

- Cross-generated AArch64 assembly cannot be linked into a host-loadable `.so`
  by the existing x86 runtime stage.
- Runtime correctness needs an AArch64 host or QEMU user-mode runner.
- SVE cost modeling and an appropriate core model must be selected only after
  inspecting available LLVM scheduling models.

## Changes

- `third_party/cpu/backend/compiler.py`: added `sve_scalable`,
  `sve_scalable_min_elements`, and `sve_fold_prefix_mask`; validates an
  AArch64/Arm64 triple plus `+sve` or `+sve2`, rejects simultaneous RVV/SVE
  modes, and invokes the existing scalable-vector pass. Explicit cross-target
  builds now derive pass/vec-lib choices from target features rather than
  leaking the x86 host's AVX/AMX feature set into RVV or SVE pipelines.
- `benchmarks/rvv_scalable/run.py`: generalized the standardized harness with
  `--target rvv|sve`; added target-dependent vscale normalization, AArch64
  branch parsing, `#imm` handling, and Z/P spill classification.
- `test/TritonCPU/sve-scalable-vector.ll`: target-conditional codegen
  regression from LLVM VP/scalable-vector IR to `cntw`, `whilelo`, `ld1w`,
  `fadd`, and `st1w`.
- `test/lit.cfg.py`: exposes `aarch64-registered-target` when the configured
  `llc` contains AArch64.
- `benchmarks/sve_scalable/`: SVE run instructions and authoritative artifacts.

The SVE standardized run intentionally excludes fixed-width upstream modeled
cycles. LLVM expands its masked block accesses into a large per-lane CFG, and
the full-work path cannot be reconstructed reliably from branch shape alone.
`strip_only` and `folded` both have explicit natural loops and differ only by
prefix-mask folding, so they form the controlled comparison.

## Commands and results

LLVM 24 evidence tools were reconfigured from `X86;RISCV` to
`X86;RISCV;AArch64`, then built:

```sh
/local/clarence/conda_envs/triton-cpu/bin/cmake \
  -S /local/clarence/llvm-upstream/llvm \
  -B /local/clarence/llvm-upstream-build \
  -DLLVM_TARGETS_TO_BUILD='X86;RISCV;AArch64'
/local/clarence/conda_envs/triton-cpu/bin/cmake \
  --build /local/clarence/llvm-upstream-build \
  --target opt llc llvm-mca -j 8
```

Result: exit 0; `llc --version` lists AArch64 and RISC-V.

The SVE codegen regression was run with the AArch64-enabled LLVM 24 `llc` and
FileCheck. Result: exit 0. Observed folded add loop:

```asm
cntw    x10
whilelo p0.s, wzr, w14
ld1w    { z0.s }, p0/z, [...]
ld1w    { z1.s }, p0/z, [...]
fadd    z0.s, z0.s, z1.s
st1w    { z0.s }, p0, [...]
```

Reduction evidence includes `ptrue p0.s` plus `fadda`, so reductions remain
scalable rather than falling back to a fixed-width horizontal tree.

Backend/runner tests:

```sh
PYTHONPATH=/local/clarence/triton-cpu/python:/local/clarence/triton-cpu \
  /local/clarence/conda_envs/triton-cpu/bin/python -m pytest \
  -q -s --tb=short benchmarks/rvv_scalable/test_run.py \
  python/test/unit/cpu/test_scalable_vectorize_tripcount.py
```

Result after the final backend checks: `18 passed`. This includes SVE/SVE2
option validation, incompatible target rejection, RVV/SVE mutual exclusion,
AArch64 trace parsing, and proof that cross-codegen does not inherit host ISA
features.

An RVV masked-add rerun after runner generalization matched the authoritative
v6 static instructions, dynamic trace, vector spill/reload counts, and llvm-mca
metrics exactly (`RVV_METRICS_IDENTICAL`).

The repository-prescribed `make triton-opt` was attempted. It could not run
because the inferred build directory has no `build.ninja`; the already-built
clean `triton-opt` was used for the benchmark. The native pass behavior is
unchanged by SVE work—the only native edits after its successful prior build
are target-neutral documentation strings.

## Standardized SVE results

Configuration: LLVM 24 AArch64, `+sve`, Neoverse V1 scheduling model,
normalization at its 256-bit SVE width, eight f32 lanes per strip. Values are
llvm-mca Block RThroughput for complete dynamically expanded work, not runtime.

The earlier v1 artifact normalized at the architectural minimum of 128 bits
while using the Neoverse V1 model. It is superseded: V1 implements 256-bit SVE,
so v2 corrected complete-work trip counts. The final v3 rerun preserves those
numbers and fingerprints the finalized, cross-target-safe runner source.

| case | strip only | folded | fold vs strip | folded vector spills/reloads |
|---|---:|---:|---:|---:|
| add 64 | 44.0 | 17.0 | 2.59x | 0/0 |
| add 128 | 84.0 | 33.0 | 2.55x | 0/0 |
| add 256 | 164.0 | 65.0 | 2.52x | 0/0 |
| add 1024 | 644.0 | 257.0 | 2.51x | 0/0 |
| saxpy 256 | 164.0 | 65.0 | 2.52x | 0/0 |
| sum 256 | 164.0 | 66.0 | 2.48x | 0/0 |
| streaming 256, K=1 | 164.0 | 82.1 | 2.00x | 0/0 |
| 2-D add 8x256 | 1556.0 | 513.0 | 3.03x | 0/0 |

## Artifacts

- Summary: `benchmarks/sve_scalable/results/standardized-2026-08-09-v3/summary.md`
- Metadata: `benchmarks/sve_scalable/results/standardized-2026-08-09-v3/metadata.json`
- Each case/variant contains TTIR, lowered MLIR, LLVM IR, AArch64 assembly,
  expanded trace, llvm-mca output, and machine-readable results.

## Remaining limitations

- The Triton pinned LLVM 23 binary package in this workspace does not contain
  AArch64. End-to-end `triton.compile(..., sve_scalable=True)` therefore
  requires rebuilding that LLVM package and Triton with AArch64 enabled. The
  external LLVM 24 path proves the emitted IR maps correctly to SVE but does
  not change the linked targets inside the existing Python extension.
- No AArch64 execution was performed. QEMU or real SVE hardware is required
  for numerical differential tests and runtime timing.
- Neoverse V1 llvm-mca is one scheduling model, not a universal SVE result.
- `min-elements=4` is a one-Z-register structural baseline; a target cost model
  should choose it after real hardware measurements.

## Next steps

1. Build the pinned LLVM/Triton toolchain with AArch64 and run the Python API
   through the `asm` stage.
2. Execute fixed-width, strip-only, and folded kernels under QEMU at multiple
   SVE vector lengths and compare against scalar references.
3. Measure on Neoverse V1/V2 or A64FX hardware before making speed claims.
4. Replace the RVV/SVE option aliases with one target-inferred VLA option after
   the experimental interfaces stabilize.
