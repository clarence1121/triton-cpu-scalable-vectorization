; ModuleID = 'benchmarks/sve_scalable/results/standardized-2026-08-09-v3/saxpy_b256/strip_only/unoptimized.ll'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define void @saxpy(ptr nofree readonly captures(none) %0, ptr nofree readonly captures(none) %1, ptr nofree writeonly captures(none) %2, float %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9, i32 %10) local_unnamed_addr #0 align 128 {
  %12 = shl i32 %5, 8
  %13 = tail call i64 @llvm.vscale.i64()
  %14 = shl i64 %13, 2
  %15 = sext i32 %12 to i64
  %16 = getelementptr [4 x i8], ptr %0, i64 %15
  %17 = getelementptr [4 x i8], ptr %1, i64 %15
  %18 = getelementptr [4 x i8], ptr %2, i64 %15
  %19 = insertelement <vscale x 4 x i32> poison, i32 %12, i64 0
  %20 = shufflevector <vscale x 4 x i32> %19, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %21 = tail call <vscale x 4 x i64> @llvm.stepvector.nxv4i64()
  %22 = insertelement <vscale x 4 x i32> poison, i32 %4, i64 0
  %23 = shufflevector <vscale x 4 x i32> %22, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %24 = insertelement <vscale x 4 x float> poison, float %3, i64 0
  %25 = shufflevector <vscale x 4 x float> %24, <vscale x 4 x float> poison, <vscale x 4 x i32> zeroinitializer
  br label %26

26:                                               ; preds = %11, %26
  %27 = phi i64 [ 0, %11 ], [ %46, %26 ]
  %28 = sub i64 256, %27
  %29 = tail call i64 @llvm.umin.i64(i64 %28, i64 %14)
  %30 = trunc i64 %29 to i32
  %31 = insertelement <vscale x 4 x i64> poison, i64 %27, i64 0
  %32 = shufflevector <vscale x 4 x i64> %31, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %33 = add <vscale x 4 x i64> %21, %32
  %34 = trunc <vscale x 4 x i64> %33 to <vscale x 4 x i32>
  %35 = add <vscale x 4 x i32> %20, %34
  %36 = icmp slt <vscale x 4 x i32> %35, %23
  %37 = getelementptr [4 x i8], ptr %16, i64 %27
  %38 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %37, <vscale x 4 x i1> %36, i32 %30)
  %39 = select <vscale x 4 x i1> %36, <vscale x 4 x float> %38, <vscale x 4 x float> zeroinitializer
  %40 = fmul <vscale x 4 x float> %25, %39
  %41 = getelementptr [4 x i8], ptr %17, i64 %27
  %42 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %41, <vscale x 4 x i1> %36, i32 %30)
  %43 = select <vscale x 4 x i1> %36, <vscale x 4 x float> %42, <vscale x 4 x float> zeroinitializer
  %44 = fadd <vscale x 4 x float> %43, %40
  %45 = getelementptr [4 x i8], ptr %18, i64 %27
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %44, ptr %45, <vscale x 4 x i1> %36, i32 %30)
  %46 = add i64 %27, %14
  %47 = icmp slt i64 %46, 256
  br i1 %47, label %26, label %48

48:                                               ; preds = %26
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
