	slliw	a7, a6, 3
	sext.w	a4, a4
	sext.w	a5, a5
	sub	a7, a4, a7
	min	a4, a7, a5
	blez	a4, 0
	addi	sp, sp, -16
	sd	s0, 8(sp)
	li	a4, 0
	mul	t0, a6, a3
	csrr	t1, vlenb
	max	a5, a5, zero
	li	a6, 256
	li	t2, 8
	min	a5, a5, a6
	minu	a6, a7, t2
	srli	t2, t1, 3
	srli	a7, t1, 1
	slliw	t0, t0, 3
	slli	t1, t2, 4
	li	t2, 0
	slli	t5, t0, 2
	add	t3, a2, t5
	add	t4, a1, t5
	add	t5, a0, t5
	mv	t6, a5
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	addi	a4, a4, 1
	addw	t0, t0, a3
	bne	a4, a6, 0
	li	t2, 0
	slli	t5, t0, 2
	add	t3, a2, t5
	add	t4, a1, t5
	add	t5, a0, t5
	mv	t6, a5
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	addi	a4, a4, 1
	addw	t0, t0, a3
	bne	a4, a6, 0
	li	t2, 0
	slli	t5, t0, 2
	add	t3, a2, t5
	add	t4, a1, t5
	add	t5, a0, t5
	mv	t6, a5
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	addi	a4, a4, 1
	addw	t0, t0, a3
	bne	a4, a6, 0
	li	t2, 0
	slli	t5, t0, 2
	add	t3, a2, t5
	add	t4, a1, t5
	add	t5, a0, t5
	mv	t6, a5
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	addi	a4, a4, 1
	addw	t0, t0, a3
	bne	a4, a6, 0
	li	t2, 0
	slli	t5, t0, 2
	add	t3, a2, t5
	add	t4, a1, t5
	add	t5, a0, t5
	mv	t6, a5
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	addi	a4, a4, 1
	addw	t0, t0, a3
	bne	a4, a6, 0
	li	t2, 0
	slli	t5, t0, 2
	add	t3, a2, t5
	add	t4, a1, t5
	add	t5, a0, t5
	mv	t6, a5
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	addi	a4, a4, 1
	addw	t0, t0, a3
	bne	a4, a6, 0
	li	t2, 0
	slli	t5, t0, 2
	add	t3, a2, t5
	add	t4, a1, t5
	add	t5, a0, t5
	mv	t6, a5
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	addi	a4, a4, 1
	addw	t0, t0, a3
	bne	a4, a6, 0
	li	t2, 0
	slli	t5, t0, 2
	add	t3, a2, t5
	add	t4, a1, t5
	add	t5, a0, t5
	mv	t6, a5
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, 0
	addi	a4, a4, 1
	addw	t0, t0, a3
	bne	a4, a6, 0
	ld	s0, 8(sp)
	addi	sp, sp, 16
	ret
