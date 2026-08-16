	li	a5, 0
	vsetvli	a6, zero, e64, m4, ta, ma
	vid.v	v8
	slliw	a4, a4, 10
	csrr	a7, vlenb
	srli	a6, a7, 1
	slli	t0, a4, 2
	add	a0, a0, t0
	add	a1, a1, t0
	add	a2, a2, t0
	slli	a7, a7, 1
	li	t0, 1024
	li	t1, 1024
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	minu	t2, t1, a6
	sub	t1, t1, a6
	vsetvli	zero, t2, e64, m4, ta, ma
	vadd.vx	v12, v8, a5
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vle32.v	v12, (a0), v0.t
	vmv.v.i	v14, 0
	vle32.v	v16, (a1), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vfadd.vv	v14, v12, v16, v0.t
	add	a5, a5, a6
	vse32.v	v14, (a2), v0.t
	add	a2, a2, a7
	add	a1, a1, a7
	add	a0, a0, a7
	blt	a5, t0, 0
	ret
