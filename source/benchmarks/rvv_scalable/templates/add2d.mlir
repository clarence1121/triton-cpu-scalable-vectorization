tt.func public @add2d(%x: !tt.ptr<f32>, %y: !tt.ptr<f32>, %o: !tt.ptr<f32>,
                      %sx: i32, %m: i32, %n: i32) {
  %rowsc = arith.constant @ROWS@ : i32
  %zero = arith.constant dense<0.000000e+00> : tensor<@ROWS@x@COLS@xf32>
  %pid = tt.get_program_id x : i32
  %rowbase = arith.muli %pid, %rowsc : i32
  %rows = tt.make_range {end = @ROWS@ : i32, start = 0 : i32} : tensor<@ROWS@xi32>
  %rb = tt.splat %rowbase : i32 -> tensor<@ROWS@xi32>
  %offm = arith.addi %rb, %rows : tensor<@ROWS@xi32>
  %offm2 = tt.expand_dims %offm {axis = 1 : i32} : tensor<@ROWS@xi32> -> tensor<@ROWS@x1xi32>
  %offmb = tt.broadcast %offm2 : tensor<@ROWS@x1xi32> -> tensor<@ROWS@x@COLS@xi32>
  %cols = tt.make_range {end = @COLS@ : i32, start = 0 : i32} : tensor<@COLS@xi32>
  %offn2 = tt.expand_dims %cols {axis = 0 : i32} : tensor<@COLS@xi32> -> tensor<1x@COLS@xi32>
  %offnb = tt.broadcast %offn2 : tensor<1x@COLS@xi32> -> tensor<@ROWS@x@COLS@xi32>
  %mv = tt.splat %m : i32 -> tensor<@ROWS@x@COLS@xi32>
  %nv = tt.splat %n : i32 -> tensor<@ROWS@x@COLS@xi32>
  %mm = arith.cmpi slt, %offmb, %mv : tensor<@ROWS@x@COLS@xi32>
  %mn = arith.cmpi slt, %offnb, %nv : tensor<@ROWS@x@COLS@xi32>
  %mask = arith.andi %mm, %mn : tensor<@ROWS@x@COLS@xi1>
  %sxv = tt.splat %sx : i32 -> tensor<@ROWS@x@COLS@xi32>
  %rowoff = arith.muli %offmb, %sxv : tensor<@ROWS@x@COLS@xi32>
  %idx = arith.addi %rowoff, %offnb : tensor<@ROWS@x@COLS@xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<@ROWS@x@COLS@x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %idx : tensor<@ROWS@x@COLS@x!tt.ptr<f32>>, tensor<@ROWS@x@COLS@xi32>
  %xv = tt.load %xa, %mask, %zero : tensor<@ROWS@x@COLS@x!tt.ptr<f32>>
  %yp = tt.splat %y : !tt.ptr<f32> -> tensor<@ROWS@x@COLS@x!tt.ptr<f32>>
  %ya = tt.addptr %yp, %idx : tensor<@ROWS@x@COLS@x!tt.ptr<f32>>, tensor<@ROWS@x@COLS@xi32>
  %yv = tt.load %ya, %mask, %zero : tensor<@ROWS@x@COLS@x!tt.ptr<f32>>
  %sum = arith.addf %xv, %yv : tensor<@ROWS@x@COLS@xf32>
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<@ROWS@x@COLS@x!tt.ptr<f32>>
  %oa = tt.addptr %op, %idx : tensor<@ROWS@x@COLS@x!tt.ptr<f32>>, tensor<@ROWS@x@COLS@xi32>
  tt.store %oa, %sum, %mask : tensor<@ROWS@x@COLS@x!tt.ptr<f32>>
  tt.return
}
