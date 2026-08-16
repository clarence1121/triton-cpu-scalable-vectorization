	.file	"LLVMDialectModule"
	.text
	.globl	streaming                       // -- Begin function streaming
	.p2align	7
	.type	streaming,@function
streaming:                              // @streaming
// %bb.0:
	index	z0.d, #0, #1
	lsl	w10, w4, #8
	mov	z3.s, w3
	cmp	w2, #0
	cntw	x9
	mov	z2.s, w10
	add	x8, x1, w10, sxtw #2
	mov	z1.d, z0.d
	incd	z1.d
	b.le	.LBB0_5
// %bb.1:                               // %.lr.ph.us.preheader
	movi	v4.2d, #0000000000000000
	ptrue	p0.s
	mov	x11, xzr
	mov	w12, w2
	mov	w13, #256                       // =0x100
.LBB0_2:                                // %.lr.ph.us
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_3 Depth 2
	mov	z5.d, x11
	sub	x14, x13, x11
	mov	w15, w10
	cmp	x14, x9
	mov	x16, x12
	csel	x14, x14, x9, lo
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	whilelo	p2.s, wzr, w14
	add	x14, x0, x11, lsl #2
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z2.s, z5.s
	cmpgt	p1.s, p0/z, z3.s, z5.s
	movi	v5.2d, #0000000000000000
	and	p2.b, p2/z, p2.b, p1.b
.LBB0_3:                                //   Parent Loop BB0_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	.LBB0_3
// %bb.4:                               // %._crit_edge.us
                                        //   in Loop: Header=BB0_2 Depth=1
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	.LBB0_2
	b	.LBB0_7
.LBB0_5:                                // %.split.preheader
	movi	v4.2d, #0000000000000000
	mov	x10, xzr
	mov	w11, #256                       // =0x100
.LBB0_6:                                // %.split
                                        // =>This Inner Loop Header: Depth=1
	mov	z5.d, x10
	subs	x12, x11, x9
	csel	x11, x11, x9, lo
	whilelo	p0.s, wzr, w11
	mov	x11, x12
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z2.s, z5.s
	cmpgt	p1.s, p0/z, z3.s, z5.s
	st1w	{ z4.s }, p1, [x8, x10, lsl #2]
	add	x10, x10, x9
	cmp	x10, #256
	b.lt	.LBB0_6
.LBB0_7:                                // %.split3.us
	ret
.Lfunc_end0:
	.size	streaming, .Lfunc_end0-streaming
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
