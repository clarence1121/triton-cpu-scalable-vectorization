	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_f2p2_d2p2_v1p0_zicsr2p0_zmmul1p0_zbb1p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl32b1p0_zvl64b1p0"
	.file	"LLVMDialectModule"
	.text
	.globl	streaming                       # -- Begin function streaming
	.p2align	7
	.type	streaming,@function
streaming:                              # @streaming
# %bb.0:
	slliw	a4, a4, 8
	sext.w	a3, a3
	sub	a3, a3, a4
	blez	a3, .LBB0_8
# %bb.1:                                # %.lr.ph4
	csrr	a6, vlenb
	max	a3, a3, zero
	li	a5, 256
	min	a3, a3, a5
	slli	a7, a4, 2
	sext.w	a5, a2
	srli	a2, a6, 1
	add	a1, a1, a7
	blez	a5, .LBB0_6
# %bb.2:                                # %.lr.ph.us.preheader
	li	a6, 0
.LBB0_3:                                # %.lr.ph.us
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
	sub	a7, a3, a6
	minu	a7, a7, a2
	vsetvli	zero, a7, e32, m2, ta, ma
	vmv.v.i	v8, 0
	slli	a7, a6, 2
	add	t0, a0, a7
	mv	t1, a4
	mv	t2, a5
.LBB0_4:                                #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slli	t3, t1, 2
	add	t3, t0, t3
	vle32.v	v10, (t3)
	vfadd.vv	v8, v8, v10
	addi	t2, t2, -1
	addiw	t1, t1, 256
	bnez	t2, .LBB0_4
# %bb.5:                                # %._crit_edge.us
                                        #   in Loop: Header=BB0_3 Depth=1
	add	a7, a1, a7
	add	a6, a6, a2
	vse32.v	v8, (a7)
	blt	a6, a3, .LBB0_3
	j	.LBB0_8
.LBB0_6:                                # %.lr.ph4.split.preheader
	li	a0, 0
	srli	a4, a6, 3
	slli	a4, a4, 4
	mv	a5, a3
.LBB0_7:                                # %.lr.ph4.split
                                        # =>This Inner Loop Header: Depth=1
	minu	a6, a5, a2
	vsetvli	zero, a6, e32, m2, ta, ma
	vmv.v.i	v8, 0
	add	a0, a0, a2
	vse32.v	v8, (a1)
	add	a1, a1, a4
	sub	a5, a5, a2
	blt	a0, a3, .LBB0_7
.LBB0_8:                                # %._crit_edge5
	ret
.Lfunc_end0:
	.size	streaming, .Lfunc_end0-streaming
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
