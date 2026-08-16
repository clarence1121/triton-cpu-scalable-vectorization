module {
  llvm.func @saxpy(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr, %arg3: f32, %arg4: i32, %arg5: i32, %arg6: i32, %arg7: i32, %arg8: i32, %arg9: i32, %arg10: i32) attributes {alignment = 128 : i64} {
    %0 = llvm.mlir.poison : vector<[4]xf32>
    %1 = llvm.mlir.poison : vector<[4]xi64>
    %2 = llvm.mlir.constant(0 : i32) : i32
    %3 = llvm.mlir.poison : vector<[4]xi32>
    %4 = llvm.mlir.constant(dense<0.000000e+00> : vector<[4]xf32>) : vector<[4]xf32>
    %5 = llvm.mlir.constant(256 : index) : i64
    %6 = llvm.mlir.constant(4 : index) : i64
    %7 = llvm.mlir.constant(256 : i32) : i32
    %8 = llvm.mlir.constant(0 : index) : i64
    %9 = llvm.mul %arg5, %7 : i32
    %10 = "llvm.intr.vscale"() : () -> i64
    %11 = llvm.mul %10, %6 : i64
    %12 = llvm.getelementptr %arg0[%9] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %13 = llvm.getelementptr %arg1[%9] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %14 = llvm.getelementptr %arg2[%9] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    llvm.br ^bb1(%8 : i64)
  ^bb1(%15: i64):  // 2 preds: ^bb0, ^bb2
    %16 = llvm.icmp "slt" %15, %5 : i64
    llvm.cond_br %16, ^bb2, ^bb3
  ^bb2:  // pred: ^bb1
    %17 = llvm.sub %5, %15 : i64
    %18 = llvm.intr.umin(%17, %11) : (i64, i64) -> i64
    %19 = llvm.trunc %18 : i64 to i32
    %20 = llvm.insertelement %9, %3[%2 : i32] : vector<[4]xi32>
    %21 = llvm.shufflevector %20, %3 [0, 0, 0, 0] : vector<[4]xi32> 
    %22 = llvm.intr.stepvector : vector<[4]xi64>
    %23 = llvm.insertelement %15, %1[%2 : i32] : vector<[4]xi64>
    %24 = llvm.shufflevector %23, %1 [0, 0, 0, 0] : vector<[4]xi64> 
    %25 = llvm.add %22, %24 : vector<[4]xi64>
    %26 = llvm.trunc %25 : vector<[4]xi64> to vector<[4]xi32>
    %27 = llvm.add %21, %26 : vector<[4]xi32>
    %28 = llvm.insertelement %arg4, %3[%2 : i32] : vector<[4]xi32>
    %29 = llvm.shufflevector %28, %3 [0, 0, 0, 0] : vector<[4]xi32> 
    %30 = llvm.icmp "slt" %27, %29 : vector<[4]xi32>
    %31 = llvm.getelementptr %12[%15] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %32 = "llvm.intr.vp.load"(%31, %30, %19) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %33 = llvm.select %30, %32, %4 : vector<[4]xi1>, vector<[4]xf32>
    %34 = llvm.insertelement %arg3, %0[%2 : i32] : vector<[4]xf32>
    %35 = llvm.shufflevector %34, %0 [0, 0, 0, 0] : vector<[4]xf32> 
    %36 = llvm.fmul %33, %35 : vector<[4]xf32>
    %37 = llvm.getelementptr %13[%15] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %38 = "llvm.intr.vp.load"(%37, %30, %19) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %39 = llvm.select %30, %38, %4 : vector<[4]xi1>, vector<[4]xf32>
    %40 = llvm.fadd %36, %39 : vector<[4]xf32>
    %41 = llvm.getelementptr %14[%15] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    "llvm.intr.vp.store"(%40, %41, %30, %19) : (vector<[4]xf32>, !llvm.ptr, vector<[4]xi1>, i32) -> ()
    %42 = llvm.add %15, %11 : i64
    llvm.br ^bb1(%42 : i64)
  ^bb3:  // pred: ^bb1
    llvm.return
  }
}

