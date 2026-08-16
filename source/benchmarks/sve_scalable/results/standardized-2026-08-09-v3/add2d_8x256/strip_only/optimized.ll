; ModuleID = 'benchmarks/sve_scalable/results/standardized-2026-08-09-v3/add2d_8x256/strip_only/unoptimized.ll'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define void @add2d(ptr nofree readonly captures(none) %0, ptr nofree readonly captures(none) %1, ptr nofree writeonly captures(none) %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9, i32 %10, i32 %11) local_unnamed_addr #0 align 128 {
  %13 = shl i32 %6, 3
  %14 = tail call i64 @llvm.vscale.i64()
  %15 = shl i64 %14, 2
  %16 = tail call <vscale x 4 x i64> @llvm.stepvector.nxv4i64()
  %17 = insertelement <vscale x 4 x i32> poison, i32 %5, i64 0
  %18 = shufflevector <vscale x 4 x i32> %17, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %19 = mul i32 %13, %3
  %20 = sext i32 %19 to i64
  %21 = getelementptr [4 x i8], ptr %0, i64 %20
  %22 = getelementptr [4 x i8], ptr %1, i64 %20
  %23 = getelementptr [4 x i8], ptr %2, i64 %20
  %24 = icmp slt i32 %13, %4
  %25 = insertelement <vscale x 4 x i1> poison, i1 %24, i64 0
  %26 = shufflevector <vscale x 4 x i1> %25, <vscale x 4 x i1> poison, <vscale x 4 x i32> zeroinitializer
  br label %27

27:                                               ; preds = %12, %27
  %28 = phi i64 [ 0, %12 ], [ %45, %27 ]
  %29 = sub i64 256, %28
  %30 = tail call i64 @llvm.umin.i64(i64 %29, i64 %15)
  %31 = trunc i64 %30 to i32
  %32 = insertelement <vscale x 4 x i64> poison, i64 %28, i64 0
  %33 = shufflevector <vscale x 4 x i64> %32, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %34 = add <vscale x 4 x i64> %16, %33
  %35 = trunc <vscale x 4 x i64> %34 to <vscale x 4 x i32>
  %36 = icmp sgt <vscale x 4 x i32> %18, %35
  %37 = and <vscale x 4 x i1> %26, %36
  %38 = getelementptr [4 x i8], ptr %21, i64 %28
  %39 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %38, <vscale x 4 x i1> %37, i32 %31)
  %40 = getelementptr [4 x i8], ptr %22, i64 %28
  %41 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %40, <vscale x 4 x i1> %37, i32 %31)
  %42 = fadd <vscale x 4 x float> %39, %41
  %43 = select <vscale x 4 x i1> %37, <vscale x 4 x float> %42, <vscale x 4 x float> zeroinitializer
  %44 = getelementptr [4 x i8], ptr %23, i64 %28
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %43, ptr %44, <vscale x 4 x i1> %37, i32 %31)
  %45 = add i64 %28, %15
  %46 = icmp slt i64 %45, 256
  br i1 %46, label %27, label %47

47:                                               ; preds = %27
  %48 = or disjoint i32 %13, 1
  %49 = mul i32 %48, %3
  %50 = sext i32 %49 to i64
  %51 = getelementptr [4 x i8], ptr %0, i64 %50
  %52 = getelementptr [4 x i8], ptr %1, i64 %50
  %53 = getelementptr [4 x i8], ptr %2, i64 %50
  %54 = icmp slt i32 %48, %4
  %55 = insertelement <vscale x 4 x i1> poison, i1 %54, i64 0
  %56 = shufflevector <vscale x 4 x i1> %55, <vscale x 4 x i1> poison, <vscale x 4 x i32> zeroinitializer
  br label %57

57:                                               ; preds = %57, %47
  %58 = phi i64 [ 0, %47 ], [ %75, %57 ]
  %59 = sub i64 256, %58
  %60 = tail call i64 @llvm.umin.i64(i64 %59, i64 %15)
  %61 = trunc i64 %60 to i32
  %62 = insertelement <vscale x 4 x i64> poison, i64 %58, i64 0
  %63 = shufflevector <vscale x 4 x i64> %62, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %64 = add <vscale x 4 x i64> %16, %63
  %65 = trunc <vscale x 4 x i64> %64 to <vscale x 4 x i32>
  %66 = icmp sgt <vscale x 4 x i32> %18, %65
  %67 = and <vscale x 4 x i1> %56, %66
  %68 = getelementptr [4 x i8], ptr %51, i64 %58
  %69 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %68, <vscale x 4 x i1> %67, i32 %61)
  %70 = getelementptr [4 x i8], ptr %52, i64 %58
  %71 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %70, <vscale x 4 x i1> %67, i32 %61)
  %72 = fadd <vscale x 4 x float> %69, %71
  %73 = select <vscale x 4 x i1> %67, <vscale x 4 x float> %72, <vscale x 4 x float> zeroinitializer
  %74 = getelementptr [4 x i8], ptr %53, i64 %58
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %73, ptr %74, <vscale x 4 x i1> %67, i32 %61)
  %75 = add i64 %58, %15
  %76 = icmp slt i64 %75, 256
  br i1 %76, label %57, label %77

77:                                               ; preds = %57
  %78 = or disjoint i32 %13, 2
  %79 = mul i32 %78, %3
  %80 = sext i32 %79 to i64
  %81 = getelementptr [4 x i8], ptr %0, i64 %80
  %82 = getelementptr [4 x i8], ptr %1, i64 %80
  %83 = getelementptr [4 x i8], ptr %2, i64 %80
  %84 = icmp slt i32 %78, %4
  %85 = insertelement <vscale x 4 x i1> poison, i1 %84, i64 0
  %86 = shufflevector <vscale x 4 x i1> %85, <vscale x 4 x i1> poison, <vscale x 4 x i32> zeroinitializer
  br label %87

87:                                               ; preds = %87, %77
  %88 = phi i64 [ 0, %77 ], [ %105, %87 ]
  %89 = sub i64 256, %88
  %90 = tail call i64 @llvm.umin.i64(i64 %89, i64 %15)
  %91 = trunc i64 %90 to i32
  %92 = insertelement <vscale x 4 x i64> poison, i64 %88, i64 0
  %93 = shufflevector <vscale x 4 x i64> %92, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %94 = add <vscale x 4 x i64> %16, %93
  %95 = trunc <vscale x 4 x i64> %94 to <vscale x 4 x i32>
  %96 = icmp sgt <vscale x 4 x i32> %18, %95
  %97 = and <vscale x 4 x i1> %86, %96
  %98 = getelementptr [4 x i8], ptr %81, i64 %88
  %99 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %98, <vscale x 4 x i1> %97, i32 %91)
  %100 = getelementptr [4 x i8], ptr %82, i64 %88
  %101 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %100, <vscale x 4 x i1> %97, i32 %91)
  %102 = fadd <vscale x 4 x float> %99, %101
  %103 = select <vscale x 4 x i1> %97, <vscale x 4 x float> %102, <vscale x 4 x float> zeroinitializer
  %104 = getelementptr [4 x i8], ptr %83, i64 %88
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %103, ptr %104, <vscale x 4 x i1> %97, i32 %91)
  %105 = add i64 %88, %15
  %106 = icmp slt i64 %105, 256
  br i1 %106, label %87, label %107

107:                                              ; preds = %87
  %108 = or disjoint i32 %13, 3
  %109 = mul i32 %108, %3
  %110 = sext i32 %109 to i64
  %111 = getelementptr [4 x i8], ptr %0, i64 %110
  %112 = getelementptr [4 x i8], ptr %1, i64 %110
  %113 = getelementptr [4 x i8], ptr %2, i64 %110
  %114 = icmp slt i32 %108, %4
  %115 = insertelement <vscale x 4 x i1> poison, i1 %114, i64 0
  %116 = shufflevector <vscale x 4 x i1> %115, <vscale x 4 x i1> poison, <vscale x 4 x i32> zeroinitializer
  br label %117

117:                                              ; preds = %117, %107
  %118 = phi i64 [ 0, %107 ], [ %135, %117 ]
  %119 = sub i64 256, %118
  %120 = tail call i64 @llvm.umin.i64(i64 %119, i64 %15)
  %121 = trunc i64 %120 to i32
  %122 = insertelement <vscale x 4 x i64> poison, i64 %118, i64 0
  %123 = shufflevector <vscale x 4 x i64> %122, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %124 = add <vscale x 4 x i64> %16, %123
  %125 = trunc <vscale x 4 x i64> %124 to <vscale x 4 x i32>
  %126 = icmp sgt <vscale x 4 x i32> %18, %125
  %127 = and <vscale x 4 x i1> %116, %126
  %128 = getelementptr [4 x i8], ptr %111, i64 %118
  %129 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %128, <vscale x 4 x i1> %127, i32 %121)
  %130 = getelementptr [4 x i8], ptr %112, i64 %118
  %131 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %130, <vscale x 4 x i1> %127, i32 %121)
  %132 = fadd <vscale x 4 x float> %129, %131
  %133 = select <vscale x 4 x i1> %127, <vscale x 4 x float> %132, <vscale x 4 x float> zeroinitializer
  %134 = getelementptr [4 x i8], ptr %113, i64 %118
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %133, ptr %134, <vscale x 4 x i1> %127, i32 %121)
  %135 = add i64 %118, %15
  %136 = icmp slt i64 %135, 256
  br i1 %136, label %117, label %137

137:                                              ; preds = %117
  %138 = or disjoint i32 %13, 4
  %139 = mul i32 %138, %3
  %140 = sext i32 %139 to i64
  %141 = getelementptr [4 x i8], ptr %0, i64 %140
  %142 = getelementptr [4 x i8], ptr %1, i64 %140
  %143 = getelementptr [4 x i8], ptr %2, i64 %140
  %144 = icmp slt i32 %138, %4
  %145 = insertelement <vscale x 4 x i1> poison, i1 %144, i64 0
  %146 = shufflevector <vscale x 4 x i1> %145, <vscale x 4 x i1> poison, <vscale x 4 x i32> zeroinitializer
  br label %147

147:                                              ; preds = %147, %137
  %148 = phi i64 [ 0, %137 ], [ %165, %147 ]
  %149 = sub i64 256, %148
  %150 = tail call i64 @llvm.umin.i64(i64 %149, i64 %15)
  %151 = trunc i64 %150 to i32
  %152 = insertelement <vscale x 4 x i64> poison, i64 %148, i64 0
  %153 = shufflevector <vscale x 4 x i64> %152, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %154 = add <vscale x 4 x i64> %16, %153
  %155 = trunc <vscale x 4 x i64> %154 to <vscale x 4 x i32>
  %156 = icmp sgt <vscale x 4 x i32> %18, %155
  %157 = and <vscale x 4 x i1> %146, %156
  %158 = getelementptr [4 x i8], ptr %141, i64 %148
  %159 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %158, <vscale x 4 x i1> %157, i32 %151)
  %160 = getelementptr [4 x i8], ptr %142, i64 %148
  %161 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %160, <vscale x 4 x i1> %157, i32 %151)
  %162 = fadd <vscale x 4 x float> %159, %161
  %163 = select <vscale x 4 x i1> %157, <vscale x 4 x float> %162, <vscale x 4 x float> zeroinitializer
  %164 = getelementptr [4 x i8], ptr %143, i64 %148
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %163, ptr %164, <vscale x 4 x i1> %157, i32 %151)
  %165 = add i64 %148, %15
  %166 = icmp slt i64 %165, 256
  br i1 %166, label %147, label %167

167:                                              ; preds = %147
  %168 = or disjoint i32 %13, 5
  %169 = mul i32 %168, %3
  %170 = sext i32 %169 to i64
  %171 = getelementptr [4 x i8], ptr %0, i64 %170
  %172 = getelementptr [4 x i8], ptr %1, i64 %170
  %173 = getelementptr [4 x i8], ptr %2, i64 %170
  %174 = icmp slt i32 %168, %4
  %175 = insertelement <vscale x 4 x i1> poison, i1 %174, i64 0
  %176 = shufflevector <vscale x 4 x i1> %175, <vscale x 4 x i1> poison, <vscale x 4 x i32> zeroinitializer
  br label %177

177:                                              ; preds = %177, %167
  %178 = phi i64 [ 0, %167 ], [ %195, %177 ]
  %179 = sub i64 256, %178
  %180 = tail call i64 @llvm.umin.i64(i64 %179, i64 %15)
  %181 = trunc i64 %180 to i32
  %182 = insertelement <vscale x 4 x i64> poison, i64 %178, i64 0
  %183 = shufflevector <vscale x 4 x i64> %182, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %184 = add <vscale x 4 x i64> %16, %183
  %185 = trunc <vscale x 4 x i64> %184 to <vscale x 4 x i32>
  %186 = icmp sgt <vscale x 4 x i32> %18, %185
  %187 = and <vscale x 4 x i1> %176, %186
  %188 = getelementptr [4 x i8], ptr %171, i64 %178
  %189 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %188, <vscale x 4 x i1> %187, i32 %181)
  %190 = getelementptr [4 x i8], ptr %172, i64 %178
  %191 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %190, <vscale x 4 x i1> %187, i32 %181)
  %192 = fadd <vscale x 4 x float> %189, %191
  %193 = select <vscale x 4 x i1> %187, <vscale x 4 x float> %192, <vscale x 4 x float> zeroinitializer
  %194 = getelementptr [4 x i8], ptr %173, i64 %178
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %193, ptr %194, <vscale x 4 x i1> %187, i32 %181)
  %195 = add i64 %178, %15
  %196 = icmp slt i64 %195, 256
  br i1 %196, label %177, label %197

197:                                              ; preds = %177
  %198 = or disjoint i32 %13, 6
  %199 = mul i32 %198, %3
  %200 = sext i32 %199 to i64
  %201 = getelementptr [4 x i8], ptr %0, i64 %200
  %202 = getelementptr [4 x i8], ptr %1, i64 %200
  %203 = getelementptr [4 x i8], ptr %2, i64 %200
  %204 = icmp slt i32 %198, %4
  %205 = insertelement <vscale x 4 x i1> poison, i1 %204, i64 0
  %206 = shufflevector <vscale x 4 x i1> %205, <vscale x 4 x i1> poison, <vscale x 4 x i32> zeroinitializer
  br label %207

207:                                              ; preds = %207, %197
  %208 = phi i64 [ 0, %197 ], [ %225, %207 ]
  %209 = sub i64 256, %208
  %210 = tail call i64 @llvm.umin.i64(i64 %209, i64 %15)
  %211 = trunc i64 %210 to i32
  %212 = insertelement <vscale x 4 x i64> poison, i64 %208, i64 0
  %213 = shufflevector <vscale x 4 x i64> %212, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %214 = add <vscale x 4 x i64> %16, %213
  %215 = trunc <vscale x 4 x i64> %214 to <vscale x 4 x i32>
  %216 = icmp sgt <vscale x 4 x i32> %18, %215
  %217 = and <vscale x 4 x i1> %206, %216
  %218 = getelementptr [4 x i8], ptr %201, i64 %208
  %219 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %218, <vscale x 4 x i1> %217, i32 %211)
  %220 = getelementptr [4 x i8], ptr %202, i64 %208
  %221 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %220, <vscale x 4 x i1> %217, i32 %211)
  %222 = fadd <vscale x 4 x float> %219, %221
  %223 = select <vscale x 4 x i1> %217, <vscale x 4 x float> %222, <vscale x 4 x float> zeroinitializer
  %224 = getelementptr [4 x i8], ptr %203, i64 %208
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %223, ptr %224, <vscale x 4 x i1> %217, i32 %211)
  %225 = add i64 %208, %15
  %226 = icmp slt i64 %225, 256
  br i1 %226, label %207, label %227

227:                                              ; preds = %207
  %228 = or disjoint i32 %13, 7
  %229 = mul i32 %228, %3
  %230 = sext i32 %229 to i64
  %231 = getelementptr [4 x i8], ptr %0, i64 %230
  %232 = getelementptr [4 x i8], ptr %1, i64 %230
  %233 = getelementptr [4 x i8], ptr %2, i64 %230
  %234 = icmp slt i32 %228, %4
  %235 = insertelement <vscale x 4 x i1> poison, i1 %234, i64 0
  %236 = shufflevector <vscale x 4 x i1> %235, <vscale x 4 x i1> poison, <vscale x 4 x i32> zeroinitializer
  br label %237

237:                                              ; preds = %237, %227
  %238 = phi i64 [ 0, %227 ], [ %255, %237 ]
  %239 = sub i64 256, %238
  %240 = tail call i64 @llvm.umin.i64(i64 %239, i64 %15)
  %241 = trunc i64 %240 to i32
  %242 = insertelement <vscale x 4 x i64> poison, i64 %238, i64 0
  %243 = shufflevector <vscale x 4 x i64> %242, <vscale x 4 x i64> poison, <vscale x 4 x i32> zeroinitializer
  %244 = add <vscale x 4 x i64> %16, %243
  %245 = trunc <vscale x 4 x i64> %244 to <vscale x 4 x i32>
  %246 = icmp sgt <vscale x 4 x i32> %18, %245
  %247 = and <vscale x 4 x i1> %236, %246
  %248 = getelementptr [4 x i8], ptr %231, i64 %238
  %249 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %248, <vscale x 4 x i1> %247, i32 %241)
  %250 = getelementptr [4 x i8], ptr %232, i64 %238
  %251 = tail call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr %250, <vscale x 4 x i1> %247, i32 %241)
  %252 = fadd <vscale x 4 x float> %249, %251
  %253 = select <vscale x 4 x i1> %247, <vscale x 4 x float> %252, <vscale x 4 x float> zeroinitializer
  %254 = getelementptr [4 x i8], ptr %233, i64 %238
  tail call void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float> %253, ptr %254, <vscale x 4 x i1> %247, i32 %241)
  %255 = add i64 %238, %15
  %256 = icmp slt i64 %255, 256
  br i1 %256, label %237, label %257

257:                                              ; preds = %237
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vscale.i64() #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x i64> @llvm.stepvector.nxv4i64() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(ptr captures(none), <vscale x 4 x i1>, i32) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.vp.store.nxv4f32.p0(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i1>, i32) #5

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "target-features"="+sve" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #2 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) "target-features"="+sve" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) "target-features"="+sve" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read) "target-features"="+sve" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: write) "target-features"="+sve" }

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
