module {
  llvm.func @streaming(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: i32, %arg3: i32, %arg4: i32, %arg5: i32, %arg6: i32, %arg7: i32, %arg8: i32, %arg9: i32) attributes {alignment = 128 : i64} {
    %0 = llvm.mlir.constant(dense<0.000000e+00> : vector<[4]xf32>) : vector<[4]xf32>
    %1 = llvm.mlir.constant(0 : i64) : i64
    %2 = llvm.mlir.constant(256 : i64) : i64
    %3 = llvm.mlir.constant(4 : index) : i64
    %4 = llvm.mlir.constant(dense<true> : vector<[4]xi1>) : vector<[4]xi1>
    %5 = llvm.mlir.constant(256 : i32) : i32
    %6 = llvm.mlir.constant(1 : i32) : i32
    %7 = llvm.mlir.constant(0 : i32) : i32
    %8 = llvm.mlir.constant(0 : index) : i64
    %9 = llvm.mul %arg4, %5 : i32
    %10 = "llvm.intr.vscale"() : () -> i64
    %11 = llvm.mul %10, %3 : i64
    %12 = llvm.sext %9 : i32 to i64
    %13 = llvm.sext %arg3 : i32 to i64
    %14 = llvm.sub %13, %12 : i64
    %15 = llvm.intr.smax(%14, %1) : (i64, i64) -> i64
    %16 = llvm.intr.smin(%15, %2) : (i64, i64) -> i64
    %17 = llvm.intr.smin(%16, %2) : (i64, i64) -> i64
    %18 = llvm.getelementptr %arg1[%9] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    llvm.br ^bb1(%8 : i64)
  ^bb1(%19: i64):  // 2 preds: ^bb0, ^bb5
    %20 = llvm.icmp "slt" %19, %17 : i64
    llvm.cond_br %20, ^bb2, ^bb6
  ^bb2:  // pred: ^bb1
    %21 = llvm.sub %17, %19 : i64
    %22 = llvm.intr.umin(%21, %11) : (i64, i64) -> i64
    %23 = llvm.trunc %22 : i64 to i32
    llvm.br ^bb3(%7, %0 : i32, vector<[4]xf32>)
  ^bb3(%24: i32, %25: vector<[4]xf32>):  // 2 preds: ^bb2, ^bb4
    %26 = llvm.icmp "slt" %24, %arg2 : i32
    llvm.cond_br %26, ^bb4, ^bb5
  ^bb4:  // pred: ^bb3
    %27 = llvm.mul %24, %5 : i32
    %28 = llvm.add %27, %9 : i32
    %29 = llvm.getelementptr %arg0[%28] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %30 = llvm.getelementptr %29[%19] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %31 = "llvm.intr.vp.load"(%30, %4, %23) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %32 = llvm.fadd %25, %31 : vector<[4]xf32>
    %33 = llvm.add %24, %6 : i32
    llvm.br ^bb3(%33, %32 : i32, vector<[4]xf32>)
  ^bb5:  // pred: ^bb3
    %34 = llvm.getelementptr %18[%19] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    "llvm.intr.vp.store"(%25, %34, %4, %23) : (vector<[4]xf32>, !llvm.ptr, vector<[4]xi1>, i32) -> ()
    %35 = llvm.add %19, %11 : i64
    llvm.br ^bb1(%35 : i64)
  ^bb6:  // pred: ^bb1
    llvm.return
  }
}

