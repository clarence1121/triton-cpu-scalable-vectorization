# Standardized scalable-vector benchmark harness

This directory turns the compiler evidence into a reproducible experiment.
Every comparison starts from the same TTIR template and source tree:

- `upstream`: the existing fixed-width Triton-CPU lowering;
- `strip_only`: scalable strip-mining with prefix folding disabled;
- `folded`: scalable strip-mining with prefix folding enabled.

The fixed and scalable variants are therefore separated by pass options, not
by two repositories at different commits.

The default is RVV. Pass `--target sve` to reuse the exact templates and
measurement machinery for AArch64 SVE; SVE results are stored separately under
`benchmarks/sve_scalable/results/`.

## Metrics

- `static_instructions`: all machine instructions in the generated function.
- `spill_stores` / `spill_reloads`: LLVM-annotated folded spills and reloads,
  reported separately.
- `dynamic_trace_instructions`: instruction count after expanding loop back
  edges for one logical block at VLEN=128.
- `mca.block_rthroughput`: llvm-mca steady-state reciprocal throughput for that
  expanded trace. This is a scheduling-model result, not measured runtime.

For f32, `min-elements=4` and VLEN=128 give eight lanes per strip. The complete
8x256 2-D case therefore executes 8 row iterations and 32 strip iterations per
row. Both factors are included.

## Run

Build `triton-opt` from this source tree and build `llvm-mca`, `opt`, and `llc`
from one LLVM tree containing the RISC-V target. Then run:

```sh
python3 benchmarks/rvv_scalable/run.py \
  --output benchmarks/rvv_scalable/results/<run-name> \
  --triton-opt /path/to/triton-opt \
  --mlir-translate /path/to/mlir-translate \
  --llvm-bin /path/to/llvm/bin
```

The output directory contains rendered inputs, lowered MLIR, LLVM IR, assembly,
the dynamically expanded llvm-mca trace, raw llvm-mca output, per-case JSON,
CSV, and a Markdown summary. The runner refuses to overwrite an existing run.
