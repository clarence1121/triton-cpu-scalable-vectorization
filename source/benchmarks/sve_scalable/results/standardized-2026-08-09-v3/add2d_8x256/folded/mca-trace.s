	lsl	w8, w6, #3
	bic	w9, w5, w5, asr #31
	sxtw	x10, w4
	mov	w11, #256
	cmp	w9, #256
	sub	x12, x10, w8, sxtw
	csel	w8, w9, w11, lt
	cmp	w5, #0
	ccmp	x12, #0, #4, gt
	b.le	0
	mul	w10, w6, w3
	cmp	x12, #8
	mov	w13, #8
	mov	x9, xzr
	cntw	x11
	csel	x12, x12, x13, lo
	lsl	w10, w10, #3
	sbfiz	x16, x10, #2, #32
	mov	x13, xzr
	mov	x17, x8
	add	x14, x2, x16
	add	x15, x1, x16
	add	x16, x0, x16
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
	add	x9, x9, #1
	add	w10, w10, w3
	cmp	x9, x12
	b.ne	0
	sbfiz	x16, x10, #2, #32
	mov	x13, xzr
	mov	x17, x8
	add	x14, x2, x16
	add	x15, x1, x16
	add	x16, x0, x16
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
	add	x9, x9, #1
	add	w10, w10, w3
	cmp	x9, x12
	b.ne	0
	sbfiz	x16, x10, #2, #32
	mov	x13, xzr
	mov	x17, x8
	add	x14, x2, x16
	add	x15, x1, x16
	add	x16, x0, x16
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
	add	x9, x9, #1
	add	w10, w10, w3
	cmp	x9, x12
	b.ne	0
	sbfiz	x16, x10, #2, #32
	mov	x13, xzr
	mov	x17, x8
	add	x14, x2, x16
	add	x15, x1, x16
	add	x16, x0, x16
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
	add	x9, x9, #1
	add	w10, w10, w3
	cmp	x9, x12
	b.ne	0
	sbfiz	x16, x10, #2, #32
	mov	x13, xzr
	mov	x17, x8
	add	x14, x2, x16
	add	x15, x1, x16
	add	x16, x0, x16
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
	add	x9, x9, #1
	add	w10, w10, w3
	cmp	x9, x12
	b.ne	0
	sbfiz	x16, x10, #2, #32
	mov	x13, xzr
	mov	x17, x8
	add	x14, x2, x16
	add	x15, x1, x16
	add	x16, x0, x16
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
	add	x9, x9, #1
	add	w10, w10, w3
	cmp	x9, x12
	b.ne	0
	sbfiz	x16, x10, #2, #32
	mov	x13, xzr
	mov	x17, x8
	add	x14, x2, x16
	add	x15, x1, x16
	add	x16, x0, x16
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
	add	x9, x9, #1
	add	w10, w10, w3
	cmp	x9, x12
	b.ne	0
	sbfiz	x16, x10, #2, #32
	mov	x13, xzr
	mov	x17, x8
	add	x14, x2, x16
	add	x15, x1, x16
	add	x16, x0, x16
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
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
	b.lt	0
	add	x9, x9, #1
	add	w10, w10, w3
	cmp	x9, x12
	b.ne	0
	ret
