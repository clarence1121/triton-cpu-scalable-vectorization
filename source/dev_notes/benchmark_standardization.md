# RVV scalable-vector benchmark standardization

Date: 2026-08-09

## Objective and scope

Replace the ad-hoc instruction/cycle tables with one reproducible pipeline in
which all variants use the same TTIR, source tree, LLVM code generator,
scheduling model, instruction parser, and work-unit normalization.

This work standardizes compiler evidence. It does not add runtime performance
or numerical-correctness evidence.

## Baseline

- Triton-CPU base commit: `a00d6c44ec55906cf2e66107621265d410b5f6a0`.
- Branch: `main`, with the existing uncommitted scalable-vector work.
- TTIR/MLIR lowering: Triton's pinned LLVM 23 build
  (`62b7cf9623fc310525f39ed69aaecc318a909731`).
- optimization, RISC-V code generation, and llvm-mca: the same LLVM 24 tree,
  source commit `0e0a6319284e47ea3560c4fe73ba90a5490e2270`.
- target: `riscv64-unknown-linux-gnu`, `+m,+v,+zbb`.
- scheduling model: `sifive-p670`.
- normalization VLEN: 128 bits; `min-elements=4`, hence eight f32 lanes/strip.

The complete machine-readable environment and dirty-tree status are in
`benchmarks/rvv_scalable/results/standardized-2026-08-09-v6/metadata.json`.
Schema v2 also records SHA-256 digests of every compiler tool, the
`ScalableVectorize` implementation, and the runner/templates. This matters
because the implementation is currently untracked and therefore is not
covered by `git diff` alone.

## Decisions and rationale

### One source tree, three pass configurations

All variants start from the same rendered TTIR:

- `upstream`: do not run `triton-cpu-scalable-vectorize`;
- `strip_only`: run it with `fold-prefix-mask=false`;
- `folded`: run it with prefix folding enabled.

The earlier comparison used a second upstream checkout at a different commit.
That is no longer necessary and cannot contaminate the comparison.

### Separate static code from dynamic work

The old tables mixed whole-function instruction counts for upstream with loop
body counts for scalable variants. The standardized schema reports separately:

- whole-function static instructions;
- instructions in each loop body;
- a dynamically expanded trace for one complete logical work unit;
- llvm-mca throughput for that complete trace.

Backward branches are expanded by manifest trip counts. Forward guards take
the full-work hot path. Unconditional branches are followed, so zero-trip
fallback blocks are not accidentally included.

### Count complete 2-D work

An 8x256 f32 block at VLEN=128 contains eight row iterations and 32 column
strips per row. The old scalable number multiplied by 32 but omitted the factor
of eight. The standardized trace includes all 256 inner-strip executions.

### Define spills precisely

LLVM's `Folded Spill` and `Folded Reload` comments are counted separately.
Vector spills/reloads are also separated from scalar callee-saved register
saves. This preserves the actual claim: scalable lowering eliminates vector
register-pressure spills in the evaluated dynamic paths. The folded 2-D
function still saves/restores one scalar callee-saved register.

### Use reciprocal throughput as the primary modeled metric

The primary modeled-cycle column is llvm-mca `Block RThroughput` for a trace
representing a complete work unit. `Total Cycles / Iterations` is retained in
CSV/JSON but is not mixed with reciprocal throughput.

## Changes

- `benchmarks/rvv_scalable/run.py`: compiler runner, assembly parser, loop-trace
  expander, spill classifier, llvm-mca parser, VLEN matrix, CSV/JSON/Markdown.
- `benchmarks/rvv_scalable/templates/*.mlir`: canonical benchmark inputs.
- `benchmarks/rvv_scalable/test_run.py`: nested-loop expansion, branch-path,
  and vector/scalar spill-classification tests.
- `benchmarks/rvv_scalable/results/standardized-2026-08-09-v6/`: complete
  inputs and generated evidence for the authoritative run.

## Commands and results

Builds:

```sh
/local/clarence/conda_envs/triton-cpu/bin/cmake \
  --build /local/clarence/triton-cpu-build-rvv-standard \
  --target triton-opt -j 8

/local/clarence/conda_envs/triton-cpu/bin/cmake \
  --build /local/clarence/llvm-upstream-build \
  --target llvm-mca -j 8
```

Both completed with exit status 0. A clean configuration with only the CPU
backend failed because a common TritonGPU target referenced NVIDIA-generated
headers. The successful clean build uses the repository's normal
`nvidia;amd;cpu` backend set; no object from the old upstream checkout is used.

Runner and model tests:

```sh
PYTHONPATH=/local/clarence/triton-cpu \
  /local/clarence/conda_envs/triton-cpu/bin/pytest -q \
  benchmarks/rvv_scalable/test_run.py \
  python/test/unit/cpu/test_scalable_vectorize_tripcount.py
```

Result: `11 passed`.

Nine FileCheck pipelines covering folded, non-folded, LLVM VP lowering, 2-D,
stages, refusal behavior, non-neutral reduction `other`, and scalar-store
ordering all completed with exit status 0 against the clean `triton-opt` build.

Authoritative benchmark run:

```sh
/local/clarence/conda_envs/triton-cpu/bin/python \
  benchmarks/rvv_scalable/run.py \
  --output benchmarks/rvv_scalable/results/standardized-2026-08-09-v6
```

Result: 8 cases x 3 variants completed.
Its `summary.csv` is identical to the pre-correctness-fix v4 run: the legality
fixes close the counterexamples without changing any canonical benchmark
number.

## Standardized results

Modeled cycles are LLVM 24 llvm-mca reciprocal throughput for one complete
logical unit, not runtime measurements.

| case | upstream | strip only | folded | fold vs strip | folded vs upstream |
|---|---:|---:|---:|---:|---:|
| add 64 | 42 | 50 | 32 | 1.56x | 1.31x |
| add 128 | 116 | 98 | 64 | 1.53x | 1.81x |
| add 256 | 249 | 194 | 128 | 1.52x | 1.95x |
| add 1024 | 1088 | 770 | 512 | 1.50x | 2.12x |
| saxpy 256 | 242 | 258 | 128 | 2.02x | 1.89x |
| sum 256 | 640 | 197 | 85.8 | 2.30x | 7.46x |
| streaming 256, one K iteration | 328 | 258 | 156 | 1.65x | 2.10x |
| 2-D add 8x256 | 2157 | 1286 | 1024 | 1.26x | 2.11x |

The isolated prefix-folding gain is now 1.26-2.30x across all evaluated cases.
The larger 7.46x sum result versus fixed-width upstream includes both scalable
strip-mining and folding; it must not be attributed to folding alone.

Dynamic vector spill/reload pairs for folded are 0/0 in every case. Scalar
callee-save traffic remains 1/1 in the folded 2-D function.

VLEN code-generation for BLOCK=1024 reproduces the earlier structural result:

| variant | zvl128b | zvl256b | zvl512b | zvl1024b | distinct streams |
|---|---:|---:|---:|---:|---:|
| upstream | 1908 | 881 | 401 | 226 | 4 |
| folded | 30 | 30 | 30 | 30 | 1 |

## Superseded conclusions

- The old 295/362/153 cycle row for 2-D is invalid: it compares a complete
  upstream 8x256 function with only one row's scalable strip work.
- Old `static` columns compared different units. They may still describe code
  shape, but must not be used as a normalized metric.
- `spill` previously meant stores only. The standard schema reports stores and
  reloads separately, plus vector-only counts.
- Old cycle values came from LLVM 19 llvm-mca applied to LLVM 24 assembly.
  They are historical and are superseded by the same-LLVM-24 codegen/model run.

## Artifacts

- Summary: `benchmarks/rvv_scalable/results/standardized-2026-08-09-v6/summary.md`
- Flat data: `summary.csv`
- Complete records: `results.json`
- Tool/source metadata: `metadata.json`
- Per variant: rendered TTIR, lowered MLIR, LLVM IR, optimized LLVM IR,
  assembly, expanded mca trace, raw mca output, and `result.json`.

## Limitations

- llvm-mca is a scheduling model and does not establish wall-clock speed.
- The trace expander uses manifest trip counts and assumes full-work hot paths;
  its own nested-loop and branch behavior is unit-tested, but it is not an ISA
  emulator.
- MLIR translation uses pinned LLVM 23 while optimization/codegen/modeling use
  one LLVM 24 tree. This boundary is textual LLVM IR and is recorded explicitly.
- The source work is still uncommitted. Metadata now fingerprints the exact
  pass source, benchmark inputs, and tool binaries, but a commit is still
  required for convenient third-party reproduction.
- No RVV runtime numerical validation has been added in this step.

## Next steps

1. Execute one compiled binary under several VLEN settings and compare every
   case against scalar references.
2. Add machine execution counts or hardware timing; keep llvm-mca as a static
   explanatory metric.
3. Differentially test the actual transformed IR, especially signed/unsigned
   overflow, residual masks, reductions, and loop interchange.
4. Establish whether Triton's reduction semantics permit the changed floating
   reduction order without fast-math reassociation; gate the transform if not.
5. Replace fixed `min-elements=4` with an LMUL/register-pressure cost model
   after correctness is closed.
