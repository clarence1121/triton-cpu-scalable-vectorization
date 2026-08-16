// Correctness probe: the original reduction observes 1.0 in masked-off lanes.
// The scalable transform may convert this function, but it must keep the mask
// residual rather than shortening the iteration space and substituting 0.0.
tt.func public @sum_other_one(%x: !tt.ptr<f32>, %o: !tt.ptr<f32>, %n: i32) {
  %c0 = arith.constant 0 : i32
  %c16 = arith.constant 16 : i32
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
