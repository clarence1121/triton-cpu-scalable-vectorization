; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @sum_to_scalar(ptr %0, ptr %1, i32 %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8) align 128 {
  %10 = mul i32 %3, 256
  %11 = call i64 @llvm.vscale.i64()
  %12 = mul i64 %11, 4
  %13 = sext i32 %10 to i64
  %14 = sext i32 %2 to i64
  %15 = sub i64 %14, %13
  %16 = call i64 @llvm.smax.i64(i64 %15, i64 0)
  %17 = call i64 @llvm.smin.i64(i64 %16, i64 256)
  %18 = call i64 @llvm.smin.i64(i64 %17, i64 256)
  %19 = getelementptr float, ptr %0, i32 %10
  br label %20

20:                                               ; preds = %24, %9
  %21 = phi i64 [ %32, %24 ], [ 0, %9 ]
  %22 = phi <vscale x 4 x float> [ %31, %24 ], [ zeroinitializer, %9 ]
  %23 = icmp slt i64 %21, %18
  br i1 %23, label %24, label %33

24:                                               ; preds = %20
  %25 = sub i64 %18, %21
  %26 = call i64 @llvm.umin.i64(i64 %25, i64 %12)
  %27 = trunc i64 %26 to i32
  %28 = getelementptr float, ptr %19, i64 %21
  %29 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %28, <vscale x 4 x i1> splat (i1 true), i32 %27)
  %30 = call <vscale x 4 x float> @llvm.vp.merge.nxv4f32(<vscale x 4 x i1> splat (i1 true), <vscale x 4 x float> %29, <vscale x 4 x float> zeroinitializer, i32 %27)
  %31 = fadd <vscale x 4 x float> %22, %30
  %32 = add i64 %21, %12
  br label %20

33:                                               ; preds = %20
  %34 = call float @llvm.vector.reduce.fadd.nxv4f32(float 0.000000e+00, <vscale x 4 x float> %22)
  store float %34, ptr %1, align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vscale.i64() #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.vector.reduce.fadd.nxv4f32(float, <vscale x 4 x float>) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr captures(none), <vscale x 4 x i1>, i32) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 4 x float> @llvm.vp.merge.nxv4f32(<vscale x 4 x i1>, <vscale x 4 x float>, <vscale x 4 x float>, i32) #0

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
