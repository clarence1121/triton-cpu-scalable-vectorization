	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_f2p2_d2p2_v1p0_zicsr2p0_zmmul1p0_zbb1p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl32b1p0_zvl64b1p0"
	.file	"LLVMDialectModule"
	.text
	.globl	streaming                       # -- Begin function streaming
	.p2align	7
	.type	streaming,@function
streaming:                              # @streaming
# %bb.0:
	addi	sp, sp, -16
	csrr	a5, vlenb
	li	a6, 176
	mul	a5, a5, a6
	sub	sp, sp, a5
	li	a5, 32
	vsetvli	zero, a5, e32, m8, ta, ma
	vid.v	v8
	li	a6, 224
	vadd.vx	v16, v8, a6
	slliw	a4, a4, 8
	vor.vx	v16, v16, a4
	csrr	a6, vlenb
	li	a7, 48
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v16, (a6)                       # vscale x 64-byte Folded Spill
	li	a6, 192
	vadd.vx	v16, v8, a6
	vor.vx	v16, v16, a4
	csrr	a6, vlenb
	li	a7, 40
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v16, (a6)                       # vscale x 64-byte Folded Spill
	li	a6, 160
	vadd.vx	v16, v8, a6
	vor.vx	v16, v16, a4
	csrr	a6, vlenb
	slli	a6, a6, 5
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v16, (a6)                       # vscale x 64-byte Folded Spill
	li	a6, 128
	vadd.vx	v16, v8, a6
	vor.vx	v16, v16, a4
	csrr	a6, vlenb
	li	a7, 24
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v16, (a6)                       # vscale x 64-byte Folded Spill
	li	a6, 96
	vadd.vx	v16, v8, a6
	vor.vx	v24, v16, a4
	li	a6, 64
	vadd.vx	v16, v8, a6
	vor.vx	v16, v16, a4
	vor.vx	v0, v8, a4
	csrr	a6, vlenb
	slli	a7, a6, 6
	sub	a6, a7, a6
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v0, (a6)                        # vscale x 64-byte Folded Spill
	vadd.vx	v8, v8, a5
	vor.vx	v8, v8, a4
	sext.w	a2, a2
	csrr	a5, vlenb
	slli	a5, a5, 4
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v24, (a5)                       # vscale x 64-byte Folded Spill
	csrr	a5, vlenb
	slli	a5, a5, 3
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v16, (a5)                       # vscale x 64-byte Folded Spill
	addi	a5, sp, 16
	vs8r.v	v8, (a5)                        # vscale x 64-byte Folded Spill
	blez	a2, .LBB0_3
# %bb.1:                                # %.lr.ph.preheader
	vmslt.vx	v7, v16, a3
	csrr	a5, vlenb
	li	a6, 62
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs1r.v	v7, (a5)                        # vscale x 8-byte Folded Spill
	vmslt.vx	v16, v8, a3
	csrr	a5, vlenb
	li	a6, 61
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs1r.v	v16, (a5)                       # vscale x 8-byte Folded Spill
	vmslt.vx	v8, v24, a3
	csrr	a5, vlenb
	li	a6, 60
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs1r.v	v8, (a5)                        # vscale x 8-byte Folded Spill
	csrr	a5, vlenb
	li	a6, 24
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vl8r.v	v16, (a5)                       # vscale x 64-byte Folded Reload
	vmslt.vx	v8, v16, a3
	csrr	a5, vlenb
	li	a6, 59
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs1r.v	v8, (a5)                        # vscale x 8-byte Folded Spill
	csrr	a5, vlenb
	slli	a5, a5, 5
	add	a5, sp, a5
	addi	a5, a5, 16
	vl8r.v	v16, (a5)                       # vscale x 64-byte Folded Reload
	vmslt.vx	v8, v16, a3
	csrr	a5, vlenb
	li	a6, 58
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs1r.v	v8, (a5)                        # vscale x 8-byte Folded Spill
	csrr	a5, vlenb
	li	a6, 40
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vl8r.v	v16, (a5)                       # vscale x 64-byte Folded Reload
	vmslt.vx	v8, v16, a3
	csrr	a5, vlenb
	li	a6, 57
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs1r.v	v8, (a5)                        # vscale x 8-byte Folded Spill
	vmv.v.i	v8, 0
	vmv8r.v	v24, v8
	csrr	a5, vlenb
	slli	a5, a5, 7
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v8, (a5)                        # vscale x 64-byte Folded Spill
	csrr	a5, vlenb
	li	a6, 136
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v8, (a5)                        # vscale x 64-byte Folded Spill
	csrr	a5, vlenb
	li	a6, 144
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v8, (a5)                        # vscale x 64-byte Folded Spill
	csrr	a5, vlenb
	li	a6, 48
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vl8r.v	v16, (a5)                       # vscale x 64-byte Folded Reload
	vmslt.vx	v8, v16, a3
	csrr	a5, vlenb
	li	a6, 56
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs1r.v	v8, (a5)                        # vscale x 8-byte Folded Spill
	csrr	a5, vlenb
	li	a6, 152
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v24, (a5)                       # vscale x 64-byte Folded Spill
	csrr	a5, vlenb
	li	a6, 160
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v24, (a5)                       # vscale x 64-byte Folded Spill
	vmv8r.v	v16, v24
	csrr	a5, vlenb
	li	a6, 168
	mul	a5, a5, a6
	add	a5, sp, a5
	addi	a5, a5, 16
	vs8r.v	v24, (a5)                       # vscale x 64-byte Folded Spill
	mv	a5, a4
.LBB0_2:                                # %.lr.ph
                                        # =>This Inner Loop Header: Depth=1
	csrr	a6, vlenb
	li	a7, 112
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v16, (a6)                       # vscale x 64-byte Folded Spill
	csrr	a6, vlenb
	li	a7, 120
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v24, (a6)                       # vscale x 64-byte Folded Spill
	csrr	a6, vlenb
	li	a7, 56
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl1r.v	v0, (a6)                        # vscale x 8-byte Folded Reload
	vsetvli	zero, zero, e32, m8, ta, mu
	vmv.v.i	v8, 0
	vmv.v.i	v16, 0
	slli	a6, a5, 2
	add	a6, a0, a6
	addi	a7, a6, 896
	vmv.v.i	v24, 0
	vle32.v	v16, (a7), v0.t
	csrr	a7, vlenb
	li	t0, 104
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vs8r.v	v16, (a7)                       # vscale x 64-byte Folded Spill
	csrr	a7, vlenb
	li	t0, 57
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vl1r.v	v0, (a7)                        # vscale x 8-byte Folded Reload
	addi	a7, a6, 768
	vle32.v	v24, (a7), v0.t
	csrr	a7, vlenb
	li	t0, 96
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vs8r.v	v24, (a7)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	csrr	a7, vlenb
	li	t0, 58
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vl1r.v	v0, (a7)                        # vscale x 8-byte Folded Reload
	addi	a7, a6, 640
	vle32.v	v16, (a7), v0.t
	csrr	a7, vlenb
	li	t0, 88
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vs8r.v	v16, (a7)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	csrr	a7, vlenb
	li	t0, 59
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vl1r.v	v0, (a7)                        # vscale x 8-byte Folded Reload
	addi	a7, a6, 512
	vle32.v	v16, (a7), v0.t
	csrr	a7, vlenb
	li	t0, 80
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vs8r.v	v16, (a7)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	csrr	a7, vlenb
	li	t0, 60
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vl1r.v	v0, (a7)                        # vscale x 8-byte Folded Reload
	addi	a7, a6, 384
	vle32.v	v16, (a7), v0.t
	csrr	a7, vlenb
	li	t0, 72
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vs8r.v	v16, (a7)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	csrr	a7, vlenb
	li	t0, 61
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vl1r.v	v0, (a7)                        # vscale x 8-byte Folded Reload
	addi	a7, a6, 128
	vle32.v	v24, (a7), v0.t
	vmv.v.i	v16, 0
	csrr	a7, vlenb
	slli	t0, a7, 6
	sub	a7, t0, a7
	add	a7, sp, a7
	addi	a7, a7, 16
	vl8r.v	v0, (a7)                        # vscale x 64-byte Folded Reload
	vmslt.vx	v8, v0, a3
	csrr	a7, vlenb
	li	t0, 71
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vs1r.v	v8, (a7)                        # vscale x 8-byte Folded Spill
	csrr	a7, vlenb
	li	t0, 62
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vl1r.v	v0, (a7)                        # vscale x 8-byte Folded Reload
	addi	a7, a6, 256
	vle32.v	v16, (a7), v0.t
	vmv.v.i	v8, 0
	csrr	a7, vlenb
	li	t0, 71
	mul	a7, a7, t0
	add	a7, sp, a7
	addi	a7, a7, 16
	vl1r.v	v0, (a7)                        # vscale x 8-byte Folded Reload
	vle32.v	v8, (a6), v0.t
	csrr	a6, vlenb
	slli	a6, a6, 7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v0, (a6)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v0, v0, v8
	csrr	a6, vlenb
	slli	a6, a6, 7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v0, (a6)                        # vscale x 64-byte Folded Spill
	csrr	a6, vlenb
	li	a7, 144
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v8, (a6)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v16
	csrr	a6, vlenb
	li	a7, 144
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v8, (a6)                        # vscale x 64-byte Folded Spill
	csrr	a6, vlenb
	li	a7, 112
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v16, (a6)                       # vscale x 64-byte Folded Reload
	csrr	a6, vlenb
	li	a7, 136
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v8, (a6)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v24
	csrr	a6, vlenb
	li	a7, 136
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v8, (a6)                        # vscale x 64-byte Folded Spill
	csrr	a6, vlenb
	li	a7, 120
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v24, (a6)                       # vscale x 64-byte Folded Reload
	csrr	a6, vlenb
	li	a7, 152
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v8, (a6)                        # vscale x 64-byte Folded Reload
	csrr	a6, vlenb
	li	a7, 72
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v0, (a6)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a6, vlenb
	li	a7, 152
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v8, (a6)                        # vscale x 64-byte Folded Spill
	csrr	a6, vlenb
	li	a7, 160
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v8, (a6)                        # vscale x 64-byte Folded Reload
	csrr	a6, vlenb
	li	a7, 80
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v0, (a6)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a6, vlenb
	li	a7, 160
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v8, (a6)                        # vscale x 64-byte Folded Spill
	csrr	a6, vlenb
	li	a7, 88
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v8, (a6)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v16, v16, v8
	csrr	a6, vlenb
	li	a7, 168
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v8, (a6)                        # vscale x 64-byte Folded Reload
	csrr	a6, vlenb
	li	a7, 96
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v0, (a6)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a6, vlenb
	li	a7, 168
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vs8r.v	v8, (a6)                        # vscale x 64-byte Folded Spill
	csrr	a6, vlenb
	li	a7, 104
	mul	a6, a6, a7
	add	a6, sp, a6
	addi	a6, a6, 16
	vl8r.v	v8, (a6)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v24, v24, v8
	addi	a2, a2, -1
	addiw	a5, a5, 256
	bnez	a2, .LBB0_2
	j	.LBB0_4
.LBB0_3:
	vmv.v.i	v8, 0
	vmv8r.v	v24, v8
	csrr	a0, vlenb
	slli	a0, a0, 7
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	csrr	a0, vlenb
	li	a2, 136
	mul	a0, a0, a2
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	csrr	a0, vlenb
	li	a2, 144
	mul	a0, a0, a2
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	csrr	a0, vlenb
	li	a2, 152
	mul	a0, a0, a2
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	csrr	a0, vlenb
	li	a2, 160
	mul	a0, a0, a2
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	vmv8r.v	v16, v8
	csrr	a0, vlenb
	li	a2, 168
	mul	a0, a0, a2
	add	a0, sp, a0
	addi	a0, a0, 16
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
.LBB0_4:                                # %._crit_edge
	csrr	a0, vlenb
	slli	a2, a0, 6
	sub	a0, a2, a0
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vsetvli	zero, zero, e32, m8, ta, ma
	vmslt.vx	v0, v8, a3
	slli	a4, a4, 2
	add	a1, a1, a4
	csrr	a0, vlenb
	slli	a0, a0, 7
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vse32.v	v8, (a1), v0.t
	addi	a0, sp, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vmslt.vx	v0, v8, a3
	addi	a0, a1, 128
	csrr	a2, vlenb
	li	a4, 136
	mul	a2, a2, a4
	add	a2, sp, a2
	addi	a2, a2, 16
	vl8r.v	v8, (a2)                        # vscale x 64-byte Folded Reload
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	slli	a0, a0, 3
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vmslt.vx	v0, v8, a3
	addi	a0, a1, 256
	csrr	a2, vlenb
	li	a4, 144
	mul	a2, a2, a4
	add	a2, sp, a2
	addi	a2, a2, 16
	vl8r.v	v8, (a2)                        # vscale x 64-byte Folded Reload
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	slli	a0, a0, 4
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vmslt.vx	v0, v8, a3
	addi	a0, a1, 384
	csrr	a2, vlenb
	li	a4, 152
	mul	a2, a2, a4
	add	a2, sp, a2
	addi	a2, a2, 16
	vl8r.v	v8, (a2)                        # vscale x 64-byte Folded Reload
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a2, 24
	mul	a0, a0, a2
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vmslt.vx	v0, v8, a3
	csrr	a0, vlenb
	slli	a0, a0, 5
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vmslt.vx	v7, v8, a3
	addi	a0, a1, 512
	csrr	a2, vlenb
	li	a4, 160
	mul	a2, a2, a4
	add	a2, sp, a2
	addi	a2, a2, 16
	vl8r.v	v8, (a2)                        # vscale x 64-byte Folded Reload
	vse32.v	v8, (a0), v0.t
	vmv1r.v	v0, v7
	csrr	a0, vlenb
	li	a2, 40
	mul	a0, a0, a2
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vmslt.vx	v7, v8, a3
	addi	a0, a1, 640
	vse32.v	v16, (a0), v0.t
	vmv1r.v	v0, v7
	csrr	a0, vlenb
	li	a2, 48
	mul	a0, a0, a2
	add	a0, sp, a0
	addi	a0, a0, 16
	vl8r.v	v16, (a0)                       # vscale x 64-byte Folded Reload
	vmslt.vx	v8, v16, a3
	addi	a0, a1, 768
	csrr	a2, vlenb
	li	a3, 168
	mul	a2, a2, a3
	add	a2, sp, a2
	addi	a2, a2, 16
	vl8r.v	v16, (a2)                       # vscale x 64-byte Folded Reload
	vse32.v	v16, (a0), v0.t
	vmv1r.v	v0, v8
	addi	a0, a1, 896
	vse32.v	v24, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 176
	mul	a0, a0, a1
	add	sp, sp, a0
	addi	sp, sp, 16
	ret
.Lfunc_end0:
	.size	streaming, .Lfunc_end0-streaming
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
