// RUN: triton-opt %s --triton-cpu-scalable-vectorize | FileCheck %s
// RUN: triton-opt %s --triton-cpu-scalable-vectorize='fold-prefix-mask=false' | FileCheck %s --check-prefix=NOFOLD
// RUN: triton-opt %s --triton-cpu-scalable-vectorize='min-elements=8' | FileCheck %s --check-prefix=WIDE
// RUN: triton-opt %s --triton-cpu-scalable-vectorize --canonicalize --convert-scf-to-cf --convert-index-to-llvm --triton-cpu-func-op-to-llvm --triton-cpu-get-program-id-op-to-llvm --triton-cpu-memory-op-to-llvm --convert-vector-to-llvm --finalize-memref-to-llvm --reconcile-unrealized-casts --convert-arith-to-llvm --convert-func-to-llvm --canonicalize | FileCheck %s --check-prefix=LLVM

// Strip-mining driven by AxisInfo, with prefix mask conjuncts folded into the
// loop trip count.  Nothing below matches a kernel shape: each function
// exercises one analysis fact.

// A whole-mask fold: `offs < n` is the only conjunct and it is prefix-shaped,
// so it leaves the mask entirely and becomes the trip count.  The loop body
// keeps no mask vector and no lane-index vector.
// CHECK-LABEL: tt.func public @masked_add
// CHECK:       %[[VSCALE:.*]] = vector.vscale
// CHECK:       %[[WIDTH:.*]] = arith.muli %{{.*}}, %[[VSCALE]] : index
// CHECK:       %[[BLOCK:.*]] = arith.constant 16 : i64
// CHECK:       %[[LOWER:.*]] = arith.extsi %{{.*}} : i32 to i64
// CHECK:       %[[UPPER:.*]] = arith.extsi %{{.*}} : i32 to i64
// CHECK:       %[[DIFF:.*]] = arith.subi %[[UPPER]], %[[LOWER]] : i64
// CHECK:       %[[CLAMPED:.*]] = arith.maxsi %[[DIFF]], %{{.*}} : i64
// CHECK:       %[[CAPPED:.*]] = arith.minsi %[[CLAMPED]], %[[BLOCK]] : i64
// CHECK:       %[[COUNT:.*]] = arith.minsi %{{.*}}, %[[CAPPED]] : i64
// CHECK:       %[[UB:.*]] = arith.index_cast %[[COUNT]] : i64 to index
// CHECK:       scf.for %[[I:.*]] = %{{.*}} to %[[UB]] step %[[WIDTH]]
// CHECK:         %[[TAIL:.*]] = arith.subi %[[UB]], %[[I]] : index
// CHECK:         %[[EVLIDX:.*]] = arith.minui %[[TAIL]], %[[WIDTH]] : index
// CHECK:         %[[EVL:.*]] = arith.index_cast %[[EVLIDX]] : index to i32
// CHECK:         triton_cpu.vp_load %{{.*}}, %[[EVL]] : <f32>, i32 -> vector<[4]xf32>
// CHECK:         arith.addf %{{.*}} : vector<[4]xf32>
// CHECK:         triton_cpu.vp_store %{{.*}}, %{{.*}}, %[[EVL]] : vector<[4]xf32>
// CHECK-NOT:     vector.step
// CHECK-NOT:     arith.cmpi

// The A/B control: with folding disabled the same kernel keeps the lane-index
// vector and the mask register, which is what a strip-mined lowering that does
// not use the analysis produces.
// NOFOLD-LABEL: tt.func public @masked_add
// NOFOLD:       scf.for
// NOFOLD:         vector.step : vector<[4]xindex>
// NOFOLD:         %[[MASK:.*]] = arith.cmpi slt, %{{.*}} : vector<[4]xi32>
// NOFOLD:         triton_cpu.vp_load %{{.*}}, %{{.*}}, %[[MASK]] : vector<[4]xi1>

// The logical block domain and scalable tile capacity are independent: the
// block bound remains 16 while a different plan factor changes both the loop
// step and the strip type to 8 * vscale lanes.
// WIDE-LABEL: tt.func public @masked_add
// WIDE:       %[[K:.*]] = arith.constant 8 : index
// WIDE:       %[[VSCALE:.*]] = vector.vscale
// WIDE:       %[[WIDTH:.*]] = arith.muli %[[K]], %[[VSCALE]] : index
// WIDE:       %[[BLOCK:.*]] = arith.constant 16 : i64
// WIDE:       scf.for %{{.*}} = %{{.*}} to %{{.*}} step %[[WIDTH]]
// WIDE:         triton_cpu.vp_load %{{.*}} -> vector<[8]xf32>
// WIDE:         arith.addf %{{.*}} : vector<[8]xf32>
// WIDE:         triton_cpu.vp_store %{{.*}} : vector<[8]xf32>

// LLVM-LABEL: llvm.func @masked_add
// LLVM:       "llvm.intr.vscale"
// LLVM:       "llvm.intr.vp.load"(%{{.*}}, %{{.*}}, %{{.*}}) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
// LLVM:       "llvm.intr.vp.store"(%{{.*}}, %{{.*}}, %{{.*}}, %{{.*}}) : (vector<[4]xf32>, !llvm.ptr, vector<[4]xi1>, i32) -> ()
tt.func public @masked_add(%x: !tt.ptr<f32>, %y: !tt.ptr<f32>,
                           %o: !tt.ptr<f32>, %n: i32) {
  %zero = arith.constant dense<0.000000e+00> : tensor<16xf32>
  %c16 = arith.constant 16 : i32
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %c16 : i32
  %lane = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %bv = tt.splat %base : i32 -> tensor<16xi32>
  %offs = arith.addi %bv, %lane : tensor<16xi32>
  %nv = tt.splat %n : i32 -> tensor<16xi32>
  %mask = arith.cmpi slt, %offs, %nv : tensor<16xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  %xv = tt.load %xa, %mask, %zero : tensor<16x!tt.ptr<f32>>
  %yp = tt.splat %y : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %ya = tt.addptr %yp, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  %yv = tt.load %ya, %mask, %zero : tensor<16x!tt.ptr<f32>>
  %s = arith.addf %xv, %yv : tensor<16xf32>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %oa = tt.addptr %op, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  tt.store %oa, %s, %mask : tensor<16x!tt.ptr<f32>>
  tt.return
}

// Arithmetic converts through the Elementwise trait, so a multiply-add chain
// with a broadcast scalar needs no new rule.
// CHECK-LABEL: tt.func public @saxpy
// CHECK:       scf.for
// CHECK:         vector.broadcast %{{.*}} : f32 to vector<[4]xf32>
// CHECK:         arith.mulf %{{.*}} : vector<[4]xf32>
// CHECK:         arith.addf %{{.*}} : vector<[4]xf32>
// CHECK:         triton_cpu.vp_store
tt.func public @saxpy(%x: !tt.ptr<f32>, %y: !tt.ptr<f32>, %o: !tt.ptr<f32>,
                      %a: f32, %n: i32) {
  %zero = arith.constant dense<0.000000e+00> : tensor<16xf32>
  %c16 = arith.constant 16 : i32
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %c16 : i32
  %lane = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %bv = tt.splat %base : i32 -> tensor<16xi32>
  %offs = arith.addi %bv, %lane : tensor<16xi32>
  %nv = tt.splat %n : i32 -> tensor<16xi32>
  %mask = arith.cmpi slt, %offs, %nv : tensor<16xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  %xv = tt.load %xa, %mask, %zero : tensor<16x!tt.ptr<f32>>
  %yp = tt.splat %y : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %ya = tt.addptr %yp, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  %yv = tt.load %ya, %mask, %zero : tensor<16x!tt.ptr<f32>>
  %av = tt.splat %a : f32 -> tensor<16xf32>
  %m = arith.mulf %av, %xv : tensor<16xf32>
  %s = arith.addf %m, %yv : tensor<16xf32>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %oa = tt.addptr %op, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  tt.store %oa, %s, %mask : tensor<16x!tt.ptr<f32>>
  tt.return
}

// The split, in one kernel: `offs < n` is prefix-shaped and folds, while the
// data-dependent `probe > t` cannot and stays a mask vector.  The probe load
// is guarded only by the folded conjunct, so it ends up with no mask at all.
// CHECK-LABEL: tt.func public @mixed_mask
// CHECK:       scf.for
// CHECK:         %[[PROBE:.*]] = triton_cpu.vp_load %{{.*}}, %[[E:.*]] : <f32>, i32 -> vector<[4]xf32>
// CHECK:         %[[HOT:.*]] = arith.cmpf ogt, %[[PROBE]], %{{.*}} : vector<[4]xf32>
// CHECK:         triton_cpu.vp_load %{{.*}}, %[[E]], %[[HOT]] : vector<[4]xi1>
// CHECK:         triton_cpu.vp_store %{{.*}}, %{{.*}}, %[[E]], %[[HOT]] : vector<[4]xi1>
// CHECK-NOT:     arith.cmpi slt
tt.func public @mixed_mask(%x: !tt.ptr<f32>, %o: !tt.ptr<f32>, %n: i32,
                           %t: f32) {
  %zero = arith.constant dense<0.000000e+00> : tensor<16xf32>
  %c16 = arith.constant 16 : i32
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %c16 : i32
  %lane = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %bv = tt.splat %base : i32 -> tensor<16xi32>
  %offs = arith.addi %bv, %lane : tensor<16xi32>
  %nv = tt.splat %n : i32 -> tensor<16xi32>
  %bound = arith.cmpi slt, %offs, %nv : tensor<16xi32>
  %tv = tt.splat %t : f32 -> tensor<16xf32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  %probe = tt.load %xa, %bound, %zero : tensor<16x!tt.ptr<f32>>
  %hot = arith.cmpf ogt, %probe, %tv : tensor<16xf32>
  %mask = arith.andi %bound, %hot : tensor<16xi1>
  %v = tt.load %xa, %mask, %zero : tensor<16x!tt.ptr<f32>>
  %s = arith.addf %v, %v : tensor<16xf32>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %oa = tt.addptr %op, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  tt.store %oa, %s, %mask : tensor<16x!tt.ptr<f32>>
  tt.return
}

// Two prefix bounds both fold; the trip count is their minimum, so still no
// mask vector survives.
// CHECK-LABEL: tt.func public @two_bounds
// CHECK-COUNT-3: arith.minsi
// CHECK:       scf.for
// CHECK:         triton_cpu.vp_load %{{.*}}, %{{.*}} : <f32>, i32 -> vector<[4]xf32>
// CHECK-NOT:     vector<[4]xi1>
tt.func public @two_bounds(%x: !tt.ptr<f32>, %o: !tt.ptr<f32>, %n: i32,
                          %m: i32) {
  %zero = arith.constant dense<0.000000e+00> : tensor<16xf32>
  %c16 = arith.constant 16 : i32
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %c16 : i32
  %lane = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %bv = tt.splat %base : i32 -> tensor<16xi32>
  %offs = arith.addi %bv, %lane : tensor<16xi32>
  %nv = tt.splat %n : i32 -> tensor<16xi32>
  %mv = tt.splat %m : i32 -> tensor<16xi32>
  %c1 = arith.cmpi slt, %offs, %nv : tensor<16xi32>
  %c2 = arith.cmpi slt, %offs, %mv : tensor<16xi32>
  %mask = arith.andi %c1, %c2 : tensor<16xi1>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  %v = tt.load %xa, %mask, %zero : tensor<16x!tt.ptr<f32>>
  %s = arith.mulf %v, %v : tensor<16xf32>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %oa = tt.addptr %op, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  tt.store %oa, %s, %mask : tensor<16x!tt.ptr<f32>>
  tt.return
}

// An unmasked kernel: the fold has nothing to absorb, so the trip count is the
// plain block size and no mask appears either.
// CHECK-LABEL: tt.func public @nomask_i32
// CHECK:       scf.for
// CHECK:         triton_cpu.vp_load %{{.*}}, %{{.*}} : <i32>, i32 -> vector<[4]xi32>
// CHECK:         arith.addi %{{.*}} : vector<[4]xi32>
tt.func public @nomask_i32(%x: !tt.ptr<i32>, %o: !tt.ptr<i32>) {
  %c16 = arith.constant 16 : i32
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %c16 : i32
  %lane = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %bv = tt.splat %base : i32 -> tensor<16xi32>
  %offs = arith.addi %bv, %lane : tensor<16xi32>
  %xp = tt.splat %x : !tt.ptr<i32> -> tensor<16x!tt.ptr<i32>>
  %xa = tt.addptr %xp, %offs : tensor<16x!tt.ptr<i32>>, tensor<16xi32>
  %xv = tt.load %xa : tensor<16x!tt.ptr<i32>>
  %d = arith.addi %xv, %xv : tensor<16xi32>
  %op = tt.splat %o : !tt.ptr<i32> -> tensor<16x!tt.ptr<i32>>
  %oa = tt.addptr %op, %offs : tensor<16x!tt.ptr<i32>>, tensor<16xi32>
  tt.store %oa, %d : tensor<16x!tt.ptr<i32>>
  tt.return
}

// Half the element width means twice the lanes for the same register group, so
// the strip's register footprint does not depend on the data type.
// CHECK-LABEL: tt.func public @half
// CHECK:       %[[K:.*]] = arith.constant 8 : index
// CHECK:       arith.muli %[[K]], %{{.*}} : index
// CHECK:       scf.for
// CHECK:         triton_cpu.vp_load %{{.*}} -> vector<[8]xf16>
tt.func public @half(%x: !tt.ptr<f16>, %o: !tt.ptr<f16>, %n: i32) {
  %zero = arith.constant dense<0.000000e+00> : tensor<16xf16>
  %c16 = arith.constant 16 : i32
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %c16 : i32
  %lane = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %bv = tt.splat %base : i32 -> tensor<16xi32>
  %offs = arith.addi %bv, %lane : tensor<16xi32>
  %nv = tt.splat %n : i32 -> tensor<16xi32>
  %mask = arith.cmpi slt, %offs, %nv : tensor<16xi32>
  %xp = tt.splat %x : !tt.ptr<f16> -> tensor<16x!tt.ptr<f16>>
  %xa = tt.addptr %xp, %offs : tensor<16x!tt.ptr<f16>>, tensor<16xi32>
  %v = tt.load %xa, %mask, %zero : tensor<16x!tt.ptr<f16>>
  %s = arith.addf %v, %v : tensor<16xf16>
  %op = tt.splat %o : !tt.ptr<f16> -> tensor<16x!tt.ptr<f16>>
  %oa = tt.addptr %op, %offs : tensor<16x!tt.ptr<f16>>, tensor<16xi32>
  tt.store %oa, %s, %mask : tensor<16x!tt.ptr<f16>>
  tt.return
}
