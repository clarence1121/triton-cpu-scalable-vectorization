	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_f2p2_d2p2_v1p0_zicsr2p0_zmmul1p0_zbb1p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl256b1p0_zvl32b1p0_zvl512b1p0_zvl64b1p0"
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
	li	a7, 128
	vsetvli	zero, a7, e32, m8, ta, mu
	vid.v	v24
	li	a5, 256
	vadd.vx	v16, v24, a5
	slliw	t0, a4, 10
	vor.vx	v16, v16, t0
	vmslt.vx	v8, v16, a3
	csrr	a4, vlenb
	li	a5, 119
	mul	a4, a4, a5
	add	a4, sp, a4
	addi	a4, a4, 16
	vs1r.v	v8, (a4)                        # vscale x 8-byte Folded Spill
	li	a4, 384
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, t0
	vmslt.vx	v7, v16, a3
	li	a4, 640
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, t0
	vmslt.vx	v5, v16, a3
	li	a4, 768
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, t0
	vmslt.vx	v3, v16, a3
	vor.vx	v16, v24, t0
	vmslt.vx	v6, v16, a3
	li	a4, 896
	vadd.vx	v8, v24, a4
	vmv.v.i	v24, 0
	vor.vx	v16, v8, t0
	vmv.v.i	v8, 0
	vmslt.vx	v2, v16, a3
	vmv1r.v	v0, v6
	csrr	a4, vlenb
	li	a5, 54
	mul	a4, a4, a5
	add	a4, sp, a4
	addi	a4, a4, 16
	vs1r.v	v6, (a4)                        # vscale x 8-byte Folded Spill
	slli	a4, t0, 2
	add	t1, a0, a4
	vle32.v	v8, (t1), v0.t
	csrr	a0, vlenb
	li	a5, 111
	mul	a0, a0, a5
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	li	a0, 512
	vid.v	v16
	vadd.vx	v16, v16, a0
	vmv1r.v	v0, v2
	csrr	a0, vlenb
	li	a5, 45
	mul	a0, a0, a5
	add	a0, sp, a0
	addi	a0, a0, 16
	vs1r.v	v2, (a0)                        # vscale x 8-byte Folded Spill
	li	a0, 7
	slli	a0, a0, 9
	add	a5, t1, a0
	vle32.v	v8, (a5), v0.t
	csrr	a5, vlenb
	li	a6, 103
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v8, (a5)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vor.vx	v16, v16, t0
	vmv1r.v	v0, v3
	csrr	a5, vlenb
	li	a6, 44
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs1r.v	v3, (a5)                        # vscale x 8-byte Folded Spill
	li	a5, 3
	slli	a5, a5, 10
	add	a6, t1, a5
	vle32.v	v8, (a6), v0.t
	csrr	a6, vlenb
	li	t2, 95
	mul	a6, a6, t2
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v8, (a6)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v1, v16, a3
	vmv1r.v	v4, v5
	csrr	a6, vlenb
	li	t2, 43
	mul	a6, a6, t2
	add	a6, sp, a6
	addi	a6, a6, 16
	vs1r.v	v5, (a6)                        # vscale x 8-byte Folded Spill
	vmv1r.v	v0, v5
	li	a6, 5
	slli	a6, a6, 9
	add	t2, t1, a6
	vle32.v	v8, (t2), v0.t
	csrr	t2, vlenb
	li	t3, 87
	mul	t2, t2, t3
	add	t2, sp, t2
	addi	t2, t2, 16
	vs8r.v	v8, (t2)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vid.v	v8
	vadd.vx	v8, v8, a7
	vmv1r.v	v0, v1
	csrr	a7, vlenb
	li	t2, 42
	mul	a7, a7, t2
	add	a7, sp, a7
	addi	a7, a7, 16
	vs1r.v	v1, (a7)                        # vscale x 8-byte Folded Spill
	li	a7, 1
	slli	a7, a7, 11
	add	t2, t1, a7
	vle32.v	v16, (t2), v0.t
	csrr	t2, vlenb
	li	t3, 79
	mul	t2, t2, t3
	add	t2, sp, t2
	addi	t2, t2, 16
	vs8r.v	v16, (t2)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vor.vx	v8, v8, t0
	vmv1r.v	v5, v7
	csrr	t0, vlenb
	li	t2, 41
	mul	t0, t0, t2
	add	t0, sp, t0
	addi	t0, t0, 16
	vs1r.v	v7, (t0)                        # vscale x 8-byte Folded Spill
	vmv1r.v	v0, v7
	addi	t0, t1, 1536
	vle32.v	v16, (t0), v0.t
	csrr	t0, vlenb
	li	t2, 71
	mul	t0, t0, t2
	add	t0, sp, t0
	addi	t0, t0, 16
	vs8r.v	v16, (t0)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vmslt.vx	v7, v8, a3
	csrr	a3, vlenb
	li	t0, 119
	mul	a3, a3, t0
	add	a3, sp, a3
	addi	a3, a3, 16
	vl1r.v	v8, (a3)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v8
	addi	a3, t1, 1024
	vle32.v	v16, (a3), v0.t
	csrr	a3, vlenb
	slli	t0, a3, 6
	sub	a3, t0, a3
	add	a3, sp, a3
	addi	a3, a3, 16
	vs8r.v	v16, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vmv1r.v	v0, v7
	csrr	a3, vlenb
	li	t0, 40
	mul	a3, a3, t0
	add	a3, sp, a3
	addi	a3, a3, 16
	vs1r.v	v7, (a3)                        # vscale x 8-byte Folded Spill
	addi	a3, t1, 512
	vle32.v	v24, (a3), v0.t
	csrr	a3, vlenb
	li	t0, 55
	mul	a3, a3, t0
	add	a3, sp, a3
	addi	a3, a3, 16
	vs8r.v	v24, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v6
	add	a1, a1, a4
	vle32.v	v24, (a1), v0.t
	csrr	a3, vlenb
	li	t0, 46
	mul	a3, a3, t0
	add	a3, sp, a3
	addi	a3, a3, 16
	vs8r.v	v24, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v2
	add	a3, a1, a0
	vle32.v	v24, (a3), v0.t
	csrr	a3, vlenb
	slli	a3, a3, 5
	add	a3, sp, a3
	addi	a3, a3, 16
	vs8r.v	v24, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v3
	add	a3, a1, a5
	vle32.v	v24, (a3), v0.t
	csrr	a3, vlenb
	li	t0, 24
	mul	a3, a3, t0
	add	a3, sp, a3
	addi	a3, a3, 16
	vs8r.v	v24, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v4
	add	a3, a1, a6
	vle32.v	v24, (a3), v0.t
	csrr	a3, vlenb
	slli	a3, a3, 4
	add	a3, sp, a3
	addi	a3, a3, 16
	vs8r.v	v24, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v1
	add	a3, a1, a7
	vle32.v	v24, (a3), v0.t
	csrr	a3, vlenb
	slli	a3, a3, 3
	add	a3, sp, a3
	addi	a3, a3, 16
	vs8r.v	v24, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v5
	addi	a3, a1, 1536
	vle32.v	v24, (a3), v0.t
	addi	a3, sp, 16
	vs8r.v	v24, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v8
	addi	a3, a1, 1024
	vle32.v	v24, (a3), v0.t
	vmv1r.v	v0, v7
	addi	a1, a1, 512
	vle32.v	v16, (a1), v0.t
	csrr	a1, vlenb
	li	a3, 111
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 16
	vl8r.v	v8, (a1)                        # vscale x 64-byte Folded Reload
	csrr	a1, vlenb
	li	a3, 46
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 16
	vl8r.v	v0, (a1)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a1, vlenb
	li	a3, 54
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 16
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	add	a2, a2, a4
	vse32.v	v8, (a2), v0.t
	csrr	a1, vlenb
	li	a3, 103
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 16
	vl8r.v	v8, (a1)                        # vscale x 64-byte Folded Reload
	csrr	a1, vlenb
	slli	a1, a1, 5
	add	a1, sp, a1
	addi	a1, a1, 16
	vl8r.v	v0, (a1)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a1, vlenb
	li	a3, 45
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 16
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	add	a0, a2, a0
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
	li	a1, 44
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	a5, a2, a5
	vse32.v	v8, (a5), v0.t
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
	add	a6, a2, a6
	vse32.v	v8, (a6), v0.t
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
	add	a7, a2, a7
	vse32.v	v8, (a7), v0.t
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
	addi	a0, a2, 1536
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
	addi	a0, a2, 1024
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
	addi	a0, a2, 512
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
