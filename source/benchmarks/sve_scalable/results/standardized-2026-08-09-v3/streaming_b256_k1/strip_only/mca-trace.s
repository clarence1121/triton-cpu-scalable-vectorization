	index	z0.d, #0, #1
	lsl	w10, w4, #8
	mov	z3.s, w3
	cmp	w2, #0
	cntw	x9
	mov	z2.s, w10
	add	x8, x1, w10, sxtw #2
	mov	z1.d, z0.d
	incd	z1.d
	b.le	0
	movi	v4.2d, #0000000000000000
	ptrue	p0.s
	mov	x11, xzr
	mov	w12, w2
	mov	w13, #256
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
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
	sxtw	x17, w15
	subs	x16, x16, #1
	add	w15, w15, #256
	ld1w	{ z6.s }, p2/z, [x14, x17, lsl #2]
	sel	z6.s, p1, z6.s, z4.s
	fadd	z5.s, z5.s, z6.s
	b.ne	0
	st1w	{ z5.s }, p2, [x8, x11, lsl #2]
	add	x11, x11, x9
	cmp	x11, #256
	b.lt	0
	b	0
	ret
