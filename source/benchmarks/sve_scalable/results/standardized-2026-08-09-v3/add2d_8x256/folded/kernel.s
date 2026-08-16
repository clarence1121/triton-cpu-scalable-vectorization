	.file	"LLVMDialectModule"
	.text
	.globl	add2d                           // -- Begin function add2d
	.p2align	7
	.type	add2d,@function
add2d:                                  // @add2d
// %bb.0:
                                        // kill: def $w4 killed $w4 def $x4
	lsl	w8, w6, #3
	bic	w9, w5, w5, asr #31
	sxtw	x10, w4
	mov	w11, #256                       // =0x100
	cmp	w9, #256
	sub	x12, x10, w8, sxtw
	csel	w8, w9, w11, lt
	cmp	w5, #0
	ccmp	x12, #0, #4, gt
	b.le	.LBB0_5
// %bb.1:                               // %.lr.ph.preheader
	mul	w10, w6, w3
	cmp	x12, #8
	mov	w13, #8                         // =0x8
	mov	x9, xzr
	cntw	x11
	csel	x12, x12, x13, lo
	lsl	w10, w10, #3
.LBB0_2:                                // %.lr.ph
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_3 Depth 2
	sbfiz	x16, x10, #2, #32
	mov	x13, xzr
	mov	x17, x8
	add	x14, x2, x16
	add	x15, x1, x16
	add	x16, x0, x16
.LBB0_3:                                //   Parent Loop BB0_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	subs	x18, x17, x11
	csel	x17, x17, x11, lo
	whilelo	p0.s, wzr, w17
	mov	x17, x18
	ld1w	{ z0.s }, p0/z, [x16, x13, lsl #2]
	ld1w	{ z1.s }, p0/z, [x15, x13, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x14, x13, lsl #2]
	add	x13, x13, x11
	cmp	x13, x8
	b.lt	.LBB0_3
// %bb.4:                               // %._crit_edge
                                        //   in Loop: Header=BB0_2 Depth=1
	add	x9, x9, #1
	add	w10, w10, w3
	cmp	x9, x12
	b.ne	.LBB0_2
.LBB0_5:                                // %._crit_edge5.split
	ret
.Lfunc_end0:
	.size	add2d, .Lfunc_end0-add2d
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
