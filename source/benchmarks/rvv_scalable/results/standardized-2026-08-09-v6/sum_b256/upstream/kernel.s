	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_f2p2_d2p2_v1p0_zicsr2p0_zmmul1p0_zbb1p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl32b1p0_zvl64b1p0"
	.file	"LLVMDialectModule"
	.text
	.globl	sum_to_scalar                   # -- Begin function sum_to_scalar
	.p2align	7
	.type	sum_to_scalar,@function
sum_to_scalar:                          # @sum_to_scalar
# %bb.0:
	addi	sp, sp, -16
	csrr	a4, vlenb
	li	a5, 58
	mul	a4, a4, a5
	sub	sp, sp, a4
	li	a4, 32
	vsetvli	zero, a4, e32, m8, ta, mu
	vid.v	v16
	li	a5, 224
	vadd.vx	v8, v16, a5
	slliw	a3, a3, 8
	vor.vx	v8, v8, a3
	vmslt.vx	v0, v8, a2
	li	a5, 192
	vadd.vx	v8, v16, a5
	vmv.v.i	v16, 0
	vor.vx	v24, v8, a3
	vmv.v.i	v8, 0
	slli	a5, a3, 2
	add	a0, a0, a5
	addi	a5, a0, 896
	vle32.v	v8, (a5), v0.t
	csrr	a5, vlenb
	li	a6, 50
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v8, (a5)                        # vscale x 64-byte Folded Spill
	vmslt.vx	v0, v24, a2
	li	a5, 64
	vid.v	v24
	vadd.vx	v8, v24, a5
	vor.vx	v8, v8, a3
	csrr	a5, vlenb
	li	a6, 34
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v8, (a5)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	addi	a5, a0, 768
	vle32.v	v8, (a5), v0.t
	csrr	a5, vlenb
	li	a6, 42
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v8, (a5)                        # vscale x 64-byte Folded Spill
	csrr	a5, vlenb
	li	a6, 34
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vl8r.v	v0, (a5)                        # vscale x 64-byte Folded Reload
	vmslt.vx	v8, v0, a2
	csrr	a5, vlenb
	slli	a6, a5, 4
	add	a5, a6, a5
	add	a5, sp, a5
	addi	a5, a5, 16
	vs1r.v	v8, (a5)                        # vscale x 8-byte Folded Spill
	li	a5, 160
	vadd.vx	v8, v24, a5
	vor.vx	v8, v8, a3
	vmslt.vx	v0, v8, a2
	li	a5, 128
	vadd.vx	v8, v24, a5
	vor.vx	v24, v8, a3
	vmv.v.i	v8, 0
	addi	a5, a0, 640
	vle32.v	v8, (a5), v0.t
	csrr	a5, vlenb
	li	a6, 34
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v8, (a5)                        # vscale x 64-byte Folded Spill
	vmslt.vx	v0, v24, a2
	li	a5, 96
	vid.v	v8
	vadd.vx	v8, v8, a5
	vor.vx	v8, v8, a3
	vmslt.vx	v24, v8, a2
	csrr	a5, vlenb
	li	a6, 18
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs1r.v	v24, (a5)                       # vscale x 8-byte Folded Spill
	vmv.v.i	v8, 0
	addi	a5, a0, 512
	vle32.v	v8, (a5), v0.t
	csrr	a5, vlenb
	li	a6, 26
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v8, (a5)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vid.v	v8
	vadd.vx	v8, v8, a4
	csrr	a4, vlenb
	li	a5, 18
	mul	a4, a4, a5
	add	a4, sp, a4
	addi	a4, a4, 16
	vl1r.v	v0, (a4)                        # vscale x 8-byte Folded Reload
	addi	a4, a0, 384
	vle32.v	v24, (a4), v0.t
	csrr	a4, vlenb
	li	a5, 18
	mul	a4, a4, a5
	add	a4, sp, a4
	addi	a4, a4, 16
	vs8r.v	v24, (a4)                       # vscale x 64-byte Folded Spill
	vor.vx	v24, v8, a3
	vmv.v.i	v8, 0
	csrr	a4, vlenb
	slli	a5, a4, 4
	add	a4, a5, a4
	add	a4, sp, a4
	addi	a4, a4, 16
	vl1r.v	v0, (a4)                        # vscale x 8-byte Folded Reload
	addi	a4, a0, 256
	vle32.v	v8, (a4), v0.t
	addi	a4, sp, 16
	vs8r.v	v8, (a4)                        # vscale x 64-byte Folded Spill
	vmslt.vx	v7, v24, a2
	csrr	a4, vlenb
	slli	a5, a4, 4
	add	a4, a5, a4
	add	a4, sp, a4
	addi	a4, a4, 16
	vs1r.v	v7, (a4)                        # vscale x 8-byte Folded Spill
	vid.v	v24
	vor.vx	v24, v24, a3
	csrr	a3, vlenb
	slli	a3, a3, 3
	add	a3, sp, a3
	addi	a3, a3, 16
	vs8r.v	v24, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	csrr	a3, vlenb
	slli	a3, a3, 3
	add	a3, sp, a3
	addi	a3, a3, 16
	vl8r.v	v8, (a3)                        # vscale x 64-byte Folded Reload
	vmslt.vx	v7, v8, a2
	csrr	a2, vlenb
	slli	a2, a2, 4
	add	a2, sp, a2
	addi	a2, a2, 16
	vs1r.v	v7, (a2)                        # vscale x 8-byte Folded Spill
	csrr	a2, vlenb
	slli	a3, a2, 4
	add	a2, a3, a2
	add	a2, sp, a2
	addi	a2, a2, 16
	vl1r.v	v0, (a2)                        # vscale x 8-byte Folded Reload
	addi	a2, a0, 128
	vle32.v	v24, (a2), v0.t
	csrr	a2, vlenb
	slli	a2, a2, 4
	add	a2, sp, a2
	addi	a2, a2, 16
	vl1r.v	v0, (a2)                        # vscale x 8-byte Folded Reload
	vle32.v	v16, (a0), v0.t
	vmv.s.x	v7, zero
	vfredosum.vs	v16, v16, v7
	vfredosum.vs	v16, v24, v16
	addi	a0, sp, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfredosum.vs	v8, v8, v16
	csrr	a0, vlenb
	li	a2, 18
	mul	a0, a0, a2
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v16, (a0)                       # vscale x 64-byte Folded Reload
	vfredosum.vs	v8, v16, v8
	csrr	a0, vlenb
	li	a2, 26
	mul	a0, a0, a2
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v16, (a0)                       # vscale x 64-byte Folded Reload
	vfredosum.vs	v8, v16, v8
	csrr	a0, vlenb
	li	a2, 34
	mul	a0, a0, a2
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v16, (a0)                       # vscale x 64-byte Folded Reload
	vfredosum.vs	v8, v16, v8
	csrr	a0, vlenb
	li	a2, 42
	mul	a0, a0, a2
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v16, (a0)                       # vscale x 64-byte Folded Reload
	vfredosum.vs	v8, v16, v8
	csrr	a0, vlenb
	li	a2, 50
	mul	a0, a0, a2
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v16, (a0)                       # vscale x 64-byte Folded Reload
	vfredosum.vs	v8, v16, v8
	vsetivli	zero, 1, e32, m1, ta, ma
	vse32.v	v8, (a1)
	csrr	a0, vlenb
	li	a1, 58
	mul	a0, a0, a1
	add	sp, sp, a0
	addi	sp, sp, 16
	ret
.Lfunc_end0:
	.size	sum_to_scalar, .Lfunc_end0-sum_to_scalar
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
