; ModuleID = 'benchmarks/sve_scalable/results/standardized-2026-08-09-v3/add2d_8x256/folded/unoptimized.ll'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define void @add2d(ptr nofree readonly captures(none) %0, ptr nofree readonly captures(none) %1, ptr nofree writeonly captures(none) %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9, i32 %10, i32 %11) local_unnamed_addr #0 align 128 {
  %13 = shl i32 %6, 3
  %14 = tail call i64 @llvm.vscale.i64()
  %15 = shl i64 %14, 2
  %16 = tail call i32 @llvm.smax.i32(i32 %5, i32 0)
  %17 = tail call i32 @llvm.umin.i32(i32 %16, i32 256)
  %18 = zext nneg i32 %17 to i64
  %19 = sext i32 %13 to i64
  %20 = sext i32 %4 to i64
  %21 = sub nsw i64 %20, %19
  %22 = icmp sgt i64 %21, 0
  %23 = icmp sgt i32 %5, 0
  %or.cond = select i1 %22, i1 %23, i1 false
  br i1 %or.cond, label %.lr.ph.preheader, label %._crit_edge5.split

.lr.ph.preheader:                                 ; preds = %12
  %24 = tail call i64 @llvm.umin.i64(i64 %21, i64 8)
  br label %.lr.ph

.lr.ph:                                           ; preds = %.lr.ph.preheader, %._crit_edge
  %25 = phi i64 [ %46, %._crit_edge ], [ 0, %.lr.ph.preheader ]
  %26 = trunc i64 %25 to i32
  %27 = add i32 %13, %26
  %28 = mul i32 %27, %3
  %29 = sext i32 %28 to i64
  %30 = getelementptr [4 x i8], ptr %0, i64 %29
  %31 = getelementptr [4 x i8], ptr %1, i64 %29
  %32 = getelementptr [4 x i8], ptr %2, i64 %29
  br label %33

33:                                               ; preds = %.lr.ph, %33
  %34 = phi i64 [ 0, %.lr.ph ], [ %44, %33 ]
  %35 = sub i64 %18, %34
  %36 = tail call i64 @llvm.umin.i64(i64 %35, i64 %15)
  %37 = trunc i64 %36 to i32
  %38 = getelementptr [4 x i8], ptr %30, i64 %34
  %39 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %38, <vscale x 4 x i1> splat (i1 true), i32 %37)
  %40 = getelementptr [4 x i8], ptr %31, i64 %34
  %41 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %40, <vscale x 4 x i1> splat (i1 true), i32 %37)
  %42 = fadd <vscale x 4 x float> %39, %41
  %43 = getelementptr [4 x i8], ptr %32, i64 %34
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %42, ptr %43, <vscale x 4 x i1> splat (i1 true), i32 %37)
  %44 = add i64 %34, %15
  %45 = icmp slt i64 %44, %18
  br i1 %45, label %33, label %._crit_edge

._crit_edge:                                      ; preds = %33
  %46 = add nuw nsw i64 %25, 1
  %exitcond.not = icmp eq i64 %46, %24
  br i1 %exitcond.not, label %._crit_edge5.split, label %.lr.ph

._crit_edge5.split:                               ; preds = %._crit_edge, %12
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vscale.i64() #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr captures(none), <vscale x 4 x i1>, i32) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i1>, i32) #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #5

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #5

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "target-features"="+sve" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #2 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read) "target-features"="+sve" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write) "target-features"="+sve" }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
