; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @saxpy(ptr %0, ptr %1, ptr %2, float %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9, i32 %10) align 128 {
  %12 = mul i32 %5, 256
  %13 = call i64 @llvm.vscale.i64()
  %14 = mul i64 %13, 4
  %15 = getelementptr float, ptr %0, i32 %12
  %16 = getelementptr float, ptr %1, i32 %12
  %17 = getelementptr float, ptr %2, i32 %12
  br label %18

18:                                               ; preds = %21, %11
  %19 = phi i64 [ %47, %21 ], [ 0, %11 ]
  %20 = icmp slt i64 %19, 256
  br i1 %20, label %21, label %48

21:                                               ; preds = %18
  %22 = sub i64 256, %19
  %23 = call i64 @llvm.umin.i64(i64 %22, i64 %14)
  %24 = trunc i64 %23 to i32
  %25 = insertelement <vscale x 4 x i32> poison, i32 %12, i32 0
  %26 = shufflevector <vscale x 4 x i32> %25, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %27 = call <vscale x 4 x i64> @llvm.stepvector.nxv4i64()
  %28 = insertelement <vscale x 4 x i64> poison, i64 %19, i32 0
  %29 = shufflevector <vscale x 4 x i64> %28, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %30 = add <vscale x 4 x i64> %27, %29
  %31 = trunc <vscale x 4 x i64> %30 to <vscale x 4 x i32>
  %32 = add <vscale x 4 x i32> %26, %31
  %33 = insertelement <vscale x 4 x i32> poison, i32 %4, i32 0
  %34 = shufflevector <vscale x 4 x i32> %33, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %35 = icmp slt <vscale x 4 x i32> %32, %34
  %36 = getelementptr float, ptr %15, i64 %19
  %37 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %36, <vscale x 4 x i1> %35, i32 %24)
  %38 = select <vscale x 4 x i1> %35, <vscale x 4 x float> %37, <vscale x 4 x float> zeroinitializer
  %39 = insertelement <vscale x 4 x float> poison, float %3, i32 0
  %40 = shufflevector <vscale x 4 x float> %39, <vscale x 4 x float> poison, <vscale x 4 x i32> zeroinitializer
  %41 = fmul <vscale x 4 x float> %38, %40
  %42 = getelementptr float, ptr %16, i64 %19
  %43 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %42, <vscale x 4 x i1> %35, i32 %24)
  %44 = select <vscale x 4 x i1> %35, <vscale x 4 x float> %43, <vscale x 4 x float> zeroinitializer
  %45 = fadd <vscale x 4 x float> %41, %44
  %46 = getelementptr float, ptr %17, i64 %19
  call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %45, ptr %46, <vscale x 4 x i1> %35, i32 %24)
  %47 = add i64 %19, %14
  br label %18

48:                                               ; preds = %18
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vscale.i64() #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x i64> @llvm.stepvector.nxv4i64() #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr captures(none), <vscale x 4 x i1>, i32) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i1>, i32) #4

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
