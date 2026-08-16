// RUN: triton-opt %s --triton-cpu-scalable-vectorize | FileCheck %s

// Kernels whose convertibility the analysis cannot establish must come through
// completely untouched, so the fixed-width pipeline still lowers them.  A gate
// that silently converted any of these would produce wrong code, not slow code.
//
// A non-power-of-2 block, which would break the prefix property, cannot even
// be built: Triton's dialect verifier (lib/Dialect/Triton/IR/Traits.cpp)
// rejects such tensors, so the pass's own power-of-two check is defense in
// depth rather than the only guard.

// Indices loaded from memory give the pointer tensor no contiguity, so a
// unit-stride vp_load would read the wrong elements.
// CHECK-LABEL: tt.func public @gather
// CHECK-NOT:   scf.for
// CHECK-NOT:   triton_cpu.vp_load
// CHECK:       tt.return
tt.func public @gather(%x: !tt.ptr<f32>, %idx: !tt.ptr<i32>, %o: !tt.ptr<f32>) {
  %c16 = arith.constant 16 : i32
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %c16 : i32
  %lane = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %bv = tt.splat %base : i32 -> tensor<16xi32>
  %offs = arith.addi %bv, %lane : tensor<16xi32>
  %ip = tt.splat %idx : !tt.ptr<i32> -> tensor<16x!tt.ptr<i32>>
  %ia = tt.addptr %ip, %offs : tensor<16x!tt.ptr<i32>>, tensor<16xi32>
  %gathered = tt.load %ia : tensor<16x!tt.ptr<i32>>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %gathered : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  %v = tt.load %xa : tensor<16x!tt.ptr<f32>>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %oa = tt.addptr %op, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  tt.store %oa, %v : tensor<16x!tt.ptr<f32>>
  tt.return
}

// Integer division traps, so it must not run over lanes whose inputs are
// past-the-end garbage on a partial strip.
// CHECK-LABEL: tt.func public @trapping
// CHECK-NOT:   scf.for
// CHECK-NOT:   triton_cpu.vp_load
// CHECK:       tt.return
tt.func public @trapping(%x: !tt.ptr<i32>, %y: !tt.ptr<i32>, %o: !tt.ptr<i32>) {
  %c16 = arith.constant 16 : i32
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %c16 : i32
  %lane = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %bv = tt.splat %base : i32 -> tensor<16xi32>
  %offs = arith.addi %bv, %lane : tensor<16xi32>
  %xp = tt.splat %x : !tt.ptr<i32> -> tensor<16x!tt.ptr<i32>>
  %xa = tt.addptr %xp, %offs : tensor<16x!tt.ptr<i32>>, tensor<16xi32>
  %xv = tt.load %xa : tensor<16x!tt.ptr<i32>>
  %yp = tt.splat %y : !tt.ptr<i32> -> tensor<16x!tt.ptr<i32>>
  %ya = tt.addptr %yp, %offs : tensor<16x!tt.ptr<i32>>, tensor<16xi32>
  %yv = tt.load %ya : tensor<16x!tt.ptr<i32>>
  %d = arith.divsi %xv, %yv : tensor<16xi32>
  %op = tt.splat %o : !tt.ptr<i32> -> tensor<16x!tt.ptr<i32>>
  %oa = tt.addptr %op, %offs : tensor<16x!tt.ptr<i32>>, tensor<16xi32>
  tt.store %oa, %d : tensor<16x!tt.ptr<i32>>
  tt.return
}

// A 2-D block whose innermost axis is NOT the contiguous one: the row index
// varies fastest, so a unit-stride vp_load along the vectorised axis would
// read the wrong elements.  Rank alone never decides convertibility --
// contiguity does.
// CHECK-LABEL: tt.func public @two_d_transposed
// CHECK-NOT:   scf.for
// CHECK-NOT:   triton_cpu.vp_load
// CHECK:       tt.return
tt.func public @two_d_transposed(%x: !tt.ptr<f32>, %o: !tt.ptr<f32>, %s: i32) {
  %r = tt.make_range {end = 4 : i32, start = 0 : i32} : tensor<4xi32>
  %re = tt.expand_dims %r {axis = 1 : i32} : tensor<4xi32> -> tensor<4x1xi32>
  %rb = tt.broadcast %re : tensor<4x1xi32> -> tensor<4x16xi32>
  %c = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %ce = tt.expand_dims %c {axis = 0 : i32} : tensor<16xi32> -> tensor<1x16xi32>
  %cb = tt.broadcast %ce : tensor<1x16xi32> -> tensor<4x16xi32>
  %sv = tt.splat %s : i32 -> tensor<4x16xi32>
  // The column index is the one scaled by the stride, so consecutive lanes of
  // the vectorised axis are `s` apart rather than adjacent.
  %colstride = arith.muli %cb, %sv : tensor<4x16xi32>
  %offs = arith.addi %colstride, %rb : tensor<4x16xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<4x16x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %offs : tensor<4x16x!tt.ptr<f32>>, tensor<4x16xi32>
  %v = tt.load %xa : tensor<4x16x!tt.ptr<f32>>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<4x16x!tt.ptr<f32>>
  %oa = tt.addptr %op, %offs : tensor<4x16x!tt.ptr<f32>>, tensor<4x16xi32>
  tt.store %oa, %v : tensor<4x16x!tt.ptr<f32>>
  tt.return
}
