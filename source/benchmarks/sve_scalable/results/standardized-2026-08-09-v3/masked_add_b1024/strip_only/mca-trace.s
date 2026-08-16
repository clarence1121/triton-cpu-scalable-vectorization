	index	z0.d, #0, #1
	lsl	w9, w4, #10
	movi	v2.2d, #0000000000000000
	mov	z4.s, w3
	ptrue	p0.s
	mov	x8, xzr
	sbfiz	x12, x9, #2, #32
	mov	z3.s, w9
	cntw	x9
	mov	w13, #1024
	mov	z1.d, z0.d
	add	x10, x0, x12
	add	x11, x1, x12
	add	x12, x2, x12
	incd	z1.d
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	mov	z5.d, x8
	subs	x14, x13, x9
	csel	x13, x13, x9, lo
	whilelo	p2.s, wzr, w13
	mov	x13, x14
	add	z6.d, z1.d, z5.d
	add	z5.d, z0.d, z5.d
	uzp1	z5.s, z5.s, z6.s
	add	z5.s, z3.s, z5.s
	cmpgt	p1.s, p0/z, z4.s, z5.s
	and	p3.b, p2/z, p2.b, p1.b
	ld1w	{ z5.s }, p3/z, [x10, x8, lsl #2]
	ld1w	{ z6.s }, p3/z, [x11, x8, lsl #2]
	fadd	z5.s, z5.s, z6.s
	sel	z5.s, p1, z5.s, z2.s
	st1w	{ z5.s }, p3, [x12, x8, lsl #2]
	add	x8, x8, x9
	cmp	x8, #1024
	b.lt	0
	ret
