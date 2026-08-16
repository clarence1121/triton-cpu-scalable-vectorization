	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_f2p2_d2p2_v1p0_zicsr2p0_zmmul1p0_zbb1p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl32b1p0_zvl64b1p0"
	.file	"LLVMDialectModule"
	.text
	.globl	masked_add                      # -- Begin function masked_add
	.p2align	7
	.type	masked_add,@function
masked_add:                             # @masked_add
# %bb.0:
	addi	sp, sp, -112
	sd	s0, 104(sp)                     # 8-byte Folded Spill
	sd	s1, 96(sp)                      # 8-byte Folded Spill
	sd	s2, 88(sp)                      # 8-byte Folded Spill
	sd	s3, 80(sp)                      # 8-byte Folded Spill
	sd	s4, 72(sp)                      # 8-byte Folded Spill
	sd	s5, 64(sp)                      # 8-byte Folded Spill
	sd	s6, 56(sp)                      # 8-byte Folded Spill
	sd	s7, 48(sp)                      # 8-byte Folded Spill
	sd	s8, 40(sp)                      # 8-byte Folded Spill
	csrr	a5, vlenb
	li	a6, 528
	mul	a5, a5, a6
	sub	sp, sp, a5
	li	s1, 32
	vsetvli	zero, s1, e32, m8, ta, mu
	vid.v	v0
	li	a5, 64
	vadd.vx	v16, v0, a5
	slliw	s6, a4, 10
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	sd	a1, 8(sp)                       # 8-byte Folded Spill
	csrr	a1, vlenb
	li	a4, 514
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 96
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 505
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 160
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 504
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 192
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 503
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 256
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	slli	a4, a1, 9
	add	a1, a4, a1
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 288
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 515
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 352
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 502
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 384
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 516
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 448
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 501
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 480
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 500
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 544
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	slli	a1, a1, 9
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 576
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 517
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 640
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 518
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 672
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 519
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 736
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 520
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 768
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 521
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 800
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 522
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 864
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 523
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 896
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 524
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 960
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 525
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	li	a4, 992
	vadd.vx	v16, v0, a4
	vor.vx	v16, v16, s6
	vmslt.vx	v24, v16, a3
	csrr	a1, vlenb
	li	a4, 527
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v24, (a1)                       # vscale x 8-byte Folded Spill
	vor.vx	v24, v0, s6
	vmv.v.i	v16, 0
	vmslt.vx	v8, v24, a3
	csrr	a1, vlenb
	li	a4, 526
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v8, (a1)                        # vscale x 8-byte Folded Spill
	vmv.v.i	v8, 0
	li	a4, 928
	vadd.vx	v24, v0, a4
	csrr	a1, vlenb
	li	a4, 526
	mul	a1, a1, a4
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	slli	a4, s6, 2
	add	s7, a0, a4
	vle32.v	v8, (s7), v0.t
	csrr	a0, vlenb
	li	a1, 488
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vs8r.v	v8, (a0)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vor.vx	v24, v24, s6
	csrr	a0, vlenb
	li	a1, 527
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	li	a0, 31
	slli	a0, a0, 7
	add	a5, s7, a0
	vle32.v	v8, (a5), v0.t
	csrr	a1, vlenb
	li	a5, 480
	mul	a1, a1, a5
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v8, (a1)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v3, v24, a3
	csrr	a1, vlenb
	slli	a5, a1, 9
	sub	a1, a5, a1
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v3, (a1)                        # vscale x 8-byte Folded Spill
	csrr	a1, vlenb
	li	a5, 525
	mul	a1, a1, a5
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	li	a5, 15
	slli	a5, a5, 8
	add	a6, s7, a5
	vle32.v	v16, (a6), v0.t
	csrr	a1, vlenb
	li	a6, 472
	mul	a1, a1, a6
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	li	a6, 832
	vid.v	v24
	vadd.vx	v24, v24, a6
	vmv1r.v	v0, v3
	li	a6, 29
	slli	a6, a6, 7
	add	a7, s7, a6
	vle32.v	v16, (a7), v0.t
	csrr	a1, vlenb
	li	a7, 464
	mul	a1, a1, a7
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vor.vx	v24, v24, s6
	csrr	a1, vlenb
	li	a7, 524
	mul	a1, a1, a7
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	li	a7, 7
	slli	a7, a7, 9
	add	t0, s7, a7
	vle32.v	v8, (t0), v0.t
	csrr	a1, vlenb
	li	t0, 456
	mul	a1, a1, t0
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v8, (a1)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v7, v24, a3
	csrr	a1, vlenb
	li	t0, 510
	mul	a1, a1, t0
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v7, (a1)                        # vscale x 8-byte Folded Spill
	csrr	a1, vlenb
	li	t0, 523
	mul	a1, a1, t0
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	li	t0, 27
	slli	t0, t0, 7
	add	t1, s7, t0
	vle32.v	v16, (t1), v0.t
	csrr	a1, vlenb
	li	t1, 448
	mul	a1, a1, t1
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	li	t1, 704
	vid.v	v24
	vadd.vx	v24, v24, t1
	vmv1r.v	v0, v7
	li	t1, 13
	slli	t1, t1, 8
	add	t2, s7, t1
	vle32.v	v16, (t2), v0.t
	csrr	a1, vlenb
	li	t2, 440
	mul	a1, a1, t2
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vor.vx	v24, v24, s6
	csrr	a1, vlenb
	li	t2, 522
	mul	a1, a1, t2
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	li	t2, 25
	slli	t2, t2, 7
	add	t3, s7, t2
	vle32.v	v8, (t3), v0.t
	csrr	a1, vlenb
	li	t3, 432
	mul	a1, a1, t3
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v8, (a1)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v7, v24, a3
	csrr	a1, vlenb
	li	t3, 509
	mul	a1, a1, t3
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v7, (a1)                        # vscale x 8-byte Folded Spill
	csrr	a1, vlenb
	li	t3, 521
	mul	a1, a1, t3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	li	t3, 3
	slli	t3, t3, 10
	add	t4, s7, t3
	vle32.v	v16, (t4), v0.t
	csrr	a1, vlenb
	li	t4, 424
	mul	a1, a1, t4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	li	t4, 608
	csrr	a1, vlenb
	li	t5, 520
	mul	a1, a1, t5
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	li	t5, 23
	vid.v	v24
	vadd.vx	v24, v24, t4
	slli	t4, t5, 7
	add	t5, s7, t4
	vle32.v	v16, (t5), v0.t
	csrr	a1, vlenb
	li	t5, 416
	mul	a1, a1, t5
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vmv1r.v	v0, v7
	li	t5, 11
	vor.vx	v24, v24, s6
	slli	t5, t5, 8
	add	t6, s7, t5
	vle32.v	v16, (t6), v0.t
	csrr	a1, vlenb
	li	t6, 408
	mul	a1, a1, t6
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	csrr	a1, vlenb
	li	t6, 519
	mul	a1, a1, t6
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	vmslt.vx	v7, v24, a3
	csrr	a1, vlenb
	li	t6, 508
	mul	a1, a1, t6
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v7, (a1)                        # vscale x 8-byte Folded Spill
	li	t6, 21
	slli	t6, t6, 7
	add	s0, s7, t6
	vle32.v	v16, (s0), v0.t
	csrr	a1, vlenb
	li	s0, 400
	mul	a1, a1, s0
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	csrr	a1, vlenb
	li	s0, 518
	mul	a1, a1, s0
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	li	s0, 5
	li	s2, 512
	slli	s0, s0, 9
	add	s3, s7, s0
	vid.v	v24
	vadd.vx	v24, v24, s2
	vle32.v	v16, (s3), v0.t
	csrr	a1, vlenb
	li	s2, 392
	mul	a1, a1, s2
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vmv1r.v	v0, v7
	li	s2, 19
	slli	s2, s2, 7
	add	s3, s7, s2
	vor.vx	v24, v24, s6
	vle32.v	v16, (s3), v0.t
	csrr	a1, vlenb
	li	s3, 384
	mul	a1, a1, s3
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	csrr	a1, vlenb
	li	s3, 517
	mul	a1, a1, s3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	li	s3, 9
	slli	s3, s3, 8
	vmslt.vx	v7, v24, a3
	csrr	a1, vlenb
	li	s4, 507
	mul	a1, a1, s4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v7, (a1)                        # vscale x 8-byte Folded Spill
	add	s4, s7, s3
	vle32.v	v16, (s4), v0.t
	csrr	a1, vlenb
	li	s4, 376
	mul	a1, a1, s4
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv.v.i	v16, 0
	csrr	a1, vlenb
	slli	a1, a1, 9
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v8, (a1)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v8
	li	s4, 17
	slli	s4, s4, 7
	add	s5, s7, s4
	vle32.v	v16, (s5), v0.t
	csrr	a1, vlenb
	li	s5, 368
	mul	a1, a1, s5
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vmv.v.i	v8, 0
	li	s5, 416
	vid.v	v24
	vadd.vx	v24, v24, s5
	vmv1r.v	v0, v7
	li	s5, 1
	slli	s5, s5, 11
	add	s8, s7, s5
	vle32.v	v16, (s8), v0.t
	csrr	a1, vlenb
	li	s8, 360
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vor.vx	v24, v24, s6
	csrr	a1, vlenb
	li	s8, 500
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v1, (a1)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v1
	addi	s8, s7, 1920
	vle32.v	v8, (s8), v0.t
	csrr	a1, vlenb
	li	s8, 352
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v8, (a1)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v7, v24, a3
	csrr	a1, vlenb
	li	s8, 499
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v7, (a1)                        # vscale x 8-byte Folded Spill
	csrr	a1, vlenb
	li	s8, 501
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v2, (a1)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v2
	addi	s8, s7, 1792
	vle32.v	v16, (s8), v0.t
	csrr	a1, vlenb
	li	s8, 344
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	li	s8, 320
	vid.v	v24
	vadd.vx	v24, v24, s8
	vmv1r.v	v0, v7
	addi	s8, s7, 1664
	vle32.v	v16, (s8), v0.t
	csrr	a1, vlenb
	li	s8, 336
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vor.vx	v24, v24, s6
	csrr	a1, vlenb
	li	s8, 516
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	addi	s8, s7, 1536
	vle32.v	v8, (s8), v0.t
	csrr	a1, vlenb
	li	s8, 328
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v8, (a1)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v7, v24, a3
	csrr	a1, vlenb
	li	s8, 498
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v7, (a1)                        # vscale x 8-byte Folded Spill
	csrr	a1, vlenb
	li	s8, 502
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v3, (a1)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v3
	addi	s8, s7, 1408
	vle32.v	v16, (s8), v0.t
	csrr	a1, vlenb
	li	s8, 320
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	li	s8, 224
	vid.v	v24
	vadd.vx	v24, v24, s8
	vmv1r.v	v0, v7
	addi	s8, s7, 1280
	vle32.v	v16, (s8), v0.t
	csrr	a1, vlenb
	li	s8, 312
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vor.vx	v24, v24, s6
	csrr	a1, vlenb
	li	s8, 515
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	addi	s8, s7, 1152
	vle32.v	v8, (s8), v0.t
	csrr	a1, vlenb
	li	s8, 304
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v8, (a1)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v7, v24, a3
	csrr	a1, vlenb
	li	s8, 497
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v7, (a1)                        # vscale x 8-byte Folded Spill
	csrr	a1, vlenb
	slli	s8, a1, 9
	add	a1, s8, a1
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	addi	s8, s7, 1024
	vle32.v	v16, (s8), v0.t
	csrr	a1, vlenb
	li	s8, 296
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	li	s8, 128
	vid.v	v24
	vadd.vx	v24, v24, s8
	vmv1r.v	v0, v7
	addi	s8, s7, 896
	vle32.v	v16, (s8), v0.t
	csrr	a1, vlenb
	li	s8, 288
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v16, (a1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v16, 0
	vor.vx	v24, v24, s6
	csrr	a1, vlenb
	li	s8, 503
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v5, (a1)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v5
	addi	s8, s7, 768
	vle32.v	v8, (s8), v0.t
	csrr	a1, vlenb
	li	s8, 280
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs8r.v	v8, (a1)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmslt.vx	v7, v24, a3
	csrr	a1, vlenb
	li	s8, 496
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vs1r.v	v7, (a1)                        # vscale x 8-byte Folded Spill
	csrr	a1, vlenb
	li	s8, 504
	mul	a1, a1, s8
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v4, (a1)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v4
	addi	s8, s7, 640
	vle32.v	v8, (s8), v0.t
	csrr	s8, vlenb
	li	a1, 272
	mul	s8, s8, a1
	ld	a1, 8(sp)                       # 8-byte Folded Reload
	add	s8, sp, s8
	addi	s8, s8, 32
	vs8r.v	v8, (s8)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vid.v	v8
	vadd.vx	v8, v8, s1
	vmv1r.v	v0, v7
	addi	s1, s7, 512
	vle32.v	v24, (s1), v0.t
	csrr	s1, vlenb
	li	s8, 264
	mul	s1, s1, s8
	add	s1, sp, s1
	addi	s1, s1, 32
	vs8r.v	v24, (s1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vor.vx	v8, v8, s6
	csrr	s1, vlenb
	li	s6, 505
	mul	s1, s1, s6
	add	s1, sp, s1
	addi	s1, s1, 32
	vl1r.v	v6, (s1)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v6
	addi	s1, s7, 384
	vle32.v	v24, (s1), v0.t
	csrr	s1, vlenb
	slli	s1, s1, 8
	add	s1, sp, s1
	addi	s1, s1, 32
	vs8r.v	v24, (s1)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmslt.vx	v7, v8, a3
	csrr	a3, vlenb
	li	s1, 506
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs1r.v	v7, (a3)                        # vscale x 8-byte Folded Spill
	csrr	a3, vlenb
	li	s1, 514
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v8, (a3)                        # vscale x 8-byte Folded Reload
	vmv1r.v	v0, v8
	addi	a3, s7, 256
	vle32.v	v24, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 248
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v24, (a3)                       # vscale x 64-byte Folded Spill
	vmv.v.i	v24, 0
	vmv.v.i	v8, 0
	vmv1r.v	v0, v7
	addi	a3, s7, 128
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 240
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 526
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a1, a1, a4
	vle32.v	v8, (a1), v0.t
	csrr	a3, vlenb
	li	s1, 232
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 527
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, a0
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 224
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 525
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, a5
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 216
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	slli	s1, a3, 9
	sub	a3, s1, a3
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, a6
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 208
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 524
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, a7
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 200
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 523
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, t0
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 192
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 510
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, t1
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 184
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 522
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, t2
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 176
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 521
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, t3
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 168
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 520
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, t4
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 160
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 509
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, t5
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 152
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 519
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, t6
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 144
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 518
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, s0
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 136
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 508
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, s2
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	slli	a3, a3, 7
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 517
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, s3
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 120
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	slli	a3, a3, 9
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, s4
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 112
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 507
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	add	a3, a1, s5
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 104
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v1
	addi	a3, a1, 1920
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 96
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v2
	addi	a3, a1, 1792
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 88
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 499
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	addi	a3, a1, 1664
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 80
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 516
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	addi	a3, a1, 1536
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 72
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v3
	addi	a3, a1, 1408
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	slli	a3, a3, 6
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 498
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	addi	a3, a1, 1280
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 56
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 515
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	addi	a3, a1, 1152
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 48
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	slli	s1, a3, 9
	add	a3, s1, a3
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	addi	a3, a1, 1024
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 40
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 497
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	addi	a3, a1, 896
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	slli	a3, a3, 5
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v5
	addi	a3, a1, 768
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 24
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v4
	addi	a3, a1, 640
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	slli	a3, a3, 4
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	csrr	a3, vlenb
	li	s1, 496
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	addi	a3, a1, 512
	vle32.v	v8, (a3), v0.t
	csrr	a3, vlenb
	slli	a3, a3, 3
	add	a3, sp, a3
	addi	a3, a3, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	vmv.v.i	v8, 0
	vmv1r.v	v0, v6
	addi	a3, a1, 384
	vle32.v	v8, (a3), v0.t
	addi	a3, sp, 32
	vs8r.v	v8, (a3)                        # vscale x 64-byte Folded Spill
	csrr	a3, vlenb
	li	s1, 514
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	addi	a3, a1, 256
	vle32.v	v16, (a3), v0.t
	csrr	a3, vlenb
	li	s1, 506
	mul	a3, a3, s1
	add	a3, sp, a3
	addi	a3, a3, 32
	vl1r.v	v0, (a3)                        # vscale x 8-byte Folded Reload
	addi	a1, a1, 128
	vle32.v	v24, (a1), v0.t
	csrr	a1, vlenb
	li	a3, 488
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl8r.v	v8, (a1)                        # vscale x 64-byte Folded Reload
	csrr	a1, vlenb
	li	a3, 232
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl8r.v	v0, (a1)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a1, vlenb
	li	a3, 526
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	add	a2, a2, a4
	vse32.v	v8, (a2), v0.t
	csrr	a1, vlenb
	li	a3, 480
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl8r.v	v8, (a1)                        # vscale x 64-byte Folded Reload
	csrr	a1, vlenb
	li	a3, 224
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl8r.v	v0, (a1)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a1, vlenb
	li	a3, 527
	mul	a1, a1, a3
	add	a1, sp, a1
	addi	a1, a1, 32
	vl1r.v	v0, (a1)                        # vscale x 8-byte Folded Reload
	add	a0, a2, a0
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 472
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 216
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 525
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	a5, a2, a5
	vse32.v	v8, (a5), v0.t
	csrr	a0, vlenb
	li	a1, 464
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 208
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	slli	a1, a0, 9
	sub	a0, a1, a0
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	a6, a2, a6
	vse32.v	v8, (a6), v0.t
	csrr	a0, vlenb
	li	a1, 456
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 200
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 524
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	a7, a2, a7
	vse32.v	v8, (a7), v0.t
	csrr	a0, vlenb
	li	a1, 448
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 192
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 523
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	t0, a2, t0
	vse32.v	v8, (t0), v0.t
	csrr	a0, vlenb
	li	a1, 440
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 184
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 510
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	t1, a2, t1
	vse32.v	v8, (t1), v0.t
	csrr	a0, vlenb
	li	a1, 432
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 176
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 522
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	t2, a2, t2
	vse32.v	v8, (t2), v0.t
	csrr	a0, vlenb
	li	a1, 424
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 168
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 521
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	t3, a2, t3
	vse32.v	v8, (t3), v0.t
	csrr	a0, vlenb
	li	a1, 416
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 160
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 520
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	t4, a2, t4
	vse32.v	v8, (t4), v0.t
	csrr	a0, vlenb
	li	a1, 408
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 152
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 509
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	t5, a2, t5
	vse32.v	v8, (t5), v0.t
	csrr	a0, vlenb
	li	a1, 400
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 144
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 519
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	t6, a2, t6
	vse32.v	v8, (t6), v0.t
	csrr	a0, vlenb
	li	a1, 392
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 136
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 518
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	s0, a2, s0
	vse32.v	v8, (s0), v0.t
	csrr	a0, vlenb
	li	a1, 384
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	slli	a0, a0, 7
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 508
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	s2, a2, s2
	vse32.v	v8, (s2), v0.t
	csrr	a0, vlenb
	li	a1, 376
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 120
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 517
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	s3, a2, s3
	vse32.v	v8, (s3), v0.t
	csrr	a0, vlenb
	li	a1, 368
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 112
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	slli	a0, a0, 9
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	s4, a2, s4
	vse32.v	v8, (s4), v0.t
	csrr	a0, vlenb
	li	a1, 360
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 104
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 507
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	add	s5, a2, s5
	vse32.v	v8, (s5), v0.t
	csrr	a0, vlenb
	li	a1, 352
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 96
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 500
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 1920
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 344
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 88
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 501
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 1792
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 336
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 80
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 499
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 1664
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 328
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 72
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 516
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 1536
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 320
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	slli	a0, a0, 6
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 502
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 1408
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 312
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 56
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 498
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 1280
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 304
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 48
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 515
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 1152
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 296
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	csrr	a0, vlenb
	li	a1, 40
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	slli	a1, a0, 9
	add	a0, a1, a0
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 1024
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 288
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
	li	a1, 497
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 896
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 280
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
	li	a1, 503
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 768
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 272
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
	li	a1, 504
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 640
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 264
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
	li	a1, 496
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 512
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	slli	a0, a0, 8
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	addi	a0, sp, 32
	vl8r.v	v0, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v0
	csrr	a0, vlenb
	li	a1, 505
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 384
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 248
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v16
	csrr	a0, vlenb
	li	a1, 514
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 256
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 240
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl8r.v	v8, (a0)                        # vscale x 64-byte Folded Reload
	vfadd.vv	v8, v8, v24
	csrr	a0, vlenb
	li	a1, 506
	mul	a0, a0, a1
	add	a0, sp, a0
	addi	a0, a0, 32
	vl1r.v	v0, (a0)                        # vscale x 8-byte Folded Reload
	addi	a0, a2, 128
	vse32.v	v8, (a0), v0.t
	csrr	a0, vlenb
	li	a1, 528
	mul	a0, a0, a1
	add	sp, sp, a0
	ld	s0, 104(sp)                     # 8-byte Folded Reload
	ld	s1, 96(sp)                      # 8-byte Folded Reload
	ld	s2, 88(sp)                      # 8-byte Folded Reload
	ld	s3, 80(sp)                      # 8-byte Folded Reload
	ld	s4, 72(sp)                      # 8-byte Folded Reload
	ld	s5, 64(sp)                      # 8-byte Folded Reload
	ld	s6, 56(sp)                      # 8-byte Folded Reload
	ld	s7, 48(sp)                      # 8-byte Folded Reload
	ld	s8, 40(sp)                      # 8-byte Folded Reload
	addi	sp, sp, 112
	ret
.Lfunc_end0:
	.size	masked_add, .Lfunc_end0-masked_add
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
