tt.func public @add2d(%x: !tt.ptr<f32>, %y: !tt.ptr<f32>, %o: !tt.ptr<f32>,
                      %sx: i32, %m: i32, %n: i32) {
  %rowsc = arith.constant 8 : i32
  %zero = arith.constant dense<0.000000e+00> : tensor<8x256xf32>
  %pid = tt.get_program_id x : i32
  %rowbase = arith.muli %pid, %rowsc : i32
  %rows = tt.make_range {end = 8 : i32, start = 0 : i32} : tensor<8xi32>
  %rb = tt.splat %rowbase : i32 -> tensor<8xi32>
  %offm = arith.addi %rb, %rows : tensor<8xi32>
  %offm2 = tt.expand_dims %offm {axis = 1 : i32} : tensor<8xi32> -> tensor<8x1xi32>
  %offmb = tt.broadcast %offm2 : tensor<8x1xi32> -> tensor<8x256xi32>
  %cols = tt.make_range {end = 256 : i32, start = 0 : i32} : tensor<256xi32>
  %offn2 = tt.expand_dims %cols {axis = 0 : i32} : tensor<256xi32> -> tensor<1x256xi32>
  %offnb = tt.broadcast %offn2 : tensor<1x256xi32> -> tensor<8x256xi32>
  %mv = tt.splat %m : i32 -> tensor<8x256xi32>
  %nv = tt.splat %n : i32 -> tensor<8x256xi32>
  %mm = arith.cmpi slt, %offmb, %mv : tensor<8x256xi32>
  %mn = arith.cmpi slt, %offnb, %nv : tensor<8x256xi32>
  %mask = arith.andi %mm, %mn : tensor<8x256xi1>
  %sxv = tt.splat %sx : i32 -> tensor<8x256xi32>
  %rowoff = arith.muli %offmb, %sxv : tensor<8x256xi32>
  %idx = arith.addi %rowoff, %offnb : tensor<8x256xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<8x256x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %idx : tensor<8x256x!tt.ptr<f32>>, tensor<8x256xi32>
  %xv = tt.load %xa, %mask, %zero : tensor<8x256x!tt.ptr<f32>>
  %yp = tt.splat %y : !tt.ptr<f32> -> tensor<8x256x!tt.ptr<f32>>
  %ya = tt.addptr %yp, %idx : tensor<8x256x!tt.ptr<f32>>, tensor<8x256xi32>
  %yv = tt.load %ya, %mask, %zero : tensor<8x256x!tt.ptr<f32>>
  %sum = arith.addf %xv, %yv : tensor<8x256xf32>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<8x256x!tt.ptr<f32>>
  %oa = tt.addptr %op, %idx : tensor<8x256x!tt.ptr<f32>>, tensor<8x256xi32>
  tt.store %oa, %sum, %mask : tensor<8x256x!tt.ptr<f32>>
  tt.return
}
