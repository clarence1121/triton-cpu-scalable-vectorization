	addi	sp, sp, -16
	sd	s0, 8(sp)
	sd	s1, 0(sp)
	li	t0, 0
	vsetvli	a7, zero, e64, m4, ta, ma
	vid.v	v8
	sext.w	a7, a4
	slliw	a6, a6, 3
	slt	a4, a6, a7
	vsetvli	zero, zero, e8, mf2, ta, ma
	vmv.v.x	v12, a4
	mulw	t2, a6, a3
	csrr	t5, vlenb
	srli	t1, t5, 3
	srli	a4, t5, 1
	slli	t4, t2, 2
	vmsne.vi	v12, v12, 0
	add	t2, a0, t4
	add	t3, a1, t4
	add	t4, a2, t4
	slli	t5, t5, 1
	li	t6, 256
	li	s0, 256
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	minu	s1, s0, a4
	sub	s0, s0, a4
	vsetvli	zero, s1, e64, m4, ta, ma
	vadd.vx	v16, v8, t0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t2), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t0, t0, a4
	vse32.v	v16, (t4), v0.t
	add	t4, t4, t5
	add	t3, t3, t5
	add	t2, t2, t5
	blt	t0, t6, 0
	li	t2, 0
	ori	t0, a6, 1
	slt	t0, t0, a7
	vsetvli	t3, zero, e8, mf2, ta, ma
	vmv.v.x	v12, t0
	addi	t0, a6, 1
	mulw	t0, a3, t0
	vmsne.vi	v12, v12, 0
	slli	t4, t0, 2
	add	t3, a2, t4
	slli	t0, t1, 4
	add	t1, a1, t4
	add	t4, a0, t4
	li	t5, 256
	li	t6, 256
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t2
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t2, t2, a4
	vse32.v	v16, (t3), v0.t
	add	t3, t3, t0
	add	t1, t1, t0
	add	t4, t4, t0
	blt	t2, t5, 0
	li	t1, 0
	ori	t2, a6, 2
	slt	t2, t2, a7
	vsetvli	t3, zero, e8, mf2, ta, ma
	vmv.v.x	v12, t2
	addi	t2, a6, 2
	mulw	t2, a3, t2
	vmsne.vi	v12, v12, 0
	slli	t4, t2, 2
	add	t2, a2, t4
	add	t3, a1, t4
	add	t4, a0, t4
	li	t5, 256
	li	t6, 256
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	li	t1, 0
	ori	t2, a6, 3
	slt	t2, t2, a7
	vsetvli	t3, zero, e8, mf2, ta, ma
	vmv.v.x	v12, t2
	addi	t2, a6, 3
	mulw	t2, a3, t2
	vmsne.vi	v12, v12, 0
	slli	t4, t2, 2
	add	t2, a2, t4
	add	t3, a1, t4
	add	t4, a0, t4
	li	t5, 256
	li	t6, 256
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	li	t1, 0
	ori	t2, a6, 4
	slt	t2, t2, a7
	vsetvli	t3, zero, e8, mf2, ta, ma
	vmv.v.x	v12, t2
	addi	t2, a6, 4
	mulw	t2, a3, t2
	vmsne.vi	v12, v12, 0
	slli	t4, t2, 2
	add	t2, a2, t4
	add	t3, a1, t4
	add	t4, a0, t4
	li	t5, 256
	li	t6, 256
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	li	t1, 0
	ori	t2, a6, 5
	slt	t2, t2, a7
	vsetvli	t3, zero, e8, mf2, ta, ma
	vmv.v.x	v12, t2
	addi	t2, a6, 5
	mulw	t2, a3, t2
	vmsne.vi	v12, v12, 0
	slli	t4, t2, 2
	add	t2, a2, t4
	add	t3, a1, t4
	add	t4, a0, t4
	li	t5, 256
	li	t6, 256
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	li	t1, 0
	ori	t2, a6, 6
	slt	t2, t2, a7
	vsetvli	t3, zero, e8, mf2, ta, ma
	vmv.v.x	v12, t2
	addi	t2, a6, 6
	mulw	t2, a3, t2
	vmsne.vi	v12, v12, 0
	slli	t4, t2, 2
	add	t2, a2, t4
	add	t3, a1, t4
	add	t4, a0, t4
	li	t5, 256
	li	t6, 256
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	minu	s0, t6, a4
	sub	t6, t6, a4
	vsetvli	zero, s0, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (t4), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (t3), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (t2), v0.t
	add	t2, t2, t0
	add	t3, t3, t0
	add	t4, t4, t0
	blt	t1, t5, 0
	li	t1, 0
	ori	t2, a6, 7
	slt	a7, t2, a7
	vsetvli	t2, zero, e8, mf2, ta, ma
	vmv.v.x	v12, a7
	addi	a6, a6, 7
	mulw	a3, a3, a6
	vmsne.vi	v12, v12, 0
	slli	a3, a3, 2
	add	a2, a2, a3
	add	a1, a1, a3
	add	a0, a0, a3
	li	a3, 256
	li	a6, 256
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	minu	a7, a6, a4
	sub	a6, a6, a4
	vsetvli	zero, a7, e64, m4, ta, ma
	vadd.vx	v16, v8, t1
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v14, v16, 0
	vmslt.vx	v13, v14, a5
	vmand.mm	v0, v12, v13
	vle32.v	v14, (a0), v0.t
	vmv.v.i	v16, 0
	vle32.v	v18, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v16, v14, v18, v0.t
	add	t1, t1, a4
	vse32.v	v16, (a2), v0.t
	add	a2, a2, t0
	add	a1, a1, t0
	add	a0, a0, t0
	blt	t1, a3, 0
	ld	s0, 8(sp)
	ld	s1, 0(sp)
	addi	sp, sp, 16
	ret
