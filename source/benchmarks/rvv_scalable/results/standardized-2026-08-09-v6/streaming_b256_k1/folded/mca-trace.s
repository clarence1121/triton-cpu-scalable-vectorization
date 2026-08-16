	slliw	a4, a4, 8
	sext.w	a3, a3
	sub	a3, a3, a4
	blez	a3, 0
	csrr	a6, vlenb
	max	a3, a3, zero
	li	a5, 256
	min	a3, a3, a5
	slli	a7, a4, 2
	sext.w	a5, a2
	srli	a2, a6, 1
	add	a1, a1, a7
	blez	a5, 0
	li	a6, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, 0
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, 0
	j	0
	ret
