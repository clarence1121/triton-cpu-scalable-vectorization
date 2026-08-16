; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @add2d(ptr %0, ptr %1, ptr %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9, i32 %10, i32 %11) align 128 {
  %13 = mul i32 %6, 8
  %14 = call i64 @llvm.vscale.i64()
  %15 = mul i64 %14, 4
  %16 = sext i32 %5 to i64
  %17 = call i64 @llvm.smax.i64(i64 %16, i64 0)
  %18 = call i64 @llvm.smin.i64(i64 %17, i64 256)
  %19 = call i64 @llvm.smin.i64(i64 %18, i64 256)
  %20 = sext i32 %13 to i64
  %21 = sext i32 %4 to i64
  %22 = sub i64 %21, %20
  %23 = call i64 @llvm.smax.i64(i64 %22, i64 0)
  %24 = call i64 @llvm.smin.i64(i64 %23, i64 8)
  %25 = call i64 @llvm.smin.i64(i64 %24, i64 8)
  br label %26

26:                                               ; preds = %50, %12
  %27 = phi i64 [ %51, %50 ], [ 0, %12 ]
  %28 = icmp slt i64 %27, %25
  br i1 %28, label %29, label %52

29:                                               ; preds = %26
  %30 = trunc i64 %27 to i32
  %31 = add i32 %13, %30
  %32 = mul i32 %31, %3
  %33 = getelementptr float, ptr %0, i32 %32
  %34 = getelementptr float, ptr %1, i32 %32
  %35 = getelementptr float, ptr %2, i32 %32
  br label %36

36:                                               ; preds = %39, %29
  %37 = phi i64 [ %49, %39 ], [ 0, %29 ]
  %38 = icmp slt i64 %37, %19
  br i1 %38, label %39, label %50

39:                                               ; preds = %36
  %40 = sub i64 %19, %37
  %41 = call i64 @llvm.umin.i64(i64 %40, i64 %15)
  %42 = trunc i64 %41 to i32
  %43 = getelementptr float, ptr %33, i64 %37
  %44 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %43, <vscale x 4 x i1> splat (i1 true), i32 %42)
  %45 = getelementptr float, ptr %34, i64 %37
  %46 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %45, <vscale x 4 x i1> splat (i1 true), i32 %42)
  %47 = fadd <vscale x 4 x float> %44, %46
  %48 = getelementptr float, ptr %35, i64 %37
  call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %47, ptr %48, <vscale x 4 x i1> splat (i1 true), i32 %42)
  %49 = add i64 %37, %15
  br label %36

50:                                               ; preds = %36
  %51 = add i64 %27, 1
  br label %26

52:                                               ; preds = %26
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
