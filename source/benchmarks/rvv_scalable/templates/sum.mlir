tt.func public @sum_to_scalar(%x: !tt.ptr<f32>, %o: !tt.ptr<f32>, %n: i32) {
  %c0 = arith.constant 0 : i32
  %block = arith.constant @BLOCK@ : i32
  %zero = arith.constant dense<0.000000e+00> : tensor<@BLOCK@xf32>
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %block : i32
  %lane = tt.make_range {end = @BLOCK@ : i32, start = 0 : i32} : tensor<@BLOCK@xi32>
  %bv = tt.splat %base : i32 -> tensor<@BLOCK@xi32>
  %offs = arith.addi %bv, %lane : tensor<@BLOCK@xi32>
  %nv = tt.splat %n : i32 -> tensor<@BLOCK@xi32>
  %mask = arith.cmpi slt, %offs, %nv : tensor<@BLOCK@xi32>
  %xp = tt.splat %x : !tt.ptr<f32> -> tensor<@BLOCK@x!tt.ptr<f32>>
  %xa = tt.addptr %xp, %offs : tensor<@BLOCK@x!tt.ptr<f32>>, tensor<@BLOCK@xi32>
  %v = tt.load %xa, %mask, %zero : tensor<@BLOCK@x!tt.ptr<f32>>
  %sum = "tt.reduce" (%v) <{axis = 0 : i32}> ({
  ^bb0(%a: f32, %b: f32):
    %r = arith.addf %a, %b : f32
    tt.reduce.return %r : f32
  }) : (tensor<@BLOCK@xf32>) -> f32
  %op = tt.addptr %o, %c0 : !tt.ptr<f32>, i32
  tt.store %op, %sum : !tt.ptr<f32>
  tt.return
}
