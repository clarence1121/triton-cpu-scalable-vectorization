	vsetvli	a5, zero, e64, m4, ta, ma
	vid.v	v8
	slliw	a4, a4, 8
	csrr	a6, vlenb
	sext.w	a5, a2
	slli	a7, a4, 2
	srli	a2, a6, 1
	add	a1, a1, a7
	blez	a5, 0
	li	a6, 0
	li	a7, 256
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	sub	t0, a7, a6
	minu	t0, t0, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a6
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v14, v16, a4
	vmv.v.i	v12, 0
	vmslt.vx	v0, v14, a3
	vmv.v.i	v14, 0
	slli	t1, a6, 2
	add	t2, a0, t1
	mv	t3, a4
	mv	t4, a5
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, 0
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, 0
	j	0
	ret
