module {
  llvm.func @streaming(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: i32, %arg3: i32, %arg4: i32, %arg5: i32, %arg6: i32, %arg7: i32, %arg8: i32, %arg9: i32) attributes {alignment = 128 : i64} {
    %0 = llvm.mlir.poison : vector<[4]xi64>
    %1 = llvm.mlir.poison : vector<[4]xi32>
    %2 = llvm.mlir.constant(256 : index) : i64
    %3 = llvm.mlir.constant(dense<0.000000e+00> : vector<[4]xf32>) : vector<[4]xf32>
    %4 = llvm.mlir.constant(4 : index) : i64
    %5 = llvm.mlir.constant(256 : i32) : i32
    %6 = llvm.mlir.constant(1 : i32) : i32
    %7 = llvm.mlir.constant(0 : i32) : i32
    %8 = llvm.mlir.constant(0 : index) : i64
    %9 = llvm.mul %arg4, %5 : i32
    %10 = "llvm.intr.vscale"() : () -> i64
    %11 = llvm.mul %10, %4 : i64
    %12 = llvm.getelementptr %arg1[%9] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    llvm.br ^bb1(%8 : i64)
  ^bb1(%13: i64):  // 2 preds: ^bb0, ^bb5
    %14 = llvm.icmp "slt" %13, %2 : i64
    llvm.cond_br %14, ^bb2, ^bb6
  ^bb2:  // pred: ^bb1
    %15 = llvm.sub %2, %13 : i64
    %16 = llvm.intr.umin(%15, %11) : (i64, i64) -> i64
    %17 = llvm.trunc %16 : i64 to i32
    %18 = llvm.insertelement %9, %1[%7 : i32] : vector<[4]xi32>
    %19 = llvm.shufflevector %18, %1 [0, 0, 0, 0] : vector<[4]xi32> 
    %20 = llvm.intr.stepvector : vector<[4]xi64>
    %21 = llvm.insertelement %13, %0[%7 : i32] : vector<[4]xi64>
    %22 = llvm.shufflevector %21, %0 [0, 0, 0, 0] : vector<[4]xi64> 
    %23 = llvm.add %20, %22 : vector<[4]xi64>
    %24 = llvm.trunc %23 : vector<[4]xi64> to vector<[4]xi32>
    %25 = llvm.add %19, %24 : vector<[4]xi32>
    %26 = llvm.insertelement %arg3, %1[%7 : i32] : vector<[4]xi32>
    %27 = llvm.shufflevector %26, %1 [0, 0, 0, 0] : vector<[4]xi32> 
    %28 = llvm.icmp "slt" %25, %27 : vector<[4]xi32>
    llvm.br ^bb3(%7, %3 : i32, vector<[4]xf32>)
  ^bb3(%29: i32, %30: vector<[4]xf32>):  // 2 preds: ^bb2, ^bb4
    %31 = llvm.icmp "slt" %29, %arg2 : i32
    llvm.cond_br %31, ^bb4, ^bb5
  ^bb4:  // pred: ^bb3
    %32 = llvm.mul %29, %5 : i32
    %33 = llvm.add %32, %9 : i32
    %34 = llvm.getelementptr %arg0[%33] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %35 = llvm.getelementptr %34[%13] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %36 = "llvm.intr.vp.load"(%35, %28, %17) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %37 = llvm.select %28, %36, %3 : vector<[4]xi1>, vector<[4]xf32>
    %38 = llvm.fadd %30, %37 : vector<[4]xf32>
    %39 = llvm.add %29, %6 : i32
    llvm.br ^bb3(%39, %38 : i32, vector<[4]xf32>)
  ^bb5:  // pred: ^bb3
    %40 = llvm.getelementptr %12[%13] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    "llvm.intr.vp.store"(%30, %40, %28, %17) : (vector<[4]xf32>, !llvm.ptr, vector<[4]xi1>, i32) -> ()
    %41 = llvm.add %13, %11 : i64
    llvm.br ^bb1(%41 : i64)
  ^bb6:  // pred: ^bb1
    llvm.return
  }
}

