; ModuleID = 'benchmarks/sve_scalable/results/standardized-2026-08-09-v3/sum_b256/folded/unoptimized.ll'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define void @sum_to_scalar(ptr nofree readonly captures(none) %0, ptr nofree writeonly captures(none) %1, i32 %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8) local_unnamed_addr #0 align 128 {
  %10 = shl i32 %3, 8
  %11 = tail call i64 @llvm.vscale.i64()
  %12 = shl i64 %11, 2
  %13 = sext i32 %10 to i64
  %14 = sext i32 %2 to i64
  %15 = sub nsw i64 %14, %13
  %16 = tail call i64 @llvm.smax.i64(i64 %15, i64 0)
  %17 = tail call i64 @llvm.umin.i64(i64 %16, i64 256)
  %18 = getelementptr [4 x i8], ptr %0, i64 %13
  %.not = icmp slt i64 %15, 1
  br i1 %.not, label %._crit_edge, label %.lr.ph

.lr.ph:                                           ; preds = %9, %.lr.ph
  %19 = phi <vscale x 4 x float> [ %27, %.lr.ph ], [ zeroinitializer, %9 ]
  %20 = phi i64 [ %28, %.lr.ph ], [ 0, %9 ]
  %21 = sub i64 %17, %20
  %22 = tail call i64 @llvm.umin.i64(i64 %21, i64 %12)
  %23 = trunc i64 %22 to i32
  %24 = getelementptr [4 x i8], ptr %18, i64 %20
  %25 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %24, <vscale x 4 x i1> splat (i1 true), i32 %23)
  %26 = tail call <vscale x 4 x float> @llvm.vp.merge.nxv4f32(<vscale x 4 x i1> splat (i1 true), <vscale x 4 x float> %25, <vscale x 4 x float> zeroinitializer, i32 %23)
  %27 = fadd <vscale x 4 x float> %19, %26
  %28 = add i64 %20, %12
  %29 = icmp slt i64 %28, %17
  br i1 %29, label %.lr.ph, label %._crit_edge

._crit_edge:                                      ; preds = %.lr.ph, %9
  %.lcssa = phi <vscale x 4 x float> [ zeroinitializer, %9 ], [ %27, %.lr.ph ]
  %30 = tail call float @llvm.vector.reduce.fadd.nxv4f32(float 0.000000e+00, <vscale x 4 x float> %.lcssa)
  store float %30, ptr %1, align 4
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vscale.i64() #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.vector.reduce.fadd.nxv4f32(float, <vscale x 4 x float>) #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr captures(none), <vscale x 4 x i1>, i32) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 4 x float> @llvm.vp.merge.nxv4f32(<vscale x 4 x i1>, <vscale x 4 x float>, <vscale x 4 x float>, i32) #1

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "target-features"="+sve" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #2 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read) "target-features"="+sve" }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
