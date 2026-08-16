; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"

define void @add2d(ptr %0, ptr %1, ptr %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9, i32 %10, i32 %11) align 128 {
  %13 = mul i32 %6, 8
  %14 = insertelement <8 x i32> poison, i32 %13, i32 0
  %15 = shufflevector <8 x i32> %14, <8 x i32> poison, <8 x i32> zeroinitializer
  %16 = add <8 x i32> %15, <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %17 = extractelement <8 x i32> %16, i64 0
  %18 = insertelement <256 x i32> poison, i32 %17, i32 0
  %19 = shufflevector <256 x i32> %18, <256 x i32> poison, <256 x i32> zeroinitializer
  %20 = extractelement <8 x i32> %16, i64 1
  %21 = insertelement <256 x i32> poison, i32 %20, i32 0
  %22 = shufflevector <256 x i32> %21, <256 x i32> poison, <256 x i32> zeroinitializer
  %23 = extractelement <8 x i32> %16, i64 2
  %24 = insertelement <256 x i32> poison, i32 %23, i32 0
  %25 = shufflevector <256 x i32> %24, <256 x i32> poison, <256 x i32> zeroinitializer
  %26 = extractelement <8 x i32> %16, i64 3
  %27 = insertelement <256 x i32> poison, i32 %26, i32 0
  %28 = shufflevector <256 x i32> %27, <256 x i32> poison, <256 x i32> zeroinitializer
  %29 = extractelement <8 x i32> %16, i64 4
  %30 = insertelement <256 x i32> poison, i32 %29, i32 0
  %31 = shufflevector <256 x i32> %30, <256 x i32> poison, <256 x i32> zeroinitializer
  %32 = extractelement <8 x i32> %16, i64 5
  %33 = insertelement <256 x i32> poison, i32 %32, i32 0
  %34 = shufflevector <256 x i32> %33, <256 x i32> poison, <256 x i32> zeroinitializer
  %35 = extractelement <8 x i32> %16, i64 6
  %36 = insertelement <256 x i32> poison, i32 %35, i32 0
  %37 = shufflevector <256 x i32> %36, <256 x i32> poison, <256 x i32> zeroinitializer
  %38 = extractelement <8 x i32> %16, i64 7
  %39 = insertelement <256 x i32> poison, i32 %38, i32 0
  %40 = shufflevector <256 x i32> %39, <256 x i32> poison, <256 x i32> zeroinitializer
  %41 = insertelement <256 x i32> poison, i32 %4, i32 0
  %42 = shufflevector <256 x i32> %41, <256 x i32> %41, <256 x i32> zeroinitializer
  %43 = insertelement <256 x i32> poison, i32 %5, i32 0
  %44 = shufflevector <256 x i32> %43, <256 x i32> %43, <256 x i32> zeroinitializer
  %45 = icmp slt <256 x i32> %19, %42
  %46 = icmp slt <256 x i32> %22, %42
  %47 = icmp slt <256 x i32> %25, %42
  %48 = icmp slt <256 x i32> %28, %42
  %49 = icmp slt <256 x i32> %31, %42
  %50 = icmp slt <256 x i32> %34, %42
  %51 = icmp slt <256 x i32> %37, %42
  %52 = icmp slt <256 x i32> %40, %42
  %53 = icmp slt <256 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31, i32 32, i32 33, i32 34, i32 35, i32 36, i32 37, i32 38, i32 39, i32 40, i32 41, i32 42, i32 43, i32 44, i32 45, i32 46, i32 47, i32 48, i32 49, i32 50, i32 51, i32 52, i32 53, i32 54, i32 55, i32 56, i32 57, i32 58, i32 59, i32 60, i32 61, i32 62, i32 63, i32 64, i32 65, i32 66, i32 67, i32 68, i32 69, i32 70, i32 71, i32 72, i32 73, i32 74, i32 75, i32 76, i32 77, i32 78, i32 79, i32 80, i32 81, i32 82, i32 83, i32 84, i32 85, i32 86, i32 87, i32 88, i32 89, i32 90, i32 91, i32 92, i32 93, i32 94, i32 95, i32 96, i32 97, i32 98, i32 99, i32 100, i32 101, i32 102, i32 103, i32 104, i32 105, i32 106, i32 107, i32 108, i32 109, i32 110, i32 111, i32 112, i32 113, i32 114, i32 115, i32 116, i32 117, i32 118, i32 119, i32 120, i32 121, i32 122, i32 123, i32 124, i32 125, i32 126, i32 127, i32 128, i32 129, i32 130, i32 131, i32 132, i32 133, i32 134, i32 135, i32 136, i32 137, i32 138, i32 139, i32 140, i32 141, i32 142, i32 143, i32 144, i32 145, i32 146, i32 147, i32 148, i32 149, i32 150, i32 151, i32 152, i32 153, i32 154, i32 155, i32 156, i32 157, i32 158, i32 159, i32 160, i32 161, i32 162, i32 163, i32 164, i32 165, i32 166, i32 167, i32 168, i32 169, i32 170, i32 171, i32 172, i32 173, i32 174, i32 175, i32 176, i32 177, i32 178, i32 179, i32 180, i32 181, i32 182, i32 183, i32 184, i32 185, i32 186, i32 187, i32 188, i32 189, i32 190, i32 191, i32 192, i32 193, i32 194, i32 195, i32 196, i32 197, i32 198, i32 199, i32 200, i32 201, i32 202, i32 203, i32 204, i32 205, i32 206, i32 207, i32 208, i32 209, i32 210, i32 211, i32 212, i32 213, i32 214, i32 215, i32 216, i32 217, i32 218, i32 219, i32 220, i32 221, i32 222, i32 223, i32 224, i32 225, i32 226, i32 227, i32 228, i32 229, i32 230, i32 231, i32 232, i32 233, i32 234, i32 235, i32 236, i32 237, i32 238, i32 239, i32 240, i32 241, i32 242, i32 243, i32 244, i32 245, i32 246, i32 247, i32 248, i32 249, i32 250, i32 251, i32 252, i32 253, i32 254, i32 255>, %44
  %54 = and <256 x i1> %45, %53
  %55 = and <256 x i1> %46, %53
  %56 = and <256 x i1> %47, %53
  %57 = and <256 x i1> %48, %53
  %58 = and <256 x i1> %49, %53
  %59 = and <256 x i1> %50, %53
  %60 = and <256 x i1> %51, %53
  %61 = and <256 x i1> %52, %53
  %62 = mul i32 %13, %3
  %63 = getelementptr float, ptr %0, i32 %62
  %64 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %63, <256 x i1> %54, <256 x float> zeroinitializer)
  %65 = add i32 %13, 1
  %66 = mul i32 %65, %3
  %67 = getelementptr float, ptr %0, i32 %66
  %68 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %67, <256 x i1> %55, <256 x float> zeroinitializer)
  %69 = add i32 %13, 2
  %70 = mul i32 %69, %3
  %71 = getelementptr float, ptr %0, i32 %70
  %72 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %71, <256 x i1> %56, <256 x float> zeroinitializer)
  %73 = add i32 %13, 3
  %74 = mul i32 %73, %3
  %75 = getelementptr float, ptr %0, i32 %74
  %76 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %75, <256 x i1> %57, <256 x float> zeroinitializer)
  %77 = add i32 %13, 4
  %78 = mul i32 %77, %3
  %79 = getelementptr float, ptr %0, i32 %78
  %80 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %79, <256 x i1> %58, <256 x float> zeroinitializer)
  %81 = add i32 %13, 5
  %82 = mul i32 %81, %3
  %83 = getelementptr float, ptr %0, i32 %82
  %84 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %83, <256 x i1> %59, <256 x float> zeroinitializer)
  %85 = add i32 %13, 6
  %86 = mul i32 %85, %3
  %87 = getelementptr float, ptr %0, i32 %86
  %88 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %87, <256 x i1> %60, <256 x float> zeroinitializer)
  %89 = add i32 %13, 7
  %90 = mul i32 %89, %3
  %91 = getelementptr float, ptr %0, i32 %90
  %92 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %91, <256 x i1> %61, <256 x float> zeroinitializer)
  %93 = getelementptr float, ptr %1, i32 %62
  %94 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %93, <256 x i1> %54, <256 x float> zeroinitializer)
  %95 = getelementptr float, ptr %1, i32 %66
  %96 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %95, <256 x i1> %55, <256 x float> zeroinitializer)
  %97 = getelementptr float, ptr %1, i32 %70
  %98 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %97, <256 x i1> %56, <256 x float> zeroinitializer)
  %99 = getelementptr float, ptr %1, i32 %74
  %100 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %99, <256 x i1> %57, <256 x float> zeroinitializer)
  %101 = getelementptr float, ptr %1, i32 %78
  %102 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %101, <256 x i1> %58, <256 x float> zeroinitializer)
  %103 = getelementptr float, ptr %1, i32 %82
  %104 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %103, <256 x i1> %59, <256 x float> zeroinitializer)
  %105 = getelementptr float, ptr %1, i32 %86
  %106 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %105, <256 x i1> %60, <256 x float> zeroinitializer)
  %107 = getelementptr float, ptr %1, i32 %90
  %108 = call <256 x float> @llvm.masked.load.v256f32.p0(ptr align 4 %107, <256 x i1> %61, <256 x float> zeroinitializer)
  %109 = fadd <256 x float> %64, %94
  %110 = fadd <256 x float> %68, %96
  %111 = fadd <256 x float> %72, %98
  %112 = fadd <256 x float> %76, %100
  %113 = fadd <256 x float> %80, %102
  %114 = fadd <256 x float> %84, %104
  %115 = fadd <256 x float> %88, %106
  %116 = fadd <256 x float> %92, %108
  %117 = getelementptr float, ptr %2, i32 %62
  call void @llvm.masked.store.v256f32.p0(<256 x float> %109, ptr align 4 %117, <256 x i1> %54)
  %118 = getelementptr float, ptr %2, i32 %66
  call void @llvm.masked.store.v256f32.p0(<256 x float> %110, ptr align 4 %118, <256 x i1> %55)
  %119 = getelementptr float, ptr %2, i32 %70
  call void @llvm.masked.store.v256f32.p0(<256 x float> %111, ptr align 4 %119, <256 x i1> %56)
  %120 = getelementptr float, ptr %2, i32 %74
  call void @llvm.masked.store.v256f32.p0(<256 x float> %112, ptr align 4 %120, <256 x i1> %57)
  %121 = getelementptr float, ptr %2, i32 %78
  call void @llvm.masked.store.v256f32.p0(<256 x float> %113, ptr align 4 %121, <256 x i1> %58)
  %122 = getelementptr float, ptr %2, i32 %82
  call void @llvm.masked.store.v256f32.p0(<256 x float> %114, ptr align 4 %122, <256 x i1> %59)
  %123 = getelementptr float, ptr %2, i32 %86
  call void @llvm.masked.store.v256f32.p0(<256 x float> %115, ptr align 4 %123, <256 x i1> %60)
  %124 = getelementptr float, ptr %2, i32 %90
  call void @llvm.masked.store.v256f32.p0(<256 x float> %116, ptr align 4 %124, <256 x i1> %61)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <256 x float> @llvm.masked.load.v256f32.p0(ptr captures(none), <256 x i1>, <256 x float>) #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.masked.store.v256f32.p0(<256 x float>, ptr captures(none), <256 x i1>) #1

attributes #0 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
