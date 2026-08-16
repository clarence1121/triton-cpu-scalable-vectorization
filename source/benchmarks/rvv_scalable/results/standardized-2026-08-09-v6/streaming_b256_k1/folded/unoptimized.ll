; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @streaming(ptr %0, ptr %1, i32 %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9) align 128 {
  %11 = mul i32 %4, 256
  %12 = call i64 @llvm.vscale.i64()
  %13 = mul i64 %12, 4
  %14 = sext i32 %11 to i64
  %15 = sext i32 %3 to i64
  %16 = sub i64 %15, %14
  %17 = call i64 @llvm.smax.i64(i64 %16, i64 0)
  %18 = call i64 @llvm.smin.i64(i64 %17, i64 256)
  %19 = call i64 @llvm.smin.i64(i64 %18, i64 256)
  %20 = getelementptr float, ptr %1, i32 %11
  br label %21

21:                                               ; preds = %40, %10
  %22 = phi i64 [ %42, %40 ], [ 0, %10 ]
  %23 = icmp slt i64 %22, %19
  br i1 %23, label %24, label %43

24:                                               ; preds = %21
  %25 = sub i64 %19, %22
  %26 = call i64 @llvm.umin.i64(i64 %25, i64 %13)
  %27 = trunc i64 %26 to i32
  br label %28

28:                                               ; preds = %32, %24
  %29 = phi i32 [ %39, %32 ], [ 0, %24 ]
  %30 = phi <vscale x 4 x float> [ %38, %32 ], [ zeroinitializer, %24 ]
  %31 = icmp slt i32 %29, %2
  br i1 %31, label %32, label %40

32:                                               ; preds = %28
  %33 = mul i32 %29, 256
  %34 = add i32 %33, %11
  %35 = getelementptr float, ptr %0, i32 %34
  %36 = getelementptr float, ptr %35, i64 %22
  %37 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %36, <vscale x 4 x i1> splat (i1 true), i32 %27)
  %38 = fadd <vscale x 4 x float> %30, %37
  %39 = add i32 %29, 1
  br label %28

40:                                               ; preds = %28
  %41 = getelementptr float, ptr %20, i64 %22
  call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %30, ptr %41, <vscale x 4 x i1> splat (i1 true), i32 %27)
  %42 = add i64 %22, %13
  br label %21

43:                                               ; preds = %21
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

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i1>, i32) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr captures(none), <vscale x 4 x i1>, i32) #3

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
