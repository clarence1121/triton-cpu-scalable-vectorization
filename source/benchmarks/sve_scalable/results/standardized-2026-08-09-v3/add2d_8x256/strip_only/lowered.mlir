module {
  llvm.func @add2d(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr, %arg3: i32, %arg4: i32, %arg5: i32, %arg6: i32, %arg7: i32, %arg8: i32, %arg9: i32, %arg10: i32, %arg11: i32) attributes {alignment = 128 : i64} {
    %0 = llvm.mlir.poison : vector<[4]xi32>
    %1 = llvm.mlir.poison : vector<[4]xi64>
    %2 = llvm.mlir.constant(0 : i32) : i32
    %3 = llvm.mlir.poison : vector<[4]xi1>
    %4 = llvm.mlir.constant(dense<0.000000e+00> : vector<[4]xf32>) : vector<[4]xf32>
    %5 = llvm.mlir.constant(8 : index) : i64
    %6 = llvm.mlir.constant(256 : index) : i64
    %7 = llvm.mlir.constant(1 : index) : i64
    %8 = llvm.mlir.constant(4 : index) : i64
    %9 = llvm.mlir.constant(8 : i32) : i32
    %10 = llvm.mlir.constant(0 : index) : i64
    %11 = llvm.mul %arg6, %9 : i32
    %12 = "llvm.intr.vscale"() : () -> i64
    %13 = llvm.mul %12, %8 : i64
    llvm.br ^bb1(%10 : i64)
  ^bb1(%14: i64):  // 2 preds: ^bb0, ^bb5
    %15 = llvm.icmp "slt" %14, %5 : i64
    llvm.cond_br %15, ^bb2, ^bb6
  ^bb2:  // pred: ^bb1
    %16 = llvm.trunc %14 : i64 to i32
    %17 = llvm.add %11, %16 : i32
    %18 = llvm.mul %17, %arg3 : i32
    %19 = llvm.getelementptr %arg0[%18] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %20 = llvm.getelementptr %arg1[%18] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %21 = llvm.getelementptr %arg2[%18] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    llvm.br ^bb3(%10 : i64)
  ^bb3(%22: i64):  // 2 preds: ^bb2, ^bb4
    %23 = llvm.icmp "slt" %22, %6 : i64
    llvm.cond_br %23, ^bb4, ^bb5
  ^bb4:  // pred: ^bb3
    %24 = llvm.sub %6, %22 : i64
    %25 = llvm.intr.umin(%24, %13) : (i64, i64) -> i64
    %26 = llvm.trunc %25 : i64 to i32
    %27 = llvm.icmp "slt" %17, %arg4 : i32
    %28 = llvm.insertelement %27, %3[%2 : i32] : vector<[4]xi1>
    %29 = llvm.shufflevector %28, %3 [0, 0, 0, 0] : vector<[4]xi1> 
    %30 = llvm.intr.stepvector : vector<[4]xi64>
    %31 = llvm.insertelement %22, %1[%2 : i32] : vector<[4]xi64>
    %32 = llvm.shufflevector %31, %1 [0, 0, 0, 0] : vector<[4]xi64> 
    %33 = llvm.add %30, %32 : vector<[4]xi64>
    %34 = llvm.trunc %33 : vector<[4]xi64> to vector<[4]xi32>
    %35 = llvm.insertelement %arg5, %0[%2 : i32] : vector<[4]xi32>
    %36 = llvm.shufflevector %35, %0 [0, 0, 0, 0] : vector<[4]xi32> 
    %37 = llvm.icmp "slt" %34, %36 : vector<[4]xi32>
    %38 = llvm.and %29, %37 : vector<[4]xi1>
    %39 = llvm.getelementptr %19[%22] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %40 = "llvm.intr.vp.load"(%39, %38, %26) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %41 = llvm.select %38, %40, %4 : vector<[4]xi1>, vector<[4]xf32>
    %42 = llvm.getelementptr %20[%22] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %43 = "llvm.intr.vp.load"(%42, %38, %26) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %44 = llvm.select %38, %43, %4 : vector<[4]xi1>, vector<[4]xf32>
    %45 = llvm.fadd %41, %44 : vector<[4]xf32>
    %46 = llvm.getelementptr %21[%22] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    "llvm.intr.vp.store"(%45, %46, %38, %26) : (vector<[4]xf32>, !llvm.ptr, vector<[4]xi1>, i32) -> ()
    %47 = llvm.add %22, %13 : i64
    llvm.br ^bb3(%47 : i64)
  ^bb5:  // pred: ^bb3
    %48 = llvm.add %14, %7 : i64
    llvm.br ^bb1(%48 : i64)
  ^bb6:  // pred: ^bb1
    llvm.return
  }
}

