// RUN: triton-opt %s --triton-cpu-scalable-vectorize | FileCheck %s
// RUN: triton-opt %s --triton-cpu-scalable-vectorize='fold-prefix-mask=false' | FileCheck %s --check-prefix=NOFOLD

// Structures beyond straight-line code: a loop the kernel itself carries, and
// a reduction, which ends a stage because a block-wide value cannot stay live
// across it once the block is strip-mined.

// A kernel-carried loop is interchanged with the strip loop: strips outside,
// this loop inside, accumulator at strip type.  The prefix mask still folds
// into the outer trip count, so the inner body carries no mask at all.
// CHECK-LABEL: tt.func public @streaming
// CHECK:       %[[UB:.*]] = arith.index_cast %{{.*}} : i64 to index
// CHECK:       scf.for %[[I:.*]] = %{{.*}} to %[[UB]] step %[[W:.*]] {
// CHECK:         %[[EVL:.*]] = arith.index_cast %{{.*}} : index to i32
// CHECK:         scf.for %{{.*}} = %{{.*}} to %{{.*}} step %{{.*}} iter_args(%[[ACC:.*]] = %{{.*}}) -> (vector<[4]xf32>)
// CHECK:           triton_cpu.vp_load %{{.*}}, %[[EVL]] : <f32>, i32 -> vector<[4]xf32>
// CHECK:           arith.addf %[[ACC]], %{{.*}} : vector<[4]xf32>
// CHECK:           scf.yield %{{.*}} : vector<[4]xf32>
// CHECK:         }
// CHECK:         triton_cpu.vp_store %{{.*}}, %{{.*}}, %[[EVL]]
// Even with folding off the interchange stands; only the mask comes back.
// NOFOLD-LABEL: tt.func public @streaming
// NOFOLD:       scf.for
// NOFOLD:         scf.for
// NOFOLD:           triton_cpu.vp_load %{{.*}}, %{{.*}}, %{{.*}} : vector<[4]xi1>
tt.func public @streaming(%x: !tt.ptr<f32>, %o: !tt.ptr<f32>, %k: i32, %n: i32) {
  %c0 = arith.constant 0 : i32
  %c1 = arith.constant 1 : i32
  %c16 = arith.constant 16 : i32
  %zero = arith.constant dense<0.000000e+00> : tensor<16xf32>
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %c16 : i32
  %lane = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %bv = tt.splat %base : i32 -> tensor<16xi32>
  %offs = arith.addi %bv, %lane : tensor<16xi32>
  %nv = tt.splat %n : i32 -> tensor<16xi32>
  %mask = arith.cmpi slt, %offs, %nv : tensor<16xi32>
  %acc = scf.for %i = %c0 to %k step %c1
      iter_args(%a = %zero) -> (tensor<16xf32>) : i32 {
    %row = arith.muli %i, %c16 : i32
    %rv = tt.splat %row : i32 -> tensor<16xi32>
    %ro = arith.addi %rv, %offs : tensor<16xi32>
    %xp = tt.splat %x : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
    %xa = tt.addptr %xp, %ro : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
    %v = tt.load %xa, %mask, %zero : tensor<16x!tt.ptr<f32>>
    %s = arith.addf %a, %v : tensor<16xf32>
    scf.yield %s : tensor<16xf32>
  }
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %oa = tt.addptr %op, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  tt.store %oa, %acc, %mask : tensor<16x!tt.ptr<f32>>
  tt.return
}

// A reduction becomes a strip-carried vector accumulator plus one horizontal
// combine after the loop.  vp_merge substitutes the neutral element in lanes
// at or beyond evl: a store drops those lanes, but an accumulator would keep
// their garbage, and neutralising them this way needs no lane-index vector.
// CHECK-LABEL: tt.func public @sum_to_scalar
// CHECK:       %[[NEUTRAL:.*]] = arith.constant dense<0.000000e+00> : vector<[4]xf32>
// CHECK:       %[[SUM:.*]] = scf.for %{{.*}} iter_args(%[[ACC:.*]] = %[[NEUTRAL]]) -> (vector<[4]xf32>)
// CHECK:         %[[V:.*]] = triton_cpu.vp_load
// CHECK:         %[[SAFE:.*]] = triton_cpu.vp_merge %[[V]], %[[NEUTRAL]], %{{.*}} : vector<[4]xf32>
// CHECK:         %[[NEXT:.*]] = arith.addf %[[ACC]], %[[SAFE]] : vector<[4]xf32>
// CHECK:         scf.yield %[[NEXT]]
// CHECK:       vector.reduction <add>, %[[SUM]] : vector<[4]xf32> into f32
// CHECK-NOT:   vector.step
tt.func public @sum_to_scalar(%x: !tt.ptr<f32>, %o: !tt.ptr<f32>, %n: i32) {
  %c0 = arith.constant 0 : i32
  %c16 = arith.constant 16 : i32
  %zero = arith.constant dense<0.000000e+00> : tensor<16xf32>
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %c16 : i32
  %lane = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %bv = tt.splat %base : i32 -> tensor<16xi32>
  %offs = arith.addi %bv, %lane : tensor<16xi32>
  %nv = tt.splat %n : i32 -> tensor<16xi32>
  %mask = arith.cmpi slt, %offs, %nv : tensor<16xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  %v = tt.load %xa, %mask, %zero : tensor<16x!tt.ptr<f32>>
  %s = "tt.reduce" (%v) <{axis = 0 : i32}> ({
  ^bb0(%a: f32, %b: f32):
    %r = arith.addf %a, %b : f32
    tt.reduce.return %r : f32
  }) : (tensor<16xf32>) -> f32
  %op = tt.addptr %o, %c0 : !tt.ptr<f32>, i32
  tt.store %op, %s : !tt.ptr<f32>
  tt.return
}

// Softmax: two reductions mean three stages, so three strip loops, each one
// re-reading the input.  That is the price of keeping the register footprint
// independent of BLOCK -- the block-wide value simply cannot be held.  Note
// the neutral element differs per reduction: -inf for the max, zero for the
// sum.
// Each accumulator's neutral element is emitted just before the loop that
// seeds with it, so these follow program order rather than being CHECK-DAG.
// CHECK-LABEL: tt.func public @softmax
// CHECK:       %[[NINF:.*]] = arith.constant dense<0xFF800000> : vector<[4]xf32>
// CHECK:       %[[M:.*]] = scf.for {{.*}} iter_args(%{{.*}} = %[[NINF]])
// CHECK:         triton_cpu.vp_merge %{{.*}}, %[[NINF]]
// CHECK:         arith.maximumf
// CHECK:       vector.reduction <maximumf>, %[[M]]
// CHECK:       %[[ZERO:.*]] = arith.constant dense<0.000000e+00> : vector<[4]xf32>
// CHECK:       %[[S:.*]] = scf.for {{.*}} iter_args(%{{.*}} = %[[ZERO]])
// CHECK:         math.exp
// CHECK:         triton_cpu.vp_merge %{{.*}}, %[[ZERO]]
// CHECK:         arith.addf
// CHECK:       vector.reduction <add>, %[[S]]
// CHECK:       scf.for
// CHECK:         arith.divf
// CHECK:         triton_cpu.vp_store
tt.func public @softmax(%x: !tt.ptr<f32>, %o: !tt.ptr<f32>, %n: i32) {
  %c16 = arith.constant 16 : i32
  %ninf = arith.constant dense<0xFF800000> : tensor<16xf32>
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %c16 : i32
  %lane = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %bv = tt.splat %base : i32 -> tensor<16xi32>
  %offs = arith.addi %bv, %lane : tensor<16xi32>
  %nv = tt.splat %n : i32 -> tensor<16xi32>
  %mask = arith.cmpi slt, %offs, %nv : tensor<16xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  %v = tt.load %xa, %mask, %ninf : tensor<16x!tt.ptr<f32>>
  %m = "tt.reduce" (%v) <{axis = 0 : i32}> ({
  ^bb0(%a: f32, %b: f32):
    %r = arith.maximumf %a, %b : f32
    tt.reduce.return %r : f32
  }) : (tensor<16xf32>) -> f32
  %mv = tt.splat %m : f32 -> tensor<16xf32>
  %v2 = tt.load %xa, %mask, %ninf : tensor<16x!tt.ptr<f32>>
  %shifted = arith.subf %v2, %mv : tensor<16xf32>
  %e = math.exp %shifted : tensor<16xf32>
  %s = "tt.reduce" (%e) <{axis = 0 : i32}> ({
  ^bb0(%a2: f32, %b2: f32):
    %r2 = arith.addf %a2, %b2 : f32
    tt.reduce.return %r2 : f32
  }) : (tensor<16xf32>) -> f32
  %sv = tt.splat %s : f32 -> tensor<16xf32>
  %v3 = tt.load %xa, %mask, %ninf : tensor<16x!tt.ptr<f32>>
  %shifted2 = arith.subf %v3, %mv : tensor<16xf32>
  %e2 = math.exp %shifted2 : tensor<16xf32>
  %r3 = arith.divf %e2, %sv : tensor<16xf32>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %oa = tt.addptr %op, %offs : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  tt.store %oa, %r3, %mask : tensor<16x!tt.ptr<f32>>
  tt.return
}
