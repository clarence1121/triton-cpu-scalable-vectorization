// RUN: triton-opt %s --triton-cpu-scalable-vectorize --canonicalize | FileCheck %s

// A prefix mask may not shorten a reduction when the masked load's `other`
// differs from the combining identity.  Keep the mask residual so the
// original 1.0 contribution remains observable in every inactive block lane.
// CHECK-LABEL: tt.func public @sum_other_one
// CHECK-DAG:   vector.step
// CHECK-DAG:   %[[ONE:.*]] = arith.constant dense<1.000000e+00> : vector<[4]xf32>
// CHECK:       %[[LOAD:.*]] = triton_cpu.vp_load {{.*}}, %[[MASK:.*]] : vector<[4]xi1>
// CHECK:       %[[VALUE:.*]] = arith.select %[[MASK]], %[[LOAD]], %[[ONE]]
// CHECK:       triton_cpu.vp_merge %[[VALUE]]
tt.func public @sum_other_one(%x: !tt.ptr<f32>, %o: !tt.ptr<f32>, %n: i32) {
  %c0 = arith.constant 0 : i32
  %one = arith.constant dense<1.000000e+00> : tensor<16xf32>
  %lane = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %nv = tt.splat %n : i32 -> tensor<16xi32>
  %mask = arith.cmpi slt, %lane, %nv : tensor<16xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %lane : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  %v = tt.load %xa, %mask, %one : tensor<16x!tt.ptr<f32>>
  %sum = "tt.reduce" (%v) <{axis = 0 : i32}> ({
  ^bb0(%a: f32, %b: f32):
    %r = arith.addf %a, %b : f32
    tt.reduce.return %r : f32
  }) : (tensor<16xf32>) -> f32
  %op = tt.addptr %o, %c0 : !tt.ptr<f32>, i32
  tt.store %op, %sum : !tt.ptr<f32>
  tt.return
}

// An arbitrary scalar store is not a reduction output and cannot be moved
// across following tensor work without alias analysis.  Reject the whole
// scalable conversion and preserve the original order.
// CHECK-LABEL: tt.func public @scalar_store_before_load
// CHECK-NOT:   scf.for
// CHECK:       tt.store %arg0, %{{.*}} : !tt.ptr<f32>
// CHECK:       tt.load
// CHECK-NOT:   triton_cpu.vp_load
// CHECK:       tt.return
tt.func public @scalar_store_before_load(%x: !tt.ptr<f32>, %o: !tt.ptr<f32>,
                                         %n: i32) {
  %c42 = arith.constant 4.200000e+01 : f32
  %zero = arith.constant dense<0.000000e+00> : tensor<16xf32>
  tt.store %x, %c42 : !tt.ptr<f32>
  %lane = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32>
  %nv = tt.splat %n : i32 -> tensor<16xi32>
  %mask = arith.cmpi slt, %lane, %nv : tensor<16xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %lane : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  %v = tt.load %xa, %mask, %zero : tensor<16x!tt.ptr<f32>>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<16x!tt.ptr<f32>>
  %oa = tt.addptr %op, %lane : tensor<16x!tt.ptr<f32>>, tensor<16xi32>
  tt.store %oa, %v, %mask : tensor<16x!tt.ptr<f32>>
  tt.return
}
