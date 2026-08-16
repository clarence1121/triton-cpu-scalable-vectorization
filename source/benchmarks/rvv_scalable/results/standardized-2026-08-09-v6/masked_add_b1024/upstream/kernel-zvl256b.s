	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_f2p2_d2p2_v1p0_zicsr2p0_zmmul1p0_zbb1p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl256b1p0_zvl32b1p0_zvl64b1p0"
	.file	"LLVMDialectModule"
	.text
	.globl	masked_add                      # -- Begin function masked_add
	.p2align	7
	.type	masked_add,@function
masked_add:                             # @masked_add
# %bb.0:
	addi	sp, sp, -48
	sd	s0, 40(sp)                      # 8-byte Folded Spill
	csrr	a5, vlenb
	slli	a5, a5, 8
	sub	sp, sp, a5
	li	t4, 64
	vsetvli	zero, t4, e32, m8, ta, mu
	vid.v	v24
	li	a5, 128
	vadd.vx	v16, v24, a5
	slliw	t5, a4, 10
	vor.vx	v16, v16, t5
	vmslt.vx	v8, v16, a3
	sd	a1, 8(sp)                       # 8-byte Folded Spill
	csrr	a1, vlenb
	li	a4, 250
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v8, (a1)                        # vscale x 8-byte Folded Spill
	li	a4, 192
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, t5
	vmslt.vx	v8, v16, a3
	csrr	a1, vlenb
	li	a4, 249
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v8, (a1)                        # vscale x 8-byte Folded Spill
	li	a4, 320
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, t5
	vmslt.vx	v8, v16, a3
	csrr	a1, vlenb
	li	a4, 248
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v8, (a1)                        # vscale x 8-byte Folded Spill
	li	a4, 384
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, t5
	vmslt.vx	v8, v16, a3
	csrr	a1, vlenb
	li	a4, 247
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v8, (a1)                        # vscale x 8-byte Folded Spill
	li	a4, 512
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, t5
	vmslt.vx	v1, v16, a3
	li	a4, 576
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, t5
	vmslt.vx	v4, v16, a3
	csrr	a1, vlenb
	li	a4, 252
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v4, (a1)                        # vscale x 8-byte Folded Spill
	li	a4, 704
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, t5
	vmslt.vx	v2, v16, a3
	csrr	a1, vlenb
	li	a4, 254
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v2, (a1)                        # vscale x 8-byte Folded Spill
	li	a4, 768
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, t5
	vmslt.vx	v3, v16, a3
	csrr	a1, vlenb
	slli	a4, a1, 8
	sub	a1, a4, a1
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v3, (a1)                        # vscale x 8-byte Folded Spill
	li	a4, 896
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, t5
	vmslt.vx	v6, v16, a3
	csrr	a1, vlenb
	li	a4, 245
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v6, (a1)                        # vscale x 8-byte Folded Spill
	li	a4, 960
	vadd.vx	v16, v24, a4
	vor.vx	v16, v16, t5
	vmslt.vx	v5, v16, a3
	csrr	a1, vlenb
	li	a4, 246
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v5, (a1)                        # vscale x 8-byte Folded Spill
	vor.vx	v16, v24, t5
	vmslt.vx	v0, v16, a3
	csrr	a1, vlenb
	li	a4, 251
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v0, (a1)                        # vscale x 8-byte Folded Spill
	vmv.v.i	v8, 0
	li	a4, 832
	vadd.vx	v16, v24, a4
	slli	a4, t5, 2
	add	t6, a0, a4
	vle32.v	v8, (t6), v0.t
	csrr	a0, vlenb
	li	a1, 235
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv.v.i	v8, 0
	vor.vx	v16, v16, t5
	vmv1r.v	v0, v5
	li	a0, 15
	slli	a0, a0, 8
	add	a5, t6, a0
	vle32.v	v8, (a5), v0.t
	csrr	a1, vlenb
	li	a5, 227
	mul	a1, a1, a5
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v8, (a1)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v5, v16, a3
	csrr	a1, vlenb
	li	a5, 244
	mul	a1, a1, a5
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v5, (a1)                        # vscale x 8-byte Folded Spill
	vmv1r.v	v0, v6
	li	a5, 7
	slli	a5, a5, 9
	add	a6, t6, a5
	vle32.v	v24, (a6), v0.t
	csrr	a1, vlenb
	li	a6, 219
	mul	a1, a1, a6
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v24, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	li	a6, 640
	vid.v	v16
	vadd.vx	v16, v16, a6
	vmv1r.v	v0, v5
	li	a6, 13
	slli	a6, a6, 8
	add	a7, t6, a6
	vle32.v	v24, (a7), v0.t
	csrr	a1, vlenb
	li	a7, 211
	mul	a1, a1, a7
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v24, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vor.vx	v16, v16, t5
	vmv1r.v	v0, v3
	li	a7, 3
	slli	a7, a7, 10
	add	t0, t6, a7
	vle32.v	v8, (t0), v0.t
	csrr	a1, vlenb
	li	t0, 203
	mul	a1, a1, t0
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v8, (a1)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v6, v16, a3
	csrr	a1, vlenb
	li	t0, 253
	mul	a1, a1, t0
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v6, (a1)                        # vscale x 8-byte Folded Spill
	vmv1r.v	v0, v2
	li	t0, 11
	slli	t0, t0, 8
	add	t1, t6, t0
	vle32.v	v24, (t1), v0.t
	csrr	a1, vlenb
	li	t1, 195
	mul	a1, a1, t1
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v24, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	li	t1, 448
	vid.v	v16
	vadd.vx	v16, v16, t1
	vmv1r.v	v0, v6
	li	t1, 5
	slli	t1, t1, 9
	add	t2, t6, t1
	vle32.v	v24, (t2), v0.t
	csrr	a1, vlenb
	li	t2, 187
	mul	a1, a1, t2
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v24, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vor.vx	v16, v16, t5
	vmv1r.v	v0, v4
	li	t2, 9
	slli	t2, t2, 8
	add	t3, t6, t2
	vle32.v	v8, (t3), v0.t
	csrr	a1, vlenb
	li	t3, 179
	mul	a1, a1, t3
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v8, (a1)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v6, v16, a3
	csrr	a1, vlenb
	li	t3, 243
	mul	a1, a1, t3
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v6, (a1)                        # vscale x 8-byte Folded Spill
	csrr	a1, vlenb
	li	t3, 82
	mul	a1, a1, t3
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v1, (a1)                        # vscale x 8-byte Folded Spill
	vmv1r.v	v0, v1
	li	t3, 1
	slli	t3, t3, 11
	add	s0, t6, t3
	vle32.v	v24, (s0), v0.t
	csrr	a1, vlenb
	li	s0, 171
	mul	a1, a1, s0
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v24, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	li	s0, 256
	vid.v	v16
	vadd.vx	v16, v16, s0
	vmv1r.v	v0, v6
	addi	s0, t6, 1792
	vle32.v	v24, (s0), v0.t
	csrr	a1, vlenb
	li	s0, 163
	mul	a1, a1, s0
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v24, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vor.vx	v16, v16, t5
	csrr	a1, vlenb
	li	s0, 247
	mul	a1, a1, s0
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v5, (a1)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v5
	addi	s0, t6, 1536
	vle32.v	v8, (s0), v0.t
	csrr	a1, vlenb
	li	s0, 155
	mul	a1, a1, s0
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v8, (a1)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v2, v16, a3
	csrr	a1, vlenb
	li	s0, 248
	mul	a1, a1, s0
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v6, (a1)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v6
	addi	s0, t6, 1280
	vle32.v	v8, (s0), v0.t
	csrr	s0, vlenb
	li	a1, 147
	mul	s0, s0, a1
	ld	a1, 8(sp)                       # 8-byte Folded Reload
	add	s0, sp, s0
	addi	s0, s0, 32
	vs8r.v	v8, (s0)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vid.v	v8
	vadd.vx	v8, v8, t4
	vmv1r.v	v0, v2
	csrr	t4, vlenb
	li	s0, 49
	mul	t4, t4, s0
	add	t4, sp, t4
	addi	t4, t4, 32
	vs1r.v	v2, (t4)                        # vscale x 8-byte Folded Spill
	addi	t4, t6, 1024
	vle32.v	v16, (t4), v0.t
	csrr	t4, vlenb
	li	s0, 139
	mul	t4, t4, s0
	add	t4, sp, t4
	addi	t4, t4, 32
	vs8r.v	v16, (t4)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vor.vx	v8, v8, t5
	csrr	t4, vlenb
	li	t5, 249
	mul	t4, t4, t5
	add	t4, sp, t4
	addi	t4, t4, 32
	vl1r.v	v4, (t4)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v4
	addi	t4, t6, 768
	vle32.v	v16, (t4), v0.t
	csrr	t4, vlenb
	li	t5, 131
	mul	t4, t4, t5
	add	t4, sp, t4
	addi	t4, t4, 32
	vs8r.v	v16, (t4)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vmslt.vx	v3, v8, a3
	csrr	a3, vlenb
	li	t4, 250
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v7, (a3)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v7
	addi	a3, t6, 512
	vle32.v	v16, (a3), v0.t
	csrr	a3, vlenb
	li	t4, 123
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v16, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vmv.v.i	v8, 0
	vmv1r.v	v0, v3
	csrr	a3, vlenb
	li	t4, 40
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs1r.v	v3, (a3)                        # vscale x 8-byte Folded Spill
	addi	a3, t6, 256
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	t4, 115
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	t4, 251
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a1, a1, a4
	vle32.v	v8, (a1), v0.t
	csrr	a3, vlenb
	li	t4, 107
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	t4, 246
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, a0
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	t4, 99
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	t4, 245
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, a5
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	t4, 91
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	t4, 244
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, a6
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	t4, 83
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	slli	t4, a3, 8
	sub	a3, t4, a3
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, a7
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	t4, 74
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	t4, 254
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, t0
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	t4, 66
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	t4, 253
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, t1
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	t4, 58
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	t4, 252
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, t2
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	t4, 50
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v1
	add	a3, a1, t3
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	t4, 41
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	t4, 243
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	addi	a3, a1, 1792
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	slli	a3, a3, 5
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v5
	addi	a3, a1, 1536
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	t4, 24
	mul	a3, a3, t4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v6
	addi	a3, a1, 1280
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	slli	a3, a3, 4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v2
	addi	a3, a1, 1024
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	slli	a3, a3, 3
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v4
	addi	a3, a1, 768
	vle32.v	v8, (a3), v0.t
	addi	a3, sp, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv1r.v	v0, v7
	addi	a3, a1, 512
	vle32.v	v24, (a3), v0.t
	vmv1r.v	v0, v3
	addi	a1, a1, 256
	vle32.v	v16, (a1), v0.t
	csrr	a1, vlenb
	li	a3, 235
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl8r.v	v8, (a1)                        # vscale x 64-byte Folded Reload
	csrr	a1, vlenb
	li	a3, 107
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl8r.v	v0, (a1)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a1, vlenb
	li	a3, 251
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	add	a2, a2, a4
	vse32.v	v8, (a2), v0.t
	csrr	a1, vlenb
	li	a3, 227
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl8r.v	v8, (a1)                        # vscale x 64-byte Folded Reload
	csrr	a1, vlenb
	li	a3, 99
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl8r.v	v0, (a1)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a1, vlenb
	li	a3, 246
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	add	a0, a2, a0
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 219
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 91
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 245
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	a5, a2, a5
	vse32.v	v8, (a5), v0.t
	csrr	a0, vlenb
	li	a1, 211
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 83
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 244
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	a6, a2, a6
	vse32.v	v8, (a6), v0.t
	csrr	a0, vlenb
	li	a1, 203
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 74
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	slli	a1, a0, 8
	sub	a0, a1, a0
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	a7, a2, a7
	vse32.v	v8, (a7), v0.t
	csrr	a0, vlenb
	li	a1, 195
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 66
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 254
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	t0, a2, t0
	vse32.v	v8, (t0), v0.t
	csrr	a0, vlenb
	li	a1, 187
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 58
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 253
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	t1, a2, t1
	vse32.v	v8, (t1), v0.t
	csrr	a0, vlenb
	li	a1, 179
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 50
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 252
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	t2, a2, t2
	vse32.v	v8, (t2), v0.t
	csrr	a0, vlenb
	li	a1, 171
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 41
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 82
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	t3, a2, t3
	vse32.v	v8, (t3), v0.t
	csrr	a0, vlenb
	li	a1, 163
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	slli	a0, a0, 5
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 243
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 1792
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 155
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 24
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 247
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 1536
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 147
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	slli	a0, a0, 4
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 248
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 1280
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 139
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	slli	a0, a0, 3
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 49
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 1024
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 131
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	addi	a0, sp, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 249
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 768
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 123
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v24
	csrr	a0, vlenb
	li	a1, 250
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 512
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 115
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v16
	csrr	a0, vlenb
	li	a1, 40
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 256
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	slli	a0, a0, 8
	add	sp, sp, a0
	ld	s0, 40(sp)                      # 8-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	masked_add, .Lfunc_end0-masked_add
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
