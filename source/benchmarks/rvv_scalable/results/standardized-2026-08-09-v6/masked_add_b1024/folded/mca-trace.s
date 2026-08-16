	slliw	a5, a4, 10
	sext.w	a3, a3
	sub	a4, a3, a5
	blez	a4, 0
	li	a3, 0
	csrr	a6, vlenb
	max	a4, a4, zero
	li	a7, 1024
	min	a4, a4, a7
	srli	a7, a6, 3
	slli	t0, a5, 2
	srli	a5, a6, 1
	add	a0, a0, t0
	add	a1, a1, t0
	add	a2, a2, t0
	slli	a6, a7, 4
	mv	a7, a4
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	minu	t0, a7, a5
	vsetvli	zero, t0, e32, m2, ta, ma
	vle32.v	v8, (a0)
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a3, a3, a5
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a5
	blt	a3, a4, 0
	ret
