module {
  llvm.func @masked_add(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr, %arg3: i32, %arg4: i32, %arg5: i32, %arg6: i32, %arg7: i32, %arg8: i32, %arg9: i32) attributes {alignment = 128 : i64} {
    %0 = llvm.mlir.constant(0 : i32) : i32
    %1 = llvm.mlir.poison : vector<64xi32>
    %2 = llvm.mlir.constant(dense<0.000000e+00> : vector<64xf32>) : vector<64xf32>
    %3 = llvm.mlir.constant(64 : i32) : i32
    %4 = llvm.mlir.constant(dense<[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63]> : vector<64xi32>) : vector<64xi32>
    %5 = llvm.mul %arg4, %3 : i32
    %6 = llvm.insertelement %5, %1[%0 : i32] : vector<64xi32>
    %7 = llvm.shufflevector %6, %1 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] : vector<64xi32> 
    %8 = llvm.add %7, %4 : vector<64xi32>
    %9 = llvm.insertelement %arg3, %1[%0 : i32] : vector<64xi32>
    %10 = llvm.shufflevector %9, %1 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] : vector<64xi32> 
    %11 = llvm.icmp "slt" %8, %10 : vector<64xi32>
    %12 = llvm.getelementptr %arg0[%5] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %13 = llvm.intr.masked.load %12, %11, %2 {alignment = 4 : i32} : (!llvm.ptr, vector<64xi1>, vector<64xf32>) -> vector<64xf32>
    %14 = llvm.getelementptr %arg1[%5] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    %15 = llvm.intr.masked.load %14, %11, %2 {alignment = 4 : i32} : (!llvm.ptr, vector<64xi1>, vector<64xf32>) -> vector<64xf32>
    %16 = llvm.fadd %13, %15 : vector<64xf32>
    %17 = llvm.getelementptr %arg2[%5] : (!llvm.ptr, i32) -> !llvm.ptr, f32
    llvm.intr.masked.store %16, %17, %11 {alignment = 4 : i32} : vector<64xf32>, vector<64xi1> into !llvm.ptr
    llvm.return
  }
}

