# VLEN-Agnostic RVV Vectorization for Triton-CPU

This project adds an MLIR pass that transforms fixed-size Triton blocks into
loops over RISC-V scalable vectors. Each loop processes `K * vscale` elements
with a runtime active vector length, enabling VLEN-agnostic RVV code generation
for supported 1-D/2-D operations and reductions.

## Highlights

- Implemented scalable-vector strip-mining for Triton-CPU block programs.
- Folded prefix masks into loop trip counts and active vector lengths, improving
  LLVM 24 modeled throughput by **1.26-2.30x** over a strip-only control across
  eight evaluated RVV configurations.
- Added `vp_load`, `vp_store`, and `vp_merge` operations with LLVM VP lowering;
  generated code had zero vector spill/reload instructions in all evaluated
  cases.

For BLOCK=1024, the transformed path retains one 30-instruction stream across
`zvl128b`, `zvl256b`, `zvl512b`, and `zvl1024b` code-generation configurations.

These are compiler-model and code-generation results, not runtime performance
measurements. Runtime differential validation on RVV remains future work.

## Repository Layout

- `source/`: modified Triton-CPU source files, tests, benchmark scripts, and
  retained results.
- `source/third_party/cpu/lib/TritonToTritonCPU/ScalableVectorize.cpp`: main
  MLIR pass.
- `source/dev_notes/`: implementation notes, benchmark methodology, and known
  limitations.
- `patches/triton-cpu-scalable-vectorization.patch`: complete patch against the
  upstream base recorded in `UPSTREAM_BASE`.

## Applying the Patch

```bash
git clone https://github.com/triton-lang/triton-cpu.git
cd triton-cpu
git checkout a00d6c44ec55906cf2e66107621265d410b5f6a0
git apply /path/to/triton-cpu-scalable-vectorization/patches/triton-cpu-scalable-vectorization.patch
```

The pass intentionally falls back to the existing fixed-width pipeline for
unsupported patterns, including general gather/scatter, cross-lane operations,
and `tl.dot`.
