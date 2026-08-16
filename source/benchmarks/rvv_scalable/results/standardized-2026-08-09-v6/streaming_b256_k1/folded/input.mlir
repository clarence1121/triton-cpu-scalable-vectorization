tt.func public @streaming(%x: !tt.ptr<f32>, %o: !tt.ptr<f32>, %k: i32, %n: i32) {
  %c0 = arith.constant 0 : i32
  %c1 = arith.constant 1 : i32
  %block = arith.constant 256 : i32
  %zero = arith.constant dense<0.000000e+00> : tensor<256xf32>
  %pid = tt.get_program_id x : i32
  %base = arith.muli %pid, %block : i32
  %lane = tt.make_range {end = 256 : i32, start = 0 : i32} : tensor<256xi32>
  %bv = tt.splat %base : i32 -> tensor<256xi32>
  %offs = arith.addi %bv, %lane : tensor<256xi32>
  %nv = tt.splat %n : i32 -> tensor<256xi32>
  %mask = arith.cmpi slt, %offs, %nv : tensor<256xi32>
  %acc = scf.for %i = %c0 to %k step %c1
      iter_args(%a = %zero) -> (tensor<256xf32>) : i32 {
    %row = arith.muli %i, %block : i32
    %rv = tt.splat %row : i32 -> tensor<256xi32>
    %ro = arith.addi %rv, %offs : tensor<256xi32>
    %xp = tt.splat %x : !tt.ptr<f32> -> tensor<256x!tt.ptr<f32>>
    %xa = tt.addptr %xp, %ro : tensor<256x!tt.ptr<f32>>, tensor<256xi32>
    %v = tt.load %xa, %mask, %zero : tensor<256x!tt.ptr<f32>>
    %s = arith.addf %a, %v : tensor<256xf32>
    scf.yield %s : tensor<256xf32>
  }
  %op = tt.splat %o : !tt.ptr<f32> -> tensor<256x!tt.ptr<f32>>
  %oa = tt.addptr %op, %offs : tensor<256x!tt.ptr<f32>>, tensor<256xi32>
  tt.store %oa, %acc, %mask : tensor<256x!tt.ptr<f32>>
  tt.return
}
