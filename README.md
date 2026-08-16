# VLEN-Agnostic Scalable Vectorization for Triton CPU

This project adds an MLIR pass that strip-mines Triton blocks into scalable
vector loops for RISC-V Vector (RVV) and Arm SVE. The key optimization preserves
Triton's prefix-mask structure and folds it into loop trip counts and explicit
vector length rather than materializing an index-vector predicate every
iteration.

## Results

Using a standardized LLVM 24 code-generation and `llvm-mca` methodology:

- Prefix-mask folding improves modeled throughput by **1.26-2.30x** over the
  strip-mined control for equal complete work.
- Tested dynamic vector paths have **zero vector spills/reloads**.
- For BLOCK=1024, the folded RVV path produces one 30-instruction stream across
  `zvl128b`, `zvl256b`, `zvl512b`, and `zvl1024b`; the upstream path
  produces four VLEN-specific streams.
- The same target-neutral pass lowers through LLVM to both RVV and Arm SVE.

These are compiler-model results, not runtime performance measurements.

## Contribution

The pass has two layers:

1. Strip-mine a static Triton block into
   `scf.for step (K * vector.vscale)` over `vector<[K]xT>`.
2. Decompose masks into conjuncts, fold safe prefix predicates into trip
   count/EVL, and retain any residual data-dependent mask.

The second layer is the performance contribution. Strip-mining alone measures
near parity with upstream in the control experiments.

The implementation supports contiguous elementwise operations, internal loops,
staged reductions, and 2-D row-wise forms. It adds vector-predicated operations
to the Triton-CPU dialect and lowers them to LLVM VP intrinsics.

## Repository contents

- `source/`: only files added or modified by this project, preserving their
  Triton-CPU paths.
- `source/third_party/cpu/lib/TritonToTritonCPU/ScalableVectorize.cpp`: main
  MLIR pass.
- `source/dev_notes/README.md`: full technical study.
- `source/dev_notes/benchmark_standardization.md`: current measurement
  methodology and corrected results.
- `source/dev_notes/scalable_vectorize_pass.md`: pass design and legality
  constraints.
- `source/dev_notes/sve_scalable_vector.md`: SVE cross-codegen evidence.
- `source/test/TritonCPU/`: MLIR/FileCheck coverage.
- `source/benchmarks/rvv_scalable/` and `source/benchmarks/sve_scalable/`:
  benchmark runners and retained artifacts.
- `patches/triton-cpu-scalable-vectorization.patch`: complete binary-safe
  patch against the upstream base.

## Upstream base and patch

```text
repository: https://github.com/triton-lang/triton-cpu
commit:    a00d6c44ec55906cf2e66107621265d410b5f6a0
```

Apply it to a clean checkout:

```bash
git clone https://github.com/triton-lang/triton-cpu.git
cd triton-cpu
git checkout a00d6c44ec55906cf2e66107621265d410b5f6a0
git apply /path/to/triton-cpu-scalable-vectorization/patches/triton-cpu-scalable-vectorization.patch
```

## Correctness boundary

- MLIR/FileCheck regression tests cover the pass and known refusal cases.
- Two concrete correctness counterexamples found during audit were fixed:
  non-neutral reduction `other` values remain residual, and arbitrary scalar
  stores force refusal.
- Runtime numerical differential validation remains open because the original
  host lacked a sufficiently recent RVV emulator.
- Arm SVE evidence is structural cross-codegen evidence, not SVE runtime
  performance.
- Kernels requiring `tl.dot` need a separate scalable matmul micro-kernel and
  remain outside this pass's scope.

The detailed notes retain absolute tool paths from the original experiment for
provenance. Reconfigure those paths for a new environment.
