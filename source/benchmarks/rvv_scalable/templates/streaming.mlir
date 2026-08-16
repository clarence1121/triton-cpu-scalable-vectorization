tt.func public @streaming(%x: !tt.ptr<f32>, %o: !tt.ptr<f32>, %k: i32, %n: i32) {
  %c0 = arith.constant 0 : i32
  %c1 = arith.constant 1 : i32
  %block = arith.constant @BLOCK@ : i32
  %zero = arith.constant dense<0.000000e+00> : tensor<@BLOCK@xf32>
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %block : i32
  %lane = tt.make_range {end = @BLOCK@ : i32, start = 0 : i32} : tensor<@BLOCK@xi32>
  %bv = tt.splat %base : i32 -> tensor<@BLOCK@xi32>
  %offs = arith.addi %bv, %lane : tensor<@BLOCK@xi32>
  %nv = tt.splat %n : i32 -> tensor<@BLOCK@xi32>
  %mask = arith.cmpi slt, %offs, %nv : tensor<@BLOCK@xi32>
  %acc = scf.for %i = %c0 to %k step %c1
      iter_args(%a = %zero) -> (tensor<@BLOCK@xf32>) : i32 {
    %row = arith.muli %i, %block : i32
    %rv = tt.splat %row : i32 -> tensor<@BLOCK@xi32>
    %ro = arith.addi %rv, %offs : tensor<@BLOCK@xi32>
    %xp = tt.splat %x : !tt.ptr<f32> -> tensor<@BLOCK@x!tt.ptr<f32>>
    %xa = tt.addptr %xp, %ro : tensor<@BLOCK@x!tt.ptr<f32>>, tensor<@BLOCK@xi32>
    %v = tt.load %xa, %mask, %zero : tensor<@BLOCK@x!tt.ptr<f32>>
    %s = arith.addf %a, %v : tensor<@BLOCK@xf32>
    scf.yield %s : tensor<@BLOCK@xf32>
  }
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<@BLOCK@x!tt.ptr<f32>>
  %oa = tt.addptr %op, %offs : tensor<@BLOCK@x!tt.ptr<f32>>, tensor<@BLOCK@xi32>
  tt.store %oa, %acc, %mask : tensor<@BLOCK@x!tt.ptr<f32>>
  tt.return
}
