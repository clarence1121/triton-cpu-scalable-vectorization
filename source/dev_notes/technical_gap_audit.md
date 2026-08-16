# ScalableVectorize technical gap audit

Date: 2026-08-09

This audit starts after benchmark standardization. It distinguishes correctness
work from coverage and performance work. The two concrete P0 counterexamples
found here were fixed on 2026-08-09 and now have FileCheck regressions.

## Resolved P0: prefix folding across a reduction lost `load other`

### Counterexample

`benchmarks/rvv_scalable/probes/reduction_non_neutral_other.mlir` reduces a
masked load with `other=1.0` using addition.

Original semantics for `n < BLOCK` include one for every masked-off lane. The
old pass folded the prefix mask into the trip count, removed those lanes, and
emitted:

```mlir
%zero = arith.constant dense<0.0> : vector<[4]xf32>
%acc = scf.for ... iter_args(%a = %zero) {
  %v = triton_cpu.vp_load ...
  %safe = triton_cpu.vp_merge %v, %zero, %evl
  ...
}
```

The transformed result omits `(BLOCK - n) * 1.0`. This is not a numerical
tolerance issue; it is a different program.

Reproduction:

```sh
/local/clarence/triton-cpu-build-rvv-standard/bin/triton-opt \
  benchmarks/rvv_scalable/probes/reduction_non_neutral_other.mlir \
  --triton-cpu-scalable-vectorize --canonicalize
```

Before the fix, the input `dense<1.0>` disappeared and `vp_merge` used the
reduction-neutral `dense<0.0>`.

### Root cause

The common-mask intersection proves that cut lanes are disabled for all tensor
memory operations. It does not prove that they are unobservable through a
scalar reduction result. `emitStage()` unconditionally replaces lanes beyond
EVL with the combining kind's neutral element.

### Implemented fix

Before folding a conjunct, the pass now proves that every reduction directly
consumes a masked load whose `other` is an exact attribute match for the
combining identity. If the proof fails, conversion can still proceed, but the
conjunct remains a residual vector mask. Exact attribute equality deliberately
distinguishes signed zero and NaN payloads.

The regression `test/TritonCPU/scalable-vectorize-correctness.mlir` proves that
`other=1.0` produces `vector.step`, masked `vp_load`, and
`arith.select(mask, load, 1.0)` while the canonical `other=0.0` sum continues
to fold in `scalable-vectorize-stages.mlir`.

A future coverage extension can use an inactive-lane value lattice:

- masked load: inactive value is `other`;
- splat/constant: known scalar constant;
- elementwise op: evaluate when all inactive operands are known;
- reduction input: must equal the combining identity under the exact op
  semantics;
- unknown value: folding is refused for that stage.

The present direct-load rule is intentionally conservative. The lattice is
needed to recover multi-op cases such as sum of transformed zero-padded values.

NaN and signed-zero cases need explicit tests. In particular, `maxnum/minnum`
do not have a simple infinity identity when all real lanes are NaN, and `+0.0`
is not bitwise neutral for every signed-zero addition result.

## Resolved P0: arbitrary scalar stores were moved past strip loops

### Counterexample

`benchmarks/rvv_scalable/probes/scalar_store_reordered.mlir` performs a scalar
store to `x[0]` and then a tensor load from `x`. The old analysis accepted
every scalar `tt.store` as though it were a reduction output. `convert()` moves
all such stores to the function terminator, after the generated strip loop.

Before the fix, the transformed order was:

```mlir
scf.for ... {
  %v = triton_cpu.vp_load %x ...
  ...
}
tt.store %x, 42.0
```

The original load observes 42; the transformed load can observe the old value.

### Root cause

In `analyzeRegion()`, a scalar store is accepted solely because it has no
tensor edge. There is no proof that its value is a reduction result, that it is
already after all tensor work, or that it cannot alias a tensor access.

### Implemented fix

The analysis now allows a scalar store only when:

1. its stored value is transitively derived from a supported reduction result
   through pure scalar operations;
2. it is in the top-level block;
3. no tensor computation or memory operation follows it in original program
   order.

Anything else makes the whole function use the fixed-width path. The
regression checks that `store x[0]` followed by a tensor load stays untouched,
while the existing `sum_to_scalar` regression proves reduction publication is
still converted. This retains canonical reduction output stores without
requiring alias analysis.

## P1: repeated kernel-loop reconstruction mutates the source loop

`emitKernelLoop()` moves scalar operations out of the original loop and calls
`replaceAllUsesWith` on its induction variable. This works when one stage
strips one result once. `stripValues` is cleared per stage, so a loop result
needed again in a later stage can request a second reconstruction after the
source loop was already mutated.

Add a regression with one kernel-carried loop result feeding two separated
reduction/store stages. The robust implementation should clone scalar body ops
with an `IRMapping`; it should not move them or globally replace source SSA
uses during conversion.

## P1: end-to-end differential correctness

The existing tests prove IR shape, not program behavior. Build a small RISC-V
runner and compare fixed-width and scalable outputs against a scalar reference
over:

- VLEN 128/256/512/1024 using the same minimum-VLEN binary;
- every tail length around strip and block boundaries;
- signed and unsigned offset wraparound classes;
- residual masks, nonzero `other`, NaN, infinities, and signed zero;
- reductions and loop interchange;
- aliasing patterns that should force refusal.

QEMU is sufficient for this correctness matrix. Hardware is required before
turning modeled-cycle claims into runtime-performance claims.

## P1: pass invariants should be verifiable locally

Add a verifier or pass-internal assertions for the properties currently spread
across analysis and conversion:

- every folded conjunct guards every observable sink in its stage;
- every value beyond EVL is either unobserved or replaced by a proven neutral;
- all source ops erased by `convert()` have mapped uses;
- each kernel loop is reconstructed exactly once per required instance;
- generated `evl` is in `[0, min(width, remaining)]` and fits i32.

A debug option that emits refusal reasons would also make coverage work
scientific: today `failure()` is silent, so an eligibility audit cannot tell
which proof failed without a debugger.

## P2: cost model instead of fixed `min-elements`

Once correctness is closed, choose K/LMUL from:

- widest live element type and index type;
- number of simultaneous vector values;
- residual-mask presence;
- reduction accumulator count;
- target register count and legal LMUL;
- estimated `vsetvli` transitions and loop overhead.

The benchmark runner should sweep K and record Pareto points for modeled cycles,
code size, and spills. A single global K is unlikely to be optimal for a
multi-stage kernel; per-stage K is a later extension if conversion can bridge
the stage boundaries safely.

## P2: increase provable prefix coverage

The current proof recognizes conjunctions of `<`/`>` comparisons with unit
contiguity. Safe extensions include:

- `<=`/`>=` with widened, overflow-safe bound adjustment;
- equivalent conjuncts after canonicalization rather than SSA identity only;
- affine positive slopes, producing ceil-div trip counts;
- interval masks split into a scalar start plus EVL when the active set is one
  contiguous interval rather than a prefix.

Each extension should first be expressed as a reference set-of-active-lanes
model and exhaustively checked in a reduced integer width.

## P3: cross-lane operations and stores in kernel loops

- scan/argmax/histogram require target-aware scalable primitives such as RVV
  slide operations and are a separate lowering family;
- stores inside interchanged kernel loops require dependence analysis, not a
  larger whitelist;
- `tl.dot` requires a VLEN-agnostic microkernel/register-blocking design and is
  outside strip-mining itself.

These are worthwhile only after the P0 semantic gaps and runtime differential
suite are resolved.

## 2026-08-09: plan-driven lowering refactor

### Objective and scope

Begin separating block-domain analysis from scalable-tile materialization
without changing the accepted kernel set or generated RVV contract. This is
an architecture refactor, not a new optimization or performance result.

### Baseline

- Commit: `a00d6c44ec55906cf2e66107621265d410b5f6a0` on `main`.
- The existing scalable-vector implementation and tests were uncommitted
  before this refactor and remain so.

### Decisions and changes

- `ScalableBlockPlan` is now the explicit immutable boundary passed from
  completed analysis to materialization. It separates the logical block
  shape from `scalableFactor * vscale`, and carries proven prefix bounds,
  stage count, and the memory/scalar-store scope consumed by conversion.
- `ScalableTileContext {offset, offsetI64, evl}` is constructed per generated
  strip iteration and passed through load, store, mask, make-range,
  kernel-loop, and generic elementwise reconstruction. The previous mutable
  class fields for the current EVL and offset were removed.
- `test/TritonCPU/scalable-vectorize.mlir` now runs the pass with
  `min-elements=8` and proves that the logical block bound remains 16 while
  the loop step and strip type become `8 * vscale` and `vector<[8]xf32>`.

The remaining `strip(Value)` dispatcher still centralizes operation-specific
rewrites. A later refactor can replace it with vectorization interfaces or
patterns now that every operation receives an explicit tile context.

### Commands and results

The repository-prescribed `make triton-opt` could not use the inferred build
directory: first `ninja` was absent from `PATH`, then the inferred Python 3.10
directory had no `build.ninja`. The established clean evidence build was
used instead:

```sh
/local/clarence/conda_envs/triton-cpu/bin/cmake \
  --build /local/clarence/triton-cpu-build-rvv-standard \
  --target triton-opt -j8
```

Result: exit 0. The build database warned `premature end of file; recovering`
and rebuilt unrelated targets, but compiled `ScalableVectorize.cpp` and linked
`triton-opt` successfully after final formatting.

```sh
env PATH=/local/clarence/triton-cpu-build-rvv-standard/bin:\
/local/clarence/.triton-build/.triton/llvm/llvm-20902f0b-ubuntu-x64/bin:\
/local/clarence/conda_envs/triton-cpu/bin:/usr/bin:/bin \
  /local/clarence/conda_envs/triton-cpu/bin/lit -v \
  --filter 'TritonCPU/scalable-vectorize' \
  /local/clarence/triton-cpu-build-rvv-standard/test
```

Result: all five selected test files passed. They contain ten RUN pipelines,
including folded/non-folded, LLVM VP, 2-D, stages, refusal, correctness, and
the new non-default scalable-factor check.

```sh
PYTHONPATH=/local/clarence/triton-cpu/python:/local/clarence/triton-cpu \
  /local/clarence/conda_envs/triton-cpu/bin/python -m pytest \
  -q -s --tb=short benchmarks/rvv_scalable/test_run.py \
  python/test/unit/cpu/test_scalable_vectorize_tripcount.py
```

Result: `18 passed in 0.13s`.

The standardized RVV runner was also rerun into
`/tmp/triton-rvv-plan-refactor.okfIC3/results`. Its `summary.csv` is byte-for-
byte identical to
`benchmarks/rvv_scalable/results/standardized-2026-08-09-v6/summary.csv`.

`clang-format --dry-run --Werror` and `git diff --check` both completed with
exit status 0.

## 2026-08-10: clean architecture completion

### Objective and scope

Complete the previous plan-driven refactor so analysis and materialization are
separate components with an explicit, owning contract. Preserve the accepted
kernel set, emitted IR, and standardized RVV results.

### Decisions and changes

- `ScalableVectorizationAnalysis` is now the only component that queries
  `ModuleAxisInfoAnalysis`. It returns `FailureOr<ScalableBlockPlan>` and does
  not mutate the input IR.
- `ScalableBlockPlan` owns its shape, reduction descriptions, residual mask
  decomposition, folded bounds, stage schedule, memory/scalar-store scope, and
  the set of values proven constant along the vectorized axis. The plan uses
  stable reduction indices rather than pointers into a movable `SmallVector`.
- `ScalableBlockPlan::verify()` checks structural invariants before any IR is
  rewritten: valid shape/factor/stage count, legal stage numbers, and valid
  reduction indices.
- `ScalableTileRewriter` consumes the plan read-only and has no AxisInfo
  dependency. It owns only transient materialization state such as row index,
  base-pointer witnesses, tile-value cache, and scalar replacements.
- The former monolithic `strip(Value)` conditional chain is now a cache plus a
  `TypeSwitch` registry. Per-row, expand, broadcast, splat, constant, generic
  elementwise, load, range, and kernel-loop lowering live in named strategies.
  A conventional `RewritePattern` was not used because one source tensor value
  materializes as a different loop-local vector in every strip/stage; globally
  replacing the source SSA result would be incorrect.

This supersedes the 2026-08-09 note that the central dispatcher still needed
to be decomposed.

### Commands and results

The changed translation unit was compiled directly first:

```sh
/local/clarence/conda_envs/triton-cpu/bin/ninja \
  -C /local/clarence/triton-cpu-build-rvv-standard \
  third_party/cpu/lib/TritonToTritonCPU/CMakeFiles/\
TritonToTritonCPU.dir/ScalableVectorize.cpp.o -j8
```

Result: exit 0. A subsequent full `triton-opt` target build also exited 0 and
linked the final binary. The existing Ninja log again reported `premature end
of file; recovering` and rebuilt unrelated targets.

Focused compiler tests:

```sh
env PATH=/local/clarence/triton-cpu-build-rvv-standard/bin:\
/local/clarence/.triton-build/.triton/llvm/llvm-20902f0b-ubuntu-x64/bin:\
/local/clarence/conda_envs/triton-cpu/bin:/usr/bin:/bin \
  /local/clarence/conda_envs/triton-cpu/bin/lit -v \
  --filter 'TritonCPU/scalable-vectorize' \
  /local/clarence/triton-cpu-build-rvv-standard/test
```

Result: all five selected files and ten RUN pipelines passed.

```sh
PYTHONPATH=/local/clarence/triton-cpu/python:/local/clarence/triton-cpu \
  /local/clarence/conda_envs/triton-cpu/bin/python -m pytest \
  -q -s --tb=short benchmarks/rvv_scalable/test_run.py \
  python/test/unit/cpu/test_scalable_vectorize_tripcount.py
```

Result: `18 passed in 0.13s`.

The standardized runner completed all eight cases and three variants in
`/tmp/triton-rvv-clean-architecture.PvtlpZ/results`. Every generated
`lowered.mlir` and `summary.csv` is byte-for-byte identical to
`benchmarks/rvv_scalable/results/standardized-2026-08-09-v6`. The refactor
therefore changes architecture without changing the measured compiler output.

Final `clang-format --dry-run --Werror` and `git diff --check` both exited 0.

### Remaining limitations

The architectural separation is complete for the currently supported
operation set, but the semantic/coverage limitations elsewhere in this audit
remain: rank greater than two, non-power-of-two block shapes, general
gather/scatter, cross-lane operations, and runtime differential validation are
not added by this refactor.
