; ModuleID = 'benchmarks/sve_scalable/results/standardized-2026-08-09-v3/streaming_b256_k1/strip_only/unoptimized.ll'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define void @streaming(ptr nofree readonly captures(none) %0, ptr nofree writeonly captures(none) %1, i32 %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9) local_unnamed_addr #0 align 128 {
  %11 = shl i32 %4, 8
  %12 = tail call i64 @llvm.vscale.i64()
  %13 = shl i64 %12, 2
  %14 = sext i32 %11 to i64
  %15 = getelementptr [4 x i8], ptr %1, i64 %14
  %16 = insertelement <vscale x 4 x i32> poison, i32 %11, i64 0
  %17 = shufflevector <vscale x 4 x i32> %16, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %18 = tail call <vscale x 4 x i64> @llvm.stepvector.nxv4i64()
  %19 = insertelement <vscale x 4 x i32> poison, i32 %3, i64 0
  %20 = shufflevector <vscale x 4 x i32> %19, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %21 = icmp sgt i32 %2, 0
  br i1 %21, label %.lr.ph.us.preheader, label %.split

.lr.ph.us.preheader:                              ; preds = %10
  %wide.trip.count = zext nneg i32 %2 to i64
  br label %.lr.ph.us

.lr.ph.us:                                        ; preds = %.lr.ph.us.preheader, %._crit_edge.us
  %22 = phi i64 [ %42, %._crit_edge.us ], [ 0, %.lr.ph.us.preheader ]
  %23 = sub i64 256, %22
  %24 = tail call i64 @llvm.umin.i64(i64 %23, i64 %13)
  %25 = trunc i64 %24 to i32
  %26 = insertelement <vscale x 4 x i64> poison, i64 %22, i64 0
  %27 = shufflevector <vscale x 4 x i64> %26, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %28 = add <vscale x 4 x i64> %18, %27
  %29 = trunc <vscale x 4 x i64> %28 to <vscale x 4 x i32>
  %30 = add <vscale x 4 x i32> %17, %29
  %31 = icmp slt <vscale x 4 x i32> %30, %20
  %invariant.gep.us = getelementptr [4 x i8], ptr %0, i64 %22
  br label %32

32:                                               ; preds = %.lr.ph.us, %32
  %indvars.iv = phi i64 [ 0, %.lr.ph.us ], [ %indvars.iv.next, %32 ]
  %33 = phi <vscale x 4 x float> [ zeroinitializer, %.lr.ph.us ], [ %40, %32 ]
  %34 = trunc nuw nsw i64 %indvars.iv to i32
  %35 = add i32 %4, %34
  %36 = shl i32 %35, 8
  %37 = sext i32 %36 to i64
  %gep.us = getelementptr [4 x i8], ptr %invariant.gep.us, i64 %37
  %38 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %gep.us, <vscale x 4 x i1> %31, i32 %25)
  %39 = select <vscale x 4 x i1> %31, <vscale x 4 x float> %38, <vscale x 4 x float> zeroinitializer
  %40 = fadd <vscale x 4 x float> %33, %39
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %exitcond.not = icmp eq i64 %indvars.iv.next, %wide.trip.count
  br i1 %exitcond.not, label %._crit_edge.us, label %32

._crit_edge.us:                                   ; preds = %32
  %41 = getelementptr [4 x i8], ptr %15, i64 %22
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %40, ptr %41, <vscale x 4 x i1> %31, i32 %25)
  %42 = add i64 %22, %13
  %43 = icmp slt i64 %42, 256
  br i1 %43, label %.lr.ph.us, label %.split3.us

.split:                                           ; preds = %10, %.split
  %44 = phi i64 [ %55, %.split ], [ 0, %10 ]
  %45 = sub i64 256, %44
  %46 = tail call i64 @llvm.umin.i64(i64 %45, i64 %13)
  %47 = trunc i64 %46 to i32
  %48 = insertelement <vscale x 4 x i64> poison, i64 %44, i64 0
  %49 = shufflevector <vscale x 4 x i64> %48, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %50 = add <vscale x 4 x i64> %18, %49
  %51 = trunc <vscale x 4 x i64> %50 to <vscale x 4 x i32>
  %52 = add <vscale x 4 x i32> %17, %51
  %53 = icmp slt <vscale x 4 x i32> %52, %20
  %54 = getelementptr [4 x i8], ptr %15, i64 %44
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> zeroinitializer, ptr %54, <vscale x 4 x i1> %53, i32 %47)
  %55 = add i64 %44, %13
  %56 = icmp slt i64 %55, 256
  br i1 %56, label %.split, label %.split3.us

.split3.us:                                       ; preds = %.split, %._crit_edge.us
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vscale.i64() #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x i64> @llvm.stepvector.nxv4i64() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i1>, i32) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr captures(none), <vscale x 4 x i1>, i32) #5

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "target-features"="+sve" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #2 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) "target-features"="+sve" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write) "target-features"="+sve" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read) "target-features"="+sve" }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
