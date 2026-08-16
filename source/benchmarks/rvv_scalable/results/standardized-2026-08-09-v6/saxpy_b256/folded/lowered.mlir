module {
  llvm.func @saxpy(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr, %arg3: f32, %arg4: i32, %arg5: i32, %arg6: i32, %arg7: i32, %arg8: i32, %arg9: i32, %arg10: i32) attributes {alignment = 128 : i64} {
    %0 = llvm.mlir.constant(0 : i32) : i32
    %1 = llvm.mlir.poison : vector<[4]xf32>
    %2 = llvm.mlir.constant(0 : i64) : i64
    %3 = llvm.mlir.constant(256 : i64) : i64
    %4 = llvm.mlir.constant(4 : index) : i64
    %5 = llvm.mlir.constant(dense<true> : vector<[4]xi1>) : vector<[4]xi1>
    %6 = llvm.mlir.constant(256 : i32) : i32
    %7 = llvm.mlir.constant(0 : index) : i64
    %8 = llvm.mul %arg5, %6 : i32
    %9 = "llvm.intr.vscale"() : () -> i64
    %10 = llvm.mul %9, %4 : i64
    %11 = llvm.sext %8 : i32 to i64
    %12 = llvm.sext %arg4 : i32 to i64
    %13 = llvm.sub %12, %11 : i64
    %14 = llvm.intr.smax(%13, %2) : (i64, i64) -> i64
    %15 = llvm.intr.smin(%14, %3) : (i64, i64) -> i64
    %16 = llvm.intr.smin(%15, %3) : (i64, i64) -> i64
    %17 = llvm.getelementptr %arg0[%8] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %18 = llvm.getelementptr %arg1[%8] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %19 = llvm.getelementptr %arg2[%8] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    llvm.br ^bb1(%7 : i64)
  ^bb1(%20: i64):  // 2 preds: ^bb0, ^bb2
    %21 = llvm.icmp "slt" %20, %16 : i64
    llvm.cond_br %21, ^bb2, ^bb3
  ^bb2:  // pred: ^bb1
    %22 = llvm.sub %16, %20 : i64
    %23 = llvm.intr.umin(%22, %10) : (i64, i64) -> i64
    %24 = llvm.trunc %23 : i64 to i32
    %25 = llvm.getelementptr %17[%20] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %26 = "llvm.intr.vp.load"(%25, %5, %24) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %27 = llvm.insertelement %arg3, %1[%0 : i32] : vector<[4]xf32>
    %28 = llvm.shufflevector %27, %1 [0, 0, 0, 0] : vector<[4]xf32> 
    %29 = llvm.fmul %26, %28 : vector<[4]xf32>
    %30 = llvm.getelementptr %18[%20] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %31 = "llvm.intr.vp.load"(%30, %5, %24) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %32 = llvm.fadd %29, %31 : vector<[4]xf32>
    %33 = llvm.getelementptr %19[%20] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    "llvm.intr.vp.store"(%32, %33, %5, %24) : (vector<[4]xf32>, !llvm.ptr, vector<[4]xi1>, i32) -> ()
    %34 = llvm.add %20, %10 : i64
    llvm.br ^bb1(%34 : i64)
  ^bb3:  // pred: ^bb1
    llvm.return
  }
}

