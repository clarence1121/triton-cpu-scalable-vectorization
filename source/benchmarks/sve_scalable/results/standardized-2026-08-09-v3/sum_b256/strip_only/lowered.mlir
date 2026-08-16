module {
  llvm.func @sum_to_scalar(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: i32, %arg3: i32, %arg4: i32, %arg5: i32, %arg6: i32, %arg7: i32, %arg8: i32) attributes {alignment = 128 : i64} {
    %0 = llvm.mlir.constant(0.000000e+00 : f32) : f32
    %1 = llvm.mlir.poison : vector<[4]xi64>
    %2 = llvm.mlir.constant(0 : i32) : i32
    %3 = llvm.mlir.poison : vector<[4]xi32>
    %4 = llvm.mlir.constant(256 : index) : i64
    %5 = llvm.mlir.constant(dense<0.000000e+00> : vector<[4]xf32>) : vector<[4]xf32>
    %6 = llvm.mlir.constant(4 : index) : i64
    %7 = llvm.mlir.constant(dense<true> : vector<[4]xi1>) : vector<[4]xi1>
    %8 = llvm.mlir.constant(256 : i32) : i32
    %9 = llvm.mlir.constant(0 : index) : i64
    %10 = llvm.mul %arg3, %8 : i32
    %11 = "llvm.intr.vscale"() : () -> i64
    %12 = llvm.mul %11, %6 : i64
    %13 = llvm.getelementptr %arg0[%10] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    llvm.br ^bb1(%9, %5 : i64, vector<[4]xf32>)
  ^bb1(%14: i64, %15: vector<[4]xf32>):  // 2 preds: ^bb0, ^bb2
    %16 = llvm.icmp "slt" %14, %4 : i64
    llvm.cond_br %16, ^bb2, ^bb3
  ^bb2:  // pred: ^bb1
    %17 = llvm.sub %4, %14 : i64
    %18 = llvm.intr.umin(%17, %12) : (i64, i64) -> i64
    %19 = llvm.trunc %18 : i64 to i32
    %20 = llvm.insertelement %10, %3[%2 : i32] : vector<[4]xi32>
    %21 = llvm.shufflevector %20, %3 [0, 0, 0, 0] : vector<[4]xi32> 
    %22 = llvm.intr.stepvector : vector<[4]xi64>
    %23 = llvm.insertelement %14, %1[%2 : i32] : vector<[4]xi64>
    %24 = llvm.shufflevector %23, %1 [0, 0, 0, 0] : vector<[4]xi64> 
    %25 = llvm.add %22, %24 : vector<[4]xi64>
    %26 = llvm.trunc %25 : vector<[4]xi64> to vector<[4]xi32>
    %27 = llvm.add %21, %26 : vector<[4]xi32>
    %28 = llvm.insertelement %arg2, %3[%2 : i32] : vector<[4]xi32>
    %29 = llvm.shufflevector %28, %3 [0, 0, 0, 0] : vector<[4]xi32> 
    %30 = llvm.icmp "slt" %27, %29 : vector<[4]xi32>
    %31 = llvm.getelementptr %13[%14] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %32 = "llvm.intr.vp.load"(%31, %30, %19) : (!llvm.ptr, vector<[4]xi1>, i32) -> vector<[4]xf32>
    %33 = llvm.select %30, %32, %5 : vector<[4]xi1>, vector<[4]xf32>
    %34 = "llvm.intr.vp.merge"(%7, %33, %5, %19) : (vector<[4]xi1>, vector<[4]xf32>, vector<[4]xf32>, i32) -> vector<[4]xf32>
    %35 = llvm.fadd %15, %34 : vector<[4]xf32>
    %36 = llvm.add %14, %12 : i64
    llvm.br ^bb1(%36, %35 : i64, vector<[4]xf32>)
  ^bb3:  // pred: ^bb1
    %37 = "llvm.intr.vector.reduce.fadd"(%0, %15) <{fastmathFlags = #llvm.fastmath<none>}> : (f32, vector<[4]xf32>) -> f32
    llvm.store %37, %arg1 : f32, !llvm.ptr
    llvm.return
  }
}

