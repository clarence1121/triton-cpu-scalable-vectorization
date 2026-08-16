	lsl	w10, w4, #10
	sxtw	x9, w3
	mov	w11, #1024
	sxtw	x8, w10
	sub	x9, x9, x8
	bic	x8, x9, x9, asr #63
	cmp	x8, #1024
	csel	x8, x8, x11, lt
	cmp	x9, #1
	b.lt	0
	sbfiz	x13, x10, #2, #32
	mov	x9, xzr
	cntw	x10
	mov	x14, x8
	add	x11, x0, x13
	add	x12, x1, x13
	add	x13, x2, x13
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	subs	x15, x14, x10
	csel	x14, x14, x10, lo
	whilelo	p0.s, wzr, w14
	mov	x14, x15
	ld1w	{ z0.s }, p0/z, [x11, x9, lsl #2]
	ld1w	{ z1.s }, p0/z, [x12, x9, lsl #2]
	fadd	z0.s, z0.s, z1.s
	st1w	{ z0.s }, p0, [x13, x9, lsl #2]
	add	x9, x9, x10
	cmp	x9, x8
	b.lt	0
	ret
