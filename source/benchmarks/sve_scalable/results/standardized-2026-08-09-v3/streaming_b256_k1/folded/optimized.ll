; ModuleID = 'benchmarks/sve_scalable/results/standardized-2026-08-09-v3/streaming_b256_k1/folded/unoptimized.ll'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define void @streaming(ptr nofree readonly captures(none) %0, ptr nofree writeonly captures(none) %1, i32 %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9) local_unnamed_addr #0 align 128 {
  %11 = shl i32 %4, 8
  %12 = tail call i64 @llvm.vscale.i64()
  %13 = shl i64 %12, 2
  %14 = sext i32 %11 to i64
  %15 = sext i32 %3 to i64
  %16 = sub nsw i64 %15, %14
  %17 = tail call i64 @llvm.smax.i64(i64 %16, i64 0)
  %18 = tail call i64 @llvm.umin.i64(i64 %17, i64 256)
  %19 = getelementptr [4 x i8], ptr %1, i64 %14
  %.not = icmp slt i64 %16, 1
  br i1 %.not, label %._crit_edge5, label %.lr.ph4

.lr.ph4:                                          ; preds = %10
  %20 = icmp sgt i32 %2, 0
  br i1 %20, label %.lr.ph.us.preheader, label %.lr.ph4.split

.lr.ph.us.preheader:                              ; preds = %.lr.ph4
  %wide.trip.count = zext nneg i32 %2 to i64
  br label %.lr.ph.us

.lr.ph.us:                                        ; preds = %.lr.ph.us.preheader, %._crit_edge.us
  %21 = phi i64 [ %34, %._crit_edge.us ], [ 0, %.lr.ph.us.preheader ]
  %22 = sub i64 %18, %21
  %23 = tail call i64 @llvm.umin.i64(i64 %22, i64 %13)
  %24 = trunc i64 %23 to i32
  %invariant.gep.us = getelementptr [4 x i8], ptr %0, i64 %21
  br label %25

25:                                               ; preds = %.lr.ph.us, %25
  %indvars.iv = phi i64 [ 0, %.lr.ph.us ], [ %indvars.iv.next, %25 ]
  %26 = phi <vscale x 4 x float> [ zeroinitializer, %.lr.ph.us ], [ %32, %25 ]
  %27 = trunc nuw nsw i64 %indvars.iv to i32
  %28 = add i32 %4, %27
  %29 = shl i32 %28, 8
  %30 = sext i32 %29 to i64
  %gep.us = getelementptr [4 x i8], ptr %invariant.gep.us, i64 %30
  %31 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %gep.us, <vscale x 4 x i1> splat (i1 true), i32 %24)
  %32 = fadd <vscale x 4 x float> %26, %31
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1
  %exitcond.not = icmp eq i64 %indvars.iv.next, %wide.trip.count
  br i1 %exitcond.not, label %._crit_edge.us, label %25

._crit_edge.us:                                   ; preds = %25
  %33 = getelementptr [4 x i8], ptr %19, i64 %21
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %32, ptr %33, <vscale x 4 x i1> splat (i1 true), i32 %24)
  %34 = add i64 %21, %13
  %35 = icmp slt i64 %34, %18
  br i1 %35, label %.lr.ph.us, label %._crit_edge5

.lr.ph4.split:                                    ; preds = %.lr.ph4, %.lr.ph4.split
  %36 = phi i64 [ %41, %.lr.ph4.split ], [ 0, %.lr.ph4 ]
  %37 = sub i64 %18, %36
  %38 = tail call i64 @llvm.umin.i64(i64 %37, i64 %13)
  %39 = trunc i64 %38 to i32
  %40 = getelementptr [4 x i8], ptr %19, i64 %36
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> zeroinitializer, ptr %40, <vscale x 4 x i1> splat (i1 true), i32 %39)
  %41 = add i64 %36, %13
  %42 = icmp slt i64 %41, %18
  br i1 %42, label %.lr.ph4.split, label %._crit_edge5

._crit_edge5:                                     ; preds = %.lr.ph4.split, %._crit_edge.us, %10
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vscale.i64() #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i1>, i32) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr captures(none), <vscale x 4 x i1>, i32) #4

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "target-features"="+sve" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #2 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write) "target-features"="+sve" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read) "target-features"="+sve" }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
