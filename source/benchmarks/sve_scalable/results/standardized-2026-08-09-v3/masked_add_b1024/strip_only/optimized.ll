; ModuleID = 'benchmarks/sve_scalable/results/standardized-2026-08-09-v3/masked_add_b1024/strip_only/unoptimized.ll'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define void @masked_add(ptr nofree readonly captures(none) %0, ptr nofree readonly captures(none) %1, ptr nofree writeonly captures(none) %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9) local_unnamed_addr #0 align 128 {
  %11 = shl i32 %4, 10
  %12 = tail call i64 @llvm.vscale.i64()
  %13 = shl i64 %12, 2
  %14 = sext i32 %11 to i64
  %15 = getelementptr [4 x i8], ptr %0, i64 %14
  %16 = getelementptr [4 x i8], ptr %1, i64 %14
  %17 = getelementptr [4 x i8], ptr %2, i64 %14
  %18 = insertelement <vscale x 4 x i32> poison, i32 %11, i64 0
  %19 = shufflevector <vscale x 4 x i32> %18, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %20 = tail call <vscale x 4 x i64> @llvm.stepvector.nxv4i64()
  %21 = insertelement <vscale x 4 x i32> poison, i32 %3, i64 0
  %22 = shufflevector <vscale x 4 x i32> %21, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  br label %23

23:                                               ; preds = %10, %23
  %24 = phi i64 [ 0, %10 ], [ %41, %23 ]
  %25 = sub i64 1024, %24
  %26 = tail call i64 @llvm.umin.i64(i64 %25, i64 %13)
  %27 = trunc i64 %26 to i32
  %28 = insertelement <vscale x 4 x i64> poison, i64 %24, i64 0
  %29 = shufflevector <vscale x 4 x i64> %28, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %30 = add <vscale x 4 x i64> %20, %29
  %31 = trunc <vscale x 4 x i64> %30 to <vscale x 4 x i32>
  %32 = add <vscale x 4 x i32> %19, %31
  %33 = icmp slt <vscale x 4 x i32> %32, %22
  %34 = getelementptr [4 x i8], ptr %15, i64 %24
  %35 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %34, <vscale x 4 x i1> %33, i32 %27)
  %36 = getelementptr [4 x i8], ptr %16, i64 %24
  %37 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %36, <vscale x 4 x i1> %33, i32 %27)
  %38 = fadd <vscale x 4 x float> %35, %37
  %39 = select <vscale x 4 x i1> %33, <vscale x 4 x float> %38, <vscale x 4 x float> zeroinitializer
  %40 = getelementptr [4 x i8], ptr %17, i64 %24
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %39, ptr %40, <vscale x 4 x i1> %33, i32 %27)
  %41 = add i64 %24, %13
  %42 = icmp slt i64 %41, 1024
  br i1 %42, label %23, label %43

43:                                               ; preds = %23
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vscale.i64() #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x i64> @llvm.stepvector.nxv4i64() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr captures(none), <vscale x 4 x i1>, i32) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i1>, i32) #5

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "target-features"="+sve" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #2 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) "target-features"="+sve" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read) "target-features"="+sve" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write) "target-features"="+sve" }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
