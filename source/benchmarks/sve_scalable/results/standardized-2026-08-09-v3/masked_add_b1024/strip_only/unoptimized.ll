; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @masked_add(ptr %0, ptr %1, ptr %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9) align 128 {
  %11 = mul i32 %4, 1024
  %12 = call i64 @llvm.vscale.i64()
  %13 = mul i64 %12, 4
  %14 = getelementptr float, ptr %0, i32 %11
  %15 = getelementptr float, ptr %1, i32 %11
  %16 = getelementptr float, ptr %2, i32 %11
  br label %17

17:                                               ; preds = %20, %10
  %18 = phi i64 [ %43, %20 ], [ 0, %10 ]
  %19 = icmp slt i64 %18, 1024
  br i1 %19, label %20, label %44

20:                                               ; preds = %17
  %21 = sub i64 1024, %18
  %22 = call i64 @llvm.umin.i64(i64 %21, i64 %13)
  %23 = trunc i64 %22 to i32
  %24 = insertelement <vscale x 4 x i32> poison, i32 %11, i32 0
  %25 = shufflevector <vscale x 4 x i32> %24, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %26 = call <vscale x 4 x i64> @llvm.stepvector.nxv4i64()
  %27 = insertelement <vscale x 4 x i64> poison, i64 %18, i32 0
  %28 = shufflevector <vscale x 4 x i64> %27, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %29 = add <vscale x 4 x i64> %26, %28
  %30 = trunc <vscale x 4 x i64> %29 to <vscale x 4 x i32>
  %31 = add <vscale x 4 x i32> %25, %30
  %32 = insertelement <vscale x 4 x i32> poison, i32 %3, i32 0
  %33 = shufflevector <vscale x 4 x i32> %32, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %34 = icmp slt <vscale x 4 x i32> %31, %33
  %35 = getelementptr float, ptr %14, i64 %18
  %36 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %35, <vscale x 4 x i1> %34, i32 %23)
  %37 = select <vscale x 4 x i1> %34, <vscale x 4 x float> %36, <vscale x 4 x float> zeroinitializer
  %38 = getelementptr float, ptr %15, i64 %18
  %39 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %38, <vscale x 4 x i1> %34, i32 %23)
  %40 = select <vscale x 4 x i1> %34, <vscale x 4 x float> %39, <vscale x 4 x float> zeroinitializer
  %41 = fadd <vscale x 4 x float> %37, %40
  %42 = getelementptr float, ptr %16, i64 %18
  call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %41, ptr %42, <vscale x 4 x i1> %34, i32 %23)
  %43 = add i64 %18, %13
  br label %17

44:                                               ; preds = %17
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
