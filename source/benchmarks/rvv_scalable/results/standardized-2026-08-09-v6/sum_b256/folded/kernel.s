	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_f2p2_d2p2_v1p0_zicsr2p0_zmmul1p0_zbb1p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl32b1p0_zvl64b1p0"
	.file	"LLVMDialectModule"
	.text
	.globl	sum_to_scalar                   # -- Begin function sum_to_scalar
	.p2align	7
	.type	sum_to_scalar,@function
sum_to_scalar:                          # @sum_to_scalar
# %bb.0:
	slliw	a4, a3, 8
	sext.w	a2, a2
	sub	a3, a2, a4
	blez	a3, .LBB0_4
# %bb.1:                                # %.lr.ph.preheader
	li	a2, 0
	vsetvli	a5, zero, e32, m2, ta, ma
	vmv.v.i	v8, 0
	csrr	a5, vlenb
	max	a3, a3, zero
	li	a6, 256
	min	a3, a3, a6
	vmv.v.i	v10, 0
	srli	a6, a5, 3
	slli	a7, a4, 2
	srli	a4, a5, 1
	add	a0, a0, a7
	slli	a5, a6, 4
	mv	a6, a3
.LBB0_2:                                # %.lr.ph
                                        # =>This Inner Loop Header: Depth=1
	vmv2r.v	v12, v8
	minu	a7, a6, a4
	vsetvli	zero, a7, e32, m2, tu, ma
	vle32.v	v12, (a0)
	vsetvli	a7, zero, e32, m2, ta, ma
	vfadd.vv	v10, v10, v12
	add	a2, a2, a4
	add	a0, a0, a5
	sub	a6, a6, a4
	blt	a2, a3, .LBB0_2
# %bb.3:                                # %._crit_edge
	vmv.s.x	v8, zero
	vfredosum.vs	v8, v10, v8
	vsetivli	zero, 1, e32, m1, ta, ma
	vse32.v	v8, (a1)
	ret
.LBB0_4:
	vsetvli	a0, zero, e32, m2, ta, ma
	vmv.v.i	v10, 0
	vmv.s.x	v8, zero
	vfredosum.vs	v8, v10, v8
	vsetivli	zero, 1, e32, m1, ta, ma
	vse32.v	v8, (a1)
	ret
.Lfunc_end0:
	.size	sum_to_scalar, .Lfunc_end0-sum_to_scalar
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
