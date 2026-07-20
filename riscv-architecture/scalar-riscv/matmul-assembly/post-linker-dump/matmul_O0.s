
matmul_O0:     file format elf64-littleriscv


Disassembly of section .text:

0000000000010120 <exit>:
   10120:	1141                	addi	sp,sp,-16
   10122:	4581                	li	a1,0
   10124:	e022                	sd	s0,0(sp)
   10126:	e406                	sd	ra,8(sp)
   10128:	842a                	mv	s0,a0
   1012a:	37b000ef          	jal	10ca4 <__call_exitprocs>
   1012e:	2101b783          	ld	a5,528(gp) # 1bf38 <__stdio_exit_handler>
   10132:	c391                	beqz	a5,10136 <exit+0x16>
   10134:	9782                	jalr	a5
   10136:	8522                	mv	a0,s0
   10138:	546080ef          	jal	1867e <_exit>

000000000001013c <register_fini>:
   1013c:	00000793          	li	a5,0
   10140:	c791                	beqz	a5,1014c <register_fini+0x10>
   10142:	6551                	lui	a0,0x14
   10144:	14e50513          	addi	a0,a0,334 # 1414e <__libc_fini_array>
   10148:	4450006f          	j	10d8c <atexit>
   1014c:	8082                	ret

000000000001014e <_start>:
   1014e:	0000c197          	auipc	gp,0xc
   10152:	bda18193          	addi	gp,gp,-1062 # 1bd28 <__global_pointer$>
   10156:	00000513          	li	a0,0
   1015a:	c119                	beqz	a0,10160 <_start+0x12>
   1015c:	01751073          	csrw	jvt,a0
   10160:	0000c517          	auipc	a0,0xc
   10164:	dd850513          	addi	a0,a0,-552 # 1bf38 <__stdio_exit_handler>
   10168:	0000c617          	auipc	a2,0xc
   1016c:	3c060613          	addi	a2,a2,960 # 1c528 <__BSS_END__>
   10170:	8e09                	sub	a2,a2,a0
   10172:	4581                	li	a1,0
   10174:	105000ef          	jal	10a78 <memset>
   10178:	00001517          	auipc	a0,0x1
   1017c:	c1450513          	addi	a0,a0,-1004 # 10d8c <atexit>
   10180:	c519                	beqz	a0,1018e <_start+0x40>
   10182:	00004517          	auipc	a0,0x4
   10186:	fcc50513          	addi	a0,a0,-52 # 1414e <__libc_fini_array>
   1018a:	403000ef          	jal	10d8c <atexit>
   1018e:	087000ef          	jal	10a14 <__libc_init_array>
   10192:	4502                	lw	a0,0(sp)
   10194:	002c                	addi	a1,sp,8
   10196:	00351613          	slli	a2,a0,0x3
   1019a:	0621                	addi	a2,a2,8
   1019c:	962e                	add	a2,a2,a1
   1019e:	144000ef          	jal	102e2 <main>
   101a2:	bfbd                	j	10120 <exit>

00000000000101a4 <__do_global_dtors_aux>:
   101a4:	1141                	addi	sp,sp,-16
   101a6:	e022                	sd	s0,0(sp)
   101a8:	2501c783          	lbu	a5,592(gp) # 1bf78 <completed.1>
   101ac:	e406                	sd	ra,8(sp)
   101ae:	ef91                	bnez	a5,101ca <__do_global_dtors_aux+0x26>
   101b0:	00000793          	li	a5,0
   101b4:	cb81                	beqz	a5,101c4 <__do_global_dtors_aux+0x20>
   101b6:	6569                	lui	a0,0x1a
   101b8:	36050513          	addi	a0,a0,864 # 1a360 <__EH_FRAME_BEGIN__>
   101bc:	00000097          	auipc	ra,0x0
   101c0:	000000e7          	jalr	zero # 0 <exit-0x10120>
   101c4:	4785                	li	a5,1
   101c6:	24f18823          	sb	a5,592(gp) # 1bf78 <completed.1>
   101ca:	60a2                	ld	ra,8(sp)
   101cc:	6402                	ld	s0,0(sp)
   101ce:	0141                	addi	sp,sp,16
   101d0:	8082                	ret

00000000000101d2 <frame_dummy>:
   101d2:	00000793          	li	a5,0
   101d6:	cb91                	beqz	a5,101ea <frame_dummy+0x18>
   101d8:	6569                	lui	a0,0x1a
   101da:	25818593          	addi	a1,gp,600 # 1bf80 <object.0>
   101de:	36050513          	addi	a0,a0,864 # 1a360 <__EH_FRAME_BEGIN__>
   101e2:	00000317          	auipc	t1,0x0
   101e6:	00000067          	jr	zero # 0 <exit-0x10120>
   101ea:	8082                	ret

00000000000101ec <matmul>:
   101ec:	7139                	addi	sp,sp,-64
   101ee:	fc06                	sd	ra,56(sp)
   101f0:	f822                	sd	s0,48(sp)
   101f2:	0080                	addi	s0,sp,64
   101f4:	fca43c23          	sd	a0,-40(s0)
   101f8:	fcb43823          	sd	a1,-48(s0)
   101fc:	fcc43423          	sd	a2,-56(s0)
   10200:	fe042623          	sw	zero,-20(s0)
   10204:	a0d1                	j	102c8 <matmul+0xdc>
   10206:	fe042423          	sw	zero,-24(s0)
   1020a:	a05d                	j	102b0 <matmul+0xc4>
   1020c:	fec42783          	lw	a5,-20(s0)
   10210:	0792                	slli	a5,a5,0x4
   10212:	fc843703          	ld	a4,-56(s0)
   10216:	973e                	add	a4,a4,a5
   10218:	fe842783          	lw	a5,-24(s0)
   1021c:	078a                	slli	a5,a5,0x2
   1021e:	97ba                	add	a5,a5,a4
   10220:	0007a023          	sw	zero,0(a5)
   10224:	fe042223          	sw	zero,-28(s0)
   10228:	a885                	j	10298 <matmul+0xac>
   1022a:	fec42783          	lw	a5,-20(s0)
   1022e:	0792                	slli	a5,a5,0x4
   10230:	fc843703          	ld	a4,-56(s0)
   10234:	973e                	add	a4,a4,a5
   10236:	fe842783          	lw	a5,-24(s0)
   1023a:	078a                	slli	a5,a5,0x2
   1023c:	97ba                	add	a5,a5,a4
   1023e:	4398                	lw	a4,0(a5)
   10240:	fec42783          	lw	a5,-20(s0)
   10244:	0792                	slli	a5,a5,0x4
   10246:	fd843683          	ld	a3,-40(s0)
   1024a:	96be                	add	a3,a3,a5
   1024c:	fe442783          	lw	a5,-28(s0)
   10250:	078a                	slli	a5,a5,0x2
   10252:	97b6                	add	a5,a5,a3
   10254:	4394                	lw	a3,0(a5)
   10256:	fe442783          	lw	a5,-28(s0)
   1025a:	0792                	slli	a5,a5,0x4
   1025c:	fd043603          	ld	a2,-48(s0)
   10260:	963e                	add	a2,a2,a5
   10262:	fe842783          	lw	a5,-24(s0)
   10266:	078a                	slli	a5,a5,0x2
   10268:	97b2                	add	a5,a5,a2
   1026a:	439c                	lw	a5,0(a5)
   1026c:	02f687bb          	mulw	a5,a3,a5
   10270:	2781                	sext.w	a5,a5
   10272:	fec42683          	lw	a3,-20(s0)
   10276:	0692                	slli	a3,a3,0x4
   10278:	fc843603          	ld	a2,-56(s0)
   1027c:	96b2                	add	a3,a3,a2
   1027e:	9fb9                	addw	a5,a5,a4
   10280:	0007871b          	sext.w	a4,a5
   10284:	fe842783          	lw	a5,-24(s0)
   10288:	078a                	slli	a5,a5,0x2
   1028a:	97b6                	add	a5,a5,a3
   1028c:	c398                	sw	a4,0(a5)
   1028e:	fe442783          	lw	a5,-28(s0)
   10292:	2785                	addiw	a5,a5,1
   10294:	fef42223          	sw	a5,-28(s0)
   10298:	fe442783          	lw	a5,-28(s0)
   1029c:	0007871b          	sext.w	a4,a5
   102a0:	478d                	li	a5,3
   102a2:	f8e7d4e3          	bge	a5,a4,1022a <matmul+0x3e>
   102a6:	fe842783          	lw	a5,-24(s0)
   102aa:	2785                	addiw	a5,a5,1
   102ac:	fef42423          	sw	a5,-24(s0)
   102b0:	fe842783          	lw	a5,-24(s0)
   102b4:	0007871b          	sext.w	a4,a5
   102b8:	478d                	li	a5,3
   102ba:	f4e7d9e3          	bge	a5,a4,1020c <matmul+0x20>
   102be:	fec42783          	lw	a5,-20(s0)
   102c2:	2785                	addiw	a5,a5,1
   102c4:	fef42623          	sw	a5,-20(s0)
   102c8:	fec42783          	lw	a5,-20(s0)
   102cc:	0007871b          	sext.w	a4,a5
   102d0:	478d                	li	a5,3
   102d2:	f2e7dae3          	bge	a5,a4,10206 <matmul+0x1a>
   102d6:	0001                	nop
   102d8:	0001                	nop
   102da:	70e2                	ld	ra,56(sp)
   102dc:	7442                	ld	s0,48(sp)
   102de:	6121                	addi	sp,sp,64
   102e0:	8082                	ret

00000000000102e2 <main>:
   102e2:	7115                	addi	sp,sp,-224
   102e4:	ed86                	sd	ra,216(sp)
   102e6:	e9a2                	sd	s0,208(sp)
   102e8:	1180                	addi	s0,sp,224
   102ea:	67e9                	lui	a5,0x1a
   102ec:	ac878793          	addi	a5,a5,-1336 # 19ac8 <__clzdi2+0x62>
   102f0:	0007b883          	ld	a7,0(a5)
   102f4:	0087b803          	ld	a6,8(a5)
   102f8:	6b88                	ld	a0,16(a5)
   102fa:	6f8c                	ld	a1,24(a5)
   102fc:	7390                	ld	a2,32(a5)
   102fe:	7794                	ld	a3,40(a5)
   10300:	7b98                	ld	a4,48(a5)
   10302:	fb143423          	sd	a7,-88(s0)
   10306:	fb043823          	sd	a6,-80(s0)
   1030a:	faa43c23          	sd	a0,-72(s0)
   1030e:	fcb43023          	sd	a1,-64(s0)
   10312:	fcc43423          	sd	a2,-56(s0)
   10316:	fcd43823          	sd	a3,-48(s0)
   1031a:	fce43c23          	sd	a4,-40(s0)
   1031e:	7f9c                	ld	a5,56(a5)
   10320:	fef43023          	sd	a5,-32(s0)
   10324:	67e9                	lui	a5,0x1a
   10326:	b0878793          	addi	a5,a5,-1272 # 19b08 <__clzdi2+0xa2>
   1032a:	0007b883          	ld	a7,0(a5)
   1032e:	0087b803          	ld	a6,8(a5)
   10332:	6b88                	ld	a0,16(a5)
   10334:	6f8c                	ld	a1,24(a5)
   10336:	7390                	ld	a2,32(a5)
   10338:	7794                	ld	a3,40(a5)
   1033a:	7b98                	ld	a4,48(a5)
   1033c:	f7143423          	sd	a7,-152(s0)
   10340:	f7043823          	sd	a6,-144(s0)
   10344:	f6a43c23          	sd	a0,-136(s0)
   10348:	f8b43023          	sd	a1,-128(s0)
   1034c:	f8c43423          	sd	a2,-120(s0)
   10350:	f8d43823          	sd	a3,-112(s0)
   10354:	f8e43c23          	sd	a4,-104(s0)
   10358:	7f9c                	ld	a5,56(a5)
   1035a:	faf43023          	sd	a5,-96(s0)
   1035e:	f2840693          	addi	a3,s0,-216
   10362:	f6840713          	addi	a4,s0,-152
   10366:	fa840793          	addi	a5,s0,-88
   1036a:	8636                	mv	a2,a3
   1036c:	85ba                	mv	a1,a4
   1036e:	853e                	mv	a0,a5
   10370:	e7dff0ef          	jal	101ec <matmul>
   10374:	67e9                	lui	a5,0x1a
   10376:	aa078513          	addi	a0,a5,-1376 # 19aa0 <__clzdi2+0x3a>
   1037a:	450000ef          	jal	107ca <puts>
   1037e:	fe042623          	sw	zero,-20(s0)
   10382:	a889                	j	103d4 <main+0xf2>
   10384:	fe042423          	sw	zero,-24(s0)
   10388:	a03d                	j	103b6 <main+0xd4>
   1038a:	fe842783          	lw	a5,-24(s0)
   1038e:	fec42703          	lw	a4,-20(s0)
   10392:	070a                	slli	a4,a4,0x2
   10394:	973e                	add	a4,a4,a5
   10396:	f2840793          	addi	a5,s0,-216
   1039a:	070a                	slli	a4,a4,0x2
   1039c:	97ba                	add	a5,a5,a4
   1039e:	439c                	lw	a5,0(a5)
   103a0:	85be                	mv	a1,a5
   103a2:	67e9                	lui	a5,0x1a
   103a4:	ac078513          	addi	a0,a5,-1344 # 19ac0 <__clzdi2+0x5a>
   103a8:	356000ef          	jal	106fe <printf>
   103ac:	fe842783          	lw	a5,-24(s0)
   103b0:	2785                	addiw	a5,a5,1
   103b2:	fef42423          	sw	a5,-24(s0)
   103b6:	fe842783          	lw	a5,-24(s0)
   103ba:	0007871b          	sext.w	a4,a5
   103be:	478d                	li	a5,3
   103c0:	fce7d5e3          	bge	a5,a4,1038a <main+0xa8>
   103c4:	4529                	li	a0,10
   103c6:	36a000ef          	jal	10730 <putchar>
   103ca:	fec42783          	lw	a5,-20(s0)
   103ce:	2785                	addiw	a5,a5,1
   103d0:	fef42623          	sw	a5,-20(s0)
   103d4:	fec42783          	lw	a5,-20(s0)
   103d8:	0007871b          	sext.w	a4,a5
   103dc:	478d                	li	a5,3
   103de:	fae7d3e3          	bge	a5,a4,10384 <main+0xa2>
   103e2:	4781                	li	a5,0
   103e4:	853e                	mv	a0,a5
   103e6:	60ee                	ld	ra,216(sp)
   103e8:	644e                	ld	s0,208(sp)
   103ea:	612d                	addi	sp,sp,224
   103ec:	8082                	ret

00000000000103ee <__fp_lock>:
   103ee:	4501                	li	a0,0
   103f0:	8082                	ret

00000000000103f2 <stdio_exit_handler>:
   103f2:	666d                	lui	a2,0x1b
   103f4:	65cd                	lui	a1,0x13
   103f6:	656d                	lui	a0,0x1b
   103f8:	38060613          	addi	a2,a2,896 # 1b380 <__sglue>
   103fc:	70a58593          	addi	a1,a1,1802 # 1370a <_fclose_r>
   10400:	39850513          	addi	a0,a0,920 # 1b398 <_impure_data>
   10404:	ac91                	j	10658 <_fwalk_sglue>

0000000000010406 <cleanup_stdio>:
   10406:	650c                	ld	a1,8(a0)
   10408:	1141                	addi	sp,sp,-16
   1040a:	e022                	sd	s0,0(sp)
   1040c:	e406                	sd	ra,8(sp)
   1040e:	28818793          	addi	a5,gp,648 # 1bfb0 <__sf>
   10412:	842a                	mv	s0,a0
   10414:	00f58463          	beq	a1,a5,1041c <cleanup_stdio+0x16>
   10418:	2f2030ef          	jal	1370a <_fclose_r>
   1041c:	680c                	ld	a1,16(s0)
   1041e:	33818793          	addi	a5,gp,824 # 1c060 <__sf+0xb0>
   10422:	00f58563          	beq	a1,a5,1042c <cleanup_stdio+0x26>
   10426:	8522                	mv	a0,s0
   10428:	2e2030ef          	jal	1370a <_fclose_r>
   1042c:	6c0c                	ld	a1,24(s0)
   1042e:	3e818793          	addi	a5,gp,1000 # 1c110 <__sf+0x160>
   10432:	00f58863          	beq	a1,a5,10442 <cleanup_stdio+0x3c>
   10436:	8522                	mv	a0,s0
   10438:	6402                	ld	s0,0(sp)
   1043a:	60a2                	ld	ra,8(sp)
   1043c:	0141                	addi	sp,sp,16
   1043e:	2cc0306f          	j	1370a <_fclose_r>
   10442:	60a2                	ld	ra,8(sp)
   10444:	6402                	ld	s0,0(sp)
   10446:	0141                	addi	sp,sp,16
   10448:	8082                	ret

000000000001044a <__fp_unlock>:
   1044a:	4501                	li	a0,0
   1044c:	8082                	ret

000000000001044e <global_stdio_init.part.0>:
   1044e:	7179                	addi	sp,sp,-48
   10450:	67c1                	lui	a5,0x10
   10452:	f022                	sd	s0,32(sp)
   10454:	3f278793          	addi	a5,a5,1010 # 103f2 <stdio_exit_handler>
   10458:	28818413          	addi	s0,gp,648 # 1bfb0 <__sf>
   1045c:	f406                	sd	ra,40(sp)
   1045e:	ec26                	sd	s1,24(sp)
   10460:	e84a                	sd	s2,16(sp)
   10462:	e44e                	sd	s3,8(sp)
   10464:	e052                	sd	s4,0(sp)
   10466:	20f1b823          	sd	a5,528(gp) # 1bf38 <__stdio_exit_handler>
   1046a:	4621                	li	a2,8
   1046c:	4791                	li	a5,4
   1046e:	4581                	li	a1,0
   10470:	32c18513          	addi	a0,gp,812 # 1c054 <__sf+0xa4>
   10474:	c81c                	sw	a5,16(s0)
   10476:	00043023          	sd	zero,0(s0)
   1047a:	00043423          	sd	zero,8(s0)
   1047e:	0a042623          	sw	zero,172(s0)
   10482:	00043c23          	sd	zero,24(s0)
   10486:	02042023          	sw	zero,32(s0)
   1048a:	02042423          	sw	zero,40(s0)
   1048e:	5ea000ef          	jal	10a78 <memset>
   10492:	6a41                	lui	s4,0x10
   10494:	69c5                	lui	s3,0x11
   10496:	6945                	lui	s2,0x11
   10498:	64c5                	lui	s1,0x11
   1049a:	67c1                	lui	a5,0x10
   1049c:	7d2a0a13          	addi	s4,s4,2002 # 107d2 <__sread>
   104a0:	80e98993          	addi	s3,s3,-2034 # 1080e <__swrite>
   104a4:	86090913          	addi	s2,s2,-1952 # 10860 <__sseek>
   104a8:	89e48493          	addi	s1,s1,-1890 # 1089e <__sclose>
   104ac:	07a5                	addi	a5,a5,9 # 10009 <exit-0x117>
   104ae:	4621                	li	a2,8
   104b0:	4581                	li	a1,0
   104b2:	3dc18513          	addi	a0,gp,988 # 1c104 <__sf+0x154>
   104b6:	0cf42023          	sw	a5,192(s0)
   104ba:	03443c23          	sd	s4,56(s0)
   104be:	05343023          	sd	s3,64(s0)
   104c2:	05243423          	sd	s2,72(s0)
   104c6:	e824                	sd	s1,80(s0)
   104c8:	f800                	sd	s0,48(s0)
   104ca:	0a043823          	sd	zero,176(s0)
   104ce:	0a043c23          	sd	zero,184(s0)
   104d2:	14042e23          	sw	zero,348(s0)
   104d6:	0c043423          	sd	zero,200(s0)
   104da:	0c042823          	sw	zero,208(s0)
   104de:	0c042c23          	sw	zero,216(s0)
   104e2:	596000ef          	jal	10a78 <memset>
   104e6:	000207b7          	lui	a5,0x20
   104ea:	07c9                	addi	a5,a5,18 # 20012 <__BSS_END__+0x3aea>
   104ec:	33818713          	addi	a4,gp,824 # 1c060 <__sf+0xb0>
   104f0:	48c18513          	addi	a0,gp,1164 # 1c1b4 <__sf+0x204>
   104f4:	4621                	li	a2,8
   104f6:	4581                	li	a1,0
   104f8:	0f443423          	sd	s4,232(s0)
   104fc:	0f343823          	sd	s3,240(s0)
   10500:	0f243c23          	sd	s2,248(s0)
   10504:	10943023          	sd	s1,256(s0)
   10508:	16f42823          	sw	a5,368(s0)
   1050c:	16043023          	sd	zero,352(s0)
   10510:	16043423          	sd	zero,360(s0)
   10514:	20042623          	sw	zero,524(s0)
   10518:	16043c23          	sd	zero,376(s0)
   1051c:	18042023          	sw	zero,384(s0)
   10520:	18042423          	sw	zero,392(s0)
   10524:	f078                	sd	a4,224(s0)
   10526:	552000ef          	jal	10a78 <memset>
   1052a:	3e818793          	addi	a5,gp,1000 # 1c110 <__sf+0x160>
   1052e:	19443c23          	sd	s4,408(s0)
   10532:	1b343023          	sd	s3,416(s0)
   10536:	1b243423          	sd	s2,424(s0)
   1053a:	1a943823          	sd	s1,432(s0)
   1053e:	70a2                	ld	ra,40(sp)
   10540:	18f43823          	sd	a5,400(s0)
   10544:	7402                	ld	s0,32(sp)
   10546:	64e2                	ld	s1,24(sp)
   10548:	6942                	ld	s2,16(sp)
   1054a:	69a2                	ld	s3,8(sp)
   1054c:	6a02                	ld	s4,0(sp)
   1054e:	6145                	addi	sp,sp,48
   10550:	8082                	ret

0000000000010552 <__sfp>:
   10552:	2101b783          	ld	a5,528(gp) # 1bf38 <__stdio_exit_handler>
   10556:	7179                	addi	sp,sp,-48
   10558:	ec26                	sd	s1,24(sp)
   1055a:	f406                	sd	ra,40(sp)
   1055c:	f022                	sd	s0,32(sp)
   1055e:	84aa                	mv	s1,a0
   10560:	c7dd                	beqz	a5,1060e <__sfp+0xbc>
   10562:	66ed                	lui	a3,0x1b
   10564:	38068693          	addi	a3,a3,896 # 1b380 <__sglue>
   10568:	0b000813          	li	a6,176
   1056c:	4698                	lw	a4,8(a3)
   1056e:	06e05163          	blez	a4,105d0 <__sfp+0x7e>
   10572:	03070733          	mul	a4,a4,a6
   10576:	6a80                	ld	s0,16(a3)
   10578:	9722                	add	a4,a4,s0
   1057a:	a029                	j	10584 <__sfp+0x32>
   1057c:	0b040413          	addi	s0,s0,176
   10580:	04e40863          	beq	s0,a4,105d0 <__sfp+0x7e>
   10584:	01041783          	lh	a5,16(s0)
   10588:	fbf5                	bnez	a5,1057c <__sfp+0x2a>
   1058a:	77c1                	lui	a5,0xffff0
   1058c:	0785                	addi	a5,a5,1 # ffffffffffff0001 <__BSS_END__+0xfffffffffffd3ad9>
   1058e:	c81c                	sw	a5,16(s0)
   10590:	0a042623          	sw	zero,172(s0)
   10594:	00043023          	sd	zero,0(s0)
   10598:	00043423          	sd	zero,8(s0)
   1059c:	00043c23          	sd	zero,24(s0)
   105a0:	02042023          	sw	zero,32(s0)
   105a4:	02042423          	sw	zero,40(s0)
   105a8:	4621                	li	a2,8
   105aa:	4581                	li	a1,0
   105ac:	0a440513          	addi	a0,s0,164
   105b0:	4c8000ef          	jal	10a78 <memset>
   105b4:	04043c23          	sd	zero,88(s0)
   105b8:	06042023          	sw	zero,96(s0)
   105bc:	06043c23          	sd	zero,120(s0)
   105c0:	08042023          	sw	zero,128(s0)
   105c4:	70a2                	ld	ra,40(sp)
   105c6:	8522                	mv	a0,s0
   105c8:	7402                	ld	s0,32(sp)
   105ca:	64e2                	ld	s1,24(sp)
   105cc:	6145                	addi	sp,sp,48
   105ce:	8082                	ret
   105d0:	6280                	ld	s0,0(a3)
   105d2:	c019                	beqz	s0,105d8 <__sfp+0x86>
   105d4:	86a2                	mv	a3,s0
   105d6:	bf59                	j	1056c <__sfp+0x1a>
   105d8:	2d800593          	li	a1,728
   105dc:	8526                	mv	a0,s1
   105de:	e436                	sd	a3,8(sp)
   105e0:	2b5000ef          	jal	11094 <_malloc_r>
   105e4:	66a2                	ld	a3,8(sp)
   105e6:	842a                	mv	s0,a0
   105e8:	c515                	beqz	a0,10614 <__sfp+0xc2>
   105ea:	4791                	li	a5,4
   105ec:	c51c                	sw	a5,8(a0)
   105ee:	0561                	addi	a0,a0,24
   105f0:	00043023          	sd	zero,0(s0)
   105f4:	e808                	sd	a0,16(s0)
   105f6:	2c000613          	li	a2,704
   105fa:	4581                	li	a1,0
   105fc:	e436                	sd	a3,8(sp)
   105fe:	47a000ef          	jal	10a78 <memset>
   10602:	66a2                	ld	a3,8(sp)
   10604:	0b000813          	li	a6,176
   10608:	e280                	sd	s0,0(a3)
   1060a:	86a2                	mv	a3,s0
   1060c:	b785                	j	1056c <__sfp+0x1a>
   1060e:	e41ff0ef          	jal	1044e <global_stdio_init.part.0>
   10612:	bf81                	j	10562 <__sfp+0x10>
   10614:	0006b023          	sd	zero,0(a3)
   10618:	47b1                	li	a5,12
   1061a:	c09c                	sw	a5,0(s1)
   1061c:	b765                	j	105c4 <__sfp+0x72>

000000000001061e <__sinit>:
   1061e:	653c                	ld	a5,72(a0)
   10620:	c391                	beqz	a5,10624 <__sinit+0x6>
   10622:	8082                	ret
   10624:	67c1                	lui	a5,0x10
   10626:	2101b703          	ld	a4,528(gp) # 1bf38 <__stdio_exit_handler>
   1062a:	40678793          	addi	a5,a5,1030 # 10406 <cleanup_stdio>
   1062e:	e53c                	sd	a5,72(a0)
   10630:	fb6d                	bnez	a4,10622 <__sinit+0x4>
   10632:	bd31                	j	1044e <global_stdio_init.part.0>

0000000000010634 <__sfp_lock_acquire>:
   10634:	8082                	ret

0000000000010636 <__sfp_lock_release>:
   10636:	8082                	ret

0000000000010638 <__fp_lock_all>:
   10638:	666d                	lui	a2,0x1b
   1063a:	65c1                	lui	a1,0x10
   1063c:	38060613          	addi	a2,a2,896 # 1b380 <__sglue>
   10640:	3ee58593          	addi	a1,a1,1006 # 103ee <__fp_lock>
   10644:	4501                	li	a0,0
   10646:	a809                	j	10658 <_fwalk_sglue>

0000000000010648 <__fp_unlock_all>:
   10648:	666d                	lui	a2,0x1b
   1064a:	65c1                	lui	a1,0x10
   1064c:	38060613          	addi	a2,a2,896 # 1b380 <__sglue>
   10650:	44a58593          	addi	a1,a1,1098 # 1044a <__fp_unlock>
   10654:	4501                	li	a0,0
   10656:	a009                	j	10658 <_fwalk_sglue>

0000000000010658 <_fwalk_sglue>:
   10658:	715d                	addi	sp,sp,-80
   1065a:	f84a                	sd	s2,48(sp)
   1065c:	f44e                	sd	s3,40(sp)
   1065e:	f052                	sd	s4,32(sp)
   10660:	ec56                	sd	s5,24(sp)
   10662:	e85a                	sd	s6,16(sp)
   10664:	e45e                	sd	s7,8(sp)
   10666:	e062                	sd	s8,0(sp)
   10668:	e486                	sd	ra,72(sp)
   1066a:	e0a2                	sd	s0,64(sp)
   1066c:	fc26                	sd	s1,56(sp)
   1066e:	89b2                	mv	s3,a2
   10670:	8aaa                	mv	s5,a0
   10672:	8b2e                	mv	s6,a1
   10674:	4901                	li	s2,0
   10676:	0b000b93          	li	s7,176
   1067a:	4c05                	li	s8,1
   1067c:	5a7d                	li	s4,-1
   1067e:	0089a483          	lw	s1,8(s3)
   10682:	02905963          	blez	s1,106b4 <_fwalk_sglue+0x5c>
   10686:	037484b3          	mul	s1,s1,s7
   1068a:	0109b403          	ld	s0,16(s3)
   1068e:	94a2                	add	s1,s1,s0
   10690:	01045783          	lhu	a5,16(s0)
   10694:	00fc7c63          	bgeu	s8,a5,106ac <_fwalk_sglue+0x54>
   10698:	01241783          	lh	a5,18(s0)
   1069c:	85a2                	mv	a1,s0
   1069e:	8556                	mv	a0,s5
   106a0:	01478663          	beq	a5,s4,106ac <_fwalk_sglue+0x54>
   106a4:	9b02                	jalr	s6
   106a6:	01256933          	or	s2,a0,s2
   106aa:	2901                	sext.w	s2,s2
   106ac:	0b040413          	addi	s0,s0,176
   106b0:	fe9410e3          	bne	s0,s1,10690 <_fwalk_sglue+0x38>
   106b4:	0009b983          	ld	s3,0(s3)
   106b8:	fc0993e3          	bnez	s3,1067e <_fwalk_sglue+0x26>
   106bc:	60a6                	ld	ra,72(sp)
   106be:	6406                	ld	s0,64(sp)
   106c0:	74e2                	ld	s1,56(sp)
   106c2:	79a2                	ld	s3,40(sp)
   106c4:	7a02                	ld	s4,32(sp)
   106c6:	6ae2                	ld	s5,24(sp)
   106c8:	6b42                	ld	s6,16(sp)
   106ca:	6ba2                	ld	s7,8(sp)
   106cc:	6c02                	ld	s8,0(sp)
   106ce:	854a                	mv	a0,s2
   106d0:	7942                	ld	s2,48(sp)
   106d2:	6161                	addi	sp,sp,80
   106d4:	8082                	ret

00000000000106d6 <_printf_r>:
   106d6:	715d                	addi	sp,sp,-80
   106d8:	8e2e                	mv	t3,a1
   106da:	690c                	ld	a1,16(a0)
   106dc:	02010313          	addi	t1,sp,32
   106e0:	f032                	sd	a2,32(sp)
   106e2:	f436                	sd	a3,40(sp)
   106e4:	8672                	mv	a2,t3
   106e6:	869a                	mv	a3,t1
   106e8:	ec06                	sd	ra,24(sp)
   106ea:	f83a                	sd	a4,48(sp)
   106ec:	fc3e                	sd	a5,56(sp)
   106ee:	e0c2                	sd	a6,64(sp)
   106f0:	e4c6                	sd	a7,72(sp)
   106f2:	e41a                	sd	t1,8(sp)
   106f4:	7f1000ef          	jal	116e4 <_vfprintf_r>
   106f8:	60e2                	ld	ra,24(sp)
   106fa:	6161                	addi	sp,sp,80
   106fc:	8082                	ret

00000000000106fe <printf>:
   106fe:	1f81b303          	ld	t1,504(gp) # 1bf20 <_impure_ptr>
   10702:	711d                	addi	sp,sp,-96
   10704:	f832                	sd	a2,48(sp)
   10706:	fc36                	sd	a3,56(sp)
   10708:	f42e                	sd	a1,40(sp)
   1070a:	e0ba                	sd	a4,64(sp)
   1070c:	e4be                	sd	a5,72(sp)
   1070e:	e8c2                	sd	a6,80(sp)
   10710:	ecc6                	sd	a7,88(sp)
   10712:	01033583          	ld	a1,16(t1) # 101f2 <matmul+0x6>
   10716:	1034                	addi	a3,sp,40
   10718:	862a                	mv	a2,a0
   1071a:	851a                	mv	a0,t1
   1071c:	ec06                	sd	ra,24(sp)
   1071e:	e436                	sd	a3,8(sp)
   10720:	7c5000ef          	jal	116e4 <_vfprintf_r>
   10724:	60e2                	ld	ra,24(sp)
   10726:	6125                	addi	sp,sp,96
   10728:	8082                	ret

000000000001072a <_putchar_r>:
   1072a:	6910                	ld	a2,16(a0)
   1072c:	6320306f          	j	13d5e <_putc_r>

0000000000010730 <putchar>:
   10730:	1f81b783          	ld	a5,504(gp) # 1bf20 <_impure_ptr>
   10734:	85aa                	mv	a1,a0
   10736:	6b90                	ld	a2,16(a5)
   10738:	853e                	mv	a0,a5
   1073a:	6240306f          	j	13d5e <_putc_r>

000000000001073e <_puts_r>:
   1073e:	711d                	addi	sp,sp,-96
   10740:	e8a2                	sd	s0,80(sp)
   10742:	842a                	mv	s0,a0
   10744:	852e                	mv	a0,a1
   10746:	e42e                	sd	a1,8(sp)
   10748:	ec86                	sd	ra,88(sp)
   1074a:	4c0000ef          	jal	10c0a <strlen>
   1074e:	65a2                	ld	a1,8(sp)
   10750:	67e9                	lui	a5,0x1a
   10752:	6438                	ld	a4,72(s0)
   10754:	00150893          	addi	a7,a0,1
   10758:	b4878793          	addi	a5,a5,-1208 # 19b48 <__clzdi2+0xe2>
   1075c:	4805                	li	a6,1
   1075e:	1810                	addi	a2,sp,48
   10760:	4689                	li	a3,2
   10762:	f82e                	sd	a1,48(sp)
   10764:	fc2a                	sd	a0,56(sp)
   10766:	f446                	sd	a7,40(sp)
   10768:	e0be                	sd	a5,64(sp)
   1076a:	e4c2                	sd	a6,72(sp)
   1076c:	ec32                	sd	a2,24(sp)
   1076e:	d036                	sw	a3,32(sp)
   10770:	680c                	ld	a1,16(s0)
   10772:	c731                	beqz	a4,107be <_puts_r+0x80>
   10774:	01059783          	lh	a5,16(a1)
   10778:	0ac5a703          	lw	a4,172(a1)
   1077c:	6609                	lui	a2,0x2
   1077e:	03279693          	slli	a3,a5,0x32
   10782:	0206c863          	bltz	a3,107b2 <_puts_r+0x74>
   10786:	76f9                	lui	a3,0xffffe
   10788:	16fd                	addi	a3,a3,-1 # ffffffffffffdfff <__BSS_END__+0xfffffffffffe1ad7>
   1078a:	8fd1                	or	a5,a5,a2
   1078c:	8f75                	and	a4,a4,a3
   1078e:	00f59823          	sh	a5,16(a1)
   10792:	0ae5a623          	sw	a4,172(a1)
   10796:	8522                	mv	a0,s0
   10798:	0830                	addi	a2,sp,24
   1079a:	26c030ef          	jal	13a06 <__sfvwrite_r>
   1079e:	00a03533          	snez	a0,a0
   107a2:	40a00533          	neg	a0,a0
   107a6:	00a56513          	ori	a0,a0,10
   107aa:	60e6                	ld	ra,88(sp)
   107ac:	6446                	ld	s0,80(sp)
   107ae:	6125                	addi	sp,sp,96
   107b0:	8082                	ret
   107b2:	03271793          	slli	a5,a4,0x32
   107b6:	fe07d0e3          	bgez	a5,10796 <_puts_r+0x58>
   107ba:	557d                	li	a0,-1
   107bc:	b7fd                	j	107aa <_puts_r+0x6c>
   107be:	8522                	mv	a0,s0
   107c0:	e42e                	sd	a1,8(sp)
   107c2:	e5dff0ef          	jal	1061e <__sinit>
   107c6:	65a2                	ld	a1,8(sp)
   107c8:	b775                	j	10774 <_puts_r+0x36>

00000000000107ca <puts>:
   107ca:	85aa                	mv	a1,a0
   107cc:	1f81b503          	ld	a0,504(gp) # 1bf20 <_impure_ptr>
   107d0:	b7bd                	j	1073e <_puts_r>

00000000000107d2 <__sread>:
   107d2:	1141                	addi	sp,sp,-16
   107d4:	e022                	sd	s0,0(sp)
   107d6:	842e                	mv	s0,a1
   107d8:	01259583          	lh	a1,18(a1)
   107dc:	e406                	sd	ra,8(sp)
   107de:	1be000ef          	jal	1099c <_read_r>
   107e2:	00054963          	bltz	a0,107f4 <__sread+0x22>
   107e6:	685c                	ld	a5,144(s0)
   107e8:	60a2                	ld	ra,8(sp)
   107ea:	97aa                	add	a5,a5,a0
   107ec:	e85c                	sd	a5,144(s0)
   107ee:	6402                	ld	s0,0(sp)
   107f0:	0141                	addi	sp,sp,16
   107f2:	8082                	ret
   107f4:	01045783          	lhu	a5,16(s0)
   107f8:	777d                	lui	a4,0xfffff
   107fa:	177d                	addi	a4,a4,-1 # ffffffffffffefff <__BSS_END__+0xfffffffffffe2ad7>
   107fc:	8ff9                	and	a5,a5,a4
   107fe:	60a2                	ld	ra,8(sp)
   10800:	00f41823          	sh	a5,16(s0)
   10804:	6402                	ld	s0,0(sp)
   10806:	0141                	addi	sp,sp,16
   10808:	8082                	ret

000000000001080a <__seofread>:
   1080a:	4501                	li	a0,0
   1080c:	8082                	ret

000000000001080e <__swrite>:
   1080e:	01059783          	lh	a5,16(a1)
   10812:	7179                	addi	sp,sp,-48
   10814:	8336                	mv	t1,a3
   10816:	f406                	sd	ra,40(sp)
   10818:	1007f693          	andi	a3,a5,256
   1081c:	872e                	mv	a4,a1
   1081e:	88b2                	mv	a7,a2
   10820:	882a                	mv	a6,a0
   10822:	ee91                	bnez	a3,1083e <__swrite+0x30>
   10824:	76fd                	lui	a3,0xfffff
   10826:	16fd                	addi	a3,a3,-1 # ffffffffffffefff <__BSS_END__+0xfffffffffffe2ad7>
   10828:	70a2                	ld	ra,40(sp)
   1082a:	8ff5                	and	a5,a5,a3
   1082c:	01271583          	lh	a1,18(a4)
   10830:	00f71823          	sh	a5,16(a4)
   10834:	869a                	mv	a3,t1
   10836:	8646                	mv	a2,a7
   10838:	8542                	mv	a0,a6
   1083a:	6145                	addi	sp,sp,48
   1083c:	aa71                	j	109d8 <_write_r>
   1083e:	01259583          	lh	a1,18(a1)
   10842:	e832                	sd	a2,16(sp)
   10844:	4689                	li	a3,2
   10846:	4601                	li	a2,0
   10848:	ec1a                	sd	t1,24(sp)
   1084a:	e03a                	sd	a4,0(sp)
   1084c:	e42a                	sd	a0,8(sp)
   1084e:	112000ef          	jal	10960 <_lseek_r>
   10852:	6702                	ld	a4,0(sp)
   10854:	6362                	ld	t1,24(sp)
   10856:	68c2                	ld	a7,16(sp)
   10858:	01071783          	lh	a5,16(a4)
   1085c:	6822                	ld	a6,8(sp)
   1085e:	b7d9                	j	10824 <__swrite+0x16>

0000000000010860 <__sseek>:
   10860:	1141                	addi	sp,sp,-16
   10862:	e022                	sd	s0,0(sp)
   10864:	842e                	mv	s0,a1
   10866:	01259583          	lh	a1,18(a1)
   1086a:	e406                	sd	ra,8(sp)
   1086c:	0f4000ef          	jal	10960 <_lseek_r>
   10870:	577d                	li	a4,-1
   10872:	01041783          	lh	a5,16(s0)
   10876:	00e50b63          	beq	a0,a4,1088c <__sseek+0x2c>
   1087a:	6705                	lui	a4,0x1
   1087c:	8fd9                	or	a5,a5,a4
   1087e:	60a2                	ld	ra,8(sp)
   10880:	e848                	sd	a0,144(s0)
   10882:	00f41823          	sh	a5,16(s0)
   10886:	6402                	ld	s0,0(sp)
   10888:	0141                	addi	sp,sp,16
   1088a:	8082                	ret
   1088c:	777d                	lui	a4,0xfffff
   1088e:	972a                	add	a4,a4,a0
   10890:	8ff9                	and	a5,a5,a4
   10892:	60a2                	ld	ra,8(sp)
   10894:	00f41823          	sh	a5,16(s0)
   10898:	6402                	ld	s0,0(sp)
   1089a:	0141                	addi	sp,sp,16
   1089c:	8082                	ret

000000000001089e <__sclose>:
   1089e:	01259583          	lh	a1,18(a1)
   108a2:	a009                	j	108a4 <_close_r>

00000000000108a4 <_close_r>:
   108a4:	1101                	addi	sp,sp,-32
   108a6:	e822                	sd	s0,16(sp)
   108a8:	e426                	sd	s1,8(sp)
   108aa:	84aa                	mv	s1,a0
   108ac:	852e                	mv	a0,a1
   108ae:	ec06                	sd	ra,24(sp)
   108b0:	2001ac23          	sw	zero,536(gp) # 1bf40 <errno>
   108b4:	5a1070ef          	jal	18654 <_close>
   108b8:	57fd                	li	a5,-1
   108ba:	00f50763          	beq	a0,a5,108c8 <_close_r+0x24>
   108be:	60e2                	ld	ra,24(sp)
   108c0:	6442                	ld	s0,16(sp)
   108c2:	64a2                	ld	s1,8(sp)
   108c4:	6105                	addi	sp,sp,32
   108c6:	8082                	ret
   108c8:	2181a783          	lw	a5,536(gp) # 1bf40 <errno>
   108cc:	dbed                	beqz	a5,108be <_close_r+0x1a>
   108ce:	60e2                	ld	ra,24(sp)
   108d0:	6442                	ld	s0,16(sp)
   108d2:	c09c                	sw	a5,0(s1)
   108d4:	64a2                	ld	s1,8(sp)
   108d6:	6105                	addi	sp,sp,32
   108d8:	8082                	ret

00000000000108da <_reclaim_reent>:
   108da:	1f81b783          	ld	a5,504(gp) # 1bf20 <_impure_ptr>
   108de:	08a78063          	beq	a5,a0,1095e <_reclaim_reent+0x84>
   108e2:	752c                	ld	a1,104(a0)
   108e4:	7179                	addi	sp,sp,-48
   108e6:	ec26                	sd	s1,24(sp)
   108e8:	f406                	sd	ra,40(sp)
   108ea:	f022                	sd	s0,32(sp)
   108ec:	84aa                	mv	s1,a0
   108ee:	c98d                	beqz	a1,10920 <_reclaim_reent+0x46>
   108f0:	e84a                	sd	s2,16(sp)
   108f2:	e44e                	sd	s3,8(sp)
   108f4:	4901                	li	s2,0
   108f6:	20000993          	li	s3,512
   108fa:	012587b3          	add	a5,a1,s2
   108fe:	6380                	ld	s0,0(a5)
   10900:	c801                	beqz	s0,10910 <_reclaim_reent+0x36>
   10902:	85a2                	mv	a1,s0
   10904:	6000                	ld	s0,0(s0)
   10906:	8526                	mv	a0,s1
   10908:	556000ef          	jal	10e5e <_free_r>
   1090c:	f87d                	bnez	s0,10902 <_reclaim_reent+0x28>
   1090e:	74ac                	ld	a1,104(s1)
   10910:	0921                	addi	s2,s2,8
   10912:	ff3914e3          	bne	s2,s3,108fa <_reclaim_reent+0x20>
   10916:	8526                	mv	a0,s1
   10918:	546000ef          	jal	10e5e <_free_r>
   1091c:	6942                	ld	s2,16(sp)
   1091e:	69a2                	ld	s3,8(sp)
   10920:	68ac                	ld	a1,80(s1)
   10922:	c581                	beqz	a1,1092a <_reclaim_reent+0x50>
   10924:	8526                	mv	a0,s1
   10926:	538000ef          	jal	10e5e <_free_r>
   1092a:	70a0                	ld	s0,96(s1)
   1092c:	c419                	beqz	s0,1093a <_reclaim_reent+0x60>
   1092e:	85a2                	mv	a1,s0
   10930:	6000                	ld	s0,0(s0)
   10932:	8526                	mv	a0,s1
   10934:	52a000ef          	jal	10e5e <_free_r>
   10938:	f87d                	bnez	s0,1092e <_reclaim_reent+0x54>
   1093a:	7cac                	ld	a1,120(s1)
   1093c:	c581                	beqz	a1,10944 <_reclaim_reent+0x6a>
   1093e:	8526                	mv	a0,s1
   10940:	51e000ef          	jal	10e5e <_free_r>
   10944:	64bc                	ld	a5,72(s1)
   10946:	c799                	beqz	a5,10954 <_reclaim_reent+0x7a>
   10948:	7402                	ld	s0,32(sp)
   1094a:	70a2                	ld	ra,40(sp)
   1094c:	8526                	mv	a0,s1
   1094e:	64e2                	ld	s1,24(sp)
   10950:	6145                	addi	sp,sp,48
   10952:	8782                	jr	a5
   10954:	70a2                	ld	ra,40(sp)
   10956:	7402                	ld	s0,32(sp)
   10958:	64e2                	ld	s1,24(sp)
   1095a:	6145                	addi	sp,sp,48
   1095c:	8082                	ret
   1095e:	8082                	ret

0000000000010960 <_lseek_r>:
   10960:	1101                	addi	sp,sp,-32
   10962:	87ae                	mv	a5,a1
   10964:	e822                	sd	s0,16(sp)
   10966:	e426                	sd	s1,8(sp)
   10968:	85b2                	mv	a1,a2
   1096a:	84aa                	mv	s1,a0
   1096c:	8636                	mv	a2,a3
   1096e:	853e                	mv	a0,a5
   10970:	ec06                	sd	ra,24(sp)
   10972:	2001ac23          	sw	zero,536(gp) # 1bf40 <errno>
   10976:	5ab070ef          	jal	18720 <_lseek>
   1097a:	57fd                	li	a5,-1
   1097c:	00f50763          	beq	a0,a5,1098a <_lseek_r+0x2a>
   10980:	60e2                	ld	ra,24(sp)
   10982:	6442                	ld	s0,16(sp)
   10984:	64a2                	ld	s1,8(sp)
   10986:	6105                	addi	sp,sp,32
   10988:	8082                	ret
   1098a:	2181a783          	lw	a5,536(gp) # 1bf40 <errno>
   1098e:	dbed                	beqz	a5,10980 <_lseek_r+0x20>
   10990:	60e2                	ld	ra,24(sp)
   10992:	6442                	ld	s0,16(sp)
   10994:	c09c                	sw	a5,0(s1)
   10996:	64a2                	ld	s1,8(sp)
   10998:	6105                	addi	sp,sp,32
   1099a:	8082                	ret

000000000001099c <_read_r>:
   1099c:	1101                	addi	sp,sp,-32
   1099e:	87ae                	mv	a5,a1
   109a0:	e822                	sd	s0,16(sp)
   109a2:	e426                	sd	s1,8(sp)
   109a4:	85b2                	mv	a1,a2
   109a6:	84aa                	mv	s1,a0
   109a8:	8636                	mv	a2,a3
   109aa:	853e                	mv	a0,a5
   109ac:	ec06                	sd	ra,24(sp)
   109ae:	2001ac23          	sw	zero,536(gp) # 1bf40 <errno>
   109b2:	599070ef          	jal	1874a <_read>
   109b6:	57fd                	li	a5,-1
   109b8:	00f50763          	beq	a0,a5,109c6 <_read_r+0x2a>
   109bc:	60e2                	ld	ra,24(sp)
   109be:	6442                	ld	s0,16(sp)
   109c0:	64a2                	ld	s1,8(sp)
   109c2:	6105                	addi	sp,sp,32
   109c4:	8082                	ret
   109c6:	2181a783          	lw	a5,536(gp) # 1bf40 <errno>
   109ca:	dbed                	beqz	a5,109bc <_read_r+0x20>
   109cc:	60e2                	ld	ra,24(sp)
   109ce:	6442                	ld	s0,16(sp)
   109d0:	c09c                	sw	a5,0(s1)
   109d2:	64a2                	ld	s1,8(sp)
   109d4:	6105                	addi	sp,sp,32
   109d6:	8082                	ret

00000000000109d8 <_write_r>:
   109d8:	1101                	addi	sp,sp,-32
   109da:	87ae                	mv	a5,a1
   109dc:	e822                	sd	s0,16(sp)
   109de:	e426                	sd	s1,8(sp)
   109e0:	85b2                	mv	a1,a2
   109e2:	84aa                	mv	s1,a0
   109e4:	8636                	mv	a2,a3
   109e6:	853e                	mv	a0,a5
   109e8:	ec06                	sd	ra,24(sp)
   109ea:	2001ac23          	sw	zero,536(gp) # 1bf40 <errno>
   109ee:	5db070ef          	jal	187c8 <_write>
   109f2:	57fd                	li	a5,-1
   109f4:	00f50763          	beq	a0,a5,10a02 <_write_r+0x2a>
   109f8:	60e2                	ld	ra,24(sp)
   109fa:	6442                	ld	s0,16(sp)
   109fc:	64a2                	ld	s1,8(sp)
   109fe:	6105                	addi	sp,sp,32
   10a00:	8082                	ret
   10a02:	2181a783          	lw	a5,536(gp) # 1bf40 <errno>
   10a06:	dbed                	beqz	a5,109f8 <_write_r+0x20>
   10a08:	60e2                	ld	ra,24(sp)
   10a0a:	6442                	ld	s0,16(sp)
   10a0c:	c09c                	sw	a5,0(s1)
   10a0e:	64a2                	ld	s1,8(sp)
   10a10:	6105                	addi	sp,sp,32
   10a12:	8082                	ret

0000000000010a14 <__libc_init_array>:
   10a14:	1101                	addi	sp,sp,-32
   10a16:	e822                	sd	s0,16(sp)
   10a18:	e04a                	sd	s2,0(sp)
   10a1a:	646d                	lui	s0,0x1b
   10a1c:	696d                	lui	s2,0x1b
   10a1e:	ec06                	sd	ra,24(sp)
   10a20:	e426                	sd	s1,8(sp)
   10a22:	36490913          	addi	s2,s2,868 # 1b364 <__preinit_array_end>
   10a26:	36440413          	addi	s0,s0,868 # 1b364 <__preinit_array_end>
   10a2a:	00890d63          	beq	s2,s0,10a44 <__libc_init_array+0x30>
   10a2e:	40890933          	sub	s2,s2,s0
   10a32:	40395913          	srai	s2,s2,0x3
   10a36:	4481                	li	s1,0
   10a38:	601c                	ld	a5,0(s0)
   10a3a:	0485                	addi	s1,s1,1
   10a3c:	0421                	addi	s0,s0,8
   10a3e:	9782                	jalr	a5
   10a40:	ff24ece3          	bltu	s1,s2,10a38 <__libc_init_array+0x24>
   10a44:	696d                	lui	s2,0x1b
   10a46:	646d                	lui	s0,0x1b
   10a48:	37890913          	addi	s2,s2,888 # 1b378 <__do_global_dtors_aux_fini_array_entry>
   10a4c:	36840413          	addi	s0,s0,872 # 1b368 <__init_array_start>
   10a50:	00890d63          	beq	s2,s0,10a6a <__libc_init_array+0x56>
   10a54:	40890933          	sub	s2,s2,s0
   10a58:	40395913          	srai	s2,s2,0x3
   10a5c:	4481                	li	s1,0
   10a5e:	601c                	ld	a5,0(s0)
   10a60:	0485                	addi	s1,s1,1
   10a62:	0421                	addi	s0,s0,8
   10a64:	9782                	jalr	a5
   10a66:	ff24ece3          	bltu	s1,s2,10a5e <__libc_init_array+0x4a>
   10a6a:	60e2                	ld	ra,24(sp)
   10a6c:	6442                	ld	s0,16(sp)
   10a6e:	64a2                	ld	s1,8(sp)
   10a70:	6902                	ld	s2,0(sp)
   10a72:	6105                	addi	sp,sp,32
   10a74:	8082                	ret
	...

0000000000010a78 <memset>:
   10a78:	47fd                	li	a5,31
   10a7a:	86aa                	mv	a3,a0
   10a7c:	10c7f063          	bgeu	a5,a2,10b7c <memset+0x104>
   10a80:	0076f713          	andi	a4,a3,7
   10a84:	cf19                	beqz	a4,10aa2 <memset+0x2a>
   10a86:	00000297          	auipc	t0,0x0
   10a8a:	00271313          	slli	t1,a4,0x2
   10a8e:	929a                	add	t0,t0,t1
   10a90:	8306                	mv	t1,ra
   10a92:	162280e7          	jalr	354(t0) # 10be8 <memset+0x170>
   10a96:	809a                	mv	ra,t1
   10a98:	1761                	addi	a4,a4,-8 # ffffffffffffeff8 <__BSS_END__+0xfffffffffffe2ad0>
   10a9a:	963a                	add	a2,a2,a4
   10a9c:	8e99                	sub	a3,a3,a4
   10a9e:	0cc7ff63          	bgeu	a5,a2,10b7c <memset+0x104>
   10aa2:	e199                	bnez	a1,10aa8 <memset+0x30>
   10aa4:	a005                	j	10ac4 <memset+0x4c>
   10aa6:	0001                	nop
   10aa8:	0ff5f593          	zext.b	a1,a1
   10aac:	00859293          	slli	t0,a1,0x8
   10ab0:	0055e5b3          	or	a1,a1,t0
   10ab4:	01059293          	slli	t0,a1,0x10
   10ab8:	0055e5b3          	or	a1,a1,t0
   10abc:	02059293          	slli	t0,a1,0x20
   10ac0:	0055e5b3          	or	a1,a1,t0
   10ac4:	ff867293          	andi	t0,a2,-8
   10ac8:	00568333          	add	t1,a3,t0
   10acc:	0f82f293          	andi	t0,t0,248
   10ad0:	02028063          	beqz	t0,10af0 <memset+0x78>
   10ad4:	405002b3          	neg	t0,t0
   10ad8:	10028293          	addi	t0,t0,256
   10adc:	405686b3          	sub	a3,a3,t0
   10ae0:	00000397          	auipc	t2,0x0
   10ae4:	0012d293          	srli	t0,t0,0x1
   10ae8:	9396                	add	t2,t2,t0
   10aea:	01038067          	jr	16(t2) # 10af0 <memset+0x78>
   10aee:	0001                	nop
   10af0:	00b6b023          	sd	a1,0(a3)
   10af4:	00b6b423          	sd	a1,8(a3)
   10af8:	00b6b823          	sd	a1,16(a3)
   10afc:	00b6bc23          	sd	a1,24(a3)
   10b00:	02b6b023          	sd	a1,32(a3)
   10b04:	02b6b423          	sd	a1,40(a3)
   10b08:	02b6b823          	sd	a1,48(a3)
   10b0c:	02b6bc23          	sd	a1,56(a3)
   10b10:	04b6b023          	sd	a1,64(a3)
   10b14:	04b6b423          	sd	a1,72(a3)
   10b18:	04b6b823          	sd	a1,80(a3)
   10b1c:	04b6bc23          	sd	a1,88(a3)
   10b20:	06b6b023          	sd	a1,96(a3)
   10b24:	06b6b423          	sd	a1,104(a3)
   10b28:	06b6b823          	sd	a1,112(a3)
   10b2c:	06b6bc23          	sd	a1,120(a3)
   10b30:	08b6b023          	sd	a1,128(a3)
   10b34:	08b6b423          	sd	a1,136(a3)
   10b38:	08b6b823          	sd	a1,144(a3)
   10b3c:	08b6bc23          	sd	a1,152(a3)
   10b40:	0ab6b023          	sd	a1,160(a3)
   10b44:	0ab6b423          	sd	a1,168(a3)
   10b48:	0ab6b823          	sd	a1,176(a3)
   10b4c:	0ab6bc23          	sd	a1,184(a3)
   10b50:	0cb6b023          	sd	a1,192(a3)
   10b54:	0cb6b423          	sd	a1,200(a3)
   10b58:	0cb6b823          	sd	a1,208(a3)
   10b5c:	0cb6bc23          	sd	a1,216(a3)
   10b60:	0eb6b023          	sd	a1,224(a3)
   10b64:	0eb6b423          	sd	a1,232(a3)
   10b68:	0eb6b823          	sd	a1,240(a3)
   10b6c:	0eb6bc23          	sd	a1,248(a3)
   10b70:	10068693          	addi	a3,a3,256
   10b74:	f666eee3          	bltu	a3,t1,10af0 <memset+0x78>
   10b78:	8a1d                	andi	a2,a2,7
   10b7a:	c659                	beqz	a2,10c08 <memset+0x190>
   10b7c:	00000297          	auipc	t0,0x0
   10b80:	40c78633          	sub	a2,a5,a2
   10b84:	060a                	slli	a2,a2,0x2
   10b86:	92b2                	add	t0,t0,a2
   10b88:	01028067          	jr	16(t0) # 10b8c <memset+0x114>
   10b8c:	00b68f23          	sb	a1,30(a3)
   10b90:	00b68ea3          	sb	a1,29(a3)
   10b94:	00b68e23          	sb	a1,28(a3)
   10b98:	00b68da3          	sb	a1,27(a3)
   10b9c:	00b68d23          	sb	a1,26(a3)
   10ba0:	00b68ca3          	sb	a1,25(a3)
   10ba4:	00b68c23          	sb	a1,24(a3)
   10ba8:	00b68ba3          	sb	a1,23(a3)
   10bac:	00b68b23          	sb	a1,22(a3)
   10bb0:	00b68aa3          	sb	a1,21(a3)
   10bb4:	00b68a23          	sb	a1,20(a3)
   10bb8:	00b689a3          	sb	a1,19(a3)
   10bbc:	00b68923          	sb	a1,18(a3)
   10bc0:	00b688a3          	sb	a1,17(a3)
   10bc4:	00b68823          	sb	a1,16(a3)
   10bc8:	00b687a3          	sb	a1,15(a3)
   10bcc:	00b68723          	sb	a1,14(a3)
   10bd0:	00b686a3          	sb	a1,13(a3)
   10bd4:	00b68623          	sb	a1,12(a3)
   10bd8:	00b685a3          	sb	a1,11(a3)
   10bdc:	00b68523          	sb	a1,10(a3)
   10be0:	00b684a3          	sb	a1,9(a3)
   10be4:	00b68423          	sb	a1,8(a3)
   10be8:	00b683a3          	sb	a1,7(a3)
   10bec:	00b68323          	sb	a1,6(a3)
   10bf0:	00b682a3          	sb	a1,5(a3)
   10bf4:	00b68223          	sb	a1,4(a3)
   10bf8:	00b681a3          	sb	a1,3(a3)
   10bfc:	00b68123          	sb	a1,2(a3)
   10c00:	00b680a3          	sb	a1,1(a3)
   10c04:	00b68023          	sb	a1,0(a3)
   10c08:	8082                	ret

0000000000010c0a <strlen>:
   10c0a:	00757793          	andi	a5,a0,7
   10c0e:	872a                	mv	a4,a0
   10c10:	efb1                	bnez	a5,10c6c <strlen+0x62>
   10c12:	7f7f87b7          	lui	a5,0x7f7f8
   10c16:	f7f78793          	addi	a5,a5,-129 # 7f7f7f7f <__BSS_END__+0x7f7dba57>
   10c1a:	02079693          	slli	a3,a5,0x20
   10c1e:	96be                	add	a3,a3,a5
   10c20:	55fd                	li	a1,-1
   10c22:	6310                	ld	a2,0(a4)
   10c24:	0721                	addi	a4,a4,8
   10c26:	00d677b3          	and	a5,a2,a3
   10c2a:	97b6                	add	a5,a5,a3
   10c2c:	8fd1                	or	a5,a5,a2
   10c2e:	8fd5                	or	a5,a5,a3
   10c30:	feb789e3          	beq	a5,a1,10c22 <strlen+0x18>
   10c34:	ff874783          	lbu	a5,-8(a4)
   10c38:	40a706b3          	sub	a3,a4,a0
   10c3c:	c7a9                	beqz	a5,10c86 <strlen+0x7c>
   10c3e:	ff974783          	lbu	a5,-7(a4)
   10c42:	cf9d                	beqz	a5,10c80 <strlen+0x76>
   10c44:	ffa74783          	lbu	a5,-6(a4)
   10c48:	c7a9                	beqz	a5,10c92 <strlen+0x88>
   10c4a:	ffb74783          	lbu	a5,-5(a4)
   10c4e:	cf9d                	beqz	a5,10c8c <strlen+0x82>
   10c50:	ffc74783          	lbu	a5,-4(a4)
   10c54:	c3b1                	beqz	a5,10c98 <strlen+0x8e>
   10c56:	ffd74783          	lbu	a5,-3(a4)
   10c5a:	c3b1                	beqz	a5,10c9e <strlen+0x94>
   10c5c:	ffe74783          	lbu	a5,-2(a4)
   10c60:	00f03533          	snez	a0,a5
   10c64:	9536                	add	a0,a0,a3
   10c66:	1579                	addi	a0,a0,-2
   10c68:	8082                	ret
   10c6a:	d6c5                	beqz	a3,10c12 <strlen+0x8>
   10c6c:	00074783          	lbu	a5,0(a4)
   10c70:	0705                	addi	a4,a4,1
   10c72:	00777693          	andi	a3,a4,7
   10c76:	fbf5                	bnez	a5,10c6a <strlen+0x60>
   10c78:	8f09                	sub	a4,a4,a0
   10c7a:	fff70513          	addi	a0,a4,-1
   10c7e:	8082                	ret
   10c80:	ff968513          	addi	a0,a3,-7
   10c84:	8082                	ret
   10c86:	ff868513          	addi	a0,a3,-8
   10c8a:	8082                	ret
   10c8c:	ffb68513          	addi	a0,a3,-5
   10c90:	8082                	ret
   10c92:	ffa68513          	addi	a0,a3,-6
   10c96:	8082                	ret
   10c98:	ffc68513          	addi	a0,a3,-4
   10c9c:	8082                	ret
   10c9e:	ffd68513          	addi	a0,a3,-3
   10ca2:	8082                	ret

0000000000010ca4 <__call_exitprocs>:
   10ca4:	715d                	addi	sp,sp,-80
   10ca6:	f052                	sd	s4,32(sp)
   10ca8:	f84a                	sd	s2,48(sp)
   10caa:	2201b903          	ld	s2,544(gp) # 1bf48 <__atexit>
   10cae:	e486                	sd	ra,72(sp)
   10cb0:	06090e63          	beqz	s2,10d2c <__call_exitprocs+0x88>
   10cb4:	f44e                	sd	s3,40(sp)
   10cb6:	ec56                	sd	s5,24(sp)
   10cb8:	e85a                	sd	s6,16(sp)
   10cba:	e45e                	sd	s7,8(sp)
   10cbc:	e0a2                	sd	s0,64(sp)
   10cbe:	fc26                	sd	s1,56(sp)
   10cc0:	e062                	sd	s8,0(sp)
   10cc2:	8b2a                	mv	s6,a0
   10cc4:	8bae                	mv	s7,a1
   10cc6:	59fd                	li	s3,-1
   10cc8:	4a85                	li	s5,1
   10cca:	00892403          	lw	s0,8(s2)
   10cce:	347d                	addiw	s0,s0,-1
   10cd0:	04044763          	bltz	s0,10d1e <__call_exitprocs+0x7a>
   10cd4:	01090493          	addi	s1,s2,16
   10cd8:	00341793          	slli	a5,s0,0x3
   10cdc:	94be                	add	s1,s1,a5
   10cde:	040b9c63          	bnez	s7,10d36 <__call_exitprocs+0x92>
   10ce2:	00892783          	lw	a5,8(s2)
   10ce6:	6094                	ld	a3,0(s1)
   10ce8:	37fd                	addiw	a5,a5,-1
   10cea:	08878863          	beq	a5,s0,10d7a <__call_exitprocs+0xd6>
   10cee:	0004b023          	sd	zero,0(s1)
   10cf2:	c295                	beqz	a3,10d16 <__call_exitprocs+0x72>
   10cf4:	31092783          	lw	a5,784(s2)
   10cf8:	008a973b          	sllw	a4,s5,s0
   10cfc:	00892c03          	lw	s8,8(s2)
   10d00:	8ff9                	and	a5,a5,a4
   10d02:	ebb9                	bnez	a5,10d58 <__call_exitprocs+0xb4>
   10d04:	9682                	jalr	a3
   10d06:	00892703          	lw	a4,8(s2)
   10d0a:	2201b783          	ld	a5,544(gp) # 1bf48 <__atexit>
   10d0e:	07871363          	bne	a4,s8,10d74 <__call_exitprocs+0xd0>
   10d12:	07279163          	bne	a5,s2,10d74 <__call_exitprocs+0xd0>
   10d16:	347d                	addiw	s0,s0,-1
   10d18:	14e1                	addi	s1,s1,-8
   10d1a:	fd3412e3          	bne	s0,s3,10cde <__call_exitprocs+0x3a>
   10d1e:	6406                	ld	s0,64(sp)
   10d20:	74e2                	ld	s1,56(sp)
   10d22:	79a2                	ld	s3,40(sp)
   10d24:	6ae2                	ld	s5,24(sp)
   10d26:	6b42                	ld	s6,16(sp)
   10d28:	6ba2                	ld	s7,8(sp)
   10d2a:	6c02                	ld	s8,0(sp)
   10d2c:	60a6                	ld	ra,72(sp)
   10d2e:	7942                	ld	s2,48(sp)
   10d30:	7a02                	ld	s4,32(sp)
   10d32:	6161                	addi	sp,sp,80
   10d34:	8082                	ret
   10d36:	2004b783          	ld	a5,512(s1)
   10d3a:	fff4071b          	addiw	a4,s0,-1
   10d3e:	fafb82e3          	beq	s7,a5,10ce2 <__call_exitprocs+0x3e>
   10d42:	3479                	addiw	s0,s0,-2
   10d44:	fd370de3          	beq	a4,s3,10d1e <__call_exitprocs+0x7a>
   10d48:	1f84b783          	ld	a5,504(s1)
   10d4c:	03778a63          	beq	a5,s7,10d80 <__call_exitprocs+0xdc>
   10d50:	14c1                	addi	s1,s1,-16
   10d52:	ff3412e3          	bne	s0,s3,10d36 <__call_exitprocs+0x92>
   10d56:	b7e1                	j	10d1e <__call_exitprocs+0x7a>
   10d58:	31492783          	lw	a5,788(s2)
   10d5c:	1004b583          	ld	a1,256(s1)
   10d60:	8f7d                	and	a4,a4,a5
   10d62:	e315                	bnez	a4,10d86 <__call_exitprocs+0xe2>
   10d64:	855a                	mv	a0,s6
   10d66:	9682                	jalr	a3
   10d68:	00892703          	lw	a4,8(s2)
   10d6c:	2201b783          	ld	a5,544(gp) # 1bf48 <__atexit>
   10d70:	fb8701e3          	beq	a4,s8,10d12 <__call_exitprocs+0x6e>
   10d74:	d7cd                	beqz	a5,10d1e <__call_exitprocs+0x7a>
   10d76:	893e                	mv	s2,a5
   10d78:	bf89                	j	10cca <__call_exitprocs+0x26>
   10d7a:	00892423          	sw	s0,8(s2)
   10d7e:	bf95                	j	10cf2 <__call_exitprocs+0x4e>
   10d80:	14e1                	addi	s1,s1,-8
   10d82:	843a                	mv	s0,a4
   10d84:	bfb9                	j	10ce2 <__call_exitprocs+0x3e>
   10d86:	852e                	mv	a0,a1
   10d88:	9682                	jalr	a3
   10d8a:	bfb5                	j	10d06 <__call_exitprocs+0x62>

0000000000010d8c <atexit>:
   10d8c:	85aa                	mv	a1,a0
   10d8e:	4681                	li	a3,0
   10d90:	4601                	li	a2,0
   10d92:	4501                	li	a0,0
   10d94:	2670306f          	j	147fa <__register_exitproc>

0000000000010d98 <_malloc_trim_r>:
   10d98:	7179                	addi	sp,sp,-48
   10d9a:	e84a                	sd	s2,16(sp)
   10d9c:	696d                	lui	s2,0x1b
   10d9e:	f022                	sd	s0,32(sp)
   10da0:	ec26                	sd	s1,24(sp)
   10da2:	e44e                	sd	s3,8(sp)
   10da4:	842e                	mv	s0,a1
   10da6:	f406                	sd	ra,40(sp)
   10da8:	89aa                	mv	s3,a0
   10daa:	4f090913          	addi	s2,s2,1264 # 1b4f0 <__malloc_av_>
   10dae:	133000ef          	jal	116e0 <__malloc_lock>
   10db2:	01093783          	ld	a5,16(s2)
   10db6:	6705                	lui	a4,0x1
   10db8:	6784                	ld	s1,8(a5)
   10dba:	98f1                	andi	s1,s1,-4
   10dbc:	7e048793          	addi	a5,s1,2016
   10dc0:	7ff78793          	addi	a5,a5,2047
   10dc4:	40878433          	sub	s0,a5,s0
   10dc8:	8031                	srli	s0,s0,0xc
   10dca:	147d                	addi	s0,s0,-1
   10dcc:	0432                	slli	s0,s0,0xc
   10dce:	00e44b63          	blt	s0,a4,10de4 <_malloc_trim_r+0x4c>
   10dd2:	4581                	li	a1,0
   10dd4:	854e                	mv	a0,s3
   10dd6:	342030ef          	jal	14118 <_sbrk_r>
   10dda:	01093783          	ld	a5,16(s2)
   10dde:	97a6                	add	a5,a5,s1
   10de0:	00f50d63          	beq	a0,a5,10dfa <_malloc_trim_r+0x62>
   10de4:	854e                	mv	a0,s3
   10de6:	0fd000ef          	jal	116e2 <__malloc_unlock>
   10dea:	70a2                	ld	ra,40(sp)
   10dec:	7402                	ld	s0,32(sp)
   10dee:	64e2                	ld	s1,24(sp)
   10df0:	6942                	ld	s2,16(sp)
   10df2:	69a2                	ld	s3,8(sp)
   10df4:	4501                	li	a0,0
   10df6:	6145                	addi	sp,sp,48
   10df8:	8082                	ret
   10dfa:	408005b3          	neg	a1,s0
   10dfe:	854e                	mv	a0,s3
   10e00:	318030ef          	jal	14118 <_sbrk_r>
   10e04:	57fd                	li	a5,-1
   10e06:	02f50863          	beq	a0,a5,10e36 <_malloc_trim_r+0x9e>
   10e0a:	01093683          	ld	a3,16(s2)
   10e0e:	4981b783          	ld	a5,1176(gp) # 1c1c0 <__malloc_current_mallinfo>
   10e12:	8c81                	sub	s1,s1,s0
   10e14:	0014e493          	ori	s1,s1,1
   10e18:	854e                	mv	a0,s3
   10e1a:	8f81                	sub	a5,a5,s0
   10e1c:	e684                	sd	s1,8(a3)
   10e1e:	48f1bc23          	sd	a5,1176(gp) # 1c1c0 <__malloc_current_mallinfo>
   10e22:	0c1000ef          	jal	116e2 <__malloc_unlock>
   10e26:	70a2                	ld	ra,40(sp)
   10e28:	7402                	ld	s0,32(sp)
   10e2a:	64e2                	ld	s1,24(sp)
   10e2c:	6942                	ld	s2,16(sp)
   10e2e:	69a2                	ld	s3,8(sp)
   10e30:	4505                	li	a0,1
   10e32:	6145                	addi	sp,sp,48
   10e34:	8082                	ret
   10e36:	4581                	li	a1,0
   10e38:	854e                	mv	a0,s3
   10e3a:	2de030ef          	jal	14118 <_sbrk_r>
   10e3e:	01093703          	ld	a4,16(s2)
   10e42:	46fd                	li	a3,31
   10e44:	40e507b3          	sub	a5,a0,a4
   10e48:	f8f6dee3          	bge	a3,a5,10de4 <_malloc_trim_r+0x4c>
   10e4c:	2001b603          	ld	a2,512(gp) # 1bf28 <__malloc_sbrk_base>
   10e50:	0017e793          	ori	a5,a5,1
   10e54:	8d11                	sub	a0,a0,a2
   10e56:	e71c                	sd	a5,8(a4)
   10e58:	48a1bc23          	sd	a0,1176(gp) # 1c1c0 <__malloc_current_mallinfo>
   10e5c:	b761                	j	10de4 <_malloc_trim_r+0x4c>

0000000000010e5e <_free_r>:
   10e5e:	c1e5                	beqz	a1,10f3e <_free_r+0xe0>
   10e60:	1101                	addi	sp,sp,-32
   10e62:	e822                	sd	s0,16(sp)
   10e64:	e42e                	sd	a1,8(sp)
   10e66:	842a                	mv	s0,a0
   10e68:	ec06                	sd	ra,24(sp)
   10e6a:	077000ef          	jal	116e0 <__malloc_lock>
   10e6e:	65a2                	ld	a1,8(sp)
   10e70:	686d                	lui	a6,0x1b
   10e72:	4f080813          	addi	a6,a6,1264 # 1b4f0 <__malloc_av_>
   10e76:	ff85b503          	ld	a0,-8(a1)
   10e7a:	ff058713          	addi	a4,a1,-16
   10e7e:	01083883          	ld	a7,16(a6)
   10e82:	ffe57793          	andi	a5,a0,-2
   10e86:	00f70633          	add	a2,a4,a5
   10e8a:	6614                	ld	a3,8(a2)
   10e8c:	00157313          	andi	t1,a0,1
   10e90:	9af1                	andi	a3,a3,-4
   10e92:	12c88263          	beq	a7,a2,10fb6 <_free_r+0x158>
   10e96:	e614                	sd	a3,8(a2)
   10e98:	00d608b3          	add	a7,a2,a3
   10e9c:	0088b883          	ld	a7,8(a7)
   10ea0:	0018f893          	andi	a7,a7,1
   10ea4:	06031963          	bnez	t1,10f16 <_free_r+0xb8>
   10ea8:	ff05b303          	ld	t1,-16(a1)
   10eac:	65ed                	lui	a1,0x1b
   10eae:	50058593          	addi	a1,a1,1280 # 1b500 <__malloc_av_+0x10>
   10eb2:	40670733          	sub	a4,a4,t1
   10eb6:	6b08                	ld	a0,16(a4)
   10eb8:	979a                	add	a5,a5,t1
   10eba:	0eb50163          	beq	a0,a1,10f9c <_free_r+0x13e>
   10ebe:	01873303          	ld	t1,24(a4) # 1018 <exit-0xf108>
   10ec2:	00653c23          	sd	t1,24(a0)
   10ec6:	00a33823          	sd	a0,16(t1)
   10eca:	12088063          	beqz	a7,10fea <_free_r+0x18c>
   10ece:	0017e693          	ori	a3,a5,1
   10ed2:	e714                	sd	a3,8(a4)
   10ed4:	e21c                	sd	a5,0(a2)
   10ed6:	1ff00693          	li	a3,511
   10eda:	06f6ec63          	bltu	a3,a5,10f52 <_free_r+0xf4>
   10ede:	838d                	srli	a5,a5,0x3
   10ee0:	00179693          	slli	a3,a5,0x1
   10ee4:	2689                	addiw	a3,a3,2
   10ee6:	068e                	slli	a3,a3,0x3
   10ee8:	00883503          	ld	a0,8(a6)
   10eec:	96c2                	add	a3,a3,a6
   10eee:	628c                	ld	a1,0(a3)
   10ef0:	4027d61b          	sraiw	a2,a5,0x2
   10ef4:	4785                	li	a5,1
   10ef6:	00c797b3          	sll	a5,a5,a2
   10efa:	8fc9                	or	a5,a5,a0
   10efc:	ff068613          	addi	a2,a3,-16
   10f00:	eb0c                	sd	a1,16(a4)
   10f02:	ef10                	sd	a2,24(a4)
   10f04:	00f83423          	sd	a5,8(a6)
   10f08:	e298                	sd	a4,0(a3)
   10f0a:	ed98                	sd	a4,24(a1)
   10f0c:	8522                	mv	a0,s0
   10f0e:	6442                	ld	s0,16(sp)
   10f10:	60e2                	ld	ra,24(sp)
   10f12:	6105                	addi	sp,sp,32
   10f14:	a7f9                	j	116e2 <__malloc_unlock>
   10f16:	02089563          	bnez	a7,10f40 <_free_r+0xe2>
   10f1a:	65ed                	lui	a1,0x1b
   10f1c:	97b6                	add	a5,a5,a3
   10f1e:	50058593          	addi	a1,a1,1280 # 1b500 <__malloc_av_+0x10>
   10f22:	6a14                	ld	a3,16(a2)
   10f24:	0017e893          	ori	a7,a5,1
   10f28:	00f70533          	add	a0,a4,a5
   10f2c:	0eb68f63          	beq	a3,a1,1102a <_free_r+0x1cc>
   10f30:	6e10                	ld	a2,24(a2)
   10f32:	ee90                	sd	a2,24(a3)
   10f34:	ea14                	sd	a3,16(a2)
   10f36:	01173423          	sd	a7,8(a4)
   10f3a:	e11c                	sd	a5,0(a0)
   10f3c:	bf69                	j	10ed6 <_free_r+0x78>
   10f3e:	8082                	ret
   10f40:	00156513          	ori	a0,a0,1
   10f44:	fea5bc23          	sd	a0,-8(a1)
   10f48:	e21c                	sd	a5,0(a2)
   10f4a:	1ff00693          	li	a3,511
   10f4e:	f8f6f8e3          	bgeu	a3,a5,10ede <_free_r+0x80>
   10f52:	0097d693          	srli	a3,a5,0x9
   10f56:	4611                	li	a2,4
   10f58:	08d66b63          	bltu	a2,a3,10fee <_free_r+0x190>
   10f5c:	0067d693          	srli	a3,a5,0x6
   10f60:	00169593          	slli	a1,a3,0x1
   10f64:	0725859b          	addiw	a1,a1,114
   10f68:	058e                	slli	a1,a1,0x3
   10f6a:	0386861b          	addiw	a2,a3,56
   10f6e:	95c2                	add	a1,a1,a6
   10f70:	6194                	ld	a3,0(a1)
   10f72:	15c1                	addi	a1,a1,-16
   10f74:	00d59663          	bne	a1,a3,10f80 <_free_r+0x122>
   10f78:	a0d9                	j	1103e <_free_r+0x1e0>
   10f7a:	6a94                	ld	a3,16(a3)
   10f7c:	00d58663          	beq	a1,a3,10f88 <_free_r+0x12a>
   10f80:	6690                	ld	a2,8(a3)
   10f82:	9a71                	andi	a2,a2,-4
   10f84:	fec7ebe3          	bltu	a5,a2,10f7a <_free_r+0x11c>
   10f88:	6e8c                	ld	a1,24(a3)
   10f8a:	ef0c                	sd	a1,24(a4)
   10f8c:	eb14                	sd	a3,16(a4)
   10f8e:	8522                	mv	a0,s0
   10f90:	6442                	ld	s0,16(sp)
   10f92:	60e2                	ld	ra,24(sp)
   10f94:	e998                	sd	a4,16(a1)
   10f96:	ee98                	sd	a4,24(a3)
   10f98:	6105                	addi	sp,sp,32
   10f9a:	a7a1                	j	116e2 <__malloc_unlock>
   10f9c:	06089a63          	bnez	a7,11010 <_free_r+0x1b2>
   10fa0:	6e0c                	ld	a1,24(a2)
   10fa2:	6a10                	ld	a2,16(a2)
   10fa4:	96be                	add	a3,a3,a5
   10fa6:	0016e793          	ori	a5,a3,1
   10faa:	ee0c                	sd	a1,24(a2)
   10fac:	e990                	sd	a2,16(a1)
   10fae:	e71c                	sd	a5,8(a4)
   10fb0:	9736                	add	a4,a4,a3
   10fb2:	e314                	sd	a3,0(a4)
   10fb4:	bfa1                	j	10f0c <_free_r+0xae>
   10fb6:	96be                	add	a3,a3,a5
   10fb8:	00031a63          	bnez	t1,10fcc <_free_r+0x16e>
   10fbc:	ff05b783          	ld	a5,-16(a1)
   10fc0:	8f1d                	sub	a4,a4,a5
   10fc2:	6b10                	ld	a2,16(a4)
   10fc4:	96be                	add	a3,a3,a5
   10fc6:	6f1c                	ld	a5,24(a4)
   10fc8:	ee1c                	sd	a5,24(a2)
   10fca:	eb90                	sd	a2,16(a5)
   10fcc:	0016e613          	ori	a2,a3,1
   10fd0:	2081b783          	ld	a5,520(gp) # 1bf30 <__malloc_trim_threshold>
   10fd4:	e710                	sd	a2,8(a4)
   10fd6:	00e83823          	sd	a4,16(a6)
   10fda:	f2f6e9e3          	bltu	a3,a5,10f0c <_free_r+0xae>
   10fde:	2381b583          	ld	a1,568(gp) # 1bf60 <__malloc_top_pad>
   10fe2:	8522                	mv	a0,s0
   10fe4:	db5ff0ef          	jal	10d98 <_malloc_trim_r>
   10fe8:	b715                	j	10f0c <_free_r+0xae>
   10fea:	97b6                	add	a5,a5,a3
   10fec:	bf1d                	j	10f22 <_free_r+0xc4>
   10fee:	4651                	li	a2,20
   10ff0:	02d67563          	bgeu	a2,a3,1101a <_free_r+0x1bc>
   10ff4:	05400613          	li	a2,84
   10ff8:	04d66e63          	bltu	a2,a3,11054 <_free_r+0x1f6>
   10ffc:	00c7d693          	srli	a3,a5,0xc
   11000:	00169593          	slli	a1,a3,0x1
   11004:	0de5859b          	addiw	a1,a1,222
   11008:	058e                	slli	a1,a1,0x3
   1100a:	06e6861b          	addiw	a2,a3,110
   1100e:	b785                	j	10f6e <_free_r+0x110>
   11010:	0017e693          	ori	a3,a5,1
   11014:	e714                	sd	a3,8(a4)
   11016:	e21c                	sd	a5,0(a2)
   11018:	bdd5                	j	10f0c <_free_r+0xae>
   1101a:	00169593          	slli	a1,a3,0x1
   1101e:	0b85859b          	addiw	a1,a1,184
   11022:	058e                	slli	a1,a1,0x3
   11024:	05b6861b          	addiw	a2,a3,91
   11028:	b799                	j	10f6e <_free_r+0x110>
   1102a:	02e83423          	sd	a4,40(a6)
   1102e:	02e83023          	sd	a4,32(a6)
   11032:	ef0c                	sd	a1,24(a4)
   11034:	eb0c                	sd	a1,16(a4)
   11036:	01173423          	sd	a7,8(a4)
   1103a:	e11c                	sd	a5,0(a0)
   1103c:	bdc1                	j	10f0c <_free_r+0xae>
   1103e:	00883503          	ld	a0,8(a6)
   11042:	4026561b          	sraiw	a2,a2,0x2
   11046:	4785                	li	a5,1
   11048:	00c797b3          	sll	a5,a5,a2
   1104c:	8fc9                	or	a5,a5,a0
   1104e:	00f83423          	sd	a5,8(a6)
   11052:	bf25                	j	10f8a <_free_r+0x12c>
   11054:	15400613          	li	a2,340
   11058:	00d66c63          	bltu	a2,a3,11070 <_free_r+0x212>
   1105c:	00f7d693          	srli	a3,a5,0xf
   11060:	00169593          	slli	a1,a3,0x1
   11064:	0f05859b          	addiw	a1,a1,240
   11068:	058e                	slli	a1,a1,0x3
   1106a:	0776861b          	addiw	a2,a3,119
   1106e:	b701                	j	10f6e <_free_r+0x110>
   11070:	55400513          	li	a0,1364
   11074:	7f000593          	li	a1,2032
   11078:	07e00613          	li	a2,126
   1107c:	eed569e3          	bltu	a0,a3,10f6e <_free_r+0x110>
   11080:	0127d693          	srli	a3,a5,0x12
   11084:	00169593          	slli	a1,a3,0x1
   11088:	0fa5859b          	addiw	a1,a1,250
   1108c:	058e                	slli	a1,a1,0x3
   1108e:	07c6861b          	addiw	a2,a3,124
   11092:	bdf1                	j	10f6e <_free_r+0x110>

0000000000011094 <_malloc_r>:
   11094:	711d                	addi	sp,sp,-96
   11096:	e8a2                	sd	s0,80(sp)
   11098:	ec86                	sd	ra,88(sp)
   1109a:	01758793          	addi	a5,a1,23
   1109e:	02e00713          	li	a4,46
   110a2:	842a                	mv	s0,a0
   110a4:	04f76c63          	bltu	a4,a5,110fc <_malloc_r+0x68>
   110a8:	02000693          	li	a3,32
   110ac:	18b6ea63          	bltu	a3,a1,11240 <_malloc_r+0x1ac>
   110b0:	630000ef          	jal	116e0 <__malloc_lock>
   110b4:	02000693          	li	a3,32
   110b8:	05000713          	li	a4,80
   110bc:	4891                	li	a7,4
   110be:	686d                	lui	a6,0x1b
   110c0:	4f080813          	addi	a6,a6,1264 # 1b4f0 <__malloc_av_>
   110c4:	9742                	add	a4,a4,a6
   110c6:	671c                	ld	a5,8(a4)
   110c8:	ff070613          	addi	a2,a4,-16
   110cc:	34c78063          	beq	a5,a2,1140c <_malloc_r+0x378>
   110d0:	6798                	ld	a4,8(a5)
   110d2:	6f90                	ld	a2,24(a5)
   110d4:	6b8c                	ld	a1,16(a5)
   110d6:	9b71                	andi	a4,a4,-4
   110d8:	973e                	add	a4,a4,a5
   110da:	6714                	ld	a3,8(a4)
   110dc:	ed90                	sd	a2,24(a1)
   110de:	e43e                	sd	a5,8(sp)
   110e0:	ea0c                	sd	a1,16(a2)
   110e2:	0016e693          	ori	a3,a3,1
   110e6:	8522                	mv	a0,s0
   110e8:	e714                	sd	a3,8(a4)
   110ea:	5f8000ef          	jal	116e2 <__malloc_unlock>
   110ee:	67a2                	ld	a5,8(sp)
   110f0:	60e6                	ld	ra,88(sp)
   110f2:	6446                	ld	s0,80(sp)
   110f4:	01078513          	addi	a0,a5,16
   110f8:	6125                	addi	sp,sp,96
   110fa:	8082                	ret
   110fc:	ff07f693          	andi	a3,a5,-16
   11100:	00b6b5b3          	sltu	a1,a3,a1
   11104:	83fd                	srli	a5,a5,0x1f
   11106:	8fcd                	or	a5,a5,a1
   11108:	12079c63          	bnez	a5,11240 <_malloc_r+0x1ac>
   1110c:	e436                	sd	a3,8(sp)
   1110e:	5d2000ef          	jal	116e0 <__malloc_lock>
   11112:	66a2                	ld	a3,8(sp)
   11114:	1f700793          	li	a5,503
   11118:	5ad7fd63          	bgeu	a5,a3,116d2 <_malloc_r+0x63e>
   1111c:	0096d893          	srli	a7,a3,0x9
   11120:	4791                	li	a5,4
   11122:	1317f663          	bgeu	a5,a7,1124e <_malloc_r+0x1ba>
   11126:	47d1                	li	a5,20
   11128:	3317e963          	bltu	a5,a7,1145a <_malloc_r+0x3c6>
   1112c:	05c88e1b          	addiw	t3,a7,92
   11130:	001e151b          	slliw	a0,t3,0x1
   11134:	05b8889b          	addiw	a7,a7,91
   11138:	050e                	slli	a0,a0,0x3
   1113a:	686d                	lui	a6,0x1b
   1113c:	4f080813          	addi	a6,a6,1264 # 1b4f0 <__malloc_av_>
   11140:	9542                	add	a0,a0,a6
   11142:	651c                	ld	a5,8(a0)
   11144:	1541                	addi	a0,a0,-16
   11146:	28f50e63          	beq	a0,a5,113e2 <_malloc_r+0x34e>
   1114a:	437d                	li	t1,31
   1114c:	a039                	j	1115a <_malloc_r+0xc6>
   1114e:	6f8c                	ld	a1,24(a5)
   11150:	28065b63          	bgez	a2,113e6 <_malloc_r+0x352>
   11154:	28b50763          	beq	a0,a1,113e2 <_malloc_r+0x34e>
   11158:	87ae                	mv	a5,a1
   1115a:	6798                	ld	a4,8(a5)
   1115c:	9b71                	andi	a4,a4,-4
   1115e:	40d70633          	sub	a2,a4,a3
   11162:	fec356e3          	bge	t1,a2,1114e <_malloc_r+0xba>
   11166:	02083783          	ld	a5,32(a6)
   1116a:	6e6d                	lui	t3,0x1b
   1116c:	500e0e13          	addi	t3,t3,1280 # 1b500 <__malloc_av_+0x10>
   11170:	27c78663          	beq	a5,t3,113dc <_malloc_r+0x348>
   11174:	6788                	ld	a0,8(a5)
   11176:	467d                	li	a2,31
   11178:	9971                	andi	a0,a0,-4
   1117a:	40d50733          	sub	a4,a0,a3
   1117e:	36e64363          	blt	a2,a4,114e4 <_malloc_r+0x450>
   11182:	03c83423          	sd	t3,40(a6)
   11186:	03c83023          	sd	t3,32(a6)
   1118a:	32075f63          	bgez	a4,114c8 <_malloc_r+0x434>
   1118e:	1ff00713          	li	a4,511
   11192:	00883303          	ld	t1,8(a6)
   11196:	28a76063          	bltu	a4,a0,11416 <_malloc_r+0x382>
   1119a:	810d                	srli	a0,a0,0x3
   1119c:	00151713          	slli	a4,a0,0x1
   111a0:	2709                	addiw	a4,a4,2
   111a2:	070e                	slli	a4,a4,0x3
   111a4:	9742                	add	a4,a4,a6
   111a6:	630c                	ld	a1,0(a4)
   111a8:	4025551b          	sraiw	a0,a0,0x2
   111ac:	4605                	li	a2,1
   111ae:	00a61633          	sll	a2,a2,a0
   111b2:	00c36333          	or	t1,t1,a2
   111b6:	ff070613          	addi	a2,a4,-16
   111ba:	eb8c                	sd	a1,16(a5)
   111bc:	ef90                	sd	a2,24(a5)
   111be:	00683423          	sd	t1,8(a6)
   111c2:	e31c                	sd	a5,0(a4)
   111c4:	ed9c                	sd	a5,24(a1)
   111c6:	4028d79b          	sraiw	a5,a7,0x2
   111ca:	4505                	li	a0,1
   111cc:	00f51533          	sll	a0,a0,a5
   111d0:	08a36963          	bltu	t1,a0,11262 <_malloc_r+0x1ce>
   111d4:	006577b3          	and	a5,a0,t1
   111d8:	ef89                	bnez	a5,111f2 <_malloc_r+0x15e>
   111da:	0506                	slli	a0,a0,0x1
   111dc:	ffc8f893          	andi	a7,a7,-4
   111e0:	006577b3          	and	a5,a0,t1
   111e4:	2891                	addiw	a7,a7,4
   111e6:	e791                	bnez	a5,111f2 <_malloc_r+0x15e>
   111e8:	0506                	slli	a0,a0,0x1
   111ea:	006577b3          	and	a5,a0,t1
   111ee:	2891                	addiw	a7,a7,4
   111f0:	dfe5                	beqz	a5,111e8 <_malloc_r+0x154>
   111f2:	4efd                	li	t4,31
   111f4:	00189f13          	slli	t5,a7,0x1
   111f8:	2f09                	addiw	t5,t5,2
   111fa:	1f79                	addi	t5,t5,-2
   111fc:	0f0e                	slli	t5,t5,0x3
   111fe:	9f42                	add	t5,t5,a6
   11200:	837a                	mv	t1,t5
   11202:	01833703          	ld	a4,24(t1)
   11206:	8fc6                	mv	t6,a7
   11208:	26e30b63          	beq	t1,a4,1147e <_malloc_r+0x3ea>
   1120c:	6710                	ld	a2,8(a4)
   1120e:	87ba                	mv	a5,a4
   11210:	6f18                	ld	a4,24(a4)
   11212:	9a71                	andi	a2,a2,-4
   11214:	40d605b3          	sub	a1,a2,a3
   11218:	26becb63          	blt	t4,a1,1148e <_malloc_r+0x3fa>
   1121c:	fe05c6e3          	bltz	a1,11208 <_malloc_r+0x174>
   11220:	963e                	add	a2,a2,a5
   11222:	6614                	ld	a3,8(a2)
   11224:	6b8c                	ld	a1,16(a5)
   11226:	8522                	mv	a0,s0
   11228:	0016e693          	ori	a3,a3,1
   1122c:	e614                	sd	a3,8(a2)
   1122e:	ed98                	sd	a4,24(a1)
   11230:	eb0c                	sd	a1,16(a4)
   11232:	e43e                	sd	a5,8(sp)
   11234:	4ae000ef          	jal	116e2 <__malloc_unlock>
   11238:	67a2                	ld	a5,8(sp)
   1123a:	01078513          	addi	a0,a5,16
   1123e:	a021                	j	11246 <_malloc_r+0x1b2>
   11240:	47b1                	li	a5,12
   11242:	c01c                	sw	a5,0(s0)
   11244:	4501                	li	a0,0
   11246:	60e6                	ld	ra,88(sp)
   11248:	6446                	ld	s0,80(sp)
   1124a:	6125                	addi	sp,sp,96
   1124c:	8082                	ret
   1124e:	0066d893          	srli	a7,a3,0x6
   11252:	03988e1b          	addiw	t3,a7,57
   11256:	001e151b          	slliw	a0,t3,0x1
   1125a:	0388889b          	addiw	a7,a7,56
   1125e:	050e                	slli	a0,a0,0x3
   11260:	bde9                	j	1113a <_malloc_r+0xa6>
   11262:	01083783          	ld	a5,16(a6)
   11266:	6790                	ld	a2,8(a5)
   11268:	9a71                	andi	a2,a2,-4
   1126a:	40d60733          	sub	a4,a2,a3
   1126e:	02072513          	slti	a0,a4,32
   11272:	00d635b3          	sltu	a1,a2,a3
   11276:	8dc9                	or	a1,a1,a0
   11278:	12058e63          	beqz	a1,113b4 <_malloc_r+0x320>
   1127c:	2381b883          	ld	a7,568(gp) # 1bf60 <__malloc_top_pad>
   11280:	2001b583          	ld	a1,512(gp) # 1bf28 <__malloc_sbrk_base>
   11284:	577d                	li	a4,-1
   11286:	98b6                	add	a7,a7,a3
   11288:	30e58c63          	beq	a1,a4,115a0 <_malloc_r+0x50c>
   1128c:	6705                	lui	a4,0x1
   1128e:	077d                	addi	a4,a4,31 # 101f <exit-0xf101>
   11290:	98ba                	add	a7,a7,a4
   11292:	777d                	lui	a4,0xfffff
   11294:	00e8f8b3          	and	a7,a7,a4
   11298:	85c6                	mv	a1,a7
   1129a:	8522                	mv	a0,s0
   1129c:	e842                	sd	a6,16(sp)
   1129e:	e436                	sd	a3,8(sp)
   112a0:	f43e                	sd	a5,40(sp)
   112a2:	f032                	sd	a2,32(sp)
   112a4:	ec46                	sd	a7,24(sp)
   112a6:	673020ef          	jal	14118 <_sbrk_r>
   112aa:	577d                	li	a4,-1
   112ac:	66a2                	ld	a3,8(sp)
   112ae:	6842                	ld	a6,16(sp)
   112b0:	832a                	mv	t1,a0
   112b2:	0ee50463          	beq	a0,a4,1139a <_malloc_r+0x306>
   112b6:	7602                	ld	a2,32(sp)
   112b8:	77a2                	ld	a5,40(sp)
   112ba:	68e2                	ld	a7,24(sp)
   112bc:	00c785b3          	add	a1,a5,a2
   112c0:	26b56663          	bltu	a0,a1,1152c <_malloc_r+0x498>
   112c4:	49818e93          	addi	t4,gp,1176 # 1c1c0 <__malloc_current_mallinfo>
   112c8:	000eb703          	ld	a4,0(t4)
   112cc:	9746                	add	a4,a4,a7
   112ce:	00eeb023          	sd	a4,0(t4)
   112d2:	36a58363          	beq	a1,a0,11638 <_malloc_r+0x5a4>
   112d6:	2001bf03          	ld	t5,512(gp) # 1bf28 <__malloc_sbrk_base>
   112da:	557d                	li	a0,-1
   112dc:	36af0a63          	beq	t5,a0,11650 <_malloc_r+0x5bc>
   112e0:	40b305b3          	sub	a1,t1,a1
   112e4:	972e                	add	a4,a4,a1
   112e6:	00eeb023          	sd	a4,0(t4)
   112ea:	00f37e13          	andi	t3,t1,15
   112ee:	2c0e0663          	beqz	t3,115ba <_malloc_r+0x526>
   112f2:	ff037313          	andi	t1,t1,-16
   112f6:	6705                	lui	a4,0x1
   112f8:	0341                	addi	t1,t1,16
   112fa:	0741                	addi	a4,a4,16 # 1010 <exit-0xf110>
   112fc:	989a                	add	a7,a7,t1
   112fe:	41c70733          	sub	a4,a4,t3
   11302:	41170733          	sub	a4,a4,a7
   11306:	1752                	slli	a4,a4,0x34
   11308:	03475593          	srli	a1,a4,0x34
   1130c:	8522                	mv	a0,s0
   1130e:	e0f6                	sd	t4,64(sp)
   11310:	fc42                	sd	a6,56(sp)
   11312:	f836                	sd	a3,48(sp)
   11314:	f43e                	sd	a5,40(sp)
   11316:	f032                	sd	a2,32(sp)
   11318:	ec1a                	sd	t1,24(sp)
   1131a:	e872                	sd	t3,16(sp)
   1131c:	e446                	sd	a7,8(sp)
   1131e:	e4ae                	sd	a1,72(sp)
   11320:	5f9020ef          	jal	14118 <_sbrk_r>
   11324:	577d                	li	a4,-1
   11326:	68a2                	ld	a7,8(sp)
   11328:	6e42                	ld	t3,16(sp)
   1132a:	6362                	ld	t1,24(sp)
   1132c:	7602                	ld	a2,32(sp)
   1132e:	77a2                	ld	a5,40(sp)
   11330:	76c2                	ld	a3,48(sp)
   11332:	7862                	ld	a6,56(sp)
   11334:	6e86                	ld	t4,64(sp)
   11336:	34e50563          	beq	a0,a4,11680 <_malloc_r+0x5ec>
   1133a:	65a6                	ld	a1,72(sp)
   1133c:	40650533          	sub	a0,a0,t1
   11340:	00b508b3          	add	a7,a0,a1
   11344:	000eb703          	ld	a4,0(t4)
   11348:	00683823          	sd	t1,16(a6)
   1134c:	0018e893          	ori	a7,a7,1
   11350:	972e                	add	a4,a4,a1
   11352:	01133423          	sd	a7,8(t1)
   11356:	00eeb023          	sd	a4,0(t4)
   1135a:	03078463          	beq	a5,a6,11382 <_malloc_r+0x2ee>
   1135e:	457d                	li	a0,31
   11360:	22c57963          	bgeu	a0,a2,11592 <_malloc_r+0x4fe>
   11364:	678c                	ld	a1,8(a5)
   11366:	1621                	addi	a2,a2,-24 # 1fe8 <exit-0xe138>
   11368:	9a41                	andi	a2,a2,-16
   1136a:	8985                	andi	a1,a1,1
   1136c:	8dd1                	or	a1,a1,a2
   1136e:	e78c                	sd	a1,8(a5)
   11370:	48a5                	li	a7,9
   11372:	00c785b3          	add	a1,a5,a2
   11376:	0115b423          	sd	a7,8(a1)
   1137a:	0115b823          	sd	a7,16(a1)
   1137e:	30c56763          	bltu	a0,a2,1168c <_malloc_r+0x5f8>
   11382:	2301b603          	ld	a2,560(gp) # 1bf58 <__malloc_max_sbrked_mem>
   11386:	00e67463          	bgeu	a2,a4,1138e <_malloc_r+0x2fa>
   1138a:	22e1b823          	sd	a4,560(gp) # 1bf58 <__malloc_max_sbrked_mem>
   1138e:	2281b603          	ld	a2,552(gp) # 1bf50 <__malloc_max_total_mem>
   11392:	00e67463          	bgeu	a2,a4,1139a <_malloc_r+0x306>
   11396:	22e1b423          	sd	a4,552(gp) # 1bf50 <__malloc_max_total_mem>
   1139a:	01083783          	ld	a5,16(a6)
   1139e:	6790                	ld	a2,8(a5)
   113a0:	9a71                	andi	a2,a2,-4
   113a2:	40d60733          	sub	a4,a2,a3
   113a6:	02072593          	slti	a1,a4,32
   113aa:	00d63633          	sltu	a2,a2,a3
   113ae:	8e4d                	or	a2,a2,a1
   113b0:	1e061463          	bnez	a2,11598 <_malloc_r+0x504>
   113b4:	0016e613          	ori	a2,a3,1
   113b8:	e790                	sd	a2,8(a5)
   113ba:	96be                	add	a3,a3,a5
   113bc:	e43e                	sd	a5,8(sp)
   113be:	00176713          	ori	a4,a4,1
   113c2:	00d83823          	sd	a3,16(a6)
   113c6:	8522                	mv	a0,s0
   113c8:	e698                	sd	a4,8(a3)
   113ca:	318000ef          	jal	116e2 <__malloc_unlock>
   113ce:	67a2                	ld	a5,8(sp)
   113d0:	60e6                	ld	ra,88(sp)
   113d2:	6446                	ld	s0,80(sp)
   113d4:	01078513          	addi	a0,a5,16
   113d8:	6125                	addi	sp,sp,96
   113da:	8082                	ret
   113dc:	00883303          	ld	t1,8(a6)
   113e0:	b3dd                	j	111c6 <_malloc_r+0x132>
   113e2:	88f2                	mv	a7,t3
   113e4:	b349                	j	11166 <_malloc_r+0xd2>
   113e6:	6b90                	ld	a2,16(a5)
   113e8:	973e                	add	a4,a4,a5
   113ea:	6714                	ld	a3,8(a4)
   113ec:	ee0c                	sd	a1,24(a2)
   113ee:	e43e                	sd	a5,8(sp)
   113f0:	0016e693          	ori	a3,a3,1
   113f4:	e990                	sd	a2,16(a1)
   113f6:	8522                	mv	a0,s0
   113f8:	e714                	sd	a3,8(a4)
   113fa:	2e8000ef          	jal	116e2 <__malloc_unlock>
   113fe:	67a2                	ld	a5,8(sp)
   11400:	60e6                	ld	ra,88(sp)
   11402:	6446                	ld	s0,80(sp)
   11404:	01078513          	addi	a0,a5,16
   11408:	6125                	addi	sp,sp,96
   1140a:	8082                	ret
   1140c:	6f1c                	ld	a5,24(a4)
   1140e:	2889                	addiw	a7,a7,2
   11410:	d4f70be3          	beq	a4,a5,11166 <_malloc_r+0xd2>
   11414:	b975                	j	110d0 <_malloc_r+0x3c>
   11416:	00955713          	srli	a4,a0,0x9
   1141a:	4611                	li	a2,4
   1141c:	0ee67e63          	bgeu	a2,a4,11518 <_malloc_r+0x484>
   11420:	4651                	li	a2,20
   11422:	1ce66f63          	bltu	a2,a4,11600 <_malloc_r+0x56c>
   11426:	00171593          	slli	a1,a4,0x1
   1142a:	0b85859b          	addiw	a1,a1,184
   1142e:	058e                	slli	a1,a1,0x3
   11430:	05b7061b          	addiw	a2,a4,91
   11434:	95c2                	add	a1,a1,a6
   11436:	6198                	ld	a4,0(a1)
   11438:	15c1                	addi	a1,a1,-16
   1143a:	00e59663          	bne	a1,a4,11446 <_malloc_r+0x3b2>
   1143e:	a2a5                	j	115a6 <_malloc_r+0x512>
   11440:	6b18                	ld	a4,16(a4)
   11442:	00e58663          	beq	a1,a4,1144e <_malloc_r+0x3ba>
   11446:	6710                	ld	a2,8(a4)
   11448:	9a71                	andi	a2,a2,-4
   1144a:	fec56be3          	bltu	a0,a2,11440 <_malloc_r+0x3ac>
   1144e:	6f0c                	ld	a1,24(a4)
   11450:	ef8c                	sd	a1,24(a5)
   11452:	eb98                	sd	a4,16(a5)
   11454:	e99c                	sd	a5,16(a1)
   11456:	ef1c                	sd	a5,24(a4)
   11458:	b3bd                	j	111c6 <_malloc_r+0x132>
   1145a:	05400793          	li	a5,84
   1145e:	0f17f163          	bgeu	a5,a7,11540 <_malloc_r+0x4ac>
   11462:	15400793          	li	a5,340
   11466:	1b17eb63          	bltu	a5,a7,1161c <_malloc_r+0x588>
   1146a:	00f6d893          	srli	a7,a3,0xf
   1146e:	07888e1b          	addiw	t3,a7,120
   11472:	001e151b          	slliw	a0,t3,0x1
   11476:	0778889b          	addiw	a7,a7,119
   1147a:	050e                	slli	a0,a0,0x3
   1147c:	b97d                	j	1113a <_malloc_r+0xa6>
   1147e:	2f85                	addiw	t6,t6,1
   11480:	003ff793          	andi	a5,t6,3
   11484:	0341                	addi	t1,t1,16
   11486:	cfe1                	beqz	a5,1155e <_malloc_r+0x4ca>
   11488:	01833703          	ld	a4,24(t1)
   1148c:	bbb5                	j	11208 <_malloc_r+0x174>
   1148e:	6b88                	ld	a0,16(a5)
   11490:	0016e893          	ori	a7,a3,1
   11494:	0117b423          	sd	a7,8(a5)
   11498:	ed18                	sd	a4,24(a0)
   1149a:	eb08                	sd	a0,16(a4)
   1149c:	96be                	add	a3,a3,a5
   1149e:	02d83423          	sd	a3,40(a6)
   114a2:	02d83023          	sd	a3,32(a6)
   114a6:	0015e713          	ori	a4,a1,1
   114aa:	963e                	add	a2,a2,a5
   114ac:	01c6bc23          	sd	t3,24(a3)
   114b0:	01c6b823          	sd	t3,16(a3)
   114b4:	e698                	sd	a4,8(a3)
   114b6:	8522                	mv	a0,s0
   114b8:	e20c                	sd	a1,0(a2)
   114ba:	e43e                	sd	a5,8(sp)
   114bc:	226000ef          	jal	116e2 <__malloc_unlock>
   114c0:	67a2                	ld	a5,8(sp)
   114c2:	01078513          	addi	a0,a5,16
   114c6:	b341                	j	11246 <_malloc_r+0x1b2>
   114c8:	00a786b3          	add	a3,a5,a0
   114cc:	6698                	ld	a4,8(a3)
   114ce:	e43e                	sd	a5,8(sp)
   114d0:	8522                	mv	a0,s0
   114d2:	00176713          	ori	a4,a4,1
   114d6:	e698                	sd	a4,8(a3)
   114d8:	20a000ef          	jal	116e2 <__malloc_unlock>
   114dc:	67a2                	ld	a5,8(sp)
   114de:	01078513          	addi	a0,a5,16
   114e2:	b395                	j	11246 <_malloc_r+0x1b2>
   114e4:	0016e613          	ori	a2,a3,1
   114e8:	e790                	sd	a2,8(a5)
   114ea:	96be                	add	a3,a3,a5
   114ec:	02d83423          	sd	a3,40(a6)
   114f0:	02d83023          	sd	a3,32(a6)
   114f4:	00176593          	ori	a1,a4,1
   114f8:	00a78633          	add	a2,a5,a0
   114fc:	01c6bc23          	sd	t3,24(a3)
   11500:	01c6b823          	sd	t3,16(a3)
   11504:	e68c                	sd	a1,8(a3)
   11506:	8522                	mv	a0,s0
   11508:	e218                	sd	a4,0(a2)
   1150a:	e43e                	sd	a5,8(sp)
   1150c:	1d6000ef          	jal	116e2 <__malloc_unlock>
   11510:	67a2                	ld	a5,8(sp)
   11512:	01078513          	addi	a0,a5,16
   11516:	bb05                	j	11246 <_malloc_r+0x1b2>
   11518:	00655713          	srli	a4,a0,0x6
   1151c:	00171593          	slli	a1,a4,0x1
   11520:	0725859b          	addiw	a1,a1,114
   11524:	058e                	slli	a1,a1,0x3
   11526:	0387061b          	addiw	a2,a4,56
   1152a:	b729                	j	11434 <_malloc_r+0x3a0>
   1152c:	e70797e3          	bne	a5,a6,1139a <_malloc_r+0x306>
   11530:	49818e93          	addi	t4,gp,1176 # 1c1c0 <__malloc_current_mallinfo>
   11534:	000eb703          	ld	a4,0(t4)
   11538:	9746                	add	a4,a4,a7
   1153a:	00eeb023          	sd	a4,0(t4)
   1153e:	bb61                	j	112d6 <_malloc_r+0x242>
   11540:	00c6d893          	srli	a7,a3,0xc
   11544:	06f88e1b          	addiw	t3,a7,111
   11548:	001e151b          	slliw	a0,t3,0x1
   1154c:	06e8889b          	addiw	a7,a7,110
   11550:	050e                	slli	a0,a0,0x3
   11552:	b6e5                	j	1113a <_malloc_r+0xa6>
   11554:	010f3783          	ld	a5,16(t5)
   11558:	38fd                	addiw	a7,a7,-1
   1155a:	17e79963          	bne	a5,t5,116cc <_malloc_r+0x638>
   1155e:	0038f793          	andi	a5,a7,3
   11562:	1f41                	addi	t5,t5,-16
   11564:	fbe5                	bnez	a5,11554 <_malloc_r+0x4c0>
   11566:	00883703          	ld	a4,8(a6)
   1156a:	fff54793          	not	a5,a0
   1156e:	8ff9                	and	a5,a5,a4
   11570:	00f83423          	sd	a5,8(a6)
   11574:	0506                	slli	a0,a0,0x1
   11576:	cea7e6e3          	bltu	a5,a0,11262 <_malloc_r+0x1ce>
   1157a:	ce0504e3          	beqz	a0,11262 <_malloc_r+0x1ce>
   1157e:	00f57733          	and	a4,a0,a5
   11582:	e711                	bnez	a4,1158e <_malloc_r+0x4fa>
   11584:	0506                	slli	a0,a0,0x1
   11586:	00f57733          	and	a4,a0,a5
   1158a:	2f91                	addiw	t6,t6,4
   1158c:	df65                	beqz	a4,11584 <_malloc_r+0x4f0>
   1158e:	88fe                	mv	a7,t6
   11590:	b195                	j	111f4 <_malloc_r+0x160>
   11592:	4785                	li	a5,1
   11594:	00f33423          	sd	a5,8(t1)
   11598:	8522                	mv	a0,s0
   1159a:	148000ef          	jal	116e2 <__malloc_unlock>
   1159e:	b15d                	j	11244 <_malloc_r+0x1b0>
   115a0:	02088893          	addi	a7,a7,32
   115a4:	b9d5                	j	11298 <_malloc_r+0x204>
   115a6:	4026561b          	sraiw	a2,a2,0x2
   115aa:	4505                	li	a0,1
   115ac:	00c51633          	sll	a2,a0,a2
   115b0:	00c36333          	or	t1,t1,a2
   115b4:	00683423          	sd	t1,8(a6)
   115b8:	bd61                	j	11450 <_malloc_r+0x3bc>
   115ba:	01130733          	add	a4,t1,a7
   115be:	40e00733          	neg	a4,a4
   115c2:	1752                	slli	a4,a4,0x34
   115c4:	03475593          	srli	a1,a4,0x34
   115c8:	8522                	mv	a0,s0
   115ca:	fc76                	sd	t4,56(sp)
   115cc:	f842                	sd	a6,48(sp)
   115ce:	f436                	sd	a3,40(sp)
   115d0:	f03e                	sd	a5,32(sp)
   115d2:	ec32                	sd	a2,24(sp)
   115d4:	e846                	sd	a7,16(sp)
   115d6:	e41a                	sd	t1,8(sp)
   115d8:	e0ae                	sd	a1,64(sp)
   115da:	33f020ef          	jal	14118 <_sbrk_r>
   115de:	577d                	li	a4,-1
   115e0:	6322                	ld	t1,8(sp)
   115e2:	68c2                	ld	a7,16(sp)
   115e4:	6662                	ld	a2,24(sp)
   115e6:	7782                	ld	a5,32(sp)
   115e8:	76a2                	ld	a3,40(sp)
   115ea:	7842                	ld	a6,48(sp)
   115ec:	7ee2                	ld	t4,56(sp)
   115ee:	4581                	li	a1,0
   115f0:	d4e50ae3          	beq	a0,a4,11344 <_malloc_r+0x2b0>
   115f4:	6586                	ld	a1,64(sp)
   115f6:	40650533          	sub	a0,a0,t1
   115fa:	00b508b3          	add	a7,a0,a1
   115fe:	b399                	j	11344 <_malloc_r+0x2b0>
   11600:	05400613          	li	a2,84
   11604:	04e66963          	bltu	a2,a4,11656 <_malloc_r+0x5c2>
   11608:	00c55713          	srli	a4,a0,0xc
   1160c:	00171593          	slli	a1,a4,0x1
   11610:	0de5859b          	addiw	a1,a1,222
   11614:	058e                	slli	a1,a1,0x3
   11616:	06e7061b          	addiw	a2,a4,110
   1161a:	bd29                	j	11434 <_malloc_r+0x3a0>
   1161c:	55400793          	li	a5,1364
   11620:	0517e963          	bltu	a5,a7,11672 <_malloc_r+0x5de>
   11624:	0126d893          	srli	a7,a3,0x12
   11628:	07d88e1b          	addiw	t3,a7,125
   1162c:	001e151b          	slliw	a0,t3,0x1
   11630:	07c8889b          	addiw	a7,a7,124
   11634:	050e                	slli	a0,a0,0x3
   11636:	b611                	j	1113a <_malloc_r+0xa6>
   11638:	03459513          	slli	a0,a1,0x34
   1163c:	c8051de3          	bnez	a0,112d6 <_malloc_r+0x242>
   11640:	01083583          	ld	a1,16(a6)
   11644:	011607b3          	add	a5,a2,a7
   11648:	0017e793          	ori	a5,a5,1
   1164c:	e59c                	sd	a5,8(a1)
   1164e:	bb15                	j	11382 <_malloc_r+0x2ee>
   11650:	2061b023          	sd	t1,512(gp) # 1bf28 <__malloc_sbrk_base>
   11654:	b959                	j	112ea <_malloc_r+0x256>
   11656:	15400613          	li	a2,340
   1165a:	04e66763          	bltu	a2,a4,116a8 <_malloc_r+0x614>
   1165e:	00f55713          	srli	a4,a0,0xf
   11662:	00171593          	slli	a1,a4,0x1
   11666:	0f05859b          	addiw	a1,a1,240
   1166a:	058e                	slli	a1,a1,0x3
   1166c:	0777061b          	addiw	a2,a4,119
   11670:	b3d1                	j	11434 <_malloc_r+0x3a0>
   11672:	7f000513          	li	a0,2032
   11676:	07f00e13          	li	t3,127
   1167a:	07e00893          	li	a7,126
   1167e:	bc75                	j	1113a <_malloc_r+0xa6>
   11680:	1e41                	addi	t3,t3,-16
   11682:	98f2                	add	a7,a7,t3
   11684:	406888b3          	sub	a7,a7,t1
   11688:	4581                	li	a1,0
   1168a:	b96d                	j	11344 <_malloc_r+0x2b0>
   1168c:	01078593          	addi	a1,a5,16
   11690:	8522                	mv	a0,s0
   11692:	ec76                	sd	t4,24(sp)
   11694:	e842                	sd	a6,16(sp)
   11696:	e436                	sd	a3,8(sp)
   11698:	fc6ff0ef          	jal	10e5e <_free_r>
   1169c:	6ee2                	ld	t4,24(sp)
   1169e:	6842                	ld	a6,16(sp)
   116a0:	66a2                	ld	a3,8(sp)
   116a2:	000eb703          	ld	a4,0(t4)
   116a6:	b9f1                	j	11382 <_malloc_r+0x2ee>
   116a8:	55400e93          	li	t4,1364
   116ac:	7f000593          	li	a1,2032
   116b0:	07e00613          	li	a2,126
   116b4:	d8eee0e3          	bltu	t4,a4,11434 <_malloc_r+0x3a0>
   116b8:	01255713          	srli	a4,a0,0x12
   116bc:	00171593          	slli	a1,a4,0x1
   116c0:	0fa5859b          	addiw	a1,a1,250
   116c4:	058e                	slli	a1,a1,0x3
   116c6:	07c7061b          	addiw	a2,a4,124
   116ca:	b3ad                	j	11434 <_malloc_r+0x3a0>
   116cc:	00883783          	ld	a5,8(a6)
   116d0:	b555                	j	11574 <_malloc_r+0x4e0>
   116d2:	0036d893          	srli	a7,a3,0x3
   116d6:	00189713          	slli	a4,a7,0x1
   116da:	2709                	addiw	a4,a4,2
   116dc:	070e                	slli	a4,a4,0x3
   116de:	b2c5                	j	110be <_malloc_r+0x2a>

00000000000116e0 <__malloc_lock>:
   116e0:	8082                	ret

00000000000116e2 <__malloc_unlock>:
   116e2:	8082                	ret

00000000000116e4 <_vfprintf_r>:
   116e4:	db010113          	addi	sp,sp,-592
   116e8:	24113423          	sd	ra,584(sp)
   116ec:	24813023          	sd	s0,576(sp)
   116f0:	22913c23          	sd	s1,568(sp)
   116f4:	21613823          	sd	s6,528(sp)
   116f8:	ec36                	sd	a3,24(sp)
   116fa:	8b32                	mv	s6,a2
   116fc:	84ae                	mv	s1,a1
   116fe:	842a                	mv	s0,a0
   11700:	e02a                	sd	a0,0(sp)
   11702:	20b020ef          	jal	1410c <_localeconv_r>
   11706:	611c                	ld	a5,0(a0)
   11708:	853e                	mv	a0,a5
   1170a:	ecbe                	sd	a5,88(sp)
   1170c:	cfeff0ef          	jal	10c0a <strlen>
   11710:	e8aa                	sd	a0,80(sp)
   11712:	e982                	sd	zero,208(sp)
   11714:	ed82                	sd	zero,216(sp)
   11716:	c409                	beqz	s0,11720 <_vfprintf_r+0x3c>
   11718:	643c                	ld	a5,72(s0)
   1171a:	e399                	bnez	a5,11720 <_vfprintf_r+0x3c>
   1171c:	35c0106f          	j	12a78 <_vfprintf_r+0x1394>
   11720:	01049783          	lh	a5,16(s1)
   11724:	0ac4a703          	lw	a4,172(s1)
   11728:	6609                	lui	a2,0x2
   1172a:	03279693          	slli	a3,a5,0x32
   1172e:	2606c663          	bltz	a3,1199a <_vfprintf_r+0x2b6>
   11732:	76f9                	lui	a3,0xffffe
   11734:	8fd1                	or	a5,a5,a2
   11736:	16fd                	addi	a3,a3,-1 # ffffffffffffdfff <__BSS_END__+0xfffffffffffe1ad7>
   11738:	8f75                	and	a4,a4,a3
   1173a:	00f49823          	sh	a5,16(s1)
   1173e:	0107979b          	slliw	a5,a5,0x10
   11742:	4107d79b          	sraiw	a5,a5,0x10
   11746:	0ae4a623          	sw	a4,172(s1)
   1174a:	0087f713          	andi	a4,a5,8
   1174e:	20070263          	beqz	a4,11952 <_vfprintf_r+0x26e>
   11752:	6c98                	ld	a4,24(s1)
   11754:	1e070f63          	beqz	a4,11952 <_vfprintf_r+0x26e>
   11758:	8be9                	andi	a5,a5,26
   1175a:	4729                	li	a4,10
   1175c:	20e78663          	beq	a5,a4,11968 <_vfprintf_r+0x284>
   11760:	67e9                	lui	a5,0x1a
   11762:	23313423          	sd	s3,552(sp)
   11766:	23413023          	sd	s4,544(sp)
   1176a:	16010993          	addi	s3,sp,352
   1176e:	6a69                	lui	s4,0x1a
   11770:	cc878793          	addi	a5,a5,-824 # 19cc8 <__clzdi2+0x262>
   11774:	21513c23          	sd	s5,536(sp)
   11778:	fbea                	sd	s10,496(sp)
   1177a:	23213823          	sd	s2,560(sp)
   1177e:	21713423          	sd	s7,520(sp)
   11782:	21813023          	sd	s8,512(sp)
   11786:	ffe6                	sd	s9,504(sp)
   11788:	f7ee                	sd	s11,488(sp)
   1178a:	f982                	sd	zero,240(sp)
   1178c:	d582                	sw	zero,232(sp)
   1178e:	f1ce                	sd	s3,224(sp)
   11790:	8d4e                	mv	s10,s3
   11792:	f43e                	sd	a5,40(sp)
   11794:	e38a0a13          	addi	s4,s4,-456 # 19e38 <zeroes.0>
   11798:	f802                	sd	zero,48(sp)
   1179a:	f482                	sd	zero,104(sp)
   1179c:	fc82                	sd	zero,120(sp)
   1179e:	e502                	sd	zero,136(sp)
   117a0:	f882                	sd	zero,112(sp)
   117a2:	e802                	sd	zero,16(sp)
   117a4:	4441                	li	s0,16
   117a6:	8ada                	mv	s5,s6
   117a8:	e426                	sd	s1,8(sp)
   117aa:	000ac683          	lbu	a3,0(s5)
   117ae:	8b56                	mv	s6,s5
   117b0:	fdb68713          	addi	a4,a3,-37
   117b4:	00e03733          	snez	a4,a4
   117b8:	00d037b3          	snez	a5,a3
   117bc:	8ff9                	and	a5,a5,a4
   117be:	c3b1                	beqz	a5,11802 <_vfprintf_r+0x11e>
   117c0:	001b4683          	lbu	a3,1(s6)
   117c4:	0b05                	addi	s6,s6,1
   117c6:	fdb68713          	addi	a4,a3,-37
   117ca:	00e03733          	snez	a4,a4
   117ce:	00d037b3          	snez	a5,a3
   117d2:	8ff9                	and	a5,a5,a4
   117d4:	f7f5                	bnez	a5,117c0 <_vfprintf_r+0xdc>
   117d6:	415b0bbb          	subw	s7,s6,s5
   117da:	020b8463          	beqz	s7,11802 <_vfprintf_r+0x11e>
   117de:	774e                	ld	a4,240(sp)
   117e0:	57ae                	lw	a5,232(sp)
   117e2:	015d3023          	sd	s5,0(s10)
   117e6:	975e                	add	a4,a4,s7
   117e8:	2785                	addiw	a5,a5,1
   117ea:	017d3423          	sd	s7,8(s10)
   117ee:	f9ba                	sd	a4,240(sp)
   117f0:	d5be                	sw	a5,232(sp)
   117f2:	471d                	li	a4,7
   117f4:	0d41                	addi	s10,s10,16
   117f6:	18f74663          	blt	a4,a5,11982 <_vfprintf_r+0x29e>
   117fa:	67c2                	ld	a5,16(sp)
   117fc:	017787bb          	addw	a5,a5,s7
   11800:	e83e                	sd	a5,16(sp)
   11802:	e299                	bnez	a3,11808 <_vfprintf_r+0x124>
   11804:	2f20106f          	j	12af6 <_vfprintf_r+0x1412>
   11808:	001b4303          	lbu	t1,1(s6)
   1180c:	001b0a93          	addi	s5,s6,1
   11810:	0a0103a3          	sb	zero,167(sp)
   11814:	5b7d                	li	s6,-1
   11816:	4481                	li	s1,0
   11818:	4901                	li	s2,0
   1181a:	05a00b93          	li	s7,90
   1181e:	0a85                	addi	s5,s5,1
   11820:	00030d9b          	sext.w	s11,t1
   11824:	fe0d879b          	addiw	a5,s11,-32
   11828:	04fbe263          	bltu	s7,a5,1186c <_vfprintf_r+0x188>
   1182c:	02079713          	slli	a4,a5,0x20
   11830:	01e75793          	srli	a5,a4,0x1e
   11834:	7722                	ld	a4,40(sp)
   11836:	97ba                	add	a5,a5,a4
   11838:	439c                	lw	a5,0(a5)
   1183a:	8782                	jr	a5
   1183c:	4481                	li	s1,0
   1183e:	46a5                	li	a3,9
   11840:	0024979b          	slliw	a5,s1,0x2
   11844:	0a85                	addi	s5,s5,1
   11846:	9cbd                	addw	s1,s1,a5
   11848:	fffac783          	lbu	a5,-1(s5)
   1184c:	fd0d8d9b          	addiw	s11,s11,-48
   11850:	0014949b          	slliw	s1,s1,0x1
   11854:	fd07871b          	addiw	a4,a5,-48
   11858:	009d84bb          	addw	s1,s11,s1
   1185c:	00078d9b          	sext.w	s11,a5
   11860:	fee6f0e3          	bgeu	a3,a4,11840 <_vfprintf_r+0x15c>
   11864:	fe0d879b          	addiw	a5,s11,-32
   11868:	fcfbf2e3          	bgeu	s7,a5,1182c <_vfprintf_r+0x148>
   1186c:	000d9463          	bnez	s11,11874 <_vfprintf_r+0x190>
   11870:	2860106f          	j	12af6 <_vfprintf_r+0x1412>
   11874:	4c85                	li	s9,1
   11876:	0fb10c23          	sb	s11,248(sp)
   1187a:	0a0103a3          	sb	zero,167(sp)
   1187e:	8be6                	mv	s7,s9
   11880:	f002                	sd	zero,32(sp)
   11882:	4b01                	li	s6,0
   11884:	e082                	sd	zero,64(sp)
   11886:	e482                	sd	zero,72(sp)
   11888:	fc02                	sd	zero,56(sp)
   1188a:	0f810813          	addi	a6,sp,248
   1188e:	77ce                	ld	a5,240(sp)
   11890:	08497c13          	andi	s8,s2,132
   11894:	86be                	mv	a3,a5
   11896:	560c0d63          	beqz	s8,11e10 <_vfprintf_r+0x72c>
   1189a:	0a714703          	lbu	a4,167(sp)
   1189e:	c331                	beqz	a4,118e2 <_vfprintf_r+0x1fe>
   118a0:	572e                	lw	a4,232(sp)
   118a2:	4681                	li	a3,0
   118a4:	0a710613          	addi	a2,sp,167
   118a8:	00cd3023          	sd	a2,0(s10)
   118ac:	0785                	addi	a5,a5,1
   118ae:	4605                	li	a2,1
   118b0:	2705                	addiw	a4,a4,1
   118b2:	00cd3423          	sd	a2,8(s10)
   118b6:	f9be                	sd	a5,240(sp)
   118b8:	d5ba                	sw	a4,232(sp)
   118ba:	461d                	li	a2,7
   118bc:	0d41                	addi	s10,s10,16
   118be:	3ae64d63          	blt	a2,a4,11c78 <_vfprintf_r+0x594>
   118c2:	c285                	beqz	a3,118e2 <_vfprintf_r+0x1fe>
   118c4:	572e                	lw	a4,232(sp)
   118c6:	1134                	addi	a3,sp,168
   118c8:	00dd3023          	sd	a3,0(s10)
   118cc:	0789                	addi	a5,a5,2
   118ce:	4689                	li	a3,2
   118d0:	2705                	addiw	a4,a4,1
   118d2:	00dd3423          	sd	a3,8(s10)
   118d6:	f9be                	sd	a5,240(sp)
   118d8:	d5ba                	sw	a4,232(sp)
   118da:	469d                	li	a3,7
   118dc:	0d41                	addi	s10,s10,16
   118de:	34e6c0e3          	blt	a3,a4,1241e <_vfprintf_r+0xd3a>
   118e2:	08000713          	li	a4,128
   118e6:	22ec0be3          	beq	s8,a4,1231c <_vfprintf_r+0xc38>
   118ea:	419b0b3b          	subw	s6,s6,s9
   118ee:	53604d63          	bgtz	s6,11e28 <_vfprintf_r+0x744>
   118f2:	10097713          	andi	a4,s2,256
   118f6:	5c071463          	bnez	a4,11ebe <_vfprintf_r+0x7da>
   118fa:	572e                	lw	a4,232(sp)
   118fc:	97e6                	add	a5,a5,s9
   118fe:	f9be                	sd	a5,240(sp)
   11900:	2705                	addiw	a4,a4,1
   11902:	010d3023          	sd	a6,0(s10)
   11906:	019d3423          	sd	s9,8(s10)
   1190a:	469d                	li	a3,7
   1190c:	d5ba                	sw	a4,232(sp)
   1190e:	42e6c063          	blt	a3,a4,11d2e <_vfprintf_r+0x64a>
   11912:	0d41                	addi	s10,s10,16
   11914:	00497f13          	andi	t5,s2,4
   11918:	000f0663          	beqz	t5,11924 <_vfprintf_r+0x240>
   1191c:	41748b3b          	subw	s6,s1,s7
   11920:	31604be3          	bgtz	s6,12436 <_vfprintf_r+0xd52>
   11924:	8726                	mv	a4,s1
   11926:	0174d363          	bge	s1,s7,1192c <_vfprintf_r+0x248>
   1192a:	875e                	mv	a4,s7
   1192c:	66c2                	ld	a3,16(sp)
   1192e:	9f35                	addw	a4,a4,a3
   11930:	e83a                	sd	a4,16(sp)
   11932:	280797e3          	bnez	a5,123c0 <_vfprintf_r+0xcdc>
   11936:	7782                	ld	a5,32(sp)
   11938:	d582                	sw	zero,232(sp)
   1193a:	c789                	beqz	a5,11944 <_vfprintf_r+0x260>
   1193c:	7582                	ld	a1,32(sp)
   1193e:	6502                	ld	a0,0(sp)
   11940:	d1eff0ef          	jal	10e5e <_free_r>
   11944:	8d4e                	mv	s10,s3
   11946:	b595                	j	117aa <_vfprintf_r+0xc6>
   11948:	000ac303          	lbu	t1,0(s5)
   1194c:	01096913          	ori	s2,s2,16
   11950:	b5f9                	j	1181e <_vfprintf_r+0x13a>
   11952:	6502                	ld	a0,0(sp)
   11954:	85a6                	mv	a1,s1
   11956:	640020ef          	jal	13f96 <__swsetup_r>
   1195a:	e521                	bnez	a0,119a2 <_vfprintf_r+0x2be>
   1195c:	01049783          	lh	a5,16(s1)
   11960:	4729                	li	a4,10
   11962:	8be9                	andi	a5,a5,26
   11964:	dee79ee3          	bne	a5,a4,11760 <_vfprintf_r+0x7c>
   11968:	01249783          	lh	a5,18(s1)
   1196c:	de07cae3          	bltz	a5,11760 <_vfprintf_r+0x7c>
   11970:	66e2                	ld	a3,24(sp)
   11972:	6502                	ld	a0,0(sp)
   11974:	865a                	mv	a2,s6
   11976:	85a6                	mv	a1,s1
   11978:	4db010ef          	jal	13652 <__sbprintf>
   1197c:	e82a                	sd	a0,16(sp)
   1197e:	2890006f          	j	12406 <_vfprintf_r+0xd22>
   11982:	65a2                	ld	a1,8(sp)
   11984:	6502                	ld	a0,0(sp)
   11986:	1190                	addi	a2,sp,224
   11988:	55d010ef          	jal	136e4 <__sprint_r>
   1198c:	c119                	beqz	a0,11992 <_vfprintf_r+0x2ae>
   1198e:	2c70106f          	j	13454 <_vfprintf_r+0x1d70>
   11992:	000b4683          	lbu	a3,0(s6)
   11996:	8d4e                	mv	s10,s3
   11998:	b58d                	j	117fa <_vfprintf_r+0x116>
   1199a:	03271693          	slli	a3,a4,0x32
   1199e:	da06d6e3          	bgez	a3,1174a <_vfprintf_r+0x66>
   119a2:	57fd                	li	a5,-1
   119a4:	e83e                	sd	a5,16(sp)
   119a6:	2610006f          	j	12406 <_vfprintf_r+0xd22>
   119aa:	00897793          	andi	a5,s2,8
   119ae:	600793e3          	bnez	a5,127b4 <_vfprintf_r+0x10d0>
   119b2:	6be2                	ld	s7,24(sp)
   119b4:	000bb507          	fld	fa0,0(s7)
   119b8:	7ed070ef          	jal	199a4 <__extenddftf2>
   119bc:	008b8793          	addi	a5,s7,8
   119c0:	ec3e                	sd	a5,24(sp)
   119c2:	e9aa                	sd	a0,208(sp)
   119c4:	0988                	addi	a0,sp,208
   119c6:	edae                	sd	a1,216(sp)
   119c8:	000030ef          	jal	149c8 <_ldcheck>
   119cc:	d92a                	sw	a0,176(sp)
   119ce:	4789                	li	a5,2
   119d0:	00f51463          	bne	a0,a5,119d8 <_vfprintf_r+0x2f4>
   119d4:	0f20106f          	j	12ac6 <_vfprintf_r+0x13e2>
   119d8:	4785                	li	a5,1
   119da:	00f51463          	bne	a0,a5,119e2 <_vfprintf_r+0x2fe>
   119de:	1f40106f          	j	12bd2 <_vfprintf_r+0x14ee>
   119e2:	fdfdfb93          	andi	s7,s11,-33
   119e6:	04100793          	li	a5,65
   119ea:	00fb8463          	beq	s7,a5,119f2 <_vfprintf_r+0x30e>
   119ee:	21c0106f          	j	12c0a <_vfprintf_r+0x1526>
   119f2:	03000793          	li	a5,48
   119f6:	0af10423          	sb	a5,168(sp)
   119fa:	06100713          	li	a4,97
   119fe:	05800793          	li	a5,88
   11a02:	00ed9463          	bne	s11,a4,11a0a <_vfprintf_r+0x326>
   11a06:	62a0106f          	j	13030 <_vfprintf_r+0x194c>
   11a0a:	0af104a3          	sb	a5,169(sp)
   11a0e:	06300793          	li	a5,99
   11a12:	0167d463          	bge	a5,s6,11a1a <_vfprintf_r+0x336>
   11a16:	5e00106f          	j	12ff6 <_vfprintf_r+0x1912>
   11a1a:	65ee                	ld	a1,216(sp)
   11a1c:	654e                	ld	a0,208(sp)
   11a1e:	0005d463          	bgez	a1,11a26 <_vfprintf_r+0x342>
   11a22:	1750106f          	j	13396 <_vfprintf_r+0x1cb2>
   11a26:	f082                	sd	zero,96(sp)
   11a28:	f002                	sd	zero,32(sp)
   11a2a:	0f810813          	addi	a6,sp,248
   11a2e:	1910                	addi	a2,sp,176
   11a30:	f842                	sd	a6,48(sp)
   11a32:	52d020ef          	jal	1475e <frexpl>
   11a36:	00fff6b7          	lui	a3,0xfff
   11a3a:	169a                	slli	a3,a3,0x26
   11a3c:	4601                	li	a2,0
   11a3e:	014070ef          	jal	18a52 <__multf3>
   11a42:	4601                	li	a2,0
   11a44:	4681                	li	a3,0
   11a46:	8caa                	mv	s9,a0
   11a48:	f4ae                	sd	a1,104(sp)
   11a4a:	603060ef          	jal	1884c <__eqtf2>
   11a4e:	7842                	ld	a6,48(sp)
   11a50:	00296913          	ori	s2,s2,2
   11a54:	e119                	bnez	a0,11a5a <_vfprintf_r+0x376>
   11a56:	4785                	li	a5,1
   11a58:	d93e                	sw	a5,176(sp)
   11a5a:	6769                	lui	a4,0x1a
   11a5c:	b8870713          	addi	a4,a4,-1144 # 19b88 <__clzdi2+0x122>
   11a60:	06100793          	li	a5,97
   11a64:	f83a                	sd	a4,48(sp)
   11a66:	00fd9663          	bne	s11,a5,11a72 <_vfprintf_r+0x38e>
   11a6a:	67e9                	lui	a5,0x1a
   11a6c:	b7078793          	addi	a5,a5,-1168 # 19b70 <__clzdi2+0x10a>
   11a70:	f83e                	sd	a5,48(sp)
   11a72:	fc26                	sd	s1,56(sp)
   11a74:	e4ca                	sd	s2,72(sp)
   11a76:	8c56                	mv	s8,s5
   11a78:	7942                	ld	s2,48(sp)
   11a7a:	74a6                	ld	s1,104(sp)
   11a7c:	e0c2                	sd	a6,64(sp)
   11a7e:	8ac2                	mv	s5,a6
   11a80:	a819                	j	11a96 <_vfprintf_r+0x3b2>
   11a82:	4601                	li	a2,0
   11a84:	4681                	li	a3,0
   11a86:	fffb0b9b          	addiw	s7,s6,-1
   11a8a:	5c3060ef          	jal	1884c <__eqtf2>
   11a8e:	e119                	bnez	a0,11a94 <_vfprintf_r+0x3b0>
   11a90:	22d0106f          	j	134bc <_vfprintf_r+0x1dd8>
   11a94:	8b5e                	mv	s6,s7
   11a96:	040036b7          	lui	a3,0x4003
   11a9a:	1692                	slli	a3,a3,0x24
   11a9c:	4601                	li	a2,0
   11a9e:	8566                	mv	a0,s9
   11aa0:	85a6                	mv	a1,s1
   11aa2:	7b1060ef          	jal	18a52 <__multf3>
   11aa6:	84ae                	mv	s1,a1
   11aa8:	8caa                	mv	s9,a0
   11aaa:	617070ef          	jal	198c0 <__fixtfsi>
   11aae:	00050b9b          	sext.w	s7,a0
   11ab2:	855e                	mv	a0,s7
   11ab4:	69f070ef          	jal	19952 <__floatsitf>
   11ab8:	86ae                	mv	a3,a1
   11aba:	862a                	mv	a2,a0
   11abc:	85a6                	mv	a1,s1
   11abe:	8566                	mv	a0,s9
   11ac0:	5a4070ef          	jal	19064 <__subtf3>
   11ac4:	01790733          	add	a4,s2,s7
   11ac8:	00074683          	lbu	a3,0(a4)
   11acc:	8756                	mv	a4,s5
   11ace:	8caa                	mv	s9,a0
   11ad0:	00da8023          	sb	a3,0(s5)
   11ad4:	0a85                	addi	s5,s5,1
   11ad6:	84ae                	mv	s1,a1
   11ad8:	fa0b15e3          	bnez	s6,11a82 <_vfprintf_r+0x39e>
   11adc:	6806                	ld	a6,64(sp)
   11ade:	01fff6b7          	lui	a3,0x1fff
   11ae2:	87e2                	mv	a5,s8
   11ae4:	1696                	slli	a3,a3,0x25
   11ae6:	4601                	li	a2,0
   11ae8:	f4c2                	sd	a6,104(sp)
   11aea:	e0ba                	sd	a4,64(sp)
   11aec:	8c5e                	mv	s8,s7
   11aee:	8b2e                	mv	s6,a1
   11af0:	8bd6                	mv	s7,s5
   11af2:	8abe                	mv	s5,a5
   11af4:	5f3060ef          	jal	188e6 <__getf2>
   11af8:	6926                	ld	s2,72(sp)
   11afa:	74e2                	ld	s1,56(sp)
   11afc:	6706                	ld	a4,64(sp)
   11afe:	7826                	ld	a6,104(sp)
   11b00:	02a04163          	bgtz	a0,11b22 <_vfprintf_r+0x43e>
   11b04:	01fff6b7          	lui	a3,0x1fff
   11b08:	8566                	mv	a0,s9
   11b0a:	85da                	mv	a1,s6
   11b0c:	1696                	slli	a3,a3,0x25
   11b0e:	4601                	li	a2,0
   11b10:	fc42                	sd	a6,56(sp)
   11b12:	53b060ef          	jal	1884c <__eqtf2>
   11b16:	7862                	ld	a6,56(sp)
   11b18:	e531                	bnez	a0,11b64 <_vfprintf_r+0x480>
   11b1a:	001c7793          	andi	a5,s8,1
   11b1e:	6706                	ld	a4,64(sp)
   11b20:	c3b1                	beqz	a5,11b64 <_vfprintf_r+0x480>
   11b22:	77c2                	ld	a5,48(sp)
   11b24:	e5ba                	sd	a4,200(sp)
   11b26:	fffbc683          	lbu	a3,-1(s7)
   11b2a:	00f7c603          	lbu	a2,15(a5)
   11b2e:	87de                	mv	a5,s7
   11b30:	00d61e63          	bne	a2,a3,11b4c <_vfprintf_r+0x468>
   11b34:	03000593          	li	a1,48
   11b38:	feb78fa3          	sb	a1,-1(a5)
   11b3c:	67ae                	ld	a5,200(sp)
   11b3e:	fff78713          	addi	a4,a5,-1
   11b42:	e5ba                	sd	a4,200(sp)
   11b44:	fff7c683          	lbu	a3,-1(a5)
   11b48:	fec688e3          	beq	a3,a2,11b38 <_vfprintf_r+0x454>
   11b4c:	0016861b          	addiw	a2,a3,1 # 1fff001 <__BSS_END__+0x1fe2ad9>
   11b50:	03900593          	li	a1,57
   11b54:	0ff67613          	zext.b	a2,a2
   11b58:	00b69463          	bne	a3,a1,11b60 <_vfprintf_r+0x47c>
   11b5c:	5120106f          	j	1306e <_vfprintf_r+0x198a>
   11b60:	fec78fa3          	sb	a2,-1(a5)
   11b64:	56ca                	lw	a3,176(sp)
   11b66:	00fd879b          	addiw	a5,s11,15
   11b6a:	0af10c23          	sb	a5,184(sp)
   11b6e:	410b873b          	subw	a4,s7,a6
   11b72:	fff6879b          	addiw	a5,a3,-1
   11b76:	d93e                	sw	a5,176(sp)
   11b78:	f83a                	sd	a4,48(sp)
   11b7a:	0007d463          	bgez	a5,11b82 <_vfprintf_r+0x49e>
   11b7e:	4ba0106f          	j	13038 <_vfprintf_r+0x1954>
   11b82:	02b00713          	li	a4,43
   11b86:	0ae10ca3          	sb	a4,185(sp)
   11b8a:	4725                	li	a4,9
   11b8c:	00f74463          	blt	a4,a5,11b94 <_vfprintf_r+0x4b0>
   11b90:	4be0106f          	j	1304e <_vfprintf_r+0x196a>
   11b94:	0c710f93          	addi	t6,sp,199
   11b98:	666668b7          	lui	a7,0x66666
   11b9c:	85fe                	mv	a1,t6
   11b9e:	66788893          	addi	a7,a7,1639 # 66666667 <__BSS_END__+0x6664a13f>
   11ba2:	06300293          	li	t0,99
   11ba6:	03178733          	mul	a4,a5,a7
   11baa:	41f7d69b          	sraiw	a3,a5,0x1f
   11bae:	853e                	mv	a0,a5
   11bb0:	862e                	mv	a2,a1
   11bb2:	15fd                	addi	a1,a1,-1
   11bb4:	9709                	srai	a4,a4,0x22
   11bb6:	9f15                	subw	a4,a4,a3
   11bb8:	0027169b          	slliw	a3,a4,0x2
   11bbc:	9eb9                	addw	a3,a3,a4
   11bbe:	0016969b          	slliw	a3,a3,0x1
   11bc2:	9f95                	subw	a5,a5,a3
   11bc4:	0307879b          	addiw	a5,a5,48
   11bc8:	fef60fa3          	sb	a5,-1(a2) # 1fff <exit-0xe121>
   11bcc:	87ba                	mv	a5,a4
   11bce:	fca2cce3          	blt	t0,a0,11ba6 <_vfprintf_r+0x4c2>
   11bd2:	0307079b          	addiw	a5,a4,48
   11bd6:	fef58fa3          	sb	a5,-1(a1)
   11bda:	ffe60793          	addi	a5,a2,-2
   11bde:	01f7e463          	bltu	a5,t6,11be6 <_vfprintf_r+0x502>
   11be2:	1cd0106f          	j	135ae <_vfprintf_r+0x1eca>
   11be6:	0ba10693          	addi	a3,sp,186
   11bea:	8736                	mv	a4,a3
   11bec:	0007c583          	lbu	a1,0(a5)
   11bf0:	0785                	addi	a5,a5,1
   11bf2:	0705                	addi	a4,a4,1
   11bf4:	feb70fa3          	sb	a1,-1(a4)
   11bf8:	fff79ae3          	bne	a5,t6,11bec <_vfprintf_r+0x508>
   11bfc:	97b6                	add	a5,a5,a3
   11bfe:	0789                	addi	a5,a5,2
   11c00:	8f91                	sub	a5,a5,a2
   11c02:	1938                	addi	a4,sp,184
   11c04:	9f99                	subw	a5,a5,a4
   11c06:	f4be                	sd	a5,104(sp)
   11c08:	76c2                	ld	a3,48(sp)
   11c0a:	77a6                	ld	a5,104(sp)
   11c0c:	4705                	li	a4,1
   11c0e:	9fb5                	addw	a5,a5,a3
   11c10:	8cbe                	mv	s9,a5
   11c12:	00d74463          	blt	a4,a3,11c1a <_vfprintf_r+0x536>
   11c16:	7720106f          	j	13388 <_vfprintf_r+0x1ca4>
   11c1a:	6746                	ld	a4,80(sp)
   11c1c:	00f70cbb          	addw	s9,a4,a5
   11c20:	bff97793          	andi	a5,s2,-1025
   11c24:	1007e793          	ori	a5,a5,256
   11c28:	e13e                	sd	a5,128(sp)
   11c2a:	88e6                	mv	a7,s9
   11c2c:	000cd363          	bgez	s9,11c32 <_vfprintf_r+0x54e>
   11c30:	4881                	li	a7,0
   11c32:	7786                	ld	a5,96(sp)
   11c34:	00088b9b          	sext.w	s7,a7
   11c38:	00297693          	andi	a3,s2,2
   11c3c:	3a079663          	bnez	a5,11fe8 <_vfprintf_r+0x904>
   11c40:	e082                	sd	zero,64(sp)
   11c42:	e482                	sd	zero,72(sp)
   11c44:	fc02                	sd	zero,56(sp)
   11c46:	0a714603          	lbu	a2,167(sp)
   11c4a:	690a                	ld	s2,128(sp)
   11c4c:	4b01                	li	s6,0
   11c4e:	3a061663          	bnez	a2,11ffa <_vfprintf_r+0x916>
   11c52:	c2068ee3          	beqz	a3,1188e <_vfprintf_r+0x1aa>
   11c56:	77ce                	ld	a5,240(sp)
   11c58:	572e                	lw	a4,232(sp)
   11c5a:	08497c13          	andi	s8,s2,132
   11c5e:	2b89                	addiw	s7,s7,2
   11c60:	86be                	mv	a3,a5
   11c62:	85ba                	mv	a1,a4
   11c64:	000c1663          	bnez	s8,11c70 <_vfprintf_r+0x58c>
   11c68:	417482bb          	subw	t0,s1,s7
   11c6c:	38504963          	bgtz	t0,11ffe <_vfprintf_r+0x91a>
   11c70:	c4060be3          	beqz	a2,118c6 <_vfprintf_r+0x1e2>
   11c74:	4689                	li	a3,2
   11c76:	b13d                	j	118a4 <_vfprintf_r+0x1c0>
   11c78:	65a2                	ld	a1,8(sp)
   11c7a:	6502                	ld	a0,0(sp)
   11c7c:	1190                	addi	a2,sp,224
   11c7e:	e142                	sd	a6,128(sp)
   11c80:	f0b6                	sd	a3,96(sp)
   11c82:	263010ef          	jal	136e4 <__sprint_r>
   11c86:	74051463          	bnez	a0,123ce <_vfprintf_r+0xcea>
   11c8a:	77ce                	ld	a5,240(sp)
   11c8c:	680a                	ld	a6,128(sp)
   11c8e:	7686                	ld	a3,96(sp)
   11c90:	8d4e                	mv	s10,s3
   11c92:	b905                	j	118c2 <_vfprintf_r+0x1de>
   11c94:	5b2e                	lw	s6,232(sp)
   11c96:	76c2                	ld	a3,48(sp)
   11c98:	4705                	li	a4,1
   11c9a:	2b05                	addiw	s6,s6,1
   11c9c:	00e78cb3          	add	s9,a5,a4
   11ca0:	010d0c13          	addi	s8,s10,16
   11ca4:	87da                	mv	a5,s6
   11ca6:	16d751e3          	bge	a4,a3,12608 <_vfprintf_r+0xf24>
   11caa:	4705                	li	a4,1
   11cac:	00ed3423          	sd	a4,8(s10)
   11cb0:	010d3023          	sd	a6,0(s10)
   11cb4:	f9e6                	sd	s9,240(sp)
   11cb6:	d5be                	sw	a5,232(sp)
   11cb8:	471d                	li	a4,7
   11cba:	4af74ae3          	blt	a4,a5,1296e <_vfprintf_r+0x128a>
   11cbe:	67c6                	ld	a5,80(sp)
   11cc0:	6766                	ld	a4,88(sp)
   11cc2:	2b05                	addiw	s6,s6,1
   11cc4:	9cbe                	add	s9,s9,a5
   11cc6:	00fc3423          	sd	a5,8(s8)
   11cca:	00ec3023          	sd	a4,0(s8)
   11cce:	f9e6                	sd	s9,240(sp)
   11cd0:	d5da                	sw	s6,232(sp)
   11cd2:	479d                	li	a5,7
   11cd4:	0c41                	addi	s8,s8,16
   11cd6:	4b67cae3          	blt	a5,s6,1298a <_vfprintf_r+0x12a6>
   11cda:	77c2                	ld	a5,48(sp)
   11cdc:	654e                	ld	a0,208(sp)
   11cde:	65ee                	ld	a1,216(sp)
   11ce0:	4601                	li	a2,0
   11ce2:	4681                	li	a3,0
   11ce4:	fc42                	sd	a6,56(sp)
   11ce6:	fff78d1b          	addiw	s10,a5,-1
   11cea:	363060ef          	jal	1884c <__eqtf2>
   11cee:	160500e3          	beqz	a0,1264e <_vfprintf_r+0xf6a>
   11cf2:	7862                	ld	a6,56(sp)
   11cf4:	2b05                	addiw	s6,s6,1
   11cf6:	9cea                	add	s9,s9,s10
   11cf8:	0805                	addi	a6,a6,1
   11cfa:	d5da                	sw	s6,232(sp)
   11cfc:	f9e6                	sd	s9,240(sp)
   11cfe:	010c3023          	sd	a6,0(s8)
   11d02:	01ac3423          	sd	s10,8(s8)
   11d06:	479d                	li	a5,7
   11d08:	1167cde3          	blt	a5,s6,12622 <_vfprintf_r+0xf3e>
   11d0c:	0c41                	addi	s8,s8,16
   11d0e:	76a6                	ld	a3,104(sp)
   11d10:	1938                	addi	a4,sp,184
   11d12:	2b05                	addiw	s6,s6,1
   11d14:	019687b3          	add	a5,a3,s9
   11d18:	00ec3023          	sd	a4,0(s8)
   11d1c:	f9be                	sd	a5,240(sp)
   11d1e:	d5da                	sw	s6,232(sp)
   11d20:	00dc3423          	sd	a3,8(s8)
   11d24:	471d                	li	a4,7
   11d26:	010c0d13          	addi	s10,s8,16
   11d2a:	bf6755e3          	bge	a4,s6,11914 <_vfprintf_r+0x230>
   11d2e:	65a2                	ld	a1,8(sp)
   11d30:	6502                	ld	a0,0(sp)
   11d32:	1190                	addi	a2,sp,224
   11d34:	1b1010ef          	jal	136e4 <__sprint_r>
   11d38:	68051b63          	bnez	a0,123ce <_vfprintf_r+0xcea>
   11d3c:	77ce                	ld	a5,240(sp)
   11d3e:	8d4e                	mv	s10,s3
   11d40:	bed1                	j	11914 <_vfprintf_r+0x230>
   11d42:	6762                	ld	a4,24(sp)
   11d44:	4c85                	li	s9,1
   11d46:	0a0103a3          	sb	zero,167(sp)
   11d4a:	431c                	lw	a5,0(a4)
   11d4c:	0ef10c23          	sb	a5,248(sp)
   11d50:	00870793          	addi	a5,a4,8
   11d54:	ec3e                	sd	a5,24(sp)
   11d56:	b625                	j	1187e <_vfprintf_r+0x19a>
   11d58:	67e2                	ld	a5,24(sp)
   11d5a:	0a0103a3          	sb	zero,167(sp)
   11d5e:	0007b803          	ld	a6,0(a5)
   11d62:	00878c13          	addi	s8,a5,8
   11d66:	340800e3          	beqz	a6,128a6 <_vfprintf_r+0x11c2>
   11d6a:	5a0b40e3          	bltz	s6,12b0a <_vfprintf_r+0x1426>
   11d6e:	8542                	mv	a0,a6
   11d70:	865a                	mv	a2,s6
   11d72:	4581                	li	a1,0
   11d74:	ec42                	sd	a6,24(sp)
   11d76:	097020ef          	jal	1460c <memchr>
   11d7a:	f02a                	sd	a0,32(sp)
   11d7c:	0a714783          	lbu	a5,167(sp)
   11d80:	6862                	ld	a6,24(sp)
   11d82:	e119                	bnez	a0,11d88 <_vfprintf_r+0x6a4>
   11d84:	45c0106f          	j	131e0 <_vfprintf_r+0x1afc>
   11d88:	41050cbb          	subw	s9,a0,a6
   11d8c:	8766                	mv	a4,s9
   11d8e:	000cd463          	bgez	s9,11d96 <_vfprintf_r+0x6b2>
   11d92:	2520106f          	j	12fe4 <_vfprintf_r+0x1900>
   11d96:	00070b9b          	sext.w	s7,a4
   11d9a:	c399                	beqz	a5,11da0 <_vfprintf_r+0x6bc>
   11d9c:	00170b9b          	addiw	s7,a4,1
   11da0:	ec62                	sd	s8,24(sp)
   11da2:	31b0006f          	j	128bc <_vfprintf_r+0x11d8>
   11da6:	6762                	ld	a4,24(sp)
   11da8:	02097793          	andi	a5,s2,32
   11dac:	00870693          	addi	a3,a4,8
   11db0:	1e079363          	bnez	a5,11f96 <_vfprintf_r+0x8b2>
   11db4:	01097793          	andi	a5,s2,16
   11db8:	c399                	beqz	a5,11dbe <_vfprintf_r+0x6da>
   11dba:	5140106f          	j	132ce <_vfprintf_r+0x1bea>
   11dbe:	6762                	ld	a4,24(sp)
   11dc0:	04097793          	andi	a5,s2,64
   11dc4:	00072b83          	lw	s7,0(a4)
   11dc8:	5a078ee3          	beqz	a5,12b84 <_vfprintf_r+0x14a0>
   11dcc:	010b9b9b          	slliw	s7,s7,0x10
   11dd0:	410bdb9b          	sraiw	s7,s7,0x10
   11dd4:	ec36                	sd	a3,24(sp)
   11dd6:	87de                	mv	a5,s7
   11dd8:	1c07c563          	bltz	a5,11fa2 <_vfprintf_r+0x8be>
   11ddc:	1c0b4d63          	bltz	s6,11fb6 <_vfprintf_r+0x8d2>
   11de0:	016be7b3          	or	a5,s7,s6
   11de4:	f7f97913          	andi	s2,s2,-129
   11de8:	1c079763          	bnez	a5,11fb6 <_vfprintf_r+0x8d2>
   11dec:	0a714883          	lbu	a7,167(sp)
   11df0:	77ce                	ld	a5,240(sp)
   11df2:	f002                	sd	zero,32(sp)
   11df4:	e082                	sd	zero,64(sp)
   11df6:	e482                	sd	zero,72(sp)
   11df8:	fc02                	sd	zero,56(sp)
   11dfa:	08497c13          	andi	s8,s2,132
   11dfe:	4c81                	li	s9,0
   11e00:	01103bb3          	snez	s7,a7
   11e04:	4b01                	li	s6,0
   11e06:	15c10813          	addi	a6,sp,348
   11e0a:	86be                	mv	a3,a5
   11e0c:	a80c17e3          	bnez	s8,1189a <_vfprintf_r+0x1b6>
   11e10:	417482bb          	subw	t0,s1,s7
   11e14:	7e504863          	bgtz	t0,12604 <_vfprintf_r+0xf20>
   11e18:	0a714703          	lbu	a4,167(sp)
   11e1c:	a80712e3          	bnez	a4,118a0 <_vfprintf_r+0x1bc>
   11e20:	419b0b3b          	subw	s6,s6,s9
   11e24:	ad6057e3          	blez	s6,118f2 <_vfprintf_r+0x20e>
   11e28:	66e9                	lui	a3,0x1a
   11e2a:	562e                	lw	a2,232(sp)
   11e2c:	e3868693          	addi	a3,a3,-456 # 19e38 <zeroes.0>
   11e30:	05645c63          	bge	s0,s6,11e88 <_vfprintf_r+0x7a4>
   11e34:	f0a6                	sd	s1,96(sp)
   11e36:	876a                	mv	a4,s10
   11e38:	84da                	mv	s1,s6
   11e3a:	4c1d                	li	s8,7
   11e3c:	8b56                	mv	s6,s5
   11e3e:	8d52                	mv	s10,s4
   11e40:	8aca                	mv	s5,s2
   11e42:	8942                	mv	s2,a6
   11e44:	a021                	j	11e4c <_vfprintf_r+0x768>
   11e46:	34c1                	addiw	s1,s1,-16
   11e48:	02945963          	bge	s0,s1,11e7a <_vfprintf_r+0x796>
   11e4c:	07c1                	addi	a5,a5,16
   11e4e:	2605                	addiw	a2,a2,1
   11e50:	01473023          	sd	s4,0(a4)
   11e54:	e700                	sd	s0,8(a4)
   11e56:	f9be                	sd	a5,240(sp)
   11e58:	d5b2                	sw	a2,232(sp)
   11e5a:	0741                	addi	a4,a4,16
   11e5c:	fecc55e3          	bge	s8,a2,11e46 <_vfprintf_r+0x762>
   11e60:	65a2                	ld	a1,8(sp)
   11e62:	6502                	ld	a0,0(sp)
   11e64:	1190                	addi	a2,sp,224
   11e66:	07f010ef          	jal	136e4 <__sprint_r>
   11e6a:	56051263          	bnez	a0,123ce <_vfprintf_r+0xcea>
   11e6e:	34c1                	addiw	s1,s1,-16
   11e70:	77ce                	ld	a5,240(sp)
   11e72:	562e                	lw	a2,232(sp)
   11e74:	874e                	mv	a4,s3
   11e76:	fc944be3          	blt	s0,s1,11e4c <_vfprintf_r+0x768>
   11e7a:	884a                	mv	a6,s2
   11e7c:	8956                	mv	s2,s5
   11e7e:	8ada                	mv	s5,s6
   11e80:	8b26                	mv	s6,s1
   11e82:	7486                	ld	s1,96(sp)
   11e84:	86ea                	mv	a3,s10
   11e86:	8d3a                	mv	s10,a4
   11e88:	97da                	add	a5,a5,s6
   11e8a:	2605                	addiw	a2,a2,1
   11e8c:	00dd3023          	sd	a3,0(s10)
   11e90:	016d3423          	sd	s6,8(s10)
   11e94:	f9be                	sd	a5,240(sp)
   11e96:	d5b2                	sw	a2,232(sp)
   11e98:	471d                	li	a4,7
   11e9a:	0d41                	addi	s10,s10,16
   11e9c:	a4c75be3          	bge	a4,a2,118f2 <_vfprintf_r+0x20e>
   11ea0:	65a2                	ld	a1,8(sp)
   11ea2:	6502                	ld	a0,0(sp)
   11ea4:	1190                	addi	a2,sp,224
   11ea6:	f0c2                	sd	a6,96(sp)
   11ea8:	03d010ef          	jal	136e4 <__sprint_r>
   11eac:	52051163          	bnez	a0,123ce <_vfprintf_r+0xcea>
   11eb0:	10097713          	andi	a4,s2,256
   11eb4:	77ce                	ld	a5,240(sp)
   11eb6:	7806                	ld	a6,96(sp)
   11eb8:	8d4e                	mv	s10,s3
   11eba:	a40700e3          	beqz	a4,118fa <_vfprintf_r+0x216>
   11ebe:	06500713          	li	a4,101
   11ec2:	ddb759e3          	bge	a4,s11,11c94 <_vfprintf_r+0x5b0>
   11ec6:	654e                	ld	a0,208(sp)
   11ec8:	65ee                	ld	a1,216(sp)
   11eca:	4601                	li	a2,0
   11ecc:	4681                	li	a3,0
   11ece:	e13e                	sd	a5,128(sp)
   11ed0:	f0c2                	sd	a6,96(sp)
   11ed2:	17b060ef          	jal	1884c <__eqtf2>
   11ed6:	7806                	ld	a6,96(sp)
   11ed8:	678a                	ld	a5,128(sp)
   11eda:	60051c63          	bnez	a0,124f2 <_vfprintf_r+0xe0e>
   11ede:	572e                	lw	a4,232(sp)
   11ee0:	66e9                	lui	a3,0x1a
   11ee2:	ba868693          	addi	a3,a3,-1112 # 19ba8 <__clzdi2+0x142>
   11ee6:	00dd3023          	sd	a3,0(s10)
   11eea:	0785                	addi	a5,a5,1
   11eec:	4685                	li	a3,1
   11eee:	2705                	addiw	a4,a4,1
   11ef0:	00dd3423          	sd	a3,8(s10)
   11ef4:	f9be                	sd	a5,240(sp)
   11ef6:	d5ba                	sw	a4,232(sp)
   11ef8:	469d                	li	a3,7
   11efa:	0d41                	addi	s10,s10,16
   11efc:	38e6c3e3          	blt	a3,a4,12a82 <_vfprintf_r+0x139e>
   11f00:	574a                	lw	a4,176(sp)
   11f02:	76c2                	ld	a3,48(sp)
   11f04:	7ad75363          	bge	a4,a3,126aa <_vfprintf_r+0xfc6>
   11f08:	66c6                	ld	a3,80(sp)
   11f0a:	572e                	lw	a4,232(sp)
   11f0c:	6666                	ld	a2,88(sp)
   11f0e:	97b6                	add	a5,a5,a3
   11f10:	2705                	addiw	a4,a4,1
   11f12:	00dd3423          	sd	a3,8(s10)
   11f16:	00cd3023          	sd	a2,0(s10)
   11f1a:	f9be                	sd	a5,240(sp)
   11f1c:	d5ba                	sw	a4,232(sp)
   11f1e:	469d                	li	a3,7
   11f20:	0d41                	addi	s10,s10,16
   11f22:	10e6cee3          	blt	a3,a4,1283e <_vfprintf_r+0x115a>
   11f26:	7742                	ld	a4,48(sp)
   11f28:	fff70b1b          	addiw	s6,a4,-1
   11f2c:	9f6054e3          	blez	s6,11914 <_vfprintf_r+0x230>
   11f30:	4c41                	li	s8,16
   11f32:	572e                	lw	a4,232(sp)
   11f34:	66e9                	lui	a3,0x1a
   11f36:	016c4463          	blt	s8,s6,11f3e <_vfprintf_r+0x85a>
   11f3a:	12e0106f          	j	13068 <_vfprintf_r+0x1984>
   11f3e:	8656                	mv	a2,s5
   11f40:	4c9d                	li	s9,7
   11f42:	8aca                	mv	s5,s2
   11f44:	e3868d93          	addi	s11,a3,-456 # 19e38 <zeroes.0>
   11f48:	8926                	mv	s2,s1
   11f4a:	84da                	mv	s1,s6
   11f4c:	8b32                	mv	s6,a2
   11f4e:	a021                	j	11f56 <_vfprintf_r+0x872>
   11f50:	34c1                	addiw	s1,s1,-16
   11f52:	349c55e3          	bge	s8,s1,12a9c <_vfprintf_r+0x13b8>
   11f56:	07c1                	addi	a5,a5,16
   11f58:	2705                	addiw	a4,a4,1
   11f5a:	01bd3023          	sd	s11,0(s10)
   11f5e:	018d3423          	sd	s8,8(s10)
   11f62:	f9be                	sd	a5,240(sp)
   11f64:	d5ba                	sw	a4,232(sp)
   11f66:	0d41                	addi	s10,s10,16
   11f68:	feecd4e3          	bge	s9,a4,11f50 <_vfprintf_r+0x86c>
   11f6c:	65a2                	ld	a1,8(sp)
   11f6e:	6502                	ld	a0,0(sp)
   11f70:	1190                	addi	a2,sp,224
   11f72:	772010ef          	jal	136e4 <__sprint_r>
   11f76:	44051c63          	bnez	a0,123ce <_vfprintf_r+0xcea>
   11f7a:	77ce                	ld	a5,240(sp)
   11f7c:	572e                	lw	a4,232(sp)
   11f7e:	8d4e                	mv	s10,s3
   11f80:	bfc1                	j	11f50 <_vfprintf_r+0x86c>
   11f82:	02097793          	andi	a5,s2,32
   11f86:	01096f13          	ori	t5,s2,16
   11f8a:	00078be3          	beqz	a5,127a0 <_vfprintf_r+0x10bc>
   11f8e:	67e2                	ld	a5,24(sp)
   11f90:	897a                	mv	s2,t5
   11f92:	00878693          	addi	a3,a5,8
   11f96:	67e2                	ld	a5,24(sp)
   11f98:	ec36                	sd	a3,24(sp)
   11f9a:	639c                	ld	a5,0(a5)
   11f9c:	8bbe                	mv	s7,a5
   11f9e:	e207dfe3          	bgez	a5,11ddc <_vfprintf_r+0x6f8>
   11fa2:	02d00793          	li	a5,45
   11fa6:	0af103a3          	sb	a5,167(sp)
   11faa:	41700bb3          	neg	s7,s7
   11fae:	000b4463          	bltz	s6,11fb6 <_vfprintf_r+0x8d2>
   11fb2:	f7f97913          	andi	s2,s2,-129
   11fb6:	4ca5                	li	s9,9
   11fb8:	757ce063          	bltu	s9,s7,126f8 <_vfprintf_r+0x1014>
   11fbc:	030b8b9b          	addiw	s7,s7,48
   11fc0:	15710da3          	sb	s7,347(sp)
   11fc4:	88da                	mv	a7,s6
   11fc6:	016051e3          	blez	s6,127c8 <_vfprintf_r+0x10e4>
   11fca:	0a714603          	lbu	a2,167(sp)
   11fce:	f002                	sd	zero,32(sp)
   11fd0:	e082                	sd	zero,64(sp)
   11fd2:	e482                	sd	zero,72(sp)
   11fd4:	fc02                	sd	zero,56(sp)
   11fd6:	00088b9b          	sext.w	s7,a7
   11fda:	4681                	li	a3,0
   11fdc:	4c85                	li	s9,1
   11fde:	15b10813          	addi	a6,sp,347
   11fe2:	c60608e3          	beqz	a2,11c52 <_vfprintf_r+0x56e>
   11fe6:	a811                	j	11ffa <_vfprintf_r+0x916>
   11fe8:	690a                	ld	s2,128(sp)
   11fea:	02d00613          	li	a2,45
   11fee:	0ac103a3          	sb	a2,167(sp)
   11ff2:	4b01                	li	s6,0
   11ff4:	e082                	sd	zero,64(sp)
   11ff6:	e482                	sd	zero,72(sp)
   11ff8:	fc02                	sd	zero,56(sp)
   11ffa:	2b85                	addiw	s7,s7,1
   11ffc:	b999                	j	11c52 <_vfprintf_r+0x56e>
   11ffe:	4c09                	li	s8,2
   12000:	47c1                	li	a5,16
   12002:	8536                	mv	a0,a3
   12004:	862e                	mv	a2,a1
   12006:	66e9                	lui	a3,0x1a
   12008:	0057c463          	blt	a5,t0,12010 <_vfprintf_r+0x92c>
   1200c:	1ec0106f          	j	131f8 <_vfprintf_r+0x1b14>
   12010:	f0a6                	sd	s1,96(sp)
   12012:	85ea                	mv	a1,s10
   12014:	471d                	li	a4,7
   12016:	8d56                	mv	s10,s5
   12018:	8496                	mv	s1,t0
   1201a:	8aca                	mv	s5,s2
   1201c:	e142                	sd	a6,128(sp)
   1201e:	e4868913          	addi	s2,a3,-440 # 19e48 <blanks.1>
   12022:	a021                	j	1202a <_vfprintf_r+0x946>
   12024:	34c1                	addiw	s1,s1,-16
   12026:	0297db63          	bge	a5,s1,1205c <_vfprintf_r+0x978>
   1202a:	0541                	addi	a0,a0,16
   1202c:	2605                	addiw	a2,a2,1
   1202e:	0125b023          	sd	s2,0(a1)
   12032:	e59c                	sd	a5,8(a1)
   12034:	f9aa                	sd	a0,240(sp)
   12036:	d5b2                	sw	a2,232(sp)
   12038:	05c1                	addi	a1,a1,16
   1203a:	fec755e3          	bge	a4,a2,12024 <_vfprintf_r+0x940>
   1203e:	65a2                	ld	a1,8(sp)
   12040:	6502                	ld	a0,0(sp)
   12042:	1190                	addi	a2,sp,224
   12044:	6a0010ef          	jal	136e4 <__sprint_r>
   12048:	38051363          	bnez	a0,123ce <_vfprintf_r+0xcea>
   1204c:	47c1                	li	a5,16
   1204e:	34c1                	addiw	s1,s1,-16
   12050:	754e                	ld	a0,240(sp)
   12052:	562e                	lw	a2,232(sp)
   12054:	85ce                	mv	a1,s3
   12056:	471d                	li	a4,7
   12058:	fc97c9e3          	blt	a5,s1,1202a <_vfprintf_r+0x946>
   1205c:	82a6                	mv	t0,s1
   1205e:	680a                	ld	a6,128(sp)
   12060:	7486                	ld	s1,96(sp)
   12062:	86ca                	mv	a3,s2
   12064:	8956                	mv	s2,s5
   12066:	8aea                	mv	s5,s10
   12068:	8d2e                	mv	s10,a1
   1206a:	00a287b3          	add	a5,t0,a0
   1206e:	0016071b          	addiw	a4,a2,1
   12072:	00dd3023          	sd	a3,0(s10)
   12076:	f9be                	sd	a5,240(sp)
   12078:	d5ba                	sw	a4,232(sp)
   1207a:	005d3423          	sd	t0,8(s10)
   1207e:	469d                	li	a3,7
   12080:	12e6c8e3          	blt	a3,a4,129b0 <_vfprintf_r+0x12cc>
   12084:	0a714683          	lbu	a3,167(sp)
   12088:	0d41                	addi	s10,s10,16
   1208a:	62069b63          	bnez	a3,126c0 <_vfprintf_r+0xfdc>
   1208e:	840c0ee3          	beqz	s8,118ea <_vfprintf_r+0x206>
   12092:	4c01                	li	s8,0
   12094:	833ff06f          	j	118c6 <_vfprintf_r+0x1e2>
   12098:	67e2                	ld	a5,24(sp)
   1209a:	4384                	lw	s1,0(a5)
   1209c:	6004dc63          	bgez	s1,126b4 <_vfprintf_r+0xfd0>
   120a0:	67e2                	ld	a5,24(sp)
   120a2:	409004bb          	negw	s1,s1
   120a6:	07a1                	addi	a5,a5,8
   120a8:	ec3e                	sd	a5,24(sp)
   120aa:	000ac303          	lbu	t1,0(s5)
   120ae:	00496913          	ori	s2,s2,4
   120b2:	f6cff06f          	j	1181e <_vfprintf_r+0x13a>
   120b6:	02b00793          	li	a5,43
   120ba:	000ac303          	lbu	t1,0(s5)
   120be:	0af103a3          	sb	a5,167(sp)
   120c2:	f5cff06f          	j	1181e <_vfprintf_r+0x13a>
   120c6:	000ac303          	lbu	t1,0(s5)
   120ca:	08096913          	ori	s2,s2,128
   120ce:	f50ff06f          	j	1181e <_vfprintf_r+0x13a>
   120d2:	000acd83          	lbu	s11,0(s5)
   120d6:	02a00793          	li	a5,42
   120da:	001a8613          	addi	a2,s5,1
   120de:	00fd9463          	bne	s11,a5,120e6 <_vfprintf_r+0xa02>
   120e2:	4220106f          	j	13504 <_vfprintf_r+0x1e20>
   120e6:	fd0d871b          	addiw	a4,s11,-48
   120ea:	45a5                	li	a1,9
   120ec:	4681                	li	a3,0
   120ee:	8ab2                	mv	s5,a2
   120f0:	4b01                	li	s6,0
   120f2:	f2e5e963          	bltu	a1,a4,11824 <_vfprintf_r+0x140>
   120f6:	0026979b          	slliw	a5,a3,0x2
   120fa:	00064d83          	lbu	s11,0(a2)
   120fe:	9fb5                	addw	a5,a5,a3
   12100:	0017979b          	slliw	a5,a5,0x1
   12104:	00e786bb          	addw	a3,a5,a4
   12108:	fd0d871b          	addiw	a4,s11,-48
   1210c:	0605                	addi	a2,a2,1
   1210e:	fee5f4e3          	bgeu	a1,a4,120f6 <_vfprintf_r+0xa12>
   12112:	00068b1b          	sext.w	s6,a3
   12116:	7006c963          	bltz	a3,12828 <_vfprintf_r+0x1144>
   1211a:	8ab2                	mv	s5,a2
   1211c:	f08ff06f          	j	11824 <_vfprintf_r+0x140>
   12120:	6762                	ld	a4,24(sp)
   12122:	0a0103a3          	sb	zero,167(sp)
   12126:	01096f13          	ori	t5,s2,16
   1212a:	00073b83          	ld	s7,0(a4)
   1212e:	5a0b4e63          	bltz	s6,126ea <_vfprintf_r+0x1006>
   12132:	0721                	addi	a4,a4,8
   12134:	016be7b3          	or	a5,s7,s6
   12138:	ec3a                	sd	a4,24(sp)
   1213a:	f7ff7913          	andi	s2,t5,-129
   1213e:	4681                	li	a3,0
   12140:	e6079be3          	bnez	a5,11fb6 <_vfprintf_r+0x8d2>
   12144:	0a714603          	lbu	a2,167(sp)
   12148:	f002                	sd	zero,32(sp)
   1214a:	e082                	sd	zero,64(sp)
   1214c:	e482                	sd	zero,72(sp)
   1214e:	fc02                	sd	zero,56(sp)
   12150:	4b81                	li	s7,0
   12152:	4c81                	li	s9,0
   12154:	4b01                	li	s6,0
   12156:	15c10813          	addi	a6,sp,348
   1215a:	ae060ce3          	beqz	a2,11c52 <_vfprintf_r+0x56e>
   1215e:	bd71                	j	11ffa <_vfprintf_r+0x916>
   12160:	6c02                	ld	s8,0(sp)
   12162:	8562                	mv	a0,s8
   12164:	7a9010ef          	jal	1410c <_localeconv_r>
   12168:	651c                	ld	a5,8(a0)
   1216a:	853e                	mv	a0,a5
   1216c:	f8be                	sd	a5,112(sp)
   1216e:	a9dfe0ef          	jal	10c0a <strlen>
   12172:	87aa                	mv	a5,a0
   12174:	8562                	mv	a0,s8
   12176:	e53e                	sd	a5,136(sp)
   12178:	8c3e                	mv	s8,a5
   1217a:	793010ef          	jal	1410c <_localeconv_r>
   1217e:	6914                	ld	a3,16(a0)
   12180:	018037b3          	snez	a5,s8
   12184:	000ac303          	lbu	t1,0(s5)
   12188:	00d03733          	snez	a4,a3
   1218c:	fcb6                	sd	a3,120(sp)
   1218e:	8ff9                	and	a5,a5,a4
   12190:	e8078763          	beqz	a5,1181e <_vfprintf_r+0x13a>
   12194:	0006c783          	lbu	a5,0(a3)
   12198:	e8078363          	beqz	a5,1181e <_vfprintf_r+0x13a>
   1219c:	40096913          	ori	s2,s2,1024
   121a0:	e7eff06f          	j	1181e <_vfprintf_r+0x13a>
   121a4:	000ac303          	lbu	t1,0(s5)
   121a8:	00196913          	ori	s2,s2,1
   121ac:	e72ff06f          	j	1181e <_vfprintf_r+0x13a>
   121b0:	0a714783          	lbu	a5,167(sp)
   121b4:	000ac303          	lbu	t1,0(s5)
   121b8:	e6079363          	bnez	a5,1181e <_vfprintf_r+0x13a>
   121bc:	02000793          	li	a5,32
   121c0:	0af103a3          	sb	a5,167(sp)
   121c4:	e5aff06f          	j	1181e <_vfprintf_r+0x13a>
   121c8:	000ac303          	lbu	t1,0(s5)
   121cc:	00896913          	ori	s2,s2,8
   121d0:	e4eff06f          	j	1181e <_vfprintf_r+0x13a>
   121d4:	67e2                	ld	a5,24(sp)
   121d6:	01096893          	ori	a7,s2,16
   121da:	00878693          	addi	a3,a5,8
   121de:	67e2                	ld	a5,24(sp)
   121e0:	6398                	ld	a4,0(a5)
   121e2:	ec36                	sd	a3,24(sp)
   121e4:	0a0103a3          	sb	zero,167(sp)
   121e8:	bff8f913          	andi	s2,a7,-1025
   121ec:	2a0b4f63          	bltz	s6,124aa <_vfprintf_r+0xdc6>
   121f0:	00eb67b3          	or	a5,s6,a4
   121f4:	b7f8f913          	andi	s2,a7,-1153
   121f8:	2a079963          	bnez	a5,124aa <_vfprintf_r+0xdc6>
   121fc:	0018fb93          	andi	s7,a7,1
   12200:	420b8d63          	beqz	s7,1263a <_vfprintf_r+0xf56>
   12204:	03000793          	li	a5,48
   12208:	14f10da3          	sb	a5,347(sp)
   1220c:	8cde                	mv	s9,s7
   1220e:	f002                	sd	zero,32(sp)
   12210:	4b01                	li	s6,0
   12212:	e082                	sd	zero,64(sp)
   12214:	e482                	sd	zero,72(sp)
   12216:	fc02                	sd	zero,56(sp)
   12218:	15b10813          	addi	a6,sp,347
   1221c:	e72ff06f          	j	1188e <_vfprintf_r+0x1aa>
   12220:	000ac303          	lbu	t1,0(s5)
   12224:	06800793          	li	a5,104
   12228:	60f30463          	beq	t1,a5,12830 <_vfprintf_r+0x114c>
   1222c:	04096913          	ori	s2,s2,64
   12230:	deeff06f          	j	1181e <_vfprintf_r+0x13a>
   12234:	02097793          	andi	a5,s2,32
   12238:	4a079163          	bnez	a5,126da <_vfprintf_r+0xff6>
   1223c:	01097793          	andi	a5,s2,16
   12240:	48079d63          	bnez	a5,126da <_vfprintf_r+0xff6>
   12244:	66e2                	ld	a3,24(sp)
   12246:	04097793          	andi	a5,s2,64
   1224a:	00868713          	addi	a4,a3,8
   1224e:	6c078763          	beqz	a5,1291c <_vfprintf_r+0x1238>
   12252:	0a0103a3          	sb	zero,167(sp)
   12256:	0006db83          	lhu	s7,0(a3)
   1225a:	6c0b4c63          	bltz	s6,12932 <_vfprintf_r+0x124e>
   1225e:	017b66b3          	or	a3,s6,s7
   12262:	2681                	sext.w	a3,a3
   12264:	ec3a                	sd	a4,24(sp)
   12266:	f7f97913          	andi	s2,s2,-129
   1226a:	d40696e3          	bnez	a3,11fb6 <_vfprintf_r+0x8d2>
   1226e:	bdd9                	j	12144 <_vfprintf_r+0xa60>
   12270:	000ac303          	lbu	t1,0(s5)
   12274:	02096913          	ori	s2,s2,32
   12278:	da6ff06f          	j	1181e <_vfprintf_r+0x13a>
   1227c:	67a1                	lui	a5,0x8
   1227e:	83078793          	addi	a5,a5,-2000 # 7830 <exit-0x88f0>
   12282:	0af11423          	sh	a5,168(sp)
   12286:	67e2                	ld	a5,24(sp)
   12288:	0a0103a3          	sb	zero,167(sp)
   1228c:	00878613          	addi	a2,a5,8
   12290:	639c                	ld	a5,0(a5)
   12292:	520b4e63          	bltz	s6,127ce <_vfprintf_r+0x10ea>
   12296:	f7f97f13          	andi	t5,s2,-129
   1229a:	0167e733          	or	a4,a5,s6
   1229e:	002f6913          	ori	s2,t5,2
   122a2:	08070fe3          	beqz	a4,12b40 <_vfprintf_r+0x145c>
   122a6:	65e9                	lui	a1,0x1a
   122a8:	b7058593          	addi	a1,a1,-1168 # 19b70 <__clzdi2+0x10a>
   122ac:	4689                	li	a3,2
   122ae:	07800d93          	li	s11,120
   122b2:	ec32                	sd	a2,24(sp)
   122b4:	0a714603          	lbu	a2,167(sp)
   122b8:	a32d                	j	127e2 <_vfprintf_r+0x10fe>
   122ba:	6762                	ld	a4,24(sp)
   122bc:	02097793          	andi	a5,s2,32
   122c0:	00870693          	addi	a3,a4,8
   122c4:	4c079663          	bnez	a5,12790 <_vfprintf_r+0x10ac>
   122c8:	01097793          	andi	a5,s2,16
   122cc:	4c079263          	bnez	a5,12790 <_vfprintf_r+0x10ac>
   122d0:	04097793          	andi	a5,s2,64
   122d4:	0c0784e3          	beqz	a5,12b9c <_vfprintf_r+0x14b8>
   122d8:	67e2                	ld	a5,24(sp)
   122da:	88ca                	mv	a7,s2
   122dc:	ec36                	sd	a3,24(sp)
   122de:	0007d703          	lhu	a4,0(a5)
   122e2:	b709                	j	121e4 <_vfprintf_r+0xb00>
   122e4:	66e2                	ld	a3,24(sp)
   122e6:	02097793          	andi	a5,s2,32
   122ea:	00868713          	addi	a4,a3,8
   122ee:	4a079363          	bnez	a5,12794 <_vfprintf_r+0x10b0>
   122f2:	01097793          	andi	a5,s2,16
   122f6:	0a078ee3          	beqz	a5,12bb2 <_vfprintf_r+0x14ce>
   122fa:	67e2                	ld	a5,24(sp)
   122fc:	66c2                	ld	a3,16(sp)
   122fe:	639c                	ld	a5,0(a5)
   12300:	e394                	sd	a3,0(a5)
   12302:	ec3a                	sd	a4,24(sp)
   12304:	ca6ff06f          	j	117aa <_vfprintf_r+0xc6>
   12308:	000ac303          	lbu	t1,0(s5)
   1230c:	06c00793          	li	a5,108
   12310:	54f30263          	beq	t1,a5,12854 <_vfprintf_r+0x1170>
   12314:	01096913          	ori	s2,s2,16
   12318:	d06ff06f          	j	1181e <_vfprintf_r+0x13a>
   1231c:	41748c3b          	subw	s8,s1,s7
   12320:	dd805563          	blez	s8,118ea <_vfprintf_r+0x206>
   12324:	42c1                	li	t0,16
   12326:	562e                	lw	a2,232(sp)
   12328:	66e9                	lui	a3,0x1a
   1232a:	0182c463          	blt	t0,s8,12332 <_vfprintf_r+0xc4e>
   1232e:	0000106f          	j	1332e <_vfprintf_r+0x1c4a>
   12332:	f0a6                	sd	s1,96(sp)
   12334:	876a                	mv	a4,s10
   12336:	84e2                	mv	s1,s8
   12338:	8d56                	mv	s10,s5
   1233a:	8c5e                	mv	s8,s7
   1233c:	439d                	li	t2,7
   1233e:	8bca                	mv	s7,s2
   12340:	8ac2                	mv	s5,a6
   12342:	e3868913          	addi	s2,a3,-456 # 19e38 <zeroes.0>
   12346:	a021                	j	1234e <_vfprintf_r+0xc6a>
   12348:	34c1                	addiw	s1,s1,-16
   1234a:	0292db63          	bge	t0,s1,12380 <_vfprintf_r+0xc9c>
   1234e:	07c1                	addi	a5,a5,16
   12350:	2605                	addiw	a2,a2,1
   12352:	01273023          	sd	s2,0(a4)
   12356:	00573423          	sd	t0,8(a4)
   1235a:	f9be                	sd	a5,240(sp)
   1235c:	d5b2                	sw	a2,232(sp)
   1235e:	0741                	addi	a4,a4,16
   12360:	fec3d4e3          	bge	t2,a2,12348 <_vfprintf_r+0xc64>
   12364:	65a2                	ld	a1,8(sp)
   12366:	6502                	ld	a0,0(sp)
   12368:	1190                	addi	a2,sp,224
   1236a:	37a010ef          	jal	136e4 <__sprint_r>
   1236e:	e125                	bnez	a0,123ce <_vfprintf_r+0xcea>
   12370:	42c1                	li	t0,16
   12372:	34c1                	addiw	s1,s1,-16
   12374:	77ce                	ld	a5,240(sp)
   12376:	562e                	lw	a2,232(sp)
   12378:	874e                	mv	a4,s3
   1237a:	439d                	li	t2,7
   1237c:	fc92c9e3          	blt	t0,s1,1234e <_vfprintf_r+0xc6a>
   12380:	86ca                	mv	a3,s2
   12382:	895e                	mv	s2,s7
   12384:	8be2                	mv	s7,s8
   12386:	8c26                	mv	s8,s1
   12388:	7486                	ld	s1,96(sp)
   1238a:	8856                	mv	a6,s5
   1238c:	8aea                	mv	s5,s10
   1238e:	8d3a                	mv	s10,a4
   12390:	97e2                	add	a5,a5,s8
   12392:	2605                	addiw	a2,a2,1
   12394:	00dd3023          	sd	a3,0(s10)
   12398:	018d3423          	sd	s8,8(s10)
   1239c:	f9be                	sd	a5,240(sp)
   1239e:	d5b2                	sw	a2,232(sp)
   123a0:	471d                	li	a4,7
   123a2:	0d41                	addi	s10,s10,16
   123a4:	d4c75363          	bge	a4,a2,118ea <_vfprintf_r+0x206>
   123a8:	65a2                	ld	a1,8(sp)
   123aa:	6502                	ld	a0,0(sp)
   123ac:	1190                	addi	a2,sp,224
   123ae:	f0c2                	sd	a6,96(sp)
   123b0:	334010ef          	jal	136e4 <__sprint_r>
   123b4:	ed09                	bnez	a0,123ce <_vfprintf_r+0xcea>
   123b6:	77ce                	ld	a5,240(sp)
   123b8:	7806                	ld	a6,96(sp)
   123ba:	8d4e                	mv	s10,s3
   123bc:	d2eff06f          	j	118ea <_vfprintf_r+0x206>
   123c0:	65a2                	ld	a1,8(sp)
   123c2:	6502                	ld	a0,0(sp)
   123c4:	1190                	addi	a2,sp,224
   123c6:	31e010ef          	jal	136e4 <__sprint_r>
   123ca:	d6050663          	beqz	a0,11936 <_vfprintf_r+0x252>
   123ce:	64a2                	ld	s1,8(sp)
   123d0:	7582                	ld	a1,32(sp)
   123d2:	c581                	beqz	a1,123da <_vfprintf_r+0xcf6>
   123d4:	6502                	ld	a0,0(sp)
   123d6:	a89fe0ef          	jal	10e5e <_free_r>
   123da:	0104d783          	lhu	a5,16(s1)
   123de:	0407f793          	andi	a5,a5,64
   123e2:	c399                	beqz	a5,123e8 <_vfprintf_r+0xd04>
   123e4:	79d0006f          	j	13380 <_vfprintf_r+0x1c9c>
   123e8:	23013903          	ld	s2,560(sp)
   123ec:	22813983          	ld	s3,552(sp)
   123f0:	22013a03          	ld	s4,544(sp)
   123f4:	21813a83          	ld	s5,536(sp)
   123f8:	20813b83          	ld	s7,520(sp)
   123fc:	20013c03          	ld	s8,512(sp)
   12400:	7cfe                	ld	s9,504(sp)
   12402:	7d5e                	ld	s10,496(sp)
   12404:	7dbe                	ld	s11,488(sp)
   12406:	24813083          	ld	ra,584(sp)
   1240a:	24013403          	ld	s0,576(sp)
   1240e:	6542                	ld	a0,16(sp)
   12410:	23813483          	ld	s1,568(sp)
   12414:	21013b03          	ld	s6,528(sp)
   12418:	25010113          	addi	sp,sp,592
   1241c:	8082                	ret
   1241e:	65a2                	ld	a1,8(sp)
   12420:	6502                	ld	a0,0(sp)
   12422:	1190                	addi	a2,sp,224
   12424:	f0c2                	sd	a6,96(sp)
   12426:	2be010ef          	jal	136e4 <__sprint_r>
   1242a:	f155                	bnez	a0,123ce <_vfprintf_r+0xcea>
   1242c:	77ce                	ld	a5,240(sp)
   1242e:	7806                	ld	a6,96(sp)
   12430:	8d4e                	mv	s10,s3
   12432:	cb0ff06f          	j	118e2 <_vfprintf_r+0x1fe>
   12436:	4c41                	li	s8,16
   12438:	572e                	lw	a4,232(sp)
   1243a:	66e9                	lui	a3,0x1a
   1243c:	696c5ce3          	bge	s8,s6,132d4 <_vfprintf_r+0x1bf0>
   12440:	6da2                	ld	s11,8(sp)
   12442:	4c9d                	li	s9,7
   12444:	e4868913          	addi	s2,a3,-440 # 19e48 <blanks.1>
   12448:	a021                	j	12450 <_vfprintf_r+0xd6c>
   1244a:	3b41                	addiw	s6,s6,-16
   1244c:	036c5a63          	bge	s8,s6,12480 <_vfprintf_r+0xd9c>
   12450:	07c1                	addi	a5,a5,16
   12452:	2705                	addiw	a4,a4,1
   12454:	012d3023          	sd	s2,0(s10)
   12458:	018d3423          	sd	s8,8(s10)
   1245c:	f9be                	sd	a5,240(sp)
   1245e:	d5ba                	sw	a4,232(sp)
   12460:	0d41                	addi	s10,s10,16
   12462:	feecd4e3          	bge	s9,a4,1244a <_vfprintf_r+0xd66>
   12466:	6502                	ld	a0,0(sp)
   12468:	1190                	addi	a2,sp,224
   1246a:	85ee                	mv	a1,s11
   1246c:	278010ef          	jal	136e4 <__sprint_r>
   12470:	62051463          	bnez	a0,12a98 <_vfprintf_r+0x13b4>
   12474:	3b41                	addiw	s6,s6,-16
   12476:	77ce                	ld	a5,240(sp)
   12478:	572e                	lw	a4,232(sp)
   1247a:	8d4e                	mv	s10,s3
   1247c:	fd6c4ae3          	blt	s8,s6,12450 <_vfprintf_r+0xd6c>
   12480:	86ca                	mv	a3,s2
   12482:	97da                	add	a5,a5,s6
   12484:	2705                	addiw	a4,a4,1
   12486:	00dd3023          	sd	a3,0(s10)
   1248a:	f9be                	sd	a5,240(sp)
   1248c:	d5ba                	sw	a4,232(sp)
   1248e:	016d3423          	sd	s6,8(s10)
   12492:	469d                	li	a3,7
   12494:	c8e6d863          	bge	a3,a4,11924 <_vfprintf_r+0x240>
   12498:	65a2                	ld	a1,8(sp)
   1249a:	6502                	ld	a0,0(sp)
   1249c:	1190                	addi	a2,sp,224
   1249e:	246010ef          	jal	136e4 <__sprint_r>
   124a2:	f515                	bnez	a0,123ce <_vfprintf_r+0xcea>
   124a4:	77ce                	ld	a5,240(sp)
   124a6:	c7eff06f          	j	11924 <_vfprintf_r+0x240>
   124aa:	15c10f93          	addi	t6,sp,348
   124ae:	887e                	mv	a6,t6
   124b0:	00777793          	andi	a5,a4,7
   124b4:	86c2                	mv	a3,a6
   124b6:	03078793          	addi	a5,a5,48
   124ba:	830d                	srli	a4,a4,0x3
   124bc:	fef80fa3          	sb	a5,-1(a6)
   124c0:	187d                	addi	a6,a6,-1
   124c2:	f77d                	bnez	a4,124b0 <_vfprintf_r+0xdcc>
   124c4:	fd078793          	addi	a5,a5,-48
   124c8:	00f037b3          	snez	a5,a5
   124cc:	00f977b3          	and	a5,s2,a5
   124d0:	03000713          	li	a4,48
   124d4:	58079063          	bnez	a5,12a54 <_vfprintf_r+0x1370>
   124d8:	410f8cbb          	subw	s9,t6,a6
   124dc:	88da                	mv	a7,s6
   124de:	1f9b4563          	blt	s6,s9,126c8 <_vfprintf_r+0xfe4>
   124e2:	00088b9b          	sext.w	s7,a7
   124e6:	f002                	sd	zero,32(sp)
   124e8:	e082                	sd	zero,64(sp)
   124ea:	e482                	sd	zero,72(sp)
   124ec:	fc02                	sd	zero,56(sp)
   124ee:	ba0ff06f          	j	1188e <_vfprintf_r+0x1aa>
   124f2:	564a                	lw	a2,176(sp)
   124f4:	4ec05263          	blez	a2,129d8 <_vfprintf_r+0x12f4>
   124f8:	76e2                	ld	a3,56(sp)
   124fa:	7642                	ld	a2,48(sp)
   124fc:	8736                	mv	a4,a3
   124fe:	30d64f63          	blt	a2,a3,1281c <_vfprintf_r+0x1138>
   12502:	00070c9b          	sext.w	s9,a4
   12506:	01905f63          	blez	s9,12524 <_vfprintf_r+0xe40>
   1250a:	572e                	lw	a4,232(sp)
   1250c:	97e6                	add	a5,a5,s9
   1250e:	010d3023          	sd	a6,0(s10)
   12512:	2705                	addiw	a4,a4,1
   12514:	019d3423          	sd	s9,8(s10)
   12518:	f9be                	sd	a5,240(sp)
   1251a:	d5ba                	sw	a4,232(sp)
   1251c:	469d                	li	a3,7
   1251e:	0d41                	addi	s10,s10,16
   12520:	1ce6cbe3          	blt	a3,a4,12ef6 <_vfprintf_r+0x1812>
   12524:	8b66                	mv	s6,s9
   12526:	360cce63          	bltz	s9,128a2 <_vfprintf_r+0x11be>
   1252a:	7762                	ld	a4,56(sp)
   1252c:	41670b3b          	subw	s6,a4,s6
   12530:	39604d63          	bgtz	s6,128ca <_vfprintf_r+0x11e6>
   12534:	76e2                	ld	a3,56(sp)
   12536:	40097713          	andi	a4,s2,1024
   1253a:	00d80cb3          	add	s9,a6,a3
   1253e:	7e071963          	bnez	a4,12d30 <_vfprintf_r+0x164c>
   12542:	5b4a                	lw	s6,176(sp)
   12544:	76c2                	ld	a3,48(sp)
   12546:	00db4663          	blt	s6,a3,12552 <_vfprintf_r+0xe6e>
   1254a:	00197713          	andi	a4,s2,1
   1254e:	200702e3          	beqz	a4,12f52 <_vfprintf_r+0x186e>
   12552:	66c6                	ld	a3,80(sp)
   12554:	572e                	lw	a4,232(sp)
   12556:	6666                	ld	a2,88(sp)
   12558:	97b6                	add	a5,a5,a3
   1255a:	2705                	addiw	a4,a4,1
   1255c:	00dd3423          	sd	a3,8(s10)
   12560:	00cd3023          	sd	a2,0(s10)
   12564:	f9be                	sd	a5,240(sp)
   12566:	d5ba                	sw	a4,232(sp)
   12568:	469d                	li	a3,7
   1256a:	0d41                	addi	s10,s10,16
   1256c:	40e6cde3          	blt	a3,a4,13186 <_vfprintf_r+0x1aa2>
   12570:	7742                	ld	a4,48(sp)
   12572:	983a                	add	a6,a6,a4
   12574:	41980c33          	sub	s8,a6,s9
   12578:	41670b3b          	subw	s6,a4,s6
   1257c:	000c071b          	sext.w	a4,s8
   12580:	00eb5363          	bge	s6,a4,12586 <_vfprintf_r+0xea2>
   12584:	8c5a                	mv	s8,s6
   12586:	2c01                	sext.w	s8,s8
   12588:	01805f63          	blez	s8,125a6 <_vfprintf_r+0xec2>
   1258c:	572e                	lw	a4,232(sp)
   1258e:	97e2                	add	a5,a5,s8
   12590:	019d3023          	sd	s9,0(s10)
   12594:	2705                	addiw	a4,a4,1
   12596:	018d3423          	sd	s8,8(s10)
   1259a:	f9be                	sd	a5,240(sp)
   1259c:	d5ba                	sw	a4,232(sp)
   1259e:	469d                	li	a3,7
   125a0:	0d41                	addi	s10,s10,16
   125a2:	4ce6c1e3          	blt	a3,a4,13264 <_vfprintf_r+0x1b80>
   125a6:	8762                	mv	a4,s8
   125a8:	000c5363          	bgez	s8,125ae <_vfprintf_r+0xeca>
   125ac:	4701                	li	a4,0
   125ae:	40eb0b3b          	subw	s6,s6,a4
   125b2:	b7605163          	blez	s6,11914 <_vfprintf_r+0x230>
   125b6:	4c41                	li	s8,16
   125b8:	572e                	lw	a4,232(sp)
   125ba:	66e9                	lui	a3,0x1a
   125bc:	2b6c56e3          	bge	s8,s6,13068 <_vfprintf_r+0x1984>
   125c0:	8656                	mv	a2,s5
   125c2:	4c9d                	li	s9,7
   125c4:	8aca                	mv	s5,s2
   125c6:	e3868d93          	addi	s11,a3,-456 # 19e38 <zeroes.0>
   125ca:	8926                	mv	s2,s1
   125cc:	84da                	mv	s1,s6
   125ce:	8b32                	mv	s6,a2
   125d0:	a021                	j	125d8 <_vfprintf_r+0xef4>
   125d2:	34c1                	addiw	s1,s1,-16
   125d4:	4c9c5463          	bge	s8,s1,12a9c <_vfprintf_r+0x13b8>
   125d8:	07c1                	addi	a5,a5,16
   125da:	2705                	addiw	a4,a4,1
   125dc:	01bd3023          	sd	s11,0(s10)
   125e0:	018d3423          	sd	s8,8(s10)
   125e4:	f9be                	sd	a5,240(sp)
   125e6:	d5ba                	sw	a4,232(sp)
   125e8:	0d41                	addi	s10,s10,16
   125ea:	feecd4e3          	bge	s9,a4,125d2 <_vfprintf_r+0xeee>
   125ee:	65a2                	ld	a1,8(sp)
   125f0:	6502                	ld	a0,0(sp)
   125f2:	1190                	addi	a2,sp,224
   125f4:	0f0010ef          	jal	136e4 <__sprint_r>
   125f8:	dc051be3          	bnez	a0,123ce <_vfprintf_r+0xcea>
   125fc:	77ce                	ld	a5,240(sp)
   125fe:	572e                	lw	a4,232(sp)
   12600:	8d4e                	mv	s10,s3
   12602:	bfc1                	j	125d2 <_vfprintf_r+0xeee>
   12604:	55ae                	lw	a1,232(sp)
   12606:	baed                	j	12000 <_vfprintf_r+0x91c>
   12608:	00e976b3          	and	a3,s2,a4
   1260c:	e8069f63          	bnez	a3,11caa <_vfprintf_r+0x5c6>
   12610:	010d3023          	sd	a6,0(s10)
   12614:	00ed3423          	sd	a4,8(s10)
   12618:	f9e6                	sd	s9,240(sp)
   1261a:	d5da                	sw	s6,232(sp)
   1261c:	479d                	li	a5,7
   1261e:	ef67d863          	bge	a5,s6,11d0e <_vfprintf_r+0x62a>
   12622:	65a2                	ld	a1,8(sp)
   12624:	6502                	ld	a0,0(sp)
   12626:	1190                	addi	a2,sp,224
   12628:	0bc010ef          	jal	136e4 <__sprint_r>
   1262c:	da0511e3          	bnez	a0,123ce <_vfprintf_r+0xcea>
   12630:	7cce                	ld	s9,240(sp)
   12632:	5b2e                	lw	s6,232(sp)
   12634:	8c4e                	mv	s8,s3
   12636:	ed8ff06f          	j	11d0e <_vfprintf_r+0x62a>
   1263a:	4c81                	li	s9,0
   1263c:	4b01                	li	s6,0
   1263e:	e082                	sd	zero,64(sp)
   12640:	e482                	sd	zero,72(sp)
   12642:	fc02                	sd	zero,56(sp)
   12644:	f002                	sd	zero,32(sp)
   12646:	15c10813          	addi	a6,sp,348
   1264a:	a44ff06f          	j	1188e <_vfprintf_r+0x1aa>
   1264e:	7742                	ld	a4,48(sp)
   12650:	4785                	li	a5,1
   12652:	eae7de63          	bge	a5,a4,11d0e <_vfprintf_r+0x62a>
   12656:	47c5                	li	a5,17
   12658:	66e9                	lui	a3,0x1a
   1265a:	6ce7d3e3          	bge	a5,a4,13520 <_vfprintf_r+0x1e3c>
   1265e:	8656                	mv	a2,s5
   12660:	8766                	mv	a4,s9
   12662:	8aa6                	mv	s5,s1
   12664:	8cde                	mv	s9,s7
   12666:	84ea                	mv	s1,s10
   12668:	8bca                	mv	s7,s2
   1266a:	4dc1                	li	s11,16
   1266c:	479d                	li	a5,7
   1266e:	e3868913          	addi	s2,a3,-456 # 19e38 <zeroes.0>
   12672:	8d32                	mv	s10,a2
   12674:	a021                	j	1267c <_vfprintf_r+0xf98>
   12676:	34c1                	addiw	s1,s1,-16
   12678:	4c9dda63          	bge	s11,s1,12b4c <_vfprintf_r+0x1468>
   1267c:	0741                	addi	a4,a4,16
   1267e:	2b05                	addiw	s6,s6,1
   12680:	012c3023          	sd	s2,0(s8)
   12684:	01bc3423          	sd	s11,8(s8)
   12688:	f9ba                	sd	a4,240(sp)
   1268a:	d5da                	sw	s6,232(sp)
   1268c:	0c41                	addi	s8,s8,16
   1268e:	ff67d4e3          	bge	a5,s6,12676 <_vfprintf_r+0xf92>
   12692:	65a2                	ld	a1,8(sp)
   12694:	6502                	ld	a0,0(sp)
   12696:	1190                	addi	a2,sp,224
   12698:	04c010ef          	jal	136e4 <__sprint_r>
   1269c:	d20519e3          	bnez	a0,123ce <_vfprintf_r+0xcea>
   126a0:	774e                	ld	a4,240(sp)
   126a2:	5b2e                	lw	s6,232(sp)
   126a4:	8c4e                	mv	s8,s3
   126a6:	479d                	li	a5,7
   126a8:	b7f9                	j	12676 <_vfprintf_r+0xf92>
   126aa:	00197713          	andi	a4,s2,1
   126ae:	a6070363          	beqz	a4,11914 <_vfprintf_r+0x230>
   126b2:	b899                	j	11f08 <_vfprintf_r+0x824>
   126b4:	07a1                	addi	a5,a5,8
   126b6:	000ac303          	lbu	t1,0(s5)
   126ba:	ec3e                	sd	a5,24(sp)
   126bc:	962ff06f          	j	1181e <_vfprintf_r+0x13a>
   126c0:	86e2                	mv	a3,s8
   126c2:	4c01                	li	s8,0
   126c4:	9e0ff06f          	j	118a4 <_vfprintf_r+0x1c0>
   126c8:	88e6                	mv	a7,s9
   126ca:	00088b9b          	sext.w	s7,a7
   126ce:	f002                	sd	zero,32(sp)
   126d0:	e082                	sd	zero,64(sp)
   126d2:	e482                	sd	zero,72(sp)
   126d4:	fc02                	sd	zero,56(sp)
   126d6:	9b8ff06f          	j	1188e <_vfprintf_r+0x1aa>
   126da:	6762                	ld	a4,24(sp)
   126dc:	0a0103a3          	sb	zero,167(sp)
   126e0:	8f4a                	mv	t5,s2
   126e2:	00073b83          	ld	s7,0(a4)
   126e6:	a40b56e3          	bgez	s6,12132 <_vfprintf_r+0xa4e>
   126ea:	67e2                	ld	a5,24(sp)
   126ec:	4ca5                	li	s9,9
   126ee:	897a                	mv	s2,t5
   126f0:	07a1                	addi	a5,a5,8
   126f2:	ec3e                	sd	a5,24(sp)
   126f4:	8d7cf4e3          	bgeu	s9,s7,11fbc <_vfprintf_r+0x8d8>
   126f8:	ccccd7b7          	lui	a5,0xccccd
   126fc:	ccd78793          	addi	a5,a5,-819 # ffffffffcccccccd <__BSS_END__+0xffffffffcccb07a5>
   12700:	02079c13          	slli	s8,a5,0x20
   12704:	15c10f93          	addi	t6,sp,348
   12708:	7366                	ld	t1,120(sp)
   1270a:	9c3e                	add	s8,s8,a5
   1270c:	877e                	mv	a4,t6
   1270e:	40097893          	andi	a7,s2,1024
   12712:	4601                	li	a2,0
   12714:	a809                	j	12726 <_vfprintf_r+0x1042>
   12716:	85de                	mv	a1,s7
   12718:	8742                	mv	a4,a6
   1271a:	038bbbb3          	mulhu	s7,s7,s8
   1271e:	003bdb93          	srli	s7,s7,0x3
   12722:	04bcf363          	bgeu	s9,a1,12768 <_vfprintf_r+0x1084>
   12726:	038bb6b3          	mulhu	a3,s7,s8
   1272a:	fff70813          	addi	a6,a4,-1
   1272e:	2605                	addiw	a2,a2,1
   12730:	85de                	mv	a1,s7
   12732:	828d                	srli	a3,a3,0x3
   12734:	00269793          	slli	a5,a3,0x2
   12738:	97b6                	add	a5,a5,a3
   1273a:	0786                	slli	a5,a5,0x1
   1273c:	40fb87b3          	sub	a5,s7,a5
   12740:	0307879b          	addiw	a5,a5,48
   12744:	fef70fa3          	sb	a5,-1(a4)
   12748:	8742                	mv	a4,a6
   1274a:	fc0888e3          	beqz	a7,1271a <_vfprintf_r+0x1036>
   1274e:	00034783          	lbu	a5,0(t1)
   12752:	f0178713          	addi	a4,a5,-255
   12756:	8f91                	sub	a5,a5,a2
   12758:	00e03733          	snez	a4,a4
   1275c:	0017b793          	seqz	a5,a5
   12760:	8ff9                	and	a5,a5,a4
   12762:	dbd5                	beqz	a5,12716 <_vfprintf_r+0x1032>
   12764:	297ceee3          	bltu	s9,s7,13200 <_vfprintf_r+0x1b1c>
   12768:	fc9a                	sd	t1,120(sp)
   1276a:	f832                	sd	a2,48(sp)
   1276c:	410f8cbb          	subw	s9,t6,a6
   12770:	88da                	mv	a7,s6
   12772:	019b5363          	bge	s6,s9,12778 <_vfprintf_r+0x1094>
   12776:	88e6                	mv	a7,s9
   12778:	0a714603          	lbu	a2,167(sp)
   1277c:	f002                	sd	zero,32(sp)
   1277e:	e082                	sd	zero,64(sp)
   12780:	e482                	sd	zero,72(sp)
   12782:	fc02                	sd	zero,56(sp)
   12784:	00088b9b          	sext.w	s7,a7
   12788:	4681                	li	a3,0
   1278a:	cc060463          	beqz	a2,11c52 <_vfprintf_r+0x56e>
   1278e:	b0b5                	j	11ffa <_vfprintf_r+0x916>
   12790:	88ca                	mv	a7,s2
   12792:	b4b1                	j	121de <_vfprintf_r+0xafa>
   12794:	629c                	ld	a5,0(a3)
   12796:	66c2                	ld	a3,16(sp)
   12798:	e394                	sd	a3,0(a5)
   1279a:	ec3a                	sd	a4,24(sp)
   1279c:	80eff06f          	j	117aa <_vfprintf_r+0xc6>
   127a0:	67e2                	ld	a5,24(sp)
   127a2:	00878693          	addi	a3,a5,8
   127a6:	67e2                	ld	a5,24(sp)
   127a8:	897a                	mv	s2,t5
   127aa:	ec36                	sd	a3,24(sp)
   127ac:	639c                	ld	a5,0(a5)
   127ae:	8bbe                	mv	s7,a5
   127b0:	e28ff06f          	j	11dd8 <_vfprintf_r+0x6f4>
   127b4:	67e2                	ld	a5,24(sp)
   127b6:	07bd                	addi	a5,a5,15
   127b8:	9bc1                	andi	a5,a5,-16
   127ba:	01078713          	addi	a4,a5,16
   127be:	6388                	ld	a0,0(a5)
   127c0:	678c                	ld	a1,8(a5)
   127c2:	ec3a                	sd	a4,24(sp)
   127c4:	9feff06f          	j	119c2 <_vfprintf_r+0x2de>
   127c8:	4885                	li	a7,1
   127ca:	801ff06f          	j	11fca <_vfprintf_r+0x8e6>
   127ce:	65e9                	lui	a1,0x1a
   127d0:	ec32                	sd	a2,24(sp)
   127d2:	00296913          	ori	s2,s2,2
   127d6:	b7058593          	addi	a1,a1,-1168 # 19b70 <__clzdi2+0x10a>
   127da:	4601                	li	a2,0
   127dc:	4689                	li	a3,2
   127de:	07800d93          	li	s11,120
   127e2:	15c10f93          	addi	t6,sp,348
   127e6:	887e                	mv	a6,t6
   127e8:	00f7f713          	andi	a4,a5,15
   127ec:	972e                	add	a4,a4,a1
   127ee:	00074703          	lbu	a4,0(a4)
   127f2:	8391                	srli	a5,a5,0x4
   127f4:	187d                	addi	a6,a6,-1
   127f6:	00e80023          	sb	a4,0(a6)
   127fa:	f7fd                	bnez	a5,127e8 <_vfprintf_r+0x1104>
   127fc:	410f8cbb          	subw	s9,t6,a6
   12800:	88da                	mv	a7,s6
   12802:	019b5363          	bge	s6,s9,12808 <_vfprintf_r+0x1124>
   12806:	88e6                	mv	a7,s9
   12808:	f002                	sd	zero,32(sp)
   1280a:	e082                	sd	zero,64(sp)
   1280c:	e482                	sd	zero,72(sp)
   1280e:	fc02                	sd	zero,56(sp)
   12810:	00088b9b          	sext.w	s7,a7
   12814:	c2060f63          	beqz	a2,11c52 <_vfprintf_r+0x56e>
   12818:	fe2ff06f          	j	11ffa <_vfprintf_r+0x916>
   1281c:	8732                	mv	a4,a2
   1281e:	00070c9b          	sext.w	s9,a4
   12822:	cf9044e3          	bgtz	s9,1250a <_vfprintf_r+0xe26>
   12826:	b9fd                	j	12524 <_vfprintf_r+0xe40>
   12828:	5b7d                	li	s6,-1
   1282a:	8ab2                	mv	s5,a2
   1282c:	ff9fe06f          	j	11824 <_vfprintf_r+0x140>
   12830:	001ac303          	lbu	t1,1(s5)
   12834:	20096913          	ori	s2,s2,512
   12838:	0a85                	addi	s5,s5,1
   1283a:	fe5fe06f          	j	1181e <_vfprintf_r+0x13a>
   1283e:	65a2                	ld	a1,8(sp)
   12840:	6502                	ld	a0,0(sp)
   12842:	1190                	addi	a2,sp,224
   12844:	6a1000ef          	jal	136e4 <__sprint_r>
   12848:	b80513e3          	bnez	a0,123ce <_vfprintf_r+0xcea>
   1284c:	77ce                	ld	a5,240(sp)
   1284e:	8d4e                	mv	s10,s3
   12850:	ed6ff06f          	j	11f26 <_vfprintf_r+0x842>
   12854:	001ac303          	lbu	t1,1(s5)
   12858:	02096913          	ori	s2,s2,32
   1285c:	0a85                	addi	s5,s5,1
   1285e:	fc1fe06f          	j	1181e <_vfprintf_r+0x13a>
   12862:	65e9                	lui	a1,0x1a
   12864:	b8858593          	addi	a1,a1,-1144 # 19b88 <__clzdi2+0x122>
   12868:	6762                	ld	a4,24(sp)
   1286a:	02097793          	andi	a5,s2,32
   1286e:	00870613          	addi	a2,a4,8
   12872:	c3f9                	beqz	a5,12938 <_vfprintf_r+0x1254>
   12874:	631c                	ld	a5,0(a4)
   12876:	00f03733          	snez	a4,a5
   1287a:	00e976b3          	and	a3,s2,a4
   1287e:	eae1                	bnez	a3,1294e <_vfprintf_r+0x126a>
   12880:	0a0103a3          	sb	zero,167(sp)
   12884:	120b4163          	bltz	s6,129a6 <_vfprintf_r+0x12c2>
   12888:	00eb6733          	or	a4,s6,a4
   1288c:	b7f97913          	andi	s2,s2,-1153
   12890:	4681                	li	a3,0
   12892:	a20710e3          	bnez	a4,122b2 <_vfprintf_r+0xbce>
   12896:	ec32                	sd	a2,24(sp)
   12898:	b075                	j	12144 <_vfprintf_r+0xa60>
   1289a:	65e9                	lui	a1,0x1a
   1289c:	b7058593          	addi	a1,a1,-1168 # 19b70 <__clzdi2+0x10a>
   128a0:	b7e1                	j	12868 <_vfprintf_r+0x1184>
   128a2:	4b01                	li	s6,0
   128a4:	b159                	j	1252a <_vfprintf_r+0xe46>
   128a6:	4799                	li	a5,6
   128a8:	88da                	mv	a7,s6
   128aa:	6567e463          	bltu	a5,s6,12ef2 <_vfprintf_r+0x180e>
   128ae:	00088b9b          	sext.w	s7,a7
   128b2:	6869                	lui	a6,0x1a
   128b4:	ec62                	sd	s8,24(sp)
   128b6:	8cde                	mv	s9,s7
   128b8:	ba080813          	addi	a6,a6,-1120 # 19ba0 <__clzdi2+0x13a>
   128bc:	f002                	sd	zero,32(sp)
   128be:	4b01                	li	s6,0
   128c0:	e082                	sd	zero,64(sp)
   128c2:	e482                	sd	zero,72(sp)
   128c4:	fc02                	sd	zero,56(sp)
   128c6:	fc9fe06f          	j	1188e <_vfprintf_r+0x1aa>
   128ca:	4dc1                	li	s11,16
   128cc:	572e                	lw	a4,232(sp)
   128ce:	66e9                	lui	a3,0x1a
   128d0:	4d6ddce3          	bge	s11,s6,135a8 <_vfprintf_r+0x1ec4>
   128d4:	85ca                	mv	a1,s2
   128d6:	866a                	mv	a2,s10
   128d8:	8926                	mv	s2,s1
   128da:	8d56                	mv	s10,s5
   128dc:	84da                	mv	s1,s6
   128de:	4c9d                	li	s9,7
   128e0:	8ac2                	mv	s5,a6
   128e2:	e3868c13          	addi	s8,a3,-456 # 19e38 <zeroes.0>
   128e6:	8b2e                	mv	s6,a1
   128e8:	a021                	j	128f0 <_vfprintf_r+0x120c>
   128ea:	34c1                	addiw	s1,s1,-16
   128ec:	5c9dd263          	bge	s11,s1,12eb0 <_vfprintf_r+0x17cc>
   128f0:	07c1                	addi	a5,a5,16
   128f2:	2705                	addiw	a4,a4,1
   128f4:	01863023          	sd	s8,0(a2)
   128f8:	01b63423          	sd	s11,8(a2)
   128fc:	f9be                	sd	a5,240(sp)
   128fe:	d5ba                	sw	a4,232(sp)
   12900:	0641                	addi	a2,a2,16
   12902:	feecd4e3          	bge	s9,a4,128ea <_vfprintf_r+0x1206>
   12906:	65a2                	ld	a1,8(sp)
   12908:	6502                	ld	a0,0(sp)
   1290a:	1190                	addi	a2,sp,224
   1290c:	5d9000ef          	jal	136e4 <__sprint_r>
   12910:	aa051fe3          	bnez	a0,123ce <_vfprintf_r+0xcea>
   12914:	77ce                	ld	a5,240(sp)
   12916:	572e                	lw	a4,232(sp)
   12918:	864e                	mv	a2,s3
   1291a:	bfc1                	j	128ea <_vfprintf_r+0x1206>
   1291c:	20097693          	andi	a3,s2,512
   12920:	0a0103a3          	sb	zero,167(sp)
   12924:	67e2                	ld	a5,24(sp)
   12926:	64068763          	beqz	a3,12f74 <_vfprintf_r+0x1890>
   1292a:	0007cb83          	lbu	s7,0(a5)
   1292e:	920b58e3          	bgez	s6,1225e <_vfprintf_r+0xb7a>
   12932:	ec3a                	sd	a4,24(sp)
   12934:	e82ff06f          	j	11fb6 <_vfprintf_r+0x8d2>
   12938:	01097793          	andi	a5,s2,16
   1293c:	10078463          	beqz	a5,12a44 <_vfprintf_r+0x1360>
   12940:	67e2                	ld	a5,24(sp)
   12942:	639c                	ld	a5,0(a5)
   12944:	00f03733          	snez	a4,a5
   12948:	00e976b3          	and	a3,s2,a4
   1294c:	da95                	beqz	a3,12880 <_vfprintf_r+0x119c>
   1294e:	03000713          	li	a4,48
   12952:	0bb104a3          	sb	s11,169(sp)
   12956:	0a0103a3          	sb	zero,167(sp)
   1295a:	0ae10423          	sb	a4,168(sp)
   1295e:	3c0b4163          	bltz	s6,12d20 <_vfprintf_r+0x163c>
   12962:	b7f97f13          	andi	t5,s2,-1153
   12966:	002f6913          	ori	s2,t5,2
   1296a:	4689                	li	a3,2
   1296c:	b299                	j	122b2 <_vfprintf_r+0xbce>
   1296e:	65a2                	ld	a1,8(sp)
   12970:	6502                	ld	a0,0(sp)
   12972:	1190                	addi	a2,sp,224
   12974:	fc42                	sd	a6,56(sp)
   12976:	56f000ef          	jal	136e4 <__sprint_r>
   1297a:	a4051ae3          	bnez	a0,123ce <_vfprintf_r+0xcea>
   1297e:	7cce                	ld	s9,240(sp)
   12980:	5b2e                	lw	s6,232(sp)
   12982:	7862                	ld	a6,56(sp)
   12984:	8c4e                	mv	s8,s3
   12986:	b38ff06f          	j	11cbe <_vfprintf_r+0x5da>
   1298a:	65a2                	ld	a1,8(sp)
   1298c:	6502                	ld	a0,0(sp)
   1298e:	1190                	addi	a2,sp,224
   12990:	fc42                	sd	a6,56(sp)
   12992:	553000ef          	jal	136e4 <__sprint_r>
   12996:	a2051ce3          	bnez	a0,123ce <_vfprintf_r+0xcea>
   1299a:	7cce                	ld	s9,240(sp)
   1299c:	5b2e                	lw	s6,232(sp)
   1299e:	7862                	ld	a6,56(sp)
   129a0:	8c4e                	mv	s8,s3
   129a2:	b38ff06f          	j	11cda <_vfprintf_r+0x5f6>
   129a6:	ec32                	sd	a2,24(sp)
   129a8:	bff97913          	andi	s2,s2,-1025
   129ac:	4601                	li	a2,0
   129ae:	bd15                	j	127e2 <_vfprintf_r+0x10fe>
   129b0:	65a2                	ld	a1,8(sp)
   129b2:	6502                	ld	a0,0(sp)
   129b4:	1190                	addi	a2,sp,224
   129b6:	f0c2                	sd	a6,96(sp)
   129b8:	52d000ef          	jal	136e4 <__sprint_r>
   129bc:	a00519e3          	bnez	a0,123ce <_vfprintf_r+0xcea>
   129c0:	0a714703          	lbu	a4,167(sp)
   129c4:	77ce                	ld	a5,240(sp)
   129c6:	7806                	ld	a6,96(sp)
   129c8:	16070563          	beqz	a4,12b32 <_vfprintf_r+0x144e>
   129cc:	86e2                	mv	a3,s8
   129ce:	572e                	lw	a4,232(sp)
   129d0:	4c01                	li	s8,0
   129d2:	8d4e                	mv	s10,s3
   129d4:	ed1fe06f          	j	118a4 <_vfprintf_r+0x1c0>
   129d8:	572e                	lw	a4,232(sp)
   129da:	66e9                	lui	a3,0x1a
   129dc:	ba868693          	addi	a3,a3,-1112 # 19ba8 <__clzdi2+0x142>
   129e0:	00dd3023          	sd	a3,0(s10)
   129e4:	0785                	addi	a5,a5,1
   129e6:	4685                	li	a3,1
   129e8:	2705                	addiw	a4,a4,1
   129ea:	00dd3423          	sd	a3,8(s10)
   129ee:	f9be                	sd	a5,240(sp)
   129f0:	d5ba                	sw	a4,232(sp)
   129f2:	469d                	li	a3,7
   129f4:	0d41                	addi	s10,s10,16
   129f6:	76e6cb63          	blt	a3,a4,1316c <_vfprintf_r+0x1a88>
   129fa:	7742                	ld	a4,48(sp)
   129fc:	8f51                	or	a4,a4,a2
   129fe:	50070963          	beqz	a4,12f10 <_vfprintf_r+0x182c>
   12a02:	66c6                	ld	a3,80(sp)
   12a04:	572e                	lw	a4,232(sp)
   12a06:	65e6                	ld	a1,88(sp)
   12a08:	97b6                	add	a5,a5,a3
   12a0a:	2705                	addiw	a4,a4,1
   12a0c:	00dd3423          	sd	a3,8(s10)
   12a10:	00bd3023          	sd	a1,0(s10)
   12a14:	f9be                	sd	a5,240(sp)
   12a16:	d5ba                	sw	a4,232(sp)
   12a18:	469d                	li	a3,7
   12a1a:	0d41                	addi	s10,s10,16
   12a1c:	50e6cd63          	blt	a3,a4,12f36 <_vfprintf_r+0x1852>
   12a20:	060641e3          	bltz	a2,13282 <_vfprintf_r+0x1b9e>
   12a24:	76c2                	ld	a3,48(sp)
   12a26:	2705                	addiw	a4,a4,1
   12a28:	d5ba                	sw	a4,232(sp)
   12a2a:	97b6                	add	a5,a5,a3
   12a2c:	00dd3423          	sd	a3,8(s10)
   12a30:	f9be                	sd	a5,240(sp)
   12a32:	010d3023          	sd	a6,0(s10)
   12a36:	469d                	li	a3,7
   12a38:	00e6c463          	blt	a3,a4,12a40 <_vfprintf_r+0x135c>
   12a3c:	ed7fe06f          	j	11912 <_vfprintf_r+0x22e>
   12a40:	aeeff06f          	j	11d2e <_vfprintf_r+0x64a>
   12a44:	04097793          	andi	a5,s2,64
   12a48:	12078663          	beqz	a5,12b74 <_vfprintf_r+0x1490>
   12a4c:	67e2                	ld	a5,24(sp)
   12a4e:	0007d783          	lhu	a5,0(a5)
   12a52:	b515                	j	12876 <_vfprintf_r+0x1192>
   12a54:	16f9                	addi	a3,a3,-2
   12a56:	40df8cbb          	subw	s9,t6,a3
   12a5a:	fee80fa3          	sb	a4,-1(a6)
   12a5e:	88da                	mv	a7,s6
   12a60:	019b5363          	bge	s6,s9,12a66 <_vfprintf_r+0x1382>
   12a64:	88e6                	mv	a7,s9
   12a66:	00088b9b          	sext.w	s7,a7
   12a6a:	8836                	mv	a6,a3
   12a6c:	f002                	sd	zero,32(sp)
   12a6e:	e082                	sd	zero,64(sp)
   12a70:	e482                	sd	zero,72(sp)
   12a72:	fc02                	sd	zero,56(sp)
   12a74:	e1bfe06f          	j	1188e <_vfprintf_r+0x1aa>
   12a78:	6502                	ld	a0,0(sp)
   12a7a:	ba5fd0ef          	jal	1061e <__sinit>
   12a7e:	ca3fe06f          	j	11720 <_vfprintf_r+0x3c>
   12a82:	65a2                	ld	a1,8(sp)
   12a84:	6502                	ld	a0,0(sp)
   12a86:	1190                	addi	a2,sp,224
   12a88:	45d000ef          	jal	136e4 <__sprint_r>
   12a8c:	940511e3          	bnez	a0,123ce <_vfprintf_r+0xcea>
   12a90:	77ce                	ld	a5,240(sp)
   12a92:	8d4e                	mv	s10,s3
   12a94:	c6cff06f          	j	11f00 <_vfprintf_r+0x81c>
   12a98:	84ee                	mv	s1,s11
   12a9a:	ba1d                	j	123d0 <_vfprintf_r+0xcec>
   12a9c:	865a                	mv	a2,s6
   12a9e:	86ee                	mv	a3,s11
   12aa0:	8b26                	mv	s6,s1
   12aa2:	84ca                	mv	s1,s2
   12aa4:	8956                	mv	s2,s5
   12aa6:	8ab2                	mv	s5,a2
   12aa8:	97da                	add	a5,a5,s6
   12aaa:	2705                	addiw	a4,a4,1
   12aac:	f9be                	sd	a5,240(sp)
   12aae:	d5ba                	sw	a4,232(sp)
   12ab0:	00dd3023          	sd	a3,0(s10)
   12ab4:	016d3423          	sd	s6,8(s10)
   12ab8:	469d                	li	a3,7
   12aba:	00e6c463          	blt	a3,a4,12ac2 <_vfprintf_r+0x13de>
   12abe:	e55fe06f          	j	11912 <_vfprintf_r+0x22e>
   12ac2:	a6cff06f          	j	11d2e <_vfprintf_r+0x64a>
   12ac6:	654e                	ld	a0,208(sp)
   12ac8:	65ee                	ld	a1,216(sp)
   12aca:	4601                	li	a2,0
   12acc:	4681                	li	a3,0
   12ace:	f7f97913          	andi	s2,s2,-129
   12ad2:	6cb050ef          	jal	1899c <__letf2>
   12ad6:	6e054963          	bltz	a0,131c8 <_vfprintf_r+0x1ae4>
   12ada:	04700713          	li	a4,71
   12ade:	0a714783          	lbu	a5,167(sp)
   12ae2:	51b74663          	blt	a4,s11,12fee <_vfprintf_r+0x190a>
   12ae6:	6869                	lui	a6,0x1a
   12ae8:	b5080813          	addi	a6,a6,-1200 # 19b50 <__clzdi2+0xea>
   12aec:	10079663          	bnez	a5,12bf8 <_vfprintf_r+0x1514>
   12af0:	4c8d                	li	s9,3
   12af2:	8be6                	mv	s7,s9
   12af4:	b3e1                	j	128bc <_vfprintf_r+0x11d8>
   12af6:	77ce                	ld	a5,240(sp)
   12af8:	64a2                	ld	s1,8(sp)
   12afa:	8e0780e3          	beqz	a5,123da <_vfprintf_r+0xcf6>
   12afe:	6502                	ld	a0,0(sp)
   12b00:	1190                	addi	a2,sp,224
   12b02:	85a6                	mv	a1,s1
   12b04:	3e1000ef          	jal	136e4 <__sprint_r>
   12b08:	b8c9                	j	123da <_vfprintf_r+0xcf6>
   12b0a:	8542                	mv	a0,a6
   12b0c:	ec42                	sd	a6,24(sp)
   12b0e:	8fcfe0ef          	jal	10c0a <strlen>
   12b12:	00050c9b          	sext.w	s9,a0
   12b16:	6862                	ld	a6,24(sp)
   12b18:	87e6                	mv	a5,s9
   12b1a:	4c0cc863          	bltz	s9,12fea <_vfprintf_r+0x1906>
   12b1e:	0a714703          	lbu	a4,167(sp)
   12b22:	00078b9b          	sext.w	s7,a5
   12b26:	a6070d63          	beqz	a4,11da0 <_vfprintf_r+0x6bc>
   12b2a:	00178b9b          	addiw	s7,a5,1
   12b2e:	ec62                	sd	s8,24(sp)
   12b30:	b371                	j	128bc <_vfprintf_r+0x11d8>
   12b32:	420c0e63          	beqz	s8,12f6e <_vfprintf_r+0x188a>
   12b36:	572e                	lw	a4,232(sp)
   12b38:	4c01                	li	s8,0
   12b3a:	8d4e                	mv	s10,s3
   12b3c:	d8bfe06f          	j	118c6 <_vfprintf_r+0x1e2>
   12b40:	ec32                	sd	a2,24(sp)
   12b42:	4689                	li	a3,2
   12b44:	07800d93          	li	s11,120
   12b48:	dfcff06f          	j	12144 <_vfprintf_r+0xa60>
   12b4c:	87ea                	mv	a5,s10
   12b4e:	86ca                	mv	a3,s2
   12b50:	8d26                	mv	s10,s1
   12b52:	895e                	mv	s2,s7
   12b54:	84d6                	mv	s1,s5
   12b56:	8be6                	mv	s7,s9
   12b58:	8abe                	mv	s5,a5
   12b5a:	8cba                	mv	s9,a4
   12b5c:	9cea                	add	s9,s9,s10
   12b5e:	2b05                	addiw	s6,s6,1
   12b60:	f9e6                	sd	s9,240(sp)
   12b62:	d5da                	sw	s6,232(sp)
   12b64:	00dc3023          	sd	a3,0(s8)
   12b68:	01ac3423          	sd	s10,8(s8)
   12b6c:	479d                	li	a5,7
   12b6e:	9967df63          	bge	a5,s6,11d0c <_vfprintf_r+0x628>
   12b72:	bc45                	j	12622 <_vfprintf_r+0xf3e>
   12b74:	20097793          	andi	a5,s2,512
   12b78:	42078763          	beqz	a5,12fa6 <_vfprintf_r+0x18c2>
   12b7c:	67e2                	ld	a5,24(sp)
   12b7e:	0007c783          	lbu	a5,0(a5)
   12b82:	b9d5                	j	12876 <_vfprintf_r+0x1192>
   12b84:	20097793          	andi	a5,s2,512
   12b88:	40078b63          	beqz	a5,12f9e <_vfprintf_r+0x18ba>
   12b8c:	018b9b9b          	slliw	s7,s7,0x18
   12b90:	418bdb9b          	sraiw	s7,s7,0x18
   12b94:	ec36                	sd	a3,24(sp)
   12b96:	87de                	mv	a5,s7
   12b98:	a40ff06f          	j	11dd8 <_vfprintf_r+0x6f4>
   12b9c:	20097793          	andi	a5,s2,512
   12ba0:	3e078863          	beqz	a5,12f90 <_vfprintf_r+0x18ac>
   12ba4:	67e2                	ld	a5,24(sp)
   12ba6:	88ca                	mv	a7,s2
   12ba8:	ec36                	sd	a3,24(sp)
   12baa:	0007c703          	lbu	a4,0(a5)
   12bae:	e36ff06f          	j	121e4 <_vfprintf_r+0xb00>
   12bb2:	04097793          	andi	a5,s2,64
   12bb6:	3e079c63          	bnez	a5,12fae <_vfprintf_r+0x18ca>
   12bba:	67e2                	ld	a5,24(sp)
   12bbc:	20097f13          	andi	t5,s2,512
   12bc0:	66c2                	ld	a3,16(sp)
   12bc2:	639c                	ld	a5,0(a5)
   12bc4:	7e0f0c63          	beqz	t5,133bc <_vfprintf_r+0x1cd8>
   12bc8:	00d78023          	sb	a3,0(a5)
   12bcc:	ec3a                	sd	a4,24(sp)
   12bce:	bddfe06f          	j	117aa <_vfprintf_r+0xc6>
   12bd2:	67ee                	ld	a5,216(sp)
   12bd4:	f7f97913          	andi	s2,s2,-129
   12bd8:	03f7d713          	srli	a4,a5,0x3f
   12bdc:	fc3a                	sd	a4,56(sp)
   12bde:	3e07d063          	bgez	a5,12fbe <_vfprintf_r+0x18da>
   12be2:	02d00793          	li	a5,45
   12be6:	0af103a3          	sb	a5,167(sp)
   12bea:	04700793          	li	a5,71
   12bee:	7fb7d063          	bge	a5,s11,133ce <_vfprintf_r+0x1cea>
   12bf2:	6869                	lui	a6,0x1a
   12bf4:	b6880813          	addi	a6,a6,-1176 # 19b68 <__clzdi2+0x102>
   12bf8:	f002                	sd	zero,32(sp)
   12bfa:	4c8d                	li	s9,3
   12bfc:	4b01                	li	s6,0
   12bfe:	e082                	sd	zero,64(sp)
   12c00:	e482                	sd	zero,72(sp)
   12c02:	fc02                	sd	zero,56(sp)
   12c04:	4b91                	li	s7,4
   12c06:	c89fe06f          	j	1188e <_vfprintf_r+0x1aa>
   12c0a:	10096713          	ori	a4,s2,256
   12c0e:	57fd                	li	a5,-1
   12c10:	e13a                	sd	a4,128(sp)
   12c12:	6c4e                	ld	s8,208(sp)
   12c14:	6cee                	ld	s9,216(sp)
   12c16:	40fb0863          	beq	s6,a5,13026 <_vfprintf_r+0x1942>
   12c1a:	fb9b8693          	addi	a3,s7,-71
   12c1e:	0016b693          	seqz	a3,a3
   12c22:	001b3713          	seqz	a4,s6
   12c26:	8f75                	and	a4,a4,a3
   12c28:	f082                	sd	zero,96(sp)
   12c2a:	02071ee3          	bnez	a4,13466 <_vfprintf_r+0x1d82>
   12c2e:	000cd863          	bgez	s9,12c3e <_vfprintf_r+0x155a>
   12c32:	17fe                	slli	a5,a5,0x3f
   12c34:	00fcccb3          	xor	s9,s9,a5
   12c38:	02d00793          	li	a5,45
   12c3c:	f0be                	sd	a5,96(sp)
   12c3e:	04600793          	li	a5,70
   12c42:	42fb9b63          	bne	s7,a5,13078 <_vfprintf_r+0x1994>
   12c46:	6502                	ld	a0,0(sp)
   12c48:	0b410813          	addi	a6,sp,180
   12c4c:	191c                	addi	a5,sp,176
   12c4e:	875a                	mv	a4,s6
   12c50:	468d                	li	a3,3
   12c52:	0c810893          	addi	a7,sp,200
   12c56:	85e2                	mv	a1,s8
   12c58:	8666                	mv	a2,s9
   12c5a:	411010ef          	jal	1486a <_ldtoa_r>
   12c5e:	00054683          	lbu	a3,0(a0)
   12c62:	03000713          	li	a4,48
   12c66:	882a                	mv	a6,a0
   12c68:	016507b3          	add	a5,a0,s6
   12c6c:	02e685e3          	beq	a3,a4,13496 <_vfprintf_r+0x1db2>
   12c70:	574a                	lw	a4,176(sp)
   12c72:	00e788b3          	add	a7,a5,a4
   12c76:	8562                	mv	a0,s8
   12c78:	85e6                	mv	a1,s9
   12c7a:	4601                	li	a2,0
   12c7c:	4681                	li	a3,0
   12c7e:	f842                	sd	a6,48(sp)
   12c80:	f046                	sd	a7,32(sp)
   12c82:	3cb050ef          	jal	1884c <__eqtf2>
   12c86:	7882                	ld	a7,32(sp)
   12c88:	7842                	ld	a6,48(sp)
   12c8a:	7c050863          	beqz	a0,1345a <_vfprintf_r+0x1d76>
   12c8e:	6fae                	ld	t6,200(sp)
   12c90:	151ffae3          	bgeu	t6,a7,135e4 <_vfprintf_r+0x1f00>
   12c94:	03000713          	li	a4,48
   12c98:	001f8793          	addi	a5,t6,1
   12c9c:	e5be                	sd	a5,200(sp)
   12c9e:	00ef8023          	sb	a4,0(t6)
   12ca2:	6fae                	ld	t6,200(sp)
   12ca4:	ff1feae3          	bltu	t6,a7,12c98 <_vfprintf_r+0x15b4>
   12ca8:	410f8fb3          	sub	t6,t6,a6
   12cac:	000f871b          	sext.w	a4,t6
   12cb0:	f83a                	sd	a4,48(sp)
   12cb2:	574a                	lw	a4,176(sp)
   12cb4:	04700793          	li	a5,71
   12cb8:	fc3a                	sd	a4,56(sp)
   12cba:	40fb8363          	beq	s7,a5,130c0 <_vfprintf_r+0x19dc>
   12cbe:	04600793          	li	a5,70
   12cc2:	40fb9863          	bne	s7,a5,130d2 <_vfprintf_r+0x19ee>
   12cc6:	00197d93          	andi	s11,s2,1
   12cca:	01bb6db3          	or	s11,s6,s11
   12cce:	77e2                	ld	a5,56(sp)
   12cd0:	000d871b          	sext.w	a4,s11
   12cd4:	e4ba                	sd	a4,72(sp)
   12cd6:	04f059e3          	blez	a5,13528 <_vfprintf_r+0x1e44>
   12cda:	8cbe                	mv	s9,a5
   12cdc:	06600d93          	li	s11,102
   12ce0:	c711                	beqz	a4,12cec <_vfprintf_r+0x1608>
   12ce2:	00fb0fbb          	addw	t6,s6,a5
   12ce6:	67c6                	ld	a5,80(sp)
   12ce8:	00ff8cbb          	addw	s9,t6,a5
   12cec:	40097793          	andi	a5,s2,1024
   12cf0:	e4be                	sd	a5,72(sp)
   12cf2:	6e079563          	bnez	a5,133dc <_vfprintf_r+0x1cf8>
   12cf6:	87e6                	mv	a5,s9
   12cf8:	000cd363          	bgez	s9,12cfe <_vfprintf_r+0x161a>
   12cfc:	4781                	li	a5,0
   12cfe:	7706                	ld	a4,96(sp)
   12d00:	00078b9b          	sext.w	s7,a5
   12d04:	040704e3          	beqz	a4,1354c <_vfprintf_r+0x1e68>
   12d08:	02d00713          	li	a4,45
   12d0c:	690a                	ld	s2,128(sp)
   12d0e:	0ae103a3          	sb	a4,167(sp)
   12d12:	00178b9b          	addiw	s7,a5,1
   12d16:	4b01                	li	s6,0
   12d18:	e082                	sd	zero,64(sp)
   12d1a:	f002                	sd	zero,32(sp)
   12d1c:	b73fe06f          	j	1188e <_vfprintf_r+0x1aa>
   12d20:	bff97f13          	andi	t5,s2,-1025
   12d24:	ec32                	sd	a2,24(sp)
   12d26:	002f6913          	ori	s2,t5,2
   12d2a:	4601                	li	a2,0
   12d2c:	4689                	li	a3,2
   12d2e:	bc55                	j	127e2 <_vfprintf_r+0x10fe>
   12d30:	65a6                	ld	a1,72(sp)
   12d32:	6506                	ld	a0,64(sp)
   12d34:	00a5e733          	or	a4,a1,a0
   12d38:	0e070ee3          	beqz	a4,13634 <_vfprintf_r+0x1f50>
   12d3c:	7742                	ld	a4,48(sp)
   12d3e:	866a                	mv	a2,s10
   12d40:	e95e                	sd	s7,144(sp)
   12d42:	8d66                	mv	s10,s9
   12d44:	6baa                	ld	s7,136(sp)
   12d46:	7ce6                	ld	s9,120(sp)
   12d48:	66e9                	lui	a3,0x1a
   12d4a:	e4a6                	sd	s1,72(sp)
   12d4c:	e14a                	sd	s2,128(sp)
   12d4e:	ed56                	sd	s5,152(sp)
   12d50:	e3868693          	addi	a3,a3,-456 # 19e38 <zeroes.0>
   12d54:	4d9d                	li	s11,7
   12d56:	4c41                	li	s8,16
   12d58:	f0c2                	sd	a6,96(sp)
   12d5a:	892e                	mv	s2,a1
   12d5c:	8aaa                	mv	s5,a0
   12d5e:	00e804b3          	add	s1,a6,a4
   12d62:	080a8963          	beqz	s5,12df4 <_vfprintf_r+0x1710>
   12d66:	3afd                	addiw	s5,s5,-1
   12d68:	572e                	lw	a4,232(sp)
   12d6a:	75c6                	ld	a1,112(sp)
   12d6c:	97de                	add	a5,a5,s7
   12d6e:	2705                	addiw	a4,a4,1
   12d70:	e20c                	sd	a1,0(a2)
   12d72:	01763423          	sd	s7,8(a2)
   12d76:	f9be                	sd	a5,240(sp)
   12d78:	d5ba                	sw	a4,232(sp)
   12d7a:	0641                	addi	a2,a2,16
   12d7c:	0eedcb63          	blt	s11,a4,12e72 <_vfprintf_r+0x178e>
   12d80:	000cc583          	lbu	a1,0(s9)
   12d84:	41a48fb3          	sub	t6,s1,s10
   12d88:	000f851b          	sext.w	a0,t6
   12d8c:	0005881b          	sext.w	a6,a1
   12d90:	8726                	mv	a4,s1
   12d92:	00a5d363          	bge	a1,a0,12d98 <_vfprintf_r+0x16b4>
   12d96:	8fc2                	mv	t6,a6
   12d98:	000f8b1b          	sext.w	s6,t6
   12d9c:	03605163          	blez	s6,12dbe <_vfprintf_r+0x16da>
   12da0:	55ae                	lw	a1,232(sp)
   12da2:	97da                	add	a5,a5,s6
   12da4:	f9be                	sd	a5,240(sp)
   12da6:	2585                	addiw	a1,a1,1
   12da8:	01a63023          	sd	s10,0(a2)
   12dac:	01663423          	sd	s6,8(a2)
   12db0:	d5ae                	sw	a1,232(sp)
   12db2:	0cbdcd63          	blt	s11,a1,12e8c <_vfprintf_r+0x17a8>
   12db6:	000cc583          	lbu	a1,0(s9)
   12dba:	0641                	addi	a2,a2,16
   12dbc:	882e                	mv	a6,a1
   12dbe:	855a                	mv	a0,s6
   12dc0:	000b5363          	bgez	s6,12dc6 <_vfprintf_r+0x16e2>
   12dc4:	4501                	li	a0,0
   12dc6:	40a80b3b          	subw	s6,a6,a0
   12dca:	03604863          	bgtz	s6,12dfa <_vfprintf_r+0x1716>
   12dce:	9d2e                	add	s10,s10,a1
   12dd0:	012025b3          	sgtz	a1,s2
   12dd4:	00bae5b3          	or	a1,s5,a1
   12dd8:	f5c9                	bnez	a1,12d62 <_vfprintf_r+0x167e>
   12dda:	64a6                	ld	s1,72(sp)
   12ddc:	7806                	ld	a6,96(sp)
   12dde:	690a                	ld	s2,128(sp)
   12de0:	6bca                	ld	s7,144(sp)
   12de2:	6aea                	ld	s5,152(sp)
   12de4:	fce6                	sd	s9,120(sp)
   12de6:	8cea                	mv	s9,s10
   12de8:	8d32                	mv	s10,a2
   12dea:	f5977c63          	bgeu	a4,s9,12542 <_vfprintf_r+0xe5e>
   12dee:	8cba                	mv	s9,a4
   12df0:	f52ff06f          	j	12542 <_vfprintf_r+0xe5e>
   12df4:	1cfd                	addi	s9,s9,-1
   12df6:	397d                	addiw	s2,s2,-1
   12df8:	bf85                	j	12d68 <_vfprintf_r+0x1684>
   12dfa:	6fe9                	lui	t6,0x1a
   12dfc:	55ae                	lw	a1,232(sp)
   12dfe:	e38f8f93          	addi	t6,t6,-456 # 19e38 <zeroes.0>
   12e02:	056c5a63          	bge	s8,s6,12e56 <_vfprintf_r+0x1772>
   12e06:	fc3a                	sd	a4,56(sp)
   12e08:	8726                	mv	a4,s1
   12e0a:	e0b6                	sd	a3,64(sp)
   12e0c:	84da                	mv	s1,s6
   12e0e:	8b3a                	mv	s6,a4
   12e10:	a021                	j	12e18 <_vfprintf_r+0x1734>
   12e12:	34c1                	addiw	s1,s1,-16
   12e14:	029c5c63          	bge	s8,s1,12e4c <_vfprintf_r+0x1768>
   12e18:	07c1                	addi	a5,a5,16
   12e1a:	2585                	addiw	a1,a1,1
   12e1c:	e214                	sd	a3,0(a2)
   12e1e:	01863423          	sd	s8,8(a2)
   12e22:	f9be                	sd	a5,240(sp)
   12e24:	d5ae                	sw	a1,232(sp)
   12e26:	0641                	addi	a2,a2,16
   12e28:	febdd5e3          	bge	s11,a1,12e12 <_vfprintf_r+0x172e>
   12e2c:	65a2                	ld	a1,8(sp)
   12e2e:	6502                	ld	a0,0(sp)
   12e30:	1190                	addi	a2,sp,224
   12e32:	0b3000ef          	jal	136e4 <__sprint_r>
   12e36:	d8051c63          	bnez	a0,123ce <_vfprintf_r+0xcea>
   12e3a:	6769                	lui	a4,0x1a
   12e3c:	34c1                	addiw	s1,s1,-16
   12e3e:	77ce                	ld	a5,240(sp)
   12e40:	55ae                	lw	a1,232(sp)
   12e42:	864e                	mv	a2,s3
   12e44:	e3870693          	addi	a3,a4,-456 # 19e38 <zeroes.0>
   12e48:	fc9c48e3          	blt	s8,s1,12e18 <_vfprintf_r+0x1734>
   12e4c:	7762                	ld	a4,56(sp)
   12e4e:	6f86                	ld	t6,64(sp)
   12e50:	855a                	mv	a0,s6
   12e52:	8b26                	mv	s6,s1
   12e54:	84aa                	mv	s1,a0
   12e56:	97da                	add	a5,a5,s6
   12e58:	2585                	addiw	a1,a1,1
   12e5a:	f9be                	sd	a5,240(sp)
   12e5c:	d5ae                	sw	a1,232(sp)
   12e5e:	01f63023          	sd	t6,0(a2)
   12e62:	01663423          	sd	s6,8(a2)
   12e66:	34bdc063          	blt	s11,a1,131a6 <_vfprintf_r+0x1ac2>
   12e6a:	000cc583          	lbu	a1,0(s9)
   12e6e:	0641                	addi	a2,a2,16
   12e70:	bfb9                	j	12dce <_vfprintf_r+0x16ea>
   12e72:	65a2                	ld	a1,8(sp)
   12e74:	6502                	ld	a0,0(sp)
   12e76:	1190                	addi	a2,sp,224
   12e78:	06d000ef          	jal	136e4 <__sprint_r>
   12e7c:	d4051963          	bnez	a0,123ce <_vfprintf_r+0xcea>
   12e80:	6769                	lui	a4,0x1a
   12e82:	77ce                	ld	a5,240(sp)
   12e84:	864e                	mv	a2,s3
   12e86:	e3870693          	addi	a3,a4,-456 # 19e38 <zeroes.0>
   12e8a:	bddd                	j	12d80 <_vfprintf_r+0x169c>
   12e8c:	65a2                	ld	a1,8(sp)
   12e8e:	6502                	ld	a0,0(sp)
   12e90:	1190                	addi	a2,sp,224
   12e92:	fc3a                	sd	a4,56(sp)
   12e94:	051000ef          	jal	136e4 <__sprint_r>
   12e98:	d2051b63          	bnez	a0,123ce <_vfprintf_r+0xcea>
   12e9c:	000cc583          	lbu	a1,0(s9)
   12ea0:	66e9                	lui	a3,0x1a
   12ea2:	77ce                	ld	a5,240(sp)
   12ea4:	7762                	ld	a4,56(sp)
   12ea6:	864e                	mv	a2,s3
   12ea8:	882e                	mv	a6,a1
   12eaa:	e3868693          	addi	a3,a3,-456 # 19e38 <zeroes.0>
   12eae:	bf01                	j	12dbe <_vfprintf_r+0x16da>
   12eb0:	85da                	mv	a1,s6
   12eb2:	8856                	mv	a6,s5
   12eb4:	8b26                	mv	s6,s1
   12eb6:	8aea                	mv	s5,s10
   12eb8:	84ca                	mv	s1,s2
   12eba:	8d32                	mv	s10,a2
   12ebc:	86e2                	mv	a3,s8
   12ebe:	892e                	mv	s2,a1
   12ec0:	97da                	add	a5,a5,s6
   12ec2:	2705                	addiw	a4,a4,1
   12ec4:	00dd3023          	sd	a3,0(s10)
   12ec8:	016d3423          	sd	s6,8(s10)
   12ecc:	f9be                	sd	a5,240(sp)
   12ece:	d5ba                	sw	a4,232(sp)
   12ed0:	469d                	li	a3,7
   12ed2:	0d41                	addi	s10,s10,16
   12ed4:	e6e6d063          	bge	a3,a4,12534 <_vfprintf_r+0xe50>
   12ed8:	65a2                	ld	a1,8(sp)
   12eda:	6502                	ld	a0,0(sp)
   12edc:	1190                	addi	a2,sp,224
   12ede:	f0c2                	sd	a6,96(sp)
   12ee0:	005000ef          	jal	136e4 <__sprint_r>
   12ee4:	ce051563          	bnez	a0,123ce <_vfprintf_r+0xcea>
   12ee8:	77ce                	ld	a5,240(sp)
   12eea:	7806                	ld	a6,96(sp)
   12eec:	8d4e                	mv	s10,s3
   12eee:	e46ff06f          	j	12534 <_vfprintf_r+0xe50>
   12ef2:	88be                	mv	a7,a5
   12ef4:	ba6d                	j	128ae <_vfprintf_r+0x11ca>
   12ef6:	65a2                	ld	a1,8(sp)
   12ef8:	6502                	ld	a0,0(sp)
   12efa:	1190                	addi	a2,sp,224
   12efc:	f0c2                	sd	a6,96(sp)
   12efe:	7e6000ef          	jal	136e4 <__sprint_r>
   12f02:	cc051663          	bnez	a0,123ce <_vfprintf_r+0xcea>
   12f06:	77ce                	ld	a5,240(sp)
   12f08:	7806                	ld	a6,96(sp)
   12f0a:	8d4e                	mv	s10,s3
   12f0c:	e18ff06f          	j	12524 <_vfprintf_r+0xe40>
   12f10:	00197713          	andi	a4,s2,1
   12f14:	e319                	bnez	a4,12f1a <_vfprintf_r+0x1836>
   12f16:	9fffe06f          	j	11914 <_vfprintf_r+0x230>
   12f1a:	66c6                	ld	a3,80(sp)
   12f1c:	572e                	lw	a4,232(sp)
   12f1e:	6666                	ld	a2,88(sp)
   12f20:	97b6                	add	a5,a5,a3
   12f22:	2705                	addiw	a4,a4,1
   12f24:	00dd3423          	sd	a3,8(s10)
   12f28:	f9be                	sd	a5,240(sp)
   12f2a:	00cd3023          	sd	a2,0(s10)
   12f2e:	d5ba                	sw	a4,232(sp)
   12f30:	469d                	li	a3,7
   12f32:	26e6d863          	bge	a3,a4,131a2 <_vfprintf_r+0x1abe>
   12f36:	65a2                	ld	a1,8(sp)
   12f38:	6502                	ld	a0,0(sp)
   12f3a:	1190                	addi	a2,sp,224
   12f3c:	fc42                	sd	a6,56(sp)
   12f3e:	7a6000ef          	jal	136e4 <__sprint_r>
   12f42:	c8051663          	bnez	a0,123ce <_vfprintf_r+0xcea>
   12f46:	564a                	lw	a2,176(sp)
   12f48:	77ce                	ld	a5,240(sp)
   12f4a:	572e                	lw	a4,232(sp)
   12f4c:	7862                	ld	a6,56(sp)
   12f4e:	8d4e                	mv	s10,s3
   12f50:	bcc1                	j	12a20 <_vfprintf_r+0x133c>
   12f52:	00d80c33          	add	s8,a6,a3
   12f56:	419c0c33          	sub	s8,s8,s9
   12f5a:	41668b3b          	subw	s6,a3,s6
   12f5e:	000c071b          	sext.w	a4,s8
   12f62:	00eb5363          	bge	s6,a4,12f68 <_vfprintf_r+0x1884>
   12f66:	8c5a                	mv	s8,s6
   12f68:	2c01                	sext.w	s8,s8
   12f6a:	e3cff06f          	j	125a6 <_vfprintf_r+0xec2>
   12f6e:	8d4e                	mv	s10,s3
   12f70:	97bfe06f          	j	118ea <_vfprintf_r+0x206>
   12f74:	0007eb83          	lwu	s7,0(a5)
   12f78:	9a0b4de3          	bltz	s6,12932 <_vfprintf_r+0x124e>
   12f7c:	017b67b3          	or	a5,s6,s7
   12f80:	ec3a                	sd	a4,24(sp)
   12f82:	f7f97913          	andi	s2,s2,-129
   12f86:	c399                	beqz	a5,12f8c <_vfprintf_r+0x18a8>
   12f88:	82eff06f          	j	11fb6 <_vfprintf_r+0x8d2>
   12f8c:	9b8ff06f          	j	12144 <_vfprintf_r+0xa60>
   12f90:	67e2                	ld	a5,24(sp)
   12f92:	88ca                	mv	a7,s2
   12f94:	ec36                	sd	a3,24(sp)
   12f96:	0007e703          	lwu	a4,0(a5)
   12f9a:	a4aff06f          	j	121e4 <_vfprintf_r+0xb00>
   12f9e:	ec36                	sd	a3,24(sp)
   12fa0:	87de                	mv	a5,s7
   12fa2:	e37fe06f          	j	11dd8 <_vfprintf_r+0x6f4>
   12fa6:	67e2                	ld	a5,24(sp)
   12fa8:	0007e783          	lwu	a5,0(a5)
   12fac:	b0e9                	j	12876 <_vfprintf_r+0x1192>
   12fae:	67e2                	ld	a5,24(sp)
   12fb0:	66c2                	ld	a3,16(sp)
   12fb2:	ec3a                	sd	a4,24(sp)
   12fb4:	639c                	ld	a5,0(a5)
   12fb6:	00d79023          	sh	a3,0(a5)
   12fba:	ff0fe06f          	j	117aa <_vfprintf_r+0xc6>
   12fbe:	04700713          	li	a4,71
   12fc2:	0a714783          	lbu	a5,167(sp)
   12fc6:	49b75363          	bge	a4,s11,1344c <_vfprintf_r+0x1d68>
   12fca:	6869                	lui	a6,0x1a
   12fcc:	b6880813          	addi	a6,a6,-1176 # 19b68 <__clzdi2+0x102>
   12fd0:	64079a63          	bnez	a5,13624 <_vfprintf_r+0x1f40>
   12fd4:	4c8d                	li	s9,3
   12fd6:	8be6                	mv	s7,s9
   12fd8:	4b01                	li	s6,0
   12fda:	e082                	sd	zero,64(sp)
   12fdc:	e482                	sd	zero,72(sp)
   12fde:	f002                	sd	zero,32(sp)
   12fe0:	8affe06f          	j	1188e <_vfprintf_r+0x1aa>
   12fe4:	4701                	li	a4,0
   12fe6:	db1fe06f          	j	11d96 <_vfprintf_r+0x6b2>
   12fea:	4781                	li	a5,0
   12fec:	be0d                	j	12b1e <_vfprintf_r+0x143a>
   12fee:	6869                	lui	a6,0x1a
   12ff0:	b5880813          	addi	a6,a6,-1192 # 19b58 <__clzdi2+0xf2>
   12ff4:	bce5                	j	12aec <_vfprintf_r+0x1408>
   12ff6:	6502                	ld	a0,0(sp)
   12ff8:	001b059b          	addiw	a1,s6,1
   12ffc:	898fe0ef          	jal	11094 <_malloc_r>
   13000:	882a                	mv	a6,a0
   13002:	60050463          	beqz	a0,1360a <_vfprintf_r+0x1f26>
   13006:	65ee                	ld	a1,216(sp)
   13008:	f042                	sd	a6,32(sp)
   1300a:	f082                	sd	zero,96(sp)
   1300c:	654e                	ld	a0,208(sp)
   1300e:	0005c463          	bltz	a1,13016 <_vfprintf_r+0x1932>
   13012:	a1dfe06f          	j	11a2e <_vfprintf_r+0x34a>
   13016:	57fd                	li	a5,-1
   13018:	17fe                	slli	a5,a5,0x3f
   1301a:	8dbd                	xor	a1,a1,a5
   1301c:	02d00793          	li	a5,45
   13020:	f0be                	sd	a5,96(sp)
   13022:	a0dfe06f          	j	11a2e <_vfprintf_r+0x34a>
   13026:	520cc863          	bltz	s9,13556 <_vfprintf_r+0x1e72>
   1302a:	f082                	sd	zero,96(sp)
   1302c:	4b19                	li	s6,6
   1302e:	b901                	j	12c3e <_vfprintf_r+0x155a>
   13030:	07800793          	li	a5,120
   13034:	9d7fe06f          	j	11a0a <_vfprintf_r+0x326>
   13038:	02d00793          	li	a5,45
   1303c:	0af10ca3          	sb	a5,185(sp)
   13040:	5761                	li	a4,-8
   13042:	4785                	li	a5,1
   13044:	9f95                	subw	a5,a5,a3
   13046:	00e6d463          	bge	a3,a4,1304e <_vfprintf_r+0x196a>
   1304a:	b4bfe06f          	j	11b94 <_vfprintf_r+0x4b0>
   1304e:	0ba10713          	addi	a4,sp,186
   13052:	0307879b          	addiw	a5,a5,48
   13056:	00f70023          	sb	a5,0(a4)
   1305a:	139c                	addi	a5,sp,480
   1305c:	8f1d                	sub	a4,a4,a5
   1305e:	1297079b          	addiw	a5,a4,297
   13062:	f4be                	sd	a5,104(sp)
   13064:	ba5fe06f          	j	11c08 <_vfprintf_r+0x524>
   13068:	e3868693          	addi	a3,a3,-456
   1306c:	bc35                	j	12aa8 <_vfprintf_r+0x13c4>
   1306e:	7742                	ld	a4,48(sp)
   13070:	00a74603          	lbu	a2,10(a4)
   13074:	aedfe06f          	j	11b60 <_vfprintf_r+0x47c>
   13078:	fbbb8793          	addi	a5,s7,-69
   1307c:	6502                	ld	a0,0(sp)
   1307e:	0017b793          	seqz	a5,a5
   13082:	016787bb          	addw	a5,a5,s6
   13086:	f83e                	sd	a5,48(sp)
   13088:	873e                	mv	a4,a5
   1308a:	0b410813          	addi	a6,sp,180
   1308e:	191c                	addi	a5,sp,176
   13090:	0c810893          	addi	a7,sp,200
   13094:	4689                	li	a3,2
   13096:	85e2                	mv	a1,s8
   13098:	8666                	mv	a2,s9
   1309a:	7d0010ef          	jal	1486a <_ldtoa_r>
   1309e:	04700793          	li	a5,71
   130a2:	882a                	mv	a6,a0
   130a4:	52fb9163          	bne	s7,a5,135c6 <_vfprintf_r+0x1ee2>
   130a8:	00197793          	andi	a5,s2,1
   130ac:	22079863          	bnez	a5,132dc <_vfprintf_r+0x1bf8>
   130b0:	6fae                	ld	t6,200(sp)
   130b2:	57ca                	lw	a5,176(sp)
   130b4:	410f8fb3          	sub	t6,t6,a6
   130b8:	fc3e                	sd	a5,56(sp)
   130ba:	000f879b          	sext.w	a5,t6
   130be:	f83e                	sd	a5,48(sp)
   130c0:	77e2                	ld	a5,56(sp)
   130c2:	00fb2b33          	slt	s6,s6,a5
   130c6:	ffd7a793          	slti	a5,a5,-3
   130ca:	0167e7b3          	or	a5,a5,s6
   130ce:	c7a9                	beqz	a5,13118 <_vfprintf_r+0x1a34>
   130d0:	3df9                	addiw	s11,s11,-2
   130d2:	77e2                	ld	a5,56(sp)
   130d4:	0bb10c23          	sb	s11,184(sp)
   130d8:	37fd                	addiw	a5,a5,-1
   130da:	d93e                	sw	a5,176(sp)
   130dc:	0007cc63          	bltz	a5,130f4 <_vfprintf_r+0x1a10>
   130e0:	02b00713          	li	a4,43
   130e4:	0ae10ca3          	sb	a4,185(sp)
   130e8:	4725                	li	a4,9
   130ea:	00f75f63          	bge	a4,a5,13108 <_vfprintf_r+0x1a24>
   130ee:	f002                	sd	zero,32(sp)
   130f0:	aa5fe06f          	j	11b94 <_vfprintf_r+0x4b0>
   130f4:	76e2                	ld	a3,56(sp)
   130f6:	02d00793          	li	a5,45
   130fa:	0af10ca3          	sb	a5,185(sp)
   130fe:	5761                	li	a4,-8
   13100:	4785                	li	a5,1
   13102:	9f95                	subw	a5,a5,a3
   13104:	fee6c5e3          	blt	a3,a4,130ee <_vfprintf_r+0x1a0a>
   13108:	03000713          	li	a4,48
   1310c:	0ae10d23          	sb	a4,186(sp)
   13110:	f002                	sd	zero,32(sp)
   13112:	0bb10713          	addi	a4,sp,187
   13116:	bf35                	j	13052 <_vfprintf_r+0x196e>
   13118:	77e2                	ld	a5,56(sp)
   1311a:	7742                	ld	a4,48(sp)
   1311c:	1ee7c863          	blt	a5,a4,1330c <_vfprintf_r+0x1c28>
   13120:	7762                	ld	a4,56(sp)
   13122:	00197793          	andi	a5,s2,1
   13126:	8cba                	mv	s9,a4
   13128:	c781                	beqz	a5,13130 <_vfprintf_r+0x1a4c>
   1312a:	67c6                	ld	a5,80(sp)
   1312c:	00e78cbb          	addw	s9,a5,a4
   13130:	40097f13          	andi	t5,s2,1024
   13134:	000f0563          	beqz	t5,1313e <_vfprintf_r+0x1a5a>
   13138:	77e2                	ld	a5,56(sp)
   1313a:	28f04f63          	bgtz	a5,133d8 <_vfprintf_r+0x1cf4>
   1313e:	87e6                	mv	a5,s9
   13140:	1e0cc563          	bltz	s9,1332a <_vfprintf_r+0x1c46>
   13144:	7706                	ld	a4,96(sp)
   13146:	00078b9b          	sext.w	s7,a5
   1314a:	26070163          	beqz	a4,133ac <_vfprintf_r+0x1cc8>
   1314e:	02d00713          	li	a4,45
   13152:	690a                	ld	s2,128(sp)
   13154:	0ae103a3          	sb	a4,167(sp)
   13158:	00178b9b          	addiw	s7,a5,1
   1315c:	f002                	sd	zero,32(sp)
   1315e:	4b01                	li	s6,0
   13160:	e082                	sd	zero,64(sp)
   13162:	e482                	sd	zero,72(sp)
   13164:	06700d93          	li	s11,103
   13168:	f26fe06f          	j	1188e <_vfprintf_r+0x1aa>
   1316c:	65a2                	ld	a1,8(sp)
   1316e:	6502                	ld	a0,0(sp)
   13170:	1190                	addi	a2,sp,224
   13172:	fc42                	sd	a6,56(sp)
   13174:	570000ef          	jal	136e4 <__sprint_r>
   13178:	a4051b63          	bnez	a0,123ce <_vfprintf_r+0xcea>
   1317c:	564a                	lw	a2,176(sp)
   1317e:	77ce                	ld	a5,240(sp)
   13180:	7862                	ld	a6,56(sp)
   13182:	8d4e                	mv	s10,s3
   13184:	b89d                	j	129fa <_vfprintf_r+0x1316>
   13186:	65a2                	ld	a1,8(sp)
   13188:	6502                	ld	a0,0(sp)
   1318a:	1190                	addi	a2,sp,224
   1318c:	fc42                	sd	a6,56(sp)
   1318e:	556000ef          	jal	136e4 <__sprint_r>
   13192:	a2051e63          	bnez	a0,123ce <_vfprintf_r+0xcea>
   13196:	5b4a                	lw	s6,176(sp)
   13198:	77ce                	ld	a5,240(sp)
   1319a:	7862                	ld	a6,56(sp)
   1319c:	8d4e                	mv	s10,s3
   1319e:	bd2ff06f          	j	12570 <_vfprintf_r+0xe8c>
   131a2:	0d41                	addi	s10,s10,16
   131a4:	b041                	j	12a24 <_vfprintf_r+0x1340>
   131a6:	65a2                	ld	a1,8(sp)
   131a8:	6502                	ld	a0,0(sp)
   131aa:	1190                	addi	a2,sp,224
   131ac:	fc3a                	sd	a4,56(sp)
   131ae:	536000ef          	jal	136e4 <__sprint_r>
   131b2:	a0051e63          	bnez	a0,123ce <_vfprintf_r+0xcea>
   131b6:	66e9                	lui	a3,0x1a
   131b8:	000cc583          	lbu	a1,0(s9)
   131bc:	77ce                	ld	a5,240(sp)
   131be:	7762                	ld	a4,56(sp)
   131c0:	864e                	mv	a2,s3
   131c2:	e3868693          	addi	a3,a3,-456 # 19e38 <zeroes.0>
   131c6:	b121                	j	12dce <_vfprintf_r+0x16ea>
   131c8:	02d00793          	li	a5,45
   131cc:	0af103a3          	sb	a5,167(sp)
   131d0:	04700793          	li	a5,71
   131d4:	1fb7c863          	blt	a5,s11,133c4 <_vfprintf_r+0x1ce0>
   131d8:	6869                	lui	a6,0x1a
   131da:	b5080813          	addi	a6,a6,-1200 # 19b50 <__clzdi2+0xea>
   131de:	bc29                	j	12bf8 <_vfprintf_r+0x1514>
   131e0:	ec62                	sd	s8,24(sp)
   131e2:	14078a63          	beqz	a5,13336 <_vfprintf_r+0x1c52>
   131e6:	001b0b9b          	addiw	s7,s6,1
   131ea:	8cda                	mv	s9,s6
   131ec:	e082                	sd	zero,64(sp)
   131ee:	4b01                	li	s6,0
   131f0:	e482                	sd	zero,72(sp)
   131f2:	fc02                	sd	zero,56(sp)
   131f4:	e9afe06f          	j	1188e <_vfprintf_r+0x1aa>
   131f8:	e4868693          	addi	a3,a3,-440
   131fc:	e6ffe06f          	j	1206a <_vfprintf_r+0x986>
   13200:	662a                	ld	a2,136(sp)
   13202:	75c6                	ld	a1,112(sp)
   13204:	e0fe                	sd	t6,64(sp)
   13206:	40c806b3          	sub	a3,a6,a2
   1320a:	8536                	mv	a0,a3
   1320c:	fc46                	sd	a7,56(sp)
   1320e:	f81a                	sd	t1,48(sp)
   13210:	f036                	sd	a3,32(sp)
   13212:	673000ef          	jal	14084 <strncpy>
   13216:	ccccd737          	lui	a4,0xccccd
   1321a:	ccd70713          	addi	a4,a4,-819 # ffffffffcccccccd <__BSS_END__+0xffffffffcccb07a5>
   1321e:	02071793          	slli	a5,a4,0x20
   13222:	97ba                	add	a5,a5,a4
   13224:	02fbbbb3          	mulhu	s7,s7,a5
   13228:	7342                	ld	t1,48(sp)
   1322a:	7682                	ld	a3,32(sp)
   1322c:	78e2                	ld	a7,56(sp)
   1322e:	00134703          	lbu	a4,1(t1)
   13232:	6f86                	ld	t6,64(sp)
   13234:	fff68813          	addi	a6,a3,-1
   13238:	00e03733          	snez	a4,a4
   1323c:	933a                	add	t1,t1,a4
   1323e:	4605                	li	a2,1
   13240:	003bdb93          	srli	s7,s7,0x3
   13244:	02fbb7b3          	mulhu	a5,s7,a5
   13248:	0037d713          	srli	a4,a5,0x3
   1324c:	00271793          	slli	a5,a4,0x2
   13250:	97ba                	add	a5,a5,a4
   13252:	0786                	slli	a5,a5,0x1
   13254:	40fb87b3          	sub	a5,s7,a5
   13258:	0307879b          	addiw	a5,a5,48
   1325c:	fef68fa3          	sb	a5,-1(a3)
   13260:	ceeff06f          	j	1274e <_vfprintf_r+0x106a>
   13264:	65a2                	ld	a1,8(sp)
   13266:	6502                	ld	a0,0(sp)
   13268:	1190                	addi	a2,sp,224
   1326a:	47a000ef          	jal	136e4 <__sprint_r>
   1326e:	96051063          	bnez	a0,123ce <_vfprintf_r+0xcea>
   13272:	5b4a                	lw	s6,176(sp)
   13274:	7742                	ld	a4,48(sp)
   13276:	77ce                	ld	a5,240(sp)
   13278:	8d4e                	mv	s10,s3
   1327a:	41670b3b          	subw	s6,a4,s6
   1327e:	b28ff06f          	j	125a6 <_vfprintf_r+0xec2>
   13282:	56c1                	li	a3,-16
   13284:	40c00b3b          	negw	s6,a2
   13288:	38d65a63          	bge	a2,a3,1361c <_vfprintf_r+0x1f38>
   1328c:	66e9                	lui	a3,0x1a
   1328e:	fc26                	sd	s1,56(sp)
   13290:	4c41                	li	s8,16
   13292:	4c9d                	li	s9,7
   13294:	8dc2                	mv	s11,a6
   13296:	e3868493          	addi	s1,a3,-456 # 19e38 <zeroes.0>
   1329a:	a021                	j	132a2 <_vfprintf_r+0x1bbe>
   1329c:	3b41                	addiw	s6,s6,-16
   1329e:	0b6c5463          	bge	s8,s6,13346 <_vfprintf_r+0x1c62>
   132a2:	07c1                	addi	a5,a5,16
   132a4:	2705                	addiw	a4,a4,1
   132a6:	009d3023          	sd	s1,0(s10)
   132aa:	018d3423          	sd	s8,8(s10)
   132ae:	f9be                	sd	a5,240(sp)
   132b0:	d5ba                	sw	a4,232(sp)
   132b2:	0d41                	addi	s10,s10,16
   132b4:	feecd4e3          	bge	s9,a4,1329c <_vfprintf_r+0x1bb8>
   132b8:	65a2                	ld	a1,8(sp)
   132ba:	6502                	ld	a0,0(sp)
   132bc:	1190                	addi	a2,sp,224
   132be:	426000ef          	jal	136e4 <__sprint_r>
   132c2:	90051663          	bnez	a0,123ce <_vfprintf_r+0xcea>
   132c6:	77ce                	ld	a5,240(sp)
   132c8:	572e                	lw	a4,232(sp)
   132ca:	8d4e                	mv	s10,s3
   132cc:	bfc1                	j	1329c <_vfprintf_r+0x1bb8>
   132ce:	8f4a                	mv	t5,s2
   132d0:	cd6ff06f          	j	127a6 <_vfprintf_r+0x10c2>
   132d4:	e4868693          	addi	a3,a3,-440
   132d8:	9aaff06f          	j	12482 <_vfprintf_r+0xd9e>
   132dc:	8562                	mv	a0,s8
   132de:	85e6                	mv	a1,s9
   132e0:	4601                	li	a2,0
   132e2:	4681                	li	a3,0
   132e4:	f042                	sd	a6,32(sp)
   132e6:	566050ef          	jal	1884c <__eqtf2>
   132ea:	7802                	ld	a6,32(sp)
   132ec:	20050263          	beqz	a0,134f0 <_vfprintf_r+0x1e0c>
   132f0:	77c2                	ld	a5,48(sp)
   132f2:	6fae                	ld	t6,200(sp)
   132f4:	00f808b3          	add	a7,a6,a5
   132f8:	991feee3          	bltu	t6,a7,12c94 <_vfprintf_r+0x15b0>
   132fc:	410f8fb3          	sub	t6,t6,a6
   13300:	000f879b          	sext.w	a5,t6
   13304:	f83e                	sd	a5,48(sp)
   13306:	57ca                	lw	a5,176(sp)
   13308:	fc3e                	sd	a5,56(sp)
   1330a:	bb5d                	j	130c0 <_vfprintf_r+0x19dc>
   1330c:	67c6                	ld	a5,80(sp)
   1330e:	06700d93          	li	s11,103
   13312:	01f78cbb          	addw	s9,a5,t6
   13316:	77e2                	ld	a5,56(sp)
   13318:	9cf04ae3          	bgtz	a5,12cec <_vfprintf_r+0x1608>
   1331c:	40fc8fbb          	subw	t6,s9,a5
   13320:	001f8c9b          	addiw	s9,t6,1
   13324:	87e6                	mv	a5,s9
   13326:	e00cdfe3          	bgez	s9,13144 <_vfprintf_r+0x1a60>
   1332a:	4781                	li	a5,0
   1332c:	bd21                	j	13144 <_vfprintf_r+0x1a60>
   1332e:	e3868693          	addi	a3,a3,-456
   13332:	85eff06f          	j	12390 <_vfprintf_r+0xcac>
   13336:	8cda                	mv	s9,s6
   13338:	8bda                	mv	s7,s6
   1333a:	e082                	sd	zero,64(sp)
   1333c:	4b01                	li	s6,0
   1333e:	e482                	sd	zero,72(sp)
   13340:	fc02                	sd	zero,56(sp)
   13342:	d4cfe06f          	j	1188e <_vfprintf_r+0x1aa>
   13346:	86a6                	mv	a3,s1
   13348:	74e2                	ld	s1,56(sp)
   1334a:	886e                	mv	a6,s11
   1334c:	97da                	add	a5,a5,s6
   1334e:	2705                	addiw	a4,a4,1
   13350:	00dd3023          	sd	a3,0(s10)
   13354:	f9be                	sd	a5,240(sp)
   13356:	d5ba                	sw	a4,232(sp)
   13358:	016d3423          	sd	s6,8(s10)
   1335c:	469d                	li	a3,7
   1335e:	e4e6d2e3          	bge	a3,a4,131a2 <_vfprintf_r+0x1abe>
   13362:	65a2                	ld	a1,8(sp)
   13364:	6502                	ld	a0,0(sp)
   13366:	1190                	addi	a2,sp,224
   13368:	fc42                	sd	a6,56(sp)
   1336a:	37a000ef          	jal	136e4 <__sprint_r>
   1336e:	c119                	beqz	a0,13374 <_vfprintf_r+0x1c90>
   13370:	85eff06f          	j	123ce <_vfprintf_r+0xcea>
   13374:	77ce                	ld	a5,240(sp)
   13376:	572e                	lw	a4,232(sp)
   13378:	7862                	ld	a6,56(sp)
   1337a:	8d4e                	mv	s10,s3
   1337c:	ea8ff06f          	j	12a24 <_vfprintf_r+0x1340>
   13380:	57fd                	li	a5,-1
   13382:	e83e                	sd	a5,16(sp)
   13384:	864ff06f          	j	123e8 <_vfprintf_r+0xd04>
   13388:	00e97733          	and	a4,s2,a4
   1338c:	e319                	bnez	a4,13392 <_vfprintf_r+0x1cae>
   1338e:	893fe06f          	j	11c20 <_vfprintf_r+0x53c>
   13392:	889fe06f          	j	11c1a <_vfprintf_r+0x536>
   13396:	57fd                	li	a5,-1
   13398:	17fe                	slli	a5,a5,0x3f
   1339a:	8dbd                	xor	a1,a1,a5
   1339c:	02d00793          	li	a5,45
   133a0:	f0be                	sd	a5,96(sp)
   133a2:	f002                	sd	zero,32(sp)
   133a4:	0f810813          	addi	a6,sp,248
   133a8:	e86fe06f          	j	11a2e <_vfprintf_r+0x34a>
   133ac:	4681                	li	a3,0
   133ae:	f002                	sd	zero,32(sp)
   133b0:	06700d93          	li	s11,103
   133b4:	e082                	sd	zero,64(sp)
   133b6:	e482                	sd	zero,72(sp)
   133b8:	88ffe06f          	j	11c46 <_vfprintf_r+0x562>
   133bc:	c394                	sw	a3,0(a5)
   133be:	ec3a                	sd	a4,24(sp)
   133c0:	beafe06f          	j	117aa <_vfprintf_r+0xc6>
   133c4:	6869                	lui	a6,0x1a
   133c6:	b5880813          	addi	a6,a6,-1192 # 19b58 <__clzdi2+0xf2>
   133ca:	82fff06f          	j	12bf8 <_vfprintf_r+0x1514>
   133ce:	6869                	lui	a6,0x1a
   133d0:	b6080813          	addi	a6,a6,-1184 # 19b60 <__clzdi2+0xfa>
   133d4:	825ff06f          	j	12bf8 <_vfprintf_r+0x1514>
   133d8:	06700d93          	li	s11,103
   133dc:	7666                	ld	a2,120(sp)
   133de:	0ff00713          	li	a4,255
   133e2:	00064783          	lbu	a5,0(a2)
   133e6:	20e78f63          	beq	a5,a4,13604 <_vfprintf_r+0x1f20>
   133ea:	76e2                	ld	a3,56(sp)
   133ec:	4501                	li	a0,0
   133ee:	4581                	li	a1,0
   133f0:	00d7da63          	bge	a5,a3,13404 <_vfprintf_r+0x1d20>
   133f4:	9e9d                	subw	a3,a3,a5
   133f6:	00164783          	lbu	a5,1(a2)
   133fa:	c7a9                	beqz	a5,13444 <_vfprintf_r+0x1d60>
   133fc:	2585                	addiw	a1,a1,1
   133fe:	0605                	addi	a2,a2,1
   13400:	fee798e3          	bne	a5,a4,133f0 <_vfprintf_r+0x1d0c>
   13404:	fcb2                	sd	a2,120(sp)
   13406:	fc36                	sd	a3,56(sp)
   13408:	e4ae                	sd	a1,72(sp)
   1340a:	e0aa                	sd	a0,64(sp)
   1340c:	6726                	ld	a4,72(sp)
   1340e:	6786                	ld	a5,64(sp)
   13410:	9fb9                	addw	a5,a5,a4
   13412:	672a                	ld	a4,136(sp)
   13414:	02e787bb          	mulw	a5,a5,a4
   13418:	01978cbb          	addw	s9,a5,s9
   1341c:	87e6                	mv	a5,s9
   1341e:	000cd363          	bgez	s9,13424 <_vfprintf_r+0x1d40>
   13422:	4781                	li	a5,0
   13424:	7706                	ld	a4,96(sp)
   13426:	00078b9b          	sext.w	s7,a5
   1342a:	16070b63          	beqz	a4,135a0 <_vfprintf_r+0x1ebc>
   1342e:	02d00713          	li	a4,45
   13432:	690a                	ld	s2,128(sp)
   13434:	0ae103a3          	sb	a4,167(sp)
   13438:	00178b9b          	addiw	s7,a5,1
   1343c:	f002                	sd	zero,32(sp)
   1343e:	4b01                	li	s6,0
   13440:	c4efe06f          	j	1188e <_vfprintf_r+0x1aa>
   13444:	00064783          	lbu	a5,0(a2)
   13448:	2505                	addiw	a0,a0,1
   1344a:	bf5d                	j	13400 <_vfprintf_r+0x1d1c>
   1344c:	6869                	lui	a6,0x1a
   1344e:	b6080813          	addi	a6,a6,-1184 # 19b60 <__clzdi2+0xfa>
   13452:	bebd                	j	12fd0 <_vfprintf_r+0x18ec>
   13454:	64a2                	ld	s1,8(sp)
   13456:	f85fe06f          	j	123da <_vfprintf_r+0xcf6>
   1345a:	410887bb          	subw	a5,a7,a6
   1345e:	f83e                	sd	a5,48(sp)
   13460:	57ca                	lw	a5,176(sp)
   13462:	fc3e                	sd	a5,56(sp)
   13464:	b08d                	j	12cc6 <_vfprintf_r+0x15e2>
   13466:	000cd863          	bgez	s9,13476 <_vfprintf_r+0x1d92>
   1346a:	17fe                	slli	a5,a5,0x3f
   1346c:	00fcccb3          	xor	s9,s9,a5
   13470:	02d00793          	li	a5,45
   13474:	f0be                	sd	a5,96(sp)
   13476:	6502                	ld	a0,0(sp)
   13478:	0b410813          	addi	a6,sp,180
   1347c:	0c810893          	addi	a7,sp,200
   13480:	191c                	addi	a5,sp,176
   13482:	4705                	li	a4,1
   13484:	4689                	li	a3,2
   13486:	85e2                	mv	a1,s8
   13488:	8666                	mv	a2,s9
   1348a:	3e0010ef          	jal	1486a <_ldtoa_r>
   1348e:	4b05                	li	s6,1
   13490:	f85a                	sd	s6,48(sp)
   13492:	882a                	mv	a6,a0
   13494:	b911                	j	130a8 <_vfprintf_r+0x19c4>
   13496:	4601                	li	a2,0
   13498:	4681                	li	a3,0
   1349a:	8562                	mv	a0,s8
   1349c:	85e6                	mv	a1,s9
   1349e:	f842                	sd	a6,48(sp)
   134a0:	f03e                	sd	a5,32(sp)
   134a2:	3aa050ef          	jal	1884c <__eqtf2>
   134a6:	7782                	ld	a5,32(sp)
   134a8:	7842                	ld	a6,48(sp)
   134aa:	e539                	bnez	a0,134f8 <_vfprintf_r+0x1e14>
   134ac:	574a                	lw	a4,176(sp)
   134ae:	97ba                	add	a5,a5,a4
   134b0:	410787bb          	subw	a5,a5,a6
   134b4:	fc3a                	sd	a4,56(sp)
   134b6:	f83e                	sd	a5,48(sp)
   134b8:	80fff06f          	j	12cc6 <_vfprintf_r+0x15e2>
   134bc:	87de                	mv	a5,s7
   134be:	8bd6                	mv	s7,s5
   134c0:	8ae2                	mv	s5,s8
   134c2:	8c3e                	mv	s8,a5
   134c4:	74e2                	ld	s1,56(sp)
   134c6:	6806                	ld	a6,64(sp)
   134c8:	6926                	ld	s2,72(sp)
   134ca:	9b5e                	add	s6,s6,s7
   134cc:	87de                	mv	a5,s7
   134ce:	03000693          	li	a3,48
   134d2:	000c5463          	bgez	s8,134da <_vfprintf_r+0x1df6>
   134d6:	e8efe06f          	j	11b64 <_vfprintf_r+0x480>
   134da:	0785                	addi	a5,a5,1
   134dc:	fed78fa3          	sb	a3,-1(a5)
   134e0:	ff679de3          	bne	a5,s6,134da <_vfprintf_r+0x1df6>
   134e4:	001b8713          	addi	a4,s7,1
   134e8:	01870bb3          	add	s7,a4,s8
   134ec:	e78fe06f          	j	11b64 <_vfprintf_r+0x480>
   134f0:	57ca                	lw	a5,176(sp)
   134f2:	7fc2                	ld	t6,48(sp)
   134f4:	fc3e                	sd	a5,56(sp)
   134f6:	b6e9                	j	130c0 <_vfprintf_r+0x19dc>
   134f8:	4705                	li	a4,1
   134fa:	4167073b          	subw	a4,a4,s6
   134fe:	d93a                	sw	a4,176(sp)
   13500:	f72ff06f          	j	12c72 <_vfprintf_r+0x158e>
   13504:	6762                	ld	a4,24(sp)
   13506:	431c                	lw	a5,0(a4)
   13508:	0721                	addi	a4,a4,8
   1350a:	00078b1b          	sext.w	s6,a5
   1350e:	0007d363          	bgez	a5,13514 <_vfprintf_r+0x1e30>
   13512:	5b7d                	li	s6,-1
   13514:	001ac303          	lbu	t1,1(s5)
   13518:	ec3a                	sd	a4,24(sp)
   1351a:	8ab2                	mv	s5,a2
   1351c:	b02fe06f          	j	1181e <_vfprintf_r+0x13a>
   13520:	e3868693          	addi	a3,a3,-456
   13524:	e38ff06f          	j	12b5c <_vfprintf_r+0x1478>
   13528:	67a6                	ld	a5,72(sp)
   1352a:	ef9d                	bnez	a5,13568 <_vfprintf_r+0x1e84>
   1352c:	7786                	ld	a5,96(sp)
   1352e:	c3f1                	beqz	a5,135f2 <_vfprintf_r+0x1f0e>
   13530:	02d00793          	li	a5,45
   13534:	690a                	ld	s2,128(sp)
   13536:	0af103a3          	sb	a5,167(sp)
   1353a:	4b01                	li	s6,0
   1353c:	e082                	sd	zero,64(sp)
   1353e:	f002                	sd	zero,32(sp)
   13540:	4c85                	li	s9,1
   13542:	06600d93          	li	s11,102
   13546:	4b89                	li	s7,2
   13548:	b46fe06f          	j	1188e <_vfprintf_r+0x1aa>
   1354c:	4681                	li	a3,0
   1354e:	e082                	sd	zero,64(sp)
   13550:	f002                	sd	zero,32(sp)
   13552:	ef4fe06f          	j	11c46 <_vfprintf_r+0x562>
   13556:	1b7e                	slli	s6,s6,0x3f
   13558:	02d00793          	li	a5,45
   1355c:	016cccb3          	xor	s9,s9,s6
   13560:	f0be                	sd	a5,96(sp)
   13562:	4b19                	li	s6,6
   13564:	edaff06f          	j	12c3e <_vfprintf_r+0x155a>
   13568:	67c6                	ld	a5,80(sp)
   1356a:	00178f9b          	addiw	t6,a5,1
   1356e:	016f8cbb          	addw	s9,t6,s6
   13572:	87e6                	mv	a5,s9
   13574:	000cd363          	bgez	s9,1357a <_vfprintf_r+0x1e96>
   13578:	4781                	li	a5,0
   1357a:	7706                	ld	a4,96(sp)
   1357c:	00078b9b          	sext.w	s7,a5
   13580:	cb1d                	beqz	a4,135b6 <_vfprintf_r+0x1ed2>
   13582:	02d00713          	li	a4,45
   13586:	690a                	ld	s2,128(sp)
   13588:	0ae103a3          	sb	a4,167(sp)
   1358c:	00178b9b          	addiw	s7,a5,1
   13590:	f002                	sd	zero,32(sp)
   13592:	4b01                	li	s6,0
   13594:	e082                	sd	zero,64(sp)
   13596:	e482                	sd	zero,72(sp)
   13598:	06600d93          	li	s11,102
   1359c:	af2fe06f          	j	1188e <_vfprintf_r+0x1aa>
   135a0:	4681                	li	a3,0
   135a2:	f002                	sd	zero,32(sp)
   135a4:	ea2fe06f          	j	11c46 <_vfprintf_r+0x562>
   135a8:	e3868693          	addi	a3,a3,-456
   135ac:	ba11                	j	12ec0 <_vfprintf_r+0x17dc>
   135ae:	4789                	li	a5,2
   135b0:	f4be                	sd	a5,104(sp)
   135b2:	e56fe06f          	j	11c08 <_vfprintf_r+0x524>
   135b6:	4681                	li	a3,0
   135b8:	f002                	sd	zero,32(sp)
   135ba:	06600d93          	li	s11,102
   135be:	e082                	sd	zero,64(sp)
   135c0:	e482                	sd	zero,72(sp)
   135c2:	e84fe06f          	j	11c46 <_vfprintf_r+0x562>
   135c6:	f02a                	sd	a0,32(sp)
   135c8:	85e6                	mv	a1,s9
   135ca:	8562                	mv	a0,s8
   135cc:	4601                	li	a2,0
   135ce:	4681                	li	a3,0
   135d0:	27c050ef          	jal	1884c <__eqtf2>
   135d4:	7802                	ld	a6,32(sp)
   135d6:	c13d                	beqz	a0,1363c <_vfprintf_r+0x1f58>
   135d8:	77c2                	ld	a5,48(sp)
   135da:	6fae                	ld	t6,200(sp)
   135dc:	00f808b3          	add	a7,a6,a5
   135e0:	eb1fea63          	bltu	t6,a7,12c94 <_vfprintf_r+0x15b0>
   135e4:	410f87bb          	subw	a5,t6,a6
   135e8:	f83e                	sd	a5,48(sp)
   135ea:	57ca                	lw	a5,176(sp)
   135ec:	fc3e                	sd	a5,56(sp)
   135ee:	ed0ff06f          	j	12cbe <_vfprintf_r+0x15da>
   135f2:	4b85                	li	s7,1
   135f4:	8cde                	mv	s9,s7
   135f6:	4681                	li	a3,0
   135f8:	e082                	sd	zero,64(sp)
   135fa:	f002                	sd	zero,32(sp)
   135fc:	06600d93          	li	s11,102
   13600:	e46fe06f          	j	11c46 <_vfprintf_r+0x562>
   13604:	e082                	sd	zero,64(sp)
   13606:	e482                	sd	zero,72(sp)
   13608:	b511                	j	1340c <_vfprintf_r+0x1d28>
   1360a:	64a2                	ld	s1,8(sp)
   1360c:	0104d783          	lhu	a5,16(s1)
   13610:	0407e793          	ori	a5,a5,64
   13614:	00f49823          	sh	a5,16(s1)
   13618:	dc3fe06f          	j	123da <_vfprintf_r+0xcf6>
   1361c:	66e9                	lui	a3,0x1a
   1361e:	e3868693          	addi	a3,a3,-456 # 19e38 <zeroes.0>
   13622:	b32d                	j	1334c <_vfprintf_r+0x1c68>
   13624:	4b01                	li	s6,0
   13626:	e082                	sd	zero,64(sp)
   13628:	e482                	sd	zero,72(sp)
   1362a:	f002                	sd	zero,32(sp)
   1362c:	4c8d                	li	s9,3
   1362e:	4b91                	li	s7,4
   13630:	a5efe06f          	j	1188e <_vfprintf_r+0x1aa>
   13634:	7742                	ld	a4,48(sp)
   13636:	9742                	add	a4,a4,a6
   13638:	fb2ff06f          	j	12dea <_vfprintf_r+0x1706>
   1363c:	57ca                	lw	a5,176(sp)
   1363e:	fc3e                	sd	a5,56(sp)
   13640:	bc49                	j	130d2 <_vfprintf_r+0x19ee>

0000000000013642 <vfprintf>:
   13642:	872a                	mv	a4,a0
   13644:	1f81b503          	ld	a0,504(gp) # 1bf20 <_impure_ptr>
   13648:	86b2                	mv	a3,a2
   1364a:	862e                	mv	a2,a1
   1364c:	85ba                	mv	a1,a4
   1364e:	896fe06f          	j	116e4 <_vfprintf_r>

0000000000013652 <__sbprintf>:
   13652:	0105d783          	lhu	a5,16(a1)
   13656:	0ac5ae83          	lw	t4,172(a1)
   1365a:	0125de03          	lhu	t3,18(a1)
   1365e:	0305b303          	ld	t1,48(a1)
   13662:	0405b883          	ld	a7,64(a1)
   13666:	b2010113          	addi	sp,sp,-1248
   1366a:	9bf5                	andi	a5,a5,-3
   1366c:	0c010813          	addi	a6,sp,192
   13670:	40000713          	li	a4,1024
   13674:	4c813823          	sd	s0,1232(sp)
   13678:	842e                	mv	s0,a1
   1367a:	080c                	addi	a1,sp,16
   1367c:	4c913423          	sd	s1,1224(sp)
   13680:	02f11023          	sh	a5,32(sp)
   13684:	4c113c23          	sd	ra,1240(sp)
   13688:	dc02                	sw	zero,56(sp)
   1368a:	df76                	sw	t4,188(sp)
   1368c:	03c11123          	sh	t3,34(sp)
   13690:	e09a                	sd	t1,64(sp)
   13692:	e8c6                	sd	a7,80(sp)
   13694:	e842                	sd	a6,16(sp)
   13696:	f442                	sd	a6,40(sp)
   13698:	ce3a                	sw	a4,28(sp)
   1369a:	d83a                	sw	a4,48(sp)
   1369c:	84aa                	mv	s1,a0
   1369e:	846fe0ef          	jal	116e4 <_vfprintf_r>
   136a2:	87aa                	mv	a5,a0
   136a4:	02055763          	bgez	a0,136d2 <__sbprintf+0x80>
   136a8:	02015703          	lhu	a4,32(sp)
   136ac:	04077713          	andi	a4,a4,64
   136b0:	c719                	beqz	a4,136be <__sbprintf+0x6c>
   136b2:	01045703          	lhu	a4,16(s0)
   136b6:	04076713          	ori	a4,a4,64
   136ba:	00e41823          	sh	a4,16(s0)
   136be:	4d813083          	ld	ra,1240(sp)
   136c2:	4d013403          	ld	s0,1232(sp)
   136c6:	4c813483          	ld	s1,1224(sp)
   136ca:	853e                	mv	a0,a5
   136cc:	4e010113          	addi	sp,sp,1248
   136d0:	8082                	ret
   136d2:	e42a                	sd	a0,8(sp)
   136d4:	080c                	addi	a1,sp,16
   136d6:	8526                	mv	a0,s1
   136d8:	29e000ef          	jal	13976 <_fflush_r>
   136dc:	67a2                	ld	a5,8(sp)
   136de:	d569                	beqz	a0,136a8 <__sbprintf+0x56>
   136e0:	57fd                	li	a5,-1
   136e2:	b7d9                	j	136a8 <__sbprintf+0x56>

00000000000136e4 <__sprint_r>:
   136e4:	6a18                	ld	a4,16(a2)
   136e6:	e709                	bnez	a4,136f0 <__sprint_r+0xc>
   136e8:	4501                	li	a0,0
   136ea:	00062423          	sw	zero,8(a2)
   136ee:	8082                	ret
   136f0:	1101                	addi	sp,sp,-32
   136f2:	ec06                	sd	ra,24(sp)
   136f4:	e432                	sd	a2,8(sp)
   136f6:	310000ef          	jal	13a06 <__sfvwrite_r>
   136fa:	67a2                	ld	a5,8(sp)
   136fc:	60e2                	ld	ra,24(sp)
   136fe:	0007b823          	sd	zero,16(a5)
   13702:	0007a423          	sw	zero,8(a5)
   13706:	6105                	addi	sp,sp,32
   13708:	8082                	ret

000000000001370a <_fclose_r>:
   1370a:	1101                	addi	sp,sp,-32
   1370c:	ec06                	sd	ra,24(sp)
   1370e:	e04a                	sd	s2,0(sp)
   13710:	cdbd                	beqz	a1,1378e <_fclose_r+0x84>
   13712:	e822                	sd	s0,16(sp)
   13714:	e426                	sd	s1,8(sp)
   13716:	842e                	mv	s0,a1
   13718:	84aa                	mv	s1,a0
   1371a:	c119                	beqz	a0,13720 <_fclose_r+0x16>
   1371c:	653c                	ld	a5,72(a0)
   1371e:	cfc1                	beqz	a5,137b6 <_fclose_r+0xac>
   13720:	f15fc0ef          	jal	10634 <__sfp_lock_acquire>
   13724:	01041783          	lh	a5,16(s0)
   13728:	cfb9                	beqz	a5,13786 <_fclose_r+0x7c>
   1372a:	85a2                	mv	a1,s0
   1372c:	8526                	mv	a0,s1
   1372e:	096000ef          	jal	137c4 <__sflush_r>
   13732:	683c                	ld	a5,80(s0)
   13734:	892a                	mv	s2,a0
   13736:	c791                	beqz	a5,13742 <_fclose_r+0x38>
   13738:	780c                	ld	a1,48(s0)
   1373a:	8526                	mv	a0,s1
   1373c:	9782                	jalr	a5
   1373e:	06054563          	bltz	a0,137a8 <_fclose_r+0x9e>
   13742:	01045783          	lhu	a5,16(s0)
   13746:	0807f793          	andi	a5,a5,128
   1374a:	eba1                	bnez	a5,1379a <_fclose_r+0x90>
   1374c:	6c2c                	ld	a1,88(s0)
   1374e:	c991                	beqz	a1,13762 <_fclose_r+0x58>
   13750:	07440793          	addi	a5,s0,116
   13754:	00f58563          	beq	a1,a5,1375e <_fclose_r+0x54>
   13758:	8526                	mv	a0,s1
   1375a:	f04fd0ef          	jal	10e5e <_free_r>
   1375e:	04043c23          	sd	zero,88(s0)
   13762:	7c2c                	ld	a1,120(s0)
   13764:	c591                	beqz	a1,13770 <_fclose_r+0x66>
   13766:	8526                	mv	a0,s1
   13768:	ef6fd0ef          	jal	10e5e <_free_r>
   1376c:	06043c23          	sd	zero,120(s0)
   13770:	00041823          	sh	zero,16(s0)
   13774:	ec3fc0ef          	jal	10636 <__sfp_lock_release>
   13778:	60e2                	ld	ra,24(sp)
   1377a:	6442                	ld	s0,16(sp)
   1377c:	64a2                	ld	s1,8(sp)
   1377e:	854a                	mv	a0,s2
   13780:	6902                	ld	s2,0(sp)
   13782:	6105                	addi	sp,sp,32
   13784:	8082                	ret
   13786:	eb1fc0ef          	jal	10636 <__sfp_lock_release>
   1378a:	6442                	ld	s0,16(sp)
   1378c:	64a2                	ld	s1,8(sp)
   1378e:	60e2                	ld	ra,24(sp)
   13790:	4901                	li	s2,0
   13792:	854a                	mv	a0,s2
   13794:	6902                	ld	s2,0(sp)
   13796:	6105                	addi	sp,sp,32
   13798:	8082                	ret
   1379a:	6c0c                	ld	a1,24(s0)
   1379c:	8526                	mv	a0,s1
   1379e:	ec0fd0ef          	jal	10e5e <_free_r>
   137a2:	6c2c                	ld	a1,88(s0)
   137a4:	f5d5                	bnez	a1,13750 <_fclose_r+0x46>
   137a6:	bf75                	j	13762 <_fclose_r+0x58>
   137a8:	01045783          	lhu	a5,16(s0)
   137ac:	597d                	li	s2,-1
   137ae:	0807f793          	andi	a5,a5,128
   137b2:	dfc9                	beqz	a5,1374c <_fclose_r+0x42>
   137b4:	b7dd                	j	1379a <_fclose_r+0x90>
   137b6:	e69fc0ef          	jal	1061e <__sinit>
   137ba:	b79d                	j	13720 <_fclose_r+0x16>

00000000000137bc <fclose>:
   137bc:	85aa                	mv	a1,a0
   137be:	1f81b503          	ld	a0,504(gp) # 1bf20 <_impure_ptr>
   137c2:	b7a1                	j	1370a <_fclose_r>

00000000000137c4 <__sflush_r>:
   137c4:	01059703          	lh	a4,16(a1)
   137c8:	7179                	addi	sp,sp,-48
   137ca:	f022                	sd	s0,32(sp)
   137cc:	e44e                	sd	s3,8(sp)
   137ce:	f406                	sd	ra,40(sp)
   137d0:	00877793          	andi	a5,a4,8
   137d4:	842e                	mv	s0,a1
   137d6:	89aa                	mv	s3,a0
   137d8:	e7f9                	bnez	a5,138a6 <__sflush_r+0xe2>
   137da:	6785                	lui	a5,0x1
   137dc:	80078793          	addi	a5,a5,-2048 # 800 <exit-0xf920>
   137e0:	4594                	lw	a3,8(a1)
   137e2:	8fd9                	or	a5,a5,a4
   137e4:	00f59823          	sh	a5,16(a1)
   137e8:	10d05c63          	blez	a3,13900 <__sflush_r+0x13c>
   137ec:	04843803          	ld	a6,72(s0)
   137f0:	0a080563          	beqz	a6,1389a <__sflush_r+0xd6>
   137f4:	ec26                	sd	s1,24(sp)
   137f6:	03371693          	slli	a3,a4,0x33
   137fa:	0009a483          	lw	s1,0(s3)
   137fe:	0009a023          	sw	zero,0(s3)
   13802:	1006c663          	bltz	a3,1390e <__sflush_r+0x14a>
   13806:	780c                	ld	a1,48(s0)
   13808:	4601                	li	a2,0
   1380a:	4685                	li	a3,1
   1380c:	854e                	mv	a0,s3
   1380e:	9802                	jalr	a6
   13810:	57fd                	li	a5,-1
   13812:	862a                	mv	a2,a0
   13814:	12f50463          	beq	a0,a5,1393c <__sflush_r+0x178>
   13818:	01041783          	lh	a5,16(s0)
   1381c:	04843803          	ld	a6,72(s0)
   13820:	8b91                	andi	a5,a5,4
   13822:	c799                	beqz	a5,13830 <__sflush_r+0x6c>
   13824:	4418                	lw	a4,8(s0)
   13826:	6c3c                	ld	a5,88(s0)
   13828:	8e19                	sub	a2,a2,a4
   1382a:	c399                	beqz	a5,13830 <__sflush_r+0x6c>
   1382c:	583c                	lw	a5,112(s0)
   1382e:	8e1d                	sub	a2,a2,a5
   13830:	780c                	ld	a1,48(s0)
   13832:	4681                	li	a3,0
   13834:	854e                	mv	a0,s3
   13836:	9802                	jalr	a6
   13838:	57fd                	li	a5,-1
   1383a:	01041703          	lh	a4,16(s0)
   1383e:	0cf51a63          	bne	a0,a5,13912 <__sflush_r+0x14e>
   13842:	0009a683          	lw	a3,0(s3)
   13846:	47f5                	li	a5,29
   13848:	12d7e263          	bltu	a5,a3,1396c <__sflush_r+0x1a8>
   1384c:	204007b7          	lui	a5,0x20400
   13850:	0785                	addi	a5,a5,1 # 20400001 <__BSS_END__+0x203e3ad9>
   13852:	00d7d7b3          	srl	a5,a5,a3
   13856:	8b85                	andi	a5,a5,1
   13858:	10078a63          	beqz	a5,1396c <__sflush_r+0x1a8>
   1385c:	6c14                	ld	a3,24(s0)
   1385e:	77fd                	lui	a5,0xfffff
   13860:	7ff78793          	addi	a5,a5,2047 # fffffffffffff7ff <__BSS_END__+0xfffffffffffe32d7>
   13864:	8ff9                	and	a5,a5,a4
   13866:	00f41823          	sh	a5,16(s0)
   1386a:	00042423          	sw	zero,8(s0)
   1386e:	e014                	sd	a3,0(s0)
   13870:	03371793          	slli	a5,a4,0x33
   13874:	0007d563          	bgez	a5,1387e <__sflush_r+0xba>
   13878:	0009a783          	lw	a5,0(s3)
   1387c:	cbcd                	beqz	a5,1392e <__sflush_r+0x16a>
   1387e:	6c2c                	ld	a1,88(s0)
   13880:	0099a023          	sw	s1,0(s3)
   13884:	c9d5                	beqz	a1,13938 <__sflush_r+0x174>
   13886:	07440793          	addi	a5,s0,116
   1388a:	00f58563          	beq	a1,a5,13894 <__sflush_r+0xd0>
   1388e:	854e                	mv	a0,s3
   13890:	dcefd0ef          	jal	10e5e <_free_r>
   13894:	64e2                	ld	s1,24(sp)
   13896:	04043c23          	sd	zero,88(s0)
   1389a:	70a2                	ld	ra,40(sp)
   1389c:	7402                	ld	s0,32(sp)
   1389e:	69a2                	ld	s3,8(sp)
   138a0:	4501                	li	a0,0
   138a2:	6145                	addi	sp,sp,48
   138a4:	8082                	ret
   138a6:	e84a                	sd	s2,16(sp)
   138a8:	0185b903          	ld	s2,24(a1)
   138ac:	04090f63          	beqz	s2,1390a <__sflush_r+0x146>
   138b0:	ec26                	sd	s1,24(sp)
   138b2:	6184                	ld	s1,0(a1)
   138b4:	8b0d                	andi	a4,a4,3
   138b6:	0125b023          	sd	s2,0(a1)
   138ba:	412484bb          	subw	s1,s1,s2
   138be:	4781                	li	a5,0
   138c0:	e311                	bnez	a4,138c4 <__sflush_r+0x100>
   138c2:	519c                	lw	a5,32(a1)
   138c4:	c45c                	sw	a5,12(s0)
   138c6:	00904663          	bgtz	s1,138d2 <__sflush_r+0x10e>
   138ca:	a83d                	j	13908 <__sflush_r+0x144>
   138cc:	992a                	add	s2,s2,a0
   138ce:	02905d63          	blez	s1,13908 <__sflush_r+0x144>
   138d2:	603c                	ld	a5,64(s0)
   138d4:	780c                	ld	a1,48(s0)
   138d6:	86a6                	mv	a3,s1
   138d8:	864a                	mv	a2,s2
   138da:	854e                	mv	a0,s3
   138dc:	9782                	jalr	a5
   138de:	9c89                	subw	s1,s1,a0
   138e0:	fea046e3          	bgtz	a0,138cc <__sflush_r+0x108>
   138e4:	01045783          	lhu	a5,16(s0)
   138e8:	6942                	ld	s2,16(sp)
   138ea:	0407e793          	ori	a5,a5,64
   138ee:	00f41823          	sh	a5,16(s0)
   138f2:	70a2                	ld	ra,40(sp)
   138f4:	7402                	ld	s0,32(sp)
   138f6:	64e2                	ld	s1,24(sp)
   138f8:	69a2                	ld	s3,8(sp)
   138fa:	557d                	li	a0,-1
   138fc:	6145                	addi	sp,sp,48
   138fe:	8082                	ret
   13900:	59b4                	lw	a3,112(a1)
   13902:	eed045e3          	bgtz	a3,137ec <__sflush_r+0x28>
   13906:	bf51                	j	1389a <__sflush_r+0xd6>
   13908:	64e2                	ld	s1,24(sp)
   1390a:	6942                	ld	s2,16(sp)
   1390c:	b779                	j	1389a <__sflush_r+0xd6>
   1390e:	6850                	ld	a2,144(s0)
   13910:	bf01                	j	13820 <__sflush_r+0x5c>
   13912:	6c14                	ld	a3,24(s0)
   13914:	77fd                	lui	a5,0xfffff
   13916:	7ff78793          	addi	a5,a5,2047 # fffffffffffff7ff <__BSS_END__+0xfffffffffffe32d7>
   1391a:	8ff9                	and	a5,a5,a4
   1391c:	00f41823          	sh	a5,16(s0)
   13920:	00042423          	sw	zero,8(s0)
   13924:	e014                	sd	a3,0(s0)
   13926:	03371793          	slli	a5,a4,0x33
   1392a:	f407dae3          	bgez	a5,1387e <__sflush_r+0xba>
   1392e:	6c2c                	ld	a1,88(s0)
   13930:	e848                	sd	a0,144(s0)
   13932:	0099a023          	sw	s1,0(s3)
   13936:	f9a1                	bnez	a1,13886 <__sflush_r+0xc2>
   13938:	64e2                	ld	s1,24(sp)
   1393a:	b785                	j	1389a <__sflush_r+0xd6>
   1393c:	0009a783          	lw	a5,0(s3)
   13940:	ec078ce3          	beqz	a5,13818 <__sflush_r+0x54>
   13944:	fe378713          	addi	a4,a5,-29
   13948:	17a9                	addi	a5,a5,-22
   1394a:	00173713          	seqz	a4,a4
   1394e:	0017b793          	seqz	a5,a5
   13952:	8fd9                	or	a5,a5,a4
   13954:	c789                	beqz	a5,1395e <__sflush_r+0x19a>
   13956:	0099a023          	sw	s1,0(s3)
   1395a:	64e2                	ld	s1,24(sp)
   1395c:	bf3d                	j	1389a <__sflush_r+0xd6>
   1395e:	01045783          	lhu	a5,16(s0)
   13962:	0407e793          	ori	a5,a5,64
   13966:	00f41823          	sh	a5,16(s0)
   1396a:	b761                	j	138f2 <__sflush_r+0x12e>
   1396c:	04076713          	ori	a4,a4,64
   13970:	00e41823          	sh	a4,16(s0)
   13974:	bfbd                	j	138f2 <__sflush_r+0x12e>

0000000000013976 <_fflush_r>:
   13976:	87aa                	mv	a5,a0
   13978:	c119                	beqz	a0,1397e <_fflush_r+0x8>
   1397a:	6538                	ld	a4,72(a0)
   1397c:	cb01                	beqz	a4,1398c <_fflush_r+0x16>
   1397e:	01059703          	lh	a4,16(a1)
   13982:	e319                	bnez	a4,13988 <_fflush_r+0x12>
   13984:	4501                	li	a0,0
   13986:	8082                	ret
   13988:	853e                	mv	a0,a5
   1398a:	bd2d                	j	137c4 <__sflush_r>
   1398c:	1101                	addi	sp,sp,-32
   1398e:	e42e                	sd	a1,8(sp)
   13990:	ec06                	sd	ra,24(sp)
   13992:	e02a                	sd	a0,0(sp)
   13994:	c8bfc0ef          	jal	1061e <__sinit>
   13998:	65a2                	ld	a1,8(sp)
   1399a:	6782                	ld	a5,0(sp)
   1399c:	01059703          	lh	a4,16(a1)
   139a0:	c709                	beqz	a4,139aa <_fflush_r+0x34>
   139a2:	60e2                	ld	ra,24(sp)
   139a4:	853e                	mv	a0,a5
   139a6:	6105                	addi	sp,sp,32
   139a8:	bd31                	j	137c4 <__sflush_r>
   139aa:	60e2                	ld	ra,24(sp)
   139ac:	4501                	li	a0,0
   139ae:	6105                	addi	sp,sp,32
   139b0:	8082                	ret

00000000000139b2 <fflush>:
   139b2:	c91d                	beqz	a0,139e8 <fflush+0x36>
   139b4:	85aa                	mv	a1,a0
   139b6:	1f81b503          	ld	a0,504(gp) # 1bf20 <_impure_ptr>
   139ba:	c119                	beqz	a0,139c0 <fflush+0xe>
   139bc:	653c                	ld	a5,72(a0)
   139be:	c799                	beqz	a5,139cc <fflush+0x1a>
   139c0:	01059783          	lh	a5,16(a1)
   139c4:	e399                	bnez	a5,139ca <fflush+0x18>
   139c6:	4501                	li	a0,0
   139c8:	8082                	ret
   139ca:	bbed                	j	137c4 <__sflush_r>
   139cc:	1101                	addi	sp,sp,-32
   139ce:	e42e                	sd	a1,8(sp)
   139d0:	e02a                	sd	a0,0(sp)
   139d2:	ec06                	sd	ra,24(sp)
   139d4:	c4bfc0ef          	jal	1061e <__sinit>
   139d8:	65a2                	ld	a1,8(sp)
   139da:	6502                	ld	a0,0(sp)
   139dc:	01059783          	lh	a5,16(a1)
   139e0:	cf99                	beqz	a5,139fe <fflush+0x4c>
   139e2:	60e2                	ld	ra,24(sp)
   139e4:	6105                	addi	sp,sp,32
   139e6:	bbf9                	j	137c4 <__sflush_r>
   139e8:	666d                	lui	a2,0x1b
   139ea:	65d1                	lui	a1,0x14
   139ec:	656d                	lui	a0,0x1b
   139ee:	38060613          	addi	a2,a2,896 # 1b380 <__sglue>
   139f2:	97658593          	addi	a1,a1,-1674 # 13976 <_fflush_r>
   139f6:	39850513          	addi	a0,a0,920 # 1b398 <_impure_data>
   139fa:	c5ffc06f          	j	10658 <_fwalk_sglue>
   139fe:	60e2                	ld	ra,24(sp)
   13a00:	4501                	li	a0,0
   13a02:	6105                	addi	sp,sp,32
   13a04:	8082                	ret

0000000000013a06 <__sfvwrite_r>:
   13a06:	6a1c                	ld	a5,16(a2)
   13a08:	18078d63          	beqz	a5,13ba2 <__sfvwrite_r+0x19c>
   13a0c:	01059683          	lh	a3,16(a1)
   13a10:	711d                	addi	sp,sp,-96
   13a12:	e8a2                	sd	s0,80(sp)
   13a14:	f852                	sd	s4,48(sp)
   13a16:	f456                	sd	s5,40(sp)
   13a18:	ec86                	sd	ra,88(sp)
   13a1a:	0086f793          	andi	a5,a3,8
   13a1e:	842e                	mv	s0,a1
   13a20:	8a2a                	mv	s4,a0
   13a22:	8ab2                	mv	s5,a2
   13a24:	c7bd                	beqz	a5,13a92 <__sfvwrite_r+0x8c>
   13a26:	6d9c                	ld	a5,24(a1)
   13a28:	c7ad                	beqz	a5,13a92 <__sfvwrite_r+0x8c>
   13a2a:	e4a6                	sd	s1,72(sp)
   13a2c:	e0ca                	sd	s2,64(sp)
   13a2e:	fc4e                	sd	s3,56(sp)
   13a30:	f05a                	sd	s6,32(sp)
   13a32:	0026f793          	andi	a5,a3,2
   13a36:	000ab483          	ld	s1,0(s5)
   13a3a:	cfad                	beqz	a5,13ab4 <__sfvwrite_r+0xae>
   13a3c:	80000b37          	lui	s6,0x80000
   13a40:	c00b4b13          	xori	s6,s6,-1024
   13a44:	4981                	li	s3,0
   13a46:	4901                	li	s2,0
   13a48:	864e                	mv	a2,s3
   13a4a:	8552                	mv	a0,s4
   13a4c:	14090563          	beqz	s2,13b96 <__sfvwrite_r+0x190>
   13a50:	86ca                	mv	a3,s2
   13a52:	012b7663          	bgeu	s6,s2,13a5e <__sfvwrite_r+0x58>
   13a56:	800006b7          	lui	a3,0x80000
   13a5a:	c006c693          	xori	a3,a3,-1024
   13a5e:	603c                	ld	a5,64(s0)
   13a60:	780c                	ld	a1,48(s0)
   13a62:	2681                	sext.w	a3,a3
   13a64:	9782                	jalr	a5
   13a66:	2ea05163          	blez	a0,13d48 <__sfvwrite_r+0x342>
   13a6a:	010ab783          	ld	a5,16(s5)
   13a6e:	99aa                	add	s3,s3,a0
   13a70:	40a90933          	sub	s2,s2,a0
   13a74:	8f89                	sub	a5,a5,a0
   13a76:	00fab823          	sd	a5,16(s5)
   13a7a:	f7f9                	bnez	a5,13a48 <__sfvwrite_r+0x42>
   13a7c:	60e6                	ld	ra,88(sp)
   13a7e:	6446                	ld	s0,80(sp)
   13a80:	64a6                	ld	s1,72(sp)
   13a82:	6906                	ld	s2,64(sp)
   13a84:	79e2                	ld	s3,56(sp)
   13a86:	7b02                	ld	s6,32(sp)
   13a88:	7a42                	ld	s4,48(sp)
   13a8a:	7aa2                	ld	s5,40(sp)
   13a8c:	4501                	li	a0,0
   13a8e:	6125                	addi	sp,sp,96
   13a90:	8082                	ret
   13a92:	85a2                	mv	a1,s0
   13a94:	8552                	mv	a0,s4
   13a96:	500000ef          	jal	13f96 <__swsetup_r>
   13a9a:	12051763          	bnez	a0,13bc8 <__sfvwrite_r+0x1c2>
   13a9e:	01041683          	lh	a3,16(s0)
   13aa2:	e4a6                	sd	s1,72(sp)
   13aa4:	e0ca                	sd	s2,64(sp)
   13aa6:	fc4e                	sd	s3,56(sp)
   13aa8:	f05a                	sd	s6,32(sp)
   13aaa:	0026f793          	andi	a5,a3,2
   13aae:	000ab483          	ld	s1,0(s5)
   13ab2:	f7c9                	bnez	a5,13a3c <__sfvwrite_r+0x36>
   13ab4:	ec5e                	sd	s7,24(sp)
   13ab6:	e862                	sd	s8,16(sp)
   13ab8:	0016f793          	andi	a5,a3,1
   13abc:	10079d63          	bnez	a5,13bd6 <__sfvwrite_r+0x1d0>
   13ac0:	601c                	ld	a5,0(s0)
   13ac2:	80000737          	lui	a4,0x80000
   13ac6:	fff74c13          	not	s8,a4
   13aca:	4b01                	li	s6,0
   13acc:	4981                	li	s3,0
   13ace:	0a098e63          	beqz	s3,13b8a <__sfvwrite_r+0x184>
   13ad2:	2006f713          	andi	a4,a3,512
   13ad6:	00c42903          	lw	s2,12(s0)
   13ada:	853e                	mv	a0,a5
   13adc:	18070563          	beqz	a4,13c66 <__sfvwrite_r+0x260>
   13ae0:	0729ee63          	bltu	s3,s2,13b5c <__sfvwrite_r+0x156>
   13ae4:	4806f713          	andi	a4,a3,1152
   13ae8:	8bca                	mv	s7,s2
   13aea:	cb3d                	beqz	a4,13b60 <__sfvwrite_r+0x15a>
   13aec:	5010                	lw	a2,32(s0)
   13aee:	6c0c                	ld	a1,24(s0)
   13af0:	0016171b          	slliw	a4,a2,0x1
   13af4:	9f31                	addw	a4,a4,a2
   13af6:	8f8d                	sub	a5,a5,a1
   13af8:	01f7591b          	srliw	s2,a4,0x1f
   13afc:	00078b9b          	sext.w	s7,a5
   13b00:	00e9093b          	addw	s2,s2,a4
   13b04:	001b8713          	addi	a4,s7,1
   13b08:	4019591b          	sraiw	s2,s2,0x1
   13b0c:	974e                	add	a4,a4,s3
   13b0e:	00e97563          	bgeu	s2,a4,13b18 <__sfvwrite_r+0x112>
   13b12:	2785                	addiw	a5,a5,1
   13b14:	0137893b          	addw	s2,a5,s3
   13b18:	4006f693          	andi	a3,a3,1024
   13b1c:	1e068b63          	beqz	a3,13d12 <__sfvwrite_r+0x30c>
   13b20:	85ca                	mv	a1,s2
   13b22:	8552                	mv	a0,s4
   13b24:	d70fd0ef          	jal	11094 <_malloc_r>
   13b28:	22050363          	beqz	a0,13d4e <__sfvwrite_r+0x348>
   13b2c:	6c0c                	ld	a1,24(s0)
   13b2e:	865e                	mv	a2,s7
   13b30:	e42a                	sd	a0,8(sp)
   13b32:	149000ef          	jal	1447a <memcpy>
   13b36:	01045703          	lhu	a4,16(s0)
   13b3a:	67a2                	ld	a5,8(sp)
   13b3c:	b7f77713          	andi	a4,a4,-1153
   13b40:	08076713          	ori	a4,a4,128
   13b44:	00e41823          	sh	a4,16(s0)
   13b48:	01778533          	add	a0,a5,s7
   13b4c:	41790bbb          	subw	s7,s2,s7
   13b50:	ec1c                	sd	a5,24(s0)
   13b52:	e008                	sd	a0,0(s0)
   13b54:	01742623          	sw	s7,12(s0)
   13b58:	03242023          	sw	s2,32(s0)
   13b5c:	8bce                	mv	s7,s3
   13b5e:	894e                	mv	s2,s3
   13b60:	85da                	mv	a1,s6
   13b62:	864a                	mv	a2,s2
   13b64:	61e000ef          	jal	14182 <memmove>
   13b68:	4454                	lw	a3,12(s0)
   13b6a:	601c                	ld	a5,0(s0)
   13b6c:	010ab703          	ld	a4,16(s5)
   13b70:	417686bb          	subw	a3,a3,s7
   13b74:	97ca                	add	a5,a5,s2
   13b76:	c454                	sw	a3,12(s0)
   13b78:	e01c                	sd	a5,0(s0)
   13b7a:	41370733          	sub	a4,a4,s3
   13b7e:	00eab823          	sd	a4,16(s5)
   13b82:	1c070063          	beqz	a4,13d42 <__sfvwrite_r+0x33c>
   13b86:	01041683          	lh	a3,16(s0)
   13b8a:	0004bb03          	ld	s6,0(s1)
   13b8e:	0084b983          	ld	s3,8(s1)
   13b92:	04c1                	addi	s1,s1,16
   13b94:	bf2d                	j	13ace <__sfvwrite_r+0xc8>
   13b96:	0004b983          	ld	s3,0(s1)
   13b9a:	0084b903          	ld	s2,8(s1)
   13b9e:	04c1                	addi	s1,s1,16
   13ba0:	b565                	j	13a48 <__sfvwrite_r+0x42>
   13ba2:	4501                	li	a0,0
   13ba4:	8082                	ret
   13ba6:	85a2                	mv	a1,s0
   13ba8:	8552                	mv	a0,s4
   13baa:	dcdff0ef          	jal	13976 <_fflush_r>
   13bae:	cd2d                	beqz	a0,13c28 <__sfvwrite_r+0x222>
   13bb0:	01041783          	lh	a5,16(s0)
   13bb4:	6be2                	ld	s7,24(sp)
   13bb6:	6c42                	ld	s8,16(sp)
   13bb8:	64a6                	ld	s1,72(sp)
   13bba:	6906                	ld	s2,64(sp)
   13bbc:	79e2                	ld	s3,56(sp)
   13bbe:	7b02                	ld	s6,32(sp)
   13bc0:	0407e793          	ori	a5,a5,64
   13bc4:	00f41823          	sh	a5,16(s0)
   13bc8:	60e6                	ld	ra,88(sp)
   13bca:	6446                	ld	s0,80(sp)
   13bcc:	7a42                	ld	s4,48(sp)
   13bce:	7aa2                	ld	s5,40(sp)
   13bd0:	557d                	li	a0,-1
   13bd2:	6125                	addi	sp,sp,96
   13bd4:	8082                	ret
   13bd6:	4b01                	li	s6,0
   13bd8:	4c01                	li	s8,0
   13bda:	4501                	li	a0,0
   13bdc:	4b81                	li	s7,0
   13bde:	060b0263          	beqz	s6,13c42 <__sfvwrite_r+0x23c>
   13be2:	c925                	beqz	a0,13c52 <__sfvwrite_r+0x24c>
   13be4:	8962                	mv	s2,s8
   13be6:	018b7363          	bgeu	s6,s8,13bec <__sfvwrite_r+0x1e6>
   13bea:	895a                	mv	s2,s6
   13bec:	5014                	lw	a3,32(s0)
   13bee:	00c42983          	lw	s3,12(s0)
   13bf2:	6008                	ld	a0,0(s0)
   13bf4:	6c1c                	ld	a5,24(s0)
   13bf6:	00d989bb          	addw	s3,s3,a3
   13bfa:	0129a733          	slt	a4,s3,s2
   13bfe:	00a7b7b3          	sltu	a5,a5,a0
   13c02:	8ff9                	and	a5,a5,a4
   13c04:	0e079863          	bnez	a5,13cf4 <__sfvwrite_r+0x2ee>
   13c08:	0cd94963          	blt	s2,a3,13cda <__sfvwrite_r+0x2d4>
   13c0c:	603c                	ld	a5,64(s0)
   13c0e:	780c                	ld	a1,48(s0)
   13c10:	865e                	mv	a2,s7
   13c12:	8552                	mv	a0,s4
   13c14:	9782                	jalr	a5
   13c16:	892a                	mv	s2,a0
   13c18:	f8a05ce3          	blez	a0,13bb0 <__sfvwrite_r+0x1aa>
   13c1c:	89aa                	mv	s3,a0
   13c1e:	413c0c3b          	subw	s8,s8,s3
   13c22:	4505                	li	a0,1
   13c24:	f80c01e3          	beqz	s8,13ba6 <__sfvwrite_r+0x1a0>
   13c28:	010ab783          	ld	a5,16(s5)
   13c2c:	412787b3          	sub	a5,a5,s2
   13c30:	00fab823          	sd	a5,16(s5)
   13c34:	10078763          	beqz	a5,13d42 <__sfvwrite_r+0x33c>
   13c38:	412b0b33          	sub	s6,s6,s2
   13c3c:	9bca                	add	s7,s7,s2
   13c3e:	fa0b12e3          	bnez	s6,13be2 <__sfvwrite_r+0x1dc>
   13c42:	0084bb03          	ld	s6,8(s1)
   13c46:	87a6                	mv	a5,s1
   13c48:	04c1                	addi	s1,s1,16
   13c4a:	fe0b0ce3          	beqz	s6,13c42 <__sfvwrite_r+0x23c>
   13c4e:	0007bb83          	ld	s7,0(a5)
   13c52:	865a                	mv	a2,s6
   13c54:	45a9                	li	a1,10
   13c56:	855e                	mv	a0,s7
   13c58:	1b5000ef          	jal	1460c <memchr>
   13c5c:	c165                	beqz	a0,13d3c <__sfvwrite_r+0x336>
   13c5e:	0505                	addi	a0,a0,1
   13c60:	41750c3b          	subw	s8,a0,s7
   13c64:	b741                	j	13be4 <__sfvwrite_r+0x1de>
   13c66:	6c18                	ld	a4,24(s0)
   13c68:	04f76363          	bltu	a4,a5,13cae <__sfvwrite_r+0x2a8>
   13c6c:	5018                	lw	a4,32(s0)
   13c6e:	04e9e063          	bltu	s3,a4,13cae <__sfvwrite_r+0x2a8>
   13c72:	86ce                	mv	a3,s3
   13c74:	013c7363          	bgeu	s8,s3,13c7a <__sfvwrite_r+0x274>
   13c78:	86e2                	mv	a3,s8
   13c7a:	02e6c6bb          	divw	a3,a3,a4
   13c7e:	603c                	ld	a5,64(s0)
   13c80:	780c                	ld	a1,48(s0)
   13c82:	865a                	mv	a2,s6
   13c84:	8552                	mv	a0,s4
   13c86:	02e686bb          	mulw	a3,a3,a4
   13c8a:	9782                	jalr	a5
   13c8c:	f2a052e3          	blez	a0,13bb0 <__sfvwrite_r+0x1aa>
   13c90:	892a                	mv	s2,a0
   13c92:	010ab783          	ld	a5,16(s5)
   13c96:	412989b3          	sub	s3,s3,s2
   13c9a:	412787b3          	sub	a5,a5,s2
   13c9e:	00fab823          	sd	a5,16(s5)
   13ca2:	c3c5                	beqz	a5,13d42 <__sfvwrite_r+0x33c>
   13ca4:	01041683          	lh	a3,16(s0)
   13ca8:	601c                	ld	a5,0(s0)
   13caa:	9b4a                	add	s6,s6,s2
   13cac:	b50d                	j	13ace <__sfvwrite_r+0xc8>
   13cae:	0129f363          	bgeu	s3,s2,13cb4 <__sfvwrite_r+0x2ae>
   13cb2:	894e                	mv	s2,s3
   13cb4:	853e                	mv	a0,a5
   13cb6:	864a                	mv	a2,s2
   13cb8:	85da                	mv	a1,s6
   13cba:	4c8000ef          	jal	14182 <memmove>
   13cbe:	601c                	ld	a5,0(s0)
   13cc0:	4458                	lw	a4,12(s0)
   13cc2:	97ca                	add	a5,a5,s2
   13cc4:	4127073b          	subw	a4,a4,s2
   13cc8:	e01c                	sd	a5,0(s0)
   13cca:	c458                	sw	a4,12(s0)
   13ccc:	f379                	bnez	a4,13c92 <__sfvwrite_r+0x28c>
   13cce:	85a2                	mv	a1,s0
   13cd0:	8552                	mv	a0,s4
   13cd2:	ca5ff0ef          	jal	13976 <_fflush_r>
   13cd6:	dd55                	beqz	a0,13c92 <__sfvwrite_r+0x28c>
   13cd8:	bde1                	j	13bb0 <__sfvwrite_r+0x1aa>
   13cda:	864a                	mv	a2,s2
   13cdc:	85de                	mv	a1,s7
   13cde:	4a4000ef          	jal	14182 <memmove>
   13ce2:	4458                	lw	a4,12(s0)
   13ce4:	601c                	ld	a5,0(s0)
   13ce6:	89ca                	mv	s3,s2
   13ce8:	4127073b          	subw	a4,a4,s2
   13cec:	97ca                	add	a5,a5,s2
   13cee:	c458                	sw	a4,12(s0)
   13cf0:	e01c                	sd	a5,0(s0)
   13cf2:	b735                	j	13c1e <__sfvwrite_r+0x218>
   13cf4:	85de                	mv	a1,s7
   13cf6:	864e                	mv	a2,s3
   13cf8:	48a000ef          	jal	14182 <memmove>
   13cfc:	601c                	ld	a5,0(s0)
   13cfe:	85a2                	mv	a1,s0
   13d00:	8552                	mv	a0,s4
   13d02:	97ce                	add	a5,a5,s3
   13d04:	e01c                	sd	a5,0(s0)
   13d06:	c71ff0ef          	jal	13976 <_fflush_r>
   13d0a:	ea0513e3          	bnez	a0,13bb0 <__sfvwrite_r+0x1aa>
   13d0e:	894e                	mv	s2,s3
   13d10:	b739                	j	13c1e <__sfvwrite_r+0x218>
   13d12:	864a                	mv	a2,s2
   13d14:	8552                	mv	a0,s4
   13d16:	65d020ef          	jal	16b72 <_realloc_r>
   13d1a:	87aa                	mv	a5,a0
   13d1c:	e20516e3          	bnez	a0,13b48 <__sfvwrite_r+0x142>
   13d20:	6c0c                	ld	a1,24(s0)
   13d22:	8552                	mv	a0,s4
   13d24:	93afd0ef          	jal	10e5e <_free_r>
   13d28:	01045783          	lhu	a5,16(s0)
   13d2c:	4731                	li	a4,12
   13d2e:	6be2                	ld	s7,24(sp)
   13d30:	6c42                	ld	s8,16(sp)
   13d32:	00ea2023          	sw	a4,0(s4)
   13d36:	f7f7f793          	andi	a5,a5,-129
   13d3a:	bdbd                	j	13bb8 <__sfvwrite_r+0x1b2>
   13d3c:	001b0c1b          	addiw	s8,s6,1 # ffffffff80000001 <__BSS_END__+0xffffffff7ffe3ad9>
   13d40:	b555                	j	13be4 <__sfvwrite_r+0x1de>
   13d42:	6be2                	ld	s7,24(sp)
   13d44:	6c42                	ld	s8,16(sp)
   13d46:	bb1d                	j	13a7c <__sfvwrite_r+0x76>
   13d48:	01041783          	lh	a5,16(s0)
   13d4c:	b5b5                	j	13bb8 <__sfvwrite_r+0x1b2>
   13d4e:	47b1                	li	a5,12
   13d50:	00fa2023          	sw	a5,0(s4)
   13d54:	6be2                	ld	s7,24(sp)
   13d56:	01041783          	lh	a5,16(s0)
   13d5a:	6c42                	ld	s8,16(sp)
   13d5c:	bdb1                	j	13bb8 <__sfvwrite_r+0x1b2>

0000000000013d5e <_putc_r>:
   13d5e:	86aa                	mv	a3,a0
   13d60:	c119                	beqz	a0,13d66 <_putc_r+0x8>
   13d62:	653c                	ld	a5,72(a0)
   13d64:	cf95                	beqz	a5,13da0 <_putc_r+0x42>
   13d66:	465c                	lw	a5,12(a2)
   13d68:	0ff5f813          	zext.b	a6,a1
   13d6c:	37fd                	addiw	a5,a5,-1
   13d6e:	c65c                	sw	a5,12(a2)
   13d70:	0007df63          	bgez	a5,13d8e <_putc_r+0x30>
   13d74:	5618                	lw	a4,40(a2)
   13d76:	ff680513          	addi	a0,a6,-10
   13d7a:	00a03533          	snez	a0,a0
   13d7e:	00e7a7b3          	slt	a5,a5,a4
   13d82:	0017b793          	seqz	a5,a5
   13d86:	8fe9                	and	a5,a5,a0
   13d88:	e399                	bnez	a5,13d8e <_putc_r+0x30>
   13d8a:	8536                	mv	a0,a3
   13d8c:	aa11                	j	13ea0 <__swbuf_r>
   13d8e:	621c                	ld	a5,0(a2)
   13d90:	0ff5f513          	zext.b	a0,a1
   13d94:	00178713          	addi	a4,a5,1
   13d98:	e218                	sd	a4,0(a2)
   13d9a:	01078023          	sb	a6,0(a5)
   13d9e:	8082                	ret
   13da0:	7179                	addi	sp,sp,-48
   13da2:	ec32                	sd	a2,24(sp)
   13da4:	e82e                	sd	a1,16(sp)
   13da6:	f406                	sd	ra,40(sp)
   13da8:	e42a                	sd	a0,8(sp)
   13daa:	875fc0ef          	jal	1061e <__sinit>
   13dae:	6662                	ld	a2,24(sp)
   13db0:	65c2                	ld	a1,16(sp)
   13db2:	66a2                	ld	a3,8(sp)
   13db4:	465c                	lw	a5,12(a2)
   13db6:	0ff5f813          	zext.b	a6,a1
   13dba:	37fd                	addiw	a5,a5,-1
   13dbc:	c65c                	sw	a5,12(a2)
   13dbe:	0007dd63          	bgez	a5,13dd8 <_putc_r+0x7a>
   13dc2:	5618                	lw	a4,40(a2)
   13dc4:	ff680513          	addi	a0,a6,-10
   13dc8:	00a03533          	snez	a0,a0
   13dcc:	00e7a7b3          	slt	a5,a5,a4
   13dd0:	0017b793          	seqz	a5,a5
   13dd4:	8fe9                	and	a5,a5,a0
   13dd6:	cf81                	beqz	a5,13dee <_putc_r+0x90>
   13dd8:	621c                	ld	a5,0(a2)
   13dda:	0ff5f513          	zext.b	a0,a1
   13dde:	00178713          	addi	a4,a5,1
   13de2:	e218                	sd	a4,0(a2)
   13de4:	01078023          	sb	a6,0(a5)
   13de8:	70a2                	ld	ra,40(sp)
   13dea:	6145                	addi	sp,sp,48
   13dec:	8082                	ret
   13dee:	70a2                	ld	ra,40(sp)
   13df0:	8536                	mv	a0,a3
   13df2:	6145                	addi	sp,sp,48
   13df4:	a075                	j	13ea0 <__swbuf_r>

0000000000013df6 <putc>:
   13df6:	1f81b803          	ld	a6,504(gp) # 1bf20 <_impure_ptr>
   13dfa:	86aa                	mv	a3,a0
   13dfc:	00080563          	beqz	a6,13e06 <putc+0x10>
   13e00:	04883783          	ld	a5,72(a6)
   13e04:	c3a1                	beqz	a5,13e44 <putc+0x4e>
   13e06:	45dc                	lw	a5,12(a1)
   13e08:	0ff6f613          	zext.b	a2,a3
   13e0c:	37fd                	addiw	a5,a5,-1
   13e0e:	c5dc                	sw	a5,12(a1)
   13e10:	0207d163          	bgez	a5,13e32 <putc+0x3c>
   13e14:	5598                	lw	a4,40(a1)
   13e16:	ff660513          	addi	a0,a2,-10
   13e1a:	00a03533          	snez	a0,a0
   13e1e:	00e7a7b3          	slt	a5,a5,a4
   13e22:	0017b793          	seqz	a5,a5
   13e26:	8fe9                	and	a5,a5,a0
   13e28:	e789                	bnez	a5,13e32 <putc+0x3c>
   13e2a:	862e                	mv	a2,a1
   13e2c:	8542                	mv	a0,a6
   13e2e:	85b6                	mv	a1,a3
   13e30:	a885                	j	13ea0 <__swbuf_r>
   13e32:	619c                	ld	a5,0(a1)
   13e34:	0ff6f513          	zext.b	a0,a3
   13e38:	00178713          	addi	a4,a5,1
   13e3c:	e198                	sd	a4,0(a1)
   13e3e:	00c78023          	sb	a2,0(a5)
   13e42:	8082                	ret
   13e44:	7179                	addi	sp,sp,-48
   13e46:	e82a                	sd	a0,16(sp)
   13e48:	8542                	mv	a0,a6
   13e4a:	ec2e                	sd	a1,24(sp)
   13e4c:	e442                	sd	a6,8(sp)
   13e4e:	f406                	sd	ra,40(sp)
   13e50:	fcefc0ef          	jal	1061e <__sinit>
   13e54:	65e2                	ld	a1,24(sp)
   13e56:	66c2                	ld	a3,16(sp)
   13e58:	6822                	ld	a6,8(sp)
   13e5a:	45dc                	lw	a5,12(a1)
   13e5c:	0ff6f613          	zext.b	a2,a3
   13e60:	37fd                	addiw	a5,a5,-1
   13e62:	c5dc                	sw	a5,12(a1)
   13e64:	0007dd63          	bgez	a5,13e7e <putc+0x88>
   13e68:	5598                	lw	a4,40(a1)
   13e6a:	ff660513          	addi	a0,a2,-10
   13e6e:	00a03533          	snez	a0,a0
   13e72:	00e7a7b3          	slt	a5,a5,a4
   13e76:	0017b793          	seqz	a5,a5
   13e7a:	8fe9                	and	a5,a5,a0
   13e7c:	cf81                	beqz	a5,13e94 <putc+0x9e>
   13e7e:	619c                	ld	a5,0(a1)
   13e80:	0ff6f513          	zext.b	a0,a3
   13e84:	00178713          	addi	a4,a5,1
   13e88:	e198                	sd	a4,0(a1)
   13e8a:	00c78023          	sb	a2,0(a5)
   13e8e:	70a2                	ld	ra,40(sp)
   13e90:	6145                	addi	sp,sp,48
   13e92:	8082                	ret
   13e94:	70a2                	ld	ra,40(sp)
   13e96:	862e                	mv	a2,a1
   13e98:	85b6                	mv	a1,a3
   13e9a:	8542                	mv	a0,a6
   13e9c:	6145                	addi	sp,sp,48
   13e9e:	a009                	j	13ea0 <__swbuf_r>

0000000000013ea0 <__swbuf_r>:
   13ea0:	7179                	addi	sp,sp,-48
   13ea2:	f022                	sd	s0,32(sp)
   13ea4:	ec26                	sd	s1,24(sp)
   13ea6:	f406                	sd	ra,40(sp)
   13ea8:	84aa                	mv	s1,a0
   13eaa:	842e                	mv	s0,a1
   13eac:	c119                	beqz	a0,13eb2 <__swbuf_r+0x12>
   13eae:	653c                	ld	a5,72(a0)
   13eb0:	cbe1                	beqz	a5,13f80 <__swbuf_r+0xe0>
   13eb2:	5618                	lw	a4,40(a2)
   13eb4:	01061783          	lh	a5,16(a2)
   13eb8:	c658                	sw	a4,12(a2)
   13eba:	0087f713          	andi	a4,a5,8
   13ebe:	c32d                	beqz	a4,13f20 <__swbuf_r+0x80>
   13ec0:	6e18                	ld	a4,24(a2)
   13ec2:	cf39                	beqz	a4,13f20 <__swbuf_r+0x80>
   13ec4:	03279693          	slli	a3,a5,0x32
   13ec8:	0ac62703          	lw	a4,172(a2)
   13ecc:	6589                	lui	a1,0x2
   13ece:	0606d963          	bgez	a3,13f40 <__swbuf_r+0xa0>
   13ed2:	03271793          	slli	a5,a4,0x32
   13ed6:	0a07c363          	bltz	a5,13f7c <__swbuf_r+0xdc>
   13eda:	6218                	ld	a4,0(a2)
   13edc:	6e1c                	ld	a5,24(a2)
   13ede:	5214                	lw	a3,32(a2)
   13ee0:	40f707bb          	subw	a5,a4,a5
   13ee4:	06d7dd63          	bge	a5,a3,13f5e <__swbuf_r+0xbe>
   13ee8:	2785                	addiw	a5,a5,1
   13eea:	4654                	lw	a3,12(a2)
   13eec:	00170593          	addi	a1,a4,1 # ffffffff80000001 <__BSS_END__+0xffffffff7ffe3ad9>
   13ef0:	e20c                	sd	a1,0(a2)
   13ef2:	36fd                	addiw	a3,a3,-1 # 7fffffff <__BSS_END__+0x7ffe3ad7>
   13ef4:	c654                	sw	a3,12(a2)
   13ef6:	00870023          	sb	s0,0(a4)
   13efa:	5218                	lw	a4,32(a2)
   13efc:	0ff47413          	zext.b	s0,s0
   13f00:	06f70963          	beq	a4,a5,13f72 <__swbuf_r+0xd2>
   13f04:	01065783          	lhu	a5,16(a2)
   13f08:	ff640713          	addi	a4,s0,-10
   13f0c:	00173713          	seqz	a4,a4
   13f10:	8ff9                	and	a5,a5,a4
   13f12:	e3a5                	bnez	a5,13f72 <__swbuf_r+0xd2>
   13f14:	70a2                	ld	ra,40(sp)
   13f16:	8522                	mv	a0,s0
   13f18:	7402                	ld	s0,32(sp)
   13f1a:	64e2                	ld	s1,24(sp)
   13f1c:	6145                	addi	sp,sp,48
   13f1e:	8082                	ret
   13f20:	85b2                	mv	a1,a2
   13f22:	8526                	mv	a0,s1
   13f24:	e432                	sd	a2,8(sp)
   13f26:	070000ef          	jal	13f96 <__swsetup_r>
   13f2a:	e929                	bnez	a0,13f7c <__swbuf_r+0xdc>
   13f2c:	6622                	ld	a2,8(sp)
   13f2e:	6589                	lui	a1,0x2
   13f30:	01061783          	lh	a5,16(a2)
   13f34:	0ac62703          	lw	a4,172(a2)
   13f38:	03279693          	slli	a3,a5,0x32
   13f3c:	f806cbe3          	bltz	a3,13ed2 <__swbuf_r+0x32>
   13f40:	76f9                	lui	a3,0xffffe
   13f42:	16fd                	addi	a3,a3,-1 # ffffffffffffdfff <__BSS_END__+0xfffffffffffe1ad7>
   13f44:	8f75                	and	a4,a4,a3
   13f46:	8fcd                	or	a5,a5,a1
   13f48:	00f61823          	sh	a5,16(a2)
   13f4c:	0ae62623          	sw	a4,172(a2)
   13f50:	6e1c                	ld	a5,24(a2)
   13f52:	6218                	ld	a4,0(a2)
   13f54:	5214                	lw	a3,32(a2)
   13f56:	40f707bb          	subw	a5,a4,a5
   13f5a:	f8d7c7e3          	blt	a5,a3,13ee8 <__swbuf_r+0x48>
   13f5e:	85b2                	mv	a1,a2
   13f60:	8526                	mv	a0,s1
   13f62:	e432                	sd	a2,8(sp)
   13f64:	a13ff0ef          	jal	13976 <_fflush_r>
   13f68:	e911                	bnez	a0,13f7c <__swbuf_r+0xdc>
   13f6a:	6622                	ld	a2,8(sp)
   13f6c:	4785                	li	a5,1
   13f6e:	6218                	ld	a4,0(a2)
   13f70:	bfad                	j	13eea <__swbuf_r+0x4a>
   13f72:	85b2                	mv	a1,a2
   13f74:	8526                	mv	a0,s1
   13f76:	a01ff0ef          	jal	13976 <_fflush_r>
   13f7a:	dd49                	beqz	a0,13f14 <__swbuf_r+0x74>
   13f7c:	547d                	li	s0,-1
   13f7e:	bf59                	j	13f14 <__swbuf_r+0x74>
   13f80:	e432                	sd	a2,8(sp)
   13f82:	e9cfc0ef          	jal	1061e <__sinit>
   13f86:	6622                	ld	a2,8(sp)
   13f88:	b72d                	j	13eb2 <__swbuf_r+0x12>

0000000000013f8a <__swbuf>:
   13f8a:	87aa                	mv	a5,a0
   13f8c:	1f81b503          	ld	a0,504(gp) # 1bf20 <_impure_ptr>
   13f90:	862e                	mv	a2,a1
   13f92:	85be                	mv	a1,a5
   13f94:	b731                	j	13ea0 <__swbuf_r>

0000000000013f96 <__swsetup_r>:
   13f96:	1f81b703          	ld	a4,504(gp) # 1bf20 <_impure_ptr>
   13f9a:	1101                	addi	sp,sp,-32
   13f9c:	ec06                	sd	ra,24(sp)
   13f9e:	862a                	mv	a2,a0
   13fa0:	87ae                	mv	a5,a1
   13fa2:	c319                	beqz	a4,13fa8 <__swsetup_r+0x12>
   13fa4:	6734                	ld	a3,72(a4)
   13fa6:	cedd                	beqz	a3,14064 <__swsetup_r+0xce>
   13fa8:	01079703          	lh	a4,16(a5)
   13fac:	00877693          	andi	a3,a4,8
   13fb0:	c29d                	beqz	a3,13fd6 <__swsetup_r+0x40>
   13fb2:	6f94                	ld	a3,24(a5)
   13fb4:	ce8d                	beqz	a3,13fee <__swsetup_r+0x58>
   13fb6:	01079703          	lh	a4,16(a5)
   13fba:	00177613          	andi	a2,a4,1
   13fbe:	ea39                	bnez	a2,14014 <__swsetup_r+0x7e>
   13fc0:	00277613          	andi	a2,a4,2
   13fc4:	4581                	li	a1,0
   13fc6:	e211                	bnez	a2,13fca <__swsetup_r+0x34>
   13fc8:	538c                	lw	a1,32(a5)
   13fca:	c7cc                	sw	a1,12(a5)
   13fcc:	cab9                	beqz	a3,14022 <__swsetup_r+0x8c>
   13fce:	4501                	li	a0,0
   13fd0:	60e2                	ld	ra,24(sp)
   13fd2:	6105                	addi	sp,sp,32
   13fd4:	8082                	ret
   13fd6:	01077693          	andi	a3,a4,16
   13fda:	cec9                	beqz	a3,14074 <__swsetup_r+0xde>
   13fdc:	00477693          	andi	a3,a4,4
   13fe0:	eab1                	bnez	a3,14034 <__swsetup_r+0x9e>
   13fe2:	6f94                	ld	a3,24(a5)
   13fe4:	00876713          	ori	a4,a4,8
   13fe8:	00e79823          	sh	a4,16(a5)
   13fec:	f6e9                	bnez	a3,13fb6 <__swsetup_r+0x20>
   13fee:	6b98                	ld	a4,16(a5)
   13ff0:	20000593          	li	a1,512
   13ff4:	28077713          	andi	a4,a4,640
   13ff8:	fab70fe3          	beq	a4,a1,13fb6 <__swsetup_r+0x20>
   13ffc:	8532                	mv	a0,a2
   13ffe:	85be                	mv	a1,a5
   14000:	e03e                	sd	a5,0(sp)
   14002:	7d9020ef          	jal	16fda <__smakebuf_r>
   14006:	6782                	ld	a5,0(sp)
   14008:	01079703          	lh	a4,16(a5)
   1400c:	6f94                	ld	a3,24(a5)
   1400e:	00177613          	andi	a2,a4,1
   14012:	d65d                	beqz	a2,13fc0 <__swsetup_r+0x2a>
   14014:	5390                	lw	a2,32(a5)
   14016:	0007a623          	sw	zero,12(a5)
   1401a:	40c0063b          	negw	a2,a2
   1401e:	d790                	sw	a2,40(a5)
   14020:	f6dd                	bnez	a3,13fce <__swsetup_r+0x38>
   14022:	08077693          	andi	a3,a4,128
   14026:	d6c5                	beqz	a3,13fce <__swsetup_r+0x38>
   14028:	04076713          	ori	a4,a4,64
   1402c:	00e79823          	sh	a4,16(a5)
   14030:	557d                	li	a0,-1
   14032:	bf79                	j	13fd0 <__swsetup_r+0x3a>
   14034:	6fac                	ld	a1,88(a5)
   14036:	c185                	beqz	a1,14056 <__swsetup_r+0xc0>
   14038:	07478693          	addi	a3,a5,116
   1403c:	00d58b63          	beq	a1,a3,14052 <__swsetup_r+0xbc>
   14040:	8532                	mv	a0,a2
   14042:	e43e                	sd	a5,8(sp)
   14044:	e032                	sd	a2,0(sp)
   14046:	e19fc0ef          	jal	10e5e <_free_r>
   1404a:	67a2                	ld	a5,8(sp)
   1404c:	6602                	ld	a2,0(sp)
   1404e:	01079703          	lh	a4,16(a5)
   14052:	0407bc23          	sd	zero,88(a5)
   14056:	6f94                	ld	a3,24(a5)
   14058:	fdb77713          	andi	a4,a4,-37
   1405c:	0007a423          	sw	zero,8(a5)
   14060:	e394                	sd	a3,0(a5)
   14062:	b749                	j	13fe4 <__swsetup_r+0x4e>
   14064:	e02a                	sd	a0,0(sp)
   14066:	853a                	mv	a0,a4
   14068:	e42e                	sd	a1,8(sp)
   1406a:	db4fc0ef          	jal	1061e <__sinit>
   1406e:	67a2                	ld	a5,8(sp)
   14070:	6602                	ld	a2,0(sp)
   14072:	bf1d                	j	13fa8 <__swsetup_r+0x12>
   14074:	46a5                	li	a3,9
   14076:	04076713          	ori	a4,a4,64
   1407a:	c214                	sw	a3,0(a2)
   1407c:	00e79823          	sh	a4,16(a5)
   14080:	557d                	li	a0,-1
   14082:	b7b9                	j	13fd0 <__swsetup_r+0x3a>

0000000000014084 <strncpy>:
   14084:	431d                	li	t1,7
   14086:	872a                	mv	a4,a0
   14088:	06c37063          	bgeu	t1,a2,140e8 <strncpy+0x64>
   1408c:	7f7f8737          	lui	a4,0x7f7f8
   14090:	f7f70713          	addi	a4,a4,-129 # 7f7f7f7f <__BSS_END__+0x7f7dba57>
   14094:	feff07b7          	lui	a5,0xfeff0
   14098:	02071893          	slli	a7,a4,0x20
   1409c:	eff78793          	addi	a5,a5,-257 # fffffffffefefeff <__BSS_END__+0xfffffffffefd39d7>
   140a0:	98ba                	add	a7,a7,a4
   140a2:	02079e13          	slli	t3,a5,0x20
   140a6:	fff8c893          	not	a7,a7
   140aa:	9e3e                	add	t3,t3,a5
   140ac:	872a                	mv	a4,a0
   140ae:	6194                	ld	a3,0(a1)
   140b0:	01c687b3          	add	a5,a3,t3
   140b4:	fff6c813          	not	a6,a3
   140b8:	0107f7b3          	and	a5,a5,a6
   140bc:	0117f7b3          	and	a5,a5,a7
   140c0:	e785                	bnez	a5,140e8 <strncpy+0x64>
   140c2:	1661                	addi	a2,a2,-8
   140c4:	e314                	sd	a3,0(a4)
   140c6:	0721                	addi	a4,a4,8
   140c8:	05a1                	addi	a1,a1,8 # 2008 <exit-0xe118>
   140ca:	fec362e3          	bltu	t1,a2,140ae <strncpy+0x2a>
   140ce:	0585                	addi	a1,a1,1
   140d0:	00170793          	addi	a5,a4,1
   140d4:	ce11                	beqz	a2,140f0 <strncpy+0x6c>
   140d6:	fff5c683          	lbu	a3,-1(a1)
   140da:	fff60813          	addi	a6,a2,-1
   140de:	fed78fa3          	sb	a3,-1(a5)
   140e2:	ca81                	beqz	a3,140f2 <strncpy+0x6e>
   140e4:	873e                	mv	a4,a5
   140e6:	8642                	mv	a2,a6
   140e8:	0585                	addi	a1,a1,1
   140ea:	00170793          	addi	a5,a4,1
   140ee:	f665                	bnez	a2,140d6 <strncpy+0x52>
   140f0:	8082                	ret
   140f2:	9732                	add	a4,a4,a2
   140f4:	00080863          	beqz	a6,14104 <strncpy+0x80>
   140f8:	0785                	addi	a5,a5,1
   140fa:	fe078fa3          	sb	zero,-1(a5)
   140fe:	fee79de3          	bne	a5,a4,140f8 <strncpy+0x74>
   14102:	8082                	ret
   14104:	8082                	ret

0000000000014106 <__localeconv_l>:
   14106:	10050513          	addi	a0,a0,256
   1410a:	8082                	ret

000000000001410c <_localeconv_r>:
   1410c:	0d818513          	addi	a0,gp,216 # 1be00 <__global_pointer$+0xd8>
   14110:	8082                	ret

0000000000014112 <localeconv>:
   14112:	0d818513          	addi	a0,gp,216 # 1be00 <__global_pointer$+0xd8>
   14116:	8082                	ret

0000000000014118 <_sbrk_r>:
   14118:	1101                	addi	sp,sp,-32
   1411a:	e822                	sd	s0,16(sp)
   1411c:	e426                	sd	s1,8(sp)
   1411e:	84aa                	mv	s1,a0
   14120:	852e                	mv	a0,a1
   14122:	ec06                	sd	ra,24(sp)
   14124:	2001ac23          	sw	zero,536(gp) # 1bf40 <errno>
   14128:	64c040ef          	jal	18774 <_sbrk>
   1412c:	57fd                	li	a5,-1
   1412e:	00f50763          	beq	a0,a5,1413c <_sbrk_r+0x24>
   14132:	60e2                	ld	ra,24(sp)
   14134:	6442                	ld	s0,16(sp)
   14136:	64a2                	ld	s1,8(sp)
   14138:	6105                	addi	sp,sp,32
   1413a:	8082                	ret
   1413c:	2181a783          	lw	a5,536(gp) # 1bf40 <errno>
   14140:	dbed                	beqz	a5,14132 <_sbrk_r+0x1a>
   14142:	60e2                	ld	ra,24(sp)
   14144:	6442                	ld	s0,16(sp)
   14146:	c09c                	sw	a5,0(s1)
   14148:	64a2                	ld	s1,8(sp)
   1414a:	6105                	addi	sp,sp,32
   1414c:	8082                	ret

000000000001414e <__libc_fini_array>:
   1414e:	1101                	addi	sp,sp,-32
   14150:	e822                	sd	s0,16(sp)
   14152:	67ed                	lui	a5,0x1b
   14154:	646d                	lui	s0,0x1b
   14156:	38078793          	addi	a5,a5,896 # 1b380 <__sglue>
   1415a:	37840413          	addi	s0,s0,888 # 1b378 <__do_global_dtors_aux_fini_array_entry>
   1415e:	8f81                	sub	a5,a5,s0
   14160:	e426                	sd	s1,8(sp)
   14162:	ec06                	sd	ra,24(sp)
   14164:	4037d493          	srai	s1,a5,0x3
   14168:	c881                	beqz	s1,14178 <__libc_fini_array+0x2a>
   1416a:	1461                	addi	s0,s0,-8
   1416c:	943e                	add	s0,s0,a5
   1416e:	601c                	ld	a5,0(s0)
   14170:	14fd                	addi	s1,s1,-1
   14172:	1461                	addi	s0,s0,-8
   14174:	9782                	jalr	a5
   14176:	fce5                	bnez	s1,1416e <__libc_fini_array+0x20>
   14178:	60e2                	ld	ra,24(sp)
   1417a:	6442                	ld	s0,16(sp)
   1417c:	64a2                	ld	s1,8(sp)
   1417e:	6105                	addi	sp,sp,32
   14180:	8082                	ret

0000000000014182 <memmove>:
   14182:	02b56763          	bltu	a0,a1,141b0 <memmove+0x2e>
   14186:	00c58733          	add	a4,a1,a2
   1418a:	0ee56663          	bltu	a0,a4,14276 <memmove+0xf4>
   1418e:	47a1                	li	a5,8
   14190:	0ec7e263          	bltu	a5,a2,14274 <memmove+0xf2>
   14194:	00c586b3          	add	a3,a1,a2
   14198:	87aa                	mv	a5,a0
   1419a:	1c060463          	beqz	a2,14362 <memmove+0x1e0>
   1419e:	0005c703          	lbu	a4,0(a1)
   141a2:	0585                	addi	a1,a1,1
   141a4:	0785                	addi	a5,a5,1
   141a6:	fee78fa3          	sb	a4,-1(a5)
   141aa:	fed59ae3          	bne	a1,a3,1419e <memmove+0x1c>
   141ae:	8082                	ret
   141b0:	00c507b3          	add	a5,a0,a2
   141b4:	fcf5fde3          	bgeu	a1,a5,1418e <memmove+0xc>
   141b8:	471d                	li	a4,7
   141ba:	18c77563          	bgeu	a4,a2,14344 <memmove+0x1c2>
   141be:	00a5e733          	or	a4,a1,a0
   141c2:	8b1d                	andi	a4,a4,7
   141c4:	18071263          	bnez	a4,14348 <memmove+0x1c6>
   141c8:	04700293          	li	t0,71
   141cc:	87aa                	mv	a5,a0
   141ce:	04c2fd63          	bgeu	t0,a2,14228 <memmove+0xa6>
   141d2:	0005bf83          	ld	t6,0(a1)
   141d6:	0085bf03          	ld	t5,8(a1)
   141da:	0105be83          	ld	t4,16(a1)
   141de:	0185be03          	ld	t3,24(a1)
   141e2:	0205b303          	ld	t1,32(a1)
   141e6:	0285b883          	ld	a7,40(a1)
   141ea:	0305b803          	ld	a6,48(a1)
   141ee:	7d94                	ld	a3,56(a1)
   141f0:	61b8                	ld	a4,64(a1)
   141f2:	fb860613          	addi	a2,a2,-72
   141f6:	01f7b023          	sd	t6,0(a5)
   141fa:	01e7b423          	sd	t5,8(a5)
   141fe:	01d7b823          	sd	t4,16(a5)
   14202:	01c7bc23          	sd	t3,24(a5)
   14206:	0267b023          	sd	t1,32(a5)
   1420a:	0317b423          	sd	a7,40(a5)
   1420e:	0307b823          	sd	a6,48(a5)
   14212:	ff94                	sd	a3,56(a5)
   14214:	e3b8                	sd	a4,64(a5)
   14216:	04858593          	addi	a1,a1,72
   1421a:	04878793          	addi	a5,a5,72
   1421e:	fac2eae3          	bltu	t0,a2,141d2 <memmove+0x50>
   14222:	471d                	li	a4,7
   14224:	02c77a63          	bgeu	a4,a2,14258 <memmove+0xd6>
   14228:	00365713          	srli	a4,a2,0x3
   1422c:	00371893          	slli	a7,a4,0x3
   14230:	fff70313          	addi	t1,a4,-1
   14234:	98be                	add	a7,a7,a5
   14236:	86ae                	mv	a3,a1
   14238:	873e                	mv	a4,a5
   1423a:	0006b803          	ld	a6,0(a3)
   1423e:	0721                	addi	a4,a4,8
   14240:	06a1                	addi	a3,a3,8
   14242:	ff073c23          	sd	a6,-8(a4)
   14246:	ff171ae3          	bne	a4,a7,1423a <memmove+0xb8>
   1424a:	00331713          	slli	a4,t1,0x3
   1424e:	07a1                	addi	a5,a5,8
   14250:	05a1                	addi	a1,a1,8
   14252:	97ba                	add	a5,a5,a4
   14254:	95ba                	add	a1,a1,a4
   14256:	8a1d                	andi	a2,a2,7
   14258:	da39                	beqz	a2,141ae <memmove+0x2c>
   1425a:	fff60693          	addi	a3,a2,-1
   1425e:	0685                	addi	a3,a3,1
   14260:	96ae                	add	a3,a3,a1
   14262:	0005c703          	lbu	a4,0(a1)
   14266:	0585                	addi	a1,a1,1
   14268:	0785                	addi	a5,a5,1
   1426a:	fee78fa3          	sb	a4,-1(a5)
   1426e:	fed59ae3          	bne	a1,a3,14262 <memmove+0xe0>
   14272:	8082                	ret
   14274:	a419                	j	1447a <memcpy>
   14276:	469d                	li	a3,7
   14278:	00c507b3          	add	a5,a0,a2
   1427c:	0ac6f463          	bgeu	a3,a2,14324 <memmove+0x1a2>
   14280:	00e7e6b3          	or	a3,a5,a4
   14284:	8a9d                	andi	a3,a3,7
   14286:	883a                	mv	a6,a4
   14288:	e6f9                	bnez	a3,14356 <memmove+0x1d4>
   1428a:	04700293          	li	t0,71
   1428e:	06c2f163          	bgeu	t0,a2,142f0 <memmove+0x16e>
   14292:	fb873f83          	ld	t6,-72(a4)
   14296:	fc073f03          	ld	t5,-64(a4)
   1429a:	fc873e83          	ld	t4,-56(a4)
   1429e:	fd073e03          	ld	t3,-48(a4)
   142a2:	fd873303          	ld	t1,-40(a4)
   142a6:	fe073883          	ld	a7,-32(a4)
   142aa:	fe873803          	ld	a6,-24(a4)
   142ae:	ff073583          	ld	a1,-16(a4)
   142b2:	ff873683          	ld	a3,-8(a4)
   142b6:	fb860613          	addi	a2,a2,-72
   142ba:	fbf7bc23          	sd	t6,-72(a5)
   142be:	fde7b023          	sd	t5,-64(a5)
   142c2:	fdd7b423          	sd	t4,-56(a5)
   142c6:	fdc7b823          	sd	t3,-48(a5)
   142ca:	fc67bc23          	sd	t1,-40(a5)
   142ce:	ff17b023          	sd	a7,-32(a5)
   142d2:	ff07b423          	sd	a6,-24(a5)
   142d6:	feb7b823          	sd	a1,-16(a5)
   142da:	fed7bc23          	sd	a3,-8(a5)
   142de:	fb870713          	addi	a4,a4,-72
   142e2:	fb878793          	addi	a5,a5,-72
   142e6:	fac2e6e3          	bltu	t0,a2,14292 <memmove+0x110>
   142ea:	469d                	li	a3,7
   142ec:	02c6fc63          	bgeu	a3,a2,14324 <memmove+0x1a2>
   142f0:	00365693          	srli	a3,a2,0x3
   142f4:	00369893          	slli	a7,a3,0x3
   142f8:	fff68313          	addi	t1,a3,-1
   142fc:	411788b3          	sub	a7,a5,a7
   14300:	85ba                	mv	a1,a4
   14302:	86be                	mv	a3,a5
   14304:	ff85b803          	ld	a6,-8(a1)
   14308:	16e1                	addi	a3,a3,-8
   1430a:	15e1                	addi	a1,a1,-8
   1430c:	0106b023          	sd	a6,0(a3)
   14310:	ff169ae3          	bne	a3,a7,14304 <memmove+0x182>
   14314:	406006b3          	neg	a3,t1
   14318:	068e                	slli	a3,a3,0x3
   1431a:	1761                	addi	a4,a4,-8
   1431c:	17e1                	addi	a5,a5,-8
   1431e:	9736                	add	a4,a4,a3
   14320:	97b6                	add	a5,a5,a3
   14322:	8a1d                	andi	a2,a2,7
   14324:	fff60693          	addi	a3,a2,-1
   14328:	14060863          	beqz	a2,14478 <memmove+0x2f6>
   1432c:	fff6c613          	not	a2,a3
   14330:	963e                	add	a2,a2,a5
   14332:	fff74683          	lbu	a3,-1(a4)
   14336:	17fd                	addi	a5,a5,-1
   14338:	177d                	addi	a4,a4,-1
   1433a:	00d78023          	sb	a3,0(a5)
   1433e:	fec79ae3          	bne	a5,a2,14332 <memmove+0x1b0>
   14342:	8082                	ret
   14344:	87aa                	mv	a5,a0
   14346:	bf09                	j	14258 <memmove+0xd6>
   14348:	4741                	li	a4,16
   1434a:	00c76d63          	bltu	a4,a2,14364 <memmove+0x1e2>
   1434e:	fff60693          	addi	a3,a2,-1
   14352:	87aa                	mv	a5,a0
   14354:	b729                	j	1425e <memmove+0xdc>
   14356:	46c1                	li	a3,16
   14358:	08c6eb63          	bltu	a3,a2,143ee <memmove+0x26c>
   1435c:	fff60693          	addi	a3,a2,-1
   14360:	b7f1                	j	1432c <memmove+0x1aa>
   14362:	8082                	ret
   14364:	0075f713          	andi	a4,a1,7
   14368:	86aa                	mv	a3,a0
   1436a:	cf01                	beqz	a4,14382 <memmove+0x200>
   1436c:	0005c603          	lbu	a2,0(a1)
   14370:	0585                	addi	a1,a1,1
   14372:	0075f713          	andi	a4,a1,7
   14376:	00c68023          	sb	a2,0(a3)
   1437a:	0685                	addi	a3,a3,1
   1437c:	fb65                	bnez	a4,1436c <memmove+0x1ea>
   1437e:	40d78633          	sub	a2,a5,a3
   14382:	ff860713          	addi	a4,a2,-8
   14386:	00375293          	srli	t0,a4,0x3
   1438a:	00128f93          	addi	t6,t0,1
   1438e:	0f8e                	slli	t6,t6,0x3
   14390:	9fb6                	add	t6,t6,a3
   14392:	882e                	mv	a6,a1
   14394:	87b6                	mv	a5,a3
   14396:	00083703          	ld	a4,0(a6)
   1439a:	07a1                	addi	a5,a5,8
   1439c:	0821                	addi	a6,a6,8
   1439e:	00875893          	srli	a7,a4,0x8
   143a2:	01075f13          	srli	t5,a4,0x10
   143a6:	01875e93          	srli	t4,a4,0x18
   143aa:	02075e13          	srli	t3,a4,0x20
   143ae:	02875313          	srli	t1,a4,0x28
   143b2:	fee78c23          	sb	a4,-8(a5)
   143b6:	ff178ca3          	sb	a7,-7(a5)
   143ba:	03075893          	srli	a7,a4,0x30
   143be:	9361                	srli	a4,a4,0x38
   143c0:	ffe78d23          	sb	t5,-6(a5)
   143c4:	ffd78da3          	sb	t4,-5(a5)
   143c8:	ffc78e23          	sb	t3,-4(a5)
   143cc:	fe678ea3          	sb	t1,-3(a5)
   143d0:	ff178f23          	sb	a7,-2(a5)
   143d4:	fee78fa3          	sb	a4,-1(a5)
   143d8:	fbf79fe3          	bne	a5,t6,14396 <memmove+0x214>
   143dc:	00329713          	slli	a4,t0,0x3
   143e0:	05a1                	addi	a1,a1,8
   143e2:	00868793          	addi	a5,a3,8
   143e6:	95ba                	add	a1,a1,a4
   143e8:	97ba                	add	a5,a5,a4
   143ea:	8a1d                	andi	a2,a2,7
   143ec:	b5b5                	j	14258 <memmove+0xd6>
   143ee:	00777693          	andi	a3,a4,7
   143f2:	ce89                	beqz	a3,1440c <memmove+0x28a>
   143f4:	fff74583          	lbu	a1,-1(a4)
   143f8:	177d                	addi	a4,a4,-1
   143fa:	00777693          	andi	a3,a4,7
   143fe:	feb78fa3          	sb	a1,-1(a5)
   14402:	17fd                	addi	a5,a5,-1
   14404:	fae5                	bnez	a3,143f4 <memmove+0x272>
   14406:	963a                	add	a2,a2,a4
   14408:	41060633          	sub	a2,a2,a6
   1440c:	ff860293          	addi	t0,a2,-8
   14410:	0032d293          	srli	t0,t0,0x3
   14414:	fff2cf93          	not	t6,t0
   14418:	0f8e                	slli	t6,t6,0x3
   1441a:	9fbe                	add	t6,t6,a5
   1441c:	883a                	mv	a6,a4
   1441e:	86be                	mv	a3,a5
   14420:	ff883583          	ld	a1,-8(a6)
   14424:	16e1                	addi	a3,a3,-8
   14426:	1861                	addi	a6,a6,-8
   14428:	0085d893          	srli	a7,a1,0x8
   1442c:	0105df13          	srli	t5,a1,0x10
   14430:	0185de93          	srli	t4,a1,0x18
   14434:	0205de13          	srli	t3,a1,0x20
   14438:	0285d313          	srli	t1,a1,0x28
   1443c:	011680a3          	sb	a7,1(a3)
   14440:	00b68023          	sb	a1,0(a3)
   14444:	0305d893          	srli	a7,a1,0x30
   14448:	91e1                	srli	a1,a1,0x38
   1444a:	01e68123          	sb	t5,2(a3)
   1444e:	01d681a3          	sb	t4,3(a3)
   14452:	01c68223          	sb	t3,4(a3)
   14456:	006682a3          	sb	t1,5(a3)
   1445a:	01168323          	sb	a7,6(a3)
   1445e:	00b683a3          	sb	a1,7(a3)
   14462:	fbf69fe3          	bne	a3,t6,14420 <memmove+0x29e>
   14466:	405006b3          	neg	a3,t0
   1446a:	068e                	slli	a3,a3,0x3
   1446c:	17e1                	addi	a5,a5,-8
   1446e:	1761                	addi	a4,a4,-8
   14470:	97b6                	add	a5,a5,a3
   14472:	9736                	add	a4,a4,a3
   14474:	8a1d                	andi	a2,a2,7
   14476:	b57d                	j	14324 <memmove+0x1a2>
   14478:	8082                	ret

000000000001447a <memcpy>:
   1447a:	479d                	li	a5,7
   1447c:	00c50733          	add	a4,a0,a2
   14480:	08c7f363          	bgeu	a5,a2,14506 <memcpy+0x8c>
   14484:	00a5c7b3          	xor	a5,a1,a0
   14488:	8b9d                	andi	a5,a5,7
   1448a:	e7d5                	bnez	a5,14536 <memcpy+0xbc>
   1448c:	00757693          	andi	a3,a0,7
   14490:	87aa                	mv	a5,a0
   14492:	14069a63          	bnez	a3,145e6 <memcpy+0x16c>
   14496:	ff877613          	andi	a2,a4,-8
   1449a:	40f60833          	sub	a6,a2,a5
   1449e:	04000693          	li	a3,64
   144a2:	0106c563          	blt	a3,a6,144ac <memcpy+0x32>
   144a6:	06e7ed63          	bltu	a5,a4,14520 <memcpy+0xa6>
   144aa:	8082                	ret
   144ac:	0005b803          	ld	a6,0(a1)
   144b0:	0085b283          	ld	t0,8(a1)
   144b4:	0105bf83          	ld	t6,16(a1)
   144b8:	0185bf03          	ld	t5,24(a1)
   144bc:	0205be83          	ld	t4,32(a1)
   144c0:	0285be03          	ld	t3,40(a1)
   144c4:	0305b303          	ld	t1,48(a1)
   144c8:	0385b883          	ld	a7,56(a1)
   144cc:	04858593          	addi	a1,a1,72
   144d0:	0107b023          	sd	a6,0(a5)
   144d4:	ff85b803          	ld	a6,-8(a1)
   144d8:	0057b423          	sd	t0,8(a5)
   144dc:	01f7b823          	sd	t6,16(a5)
   144e0:	01e7bc23          	sd	t5,24(a5)
   144e4:	03d7b023          	sd	t4,32(a5)
   144e8:	03c7b423          	sd	t3,40(a5)
   144ec:	0267b823          	sd	t1,48(a5)
   144f0:	0317bc23          	sd	a7,56(a5)
   144f4:	04878793          	addi	a5,a5,72
   144f8:	ff07bc23          	sd	a6,-8(a5)
   144fc:	40f60833          	sub	a6,a2,a5
   14500:	fb06c6e3          	blt	a3,a6,144ac <memcpy+0x32>
   14504:	b74d                	j	144a6 <memcpy+0x2c>
   14506:	fae572e3          	bgeu	a0,a4,144aa <memcpy+0x30>
   1450a:	962e                	add	a2,a2,a1
   1450c:	87aa                	mv	a5,a0
   1450e:	0005c703          	lbu	a4,0(a1)
   14512:	0585                	addi	a1,a1,1
   14514:	0785                	addi	a5,a5,1
   14516:	fee78fa3          	sb	a4,-1(a5)
   1451a:	fec59ae3          	bne	a1,a2,1450e <memcpy+0x94>
   1451e:	8082                	ret
   14520:	8f1d                	sub	a4,a4,a5
   14522:	972e                	add	a4,a4,a1
   14524:	0005c683          	lbu	a3,0(a1)
   14528:	0585                	addi	a1,a1,1
   1452a:	0785                	addi	a5,a5,1
   1452c:	fed78fa3          	sb	a3,-1(a5)
   14530:	fee59ae3          	bne	a1,a4,14524 <memcpy+0xaa>
   14534:	8082                	ret
   14536:	40a00e33          	neg	t3,a0
   1453a:	007e7e13          	andi	t3,t3,7
   1453e:	01c50eb3          	add	t4,a0,t3
   14542:	87aa                	mv	a5,a0
   14544:	9e2e                	add	t3,t3,a1
   14546:	01d57a63          	bgeu	a0,t4,1455a <memcpy+0xe0>
   1454a:	0005c683          	lbu	a3,0(a1)
   1454e:	0585                	addi	a1,a1,1
   14550:	0785                	addi	a5,a5,1
   14552:	fed78fa3          	sb	a3,-1(a5)
   14556:	ffc59ae3          	bne	a1,t3,1454a <memcpy+0xd0>
   1455a:	ff877f13          	andi	t5,a4,-8
   1455e:	86f2                	mv	a3,t3
   14560:	07eef563          	bgeu	t4,t5,145ca <memcpy+0x150>
   14564:	87f2                	mv	a5,t3
   14566:	8376                	mv	t1,t4
   14568:	0017c603          	lbu	a2,1(a5)
   1456c:	0007c583          	lbu	a1,0(a5)
   14570:	0027c683          	lbu	a3,2(a5)
   14574:	0037c883          	lbu	a7,3(a5)
   14578:	0047c803          	lbu	a6,4(a5)
   1457c:	0622                	slli	a2,a2,0x8
   1457e:	8e4d                	or	a2,a2,a1
   14580:	06c2                	slli	a3,a3,0x10
   14582:	0057c583          	lbu	a1,5(a5)
   14586:	8ed1                	or	a3,a3,a2
   14588:	08e2                	slli	a7,a7,0x18
   1458a:	0067c603          	lbu	a2,6(a5)
   1458e:	00d8e8b3          	or	a7,a7,a3
   14592:	1802                	slli	a6,a6,0x20
   14594:	0077c683          	lbu	a3,7(a5)
   14598:	01186833          	or	a6,a6,a7
   1459c:	15a2                	slli	a1,a1,0x28
   1459e:	0105e5b3          	or	a1,a1,a6
   145a2:	1642                	slli	a2,a2,0x30
   145a4:	8e4d                	or	a2,a2,a1
   145a6:	16e2                	slli	a3,a3,0x38
   145a8:	0321                	addi	t1,t1,8
   145aa:	8ed1                	or	a3,a3,a2
   145ac:	fed33c23          	sd	a3,-8(t1)
   145b0:	07a1                	addi	a5,a5,8
   145b2:	fbe36be3          	bltu	t1,t5,14568 <memcpy+0xee>
   145b6:	ffff0793          	addi	a5,t5,-1
   145ba:	41d787b3          	sub	a5,a5,t4
   145be:	9be1                	andi	a5,a5,-8
   145c0:	0e21                	addi	t3,t3,8
   145c2:	0ea1                	addi	t4,t4,8
   145c4:	00fe06b3          	add	a3,t3,a5
   145c8:	9ebe                	add	t4,t4,a5
   145ca:	eeeef0e3          	bgeu	t4,a4,144aa <memcpy+0x30>
   145ce:	41d70733          	sub	a4,a4,t4
   145d2:	9736                	add	a4,a4,a3
   145d4:	0006c783          	lbu	a5,0(a3)
   145d8:	0685                	addi	a3,a3,1
   145da:	0e85                	addi	t4,t4,1
   145dc:	fefe8fa3          	sb	a5,-1(t4)
   145e0:	fee69ae3          	bne	a3,a4,145d4 <memcpy+0x15a>
   145e4:	8082                	ret
   145e6:	4821                	li	a6,8
   145e8:	40d80833          	sub	a6,a6,a3
   145ec:	010507b3          	add	a5,a0,a6
   145f0:	86aa                	mv	a3,a0
   145f2:	982e                	add	a6,a6,a1
   145f4:	00f57a63          	bgeu	a0,a5,14608 <memcpy+0x18e>
   145f8:	0005c603          	lbu	a2,0(a1)
   145fc:	0585                	addi	a1,a1,1
   145fe:	0685                	addi	a3,a3,1
   14600:	fec68fa3          	sb	a2,-1(a3)
   14604:	ff059ae3          	bne	a1,a6,145f8 <memcpy+0x17e>
   14608:	85c2                	mv	a1,a6
   1460a:	b571                	j	14496 <memcpy+0x1c>

000000000001460c <memchr>:
   1460c:	00757693          	andi	a3,a0,7
   14610:	872a                	mv	a4,a0
   14612:	0ff5f813          	zext.b	a6,a1
   14616:	cabd                	beqz	a3,1468c <memchr+0x80>
   14618:	47a1                	li	a5,8
   1461a:	8f95                	sub	a5,a5,a3
   1461c:	10f66e63          	bltu	a2,a5,14738 <memchr+0x12c>
   14620:	469d                	li	a3,7
   14622:	06f6e463          	bltu	a3,a5,1468a <memchr+0x7e>
   14626:	6569                	lui	a0,0x1a
   14628:	e5850513          	addi	a0,a0,-424 # 19e58 <blanks.1+0x10>
   1462c:	00279693          	slli	a3,a5,0x2
   14630:	96aa                	add	a3,a3,a0
   14632:	4294                	lw	a3,0(a3)
   14634:	8682                	jr	a3
   14636:	00074683          	lbu	a3,0(a4)
   1463a:	853a                	mv	a0,a4
   1463c:	0f068d63          	beq	a3,a6,14736 <memchr+0x12a>
   14640:	0705                	addi	a4,a4,1
   14642:	00074683          	lbu	a3,0(a4)
   14646:	853a                	mv	a0,a4
   14648:	0f068763          	beq	a3,a6,14736 <memchr+0x12a>
   1464c:	0705                	addi	a4,a4,1
   1464e:	00074683          	lbu	a3,0(a4)
   14652:	853a                	mv	a0,a4
   14654:	0f068163          	beq	a3,a6,14736 <memchr+0x12a>
   14658:	0705                	addi	a4,a4,1
   1465a:	00074683          	lbu	a3,0(a4)
   1465e:	853a                	mv	a0,a4
   14660:	0d068b63          	beq	a3,a6,14736 <memchr+0x12a>
   14664:	0705                	addi	a4,a4,1
   14666:	00074683          	lbu	a3,0(a4)
   1466a:	853a                	mv	a0,a4
   1466c:	0d068563          	beq	a3,a6,14736 <memchr+0x12a>
   14670:	0705                	addi	a4,a4,1
   14672:	00074683          	lbu	a3,0(a4)
   14676:	853a                	mv	a0,a4
   14678:	0b068f63          	beq	a3,a6,14736 <memchr+0x12a>
   1467c:	0705                	addi	a4,a4,1
   1467e:	00074683          	lbu	a3,0(a4)
   14682:	853a                	mv	a0,a4
   14684:	0b068963          	beq	a3,a6,14736 <memchr+0x12a>
   14688:	0705                	addi	a4,a4,1
   1468a:	8e1d                	sub	a2,a2,a5
   1468c:	ff867513          	andi	a0,a2,-8
   14690:	953a                	add	a0,a0,a4
   14692:	08a77663          	bgeu	a4,a0,1471e <memchr+0x112>
   14696:	0ff5f593          	zext.b	a1,a1
   1469a:	0085979b          	slliw	a5,a1,0x8
   1469e:	9fad                	addw	a5,a5,a1
   146a0:	01079893          	slli	a7,a5,0x10
   146a4:	98be                	add	a7,a7,a5
   146a6:	7f7f87b7          	lui	a5,0x7f7f8
   146aa:	f7f78793          	addi	a5,a5,-129 # 7f7f7f7f <__BSS_END__+0x7f7dba57>
   146ae:	02089693          	slli	a3,a7,0x20
   146b2:	02079593          	slli	a1,a5,0x20
   146b6:	98b6                	add	a7,a7,a3
   146b8:	95be                	add	a1,a1,a5
   146ba:	537d                	li	t1,-1
   146bc:	a021                	j	146c4 <memchr+0xb8>
   146be:	0721                	addi	a4,a4,8
   146c0:	04a77e63          	bgeu	a4,a0,1471c <memchr+0x110>
   146c4:	6314                	ld	a3,0(a4)
   146c6:	00d8c6b3          	xor	a3,a7,a3
   146ca:	00b6f7b3          	and	a5,a3,a1
   146ce:	97ae                	add	a5,a5,a1
   146d0:	8fd5                	or	a5,a5,a3
   146d2:	8fcd                	or	a5,a5,a1
   146d4:	fe6785e3          	beq	a5,t1,146be <memchr+0xb2>
   146d8:	00074783          	lbu	a5,0(a4)
   146dc:	853a                	mv	a0,a4
   146de:	05078c63          	beq	a5,a6,14736 <memchr+0x12a>
   146e2:	00174783          	lbu	a5,1(a4)
   146e6:	07078063          	beq	a5,a6,14746 <memchr+0x13a>
   146ea:	00274783          	lbu	a5,2(a4)
   146ee:	05078f63          	beq	a5,a6,1474c <memchr+0x140>
   146f2:	00374783          	lbu	a5,3(a4)
   146f6:	05078e63          	beq	a5,a6,14752 <memchr+0x146>
   146fa:	00474783          	lbu	a5,4(a4)
   146fe:	05078d63          	beq	a5,a6,14758 <memchr+0x14c>
   14702:	00574783          	lbu	a5,5(a4)
   14706:	03078d63          	beq	a5,a6,14740 <memchr+0x134>
   1470a:	00674503          	lbu	a0,6(a4)
   1470e:	41050533          	sub	a0,a0,a6
   14712:	00a03533          	snez	a0,a0
   14716:	953a                	add	a0,a0,a4
   14718:	0519                	addi	a0,a0,6
   1471a:	8082                	ret
   1471c:	8a1d                	andi	a2,a2,7
   1471e:	00c706b3          	add	a3,a4,a2
   14722:	853a                	mv	a0,a4
   14724:	e609                	bnez	a2,1472e <memchr+0x122>
   14726:	a819                	j	1473c <memchr+0x130>
   14728:	0505                	addi	a0,a0,1
   1472a:	00d50963          	beq	a0,a3,1473c <memchr+0x130>
   1472e:	00054783          	lbu	a5,0(a0)
   14732:	ff079be3          	bne	a5,a6,14728 <memchr+0x11c>
   14736:	8082                	ret
   14738:	87b2                	mv	a5,a2
   1473a:	b5dd                	j	14620 <memchr+0x14>
   1473c:	4501                	li	a0,0
   1473e:	8082                	ret
   14740:	00570513          	addi	a0,a4,5
   14744:	8082                	ret
   14746:	00170513          	addi	a0,a4,1
   1474a:	8082                	ret
   1474c:	00270513          	addi	a0,a4,2
   14750:	8082                	ret
   14752:	00370513          	addi	a0,a4,3
   14756:	8082                	ret
   14758:	00470513          	addi	a0,a4,4
   1475c:	8082                	ret

000000000001475e <frexpl>:
   1475e:	715d                	addi	sp,sp,-80
   14760:	00159793          	slli	a5,a1,0x1
   14764:	e0a2                	sd	s0,64(sp)
   14766:	fc26                	sd	s1,56(sp)
   14768:	f84a                	sd	s2,48(sp)
   1476a:	f44e                	sd	s3,40(sp)
   1476c:	f052                	sd	s4,32(sp)
   1476e:	ec56                	sd	s5,24(sp)
   14770:	e486                	sd	ra,72(sp)
   14772:	7461                	lui	s0,0xffff8
   14774:	0317d493          	srli	s1,a5,0x31
   14778:	00062023          	sw	zero,0(a2)
   1477c:	8932                	mv	s2,a2
   1477e:	0405                	addi	s0,s0,1 # ffffffffffff8001 <__BSS_END__+0xfffffffffffdbad9>
   14780:	4601                	li	a2,0
   14782:	4681                	li	a3,0
   14784:	89ae                	mv	s3,a1
   14786:	e42e                	sd	a1,8(sp)
   14788:	8aaa                	mv	s5,a0
   1478a:	9426                	add	s0,s0,s1
   1478c:	8a2a                	mv	s4,a0
   1478e:	0be040ef          	jal	1884c <__eqtf2>
   14792:	00153793          	seqz	a5,a0
   14796:	00143413          	seqz	s0,s0
   1479a:	8fc1                	or	a5,a5,s0
   1479c:	85ce                	mv	a1,s3
   1479e:	8556                	mv	a0,s5
   147a0:	e78d                	bnez	a5,147ca <frexpl+0x6c>
   147a2:	4681                	li	a3,0
   147a4:	cc85                	beqz	s1,147dc <frexpl+0x7e>
   147a6:	7771                	lui	a4,0xffffc
   147a8:	f80017b7          	lui	a5,0xf8001
   147ac:	2709                	addiw	a4,a4,2 # ffffffffffffc002 <__BSS_END__+0xfffffffffffdfada>
   147ae:	1792                	slli	a5,a5,0x24
   147b0:	9cb9                	addw	s1,s1,a4
   147b2:	17fd                	addi	a5,a5,-1 # fffffffff8000fff <__BSS_END__+0xfffffffff7fe4ad7>
   147b4:	01fff5b7          	lui	a1,0x1fff
   147b8:	9cb5                	addw	s1,s1,a3
   147ba:	00f9f9b3          	and	s3,s3,a5
   147be:	1596                	slli	a1,a1,0x25
   147c0:	8552                	mv	a0,s4
   147c2:	00992023          	sw	s1,0(s2)
   147c6:	00b9e5b3          	or	a1,s3,a1
   147ca:	60a6                	ld	ra,72(sp)
   147cc:	6406                	ld	s0,64(sp)
   147ce:	74e2                	ld	s1,56(sp)
   147d0:	7942                	ld	s2,48(sp)
   147d2:	79a2                	ld	s3,40(sp)
   147d4:	7a02                	ld	s4,32(sp)
   147d6:	6ae2                	ld	s5,24(sp)
   147d8:	6161                	addi	sp,sp,80
   147da:	8082                	ret
   147dc:	040716b7          	lui	a3,0x4071
   147e0:	1692                	slli	a3,a3,0x24
   147e2:	4601                	li	a2,0
   147e4:	26e040ef          	jal	18a52 <__multf3>
   147e8:	00159793          	slli	a5,a1,0x1
   147ec:	89ae                	mv	s3,a1
   147ee:	8a2a                	mv	s4,a0
   147f0:	0317d493          	srli	s1,a5,0x31
   147f4:	f8e00693          	li	a3,-114
   147f8:	b77d                	j	147a6 <frexpl+0x48>

00000000000147fa <__register_exitproc>:
   147fa:	2201b783          	ld	a5,544(gp) # 1bf48 <__atexit>
   147fe:	c3b9                	beqz	a5,14844 <__register_exitproc+0x4a>
   14800:	4798                	lw	a4,8(a5)
   14802:	487d                	li	a6,31
   14804:	02e84e63          	blt	a6,a4,14840 <__register_exitproc+0x46>
   14808:	c505                	beqz	a0,14830 <__register_exitproc+0x36>
   1480a:	00371813          	slli	a6,a4,0x3
   1480e:	983e                	add	a6,a6,a5
   14810:	10c83823          	sd	a2,272(a6)
   14814:	3107a883          	lw	a7,784(a5)
   14818:	4605                	li	a2,1
   1481a:	00e6163b          	sllw	a2,a2,a4
   1481e:	00c8e8b3          	or	a7,a7,a2
   14822:	3117a823          	sw	a7,784(a5)
   14826:	20d83823          	sd	a3,528(a6)
   1482a:	4689                	li	a3,2
   1482c:	02d50263          	beq	a0,a3,14850 <__register_exitproc+0x56>
   14830:	00371693          	slli	a3,a4,0x3
   14834:	2705                	addiw	a4,a4,1
   14836:	96be                	add	a3,a3,a5
   14838:	c798                	sw	a4,8(a5)
   1483a:	ea8c                	sd	a1,16(a3)
   1483c:	4501                	li	a0,0
   1483e:	8082                	ret
   14840:	557d                	li	a0,-1
   14842:	8082                	ret
   14844:	67f1                	lui	a5,0x1c
   14846:	21078793          	addi	a5,a5,528 # 1c210 <__atexit0>
   1484a:	22f1b023          	sd	a5,544(gp) # 1bf48 <__atexit>
   1484e:	bf4d                	j	14800 <__register_exitproc+0x6>
   14850:	3147a683          	lw	a3,788(a5)
   14854:	4501                	li	a0,0
   14856:	8e55                	or	a2,a2,a3
   14858:	00371693          	slli	a3,a4,0x3
   1485c:	2705                	addiw	a4,a4,1
   1485e:	30c7aa23          	sw	a2,788(a5)
   14862:	96be                	add	a3,a3,a5
   14864:	c798                	sw	a4,8(a5)
   14866:	ea8c                	sd	a1,16(a3)
   14868:	8082                	ret

000000000001486a <_ldtoa_r>:
   1486a:	6369                	lui	t1,0x1a
   1486c:	e9030313          	addi	t1,t1,-368 # 19e90 <blanks.1+0x48>
   14870:	00033f03          	ld	t5,0(t1)
   14874:	00833e83          	ld	t4,8(t1)
   14878:	01032e03          	lw	t3,16(t1)
   1487c:	05053303          	ld	t1,80(a0)
   14880:	7135                	addi	sp,sp,-160
   14882:	e526                	sd	s1,136(sp)
   14884:	e14a                	sd	s2,128(sp)
   14886:	fcce                	sd	s3,120(sp)
   14888:	f8d2                	sd	s4,112(sp)
   1488a:	f4d6                	sd	s5,104(sp)
   1488c:	e8e2                	sd	s8,80(sp)
   1488e:	e4e6                	sd	s9,72(sp)
   14890:	e0ea                	sd	s10,64(sp)
   14892:	ed06                	sd	ra,152(sp)
   14894:	e922                	sd	s0,144(sp)
   14896:	f0da                	sd	s6,96(sp)
   14898:	ecde                	sd	s7,88(sp)
   1489a:	f47a                	sd	t5,40(sp)
   1489c:	f876                	sd	t4,48(sp)
   1489e:	dc72                	sw	t3,56(sp)
   148a0:	89aa                	mv	s3,a0
   148a2:	892e                	mv	s2,a1
   148a4:	84b2                	mv	s1,a2
   148a6:	8c36                	mv	s8,a3
   148a8:	8cba                	mv	s9,a4
   148aa:	8a3e                	mv	s4,a5
   148ac:	8ac2                	mv	s5,a6
   148ae:	8d46                	mv	s10,a7
   148b0:	00030763          	beqz	t1,148be <_ldtoa_r+0x54>
   148b4:	859a                	mv	a1,t1
   148b6:	368010ef          	jal	15c1e <__freedtoa>
   148ba:	0409b823          	sd	zero,80(s3)
   148be:	5752                	lw	a4,52(sp)
   148c0:	0004a793          	slti	a5,s1,0
   148c4:	00149413          	slli	s0,s1,0x1
   148c8:	4017569b          	sraiw	a3,a4,0x1
   148cc:	8ff5                	and	a5,a5,a3
   148ce:	8f3d                	xor	a4,a4,a5
   148d0:	da3a                	sw	a4,52(sp)
   148d2:	0004a713          	slti	a4,s1,0
   148d6:	00eaa023          	sw	a4,0(s5)
   148da:	00149713          	slli	a4,s1,0x1
   148de:	8005                	srli	s0,s0,0x1
   148e0:	03175b13          	srli	s6,a4,0x31
   148e4:	77f1                	lui	a5,0xffffc
   148e6:	01049713          	slli	a4,s1,0x10
   148ea:	f917879b          	addiw	a5,a5,-111 # ffffffffffffbf91 <__BSS_END__+0xfffffffffffdfa69>
   148ee:	03075a93          	srli	s5,a4,0x30
   148f2:	86a2                	mv	a3,s0
   148f4:	85a2                	mv	a1,s0
   148f6:	864a                	mv	a2,s2
   148f8:	854a                	mv	a0,s2
   148fa:	ec4a                	sd	s2,24(sp)
   148fc:	d026                	sw	s1,32(sp)
   148fe:	00fb0bbb          	addw	s7,s6,a5
   14902:	d256                	sw	s5,36(sp)
   14904:	759040ef          	jal	1985c <__unordtf2>
   14908:	ed4d                	bnez	a0,149c2 <_ldtoa_r+0x158>
   1490a:	07fff6b7          	lui	a3,0x7fff
   1490e:	1692                	slli	a3,a3,0x24
   14910:	16fd                	addi	a3,a3,-1 # 7ffefff <__BSS_END__+0x7fe2ad7>
   14912:	567d                	li	a2,-1
   14914:	854a                	mv	a0,s2
   14916:	85a2                	mv	a1,s0
   14918:	745040ef          	jal	1985c <__unordtf2>
   1491c:	e12d                	bnez	a0,1497e <_ldtoa_r+0x114>
   1491e:	07fff6b7          	lui	a3,0x7fff
   14922:	1692                	slli	a3,a3,0x24
   14924:	16fd                	addi	a3,a3,-1 # 7ffefff <__BSS_END__+0x7fe2ad7>
   14926:	567d                	li	a2,-1
   14928:	854a                	mv	a0,s2
   1492a:	85a2                	mv	a1,s0
   1492c:	070040ef          	jal	1899c <__letf2>
   14930:	04a05763          	blez	a0,1497e <_ldtoa_r+0x114>
   14934:	478d                	li	a5,3
   14936:	ca3e                	sw	a5,20(sp)
   14938:	87e2                	mv	a5,s8
   1493a:	0858                	addi	a4,sp,20
   1493c:	e06a                	sd	s10,0(sp)
   1493e:	8866                	mv	a6,s9
   14940:	865e                	mv	a2,s7
   14942:	854e                	mv	a0,s3
   14944:	88d2                	mv	a7,s4
   14946:	0834                	addi	a3,sp,24
   14948:	102c                	addi	a1,sp,40
   1494a:	0f4000ef          	jal	14a3e <__gdtoa>
   1494e:	000a2703          	lw	a4,0(s4)
   14952:	77e1                	lui	a5,0xffff8
   14954:	00f71763          	bne	a4,a5,14962 <_ldtoa_r+0xf8>
   14958:	800007b7          	lui	a5,0x80000
   1495c:	17fd                	addi	a5,a5,-1 # ffffffff7fffffff <__BSS_END__+0xffffffff7ffe3ad7>
   1495e:	00fa2023          	sw	a5,0(s4)
   14962:	60ea                	ld	ra,152(sp)
   14964:	644a                	ld	s0,144(sp)
   14966:	64aa                	ld	s1,136(sp)
   14968:	690a                	ld	s2,128(sp)
   1496a:	79e6                	ld	s3,120(sp)
   1496c:	7a46                	ld	s4,112(sp)
   1496e:	7aa6                	ld	s5,104(sp)
   14970:	7b06                	ld	s6,96(sp)
   14972:	6be6                	ld	s7,88(sp)
   14974:	6c46                	ld	s8,80(sp)
   14976:	6ca6                	ld	s9,72(sp)
   14978:	6d06                	ld	s10,64(sp)
   1497a:	610d                	addi	sp,sp,160
   1497c:	8082                	ret
   1497e:	67e9                	lui	a5,0x1a
   14980:	e887b683          	ld	a3,-376(a5) # 19e88 <blanks.1+0x40>
   14984:	85a2                	mv	a1,s0
   14986:	4601                	li	a2,0
   14988:	854a                	mv	a0,s2
   1498a:	75d030ef          	jal	188e6 <__getf2>
   1498e:	00054963          	bltz	a0,149a0 <_ldtoa_r+0x136>
   14992:	67c1                	lui	a5,0x10
   14994:	0157e7b3          	or	a5,a5,s5
   14998:	4705                	li	a4,1
   1499a:	d23e                	sw	a5,36(sp)
   1499c:	ca3a                	sw	a4,20(sp)
   1499e:	bf69                	j	14938 <_ldtoa_r+0xce>
   149a0:	854a                	mv	a0,s2
   149a2:	85a6                	mv	a1,s1
   149a4:	4601                	li	a2,0
   149a6:	4681                	li	a3,0
   149a8:	6a5030ef          	jal	1884c <__eqtf2>
   149ac:	e119                	bnez	a0,149b2 <_ldtoa_r+0x148>
   149ae:	ca02                	sw	zero,20(sp)
   149b0:	b761                	j	14938 <_ldtoa_r+0xce>
   149b2:	77f1                	lui	a5,0xffffc
   149b4:	f927879b          	addiw	a5,a5,-110 # ffffffffffffbf92 <__BSS_END__+0xfffffffffffdfa6a>
   149b8:	4709                	li	a4,2
   149ba:	00fb0bbb          	addw	s7,s6,a5
   149be:	ca3a                	sw	a4,20(sp)
   149c0:	bfa5                	j	14938 <_ldtoa_r+0xce>
   149c2:	4791                	li	a5,4
   149c4:	ca3e                	sw	a5,20(sp)
   149c6:	bf8d                	j	14938 <_ldtoa_r+0xce>

00000000000149c8 <_ldcheck>:
   149c8:	1101                	addi	sp,sp,-32
   149ca:	e822                	sd	s0,16(sp)
   149cc:	6500                	ld	s0,8(a0)
   149ce:	e04a                	sd	s2,0(sp)
   149d0:	00053903          	ld	s2,0(a0)
   149d4:	0406                	slli	s0,s0,0x1
   149d6:	8005                	srli	s0,s0,0x1
   149d8:	86a2                	mv	a3,s0
   149da:	85a2                	mv	a1,s0
   149dc:	864a                	mv	a2,s2
   149de:	854a                	mv	a0,s2
   149e0:	ec06                	sd	ra,24(sp)
   149e2:	67b040ef          	jal	1985c <__unordtf2>
   149e6:	e531                	bnez	a0,14a32 <_ldcheck+0x6a>
   149e8:	07fff6b7          	lui	a3,0x7fff
   149ec:	1692                	slli	a3,a3,0x24
   149ee:	16fd                	addi	a3,a3,-1 # 7ffefff <__BSS_END__+0x7fe2ad7>
   149f0:	567d                	li	a2,-1
   149f2:	854a                	mv	a0,s2
   149f4:	85a2                	mv	a1,s0
   149f6:	e426                	sd	s1,8(sp)
   149f8:	4485                	li	s1,1
   149fa:	663040ef          	jal	1985c <__unordtf2>
   149fe:	cd09                	beqz	a0,14a18 <_ldcheck+0x50>
   14a00:	60e2                	ld	ra,24(sp)
   14a02:	6442                	ld	s0,16(sp)
   14a04:	0014c513          	xori	a0,s1,1
   14a08:	0ff57513          	zext.b	a0,a0
   14a0c:	64a2                	ld	s1,8(sp)
   14a0e:	6902                	ld	s2,0(sp)
   14a10:	0015151b          	slliw	a0,a0,0x1
   14a14:	6105                	addi	sp,sp,32
   14a16:	8082                	ret
   14a18:	07fff6b7          	lui	a3,0x7fff
   14a1c:	1692                	slli	a3,a3,0x24
   14a1e:	16fd                	addi	a3,a3,-1 # 7ffefff <__BSS_END__+0x7fe2ad7>
   14a20:	854a                	mv	a0,s2
   14a22:	85a2                	mv	a1,s0
   14a24:	567d                	li	a2,-1
   14a26:	777030ef          	jal	1899c <__letf2>
   14a2a:	fca05be3          	blez	a0,14a00 <_ldcheck+0x38>
   14a2e:	4481                	li	s1,0
   14a30:	bfc1                	j	14a00 <_ldcheck+0x38>
   14a32:	60e2                	ld	ra,24(sp)
   14a34:	6442                	ld	s0,16(sp)
   14a36:	6902                	ld	s2,0(sp)
   14a38:	4505                	li	a0,1
   14a3a:	6105                	addi	sp,sp,32
   14a3c:	8082                	ret

0000000000014a3e <__gdtoa>:
   14a3e:	00072303          	lw	t1,0(a4)
   14a42:	7111                	addi	sp,sp,-256
   14a44:	f9a2                	sd	s0,240(sp)
   14a46:	6412                	ld	s0,256(sp)
   14a48:	edce                	sd	s3,216(sp)
   14a4a:	fcf37e13          	andi	t3,t1,-49
   14a4e:	fd86                	sd	ra,248(sp)
   14a50:	01c72023          	sw	t3,0(a4)
   14a54:	4e8d                	li	t4,3
   14a56:	00f37e13          	andi	t3,t1,15
   14a5a:	89a2                	mv	s3,s0
   14a5c:	25de0863          	beq	t3,t4,14cac <__gdtoa+0x26e>
   14a60:	fd5e                	sd	s7,184(sp)
   14a62:	00c37413          	andi	s0,t1,12
   14a66:	8ba2                	mv	s7,s0
   14a68:	1c041163          	bnez	s0,14c2a <__gdtoa+0x1ec>
   14a6c:	e9d2                	sd	s4,208(sp)
   14a6e:	f962                	sd	s8,176(sp)
   14a70:	f566                	sd	s9,168(sp)
   14a72:	f16a                	sd	s10,160(sp)
   14a74:	ed6e                	sd	s11,152(sp)
   14a76:	e03a                	sd	a4,0(sp)
   14a78:	8a2a                	mv	s4,a0
   14a7a:	8cc6                	mv	s9,a7
   14a7c:	8c36                	mv	s8,a3
   14a7e:	8d32                	mv	s10,a2
   14a80:	8dae                	mv	s11,a1
   14a82:	1c0e0d63          	beqz	t3,14c5c <__gdtoa+0x21e>
   14a86:	4194                	lw	a3,0(a1)
   14a88:	e5d6                	sd	s5,200(sp)
   14a8a:	e1da                	sd	s6,192(sp)
   14a8c:	8abe                	mv	s5,a5
   14a8e:	02000793          	li	a5,32
   14a92:	8b42                	mv	s6,a6
   14a94:	4581                	li	a1,0
   14a96:	00d7d763          	bge	a5,a3,14aa4 <__gdtoa+0x66>
   14a9a:	0017979b          	slliw	a5,a5,0x1
   14a9e:	2585                	addiw	a1,a1,1 # 1fff001 <__BSS_END__+0x1fe2ad9>
   14aa0:	fed7cde3          	blt	a5,a3,14a9a <__gdtoa+0x5c>
   14aa4:	8552                	mv	a0,s4
   14aa6:	e836                	sd	a3,16(sp)
   14aa8:	e41a                	sd	t1,8(sp)
   14aaa:	3e0010ef          	jal	15e8a <_Balloc>
   14aae:	842a                	mv	s0,a0
   14ab0:	4701                	li	a4,0
   14ab2:	1c050f63          	beqz	a0,14c90 <__gdtoa+0x252>
   14ab6:	66c2                	ld	a3,16(sp)
   14ab8:	6322                	ld	t1,8(sp)
   14aba:	87e2                	mv	a5,s8
   14abc:	fff6871b          	addiw	a4,a3,-1
   14ac0:	4057571b          	sraiw	a4,a4,0x5
   14ac4:	070a                	slli	a4,a4,0x2
   14ac6:	00ec0533          	add	a0,s8,a4
   14aca:	01840613          	addi	a2,s0,24
   14ace:	438c                	lw	a1,0(a5)
   14ad0:	0791                	addi	a5,a5,4
   14ad2:	0611                	addi	a2,a2,4
   14ad4:	feb62e23          	sw	a1,-4(a2)
   14ad8:	fef57be3          	bgeu	a0,a5,14ace <__gdtoa+0x90>
   14adc:	001c0793          	addi	a5,s8,1
   14ae0:	0505                	addi	a0,a0,1
   14ae2:	00f53533          	sltu	a0,a0,a5
   14ae6:	157d                	addi	a0,a0,-1
   14ae8:	8f69                	and	a4,a4,a0
   14aea:	0711                	addi	a4,a4,4
   14aec:	40275793          	srai	a5,a4,0x2
   14af0:	9722                	add	a4,a4,s0
   14af2:	a021                	j	14afa <__gdtoa+0xbc>
   14af4:	1771                	addi	a4,a4,-4
   14af6:	1c078963          	beqz	a5,14cc8 <__gdtoa+0x28a>
   14afa:	4b50                	lw	a2,20(a4)
   14afc:	85be                	mv	a1,a5
   14afe:	37fd                	addiw	a5,a5,-1
   14b00:	da75                	beqz	a2,14af4 <__gdtoa+0xb6>
   14b02:	078a                	slli	a5,a5,0x2
   14b04:	97a2                	add	a5,a5,s0
   14b06:	4f88                	lw	a0,24(a5)
   14b08:	c84c                	sw	a1,20(s0)
   14b0a:	ec1a                	sd	t1,24(sp)
   14b0c:	e836                	sd	a3,16(sp)
   14b0e:	e42e                	sd	a1,8(sp)
   14b10:	5d0010ef          	jal	160e0 <__hi0bits>
   14b14:	65a2                	ld	a1,8(sp)
   14b16:	6362                	ld	t1,24(sp)
   14b18:	66c2                	ld	a3,16(sp)
   14b1a:	0055959b          	slliw	a1,a1,0x5
   14b1e:	40a587bb          	subw	a5,a1,a0
   14b22:	8522                	mv	a0,s0
   14b24:	ec3e                	sd	a5,24(sp)
   14b26:	e836                	sd	a3,16(sp)
   14b28:	e41a                	sd	t1,8(sp)
   14b2a:	320010ef          	jal	15e4a <__trailz_D2A>
   14b2e:	c72a                	sw	a0,140(sp)
   14b30:	6322                	ld	t1,8(sp)
   14b32:	66c2                	ld	a3,16(sp)
   14b34:	67e2                	ld	a5,24(sp)
   14b36:	8fea                	mv	t6,s10
   14b38:	18051b63          	bnez	a0,14cce <__gdtoa+0x290>
   14b3c:	4858                	lw	a4,20(s0)
   14b3e:	10070963          	beqz	a4,14c50 <__gdtoa+0x212>
   14b42:	016c                	addi	a1,sp,140
   14b44:	8522                	mv	a0,s0
   14b46:	f03e                	sd	a5,32(sp)
   14b48:	ec36                	sd	a3,24(sp)
   14b4a:	e87e                	sd	t6,16(sp)
   14b4c:	e41a                	sd	t1,8(sp)
   14b4e:	f5a6                	sd	s1,232(sp)
   14b50:	539010ef          	jal	16888 <__b2d>
   14b54:	e2050753          	fmv.x.d	a4,fa0
   14b58:	3ff005b7          	lui	a1,0x3ff00
   14b5c:	00c71613          	slli	a2,a4,0xc
   14b60:	02071813          	slli	a6,a4,0x20
   14b64:	02c65713          	srli	a4,a2,0x2c
   14b68:	00b76633          	or	a2,a4,a1
   14b6c:	02061713          	slli	a4,a2,0x20
   14b70:	02085813          	srli	a6,a6,0x20
   14b74:	00e86833          	or	a6,a6,a4
   14b78:	1801b707          	fld	fa4,384(gp) # 1bea8 <__SDATA_BEGIN__>
   14b7c:	f20807d3          	fmv.d.x	fa5,a6
   14b80:	1881b687          	fld	fa3,392(gp) # 1beb0 <__SDATA_BEGIN__+0x8>
   14b84:	0ae7f753          	fsub.d	fa4,fa5,fa4
   14b88:	1901b787          	fld	fa5,400(gp) # 1beb8 <__SDATA_BEGIN__+0x10>
   14b8c:	6fc2                	ld	t6,16(sp)
   14b8e:	7782                	ld	a5,32(sp)
   14b90:	8532                	mv	a0,a2
   14b92:	7ad77743          	fmadd.d	fa4,fa4,fa3,fa5
   14b96:	00ff85bb          	addw	a1,t6,a5
   14b9a:	fff5861b          	addiw	a2,a1,-1 # 3fefffff <__BSS_END__+0x3fee3ad7>
   14b9e:	1981b687          	fld	fa3,408(gp) # 1bec0 <__SDATA_BEGIN__+0x18>
   14ba2:	d20607d3          	fcvt.d.w	fa5,a2
   14ba6:	6322                	ld	t1,8(sp)
   14ba8:	66e2                	ld	a3,24(sp)
   14baa:	72d7f7c3          	fmadd.d	fa5,fa5,fa3,fa4
   14bae:	8732                	mv	a4,a2
   14bb0:	00065463          	bgez	a2,14bb8 <__gdtoa+0x17a>
   14bb4:	4705                	li	a4,1
   14bb6:	9f0d                	subw	a4,a4,a1
   14bb8:	bcb7071b          	addiw	a4,a4,-1077
   14bbc:	00e05863          	blez	a4,14bcc <__gdtoa+0x18e>
   14bc0:	1a01b707          	fld	fa4,416(gp) # 1bec8 <__SDATA_BEGIN__+0x20>
   14bc4:	d20706d3          	fcvt.d.w	fa3,a4
   14bc8:	7ae6f7c3          	fmadd.d	fa5,fa3,fa4,fa5
   14bcc:	f2000753          	fmv.d.x	fa4,zero
   14bd0:	c20798d3          	fcvt.w.d	a7,fa5,rtz
   14bd4:	a2e79753          	flt.d	a4,fa5,fa4
   14bd8:	40071763          	bnez	a4,14fe6 <__gdtoa+0x5a8>
   14bdc:	0146171b          	slliw	a4,a2,0x14
   14be0:	1802                	slli	a6,a6,0x20
   14be2:	9f29                	addw	a4,a4,a0
   14be4:	1702                	slli	a4,a4,0x20
   14be6:	02085813          	srli	a6,a6,0x20
   14bea:	40c7863b          	subw	a2,a5,a2
   14bee:	00e86833          	or	a6,a6,a4
   14bf2:	fff60f1b          	addiw	t5,a2,-1
   14bf6:	4759                	li	a4,22
   14bf8:	8e7a                	mv	t3,t5
   14bfa:	0f176763          	bltu	a4,a7,14ce8 <__gdtoa+0x2aa>
   14bfe:	6569                	lui	a0,0x1a
   14c00:	f0850513          	addi	a0,a0,-248 # 19f08 <__mprec_tens>
   14c04:	00389713          	slli	a4,a7,0x3
   14c08:	972a                	add	a4,a4,a0
   14c0a:	231c                	fld	fa5,0(a4)
   14c0c:	f2080753          	fmv.d.x	fa4,a6
   14c10:	a2f71753          	flt.d	a4,fa4,fa5
   14c14:	2c071f63          	bnez	a4,14ef2 <__gdtoa+0x4b4>
   14c18:	0ec05ee3          	blez	a2,15514 <__gdtoa+0xad6>
   14c1c:	01e88f3b          	addw	t5,a7,t5
   14c20:	f082                	sd	zero,96(sp)
   14c22:	e8c6                	sd	a7,80(sp)
   14c24:	e482                	sd	zero,72(sp)
   14c26:	e802                	sd	zero,16(sp)
   14c28:	a8f9                	j	14d06 <__gdtoa+0x2c8>
   14c2a:	4791                	li	a5,4
   14c2c:	4701                	li	a4,0
   14c2e:	04fe1763          	bne	t3,a5,14c7c <__gdtoa+0x23e>
   14c32:	744e                	ld	s0,240(sp)
   14c34:	7bea                	ld	s7,184(sp)
   14c36:	70ee                	ld	ra,248(sp)
   14c38:	77e1                	lui	a5,0xffff8
   14c3a:	864e                	mv	a2,s3
   14c3c:	69ee                	ld	s3,216(sp)
   14c3e:	65e9                	lui	a1,0x1a
   14c40:	00f8a023          	sw	a5,0(a7)
   14c44:	86f6                	mv	a3,t4
   14c46:	bc058593          	addi	a1,a1,-1088 # 19bc0 <__clzdi2+0x15a>
   14c4a:	6111                	addi	sp,sp,256
   14c4c:	7610006f          	j	15bac <__nrv_alloc_D2A>
   14c50:	85a2                	mv	a1,s0
   14c52:	8552                	mv	a0,s4
   14c54:	2a6010ef          	jal	15efa <_Bfree>
   14c58:	6aae                	ld	s5,200(sp)
   14c5a:	6b0e                	ld	s6,192(sp)
   14c5c:	4685                	li	a3,1
   14c5e:	65e9                	lui	a1,0x1a
   14c60:	8552                	mv	a0,s4
   14c62:	00dca023          	sw	a3,0(s9)
   14c66:	864e                	mv	a2,s3
   14c68:	ba858593          	addi	a1,a1,-1112 # 19ba8 <__clzdi2+0x142>
   14c6c:	741000ef          	jal	15bac <__nrv_alloc_D2A>
   14c70:	6a4e                	ld	s4,208(sp)
   14c72:	7c4a                	ld	s8,176(sp)
   14c74:	7caa                	ld	s9,168(sp)
   14c76:	7d0a                	ld	s10,160(sp)
   14c78:	6dea                	ld	s11,152(sp)
   14c7a:	872a                	mv	a4,a0
   14c7c:	70ee                	ld	ra,248(sp)
   14c7e:	744e                	ld	s0,240(sp)
   14c80:	7bea                	ld	s7,184(sp)
   14c82:	69ee                	ld	s3,216(sp)
   14c84:	853a                	mv	a0,a4
   14c86:	6111                	addi	sp,sp,256
   14c88:	8082                	ret
   14c8a:	74ae                	ld	s1,232(sp)
   14c8c:	790e                	ld	s2,224(sp)
   14c8e:	4701                	li	a4,0
   14c90:	70ee                	ld	ra,248(sp)
   14c92:	744e                	ld	s0,240(sp)
   14c94:	6a4e                	ld	s4,208(sp)
   14c96:	6aae                	ld	s5,200(sp)
   14c98:	6b0e                	ld	s6,192(sp)
   14c9a:	7c4a                	ld	s8,176(sp)
   14c9c:	7caa                	ld	s9,168(sp)
   14c9e:	7d0a                	ld	s10,160(sp)
   14ca0:	6dea                	ld	s11,152(sp)
   14ca2:	7bea                	ld	s7,184(sp)
   14ca4:	69ee                	ld	s3,216(sp)
   14ca6:	853a                	mv	a0,a4
   14ca8:	6111                	addi	sp,sp,256
   14caa:	8082                	ret
   14cac:	8622                	mv	a2,s0
   14cae:	744e                	ld	s0,240(sp)
   14cb0:	70ee                	ld	ra,248(sp)
   14cb2:	69ee                	ld	s3,216(sp)
   14cb4:	77e1                	lui	a5,0xffff8
   14cb6:	65e9                	lui	a1,0x1a
   14cb8:	00f8a023          	sw	a5,0(a7)
   14cbc:	bb058593          	addi	a1,a1,-1104 # 19bb0 <__clzdi2+0x14a>
   14cc0:	46a1                	li	a3,8
   14cc2:	6111                	addi	sp,sp,256
   14cc4:	6e90006f          	j	15bac <__nrv_alloc_D2A>
   14cc8:	00042a23          	sw	zero,20(s0)
   14ccc:	bd99                	j	14b22 <__gdtoa+0xe4>
   14cce:	85aa                	mv	a1,a0
   14cd0:	8522                	mv	a0,s0
   14cd2:	0d6010ef          	jal	15da8 <__rshift_D2A>
   14cd6:	4fba                	lw	t6,140(sp)
   14cd8:	67e2                	ld	a5,24(sp)
   14cda:	66c2                	ld	a3,16(sp)
   14cdc:	6322                	ld	t1,8(sp)
   14cde:	41f787bb          	subw	a5,a5,t6
   14ce2:	01af8fbb          	addw	t6,t6,s10
   14ce6:	bd99                	j	14b3c <__gdtoa+0xfe>
   14ce8:	4705                	li	a4,1
   14cea:	f0ba                	sd	a4,96(sp)
   14cec:	e802                	sd	zero,16(sp)
   14cee:	1e0e4b63          	bltz	t3,14ee4 <__gdtoa+0x4a6>
   14cf2:	1e08d463          	bgez	a7,14eda <__gdtoa+0x49c>
   14cf6:	6742                	ld	a4,16(sp)
   14cf8:	e882                	sd	zero,80(sp)
   14cfa:	4117073b          	subw	a4,a4,a7
   14cfe:	e83a                	sd	a4,16(sp)
   14d00:	4110073b          	negw	a4,a7
   14d04:	e4ba                	sd	a4,72(sp)
   14d06:	4725                	li	a4,9
   14d08:	2b576963          	bltu	a4,s5,14fba <__gdtoa+0x57c>
   14d0c:	4715                	li	a4,5
   14d0e:	5f575563          	bge	a4,s5,152f8 <__gdtoa+0x8ba>
   14d12:	ffca859b          	addiw	a1,s5,-4
   14d16:	4611                	li	a2,4
   14d18:	8aae                	mv	s5,a1
   14d1a:	2cc58e63          	beq	a1,a2,14ff6 <__gdtoa+0x5b8>
   14d1e:	18e583e3          	beq	a1,a4,156a4 <__gdtoa+0xc66>
   14d22:	4709                	li	a4,2
   14d24:	f482                	sd	zero,104(sp)
   14d26:	4481                	li	s1,0
   14d28:	2ce58a63          	beq	a1,a4,14ffc <__gdtoa+0x5be>
   14d2c:	4a8d                	li	s5,3
   14d2e:	011b073b          	addw	a4,s6,a7
   14d32:	f8ba                	sd	a4,112(sp)
   14d34:	00170e1b          	addiw	t3,a4,1
   14d38:	4705                	li	a4,1
   14d3a:	85ba                	mv	a1,a4
   14d3c:	01c05463          	blez	t3,14d44 <__gdtoa+0x306>
   14d40:	8772                	mv	a4,t3
   14d42:	85f2                	mv	a1,t3
   14d44:	8552                	mv	a0,s4
   14d46:	c73a                	sw	a4,140(sp)
   14d48:	e0c2                	sd	a6,64(sp)
   14d4a:	fc7a                	sd	t5,56(sp)
   14d4c:	f83e                	sd	a5,48(sp)
   14d4e:	f436                	sd	a3,40(sp)
   14d50:	f046                	sd	a7,32(sp)
   14d52:	ec7e                	sd	t6,24(sp)
   14d54:	e472                	sd	t3,8(sp)
   14d56:	ec9a                	sd	t1,88(sp)
   14d58:	611000ef          	jal	15b68 <__rv_alloc_D2A>
   14d5c:	872a                	mv	a4,a0
   14d5e:	16050c63          	beqz	a0,14ed6 <__gdtoa+0x498>
   14d62:	00cdae83          	lw	t4,12(s11)
   14d66:	6e22                	ld	t3,8(sp)
   14d68:	6fe2                	ld	t6,24(sp)
   14d6a:	3efd                	addiw	t4,t4,-1
   14d6c:	7882                	ld	a7,32(sp)
   14d6e:	76a2                	ld	a3,40(sp)
   14d70:	77c2                	ld	a5,48(sp)
   14d72:	7f62                	ld	t5,56(sp)
   14d74:	6806                	ld	a6,64(sp)
   14d76:	000e8d63          	beqz	t4,14d90 <__gdtoa+0x352>
   14d7a:	6366                	ld	t1,88(sp)
   14d7c:	000ed363          	bgez	t4,14d82 <__gdtoa+0x344>
   14d80:	4e89                	li	t4,2
   14d82:	10037313          	andi	t1,t1,256
   14d86:	1c030163          	beqz	t1,14f48 <__gdtoa+0x50a>
   14d8a:	460d                	li	a2,3
   14d8c:	41d60ebb          	subw	t4,a2,t4
   14d90:	00fe3613          	sltiu	a2,t3,15
   14d94:	8e65                	and	a2,a2,s1
   14d96:	1a060963          	beqz	a2,14f48 <__gdtoa+0x50a>
   14d9a:	011ee633          	or	a2,t4,a7
   14d9e:	2601                	sext.w	a2,a2
   14da0:	1a061463          	bnez	a2,14f48 <__gdtoa+0x50a>
   14da4:	7606                	ld	a2,96(sp)
   14da6:	c702                	sw	zero,140(sp)
   14da8:	f20806d3          	fmv.d.x	fa3,a6
   14dac:	c619                	beqz	a2,14dba <__gdtoa+0x37c>
   14dae:	1b01b787          	fld	fa5,432(gp) # 1bed8 <__SDATA_BEGIN__+0x30>
   14db2:	a2f69653          	flt.d	a2,fa3,fa5
   14db6:	14061163          	bnez	a2,14ef8 <__gdtoa+0x4ba>
   14dba:	1b81b787          	fld	fa5,440(gp) # 1bee0 <__SDATA_BEGIN__+0x38>
   14dbe:	fcc005b7          	lui	a1,0xfcc00
   14dc2:	a43e                	fsd	fa5,8(sp)
   14dc4:	2722                	fld	fa4,8(sp)
   14dc6:	1c01b787          	fld	fa5,448(gp) # 1bee8 <__SDATA_BEGIN__+0x40>
   14dca:	7ae6f7c3          	fmadd.d	fa5,fa3,fa4,fa5
   14dce:	e2078653          	fmv.x.d	a2,fa5
   14dd2:	02061313          	slli	t1,a2,0x20
   14dd6:	9201                	srli	a2,a2,0x20
   14dd8:	9e2d                	addw	a2,a2,a1
   14dda:	02035313          	srli	t1,t1,0x20
   14dde:	1602                	slli	a2,a2,0x20
   14de0:	00c36333          	or	t1,t1,a2
   14de4:	140e0163          	beqz	t3,14f26 <__gdtoa+0x4e8>
   14de8:	22d687d3          	fmv.d	fa5,fa3
   14dec:	4581                	li	a1,0
   14dee:	8ef2                	mv	t4,t3
   14df0:	6569                	lui	a0,0x1a
   14df2:	fffe861b          	addiw	a2,t4,-1
   14df6:	f0850513          	addi	a0,a0,-248 # 19f08 <__mprec_tens>
   14dfa:	060e                	slli	a2,a2,0x3
   14dfc:	962a                	add	a2,a2,a0
   14dfe:	2210                	fld	fa2,0(a2)
   14e00:	7626                	ld	a2,104(sp)
   14e02:	12060ae3          	beqz	a2,15736 <__gdtoa+0xcf8>
   14e06:	1e01b707          	fld	fa4,480(gp) # 1bf08 <__SDATA_BEGIN__+0x60>
   14e0a:	c2079653          	fcvt.w.d	a2,fa5,rtz
   14e0e:	00170293          	addi	t0,a4,1
   14e12:	1ac77753          	fdiv.d	fa4,fa4,fa2
   14e16:	d20606d3          	fcvt.d.w	fa3,a2
   14e1a:	0306061b          	addiw	a2,a2,48
   14e1e:	00c70023          	sb	a2,0(a4)
   14e22:	0ad7f7d3          	fsub.d	fa5,fa5,fa3
   14e26:	f20306d3          	fmv.d.x	fa3,t1
   14e2a:	8616                	mv	a2,t0
   14e2c:	0ad77753          	fsub.d	fa4,fa4,fa3
   14e30:	a2e79353          	flt.d	t1,fa5,fa4
   14e34:	30031de3          	bnez	t1,1594e <__gdtoa+0xf10>
   14e38:	1b01b587          	fld	fa1,432(gp) # 1bed8 <__SDATA_BEGIN__+0x30>
   14e3c:	1c81b607          	fld	fa2,456(gp) # 1bef0 <__SDATA_BEGIN__+0x48>
   14e40:	a80d                	j	14e72 <__gdtoa+0x434>
   14e42:	433a                	lw	t1,140(sp)
   14e44:	0605                	addi	a2,a2,1
   14e46:	2305                	addiw	t1,t1,1
   14e48:	c71a                	sw	t1,140(sp)
   14e4a:	51d35c63          	bge	t1,t4,15362 <__gdtoa+0x924>
   14e4e:	12c7f7d3          	fmul.d	fa5,fa5,fa2
   14e52:	12c77753          	fmul.d	fa4,fa4,fa2
   14e56:	c2079353          	fcvt.w.d	t1,fa5,rtz
   14e5a:	d20306d3          	fcvt.d.w	fa3,t1
   14e5e:	0303031b          	addiw	t1,t1,48
   14e62:	fe660fa3          	sb	t1,-1(a2)
   14e66:	0ad7f7d3          	fsub.d	fa5,fa5,fa3
   14e6a:	a2e79353          	flt.d	t1,fa5,fa4
   14e6e:	2e0310e3          	bnez	t1,1594e <__gdtoa+0xf10>
   14e72:	0af5f6d3          	fsub.d	fa3,fa1,fa5
   14e76:	a2e69353          	flt.d	t1,fa3,fa4
   14e7a:	fc0304e3          	beqz	t1,14e42 <__gdtoa+0x404>
   14e7e:	fff64683          	lbu	a3,-1(a2)
   14e82:	03900513          	li	a0,57
   14e86:	a031                	j	14e92 <__gdtoa+0x454>
   14e88:	18f70ee3          	beq	a4,a5,15824 <__gdtoa+0xde6>
   14e8c:	fff7c683          	lbu	a3,-1(a5) # ffffffffffff7fff <__BSS_END__+0xfffffffffffdbad7>
   14e90:	863e                	mv	a2,a5
   14e92:	fff60793          	addi	a5,a2,-1
   14e96:	fea689e3          	beq	a3,a0,14e88 <__gdtoa+0x44a>
   14e9a:	0685                	addi	a3,a3,1
   14e9c:	00d78023          	sb	a3,0(a5)
   14ea0:	0015881b          	addiw	a6,a1,1 # fffffffffcc00001 <__BSS_END__+0xfffffffffcbe3ad9>
   14ea4:	02000b93          	li	s7,32
   14ea8:	85a2                	mv	a1,s0
   14eaa:	8552                	mv	a0,s4
   14eac:	ec3a                	sd	a4,24(sp)
   14eae:	e842                	sd	a6,16(sp)
   14eb0:	e432                	sd	a2,8(sp)
   14eb2:	048010ef          	jal	15efa <_Bfree>
   14eb6:	6622                	ld	a2,8(sp)
   14eb8:	6842                	ld	a6,16(sp)
   14eba:	6762                	ld	a4,24(sp)
   14ebc:	00060023          	sb	zero,0(a2)
   14ec0:	010ca023          	sw	a6,0(s9)
   14ec4:	00098463          	beqz	s3,14ecc <__gdtoa+0x48e>
   14ec8:	00c9b023          	sd	a2,0(s3)
   14ecc:	6682                	ld	a3,0(sp)
   14ece:	429c                	lw	a5,0(a3)
   14ed0:	00fbe7b3          	or	a5,s7,a5
   14ed4:	c29c                	sw	a5,0(a3)
   14ed6:	74ae                	ld	s1,232(sp)
   14ed8:	bb65                	j	14c90 <__gdtoa+0x252>
   14eda:	01e88f3b          	addw	t5,a7,t5
   14ede:	e8c6                	sd	a7,80(sp)
   14ee0:	e482                	sd	zero,72(sp)
   14ee2:	b515                	j	14d06 <__gdtoa+0x2c8>
   14ee4:	4705                	li	a4,1
   14ee6:	9f11                	subw	a4,a4,a2
   14ee8:	e83a                	sd	a4,16(sp)
   14eea:	4f01                	li	t5,0
   14eec:	e008c5e3          	bltz	a7,14cf6 <__gdtoa+0x2b8>
   14ef0:	b7ed                	j	14eda <__gdtoa+0x49c>
   14ef2:	38fd                	addiw	a7,a7,-1
   14ef4:	f082                	sd	zero,96(sp)
   14ef6:	bbdd                	j	14cec <__gdtoa+0x2ae>
   14ef8:	1a0e1ce3          	bnez	t3,158b0 <__gdtoa+0xe72>
   14efc:	1b81b787          	fld	fa5,440(gp) # 1bee0 <__SDATA_BEGIN__+0x38>
   14f00:	fcc005b7          	lui	a1,0xfcc00
   14f04:	a43e                	fsd	fa5,8(sp)
   14f06:	2722                	fld	fa4,8(sp)
   14f08:	1c01b787          	fld	fa5,448(gp) # 1bee8 <__SDATA_BEGIN__+0x40>
   14f0c:	7ad777c3          	fmadd.d	fa5,fa4,fa3,fa5
   14f10:	e2078653          	fmv.x.d	a2,fa5
   14f14:	02061313          	slli	t1,a2,0x20
   14f18:	9201                	srli	a2,a2,0x20
   14f1a:	9e2d                	addw	a2,a2,a1
   14f1c:	02035313          	srli	t1,t1,0x20
   14f20:	1602                	slli	a2,a2,0x20
   14f22:	00c36333          	or	t1,t1,a2
   14f26:	1d81b787          	fld	fa5,472(gp) # 1bf00 <__SDATA_BEGIN__+0x58>
   14f2a:	0af6f6d3          	fsub.d	fa3,fa3,fa5
   14f2e:	f20307d3          	fmv.d.x	fa5,t1
   14f32:	a2d79653          	flt.d	a2,fa5,fa3
   14f36:	0c0614e3          	bnez	a2,157fe <__gdtoa+0xdc0>
   14f3a:	22f797d3          	fneg.d	fa5,fa5
   14f3e:	a2f69653          	flt.d	a2,fa3,fa5
   14f42:	4a061463          	bnez	a2,153ea <__gdtoa+0x9ac>
   14f46:	4e81                	li	t4,0
   14f48:	ffffc593          	not	a1,t6
   14f4c:	01f5d59b          	srliw	a1,a1,0x1f
   14f50:	00f8a613          	slti	a2,a7,15
   14f54:	8e6d                	and	a2,a2,a1
   14f56:	ce55                	beqz	a2,15012 <__gdtoa+0x5d4>
   14f58:	67e9                	lui	a5,0x1a
   14f5a:	00389693          	slli	a3,a7,0x3
   14f5e:	f0878793          	addi	a5,a5,-248 # 19f08 <__mprec_tens>
   14f62:	97b6                	add	a5,a5,a3
   14f64:	2398                	fld	fa4,0(a5)
   14f66:	01fb569b          	srliw	a3,s6,0x1f
   14f6a:	001e2793          	slti	a5,t3,1
   14f6e:	8ff5                	and	a5,a5,a3
   14f70:	00170293          	addi	t0,a4,1
   14f74:	3e078c63          	beqz	a5,1536c <__gdtoa+0x92e>
   14f78:	460e1963          	bnez	t3,153ea <__gdtoa+0x9ac>
   14f7c:	1d81b787          	fld	fa5,472(gp) # 1bf00 <__SDATA_BEGIN__+0x58>
   14f80:	12f77753          	fmul.d	fa4,fa4,fa5
   14f84:	f20807d3          	fmv.d.x	fa5,a6
   14f88:	a2e787d3          	fle.d	a5,fa5,fa4
   14f8c:	44079f63          	bnez	a5,153ea <__gdtoa+0x9ac>
   14f90:	03100793          	li	a5,49
   14f94:	00170613          	addi	a2,a4,1
   14f98:	00f70023          	sb	a5,0(a4)
   14f9c:	4581                	li	a1,0
   14f9e:	8552                	mv	a0,s4
   14fa0:	ec46                	sd	a7,24(sp)
   14fa2:	e83a                	sd	a4,16(sp)
   14fa4:	e432                	sd	a2,8(sp)
   14fa6:	755000ef          	jal	15efa <_Bfree>
   14faa:	68e2                	ld	a7,24(sp)
   14fac:	6622                	ld	a2,8(sp)
   14fae:	6742                	ld	a4,16(sp)
   14fb0:	0028881b          	addiw	a6,a7,2
   14fb4:	02000b93          	li	s7,32
   14fb8:	bdc5                	j	14ea8 <__gdtoa+0x46a>
   14fba:	3fd5859b          	addiw	a1,a1,1021 # fffffffffcc003fd <__BSS_END__+0xfffffffffcbe3ed5>
   14fbe:	7f85b493          	sltiu	s1,a1,2040
   14fc2:	4a81                	li	s5,0
   14fc4:	1a81b707          	fld	fa4,424(gp) # 1bed0 <__SDATA_BEGIN__+0x28>
   14fc8:	d20687d3          	fcvt.d.w	fa5,a3
   14fcc:	577d                	li	a4,-1
   14fce:	f8ba                	sd	a4,112(sp)
   14fd0:	12e7f7d3          	fmul.d	fa5,fa5,fa4
   14fd4:	8e3a                	mv	t3,a4
   14fd6:	4705                	li	a4,1
   14fd8:	f4ba                	sd	a4,104(sp)
   14fda:	4b01                	li	s6,0
   14fdc:	c20795d3          	fcvt.w.d	a1,fa5,rtz
   14fe0:	258d                	addiw	a1,a1,3
   14fe2:	872e                	mv	a4,a1
   14fe4:	b385                	j	14d44 <__gdtoa+0x306>
   14fe6:	d2088753          	fcvt.d.w	fa4,a7
   14fea:	a2f72753          	feq.d	a4,fa4,fa5
   14fee:	be0717e3          	bnez	a4,14bdc <__gdtoa+0x19e>
   14ff2:	38fd                	addiw	a7,a7,-1
   14ff4:	b6e5                	j	14bdc <__gdtoa+0x19e>
   14ff6:	4705                	li	a4,1
   14ff8:	4481                	li	s1,0
   14ffa:	f4ba                	sd	a4,104(sp)
   14ffc:	000b059b          	sext.w	a1,s6
   15000:	01604363          	bgtz	s6,15006 <__gdtoa+0x5c8>
   15004:	4585                	li	a1,1
   15006:	872e                	mv	a4,a1
   15008:	f8ae                	sd	a1,112(sp)
   1500a:	8e2e                	mv	t3,a1
   1500c:	8b2e                	mv	s6,a1
   1500e:	bb1d                	j	14d44 <__gdtoa+0x306>
   15010:	4e81                	li	t4,0
   15012:	7626                	ld	a2,104(sp)
   15014:	30060363          	beqz	a2,1531a <__gdtoa+0x8dc>
   15018:	9e9d                	subw	a3,a3,a5
   1501a:	004da603          	lw	a2,4(s11)
   1501e:	0016859b          	addiw	a1,a3,1
   15022:	c72e                	sw	a1,140(sp)
   15024:	40df86bb          	subw	a3,t6,a3
   15028:	50c6db63          	bge	a3,a2,1553e <__gdtoa+0xb00>
   1502c:	ffda869b          	addiw	a3,s5,-3
   15030:	9af5                	andi	a3,a3,-3
   15032:	44068a63          	beqz	a3,15486 <__gdtoa+0xa48>
   15036:	40cf86bb          	subw	a3,t6,a2
   1503a:	4605                	li	a2,1
   1503c:	2685                	addiw	a3,a3,1
   1503e:	01562633          	slt	a2,a2,s5
   15042:	01c02533          	sgtz	a0,t3
   15046:	00de25b3          	slt	a1,t3,a3
   1504a:	8e69                	and	a2,a2,a0
   1504c:	c736                	sw	a3,140(sp)
   1504e:	8e6d                	and	a2,a2,a1
   15050:	220617e3          	bnez	a2,15a7e <__gdtoa+0x1040>
   15054:	6642                	ld	a2,16(sp)
   15056:	64a6                	ld	s1,72(sp)
   15058:	01e68f3b          	addw	t5,a3,t5
   1505c:	9eb1                	addw	a3,a3,a2
   1505e:	ec36                	sd	a3,24(sp)
   15060:	4585                	li	a1,1
   15062:	8552                	mv	a0,s4
   15064:	ecba                	sd	a4,88(sp)
   15066:	e0fa                	sd	t5,64(sp)
   15068:	fc3e                	sd	a5,56(sp)
   1506a:	f876                	sd	t4,48(sp)
   1506c:	f446                	sd	a7,40(sp)
   1506e:	f072                	sd	t3,32(sp)
   15070:	194010ef          	jal	16204 <__i2b>
   15074:	e42a                	sd	a0,8(sp)
   15076:	3e050363          	beqz	a0,1545c <__gdtoa+0xa1e>
   1507a:	67c2                	ld	a5,16(sp)
   1507c:	6f06                	ld	t5,64(sp)
   1507e:	7e02                	ld	t3,32(sp)
   15080:	00f036b3          	snez	a3,a5
   15084:	01e02633          	sgtz	a2,t5
   15088:	8ef1                	and	a3,a3,a2
   1508a:	78a2                	ld	a7,40(sp)
   1508c:	7ec2                	ld	t4,48(sp)
   1508e:	77e2                	ld	a5,56(sp)
   15090:	6766                	ld	a4,88(sp)
   15092:	ce99                	beqz	a3,150b0 <__gdtoa+0x672>
   15094:	6642                	ld	a2,16(sp)
   15096:	86b2                	mv	a3,a2
   15098:	00cf5363          	bge	t5,a2,1509e <__gdtoa+0x660>
   1509c:	86fa                	mv	a3,t5
   1509e:	6662                	ld	a2,24(sp)
   150a0:	c736                	sw	a3,140(sp)
   150a2:	40df0f3b          	subw	t5,t5,a3
   150a6:	9e15                	subw	a2,a2,a3
   150a8:	ec32                	sd	a2,24(sp)
   150aa:	6642                	ld	a2,16(sp)
   150ac:	9e15                	subw	a2,a2,a3
   150ae:	e832                	sd	a2,16(sp)
   150b0:	66a6                	ld	a3,72(sp)
   150b2:	c69d                	beqz	a3,150e0 <__gdtoa+0x6a2>
   150b4:	62049763          	bnez	s1,156e2 <__gdtoa+0xca4>
   150b8:	6626                	ld	a2,72(sp)
   150ba:	85a2                	mv	a1,s0
   150bc:	8552                	mv	a0,s4
   150be:	ecba                	sd	a4,88(sp)
   150c0:	e0fa                	sd	t5,64(sp)
   150c2:	fc3e                	sd	a5,56(sp)
   150c4:	f876                	sd	t4,48(sp)
   150c6:	f446                	sd	a7,40(sp)
   150c8:	f072                	sd	t3,32(sp)
   150ca:	37e010ef          	jal	16448 <__pow5mult>
   150ce:	7e02                	ld	t3,32(sp)
   150d0:	78a2                	ld	a7,40(sp)
   150d2:	7ec2                	ld	t4,48(sp)
   150d4:	77e2                	ld	a5,56(sp)
   150d6:	6f06                	ld	t5,64(sp)
   150d8:	6766                	ld	a4,88(sp)
   150da:	842a                	mv	s0,a0
   150dc:	38050063          	beqz	a0,1545c <__gdtoa+0xa1e>
   150e0:	4585                	li	a1,1
   150e2:	8552                	mv	a0,s4
   150e4:	e4ba                	sd	a4,72(sp)
   150e6:	e0fa                	sd	t5,64(sp)
   150e8:	fc3e                	sd	a5,56(sp)
   150ea:	f876                	sd	t4,48(sp)
   150ec:	f446                	sd	a7,40(sp)
   150ee:	f072                	sd	t3,32(sp)
   150f0:	114010ef          	jal	16204 <__i2b>
   150f4:	882a                	mv	a6,a0
   150f6:	36050363          	beqz	a0,1545c <__gdtoa+0xa1e>
   150fa:	66c6                	ld	a3,80(sp)
   150fc:	7e02                	ld	t3,32(sp)
   150fe:	78a2                	ld	a7,40(sp)
   15100:	7ec2                	ld	t4,48(sp)
   15102:	77e2                	ld	a5,56(sp)
   15104:	6f06                	ld	t5,64(sp)
   15106:	6726                	ld	a4,72(sp)
   15108:	3a069063          	bnez	a3,154a8 <__gdtoa+0xa6a>
   1510c:	17fd                	addi	a5,a5,-1
   1510e:	0017b693          	seqz	a3,a5
   15112:	002aa793          	slti	a5,s5,2
   15116:	8ff5                	and	a5,a5,a3
   15118:	1c079463          	bnez	a5,152e0 <__gdtoa+0x8a2>
   1511c:	457d                	li	a0,31
   1511e:	66e2                	ld	a3,24(sp)
   15120:	41e507bb          	subw	a5,a0,t5
   15124:	37f1                	addiw	a5,a5,-4
   15126:	8bfd                	andi	a5,a5,31
   15128:	00d7863b          	addw	a2,a5,a3
   1512c:	c73e                	sw	a5,140(sp)
   1512e:	86be                	mv	a3,a5
   15130:	2cc04f63          	bgtz	a2,1540e <__gdtoa+0x9d0>
   15134:	00df063b          	addw	a2,t5,a3
   15138:	30c04163          	bgtz	a2,1543a <__gdtoa+0x9fc>
   1513c:	7686                	ld	a3,96(sp)
   1513e:	40069a63          	bnez	a3,15552 <__gdtoa+0xb14>
   15142:	4609                	li	a2,2
   15144:	01562633          	slt	a2,a2,s5
   15148:	001e2693          	slti	a3,t3,1
   1514c:	8ef1                	and	a3,a3,a2
   1514e:	4e069563          	bnez	a3,15638 <__gdtoa+0xbfa>
   15152:	76a6                	ld	a3,104(sp)
   15154:	44068f63          	beqz	a3,155b2 <__gdtoa+0xb74>
   15158:	66c2                	ld	a3,16(sp)
   1515a:	00d7863b          	addw	a2,a5,a3
   1515e:	66c04d63          	bgtz	a2,157d8 <__gdtoa+0xd9a>
   15162:	67c6                	ld	a5,80(sp)
   15164:	6b22                	ld	s6,8(sp)
   15166:	6e079f63          	bnez	a5,15864 <__gdtoa+0xe26>
   1516a:	ffee8793          	addi	a5,t4,-2
   1516e:	00f037b3          	snez	a5,a5
   15172:	f43e                	sd	a5,40(sp)
   15174:	f1ca                	sd	s2,224(sp)
   15176:	4785                	li	a5,1
   15178:	f872                	sd	t3,48(sp)
   1517a:	e4c6                	sd	a7,72(sp)
   1517c:	f042                	sd	a6,32(sp)
   1517e:	8d3a                	mv	s10,a4
   15180:	fc76                	sd	t4,56(sp)
   15182:	e8ba                	sd	a4,80(sp)
   15184:	a059                	j	1520a <__gdtoa+0x7cc>
   15186:	8552                	mv	a0,s4
   15188:	ec1a                	sd	t1,24(sp)
   1518a:	571000ef          	jal	15efa <_Bfree>
   1518e:	6362                	ld	t1,24(sp)
   15190:	4785                	li	a5,1
   15192:	6742                	ld	a4,16(sp)
   15194:	7c074963          	bltz	a4,15966 <__gdtoa+0xf28>
   15198:	01576733          	or	a4,a4,s5
   1519c:	2701                	sext.w	a4,a4
   1519e:	e711                	bnez	a4,151aa <__gdtoa+0x76c>
   151a0:	000c2703          	lw	a4,0(s8)
   151a4:	8b05                	andi	a4,a4,1
   151a6:	7c070063          	beqz	a4,15966 <__gdtoa+0xf28>
   151aa:	7722                	ld	a4,40(sp)
   151ac:	00f027b3          	sgtz	a5,a5
   151b0:	8f7d                	and	a4,a4,a5
   151b2:	001d0793          	addi	a5,s10,1
   151b6:	893e                	mv	s2,a5
   151b8:	040715e3          	bnez	a4,15a02 <__gdtoa+0xfc4>
   151bc:	ffb78fa3          	sb	s11,-1(a5)
   151c0:	473a                	lw	a4,140(sp)
   151c2:	76c2                	ld	a3,48(sp)
   151c4:	02d708e3          	beq	a4,a3,159f4 <__gdtoa+0xfb6>
   151c8:	85a2                	mv	a1,s0
   151ca:	4681                	li	a3,0
   151cc:	4629                	li	a2,10
   151ce:	8552                	mv	a0,s4
   151d0:	53d000ef          	jal	15f0c <__multadd>
   151d4:	842a                	mv	s0,a0
   151d6:	aa050ae3          	beqz	a0,14c8a <__gdtoa+0x24c>
   151da:	67a2                	ld	a5,8(sp)
   151dc:	65a2                	ld	a1,8(sp)
   151de:	4681                	li	a3,0
   151e0:	4629                	li	a2,10
   151e2:	8552                	mv	a0,s4
   151e4:	21678e63          	beq	a5,s6,15400 <__gdtoa+0x9c2>
   151e8:	525000ef          	jal	15f0c <__multadd>
   151ec:	e42a                	sd	a0,8(sp)
   151ee:	a8050ee3          	beqz	a0,14c8a <__gdtoa+0x24c>
   151f2:	85da                	mv	a1,s6
   151f4:	4681                	li	a3,0
   151f6:	4629                	li	a2,10
   151f8:	8552                	mv	a0,s4
   151fa:	513000ef          	jal	15f0c <__multadd>
   151fe:	8b2a                	mv	s6,a0
   15200:	a80505e3          	beqz	a0,14c8a <__gdtoa+0x24c>
   15204:	47ba                	lw	a5,140(sp)
   15206:	8d4a                	mv	s10,s2
   15208:	2785                	addiw	a5,a5,1
   1520a:	7482                	ld	s1,32(sp)
   1520c:	8522                	mv	a0,s0
   1520e:	c73e                	sw	a5,140(sp)
   15210:	85a6                	mv	a1,s1
   15212:	21b000ef          	jal	15c2c <__quorem_D2A>
   15216:	65a2                	ld	a1,8(sp)
   15218:	892a                	mv	s2,a0
   1521a:	8522                	mv	a0,s0
   1521c:	420010ef          	jal	1663c <__mcmp>
   15220:	e82a                	sd	a0,16(sp)
   15222:	85a6                	mv	a1,s1
   15224:	865a                	mv	a2,s6
   15226:	8552                	mv	a0,s4
   15228:	44a010ef          	jal	16672 <__mdiff>
   1522c:	85aa                	mv	a1,a0
   1522e:	a4050ee3          	beqz	a0,14c8a <__gdtoa+0x24c>
   15232:	491c                	lw	a5,16(a0)
   15234:	0309031b          	addiw	t1,s2,48
   15238:	8d9a                	mv	s11,t1
   1523a:	f7b1                	bnez	a5,15186 <__gdtoa+0x748>
   1523c:	ec2a                	sd	a0,24(sp)
   1523e:	8522                	mv	a0,s0
   15240:	e09a                	sd	t1,64(sp)
   15242:	3fa010ef          	jal	1663c <__mcmp>
   15246:	65e2                	ld	a1,24(sp)
   15248:	84aa                	mv	s1,a0
   1524a:	8552                	mv	a0,s4
   1524c:	4af000ef          	jal	15efa <_Bfree>
   15250:	0154e7b3          	or	a5,s1,s5
   15254:	2781                	sext.w	a5,a5
   15256:	6306                	ld	t1,64(sp)
   15258:	56079e63          	bnez	a5,157d4 <__gdtoa+0xd96>
   1525c:	000c2703          	lw	a4,0(s8)
   15260:	76e2                	ld	a3,56(sp)
   15262:	8b05                	andi	a4,a4,1
   15264:	8f55                	or	a4,a4,a3
   15266:	f715                	bnez	a4,15192 <__gdtoa+0x754>
   15268:	03900793          	li	a5,57
   1526c:	68a6                	ld	a7,72(sp)
   1526e:	7802                	ld	a6,32(sp)
   15270:	6746                	ld	a4,80(sp)
   15272:	6542                	ld	a0,16(sp)
   15274:	86ea                	mv	a3,s10
   15276:	52f30563          	beq	t1,a5,157a0 <__gdtoa+0xd62>
   1527a:	0aa05ee3          	blez	a0,15b36 <__gdtoa+0x10f8>
   1527e:	0319031b          	addiw	t1,s2,49
   15282:	02000b93          	li	s7,32
   15286:	6e22                	ld	t3,8(sp)
   15288:	00668023          	sb	t1,0(a3)
   1528c:	00168613          	addi	a2,a3,1
   15290:	e45a                	sd	s6,8(sp)
   15292:	85c2                	mv	a1,a6
   15294:	8552                	mv	a0,s4
   15296:	f43a                	sd	a4,40(sp)
   15298:	f032                	sd	a2,32(sp)
   1529a:	ec72                	sd	t3,24(sp)
   1529c:	e846                	sd	a7,16(sp)
   1529e:	45d000ef          	jal	15efa <_Bfree>
   152a2:	67a2                	ld	a5,8(sp)
   152a4:	68c2                	ld	a7,16(sp)
   152a6:	6e62                	ld	t3,24(sp)
   152a8:	7602                	ld	a2,32(sp)
   152aa:	7722                	ld	a4,40(sp)
   152ac:	080780e3          	beqz	a5,15b2c <__gdtoa+0x10ee>
   152b0:	67a2                	ld	a5,8(sp)
   152b2:	40fe06b3          	sub	a3,t3,a5
   152b6:	00d036b3          	snez	a3,a3
   152ba:	01c037b3          	snez	a5,t3
   152be:	8ff5                	and	a5,a5,a3
   152c0:	26079363          	bnez	a5,15526 <__gdtoa+0xae8>
   152c4:	790e                	ld	s2,224(sp)
   152c6:	65a2                	ld	a1,8(sp)
   152c8:	8552                	mv	a0,s4
   152ca:	f03a                	sd	a4,32(sp)
   152cc:	ec32                	sd	a2,24(sp)
   152ce:	e846                	sd	a7,16(sp)
   152d0:	42b000ef          	jal	15efa <_Bfree>
   152d4:	68c2                	ld	a7,16(sp)
   152d6:	6662                	ld	a2,24(sp)
   152d8:	7702                	ld	a4,32(sp)
   152da:	0018881b          	addiw	a6,a7,1
   152de:	b6e9                	j	14ea8 <__gdtoa+0x46a>
   152e0:	004da783          	lw	a5,4(s11)
   152e4:	2785                	addiw	a5,a5,1
   152e6:	e3a7dbe3          	bge	a5,s10,1511c <__gdtoa+0x6de>
   152ea:	67e2                	ld	a5,24(sp)
   152ec:	2f05                	addiw	t5,t5,1
   152ee:	2785                	addiw	a5,a5,1
   152f0:	ec3e                	sd	a5,24(sp)
   152f2:	4785                	li	a5,1
   152f4:	e8be                	sd	a5,80(sp)
   152f6:	b51d                	j	1511c <__gdtoa+0x6de>
   152f8:	3fd5859b          	addiw	a1,a1,1021
   152fc:	4611                	li	a2,4
   152fe:	7f85b493          	sltiu	s1,a1,2040
   15302:	3aca8863          	beq	s5,a2,156b2 <__gdtoa+0xc74>
   15306:	38ea8b63          	beq	s5,a4,1569c <__gdtoa+0xc5e>
   1530a:	4709                	li	a4,2
   1530c:	3aea8163          	beq	s5,a4,156ae <__gdtoa+0xc70>
   15310:	470d                	li	a4,3
   15312:	f482                	sd	zero,104(sp)
   15314:	a0ea8de3          	beq	s5,a4,14d2e <__gdtoa+0x2f0>
   15318:	b175                	j	14fc4 <__gdtoa+0x586>
   1531a:	65c2                	ld	a1,16(sp)
   1531c:	01e03633          	snez	a2,t5
   15320:	00b036b3          	snez	a3,a1
   15324:	8ef1                	and	a3,a3,a2
   15326:	12069f63          	bnez	a3,15464 <__gdtoa+0xa26>
   1532a:	66a6                	ld	a3,72(sp)
   1532c:	ec2e                	sd	a1,24(sp)
   1532e:	14068a63          	beqz	a3,15482 <__gdtoa+0xa44>
   15332:	6626                	ld	a2,72(sp)
   15334:	85a2                	mv	a1,s0
   15336:	8552                	mv	a0,s4
   15338:	ecba                	sd	a4,88(sp)
   1533a:	e0fa                	sd	t5,64(sp)
   1533c:	fc3e                	sd	a5,56(sp)
   1533e:	f876                	sd	t4,48(sp)
   15340:	f446                	sd	a7,40(sp)
   15342:	f072                	sd	t3,32(sp)
   15344:	104010ef          	jal	16448 <__pow5mult>
   15348:	842a                	mv	s0,a0
   1534a:	10050963          	beqz	a0,1545c <__gdtoa+0xa1e>
   1534e:	67e2                	ld	a5,24(sp)
   15350:	6766                	ld	a4,88(sp)
   15352:	6f06                	ld	t5,64(sp)
   15354:	e83e                	sd	a5,16(sp)
   15356:	7ec2                	ld	t4,48(sp)
   15358:	77e2                	ld	a5,56(sp)
   1535a:	78a2                	ld	a7,40(sp)
   1535c:	7e02                	ld	t3,32(sp)
   1535e:	e402                	sd	zero,8(sp)
   15360:	b341                	j	150e0 <__gdtoa+0x6a2>
   15362:	4e81                	li	t4,0
   15364:	ca0fcae3          	bltz	t6,15018 <__gdtoa+0x5da>
   15368:	2118                	fld	fa4,0(a0)
   1536a:	4e81                	li	t4,0
   1536c:	f20806d3          	fmv.d.x	fa3,a6
   15370:	1ae6f7d3          	fdiv.d	fa5,fa3,fa4
   15374:	4785                	li	a5,1
   15376:	c73e                	sw	a5,140(sp)
   15378:	f2000653          	fmv.d.x	fa2,zero
   1537c:	8616                	mv	a2,t0
   1537e:	0018881b          	addiw	a6,a7,1
   15382:	c20797d3          	fcvt.w.d	a5,fa5,rtz
   15386:	d20787d3          	fcvt.d.w	fa5,a5
   1538a:	0307869b          	addiw	a3,a5,48
   1538e:	00d70023          	sb	a3,0(a4)
   15392:	6ae7f7cb          	fnmsub.d	fa5,fa5,fa4,fa3
   15396:	a2c7a6d3          	feq.d	a3,fa5,fa2
   1539a:	b00697e3          	bnez	a3,14ea8 <__gdtoa+0x46a>
   1539e:	1c81b587          	fld	fa1,456(gp) # 1bef0 <__SDATA_BEGIN__+0x48>
   153a2:	a02d                	j	153cc <__gdtoa+0x98e>
   153a4:	12b7f7d3          	fmul.d	fa5,fa5,fa1
   153a8:	c72e                	sw	a1,140(sp)
   153aa:	0605                	addi	a2,a2,1
   153ac:	1ae7f6d3          	fdiv.d	fa3,fa5,fa4
   153b0:	c20697d3          	fcvt.w.d	a5,fa3,rtz
   153b4:	d20786d3          	fcvt.d.w	fa3,a5
   153b8:	0307869b          	addiw	a3,a5,48
   153bc:	fed60fa3          	sb	a3,-1(a2)
   153c0:	7ae6f7cb          	fnmsub.d	fa5,fa3,fa4,fa5
   153c4:	a2c7a6d3          	feq.d	a3,fa5,fa2
   153c8:	ae0690e3          	bnez	a3,14ea8 <__gdtoa+0x46a>
   153cc:	46ba                	lw	a3,140(sp)
   153ce:	0016859b          	addiw	a1,a3,1
   153d2:	fdc699e3          	bne	a3,t3,153a4 <__gdtoa+0x966>
   153d6:	440e8c63          	beqz	t4,1582e <__gdtoa+0xdf0>
   153da:	4785                	li	a5,1
   153dc:	4bc1                	li	s7,16
   153de:	acfe95e3          	bne	t4,a5,14ea8 <__gdtoa+0x46a>
   153e2:	fff64683          	lbu	a3,-1(a2)
   153e6:	85c6                	mv	a1,a7
   153e8:	bc69                	j	14e82 <__gdtoa+0x444>
   153ea:	4581                	li	a1,0
   153ec:	8552                	mv	a0,s4
   153ee:	e43a                	sd	a4,8(sp)
   153f0:	30b000ef          	jal	15efa <_Bfree>
   153f4:	6722                	ld	a4,8(sp)
   153f6:	4160083b          	negw	a6,s6
   153fa:	4bc1                	li	s7,16
   153fc:	863a                	mv	a2,a4
   153fe:	b46d                	j	14ea8 <__gdtoa+0x46a>
   15400:	30d000ef          	jal	15f0c <__multadd>
   15404:	e42a                	sd	a0,8(sp)
   15406:	880502e3          	beqz	a0,14c8a <__gdtoa+0x24c>
   1540a:	8b2a                	mv	s6,a0
   1540c:	bbe5                	j	15204 <__gdtoa+0x7c6>
   1540e:	85a2                	mv	a1,s0
   15410:	8552                	mv	a0,s4
   15412:	e4ba                	sd	a4,72(sp)
   15414:	e0fa                	sd	t5,64(sp)
   15416:	fc76                	sd	t4,56(sp)
   15418:	f842                	sd	a6,48(sp)
   1541a:	f446                	sd	a7,40(sp)
   1541c:	f03e                	sd	a5,32(sp)
   1541e:	ec72                	sd	t3,24(sp)
   15420:	110010ef          	jal	16530 <__lshift>
   15424:	842a                	mv	s0,a0
   15426:	c91d                	beqz	a0,1545c <__gdtoa+0xa1e>
   15428:	46ba                	lw	a3,140(sp)
   1542a:	6726                	ld	a4,72(sp)
   1542c:	6f06                	ld	t5,64(sp)
   1542e:	7ee2                	ld	t4,56(sp)
   15430:	7842                	ld	a6,48(sp)
   15432:	78a2                	ld	a7,40(sp)
   15434:	7782                	ld	a5,32(sp)
   15436:	6e62                	ld	t3,24(sp)
   15438:	b9f5                	j	15134 <__gdtoa+0x6f6>
   1543a:	85c2                	mv	a1,a6
   1543c:	8552                	mv	a0,s4
   1543e:	fc3a                	sd	a4,56(sp)
   15440:	f876                	sd	t4,48(sp)
   15442:	f446                	sd	a7,40(sp)
   15444:	f03e                	sd	a5,32(sp)
   15446:	ec72                	sd	t3,24(sp)
   15448:	0e8010ef          	jal	16530 <__lshift>
   1544c:	6e62                	ld	t3,24(sp)
   1544e:	7782                	ld	a5,32(sp)
   15450:	78a2                	ld	a7,40(sp)
   15452:	7ec2                	ld	t4,48(sp)
   15454:	7762                	ld	a4,56(sp)
   15456:	882a                	mv	a6,a0
   15458:	ce0512e3          	bnez	a0,1513c <__gdtoa+0x6fe>
   1545c:	4701                	li	a4,0
   1545e:	74ae                	ld	s1,232(sp)
   15460:	831ff06f          	j	14c90 <__gdtoa+0x252>
   15464:	6642                	ld	a2,16(sp)
   15466:	86b2                	mv	a3,a2
   15468:	00cf5363          	bge	t5,a2,1546e <__gdtoa+0xa30>
   1546c:	86fa                	mv	a3,t5
   1546e:	6642                	ld	a2,16(sp)
   15470:	c736                	sw	a3,140(sp)
   15472:	40df0f3b          	subw	t5,t5,a3
   15476:	9e15                	subw	a2,a2,a3
   15478:	66a6                	ld	a3,72(sp)
   1547a:	ec32                	sd	a2,24(sp)
   1547c:	ea069be3          	bnez	a3,15332 <__gdtoa+0x8f4>
   15480:	e832                	sd	a2,16(sp)
   15482:	e402                	sd	zero,8(sp)
   15484:	b9b1                	j	150e0 <__gdtoa+0x6a2>
   15486:	65a6                	ld	a1,72(sp)
   15488:	fffe069b          	addiw	a3,t3,-1
   1548c:	8636                	mv	a2,a3
   1548e:	22d5ca63          	blt	a1,a3,156c2 <__gdtoa+0xc84>
   15492:	40d584bb          	subw	s1,a1,a3
   15496:	640e5463          	bgez	t3,15ade <__gdtoa+0x10a0>
   1549a:	66c2                	ld	a3,16(sp)
   1549c:	c702                	sw	zero,140(sp)
   1549e:	ec36                	sd	a3,24(sp)
   154a0:	41c686bb          	subw	a3,a3,t3
   154a4:	e836                	sd	a3,16(sp)
   154a6:	be6d                	j	15060 <__gdtoa+0x622>
   154a8:	85aa                	mv	a1,a0
   154aa:	8636                	mv	a2,a3
   154ac:	8552                	mv	a0,s4
   154ae:	79b000ef          	jal	16448 <__pow5mult>
   154b2:	882a                	mv	a6,a0
   154b4:	d545                	beqz	a0,1545c <__gdtoa+0xa1e>
   154b6:	77e2                	ld	a5,56(sp)
   154b8:	7e02                	ld	t3,32(sp)
   154ba:	78a2                	ld	a7,40(sp)
   154bc:	17fd                	addi	a5,a5,-1
   154be:	0017b693          	seqz	a3,a5
   154c2:	002aa793          	slti	a5,s5,2
   154c6:	8ff5                	and	a5,a5,a3
   154c8:	7ec2                	ld	t4,48(sp)
   154ca:	6f06                	ld	t5,64(sp)
   154cc:	6726                	ld	a4,72(sp)
   154ce:	e79d                	bnez	a5,154fc <__gdtoa+0xabe>
   154d0:	e882                	sd	zero,80(sp)
   154d2:	01482783          	lw	a5,20(a6)
   154d6:	e4ba                	sd	a4,72(sp)
   154d8:	e0fa                	sd	t5,64(sp)
   154da:	37fd                	addiw	a5,a5,-1
   154dc:	078a                	slli	a5,a5,0x2
   154de:	97c2                	add	a5,a5,a6
   154e0:	4f88                	lw	a0,24(a5)
   154e2:	fc76                	sd	t4,56(sp)
   154e4:	f846                	sd	a7,48(sp)
   154e6:	f472                	sd	t3,40(sp)
   154e8:	f042                	sd	a6,32(sp)
   154ea:	3f7000ef          	jal	160e0 <__hi0bits>
   154ee:	6726                	ld	a4,72(sp)
   154f0:	6f06                	ld	t5,64(sp)
   154f2:	7ee2                	ld	t4,56(sp)
   154f4:	78c2                	ld	a7,48(sp)
   154f6:	7e22                	ld	t3,40(sp)
   154f8:	7802                	ld	a6,32(sp)
   154fa:	b115                	j	1511e <__gdtoa+0x6e0>
   154fc:	004da783          	lw	a5,4(s11)
   15500:	2785                	addiw	a5,a5,1
   15502:	fda7d7e3          	bge	a5,s10,154d0 <__gdtoa+0xa92>
   15506:	67e2                	ld	a5,24(sp)
   15508:	2f05                	addiw	t5,t5,1
   1550a:	2785                	addiw	a5,a5,1
   1550c:	ec3e                	sd	a5,24(sp)
   1550e:	4785                	li	a5,1
   15510:	e8be                	sd	a5,80(sp)
   15512:	b7c1                	j	154d2 <__gdtoa+0xa94>
   15514:	4705                	li	a4,1
   15516:	9f11                	subw	a4,a4,a2
   15518:	e83a                	sd	a4,16(sp)
   1551a:	f082                	sd	zero,96(sp)
   1551c:	e8c6                	sd	a7,80(sp)
   1551e:	8f46                	mv	t5,a7
   15520:	e482                	sd	zero,72(sp)
   15522:	fe4ff06f          	j	14d06 <__gdtoa+0x2c8>
   15526:	85f2                	mv	a1,t3
   15528:	8552                	mv	a0,s4
   1552a:	f03a                	sd	a4,32(sp)
   1552c:	ec32                	sd	a2,24(sp)
   1552e:	e846                	sd	a7,16(sp)
   15530:	1cb000ef          	jal	15efa <_Bfree>
   15534:	7702                	ld	a4,32(sp)
   15536:	6662                	ld	a2,24(sp)
   15538:	68c2                	ld	a7,16(sp)
   1553a:	790e                	ld	s2,224(sp)
   1553c:	b369                	j	152c6 <__gdtoa+0x888>
   1553e:	4685                	li	a3,1
   15540:	f556c3e3          	blt	a3,s5,15486 <__gdtoa+0xa48>
   15544:	66c2                	ld	a3,16(sp)
   15546:	64a6                	ld	s1,72(sp)
   15548:	01e58f3b          	addw	t5,a1,t5
   1554c:	9ead                	addw	a3,a3,a1
   1554e:	ec36                	sd	a3,24(sp)
   15550:	be01                	j	15060 <__gdtoa+0x622>
   15552:	85c2                	mv	a1,a6
   15554:	8522                	mv	a0,s0
   15556:	e0ba                	sd	a4,64(sp)
   15558:	fc76                	sd	t4,56(sp)
   1555a:	f846                	sd	a7,48(sp)
   1555c:	f43e                	sd	a5,40(sp)
   1555e:	f072                	sd	t3,32(sp)
   15560:	ec42                	sd	a6,24(sp)
   15562:	0da010ef          	jal	1663c <__mcmp>
   15566:	6862                	ld	a6,24(sp)
   15568:	7e02                	ld	t3,32(sp)
   1556a:	77a2                	ld	a5,40(sp)
   1556c:	78c2                	ld	a7,48(sp)
   1556e:	7ee2                	ld	t4,56(sp)
   15570:	6706                	ld	a4,64(sp)
   15572:	bc0558e3          	bgez	a0,15142 <__gdtoa+0x704>
   15576:	85a2                	mv	a1,s0
   15578:	4681                	li	a3,0
   1557a:	4629                	li	a2,10
   1557c:	8552                	mv	a0,s4
   1557e:	fc3a                	sd	a4,56(sp)
   15580:	f876                	sd	t4,48(sp)
   15582:	f442                	sd	a6,40(sp)
   15584:	f046                	sd	a7,32(sp)
   15586:	ec3e                	sd	a5,24(sp)
   15588:	185000ef          	jal	15f0c <__multadd>
   1558c:	842a                	mv	s0,a0
   1558e:	ec0507e3          	beqz	a0,1545c <__gdtoa+0xa1e>
   15592:	7882                	ld	a7,32(sp)
   15594:	76a6                	ld	a3,104(sp)
   15596:	7822                	ld	a6,40(sp)
   15598:	7ec2                	ld	t4,48(sp)
   1559a:	7762                	ld	a4,56(sp)
   1559c:	38fd                	addiw	a7,a7,-1
   1559e:	50069963          	bnez	a3,15ab0 <__gdtoa+0x1072>
   155a2:	7e46                	ld	t3,112(sp)
   155a4:	4689                	li	a3,2
   155a6:	0156a6b3          	slt	a3,a3,s5
   155aa:	001e2793          	slti	a5,t3,1
   155ae:	8ff5                	and	a5,a5,a3
   155b0:	e3d9                	bnez	a5,15636 <__gdtoa+0xbf8>
   155b2:	f1ca                	sd	s2,224(sp)
   155b4:	4685                	li	a3,1
   155b6:	8af2                	mv	s5,t3
   155b8:	8b46                	mv	s6,a7
   155ba:	8942                	mv	s2,a6
   155bc:	84ba                	mv	s1,a4
   155be:	8bf6                	mv	s7,t4
   155c0:	8c3a                	mv	s8,a4
   155c2:	a811                	j	155d6 <__gdtoa+0xb98>
   155c4:	85a2                	mv	a1,s0
   155c6:	8552                	mv	a0,s4
   155c8:	145000ef          	jal	15f0c <__multadd>
   155cc:	842a                	mv	s0,a0
   155ce:	ea050e63          	beqz	a0,14c8a <__gdtoa+0x24c>
   155d2:	46ba                	lw	a3,140(sp)
   155d4:	2685                	addiw	a3,a3,1
   155d6:	85ca                	mv	a1,s2
   155d8:	8522                	mv	a0,s0
   155da:	c736                	sw	a3,140(sp)
   155dc:	650000ef          	jal	15c2c <__quorem_D2A>
   155e0:	00148793          	addi	a5,s1,1
   155e4:	0305031b          	addiw	t1,a0,48
   155e8:	fe678fa3          	sb	t1,-1(a5)
   155ec:	84be                	mv	s1,a5
   155ee:	47ba                	lw	a5,140(sp)
   155f0:	4681                	li	a3,0
   155f2:	4629                	li	a2,10
   155f4:	fd57c8e3          	blt	a5,s5,155c4 <__gdtoa+0xb86>
   155f8:	88da                	mv	a7,s6
   155fa:	884a                	mv	a6,s2
   155fc:	87a6                	mv	a5,s1
   155fe:	8ede                	mv	t4,s7
   15600:	8762                	mv	a4,s8
   15602:	4e01                	li	t3,0
   15604:	2e0e8863          	beqz	t4,158f4 <__gdtoa+0xeb6>
   15608:	4689                	li	a3,2
   1560a:	32de8363          	beq	t4,a3,15930 <__gdtoa+0xef2>
   1560e:	4850                	lw	a2,20(s0)
   15610:	4685                	li	a3,1
   15612:	1ac6c063          	blt	a3,a2,157b2 <__gdtoa+0xd74>
   15616:	4c14                	lw	a3,24(s0)
   15618:	18069d63          	bnez	a3,157b2 <__gdtoa+0xd74>
   1561c:	00d036b3          	snez	a3,a3
   15620:	00469b9b          	slliw	s7,a3,0x4
   15624:	03000593          	li	a1,48
   15628:	863e                	mv	a2,a5
   1562a:	fff7c683          	lbu	a3,-1(a5)
   1562e:	17fd                	addi	a5,a5,-1
   15630:	feb68ce3          	beq	a3,a1,15628 <__gdtoa+0xbea>
   15634:	b9b9                	j	15292 <__gdtoa+0x854>
   15636:	7e46                	ld	t3,112(sp)
   15638:	85c2                	mv	a1,a6
   1563a:	4681                	li	a3,0
   1563c:	4615                	li	a2,5
   1563e:	8552                	mv	a0,s4
   15640:	ec3a                	sd	a4,24(sp)
   15642:	f046                	sd	a7,32(sp)
   15644:	e872                	sd	t3,16(sp)
   15646:	0c7000ef          	jal	15f0c <__multadd>
   1564a:	85aa                	mv	a1,a0
   1564c:	e00508e3          	beqz	a0,1545c <__gdtoa+0xa1e>
   15650:	6e42                	ld	t3,16(sp)
   15652:	6762                	ld	a4,24(sp)
   15654:	060e1263          	bnez	t3,156b8 <__gdtoa+0xc7a>
   15658:	e82a                	sd	a0,16(sp)
   1565a:	8522                	mv	a0,s0
   1565c:	7e1000ef          	jal	1663c <__mcmp>
   15660:	65c2                	ld	a1,16(sp)
   15662:	6762                	ld	a4,24(sp)
   15664:	7882                	ld	a7,32(sp)
   15666:	04a05963          	blez	a0,156b8 <__gdtoa+0xc7a>
   1566a:	03100793          	li	a5,49
   1566e:	00f70023          	sb	a5,0(a4)
   15672:	2885                	addiw	a7,a7,1
   15674:	00170613          	addi	a2,a4,1
   15678:	02000b93          	li	s7,32
   1567c:	8552                	mv	a0,s4
   1567e:	f03a                	sd	a4,32(sp)
   15680:	ec32                	sd	a2,24(sp)
   15682:	e846                	sd	a7,16(sp)
   15684:	077000ef          	jal	15efa <_Bfree>
   15688:	68c2                	ld	a7,16(sp)
   1568a:	67a2                	ld	a5,8(sp)
   1568c:	6662                	ld	a2,24(sp)
   1568e:	7702                	ld	a4,32(sp)
   15690:	0018881b          	addiw	a6,a7,1
   15694:	c20799e3          	bnez	a5,152c6 <__gdtoa+0x888>
   15698:	811ff06f          	j	14ea8 <__gdtoa+0x46a>
   1569c:	4705                	li	a4,1
   1569e:	f4ba                	sd	a4,104(sp)
   156a0:	e8eff06f          	j	14d2e <__gdtoa+0x2f0>
   156a4:	4705                	li	a4,1
   156a6:	4481                	li	s1,0
   156a8:	f4ba                	sd	a4,104(sp)
   156aa:	e84ff06f          	j	14d2e <__gdtoa+0x2f0>
   156ae:	f482                	sd	zero,104(sp)
   156b0:	b2b1                	j	14ffc <__gdtoa+0x5be>
   156b2:	4705                	li	a4,1
   156b4:	f4ba                	sd	a4,104(sp)
   156b6:	b299                	j	14ffc <__gdtoa+0x5be>
   156b8:	fffb4893          	not	a7,s6
   156bc:	863a                	mv	a2,a4
   156be:	4bc1                	li	s7,16
   156c0:	bf75                	j	1567c <__gdtoa+0xc3e>
   156c2:	66a6                	ld	a3,72(sp)
   156c4:	65c6                	ld	a1,80(sp)
   156c6:	c772                	sw	t3,140(sp)
   156c8:	40d606bb          	subw	a3,a2,a3
   156cc:	9ead                	addw	a3,a3,a1
   156ce:	e8b6                	sd	a3,80(sp)
   156d0:	66c2                	ld	a3,16(sp)
   156d2:	01ee0f3b          	addw	t5,t3,t5
   156d6:	e4b2                	sd	a2,72(sp)
   156d8:	01c686bb          	addw	a3,a3,t3
   156dc:	ec36                	sd	a3,24(sp)
   156de:	4481                	li	s1,0
   156e0:	b241                	j	15060 <__gdtoa+0x622>
   156e2:	65a2                	ld	a1,8(sp)
   156e4:	8626                	mv	a2,s1
   156e6:	8552                	mv	a0,s4
   156e8:	f1ca                	sd	s2,224(sp)
   156ea:	ecba                	sd	a4,88(sp)
   156ec:	e0fa                	sd	t5,64(sp)
   156ee:	fc3e                	sd	a5,56(sp)
   156f0:	f876                	sd	t4,48(sp)
   156f2:	f446                	sd	a7,40(sp)
   156f4:	f072                	sd	t3,32(sp)
   156f6:	553000ef          	jal	16448 <__pow5mult>
   156fa:	e42a                	sd	a0,8(sp)
   156fc:	d8050763          	beqz	a0,14c8a <__gdtoa+0x24c>
   15700:	85aa                	mv	a1,a0
   15702:	8622                	mv	a2,s0
   15704:	8552                	mv	a0,s4
   15706:	377000ef          	jal	1627c <__multiply>
   1570a:	d8050063          	beqz	a0,14c8a <__gdtoa+0x24c>
   1570e:	85a2                	mv	a1,s0
   15710:	fcaa                	sd	a0,120(sp)
   15712:	8552                	mv	a0,s4
   15714:	7e6000ef          	jal	15efa <_Bfree>
   15718:	67a6                	ld	a5,72(sp)
   1571a:	7466                	ld	s0,120(sp)
   1571c:	7e02                	ld	t3,32(sp)
   1571e:	9f85                	subw	a5,a5,s1
   15720:	e4be                	sd	a5,72(sp)
   15722:	86be                	mv	a3,a5
   15724:	78a2                	ld	a7,40(sp)
   15726:	7ec2                	ld	t4,48(sp)
   15728:	77e2                	ld	a5,56(sp)
   1572a:	6f06                	ld	t5,64(sp)
   1572c:	6766                	ld	a4,88(sp)
   1572e:	790e                	ld	s2,224(sp)
   15730:	9a0688e3          	beqz	a3,150e0 <__gdtoa+0x6a2>
   15734:	b251                	j	150b8 <__gdtoa+0x67a>
   15736:	f2030753          	fmv.d.x	fa4,t1
   1573a:	863a                	mv	a2,a4
   1573c:	12e675d3          	fmul.d	fa1,fa2,fa4
   15740:	4805                	li	a6,1
   15742:	1c81b707          	fld	fa4,456(gp) # 1bef0 <__SDATA_BEGIN__+0x48>
   15746:	a021                	j	1574e <__gdtoa+0xd10>
   15748:	12e7f7d3          	fmul.d	fa5,fa5,fa4
   1574c:	2805                	addiw	a6,a6,1
   1574e:	c742                	sw	a6,140(sp)
   15750:	c2079853          	fcvt.w.d	a6,fa5,rtz
   15754:	0605                	addi	a2,a2,1
   15756:	0308069b          	addiw	a3,a6,48
   1575a:	0ff6f693          	zext.b	a3,a3
   1575e:	00080663          	beqz	a6,1576a <__gdtoa+0xd2c>
   15762:	d2080653          	fcvt.d.w	fa2,a6
   15766:	0ac7f7d3          	fsub.d	fa5,fa5,fa2
   1576a:	fed60fa3          	sb	a3,-1(a2)
   1576e:	483a                	lw	a6,140(sp)
   15770:	fdd81ce3          	bne	a6,t4,15748 <__gdtoa+0xd0a>
   15774:	1e01b707          	fld	fa4,480(gp) # 1bf08 <__SDATA_BEGIN__+0x60>
   15778:	02e5f653          	fadd.d	fa2,fa1,fa4
   1577c:	a2f61853          	flt.d	a6,fa2,fa5
   15780:	f0081163          	bnez	a6,14e82 <__gdtoa+0x444>
   15784:	0ab77753          	fsub.d	fa4,fa4,fa1
   15788:	a2e796d3          	flt.d	a3,fa5,fa4
   1578c:	24069a63          	bnez	a3,159e0 <__gdtoa+0xfa2>
   15790:	4e81                	li	t4,0
   15792:	b80fc4e3          	bltz	t6,1531a <__gdtoa+0x8dc>
   15796:	2118                	fld	fa4,0(a0)
   15798:	4e81                	li	t4,0
   1579a:	00170293          	addi	t0,a4,1
   1579e:	bec9                	j	15370 <__gdtoa+0x932>
   157a0:	00168613          	addi	a2,a3,1
   157a4:	03900593          	li	a1,57
   157a8:	6e22                	ld	t3,8(sp)
   157aa:	87b2                	mv	a5,a2
   157ac:	e45a                	sd	s6,8(sp)
   157ae:	00b68023          	sb	a1,0(a3)
   157b2:	03900593          	li	a1,57
   157b6:	a019                	j	157bc <__gdtoa+0xd7e>
   157b8:	18f70363          	beq	a4,a5,1593e <__gdtoa+0xf00>
   157bc:	fff7c683          	lbu	a3,-1(a5)
   157c0:	863e                	mv	a2,a5
   157c2:	17fd                	addi	a5,a5,-1
   157c4:	feb68ae3          	beq	a3,a1,157b8 <__gdtoa+0xd7a>
   157c8:	2685                	addiw	a3,a3,1
   157ca:	00d78023          	sb	a3,0(a5)
   157ce:	02000b93          	li	s7,32
   157d2:	b4c1                	j	15292 <__gdtoa+0x854>
   157d4:	87a6                	mv	a5,s1
   157d6:	ba75                	j	15192 <__gdtoa+0x754>
   157d8:	65a2                	ld	a1,8(sp)
   157da:	8552                	mv	a0,s4
   157dc:	f83a                	sd	a4,48(sp)
   157de:	f476                	sd	t4,40(sp)
   157e0:	f042                	sd	a6,32(sp)
   157e2:	ec46                	sd	a7,24(sp)
   157e4:	e872                	sd	t3,16(sp)
   157e6:	54b000ef          	jal	16530 <__lshift>
   157ea:	e42a                	sd	a0,8(sp)
   157ec:	6e42                	ld	t3,16(sp)
   157ee:	68e2                	ld	a7,24(sp)
   157f0:	7802                	ld	a6,32(sp)
   157f2:	7ea2                	ld	t4,40(sp)
   157f4:	7742                	ld	a4,48(sp)
   157f6:	960516e3          	bnez	a0,15162 <__gdtoa+0x724>
   157fa:	4701                	li	a4,0
   157fc:	b18d                	j	1545e <__gdtoa+0xa20>
   157fe:	03100793          	li	a5,49
   15802:	00170613          	addi	a2,a4,1
   15806:	00f70023          	sb	a5,0(a4)
   1580a:	4581                	li	a1,0
   1580c:	8552                	mv	a0,s4
   1580e:	e83a                	sd	a4,16(sp)
   15810:	e432                	sd	a2,8(sp)
   15812:	6e8000ef          	jal	15efa <_Bfree>
   15816:	6622                	ld	a2,8(sp)
   15818:	6742                	ld	a4,16(sp)
   1581a:	4809                	li	a6,2
   1581c:	02000b93          	li	s7,32
   15820:	e88ff06f          	j	14ea8 <__gdtoa+0x46a>
   15824:	2585                	addiw	a1,a1,1
   15826:	03100693          	li	a3,49
   1582a:	e72ff06f          	j	14e9c <__gdtoa+0x45e>
   1582e:	02f7f7d3          	fadd.d	fa5,fa5,fa5
   15832:	fff64683          	lbu	a3,-1(a2)
   15836:	a2f715d3          	flt.d	a1,fa4,fa5
   1583a:	e9d5                	bnez	a1,158ee <__gdtoa+0xeb0>
   1583c:	a2e7a5d3          	feq.d	a1,fa5,fa4
   15840:	c199                	beqz	a1,15846 <__gdtoa+0xe08>
   15842:	8b85                	andi	a5,a5,1
   15844:	e7cd                	bnez	a5,158ee <__gdtoa+0xeb0>
   15846:	87b2                	mv	a5,a2
   15848:	85c6                	mv	a1,a7
   1584a:	4bc1                	li	s7,16
   1584c:	03000513          	li	a0,48
   15850:	fff7c683          	lbu	a3,-1(a5)
   15854:	863e                	mv	a2,a5
   15856:	17fd                	addi	a5,a5,-1
   15858:	fea68ce3          	beq	a3,a0,15850 <__gdtoa+0xe12>
   1585c:	0015881b          	addiw	a6,a1,1
   15860:	e48ff06f          	j	14ea8 <__gdtoa+0x46a>
   15864:	008b2583          	lw	a1,8(s6)
   15868:	8552                	mv	a0,s4
   1586a:	fc3a                	sd	a4,56(sp)
   1586c:	f876                	sd	t4,48(sp)
   1586e:	f442                	sd	a6,40(sp)
   15870:	f046                	sd	a7,32(sp)
   15872:	ec72                	sd	t3,24(sp)
   15874:	616000ef          	jal	15e8a <_Balloc>
   15878:	87aa                	mv	a5,a0
   1587a:	be0501e3          	beqz	a0,1545c <__gdtoa+0xa1e>
   1587e:	014b2603          	lw	a2,20(s6)
   15882:	010b0593          	addi	a1,s6,16
   15886:	0541                	addi	a0,a0,16
   15888:	0609                	addi	a2,a2,2
   1588a:	060a                	slli	a2,a2,0x2
   1588c:	e83e                	sd	a5,16(sp)
   1588e:	bedfe0ef          	jal	1447a <memcpy>
   15892:	65c2                	ld	a1,16(sp)
   15894:	8552                	mv	a0,s4
   15896:	4605                	li	a2,1
   15898:	499000ef          	jal	16530 <__lshift>
   1589c:	6e62                	ld	t3,24(sp)
   1589e:	7882                	ld	a7,32(sp)
   158a0:	7822                	ld	a6,40(sp)
   158a2:	7ec2                	ld	t4,48(sp)
   158a4:	7762                	ld	a4,56(sp)
   158a6:	8b2a                	mv	s6,a0
   158a8:	8c0511e3          	bnez	a0,1516a <__gdtoa+0x72c>
   158ac:	4701                	li	a4,0
   158ae:	be45                	j	1545e <__gdtoa+0xa20>
   158b0:	7ec6                	ld	t4,112(sp)
   158b2:	1fd05763          	blez	t4,15aa0 <__gdtoa+0x1062>
   158b6:	1c81b787          	fld	fa5,456(gp) # 1bef0 <__SDATA_BEGIN__+0x48>
   158ba:	1d01b707          	fld	fa4,464(gp) # 1bef8 <__SDATA_BEGIN__+0x50>
   158be:	12f6f7d3          	fmul.d	fa5,fa3,fa5
   158c2:	a43a                	fsd	fa4,8(sp)
   158c4:	2622                	fld	fa2,8(sp)
   158c6:	1c01b707          	fld	fa4,448(gp) # 1bee8 <__SDATA_BEGIN__+0x40>
   158ca:	fcc00537          	lui	a0,0xfcc00
   158ce:	55fd                	li	a1,-1
   158d0:	72c7f743          	fmadd.d	fa4,fa5,fa2,fa4
   158d4:	e2070653          	fmv.x.d	a2,fa4
   158d8:	02061313          	slli	t1,a2,0x20
   158dc:	9201                	srli	a2,a2,0x20
   158de:	9e29                	addw	a2,a2,a0
   158e0:	02035313          	srli	t1,t1,0x20
   158e4:	1602                	slli	a2,a2,0x20
   158e6:	00c36333          	or	t1,t1,a2
   158ea:	d06ff06f          	j	14df0 <__gdtoa+0x3b2>
   158ee:	85c6                	mv	a1,a7
   158f0:	d92ff06f          	j	14e82 <__gdtoa+0x444>
   158f4:	85a2                	mv	a1,s0
   158f6:	4605                	li	a2,1
   158f8:	8552                	mv	a0,s4
   158fa:	fc3a                	sd	a4,56(sp)
   158fc:	f83e                	sd	a5,48(sp)
   158fe:	e842                	sd	a6,16(sp)
   15900:	f472                	sd	t3,40(sp)
   15902:	f046                	sd	a7,32(sp)
   15904:	ec1a                	sd	t1,24(sp)
   15906:	42b000ef          	jal	16530 <__lshift>
   1590a:	842a                	mv	s0,a0
   1590c:	b6050f63          	beqz	a0,14c8a <__gdtoa+0x24c>
   15910:	65c2                	ld	a1,16(sp)
   15912:	52b000ef          	jal	1663c <__mcmp>
   15916:	6842                	ld	a6,16(sp)
   15918:	7882                	ld	a7,32(sp)
   1591a:	7e22                	ld	t3,40(sp)
   1591c:	77c2                	ld	a5,48(sp)
   1591e:	7762                	ld	a4,56(sp)
   15920:	e8a049e3          	bgtz	a0,157b2 <__gdtoa+0xd74>
   15924:	e511                	bnez	a0,15930 <__gdtoa+0xef2>
   15926:	6362                	ld	t1,24(sp)
   15928:	00137313          	andi	t1,t1,1
   1592c:	e80313e3          	bnez	t1,157b2 <__gdtoa+0xd74>
   15930:	4850                	lw	a2,20(s0)
   15932:	4685                	li	a3,1
   15934:	4bc1                	li	s7,16
   15936:	cec6c7e3          	blt	a3,a2,15624 <__gdtoa+0xbe6>
   1593a:	4c14                	lw	a3,24(s0)
   1593c:	b1c5                	j	1561c <__gdtoa+0xbde>
   1593e:	03100793          	li	a5,49
   15942:	2885                	addiw	a7,a7,1
   15944:	00f70023          	sb	a5,0(a4)
   15948:	02000b93          	li	s7,32
   1594c:	b299                	j	15292 <__gdtoa+0x854>
   1594e:	f2000753          	fmv.d.x	fa4,zero
   15952:	0015881b          	addiw	a6,a1,1
   15956:	a2e7a7d3          	feq.d	a5,fa5,fa4
   1595a:	0017b793          	seqz	a5,a5
   1595e:	00479b9b          	slliw	s7,a5,0x4
   15962:	d46ff06f          	j	14ea8 <__gdtoa+0x46a>
   15966:	7ee2                	ld	t4,56(sp)
   15968:	68a6                	ld	a7,72(sp)
   1596a:	7802                	ld	a6,32(sp)
   1596c:	6746                	ld	a4,80(sp)
   1596e:	86ea                	mv	a3,s10
   15970:	0a0e8c63          	beqz	t4,15a28 <__gdtoa+0xfea>
   15974:	484c                	lw	a1,20(s0)
   15976:	4605                	li	a2,1
   15978:	16b65c63          	bge	a2,a1,15af0 <__gdtoa+0x10b2>
   1597c:	4789                	li	a5,2
   1597e:	18fe8063          	beq	t4,a5,15afe <__gdtoa+0x10c0>
   15982:	8aa2                	mv	s5,s0
   15984:	8c46                	mv	s8,a7
   15986:	8bc2                	mv	s7,a6
   15988:	8436                	mv	s0,a3
   1598a:	8d3a                	mv	s10,a4
   1598c:	a821                	j	159a4 <__gdtoa+0xf66>
   1598e:	57e000ef          	jal	15f0c <__multadd>
   15992:	85de                	mv	a1,s7
   15994:	8aaa                	mv	s5,a0
   15996:	0405                	addi	s0,s0,1
   15998:	ae050963          	beqz	a0,14c8a <__gdtoa+0x24c>
   1599c:	290000ef          	jal	15c2c <__quorem_D2A>
   159a0:	0305031b          	addiw	t1,a0,48 # fffffffffcc00030 <__BSS_END__+0xfffffffffcbe3b08>
   159a4:	85da                	mv	a1,s6
   159a6:	855e                	mv	a0,s7
   159a8:	e81a                	sd	t1,16(sp)
   159aa:	493000ef          	jal	1663c <__mcmp>
   159ae:	6342                	ld	t1,16(sp)
   159b0:	4681                	li	a3,0
   159b2:	4629                	li	a2,10
   159b4:	14a05e63          	blez	a0,15b10 <__gdtoa+0x10d2>
   159b8:	85da                	mv	a1,s6
   159ba:	00640023          	sb	t1,0(s0)
   159be:	8552                	mv	a0,s4
   159c0:	54c000ef          	jal	15f0c <__multadd>
   159c4:	87aa                	mv	a5,a0
   159c6:	84da                	mv	s1,s6
   159c8:	4681                	li	a3,0
   159ca:	8b2a                	mv	s6,a0
   159cc:	4629                	li	a2,10
   159ce:	85d6                	mv	a1,s5
   159d0:	8552                	mv	a0,s4
   159d2:	aa078c63          	beqz	a5,14c8a <__gdtoa+0x24c>
   159d6:	67a2                	ld	a5,8(sp)
   159d8:	fa979be3          	bne	a5,s1,1598e <__gdtoa+0xf50>
   159dc:	e45a                	sd	s6,8(sp)
   159de:	bf45                	j	1598e <__gdtoa+0xf50>
   159e0:	f2000753          	fmv.d.x	fa4,zero
   159e4:	87b2                	mv	a5,a2
   159e6:	a2e7a6d3          	feq.d	a3,fa5,fa4
   159ea:	0016b693          	seqz	a3,a3
   159ee:	00469b9b          	slliw	s7,a3,0x4
   159f2:	bda9                	j	1584c <__gdtoa+0xe0e>
   159f4:	6e22                	ld	t3,8(sp)
   159f6:	68a6                	ld	a7,72(sp)
   159f8:	7802                	ld	a6,32(sp)
   159fa:	7ee2                	ld	t4,56(sp)
   159fc:	6746                	ld	a4,80(sp)
   159fe:	e45a                	sd	s6,8(sp)
   15a00:	b111                	j	15604 <__gdtoa+0xbc6>
   15a02:	863e                	mv	a2,a5
   15a04:	03900793          	li	a5,57
   15a08:	68a6                	ld	a7,72(sp)
   15a0a:	7802                	ld	a6,32(sp)
   15a0c:	6746                	ld	a4,80(sp)
   15a0e:	86ea                	mv	a3,s10
   15a10:	d8fd8ae3          	beq	s11,a5,157a4 <__gdtoa+0xd66>
   15a14:	001d879b          	addiw	a5,s11,1
   15a18:	6e22                	ld	t3,8(sp)
   15a1a:	00fd0023          	sb	a5,0(s10)
   15a1e:	e45a                	sd	s6,8(sp)
   15a20:	02000b93          	li	s7,32
   15a24:	86fff06f          	j	15292 <__gdtoa+0x854>
   15a28:	04f05063          	blez	a5,15a68 <__gdtoa+0x102a>
   15a2c:	85a2                	mv	a1,s0
   15a2e:	4605                	li	a2,1
   15a30:	8552                	mv	a0,s4
   15a32:	f83a                	sd	a4,48(sp)
   15a34:	f436                	sd	a3,40(sp)
   15a36:	e842                	sd	a6,16(sp)
   15a38:	f046                	sd	a7,32(sp)
   15a3a:	ec1a                	sd	t1,24(sp)
   15a3c:	2f5000ef          	jal	16530 <__lshift>
   15a40:	842a                	mv	s0,a0
   15a42:	a4050463          	beqz	a0,14c8a <__gdtoa+0x24c>
   15a46:	65c2                	ld	a1,16(sp)
   15a48:	3f5000ef          	jal	1663c <__mcmp>
   15a4c:	6842                	ld	a6,16(sp)
   15a4e:	7882                	ld	a7,32(sp)
   15a50:	76a2                	ld	a3,40(sp)
   15a52:	7742                	ld	a4,48(sp)
   15a54:	0aa05863          	blez	a0,15b04 <__gdtoa+0x10c6>
   15a58:	03900793          	li	a5,57
   15a5c:	d4fd82e3          	beq	s11,a5,157a0 <__gdtoa+0xd62>
   15a60:	0319031b          	addiw	t1,s2,49
   15a64:	02000e93          	li	t4,32
   15a68:	4850                	lw	a2,20(s0)
   15a6a:	4785                	li	a5,1
   15a6c:	4bc1                	li	s7,16
   15a6e:	80c7cce3          	blt	a5,a2,15286 <__gdtoa+0x848>
   15a72:	4c1c                	lw	a5,24(s0)
   15a74:	800799e3          	bnez	a5,15286 <__gdtoa+0x848>
   15a78:	8bf6                	mv	s7,t4
   15a7a:	80dff06f          	j	15286 <__gdtoa+0x848>
   15a7e:	65a6                	ld	a1,72(sp)
   15a80:	fffe069b          	addiw	a3,t3,-1
   15a84:	8636                	mv	a2,a3
   15a86:	c2d5cee3          	blt	a1,a3,156c2 <__gdtoa+0xc84>
   15a8a:	40d584bb          	subw	s1,a1,a3
   15a8e:	66c2                	ld	a3,16(sp)
   15a90:	01ee0f3b          	addw	t5,t3,t5
   15a94:	c772                	sw	t3,140(sp)
   15a96:	01c686bb          	addw	a3,a3,t3
   15a9a:	ec36                	sd	a3,24(sp)
   15a9c:	dc4ff06f          	j	15060 <__gdtoa+0x622>
   15aa0:	d60fc863          	bltz	t6,15010 <__gdtoa+0x5d2>
   15aa4:	6569                	lui	a0,0x1a
   15aa6:	f0850513          	addi	a0,a0,-248 # 19f08 <__mprec_tens>
   15aaa:	00170293          	addi	t0,a4,1
   15aae:	b86d                	j	15368 <__gdtoa+0x92a>
   15ab0:	65a2                	ld	a1,8(sp)
   15ab2:	4681                	li	a3,0
   15ab4:	4629                	li	a2,10
   15ab6:	8552                	mv	a0,s4
   15ab8:	f046                	sd	a7,32(sp)
   15aba:	452000ef          	jal	15f0c <__multadd>
   15abe:	e42a                	sd	a0,8(sp)
   15ac0:	98050ee3          	beqz	a0,1545c <__gdtoa+0xa1e>
   15ac4:	76c6                	ld	a3,112(sp)
   15ac6:	67e2                	ld	a5,24(sp)
   15ac8:	7882                	ld	a7,32(sp)
   15aca:	7822                	ld	a6,40(sp)
   15acc:	7ec2                	ld	t4,48(sp)
   15ace:	7762                	ld	a4,56(sp)
   15ad0:	7e46                	ld	t3,112(sp)
   15ad2:	e8d04363          	bgtz	a3,15158 <__gdtoa+0x71a>
   15ad6:	4689                	li	a3,2
   15ad8:	e956d063          	bge	a3,s5,15158 <__gdtoa+0x71a>
   15adc:	beb1                	j	15638 <__gdtoa+0xbfa>
   15ade:	66c2                	ld	a3,16(sp)
   15ae0:	c772                	sw	t3,140(sp)
   15ae2:	01ee0f3b          	addw	t5,t3,t5
   15ae6:	01c686bb          	addw	a3,a3,t3
   15aea:	ec36                	sd	a3,24(sp)
   15aec:	d74ff06f          	j	15060 <__gdtoa+0x622>
   15af0:	4c10                	lw	a2,24(s0)
   15af2:	e80615e3          	bnez	a2,1597c <__gdtoa+0xf3e>
   15af6:	f2f04be3          	bgtz	a5,15a2c <__gdtoa+0xfee>
   15afa:	f8cff06f          	j	15286 <__gdtoa+0x848>
   15afe:	4bc1                	li	s7,16
   15b00:	f86ff06f          	j	15286 <__gdtoa+0x848>
   15b04:	6362                	ld	t1,24(sp)
   15b06:	fd39                	bnez	a0,15a64 <__gdtoa+0x1026>
   15b08:	001df793          	andi	a5,s11,1
   15b0c:	f7b1                	bnez	a5,15a58 <__gdtoa+0x101a>
   15b0e:	bf99                	j	15a64 <__gdtoa+0x1026>
   15b10:	03900793          	li	a5,57
   15b14:	86a2                	mv	a3,s0
   15b16:	88e2                	mv	a7,s8
   15b18:	885e                	mv	a6,s7
   15b1a:	8456                	mv	s0,s5
   15b1c:	876a                	mv	a4,s10
   15b1e:	c8f301e3          	beq	t1,a5,157a0 <__gdtoa+0xd62>
   15b22:	2305                	addiw	t1,t1,1
   15b24:	02000b93          	li	s7,32
   15b28:	f5eff06f          	j	15286 <__gdtoa+0x848>
   15b2c:	790e                	ld	s2,224(sp)
   15b2e:	0018881b          	addiw	a6,a7,1
   15b32:	b76ff06f          	j	14ea8 <__gdtoa+0x46a>
   15b36:	4850                	lw	a2,20(s0)
   15b38:	4785                	li	a5,1
   15b3a:	4bc1                	li	s7,16
   15b3c:	f4c7c563          	blt	a5,a2,15286 <__gdtoa+0x848>
   15b40:	4c1c                	lw	a5,24(s0)
   15b42:	00f037b3          	snez	a5,a5
   15b46:	00479b9b          	slliw	s7,a5,0x4
   15b4a:	f3cff06f          	j	15286 <__gdtoa+0x848>

0000000000015b4e <__rv_alloc_D2A.part.0>:
   15b4e:	66e9                	lui	a3,0x1a
   15b50:	6569                	lui	a0,0x1a
   15b52:	1141                	addi	sp,sp,-16
   15b54:	bc868693          	addi	a3,a3,-1080 # 19bc8 <__clzdi2+0x162>
   15b58:	be050513          	addi	a0,a0,-1056 # 19be0 <__clzdi2+0x17a>
   15b5c:	4601                	li	a2,0
   15b5e:	03900593          	li	a1,57
   15b62:	e406                	sd	ra,8(sp)
   15b64:	005010ef          	jal	17368 <__assert_func>

0000000000015b68 <__rv_alloc_D2A>:
   15b68:	1141                	addi	sp,sp,-16
   15b6a:	e022                	sd	s0,0(sp)
   15b6c:	e406                	sd	ra,8(sp)
   15b6e:	46fd                	li	a3,31
   15b70:	842a                	mv	s0,a0
   15b72:	4705                	li	a4,1
   15b74:	4791                	li	a5,4
   15b76:	02b6f563          	bgeu	a3,a1,15ba0 <__rv_alloc_D2A+0x38>
   15b7a:	0017979b          	slliw	a5,a5,0x1
   15b7e:	01c78693          	addi	a3,a5,28
   15b82:	863a                	mv	a2,a4
   15b84:	2705                	addiw	a4,a4,1
   15b86:	fed5fae3          	bgeu	a1,a3,15b7a <__rv_alloc_D2A+0x12>
   15b8a:	85b2                	mv	a1,a2
   15b8c:	cc30                	sw	a2,88(s0)
   15b8e:	8522                	mv	a0,s0
   15b90:	2fa000ef          	jal	15e8a <_Balloc>
   15b94:	c911                	beqz	a0,15ba8 <__rv_alloc_D2A+0x40>
   15b96:	60a2                	ld	ra,8(sp)
   15b98:	e828                	sd	a0,80(s0)
   15b9a:	6402                	ld	s0,0(sp)
   15b9c:	0141                	addi	sp,sp,16
   15b9e:	8082                	ret
   15ba0:	04052c23          	sw	zero,88(a0)
   15ba4:	4581                	li	a1,0
   15ba6:	b7e5                	j	15b8e <__rv_alloc_D2A+0x26>
   15ba8:	fa7ff0ef          	jal	15b4e <__rv_alloc_D2A.part.0>

0000000000015bac <__nrv_alloc_D2A>:
   15bac:	7179                	addi	sp,sp,-48
   15bae:	f022                	sd	s0,32(sp)
   15bb0:	ec26                	sd	s1,24(sp)
   15bb2:	f406                	sd	ra,40(sp)
   15bb4:	487d                	li	a6,31
   15bb6:	84aa                	mv	s1,a0
   15bb8:	842e                	mv	s0,a1
   15bba:	4705                	li	a4,1
   15bbc:	4791                	li	a5,4
   15bbe:	04d87863          	bgeu	a6,a3,15c0e <__nrv_alloc_D2A+0x62>
   15bc2:	0017979b          	slliw	a5,a5,0x1
   15bc6:	01c78513          	addi	a0,a5,28
   15bca:	85ba                	mv	a1,a4
   15bcc:	2705                	addiw	a4,a4,1
   15bce:	fea6fae3          	bgeu	a3,a0,15bc2 <__nrv_alloc_D2A+0x16>
   15bd2:	ccac                	sw	a1,88(s1)
   15bd4:	8526                	mv	a0,s1
   15bd6:	e432                	sd	a2,8(sp)
   15bd8:	2b2000ef          	jal	15e8a <_Balloc>
   15bdc:	6622                	ld	a2,8(sp)
   15bde:	cd15                	beqz	a0,15c1a <__nrv_alloc_D2A+0x6e>
   15be0:	e8a8                	sd	a0,80(s1)
   15be2:	00044783          	lbu	a5,0(s0)
   15be6:	00f50023          	sb	a5,0(a0)
   15bea:	c795                	beqz	a5,15c16 <__nrv_alloc_D2A+0x6a>
   15bec:	00140593          	addi	a1,s0,1
   15bf0:	87aa                	mv	a5,a0
   15bf2:	0005c703          	lbu	a4,0(a1)
   15bf6:	0585                	addi	a1,a1,1
   15bf8:	0785                	addi	a5,a5,1
   15bfa:	00e78023          	sb	a4,0(a5)
   15bfe:	fb75                	bnez	a4,15bf2 <__nrv_alloc_D2A+0x46>
   15c00:	c211                	beqz	a2,15c04 <__nrv_alloc_D2A+0x58>
   15c02:	e21c                	sd	a5,0(a2)
   15c04:	70a2                	ld	ra,40(sp)
   15c06:	7402                	ld	s0,32(sp)
   15c08:	64e2                	ld	s1,24(sp)
   15c0a:	6145                	addi	sp,sp,48
   15c0c:	8082                	ret
   15c0e:	04052c23          	sw	zero,88(a0)
   15c12:	4581                	li	a1,0
   15c14:	b7c1                	j	15bd4 <__nrv_alloc_D2A+0x28>
   15c16:	87aa                	mv	a5,a0
   15c18:	b7e5                	j	15c00 <__nrv_alloc_D2A+0x54>
   15c1a:	f35ff0ef          	jal	15b4e <__rv_alloc_D2A.part.0>

0000000000015c1e <__freedtoa>:
   15c1e:	4d38                	lw	a4,88(a0)
   15c20:	4785                	li	a5,1
   15c22:	00e797bb          	sllw	a5,a5,a4
   15c26:	c5dc                	sw	a5,12(a1)
   15c28:	c598                	sw	a4,8(a1)
   15c2a:	acc1                	j	15efa <_Bfree>

0000000000015c2c <__quorem_D2A>:
   15c2c:	0145a803          	lw	a6,20(a1)
   15c30:	495c                	lw	a5,20(a0)
   15c32:	1707c763          	blt	a5,a6,15da0 <__quorem_D2A+0x174>
   15c36:	387d                	addiw	a6,a6,-1
   15c38:	00281393          	slli	t2,a6,0x2
   15c3c:	01858613          	addi	a2,a1,24
   15c40:	007608b3          	add	a7,a2,t2
   15c44:	01850313          	addi	t1,a0,24
   15c48:	0008a783          	lw	a5,0(a7)
   15c4c:	939a                	add	t2,t2,t1
   15c4e:	0003a703          	lw	a4,0(t2)
   15c52:	2785                	addiw	a5,a5,1
   15c54:	715d                	addi	sp,sp,-80
   15c56:	02f752bb          	divuw	t0,a4,a5
   15c5a:	e486                	sd	ra,72(sp)
   15c5c:	e0a2                	sd	s0,64(sp)
   15c5e:	8e16                	mv	t3,t0
   15c60:	0af76063          	bltu	a4,a5,15d00 <__quorem_D2A+0xd4>
   15c64:	fc26                	sd	s1,56(sp)
   15c66:	8fb2                	mv	t6,a2
   15c68:	8f1a                	mv	t5,t1
   15c6a:	4481                	li	s1,0
   15c6c:	4401                	li	s0,0
   15c6e:	000fa703          	lw	a4,0(t6)
   15c72:	000f2683          	lw	a3,0(t5)
   15c76:	0f11                	addi	t5,t5,4
   15c78:	03071793          	slli	a5,a4,0x30
   15c7c:	93c1                	srli	a5,a5,0x30
   15c7e:	025787bb          	mulw	a5,a5,t0
   15c82:	0107571b          	srliw	a4,a4,0x10
   15c86:	0f91                	addi	t6,t6,4
   15c88:	02570ebb          	mulw	t4,a4,t0
   15c8c:	03069713          	slli	a4,a3,0x30
   15c90:	9341                	srli	a4,a4,0x30
   15c92:	9fa5                	addw	a5,a5,s1
   15c94:	03079493          	slli	s1,a5,0x30
   15c98:	90c1                	srli	s1,s1,0x30
   15c9a:	9f05                	subw	a4,a4,s1
   15c9c:	0107d79b          	srliw	a5,a5,0x10
   15ca0:	9f01                	subw	a4,a4,s0
   15ca2:	02f71493          	slli	s1,a4,0x2f
   15ca6:	01d787bb          	addw	a5,a5,t4
   15caa:	03079413          	slli	s0,a5,0x30
   15cae:	9041                	srli	s0,s0,0x30
   15cb0:	03f4de93          	srli	t4,s1,0x3f
   15cb4:	9ea2                	add	t4,t4,s0
   15cb6:	0106d69b          	srliw	a3,a3,0x10
   15cba:	41d686bb          	subw	a3,a3,t4
   15cbe:	1742                	slli	a4,a4,0x30
   15cc0:	01069e9b          	slliw	t4,a3,0x10
   15cc4:	9341                	srli	a4,a4,0x30
   15cc6:	00eee733          	or	a4,t4,a4
   15cca:	0106d69b          	srliw	a3,a3,0x10
   15cce:	feef2e23          	sw	a4,-4(t5)
   15cd2:	0107d49b          	srliw	s1,a5,0x10
   15cd6:	0016f413          	andi	s0,a3,1
   15cda:	f9f8fae3          	bgeu	a7,t6,15c6e <__quorem_D2A+0x42>
   15cde:	0003a783          	lw	a5,0(t2)
   15ce2:	e3e9                	bnez	a5,15da4 <__quorem_D2A+0x178>
   15ce4:	13f1                	addi	t2,t2,-4
   15ce6:	00736663          	bltu	t1,t2,15cf2 <__quorem_D2A+0xc6>
   15cea:	a801                	j	15cfa <__quorem_D2A+0xce>
   15cec:	387d                	addiw	a6,a6,-1
   15cee:	00737663          	bgeu	t1,t2,15cfa <__quorem_D2A+0xce>
   15cf2:	0003a783          	lw	a5,0(t2)
   15cf6:	13f1                	addi	t2,t2,-4
   15cf8:	dbf5                	beqz	a5,15cec <__quorem_D2A+0xc0>
   15cfa:	74e2                	ld	s1,56(sp)
   15cfc:	01052a23          	sw	a6,20(a0)
   15d00:	e072                	sd	t3,0(sp)
   15d02:	f416                	sd	t0,40(sp)
   15d04:	f01a                	sd	t1,32(sp)
   15d06:	ec46                	sd	a7,24(sp)
   15d08:	e832                	sd	a2,16(sp)
   15d0a:	e442                	sd	a6,8(sp)
   15d0c:	842a                	mv	s0,a0
   15d0e:	12f000ef          	jal	1663c <__mcmp>
   15d12:	6e02                	ld	t3,0(sp)
   15d14:	08054163          	bltz	a0,15d96 <__quorem_D2A+0x16a>
   15d18:	72a2                	ld	t0,40(sp)
   15d1a:	7302                	ld	t1,32(sp)
   15d1c:	68e2                	ld	a7,24(sp)
   15d1e:	6642                	ld	a2,16(sp)
   15d20:	6822                	ld	a6,8(sp)
   15d22:	00128e1b          	addiw	t3,t0,1
   15d26:	859a                	mv	a1,t1
   15d28:	4501                	li	a0,0
   15d2a:	419c                	lw	a5,0(a1)
   15d2c:	4214                	lw	a3,0(a2)
   15d2e:	0591                	addi	a1,a1,4
   15d30:	03079713          	slli	a4,a5,0x30
   15d34:	03069e93          	slli	t4,a3,0x30
   15d38:	030ede93          	srli	t4,t4,0x30
   15d3c:	9341                	srli	a4,a4,0x30
   15d3e:	41d7073b          	subw	a4,a4,t4
   15d42:	9f09                	subw	a4,a4,a0
   15d44:	02f71e93          	slli	t4,a4,0x2f
   15d48:	03fed513          	srli	a0,t4,0x3f
   15d4c:	0106d69b          	srliw	a3,a3,0x10
   15d50:	96aa                	add	a3,a3,a0
   15d52:	0107d79b          	srliw	a5,a5,0x10
   15d56:	9f95                	subw	a5,a5,a3
   15d58:	1742                	slli	a4,a4,0x30
   15d5a:	0107969b          	slliw	a3,a5,0x10
   15d5e:	9341                	srli	a4,a4,0x30
   15d60:	8f55                	or	a4,a4,a3
   15d62:	0611                	addi	a2,a2,4
   15d64:	0107d79b          	srliw	a5,a5,0x10
   15d68:	fee5ae23          	sw	a4,-4(a1)
   15d6c:	0017f513          	andi	a0,a5,1
   15d70:	fac8fde3          	bgeu	a7,a2,15d2a <__quorem_D2A+0xfe>
   15d74:	00281793          	slli	a5,a6,0x2
   15d78:	979a                	add	a5,a5,t1
   15d7a:	4398                	lw	a4,0(a5)
   15d7c:	ef09                	bnez	a4,15d96 <__quorem_D2A+0x16a>
   15d7e:	17f1                	addi	a5,a5,-4
   15d80:	00f36663          	bltu	t1,a5,15d8c <__quorem_D2A+0x160>
   15d84:	a039                	j	15d92 <__quorem_D2A+0x166>
   15d86:	387d                	addiw	a6,a6,-1
   15d88:	00f37563          	bgeu	t1,a5,15d92 <__quorem_D2A+0x166>
   15d8c:	4398                	lw	a4,0(a5)
   15d8e:	17f1                	addi	a5,a5,-4
   15d90:	db7d                	beqz	a4,15d86 <__quorem_D2A+0x15a>
   15d92:	01042a23          	sw	a6,20(s0)
   15d96:	60a6                	ld	ra,72(sp)
   15d98:	6406                	ld	s0,64(sp)
   15d9a:	8572                	mv	a0,t3
   15d9c:	6161                	addi	sp,sp,80
   15d9e:	8082                	ret
   15da0:	4501                	li	a0,0
   15da2:	8082                	ret
   15da4:	74e2                	ld	s1,56(sp)
   15da6:	bfa9                	j	15d00 <__quorem_D2A+0xd4>

0000000000015da8 <__rshift_D2A>:
   15da8:	4954                	lw	a3,20(a0)
   15daa:	4055d31b          	sraiw	t1,a1,0x5
   15dae:	00d34763          	blt	t1,a3,15dbc <__rshift_D2A+0x14>
   15db2:	00052a23          	sw	zero,20(a0)
   15db6:	00052c23          	sw	zero,24(a0)
   15dba:	8082                	ret
   15dbc:	01850e13          	addi	t3,a0,24
   15dc0:	00269813          	slli	a6,a3,0x2
   15dc4:	00231793          	slli	a5,t1,0x2
   15dc8:	89fd                	andi	a1,a1,31
   15dca:	9872                	add	a6,a6,t3
   15dcc:	97f2                	add	a5,a5,t3
   15dce:	c5a1                	beqz	a1,15e16 <__rshift_D2A+0x6e>
   15dd0:	4390                	lw	a2,0(a5)
   15dd2:	0791                	addi	a5,a5,4
   15dd4:	00b6563b          	srlw	a2,a2,a1
   15dd8:	0707f463          	bgeu	a5,a6,15e40 <__rshift_D2A+0x98>
   15ddc:	02000e93          	li	t4,32
   15de0:	40be8ebb          	subw	t4,t4,a1
   15de4:	88f2                	mv	a7,t3
   15de6:	4398                	lw	a4,0(a5)
   15de8:	0891                	addi	a7,a7,4
   15dea:	0791                	addi	a5,a5,4
   15dec:	01d7173b          	sllw	a4,a4,t4
   15df0:	8f51                	or	a4,a4,a2
   15df2:	fee8ae23          	sw	a4,-4(a7)
   15df6:	ffc7a603          	lw	a2,-4(a5)
   15dfa:	00b6563b          	srlw	a2,a2,a1
   15dfe:	ff07e4e3          	bltu	a5,a6,15de6 <__rshift_D2A+0x3e>
   15e02:	406687b3          	sub	a5,a3,t1
   15e06:	078a                	slli	a5,a5,0x2
   15e08:	97f2                	add	a5,a5,t3
   15e0a:	fec7ae23          	sw	a2,-4(a5)
   15e0e:	17f1                	addi	a5,a5,-4
   15e10:	c20d                	beqz	a2,15e32 <__rshift_D2A+0x8a>
   15e12:	0791                	addi	a5,a5,4
   15e14:	a839                	j	15e32 <__rshift_D2A+0x8a>
   15e16:	8772                	mv	a4,t3
   15e18:	f907fde3          	bgeu	a5,a6,15db2 <__rshift_D2A+0xa>
   15e1c:	4390                	lw	a2,0(a5)
   15e1e:	0791                	addi	a5,a5,4
   15e20:	0711                	addi	a4,a4,4
   15e22:	fec72e23          	sw	a2,-4(a4)
   15e26:	ff07ebe3          	bltu	a5,a6,15e1c <__rshift_D2A+0x74>
   15e2a:	406687b3          	sub	a5,a3,t1
   15e2e:	078a                	slli	a5,a5,0x2
   15e30:	97f2                	add	a5,a5,t3
   15e32:	41c787b3          	sub	a5,a5,t3
   15e36:	8789                	srai	a5,a5,0x2
   15e38:	2781                	sext.w	a5,a5
   15e3a:	c95c                	sw	a5,20(a0)
   15e3c:	dfad                	beqz	a5,15db6 <__rshift_D2A+0xe>
   15e3e:	8082                	ret
   15e40:	cd10                	sw	a2,24(a0)
   15e42:	87f2                	mv	a5,t3
   15e44:	d63d                	beqz	a2,15db2 <__rshift_D2A+0xa>
   15e46:	0791                	addi	a5,a5,4
   15e48:	b7ed                	j	15e32 <__rshift_D2A+0x8a>

0000000000015e4a <__trailz_D2A>:
   15e4a:	4954                	lw	a3,20(a0)
   15e4c:	0561                	addi	a0,a0,24
   15e4e:	4781                	li	a5,0
   15e50:	068a                	slli	a3,a3,0x2
   15e52:	96aa                	add	a3,a3,a0
   15e54:	00d56863          	bltu	a0,a3,15e64 <__trailz_D2A+0x1a>
   15e58:	a03d                	j	15e86 <__trailz_D2A+0x3c>
   15e5a:	0511                	addi	a0,a0,4
   15e5c:	0207879b          	addiw	a5,a5,32
   15e60:	02d57363          	bgeu	a0,a3,15e86 <__trailz_D2A+0x3c>
   15e64:	4118                	lw	a4,0(a0)
   15e66:	db75                	beqz	a4,15e5a <__trailz_D2A+0x10>
   15e68:	00d57f63          	bgeu	a0,a3,15e86 <__trailz_D2A+0x3c>
   15e6c:	7179                	addi	sp,sp,-48
   15e6e:	0868                	addi	a0,sp,28
   15e70:	f406                	sd	ra,40(sp)
   15e72:	e43e                	sd	a5,8(sp)
   15e74:	ce3a                	sw	a4,28(sp)
   15e76:	2d2000ef          	jal	16148 <__lo0bits>
   15e7a:	67a2                	ld	a5,8(sp)
   15e7c:	70a2                	ld	ra,40(sp)
   15e7e:	9fa9                	addw	a5,a5,a0
   15e80:	853e                	mv	a0,a5
   15e82:	6145                	addi	sp,sp,48
   15e84:	8082                	ret
   15e86:	853e                	mv	a0,a5
   15e88:	8082                	ret

0000000000015e8a <_Balloc>:
   15e8a:	753c                	ld	a5,104(a0)
   15e8c:	1101                	addi	sp,sp,-32
   15e8e:	ec06                	sd	ra,24(sp)
   15e90:	86aa                	mv	a3,a0
   15e92:	882e                	mv	a6,a1
   15e94:	cf91                	beqz	a5,15eb0 <_Balloc+0x26>
   15e96:	00381713          	slli	a4,a6,0x3
   15e9a:	973e                	add	a4,a4,a5
   15e9c:	631c                	ld	a5,0(a4)
   15e9e:	cb95                	beqz	a5,15ed2 <_Balloc+0x48>
   15ea0:	6394                	ld	a3,0(a5)
   15ea2:	e314                	sd	a3,0(a4)
   15ea4:	0007b823          	sd	zero,16(a5)
   15ea8:	60e2                	ld	ra,24(sp)
   15eaa:	853e                	mv	a0,a5
   15eac:	6105                	addi	sp,sp,32
   15eae:	8082                	ret
   15eb0:	e42e                	sd	a1,8(sp)
   15eb2:	04100613          	li	a2,65
   15eb6:	45a1                	li	a1,8
   15eb8:	e02a                	sd	a0,0(sp)
   15eba:	4f0010ef          	jal	173aa <_calloc_r>
   15ebe:	6682                	ld	a3,0(sp)
   15ec0:	6822                	ld	a6,8(sp)
   15ec2:	87aa                	mv	a5,a0
   15ec4:	f6a8                	sd	a0,104(a3)
   15ec6:	d16d                	beqz	a0,15ea8 <_Balloc+0x1e>
   15ec8:	00381713          	slli	a4,a6,0x3
   15ecc:	973e                	add	a4,a4,a5
   15ece:	631c                	ld	a5,0(a4)
   15ed0:	fbe1                	bnez	a5,15ea0 <_Balloc+0x16>
   15ed2:	4705                	li	a4,1
   15ed4:	0107173b          	sllw	a4,a4,a6
   15ed8:	00770613          	addi	a2,a4,7
   15edc:	8536                	mv	a0,a3
   15ede:	060a                	slli	a2,a2,0x2
   15ee0:	4585                	li	a1,1
   15ee2:	e442                	sd	a6,8(sp)
   15ee4:	e03a                	sd	a4,0(sp)
   15ee6:	4c4010ef          	jal	173aa <_calloc_r>
   15eea:	87aa                	mv	a5,a0
   15eec:	dd55                	beqz	a0,15ea8 <_Balloc+0x1e>
   15eee:	6822                	ld	a6,8(sp)
   15ef0:	6702                	ld	a4,0(sp)
   15ef2:	01052423          	sw	a6,8(a0)
   15ef6:	c558                	sw	a4,12(a0)
   15ef8:	b775                	j	15ea4 <_Balloc+0x1a>

0000000000015efa <_Bfree>:
   15efa:	c981                	beqz	a1,15f0a <_Bfree+0x10>
   15efc:	4598                	lw	a4,8(a1)
   15efe:	753c                	ld	a5,104(a0)
   15f00:	070e                	slli	a4,a4,0x3
   15f02:	97ba                	add	a5,a5,a4
   15f04:	6398                	ld	a4,0(a5)
   15f06:	e198                	sd	a4,0(a1)
   15f08:	e38c                	sd	a1,0(a5)
   15f0a:	8082                	ret

0000000000015f0c <__multadd>:
   15f0c:	0145a303          	lw	t1,20(a1)
   15f10:	8e2e                	mv	t3,a1
   15f12:	8736                	mv	a4,a3
   15f14:	01858813          	addi	a6,a1,24
   15f18:	4881                	li	a7,0
   15f1a:	00082783          	lw	a5,0(a6)
   15f1e:	0811                	addi	a6,a6,4
   15f20:	2885                	addiw	a7,a7,1
   15f22:	03079693          	slli	a3,a5,0x30
   15f26:	92c1                	srli	a3,a3,0x30
   15f28:	02c686bb          	mulw	a3,a3,a2
   15f2c:	0107d79b          	srliw	a5,a5,0x10
   15f30:	02c787bb          	mulw	a5,a5,a2
   15f34:	9eb9                	addw	a3,a3,a4
   15f36:	0106d71b          	srliw	a4,a3,0x10
   15f3a:	16c2                	slli	a3,a3,0x30
   15f3c:	92c1                	srli	a3,a3,0x30
   15f3e:	9fb9                	addw	a5,a5,a4
   15f40:	0107971b          	slliw	a4,a5,0x10
   15f44:	9f35                	addw	a4,a4,a3
   15f46:	fee82e23          	sw	a4,-4(a6)
   15f4a:	0107d71b          	srliw	a4,a5,0x10
   15f4e:	fc68c6e3          	blt	a7,t1,15f1a <__multadd+0xe>
   15f52:	cf09                	beqz	a4,15f6c <__multadd+0x60>
   15f54:	00ce2783          	lw	a5,12(t3)
   15f58:	00f35c63          	bge	t1,a5,15f70 <__multadd+0x64>
   15f5c:	00231693          	slli	a3,t1,0x2
   15f60:	96f2                	add	a3,a3,t3
   15f62:	ce98                	sw	a4,24(a3)
   15f64:	0013079b          	addiw	a5,t1,1
   15f68:	00fe2a23          	sw	a5,20(t3)
   15f6c:	8572                	mv	a0,t3
   15f6e:	8082                	ret
   15f70:	008e2583          	lw	a1,8(t3)
   15f74:	7179                	addi	sp,sp,-48
   15f76:	f022                	sd	s0,32(sp)
   15f78:	2585                	addiw	a1,a1,1
   15f7a:	e83a                	sd	a4,16(sp)
   15f7c:	e41a                	sd	t1,8(sp)
   15f7e:	e072                	sd	t3,0(sp)
   15f80:	f406                	sd	ra,40(sp)
   15f82:	842a                	mv	s0,a0
   15f84:	f07ff0ef          	jal	15e8a <_Balloc>
   15f88:	6e02                	ld	t3,0(sp)
   15f8a:	6322                	ld	t1,8(sp)
   15f8c:	6742                	ld	a4,16(sp)
   15f8e:	86aa                	mv	a3,a0
   15f90:	c929                	beqz	a0,15fe2 <__multadd+0xd6>
   15f92:	014e2603          	lw	a2,20(t3)
   15f96:	010e0593          	addi	a1,t3,16
   15f9a:	0541                	addi	a0,a0,16
   15f9c:	0609                	addi	a2,a2,2
   15f9e:	060a                	slli	a2,a2,0x2
   15fa0:	ec3a                	sd	a4,24(sp)
   15fa2:	e81a                	sd	t1,16(sp)
   15fa4:	e472                	sd	t3,8(sp)
   15fa6:	e036                	sd	a3,0(sp)
   15fa8:	cd2fe0ef          	jal	1447a <memcpy>
   15fac:	6e22                	ld	t3,8(sp)
   15fae:	743c                	ld	a5,104(s0)
   15fb0:	6342                	ld	t1,16(sp)
   15fb2:	008e2603          	lw	a2,8(t3)
   15fb6:	6762                	ld	a4,24(sp)
   15fb8:	00231693          	slli	a3,t1,0x2
   15fbc:	060e                	slli	a2,a2,0x3
   15fbe:	97b2                	add	a5,a5,a2
   15fc0:	6390                	ld	a2,0(a5)
   15fc2:	70a2                	ld	ra,40(sp)
   15fc4:	7402                	ld	s0,32(sp)
   15fc6:	00ce3023          	sd	a2,0(t3)
   15fca:	01c7b023          	sd	t3,0(a5)
   15fce:	6e02                	ld	t3,0(sp)
   15fd0:	0013079b          	addiw	a5,t1,1
   15fd4:	96f2                	add	a3,a3,t3
   15fd6:	ce98                	sw	a4,24(a3)
   15fd8:	00fe2a23          	sw	a5,20(t3)
   15fdc:	8572                	mv	a0,t3
   15fde:	6145                	addi	sp,sp,48
   15fe0:	8082                	ret
   15fe2:	66e9                	lui	a3,0x1a
   15fe4:	6569                	lui	a0,0x1a
   15fe6:	bc868693          	addi	a3,a3,-1080 # 19bc8 <__clzdi2+0x162>
   15fea:	c2850513          	addi	a0,a0,-984 # 19c28 <__clzdi2+0x1c2>
   15fee:	4601                	li	a2,0
   15ff0:	0ba00593          	li	a1,186
   15ff4:	374010ef          	jal	17368 <__assert_func>

0000000000015ff8 <__s2b>:
   15ff8:	7139                	addi	sp,sp,-64
   15ffa:	f822                	sd	s0,48(sp)
   15ffc:	f426                	sd	s1,40(sp)
   15ffe:	f04a                	sd	s2,32(sp)
   16000:	ec4e                	sd	s3,24(sp)
   16002:	e852                	sd	s4,16(sp)
   16004:	fc06                	sd	ra,56(sp)
   16006:	47a5                	li	a5,9
   16008:	8a36                	mv	s4,a3
   1600a:	84b2                	mv	s1,a2
   1600c:	89aa                	mv	s3,a0
   1600e:	842e                	mv	s0,a1
   16010:	893a                	mv	s2,a4
   16012:	0ad7d863          	bge	a5,a3,160c2 <__s2b+0xca>
   16016:	26a1                	addiw	a3,a3,8
   16018:	1682                	slli	a3,a3,0x20
   1601a:	38e397b7          	lui	a5,0x38e39
   1601e:	e3978793          	addi	a5,a5,-455 # 38e38e39 <__BSS_END__+0x38e1c911>
   16022:	9281                	srli	a3,a3,0x20
   16024:	02f686b3          	mul	a3,a3,a5
   16028:	4581                	li	a1,0
   1602a:	4785                	li	a5,1
   1602c:	9285                	srli	a3,a3,0x21
   1602e:	0017979b          	slliw	a5,a5,0x1
   16032:	2585                	addiw	a1,a1,1
   16034:	fed7cde3          	blt	a5,a3,1602e <__s2b+0x36>
   16038:	854e                	mv	a0,s3
   1603a:	e51ff0ef          	jal	15e8a <_Balloc>
   1603e:	85aa                	mv	a1,a0
   16040:	c159                	beqz	a0,160c6 <__s2b+0xce>
   16042:	4785                	li	a5,1
   16044:	c95c                	sw	a5,20(a0)
   16046:	01252c23          	sw	s2,24(a0)
   1604a:	47a5                	li	a5,9
   1604c:	0697d863          	bge	a5,s1,160bc <__s2b+0xc4>
   16050:	00f40933          	add	s2,s0,a5
   16054:	e456                	sd	s5,8(sp)
   16056:	e05a                	sd	s6,0(sp)
   16058:	8aca                	mv	s5,s2
   1605a:	9426                	add	s0,s0,s1
   1605c:	ff648b1b          	addiw	s6,s1,-10
   16060:	00094683          	lbu	a3,0(s2)
   16064:	4629                	li	a2,10
   16066:	854e                	mv	a0,s3
   16068:	fd06869b          	addiw	a3,a3,-48
   1606c:	0905                	addi	s2,s2,1
   1606e:	e9fff0ef          	jal	15f0c <__multadd>
   16072:	85aa                	mv	a1,a0
   16074:	fe8916e3          	bne	s2,s0,16060 <__s2b+0x68>
   16078:	016a87b3          	add	a5,s5,s6
   1607c:	6aa2                	ld	s5,8(sp)
   1607e:	6b02                	ld	s6,0(sp)
   16080:	00278413          	addi	s0,a5,2
   16084:	0344d363          	bge	s1,s4,160aa <__s2b+0xb2>
   16088:	409a04bb          	subw	s1,s4,s1
   1608c:	1482                	slli	s1,s1,0x20
   1608e:	9081                	srli	s1,s1,0x20
   16090:	94a2                	add	s1,s1,s0
   16092:	00044683          	lbu	a3,0(s0)
   16096:	4629                	li	a2,10
   16098:	854e                	mv	a0,s3
   1609a:	fd06869b          	addiw	a3,a3,-48
   1609e:	0405                	addi	s0,s0,1
   160a0:	e6dff0ef          	jal	15f0c <__multadd>
   160a4:	85aa                	mv	a1,a0
   160a6:	fe9416e3          	bne	s0,s1,16092 <__s2b+0x9a>
   160aa:	70e2                	ld	ra,56(sp)
   160ac:	7442                	ld	s0,48(sp)
   160ae:	74a2                	ld	s1,40(sp)
   160b0:	7902                	ld	s2,32(sp)
   160b2:	69e2                	ld	s3,24(sp)
   160b4:	6a42                	ld	s4,16(sp)
   160b6:	852e                	mv	a0,a1
   160b8:	6121                	addi	sp,sp,64
   160ba:	8082                	ret
   160bc:	0429                	addi	s0,s0,10
   160be:	84be                	mv	s1,a5
   160c0:	b7d1                	j	16084 <__s2b+0x8c>
   160c2:	4581                	li	a1,0
   160c4:	bf95                	j	16038 <__s2b+0x40>
   160c6:	66e9                	lui	a3,0x1a
   160c8:	6569                	lui	a0,0x1a
   160ca:	bc868693          	addi	a3,a3,-1080 # 19bc8 <__clzdi2+0x162>
   160ce:	c2850513          	addi	a0,a0,-984 # 19c28 <__clzdi2+0x1c2>
   160d2:	4601                	li	a2,0
   160d4:	0d300593          	li	a1,211
   160d8:	e456                	sd	s5,8(sp)
   160da:	e05a                	sd	s6,0(sp)
   160dc:	28c010ef          	jal	17368 <__assert_func>

00000000000160e0 <__hi0bits>:
   160e0:	87aa                	mv	a5,a0
   160e2:	6741                	lui	a4,0x10
   160e4:	4501                	li	a0,0
   160e6:	00e7f563          	bgeu	a5,a4,160f0 <__hi0bits+0x10>
   160ea:	0107979b          	slliw	a5,a5,0x10
   160ee:	4541                	li	a0,16
   160f0:	01000737          	lui	a4,0x1000
   160f4:	00e7f563          	bgeu	a5,a4,160fe <__hi0bits+0x1e>
   160f8:	2521                	addiw	a0,a0,8
   160fa:	0087979b          	slliw	a5,a5,0x8
   160fe:	10000737          	lui	a4,0x10000
   16102:	00e7ec63          	bltu	a5,a4,1611a <__hi0bits+0x3a>
   16106:	40000737          	lui	a4,0x40000
   1610a:	02e7f863          	bgeu	a5,a4,1613a <__hi0bits+0x5a>
   1610e:	02279713          	slli	a4,a5,0x22
   16112:	02074963          	bltz	a4,16144 <__hi0bits+0x64>
   16116:	250d                	addiw	a0,a0,3
   16118:	8082                	ret
   1611a:	0047971b          	slliw	a4,a5,0x4
   1611e:	400006b7          	lui	a3,0x40000
   16122:	2511                	addiw	a0,a0,4
   16124:	00d77c63          	bgeu	a4,a3,1613c <__hi0bits+0x5c>
   16128:	0067979b          	slliw	a5,a5,0x6
   1612c:	0007cc63          	bltz	a5,16144 <__hi0bits+0x64>
   16130:	8ff5                	and	a5,a5,a3
   16132:	f3f5                	bnez	a5,16116 <__hi0bits+0x36>
   16134:	02000513          	li	a0,32
   16138:	8082                	ret
   1613a:	873e                	mv	a4,a5
   1613c:	fe074ee3          	bltz	a4,16138 <__hi0bits+0x58>
   16140:	2505                	addiw	a0,a0,1
   16142:	8082                	ret
   16144:	2509                	addiw	a0,a0,2
   16146:	8082                	ret

0000000000016148 <__lo0bits>:
   16148:	411c                	lw	a5,0(a0)
   1614a:	0077f713          	andi	a4,a5,7
   1614e:	86be                	mv	a3,a5
   16150:	cf11                	beqz	a4,1616c <__lo0bits+0x24>
   16152:	0017f693          	andi	a3,a5,1
   16156:	4701                	li	a4,0
   16158:	ea81                	bnez	a3,16168 <__lo0bits+0x20>
   1615a:	0027f713          	andi	a4,a5,2
   1615e:	cf3d                	beqz	a4,161dc <__lo0bits+0x94>
   16160:	0017d79b          	srliw	a5,a5,0x1
   16164:	c11c                	sw	a5,0(a0)
   16166:	4705                	li	a4,1
   16168:	853a                	mv	a0,a4
   1616a:	8082                	ret
   1616c:	03079713          	slli	a4,a5,0x30
   16170:	9341                	srli	a4,a4,0x30
   16172:	eb0d                	bnez	a4,161a4 <__lo0bits+0x5c>
   16174:	0107d79b          	srliw	a5,a5,0x10
   16178:	0ff7f693          	zext.b	a3,a5
   1617c:	4741                	li	a4,16
   1617e:	e681                	bnez	a3,16186 <__lo0bits+0x3e>
   16180:	4761                	li	a4,24
   16182:	0087d79b          	srliw	a5,a5,0x8
   16186:	00f7f693          	andi	a3,a5,15
   1618a:	c2a9                	beqz	a3,161cc <__lo0bits+0x84>
   1618c:	0037f693          	andi	a3,a5,3
   16190:	c68d                	beqz	a3,161ba <__lo0bits+0x72>
   16192:	0017f693          	andi	a3,a5,1
   16196:	e681                	bnez	a3,1619e <__lo0bits+0x56>
   16198:	2705                	addiw	a4,a4,1 # 40000001 <__BSS_END__+0x3ffe3ad9>
   1619a:	0017d79b          	srliw	a5,a5,0x1
   1619e:	c11c                	sw	a5,0(a0)
   161a0:	853a                	mv	a0,a4
   161a2:	8082                	ret
   161a4:	0ff7f713          	zext.b	a4,a5
   161a8:	c715                	beqz	a4,161d4 <__lo0bits+0x8c>
   161aa:	8abd                	andi	a3,a3,15
   161ac:	ee95                	bnez	a3,161e8 <__lo0bits+0xa0>
   161ae:	4711                	li	a4,4
   161b0:	0047d79b          	srliw	a5,a5,0x4
   161b4:	0037f693          	andi	a3,a5,3
   161b8:	fee9                	bnez	a3,16192 <__lo0bits+0x4a>
   161ba:	0027d69b          	srliw	a3,a5,0x2
   161be:	0016f613          	andi	a2,a3,1
   161c2:	ca05                	beqz	a2,161f2 <__lo0bits+0xaa>
   161c4:	87b6                	mv	a5,a3
   161c6:	2709                	addiw	a4,a4,2
   161c8:	c11c                	sw	a5,0(a0)
   161ca:	bfd9                	j	161a0 <__lo0bits+0x58>
   161cc:	2711                	addiw	a4,a4,4
   161ce:	0047d79b          	srliw	a5,a5,0x4
   161d2:	b7cd                	j	161b4 <__lo0bits+0x6c>
   161d4:	4721                	li	a4,8
   161d6:	0087d79b          	srliw	a5,a5,0x8
   161da:	b775                	j	16186 <__lo0bits+0x3e>
   161dc:	0027d79b          	srliw	a5,a5,0x2
   161e0:	4709                	li	a4,2
   161e2:	c11c                	sw	a5,0(a0)
   161e4:	853a                	mv	a0,a4
   161e6:	8082                	ret
   161e8:	0037d79b          	srliw	a5,a5,0x3
   161ec:	470d                	li	a4,3
   161ee:	c11c                	sw	a5,0(a0)
   161f0:	bf45                	j	161a0 <__lo0bits+0x58>
   161f2:	0037d79b          	srliw	a5,a5,0x3
   161f6:	e781                	bnez	a5,161fe <__lo0bits+0xb6>
   161f8:	02000713          	li	a4,32
   161fc:	b7b5                	j	16168 <__lo0bits+0x20>
   161fe:	270d                	addiw	a4,a4,3
   16200:	c11c                	sw	a5,0(a0)
   16202:	bf79                	j	161a0 <__lo0bits+0x58>

0000000000016204 <__i2b>:
   16204:	753c                	ld	a5,104(a0)
   16206:	1101                	addi	sp,sp,-32
   16208:	ec06                	sd	ra,24(sp)
   1620a:	872a                	mv	a4,a0
   1620c:	86ae                	mv	a3,a1
   1620e:	cf81                	beqz	a5,16226 <__i2b+0x22>
   16210:	6788                	ld	a0,8(a5)
   16212:	c129                	beqz	a0,16254 <__i2b+0x50>
   16214:	6118                	ld	a4,0(a0)
   16216:	60e2                	ld	ra,24(sp)
   16218:	e798                	sd	a4,8(a5)
   1621a:	4785                	li	a5,1
   1621c:	1782                	slli	a5,a5,0x20
   1621e:	cd14                	sw	a3,24(a0)
   16220:	e91c                	sd	a5,16(a0)
   16222:	6105                	addi	sp,sp,32
   16224:	8082                	ret
   16226:	e42e                	sd	a1,8(sp)
   16228:	04100613          	li	a2,65
   1622c:	45a1                	li	a1,8
   1622e:	e02a                	sd	a0,0(sp)
   16230:	17a010ef          	jal	173aa <_calloc_r>
   16234:	6702                	ld	a4,0(sp)
   16236:	66a2                	ld	a3,8(sp)
   16238:	87aa                	mv	a5,a0
   1623a:	f728                	sd	a0,104(a4)
   1623c:	f971                	bnez	a0,16210 <__i2b+0xc>
   1623e:	66e9                	lui	a3,0x1a
   16240:	6569                	lui	a0,0x1a
   16242:	bc868693          	addi	a3,a3,-1080 # 19bc8 <__clzdi2+0x162>
   16246:	c2850513          	addi	a0,a0,-984 # 19c28 <__clzdi2+0x1c2>
   1624a:	4601                	li	a2,0
   1624c:	14500593          	li	a1,325
   16250:	118010ef          	jal	17368 <__assert_func>
   16254:	853a                	mv	a0,a4
   16256:	02400613          	li	a2,36
   1625a:	4585                	li	a1,1
   1625c:	e036                	sd	a3,0(sp)
   1625e:	14c010ef          	jal	173aa <_calloc_r>
   16262:	dd71                	beqz	a0,1623e <__i2b+0x3a>
   16264:	4785                	li	a5,1
   16266:	1786                	slli	a5,a5,0x21
   16268:	6682                	ld	a3,0(sp)
   1626a:	0785                	addi	a5,a5,1
   1626c:	60e2                	ld	ra,24(sp)
   1626e:	e51c                	sd	a5,8(a0)
   16270:	4785                	li	a5,1
   16272:	1782                	slli	a5,a5,0x20
   16274:	cd14                	sw	a3,24(a0)
   16276:	e91c                	sd	a5,16(a0)
   16278:	6105                	addi	sp,sp,32
   1627a:	8082                	ret

000000000001627c <__multiply>:
   1627c:	7139                	addi	sp,sp,-64
   1627e:	ec4e                	sd	s3,24(sp)
   16280:	e852                	sd	s4,16(sp)
   16282:	0145a983          	lw	s3,20(a1)
   16286:	01462a03          	lw	s4,20(a2)
   1628a:	f04a                	sd	s2,32(sp)
   1628c:	e456                	sd	s5,8(sp)
   1628e:	fc06                	sd	ra,56(sp)
   16290:	f822                	sd	s0,48(sp)
   16292:	f426                	sd	s1,40(sp)
   16294:	8aae                	mv	s5,a1
   16296:	8932                	mv	s2,a2
   16298:	0149c763          	blt	s3,s4,162a6 <__multiply+0x2a>
   1629c:	8752                	mv	a4,s4
   1629e:	892e                	mv	s2,a1
   162a0:	8a4e                	mv	s4,s3
   162a2:	8ab2                	mv	s5,a2
   162a4:	89ba                	mv	s3,a4
   162a6:	00c92783          	lw	a5,12(s2)
   162aa:	013a04bb          	addw	s1,s4,s3
   162ae:	00892583          	lw	a1,8(s2)
   162b2:	8426                	mv	s0,s1
   162b4:	0097d363          	bge	a5,s1,162ba <__multiply+0x3e>
   162b8:	2585                	addiw	a1,a1,1
   162ba:	bd1ff0ef          	jal	15e8a <_Balloc>
   162be:	16050a63          	beqz	a0,16432 <__multiply+0x1b6>
   162c2:	01850893          	addi	a7,a0,24
   162c6:	00249813          	slli	a6,s1,0x2
   162ca:	9846                	add	a6,a6,a7
   162cc:	0108f863          	bgeu	a7,a6,162dc <__multiply+0x60>
   162d0:	87c6                	mv	a5,a7
   162d2:	0007a023          	sw	zero,0(a5)
   162d6:	0791                	addi	a5,a5,4
   162d8:	ff07ede3          	bltu	a5,a6,162d2 <__multiply+0x56>
   162dc:	018a8593          	addi	a1,s5,24
   162e0:	00299313          	slli	t1,s3,0x2
   162e4:	932e                	add	t1,t1,a1
   162e6:	1265f363          	bgeu	a1,t1,1640c <__multiply+0x190>
   162ea:	002a1693          	slli	a3,s4,0x2
   162ee:	01890e93          	addi	t4,s2,24
   162f2:	96f6                	add	a3,a3,t4
   162f4:	01990e13          	addi	t3,s2,25
   162f8:	01c6be33          	sltu	t3,a3,t3
   162fc:	41268633          	sub	a2,a3,s2
   16300:	001e4e13          	xori	t3,t3,1
   16304:	161d                	addi	a2,a2,-25
   16306:	a809                	j	16318 <__multiply+0x9c>
   16308:	0102d29b          	srliw	t0,t0,0x10
   1630c:	08029863          	bnez	t0,1639c <__multiply+0x120>
   16310:	0591                	addi	a1,a1,4
   16312:	0891                	addi	a7,a7,4
   16314:	0e65fc63          	bgeu	a1,t1,1640c <__multiply+0x190>
   16318:	0005a283          	lw	t0,0(a1)
   1631c:	03029913          	slli	s2,t0,0x30
   16320:	03095913          	srli	s2,s2,0x30
   16324:	fe0902e3          	beqz	s2,16308 <__multiply+0x8c>
   16328:	83c6                	mv	t2,a7
   1632a:	82f6                	mv	t0,t4
   1632c:	4701                	li	a4,0
   1632e:	0002af83          	lw	t6,0(t0)
   16332:	0003af03          	lw	t5,0(t2)
   16336:	0391                	addi	t2,t2,4
   16338:	030f9793          	slli	a5,t6,0x30
   1633c:	93c1                	srli	a5,a5,0x30
   1633e:	032787bb          	mulw	a5,a5,s2
   16342:	010fdf9b          	srliw	t6,t6,0x10
   16346:	030f1993          	slli	s3,t5,0x30
   1634a:	0309d993          	srli	s3,s3,0x30
   1634e:	010f5f1b          	srliw	t5,t5,0x10
   16352:	0291                	addi	t0,t0,4
   16354:	032f8fbb          	mulw	t6,t6,s2
   16358:	013787bb          	addw	a5,a5,s3
   1635c:	9fb9                	addw	a5,a5,a4
   1635e:	0107d71b          	srliw	a4,a5,0x10
   16362:	17c2                	slli	a5,a5,0x30
   16364:	93c1                	srli	a5,a5,0x30
   16366:	01ff0f3b          	addw	t5,t5,t6
   1636a:	01e7073b          	addw	a4,a4,t5
   1636e:	01071f1b          	slliw	t5,a4,0x10
   16372:	00ff67b3          	or	a5,t5,a5
   16376:	fef3ae23          	sw	a5,-4(t2)
   1637a:	0107571b          	srliw	a4,a4,0x10
   1637e:	fad2e8e3          	bltu	t0,a3,1632e <__multiply+0xb2>
   16382:	4781                	li	a5,0
   16384:	000e0463          	beqz	t3,1638c <__multiply+0x110>
   16388:	ffc67793          	andi	a5,a2,-4
   1638c:	97c6                	add	a5,a5,a7
   1638e:	c3d8                	sw	a4,4(a5)
   16390:	0005a283          	lw	t0,0(a1)
   16394:	0102d29b          	srliw	t0,t0,0x10
   16398:	f6028ce3          	beqz	t0,16310 <__multiply+0x94>
   1639c:	0008a783          	lw	a5,0(a7)
   163a0:	83c6                	mv	t2,a7
   163a2:	8ff6                	mv	t6,t4
   163a4:	893e                	mv	s2,a5
   163a6:	4981                	li	s3,0
   163a8:	000fdf03          	lhu	t5,0(t6)
   163ac:	0109571b          	srliw	a4,s2,0x10
   163b0:	17c2                	slli	a5,a5,0x30
   163b2:	025f0f3b          	mulw	t5,t5,t0
   163b6:	93c1                	srli	a5,a5,0x30
   163b8:	0f91                	addi	t6,t6,4
   163ba:	0043a903          	lw	s2,4(t2)
   163be:	0391                	addi	t2,t2,4
   163c0:	03091a13          	slli	s4,s2,0x30
   163c4:	030a5a13          	srli	s4,s4,0x30
   163c8:	013f0f3b          	addw	t5,t5,s3
   163cc:	01e7073b          	addw	a4,a4,t5
   163d0:	01071f1b          	slliw	t5,a4,0x10
   163d4:	00ff67b3          	or	a5,t5,a5
   163d8:	fef3ae23          	sw	a5,-4(t2)
   163dc:	ffefd783          	lhu	a5,-2(t6)
   163e0:	0107571b          	srliw	a4,a4,0x10
   163e4:	025787bb          	mulw	a5,a5,t0
   163e8:	014787bb          	addw	a5,a5,s4
   163ec:	9fb9                	addw	a5,a5,a4
   163ee:	0107d99b          	srliw	s3,a5,0x10
   163f2:	fadfebe3          	bltu	t6,a3,163a8 <__multiply+0x12c>
   163f6:	4701                	li	a4,0
   163f8:	000e0463          	beqz	t3,16400 <__multiply+0x184>
   163fc:	ffc67713          	andi	a4,a2,-4
   16400:	9746                	add	a4,a4,a7
   16402:	c35c                	sw	a5,4(a4)
   16404:	0591                	addi	a1,a1,4
   16406:	0891                	addi	a7,a7,4
   16408:	f065e8e3          	bltu	a1,t1,16318 <__multiply+0x9c>
   1640c:	00904563          	bgtz	s1,16416 <__multiply+0x19a>
   16410:	a039                	j	1641e <__multiply+0x1a2>
   16412:	347d                	addiw	s0,s0,-1
   16414:	c409                	beqz	s0,1641e <__multiply+0x1a2>
   16416:	ffc82783          	lw	a5,-4(a6)
   1641a:	1871                	addi	a6,a6,-4
   1641c:	dbfd                	beqz	a5,16412 <__multiply+0x196>
   1641e:	70e2                	ld	ra,56(sp)
   16420:	c940                	sw	s0,20(a0)
   16422:	7442                	ld	s0,48(sp)
   16424:	74a2                	ld	s1,40(sp)
   16426:	7902                	ld	s2,32(sp)
   16428:	69e2                	ld	s3,24(sp)
   1642a:	6a42                	ld	s4,16(sp)
   1642c:	6aa2                	ld	s5,8(sp)
   1642e:	6121                	addi	sp,sp,64
   16430:	8082                	ret
   16432:	66e9                	lui	a3,0x1a
   16434:	6569                	lui	a0,0x1a
   16436:	bc868693          	addi	a3,a3,-1080 # 19bc8 <__clzdi2+0x162>
   1643a:	c2850513          	addi	a0,a0,-984 # 19c28 <__clzdi2+0x1c2>
   1643e:	4601                	li	a2,0
   16440:	16200593          	li	a1,354
   16444:	725000ef          	jal	17368 <__assert_func>

0000000000016448 <__pow5mult>:
   16448:	7179                	addi	sp,sp,-48
   1644a:	f022                	sd	s0,32(sp)
   1644c:	e84a                	sd	s2,16(sp)
   1644e:	e44e                	sd	s3,8(sp)
   16450:	f406                	sd	ra,40(sp)
   16452:	00367793          	andi	a5,a2,3
   16456:	8432                	mv	s0,a2
   16458:	89aa                	mv	s3,a0
   1645a:	892e                	mv	s2,a1
   1645c:	e3d9                	bnez	a5,164e2 <__pow5mult+0x9a>
   1645e:	4024541b          	sraiw	s0,s0,0x2
   16462:	c82d                	beqz	s0,164d4 <__pow5mult+0x8c>
   16464:	ec26                	sd	s1,24(sp)
   16466:	0609b483          	ld	s1,96(s3)
   1646a:	c8c1                	beqz	s1,164fa <__pow5mult+0xb2>
   1646c:	00147793          	andi	a5,s0,1
   16470:	4014541b          	sraiw	s0,s0,0x1
   16474:	eb89                	bnez	a5,16486 <__pow5mult+0x3e>
   16476:	6088                	ld	a0,0(s1)
   16478:	cd0d                	beqz	a0,164b2 <__pow5mult+0x6a>
   1647a:	84aa                	mv	s1,a0
   1647c:	00147793          	andi	a5,s0,1
   16480:	4014541b          	sraiw	s0,s0,0x1
   16484:	dbed                	beqz	a5,16476 <__pow5mult+0x2e>
   16486:	8626                	mv	a2,s1
   16488:	85ca                	mv	a1,s2
   1648a:	854e                	mv	a0,s3
   1648c:	df1ff0ef          	jal	1627c <__multiply>
   16490:	00090d63          	beqz	s2,164aa <__pow5mult+0x62>
   16494:	00892703          	lw	a4,8(s2)
   16498:	0689b783          	ld	a5,104(s3)
   1649c:	070e                	slli	a4,a4,0x3
   1649e:	97ba                	add	a5,a5,a4
   164a0:	6398                	ld	a4,0(a5)
   164a2:	00e93023          	sd	a4,0(s2)
   164a6:	0127b023          	sd	s2,0(a5)
   164aa:	cc11                	beqz	s0,164c6 <__pow5mult+0x7e>
   164ac:	892a                	mv	s2,a0
   164ae:	6088                	ld	a0,0(s1)
   164b0:	f569                	bnez	a0,1647a <__pow5mult+0x32>
   164b2:	8626                	mv	a2,s1
   164b4:	85a6                	mv	a1,s1
   164b6:	854e                	mv	a0,s3
   164b8:	dc5ff0ef          	jal	1627c <__multiply>
   164bc:	e088                	sd	a0,0(s1)
   164be:	00053023          	sd	zero,0(a0)
   164c2:	84aa                	mv	s1,a0
   164c4:	bf65                	j	1647c <__pow5mult+0x34>
   164c6:	70a2                	ld	ra,40(sp)
   164c8:	7402                	ld	s0,32(sp)
   164ca:	64e2                	ld	s1,24(sp)
   164cc:	6942                	ld	s2,16(sp)
   164ce:	69a2                	ld	s3,8(sp)
   164d0:	6145                	addi	sp,sp,48
   164d2:	8082                	ret
   164d4:	70a2                	ld	ra,40(sp)
   164d6:	7402                	ld	s0,32(sp)
   164d8:	69a2                	ld	s3,8(sp)
   164da:	854a                	mv	a0,s2
   164dc:	6942                	ld	s2,16(sp)
   164de:	6145                	addi	sp,sp,48
   164e0:	8082                	ret
   164e2:	37fd                	addiw	a5,a5,-1
   164e4:	6769                	lui	a4,0x1a
   164e6:	ea870713          	addi	a4,a4,-344 # 19ea8 <p05.0>
   164ea:	078a                	slli	a5,a5,0x2
   164ec:	97ba                	add	a5,a5,a4
   164ee:	4390                	lw	a2,0(a5)
   164f0:	4681                	li	a3,0
   164f2:	a1bff0ef          	jal	15f0c <__multadd>
   164f6:	892a                	mv	s2,a0
   164f8:	b79d                	j	1645e <__pow5mult+0x16>
   164fa:	4585                	li	a1,1
   164fc:	854e                	mv	a0,s3
   164fe:	98dff0ef          	jal	15e8a <_Balloc>
   16502:	84aa                	mv	s1,a0
   16504:	c919                	beqz	a0,1651a <__pow5mult+0xd2>
   16506:	27100713          	li	a4,625
   1650a:	4785                	li	a5,1
   1650c:	cd18                	sw	a4,24(a0)
   1650e:	c95c                	sw	a5,20(a0)
   16510:	06a9b023          	sd	a0,96(s3)
   16514:	00053023          	sd	zero,0(a0)
   16518:	bf91                	j	1646c <__pow5mult+0x24>
   1651a:	66e9                	lui	a3,0x1a
   1651c:	6569                	lui	a0,0x1a
   1651e:	bc868693          	addi	a3,a3,-1080 # 19bc8 <__clzdi2+0x162>
   16522:	c2850513          	addi	a0,a0,-984 # 19c28 <__clzdi2+0x1c2>
   16526:	4601                	li	a2,0
   16528:	14500593          	li	a1,325
   1652c:	63d000ef          	jal	17368 <__assert_func>

0000000000016530 <__lshift>:
   16530:	7139                	addi	sp,sp,-64
   16532:	f04a                	sd	s2,32(sp)
   16534:	0145a903          	lw	s2,20(a1)
   16538:	45dc                	lw	a5,12(a1)
   1653a:	e852                	sd	s4,16(sp)
   1653c:	40565a1b          	sraiw	s4,a2,0x5
   16540:	0149093b          	addw	s2,s2,s4
   16544:	f822                	sd	s0,48(sp)
   16546:	f426                	sd	s1,40(sp)
   16548:	ec4e                	sd	s3,24(sp)
   1654a:	fc06                	sd	ra,56(sp)
   1654c:	0019041b          	addiw	s0,s2,1
   16550:	84ae                	mv	s1,a1
   16552:	89aa                	mv	s3,a0
   16554:	458c                	lw	a1,8(a1)
   16556:	0087d763          	bge	a5,s0,16564 <__lshift+0x34>
   1655a:	0017979b          	slliw	a5,a5,0x1
   1655e:	2585                	addiw	a1,a1,1
   16560:	fe87cde3          	blt	a5,s0,1655a <__lshift+0x2a>
   16564:	854e                	mv	a0,s3
   16566:	e432                	sd	a2,8(sp)
   16568:	923ff0ef          	jal	15e8a <_Balloc>
   1656c:	6622                	ld	a2,8(sp)
   1656e:	cd45                	beqz	a0,16626 <__lshift+0xf6>
   16570:	01850593          	addi	a1,a0,24
   16574:	01405e63          	blez	s4,16590 <__lshift+0x60>
   16578:	006a071b          	addiw	a4,s4,6
   1657c:	070a                	slli	a4,a4,0x2
   1657e:	972a                	add	a4,a4,a0
   16580:	87ae                	mv	a5,a1
   16582:	0791                	addi	a5,a5,4
   16584:	fe07ae23          	sw	zero,-4(a5)
   16588:	fee79de3          	bne	a5,a4,16582 <__lshift+0x52>
   1658c:	0a0a                	slli	s4,s4,0x2
   1658e:	95d2                	add	a1,a1,s4
   16590:	0144a803          	lw	a6,20(s1)
   16594:	01848793          	addi	a5,s1,24
   16598:	8a7d                	andi	a2,a2,31
   1659a:	080a                	slli	a6,a6,0x2
   1659c:	983e                	add	a6,a6,a5
   1659e:	c62d                	beqz	a2,16608 <__lshift+0xd8>
   165a0:	02000313          	li	t1,32
   165a4:	40c3033b          	subw	t1,t1,a2
   165a8:	88ae                	mv	a7,a1
   165aa:	4681                	li	a3,0
   165ac:	4398                	lw	a4,0(a5)
   165ae:	0891                	addi	a7,a7,4
   165b0:	0791                	addi	a5,a5,4
   165b2:	00c7173b          	sllw	a4,a4,a2
   165b6:	8f55                	or	a4,a4,a3
   165b8:	fee8ae23          	sw	a4,-4(a7)
   165bc:	ffc7a683          	lw	a3,-4(a5)
   165c0:	0066d6bb          	srlw	a3,a3,t1
   165c4:	ff07e4e3          	bltu	a5,a6,165ac <__lshift+0x7c>
   165c8:	01948793          	addi	a5,s1,25
   165cc:	4701                	li	a4,0
   165ce:	00f86763          	bltu	a6,a5,165dc <__lshift+0xac>
   165d2:	40980833          	sub	a6,a6,s1
   165d6:	181d                	addi	a6,a6,-25
   165d8:	ffc87713          	andi	a4,a6,-4
   165dc:	95ba                	add	a1,a1,a4
   165de:	c1d4                	sw	a3,4(a1)
   165e0:	c291                	beqz	a3,165e4 <__lshift+0xb4>
   165e2:	8922                	mv	s2,s0
   165e4:	4498                	lw	a4,8(s1)
   165e6:	0689b783          	ld	a5,104(s3)
   165ea:	70e2                	ld	ra,56(sp)
   165ec:	070e                	slli	a4,a4,0x3
   165ee:	97ba                	add	a5,a5,a4
   165f0:	6398                	ld	a4,0(a5)
   165f2:	01252a23          	sw	s2,20(a0)
   165f6:	7442                	ld	s0,48(sp)
   165f8:	e098                	sd	a4,0(s1)
   165fa:	e384                	sd	s1,0(a5)
   165fc:	7902                	ld	s2,32(sp)
   165fe:	74a2                	ld	s1,40(sp)
   16600:	69e2                	ld	s3,24(sp)
   16602:	6a42                	ld	s4,16(sp)
   16604:	6121                	addi	sp,sp,64
   16606:	8082                	ret
   16608:	4398                	lw	a4,0(a5)
   1660a:	0791                	addi	a5,a5,4
   1660c:	0591                	addi	a1,a1,4
   1660e:	fee5ae23          	sw	a4,-4(a1)
   16612:	fd07f9e3          	bgeu	a5,a6,165e4 <__lshift+0xb4>
   16616:	4398                	lw	a4,0(a5)
   16618:	0791                	addi	a5,a5,4
   1661a:	0591                	addi	a1,a1,4
   1661c:	fee5ae23          	sw	a4,-4(a1)
   16620:	ff07e4e3          	bltu	a5,a6,16608 <__lshift+0xd8>
   16624:	b7c1                	j	165e4 <__lshift+0xb4>
   16626:	66e9                	lui	a3,0x1a
   16628:	6569                	lui	a0,0x1a
   1662a:	bc868693          	addi	a3,a3,-1080 # 19bc8 <__clzdi2+0x162>
   1662e:	c2850513          	addi	a0,a0,-984 # 19c28 <__clzdi2+0x1c2>
   16632:	4601                	li	a2,0
   16634:	1de00593          	li	a1,478
   16638:	531000ef          	jal	17368 <__assert_func>

000000000001663c <__mcmp>:
   1663c:	49dc                	lw	a5,20(a1)
   1663e:	862a                	mv	a2,a0
   16640:	4948                	lw	a0,20(a0)
   16642:	9d1d                	subw	a0,a0,a5
   16644:	e515                	bnez	a0,16670 <__mcmp+0x34>
   16646:	078a                	slli	a5,a5,0x2
   16648:	0661                	addi	a2,a2,24
   1664a:	05e1                	addi	a1,a1,24
   1664c:	95be                	add	a1,a1,a5
   1664e:	97b2                	add	a5,a5,a2
   16650:	a019                	j	16656 <__mcmp+0x1a>
   16652:	00f67f63          	bgeu	a2,a5,16670 <__mcmp+0x34>
   16656:	ffc7a683          	lw	a3,-4(a5)
   1665a:	ffc5a703          	lw	a4,-4(a1)
   1665e:	17f1                	addi	a5,a5,-4
   16660:	15f1                	addi	a1,a1,-4
   16662:	fee688e3          	beq	a3,a4,16652 <__mcmp+0x16>
   16666:	4505                	li	a0,1
   16668:	00e6f463          	bgeu	a3,a4,16670 <__mcmp+0x34>
   1666c:	557d                	li	a0,-1
   1666e:	8082                	ret
   16670:	8082                	ret

0000000000016672 <__mdiff>:
   16672:	0145a883          	lw	a7,20(a1)
   16676:	4a5c                	lw	a5,20(a2)
   16678:	7179                	addi	sp,sp,-48
   1667a:	f406                	sd	ra,40(sp)
   1667c:	40f888bb          	subw	a7,a7,a5
   16680:	8f2e                	mv	t5,a1
   16682:	12089563          	bnez	a7,167ac <__mdiff+0x13a>
   16686:	00279693          	slli	a3,a5,0x2
   1668a:	01858813          	addi	a6,a1,24
   1668e:	01860713          	addi	a4,a2,24
   16692:	00d807b3          	add	a5,a6,a3
   16696:	9736                	add	a4,a4,a3
   16698:	a019                	j	1669e <__mdiff+0x2c>
   1669a:	12f87863          	bgeu	a6,a5,167ca <__mdiff+0x158>
   1669e:	ffc7a583          	lw	a1,-4(a5)
   166a2:	ffc72683          	lw	a3,-4(a4)
   166a6:	17f1                	addi	a5,a5,-4
   166a8:	1771                	addi	a4,a4,-4
   166aa:	fed588e3          	beq	a1,a3,1669a <__mdiff+0x28>
   166ae:	12d5f963          	bgeu	a1,a3,167e0 <__mdiff+0x16e>
   166b2:	4885                	li	a7,1
   166b4:	460c                	lw	a1,8(a2)
   166b6:	ec7a                	sd	t5,24(sp)
   166b8:	e846                	sd	a7,16(sp)
   166ba:	e432                	sd	a2,8(sp)
   166bc:	fceff0ef          	jal	15e8a <_Balloc>
   166c0:	6622                	ld	a2,8(sp)
   166c2:	68c2                	ld	a7,16(sp)
   166c4:	6f62                	ld	t5,24(sp)
   166c6:	12050363          	beqz	a0,167ec <__mdiff+0x17a>
   166ca:	014f2f83          	lw	t6,20(t5)
   166ce:	01152823          	sw	a7,16(a0)
   166d2:	01462883          	lw	a7,20(a2)
   166d6:	01860293          	addi	t0,a2,24
   166da:	0f8a                	slli	t6,t6,0x2
   166dc:	00289813          	slli	a6,a7,0x2
   166e0:	018f0313          	addi	t1,t5,24
   166e4:	01850393          	addi	t2,a0,24
   166e8:	9816                	add	a6,a6,t0
   166ea:	9f9a                	add	t6,t6,t1
   166ec:	8e96                	mv	t4,t0
   166ee:	8e1e                	mv	t3,t2
   166f0:	4781                	li	a5,0
   166f2:	000ea683          	lw	a3,0(t4)
   166f6:	00032603          	lw	a2,0(t1)
   166fa:	0e11                	addi	t3,t3,4
   166fc:	03069713          	slli	a4,a3,0x30
   16700:	03061593          	slli	a1,a2,0x30
   16704:	9341                	srli	a4,a4,0x30
   16706:	91c1                	srli	a1,a1,0x30
   16708:	9f0d                	subw	a4,a4,a1
   1670a:	9f3d                	addw	a4,a4,a5
   1670c:	0106d69b          	srliw	a3,a3,0x10
   16710:	0106561b          	srliw	a2,a2,0x10
   16714:	9e91                	subw	a3,a3,a2
   16716:	4107579b          	sraiw	a5,a4,0x10
   1671a:	9fb5                	addw	a5,a5,a3
   1671c:	1742                	slli	a4,a4,0x30
   1671e:	0107969b          	slliw	a3,a5,0x10
   16722:	9341                	srli	a4,a4,0x30
   16724:	8ed9                	or	a3,a3,a4
   16726:	0311                	addi	t1,t1,4
   16728:	fede2e23          	sw	a3,-4(t3)
   1672c:	0e91                	addi	t4,t4,4
   1672e:	4107d79b          	sraiw	a5,a5,0x10
   16732:	fdf360e3          	bltu	t1,t6,166f2 <__mdiff+0x80>
   16736:	019f0613          	addi	a2,t5,25
   1673a:	4701                	li	a4,0
   1673c:	08cff163          	bgeu	t6,a2,167be <__mdiff+0x14c>
   16740:	00570eb3          	add	t4,a4,t0
   16744:	0e91                	addi	t4,t4,4
   16746:	971e                	add	a4,a4,t2
   16748:	40538e33          	sub	t3,t2,t0
   1674c:	8676                	mv	a2,t4
   1674e:	00470f13          	addi	t5,a4,4
   16752:	090efb63          	bgeu	t4,a6,167e8 <__mdiff+0x176>
   16756:	4218                	lw	a4,0(a2)
   16758:	01c60333          	add	t1,a2,t3
   1675c:	0611                	addi	a2,a2,4
   1675e:	03071693          	slli	a3,a4,0x30
   16762:	92c1                	srli	a3,a3,0x30
   16764:	00f705bb          	addw	a1,a4,a5
   16768:	9fb5                	addw	a5,a5,a3
   1676a:	4107d79b          	sraiw	a5,a5,0x10
   1676e:	0107571b          	srliw	a4,a4,0x10
   16772:	9f3d                	addw	a4,a4,a5
   16774:	15c2                	slli	a1,a1,0x30
   16776:	91c1                	srli	a1,a1,0x30
   16778:	0107169b          	slliw	a3,a4,0x10
   1677c:	8ecd                	or	a3,a3,a1
   1677e:	00d32023          	sw	a3,0(t1)
   16782:	4107579b          	sraiw	a5,a4,0x10
   16786:	fd0668e3          	bltu	a2,a6,16756 <__mdiff+0xe4>
   1678a:	fff80793          	addi	a5,a6,-1
   1678e:	41d787b3          	sub	a5,a5,t4
   16792:	9bf1                	andi	a5,a5,-4
   16794:	97fa                	add	a5,a5,t5
   16796:	e691                	bnez	a3,167a2 <__mdiff+0x130>
   16798:	ffc7a703          	lw	a4,-4(a5)
   1679c:	17f1                	addi	a5,a5,-4
   1679e:	38fd                	addiw	a7,a7,-1
   167a0:	df65                	beqz	a4,16798 <__mdiff+0x126>
   167a2:	70a2                	ld	ra,40(sp)
   167a4:	01152a23          	sw	a7,20(a0)
   167a8:	6145                	addi	sp,sp,48
   167aa:	8082                	ret
   167ac:	8746                	mv	a4,a7
   167ae:	4885                	li	a7,1
   167b0:	f00742e3          	bltz	a4,166b4 <__mdiff+0x42>
   167b4:	87b2                	mv	a5,a2
   167b6:	4881                	li	a7,0
   167b8:	862e                	mv	a2,a1
   167ba:	8f3e                	mv	t5,a5
   167bc:	bde5                	j	166b4 <__mdiff+0x42>
   167be:	41ef8fb3          	sub	t6,t6,t5
   167c2:	1f9d                	addi	t6,t6,-25
   167c4:	ffcff713          	andi	a4,t6,-4
   167c8:	bfa5                	j	16740 <__mdiff+0xce>
   167ca:	4581                	li	a1,0
   167cc:	ebeff0ef          	jal	15e8a <_Balloc>
   167d0:	c90d                	beqz	a0,16802 <__mdiff+0x190>
   167d2:	70a2                	ld	ra,40(sp)
   167d4:	4785                	li	a5,1
   167d6:	00052c23          	sw	zero,24(a0)
   167da:	c95c                	sw	a5,20(a0)
   167dc:	6145                	addi	sp,sp,48
   167de:	8082                	ret
   167e0:	87b2                	mv	a5,a2
   167e2:	867a                	mv	a2,t5
   167e4:	8f3e                	mv	t5,a5
   167e6:	b5f9                	j	166b4 <__mdiff+0x42>
   167e8:	87ba                	mv	a5,a4
   167ea:	b775                	j	16796 <__mdiff+0x124>
   167ec:	66e9                	lui	a3,0x1a
   167ee:	6569                	lui	a0,0x1a
   167f0:	bc868693          	addi	a3,a3,-1080 # 19bc8 <__clzdi2+0x162>
   167f4:	c2850513          	addi	a0,a0,-984 # 19c28 <__clzdi2+0x1c2>
   167f8:	4601                	li	a2,0
   167fa:	24500593          	li	a1,581
   167fe:	36b000ef          	jal	17368 <__assert_func>
   16802:	66e9                	lui	a3,0x1a
   16804:	6569                	lui	a0,0x1a
   16806:	bc868693          	addi	a3,a3,-1080 # 19bc8 <__clzdi2+0x162>
   1680a:	c2850513          	addi	a0,a0,-984 # 19c28 <__clzdi2+0x1c2>
   1680e:	4601                	li	a2,0
   16810:	23700593          	li	a1,567
   16814:	355000ef          	jal	17368 <__assert_func>

0000000000016818 <__ulp>:
   16818:	e20507d3          	fmv.x.d	a5,fa0
   1681c:	7ff006b7          	lui	a3,0x7ff00
   16820:	fcc00737          	lui	a4,0xfcc00
   16824:	9381                	srli	a5,a5,0x20
   16826:	8ff5                	and	a5,a5,a3
   16828:	9fb9                	addw	a5,a5,a4
   1682a:	4701                	li	a4,0
   1682c:	00f05963          	blez	a5,1683e <__ulp+0x26>
   16830:	1702                	slli	a4,a4,0x20
   16832:	9301                	srli	a4,a4,0x20
   16834:	1782                	slli	a5,a5,0x20
   16836:	8fd9                	or	a5,a5,a4
   16838:	f2078553          	fmv.d.x	fa0,a5
   1683c:	8082                	ret
   1683e:	40f007bb          	negw	a5,a5
   16842:	4147d79b          	sraiw	a5,a5,0x14
   16846:	474d                	li	a4,19
   16848:	00f74e63          	blt	a4,a5,16864 <__ulp+0x4c>
   1684c:	00080737          	lui	a4,0x80
   16850:	40f757bb          	sraw	a5,a4,a5
   16854:	4701                	li	a4,0
   16856:	1702                	slli	a4,a4,0x20
   16858:	9301                	srli	a4,a4,0x20
   1685a:	1782                	slli	a5,a5,0x20
   1685c:	8fd9                	or	a5,a5,a4
   1685e:	f2078553          	fmv.d.x	fa0,a5
   16862:	8082                	ret
   16864:	fec7869b          	addiw	a3,a5,-20
   16868:	4679                	li	a2,30
   1686a:	4781                	li	a5,0
   1686c:	4705                	li	a4,1
   1686e:	fcd641e3          	blt	a2,a3,16830 <__ulp+0x18>
   16872:	80000737          	lui	a4,0x80000
   16876:	00d7573b          	srlw	a4,a4,a3
   1687a:	1702                	slli	a4,a4,0x20
   1687c:	9301                	srli	a4,a4,0x20
   1687e:	1782                	slli	a5,a5,0x20
   16880:	8fd9                	or	a5,a5,a4
   16882:	f2078553          	fmv.d.x	fa0,a5
   16886:	8082                	ret

0000000000016888 <__b2d>:
   16888:	7139                	addi	sp,sp,-64
   1688a:	f822                	sd	s0,48(sp)
   1688c:	4940                	lw	s0,20(a0)
   1688e:	f04a                	sd	s2,32(sp)
   16890:	01850913          	addi	s2,a0,24
   16894:	040a                	slli	s0,s0,0x2
   16896:	944a                	add	s0,s0,s2
   16898:	f426                	sd	s1,40(sp)
   1689a:	ffc42483          	lw	s1,-4(s0)
   1689e:	ec4e                	sd	s3,24(sp)
   168a0:	e42e                	sd	a1,8(sp)
   168a2:	8526                	mv	a0,s1
   168a4:	fc06                	sd	ra,56(sp)
   168a6:	83bff0ef          	jal	160e0 <__hi0bits>
   168aa:	65a2                	ld	a1,8(sp)
   168ac:	02000793          	li	a5,32
   168b0:	40a7873b          	subw	a4,a5,a0
   168b4:	c198                	sw	a4,0(a1)
   168b6:	4729                	li	a4,10
   168b8:	ffc40993          	addi	s3,s0,-4
   168bc:	06a75863          	bge	a4,a0,1692c <__b2d+0xa4>
   168c0:	ff55061b          	addiw	a2,a0,-11
   168c4:	03397d63          	bgeu	s2,s3,168fe <__b2d+0x76>
   168c8:	ff842703          	lw	a4,-8(s0)
   168cc:	ce0d                	beqz	a2,16906 <__b2d+0x7e>
   168ce:	40c786bb          	subw	a3,a5,a2
   168d2:	00d757bb          	srlw	a5,a4,a3
   168d6:	00c494bb          	sllw	s1,s1,a2
   168da:	8cdd                	or	s1,s1,a5
   168dc:	3ff007b7          	lui	a5,0x3ff00
   168e0:	8cdd                	or	s1,s1,a5
   168e2:	00c7173b          	sllw	a4,a4,a2
   168e6:	ff840613          	addi	a2,s0,-8
   168ea:	02049793          	slli	a5,s1,0x20
   168ee:	02c97163          	bgeu	s2,a2,16910 <__b2d+0x88>
   168f2:	ff442603          	lw	a2,-12(s0)
   168f6:	00d656bb          	srlw	a3,a2,a3
   168fa:	8f55                	or	a4,a4,a3
   168fc:	a811                	j	16910 <__b2d+0x88>
   168fe:	47ad                	li	a5,11
   16900:	4701                	li	a4,0
   16902:	04f51963          	bne	a0,a5,16954 <__b2d+0xcc>
   16906:	3ff007b7          	lui	a5,0x3ff00
   1690a:	8cdd                	or	s1,s1,a5
   1690c:	02049793          	slli	a5,s1,0x20
   16910:	70e2                	ld	ra,56(sp)
   16912:	7442                	ld	s0,48(sp)
   16914:	1702                	slli	a4,a4,0x20
   16916:	9381                	srli	a5,a5,0x20
   16918:	9301                	srli	a4,a4,0x20
   1691a:	1782                	slli	a5,a5,0x20
   1691c:	8fd9                	or	a5,a5,a4
   1691e:	74a2                	ld	s1,40(sp)
   16920:	7902                	ld	s2,32(sp)
   16922:	69e2                	ld	s3,24(sp)
   16924:	f2078553          	fmv.d.x	fa0,a5
   16928:	6121                	addi	sp,sp,64
   1692a:	8082                	ret
   1692c:	46ad                	li	a3,11
   1692e:	9e89                	subw	a3,a3,a0
   16930:	3ff00737          	lui	a4,0x3ff00
   16934:	00d4d7bb          	srlw	a5,s1,a3
   16938:	8fd9                	or	a5,a5,a4
   1693a:	1782                	slli	a5,a5,0x20
   1693c:	4701                	li	a4,0
   1693e:	01397663          	bgeu	s2,s3,1694a <__b2d+0xc2>
   16942:	ff842703          	lw	a4,-8(s0)
   16946:	00d7573b          	srlw	a4,a4,a3
   1694a:	2555                	addiw	a0,a0,21
   1694c:	00a494bb          	sllw	s1,s1,a0
   16950:	8f45                	or	a4,a4,s1
   16952:	bf7d                	j	16910 <__b2d+0x88>
   16954:	3ff007b7          	lui	a5,0x3ff00
   16958:	00c494bb          	sllw	s1,s1,a2
   1695c:	8cdd                	or	s1,s1,a5
   1695e:	02049793          	slli	a5,s1,0x20
   16962:	4701                	li	a4,0
   16964:	b775                	j	16910 <__b2d+0x88>

0000000000016966 <__d2b>:
   16966:	715d                	addi	sp,sp,-80
   16968:	f052                	sd	s4,32(sp)
   1696a:	8a2e                	mv	s4,a1
   1696c:	4585                	li	a1,1
   1696e:	f84a                	sd	s2,48(sp)
   16970:	f44e                	sd	s3,40(sp)
   16972:	e486                	sd	ra,72(sp)
   16974:	e0a2                	sd	s0,64(sp)
   16976:	fc26                	sd	s1,56(sp)
   16978:	e2050953          	fmv.x.d	s2,fa0
   1697c:	89b2                	mv	s3,a2
   1697e:	d0cff0ef          	jal	15e8a <_Balloc>
   16982:	c55d                	beqz	a0,16a30 <__d2b+0xca>
   16984:	42095793          	srai	a5,s2,0x20
   16988:	0147d41b          	srliw	s0,a5,0x14
   1698c:	7ff47413          	andi	s0,s0,2047
   16990:	17b2                	slli	a5,a5,0x2c
   16992:	84aa                	mv	s1,a0
   16994:	93b1                	srli	a5,a5,0x2c
   16996:	c401                	beqz	s0,1699e <__d2b+0x38>
   16998:	00100737          	lui	a4,0x100
   1699c:	8fd9                	or	a5,a5,a4
   1699e:	0009071b          	sext.w	a4,s2
   169a2:	ce3e                	sw	a5,28(sp)
   169a4:	ef1d                	bnez	a4,169e2 <__d2b+0x7c>
   169a6:	0868                	addi	a0,sp,28
   169a8:	fa0ff0ef          	jal	16148 <__lo0bits>
   169ac:	4772                	lw	a4,28(sp)
   169ae:	4785                	li	a5,1
   169b0:	c8dc                	sw	a5,20(s1)
   169b2:	cc98                	sw	a4,24(s1)
   169b4:	0205051b          	addiw	a0,a0,32
   169b8:	c839                	beqz	s0,16a0e <__d2b+0xa8>
   169ba:	bcd4041b          	addiw	s0,s0,-1075
   169be:	9c29                	addw	s0,s0,a0
   169c0:	03500793          	li	a5,53
   169c4:	008a2023          	sw	s0,0(s4)
   169c8:	40a7853b          	subw	a0,a5,a0
   169cc:	60a6                	ld	ra,72(sp)
   169ce:	6406                	ld	s0,64(sp)
   169d0:	00a9a023          	sw	a0,0(s3)
   169d4:	7942                	ld	s2,48(sp)
   169d6:	79a2                	ld	s3,40(sp)
   169d8:	7a02                	ld	s4,32(sp)
   169da:	8526                	mv	a0,s1
   169dc:	74e2                	ld	s1,56(sp)
   169de:	6161                	addi	sp,sp,80
   169e0:	8082                	ret
   169e2:	0828                	addi	a0,sp,24
   169e4:	cc3a                	sw	a4,24(sp)
   169e6:	f62ff0ef          	jal	16148 <__lo0bits>
   169ea:	4772                	lw	a4,28(sp)
   169ec:	46e2                	lw	a3,24(sp)
   169ee:	c909                	beqz	a0,16a00 <__d2b+0x9a>
   169f0:	02000793          	li	a5,32
   169f4:	9f89                	subw	a5,a5,a0
   169f6:	00f717bb          	sllw	a5,a4,a5
   169fa:	8edd                	or	a3,a3,a5
   169fc:	00a7573b          	srlw	a4,a4,a0
   16a00:	00e037b3          	snez	a5,a4
   16a04:	0785                	addi	a5,a5,1 # 3ff00001 <__BSS_END__+0x3fee3ad9>
   16a06:	cc94                	sw	a3,24(s1)
   16a08:	ccd8                	sw	a4,28(s1)
   16a0a:	c8dc                	sw	a5,20(s1)
   16a0c:	f45d                	bnez	s0,169ba <__d2b+0x54>
   16a0e:	00279713          	slli	a4,a5,0x2
   16a12:	bce5051b          	addiw	a0,a0,-1074
   16a16:	00aa2023          	sw	a0,0(s4)
   16a1a:	9726                	add	a4,a4,s1
   16a1c:	4b48                	lw	a0,20(a4)
   16a1e:	e43e                	sd	a5,8(sp)
   16a20:	ec0ff0ef          	jal	160e0 <__hi0bits>
   16a24:	67a2                	ld	a5,8(sp)
   16a26:	0057979b          	slliw	a5,a5,0x5
   16a2a:	40a7853b          	subw	a0,a5,a0
   16a2e:	bf79                	j	169cc <__d2b+0x66>
   16a30:	66e9                	lui	a3,0x1a
   16a32:	6569                	lui	a0,0x1a
   16a34:	bc868693          	addi	a3,a3,-1080 # 19bc8 <__clzdi2+0x162>
   16a38:	c2850513          	addi	a0,a0,-984 # 19c28 <__clzdi2+0x1c2>
   16a3c:	4601                	li	a2,0
   16a3e:	30f00593          	li	a1,783
   16a42:	127000ef          	jal	17368 <__assert_func>

0000000000016a46 <__ratio>:
   16a46:	7139                	addi	sp,sp,-64
   16a48:	f822                	sd	s0,48(sp)
   16a4a:	842e                	mv	s0,a1
   16a4c:	082c                	addi	a1,sp,24
   16a4e:	fc06                	sd	ra,56(sp)
   16a50:	f426                	sd	s1,40(sp)
   16a52:	f04a                	sd	s2,32(sp)
   16a54:	84aa                	mv	s1,a0
   16a56:	e33ff0ef          	jal	16888 <__b2d>
   16a5a:	a02a                	fsd	fa0,0(sp)
   16a5c:	086c                	addi	a1,sp,28
   16a5e:	8522                	mv	a0,s0
   16a60:	6902                	ld	s2,0(sp)
   16a62:	e27ff0ef          	jal	16888 <__b2d>
   16a66:	48d8                	lw	a4,20(s1)
   16a68:	4850                	lw	a2,20(s0)
   16a6a:	47e2                	lw	a5,24(sp)
   16a6c:	46f2                	lw	a3,28(sp)
   16a6e:	9f11                	subw	a4,a4,a2
   16a70:	0057171b          	slliw	a4,a4,0x5
   16a74:	9f95                	subw	a5,a5,a3
   16a76:	a42a                	fsd	fa0,8(sp)
   16a78:	9fb9                	addw	a5,a5,a4
   16a7a:	02f05763          	blez	a5,16aa8 <__ratio+0x62>
   16a7e:	6682                	ld	a3,0(sp)
   16a80:	0147979b          	slliw	a5,a5,0x14
   16a84:	02091713          	slli	a4,s2,0x20
   16a88:	9281                	srli	a3,a3,0x20
   16a8a:	9fb5                	addw	a5,a5,a3
   16a8c:	9301                	srli	a4,a4,0x20
   16a8e:	1782                	slli	a5,a5,0x20
   16a90:	8fd9                	or	a5,a5,a4
   16a92:	e03e                	sd	a5,0(sp)
   16a94:	2782                	fld	fa5,0(sp)
   16a96:	2722                	fld	fa4,8(sp)
   16a98:	70e2                	ld	ra,56(sp)
   16a9a:	7442                	ld	s0,48(sp)
   16a9c:	74a2                	ld	s1,40(sp)
   16a9e:	7902                	ld	s2,32(sp)
   16aa0:	1ae7f553          	fdiv.d	fa0,fa5,fa4
   16aa4:	6121                	addi	sp,sp,64
   16aa6:	8082                	ret
   16aa8:	66a2                	ld	a3,8(sp)
   16aaa:	40f007bb          	negw	a5,a5
   16aae:	00816703          	lwu	a4,8(sp)
   16ab2:	0147979b          	slliw	a5,a5,0x14
   16ab6:	9281                	srli	a3,a3,0x20
   16ab8:	9fb5                	addw	a5,a5,a3
   16aba:	1782                	slli	a5,a5,0x20
   16abc:	8fd9                	or	a5,a5,a4
   16abe:	e43e                	sd	a5,8(sp)
   16ac0:	bfd1                	j	16a94 <__ratio+0x4e>

0000000000016ac2 <_mprec_log10>:
   16ac2:	47dd                	li	a5,23
   16ac4:	00a7db63          	bge	a5,a0,16ada <_mprec_log10+0x18>
   16ac8:	1b01b507          	fld	fa0,432(gp) # 1bed8 <__SDATA_BEGIN__+0x30>
   16acc:	1c81b787          	fld	fa5,456(gp) # 1bef0 <__SDATA_BEGIN__+0x48>
   16ad0:	357d                	addiw	a0,a0,-1
   16ad2:	12f57553          	fmul.d	fa0,fa0,fa5
   16ad6:	fd6d                	bnez	a0,16ad0 <_mprec_log10+0xe>
   16ad8:	8082                	ret
   16ada:	67e9                	lui	a5,0x1a
   16adc:	050e                	slli	a0,a0,0x3
   16ade:	f0878793          	addi	a5,a5,-248 # 19f08 <__mprec_tens>
   16ae2:	97aa                	add	a5,a5,a0
   16ae4:	2388                	fld	fa0,0(a5)
   16ae6:	8082                	ret

0000000000016ae8 <__copybits>:
   16ae8:	4a54                	lw	a3,20(a2)
   16aea:	35fd                	addiw	a1,a1,-1
   16aec:	4055d59b          	sraiw	a1,a1,0x5
   16af0:	2585                	addiw	a1,a1,1
   16af2:	068a                	slli	a3,a3,0x2
   16af4:	01860793          	addi	a5,a2,24
   16af8:	058a                	slli	a1,a1,0x2
   16afa:	96be                	add	a3,a3,a5
   16afc:	95aa                	add	a1,a1,a0
   16afe:	02d7f063          	bgeu	a5,a3,16b1e <__copybits+0x36>
   16b02:	872a                	mv	a4,a0
   16b04:	0007a803          	lw	a6,0(a5)
   16b08:	0791                	addi	a5,a5,4
   16b0a:	0711                	addi	a4,a4,4 # 100004 <__BSS_END__+0xe3adc>
   16b0c:	ff072e23          	sw	a6,-4(a4)
   16b10:	fed7eae3          	bltu	a5,a3,16b04 <__copybits+0x1c>
   16b14:	8e91                	sub	a3,a3,a2
   16b16:	169d                	addi	a3,a3,-25
   16b18:	9af1                	andi	a3,a3,-4
   16b1a:	0511                	addi	a0,a0,4
   16b1c:	9536                	add	a0,a0,a3
   16b1e:	00b57763          	bgeu	a0,a1,16b2c <__copybits+0x44>
   16b22:	0511                	addi	a0,a0,4
   16b24:	fe052e23          	sw	zero,-4(a0)
   16b28:	feb56de3          	bltu	a0,a1,16b22 <__copybits+0x3a>
   16b2c:	8082                	ret

0000000000016b2e <__any_on>:
   16b2e:	4958                	lw	a4,20(a0)
   16b30:	4055d69b          	sraiw	a3,a1,0x5
   16b34:	0561                	addi	a0,a0,24
   16b36:	00d75f63          	bge	a4,a3,16b54 <__any_on+0x26>
   16b3a:	070a                	slli	a4,a4,0x2
   16b3c:	00e507b3          	add	a5,a0,a4
   16b40:	00f57863          	bgeu	a0,a5,16b50 <__any_on+0x22>
   16b44:	ffc7a703          	lw	a4,-4(a5)
   16b48:	17f1                	addi	a5,a5,-4
   16b4a:	db7d                	beqz	a4,16b40 <__any_on+0x12>
   16b4c:	4505                	li	a0,1
   16b4e:	8082                	ret
   16b50:	4501                	li	a0,0
   16b52:	8082                	ret
   16b54:	00269793          	slli	a5,a3,0x2
   16b58:	97aa                	add	a5,a5,a0
   16b5a:	fee6d3e3          	bge	a3,a4,16b40 <__any_on+0x12>
   16b5e:	89fd                	andi	a1,a1,31
   16b60:	d1e5                	beqz	a1,16b40 <__any_on+0x12>
   16b62:	4394                	lw	a3,0(a5)
   16b64:	00b6d73b          	srlw	a4,a3,a1
   16b68:	00b7173b          	sllw	a4,a4,a1
   16b6c:	fed710e3          	bne	a4,a3,16b4c <__any_on+0x1e>
   16b70:	bfc1                	j	16b40 <__any_on+0x12>

0000000000016b72 <_realloc_r>:
   16b72:	1a058a63          	beqz	a1,16d26 <_realloc_r+0x1b4>
   16b76:	7139                	addi	sp,sp,-64
   16b78:	f822                	sd	s0,48(sp)
   16b7a:	f426                	sd	s1,40(sp)
   16b7c:	842e                	mv	s0,a1
   16b7e:	e032                	sd	a2,0(sp)
   16b80:	fc06                	sd	ra,56(sp)
   16b82:	84aa                	mv	s1,a0
   16b84:	b5dfa0ef          	jal	116e0 <__malloc_lock>
   16b88:	6582                	ld	a1,0(sp)
   16b8a:	02e00613          	li	a2,46
   16b8e:	4781                	li	a5,0
   16b90:	01758693          	addi	a3,a1,23
   16b94:	02000713          	li	a4,32
   16b98:	12d66763          	bltu	a2,a3,16cc6 <_realloc_r+0x154>
   16b9c:	00b736b3          	sltu	a3,a4,a1
   16ba0:	8fd5                	or	a5,a5,a3
   16ba2:	12079d63          	bnez	a5,16cdc <_realloc_r+0x16a>
   16ba6:	ff843603          	ld	a2,-8(s0)
   16baa:	ff040893          	addi	a7,s0,-16
   16bae:	ffc67793          	andi	a5,a2,-4
   16bb2:	0ce7df63          	bge	a5,a4,16c90 <_realloc_r+0x11e>
   16bb6:	66ed                	lui	a3,0x1b
   16bb8:	4f068e13          	addi	t3,a3,1264 # 1b4f0 <__malloc_av_>
   16bbc:	010e3803          	ld	a6,16(t3)
   16bc0:	00f88533          	add	a0,a7,a5
   16bc4:	6514                	ld	a3,8(a0)
   16bc6:	16a80363          	beq	a6,a0,16d2c <_realloc_r+0x1ba>
   16bca:	ffe6f813          	andi	a6,a3,-2
   16bce:	982a                	add	a6,a6,a0
   16bd0:	00883803          	ld	a6,8(a6)
   16bd4:	00187813          	andi	a6,a6,1
   16bd8:	12081c63          	bnez	a6,16d10 <_realloc_r+0x19e>
   16bdc:	9af1                	andi	a3,a3,-4
   16bde:	96be                	add	a3,a3,a5
   16be0:	0ae6d363          	bge	a3,a4,16c86 <_realloc_r+0x114>
   16be4:	8a05                	andi	a2,a2,1
   16be6:	ee19                	bnez	a2,16c04 <_realloc_r+0x92>
   16be8:	ff043303          	ld	t1,-16(s0)
   16bec:	40688333          	sub	t1,a7,t1
   16bf0:	00833603          	ld	a2,8(t1)
   16bf4:	9a71                	andi	a2,a2,-4
   16bf6:	96b2                	add	a3,a3,a2
   16bf8:	22e6de63          	bge	a3,a4,16e34 <_realloc_r+0x2c2>
   16bfc:	00c78833          	add	a6,a5,a2
   16c00:	1ce85a63          	bge	a6,a4,16dd4 <_realloc_r+0x262>
   16c04:	8526                	mv	a0,s1
   16c06:	e83e                	sd	a5,16(sp)
   16c08:	e446                	sd	a7,8(sp)
   16c0a:	e03a                	sd	a4,0(sp)
   16c0c:	c88fa0ef          	jal	11094 <_malloc_r>
   16c10:	6702                	ld	a4,0(sp)
   16c12:	68a2                	ld	a7,8(sp)
   16c14:	67c2                	ld	a5,16(sp)
   16c16:	86aa                	mv	a3,a0
   16c18:	30050263          	beqz	a0,16f1c <_realloc_r+0x3aa>
   16c1c:	ff843603          	ld	a2,-8(s0)
   16c20:	ff050593          	addi	a1,a0,-16
   16c24:	9a79                	andi	a2,a2,-2
   16c26:	9646                	add	a2,a2,a7
   16c28:	1ab60163          	beq	a2,a1,16dca <_realloc_r+0x258>
   16c2c:	ff878613          	addi	a2,a5,-8
   16c30:	04800593          	li	a1,72
   16c34:	1ec5ea63          	bltu	a1,a2,16e28 <_realloc_r+0x2b6>
   16c38:	02700513          	li	a0,39
   16c3c:	87b6                	mv	a5,a3
   16c3e:	8722                	mv	a4,s0
   16c40:	00c57e63          	bgeu	a0,a2,16c5c <_realloc_r+0xea>
   16c44:	6018                	ld	a4,0(s0)
   16c46:	03700793          	li	a5,55
   16c4a:	e298                	sd	a4,0(a3)
   16c4c:	6418                	ld	a4,8(s0)
   16c4e:	e698                	sd	a4,8(a3)
   16c50:	24c7e063          	bltu	a5,a2,16e90 <_realloc_r+0x31e>
   16c54:	01040713          	addi	a4,s0,16
   16c58:	01068793          	addi	a5,a3,16
   16c5c:	6310                	ld	a2,0(a4)
   16c5e:	e390                	sd	a2,0(a5)
   16c60:	6710                	ld	a2,8(a4)
   16c62:	e790                	sd	a2,8(a5)
   16c64:	6b18                	ld	a4,16(a4)
   16c66:	eb98                	sd	a4,16(a5)
   16c68:	85a2                	mv	a1,s0
   16c6a:	8526                	mv	a0,s1
   16c6c:	e036                	sd	a3,0(sp)
   16c6e:	9f0fa0ef          	jal	10e5e <_free_r>
   16c72:	8526                	mv	a0,s1
   16c74:	a6ffa0ef          	jal	116e2 <__malloc_unlock>
   16c78:	6682                	ld	a3,0(sp)
   16c7a:	70e2                	ld	ra,56(sp)
   16c7c:	7442                	ld	s0,48(sp)
   16c7e:	74a2                	ld	s1,40(sp)
   16c80:	8536                	mv	a0,a3
   16c82:	6121                	addi	sp,sp,64
   16c84:	8082                	ret
   16c86:	6d10                	ld	a2,24(a0)
   16c88:	690c                	ld	a1,16(a0)
   16c8a:	87b6                	mv	a5,a3
   16c8c:	ed90                	sd	a2,24(a1)
   16c8e:	ea0c                	sd	a1,16(a2)
   16c90:	0088b683          	ld	a3,8(a7)
   16c94:	40e78533          	sub	a0,a5,a4
   16c98:	45fd                	li	a1,31
   16c9a:	8a85                	andi	a3,a3,1
   16c9c:	00f88633          	add	a2,a7,a5
   16ca0:	04a5e763          	bltu	a1,a0,16cee <_realloc_r+0x17c>
   16ca4:	8edd                	or	a3,a3,a5
   16ca6:	00d8b423          	sd	a3,8(a7)
   16caa:	661c                	ld	a5,8(a2)
   16cac:	0017e793          	ori	a5,a5,1
   16cb0:	e61c                	sd	a5,8(a2)
   16cb2:	8526                	mv	a0,s1
   16cb4:	a2ffa0ef          	jal	116e2 <__malloc_unlock>
   16cb8:	86a2                	mv	a3,s0
   16cba:	70e2                	ld	ra,56(sp)
   16cbc:	7442                	ld	s0,48(sp)
   16cbe:	74a2                	ld	s1,40(sp)
   16cc0:	8536                	mv	a0,a3
   16cc2:	6121                	addi	sp,sp,64
   16cc4:	8082                	ret
   16cc6:	01f6d793          	srli	a5,a3,0x1f
   16cca:	ff06f713          	andi	a4,a3,-16
   16cce:	00f037b3          	snez	a5,a5
   16cd2:	00b736b3          	sltu	a3,a4,a1
   16cd6:	8fd5                	or	a5,a5,a3
   16cd8:	ec0787e3          	beqz	a5,16ba6 <_realloc_r+0x34>
   16cdc:	70e2                	ld	ra,56(sp)
   16cde:	7442                	ld	s0,48(sp)
   16ce0:	47b1                	li	a5,12
   16ce2:	c09c                	sw	a5,0(s1)
   16ce4:	4681                	li	a3,0
   16ce6:	74a2                	ld	s1,40(sp)
   16ce8:	8536                	mv	a0,a3
   16cea:	6121                	addi	sp,sp,64
   16cec:	8082                	ret
   16cee:	8ed9                	or	a3,a3,a4
   16cf0:	00d8b423          	sd	a3,8(a7)
   16cf4:	00e885b3          	add	a1,a7,a4
   16cf8:	00156513          	ori	a0,a0,1
   16cfc:	e588                	sd	a0,8(a1)
   16cfe:	661c                	ld	a5,8(a2)
   16d00:	05c1                	addi	a1,a1,16
   16d02:	8526                	mv	a0,s1
   16d04:	0017e793          	ori	a5,a5,1
   16d08:	e61c                	sd	a5,8(a2)
   16d0a:	954fa0ef          	jal	10e5e <_free_r>
   16d0e:	b755                	j	16cb2 <_realloc_r+0x140>
   16d10:	8a05                	andi	a2,a2,1
   16d12:	ee0619e3          	bnez	a2,16c04 <_realloc_r+0x92>
   16d16:	ff043303          	ld	t1,-16(s0)
   16d1a:	40688333          	sub	t1,a7,t1
   16d1e:	00833603          	ld	a2,8(t1)
   16d22:	9a71                	andi	a2,a2,-4
   16d24:	bde1                	j	16bfc <_realloc_r+0x8a>
   16d26:	85b2                	mv	a1,a2
   16d28:	b6cfa06f          	j	11094 <_malloc_r>
   16d2c:	9af1                	andi	a3,a3,-4
   16d2e:	96be                	add	a3,a3,a5
   16d30:	02070513          	addi	a0,a4,32
   16d34:	18a6d663          	bge	a3,a0,16ec0 <_realloc_r+0x34e>
   16d38:	8a05                	andi	a2,a2,1
   16d3a:	ec0615e3          	bnez	a2,16c04 <_realloc_r+0x92>
   16d3e:	ff043303          	ld	t1,-16(s0)
   16d42:	40688333          	sub	t1,a7,t1
   16d46:	00833603          	ld	a2,8(t1)
   16d4a:	9a71                	andi	a2,a2,-4
   16d4c:	00c68833          	add	a6,a3,a2
   16d50:	eaa846e3          	blt	a6,a0,16bfc <_realloc_r+0x8a>
   16d54:	01833683          	ld	a3,24(t1)
   16d58:	01033583          	ld	a1,16(t1)
   16d5c:	ff878613          	addi	a2,a5,-8
   16d60:	04800513          	li	a0,72
   16d64:	ed94                	sd	a3,24(a1)
   16d66:	ea8c                	sd	a1,16(a3)
   16d68:	01030693          	addi	a3,t1,16
   16d6c:	1ec56663          	bltu	a0,a2,16f58 <_realloc_r+0x3e6>
   16d70:	02700593          	li	a1,39
   16d74:	87b6                	mv	a5,a3
   16d76:	00c5ff63          	bgeu	a1,a2,16d94 <_realloc_r+0x222>
   16d7a:	600c                	ld	a1,0(s0)
   16d7c:	03700793          	li	a5,55
   16d80:	00b33823          	sd	a1,16(t1)
   16d84:	640c                	ld	a1,8(s0)
   16d86:	00b33c23          	sd	a1,24(t1)
   16d8a:	20c7e363          	bltu	a5,a2,16f90 <_realloc_r+0x41e>
   16d8e:	0441                	addi	s0,s0,16
   16d90:	02030793          	addi	a5,t1,32
   16d94:	6010                	ld	a2,0(s0)
   16d96:	e390                	sd	a2,0(a5)
   16d98:	6410                	ld	a2,8(s0)
   16d9a:	e790                	sd	a2,8(a5)
   16d9c:	6810                	ld	a2,16(s0)
   16d9e:	eb90                	sd	a2,16(a5)
   16da0:	00e30633          	add	a2,t1,a4
   16da4:	40e807b3          	sub	a5,a6,a4
   16da8:	00ce3823          	sd	a2,16(t3)
   16dac:	0017e793          	ori	a5,a5,1
   16db0:	e61c                	sd	a5,8(a2)
   16db2:	00833783          	ld	a5,8(t1)
   16db6:	8526                	mv	a0,s1
   16db8:	e036                	sd	a3,0(sp)
   16dba:	8b85                	andi	a5,a5,1
   16dbc:	8fd9                	or	a5,a5,a4
   16dbe:	00f33423          	sd	a5,8(t1)
   16dc2:	921fa0ef          	jal	116e2 <__malloc_unlock>
   16dc6:	6682                	ld	a3,0(sp)
   16dc8:	bdcd                	j	16cba <_realloc_r+0x148>
   16dca:	ff853683          	ld	a3,-8(a0)
   16dce:	9af1                	andi	a3,a3,-4
   16dd0:	97b6                	add	a5,a5,a3
   16dd2:	bd7d                	j	16c90 <_realloc_r+0x11e>
   16dd4:	01833683          	ld	a3,24(t1)
   16dd8:	01033583          	ld	a1,16(t1)
   16ddc:	ff878613          	addi	a2,a5,-8
   16de0:	04800513          	li	a0,72
   16de4:	ed94                	sd	a3,24(a1)
   16de6:	ea8c                	sd	a1,16(a3)
   16de8:	01030793          	addi	a5,t1,16
   16dec:	0ac56d63          	bltu	a0,a2,16ea6 <_realloc_r+0x334>
   16df0:	02700593          	li	a1,39
   16df4:	86be                	mv	a3,a5
   16df6:	00c5ff63          	bgeu	a1,a2,16e14 <_realloc_r+0x2a2>
   16dfa:	600c                	ld	a1,0(s0)
   16dfc:	03700693          	li	a3,55
   16e00:	00b33823          	sd	a1,16(t1)
   16e04:	640c                	ld	a1,8(s0)
   16e06:	00b33c23          	sd	a1,24(t1)
   16e0a:	0ec6ec63          	bltu	a3,a2,16f02 <_realloc_r+0x390>
   16e0e:	0441                	addi	s0,s0,16
   16e10:	02030693          	addi	a3,t1,32
   16e14:	6010                	ld	a2,0(s0)
   16e16:	e290                	sd	a2,0(a3)
   16e18:	6410                	ld	a2,8(s0)
   16e1a:	e690                	sd	a2,8(a3)
   16e1c:	6810                	ld	a2,16(s0)
   16e1e:	ea90                	sd	a2,16(a3)
   16e20:	843e                	mv	s0,a5
   16e22:	889a                	mv	a7,t1
   16e24:	87c2                	mv	a5,a6
   16e26:	b5ad                	j	16c90 <_realloc_r+0x11e>
   16e28:	85a2                	mv	a1,s0
   16e2a:	e02a                	sd	a0,0(sp)
   16e2c:	b56fd0ef          	jal	14182 <memmove>
   16e30:	6682                	ld	a3,0(sp)
   16e32:	bd1d                	j	16c68 <_realloc_r+0xf6>
   16e34:	6d0c                	ld	a1,24(a0)
   16e36:	6908                	ld	a0,16(a0)
   16e38:	ff878613          	addi	a2,a5,-8
   16e3c:	04800813          	li	a6,72
   16e40:	ed0c                	sd	a1,24(a0)
   16e42:	e988                	sd	a0,16(a1)
   16e44:	01033503          	ld	a0,16(t1)
   16e48:	01833583          	ld	a1,24(t1)
   16e4c:	01030793          	addi	a5,t1,16
   16e50:	ed0c                	sd	a1,24(a0)
   16e52:	e988                	sd	a0,16(a1)
   16e54:	08c86a63          	bltu	a6,a2,16ee8 <_realloc_r+0x376>
   16e58:	02700513          	li	a0,39
   16e5c:	85be                	mv	a1,a5
   16e5e:	00c57f63          	bgeu	a0,a2,16e7c <_realloc_r+0x30a>
   16e62:	6008                	ld	a0,0(s0)
   16e64:	03700593          	li	a1,55
   16e68:	00a33823          	sd	a0,16(t1)
   16e6c:	6408                	ld	a0,8(s0)
   16e6e:	00a33c23          	sd	a0,24(t1)
   16e72:	0cc5e463          	bltu	a1,a2,16f3a <_realloc_r+0x3c8>
   16e76:	0441                	addi	s0,s0,16
   16e78:	02030593          	addi	a1,t1,32
   16e7c:	6010                	ld	a2,0(s0)
   16e7e:	e190                	sd	a2,0(a1)
   16e80:	6410                	ld	a2,8(s0)
   16e82:	e590                	sd	a2,8(a1)
   16e84:	6810                	ld	a2,16(s0)
   16e86:	e990                	sd	a2,16(a1)
   16e88:	843e                	mv	s0,a5
   16e8a:	889a                	mv	a7,t1
   16e8c:	87b6                	mv	a5,a3
   16e8e:	b509                	j	16c90 <_realloc_r+0x11e>
   16e90:	681c                	ld	a5,16(s0)
   16e92:	ea9c                	sd	a5,16(a3)
   16e94:	6c1c                	ld	a5,24(s0)
   16e96:	ee9c                	sd	a5,24(a3)
   16e98:	08b60863          	beq	a2,a1,16f28 <_realloc_r+0x3b6>
   16e9c:	02040713          	addi	a4,s0,32
   16ea0:	02068793          	addi	a5,a3,32
   16ea4:	bb65                	j	16c5c <_realloc_r+0xea>
   16ea6:	853e                	mv	a0,a5
   16ea8:	85a2                	mv	a1,s0
   16eaa:	ec1a                	sd	t1,24(sp)
   16eac:	e83a                	sd	a4,16(sp)
   16eae:	e442                	sd	a6,8(sp)
   16eb0:	e03e                	sd	a5,0(sp)
   16eb2:	ad0fd0ef          	jal	14182 <memmove>
   16eb6:	6782                	ld	a5,0(sp)
   16eb8:	6822                	ld	a6,8(sp)
   16eba:	6742                	ld	a4,16(sp)
   16ebc:	6362                	ld	t1,24(sp)
   16ebe:	b78d                	j	16e20 <_realloc_r+0x2ae>
   16ec0:	98ba                	add	a7,a7,a4
   16ec2:	40e687b3          	sub	a5,a3,a4
   16ec6:	011e3823          	sd	a7,16(t3)
   16eca:	0017e793          	ori	a5,a5,1
   16ece:	00f8b423          	sd	a5,8(a7)
   16ed2:	ff843783          	ld	a5,-8(s0)
   16ed6:	8526                	mv	a0,s1
   16ed8:	8b85                	andi	a5,a5,1
   16eda:	8fd9                	or	a5,a5,a4
   16edc:	fef43c23          	sd	a5,-8(s0)
   16ee0:	803fa0ef          	jal	116e2 <__malloc_unlock>
   16ee4:	86a2                	mv	a3,s0
   16ee6:	bbd1                	j	16cba <_realloc_r+0x148>
   16ee8:	853e                	mv	a0,a5
   16eea:	85a2                	mv	a1,s0
   16eec:	ec1a                	sd	t1,24(sp)
   16eee:	e83a                	sd	a4,16(sp)
   16ef0:	e436                	sd	a3,8(sp)
   16ef2:	e03e                	sd	a5,0(sp)
   16ef4:	a8efd0ef          	jal	14182 <memmove>
   16ef8:	6782                	ld	a5,0(sp)
   16efa:	66a2                	ld	a3,8(sp)
   16efc:	6742                	ld	a4,16(sp)
   16efe:	6362                	ld	t1,24(sp)
   16f00:	b761                	j	16e88 <_realloc_r+0x316>
   16f02:	6814                	ld	a3,16(s0)
   16f04:	02d33023          	sd	a3,32(t1)
   16f08:	6c14                	ld	a3,24(s0)
   16f0a:	02d33423          	sd	a3,40(t1)
   16f0e:	06a60563          	beq	a2,a0,16f78 <_realloc_r+0x406>
   16f12:	02040413          	addi	s0,s0,32
   16f16:	03030693          	addi	a3,t1,48
   16f1a:	bded                	j	16e14 <_realloc_r+0x2a2>
   16f1c:	e02a                	sd	a0,0(sp)
   16f1e:	8526                	mv	a0,s1
   16f20:	fc2fa0ef          	jal	116e2 <__malloc_unlock>
   16f24:	6682                	ld	a3,0(sp)
   16f26:	bb51                	j	16cba <_realloc_r+0x148>
   16f28:	7010                	ld	a2,32(s0)
   16f2a:	03040713          	addi	a4,s0,48
   16f2e:	03068793          	addi	a5,a3,48
   16f32:	f290                	sd	a2,32(a3)
   16f34:	7410                	ld	a2,40(s0)
   16f36:	f690                	sd	a2,40(a3)
   16f38:	b315                	j	16c5c <_realloc_r+0xea>
   16f3a:	6808                	ld	a0,16(s0)
   16f3c:	04800593          	li	a1,72
   16f40:	02a33023          	sd	a0,32(t1)
   16f44:	6c08                	ld	a0,24(s0)
   16f46:	02a33423          	sd	a0,40(t1)
   16f4a:	06b60063          	beq	a2,a1,16faa <_realloc_r+0x438>
   16f4e:	02040413          	addi	s0,s0,32
   16f52:	03030593          	addi	a1,t1,48
   16f56:	b71d                	j	16e7c <_realloc_r+0x30a>
   16f58:	8536                	mv	a0,a3
   16f5a:	85a2                	mv	a1,s0
   16f5c:	ec1a                	sd	t1,24(sp)
   16f5e:	e83a                	sd	a4,16(sp)
   16f60:	e442                	sd	a6,8(sp)
   16f62:	e036                	sd	a3,0(sp)
   16f64:	a1efd0ef          	jal	14182 <memmove>
   16f68:	67ed                	lui	a5,0x1b
   16f6a:	6362                	ld	t1,24(sp)
   16f6c:	6742                	ld	a4,16(sp)
   16f6e:	6822                	ld	a6,8(sp)
   16f70:	6682                	ld	a3,0(sp)
   16f72:	4f078e13          	addi	t3,a5,1264 # 1b4f0 <__malloc_av_>
   16f76:	b52d                	j	16da0 <_realloc_r+0x22e>
   16f78:	7010                	ld	a2,32(s0)
   16f7a:	04030693          	addi	a3,t1,64
   16f7e:	03040413          	addi	s0,s0,48
   16f82:	02c33823          	sd	a2,48(t1)
   16f86:	ff843603          	ld	a2,-8(s0)
   16f8a:	02c33c23          	sd	a2,56(t1)
   16f8e:	b559                	j	16e14 <_realloc_r+0x2a2>
   16f90:	681c                	ld	a5,16(s0)
   16f92:	02f33023          	sd	a5,32(t1)
   16f96:	6c1c                	ld	a5,24(s0)
   16f98:	02f33423          	sd	a5,40(t1)
   16f9c:	02a60363          	beq	a2,a0,16fc2 <_realloc_r+0x450>
   16fa0:	02040413          	addi	s0,s0,32
   16fa4:	03030793          	addi	a5,t1,48
   16fa8:	b3f5                	j	16d94 <_realloc_r+0x222>
   16faa:	7010                	ld	a2,32(s0)
   16fac:	04030593          	addi	a1,t1,64
   16fb0:	03040413          	addi	s0,s0,48
   16fb4:	02c33823          	sd	a2,48(t1)
   16fb8:	ff843603          	ld	a2,-8(s0)
   16fbc:	02c33c23          	sd	a2,56(t1)
   16fc0:	bd75                	j	16e7c <_realloc_r+0x30a>
   16fc2:	7010                	ld	a2,32(s0)
   16fc4:	04030793          	addi	a5,t1,64
   16fc8:	03040413          	addi	s0,s0,48
   16fcc:	02c33823          	sd	a2,48(t1)
   16fd0:	ff843603          	ld	a2,-8(s0)
   16fd4:	02c33c23          	sd	a2,56(t1)
   16fd8:	bb75                	j	16d94 <_realloc_r+0x222>

0000000000016fda <__smakebuf_r>:
   16fda:	01059783          	lh	a5,16(a1)
   16fde:	0027f713          	andi	a4,a5,2
   16fe2:	cb01                	beqz	a4,16ff2 <__smakebuf_r+0x18>
   16fe4:	07758793          	addi	a5,a1,119
   16fe8:	4705                	li	a4,1
   16fea:	e19c                	sd	a5,0(a1)
   16fec:	ed9c                	sd	a5,24(a1)
   16fee:	d198                	sw	a4,32(a1)
   16ff0:	8082                	ret
   16ff2:	872e                	mv	a4,a1
   16ff4:	01259583          	lh	a1,18(a1)
   16ff8:	7135                	addi	sp,sp,-160
   16ffa:	e922                	sd	s0,144(sp)
   16ffc:	ed06                	sd	ra,152(sp)
   16ffe:	842a                	mv	s0,a0
   17000:	0605c863          	bltz	a1,17070 <__smakebuf_r+0x96>
   17004:	0830                	addi	a2,sp,24
   17006:	e03a                	sd	a4,0(sp)
   17008:	20e000ef          	jal	17216 <_fstat_r>
   1700c:	6702                	ld	a4,0(sp)
   1700e:	04054f63          	bltz	a0,1706c <__smakebuf_r+0x92>
   17012:	40000593          	li	a1,1024
   17016:	8522                	mv	a0,s0
   17018:	e526                	sd	s1,136(sp)
   1701a:	e03a                	sd	a4,0(sp)
   1701c:	44f2                	lw	s1,28(sp)
   1701e:	876fa0ef          	jal	11094 <_malloc_r>
   17022:	6702                	ld	a4,0(sp)
   17024:	01071783          	lh	a5,16(a4)
   17028:	c549                	beqz	a0,170b2 <__smakebuf_r+0xd8>
   1702a:	40000693          	li	a3,1024
   1702e:	0807e793          	ori	a5,a5,128
   17032:	d314                	sw	a3,32(a4)
   17034:	40c4d693          	srai	a3,s1,0xc
   17038:	00f71823          	sh	a5,16(a4)
   1703c:	e308                	sd	a0,0(a4)
   1703e:	ef08                	sd	a0,24(a4)
   17040:	8abd                	andi	a3,a3,15
   17042:	4609                	li	a2,2
   17044:	08c69963          	bne	a3,a2,170d6 <__smakebuf_r+0xfc>
   17048:	01271583          	lh	a1,18(a4)
   1704c:	8522                	mv	a0,s0
   1704e:	e03a                	sd	a4,0(sp)
   17050:	200000ef          	jal	17250 <_isatty_r>
   17054:	6702                	ld	a4,0(sp)
   17056:	6685                	lui	a3,0x1
   17058:	80068693          	addi	a3,a3,-2048 # 800 <exit-0xf920>
   1705c:	01071783          	lh	a5,16(a4)
   17060:	c92d                	beqz	a0,170d2 <__smakebuf_r+0xf8>
   17062:	9bf1                	andi	a5,a5,-4
   17064:	64aa                	ld	s1,136(sp)
   17066:	0017e793          	ori	a5,a5,1
   1706a:	a82d                	j	170a4 <__smakebuf_r+0xca>
   1706c:	01071783          	lh	a5,16(a4)
   17070:	0807f793          	andi	a5,a5,128
   17074:	0017b593          	seqz	a1,a5
   17078:	40b005b3          	neg	a1,a1
   1707c:	3c05f593          	andi	a1,a1,960
   17080:	04058593          	addi	a1,a1,64
   17084:	8522                	mv	a0,s0
   17086:	e43a                	sd	a4,8(sp)
   17088:	e02e                	sd	a1,0(sp)
   1708a:	80afa0ef          	jal	11094 <_malloc_r>
   1708e:	6722                	ld	a4,8(sp)
   17090:	6582                	ld	a1,0(sp)
   17092:	01071783          	lh	a5,16(a4)
   17096:	cd19                	beqz	a0,170b4 <__smakebuf_r+0xda>
   17098:	0807e793          	ori	a5,a5,128
   1709c:	e308                	sd	a0,0(a4)
   1709e:	ef08                	sd	a0,24(a4)
   170a0:	d30c                	sw	a1,32(a4)
   170a2:	4681                	li	a3,0
   170a4:	8fd5                	or	a5,a5,a3
   170a6:	00f71823          	sh	a5,16(a4)
   170aa:	60ea                	ld	ra,152(sp)
   170ac:	644a                	ld	s0,144(sp)
   170ae:	610d                	addi	sp,sp,160
   170b0:	8082                	ret
   170b2:	64aa                	ld	s1,136(sp)
   170b4:	2007f693          	andi	a3,a5,512
   170b8:	faed                	bnez	a3,170aa <__smakebuf_r+0xd0>
   170ba:	9bf1                	andi	a5,a5,-4
   170bc:	07770693          	addi	a3,a4,119
   170c0:	0027e793          	ori	a5,a5,2
   170c4:	4605                	li	a2,1
   170c6:	00f71823          	sh	a5,16(a4)
   170ca:	e314                	sd	a3,0(a4)
   170cc:	ef14                	sd	a3,24(a4)
   170ce:	d310                	sw	a2,32(a4)
   170d0:	bfe9                	j	170aa <__smakebuf_r+0xd0>
   170d2:	64aa                	ld	s1,136(sp)
   170d4:	bfc1                	j	170a4 <__smakebuf_r+0xca>
   170d6:	6685                	lui	a3,0x1
   170d8:	64aa                	ld	s1,136(sp)
   170da:	80068693          	addi	a3,a3,-2048 # 800 <exit-0xf920>
   170de:	b7d9                	j	170a4 <__smakebuf_r+0xca>

00000000000170e0 <__swhatbuf_r>:
   170e0:	87ae                	mv	a5,a1
   170e2:	01259583          	lh	a1,18(a1)
   170e6:	8732                	mv	a4,a2
   170e8:	0605c163          	bltz	a1,1714a <__swhatbuf_r+0x6a>
   170ec:	7135                	addi	sp,sp,-160
   170ee:	e832                	sd	a2,16(sp)
   170f0:	1030                	addi	a2,sp,40
   170f2:	ec36                	sd	a3,24(sp)
   170f4:	e43e                	sd	a5,8(sp)
   170f6:	ed06                	sd	ra,152(sp)
   170f8:	11e000ef          	jal	17216 <_fstat_r>
   170fc:	67a2                	ld	a5,8(sp)
   170fe:	6742                	ld	a4,16(sp)
   17100:	66e2                	ld	a3,24(sp)
   17102:	02054363          	bltz	a0,17128 <__swhatbuf_r+0x48>
   17106:	57b2                	lw	a5,44(sp)
   17108:	65bd                	lui	a1,0xf
   1710a:	6609                	lui	a2,0x2
   1710c:	8fed                	and	a5,a5,a1
   1710e:	8f91                	sub	a5,a5,a2
   17110:	6505                	lui	a0,0x1
   17112:	0017b793          	seqz	a5,a5
   17116:	80050513          	addi	a0,a0,-2048 # 800 <exit-0xf920>
   1711a:	40000613          	li	a2,1024
   1711e:	60ea                	ld	ra,152(sp)
   17120:	c29c                	sw	a5,0(a3)
   17122:	e310                	sd	a2,0(a4)
   17124:	610d                	addi	sp,sp,160
   17126:	8082                	ret
   17128:	0107d783          	lhu	a5,16(a5)
   1712c:	40000613          	li	a2,1024
   17130:	4501                	li	a0,0
   17132:	0807f793          	andi	a5,a5,128
   17136:	d7e5                	beqz	a5,1711e <__swhatbuf_r+0x3e>
   17138:	60ea                	ld	ra,152(sp)
   1713a:	4781                	li	a5,0
   1713c:	c29c                	sw	a5,0(a3)
   1713e:	04000613          	li	a2,64
   17142:	e310                	sd	a2,0(a4)
   17144:	4501                	li	a0,0
   17146:	610d                	addi	sp,sp,160
   17148:	8082                	ret
   1714a:	0107d783          	lhu	a5,16(a5)
   1714e:	40000613          	li	a2,1024
   17152:	4501                	li	a0,0
   17154:	0807f793          	andi	a5,a5,128
   17158:	c789                	beqz	a5,17162 <__swhatbuf_r+0x82>
   1715a:	4781                	li	a5,0
   1715c:	04000613          	li	a2,64
   17160:	4501                	li	a0,0
   17162:	c29c                	sw	a5,0(a3)
   17164:	e310                	sd	a2,0(a4)
   17166:	8082                	ret

0000000000017168 <_setlocale_r>:
   17168:	c21d                	beqz	a2,1718e <_setlocale_r+0x26>
   1716a:	65e9                	lui	a1,0x1a
   1716c:	1101                	addi	sp,sp,-32
   1716e:	c7858593          	addi	a1,a1,-904 # 19c78 <__clzdi2+0x212>
   17172:	8532                	mv	a0,a2
   17174:	e822                	sd	s0,16(sp)
   17176:	ec06                	sd	ra,24(sp)
   17178:	8432                	mv	s0,a2
   1717a:	10c000ef          	jal	17286 <strcmp>
   1717e:	67e9                	lui	a5,0x1a
   17180:	e919                	bnez	a0,17196 <_setlocale_r+0x2e>
   17182:	c7078513          	addi	a0,a5,-912 # 19c70 <__clzdi2+0x20a>
   17186:	60e2                	ld	ra,24(sp)
   17188:	6442                	ld	s0,16(sp)
   1718a:	6105                	addi	sp,sp,32
   1718c:	8082                	ret
   1718e:	67e9                	lui	a5,0x1a
   17190:	c7078513          	addi	a0,a5,-912 # 19c70 <__clzdi2+0x20a>
   17194:	8082                	ret
   17196:	c7078593          	addi	a1,a5,-912
   1719a:	8522                	mv	a0,s0
   1719c:	e43e                	sd	a5,8(sp)
   1719e:	0e8000ef          	jal	17286 <strcmp>
   171a2:	67a2                	ld	a5,8(sp)
   171a4:	dd79                	beqz	a0,17182 <_setlocale_r+0x1a>
   171a6:	65e9                	lui	a1,0x1a
   171a8:	8522                	mv	a0,s0
   171aa:	b9858593          	addi	a1,a1,-1128 # 19b98 <__clzdi2+0x132>
   171ae:	0d8000ef          	jal	17286 <strcmp>
   171b2:	872a                	mv	a4,a0
   171b4:	4501                	li	a0,0
   171b6:	fb61                	bnez	a4,17186 <_setlocale_r+0x1e>
   171b8:	67a2                	ld	a5,8(sp)
   171ba:	b7e1                	j	17182 <_setlocale_r+0x1a>

00000000000171bc <__locale_mb_cur_max>:
   171bc:	1381c503          	lbu	a0,312(gp) # 1be60 <__global_pointer$+0x138>
   171c0:	8082                	ret

00000000000171c2 <setlocale>:
   171c2:	c19d                	beqz	a1,171e8 <setlocale+0x26>
   171c4:	1101                	addi	sp,sp,-32
   171c6:	e822                	sd	s0,16(sp)
   171c8:	852e                	mv	a0,a1
   171ca:	842e                	mv	s0,a1
   171cc:	65e9                	lui	a1,0x1a
   171ce:	c7858593          	addi	a1,a1,-904 # 19c78 <__clzdi2+0x212>
   171d2:	ec06                	sd	ra,24(sp)
   171d4:	0b2000ef          	jal	17286 <strcmp>
   171d8:	67e9                	lui	a5,0x1a
   171da:	e919                	bnez	a0,171f0 <setlocale+0x2e>
   171dc:	c7078513          	addi	a0,a5,-912 # 19c70 <__clzdi2+0x20a>
   171e0:	60e2                	ld	ra,24(sp)
   171e2:	6442                	ld	s0,16(sp)
   171e4:	6105                	addi	sp,sp,32
   171e6:	8082                	ret
   171e8:	67e9                	lui	a5,0x1a
   171ea:	c7078513          	addi	a0,a5,-912 # 19c70 <__clzdi2+0x20a>
   171ee:	8082                	ret
   171f0:	c7078593          	addi	a1,a5,-912
   171f4:	8522                	mv	a0,s0
   171f6:	e43e                	sd	a5,8(sp)
   171f8:	08e000ef          	jal	17286 <strcmp>
   171fc:	67a2                	ld	a5,8(sp)
   171fe:	dd79                	beqz	a0,171dc <setlocale+0x1a>
   17200:	65e9                	lui	a1,0x1a
   17202:	8522                	mv	a0,s0
   17204:	b9858593          	addi	a1,a1,-1128 # 19b98 <__clzdi2+0x132>
   17208:	07e000ef          	jal	17286 <strcmp>
   1720c:	872a                	mv	a4,a0
   1720e:	4501                	li	a0,0
   17210:	fb61                	bnez	a4,171e0 <setlocale+0x1e>
   17212:	67a2                	ld	a5,8(sp)
   17214:	b7e1                	j	171dc <setlocale+0x1a>

0000000000017216 <_fstat_r>:
   17216:	1101                	addi	sp,sp,-32
   17218:	87ae                	mv	a5,a1
   1721a:	e822                	sd	s0,16(sp)
   1721c:	e426                	sd	s1,8(sp)
   1721e:	85b2                	mv	a1,a2
   17220:	84aa                	mv	s1,a0
   17222:	853e                	mv	a0,a5
   17224:	ec06                	sd	ra,24(sp)
   17226:	2001ac23          	sw	zero,536(gp) # 1bf40 <errno>
   1722a:	476010ef          	jal	186a0 <_fstat>
   1722e:	57fd                	li	a5,-1
   17230:	00f50763          	beq	a0,a5,1723e <_fstat_r+0x28>
   17234:	60e2                	ld	ra,24(sp)
   17236:	6442                	ld	s0,16(sp)
   17238:	64a2                	ld	s1,8(sp)
   1723a:	6105                	addi	sp,sp,32
   1723c:	8082                	ret
   1723e:	2181a783          	lw	a5,536(gp) # 1bf40 <errno>
   17242:	dbed                	beqz	a5,17234 <_fstat_r+0x1e>
   17244:	60e2                	ld	ra,24(sp)
   17246:	6442                	ld	s0,16(sp)
   17248:	c09c                	sw	a5,0(s1)
   1724a:	64a2                	ld	s1,8(sp)
   1724c:	6105                	addi	sp,sp,32
   1724e:	8082                	ret

0000000000017250 <_isatty_r>:
   17250:	1101                	addi	sp,sp,-32
   17252:	e822                	sd	s0,16(sp)
   17254:	e426                	sd	s1,8(sp)
   17256:	84aa                	mv	s1,a0
   17258:	852e                	mv	a0,a1
   1725a:	ec06                	sd	ra,24(sp)
   1725c:	2001ac23          	sw	zero,536(gp) # 1bf40 <errno>
   17260:	486010ef          	jal	186e6 <_isatty>
   17264:	57fd                	li	a5,-1
   17266:	00f50763          	beq	a0,a5,17274 <_isatty_r+0x24>
   1726a:	60e2                	ld	ra,24(sp)
   1726c:	6442                	ld	s0,16(sp)
   1726e:	64a2                	ld	s1,8(sp)
   17270:	6105                	addi	sp,sp,32
   17272:	8082                	ret
   17274:	2181a783          	lw	a5,536(gp) # 1bf40 <errno>
   17278:	dbed                	beqz	a5,1726a <_isatty_r+0x1a>
   1727a:	60e2                	ld	ra,24(sp)
   1727c:	6442                	ld	s0,16(sp)
   1727e:	c09c                	sw	a5,0(s1)
   17280:	64a2                	ld	s1,8(sp)
   17282:	6105                	addi	sp,sp,32
   17284:	8082                	ret

0000000000017286 <strcmp>:
   17286:	53fd                	li	t2,-1
   17288:	00005797          	auipc	a5,0x5
   1728c:	c887b783          	ld	a5,-888(a5) # 1bf10 <mask>
   17290:	6110                	ld	a2,0(a0)
   17292:	6194                	ld	a3,0(a1)
   17294:	00f67733          	and	a4,a2,a5
   17298:	00f66333          	or	t1,a2,a5
   1729c:	973e                	add	a4,a4,a5
   1729e:	00676733          	or	a4,a4,t1
   172a2:	0a771963          	bne	a4,t2,17354 <strcmp+0xce>
   172a6:	02d61e63          	bne	a2,a3,172e2 <strcmp+0x5c>
   172aa:	6510                	ld	a2,8(a0)
   172ac:	6594                	ld	a3,8(a1)
   172ae:	00f67733          	and	a4,a2,a5
   172b2:	00f66333          	or	t1,a2,a5
   172b6:	973e                	add	a4,a4,a5
   172b8:	00676733          	or	a4,a4,t1
   172bc:	08771a63          	bne	a4,t2,17350 <strcmp+0xca>
   172c0:	02d61163          	bne	a2,a3,172e2 <strcmp+0x5c>
   172c4:	6910                	ld	a2,16(a0)
   172c6:	6994                	ld	a3,16(a1)
   172c8:	00f67733          	and	a4,a2,a5
   172cc:	00f66333          	or	t1,a2,a5
   172d0:	973e                	add	a4,a4,a5
   172d2:	00676733          	or	a4,a4,t1
   172d6:	08771363          	bne	a4,t2,1735c <strcmp+0xd6>
   172da:	0561                	addi	a0,a0,24
   172dc:	05e1                	addi	a1,a1,24
   172de:	fad609e3          	beq	a2,a3,17290 <strcmp+0xa>
   172e2:	03061713          	slli	a4,a2,0x30
   172e6:	03069793          	slli	a5,a3,0x30
   172ea:	02f71863          	bne	a4,a5,1731a <strcmp+0x94>
   172ee:	02061713          	slli	a4,a2,0x20
   172f2:	02069793          	slli	a5,a3,0x20
   172f6:	02f71263          	bne	a4,a5,1731a <strcmp+0x94>
   172fa:	01061713          	slli	a4,a2,0x10
   172fe:	01069793          	slli	a5,a3,0x10
   17302:	00f71c63          	bne	a4,a5,1731a <strcmp+0x94>
   17306:	03065713          	srli	a4,a2,0x30
   1730a:	0306d793          	srli	a5,a3,0x30
   1730e:	40f70533          	sub	a0,a4,a5
   17312:	0ff57593          	zext.b	a1,a0
   17316:	e991                	bnez	a1,1732a <strcmp+0xa4>
   17318:	8082                	ret
   1731a:	9341                	srli	a4,a4,0x30
   1731c:	93c1                	srli	a5,a5,0x30
   1731e:	40f70533          	sub	a0,a4,a5
   17322:	0ff57593          	zext.b	a1,a0
   17326:	e191                	bnez	a1,1732a <strcmp+0xa4>
   17328:	8082                	ret
   1732a:	0ff77713          	zext.b	a4,a4
   1732e:	0ff7f793          	zext.b	a5,a5
   17332:	40f70533          	sub	a0,a4,a5
   17336:	8082                	ret
   17338:	00054603          	lbu	a2,0(a0)
   1733c:	0005c683          	lbu	a3,0(a1)
   17340:	0505                	addi	a0,a0,1
   17342:	0585                	addi	a1,a1,1
   17344:	00d61363          	bne	a2,a3,1734a <strcmp+0xc4>
   17348:	fa65                	bnez	a2,17338 <strcmp+0xb2>
   1734a:	40d60533          	sub	a0,a2,a3
   1734e:	8082                	ret
   17350:	0521                	addi	a0,a0,8
   17352:	05a1                	addi	a1,a1,8
   17354:	fed612e3          	bne	a2,a3,17338 <strcmp+0xb2>
   17358:	4501                	li	a0,0
   1735a:	8082                	ret
   1735c:	0541                	addi	a0,a0,16
   1735e:	05c1                	addi	a1,a1,16
   17360:	fcd61ce3          	bne	a2,a3,17338 <strcmp+0xb2>
   17364:	4501                	li	a0,0
   17366:	8082                	ret

0000000000017368 <__assert_func>:
   17368:	1f81b783          	ld	a5,504(gp) # 1bf20 <_impure_ptr>
   1736c:	1141                	addi	sp,sp,-16
   1736e:	8832                	mv	a6,a2
   17370:	e406                	sd	ra,8(sp)
   17372:	832a                	mv	t1,a0
   17374:	872e                	mv	a4,a1
   17376:	6f88                	ld	a0,24(a5)
   17378:	8636                	mv	a2,a3
   1737a:	00080d63          	beqz	a6,17394 <__assert_func+0x2c>
   1737e:	67e9                	lui	a5,0x1a
   17380:	c8878793          	addi	a5,a5,-888 # 19c88 <__clzdi2+0x222>
   17384:	65e9                	lui	a1,0x1a
   17386:	869a                	mv	a3,t1
   17388:	c9858593          	addi	a1,a1,-872 # 19c98 <__clzdi2+0x232>
   1738c:	150000ef          	jal	174dc <fiprintf>
   17390:	783000ef          	jal	18312 <abort>
   17394:	67e9                	lui	a5,0x1a
   17396:	b9878793          	addi	a5,a5,-1128 # 19b98 <__clzdi2+0x132>
   1739a:	883e                	mv	a6,a5
   1739c:	b7e5                	j	17384 <__assert_func+0x1c>

000000000001739e <__assert>:
   1739e:	1141                	addi	sp,sp,-16
   173a0:	86b2                	mv	a3,a2
   173a2:	4601                	li	a2,0
   173a4:	e406                	sd	ra,8(sp)
   173a6:	fc3ff0ef          	jal	17368 <__assert_func>

00000000000173aa <_calloc_r>:
   173aa:	02c5b7b3          	mulhu	a5,a1,a2
   173ae:	1101                	addi	sp,sp,-32
   173b0:	ec06                	sd	ra,24(sp)
   173b2:	02c585b3          	mul	a1,a1,a2
   173b6:	efb5                	bnez	a5,17432 <_calloc_r+0x88>
   173b8:	cddf90ef          	jal	11094 <_malloc_r>
   173bc:	87aa                	mv	a5,a0
   173be:	c521                	beqz	a0,17406 <_calloc_r+0x5c>
   173c0:	ff853603          	ld	a2,-8(a0)
   173c4:	04800693          	li	a3,72
   173c8:	9a71                	andi	a2,a2,-4
   173ca:	1661                	addi	a2,a2,-8 # 1ff8 <exit-0xe128>
   173cc:	04c6e163          	bltu	a3,a2,1740e <_calloc_r+0x64>
   173d0:	02700593          	li	a1,39
   173d4:	872a                	mv	a4,a0
   173d6:	02c5f263          	bgeu	a1,a2,173fa <_calloc_r+0x50>
   173da:	00053023          	sd	zero,0(a0)
   173de:	00053423          	sd	zero,8(a0)
   173e2:	03700713          	li	a4,55
   173e6:	02c77d63          	bgeu	a4,a2,17420 <_calloc_r+0x76>
   173ea:	00053823          	sd	zero,16(a0)
   173ee:	00053c23          	sd	zero,24(a0)
   173f2:	02050713          	addi	a4,a0,32
   173f6:	04d60763          	beq	a2,a3,17444 <_calloc_r+0x9a>
   173fa:	00073023          	sd	zero,0(a4)
   173fe:	00073423          	sd	zero,8(a4)
   17402:	00073823          	sd	zero,16(a4)
   17406:	60e2                	ld	ra,24(sp)
   17408:	853e                	mv	a0,a5
   1740a:	6105                	addi	sp,sp,32
   1740c:	8082                	ret
   1740e:	4581                	li	a1,0
   17410:	e42a                	sd	a0,8(sp)
   17412:	e66f90ef          	jal	10a78 <memset>
   17416:	67a2                	ld	a5,8(sp)
   17418:	60e2                	ld	ra,24(sp)
   1741a:	853e                	mv	a0,a5
   1741c:	6105                	addi	sp,sp,32
   1741e:	8082                	ret
   17420:	01050713          	addi	a4,a0,16
   17424:	00073023          	sd	zero,0(a4)
   17428:	00073423          	sd	zero,8(a4)
   1742c:	00073823          	sd	zero,16(a4)
   17430:	bfd9                	j	17406 <_calloc_r+0x5c>
   17432:	6db000ef          	jal	1830c <__errno>
   17436:	60e2                	ld	ra,24(sp)
   17438:	47b1                	li	a5,12
   1743a:	c11c                	sw	a5,0(a0)
   1743c:	4781                	li	a5,0
   1743e:	853e                	mv	a0,a5
   17440:	6105                	addi	sp,sp,32
   17442:	8082                	ret
   17444:	02053023          	sd	zero,32(a0)
   17448:	02053423          	sd	zero,40(a0)
   1744c:	03050713          	addi	a4,a0,48
   17450:	b76d                	j	173fa <_calloc_r+0x50>

0000000000017452 <_mbtowc_r>:
   17452:	0c01b783          	ld	a5,192(gp) # 1bde8 <__global_pointer$+0xc0>
   17456:	8782                	jr	a5

0000000000017458 <__ascii_mbtowc>:
   17458:	cd89                	beqz	a1,17472 <__ascii_mbtowc+0x1a>
   1745a:	4501                	li	a0,0
   1745c:	ca11                	beqz	a2,17470 <__ascii_mbtowc+0x18>
   1745e:	ca85                	beqz	a3,1748e <__ascii_mbtowc+0x36>
   17460:	00064783          	lbu	a5,0(a2)
   17464:	c19c                	sw	a5,0(a1)
   17466:	00064503          	lbu	a0,0(a2)
   1746a:	00a03533          	snez	a0,a0
   1746e:	8082                	ret
   17470:	8082                	ret
   17472:	1141                	addi	sp,sp,-16
   17474:	006c                	addi	a1,sp,12
   17476:	4501                	li	a0,0
   17478:	ca09                	beqz	a2,1748a <__ascii_mbtowc+0x32>
   1747a:	ce81                	beqz	a3,17492 <__ascii_mbtowc+0x3a>
   1747c:	00064783          	lbu	a5,0(a2)
   17480:	c19c                	sw	a5,0(a1)
   17482:	00064503          	lbu	a0,0(a2)
   17486:	00a03533          	snez	a0,a0
   1748a:	0141                	addi	sp,sp,16
   1748c:	8082                	ret
   1748e:	5579                	li	a0,-2
   17490:	8082                	ret
   17492:	5579                	li	a0,-2
   17494:	bfdd                	j	1748a <__ascii_mbtowc+0x32>

0000000000017496 <_wctomb_r>:
   17496:	0b81b783          	ld	a5,184(gp) # 1bde0 <__global_pointer$+0xb8>
   1749a:	8782                	jr	a5

000000000001749c <__ascii_wctomb>:
   1749c:	c989                	beqz	a1,174ae <__ascii_wctomb+0x12>
   1749e:	0ff00793          	li	a5,255
   174a2:	00c7e863          	bltu	a5,a2,174b2 <__ascii_wctomb+0x16>
   174a6:	00c58023          	sb	a2,0(a1)
   174aa:	4505                	li	a0,1
   174ac:	8082                	ret
   174ae:	4501                	li	a0,0
   174b0:	8082                	ret
   174b2:	08a00793          	li	a5,138
   174b6:	c11c                	sw	a5,0(a0)
   174b8:	557d                	li	a0,-1
   174ba:	8082                	ret

00000000000174bc <_fiprintf_r>:
   174bc:	715d                	addi	sp,sp,-80
   174be:	02810313          	addi	t1,sp,40
   174c2:	f436                	sd	a3,40(sp)
   174c4:	869a                	mv	a3,t1
   174c6:	ec06                	sd	ra,24(sp)
   174c8:	f83a                	sd	a4,48(sp)
   174ca:	fc3e                	sd	a5,56(sp)
   174cc:	e0c2                	sd	a6,64(sp)
   174ce:	e4c6                	sd	a7,72(sp)
   174d0:	e41a                	sd	t1,8(sp)
   174d2:	038000ef          	jal	1750a <_vfiprintf_r>
   174d6:	60e2                	ld	ra,24(sp)
   174d8:	6161                	addi	sp,sp,80
   174da:	8082                	ret

00000000000174dc <fiprintf>:
   174dc:	715d                	addi	sp,sp,-80
   174de:	8eaa                	mv	t4,a0
   174e0:	1f81b503          	ld	a0,504(gp) # 1bf20 <_impure_ptr>
   174e4:	8e2e                	mv	t3,a1
   174e6:	02010313          	addi	t1,sp,32
   174ea:	f032                	sd	a2,32(sp)
   174ec:	f436                	sd	a3,40(sp)
   174ee:	85f6                	mv	a1,t4
   174f0:	8672                	mv	a2,t3
   174f2:	869a                	mv	a3,t1
   174f4:	ec06                	sd	ra,24(sp)
   174f6:	f83a                	sd	a4,48(sp)
   174f8:	fc3e                	sd	a5,56(sp)
   174fa:	e0c2                	sd	a6,64(sp)
   174fc:	e4c6                	sd	a7,72(sp)
   174fe:	e41a                	sd	t1,8(sp)
   17500:	00a000ef          	jal	1750a <_vfiprintf_r>
   17504:	60e2                	ld	ra,24(sp)
   17506:	6161                	addi	sp,sp,80
   17508:	8082                	ret

000000000001750a <_vfiprintf_r>:
   1750a:	7145                	addi	sp,sp,-464
   1750c:	f74e                	sd	s3,424(sp)
   1750e:	e362                	sd	s8,384(sp)
   17510:	f6ee                	sd	s11,360(sp)
   17512:	e786                	sd	ra,456(sp)
   17514:	e02a                	sd	a0,0(sp)
   17516:	8db2                	mv	s11,a2
   17518:	8c36                	mv	s8,a3
   1751a:	89ae                	mv	s3,a1
   1751c:	c501                	beqz	a0,17524 <_vfiprintf_r+0x1a>
   1751e:	653c                	ld	a5,72(a0)
   17520:	36078ae3          	beqz	a5,18094 <_vfiprintf_r+0xb8a>
   17524:	01099783          	lh	a5,16(s3)
   17528:	0ac9a703          	lw	a4,172(s3)
   1752c:	6609                	lui	a2,0x2
   1752e:	03279693          	slli	a3,a5,0x32
   17532:	2606c563          	bltz	a3,1779c <_vfiprintf_r+0x292>
   17536:	76f9                	lui	a3,0xffffe
   17538:	8fd1                	or	a5,a5,a2
   1753a:	16fd                	addi	a3,a3,-1 # ffffffffffffdfff <__BSS_END__+0xfffffffffffe1ad7>
   1753c:	8f75                	and	a4,a4,a3
   1753e:	00f99823          	sh	a5,16(s3)
   17542:	0107979b          	slliw	a5,a5,0x10
   17546:	4107d79b          	sraiw	a5,a5,0x10
   1754a:	0ae9a623          	sw	a4,172(s3)
   1754e:	0087f713          	andi	a4,a5,8
   17552:	1c070863          	beqz	a4,17722 <_vfiprintf_r+0x218>
   17556:	0189b703          	ld	a4,24(s3)
   1755a:	1c070463          	beqz	a4,17722 <_vfiprintf_r+0x218>
   1755e:	8be9                	andi	a5,a5,26
   17560:	4729                	li	a4,10
   17562:	1ce78b63          	beq	a5,a4,17738 <_vfiprintf_r+0x22e>
   17566:	6769                	lui	a4,0x1a
   17568:	ef56                	sd	s5,408(sp)
   1756a:	e75e                	sd	s7,392(sp)
   1756c:	0e010a93          	addi	s5,sp,224
   17570:	6be9                	lui	s7,0x1a
   17572:	0d470713          	addi	a4,a4,212 # 1a0d4 <_ctype_+0x104>
   17576:	e3a2                	sd	s0,448(sp)
   17578:	ff26                	sd	s1,440(sp)
   1757a:	fb4a                	sd	s2,432(sp)
   1757c:	f352                	sd	s4,416(sp)
   1757e:	eb5a                	sd	s6,400(sp)
   17580:	fee6                	sd	s9,376(sp)
   17582:	faea                	sd	s10,368(sp)
   17584:	f882                	sd	zero,112(sp)
   17586:	d482                	sw	zero,104(sp)
   17588:	f0d6                	sd	s5,96(sp)
   1758a:	87d6                	mv	a5,s5
   1758c:	ec3a                	sd	a4,24(sp)
   1758e:	240b8b93          	addi	s7,s7,576 # 1a240 <zeroes.0>
   17592:	f802                	sd	zero,48(sp)
   17594:	e082                	sd	zero,64(sp)
   17596:	fc02                	sd	zero,56(sp)
   17598:	e402                	sd	zero,8(sp)
   1759a:	4441                	li	s0,16
   1759c:	000dc583          	lbu	a1,0(s11)
   175a0:	84ee                	mv	s1,s11
   175a2:	fdb58693          	addi	a3,a1,-37
   175a6:	00d036b3          	snez	a3,a3
   175aa:	00b03733          	snez	a4,a1
   175ae:	8f75                	and	a4,a4,a3
   175b0:	c331                	beqz	a4,175f4 <_vfiprintf_r+0xea>
   175b2:	0014c583          	lbu	a1,1(s1)
   175b6:	0485                	addi	s1,s1,1
   175b8:	fdb58693          	addi	a3,a1,-37
   175bc:	00d036b3          	snez	a3,a3
   175c0:	00b03733          	snez	a4,a1
   175c4:	8f75                	and	a4,a4,a3
   175c6:	f775                	bnez	a4,175b2 <_vfiprintf_r+0xa8>
   175c8:	41b4893b          	subw	s2,s1,s11
   175cc:	02090463          	beqz	s2,175f4 <_vfiprintf_r+0xea>
   175d0:	76c6                	ld	a3,112(sp)
   175d2:	5726                	lw	a4,104(sp)
   175d4:	01b7b023          	sd	s11,0(a5)
   175d8:	96ca                	add	a3,a3,s2
   175da:	2705                	addiw	a4,a4,1
   175dc:	0127b423          	sd	s2,8(a5)
   175e0:	f8b6                	sd	a3,112(sp)
   175e2:	d4ba                	sw	a4,104(sp)
   175e4:	469d                	li	a3,7
   175e6:	07c1                	addi	a5,a5,16
   175e8:	16e6c763          	blt	a3,a4,17756 <_vfiprintf_r+0x24c>
   175ec:	6722                	ld	a4,8(sp)
   175ee:	0127073b          	addw	a4,a4,s2
   175f2:	e43a                	sd	a4,8(sp)
   175f4:	16058b63          	beqz	a1,1776a <_vfiprintf_r+0x260>
   175f8:	0014c703          	lbu	a4,1(s1)
   175fc:	00148d93          	addi	s11,s1,1
   17600:	04010ba3          	sb	zero,87(sp)
   17604:	58fd                	li	a7,-1
   17606:	4481                	li	s1,0
   17608:	4c81                	li	s9,0
   1760a:	05a00913          	li	s2,90
   1760e:	0d85                	addi	s11,s11,1
   17610:	2701                	sext.w	a4,a4
   17612:	fe07069b          	addiw	a3,a4,-32
   17616:	04d96263          	bltu	s2,a3,1765a <_vfiprintf_r+0x150>
   1761a:	02069613          	slli	a2,a3,0x20
   1761e:	01e65693          	srli	a3,a2,0x1e
   17622:	6662                	ld	a2,24(sp)
   17624:	96b2                	add	a3,a3,a2
   17626:	4294                	lw	a3,0(a3)
   17628:	8682                	jr	a3
   1762a:	4481                	li	s1,0
   1762c:	4525                	li	a0,9
   1762e:	000dc603          	lbu	a2,0(s11)
   17632:	0024969b          	slliw	a3,s1,0x2
   17636:	9ea5                	addw	a3,a3,s1
   17638:	fd07071b          	addiw	a4,a4,-48
   1763c:	0016969b          	slliw	a3,a3,0x1
   17640:	fd06059b          	addiw	a1,a2,-48 # 1fd0 <exit-0xe150>
   17644:	0d85                	addi	s11,s11,1
   17646:	00d704bb          	addw	s1,a4,a3
   1764a:	0006071b          	sext.w	a4,a2
   1764e:	feb570e3          	bgeu	a0,a1,1762e <_vfiprintf_r+0x124>
   17652:	fe07069b          	addiw	a3,a4,-32
   17656:	fcd972e3          	bgeu	s2,a3,1761a <_vfiprintf_r+0x110>
   1765a:	10070863          	beqz	a4,1776a <_vfiprintf_r+0x260>
   1765e:	4b05                	li	s6,1
   17660:	06e10c23          	sb	a4,120(sp)
   17664:	04010ba3          	sb	zero,87(sp)
   17668:	895a                	mv	s2,s6
   1766a:	4881                	li	a7,0
   1766c:	07810a13          	addi	s4,sp,120
   17670:	75c6                	ld	a1,112(sp)
   17672:	5626                	lw	a2,104(sp)
   17674:	084cff93          	andi	t6,s9,132
   17678:	86ae                	mv	a3,a1
   1767a:	8732                	mv	a4,a2
   1767c:	040f9663          	bnez	t6,176c8 <_vfiprintf_r+0x1be>
   17680:	41248d3b          	subw	s10,s1,s2
   17684:	45a04a63          	bgtz	s10,17ad8 <_vfiprintf_r+0x5ce>
   17688:	05714603          	lbu	a2,87(sp)
   1768c:	c231                	beqz	a2,176d0 <_vfiprintf_r+0x1c6>
   1768e:	4f81                	li	t6,0
   17690:	f402                	sd	zero,40(sp)
   17692:	05710613          	addi	a2,sp,87
   17696:	e390                	sd	a2,0(a5)
   17698:	0685                	addi	a3,a3,1
   1769a:	4605                	li	a2,1
   1769c:	2705                	addiw	a4,a4,1
   1769e:	e790                	sd	a2,8(a5)
   176a0:	f8b6                	sd	a3,112(sp)
   176a2:	d4ba                	sw	a4,104(sp)
   176a4:	461d                	li	a2,7
   176a6:	07c1                	addi	a5,a5,16
   176a8:	76e64763          	blt	a2,a4,17e16 <_vfiprintf_r+0x90c>
   176ac:	7622                	ld	a2,40(sp)
   176ae:	ce09                	beqz	a2,176c8 <_vfiprintf_r+0x1be>
   176b0:	08b0                	addi	a2,sp,88
   176b2:	e390                	sd	a2,0(a5)
   176b4:	0689                	addi	a3,a3,2
   176b6:	4609                	li	a2,2
   176b8:	2705                	addiw	a4,a4,1
   176ba:	e790                	sd	a2,8(a5)
   176bc:	f8b6                	sd	a3,112(sp)
   176be:	d4ba                	sw	a4,104(sp)
   176c0:	461d                	li	a2,7
   176c2:	07c1                	addi	a5,a5,16
   176c4:	72e64a63          	blt	a2,a4,17df8 <_vfiprintf_r+0x8ee>
   176c8:	08000613          	li	a2,128
   176cc:	60cf8563          	beq	t6,a2,17cd6 <_vfiprintf_r+0x7cc>
   176d0:	41688d3b          	subw	s10,a7,s6
   176d4:	69a04963          	bgtz	s10,17d66 <_vfiprintf_r+0x85c>
   176d8:	96da                	add	a3,a3,s6
   176da:	2705                	addiw	a4,a4,1
   176dc:	0147b023          	sd	s4,0(a5)
   176e0:	0167b423          	sd	s6,8(a5)
   176e4:	f8b6                	sd	a3,112(sp)
   176e6:	d4ba                	sw	a4,104(sp)
   176e8:	461d                	li	a2,7
   176ea:	07c1                	addi	a5,a5,16
   176ec:	6ee64463          	blt	a2,a4,17dd4 <_vfiprintf_r+0x8ca>
   176f0:	004cf313          	andi	t1,s9,4
   176f4:	00030663          	beqz	t1,17700 <_vfiprintf_r+0x1f6>
   176f8:	41248b3b          	subw	s6,s1,s2
   176fc:	73604c63          	bgtz	s6,17e34 <_vfiprintf_r+0x92a>
   17700:	87a6                	mv	a5,s1
   17702:	0124d363          	bge	s1,s2,17708 <_vfiprintf_r+0x1fe>
   17706:	87ca                	mv	a5,s2
   17708:	6722                	ld	a4,8(sp)
   1770a:	9fb9                	addw	a5,a5,a4
   1770c:	e43e                	sd	a5,8(sp)
   1770e:	6c069d63          	bnez	a3,17de8 <_vfiprintf_r+0x8de>
   17712:	d482                	sw	zero,104(sp)
   17714:	87d6                	mv	a5,s5
   17716:	b559                	j	1759c <_vfiprintf_r+0x92>
   17718:	000dc703          	lbu	a4,0(s11)
   1771c:	010cec93          	ori	s9,s9,16
   17720:	b5fd                	j	1760e <_vfiprintf_r+0x104>
   17722:	6502                	ld	a0,0(sp)
   17724:	85ce                	mv	a1,s3
   17726:	871fc0ef          	jal	13f96 <__swsetup_r>
   1772a:	ed2d                	bnez	a0,177a4 <_vfiprintf_r+0x29a>
   1772c:	01099783          	lh	a5,16(s3)
   17730:	4729                	li	a4,10
   17732:	8be9                	andi	a5,a5,26
   17734:	e2e799e3          	bne	a5,a4,17566 <_vfiprintf_r+0x5c>
   17738:	01299783          	lh	a5,18(s3)
   1773c:	e207c5e3          	bltz	a5,17566 <_vfiprintf_r+0x5c>
   17740:	6502                	ld	a0,0(sp)
   17742:	60be                	ld	ra,456(sp)
   17744:	86e2                	mv	a3,s8
   17746:	866e                	mv	a2,s11
   17748:	6c1a                	ld	s8,384(sp)
   1774a:	7db6                	ld	s11,360(sp)
   1774c:	85ce                	mv	a1,s3
   1774e:	79ba                	ld	s3,424(sp)
   17750:	6179                	addi	sp,sp,464
   17752:	3290006f          	j	1827a <__sbprintf>
   17756:	6502                	ld	a0,0(sp)
   17758:	1090                	addi	a2,sp,96
   1775a:	85ce                	mv	a1,s3
   1775c:	f89fb0ef          	jal	136e4 <__sprint_r>
   17760:	e901                	bnez	a0,17770 <_vfiprintf_r+0x266>
   17762:	0004c583          	lbu	a1,0(s1)
   17766:	87d6                	mv	a5,s5
   17768:	b551                	j	175ec <_vfiprintf_r+0xe2>
   1776a:	77c6                	ld	a5,112(sp)
   1776c:	22079ae3          	bnez	a5,181a0 <_vfiprintf_r+0xc96>
   17770:	0109d783          	lhu	a5,16(s3)
   17774:	0407f793          	andi	a5,a5,64
   17778:	2a079be3          	bnez	a5,1822e <_vfiprintf_r+0xd24>
   1777c:	641e                	ld	s0,448(sp)
   1777e:	74fa                	ld	s1,440(sp)
   17780:	795a                	ld	s2,432(sp)
   17782:	7a1a                	ld	s4,416(sp)
   17784:	6afa                	ld	s5,408(sp)
   17786:	6b5a                	ld	s6,400(sp)
   17788:	6bba                	ld	s7,392(sp)
   1778a:	7cf6                	ld	s9,376(sp)
   1778c:	7d56                	ld	s10,368(sp)
   1778e:	60be                	ld	ra,456(sp)
   17790:	6522                	ld	a0,8(sp)
   17792:	79ba                	ld	s3,424(sp)
   17794:	6c1a                	ld	s8,384(sp)
   17796:	7db6                	ld	s11,360(sp)
   17798:	6179                	addi	sp,sp,464
   1779a:	8082                	ret
   1779c:	03271693          	slli	a3,a4,0x32
   177a0:	da06d7e3          	bgez	a3,1754e <_vfiprintf_r+0x44>
   177a4:	57fd                	li	a5,-1
   177a6:	e43e                	sd	a5,8(sp)
   177a8:	b7dd                	j	1778e <_vfiprintf_r+0x284>
   177aa:	020cf713          	andi	a4,s9,32
   177ae:	008c0513          	addi	a0,s8,8
   177b2:	eb79                	bnez	a4,17888 <_vfiprintf_r+0x37e>
   177b4:	010cf713          	andi	a4,s9,16
   177b8:	76071363          	bnez	a4,17f1e <_vfiprintf_r+0xa14>
   177bc:	040cf713          	andi	a4,s9,64
   177c0:	000c2d03          	lw	s10,0(s8)
   177c4:	12070fe3          	beqz	a4,18102 <_vfiprintf_r+0xbf8>
   177c8:	010d1d1b          	slliw	s10,s10,0x10
   177cc:	410d5d1b          	sraiw	s10,s10,0x10
   177d0:	8c2a                	mv	s8,a0
   177d2:	876a                	mv	a4,s10
   177d4:	0c074063          	bltz	a4,17894 <_vfiprintf_r+0x38a>
   177d8:	0c08c863          	bltz	a7,178a8 <_vfiprintf_r+0x39e>
   177dc:	01a8e733          	or	a4,a7,s10
   177e0:	f7fcf513          	andi	a0,s9,-129
   177e4:	1a071be3          	bnez	a4,1819a <_vfiprintf_r+0xc90>
   177e8:	05714703          	lbu	a4,87(sp)
   177ec:	0c0706e3          	beqz	a4,180b8 <_vfiprintf_r+0xbae>
   177f0:	8caa                	mv	s9,a0
   177f2:	4b01                	li	s6,0
   177f4:	4881                	li	a7,0
   177f6:	0dc10a13          	addi	s4,sp,220
   177fa:	4905                	li	s2,1
   177fc:	76c6                	ld	a3,112(sp)
   177fe:	5726                	lw	a4,104(sp)
   17800:	084cff93          	andi	t6,s9,132
   17804:	85b6                	mv	a1,a3
   17806:	863a                	mv	a2,a4
   17808:	e60f8ce3          	beqz	t6,17680 <_vfiprintf_r+0x176>
   1780c:	f402                	sd	zero,40(sp)
   1780e:	b551                	j	17692 <_vfiprintf_r+0x188>
   17810:	000c3a03          	ld	s4,0(s8)
   17814:	04010ba3          	sb	zero,87(sp)
   17818:	0c21                	addi	s8,s8,8
   1781a:	0a0a0fe3          	beqz	s4,180d8 <_vfiprintf_r+0xbce>
   1781e:	7e08c463          	bltz	a7,18006 <_vfiprintf_r+0xafc>
   17822:	8646                	mv	a2,a7
   17824:	4581                	li	a1,0
   17826:	8552                	mv	a0,s4
   17828:	f03e                	sd	a5,32(sp)
   1782a:	e846                	sd	a7,16(sp)
   1782c:	de1fc0ef          	jal	1460c <memchr>
   17830:	05714703          	lbu	a4,87(sp)
   17834:	68c2                	ld	a7,16(sp)
   17836:	7782                	ld	a5,32(sp)
   17838:	1c050fe3          	beqz	a0,18216 <_vfiprintf_r+0xd0c>
   1783c:	41450b3b          	subw	s6,a0,s4
   17840:	86da                	mv	a3,s6
   17842:	000b5363          	bgez	s6,17848 <_vfiprintf_r+0x33e>
   17846:	4681                	li	a3,0
   17848:	0006891b          	sext.w	s2,a3
   1784c:	7e070463          	beqz	a4,18034 <_vfiprintf_r+0xb2a>
   17850:	0016891b          	addiw	s2,a3,1
   17854:	4881                	li	a7,0
   17856:	b75d                	j	177fc <_vfiprintf_r+0x2f2>
   17858:	000c2703          	lw	a4,0(s8)
   1785c:	4b05                	li	s6,1
   1785e:	04010ba3          	sb	zero,87(sp)
   17862:	06e10c23          	sb	a4,120(sp)
   17866:	0c21                	addi	s8,s8,8
   17868:	895a                	mv	s2,s6
   1786a:	4881                	li	a7,0
   1786c:	07810a13          	addi	s4,sp,120
   17870:	b501                	j	17670 <_vfiprintf_r+0x166>
   17872:	020cf713          	andi	a4,s9,32
   17876:	010ce313          	ori	t1,s9,16
   1787a:	008c0513          	addi	a0,s8,8
   1787e:	6a070163          	beqz	a4,17f20 <_vfiprintf_r+0xa16>
   17882:	8c9a                	mv	s9,t1
   17884:	008c0513          	addi	a0,s8,8
   17888:	000c3703          	ld	a4,0(s8)
   1788c:	8c2a                	mv	s8,a0
   1788e:	8d3a                	mv	s10,a4
   17890:	f40754e3          	bgez	a4,177d8 <_vfiprintf_r+0x2ce>
   17894:	02d00713          	li	a4,45
   17898:	04e10ba3          	sb	a4,87(sp)
   1789c:	41a00d33          	neg	s10,s10
   178a0:	0008c463          	bltz	a7,178a8 <_vfiprintf_r+0x39e>
   178a4:	f7fcfc93          	andi	s9,s9,-129
   178a8:	46a5                	li	a3,9
   178aa:	2da6e663          	bltu	a3,s10,17b76 <_vfiprintf_r+0x66c>
   178ae:	030d0d1b          	addiw	s10,s10,48
   178b2:	0da10da3          	sb	s10,219(sp)
   178b6:	8746                	mv	a4,a7
   178b8:	01104363          	bgtz	a7,178be <_vfiprintf_r+0x3b4>
   178bc:	4705                	li	a4,1
   178be:	05714683          	lbu	a3,87(sp)
   178c2:	0007091b          	sext.w	s2,a4
   178c6:	4b05                	li	s6,1
   178c8:	0db10a13          	addi	s4,sp,219
   178cc:	da0682e3          	beqz	a3,17670 <_vfiprintf_r+0x166>
   178d0:	0017091b          	addiw	s2,a4,1
   178d4:	4b05                	li	s6,1
   178d6:	0db10a13          	addi	s4,sp,219
   178da:	b70d                	j	177fc <_vfiprintf_r+0x2f2>
   178dc:	000c2483          	lw	s1,0(s8)
   178e0:	6204d463          	bgez	s1,17f08 <_vfiprintf_r+0x9fe>
   178e4:	409004bb          	negw	s1,s1
   178e8:	0c21                	addi	s8,s8,8
   178ea:	000dc703          	lbu	a4,0(s11)
   178ee:	004cec93          	ori	s9,s9,4
   178f2:	bb31                	j	1760e <_vfiprintf_r+0x104>
   178f4:	010ce913          	ori	s2,s9,16
   178f8:	008c0513          	addi	a0,s8,8
   178fc:	000c3683          	ld	a3,0(s8)
   17900:	8c2a                	mv	s8,a0
   17902:	04010ba3          	sb	zero,87(sp)
   17906:	5a08c163          	bltz	a7,17ea8 <_vfiprintf_r+0x99e>
   1790a:	00d8e733          	or	a4,a7,a3
   1790e:	b7f97c93          	andi	s9,s2,-1153
   17912:	58071d63          	bnez	a4,17eac <_vfiprintf_r+0x9a2>
   17916:	00197913          	andi	s2,s2,1
   1791a:	64090d63          	beqz	s2,17f74 <_vfiprintf_r+0xa6a>
   1791e:	03000713          	li	a4,48
   17922:	0ce10da3          	sb	a4,219(sp)
   17926:	8b4a                	mv	s6,s2
   17928:	4881                	li	a7,0
   1792a:	0db10a13          	addi	s4,sp,219
   1792e:	ab75                	j	17eea <_vfiprintf_r+0x9e0>
   17930:	02b00713          	li	a4,43
   17934:	04e10ba3          	sb	a4,87(sp)
   17938:	000dc703          	lbu	a4,0(s11)
   1793c:	b9c9                	j	1760e <_vfiprintf_r+0x104>
   1793e:	020cf713          	andi	a4,s9,32
   17942:	20071c63          	bnez	a4,17b5a <_vfiprintf_r+0x650>
   17946:	010cfb13          	andi	s6,s9,16
   1794a:	008c0513          	addi	a0,s8,8
   1794e:	100b1be3          	bnez	s6,18264 <_vfiprintf_r+0xd5a>
   17952:	040cf713          	andi	a4,s9,64
   17956:	6e070263          	beqz	a4,1803a <_vfiprintf_r+0xb30>
   1795a:	04010ba3          	sb	zero,87(sp)
   1795e:	000c5d03          	lhu	s10,0(s8)
   17962:	6e08c663          	bltz	a7,1804e <_vfiprintf_r+0xb44>
   17966:	01a8e733          	or	a4,a7,s10
   1796a:	f7fcfe13          	andi	t3,s9,-129
   1796e:	0c0717e3          	bnez	a4,1823c <_vfiprintf_r+0xd32>
   17972:	05714703          	lbu	a4,87(sp)
   17976:	7c071e63          	bnez	a4,18152 <_vfiprintf_r+0xc48>
   1797a:	76c6                	ld	a3,112(sp)
   1797c:	5726                	lw	a4,104(sp)
   1797e:	004cf913          	andi	s2,s9,4
   17982:	85b6                	mv	a1,a3
   17984:	863a                	mv	a2,a4
   17986:	0a0918e3          	bnez	s2,18236 <_vfiprintf_r+0xd2c>
   1798a:	8cf2                	mv	s9,t3
   1798c:	8c2a                	mv	s8,a0
   1798e:	4b01                	li	s6,0
   17990:	aa2d                	j	17aca <_vfiprintf_r+0x5c0>
   17992:	000dc703          	lbu	a4,0(s11)
   17996:	020cec93          	ori	s9,s9,32
   1799a:	b995                	j	1760e <_vfiprintf_r+0x104>
   1799c:	6721                	lui	a4,0x8
   1799e:	83070713          	addi	a4,a4,-2000 # 7830 <exit-0x88f0>
   179a2:	04010ba3          	sb	zero,87(sp)
   179a6:	04e11c23          	sh	a4,88(sp)
   179aa:	000c3683          	ld	a3,0(s8)
   179ae:	002cec93          	ori	s9,s9,2
   179b2:	008c0e13          	addi	t3,s8,8
   179b6:	6669                	lui	a2,0x1a
   179b8:	5808c363          	bltz	a7,17f3e <_vfiprintf_r+0xa34>
   179bc:	b7060613          	addi	a2,a2,-1168 # 19b70 <__clzdi2+0x10a>
   179c0:	00d035b3          	snez	a1,a3
   179c4:	4509                	li	a0,2
   179c6:	00b8e5b3          	or	a1,a7,a1
   179ca:	f7fcfc93          	andi	s9,s9,-129
   179ce:	8c72                	mv	s8,t3
   179d0:	76059863          	bnez	a1,18140 <_vfiprintf_r+0xc36>
   179d4:	05714e83          	lbu	t4,87(sp)
   179d8:	4901                	li	s2,0
   179da:	4b01                	li	s6,0
   179dc:	4881                	li	a7,0
   179de:	0dc10a13          	addi	s4,sp,220
   179e2:	000e8363          	beqz	t4,179e8 <_vfiprintf_r+0x4de>
   179e6:	2905                	addiw	s2,s2,1
   179e8:	50050163          	beqz	a0,17eea <_vfiprintf_r+0x9e0>
   179ec:	76c6                	ld	a3,112(sp)
   179ee:	5726                	lw	a4,104(sp)
   179f0:	084cff93          	andi	t6,s9,132
   179f4:	2909                	addiw	s2,s2,2
   179f6:	85b6                	mv	a1,a3
   179f8:	863a                	mv	a2,a4
   179fa:	000f9663          	bnez	t6,17a06 <_vfiprintf_r+0x4fc>
   179fe:	41248d3b          	subw	s10,s1,s2
   17a02:	51a04863          	bgtz	s10,17f12 <_vfiprintf_r+0xa08>
   17a06:	ca0e85e3          	beqz	t4,176b0 <_vfiprintf_r+0x1a6>
   17a0a:	4609                	li	a2,2
   17a0c:	f432                	sd	a2,40(sp)
   17a0e:	b151                	j	17692 <_vfiprintf_r+0x188>
   17a10:	020cf713          	andi	a4,s9,32
   17a14:	008c0513          	addi	a0,s8,8
   17a18:	50071a63          	bnez	a4,17f2c <_vfiprintf_r+0xa22>
   17a1c:	010cf713          	andi	a4,s9,16
   17a20:	50071663          	bnez	a4,17f2c <_vfiprintf_r+0xa22>
   17a24:	040cf713          	andi	a4,s9,64
   17a28:	6c070463          	beqz	a4,180f0 <_vfiprintf_r+0xbe6>
   17a2c:	000c5683          	lhu	a3,0(s8)
   17a30:	8966                	mv	s2,s9
   17a32:	8c2a                	mv	s8,a0
   17a34:	b5f9                	j	17902 <_vfiprintf_r+0x3f8>
   17a36:	020cf713          	andi	a4,s9,32
   17a3a:	008c0693          	addi	a3,s8,8
   17a3e:	e31d                	bnez	a4,17a64 <_vfiprintf_r+0x55a>
   17a40:	010cf713          	andi	a4,s9,16
   17a44:	e305                	bnez	a4,17a64 <_vfiprintf_r+0x55a>
   17a46:	040cf713          	andi	a4,s9,64
   17a4a:	70071c63          	bnez	a4,18162 <_vfiprintf_r+0xc58>
   17a4e:	200cf313          	andi	t1,s9,512
   17a52:	000c3703          	ld	a4,0(s8)
   17a56:	6622                	ld	a2,8(sp)
   17a58:	7c030763          	beqz	t1,18226 <_vfiprintf_r+0xd1c>
   17a5c:	00c70023          	sb	a2,0(a4)
   17a60:	8c36                	mv	s8,a3
   17a62:	be2d                	j	1759c <_vfiprintf_r+0x92>
   17a64:	000c3703          	ld	a4,0(s8)
   17a68:	6622                	ld	a2,8(sp)
   17a6a:	8c36                	mv	s8,a3
   17a6c:	e310                	sd	a2,0(a4)
   17a6e:	b63d                	j	1759c <_vfiprintf_r+0x92>
   17a70:	000dc703          	lbu	a4,0(s11)
   17a74:	06c00693          	li	a3,108
   17a78:	62d70963          	beq	a4,a3,180aa <_vfiprintf_r+0xba0>
   17a7c:	010cec93          	ori	s9,s9,16
   17a80:	b679                	j	1760e <_vfiprintf_r+0x104>
   17a82:	020cf713          	andi	a4,s9,32
   17a86:	010ce913          	ori	s2,s9,16
   17a8a:	008c0513          	addi	a0,s8,8
   17a8e:	e779                	bnez	a4,17b5c <_vfiprintf_r+0x652>
   17a90:	04010ba3          	sb	zero,87(sp)
   17a94:	000c3d03          	ld	s10,0(s8)
   17a98:	8e2a                	mv	t3,a0
   17a9a:	8c2a                	mv	s8,a0
   17a9c:	8cca                	mv	s9,s2
   17a9e:	e008c5e3          	bltz	a7,178a8 <_vfiprintf_r+0x39e>
   17aa2:	01a8e733          	or	a4,a7,s10
   17aa6:	f7f97c93          	andi	s9,s2,-129
   17aaa:	7a071a63          	bnez	a4,1825e <_vfiprintf_r+0xd54>
   17aae:	05714703          	lbu	a4,87(sp)
   17ab2:	46071f63          	bnez	a4,17f30 <_vfiprintf_r+0xa26>
   17ab6:	76c6                	ld	a3,112(sp)
   17ab8:	5726                	lw	a4,104(sp)
   17aba:	00497913          	andi	s2,s2,4
   17abe:	85b6                	mv	a1,a3
   17ac0:	863a                	mv	a2,a4
   17ac2:	8c72                	mv	s8,t3
   17ac4:	4b01                	li	s6,0
   17ac6:	60091363          	bnez	s2,180cc <_vfiprintf_r+0xbc2>
   17aca:	41248d3b          	subw	s10,s1,s2
   17ace:	4881                	li	a7,0
   17ad0:	0dc10a13          	addi	s4,sp,220
   17ad4:	bba05ae3          	blez	s10,17688 <_vfiprintf_r+0x17e>
   17ad8:	f402                	sd	zero,40(sp)
   17ada:	6ee9                	lui	t4,0x1a
   17adc:	4fc1                	li	t6,16
   17ade:	86ae                	mv	a3,a1
   17ae0:	8732                	mv	a4,a2
   17ae2:	250e8e93          	addi	t4,t4,592 # 1a250 <blanks.1>
   17ae6:	429d                	li	t0,7
   17ae8:	01afc663          	blt	t6,s10,17af4 <_vfiprintf_r+0x5ea>
   17aec:	a091                	j	17b30 <_vfiprintf_r+0x626>
   17aee:	3d41                	addiw	s10,s10,-16
   17af0:	05afd063          	bge	t6,s10,17b30 <_vfiprintf_r+0x626>
   17af4:	06c1                	addi	a3,a3,16
   17af6:	2705                	addiw	a4,a4,1
   17af8:	01d7b023          	sd	t4,0(a5)
   17afc:	01f7b423          	sd	t6,8(a5)
   17b00:	f8b6                	sd	a3,112(sp)
   17b02:	d4ba                	sw	a4,104(sp)
   17b04:	07c1                	addi	a5,a5,16
   17b06:	fee2d4e3          	bge	t0,a4,17aee <_vfiprintf_r+0x5e4>
   17b0a:	6502                	ld	a0,0(sp)
   17b0c:	1090                	addi	a2,sp,96
   17b0e:	85ce                	mv	a1,s3
   17b10:	f076                	sd	t4,32(sp)
   17b12:	e846                	sd	a7,16(sp)
   17b14:	bd1fb0ef          	jal	136e4 <__sprint_r>
   17b18:	c4051ce3          	bnez	a0,17770 <_vfiprintf_r+0x266>
   17b1c:	4fc1                	li	t6,16
   17b1e:	3d41                	addiw	s10,s10,-16
   17b20:	76c6                	ld	a3,112(sp)
   17b22:	5726                	lw	a4,104(sp)
   17b24:	7e82                	ld	t4,32(sp)
   17b26:	68c2                	ld	a7,16(sp)
   17b28:	87d6                	mv	a5,s5
   17b2a:	429d                	li	t0,7
   17b2c:	fdafc4e3          	blt	t6,s10,17af4 <_vfiprintf_r+0x5ea>
   17b30:	96ea                	add	a3,a3,s10
   17b32:	2705                	addiw	a4,a4,1
   17b34:	f8b6                	sd	a3,112(sp)
   17b36:	d4ba                	sw	a4,104(sp)
   17b38:	01d7b023          	sd	t4,0(a5)
   17b3c:	01a7b423          	sd	s10,8(a5)
   17b40:	461d                	li	a2,7
   17b42:	50e64863          	blt	a2,a4,18052 <_vfiprintf_r+0xb48>
   17b46:	05714603          	lbu	a2,87(sp)
   17b4a:	07c1                	addi	a5,a5,16
   17b4c:	3c061663          	bnez	a2,17f18 <_vfiprintf_r+0xa0e>
   17b50:	7622                	ld	a2,40(sp)
   17b52:	b6060fe3          	beqz	a2,176d0 <_vfiprintf_r+0x1c6>
   17b56:	4f81                	li	t6,0
   17b58:	bea1                	j	176b0 <_vfiprintf_r+0x1a6>
   17b5a:	8966                	mv	s2,s9
   17b5c:	008c0e13          	addi	t3,s8,8
   17b60:	04010ba3          	sb	zero,87(sp)
   17b64:	000c3d03          	ld	s10,0(s8)
   17b68:	8cca                	mv	s9,s2
   17b6a:	8c72                	mv	s8,t3
   17b6c:	f208dbe3          	bgez	a7,17aa2 <_vfiprintf_r+0x598>
   17b70:	46a5                	li	a3,9
   17b72:	d3a6fee3          	bgeu	a3,s10,178ae <_vfiprintf_r+0x3a4>
   17b76:	ccccd737          	lui	a4,0xccccd
   17b7a:	ccd70713          	addi	a4,a4,-819 # ffffffffcccccccd <__BSS_END__+0xffffffffcccb07a5>
   17b7e:	02071913          	slli	s2,a4,0x20
   17b82:	0dc10b13          	addi	s6,sp,220
   17b86:	993a                	add	s2,s2,a4
   17b88:	865a                	mv	a2,s6
   17b8a:	400cfe93          	andi	t4,s9,1024
   17b8e:	4581                	li	a1,0
   17b90:	a809                	j	17ba2 <_vfiprintf_r+0x698>
   17b92:	856a                	mv	a0,s10
   17b94:	8652                	mv	a2,s4
   17b96:	032d3d33          	mulhu	s10,s10,s2
   17b9a:	003d5d13          	srli	s10,s10,0x3
   17b9e:	04a6f663          	bgeu	a3,a0,17bea <_vfiprintf_r+0x6e0>
   17ba2:	032d3f33          	mulhu	t5,s10,s2
   17ba6:	fff60a13          	addi	s4,a2,-1
   17baa:	2585                	addiw	a1,a1,1
   17bac:	856a                	mv	a0,s10
   17bae:	003f5f13          	srli	t5,t5,0x3
   17bb2:	002f1713          	slli	a4,t5,0x2
   17bb6:	977a                	add	a4,a4,t5
   17bb8:	0706                	slli	a4,a4,0x1
   17bba:	40ed0733          	sub	a4,s10,a4
   17bbe:	0307071b          	addiw	a4,a4,48
   17bc2:	fee60fa3          	sb	a4,-1(a2)
   17bc6:	8652                	mv	a2,s4
   17bc8:	fc0e87e3          	beqz	t4,17b96 <_vfiprintf_r+0x68c>
   17bcc:	7742                	ld	a4,48(sp)
   17bce:	00074703          	lbu	a4,0(a4)
   17bd2:	40b70633          	sub	a2,a4,a1
   17bd6:	f0170713          	addi	a4,a4,-255
   17bda:	00163613          	seqz	a2,a2
   17bde:	00e03733          	snez	a4,a4
   17be2:	8f71                	and	a4,a4,a2
   17be4:	d75d                	beqz	a4,17b92 <_vfiprintf_r+0x688>
   17be6:	5da6e463          	bltu	a3,s10,181ae <_vfiprintf_r+0xca4>
   17bea:	414b0b3b          	subw	s6,s6,s4
   17bee:	8746                	mv	a4,a7
   17bf0:	0168d363          	bge	a7,s6,17bf6 <_vfiprintf_r+0x6ec>
   17bf4:	875a                	mv	a4,s6
   17bf6:	05714683          	lbu	a3,87(sp)
   17bfa:	0007091b          	sext.w	s2,a4
   17bfe:	2e068663          	beqz	a3,17eea <_vfiprintf_r+0x9e0>
   17c02:	0017091b          	addiw	s2,a4,1
   17c06:	a4d5                	j	17eea <_vfiprintf_r+0x9e0>
   17c08:	000dc703          	lbu	a4,0(s11)
   17c0c:	06800693          	li	a3,104
   17c10:	48d70663          	beq	a4,a3,1809c <_vfiprintf_r+0xb92>
   17c14:	040cec93          	ori	s9,s9,64
   17c18:	badd                	j	1760e <_vfiprintf_r+0x104>
   17c1a:	6a02                	ld	s4,0(sp)
   17c1c:	f046                	sd	a7,32(sp)
   17c1e:	e83e                	sd	a5,16(sp)
   17c20:	8552                	mv	a0,s4
   17c22:	ceafc0ef          	jal	1410c <_localeconv_r>
   17c26:	651c                	ld	a5,8(a0)
   17c28:	853e                	mv	a0,a5
   17c2a:	fc3e                	sd	a5,56(sp)
   17c2c:	fdff80ef          	jal	10c0a <strlen>
   17c30:	872a                	mv	a4,a0
   17c32:	8552                	mv	a0,s4
   17c34:	e0ba                	sd	a4,64(sp)
   17c36:	8a3a                	mv	s4,a4
   17c38:	cd4fc0ef          	jal	1410c <_localeconv_r>
   17c3c:	690c                	ld	a1,16(a0)
   17c3e:	014036b3          	snez	a3,s4
   17c42:	000dc703          	lbu	a4,0(s11)
   17c46:	00b03633          	snez	a2,a1
   17c4a:	f82e                	sd	a1,48(sp)
   17c4c:	8ef1                	and	a3,a3,a2
   17c4e:	67c2                	ld	a5,16(sp)
   17c50:	7882                	ld	a7,32(sp)
   17c52:	9a068ee3          	beqz	a3,1760e <_vfiprintf_r+0x104>
   17c56:	0005c683          	lbu	a3,0(a1)
   17c5a:	9a068ae3          	beqz	a3,1760e <_vfiprintf_r+0x104>
   17c5e:	400cec93          	ori	s9,s9,1024
   17c62:	b275                	j	1760e <_vfiprintf_r+0x104>
   17c64:	000dc703          	lbu	a4,0(s11)
   17c68:	080cec93          	ori	s9,s9,128
   17c6c:	b24d                	j	1760e <_vfiprintf_r+0x104>
   17c6e:	000dc703          	lbu	a4,0(s11)
   17c72:	02a00693          	li	a3,42
   17c76:	001d8513          	addi	a0,s11,1
   17c7a:	5cd70563          	beq	a4,a3,18244 <_vfiprintf_r+0xd3a>
   17c7e:	fd07061b          	addiw	a2,a4,-48
   17c82:	4825                	li	a6,9
   17c84:	4581                	li	a1,0
   17c86:	8daa                	mv	s11,a0
   17c88:	4881                	li	a7,0
   17c8a:	98c864e3          	bltu	a6,a2,17612 <_vfiprintf_r+0x108>
   17c8e:	0025969b          	slliw	a3,a1,0x2
   17c92:	00054703          	lbu	a4,0(a0)
   17c96:	9ead                	addw	a3,a3,a1
   17c98:	0016969b          	slliw	a3,a3,0x1
   17c9c:	00c685bb          	addw	a1,a3,a2
   17ca0:	fd07061b          	addiw	a2,a4,-48
   17ca4:	0505                	addi	a0,a0,1
   17ca6:	fec874e3          	bgeu	a6,a2,17c8e <_vfiprintf_r+0x784>
   17caa:	0005889b          	sext.w	a7,a1
   17cae:	2c05c863          	bltz	a1,17f7e <_vfiprintf_r+0xa74>
   17cb2:	8daa                	mv	s11,a0
   17cb4:	bab9                	j	17612 <_vfiprintf_r+0x108>
   17cb6:	000dc703          	lbu	a4,0(s11)
   17cba:	001cec93          	ori	s9,s9,1
   17cbe:	ba81                	j	1760e <_vfiprintf_r+0x104>
   17cc0:	05714683          	lbu	a3,87(sp)
   17cc4:	000dc703          	lbu	a4,0(s11)
   17cc8:	940693e3          	bnez	a3,1760e <_vfiprintf_r+0x104>
   17ccc:	02000693          	li	a3,32
   17cd0:	04d10ba3          	sb	a3,87(sp)
   17cd4:	ba2d                	j	1760e <_vfiprintf_r+0x104>
   17cd6:	41248d3b          	subw	s10,s1,s2
   17cda:	9fa05be3          	blez	s10,176d0 <_vfiprintf_r+0x1c6>
   17cde:	6669                	lui	a2,0x1a
   17ce0:	24060613          	addi	a2,a2,576 # 1a240 <zeroes.0>
   17ce4:	4f41                	li	t5,16
   17ce6:	e832                	sd	a2,16(sp)
   17ce8:	4f9d                	li	t6,7
   17cea:	01af4663          	blt	t5,s10,17cf6 <_vfiprintf_r+0x7ec>
   17cee:	a081                	j	17d2e <_vfiprintf_r+0x824>
   17cf0:	3d41                	addiw	s10,s10,-16
   17cf2:	03af5e63          	bge	t5,s10,17d2e <_vfiprintf_r+0x824>
   17cf6:	6642                	ld	a2,16(sp)
   17cf8:	06c1                	addi	a3,a3,16
   17cfa:	2705                	addiw	a4,a4,1
   17cfc:	e390                	sd	a2,0(a5)
   17cfe:	01e7b423          	sd	t5,8(a5)
   17d02:	f8b6                	sd	a3,112(sp)
   17d04:	d4ba                	sw	a4,104(sp)
   17d06:	07c1                	addi	a5,a5,16
   17d08:	feefd4e3          	bge	t6,a4,17cf0 <_vfiprintf_r+0x7e6>
   17d0c:	6502                	ld	a0,0(sp)
   17d0e:	1090                	addi	a2,sp,96
   17d10:	85ce                	mv	a1,s3
   17d12:	f046                	sd	a7,32(sp)
   17d14:	9d1fb0ef          	jal	136e4 <__sprint_r>
   17d18:	a4051ce3          	bnez	a0,17770 <_vfiprintf_r+0x266>
   17d1c:	4f41                	li	t5,16
   17d1e:	3d41                	addiw	s10,s10,-16
   17d20:	76c6                	ld	a3,112(sp)
   17d22:	5726                	lw	a4,104(sp)
   17d24:	7882                	ld	a7,32(sp)
   17d26:	87d6                	mv	a5,s5
   17d28:	4f9d                	li	t6,7
   17d2a:	fdaf46e3          	blt	t5,s10,17cf6 <_vfiprintf_r+0x7ec>
   17d2e:	6642                	ld	a2,16(sp)
   17d30:	96ea                	add	a3,a3,s10
   17d32:	2705                	addiw	a4,a4,1
   17d34:	e390                	sd	a2,0(a5)
   17d36:	01a7b423          	sd	s10,8(a5)
   17d3a:	f8b6                	sd	a3,112(sp)
   17d3c:	d4ba                	sw	a4,104(sp)
   17d3e:	461d                	li	a2,7
   17d40:	07c1                	addi	a5,a5,16
   17d42:	98e657e3          	bge	a2,a4,176d0 <_vfiprintf_r+0x1c6>
   17d46:	6502                	ld	a0,0(sp)
   17d48:	1090                	addi	a2,sp,96
   17d4a:	85ce                	mv	a1,s3
   17d4c:	e846                	sd	a7,16(sp)
   17d4e:	997fb0ef          	jal	136e4 <__sprint_r>
   17d52:	a0051fe3          	bnez	a0,17770 <_vfiprintf_r+0x266>
   17d56:	68c2                	ld	a7,16(sp)
   17d58:	76c6                	ld	a3,112(sp)
   17d5a:	5726                	lw	a4,104(sp)
   17d5c:	41688d3b          	subw	s10,a7,s6
   17d60:	87d6                	mv	a5,s5
   17d62:	97a05be3          	blez	s10,176d8 <_vfiprintf_r+0x1ce>
   17d66:	3da45263          	bge	s0,s10,1812a <_vfiprintf_r+0xc20>
   17d6a:	e85e                	sd	s7,16(sp)
   17d6c:	4e9d                	li	t4,7
   17d6e:	a021                	j	17d76 <_vfiprintf_r+0x86c>
   17d70:	3d41                	addiw	s10,s10,-16
   17d72:	03a45a63          	bge	s0,s10,17da6 <_vfiprintf_r+0x89c>
   17d76:	06c1                	addi	a3,a3,16
   17d78:	2705                	addiw	a4,a4,1
   17d7a:	0177b023          	sd	s7,0(a5)
   17d7e:	e780                	sd	s0,8(a5)
   17d80:	f8b6                	sd	a3,112(sp)
   17d82:	d4ba                	sw	a4,104(sp)
   17d84:	07c1                	addi	a5,a5,16
   17d86:	feeed5e3          	bge	t4,a4,17d70 <_vfiprintf_r+0x866>
   17d8a:	6502                	ld	a0,0(sp)
   17d8c:	1090                	addi	a2,sp,96
   17d8e:	85ce                	mv	a1,s3
   17d90:	955fb0ef          	jal	136e4 <__sprint_r>
   17d94:	9c051ee3          	bnez	a0,17770 <_vfiprintf_r+0x266>
   17d98:	3d41                	addiw	s10,s10,-16
   17d9a:	76c6                	ld	a3,112(sp)
   17d9c:	5726                	lw	a4,104(sp)
   17d9e:	87d6                	mv	a5,s5
   17da0:	4e9d                	li	t4,7
   17da2:	fda44ae3          	blt	s0,s10,17d76 <_vfiprintf_r+0x86c>
   17da6:	6642                	ld	a2,16(sp)
   17da8:	96ea                	add	a3,a3,s10
   17daa:	2705                	addiw	a4,a4,1
   17dac:	e390                	sd	a2,0(a5)
   17dae:	01a7b423          	sd	s10,8(a5)
   17db2:	f8b6                	sd	a3,112(sp)
   17db4:	d4ba                	sw	a4,104(sp)
   17db6:	461d                	li	a2,7
   17db8:	07c1                	addi	a5,a5,16
   17dba:	90e65fe3          	bge	a2,a4,176d8 <_vfiprintf_r+0x1ce>
   17dbe:	6502                	ld	a0,0(sp)
   17dc0:	1090                	addi	a2,sp,96
   17dc2:	85ce                	mv	a1,s3
   17dc4:	921fb0ef          	jal	136e4 <__sprint_r>
   17dc8:	9a0514e3          	bnez	a0,17770 <_vfiprintf_r+0x266>
   17dcc:	76c6                	ld	a3,112(sp)
   17dce:	5726                	lw	a4,104(sp)
   17dd0:	87d6                	mv	a5,s5
   17dd2:	b219                	j	176d8 <_vfiprintf_r+0x1ce>
   17dd4:	6502                	ld	a0,0(sp)
   17dd6:	1090                	addi	a2,sp,96
   17dd8:	85ce                	mv	a1,s3
   17dda:	90bfb0ef          	jal	136e4 <__sprint_r>
   17dde:	980519e3          	bnez	a0,17770 <_vfiprintf_r+0x266>
   17de2:	76c6                	ld	a3,112(sp)
   17de4:	87d6                	mv	a5,s5
   17de6:	b229                	j	176f0 <_vfiprintf_r+0x1e6>
   17de8:	6502                	ld	a0,0(sp)
   17dea:	1090                	addi	a2,sp,96
   17dec:	85ce                	mv	a1,s3
   17dee:	8f7fb0ef          	jal	136e4 <__sprint_r>
   17df2:	920500e3          	beqz	a0,17712 <_vfiprintf_r+0x208>
   17df6:	baad                	j	17770 <_vfiprintf_r+0x266>
   17df8:	6502                	ld	a0,0(sp)
   17dfa:	1090                	addi	a2,sp,96
   17dfc:	85ce                	mv	a1,s3
   17dfe:	f046                	sd	a7,32(sp)
   17e00:	e87e                	sd	t6,16(sp)
   17e02:	8e3fb0ef          	jal	136e4 <__sprint_r>
   17e06:	960515e3          	bnez	a0,17770 <_vfiprintf_r+0x266>
   17e0a:	76c6                	ld	a3,112(sp)
   17e0c:	5726                	lw	a4,104(sp)
   17e0e:	7882                	ld	a7,32(sp)
   17e10:	6fc2                	ld	t6,16(sp)
   17e12:	87d6                	mv	a5,s5
   17e14:	b855                	j	176c8 <_vfiprintf_r+0x1be>
   17e16:	6502                	ld	a0,0(sp)
   17e18:	1090                	addi	a2,sp,96
   17e1a:	85ce                	mv	a1,s3
   17e1c:	f046                	sd	a7,32(sp)
   17e1e:	e87e                	sd	t6,16(sp)
   17e20:	8c5fb0ef          	jal	136e4 <__sprint_r>
   17e24:	940516e3          	bnez	a0,17770 <_vfiprintf_r+0x266>
   17e28:	76c6                	ld	a3,112(sp)
   17e2a:	5726                	lw	a4,104(sp)
   17e2c:	7882                	ld	a7,32(sp)
   17e2e:	6fc2                	ld	t6,16(sp)
   17e30:	87d6                	mv	a5,s5
   17e32:	b8ad                	j	176ac <_vfiprintf_r+0x1a2>
   17e34:	6ee9                	lui	t4,0x1a
   17e36:	4d41                	li	s10,16
   17e38:	5726                	lw	a4,104(sp)
   17e3a:	250e8e93          	addi	t4,t4,592 # 1a250 <blanks.1>
   17e3e:	4a1d                	li	s4,7
   17e40:	016d4663          	blt	s10,s6,17e4c <_vfiprintf_r+0x942>
   17e44:	a835                	j	17e80 <_vfiprintf_r+0x976>
   17e46:	3b41                	addiw	s6,s6,-16
   17e48:	036d5c63          	bge	s10,s6,17e80 <_vfiprintf_r+0x976>
   17e4c:	06c1                	addi	a3,a3,16
   17e4e:	2705                	addiw	a4,a4,1
   17e50:	01d7b023          	sd	t4,0(a5)
   17e54:	01a7b423          	sd	s10,8(a5)
   17e58:	f8b6                	sd	a3,112(sp)
   17e5a:	d4ba                	sw	a4,104(sp)
   17e5c:	07c1                	addi	a5,a5,16
   17e5e:	feea54e3          	bge	s4,a4,17e46 <_vfiprintf_r+0x93c>
   17e62:	6502                	ld	a0,0(sp)
   17e64:	1090                	addi	a2,sp,96
   17e66:	85ce                	mv	a1,s3
   17e68:	e876                	sd	t4,16(sp)
   17e6a:	87bfb0ef          	jal	136e4 <__sprint_r>
   17e6e:	900511e3          	bnez	a0,17770 <_vfiprintf_r+0x266>
   17e72:	3b41                	addiw	s6,s6,-16
   17e74:	76c6                	ld	a3,112(sp)
   17e76:	5726                	lw	a4,104(sp)
   17e78:	6ec2                	ld	t4,16(sp)
   17e7a:	87d6                	mv	a5,s5
   17e7c:	fd6d48e3          	blt	s10,s6,17e4c <_vfiprintf_r+0x942>
   17e80:	96da                	add	a3,a3,s6
   17e82:	2705                	addiw	a4,a4,1
   17e84:	01d7b023          	sd	t4,0(a5)
   17e88:	0167b423          	sd	s6,8(a5)
   17e8c:	f8b6                	sd	a3,112(sp)
   17e8e:	d4ba                	sw	a4,104(sp)
   17e90:	479d                	li	a5,7
   17e92:	86e7d7e3          	bge	a5,a4,17700 <_vfiprintf_r+0x1f6>
   17e96:	6502                	ld	a0,0(sp)
   17e98:	1090                	addi	a2,sp,96
   17e9a:	85ce                	mv	a1,s3
   17e9c:	849fb0ef          	jal	136e4 <__sprint_r>
   17ea0:	8c0518e3          	bnez	a0,17770 <_vfiprintf_r+0x266>
   17ea4:	76c6                	ld	a3,112(sp)
   17ea6:	b8a9                	j	17700 <_vfiprintf_r+0x1f6>
   17ea8:	bff97c93          	andi	s9,s2,-1025
   17eac:	0dc10b13          	addi	s6,sp,220
   17eb0:	8a5a                	mv	s4,s6
   17eb2:	0076f713          	andi	a4,a3,7
   17eb6:	8652                	mv	a2,s4
   17eb8:	03070713          	addi	a4,a4,48
   17ebc:	828d                	srli	a3,a3,0x3
   17ebe:	feea0fa3          	sb	a4,-1(s4)
   17ec2:	1a7d                	addi	s4,s4,-1
   17ec4:	f6fd                	bnez	a3,17eb2 <_vfiprintf_r+0x9a8>
   17ec6:	fd070713          	addi	a4,a4,-48
   17eca:	00e03733          	snez	a4,a4
   17ece:	00ecf733          	and	a4,s9,a4
   17ed2:	03000693          	li	a3,48
   17ed6:	1a071263          	bnez	a4,1807a <_vfiprintf_r+0xb70>
   17eda:	414b0b3b          	subw	s6,s6,s4
   17ede:	0008891b          	sext.w	s2,a7
   17ee2:	0168d463          	bge	a7,s6,17eea <_vfiprintf_r+0x9e0>
   17ee6:	000b091b          	sext.w	s2,s6
   17eea:	76c6                	ld	a3,112(sp)
   17eec:	5726                	lw	a4,104(sp)
   17eee:	084cff93          	andi	t6,s9,132
   17ef2:	85b6                	mv	a1,a3
   17ef4:	863a                	mv	a2,a4
   17ef6:	f80f8563          	beqz	t6,17680 <_vfiprintf_r+0x176>
   17efa:	05714603          	lbu	a2,87(sp)
   17efe:	f402                	sd	zero,40(sp)
   17f00:	f8061963          	bnez	a2,17692 <_vfiprintf_r+0x188>
   17f04:	fc4ff06f          	j	176c8 <_vfiprintf_r+0x1be>
   17f08:	000dc703          	lbu	a4,0(s11)
   17f0c:	0c21                	addi	s8,s8,8
   17f0e:	f00ff06f          	j	1760e <_vfiprintf_r+0x104>
   17f12:	4709                	li	a4,2
   17f14:	f43a                	sd	a4,40(sp)
   17f16:	b6d1                	j	17ada <_vfiprintf_r+0x5d0>
   17f18:	4f81                	li	t6,0
   17f1a:	f78ff06f          	j	17692 <_vfiprintf_r+0x188>
   17f1e:	8366                	mv	t1,s9
   17f20:	000c3703          	ld	a4,0(s8)
   17f24:	8c9a                	mv	s9,t1
   17f26:	8c2a                	mv	s8,a0
   17f28:	8d3a                	mv	s10,a4
   17f2a:	b06d                	j	177d4 <_vfiprintf_r+0x2ca>
   17f2c:	8966                	mv	s2,s9
   17f2e:	b2f9                	j	178fc <_vfiprintf_r+0x3f2>
   17f30:	8c72                	mv	s8,t3
   17f32:	4b01                	li	s6,0
   17f34:	4881                	li	a7,0
   17f36:	0dc10a13          	addi	s4,sp,220
   17f3a:	4905                	li	s2,1
   17f3c:	b0c1                	j	177fc <_vfiprintf_r+0x2f2>
   17f3e:	8c72                	mv	s8,t3
   17f40:	b7060613          	addi	a2,a2,-1168
   17f44:	4e81                	li	t4,0
   17f46:	4509                	li	a0,2
   17f48:	0dc10b13          	addi	s6,sp,220
   17f4c:	8a5a                	mv	s4,s6
   17f4e:	00f6f713          	andi	a4,a3,15
   17f52:	9732                	add	a4,a4,a2
   17f54:	00074703          	lbu	a4,0(a4)
   17f58:	8291                	srli	a3,a3,0x4
   17f5a:	1a7d                	addi	s4,s4,-1
   17f5c:	00ea0023          	sb	a4,0(s4)
   17f60:	f6fd                	bnez	a3,17f4e <_vfiprintf_r+0xa44>
   17f62:	414b0b3b          	subw	s6,s6,s4
   17f66:	0008891b          	sext.w	s2,a7
   17f6a:	a768dce3          	bge	a7,s6,179e2 <_vfiprintf_r+0x4d8>
   17f6e:	000b091b          	sext.w	s2,s6
   17f72:	bc85                	j	179e2 <_vfiprintf_r+0x4d8>
   17f74:	4b01                	li	s6,0
   17f76:	4881                	li	a7,0
   17f78:	0dc10a13          	addi	s4,sp,220
   17f7c:	b7bd                	j	17eea <_vfiprintf_r+0x9e0>
   17f7e:	58fd                	li	a7,-1
   17f80:	8daa                	mv	s11,a0
   17f82:	e90ff06f          	j	17612 <_vfiprintf_r+0x108>
   17f86:	6669                	lui	a2,0x1a
   17f88:	020cf693          	andi	a3,s9,32
   17f8c:	b8860613          	addi	a2,a2,-1144 # 19b88 <__clzdi2+0x122>
   17f90:	008c0e13          	addi	t3,s8,8
   17f94:	e2a1                	bnez	a3,17fd4 <_vfiprintf_r+0xaca>
   17f96:	010cf693          	andi	a3,s9,16
   17f9a:	ee8d                	bnez	a3,17fd4 <_vfiprintf_r+0xaca>
   17f9c:	040cf693          	andi	a3,s9,64
   17fa0:	16068c63          	beqz	a3,18118 <_vfiprintf_r+0xc0e>
   17fa4:	000c5683          	lhu	a3,0(s8)
   17fa8:	00d035b3          	snez	a1,a3
   17fac:	00bcf533          	and	a0,s9,a1
   17fb0:	e90d                	bnez	a0,17fe2 <_vfiprintf_r+0xad8>
   17fb2:	04010ba3          	sb	zero,87(sp)
   17fb6:	bffcfc93          	andi	s9,s9,-1025
   17fba:	8c72                	mv	s8,t3
   17fbc:	4e81                	li	t4,0
   17fbe:	a008d4e3          	bgez	a7,179c6 <_vfiprintf_r+0x4bc>
   17fc2:	b759                	j	17f48 <_vfiprintf_r+0xa3e>
   17fc4:	6669                	lui	a2,0x1a
   17fc6:	020cf693          	andi	a3,s9,32
   17fca:	b7060613          	addi	a2,a2,-1168 # 19b70 <__clzdi2+0x10a>
   17fce:	008c0e13          	addi	t3,s8,8
   17fd2:	d2f1                	beqz	a3,17f96 <_vfiprintf_r+0xa8c>
   17fd4:	000c3683          	ld	a3,0(s8)
   17fd8:	00d035b3          	snez	a1,a3
   17fdc:	00bcf533          	and	a0,s9,a1
   17fe0:	d969                	beqz	a0,17fb2 <_vfiprintf_r+0xaa8>
   17fe2:	04e10ca3          	sb	a4,89(sp)
   17fe6:	03000713          	li	a4,48
   17fea:	04010ba3          	sb	zero,87(sp)
   17fee:	04e10c23          	sb	a4,88(sp)
   17ff2:	1408d163          	bgez	a7,18134 <_vfiprintf_r+0xc2a>
   17ff6:	bffcf313          	andi	t1,s9,-1025
   17ffa:	00236c93          	ori	s9,t1,2
   17ffe:	8c72                	mv	s8,t3
   18000:	4e81                	li	t4,0
   18002:	4509                	li	a0,2
   18004:	b791                	j	17f48 <_vfiprintf_r+0xa3e>
   18006:	8552                	mv	a0,s4
   18008:	e83e                	sd	a5,16(sp)
   1800a:	c01f80ef          	jal	10c0a <strlen>
   1800e:	00050b1b          	sext.w	s6,a0
   18012:	67c2                	ld	a5,16(sp)
   18014:	875a                	mv	a4,s6
   18016:	000b5363          	bgez	s6,1801c <_vfiprintf_r+0xb12>
   1801a:	4701                	li	a4,0
   1801c:	05714683          	lbu	a3,87(sp)
   18020:	0007091b          	sext.w	s2,a4
   18024:	ca81                	beqz	a3,18034 <_vfiprintf_r+0xb2a>
   18026:	0017091b          	addiw	s2,a4,1
   1802a:	4881                	li	a7,0
   1802c:	fd0ff06f          	j	177fc <_vfiprintf_r+0x2f2>
   18030:	8b46                	mv	s6,a7
   18032:	8946                	mv	s2,a7
   18034:	4881                	li	a7,0
   18036:	e3aff06f          	j	17670 <_vfiprintf_r+0x166>
   1803a:	200cf713          	andi	a4,s9,512
   1803e:	04010ba3          	sb	zero,87(sp)
   18042:	12071863          	bnez	a4,18172 <_vfiprintf_r+0xc68>
   18046:	000c6d03          	lwu	s10,0(s8)
   1804a:	9008dee3          	bgez	a7,17966 <_vfiprintf_r+0x45c>
   1804e:	8c2a                	mv	s8,a0
   18050:	b8a1                	j	178a8 <_vfiprintf_r+0x39e>
   18052:	6502                	ld	a0,0(sp)
   18054:	1090                	addi	a2,sp,96
   18056:	85ce                	mv	a1,s3
   18058:	e846                	sd	a7,16(sp)
   1805a:	e8afb0ef          	jal	136e4 <__sprint_r>
   1805e:	8faa                	mv	t6,a0
   18060:	f0051863          	bnez	a0,17770 <_vfiprintf_r+0x266>
   18064:	05714783          	lbu	a5,87(sp)
   18068:	76c6                	ld	a3,112(sp)
   1806a:	5726                	lw	a4,104(sp)
   1806c:	68c2                	ld	a7,16(sp)
   1806e:	ebdd                	bnez	a5,18124 <_vfiprintf_r+0xc1a>
   18070:	77a2                	ld	a5,40(sp)
   18072:	cfe9                	beqz	a5,1814c <_vfiprintf_r+0xc42>
   18074:	87d6                	mv	a5,s5
   18076:	e3aff06f          	j	176b0 <_vfiprintf_r+0x1a6>
   1807a:	1679                	addi	a2,a2,-2
   1807c:	40cb0b3b          	subw	s6,s6,a2
   18080:	feda0fa3          	sb	a3,-1(s4)
   18084:	0008891b          	sext.w	s2,a7
   18088:	0168d463          	bge	a7,s6,18090 <_vfiprintf_r+0xb86>
   1808c:	000b091b          	sext.w	s2,s6
   18090:	8a32                	mv	s4,a2
   18092:	bda1                	j	17eea <_vfiprintf_r+0x9e0>
   18094:	d8af80ef          	jal	1061e <__sinit>
   18098:	c8cff06f          	j	17524 <_vfiprintf_r+0x1a>
   1809c:	001dc703          	lbu	a4,1(s11)
   180a0:	200cec93          	ori	s9,s9,512
   180a4:	0d85                	addi	s11,s11,1
   180a6:	d68ff06f          	j	1760e <_vfiprintf_r+0x104>
   180aa:	001dc703          	lbu	a4,1(s11)
   180ae:	020cec93          	ori	s9,s9,32
   180b2:	0d85                	addi	s11,s11,1
   180b4:	d5aff06f          	j	1760e <_vfiprintf_r+0x104>
   180b8:	76c6                	ld	a3,112(sp)
   180ba:	5726                	lw	a4,104(sp)
   180bc:	004cf913          	andi	s2,s9,4
   180c0:	85b6                	mv	a1,a3
   180c2:	863a                	mv	a2,a4
   180c4:	8caa                	mv	s9,a0
   180c6:	4b01                	li	s6,0
   180c8:	a00901e3          	beqz	s2,17aca <_vfiprintf_r+0x5c0>
   180cc:	4901                	li	s2,0
   180ce:	4881                	li	a7,0
   180d0:	0dc10a13          	addi	s4,sp,220
   180d4:	dfcff06f          	j	176d0 <_vfiprintf_r+0x1c6>
   180d8:	4719                	li	a4,6
   180da:	0008891b          	sext.w	s2,a7
   180de:	07176463          	bltu	a4,a7,18146 <_vfiprintf_r+0xc3c>
   180e2:	6e69                	lui	t3,0x1a
   180e4:	8b4a                	mv	s6,s2
   180e6:	ba0e0a13          	addi	s4,t3,-1120 # 19ba0 <__clzdi2+0x13a>
   180ea:	4881                	li	a7,0
   180ec:	d84ff06f          	j	17670 <_vfiprintf_r+0x166>
   180f0:	200cf713          	andi	a4,s9,512
   180f4:	cf49                	beqz	a4,1818e <_vfiprintf_r+0xc84>
   180f6:	000c4683          	lbu	a3,0(s8)
   180fa:	8966                	mv	s2,s9
   180fc:	8c2a                	mv	s8,a0
   180fe:	805ff06f          	j	17902 <_vfiprintf_r+0x3f8>
   18102:	200cf713          	andi	a4,s9,512
   18106:	c341                	beqz	a4,18186 <_vfiprintf_r+0xc7c>
   18108:	018d1d1b          	slliw	s10,s10,0x18
   1810c:	418d5d1b          	sraiw	s10,s10,0x18
   18110:	8c2a                	mv	s8,a0
   18112:	876a                	mv	a4,s10
   18114:	ec0ff06f          	j	177d4 <_vfiprintf_r+0x2ca>
   18118:	200cf693          	andi	a3,s9,512
   1811c:	c2b5                	beqz	a3,18180 <_vfiprintf_r+0xc76>
   1811e:	000c4683          	lbu	a3,0(s8)
   18122:	b559                	j	17fa8 <_vfiprintf_r+0xa9e>
   18124:	87d6                	mv	a5,s5
   18126:	d6cff06f          	j	17692 <_vfiprintf_r+0x188>
   1812a:	6669                	lui	a2,0x1a
   1812c:	24060613          	addi	a2,a2,576 # 1a240 <zeroes.0>
   18130:	e832                	sd	a2,16(sp)
   18132:	b995                	j	17da6 <_vfiprintf_r+0x89c>
   18134:	b7fcf313          	andi	t1,s9,-1153
   18138:	00236c93          	ori	s9,t1,2
   1813c:	8c72                	mv	s8,t3
   1813e:	4509                	li	a0,2
   18140:	05714e83          	lbu	t4,87(sp)
   18144:	b511                	j	17f48 <_vfiprintf_r+0xa3e>
   18146:	0007091b          	sext.w	s2,a4
   1814a:	bf61                	j	180e2 <_vfiprintf_r+0xbd8>
   1814c:	87d6                	mv	a5,s5
   1814e:	d82ff06f          	j	176d0 <_vfiprintf_r+0x1c6>
   18152:	8c2a                	mv	s8,a0
   18154:	8cf2                	mv	s9,t3
   18156:	4881                	li	a7,0
   18158:	0dc10a13          	addi	s4,sp,220
   1815c:	4905                	li	s2,1
   1815e:	e9eff06f          	j	177fc <_vfiprintf_r+0x2f2>
   18162:	000c3703          	ld	a4,0(s8)
   18166:	6622                	ld	a2,8(sp)
   18168:	8c36                	mv	s8,a3
   1816a:	00c71023          	sh	a2,0(a4)
   1816e:	c2eff06f          	j	1759c <_vfiprintf_r+0x92>
   18172:	000c4d03          	lbu	s10,0(s8)
   18176:	fe08d863          	bgez	a7,17966 <_vfiprintf_r+0x45c>
   1817a:	8c2a                	mv	s8,a0
   1817c:	f2cff06f          	j	178a8 <_vfiprintf_r+0x39e>
   18180:	000c6683          	lwu	a3,0(s8)
   18184:	b515                	j	17fa8 <_vfiprintf_r+0xa9e>
   18186:	8c2a                	mv	s8,a0
   18188:	876a                	mv	a4,s10
   1818a:	e4aff06f          	j	177d4 <_vfiprintf_r+0x2ca>
   1818e:	000c6683          	lwu	a3,0(s8)
   18192:	8966                	mv	s2,s9
   18194:	8c2a                	mv	s8,a0
   18196:	f6cff06f          	j	17902 <_vfiprintf_r+0x3f8>
   1819a:	8caa                	mv	s9,a0
   1819c:	f0cff06f          	j	178a8 <_vfiprintf_r+0x39e>
   181a0:	6502                	ld	a0,0(sp)
   181a2:	1090                	addi	a2,sp,96
   181a4:	85ce                	mv	a1,s3
   181a6:	d3efb0ef          	jal	136e4 <__sprint_r>
   181aa:	dc6ff06f          	j	17770 <_vfiprintf_r+0x266>
   181ae:	6606                	ld	a2,64(sp)
   181b0:	75e2                	ld	a1,56(sp)
   181b2:	e4c6                	sd	a7,72(sp)
   181b4:	40ca0733          	sub	a4,s4,a2
   181b8:	853a                	mv	a0,a4
   181ba:	f43e                	sd	a5,40(sp)
   181bc:	f076                	sd	t4,32(sp)
   181be:	e83a                	sd	a4,16(sp)
   181c0:	ec5fb0ef          	jal	14084 <strncpy>
   181c4:	ccccd5b7          	lui	a1,0xccccd
   181c8:	ccd58593          	addi	a1,a1,-819 # ffffffffcccccccd <__BSS_END__+0xffffffffcccb07a5>
   181cc:	02059613          	slli	a2,a1,0x20
   181d0:	962e                	add	a2,a2,a1
   181d2:	02cd3d33          	mulhu	s10,s10,a2
   181d6:	77c2                	ld	a5,48(sp)
   181d8:	6742                	ld	a4,16(sp)
   181da:	7e82                	ld	t4,32(sp)
   181dc:	0017c583          	lbu	a1,1(a5)
   181e0:	68a6                	ld	a7,72(sp)
   181e2:	fff70a13          	addi	s4,a4,-1
   181e6:	00b035b3          	snez	a1,a1
   181ea:	97ae                	add	a5,a5,a1
   181ec:	f83e                	sd	a5,48(sp)
   181ee:	003d5d13          	srli	s10,s10,0x3
   181f2:	02cd3633          	mulhu	a2,s10,a2
   181f6:	77a2                	ld	a5,40(sp)
   181f8:	4585                	li	a1,1
   181fa:	46a5                	li	a3,9
   181fc:	00365513          	srli	a0,a2,0x3
   18200:	00251613          	slli	a2,a0,0x2
   18204:	962a                	add	a2,a2,a0
   18206:	0606                	slli	a2,a2,0x1
   18208:	40cd0633          	sub	a2,s10,a2
   1820c:	0306061b          	addiw	a2,a2,48
   18210:	fec70fa3          	sb	a2,-1(a4)
   18214:	ba65                	j	17bcc <_vfiprintf_r+0x6c2>
   18216:	e0070de3          	beqz	a4,18030 <_vfiprintf_r+0xb26>
   1821a:	0018891b          	addiw	s2,a7,1
   1821e:	8b46                	mv	s6,a7
   18220:	4881                	li	a7,0
   18222:	ddaff06f          	j	177fc <_vfiprintf_r+0x2f2>
   18226:	c310                	sw	a2,0(a4)
   18228:	8c36                	mv	s8,a3
   1822a:	b72ff06f          	j	1759c <_vfiprintf_r+0x92>
   1822e:	57fd                	li	a5,-1
   18230:	e43e                	sd	a5,8(sp)
   18232:	d4aff06f          	j	1777c <_vfiprintf_r+0x272>
   18236:	8c2a                	mv	s8,a0
   18238:	8cf2                	mv	s9,t3
   1823a:	bd49                	j	180cc <_vfiprintf_r+0xbc2>
   1823c:	8c2a                	mv	s8,a0
   1823e:	8cf2                	mv	s9,t3
   18240:	e68ff06f          	j	178a8 <_vfiprintf_r+0x39e>
   18244:	000c2703          	lw	a4,0(s8)
   18248:	0c21                	addi	s8,s8,8
   1824a:	0007089b          	sext.w	a7,a4
   1824e:	00075363          	bgez	a4,18254 <_vfiprintf_r+0xd4a>
   18252:	58fd                	li	a7,-1
   18254:	001dc703          	lbu	a4,1(s11)
   18258:	8daa                	mv	s11,a0
   1825a:	bb4ff06f          	j	1760e <_vfiprintf_r+0x104>
   1825e:	8c72                	mv	s8,t3
   18260:	e48ff06f          	j	178a8 <_vfiprintf_r+0x39e>
   18264:	8966                	mv	s2,s9
   18266:	82bff06f          	j	17a90 <_vfiprintf_r+0x586>

000000000001826a <vfiprintf>:
   1826a:	872a                	mv	a4,a0
   1826c:	1f81b503          	ld	a0,504(gp) # 1bf20 <_impure_ptr>
   18270:	86b2                	mv	a3,a2
   18272:	862e                	mv	a2,a1
   18274:	85ba                	mv	a1,a4
   18276:	a94ff06f          	j	1750a <_vfiprintf_r>

000000000001827a <__sbprintf>:
   1827a:	0105d783          	lhu	a5,16(a1)
   1827e:	0ac5ae83          	lw	t4,172(a1)
   18282:	0125de03          	lhu	t3,18(a1)
   18286:	0305b303          	ld	t1,48(a1)
   1828a:	0405b883          	ld	a7,64(a1)
   1828e:	b2010113          	addi	sp,sp,-1248
   18292:	9bf5                	andi	a5,a5,-3
   18294:	0c010813          	addi	a6,sp,192
   18298:	40000713          	li	a4,1024
   1829c:	4c813823          	sd	s0,1232(sp)
   182a0:	842e                	mv	s0,a1
   182a2:	080c                	addi	a1,sp,16
   182a4:	4c913423          	sd	s1,1224(sp)
   182a8:	02f11023          	sh	a5,32(sp)
   182ac:	4c113c23          	sd	ra,1240(sp)
   182b0:	dc02                	sw	zero,56(sp)
   182b2:	df76                	sw	t4,188(sp)
   182b4:	03c11123          	sh	t3,34(sp)
   182b8:	e09a                	sd	t1,64(sp)
   182ba:	e8c6                	sd	a7,80(sp)
   182bc:	e842                	sd	a6,16(sp)
   182be:	f442                	sd	a6,40(sp)
   182c0:	ce3a                	sw	a4,28(sp)
   182c2:	d83a                	sw	a4,48(sp)
   182c4:	84aa                	mv	s1,a0
   182c6:	a44ff0ef          	jal	1750a <_vfiprintf_r>
   182ca:	87aa                	mv	a5,a0
   182cc:	02055763          	bgez	a0,182fa <__sbprintf+0x80>
   182d0:	02015703          	lhu	a4,32(sp)
   182d4:	04077713          	andi	a4,a4,64
   182d8:	c719                	beqz	a4,182e6 <__sbprintf+0x6c>
   182da:	01045703          	lhu	a4,16(s0)
   182de:	04076713          	ori	a4,a4,64
   182e2:	00e41823          	sh	a4,16(s0)
   182e6:	4d813083          	ld	ra,1240(sp)
   182ea:	4d013403          	ld	s0,1232(sp)
   182ee:	4c813483          	ld	s1,1224(sp)
   182f2:	853e                	mv	a0,a5
   182f4:	4e010113          	addi	sp,sp,1248
   182f8:	8082                	ret
   182fa:	e42a                	sd	a0,8(sp)
   182fc:	080c                	addi	a1,sp,16
   182fe:	8526                	mv	a0,s1
   18300:	e76fb0ef          	jal	13976 <_fflush_r>
   18304:	67a2                	ld	a5,8(sp)
   18306:	d569                	beqz	a0,182d0 <__sbprintf+0x56>
   18308:	57fd                	li	a5,-1
   1830a:	b7d9                	j	182d0 <__sbprintf+0x56>

000000000001830c <__errno>:
   1830c:	1f81b503          	ld	a0,504(gp) # 1bf20 <_impure_ptr>
   18310:	8082                	ret

0000000000018312 <abort>:
   18312:	1141                	addi	sp,sp,-16
   18314:	4519                	li	a0,6
   18316:	e406                	sd	ra,8(sp)
   18318:	178000ef          	jal	18490 <raise>
   1831c:	4505                	li	a0,1
   1831e:	360000ef          	jal	1867e <_exit>

0000000000018322 <_init_signal_r>:
   18322:	15053703          	ld	a4,336(a0)
   18326:	c319                	beqz	a4,1832c <_init_signal_r+0xa>
   18328:	4501                	li	a0,0
   1832a:	8082                	ret
   1832c:	1101                	addi	sp,sp,-32
   1832e:	10000593          	li	a1,256
   18332:	ec06                	sd	ra,24(sp)
   18334:	e42a                	sd	a0,8(sp)
   18336:	d5ff80ef          	jal	11094 <_malloc_r>
   1833a:	67a2                	ld	a5,8(sp)
   1833c:	14a7b823          	sd	a0,336(a5)
   18340:	cd01                	beqz	a0,18358 <_init_signal_r+0x36>
   18342:	10050793          	addi	a5,a0,256
   18346:	00053023          	sd	zero,0(a0)
   1834a:	0521                	addi	a0,a0,8
   1834c:	fef51de3          	bne	a0,a5,18346 <_init_signal_r+0x24>
   18350:	4501                	li	a0,0
   18352:	60e2                	ld	ra,24(sp)
   18354:	6105                	addi	sp,sp,32
   18356:	8082                	ret
   18358:	557d                	li	a0,-1
   1835a:	bfe5                	j	18352 <_init_signal_r+0x30>

000000000001835c <_signal_r>:
   1835c:	477d                	li	a4,31
   1835e:	00b76a63          	bltu	a4,a1,18372 <_signal_r+0x16>
   18362:	15053683          	ld	a3,336(a0)
   18366:	ca91                	beqz	a3,1837a <_signal_r+0x1e>
   18368:	058e                	slli	a1,a1,0x3
   1836a:	96ae                	add	a3,a3,a1
   1836c:	6288                	ld	a0,0(a3)
   1836e:	e290                	sd	a2,0(a3)
   18370:	8082                	ret
   18372:	4759                	li	a4,22
   18374:	c118                	sw	a4,0(a0)
   18376:	557d                	li	a0,-1
   18378:	8082                	ret
   1837a:	7179                	addi	sp,sp,-48
   1837c:	e42e                	sd	a1,8(sp)
   1837e:	10000593          	li	a1,256
   18382:	f406                	sd	ra,40(sp)
   18384:	ec2a                	sd	a0,24(sp)
   18386:	e832                	sd	a2,16(sp)
   18388:	d0df80ef          	jal	11094 <_malloc_r>
   1838c:	67e2                	ld	a5,24(sp)
   1838e:	86aa                	mv	a3,a0
   18390:	14a7b823          	sd	a0,336(a5)
   18394:	c11d                	beqz	a0,183ba <_signal_r+0x5e>
   18396:	6642                	ld	a2,16(sp)
   18398:	6722                	ld	a4,8(sp)
   1839a:	87aa                	mv	a5,a0
   1839c:	10050593          	addi	a1,a0,256
   183a0:	0007b023          	sd	zero,0(a5)
   183a4:	07a1                	addi	a5,a5,8
   183a6:	fef59de3          	bne	a1,a5,183a0 <_signal_r+0x44>
   183aa:	00371593          	slli	a1,a4,0x3
   183ae:	96ae                	add	a3,a3,a1
   183b0:	6288                	ld	a0,0(a3)
   183b2:	e290                	sd	a2,0(a3)
   183b4:	70a2                	ld	ra,40(sp)
   183b6:	6145                	addi	sp,sp,48
   183b8:	8082                	ret
   183ba:	557d                	li	a0,-1
   183bc:	bfe5                	j	183b4 <_signal_r+0x58>

00000000000183be <_raise_r>:
   183be:	47fd                	li	a5,31
   183c0:	04b7ec63          	bltu	a5,a1,18418 <_raise_r+0x5a>
   183c4:	15053783          	ld	a5,336(a0)
   183c8:	1101                	addi	sp,sp,-32
   183ca:	ec06                	sd	ra,24(sp)
   183cc:	872a                	mv	a4,a0
   183ce:	862e                	mv	a2,a1
   183d0:	c785                	beqz	a5,183f8 <_raise_r+0x3a>
   183d2:	00359693          	slli	a3,a1,0x3
   183d6:	97b6                	add	a5,a5,a3
   183d8:	6394                	ld	a3,0(a5)
   183da:	ce99                	beqz	a3,183f8 <_raise_r+0x3a>
   183dc:	4505                	li	a0,1
   183de:	00a68963          	beq	a3,a0,183f0 <_raise_r+0x32>
   183e2:	55fd                	li	a1,-1
   183e4:	02b68563          	beq	a3,a1,1840e <_raise_r+0x50>
   183e8:	0007b023          	sd	zero,0(a5)
   183ec:	8532                	mv	a0,a2
   183ee:	9682                	jalr	a3
   183f0:	60e2                	ld	ra,24(sp)
   183f2:	4501                	li	a0,0
   183f4:	6105                	addi	sp,sp,32
   183f6:	8082                	ret
   183f8:	853a                	mv	a0,a4
   183fa:	e432                	sd	a2,8(sp)
   183fc:	e03a                	sd	a4,0(sp)
   183fe:	254000ef          	jal	18652 <_getpid_r>
   18402:	6622                	ld	a2,8(sp)
   18404:	60e2                	ld	ra,24(sp)
   18406:	85aa                	mv	a1,a0
   18408:	6502                	ld	a0,0(sp)
   1840a:	6105                	addi	sp,sp,32
   1840c:	a431                	j	18618 <_kill_r>
   1840e:	60e2                	ld	ra,24(sp)
   18410:	47d9                	li	a5,22
   18412:	c31c                	sw	a5,0(a4)
   18414:	6105                	addi	sp,sp,32
   18416:	8082                	ret
   18418:	47d9                	li	a5,22
   1841a:	c11c                	sw	a5,0(a0)
   1841c:	557d                	li	a0,-1
   1841e:	8082                	ret

0000000000018420 <__sigtramp_r>:
   18420:	477d                	li	a4,31
   18422:	06b76563          	bltu	a4,a1,1848c <__sigtramp_r+0x6c>
   18426:	15053703          	ld	a4,336(a0)
   1842a:	1101                	addi	sp,sp,-32
   1842c:	ec06                	sd	ra,24(sp)
   1842e:	862e                	mv	a2,a1
   18430:	c715                	beqz	a4,1845c <__sigtramp_r+0x3c>
   18432:	00361793          	slli	a5,a2,0x3
   18436:	973e                	add	a4,a4,a5
   18438:	631c                	ld	a5,0(a4)
   1843a:	4505                	li	a0,1
   1843c:	cf89                	beqz	a5,18456 <__sigtramp_r+0x36>
   1843e:	56fd                	li	a3,-1
   18440:	04d78463          	beq	a5,a3,18488 <__sigtramp_r+0x68>
   18444:	86aa                	mv	a3,a0
   18446:	450d                	li	a0,3
   18448:	00d78763          	beq	a5,a3,18456 <__sigtramp_r+0x36>
   1844c:	8532                	mv	a0,a2
   1844e:	00073023          	sd	zero,0(a4)
   18452:	9782                	jalr	a5
   18454:	4501                	li	a0,0
   18456:	60e2                	ld	ra,24(sp)
   18458:	6105                	addi	sp,sp,32
   1845a:	8082                	ret
   1845c:	e02e                	sd	a1,0(sp)
   1845e:	10000593          	li	a1,256
   18462:	e42a                	sd	a0,8(sp)
   18464:	c31f80ef          	jal	11094 <_malloc_r>
   18468:	67a2                	ld	a5,8(sp)
   1846a:	872a                	mv	a4,a0
   1846c:	10050693          	addi	a3,a0,256
   18470:	14a7b823          	sd	a0,336(a5)
   18474:	6602                	ld	a2,0(sp)
   18476:	87aa                	mv	a5,a0
   18478:	557d                	li	a0,-1
   1847a:	df71                	beqz	a4,18456 <__sigtramp_r+0x36>
   1847c:	0007b023          	sd	zero,0(a5)
   18480:	07a1                	addi	a5,a5,8
   18482:	fef69de3          	bne	a3,a5,1847c <__sigtramp_r+0x5c>
   18486:	b775                	j	18432 <__sigtramp_r+0x12>
   18488:	4509                	li	a0,2
   1848a:	b7f1                	j	18456 <__sigtramp_r+0x36>
   1848c:	557d                	li	a0,-1
   1848e:	8082                	ret

0000000000018490 <raise>:
   18490:	47fd                	li	a5,31
   18492:	1f81b803          	ld	a6,504(gp) # 1bf20 <_impure_ptr>
   18496:	04a7ec63          	bltu	a5,a0,184ee <raise+0x5e>
   1849a:	15083783          	ld	a5,336(a6)
   1849e:	1101                	addi	sp,sp,-32
   184a0:	ec06                	sd	ra,24(sp)
   184a2:	862a                	mv	a2,a0
   184a4:	c39d                	beqz	a5,184ca <raise+0x3a>
   184a6:	00351713          	slli	a4,a0,0x3
   184aa:	97ba                	add	a5,a5,a4
   184ac:	6398                	ld	a4,0(a5)
   184ae:	cf11                	beqz	a4,184ca <raise+0x3a>
   184b0:	4685                	li	a3,1
   184b2:	00d70863          	beq	a4,a3,184c2 <raise+0x32>
   184b6:	567d                	li	a2,-1
   184b8:	02c70463          	beq	a4,a2,184e0 <raise+0x50>
   184bc:	0007b023          	sd	zero,0(a5)
   184c0:	9702                	jalr	a4
   184c2:	60e2                	ld	ra,24(sp)
   184c4:	4501                	li	a0,0
   184c6:	6105                	addi	sp,sp,32
   184c8:	8082                	ret
   184ca:	8542                	mv	a0,a6
   184cc:	e432                	sd	a2,8(sp)
   184ce:	e042                	sd	a6,0(sp)
   184d0:	182000ef          	jal	18652 <_getpid_r>
   184d4:	6622                	ld	a2,8(sp)
   184d6:	60e2                	ld	ra,24(sp)
   184d8:	85aa                	mv	a1,a0
   184da:	6502                	ld	a0,0(sp)
   184dc:	6105                	addi	sp,sp,32
   184de:	aa2d                	j	18618 <_kill_r>
   184e0:	60e2                	ld	ra,24(sp)
   184e2:	47d9                	li	a5,22
   184e4:	00f82023          	sw	a5,0(a6)
   184e8:	8536                	mv	a0,a3
   184ea:	6105                	addi	sp,sp,32
   184ec:	8082                	ret
   184ee:	47d9                	li	a5,22
   184f0:	00f82023          	sw	a5,0(a6)
   184f4:	557d                	li	a0,-1
   184f6:	8082                	ret

00000000000184f8 <signal>:
   184f8:	477d                	li	a4,31
   184fa:	1f81b783          	ld	a5,504(gp) # 1bf20 <_impure_ptr>
   184fe:	00a76c63          	bltu	a4,a0,18516 <signal+0x1e>
   18502:	872a                	mv	a4,a0
   18504:	1507b503          	ld	a0,336(a5)
   18508:	c919                	beqz	a0,1851e <signal+0x26>
   1850a:	070e                	slli	a4,a4,0x3
   1850c:	00e507b3          	add	a5,a0,a4
   18510:	6388                	ld	a0,0(a5)
   18512:	e38c                	sd	a1,0(a5)
   18514:	8082                	ret
   18516:	4759                	li	a4,22
   18518:	c398                	sw	a4,0(a5)
   1851a:	557d                	li	a0,-1
   1851c:	8082                	ret
   1851e:	7179                	addi	sp,sp,-48
   18520:	ec2e                	sd	a1,24(sp)
   18522:	853e                	mv	a0,a5
   18524:	10000593          	li	a1,256
   18528:	e43e                	sd	a5,8(sp)
   1852a:	f406                	sd	ra,40(sp)
   1852c:	e83a                	sd	a4,16(sp)
   1852e:	b67f80ef          	jal	11094 <_malloc_r>
   18532:	67a2                	ld	a5,8(sp)
   18534:	14a7b823          	sd	a0,336(a5)
   18538:	c11d                	beqz	a0,1855e <signal+0x66>
   1853a:	6662                	ld	a2,24(sp)
   1853c:	6742                	ld	a4,16(sp)
   1853e:	87aa                	mv	a5,a0
   18540:	10050693          	addi	a3,a0,256
   18544:	0007b023          	sd	zero,0(a5)
   18548:	07a1                	addi	a5,a5,8
   1854a:	fef69de3          	bne	a3,a5,18544 <signal+0x4c>
   1854e:	070e                	slli	a4,a4,0x3
   18550:	00e507b3          	add	a5,a0,a4
   18554:	6388                	ld	a0,0(a5)
   18556:	e390                	sd	a2,0(a5)
   18558:	70a2                	ld	ra,40(sp)
   1855a:	6145                	addi	sp,sp,48
   1855c:	8082                	ret
   1855e:	557d                	li	a0,-1
   18560:	bfe5                	j	18558 <signal+0x60>

0000000000018562 <_init_signal>:
   18562:	1f81b783          	ld	a5,504(gp) # 1bf20 <_impure_ptr>
   18566:	1507b703          	ld	a4,336(a5)
   1856a:	c319                	beqz	a4,18570 <_init_signal+0xe>
   1856c:	4501                	li	a0,0
   1856e:	8082                	ret
   18570:	1101                	addi	sp,sp,-32
   18572:	853e                	mv	a0,a5
   18574:	10000593          	li	a1,256
   18578:	e43e                	sd	a5,8(sp)
   1857a:	ec06                	sd	ra,24(sp)
   1857c:	b19f80ef          	jal	11094 <_malloc_r>
   18580:	67a2                	ld	a5,8(sp)
   18582:	14a7b823          	sd	a0,336(a5)
   18586:	cd01                	beqz	a0,1859e <_init_signal+0x3c>
   18588:	10050793          	addi	a5,a0,256
   1858c:	00053023          	sd	zero,0(a0)
   18590:	0521                	addi	a0,a0,8
   18592:	fef51de3          	bne	a0,a5,1858c <_init_signal+0x2a>
   18596:	4501                	li	a0,0
   18598:	60e2                	ld	ra,24(sp)
   1859a:	6105                	addi	sp,sp,32
   1859c:	8082                	ret
   1859e:	557d                	li	a0,-1
   185a0:	bfe5                	j	18598 <_init_signal+0x36>

00000000000185a2 <__sigtramp>:
   185a2:	47fd                	li	a5,31
   185a4:	06a7e863          	bltu	a5,a0,18614 <__sigtramp+0x72>
   185a8:	1f81b783          	ld	a5,504(gp) # 1bf20 <_impure_ptr>
   185ac:	1101                	addi	sp,sp,-32
   185ae:	ec06                	sd	ra,24(sp)
   185b0:	1507b703          	ld	a4,336(a5)
   185b4:	862a                	mv	a2,a0
   185b6:	c715                	beqz	a4,185e2 <__sigtramp+0x40>
   185b8:	00361793          	slli	a5,a2,0x3
   185bc:	973e                	add	a4,a4,a5
   185be:	631c                	ld	a5,0(a4)
   185c0:	4505                	li	a0,1
   185c2:	cf89                	beqz	a5,185dc <__sigtramp+0x3a>
   185c4:	56fd                	li	a3,-1
   185c6:	04d78563          	beq	a5,a3,18610 <__sigtramp+0x6e>
   185ca:	86aa                	mv	a3,a0
   185cc:	450d                	li	a0,3
   185ce:	00d78763          	beq	a5,a3,185dc <__sigtramp+0x3a>
   185d2:	8532                	mv	a0,a2
   185d4:	00073023          	sd	zero,0(a4)
   185d8:	9782                	jalr	a5
   185da:	4501                	li	a0,0
   185dc:	60e2                	ld	ra,24(sp)
   185de:	6105                	addi	sp,sp,32
   185e0:	8082                	ret
   185e2:	e42a                	sd	a0,8(sp)
   185e4:	10000593          	li	a1,256
   185e8:	853e                	mv	a0,a5
   185ea:	e03e                	sd	a5,0(sp)
   185ec:	aa9f80ef          	jal	11094 <_malloc_r>
   185f0:	6782                	ld	a5,0(sp)
   185f2:	872a                	mv	a4,a0
   185f4:	10050693          	addi	a3,a0,256
   185f8:	14a7b823          	sd	a0,336(a5)
   185fc:	6622                	ld	a2,8(sp)
   185fe:	87aa                	mv	a5,a0
   18600:	557d                	li	a0,-1
   18602:	df69                	beqz	a4,185dc <__sigtramp+0x3a>
   18604:	0007b023          	sd	zero,0(a5)
   18608:	07a1                	addi	a5,a5,8
   1860a:	fef69de3          	bne	a3,a5,18604 <__sigtramp+0x62>
   1860e:	b76d                	j	185b8 <__sigtramp+0x16>
   18610:	4509                	li	a0,2
   18612:	b7e9                	j	185dc <__sigtramp+0x3a>
   18614:	557d                	li	a0,-1
   18616:	8082                	ret

0000000000018618 <_kill_r>:
   18618:	1101                	addi	sp,sp,-32
   1861a:	87ae                	mv	a5,a1
   1861c:	e822                	sd	s0,16(sp)
   1861e:	e426                	sd	s1,8(sp)
   18620:	85b2                	mv	a1,a2
   18622:	84aa                	mv	s1,a0
   18624:	853e                	mv	a0,a5
   18626:	ec06                	sd	ra,24(sp)
   18628:	2001ac23          	sw	zero,536(gp) # 1bf40 <errno>
   1862c:	0e0000ef          	jal	1870c <_kill>
   18630:	57fd                	li	a5,-1
   18632:	00f50763          	beq	a0,a5,18640 <_kill_r+0x28>
   18636:	60e2                	ld	ra,24(sp)
   18638:	6442                	ld	s0,16(sp)
   1863a:	64a2                	ld	s1,8(sp)
   1863c:	6105                	addi	sp,sp,32
   1863e:	8082                	ret
   18640:	2181a783          	lw	a5,536(gp) # 1bf40 <errno>
   18644:	dbed                	beqz	a5,18636 <_kill_r+0x1e>
   18646:	60e2                	ld	ra,24(sp)
   18648:	6442                	ld	s0,16(sp)
   1864a:	c09c                	sw	a5,0(s1)
   1864c:	64a2                	ld	s1,8(sp)
   1864e:	6105                	addi	sp,sp,32
   18650:	8082                	ret

0000000000018652 <_getpid_r>:
   18652:	a841                	j	186e2 <_getpid>

0000000000018654 <_close>:
   18654:	03900893          	li	a7,57
   18658:	00000073          	ecall
   1865c:	00054463          	bltz	a0,18664 <_close+0x10>
   18660:	2501                	sext.w	a0,a0
   18662:	8082                	ret
   18664:	1101                	addi	sp,sp,-32
   18666:	ec06                	sd	ra,24(sp)
   18668:	e42a                	sd	a0,8(sp)
   1866a:	ca3ff0ef          	jal	1830c <__errno>
   1866e:	67a2                	ld	a5,8(sp)
   18670:	60e2                	ld	ra,24(sp)
   18672:	40f007bb          	negw	a5,a5
   18676:	c11c                	sw	a5,0(a0)
   18678:	557d                	li	a0,-1
   1867a:	6105                	addi	sp,sp,32
   1867c:	8082                	ret

000000000001867e <_exit>:
   1867e:	05d00893          	li	a7,93
   18682:	00000073          	ecall
   18686:	00054363          	bltz	a0,1868c <_exit+0xe>
   1868a:	a001                	j	1868a <_exit+0xc>
   1868c:	1101                	addi	sp,sp,-32
   1868e:	ec06                	sd	ra,24(sp)
   18690:	e42a                	sd	a0,8(sp)
   18692:	c7bff0ef          	jal	1830c <__errno>
   18696:	67a2                	ld	a5,8(sp)
   18698:	40f007bb          	negw	a5,a5
   1869c:	c11c                	sw	a5,0(a0)
   1869e:	a001                	j	1869e <_exit+0x20>

00000000000186a0 <_fstat>:
   186a0:	7135                	addi	sp,sp,-160
   186a2:	872e                	mv	a4,a1
   186a4:	ed06                	sd	ra,152(sp)
   186a6:	e922                	sd	s0,144(sp)
   186a8:	05000893          	li	a7,80
   186ac:	080c                	addi	a1,sp,16
   186ae:	00000073          	ecall
   186b2:	00054d63          	bltz	a0,186cc <_fstat+0x2c>
   186b6:	0005041b          	sext.w	s0,a0
   186ba:	080c                	addi	a1,sp,16
   186bc:	853a                	mv	a0,a4
   186be:	134000ef          	jal	187f2 <_conv_stat>
   186c2:	60ea                	ld	ra,152(sp)
   186c4:	8522                	mv	a0,s0
   186c6:	644a                	ld	s0,144(sp)
   186c8:	610d                	addi	sp,sp,160
   186ca:	8082                	ret
   186cc:	e03a                	sd	a4,0(sp)
   186ce:	e42a                	sd	a0,8(sp)
   186d0:	c3dff0ef          	jal	1830c <__errno>
   186d4:	67a2                	ld	a5,8(sp)
   186d6:	6702                	ld	a4,0(sp)
   186d8:	547d                	li	s0,-1
   186da:	40f007bb          	negw	a5,a5
   186de:	c11c                	sw	a5,0(a0)
   186e0:	bfe9                	j	186ba <_fstat+0x1a>

00000000000186e2 <_getpid>:
   186e2:	4505                	li	a0,1
   186e4:	8082                	ret

00000000000186e6 <_isatty>:
   186e6:	7119                	addi	sp,sp,-128
   186e8:	002c                	addi	a1,sp,8
   186ea:	fc86                	sd	ra,120(sp)
   186ec:	fb5ff0ef          	jal	186a0 <_fstat>
   186f0:	57fd                	li	a5,-1
   186f2:	00f50963          	beq	a0,a5,18704 <_isatty+0x1e>
   186f6:	4532                	lw	a0,12(sp)
   186f8:	70e6                	ld	ra,120(sp)
   186fa:	00d5551b          	srliw	a0,a0,0xd
   186fe:	8905                	andi	a0,a0,1
   18700:	6109                	addi	sp,sp,128
   18702:	8082                	ret
   18704:	70e6                	ld	ra,120(sp)
   18706:	4501                	li	a0,0
   18708:	6109                	addi	sp,sp,128
   1870a:	8082                	ret

000000000001870c <_kill>:
   1870c:	1141                	addi	sp,sp,-16
   1870e:	e406                	sd	ra,8(sp)
   18710:	bfdff0ef          	jal	1830c <__errno>
   18714:	60a2                	ld	ra,8(sp)
   18716:	47d9                	li	a5,22
   18718:	c11c                	sw	a5,0(a0)
   1871a:	557d                	li	a0,-1
   1871c:	0141                	addi	sp,sp,16
   1871e:	8082                	ret

0000000000018720 <_lseek>:
   18720:	03e00893          	li	a7,62
   18724:	00000073          	ecall
   18728:	00054363          	bltz	a0,1872e <_lseek+0xe>
   1872c:	8082                	ret
   1872e:	1101                	addi	sp,sp,-32
   18730:	ec06                	sd	ra,24(sp)
   18732:	e42a                	sd	a0,8(sp)
   18734:	bd9ff0ef          	jal	1830c <__errno>
   18738:	67a2                	ld	a5,8(sp)
   1873a:	60e2                	ld	ra,24(sp)
   1873c:	40f007bb          	negw	a5,a5
   18740:	c11c                	sw	a5,0(a0)
   18742:	57fd                	li	a5,-1
   18744:	853e                	mv	a0,a5
   18746:	6105                	addi	sp,sp,32
   18748:	8082                	ret

000000000001874a <_read>:
   1874a:	03f00893          	li	a7,63
   1874e:	00000073          	ecall
   18752:	00054363          	bltz	a0,18758 <_read+0xe>
   18756:	8082                	ret
   18758:	1101                	addi	sp,sp,-32
   1875a:	ec06                	sd	ra,24(sp)
   1875c:	e42a                	sd	a0,8(sp)
   1875e:	bafff0ef          	jal	1830c <__errno>
   18762:	67a2                	ld	a5,8(sp)
   18764:	60e2                	ld	ra,24(sp)
   18766:	40f007bb          	negw	a5,a5
   1876a:	c11c                	sw	a5,0(a0)
   1876c:	57fd                	li	a5,-1
   1876e:	853e                	mv	a0,a5
   18770:	6105                	addi	sp,sp,32
   18772:	8082                	ret

0000000000018774 <_sbrk>:
   18774:	2481b783          	ld	a5,584(gp) # 1bf70 <heap_end.0>
   18778:	1141                	addi	sp,sp,-16
   1877a:	e406                	sd	ra,8(sp)
   1877c:	872a                	mv	a4,a0
   1877e:	ef81                	bnez	a5,18796 <_sbrk+0x22>
   18780:	0d600893          	li	a7,214
   18784:	4501                	li	a0,0
   18786:	00000073          	ecall
   1878a:	57fd                	li	a5,-1
   1878c:	02f50663          	beq	a0,a5,187b8 <_sbrk+0x44>
   18790:	87aa                	mv	a5,a0
   18792:	24a1b423          	sd	a0,584(gp) # 1bf70 <heap_end.0>
   18796:	00f70533          	add	a0,a4,a5
   1879a:	0d600893          	li	a7,214
   1879e:	00000073          	ecall
   187a2:	2481b783          	ld	a5,584(gp) # 1bf70 <heap_end.0>
   187a6:	973e                	add	a4,a4,a5
   187a8:	00e51863          	bne	a0,a4,187b8 <_sbrk+0x44>
   187ac:	60a2                	ld	ra,8(sp)
   187ae:	24a1b423          	sd	a0,584(gp) # 1bf70 <heap_end.0>
   187b2:	853e                	mv	a0,a5
   187b4:	0141                	addi	sp,sp,16
   187b6:	8082                	ret
   187b8:	b55ff0ef          	jal	1830c <__errno>
   187bc:	60a2                	ld	ra,8(sp)
   187be:	47b1                	li	a5,12
   187c0:	c11c                	sw	a5,0(a0)
   187c2:	557d                	li	a0,-1
   187c4:	0141                	addi	sp,sp,16
   187c6:	8082                	ret

00000000000187c8 <_write>:
   187c8:	04000893          	li	a7,64
   187cc:	00000073          	ecall
   187d0:	00054363          	bltz	a0,187d6 <_write+0xe>
   187d4:	8082                	ret
   187d6:	1101                	addi	sp,sp,-32
   187d8:	ec06                	sd	ra,24(sp)
   187da:	e42a                	sd	a0,8(sp)
   187dc:	b31ff0ef          	jal	1830c <__errno>
   187e0:	67a2                	ld	a5,8(sp)
   187e2:	60e2                	ld	ra,24(sp)
   187e4:	40f007bb          	negw	a5,a5
   187e8:	c11c                	sw	a5,0(a0)
   187ea:	57fd                	li	a5,-1
   187ec:	853e                	mv	a0,a5
   187ee:	6105                	addi	sp,sp,32
   187f0:	8082                	ret

00000000000187f2 <_conv_stat>:
   187f2:	0005b383          	ld	t2,0(a1)
   187f6:	0085b283          	ld	t0,8(a1)
   187fa:	0105af83          	lw	t6,16(a1)
   187fe:	0145af03          	lw	t5,20(a1)
   18802:	0185ae83          	lw	t4,24(a1)
   18806:	01c5ae03          	lw	t3,28(a1)
   1880a:	0205b303          	ld	t1,32(a1)
   1880e:	0305b883          	ld	a7,48(a1)
   18812:	0405b803          	ld	a6,64(a1)
   18816:	5d90                	lw	a2,56(a1)
   18818:	65b4                	ld	a3,72(a1)
   1881a:	6db8                	ld	a4,88(a1)
   1881c:	75bc                	ld	a5,104(a1)
   1881e:	00751023          	sh	t2,0(a0)
   18822:	00551123          	sh	t0,2(a0)
   18826:	01f52223          	sw	t6,4(a0)
   1882a:	01e51423          	sh	t5,8(a0)
   1882e:	01d51523          	sh	t4,10(a0)
   18832:	01c51623          	sh	t3,12(a0)
   18836:	00651723          	sh	t1,14(a0)
   1883a:	01153823          	sd	a7,16(a0)
   1883e:	05053823          	sd	a6,80(a0)
   18842:	e530                	sd	a2,72(a0)
   18844:	ed14                	sd	a3,24(a0)
   18846:	f518                	sd	a4,40(a0)
   18848:	fd1c                	sd	a5,56(a0)
   1884a:	8082                	ret

000000000001884c <__eqtf2>:
   1884c:	002027f3          	frrm	a5
   18850:	00169313          	slli	t1,a3,0x1
   18854:	00159713          	slli	a4,a1,0x1
   18858:	03135813          	srli	a6,t1,0x31
   1885c:	6321                	lui	t1,0x8
   1885e:	01059793          	slli	a5,a1,0x10
   18862:	03175893          	srli	a7,a4,0x31
   18866:	137d                	addi	t1,t1,-1 # 7fff <exit-0x8121>
   18868:	01069713          	slli	a4,a3,0x10
   1886c:	83c1                	srli	a5,a5,0x10
   1886e:	91fd                	srli	a1,a1,0x3f
   18870:	8341                	srli	a4,a4,0x10
   18872:	92fd                	srli	a3,a3,0x3f
   18874:	00689963          	bne	a7,t1,18886 <__eqtf2+0x3a>
   18878:	00a7e333          	or	t1,a5,a0
   1887c:	00031f63          	bnez	t1,1889a <__eqtf2+0x4e>
   18880:	05181763          	bne	a6,a7,188ce <__eqtf2+0x82>
   18884:	a019                	j	1888a <__eqtf2+0x3e>
   18886:	02681b63          	bne	a6,t1,188bc <__eqtf2+0x70>
   1888a:	00e66333          	or	t1,a2,a4
   1888e:	02030763          	beqz	t1,188bc <__eqtf2+0x70>
   18892:	66a1                	lui	a3,0x8
   18894:	16fd                	addi	a3,a3,-1 # 7fff <exit-0x8121>
   18896:	00d89a63          	bne	a7,a3,188aa <__eqtf2+0x5e>
   1889a:	8d5d                	or	a0,a0,a5
   1889c:	c119                	beqz	a0,188a2 <__eqtf2+0x56>
   1889e:	93bd                	srli	a5,a5,0x2f
   188a0:	cb99                	beqz	a5,188b6 <__eqtf2+0x6a>
   188a2:	67a1                	lui	a5,0x8
   188a4:	17fd                	addi	a5,a5,-1 # 7fff <exit-0x8121>
   188a6:	00f81663          	bne	a6,a5,188b2 <__eqtf2+0x66>
   188aa:	8e59                	or	a2,a2,a4
   188ac:	c219                	beqz	a2,188b2 <__eqtf2+0x66>
   188ae:	933d                	srli	a4,a4,0x2f
   188b0:	c319                	beqz	a4,188b6 <__eqtf2+0x6a>
   188b2:	4505                	li	a0,1
   188b4:	8082                	ret
   188b6:	00186073          	csrsi	fflags,16
   188ba:	bfe5                	j	188b2 <__eqtf2+0x66>
   188bc:	41088833          	sub	a6,a7,a6
   188c0:	8e09                	sub	a2,a2,a0
   188c2:	00c86833          	or	a6,a6,a2
   188c6:	00081463          	bnez	a6,188ce <__eqtf2+0x82>
   188ca:	00e78563          	beq	a5,a4,188d4 <__eqtf2+0x88>
   188ce:	4705                	li	a4,1
   188d0:	853a                	mv	a0,a4
   188d2:	8082                	ret
   188d4:	4701                	li	a4,0
   188d6:	fed58de3          	beq	a1,a3,188d0 <__eqtf2+0x84>
   188da:	fe089ae3          	bnez	a7,188ce <__eqtf2+0x82>
   188de:	8fc9                	or	a5,a5,a0
   188e0:	00f03733          	snez	a4,a5
   188e4:	b7f5                	j	188d0 <__eqtf2+0x84>

00000000000188e6 <__getf2>:
   188e6:	002027f3          	frrm	a5
   188ea:	00159793          	slli	a5,a1,0x1
   188ee:	0317de13          	srli	t3,a5,0x31
   188f2:	00169793          	slli	a5,a3,0x1
   188f6:	0317d813          	srli	a6,a5,0x31
   188fa:	67a1                	lui	a5,0x8
   188fc:	01059713          	slli	a4,a1,0x10
   18900:	17fd                	addi	a5,a5,-1 # 7fff <exit-0x8121>
   18902:	8341                	srli	a4,a4,0x10
   18904:	91fd                	srli	a1,a1,0x3f
   18906:	03f6d313          	srli	t1,a3,0x3f
   1890a:	04fe0163          	beq	t3,a5,1894c <__getf2+0x66>
   1890e:	68a1                	lui	a7,0x8
   18910:	06c2                	slli	a3,a3,0x10
   18912:	18fd                	addi	a7,a7,-1 # 7fff <exit-0x8121>
   18914:	82c1                	srli	a3,a3,0x10
   18916:	87c2                	mv	a5,a6
   18918:	01181663          	bne	a6,a7,18924 <__getf2+0x3e>
   1891c:	00c6e8b3          	or	a7,a3,a2
   18920:	02089963          	bnez	a7,18952 <__getf2+0x6c>
   18924:	4881                	li	a7,0
   18926:	000e1663          	bnez	t3,18932 <__getf2+0x4c>
   1892a:	00a768b3          	or	a7,a4,a0
   1892e:	0018b893          	seqz	a7,a7
   18932:	04081a63          	bnez	a6,18986 <__getf2+0xa0>
   18936:	00c6eeb3          	or	t4,a3,a2
   1893a:	02088063          	beqz	a7,1895a <__getf2+0x74>
   1893e:	020e8263          	beqz	t4,18962 <__getf2+0x7c>
   18942:	4785                	li	a5,1
   18944:	00031f63          	bnez	t1,18962 <__getf2+0x7c>
   18948:	57fd                	li	a5,-1
   1894a:	a821                	j	18962 <__getf2+0x7c>
   1894c:	00a767b3          	or	a5,a4,a0
   18950:	dfdd                	beqz	a5,1890e <__getf2+0x28>
   18952:	00186073          	csrsi	fflags,16
   18956:	57f9                	li	a5,-2
   18958:	a029                	j	18962 <__getf2+0x7c>
   1895a:	020e9863          	bnez	t4,1898a <__getf2+0xa4>
   1895e:	57fd                	li	a5,-1
   18960:	cd85                	beqz	a1,18998 <__getf2+0xb2>
   18962:	853e                	mv	a0,a5
   18964:	8082                	ret
   18966:	fd0e4ee3          	blt	t3,a6,18942 <__getf2+0x5c>
   1896a:	fee6eae3          	bltu	a3,a4,1895e <__getf2+0x78>
   1896e:	00a67463          	bgeu	a2,a0,18976 <__getf2+0x90>
   18972:	fed706e3          	beq	a4,a3,1895e <__getf2+0x78>
   18976:	00c56563          	bltu	a0,a2,18980 <__getf2+0x9a>
   1897a:	4781                	li	a5,0
   1897c:	fed773e3          	bgeu	a4,a3,18962 <__getf2+0x7c>
   18980:	4785                	li	a5,1
   18982:	f1e5                	bnez	a1,18962 <__getf2+0x7c>
   18984:	b7d1                	j	18948 <__getf2+0x62>
   18986:	fa089ee3          	bnez	a7,18942 <__getf2+0x5c>
   1898a:	fcb31ae3          	bne	t1,a1,1895e <__getf2+0x78>
   1898e:	fdc85ce3          	bge	a6,t3,18966 <__getf2+0x80>
   18992:	57fd                	li	a5,-1
   18994:	fc0317e3          	bnez	t1,18962 <__getf2+0x7c>
   18998:	4785                	li	a5,1
   1899a:	b7e1                	j	18962 <__getf2+0x7c>

000000000001899c <__letf2>:
   1899c:	002027f3          	frrm	a5
   189a0:	00159793          	slli	a5,a1,0x1
   189a4:	0317de13          	srli	t3,a5,0x31
   189a8:	00169793          	slli	a5,a3,0x1
   189ac:	0317d813          	srli	a6,a5,0x31
   189b0:	67a1                	lui	a5,0x8
   189b2:	01059713          	slli	a4,a1,0x10
   189b6:	17fd                	addi	a5,a5,-1 # 7fff <exit-0x8121>
   189b8:	8341                	srli	a4,a4,0x10
   189ba:	91fd                	srli	a1,a1,0x3f
   189bc:	03f6d313          	srli	t1,a3,0x3f
   189c0:	04fe0163          	beq	t3,a5,18a02 <__letf2+0x66>
   189c4:	68a1                	lui	a7,0x8
   189c6:	06c2                	slli	a3,a3,0x10
   189c8:	18fd                	addi	a7,a7,-1 # 7fff <exit-0x8121>
   189ca:	82c1                	srli	a3,a3,0x10
   189cc:	87c2                	mv	a5,a6
   189ce:	01181663          	bne	a6,a7,189da <__letf2+0x3e>
   189d2:	00c6e8b3          	or	a7,a3,a2
   189d6:	02089963          	bnez	a7,18a08 <__letf2+0x6c>
   189da:	4881                	li	a7,0
   189dc:	000e1663          	bnez	t3,189e8 <__letf2+0x4c>
   189e0:	00a768b3          	or	a7,a4,a0
   189e4:	0018b893          	seqz	a7,a7
   189e8:	04081a63          	bnez	a6,18a3c <__letf2+0xa0>
   189ec:	00c6eeb3          	or	t4,a3,a2
   189f0:	02088063          	beqz	a7,18a10 <__letf2+0x74>
   189f4:	020e8263          	beqz	t4,18a18 <__letf2+0x7c>
   189f8:	4785                	li	a5,1
   189fa:	00031f63          	bnez	t1,18a18 <__letf2+0x7c>
   189fe:	57fd                	li	a5,-1
   18a00:	a821                	j	18a18 <__letf2+0x7c>
   18a02:	00a767b3          	or	a5,a4,a0
   18a06:	dfdd                	beqz	a5,189c4 <__letf2+0x28>
   18a08:	00186073          	csrsi	fflags,16
   18a0c:	4789                	li	a5,2
   18a0e:	a029                	j	18a18 <__letf2+0x7c>
   18a10:	020e9863          	bnez	t4,18a40 <__letf2+0xa4>
   18a14:	57fd                	li	a5,-1
   18a16:	cd85                	beqz	a1,18a4e <__letf2+0xb2>
   18a18:	853e                	mv	a0,a5
   18a1a:	8082                	ret
   18a1c:	fd0e4ee3          	blt	t3,a6,189f8 <__letf2+0x5c>
   18a20:	fee6eae3          	bltu	a3,a4,18a14 <__letf2+0x78>
   18a24:	00a67463          	bgeu	a2,a0,18a2c <__letf2+0x90>
   18a28:	fed706e3          	beq	a4,a3,18a14 <__letf2+0x78>
   18a2c:	00c56563          	bltu	a0,a2,18a36 <__letf2+0x9a>
   18a30:	4781                	li	a5,0
   18a32:	fed773e3          	bgeu	a4,a3,18a18 <__letf2+0x7c>
   18a36:	4785                	li	a5,1
   18a38:	f1e5                	bnez	a1,18a18 <__letf2+0x7c>
   18a3a:	b7d1                	j	189fe <__letf2+0x62>
   18a3c:	fa089ee3          	bnez	a7,189f8 <__letf2+0x5c>
   18a40:	fcb31ae3          	bne	t1,a1,18a14 <__letf2+0x78>
   18a44:	fdc85ce3          	bge	a6,t3,18a1c <__letf2+0x80>
   18a48:	57fd                	li	a5,-1
   18a4a:	fc0317e3          	bnez	t1,18a18 <__letf2+0x7c>
   18a4e:	4785                	li	a5,1
   18a50:	b7e1                	j	18a18 <__letf2+0x7c>

0000000000018a52 <__multf3>:
   18a52:	711d                	addi	sp,sp,-96
   18a54:	e8a2                	sd	s0,80(sp)
   18a56:	f852                	sd	s4,48(sp)
   18a58:	e862                	sd	s8,16(sp)
   18a5a:	ec86                	sd	ra,88(sp)
   18a5c:	e4a6                	sd	s1,72(sp)
   18a5e:	e0ca                	sd	s2,64(sp)
   18a60:	fc4e                	sd	s3,56(sp)
   18a62:	f456                	sd	s5,40(sp)
   18a64:	f05a                	sd	s6,32(sp)
   18a66:	ec5e                	sd	s7,24(sp)
   18a68:	e466                	sd	s9,8(sp)
   18a6a:	842a                	mv	s0,a0
   18a6c:	8c32                	mv	s8,a2
   18a6e:	8a36                	mv	s4,a3
   18a70:	002029f3          	frrm	s3
   18a74:	00159793          	slli	a5,a1,0x1
   18a78:	01059913          	slli	s2,a1,0x10
   18a7c:	0317db13          	srli	s6,a5,0x31
   18a80:	2981                	sext.w	s3,s3
   18a82:	01095913          	srli	s2,s2,0x10
   18a86:	03f5da93          	srli	s5,a1,0x3f
   18a8a:	020b0763          	beqz	s6,18ab8 <__multf3+0x66>
   18a8e:	67a1                	lui	a5,0x8
   18a90:	17fd                	addi	a5,a5,-1 # 7fff <exit-0x8121>
   18a92:	08fb0363          	beq	s6,a5,18b18 <__multf3+0xc6>
   18a96:	090e                	slli	s2,s2,0x3
   18a98:	03d55793          	srli	a5,a0,0x3d
   18a9c:	0127e7b3          	or	a5,a5,s2
   18aa0:	4905                	li	s2,1
   18aa2:	194e                	slli	s2,s2,0x33
   18aa4:	0127e933          	or	s2,a5,s2
   18aa8:	77f1                	lui	a5,0xffffc
   18aaa:	0785                	addi	a5,a5,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffdfad9>
   18aac:	00351b93          	slli	s7,a0,0x3
   18ab0:	9b3e                	add	s6,s6,a5
   18ab2:	4c81                	li	s9,0
   18ab4:	4481                	li	s1,0
   18ab6:	a8b5                	j	18b32 <__multf3+0xe0>
   18ab8:	00a96bb3          	or	s7,s2,a0
   18abc:	120b8063          	beqz	s7,18bdc <__multf3+0x18a>
   18ac0:	02090d63          	beqz	s2,18afa <__multf3+0xa8>
   18ac4:	854a                	mv	a0,s2
   18ac6:	7a1000ef          	jal	19a66 <__clzdi2>
   18aca:	2501                	sext.w	a0,a0
   18acc:	ff150793          	addi	a5,a0,-15
   18ad0:	03d00713          	li	a4,61
   18ad4:	0037869b          	addiw	a3,a5,3
   18ad8:	40f707bb          	subw	a5,a4,a5
   18adc:	00d91933          	sll	s2,s2,a3
   18ae0:	00f457b3          	srl	a5,s0,a5
   18ae4:	0127e7b3          	or	a5,a5,s2
   18ae8:	00d41933          	sll	s2,s0,a3
   18aec:	7b71                	lui	s6,0xffffc
   18aee:	0b45                	addi	s6,s6,17 # ffffffffffffc011 <__BSS_END__+0xfffffffffffdfae9>
   18af0:	8bca                	mv	s7,s2
   18af2:	40ab0b33          	sub	s6,s6,a0
   18af6:	893e                	mv	s2,a5
   18af8:	bf6d                	j	18ab2 <__multf3+0x60>
   18afa:	76d000ef          	jal	19a66 <__clzdi2>
   18afe:	0405051b          	addiw	a0,a0,64
   18b02:	ff150793          	addi	a5,a0,-15
   18b06:	03c00713          	li	a4,60
   18b0a:	fcf753e3          	bge	a4,a5,18ad0 <__multf3+0x7e>
   18b0e:	fc37879b          	addiw	a5,a5,-61
   18b12:	00f417b3          	sll	a5,s0,a5
   18b16:	bfd9                	j	18aec <__multf3+0x9a>
   18b18:	00a96bb3          	or	s7,s2,a0
   18b1c:	0c0b8463          	beqz	s7,18be4 <__multf3+0x192>
   18b20:	02f95493          	srli	s1,s2,0x2f
   18b24:	0014b493          	seqz	s1,s1
   18b28:	0044949b          	slliw	s1,s1,0x4
   18b2c:	8baa                	mv	s7,a0
   18b2e:	2b01                	sext.w	s6,s6
   18b30:	4c8d                	li	s9,3
   18b32:	001a1693          	slli	a3,s4,0x1
   18b36:	010a1413          	slli	s0,s4,0x10
   18b3a:	0316d713          	srli	a4,a3,0x31
   18b3e:	87e2                	mv	a5,s8
   18b40:	8041                	srli	s0,s0,0x10
   18b42:	03fa5a13          	srli	s4,s4,0x3f
   18b46:	c35d                	beqz	a4,18bec <__multf3+0x19a>
   18b48:	66a1                	lui	a3,0x8
   18b4a:	16fd                	addi	a3,a3,-1 # 7fff <exit-0x8121>
   18b4c:	0ed70e63          	beq	a4,a3,18c48 <__multf3+0x1f6>
   18b50:	040e                	slli	s0,s0,0x3
   18b52:	03dc5693          	srli	a3,s8,0x3d
   18b56:	8ec1                	or	a3,a3,s0
   18b58:	4405                	li	s0,1
   18b5a:	144e                	slli	s0,s0,0x33
   18b5c:	8c55                	or	s0,s0,a3
   18b5e:	76f1                	lui	a3,0xffffc
   18b60:	0685                	addi	a3,a3,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffdfad9>
   18b62:	003c1793          	slli	a5,s8,0x3
   18b66:	9736                	add	a4,a4,a3
   18b68:	4881                	li	a7,0
   18b6a:	002c9693          	slli	a3,s9,0x2
   18b6e:	01670633          	add	a2,a4,s6
   18b72:	0116e6b3          	or	a3,a3,a7
   18b76:	472d                	li	a4,11
   18b78:	00160813          	addi	a6,a2,1
   18b7c:	10d74e63          	blt	a4,a3,18c98 <__multf3+0x246>
   18b80:	4509                	li	a0,2
   18b82:	014ac5b3          	xor	a1,s5,s4
   18b86:	4705                	li	a4,1
   18b88:	0ed54463          	blt	a0,a3,18c70 <__multf3+0x21e>
   18b8c:	16fd                	addi	a3,a3,-1
   18b8e:	10d76c63          	bltu	a4,a3,18ca6 <__multf3+0x254>
   18b92:	8cc6                	mv	s9,a7
   18b94:	4709                	li	a4,2
   18b96:	4cec8263          	beq	s9,a4,1905a <__multf3+0x608>
   18b9a:	470d                	li	a4,3
   18b9c:	2eec9763          	bne	s9,a4,18e8a <__multf3+0x438>
   18ba0:	4705                	li	a4,1
   18ba2:	66a1                	lui	a3,0x8
   18ba4:	173e                	slli	a4,a4,0x2f
   18ba6:	4501                	li	a0,0
   18ba8:	16fd                	addi	a3,a3,-1 # 7fff <exit-0x8121>
   18baa:	4581                	li	a1,0
   18bac:	00f5979b          	slliw	a5,a1,0xf
   18bb0:	8fd5                	or	a5,a5,a3
   18bb2:	0742                	slli	a4,a4,0x10
   18bb4:	17c2                	slli	a5,a5,0x30
   18bb6:	01075593          	srli	a1,a4,0x10
   18bba:	8ddd                	or	a1,a1,a5
   18bbc:	c099                	beqz	s1,18bc2 <__multf3+0x170>
   18bbe:	0014a073          	csrs	fflags,s1
   18bc2:	60e6                	ld	ra,88(sp)
   18bc4:	6446                	ld	s0,80(sp)
   18bc6:	64a6                	ld	s1,72(sp)
   18bc8:	6906                	ld	s2,64(sp)
   18bca:	79e2                	ld	s3,56(sp)
   18bcc:	7a42                	ld	s4,48(sp)
   18bce:	7aa2                	ld	s5,40(sp)
   18bd0:	7b02                	ld	s6,32(sp)
   18bd2:	6be2                	ld	s7,24(sp)
   18bd4:	6c42                	ld	s8,16(sp)
   18bd6:	6ca2                	ld	s9,8(sp)
   18bd8:	6125                	addi	sp,sp,96
   18bda:	8082                	ret
   18bdc:	4901                	li	s2,0
   18bde:	4b01                	li	s6,0
   18be0:	4c85                	li	s9,1
   18be2:	bdc9                	j	18ab4 <__multf3+0x62>
   18be4:	4901                	li	s2,0
   18be6:	2b01                	sext.w	s6,s6
   18be8:	4c89                	li	s9,2
   18bea:	b5e9                	j	18ab4 <__multf3+0x62>
   18bec:	018467b3          	or	a5,s0,s8
   18bf0:	c7bd                	beqz	a5,18c5e <__multf3+0x20c>
   18bf2:	c81d                	beqz	s0,18c28 <__multf3+0x1d6>
   18bf4:	8522                	mv	a0,s0
   18bf6:	671000ef          	jal	19a66 <__clzdi2>
   18bfa:	2501                	sext.w	a0,a0
   18bfc:	ff150793          	addi	a5,a0,-15
   18c00:	03d00713          	li	a4,61
   18c04:	0037861b          	addiw	a2,a5,3
   18c08:	40f707bb          	subw	a5,a4,a5
   18c0c:	00c41433          	sll	s0,s0,a2
   18c10:	00fc57b3          	srl	a5,s8,a5
   18c14:	0087e6b3          	or	a3,a5,s0
   18c18:	00cc1433          	sll	s0,s8,a2
   18c1c:	7771                	lui	a4,0xffffc
   18c1e:	0745                	addi	a4,a4,17 # ffffffffffffc011 <__BSS_END__+0xfffffffffffdfae9>
   18c20:	87a2                	mv	a5,s0
   18c22:	8f09                	sub	a4,a4,a0
   18c24:	8436                	mv	s0,a3
   18c26:	b789                	j	18b68 <__multf3+0x116>
   18c28:	8562                	mv	a0,s8
   18c2a:	63d000ef          	jal	19a66 <__clzdi2>
   18c2e:	0405051b          	addiw	a0,a0,64
   18c32:	ff150793          	addi	a5,a0,-15
   18c36:	03c00713          	li	a4,60
   18c3a:	fcf753e3          	bge	a4,a5,18c00 <__multf3+0x1ae>
   18c3e:	fc37879b          	addiw	a5,a5,-61
   18c42:	00fc16b3          	sll	a3,s8,a5
   18c46:	bfd9                	j	18c1c <__multf3+0x1ca>
   18c48:	018466b3          	or	a3,s0,s8
   18c4c:	ce89                	beqz	a3,18c66 <__multf3+0x214>
   18c4e:	56fd                	li	a3,-1
   18c50:	82c5                	srli	a3,a3,0x11
   18c52:	2701                	sext.w	a4,a4
   18c54:	488d                	li	a7,3
   18c56:	f086eae3          	bltu	a3,s0,18b6a <__multf3+0x118>
   18c5a:	44c1                	li	s1,16
   18c5c:	b739                	j	18b6a <__multf3+0x118>
   18c5e:	4401                	li	s0,0
   18c60:	4701                	li	a4,0
   18c62:	4885                	li	a7,1
   18c64:	b719                	j	18b6a <__multf3+0x118>
   18c66:	4401                	li	s0,0
   18c68:	4781                	li	a5,0
   18c6a:	2701                	sext.w	a4,a4
   18c6c:	4889                	li	a7,2
   18c6e:	bdf5                	j	18b6a <__multf3+0x118>
   18c70:	00d716b3          	sll	a3,a4,a3
   18c74:	5306f513          	andi	a0,a3,1328
   18c78:	e505                	bnez	a0,18ca0 <__multf3+0x24e>
   18c7a:	6505                	lui	a0,0x1
   18c7c:	88850513          	addi	a0,a0,-1912 # 888 <exit-0xf898>
   18c80:	8d75                	and	a0,a0,a3
   18c82:	20051263          	bnez	a0,18e86 <__multf3+0x434>
   18c86:	2406f693          	andi	a3,a3,576
   18c8a:	ce91                	beqz	a3,18ca6 <__multf3+0x254>
   18c8c:	66a1                	lui	a3,0x8
   18c8e:	173e                	slli	a4,a4,0x2f
   18c90:	16fd                	addi	a3,a3,-1 # 7fff <exit-0x8121>
   18c92:	4581                	li	a1,0
   18c94:	44c1                	li	s1,16
   18c96:	bf19                	j	18bac <__multf3+0x15a>
   18c98:	47bd                	li	a5,15
   18c9a:	f0f683e3          	beq	a3,a5,18ba0 <__multf3+0x14e>
   18c9e:	85d6                	mv	a1,s5
   18ca0:	844a                	mv	s0,s2
   18ca2:	87de                	mv	a5,s7
   18ca4:	bdc5                	j	18b94 <__multf3+0x142>
   18ca6:	008786b3          	add	a3,a5,s0
   18caa:	020bd513          	srli	a0,s7,0x20
   18cae:	0207d893          	srli	a7,a5,0x20
   18cb2:	01790733          	add	a4,s2,s7
   18cb6:	00f6bfb3          	sltu	t6,a3,a5
   18cba:	1b82                	slli	s7,s7,0x20
   18cbc:	1782                	slli	a5,a5,0x20
   18cbe:	020bdb93          	srli	s7,s7,0x20
   18cc2:	9381                	srli	a5,a5,0x20
   18cc4:	02fb8eb3          	mul	t4,s7,a5
   18cc8:	01273f33          	sltu	t5,a4,s2
   18ccc:	02f507b3          	mul	a5,a0,a5
   18cd0:	03150533          	mul	a0,a0,a7
   18cd4:	037888b3          	mul	a7,a7,s7
   18cd8:	00f88333          	add	t1,a7,a5
   18cdc:	020ed893          	srli	a7,t4,0x20
   18ce0:	989a                	add	a7,a7,t1
   18ce2:	00f8f563          	bgeu	a7,a5,18cec <__multf3+0x29a>
   18ce6:	4785                	li	a5,1
   18ce8:	1782                	slli	a5,a5,0x20
   18cea:	953e                	add	a0,a0,a5
   18cec:	0208de13          	srli	t3,a7,0x20
   18cf0:	9e2a                	add	t3,t3,a0
   18cf2:	1e82                	slli	t4,t4,0x20
   18cf4:	02071313          	slli	t1,a4,0x20
   18cf8:	02069513          	slli	a0,a3,0x20
   18cfc:	02035313          	srli	t1,t1,0x20
   18d00:	020ede93          	srli	t4,t4,0x20
   18d04:	02075293          	srli	t0,a4,0x20
   18d08:	0206d793          	srli	a5,a3,0x20
   18d0c:	9101                	srli	a0,a0,0x20
   18d0e:	1882                	slli	a7,a7,0x20
   18d10:	98f6                	add	a7,a7,t4
   18d12:	02a30eb3          	mul	t4,t1,a0
   18d16:	02a28533          	mul	a0,t0,a0
   18d1a:	02f282b3          	mul	t0,t0,a5
   18d1e:	026787b3          	mul	a5,a5,t1
   18d22:	020ed313          	srli	t1,t4,0x20
   18d26:	97aa                	add	a5,a5,a0
   18d28:	933e                	add	t1,t1,a5
   18d2a:	00a37563          	bgeu	t1,a0,18d34 <__multf3+0x2e2>
   18d2e:	4785                	li	a5,1
   18d30:	1782                	slli	a5,a5,0x20
   18d32:	92be                	add	t0,t0,a5
   18d34:	02095393          	srli	t2,s2,0x20
   18d38:	02045793          	srli	a5,s0,0x20
   18d3c:	1902                	slli	s2,s2,0x20
   18d3e:	1402                	slli	s0,s0,0x20
   18d40:	02095913          	srli	s2,s2,0x20
   18d44:	9001                	srli	s0,s0,0x20
   18d46:	02890a33          	mul	s4,s2,s0
   18d4a:	1e82                	slli	t4,t4,0x20
   18d4c:	020ede93          	srli	t4,t4,0x20
   18d50:	02035513          	srli	a0,t1,0x20
   18d54:	1302                	slli	t1,t1,0x20
   18d56:	9376                	add	t1,t1,t4
   18d58:	02838433          	mul	s0,t2,s0
   18d5c:	02f383b3          	mul	t2,t2,a5
   18d60:	032787b3          	mul	a5,a5,s2
   18d64:	00878eb3          	add	t4,a5,s0
   18d68:	020a5793          	srli	a5,s4,0x20
   18d6c:	97f6                	add	a5,a5,t4
   18d6e:	0087f563          	bgeu	a5,s0,18d78 <__multf3+0x326>
   18d72:	4e85                	li	t4,1
   18d74:	1e82                	slli	t4,t4,0x20
   18d76:	93f6                	add	t2,t2,t4
   18d78:	0207de93          	srli	t4,a5,0x20
   18d7c:	9e9e                	add	t4,t4,t2
   18d7e:	020a1393          	slli	t2,s4,0x20
   18d82:	0203d393          	srli	t2,t2,0x20
   18d86:	1782                	slli	a5,a5,0x20
   18d88:	979e                	add	a5,a5,t2
   18d8a:	41f003b3          	neg	t2,t6
   18d8e:	00777733          	and	a4,a4,t2
   18d92:	41e003b3          	neg	t2,t5
   18d96:	0076f6b3          	and	a3,a3,t2
   18d9a:	01c303b3          	add	t2,t1,t3
   18d9e:	0063b333          	sltu	t1,t2,t1
   18da2:	951a                	add	a0,a0,t1
   18da4:	9516                	add	a0,a0,t0
   18da6:	01ff7f33          	and	t5,t5,t6
   18daa:	00653333          	sltu	t1,a0,t1
   18dae:	972a                	add	a4,a4,a0
   18db0:	937a                	add	t1,t1,t5
   18db2:	00a73533          	sltu	a0,a4,a0
   18db6:	9736                	add	a4,a4,a3
   18db8:	951a                	add	a0,a0,t1
   18dba:	00d736b3          	sltu	a3,a4,a3
   18dbe:	41c70fb3          	sub	t6,a4,t3
   18dc2:	96aa                	add	a3,a3,a0
   18dc4:	40ee0e33          	sub	t3,t3,a4
   18dc8:	41138533          	sub	a0,t2,a7
   18dcc:	00a3b333          	sltu	t1,t2,a0
   18dd0:	001e3e13          	seqz	t3,t3
   18dd4:	406f8f33          	sub	t5,t6,t1
   18dd8:	01f73733          	sltu	a4,a4,t6
   18ddc:	01c37333          	and	t1,t1,t3
   18de0:	00676733          	or	a4,a4,t1
   18de4:	40f50333          	sub	t1,a0,a5
   18de8:	00653533          	sltu	a0,a0,t1
   18dec:	41df0fb3          	sub	t6,t5,t4
   18df0:	40a78e33          	sub	t3,a5,a0
   18df4:	9e7e                	add	t3,t3,t6
   18df6:	8e99                	sub	a3,a3,a4
   18df8:	00fe3733          	sltu	a4,t3,a5
   18dfc:	001fb793          	seqz	a5,t6
   18e00:	96f6                	add	a3,a3,t4
   18e02:	8d7d                	and	a0,a0,a5
   18e04:	01ff37b3          	sltu	a5,t5,t6
   18e08:	9736                	add	a4,a4,a3
   18e0a:	8fc9                	or	a5,a5,a0
   18e0c:	8f1d                	sub	a4,a4,a5
   18e0e:	00d31793          	slli	a5,t1,0xd
   18e12:	0117e7b3          	or	a5,a5,a7
   18e16:	00f037b3          	snez	a5,a5
   18e1a:	03335313          	srli	t1,t1,0x33
   18e1e:	0736                	slli	a4,a4,0xd
   18e20:	00de1693          	slli	a3,t3,0xd
   18e24:	0067e7b3          	or	a5,a5,t1
   18e28:	033e5413          	srli	s0,t3,0x33
   18e2c:	8fd5                	or	a5,a5,a3
   18e2e:	00b71693          	slli	a3,a4,0xb
   18e32:	8c59                	or	s0,s0,a4
   18e34:	0606d163          	bgez	a3,18e96 <__multf3+0x444>
   18e38:	0017d713          	srli	a4,a5,0x1
   18e3c:	8b85                	andi	a5,a5,1
   18e3e:	8f5d                	or	a4,a4,a5
   18e40:	03f41793          	slli	a5,s0,0x3f
   18e44:	8fd9                	or	a5,a5,a4
   18e46:	8005                	srli	s0,s0,0x1
   18e48:	6691                	lui	a3,0x4
   18e4a:	16fd                	addi	a3,a3,-1 # 3fff <exit-0xc121>
   18e4c:	96c2                	add	a3,a3,a6
   18e4e:	0ad05763          	blez	a3,18efc <__multf3+0x4aa>
   18e52:	0077f713          	andi	a4,a5,7
   18e56:	c739                	beqz	a4,18ea4 <__multf3+0x452>
   18e58:	0014e493          	ori	s1,s1,1
   18e5c:	4709                	li	a4,2
   18e5e:	2481                	sext.w	s1,s1
   18e60:	04e98163          	beq	s3,a4,18ea2 <__multf3+0x450>
   18e64:	470d                	li	a4,3
   18e66:	02e98a63          	beq	s3,a4,18e9a <__multf3+0x448>
   18e6a:	02099d63          	bnez	s3,18ea4 <__multf3+0x452>
   18e6e:	00f7f713          	andi	a4,a5,15
   18e72:	4611                	li	a2,4
   18e74:	02c70863          	beq	a4,a2,18ea4 <__multf3+0x452>
   18e78:	00c78733          	add	a4,a5,a2
   18e7c:	00f73633          	sltu	a2,a4,a5
   18e80:	9432                	add	s0,s0,a2
   18e82:	87ba                	mv	a5,a4
   18e84:	a005                	j	18ea4 <__multf3+0x452>
   18e86:	85d2                	mv	a1,s4
   18e88:	b329                	j	18b92 <__multf3+0x140>
   18e8a:	4705                	li	a4,1
   18e8c:	faec9ee3          	bne	s9,a4,18e48 <__multf3+0x3f6>
   18e90:	4701                	li	a4,0
   18e92:	4501                	li	a0,0
   18e94:	aa55                	j	19048 <__multf3+0x5f6>
   18e96:	8832                	mv	a6,a2
   18e98:	bf45                	j	18e48 <__multf3+0x3f6>
   18e9a:	e589                	bnez	a1,18ea4 <__multf3+0x452>
   18e9c:	00878713          	addi	a4,a5,8
   18ea0:	bff1                	j	18e7c <__multf3+0x42a>
   18ea2:	fded                	bnez	a1,18e9c <__multf3+0x44a>
   18ea4:	00b41713          	slli	a4,s0,0xb
   18ea8:	00075863          	bgez	a4,18eb8 <__multf3+0x466>
   18eac:	577d                	li	a4,-1
   18eae:	1752                	slli	a4,a4,0x34
   18eb0:	177d                	addi	a4,a4,-1
   18eb2:	6691                	lui	a3,0x4
   18eb4:	8c79                	and	s0,s0,a4
   18eb6:	96c2                	add	a3,a3,a6
   18eb8:	6621                	lui	a2,0x8
   18eba:	ffe60713          	addi	a4,a2,-2 # 7ffe <exit-0x8122>
   18ebe:	00d74963          	blt	a4,a3,18ed0 <__multf3+0x47e>
   18ec2:	838d                	srli	a5,a5,0x3
   18ec4:	03d41513          	slli	a0,s0,0x3d
   18ec8:	8d5d                	or	a0,a0,a5
   18eca:	00345713          	srli	a4,s0,0x3
   18ece:	b9f9                	j	18bac <__multf3+0x15a>
   18ed0:	4789                	li	a5,2
   18ed2:	02f98363          	beq	s3,a5,18ef8 <__multf3+0x4a6>
   18ed6:	478d                	li	a5,3
   18ed8:	00f98863          	beq	s3,a5,18ee8 <__multf3+0x496>
   18edc:	00099763          	bnez	s3,18eea <__multf3+0x498>
   18ee0:	4501                	li	a0,0
   18ee2:	fff60693          	addi	a3,a2,-1
   18ee6:	a021                	j	18eee <__multf3+0x49c>
   18ee8:	dde5                	beqz	a1,18ee0 <__multf3+0x48e>
   18eea:	557d                	li	a0,-1
   18eec:	86ba                	mv	a3,a4
   18eee:	0054e493          	ori	s1,s1,5
   18ef2:	2481                	sext.w	s1,s1
   18ef4:	872a                	mv	a4,a0
   18ef6:	b95d                	j	18bac <__multf3+0x15a>
   18ef8:	f5e5                	bnez	a1,18ee0 <__multf3+0x48e>
   18efa:	bfc5                	j	18eea <__multf3+0x498>
   18efc:	eed9                	bnez	a3,18f9a <__multf3+0x548>
   18efe:	0077f693          	andi	a3,a5,7
   18f02:	8722                	mv	a4,s0
   18f04:	ce85                	beqz	a3,18f3c <__multf3+0x4ea>
   18f06:	0014e493          	ori	s1,s1,1
   18f0a:	4689                	li	a3,2
   18f0c:	2481                	sext.w	s1,s1
   18f0e:	02d98663          	beq	s3,a3,18f3a <__multf3+0x4e8>
   18f12:	468d                	li	a3,3
   18f14:	00d98f63          	beq	s3,a3,18f32 <__multf3+0x4e0>
   18f18:	02099263          	bnez	s3,18f3c <__multf3+0x4ea>
   18f1c:	00f7f693          	andi	a3,a5,15
   18f20:	4611                	li	a2,4
   18f22:	00c68d63          	beq	a3,a2,18f3c <__multf3+0x4ea>
   18f26:	ffc7b713          	sltiu	a4,a5,-4
   18f2a:	00173713          	seqz	a4,a4
   18f2e:	9722                	add	a4,a4,s0
   18f30:	a031                	j	18f3c <__multf3+0x4ea>
   18f32:	e589                	bnez	a1,18f3c <__multf3+0x4ea>
   18f34:	ff87b713          	sltiu	a4,a5,-8
   18f38:	bfcd                	j	18f2a <__multf3+0x4d8>
   18f3a:	fded                	bnez	a1,18f34 <__multf3+0x4e2>
   18f3c:	9351                	srli	a4,a4,0x34
   18f3e:	8b05                	andi	a4,a4,1
   18f40:	00174813          	xori	a6,a4,1
   18f44:	4705                	li	a4,1
   18f46:	04000613          	li	a2,64
   18f4a:	9e19                	subw	a2,a2,a4
   18f4c:	00e7d533          	srl	a0,a5,a4
   18f50:	00c416b3          	sll	a3,s0,a2
   18f54:	00c79633          	sll	a2,a5,a2
   18f58:	8ec9                	or	a3,a3,a0
   18f5a:	00c03633          	snez	a2,a2
   18f5e:	00c6e7b3          	or	a5,a3,a2
   18f62:	00e45733          	srl	a4,s0,a4
   18f66:	0077f693          	andi	a3,a5,7
   18f6a:	c2c1                	beqz	a3,18fea <__multf3+0x598>
   18f6c:	0014e493          	ori	s1,s1,1
   18f70:	4689                	li	a3,2
   18f72:	2481                	sext.w	s1,s1
   18f74:	06d98a63          	beq	s3,a3,18fe8 <__multf3+0x596>
   18f78:	468d                	li	a3,3
   18f7a:	06d98363          	beq	s3,a3,18fe0 <__multf3+0x58e>
   18f7e:	06099663          	bnez	s3,18fea <__multf3+0x598>
   18f82:	00f7f693          	andi	a3,a5,15
   18f86:	4611                	li	a2,4
   18f88:	06c68163          	beq	a3,a2,18fea <__multf3+0x598>
   18f8c:	00c786b3          	add	a3,a5,a2
   18f90:	00f6b633          	sltu	a2,a3,a5
   18f94:	9732                	add	a4,a4,a2
   18f96:	87b6                	mv	a5,a3
   18f98:	a889                	j	18fea <__multf3+0x598>
   18f9a:	f8d00713          	li	a4,-115
   18f9e:	08e6c163          	blt	a3,a4,19020 <__multf3+0x5ce>
   18fa2:	4605                	li	a2,1
   18fa4:	fc200513          	li	a0,-62
   18fa8:	40d60733          	sub	a4,a2,a3
   18fac:	00a6c463          	blt	a3,a0,18fb4 <__multf3+0x562>
   18fb0:	8832                	mv	a6,a2
   18fb2:	bf51                	j	18f46 <__multf3+0x4f4>
   18fb4:	fc07061b          	addiw	a2,a4,-64
   18fb8:	fc100813          	li	a6,-63
   18fbc:	00c45633          	srl	a2,s0,a2
   18fc0:	4501                	li	a0,0
   18fc2:	01068763          	beq	a3,a6,18fd0 <__multf3+0x57e>
   18fc6:	08000513          	li	a0,128
   18fca:	9d19                	subw	a0,a0,a4
   18fcc:	00a41533          	sll	a0,s0,a0
   18fd0:	8d5d                	or	a0,a0,a5
   18fd2:	00a03533          	snez	a0,a0
   18fd6:	00a667b3          	or	a5,a2,a0
   18fda:	4805                	li	a6,1
   18fdc:	4701                	li	a4,0
   18fde:	b761                	j	18f66 <__multf3+0x514>
   18fe0:	e589                	bnez	a1,18fea <__multf3+0x598>
   18fe2:	00878693          	addi	a3,a5,8
   18fe6:	b76d                	j	18f90 <__multf3+0x53e>
   18fe8:	fded                	bnez	a1,18fe2 <__multf3+0x590>
   18fea:	00c71693          	slli	a3,a4,0xc
   18fee:	0206d263          	bgez	a3,19012 <__multf3+0x5c0>
   18ff2:	0014e493          	ori	s1,s1,1
   18ff6:	2481                	sext.w	s1,s1
   18ff8:	4701                	li	a4,0
   18ffa:	4501                	li	a0,0
   18ffc:	4685                	li	a3,1
   18ffe:	ba0807e3          	beqz	a6,18bac <__multf3+0x15a>
   19002:	0014f793          	andi	a5,s1,1
   19006:	0017979b          	slliw	a5,a5,0x1
   1900a:	8fc5                	or	a5,a5,s1
   1900c:	0007849b          	sext.w	s1,a5
   19010:	be71                	j	18bac <__multf3+0x15a>
   19012:	03d71513          	slli	a0,a4,0x3d
   19016:	838d                	srli	a5,a5,0x3
   19018:	8d5d                	or	a0,a0,a5
   1901a:	830d                	srli	a4,a4,0x3
   1901c:	4681                	li	a3,0
   1901e:	b7c5                	j	18ffe <__multf3+0x5ac>
   19020:	00f46533          	or	a0,s0,a5
   19024:	cd11                	beqz	a0,19040 <__multf3+0x5ee>
   19026:	4789                	li	a5,2
   19028:	0014e493          	ori	s1,s1,1
   1902c:	02f98463          	beq	s3,a5,19054 <__multf3+0x602>
   19030:	478d                	li	a5,3
   19032:	00f98d63          	beq	s3,a5,1904c <__multf3+0x5fa>
   19036:	4505                	li	a0,1
   19038:	00099363          	bnez	s3,1903e <__multf3+0x5ec>
   1903c:	4515                	li	a0,5
   1903e:	810d                	srli	a0,a0,0x3
   19040:	0024e493          	ori	s1,s1,2
   19044:	2481                	sext.w	s1,s1
   19046:	4701                	li	a4,0
   19048:	4681                	li	a3,0
   1904a:	b68d                	j	18bac <__multf3+0x15a>
   1904c:	4525                	li	a0,9
   1904e:	d9e5                	beqz	a1,1903e <__multf3+0x5ec>
   19050:	4505                	li	a0,1
   19052:	b7f5                	j	1903e <__multf3+0x5ec>
   19054:	4525                	li	a0,9
   19056:	f5e5                	bnez	a1,1903e <__multf3+0x5ec>
   19058:	bfe5                	j	19050 <__multf3+0x5fe>
   1905a:	66a1                	lui	a3,0x8
   1905c:	4701                	li	a4,0
   1905e:	4501                	li	a0,0
   19060:	16fd                	addi	a3,a3,-1 # 7fff <exit-0x8121>
   19062:	b6a9                	j	18bac <__multf3+0x15a>

0000000000019064 <__subtf3>:
   19064:	7179                	addi	sp,sp,-48
   19066:	f406                	sd	ra,40(sp)
   19068:	f022                	sd	s0,32(sp)
   1906a:	ec26                	sd	s1,24(sp)
   1906c:	e84a                	sd	s2,16(sp)
   1906e:	e44e                	sd	s3,8(sp)
   19070:	e052                	sd	s4,0(sp)
   19072:	00202773          	frrm	a4
   19076:	00159793          	slli	a5,a1,0x1
   1907a:	0317d313          	srli	t1,a5,0x31
   1907e:	03f5d993          	srli	s3,a1,0x3f
   19082:	00169793          	slli	a5,a3,0x1
   19086:	05c2                	slli	a1,a1,0x10
   19088:	81b5                	srli	a1,a1,0xd
   1908a:	03d55813          	srli	a6,a0,0x3d
   1908e:	0317d893          	srli	a7,a5,0x31
   19092:	01069793          	slli	a5,a3,0x10
   19096:	83b5                	srli	a5,a5,0xd
   19098:	00b86833          	or	a6,a6,a1
   1909c:	03d65593          	srli	a1,a2,0x3d
   190a0:	8ddd                	or	a1,a1,a5
   190a2:	67a1                	lui	a5,0x8
   190a4:	17fd                	addi	a5,a5,-1 # 7fff <exit-0x8121>
   190a6:	0007091b          	sext.w	s2,a4
   190aa:	849a                	mv	s1,t1
   190ac:	050e                	slli	a0,a0,0x3
   190ae:	03f6d713          	srli	a4,a3,0x3f
   190b2:	060e                	slli	a2,a2,0x3
   190b4:	00f89663          	bne	a7,a5,190c0 <__subtf3+0x5c>
   190b8:	00c5e7b3          	or	a5,a1,a2
   190bc:	86ba                	mv	a3,a4
   190be:	e399                	bnez	a5,190c4 <__subtf3+0x60>
   190c0:	00174693          	xori	a3,a4,1
   190c4:	6721                	lui	a4,0x8
   190c6:	411307bb          	subw	a5,t1,a7
   190ca:	177d                	addi	a4,a4,-1 # 7fff <exit-0x8121>
   190cc:	35369263          	bne	a3,s3,19410 <__subtf3+0x3ac>
   190d0:	0ef05b63          	blez	a5,191c6 <__subtf3+0x162>
   190d4:	06089b63          	bnez	a7,1914a <__subtf3+0xe6>
   190d8:	00c5e6b3          	or	a3,a1,a2
   190dc:	e699                	bnez	a3,190ea <__subtf3+0x86>
   190de:	04e30863          	beq	t1,a4,1912e <__subtf3+0xca>
   190e2:	85c2                	mv	a1,a6
   190e4:	862a                	mv	a2,a0
   190e6:	4781                	li	a5,0
   190e8:	a2d5                	j	192cc <__subtf3+0x268>
   190ea:	37fd                	addiw	a5,a5,-1
   190ec:	ef9d                	bnez	a5,1912a <__subtf3+0xc6>
   190ee:	962a                	add	a2,a2,a0
   190f0:	982e                	add	a6,a6,a1
   190f2:	00a63533          	sltu	a0,a2,a0
   190f6:	00a805b3          	add	a1,a6,a0
   190fa:	00c59793          	slli	a5,a1,0xc
   190fe:	0207d463          	bgez	a5,19126 <__subtf3+0xc2>
   19102:	67a1                	lui	a5,0x8
   19104:	0485                	addi	s1,s1,1
   19106:	17fd                	addi	a5,a5,-1 # 7fff <exit-0x8121>
   19108:	2cf48a63          	beq	s1,a5,193dc <__subtf3+0x378>
   1910c:	57fd                	li	a5,-1
   1910e:	17ce                	slli	a5,a5,0x33
   19110:	17fd                	addi	a5,a5,-1
   19112:	8fed                	and	a5,a5,a1
   19114:	00165713          	srli	a4,a2,0x1
   19118:	8a05                	andi	a2,a2,1
   1911a:	8f51                	or	a4,a4,a2
   1911c:	03f79613          	slli	a2,a5,0x3f
   19120:	8e59                	or	a2,a2,a4
   19122:	0017d593          	srli	a1,a5,0x1
   19126:	4781                	li	a5,0
   19128:	a4a9                	j	19372 <__subtf3+0x30e>
   1912a:	02e31563          	bne	t1,a4,19154 <__subtf3+0xf0>
   1912e:	00a86633          	or	a2,a6,a0
   19132:	6c060b63          	beqz	a2,19808 <__subtf3+0x7a4>
   19136:	03285793          	srli	a5,a6,0x32
   1913a:	8b85                	andi	a5,a5,1
   1913c:	0017c793          	xori	a5,a5,1
   19140:	0047979b          	slliw	a5,a5,0x4
   19144:	85c2                	mv	a1,a6
   19146:	862a                	mv	a2,a0
   19148:	a251                	j	192cc <__subtf3+0x268>
   1914a:	fee302e3          	beq	t1,a4,1912e <__subtf3+0xca>
   1914e:	4705                	li	a4,1
   19150:	174e                	slli	a4,a4,0x33
   19152:	8dd9                	or	a1,a1,a4
   19154:	07400713          	li	a4,116
   19158:	06f74263          	blt	a4,a5,191bc <__subtf3+0x158>
   1915c:	03f00713          	li	a4,63
   19160:	02f74a63          	blt	a4,a5,19194 <__subtf3+0x130>
   19164:	04000693          	li	a3,64
   19168:	9e9d                	subw	a3,a3,a5
   1916a:	00d59733          	sll	a4,a1,a3
   1916e:	00f658b3          	srl	a7,a2,a5
   19172:	00d616b3          	sll	a3,a2,a3
   19176:	01176733          	or	a4,a4,a7
   1917a:	00d036b3          	snez	a3,a3
   1917e:	8f55                	or	a4,a4,a3
   19180:	00f5d7b3          	srl	a5,a1,a5
   19184:	00a70633          	add	a2,a4,a0
   19188:	97c2                	add	a5,a5,a6
   1918a:	00e63733          	sltu	a4,a2,a4
   1918e:	00e785b3          	add	a1,a5,a4
   19192:	b7a5                	j	190fa <__subtf3+0x96>
   19194:	fc07871b          	addiw	a4,a5,-64
   19198:	04000893          	li	a7,64
   1919c:	00e5d733          	srl	a4,a1,a4
   191a0:	4681                	li	a3,0
   191a2:	01178763          	beq	a5,a7,191b0 <__subtf3+0x14c>
   191a6:	08000693          	li	a3,128
   191aa:	9e9d                	subw	a3,a3,a5
   191ac:	00d596b3          	sll	a3,a1,a3
   191b0:	8ed1                	or	a3,a3,a2
   191b2:	00d036b3          	snez	a3,a3
   191b6:	8f55                	or	a4,a4,a3
   191b8:	4781                	li	a5,0
   191ba:	b7e9                	j	19184 <__subtf3+0x120>
   191bc:	00c5e733          	or	a4,a1,a2
   191c0:	00e03733          	snez	a4,a4
   191c4:	bfd5                	j	191b8 <__subtf3+0x154>
   191c6:	c7e1                	beqz	a5,1928e <__subtf3+0x22a>
   191c8:	08031163          	bnez	t1,1924a <__subtf3+0x1e6>
   191cc:	00a866b3          	or	a3,a6,a0
   191d0:	e285                	bnez	a3,191f0 <__subtf3+0x18c>
   191d2:	62e89d63          	bne	a7,a4,1980c <__subtf3+0x7a8>
   191d6:	00c5e7b3          	or	a5,a1,a2
   191da:	62078c63          	beqz	a5,19812 <__subtf3+0x7ae>
   191de:	0325d793          	srli	a5,a1,0x32
   191e2:	8b85                	andi	a5,a5,1
   191e4:	0017c793          	xori	a5,a5,1
   191e8:	0047979b          	slliw	a5,a5,0x4
   191ec:	84c6                	mv	s1,a7
   191ee:	a8f9                	j	192cc <__subtf3+0x268>
   191f0:	fff7c793          	not	a5,a5
   191f4:	2781                	sext.w	a5,a5
   191f6:	eb89                	bnez	a5,19208 <__subtf3+0x1a4>
   191f8:	962a                	add	a2,a2,a0
   191fa:	982e                	add	a6,a6,a1
   191fc:	00a63533          	sltu	a0,a2,a0
   19200:	00a805b3          	add	a1,a6,a0
   19204:	84c6                	mv	s1,a7
   19206:	bdd5                	j	190fa <__subtf3+0x96>
   19208:	fce887e3          	beq	a7,a4,191d6 <__subtf3+0x172>
   1920c:	07400713          	li	a4,116
   19210:	06f74a63          	blt	a4,a5,19284 <__subtf3+0x220>
   19214:	03f00713          	li	a4,63
   19218:	04f74263          	blt	a4,a5,1925c <__subtf3+0x1f8>
   1921c:	04000693          	li	a3,64
   19220:	9e9d                	subw	a3,a3,a5
   19222:	00d81733          	sll	a4,a6,a3
   19226:	00f55333          	srl	t1,a0,a5
   1922a:	00d516b3          	sll	a3,a0,a3
   1922e:	00676733          	or	a4,a4,t1
   19232:	00d036b3          	snez	a3,a3
   19236:	8f55                	or	a4,a4,a3
   19238:	00f857b3          	srl	a5,a6,a5
   1923c:	963a                	add	a2,a2,a4
   1923e:	97ae                	add	a5,a5,a1
   19240:	00e63733          	sltu	a4,a2,a4
   19244:	00e785b3          	add	a1,a5,a4
   19248:	bf75                	j	19204 <__subtf3+0x1a0>
   1924a:	f8e886e3          	beq	a7,a4,191d6 <__subtf3+0x172>
   1924e:	4705                	li	a4,1
   19250:	174e                	slli	a4,a4,0x33
   19252:	40f007bb          	negw	a5,a5
   19256:	00e86833          	or	a6,a6,a4
   1925a:	bf4d                	j	1920c <__subtf3+0x1a8>
   1925c:	fc07871b          	addiw	a4,a5,-64
   19260:	04000313          	li	t1,64
   19264:	00e85733          	srl	a4,a6,a4
   19268:	4681                	li	a3,0
   1926a:	00678763          	beq	a5,t1,19278 <__subtf3+0x214>
   1926e:	08000693          	li	a3,128
   19272:	9e9d                	subw	a3,a3,a5
   19274:	00d816b3          	sll	a3,a6,a3
   19278:	8ec9                	or	a3,a3,a0
   1927a:	00d036b3          	snez	a3,a3
   1927e:	8f55                	or	a4,a4,a3
   19280:	4781                	li	a5,0
   19282:	bf6d                	j	1923c <__subtf3+0x1d8>
   19284:	00a86733          	or	a4,a6,a0
   19288:	00e03733          	snez	a4,a4
   1928c:	bfd5                	j	19280 <__subtf3+0x21c>
   1928e:	00130493          	addi	s1,t1,1
   19292:	03149693          	slli	a3,s1,0x31
   19296:	92c9                	srli	a3,a3,0x32
   19298:	e2e1                	bnez	a3,19358 <__subtf3+0x2f4>
   1929a:	00a86733          	or	a4,a6,a0
   1929e:	06031e63          	bnez	t1,1931a <__subtf3+0x2b6>
   192a2:	42070a63          	beqz	a4,196d6 <__subtf3+0x672>
   192a6:	00c5e733          	or	a4,a1,a2
   192aa:	4e070563          	beqz	a4,19794 <__subtf3+0x730>
   192ae:	962a                	add	a2,a2,a0
   192b0:	982e                	add	a6,a6,a1
   192b2:	00a63533          	sltu	a0,a2,a0
   192b6:	00a805b3          	add	a1,a6,a0
   192ba:	00c59713          	slli	a4,a1,0xc
   192be:	40075c63          	bgez	a4,196d6 <__subtf3+0x672>
   192c2:	577d                	li	a4,-1
   192c4:	174e                	slli	a4,a4,0x33
   192c6:	177d                	addi	a4,a4,-1
   192c8:	8df9                	and	a1,a1,a4
   192ca:	4485                	li	s1,1
   192cc:	6721                	lui	a4,0x8
   192ce:	03d59513          	slli	a0,a1,0x3d
   192d2:	820d                	srli	a2,a2,0x3
   192d4:	177d                	addi	a4,a4,-1 # 7fff <exit-0x8121>
   192d6:	8d51                	or	a0,a0,a2
   192d8:	818d                	srli	a1,a1,0x3
   192da:	00e49963          	bne	s1,a4,192ec <__subtf3+0x288>
   192de:	8d4d                	or	a0,a0,a1
   192e0:	4581                	li	a1,0
   192e2:	c509                	beqz	a0,192ec <__subtf3+0x288>
   192e4:	4585                	li	a1,1
   192e6:	15be                	slli	a1,a1,0x2f
   192e8:	4501                	li	a0,0
   192ea:	4981                	li	s3,0
   192ec:	14c6                	slli	s1,s1,0x31
   192ee:	0019f993          	andi	s3,s3,1
   192f2:	90c5                	srli	s1,s1,0x31
   192f4:	09be                	slli	s3,s3,0xf
   192f6:	0099e9b3          	or	s3,s3,s1
   192fa:	05c2                	slli	a1,a1,0x10
   192fc:	19c2                	slli	s3,s3,0x30
   192fe:	81c1                	srli	a1,a1,0x10
   19300:	0135e5b3          	or	a1,a1,s3
   19304:	c399                	beqz	a5,1930a <__subtf3+0x2a6>
   19306:	0017a073          	csrs	fflags,a5
   1930a:	70a2                	ld	ra,40(sp)
   1930c:	7402                	ld	s0,32(sp)
   1930e:	64e2                	ld	s1,24(sp)
   19310:	6942                	ld	s2,16(sp)
   19312:	69a2                	ld	s3,8(sp)
   19314:	6a02                	ld	s4,0(sp)
   19316:	6145                	addi	sp,sp,48
   19318:	8082                	ret
   1931a:	cb01                	beqz	a4,1932a <__subtf3+0x2c6>
   1931c:	03285793          	srli	a5,a6,0x32
   19320:	8b85                	andi	a5,a5,1
   19322:	0017c793          	xori	a5,a5,1
   19326:	0047979b          	slliw	a5,a5,0x4
   1932a:	66a1                	lui	a3,0x8
   1932c:	16fd                	addi	a3,a3,-1 # 7fff <exit-0x8121>
   1932e:	00d89a63          	bne	a7,a3,19342 <__subtf3+0x2de>
   19332:	00c5e6b3          	or	a3,a1,a2
   19336:	c691                	beqz	a3,19342 <__subtf3+0x2de>
   19338:	00d59693          	slli	a3,a1,0xd
   1933c:	0006c363          	bltz	a3,19342 <__subtf3+0x2de>
   19340:	47c1                	li	a5,16
   19342:	cb01                	beqz	a4,19352 <__subtf3+0x2ee>
   19344:	8dd1                	or	a1,a1,a2
   19346:	50058663          	beqz	a1,19852 <__subtf3+0x7ee>
   1934a:	4585                	li	a1,1
   1934c:	4981                	li	s3,0
   1934e:	15ca                	slli	a1,a1,0x32
   19350:	4601                	li	a2,0
   19352:	64a1                	lui	s1,0x8
   19354:	14fd                	addi	s1,s1,-1 # 7fff <exit-0x8121>
   19356:	bf9d                	j	192cc <__subtf3+0x268>
   19358:	00e48f63          	beq	s1,a4,19376 <__subtf3+0x312>
   1935c:	962a                	add	a2,a2,a0
   1935e:	982e                	add	a6,a6,a1
   19360:	00a63533          	sltu	a0,a2,a0
   19364:	982a                	add	a6,a6,a0
   19366:	03f81713          	slli	a4,a6,0x3f
   1936a:	8205                	srli	a2,a2,0x1
   1936c:	8e59                	or	a2,a2,a4
   1936e:	00185593          	srli	a1,a6,0x1
   19372:	4701                	li	a4,0
   19374:	a66d                	j	1971e <__subtf3+0x6ba>
   19376:	06090563          	beqz	s2,193e0 <__subtf3+0x37c>
   1937a:	470d                	li	a4,3
   1937c:	02e91a63          	bne	s2,a4,193b0 <__subtf3+0x34c>
   19380:	06098063          	beqz	s3,193e0 <__subtf3+0x37c>
   19384:	64a1                	lui	s1,0x8
   19386:	567d                	li	a2,-1
   19388:	14f9                	addi	s1,s1,-2 # 7ffe <exit-0x8122>
   1938a:	85b2                	mv	a1,a2
   1938c:	4715                	li	a4,5
   1938e:	468d                	li	a3,3
   19390:	42d90563          	beq	s2,a3,197ba <__subtf3+0x756>
   19394:	42091b63          	bnez	s2,197ca <__subtf3+0x766>
   19398:	00f67693          	andi	a3,a2,15
   1939c:	4511                	li	a0,4
   1939e:	42a68663          	beq	a3,a0,197ca <__subtf3+0x766>
   193a2:	00a606b3          	add	a3,a2,a0
   193a6:	00c6b533          	sltu	a0,a3,a2
   193aa:	95aa                	add	a1,a1,a0
   193ac:	8636                	mv	a2,a3
   193ae:	a931                	j	197ca <__subtf3+0x766>
   193b0:	4789                	li	a5,2
   193b2:	04f90663          	beq	s2,a5,193fe <__subtf3+0x39a>
   193b6:	64a1                	lui	s1,0x8
   193b8:	55fd                	li	a1,-1
   193ba:	14f9                	addi	s1,s1,-2 # 7ffe <exit-0x8122>
   193bc:	862e                	mv	a2,a1
   193be:	4795                	li	a5,5
   193c0:	00c59713          	slli	a4,a1,0xc
   193c4:	f00754e3          	bgez	a4,192cc <__subtf3+0x268>
   193c8:	6721                	lui	a4,0x8
   193ca:	0485                	addi	s1,s1,1
   193cc:	177d                	addi	a4,a4,-1 # 7fff <exit-0x8121>
   193ce:	40e48663          	beq	s1,a4,197da <__subtf3+0x776>
   193d2:	577d                	li	a4,-1
   193d4:	174e                	slli	a4,a4,0x33
   193d6:	177d                	addi	a4,a4,-1
   193d8:	8df9                	and	a1,a1,a4
   193da:	bdcd                	j	192cc <__subtf3+0x268>
   193dc:	00091663          	bnez	s2,193e8 <__subtf3+0x384>
   193e0:	4581                	li	a1,0
   193e2:	4601                	li	a2,0
   193e4:	4795                	li	a5,5
   193e6:	b5dd                	j	192cc <__subtf3+0x268>
   193e8:	478d                	li	a5,3
   193ea:	fcf913e3          	bne	s2,a5,193b0 <__subtf3+0x34c>
   193ee:	fe0989e3          	beqz	s3,193e0 <__subtf3+0x37c>
   193f2:	64a1                	lui	s1,0x8
   193f4:	567d                	li	a2,-1
   193f6:	14f9                	addi	s1,s1,-2 # 7ffe <exit-0x8122>
   193f8:	85b2                	mv	a1,a2
   193fa:	4781                	li	a5,0
   193fc:	bf41                	j	1938c <__subtf3+0x328>
   193fe:	fe0991e3          	bnez	s3,193e0 <__subtf3+0x37c>
   19402:	64a1                	lui	s1,0x8
   19404:	567d                	li	a2,-1
   19406:	14f9                	addi	s1,s1,-2 # 7ffe <exit-0x8122>
   19408:	85b2                	mv	a1,a2
   1940a:	4715                	li	a4,5
   1940c:	87ba                	mv	a5,a4
   1940e:	bf4d                	j	193c0 <__subtf3+0x35c>
   19410:	0af05d63          	blez	a5,194ca <__subtf3+0x466>
   19414:	06089c63          	bnez	a7,1948c <__subtf3+0x428>
   19418:	00c5e6b3          	or	a3,a1,a2
   1941c:	cc0681e3          	beqz	a3,190de <__subtf3+0x7a>
   19420:	37fd                	addiw	a5,a5,-1
   19422:	e395                	bnez	a5,19446 <__subtf3+0x3e2>
   19424:	40c50633          	sub	a2,a0,a2
   19428:	40b80833          	sub	a6,a6,a1
   1942c:	00c53533          	sltu	a0,a0,a2
   19430:	40a805b3          	sub	a1,a6,a0
   19434:	00c59793          	slli	a5,a1,0xc
   19438:	ce07d7e3          	bgez	a5,19126 <__subtf3+0xc2>
   1943c:	00d59413          	slli	s0,a1,0xd
   19440:	8035                	srli	s0,s0,0xd
   19442:	8a32                	mv	s4,a2
   19444:	a489                	j	19686 <__subtf3+0x622>
   19446:	cee304e3          	beq	t1,a4,1912e <__subtf3+0xca>
   1944a:	07400713          	li	a4,116
   1944e:	06f74963          	blt	a4,a5,194c0 <__subtf3+0x45c>
   19452:	03f00713          	li	a4,63
   19456:	04f74163          	blt	a4,a5,19498 <__subtf3+0x434>
   1945a:	04000693          	li	a3,64
   1945e:	9e9d                	subw	a3,a3,a5
   19460:	00d59733          	sll	a4,a1,a3
   19464:	00f658b3          	srl	a7,a2,a5
   19468:	00d616b3          	sll	a3,a2,a3
   1946c:	01176733          	or	a4,a4,a7
   19470:	00d036b3          	snez	a3,a3
   19474:	8f55                	or	a4,a4,a3
   19476:	00f5d7b3          	srl	a5,a1,a5
   1947a:	40e50633          	sub	a2,a0,a4
   1947e:	40f807b3          	sub	a5,a6,a5
   19482:	00c53533          	sltu	a0,a0,a2
   19486:	40a785b3          	sub	a1,a5,a0
   1948a:	b76d                	j	19434 <__subtf3+0x3d0>
   1948c:	cae301e3          	beq	t1,a4,1912e <__subtf3+0xca>
   19490:	4705                	li	a4,1
   19492:	174e                	slli	a4,a4,0x33
   19494:	8dd9                	or	a1,a1,a4
   19496:	bf55                	j	1944a <__subtf3+0x3e6>
   19498:	fc07871b          	addiw	a4,a5,-64
   1949c:	04000893          	li	a7,64
   194a0:	00e5d733          	srl	a4,a1,a4
   194a4:	4681                	li	a3,0
   194a6:	01178763          	beq	a5,a7,194b4 <__subtf3+0x450>
   194aa:	08000693          	li	a3,128
   194ae:	9e9d                	subw	a3,a3,a5
   194b0:	00d596b3          	sll	a3,a1,a3
   194b4:	8ed1                	or	a3,a3,a2
   194b6:	00d036b3          	snez	a3,a3
   194ba:	8f55                	or	a4,a4,a3
   194bc:	4781                	li	a5,0
   194be:	bf75                	j	1947a <__subtf3+0x416>
   194c0:	00c5e733          	or	a4,a1,a2
   194c4:	00e03733          	snez	a4,a4
   194c8:	bfd5                	j	194bc <__subtf3+0x458>
   194ca:	c3f5                	beqz	a5,195ae <__subtf3+0x54a>
   194cc:	08031c63          	bnez	t1,19564 <__subtf3+0x500>
   194d0:	00a86333          	or	t1,a6,a0
   194d4:	02031263          	bnez	t1,194f8 <__subtf3+0x494>
   194d8:	89b6                	mv	s3,a3
   194da:	32e89963          	bne	a7,a4,1980c <__subtf3+0x7a8>
   194de:	00c5e7b3          	or	a5,a1,a2
   194e2:	32078763          	beqz	a5,19810 <__subtf3+0x7ac>
   194e6:	0325d793          	srli	a5,a1,0x32
   194ea:	8b85                	andi	a5,a5,1
   194ec:	0017c793          	xori	a5,a5,1
   194f0:	0047979b          	slliw	a5,a5,0x4
   194f4:	89b6                	mv	s3,a3
   194f6:	b9dd                	j	191ec <__subtf3+0x188>
   194f8:	fff7c793          	not	a5,a5
   194fc:	2781                	sext.w	a5,a5
   194fe:	ef89                	bnez	a5,19518 <__subtf3+0x4b4>
   19500:	40a60533          	sub	a0,a2,a0
   19504:	00a637b3          	sltu	a5,a2,a0
   19508:	41058833          	sub	a6,a1,a6
   1950c:	862a                	mv	a2,a0
   1950e:	40f805b3          	sub	a1,a6,a5
   19512:	84c6                	mv	s1,a7
   19514:	89b6                	mv	s3,a3
   19516:	bf39                	j	19434 <__subtf3+0x3d0>
   19518:	fce883e3          	beq	a7,a4,194de <__subtf3+0x47a>
   1951c:	07400713          	li	a4,116
   19520:	08f74263          	blt	a4,a5,195a4 <__subtf3+0x540>
   19524:	03f00713          	li	a4,63
   19528:	04f74763          	blt	a4,a5,19576 <__subtf3+0x512>
   1952c:	04000313          	li	t1,64
   19530:	40f3033b          	subw	t1,t1,a5
   19534:	00681733          	sll	a4,a6,t1
   19538:	00f55e33          	srl	t3,a0,a5
   1953c:	00651333          	sll	t1,a0,t1
   19540:	01c76733          	or	a4,a4,t3
   19544:	00603333          	snez	t1,t1
   19548:	00676733          	or	a4,a4,t1
   1954c:	00f857b3          	srl	a5,a6,a5
   19550:	40e60733          	sub	a4,a2,a4
   19554:	00e63533          	sltu	a0,a2,a4
   19558:	40f587b3          	sub	a5,a1,a5
   1955c:	863a                	mv	a2,a4
   1955e:	40a785b3          	sub	a1,a5,a0
   19562:	bf45                	j	19512 <__subtf3+0x4ae>
   19564:	f6e88de3          	beq	a7,a4,194de <__subtf3+0x47a>
   19568:	4705                	li	a4,1
   1956a:	174e                	slli	a4,a4,0x33
   1956c:	40f007bb          	negw	a5,a5
   19570:	00e86833          	or	a6,a6,a4
   19574:	b765                	j	1951c <__subtf3+0x4b8>
   19576:	fc07871b          	addiw	a4,a5,-64
   1957a:	04000e13          	li	t3,64
   1957e:	00e85733          	srl	a4,a6,a4
   19582:	4301                	li	t1,0
   19584:	01c78863          	beq	a5,t3,19594 <__subtf3+0x530>
   19588:	08000313          	li	t1,128
   1958c:	40f3033b          	subw	t1,t1,a5
   19590:	00681333          	sll	t1,a6,t1
   19594:	00a36333          	or	t1,t1,a0
   19598:	00603333          	snez	t1,t1
   1959c:	00676733          	or	a4,a4,t1
   195a0:	4781                	li	a5,0
   195a2:	b77d                	j	19550 <__subtf3+0x4ec>
   195a4:	00a86733          	or	a4,a6,a0
   195a8:	00e03733          	snez	a4,a4
   195ac:	bfd5                	j	195a0 <__subtf3+0x53c>
   195ae:	00130e13          	addi	t3,t1,1
   195b2:	031e1e93          	slli	t4,t3,0x31
   195b6:	032ede93          	srli	t4,t4,0x32
   195ba:	0a0e9163          	bnez	t4,1965c <__subtf3+0x5f8>
   195be:	00c5ee33          	or	t3,a1,a2
   195c2:	00a86eb3          	or	t4,a6,a0
   195c6:	06031063          	bnez	t1,19626 <__subtf3+0x5c2>
   195ca:	000e9b63          	bnez	t4,195e0 <__subtf3+0x57c>
   195ce:	040e1063          	bnez	t3,1960e <__subtf3+0x5aa>
   195d2:	ffe90993          	addi	s3,s2,-2
   195d6:	0019b993          	seqz	s3,s3
   195da:	4581                	li	a1,0
   195dc:	4601                	li	a2,0
   195de:	b1fd                	j	192cc <__subtf3+0x268>
   195e0:	1a0e0a63          	beqz	t3,19794 <__subtf3+0x730>
   195e4:	40c508b3          	sub	a7,a0,a2
   195e8:	01153333          	sltu	t1,a0,a7
   195ec:	40b80733          	sub	a4,a6,a1
   195f0:	40670733          	sub	a4,a4,t1
   195f4:	00c71313          	slli	t1,a4,0xc
   195f8:	00035d63          	bgez	t1,19612 <__subtf3+0x5ae>
   195fc:	40a60533          	sub	a0,a2,a0
   19600:	00a637b3          	sltu	a5,a2,a0
   19604:	41058833          	sub	a6,a1,a6
   19608:	862a                	mv	a2,a0
   1960a:	40f805b3          	sub	a1,a6,a5
   1960e:	89b6                	mv	s3,a3
   19610:	a0d9                	j	196d6 <__subtf3+0x672>
   19612:	00e8e633          	or	a2,a7,a4
   19616:	18061263          	bnez	a2,1979a <__subtf3+0x736>
   1961a:	ffe90993          	addi	s3,s2,-2
   1961e:	0019b993          	seqz	s3,s3
   19622:	4581                	li	a1,0
   19624:	b165                	j	192cc <__subtf3+0x268>
   19626:	200e8863          	beqz	t4,19836 <__subtf3+0x7d2>
   1962a:	03285793          	srli	a5,a6,0x32
   1962e:	8b85                	andi	a5,a5,1
   19630:	0017c793          	xori	a5,a5,1
   19634:	0047979b          	slliw	a5,a5,0x4
   19638:	00e89c63          	bne	a7,a4,19650 <__subtf3+0x5ec>
   1963c:	200e0963          	beqz	t3,1984e <__subtf3+0x7ea>
   19640:	00d59713          	slli	a4,a1,0xd
   19644:	20075a63          	bgez	a4,19858 <__subtf3+0x7f4>
   19648:	89b6                	mv	s3,a3
   1964a:	d00e84e3          	beqz	t4,19352 <__subtf3+0x2ee>
   1964e:	b9f5                	j	1934a <__subtf3+0x2e6>
   19650:	1c0e1463          	bnez	t3,19818 <__subtf3+0x7b4>
   19654:	85c2                	mv	a1,a6
   19656:	862a                	mv	a2,a0
   19658:	84ba                	mv	s1,a4
   1965a:	b98d                	j	192cc <__subtf3+0x268>
   1965c:	40c50733          	sub	a4,a0,a2
   19660:	00e538b3          	sltu	a7,a0,a4
   19664:	40b80433          	sub	s0,a6,a1
   19668:	41140433          	sub	s0,s0,a7
   1966c:	00c41893          	slli	a7,s0,0xc
   19670:	8a3a                	mv	s4,a4
   19672:	0a08de63          	bgez	a7,1972e <__subtf3+0x6ca>
   19676:	40a60a33          	sub	s4,a2,a0
   1967a:	41058433          	sub	s0,a1,a6
   1967e:	01463633          	sltu	a2,a2,s4
   19682:	8c11                	sub	s0,s0,a2
   19684:	89b6                	mv	s3,a3
   19686:	cc55                	beqz	s0,19742 <__subtf3+0x6de>
   19688:	8522                	mv	a0,s0
   1968a:	3dc000ef          	jal	19a66 <__clzdi2>
   1968e:	ff45061b          	addiw	a2,a0,-12
   19692:	04000593          	li	a1,64
   19696:	9d91                	subw	a1,a1,a2
   19698:	00c41433          	sll	s0,s0,a2
   1969c:	00ba55b3          	srl	a1,s4,a1
   196a0:	8dc1                	or	a1,a1,s0
   196a2:	00ca1433          	sll	s0,s4,a2
   196a6:	0e964063          	blt	a2,s1,19786 <__subtf3+0x722>
   196aa:	9e05                	subw	a2,a2,s1
   196ac:	0016071b          	addiw	a4,a2,1
   196b0:	03f00793          	li	a5,63
   196b4:	0ae7c563          	blt	a5,a4,1975e <__subtf3+0x6fa>
   196b8:	04000793          	li	a5,64
   196bc:	9f99                	subw	a5,a5,a4
   196be:	00f59633          	sll	a2,a1,a5
   196c2:	00e456b3          	srl	a3,s0,a4
   196c6:	00f417b3          	sll	a5,s0,a5
   196ca:	8e55                	or	a2,a2,a3
   196cc:	00f037b3          	snez	a5,a5
   196d0:	8e5d                	or	a2,a2,a5
   196d2:	00e5d5b3          	srl	a1,a1,a4
   196d6:	00c5e7b3          	or	a5,a1,a2
   196da:	14078463          	beqz	a5,19822 <__subtf3+0x7be>
   196de:	00161693          	slli	a3,a2,0x1
   196e2:	03f65713          	srli	a4,a2,0x3f
   196e6:	00159793          	slli	a5,a1,0x1
   196ea:	0076f513          	andi	a0,a3,7
   196ee:	97ba                	add	a5,a5,a4
   196f0:	4701                	li	a4,0
   196f2:	c10d                	beqz	a0,19714 <__subtf3+0x6b0>
   196f4:	4709                	li	a4,2
   196f6:	0ae90e63          	beq	s2,a4,197b2 <__subtf3+0x74e>
   196fa:	470d                	li	a4,3
   196fc:	0ae90263          	beq	s2,a4,197a0 <__subtf3+0x73c>
   19700:	4705                	li	a4,1
   19702:	00091963          	bnez	s2,19714 <__subtf3+0x6b0>
   19706:	00f6f513          	andi	a0,a3,15
   1970a:	4811                	li	a6,4
   1970c:	ffc6b693          	sltiu	a3,a3,-4
   19710:	09051d63          	bne	a0,a6,197aa <__subtf3+0x746>
   19714:	93d1                	srli	a5,a5,0x34
   19716:	8b85                	andi	a5,a5,1
   19718:	0017c793          	xori	a5,a5,1
   1971c:	4481                	li	s1,0
   1971e:	00767693          	andi	a3,a2,7
   19722:	c6c5                	beqz	a3,197ca <__subtf3+0x766>
   19724:	4709                	li	a4,2
   19726:	08e90f63          	beq	s2,a4,197c4 <__subtf3+0x760>
   1972a:	4705                	li	a4,1
   1972c:	b18d                	j	1938e <__subtf3+0x32a>
   1972e:	00876633          	or	a2,a4,s0
   19732:	fa31                	bnez	a2,19686 <__subtf3+0x622>
   19734:	ffe90993          	addi	s3,s2,-2
   19738:	0019b993          	seqz	s3,s3
   1973c:	4581                	li	a1,0
   1973e:	4481                	li	s1,0
   19740:	b671                	j	192cc <__subtf3+0x268>
   19742:	8552                	mv	a0,s4
   19744:	322000ef          	jal	19a66 <__clzdi2>
   19748:	0345061b          	addiw	a2,a0,52
   1974c:	03f00793          	li	a5,63
   19750:	f4c7d1e3          	bge	a5,a2,19692 <__subtf3+0x62e>
   19754:	ff45059b          	addiw	a1,a0,-12
   19758:	00ba15b3          	sll	a1,s4,a1
   1975c:	b7a9                	j	196a6 <__subtf3+0x642>
   1975e:	fc16061b          	addiw	a2,a2,-63
   19762:	04000693          	li	a3,64
   19766:	00c5d633          	srl	a2,a1,a2
   1976a:	4781                	li	a5,0
   1976c:	00d70763          	beq	a4,a3,1977a <__subtf3+0x716>
   19770:	08000793          	li	a5,128
   19774:	9f99                	subw	a5,a5,a4
   19776:	00f597b3          	sll	a5,a1,a5
   1977a:	8fc1                	or	a5,a5,s0
   1977c:	00f037b3          	snez	a5,a5
   19780:	8e5d                	or	a2,a2,a5
   19782:	4581                	li	a1,0
   19784:	bf89                	j	196d6 <__subtf3+0x672>
   19786:	57fd                	li	a5,-1
   19788:	17ce                	slli	a5,a5,0x33
   1978a:	17fd                	addi	a5,a5,-1
   1978c:	8c91                	sub	s1,s1,a2
   1978e:	8dfd                	and	a1,a1,a5
   19790:	8622                	mv	a2,s0
   19792:	ba51                	j	19126 <__subtf3+0xc2>
   19794:	85c2                	mv	a1,a6
   19796:	862a                	mv	a2,a0
   19798:	bf3d                	j	196d6 <__subtf3+0x672>
   1979a:	85ba                	mv	a1,a4
   1979c:	8646                	mv	a2,a7
   1979e:	bf25                	j	196d6 <__subtf3+0x672>
   197a0:	4705                	li	a4,1
   197a2:	f60999e3          	bnez	s3,19714 <__subtf3+0x6b0>
   197a6:	ff86b693          	sltiu	a3,a3,-8
   197aa:	0016b693          	seqz	a3,a3
   197ae:	97b6                	add	a5,a5,a3
   197b0:	b795                	j	19714 <__subtf3+0x6b0>
   197b2:	4705                	li	a4,1
   197b4:	f60980e3          	beqz	s3,19714 <__subtf3+0x6b0>
   197b8:	b7fd                	j	197a6 <__subtf3+0x742>
   197ba:	00099863          	bnez	s3,197ca <__subtf3+0x766>
   197be:	00860693          	addi	a3,a2,8
   197c2:	b6d5                	j	193a6 <__subtf3+0x342>
   197c4:	4705                	li	a4,1
   197c6:	fe099ce3          	bnez	s3,197be <__subtf3+0x75a>
   197ca:	c40781e3          	beqz	a5,1940c <__subtf3+0x3a8>
   197ce:	00177793          	andi	a5,a4,1
   197d2:	0017979b          	slliw	a5,a5,0x1
   197d6:	8fd9                	or	a5,a5,a4
   197d8:	b6e5                	j	193c0 <__subtf3+0x35c>
   197da:	4601                	li	a2,0
   197dc:	02090163          	beqz	s2,197fe <__subtf3+0x79a>
   197e0:	470d                	li	a4,3
   197e2:	00e91863          	bne	s2,a4,197f2 <__subtf3+0x78e>
   197e6:	00098c63          	beqz	s3,197fe <__subtf3+0x79a>
   197ea:	64a1                	lui	s1,0x8
   197ec:	567d                	li	a2,-1
   197ee:	14f9                	addi	s1,s1,-2 # 7ffe <exit-0x8122>
   197f0:	a039                	j	197fe <__subtf3+0x79a>
   197f2:	ffe90713          	addi	a4,s2,-2
   197f6:	fb75                	bnez	a4,197ea <__subtf3+0x786>
   197f8:	0019f713          	andi	a4,s3,1
   197fc:	d77d                	beqz	a4,197ea <__subtf3+0x786>
   197fe:	0057e793          	ori	a5,a5,5
   19802:	2781                	sext.w	a5,a5
   19804:	85b2                	mv	a1,a2
   19806:	b4d9                	j	192cc <__subtf3+0x268>
   19808:	4581                	li	a1,0
   1980a:	b8f1                	j	190e6 <__subtf3+0x82>
   1980c:	84c6                	mv	s1,a7
   1980e:	b8e1                	j	190e6 <__subtf3+0x82>
   19810:	89b6                	mv	s3,a3
   19812:	4581                	li	a1,0
   19814:	4601                	li	a2,0
   19816:	bad9                	j	191ec <__subtf3+0x188>
   19818:	4585                	li	a1,1
   1981a:	4981                	li	s3,0
   1981c:	15ca                	slli	a1,a1,0x32
   1981e:	4601                	li	a2,0
   19820:	bd25                	j	19658 <__subtf3+0x5f4>
   19822:	4581                	li	a1,0
   19824:	4601                	li	a2,0
   19826:	bf21                	j	1973e <__subtf3+0x6da>
   19828:	4585                	li	a1,1
   1982a:	64a1                	lui	s1,0x8
   1982c:	4981                	li	s3,0
   1982e:	15ca                	slli	a1,a1,0x32
   19830:	4601                	li	a2,0
   19832:	14fd                	addi	s1,s1,-1 # 7fff <exit-0x8121>
   19834:	a819                	j	1984a <__subtf3+0x7e6>
   19836:	e0e883e3          	beq	a7,a4,1963c <__subtf3+0x5d8>
   1983a:	89b6                	mv	s3,a3
   1983c:	e00e1ee3          	bnez	t3,19658 <__subtf3+0x5f4>
   19840:	4585                	li	a1,1
   19842:	4981                	li	s3,0
   19844:	15ca                	slli	a1,a1,0x32
   19846:	4601                	li	a2,0
   19848:	84ba                	mv	s1,a4
   1984a:	47c1                	li	a5,16
   1984c:	b441                	j	192cc <__subtf3+0x268>
   1984e:	fc0e8de3          	beqz	t4,19828 <__subtf3+0x7c4>
   19852:	85c2                	mv	a1,a6
   19854:	862a                	mv	a2,a0
   19856:	bcf5                	j	19352 <__subtf3+0x2ee>
   19858:	47c1                	li	a5,16
   1985a:	b3fd                	j	19648 <__subtf3+0x5e4>

000000000001985c <__unordtf2>:
   1985c:	002027f3          	frrm	a5
   19860:	00159793          	slli	a5,a1,0x1
   19864:	00169813          	slli	a6,a3,0x1
   19868:	01059713          	slli	a4,a1,0x10
   1986c:	0317d593          	srli	a1,a5,0x31
   19870:	01069793          	slli	a5,a3,0x10
   19874:	03185693          	srli	a3,a6,0x31
   19878:	6821                	lui	a6,0x8
   1987a:	187d                	addi	a6,a6,-1 # 7fff <exit-0x8121>
   1987c:	8341                	srli	a4,a4,0x10
   1987e:	83c1                	srli	a5,a5,0x10
   19880:	01059663          	bne	a1,a6,1988c <__unordtf2+0x30>
   19884:	00a768b3          	or	a7,a4,a0
   19888:	00089c63          	bnez	a7,198a0 <__unordtf2+0x44>
   1988c:	01068463          	beq	a3,a6,19894 <__unordtf2+0x38>
   19890:	4501                	li	a0,0
   19892:	8082                	ret
   19894:	00c7e833          	or	a6,a5,a2
   19898:	fe080ce3          	beqz	a6,19890 <__unordtf2+0x34>
   1989c:	00d59a63          	bne	a1,a3,198b0 <__unordtf2+0x54>
   198a0:	8d59                	or	a0,a0,a4
   198a2:	c119                	beqz	a0,198a8 <__unordtf2+0x4c>
   198a4:	933d                	srli	a4,a4,0x2f
   198a6:	cb09                	beqz	a4,198b8 <__unordtf2+0x5c>
   198a8:	6721                	lui	a4,0x8
   198aa:	177d                	addi	a4,a4,-1 # 7fff <exit-0x8121>
   198ac:	00e69863          	bne	a3,a4,198bc <__unordtf2+0x60>
   198b0:	8e5d                	or	a2,a2,a5
   198b2:	c609                	beqz	a2,198bc <__unordtf2+0x60>
   198b4:	93bd                	srli	a5,a5,0x2f
   198b6:	e399                	bnez	a5,198bc <__unordtf2+0x60>
   198b8:	00186073          	csrsi	fflags,16
   198bc:	4505                	li	a0,1
   198be:	8082                	ret

00000000000198c0 <__fixtfsi>:
   198c0:	862a                	mv	a2,a0
   198c2:	002027f3          	frrm	a5
   198c6:	00159513          	slli	a0,a1,0x1
   198ca:	03155693          	srli	a3,a0,0x31
   198ce:	6511                	lui	a0,0x4
   198d0:	01059713          	slli	a4,a1,0x10
   198d4:	1579                	addi	a0,a0,-2 # 3ffe <exit-0xc122>
   198d6:	01075793          	srli	a5,a4,0x10
   198da:	91fd                	srli	a1,a1,0x3f
   198dc:	00d54763          	blt	a0,a3,198ea <__fixtfsi+0x2a>
   198e0:	e6a5                	bnez	a3,19948 <__fixtfsi+0x88>
   198e2:	8e5d                	or	a2,a2,a5
   198e4:	4501                	li	a0,0
   198e6:	ee39                	bnez	a2,19944 <__fixtfsi+0x84>
   198e8:	8082                	ret
   198ea:	6511                	lui	a0,0x4
   198ec:	0575                	addi	a0,a0,29 # 401d <exit-0xc103>
   198ee:	02d55563          	bge	a0,a3,19918 <__fixtfsi+0x58>
   198f2:	80000537          	lui	a0,0x80000
   198f6:	c9b9                	beqz	a1,1994c <__fixtfsi+0x8c>
   198f8:	6591                	lui	a1,0x4
   198fa:	05f9                	addi	a1,a1,30 # 401e <exit-0xc102>
   198fc:	00b68863          	beq	a3,a1,1990c <__fixtfsi+0x4c>
   19900:	80000537          	lui	a0,0x80000
   19904:	47c1                	li	a5,16
   19906:	0017a073          	csrs	fflags,a5
   1990a:	8082                	ret
   1990c:	9305                	srli	a4,a4,0x21
   1990e:	fb6d                	bnez	a4,19900 <__fixtfsi+0x40>
   19910:	17be                	slli	a5,a5,0x2f
   19912:	8fd1                	or	a5,a5,a2
   19914:	eb85                	bnez	a5,19944 <__fixtfsi+0x84>
   19916:	8082                	ret
   19918:	4705                	li	a4,1
   1991a:	1742                	slli	a4,a4,0x30
   1991c:	8fd9                	or	a5,a5,a4
   1991e:	7771                	lui	a4,0xffffc
   19920:	2745                	addiw	a4,a4,17 # ffffffffffffc011 <__BSS_END__+0xfffffffffffdfae9>
   19922:	9f35                	addw	a4,a4,a3
   19924:	00e79733          	sll	a4,a5,a4
   19928:	8f51                	or	a4,a4,a2
   1992a:	6611                	lui	a2,0x4
   1992c:	02f6061b          	addiw	a2,a2,47 # 402f <exit-0xc0f1>
   19930:	40d606bb          	subw	a3,a2,a3
   19934:	00d7d7b3          	srl	a5,a5,a3
   19938:	0007851b          	sext.w	a0,a5
   1993c:	c199                	beqz	a1,19942 <__fixtfsi+0x82>
   1993e:	40a0053b          	negw	a0,a0
   19942:	d761                	beqz	a4,1990a <__fixtfsi+0x4a>
   19944:	4785                	li	a5,1
   19946:	b7c1                	j	19906 <__fixtfsi+0x46>
   19948:	4501                	li	a0,0
   1994a:	bfed                	j	19944 <__fixtfsi+0x84>
   1994c:	fff54513          	not	a0,a0
   19950:	bf55                	j	19904 <__fixtfsi+0x44>

0000000000019952 <__floatsitf>:
   19952:	1101                	addi	sp,sp,-32
   19954:	ec06                	sd	ra,24(sp)
   19956:	e822                	sd	s0,16(sp)
   19958:	e426                	sd	s1,8(sp)
   1995a:	c129                	beqz	a0,1999c <__floatsitf+0x4a>
   1995c:	41f5579b          	sraiw	a5,a0,0x1f
   19960:	00f54433          	xor	s0,a0,a5
   19964:	9c1d                	subw	s0,s0,a5
   19966:	1402                	slli	s0,s0,0x20
   19968:	9001                	srli	s0,s0,0x20
   1996a:	01f5549b          	srliw	s1,a0,0x1f
   1996e:	8522                	mv	a0,s0
   19970:	0f6000ef          	jal	19a66 <__clzdi2>
   19974:	6791                	lui	a5,0x4
   19976:	03e7879b          	addiw	a5,a5,62 # 403e <exit-0xc0e2>
   1997a:	9f89                	subw	a5,a5,a0
   1997c:	3545                	addiw	a0,a0,-15 # 7ffffff1 <__BSS_END__+0x7ffe3ac9>
   1997e:	00a41433          	sll	s0,s0,a0
   19982:	00f4959b          	slliw	a1,s1,0xf
   19986:	8ddd                	or	a1,a1,a5
   19988:	0442                	slli	s0,s0,0x10
   1998a:	8041                	srli	s0,s0,0x10
   1998c:	15c2                	slli	a1,a1,0x30
   1998e:	60e2                	ld	ra,24(sp)
   19990:	8dc1                	or	a1,a1,s0
   19992:	6442                	ld	s0,16(sp)
   19994:	64a2                	ld	s1,8(sp)
   19996:	4501                	li	a0,0
   19998:	6105                	addi	sp,sp,32
   1999a:	8082                	ret
   1999c:	4481                	li	s1,0
   1999e:	4401                	li	s0,0
   199a0:	4781                	li	a5,0
   199a2:	b7c5                	j	19982 <__floatsitf+0x30>

00000000000199a4 <__extenddftf2>:
   199a4:	1101                	addi	sp,sp,-32
   199a6:	e20506d3          	fmv.x.d	a3,fa0
   199aa:	ec06                	sd	ra,24(sp)
   199ac:	e822                	sd	s0,16(sp)
   199ae:	e426                	sd	s1,8(sp)
   199b0:	002027f3          	frrm	a5
   199b4:	0346d513          	srli	a0,a3,0x34
   199b8:	7ff57513          	andi	a0,a0,2047
   199bc:	00150713          	addi	a4,a0,1
   199c0:	00c69793          	slli	a5,a3,0xc
   199c4:	7fe77713          	andi	a4,a4,2046
   199c8:	00c7d413          	srli	s0,a5,0xc
   199cc:	03f6d493          	srli	s1,a3,0x3f
   199d0:	cb09                	beqz	a4,199e2 <__extenddftf2+0x3e>
   199d2:	6711                	lui	a4,0x4
   199d4:	c0070713          	addi	a4,a4,-1024 # 3c00 <exit-0xc520>
   199d8:	953a                	add	a0,a0,a4
   199da:	83c1                	srli	a5,a5,0x10
   199dc:	1472                	slli	s0,s0,0x3c
   199de:	4701                	li	a4,0
   199e0:	a8b1                	j	19a3c <__extenddftf2+0x98>
   199e2:	ed1d                	bnez	a0,19a20 <__extenddftf2+0x7c>
   199e4:	4781                	li	a5,0
   199e6:	dc65                	beqz	s0,199de <__extenddftf2+0x3a>
   199e8:	8522                	mv	a0,s0
   199ea:	07c000ef          	jal	19a66 <__clzdi2>
   199ee:	0005071b          	sext.w	a4,a0
   199f2:	47b9                	li	a5,14
   199f4:	02e7c063          	blt	a5,a4,19a14 <__extenddftf2+0x70>
   199f8:	47bd                	li	a5,15
   199fa:	9f89                	subw	a5,a5,a0
   199fc:	0315071b          	addiw	a4,a0,49
   19a00:	00f457b3          	srl	a5,s0,a5
   19a04:	00e41433          	sll	s0,s0,a4
   19a08:	6711                	lui	a4,0x4
   19a0a:	c0c7071b          	addiw	a4,a4,-1012 # 3c0c <exit-0xc514>
   19a0e:	40a7053b          	subw	a0,a4,a0
   19a12:	b7f1                	j	199de <__extenddftf2+0x3a>
   19a14:	ff15079b          	addiw	a5,a0,-15
   19a18:	00f417b3          	sll	a5,s0,a5
   19a1c:	4401                	li	s0,0
   19a1e:	b7ed                	j	19a08 <__extenddftf2+0x64>
   19a20:	cc1d                	beqz	s0,19a5e <__extenddftf2+0xba>
   19a22:	4605                	li	a2,1
   19a24:	03361713          	slli	a4,a2,0x33
   19a28:	00e43733          	sltu	a4,s0,a4
   19a2c:	83c1                	srli	a5,a5,0x10
   19a2e:	163e                	slli	a2,a2,0x2f
   19a30:	6521                	lui	a0,0x8
   19a32:	0047171b          	slliw	a4,a4,0x4
   19a36:	1472                	slli	s0,s0,0x3c
   19a38:	8fd1                	or	a5,a5,a2
   19a3a:	157d                	addi	a0,a0,-1 # 7fff <exit-0x8121>
   19a3c:	00f4969b          	slliw	a3,s1,0xf
   19a40:	8ec9                	or	a3,a3,a0
   19a42:	01079593          	slli	a1,a5,0x10
   19a46:	16c2                	slli	a3,a3,0x30
   19a48:	81c1                	srli	a1,a1,0x10
   19a4a:	8dd5                	or	a1,a1,a3
   19a4c:	c319                	beqz	a4,19a52 <__extenddftf2+0xae>
   19a4e:	00186073          	csrsi	fflags,16
   19a52:	60e2                	ld	ra,24(sp)
   19a54:	8522                	mv	a0,s0
   19a56:	6442                	ld	s0,16(sp)
   19a58:	64a2                	ld	s1,8(sp)
   19a5a:	6105                	addi	sp,sp,32
   19a5c:	8082                	ret
   19a5e:	6521                	lui	a0,0x8
   19a60:	4781                	li	a5,0
   19a62:	157d                	addi	a0,a0,-1 # 7fff <exit-0x8121>
   19a64:	bfad                	j	199de <__extenddftf2+0x3a>

0000000000019a66 <__clzdi2>:
   19a66:	03800793          	li	a5,56
   19a6a:	00f55733          	srl	a4,a0,a5
   19a6e:	0ff77693          	zext.b	a3,a4
   19a72:	ee99                	bnez	a3,19a90 <__clzdi2+0x2a>
   19a74:	17e1                	addi	a5,a5,-8
   19a76:	fbf5                	bnez	a5,19a6a <__clzdi2+0x4>
   19a78:	04000713          	li	a4,64
   19a7c:	8f1d                	sub	a4,a4,a5
   19a7e:	67e9                	lui	a5,0x1a
   19a80:	26078793          	addi	a5,a5,608 # 1a260 <__clz_tab>
   19a84:	97aa                	add	a5,a5,a0
   19a86:	0007c503          	lbu	a0,0(a5)
   19a8a:	40a7053b          	subw	a0,a4,a0
   19a8e:	8082                	ret
   19a90:	853a                	mv	a0,a4
   19a92:	b7dd                	j	19a78 <__clzdi2+0x12>
