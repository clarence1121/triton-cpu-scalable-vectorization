	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_f2p2_d2p2_v1p0_zicsr2p0_zmmul1p0_zbb1p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl1024b1p0_zvl128b1p0_zvl256b1p0_zvl32b1p0_zvl512b1p0_zvl64b1p0"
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
	li	a5, 256
	vsetvli	zero, a5, e32, m8, ta, mu
	vid.v	v0
	li	a6, 512
	vadd.vx	v16, v0, a6
	slliw	a6, a4, 10
	vor.vx	v16, v16, a6
	vmslt.vx	v8, v16, a3
	csrr	a4, vlenb
	li	a7, 51
	mul	a4, a4, a7
	add	a4, sp, a4
	addi	a4, a4, 16
	vs1r.v	v8, (a4)                        # vscale x 8-byte Folded Spill
	li	a4, 768
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, a6
	vmslt.vx	v8, v16, a3
	csrr	a4, vlenb
	li	a7, 49
	mul	a4, a4, a7
	add	a4, sp, a4
	addi	a4, a4, 16
	vs1r.v	v8, (a4)                        # vscale x 8-byte Folded Spill
	vor.vx	v24, v0, a6
	vmv.v.i	v8, 0
	vmslt.vx	v16, v24, a3
	csrr	a4, vlenb
	li	a7, 50
	mul	a4, a4, a7
	add	a4, sp, a4
	addi	a4, a4, 16
	vs1r.v	v16, (a4)                       # vscale x 8-byte Folded Spill
	vmv.v.i	v24, 0
	vadd.vx	v0, v0, a5
	csrr	a4, vlenb
	slli	a5, a4, 5
	add	a4, a5, a4
	add	a4, sp, a4
	addi	a4, a4, 16
	vs8r.v	v0, (a4)                        # vscale x 64-byte Folded Spill
	vmv1r.v	v0, v16
	slli	a4, a6, 2
	add	a5, a0, a4
	vle32.v	v24, (a5), v0.t
	csrr	a0, vlenb
	li	a7, 41
	mul	a0, a0, a7
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v24, (a0)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	csrr	a0, vlenb
	slli	a7, a0, 5
	add	a0, a7, a0
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v24, (a0)                       # vscale x 64-byte Folded Reload
	vor.vx	v24, v24, a6
	csrr	a0, vlenb
	li	a6, 25
	mul	a0, a0, a6
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v24, (a0)                       # vscale x 64-byte Folded Spill
	csrr	a0, vlenb
	li	a6, 49
	mul	a0, a0, a6
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v25, (a0)                       # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v25
	li	a0, 3
	slli	a0, a0, 10
	add	a6, a5, a0
	vle32.v	v16, (a6), v0.t
	csrr	a6, vlenb
	slli	a7, a6, 5
	add	a6, a7, a6
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v16, (a6)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	csrr	a6, vlenb
	li	a7, 25
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v0, (a6)                        # vscale x 64-byte Folded Reload
	vmslt.vx	v24, v0, a3
	csrr	a3, vlenb
	li	a6, 51
	mul	a3, a3, a6
	add	a3, sp, a3
	addi	a3, a3, 16
	vl1r.v	v7, (a3)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v7
	li	a3, 1
	slli	a3, a3, 11
	add	a6, a5, a3
	vle32.v	v16, (a6), v0.t
	csrr	a6, vlenb
	li	a7, 25
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v16, (a6)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vmv1r.v	v0, v24
	csrr	a6, vlenb
	slli	a6, a6, 4
	add	a6, sp, a6
	addi	a6, a6, 16
	vs1r.v	v24, (a6)                       # vscale x 8-byte Folded Spill
	addi	a5, a5, 1024
	vle32.v	v16, (a5), v0.t
	csrr	a5, vlenb
	slli	a6, a5, 4
	add	a5, a6, a5
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v16, (a5)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	csrr	a5, vlenb
	li	a6, 50
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vl1r.v	v0, (a5)                        # vscale x 8-byte Folded Reload
	add	a1, a1, a4
	vle32.v	v16, (a1), v0.t
	csrr	a5, vlenb
	slli	a5, a5, 3
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v16, (a5)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vmv1r.v	v0, v25
	add	a5, a1, a0
	vle32.v	v16, (a5), v0.t
	addi	a5, sp, 16
	vs8r.v	v16, (a5)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vmv1r.v	v0, v7
	add	a5, a1, a3
	vle32.v	v16, (a5), v0.t
	vmv1r.v	v0, v24
	addi	a1, a1, 1024
	vle32.v	v8, (a1), v0.t
	csrr	a1, vlenb
	li	a5, 41
	mul	a1, a1, a5
	add	a1, sp, a1
	addi	a1, a1, 16
	vl8r.v	v0, (a1)                        # vscale x 64-byte Folded Reload
	csrr	a1, vlenb
	slli	a1, a1, 3
	add	a1, sp, a1
	addi	a1, a1, 16
	vl8r.v	v24, (a1)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v24, v0, v24
	csrr	a1, vlenb
	li	a5, 50
	mul	a1, a1, a5
	add	a1, sp, a1
	addi	a1, a1, 16
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	add	a2, a2, a4
	vse32.v	v24, (a2), v0.t
	csrr	a1, vlenb
	slli	a4, a1, 5
	add	a1, a4, a1
	add	a1, sp, a1
	addi	a1, a1, 16
	vl8r.v	v0, (a1)                        # vscale x 64-byte Folded Reload
	addi	a1, sp, 16
	vl8r.v	v24, (a1)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v24, v0, v24
	csrr	a1, vlenb
	li	a4, 49
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 16
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	add	a0, a2, a0
	vse32.v	v24, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 25
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v24, (a0)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v16, v24, v16
	csrr	a0, vlenb
	li	a1, 51
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	a3, a2, a3
	vse32.v	v16, (a3), v0.t
	csrr	a0, vlenb
	slli	a1, a0, 4
	add	a0, a1, a0
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v16, (a0)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v16, v8
	csrr	a0, vlenb
	slli	a0, a0, 4
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 1024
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
