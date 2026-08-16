; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @add2d(ptr %0, ptr %1, ptr %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9, i32 %10, i32 %11) align 128 {
  %13 = mul i32 %6, 8
  %14 = call i64 @llvm.vscale.i64()
  %15 = mul i64 %14, 4
  br label %16

16:                                               ; preds = %54, %12
  %17 = phi i64 [ %55, %54 ], [ 0, %12 ]
  %18 = icmp slt i64 %17, 8
  br i1 %18, label %19, label %56

19:                                               ; preds = %16
  %20 = trunc i64 %17 to i32
  %21 = add i32 %13, %20
  %22 = mul i32 %21, %3
  %23 = getelementptr float, ptr %0, i32 %22
  %24 = getelementptr float, ptr %1, i32 %22
  %25 = getelementptr float, ptr %2, i32 %22
  br label %26

26:                                               ; preds = %29, %19
  %27 = phi i64 [ %53, %29 ], [ 0, %19 ]
  %28 = icmp slt i64 %27, 256
  br i1 %28, label %29, label %54

29:                                               ; preds = %26
  %30 = sub i64 256, %27
  %31 = call i64 @llvm.umin.i64(i64 %30, i64 %15)
  %32 = trunc i64 %31 to i32
  %33 = icmp slt i32 %21, %4
  %34 = insertelement <vscale x 4 x i1> poison, i1 %33, i32 0
  %35 = shufflevector <vscale x 4 x i1> %34, <vscale x 4 x i1> poison, <vscale x 4 x i32> zeroinitializer
  %36 = call <vscale x 4 x i64> @llvm.stepvector.nxv4i64()
  %37 = insertelement <vscale x 4 x i64> poison, i64 %27, i32 0
  %38 = shufflevector <vscale x 4 x i64> %37, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %39 = add <vscale x 4 x i64> %36, %38
  %40 = trunc <vscale x 4 x i64> %39 to <vscale x 4 x i32>
  %41 = insertelement <vscale x 4 x i32> poison, i32 %5, i32 0
  %42 = shufflevector <vscale x 4 x i32> %41, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %43 = icmp slt <vscale x 4 x i32> %40, %42
  %44 = and <vscale x 4 x i1> %35, %43
  %45 = getelementptr float, ptr %23, i64 %27
  %46 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %45, <vscale x 4 x i1> %44, i32 %32)
  %47 = select <vscale x 4 x i1> %44, <vscale x 4 x float> %46, <vscale x 4 x float> zeroinitializer
  %48 = getelementptr float, ptr %24, i64 %27
  %49 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %48, <vscale x 4 x i1> %44, i32 %32)
  %50 = select <vscale x 4 x i1> %44, <vscale x 4 x float> %49, <vscale x 4 x float> zeroinitializer
  %51 = fadd <vscale x 4 x float> %47, %50
  %52 = getelementptr float, ptr %25, i64 %27
  call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %51, ptr %52, <vscale x 4 x i1> %44, i32 %32)
  %53 = add i64 %27, %15
  br label %26

54:                                               ; preds = %26
  %55 = add i64 %17, 1
  br label %16

56:                                               ; preds = %16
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
