	.file	"test.c"
	.option nopic
	.option norelax
	.attribute arch, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zifencei2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.align	1
	.globl	matmul
	.type	matmul, @function
matmul:
	addi	sp,sp,-64
	sd	ra,56(sp)
	sd	s0,48(sp)
	addi	s0,sp,64
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	sd	a2,-56(s0)
	sw	zero,-20(s0)
	j	.L2
.L7:
	sw	zero,-24(s0)
	j	.L3
.L6:
	lw	a5,-20(s0)
	slli	a5,a5,4
	ld	a4,-56(s0)
	add	a4,a4,a5
	lw	a5,-24(s0)
	slli	a5,a5,2
	add	a5,a4,a5
	sw	zero,0(a5)
	sw	zero,-28(s0)
	j	.L4
.L5:
	lw	a5,-20(s0)
	slli	a5,a5,4
	ld	a4,-56(s0)
	add	a4,a4,a5
	lw	a5,-24(s0)
	slli	a5,a5,2
	add	a5,a4,a5
	lw	a4,0(a5)
	lw	a5,-20(s0)
	slli	a5,a5,4
	ld	a3,-40(s0)
	add	a3,a3,a5
	lw	a5,-28(s0)
	slli	a5,a5,2
	add	a5,a3,a5
	lw	a3,0(a5)
	lw	a5,-28(s0)
	slli	a5,a5,4
	ld	a2,-48(s0)
	add	a2,a2,a5
	lw	a5,-24(s0)
	slli	a5,a5,2
	add	a5,a2,a5
	lw	a5,0(a5)
	mulw	a5,a3,a5
	sext.w	a5,a5
	lw	a3,-20(s0)
	slli	a3,a3,4
	ld	a2,-56(s0)
	add	a3,a2,a3
	addw	a5,a4,a5
	sext.w	a4,a5
	lw	a5,-24(s0)
	slli	a5,a5,2
	add	a5,a3,a5
	sw	a4,0(a5)
	lw	a5,-28(s0)
	addiw	a5,a5,1
	sw	a5,-28(s0)
.L4:
	lw	a5,-28(s0)
	sext.w	a4,a5
	li	a5,3
	ble	a4,a5,.L5
	lw	a5,-24(s0)
	addiw	a5,a5,1
	sw	a5,-24(s0)
.L3:
	lw	a5,-24(s0)
	sext.w	a4,a5
	li	a5,3
	ble	a4,a5,.L6
	lw	a5,-20(s0)
	addiw	a5,a5,1
	sw	a5,-20(s0)
.L2:
	lw	a5,-20(s0)
	sext.w	a4,a5
	li	a5,3
	ble	a4,a5,.L7
	nop
	nop
	ld	ra,56(sp)
	ld	s0,48(sp)
	addi	sp,sp,64
	jr	ra
	.size	matmul, .-matmul
	.section	.rodata
	.align	3
.LC2:
	.string	"Matrix Multiplication Output:"
	.align	3
.LC3:
	.string	"%d "
	.align	3
.LC0:
	.word	2
	.word	2
	.word	2
	.word	2
	.word	2
	.word	2
	.word	2
	.word	2
	.word	2
	.word	2
	.word	2
	.word	2
	.word	2
	.word	2
	.word	2
	.word	2
	.align	3
.LC1:
	.word	1
	.word	0
	.word	0
	.word	0
	.word	0
	.word	1
	.word	0
	.word	0
	.word	0
	.word	0
	.word	1
	.word	0
	.word	0
	.word	0
	.word	0
	.word	1
	.text
	.align	1
	.globl	main
	.type	main, @function
main:
	addi	sp,sp,-224
	sd	ra,216(sp)
	sd	s0,208(sp)
	addi	s0,sp,224
	lui	a5,%hi(.LC0)
	addi	a5,a5,%lo(.LC0)
	ld	a7,0(a5)
	ld	a6,8(a5)
	ld	a0,16(a5)
	ld	a1,24(a5)
	ld	a2,32(a5)
	ld	a3,40(a5)
	ld	a4,48(a5)
	sd	a7,-88(s0)
	sd	a6,-80(s0)
	sd	a0,-72(s0)
	sd	a1,-64(s0)
	sd	a2,-56(s0)
	sd	a3,-48(s0)
	sd	a4,-40(s0)
	ld	a5,56(a5)
	sd	a5,-32(s0)
	lui	a5,%hi(.LC1)
	addi	a5,a5,%lo(.LC1)
	ld	a7,0(a5)
	ld	a6,8(a5)
	ld	a0,16(a5)
	ld	a1,24(a5)
	ld	a2,32(a5)
	ld	a3,40(a5)
	ld	a4,48(a5)
	sd	a7,-152(s0)
	sd	a6,-144(s0)
	sd	a0,-136(s0)
	sd	a1,-128(s0)
	sd	a2,-120(s0)
	sd	a3,-112(s0)
	sd	a4,-104(s0)
	ld	a5,56(a5)
	sd	a5,-96(s0)
	addi	a3,s0,-216
	addi	a4,s0,-152
	addi	a5,s0,-88
	mv	a2,a3
	mv	a1,a4
	mv	a0,a5
	call	matmul
	lui	a5,%hi(.LC2)
	addi	a0,a5,%lo(.LC2)
	call	puts
	sw	zero,-20(s0)
	j	.L9
.L12:
	sw	zero,-24(s0)
	j	.L10
.L11:
	lw	a5,-24(s0)
	lw	a4,-20(s0)
	slli	a4,a4,2
	add	a4,a4,a5
	addi	a5,s0,-216
	slli	a4,a4,2
	add	a5,a4,a5
	lw	a5,0(a5)
	mv	a1,a5
	lui	a5,%hi(.LC3)
	addi	a0,a5,%lo(.LC3)
	call	printf
	lw	a5,-24(s0)
	addiw	a5,a5,1
	sw	a5,-24(s0)
.L10:
	lw	a5,-24(s0)
	sext.w	a4,a5
	li	a5,3
	ble	a4,a5,.L11
	li	a0,10
	call	putchar
	lw	a5,-20(s0)
	addiw	a5,a5,1
	sw	a5,-20(s0)
.L9:
	lw	a5,-20(s0)
	sext.w	a4,a5
	li	a5,3
	ble	a4,a5,.L12
	li	a5,0
	mv	a0,a5
	ld	ra,216(sp)
	ld	s0,208(sp)
	addi	sp,sp,224
	jr	ra
	.size	main, .-main
	.ident	"GCC: (g6afcc4f6d) 16.1.0"
	.section	.note.GNU-stack,"",@progbits
