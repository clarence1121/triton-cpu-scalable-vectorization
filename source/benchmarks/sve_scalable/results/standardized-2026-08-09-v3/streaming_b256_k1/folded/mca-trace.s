	lsl	w11, w4, #8
	sxtw	x8, w3
	mov	w10, #256
	sub	x9, x8, w11, sxtw
	bic	x8, x9, x9, asr #63
	cmp	x8, #256
	csel	x8, x8, x10, lt
	cmp	x9, #1
	b.lt	0
	add	x9, x1, w11, sxtw #2
	cmp	w2, #0
	cntw	x10
	b.le	0
	mov	x12, xzr
	mov	w13, w2
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	sub	x14, x8, x12
	movi	v0.2d, #0000000000000000
	mov	x16, x13
	cmp	x14, x10
	csel	x15, x14, x10, lo
	add	x14, x0, x12, lsl #2
	whilelo	p0.s, wzr, w15
	mov	w15, w11
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z1.s }, p0/z, [x14, x17, lsl #2]
	fadd	z0.s, z0.s, z1.s
	b.ne	0
	st1w	{ z0.s }, p0, [x9, x12, lsl #2]
	add	x12, x12, x10
	cmp	x12, x8
	b.lt	0
	b	0
	ret
