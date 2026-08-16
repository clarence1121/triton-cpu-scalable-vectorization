	li	a4, 0
	vsetvli	a5, zero, e32, m2, ta, ma
	vmv.v.i	v12, 0
	vsetvli	zero, zero, e64, m4, ta, ma
	vid.v	v8
	slliw	a3, a3, 8
	csrr	a6, vlenb
	vmv2r.v	v14, v12
	srli	a5, a6, 1
	slli	a7, a3, 2
	add	a0, a0, a7
	slli	a6, a6, 1
	li	a7, 256
	li	t0, 256
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	minu	t1, t0, a5
	vsetvli	zero, t1, e64, m4, ta, ma
	vadd.vx	v16, v8, a4
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v20, v16, 0
	vadd.vx	v16, v20, a3
	vmslt.vx	v0, v16, a2
	vmv2r.v	v16, v12
	vsetvli	zero, zero, e32, m2, tu, mu
	vle32.v	v16, (a0), v0.t
	vsetvli	t1, zero, e32, m2, ta, ma
	vfadd.vv	v14, v14, v16
	add	a4, a4, a5
	add	a0, a0, a6
	sub	t0, t0, a5
	blt	a4, a7, 0
	vmv.s.x	v8, zero
	vfredosum.vs	v8, v14, v8
	vsetivli	zero, 1, e32, m1, ta, ma
	vse32.v	v8, (a1)
	ret
