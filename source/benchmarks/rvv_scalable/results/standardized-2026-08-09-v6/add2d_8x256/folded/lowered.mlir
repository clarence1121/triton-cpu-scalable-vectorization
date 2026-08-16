module {
  llvm.func @add2d(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr, %arg3: i32, %arg4: i32, %arg5: i32, %arg6: i32, %arg7: i32, %arg8: i32, %arg9: i32, %arg10: i32, %arg11: i32) attributes {alignment = 128 : i64} {
    %0 = llvm.mlir.constant(1 : index) : i64
    %1 = llvm.mlir.constant(8 : i64) : i64
    %2 = llvm.mlir.constant(0 : i64) : i64
    %3 = llvm.mlir.constant(256 : i64) : i64
    %4 = llvm.mlir.constant(4 : index) : i64
    %5 = llvm.mlir.constant(dense<true> : vector<[4]xi1>) : vector<[4]xi1>
    %6 = llvm.mlir.constant(8 : i32) : i32
    %7 = llvm.mlir.constant(0 : index) : i64
    %8 = llvm.mul %arg6, %6 : i32
    %9 = "llvm.intr.vscale"() : () -> i64
    %10 = llvm.mul %9, %4 : i64
    %11 = llvm.sext %arg5 : i32 to i64
    %12 = llvm.intr.smax(%11, %2) : (i64, i64) -> i64
    %13 = llvm.intr.smin(%12, %3) : (i64, i64) -> i64
    %14 = llvm.intr.smin(%13, %3) : (i64, i64) -> i64
    %15 = llvm.sext %8 : i32 to i64
    %16 = llvm.sext %arg4 : i32 to i64
    %17 = llvm.sub %16, %15 : i64
    %18 = llvm.intr.smax(%17, %2) : (i64, i64) -> i64
    %19 = llvm.intr.smin(%18, %1) : (i64, i64) -> i64
    %20 = llvm.intr.smin(%19, %1) : (i64, i64) -> i64
    llvm.br ^bb1(%7 : i64)
  ^bb1(%21: i64):  // 2 preds: ^bb0, ^bb5
    %22 = llvm.icmp "slt" %21, %20 : i64
    llvm.cond_br %22, ^bb2, ^bb6
  ^bb2:  // pred: ^bb1
    %23 = llvm.trunc %21 : i64 to i32
    %24 = llvm.add %8, %23 : i32
    %25 = llvm.mul %24, %arg3 : i32
    %26 = llvm.getelementptr %arg0[%25] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %27 = llvm.getelementptr %arg1[%25] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %28 = llvm.getelementptr %arg2[%25] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    llvm.br ^bb3(%7 : i64)
  ^bb3(%29: i64):  // 2 preds: ^bb2, ^bb4
    %30 = llvm.icmp "slt" %29, %14 : i64
    llvm.cond_br %30, ^bb4, ^bb5
  ^bb4:  // pred: ^bb3
    %31 = llvm.sub %14, %29 : i64
    %32 = llvm.intr.umin(%31, %10) : (i64, i64) -> i64
    %33 = llvm.trunc %32 : i64 to i32
    %34 = llvm.getelementptr %26[%29] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %35 = "llvm.intr.vp.load"(%34, %5, %33) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %36 = llvm.getelementptr %27[%29] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %37 = "llvm.intr.vp.load"(%36, %5, %33) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %38 = llvm.fadd %35, %37 : vector<[4]xf32>
    %39 = llvm.getelementptr %28[%29] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    "llvm.intr.vp.store"(%38, %39, %5, %33) : (vector<[4]xf32>, !llvm.ptr, vector<[4]xi1>, i32) -> ()
    %40 = llvm.add %29, %10 : i64
    llvm.br ^bb3(%40 : i64)
  ^bb5:  // pred: ^bb3
    %41 = llvm.add %21, %0 : i64
    llvm.br ^bb1(%41 : i64)
  ^bb6:  // pred: ^bb1
    llvm.return
  }
}

