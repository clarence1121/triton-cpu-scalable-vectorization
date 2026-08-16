	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_f2p2_d2p2_v1p0_zicsr2p0_zmmul1p0_zbb1p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl32b1p0_zvl64b1p0"
	.file	"LLVMDialectModule"
	.text
	.globl	masked_add                      # -- Begin function masked_add
	.p2align	7
	.type	masked_add,@function
masked_add:                             # @masked_add
# %bb.0:
	addi	sp, sp, -16
	csrr	a5, vlenb
	li	a6, 52
	mul	a5, a5, a6
	sub	sp, sp, a5
	li	a5, 32
	vsetvli	zero, a5, e32, m8, ta, mu
	vid.v	v8
	li	a6, 64
	vadd.vx	v16, v8, a6
	slliw	a6, a4, 7
	vor.vx	v16, v16, a6
	vmslt.vx	v7, v16, a3
	li	a4, 96
	vadd.vx	v16, v8, a4
	vor.vx	v16, v16, a6
	vmslt.vx	v4, v16, a3
	vor.vx	v24, v8, a6
	vmv.v.i	v16, 0
	vmslt.vx	v5, v24, a3
	vmv.v.i	v24, 0
	vadd.vx	v8, v8, a5
	vmv1r.v	v0, v5
	csrr	a4, vlenb
	li	a5, 19
	mul	a4, a4, a5
	add	a4, sp, a4
	addi	a4, a4, 16
	vs1r.v	v5, (a4)                        # vscale x 8-byte Folded Spill
	slli	a4, a6, 2
	add	a0, a0, a4
	vle32.v	v24, (a0), v0.t
	csrr	a5, vlenb
	li	a7, 44
	mul	a5, a5, a7
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v24, (a5)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vor.vx	v8, v8, a6
	vmv1r.v	v0, v4
	csrr	a5, vlenb
	li	a6, 18
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs1r.v	v4, (a5)                        # vscale x 8-byte Folded Spill
	addi	a5, a0, 384
	vle32.v	v24, (a5), v0.t
	csrr	a5, vlenb
	li	a6, 36
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v24, (a5)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmslt.vx	v6, v8, a3
	vmv1r.v	v0, v7
	csrr	a3, vlenb
	slli	a3, a3, 4
	add	a3, sp, a3
	addi	a3, a3, 16
	vs1r.v	v7, (a3)                        # vscale x 8-byte Folded Spill
	addi	a3, a0, 256
	vle32.v	v24, (a3), v0.t
	csrr	a3, vlenb
	li	a5, 28
	mul	a3, a3, a5
	add	a3, sp, a3
	addi	a3, a3, 16
	vs8r.v	v24, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v6
	csrr	a3, vlenb
	slli	a5, a3, 4
	add	a3, a5, a3
	add	a3, sp, a3
	addi	a3, a3, 16
	vs1r.v	v6, (a3)                        # vscale x 8-byte Folded Spill
	addi	a0, a0, 128
	vle32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a3, 20
	mul	a0, a0, a3
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v5
	add	a1, a1, a4
	vle32.v	v8, (a1), v0.t
	csrr	a0, vlenb
	slli	a0, a0, 3
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v4
	addi	a0, a1, 384
	vle32.v	v8, (a0), v0.t
	addi	a0, sp, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v7
	addi	a0, a1, 256
	vle32.v	v8, (a0), v0.t
	vmv1r.v	v0, v6
	addi	a0, a1, 128
	vle32.v	v16, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 44
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	slli	a0, a0, 3
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v24, (a0)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v24, v0, v24
	csrr	a0, vlenb
	li	a1, 19
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	a2, a2, a4
	vse32.v	v24, (a2), v0.t
	csrr	a0, vlenb
	li	a1, 36
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	addi	a0, sp, 16
	vl8r.v	v24, (a0)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v24, v0, v24
	csrr	a0, vlenb
	li	a1, 18
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 384
	vse32.v	v24, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 28
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v24, (a0)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v24, v8
	csrr	a0, vlenb
	slli	a0, a0, 4
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 256
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 20
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v16
	csrr	a0, vlenb
	slli	a1, a0, 4
	add	a0, a1, a0
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 128
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 52
	mul	a0, a0, a1
	add	sp, sp, a0
	addi	sp, sp, 16
	ret
.Lfunc_end0:
	.size	masked_add, .Lfunc_end0-masked_add
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
