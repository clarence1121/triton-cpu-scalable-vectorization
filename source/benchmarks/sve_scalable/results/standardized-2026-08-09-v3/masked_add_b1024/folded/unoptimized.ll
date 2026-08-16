; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @masked_add(ptr %0, ptr %1, ptr %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9) align 128 {
  %11 = mul i32 %4, 1024
  %12 = call i64 @llvm.vscale.i64()
  %13 = mul i64 %12, 4
  %14 = sext i32 %11 to i64
  %15 = sext i32 %3 to i64
  %16 = sub i64 %15, %14
  %17 = call i64 @llvm.smax.i64(i64 %16, i64 0)
  %18 = call i64 @llvm.smin.i64(i64 %17, i64 1024)
  %19 = call i64 @llvm.smin.i64(i64 %18, i64 1024)
  %20 = getelementptr float, ptr %0, i32 %11
  %21 = getelementptr float, ptr %1, i32 %11
  %22 = getelementptr float, ptr %2, i32 %11
  br label %23

23:                                               ; preds = %26, %10
  %24 = phi i64 [ %36, %26 ], [ 0, %10 ]
  %25 = icmp slt i64 %24, %19
  br i1 %25, label %26, label %37

26:                                               ; preds = %23
  %27 = sub i64 %19, %24
  %28 = call i64 @llvm.umin.i64(i64 %27, i64 %13)
  %29 = trunc i64 %28 to i32
  %30 = getelementptr float, ptr %20, i64 %24
  %31 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %30, <vscale x 4 x i1> splat (i1 true), i32 %29)
  %32 = getelementptr float, ptr %21, i64 %24
  %33 = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %32, <vscale x 4 x i1> splat (i1 true), i32 %29)
  %34 = fadd <vscale x 4 x float> %31, %33
  %35 = getelementptr float, ptr %22, i64 %24
  call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %34, ptr %35, <vscale x 4 x i1> splat (i1 true), i32 %29)
  %36 = add i64 %24, %13
  br label %23

37:                                               ; preds = %23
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
