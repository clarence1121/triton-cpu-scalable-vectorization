# Standardized Arm SVE scalable-vector benchmark

SVE and RVV intentionally share the same TTIR templates, legality analysis,
VP lowering, assembly parser, dynamic-trace expander, and result schema. Run
the common harness with the SVE target configuration:

```sh
python3 benchmarks/rvv_scalable/run.py \
  --target sve \
  --output benchmarks/sve_scalable/results/<run-name> \
  --triton-opt /path/to/triton-opt \
  --mlir-translate /path/to/mlir-translate \
  --llvm-bin /path/to/llvm/bin
```

The LLVM directory must contain AArch64-enabled `opt`, `llc`, and `llvm-mca`.
The standardized configuration uses `+sve`, the Neoverse V1 scheduling model,
and its 256-bit SVE width. `vector<[4]xf32>` therefore processes eight f32
lanes when the complete-work trace is normalized. Results are
compiler/scheduling-model evidence, not runtime timing.

For SVE, the controlled comparison is `strip_only` versus `folded`. The
fixed-width upstream path expands masked block operations into a large per-lane
control-flow graph whose hot path cannot be reconstructed reliably from branch
shape, so it is deliberately excluded from modeled-cycle tables.
