; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @streaming(ptr %0, ptr %1, i32 %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9) align 128 {
  %11 = mul i32 %4, 256
  %12 = call i64 @llvm.vscale.i64()
  %13 = mul i64 %12, 4
  %14 = getelementptr float, ptr %1, i32 %11
  br label %15

15:                                               ; preds = %46, %10
  %16 = phi i64 [ %48, %46 ], [ 0, %10 ]
  %17 = icmp slt i64 %16, 256
  br i1 %17, label %18, label %49

18:                                               ; preds = %15
  %19 = sub i64 256, %16
  %20 = call i64 @llvm.umin.i64(i64 %19, i64 %13)
  %21 = trunc i64 %20 to i32
  %22 = insertelement <vscale x 4 x i32> poison, i32 %11, i32 0
  %23 = shufflevector <vscale x 4 x i32> %22, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %24 = call <vscale x 4 x i64> @llvm.stepvector.nxv4i64()
  %25 = insertelement <vscale x 4 x i64> poison, i64 %16, i32 0
  %26 = shufflevector <vscale x 4 x i64> %25, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %27 = add <vscale x 4 x i64> %24, %26
  %28 = trunc <vscale x 4 x i64> %27 to <vscale x 4 x i32>
  %29 = add <vscale x 4 x i32> %23, %28
  %30 = insertelement <vscale x 4 x i32> poison, i32 %3, i32 0
  %31 = shufflevector <vscale x 4 x i32> %30, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %32 = icmp slt <vscale x 4 x i32> %29, %31
  br label %33

33:                                               ; preds = %37, %18
  %34 = phi i32 [ %45, %37 ], [ 0, %18 ]
  %35 = phi <vscale x 4 x float> [ %44, %37 ], [ zeroinitializer, %18 ]
  %36 = icmp slt i32 %34, %2
  br i1 %36, label %37, label %46

37:                                               ; preds = %33
  %38 = mul i32 %34, 256
  %39 = add i32 %38, %11
  %40 = getelementptr float, ptr %0, i32 %39
  %41 = getelementptr float, ptr %40, i64 %16
  %42 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %41, <vscale x 4 x i1> %32, i32 %21)
  %43 = select <vscale x 4 x i1> %32, <vscale x 4 x float> %42, <vscale x 4 x float> zeroinitializer
  %44 = fadd <vscale x 4 x float> %35, %43
  %45 = add i32 %34, 1
  br label %33

46:                                               ; preds = %33
  %47 = getelementptr float, ptr %14, i64 %16
  call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %35, ptr %47, <vscale x 4 x i1> %32, i32 %21)
  %48 = add i64 %16, %13
  br label %15

49:                                               ; preds = %15
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vscale.i64() #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x i64> @llvm.stepvector.nxv4i64() #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i1>, i32) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr captures(none), <vscale x 4 x i1>, i32) #4

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
