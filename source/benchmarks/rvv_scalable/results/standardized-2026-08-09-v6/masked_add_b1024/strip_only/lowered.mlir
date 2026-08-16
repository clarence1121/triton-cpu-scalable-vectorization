module {
  llvm.func @masked_add(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr, %arg3: i32, %arg4: i32, %arg5: i32, %arg6: i32, %arg7: i32, %arg8: i32, %arg9: i32) attributes {alignment = 128 : i64} {
    %0 = llvm.mlir.poison : vector<[4]xi64>
    %1 = llvm.mlir.constant(0 : i32) : i32
    %2 = llvm.mlir.poison : vector<[4]xi32>
    %3 = llvm.mlir.constant(dense<0.000000e+00> : vector<[4]xf32>) : vector<[4]xf32>
    %4 = llvm.mlir.constant(1024 : index) : i64
    %5 = llvm.mlir.constant(4 : index) : i64
    %6 = llvm.mlir.constant(1024 : i32) : i32
    %7 = llvm.mlir.constant(0 : index) : i64
    %8 = llvm.mul %arg4, %6 : i32
    %9 = "llvm.intr.vscale"() : () -> i64
    %10 = llvm.mul %9, %5 : i64
    %11 = llvm.getelementptr %arg0[%8] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %12 = llvm.getelementptr %arg1[%8] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %13 = llvm.getelementptr %arg2[%8] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    llvm.br ^bb1(%7 : i64)
  ^bb1(%14: i64):  // 2 preds: ^bb0, ^bb2
    %15 = llvm.icmp "slt" %14, %4 : i64
    llvm.cond_br %15, ^bb2, ^bb3
  ^bb2:  // pred: ^bb1
    %16 = llvm.sub %4, %14 : i64
    %17 = llvm.intr.umin(%16, %10) : (i64, i64) -> i64
    %18 = llvm.trunc %17 : i64 to i32
    %19 = llvm.insertelement %8, %2[%1 : i32] : vector<[4]xi32>
    %20 = llvm.shufflevector %19, %2 [0, 0, 0, 0] : vector<[4]xi32> 
    %21 = llvm.intr.stepvector : vector<[4]xi64>
    %22 = llvm.insertelement %14, %0[%1 : i32] : vector<[4]xi64>
    %23 = llvm.shufflevector %22, %0 [0, 0, 0, 0] : vector<[4]xi64> 
    %24 = llvm.add %21, %23 : vector<[4]xi64>
    %25 = llvm.trunc %24 : vector<[4]xi64> to vector<[4]xi32>
    %26 = llvm.add %20, %25 : vector<[4]xi32>
    %27 = llvm.insertelement %arg3, %2[%1 : i32] : vector<[4]xi32>
    %28 = llvm.shufflevector %27, %2 [0, 0, 0, 0] : vector<[4]xi32> 
    %29 = llvm.icmp "slt" %26, %28 : vector<[4]xi32>
    %30 = llvm.getelementptr %11[%14] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %31 = "llvm.intr.vp.load"(%30, %29, %18) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %32 = llvm.select %29, %31, %3 : vector<[4]xi1>, vector<[4]xf32>
    %33 = llvm.getelementptr %12[%14] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %34 = "llvm.intr.vp.load"(%33, %29, %18) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %35 = llvm.select %29, %34, %3 : vector<[4]xi1>, vector<[4]xf32>
    %36 = llvm.fadd %32, %35 : vector<[4]xf32>
    %37 = llvm.getelementptr %13[%14] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    "llvm.intr.vp.store"(%36, %37, %29, %18) : (vector<[4]xf32>, !llvm.ptr, vector<[4]xi1>, i32) -> ()
    %38 = llvm.add %14, %10 : i64
    llvm.br ^bb1(%38 : i64)
  ^bb3:  // pred: ^bb1
    llvm.return
  }
}

