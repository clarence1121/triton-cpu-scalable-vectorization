	.file	"LLVMDialectModule"
	.text
	.globl	sum_to_scalar                   // -- Begin function sum_to_scalar
	.p2align	7
	.type	sum_to_scalar,@function
sum_to_scalar:                          // @sum_to_scalar
// %bb.0:
	index	z0.d, #0, #1
	lsl	w9, w3, #8
	movi	v2.2d, #0000000000000000
	movi	v3.2d, #0000000000000000
	mov	z5.s, w2
	ptrue	p0.s
	mov	z4.s, w9
	add	x9, x0, w9, sxtw #2
	mov	x8, xzr
	cntw	x10
	mov	w11, #256                       // =0x100
	mov	z1.d, z0.d
	incd	z1.d
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	mov	z6.d, x8
	subs	x12, x11, x10
	csel	x11, x11, x10, lo
	whilelo	p2.s, wzr, w11
	mov	x11, x12
	add	z7.d, z1.d, z6.d
	add	z6.d, z0.d, z6.d
	uzp1	z6.s, z6.s, z7.s
	add	z6.s, z4.s, z6.s
	cmpgt	p1.s, p0/z, z5.s, z6.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z6.s }, p3/z, [x9, x8, lsl #2]
	add	x8, x8, x10
	cmp	x8, #256
	sel	z6.s, p1, z6.s, z2.s
	sel	z6.s, p2, z6.s, z2.s
	fadd	z3.s, z3.s, z6.s
	b.lt	.LBB0_1
// %bb.2:
	movi	d0, #0000000000000000
	fadda	s0, p0, s0, z3.s
	str	s0, [x1]
	ret
.Lfunc_end0:
	.size	sum_to_scalar, .Lfunc_end0-sum_to_scalar
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
