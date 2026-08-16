; REQUIRES: aarch64-registered-target
; RUN: llc -O3 -mtriple=aarch64-unknown-linux-gnu -mattr=+sve %s -o - | FileCheck %s

; The target-neutral scalable-vector/VP contract must select SVE's runtime
; vector-length query, predicate construction, predicated memory operations,
; and vector arithmetic. No fixed SVE width is assumed in this module.

; CHECK-LABEL: sve_add:
; CHECK:       cntw [[WIDTH:x[0-9]+]]
; CHECK:       whilelo [[P:p[0-9]+]].s
; CHECK:       ld1w { [[A:z[0-9]+]].s }, [[P]]/z
; CHECK:       ld1w { [[B:z[0-9]+]].s }, [[P]]/z
; CHECK:       fadd [[SUM:z[0-9]+]].s, [[A]].s, [[B]].s
; CHECK:       st1w { [[SUM]].s }, [[P]]
; CHECK:       add {{x[0-9]+}}, {{x[0-9]+}}, [[WIDTH]]
define void @sve_add(ptr %a, ptr %b, ptr %out, i64 %n) {
entry:
  %vscale = call i64 @llvm.vscale.i64()
  %width = mul i64 %vscale, 4
  br label %loop

loop:
  %i = phi i64 [ 0, %entry ], [ %next, %body ]
  %more = icmp ult i64 %i, %n
  br i1 %more, label %body, label %exit

body:
  %remaining = sub i64 %n, %i
  %active64 = call i64 @llvm.umin.i64(i64 %remaining, i64 %width)
  %active = trunc i64 %active64 to i32
  %ap = getelementptr float, ptr %a, i64 %i
  %av = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(
      ptr %ap, <vscale x 4 x i1> splat (i1 true), i32 %active)
  %bp = getelementptr float, ptr %b, i64 %i
  %bv = call <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(
      ptr %bp, <vscale x 4 x i1> splat (i1 true), i32 %active)
  %sum = fadd <vscale x 4 x float> %av, %bv
  %op = getelementptr float, ptr %out, i64 %i
  call void @llvm.vp.store.nxv4f32.p0(
      <vscale x 4 x float> %sum, ptr %op,
      <vscale x 4 x i1> splat (i1 true), i32 %active)
  %next = add i64 %i, %width
  br label %loop

exit:
  ret void
}

declare i64 @llvm.vscale.i64()
declare i64 @llvm.umin.i64(i64, i64)
declare <vscale x 4 x float> @llvm.vp.load.nxv4f32.p0(
    ptr, <vscale x 4 x i1>, i32)
declare void @llvm.vp.store.nxv4f32.p0(
    <vscale x 4 x float>, ptr, <vscale x 4 x i1>, i32)
