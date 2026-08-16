; ModuleID = 'benchmarks/sve_scalable/results/standardized-2026-08-09-v3/masked_add_b1024/folded/unoptimized.ll'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define void @masked_add(ptr nofree readonly captures(none) %0, ptr nofree readonly captures(none) %1, ptr nofree writeonly captures(none) %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9) local_unnamed_addr #0 align 128 {
  %11 = shl i32 %4, 10
  %12 = tail call i64 @llvm.vscale.i64()
  %13 = shl i64 %12, 2
  %14 = sext i32 %11 to i64
  %15 = sext i32 %3 to i64
  %16 = sub nsw i64 %15, %14
  %17 = tail call i64 @llvm.smax.i64(i64 %16, i64 0)
  %18 = tail call i64 @llvm.umin.i64(i64 %17, i64 1024)
  %19 = getelementptr [4 x i8], ptr %0, i64 %14
  %20 = getelementptr [4 x i8], ptr %1, i64 %14
  %21 = getelementptr [4 x i8], ptr %2, i64 %14
  %.not = icmp slt i64 %16, 1
  br i1 %.not, label %._crit_edge, label %.lr.ph

.lr.ph:                                           ; preds = %10, %.lr.ph
  %22 = phi i64 [ %32, %.lr.ph ], [ 0, %10 ]
  %23 = sub i64 %18, %22
  %24 = tail call i64 @llvm.umin.i64(i64 %23, i64 %13)
  %25 = trunc i64 %24 to i32
  %26 = getelementptr [4 x i8], ptr %19, i64 %22
  %27 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %26, <vscale x 4 x i1> splat (i1 true), i32 %25)
  %28 = getelementptr [4 x i8], ptr %20, i64 %22
  %29 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %28, <vscale x 4 x i1> splat (i1 true), i32 %25)
  %30 = fadd <vscale x 4 x float> %27, %29
  %31 = getelementptr [4 x i8], ptr %21, i64 %22
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %30, ptr %31, <vscale x 4 x i1> splat (i1 true), i32 %25)
  %32 = add i64 %22, %13
  %33 = icmp slt i64 %32, %18
  br i1 %33, label %.lr.ph, label %._crit_edge

._crit_edge:                                      ; preds = %.lr.ph, %10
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
