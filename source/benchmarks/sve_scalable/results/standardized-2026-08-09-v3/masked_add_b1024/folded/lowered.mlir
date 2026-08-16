module {
  llvm.func @masked_add(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr, %arg3: i32, %arg4: i32, %arg5: i32, %arg6: i32, %arg7: i32, %arg8: i32, %arg9: i32) attributes {alignment = 128 : i64} {
    %0 = llvm.mlir.constant(0 : i64) : i64
    %1 = llvm.mlir.constant(1024 : i64) : i64
    %2 = llvm.mlir.constant(4 : index) : i64
    %3 = llvm.mlir.constant(dense<true> : vector<[4]xi1>) : vector<[4]xi1>
    %4 = llvm.mlir.constant(1024 : i32) : i32
    %5 = llvm.mlir.constant(0 : index) : i64
    %6 = llvm.mul %arg4, %4 : i32
    %7 = "llvm.intr.vscale"() : () -> i64
    %8 = llvm.mul %7, %2 : i64
    %9 = llvm.sext %6 : i32 to i64
    %10 = llvm.sext %arg3 : i32 to i64
    %11 = llvm.sub %10, %9 : i64
    %12 = llvm.intr.smax(%11, %0) : (i64, i64) -> i64
    %13 = llvm.intr.smin(%12, %1) : (i64, i64) -> i64
    %14 = llvm.intr.smin(%13, %1) : (i64, i64) -> i64
    %15 = llvm.getelementptr %arg0[%6] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %16 = llvm.getelementptr %arg1[%6] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %17 = llvm.getelementptr %arg2[%6] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    llvm.br ^bb1(%5 : i64)
  ^bb1(%18: i64):  // 2 preds: ^bb0, ^bb2
    %19 = llvm.icmp "slt" %18, %14 : i64
    llvm.cond_br %19, ^bb2, ^bb3
  ^bb2:  // pred: ^bb1
    %20 = llvm.sub %14, %18 : i64
    %21 = llvm.intr.umin(%20, %8) : (i64, i64) -> i64
    %22 = llvm.trunc %21 : i64 to i32
    %23 = llvm.getelementptr %15[%18] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %24 = "llvm.intr.vp.load"(%23, %3, %22) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %25 = llvm.getelementptr %16[%18] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %26 = "llvm.intr.vp.load"(%25, %3, %22) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %27 = llvm.fadd %24, %26 : vector<[4]xf32>
    %28 = llvm.getelementptr %17[%18] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    "llvm.intr.vp.store"(%27, %28, %3, %22) : (vector<[4]xf32>, !llvm.ptr, vector<[4]xi1>, i32) -> ()
    %29 = llvm.add %18, %8 : i64
    llvm.br ^bb1(%29 : i64)
  ^bb3:  // pred: ^bb1
    llvm.return
  }
}

