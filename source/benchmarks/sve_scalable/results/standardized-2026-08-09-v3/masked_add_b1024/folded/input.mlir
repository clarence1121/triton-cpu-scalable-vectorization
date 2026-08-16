tt.func public @masked_add(%x: !tt.ptr<f32>, %y: !tt.ptr<f32>,
                           %o: !tt.ptr<f32>, %n: i32) {
  %zero = arith.constant dense<0.000000e+00> : tensor<1024xf32>
  %block = arith.constant 1024 : i32
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %block : i32
  %lane = tt.make_range {end = 1024 : i32, start = 0 : i32} : tensor<1024xi32>
  %bv = tt.splat %base : i32 -> tensor<1024xi32>
  %offs = arith.addi %bv, %lane : tensor<1024xi32>
  %nv = tt.splat %n : i32 -> tensor<1024xi32>
  %mask = arith.cmpi slt, %offs, %nv : tensor<1024xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<1024x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %offs : tensor<1024x!tt.ptr<f32>>, tensor<1024xi32>
  %xv = tt.load %xa, %mask, %zero : tensor<1024x!tt.ptr<f32>>
  %yp = tt.splat %y : !tt.ptr<f32> -> tensor<1024x!tt.ptr<f32>>
  %ya = tt.addptr %yp, %offs : tensor<1024x!tt.ptr<f32>>, tensor<1024xi32>
  %yv = tt.load %ya, %mask, %zero : tensor<1024x!tt.ptr<f32>>
  %sum = arith.addf %xv, %yv : tensor<1024xf32>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<1024x!tt.ptr<f32>>
  %oa = tt.addptr %op, %offs : tensor<1024x!tt.ptr<f32>>, tensor<1024xi32>
  tt.store %oa, %sum, %mask : tensor<1024x!tt.ptr<f32>>
  tt.return
}
