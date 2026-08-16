; ModuleID = 'benchmarks/rvv_scalable/results/standardized-2026-08-09-v6/masked_add_b128/upstream/unoptimized.ll'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p:64:64-i64:64-i128:128-n32:64-S128"
target triple = "riscv64-unknown-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define void @masked_add(ptr nofree readonly captures(none) %0, ptr nofree readonly captures(none) %1, ptr nofree writeonly captures(none) %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9) local_unnamed_addr #0 align 128 {
  %11 = shl i32 %4, 7
  %12 = insertelement <128 x i32> poison, i32 %11, i64 0
  %13 = shufflevector <128 x i32> %12, <128 x i32> poison, <128 x i32> zeroinitializer
  %14 = or disjoint <128 x i32> %13, <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31, i32 32, i32 33, i32 34, i32 35, i32 36, i32 37, i32 38, i32 39, i32 40, i32 41, i32 42, i32 43, i32 44, i32 45, i32 46, i32 47, i32 48, i32 49, i32 50, i32 51, i32 52, i32 53, i32 54, i32 55, i32 56, i32 57, i32 58, i32 59, i32 60, i32 61, i32 62, i32 63, i32 64, i32 65, i32 66, i32 67, i32 68, i32 69, i32 70, i32 71, i32 72, i32 73, i32 74, i32 75, i32 76, i32 77, i32 78, i32 79, i32 80, i32 81, i32 82, i32 83, i32 84, i32 85, i32 86, i32 87, i32 88, i32 89, i32 90, i32 91, i32 92, i32 93, i32 94, i32 95, i32 96, i32 97, i32 98, i32 99, i32 100, i32 101, i32 102, i32 103, i32 104, i32 105, i32 106, i32 107, i32 108, i32 109, i32 110, i32 111, i32 112, i32 113, i32 114, i32 115, i32 116, i32 117, i32 118, i32 119, i32 120, i32 121, i32 122, i32 123, i32 124, i32 125, i32 126, i32 127>
  %15 = insertelement <128 x i32> poison, i32 %3, i64 0
  %16 = shufflevector <128 x i32> %15, <128 x i32> poison, <128 x i32> zeroinitializer
  %17 = icmp slt <128 x i32> %14, %16
  %18 = sext i32 %11 to i64
  %19 = getelementptr [4 x i8], ptr %0, i64 %18
  %20 = tail call <128 x float> @llvm.masked.load.v128f32.p0(ptr align 4 %19, <128 x i1> %17, <128 x float> zeroinitializer)
  %21 = getelementptr [4 x i8], ptr %1, i64 %18
  %22 = tail call <128 x float> @llvm.masked.load.v128f32.p0(ptr align 4 %21, <128 x i1> %17, <128 x float> zeroinitializer)
  %23 = fadd <128 x float> %20, %22
  %24 = getelementptr [4 x i8], ptr %2, i64 %18
  tail call void @llvm.masked.store.v128f32.p0(<128 x float> %23, ptr align 4 %24, <128 x i1> %17)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <128 x float> @llvm.masked.load.v128f32.p0(ptr captures(none), <128 x i1>, <128 x float>) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.masked.store.v128f32.p0(<128 x float>, ptr captures(none), <128 x i1>) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "target-features"="+m,+v,+zbb" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read) "target-features"="+m,+v,+zbb" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write) "target-features"="+m,+v,+zbb" }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
