// Correctness probe: the scalar store may alias the following tensor load, so
// the scalable transform must refuse the function and preserve program order.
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
