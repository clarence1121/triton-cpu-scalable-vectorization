	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_f2p2_d2p2_v1p0_zicsr2p0_zmmul1p0_zbb1p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl1024b1p0_zvl128b1p0_zvl256b1p0_zvl32b1p0_zvl512b1p0_zvl64b1p0"
	.file	"LLVMDialectModule"
	.text
	.globl	masked_add                      # -- Begin function masked_add
	.p2align	7
	.type	masked_add,@function
masked_add:                             # @masked_add
# %bb.0:
	slliw	a5, a4, 10
	sext.w	a3, a3
	sub	a4, a3, a5
	blez	a4, .LBB0_3
# %bb.1:                                # %.lr.ph.preheader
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
.LBB0_2:                                # %.lr.ph
                                        # =>This Inner Loop Header: Depth=1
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
	blt	a3, a4, .LBB0_2
.LBB0_3:                                # %._crit_edge
	ret
.Lfunc_end0:
	.size	masked_add, .Lfunc_end0-masked_add
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
