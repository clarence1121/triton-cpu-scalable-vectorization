; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @sum_to_scalar(ptr %0, ptr %1, i32 %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8) align 128 {
  %10 = mul i32 %3, 256
  %11 = call i64 @llvm.vscale.i64()
  %12 = mul i64 %11, 4
  %13 = getelementptr float, ptr %0, i32 %10
  br label %14

14:                                               ; preds = %18, %9
  %15 = phi i64 [ %38, %18 ], [ 0, %9 ]
  %16 = phi <vscale x 4 x float> [ %37, %18 ], [ zeroinitializer, %9 ]
  %17 = icmp slt i64 %15, 256
  br i1 %17, label %18, label %39

18:                                               ; preds = %14
  %19 = sub i64 256, %15
  %20 = call i64 @llvm.umin.i64(i64 %19, i64 %12)
  %21 = trunc i64 %20 to i32
  %22 = insertelement <vscale x 4 x i32> poison, i32 %10, i32 0
  %23 = shufflevector <vscale x 4 x i32> %22, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %24 = call <vscale x 4 x i64> @llvm.stepvector.nxv4i64()
  %25 = insertelement <vscale x 4 x i64> poison, i64 %15, i32 0
  %26 = shufflevector <vscale x 4 x i64> %25, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %27 = add <vscale x 4 x i64> %24, %26
  %28 = trunc <vscale x 4 x i64> %27 to <vscale x 4 x i32>
  %29 = add <vscale x 4 x i32> %23, %28
  %30 = insertelement <vscale x 4 x i32> poison, i32 %2, i32 0
  %31 = shufflevector <vscale x 4 x i32> %30, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %32 = icmp slt <vscale x 4 x i32> %29, %31
  %33 = getelementptr float, ptr %13, i64 %15
  %34 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %33, <vscale x 4 x i1> %32, i32 %21)
  %35 = select <vscale x 4 x i1> %32, <vscale x 4 x float> %34, <vscale x 4 x float> zeroinitializer
  %36 = call <vscale x 4 x float> @llvm.vp.merge.nxv4f32(<vscale x 4 x i1> splat (i1 true), <vscale x 4 x float> %35, <vscale x 4 x float> zeroinitializer, i32 %21)
  %37 = fadd <vscale x 4 x float> %16, %36
  %38 = add i64 %15, %12
  br label %14

39:                                               ; preds = %14
  %40 = call float @llvm.vector.reduce.fadd.nxv4f32(float 0.000000e+00, <vscale x 4 x float> %16)
  store float %40, ptr %1, align 4
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vscale.i64() #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.vector.reduce.fadd.nxv4f32(float, <vscale x 4 x float>) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x i64> @llvm.stepvector.nxv4i64() #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr captures(none), <vscale x 4 x i1>, i32) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 4 x float> @llvm.vp.merge.nxv4f32(<vscale x 4 x i1>, <vscale x 4 x float>, <vscale x 4 x float>, i32) #0

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
