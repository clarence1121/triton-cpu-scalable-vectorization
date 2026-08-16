	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_f2p2_d2p2_v1p0_zicsr2p0_zmmul1p0_zbb1p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl32b1p0_zvl64b1p0"
	.file	"LLVMDialectModule"
	.text
	.globl	streaming                       # -- Begin function streaming
	.p2align	7
	.type	streaming,@function
streaming:                              # @streaming
# %bb.0:
	vsetvli	a5, zero, e64, m4, ta, ma
	vid.v	v8
	slliw	a4, a4, 8
	csrr	a6, vlenb
	sext.w	a5, a2
	slli	a7, a4, 2
	srli	a2, a6, 1
	add	a1, a1, a7
	blez	a5, .LBB0_5
# %bb.1:                                # %.lr.ph.us.preheader
	li	a6, 0
	li	a7, 256
.LBB0_2:                                # %.lr.ph.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_3 Depth 2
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
.LBB0_3:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	vsetvli	zero, t0, e32, m2, ta, mu
	vmv2r.v	v16, v14
	slli	t5, t3, 2
	add	t5, t2, t5
	vle32.v	v16, (t5), v0.t
	vfadd.vv	v12, v12, v16
	addi	t4, t4, -1
	addiw	t3, t3, 256
	bnez	t4, .LBB0_3
# %bb.4:                                # %._crit_edge.us
                                        #   in Loop: Header=BB0_2 Depth=1
	add	t1, a1, t1
	add	a6, a6, a2
	vse32.v	v12, (t1), v0.t
	blt	a6, a7, .LBB0_2
	j	.LBB0_7
.LBB0_5:                                # %.split.preheader
	li	a0, 0
	srli	a5, a6, 3
	slli	a5, a5, 4
	li	a6, 256
	li	a7, 256
.LBB0_6:                                # %.split
                                        # =>This Inner Loop Header: Depth=1
	minu	t0, a7, a2
	sub	a7, a7, a2
	vsetvli	zero, t0, e64, m4, ta, ma
	vadd.vx	v12, v8, a0
	vsetvli	zero, zero, e32, m2, ta, ma
	vnsrl.wi	v16, v12, 0
	vadd.vx	v12, v16, a4
	vmslt.vx	v0, v12, a3
	vmv.v.i	v12, 0
	add	a0, a0, a2
	vse32.v	v12, (a1), v0.t
	add	a1, a1, a5
	blt	a0, a6, .LBB0_6
.LBB0_7:                                # %.split3.us
	ret
.Lfunc_end0:
	.size	streaming, .Lfunc_end0-streaming
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
