; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @saxpy(ptr %0, ptr %1, ptr %2, float %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9, i32 %10) align 128 {
  %12 = mul i32 %5, 256
  %13 = call i64 @llvm.vscale.i64()
  %14 = mul i64 %13, 4
  %15 = sext i32 %12 to i64
  %16 = sext i32 %4 to i64
  %17 = sub i64 %16, %15
  %18 = call i64 @llvm.smax.i64(i64 %17, i64 0)
  %19 = call i64 @llvm.smin.i64(i64 %18, i64 256)
  %20 = call i64 @llvm.smin.i64(i64 %19, i64 256)
  %21 = getelementptr float, ptr %0, i32 %12
  %22 = getelementptr float, ptr %1, i32 %12
  %23 = getelementptr float, ptr %2, i32 %12
  br label %24

24:                                               ; preds = %27, %11
  %25 = phi i64 [ %40, %27 ], [ 0, %11 ]
  %26 = icmp slt i64 %25, %20
  br i1 %26, label %27, label %41

27:                                               ; preds = %24
  %28 = sub i64 %20, %25
  %29 = call i64 @llvm.umin.i64(i64 %28, i64 %14)
  %30 = trunc i64 %29 to i32
  %31 = getelementptr float, ptr %21, i64 %25
  %32 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %31, <vscale x 4 x i1> splat (i1 true), i32 %30)
  %33 = insertelement <vscale x 4 x float> poison, float %3, i32 0
  %34 = shufflevector <vscale x 4 x float> %33, <vscale x 4 x float> poison, <vscale x 4 x i32> zeroinitializer
  %35 = fmul <vscale x 4 x float> %32, %34
  %36 = getelementptr float, ptr %22, i64 %25
  %37 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %36, <vscale x 4 x i1> splat (i1 true), i32 %30)
  %38 = fadd <vscale x 4 x float> %35, %37
  %39 = getelementptr float, ptr %23, i64 %25
  call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %38, ptr %39, <vscale x 4 x i1> splat (i1 true), i32 %30)
  %40 = add i64 %25, %14
  br label %24

41:                                               ; preds = %24
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vscale.i64() #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr captures(none), <vscale x 4 x i1>, i32) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i1>, i32) #3

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
