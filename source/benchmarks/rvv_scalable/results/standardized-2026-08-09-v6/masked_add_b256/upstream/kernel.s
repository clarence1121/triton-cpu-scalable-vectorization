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
	li	a6, 120
	mul	a5, a5, a6
	sub	sp, sp, a5
	li	a5, 32
	vsetvli	zero, a5, e32, m8, ta, mu
	vid.v	v24
	li	a6, 64
	vadd.vx	v16, v24, a6
	slliw	a6, a4, 8
	vor.vx	v16, v16, a6
	vmslt.vx	v8, v16, a3
	csrr	a4, vlenb
	li	a7, 119
	mul	a4, a4, a7
	add	a4, sp, a4
	addi	a4, a4, 16
	vs1r.v	v8, (a4)                        # vscale x 8-byte Folded Spill
	li	a4, 96
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, a6
	vmslt.vx	v7, v16, a3
	li	a4, 160
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, a6
	vmslt.vx	v5, v16, a3
	li	a4, 192
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, a6
	vmslt.vx	v4, v16, a3
	vor.vx	v16, v24, a6
	vmslt.vx	v3, v16, a3
	li	a4, 224
	vadd.vx	v8, v24, a4
	vmv.v.i	v24, 0
	vor.vx	v16, v8, a6
	vmv.v.i	v8, 0
	vmslt.vx	v1, v16, a3
	vmv1r.v	v0, v3
	csrr	a4, vlenb
	li	a7, 45
	mul	a4, a4, a7
	add	a4, sp, a4
	addi	a4, a4, 16
	vs1r.v	v3, (a4)                        # vscale x 8-byte Folded Spill
	slli	a4, a6, 2
	add	a0, a0, a4
	vle32.v	v8, (a0), v0.t
	csrr	a7, vlenb
	li	t0, 111
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vs8r.v	v8, (a7)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	li	a7, 128
	vid.v	v16
	vadd.vx	v16, v16, a7
	vmv1r.v	v0, v1
	csrr	a7, vlenb
	li	t0, 44
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vs1r.v	v1, (a7)                        # vscale x 8-byte Folded Spill
	addi	a7, a0, 896
	vle32.v	v8, (a7), v0.t
	csrr	a7, vlenb
	li	t0, 103
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vs8r.v	v8, (a7)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vor.vx	v16, v16, a6
	vmv1r.v	v0, v4
	vmv1r.v	v6, v4
	csrr	a7, vlenb
	li	t0, 54
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vs1r.v	v4, (a7)                        # vscale x 8-byte Folded Spill
	addi	a7, a0, 768
	vle32.v	v8, (a7), v0.t
	csrr	a7, vlenb
	li	t0, 95
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vs8r.v	v8, (a7)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v2, v16, a3
	vmv1r.v	v4, v5
	csrr	a7, vlenb
	li	t0, 43
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vs1r.v	v5, (a7)                        # vscale x 8-byte Folded Spill
	vmv1r.v	v0, v5
	addi	a7, a0, 640
	vle32.v	v8, (a7), v0.t
	csrr	a7, vlenb
	li	t0, 87
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vs8r.v	v8, (a7)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vid.v	v8
	vadd.vx	v8, v8, a5
	vmv1r.v	v0, v2
	csrr	a5, vlenb
	li	a7, 42
	mul	a5, a5, a7
	add	a5, sp, a5
	addi	a5, a5, 16
	vs1r.v	v2, (a5)                        # vscale x 8-byte Folded Spill
	addi	a5, a0, 512
	vle32.v	v16, (a5), v0.t
	csrr	a5, vlenb
	li	a7, 79
	mul	a5, a5, a7
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v16, (a5)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vor.vx	v8, v8, a6
	vmv1r.v	v5, v7
	csrr	a5, vlenb
	li	a6, 41
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs1r.v	v7, (a5)                        # vscale x 8-byte Folded Spill
	vmv1r.v	v0, v7
	addi	a5, a0, 384
	vle32.v	v16, (a5), v0.t
	csrr	a5, vlenb
	li	a6, 71
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v16, (a5)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vmslt.vx	v7, v8, a3
	csrr	a3, vlenb
	li	a5, 119
	mul	a3, a3, a5
	add	a3, sp, a3
	addi	a3, a3, 16
	vl1r.v	v8, (a3)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v8
	addi	a3, a0, 256
	vle32.v	v16, (a3), v0.t
	csrr	a3, vlenb
	slli	a5, a3, 6
	sub	a3, a5, a3
	add	a3, sp, a3
	addi	a3, a3, 16
	vs8r.v	v16, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vmv1r.v	v0, v7
	csrr	a3, vlenb
	li	a5, 40
	mul	a3, a3, a5
	add	a3, sp, a3
	addi	a3, a3, 16
	vs1r.v	v7, (a3)                        # vscale x 8-byte Folded Spill
	addi	a0, a0, 128
	vle32.v	v24, (a0), v0.t
	csrr	a0, vlenb
	li	a3, 55
	mul	a0, a0, a3
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v24, (a0)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v3
	add	a1, a1, a4
	vle32.v	v24, (a1), v0.t
	csrr	a0, vlenb
	li	a3, 46
	mul	a0, a0, a3
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v24, (a0)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v1
	addi	a0, a1, 896
	vle32.v	v24, (a0), v0.t
	csrr	a0, vlenb
	slli	a0, a0, 5
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v24, (a0)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v6
	addi	a0, a1, 768
	vle32.v	v24, (a0), v0.t
	csrr	a0, vlenb
	li	a3, 24
	mul	a0, a0, a3
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v24, (a0)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v4
	addi	a0, a1, 640
	vle32.v	v24, (a0), v0.t
	csrr	a0, vlenb
	slli	a0, a0, 4
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v24, (a0)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v2
	addi	a0, a1, 512
	vle32.v	v24, (a0), v0.t
	csrr	a0, vlenb
	slli	a0, a0, 3
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v24, (a0)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v5
	addi	a0, a1, 384
	vle32.v	v24, (a0), v0.t
	addi	a0, sp, 16
	vs8r.v	v24, (a0)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v8
	addi	a0, a1, 256
	vle32.v	v24, (a0), v0.t
	vmv1r.v	v0, v7
	addi	a0, a1, 128
	vle32.v	v16, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 111
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 46
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 45
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	a2, a2, a4
	vse32.v	v8, (a2), v0.t
	csrr	a0, vlenb
	li	a1, 103
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	slli	a0, a0, 5
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 44
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 896
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 95
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 24
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 54
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 768
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 87
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	slli	a0, a0, 4
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 43
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 640
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 79
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	slli	a0, a0, 3
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 42
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 512
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 71
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	addi	a0, sp, 16
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 41
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 384
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	slli	a1, a0, 6
	sub	a0, a1, a0
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v24
	csrr	a0, vlenb
	li	a1, 119
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 256
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 55
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v16
	csrr	a0, vlenb
	li	a1, 40
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 128
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 120
	mul	a0, a0, a1
	add	sp, sp, a0
	addi	sp, sp, 16
	ret
.Lfunc_end0:
	.size	masked_add, .Lfunc_end0-masked_add
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
