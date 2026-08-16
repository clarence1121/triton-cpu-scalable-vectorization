# RVV masked scalable Triton f32 add

## Objective and baseline

- Commit: `a00d6c44ec55906cf2e66107621265d410b5f6a0`.
- Implement only the canonical masked contiguous f32 `load + load + addf + store`
  Triton pattern.
- Preserve `block_base = pid * BLOCK` and the fixed program range
  `[block_base, block_base + BLOCK)` while strip-mining by `K * vector.vscale`.

## ConvertMemoryOps input

At the entry of `ConvertMemoryOps`, the complete pattern is still present:

`tt.make_range {start = 0, end = 16}` → `pid * BLOCK` → shared `%offsets`;
`%mask = offsets < n`; two zero-padded masked f32 `tt.load`s; `arith.addf`;
masked `tt.store`. `ScalarizeUsingForOp` has not yet removed these nodes.

## Rewrite

- `tt.store` is the fusion anchor and has higher benefit than generic memory
  conversion.
- The rewrite emits `vector<[K]xf32>` and `vector<[K]xi1>` values.
- It generates `scf.for local = 0 to BLOCK step (K * vector.vscale)`.
- Each iteration uses `vector.step`, adds `local`, then adds `block_base`.
- The active mask is the conjunction of `local + lane < BLOCK` and
  `block_base + local + lane < n`; the original signed/unsigned comparison is
  preserved.
- Scalar pointer bases are shifted by `block_base + local` and converted to a
  static `memref<BLOCKxf32>`. Loads and stores remain contiguous
  `vector.maskedload`/`vector.maskedstore` operations, not gathers/scatters.

## Changes

- `third_party/cpu/lib/TritonToTritonCPU/ConvertMemoryOps.cpp`: canonical
  masked-add matcher and scalable strip-mined rewrite.
- `third_party/cpu/backend/compiler.py`: RISC-V `+v` target gating and
  `rvv_scalable_min_elements` option propagation.
- `third_party/cpu/include/TritonToTritonCPU/Passes.h` and `Passes.td`,
  `third_party/cpu/triton_cpu.cc`, `python/src/llvm.cc`: pass/binding and
  target configuration plumbing.
- Tests and artifacts:
  `test/TritonCPU/rvv-scalable-masked-add-from-ttir.mlir`,
  `python/test/unit/cpu/test_rvv_scalable_add.py`, and
  `test/TritonCPU/rvv-scalable-masked-add.md`.

## Verification

- `ninja -C /tmp/triton-cpu-exact-build TritonToTritonCPU -j2`: passed.
- Direct compilation of the two modified binding translation units against the
  pinned LLVM headers: passed.
- `pytest -q python/test/unit/cpu/test_rvv_scalable_add.py`: **1 passed**.
- All three FileCheck levels in
  `rvv-scalable-masked-add-from-ttir.mlir`: **passed**.
- Existing scalable-vector and option-disabled memory-conversion regressions:
  **passed**.
- Generated LLVM IR: `/tmp/rvv-scalable-masked-add.ll`; contains
  `<vscale x 4 x float>`, `llvm.vscale`, and scalable masked load/store.
- LLVM 21.1.8 RISC-V `llc`:
  `/local/clarence/llvm.21.x/llvm-project/x86-build/bin/llc` generated
  `/tmp/rvv-scalable-masked-add.s` containing `vsetvli`, `vle32.v`, `vfadd.vv`,
  and `vse32.v`.

## Correctness and limitations

For every runtime `vscale`, loop starts are `0, W, 2W, ...` with
`W = K * vscale` and only starts below `BLOCK`. The two masks ensure that each
program processes only its original block, adjacent program IDs do not overlap,
and lanes beyond `BLOCK` or `n` are inactive. Runtime execution was not run
because no RVV emulator is installed; the packaged LLVM lacks a RISC-V target,
so assembly validation uses LLVM 21.1.8.

Only canonical contiguous zero-padded masked f32 add is supported. Tails,
transpose, matmul, reductions, and general elementwise patterns remain out of
scope.
