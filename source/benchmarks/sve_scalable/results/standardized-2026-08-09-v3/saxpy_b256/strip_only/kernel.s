	.file	"LLVMDialectModule"
	.text
	.globl	saxpy                           // -- Begin function saxpy
	.p2align	7
	.type	saxpy,@function
saxpy:                                  // @saxpy
// %bb.0:
	index	z1.d, #0, #1
	lsl	w9, w4, #8
                                        // kill: def $s0 killed $s0 def $z0
	movi	v4.2d, #0000000000000000
	mov	z5.s, w3
	mov	z0.s, s0
	ptrue	p0.s
	sbfiz	x12, x9, #2, #32
	mov	z2.s, w9
	mov	x8, xzr
	cntw	x9
	mov	w13, #256                       // =0x100
	mov	z3.d, z1.d
	add	x10, x0, x12
	add	x11, x1, x12
	add	x12, x2, x12
	incd	z3.d
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	mov	z6.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z7.d, z3.d, z6.d
	add	z6.d, z1.d, z6.d
	uzp1	z6.s, z6.s, z7.s
	add	z6.s, z2.s, z6.s
	cmpgt	p1.s, p0/z, z5.s, z6.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z6.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z7.s }, p3/z, [x11, x8, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	sel	z7.s, p1, z7.s, z4.s
	fmul	z6.s, z0.s, z6.s
	fadd	z6.s, z7.s, z6.s
	st1w	{ z6.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #256
	b.lt	.LBB0_1
// %bb.2:
	ret
.Lfunc_end0:
	.size	saxpy, .Lfunc_end0-saxpy
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
