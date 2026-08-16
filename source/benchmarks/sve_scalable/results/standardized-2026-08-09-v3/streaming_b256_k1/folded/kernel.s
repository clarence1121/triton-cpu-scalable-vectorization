	.file	"LLVMDialectModule"
	.text
	.globl	streaming                       // -- Begin function streaming
	.p2align	7
	.type	streaming,@function
streaming:                              // @streaming
// %bb.0:
                                        // kill: def $w3 killed $w3 def $x3
	lsl	w11, w4, #8
	sxtw	x8, w3
	mov	w10, #256                       // =0x100
	sub	x9, x8, w11, sxtw
	bic	x8, x9, x9, asr #63
	cmp	x8, #256
	csel	x8, x8, x10, lt
	cmp	x9, #1
	b.lt	.LBB0_8
// %bb.1:                               // %.lr.ph4
	add	x9, x1, w11, sxtw #2
	cmp	w2, #0
	cntw	x10
	b.le	.LBB0_6
// %bb.2:                               // %.lr.ph.us.preheader
	mov	x12, xzr
	mov	w13, w2
.LBB0_3:                                // %.lr.ph.us
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_4 Depth 2
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
.LBB0_4:                                //   Parent Loop BB0_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	.LBB0_4
// %bb.5:                               // %._crit_edge.us
                                        //   in Loop: Header=BB0_3 Depth=1
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	.LBB0_3
	b	.LBB0_8
.LBB0_6:                                // %.lr.ph4.split.preheader
	movi	v0.2d, #0000000000000000
	mov	x11, xzr
	mov	x12, x8
.LBB0_7:                                // %.lr.ph4.split
                                        // =>This Inner Loop Header: Depth=1
	subs	x13, x12, x10
	csel	x12, x12, x10, lo
	whilelo	p0.s, wzr, w12
	mov	x12, x13
	st1w	{ z0.s }, p0, [x9, x11, lsl #2]
	add	x11, x11, x10
	cmp	x11, x8
	b.lt	.LBB0_7
.LBB0_8:                                // %._crit_edge5
	ret
.Lfunc_end0:
	.size	streaming, .Lfunc_end0-streaming
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
