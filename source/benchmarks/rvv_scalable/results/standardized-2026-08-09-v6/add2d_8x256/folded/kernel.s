	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_f2p2_d2p2_v1p0_zicsr2p0_zmmul1p0_zbb1p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl32b1p0_zvl64b1p0"
	.file	"LLVMDialectModule"
	.text
	.globl	add2d                           # -- Begin function add2d
	.p2align	7
	.type	add2d,@function
add2d:                                  # @add2d
# %bb.0:
	slliw	a7, a6, 3
	sext.w	a4, a4
	sext.w	a5, a5
	sub	a7, a4, a7
	min	a4, a7, a5
	blez	a4, .LBB0_6
# %bb.1:                                # %.lr.ph.preheader
	addi	sp, sp, -16
	sd	s0, 8(sp)                       # 8-byte Folded Spill
	li	a4, 0
	mul	t0, a6, a3
	csrr	t1, vlenb
	max	a5, a5, zero
	li	a6, 256
	li	t2, 8
	min	a5, a5, a6
	minu	a6, a7, t2
	srli	t2, t1, 3
	srli	a7, t1, 1
	slliw	t0, t0, 3
	slli	t1, t2, 4
.LBB0_2:                                # %.lr.ph
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_3 Depth 2
	li	t2, 0
	slli	t5, t0, 2
	add	t3, a2, t5
	add	t4, a1, t5
	add	t5, a0, t5
	mv	t6, a5
.LBB0_3:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	minu	s0, t6, a7
	vsetvli	zero, s0, e32, m2, ta, ma
	vle32.v	v8, (t5)
	vle32.v	v10, (t4)
	vfadd.vv	v8, v8, v10
	add	t2, t2, a7
	vse32.v	v8, (t3)
	add	t3, t3, t1
	add	t4, t4, t1
	add	t5, t5, t1
	sub	t6, t6, a7
	blt	t2, a5, .LBB0_3
# %bb.4:                                # %._crit_edge
                                        #   in Loop: Header=BB0_2 Depth=1
	addi	a4, a4, 1
	addw	t0, t0, a3
	bne	a4, a6, .LBB0_2
# %bb.5:
	ld	s0, 8(sp)                       # 8-byte Folded Reload
	addi	sp, sp, 16
.LBB0_6:                                # %._crit_edge5.split
	ret
.Lfunc_end0:
	.size	add2d, .Lfunc_end0-add2d
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
