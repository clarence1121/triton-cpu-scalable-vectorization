	index	z0.d, #0, #1
	lsl	w9, w6, #3
	movi	v3.2d, #0000000000000000
	mov	z2.s, w5
	ptrue	p0.s
	mov	x10, xzr
	mul	w8, w9, w3
	cmp	w9, w4
	mov	w14, #256
	csetm	x11, lt
	mov	z1.d, z0.d
	whilelo	p1.s, xzr, x11
	sbfiz	x13, x8, #2, #32
	cntw	x8
	incd	z1.d
	add	x11, x0, x13
	add	x12, x1, x13
	add	x13, x2, x13
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x11, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x13, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	madd	w11, w3, w9, w3
	orr	w12, w9, #0x1
	movi	v3.2d, #0000000000000000
	cmp	w12, w4
	mov	x10, xzr
	mov	w14, #256
	sbfiz	x13, x11, #2, #32
	csetm	x11, lt
	whilelo	p1.s, xzr, x11
	add	x11, x2, x13
	add	x12, x1, x13
	add	x13, x0, x13
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	add	w11, w9, #2
	orr	w12, w9, #0x2
	movi	v3.2d, #0000000000000000
	mul	w11, w3, w11
	cmp	w12, w4
	mov	x10, xzr
	mov	w14, #256
	sbfiz	x13, x11, #2, #32
	csetm	x11, lt
	whilelo	p1.s, xzr, x11
	add	x11, x2, x13
	add	x12, x1, x13
	add	x13, x0, x13
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	add	w11, w9, #3
	orr	w12, w9, #0x3
	movi	v3.2d, #0000000000000000
	mul	w11, w3, w11
	cmp	w12, w4
	mov	x10, xzr
	mov	w14, #256
	sbfiz	x13, x11, #2, #32
	csetm	x11, lt
	whilelo	p1.s, xzr, x11
	add	x11, x2, x13
	add	x12, x1, x13
	add	x13, x0, x13
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	add	w11, w9, #4
	orr	w12, w9, #0x4
	movi	v3.2d, #0000000000000000
	mul	w11, w3, w11
	cmp	w12, w4
	mov	x10, xzr
	mov	w14, #256
	sbfiz	x13, x11, #2, #32
	csetm	x11, lt
	whilelo	p1.s, xzr, x11
	add	x11, x2, x13
	add	x12, x1, x13
	add	x13, x0, x13
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	add	w11, w9, #5
	mov	w12, #5
	movi	v3.2d, #0000000000000000
	mul	w11, w3, w11
	orr	w12, w9, w12
	mov	x10, xzr
	cmp	w12, w4
	mov	w14, #256
	sbfiz	x13, x11, #2, #32
	csetm	x11, lt
	whilelo	p1.s, xzr, x11
	add	x11, x2, x13
	add	x12, x1, x13
	add	x13, x0, x13
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	add	w11, w9, #6
	orr	w12, w9, #0x6
	movi	v3.2d, #0000000000000000
	mul	w11, w3, w11
	cmp	w12, w4
	mov	x10, xzr
	mov	w14, #256
	sbfiz	x13, x11, #2, #32
	csetm	x11, lt
	whilelo	p1.s, xzr, x11
	add	x11, x2, x13
	add	x12, x1, x13
	add	x13, x0, x13
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x15, x14, x8
	csel	x14, x14, x8, lo
	whilelo	p3.s, wzr, w14
	mov	x14, x15
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x13, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x12, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x11, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	add	w11, w9, #7
	orr	w9, w9, #0x7
	movi	v3.2d, #0000000000000000
	mul	w11, w3, w11
	cmp	w9, w4
	mov	x10, xzr
	csetm	x9, lt
	mov	w13, #256
	whilelo	p1.s, xzr, x9
	sbfiz	x12, x11, #2, #32
	add	x9, x2, x12
	add	x11, x1, x12
	add	x12, x0, x12
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	mov	z4.d, x10
	subs	x14, x13, x8
	csel	x13, x13, x8, lo
	whilelo	p3.s, wzr, w13
	mov	x13, x14
	add	z5.d, z1.d, z4.d
	add	z4.d, z0.d, z4.d
	uzp1	z4.s, z4.s, z5.s
	cmpgt	p2.s, p0/z, z2.s, z4.s
	and	p4.b, p3/z, p1.b, p2.b
	and	p2.b, p1/z, p1.b, p2.b
	ld1w	{ z4.s }, p4/z, [x12, x10, lsl #2]
	ld1w	{ z5.s }, p4/z, [x11, x10, lsl #2]
	fadd	z4.s, z4.s, z5.s
	sel	z4.s, p2, z4.s, z3.s
	st1w	{ z4.s }, p4, [x9, x10, lsl #2]
	add	x10, x10, x8
	cmp	x10, #256
	b.lt	0
	ret
