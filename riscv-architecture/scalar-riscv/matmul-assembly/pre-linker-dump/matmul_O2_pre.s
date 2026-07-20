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
	addi	t3,a0,16
	addi	t6,a0,64
	addi	t5,a1,16
.L2:
	mv	t4,a1
	mv	t1,a2
.L4:
	sw	zero,0(t1)
	mv	a6,t4
	mv	a5,a0
	li	a3,0
.L3:
	lw	a7,0(a5)
	lw	a4,0(a6)
	addi	a5,a5,4
	addi	a6,a6,16
	mulw	a4,a4,a7
	addw	a3,a4,a3
	sw	a3,0(t1)
	bne	a5,t3,.L3
	addi	t4,t4,4
	addi	t1,t1,4
	bne	t4,t5,.L4
	addi	a0,a0,16
	addi	t3,a5,16
	addi	a2,a2,16
	bne	a0,t6,.L2
	ret
	.size	matmul, .-matmul
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align	3
.LC2:
	.string	"Matrix Multiplication Output:"
	.align	3
.LC3:
	.string	"%d "
	.section	.text.startup,"ax",@progbits
	.align	1
	.globl	main
	.type	main, @function
main:
	lui	a5,%hi(.LANCHOR0)
	addi	a5,a5,%lo(.LANCHOR0)
	ld	a3,0(a5)
	ld	a4,8(a5)
	addi	sp,sp,-240
	ld	t0,40(a5)
	ld	t6,48(a5)
	ld	t5,56(a5)
	ld	t4,64(a5)
	ld	t3,72(a5)
	ld	a2,16(a5)
	ld	a1,24(a5)
	ld	a0,32(a5)
	ld	a7,88(a5)
	ld	a6,96(a5)
	ld	t1,80(a5)
	sd	a3,0(sp)
	sd	a4,8(sp)
	ld	a3,104(a5)
	ld	a4,112(a5)
	ld	a5,120(a5)
	sd	ra,232(sp)
	sd	t0,40(sp)
	sd	t6,48(sp)
	sd	t5,56(sp)
	sd	t4,64(sp)
	sd	t3,72(sp)
	sd	s1,216(sp)
	sd	s2,208(sp)
	sd	s3,200(sp)
	sd	a2,16(sp)
	sd	a1,24(sp)
	addi	a2,sp,128
	addi	a1,sp,64
	sd	a0,32(sp)
	sd	s0,224(sp)
	mv	a0,sp
	sd	t1,80(sp)
	sd	a7,88(sp)
	sd	a6,96(sp)
	sd	a3,104(sp)
	sd	a4,112(sp)
	sd	a5,120(sp)
	call	matmul
	lui	a0,%hi(.LC2)
	addi	a0,a0,%lo(.LC2)
	lui	s2,%hi(.LC3)
	call	puts
	addi	s1,sp,144
	addi	s3,sp,208
	addi	s2,s2,%lo(.LC3)
.L10:
	addi	s0,s1,-16
.L11:
	lw	a1,0(s0)
	mv	a0,s2
	addi	s0,s0,4
	call	printf
	bne	s0,s1,.L11
	li	a0,10
	addi	s1,s0,16
	call	putchar
	bne	s1,s3,.L10
	ld	ra,232(sp)
	ld	s0,224(sp)
	ld	s1,216(sp)
	ld	s2,208(sp)
	ld	s3,200(sp)
	li	a0,0
	addi	sp,sp,240
	jr	ra
	.size	main, .-main
	.section	.rodata
	.align	3
	.set	.LANCHOR0,. + 0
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
	.ident	"GCC: (g6afcc4f6d) 16.1.0"
	.section	.note.GNU-stack,"",@progbits
