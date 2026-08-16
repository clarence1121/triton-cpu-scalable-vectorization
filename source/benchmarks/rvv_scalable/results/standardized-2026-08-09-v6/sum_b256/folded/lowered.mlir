module {
  llvm.func @sum_to_scalar(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: i32, %arg3: i32, %arg4: i32, %arg5: i32, %arg6: i32, %arg7: i32, %arg8: i32) attributes {alignment = 128 : i64} {
    %0 = llvm.mlir.constant(0.000000e+00 : f32) : f32
    %1 = llvm.mlir.constant(dense<0.000000e+00> : vector<[4]xf32>) : vector<[4]xf32>
    %2 = llvm.mlir.constant(0 : i64) : i64
    %3 = llvm.mlir.constant(256 : i64) : i64
    %4 = llvm.mlir.constant(4 : index) : i64
    %5 = llvm.mlir.constant(dense<true> : vector<[4]xi1>) : vector<[4]xi1>
    %6 = llvm.mlir.constant(256 : i32) : i32
    %7 = llvm.mlir.constant(0 : index) : i64
    %8 = llvm.mul %arg3, %6 : i32
    %9 = "llvm.intr.vscale"() : () -> i64
    %10 = llvm.mul %9, %4 : i64
    %11 = llvm.sext %8 : i32 to i64
    %12 = llvm.sext %arg2 : i32 to i64
    %13 = llvm.sub %12, %11 : i64
    %14 = llvm.intr.smax(%13, %2) : (i64, i64) -> i64
    %15 = llvm.intr.smin(%14, %3) : (i64, i64) -> i64
    %16 = llvm.intr.smin(%15, %3) : (i64, i64) -> i64
    %17 = llvm.getelementptr %arg0[%8] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    llvm.br ^bb1(%7, %1 : i64, vector<[4]xf32>)
  ^bb1(%18: i64, %19: vector<[4]xf32>):  // 2 preds: ^bb0, ^bb2
    %20 = llvm.icmp "slt" %18, %16 : i64
    llvm.cond_br %20, ^bb2, ^bb3
  ^bb2:  // pred: ^bb1
    %21 = llvm.sub %16, %18 : i64
    %22 = llvm.intr.umin(%21, %10) : (i64, i64) -> i64
    %23 = llvm.trunc %22 : i64 to i32
    %24 = llvm.getelementptr %17[%18] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %25 = "llvm.intr.vp.load"(%24, %5, %23) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %26 = "llvm.intr.vp.merge"(%5, %25, %1, %23) : (vector<[4]xi1>, vector<[4]xf32>, vector<[4]xf32>, i32) -> vector<[4]xf32>
    %27 = llvm.fadd %19, %26 : vector<[4]xf32>
    %28 = llvm.add %18, %10 : i64
    llvm.br ^bb1(%28, %27 : i64, vector<[4]xf32>)
  ^bb3:  // pred: ^bb1
    %29 = "llvm.intr.vector.reduce.fadd"(%0, %19) <{fastmathFlags = #llvm.fastmath<none>}> : (f32, vector<[4]xf32>) -> f32
    llvm.store %29, %arg1 : f32, !llvm.ptr
    llvm.return
  }
}

