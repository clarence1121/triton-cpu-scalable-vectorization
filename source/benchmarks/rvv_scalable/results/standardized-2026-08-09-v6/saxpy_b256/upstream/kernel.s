	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_f2p2_d2p2_v1p0_zicsr2p0_zmmul1p0_zbb1p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl32b1p0_zvl64b1p0"
	.file	"LLVMDialectModule"
	.text
	.globl	saxpy                           # -- Begin function saxpy
	.p2align	7
	.type	saxpy,@function
saxpy:                                  # @saxpy
# %bb.0:
	addi	sp, sp, -16
	csrr	a5, vlenb
	li	a6, 114
	mul	a5, a5, a6
	sub	sp, sp, a5
	li	a6, 32
	vsetvli	zero, a6, e32, m8, ta, mu
	vid.v	v8
	li	a5, 224
	vadd.vx	v16, v8, a5
	slliw	a5, a4, 8
	vor.vx	v16, v16, a5
	vmslt.vx	v3, v16, a3
	li	a4, 160
	vadd.vx	v16, v8, a4
	vor.vx	v16, v16, a5
	vmslt.vx	v4, v16, a3
	li	a4, 128
	vadd.vx	v16, v8, a4
	vor.vx	v16, v16, a5
	vmslt.vx	v5, v16, a3
	li	a4, 64
	vadd.vx	v16, v8, a4
	vor.vx	v16, v16, a5
	vmslt.vx	v6, v16, a3
	vadd.vx	v16, v8, a6
	vor.vx	v16, v16, a5
	vmslt.vx	v0, v16, a3
	csrr	a4, vlenb
	li	a6, 57
	mul	a4, a4, a6
	add	a4, sp, a4
	addi	a4, a4, 16
	vs1r.v	v0, (a4)                        # vscale x 8-byte Folded Spill
	vmv.v.i	v16, 0
	li	a4, 96
	vadd.vx	v24, v8, a4
	vmv.v.i	v8, 0
	vor.vx	v24, v24, a5
	slli	a4, a5, 2
	add	a0, a0, a4
	addi	a6, a0, 128
	vle32.v	v8, (a6), v0.t
	csrr	a6, vlenb
	li	a7, 106
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v8, (a6)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v2, v24, a3
	vmv1r.v	v0, v6
	addi	a6, a0, 256
	vle32.v	v8, (a6), v0.t
	csrr	a6, vlenb
	li	a7, 98
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v8, (a6)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	li	a6, 192
	vid.v	v24
	vadd.vx	v24, v24, a6
	vmv1r.v	v0, v2
	addi	a6, a0, 384
	vle32.v	v8, (a6), v0.t
	csrr	a6, vlenb
	li	a7, 90
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v8, (a6)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vor.vx	v24, v24, a5
	vmv1r.v	v0, v5
	addi	a6, a0, 512
	vle32.v	v8, (a6), v0.t
	csrr	a6, vlenb
	li	a7, 82
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v8, (a6)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v1, v24, a3
	vmv1r.v	v0, v4
	addi	a6, a0, 640
	vle32.v	v8, (a6), v0.t
	csrr	a6, vlenb
	li	a7, 74
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v8, (a6)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vid.v	v8
	vor.vx	v8, v8, a5
	vmv1r.v	v0, v1
	addi	a5, a0, 768
	vle32.v	v24, (a5), v0.t
	csrr	a5, vlenb
	li	a6, 66
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v24, (a5)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmslt.vx	v7, v8, a3
	csrr	a3, vlenb
	li	a5, 48
	mul	a3, a3, a5
	add	a3, sp, a3
	addi	a3, a3, 16
	vs1r.v	v7, (a3)                        # vscale x 8-byte Folded Spill
	vmv1r.v	v0, v3
	addi	a3, a0, 896
	vle32.v	v24, (a3), v0.t
	csrr	a3, vlenb
	li	a5, 58
	mul	a3, a3, a5
	add	a3, sp, a3
	addi	a3, a3, 16
	vs8r.v	v24, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv1r.v	v0, v7
	vle32.v	v24, (a0), v0.t
	vmv.v.i	v8, 0
	add	a1, a1, a4
	vle32.v	v8, (a1), v0.t
	addi	a0, sp, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v3
	addi	a0, a1, 896
	vle32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a3, 49
	mul	a0, a0, a3
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v1
	addi	a0, a1, 768
	vle32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a3, 40
	mul	a0, a0, a3
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v4
	addi	a0, a1, 640
	vle32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	slli	a0, a0, 5
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v5
	addi	a0, a1, 512
	vle32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a3, 24
	mul	a0, a0, a3
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v2
	addi	a0, a1, 384
	vle32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	slli	a0, a0, 4
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v6
	addi	a0, a1, 256
	vle32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	slli	a0, a0, 3
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	csrr	a0, vlenb
	li	a3, 57
	mul	a0, a0, a3
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v7, (a0)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v7
	addi	a0, a1, 128
	vfmul.vf	v8, v24, fa0
	vle32.v	v16, (a0), v0.t
	addi	a0, sp, 16
	vl8r.v	v24, (a0)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v24
	csrr	a0, vlenb
	li	a1, 48
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	a2, a2, a4
	vse32.v	v8, (a2), v0.t
	csrr	a0, vlenb
	li	a1, 58
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfmul.vf	v8, v8, fa0
	csrr	a0, vlenb
	li	a1, 49
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v24, (a0)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v24
	vmv1r.v	v0, v3
	addi	a0, a2, 896
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 66
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfmul.vf	v8, v8, fa0
	csrr	a0, vlenb
	li	a1, 40
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v24, (a0)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v24
	vmv1r.v	v0, v1
	addi	a0, a2, 768
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 74
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfmul.vf	v8, v8, fa0
	csrr	a0, vlenb
	slli	a0, a0, 5
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v24, (a0)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v24
	vmv1r.v	v0, v4
	addi	a0, a2, 640
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 82
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfmul.vf	v8, v8, fa0
	csrr	a0, vlenb
	li	a1, 24
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v24, (a0)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v24
	vmv1r.v	v0, v5
	addi	a0, a2, 512
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 90
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfmul.vf	v8, v8, fa0
	csrr	a0, vlenb
	slli	a0, a0, 4
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v24, (a0)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v24
	vmv1r.v	v0, v2
	addi	a0, a2, 384
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 98
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfmul.vf	v8, v8, fa0
	csrr	a0, vlenb
	slli	a0, a0, 3
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v24, (a0)                       # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v24
	vmv1r.v	v0, v6
	addi	a0, a2, 256
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 106
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfmul.vf	v8, v8, fa0
	vfadd.vv	v8, v8, v16
	vmv1r.v	v0, v7
	addi	a0, a2, 128
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 114
	mul	a0, a0, a1
	add	sp, sp, a0
	addi	sp, sp, 16
	ret
.Lfunc_end0:
	.size	saxpy, .Lfunc_end0-saxpy
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
