	.file	"LLVMDialectModule"
	.text
	.globl	sum_to_scalar                   // -- Begin function sum_to_scalar
	.p2align	7
	.type	sum_to_scalar,@function
sum_to_scalar:                          // @sum_to_scalar
// %bb.0:
                                        // kill: def $w2 killed $w2 def $x2
	lsl	w10, w3, #8
	sxtw	x8, w2
	mov	w11, #256                       // =0x100
	sub	x9, x8, w10, sxtw
	bic	x8, x9, x9, asr #63
	cmp	x8, #256
	csel	x8, x8, x11, lt
	cmp	x9, #1
	b.lt	.LBB0_4
// %bb.1:                               // %.lr.ph.preheader
	movi	v1.2d, #0000000000000000
	movi	v0.2d, #0000000000000000
	add	x10, x0, w10, sxtw #2
	mov	x9, xzr
	cntw	x11
	mov	x12, x8
.LBB0_2:                                // %.lr.ph
                                        // =>This Inner Loop Header: Depth=1
	subs	x13, x12, x11
	csel	x12, x12, x11, lo
	whilelo	p0.s, wzr, w12
	mov	x12, x13
	ld1w	{ z2.s }, p0/z, [x10, x9, lsl #2]
	add	x9, x9, x11
	cmp	x9, x8
	sel	z2.s, p0, z2.s, z1.s
	fadd	z0.s, z0.s, z2.s
	b.lt	.LBB0_2
// %bb.3:                               // %._crit_edge
	movi	d1, #0000000000000000
	ptrue	p0.s
	fadda	s1, p0, s1, z0.s
	str	s1, [x1]
	ret
.LBB0_4:
	movi	v0.2d, #0000000000000000
	movi	d1, #0000000000000000
	ptrue	p0.s
	fadda	s1, p0, s1, z0.s
	str	s1, [x1]
	ret
.Lfunc_end0:
	.size	sum_to_scalar, .Lfunc_end0-sum_to_scalar
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
