tt.func public @saxpy(%x: !tt.ptr<f32>, %y: !tt.ptr<f32>,
                      %o: !tt.ptr<f32>, %a: f32, %n: i32) {
  %zero = arith.constant dense<0.000000e+00> : tensor<@BLOCK@xf32>
  %block = arith.constant @BLOCK@ : i32
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %block : i32
  %lane = tt.make_range {end = @BLOCK@ : i32, start = 0 : i32} : tensor<@BLOCK@xi32>
  %bv = tt.splat %base : i32 -> tensor<@BLOCK@xi32>
  %offs = arith.addi %bv, %lane : tensor<@BLOCK@xi32>
  %nv = tt.splat %n : i32 -> tensor<@BLOCK@xi32>
  %mask = arith.cmpi slt, %offs, %nv : tensor<@BLOCK@xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<@BLOCK@x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %offs : tensor<@BLOCK@x!tt.ptr<f32>>, tensor<@BLOCK@xi32>
  %xv = tt.load %xa, %mask, %zero : tensor<@BLOCK@x!tt.ptr<f32>>
  %yp = tt.splat %y : !tt.ptr<f32> -> tensor<@BLOCK@x!tt.ptr<f32>>
  %ya = tt.addptr %yp, %offs : tensor<@BLOCK@x!tt.ptr<f32>>, tensor<@BLOCK@xi32>
  %yv = tt.load %ya, %mask, %zero : tensor<@BLOCK@x!tt.ptr<f32>>
  %av = tt.splat %a : f32 -> tensor<@BLOCK@xf32>
  %scaled = arith.mulf %xv, %av : tensor<@BLOCK@xf32>
  %sum = arith.addf %scaled, %yv : tensor<@BLOCK@xf32>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<@BLOCK@x!tt.ptr<f32>>
  %oa = tt.addptr %op, %offs : tensor<@BLOCK@x!tt.ptr<f32>>, tensor<@BLOCK@xi32>
  tt.store %oa, %sum, %mask : tensor<@BLOCK@x!tt.ptr<f32>>
  tt.return
}
