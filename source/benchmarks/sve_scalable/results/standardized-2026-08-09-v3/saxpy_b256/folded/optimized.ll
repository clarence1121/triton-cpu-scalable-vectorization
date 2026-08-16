; ModuleID = 'benchmarks/sve_scalable/results/standardized-2026-08-09-v3/saxpy_b256/folded/unoptimized.ll'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define void @saxpy(ptr nofree readonly captures(none) %0, ptr nofree readonly captures(none) %1, ptr nofree writeonly captures(none) %2, float %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9, i32 %10) local_unnamed_addr #0 align 128 {
  %12 = shl i32 %5, 8
  %13 = tail call i64 @llvm.vscale.i64()
  %14 = shl i64 %13, 2
  %15 = sext i32 %12 to i64
  %16 = sext i32 %4 to i64
  %17 = sub nsw i64 %16, %15
  %18 = tail call i64 @llvm.smax.i64(i64 %17, i64 0)
  %19 = tail call i64 @llvm.umin.i64(i64 %18, i64 256)
  %20 = getelementptr [4 x i8], ptr %0, i64 %15
  %21 = getelementptr [4 x i8], ptr %1, i64 %15
  %22 = getelementptr [4 x i8], ptr %2, i64 %15
  %.not = icmp slt i64 %17, 1
  br i1 %.not, label %._crit_edge, label %.lr.ph

.lr.ph:                                           ; preds = %11
  %23 = insertelement <vscale x 4 x float> poison, float %3, i64 0
  %24 = shufflevector <vscale x 4 x float> %23, <vscale x 4 x float> poison, <vscale x 4 x i32> zeroinitializer
  br label %25

25:                                               ; preds = %.lr.ph, %25
  %26 = phi i64 [ 0, %.lr.ph ], [ %37, %25 ]
  %27 = sub i64 %19, %26
  %28 = tail call i64 @llvm.umin.i64(i64 %27, i64 %14)
  %29 = trunc i64 %28 to i32
  %30 = getelementptr [4 x i8], ptr %20, i64 %26
  %31 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %30, <vscale x 4 x i1> splat (i1 true), i32 %29)
  %32 = fmul <vscale x 4 x float> %24, %31
  %33 = getelementptr [4 x i8], ptr %21, i64 %26
  %34 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %33, <vscale x 4 x i1> splat (i1 true), i32 %29)
  %35 = fadd <vscale x 4 x float> %32, %34
  %36 = getelementptr [4 x i8], ptr %22, i64 %26
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %35, ptr %36, <vscale x 4 x i1> splat (i1 true), i32 %29)
  %37 = add i64 %26, %14
  %38 = icmp slt i64 %37, %19
  br i1 %38, label %25, label %._crit_edge

._crit_edge:                                      ; preds = %25, %11
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vscale.i64() #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr captures(none), <vscale x 4 x i1>, i32) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i1>, i32) #4

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "target-features"="+sve" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #2 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read) "target-features"="+sve" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write) "target-features"="+sve" }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
