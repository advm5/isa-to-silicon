
matmul_O2:     file format elf64-littleriscv


Disassembly of section .text:

0000000000010120 <exit>:
   10120:	1141                	addi	sp,sp,-16
   10122:	4581                	li	a1,0
   10124:	e022                	sd	s0,0(sp)
   10126:	e406                	sd	ra,8(sp)
   10128:	842a                	mv	s0,a0
   1012a:	273000ef          	jal	10b9c <__call_exitprocs>
   1012e:	2101b783          	ld	a5,528(gp) # 1be28 <__stdio_exit_handler>
   10132:	c391                	beqz	a5,10136 <exit+0x16>
   10134:	9782                	jalr	a5
   10136:	8522                	mv	a0,s0
   10138:	43e080ef          	jal	18576 <_exit>

000000000001013c <main>:
   1013c:	67e9                	lui	a5,0x1a
   1013e:	b3878793          	addi	a5,a5,-1224 # 19b38 <__clzdi2+0x1da>
   10142:	6394                	ld	a3,0(a5)
   10144:	6798                	ld	a4,8(a5)
   10146:	7151                	addi	sp,sp,-240
   10148:	0287b283          	ld	t0,40(a5)
   1014c:	0307bf83          	ld	t6,48(a5)
   10150:	0387bf03          	ld	t5,56(a5)
   10154:	0407be83          	ld	t4,64(a5)
   10158:	0487be03          	ld	t3,72(a5)
   1015c:	6b90                	ld	a2,16(a5)
   1015e:	6f8c                	ld	a1,24(a5)
   10160:	7388                	ld	a0,32(a5)
   10162:	0587b883          	ld	a7,88(a5)
   10166:	0607b803          	ld	a6,96(a5)
   1016a:	0507b303          	ld	t1,80(a5)
   1016e:	e036                	sd	a3,0(sp)
   10170:	e43a                	sd	a4,8(sp)
   10172:	77b4                	ld	a3,104(a5)
   10174:	7bb8                	ld	a4,112(a5)
   10176:	7fbc                	ld	a5,120(a5)
   10178:	f586                	sd	ra,232(sp)
   1017a:	f416                	sd	t0,40(sp)
   1017c:	f87e                	sd	t6,48(sp)
   1017e:	fc7a                	sd	t5,56(sp)
   10180:	e0f6                	sd	t4,64(sp)
   10182:	e4f2                	sd	t3,72(sp)
   10184:	eda6                	sd	s1,216(sp)
   10186:	e9ca                	sd	s2,208(sp)
   10188:	e5ce                	sd	s3,200(sp)
   1018a:	e832                	sd	a2,16(sp)
   1018c:	ec2e                	sd	a1,24(sp)
   1018e:	0110                	addi	a2,sp,128
   10190:	008c                	addi	a1,sp,64
   10192:	f02a                	sd	a0,32(sp)
   10194:	f1a2                	sd	s0,224(sp)
   10196:	850a                	mv	a0,sp
   10198:	e89a                	sd	t1,80(sp)
   1019a:	ecc6                	sd	a7,88(sp)
   1019c:	f0c2                	sd	a6,96(sp)
   1019e:	f4b6                	sd	a3,104(sp)
   101a0:	f8ba                	sd	a4,112(sp)
   101a2:	fcbe                	sd	a5,120(sp)
   101a4:	0fa000ef          	jal	1029e <matmul>
   101a8:	6569                	lui	a0,0x1a
   101aa:	99050513          	addi	a0,a0,-1648 # 19990 <__clzdi2+0x32>
   101ae:	6969                	lui	s2,0x1a
   101b0:	514000ef          	jal	106c4 <puts>
   101b4:	0904                	addi	s1,sp,144
   101b6:	0d010993          	addi	s3,sp,208
   101ba:	9b090913          	addi	s2,s2,-1616 # 199b0 <__clzdi2+0x52>
   101be:	ff048413          	addi	s0,s1,-16
   101c2:	400c                	lw	a1,0(s0)
   101c4:	854a                	mv	a0,s2
   101c6:	0411                	addi	s0,s0,4
   101c8:	430000ef          	jal	105f8 <printf>
   101cc:	fe941be3          	bne	s0,s1,101c2 <main+0x86>
   101d0:	4529                	li	a0,10
   101d2:	01040493          	addi	s1,s0,16
   101d6:	454000ef          	jal	1062a <putchar>
   101da:	ff3492e3          	bne	s1,s3,101be <main+0x82>
   101de:	70ae                	ld	ra,232(sp)
   101e0:	740e                	ld	s0,224(sp)
   101e2:	64ee                	ld	s1,216(sp)
   101e4:	694e                	ld	s2,208(sp)
   101e6:	69ae                	ld	s3,200(sp)
   101e8:	4501                	li	a0,0
   101ea:	616d                	addi	sp,sp,240
   101ec:	8082                	ret

00000000000101ee <register_fini>:
   101ee:	00000793          	li	a5,0
   101f2:	c791                	beqz	a5,101fe <register_fini+0x10>
   101f4:	6551                	lui	a0,0x14
   101f6:	04650513          	addi	a0,a0,70 # 14046 <__libc_fini_array>
   101fa:	28b0006f          	j	10c84 <atexit>
   101fe:	8082                	ret

0000000000010200 <_start>:
   10200:	0000c197          	auipc	gp,0xc
   10204:	a1818193          	addi	gp,gp,-1512 # 1bc18 <__global_pointer$>
   10208:	00000513          	li	a0,0
   1020c:	c119                	beqz	a0,10212 <_start+0x12>
   1020e:	01751073          	csrw	jvt,a0
   10212:	0000c517          	auipc	a0,0xc
   10216:	c1650513          	addi	a0,a0,-1002 # 1be28 <__stdio_exit_handler>
   1021a:	0000c617          	auipc	a2,0xc
   1021e:	1fe60613          	addi	a2,a2,510 # 1c418 <__BSS_END__>
   10222:	8e09                	sub	a2,a2,a0
   10224:	4581                	li	a1,0
   10226:	74a000ef          	jal	10970 <memset>
   1022a:	00001517          	auipc	a0,0x1
   1022e:	a5a50513          	addi	a0,a0,-1446 # 10c84 <atexit>
   10232:	c519                	beqz	a0,10240 <_start+0x40>
   10234:	00004517          	auipc	a0,0x4
   10238:	e1250513          	addi	a0,a0,-494 # 14046 <__libc_fini_array>
   1023c:	249000ef          	jal	10c84 <atexit>
   10240:	6ce000ef          	jal	1090e <__libc_init_array>
   10244:	4502                	lw	a0,0(sp)
   10246:	002c                	addi	a1,sp,8
   10248:	00351613          	slli	a2,a0,0x3
   1024c:	0621                	addi	a2,a2,8
   1024e:	962e                	add	a2,a2,a1
   10250:	eedff0ef          	jal	1013c <main>
   10254:	b5f1                	j	10120 <exit>

0000000000010256 <__do_global_dtors_aux>:
   10256:	1141                	addi	sp,sp,-16
   10258:	e022                	sd	s0,0(sp)
   1025a:	2501c783          	lbu	a5,592(gp) # 1be68 <completed.1>
   1025e:	e406                	sd	ra,8(sp)
   10260:	ef91                	bnez	a5,1027c <__do_global_dtors_aux+0x26>
   10262:	00000793          	li	a5,0
   10266:	cb81                	beqz	a5,10276 <__do_global_dtors_aux+0x20>
   10268:	6569                	lui	a0,0x1a
   1026a:	25050513          	addi	a0,a0,592 # 1a250 <__EH_FRAME_BEGIN__>
   1026e:	00000097          	auipc	ra,0x0
   10272:	000000e7          	jalr	zero # 0 <exit-0x10120>
   10276:	4785                	li	a5,1
   10278:	24f18823          	sb	a5,592(gp) # 1be68 <completed.1>
   1027c:	60a2                	ld	ra,8(sp)
   1027e:	6402                	ld	s0,0(sp)
   10280:	0141                	addi	sp,sp,16
   10282:	8082                	ret

0000000000010284 <frame_dummy>:
   10284:	00000793          	li	a5,0
   10288:	cb91                	beqz	a5,1029c <frame_dummy+0x18>
   1028a:	6569                	lui	a0,0x1a
   1028c:	25818593          	addi	a1,gp,600 # 1be70 <object.0>
   10290:	25050513          	addi	a0,a0,592 # 1a250 <__EH_FRAME_BEGIN__>
   10294:	00000317          	auipc	t1,0x0
   10298:	00000067          	jr	zero # 0 <exit-0x10120>
   1029c:	8082                	ret

000000000001029e <matmul>:
   1029e:	01050e13          	addi	t3,a0,16
   102a2:	04050f93          	addi	t6,a0,64
   102a6:	01058f13          	addi	t5,a1,16
   102aa:	8eae                	mv	t4,a1
   102ac:	8332                	mv	t1,a2
   102ae:	00032023          	sw	zero,0(t1) # 10294 <frame_dummy+0x10>
   102b2:	8876                	mv	a6,t4
   102b4:	87aa                	mv	a5,a0
   102b6:	4681                	li	a3,0
   102b8:	0007a883          	lw	a7,0(a5)
   102bc:	00082703          	lw	a4,0(a6)
   102c0:	0791                	addi	a5,a5,4
   102c2:	0841                	addi	a6,a6,16
   102c4:	0317073b          	mulw	a4,a4,a7
   102c8:	9eb9                	addw	a3,a3,a4
   102ca:	00d32023          	sw	a3,0(t1)
   102ce:	ffc795e3          	bne	a5,t3,102b8 <matmul+0x1a>
   102d2:	0e91                	addi	t4,t4,4
   102d4:	0311                	addi	t1,t1,4
   102d6:	fdee9ce3          	bne	t4,t5,102ae <matmul+0x10>
   102da:	0541                	addi	a0,a0,16
   102dc:	01078e13          	addi	t3,a5,16
   102e0:	0641                	addi	a2,a2,16
   102e2:	fdf514e3          	bne	a0,t6,102aa <matmul+0xc>
   102e6:	8082                	ret

00000000000102e8 <__fp_lock>:
   102e8:	4501                	li	a0,0
   102ea:	8082                	ret

00000000000102ec <stdio_exit_handler>:
   102ec:	666d                	lui	a2,0x1b
   102ee:	65cd                	lui	a1,0x13
   102f0:	656d                	lui	a0,0x1b
   102f2:	27060613          	addi	a2,a2,624 # 1b270 <__sglue>
   102f6:	60258593          	addi	a1,a1,1538 # 13602 <_fclose_r>
   102fa:	28850513          	addi	a0,a0,648 # 1b288 <_impure_data>
   102fe:	ac91                	j	10552 <_fwalk_sglue>

0000000000010300 <cleanup_stdio>:
   10300:	650c                	ld	a1,8(a0)
   10302:	1141                	addi	sp,sp,-16
   10304:	e022                	sd	s0,0(sp)
   10306:	e406                	sd	ra,8(sp)
   10308:	28818793          	addi	a5,gp,648 # 1bea0 <__sf>
   1030c:	842a                	mv	s0,a0
   1030e:	00f58463          	beq	a1,a5,10316 <cleanup_stdio+0x16>
   10312:	2f0030ef          	jal	13602 <_fclose_r>
   10316:	680c                	ld	a1,16(s0)
   10318:	33818793          	addi	a5,gp,824 # 1bf50 <__sf+0xb0>
   1031c:	00f58563          	beq	a1,a5,10326 <cleanup_stdio+0x26>
   10320:	8522                	mv	a0,s0
   10322:	2e0030ef          	jal	13602 <_fclose_r>
   10326:	6c0c                	ld	a1,24(s0)
   10328:	3e818793          	addi	a5,gp,1000 # 1c000 <__sf+0x160>
   1032c:	00f58863          	beq	a1,a5,1033c <cleanup_stdio+0x3c>
   10330:	8522                	mv	a0,s0
   10332:	6402                	ld	s0,0(sp)
   10334:	60a2                	ld	ra,8(sp)
   10336:	0141                	addi	sp,sp,16
   10338:	2ca0306f          	j	13602 <_fclose_r>
   1033c:	60a2                	ld	ra,8(sp)
   1033e:	6402                	ld	s0,0(sp)
   10340:	0141                	addi	sp,sp,16
   10342:	8082                	ret

0000000000010344 <__fp_unlock>:
   10344:	4501                	li	a0,0
   10346:	8082                	ret

0000000000010348 <global_stdio_init.part.0>:
   10348:	7179                	addi	sp,sp,-48
   1034a:	67c1                	lui	a5,0x10
   1034c:	f022                	sd	s0,32(sp)
   1034e:	2ec78793          	addi	a5,a5,748 # 102ec <stdio_exit_handler>
   10352:	28818413          	addi	s0,gp,648 # 1bea0 <__sf>
   10356:	f406                	sd	ra,40(sp)
   10358:	ec26                	sd	s1,24(sp)
   1035a:	e84a                	sd	s2,16(sp)
   1035c:	e44e                	sd	s3,8(sp)
   1035e:	e052                	sd	s4,0(sp)
   10360:	20f1b823          	sd	a5,528(gp) # 1be28 <__stdio_exit_handler>
   10364:	4621                	li	a2,8
   10366:	4791                	li	a5,4
   10368:	4581                	li	a1,0
   1036a:	32c18513          	addi	a0,gp,812 # 1bf44 <__sf+0xa4>
   1036e:	c81c                	sw	a5,16(s0)
   10370:	00043023          	sd	zero,0(s0)
   10374:	00043423          	sd	zero,8(s0)
   10378:	0a042623          	sw	zero,172(s0)
   1037c:	00043c23          	sd	zero,24(s0)
   10380:	02042023          	sw	zero,32(s0)
   10384:	02042423          	sw	zero,40(s0)
   10388:	5e8000ef          	jal	10970 <memset>
   1038c:	6a41                	lui	s4,0x10
   1038e:	69c1                	lui	s3,0x10
   10390:	6941                	lui	s2,0x10
   10392:	64c1                	lui	s1,0x10
   10394:	67c1                	lui	a5,0x10
   10396:	6cca0a13          	addi	s4,s4,1740 # 106cc <__sread>
   1039a:	70898993          	addi	s3,s3,1800 # 10708 <__swrite>
   1039e:	75a90913          	addi	s2,s2,1882 # 1075a <__sseek>
   103a2:	79848493          	addi	s1,s1,1944 # 10798 <__sclose>
   103a6:	07a5                	addi	a5,a5,9 # 10009 <exit-0x117>
   103a8:	4621                	li	a2,8
   103aa:	4581                	li	a1,0
   103ac:	3dc18513          	addi	a0,gp,988 # 1bff4 <__sf+0x154>
   103b0:	0cf42023          	sw	a5,192(s0)
   103b4:	03443c23          	sd	s4,56(s0)
   103b8:	05343023          	sd	s3,64(s0)
   103bc:	05243423          	sd	s2,72(s0)
   103c0:	e824                	sd	s1,80(s0)
   103c2:	f800                	sd	s0,48(s0)
   103c4:	0a043823          	sd	zero,176(s0)
   103c8:	0a043c23          	sd	zero,184(s0)
   103cc:	14042e23          	sw	zero,348(s0)
   103d0:	0c043423          	sd	zero,200(s0)
   103d4:	0c042823          	sw	zero,208(s0)
   103d8:	0c042c23          	sw	zero,216(s0)
   103dc:	594000ef          	jal	10970 <memset>
   103e0:	000207b7          	lui	a5,0x20
   103e4:	07c9                	addi	a5,a5,18 # 20012 <__BSS_END__+0x3bfa>
   103e6:	33818713          	addi	a4,gp,824 # 1bf50 <__sf+0xb0>
   103ea:	48c18513          	addi	a0,gp,1164 # 1c0a4 <__sf+0x204>
   103ee:	4621                	li	a2,8
   103f0:	4581                	li	a1,0
   103f2:	0f443423          	sd	s4,232(s0)
   103f6:	0f343823          	sd	s3,240(s0)
   103fa:	0f243c23          	sd	s2,248(s0)
   103fe:	10943023          	sd	s1,256(s0)
   10402:	16f42823          	sw	a5,368(s0)
   10406:	16043023          	sd	zero,352(s0)
   1040a:	16043423          	sd	zero,360(s0)
   1040e:	20042623          	sw	zero,524(s0)
   10412:	16043c23          	sd	zero,376(s0)
   10416:	18042023          	sw	zero,384(s0)
   1041a:	18042423          	sw	zero,392(s0)
   1041e:	f078                	sd	a4,224(s0)
   10420:	550000ef          	jal	10970 <memset>
   10424:	3e818793          	addi	a5,gp,1000 # 1c000 <__sf+0x160>
   10428:	19443c23          	sd	s4,408(s0)
   1042c:	1b343023          	sd	s3,416(s0)
   10430:	1b243423          	sd	s2,424(s0)
   10434:	1a943823          	sd	s1,432(s0)
   10438:	70a2                	ld	ra,40(sp)
   1043a:	18f43823          	sd	a5,400(s0)
   1043e:	7402                	ld	s0,32(sp)
   10440:	64e2                	ld	s1,24(sp)
   10442:	6942                	ld	s2,16(sp)
   10444:	69a2                	ld	s3,8(sp)
   10446:	6a02                	ld	s4,0(sp)
   10448:	6145                	addi	sp,sp,48
   1044a:	8082                	ret

000000000001044c <__sfp>:
   1044c:	2101b783          	ld	a5,528(gp) # 1be28 <__stdio_exit_handler>
   10450:	7179                	addi	sp,sp,-48
   10452:	ec26                	sd	s1,24(sp)
   10454:	f406                	sd	ra,40(sp)
   10456:	f022                	sd	s0,32(sp)
   10458:	84aa                	mv	s1,a0
   1045a:	c7dd                	beqz	a5,10508 <__sfp+0xbc>
   1045c:	66ed                	lui	a3,0x1b
   1045e:	27068693          	addi	a3,a3,624 # 1b270 <__sglue>
   10462:	0b000813          	li	a6,176
   10466:	4698                	lw	a4,8(a3)
   10468:	06e05163          	blez	a4,104ca <__sfp+0x7e>
   1046c:	03070733          	mul	a4,a4,a6
   10470:	6a80                	ld	s0,16(a3)
   10472:	9722                	add	a4,a4,s0
   10474:	a029                	j	1047e <__sfp+0x32>
   10476:	0b040413          	addi	s0,s0,176
   1047a:	04e40863          	beq	s0,a4,104ca <__sfp+0x7e>
   1047e:	01041783          	lh	a5,16(s0)
   10482:	fbf5                	bnez	a5,10476 <__sfp+0x2a>
   10484:	77c1                	lui	a5,0xffff0
   10486:	0785                	addi	a5,a5,1 # ffffffffffff0001 <__BSS_END__+0xfffffffffffd3be9>
   10488:	c81c                	sw	a5,16(s0)
   1048a:	0a042623          	sw	zero,172(s0)
   1048e:	00043023          	sd	zero,0(s0)
   10492:	00043423          	sd	zero,8(s0)
   10496:	00043c23          	sd	zero,24(s0)
   1049a:	02042023          	sw	zero,32(s0)
   1049e:	02042423          	sw	zero,40(s0)
   104a2:	4621                	li	a2,8
   104a4:	4581                	li	a1,0
   104a6:	0a440513          	addi	a0,s0,164
   104aa:	4c6000ef          	jal	10970 <memset>
   104ae:	04043c23          	sd	zero,88(s0)
   104b2:	06042023          	sw	zero,96(s0)
   104b6:	06043c23          	sd	zero,120(s0)
   104ba:	08042023          	sw	zero,128(s0)
   104be:	70a2                	ld	ra,40(sp)
   104c0:	8522                	mv	a0,s0
   104c2:	7402                	ld	s0,32(sp)
   104c4:	64e2                	ld	s1,24(sp)
   104c6:	6145                	addi	sp,sp,48
   104c8:	8082                	ret
   104ca:	6280                	ld	s0,0(a3)
   104cc:	c019                	beqz	s0,104d2 <__sfp+0x86>
   104ce:	86a2                	mv	a3,s0
   104d0:	bf59                	j	10466 <__sfp+0x1a>
   104d2:	2d800593          	li	a1,728
   104d6:	8526                	mv	a0,s1
   104d8:	e436                	sd	a3,8(sp)
   104da:	2b3000ef          	jal	10f8c <_malloc_r>
   104de:	66a2                	ld	a3,8(sp)
   104e0:	842a                	mv	s0,a0
   104e2:	c515                	beqz	a0,1050e <__sfp+0xc2>
   104e4:	4791                	li	a5,4
   104e6:	c51c                	sw	a5,8(a0)
   104e8:	0561                	addi	a0,a0,24
   104ea:	00043023          	sd	zero,0(s0)
   104ee:	e808                	sd	a0,16(s0)
   104f0:	2c000613          	li	a2,704
   104f4:	4581                	li	a1,0
   104f6:	e436                	sd	a3,8(sp)
   104f8:	478000ef          	jal	10970 <memset>
   104fc:	66a2                	ld	a3,8(sp)
   104fe:	0b000813          	li	a6,176
   10502:	e280                	sd	s0,0(a3)
   10504:	86a2                	mv	a3,s0
   10506:	b785                	j	10466 <__sfp+0x1a>
   10508:	e41ff0ef          	jal	10348 <global_stdio_init.part.0>
   1050c:	bf81                	j	1045c <__sfp+0x10>
   1050e:	0006b023          	sd	zero,0(a3)
   10512:	47b1                	li	a5,12
   10514:	c09c                	sw	a5,0(s1)
   10516:	b765                	j	104be <__sfp+0x72>

0000000000010518 <__sinit>:
   10518:	653c                	ld	a5,72(a0)
   1051a:	c391                	beqz	a5,1051e <__sinit+0x6>
   1051c:	8082                	ret
   1051e:	67c1                	lui	a5,0x10
   10520:	2101b703          	ld	a4,528(gp) # 1be28 <__stdio_exit_handler>
   10524:	30078793          	addi	a5,a5,768 # 10300 <cleanup_stdio>
   10528:	e53c                	sd	a5,72(a0)
   1052a:	fb6d                	bnez	a4,1051c <__sinit+0x4>
   1052c:	bd31                	j	10348 <global_stdio_init.part.0>

000000000001052e <__sfp_lock_acquire>:
   1052e:	8082                	ret

0000000000010530 <__sfp_lock_release>:
   10530:	8082                	ret

0000000000010532 <__fp_lock_all>:
   10532:	666d                	lui	a2,0x1b
   10534:	65c1                	lui	a1,0x10
   10536:	27060613          	addi	a2,a2,624 # 1b270 <__sglue>
   1053a:	2e858593          	addi	a1,a1,744 # 102e8 <__fp_lock>
   1053e:	4501                	li	a0,0
   10540:	a809                	j	10552 <_fwalk_sglue>

0000000000010542 <__fp_unlock_all>:
   10542:	666d                	lui	a2,0x1b
   10544:	65c1                	lui	a1,0x10
   10546:	27060613          	addi	a2,a2,624 # 1b270 <__sglue>
   1054a:	34458593          	addi	a1,a1,836 # 10344 <__fp_unlock>
   1054e:	4501                	li	a0,0
   10550:	a009                	j	10552 <_fwalk_sglue>

0000000000010552 <_fwalk_sglue>:
   10552:	715d                	addi	sp,sp,-80
   10554:	f84a                	sd	s2,48(sp)
   10556:	f44e                	sd	s3,40(sp)
   10558:	f052                	sd	s4,32(sp)
   1055a:	ec56                	sd	s5,24(sp)
   1055c:	e85a                	sd	s6,16(sp)
   1055e:	e45e                	sd	s7,8(sp)
   10560:	e062                	sd	s8,0(sp)
   10562:	e486                	sd	ra,72(sp)
   10564:	e0a2                	sd	s0,64(sp)
   10566:	fc26                	sd	s1,56(sp)
   10568:	89b2                	mv	s3,a2
   1056a:	8aaa                	mv	s5,a0
   1056c:	8b2e                	mv	s6,a1
   1056e:	4901                	li	s2,0
   10570:	0b000b93          	li	s7,176
   10574:	4c05                	li	s8,1
   10576:	5a7d                	li	s4,-1
   10578:	0089a483          	lw	s1,8(s3)
   1057c:	02905963          	blez	s1,105ae <_fwalk_sglue+0x5c>
   10580:	037484b3          	mul	s1,s1,s7
   10584:	0109b403          	ld	s0,16(s3)
   10588:	94a2                	add	s1,s1,s0
   1058a:	01045783          	lhu	a5,16(s0)
   1058e:	00fc7c63          	bgeu	s8,a5,105a6 <_fwalk_sglue+0x54>
   10592:	01241783          	lh	a5,18(s0)
   10596:	85a2                	mv	a1,s0
   10598:	8556                	mv	a0,s5
   1059a:	01478663          	beq	a5,s4,105a6 <_fwalk_sglue+0x54>
   1059e:	9b02                	jalr	s6
   105a0:	01256933          	or	s2,a0,s2
   105a4:	2901                	sext.w	s2,s2
   105a6:	0b040413          	addi	s0,s0,176
   105aa:	fe9410e3          	bne	s0,s1,1058a <_fwalk_sglue+0x38>
   105ae:	0009b983          	ld	s3,0(s3)
   105b2:	fc0993e3          	bnez	s3,10578 <_fwalk_sglue+0x26>
   105b6:	60a6                	ld	ra,72(sp)
   105b8:	6406                	ld	s0,64(sp)
   105ba:	74e2                	ld	s1,56(sp)
   105bc:	79a2                	ld	s3,40(sp)
   105be:	7a02                	ld	s4,32(sp)
   105c0:	6ae2                	ld	s5,24(sp)
   105c2:	6b42                	ld	s6,16(sp)
   105c4:	6ba2                	ld	s7,8(sp)
   105c6:	6c02                	ld	s8,0(sp)
   105c8:	854a                	mv	a0,s2
   105ca:	7942                	ld	s2,48(sp)
   105cc:	6161                	addi	sp,sp,80
   105ce:	8082                	ret

00000000000105d0 <_printf_r>:
   105d0:	715d                	addi	sp,sp,-80
   105d2:	8e2e                	mv	t3,a1
   105d4:	690c                	ld	a1,16(a0)
   105d6:	02010313          	addi	t1,sp,32
   105da:	f032                	sd	a2,32(sp)
   105dc:	f436                	sd	a3,40(sp)
   105de:	8672                	mv	a2,t3
   105e0:	869a                	mv	a3,t1
   105e2:	ec06                	sd	ra,24(sp)
   105e4:	f83a                	sd	a4,48(sp)
   105e6:	fc3e                	sd	a5,56(sp)
   105e8:	e0c2                	sd	a6,64(sp)
   105ea:	e4c6                	sd	a7,72(sp)
   105ec:	e41a                	sd	t1,8(sp)
   105ee:	7ef000ef          	jal	115dc <_vfprintf_r>
   105f2:	60e2                	ld	ra,24(sp)
   105f4:	6161                	addi	sp,sp,80
   105f6:	8082                	ret

00000000000105f8 <printf>:
   105f8:	1f81b303          	ld	t1,504(gp) # 1be10 <_impure_ptr>
   105fc:	711d                	addi	sp,sp,-96
   105fe:	f832                	sd	a2,48(sp)
   10600:	fc36                	sd	a3,56(sp)
   10602:	f42e                	sd	a1,40(sp)
   10604:	e0ba                	sd	a4,64(sp)
   10606:	e4be                	sd	a5,72(sp)
   10608:	e8c2                	sd	a6,80(sp)
   1060a:	ecc6                	sd	a7,88(sp)
   1060c:	01033583          	ld	a1,16(t1)
   10610:	1034                	addi	a3,sp,40
   10612:	862a                	mv	a2,a0
   10614:	851a                	mv	a0,t1
   10616:	ec06                	sd	ra,24(sp)
   10618:	e436                	sd	a3,8(sp)
   1061a:	7c3000ef          	jal	115dc <_vfprintf_r>
   1061e:	60e2                	ld	ra,24(sp)
   10620:	6125                	addi	sp,sp,96
   10622:	8082                	ret

0000000000010624 <_putchar_r>:
   10624:	6910                	ld	a2,16(a0)
   10626:	6300306f          	j	13c56 <_putc_r>

000000000001062a <putchar>:
   1062a:	1f81b783          	ld	a5,504(gp) # 1be10 <_impure_ptr>
   1062e:	85aa                	mv	a1,a0
   10630:	6b90                	ld	a2,16(a5)
   10632:	853e                	mv	a0,a5
   10634:	6220306f          	j	13c56 <_putc_r>

0000000000010638 <_puts_r>:
   10638:	711d                	addi	sp,sp,-96
   1063a:	e8a2                	sd	s0,80(sp)
   1063c:	842a                	mv	s0,a0
   1063e:	852e                	mv	a0,a1
   10640:	e42e                	sd	a1,8(sp)
   10642:	ec86                	sd	ra,88(sp)
   10644:	4be000ef          	jal	10b02 <strlen>
   10648:	65a2                	ld	a1,8(sp)
   1064a:	67e9                	lui	a5,0x1a
   1064c:	6438                	ld	a4,72(s0)
   1064e:	00150893          	addi	a7,a0,1
   10652:	9b878793          	addi	a5,a5,-1608 # 199b8 <__clzdi2+0x5a>
   10656:	4805                	li	a6,1
   10658:	1810                	addi	a2,sp,48
   1065a:	4689                	li	a3,2
   1065c:	f82e                	sd	a1,48(sp)
   1065e:	fc2a                	sd	a0,56(sp)
   10660:	f446                	sd	a7,40(sp)
   10662:	e0be                	sd	a5,64(sp)
   10664:	e4c2                	sd	a6,72(sp)
   10666:	ec32                	sd	a2,24(sp)
   10668:	d036                	sw	a3,32(sp)
   1066a:	680c                	ld	a1,16(s0)
   1066c:	c731                	beqz	a4,106b8 <_puts_r+0x80>
   1066e:	01059783          	lh	a5,16(a1)
   10672:	0ac5a703          	lw	a4,172(a1)
   10676:	6609                	lui	a2,0x2
   10678:	03279693          	slli	a3,a5,0x32
   1067c:	0206c863          	bltz	a3,106ac <_puts_r+0x74>
   10680:	76f9                	lui	a3,0xffffe
   10682:	16fd                	addi	a3,a3,-1 # ffffffffffffdfff <__BSS_END__+0xfffffffffffe1be7>
   10684:	8fd1                	or	a5,a5,a2
   10686:	8f75                	and	a4,a4,a3
   10688:	00f59823          	sh	a5,16(a1)
   1068c:	0ae5a623          	sw	a4,172(a1)
   10690:	8522                	mv	a0,s0
   10692:	0830                	addi	a2,sp,24
   10694:	26a030ef          	jal	138fe <__sfvwrite_r>
   10698:	00a03533          	snez	a0,a0
   1069c:	40a00533          	neg	a0,a0
   106a0:	00a56513          	ori	a0,a0,10
   106a4:	60e6                	ld	ra,88(sp)
   106a6:	6446                	ld	s0,80(sp)
   106a8:	6125                	addi	sp,sp,96
   106aa:	8082                	ret
   106ac:	03271793          	slli	a5,a4,0x32
   106b0:	fe07d0e3          	bgez	a5,10690 <_puts_r+0x58>
   106b4:	557d                	li	a0,-1
   106b6:	b7fd                	j	106a4 <_puts_r+0x6c>
   106b8:	8522                	mv	a0,s0
   106ba:	e42e                	sd	a1,8(sp)
   106bc:	e5dff0ef          	jal	10518 <__sinit>
   106c0:	65a2                	ld	a1,8(sp)
   106c2:	b775                	j	1066e <_puts_r+0x36>

00000000000106c4 <puts>:
   106c4:	85aa                	mv	a1,a0
   106c6:	1f81b503          	ld	a0,504(gp) # 1be10 <_impure_ptr>
   106ca:	b7bd                	j	10638 <_puts_r>

00000000000106cc <__sread>:
   106cc:	1141                	addi	sp,sp,-16
   106ce:	e022                	sd	s0,0(sp)
   106d0:	842e                	mv	s0,a1
   106d2:	01259583          	lh	a1,18(a1)
   106d6:	e406                	sd	ra,8(sp)
   106d8:	1be000ef          	jal	10896 <_read_r>
   106dc:	00054963          	bltz	a0,106ee <__sread+0x22>
   106e0:	685c                	ld	a5,144(s0)
   106e2:	60a2                	ld	ra,8(sp)
   106e4:	97aa                	add	a5,a5,a0
   106e6:	e85c                	sd	a5,144(s0)
   106e8:	6402                	ld	s0,0(sp)
   106ea:	0141                	addi	sp,sp,16
   106ec:	8082                	ret
   106ee:	01045783          	lhu	a5,16(s0)
   106f2:	777d                	lui	a4,0xfffff
   106f4:	177d                	addi	a4,a4,-1 # ffffffffffffefff <__BSS_END__+0xfffffffffffe2be7>
   106f6:	8ff9                	and	a5,a5,a4
   106f8:	60a2                	ld	ra,8(sp)
   106fa:	00f41823          	sh	a5,16(s0)
   106fe:	6402                	ld	s0,0(sp)
   10700:	0141                	addi	sp,sp,16
   10702:	8082                	ret

0000000000010704 <__seofread>:
   10704:	4501                	li	a0,0
   10706:	8082                	ret

0000000000010708 <__swrite>:
   10708:	01059783          	lh	a5,16(a1)
   1070c:	7179                	addi	sp,sp,-48
   1070e:	8336                	mv	t1,a3
   10710:	f406                	sd	ra,40(sp)
   10712:	1007f693          	andi	a3,a5,256
   10716:	872e                	mv	a4,a1
   10718:	88b2                	mv	a7,a2
   1071a:	882a                	mv	a6,a0
   1071c:	ee91                	bnez	a3,10738 <__swrite+0x30>
   1071e:	76fd                	lui	a3,0xfffff
   10720:	16fd                	addi	a3,a3,-1 # ffffffffffffefff <__BSS_END__+0xfffffffffffe2be7>
   10722:	70a2                	ld	ra,40(sp)
   10724:	8ff5                	and	a5,a5,a3
   10726:	01271583          	lh	a1,18(a4)
   1072a:	00f71823          	sh	a5,16(a4)
   1072e:	869a                	mv	a3,t1
   10730:	8646                	mv	a2,a7
   10732:	8542                	mv	a0,a6
   10734:	6145                	addi	sp,sp,48
   10736:	aa71                	j	108d2 <_write_r>
   10738:	01259583          	lh	a1,18(a1)
   1073c:	e832                	sd	a2,16(sp)
   1073e:	4689                	li	a3,2
   10740:	4601                	li	a2,0
   10742:	ec1a                	sd	t1,24(sp)
   10744:	e03a                	sd	a4,0(sp)
   10746:	e42a                	sd	a0,8(sp)
   10748:	112000ef          	jal	1085a <_lseek_r>
   1074c:	6702                	ld	a4,0(sp)
   1074e:	6362                	ld	t1,24(sp)
   10750:	68c2                	ld	a7,16(sp)
   10752:	01071783          	lh	a5,16(a4)
   10756:	6822                	ld	a6,8(sp)
   10758:	b7d9                	j	1071e <__swrite+0x16>

000000000001075a <__sseek>:
   1075a:	1141                	addi	sp,sp,-16
   1075c:	e022                	sd	s0,0(sp)
   1075e:	842e                	mv	s0,a1
   10760:	01259583          	lh	a1,18(a1)
   10764:	e406                	sd	ra,8(sp)
   10766:	0f4000ef          	jal	1085a <_lseek_r>
   1076a:	577d                	li	a4,-1
   1076c:	01041783          	lh	a5,16(s0)
   10770:	00e50b63          	beq	a0,a4,10786 <__sseek+0x2c>
   10774:	6705                	lui	a4,0x1
   10776:	8fd9                	or	a5,a5,a4
   10778:	60a2                	ld	ra,8(sp)
   1077a:	e848                	sd	a0,144(s0)
   1077c:	00f41823          	sh	a5,16(s0)
   10780:	6402                	ld	s0,0(sp)
   10782:	0141                	addi	sp,sp,16
   10784:	8082                	ret
   10786:	777d                	lui	a4,0xfffff
   10788:	972a                	add	a4,a4,a0
   1078a:	8ff9                	and	a5,a5,a4
   1078c:	60a2                	ld	ra,8(sp)
   1078e:	00f41823          	sh	a5,16(s0)
   10792:	6402                	ld	s0,0(sp)
   10794:	0141                	addi	sp,sp,16
   10796:	8082                	ret

0000000000010798 <__sclose>:
   10798:	01259583          	lh	a1,18(a1)
   1079c:	a009                	j	1079e <_close_r>

000000000001079e <_close_r>:
   1079e:	1101                	addi	sp,sp,-32
   107a0:	e822                	sd	s0,16(sp)
   107a2:	e426                	sd	s1,8(sp)
   107a4:	84aa                	mv	s1,a0
   107a6:	852e                	mv	a0,a1
   107a8:	ec06                	sd	ra,24(sp)
   107aa:	2001ac23          	sw	zero,536(gp) # 1be30 <errno>
   107ae:	59f070ef          	jal	1854c <_close>
   107b2:	57fd                	li	a5,-1
   107b4:	00f50763          	beq	a0,a5,107c2 <_close_r+0x24>
   107b8:	60e2                	ld	ra,24(sp)
   107ba:	6442                	ld	s0,16(sp)
   107bc:	64a2                	ld	s1,8(sp)
   107be:	6105                	addi	sp,sp,32
   107c0:	8082                	ret
   107c2:	2181a783          	lw	a5,536(gp) # 1be30 <errno>
   107c6:	dbed                	beqz	a5,107b8 <_close_r+0x1a>
   107c8:	60e2                	ld	ra,24(sp)
   107ca:	6442                	ld	s0,16(sp)
   107cc:	c09c                	sw	a5,0(s1)
   107ce:	64a2                	ld	s1,8(sp)
   107d0:	6105                	addi	sp,sp,32
   107d2:	8082                	ret

00000000000107d4 <_reclaim_reent>:
   107d4:	1f81b783          	ld	a5,504(gp) # 1be10 <_impure_ptr>
   107d8:	08a78063          	beq	a5,a0,10858 <_reclaim_reent+0x84>
   107dc:	752c                	ld	a1,104(a0)
   107de:	7179                	addi	sp,sp,-48
   107e0:	ec26                	sd	s1,24(sp)
   107e2:	f406                	sd	ra,40(sp)
   107e4:	f022                	sd	s0,32(sp)
   107e6:	84aa                	mv	s1,a0
   107e8:	c98d                	beqz	a1,1081a <_reclaim_reent+0x46>
   107ea:	e84a                	sd	s2,16(sp)
   107ec:	e44e                	sd	s3,8(sp)
   107ee:	4901                	li	s2,0
   107f0:	20000993          	li	s3,512
   107f4:	012587b3          	add	a5,a1,s2
   107f8:	6380                	ld	s0,0(a5)
   107fa:	c801                	beqz	s0,1080a <_reclaim_reent+0x36>
   107fc:	85a2                	mv	a1,s0
   107fe:	6000                	ld	s0,0(s0)
   10800:	8526                	mv	a0,s1
   10802:	554000ef          	jal	10d56 <_free_r>
   10806:	f87d                	bnez	s0,107fc <_reclaim_reent+0x28>
   10808:	74ac                	ld	a1,104(s1)
   1080a:	0921                	addi	s2,s2,8
   1080c:	ff3914e3          	bne	s2,s3,107f4 <_reclaim_reent+0x20>
   10810:	8526                	mv	a0,s1
   10812:	544000ef          	jal	10d56 <_free_r>
   10816:	6942                	ld	s2,16(sp)
   10818:	69a2                	ld	s3,8(sp)
   1081a:	68ac                	ld	a1,80(s1)
   1081c:	c581                	beqz	a1,10824 <_reclaim_reent+0x50>
   1081e:	8526                	mv	a0,s1
   10820:	536000ef          	jal	10d56 <_free_r>
   10824:	70a0                	ld	s0,96(s1)
   10826:	c419                	beqz	s0,10834 <_reclaim_reent+0x60>
   10828:	85a2                	mv	a1,s0
   1082a:	6000                	ld	s0,0(s0)
   1082c:	8526                	mv	a0,s1
   1082e:	528000ef          	jal	10d56 <_free_r>
   10832:	f87d                	bnez	s0,10828 <_reclaim_reent+0x54>
   10834:	7cac                	ld	a1,120(s1)
   10836:	c581                	beqz	a1,1083e <_reclaim_reent+0x6a>
   10838:	8526                	mv	a0,s1
   1083a:	51c000ef          	jal	10d56 <_free_r>
   1083e:	64bc                	ld	a5,72(s1)
   10840:	c799                	beqz	a5,1084e <_reclaim_reent+0x7a>
   10842:	7402                	ld	s0,32(sp)
   10844:	70a2                	ld	ra,40(sp)
   10846:	8526                	mv	a0,s1
   10848:	64e2                	ld	s1,24(sp)
   1084a:	6145                	addi	sp,sp,48
   1084c:	8782                	jr	a5
   1084e:	70a2                	ld	ra,40(sp)
   10850:	7402                	ld	s0,32(sp)
   10852:	64e2                	ld	s1,24(sp)
   10854:	6145                	addi	sp,sp,48
   10856:	8082                	ret
   10858:	8082                	ret

000000000001085a <_lseek_r>:
   1085a:	1101                	addi	sp,sp,-32
   1085c:	87ae                	mv	a5,a1
   1085e:	e822                	sd	s0,16(sp)
   10860:	e426                	sd	s1,8(sp)
   10862:	85b2                	mv	a1,a2
   10864:	84aa                	mv	s1,a0
   10866:	8636                	mv	a2,a3
   10868:	853e                	mv	a0,a5
   1086a:	ec06                	sd	ra,24(sp)
   1086c:	2001ac23          	sw	zero,536(gp) # 1be30 <errno>
   10870:	5a9070ef          	jal	18618 <_lseek>
   10874:	57fd                	li	a5,-1
   10876:	00f50763          	beq	a0,a5,10884 <_lseek_r+0x2a>
   1087a:	60e2                	ld	ra,24(sp)
   1087c:	6442                	ld	s0,16(sp)
   1087e:	64a2                	ld	s1,8(sp)
   10880:	6105                	addi	sp,sp,32
   10882:	8082                	ret
   10884:	2181a783          	lw	a5,536(gp) # 1be30 <errno>
   10888:	dbed                	beqz	a5,1087a <_lseek_r+0x20>
   1088a:	60e2                	ld	ra,24(sp)
   1088c:	6442                	ld	s0,16(sp)
   1088e:	c09c                	sw	a5,0(s1)
   10890:	64a2                	ld	s1,8(sp)
   10892:	6105                	addi	sp,sp,32
   10894:	8082                	ret

0000000000010896 <_read_r>:
   10896:	1101                	addi	sp,sp,-32
   10898:	87ae                	mv	a5,a1
   1089a:	e822                	sd	s0,16(sp)
   1089c:	e426                	sd	s1,8(sp)
   1089e:	85b2                	mv	a1,a2
   108a0:	84aa                	mv	s1,a0
   108a2:	8636                	mv	a2,a3
   108a4:	853e                	mv	a0,a5
   108a6:	ec06                	sd	ra,24(sp)
   108a8:	2001ac23          	sw	zero,536(gp) # 1be30 <errno>
   108ac:	597070ef          	jal	18642 <_read>
   108b0:	57fd                	li	a5,-1
   108b2:	00f50763          	beq	a0,a5,108c0 <_read_r+0x2a>
   108b6:	60e2                	ld	ra,24(sp)
   108b8:	6442                	ld	s0,16(sp)
   108ba:	64a2                	ld	s1,8(sp)
   108bc:	6105                	addi	sp,sp,32
   108be:	8082                	ret
   108c0:	2181a783          	lw	a5,536(gp) # 1be30 <errno>
   108c4:	dbed                	beqz	a5,108b6 <_read_r+0x20>
   108c6:	60e2                	ld	ra,24(sp)
   108c8:	6442                	ld	s0,16(sp)
   108ca:	c09c                	sw	a5,0(s1)
   108cc:	64a2                	ld	s1,8(sp)
   108ce:	6105                	addi	sp,sp,32
   108d0:	8082                	ret

00000000000108d2 <_write_r>:
   108d2:	1101                	addi	sp,sp,-32
   108d4:	87ae                	mv	a5,a1
   108d6:	e822                	sd	s0,16(sp)
   108d8:	e426                	sd	s1,8(sp)
   108da:	85b2                	mv	a1,a2
   108dc:	84aa                	mv	s1,a0
   108de:	8636                	mv	a2,a3
   108e0:	853e                	mv	a0,a5
   108e2:	ec06                	sd	ra,24(sp)
   108e4:	2001ac23          	sw	zero,536(gp) # 1be30 <errno>
   108e8:	5d9070ef          	jal	186c0 <_write>
   108ec:	57fd                	li	a5,-1
   108ee:	00f50763          	beq	a0,a5,108fc <_write_r+0x2a>
   108f2:	60e2                	ld	ra,24(sp)
   108f4:	6442                	ld	s0,16(sp)
   108f6:	64a2                	ld	s1,8(sp)
   108f8:	6105                	addi	sp,sp,32
   108fa:	8082                	ret
   108fc:	2181a783          	lw	a5,536(gp) # 1be30 <errno>
   10900:	dbed                	beqz	a5,108f2 <_write_r+0x20>
   10902:	60e2                	ld	ra,24(sp)
   10904:	6442                	ld	s0,16(sp)
   10906:	c09c                	sw	a5,0(s1)
   10908:	64a2                	ld	s1,8(sp)
   1090a:	6105                	addi	sp,sp,32
   1090c:	8082                	ret

000000000001090e <__libc_init_array>:
   1090e:	1101                	addi	sp,sp,-32
   10910:	e822                	sd	s0,16(sp)
   10912:	e04a                	sd	s2,0(sp)
   10914:	646d                	lui	s0,0x1b
   10916:	696d                	lui	s2,0x1b
   10918:	ec06                	sd	ra,24(sp)
   1091a:	e426                	sd	s1,8(sp)
   1091c:	25490913          	addi	s2,s2,596 # 1b254 <__preinit_array_end>
   10920:	25440413          	addi	s0,s0,596 # 1b254 <__preinit_array_end>
   10924:	00890d63          	beq	s2,s0,1093e <__libc_init_array+0x30>
   10928:	40890933          	sub	s2,s2,s0
   1092c:	40395913          	srai	s2,s2,0x3
   10930:	4481                	li	s1,0
   10932:	601c                	ld	a5,0(s0)
   10934:	0485                	addi	s1,s1,1
   10936:	0421                	addi	s0,s0,8
   10938:	9782                	jalr	a5
   1093a:	ff24ece3          	bltu	s1,s2,10932 <__libc_init_array+0x24>
   1093e:	696d                	lui	s2,0x1b
   10940:	646d                	lui	s0,0x1b
   10942:	26890913          	addi	s2,s2,616 # 1b268 <__do_global_dtors_aux_fini_array_entry>
   10946:	25840413          	addi	s0,s0,600 # 1b258 <__init_array_start>
   1094a:	00890d63          	beq	s2,s0,10964 <__libc_init_array+0x56>
   1094e:	40890933          	sub	s2,s2,s0
   10952:	40395913          	srai	s2,s2,0x3
   10956:	4481                	li	s1,0
   10958:	601c                	ld	a5,0(s0)
   1095a:	0485                	addi	s1,s1,1
   1095c:	0421                	addi	s0,s0,8
   1095e:	9782                	jalr	a5
   10960:	ff24ece3          	bltu	s1,s2,10958 <__libc_init_array+0x4a>
   10964:	60e2                	ld	ra,24(sp)
   10966:	6442                	ld	s0,16(sp)
   10968:	64a2                	ld	s1,8(sp)
   1096a:	6902                	ld	s2,0(sp)
   1096c:	6105                	addi	sp,sp,32
   1096e:	8082                	ret

0000000000010970 <memset>:
   10970:	47fd                	li	a5,31
   10972:	86aa                	mv	a3,a0
   10974:	10c7f063          	bgeu	a5,a2,10a74 <memset+0x104>
   10978:	0076f713          	andi	a4,a3,7
   1097c:	cf19                	beqz	a4,1099a <memset+0x2a>
   1097e:	00000297          	auipc	t0,0x0
   10982:	00271313          	slli	t1,a4,0x2
   10986:	929a                	add	t0,t0,t1
   10988:	8306                	mv	t1,ra
   1098a:	162280e7          	jalr	354(t0) # 10ae0 <memset+0x170>
   1098e:	809a                	mv	ra,t1
   10990:	1761                	addi	a4,a4,-8 # ffffffffffffeff8 <__BSS_END__+0xfffffffffffe2be0>
   10992:	963a                	add	a2,a2,a4
   10994:	8e99                	sub	a3,a3,a4
   10996:	0cc7ff63          	bgeu	a5,a2,10a74 <memset+0x104>
   1099a:	e199                	bnez	a1,109a0 <memset+0x30>
   1099c:	a005                	j	109bc <memset+0x4c>
   1099e:	0001                	nop
   109a0:	0ff5f593          	zext.b	a1,a1
   109a4:	00859293          	slli	t0,a1,0x8
   109a8:	0055e5b3          	or	a1,a1,t0
   109ac:	01059293          	slli	t0,a1,0x10
   109b0:	0055e5b3          	or	a1,a1,t0
   109b4:	02059293          	slli	t0,a1,0x20
   109b8:	0055e5b3          	or	a1,a1,t0
   109bc:	ff867293          	andi	t0,a2,-8
   109c0:	00568333          	add	t1,a3,t0
   109c4:	0f82f293          	andi	t0,t0,248
   109c8:	02028063          	beqz	t0,109e8 <memset+0x78>
   109cc:	405002b3          	neg	t0,t0
   109d0:	10028293          	addi	t0,t0,256
   109d4:	405686b3          	sub	a3,a3,t0
   109d8:	00000397          	auipc	t2,0x0
   109dc:	0012d293          	srli	t0,t0,0x1
   109e0:	9396                	add	t2,t2,t0
   109e2:	01038067          	jr	16(t2) # 109e8 <memset+0x78>
   109e6:	0001                	nop
   109e8:	00b6b023          	sd	a1,0(a3)
   109ec:	00b6b423          	sd	a1,8(a3)
   109f0:	00b6b823          	sd	a1,16(a3)
   109f4:	00b6bc23          	sd	a1,24(a3)
   109f8:	02b6b023          	sd	a1,32(a3)
   109fc:	02b6b423          	sd	a1,40(a3)
   10a00:	02b6b823          	sd	a1,48(a3)
   10a04:	02b6bc23          	sd	a1,56(a3)
   10a08:	04b6b023          	sd	a1,64(a3)
   10a0c:	04b6b423          	sd	a1,72(a3)
   10a10:	04b6b823          	sd	a1,80(a3)
   10a14:	04b6bc23          	sd	a1,88(a3)
   10a18:	06b6b023          	sd	a1,96(a3)
   10a1c:	06b6b423          	sd	a1,104(a3)
   10a20:	06b6b823          	sd	a1,112(a3)
   10a24:	06b6bc23          	sd	a1,120(a3)
   10a28:	08b6b023          	sd	a1,128(a3)
   10a2c:	08b6b423          	sd	a1,136(a3)
   10a30:	08b6b823          	sd	a1,144(a3)
   10a34:	08b6bc23          	sd	a1,152(a3)
   10a38:	0ab6b023          	sd	a1,160(a3)
   10a3c:	0ab6b423          	sd	a1,168(a3)
   10a40:	0ab6b823          	sd	a1,176(a3)
   10a44:	0ab6bc23          	sd	a1,184(a3)
   10a48:	0cb6b023          	sd	a1,192(a3)
   10a4c:	0cb6b423          	sd	a1,200(a3)
   10a50:	0cb6b823          	sd	a1,208(a3)
   10a54:	0cb6bc23          	sd	a1,216(a3)
   10a58:	0eb6b023          	sd	a1,224(a3)
   10a5c:	0eb6b423          	sd	a1,232(a3)
   10a60:	0eb6b823          	sd	a1,240(a3)
   10a64:	0eb6bc23          	sd	a1,248(a3)
   10a68:	10068693          	addi	a3,a3,256
   10a6c:	f666eee3          	bltu	a3,t1,109e8 <memset+0x78>
   10a70:	8a1d                	andi	a2,a2,7
   10a72:	c659                	beqz	a2,10b00 <memset+0x190>
   10a74:	00000297          	auipc	t0,0x0
   10a78:	40c78633          	sub	a2,a5,a2
   10a7c:	060a                	slli	a2,a2,0x2
   10a7e:	92b2                	add	t0,t0,a2
   10a80:	01028067          	jr	16(t0) # 10a84 <memset+0x114>
   10a84:	00b68f23          	sb	a1,30(a3)
   10a88:	00b68ea3          	sb	a1,29(a3)
   10a8c:	00b68e23          	sb	a1,28(a3)
   10a90:	00b68da3          	sb	a1,27(a3)
   10a94:	00b68d23          	sb	a1,26(a3)
   10a98:	00b68ca3          	sb	a1,25(a3)
   10a9c:	00b68c23          	sb	a1,24(a3)
   10aa0:	00b68ba3          	sb	a1,23(a3)
   10aa4:	00b68b23          	sb	a1,22(a3)
   10aa8:	00b68aa3          	sb	a1,21(a3)
   10aac:	00b68a23          	sb	a1,20(a3)
   10ab0:	00b689a3          	sb	a1,19(a3)
   10ab4:	00b68923          	sb	a1,18(a3)
   10ab8:	00b688a3          	sb	a1,17(a3)
   10abc:	00b68823          	sb	a1,16(a3)
   10ac0:	00b687a3          	sb	a1,15(a3)
   10ac4:	00b68723          	sb	a1,14(a3)
   10ac8:	00b686a3          	sb	a1,13(a3)
   10acc:	00b68623          	sb	a1,12(a3)
   10ad0:	00b685a3          	sb	a1,11(a3)
   10ad4:	00b68523          	sb	a1,10(a3)
   10ad8:	00b684a3          	sb	a1,9(a3)
   10adc:	00b68423          	sb	a1,8(a3)
   10ae0:	00b683a3          	sb	a1,7(a3)
   10ae4:	00b68323          	sb	a1,6(a3)
   10ae8:	00b682a3          	sb	a1,5(a3)
   10aec:	00b68223          	sb	a1,4(a3)
   10af0:	00b681a3          	sb	a1,3(a3)
   10af4:	00b68123          	sb	a1,2(a3)
   10af8:	00b680a3          	sb	a1,1(a3)
   10afc:	00b68023          	sb	a1,0(a3)
   10b00:	8082                	ret

0000000000010b02 <strlen>:
   10b02:	00757793          	andi	a5,a0,7
   10b06:	872a                	mv	a4,a0
   10b08:	efb1                	bnez	a5,10b64 <strlen+0x62>
   10b0a:	7f7f87b7          	lui	a5,0x7f7f8
   10b0e:	f7f78793          	addi	a5,a5,-129 # 7f7f7f7f <__BSS_END__+0x7f7dbb67>
   10b12:	02079693          	slli	a3,a5,0x20
   10b16:	96be                	add	a3,a3,a5
   10b18:	55fd                	li	a1,-1
   10b1a:	6310                	ld	a2,0(a4)
   10b1c:	0721                	addi	a4,a4,8
   10b1e:	00d677b3          	and	a5,a2,a3
   10b22:	97b6                	add	a5,a5,a3
   10b24:	8fd1                	or	a5,a5,a2
   10b26:	8fd5                	or	a5,a5,a3
   10b28:	feb789e3          	beq	a5,a1,10b1a <strlen+0x18>
   10b2c:	ff874783          	lbu	a5,-8(a4)
   10b30:	40a706b3          	sub	a3,a4,a0
   10b34:	c7a9                	beqz	a5,10b7e <strlen+0x7c>
   10b36:	ff974783          	lbu	a5,-7(a4)
   10b3a:	cf9d                	beqz	a5,10b78 <strlen+0x76>
   10b3c:	ffa74783          	lbu	a5,-6(a4)
   10b40:	c7a9                	beqz	a5,10b8a <strlen+0x88>
   10b42:	ffb74783          	lbu	a5,-5(a4)
   10b46:	cf9d                	beqz	a5,10b84 <strlen+0x82>
   10b48:	ffc74783          	lbu	a5,-4(a4)
   10b4c:	c3b1                	beqz	a5,10b90 <strlen+0x8e>
   10b4e:	ffd74783          	lbu	a5,-3(a4)
   10b52:	c3b1                	beqz	a5,10b96 <strlen+0x94>
   10b54:	ffe74783          	lbu	a5,-2(a4)
   10b58:	00f03533          	snez	a0,a5
   10b5c:	9536                	add	a0,a0,a3
   10b5e:	1579                	addi	a0,a0,-2
   10b60:	8082                	ret
   10b62:	d6c5                	beqz	a3,10b0a <strlen+0x8>
   10b64:	00074783          	lbu	a5,0(a4)
   10b68:	0705                	addi	a4,a4,1
   10b6a:	00777693          	andi	a3,a4,7
   10b6e:	fbf5                	bnez	a5,10b62 <strlen+0x60>
   10b70:	8f09                	sub	a4,a4,a0
   10b72:	fff70513          	addi	a0,a4,-1
   10b76:	8082                	ret
   10b78:	ff968513          	addi	a0,a3,-7
   10b7c:	8082                	ret
   10b7e:	ff868513          	addi	a0,a3,-8
   10b82:	8082                	ret
   10b84:	ffb68513          	addi	a0,a3,-5
   10b88:	8082                	ret
   10b8a:	ffa68513          	addi	a0,a3,-6
   10b8e:	8082                	ret
   10b90:	ffc68513          	addi	a0,a3,-4
   10b94:	8082                	ret
   10b96:	ffd68513          	addi	a0,a3,-3
   10b9a:	8082                	ret

0000000000010b9c <__call_exitprocs>:
   10b9c:	715d                	addi	sp,sp,-80
   10b9e:	f052                	sd	s4,32(sp)
   10ba0:	f84a                	sd	s2,48(sp)
   10ba2:	2201b903          	ld	s2,544(gp) # 1be38 <__atexit>
   10ba6:	e486                	sd	ra,72(sp)
   10ba8:	06090e63          	beqz	s2,10c24 <__call_exitprocs+0x88>
   10bac:	f44e                	sd	s3,40(sp)
   10bae:	ec56                	sd	s5,24(sp)
   10bb0:	e85a                	sd	s6,16(sp)
   10bb2:	e45e                	sd	s7,8(sp)
   10bb4:	e0a2                	sd	s0,64(sp)
   10bb6:	fc26                	sd	s1,56(sp)
   10bb8:	e062                	sd	s8,0(sp)
   10bba:	8b2a                	mv	s6,a0
   10bbc:	8bae                	mv	s7,a1
   10bbe:	59fd                	li	s3,-1
   10bc0:	4a85                	li	s5,1
   10bc2:	00892403          	lw	s0,8(s2)
   10bc6:	347d                	addiw	s0,s0,-1
   10bc8:	04044763          	bltz	s0,10c16 <__call_exitprocs+0x7a>
   10bcc:	01090493          	addi	s1,s2,16
   10bd0:	00341793          	slli	a5,s0,0x3
   10bd4:	94be                	add	s1,s1,a5
   10bd6:	040b9c63          	bnez	s7,10c2e <__call_exitprocs+0x92>
   10bda:	00892783          	lw	a5,8(s2)
   10bde:	6094                	ld	a3,0(s1)
   10be0:	37fd                	addiw	a5,a5,-1
   10be2:	08878863          	beq	a5,s0,10c72 <__call_exitprocs+0xd6>
   10be6:	0004b023          	sd	zero,0(s1)
   10bea:	c295                	beqz	a3,10c0e <__call_exitprocs+0x72>
   10bec:	31092783          	lw	a5,784(s2)
   10bf0:	008a973b          	sllw	a4,s5,s0
   10bf4:	00892c03          	lw	s8,8(s2)
   10bf8:	8ff9                	and	a5,a5,a4
   10bfa:	ebb9                	bnez	a5,10c50 <__call_exitprocs+0xb4>
   10bfc:	9682                	jalr	a3
   10bfe:	00892703          	lw	a4,8(s2)
   10c02:	2201b783          	ld	a5,544(gp) # 1be38 <__atexit>
   10c06:	07871363          	bne	a4,s8,10c6c <__call_exitprocs+0xd0>
   10c0a:	07279163          	bne	a5,s2,10c6c <__call_exitprocs+0xd0>
   10c0e:	347d                	addiw	s0,s0,-1
   10c10:	14e1                	addi	s1,s1,-8
   10c12:	fd3412e3          	bne	s0,s3,10bd6 <__call_exitprocs+0x3a>
   10c16:	6406                	ld	s0,64(sp)
   10c18:	74e2                	ld	s1,56(sp)
   10c1a:	79a2                	ld	s3,40(sp)
   10c1c:	6ae2                	ld	s5,24(sp)
   10c1e:	6b42                	ld	s6,16(sp)
   10c20:	6ba2                	ld	s7,8(sp)
   10c22:	6c02                	ld	s8,0(sp)
   10c24:	60a6                	ld	ra,72(sp)
   10c26:	7942                	ld	s2,48(sp)
   10c28:	7a02                	ld	s4,32(sp)
   10c2a:	6161                	addi	sp,sp,80
   10c2c:	8082                	ret
   10c2e:	2004b783          	ld	a5,512(s1)
   10c32:	fff4071b          	addiw	a4,s0,-1
   10c36:	fafb82e3          	beq	s7,a5,10bda <__call_exitprocs+0x3e>
   10c3a:	3479                	addiw	s0,s0,-2
   10c3c:	fd370de3          	beq	a4,s3,10c16 <__call_exitprocs+0x7a>
   10c40:	1f84b783          	ld	a5,504(s1)
   10c44:	03778a63          	beq	a5,s7,10c78 <__call_exitprocs+0xdc>
   10c48:	14c1                	addi	s1,s1,-16
   10c4a:	ff3412e3          	bne	s0,s3,10c2e <__call_exitprocs+0x92>
   10c4e:	b7e1                	j	10c16 <__call_exitprocs+0x7a>
   10c50:	31492783          	lw	a5,788(s2)
   10c54:	1004b583          	ld	a1,256(s1)
   10c58:	8f7d                	and	a4,a4,a5
   10c5a:	e315                	bnez	a4,10c7e <__call_exitprocs+0xe2>
   10c5c:	855a                	mv	a0,s6
   10c5e:	9682                	jalr	a3
   10c60:	00892703          	lw	a4,8(s2)
   10c64:	2201b783          	ld	a5,544(gp) # 1be38 <__atexit>
   10c68:	fb8701e3          	beq	a4,s8,10c0a <__call_exitprocs+0x6e>
   10c6c:	d7cd                	beqz	a5,10c16 <__call_exitprocs+0x7a>
   10c6e:	893e                	mv	s2,a5
   10c70:	bf89                	j	10bc2 <__call_exitprocs+0x26>
   10c72:	00892423          	sw	s0,8(s2)
   10c76:	bf95                	j	10bea <__call_exitprocs+0x4e>
   10c78:	14e1                	addi	s1,s1,-8
   10c7a:	843a                	mv	s0,a4
   10c7c:	bfb9                	j	10bda <__call_exitprocs+0x3e>
   10c7e:	852e                	mv	a0,a1
   10c80:	9682                	jalr	a3
   10c82:	bfb5                	j	10bfe <__call_exitprocs+0x62>

0000000000010c84 <atexit>:
   10c84:	85aa                	mv	a1,a0
   10c86:	4681                	li	a3,0
   10c88:	4601                	li	a2,0
   10c8a:	4501                	li	a0,0
   10c8c:	2670306f          	j	146f2 <__register_exitproc>

0000000000010c90 <_malloc_trim_r>:
   10c90:	7179                	addi	sp,sp,-48
   10c92:	e84a                	sd	s2,16(sp)
   10c94:	696d                	lui	s2,0x1b
   10c96:	f022                	sd	s0,32(sp)
   10c98:	ec26                	sd	s1,24(sp)
   10c9a:	e44e                	sd	s3,8(sp)
   10c9c:	842e                	mv	s0,a1
   10c9e:	f406                	sd	ra,40(sp)
   10ca0:	89aa                	mv	s3,a0
   10ca2:	3e090913          	addi	s2,s2,992 # 1b3e0 <__malloc_av_>
   10ca6:	133000ef          	jal	115d8 <__malloc_lock>
   10caa:	01093783          	ld	a5,16(s2)
   10cae:	6705                	lui	a4,0x1
   10cb0:	6784                	ld	s1,8(a5)
   10cb2:	98f1                	andi	s1,s1,-4
   10cb4:	7e048793          	addi	a5,s1,2016
   10cb8:	7ff78793          	addi	a5,a5,2047
   10cbc:	40878433          	sub	s0,a5,s0
   10cc0:	8031                	srli	s0,s0,0xc
   10cc2:	147d                	addi	s0,s0,-1
   10cc4:	0432                	slli	s0,s0,0xc
   10cc6:	00e44b63          	blt	s0,a4,10cdc <_malloc_trim_r+0x4c>
   10cca:	4581                	li	a1,0
   10ccc:	854e                	mv	a0,s3
   10cce:	342030ef          	jal	14010 <_sbrk_r>
   10cd2:	01093783          	ld	a5,16(s2)
   10cd6:	97a6                	add	a5,a5,s1
   10cd8:	00f50d63          	beq	a0,a5,10cf2 <_malloc_trim_r+0x62>
   10cdc:	854e                	mv	a0,s3
   10cde:	0fd000ef          	jal	115da <__malloc_unlock>
   10ce2:	70a2                	ld	ra,40(sp)
   10ce4:	7402                	ld	s0,32(sp)
   10ce6:	64e2                	ld	s1,24(sp)
   10ce8:	6942                	ld	s2,16(sp)
   10cea:	69a2                	ld	s3,8(sp)
   10cec:	4501                	li	a0,0
   10cee:	6145                	addi	sp,sp,48
   10cf0:	8082                	ret
   10cf2:	408005b3          	neg	a1,s0
   10cf6:	854e                	mv	a0,s3
   10cf8:	318030ef          	jal	14010 <_sbrk_r>
   10cfc:	57fd                	li	a5,-1
   10cfe:	02f50863          	beq	a0,a5,10d2e <_malloc_trim_r+0x9e>
   10d02:	01093683          	ld	a3,16(s2)
   10d06:	4981b783          	ld	a5,1176(gp) # 1c0b0 <__malloc_current_mallinfo>
   10d0a:	8c81                	sub	s1,s1,s0
   10d0c:	0014e493          	ori	s1,s1,1
   10d10:	854e                	mv	a0,s3
   10d12:	8f81                	sub	a5,a5,s0
   10d14:	e684                	sd	s1,8(a3)
   10d16:	48f1bc23          	sd	a5,1176(gp) # 1c0b0 <__malloc_current_mallinfo>
   10d1a:	0c1000ef          	jal	115da <__malloc_unlock>
   10d1e:	70a2                	ld	ra,40(sp)
   10d20:	7402                	ld	s0,32(sp)
   10d22:	64e2                	ld	s1,24(sp)
   10d24:	6942                	ld	s2,16(sp)
   10d26:	69a2                	ld	s3,8(sp)
   10d28:	4505                	li	a0,1
   10d2a:	6145                	addi	sp,sp,48
   10d2c:	8082                	ret
   10d2e:	4581                	li	a1,0
   10d30:	854e                	mv	a0,s3
   10d32:	2de030ef          	jal	14010 <_sbrk_r>
   10d36:	01093703          	ld	a4,16(s2)
   10d3a:	46fd                	li	a3,31
   10d3c:	40e507b3          	sub	a5,a0,a4
   10d40:	f8f6dee3          	bge	a3,a5,10cdc <_malloc_trim_r+0x4c>
   10d44:	2001b603          	ld	a2,512(gp) # 1be18 <__malloc_sbrk_base>
   10d48:	0017e793          	ori	a5,a5,1
   10d4c:	8d11                	sub	a0,a0,a2
   10d4e:	e71c                	sd	a5,8(a4)
   10d50:	48a1bc23          	sd	a0,1176(gp) # 1c0b0 <__malloc_current_mallinfo>
   10d54:	b761                	j	10cdc <_malloc_trim_r+0x4c>

0000000000010d56 <_free_r>:
   10d56:	c1e5                	beqz	a1,10e36 <_free_r+0xe0>
   10d58:	1101                	addi	sp,sp,-32
   10d5a:	e822                	sd	s0,16(sp)
   10d5c:	e42e                	sd	a1,8(sp)
   10d5e:	842a                	mv	s0,a0
   10d60:	ec06                	sd	ra,24(sp)
   10d62:	077000ef          	jal	115d8 <__malloc_lock>
   10d66:	65a2                	ld	a1,8(sp)
   10d68:	686d                	lui	a6,0x1b
   10d6a:	3e080813          	addi	a6,a6,992 # 1b3e0 <__malloc_av_>
   10d6e:	ff85b503          	ld	a0,-8(a1)
   10d72:	ff058713          	addi	a4,a1,-16
   10d76:	01083883          	ld	a7,16(a6)
   10d7a:	ffe57793          	andi	a5,a0,-2
   10d7e:	00f70633          	add	a2,a4,a5
   10d82:	6614                	ld	a3,8(a2)
   10d84:	00157313          	andi	t1,a0,1
   10d88:	9af1                	andi	a3,a3,-4
   10d8a:	12c88263          	beq	a7,a2,10eae <_free_r+0x158>
   10d8e:	e614                	sd	a3,8(a2)
   10d90:	00d608b3          	add	a7,a2,a3
   10d94:	0088b883          	ld	a7,8(a7)
   10d98:	0018f893          	andi	a7,a7,1
   10d9c:	06031963          	bnez	t1,10e0e <_free_r+0xb8>
   10da0:	ff05b303          	ld	t1,-16(a1)
   10da4:	65ed                	lui	a1,0x1b
   10da6:	3f058593          	addi	a1,a1,1008 # 1b3f0 <__malloc_av_+0x10>
   10daa:	40670733          	sub	a4,a4,t1
   10dae:	6b08                	ld	a0,16(a4)
   10db0:	979a                	add	a5,a5,t1
   10db2:	0eb50163          	beq	a0,a1,10e94 <_free_r+0x13e>
   10db6:	01873303          	ld	t1,24(a4) # 1018 <exit-0xf108>
   10dba:	00653c23          	sd	t1,24(a0)
   10dbe:	00a33823          	sd	a0,16(t1)
   10dc2:	12088063          	beqz	a7,10ee2 <_free_r+0x18c>
   10dc6:	0017e693          	ori	a3,a5,1
   10dca:	e714                	sd	a3,8(a4)
   10dcc:	e21c                	sd	a5,0(a2)
   10dce:	1ff00693          	li	a3,511
   10dd2:	06f6ec63          	bltu	a3,a5,10e4a <_free_r+0xf4>
   10dd6:	838d                	srli	a5,a5,0x3
   10dd8:	00179693          	slli	a3,a5,0x1
   10ddc:	2689                	addiw	a3,a3,2
   10dde:	068e                	slli	a3,a3,0x3
   10de0:	00883503          	ld	a0,8(a6)
   10de4:	96c2                	add	a3,a3,a6
   10de6:	628c                	ld	a1,0(a3)
   10de8:	4027d61b          	sraiw	a2,a5,0x2
   10dec:	4785                	li	a5,1
   10dee:	00c797b3          	sll	a5,a5,a2
   10df2:	8fc9                	or	a5,a5,a0
   10df4:	ff068613          	addi	a2,a3,-16
   10df8:	eb0c                	sd	a1,16(a4)
   10dfa:	ef10                	sd	a2,24(a4)
   10dfc:	00f83423          	sd	a5,8(a6)
   10e00:	e298                	sd	a4,0(a3)
   10e02:	ed98                	sd	a4,24(a1)
   10e04:	8522                	mv	a0,s0
   10e06:	6442                	ld	s0,16(sp)
   10e08:	60e2                	ld	ra,24(sp)
   10e0a:	6105                	addi	sp,sp,32
   10e0c:	a7f9                	j	115da <__malloc_unlock>
   10e0e:	02089563          	bnez	a7,10e38 <_free_r+0xe2>
   10e12:	65ed                	lui	a1,0x1b
   10e14:	97b6                	add	a5,a5,a3
   10e16:	3f058593          	addi	a1,a1,1008 # 1b3f0 <__malloc_av_+0x10>
   10e1a:	6a14                	ld	a3,16(a2)
   10e1c:	0017e893          	ori	a7,a5,1
   10e20:	00f70533          	add	a0,a4,a5
   10e24:	0eb68f63          	beq	a3,a1,10f22 <_free_r+0x1cc>
   10e28:	6e10                	ld	a2,24(a2)
   10e2a:	ee90                	sd	a2,24(a3)
   10e2c:	ea14                	sd	a3,16(a2)
   10e2e:	01173423          	sd	a7,8(a4)
   10e32:	e11c                	sd	a5,0(a0)
   10e34:	bf69                	j	10dce <_free_r+0x78>
   10e36:	8082                	ret
   10e38:	00156513          	ori	a0,a0,1
   10e3c:	fea5bc23          	sd	a0,-8(a1)
   10e40:	e21c                	sd	a5,0(a2)
   10e42:	1ff00693          	li	a3,511
   10e46:	f8f6f8e3          	bgeu	a3,a5,10dd6 <_free_r+0x80>
   10e4a:	0097d693          	srli	a3,a5,0x9
   10e4e:	4611                	li	a2,4
   10e50:	08d66b63          	bltu	a2,a3,10ee6 <_free_r+0x190>
   10e54:	0067d693          	srli	a3,a5,0x6
   10e58:	00169593          	slli	a1,a3,0x1
   10e5c:	0725859b          	addiw	a1,a1,114
   10e60:	058e                	slli	a1,a1,0x3
   10e62:	0386861b          	addiw	a2,a3,56
   10e66:	95c2                	add	a1,a1,a6
   10e68:	6194                	ld	a3,0(a1)
   10e6a:	15c1                	addi	a1,a1,-16
   10e6c:	00d59663          	bne	a1,a3,10e78 <_free_r+0x122>
   10e70:	a0d9                	j	10f36 <_free_r+0x1e0>
   10e72:	6a94                	ld	a3,16(a3)
   10e74:	00d58663          	beq	a1,a3,10e80 <_free_r+0x12a>
   10e78:	6690                	ld	a2,8(a3)
   10e7a:	9a71                	andi	a2,a2,-4
   10e7c:	fec7ebe3          	bltu	a5,a2,10e72 <_free_r+0x11c>
   10e80:	6e8c                	ld	a1,24(a3)
   10e82:	ef0c                	sd	a1,24(a4)
   10e84:	eb14                	sd	a3,16(a4)
   10e86:	8522                	mv	a0,s0
   10e88:	6442                	ld	s0,16(sp)
   10e8a:	60e2                	ld	ra,24(sp)
   10e8c:	e998                	sd	a4,16(a1)
   10e8e:	ee98                	sd	a4,24(a3)
   10e90:	6105                	addi	sp,sp,32
   10e92:	a7a1                	j	115da <__malloc_unlock>
   10e94:	06089a63          	bnez	a7,10f08 <_free_r+0x1b2>
   10e98:	6e0c                	ld	a1,24(a2)
   10e9a:	6a10                	ld	a2,16(a2)
   10e9c:	96be                	add	a3,a3,a5
   10e9e:	0016e793          	ori	a5,a3,1
   10ea2:	ee0c                	sd	a1,24(a2)
   10ea4:	e990                	sd	a2,16(a1)
   10ea6:	e71c                	sd	a5,8(a4)
   10ea8:	9736                	add	a4,a4,a3
   10eaa:	e314                	sd	a3,0(a4)
   10eac:	bfa1                	j	10e04 <_free_r+0xae>
   10eae:	96be                	add	a3,a3,a5
   10eb0:	00031a63          	bnez	t1,10ec4 <_free_r+0x16e>
   10eb4:	ff05b783          	ld	a5,-16(a1)
   10eb8:	8f1d                	sub	a4,a4,a5
   10eba:	6b10                	ld	a2,16(a4)
   10ebc:	96be                	add	a3,a3,a5
   10ebe:	6f1c                	ld	a5,24(a4)
   10ec0:	ee1c                	sd	a5,24(a2)
   10ec2:	eb90                	sd	a2,16(a5)
   10ec4:	0016e613          	ori	a2,a3,1
   10ec8:	2081b783          	ld	a5,520(gp) # 1be20 <__malloc_trim_threshold>
   10ecc:	e710                	sd	a2,8(a4)
   10ece:	00e83823          	sd	a4,16(a6)
   10ed2:	f2f6e9e3          	bltu	a3,a5,10e04 <_free_r+0xae>
   10ed6:	2381b583          	ld	a1,568(gp) # 1be50 <__malloc_top_pad>
   10eda:	8522                	mv	a0,s0
   10edc:	db5ff0ef          	jal	10c90 <_malloc_trim_r>
   10ee0:	b715                	j	10e04 <_free_r+0xae>
   10ee2:	97b6                	add	a5,a5,a3
   10ee4:	bf1d                	j	10e1a <_free_r+0xc4>
   10ee6:	4651                	li	a2,20
   10ee8:	02d67563          	bgeu	a2,a3,10f12 <_free_r+0x1bc>
   10eec:	05400613          	li	a2,84
   10ef0:	04d66e63          	bltu	a2,a3,10f4c <_free_r+0x1f6>
   10ef4:	00c7d693          	srli	a3,a5,0xc
   10ef8:	00169593          	slli	a1,a3,0x1
   10efc:	0de5859b          	addiw	a1,a1,222
   10f00:	058e                	slli	a1,a1,0x3
   10f02:	06e6861b          	addiw	a2,a3,110
   10f06:	b785                	j	10e66 <_free_r+0x110>
   10f08:	0017e693          	ori	a3,a5,1
   10f0c:	e714                	sd	a3,8(a4)
   10f0e:	e21c                	sd	a5,0(a2)
   10f10:	bdd5                	j	10e04 <_free_r+0xae>
   10f12:	00169593          	slli	a1,a3,0x1
   10f16:	0b85859b          	addiw	a1,a1,184
   10f1a:	058e                	slli	a1,a1,0x3
   10f1c:	05b6861b          	addiw	a2,a3,91
   10f20:	b799                	j	10e66 <_free_r+0x110>
   10f22:	02e83423          	sd	a4,40(a6)
   10f26:	02e83023          	sd	a4,32(a6)
   10f2a:	ef0c                	sd	a1,24(a4)
   10f2c:	eb0c                	sd	a1,16(a4)
   10f2e:	01173423          	sd	a7,8(a4)
   10f32:	e11c                	sd	a5,0(a0)
   10f34:	bdc1                	j	10e04 <_free_r+0xae>
   10f36:	00883503          	ld	a0,8(a6)
   10f3a:	4026561b          	sraiw	a2,a2,0x2
   10f3e:	4785                	li	a5,1
   10f40:	00c797b3          	sll	a5,a5,a2
   10f44:	8fc9                	or	a5,a5,a0
   10f46:	00f83423          	sd	a5,8(a6)
   10f4a:	bf25                	j	10e82 <_free_r+0x12c>
   10f4c:	15400613          	li	a2,340
   10f50:	00d66c63          	bltu	a2,a3,10f68 <_free_r+0x212>
   10f54:	00f7d693          	srli	a3,a5,0xf
   10f58:	00169593          	slli	a1,a3,0x1
   10f5c:	0f05859b          	addiw	a1,a1,240
   10f60:	058e                	slli	a1,a1,0x3
   10f62:	0776861b          	addiw	a2,a3,119
   10f66:	b701                	j	10e66 <_free_r+0x110>
   10f68:	55400513          	li	a0,1364
   10f6c:	7f000593          	li	a1,2032
   10f70:	07e00613          	li	a2,126
   10f74:	eed569e3          	bltu	a0,a3,10e66 <_free_r+0x110>
   10f78:	0127d693          	srli	a3,a5,0x12
   10f7c:	00169593          	slli	a1,a3,0x1
   10f80:	0fa5859b          	addiw	a1,a1,250
   10f84:	058e                	slli	a1,a1,0x3
   10f86:	07c6861b          	addiw	a2,a3,124
   10f8a:	bdf1                	j	10e66 <_free_r+0x110>

0000000000010f8c <_malloc_r>:
   10f8c:	711d                	addi	sp,sp,-96
   10f8e:	e8a2                	sd	s0,80(sp)
   10f90:	ec86                	sd	ra,88(sp)
   10f92:	01758793          	addi	a5,a1,23
   10f96:	02e00713          	li	a4,46
   10f9a:	842a                	mv	s0,a0
   10f9c:	04f76c63          	bltu	a4,a5,10ff4 <_malloc_r+0x68>
   10fa0:	02000693          	li	a3,32
   10fa4:	18b6ea63          	bltu	a3,a1,11138 <_malloc_r+0x1ac>
   10fa8:	630000ef          	jal	115d8 <__malloc_lock>
   10fac:	02000693          	li	a3,32
   10fb0:	05000713          	li	a4,80
   10fb4:	4891                	li	a7,4
   10fb6:	686d                	lui	a6,0x1b
   10fb8:	3e080813          	addi	a6,a6,992 # 1b3e0 <__malloc_av_>
   10fbc:	9742                	add	a4,a4,a6
   10fbe:	671c                	ld	a5,8(a4)
   10fc0:	ff070613          	addi	a2,a4,-16
   10fc4:	34c78063          	beq	a5,a2,11304 <_malloc_r+0x378>
   10fc8:	6798                	ld	a4,8(a5)
   10fca:	6f90                	ld	a2,24(a5)
   10fcc:	6b8c                	ld	a1,16(a5)
   10fce:	9b71                	andi	a4,a4,-4
   10fd0:	973e                	add	a4,a4,a5
   10fd2:	6714                	ld	a3,8(a4)
   10fd4:	ed90                	sd	a2,24(a1)
   10fd6:	e43e                	sd	a5,8(sp)
   10fd8:	ea0c                	sd	a1,16(a2)
   10fda:	0016e693          	ori	a3,a3,1
   10fde:	8522                	mv	a0,s0
   10fe0:	e714                	sd	a3,8(a4)
   10fe2:	5f8000ef          	jal	115da <__malloc_unlock>
   10fe6:	67a2                	ld	a5,8(sp)
   10fe8:	60e6                	ld	ra,88(sp)
   10fea:	6446                	ld	s0,80(sp)
   10fec:	01078513          	addi	a0,a5,16
   10ff0:	6125                	addi	sp,sp,96
   10ff2:	8082                	ret
   10ff4:	ff07f693          	andi	a3,a5,-16
   10ff8:	00b6b5b3          	sltu	a1,a3,a1
   10ffc:	83fd                	srli	a5,a5,0x1f
   10ffe:	8fcd                	or	a5,a5,a1
   11000:	12079c63          	bnez	a5,11138 <_malloc_r+0x1ac>
   11004:	e436                	sd	a3,8(sp)
   11006:	5d2000ef          	jal	115d8 <__malloc_lock>
   1100a:	66a2                	ld	a3,8(sp)
   1100c:	1f700793          	li	a5,503
   11010:	5ad7fd63          	bgeu	a5,a3,115ca <_malloc_r+0x63e>
   11014:	0096d893          	srli	a7,a3,0x9
   11018:	4791                	li	a5,4
   1101a:	1317f663          	bgeu	a5,a7,11146 <_malloc_r+0x1ba>
   1101e:	47d1                	li	a5,20
   11020:	3317e963          	bltu	a5,a7,11352 <_malloc_r+0x3c6>
   11024:	05c88e1b          	addiw	t3,a7,92
   11028:	001e151b          	slliw	a0,t3,0x1
   1102c:	05b8889b          	addiw	a7,a7,91
   11030:	050e                	slli	a0,a0,0x3
   11032:	686d                	lui	a6,0x1b
   11034:	3e080813          	addi	a6,a6,992 # 1b3e0 <__malloc_av_>
   11038:	9542                	add	a0,a0,a6
   1103a:	651c                	ld	a5,8(a0)
   1103c:	1541                	addi	a0,a0,-16
   1103e:	28f50e63          	beq	a0,a5,112da <_malloc_r+0x34e>
   11042:	437d                	li	t1,31
   11044:	a039                	j	11052 <_malloc_r+0xc6>
   11046:	6f8c                	ld	a1,24(a5)
   11048:	28065b63          	bgez	a2,112de <_malloc_r+0x352>
   1104c:	28b50763          	beq	a0,a1,112da <_malloc_r+0x34e>
   11050:	87ae                	mv	a5,a1
   11052:	6798                	ld	a4,8(a5)
   11054:	9b71                	andi	a4,a4,-4
   11056:	40d70633          	sub	a2,a4,a3
   1105a:	fec356e3          	bge	t1,a2,11046 <_malloc_r+0xba>
   1105e:	02083783          	ld	a5,32(a6)
   11062:	6e6d                	lui	t3,0x1b
   11064:	3f0e0e13          	addi	t3,t3,1008 # 1b3f0 <__malloc_av_+0x10>
   11068:	27c78663          	beq	a5,t3,112d4 <_malloc_r+0x348>
   1106c:	6788                	ld	a0,8(a5)
   1106e:	467d                	li	a2,31
   11070:	9971                	andi	a0,a0,-4
   11072:	40d50733          	sub	a4,a0,a3
   11076:	36e64363          	blt	a2,a4,113dc <_malloc_r+0x450>
   1107a:	03c83423          	sd	t3,40(a6)
   1107e:	03c83023          	sd	t3,32(a6)
   11082:	32075f63          	bgez	a4,113c0 <_malloc_r+0x434>
   11086:	1ff00713          	li	a4,511
   1108a:	00883303          	ld	t1,8(a6)
   1108e:	28a76063          	bltu	a4,a0,1130e <_malloc_r+0x382>
   11092:	810d                	srli	a0,a0,0x3
   11094:	00151713          	slli	a4,a0,0x1
   11098:	2709                	addiw	a4,a4,2
   1109a:	070e                	slli	a4,a4,0x3
   1109c:	9742                	add	a4,a4,a6
   1109e:	630c                	ld	a1,0(a4)
   110a0:	4025551b          	sraiw	a0,a0,0x2
   110a4:	4605                	li	a2,1
   110a6:	00a61633          	sll	a2,a2,a0
   110aa:	00c36333          	or	t1,t1,a2
   110ae:	ff070613          	addi	a2,a4,-16
   110b2:	eb8c                	sd	a1,16(a5)
   110b4:	ef90                	sd	a2,24(a5)
   110b6:	00683423          	sd	t1,8(a6)
   110ba:	e31c                	sd	a5,0(a4)
   110bc:	ed9c                	sd	a5,24(a1)
   110be:	4028d79b          	sraiw	a5,a7,0x2
   110c2:	4505                	li	a0,1
   110c4:	00f51533          	sll	a0,a0,a5
   110c8:	08a36963          	bltu	t1,a0,1115a <_malloc_r+0x1ce>
   110cc:	006577b3          	and	a5,a0,t1
   110d0:	ef89                	bnez	a5,110ea <_malloc_r+0x15e>
   110d2:	0506                	slli	a0,a0,0x1
   110d4:	ffc8f893          	andi	a7,a7,-4
   110d8:	006577b3          	and	a5,a0,t1
   110dc:	2891                	addiw	a7,a7,4
   110de:	e791                	bnez	a5,110ea <_malloc_r+0x15e>
   110e0:	0506                	slli	a0,a0,0x1
   110e2:	006577b3          	and	a5,a0,t1
   110e6:	2891                	addiw	a7,a7,4
   110e8:	dfe5                	beqz	a5,110e0 <_malloc_r+0x154>
   110ea:	4efd                	li	t4,31
   110ec:	00189f13          	slli	t5,a7,0x1
   110f0:	2f09                	addiw	t5,t5,2
   110f2:	1f79                	addi	t5,t5,-2
   110f4:	0f0e                	slli	t5,t5,0x3
   110f6:	9f42                	add	t5,t5,a6
   110f8:	837a                	mv	t1,t5
   110fa:	01833703          	ld	a4,24(t1)
   110fe:	8fc6                	mv	t6,a7
   11100:	26e30b63          	beq	t1,a4,11376 <_malloc_r+0x3ea>
   11104:	6710                	ld	a2,8(a4)
   11106:	87ba                	mv	a5,a4
   11108:	6f18                	ld	a4,24(a4)
   1110a:	9a71                	andi	a2,a2,-4
   1110c:	40d605b3          	sub	a1,a2,a3
   11110:	26becb63          	blt	t4,a1,11386 <_malloc_r+0x3fa>
   11114:	fe05c6e3          	bltz	a1,11100 <_malloc_r+0x174>
   11118:	963e                	add	a2,a2,a5
   1111a:	6614                	ld	a3,8(a2)
   1111c:	6b8c                	ld	a1,16(a5)
   1111e:	8522                	mv	a0,s0
   11120:	0016e693          	ori	a3,a3,1
   11124:	e614                	sd	a3,8(a2)
   11126:	ed98                	sd	a4,24(a1)
   11128:	eb0c                	sd	a1,16(a4)
   1112a:	e43e                	sd	a5,8(sp)
   1112c:	4ae000ef          	jal	115da <__malloc_unlock>
   11130:	67a2                	ld	a5,8(sp)
   11132:	01078513          	addi	a0,a5,16
   11136:	a021                	j	1113e <_malloc_r+0x1b2>
   11138:	47b1                	li	a5,12
   1113a:	c01c                	sw	a5,0(s0)
   1113c:	4501                	li	a0,0
   1113e:	60e6                	ld	ra,88(sp)
   11140:	6446                	ld	s0,80(sp)
   11142:	6125                	addi	sp,sp,96
   11144:	8082                	ret
   11146:	0066d893          	srli	a7,a3,0x6
   1114a:	03988e1b          	addiw	t3,a7,57
   1114e:	001e151b          	slliw	a0,t3,0x1
   11152:	0388889b          	addiw	a7,a7,56
   11156:	050e                	slli	a0,a0,0x3
   11158:	bde9                	j	11032 <_malloc_r+0xa6>
   1115a:	01083783          	ld	a5,16(a6)
   1115e:	6790                	ld	a2,8(a5)
   11160:	9a71                	andi	a2,a2,-4
   11162:	40d60733          	sub	a4,a2,a3
   11166:	02072513          	slti	a0,a4,32
   1116a:	00d635b3          	sltu	a1,a2,a3
   1116e:	8dc9                	or	a1,a1,a0
   11170:	12058e63          	beqz	a1,112ac <_malloc_r+0x320>
   11174:	2381b883          	ld	a7,568(gp) # 1be50 <__malloc_top_pad>
   11178:	2001b583          	ld	a1,512(gp) # 1be18 <__malloc_sbrk_base>
   1117c:	577d                	li	a4,-1
   1117e:	98b6                	add	a7,a7,a3
   11180:	30e58c63          	beq	a1,a4,11498 <_malloc_r+0x50c>
   11184:	6705                	lui	a4,0x1
   11186:	077d                	addi	a4,a4,31 # 101f <exit-0xf101>
   11188:	98ba                	add	a7,a7,a4
   1118a:	777d                	lui	a4,0xfffff
   1118c:	00e8f8b3          	and	a7,a7,a4
   11190:	85c6                	mv	a1,a7
   11192:	8522                	mv	a0,s0
   11194:	e842                	sd	a6,16(sp)
   11196:	e436                	sd	a3,8(sp)
   11198:	f43e                	sd	a5,40(sp)
   1119a:	f032                	sd	a2,32(sp)
   1119c:	ec46                	sd	a7,24(sp)
   1119e:	673020ef          	jal	14010 <_sbrk_r>
   111a2:	577d                	li	a4,-1
   111a4:	66a2                	ld	a3,8(sp)
   111a6:	6842                	ld	a6,16(sp)
   111a8:	832a                	mv	t1,a0
   111aa:	0ee50463          	beq	a0,a4,11292 <_malloc_r+0x306>
   111ae:	7602                	ld	a2,32(sp)
   111b0:	77a2                	ld	a5,40(sp)
   111b2:	68e2                	ld	a7,24(sp)
   111b4:	00c785b3          	add	a1,a5,a2
   111b8:	26b56663          	bltu	a0,a1,11424 <_malloc_r+0x498>
   111bc:	49818e93          	addi	t4,gp,1176 # 1c0b0 <__malloc_current_mallinfo>
   111c0:	000eb703          	ld	a4,0(t4)
   111c4:	9746                	add	a4,a4,a7
   111c6:	00eeb023          	sd	a4,0(t4)
   111ca:	36a58363          	beq	a1,a0,11530 <_malloc_r+0x5a4>
   111ce:	2001bf03          	ld	t5,512(gp) # 1be18 <__malloc_sbrk_base>
   111d2:	557d                	li	a0,-1
   111d4:	36af0a63          	beq	t5,a0,11548 <_malloc_r+0x5bc>
   111d8:	40b305b3          	sub	a1,t1,a1
   111dc:	972e                	add	a4,a4,a1
   111de:	00eeb023          	sd	a4,0(t4)
   111e2:	00f37e13          	andi	t3,t1,15
   111e6:	2c0e0663          	beqz	t3,114b2 <_malloc_r+0x526>
   111ea:	ff037313          	andi	t1,t1,-16
   111ee:	6705                	lui	a4,0x1
   111f0:	0341                	addi	t1,t1,16
   111f2:	0741                	addi	a4,a4,16 # 1010 <exit-0xf110>
   111f4:	989a                	add	a7,a7,t1
   111f6:	41c70733          	sub	a4,a4,t3
   111fa:	41170733          	sub	a4,a4,a7
   111fe:	1752                	slli	a4,a4,0x34
   11200:	03475593          	srli	a1,a4,0x34
   11204:	8522                	mv	a0,s0
   11206:	e0f6                	sd	t4,64(sp)
   11208:	fc42                	sd	a6,56(sp)
   1120a:	f836                	sd	a3,48(sp)
   1120c:	f43e                	sd	a5,40(sp)
   1120e:	f032                	sd	a2,32(sp)
   11210:	ec1a                	sd	t1,24(sp)
   11212:	e872                	sd	t3,16(sp)
   11214:	e446                	sd	a7,8(sp)
   11216:	e4ae                	sd	a1,72(sp)
   11218:	5f9020ef          	jal	14010 <_sbrk_r>
   1121c:	577d                	li	a4,-1
   1121e:	68a2                	ld	a7,8(sp)
   11220:	6e42                	ld	t3,16(sp)
   11222:	6362                	ld	t1,24(sp)
   11224:	7602                	ld	a2,32(sp)
   11226:	77a2                	ld	a5,40(sp)
   11228:	76c2                	ld	a3,48(sp)
   1122a:	7862                	ld	a6,56(sp)
   1122c:	6e86                	ld	t4,64(sp)
   1122e:	34e50563          	beq	a0,a4,11578 <_malloc_r+0x5ec>
   11232:	65a6                	ld	a1,72(sp)
   11234:	40650533          	sub	a0,a0,t1
   11238:	00b508b3          	add	a7,a0,a1
   1123c:	000eb703          	ld	a4,0(t4)
   11240:	00683823          	sd	t1,16(a6)
   11244:	0018e893          	ori	a7,a7,1
   11248:	972e                	add	a4,a4,a1
   1124a:	01133423          	sd	a7,8(t1)
   1124e:	00eeb023          	sd	a4,0(t4)
   11252:	03078463          	beq	a5,a6,1127a <_malloc_r+0x2ee>
   11256:	457d                	li	a0,31
   11258:	22c57963          	bgeu	a0,a2,1148a <_malloc_r+0x4fe>
   1125c:	678c                	ld	a1,8(a5)
   1125e:	1621                	addi	a2,a2,-24 # 1fe8 <exit-0xe138>
   11260:	9a41                	andi	a2,a2,-16
   11262:	8985                	andi	a1,a1,1
   11264:	8dd1                	or	a1,a1,a2
   11266:	e78c                	sd	a1,8(a5)
   11268:	48a5                	li	a7,9
   1126a:	00c785b3          	add	a1,a5,a2
   1126e:	0115b423          	sd	a7,8(a1)
   11272:	0115b823          	sd	a7,16(a1)
   11276:	30c56763          	bltu	a0,a2,11584 <_malloc_r+0x5f8>
   1127a:	2301b603          	ld	a2,560(gp) # 1be48 <__malloc_max_sbrked_mem>
   1127e:	00e67463          	bgeu	a2,a4,11286 <_malloc_r+0x2fa>
   11282:	22e1b823          	sd	a4,560(gp) # 1be48 <__malloc_max_sbrked_mem>
   11286:	2281b603          	ld	a2,552(gp) # 1be40 <__malloc_max_total_mem>
   1128a:	00e67463          	bgeu	a2,a4,11292 <_malloc_r+0x306>
   1128e:	22e1b423          	sd	a4,552(gp) # 1be40 <__malloc_max_total_mem>
   11292:	01083783          	ld	a5,16(a6)
   11296:	6790                	ld	a2,8(a5)
   11298:	9a71                	andi	a2,a2,-4
   1129a:	40d60733          	sub	a4,a2,a3
   1129e:	02072593          	slti	a1,a4,32
   112a2:	00d63633          	sltu	a2,a2,a3
   112a6:	8e4d                	or	a2,a2,a1
   112a8:	1e061463          	bnez	a2,11490 <_malloc_r+0x504>
   112ac:	0016e613          	ori	a2,a3,1
   112b0:	e790                	sd	a2,8(a5)
   112b2:	96be                	add	a3,a3,a5
   112b4:	e43e                	sd	a5,8(sp)
   112b6:	00176713          	ori	a4,a4,1
   112ba:	00d83823          	sd	a3,16(a6)
   112be:	8522                	mv	a0,s0
   112c0:	e698                	sd	a4,8(a3)
   112c2:	318000ef          	jal	115da <__malloc_unlock>
   112c6:	67a2                	ld	a5,8(sp)
   112c8:	60e6                	ld	ra,88(sp)
   112ca:	6446                	ld	s0,80(sp)
   112cc:	01078513          	addi	a0,a5,16
   112d0:	6125                	addi	sp,sp,96
   112d2:	8082                	ret
   112d4:	00883303          	ld	t1,8(a6)
   112d8:	b3dd                	j	110be <_malloc_r+0x132>
   112da:	88f2                	mv	a7,t3
   112dc:	b349                	j	1105e <_malloc_r+0xd2>
   112de:	6b90                	ld	a2,16(a5)
   112e0:	973e                	add	a4,a4,a5
   112e2:	6714                	ld	a3,8(a4)
   112e4:	ee0c                	sd	a1,24(a2)
   112e6:	e43e                	sd	a5,8(sp)
   112e8:	0016e693          	ori	a3,a3,1
   112ec:	e990                	sd	a2,16(a1)
   112ee:	8522                	mv	a0,s0
   112f0:	e714                	sd	a3,8(a4)
   112f2:	2e8000ef          	jal	115da <__malloc_unlock>
   112f6:	67a2                	ld	a5,8(sp)
   112f8:	60e6                	ld	ra,88(sp)
   112fa:	6446                	ld	s0,80(sp)
   112fc:	01078513          	addi	a0,a5,16
   11300:	6125                	addi	sp,sp,96
   11302:	8082                	ret
   11304:	6f1c                	ld	a5,24(a4)
   11306:	2889                	addiw	a7,a7,2
   11308:	d4f70be3          	beq	a4,a5,1105e <_malloc_r+0xd2>
   1130c:	b975                	j	10fc8 <_malloc_r+0x3c>
   1130e:	00955713          	srli	a4,a0,0x9
   11312:	4611                	li	a2,4
   11314:	0ee67e63          	bgeu	a2,a4,11410 <_malloc_r+0x484>
   11318:	4651                	li	a2,20
   1131a:	1ce66f63          	bltu	a2,a4,114f8 <_malloc_r+0x56c>
   1131e:	00171593          	slli	a1,a4,0x1
   11322:	0b85859b          	addiw	a1,a1,184
   11326:	058e                	slli	a1,a1,0x3
   11328:	05b7061b          	addiw	a2,a4,91
   1132c:	95c2                	add	a1,a1,a6
   1132e:	6198                	ld	a4,0(a1)
   11330:	15c1                	addi	a1,a1,-16
   11332:	00e59663          	bne	a1,a4,1133e <_malloc_r+0x3b2>
   11336:	a2a5                	j	1149e <_malloc_r+0x512>
   11338:	6b18                	ld	a4,16(a4)
   1133a:	00e58663          	beq	a1,a4,11346 <_malloc_r+0x3ba>
   1133e:	6710                	ld	a2,8(a4)
   11340:	9a71                	andi	a2,a2,-4
   11342:	fec56be3          	bltu	a0,a2,11338 <_malloc_r+0x3ac>
   11346:	6f0c                	ld	a1,24(a4)
   11348:	ef8c                	sd	a1,24(a5)
   1134a:	eb98                	sd	a4,16(a5)
   1134c:	e99c                	sd	a5,16(a1)
   1134e:	ef1c                	sd	a5,24(a4)
   11350:	b3bd                	j	110be <_malloc_r+0x132>
   11352:	05400793          	li	a5,84
   11356:	0f17f163          	bgeu	a5,a7,11438 <_malloc_r+0x4ac>
   1135a:	15400793          	li	a5,340
   1135e:	1b17eb63          	bltu	a5,a7,11514 <_malloc_r+0x588>
   11362:	00f6d893          	srli	a7,a3,0xf
   11366:	07888e1b          	addiw	t3,a7,120
   1136a:	001e151b          	slliw	a0,t3,0x1
   1136e:	0778889b          	addiw	a7,a7,119
   11372:	050e                	slli	a0,a0,0x3
   11374:	b97d                	j	11032 <_malloc_r+0xa6>
   11376:	2f85                	addiw	t6,t6,1
   11378:	003ff793          	andi	a5,t6,3
   1137c:	0341                	addi	t1,t1,16
   1137e:	cfe1                	beqz	a5,11456 <_malloc_r+0x4ca>
   11380:	01833703          	ld	a4,24(t1)
   11384:	bbb5                	j	11100 <_malloc_r+0x174>
   11386:	6b88                	ld	a0,16(a5)
   11388:	0016e893          	ori	a7,a3,1
   1138c:	0117b423          	sd	a7,8(a5)
   11390:	ed18                	sd	a4,24(a0)
   11392:	eb08                	sd	a0,16(a4)
   11394:	96be                	add	a3,a3,a5
   11396:	02d83423          	sd	a3,40(a6)
   1139a:	02d83023          	sd	a3,32(a6)
   1139e:	0015e713          	ori	a4,a1,1
   113a2:	963e                	add	a2,a2,a5
   113a4:	01c6bc23          	sd	t3,24(a3)
   113a8:	01c6b823          	sd	t3,16(a3)
   113ac:	e698                	sd	a4,8(a3)
   113ae:	8522                	mv	a0,s0
   113b0:	e20c                	sd	a1,0(a2)
   113b2:	e43e                	sd	a5,8(sp)
   113b4:	226000ef          	jal	115da <__malloc_unlock>
   113b8:	67a2                	ld	a5,8(sp)
   113ba:	01078513          	addi	a0,a5,16
   113be:	b341                	j	1113e <_malloc_r+0x1b2>
   113c0:	00a786b3          	add	a3,a5,a0
   113c4:	6698                	ld	a4,8(a3)
   113c6:	e43e                	sd	a5,8(sp)
   113c8:	8522                	mv	a0,s0
   113ca:	00176713          	ori	a4,a4,1
   113ce:	e698                	sd	a4,8(a3)
   113d0:	20a000ef          	jal	115da <__malloc_unlock>
   113d4:	67a2                	ld	a5,8(sp)
   113d6:	01078513          	addi	a0,a5,16
   113da:	b395                	j	1113e <_malloc_r+0x1b2>
   113dc:	0016e613          	ori	a2,a3,1
   113e0:	e790                	sd	a2,8(a5)
   113e2:	96be                	add	a3,a3,a5
   113e4:	02d83423          	sd	a3,40(a6)
   113e8:	02d83023          	sd	a3,32(a6)
   113ec:	00176593          	ori	a1,a4,1
   113f0:	00a78633          	add	a2,a5,a0
   113f4:	01c6bc23          	sd	t3,24(a3)
   113f8:	01c6b823          	sd	t3,16(a3)
   113fc:	e68c                	sd	a1,8(a3)
   113fe:	8522                	mv	a0,s0
   11400:	e218                	sd	a4,0(a2)
   11402:	e43e                	sd	a5,8(sp)
   11404:	1d6000ef          	jal	115da <__malloc_unlock>
   11408:	67a2                	ld	a5,8(sp)
   1140a:	01078513          	addi	a0,a5,16
   1140e:	bb05                	j	1113e <_malloc_r+0x1b2>
   11410:	00655713          	srli	a4,a0,0x6
   11414:	00171593          	slli	a1,a4,0x1
   11418:	0725859b          	addiw	a1,a1,114
   1141c:	058e                	slli	a1,a1,0x3
   1141e:	0387061b          	addiw	a2,a4,56
   11422:	b729                	j	1132c <_malloc_r+0x3a0>
   11424:	e70797e3          	bne	a5,a6,11292 <_malloc_r+0x306>
   11428:	49818e93          	addi	t4,gp,1176 # 1c0b0 <__malloc_current_mallinfo>
   1142c:	000eb703          	ld	a4,0(t4)
   11430:	9746                	add	a4,a4,a7
   11432:	00eeb023          	sd	a4,0(t4)
   11436:	bb61                	j	111ce <_malloc_r+0x242>
   11438:	00c6d893          	srli	a7,a3,0xc
   1143c:	06f88e1b          	addiw	t3,a7,111
   11440:	001e151b          	slliw	a0,t3,0x1
   11444:	06e8889b          	addiw	a7,a7,110
   11448:	050e                	slli	a0,a0,0x3
   1144a:	b6e5                	j	11032 <_malloc_r+0xa6>
   1144c:	010f3783          	ld	a5,16(t5)
   11450:	38fd                	addiw	a7,a7,-1
   11452:	17e79963          	bne	a5,t5,115c4 <_malloc_r+0x638>
   11456:	0038f793          	andi	a5,a7,3
   1145a:	1f41                	addi	t5,t5,-16
   1145c:	fbe5                	bnez	a5,1144c <_malloc_r+0x4c0>
   1145e:	00883703          	ld	a4,8(a6)
   11462:	fff54793          	not	a5,a0
   11466:	8ff9                	and	a5,a5,a4
   11468:	00f83423          	sd	a5,8(a6)
   1146c:	0506                	slli	a0,a0,0x1
   1146e:	cea7e6e3          	bltu	a5,a0,1115a <_malloc_r+0x1ce>
   11472:	ce0504e3          	beqz	a0,1115a <_malloc_r+0x1ce>
   11476:	00f57733          	and	a4,a0,a5
   1147a:	e711                	bnez	a4,11486 <_malloc_r+0x4fa>
   1147c:	0506                	slli	a0,a0,0x1
   1147e:	00f57733          	and	a4,a0,a5
   11482:	2f91                	addiw	t6,t6,4
   11484:	df65                	beqz	a4,1147c <_malloc_r+0x4f0>
   11486:	88fe                	mv	a7,t6
   11488:	b195                	j	110ec <_malloc_r+0x160>
   1148a:	4785                	li	a5,1
   1148c:	00f33423          	sd	a5,8(t1)
   11490:	8522                	mv	a0,s0
   11492:	148000ef          	jal	115da <__malloc_unlock>
   11496:	b15d                	j	1113c <_malloc_r+0x1b0>
   11498:	02088893          	addi	a7,a7,32
   1149c:	b9d5                	j	11190 <_malloc_r+0x204>
   1149e:	4026561b          	sraiw	a2,a2,0x2
   114a2:	4505                	li	a0,1
   114a4:	00c51633          	sll	a2,a0,a2
   114a8:	00c36333          	or	t1,t1,a2
   114ac:	00683423          	sd	t1,8(a6)
   114b0:	bd61                	j	11348 <_malloc_r+0x3bc>
   114b2:	01130733          	add	a4,t1,a7
   114b6:	40e00733          	neg	a4,a4
   114ba:	1752                	slli	a4,a4,0x34
   114bc:	03475593          	srli	a1,a4,0x34
   114c0:	8522                	mv	a0,s0
   114c2:	fc76                	sd	t4,56(sp)
   114c4:	f842                	sd	a6,48(sp)
   114c6:	f436                	sd	a3,40(sp)
   114c8:	f03e                	sd	a5,32(sp)
   114ca:	ec32                	sd	a2,24(sp)
   114cc:	e846                	sd	a7,16(sp)
   114ce:	e41a                	sd	t1,8(sp)
   114d0:	e0ae                	sd	a1,64(sp)
   114d2:	33f020ef          	jal	14010 <_sbrk_r>
   114d6:	577d                	li	a4,-1
   114d8:	6322                	ld	t1,8(sp)
   114da:	68c2                	ld	a7,16(sp)
   114dc:	6662                	ld	a2,24(sp)
   114de:	7782                	ld	a5,32(sp)
   114e0:	76a2                	ld	a3,40(sp)
   114e2:	7842                	ld	a6,48(sp)
   114e4:	7ee2                	ld	t4,56(sp)
   114e6:	4581                	li	a1,0
   114e8:	d4e50ae3          	beq	a0,a4,1123c <_malloc_r+0x2b0>
   114ec:	6586                	ld	a1,64(sp)
   114ee:	40650533          	sub	a0,a0,t1
   114f2:	00b508b3          	add	a7,a0,a1
   114f6:	b399                	j	1123c <_malloc_r+0x2b0>
   114f8:	05400613          	li	a2,84
   114fc:	04e66963          	bltu	a2,a4,1154e <_malloc_r+0x5c2>
   11500:	00c55713          	srli	a4,a0,0xc
   11504:	00171593          	slli	a1,a4,0x1
   11508:	0de5859b          	addiw	a1,a1,222
   1150c:	058e                	slli	a1,a1,0x3
   1150e:	06e7061b          	addiw	a2,a4,110
   11512:	bd29                	j	1132c <_malloc_r+0x3a0>
   11514:	55400793          	li	a5,1364
   11518:	0517e963          	bltu	a5,a7,1156a <_malloc_r+0x5de>
   1151c:	0126d893          	srli	a7,a3,0x12
   11520:	07d88e1b          	addiw	t3,a7,125
   11524:	001e151b          	slliw	a0,t3,0x1
   11528:	07c8889b          	addiw	a7,a7,124
   1152c:	050e                	slli	a0,a0,0x3
   1152e:	b611                	j	11032 <_malloc_r+0xa6>
   11530:	03459513          	slli	a0,a1,0x34
   11534:	c8051de3          	bnez	a0,111ce <_malloc_r+0x242>
   11538:	01083583          	ld	a1,16(a6)
   1153c:	011607b3          	add	a5,a2,a7
   11540:	0017e793          	ori	a5,a5,1
   11544:	e59c                	sd	a5,8(a1)
   11546:	bb15                	j	1127a <_malloc_r+0x2ee>
   11548:	2061b023          	sd	t1,512(gp) # 1be18 <__malloc_sbrk_base>
   1154c:	b959                	j	111e2 <_malloc_r+0x256>
   1154e:	15400613          	li	a2,340
   11552:	04e66763          	bltu	a2,a4,115a0 <_malloc_r+0x614>
   11556:	00f55713          	srli	a4,a0,0xf
   1155a:	00171593          	slli	a1,a4,0x1
   1155e:	0f05859b          	addiw	a1,a1,240
   11562:	058e                	slli	a1,a1,0x3
   11564:	0777061b          	addiw	a2,a4,119
   11568:	b3d1                	j	1132c <_malloc_r+0x3a0>
   1156a:	7f000513          	li	a0,2032
   1156e:	07f00e13          	li	t3,127
   11572:	07e00893          	li	a7,126
   11576:	bc75                	j	11032 <_malloc_r+0xa6>
   11578:	1e41                	addi	t3,t3,-16
   1157a:	98f2                	add	a7,a7,t3
   1157c:	406888b3          	sub	a7,a7,t1
   11580:	4581                	li	a1,0
   11582:	b96d                	j	1123c <_malloc_r+0x2b0>
   11584:	01078593          	addi	a1,a5,16
   11588:	8522                	mv	a0,s0
   1158a:	ec76                	sd	t4,24(sp)
   1158c:	e842                	sd	a6,16(sp)
   1158e:	e436                	sd	a3,8(sp)
   11590:	fc6ff0ef          	jal	10d56 <_free_r>
   11594:	6ee2                	ld	t4,24(sp)
   11596:	6842                	ld	a6,16(sp)
   11598:	66a2                	ld	a3,8(sp)
   1159a:	000eb703          	ld	a4,0(t4)
   1159e:	b9f1                	j	1127a <_malloc_r+0x2ee>
   115a0:	55400e93          	li	t4,1364
   115a4:	7f000593          	li	a1,2032
   115a8:	07e00613          	li	a2,126
   115ac:	d8eee0e3          	bltu	t4,a4,1132c <_malloc_r+0x3a0>
   115b0:	01255713          	srli	a4,a0,0x12
   115b4:	00171593          	slli	a1,a4,0x1
   115b8:	0fa5859b          	addiw	a1,a1,250
   115bc:	058e                	slli	a1,a1,0x3
   115be:	07c7061b          	addiw	a2,a4,124
   115c2:	b3ad                	j	1132c <_malloc_r+0x3a0>
   115c4:	00883783          	ld	a5,8(a6)
   115c8:	b555                	j	1146c <_malloc_r+0x4e0>
   115ca:	0036d893          	srli	a7,a3,0x3
   115ce:	00189713          	slli	a4,a7,0x1
   115d2:	2709                	addiw	a4,a4,2
   115d4:	070e                	slli	a4,a4,0x3
   115d6:	b2c5                	j	10fb6 <_malloc_r+0x2a>

00000000000115d8 <__malloc_lock>:
   115d8:	8082                	ret

00000000000115da <__malloc_unlock>:
   115da:	8082                	ret

00000000000115dc <_vfprintf_r>:
   115dc:	db010113          	addi	sp,sp,-592
   115e0:	24113423          	sd	ra,584(sp)
   115e4:	24813023          	sd	s0,576(sp)
   115e8:	22913c23          	sd	s1,568(sp)
   115ec:	21613823          	sd	s6,528(sp)
   115f0:	ec36                	sd	a3,24(sp)
   115f2:	8b32                	mv	s6,a2
   115f4:	84ae                	mv	s1,a1
   115f6:	842a                	mv	s0,a0
   115f8:	e02a                	sd	a0,0(sp)
   115fa:	20b020ef          	jal	14004 <_localeconv_r>
   115fe:	611c                	ld	a5,0(a0)
   11600:	853e                	mv	a0,a5
   11602:	ecbe                	sd	a5,88(sp)
   11604:	cfeff0ef          	jal	10b02 <strlen>
   11608:	e8aa                	sd	a0,80(sp)
   1160a:	e982                	sd	zero,208(sp)
   1160c:	ed82                	sd	zero,216(sp)
   1160e:	c409                	beqz	s0,11618 <_vfprintf_r+0x3c>
   11610:	643c                	ld	a5,72(s0)
   11612:	e399                	bnez	a5,11618 <_vfprintf_r+0x3c>
   11614:	35c0106f          	j	12970 <_vfprintf_r+0x1394>
   11618:	01049783          	lh	a5,16(s1)
   1161c:	0ac4a703          	lw	a4,172(s1)
   11620:	6609                	lui	a2,0x2
   11622:	03279693          	slli	a3,a5,0x32
   11626:	2606c663          	bltz	a3,11892 <_vfprintf_r+0x2b6>
   1162a:	76f9                	lui	a3,0xffffe
   1162c:	8fd1                	or	a5,a5,a2
   1162e:	16fd                	addi	a3,a3,-1 # ffffffffffffdfff <__BSS_END__+0xfffffffffffe1be7>
   11630:	8f75                	and	a4,a4,a3
   11632:	00f49823          	sh	a5,16(s1)
   11636:	0107979b          	slliw	a5,a5,0x10
   1163a:	4107d79b          	sraiw	a5,a5,0x10
   1163e:	0ae4a623          	sw	a4,172(s1)
   11642:	0087f713          	andi	a4,a5,8
   11646:	20070263          	beqz	a4,1184a <_vfprintf_r+0x26e>
   1164a:	6c98                	ld	a4,24(s1)
   1164c:	1e070f63          	beqz	a4,1184a <_vfprintf_r+0x26e>
   11650:	8be9                	andi	a5,a5,26
   11652:	4729                	li	a4,10
   11654:	20e78663          	beq	a5,a4,11860 <_vfprintf_r+0x284>
   11658:	67e9                	lui	a5,0x1a
   1165a:	23313423          	sd	s3,552(sp)
   1165e:	23413023          	sd	s4,544(sp)
   11662:	16010993          	addi	s3,sp,352
   11666:	6a69                	lui	s4,0x1a
   11668:	bb878793          	addi	a5,a5,-1096 # 19bb8 <__clzdi2+0x25a>
   1166c:	21513c23          	sd	s5,536(sp)
   11670:	fbea                	sd	s10,496(sp)
   11672:	23213823          	sd	s2,560(sp)
   11676:	21713423          	sd	s7,520(sp)
   1167a:	21813023          	sd	s8,512(sp)
   1167e:	ffe6                	sd	s9,504(sp)
   11680:	f7ee                	sd	s11,488(sp)
   11682:	f982                	sd	zero,240(sp)
   11684:	d582                	sw	zero,232(sp)
   11686:	f1ce                	sd	s3,224(sp)
   11688:	8d4e                	mv	s10,s3
   1168a:	f43e                	sd	a5,40(sp)
   1168c:	d28a0a13          	addi	s4,s4,-728 # 19d28 <zeroes.0>
   11690:	f802                	sd	zero,48(sp)
   11692:	f482                	sd	zero,104(sp)
   11694:	fc82                	sd	zero,120(sp)
   11696:	e502                	sd	zero,136(sp)
   11698:	f882                	sd	zero,112(sp)
   1169a:	e802                	sd	zero,16(sp)
   1169c:	4441                	li	s0,16
   1169e:	8ada                	mv	s5,s6
   116a0:	e426                	sd	s1,8(sp)
   116a2:	000ac683          	lbu	a3,0(s5)
   116a6:	8b56                	mv	s6,s5
   116a8:	fdb68713          	addi	a4,a3,-37
   116ac:	00e03733          	snez	a4,a4
   116b0:	00d037b3          	snez	a5,a3
   116b4:	8ff9                	and	a5,a5,a4
   116b6:	c3b1                	beqz	a5,116fa <_vfprintf_r+0x11e>
   116b8:	001b4683          	lbu	a3,1(s6)
   116bc:	0b05                	addi	s6,s6,1
   116be:	fdb68713          	addi	a4,a3,-37
   116c2:	00e03733          	snez	a4,a4
   116c6:	00d037b3          	snez	a5,a3
   116ca:	8ff9                	and	a5,a5,a4
   116cc:	f7f5                	bnez	a5,116b8 <_vfprintf_r+0xdc>
   116ce:	415b0bbb          	subw	s7,s6,s5
   116d2:	020b8463          	beqz	s7,116fa <_vfprintf_r+0x11e>
   116d6:	774e                	ld	a4,240(sp)
   116d8:	57ae                	lw	a5,232(sp)
   116da:	015d3023          	sd	s5,0(s10)
   116de:	975e                	add	a4,a4,s7
   116e0:	2785                	addiw	a5,a5,1
   116e2:	017d3423          	sd	s7,8(s10)
   116e6:	f9ba                	sd	a4,240(sp)
   116e8:	d5be                	sw	a5,232(sp)
   116ea:	471d                	li	a4,7
   116ec:	0d41                	addi	s10,s10,16
   116ee:	18f74663          	blt	a4,a5,1187a <_vfprintf_r+0x29e>
   116f2:	67c2                	ld	a5,16(sp)
   116f4:	017787bb          	addw	a5,a5,s7
   116f8:	e83e                	sd	a5,16(sp)
   116fa:	e299                	bnez	a3,11700 <_vfprintf_r+0x124>
   116fc:	2f20106f          	j	129ee <_vfprintf_r+0x1412>
   11700:	001b4303          	lbu	t1,1(s6)
   11704:	001b0a93          	addi	s5,s6,1
   11708:	0a0103a3          	sb	zero,167(sp)
   1170c:	5b7d                	li	s6,-1
   1170e:	4481                	li	s1,0
   11710:	4901                	li	s2,0
   11712:	05a00b93          	li	s7,90
   11716:	0a85                	addi	s5,s5,1
   11718:	00030d9b          	sext.w	s11,t1
   1171c:	fe0d879b          	addiw	a5,s11,-32
   11720:	04fbe263          	bltu	s7,a5,11764 <_vfprintf_r+0x188>
   11724:	02079713          	slli	a4,a5,0x20
   11728:	01e75793          	srli	a5,a4,0x1e
   1172c:	7722                	ld	a4,40(sp)
   1172e:	97ba                	add	a5,a5,a4
   11730:	439c                	lw	a5,0(a5)
   11732:	8782                	jr	a5
   11734:	4481                	li	s1,0
   11736:	46a5                	li	a3,9
   11738:	0024979b          	slliw	a5,s1,0x2
   1173c:	0a85                	addi	s5,s5,1
   1173e:	9cbd                	addw	s1,s1,a5
   11740:	fffac783          	lbu	a5,-1(s5)
   11744:	fd0d8d9b          	addiw	s11,s11,-48
   11748:	0014949b          	slliw	s1,s1,0x1
   1174c:	fd07871b          	addiw	a4,a5,-48
   11750:	009d84bb          	addw	s1,s11,s1
   11754:	00078d9b          	sext.w	s11,a5
   11758:	fee6f0e3          	bgeu	a3,a4,11738 <_vfprintf_r+0x15c>
   1175c:	fe0d879b          	addiw	a5,s11,-32
   11760:	fcfbf2e3          	bgeu	s7,a5,11724 <_vfprintf_r+0x148>
   11764:	000d9463          	bnez	s11,1176c <_vfprintf_r+0x190>
   11768:	2860106f          	j	129ee <_vfprintf_r+0x1412>
   1176c:	4c85                	li	s9,1
   1176e:	0fb10c23          	sb	s11,248(sp)
   11772:	0a0103a3          	sb	zero,167(sp)
   11776:	8be6                	mv	s7,s9
   11778:	f002                	sd	zero,32(sp)
   1177a:	4b01                	li	s6,0
   1177c:	e082                	sd	zero,64(sp)
   1177e:	e482                	sd	zero,72(sp)
   11780:	fc02                	sd	zero,56(sp)
   11782:	0f810813          	addi	a6,sp,248
   11786:	77ce                	ld	a5,240(sp)
   11788:	08497c13          	andi	s8,s2,132
   1178c:	86be                	mv	a3,a5
   1178e:	560c0d63          	beqz	s8,11d08 <_vfprintf_r+0x72c>
   11792:	0a714703          	lbu	a4,167(sp)
   11796:	c331                	beqz	a4,117da <_vfprintf_r+0x1fe>
   11798:	572e                	lw	a4,232(sp)
   1179a:	4681                	li	a3,0
   1179c:	0a710613          	addi	a2,sp,167
   117a0:	00cd3023          	sd	a2,0(s10)
   117a4:	0785                	addi	a5,a5,1
   117a6:	4605                	li	a2,1
   117a8:	2705                	addiw	a4,a4,1
   117aa:	00cd3423          	sd	a2,8(s10)
   117ae:	f9be                	sd	a5,240(sp)
   117b0:	d5ba                	sw	a4,232(sp)
   117b2:	461d                	li	a2,7
   117b4:	0d41                	addi	s10,s10,16
   117b6:	3ae64d63          	blt	a2,a4,11b70 <_vfprintf_r+0x594>
   117ba:	c285                	beqz	a3,117da <_vfprintf_r+0x1fe>
   117bc:	572e                	lw	a4,232(sp)
   117be:	1134                	addi	a3,sp,168
   117c0:	00dd3023          	sd	a3,0(s10)
   117c4:	0789                	addi	a5,a5,2
   117c6:	4689                	li	a3,2
   117c8:	2705                	addiw	a4,a4,1
   117ca:	00dd3423          	sd	a3,8(s10)
   117ce:	f9be                	sd	a5,240(sp)
   117d0:	d5ba                	sw	a4,232(sp)
   117d2:	469d                	li	a3,7
   117d4:	0d41                	addi	s10,s10,16
   117d6:	34e6c0e3          	blt	a3,a4,12316 <_vfprintf_r+0xd3a>
   117da:	08000713          	li	a4,128
   117de:	22ec0be3          	beq	s8,a4,12214 <_vfprintf_r+0xc38>
   117e2:	419b0b3b          	subw	s6,s6,s9
   117e6:	53604d63          	bgtz	s6,11d20 <_vfprintf_r+0x744>
   117ea:	10097713          	andi	a4,s2,256
   117ee:	5c071463          	bnez	a4,11db6 <_vfprintf_r+0x7da>
   117f2:	572e                	lw	a4,232(sp)
   117f4:	97e6                	add	a5,a5,s9
   117f6:	f9be                	sd	a5,240(sp)
   117f8:	2705                	addiw	a4,a4,1
   117fa:	010d3023          	sd	a6,0(s10)
   117fe:	019d3423          	sd	s9,8(s10)
   11802:	469d                	li	a3,7
   11804:	d5ba                	sw	a4,232(sp)
   11806:	42e6c063          	blt	a3,a4,11c26 <_vfprintf_r+0x64a>
   1180a:	0d41                	addi	s10,s10,16
   1180c:	00497f13          	andi	t5,s2,4
   11810:	000f0663          	beqz	t5,1181c <_vfprintf_r+0x240>
   11814:	41748b3b          	subw	s6,s1,s7
   11818:	31604be3          	bgtz	s6,1232e <_vfprintf_r+0xd52>
   1181c:	8726                	mv	a4,s1
   1181e:	0174d363          	bge	s1,s7,11824 <_vfprintf_r+0x248>
   11822:	875e                	mv	a4,s7
   11824:	66c2                	ld	a3,16(sp)
   11826:	9f35                	addw	a4,a4,a3
   11828:	e83a                	sd	a4,16(sp)
   1182a:	280797e3          	bnez	a5,122b8 <_vfprintf_r+0xcdc>
   1182e:	7782                	ld	a5,32(sp)
   11830:	d582                	sw	zero,232(sp)
   11832:	c789                	beqz	a5,1183c <_vfprintf_r+0x260>
   11834:	7582                	ld	a1,32(sp)
   11836:	6502                	ld	a0,0(sp)
   11838:	d1eff0ef          	jal	10d56 <_free_r>
   1183c:	8d4e                	mv	s10,s3
   1183e:	b595                	j	116a2 <_vfprintf_r+0xc6>
   11840:	000ac303          	lbu	t1,0(s5)
   11844:	01096913          	ori	s2,s2,16
   11848:	b5f9                	j	11716 <_vfprintf_r+0x13a>
   1184a:	6502                	ld	a0,0(sp)
   1184c:	85a6                	mv	a1,s1
   1184e:	640020ef          	jal	13e8e <__swsetup_r>
   11852:	e521                	bnez	a0,1189a <_vfprintf_r+0x2be>
   11854:	01049783          	lh	a5,16(s1)
   11858:	4729                	li	a4,10
   1185a:	8be9                	andi	a5,a5,26
   1185c:	dee79ee3          	bne	a5,a4,11658 <_vfprintf_r+0x7c>
   11860:	01249783          	lh	a5,18(s1)
   11864:	de07cae3          	bltz	a5,11658 <_vfprintf_r+0x7c>
   11868:	66e2                	ld	a3,24(sp)
   1186a:	6502                	ld	a0,0(sp)
   1186c:	865a                	mv	a2,s6
   1186e:	85a6                	mv	a1,s1
   11870:	4db010ef          	jal	1354a <__sbprintf>
   11874:	e82a                	sd	a0,16(sp)
   11876:	2890006f          	j	122fe <_vfprintf_r+0xd22>
   1187a:	65a2                	ld	a1,8(sp)
   1187c:	6502                	ld	a0,0(sp)
   1187e:	1190                	addi	a2,sp,224
   11880:	55d010ef          	jal	135dc <__sprint_r>
   11884:	c119                	beqz	a0,1188a <_vfprintf_r+0x2ae>
   11886:	2c70106f          	j	1334c <_vfprintf_r+0x1d70>
   1188a:	000b4683          	lbu	a3,0(s6)
   1188e:	8d4e                	mv	s10,s3
   11890:	b58d                	j	116f2 <_vfprintf_r+0x116>
   11892:	03271693          	slli	a3,a4,0x32
   11896:	da06d6e3          	bgez	a3,11642 <_vfprintf_r+0x66>
   1189a:	57fd                	li	a5,-1
   1189c:	e83e                	sd	a5,16(sp)
   1189e:	2610006f          	j	122fe <_vfprintf_r+0xd22>
   118a2:	00897793          	andi	a5,s2,8
   118a6:	600793e3          	bnez	a5,126ac <_vfprintf_r+0x10d0>
   118aa:	6be2                	ld	s7,24(sp)
   118ac:	000bb507          	fld	fa0,0(s7)
   118b0:	7ed070ef          	jal	1989c <__extenddftf2>
   118b4:	008b8793          	addi	a5,s7,8
   118b8:	ec3e                	sd	a5,24(sp)
   118ba:	e9aa                	sd	a0,208(sp)
   118bc:	0988                	addi	a0,sp,208
   118be:	edae                	sd	a1,216(sp)
   118c0:	000030ef          	jal	148c0 <_ldcheck>
   118c4:	d92a                	sw	a0,176(sp)
   118c6:	4789                	li	a5,2
   118c8:	00f51463          	bne	a0,a5,118d0 <_vfprintf_r+0x2f4>
   118cc:	0f20106f          	j	129be <_vfprintf_r+0x13e2>
   118d0:	4785                	li	a5,1
   118d2:	00f51463          	bne	a0,a5,118da <_vfprintf_r+0x2fe>
   118d6:	1f40106f          	j	12aca <_vfprintf_r+0x14ee>
   118da:	fdfdfb93          	andi	s7,s11,-33
   118de:	04100793          	li	a5,65
   118e2:	00fb8463          	beq	s7,a5,118ea <_vfprintf_r+0x30e>
   118e6:	21c0106f          	j	12b02 <_vfprintf_r+0x1526>
   118ea:	03000793          	li	a5,48
   118ee:	0af10423          	sb	a5,168(sp)
   118f2:	06100713          	li	a4,97
   118f6:	05800793          	li	a5,88
   118fa:	00ed9463          	bne	s11,a4,11902 <_vfprintf_r+0x326>
   118fe:	62a0106f          	j	12f28 <_vfprintf_r+0x194c>
   11902:	0af104a3          	sb	a5,169(sp)
   11906:	06300793          	li	a5,99
   1190a:	0167d463          	bge	a5,s6,11912 <_vfprintf_r+0x336>
   1190e:	5e00106f          	j	12eee <_vfprintf_r+0x1912>
   11912:	65ee                	ld	a1,216(sp)
   11914:	654e                	ld	a0,208(sp)
   11916:	0005d463          	bgez	a1,1191e <_vfprintf_r+0x342>
   1191a:	1750106f          	j	1328e <_vfprintf_r+0x1cb2>
   1191e:	f082                	sd	zero,96(sp)
   11920:	f002                	sd	zero,32(sp)
   11922:	0f810813          	addi	a6,sp,248
   11926:	1910                	addi	a2,sp,176
   11928:	f842                	sd	a6,48(sp)
   1192a:	52d020ef          	jal	14656 <frexpl>
   1192e:	00fff6b7          	lui	a3,0xfff
   11932:	169a                	slli	a3,a3,0x26
   11934:	4601                	li	a2,0
   11936:	014070ef          	jal	1894a <__multf3>
   1193a:	4601                	li	a2,0
   1193c:	4681                	li	a3,0
   1193e:	8caa                	mv	s9,a0
   11940:	f4ae                	sd	a1,104(sp)
   11942:	603060ef          	jal	18744 <__eqtf2>
   11946:	7842                	ld	a6,48(sp)
   11948:	00296913          	ori	s2,s2,2
   1194c:	e119                	bnez	a0,11952 <_vfprintf_r+0x376>
   1194e:	4785                	li	a5,1
   11950:	d93e                	sw	a5,176(sp)
   11952:	6769                	lui	a4,0x1a
   11954:	9f870713          	addi	a4,a4,-1544 # 199f8 <__clzdi2+0x9a>
   11958:	06100793          	li	a5,97
   1195c:	f83a                	sd	a4,48(sp)
   1195e:	00fd9663          	bne	s11,a5,1196a <_vfprintf_r+0x38e>
   11962:	67e9                	lui	a5,0x1a
   11964:	9e078793          	addi	a5,a5,-1568 # 199e0 <__clzdi2+0x82>
   11968:	f83e                	sd	a5,48(sp)
   1196a:	fc26                	sd	s1,56(sp)
   1196c:	e4ca                	sd	s2,72(sp)
   1196e:	8c56                	mv	s8,s5
   11970:	7942                	ld	s2,48(sp)
   11972:	74a6                	ld	s1,104(sp)
   11974:	e0c2                	sd	a6,64(sp)
   11976:	8ac2                	mv	s5,a6
   11978:	a819                	j	1198e <_vfprintf_r+0x3b2>
   1197a:	4601                	li	a2,0
   1197c:	4681                	li	a3,0
   1197e:	fffb0b9b          	addiw	s7,s6,-1
   11982:	5c3060ef          	jal	18744 <__eqtf2>
   11986:	e119                	bnez	a0,1198c <_vfprintf_r+0x3b0>
   11988:	22d0106f          	j	133b4 <_vfprintf_r+0x1dd8>
   1198c:	8b5e                	mv	s6,s7
   1198e:	040036b7          	lui	a3,0x4003
   11992:	1692                	slli	a3,a3,0x24
   11994:	4601                	li	a2,0
   11996:	8566                	mv	a0,s9
   11998:	85a6                	mv	a1,s1
   1199a:	7b1060ef          	jal	1894a <__multf3>
   1199e:	84ae                	mv	s1,a1
   119a0:	8caa                	mv	s9,a0
   119a2:	617070ef          	jal	197b8 <__fixtfsi>
   119a6:	00050b9b          	sext.w	s7,a0
   119aa:	855e                	mv	a0,s7
   119ac:	69f070ef          	jal	1984a <__floatsitf>
   119b0:	86ae                	mv	a3,a1
   119b2:	862a                	mv	a2,a0
   119b4:	85a6                	mv	a1,s1
   119b6:	8566                	mv	a0,s9
   119b8:	5a4070ef          	jal	18f5c <__subtf3>
   119bc:	01790733          	add	a4,s2,s7
   119c0:	00074683          	lbu	a3,0(a4)
   119c4:	8756                	mv	a4,s5
   119c6:	8caa                	mv	s9,a0
   119c8:	00da8023          	sb	a3,0(s5)
   119cc:	0a85                	addi	s5,s5,1
   119ce:	84ae                	mv	s1,a1
   119d0:	fa0b15e3          	bnez	s6,1197a <_vfprintf_r+0x39e>
   119d4:	6806                	ld	a6,64(sp)
   119d6:	01fff6b7          	lui	a3,0x1fff
   119da:	87e2                	mv	a5,s8
   119dc:	1696                	slli	a3,a3,0x25
   119de:	4601                	li	a2,0
   119e0:	f4c2                	sd	a6,104(sp)
   119e2:	e0ba                	sd	a4,64(sp)
   119e4:	8c5e                	mv	s8,s7
   119e6:	8b2e                	mv	s6,a1
   119e8:	8bd6                	mv	s7,s5
   119ea:	8abe                	mv	s5,a5
   119ec:	5f3060ef          	jal	187de <__getf2>
   119f0:	6926                	ld	s2,72(sp)
   119f2:	74e2                	ld	s1,56(sp)
   119f4:	6706                	ld	a4,64(sp)
   119f6:	7826                	ld	a6,104(sp)
   119f8:	02a04163          	bgtz	a0,11a1a <_vfprintf_r+0x43e>
   119fc:	01fff6b7          	lui	a3,0x1fff
   11a00:	8566                	mv	a0,s9
   11a02:	85da                	mv	a1,s6
   11a04:	1696                	slli	a3,a3,0x25
   11a06:	4601                	li	a2,0
   11a08:	fc42                	sd	a6,56(sp)
   11a0a:	53b060ef          	jal	18744 <__eqtf2>
   11a0e:	7862                	ld	a6,56(sp)
   11a10:	e531                	bnez	a0,11a5c <_vfprintf_r+0x480>
   11a12:	001c7793          	andi	a5,s8,1
   11a16:	6706                	ld	a4,64(sp)
   11a18:	c3b1                	beqz	a5,11a5c <_vfprintf_r+0x480>
   11a1a:	77c2                	ld	a5,48(sp)
   11a1c:	e5ba                	sd	a4,200(sp)
   11a1e:	fffbc683          	lbu	a3,-1(s7)
   11a22:	00f7c603          	lbu	a2,15(a5)
   11a26:	87de                	mv	a5,s7
   11a28:	00d61e63          	bne	a2,a3,11a44 <_vfprintf_r+0x468>
   11a2c:	03000593          	li	a1,48
   11a30:	feb78fa3          	sb	a1,-1(a5)
   11a34:	67ae                	ld	a5,200(sp)
   11a36:	fff78713          	addi	a4,a5,-1
   11a3a:	e5ba                	sd	a4,200(sp)
   11a3c:	fff7c683          	lbu	a3,-1(a5)
   11a40:	fec688e3          	beq	a3,a2,11a30 <_vfprintf_r+0x454>
   11a44:	0016861b          	addiw	a2,a3,1 # 1fff001 <__BSS_END__+0x1fe2be9>
   11a48:	03900593          	li	a1,57
   11a4c:	0ff67613          	zext.b	a2,a2
   11a50:	00b69463          	bne	a3,a1,11a58 <_vfprintf_r+0x47c>
   11a54:	5120106f          	j	12f66 <_vfprintf_r+0x198a>
   11a58:	fec78fa3          	sb	a2,-1(a5)
   11a5c:	56ca                	lw	a3,176(sp)
   11a5e:	00fd879b          	addiw	a5,s11,15
   11a62:	0af10c23          	sb	a5,184(sp)
   11a66:	410b873b          	subw	a4,s7,a6
   11a6a:	fff6879b          	addiw	a5,a3,-1
   11a6e:	d93e                	sw	a5,176(sp)
   11a70:	f83a                	sd	a4,48(sp)
   11a72:	0007d463          	bgez	a5,11a7a <_vfprintf_r+0x49e>
   11a76:	4ba0106f          	j	12f30 <_vfprintf_r+0x1954>
   11a7a:	02b00713          	li	a4,43
   11a7e:	0ae10ca3          	sb	a4,185(sp)
   11a82:	4725                	li	a4,9
   11a84:	00f74463          	blt	a4,a5,11a8c <_vfprintf_r+0x4b0>
   11a88:	4be0106f          	j	12f46 <_vfprintf_r+0x196a>
   11a8c:	0c710f93          	addi	t6,sp,199
   11a90:	666668b7          	lui	a7,0x66666
   11a94:	85fe                	mv	a1,t6
   11a96:	66788893          	addi	a7,a7,1639 # 66666667 <__BSS_END__+0x6664a24f>
   11a9a:	06300293          	li	t0,99
   11a9e:	03178733          	mul	a4,a5,a7
   11aa2:	41f7d69b          	sraiw	a3,a5,0x1f
   11aa6:	853e                	mv	a0,a5
   11aa8:	862e                	mv	a2,a1
   11aaa:	15fd                	addi	a1,a1,-1
   11aac:	9709                	srai	a4,a4,0x22
   11aae:	9f15                	subw	a4,a4,a3
   11ab0:	0027169b          	slliw	a3,a4,0x2
   11ab4:	9eb9                	addw	a3,a3,a4
   11ab6:	0016969b          	slliw	a3,a3,0x1
   11aba:	9f95                	subw	a5,a5,a3
   11abc:	0307879b          	addiw	a5,a5,48
   11ac0:	fef60fa3          	sb	a5,-1(a2) # 1fff <exit-0xe121>
   11ac4:	87ba                	mv	a5,a4
   11ac6:	fca2cce3          	blt	t0,a0,11a9e <_vfprintf_r+0x4c2>
   11aca:	0307079b          	addiw	a5,a4,48
   11ace:	fef58fa3          	sb	a5,-1(a1)
   11ad2:	ffe60793          	addi	a5,a2,-2
   11ad6:	01f7e463          	bltu	a5,t6,11ade <_vfprintf_r+0x502>
   11ada:	1cd0106f          	j	134a6 <_vfprintf_r+0x1eca>
   11ade:	0ba10693          	addi	a3,sp,186
   11ae2:	8736                	mv	a4,a3
   11ae4:	0007c583          	lbu	a1,0(a5)
   11ae8:	0785                	addi	a5,a5,1
   11aea:	0705                	addi	a4,a4,1
   11aec:	feb70fa3          	sb	a1,-1(a4)
   11af0:	fff79ae3          	bne	a5,t6,11ae4 <_vfprintf_r+0x508>
   11af4:	97b6                	add	a5,a5,a3
   11af6:	0789                	addi	a5,a5,2
   11af8:	8f91                	sub	a5,a5,a2
   11afa:	1938                	addi	a4,sp,184
   11afc:	9f99                	subw	a5,a5,a4
   11afe:	f4be                	sd	a5,104(sp)
   11b00:	76c2                	ld	a3,48(sp)
   11b02:	77a6                	ld	a5,104(sp)
   11b04:	4705                	li	a4,1
   11b06:	9fb5                	addw	a5,a5,a3
   11b08:	8cbe                	mv	s9,a5
   11b0a:	00d74463          	blt	a4,a3,11b12 <_vfprintf_r+0x536>
   11b0e:	7720106f          	j	13280 <_vfprintf_r+0x1ca4>
   11b12:	6746                	ld	a4,80(sp)
   11b14:	00f70cbb          	addw	s9,a4,a5
   11b18:	bff97793          	andi	a5,s2,-1025
   11b1c:	1007e793          	ori	a5,a5,256
   11b20:	e13e                	sd	a5,128(sp)
   11b22:	88e6                	mv	a7,s9
   11b24:	000cd363          	bgez	s9,11b2a <_vfprintf_r+0x54e>
   11b28:	4881                	li	a7,0
   11b2a:	7786                	ld	a5,96(sp)
   11b2c:	00088b9b          	sext.w	s7,a7
   11b30:	00297693          	andi	a3,s2,2
   11b34:	3a079663          	bnez	a5,11ee0 <_vfprintf_r+0x904>
   11b38:	e082                	sd	zero,64(sp)
   11b3a:	e482                	sd	zero,72(sp)
   11b3c:	fc02                	sd	zero,56(sp)
   11b3e:	0a714603          	lbu	a2,167(sp)
   11b42:	690a                	ld	s2,128(sp)
   11b44:	4b01                	li	s6,0
   11b46:	3a061663          	bnez	a2,11ef2 <_vfprintf_r+0x916>
   11b4a:	c2068ee3          	beqz	a3,11786 <_vfprintf_r+0x1aa>
   11b4e:	77ce                	ld	a5,240(sp)
   11b50:	572e                	lw	a4,232(sp)
   11b52:	08497c13          	andi	s8,s2,132
   11b56:	2b89                	addiw	s7,s7,2
   11b58:	86be                	mv	a3,a5
   11b5a:	85ba                	mv	a1,a4
   11b5c:	000c1663          	bnez	s8,11b68 <_vfprintf_r+0x58c>
   11b60:	417482bb          	subw	t0,s1,s7
   11b64:	38504963          	bgtz	t0,11ef6 <_vfprintf_r+0x91a>
   11b68:	c4060be3          	beqz	a2,117be <_vfprintf_r+0x1e2>
   11b6c:	4689                	li	a3,2
   11b6e:	b13d                	j	1179c <_vfprintf_r+0x1c0>
   11b70:	65a2                	ld	a1,8(sp)
   11b72:	6502                	ld	a0,0(sp)
   11b74:	1190                	addi	a2,sp,224
   11b76:	e142                	sd	a6,128(sp)
   11b78:	f0b6                	sd	a3,96(sp)
   11b7a:	263010ef          	jal	135dc <__sprint_r>
   11b7e:	74051463          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   11b82:	77ce                	ld	a5,240(sp)
   11b84:	680a                	ld	a6,128(sp)
   11b86:	7686                	ld	a3,96(sp)
   11b88:	8d4e                	mv	s10,s3
   11b8a:	b905                	j	117ba <_vfprintf_r+0x1de>
   11b8c:	5b2e                	lw	s6,232(sp)
   11b8e:	76c2                	ld	a3,48(sp)
   11b90:	4705                	li	a4,1
   11b92:	2b05                	addiw	s6,s6,1
   11b94:	00e78cb3          	add	s9,a5,a4
   11b98:	010d0c13          	addi	s8,s10,16
   11b9c:	87da                	mv	a5,s6
   11b9e:	16d751e3          	bge	a4,a3,12500 <_vfprintf_r+0xf24>
   11ba2:	4705                	li	a4,1
   11ba4:	00ed3423          	sd	a4,8(s10)
   11ba8:	010d3023          	sd	a6,0(s10)
   11bac:	f9e6                	sd	s9,240(sp)
   11bae:	d5be                	sw	a5,232(sp)
   11bb0:	471d                	li	a4,7
   11bb2:	4af74ae3          	blt	a4,a5,12866 <_vfprintf_r+0x128a>
   11bb6:	67c6                	ld	a5,80(sp)
   11bb8:	6766                	ld	a4,88(sp)
   11bba:	2b05                	addiw	s6,s6,1
   11bbc:	9cbe                	add	s9,s9,a5
   11bbe:	00fc3423          	sd	a5,8(s8)
   11bc2:	00ec3023          	sd	a4,0(s8)
   11bc6:	f9e6                	sd	s9,240(sp)
   11bc8:	d5da                	sw	s6,232(sp)
   11bca:	479d                	li	a5,7
   11bcc:	0c41                	addi	s8,s8,16
   11bce:	4b67cae3          	blt	a5,s6,12882 <_vfprintf_r+0x12a6>
   11bd2:	77c2                	ld	a5,48(sp)
   11bd4:	654e                	ld	a0,208(sp)
   11bd6:	65ee                	ld	a1,216(sp)
   11bd8:	4601                	li	a2,0
   11bda:	4681                	li	a3,0
   11bdc:	fc42                	sd	a6,56(sp)
   11bde:	fff78d1b          	addiw	s10,a5,-1
   11be2:	363060ef          	jal	18744 <__eqtf2>
   11be6:	160500e3          	beqz	a0,12546 <_vfprintf_r+0xf6a>
   11bea:	7862                	ld	a6,56(sp)
   11bec:	2b05                	addiw	s6,s6,1
   11bee:	9cea                	add	s9,s9,s10
   11bf0:	0805                	addi	a6,a6,1
   11bf2:	d5da                	sw	s6,232(sp)
   11bf4:	f9e6                	sd	s9,240(sp)
   11bf6:	010c3023          	sd	a6,0(s8)
   11bfa:	01ac3423          	sd	s10,8(s8)
   11bfe:	479d                	li	a5,7
   11c00:	1167cde3          	blt	a5,s6,1251a <_vfprintf_r+0xf3e>
   11c04:	0c41                	addi	s8,s8,16
   11c06:	76a6                	ld	a3,104(sp)
   11c08:	1938                	addi	a4,sp,184
   11c0a:	2b05                	addiw	s6,s6,1
   11c0c:	019687b3          	add	a5,a3,s9
   11c10:	00ec3023          	sd	a4,0(s8)
   11c14:	f9be                	sd	a5,240(sp)
   11c16:	d5da                	sw	s6,232(sp)
   11c18:	00dc3423          	sd	a3,8(s8)
   11c1c:	471d                	li	a4,7
   11c1e:	010c0d13          	addi	s10,s8,16
   11c22:	bf6755e3          	bge	a4,s6,1180c <_vfprintf_r+0x230>
   11c26:	65a2                	ld	a1,8(sp)
   11c28:	6502                	ld	a0,0(sp)
   11c2a:	1190                	addi	a2,sp,224
   11c2c:	1b1010ef          	jal	135dc <__sprint_r>
   11c30:	68051b63          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   11c34:	77ce                	ld	a5,240(sp)
   11c36:	8d4e                	mv	s10,s3
   11c38:	bed1                	j	1180c <_vfprintf_r+0x230>
   11c3a:	6762                	ld	a4,24(sp)
   11c3c:	4c85                	li	s9,1
   11c3e:	0a0103a3          	sb	zero,167(sp)
   11c42:	431c                	lw	a5,0(a4)
   11c44:	0ef10c23          	sb	a5,248(sp)
   11c48:	00870793          	addi	a5,a4,8
   11c4c:	ec3e                	sd	a5,24(sp)
   11c4e:	b625                	j	11776 <_vfprintf_r+0x19a>
   11c50:	67e2                	ld	a5,24(sp)
   11c52:	0a0103a3          	sb	zero,167(sp)
   11c56:	0007b803          	ld	a6,0(a5)
   11c5a:	00878c13          	addi	s8,a5,8
   11c5e:	340800e3          	beqz	a6,1279e <_vfprintf_r+0x11c2>
   11c62:	5a0b40e3          	bltz	s6,12a02 <_vfprintf_r+0x1426>
   11c66:	8542                	mv	a0,a6
   11c68:	865a                	mv	a2,s6
   11c6a:	4581                	li	a1,0
   11c6c:	ec42                	sd	a6,24(sp)
   11c6e:	097020ef          	jal	14504 <memchr>
   11c72:	f02a                	sd	a0,32(sp)
   11c74:	0a714783          	lbu	a5,167(sp)
   11c78:	6862                	ld	a6,24(sp)
   11c7a:	e119                	bnez	a0,11c80 <_vfprintf_r+0x6a4>
   11c7c:	45c0106f          	j	130d8 <_vfprintf_r+0x1afc>
   11c80:	41050cbb          	subw	s9,a0,a6
   11c84:	8766                	mv	a4,s9
   11c86:	000cd463          	bgez	s9,11c8e <_vfprintf_r+0x6b2>
   11c8a:	2520106f          	j	12edc <_vfprintf_r+0x1900>
   11c8e:	00070b9b          	sext.w	s7,a4
   11c92:	c399                	beqz	a5,11c98 <_vfprintf_r+0x6bc>
   11c94:	00170b9b          	addiw	s7,a4,1
   11c98:	ec62                	sd	s8,24(sp)
   11c9a:	31b0006f          	j	127b4 <_vfprintf_r+0x11d8>
   11c9e:	6762                	ld	a4,24(sp)
   11ca0:	02097793          	andi	a5,s2,32
   11ca4:	00870693          	addi	a3,a4,8
   11ca8:	1e079363          	bnez	a5,11e8e <_vfprintf_r+0x8b2>
   11cac:	01097793          	andi	a5,s2,16
   11cb0:	c399                	beqz	a5,11cb6 <_vfprintf_r+0x6da>
   11cb2:	5140106f          	j	131c6 <_vfprintf_r+0x1bea>
   11cb6:	6762                	ld	a4,24(sp)
   11cb8:	04097793          	andi	a5,s2,64
   11cbc:	00072b83          	lw	s7,0(a4)
   11cc0:	5a078ee3          	beqz	a5,12a7c <_vfprintf_r+0x14a0>
   11cc4:	010b9b9b          	slliw	s7,s7,0x10
   11cc8:	410bdb9b          	sraiw	s7,s7,0x10
   11ccc:	ec36                	sd	a3,24(sp)
   11cce:	87de                	mv	a5,s7
   11cd0:	1c07c563          	bltz	a5,11e9a <_vfprintf_r+0x8be>
   11cd4:	1c0b4d63          	bltz	s6,11eae <_vfprintf_r+0x8d2>
   11cd8:	016be7b3          	or	a5,s7,s6
   11cdc:	f7f97913          	andi	s2,s2,-129
   11ce0:	1c079763          	bnez	a5,11eae <_vfprintf_r+0x8d2>
   11ce4:	0a714883          	lbu	a7,167(sp)
   11ce8:	77ce                	ld	a5,240(sp)
   11cea:	f002                	sd	zero,32(sp)
   11cec:	e082                	sd	zero,64(sp)
   11cee:	e482                	sd	zero,72(sp)
   11cf0:	fc02                	sd	zero,56(sp)
   11cf2:	08497c13          	andi	s8,s2,132
   11cf6:	4c81                	li	s9,0
   11cf8:	01103bb3          	snez	s7,a7
   11cfc:	4b01                	li	s6,0
   11cfe:	15c10813          	addi	a6,sp,348
   11d02:	86be                	mv	a3,a5
   11d04:	a80c17e3          	bnez	s8,11792 <_vfprintf_r+0x1b6>
   11d08:	417482bb          	subw	t0,s1,s7
   11d0c:	7e504863          	bgtz	t0,124fc <_vfprintf_r+0xf20>
   11d10:	0a714703          	lbu	a4,167(sp)
   11d14:	a80712e3          	bnez	a4,11798 <_vfprintf_r+0x1bc>
   11d18:	419b0b3b          	subw	s6,s6,s9
   11d1c:	ad6057e3          	blez	s6,117ea <_vfprintf_r+0x20e>
   11d20:	66e9                	lui	a3,0x1a
   11d22:	562e                	lw	a2,232(sp)
   11d24:	d2868693          	addi	a3,a3,-728 # 19d28 <zeroes.0>
   11d28:	05645c63          	bge	s0,s6,11d80 <_vfprintf_r+0x7a4>
   11d2c:	f0a6                	sd	s1,96(sp)
   11d2e:	876a                	mv	a4,s10
   11d30:	84da                	mv	s1,s6
   11d32:	4c1d                	li	s8,7
   11d34:	8b56                	mv	s6,s5
   11d36:	8d52                	mv	s10,s4
   11d38:	8aca                	mv	s5,s2
   11d3a:	8942                	mv	s2,a6
   11d3c:	a021                	j	11d44 <_vfprintf_r+0x768>
   11d3e:	34c1                	addiw	s1,s1,-16
   11d40:	02945963          	bge	s0,s1,11d72 <_vfprintf_r+0x796>
   11d44:	07c1                	addi	a5,a5,16
   11d46:	2605                	addiw	a2,a2,1
   11d48:	01473023          	sd	s4,0(a4)
   11d4c:	e700                	sd	s0,8(a4)
   11d4e:	f9be                	sd	a5,240(sp)
   11d50:	d5b2                	sw	a2,232(sp)
   11d52:	0741                	addi	a4,a4,16
   11d54:	fecc55e3          	bge	s8,a2,11d3e <_vfprintf_r+0x762>
   11d58:	65a2                	ld	a1,8(sp)
   11d5a:	6502                	ld	a0,0(sp)
   11d5c:	1190                	addi	a2,sp,224
   11d5e:	07f010ef          	jal	135dc <__sprint_r>
   11d62:	56051263          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   11d66:	34c1                	addiw	s1,s1,-16
   11d68:	77ce                	ld	a5,240(sp)
   11d6a:	562e                	lw	a2,232(sp)
   11d6c:	874e                	mv	a4,s3
   11d6e:	fc944be3          	blt	s0,s1,11d44 <_vfprintf_r+0x768>
   11d72:	884a                	mv	a6,s2
   11d74:	8956                	mv	s2,s5
   11d76:	8ada                	mv	s5,s6
   11d78:	8b26                	mv	s6,s1
   11d7a:	7486                	ld	s1,96(sp)
   11d7c:	86ea                	mv	a3,s10
   11d7e:	8d3a                	mv	s10,a4
   11d80:	97da                	add	a5,a5,s6
   11d82:	2605                	addiw	a2,a2,1
   11d84:	00dd3023          	sd	a3,0(s10)
   11d88:	016d3423          	sd	s6,8(s10)
   11d8c:	f9be                	sd	a5,240(sp)
   11d8e:	d5b2                	sw	a2,232(sp)
   11d90:	471d                	li	a4,7
   11d92:	0d41                	addi	s10,s10,16
   11d94:	a4c75be3          	bge	a4,a2,117ea <_vfprintf_r+0x20e>
   11d98:	65a2                	ld	a1,8(sp)
   11d9a:	6502                	ld	a0,0(sp)
   11d9c:	1190                	addi	a2,sp,224
   11d9e:	f0c2                	sd	a6,96(sp)
   11da0:	03d010ef          	jal	135dc <__sprint_r>
   11da4:	52051163          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   11da8:	10097713          	andi	a4,s2,256
   11dac:	77ce                	ld	a5,240(sp)
   11dae:	7806                	ld	a6,96(sp)
   11db0:	8d4e                	mv	s10,s3
   11db2:	a40700e3          	beqz	a4,117f2 <_vfprintf_r+0x216>
   11db6:	06500713          	li	a4,101
   11dba:	ddb759e3          	bge	a4,s11,11b8c <_vfprintf_r+0x5b0>
   11dbe:	654e                	ld	a0,208(sp)
   11dc0:	65ee                	ld	a1,216(sp)
   11dc2:	4601                	li	a2,0
   11dc4:	4681                	li	a3,0
   11dc6:	e13e                	sd	a5,128(sp)
   11dc8:	f0c2                	sd	a6,96(sp)
   11dca:	17b060ef          	jal	18744 <__eqtf2>
   11dce:	7806                	ld	a6,96(sp)
   11dd0:	678a                	ld	a5,128(sp)
   11dd2:	60051c63          	bnez	a0,123ea <_vfprintf_r+0xe0e>
   11dd6:	572e                	lw	a4,232(sp)
   11dd8:	66e9                	lui	a3,0x1a
   11dda:	a1868693          	addi	a3,a3,-1512 # 19a18 <__clzdi2+0xba>
   11dde:	00dd3023          	sd	a3,0(s10)
   11de2:	0785                	addi	a5,a5,1
   11de4:	4685                	li	a3,1
   11de6:	2705                	addiw	a4,a4,1
   11de8:	00dd3423          	sd	a3,8(s10)
   11dec:	f9be                	sd	a5,240(sp)
   11dee:	d5ba                	sw	a4,232(sp)
   11df0:	469d                	li	a3,7
   11df2:	0d41                	addi	s10,s10,16
   11df4:	38e6c3e3          	blt	a3,a4,1297a <_vfprintf_r+0x139e>
   11df8:	574a                	lw	a4,176(sp)
   11dfa:	76c2                	ld	a3,48(sp)
   11dfc:	7ad75363          	bge	a4,a3,125a2 <_vfprintf_r+0xfc6>
   11e00:	66c6                	ld	a3,80(sp)
   11e02:	572e                	lw	a4,232(sp)
   11e04:	6666                	ld	a2,88(sp)
   11e06:	97b6                	add	a5,a5,a3
   11e08:	2705                	addiw	a4,a4,1
   11e0a:	00dd3423          	sd	a3,8(s10)
   11e0e:	00cd3023          	sd	a2,0(s10)
   11e12:	f9be                	sd	a5,240(sp)
   11e14:	d5ba                	sw	a4,232(sp)
   11e16:	469d                	li	a3,7
   11e18:	0d41                	addi	s10,s10,16
   11e1a:	10e6cee3          	blt	a3,a4,12736 <_vfprintf_r+0x115a>
   11e1e:	7742                	ld	a4,48(sp)
   11e20:	fff70b1b          	addiw	s6,a4,-1
   11e24:	9f6054e3          	blez	s6,1180c <_vfprintf_r+0x230>
   11e28:	4c41                	li	s8,16
   11e2a:	572e                	lw	a4,232(sp)
   11e2c:	66e9                	lui	a3,0x1a
   11e2e:	016c4463          	blt	s8,s6,11e36 <_vfprintf_r+0x85a>
   11e32:	12e0106f          	j	12f60 <_vfprintf_r+0x1984>
   11e36:	8656                	mv	a2,s5
   11e38:	4c9d                	li	s9,7
   11e3a:	8aca                	mv	s5,s2
   11e3c:	d2868d93          	addi	s11,a3,-728 # 19d28 <zeroes.0>
   11e40:	8926                	mv	s2,s1
   11e42:	84da                	mv	s1,s6
   11e44:	8b32                	mv	s6,a2
   11e46:	a021                	j	11e4e <_vfprintf_r+0x872>
   11e48:	34c1                	addiw	s1,s1,-16
   11e4a:	349c55e3          	bge	s8,s1,12994 <_vfprintf_r+0x13b8>
   11e4e:	07c1                	addi	a5,a5,16
   11e50:	2705                	addiw	a4,a4,1
   11e52:	01bd3023          	sd	s11,0(s10)
   11e56:	018d3423          	sd	s8,8(s10)
   11e5a:	f9be                	sd	a5,240(sp)
   11e5c:	d5ba                	sw	a4,232(sp)
   11e5e:	0d41                	addi	s10,s10,16
   11e60:	feecd4e3          	bge	s9,a4,11e48 <_vfprintf_r+0x86c>
   11e64:	65a2                	ld	a1,8(sp)
   11e66:	6502                	ld	a0,0(sp)
   11e68:	1190                	addi	a2,sp,224
   11e6a:	772010ef          	jal	135dc <__sprint_r>
   11e6e:	44051c63          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   11e72:	77ce                	ld	a5,240(sp)
   11e74:	572e                	lw	a4,232(sp)
   11e76:	8d4e                	mv	s10,s3
   11e78:	bfc1                	j	11e48 <_vfprintf_r+0x86c>
   11e7a:	02097793          	andi	a5,s2,32
   11e7e:	01096f13          	ori	t5,s2,16
   11e82:	00078be3          	beqz	a5,12698 <_vfprintf_r+0x10bc>
   11e86:	67e2                	ld	a5,24(sp)
   11e88:	897a                	mv	s2,t5
   11e8a:	00878693          	addi	a3,a5,8
   11e8e:	67e2                	ld	a5,24(sp)
   11e90:	ec36                	sd	a3,24(sp)
   11e92:	639c                	ld	a5,0(a5)
   11e94:	8bbe                	mv	s7,a5
   11e96:	e207dfe3          	bgez	a5,11cd4 <_vfprintf_r+0x6f8>
   11e9a:	02d00793          	li	a5,45
   11e9e:	0af103a3          	sb	a5,167(sp)
   11ea2:	41700bb3          	neg	s7,s7
   11ea6:	000b4463          	bltz	s6,11eae <_vfprintf_r+0x8d2>
   11eaa:	f7f97913          	andi	s2,s2,-129
   11eae:	4ca5                	li	s9,9
   11eb0:	757ce063          	bltu	s9,s7,125f0 <_vfprintf_r+0x1014>
   11eb4:	030b8b9b          	addiw	s7,s7,48
   11eb8:	15710da3          	sb	s7,347(sp)
   11ebc:	88da                	mv	a7,s6
   11ebe:	016051e3          	blez	s6,126c0 <_vfprintf_r+0x10e4>
   11ec2:	0a714603          	lbu	a2,167(sp)
   11ec6:	f002                	sd	zero,32(sp)
   11ec8:	e082                	sd	zero,64(sp)
   11eca:	e482                	sd	zero,72(sp)
   11ecc:	fc02                	sd	zero,56(sp)
   11ece:	00088b9b          	sext.w	s7,a7
   11ed2:	4681                	li	a3,0
   11ed4:	4c85                	li	s9,1
   11ed6:	15b10813          	addi	a6,sp,347
   11eda:	c60608e3          	beqz	a2,11b4a <_vfprintf_r+0x56e>
   11ede:	a811                	j	11ef2 <_vfprintf_r+0x916>
   11ee0:	690a                	ld	s2,128(sp)
   11ee2:	02d00613          	li	a2,45
   11ee6:	0ac103a3          	sb	a2,167(sp)
   11eea:	4b01                	li	s6,0
   11eec:	e082                	sd	zero,64(sp)
   11eee:	e482                	sd	zero,72(sp)
   11ef0:	fc02                	sd	zero,56(sp)
   11ef2:	2b85                	addiw	s7,s7,1
   11ef4:	b999                	j	11b4a <_vfprintf_r+0x56e>
   11ef6:	4c09                	li	s8,2
   11ef8:	47c1                	li	a5,16
   11efa:	8536                	mv	a0,a3
   11efc:	862e                	mv	a2,a1
   11efe:	66e9                	lui	a3,0x1a
   11f00:	0057c463          	blt	a5,t0,11f08 <_vfprintf_r+0x92c>
   11f04:	1ec0106f          	j	130f0 <_vfprintf_r+0x1b14>
   11f08:	f0a6                	sd	s1,96(sp)
   11f0a:	85ea                	mv	a1,s10
   11f0c:	471d                	li	a4,7
   11f0e:	8d56                	mv	s10,s5
   11f10:	8496                	mv	s1,t0
   11f12:	8aca                	mv	s5,s2
   11f14:	e142                	sd	a6,128(sp)
   11f16:	d3868913          	addi	s2,a3,-712 # 19d38 <blanks.1>
   11f1a:	a021                	j	11f22 <_vfprintf_r+0x946>
   11f1c:	34c1                	addiw	s1,s1,-16
   11f1e:	0297db63          	bge	a5,s1,11f54 <_vfprintf_r+0x978>
   11f22:	0541                	addi	a0,a0,16
   11f24:	2605                	addiw	a2,a2,1
   11f26:	0125b023          	sd	s2,0(a1)
   11f2a:	e59c                	sd	a5,8(a1)
   11f2c:	f9aa                	sd	a0,240(sp)
   11f2e:	d5b2                	sw	a2,232(sp)
   11f30:	05c1                	addi	a1,a1,16
   11f32:	fec755e3          	bge	a4,a2,11f1c <_vfprintf_r+0x940>
   11f36:	65a2                	ld	a1,8(sp)
   11f38:	6502                	ld	a0,0(sp)
   11f3a:	1190                	addi	a2,sp,224
   11f3c:	6a0010ef          	jal	135dc <__sprint_r>
   11f40:	38051363          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   11f44:	47c1                	li	a5,16
   11f46:	34c1                	addiw	s1,s1,-16
   11f48:	754e                	ld	a0,240(sp)
   11f4a:	562e                	lw	a2,232(sp)
   11f4c:	85ce                	mv	a1,s3
   11f4e:	471d                	li	a4,7
   11f50:	fc97c9e3          	blt	a5,s1,11f22 <_vfprintf_r+0x946>
   11f54:	82a6                	mv	t0,s1
   11f56:	680a                	ld	a6,128(sp)
   11f58:	7486                	ld	s1,96(sp)
   11f5a:	86ca                	mv	a3,s2
   11f5c:	8956                	mv	s2,s5
   11f5e:	8aea                	mv	s5,s10
   11f60:	8d2e                	mv	s10,a1
   11f62:	00a287b3          	add	a5,t0,a0
   11f66:	0016071b          	addiw	a4,a2,1
   11f6a:	00dd3023          	sd	a3,0(s10)
   11f6e:	f9be                	sd	a5,240(sp)
   11f70:	d5ba                	sw	a4,232(sp)
   11f72:	005d3423          	sd	t0,8(s10)
   11f76:	469d                	li	a3,7
   11f78:	12e6c8e3          	blt	a3,a4,128a8 <_vfprintf_r+0x12cc>
   11f7c:	0a714683          	lbu	a3,167(sp)
   11f80:	0d41                	addi	s10,s10,16
   11f82:	62069b63          	bnez	a3,125b8 <_vfprintf_r+0xfdc>
   11f86:	840c0ee3          	beqz	s8,117e2 <_vfprintf_r+0x206>
   11f8a:	4c01                	li	s8,0
   11f8c:	833ff06f          	j	117be <_vfprintf_r+0x1e2>
   11f90:	67e2                	ld	a5,24(sp)
   11f92:	4384                	lw	s1,0(a5)
   11f94:	6004dc63          	bgez	s1,125ac <_vfprintf_r+0xfd0>
   11f98:	67e2                	ld	a5,24(sp)
   11f9a:	409004bb          	negw	s1,s1
   11f9e:	07a1                	addi	a5,a5,8
   11fa0:	ec3e                	sd	a5,24(sp)
   11fa2:	000ac303          	lbu	t1,0(s5)
   11fa6:	00496913          	ori	s2,s2,4
   11faa:	f6cff06f          	j	11716 <_vfprintf_r+0x13a>
   11fae:	02b00793          	li	a5,43
   11fb2:	000ac303          	lbu	t1,0(s5)
   11fb6:	0af103a3          	sb	a5,167(sp)
   11fba:	f5cff06f          	j	11716 <_vfprintf_r+0x13a>
   11fbe:	000ac303          	lbu	t1,0(s5)
   11fc2:	08096913          	ori	s2,s2,128
   11fc6:	f50ff06f          	j	11716 <_vfprintf_r+0x13a>
   11fca:	000acd83          	lbu	s11,0(s5)
   11fce:	02a00793          	li	a5,42
   11fd2:	001a8613          	addi	a2,s5,1
   11fd6:	00fd9463          	bne	s11,a5,11fde <_vfprintf_r+0xa02>
   11fda:	4220106f          	j	133fc <_vfprintf_r+0x1e20>
   11fde:	fd0d871b          	addiw	a4,s11,-48
   11fe2:	45a5                	li	a1,9
   11fe4:	4681                	li	a3,0
   11fe6:	8ab2                	mv	s5,a2
   11fe8:	4b01                	li	s6,0
   11fea:	f2e5e963          	bltu	a1,a4,1171c <_vfprintf_r+0x140>
   11fee:	0026979b          	slliw	a5,a3,0x2
   11ff2:	00064d83          	lbu	s11,0(a2)
   11ff6:	9fb5                	addw	a5,a5,a3
   11ff8:	0017979b          	slliw	a5,a5,0x1
   11ffc:	00e786bb          	addw	a3,a5,a4
   12000:	fd0d871b          	addiw	a4,s11,-48
   12004:	0605                	addi	a2,a2,1
   12006:	fee5f4e3          	bgeu	a1,a4,11fee <_vfprintf_r+0xa12>
   1200a:	00068b1b          	sext.w	s6,a3
   1200e:	7006c963          	bltz	a3,12720 <_vfprintf_r+0x1144>
   12012:	8ab2                	mv	s5,a2
   12014:	f08ff06f          	j	1171c <_vfprintf_r+0x140>
   12018:	6762                	ld	a4,24(sp)
   1201a:	0a0103a3          	sb	zero,167(sp)
   1201e:	01096f13          	ori	t5,s2,16
   12022:	00073b83          	ld	s7,0(a4)
   12026:	5a0b4e63          	bltz	s6,125e2 <_vfprintf_r+0x1006>
   1202a:	0721                	addi	a4,a4,8
   1202c:	016be7b3          	or	a5,s7,s6
   12030:	ec3a                	sd	a4,24(sp)
   12032:	f7ff7913          	andi	s2,t5,-129
   12036:	4681                	li	a3,0
   12038:	e6079be3          	bnez	a5,11eae <_vfprintf_r+0x8d2>
   1203c:	0a714603          	lbu	a2,167(sp)
   12040:	f002                	sd	zero,32(sp)
   12042:	e082                	sd	zero,64(sp)
   12044:	e482                	sd	zero,72(sp)
   12046:	fc02                	sd	zero,56(sp)
   12048:	4b81                	li	s7,0
   1204a:	4c81                	li	s9,0
   1204c:	4b01                	li	s6,0
   1204e:	15c10813          	addi	a6,sp,348
   12052:	ae060ce3          	beqz	a2,11b4a <_vfprintf_r+0x56e>
   12056:	bd71                	j	11ef2 <_vfprintf_r+0x916>
   12058:	6c02                	ld	s8,0(sp)
   1205a:	8562                	mv	a0,s8
   1205c:	7a9010ef          	jal	14004 <_localeconv_r>
   12060:	651c                	ld	a5,8(a0)
   12062:	853e                	mv	a0,a5
   12064:	f8be                	sd	a5,112(sp)
   12066:	a9dfe0ef          	jal	10b02 <strlen>
   1206a:	87aa                	mv	a5,a0
   1206c:	8562                	mv	a0,s8
   1206e:	e53e                	sd	a5,136(sp)
   12070:	8c3e                	mv	s8,a5
   12072:	793010ef          	jal	14004 <_localeconv_r>
   12076:	6914                	ld	a3,16(a0)
   12078:	018037b3          	snez	a5,s8
   1207c:	000ac303          	lbu	t1,0(s5)
   12080:	00d03733          	snez	a4,a3
   12084:	fcb6                	sd	a3,120(sp)
   12086:	8ff9                	and	a5,a5,a4
   12088:	e8078763          	beqz	a5,11716 <_vfprintf_r+0x13a>
   1208c:	0006c783          	lbu	a5,0(a3)
   12090:	e8078363          	beqz	a5,11716 <_vfprintf_r+0x13a>
   12094:	40096913          	ori	s2,s2,1024
   12098:	e7eff06f          	j	11716 <_vfprintf_r+0x13a>
   1209c:	000ac303          	lbu	t1,0(s5)
   120a0:	00196913          	ori	s2,s2,1
   120a4:	e72ff06f          	j	11716 <_vfprintf_r+0x13a>
   120a8:	0a714783          	lbu	a5,167(sp)
   120ac:	000ac303          	lbu	t1,0(s5)
   120b0:	e6079363          	bnez	a5,11716 <_vfprintf_r+0x13a>
   120b4:	02000793          	li	a5,32
   120b8:	0af103a3          	sb	a5,167(sp)
   120bc:	e5aff06f          	j	11716 <_vfprintf_r+0x13a>
   120c0:	000ac303          	lbu	t1,0(s5)
   120c4:	00896913          	ori	s2,s2,8
   120c8:	e4eff06f          	j	11716 <_vfprintf_r+0x13a>
   120cc:	67e2                	ld	a5,24(sp)
   120ce:	01096893          	ori	a7,s2,16
   120d2:	00878693          	addi	a3,a5,8
   120d6:	67e2                	ld	a5,24(sp)
   120d8:	6398                	ld	a4,0(a5)
   120da:	ec36                	sd	a3,24(sp)
   120dc:	0a0103a3          	sb	zero,167(sp)
   120e0:	bff8f913          	andi	s2,a7,-1025
   120e4:	2a0b4f63          	bltz	s6,123a2 <_vfprintf_r+0xdc6>
   120e8:	00eb67b3          	or	a5,s6,a4
   120ec:	b7f8f913          	andi	s2,a7,-1153
   120f0:	2a079963          	bnez	a5,123a2 <_vfprintf_r+0xdc6>
   120f4:	0018fb93          	andi	s7,a7,1
   120f8:	420b8d63          	beqz	s7,12532 <_vfprintf_r+0xf56>
   120fc:	03000793          	li	a5,48
   12100:	14f10da3          	sb	a5,347(sp)
   12104:	8cde                	mv	s9,s7
   12106:	f002                	sd	zero,32(sp)
   12108:	4b01                	li	s6,0
   1210a:	e082                	sd	zero,64(sp)
   1210c:	e482                	sd	zero,72(sp)
   1210e:	fc02                	sd	zero,56(sp)
   12110:	15b10813          	addi	a6,sp,347
   12114:	e72ff06f          	j	11786 <_vfprintf_r+0x1aa>
   12118:	000ac303          	lbu	t1,0(s5)
   1211c:	06800793          	li	a5,104
   12120:	60f30463          	beq	t1,a5,12728 <_vfprintf_r+0x114c>
   12124:	04096913          	ori	s2,s2,64
   12128:	deeff06f          	j	11716 <_vfprintf_r+0x13a>
   1212c:	02097793          	andi	a5,s2,32
   12130:	4a079163          	bnez	a5,125d2 <_vfprintf_r+0xff6>
   12134:	01097793          	andi	a5,s2,16
   12138:	48079d63          	bnez	a5,125d2 <_vfprintf_r+0xff6>
   1213c:	66e2                	ld	a3,24(sp)
   1213e:	04097793          	andi	a5,s2,64
   12142:	00868713          	addi	a4,a3,8
   12146:	6c078763          	beqz	a5,12814 <_vfprintf_r+0x1238>
   1214a:	0a0103a3          	sb	zero,167(sp)
   1214e:	0006db83          	lhu	s7,0(a3)
   12152:	6c0b4c63          	bltz	s6,1282a <_vfprintf_r+0x124e>
   12156:	017b66b3          	or	a3,s6,s7
   1215a:	2681                	sext.w	a3,a3
   1215c:	ec3a                	sd	a4,24(sp)
   1215e:	f7f97913          	andi	s2,s2,-129
   12162:	d40696e3          	bnez	a3,11eae <_vfprintf_r+0x8d2>
   12166:	bdd9                	j	1203c <_vfprintf_r+0xa60>
   12168:	000ac303          	lbu	t1,0(s5)
   1216c:	02096913          	ori	s2,s2,32
   12170:	da6ff06f          	j	11716 <_vfprintf_r+0x13a>
   12174:	67a1                	lui	a5,0x8
   12176:	83078793          	addi	a5,a5,-2000 # 7830 <exit-0x88f0>
   1217a:	0af11423          	sh	a5,168(sp)
   1217e:	67e2                	ld	a5,24(sp)
   12180:	0a0103a3          	sb	zero,167(sp)
   12184:	00878613          	addi	a2,a5,8
   12188:	639c                	ld	a5,0(a5)
   1218a:	520b4e63          	bltz	s6,126c6 <_vfprintf_r+0x10ea>
   1218e:	f7f97f13          	andi	t5,s2,-129
   12192:	0167e733          	or	a4,a5,s6
   12196:	002f6913          	ori	s2,t5,2
   1219a:	08070fe3          	beqz	a4,12a38 <_vfprintf_r+0x145c>
   1219e:	65e9                	lui	a1,0x1a
   121a0:	9e058593          	addi	a1,a1,-1568 # 199e0 <__clzdi2+0x82>
   121a4:	4689                	li	a3,2
   121a6:	07800d93          	li	s11,120
   121aa:	ec32                	sd	a2,24(sp)
   121ac:	0a714603          	lbu	a2,167(sp)
   121b0:	a32d                	j	126da <_vfprintf_r+0x10fe>
   121b2:	6762                	ld	a4,24(sp)
   121b4:	02097793          	andi	a5,s2,32
   121b8:	00870693          	addi	a3,a4,8
   121bc:	4c079663          	bnez	a5,12688 <_vfprintf_r+0x10ac>
   121c0:	01097793          	andi	a5,s2,16
   121c4:	4c079263          	bnez	a5,12688 <_vfprintf_r+0x10ac>
   121c8:	04097793          	andi	a5,s2,64
   121cc:	0c0784e3          	beqz	a5,12a94 <_vfprintf_r+0x14b8>
   121d0:	67e2                	ld	a5,24(sp)
   121d2:	88ca                	mv	a7,s2
   121d4:	ec36                	sd	a3,24(sp)
   121d6:	0007d703          	lhu	a4,0(a5)
   121da:	b709                	j	120dc <_vfprintf_r+0xb00>
   121dc:	66e2                	ld	a3,24(sp)
   121de:	02097793          	andi	a5,s2,32
   121e2:	00868713          	addi	a4,a3,8
   121e6:	4a079363          	bnez	a5,1268c <_vfprintf_r+0x10b0>
   121ea:	01097793          	andi	a5,s2,16
   121ee:	0a078ee3          	beqz	a5,12aaa <_vfprintf_r+0x14ce>
   121f2:	67e2                	ld	a5,24(sp)
   121f4:	66c2                	ld	a3,16(sp)
   121f6:	639c                	ld	a5,0(a5)
   121f8:	e394                	sd	a3,0(a5)
   121fa:	ec3a                	sd	a4,24(sp)
   121fc:	ca6ff06f          	j	116a2 <_vfprintf_r+0xc6>
   12200:	000ac303          	lbu	t1,0(s5)
   12204:	06c00793          	li	a5,108
   12208:	54f30263          	beq	t1,a5,1274c <_vfprintf_r+0x1170>
   1220c:	01096913          	ori	s2,s2,16
   12210:	d06ff06f          	j	11716 <_vfprintf_r+0x13a>
   12214:	41748c3b          	subw	s8,s1,s7
   12218:	dd805563          	blez	s8,117e2 <_vfprintf_r+0x206>
   1221c:	42c1                	li	t0,16
   1221e:	562e                	lw	a2,232(sp)
   12220:	66e9                	lui	a3,0x1a
   12222:	0182c463          	blt	t0,s8,1222a <_vfprintf_r+0xc4e>
   12226:	0000106f          	j	13226 <_vfprintf_r+0x1c4a>
   1222a:	f0a6                	sd	s1,96(sp)
   1222c:	876a                	mv	a4,s10
   1222e:	84e2                	mv	s1,s8
   12230:	8d56                	mv	s10,s5
   12232:	8c5e                	mv	s8,s7
   12234:	439d                	li	t2,7
   12236:	8bca                	mv	s7,s2
   12238:	8ac2                	mv	s5,a6
   1223a:	d2868913          	addi	s2,a3,-728 # 19d28 <zeroes.0>
   1223e:	a021                	j	12246 <_vfprintf_r+0xc6a>
   12240:	34c1                	addiw	s1,s1,-16
   12242:	0292db63          	bge	t0,s1,12278 <_vfprintf_r+0xc9c>
   12246:	07c1                	addi	a5,a5,16
   12248:	2605                	addiw	a2,a2,1
   1224a:	01273023          	sd	s2,0(a4)
   1224e:	00573423          	sd	t0,8(a4)
   12252:	f9be                	sd	a5,240(sp)
   12254:	d5b2                	sw	a2,232(sp)
   12256:	0741                	addi	a4,a4,16
   12258:	fec3d4e3          	bge	t2,a2,12240 <_vfprintf_r+0xc64>
   1225c:	65a2                	ld	a1,8(sp)
   1225e:	6502                	ld	a0,0(sp)
   12260:	1190                	addi	a2,sp,224
   12262:	37a010ef          	jal	135dc <__sprint_r>
   12266:	e125                	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12268:	42c1                	li	t0,16
   1226a:	34c1                	addiw	s1,s1,-16
   1226c:	77ce                	ld	a5,240(sp)
   1226e:	562e                	lw	a2,232(sp)
   12270:	874e                	mv	a4,s3
   12272:	439d                	li	t2,7
   12274:	fc92c9e3          	blt	t0,s1,12246 <_vfprintf_r+0xc6a>
   12278:	86ca                	mv	a3,s2
   1227a:	895e                	mv	s2,s7
   1227c:	8be2                	mv	s7,s8
   1227e:	8c26                	mv	s8,s1
   12280:	7486                	ld	s1,96(sp)
   12282:	8856                	mv	a6,s5
   12284:	8aea                	mv	s5,s10
   12286:	8d3a                	mv	s10,a4
   12288:	97e2                	add	a5,a5,s8
   1228a:	2605                	addiw	a2,a2,1
   1228c:	00dd3023          	sd	a3,0(s10)
   12290:	018d3423          	sd	s8,8(s10)
   12294:	f9be                	sd	a5,240(sp)
   12296:	d5b2                	sw	a2,232(sp)
   12298:	471d                	li	a4,7
   1229a:	0d41                	addi	s10,s10,16
   1229c:	d4c75363          	bge	a4,a2,117e2 <_vfprintf_r+0x206>
   122a0:	65a2                	ld	a1,8(sp)
   122a2:	6502                	ld	a0,0(sp)
   122a4:	1190                	addi	a2,sp,224
   122a6:	f0c2                	sd	a6,96(sp)
   122a8:	334010ef          	jal	135dc <__sprint_r>
   122ac:	ed09                	bnez	a0,122c6 <_vfprintf_r+0xcea>
   122ae:	77ce                	ld	a5,240(sp)
   122b0:	7806                	ld	a6,96(sp)
   122b2:	8d4e                	mv	s10,s3
   122b4:	d2eff06f          	j	117e2 <_vfprintf_r+0x206>
   122b8:	65a2                	ld	a1,8(sp)
   122ba:	6502                	ld	a0,0(sp)
   122bc:	1190                	addi	a2,sp,224
   122be:	31e010ef          	jal	135dc <__sprint_r>
   122c2:	d6050663          	beqz	a0,1182e <_vfprintf_r+0x252>
   122c6:	64a2                	ld	s1,8(sp)
   122c8:	7582                	ld	a1,32(sp)
   122ca:	c581                	beqz	a1,122d2 <_vfprintf_r+0xcf6>
   122cc:	6502                	ld	a0,0(sp)
   122ce:	a89fe0ef          	jal	10d56 <_free_r>
   122d2:	0104d783          	lhu	a5,16(s1)
   122d6:	0407f793          	andi	a5,a5,64
   122da:	c399                	beqz	a5,122e0 <_vfprintf_r+0xd04>
   122dc:	79d0006f          	j	13278 <_vfprintf_r+0x1c9c>
   122e0:	23013903          	ld	s2,560(sp)
   122e4:	22813983          	ld	s3,552(sp)
   122e8:	22013a03          	ld	s4,544(sp)
   122ec:	21813a83          	ld	s5,536(sp)
   122f0:	20813b83          	ld	s7,520(sp)
   122f4:	20013c03          	ld	s8,512(sp)
   122f8:	7cfe                	ld	s9,504(sp)
   122fa:	7d5e                	ld	s10,496(sp)
   122fc:	7dbe                	ld	s11,488(sp)
   122fe:	24813083          	ld	ra,584(sp)
   12302:	24013403          	ld	s0,576(sp)
   12306:	6542                	ld	a0,16(sp)
   12308:	23813483          	ld	s1,568(sp)
   1230c:	21013b03          	ld	s6,528(sp)
   12310:	25010113          	addi	sp,sp,592
   12314:	8082                	ret
   12316:	65a2                	ld	a1,8(sp)
   12318:	6502                	ld	a0,0(sp)
   1231a:	1190                	addi	a2,sp,224
   1231c:	f0c2                	sd	a6,96(sp)
   1231e:	2be010ef          	jal	135dc <__sprint_r>
   12322:	f155                	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12324:	77ce                	ld	a5,240(sp)
   12326:	7806                	ld	a6,96(sp)
   12328:	8d4e                	mv	s10,s3
   1232a:	cb0ff06f          	j	117da <_vfprintf_r+0x1fe>
   1232e:	4c41                	li	s8,16
   12330:	572e                	lw	a4,232(sp)
   12332:	66e9                	lui	a3,0x1a
   12334:	696c5ce3          	bge	s8,s6,131cc <_vfprintf_r+0x1bf0>
   12338:	6da2                	ld	s11,8(sp)
   1233a:	4c9d                	li	s9,7
   1233c:	d3868913          	addi	s2,a3,-712 # 19d38 <blanks.1>
   12340:	a021                	j	12348 <_vfprintf_r+0xd6c>
   12342:	3b41                	addiw	s6,s6,-16
   12344:	036c5a63          	bge	s8,s6,12378 <_vfprintf_r+0xd9c>
   12348:	07c1                	addi	a5,a5,16
   1234a:	2705                	addiw	a4,a4,1
   1234c:	012d3023          	sd	s2,0(s10)
   12350:	018d3423          	sd	s8,8(s10)
   12354:	f9be                	sd	a5,240(sp)
   12356:	d5ba                	sw	a4,232(sp)
   12358:	0d41                	addi	s10,s10,16
   1235a:	feecd4e3          	bge	s9,a4,12342 <_vfprintf_r+0xd66>
   1235e:	6502                	ld	a0,0(sp)
   12360:	1190                	addi	a2,sp,224
   12362:	85ee                	mv	a1,s11
   12364:	278010ef          	jal	135dc <__sprint_r>
   12368:	62051463          	bnez	a0,12990 <_vfprintf_r+0x13b4>
   1236c:	3b41                	addiw	s6,s6,-16
   1236e:	77ce                	ld	a5,240(sp)
   12370:	572e                	lw	a4,232(sp)
   12372:	8d4e                	mv	s10,s3
   12374:	fd6c4ae3          	blt	s8,s6,12348 <_vfprintf_r+0xd6c>
   12378:	86ca                	mv	a3,s2
   1237a:	97da                	add	a5,a5,s6
   1237c:	2705                	addiw	a4,a4,1
   1237e:	00dd3023          	sd	a3,0(s10)
   12382:	f9be                	sd	a5,240(sp)
   12384:	d5ba                	sw	a4,232(sp)
   12386:	016d3423          	sd	s6,8(s10)
   1238a:	469d                	li	a3,7
   1238c:	c8e6d863          	bge	a3,a4,1181c <_vfprintf_r+0x240>
   12390:	65a2                	ld	a1,8(sp)
   12392:	6502                	ld	a0,0(sp)
   12394:	1190                	addi	a2,sp,224
   12396:	246010ef          	jal	135dc <__sprint_r>
   1239a:	f515                	bnez	a0,122c6 <_vfprintf_r+0xcea>
   1239c:	77ce                	ld	a5,240(sp)
   1239e:	c7eff06f          	j	1181c <_vfprintf_r+0x240>
   123a2:	15c10f93          	addi	t6,sp,348
   123a6:	887e                	mv	a6,t6
   123a8:	00777793          	andi	a5,a4,7
   123ac:	86c2                	mv	a3,a6
   123ae:	03078793          	addi	a5,a5,48
   123b2:	830d                	srli	a4,a4,0x3
   123b4:	fef80fa3          	sb	a5,-1(a6)
   123b8:	187d                	addi	a6,a6,-1
   123ba:	f77d                	bnez	a4,123a8 <_vfprintf_r+0xdcc>
   123bc:	fd078793          	addi	a5,a5,-48
   123c0:	00f037b3          	snez	a5,a5
   123c4:	00f977b3          	and	a5,s2,a5
   123c8:	03000713          	li	a4,48
   123cc:	58079063          	bnez	a5,1294c <_vfprintf_r+0x1370>
   123d0:	410f8cbb          	subw	s9,t6,a6
   123d4:	88da                	mv	a7,s6
   123d6:	1f9b4563          	blt	s6,s9,125c0 <_vfprintf_r+0xfe4>
   123da:	00088b9b          	sext.w	s7,a7
   123de:	f002                	sd	zero,32(sp)
   123e0:	e082                	sd	zero,64(sp)
   123e2:	e482                	sd	zero,72(sp)
   123e4:	fc02                	sd	zero,56(sp)
   123e6:	ba0ff06f          	j	11786 <_vfprintf_r+0x1aa>
   123ea:	564a                	lw	a2,176(sp)
   123ec:	4ec05263          	blez	a2,128d0 <_vfprintf_r+0x12f4>
   123f0:	76e2                	ld	a3,56(sp)
   123f2:	7642                	ld	a2,48(sp)
   123f4:	8736                	mv	a4,a3
   123f6:	30d64f63          	blt	a2,a3,12714 <_vfprintf_r+0x1138>
   123fa:	00070c9b          	sext.w	s9,a4
   123fe:	01905f63          	blez	s9,1241c <_vfprintf_r+0xe40>
   12402:	572e                	lw	a4,232(sp)
   12404:	97e6                	add	a5,a5,s9
   12406:	010d3023          	sd	a6,0(s10)
   1240a:	2705                	addiw	a4,a4,1
   1240c:	019d3423          	sd	s9,8(s10)
   12410:	f9be                	sd	a5,240(sp)
   12412:	d5ba                	sw	a4,232(sp)
   12414:	469d                	li	a3,7
   12416:	0d41                	addi	s10,s10,16
   12418:	1ce6cbe3          	blt	a3,a4,12dee <_vfprintf_r+0x1812>
   1241c:	8b66                	mv	s6,s9
   1241e:	360cce63          	bltz	s9,1279a <_vfprintf_r+0x11be>
   12422:	7762                	ld	a4,56(sp)
   12424:	41670b3b          	subw	s6,a4,s6
   12428:	39604d63          	bgtz	s6,127c2 <_vfprintf_r+0x11e6>
   1242c:	76e2                	ld	a3,56(sp)
   1242e:	40097713          	andi	a4,s2,1024
   12432:	00d80cb3          	add	s9,a6,a3
   12436:	7e071963          	bnez	a4,12c28 <_vfprintf_r+0x164c>
   1243a:	5b4a                	lw	s6,176(sp)
   1243c:	76c2                	ld	a3,48(sp)
   1243e:	00db4663          	blt	s6,a3,1244a <_vfprintf_r+0xe6e>
   12442:	00197713          	andi	a4,s2,1
   12446:	200702e3          	beqz	a4,12e4a <_vfprintf_r+0x186e>
   1244a:	66c6                	ld	a3,80(sp)
   1244c:	572e                	lw	a4,232(sp)
   1244e:	6666                	ld	a2,88(sp)
   12450:	97b6                	add	a5,a5,a3
   12452:	2705                	addiw	a4,a4,1
   12454:	00dd3423          	sd	a3,8(s10)
   12458:	00cd3023          	sd	a2,0(s10)
   1245c:	f9be                	sd	a5,240(sp)
   1245e:	d5ba                	sw	a4,232(sp)
   12460:	469d                	li	a3,7
   12462:	0d41                	addi	s10,s10,16
   12464:	40e6cde3          	blt	a3,a4,1307e <_vfprintf_r+0x1aa2>
   12468:	7742                	ld	a4,48(sp)
   1246a:	983a                	add	a6,a6,a4
   1246c:	41980c33          	sub	s8,a6,s9
   12470:	41670b3b          	subw	s6,a4,s6
   12474:	000c071b          	sext.w	a4,s8
   12478:	00eb5363          	bge	s6,a4,1247e <_vfprintf_r+0xea2>
   1247c:	8c5a                	mv	s8,s6
   1247e:	2c01                	sext.w	s8,s8
   12480:	01805f63          	blez	s8,1249e <_vfprintf_r+0xec2>
   12484:	572e                	lw	a4,232(sp)
   12486:	97e2                	add	a5,a5,s8
   12488:	019d3023          	sd	s9,0(s10)
   1248c:	2705                	addiw	a4,a4,1
   1248e:	018d3423          	sd	s8,8(s10)
   12492:	f9be                	sd	a5,240(sp)
   12494:	d5ba                	sw	a4,232(sp)
   12496:	469d                	li	a3,7
   12498:	0d41                	addi	s10,s10,16
   1249a:	4ce6c1e3          	blt	a3,a4,1315c <_vfprintf_r+0x1b80>
   1249e:	8762                	mv	a4,s8
   124a0:	000c5363          	bgez	s8,124a6 <_vfprintf_r+0xeca>
   124a4:	4701                	li	a4,0
   124a6:	40eb0b3b          	subw	s6,s6,a4
   124aa:	b7605163          	blez	s6,1180c <_vfprintf_r+0x230>
   124ae:	4c41                	li	s8,16
   124b0:	572e                	lw	a4,232(sp)
   124b2:	66e9                	lui	a3,0x1a
   124b4:	2b6c56e3          	bge	s8,s6,12f60 <_vfprintf_r+0x1984>
   124b8:	8656                	mv	a2,s5
   124ba:	4c9d                	li	s9,7
   124bc:	8aca                	mv	s5,s2
   124be:	d2868d93          	addi	s11,a3,-728 # 19d28 <zeroes.0>
   124c2:	8926                	mv	s2,s1
   124c4:	84da                	mv	s1,s6
   124c6:	8b32                	mv	s6,a2
   124c8:	a021                	j	124d0 <_vfprintf_r+0xef4>
   124ca:	34c1                	addiw	s1,s1,-16
   124cc:	4c9c5463          	bge	s8,s1,12994 <_vfprintf_r+0x13b8>
   124d0:	07c1                	addi	a5,a5,16
   124d2:	2705                	addiw	a4,a4,1
   124d4:	01bd3023          	sd	s11,0(s10)
   124d8:	018d3423          	sd	s8,8(s10)
   124dc:	f9be                	sd	a5,240(sp)
   124de:	d5ba                	sw	a4,232(sp)
   124e0:	0d41                	addi	s10,s10,16
   124e2:	feecd4e3          	bge	s9,a4,124ca <_vfprintf_r+0xeee>
   124e6:	65a2                	ld	a1,8(sp)
   124e8:	6502                	ld	a0,0(sp)
   124ea:	1190                	addi	a2,sp,224
   124ec:	0f0010ef          	jal	135dc <__sprint_r>
   124f0:	dc051be3          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   124f4:	77ce                	ld	a5,240(sp)
   124f6:	572e                	lw	a4,232(sp)
   124f8:	8d4e                	mv	s10,s3
   124fa:	bfc1                	j	124ca <_vfprintf_r+0xeee>
   124fc:	55ae                	lw	a1,232(sp)
   124fe:	baed                	j	11ef8 <_vfprintf_r+0x91c>
   12500:	00e976b3          	and	a3,s2,a4
   12504:	e8069f63          	bnez	a3,11ba2 <_vfprintf_r+0x5c6>
   12508:	010d3023          	sd	a6,0(s10)
   1250c:	00ed3423          	sd	a4,8(s10)
   12510:	f9e6                	sd	s9,240(sp)
   12512:	d5da                	sw	s6,232(sp)
   12514:	479d                	li	a5,7
   12516:	ef67d863          	bge	a5,s6,11c06 <_vfprintf_r+0x62a>
   1251a:	65a2                	ld	a1,8(sp)
   1251c:	6502                	ld	a0,0(sp)
   1251e:	1190                	addi	a2,sp,224
   12520:	0bc010ef          	jal	135dc <__sprint_r>
   12524:	da0511e3          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12528:	7cce                	ld	s9,240(sp)
   1252a:	5b2e                	lw	s6,232(sp)
   1252c:	8c4e                	mv	s8,s3
   1252e:	ed8ff06f          	j	11c06 <_vfprintf_r+0x62a>
   12532:	4c81                	li	s9,0
   12534:	4b01                	li	s6,0
   12536:	e082                	sd	zero,64(sp)
   12538:	e482                	sd	zero,72(sp)
   1253a:	fc02                	sd	zero,56(sp)
   1253c:	f002                	sd	zero,32(sp)
   1253e:	15c10813          	addi	a6,sp,348
   12542:	a44ff06f          	j	11786 <_vfprintf_r+0x1aa>
   12546:	7742                	ld	a4,48(sp)
   12548:	4785                	li	a5,1
   1254a:	eae7de63          	bge	a5,a4,11c06 <_vfprintf_r+0x62a>
   1254e:	47c5                	li	a5,17
   12550:	66e9                	lui	a3,0x1a
   12552:	6ce7d3e3          	bge	a5,a4,13418 <_vfprintf_r+0x1e3c>
   12556:	8656                	mv	a2,s5
   12558:	8766                	mv	a4,s9
   1255a:	8aa6                	mv	s5,s1
   1255c:	8cde                	mv	s9,s7
   1255e:	84ea                	mv	s1,s10
   12560:	8bca                	mv	s7,s2
   12562:	4dc1                	li	s11,16
   12564:	479d                	li	a5,7
   12566:	d2868913          	addi	s2,a3,-728 # 19d28 <zeroes.0>
   1256a:	8d32                	mv	s10,a2
   1256c:	a021                	j	12574 <_vfprintf_r+0xf98>
   1256e:	34c1                	addiw	s1,s1,-16
   12570:	4c9dda63          	bge	s11,s1,12a44 <_vfprintf_r+0x1468>
   12574:	0741                	addi	a4,a4,16
   12576:	2b05                	addiw	s6,s6,1
   12578:	012c3023          	sd	s2,0(s8)
   1257c:	01bc3423          	sd	s11,8(s8)
   12580:	f9ba                	sd	a4,240(sp)
   12582:	d5da                	sw	s6,232(sp)
   12584:	0c41                	addi	s8,s8,16
   12586:	ff67d4e3          	bge	a5,s6,1256e <_vfprintf_r+0xf92>
   1258a:	65a2                	ld	a1,8(sp)
   1258c:	6502                	ld	a0,0(sp)
   1258e:	1190                	addi	a2,sp,224
   12590:	04c010ef          	jal	135dc <__sprint_r>
   12594:	d20519e3          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12598:	774e                	ld	a4,240(sp)
   1259a:	5b2e                	lw	s6,232(sp)
   1259c:	8c4e                	mv	s8,s3
   1259e:	479d                	li	a5,7
   125a0:	b7f9                	j	1256e <_vfprintf_r+0xf92>
   125a2:	00197713          	andi	a4,s2,1
   125a6:	a6070363          	beqz	a4,1180c <_vfprintf_r+0x230>
   125aa:	b899                	j	11e00 <_vfprintf_r+0x824>
   125ac:	07a1                	addi	a5,a5,8
   125ae:	000ac303          	lbu	t1,0(s5)
   125b2:	ec3e                	sd	a5,24(sp)
   125b4:	962ff06f          	j	11716 <_vfprintf_r+0x13a>
   125b8:	86e2                	mv	a3,s8
   125ba:	4c01                	li	s8,0
   125bc:	9e0ff06f          	j	1179c <_vfprintf_r+0x1c0>
   125c0:	88e6                	mv	a7,s9
   125c2:	00088b9b          	sext.w	s7,a7
   125c6:	f002                	sd	zero,32(sp)
   125c8:	e082                	sd	zero,64(sp)
   125ca:	e482                	sd	zero,72(sp)
   125cc:	fc02                	sd	zero,56(sp)
   125ce:	9b8ff06f          	j	11786 <_vfprintf_r+0x1aa>
   125d2:	6762                	ld	a4,24(sp)
   125d4:	0a0103a3          	sb	zero,167(sp)
   125d8:	8f4a                	mv	t5,s2
   125da:	00073b83          	ld	s7,0(a4)
   125de:	a40b56e3          	bgez	s6,1202a <_vfprintf_r+0xa4e>
   125e2:	67e2                	ld	a5,24(sp)
   125e4:	4ca5                	li	s9,9
   125e6:	897a                	mv	s2,t5
   125e8:	07a1                	addi	a5,a5,8
   125ea:	ec3e                	sd	a5,24(sp)
   125ec:	8d7cf4e3          	bgeu	s9,s7,11eb4 <_vfprintf_r+0x8d8>
   125f0:	ccccd7b7          	lui	a5,0xccccd
   125f4:	ccd78793          	addi	a5,a5,-819 # ffffffffcccccccd <__BSS_END__+0xffffffffcccb08b5>
   125f8:	02079c13          	slli	s8,a5,0x20
   125fc:	15c10f93          	addi	t6,sp,348
   12600:	7366                	ld	t1,120(sp)
   12602:	9c3e                	add	s8,s8,a5
   12604:	877e                	mv	a4,t6
   12606:	40097893          	andi	a7,s2,1024
   1260a:	4601                	li	a2,0
   1260c:	a809                	j	1261e <_vfprintf_r+0x1042>
   1260e:	85de                	mv	a1,s7
   12610:	8742                	mv	a4,a6
   12612:	038bbbb3          	mulhu	s7,s7,s8
   12616:	003bdb93          	srli	s7,s7,0x3
   1261a:	04bcf363          	bgeu	s9,a1,12660 <_vfprintf_r+0x1084>
   1261e:	038bb6b3          	mulhu	a3,s7,s8
   12622:	fff70813          	addi	a6,a4,-1
   12626:	2605                	addiw	a2,a2,1
   12628:	85de                	mv	a1,s7
   1262a:	828d                	srli	a3,a3,0x3
   1262c:	00269793          	slli	a5,a3,0x2
   12630:	97b6                	add	a5,a5,a3
   12632:	0786                	slli	a5,a5,0x1
   12634:	40fb87b3          	sub	a5,s7,a5
   12638:	0307879b          	addiw	a5,a5,48
   1263c:	fef70fa3          	sb	a5,-1(a4)
   12640:	8742                	mv	a4,a6
   12642:	fc0888e3          	beqz	a7,12612 <_vfprintf_r+0x1036>
   12646:	00034783          	lbu	a5,0(t1)
   1264a:	f0178713          	addi	a4,a5,-255
   1264e:	8f91                	sub	a5,a5,a2
   12650:	00e03733          	snez	a4,a4
   12654:	0017b793          	seqz	a5,a5
   12658:	8ff9                	and	a5,a5,a4
   1265a:	dbd5                	beqz	a5,1260e <_vfprintf_r+0x1032>
   1265c:	297ceee3          	bltu	s9,s7,130f8 <_vfprintf_r+0x1b1c>
   12660:	fc9a                	sd	t1,120(sp)
   12662:	f832                	sd	a2,48(sp)
   12664:	410f8cbb          	subw	s9,t6,a6
   12668:	88da                	mv	a7,s6
   1266a:	019b5363          	bge	s6,s9,12670 <_vfprintf_r+0x1094>
   1266e:	88e6                	mv	a7,s9
   12670:	0a714603          	lbu	a2,167(sp)
   12674:	f002                	sd	zero,32(sp)
   12676:	e082                	sd	zero,64(sp)
   12678:	e482                	sd	zero,72(sp)
   1267a:	fc02                	sd	zero,56(sp)
   1267c:	00088b9b          	sext.w	s7,a7
   12680:	4681                	li	a3,0
   12682:	cc060463          	beqz	a2,11b4a <_vfprintf_r+0x56e>
   12686:	b0b5                	j	11ef2 <_vfprintf_r+0x916>
   12688:	88ca                	mv	a7,s2
   1268a:	b4b1                	j	120d6 <_vfprintf_r+0xafa>
   1268c:	629c                	ld	a5,0(a3)
   1268e:	66c2                	ld	a3,16(sp)
   12690:	e394                	sd	a3,0(a5)
   12692:	ec3a                	sd	a4,24(sp)
   12694:	80eff06f          	j	116a2 <_vfprintf_r+0xc6>
   12698:	67e2                	ld	a5,24(sp)
   1269a:	00878693          	addi	a3,a5,8
   1269e:	67e2                	ld	a5,24(sp)
   126a0:	897a                	mv	s2,t5
   126a2:	ec36                	sd	a3,24(sp)
   126a4:	639c                	ld	a5,0(a5)
   126a6:	8bbe                	mv	s7,a5
   126a8:	e28ff06f          	j	11cd0 <_vfprintf_r+0x6f4>
   126ac:	67e2                	ld	a5,24(sp)
   126ae:	07bd                	addi	a5,a5,15
   126b0:	9bc1                	andi	a5,a5,-16
   126b2:	01078713          	addi	a4,a5,16
   126b6:	6388                	ld	a0,0(a5)
   126b8:	678c                	ld	a1,8(a5)
   126ba:	ec3a                	sd	a4,24(sp)
   126bc:	9feff06f          	j	118ba <_vfprintf_r+0x2de>
   126c0:	4885                	li	a7,1
   126c2:	801ff06f          	j	11ec2 <_vfprintf_r+0x8e6>
   126c6:	65e9                	lui	a1,0x1a
   126c8:	ec32                	sd	a2,24(sp)
   126ca:	00296913          	ori	s2,s2,2
   126ce:	9e058593          	addi	a1,a1,-1568 # 199e0 <__clzdi2+0x82>
   126d2:	4601                	li	a2,0
   126d4:	4689                	li	a3,2
   126d6:	07800d93          	li	s11,120
   126da:	15c10f93          	addi	t6,sp,348
   126de:	887e                	mv	a6,t6
   126e0:	00f7f713          	andi	a4,a5,15
   126e4:	972e                	add	a4,a4,a1
   126e6:	00074703          	lbu	a4,0(a4)
   126ea:	8391                	srli	a5,a5,0x4
   126ec:	187d                	addi	a6,a6,-1
   126ee:	00e80023          	sb	a4,0(a6)
   126f2:	f7fd                	bnez	a5,126e0 <_vfprintf_r+0x1104>
   126f4:	410f8cbb          	subw	s9,t6,a6
   126f8:	88da                	mv	a7,s6
   126fa:	019b5363          	bge	s6,s9,12700 <_vfprintf_r+0x1124>
   126fe:	88e6                	mv	a7,s9
   12700:	f002                	sd	zero,32(sp)
   12702:	e082                	sd	zero,64(sp)
   12704:	e482                	sd	zero,72(sp)
   12706:	fc02                	sd	zero,56(sp)
   12708:	00088b9b          	sext.w	s7,a7
   1270c:	c2060f63          	beqz	a2,11b4a <_vfprintf_r+0x56e>
   12710:	fe2ff06f          	j	11ef2 <_vfprintf_r+0x916>
   12714:	8732                	mv	a4,a2
   12716:	00070c9b          	sext.w	s9,a4
   1271a:	cf9044e3          	bgtz	s9,12402 <_vfprintf_r+0xe26>
   1271e:	b9fd                	j	1241c <_vfprintf_r+0xe40>
   12720:	5b7d                	li	s6,-1
   12722:	8ab2                	mv	s5,a2
   12724:	ff9fe06f          	j	1171c <_vfprintf_r+0x140>
   12728:	001ac303          	lbu	t1,1(s5)
   1272c:	20096913          	ori	s2,s2,512
   12730:	0a85                	addi	s5,s5,1
   12732:	fe5fe06f          	j	11716 <_vfprintf_r+0x13a>
   12736:	65a2                	ld	a1,8(sp)
   12738:	6502                	ld	a0,0(sp)
   1273a:	1190                	addi	a2,sp,224
   1273c:	6a1000ef          	jal	135dc <__sprint_r>
   12740:	b80513e3          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12744:	77ce                	ld	a5,240(sp)
   12746:	8d4e                	mv	s10,s3
   12748:	ed6ff06f          	j	11e1e <_vfprintf_r+0x842>
   1274c:	001ac303          	lbu	t1,1(s5)
   12750:	02096913          	ori	s2,s2,32
   12754:	0a85                	addi	s5,s5,1
   12756:	fc1fe06f          	j	11716 <_vfprintf_r+0x13a>
   1275a:	65e9                	lui	a1,0x1a
   1275c:	9f858593          	addi	a1,a1,-1544 # 199f8 <__clzdi2+0x9a>
   12760:	6762                	ld	a4,24(sp)
   12762:	02097793          	andi	a5,s2,32
   12766:	00870613          	addi	a2,a4,8
   1276a:	c3f9                	beqz	a5,12830 <_vfprintf_r+0x1254>
   1276c:	631c                	ld	a5,0(a4)
   1276e:	00f03733          	snez	a4,a5
   12772:	00e976b3          	and	a3,s2,a4
   12776:	eae1                	bnez	a3,12846 <_vfprintf_r+0x126a>
   12778:	0a0103a3          	sb	zero,167(sp)
   1277c:	120b4163          	bltz	s6,1289e <_vfprintf_r+0x12c2>
   12780:	00eb6733          	or	a4,s6,a4
   12784:	b7f97913          	andi	s2,s2,-1153
   12788:	4681                	li	a3,0
   1278a:	a20710e3          	bnez	a4,121aa <_vfprintf_r+0xbce>
   1278e:	ec32                	sd	a2,24(sp)
   12790:	b075                	j	1203c <_vfprintf_r+0xa60>
   12792:	65e9                	lui	a1,0x1a
   12794:	9e058593          	addi	a1,a1,-1568 # 199e0 <__clzdi2+0x82>
   12798:	b7e1                	j	12760 <_vfprintf_r+0x1184>
   1279a:	4b01                	li	s6,0
   1279c:	b159                	j	12422 <_vfprintf_r+0xe46>
   1279e:	4799                	li	a5,6
   127a0:	88da                	mv	a7,s6
   127a2:	6567e463          	bltu	a5,s6,12dea <_vfprintf_r+0x180e>
   127a6:	00088b9b          	sext.w	s7,a7
   127aa:	6869                	lui	a6,0x1a
   127ac:	ec62                	sd	s8,24(sp)
   127ae:	8cde                	mv	s9,s7
   127b0:	a1080813          	addi	a6,a6,-1520 # 19a10 <__clzdi2+0xb2>
   127b4:	f002                	sd	zero,32(sp)
   127b6:	4b01                	li	s6,0
   127b8:	e082                	sd	zero,64(sp)
   127ba:	e482                	sd	zero,72(sp)
   127bc:	fc02                	sd	zero,56(sp)
   127be:	fc9fe06f          	j	11786 <_vfprintf_r+0x1aa>
   127c2:	4dc1                	li	s11,16
   127c4:	572e                	lw	a4,232(sp)
   127c6:	66e9                	lui	a3,0x1a
   127c8:	4d6ddce3          	bge	s11,s6,134a0 <_vfprintf_r+0x1ec4>
   127cc:	85ca                	mv	a1,s2
   127ce:	866a                	mv	a2,s10
   127d0:	8926                	mv	s2,s1
   127d2:	8d56                	mv	s10,s5
   127d4:	84da                	mv	s1,s6
   127d6:	4c9d                	li	s9,7
   127d8:	8ac2                	mv	s5,a6
   127da:	d2868c13          	addi	s8,a3,-728 # 19d28 <zeroes.0>
   127de:	8b2e                	mv	s6,a1
   127e0:	a021                	j	127e8 <_vfprintf_r+0x120c>
   127e2:	34c1                	addiw	s1,s1,-16
   127e4:	5c9dd263          	bge	s11,s1,12da8 <_vfprintf_r+0x17cc>
   127e8:	07c1                	addi	a5,a5,16
   127ea:	2705                	addiw	a4,a4,1
   127ec:	01863023          	sd	s8,0(a2)
   127f0:	01b63423          	sd	s11,8(a2)
   127f4:	f9be                	sd	a5,240(sp)
   127f6:	d5ba                	sw	a4,232(sp)
   127f8:	0641                	addi	a2,a2,16
   127fa:	feecd4e3          	bge	s9,a4,127e2 <_vfprintf_r+0x1206>
   127fe:	65a2                	ld	a1,8(sp)
   12800:	6502                	ld	a0,0(sp)
   12802:	1190                	addi	a2,sp,224
   12804:	5d9000ef          	jal	135dc <__sprint_r>
   12808:	aa051fe3          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   1280c:	77ce                	ld	a5,240(sp)
   1280e:	572e                	lw	a4,232(sp)
   12810:	864e                	mv	a2,s3
   12812:	bfc1                	j	127e2 <_vfprintf_r+0x1206>
   12814:	20097693          	andi	a3,s2,512
   12818:	0a0103a3          	sb	zero,167(sp)
   1281c:	67e2                	ld	a5,24(sp)
   1281e:	64068763          	beqz	a3,12e6c <_vfprintf_r+0x1890>
   12822:	0007cb83          	lbu	s7,0(a5)
   12826:	920b58e3          	bgez	s6,12156 <_vfprintf_r+0xb7a>
   1282a:	ec3a                	sd	a4,24(sp)
   1282c:	e82ff06f          	j	11eae <_vfprintf_r+0x8d2>
   12830:	01097793          	andi	a5,s2,16
   12834:	10078463          	beqz	a5,1293c <_vfprintf_r+0x1360>
   12838:	67e2                	ld	a5,24(sp)
   1283a:	639c                	ld	a5,0(a5)
   1283c:	00f03733          	snez	a4,a5
   12840:	00e976b3          	and	a3,s2,a4
   12844:	da95                	beqz	a3,12778 <_vfprintf_r+0x119c>
   12846:	03000713          	li	a4,48
   1284a:	0bb104a3          	sb	s11,169(sp)
   1284e:	0a0103a3          	sb	zero,167(sp)
   12852:	0ae10423          	sb	a4,168(sp)
   12856:	3c0b4163          	bltz	s6,12c18 <_vfprintf_r+0x163c>
   1285a:	b7f97f13          	andi	t5,s2,-1153
   1285e:	002f6913          	ori	s2,t5,2
   12862:	4689                	li	a3,2
   12864:	b299                	j	121aa <_vfprintf_r+0xbce>
   12866:	65a2                	ld	a1,8(sp)
   12868:	6502                	ld	a0,0(sp)
   1286a:	1190                	addi	a2,sp,224
   1286c:	fc42                	sd	a6,56(sp)
   1286e:	56f000ef          	jal	135dc <__sprint_r>
   12872:	a4051ae3          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12876:	7cce                	ld	s9,240(sp)
   12878:	5b2e                	lw	s6,232(sp)
   1287a:	7862                	ld	a6,56(sp)
   1287c:	8c4e                	mv	s8,s3
   1287e:	b38ff06f          	j	11bb6 <_vfprintf_r+0x5da>
   12882:	65a2                	ld	a1,8(sp)
   12884:	6502                	ld	a0,0(sp)
   12886:	1190                	addi	a2,sp,224
   12888:	fc42                	sd	a6,56(sp)
   1288a:	553000ef          	jal	135dc <__sprint_r>
   1288e:	a2051ce3          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12892:	7cce                	ld	s9,240(sp)
   12894:	5b2e                	lw	s6,232(sp)
   12896:	7862                	ld	a6,56(sp)
   12898:	8c4e                	mv	s8,s3
   1289a:	b38ff06f          	j	11bd2 <_vfprintf_r+0x5f6>
   1289e:	ec32                	sd	a2,24(sp)
   128a0:	bff97913          	andi	s2,s2,-1025
   128a4:	4601                	li	a2,0
   128a6:	bd15                	j	126da <_vfprintf_r+0x10fe>
   128a8:	65a2                	ld	a1,8(sp)
   128aa:	6502                	ld	a0,0(sp)
   128ac:	1190                	addi	a2,sp,224
   128ae:	f0c2                	sd	a6,96(sp)
   128b0:	52d000ef          	jal	135dc <__sprint_r>
   128b4:	a00519e3          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   128b8:	0a714703          	lbu	a4,167(sp)
   128bc:	77ce                	ld	a5,240(sp)
   128be:	7806                	ld	a6,96(sp)
   128c0:	16070563          	beqz	a4,12a2a <_vfprintf_r+0x144e>
   128c4:	86e2                	mv	a3,s8
   128c6:	572e                	lw	a4,232(sp)
   128c8:	4c01                	li	s8,0
   128ca:	8d4e                	mv	s10,s3
   128cc:	ed1fe06f          	j	1179c <_vfprintf_r+0x1c0>
   128d0:	572e                	lw	a4,232(sp)
   128d2:	66e9                	lui	a3,0x1a
   128d4:	a1868693          	addi	a3,a3,-1512 # 19a18 <__clzdi2+0xba>
   128d8:	00dd3023          	sd	a3,0(s10)
   128dc:	0785                	addi	a5,a5,1
   128de:	4685                	li	a3,1
   128e0:	2705                	addiw	a4,a4,1
   128e2:	00dd3423          	sd	a3,8(s10)
   128e6:	f9be                	sd	a5,240(sp)
   128e8:	d5ba                	sw	a4,232(sp)
   128ea:	469d                	li	a3,7
   128ec:	0d41                	addi	s10,s10,16
   128ee:	76e6cb63          	blt	a3,a4,13064 <_vfprintf_r+0x1a88>
   128f2:	7742                	ld	a4,48(sp)
   128f4:	8f51                	or	a4,a4,a2
   128f6:	50070963          	beqz	a4,12e08 <_vfprintf_r+0x182c>
   128fa:	66c6                	ld	a3,80(sp)
   128fc:	572e                	lw	a4,232(sp)
   128fe:	65e6                	ld	a1,88(sp)
   12900:	97b6                	add	a5,a5,a3
   12902:	2705                	addiw	a4,a4,1
   12904:	00dd3423          	sd	a3,8(s10)
   12908:	00bd3023          	sd	a1,0(s10)
   1290c:	f9be                	sd	a5,240(sp)
   1290e:	d5ba                	sw	a4,232(sp)
   12910:	469d                	li	a3,7
   12912:	0d41                	addi	s10,s10,16
   12914:	50e6cd63          	blt	a3,a4,12e2e <_vfprintf_r+0x1852>
   12918:	060641e3          	bltz	a2,1317a <_vfprintf_r+0x1b9e>
   1291c:	76c2                	ld	a3,48(sp)
   1291e:	2705                	addiw	a4,a4,1
   12920:	d5ba                	sw	a4,232(sp)
   12922:	97b6                	add	a5,a5,a3
   12924:	00dd3423          	sd	a3,8(s10)
   12928:	f9be                	sd	a5,240(sp)
   1292a:	010d3023          	sd	a6,0(s10)
   1292e:	469d                	li	a3,7
   12930:	00e6c463          	blt	a3,a4,12938 <_vfprintf_r+0x135c>
   12934:	ed7fe06f          	j	1180a <_vfprintf_r+0x22e>
   12938:	aeeff06f          	j	11c26 <_vfprintf_r+0x64a>
   1293c:	04097793          	andi	a5,s2,64
   12940:	12078663          	beqz	a5,12a6c <_vfprintf_r+0x1490>
   12944:	67e2                	ld	a5,24(sp)
   12946:	0007d783          	lhu	a5,0(a5)
   1294a:	b515                	j	1276e <_vfprintf_r+0x1192>
   1294c:	16f9                	addi	a3,a3,-2
   1294e:	40df8cbb          	subw	s9,t6,a3
   12952:	fee80fa3          	sb	a4,-1(a6)
   12956:	88da                	mv	a7,s6
   12958:	019b5363          	bge	s6,s9,1295e <_vfprintf_r+0x1382>
   1295c:	88e6                	mv	a7,s9
   1295e:	00088b9b          	sext.w	s7,a7
   12962:	8836                	mv	a6,a3
   12964:	f002                	sd	zero,32(sp)
   12966:	e082                	sd	zero,64(sp)
   12968:	e482                	sd	zero,72(sp)
   1296a:	fc02                	sd	zero,56(sp)
   1296c:	e1bfe06f          	j	11786 <_vfprintf_r+0x1aa>
   12970:	6502                	ld	a0,0(sp)
   12972:	ba7fd0ef          	jal	10518 <__sinit>
   12976:	ca3fe06f          	j	11618 <_vfprintf_r+0x3c>
   1297a:	65a2                	ld	a1,8(sp)
   1297c:	6502                	ld	a0,0(sp)
   1297e:	1190                	addi	a2,sp,224
   12980:	45d000ef          	jal	135dc <__sprint_r>
   12984:	940511e3          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12988:	77ce                	ld	a5,240(sp)
   1298a:	8d4e                	mv	s10,s3
   1298c:	c6cff06f          	j	11df8 <_vfprintf_r+0x81c>
   12990:	84ee                	mv	s1,s11
   12992:	ba1d                	j	122c8 <_vfprintf_r+0xcec>
   12994:	865a                	mv	a2,s6
   12996:	86ee                	mv	a3,s11
   12998:	8b26                	mv	s6,s1
   1299a:	84ca                	mv	s1,s2
   1299c:	8956                	mv	s2,s5
   1299e:	8ab2                	mv	s5,a2
   129a0:	97da                	add	a5,a5,s6
   129a2:	2705                	addiw	a4,a4,1
   129a4:	f9be                	sd	a5,240(sp)
   129a6:	d5ba                	sw	a4,232(sp)
   129a8:	00dd3023          	sd	a3,0(s10)
   129ac:	016d3423          	sd	s6,8(s10)
   129b0:	469d                	li	a3,7
   129b2:	00e6c463          	blt	a3,a4,129ba <_vfprintf_r+0x13de>
   129b6:	e55fe06f          	j	1180a <_vfprintf_r+0x22e>
   129ba:	a6cff06f          	j	11c26 <_vfprintf_r+0x64a>
   129be:	654e                	ld	a0,208(sp)
   129c0:	65ee                	ld	a1,216(sp)
   129c2:	4601                	li	a2,0
   129c4:	4681                	li	a3,0
   129c6:	f7f97913          	andi	s2,s2,-129
   129ca:	6cb050ef          	jal	18894 <__letf2>
   129ce:	6e054963          	bltz	a0,130c0 <_vfprintf_r+0x1ae4>
   129d2:	04700713          	li	a4,71
   129d6:	0a714783          	lbu	a5,167(sp)
   129da:	51b74663          	blt	a4,s11,12ee6 <_vfprintf_r+0x190a>
   129de:	6869                	lui	a6,0x1a
   129e0:	9c080813          	addi	a6,a6,-1600 # 199c0 <__clzdi2+0x62>
   129e4:	10079663          	bnez	a5,12af0 <_vfprintf_r+0x1514>
   129e8:	4c8d                	li	s9,3
   129ea:	8be6                	mv	s7,s9
   129ec:	b3e1                	j	127b4 <_vfprintf_r+0x11d8>
   129ee:	77ce                	ld	a5,240(sp)
   129f0:	64a2                	ld	s1,8(sp)
   129f2:	8e0780e3          	beqz	a5,122d2 <_vfprintf_r+0xcf6>
   129f6:	6502                	ld	a0,0(sp)
   129f8:	1190                	addi	a2,sp,224
   129fa:	85a6                	mv	a1,s1
   129fc:	3e1000ef          	jal	135dc <__sprint_r>
   12a00:	b8c9                	j	122d2 <_vfprintf_r+0xcf6>
   12a02:	8542                	mv	a0,a6
   12a04:	ec42                	sd	a6,24(sp)
   12a06:	8fcfe0ef          	jal	10b02 <strlen>
   12a0a:	00050c9b          	sext.w	s9,a0
   12a0e:	6862                	ld	a6,24(sp)
   12a10:	87e6                	mv	a5,s9
   12a12:	4c0cc863          	bltz	s9,12ee2 <_vfprintf_r+0x1906>
   12a16:	0a714703          	lbu	a4,167(sp)
   12a1a:	00078b9b          	sext.w	s7,a5
   12a1e:	a6070d63          	beqz	a4,11c98 <_vfprintf_r+0x6bc>
   12a22:	00178b9b          	addiw	s7,a5,1
   12a26:	ec62                	sd	s8,24(sp)
   12a28:	b371                	j	127b4 <_vfprintf_r+0x11d8>
   12a2a:	420c0e63          	beqz	s8,12e66 <_vfprintf_r+0x188a>
   12a2e:	572e                	lw	a4,232(sp)
   12a30:	4c01                	li	s8,0
   12a32:	8d4e                	mv	s10,s3
   12a34:	d8bfe06f          	j	117be <_vfprintf_r+0x1e2>
   12a38:	ec32                	sd	a2,24(sp)
   12a3a:	4689                	li	a3,2
   12a3c:	07800d93          	li	s11,120
   12a40:	dfcff06f          	j	1203c <_vfprintf_r+0xa60>
   12a44:	87ea                	mv	a5,s10
   12a46:	86ca                	mv	a3,s2
   12a48:	8d26                	mv	s10,s1
   12a4a:	895e                	mv	s2,s7
   12a4c:	84d6                	mv	s1,s5
   12a4e:	8be6                	mv	s7,s9
   12a50:	8abe                	mv	s5,a5
   12a52:	8cba                	mv	s9,a4
   12a54:	9cea                	add	s9,s9,s10
   12a56:	2b05                	addiw	s6,s6,1
   12a58:	f9e6                	sd	s9,240(sp)
   12a5a:	d5da                	sw	s6,232(sp)
   12a5c:	00dc3023          	sd	a3,0(s8)
   12a60:	01ac3423          	sd	s10,8(s8)
   12a64:	479d                	li	a5,7
   12a66:	9967df63          	bge	a5,s6,11c04 <_vfprintf_r+0x628>
   12a6a:	bc45                	j	1251a <_vfprintf_r+0xf3e>
   12a6c:	20097793          	andi	a5,s2,512
   12a70:	42078763          	beqz	a5,12e9e <_vfprintf_r+0x18c2>
   12a74:	67e2                	ld	a5,24(sp)
   12a76:	0007c783          	lbu	a5,0(a5)
   12a7a:	b9d5                	j	1276e <_vfprintf_r+0x1192>
   12a7c:	20097793          	andi	a5,s2,512
   12a80:	40078b63          	beqz	a5,12e96 <_vfprintf_r+0x18ba>
   12a84:	018b9b9b          	slliw	s7,s7,0x18
   12a88:	418bdb9b          	sraiw	s7,s7,0x18
   12a8c:	ec36                	sd	a3,24(sp)
   12a8e:	87de                	mv	a5,s7
   12a90:	a40ff06f          	j	11cd0 <_vfprintf_r+0x6f4>
   12a94:	20097793          	andi	a5,s2,512
   12a98:	3e078863          	beqz	a5,12e88 <_vfprintf_r+0x18ac>
   12a9c:	67e2                	ld	a5,24(sp)
   12a9e:	88ca                	mv	a7,s2
   12aa0:	ec36                	sd	a3,24(sp)
   12aa2:	0007c703          	lbu	a4,0(a5)
   12aa6:	e36ff06f          	j	120dc <_vfprintf_r+0xb00>
   12aaa:	04097793          	andi	a5,s2,64
   12aae:	3e079c63          	bnez	a5,12ea6 <_vfprintf_r+0x18ca>
   12ab2:	67e2                	ld	a5,24(sp)
   12ab4:	20097f13          	andi	t5,s2,512
   12ab8:	66c2                	ld	a3,16(sp)
   12aba:	639c                	ld	a5,0(a5)
   12abc:	7e0f0c63          	beqz	t5,132b4 <_vfprintf_r+0x1cd8>
   12ac0:	00d78023          	sb	a3,0(a5)
   12ac4:	ec3a                	sd	a4,24(sp)
   12ac6:	bddfe06f          	j	116a2 <_vfprintf_r+0xc6>
   12aca:	67ee                	ld	a5,216(sp)
   12acc:	f7f97913          	andi	s2,s2,-129
   12ad0:	03f7d713          	srli	a4,a5,0x3f
   12ad4:	fc3a                	sd	a4,56(sp)
   12ad6:	3e07d063          	bgez	a5,12eb6 <_vfprintf_r+0x18da>
   12ada:	02d00793          	li	a5,45
   12ade:	0af103a3          	sb	a5,167(sp)
   12ae2:	04700793          	li	a5,71
   12ae6:	7fb7d063          	bge	a5,s11,132c6 <_vfprintf_r+0x1cea>
   12aea:	6869                	lui	a6,0x1a
   12aec:	9d880813          	addi	a6,a6,-1576 # 199d8 <__clzdi2+0x7a>
   12af0:	f002                	sd	zero,32(sp)
   12af2:	4c8d                	li	s9,3
   12af4:	4b01                	li	s6,0
   12af6:	e082                	sd	zero,64(sp)
   12af8:	e482                	sd	zero,72(sp)
   12afa:	fc02                	sd	zero,56(sp)
   12afc:	4b91                	li	s7,4
   12afe:	c89fe06f          	j	11786 <_vfprintf_r+0x1aa>
   12b02:	10096713          	ori	a4,s2,256
   12b06:	57fd                	li	a5,-1
   12b08:	e13a                	sd	a4,128(sp)
   12b0a:	6c4e                	ld	s8,208(sp)
   12b0c:	6cee                	ld	s9,216(sp)
   12b0e:	40fb0863          	beq	s6,a5,12f1e <_vfprintf_r+0x1942>
   12b12:	fb9b8693          	addi	a3,s7,-71
   12b16:	0016b693          	seqz	a3,a3
   12b1a:	001b3713          	seqz	a4,s6
   12b1e:	8f75                	and	a4,a4,a3
   12b20:	f082                	sd	zero,96(sp)
   12b22:	02071ee3          	bnez	a4,1335e <_vfprintf_r+0x1d82>
   12b26:	000cd863          	bgez	s9,12b36 <_vfprintf_r+0x155a>
   12b2a:	17fe                	slli	a5,a5,0x3f
   12b2c:	00fcccb3          	xor	s9,s9,a5
   12b30:	02d00793          	li	a5,45
   12b34:	f0be                	sd	a5,96(sp)
   12b36:	04600793          	li	a5,70
   12b3a:	42fb9b63          	bne	s7,a5,12f70 <_vfprintf_r+0x1994>
   12b3e:	6502                	ld	a0,0(sp)
   12b40:	0b410813          	addi	a6,sp,180
   12b44:	191c                	addi	a5,sp,176
   12b46:	875a                	mv	a4,s6
   12b48:	468d                	li	a3,3
   12b4a:	0c810893          	addi	a7,sp,200
   12b4e:	85e2                	mv	a1,s8
   12b50:	8666                	mv	a2,s9
   12b52:	411010ef          	jal	14762 <_ldtoa_r>
   12b56:	00054683          	lbu	a3,0(a0)
   12b5a:	03000713          	li	a4,48
   12b5e:	882a                	mv	a6,a0
   12b60:	016507b3          	add	a5,a0,s6
   12b64:	02e685e3          	beq	a3,a4,1338e <_vfprintf_r+0x1db2>
   12b68:	574a                	lw	a4,176(sp)
   12b6a:	00e788b3          	add	a7,a5,a4
   12b6e:	8562                	mv	a0,s8
   12b70:	85e6                	mv	a1,s9
   12b72:	4601                	li	a2,0
   12b74:	4681                	li	a3,0
   12b76:	f842                	sd	a6,48(sp)
   12b78:	f046                	sd	a7,32(sp)
   12b7a:	3cb050ef          	jal	18744 <__eqtf2>
   12b7e:	7882                	ld	a7,32(sp)
   12b80:	7842                	ld	a6,48(sp)
   12b82:	7c050863          	beqz	a0,13352 <_vfprintf_r+0x1d76>
   12b86:	6fae                	ld	t6,200(sp)
   12b88:	151ffae3          	bgeu	t6,a7,134dc <_vfprintf_r+0x1f00>
   12b8c:	03000713          	li	a4,48
   12b90:	001f8793          	addi	a5,t6,1
   12b94:	e5be                	sd	a5,200(sp)
   12b96:	00ef8023          	sb	a4,0(t6)
   12b9a:	6fae                	ld	t6,200(sp)
   12b9c:	ff1feae3          	bltu	t6,a7,12b90 <_vfprintf_r+0x15b4>
   12ba0:	410f8fb3          	sub	t6,t6,a6
   12ba4:	000f871b          	sext.w	a4,t6
   12ba8:	f83a                	sd	a4,48(sp)
   12baa:	574a                	lw	a4,176(sp)
   12bac:	04700793          	li	a5,71
   12bb0:	fc3a                	sd	a4,56(sp)
   12bb2:	40fb8363          	beq	s7,a5,12fb8 <_vfprintf_r+0x19dc>
   12bb6:	04600793          	li	a5,70
   12bba:	40fb9863          	bne	s7,a5,12fca <_vfprintf_r+0x19ee>
   12bbe:	00197d93          	andi	s11,s2,1
   12bc2:	01bb6db3          	or	s11,s6,s11
   12bc6:	77e2                	ld	a5,56(sp)
   12bc8:	000d871b          	sext.w	a4,s11
   12bcc:	e4ba                	sd	a4,72(sp)
   12bce:	04f059e3          	blez	a5,13420 <_vfprintf_r+0x1e44>
   12bd2:	8cbe                	mv	s9,a5
   12bd4:	06600d93          	li	s11,102
   12bd8:	c711                	beqz	a4,12be4 <_vfprintf_r+0x1608>
   12bda:	00fb0fbb          	addw	t6,s6,a5
   12bde:	67c6                	ld	a5,80(sp)
   12be0:	00ff8cbb          	addw	s9,t6,a5
   12be4:	40097793          	andi	a5,s2,1024
   12be8:	e4be                	sd	a5,72(sp)
   12bea:	6e079563          	bnez	a5,132d4 <_vfprintf_r+0x1cf8>
   12bee:	87e6                	mv	a5,s9
   12bf0:	000cd363          	bgez	s9,12bf6 <_vfprintf_r+0x161a>
   12bf4:	4781                	li	a5,0
   12bf6:	7706                	ld	a4,96(sp)
   12bf8:	00078b9b          	sext.w	s7,a5
   12bfc:	040704e3          	beqz	a4,13444 <_vfprintf_r+0x1e68>
   12c00:	02d00713          	li	a4,45
   12c04:	690a                	ld	s2,128(sp)
   12c06:	0ae103a3          	sb	a4,167(sp)
   12c0a:	00178b9b          	addiw	s7,a5,1
   12c0e:	4b01                	li	s6,0
   12c10:	e082                	sd	zero,64(sp)
   12c12:	f002                	sd	zero,32(sp)
   12c14:	b73fe06f          	j	11786 <_vfprintf_r+0x1aa>
   12c18:	bff97f13          	andi	t5,s2,-1025
   12c1c:	ec32                	sd	a2,24(sp)
   12c1e:	002f6913          	ori	s2,t5,2
   12c22:	4601                	li	a2,0
   12c24:	4689                	li	a3,2
   12c26:	bc55                	j	126da <_vfprintf_r+0x10fe>
   12c28:	65a6                	ld	a1,72(sp)
   12c2a:	6506                	ld	a0,64(sp)
   12c2c:	00a5e733          	or	a4,a1,a0
   12c30:	0e070ee3          	beqz	a4,1352c <_vfprintf_r+0x1f50>
   12c34:	7742                	ld	a4,48(sp)
   12c36:	866a                	mv	a2,s10
   12c38:	e95e                	sd	s7,144(sp)
   12c3a:	8d66                	mv	s10,s9
   12c3c:	6baa                	ld	s7,136(sp)
   12c3e:	7ce6                	ld	s9,120(sp)
   12c40:	66e9                	lui	a3,0x1a
   12c42:	e4a6                	sd	s1,72(sp)
   12c44:	e14a                	sd	s2,128(sp)
   12c46:	ed56                	sd	s5,152(sp)
   12c48:	d2868693          	addi	a3,a3,-728 # 19d28 <zeroes.0>
   12c4c:	4d9d                	li	s11,7
   12c4e:	4c41                	li	s8,16
   12c50:	f0c2                	sd	a6,96(sp)
   12c52:	892e                	mv	s2,a1
   12c54:	8aaa                	mv	s5,a0
   12c56:	00e804b3          	add	s1,a6,a4
   12c5a:	080a8963          	beqz	s5,12cec <_vfprintf_r+0x1710>
   12c5e:	3afd                	addiw	s5,s5,-1
   12c60:	572e                	lw	a4,232(sp)
   12c62:	75c6                	ld	a1,112(sp)
   12c64:	97de                	add	a5,a5,s7
   12c66:	2705                	addiw	a4,a4,1
   12c68:	e20c                	sd	a1,0(a2)
   12c6a:	01763423          	sd	s7,8(a2)
   12c6e:	f9be                	sd	a5,240(sp)
   12c70:	d5ba                	sw	a4,232(sp)
   12c72:	0641                	addi	a2,a2,16
   12c74:	0eedcb63          	blt	s11,a4,12d6a <_vfprintf_r+0x178e>
   12c78:	000cc583          	lbu	a1,0(s9)
   12c7c:	41a48fb3          	sub	t6,s1,s10
   12c80:	000f851b          	sext.w	a0,t6
   12c84:	0005881b          	sext.w	a6,a1
   12c88:	8726                	mv	a4,s1
   12c8a:	00a5d363          	bge	a1,a0,12c90 <_vfprintf_r+0x16b4>
   12c8e:	8fc2                	mv	t6,a6
   12c90:	000f8b1b          	sext.w	s6,t6
   12c94:	03605163          	blez	s6,12cb6 <_vfprintf_r+0x16da>
   12c98:	55ae                	lw	a1,232(sp)
   12c9a:	97da                	add	a5,a5,s6
   12c9c:	f9be                	sd	a5,240(sp)
   12c9e:	2585                	addiw	a1,a1,1
   12ca0:	01a63023          	sd	s10,0(a2)
   12ca4:	01663423          	sd	s6,8(a2)
   12ca8:	d5ae                	sw	a1,232(sp)
   12caa:	0cbdcd63          	blt	s11,a1,12d84 <_vfprintf_r+0x17a8>
   12cae:	000cc583          	lbu	a1,0(s9)
   12cb2:	0641                	addi	a2,a2,16
   12cb4:	882e                	mv	a6,a1
   12cb6:	855a                	mv	a0,s6
   12cb8:	000b5363          	bgez	s6,12cbe <_vfprintf_r+0x16e2>
   12cbc:	4501                	li	a0,0
   12cbe:	40a80b3b          	subw	s6,a6,a0
   12cc2:	03604863          	bgtz	s6,12cf2 <_vfprintf_r+0x1716>
   12cc6:	9d2e                	add	s10,s10,a1
   12cc8:	012025b3          	sgtz	a1,s2
   12ccc:	00bae5b3          	or	a1,s5,a1
   12cd0:	f5c9                	bnez	a1,12c5a <_vfprintf_r+0x167e>
   12cd2:	64a6                	ld	s1,72(sp)
   12cd4:	7806                	ld	a6,96(sp)
   12cd6:	690a                	ld	s2,128(sp)
   12cd8:	6bca                	ld	s7,144(sp)
   12cda:	6aea                	ld	s5,152(sp)
   12cdc:	fce6                	sd	s9,120(sp)
   12cde:	8cea                	mv	s9,s10
   12ce0:	8d32                	mv	s10,a2
   12ce2:	f5977c63          	bgeu	a4,s9,1243a <_vfprintf_r+0xe5e>
   12ce6:	8cba                	mv	s9,a4
   12ce8:	f52ff06f          	j	1243a <_vfprintf_r+0xe5e>
   12cec:	1cfd                	addi	s9,s9,-1
   12cee:	397d                	addiw	s2,s2,-1
   12cf0:	bf85                	j	12c60 <_vfprintf_r+0x1684>
   12cf2:	6fe9                	lui	t6,0x1a
   12cf4:	55ae                	lw	a1,232(sp)
   12cf6:	d28f8f93          	addi	t6,t6,-728 # 19d28 <zeroes.0>
   12cfa:	056c5a63          	bge	s8,s6,12d4e <_vfprintf_r+0x1772>
   12cfe:	fc3a                	sd	a4,56(sp)
   12d00:	8726                	mv	a4,s1
   12d02:	e0b6                	sd	a3,64(sp)
   12d04:	84da                	mv	s1,s6
   12d06:	8b3a                	mv	s6,a4
   12d08:	a021                	j	12d10 <_vfprintf_r+0x1734>
   12d0a:	34c1                	addiw	s1,s1,-16
   12d0c:	029c5c63          	bge	s8,s1,12d44 <_vfprintf_r+0x1768>
   12d10:	07c1                	addi	a5,a5,16
   12d12:	2585                	addiw	a1,a1,1
   12d14:	e214                	sd	a3,0(a2)
   12d16:	01863423          	sd	s8,8(a2)
   12d1a:	f9be                	sd	a5,240(sp)
   12d1c:	d5ae                	sw	a1,232(sp)
   12d1e:	0641                	addi	a2,a2,16
   12d20:	febdd5e3          	bge	s11,a1,12d0a <_vfprintf_r+0x172e>
   12d24:	65a2                	ld	a1,8(sp)
   12d26:	6502                	ld	a0,0(sp)
   12d28:	1190                	addi	a2,sp,224
   12d2a:	0b3000ef          	jal	135dc <__sprint_r>
   12d2e:	d8051c63          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12d32:	6769                	lui	a4,0x1a
   12d34:	34c1                	addiw	s1,s1,-16
   12d36:	77ce                	ld	a5,240(sp)
   12d38:	55ae                	lw	a1,232(sp)
   12d3a:	864e                	mv	a2,s3
   12d3c:	d2870693          	addi	a3,a4,-728 # 19d28 <zeroes.0>
   12d40:	fc9c48e3          	blt	s8,s1,12d10 <_vfprintf_r+0x1734>
   12d44:	7762                	ld	a4,56(sp)
   12d46:	6f86                	ld	t6,64(sp)
   12d48:	855a                	mv	a0,s6
   12d4a:	8b26                	mv	s6,s1
   12d4c:	84aa                	mv	s1,a0
   12d4e:	97da                	add	a5,a5,s6
   12d50:	2585                	addiw	a1,a1,1
   12d52:	f9be                	sd	a5,240(sp)
   12d54:	d5ae                	sw	a1,232(sp)
   12d56:	01f63023          	sd	t6,0(a2)
   12d5a:	01663423          	sd	s6,8(a2)
   12d5e:	34bdc063          	blt	s11,a1,1309e <_vfprintf_r+0x1ac2>
   12d62:	000cc583          	lbu	a1,0(s9)
   12d66:	0641                	addi	a2,a2,16
   12d68:	bfb9                	j	12cc6 <_vfprintf_r+0x16ea>
   12d6a:	65a2                	ld	a1,8(sp)
   12d6c:	6502                	ld	a0,0(sp)
   12d6e:	1190                	addi	a2,sp,224
   12d70:	06d000ef          	jal	135dc <__sprint_r>
   12d74:	d4051963          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12d78:	6769                	lui	a4,0x1a
   12d7a:	77ce                	ld	a5,240(sp)
   12d7c:	864e                	mv	a2,s3
   12d7e:	d2870693          	addi	a3,a4,-728 # 19d28 <zeroes.0>
   12d82:	bddd                	j	12c78 <_vfprintf_r+0x169c>
   12d84:	65a2                	ld	a1,8(sp)
   12d86:	6502                	ld	a0,0(sp)
   12d88:	1190                	addi	a2,sp,224
   12d8a:	fc3a                	sd	a4,56(sp)
   12d8c:	051000ef          	jal	135dc <__sprint_r>
   12d90:	d2051b63          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12d94:	000cc583          	lbu	a1,0(s9)
   12d98:	66e9                	lui	a3,0x1a
   12d9a:	77ce                	ld	a5,240(sp)
   12d9c:	7762                	ld	a4,56(sp)
   12d9e:	864e                	mv	a2,s3
   12da0:	882e                	mv	a6,a1
   12da2:	d2868693          	addi	a3,a3,-728 # 19d28 <zeroes.0>
   12da6:	bf01                	j	12cb6 <_vfprintf_r+0x16da>
   12da8:	85da                	mv	a1,s6
   12daa:	8856                	mv	a6,s5
   12dac:	8b26                	mv	s6,s1
   12dae:	8aea                	mv	s5,s10
   12db0:	84ca                	mv	s1,s2
   12db2:	8d32                	mv	s10,a2
   12db4:	86e2                	mv	a3,s8
   12db6:	892e                	mv	s2,a1
   12db8:	97da                	add	a5,a5,s6
   12dba:	2705                	addiw	a4,a4,1
   12dbc:	00dd3023          	sd	a3,0(s10)
   12dc0:	016d3423          	sd	s6,8(s10)
   12dc4:	f9be                	sd	a5,240(sp)
   12dc6:	d5ba                	sw	a4,232(sp)
   12dc8:	469d                	li	a3,7
   12dca:	0d41                	addi	s10,s10,16
   12dcc:	e6e6d063          	bge	a3,a4,1242c <_vfprintf_r+0xe50>
   12dd0:	65a2                	ld	a1,8(sp)
   12dd2:	6502                	ld	a0,0(sp)
   12dd4:	1190                	addi	a2,sp,224
   12dd6:	f0c2                	sd	a6,96(sp)
   12dd8:	005000ef          	jal	135dc <__sprint_r>
   12ddc:	ce051563          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12de0:	77ce                	ld	a5,240(sp)
   12de2:	7806                	ld	a6,96(sp)
   12de4:	8d4e                	mv	s10,s3
   12de6:	e46ff06f          	j	1242c <_vfprintf_r+0xe50>
   12dea:	88be                	mv	a7,a5
   12dec:	ba6d                	j	127a6 <_vfprintf_r+0x11ca>
   12dee:	65a2                	ld	a1,8(sp)
   12df0:	6502                	ld	a0,0(sp)
   12df2:	1190                	addi	a2,sp,224
   12df4:	f0c2                	sd	a6,96(sp)
   12df6:	7e6000ef          	jal	135dc <__sprint_r>
   12dfa:	cc051663          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12dfe:	77ce                	ld	a5,240(sp)
   12e00:	7806                	ld	a6,96(sp)
   12e02:	8d4e                	mv	s10,s3
   12e04:	e18ff06f          	j	1241c <_vfprintf_r+0xe40>
   12e08:	00197713          	andi	a4,s2,1
   12e0c:	e319                	bnez	a4,12e12 <_vfprintf_r+0x1836>
   12e0e:	9fffe06f          	j	1180c <_vfprintf_r+0x230>
   12e12:	66c6                	ld	a3,80(sp)
   12e14:	572e                	lw	a4,232(sp)
   12e16:	6666                	ld	a2,88(sp)
   12e18:	97b6                	add	a5,a5,a3
   12e1a:	2705                	addiw	a4,a4,1
   12e1c:	00dd3423          	sd	a3,8(s10)
   12e20:	f9be                	sd	a5,240(sp)
   12e22:	00cd3023          	sd	a2,0(s10)
   12e26:	d5ba                	sw	a4,232(sp)
   12e28:	469d                	li	a3,7
   12e2a:	26e6d863          	bge	a3,a4,1309a <_vfprintf_r+0x1abe>
   12e2e:	65a2                	ld	a1,8(sp)
   12e30:	6502                	ld	a0,0(sp)
   12e32:	1190                	addi	a2,sp,224
   12e34:	fc42                	sd	a6,56(sp)
   12e36:	7a6000ef          	jal	135dc <__sprint_r>
   12e3a:	c8051663          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   12e3e:	564a                	lw	a2,176(sp)
   12e40:	77ce                	ld	a5,240(sp)
   12e42:	572e                	lw	a4,232(sp)
   12e44:	7862                	ld	a6,56(sp)
   12e46:	8d4e                	mv	s10,s3
   12e48:	bcc1                	j	12918 <_vfprintf_r+0x133c>
   12e4a:	00d80c33          	add	s8,a6,a3
   12e4e:	419c0c33          	sub	s8,s8,s9
   12e52:	41668b3b          	subw	s6,a3,s6
   12e56:	000c071b          	sext.w	a4,s8
   12e5a:	00eb5363          	bge	s6,a4,12e60 <_vfprintf_r+0x1884>
   12e5e:	8c5a                	mv	s8,s6
   12e60:	2c01                	sext.w	s8,s8
   12e62:	e3cff06f          	j	1249e <_vfprintf_r+0xec2>
   12e66:	8d4e                	mv	s10,s3
   12e68:	97bfe06f          	j	117e2 <_vfprintf_r+0x206>
   12e6c:	0007eb83          	lwu	s7,0(a5)
   12e70:	9a0b4de3          	bltz	s6,1282a <_vfprintf_r+0x124e>
   12e74:	017b67b3          	or	a5,s6,s7
   12e78:	ec3a                	sd	a4,24(sp)
   12e7a:	f7f97913          	andi	s2,s2,-129
   12e7e:	c399                	beqz	a5,12e84 <_vfprintf_r+0x18a8>
   12e80:	82eff06f          	j	11eae <_vfprintf_r+0x8d2>
   12e84:	9b8ff06f          	j	1203c <_vfprintf_r+0xa60>
   12e88:	67e2                	ld	a5,24(sp)
   12e8a:	88ca                	mv	a7,s2
   12e8c:	ec36                	sd	a3,24(sp)
   12e8e:	0007e703          	lwu	a4,0(a5)
   12e92:	a4aff06f          	j	120dc <_vfprintf_r+0xb00>
   12e96:	ec36                	sd	a3,24(sp)
   12e98:	87de                	mv	a5,s7
   12e9a:	e37fe06f          	j	11cd0 <_vfprintf_r+0x6f4>
   12e9e:	67e2                	ld	a5,24(sp)
   12ea0:	0007e783          	lwu	a5,0(a5)
   12ea4:	b0e9                	j	1276e <_vfprintf_r+0x1192>
   12ea6:	67e2                	ld	a5,24(sp)
   12ea8:	66c2                	ld	a3,16(sp)
   12eaa:	ec3a                	sd	a4,24(sp)
   12eac:	639c                	ld	a5,0(a5)
   12eae:	00d79023          	sh	a3,0(a5)
   12eb2:	ff0fe06f          	j	116a2 <_vfprintf_r+0xc6>
   12eb6:	04700713          	li	a4,71
   12eba:	0a714783          	lbu	a5,167(sp)
   12ebe:	49b75363          	bge	a4,s11,13344 <_vfprintf_r+0x1d68>
   12ec2:	6869                	lui	a6,0x1a
   12ec4:	9d880813          	addi	a6,a6,-1576 # 199d8 <__clzdi2+0x7a>
   12ec8:	64079a63          	bnez	a5,1351c <_vfprintf_r+0x1f40>
   12ecc:	4c8d                	li	s9,3
   12ece:	8be6                	mv	s7,s9
   12ed0:	4b01                	li	s6,0
   12ed2:	e082                	sd	zero,64(sp)
   12ed4:	e482                	sd	zero,72(sp)
   12ed6:	f002                	sd	zero,32(sp)
   12ed8:	8affe06f          	j	11786 <_vfprintf_r+0x1aa>
   12edc:	4701                	li	a4,0
   12ede:	db1fe06f          	j	11c8e <_vfprintf_r+0x6b2>
   12ee2:	4781                	li	a5,0
   12ee4:	be0d                	j	12a16 <_vfprintf_r+0x143a>
   12ee6:	6869                	lui	a6,0x1a
   12ee8:	9c880813          	addi	a6,a6,-1592 # 199c8 <__clzdi2+0x6a>
   12eec:	bce5                	j	129e4 <_vfprintf_r+0x1408>
   12eee:	6502                	ld	a0,0(sp)
   12ef0:	001b059b          	addiw	a1,s6,1
   12ef4:	898fe0ef          	jal	10f8c <_malloc_r>
   12ef8:	882a                	mv	a6,a0
   12efa:	60050463          	beqz	a0,13502 <_vfprintf_r+0x1f26>
   12efe:	65ee                	ld	a1,216(sp)
   12f00:	f042                	sd	a6,32(sp)
   12f02:	f082                	sd	zero,96(sp)
   12f04:	654e                	ld	a0,208(sp)
   12f06:	0005c463          	bltz	a1,12f0e <_vfprintf_r+0x1932>
   12f0a:	a1dfe06f          	j	11926 <_vfprintf_r+0x34a>
   12f0e:	57fd                	li	a5,-1
   12f10:	17fe                	slli	a5,a5,0x3f
   12f12:	8dbd                	xor	a1,a1,a5
   12f14:	02d00793          	li	a5,45
   12f18:	f0be                	sd	a5,96(sp)
   12f1a:	a0dfe06f          	j	11926 <_vfprintf_r+0x34a>
   12f1e:	520cc863          	bltz	s9,1344e <_vfprintf_r+0x1e72>
   12f22:	f082                	sd	zero,96(sp)
   12f24:	4b19                	li	s6,6
   12f26:	b901                	j	12b36 <_vfprintf_r+0x155a>
   12f28:	07800793          	li	a5,120
   12f2c:	9d7fe06f          	j	11902 <_vfprintf_r+0x326>
   12f30:	02d00793          	li	a5,45
   12f34:	0af10ca3          	sb	a5,185(sp)
   12f38:	5761                	li	a4,-8
   12f3a:	4785                	li	a5,1
   12f3c:	9f95                	subw	a5,a5,a3
   12f3e:	00e6d463          	bge	a3,a4,12f46 <_vfprintf_r+0x196a>
   12f42:	b4bfe06f          	j	11a8c <_vfprintf_r+0x4b0>
   12f46:	0ba10713          	addi	a4,sp,186
   12f4a:	0307879b          	addiw	a5,a5,48
   12f4e:	00f70023          	sb	a5,0(a4)
   12f52:	139c                	addi	a5,sp,480
   12f54:	8f1d                	sub	a4,a4,a5
   12f56:	1297079b          	addiw	a5,a4,297
   12f5a:	f4be                	sd	a5,104(sp)
   12f5c:	ba5fe06f          	j	11b00 <_vfprintf_r+0x524>
   12f60:	d2868693          	addi	a3,a3,-728
   12f64:	bc35                	j	129a0 <_vfprintf_r+0x13c4>
   12f66:	7742                	ld	a4,48(sp)
   12f68:	00a74603          	lbu	a2,10(a4)
   12f6c:	aedfe06f          	j	11a58 <_vfprintf_r+0x47c>
   12f70:	fbbb8793          	addi	a5,s7,-69
   12f74:	6502                	ld	a0,0(sp)
   12f76:	0017b793          	seqz	a5,a5
   12f7a:	016787bb          	addw	a5,a5,s6
   12f7e:	f83e                	sd	a5,48(sp)
   12f80:	873e                	mv	a4,a5
   12f82:	0b410813          	addi	a6,sp,180
   12f86:	191c                	addi	a5,sp,176
   12f88:	0c810893          	addi	a7,sp,200
   12f8c:	4689                	li	a3,2
   12f8e:	85e2                	mv	a1,s8
   12f90:	8666                	mv	a2,s9
   12f92:	7d0010ef          	jal	14762 <_ldtoa_r>
   12f96:	04700793          	li	a5,71
   12f9a:	882a                	mv	a6,a0
   12f9c:	52fb9163          	bne	s7,a5,134be <_vfprintf_r+0x1ee2>
   12fa0:	00197793          	andi	a5,s2,1
   12fa4:	22079863          	bnez	a5,131d4 <_vfprintf_r+0x1bf8>
   12fa8:	6fae                	ld	t6,200(sp)
   12faa:	57ca                	lw	a5,176(sp)
   12fac:	410f8fb3          	sub	t6,t6,a6
   12fb0:	fc3e                	sd	a5,56(sp)
   12fb2:	000f879b          	sext.w	a5,t6
   12fb6:	f83e                	sd	a5,48(sp)
   12fb8:	77e2                	ld	a5,56(sp)
   12fba:	00fb2b33          	slt	s6,s6,a5
   12fbe:	ffd7a793          	slti	a5,a5,-3
   12fc2:	0167e7b3          	or	a5,a5,s6
   12fc6:	c7a9                	beqz	a5,13010 <_vfprintf_r+0x1a34>
   12fc8:	3df9                	addiw	s11,s11,-2
   12fca:	77e2                	ld	a5,56(sp)
   12fcc:	0bb10c23          	sb	s11,184(sp)
   12fd0:	37fd                	addiw	a5,a5,-1
   12fd2:	d93e                	sw	a5,176(sp)
   12fd4:	0007cc63          	bltz	a5,12fec <_vfprintf_r+0x1a10>
   12fd8:	02b00713          	li	a4,43
   12fdc:	0ae10ca3          	sb	a4,185(sp)
   12fe0:	4725                	li	a4,9
   12fe2:	00f75f63          	bge	a4,a5,13000 <_vfprintf_r+0x1a24>
   12fe6:	f002                	sd	zero,32(sp)
   12fe8:	aa5fe06f          	j	11a8c <_vfprintf_r+0x4b0>
   12fec:	76e2                	ld	a3,56(sp)
   12fee:	02d00793          	li	a5,45
   12ff2:	0af10ca3          	sb	a5,185(sp)
   12ff6:	5761                	li	a4,-8
   12ff8:	4785                	li	a5,1
   12ffa:	9f95                	subw	a5,a5,a3
   12ffc:	fee6c5e3          	blt	a3,a4,12fe6 <_vfprintf_r+0x1a0a>
   13000:	03000713          	li	a4,48
   13004:	0ae10d23          	sb	a4,186(sp)
   13008:	f002                	sd	zero,32(sp)
   1300a:	0bb10713          	addi	a4,sp,187
   1300e:	bf35                	j	12f4a <_vfprintf_r+0x196e>
   13010:	77e2                	ld	a5,56(sp)
   13012:	7742                	ld	a4,48(sp)
   13014:	1ee7c863          	blt	a5,a4,13204 <_vfprintf_r+0x1c28>
   13018:	7762                	ld	a4,56(sp)
   1301a:	00197793          	andi	a5,s2,1
   1301e:	8cba                	mv	s9,a4
   13020:	c781                	beqz	a5,13028 <_vfprintf_r+0x1a4c>
   13022:	67c6                	ld	a5,80(sp)
   13024:	00e78cbb          	addw	s9,a5,a4
   13028:	40097f13          	andi	t5,s2,1024
   1302c:	000f0563          	beqz	t5,13036 <_vfprintf_r+0x1a5a>
   13030:	77e2                	ld	a5,56(sp)
   13032:	28f04f63          	bgtz	a5,132d0 <_vfprintf_r+0x1cf4>
   13036:	87e6                	mv	a5,s9
   13038:	1e0cc563          	bltz	s9,13222 <_vfprintf_r+0x1c46>
   1303c:	7706                	ld	a4,96(sp)
   1303e:	00078b9b          	sext.w	s7,a5
   13042:	26070163          	beqz	a4,132a4 <_vfprintf_r+0x1cc8>
   13046:	02d00713          	li	a4,45
   1304a:	690a                	ld	s2,128(sp)
   1304c:	0ae103a3          	sb	a4,167(sp)
   13050:	00178b9b          	addiw	s7,a5,1
   13054:	f002                	sd	zero,32(sp)
   13056:	4b01                	li	s6,0
   13058:	e082                	sd	zero,64(sp)
   1305a:	e482                	sd	zero,72(sp)
   1305c:	06700d93          	li	s11,103
   13060:	f26fe06f          	j	11786 <_vfprintf_r+0x1aa>
   13064:	65a2                	ld	a1,8(sp)
   13066:	6502                	ld	a0,0(sp)
   13068:	1190                	addi	a2,sp,224
   1306a:	fc42                	sd	a6,56(sp)
   1306c:	570000ef          	jal	135dc <__sprint_r>
   13070:	a4051b63          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   13074:	564a                	lw	a2,176(sp)
   13076:	77ce                	ld	a5,240(sp)
   13078:	7862                	ld	a6,56(sp)
   1307a:	8d4e                	mv	s10,s3
   1307c:	b89d                	j	128f2 <_vfprintf_r+0x1316>
   1307e:	65a2                	ld	a1,8(sp)
   13080:	6502                	ld	a0,0(sp)
   13082:	1190                	addi	a2,sp,224
   13084:	fc42                	sd	a6,56(sp)
   13086:	556000ef          	jal	135dc <__sprint_r>
   1308a:	a2051e63          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   1308e:	5b4a                	lw	s6,176(sp)
   13090:	77ce                	ld	a5,240(sp)
   13092:	7862                	ld	a6,56(sp)
   13094:	8d4e                	mv	s10,s3
   13096:	bd2ff06f          	j	12468 <_vfprintf_r+0xe8c>
   1309a:	0d41                	addi	s10,s10,16
   1309c:	b041                	j	1291c <_vfprintf_r+0x1340>
   1309e:	65a2                	ld	a1,8(sp)
   130a0:	6502                	ld	a0,0(sp)
   130a2:	1190                	addi	a2,sp,224
   130a4:	fc3a                	sd	a4,56(sp)
   130a6:	536000ef          	jal	135dc <__sprint_r>
   130aa:	a0051e63          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   130ae:	66e9                	lui	a3,0x1a
   130b0:	000cc583          	lbu	a1,0(s9)
   130b4:	77ce                	ld	a5,240(sp)
   130b6:	7762                	ld	a4,56(sp)
   130b8:	864e                	mv	a2,s3
   130ba:	d2868693          	addi	a3,a3,-728 # 19d28 <zeroes.0>
   130be:	b121                	j	12cc6 <_vfprintf_r+0x16ea>
   130c0:	02d00793          	li	a5,45
   130c4:	0af103a3          	sb	a5,167(sp)
   130c8:	04700793          	li	a5,71
   130cc:	1fb7c863          	blt	a5,s11,132bc <_vfprintf_r+0x1ce0>
   130d0:	6869                	lui	a6,0x1a
   130d2:	9c080813          	addi	a6,a6,-1600 # 199c0 <__clzdi2+0x62>
   130d6:	bc29                	j	12af0 <_vfprintf_r+0x1514>
   130d8:	ec62                	sd	s8,24(sp)
   130da:	14078a63          	beqz	a5,1322e <_vfprintf_r+0x1c52>
   130de:	001b0b9b          	addiw	s7,s6,1
   130e2:	8cda                	mv	s9,s6
   130e4:	e082                	sd	zero,64(sp)
   130e6:	4b01                	li	s6,0
   130e8:	e482                	sd	zero,72(sp)
   130ea:	fc02                	sd	zero,56(sp)
   130ec:	e9afe06f          	j	11786 <_vfprintf_r+0x1aa>
   130f0:	d3868693          	addi	a3,a3,-712
   130f4:	e6ffe06f          	j	11f62 <_vfprintf_r+0x986>
   130f8:	662a                	ld	a2,136(sp)
   130fa:	75c6                	ld	a1,112(sp)
   130fc:	e0fe                	sd	t6,64(sp)
   130fe:	40c806b3          	sub	a3,a6,a2
   13102:	8536                	mv	a0,a3
   13104:	fc46                	sd	a7,56(sp)
   13106:	f81a                	sd	t1,48(sp)
   13108:	f036                	sd	a3,32(sp)
   1310a:	673000ef          	jal	13f7c <strncpy>
   1310e:	ccccd737          	lui	a4,0xccccd
   13112:	ccd70713          	addi	a4,a4,-819 # ffffffffcccccccd <__BSS_END__+0xffffffffcccb08b5>
   13116:	02071793          	slli	a5,a4,0x20
   1311a:	97ba                	add	a5,a5,a4
   1311c:	02fbbbb3          	mulhu	s7,s7,a5
   13120:	7342                	ld	t1,48(sp)
   13122:	7682                	ld	a3,32(sp)
   13124:	78e2                	ld	a7,56(sp)
   13126:	00134703          	lbu	a4,1(t1)
   1312a:	6f86                	ld	t6,64(sp)
   1312c:	fff68813          	addi	a6,a3,-1
   13130:	00e03733          	snez	a4,a4
   13134:	933a                	add	t1,t1,a4
   13136:	4605                	li	a2,1
   13138:	003bdb93          	srli	s7,s7,0x3
   1313c:	02fbb7b3          	mulhu	a5,s7,a5
   13140:	0037d713          	srli	a4,a5,0x3
   13144:	00271793          	slli	a5,a4,0x2
   13148:	97ba                	add	a5,a5,a4
   1314a:	0786                	slli	a5,a5,0x1
   1314c:	40fb87b3          	sub	a5,s7,a5
   13150:	0307879b          	addiw	a5,a5,48
   13154:	fef68fa3          	sb	a5,-1(a3)
   13158:	ceeff06f          	j	12646 <_vfprintf_r+0x106a>
   1315c:	65a2                	ld	a1,8(sp)
   1315e:	6502                	ld	a0,0(sp)
   13160:	1190                	addi	a2,sp,224
   13162:	47a000ef          	jal	135dc <__sprint_r>
   13166:	96051063          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   1316a:	5b4a                	lw	s6,176(sp)
   1316c:	7742                	ld	a4,48(sp)
   1316e:	77ce                	ld	a5,240(sp)
   13170:	8d4e                	mv	s10,s3
   13172:	41670b3b          	subw	s6,a4,s6
   13176:	b28ff06f          	j	1249e <_vfprintf_r+0xec2>
   1317a:	56c1                	li	a3,-16
   1317c:	40c00b3b          	negw	s6,a2
   13180:	38d65a63          	bge	a2,a3,13514 <_vfprintf_r+0x1f38>
   13184:	66e9                	lui	a3,0x1a
   13186:	fc26                	sd	s1,56(sp)
   13188:	4c41                	li	s8,16
   1318a:	4c9d                	li	s9,7
   1318c:	8dc2                	mv	s11,a6
   1318e:	d2868493          	addi	s1,a3,-728 # 19d28 <zeroes.0>
   13192:	a021                	j	1319a <_vfprintf_r+0x1bbe>
   13194:	3b41                	addiw	s6,s6,-16
   13196:	0b6c5463          	bge	s8,s6,1323e <_vfprintf_r+0x1c62>
   1319a:	07c1                	addi	a5,a5,16
   1319c:	2705                	addiw	a4,a4,1
   1319e:	009d3023          	sd	s1,0(s10)
   131a2:	018d3423          	sd	s8,8(s10)
   131a6:	f9be                	sd	a5,240(sp)
   131a8:	d5ba                	sw	a4,232(sp)
   131aa:	0d41                	addi	s10,s10,16
   131ac:	feecd4e3          	bge	s9,a4,13194 <_vfprintf_r+0x1bb8>
   131b0:	65a2                	ld	a1,8(sp)
   131b2:	6502                	ld	a0,0(sp)
   131b4:	1190                	addi	a2,sp,224
   131b6:	426000ef          	jal	135dc <__sprint_r>
   131ba:	90051663          	bnez	a0,122c6 <_vfprintf_r+0xcea>
   131be:	77ce                	ld	a5,240(sp)
   131c0:	572e                	lw	a4,232(sp)
   131c2:	8d4e                	mv	s10,s3
   131c4:	bfc1                	j	13194 <_vfprintf_r+0x1bb8>
   131c6:	8f4a                	mv	t5,s2
   131c8:	cd6ff06f          	j	1269e <_vfprintf_r+0x10c2>
   131cc:	d3868693          	addi	a3,a3,-712
   131d0:	9aaff06f          	j	1237a <_vfprintf_r+0xd9e>
   131d4:	8562                	mv	a0,s8
   131d6:	85e6                	mv	a1,s9
   131d8:	4601                	li	a2,0
   131da:	4681                	li	a3,0
   131dc:	f042                	sd	a6,32(sp)
   131de:	566050ef          	jal	18744 <__eqtf2>
   131e2:	7802                	ld	a6,32(sp)
   131e4:	20050263          	beqz	a0,133e8 <_vfprintf_r+0x1e0c>
   131e8:	77c2                	ld	a5,48(sp)
   131ea:	6fae                	ld	t6,200(sp)
   131ec:	00f808b3          	add	a7,a6,a5
   131f0:	991feee3          	bltu	t6,a7,12b8c <_vfprintf_r+0x15b0>
   131f4:	410f8fb3          	sub	t6,t6,a6
   131f8:	000f879b          	sext.w	a5,t6
   131fc:	f83e                	sd	a5,48(sp)
   131fe:	57ca                	lw	a5,176(sp)
   13200:	fc3e                	sd	a5,56(sp)
   13202:	bb5d                	j	12fb8 <_vfprintf_r+0x19dc>
   13204:	67c6                	ld	a5,80(sp)
   13206:	06700d93          	li	s11,103
   1320a:	01f78cbb          	addw	s9,a5,t6
   1320e:	77e2                	ld	a5,56(sp)
   13210:	9cf04ae3          	bgtz	a5,12be4 <_vfprintf_r+0x1608>
   13214:	40fc8fbb          	subw	t6,s9,a5
   13218:	001f8c9b          	addiw	s9,t6,1
   1321c:	87e6                	mv	a5,s9
   1321e:	e00cdfe3          	bgez	s9,1303c <_vfprintf_r+0x1a60>
   13222:	4781                	li	a5,0
   13224:	bd21                	j	1303c <_vfprintf_r+0x1a60>
   13226:	d2868693          	addi	a3,a3,-728
   1322a:	85eff06f          	j	12288 <_vfprintf_r+0xcac>
   1322e:	8cda                	mv	s9,s6
   13230:	8bda                	mv	s7,s6
   13232:	e082                	sd	zero,64(sp)
   13234:	4b01                	li	s6,0
   13236:	e482                	sd	zero,72(sp)
   13238:	fc02                	sd	zero,56(sp)
   1323a:	d4cfe06f          	j	11786 <_vfprintf_r+0x1aa>
   1323e:	86a6                	mv	a3,s1
   13240:	74e2                	ld	s1,56(sp)
   13242:	886e                	mv	a6,s11
   13244:	97da                	add	a5,a5,s6
   13246:	2705                	addiw	a4,a4,1
   13248:	00dd3023          	sd	a3,0(s10)
   1324c:	f9be                	sd	a5,240(sp)
   1324e:	d5ba                	sw	a4,232(sp)
   13250:	016d3423          	sd	s6,8(s10)
   13254:	469d                	li	a3,7
   13256:	e4e6d2e3          	bge	a3,a4,1309a <_vfprintf_r+0x1abe>
   1325a:	65a2                	ld	a1,8(sp)
   1325c:	6502                	ld	a0,0(sp)
   1325e:	1190                	addi	a2,sp,224
   13260:	fc42                	sd	a6,56(sp)
   13262:	37a000ef          	jal	135dc <__sprint_r>
   13266:	c119                	beqz	a0,1326c <_vfprintf_r+0x1c90>
   13268:	85eff06f          	j	122c6 <_vfprintf_r+0xcea>
   1326c:	77ce                	ld	a5,240(sp)
   1326e:	572e                	lw	a4,232(sp)
   13270:	7862                	ld	a6,56(sp)
   13272:	8d4e                	mv	s10,s3
   13274:	ea8ff06f          	j	1291c <_vfprintf_r+0x1340>
   13278:	57fd                	li	a5,-1
   1327a:	e83e                	sd	a5,16(sp)
   1327c:	864ff06f          	j	122e0 <_vfprintf_r+0xd04>
   13280:	00e97733          	and	a4,s2,a4
   13284:	e319                	bnez	a4,1328a <_vfprintf_r+0x1cae>
   13286:	893fe06f          	j	11b18 <_vfprintf_r+0x53c>
   1328a:	889fe06f          	j	11b12 <_vfprintf_r+0x536>
   1328e:	57fd                	li	a5,-1
   13290:	17fe                	slli	a5,a5,0x3f
   13292:	8dbd                	xor	a1,a1,a5
   13294:	02d00793          	li	a5,45
   13298:	f0be                	sd	a5,96(sp)
   1329a:	f002                	sd	zero,32(sp)
   1329c:	0f810813          	addi	a6,sp,248
   132a0:	e86fe06f          	j	11926 <_vfprintf_r+0x34a>
   132a4:	4681                	li	a3,0
   132a6:	f002                	sd	zero,32(sp)
   132a8:	06700d93          	li	s11,103
   132ac:	e082                	sd	zero,64(sp)
   132ae:	e482                	sd	zero,72(sp)
   132b0:	88ffe06f          	j	11b3e <_vfprintf_r+0x562>
   132b4:	c394                	sw	a3,0(a5)
   132b6:	ec3a                	sd	a4,24(sp)
   132b8:	beafe06f          	j	116a2 <_vfprintf_r+0xc6>
   132bc:	6869                	lui	a6,0x1a
   132be:	9c880813          	addi	a6,a6,-1592 # 199c8 <__clzdi2+0x6a>
   132c2:	82fff06f          	j	12af0 <_vfprintf_r+0x1514>
   132c6:	6869                	lui	a6,0x1a
   132c8:	9d080813          	addi	a6,a6,-1584 # 199d0 <__clzdi2+0x72>
   132cc:	825ff06f          	j	12af0 <_vfprintf_r+0x1514>
   132d0:	06700d93          	li	s11,103
   132d4:	7666                	ld	a2,120(sp)
   132d6:	0ff00713          	li	a4,255
   132da:	00064783          	lbu	a5,0(a2)
   132de:	20e78f63          	beq	a5,a4,134fc <_vfprintf_r+0x1f20>
   132e2:	76e2                	ld	a3,56(sp)
   132e4:	4501                	li	a0,0
   132e6:	4581                	li	a1,0
   132e8:	00d7da63          	bge	a5,a3,132fc <_vfprintf_r+0x1d20>
   132ec:	9e9d                	subw	a3,a3,a5
   132ee:	00164783          	lbu	a5,1(a2)
   132f2:	c7a9                	beqz	a5,1333c <_vfprintf_r+0x1d60>
   132f4:	2585                	addiw	a1,a1,1
   132f6:	0605                	addi	a2,a2,1
   132f8:	fee798e3          	bne	a5,a4,132e8 <_vfprintf_r+0x1d0c>
   132fc:	fcb2                	sd	a2,120(sp)
   132fe:	fc36                	sd	a3,56(sp)
   13300:	e4ae                	sd	a1,72(sp)
   13302:	e0aa                	sd	a0,64(sp)
   13304:	6726                	ld	a4,72(sp)
   13306:	6786                	ld	a5,64(sp)
   13308:	9fb9                	addw	a5,a5,a4
   1330a:	672a                	ld	a4,136(sp)
   1330c:	02e787bb          	mulw	a5,a5,a4
   13310:	01978cbb          	addw	s9,a5,s9
   13314:	87e6                	mv	a5,s9
   13316:	000cd363          	bgez	s9,1331c <_vfprintf_r+0x1d40>
   1331a:	4781                	li	a5,0
   1331c:	7706                	ld	a4,96(sp)
   1331e:	00078b9b          	sext.w	s7,a5
   13322:	16070b63          	beqz	a4,13498 <_vfprintf_r+0x1ebc>
   13326:	02d00713          	li	a4,45
   1332a:	690a                	ld	s2,128(sp)
   1332c:	0ae103a3          	sb	a4,167(sp)
   13330:	00178b9b          	addiw	s7,a5,1
   13334:	f002                	sd	zero,32(sp)
   13336:	4b01                	li	s6,0
   13338:	c4efe06f          	j	11786 <_vfprintf_r+0x1aa>
   1333c:	00064783          	lbu	a5,0(a2)
   13340:	2505                	addiw	a0,a0,1
   13342:	bf5d                	j	132f8 <_vfprintf_r+0x1d1c>
   13344:	6869                	lui	a6,0x1a
   13346:	9d080813          	addi	a6,a6,-1584 # 199d0 <__clzdi2+0x72>
   1334a:	bebd                	j	12ec8 <_vfprintf_r+0x18ec>
   1334c:	64a2                	ld	s1,8(sp)
   1334e:	f85fe06f          	j	122d2 <_vfprintf_r+0xcf6>
   13352:	410887bb          	subw	a5,a7,a6
   13356:	f83e                	sd	a5,48(sp)
   13358:	57ca                	lw	a5,176(sp)
   1335a:	fc3e                	sd	a5,56(sp)
   1335c:	b08d                	j	12bbe <_vfprintf_r+0x15e2>
   1335e:	000cd863          	bgez	s9,1336e <_vfprintf_r+0x1d92>
   13362:	17fe                	slli	a5,a5,0x3f
   13364:	00fcccb3          	xor	s9,s9,a5
   13368:	02d00793          	li	a5,45
   1336c:	f0be                	sd	a5,96(sp)
   1336e:	6502                	ld	a0,0(sp)
   13370:	0b410813          	addi	a6,sp,180
   13374:	0c810893          	addi	a7,sp,200
   13378:	191c                	addi	a5,sp,176
   1337a:	4705                	li	a4,1
   1337c:	4689                	li	a3,2
   1337e:	85e2                	mv	a1,s8
   13380:	8666                	mv	a2,s9
   13382:	3e0010ef          	jal	14762 <_ldtoa_r>
   13386:	4b05                	li	s6,1
   13388:	f85a                	sd	s6,48(sp)
   1338a:	882a                	mv	a6,a0
   1338c:	b911                	j	12fa0 <_vfprintf_r+0x19c4>
   1338e:	4601                	li	a2,0
   13390:	4681                	li	a3,0
   13392:	8562                	mv	a0,s8
   13394:	85e6                	mv	a1,s9
   13396:	f842                	sd	a6,48(sp)
   13398:	f03e                	sd	a5,32(sp)
   1339a:	3aa050ef          	jal	18744 <__eqtf2>
   1339e:	7782                	ld	a5,32(sp)
   133a0:	7842                	ld	a6,48(sp)
   133a2:	e539                	bnez	a0,133f0 <_vfprintf_r+0x1e14>
   133a4:	574a                	lw	a4,176(sp)
   133a6:	97ba                	add	a5,a5,a4
   133a8:	410787bb          	subw	a5,a5,a6
   133ac:	fc3a                	sd	a4,56(sp)
   133ae:	f83e                	sd	a5,48(sp)
   133b0:	80fff06f          	j	12bbe <_vfprintf_r+0x15e2>
   133b4:	87de                	mv	a5,s7
   133b6:	8bd6                	mv	s7,s5
   133b8:	8ae2                	mv	s5,s8
   133ba:	8c3e                	mv	s8,a5
   133bc:	74e2                	ld	s1,56(sp)
   133be:	6806                	ld	a6,64(sp)
   133c0:	6926                	ld	s2,72(sp)
   133c2:	9b5e                	add	s6,s6,s7
   133c4:	87de                	mv	a5,s7
   133c6:	03000693          	li	a3,48
   133ca:	000c5463          	bgez	s8,133d2 <_vfprintf_r+0x1df6>
   133ce:	e8efe06f          	j	11a5c <_vfprintf_r+0x480>
   133d2:	0785                	addi	a5,a5,1
   133d4:	fed78fa3          	sb	a3,-1(a5)
   133d8:	ff679de3          	bne	a5,s6,133d2 <_vfprintf_r+0x1df6>
   133dc:	001b8713          	addi	a4,s7,1
   133e0:	01870bb3          	add	s7,a4,s8
   133e4:	e78fe06f          	j	11a5c <_vfprintf_r+0x480>
   133e8:	57ca                	lw	a5,176(sp)
   133ea:	7fc2                	ld	t6,48(sp)
   133ec:	fc3e                	sd	a5,56(sp)
   133ee:	b6e9                	j	12fb8 <_vfprintf_r+0x19dc>
   133f0:	4705                	li	a4,1
   133f2:	4167073b          	subw	a4,a4,s6
   133f6:	d93a                	sw	a4,176(sp)
   133f8:	f72ff06f          	j	12b6a <_vfprintf_r+0x158e>
   133fc:	6762                	ld	a4,24(sp)
   133fe:	431c                	lw	a5,0(a4)
   13400:	0721                	addi	a4,a4,8
   13402:	00078b1b          	sext.w	s6,a5
   13406:	0007d363          	bgez	a5,1340c <_vfprintf_r+0x1e30>
   1340a:	5b7d                	li	s6,-1
   1340c:	001ac303          	lbu	t1,1(s5)
   13410:	ec3a                	sd	a4,24(sp)
   13412:	8ab2                	mv	s5,a2
   13414:	b02fe06f          	j	11716 <_vfprintf_r+0x13a>
   13418:	d2868693          	addi	a3,a3,-728
   1341c:	e38ff06f          	j	12a54 <_vfprintf_r+0x1478>
   13420:	67a6                	ld	a5,72(sp)
   13422:	ef9d                	bnez	a5,13460 <_vfprintf_r+0x1e84>
   13424:	7786                	ld	a5,96(sp)
   13426:	c3f1                	beqz	a5,134ea <_vfprintf_r+0x1f0e>
   13428:	02d00793          	li	a5,45
   1342c:	690a                	ld	s2,128(sp)
   1342e:	0af103a3          	sb	a5,167(sp)
   13432:	4b01                	li	s6,0
   13434:	e082                	sd	zero,64(sp)
   13436:	f002                	sd	zero,32(sp)
   13438:	4c85                	li	s9,1
   1343a:	06600d93          	li	s11,102
   1343e:	4b89                	li	s7,2
   13440:	b46fe06f          	j	11786 <_vfprintf_r+0x1aa>
   13444:	4681                	li	a3,0
   13446:	e082                	sd	zero,64(sp)
   13448:	f002                	sd	zero,32(sp)
   1344a:	ef4fe06f          	j	11b3e <_vfprintf_r+0x562>
   1344e:	1b7e                	slli	s6,s6,0x3f
   13450:	02d00793          	li	a5,45
   13454:	016cccb3          	xor	s9,s9,s6
   13458:	f0be                	sd	a5,96(sp)
   1345a:	4b19                	li	s6,6
   1345c:	edaff06f          	j	12b36 <_vfprintf_r+0x155a>
   13460:	67c6                	ld	a5,80(sp)
   13462:	00178f9b          	addiw	t6,a5,1
   13466:	016f8cbb          	addw	s9,t6,s6
   1346a:	87e6                	mv	a5,s9
   1346c:	000cd363          	bgez	s9,13472 <_vfprintf_r+0x1e96>
   13470:	4781                	li	a5,0
   13472:	7706                	ld	a4,96(sp)
   13474:	00078b9b          	sext.w	s7,a5
   13478:	cb1d                	beqz	a4,134ae <_vfprintf_r+0x1ed2>
   1347a:	02d00713          	li	a4,45
   1347e:	690a                	ld	s2,128(sp)
   13480:	0ae103a3          	sb	a4,167(sp)
   13484:	00178b9b          	addiw	s7,a5,1
   13488:	f002                	sd	zero,32(sp)
   1348a:	4b01                	li	s6,0
   1348c:	e082                	sd	zero,64(sp)
   1348e:	e482                	sd	zero,72(sp)
   13490:	06600d93          	li	s11,102
   13494:	af2fe06f          	j	11786 <_vfprintf_r+0x1aa>
   13498:	4681                	li	a3,0
   1349a:	f002                	sd	zero,32(sp)
   1349c:	ea2fe06f          	j	11b3e <_vfprintf_r+0x562>
   134a0:	d2868693          	addi	a3,a3,-728
   134a4:	ba11                	j	12db8 <_vfprintf_r+0x17dc>
   134a6:	4789                	li	a5,2
   134a8:	f4be                	sd	a5,104(sp)
   134aa:	e56fe06f          	j	11b00 <_vfprintf_r+0x524>
   134ae:	4681                	li	a3,0
   134b0:	f002                	sd	zero,32(sp)
   134b2:	06600d93          	li	s11,102
   134b6:	e082                	sd	zero,64(sp)
   134b8:	e482                	sd	zero,72(sp)
   134ba:	e84fe06f          	j	11b3e <_vfprintf_r+0x562>
   134be:	f02a                	sd	a0,32(sp)
   134c0:	85e6                	mv	a1,s9
   134c2:	8562                	mv	a0,s8
   134c4:	4601                	li	a2,0
   134c6:	4681                	li	a3,0
   134c8:	27c050ef          	jal	18744 <__eqtf2>
   134cc:	7802                	ld	a6,32(sp)
   134ce:	c13d                	beqz	a0,13534 <_vfprintf_r+0x1f58>
   134d0:	77c2                	ld	a5,48(sp)
   134d2:	6fae                	ld	t6,200(sp)
   134d4:	00f808b3          	add	a7,a6,a5
   134d8:	eb1fea63          	bltu	t6,a7,12b8c <_vfprintf_r+0x15b0>
   134dc:	410f87bb          	subw	a5,t6,a6
   134e0:	f83e                	sd	a5,48(sp)
   134e2:	57ca                	lw	a5,176(sp)
   134e4:	fc3e                	sd	a5,56(sp)
   134e6:	ed0ff06f          	j	12bb6 <_vfprintf_r+0x15da>
   134ea:	4b85                	li	s7,1
   134ec:	8cde                	mv	s9,s7
   134ee:	4681                	li	a3,0
   134f0:	e082                	sd	zero,64(sp)
   134f2:	f002                	sd	zero,32(sp)
   134f4:	06600d93          	li	s11,102
   134f8:	e46fe06f          	j	11b3e <_vfprintf_r+0x562>
   134fc:	e082                	sd	zero,64(sp)
   134fe:	e482                	sd	zero,72(sp)
   13500:	b511                	j	13304 <_vfprintf_r+0x1d28>
   13502:	64a2                	ld	s1,8(sp)
   13504:	0104d783          	lhu	a5,16(s1)
   13508:	0407e793          	ori	a5,a5,64
   1350c:	00f49823          	sh	a5,16(s1)
   13510:	dc3fe06f          	j	122d2 <_vfprintf_r+0xcf6>
   13514:	66e9                	lui	a3,0x1a
   13516:	d2868693          	addi	a3,a3,-728 # 19d28 <zeroes.0>
   1351a:	b32d                	j	13244 <_vfprintf_r+0x1c68>
   1351c:	4b01                	li	s6,0
   1351e:	e082                	sd	zero,64(sp)
   13520:	e482                	sd	zero,72(sp)
   13522:	f002                	sd	zero,32(sp)
   13524:	4c8d                	li	s9,3
   13526:	4b91                	li	s7,4
   13528:	a5efe06f          	j	11786 <_vfprintf_r+0x1aa>
   1352c:	7742                	ld	a4,48(sp)
   1352e:	9742                	add	a4,a4,a6
   13530:	fb2ff06f          	j	12ce2 <_vfprintf_r+0x1706>
   13534:	57ca                	lw	a5,176(sp)
   13536:	fc3e                	sd	a5,56(sp)
   13538:	bc49                	j	12fca <_vfprintf_r+0x19ee>

000000000001353a <vfprintf>:
   1353a:	872a                	mv	a4,a0
   1353c:	1f81b503          	ld	a0,504(gp) # 1be10 <_impure_ptr>
   13540:	86b2                	mv	a3,a2
   13542:	862e                	mv	a2,a1
   13544:	85ba                	mv	a1,a4
   13546:	896fe06f          	j	115dc <_vfprintf_r>

000000000001354a <__sbprintf>:
   1354a:	0105d783          	lhu	a5,16(a1)
   1354e:	0ac5ae83          	lw	t4,172(a1)
   13552:	0125de03          	lhu	t3,18(a1)
   13556:	0305b303          	ld	t1,48(a1)
   1355a:	0405b883          	ld	a7,64(a1)
   1355e:	b2010113          	addi	sp,sp,-1248
   13562:	9bf5                	andi	a5,a5,-3
   13564:	0c010813          	addi	a6,sp,192
   13568:	40000713          	li	a4,1024
   1356c:	4c813823          	sd	s0,1232(sp)
   13570:	842e                	mv	s0,a1
   13572:	080c                	addi	a1,sp,16
   13574:	4c913423          	sd	s1,1224(sp)
   13578:	02f11023          	sh	a5,32(sp)
   1357c:	4c113c23          	sd	ra,1240(sp)
   13580:	dc02                	sw	zero,56(sp)
   13582:	df76                	sw	t4,188(sp)
   13584:	03c11123          	sh	t3,34(sp)
   13588:	e09a                	sd	t1,64(sp)
   1358a:	e8c6                	sd	a7,80(sp)
   1358c:	e842                	sd	a6,16(sp)
   1358e:	f442                	sd	a6,40(sp)
   13590:	ce3a                	sw	a4,28(sp)
   13592:	d83a                	sw	a4,48(sp)
   13594:	84aa                	mv	s1,a0
   13596:	846fe0ef          	jal	115dc <_vfprintf_r>
   1359a:	87aa                	mv	a5,a0
   1359c:	02055763          	bgez	a0,135ca <__sbprintf+0x80>
   135a0:	02015703          	lhu	a4,32(sp)
   135a4:	04077713          	andi	a4,a4,64
   135a8:	c719                	beqz	a4,135b6 <__sbprintf+0x6c>
   135aa:	01045703          	lhu	a4,16(s0)
   135ae:	04076713          	ori	a4,a4,64
   135b2:	00e41823          	sh	a4,16(s0)
   135b6:	4d813083          	ld	ra,1240(sp)
   135ba:	4d013403          	ld	s0,1232(sp)
   135be:	4c813483          	ld	s1,1224(sp)
   135c2:	853e                	mv	a0,a5
   135c4:	4e010113          	addi	sp,sp,1248
   135c8:	8082                	ret
   135ca:	e42a                	sd	a0,8(sp)
   135cc:	080c                	addi	a1,sp,16
   135ce:	8526                	mv	a0,s1
   135d0:	29e000ef          	jal	1386e <_fflush_r>
   135d4:	67a2                	ld	a5,8(sp)
   135d6:	d569                	beqz	a0,135a0 <__sbprintf+0x56>
   135d8:	57fd                	li	a5,-1
   135da:	b7d9                	j	135a0 <__sbprintf+0x56>

00000000000135dc <__sprint_r>:
   135dc:	6a18                	ld	a4,16(a2)
   135de:	e709                	bnez	a4,135e8 <__sprint_r+0xc>
   135e0:	4501                	li	a0,0
   135e2:	00062423          	sw	zero,8(a2)
   135e6:	8082                	ret
   135e8:	1101                	addi	sp,sp,-32
   135ea:	ec06                	sd	ra,24(sp)
   135ec:	e432                	sd	a2,8(sp)
   135ee:	310000ef          	jal	138fe <__sfvwrite_r>
   135f2:	67a2                	ld	a5,8(sp)
   135f4:	60e2                	ld	ra,24(sp)
   135f6:	0007b823          	sd	zero,16(a5)
   135fa:	0007a423          	sw	zero,8(a5)
   135fe:	6105                	addi	sp,sp,32
   13600:	8082                	ret

0000000000013602 <_fclose_r>:
   13602:	1101                	addi	sp,sp,-32
   13604:	ec06                	sd	ra,24(sp)
   13606:	e04a                	sd	s2,0(sp)
   13608:	cdbd                	beqz	a1,13686 <_fclose_r+0x84>
   1360a:	e822                	sd	s0,16(sp)
   1360c:	e426                	sd	s1,8(sp)
   1360e:	842e                	mv	s0,a1
   13610:	84aa                	mv	s1,a0
   13612:	c119                	beqz	a0,13618 <_fclose_r+0x16>
   13614:	653c                	ld	a5,72(a0)
   13616:	cfc1                	beqz	a5,136ae <_fclose_r+0xac>
   13618:	f17fc0ef          	jal	1052e <__sfp_lock_acquire>
   1361c:	01041783          	lh	a5,16(s0)
   13620:	cfb9                	beqz	a5,1367e <_fclose_r+0x7c>
   13622:	85a2                	mv	a1,s0
   13624:	8526                	mv	a0,s1
   13626:	096000ef          	jal	136bc <__sflush_r>
   1362a:	683c                	ld	a5,80(s0)
   1362c:	892a                	mv	s2,a0
   1362e:	c791                	beqz	a5,1363a <_fclose_r+0x38>
   13630:	780c                	ld	a1,48(s0)
   13632:	8526                	mv	a0,s1
   13634:	9782                	jalr	a5
   13636:	06054563          	bltz	a0,136a0 <_fclose_r+0x9e>
   1363a:	01045783          	lhu	a5,16(s0)
   1363e:	0807f793          	andi	a5,a5,128
   13642:	eba1                	bnez	a5,13692 <_fclose_r+0x90>
   13644:	6c2c                	ld	a1,88(s0)
   13646:	c991                	beqz	a1,1365a <_fclose_r+0x58>
   13648:	07440793          	addi	a5,s0,116
   1364c:	00f58563          	beq	a1,a5,13656 <_fclose_r+0x54>
   13650:	8526                	mv	a0,s1
   13652:	f04fd0ef          	jal	10d56 <_free_r>
   13656:	04043c23          	sd	zero,88(s0)
   1365a:	7c2c                	ld	a1,120(s0)
   1365c:	c591                	beqz	a1,13668 <_fclose_r+0x66>
   1365e:	8526                	mv	a0,s1
   13660:	ef6fd0ef          	jal	10d56 <_free_r>
   13664:	06043c23          	sd	zero,120(s0)
   13668:	00041823          	sh	zero,16(s0)
   1366c:	ec5fc0ef          	jal	10530 <__sfp_lock_release>
   13670:	60e2                	ld	ra,24(sp)
   13672:	6442                	ld	s0,16(sp)
   13674:	64a2                	ld	s1,8(sp)
   13676:	854a                	mv	a0,s2
   13678:	6902                	ld	s2,0(sp)
   1367a:	6105                	addi	sp,sp,32
   1367c:	8082                	ret
   1367e:	eb3fc0ef          	jal	10530 <__sfp_lock_release>
   13682:	6442                	ld	s0,16(sp)
   13684:	64a2                	ld	s1,8(sp)
   13686:	60e2                	ld	ra,24(sp)
   13688:	4901                	li	s2,0
   1368a:	854a                	mv	a0,s2
   1368c:	6902                	ld	s2,0(sp)
   1368e:	6105                	addi	sp,sp,32
   13690:	8082                	ret
   13692:	6c0c                	ld	a1,24(s0)
   13694:	8526                	mv	a0,s1
   13696:	ec0fd0ef          	jal	10d56 <_free_r>
   1369a:	6c2c                	ld	a1,88(s0)
   1369c:	f5d5                	bnez	a1,13648 <_fclose_r+0x46>
   1369e:	bf75                	j	1365a <_fclose_r+0x58>
   136a0:	01045783          	lhu	a5,16(s0)
   136a4:	597d                	li	s2,-1
   136a6:	0807f793          	andi	a5,a5,128
   136aa:	dfc9                	beqz	a5,13644 <_fclose_r+0x42>
   136ac:	b7dd                	j	13692 <_fclose_r+0x90>
   136ae:	e6bfc0ef          	jal	10518 <__sinit>
   136b2:	b79d                	j	13618 <_fclose_r+0x16>

00000000000136b4 <fclose>:
   136b4:	85aa                	mv	a1,a0
   136b6:	1f81b503          	ld	a0,504(gp) # 1be10 <_impure_ptr>
   136ba:	b7a1                	j	13602 <_fclose_r>

00000000000136bc <__sflush_r>:
   136bc:	01059703          	lh	a4,16(a1)
   136c0:	7179                	addi	sp,sp,-48
   136c2:	f022                	sd	s0,32(sp)
   136c4:	e44e                	sd	s3,8(sp)
   136c6:	f406                	sd	ra,40(sp)
   136c8:	00877793          	andi	a5,a4,8
   136cc:	842e                	mv	s0,a1
   136ce:	89aa                	mv	s3,a0
   136d0:	e7f9                	bnez	a5,1379e <__sflush_r+0xe2>
   136d2:	6785                	lui	a5,0x1
   136d4:	80078793          	addi	a5,a5,-2048 # 800 <exit-0xf920>
   136d8:	4594                	lw	a3,8(a1)
   136da:	8fd9                	or	a5,a5,a4
   136dc:	00f59823          	sh	a5,16(a1)
   136e0:	10d05c63          	blez	a3,137f8 <__sflush_r+0x13c>
   136e4:	04843803          	ld	a6,72(s0)
   136e8:	0a080563          	beqz	a6,13792 <__sflush_r+0xd6>
   136ec:	ec26                	sd	s1,24(sp)
   136ee:	03371693          	slli	a3,a4,0x33
   136f2:	0009a483          	lw	s1,0(s3)
   136f6:	0009a023          	sw	zero,0(s3)
   136fa:	1006c663          	bltz	a3,13806 <__sflush_r+0x14a>
   136fe:	780c                	ld	a1,48(s0)
   13700:	4601                	li	a2,0
   13702:	4685                	li	a3,1
   13704:	854e                	mv	a0,s3
   13706:	9802                	jalr	a6
   13708:	57fd                	li	a5,-1
   1370a:	862a                	mv	a2,a0
   1370c:	12f50463          	beq	a0,a5,13834 <__sflush_r+0x178>
   13710:	01041783          	lh	a5,16(s0)
   13714:	04843803          	ld	a6,72(s0)
   13718:	8b91                	andi	a5,a5,4
   1371a:	c799                	beqz	a5,13728 <__sflush_r+0x6c>
   1371c:	4418                	lw	a4,8(s0)
   1371e:	6c3c                	ld	a5,88(s0)
   13720:	8e19                	sub	a2,a2,a4
   13722:	c399                	beqz	a5,13728 <__sflush_r+0x6c>
   13724:	583c                	lw	a5,112(s0)
   13726:	8e1d                	sub	a2,a2,a5
   13728:	780c                	ld	a1,48(s0)
   1372a:	4681                	li	a3,0
   1372c:	854e                	mv	a0,s3
   1372e:	9802                	jalr	a6
   13730:	57fd                	li	a5,-1
   13732:	01041703          	lh	a4,16(s0)
   13736:	0cf51a63          	bne	a0,a5,1380a <__sflush_r+0x14e>
   1373a:	0009a683          	lw	a3,0(s3)
   1373e:	47f5                	li	a5,29
   13740:	12d7e263          	bltu	a5,a3,13864 <__sflush_r+0x1a8>
   13744:	204007b7          	lui	a5,0x20400
   13748:	0785                	addi	a5,a5,1 # 20400001 <__BSS_END__+0x203e3be9>
   1374a:	00d7d7b3          	srl	a5,a5,a3
   1374e:	8b85                	andi	a5,a5,1
   13750:	10078a63          	beqz	a5,13864 <__sflush_r+0x1a8>
   13754:	6c14                	ld	a3,24(s0)
   13756:	77fd                	lui	a5,0xfffff
   13758:	7ff78793          	addi	a5,a5,2047 # fffffffffffff7ff <__BSS_END__+0xfffffffffffe33e7>
   1375c:	8ff9                	and	a5,a5,a4
   1375e:	00f41823          	sh	a5,16(s0)
   13762:	00042423          	sw	zero,8(s0)
   13766:	e014                	sd	a3,0(s0)
   13768:	03371793          	slli	a5,a4,0x33
   1376c:	0007d563          	bgez	a5,13776 <__sflush_r+0xba>
   13770:	0009a783          	lw	a5,0(s3)
   13774:	cbcd                	beqz	a5,13826 <__sflush_r+0x16a>
   13776:	6c2c                	ld	a1,88(s0)
   13778:	0099a023          	sw	s1,0(s3)
   1377c:	c9d5                	beqz	a1,13830 <__sflush_r+0x174>
   1377e:	07440793          	addi	a5,s0,116
   13782:	00f58563          	beq	a1,a5,1378c <__sflush_r+0xd0>
   13786:	854e                	mv	a0,s3
   13788:	dcefd0ef          	jal	10d56 <_free_r>
   1378c:	64e2                	ld	s1,24(sp)
   1378e:	04043c23          	sd	zero,88(s0)
   13792:	70a2                	ld	ra,40(sp)
   13794:	7402                	ld	s0,32(sp)
   13796:	69a2                	ld	s3,8(sp)
   13798:	4501                	li	a0,0
   1379a:	6145                	addi	sp,sp,48
   1379c:	8082                	ret
   1379e:	e84a                	sd	s2,16(sp)
   137a0:	0185b903          	ld	s2,24(a1)
   137a4:	04090f63          	beqz	s2,13802 <__sflush_r+0x146>
   137a8:	ec26                	sd	s1,24(sp)
   137aa:	6184                	ld	s1,0(a1)
   137ac:	8b0d                	andi	a4,a4,3
   137ae:	0125b023          	sd	s2,0(a1)
   137b2:	412484bb          	subw	s1,s1,s2
   137b6:	4781                	li	a5,0
   137b8:	e311                	bnez	a4,137bc <__sflush_r+0x100>
   137ba:	519c                	lw	a5,32(a1)
   137bc:	c45c                	sw	a5,12(s0)
   137be:	00904663          	bgtz	s1,137ca <__sflush_r+0x10e>
   137c2:	a83d                	j	13800 <__sflush_r+0x144>
   137c4:	992a                	add	s2,s2,a0
   137c6:	02905d63          	blez	s1,13800 <__sflush_r+0x144>
   137ca:	603c                	ld	a5,64(s0)
   137cc:	780c                	ld	a1,48(s0)
   137ce:	86a6                	mv	a3,s1
   137d0:	864a                	mv	a2,s2
   137d2:	854e                	mv	a0,s3
   137d4:	9782                	jalr	a5
   137d6:	9c89                	subw	s1,s1,a0
   137d8:	fea046e3          	bgtz	a0,137c4 <__sflush_r+0x108>
   137dc:	01045783          	lhu	a5,16(s0)
   137e0:	6942                	ld	s2,16(sp)
   137e2:	0407e793          	ori	a5,a5,64
   137e6:	00f41823          	sh	a5,16(s0)
   137ea:	70a2                	ld	ra,40(sp)
   137ec:	7402                	ld	s0,32(sp)
   137ee:	64e2                	ld	s1,24(sp)
   137f0:	69a2                	ld	s3,8(sp)
   137f2:	557d                	li	a0,-1
   137f4:	6145                	addi	sp,sp,48
   137f6:	8082                	ret
   137f8:	59b4                	lw	a3,112(a1)
   137fa:	eed045e3          	bgtz	a3,136e4 <__sflush_r+0x28>
   137fe:	bf51                	j	13792 <__sflush_r+0xd6>
   13800:	64e2                	ld	s1,24(sp)
   13802:	6942                	ld	s2,16(sp)
   13804:	b779                	j	13792 <__sflush_r+0xd6>
   13806:	6850                	ld	a2,144(s0)
   13808:	bf01                	j	13718 <__sflush_r+0x5c>
   1380a:	6c14                	ld	a3,24(s0)
   1380c:	77fd                	lui	a5,0xfffff
   1380e:	7ff78793          	addi	a5,a5,2047 # fffffffffffff7ff <__BSS_END__+0xfffffffffffe33e7>
   13812:	8ff9                	and	a5,a5,a4
   13814:	00f41823          	sh	a5,16(s0)
   13818:	00042423          	sw	zero,8(s0)
   1381c:	e014                	sd	a3,0(s0)
   1381e:	03371793          	slli	a5,a4,0x33
   13822:	f407dae3          	bgez	a5,13776 <__sflush_r+0xba>
   13826:	6c2c                	ld	a1,88(s0)
   13828:	e848                	sd	a0,144(s0)
   1382a:	0099a023          	sw	s1,0(s3)
   1382e:	f9a1                	bnez	a1,1377e <__sflush_r+0xc2>
   13830:	64e2                	ld	s1,24(sp)
   13832:	b785                	j	13792 <__sflush_r+0xd6>
   13834:	0009a783          	lw	a5,0(s3)
   13838:	ec078ce3          	beqz	a5,13710 <__sflush_r+0x54>
   1383c:	fe378713          	addi	a4,a5,-29
   13840:	17a9                	addi	a5,a5,-22
   13842:	00173713          	seqz	a4,a4
   13846:	0017b793          	seqz	a5,a5
   1384a:	8fd9                	or	a5,a5,a4
   1384c:	c789                	beqz	a5,13856 <__sflush_r+0x19a>
   1384e:	0099a023          	sw	s1,0(s3)
   13852:	64e2                	ld	s1,24(sp)
   13854:	bf3d                	j	13792 <__sflush_r+0xd6>
   13856:	01045783          	lhu	a5,16(s0)
   1385a:	0407e793          	ori	a5,a5,64
   1385e:	00f41823          	sh	a5,16(s0)
   13862:	b761                	j	137ea <__sflush_r+0x12e>
   13864:	04076713          	ori	a4,a4,64
   13868:	00e41823          	sh	a4,16(s0)
   1386c:	bfbd                	j	137ea <__sflush_r+0x12e>

000000000001386e <_fflush_r>:
   1386e:	87aa                	mv	a5,a0
   13870:	c119                	beqz	a0,13876 <_fflush_r+0x8>
   13872:	6538                	ld	a4,72(a0)
   13874:	cb01                	beqz	a4,13884 <_fflush_r+0x16>
   13876:	01059703          	lh	a4,16(a1)
   1387a:	e319                	bnez	a4,13880 <_fflush_r+0x12>
   1387c:	4501                	li	a0,0
   1387e:	8082                	ret
   13880:	853e                	mv	a0,a5
   13882:	bd2d                	j	136bc <__sflush_r>
   13884:	1101                	addi	sp,sp,-32
   13886:	e42e                	sd	a1,8(sp)
   13888:	ec06                	sd	ra,24(sp)
   1388a:	e02a                	sd	a0,0(sp)
   1388c:	c8dfc0ef          	jal	10518 <__sinit>
   13890:	65a2                	ld	a1,8(sp)
   13892:	6782                	ld	a5,0(sp)
   13894:	01059703          	lh	a4,16(a1)
   13898:	c709                	beqz	a4,138a2 <_fflush_r+0x34>
   1389a:	60e2                	ld	ra,24(sp)
   1389c:	853e                	mv	a0,a5
   1389e:	6105                	addi	sp,sp,32
   138a0:	bd31                	j	136bc <__sflush_r>
   138a2:	60e2                	ld	ra,24(sp)
   138a4:	4501                	li	a0,0
   138a6:	6105                	addi	sp,sp,32
   138a8:	8082                	ret

00000000000138aa <fflush>:
   138aa:	c91d                	beqz	a0,138e0 <fflush+0x36>
   138ac:	85aa                	mv	a1,a0
   138ae:	1f81b503          	ld	a0,504(gp) # 1be10 <_impure_ptr>
   138b2:	c119                	beqz	a0,138b8 <fflush+0xe>
   138b4:	653c                	ld	a5,72(a0)
   138b6:	c799                	beqz	a5,138c4 <fflush+0x1a>
   138b8:	01059783          	lh	a5,16(a1)
   138bc:	e399                	bnez	a5,138c2 <fflush+0x18>
   138be:	4501                	li	a0,0
   138c0:	8082                	ret
   138c2:	bbed                	j	136bc <__sflush_r>
   138c4:	1101                	addi	sp,sp,-32
   138c6:	e42e                	sd	a1,8(sp)
   138c8:	e02a                	sd	a0,0(sp)
   138ca:	ec06                	sd	ra,24(sp)
   138cc:	c4dfc0ef          	jal	10518 <__sinit>
   138d0:	65a2                	ld	a1,8(sp)
   138d2:	6502                	ld	a0,0(sp)
   138d4:	01059783          	lh	a5,16(a1)
   138d8:	cf99                	beqz	a5,138f6 <fflush+0x4c>
   138da:	60e2                	ld	ra,24(sp)
   138dc:	6105                	addi	sp,sp,32
   138de:	bbf9                	j	136bc <__sflush_r>
   138e0:	666d                	lui	a2,0x1b
   138e2:	65d1                	lui	a1,0x14
   138e4:	656d                	lui	a0,0x1b
   138e6:	27060613          	addi	a2,a2,624 # 1b270 <__sglue>
   138ea:	86e58593          	addi	a1,a1,-1938 # 1386e <_fflush_r>
   138ee:	28850513          	addi	a0,a0,648 # 1b288 <_impure_data>
   138f2:	c61fc06f          	j	10552 <_fwalk_sglue>
   138f6:	60e2                	ld	ra,24(sp)
   138f8:	4501                	li	a0,0
   138fa:	6105                	addi	sp,sp,32
   138fc:	8082                	ret

00000000000138fe <__sfvwrite_r>:
   138fe:	6a1c                	ld	a5,16(a2)
   13900:	18078d63          	beqz	a5,13a9a <__sfvwrite_r+0x19c>
   13904:	01059683          	lh	a3,16(a1)
   13908:	711d                	addi	sp,sp,-96
   1390a:	e8a2                	sd	s0,80(sp)
   1390c:	f852                	sd	s4,48(sp)
   1390e:	f456                	sd	s5,40(sp)
   13910:	ec86                	sd	ra,88(sp)
   13912:	0086f793          	andi	a5,a3,8
   13916:	842e                	mv	s0,a1
   13918:	8a2a                	mv	s4,a0
   1391a:	8ab2                	mv	s5,a2
   1391c:	c7bd                	beqz	a5,1398a <__sfvwrite_r+0x8c>
   1391e:	6d9c                	ld	a5,24(a1)
   13920:	c7ad                	beqz	a5,1398a <__sfvwrite_r+0x8c>
   13922:	e4a6                	sd	s1,72(sp)
   13924:	e0ca                	sd	s2,64(sp)
   13926:	fc4e                	sd	s3,56(sp)
   13928:	f05a                	sd	s6,32(sp)
   1392a:	0026f793          	andi	a5,a3,2
   1392e:	000ab483          	ld	s1,0(s5)
   13932:	cfad                	beqz	a5,139ac <__sfvwrite_r+0xae>
   13934:	80000b37          	lui	s6,0x80000
   13938:	c00b4b13          	xori	s6,s6,-1024
   1393c:	4981                	li	s3,0
   1393e:	4901                	li	s2,0
   13940:	864e                	mv	a2,s3
   13942:	8552                	mv	a0,s4
   13944:	14090563          	beqz	s2,13a8e <__sfvwrite_r+0x190>
   13948:	86ca                	mv	a3,s2
   1394a:	012b7663          	bgeu	s6,s2,13956 <__sfvwrite_r+0x58>
   1394e:	800006b7          	lui	a3,0x80000
   13952:	c006c693          	xori	a3,a3,-1024
   13956:	603c                	ld	a5,64(s0)
   13958:	780c                	ld	a1,48(s0)
   1395a:	2681                	sext.w	a3,a3
   1395c:	9782                	jalr	a5
   1395e:	2ea05163          	blez	a0,13c40 <__sfvwrite_r+0x342>
   13962:	010ab783          	ld	a5,16(s5)
   13966:	99aa                	add	s3,s3,a0
   13968:	40a90933          	sub	s2,s2,a0
   1396c:	8f89                	sub	a5,a5,a0
   1396e:	00fab823          	sd	a5,16(s5)
   13972:	f7f9                	bnez	a5,13940 <__sfvwrite_r+0x42>
   13974:	60e6                	ld	ra,88(sp)
   13976:	6446                	ld	s0,80(sp)
   13978:	64a6                	ld	s1,72(sp)
   1397a:	6906                	ld	s2,64(sp)
   1397c:	79e2                	ld	s3,56(sp)
   1397e:	7b02                	ld	s6,32(sp)
   13980:	7a42                	ld	s4,48(sp)
   13982:	7aa2                	ld	s5,40(sp)
   13984:	4501                	li	a0,0
   13986:	6125                	addi	sp,sp,96
   13988:	8082                	ret
   1398a:	85a2                	mv	a1,s0
   1398c:	8552                	mv	a0,s4
   1398e:	500000ef          	jal	13e8e <__swsetup_r>
   13992:	12051763          	bnez	a0,13ac0 <__sfvwrite_r+0x1c2>
   13996:	01041683          	lh	a3,16(s0)
   1399a:	e4a6                	sd	s1,72(sp)
   1399c:	e0ca                	sd	s2,64(sp)
   1399e:	fc4e                	sd	s3,56(sp)
   139a0:	f05a                	sd	s6,32(sp)
   139a2:	0026f793          	andi	a5,a3,2
   139a6:	000ab483          	ld	s1,0(s5)
   139aa:	f7c9                	bnez	a5,13934 <__sfvwrite_r+0x36>
   139ac:	ec5e                	sd	s7,24(sp)
   139ae:	e862                	sd	s8,16(sp)
   139b0:	0016f793          	andi	a5,a3,1
   139b4:	10079d63          	bnez	a5,13ace <__sfvwrite_r+0x1d0>
   139b8:	601c                	ld	a5,0(s0)
   139ba:	80000737          	lui	a4,0x80000
   139be:	fff74c13          	not	s8,a4
   139c2:	4b01                	li	s6,0
   139c4:	4981                	li	s3,0
   139c6:	0a098e63          	beqz	s3,13a82 <__sfvwrite_r+0x184>
   139ca:	2006f713          	andi	a4,a3,512
   139ce:	00c42903          	lw	s2,12(s0)
   139d2:	853e                	mv	a0,a5
   139d4:	18070563          	beqz	a4,13b5e <__sfvwrite_r+0x260>
   139d8:	0729ee63          	bltu	s3,s2,13a54 <__sfvwrite_r+0x156>
   139dc:	4806f713          	andi	a4,a3,1152
   139e0:	8bca                	mv	s7,s2
   139e2:	cb3d                	beqz	a4,13a58 <__sfvwrite_r+0x15a>
   139e4:	5010                	lw	a2,32(s0)
   139e6:	6c0c                	ld	a1,24(s0)
   139e8:	0016171b          	slliw	a4,a2,0x1
   139ec:	9f31                	addw	a4,a4,a2
   139ee:	8f8d                	sub	a5,a5,a1
   139f0:	01f7591b          	srliw	s2,a4,0x1f
   139f4:	00078b9b          	sext.w	s7,a5
   139f8:	00e9093b          	addw	s2,s2,a4
   139fc:	001b8713          	addi	a4,s7,1
   13a00:	4019591b          	sraiw	s2,s2,0x1
   13a04:	974e                	add	a4,a4,s3
   13a06:	00e97563          	bgeu	s2,a4,13a10 <__sfvwrite_r+0x112>
   13a0a:	2785                	addiw	a5,a5,1
   13a0c:	0137893b          	addw	s2,a5,s3
   13a10:	4006f693          	andi	a3,a3,1024
   13a14:	1e068b63          	beqz	a3,13c0a <__sfvwrite_r+0x30c>
   13a18:	85ca                	mv	a1,s2
   13a1a:	8552                	mv	a0,s4
   13a1c:	d70fd0ef          	jal	10f8c <_malloc_r>
   13a20:	22050363          	beqz	a0,13c46 <__sfvwrite_r+0x348>
   13a24:	6c0c                	ld	a1,24(s0)
   13a26:	865e                	mv	a2,s7
   13a28:	e42a                	sd	a0,8(sp)
   13a2a:	149000ef          	jal	14372 <memcpy>
   13a2e:	01045703          	lhu	a4,16(s0)
   13a32:	67a2                	ld	a5,8(sp)
   13a34:	b7f77713          	andi	a4,a4,-1153
   13a38:	08076713          	ori	a4,a4,128
   13a3c:	00e41823          	sh	a4,16(s0)
   13a40:	01778533          	add	a0,a5,s7
   13a44:	41790bbb          	subw	s7,s2,s7
   13a48:	ec1c                	sd	a5,24(s0)
   13a4a:	e008                	sd	a0,0(s0)
   13a4c:	01742623          	sw	s7,12(s0)
   13a50:	03242023          	sw	s2,32(s0)
   13a54:	8bce                	mv	s7,s3
   13a56:	894e                	mv	s2,s3
   13a58:	85da                	mv	a1,s6
   13a5a:	864a                	mv	a2,s2
   13a5c:	61e000ef          	jal	1407a <memmove>
   13a60:	4454                	lw	a3,12(s0)
   13a62:	601c                	ld	a5,0(s0)
   13a64:	010ab703          	ld	a4,16(s5)
   13a68:	417686bb          	subw	a3,a3,s7
   13a6c:	97ca                	add	a5,a5,s2
   13a6e:	c454                	sw	a3,12(s0)
   13a70:	e01c                	sd	a5,0(s0)
   13a72:	41370733          	sub	a4,a4,s3
   13a76:	00eab823          	sd	a4,16(s5)
   13a7a:	1c070063          	beqz	a4,13c3a <__sfvwrite_r+0x33c>
   13a7e:	01041683          	lh	a3,16(s0)
   13a82:	0004bb03          	ld	s6,0(s1)
   13a86:	0084b983          	ld	s3,8(s1)
   13a8a:	04c1                	addi	s1,s1,16
   13a8c:	bf2d                	j	139c6 <__sfvwrite_r+0xc8>
   13a8e:	0004b983          	ld	s3,0(s1)
   13a92:	0084b903          	ld	s2,8(s1)
   13a96:	04c1                	addi	s1,s1,16
   13a98:	b565                	j	13940 <__sfvwrite_r+0x42>
   13a9a:	4501                	li	a0,0
   13a9c:	8082                	ret
   13a9e:	85a2                	mv	a1,s0
   13aa0:	8552                	mv	a0,s4
   13aa2:	dcdff0ef          	jal	1386e <_fflush_r>
   13aa6:	cd2d                	beqz	a0,13b20 <__sfvwrite_r+0x222>
   13aa8:	01041783          	lh	a5,16(s0)
   13aac:	6be2                	ld	s7,24(sp)
   13aae:	6c42                	ld	s8,16(sp)
   13ab0:	64a6                	ld	s1,72(sp)
   13ab2:	6906                	ld	s2,64(sp)
   13ab4:	79e2                	ld	s3,56(sp)
   13ab6:	7b02                	ld	s6,32(sp)
   13ab8:	0407e793          	ori	a5,a5,64
   13abc:	00f41823          	sh	a5,16(s0)
   13ac0:	60e6                	ld	ra,88(sp)
   13ac2:	6446                	ld	s0,80(sp)
   13ac4:	7a42                	ld	s4,48(sp)
   13ac6:	7aa2                	ld	s5,40(sp)
   13ac8:	557d                	li	a0,-1
   13aca:	6125                	addi	sp,sp,96
   13acc:	8082                	ret
   13ace:	4b01                	li	s6,0
   13ad0:	4c01                	li	s8,0
   13ad2:	4501                	li	a0,0
   13ad4:	4b81                	li	s7,0
   13ad6:	060b0263          	beqz	s6,13b3a <__sfvwrite_r+0x23c>
   13ada:	c925                	beqz	a0,13b4a <__sfvwrite_r+0x24c>
   13adc:	8962                	mv	s2,s8
   13ade:	018b7363          	bgeu	s6,s8,13ae4 <__sfvwrite_r+0x1e6>
   13ae2:	895a                	mv	s2,s6
   13ae4:	5014                	lw	a3,32(s0)
   13ae6:	00c42983          	lw	s3,12(s0)
   13aea:	6008                	ld	a0,0(s0)
   13aec:	6c1c                	ld	a5,24(s0)
   13aee:	00d989bb          	addw	s3,s3,a3
   13af2:	0129a733          	slt	a4,s3,s2
   13af6:	00a7b7b3          	sltu	a5,a5,a0
   13afa:	8ff9                	and	a5,a5,a4
   13afc:	0e079863          	bnez	a5,13bec <__sfvwrite_r+0x2ee>
   13b00:	0cd94963          	blt	s2,a3,13bd2 <__sfvwrite_r+0x2d4>
   13b04:	603c                	ld	a5,64(s0)
   13b06:	780c                	ld	a1,48(s0)
   13b08:	865e                	mv	a2,s7
   13b0a:	8552                	mv	a0,s4
   13b0c:	9782                	jalr	a5
   13b0e:	892a                	mv	s2,a0
   13b10:	f8a05ce3          	blez	a0,13aa8 <__sfvwrite_r+0x1aa>
   13b14:	89aa                	mv	s3,a0
   13b16:	413c0c3b          	subw	s8,s8,s3
   13b1a:	4505                	li	a0,1
   13b1c:	f80c01e3          	beqz	s8,13a9e <__sfvwrite_r+0x1a0>
   13b20:	010ab783          	ld	a5,16(s5)
   13b24:	412787b3          	sub	a5,a5,s2
   13b28:	00fab823          	sd	a5,16(s5)
   13b2c:	10078763          	beqz	a5,13c3a <__sfvwrite_r+0x33c>
   13b30:	412b0b33          	sub	s6,s6,s2
   13b34:	9bca                	add	s7,s7,s2
   13b36:	fa0b12e3          	bnez	s6,13ada <__sfvwrite_r+0x1dc>
   13b3a:	0084bb03          	ld	s6,8(s1)
   13b3e:	87a6                	mv	a5,s1
   13b40:	04c1                	addi	s1,s1,16
   13b42:	fe0b0ce3          	beqz	s6,13b3a <__sfvwrite_r+0x23c>
   13b46:	0007bb83          	ld	s7,0(a5)
   13b4a:	865a                	mv	a2,s6
   13b4c:	45a9                	li	a1,10
   13b4e:	855e                	mv	a0,s7
   13b50:	1b5000ef          	jal	14504 <memchr>
   13b54:	c165                	beqz	a0,13c34 <__sfvwrite_r+0x336>
   13b56:	0505                	addi	a0,a0,1
   13b58:	41750c3b          	subw	s8,a0,s7
   13b5c:	b741                	j	13adc <__sfvwrite_r+0x1de>
   13b5e:	6c18                	ld	a4,24(s0)
   13b60:	04f76363          	bltu	a4,a5,13ba6 <__sfvwrite_r+0x2a8>
   13b64:	5018                	lw	a4,32(s0)
   13b66:	04e9e063          	bltu	s3,a4,13ba6 <__sfvwrite_r+0x2a8>
   13b6a:	86ce                	mv	a3,s3
   13b6c:	013c7363          	bgeu	s8,s3,13b72 <__sfvwrite_r+0x274>
   13b70:	86e2                	mv	a3,s8
   13b72:	02e6c6bb          	divw	a3,a3,a4
   13b76:	603c                	ld	a5,64(s0)
   13b78:	780c                	ld	a1,48(s0)
   13b7a:	865a                	mv	a2,s6
   13b7c:	8552                	mv	a0,s4
   13b7e:	02e686bb          	mulw	a3,a3,a4
   13b82:	9782                	jalr	a5
   13b84:	f2a052e3          	blez	a0,13aa8 <__sfvwrite_r+0x1aa>
   13b88:	892a                	mv	s2,a0
   13b8a:	010ab783          	ld	a5,16(s5)
   13b8e:	412989b3          	sub	s3,s3,s2
   13b92:	412787b3          	sub	a5,a5,s2
   13b96:	00fab823          	sd	a5,16(s5)
   13b9a:	c3c5                	beqz	a5,13c3a <__sfvwrite_r+0x33c>
   13b9c:	01041683          	lh	a3,16(s0)
   13ba0:	601c                	ld	a5,0(s0)
   13ba2:	9b4a                	add	s6,s6,s2
   13ba4:	b50d                	j	139c6 <__sfvwrite_r+0xc8>
   13ba6:	0129f363          	bgeu	s3,s2,13bac <__sfvwrite_r+0x2ae>
   13baa:	894e                	mv	s2,s3
   13bac:	853e                	mv	a0,a5
   13bae:	864a                	mv	a2,s2
   13bb0:	85da                	mv	a1,s6
   13bb2:	4c8000ef          	jal	1407a <memmove>
   13bb6:	601c                	ld	a5,0(s0)
   13bb8:	4458                	lw	a4,12(s0)
   13bba:	97ca                	add	a5,a5,s2
   13bbc:	4127073b          	subw	a4,a4,s2
   13bc0:	e01c                	sd	a5,0(s0)
   13bc2:	c458                	sw	a4,12(s0)
   13bc4:	f379                	bnez	a4,13b8a <__sfvwrite_r+0x28c>
   13bc6:	85a2                	mv	a1,s0
   13bc8:	8552                	mv	a0,s4
   13bca:	ca5ff0ef          	jal	1386e <_fflush_r>
   13bce:	dd55                	beqz	a0,13b8a <__sfvwrite_r+0x28c>
   13bd0:	bde1                	j	13aa8 <__sfvwrite_r+0x1aa>
   13bd2:	864a                	mv	a2,s2
   13bd4:	85de                	mv	a1,s7
   13bd6:	4a4000ef          	jal	1407a <memmove>
   13bda:	4458                	lw	a4,12(s0)
   13bdc:	601c                	ld	a5,0(s0)
   13bde:	89ca                	mv	s3,s2
   13be0:	4127073b          	subw	a4,a4,s2
   13be4:	97ca                	add	a5,a5,s2
   13be6:	c458                	sw	a4,12(s0)
   13be8:	e01c                	sd	a5,0(s0)
   13bea:	b735                	j	13b16 <__sfvwrite_r+0x218>
   13bec:	85de                	mv	a1,s7
   13bee:	864e                	mv	a2,s3
   13bf0:	48a000ef          	jal	1407a <memmove>
   13bf4:	601c                	ld	a5,0(s0)
   13bf6:	85a2                	mv	a1,s0
   13bf8:	8552                	mv	a0,s4
   13bfa:	97ce                	add	a5,a5,s3
   13bfc:	e01c                	sd	a5,0(s0)
   13bfe:	c71ff0ef          	jal	1386e <_fflush_r>
   13c02:	ea0513e3          	bnez	a0,13aa8 <__sfvwrite_r+0x1aa>
   13c06:	894e                	mv	s2,s3
   13c08:	b739                	j	13b16 <__sfvwrite_r+0x218>
   13c0a:	864a                	mv	a2,s2
   13c0c:	8552                	mv	a0,s4
   13c0e:	65d020ef          	jal	16a6a <_realloc_r>
   13c12:	87aa                	mv	a5,a0
   13c14:	e20516e3          	bnez	a0,13a40 <__sfvwrite_r+0x142>
   13c18:	6c0c                	ld	a1,24(s0)
   13c1a:	8552                	mv	a0,s4
   13c1c:	93afd0ef          	jal	10d56 <_free_r>
   13c20:	01045783          	lhu	a5,16(s0)
   13c24:	4731                	li	a4,12
   13c26:	6be2                	ld	s7,24(sp)
   13c28:	6c42                	ld	s8,16(sp)
   13c2a:	00ea2023          	sw	a4,0(s4)
   13c2e:	f7f7f793          	andi	a5,a5,-129
   13c32:	bdbd                	j	13ab0 <__sfvwrite_r+0x1b2>
   13c34:	001b0c1b          	addiw	s8,s6,1 # ffffffff80000001 <__BSS_END__+0xffffffff7ffe3be9>
   13c38:	b555                	j	13adc <__sfvwrite_r+0x1de>
   13c3a:	6be2                	ld	s7,24(sp)
   13c3c:	6c42                	ld	s8,16(sp)
   13c3e:	bb1d                	j	13974 <__sfvwrite_r+0x76>
   13c40:	01041783          	lh	a5,16(s0)
   13c44:	b5b5                	j	13ab0 <__sfvwrite_r+0x1b2>
   13c46:	47b1                	li	a5,12
   13c48:	00fa2023          	sw	a5,0(s4)
   13c4c:	6be2                	ld	s7,24(sp)
   13c4e:	01041783          	lh	a5,16(s0)
   13c52:	6c42                	ld	s8,16(sp)
   13c54:	bdb1                	j	13ab0 <__sfvwrite_r+0x1b2>

0000000000013c56 <_putc_r>:
   13c56:	86aa                	mv	a3,a0
   13c58:	c119                	beqz	a0,13c5e <_putc_r+0x8>
   13c5a:	653c                	ld	a5,72(a0)
   13c5c:	cf95                	beqz	a5,13c98 <_putc_r+0x42>
   13c5e:	465c                	lw	a5,12(a2)
   13c60:	0ff5f813          	zext.b	a6,a1
   13c64:	37fd                	addiw	a5,a5,-1
   13c66:	c65c                	sw	a5,12(a2)
   13c68:	0007df63          	bgez	a5,13c86 <_putc_r+0x30>
   13c6c:	5618                	lw	a4,40(a2)
   13c6e:	ff680513          	addi	a0,a6,-10
   13c72:	00a03533          	snez	a0,a0
   13c76:	00e7a7b3          	slt	a5,a5,a4
   13c7a:	0017b793          	seqz	a5,a5
   13c7e:	8fe9                	and	a5,a5,a0
   13c80:	e399                	bnez	a5,13c86 <_putc_r+0x30>
   13c82:	8536                	mv	a0,a3
   13c84:	aa11                	j	13d98 <__swbuf_r>
   13c86:	621c                	ld	a5,0(a2)
   13c88:	0ff5f513          	zext.b	a0,a1
   13c8c:	00178713          	addi	a4,a5,1
   13c90:	e218                	sd	a4,0(a2)
   13c92:	01078023          	sb	a6,0(a5)
   13c96:	8082                	ret
   13c98:	7179                	addi	sp,sp,-48
   13c9a:	ec32                	sd	a2,24(sp)
   13c9c:	e82e                	sd	a1,16(sp)
   13c9e:	f406                	sd	ra,40(sp)
   13ca0:	e42a                	sd	a0,8(sp)
   13ca2:	877fc0ef          	jal	10518 <__sinit>
   13ca6:	6662                	ld	a2,24(sp)
   13ca8:	65c2                	ld	a1,16(sp)
   13caa:	66a2                	ld	a3,8(sp)
   13cac:	465c                	lw	a5,12(a2)
   13cae:	0ff5f813          	zext.b	a6,a1
   13cb2:	37fd                	addiw	a5,a5,-1
   13cb4:	c65c                	sw	a5,12(a2)
   13cb6:	0007dd63          	bgez	a5,13cd0 <_putc_r+0x7a>
   13cba:	5618                	lw	a4,40(a2)
   13cbc:	ff680513          	addi	a0,a6,-10
   13cc0:	00a03533          	snez	a0,a0
   13cc4:	00e7a7b3          	slt	a5,a5,a4
   13cc8:	0017b793          	seqz	a5,a5
   13ccc:	8fe9                	and	a5,a5,a0
   13cce:	cf81                	beqz	a5,13ce6 <_putc_r+0x90>
   13cd0:	621c                	ld	a5,0(a2)
   13cd2:	0ff5f513          	zext.b	a0,a1
   13cd6:	00178713          	addi	a4,a5,1
   13cda:	e218                	sd	a4,0(a2)
   13cdc:	01078023          	sb	a6,0(a5)
   13ce0:	70a2                	ld	ra,40(sp)
   13ce2:	6145                	addi	sp,sp,48
   13ce4:	8082                	ret
   13ce6:	70a2                	ld	ra,40(sp)
   13ce8:	8536                	mv	a0,a3
   13cea:	6145                	addi	sp,sp,48
   13cec:	a075                	j	13d98 <__swbuf_r>

0000000000013cee <putc>:
   13cee:	1f81b803          	ld	a6,504(gp) # 1be10 <_impure_ptr>
   13cf2:	86aa                	mv	a3,a0
   13cf4:	00080563          	beqz	a6,13cfe <putc+0x10>
   13cf8:	04883783          	ld	a5,72(a6)
   13cfc:	c3a1                	beqz	a5,13d3c <putc+0x4e>
   13cfe:	45dc                	lw	a5,12(a1)
   13d00:	0ff6f613          	zext.b	a2,a3
   13d04:	37fd                	addiw	a5,a5,-1
   13d06:	c5dc                	sw	a5,12(a1)
   13d08:	0207d163          	bgez	a5,13d2a <putc+0x3c>
   13d0c:	5598                	lw	a4,40(a1)
   13d0e:	ff660513          	addi	a0,a2,-10
   13d12:	00a03533          	snez	a0,a0
   13d16:	00e7a7b3          	slt	a5,a5,a4
   13d1a:	0017b793          	seqz	a5,a5
   13d1e:	8fe9                	and	a5,a5,a0
   13d20:	e789                	bnez	a5,13d2a <putc+0x3c>
   13d22:	862e                	mv	a2,a1
   13d24:	8542                	mv	a0,a6
   13d26:	85b6                	mv	a1,a3
   13d28:	a885                	j	13d98 <__swbuf_r>
   13d2a:	619c                	ld	a5,0(a1)
   13d2c:	0ff6f513          	zext.b	a0,a3
   13d30:	00178713          	addi	a4,a5,1
   13d34:	e198                	sd	a4,0(a1)
   13d36:	00c78023          	sb	a2,0(a5)
   13d3a:	8082                	ret
   13d3c:	7179                	addi	sp,sp,-48
   13d3e:	e82a                	sd	a0,16(sp)
   13d40:	8542                	mv	a0,a6
   13d42:	ec2e                	sd	a1,24(sp)
   13d44:	e442                	sd	a6,8(sp)
   13d46:	f406                	sd	ra,40(sp)
   13d48:	fd0fc0ef          	jal	10518 <__sinit>
   13d4c:	65e2                	ld	a1,24(sp)
   13d4e:	66c2                	ld	a3,16(sp)
   13d50:	6822                	ld	a6,8(sp)
   13d52:	45dc                	lw	a5,12(a1)
   13d54:	0ff6f613          	zext.b	a2,a3
   13d58:	37fd                	addiw	a5,a5,-1
   13d5a:	c5dc                	sw	a5,12(a1)
   13d5c:	0007dd63          	bgez	a5,13d76 <putc+0x88>
   13d60:	5598                	lw	a4,40(a1)
   13d62:	ff660513          	addi	a0,a2,-10
   13d66:	00a03533          	snez	a0,a0
   13d6a:	00e7a7b3          	slt	a5,a5,a4
   13d6e:	0017b793          	seqz	a5,a5
   13d72:	8fe9                	and	a5,a5,a0
   13d74:	cf81                	beqz	a5,13d8c <putc+0x9e>
   13d76:	619c                	ld	a5,0(a1)
   13d78:	0ff6f513          	zext.b	a0,a3
   13d7c:	00178713          	addi	a4,a5,1
   13d80:	e198                	sd	a4,0(a1)
   13d82:	00c78023          	sb	a2,0(a5)
   13d86:	70a2                	ld	ra,40(sp)
   13d88:	6145                	addi	sp,sp,48
   13d8a:	8082                	ret
   13d8c:	70a2                	ld	ra,40(sp)
   13d8e:	862e                	mv	a2,a1
   13d90:	85b6                	mv	a1,a3
   13d92:	8542                	mv	a0,a6
   13d94:	6145                	addi	sp,sp,48
   13d96:	a009                	j	13d98 <__swbuf_r>

0000000000013d98 <__swbuf_r>:
   13d98:	7179                	addi	sp,sp,-48
   13d9a:	f022                	sd	s0,32(sp)
   13d9c:	ec26                	sd	s1,24(sp)
   13d9e:	f406                	sd	ra,40(sp)
   13da0:	84aa                	mv	s1,a0
   13da2:	842e                	mv	s0,a1
   13da4:	c119                	beqz	a0,13daa <__swbuf_r+0x12>
   13da6:	653c                	ld	a5,72(a0)
   13da8:	cbe1                	beqz	a5,13e78 <__swbuf_r+0xe0>
   13daa:	5618                	lw	a4,40(a2)
   13dac:	01061783          	lh	a5,16(a2)
   13db0:	c658                	sw	a4,12(a2)
   13db2:	0087f713          	andi	a4,a5,8
   13db6:	c32d                	beqz	a4,13e18 <__swbuf_r+0x80>
   13db8:	6e18                	ld	a4,24(a2)
   13dba:	cf39                	beqz	a4,13e18 <__swbuf_r+0x80>
   13dbc:	03279693          	slli	a3,a5,0x32
   13dc0:	0ac62703          	lw	a4,172(a2)
   13dc4:	6589                	lui	a1,0x2
   13dc6:	0606d963          	bgez	a3,13e38 <__swbuf_r+0xa0>
   13dca:	03271793          	slli	a5,a4,0x32
   13dce:	0a07c363          	bltz	a5,13e74 <__swbuf_r+0xdc>
   13dd2:	6218                	ld	a4,0(a2)
   13dd4:	6e1c                	ld	a5,24(a2)
   13dd6:	5214                	lw	a3,32(a2)
   13dd8:	40f707bb          	subw	a5,a4,a5
   13ddc:	06d7dd63          	bge	a5,a3,13e56 <__swbuf_r+0xbe>
   13de0:	2785                	addiw	a5,a5,1
   13de2:	4654                	lw	a3,12(a2)
   13de4:	00170593          	addi	a1,a4,1 # ffffffff80000001 <__BSS_END__+0xffffffff7ffe3be9>
   13de8:	e20c                	sd	a1,0(a2)
   13dea:	36fd                	addiw	a3,a3,-1 # 7fffffff <__BSS_END__+0x7ffe3be7>
   13dec:	c654                	sw	a3,12(a2)
   13dee:	00870023          	sb	s0,0(a4)
   13df2:	5218                	lw	a4,32(a2)
   13df4:	0ff47413          	zext.b	s0,s0
   13df8:	06f70963          	beq	a4,a5,13e6a <__swbuf_r+0xd2>
   13dfc:	01065783          	lhu	a5,16(a2)
   13e00:	ff640713          	addi	a4,s0,-10
   13e04:	00173713          	seqz	a4,a4
   13e08:	8ff9                	and	a5,a5,a4
   13e0a:	e3a5                	bnez	a5,13e6a <__swbuf_r+0xd2>
   13e0c:	70a2                	ld	ra,40(sp)
   13e0e:	8522                	mv	a0,s0
   13e10:	7402                	ld	s0,32(sp)
   13e12:	64e2                	ld	s1,24(sp)
   13e14:	6145                	addi	sp,sp,48
   13e16:	8082                	ret
   13e18:	85b2                	mv	a1,a2
   13e1a:	8526                	mv	a0,s1
   13e1c:	e432                	sd	a2,8(sp)
   13e1e:	070000ef          	jal	13e8e <__swsetup_r>
   13e22:	e929                	bnez	a0,13e74 <__swbuf_r+0xdc>
   13e24:	6622                	ld	a2,8(sp)
   13e26:	6589                	lui	a1,0x2
   13e28:	01061783          	lh	a5,16(a2)
   13e2c:	0ac62703          	lw	a4,172(a2)
   13e30:	03279693          	slli	a3,a5,0x32
   13e34:	f806cbe3          	bltz	a3,13dca <__swbuf_r+0x32>
   13e38:	76f9                	lui	a3,0xffffe
   13e3a:	16fd                	addi	a3,a3,-1 # ffffffffffffdfff <__BSS_END__+0xfffffffffffe1be7>
   13e3c:	8f75                	and	a4,a4,a3
   13e3e:	8fcd                	or	a5,a5,a1
   13e40:	00f61823          	sh	a5,16(a2)
   13e44:	0ae62623          	sw	a4,172(a2)
   13e48:	6e1c                	ld	a5,24(a2)
   13e4a:	6218                	ld	a4,0(a2)
   13e4c:	5214                	lw	a3,32(a2)
   13e4e:	40f707bb          	subw	a5,a4,a5
   13e52:	f8d7c7e3          	blt	a5,a3,13de0 <__swbuf_r+0x48>
   13e56:	85b2                	mv	a1,a2
   13e58:	8526                	mv	a0,s1
   13e5a:	e432                	sd	a2,8(sp)
   13e5c:	a13ff0ef          	jal	1386e <_fflush_r>
   13e60:	e911                	bnez	a0,13e74 <__swbuf_r+0xdc>
   13e62:	6622                	ld	a2,8(sp)
   13e64:	4785                	li	a5,1
   13e66:	6218                	ld	a4,0(a2)
   13e68:	bfad                	j	13de2 <__swbuf_r+0x4a>
   13e6a:	85b2                	mv	a1,a2
   13e6c:	8526                	mv	a0,s1
   13e6e:	a01ff0ef          	jal	1386e <_fflush_r>
   13e72:	dd49                	beqz	a0,13e0c <__swbuf_r+0x74>
   13e74:	547d                	li	s0,-1
   13e76:	bf59                	j	13e0c <__swbuf_r+0x74>
   13e78:	e432                	sd	a2,8(sp)
   13e7a:	e9efc0ef          	jal	10518 <__sinit>
   13e7e:	6622                	ld	a2,8(sp)
   13e80:	b72d                	j	13daa <__swbuf_r+0x12>

0000000000013e82 <__swbuf>:
   13e82:	87aa                	mv	a5,a0
   13e84:	1f81b503          	ld	a0,504(gp) # 1be10 <_impure_ptr>
   13e88:	862e                	mv	a2,a1
   13e8a:	85be                	mv	a1,a5
   13e8c:	b731                	j	13d98 <__swbuf_r>

0000000000013e8e <__swsetup_r>:
   13e8e:	1f81b703          	ld	a4,504(gp) # 1be10 <_impure_ptr>
   13e92:	1101                	addi	sp,sp,-32
   13e94:	ec06                	sd	ra,24(sp)
   13e96:	862a                	mv	a2,a0
   13e98:	87ae                	mv	a5,a1
   13e9a:	c319                	beqz	a4,13ea0 <__swsetup_r+0x12>
   13e9c:	6734                	ld	a3,72(a4)
   13e9e:	cedd                	beqz	a3,13f5c <__swsetup_r+0xce>
   13ea0:	01079703          	lh	a4,16(a5)
   13ea4:	00877693          	andi	a3,a4,8
   13ea8:	c29d                	beqz	a3,13ece <__swsetup_r+0x40>
   13eaa:	6f94                	ld	a3,24(a5)
   13eac:	ce8d                	beqz	a3,13ee6 <__swsetup_r+0x58>
   13eae:	01079703          	lh	a4,16(a5)
   13eb2:	00177613          	andi	a2,a4,1
   13eb6:	ea39                	bnez	a2,13f0c <__swsetup_r+0x7e>
   13eb8:	00277613          	andi	a2,a4,2
   13ebc:	4581                	li	a1,0
   13ebe:	e211                	bnez	a2,13ec2 <__swsetup_r+0x34>
   13ec0:	538c                	lw	a1,32(a5)
   13ec2:	c7cc                	sw	a1,12(a5)
   13ec4:	cab9                	beqz	a3,13f1a <__swsetup_r+0x8c>
   13ec6:	4501                	li	a0,0
   13ec8:	60e2                	ld	ra,24(sp)
   13eca:	6105                	addi	sp,sp,32
   13ecc:	8082                	ret
   13ece:	01077693          	andi	a3,a4,16
   13ed2:	cec9                	beqz	a3,13f6c <__swsetup_r+0xde>
   13ed4:	00477693          	andi	a3,a4,4
   13ed8:	eab1                	bnez	a3,13f2c <__swsetup_r+0x9e>
   13eda:	6f94                	ld	a3,24(a5)
   13edc:	00876713          	ori	a4,a4,8
   13ee0:	00e79823          	sh	a4,16(a5)
   13ee4:	f6e9                	bnez	a3,13eae <__swsetup_r+0x20>
   13ee6:	6b98                	ld	a4,16(a5)
   13ee8:	20000593          	li	a1,512
   13eec:	28077713          	andi	a4,a4,640
   13ef0:	fab70fe3          	beq	a4,a1,13eae <__swsetup_r+0x20>
   13ef4:	8532                	mv	a0,a2
   13ef6:	85be                	mv	a1,a5
   13ef8:	e03e                	sd	a5,0(sp)
   13efa:	7d9020ef          	jal	16ed2 <__smakebuf_r>
   13efe:	6782                	ld	a5,0(sp)
   13f00:	01079703          	lh	a4,16(a5)
   13f04:	6f94                	ld	a3,24(a5)
   13f06:	00177613          	andi	a2,a4,1
   13f0a:	d65d                	beqz	a2,13eb8 <__swsetup_r+0x2a>
   13f0c:	5390                	lw	a2,32(a5)
   13f0e:	0007a623          	sw	zero,12(a5)
   13f12:	40c0063b          	negw	a2,a2
   13f16:	d790                	sw	a2,40(a5)
   13f18:	f6dd                	bnez	a3,13ec6 <__swsetup_r+0x38>
   13f1a:	08077693          	andi	a3,a4,128
   13f1e:	d6c5                	beqz	a3,13ec6 <__swsetup_r+0x38>
   13f20:	04076713          	ori	a4,a4,64
   13f24:	00e79823          	sh	a4,16(a5)
   13f28:	557d                	li	a0,-1
   13f2a:	bf79                	j	13ec8 <__swsetup_r+0x3a>
   13f2c:	6fac                	ld	a1,88(a5)
   13f2e:	c185                	beqz	a1,13f4e <__swsetup_r+0xc0>
   13f30:	07478693          	addi	a3,a5,116
   13f34:	00d58b63          	beq	a1,a3,13f4a <__swsetup_r+0xbc>
   13f38:	8532                	mv	a0,a2
   13f3a:	e43e                	sd	a5,8(sp)
   13f3c:	e032                	sd	a2,0(sp)
   13f3e:	e19fc0ef          	jal	10d56 <_free_r>
   13f42:	67a2                	ld	a5,8(sp)
   13f44:	6602                	ld	a2,0(sp)
   13f46:	01079703          	lh	a4,16(a5)
   13f4a:	0407bc23          	sd	zero,88(a5)
   13f4e:	6f94                	ld	a3,24(a5)
   13f50:	fdb77713          	andi	a4,a4,-37
   13f54:	0007a423          	sw	zero,8(a5)
   13f58:	e394                	sd	a3,0(a5)
   13f5a:	b749                	j	13edc <__swsetup_r+0x4e>
   13f5c:	e02a                	sd	a0,0(sp)
   13f5e:	853a                	mv	a0,a4
   13f60:	e42e                	sd	a1,8(sp)
   13f62:	db6fc0ef          	jal	10518 <__sinit>
   13f66:	67a2                	ld	a5,8(sp)
   13f68:	6602                	ld	a2,0(sp)
   13f6a:	bf1d                	j	13ea0 <__swsetup_r+0x12>
   13f6c:	46a5                	li	a3,9
   13f6e:	04076713          	ori	a4,a4,64
   13f72:	c214                	sw	a3,0(a2)
   13f74:	00e79823          	sh	a4,16(a5)
   13f78:	557d                	li	a0,-1
   13f7a:	b7b9                	j	13ec8 <__swsetup_r+0x3a>

0000000000013f7c <strncpy>:
   13f7c:	431d                	li	t1,7
   13f7e:	872a                	mv	a4,a0
   13f80:	06c37063          	bgeu	t1,a2,13fe0 <strncpy+0x64>
   13f84:	7f7f8737          	lui	a4,0x7f7f8
   13f88:	f7f70713          	addi	a4,a4,-129 # 7f7f7f7f <__BSS_END__+0x7f7dbb67>
   13f8c:	feff07b7          	lui	a5,0xfeff0
   13f90:	02071893          	slli	a7,a4,0x20
   13f94:	eff78793          	addi	a5,a5,-257 # fffffffffefefeff <__BSS_END__+0xfffffffffefd3ae7>
   13f98:	98ba                	add	a7,a7,a4
   13f9a:	02079e13          	slli	t3,a5,0x20
   13f9e:	fff8c893          	not	a7,a7
   13fa2:	9e3e                	add	t3,t3,a5
   13fa4:	872a                	mv	a4,a0
   13fa6:	6194                	ld	a3,0(a1)
   13fa8:	01c687b3          	add	a5,a3,t3
   13fac:	fff6c813          	not	a6,a3
   13fb0:	0107f7b3          	and	a5,a5,a6
   13fb4:	0117f7b3          	and	a5,a5,a7
   13fb8:	e785                	bnez	a5,13fe0 <strncpy+0x64>
   13fba:	1661                	addi	a2,a2,-8
   13fbc:	e314                	sd	a3,0(a4)
   13fbe:	0721                	addi	a4,a4,8
   13fc0:	05a1                	addi	a1,a1,8 # 2008 <exit-0xe118>
   13fc2:	fec362e3          	bltu	t1,a2,13fa6 <strncpy+0x2a>
   13fc6:	0585                	addi	a1,a1,1
   13fc8:	00170793          	addi	a5,a4,1
   13fcc:	ce11                	beqz	a2,13fe8 <strncpy+0x6c>
   13fce:	fff5c683          	lbu	a3,-1(a1)
   13fd2:	fff60813          	addi	a6,a2,-1
   13fd6:	fed78fa3          	sb	a3,-1(a5)
   13fda:	ca81                	beqz	a3,13fea <strncpy+0x6e>
   13fdc:	873e                	mv	a4,a5
   13fde:	8642                	mv	a2,a6
   13fe0:	0585                	addi	a1,a1,1
   13fe2:	00170793          	addi	a5,a4,1
   13fe6:	f665                	bnez	a2,13fce <strncpy+0x52>
   13fe8:	8082                	ret
   13fea:	9732                	add	a4,a4,a2
   13fec:	00080863          	beqz	a6,13ffc <strncpy+0x80>
   13ff0:	0785                	addi	a5,a5,1
   13ff2:	fe078fa3          	sb	zero,-1(a5)
   13ff6:	fee79de3          	bne	a5,a4,13ff0 <strncpy+0x74>
   13ffa:	8082                	ret
   13ffc:	8082                	ret

0000000000013ffe <__localeconv_l>:
   13ffe:	10050513          	addi	a0,a0,256
   14002:	8082                	ret

0000000000014004 <_localeconv_r>:
   14004:	0d818513          	addi	a0,gp,216 # 1bcf0 <__global_pointer$+0xd8>
   14008:	8082                	ret

000000000001400a <localeconv>:
   1400a:	0d818513          	addi	a0,gp,216 # 1bcf0 <__global_pointer$+0xd8>
   1400e:	8082                	ret

0000000000014010 <_sbrk_r>:
   14010:	1101                	addi	sp,sp,-32
   14012:	e822                	sd	s0,16(sp)
   14014:	e426                	sd	s1,8(sp)
   14016:	84aa                	mv	s1,a0
   14018:	852e                	mv	a0,a1
   1401a:	ec06                	sd	ra,24(sp)
   1401c:	2001ac23          	sw	zero,536(gp) # 1be30 <errno>
   14020:	64c040ef          	jal	1866c <_sbrk>
   14024:	57fd                	li	a5,-1
   14026:	00f50763          	beq	a0,a5,14034 <_sbrk_r+0x24>
   1402a:	60e2                	ld	ra,24(sp)
   1402c:	6442                	ld	s0,16(sp)
   1402e:	64a2                	ld	s1,8(sp)
   14030:	6105                	addi	sp,sp,32
   14032:	8082                	ret
   14034:	2181a783          	lw	a5,536(gp) # 1be30 <errno>
   14038:	dbed                	beqz	a5,1402a <_sbrk_r+0x1a>
   1403a:	60e2                	ld	ra,24(sp)
   1403c:	6442                	ld	s0,16(sp)
   1403e:	c09c                	sw	a5,0(s1)
   14040:	64a2                	ld	s1,8(sp)
   14042:	6105                	addi	sp,sp,32
   14044:	8082                	ret

0000000000014046 <__libc_fini_array>:
   14046:	1101                	addi	sp,sp,-32
   14048:	e822                	sd	s0,16(sp)
   1404a:	67ed                	lui	a5,0x1b
   1404c:	646d                	lui	s0,0x1b
   1404e:	27078793          	addi	a5,a5,624 # 1b270 <__sglue>
   14052:	26840413          	addi	s0,s0,616 # 1b268 <__do_global_dtors_aux_fini_array_entry>
   14056:	8f81                	sub	a5,a5,s0
   14058:	e426                	sd	s1,8(sp)
   1405a:	ec06                	sd	ra,24(sp)
   1405c:	4037d493          	srai	s1,a5,0x3
   14060:	c881                	beqz	s1,14070 <__libc_fini_array+0x2a>
   14062:	1461                	addi	s0,s0,-8
   14064:	943e                	add	s0,s0,a5
   14066:	601c                	ld	a5,0(s0)
   14068:	14fd                	addi	s1,s1,-1
   1406a:	1461                	addi	s0,s0,-8
   1406c:	9782                	jalr	a5
   1406e:	fce5                	bnez	s1,14066 <__libc_fini_array+0x20>
   14070:	60e2                	ld	ra,24(sp)
   14072:	6442                	ld	s0,16(sp)
   14074:	64a2                	ld	s1,8(sp)
   14076:	6105                	addi	sp,sp,32
   14078:	8082                	ret

000000000001407a <memmove>:
   1407a:	02b56763          	bltu	a0,a1,140a8 <memmove+0x2e>
   1407e:	00c58733          	add	a4,a1,a2
   14082:	0ee56663          	bltu	a0,a4,1416e <memmove+0xf4>
   14086:	47a1                	li	a5,8
   14088:	0ec7e263          	bltu	a5,a2,1416c <memmove+0xf2>
   1408c:	00c586b3          	add	a3,a1,a2
   14090:	87aa                	mv	a5,a0
   14092:	1c060463          	beqz	a2,1425a <memmove+0x1e0>
   14096:	0005c703          	lbu	a4,0(a1)
   1409a:	0585                	addi	a1,a1,1
   1409c:	0785                	addi	a5,a5,1
   1409e:	fee78fa3          	sb	a4,-1(a5)
   140a2:	fed59ae3          	bne	a1,a3,14096 <memmove+0x1c>
   140a6:	8082                	ret
   140a8:	00c507b3          	add	a5,a0,a2
   140ac:	fcf5fde3          	bgeu	a1,a5,14086 <memmove+0xc>
   140b0:	471d                	li	a4,7
   140b2:	18c77563          	bgeu	a4,a2,1423c <memmove+0x1c2>
   140b6:	00a5e733          	or	a4,a1,a0
   140ba:	8b1d                	andi	a4,a4,7
   140bc:	18071263          	bnez	a4,14240 <memmove+0x1c6>
   140c0:	04700293          	li	t0,71
   140c4:	87aa                	mv	a5,a0
   140c6:	04c2fd63          	bgeu	t0,a2,14120 <memmove+0xa6>
   140ca:	0005bf83          	ld	t6,0(a1)
   140ce:	0085bf03          	ld	t5,8(a1)
   140d2:	0105be83          	ld	t4,16(a1)
   140d6:	0185be03          	ld	t3,24(a1)
   140da:	0205b303          	ld	t1,32(a1)
   140de:	0285b883          	ld	a7,40(a1)
   140e2:	0305b803          	ld	a6,48(a1)
   140e6:	7d94                	ld	a3,56(a1)
   140e8:	61b8                	ld	a4,64(a1)
   140ea:	fb860613          	addi	a2,a2,-72
   140ee:	01f7b023          	sd	t6,0(a5)
   140f2:	01e7b423          	sd	t5,8(a5)
   140f6:	01d7b823          	sd	t4,16(a5)
   140fa:	01c7bc23          	sd	t3,24(a5)
   140fe:	0267b023          	sd	t1,32(a5)
   14102:	0317b423          	sd	a7,40(a5)
   14106:	0307b823          	sd	a6,48(a5)
   1410a:	ff94                	sd	a3,56(a5)
   1410c:	e3b8                	sd	a4,64(a5)
   1410e:	04858593          	addi	a1,a1,72
   14112:	04878793          	addi	a5,a5,72
   14116:	fac2eae3          	bltu	t0,a2,140ca <memmove+0x50>
   1411a:	471d                	li	a4,7
   1411c:	02c77a63          	bgeu	a4,a2,14150 <memmove+0xd6>
   14120:	00365713          	srli	a4,a2,0x3
   14124:	00371893          	slli	a7,a4,0x3
   14128:	fff70313          	addi	t1,a4,-1
   1412c:	98be                	add	a7,a7,a5
   1412e:	86ae                	mv	a3,a1
   14130:	873e                	mv	a4,a5
   14132:	0006b803          	ld	a6,0(a3)
   14136:	0721                	addi	a4,a4,8
   14138:	06a1                	addi	a3,a3,8
   1413a:	ff073c23          	sd	a6,-8(a4)
   1413e:	ff171ae3          	bne	a4,a7,14132 <memmove+0xb8>
   14142:	00331713          	slli	a4,t1,0x3
   14146:	07a1                	addi	a5,a5,8
   14148:	05a1                	addi	a1,a1,8
   1414a:	97ba                	add	a5,a5,a4
   1414c:	95ba                	add	a1,a1,a4
   1414e:	8a1d                	andi	a2,a2,7
   14150:	da39                	beqz	a2,140a6 <memmove+0x2c>
   14152:	fff60693          	addi	a3,a2,-1
   14156:	0685                	addi	a3,a3,1
   14158:	96ae                	add	a3,a3,a1
   1415a:	0005c703          	lbu	a4,0(a1)
   1415e:	0585                	addi	a1,a1,1
   14160:	0785                	addi	a5,a5,1
   14162:	fee78fa3          	sb	a4,-1(a5)
   14166:	fed59ae3          	bne	a1,a3,1415a <memmove+0xe0>
   1416a:	8082                	ret
   1416c:	a419                	j	14372 <memcpy>
   1416e:	469d                	li	a3,7
   14170:	00c507b3          	add	a5,a0,a2
   14174:	0ac6f463          	bgeu	a3,a2,1421c <memmove+0x1a2>
   14178:	00e7e6b3          	or	a3,a5,a4
   1417c:	8a9d                	andi	a3,a3,7
   1417e:	883a                	mv	a6,a4
   14180:	e6f9                	bnez	a3,1424e <memmove+0x1d4>
   14182:	04700293          	li	t0,71
   14186:	06c2f163          	bgeu	t0,a2,141e8 <memmove+0x16e>
   1418a:	fb873f83          	ld	t6,-72(a4)
   1418e:	fc073f03          	ld	t5,-64(a4)
   14192:	fc873e83          	ld	t4,-56(a4)
   14196:	fd073e03          	ld	t3,-48(a4)
   1419a:	fd873303          	ld	t1,-40(a4)
   1419e:	fe073883          	ld	a7,-32(a4)
   141a2:	fe873803          	ld	a6,-24(a4)
   141a6:	ff073583          	ld	a1,-16(a4)
   141aa:	ff873683          	ld	a3,-8(a4)
   141ae:	fb860613          	addi	a2,a2,-72
   141b2:	fbf7bc23          	sd	t6,-72(a5)
   141b6:	fde7b023          	sd	t5,-64(a5)
   141ba:	fdd7b423          	sd	t4,-56(a5)
   141be:	fdc7b823          	sd	t3,-48(a5)
   141c2:	fc67bc23          	sd	t1,-40(a5)
   141c6:	ff17b023          	sd	a7,-32(a5)
   141ca:	ff07b423          	sd	a6,-24(a5)
   141ce:	feb7b823          	sd	a1,-16(a5)
   141d2:	fed7bc23          	sd	a3,-8(a5)
   141d6:	fb870713          	addi	a4,a4,-72
   141da:	fb878793          	addi	a5,a5,-72
   141de:	fac2e6e3          	bltu	t0,a2,1418a <memmove+0x110>
   141e2:	469d                	li	a3,7
   141e4:	02c6fc63          	bgeu	a3,a2,1421c <memmove+0x1a2>
   141e8:	00365693          	srli	a3,a2,0x3
   141ec:	00369893          	slli	a7,a3,0x3
   141f0:	fff68313          	addi	t1,a3,-1
   141f4:	411788b3          	sub	a7,a5,a7
   141f8:	85ba                	mv	a1,a4
   141fa:	86be                	mv	a3,a5
   141fc:	ff85b803          	ld	a6,-8(a1)
   14200:	16e1                	addi	a3,a3,-8
   14202:	15e1                	addi	a1,a1,-8
   14204:	0106b023          	sd	a6,0(a3)
   14208:	ff169ae3          	bne	a3,a7,141fc <memmove+0x182>
   1420c:	406006b3          	neg	a3,t1
   14210:	068e                	slli	a3,a3,0x3
   14212:	1761                	addi	a4,a4,-8
   14214:	17e1                	addi	a5,a5,-8
   14216:	9736                	add	a4,a4,a3
   14218:	97b6                	add	a5,a5,a3
   1421a:	8a1d                	andi	a2,a2,7
   1421c:	fff60693          	addi	a3,a2,-1
   14220:	14060863          	beqz	a2,14370 <memmove+0x2f6>
   14224:	fff6c613          	not	a2,a3
   14228:	963e                	add	a2,a2,a5
   1422a:	fff74683          	lbu	a3,-1(a4)
   1422e:	17fd                	addi	a5,a5,-1
   14230:	177d                	addi	a4,a4,-1
   14232:	00d78023          	sb	a3,0(a5)
   14236:	fec79ae3          	bne	a5,a2,1422a <memmove+0x1b0>
   1423a:	8082                	ret
   1423c:	87aa                	mv	a5,a0
   1423e:	bf09                	j	14150 <memmove+0xd6>
   14240:	4741                	li	a4,16
   14242:	00c76d63          	bltu	a4,a2,1425c <memmove+0x1e2>
   14246:	fff60693          	addi	a3,a2,-1
   1424a:	87aa                	mv	a5,a0
   1424c:	b729                	j	14156 <memmove+0xdc>
   1424e:	46c1                	li	a3,16
   14250:	08c6eb63          	bltu	a3,a2,142e6 <memmove+0x26c>
   14254:	fff60693          	addi	a3,a2,-1
   14258:	b7f1                	j	14224 <memmove+0x1aa>
   1425a:	8082                	ret
   1425c:	0075f713          	andi	a4,a1,7
   14260:	86aa                	mv	a3,a0
   14262:	cf01                	beqz	a4,1427a <memmove+0x200>
   14264:	0005c603          	lbu	a2,0(a1)
   14268:	0585                	addi	a1,a1,1
   1426a:	0075f713          	andi	a4,a1,7
   1426e:	00c68023          	sb	a2,0(a3)
   14272:	0685                	addi	a3,a3,1
   14274:	fb65                	bnez	a4,14264 <memmove+0x1ea>
   14276:	40d78633          	sub	a2,a5,a3
   1427a:	ff860713          	addi	a4,a2,-8
   1427e:	00375293          	srli	t0,a4,0x3
   14282:	00128f93          	addi	t6,t0,1
   14286:	0f8e                	slli	t6,t6,0x3
   14288:	9fb6                	add	t6,t6,a3
   1428a:	882e                	mv	a6,a1
   1428c:	87b6                	mv	a5,a3
   1428e:	00083703          	ld	a4,0(a6)
   14292:	07a1                	addi	a5,a5,8
   14294:	0821                	addi	a6,a6,8
   14296:	00875893          	srli	a7,a4,0x8
   1429a:	01075f13          	srli	t5,a4,0x10
   1429e:	01875e93          	srli	t4,a4,0x18
   142a2:	02075e13          	srli	t3,a4,0x20
   142a6:	02875313          	srli	t1,a4,0x28
   142aa:	fee78c23          	sb	a4,-8(a5)
   142ae:	ff178ca3          	sb	a7,-7(a5)
   142b2:	03075893          	srli	a7,a4,0x30
   142b6:	9361                	srli	a4,a4,0x38
   142b8:	ffe78d23          	sb	t5,-6(a5)
   142bc:	ffd78da3          	sb	t4,-5(a5)
   142c0:	ffc78e23          	sb	t3,-4(a5)
   142c4:	fe678ea3          	sb	t1,-3(a5)
   142c8:	ff178f23          	sb	a7,-2(a5)
   142cc:	fee78fa3          	sb	a4,-1(a5)
   142d0:	fbf79fe3          	bne	a5,t6,1428e <memmove+0x214>
   142d4:	00329713          	slli	a4,t0,0x3
   142d8:	05a1                	addi	a1,a1,8
   142da:	00868793          	addi	a5,a3,8
   142de:	95ba                	add	a1,a1,a4
   142e0:	97ba                	add	a5,a5,a4
   142e2:	8a1d                	andi	a2,a2,7
   142e4:	b5b5                	j	14150 <memmove+0xd6>
   142e6:	00777693          	andi	a3,a4,7
   142ea:	ce89                	beqz	a3,14304 <memmove+0x28a>
   142ec:	fff74583          	lbu	a1,-1(a4)
   142f0:	177d                	addi	a4,a4,-1
   142f2:	00777693          	andi	a3,a4,7
   142f6:	feb78fa3          	sb	a1,-1(a5)
   142fa:	17fd                	addi	a5,a5,-1
   142fc:	fae5                	bnez	a3,142ec <memmove+0x272>
   142fe:	963a                	add	a2,a2,a4
   14300:	41060633          	sub	a2,a2,a6
   14304:	ff860293          	addi	t0,a2,-8
   14308:	0032d293          	srli	t0,t0,0x3
   1430c:	fff2cf93          	not	t6,t0
   14310:	0f8e                	slli	t6,t6,0x3
   14312:	9fbe                	add	t6,t6,a5
   14314:	883a                	mv	a6,a4
   14316:	86be                	mv	a3,a5
   14318:	ff883583          	ld	a1,-8(a6)
   1431c:	16e1                	addi	a3,a3,-8
   1431e:	1861                	addi	a6,a6,-8
   14320:	0085d893          	srli	a7,a1,0x8
   14324:	0105df13          	srli	t5,a1,0x10
   14328:	0185de93          	srli	t4,a1,0x18
   1432c:	0205de13          	srli	t3,a1,0x20
   14330:	0285d313          	srli	t1,a1,0x28
   14334:	011680a3          	sb	a7,1(a3)
   14338:	00b68023          	sb	a1,0(a3)
   1433c:	0305d893          	srli	a7,a1,0x30
   14340:	91e1                	srli	a1,a1,0x38
   14342:	01e68123          	sb	t5,2(a3)
   14346:	01d681a3          	sb	t4,3(a3)
   1434a:	01c68223          	sb	t3,4(a3)
   1434e:	006682a3          	sb	t1,5(a3)
   14352:	01168323          	sb	a7,6(a3)
   14356:	00b683a3          	sb	a1,7(a3)
   1435a:	fbf69fe3          	bne	a3,t6,14318 <memmove+0x29e>
   1435e:	405006b3          	neg	a3,t0
   14362:	068e                	slli	a3,a3,0x3
   14364:	17e1                	addi	a5,a5,-8
   14366:	1761                	addi	a4,a4,-8
   14368:	97b6                	add	a5,a5,a3
   1436a:	9736                	add	a4,a4,a3
   1436c:	8a1d                	andi	a2,a2,7
   1436e:	b57d                	j	1421c <memmove+0x1a2>
   14370:	8082                	ret

0000000000014372 <memcpy>:
   14372:	479d                	li	a5,7
   14374:	00c50733          	add	a4,a0,a2
   14378:	08c7f363          	bgeu	a5,a2,143fe <memcpy+0x8c>
   1437c:	00a5c7b3          	xor	a5,a1,a0
   14380:	8b9d                	andi	a5,a5,7
   14382:	e7d5                	bnez	a5,1442e <memcpy+0xbc>
   14384:	00757693          	andi	a3,a0,7
   14388:	87aa                	mv	a5,a0
   1438a:	14069a63          	bnez	a3,144de <memcpy+0x16c>
   1438e:	ff877613          	andi	a2,a4,-8
   14392:	40f60833          	sub	a6,a2,a5
   14396:	04000693          	li	a3,64
   1439a:	0106c563          	blt	a3,a6,143a4 <memcpy+0x32>
   1439e:	06e7ed63          	bltu	a5,a4,14418 <memcpy+0xa6>
   143a2:	8082                	ret
   143a4:	0005b803          	ld	a6,0(a1)
   143a8:	0085b283          	ld	t0,8(a1)
   143ac:	0105bf83          	ld	t6,16(a1)
   143b0:	0185bf03          	ld	t5,24(a1)
   143b4:	0205be83          	ld	t4,32(a1)
   143b8:	0285be03          	ld	t3,40(a1)
   143bc:	0305b303          	ld	t1,48(a1)
   143c0:	0385b883          	ld	a7,56(a1)
   143c4:	04858593          	addi	a1,a1,72
   143c8:	0107b023          	sd	a6,0(a5)
   143cc:	ff85b803          	ld	a6,-8(a1)
   143d0:	0057b423          	sd	t0,8(a5)
   143d4:	01f7b823          	sd	t6,16(a5)
   143d8:	01e7bc23          	sd	t5,24(a5)
   143dc:	03d7b023          	sd	t4,32(a5)
   143e0:	03c7b423          	sd	t3,40(a5)
   143e4:	0267b823          	sd	t1,48(a5)
   143e8:	0317bc23          	sd	a7,56(a5)
   143ec:	04878793          	addi	a5,a5,72
   143f0:	ff07bc23          	sd	a6,-8(a5)
   143f4:	40f60833          	sub	a6,a2,a5
   143f8:	fb06c6e3          	blt	a3,a6,143a4 <memcpy+0x32>
   143fc:	b74d                	j	1439e <memcpy+0x2c>
   143fe:	fae572e3          	bgeu	a0,a4,143a2 <memcpy+0x30>
   14402:	962e                	add	a2,a2,a1
   14404:	87aa                	mv	a5,a0
   14406:	0005c703          	lbu	a4,0(a1)
   1440a:	0585                	addi	a1,a1,1
   1440c:	0785                	addi	a5,a5,1
   1440e:	fee78fa3          	sb	a4,-1(a5)
   14412:	fec59ae3          	bne	a1,a2,14406 <memcpy+0x94>
   14416:	8082                	ret
   14418:	8f1d                	sub	a4,a4,a5
   1441a:	972e                	add	a4,a4,a1
   1441c:	0005c683          	lbu	a3,0(a1)
   14420:	0585                	addi	a1,a1,1
   14422:	0785                	addi	a5,a5,1
   14424:	fed78fa3          	sb	a3,-1(a5)
   14428:	fee59ae3          	bne	a1,a4,1441c <memcpy+0xaa>
   1442c:	8082                	ret
   1442e:	40a00e33          	neg	t3,a0
   14432:	007e7e13          	andi	t3,t3,7
   14436:	01c50eb3          	add	t4,a0,t3
   1443a:	87aa                	mv	a5,a0
   1443c:	9e2e                	add	t3,t3,a1
   1443e:	01d57a63          	bgeu	a0,t4,14452 <memcpy+0xe0>
   14442:	0005c683          	lbu	a3,0(a1)
   14446:	0585                	addi	a1,a1,1
   14448:	0785                	addi	a5,a5,1
   1444a:	fed78fa3          	sb	a3,-1(a5)
   1444e:	ffc59ae3          	bne	a1,t3,14442 <memcpy+0xd0>
   14452:	ff877f13          	andi	t5,a4,-8
   14456:	86f2                	mv	a3,t3
   14458:	07eef563          	bgeu	t4,t5,144c2 <memcpy+0x150>
   1445c:	87f2                	mv	a5,t3
   1445e:	8376                	mv	t1,t4
   14460:	0017c603          	lbu	a2,1(a5)
   14464:	0007c583          	lbu	a1,0(a5)
   14468:	0027c683          	lbu	a3,2(a5)
   1446c:	0037c883          	lbu	a7,3(a5)
   14470:	0047c803          	lbu	a6,4(a5)
   14474:	0622                	slli	a2,a2,0x8
   14476:	8e4d                	or	a2,a2,a1
   14478:	06c2                	slli	a3,a3,0x10
   1447a:	0057c583          	lbu	a1,5(a5)
   1447e:	8ed1                	or	a3,a3,a2
   14480:	08e2                	slli	a7,a7,0x18
   14482:	0067c603          	lbu	a2,6(a5)
   14486:	00d8e8b3          	or	a7,a7,a3
   1448a:	1802                	slli	a6,a6,0x20
   1448c:	0077c683          	lbu	a3,7(a5)
   14490:	01186833          	or	a6,a6,a7
   14494:	15a2                	slli	a1,a1,0x28
   14496:	0105e5b3          	or	a1,a1,a6
   1449a:	1642                	slli	a2,a2,0x30
   1449c:	8e4d                	or	a2,a2,a1
   1449e:	16e2                	slli	a3,a3,0x38
   144a0:	0321                	addi	t1,t1,8
   144a2:	8ed1                	or	a3,a3,a2
   144a4:	fed33c23          	sd	a3,-8(t1)
   144a8:	07a1                	addi	a5,a5,8
   144aa:	fbe36be3          	bltu	t1,t5,14460 <memcpy+0xee>
   144ae:	ffff0793          	addi	a5,t5,-1
   144b2:	41d787b3          	sub	a5,a5,t4
   144b6:	9be1                	andi	a5,a5,-8
   144b8:	0e21                	addi	t3,t3,8
   144ba:	0ea1                	addi	t4,t4,8
   144bc:	00fe06b3          	add	a3,t3,a5
   144c0:	9ebe                	add	t4,t4,a5
   144c2:	eeeef0e3          	bgeu	t4,a4,143a2 <memcpy+0x30>
   144c6:	41d70733          	sub	a4,a4,t4
   144ca:	9736                	add	a4,a4,a3
   144cc:	0006c783          	lbu	a5,0(a3)
   144d0:	0685                	addi	a3,a3,1
   144d2:	0e85                	addi	t4,t4,1
   144d4:	fefe8fa3          	sb	a5,-1(t4)
   144d8:	fee69ae3          	bne	a3,a4,144cc <memcpy+0x15a>
   144dc:	8082                	ret
   144de:	4821                	li	a6,8
   144e0:	40d80833          	sub	a6,a6,a3
   144e4:	010507b3          	add	a5,a0,a6
   144e8:	86aa                	mv	a3,a0
   144ea:	982e                	add	a6,a6,a1
   144ec:	00f57a63          	bgeu	a0,a5,14500 <memcpy+0x18e>
   144f0:	0005c603          	lbu	a2,0(a1)
   144f4:	0585                	addi	a1,a1,1
   144f6:	0685                	addi	a3,a3,1
   144f8:	fec68fa3          	sb	a2,-1(a3)
   144fc:	ff059ae3          	bne	a1,a6,144f0 <memcpy+0x17e>
   14500:	85c2                	mv	a1,a6
   14502:	b571                	j	1438e <memcpy+0x1c>

0000000000014504 <memchr>:
   14504:	00757693          	andi	a3,a0,7
   14508:	872a                	mv	a4,a0
   1450a:	0ff5f813          	zext.b	a6,a1
   1450e:	cabd                	beqz	a3,14584 <memchr+0x80>
   14510:	47a1                	li	a5,8
   14512:	8f95                	sub	a5,a5,a3
   14514:	10f66e63          	bltu	a2,a5,14630 <memchr+0x12c>
   14518:	469d                	li	a3,7
   1451a:	06f6e463          	bltu	a3,a5,14582 <memchr+0x7e>
   1451e:	6569                	lui	a0,0x1a
   14520:	d4850513          	addi	a0,a0,-696 # 19d48 <blanks.1+0x10>
   14524:	00279693          	slli	a3,a5,0x2
   14528:	96aa                	add	a3,a3,a0
   1452a:	4294                	lw	a3,0(a3)
   1452c:	8682                	jr	a3
   1452e:	00074683          	lbu	a3,0(a4)
   14532:	853a                	mv	a0,a4
   14534:	0f068d63          	beq	a3,a6,1462e <memchr+0x12a>
   14538:	0705                	addi	a4,a4,1
   1453a:	00074683          	lbu	a3,0(a4)
   1453e:	853a                	mv	a0,a4
   14540:	0f068763          	beq	a3,a6,1462e <memchr+0x12a>
   14544:	0705                	addi	a4,a4,1
   14546:	00074683          	lbu	a3,0(a4)
   1454a:	853a                	mv	a0,a4
   1454c:	0f068163          	beq	a3,a6,1462e <memchr+0x12a>
   14550:	0705                	addi	a4,a4,1
   14552:	00074683          	lbu	a3,0(a4)
   14556:	853a                	mv	a0,a4
   14558:	0d068b63          	beq	a3,a6,1462e <memchr+0x12a>
   1455c:	0705                	addi	a4,a4,1
   1455e:	00074683          	lbu	a3,0(a4)
   14562:	853a                	mv	a0,a4
   14564:	0d068563          	beq	a3,a6,1462e <memchr+0x12a>
   14568:	0705                	addi	a4,a4,1
   1456a:	00074683          	lbu	a3,0(a4)
   1456e:	853a                	mv	a0,a4
   14570:	0b068f63          	beq	a3,a6,1462e <memchr+0x12a>
   14574:	0705                	addi	a4,a4,1
   14576:	00074683          	lbu	a3,0(a4)
   1457a:	853a                	mv	a0,a4
   1457c:	0b068963          	beq	a3,a6,1462e <memchr+0x12a>
   14580:	0705                	addi	a4,a4,1
   14582:	8e1d                	sub	a2,a2,a5
   14584:	ff867513          	andi	a0,a2,-8
   14588:	953a                	add	a0,a0,a4
   1458a:	08a77663          	bgeu	a4,a0,14616 <memchr+0x112>
   1458e:	0ff5f593          	zext.b	a1,a1
   14592:	0085979b          	slliw	a5,a1,0x8
   14596:	9fad                	addw	a5,a5,a1
   14598:	01079893          	slli	a7,a5,0x10
   1459c:	98be                	add	a7,a7,a5
   1459e:	7f7f87b7          	lui	a5,0x7f7f8
   145a2:	f7f78793          	addi	a5,a5,-129 # 7f7f7f7f <__BSS_END__+0x7f7dbb67>
   145a6:	02089693          	slli	a3,a7,0x20
   145aa:	02079593          	slli	a1,a5,0x20
   145ae:	98b6                	add	a7,a7,a3
   145b0:	95be                	add	a1,a1,a5
   145b2:	537d                	li	t1,-1
   145b4:	a021                	j	145bc <memchr+0xb8>
   145b6:	0721                	addi	a4,a4,8
   145b8:	04a77e63          	bgeu	a4,a0,14614 <memchr+0x110>
   145bc:	6314                	ld	a3,0(a4)
   145be:	00d8c6b3          	xor	a3,a7,a3
   145c2:	00b6f7b3          	and	a5,a3,a1
   145c6:	97ae                	add	a5,a5,a1
   145c8:	8fd5                	or	a5,a5,a3
   145ca:	8fcd                	or	a5,a5,a1
   145cc:	fe6785e3          	beq	a5,t1,145b6 <memchr+0xb2>
   145d0:	00074783          	lbu	a5,0(a4)
   145d4:	853a                	mv	a0,a4
   145d6:	05078c63          	beq	a5,a6,1462e <memchr+0x12a>
   145da:	00174783          	lbu	a5,1(a4)
   145de:	07078063          	beq	a5,a6,1463e <memchr+0x13a>
   145e2:	00274783          	lbu	a5,2(a4)
   145e6:	05078f63          	beq	a5,a6,14644 <memchr+0x140>
   145ea:	00374783          	lbu	a5,3(a4)
   145ee:	05078e63          	beq	a5,a6,1464a <memchr+0x146>
   145f2:	00474783          	lbu	a5,4(a4)
   145f6:	05078d63          	beq	a5,a6,14650 <memchr+0x14c>
   145fa:	00574783          	lbu	a5,5(a4)
   145fe:	03078d63          	beq	a5,a6,14638 <memchr+0x134>
   14602:	00674503          	lbu	a0,6(a4)
   14606:	41050533          	sub	a0,a0,a6
   1460a:	00a03533          	snez	a0,a0
   1460e:	953a                	add	a0,a0,a4
   14610:	0519                	addi	a0,a0,6
   14612:	8082                	ret
   14614:	8a1d                	andi	a2,a2,7
   14616:	00c706b3          	add	a3,a4,a2
   1461a:	853a                	mv	a0,a4
   1461c:	e609                	bnez	a2,14626 <memchr+0x122>
   1461e:	a819                	j	14634 <memchr+0x130>
   14620:	0505                	addi	a0,a0,1
   14622:	00d50963          	beq	a0,a3,14634 <memchr+0x130>
   14626:	00054783          	lbu	a5,0(a0)
   1462a:	ff079be3          	bne	a5,a6,14620 <memchr+0x11c>
   1462e:	8082                	ret
   14630:	87b2                	mv	a5,a2
   14632:	b5dd                	j	14518 <memchr+0x14>
   14634:	4501                	li	a0,0
   14636:	8082                	ret
   14638:	00570513          	addi	a0,a4,5
   1463c:	8082                	ret
   1463e:	00170513          	addi	a0,a4,1
   14642:	8082                	ret
   14644:	00270513          	addi	a0,a4,2
   14648:	8082                	ret
   1464a:	00370513          	addi	a0,a4,3
   1464e:	8082                	ret
   14650:	00470513          	addi	a0,a4,4
   14654:	8082                	ret

0000000000014656 <frexpl>:
   14656:	715d                	addi	sp,sp,-80
   14658:	00159793          	slli	a5,a1,0x1
   1465c:	e0a2                	sd	s0,64(sp)
   1465e:	fc26                	sd	s1,56(sp)
   14660:	f84a                	sd	s2,48(sp)
   14662:	f44e                	sd	s3,40(sp)
   14664:	f052                	sd	s4,32(sp)
   14666:	ec56                	sd	s5,24(sp)
   14668:	e486                	sd	ra,72(sp)
   1466a:	7461                	lui	s0,0xffff8
   1466c:	0317d493          	srli	s1,a5,0x31
   14670:	00062023          	sw	zero,0(a2)
   14674:	8932                	mv	s2,a2
   14676:	0405                	addi	s0,s0,1 # ffffffffffff8001 <__BSS_END__+0xfffffffffffdbbe9>
   14678:	4601                	li	a2,0
   1467a:	4681                	li	a3,0
   1467c:	89ae                	mv	s3,a1
   1467e:	e42e                	sd	a1,8(sp)
   14680:	8aaa                	mv	s5,a0
   14682:	9426                	add	s0,s0,s1
   14684:	8a2a                	mv	s4,a0
   14686:	0be040ef          	jal	18744 <__eqtf2>
   1468a:	00153793          	seqz	a5,a0
   1468e:	00143413          	seqz	s0,s0
   14692:	8fc1                	or	a5,a5,s0
   14694:	85ce                	mv	a1,s3
   14696:	8556                	mv	a0,s5
   14698:	e78d                	bnez	a5,146c2 <frexpl+0x6c>
   1469a:	4681                	li	a3,0
   1469c:	cc85                	beqz	s1,146d4 <frexpl+0x7e>
   1469e:	7771                	lui	a4,0xffffc
   146a0:	f80017b7          	lui	a5,0xf8001
   146a4:	2709                	addiw	a4,a4,2 # ffffffffffffc002 <__BSS_END__+0xfffffffffffdfbea>
   146a6:	1792                	slli	a5,a5,0x24
   146a8:	9cb9                	addw	s1,s1,a4
   146aa:	17fd                	addi	a5,a5,-1 # fffffffff8000fff <__BSS_END__+0xfffffffff7fe4be7>
   146ac:	01fff5b7          	lui	a1,0x1fff
   146b0:	9cb5                	addw	s1,s1,a3
   146b2:	00f9f9b3          	and	s3,s3,a5
   146b6:	1596                	slli	a1,a1,0x25
   146b8:	8552                	mv	a0,s4
   146ba:	00992023          	sw	s1,0(s2)
   146be:	00b9e5b3          	or	a1,s3,a1
   146c2:	60a6                	ld	ra,72(sp)
   146c4:	6406                	ld	s0,64(sp)
   146c6:	74e2                	ld	s1,56(sp)
   146c8:	7942                	ld	s2,48(sp)
   146ca:	79a2                	ld	s3,40(sp)
   146cc:	7a02                	ld	s4,32(sp)
   146ce:	6ae2                	ld	s5,24(sp)
   146d0:	6161                	addi	sp,sp,80
   146d2:	8082                	ret
   146d4:	040716b7          	lui	a3,0x4071
   146d8:	1692                	slli	a3,a3,0x24
   146da:	4601                	li	a2,0
   146dc:	26e040ef          	jal	1894a <__multf3>
   146e0:	00159793          	slli	a5,a1,0x1
   146e4:	89ae                	mv	s3,a1
   146e6:	8a2a                	mv	s4,a0
   146e8:	0317d493          	srli	s1,a5,0x31
   146ec:	f8e00693          	li	a3,-114
   146f0:	b77d                	j	1469e <frexpl+0x48>

00000000000146f2 <__register_exitproc>:
   146f2:	2201b783          	ld	a5,544(gp) # 1be38 <__atexit>
   146f6:	c3b9                	beqz	a5,1473c <__register_exitproc+0x4a>
   146f8:	4798                	lw	a4,8(a5)
   146fa:	487d                	li	a6,31
   146fc:	02e84e63          	blt	a6,a4,14738 <__register_exitproc+0x46>
   14700:	c505                	beqz	a0,14728 <__register_exitproc+0x36>
   14702:	00371813          	slli	a6,a4,0x3
   14706:	983e                	add	a6,a6,a5
   14708:	10c83823          	sd	a2,272(a6)
   1470c:	3107a883          	lw	a7,784(a5)
   14710:	4605                	li	a2,1
   14712:	00e6163b          	sllw	a2,a2,a4
   14716:	00c8e8b3          	or	a7,a7,a2
   1471a:	3117a823          	sw	a7,784(a5)
   1471e:	20d83823          	sd	a3,528(a6)
   14722:	4689                	li	a3,2
   14724:	02d50263          	beq	a0,a3,14748 <__register_exitproc+0x56>
   14728:	00371693          	slli	a3,a4,0x3
   1472c:	2705                	addiw	a4,a4,1
   1472e:	96be                	add	a3,a3,a5
   14730:	c798                	sw	a4,8(a5)
   14732:	ea8c                	sd	a1,16(a3)
   14734:	4501                	li	a0,0
   14736:	8082                	ret
   14738:	557d                	li	a0,-1
   1473a:	8082                	ret
   1473c:	67f1                	lui	a5,0x1c
   1473e:	10078793          	addi	a5,a5,256 # 1c100 <__atexit0>
   14742:	22f1b023          	sd	a5,544(gp) # 1be38 <__atexit>
   14746:	bf4d                	j	146f8 <__register_exitproc+0x6>
   14748:	3147a683          	lw	a3,788(a5)
   1474c:	4501                	li	a0,0
   1474e:	8e55                	or	a2,a2,a3
   14750:	00371693          	slli	a3,a4,0x3
   14754:	2705                	addiw	a4,a4,1
   14756:	30c7aa23          	sw	a2,788(a5)
   1475a:	96be                	add	a3,a3,a5
   1475c:	c798                	sw	a4,8(a5)
   1475e:	ea8c                	sd	a1,16(a3)
   14760:	8082                	ret

0000000000014762 <_ldtoa_r>:
   14762:	6369                	lui	t1,0x1a
   14764:	d8030313          	addi	t1,t1,-640 # 19d80 <blanks.1+0x48>
   14768:	00033f03          	ld	t5,0(t1)
   1476c:	00833e83          	ld	t4,8(t1)
   14770:	01032e03          	lw	t3,16(t1)
   14774:	05053303          	ld	t1,80(a0)
   14778:	7135                	addi	sp,sp,-160
   1477a:	e526                	sd	s1,136(sp)
   1477c:	e14a                	sd	s2,128(sp)
   1477e:	fcce                	sd	s3,120(sp)
   14780:	f8d2                	sd	s4,112(sp)
   14782:	f4d6                	sd	s5,104(sp)
   14784:	e8e2                	sd	s8,80(sp)
   14786:	e4e6                	sd	s9,72(sp)
   14788:	e0ea                	sd	s10,64(sp)
   1478a:	ed06                	sd	ra,152(sp)
   1478c:	e922                	sd	s0,144(sp)
   1478e:	f0da                	sd	s6,96(sp)
   14790:	ecde                	sd	s7,88(sp)
   14792:	f47a                	sd	t5,40(sp)
   14794:	f876                	sd	t4,48(sp)
   14796:	dc72                	sw	t3,56(sp)
   14798:	89aa                	mv	s3,a0
   1479a:	892e                	mv	s2,a1
   1479c:	84b2                	mv	s1,a2
   1479e:	8c36                	mv	s8,a3
   147a0:	8cba                	mv	s9,a4
   147a2:	8a3e                	mv	s4,a5
   147a4:	8ac2                	mv	s5,a6
   147a6:	8d46                	mv	s10,a7
   147a8:	00030763          	beqz	t1,147b6 <_ldtoa_r+0x54>
   147ac:	859a                	mv	a1,t1
   147ae:	368010ef          	jal	15b16 <__freedtoa>
   147b2:	0409b823          	sd	zero,80(s3)
   147b6:	5752                	lw	a4,52(sp)
   147b8:	0004a793          	slti	a5,s1,0
   147bc:	00149413          	slli	s0,s1,0x1
   147c0:	4017569b          	sraiw	a3,a4,0x1
   147c4:	8ff5                	and	a5,a5,a3
   147c6:	8f3d                	xor	a4,a4,a5
   147c8:	da3a                	sw	a4,52(sp)
   147ca:	0004a713          	slti	a4,s1,0
   147ce:	00eaa023          	sw	a4,0(s5)
   147d2:	00149713          	slli	a4,s1,0x1
   147d6:	8005                	srli	s0,s0,0x1
   147d8:	03175b13          	srli	s6,a4,0x31
   147dc:	77f1                	lui	a5,0xffffc
   147de:	01049713          	slli	a4,s1,0x10
   147e2:	f917879b          	addiw	a5,a5,-111 # ffffffffffffbf91 <__BSS_END__+0xfffffffffffdfb79>
   147e6:	03075a93          	srli	s5,a4,0x30
   147ea:	86a2                	mv	a3,s0
   147ec:	85a2                	mv	a1,s0
   147ee:	864a                	mv	a2,s2
   147f0:	854a                	mv	a0,s2
   147f2:	ec4a                	sd	s2,24(sp)
   147f4:	d026                	sw	s1,32(sp)
   147f6:	00fb0bbb          	addw	s7,s6,a5
   147fa:	d256                	sw	s5,36(sp)
   147fc:	759040ef          	jal	19754 <__unordtf2>
   14800:	ed4d                	bnez	a0,148ba <_ldtoa_r+0x158>
   14802:	07fff6b7          	lui	a3,0x7fff
   14806:	1692                	slli	a3,a3,0x24
   14808:	16fd                	addi	a3,a3,-1 # 7ffefff <__BSS_END__+0x7fe2be7>
   1480a:	567d                	li	a2,-1
   1480c:	854a                	mv	a0,s2
   1480e:	85a2                	mv	a1,s0
   14810:	745040ef          	jal	19754 <__unordtf2>
   14814:	e12d                	bnez	a0,14876 <_ldtoa_r+0x114>
   14816:	07fff6b7          	lui	a3,0x7fff
   1481a:	1692                	slli	a3,a3,0x24
   1481c:	16fd                	addi	a3,a3,-1 # 7ffefff <__BSS_END__+0x7fe2be7>
   1481e:	567d                	li	a2,-1
   14820:	854a                	mv	a0,s2
   14822:	85a2                	mv	a1,s0
   14824:	070040ef          	jal	18894 <__letf2>
   14828:	04a05763          	blez	a0,14876 <_ldtoa_r+0x114>
   1482c:	478d                	li	a5,3
   1482e:	ca3e                	sw	a5,20(sp)
   14830:	87e2                	mv	a5,s8
   14832:	0858                	addi	a4,sp,20
   14834:	e06a                	sd	s10,0(sp)
   14836:	8866                	mv	a6,s9
   14838:	865e                	mv	a2,s7
   1483a:	854e                	mv	a0,s3
   1483c:	88d2                	mv	a7,s4
   1483e:	0834                	addi	a3,sp,24
   14840:	102c                	addi	a1,sp,40
   14842:	0f4000ef          	jal	14936 <__gdtoa>
   14846:	000a2703          	lw	a4,0(s4)
   1484a:	77e1                	lui	a5,0xffff8
   1484c:	00f71763          	bne	a4,a5,1485a <_ldtoa_r+0xf8>
   14850:	800007b7          	lui	a5,0x80000
   14854:	17fd                	addi	a5,a5,-1 # ffffffff7fffffff <__BSS_END__+0xffffffff7ffe3be7>
   14856:	00fa2023          	sw	a5,0(s4)
   1485a:	60ea                	ld	ra,152(sp)
   1485c:	644a                	ld	s0,144(sp)
   1485e:	64aa                	ld	s1,136(sp)
   14860:	690a                	ld	s2,128(sp)
   14862:	79e6                	ld	s3,120(sp)
   14864:	7a46                	ld	s4,112(sp)
   14866:	7aa6                	ld	s5,104(sp)
   14868:	7b06                	ld	s6,96(sp)
   1486a:	6be6                	ld	s7,88(sp)
   1486c:	6c46                	ld	s8,80(sp)
   1486e:	6ca6                	ld	s9,72(sp)
   14870:	6d06                	ld	s10,64(sp)
   14872:	610d                	addi	sp,sp,160
   14874:	8082                	ret
   14876:	67e9                	lui	a5,0x1a
   14878:	d787b683          	ld	a3,-648(a5) # 19d78 <blanks.1+0x40>
   1487c:	85a2                	mv	a1,s0
   1487e:	4601                	li	a2,0
   14880:	854a                	mv	a0,s2
   14882:	75d030ef          	jal	187de <__getf2>
   14886:	00054963          	bltz	a0,14898 <_ldtoa_r+0x136>
   1488a:	67c1                	lui	a5,0x10
   1488c:	0157e7b3          	or	a5,a5,s5
   14890:	4705                	li	a4,1
   14892:	d23e                	sw	a5,36(sp)
   14894:	ca3a                	sw	a4,20(sp)
   14896:	bf69                	j	14830 <_ldtoa_r+0xce>
   14898:	854a                	mv	a0,s2
   1489a:	85a6                	mv	a1,s1
   1489c:	4601                	li	a2,0
   1489e:	4681                	li	a3,0
   148a0:	6a5030ef          	jal	18744 <__eqtf2>
   148a4:	e119                	bnez	a0,148aa <_ldtoa_r+0x148>
   148a6:	ca02                	sw	zero,20(sp)
   148a8:	b761                	j	14830 <_ldtoa_r+0xce>
   148aa:	77f1                	lui	a5,0xffffc
   148ac:	f927879b          	addiw	a5,a5,-110 # ffffffffffffbf92 <__BSS_END__+0xfffffffffffdfb7a>
   148b0:	4709                	li	a4,2
   148b2:	00fb0bbb          	addw	s7,s6,a5
   148b6:	ca3a                	sw	a4,20(sp)
   148b8:	bfa5                	j	14830 <_ldtoa_r+0xce>
   148ba:	4791                	li	a5,4
   148bc:	ca3e                	sw	a5,20(sp)
   148be:	bf8d                	j	14830 <_ldtoa_r+0xce>

00000000000148c0 <_ldcheck>:
   148c0:	1101                	addi	sp,sp,-32
   148c2:	e822                	sd	s0,16(sp)
   148c4:	6500                	ld	s0,8(a0)
   148c6:	e04a                	sd	s2,0(sp)
   148c8:	00053903          	ld	s2,0(a0)
   148cc:	0406                	slli	s0,s0,0x1
   148ce:	8005                	srli	s0,s0,0x1
   148d0:	86a2                	mv	a3,s0
   148d2:	85a2                	mv	a1,s0
   148d4:	864a                	mv	a2,s2
   148d6:	854a                	mv	a0,s2
   148d8:	ec06                	sd	ra,24(sp)
   148da:	67b040ef          	jal	19754 <__unordtf2>
   148de:	e531                	bnez	a0,1492a <_ldcheck+0x6a>
   148e0:	07fff6b7          	lui	a3,0x7fff
   148e4:	1692                	slli	a3,a3,0x24
   148e6:	16fd                	addi	a3,a3,-1 # 7ffefff <__BSS_END__+0x7fe2be7>
   148e8:	567d                	li	a2,-1
   148ea:	854a                	mv	a0,s2
   148ec:	85a2                	mv	a1,s0
   148ee:	e426                	sd	s1,8(sp)
   148f0:	4485                	li	s1,1
   148f2:	663040ef          	jal	19754 <__unordtf2>
   148f6:	cd09                	beqz	a0,14910 <_ldcheck+0x50>
   148f8:	60e2                	ld	ra,24(sp)
   148fa:	6442                	ld	s0,16(sp)
   148fc:	0014c513          	xori	a0,s1,1
   14900:	0ff57513          	zext.b	a0,a0
   14904:	64a2                	ld	s1,8(sp)
   14906:	6902                	ld	s2,0(sp)
   14908:	0015151b          	slliw	a0,a0,0x1
   1490c:	6105                	addi	sp,sp,32
   1490e:	8082                	ret
   14910:	07fff6b7          	lui	a3,0x7fff
   14914:	1692                	slli	a3,a3,0x24
   14916:	16fd                	addi	a3,a3,-1 # 7ffefff <__BSS_END__+0x7fe2be7>
   14918:	854a                	mv	a0,s2
   1491a:	85a2                	mv	a1,s0
   1491c:	567d                	li	a2,-1
   1491e:	777030ef          	jal	18894 <__letf2>
   14922:	fca05be3          	blez	a0,148f8 <_ldcheck+0x38>
   14926:	4481                	li	s1,0
   14928:	bfc1                	j	148f8 <_ldcheck+0x38>
   1492a:	60e2                	ld	ra,24(sp)
   1492c:	6442                	ld	s0,16(sp)
   1492e:	6902                	ld	s2,0(sp)
   14930:	4505                	li	a0,1
   14932:	6105                	addi	sp,sp,32
   14934:	8082                	ret

0000000000014936 <__gdtoa>:
   14936:	00072303          	lw	t1,0(a4)
   1493a:	7111                	addi	sp,sp,-256
   1493c:	f9a2                	sd	s0,240(sp)
   1493e:	6412                	ld	s0,256(sp)
   14940:	edce                	sd	s3,216(sp)
   14942:	fcf37e13          	andi	t3,t1,-49
   14946:	fd86                	sd	ra,248(sp)
   14948:	01c72023          	sw	t3,0(a4)
   1494c:	4e8d                	li	t4,3
   1494e:	00f37e13          	andi	t3,t1,15
   14952:	89a2                	mv	s3,s0
   14954:	25de0863          	beq	t3,t4,14ba4 <__gdtoa+0x26e>
   14958:	fd5e                	sd	s7,184(sp)
   1495a:	00c37413          	andi	s0,t1,12
   1495e:	8ba2                	mv	s7,s0
   14960:	1c041163          	bnez	s0,14b22 <__gdtoa+0x1ec>
   14964:	e9d2                	sd	s4,208(sp)
   14966:	f962                	sd	s8,176(sp)
   14968:	f566                	sd	s9,168(sp)
   1496a:	f16a                	sd	s10,160(sp)
   1496c:	ed6e                	sd	s11,152(sp)
   1496e:	e03a                	sd	a4,0(sp)
   14970:	8a2a                	mv	s4,a0
   14972:	8cc6                	mv	s9,a7
   14974:	8c36                	mv	s8,a3
   14976:	8d32                	mv	s10,a2
   14978:	8dae                	mv	s11,a1
   1497a:	1c0e0d63          	beqz	t3,14b54 <__gdtoa+0x21e>
   1497e:	4194                	lw	a3,0(a1)
   14980:	e5d6                	sd	s5,200(sp)
   14982:	e1da                	sd	s6,192(sp)
   14984:	8abe                	mv	s5,a5
   14986:	02000793          	li	a5,32
   1498a:	8b42                	mv	s6,a6
   1498c:	4581                	li	a1,0
   1498e:	00d7d763          	bge	a5,a3,1499c <__gdtoa+0x66>
   14992:	0017979b          	slliw	a5,a5,0x1
   14996:	2585                	addiw	a1,a1,1 # 1fff001 <__BSS_END__+0x1fe2be9>
   14998:	fed7cde3          	blt	a5,a3,14992 <__gdtoa+0x5c>
   1499c:	8552                	mv	a0,s4
   1499e:	e836                	sd	a3,16(sp)
   149a0:	e41a                	sd	t1,8(sp)
   149a2:	3e0010ef          	jal	15d82 <_Balloc>
   149a6:	842a                	mv	s0,a0
   149a8:	4701                	li	a4,0
   149aa:	1c050f63          	beqz	a0,14b88 <__gdtoa+0x252>
   149ae:	66c2                	ld	a3,16(sp)
   149b0:	6322                	ld	t1,8(sp)
   149b2:	87e2                	mv	a5,s8
   149b4:	fff6871b          	addiw	a4,a3,-1
   149b8:	4057571b          	sraiw	a4,a4,0x5
   149bc:	070a                	slli	a4,a4,0x2
   149be:	00ec0533          	add	a0,s8,a4
   149c2:	01840613          	addi	a2,s0,24
   149c6:	438c                	lw	a1,0(a5)
   149c8:	0791                	addi	a5,a5,4
   149ca:	0611                	addi	a2,a2,4
   149cc:	feb62e23          	sw	a1,-4(a2)
   149d0:	fef57be3          	bgeu	a0,a5,149c6 <__gdtoa+0x90>
   149d4:	001c0793          	addi	a5,s8,1
   149d8:	0505                	addi	a0,a0,1
   149da:	00f53533          	sltu	a0,a0,a5
   149de:	157d                	addi	a0,a0,-1
   149e0:	8f69                	and	a4,a4,a0
   149e2:	0711                	addi	a4,a4,4
   149e4:	40275793          	srai	a5,a4,0x2
   149e8:	9722                	add	a4,a4,s0
   149ea:	a021                	j	149f2 <__gdtoa+0xbc>
   149ec:	1771                	addi	a4,a4,-4
   149ee:	1c078963          	beqz	a5,14bc0 <__gdtoa+0x28a>
   149f2:	4b50                	lw	a2,20(a4)
   149f4:	85be                	mv	a1,a5
   149f6:	37fd                	addiw	a5,a5,-1
   149f8:	da75                	beqz	a2,149ec <__gdtoa+0xb6>
   149fa:	078a                	slli	a5,a5,0x2
   149fc:	97a2                	add	a5,a5,s0
   149fe:	4f88                	lw	a0,24(a5)
   14a00:	c84c                	sw	a1,20(s0)
   14a02:	ec1a                	sd	t1,24(sp)
   14a04:	e836                	sd	a3,16(sp)
   14a06:	e42e                	sd	a1,8(sp)
   14a08:	5d0010ef          	jal	15fd8 <__hi0bits>
   14a0c:	65a2                	ld	a1,8(sp)
   14a0e:	6362                	ld	t1,24(sp)
   14a10:	66c2                	ld	a3,16(sp)
   14a12:	0055959b          	slliw	a1,a1,0x5
   14a16:	40a587bb          	subw	a5,a1,a0
   14a1a:	8522                	mv	a0,s0
   14a1c:	ec3e                	sd	a5,24(sp)
   14a1e:	e836                	sd	a3,16(sp)
   14a20:	e41a                	sd	t1,8(sp)
   14a22:	320010ef          	jal	15d42 <__trailz_D2A>
   14a26:	c72a                	sw	a0,140(sp)
   14a28:	6322                	ld	t1,8(sp)
   14a2a:	66c2                	ld	a3,16(sp)
   14a2c:	67e2                	ld	a5,24(sp)
   14a2e:	8fea                	mv	t6,s10
   14a30:	18051b63          	bnez	a0,14bc6 <__gdtoa+0x290>
   14a34:	4858                	lw	a4,20(s0)
   14a36:	10070963          	beqz	a4,14b48 <__gdtoa+0x212>
   14a3a:	016c                	addi	a1,sp,140
   14a3c:	8522                	mv	a0,s0
   14a3e:	f03e                	sd	a5,32(sp)
   14a40:	ec36                	sd	a3,24(sp)
   14a42:	e87e                	sd	t6,16(sp)
   14a44:	e41a                	sd	t1,8(sp)
   14a46:	f5a6                	sd	s1,232(sp)
   14a48:	539010ef          	jal	16780 <__b2d>
   14a4c:	e2050753          	fmv.x.d	a4,fa0
   14a50:	3ff005b7          	lui	a1,0x3ff00
   14a54:	00c71613          	slli	a2,a4,0xc
   14a58:	02071813          	slli	a6,a4,0x20
   14a5c:	02c65713          	srli	a4,a2,0x2c
   14a60:	00b76633          	or	a2,a4,a1
   14a64:	02061713          	slli	a4,a2,0x20
   14a68:	02085813          	srli	a6,a6,0x20
   14a6c:	00e86833          	or	a6,a6,a4
   14a70:	1801b707          	fld	fa4,384(gp) # 1bd98 <__SDATA_BEGIN__>
   14a74:	f20807d3          	fmv.d.x	fa5,a6
   14a78:	1881b687          	fld	fa3,392(gp) # 1bda0 <__SDATA_BEGIN__+0x8>
   14a7c:	0ae7f753          	fsub.d	fa4,fa5,fa4
   14a80:	1901b787          	fld	fa5,400(gp) # 1bda8 <__SDATA_BEGIN__+0x10>
   14a84:	6fc2                	ld	t6,16(sp)
   14a86:	7782                	ld	a5,32(sp)
   14a88:	8532                	mv	a0,a2
   14a8a:	7ad77743          	fmadd.d	fa4,fa4,fa3,fa5
   14a8e:	00ff85bb          	addw	a1,t6,a5
   14a92:	fff5861b          	addiw	a2,a1,-1 # 3fefffff <__BSS_END__+0x3fee3be7>
   14a96:	1981b687          	fld	fa3,408(gp) # 1bdb0 <__SDATA_BEGIN__+0x18>
   14a9a:	d20607d3          	fcvt.d.w	fa5,a2
   14a9e:	6322                	ld	t1,8(sp)
   14aa0:	66e2                	ld	a3,24(sp)
   14aa2:	72d7f7c3          	fmadd.d	fa5,fa5,fa3,fa4
   14aa6:	8732                	mv	a4,a2
   14aa8:	00065463          	bgez	a2,14ab0 <__gdtoa+0x17a>
   14aac:	4705                	li	a4,1
   14aae:	9f0d                	subw	a4,a4,a1
   14ab0:	bcb7071b          	addiw	a4,a4,-1077
   14ab4:	00e05863          	blez	a4,14ac4 <__gdtoa+0x18e>
   14ab8:	1a01b707          	fld	fa4,416(gp) # 1bdb8 <__SDATA_BEGIN__+0x20>
   14abc:	d20706d3          	fcvt.d.w	fa3,a4
   14ac0:	7ae6f7c3          	fmadd.d	fa5,fa3,fa4,fa5
   14ac4:	f2000753          	fmv.d.x	fa4,zero
   14ac8:	c20798d3          	fcvt.w.d	a7,fa5,rtz
   14acc:	a2e79753          	flt.d	a4,fa5,fa4
   14ad0:	40071763          	bnez	a4,14ede <__gdtoa+0x5a8>
   14ad4:	0146171b          	slliw	a4,a2,0x14
   14ad8:	1802                	slli	a6,a6,0x20
   14ada:	9f29                	addw	a4,a4,a0
   14adc:	1702                	slli	a4,a4,0x20
   14ade:	02085813          	srli	a6,a6,0x20
   14ae2:	40c7863b          	subw	a2,a5,a2
   14ae6:	00e86833          	or	a6,a6,a4
   14aea:	fff60f1b          	addiw	t5,a2,-1
   14aee:	4759                	li	a4,22
   14af0:	8e7a                	mv	t3,t5
   14af2:	0f176763          	bltu	a4,a7,14be0 <__gdtoa+0x2aa>
   14af6:	6569                	lui	a0,0x1a
   14af8:	df850513          	addi	a0,a0,-520 # 19df8 <__mprec_tens>
   14afc:	00389713          	slli	a4,a7,0x3
   14b00:	972a                	add	a4,a4,a0
   14b02:	231c                	fld	fa5,0(a4)
   14b04:	f2080753          	fmv.d.x	fa4,a6
   14b08:	a2f71753          	flt.d	a4,fa4,fa5
   14b0c:	2c071f63          	bnez	a4,14dea <__gdtoa+0x4b4>
   14b10:	0ec05ee3          	blez	a2,1540c <__gdtoa+0xad6>
   14b14:	01e88f3b          	addw	t5,a7,t5
   14b18:	f082                	sd	zero,96(sp)
   14b1a:	e8c6                	sd	a7,80(sp)
   14b1c:	e482                	sd	zero,72(sp)
   14b1e:	e802                	sd	zero,16(sp)
   14b20:	a8f9                	j	14bfe <__gdtoa+0x2c8>
   14b22:	4791                	li	a5,4
   14b24:	4701                	li	a4,0
   14b26:	04fe1763          	bne	t3,a5,14b74 <__gdtoa+0x23e>
   14b2a:	744e                	ld	s0,240(sp)
   14b2c:	7bea                	ld	s7,184(sp)
   14b2e:	70ee                	ld	ra,248(sp)
   14b30:	77e1                	lui	a5,0xffff8
   14b32:	864e                	mv	a2,s3
   14b34:	69ee                	ld	s3,216(sp)
   14b36:	65e9                	lui	a1,0x1a
   14b38:	00f8a023          	sw	a5,0(a7)
   14b3c:	86f6                	mv	a3,t4
   14b3e:	a3058593          	addi	a1,a1,-1488 # 19a30 <__clzdi2+0xd2>
   14b42:	6111                	addi	sp,sp,256
   14b44:	7610006f          	j	15aa4 <__nrv_alloc_D2A>
   14b48:	85a2                	mv	a1,s0
   14b4a:	8552                	mv	a0,s4
   14b4c:	2a6010ef          	jal	15df2 <_Bfree>
   14b50:	6aae                	ld	s5,200(sp)
   14b52:	6b0e                	ld	s6,192(sp)
   14b54:	4685                	li	a3,1
   14b56:	65e9                	lui	a1,0x1a
   14b58:	8552                	mv	a0,s4
   14b5a:	00dca023          	sw	a3,0(s9)
   14b5e:	864e                	mv	a2,s3
   14b60:	a1858593          	addi	a1,a1,-1512 # 19a18 <__clzdi2+0xba>
   14b64:	741000ef          	jal	15aa4 <__nrv_alloc_D2A>
   14b68:	6a4e                	ld	s4,208(sp)
   14b6a:	7c4a                	ld	s8,176(sp)
   14b6c:	7caa                	ld	s9,168(sp)
   14b6e:	7d0a                	ld	s10,160(sp)
   14b70:	6dea                	ld	s11,152(sp)
   14b72:	872a                	mv	a4,a0
   14b74:	70ee                	ld	ra,248(sp)
   14b76:	744e                	ld	s0,240(sp)
   14b78:	7bea                	ld	s7,184(sp)
   14b7a:	69ee                	ld	s3,216(sp)
   14b7c:	853a                	mv	a0,a4
   14b7e:	6111                	addi	sp,sp,256
   14b80:	8082                	ret
   14b82:	74ae                	ld	s1,232(sp)
   14b84:	790e                	ld	s2,224(sp)
   14b86:	4701                	li	a4,0
   14b88:	70ee                	ld	ra,248(sp)
   14b8a:	744e                	ld	s0,240(sp)
   14b8c:	6a4e                	ld	s4,208(sp)
   14b8e:	6aae                	ld	s5,200(sp)
   14b90:	6b0e                	ld	s6,192(sp)
   14b92:	7c4a                	ld	s8,176(sp)
   14b94:	7caa                	ld	s9,168(sp)
   14b96:	7d0a                	ld	s10,160(sp)
   14b98:	6dea                	ld	s11,152(sp)
   14b9a:	7bea                	ld	s7,184(sp)
   14b9c:	69ee                	ld	s3,216(sp)
   14b9e:	853a                	mv	a0,a4
   14ba0:	6111                	addi	sp,sp,256
   14ba2:	8082                	ret
   14ba4:	8622                	mv	a2,s0
   14ba6:	744e                	ld	s0,240(sp)
   14ba8:	70ee                	ld	ra,248(sp)
   14baa:	69ee                	ld	s3,216(sp)
   14bac:	77e1                	lui	a5,0xffff8
   14bae:	65e9                	lui	a1,0x1a
   14bb0:	00f8a023          	sw	a5,0(a7)
   14bb4:	a2058593          	addi	a1,a1,-1504 # 19a20 <__clzdi2+0xc2>
   14bb8:	46a1                	li	a3,8
   14bba:	6111                	addi	sp,sp,256
   14bbc:	6e90006f          	j	15aa4 <__nrv_alloc_D2A>
   14bc0:	00042a23          	sw	zero,20(s0)
   14bc4:	bd99                	j	14a1a <__gdtoa+0xe4>
   14bc6:	85aa                	mv	a1,a0
   14bc8:	8522                	mv	a0,s0
   14bca:	0d6010ef          	jal	15ca0 <__rshift_D2A>
   14bce:	4fba                	lw	t6,140(sp)
   14bd0:	67e2                	ld	a5,24(sp)
   14bd2:	66c2                	ld	a3,16(sp)
   14bd4:	6322                	ld	t1,8(sp)
   14bd6:	41f787bb          	subw	a5,a5,t6
   14bda:	01af8fbb          	addw	t6,t6,s10
   14bde:	bd99                	j	14a34 <__gdtoa+0xfe>
   14be0:	4705                	li	a4,1
   14be2:	f0ba                	sd	a4,96(sp)
   14be4:	e802                	sd	zero,16(sp)
   14be6:	1e0e4b63          	bltz	t3,14ddc <__gdtoa+0x4a6>
   14bea:	1e08d463          	bgez	a7,14dd2 <__gdtoa+0x49c>
   14bee:	6742                	ld	a4,16(sp)
   14bf0:	e882                	sd	zero,80(sp)
   14bf2:	4117073b          	subw	a4,a4,a7
   14bf6:	e83a                	sd	a4,16(sp)
   14bf8:	4110073b          	negw	a4,a7
   14bfc:	e4ba                	sd	a4,72(sp)
   14bfe:	4725                	li	a4,9
   14c00:	2b576963          	bltu	a4,s5,14eb2 <__gdtoa+0x57c>
   14c04:	4715                	li	a4,5
   14c06:	5f575563          	bge	a4,s5,151f0 <__gdtoa+0x8ba>
   14c0a:	ffca859b          	addiw	a1,s5,-4
   14c0e:	4611                	li	a2,4
   14c10:	8aae                	mv	s5,a1
   14c12:	2cc58e63          	beq	a1,a2,14eee <__gdtoa+0x5b8>
   14c16:	18e583e3          	beq	a1,a4,1559c <__gdtoa+0xc66>
   14c1a:	4709                	li	a4,2
   14c1c:	f482                	sd	zero,104(sp)
   14c1e:	4481                	li	s1,0
   14c20:	2ce58a63          	beq	a1,a4,14ef4 <__gdtoa+0x5be>
   14c24:	4a8d                	li	s5,3
   14c26:	011b073b          	addw	a4,s6,a7
   14c2a:	f8ba                	sd	a4,112(sp)
   14c2c:	00170e1b          	addiw	t3,a4,1
   14c30:	4705                	li	a4,1
   14c32:	85ba                	mv	a1,a4
   14c34:	01c05463          	blez	t3,14c3c <__gdtoa+0x306>
   14c38:	8772                	mv	a4,t3
   14c3a:	85f2                	mv	a1,t3
   14c3c:	8552                	mv	a0,s4
   14c3e:	c73a                	sw	a4,140(sp)
   14c40:	e0c2                	sd	a6,64(sp)
   14c42:	fc7a                	sd	t5,56(sp)
   14c44:	f83e                	sd	a5,48(sp)
   14c46:	f436                	sd	a3,40(sp)
   14c48:	f046                	sd	a7,32(sp)
   14c4a:	ec7e                	sd	t6,24(sp)
   14c4c:	e472                	sd	t3,8(sp)
   14c4e:	ec9a                	sd	t1,88(sp)
   14c50:	611000ef          	jal	15a60 <__rv_alloc_D2A>
   14c54:	872a                	mv	a4,a0
   14c56:	16050c63          	beqz	a0,14dce <__gdtoa+0x498>
   14c5a:	00cdae83          	lw	t4,12(s11)
   14c5e:	6e22                	ld	t3,8(sp)
   14c60:	6fe2                	ld	t6,24(sp)
   14c62:	3efd                	addiw	t4,t4,-1
   14c64:	7882                	ld	a7,32(sp)
   14c66:	76a2                	ld	a3,40(sp)
   14c68:	77c2                	ld	a5,48(sp)
   14c6a:	7f62                	ld	t5,56(sp)
   14c6c:	6806                	ld	a6,64(sp)
   14c6e:	000e8d63          	beqz	t4,14c88 <__gdtoa+0x352>
   14c72:	6366                	ld	t1,88(sp)
   14c74:	000ed363          	bgez	t4,14c7a <__gdtoa+0x344>
   14c78:	4e89                	li	t4,2
   14c7a:	10037313          	andi	t1,t1,256
   14c7e:	1c030163          	beqz	t1,14e40 <__gdtoa+0x50a>
   14c82:	460d                	li	a2,3
   14c84:	41d60ebb          	subw	t4,a2,t4
   14c88:	00fe3613          	sltiu	a2,t3,15
   14c8c:	8e65                	and	a2,a2,s1
   14c8e:	1a060963          	beqz	a2,14e40 <__gdtoa+0x50a>
   14c92:	011ee633          	or	a2,t4,a7
   14c96:	2601                	sext.w	a2,a2
   14c98:	1a061463          	bnez	a2,14e40 <__gdtoa+0x50a>
   14c9c:	7606                	ld	a2,96(sp)
   14c9e:	c702                	sw	zero,140(sp)
   14ca0:	f20806d3          	fmv.d.x	fa3,a6
   14ca4:	c619                	beqz	a2,14cb2 <__gdtoa+0x37c>
   14ca6:	1b01b787          	fld	fa5,432(gp) # 1bdc8 <__SDATA_BEGIN__+0x30>
   14caa:	a2f69653          	flt.d	a2,fa3,fa5
   14cae:	14061163          	bnez	a2,14df0 <__gdtoa+0x4ba>
   14cb2:	1b81b787          	fld	fa5,440(gp) # 1bdd0 <__SDATA_BEGIN__+0x38>
   14cb6:	fcc005b7          	lui	a1,0xfcc00
   14cba:	a43e                	fsd	fa5,8(sp)
   14cbc:	2722                	fld	fa4,8(sp)
   14cbe:	1c01b787          	fld	fa5,448(gp) # 1bdd8 <__SDATA_BEGIN__+0x40>
   14cc2:	7ae6f7c3          	fmadd.d	fa5,fa3,fa4,fa5
   14cc6:	e2078653          	fmv.x.d	a2,fa5
   14cca:	02061313          	slli	t1,a2,0x20
   14cce:	9201                	srli	a2,a2,0x20
   14cd0:	9e2d                	addw	a2,a2,a1
   14cd2:	02035313          	srli	t1,t1,0x20
   14cd6:	1602                	slli	a2,a2,0x20
   14cd8:	00c36333          	or	t1,t1,a2
   14cdc:	140e0163          	beqz	t3,14e1e <__gdtoa+0x4e8>
   14ce0:	22d687d3          	fmv.d	fa5,fa3
   14ce4:	4581                	li	a1,0
   14ce6:	8ef2                	mv	t4,t3
   14ce8:	6569                	lui	a0,0x1a
   14cea:	fffe861b          	addiw	a2,t4,-1
   14cee:	df850513          	addi	a0,a0,-520 # 19df8 <__mprec_tens>
   14cf2:	060e                	slli	a2,a2,0x3
   14cf4:	962a                	add	a2,a2,a0
   14cf6:	2210                	fld	fa2,0(a2)
   14cf8:	7626                	ld	a2,104(sp)
   14cfa:	12060ae3          	beqz	a2,1562e <__gdtoa+0xcf8>
   14cfe:	1e01b707          	fld	fa4,480(gp) # 1bdf8 <__SDATA_BEGIN__+0x60>
   14d02:	c2079653          	fcvt.w.d	a2,fa5,rtz
   14d06:	00170293          	addi	t0,a4,1
   14d0a:	1ac77753          	fdiv.d	fa4,fa4,fa2
   14d0e:	d20606d3          	fcvt.d.w	fa3,a2
   14d12:	0306061b          	addiw	a2,a2,48
   14d16:	00c70023          	sb	a2,0(a4)
   14d1a:	0ad7f7d3          	fsub.d	fa5,fa5,fa3
   14d1e:	f20306d3          	fmv.d.x	fa3,t1
   14d22:	8616                	mv	a2,t0
   14d24:	0ad77753          	fsub.d	fa4,fa4,fa3
   14d28:	a2e79353          	flt.d	t1,fa5,fa4
   14d2c:	30031de3          	bnez	t1,15846 <__gdtoa+0xf10>
   14d30:	1b01b587          	fld	fa1,432(gp) # 1bdc8 <__SDATA_BEGIN__+0x30>
   14d34:	1c81b607          	fld	fa2,456(gp) # 1bde0 <__SDATA_BEGIN__+0x48>
   14d38:	a80d                	j	14d6a <__gdtoa+0x434>
   14d3a:	433a                	lw	t1,140(sp)
   14d3c:	0605                	addi	a2,a2,1
   14d3e:	2305                	addiw	t1,t1,1
   14d40:	c71a                	sw	t1,140(sp)
   14d42:	51d35c63          	bge	t1,t4,1525a <__gdtoa+0x924>
   14d46:	12c7f7d3          	fmul.d	fa5,fa5,fa2
   14d4a:	12c77753          	fmul.d	fa4,fa4,fa2
   14d4e:	c2079353          	fcvt.w.d	t1,fa5,rtz
   14d52:	d20306d3          	fcvt.d.w	fa3,t1
   14d56:	0303031b          	addiw	t1,t1,48
   14d5a:	fe660fa3          	sb	t1,-1(a2)
   14d5e:	0ad7f7d3          	fsub.d	fa5,fa5,fa3
   14d62:	a2e79353          	flt.d	t1,fa5,fa4
   14d66:	2e0310e3          	bnez	t1,15846 <__gdtoa+0xf10>
   14d6a:	0af5f6d3          	fsub.d	fa3,fa1,fa5
   14d6e:	a2e69353          	flt.d	t1,fa3,fa4
   14d72:	fc0304e3          	beqz	t1,14d3a <__gdtoa+0x404>
   14d76:	fff64683          	lbu	a3,-1(a2)
   14d7a:	03900513          	li	a0,57
   14d7e:	a031                	j	14d8a <__gdtoa+0x454>
   14d80:	18f70ee3          	beq	a4,a5,1571c <__gdtoa+0xde6>
   14d84:	fff7c683          	lbu	a3,-1(a5) # ffffffffffff7fff <__BSS_END__+0xfffffffffffdbbe7>
   14d88:	863e                	mv	a2,a5
   14d8a:	fff60793          	addi	a5,a2,-1
   14d8e:	fea689e3          	beq	a3,a0,14d80 <__gdtoa+0x44a>
   14d92:	0685                	addi	a3,a3,1
   14d94:	00d78023          	sb	a3,0(a5)
   14d98:	0015881b          	addiw	a6,a1,1 # fffffffffcc00001 <__BSS_END__+0xfffffffffcbe3be9>
   14d9c:	02000b93          	li	s7,32
   14da0:	85a2                	mv	a1,s0
   14da2:	8552                	mv	a0,s4
   14da4:	ec3a                	sd	a4,24(sp)
   14da6:	e842                	sd	a6,16(sp)
   14da8:	e432                	sd	a2,8(sp)
   14daa:	048010ef          	jal	15df2 <_Bfree>
   14dae:	6622                	ld	a2,8(sp)
   14db0:	6842                	ld	a6,16(sp)
   14db2:	6762                	ld	a4,24(sp)
   14db4:	00060023          	sb	zero,0(a2)
   14db8:	010ca023          	sw	a6,0(s9)
   14dbc:	00098463          	beqz	s3,14dc4 <__gdtoa+0x48e>
   14dc0:	00c9b023          	sd	a2,0(s3)
   14dc4:	6682                	ld	a3,0(sp)
   14dc6:	429c                	lw	a5,0(a3)
   14dc8:	00fbe7b3          	or	a5,s7,a5
   14dcc:	c29c                	sw	a5,0(a3)
   14dce:	74ae                	ld	s1,232(sp)
   14dd0:	bb65                	j	14b88 <__gdtoa+0x252>
   14dd2:	01e88f3b          	addw	t5,a7,t5
   14dd6:	e8c6                	sd	a7,80(sp)
   14dd8:	e482                	sd	zero,72(sp)
   14dda:	b515                	j	14bfe <__gdtoa+0x2c8>
   14ddc:	4705                	li	a4,1
   14dde:	9f11                	subw	a4,a4,a2
   14de0:	e83a                	sd	a4,16(sp)
   14de2:	4f01                	li	t5,0
   14de4:	e008c5e3          	bltz	a7,14bee <__gdtoa+0x2b8>
   14de8:	b7ed                	j	14dd2 <__gdtoa+0x49c>
   14dea:	38fd                	addiw	a7,a7,-1
   14dec:	f082                	sd	zero,96(sp)
   14dee:	bbdd                	j	14be4 <__gdtoa+0x2ae>
   14df0:	1a0e1ce3          	bnez	t3,157a8 <__gdtoa+0xe72>
   14df4:	1b81b787          	fld	fa5,440(gp) # 1bdd0 <__SDATA_BEGIN__+0x38>
   14df8:	fcc005b7          	lui	a1,0xfcc00
   14dfc:	a43e                	fsd	fa5,8(sp)
   14dfe:	2722                	fld	fa4,8(sp)
   14e00:	1c01b787          	fld	fa5,448(gp) # 1bdd8 <__SDATA_BEGIN__+0x40>
   14e04:	7ad777c3          	fmadd.d	fa5,fa4,fa3,fa5
   14e08:	e2078653          	fmv.x.d	a2,fa5
   14e0c:	02061313          	slli	t1,a2,0x20
   14e10:	9201                	srli	a2,a2,0x20
   14e12:	9e2d                	addw	a2,a2,a1
   14e14:	02035313          	srli	t1,t1,0x20
   14e18:	1602                	slli	a2,a2,0x20
   14e1a:	00c36333          	or	t1,t1,a2
   14e1e:	1d81b787          	fld	fa5,472(gp) # 1bdf0 <__SDATA_BEGIN__+0x58>
   14e22:	0af6f6d3          	fsub.d	fa3,fa3,fa5
   14e26:	f20307d3          	fmv.d.x	fa5,t1
   14e2a:	a2d79653          	flt.d	a2,fa5,fa3
   14e2e:	0c0614e3          	bnez	a2,156f6 <__gdtoa+0xdc0>
   14e32:	22f797d3          	fneg.d	fa5,fa5
   14e36:	a2f69653          	flt.d	a2,fa3,fa5
   14e3a:	4a061463          	bnez	a2,152e2 <__gdtoa+0x9ac>
   14e3e:	4e81                	li	t4,0
   14e40:	ffffc593          	not	a1,t6
   14e44:	01f5d59b          	srliw	a1,a1,0x1f
   14e48:	00f8a613          	slti	a2,a7,15
   14e4c:	8e6d                	and	a2,a2,a1
   14e4e:	ce55                	beqz	a2,14f0a <__gdtoa+0x5d4>
   14e50:	67e9                	lui	a5,0x1a
   14e52:	00389693          	slli	a3,a7,0x3
   14e56:	df878793          	addi	a5,a5,-520 # 19df8 <__mprec_tens>
   14e5a:	97b6                	add	a5,a5,a3
   14e5c:	2398                	fld	fa4,0(a5)
   14e5e:	01fb569b          	srliw	a3,s6,0x1f
   14e62:	001e2793          	slti	a5,t3,1
   14e66:	8ff5                	and	a5,a5,a3
   14e68:	00170293          	addi	t0,a4,1
   14e6c:	3e078c63          	beqz	a5,15264 <__gdtoa+0x92e>
   14e70:	460e1963          	bnez	t3,152e2 <__gdtoa+0x9ac>
   14e74:	1d81b787          	fld	fa5,472(gp) # 1bdf0 <__SDATA_BEGIN__+0x58>
   14e78:	12f77753          	fmul.d	fa4,fa4,fa5
   14e7c:	f20807d3          	fmv.d.x	fa5,a6
   14e80:	a2e787d3          	fle.d	a5,fa5,fa4
   14e84:	44079f63          	bnez	a5,152e2 <__gdtoa+0x9ac>
   14e88:	03100793          	li	a5,49
   14e8c:	00170613          	addi	a2,a4,1
   14e90:	00f70023          	sb	a5,0(a4)
   14e94:	4581                	li	a1,0
   14e96:	8552                	mv	a0,s4
   14e98:	ec46                	sd	a7,24(sp)
   14e9a:	e83a                	sd	a4,16(sp)
   14e9c:	e432                	sd	a2,8(sp)
   14e9e:	755000ef          	jal	15df2 <_Bfree>
   14ea2:	68e2                	ld	a7,24(sp)
   14ea4:	6622                	ld	a2,8(sp)
   14ea6:	6742                	ld	a4,16(sp)
   14ea8:	0028881b          	addiw	a6,a7,2
   14eac:	02000b93          	li	s7,32
   14eb0:	bdc5                	j	14da0 <__gdtoa+0x46a>
   14eb2:	3fd5859b          	addiw	a1,a1,1021 # fffffffffcc003fd <__BSS_END__+0xfffffffffcbe3fe5>
   14eb6:	7f85b493          	sltiu	s1,a1,2040
   14eba:	4a81                	li	s5,0
   14ebc:	1a81b707          	fld	fa4,424(gp) # 1bdc0 <__SDATA_BEGIN__+0x28>
   14ec0:	d20687d3          	fcvt.d.w	fa5,a3
   14ec4:	577d                	li	a4,-1
   14ec6:	f8ba                	sd	a4,112(sp)
   14ec8:	12e7f7d3          	fmul.d	fa5,fa5,fa4
   14ecc:	8e3a                	mv	t3,a4
   14ece:	4705                	li	a4,1
   14ed0:	f4ba                	sd	a4,104(sp)
   14ed2:	4b01                	li	s6,0
   14ed4:	c20795d3          	fcvt.w.d	a1,fa5,rtz
   14ed8:	258d                	addiw	a1,a1,3
   14eda:	872e                	mv	a4,a1
   14edc:	b385                	j	14c3c <__gdtoa+0x306>
   14ede:	d2088753          	fcvt.d.w	fa4,a7
   14ee2:	a2f72753          	feq.d	a4,fa4,fa5
   14ee6:	be0717e3          	bnez	a4,14ad4 <__gdtoa+0x19e>
   14eea:	38fd                	addiw	a7,a7,-1
   14eec:	b6e5                	j	14ad4 <__gdtoa+0x19e>
   14eee:	4705                	li	a4,1
   14ef0:	4481                	li	s1,0
   14ef2:	f4ba                	sd	a4,104(sp)
   14ef4:	000b059b          	sext.w	a1,s6
   14ef8:	01604363          	bgtz	s6,14efe <__gdtoa+0x5c8>
   14efc:	4585                	li	a1,1
   14efe:	872e                	mv	a4,a1
   14f00:	f8ae                	sd	a1,112(sp)
   14f02:	8e2e                	mv	t3,a1
   14f04:	8b2e                	mv	s6,a1
   14f06:	bb1d                	j	14c3c <__gdtoa+0x306>
   14f08:	4e81                	li	t4,0
   14f0a:	7626                	ld	a2,104(sp)
   14f0c:	30060363          	beqz	a2,15212 <__gdtoa+0x8dc>
   14f10:	9e9d                	subw	a3,a3,a5
   14f12:	004da603          	lw	a2,4(s11)
   14f16:	0016859b          	addiw	a1,a3,1
   14f1a:	c72e                	sw	a1,140(sp)
   14f1c:	40df86bb          	subw	a3,t6,a3
   14f20:	50c6db63          	bge	a3,a2,15436 <__gdtoa+0xb00>
   14f24:	ffda869b          	addiw	a3,s5,-3
   14f28:	9af5                	andi	a3,a3,-3
   14f2a:	44068a63          	beqz	a3,1537e <__gdtoa+0xa48>
   14f2e:	40cf86bb          	subw	a3,t6,a2
   14f32:	4605                	li	a2,1
   14f34:	2685                	addiw	a3,a3,1
   14f36:	01562633          	slt	a2,a2,s5
   14f3a:	01c02533          	sgtz	a0,t3
   14f3e:	00de25b3          	slt	a1,t3,a3
   14f42:	8e69                	and	a2,a2,a0
   14f44:	c736                	sw	a3,140(sp)
   14f46:	8e6d                	and	a2,a2,a1
   14f48:	220617e3          	bnez	a2,15976 <__gdtoa+0x1040>
   14f4c:	6642                	ld	a2,16(sp)
   14f4e:	64a6                	ld	s1,72(sp)
   14f50:	01e68f3b          	addw	t5,a3,t5
   14f54:	9eb1                	addw	a3,a3,a2
   14f56:	ec36                	sd	a3,24(sp)
   14f58:	4585                	li	a1,1
   14f5a:	8552                	mv	a0,s4
   14f5c:	ecba                	sd	a4,88(sp)
   14f5e:	e0fa                	sd	t5,64(sp)
   14f60:	fc3e                	sd	a5,56(sp)
   14f62:	f876                	sd	t4,48(sp)
   14f64:	f446                	sd	a7,40(sp)
   14f66:	f072                	sd	t3,32(sp)
   14f68:	194010ef          	jal	160fc <__i2b>
   14f6c:	e42a                	sd	a0,8(sp)
   14f6e:	3e050363          	beqz	a0,15354 <__gdtoa+0xa1e>
   14f72:	67c2                	ld	a5,16(sp)
   14f74:	6f06                	ld	t5,64(sp)
   14f76:	7e02                	ld	t3,32(sp)
   14f78:	00f036b3          	snez	a3,a5
   14f7c:	01e02633          	sgtz	a2,t5
   14f80:	8ef1                	and	a3,a3,a2
   14f82:	78a2                	ld	a7,40(sp)
   14f84:	7ec2                	ld	t4,48(sp)
   14f86:	77e2                	ld	a5,56(sp)
   14f88:	6766                	ld	a4,88(sp)
   14f8a:	ce99                	beqz	a3,14fa8 <__gdtoa+0x672>
   14f8c:	6642                	ld	a2,16(sp)
   14f8e:	86b2                	mv	a3,a2
   14f90:	00cf5363          	bge	t5,a2,14f96 <__gdtoa+0x660>
   14f94:	86fa                	mv	a3,t5
   14f96:	6662                	ld	a2,24(sp)
   14f98:	c736                	sw	a3,140(sp)
   14f9a:	40df0f3b          	subw	t5,t5,a3
   14f9e:	9e15                	subw	a2,a2,a3
   14fa0:	ec32                	sd	a2,24(sp)
   14fa2:	6642                	ld	a2,16(sp)
   14fa4:	9e15                	subw	a2,a2,a3
   14fa6:	e832                	sd	a2,16(sp)
   14fa8:	66a6                	ld	a3,72(sp)
   14faa:	c69d                	beqz	a3,14fd8 <__gdtoa+0x6a2>
   14fac:	62049763          	bnez	s1,155da <__gdtoa+0xca4>
   14fb0:	6626                	ld	a2,72(sp)
   14fb2:	85a2                	mv	a1,s0
   14fb4:	8552                	mv	a0,s4
   14fb6:	ecba                	sd	a4,88(sp)
   14fb8:	e0fa                	sd	t5,64(sp)
   14fba:	fc3e                	sd	a5,56(sp)
   14fbc:	f876                	sd	t4,48(sp)
   14fbe:	f446                	sd	a7,40(sp)
   14fc0:	f072                	sd	t3,32(sp)
   14fc2:	37e010ef          	jal	16340 <__pow5mult>
   14fc6:	7e02                	ld	t3,32(sp)
   14fc8:	78a2                	ld	a7,40(sp)
   14fca:	7ec2                	ld	t4,48(sp)
   14fcc:	77e2                	ld	a5,56(sp)
   14fce:	6f06                	ld	t5,64(sp)
   14fd0:	6766                	ld	a4,88(sp)
   14fd2:	842a                	mv	s0,a0
   14fd4:	38050063          	beqz	a0,15354 <__gdtoa+0xa1e>
   14fd8:	4585                	li	a1,1
   14fda:	8552                	mv	a0,s4
   14fdc:	e4ba                	sd	a4,72(sp)
   14fde:	e0fa                	sd	t5,64(sp)
   14fe0:	fc3e                	sd	a5,56(sp)
   14fe2:	f876                	sd	t4,48(sp)
   14fe4:	f446                	sd	a7,40(sp)
   14fe6:	f072                	sd	t3,32(sp)
   14fe8:	114010ef          	jal	160fc <__i2b>
   14fec:	882a                	mv	a6,a0
   14fee:	36050363          	beqz	a0,15354 <__gdtoa+0xa1e>
   14ff2:	66c6                	ld	a3,80(sp)
   14ff4:	7e02                	ld	t3,32(sp)
   14ff6:	78a2                	ld	a7,40(sp)
   14ff8:	7ec2                	ld	t4,48(sp)
   14ffa:	77e2                	ld	a5,56(sp)
   14ffc:	6f06                	ld	t5,64(sp)
   14ffe:	6726                	ld	a4,72(sp)
   15000:	3a069063          	bnez	a3,153a0 <__gdtoa+0xa6a>
   15004:	17fd                	addi	a5,a5,-1
   15006:	0017b693          	seqz	a3,a5
   1500a:	002aa793          	slti	a5,s5,2
   1500e:	8ff5                	and	a5,a5,a3
   15010:	1c079463          	bnez	a5,151d8 <__gdtoa+0x8a2>
   15014:	457d                	li	a0,31
   15016:	66e2                	ld	a3,24(sp)
   15018:	41e507bb          	subw	a5,a0,t5
   1501c:	37f1                	addiw	a5,a5,-4
   1501e:	8bfd                	andi	a5,a5,31
   15020:	00d7863b          	addw	a2,a5,a3
   15024:	c73e                	sw	a5,140(sp)
   15026:	86be                	mv	a3,a5
   15028:	2cc04f63          	bgtz	a2,15306 <__gdtoa+0x9d0>
   1502c:	00df063b          	addw	a2,t5,a3
   15030:	30c04163          	bgtz	a2,15332 <__gdtoa+0x9fc>
   15034:	7686                	ld	a3,96(sp)
   15036:	40069a63          	bnez	a3,1544a <__gdtoa+0xb14>
   1503a:	4609                	li	a2,2
   1503c:	01562633          	slt	a2,a2,s5
   15040:	001e2693          	slti	a3,t3,1
   15044:	8ef1                	and	a3,a3,a2
   15046:	4e069563          	bnez	a3,15530 <__gdtoa+0xbfa>
   1504a:	76a6                	ld	a3,104(sp)
   1504c:	44068f63          	beqz	a3,154aa <__gdtoa+0xb74>
   15050:	66c2                	ld	a3,16(sp)
   15052:	00d7863b          	addw	a2,a5,a3
   15056:	66c04d63          	bgtz	a2,156d0 <__gdtoa+0xd9a>
   1505a:	67c6                	ld	a5,80(sp)
   1505c:	6b22                	ld	s6,8(sp)
   1505e:	6e079f63          	bnez	a5,1575c <__gdtoa+0xe26>
   15062:	ffee8793          	addi	a5,t4,-2
   15066:	00f037b3          	snez	a5,a5
   1506a:	f43e                	sd	a5,40(sp)
   1506c:	f1ca                	sd	s2,224(sp)
   1506e:	4785                	li	a5,1
   15070:	f872                	sd	t3,48(sp)
   15072:	e4c6                	sd	a7,72(sp)
   15074:	f042                	sd	a6,32(sp)
   15076:	8d3a                	mv	s10,a4
   15078:	fc76                	sd	t4,56(sp)
   1507a:	e8ba                	sd	a4,80(sp)
   1507c:	a059                	j	15102 <__gdtoa+0x7cc>
   1507e:	8552                	mv	a0,s4
   15080:	ec1a                	sd	t1,24(sp)
   15082:	571000ef          	jal	15df2 <_Bfree>
   15086:	6362                	ld	t1,24(sp)
   15088:	4785                	li	a5,1
   1508a:	6742                	ld	a4,16(sp)
   1508c:	7c074963          	bltz	a4,1585e <__gdtoa+0xf28>
   15090:	01576733          	or	a4,a4,s5
   15094:	2701                	sext.w	a4,a4
   15096:	e711                	bnez	a4,150a2 <__gdtoa+0x76c>
   15098:	000c2703          	lw	a4,0(s8)
   1509c:	8b05                	andi	a4,a4,1
   1509e:	7c070063          	beqz	a4,1585e <__gdtoa+0xf28>
   150a2:	7722                	ld	a4,40(sp)
   150a4:	00f027b3          	sgtz	a5,a5
   150a8:	8f7d                	and	a4,a4,a5
   150aa:	001d0793          	addi	a5,s10,1
   150ae:	893e                	mv	s2,a5
   150b0:	040715e3          	bnez	a4,158fa <__gdtoa+0xfc4>
   150b4:	ffb78fa3          	sb	s11,-1(a5)
   150b8:	473a                	lw	a4,140(sp)
   150ba:	76c2                	ld	a3,48(sp)
   150bc:	02d708e3          	beq	a4,a3,158ec <__gdtoa+0xfb6>
   150c0:	85a2                	mv	a1,s0
   150c2:	4681                	li	a3,0
   150c4:	4629                	li	a2,10
   150c6:	8552                	mv	a0,s4
   150c8:	53d000ef          	jal	15e04 <__multadd>
   150cc:	842a                	mv	s0,a0
   150ce:	aa050ae3          	beqz	a0,14b82 <__gdtoa+0x24c>
   150d2:	67a2                	ld	a5,8(sp)
   150d4:	65a2                	ld	a1,8(sp)
   150d6:	4681                	li	a3,0
   150d8:	4629                	li	a2,10
   150da:	8552                	mv	a0,s4
   150dc:	21678e63          	beq	a5,s6,152f8 <__gdtoa+0x9c2>
   150e0:	525000ef          	jal	15e04 <__multadd>
   150e4:	e42a                	sd	a0,8(sp)
   150e6:	a8050ee3          	beqz	a0,14b82 <__gdtoa+0x24c>
   150ea:	85da                	mv	a1,s6
   150ec:	4681                	li	a3,0
   150ee:	4629                	li	a2,10
   150f0:	8552                	mv	a0,s4
   150f2:	513000ef          	jal	15e04 <__multadd>
   150f6:	8b2a                	mv	s6,a0
   150f8:	a80505e3          	beqz	a0,14b82 <__gdtoa+0x24c>
   150fc:	47ba                	lw	a5,140(sp)
   150fe:	8d4a                	mv	s10,s2
   15100:	2785                	addiw	a5,a5,1
   15102:	7482                	ld	s1,32(sp)
   15104:	8522                	mv	a0,s0
   15106:	c73e                	sw	a5,140(sp)
   15108:	85a6                	mv	a1,s1
   1510a:	21b000ef          	jal	15b24 <__quorem_D2A>
   1510e:	65a2                	ld	a1,8(sp)
   15110:	892a                	mv	s2,a0
   15112:	8522                	mv	a0,s0
   15114:	420010ef          	jal	16534 <__mcmp>
   15118:	e82a                	sd	a0,16(sp)
   1511a:	85a6                	mv	a1,s1
   1511c:	865a                	mv	a2,s6
   1511e:	8552                	mv	a0,s4
   15120:	44a010ef          	jal	1656a <__mdiff>
   15124:	85aa                	mv	a1,a0
   15126:	a4050ee3          	beqz	a0,14b82 <__gdtoa+0x24c>
   1512a:	491c                	lw	a5,16(a0)
   1512c:	0309031b          	addiw	t1,s2,48
   15130:	8d9a                	mv	s11,t1
   15132:	f7b1                	bnez	a5,1507e <__gdtoa+0x748>
   15134:	ec2a                	sd	a0,24(sp)
   15136:	8522                	mv	a0,s0
   15138:	e09a                	sd	t1,64(sp)
   1513a:	3fa010ef          	jal	16534 <__mcmp>
   1513e:	65e2                	ld	a1,24(sp)
   15140:	84aa                	mv	s1,a0
   15142:	8552                	mv	a0,s4
   15144:	4af000ef          	jal	15df2 <_Bfree>
   15148:	0154e7b3          	or	a5,s1,s5
   1514c:	2781                	sext.w	a5,a5
   1514e:	6306                	ld	t1,64(sp)
   15150:	56079e63          	bnez	a5,156cc <__gdtoa+0xd96>
   15154:	000c2703          	lw	a4,0(s8)
   15158:	76e2                	ld	a3,56(sp)
   1515a:	8b05                	andi	a4,a4,1
   1515c:	8f55                	or	a4,a4,a3
   1515e:	f715                	bnez	a4,1508a <__gdtoa+0x754>
   15160:	03900793          	li	a5,57
   15164:	68a6                	ld	a7,72(sp)
   15166:	7802                	ld	a6,32(sp)
   15168:	6746                	ld	a4,80(sp)
   1516a:	6542                	ld	a0,16(sp)
   1516c:	86ea                	mv	a3,s10
   1516e:	52f30563          	beq	t1,a5,15698 <__gdtoa+0xd62>
   15172:	0aa05ee3          	blez	a0,15a2e <__gdtoa+0x10f8>
   15176:	0319031b          	addiw	t1,s2,49
   1517a:	02000b93          	li	s7,32
   1517e:	6e22                	ld	t3,8(sp)
   15180:	00668023          	sb	t1,0(a3)
   15184:	00168613          	addi	a2,a3,1
   15188:	e45a                	sd	s6,8(sp)
   1518a:	85c2                	mv	a1,a6
   1518c:	8552                	mv	a0,s4
   1518e:	f43a                	sd	a4,40(sp)
   15190:	f032                	sd	a2,32(sp)
   15192:	ec72                	sd	t3,24(sp)
   15194:	e846                	sd	a7,16(sp)
   15196:	45d000ef          	jal	15df2 <_Bfree>
   1519a:	67a2                	ld	a5,8(sp)
   1519c:	68c2                	ld	a7,16(sp)
   1519e:	6e62                	ld	t3,24(sp)
   151a0:	7602                	ld	a2,32(sp)
   151a2:	7722                	ld	a4,40(sp)
   151a4:	080780e3          	beqz	a5,15a24 <__gdtoa+0x10ee>
   151a8:	67a2                	ld	a5,8(sp)
   151aa:	40fe06b3          	sub	a3,t3,a5
   151ae:	00d036b3          	snez	a3,a3
   151b2:	01c037b3          	snez	a5,t3
   151b6:	8ff5                	and	a5,a5,a3
   151b8:	26079363          	bnez	a5,1541e <__gdtoa+0xae8>
   151bc:	790e                	ld	s2,224(sp)
   151be:	65a2                	ld	a1,8(sp)
   151c0:	8552                	mv	a0,s4
   151c2:	f03a                	sd	a4,32(sp)
   151c4:	ec32                	sd	a2,24(sp)
   151c6:	e846                	sd	a7,16(sp)
   151c8:	42b000ef          	jal	15df2 <_Bfree>
   151cc:	68c2                	ld	a7,16(sp)
   151ce:	6662                	ld	a2,24(sp)
   151d0:	7702                	ld	a4,32(sp)
   151d2:	0018881b          	addiw	a6,a7,1
   151d6:	b6e9                	j	14da0 <__gdtoa+0x46a>
   151d8:	004da783          	lw	a5,4(s11)
   151dc:	2785                	addiw	a5,a5,1
   151de:	e3a7dbe3          	bge	a5,s10,15014 <__gdtoa+0x6de>
   151e2:	67e2                	ld	a5,24(sp)
   151e4:	2f05                	addiw	t5,t5,1
   151e6:	2785                	addiw	a5,a5,1
   151e8:	ec3e                	sd	a5,24(sp)
   151ea:	4785                	li	a5,1
   151ec:	e8be                	sd	a5,80(sp)
   151ee:	b51d                	j	15014 <__gdtoa+0x6de>
   151f0:	3fd5859b          	addiw	a1,a1,1021
   151f4:	4611                	li	a2,4
   151f6:	7f85b493          	sltiu	s1,a1,2040
   151fa:	3aca8863          	beq	s5,a2,155aa <__gdtoa+0xc74>
   151fe:	38ea8b63          	beq	s5,a4,15594 <__gdtoa+0xc5e>
   15202:	4709                	li	a4,2
   15204:	3aea8163          	beq	s5,a4,155a6 <__gdtoa+0xc70>
   15208:	470d                	li	a4,3
   1520a:	f482                	sd	zero,104(sp)
   1520c:	a0ea8de3          	beq	s5,a4,14c26 <__gdtoa+0x2f0>
   15210:	b175                	j	14ebc <__gdtoa+0x586>
   15212:	65c2                	ld	a1,16(sp)
   15214:	01e03633          	snez	a2,t5
   15218:	00b036b3          	snez	a3,a1
   1521c:	8ef1                	and	a3,a3,a2
   1521e:	12069f63          	bnez	a3,1535c <__gdtoa+0xa26>
   15222:	66a6                	ld	a3,72(sp)
   15224:	ec2e                	sd	a1,24(sp)
   15226:	14068a63          	beqz	a3,1537a <__gdtoa+0xa44>
   1522a:	6626                	ld	a2,72(sp)
   1522c:	85a2                	mv	a1,s0
   1522e:	8552                	mv	a0,s4
   15230:	ecba                	sd	a4,88(sp)
   15232:	e0fa                	sd	t5,64(sp)
   15234:	fc3e                	sd	a5,56(sp)
   15236:	f876                	sd	t4,48(sp)
   15238:	f446                	sd	a7,40(sp)
   1523a:	f072                	sd	t3,32(sp)
   1523c:	104010ef          	jal	16340 <__pow5mult>
   15240:	842a                	mv	s0,a0
   15242:	10050963          	beqz	a0,15354 <__gdtoa+0xa1e>
   15246:	67e2                	ld	a5,24(sp)
   15248:	6766                	ld	a4,88(sp)
   1524a:	6f06                	ld	t5,64(sp)
   1524c:	e83e                	sd	a5,16(sp)
   1524e:	7ec2                	ld	t4,48(sp)
   15250:	77e2                	ld	a5,56(sp)
   15252:	78a2                	ld	a7,40(sp)
   15254:	7e02                	ld	t3,32(sp)
   15256:	e402                	sd	zero,8(sp)
   15258:	b341                	j	14fd8 <__gdtoa+0x6a2>
   1525a:	4e81                	li	t4,0
   1525c:	ca0fcae3          	bltz	t6,14f10 <__gdtoa+0x5da>
   15260:	2118                	fld	fa4,0(a0)
   15262:	4e81                	li	t4,0
   15264:	f20806d3          	fmv.d.x	fa3,a6
   15268:	1ae6f7d3          	fdiv.d	fa5,fa3,fa4
   1526c:	4785                	li	a5,1
   1526e:	c73e                	sw	a5,140(sp)
   15270:	f2000653          	fmv.d.x	fa2,zero
   15274:	8616                	mv	a2,t0
   15276:	0018881b          	addiw	a6,a7,1
   1527a:	c20797d3          	fcvt.w.d	a5,fa5,rtz
   1527e:	d20787d3          	fcvt.d.w	fa5,a5
   15282:	0307869b          	addiw	a3,a5,48
   15286:	00d70023          	sb	a3,0(a4)
   1528a:	6ae7f7cb          	fnmsub.d	fa5,fa5,fa4,fa3
   1528e:	a2c7a6d3          	feq.d	a3,fa5,fa2
   15292:	b00697e3          	bnez	a3,14da0 <__gdtoa+0x46a>
   15296:	1c81b587          	fld	fa1,456(gp) # 1bde0 <__SDATA_BEGIN__+0x48>
   1529a:	a02d                	j	152c4 <__gdtoa+0x98e>
   1529c:	12b7f7d3          	fmul.d	fa5,fa5,fa1
   152a0:	c72e                	sw	a1,140(sp)
   152a2:	0605                	addi	a2,a2,1
   152a4:	1ae7f6d3          	fdiv.d	fa3,fa5,fa4
   152a8:	c20697d3          	fcvt.w.d	a5,fa3,rtz
   152ac:	d20786d3          	fcvt.d.w	fa3,a5
   152b0:	0307869b          	addiw	a3,a5,48
   152b4:	fed60fa3          	sb	a3,-1(a2)
   152b8:	7ae6f7cb          	fnmsub.d	fa5,fa3,fa4,fa5
   152bc:	a2c7a6d3          	feq.d	a3,fa5,fa2
   152c0:	ae0690e3          	bnez	a3,14da0 <__gdtoa+0x46a>
   152c4:	46ba                	lw	a3,140(sp)
   152c6:	0016859b          	addiw	a1,a3,1
   152ca:	fdc699e3          	bne	a3,t3,1529c <__gdtoa+0x966>
   152ce:	440e8c63          	beqz	t4,15726 <__gdtoa+0xdf0>
   152d2:	4785                	li	a5,1
   152d4:	4bc1                	li	s7,16
   152d6:	acfe95e3          	bne	t4,a5,14da0 <__gdtoa+0x46a>
   152da:	fff64683          	lbu	a3,-1(a2)
   152de:	85c6                	mv	a1,a7
   152e0:	bc69                	j	14d7a <__gdtoa+0x444>
   152e2:	4581                	li	a1,0
   152e4:	8552                	mv	a0,s4
   152e6:	e43a                	sd	a4,8(sp)
   152e8:	30b000ef          	jal	15df2 <_Bfree>
   152ec:	6722                	ld	a4,8(sp)
   152ee:	4160083b          	negw	a6,s6
   152f2:	4bc1                	li	s7,16
   152f4:	863a                	mv	a2,a4
   152f6:	b46d                	j	14da0 <__gdtoa+0x46a>
   152f8:	30d000ef          	jal	15e04 <__multadd>
   152fc:	e42a                	sd	a0,8(sp)
   152fe:	880502e3          	beqz	a0,14b82 <__gdtoa+0x24c>
   15302:	8b2a                	mv	s6,a0
   15304:	bbe5                	j	150fc <__gdtoa+0x7c6>
   15306:	85a2                	mv	a1,s0
   15308:	8552                	mv	a0,s4
   1530a:	e4ba                	sd	a4,72(sp)
   1530c:	e0fa                	sd	t5,64(sp)
   1530e:	fc76                	sd	t4,56(sp)
   15310:	f842                	sd	a6,48(sp)
   15312:	f446                	sd	a7,40(sp)
   15314:	f03e                	sd	a5,32(sp)
   15316:	ec72                	sd	t3,24(sp)
   15318:	110010ef          	jal	16428 <__lshift>
   1531c:	842a                	mv	s0,a0
   1531e:	c91d                	beqz	a0,15354 <__gdtoa+0xa1e>
   15320:	46ba                	lw	a3,140(sp)
   15322:	6726                	ld	a4,72(sp)
   15324:	6f06                	ld	t5,64(sp)
   15326:	7ee2                	ld	t4,56(sp)
   15328:	7842                	ld	a6,48(sp)
   1532a:	78a2                	ld	a7,40(sp)
   1532c:	7782                	ld	a5,32(sp)
   1532e:	6e62                	ld	t3,24(sp)
   15330:	b9f5                	j	1502c <__gdtoa+0x6f6>
   15332:	85c2                	mv	a1,a6
   15334:	8552                	mv	a0,s4
   15336:	fc3a                	sd	a4,56(sp)
   15338:	f876                	sd	t4,48(sp)
   1533a:	f446                	sd	a7,40(sp)
   1533c:	f03e                	sd	a5,32(sp)
   1533e:	ec72                	sd	t3,24(sp)
   15340:	0e8010ef          	jal	16428 <__lshift>
   15344:	6e62                	ld	t3,24(sp)
   15346:	7782                	ld	a5,32(sp)
   15348:	78a2                	ld	a7,40(sp)
   1534a:	7ec2                	ld	t4,48(sp)
   1534c:	7762                	ld	a4,56(sp)
   1534e:	882a                	mv	a6,a0
   15350:	ce0512e3          	bnez	a0,15034 <__gdtoa+0x6fe>
   15354:	4701                	li	a4,0
   15356:	74ae                	ld	s1,232(sp)
   15358:	831ff06f          	j	14b88 <__gdtoa+0x252>
   1535c:	6642                	ld	a2,16(sp)
   1535e:	86b2                	mv	a3,a2
   15360:	00cf5363          	bge	t5,a2,15366 <__gdtoa+0xa30>
   15364:	86fa                	mv	a3,t5
   15366:	6642                	ld	a2,16(sp)
   15368:	c736                	sw	a3,140(sp)
   1536a:	40df0f3b          	subw	t5,t5,a3
   1536e:	9e15                	subw	a2,a2,a3
   15370:	66a6                	ld	a3,72(sp)
   15372:	ec32                	sd	a2,24(sp)
   15374:	ea069be3          	bnez	a3,1522a <__gdtoa+0x8f4>
   15378:	e832                	sd	a2,16(sp)
   1537a:	e402                	sd	zero,8(sp)
   1537c:	b9b1                	j	14fd8 <__gdtoa+0x6a2>
   1537e:	65a6                	ld	a1,72(sp)
   15380:	fffe069b          	addiw	a3,t3,-1
   15384:	8636                	mv	a2,a3
   15386:	22d5ca63          	blt	a1,a3,155ba <__gdtoa+0xc84>
   1538a:	40d584bb          	subw	s1,a1,a3
   1538e:	640e5463          	bgez	t3,159d6 <__gdtoa+0x10a0>
   15392:	66c2                	ld	a3,16(sp)
   15394:	c702                	sw	zero,140(sp)
   15396:	ec36                	sd	a3,24(sp)
   15398:	41c686bb          	subw	a3,a3,t3
   1539c:	e836                	sd	a3,16(sp)
   1539e:	be6d                	j	14f58 <__gdtoa+0x622>
   153a0:	85aa                	mv	a1,a0
   153a2:	8636                	mv	a2,a3
   153a4:	8552                	mv	a0,s4
   153a6:	79b000ef          	jal	16340 <__pow5mult>
   153aa:	882a                	mv	a6,a0
   153ac:	d545                	beqz	a0,15354 <__gdtoa+0xa1e>
   153ae:	77e2                	ld	a5,56(sp)
   153b0:	7e02                	ld	t3,32(sp)
   153b2:	78a2                	ld	a7,40(sp)
   153b4:	17fd                	addi	a5,a5,-1
   153b6:	0017b693          	seqz	a3,a5
   153ba:	002aa793          	slti	a5,s5,2
   153be:	8ff5                	and	a5,a5,a3
   153c0:	7ec2                	ld	t4,48(sp)
   153c2:	6f06                	ld	t5,64(sp)
   153c4:	6726                	ld	a4,72(sp)
   153c6:	e79d                	bnez	a5,153f4 <__gdtoa+0xabe>
   153c8:	e882                	sd	zero,80(sp)
   153ca:	01482783          	lw	a5,20(a6)
   153ce:	e4ba                	sd	a4,72(sp)
   153d0:	e0fa                	sd	t5,64(sp)
   153d2:	37fd                	addiw	a5,a5,-1
   153d4:	078a                	slli	a5,a5,0x2
   153d6:	97c2                	add	a5,a5,a6
   153d8:	4f88                	lw	a0,24(a5)
   153da:	fc76                	sd	t4,56(sp)
   153dc:	f846                	sd	a7,48(sp)
   153de:	f472                	sd	t3,40(sp)
   153e0:	f042                	sd	a6,32(sp)
   153e2:	3f7000ef          	jal	15fd8 <__hi0bits>
   153e6:	6726                	ld	a4,72(sp)
   153e8:	6f06                	ld	t5,64(sp)
   153ea:	7ee2                	ld	t4,56(sp)
   153ec:	78c2                	ld	a7,48(sp)
   153ee:	7e22                	ld	t3,40(sp)
   153f0:	7802                	ld	a6,32(sp)
   153f2:	b115                	j	15016 <__gdtoa+0x6e0>
   153f4:	004da783          	lw	a5,4(s11)
   153f8:	2785                	addiw	a5,a5,1
   153fa:	fda7d7e3          	bge	a5,s10,153c8 <__gdtoa+0xa92>
   153fe:	67e2                	ld	a5,24(sp)
   15400:	2f05                	addiw	t5,t5,1
   15402:	2785                	addiw	a5,a5,1
   15404:	ec3e                	sd	a5,24(sp)
   15406:	4785                	li	a5,1
   15408:	e8be                	sd	a5,80(sp)
   1540a:	b7c1                	j	153ca <__gdtoa+0xa94>
   1540c:	4705                	li	a4,1
   1540e:	9f11                	subw	a4,a4,a2
   15410:	e83a                	sd	a4,16(sp)
   15412:	f082                	sd	zero,96(sp)
   15414:	e8c6                	sd	a7,80(sp)
   15416:	8f46                	mv	t5,a7
   15418:	e482                	sd	zero,72(sp)
   1541a:	fe4ff06f          	j	14bfe <__gdtoa+0x2c8>
   1541e:	85f2                	mv	a1,t3
   15420:	8552                	mv	a0,s4
   15422:	f03a                	sd	a4,32(sp)
   15424:	ec32                	sd	a2,24(sp)
   15426:	e846                	sd	a7,16(sp)
   15428:	1cb000ef          	jal	15df2 <_Bfree>
   1542c:	7702                	ld	a4,32(sp)
   1542e:	6662                	ld	a2,24(sp)
   15430:	68c2                	ld	a7,16(sp)
   15432:	790e                	ld	s2,224(sp)
   15434:	b369                	j	151be <__gdtoa+0x888>
   15436:	4685                	li	a3,1
   15438:	f556c3e3          	blt	a3,s5,1537e <__gdtoa+0xa48>
   1543c:	66c2                	ld	a3,16(sp)
   1543e:	64a6                	ld	s1,72(sp)
   15440:	01e58f3b          	addw	t5,a1,t5
   15444:	9ead                	addw	a3,a3,a1
   15446:	ec36                	sd	a3,24(sp)
   15448:	be01                	j	14f58 <__gdtoa+0x622>
   1544a:	85c2                	mv	a1,a6
   1544c:	8522                	mv	a0,s0
   1544e:	e0ba                	sd	a4,64(sp)
   15450:	fc76                	sd	t4,56(sp)
   15452:	f846                	sd	a7,48(sp)
   15454:	f43e                	sd	a5,40(sp)
   15456:	f072                	sd	t3,32(sp)
   15458:	ec42                	sd	a6,24(sp)
   1545a:	0da010ef          	jal	16534 <__mcmp>
   1545e:	6862                	ld	a6,24(sp)
   15460:	7e02                	ld	t3,32(sp)
   15462:	77a2                	ld	a5,40(sp)
   15464:	78c2                	ld	a7,48(sp)
   15466:	7ee2                	ld	t4,56(sp)
   15468:	6706                	ld	a4,64(sp)
   1546a:	bc0558e3          	bgez	a0,1503a <__gdtoa+0x704>
   1546e:	85a2                	mv	a1,s0
   15470:	4681                	li	a3,0
   15472:	4629                	li	a2,10
   15474:	8552                	mv	a0,s4
   15476:	fc3a                	sd	a4,56(sp)
   15478:	f876                	sd	t4,48(sp)
   1547a:	f442                	sd	a6,40(sp)
   1547c:	f046                	sd	a7,32(sp)
   1547e:	ec3e                	sd	a5,24(sp)
   15480:	185000ef          	jal	15e04 <__multadd>
   15484:	842a                	mv	s0,a0
   15486:	ec0507e3          	beqz	a0,15354 <__gdtoa+0xa1e>
   1548a:	7882                	ld	a7,32(sp)
   1548c:	76a6                	ld	a3,104(sp)
   1548e:	7822                	ld	a6,40(sp)
   15490:	7ec2                	ld	t4,48(sp)
   15492:	7762                	ld	a4,56(sp)
   15494:	38fd                	addiw	a7,a7,-1
   15496:	50069963          	bnez	a3,159a8 <__gdtoa+0x1072>
   1549a:	7e46                	ld	t3,112(sp)
   1549c:	4689                	li	a3,2
   1549e:	0156a6b3          	slt	a3,a3,s5
   154a2:	001e2793          	slti	a5,t3,1
   154a6:	8ff5                	and	a5,a5,a3
   154a8:	e3d9                	bnez	a5,1552e <__gdtoa+0xbf8>
   154aa:	f1ca                	sd	s2,224(sp)
   154ac:	4685                	li	a3,1
   154ae:	8af2                	mv	s5,t3
   154b0:	8b46                	mv	s6,a7
   154b2:	8942                	mv	s2,a6
   154b4:	84ba                	mv	s1,a4
   154b6:	8bf6                	mv	s7,t4
   154b8:	8c3a                	mv	s8,a4
   154ba:	a811                	j	154ce <__gdtoa+0xb98>
   154bc:	85a2                	mv	a1,s0
   154be:	8552                	mv	a0,s4
   154c0:	145000ef          	jal	15e04 <__multadd>
   154c4:	842a                	mv	s0,a0
   154c6:	ea050e63          	beqz	a0,14b82 <__gdtoa+0x24c>
   154ca:	46ba                	lw	a3,140(sp)
   154cc:	2685                	addiw	a3,a3,1
   154ce:	85ca                	mv	a1,s2
   154d0:	8522                	mv	a0,s0
   154d2:	c736                	sw	a3,140(sp)
   154d4:	650000ef          	jal	15b24 <__quorem_D2A>
   154d8:	00148793          	addi	a5,s1,1
   154dc:	0305031b          	addiw	t1,a0,48
   154e0:	fe678fa3          	sb	t1,-1(a5)
   154e4:	84be                	mv	s1,a5
   154e6:	47ba                	lw	a5,140(sp)
   154e8:	4681                	li	a3,0
   154ea:	4629                	li	a2,10
   154ec:	fd57c8e3          	blt	a5,s5,154bc <__gdtoa+0xb86>
   154f0:	88da                	mv	a7,s6
   154f2:	884a                	mv	a6,s2
   154f4:	87a6                	mv	a5,s1
   154f6:	8ede                	mv	t4,s7
   154f8:	8762                	mv	a4,s8
   154fa:	4e01                	li	t3,0
   154fc:	2e0e8863          	beqz	t4,157ec <__gdtoa+0xeb6>
   15500:	4689                	li	a3,2
   15502:	32de8363          	beq	t4,a3,15828 <__gdtoa+0xef2>
   15506:	4850                	lw	a2,20(s0)
   15508:	4685                	li	a3,1
   1550a:	1ac6c063          	blt	a3,a2,156aa <__gdtoa+0xd74>
   1550e:	4c14                	lw	a3,24(s0)
   15510:	18069d63          	bnez	a3,156aa <__gdtoa+0xd74>
   15514:	00d036b3          	snez	a3,a3
   15518:	00469b9b          	slliw	s7,a3,0x4
   1551c:	03000593          	li	a1,48
   15520:	863e                	mv	a2,a5
   15522:	fff7c683          	lbu	a3,-1(a5)
   15526:	17fd                	addi	a5,a5,-1
   15528:	feb68ce3          	beq	a3,a1,15520 <__gdtoa+0xbea>
   1552c:	b9b9                	j	1518a <__gdtoa+0x854>
   1552e:	7e46                	ld	t3,112(sp)
   15530:	85c2                	mv	a1,a6
   15532:	4681                	li	a3,0
   15534:	4615                	li	a2,5
   15536:	8552                	mv	a0,s4
   15538:	ec3a                	sd	a4,24(sp)
   1553a:	f046                	sd	a7,32(sp)
   1553c:	e872                	sd	t3,16(sp)
   1553e:	0c7000ef          	jal	15e04 <__multadd>
   15542:	85aa                	mv	a1,a0
   15544:	e00508e3          	beqz	a0,15354 <__gdtoa+0xa1e>
   15548:	6e42                	ld	t3,16(sp)
   1554a:	6762                	ld	a4,24(sp)
   1554c:	060e1263          	bnez	t3,155b0 <__gdtoa+0xc7a>
   15550:	e82a                	sd	a0,16(sp)
   15552:	8522                	mv	a0,s0
   15554:	7e1000ef          	jal	16534 <__mcmp>
   15558:	65c2                	ld	a1,16(sp)
   1555a:	6762                	ld	a4,24(sp)
   1555c:	7882                	ld	a7,32(sp)
   1555e:	04a05963          	blez	a0,155b0 <__gdtoa+0xc7a>
   15562:	03100793          	li	a5,49
   15566:	00f70023          	sb	a5,0(a4)
   1556a:	2885                	addiw	a7,a7,1
   1556c:	00170613          	addi	a2,a4,1
   15570:	02000b93          	li	s7,32
   15574:	8552                	mv	a0,s4
   15576:	f03a                	sd	a4,32(sp)
   15578:	ec32                	sd	a2,24(sp)
   1557a:	e846                	sd	a7,16(sp)
   1557c:	077000ef          	jal	15df2 <_Bfree>
   15580:	68c2                	ld	a7,16(sp)
   15582:	67a2                	ld	a5,8(sp)
   15584:	6662                	ld	a2,24(sp)
   15586:	7702                	ld	a4,32(sp)
   15588:	0018881b          	addiw	a6,a7,1
   1558c:	c20799e3          	bnez	a5,151be <__gdtoa+0x888>
   15590:	811ff06f          	j	14da0 <__gdtoa+0x46a>
   15594:	4705                	li	a4,1
   15596:	f4ba                	sd	a4,104(sp)
   15598:	e8eff06f          	j	14c26 <__gdtoa+0x2f0>
   1559c:	4705                	li	a4,1
   1559e:	4481                	li	s1,0
   155a0:	f4ba                	sd	a4,104(sp)
   155a2:	e84ff06f          	j	14c26 <__gdtoa+0x2f0>
   155a6:	f482                	sd	zero,104(sp)
   155a8:	b2b1                	j	14ef4 <__gdtoa+0x5be>
   155aa:	4705                	li	a4,1
   155ac:	f4ba                	sd	a4,104(sp)
   155ae:	b299                	j	14ef4 <__gdtoa+0x5be>
   155b0:	fffb4893          	not	a7,s6
   155b4:	863a                	mv	a2,a4
   155b6:	4bc1                	li	s7,16
   155b8:	bf75                	j	15574 <__gdtoa+0xc3e>
   155ba:	66a6                	ld	a3,72(sp)
   155bc:	65c6                	ld	a1,80(sp)
   155be:	c772                	sw	t3,140(sp)
   155c0:	40d606bb          	subw	a3,a2,a3
   155c4:	9ead                	addw	a3,a3,a1
   155c6:	e8b6                	sd	a3,80(sp)
   155c8:	66c2                	ld	a3,16(sp)
   155ca:	01ee0f3b          	addw	t5,t3,t5
   155ce:	e4b2                	sd	a2,72(sp)
   155d0:	01c686bb          	addw	a3,a3,t3
   155d4:	ec36                	sd	a3,24(sp)
   155d6:	4481                	li	s1,0
   155d8:	b241                	j	14f58 <__gdtoa+0x622>
   155da:	65a2                	ld	a1,8(sp)
   155dc:	8626                	mv	a2,s1
   155de:	8552                	mv	a0,s4
   155e0:	f1ca                	sd	s2,224(sp)
   155e2:	ecba                	sd	a4,88(sp)
   155e4:	e0fa                	sd	t5,64(sp)
   155e6:	fc3e                	sd	a5,56(sp)
   155e8:	f876                	sd	t4,48(sp)
   155ea:	f446                	sd	a7,40(sp)
   155ec:	f072                	sd	t3,32(sp)
   155ee:	553000ef          	jal	16340 <__pow5mult>
   155f2:	e42a                	sd	a0,8(sp)
   155f4:	d8050763          	beqz	a0,14b82 <__gdtoa+0x24c>
   155f8:	85aa                	mv	a1,a0
   155fa:	8622                	mv	a2,s0
   155fc:	8552                	mv	a0,s4
   155fe:	377000ef          	jal	16174 <__multiply>
   15602:	d8050063          	beqz	a0,14b82 <__gdtoa+0x24c>
   15606:	85a2                	mv	a1,s0
   15608:	fcaa                	sd	a0,120(sp)
   1560a:	8552                	mv	a0,s4
   1560c:	7e6000ef          	jal	15df2 <_Bfree>
   15610:	67a6                	ld	a5,72(sp)
   15612:	7466                	ld	s0,120(sp)
   15614:	7e02                	ld	t3,32(sp)
   15616:	9f85                	subw	a5,a5,s1
   15618:	e4be                	sd	a5,72(sp)
   1561a:	86be                	mv	a3,a5
   1561c:	78a2                	ld	a7,40(sp)
   1561e:	7ec2                	ld	t4,48(sp)
   15620:	77e2                	ld	a5,56(sp)
   15622:	6f06                	ld	t5,64(sp)
   15624:	6766                	ld	a4,88(sp)
   15626:	790e                	ld	s2,224(sp)
   15628:	9a0688e3          	beqz	a3,14fd8 <__gdtoa+0x6a2>
   1562c:	b251                	j	14fb0 <__gdtoa+0x67a>
   1562e:	f2030753          	fmv.d.x	fa4,t1
   15632:	863a                	mv	a2,a4
   15634:	12e675d3          	fmul.d	fa1,fa2,fa4
   15638:	4805                	li	a6,1
   1563a:	1c81b707          	fld	fa4,456(gp) # 1bde0 <__SDATA_BEGIN__+0x48>
   1563e:	a021                	j	15646 <__gdtoa+0xd10>
   15640:	12e7f7d3          	fmul.d	fa5,fa5,fa4
   15644:	2805                	addiw	a6,a6,1
   15646:	c742                	sw	a6,140(sp)
   15648:	c2079853          	fcvt.w.d	a6,fa5,rtz
   1564c:	0605                	addi	a2,a2,1
   1564e:	0308069b          	addiw	a3,a6,48
   15652:	0ff6f693          	zext.b	a3,a3
   15656:	00080663          	beqz	a6,15662 <__gdtoa+0xd2c>
   1565a:	d2080653          	fcvt.d.w	fa2,a6
   1565e:	0ac7f7d3          	fsub.d	fa5,fa5,fa2
   15662:	fed60fa3          	sb	a3,-1(a2)
   15666:	483a                	lw	a6,140(sp)
   15668:	fdd81ce3          	bne	a6,t4,15640 <__gdtoa+0xd0a>
   1566c:	1e01b707          	fld	fa4,480(gp) # 1bdf8 <__SDATA_BEGIN__+0x60>
   15670:	02e5f653          	fadd.d	fa2,fa1,fa4
   15674:	a2f61853          	flt.d	a6,fa2,fa5
   15678:	f0081163          	bnez	a6,14d7a <__gdtoa+0x444>
   1567c:	0ab77753          	fsub.d	fa4,fa4,fa1
   15680:	a2e796d3          	flt.d	a3,fa5,fa4
   15684:	24069a63          	bnez	a3,158d8 <__gdtoa+0xfa2>
   15688:	4e81                	li	t4,0
   1568a:	b80fc4e3          	bltz	t6,15212 <__gdtoa+0x8dc>
   1568e:	2118                	fld	fa4,0(a0)
   15690:	4e81                	li	t4,0
   15692:	00170293          	addi	t0,a4,1
   15696:	bec9                	j	15268 <__gdtoa+0x932>
   15698:	00168613          	addi	a2,a3,1
   1569c:	03900593          	li	a1,57
   156a0:	6e22                	ld	t3,8(sp)
   156a2:	87b2                	mv	a5,a2
   156a4:	e45a                	sd	s6,8(sp)
   156a6:	00b68023          	sb	a1,0(a3)
   156aa:	03900593          	li	a1,57
   156ae:	a019                	j	156b4 <__gdtoa+0xd7e>
   156b0:	18f70363          	beq	a4,a5,15836 <__gdtoa+0xf00>
   156b4:	fff7c683          	lbu	a3,-1(a5)
   156b8:	863e                	mv	a2,a5
   156ba:	17fd                	addi	a5,a5,-1
   156bc:	feb68ae3          	beq	a3,a1,156b0 <__gdtoa+0xd7a>
   156c0:	2685                	addiw	a3,a3,1
   156c2:	00d78023          	sb	a3,0(a5)
   156c6:	02000b93          	li	s7,32
   156ca:	b4c1                	j	1518a <__gdtoa+0x854>
   156cc:	87a6                	mv	a5,s1
   156ce:	ba75                	j	1508a <__gdtoa+0x754>
   156d0:	65a2                	ld	a1,8(sp)
   156d2:	8552                	mv	a0,s4
   156d4:	f83a                	sd	a4,48(sp)
   156d6:	f476                	sd	t4,40(sp)
   156d8:	f042                	sd	a6,32(sp)
   156da:	ec46                	sd	a7,24(sp)
   156dc:	e872                	sd	t3,16(sp)
   156de:	54b000ef          	jal	16428 <__lshift>
   156e2:	e42a                	sd	a0,8(sp)
   156e4:	6e42                	ld	t3,16(sp)
   156e6:	68e2                	ld	a7,24(sp)
   156e8:	7802                	ld	a6,32(sp)
   156ea:	7ea2                	ld	t4,40(sp)
   156ec:	7742                	ld	a4,48(sp)
   156ee:	960516e3          	bnez	a0,1505a <__gdtoa+0x724>
   156f2:	4701                	li	a4,0
   156f4:	b18d                	j	15356 <__gdtoa+0xa20>
   156f6:	03100793          	li	a5,49
   156fa:	00170613          	addi	a2,a4,1
   156fe:	00f70023          	sb	a5,0(a4)
   15702:	4581                	li	a1,0
   15704:	8552                	mv	a0,s4
   15706:	e83a                	sd	a4,16(sp)
   15708:	e432                	sd	a2,8(sp)
   1570a:	6e8000ef          	jal	15df2 <_Bfree>
   1570e:	6622                	ld	a2,8(sp)
   15710:	6742                	ld	a4,16(sp)
   15712:	4809                	li	a6,2
   15714:	02000b93          	li	s7,32
   15718:	e88ff06f          	j	14da0 <__gdtoa+0x46a>
   1571c:	2585                	addiw	a1,a1,1
   1571e:	03100693          	li	a3,49
   15722:	e72ff06f          	j	14d94 <__gdtoa+0x45e>
   15726:	02f7f7d3          	fadd.d	fa5,fa5,fa5
   1572a:	fff64683          	lbu	a3,-1(a2)
   1572e:	a2f715d3          	flt.d	a1,fa4,fa5
   15732:	e9d5                	bnez	a1,157e6 <__gdtoa+0xeb0>
   15734:	a2e7a5d3          	feq.d	a1,fa5,fa4
   15738:	c199                	beqz	a1,1573e <__gdtoa+0xe08>
   1573a:	8b85                	andi	a5,a5,1
   1573c:	e7cd                	bnez	a5,157e6 <__gdtoa+0xeb0>
   1573e:	87b2                	mv	a5,a2
   15740:	85c6                	mv	a1,a7
   15742:	4bc1                	li	s7,16
   15744:	03000513          	li	a0,48
   15748:	fff7c683          	lbu	a3,-1(a5)
   1574c:	863e                	mv	a2,a5
   1574e:	17fd                	addi	a5,a5,-1
   15750:	fea68ce3          	beq	a3,a0,15748 <__gdtoa+0xe12>
   15754:	0015881b          	addiw	a6,a1,1
   15758:	e48ff06f          	j	14da0 <__gdtoa+0x46a>
   1575c:	008b2583          	lw	a1,8(s6)
   15760:	8552                	mv	a0,s4
   15762:	fc3a                	sd	a4,56(sp)
   15764:	f876                	sd	t4,48(sp)
   15766:	f442                	sd	a6,40(sp)
   15768:	f046                	sd	a7,32(sp)
   1576a:	ec72                	sd	t3,24(sp)
   1576c:	616000ef          	jal	15d82 <_Balloc>
   15770:	87aa                	mv	a5,a0
   15772:	be0501e3          	beqz	a0,15354 <__gdtoa+0xa1e>
   15776:	014b2603          	lw	a2,20(s6)
   1577a:	010b0593          	addi	a1,s6,16
   1577e:	0541                	addi	a0,a0,16
   15780:	0609                	addi	a2,a2,2
   15782:	060a                	slli	a2,a2,0x2
   15784:	e83e                	sd	a5,16(sp)
   15786:	bedfe0ef          	jal	14372 <memcpy>
   1578a:	65c2                	ld	a1,16(sp)
   1578c:	8552                	mv	a0,s4
   1578e:	4605                	li	a2,1
   15790:	499000ef          	jal	16428 <__lshift>
   15794:	6e62                	ld	t3,24(sp)
   15796:	7882                	ld	a7,32(sp)
   15798:	7822                	ld	a6,40(sp)
   1579a:	7ec2                	ld	t4,48(sp)
   1579c:	7762                	ld	a4,56(sp)
   1579e:	8b2a                	mv	s6,a0
   157a0:	8c0511e3          	bnez	a0,15062 <__gdtoa+0x72c>
   157a4:	4701                	li	a4,0
   157a6:	be45                	j	15356 <__gdtoa+0xa20>
   157a8:	7ec6                	ld	t4,112(sp)
   157aa:	1fd05763          	blez	t4,15998 <__gdtoa+0x1062>
   157ae:	1c81b787          	fld	fa5,456(gp) # 1bde0 <__SDATA_BEGIN__+0x48>
   157b2:	1d01b707          	fld	fa4,464(gp) # 1bde8 <__SDATA_BEGIN__+0x50>
   157b6:	12f6f7d3          	fmul.d	fa5,fa3,fa5
   157ba:	a43a                	fsd	fa4,8(sp)
   157bc:	2622                	fld	fa2,8(sp)
   157be:	1c01b707          	fld	fa4,448(gp) # 1bdd8 <__SDATA_BEGIN__+0x40>
   157c2:	fcc00537          	lui	a0,0xfcc00
   157c6:	55fd                	li	a1,-1
   157c8:	72c7f743          	fmadd.d	fa4,fa5,fa2,fa4
   157cc:	e2070653          	fmv.x.d	a2,fa4
   157d0:	02061313          	slli	t1,a2,0x20
   157d4:	9201                	srli	a2,a2,0x20
   157d6:	9e29                	addw	a2,a2,a0
   157d8:	02035313          	srli	t1,t1,0x20
   157dc:	1602                	slli	a2,a2,0x20
   157de:	00c36333          	or	t1,t1,a2
   157e2:	d06ff06f          	j	14ce8 <__gdtoa+0x3b2>
   157e6:	85c6                	mv	a1,a7
   157e8:	d92ff06f          	j	14d7a <__gdtoa+0x444>
   157ec:	85a2                	mv	a1,s0
   157ee:	4605                	li	a2,1
   157f0:	8552                	mv	a0,s4
   157f2:	fc3a                	sd	a4,56(sp)
   157f4:	f83e                	sd	a5,48(sp)
   157f6:	e842                	sd	a6,16(sp)
   157f8:	f472                	sd	t3,40(sp)
   157fa:	f046                	sd	a7,32(sp)
   157fc:	ec1a                	sd	t1,24(sp)
   157fe:	42b000ef          	jal	16428 <__lshift>
   15802:	842a                	mv	s0,a0
   15804:	b6050f63          	beqz	a0,14b82 <__gdtoa+0x24c>
   15808:	65c2                	ld	a1,16(sp)
   1580a:	52b000ef          	jal	16534 <__mcmp>
   1580e:	6842                	ld	a6,16(sp)
   15810:	7882                	ld	a7,32(sp)
   15812:	7e22                	ld	t3,40(sp)
   15814:	77c2                	ld	a5,48(sp)
   15816:	7762                	ld	a4,56(sp)
   15818:	e8a049e3          	bgtz	a0,156aa <__gdtoa+0xd74>
   1581c:	e511                	bnez	a0,15828 <__gdtoa+0xef2>
   1581e:	6362                	ld	t1,24(sp)
   15820:	00137313          	andi	t1,t1,1
   15824:	e80313e3          	bnez	t1,156aa <__gdtoa+0xd74>
   15828:	4850                	lw	a2,20(s0)
   1582a:	4685                	li	a3,1
   1582c:	4bc1                	li	s7,16
   1582e:	cec6c7e3          	blt	a3,a2,1551c <__gdtoa+0xbe6>
   15832:	4c14                	lw	a3,24(s0)
   15834:	b1c5                	j	15514 <__gdtoa+0xbde>
   15836:	03100793          	li	a5,49
   1583a:	2885                	addiw	a7,a7,1
   1583c:	00f70023          	sb	a5,0(a4)
   15840:	02000b93          	li	s7,32
   15844:	b299                	j	1518a <__gdtoa+0x854>
   15846:	f2000753          	fmv.d.x	fa4,zero
   1584a:	0015881b          	addiw	a6,a1,1
   1584e:	a2e7a7d3          	feq.d	a5,fa5,fa4
   15852:	0017b793          	seqz	a5,a5
   15856:	00479b9b          	slliw	s7,a5,0x4
   1585a:	d46ff06f          	j	14da0 <__gdtoa+0x46a>
   1585e:	7ee2                	ld	t4,56(sp)
   15860:	68a6                	ld	a7,72(sp)
   15862:	7802                	ld	a6,32(sp)
   15864:	6746                	ld	a4,80(sp)
   15866:	86ea                	mv	a3,s10
   15868:	0a0e8c63          	beqz	t4,15920 <__gdtoa+0xfea>
   1586c:	484c                	lw	a1,20(s0)
   1586e:	4605                	li	a2,1
   15870:	16b65c63          	bge	a2,a1,159e8 <__gdtoa+0x10b2>
   15874:	4789                	li	a5,2
   15876:	18fe8063          	beq	t4,a5,159f6 <__gdtoa+0x10c0>
   1587a:	8aa2                	mv	s5,s0
   1587c:	8c46                	mv	s8,a7
   1587e:	8bc2                	mv	s7,a6
   15880:	8436                	mv	s0,a3
   15882:	8d3a                	mv	s10,a4
   15884:	a821                	j	1589c <__gdtoa+0xf66>
   15886:	57e000ef          	jal	15e04 <__multadd>
   1588a:	85de                	mv	a1,s7
   1588c:	8aaa                	mv	s5,a0
   1588e:	0405                	addi	s0,s0,1
   15890:	ae050963          	beqz	a0,14b82 <__gdtoa+0x24c>
   15894:	290000ef          	jal	15b24 <__quorem_D2A>
   15898:	0305031b          	addiw	t1,a0,48 # fffffffffcc00030 <__BSS_END__+0xfffffffffcbe3c18>
   1589c:	85da                	mv	a1,s6
   1589e:	855e                	mv	a0,s7
   158a0:	e81a                	sd	t1,16(sp)
   158a2:	493000ef          	jal	16534 <__mcmp>
   158a6:	6342                	ld	t1,16(sp)
   158a8:	4681                	li	a3,0
   158aa:	4629                	li	a2,10
   158ac:	14a05e63          	blez	a0,15a08 <__gdtoa+0x10d2>
   158b0:	85da                	mv	a1,s6
   158b2:	00640023          	sb	t1,0(s0)
   158b6:	8552                	mv	a0,s4
   158b8:	54c000ef          	jal	15e04 <__multadd>
   158bc:	87aa                	mv	a5,a0
   158be:	84da                	mv	s1,s6
   158c0:	4681                	li	a3,0
   158c2:	8b2a                	mv	s6,a0
   158c4:	4629                	li	a2,10
   158c6:	85d6                	mv	a1,s5
   158c8:	8552                	mv	a0,s4
   158ca:	aa078c63          	beqz	a5,14b82 <__gdtoa+0x24c>
   158ce:	67a2                	ld	a5,8(sp)
   158d0:	fa979be3          	bne	a5,s1,15886 <__gdtoa+0xf50>
   158d4:	e45a                	sd	s6,8(sp)
   158d6:	bf45                	j	15886 <__gdtoa+0xf50>
   158d8:	f2000753          	fmv.d.x	fa4,zero
   158dc:	87b2                	mv	a5,a2
   158de:	a2e7a6d3          	feq.d	a3,fa5,fa4
   158e2:	0016b693          	seqz	a3,a3
   158e6:	00469b9b          	slliw	s7,a3,0x4
   158ea:	bda9                	j	15744 <__gdtoa+0xe0e>
   158ec:	6e22                	ld	t3,8(sp)
   158ee:	68a6                	ld	a7,72(sp)
   158f0:	7802                	ld	a6,32(sp)
   158f2:	7ee2                	ld	t4,56(sp)
   158f4:	6746                	ld	a4,80(sp)
   158f6:	e45a                	sd	s6,8(sp)
   158f8:	b111                	j	154fc <__gdtoa+0xbc6>
   158fa:	863e                	mv	a2,a5
   158fc:	03900793          	li	a5,57
   15900:	68a6                	ld	a7,72(sp)
   15902:	7802                	ld	a6,32(sp)
   15904:	6746                	ld	a4,80(sp)
   15906:	86ea                	mv	a3,s10
   15908:	d8fd8ae3          	beq	s11,a5,1569c <__gdtoa+0xd66>
   1590c:	001d879b          	addiw	a5,s11,1
   15910:	6e22                	ld	t3,8(sp)
   15912:	00fd0023          	sb	a5,0(s10)
   15916:	e45a                	sd	s6,8(sp)
   15918:	02000b93          	li	s7,32
   1591c:	86fff06f          	j	1518a <__gdtoa+0x854>
   15920:	04f05063          	blez	a5,15960 <__gdtoa+0x102a>
   15924:	85a2                	mv	a1,s0
   15926:	4605                	li	a2,1
   15928:	8552                	mv	a0,s4
   1592a:	f83a                	sd	a4,48(sp)
   1592c:	f436                	sd	a3,40(sp)
   1592e:	e842                	sd	a6,16(sp)
   15930:	f046                	sd	a7,32(sp)
   15932:	ec1a                	sd	t1,24(sp)
   15934:	2f5000ef          	jal	16428 <__lshift>
   15938:	842a                	mv	s0,a0
   1593a:	a4050463          	beqz	a0,14b82 <__gdtoa+0x24c>
   1593e:	65c2                	ld	a1,16(sp)
   15940:	3f5000ef          	jal	16534 <__mcmp>
   15944:	6842                	ld	a6,16(sp)
   15946:	7882                	ld	a7,32(sp)
   15948:	76a2                	ld	a3,40(sp)
   1594a:	7742                	ld	a4,48(sp)
   1594c:	0aa05863          	blez	a0,159fc <__gdtoa+0x10c6>
   15950:	03900793          	li	a5,57
   15954:	d4fd82e3          	beq	s11,a5,15698 <__gdtoa+0xd62>
   15958:	0319031b          	addiw	t1,s2,49
   1595c:	02000e93          	li	t4,32
   15960:	4850                	lw	a2,20(s0)
   15962:	4785                	li	a5,1
   15964:	4bc1                	li	s7,16
   15966:	80c7cce3          	blt	a5,a2,1517e <__gdtoa+0x848>
   1596a:	4c1c                	lw	a5,24(s0)
   1596c:	800799e3          	bnez	a5,1517e <__gdtoa+0x848>
   15970:	8bf6                	mv	s7,t4
   15972:	80dff06f          	j	1517e <__gdtoa+0x848>
   15976:	65a6                	ld	a1,72(sp)
   15978:	fffe069b          	addiw	a3,t3,-1
   1597c:	8636                	mv	a2,a3
   1597e:	c2d5cee3          	blt	a1,a3,155ba <__gdtoa+0xc84>
   15982:	40d584bb          	subw	s1,a1,a3
   15986:	66c2                	ld	a3,16(sp)
   15988:	01ee0f3b          	addw	t5,t3,t5
   1598c:	c772                	sw	t3,140(sp)
   1598e:	01c686bb          	addw	a3,a3,t3
   15992:	ec36                	sd	a3,24(sp)
   15994:	dc4ff06f          	j	14f58 <__gdtoa+0x622>
   15998:	d60fc863          	bltz	t6,14f08 <__gdtoa+0x5d2>
   1599c:	6569                	lui	a0,0x1a
   1599e:	df850513          	addi	a0,a0,-520 # 19df8 <__mprec_tens>
   159a2:	00170293          	addi	t0,a4,1
   159a6:	b86d                	j	15260 <__gdtoa+0x92a>
   159a8:	65a2                	ld	a1,8(sp)
   159aa:	4681                	li	a3,0
   159ac:	4629                	li	a2,10
   159ae:	8552                	mv	a0,s4
   159b0:	f046                	sd	a7,32(sp)
   159b2:	452000ef          	jal	15e04 <__multadd>
   159b6:	e42a                	sd	a0,8(sp)
   159b8:	98050ee3          	beqz	a0,15354 <__gdtoa+0xa1e>
   159bc:	76c6                	ld	a3,112(sp)
   159be:	67e2                	ld	a5,24(sp)
   159c0:	7882                	ld	a7,32(sp)
   159c2:	7822                	ld	a6,40(sp)
   159c4:	7ec2                	ld	t4,48(sp)
   159c6:	7762                	ld	a4,56(sp)
   159c8:	7e46                	ld	t3,112(sp)
   159ca:	e8d04363          	bgtz	a3,15050 <__gdtoa+0x71a>
   159ce:	4689                	li	a3,2
   159d0:	e956d063          	bge	a3,s5,15050 <__gdtoa+0x71a>
   159d4:	beb1                	j	15530 <__gdtoa+0xbfa>
   159d6:	66c2                	ld	a3,16(sp)
   159d8:	c772                	sw	t3,140(sp)
   159da:	01ee0f3b          	addw	t5,t3,t5
   159de:	01c686bb          	addw	a3,a3,t3
   159e2:	ec36                	sd	a3,24(sp)
   159e4:	d74ff06f          	j	14f58 <__gdtoa+0x622>
   159e8:	4c10                	lw	a2,24(s0)
   159ea:	e80615e3          	bnez	a2,15874 <__gdtoa+0xf3e>
   159ee:	f2f04be3          	bgtz	a5,15924 <__gdtoa+0xfee>
   159f2:	f8cff06f          	j	1517e <__gdtoa+0x848>
   159f6:	4bc1                	li	s7,16
   159f8:	f86ff06f          	j	1517e <__gdtoa+0x848>
   159fc:	6362                	ld	t1,24(sp)
   159fe:	fd39                	bnez	a0,1595c <__gdtoa+0x1026>
   15a00:	001df793          	andi	a5,s11,1
   15a04:	f7b1                	bnez	a5,15950 <__gdtoa+0x101a>
   15a06:	bf99                	j	1595c <__gdtoa+0x1026>
   15a08:	03900793          	li	a5,57
   15a0c:	86a2                	mv	a3,s0
   15a0e:	88e2                	mv	a7,s8
   15a10:	885e                	mv	a6,s7
   15a12:	8456                	mv	s0,s5
   15a14:	876a                	mv	a4,s10
   15a16:	c8f301e3          	beq	t1,a5,15698 <__gdtoa+0xd62>
   15a1a:	2305                	addiw	t1,t1,1
   15a1c:	02000b93          	li	s7,32
   15a20:	f5eff06f          	j	1517e <__gdtoa+0x848>
   15a24:	790e                	ld	s2,224(sp)
   15a26:	0018881b          	addiw	a6,a7,1
   15a2a:	b76ff06f          	j	14da0 <__gdtoa+0x46a>
   15a2e:	4850                	lw	a2,20(s0)
   15a30:	4785                	li	a5,1
   15a32:	4bc1                	li	s7,16
   15a34:	f4c7c563          	blt	a5,a2,1517e <__gdtoa+0x848>
   15a38:	4c1c                	lw	a5,24(s0)
   15a3a:	00f037b3          	snez	a5,a5
   15a3e:	00479b9b          	slliw	s7,a5,0x4
   15a42:	f3cff06f          	j	1517e <__gdtoa+0x848>

0000000000015a46 <__rv_alloc_D2A.part.0>:
   15a46:	66e9                	lui	a3,0x1a
   15a48:	6569                	lui	a0,0x1a
   15a4a:	1141                	addi	sp,sp,-16
   15a4c:	a3868693          	addi	a3,a3,-1480 # 19a38 <__clzdi2+0xda>
   15a50:	a5050513          	addi	a0,a0,-1456 # 19a50 <__clzdi2+0xf2>
   15a54:	4601                	li	a2,0
   15a56:	03900593          	li	a1,57
   15a5a:	e406                	sd	ra,8(sp)
   15a5c:	005010ef          	jal	17260 <__assert_func>

0000000000015a60 <__rv_alloc_D2A>:
   15a60:	1141                	addi	sp,sp,-16
   15a62:	e022                	sd	s0,0(sp)
   15a64:	e406                	sd	ra,8(sp)
   15a66:	46fd                	li	a3,31
   15a68:	842a                	mv	s0,a0
   15a6a:	4705                	li	a4,1
   15a6c:	4791                	li	a5,4
   15a6e:	02b6f563          	bgeu	a3,a1,15a98 <__rv_alloc_D2A+0x38>
   15a72:	0017979b          	slliw	a5,a5,0x1
   15a76:	01c78693          	addi	a3,a5,28
   15a7a:	863a                	mv	a2,a4
   15a7c:	2705                	addiw	a4,a4,1
   15a7e:	fed5fae3          	bgeu	a1,a3,15a72 <__rv_alloc_D2A+0x12>
   15a82:	85b2                	mv	a1,a2
   15a84:	cc30                	sw	a2,88(s0)
   15a86:	8522                	mv	a0,s0
   15a88:	2fa000ef          	jal	15d82 <_Balloc>
   15a8c:	c911                	beqz	a0,15aa0 <__rv_alloc_D2A+0x40>
   15a8e:	60a2                	ld	ra,8(sp)
   15a90:	e828                	sd	a0,80(s0)
   15a92:	6402                	ld	s0,0(sp)
   15a94:	0141                	addi	sp,sp,16
   15a96:	8082                	ret
   15a98:	04052c23          	sw	zero,88(a0)
   15a9c:	4581                	li	a1,0
   15a9e:	b7e5                	j	15a86 <__rv_alloc_D2A+0x26>
   15aa0:	fa7ff0ef          	jal	15a46 <__rv_alloc_D2A.part.0>

0000000000015aa4 <__nrv_alloc_D2A>:
   15aa4:	7179                	addi	sp,sp,-48
   15aa6:	f022                	sd	s0,32(sp)
   15aa8:	ec26                	sd	s1,24(sp)
   15aaa:	f406                	sd	ra,40(sp)
   15aac:	487d                	li	a6,31
   15aae:	84aa                	mv	s1,a0
   15ab0:	842e                	mv	s0,a1
   15ab2:	4705                	li	a4,1
   15ab4:	4791                	li	a5,4
   15ab6:	04d87863          	bgeu	a6,a3,15b06 <__nrv_alloc_D2A+0x62>
   15aba:	0017979b          	slliw	a5,a5,0x1
   15abe:	01c78513          	addi	a0,a5,28
   15ac2:	85ba                	mv	a1,a4
   15ac4:	2705                	addiw	a4,a4,1
   15ac6:	fea6fae3          	bgeu	a3,a0,15aba <__nrv_alloc_D2A+0x16>
   15aca:	ccac                	sw	a1,88(s1)
   15acc:	8526                	mv	a0,s1
   15ace:	e432                	sd	a2,8(sp)
   15ad0:	2b2000ef          	jal	15d82 <_Balloc>
   15ad4:	6622                	ld	a2,8(sp)
   15ad6:	cd15                	beqz	a0,15b12 <__nrv_alloc_D2A+0x6e>
   15ad8:	e8a8                	sd	a0,80(s1)
   15ada:	00044783          	lbu	a5,0(s0)
   15ade:	00f50023          	sb	a5,0(a0)
   15ae2:	c795                	beqz	a5,15b0e <__nrv_alloc_D2A+0x6a>
   15ae4:	00140593          	addi	a1,s0,1
   15ae8:	87aa                	mv	a5,a0
   15aea:	0005c703          	lbu	a4,0(a1)
   15aee:	0585                	addi	a1,a1,1
   15af0:	0785                	addi	a5,a5,1
   15af2:	00e78023          	sb	a4,0(a5)
   15af6:	fb75                	bnez	a4,15aea <__nrv_alloc_D2A+0x46>
   15af8:	c211                	beqz	a2,15afc <__nrv_alloc_D2A+0x58>
   15afa:	e21c                	sd	a5,0(a2)
   15afc:	70a2                	ld	ra,40(sp)
   15afe:	7402                	ld	s0,32(sp)
   15b00:	64e2                	ld	s1,24(sp)
   15b02:	6145                	addi	sp,sp,48
   15b04:	8082                	ret
   15b06:	04052c23          	sw	zero,88(a0)
   15b0a:	4581                	li	a1,0
   15b0c:	b7c1                	j	15acc <__nrv_alloc_D2A+0x28>
   15b0e:	87aa                	mv	a5,a0
   15b10:	b7e5                	j	15af8 <__nrv_alloc_D2A+0x54>
   15b12:	f35ff0ef          	jal	15a46 <__rv_alloc_D2A.part.0>

0000000000015b16 <__freedtoa>:
   15b16:	4d38                	lw	a4,88(a0)
   15b18:	4785                	li	a5,1
   15b1a:	00e797bb          	sllw	a5,a5,a4
   15b1e:	c5dc                	sw	a5,12(a1)
   15b20:	c598                	sw	a4,8(a1)
   15b22:	acc1                	j	15df2 <_Bfree>

0000000000015b24 <__quorem_D2A>:
   15b24:	0145a803          	lw	a6,20(a1)
   15b28:	495c                	lw	a5,20(a0)
   15b2a:	1707c763          	blt	a5,a6,15c98 <__quorem_D2A+0x174>
   15b2e:	387d                	addiw	a6,a6,-1
   15b30:	00281393          	slli	t2,a6,0x2
   15b34:	01858613          	addi	a2,a1,24
   15b38:	007608b3          	add	a7,a2,t2
   15b3c:	01850313          	addi	t1,a0,24
   15b40:	0008a783          	lw	a5,0(a7)
   15b44:	939a                	add	t2,t2,t1
   15b46:	0003a703          	lw	a4,0(t2)
   15b4a:	2785                	addiw	a5,a5,1
   15b4c:	715d                	addi	sp,sp,-80
   15b4e:	02f752bb          	divuw	t0,a4,a5
   15b52:	e486                	sd	ra,72(sp)
   15b54:	e0a2                	sd	s0,64(sp)
   15b56:	8e16                	mv	t3,t0
   15b58:	0af76063          	bltu	a4,a5,15bf8 <__quorem_D2A+0xd4>
   15b5c:	fc26                	sd	s1,56(sp)
   15b5e:	8fb2                	mv	t6,a2
   15b60:	8f1a                	mv	t5,t1
   15b62:	4481                	li	s1,0
   15b64:	4401                	li	s0,0
   15b66:	000fa703          	lw	a4,0(t6)
   15b6a:	000f2683          	lw	a3,0(t5)
   15b6e:	0f11                	addi	t5,t5,4
   15b70:	03071793          	slli	a5,a4,0x30
   15b74:	93c1                	srli	a5,a5,0x30
   15b76:	025787bb          	mulw	a5,a5,t0
   15b7a:	0107571b          	srliw	a4,a4,0x10
   15b7e:	0f91                	addi	t6,t6,4
   15b80:	02570ebb          	mulw	t4,a4,t0
   15b84:	03069713          	slli	a4,a3,0x30
   15b88:	9341                	srli	a4,a4,0x30
   15b8a:	9fa5                	addw	a5,a5,s1
   15b8c:	03079493          	slli	s1,a5,0x30
   15b90:	90c1                	srli	s1,s1,0x30
   15b92:	9f05                	subw	a4,a4,s1
   15b94:	0107d79b          	srliw	a5,a5,0x10
   15b98:	9f01                	subw	a4,a4,s0
   15b9a:	02f71493          	slli	s1,a4,0x2f
   15b9e:	01d787bb          	addw	a5,a5,t4
   15ba2:	03079413          	slli	s0,a5,0x30
   15ba6:	9041                	srli	s0,s0,0x30
   15ba8:	03f4de93          	srli	t4,s1,0x3f
   15bac:	9ea2                	add	t4,t4,s0
   15bae:	0106d69b          	srliw	a3,a3,0x10
   15bb2:	41d686bb          	subw	a3,a3,t4
   15bb6:	1742                	slli	a4,a4,0x30
   15bb8:	01069e9b          	slliw	t4,a3,0x10
   15bbc:	9341                	srli	a4,a4,0x30
   15bbe:	00eee733          	or	a4,t4,a4
   15bc2:	0106d69b          	srliw	a3,a3,0x10
   15bc6:	feef2e23          	sw	a4,-4(t5)
   15bca:	0107d49b          	srliw	s1,a5,0x10
   15bce:	0016f413          	andi	s0,a3,1
   15bd2:	f9f8fae3          	bgeu	a7,t6,15b66 <__quorem_D2A+0x42>
   15bd6:	0003a783          	lw	a5,0(t2)
   15bda:	e3e9                	bnez	a5,15c9c <__quorem_D2A+0x178>
   15bdc:	13f1                	addi	t2,t2,-4
   15bde:	00736663          	bltu	t1,t2,15bea <__quorem_D2A+0xc6>
   15be2:	a801                	j	15bf2 <__quorem_D2A+0xce>
   15be4:	387d                	addiw	a6,a6,-1
   15be6:	00737663          	bgeu	t1,t2,15bf2 <__quorem_D2A+0xce>
   15bea:	0003a783          	lw	a5,0(t2)
   15bee:	13f1                	addi	t2,t2,-4
   15bf0:	dbf5                	beqz	a5,15be4 <__quorem_D2A+0xc0>
   15bf2:	74e2                	ld	s1,56(sp)
   15bf4:	01052a23          	sw	a6,20(a0)
   15bf8:	e072                	sd	t3,0(sp)
   15bfa:	f416                	sd	t0,40(sp)
   15bfc:	f01a                	sd	t1,32(sp)
   15bfe:	ec46                	sd	a7,24(sp)
   15c00:	e832                	sd	a2,16(sp)
   15c02:	e442                	sd	a6,8(sp)
   15c04:	842a                	mv	s0,a0
   15c06:	12f000ef          	jal	16534 <__mcmp>
   15c0a:	6e02                	ld	t3,0(sp)
   15c0c:	08054163          	bltz	a0,15c8e <__quorem_D2A+0x16a>
   15c10:	72a2                	ld	t0,40(sp)
   15c12:	7302                	ld	t1,32(sp)
   15c14:	68e2                	ld	a7,24(sp)
   15c16:	6642                	ld	a2,16(sp)
   15c18:	6822                	ld	a6,8(sp)
   15c1a:	00128e1b          	addiw	t3,t0,1
   15c1e:	859a                	mv	a1,t1
   15c20:	4501                	li	a0,0
   15c22:	419c                	lw	a5,0(a1)
   15c24:	4214                	lw	a3,0(a2)
   15c26:	0591                	addi	a1,a1,4
   15c28:	03079713          	slli	a4,a5,0x30
   15c2c:	03069e93          	slli	t4,a3,0x30
   15c30:	030ede93          	srli	t4,t4,0x30
   15c34:	9341                	srli	a4,a4,0x30
   15c36:	41d7073b          	subw	a4,a4,t4
   15c3a:	9f09                	subw	a4,a4,a0
   15c3c:	02f71e93          	slli	t4,a4,0x2f
   15c40:	03fed513          	srli	a0,t4,0x3f
   15c44:	0106d69b          	srliw	a3,a3,0x10
   15c48:	96aa                	add	a3,a3,a0
   15c4a:	0107d79b          	srliw	a5,a5,0x10
   15c4e:	9f95                	subw	a5,a5,a3
   15c50:	1742                	slli	a4,a4,0x30
   15c52:	0107969b          	slliw	a3,a5,0x10
   15c56:	9341                	srli	a4,a4,0x30
   15c58:	8f55                	or	a4,a4,a3
   15c5a:	0611                	addi	a2,a2,4
   15c5c:	0107d79b          	srliw	a5,a5,0x10
   15c60:	fee5ae23          	sw	a4,-4(a1)
   15c64:	0017f513          	andi	a0,a5,1
   15c68:	fac8fde3          	bgeu	a7,a2,15c22 <__quorem_D2A+0xfe>
   15c6c:	00281793          	slli	a5,a6,0x2
   15c70:	979a                	add	a5,a5,t1
   15c72:	4398                	lw	a4,0(a5)
   15c74:	ef09                	bnez	a4,15c8e <__quorem_D2A+0x16a>
   15c76:	17f1                	addi	a5,a5,-4
   15c78:	00f36663          	bltu	t1,a5,15c84 <__quorem_D2A+0x160>
   15c7c:	a039                	j	15c8a <__quorem_D2A+0x166>
   15c7e:	387d                	addiw	a6,a6,-1
   15c80:	00f37563          	bgeu	t1,a5,15c8a <__quorem_D2A+0x166>
   15c84:	4398                	lw	a4,0(a5)
   15c86:	17f1                	addi	a5,a5,-4
   15c88:	db7d                	beqz	a4,15c7e <__quorem_D2A+0x15a>
   15c8a:	01042a23          	sw	a6,20(s0)
   15c8e:	60a6                	ld	ra,72(sp)
   15c90:	6406                	ld	s0,64(sp)
   15c92:	8572                	mv	a0,t3
   15c94:	6161                	addi	sp,sp,80
   15c96:	8082                	ret
   15c98:	4501                	li	a0,0
   15c9a:	8082                	ret
   15c9c:	74e2                	ld	s1,56(sp)
   15c9e:	bfa9                	j	15bf8 <__quorem_D2A+0xd4>

0000000000015ca0 <__rshift_D2A>:
   15ca0:	4954                	lw	a3,20(a0)
   15ca2:	4055d31b          	sraiw	t1,a1,0x5
   15ca6:	00d34763          	blt	t1,a3,15cb4 <__rshift_D2A+0x14>
   15caa:	00052a23          	sw	zero,20(a0)
   15cae:	00052c23          	sw	zero,24(a0)
   15cb2:	8082                	ret
   15cb4:	01850e13          	addi	t3,a0,24
   15cb8:	00269813          	slli	a6,a3,0x2
   15cbc:	00231793          	slli	a5,t1,0x2
   15cc0:	89fd                	andi	a1,a1,31
   15cc2:	9872                	add	a6,a6,t3
   15cc4:	97f2                	add	a5,a5,t3
   15cc6:	c5a1                	beqz	a1,15d0e <__rshift_D2A+0x6e>
   15cc8:	4390                	lw	a2,0(a5)
   15cca:	0791                	addi	a5,a5,4
   15ccc:	00b6563b          	srlw	a2,a2,a1
   15cd0:	0707f463          	bgeu	a5,a6,15d38 <__rshift_D2A+0x98>
   15cd4:	02000e93          	li	t4,32
   15cd8:	40be8ebb          	subw	t4,t4,a1
   15cdc:	88f2                	mv	a7,t3
   15cde:	4398                	lw	a4,0(a5)
   15ce0:	0891                	addi	a7,a7,4
   15ce2:	0791                	addi	a5,a5,4
   15ce4:	01d7173b          	sllw	a4,a4,t4
   15ce8:	8f51                	or	a4,a4,a2
   15cea:	fee8ae23          	sw	a4,-4(a7)
   15cee:	ffc7a603          	lw	a2,-4(a5)
   15cf2:	00b6563b          	srlw	a2,a2,a1
   15cf6:	ff07e4e3          	bltu	a5,a6,15cde <__rshift_D2A+0x3e>
   15cfa:	406687b3          	sub	a5,a3,t1
   15cfe:	078a                	slli	a5,a5,0x2
   15d00:	97f2                	add	a5,a5,t3
   15d02:	fec7ae23          	sw	a2,-4(a5)
   15d06:	17f1                	addi	a5,a5,-4
   15d08:	c20d                	beqz	a2,15d2a <__rshift_D2A+0x8a>
   15d0a:	0791                	addi	a5,a5,4
   15d0c:	a839                	j	15d2a <__rshift_D2A+0x8a>
   15d0e:	8772                	mv	a4,t3
   15d10:	f907fde3          	bgeu	a5,a6,15caa <__rshift_D2A+0xa>
   15d14:	4390                	lw	a2,0(a5)
   15d16:	0791                	addi	a5,a5,4
   15d18:	0711                	addi	a4,a4,4
   15d1a:	fec72e23          	sw	a2,-4(a4)
   15d1e:	ff07ebe3          	bltu	a5,a6,15d14 <__rshift_D2A+0x74>
   15d22:	406687b3          	sub	a5,a3,t1
   15d26:	078a                	slli	a5,a5,0x2
   15d28:	97f2                	add	a5,a5,t3
   15d2a:	41c787b3          	sub	a5,a5,t3
   15d2e:	8789                	srai	a5,a5,0x2
   15d30:	2781                	sext.w	a5,a5
   15d32:	c95c                	sw	a5,20(a0)
   15d34:	dfad                	beqz	a5,15cae <__rshift_D2A+0xe>
   15d36:	8082                	ret
   15d38:	cd10                	sw	a2,24(a0)
   15d3a:	87f2                	mv	a5,t3
   15d3c:	d63d                	beqz	a2,15caa <__rshift_D2A+0xa>
   15d3e:	0791                	addi	a5,a5,4
   15d40:	b7ed                	j	15d2a <__rshift_D2A+0x8a>

0000000000015d42 <__trailz_D2A>:
   15d42:	4954                	lw	a3,20(a0)
   15d44:	0561                	addi	a0,a0,24
   15d46:	4781                	li	a5,0
   15d48:	068a                	slli	a3,a3,0x2
   15d4a:	96aa                	add	a3,a3,a0
   15d4c:	00d56863          	bltu	a0,a3,15d5c <__trailz_D2A+0x1a>
   15d50:	a03d                	j	15d7e <__trailz_D2A+0x3c>
   15d52:	0511                	addi	a0,a0,4
   15d54:	0207879b          	addiw	a5,a5,32
   15d58:	02d57363          	bgeu	a0,a3,15d7e <__trailz_D2A+0x3c>
   15d5c:	4118                	lw	a4,0(a0)
   15d5e:	db75                	beqz	a4,15d52 <__trailz_D2A+0x10>
   15d60:	00d57f63          	bgeu	a0,a3,15d7e <__trailz_D2A+0x3c>
   15d64:	7179                	addi	sp,sp,-48
   15d66:	0868                	addi	a0,sp,28
   15d68:	f406                	sd	ra,40(sp)
   15d6a:	e43e                	sd	a5,8(sp)
   15d6c:	ce3a                	sw	a4,28(sp)
   15d6e:	2d2000ef          	jal	16040 <__lo0bits>
   15d72:	67a2                	ld	a5,8(sp)
   15d74:	70a2                	ld	ra,40(sp)
   15d76:	9fa9                	addw	a5,a5,a0
   15d78:	853e                	mv	a0,a5
   15d7a:	6145                	addi	sp,sp,48
   15d7c:	8082                	ret
   15d7e:	853e                	mv	a0,a5
   15d80:	8082                	ret

0000000000015d82 <_Balloc>:
   15d82:	753c                	ld	a5,104(a0)
   15d84:	1101                	addi	sp,sp,-32
   15d86:	ec06                	sd	ra,24(sp)
   15d88:	86aa                	mv	a3,a0
   15d8a:	882e                	mv	a6,a1
   15d8c:	cf91                	beqz	a5,15da8 <_Balloc+0x26>
   15d8e:	00381713          	slli	a4,a6,0x3
   15d92:	973e                	add	a4,a4,a5
   15d94:	631c                	ld	a5,0(a4)
   15d96:	cb95                	beqz	a5,15dca <_Balloc+0x48>
   15d98:	6394                	ld	a3,0(a5)
   15d9a:	e314                	sd	a3,0(a4)
   15d9c:	0007b823          	sd	zero,16(a5)
   15da0:	60e2                	ld	ra,24(sp)
   15da2:	853e                	mv	a0,a5
   15da4:	6105                	addi	sp,sp,32
   15da6:	8082                	ret
   15da8:	e42e                	sd	a1,8(sp)
   15daa:	04100613          	li	a2,65
   15dae:	45a1                	li	a1,8
   15db0:	e02a                	sd	a0,0(sp)
   15db2:	4f0010ef          	jal	172a2 <_calloc_r>
   15db6:	6682                	ld	a3,0(sp)
   15db8:	6822                	ld	a6,8(sp)
   15dba:	87aa                	mv	a5,a0
   15dbc:	f6a8                	sd	a0,104(a3)
   15dbe:	d16d                	beqz	a0,15da0 <_Balloc+0x1e>
   15dc0:	00381713          	slli	a4,a6,0x3
   15dc4:	973e                	add	a4,a4,a5
   15dc6:	631c                	ld	a5,0(a4)
   15dc8:	fbe1                	bnez	a5,15d98 <_Balloc+0x16>
   15dca:	4705                	li	a4,1
   15dcc:	0107173b          	sllw	a4,a4,a6
   15dd0:	00770613          	addi	a2,a4,7
   15dd4:	8536                	mv	a0,a3
   15dd6:	060a                	slli	a2,a2,0x2
   15dd8:	4585                	li	a1,1
   15dda:	e442                	sd	a6,8(sp)
   15ddc:	e03a                	sd	a4,0(sp)
   15dde:	4c4010ef          	jal	172a2 <_calloc_r>
   15de2:	87aa                	mv	a5,a0
   15de4:	dd55                	beqz	a0,15da0 <_Balloc+0x1e>
   15de6:	6822                	ld	a6,8(sp)
   15de8:	6702                	ld	a4,0(sp)
   15dea:	01052423          	sw	a6,8(a0)
   15dee:	c558                	sw	a4,12(a0)
   15df0:	b775                	j	15d9c <_Balloc+0x1a>

0000000000015df2 <_Bfree>:
   15df2:	c981                	beqz	a1,15e02 <_Bfree+0x10>
   15df4:	4598                	lw	a4,8(a1)
   15df6:	753c                	ld	a5,104(a0)
   15df8:	070e                	slli	a4,a4,0x3
   15dfa:	97ba                	add	a5,a5,a4
   15dfc:	6398                	ld	a4,0(a5)
   15dfe:	e198                	sd	a4,0(a1)
   15e00:	e38c                	sd	a1,0(a5)
   15e02:	8082                	ret

0000000000015e04 <__multadd>:
   15e04:	0145a303          	lw	t1,20(a1)
   15e08:	8e2e                	mv	t3,a1
   15e0a:	8736                	mv	a4,a3
   15e0c:	01858813          	addi	a6,a1,24
   15e10:	4881                	li	a7,0
   15e12:	00082783          	lw	a5,0(a6)
   15e16:	0811                	addi	a6,a6,4
   15e18:	2885                	addiw	a7,a7,1
   15e1a:	03079693          	slli	a3,a5,0x30
   15e1e:	92c1                	srli	a3,a3,0x30
   15e20:	02c686bb          	mulw	a3,a3,a2
   15e24:	0107d79b          	srliw	a5,a5,0x10
   15e28:	02c787bb          	mulw	a5,a5,a2
   15e2c:	9eb9                	addw	a3,a3,a4
   15e2e:	0106d71b          	srliw	a4,a3,0x10
   15e32:	16c2                	slli	a3,a3,0x30
   15e34:	92c1                	srli	a3,a3,0x30
   15e36:	9fb9                	addw	a5,a5,a4
   15e38:	0107971b          	slliw	a4,a5,0x10
   15e3c:	9f35                	addw	a4,a4,a3
   15e3e:	fee82e23          	sw	a4,-4(a6)
   15e42:	0107d71b          	srliw	a4,a5,0x10
   15e46:	fc68c6e3          	blt	a7,t1,15e12 <__multadd+0xe>
   15e4a:	cf09                	beqz	a4,15e64 <__multadd+0x60>
   15e4c:	00ce2783          	lw	a5,12(t3)
   15e50:	00f35c63          	bge	t1,a5,15e68 <__multadd+0x64>
   15e54:	00231693          	slli	a3,t1,0x2
   15e58:	96f2                	add	a3,a3,t3
   15e5a:	ce98                	sw	a4,24(a3)
   15e5c:	0013079b          	addiw	a5,t1,1
   15e60:	00fe2a23          	sw	a5,20(t3)
   15e64:	8572                	mv	a0,t3
   15e66:	8082                	ret
   15e68:	008e2583          	lw	a1,8(t3)
   15e6c:	7179                	addi	sp,sp,-48
   15e6e:	f022                	sd	s0,32(sp)
   15e70:	2585                	addiw	a1,a1,1
   15e72:	e83a                	sd	a4,16(sp)
   15e74:	e41a                	sd	t1,8(sp)
   15e76:	e072                	sd	t3,0(sp)
   15e78:	f406                	sd	ra,40(sp)
   15e7a:	842a                	mv	s0,a0
   15e7c:	f07ff0ef          	jal	15d82 <_Balloc>
   15e80:	6e02                	ld	t3,0(sp)
   15e82:	6322                	ld	t1,8(sp)
   15e84:	6742                	ld	a4,16(sp)
   15e86:	86aa                	mv	a3,a0
   15e88:	c929                	beqz	a0,15eda <__multadd+0xd6>
   15e8a:	014e2603          	lw	a2,20(t3)
   15e8e:	010e0593          	addi	a1,t3,16
   15e92:	0541                	addi	a0,a0,16
   15e94:	0609                	addi	a2,a2,2
   15e96:	060a                	slli	a2,a2,0x2
   15e98:	ec3a                	sd	a4,24(sp)
   15e9a:	e81a                	sd	t1,16(sp)
   15e9c:	e472                	sd	t3,8(sp)
   15e9e:	e036                	sd	a3,0(sp)
   15ea0:	cd2fe0ef          	jal	14372 <memcpy>
   15ea4:	6e22                	ld	t3,8(sp)
   15ea6:	743c                	ld	a5,104(s0)
   15ea8:	6342                	ld	t1,16(sp)
   15eaa:	008e2603          	lw	a2,8(t3)
   15eae:	6762                	ld	a4,24(sp)
   15eb0:	00231693          	slli	a3,t1,0x2
   15eb4:	060e                	slli	a2,a2,0x3
   15eb6:	97b2                	add	a5,a5,a2
   15eb8:	6390                	ld	a2,0(a5)
   15eba:	70a2                	ld	ra,40(sp)
   15ebc:	7402                	ld	s0,32(sp)
   15ebe:	00ce3023          	sd	a2,0(t3)
   15ec2:	01c7b023          	sd	t3,0(a5)
   15ec6:	6e02                	ld	t3,0(sp)
   15ec8:	0013079b          	addiw	a5,t1,1
   15ecc:	96f2                	add	a3,a3,t3
   15ece:	ce98                	sw	a4,24(a3)
   15ed0:	00fe2a23          	sw	a5,20(t3)
   15ed4:	8572                	mv	a0,t3
   15ed6:	6145                	addi	sp,sp,48
   15ed8:	8082                	ret
   15eda:	66e9                	lui	a3,0x1a
   15edc:	6569                	lui	a0,0x1a
   15ede:	a3868693          	addi	a3,a3,-1480 # 19a38 <__clzdi2+0xda>
   15ee2:	a9850513          	addi	a0,a0,-1384 # 19a98 <__clzdi2+0x13a>
   15ee6:	4601                	li	a2,0
   15ee8:	0ba00593          	li	a1,186
   15eec:	374010ef          	jal	17260 <__assert_func>

0000000000015ef0 <__s2b>:
   15ef0:	7139                	addi	sp,sp,-64
   15ef2:	f822                	sd	s0,48(sp)
   15ef4:	f426                	sd	s1,40(sp)
   15ef6:	f04a                	sd	s2,32(sp)
   15ef8:	ec4e                	sd	s3,24(sp)
   15efa:	e852                	sd	s4,16(sp)
   15efc:	fc06                	sd	ra,56(sp)
   15efe:	47a5                	li	a5,9
   15f00:	8a36                	mv	s4,a3
   15f02:	84b2                	mv	s1,a2
   15f04:	89aa                	mv	s3,a0
   15f06:	842e                	mv	s0,a1
   15f08:	893a                	mv	s2,a4
   15f0a:	0ad7d863          	bge	a5,a3,15fba <__s2b+0xca>
   15f0e:	26a1                	addiw	a3,a3,8
   15f10:	1682                	slli	a3,a3,0x20
   15f12:	38e397b7          	lui	a5,0x38e39
   15f16:	e3978793          	addi	a5,a5,-455 # 38e38e39 <__BSS_END__+0x38e1ca21>
   15f1a:	9281                	srli	a3,a3,0x20
   15f1c:	02f686b3          	mul	a3,a3,a5
   15f20:	4581                	li	a1,0
   15f22:	4785                	li	a5,1
   15f24:	9285                	srli	a3,a3,0x21
   15f26:	0017979b          	slliw	a5,a5,0x1
   15f2a:	2585                	addiw	a1,a1,1
   15f2c:	fed7cde3          	blt	a5,a3,15f26 <__s2b+0x36>
   15f30:	854e                	mv	a0,s3
   15f32:	e51ff0ef          	jal	15d82 <_Balloc>
   15f36:	85aa                	mv	a1,a0
   15f38:	c159                	beqz	a0,15fbe <__s2b+0xce>
   15f3a:	4785                	li	a5,1
   15f3c:	c95c                	sw	a5,20(a0)
   15f3e:	01252c23          	sw	s2,24(a0)
   15f42:	47a5                	li	a5,9
   15f44:	0697d863          	bge	a5,s1,15fb4 <__s2b+0xc4>
   15f48:	00f40933          	add	s2,s0,a5
   15f4c:	e456                	sd	s5,8(sp)
   15f4e:	e05a                	sd	s6,0(sp)
   15f50:	8aca                	mv	s5,s2
   15f52:	9426                	add	s0,s0,s1
   15f54:	ff648b1b          	addiw	s6,s1,-10
   15f58:	00094683          	lbu	a3,0(s2)
   15f5c:	4629                	li	a2,10
   15f5e:	854e                	mv	a0,s3
   15f60:	fd06869b          	addiw	a3,a3,-48
   15f64:	0905                	addi	s2,s2,1
   15f66:	e9fff0ef          	jal	15e04 <__multadd>
   15f6a:	85aa                	mv	a1,a0
   15f6c:	fe8916e3          	bne	s2,s0,15f58 <__s2b+0x68>
   15f70:	016a87b3          	add	a5,s5,s6
   15f74:	6aa2                	ld	s5,8(sp)
   15f76:	6b02                	ld	s6,0(sp)
   15f78:	00278413          	addi	s0,a5,2
   15f7c:	0344d363          	bge	s1,s4,15fa2 <__s2b+0xb2>
   15f80:	409a04bb          	subw	s1,s4,s1
   15f84:	1482                	slli	s1,s1,0x20
   15f86:	9081                	srli	s1,s1,0x20
   15f88:	94a2                	add	s1,s1,s0
   15f8a:	00044683          	lbu	a3,0(s0)
   15f8e:	4629                	li	a2,10
   15f90:	854e                	mv	a0,s3
   15f92:	fd06869b          	addiw	a3,a3,-48
   15f96:	0405                	addi	s0,s0,1
   15f98:	e6dff0ef          	jal	15e04 <__multadd>
   15f9c:	85aa                	mv	a1,a0
   15f9e:	fe9416e3          	bne	s0,s1,15f8a <__s2b+0x9a>
   15fa2:	70e2                	ld	ra,56(sp)
   15fa4:	7442                	ld	s0,48(sp)
   15fa6:	74a2                	ld	s1,40(sp)
   15fa8:	7902                	ld	s2,32(sp)
   15faa:	69e2                	ld	s3,24(sp)
   15fac:	6a42                	ld	s4,16(sp)
   15fae:	852e                	mv	a0,a1
   15fb0:	6121                	addi	sp,sp,64
   15fb2:	8082                	ret
   15fb4:	0429                	addi	s0,s0,10
   15fb6:	84be                	mv	s1,a5
   15fb8:	b7d1                	j	15f7c <__s2b+0x8c>
   15fba:	4581                	li	a1,0
   15fbc:	bf95                	j	15f30 <__s2b+0x40>
   15fbe:	66e9                	lui	a3,0x1a
   15fc0:	6569                	lui	a0,0x1a
   15fc2:	a3868693          	addi	a3,a3,-1480 # 19a38 <__clzdi2+0xda>
   15fc6:	a9850513          	addi	a0,a0,-1384 # 19a98 <__clzdi2+0x13a>
   15fca:	4601                	li	a2,0
   15fcc:	0d300593          	li	a1,211
   15fd0:	e456                	sd	s5,8(sp)
   15fd2:	e05a                	sd	s6,0(sp)
   15fd4:	28c010ef          	jal	17260 <__assert_func>

0000000000015fd8 <__hi0bits>:
   15fd8:	87aa                	mv	a5,a0
   15fda:	6741                	lui	a4,0x10
   15fdc:	4501                	li	a0,0
   15fde:	00e7f563          	bgeu	a5,a4,15fe8 <__hi0bits+0x10>
   15fe2:	0107979b          	slliw	a5,a5,0x10
   15fe6:	4541                	li	a0,16
   15fe8:	01000737          	lui	a4,0x1000
   15fec:	00e7f563          	bgeu	a5,a4,15ff6 <__hi0bits+0x1e>
   15ff0:	2521                	addiw	a0,a0,8
   15ff2:	0087979b          	slliw	a5,a5,0x8
   15ff6:	10000737          	lui	a4,0x10000
   15ffa:	00e7ec63          	bltu	a5,a4,16012 <__hi0bits+0x3a>
   15ffe:	40000737          	lui	a4,0x40000
   16002:	02e7f863          	bgeu	a5,a4,16032 <__hi0bits+0x5a>
   16006:	02279713          	slli	a4,a5,0x22
   1600a:	02074963          	bltz	a4,1603c <__hi0bits+0x64>
   1600e:	250d                	addiw	a0,a0,3
   16010:	8082                	ret
   16012:	0047971b          	slliw	a4,a5,0x4
   16016:	400006b7          	lui	a3,0x40000
   1601a:	2511                	addiw	a0,a0,4
   1601c:	00d77c63          	bgeu	a4,a3,16034 <__hi0bits+0x5c>
   16020:	0067979b          	slliw	a5,a5,0x6
   16024:	0007cc63          	bltz	a5,1603c <__hi0bits+0x64>
   16028:	8ff5                	and	a5,a5,a3
   1602a:	f3f5                	bnez	a5,1600e <__hi0bits+0x36>
   1602c:	02000513          	li	a0,32
   16030:	8082                	ret
   16032:	873e                	mv	a4,a5
   16034:	fe074ee3          	bltz	a4,16030 <__hi0bits+0x58>
   16038:	2505                	addiw	a0,a0,1
   1603a:	8082                	ret
   1603c:	2509                	addiw	a0,a0,2
   1603e:	8082                	ret

0000000000016040 <__lo0bits>:
   16040:	411c                	lw	a5,0(a0)
   16042:	0077f713          	andi	a4,a5,7
   16046:	86be                	mv	a3,a5
   16048:	cf11                	beqz	a4,16064 <__lo0bits+0x24>
   1604a:	0017f693          	andi	a3,a5,1
   1604e:	4701                	li	a4,0
   16050:	ea81                	bnez	a3,16060 <__lo0bits+0x20>
   16052:	0027f713          	andi	a4,a5,2
   16056:	cf3d                	beqz	a4,160d4 <__lo0bits+0x94>
   16058:	0017d79b          	srliw	a5,a5,0x1
   1605c:	c11c                	sw	a5,0(a0)
   1605e:	4705                	li	a4,1
   16060:	853a                	mv	a0,a4
   16062:	8082                	ret
   16064:	03079713          	slli	a4,a5,0x30
   16068:	9341                	srli	a4,a4,0x30
   1606a:	eb0d                	bnez	a4,1609c <__lo0bits+0x5c>
   1606c:	0107d79b          	srliw	a5,a5,0x10
   16070:	0ff7f693          	zext.b	a3,a5
   16074:	4741                	li	a4,16
   16076:	e681                	bnez	a3,1607e <__lo0bits+0x3e>
   16078:	4761                	li	a4,24
   1607a:	0087d79b          	srliw	a5,a5,0x8
   1607e:	00f7f693          	andi	a3,a5,15
   16082:	c2a9                	beqz	a3,160c4 <__lo0bits+0x84>
   16084:	0037f693          	andi	a3,a5,3
   16088:	c68d                	beqz	a3,160b2 <__lo0bits+0x72>
   1608a:	0017f693          	andi	a3,a5,1
   1608e:	e681                	bnez	a3,16096 <__lo0bits+0x56>
   16090:	2705                	addiw	a4,a4,1 # 40000001 <__BSS_END__+0x3ffe3be9>
   16092:	0017d79b          	srliw	a5,a5,0x1
   16096:	c11c                	sw	a5,0(a0)
   16098:	853a                	mv	a0,a4
   1609a:	8082                	ret
   1609c:	0ff7f713          	zext.b	a4,a5
   160a0:	c715                	beqz	a4,160cc <__lo0bits+0x8c>
   160a2:	8abd                	andi	a3,a3,15
   160a4:	ee95                	bnez	a3,160e0 <__lo0bits+0xa0>
   160a6:	4711                	li	a4,4
   160a8:	0047d79b          	srliw	a5,a5,0x4
   160ac:	0037f693          	andi	a3,a5,3
   160b0:	fee9                	bnez	a3,1608a <__lo0bits+0x4a>
   160b2:	0027d69b          	srliw	a3,a5,0x2
   160b6:	0016f613          	andi	a2,a3,1
   160ba:	ca05                	beqz	a2,160ea <__lo0bits+0xaa>
   160bc:	87b6                	mv	a5,a3
   160be:	2709                	addiw	a4,a4,2
   160c0:	c11c                	sw	a5,0(a0)
   160c2:	bfd9                	j	16098 <__lo0bits+0x58>
   160c4:	2711                	addiw	a4,a4,4
   160c6:	0047d79b          	srliw	a5,a5,0x4
   160ca:	b7cd                	j	160ac <__lo0bits+0x6c>
   160cc:	4721                	li	a4,8
   160ce:	0087d79b          	srliw	a5,a5,0x8
   160d2:	b775                	j	1607e <__lo0bits+0x3e>
   160d4:	0027d79b          	srliw	a5,a5,0x2
   160d8:	4709                	li	a4,2
   160da:	c11c                	sw	a5,0(a0)
   160dc:	853a                	mv	a0,a4
   160de:	8082                	ret
   160e0:	0037d79b          	srliw	a5,a5,0x3
   160e4:	470d                	li	a4,3
   160e6:	c11c                	sw	a5,0(a0)
   160e8:	bf45                	j	16098 <__lo0bits+0x58>
   160ea:	0037d79b          	srliw	a5,a5,0x3
   160ee:	e781                	bnez	a5,160f6 <__lo0bits+0xb6>
   160f0:	02000713          	li	a4,32
   160f4:	b7b5                	j	16060 <__lo0bits+0x20>
   160f6:	270d                	addiw	a4,a4,3
   160f8:	c11c                	sw	a5,0(a0)
   160fa:	bf79                	j	16098 <__lo0bits+0x58>

00000000000160fc <__i2b>:
   160fc:	753c                	ld	a5,104(a0)
   160fe:	1101                	addi	sp,sp,-32
   16100:	ec06                	sd	ra,24(sp)
   16102:	872a                	mv	a4,a0
   16104:	86ae                	mv	a3,a1
   16106:	cf81                	beqz	a5,1611e <__i2b+0x22>
   16108:	6788                	ld	a0,8(a5)
   1610a:	c129                	beqz	a0,1614c <__i2b+0x50>
   1610c:	6118                	ld	a4,0(a0)
   1610e:	60e2                	ld	ra,24(sp)
   16110:	e798                	sd	a4,8(a5)
   16112:	4785                	li	a5,1
   16114:	1782                	slli	a5,a5,0x20
   16116:	cd14                	sw	a3,24(a0)
   16118:	e91c                	sd	a5,16(a0)
   1611a:	6105                	addi	sp,sp,32
   1611c:	8082                	ret
   1611e:	e42e                	sd	a1,8(sp)
   16120:	04100613          	li	a2,65
   16124:	45a1                	li	a1,8
   16126:	e02a                	sd	a0,0(sp)
   16128:	17a010ef          	jal	172a2 <_calloc_r>
   1612c:	6702                	ld	a4,0(sp)
   1612e:	66a2                	ld	a3,8(sp)
   16130:	87aa                	mv	a5,a0
   16132:	f728                	sd	a0,104(a4)
   16134:	f971                	bnez	a0,16108 <__i2b+0xc>
   16136:	66e9                	lui	a3,0x1a
   16138:	6569                	lui	a0,0x1a
   1613a:	a3868693          	addi	a3,a3,-1480 # 19a38 <__clzdi2+0xda>
   1613e:	a9850513          	addi	a0,a0,-1384 # 19a98 <__clzdi2+0x13a>
   16142:	4601                	li	a2,0
   16144:	14500593          	li	a1,325
   16148:	118010ef          	jal	17260 <__assert_func>
   1614c:	853a                	mv	a0,a4
   1614e:	02400613          	li	a2,36
   16152:	4585                	li	a1,1
   16154:	e036                	sd	a3,0(sp)
   16156:	14c010ef          	jal	172a2 <_calloc_r>
   1615a:	dd71                	beqz	a0,16136 <__i2b+0x3a>
   1615c:	4785                	li	a5,1
   1615e:	1786                	slli	a5,a5,0x21
   16160:	6682                	ld	a3,0(sp)
   16162:	0785                	addi	a5,a5,1
   16164:	60e2                	ld	ra,24(sp)
   16166:	e51c                	sd	a5,8(a0)
   16168:	4785                	li	a5,1
   1616a:	1782                	slli	a5,a5,0x20
   1616c:	cd14                	sw	a3,24(a0)
   1616e:	e91c                	sd	a5,16(a0)
   16170:	6105                	addi	sp,sp,32
   16172:	8082                	ret

0000000000016174 <__multiply>:
   16174:	7139                	addi	sp,sp,-64
   16176:	ec4e                	sd	s3,24(sp)
   16178:	e852                	sd	s4,16(sp)
   1617a:	0145a983          	lw	s3,20(a1)
   1617e:	01462a03          	lw	s4,20(a2)
   16182:	f04a                	sd	s2,32(sp)
   16184:	e456                	sd	s5,8(sp)
   16186:	fc06                	sd	ra,56(sp)
   16188:	f822                	sd	s0,48(sp)
   1618a:	f426                	sd	s1,40(sp)
   1618c:	8aae                	mv	s5,a1
   1618e:	8932                	mv	s2,a2
   16190:	0149c763          	blt	s3,s4,1619e <__multiply+0x2a>
   16194:	8752                	mv	a4,s4
   16196:	892e                	mv	s2,a1
   16198:	8a4e                	mv	s4,s3
   1619a:	8ab2                	mv	s5,a2
   1619c:	89ba                	mv	s3,a4
   1619e:	00c92783          	lw	a5,12(s2)
   161a2:	013a04bb          	addw	s1,s4,s3
   161a6:	00892583          	lw	a1,8(s2)
   161aa:	8426                	mv	s0,s1
   161ac:	0097d363          	bge	a5,s1,161b2 <__multiply+0x3e>
   161b0:	2585                	addiw	a1,a1,1
   161b2:	bd1ff0ef          	jal	15d82 <_Balloc>
   161b6:	16050a63          	beqz	a0,1632a <__multiply+0x1b6>
   161ba:	01850893          	addi	a7,a0,24
   161be:	00249813          	slli	a6,s1,0x2
   161c2:	9846                	add	a6,a6,a7
   161c4:	0108f863          	bgeu	a7,a6,161d4 <__multiply+0x60>
   161c8:	87c6                	mv	a5,a7
   161ca:	0007a023          	sw	zero,0(a5)
   161ce:	0791                	addi	a5,a5,4
   161d0:	ff07ede3          	bltu	a5,a6,161ca <__multiply+0x56>
   161d4:	018a8593          	addi	a1,s5,24
   161d8:	00299313          	slli	t1,s3,0x2
   161dc:	932e                	add	t1,t1,a1
   161de:	1265f363          	bgeu	a1,t1,16304 <__multiply+0x190>
   161e2:	002a1693          	slli	a3,s4,0x2
   161e6:	01890e93          	addi	t4,s2,24
   161ea:	96f6                	add	a3,a3,t4
   161ec:	01990e13          	addi	t3,s2,25
   161f0:	01c6be33          	sltu	t3,a3,t3
   161f4:	41268633          	sub	a2,a3,s2
   161f8:	001e4e13          	xori	t3,t3,1
   161fc:	161d                	addi	a2,a2,-25
   161fe:	a809                	j	16210 <__multiply+0x9c>
   16200:	0102d29b          	srliw	t0,t0,0x10
   16204:	08029863          	bnez	t0,16294 <__multiply+0x120>
   16208:	0591                	addi	a1,a1,4
   1620a:	0891                	addi	a7,a7,4
   1620c:	0e65fc63          	bgeu	a1,t1,16304 <__multiply+0x190>
   16210:	0005a283          	lw	t0,0(a1)
   16214:	03029913          	slli	s2,t0,0x30
   16218:	03095913          	srli	s2,s2,0x30
   1621c:	fe0902e3          	beqz	s2,16200 <__multiply+0x8c>
   16220:	83c6                	mv	t2,a7
   16222:	82f6                	mv	t0,t4
   16224:	4701                	li	a4,0
   16226:	0002af83          	lw	t6,0(t0)
   1622a:	0003af03          	lw	t5,0(t2)
   1622e:	0391                	addi	t2,t2,4
   16230:	030f9793          	slli	a5,t6,0x30
   16234:	93c1                	srli	a5,a5,0x30
   16236:	032787bb          	mulw	a5,a5,s2
   1623a:	010fdf9b          	srliw	t6,t6,0x10
   1623e:	030f1993          	slli	s3,t5,0x30
   16242:	0309d993          	srli	s3,s3,0x30
   16246:	010f5f1b          	srliw	t5,t5,0x10
   1624a:	0291                	addi	t0,t0,4
   1624c:	032f8fbb          	mulw	t6,t6,s2
   16250:	013787bb          	addw	a5,a5,s3
   16254:	9fb9                	addw	a5,a5,a4
   16256:	0107d71b          	srliw	a4,a5,0x10
   1625a:	17c2                	slli	a5,a5,0x30
   1625c:	93c1                	srli	a5,a5,0x30
   1625e:	01ff0f3b          	addw	t5,t5,t6
   16262:	01e7073b          	addw	a4,a4,t5
   16266:	01071f1b          	slliw	t5,a4,0x10
   1626a:	00ff67b3          	or	a5,t5,a5
   1626e:	fef3ae23          	sw	a5,-4(t2)
   16272:	0107571b          	srliw	a4,a4,0x10
   16276:	fad2e8e3          	bltu	t0,a3,16226 <__multiply+0xb2>
   1627a:	4781                	li	a5,0
   1627c:	000e0463          	beqz	t3,16284 <__multiply+0x110>
   16280:	ffc67793          	andi	a5,a2,-4
   16284:	97c6                	add	a5,a5,a7
   16286:	c3d8                	sw	a4,4(a5)
   16288:	0005a283          	lw	t0,0(a1)
   1628c:	0102d29b          	srliw	t0,t0,0x10
   16290:	f6028ce3          	beqz	t0,16208 <__multiply+0x94>
   16294:	0008a783          	lw	a5,0(a7)
   16298:	83c6                	mv	t2,a7
   1629a:	8ff6                	mv	t6,t4
   1629c:	893e                	mv	s2,a5
   1629e:	4981                	li	s3,0
   162a0:	000fdf03          	lhu	t5,0(t6)
   162a4:	0109571b          	srliw	a4,s2,0x10
   162a8:	17c2                	slli	a5,a5,0x30
   162aa:	025f0f3b          	mulw	t5,t5,t0
   162ae:	93c1                	srli	a5,a5,0x30
   162b0:	0f91                	addi	t6,t6,4
   162b2:	0043a903          	lw	s2,4(t2)
   162b6:	0391                	addi	t2,t2,4
   162b8:	03091a13          	slli	s4,s2,0x30
   162bc:	030a5a13          	srli	s4,s4,0x30
   162c0:	013f0f3b          	addw	t5,t5,s3
   162c4:	01e7073b          	addw	a4,a4,t5
   162c8:	01071f1b          	slliw	t5,a4,0x10
   162cc:	00ff67b3          	or	a5,t5,a5
   162d0:	fef3ae23          	sw	a5,-4(t2)
   162d4:	ffefd783          	lhu	a5,-2(t6)
   162d8:	0107571b          	srliw	a4,a4,0x10
   162dc:	025787bb          	mulw	a5,a5,t0
   162e0:	014787bb          	addw	a5,a5,s4
   162e4:	9fb9                	addw	a5,a5,a4
   162e6:	0107d99b          	srliw	s3,a5,0x10
   162ea:	fadfebe3          	bltu	t6,a3,162a0 <__multiply+0x12c>
   162ee:	4701                	li	a4,0
   162f0:	000e0463          	beqz	t3,162f8 <__multiply+0x184>
   162f4:	ffc67713          	andi	a4,a2,-4
   162f8:	9746                	add	a4,a4,a7
   162fa:	c35c                	sw	a5,4(a4)
   162fc:	0591                	addi	a1,a1,4
   162fe:	0891                	addi	a7,a7,4
   16300:	f065e8e3          	bltu	a1,t1,16210 <__multiply+0x9c>
   16304:	00904563          	bgtz	s1,1630e <__multiply+0x19a>
   16308:	a039                	j	16316 <__multiply+0x1a2>
   1630a:	347d                	addiw	s0,s0,-1
   1630c:	c409                	beqz	s0,16316 <__multiply+0x1a2>
   1630e:	ffc82783          	lw	a5,-4(a6)
   16312:	1871                	addi	a6,a6,-4
   16314:	dbfd                	beqz	a5,1630a <__multiply+0x196>
   16316:	70e2                	ld	ra,56(sp)
   16318:	c940                	sw	s0,20(a0)
   1631a:	7442                	ld	s0,48(sp)
   1631c:	74a2                	ld	s1,40(sp)
   1631e:	7902                	ld	s2,32(sp)
   16320:	69e2                	ld	s3,24(sp)
   16322:	6a42                	ld	s4,16(sp)
   16324:	6aa2                	ld	s5,8(sp)
   16326:	6121                	addi	sp,sp,64
   16328:	8082                	ret
   1632a:	66e9                	lui	a3,0x1a
   1632c:	6569                	lui	a0,0x1a
   1632e:	a3868693          	addi	a3,a3,-1480 # 19a38 <__clzdi2+0xda>
   16332:	a9850513          	addi	a0,a0,-1384 # 19a98 <__clzdi2+0x13a>
   16336:	4601                	li	a2,0
   16338:	16200593          	li	a1,354
   1633c:	725000ef          	jal	17260 <__assert_func>

0000000000016340 <__pow5mult>:
   16340:	7179                	addi	sp,sp,-48
   16342:	f022                	sd	s0,32(sp)
   16344:	e84a                	sd	s2,16(sp)
   16346:	e44e                	sd	s3,8(sp)
   16348:	f406                	sd	ra,40(sp)
   1634a:	00367793          	andi	a5,a2,3
   1634e:	8432                	mv	s0,a2
   16350:	89aa                	mv	s3,a0
   16352:	892e                	mv	s2,a1
   16354:	e3d9                	bnez	a5,163da <__pow5mult+0x9a>
   16356:	4024541b          	sraiw	s0,s0,0x2
   1635a:	c82d                	beqz	s0,163cc <__pow5mult+0x8c>
   1635c:	ec26                	sd	s1,24(sp)
   1635e:	0609b483          	ld	s1,96(s3)
   16362:	c8c1                	beqz	s1,163f2 <__pow5mult+0xb2>
   16364:	00147793          	andi	a5,s0,1
   16368:	4014541b          	sraiw	s0,s0,0x1
   1636c:	eb89                	bnez	a5,1637e <__pow5mult+0x3e>
   1636e:	6088                	ld	a0,0(s1)
   16370:	cd0d                	beqz	a0,163aa <__pow5mult+0x6a>
   16372:	84aa                	mv	s1,a0
   16374:	00147793          	andi	a5,s0,1
   16378:	4014541b          	sraiw	s0,s0,0x1
   1637c:	dbed                	beqz	a5,1636e <__pow5mult+0x2e>
   1637e:	8626                	mv	a2,s1
   16380:	85ca                	mv	a1,s2
   16382:	854e                	mv	a0,s3
   16384:	df1ff0ef          	jal	16174 <__multiply>
   16388:	00090d63          	beqz	s2,163a2 <__pow5mult+0x62>
   1638c:	00892703          	lw	a4,8(s2)
   16390:	0689b783          	ld	a5,104(s3)
   16394:	070e                	slli	a4,a4,0x3
   16396:	97ba                	add	a5,a5,a4
   16398:	6398                	ld	a4,0(a5)
   1639a:	00e93023          	sd	a4,0(s2)
   1639e:	0127b023          	sd	s2,0(a5)
   163a2:	cc11                	beqz	s0,163be <__pow5mult+0x7e>
   163a4:	892a                	mv	s2,a0
   163a6:	6088                	ld	a0,0(s1)
   163a8:	f569                	bnez	a0,16372 <__pow5mult+0x32>
   163aa:	8626                	mv	a2,s1
   163ac:	85a6                	mv	a1,s1
   163ae:	854e                	mv	a0,s3
   163b0:	dc5ff0ef          	jal	16174 <__multiply>
   163b4:	e088                	sd	a0,0(s1)
   163b6:	00053023          	sd	zero,0(a0)
   163ba:	84aa                	mv	s1,a0
   163bc:	bf65                	j	16374 <__pow5mult+0x34>
   163be:	70a2                	ld	ra,40(sp)
   163c0:	7402                	ld	s0,32(sp)
   163c2:	64e2                	ld	s1,24(sp)
   163c4:	6942                	ld	s2,16(sp)
   163c6:	69a2                	ld	s3,8(sp)
   163c8:	6145                	addi	sp,sp,48
   163ca:	8082                	ret
   163cc:	70a2                	ld	ra,40(sp)
   163ce:	7402                	ld	s0,32(sp)
   163d0:	69a2                	ld	s3,8(sp)
   163d2:	854a                	mv	a0,s2
   163d4:	6942                	ld	s2,16(sp)
   163d6:	6145                	addi	sp,sp,48
   163d8:	8082                	ret
   163da:	37fd                	addiw	a5,a5,-1
   163dc:	6769                	lui	a4,0x1a
   163de:	d9870713          	addi	a4,a4,-616 # 19d98 <p05.0>
   163e2:	078a                	slli	a5,a5,0x2
   163e4:	97ba                	add	a5,a5,a4
   163e6:	4390                	lw	a2,0(a5)
   163e8:	4681                	li	a3,0
   163ea:	a1bff0ef          	jal	15e04 <__multadd>
   163ee:	892a                	mv	s2,a0
   163f0:	b79d                	j	16356 <__pow5mult+0x16>
   163f2:	4585                	li	a1,1
   163f4:	854e                	mv	a0,s3
   163f6:	98dff0ef          	jal	15d82 <_Balloc>
   163fa:	84aa                	mv	s1,a0
   163fc:	c919                	beqz	a0,16412 <__pow5mult+0xd2>
   163fe:	27100713          	li	a4,625
   16402:	4785                	li	a5,1
   16404:	cd18                	sw	a4,24(a0)
   16406:	c95c                	sw	a5,20(a0)
   16408:	06a9b023          	sd	a0,96(s3)
   1640c:	00053023          	sd	zero,0(a0)
   16410:	bf91                	j	16364 <__pow5mult+0x24>
   16412:	66e9                	lui	a3,0x1a
   16414:	6569                	lui	a0,0x1a
   16416:	a3868693          	addi	a3,a3,-1480 # 19a38 <__clzdi2+0xda>
   1641a:	a9850513          	addi	a0,a0,-1384 # 19a98 <__clzdi2+0x13a>
   1641e:	4601                	li	a2,0
   16420:	14500593          	li	a1,325
   16424:	63d000ef          	jal	17260 <__assert_func>

0000000000016428 <__lshift>:
   16428:	7139                	addi	sp,sp,-64
   1642a:	f04a                	sd	s2,32(sp)
   1642c:	0145a903          	lw	s2,20(a1)
   16430:	45dc                	lw	a5,12(a1)
   16432:	e852                	sd	s4,16(sp)
   16434:	40565a1b          	sraiw	s4,a2,0x5
   16438:	0149093b          	addw	s2,s2,s4
   1643c:	f822                	sd	s0,48(sp)
   1643e:	f426                	sd	s1,40(sp)
   16440:	ec4e                	sd	s3,24(sp)
   16442:	fc06                	sd	ra,56(sp)
   16444:	0019041b          	addiw	s0,s2,1
   16448:	84ae                	mv	s1,a1
   1644a:	89aa                	mv	s3,a0
   1644c:	458c                	lw	a1,8(a1)
   1644e:	0087d763          	bge	a5,s0,1645c <__lshift+0x34>
   16452:	0017979b          	slliw	a5,a5,0x1
   16456:	2585                	addiw	a1,a1,1
   16458:	fe87cde3          	blt	a5,s0,16452 <__lshift+0x2a>
   1645c:	854e                	mv	a0,s3
   1645e:	e432                	sd	a2,8(sp)
   16460:	923ff0ef          	jal	15d82 <_Balloc>
   16464:	6622                	ld	a2,8(sp)
   16466:	cd45                	beqz	a0,1651e <__lshift+0xf6>
   16468:	01850593          	addi	a1,a0,24
   1646c:	01405e63          	blez	s4,16488 <__lshift+0x60>
   16470:	006a071b          	addiw	a4,s4,6
   16474:	070a                	slli	a4,a4,0x2
   16476:	972a                	add	a4,a4,a0
   16478:	87ae                	mv	a5,a1
   1647a:	0791                	addi	a5,a5,4
   1647c:	fe07ae23          	sw	zero,-4(a5)
   16480:	fee79de3          	bne	a5,a4,1647a <__lshift+0x52>
   16484:	0a0a                	slli	s4,s4,0x2
   16486:	95d2                	add	a1,a1,s4
   16488:	0144a803          	lw	a6,20(s1)
   1648c:	01848793          	addi	a5,s1,24
   16490:	8a7d                	andi	a2,a2,31
   16492:	080a                	slli	a6,a6,0x2
   16494:	983e                	add	a6,a6,a5
   16496:	c62d                	beqz	a2,16500 <__lshift+0xd8>
   16498:	02000313          	li	t1,32
   1649c:	40c3033b          	subw	t1,t1,a2
   164a0:	88ae                	mv	a7,a1
   164a2:	4681                	li	a3,0
   164a4:	4398                	lw	a4,0(a5)
   164a6:	0891                	addi	a7,a7,4
   164a8:	0791                	addi	a5,a5,4
   164aa:	00c7173b          	sllw	a4,a4,a2
   164ae:	8f55                	or	a4,a4,a3
   164b0:	fee8ae23          	sw	a4,-4(a7)
   164b4:	ffc7a683          	lw	a3,-4(a5)
   164b8:	0066d6bb          	srlw	a3,a3,t1
   164bc:	ff07e4e3          	bltu	a5,a6,164a4 <__lshift+0x7c>
   164c0:	01948793          	addi	a5,s1,25
   164c4:	4701                	li	a4,0
   164c6:	00f86763          	bltu	a6,a5,164d4 <__lshift+0xac>
   164ca:	40980833          	sub	a6,a6,s1
   164ce:	181d                	addi	a6,a6,-25
   164d0:	ffc87713          	andi	a4,a6,-4
   164d4:	95ba                	add	a1,a1,a4
   164d6:	c1d4                	sw	a3,4(a1)
   164d8:	c291                	beqz	a3,164dc <__lshift+0xb4>
   164da:	8922                	mv	s2,s0
   164dc:	4498                	lw	a4,8(s1)
   164de:	0689b783          	ld	a5,104(s3)
   164e2:	70e2                	ld	ra,56(sp)
   164e4:	070e                	slli	a4,a4,0x3
   164e6:	97ba                	add	a5,a5,a4
   164e8:	6398                	ld	a4,0(a5)
   164ea:	01252a23          	sw	s2,20(a0)
   164ee:	7442                	ld	s0,48(sp)
   164f0:	e098                	sd	a4,0(s1)
   164f2:	e384                	sd	s1,0(a5)
   164f4:	7902                	ld	s2,32(sp)
   164f6:	74a2                	ld	s1,40(sp)
   164f8:	69e2                	ld	s3,24(sp)
   164fa:	6a42                	ld	s4,16(sp)
   164fc:	6121                	addi	sp,sp,64
   164fe:	8082                	ret
   16500:	4398                	lw	a4,0(a5)
   16502:	0791                	addi	a5,a5,4
   16504:	0591                	addi	a1,a1,4
   16506:	fee5ae23          	sw	a4,-4(a1)
   1650a:	fd07f9e3          	bgeu	a5,a6,164dc <__lshift+0xb4>
   1650e:	4398                	lw	a4,0(a5)
   16510:	0791                	addi	a5,a5,4
   16512:	0591                	addi	a1,a1,4
   16514:	fee5ae23          	sw	a4,-4(a1)
   16518:	ff07e4e3          	bltu	a5,a6,16500 <__lshift+0xd8>
   1651c:	b7c1                	j	164dc <__lshift+0xb4>
   1651e:	66e9                	lui	a3,0x1a
   16520:	6569                	lui	a0,0x1a
   16522:	a3868693          	addi	a3,a3,-1480 # 19a38 <__clzdi2+0xda>
   16526:	a9850513          	addi	a0,a0,-1384 # 19a98 <__clzdi2+0x13a>
   1652a:	4601                	li	a2,0
   1652c:	1de00593          	li	a1,478
   16530:	531000ef          	jal	17260 <__assert_func>

0000000000016534 <__mcmp>:
   16534:	49dc                	lw	a5,20(a1)
   16536:	862a                	mv	a2,a0
   16538:	4948                	lw	a0,20(a0)
   1653a:	9d1d                	subw	a0,a0,a5
   1653c:	e515                	bnez	a0,16568 <__mcmp+0x34>
   1653e:	078a                	slli	a5,a5,0x2
   16540:	0661                	addi	a2,a2,24
   16542:	05e1                	addi	a1,a1,24
   16544:	95be                	add	a1,a1,a5
   16546:	97b2                	add	a5,a5,a2
   16548:	a019                	j	1654e <__mcmp+0x1a>
   1654a:	00f67f63          	bgeu	a2,a5,16568 <__mcmp+0x34>
   1654e:	ffc7a683          	lw	a3,-4(a5)
   16552:	ffc5a703          	lw	a4,-4(a1)
   16556:	17f1                	addi	a5,a5,-4
   16558:	15f1                	addi	a1,a1,-4
   1655a:	fee688e3          	beq	a3,a4,1654a <__mcmp+0x16>
   1655e:	4505                	li	a0,1
   16560:	00e6f463          	bgeu	a3,a4,16568 <__mcmp+0x34>
   16564:	557d                	li	a0,-1
   16566:	8082                	ret
   16568:	8082                	ret

000000000001656a <__mdiff>:
   1656a:	0145a883          	lw	a7,20(a1)
   1656e:	4a5c                	lw	a5,20(a2)
   16570:	7179                	addi	sp,sp,-48
   16572:	f406                	sd	ra,40(sp)
   16574:	40f888bb          	subw	a7,a7,a5
   16578:	8f2e                	mv	t5,a1
   1657a:	12089563          	bnez	a7,166a4 <__mdiff+0x13a>
   1657e:	00279693          	slli	a3,a5,0x2
   16582:	01858813          	addi	a6,a1,24
   16586:	01860713          	addi	a4,a2,24
   1658a:	00d807b3          	add	a5,a6,a3
   1658e:	9736                	add	a4,a4,a3
   16590:	a019                	j	16596 <__mdiff+0x2c>
   16592:	12f87863          	bgeu	a6,a5,166c2 <__mdiff+0x158>
   16596:	ffc7a583          	lw	a1,-4(a5)
   1659a:	ffc72683          	lw	a3,-4(a4)
   1659e:	17f1                	addi	a5,a5,-4
   165a0:	1771                	addi	a4,a4,-4
   165a2:	fed588e3          	beq	a1,a3,16592 <__mdiff+0x28>
   165a6:	12d5f963          	bgeu	a1,a3,166d8 <__mdiff+0x16e>
   165aa:	4885                	li	a7,1
   165ac:	460c                	lw	a1,8(a2)
   165ae:	ec7a                	sd	t5,24(sp)
   165b0:	e846                	sd	a7,16(sp)
   165b2:	e432                	sd	a2,8(sp)
   165b4:	fceff0ef          	jal	15d82 <_Balloc>
   165b8:	6622                	ld	a2,8(sp)
   165ba:	68c2                	ld	a7,16(sp)
   165bc:	6f62                	ld	t5,24(sp)
   165be:	12050363          	beqz	a0,166e4 <__mdiff+0x17a>
   165c2:	014f2f83          	lw	t6,20(t5)
   165c6:	01152823          	sw	a7,16(a0)
   165ca:	01462883          	lw	a7,20(a2)
   165ce:	01860293          	addi	t0,a2,24
   165d2:	0f8a                	slli	t6,t6,0x2
   165d4:	00289813          	slli	a6,a7,0x2
   165d8:	018f0313          	addi	t1,t5,24
   165dc:	01850393          	addi	t2,a0,24
   165e0:	9816                	add	a6,a6,t0
   165e2:	9f9a                	add	t6,t6,t1
   165e4:	8e96                	mv	t4,t0
   165e6:	8e1e                	mv	t3,t2
   165e8:	4781                	li	a5,0
   165ea:	000ea683          	lw	a3,0(t4)
   165ee:	00032603          	lw	a2,0(t1)
   165f2:	0e11                	addi	t3,t3,4
   165f4:	03069713          	slli	a4,a3,0x30
   165f8:	03061593          	slli	a1,a2,0x30
   165fc:	9341                	srli	a4,a4,0x30
   165fe:	91c1                	srli	a1,a1,0x30
   16600:	9f0d                	subw	a4,a4,a1
   16602:	9f3d                	addw	a4,a4,a5
   16604:	0106d69b          	srliw	a3,a3,0x10
   16608:	0106561b          	srliw	a2,a2,0x10
   1660c:	9e91                	subw	a3,a3,a2
   1660e:	4107579b          	sraiw	a5,a4,0x10
   16612:	9fb5                	addw	a5,a5,a3
   16614:	1742                	slli	a4,a4,0x30
   16616:	0107969b          	slliw	a3,a5,0x10
   1661a:	9341                	srli	a4,a4,0x30
   1661c:	8ed9                	or	a3,a3,a4
   1661e:	0311                	addi	t1,t1,4
   16620:	fede2e23          	sw	a3,-4(t3)
   16624:	0e91                	addi	t4,t4,4
   16626:	4107d79b          	sraiw	a5,a5,0x10
   1662a:	fdf360e3          	bltu	t1,t6,165ea <__mdiff+0x80>
   1662e:	019f0613          	addi	a2,t5,25
   16632:	4701                	li	a4,0
   16634:	08cff163          	bgeu	t6,a2,166b6 <__mdiff+0x14c>
   16638:	00570eb3          	add	t4,a4,t0
   1663c:	0e91                	addi	t4,t4,4
   1663e:	971e                	add	a4,a4,t2
   16640:	40538e33          	sub	t3,t2,t0
   16644:	8676                	mv	a2,t4
   16646:	00470f13          	addi	t5,a4,4
   1664a:	090efb63          	bgeu	t4,a6,166e0 <__mdiff+0x176>
   1664e:	4218                	lw	a4,0(a2)
   16650:	01c60333          	add	t1,a2,t3
   16654:	0611                	addi	a2,a2,4
   16656:	03071693          	slli	a3,a4,0x30
   1665a:	92c1                	srli	a3,a3,0x30
   1665c:	00f705bb          	addw	a1,a4,a5
   16660:	9fb5                	addw	a5,a5,a3
   16662:	4107d79b          	sraiw	a5,a5,0x10
   16666:	0107571b          	srliw	a4,a4,0x10
   1666a:	9f3d                	addw	a4,a4,a5
   1666c:	15c2                	slli	a1,a1,0x30
   1666e:	91c1                	srli	a1,a1,0x30
   16670:	0107169b          	slliw	a3,a4,0x10
   16674:	8ecd                	or	a3,a3,a1
   16676:	00d32023          	sw	a3,0(t1)
   1667a:	4107579b          	sraiw	a5,a4,0x10
   1667e:	fd0668e3          	bltu	a2,a6,1664e <__mdiff+0xe4>
   16682:	fff80793          	addi	a5,a6,-1
   16686:	41d787b3          	sub	a5,a5,t4
   1668a:	9bf1                	andi	a5,a5,-4
   1668c:	97fa                	add	a5,a5,t5
   1668e:	e691                	bnez	a3,1669a <__mdiff+0x130>
   16690:	ffc7a703          	lw	a4,-4(a5)
   16694:	17f1                	addi	a5,a5,-4
   16696:	38fd                	addiw	a7,a7,-1
   16698:	df65                	beqz	a4,16690 <__mdiff+0x126>
   1669a:	70a2                	ld	ra,40(sp)
   1669c:	01152a23          	sw	a7,20(a0)
   166a0:	6145                	addi	sp,sp,48
   166a2:	8082                	ret
   166a4:	8746                	mv	a4,a7
   166a6:	4885                	li	a7,1
   166a8:	f00742e3          	bltz	a4,165ac <__mdiff+0x42>
   166ac:	87b2                	mv	a5,a2
   166ae:	4881                	li	a7,0
   166b0:	862e                	mv	a2,a1
   166b2:	8f3e                	mv	t5,a5
   166b4:	bde5                	j	165ac <__mdiff+0x42>
   166b6:	41ef8fb3          	sub	t6,t6,t5
   166ba:	1f9d                	addi	t6,t6,-25
   166bc:	ffcff713          	andi	a4,t6,-4
   166c0:	bfa5                	j	16638 <__mdiff+0xce>
   166c2:	4581                	li	a1,0
   166c4:	ebeff0ef          	jal	15d82 <_Balloc>
   166c8:	c90d                	beqz	a0,166fa <__mdiff+0x190>
   166ca:	70a2                	ld	ra,40(sp)
   166cc:	4785                	li	a5,1
   166ce:	00052c23          	sw	zero,24(a0)
   166d2:	c95c                	sw	a5,20(a0)
   166d4:	6145                	addi	sp,sp,48
   166d6:	8082                	ret
   166d8:	87b2                	mv	a5,a2
   166da:	867a                	mv	a2,t5
   166dc:	8f3e                	mv	t5,a5
   166de:	b5f9                	j	165ac <__mdiff+0x42>
   166e0:	87ba                	mv	a5,a4
   166e2:	b775                	j	1668e <__mdiff+0x124>
   166e4:	66e9                	lui	a3,0x1a
   166e6:	6569                	lui	a0,0x1a
   166e8:	a3868693          	addi	a3,a3,-1480 # 19a38 <__clzdi2+0xda>
   166ec:	a9850513          	addi	a0,a0,-1384 # 19a98 <__clzdi2+0x13a>
   166f0:	4601                	li	a2,0
   166f2:	24500593          	li	a1,581
   166f6:	36b000ef          	jal	17260 <__assert_func>
   166fa:	66e9                	lui	a3,0x1a
   166fc:	6569                	lui	a0,0x1a
   166fe:	a3868693          	addi	a3,a3,-1480 # 19a38 <__clzdi2+0xda>
   16702:	a9850513          	addi	a0,a0,-1384 # 19a98 <__clzdi2+0x13a>
   16706:	4601                	li	a2,0
   16708:	23700593          	li	a1,567
   1670c:	355000ef          	jal	17260 <__assert_func>

0000000000016710 <__ulp>:
   16710:	e20507d3          	fmv.x.d	a5,fa0
   16714:	7ff006b7          	lui	a3,0x7ff00
   16718:	fcc00737          	lui	a4,0xfcc00
   1671c:	9381                	srli	a5,a5,0x20
   1671e:	8ff5                	and	a5,a5,a3
   16720:	9fb9                	addw	a5,a5,a4
   16722:	4701                	li	a4,0
   16724:	00f05963          	blez	a5,16736 <__ulp+0x26>
   16728:	1702                	slli	a4,a4,0x20
   1672a:	9301                	srli	a4,a4,0x20
   1672c:	1782                	slli	a5,a5,0x20
   1672e:	8fd9                	or	a5,a5,a4
   16730:	f2078553          	fmv.d.x	fa0,a5
   16734:	8082                	ret
   16736:	40f007bb          	negw	a5,a5
   1673a:	4147d79b          	sraiw	a5,a5,0x14
   1673e:	474d                	li	a4,19
   16740:	00f74e63          	blt	a4,a5,1675c <__ulp+0x4c>
   16744:	00080737          	lui	a4,0x80
   16748:	40f757bb          	sraw	a5,a4,a5
   1674c:	4701                	li	a4,0
   1674e:	1702                	slli	a4,a4,0x20
   16750:	9301                	srli	a4,a4,0x20
   16752:	1782                	slli	a5,a5,0x20
   16754:	8fd9                	or	a5,a5,a4
   16756:	f2078553          	fmv.d.x	fa0,a5
   1675a:	8082                	ret
   1675c:	fec7869b          	addiw	a3,a5,-20
   16760:	4679                	li	a2,30
   16762:	4781                	li	a5,0
   16764:	4705                	li	a4,1
   16766:	fcd641e3          	blt	a2,a3,16728 <__ulp+0x18>
   1676a:	80000737          	lui	a4,0x80000
   1676e:	00d7573b          	srlw	a4,a4,a3
   16772:	1702                	slli	a4,a4,0x20
   16774:	9301                	srli	a4,a4,0x20
   16776:	1782                	slli	a5,a5,0x20
   16778:	8fd9                	or	a5,a5,a4
   1677a:	f2078553          	fmv.d.x	fa0,a5
   1677e:	8082                	ret

0000000000016780 <__b2d>:
   16780:	7139                	addi	sp,sp,-64
   16782:	f822                	sd	s0,48(sp)
   16784:	4940                	lw	s0,20(a0)
   16786:	f04a                	sd	s2,32(sp)
   16788:	01850913          	addi	s2,a0,24
   1678c:	040a                	slli	s0,s0,0x2
   1678e:	944a                	add	s0,s0,s2
   16790:	f426                	sd	s1,40(sp)
   16792:	ffc42483          	lw	s1,-4(s0)
   16796:	ec4e                	sd	s3,24(sp)
   16798:	e42e                	sd	a1,8(sp)
   1679a:	8526                	mv	a0,s1
   1679c:	fc06                	sd	ra,56(sp)
   1679e:	83bff0ef          	jal	15fd8 <__hi0bits>
   167a2:	65a2                	ld	a1,8(sp)
   167a4:	02000793          	li	a5,32
   167a8:	40a7873b          	subw	a4,a5,a0
   167ac:	c198                	sw	a4,0(a1)
   167ae:	4729                	li	a4,10
   167b0:	ffc40993          	addi	s3,s0,-4
   167b4:	06a75863          	bge	a4,a0,16824 <__b2d+0xa4>
   167b8:	ff55061b          	addiw	a2,a0,-11
   167bc:	03397d63          	bgeu	s2,s3,167f6 <__b2d+0x76>
   167c0:	ff842703          	lw	a4,-8(s0)
   167c4:	ce0d                	beqz	a2,167fe <__b2d+0x7e>
   167c6:	40c786bb          	subw	a3,a5,a2
   167ca:	00d757bb          	srlw	a5,a4,a3
   167ce:	00c494bb          	sllw	s1,s1,a2
   167d2:	8cdd                	or	s1,s1,a5
   167d4:	3ff007b7          	lui	a5,0x3ff00
   167d8:	8cdd                	or	s1,s1,a5
   167da:	00c7173b          	sllw	a4,a4,a2
   167de:	ff840613          	addi	a2,s0,-8
   167e2:	02049793          	slli	a5,s1,0x20
   167e6:	02c97163          	bgeu	s2,a2,16808 <__b2d+0x88>
   167ea:	ff442603          	lw	a2,-12(s0)
   167ee:	00d656bb          	srlw	a3,a2,a3
   167f2:	8f55                	or	a4,a4,a3
   167f4:	a811                	j	16808 <__b2d+0x88>
   167f6:	47ad                	li	a5,11
   167f8:	4701                	li	a4,0
   167fa:	04f51963          	bne	a0,a5,1684c <__b2d+0xcc>
   167fe:	3ff007b7          	lui	a5,0x3ff00
   16802:	8cdd                	or	s1,s1,a5
   16804:	02049793          	slli	a5,s1,0x20
   16808:	70e2                	ld	ra,56(sp)
   1680a:	7442                	ld	s0,48(sp)
   1680c:	1702                	slli	a4,a4,0x20
   1680e:	9381                	srli	a5,a5,0x20
   16810:	9301                	srli	a4,a4,0x20
   16812:	1782                	slli	a5,a5,0x20
   16814:	8fd9                	or	a5,a5,a4
   16816:	74a2                	ld	s1,40(sp)
   16818:	7902                	ld	s2,32(sp)
   1681a:	69e2                	ld	s3,24(sp)
   1681c:	f2078553          	fmv.d.x	fa0,a5
   16820:	6121                	addi	sp,sp,64
   16822:	8082                	ret
   16824:	46ad                	li	a3,11
   16826:	9e89                	subw	a3,a3,a0
   16828:	3ff00737          	lui	a4,0x3ff00
   1682c:	00d4d7bb          	srlw	a5,s1,a3
   16830:	8fd9                	or	a5,a5,a4
   16832:	1782                	slli	a5,a5,0x20
   16834:	4701                	li	a4,0
   16836:	01397663          	bgeu	s2,s3,16842 <__b2d+0xc2>
   1683a:	ff842703          	lw	a4,-8(s0)
   1683e:	00d7573b          	srlw	a4,a4,a3
   16842:	2555                	addiw	a0,a0,21
   16844:	00a494bb          	sllw	s1,s1,a0
   16848:	8f45                	or	a4,a4,s1
   1684a:	bf7d                	j	16808 <__b2d+0x88>
   1684c:	3ff007b7          	lui	a5,0x3ff00
   16850:	00c494bb          	sllw	s1,s1,a2
   16854:	8cdd                	or	s1,s1,a5
   16856:	02049793          	slli	a5,s1,0x20
   1685a:	4701                	li	a4,0
   1685c:	b775                	j	16808 <__b2d+0x88>

000000000001685e <__d2b>:
   1685e:	715d                	addi	sp,sp,-80
   16860:	f052                	sd	s4,32(sp)
   16862:	8a2e                	mv	s4,a1
   16864:	4585                	li	a1,1
   16866:	f84a                	sd	s2,48(sp)
   16868:	f44e                	sd	s3,40(sp)
   1686a:	e486                	sd	ra,72(sp)
   1686c:	e0a2                	sd	s0,64(sp)
   1686e:	fc26                	sd	s1,56(sp)
   16870:	e2050953          	fmv.x.d	s2,fa0
   16874:	89b2                	mv	s3,a2
   16876:	d0cff0ef          	jal	15d82 <_Balloc>
   1687a:	c55d                	beqz	a0,16928 <__d2b+0xca>
   1687c:	42095793          	srai	a5,s2,0x20
   16880:	0147d41b          	srliw	s0,a5,0x14
   16884:	7ff47413          	andi	s0,s0,2047
   16888:	17b2                	slli	a5,a5,0x2c
   1688a:	84aa                	mv	s1,a0
   1688c:	93b1                	srli	a5,a5,0x2c
   1688e:	c401                	beqz	s0,16896 <__d2b+0x38>
   16890:	00100737          	lui	a4,0x100
   16894:	8fd9                	or	a5,a5,a4
   16896:	0009071b          	sext.w	a4,s2
   1689a:	ce3e                	sw	a5,28(sp)
   1689c:	ef1d                	bnez	a4,168da <__d2b+0x7c>
   1689e:	0868                	addi	a0,sp,28
   168a0:	fa0ff0ef          	jal	16040 <__lo0bits>
   168a4:	4772                	lw	a4,28(sp)
   168a6:	4785                	li	a5,1
   168a8:	c8dc                	sw	a5,20(s1)
   168aa:	cc98                	sw	a4,24(s1)
   168ac:	0205051b          	addiw	a0,a0,32
   168b0:	c839                	beqz	s0,16906 <__d2b+0xa8>
   168b2:	bcd4041b          	addiw	s0,s0,-1075
   168b6:	9c29                	addw	s0,s0,a0
   168b8:	03500793          	li	a5,53
   168bc:	008a2023          	sw	s0,0(s4)
   168c0:	40a7853b          	subw	a0,a5,a0
   168c4:	60a6                	ld	ra,72(sp)
   168c6:	6406                	ld	s0,64(sp)
   168c8:	00a9a023          	sw	a0,0(s3)
   168cc:	7942                	ld	s2,48(sp)
   168ce:	79a2                	ld	s3,40(sp)
   168d0:	7a02                	ld	s4,32(sp)
   168d2:	8526                	mv	a0,s1
   168d4:	74e2                	ld	s1,56(sp)
   168d6:	6161                	addi	sp,sp,80
   168d8:	8082                	ret
   168da:	0828                	addi	a0,sp,24
   168dc:	cc3a                	sw	a4,24(sp)
   168de:	f62ff0ef          	jal	16040 <__lo0bits>
   168e2:	4772                	lw	a4,28(sp)
   168e4:	46e2                	lw	a3,24(sp)
   168e6:	c909                	beqz	a0,168f8 <__d2b+0x9a>
   168e8:	02000793          	li	a5,32
   168ec:	9f89                	subw	a5,a5,a0
   168ee:	00f717bb          	sllw	a5,a4,a5
   168f2:	8edd                	or	a3,a3,a5
   168f4:	00a7573b          	srlw	a4,a4,a0
   168f8:	00e037b3          	snez	a5,a4
   168fc:	0785                	addi	a5,a5,1 # 3ff00001 <__BSS_END__+0x3fee3be9>
   168fe:	cc94                	sw	a3,24(s1)
   16900:	ccd8                	sw	a4,28(s1)
   16902:	c8dc                	sw	a5,20(s1)
   16904:	f45d                	bnez	s0,168b2 <__d2b+0x54>
   16906:	00279713          	slli	a4,a5,0x2
   1690a:	bce5051b          	addiw	a0,a0,-1074
   1690e:	00aa2023          	sw	a0,0(s4)
   16912:	9726                	add	a4,a4,s1
   16914:	4b48                	lw	a0,20(a4)
   16916:	e43e                	sd	a5,8(sp)
   16918:	ec0ff0ef          	jal	15fd8 <__hi0bits>
   1691c:	67a2                	ld	a5,8(sp)
   1691e:	0057979b          	slliw	a5,a5,0x5
   16922:	40a7853b          	subw	a0,a5,a0
   16926:	bf79                	j	168c4 <__d2b+0x66>
   16928:	66e9                	lui	a3,0x1a
   1692a:	6569                	lui	a0,0x1a
   1692c:	a3868693          	addi	a3,a3,-1480 # 19a38 <__clzdi2+0xda>
   16930:	a9850513          	addi	a0,a0,-1384 # 19a98 <__clzdi2+0x13a>
   16934:	4601                	li	a2,0
   16936:	30f00593          	li	a1,783
   1693a:	127000ef          	jal	17260 <__assert_func>

000000000001693e <__ratio>:
   1693e:	7139                	addi	sp,sp,-64
   16940:	f822                	sd	s0,48(sp)
   16942:	842e                	mv	s0,a1
   16944:	082c                	addi	a1,sp,24
   16946:	fc06                	sd	ra,56(sp)
   16948:	f426                	sd	s1,40(sp)
   1694a:	f04a                	sd	s2,32(sp)
   1694c:	84aa                	mv	s1,a0
   1694e:	e33ff0ef          	jal	16780 <__b2d>
   16952:	a02a                	fsd	fa0,0(sp)
   16954:	086c                	addi	a1,sp,28
   16956:	8522                	mv	a0,s0
   16958:	6902                	ld	s2,0(sp)
   1695a:	e27ff0ef          	jal	16780 <__b2d>
   1695e:	48d8                	lw	a4,20(s1)
   16960:	4850                	lw	a2,20(s0)
   16962:	47e2                	lw	a5,24(sp)
   16964:	46f2                	lw	a3,28(sp)
   16966:	9f11                	subw	a4,a4,a2
   16968:	0057171b          	slliw	a4,a4,0x5
   1696c:	9f95                	subw	a5,a5,a3
   1696e:	a42a                	fsd	fa0,8(sp)
   16970:	9fb9                	addw	a5,a5,a4
   16972:	02f05763          	blez	a5,169a0 <__ratio+0x62>
   16976:	6682                	ld	a3,0(sp)
   16978:	0147979b          	slliw	a5,a5,0x14
   1697c:	02091713          	slli	a4,s2,0x20
   16980:	9281                	srli	a3,a3,0x20
   16982:	9fb5                	addw	a5,a5,a3
   16984:	9301                	srli	a4,a4,0x20
   16986:	1782                	slli	a5,a5,0x20
   16988:	8fd9                	or	a5,a5,a4
   1698a:	e03e                	sd	a5,0(sp)
   1698c:	2782                	fld	fa5,0(sp)
   1698e:	2722                	fld	fa4,8(sp)
   16990:	70e2                	ld	ra,56(sp)
   16992:	7442                	ld	s0,48(sp)
   16994:	74a2                	ld	s1,40(sp)
   16996:	7902                	ld	s2,32(sp)
   16998:	1ae7f553          	fdiv.d	fa0,fa5,fa4
   1699c:	6121                	addi	sp,sp,64
   1699e:	8082                	ret
   169a0:	66a2                	ld	a3,8(sp)
   169a2:	40f007bb          	negw	a5,a5
   169a6:	00816703          	lwu	a4,8(sp)
   169aa:	0147979b          	slliw	a5,a5,0x14
   169ae:	9281                	srli	a3,a3,0x20
   169b0:	9fb5                	addw	a5,a5,a3
   169b2:	1782                	slli	a5,a5,0x20
   169b4:	8fd9                	or	a5,a5,a4
   169b6:	e43e                	sd	a5,8(sp)
   169b8:	bfd1                	j	1698c <__ratio+0x4e>

00000000000169ba <_mprec_log10>:
   169ba:	47dd                	li	a5,23
   169bc:	00a7db63          	bge	a5,a0,169d2 <_mprec_log10+0x18>
   169c0:	1b01b507          	fld	fa0,432(gp) # 1bdc8 <__SDATA_BEGIN__+0x30>
   169c4:	1c81b787          	fld	fa5,456(gp) # 1bde0 <__SDATA_BEGIN__+0x48>
   169c8:	357d                	addiw	a0,a0,-1
   169ca:	12f57553          	fmul.d	fa0,fa0,fa5
   169ce:	fd6d                	bnez	a0,169c8 <_mprec_log10+0xe>
   169d0:	8082                	ret
   169d2:	67e9                	lui	a5,0x1a
   169d4:	050e                	slli	a0,a0,0x3
   169d6:	df878793          	addi	a5,a5,-520 # 19df8 <__mprec_tens>
   169da:	97aa                	add	a5,a5,a0
   169dc:	2388                	fld	fa0,0(a5)
   169de:	8082                	ret

00000000000169e0 <__copybits>:
   169e0:	4a54                	lw	a3,20(a2)
   169e2:	35fd                	addiw	a1,a1,-1
   169e4:	4055d59b          	sraiw	a1,a1,0x5
   169e8:	2585                	addiw	a1,a1,1
   169ea:	068a                	slli	a3,a3,0x2
   169ec:	01860793          	addi	a5,a2,24
   169f0:	058a                	slli	a1,a1,0x2
   169f2:	96be                	add	a3,a3,a5
   169f4:	95aa                	add	a1,a1,a0
   169f6:	02d7f063          	bgeu	a5,a3,16a16 <__copybits+0x36>
   169fa:	872a                	mv	a4,a0
   169fc:	0007a803          	lw	a6,0(a5)
   16a00:	0791                	addi	a5,a5,4
   16a02:	0711                	addi	a4,a4,4 # 100004 <__BSS_END__+0xe3bec>
   16a04:	ff072e23          	sw	a6,-4(a4)
   16a08:	fed7eae3          	bltu	a5,a3,169fc <__copybits+0x1c>
   16a0c:	8e91                	sub	a3,a3,a2
   16a0e:	169d                	addi	a3,a3,-25
   16a10:	9af1                	andi	a3,a3,-4
   16a12:	0511                	addi	a0,a0,4
   16a14:	9536                	add	a0,a0,a3
   16a16:	00b57763          	bgeu	a0,a1,16a24 <__copybits+0x44>
   16a1a:	0511                	addi	a0,a0,4
   16a1c:	fe052e23          	sw	zero,-4(a0)
   16a20:	feb56de3          	bltu	a0,a1,16a1a <__copybits+0x3a>
   16a24:	8082                	ret

0000000000016a26 <__any_on>:
   16a26:	4958                	lw	a4,20(a0)
   16a28:	4055d69b          	sraiw	a3,a1,0x5
   16a2c:	0561                	addi	a0,a0,24
   16a2e:	00d75f63          	bge	a4,a3,16a4c <__any_on+0x26>
   16a32:	070a                	slli	a4,a4,0x2
   16a34:	00e507b3          	add	a5,a0,a4
   16a38:	00f57863          	bgeu	a0,a5,16a48 <__any_on+0x22>
   16a3c:	ffc7a703          	lw	a4,-4(a5)
   16a40:	17f1                	addi	a5,a5,-4
   16a42:	db7d                	beqz	a4,16a38 <__any_on+0x12>
   16a44:	4505                	li	a0,1
   16a46:	8082                	ret
   16a48:	4501                	li	a0,0
   16a4a:	8082                	ret
   16a4c:	00269793          	slli	a5,a3,0x2
   16a50:	97aa                	add	a5,a5,a0
   16a52:	fee6d3e3          	bge	a3,a4,16a38 <__any_on+0x12>
   16a56:	89fd                	andi	a1,a1,31
   16a58:	d1e5                	beqz	a1,16a38 <__any_on+0x12>
   16a5a:	4394                	lw	a3,0(a5)
   16a5c:	00b6d73b          	srlw	a4,a3,a1
   16a60:	00b7173b          	sllw	a4,a4,a1
   16a64:	fed710e3          	bne	a4,a3,16a44 <__any_on+0x1e>
   16a68:	bfc1                	j	16a38 <__any_on+0x12>

0000000000016a6a <_realloc_r>:
   16a6a:	1a058a63          	beqz	a1,16c1e <_realloc_r+0x1b4>
   16a6e:	7139                	addi	sp,sp,-64
   16a70:	f822                	sd	s0,48(sp)
   16a72:	f426                	sd	s1,40(sp)
   16a74:	842e                	mv	s0,a1
   16a76:	e032                	sd	a2,0(sp)
   16a78:	fc06                	sd	ra,56(sp)
   16a7a:	84aa                	mv	s1,a0
   16a7c:	b5dfa0ef          	jal	115d8 <__malloc_lock>
   16a80:	6582                	ld	a1,0(sp)
   16a82:	02e00613          	li	a2,46
   16a86:	4781                	li	a5,0
   16a88:	01758693          	addi	a3,a1,23
   16a8c:	02000713          	li	a4,32
   16a90:	12d66763          	bltu	a2,a3,16bbe <_realloc_r+0x154>
   16a94:	00b736b3          	sltu	a3,a4,a1
   16a98:	8fd5                	or	a5,a5,a3
   16a9a:	12079d63          	bnez	a5,16bd4 <_realloc_r+0x16a>
   16a9e:	ff843603          	ld	a2,-8(s0)
   16aa2:	ff040893          	addi	a7,s0,-16
   16aa6:	ffc67793          	andi	a5,a2,-4
   16aaa:	0ce7df63          	bge	a5,a4,16b88 <_realloc_r+0x11e>
   16aae:	66ed                	lui	a3,0x1b
   16ab0:	3e068e13          	addi	t3,a3,992 # 1b3e0 <__malloc_av_>
   16ab4:	010e3803          	ld	a6,16(t3)
   16ab8:	00f88533          	add	a0,a7,a5
   16abc:	6514                	ld	a3,8(a0)
   16abe:	16a80363          	beq	a6,a0,16c24 <_realloc_r+0x1ba>
   16ac2:	ffe6f813          	andi	a6,a3,-2
   16ac6:	982a                	add	a6,a6,a0
   16ac8:	00883803          	ld	a6,8(a6)
   16acc:	00187813          	andi	a6,a6,1
   16ad0:	12081c63          	bnez	a6,16c08 <_realloc_r+0x19e>
   16ad4:	9af1                	andi	a3,a3,-4
   16ad6:	96be                	add	a3,a3,a5
   16ad8:	0ae6d363          	bge	a3,a4,16b7e <_realloc_r+0x114>
   16adc:	8a05                	andi	a2,a2,1
   16ade:	ee19                	bnez	a2,16afc <_realloc_r+0x92>
   16ae0:	ff043303          	ld	t1,-16(s0)
   16ae4:	40688333          	sub	t1,a7,t1
   16ae8:	00833603          	ld	a2,8(t1)
   16aec:	9a71                	andi	a2,a2,-4
   16aee:	96b2                	add	a3,a3,a2
   16af0:	22e6de63          	bge	a3,a4,16d2c <_realloc_r+0x2c2>
   16af4:	00c78833          	add	a6,a5,a2
   16af8:	1ce85a63          	bge	a6,a4,16ccc <_realloc_r+0x262>
   16afc:	8526                	mv	a0,s1
   16afe:	e83e                	sd	a5,16(sp)
   16b00:	e446                	sd	a7,8(sp)
   16b02:	e03a                	sd	a4,0(sp)
   16b04:	c88fa0ef          	jal	10f8c <_malloc_r>
   16b08:	6702                	ld	a4,0(sp)
   16b0a:	68a2                	ld	a7,8(sp)
   16b0c:	67c2                	ld	a5,16(sp)
   16b0e:	86aa                	mv	a3,a0
   16b10:	30050263          	beqz	a0,16e14 <_realloc_r+0x3aa>
   16b14:	ff843603          	ld	a2,-8(s0)
   16b18:	ff050593          	addi	a1,a0,-16
   16b1c:	9a79                	andi	a2,a2,-2
   16b1e:	9646                	add	a2,a2,a7
   16b20:	1ab60163          	beq	a2,a1,16cc2 <_realloc_r+0x258>
   16b24:	ff878613          	addi	a2,a5,-8
   16b28:	04800593          	li	a1,72
   16b2c:	1ec5ea63          	bltu	a1,a2,16d20 <_realloc_r+0x2b6>
   16b30:	02700513          	li	a0,39
   16b34:	87b6                	mv	a5,a3
   16b36:	8722                	mv	a4,s0
   16b38:	00c57e63          	bgeu	a0,a2,16b54 <_realloc_r+0xea>
   16b3c:	6018                	ld	a4,0(s0)
   16b3e:	03700793          	li	a5,55
   16b42:	e298                	sd	a4,0(a3)
   16b44:	6418                	ld	a4,8(s0)
   16b46:	e698                	sd	a4,8(a3)
   16b48:	24c7e063          	bltu	a5,a2,16d88 <_realloc_r+0x31e>
   16b4c:	01040713          	addi	a4,s0,16
   16b50:	01068793          	addi	a5,a3,16
   16b54:	6310                	ld	a2,0(a4)
   16b56:	e390                	sd	a2,0(a5)
   16b58:	6710                	ld	a2,8(a4)
   16b5a:	e790                	sd	a2,8(a5)
   16b5c:	6b18                	ld	a4,16(a4)
   16b5e:	eb98                	sd	a4,16(a5)
   16b60:	85a2                	mv	a1,s0
   16b62:	8526                	mv	a0,s1
   16b64:	e036                	sd	a3,0(sp)
   16b66:	9f0fa0ef          	jal	10d56 <_free_r>
   16b6a:	8526                	mv	a0,s1
   16b6c:	a6ffa0ef          	jal	115da <__malloc_unlock>
   16b70:	6682                	ld	a3,0(sp)
   16b72:	70e2                	ld	ra,56(sp)
   16b74:	7442                	ld	s0,48(sp)
   16b76:	74a2                	ld	s1,40(sp)
   16b78:	8536                	mv	a0,a3
   16b7a:	6121                	addi	sp,sp,64
   16b7c:	8082                	ret
   16b7e:	6d10                	ld	a2,24(a0)
   16b80:	690c                	ld	a1,16(a0)
   16b82:	87b6                	mv	a5,a3
   16b84:	ed90                	sd	a2,24(a1)
   16b86:	ea0c                	sd	a1,16(a2)
   16b88:	0088b683          	ld	a3,8(a7)
   16b8c:	40e78533          	sub	a0,a5,a4
   16b90:	45fd                	li	a1,31
   16b92:	8a85                	andi	a3,a3,1
   16b94:	00f88633          	add	a2,a7,a5
   16b98:	04a5e763          	bltu	a1,a0,16be6 <_realloc_r+0x17c>
   16b9c:	8edd                	or	a3,a3,a5
   16b9e:	00d8b423          	sd	a3,8(a7)
   16ba2:	661c                	ld	a5,8(a2)
   16ba4:	0017e793          	ori	a5,a5,1
   16ba8:	e61c                	sd	a5,8(a2)
   16baa:	8526                	mv	a0,s1
   16bac:	a2ffa0ef          	jal	115da <__malloc_unlock>
   16bb0:	86a2                	mv	a3,s0
   16bb2:	70e2                	ld	ra,56(sp)
   16bb4:	7442                	ld	s0,48(sp)
   16bb6:	74a2                	ld	s1,40(sp)
   16bb8:	8536                	mv	a0,a3
   16bba:	6121                	addi	sp,sp,64
   16bbc:	8082                	ret
   16bbe:	01f6d793          	srli	a5,a3,0x1f
   16bc2:	ff06f713          	andi	a4,a3,-16
   16bc6:	00f037b3          	snez	a5,a5
   16bca:	00b736b3          	sltu	a3,a4,a1
   16bce:	8fd5                	or	a5,a5,a3
   16bd0:	ec0787e3          	beqz	a5,16a9e <_realloc_r+0x34>
   16bd4:	70e2                	ld	ra,56(sp)
   16bd6:	7442                	ld	s0,48(sp)
   16bd8:	47b1                	li	a5,12
   16bda:	c09c                	sw	a5,0(s1)
   16bdc:	4681                	li	a3,0
   16bde:	74a2                	ld	s1,40(sp)
   16be0:	8536                	mv	a0,a3
   16be2:	6121                	addi	sp,sp,64
   16be4:	8082                	ret
   16be6:	8ed9                	or	a3,a3,a4
   16be8:	00d8b423          	sd	a3,8(a7)
   16bec:	00e885b3          	add	a1,a7,a4
   16bf0:	00156513          	ori	a0,a0,1
   16bf4:	e588                	sd	a0,8(a1)
   16bf6:	661c                	ld	a5,8(a2)
   16bf8:	05c1                	addi	a1,a1,16
   16bfa:	8526                	mv	a0,s1
   16bfc:	0017e793          	ori	a5,a5,1
   16c00:	e61c                	sd	a5,8(a2)
   16c02:	954fa0ef          	jal	10d56 <_free_r>
   16c06:	b755                	j	16baa <_realloc_r+0x140>
   16c08:	8a05                	andi	a2,a2,1
   16c0a:	ee0619e3          	bnez	a2,16afc <_realloc_r+0x92>
   16c0e:	ff043303          	ld	t1,-16(s0)
   16c12:	40688333          	sub	t1,a7,t1
   16c16:	00833603          	ld	a2,8(t1)
   16c1a:	9a71                	andi	a2,a2,-4
   16c1c:	bde1                	j	16af4 <_realloc_r+0x8a>
   16c1e:	85b2                	mv	a1,a2
   16c20:	b6cfa06f          	j	10f8c <_malloc_r>
   16c24:	9af1                	andi	a3,a3,-4
   16c26:	96be                	add	a3,a3,a5
   16c28:	02070513          	addi	a0,a4,32
   16c2c:	18a6d663          	bge	a3,a0,16db8 <_realloc_r+0x34e>
   16c30:	8a05                	andi	a2,a2,1
   16c32:	ec0615e3          	bnez	a2,16afc <_realloc_r+0x92>
   16c36:	ff043303          	ld	t1,-16(s0)
   16c3a:	40688333          	sub	t1,a7,t1
   16c3e:	00833603          	ld	a2,8(t1)
   16c42:	9a71                	andi	a2,a2,-4
   16c44:	00c68833          	add	a6,a3,a2
   16c48:	eaa846e3          	blt	a6,a0,16af4 <_realloc_r+0x8a>
   16c4c:	01833683          	ld	a3,24(t1)
   16c50:	01033583          	ld	a1,16(t1)
   16c54:	ff878613          	addi	a2,a5,-8
   16c58:	04800513          	li	a0,72
   16c5c:	ed94                	sd	a3,24(a1)
   16c5e:	ea8c                	sd	a1,16(a3)
   16c60:	01030693          	addi	a3,t1,16
   16c64:	1ec56663          	bltu	a0,a2,16e50 <_realloc_r+0x3e6>
   16c68:	02700593          	li	a1,39
   16c6c:	87b6                	mv	a5,a3
   16c6e:	00c5ff63          	bgeu	a1,a2,16c8c <_realloc_r+0x222>
   16c72:	600c                	ld	a1,0(s0)
   16c74:	03700793          	li	a5,55
   16c78:	00b33823          	sd	a1,16(t1)
   16c7c:	640c                	ld	a1,8(s0)
   16c7e:	00b33c23          	sd	a1,24(t1)
   16c82:	20c7e363          	bltu	a5,a2,16e88 <_realloc_r+0x41e>
   16c86:	0441                	addi	s0,s0,16
   16c88:	02030793          	addi	a5,t1,32
   16c8c:	6010                	ld	a2,0(s0)
   16c8e:	e390                	sd	a2,0(a5)
   16c90:	6410                	ld	a2,8(s0)
   16c92:	e790                	sd	a2,8(a5)
   16c94:	6810                	ld	a2,16(s0)
   16c96:	eb90                	sd	a2,16(a5)
   16c98:	00e30633          	add	a2,t1,a4
   16c9c:	40e807b3          	sub	a5,a6,a4
   16ca0:	00ce3823          	sd	a2,16(t3)
   16ca4:	0017e793          	ori	a5,a5,1
   16ca8:	e61c                	sd	a5,8(a2)
   16caa:	00833783          	ld	a5,8(t1)
   16cae:	8526                	mv	a0,s1
   16cb0:	e036                	sd	a3,0(sp)
   16cb2:	8b85                	andi	a5,a5,1
   16cb4:	8fd9                	or	a5,a5,a4
   16cb6:	00f33423          	sd	a5,8(t1)
   16cba:	921fa0ef          	jal	115da <__malloc_unlock>
   16cbe:	6682                	ld	a3,0(sp)
   16cc0:	bdcd                	j	16bb2 <_realloc_r+0x148>
   16cc2:	ff853683          	ld	a3,-8(a0)
   16cc6:	9af1                	andi	a3,a3,-4
   16cc8:	97b6                	add	a5,a5,a3
   16cca:	bd7d                	j	16b88 <_realloc_r+0x11e>
   16ccc:	01833683          	ld	a3,24(t1)
   16cd0:	01033583          	ld	a1,16(t1)
   16cd4:	ff878613          	addi	a2,a5,-8
   16cd8:	04800513          	li	a0,72
   16cdc:	ed94                	sd	a3,24(a1)
   16cde:	ea8c                	sd	a1,16(a3)
   16ce0:	01030793          	addi	a5,t1,16
   16ce4:	0ac56d63          	bltu	a0,a2,16d9e <_realloc_r+0x334>
   16ce8:	02700593          	li	a1,39
   16cec:	86be                	mv	a3,a5
   16cee:	00c5ff63          	bgeu	a1,a2,16d0c <_realloc_r+0x2a2>
   16cf2:	600c                	ld	a1,0(s0)
   16cf4:	03700693          	li	a3,55
   16cf8:	00b33823          	sd	a1,16(t1)
   16cfc:	640c                	ld	a1,8(s0)
   16cfe:	00b33c23          	sd	a1,24(t1)
   16d02:	0ec6ec63          	bltu	a3,a2,16dfa <_realloc_r+0x390>
   16d06:	0441                	addi	s0,s0,16
   16d08:	02030693          	addi	a3,t1,32
   16d0c:	6010                	ld	a2,0(s0)
   16d0e:	e290                	sd	a2,0(a3)
   16d10:	6410                	ld	a2,8(s0)
   16d12:	e690                	sd	a2,8(a3)
   16d14:	6810                	ld	a2,16(s0)
   16d16:	ea90                	sd	a2,16(a3)
   16d18:	843e                	mv	s0,a5
   16d1a:	889a                	mv	a7,t1
   16d1c:	87c2                	mv	a5,a6
   16d1e:	b5ad                	j	16b88 <_realloc_r+0x11e>
   16d20:	85a2                	mv	a1,s0
   16d22:	e02a                	sd	a0,0(sp)
   16d24:	b56fd0ef          	jal	1407a <memmove>
   16d28:	6682                	ld	a3,0(sp)
   16d2a:	bd1d                	j	16b60 <_realloc_r+0xf6>
   16d2c:	6d0c                	ld	a1,24(a0)
   16d2e:	6908                	ld	a0,16(a0)
   16d30:	ff878613          	addi	a2,a5,-8
   16d34:	04800813          	li	a6,72
   16d38:	ed0c                	sd	a1,24(a0)
   16d3a:	e988                	sd	a0,16(a1)
   16d3c:	01033503          	ld	a0,16(t1)
   16d40:	01833583          	ld	a1,24(t1)
   16d44:	01030793          	addi	a5,t1,16
   16d48:	ed0c                	sd	a1,24(a0)
   16d4a:	e988                	sd	a0,16(a1)
   16d4c:	08c86a63          	bltu	a6,a2,16de0 <_realloc_r+0x376>
   16d50:	02700513          	li	a0,39
   16d54:	85be                	mv	a1,a5
   16d56:	00c57f63          	bgeu	a0,a2,16d74 <_realloc_r+0x30a>
   16d5a:	6008                	ld	a0,0(s0)
   16d5c:	03700593          	li	a1,55
   16d60:	00a33823          	sd	a0,16(t1)
   16d64:	6408                	ld	a0,8(s0)
   16d66:	00a33c23          	sd	a0,24(t1)
   16d6a:	0cc5e463          	bltu	a1,a2,16e32 <_realloc_r+0x3c8>
   16d6e:	0441                	addi	s0,s0,16
   16d70:	02030593          	addi	a1,t1,32
   16d74:	6010                	ld	a2,0(s0)
   16d76:	e190                	sd	a2,0(a1)
   16d78:	6410                	ld	a2,8(s0)
   16d7a:	e590                	sd	a2,8(a1)
   16d7c:	6810                	ld	a2,16(s0)
   16d7e:	e990                	sd	a2,16(a1)
   16d80:	843e                	mv	s0,a5
   16d82:	889a                	mv	a7,t1
   16d84:	87b6                	mv	a5,a3
   16d86:	b509                	j	16b88 <_realloc_r+0x11e>
   16d88:	681c                	ld	a5,16(s0)
   16d8a:	ea9c                	sd	a5,16(a3)
   16d8c:	6c1c                	ld	a5,24(s0)
   16d8e:	ee9c                	sd	a5,24(a3)
   16d90:	08b60863          	beq	a2,a1,16e20 <_realloc_r+0x3b6>
   16d94:	02040713          	addi	a4,s0,32
   16d98:	02068793          	addi	a5,a3,32
   16d9c:	bb65                	j	16b54 <_realloc_r+0xea>
   16d9e:	853e                	mv	a0,a5
   16da0:	85a2                	mv	a1,s0
   16da2:	ec1a                	sd	t1,24(sp)
   16da4:	e83a                	sd	a4,16(sp)
   16da6:	e442                	sd	a6,8(sp)
   16da8:	e03e                	sd	a5,0(sp)
   16daa:	ad0fd0ef          	jal	1407a <memmove>
   16dae:	6782                	ld	a5,0(sp)
   16db0:	6822                	ld	a6,8(sp)
   16db2:	6742                	ld	a4,16(sp)
   16db4:	6362                	ld	t1,24(sp)
   16db6:	b78d                	j	16d18 <_realloc_r+0x2ae>
   16db8:	98ba                	add	a7,a7,a4
   16dba:	40e687b3          	sub	a5,a3,a4
   16dbe:	011e3823          	sd	a7,16(t3)
   16dc2:	0017e793          	ori	a5,a5,1
   16dc6:	00f8b423          	sd	a5,8(a7)
   16dca:	ff843783          	ld	a5,-8(s0)
   16dce:	8526                	mv	a0,s1
   16dd0:	8b85                	andi	a5,a5,1
   16dd2:	8fd9                	or	a5,a5,a4
   16dd4:	fef43c23          	sd	a5,-8(s0)
   16dd8:	803fa0ef          	jal	115da <__malloc_unlock>
   16ddc:	86a2                	mv	a3,s0
   16dde:	bbd1                	j	16bb2 <_realloc_r+0x148>
   16de0:	853e                	mv	a0,a5
   16de2:	85a2                	mv	a1,s0
   16de4:	ec1a                	sd	t1,24(sp)
   16de6:	e83a                	sd	a4,16(sp)
   16de8:	e436                	sd	a3,8(sp)
   16dea:	e03e                	sd	a5,0(sp)
   16dec:	a8efd0ef          	jal	1407a <memmove>
   16df0:	6782                	ld	a5,0(sp)
   16df2:	66a2                	ld	a3,8(sp)
   16df4:	6742                	ld	a4,16(sp)
   16df6:	6362                	ld	t1,24(sp)
   16df8:	b761                	j	16d80 <_realloc_r+0x316>
   16dfa:	6814                	ld	a3,16(s0)
   16dfc:	02d33023          	sd	a3,32(t1)
   16e00:	6c14                	ld	a3,24(s0)
   16e02:	02d33423          	sd	a3,40(t1)
   16e06:	06a60563          	beq	a2,a0,16e70 <_realloc_r+0x406>
   16e0a:	02040413          	addi	s0,s0,32
   16e0e:	03030693          	addi	a3,t1,48
   16e12:	bded                	j	16d0c <_realloc_r+0x2a2>
   16e14:	e02a                	sd	a0,0(sp)
   16e16:	8526                	mv	a0,s1
   16e18:	fc2fa0ef          	jal	115da <__malloc_unlock>
   16e1c:	6682                	ld	a3,0(sp)
   16e1e:	bb51                	j	16bb2 <_realloc_r+0x148>
   16e20:	7010                	ld	a2,32(s0)
   16e22:	03040713          	addi	a4,s0,48
   16e26:	03068793          	addi	a5,a3,48
   16e2a:	f290                	sd	a2,32(a3)
   16e2c:	7410                	ld	a2,40(s0)
   16e2e:	f690                	sd	a2,40(a3)
   16e30:	b315                	j	16b54 <_realloc_r+0xea>
   16e32:	6808                	ld	a0,16(s0)
   16e34:	04800593          	li	a1,72
   16e38:	02a33023          	sd	a0,32(t1)
   16e3c:	6c08                	ld	a0,24(s0)
   16e3e:	02a33423          	sd	a0,40(t1)
   16e42:	06b60063          	beq	a2,a1,16ea2 <_realloc_r+0x438>
   16e46:	02040413          	addi	s0,s0,32
   16e4a:	03030593          	addi	a1,t1,48
   16e4e:	b71d                	j	16d74 <_realloc_r+0x30a>
   16e50:	8536                	mv	a0,a3
   16e52:	85a2                	mv	a1,s0
   16e54:	ec1a                	sd	t1,24(sp)
   16e56:	e83a                	sd	a4,16(sp)
   16e58:	e442                	sd	a6,8(sp)
   16e5a:	e036                	sd	a3,0(sp)
   16e5c:	a1efd0ef          	jal	1407a <memmove>
   16e60:	67ed                	lui	a5,0x1b
   16e62:	6362                	ld	t1,24(sp)
   16e64:	6742                	ld	a4,16(sp)
   16e66:	6822                	ld	a6,8(sp)
   16e68:	6682                	ld	a3,0(sp)
   16e6a:	3e078e13          	addi	t3,a5,992 # 1b3e0 <__malloc_av_>
   16e6e:	b52d                	j	16c98 <_realloc_r+0x22e>
   16e70:	7010                	ld	a2,32(s0)
   16e72:	04030693          	addi	a3,t1,64
   16e76:	03040413          	addi	s0,s0,48
   16e7a:	02c33823          	sd	a2,48(t1)
   16e7e:	ff843603          	ld	a2,-8(s0)
   16e82:	02c33c23          	sd	a2,56(t1)
   16e86:	b559                	j	16d0c <_realloc_r+0x2a2>
   16e88:	681c                	ld	a5,16(s0)
   16e8a:	02f33023          	sd	a5,32(t1)
   16e8e:	6c1c                	ld	a5,24(s0)
   16e90:	02f33423          	sd	a5,40(t1)
   16e94:	02a60363          	beq	a2,a0,16eba <_realloc_r+0x450>
   16e98:	02040413          	addi	s0,s0,32
   16e9c:	03030793          	addi	a5,t1,48
   16ea0:	b3f5                	j	16c8c <_realloc_r+0x222>
   16ea2:	7010                	ld	a2,32(s0)
   16ea4:	04030593          	addi	a1,t1,64
   16ea8:	03040413          	addi	s0,s0,48
   16eac:	02c33823          	sd	a2,48(t1)
   16eb0:	ff843603          	ld	a2,-8(s0)
   16eb4:	02c33c23          	sd	a2,56(t1)
   16eb8:	bd75                	j	16d74 <_realloc_r+0x30a>
   16eba:	7010                	ld	a2,32(s0)
   16ebc:	04030793          	addi	a5,t1,64
   16ec0:	03040413          	addi	s0,s0,48
   16ec4:	02c33823          	sd	a2,48(t1)
   16ec8:	ff843603          	ld	a2,-8(s0)
   16ecc:	02c33c23          	sd	a2,56(t1)
   16ed0:	bb75                	j	16c8c <_realloc_r+0x222>

0000000000016ed2 <__smakebuf_r>:
   16ed2:	01059783          	lh	a5,16(a1)
   16ed6:	0027f713          	andi	a4,a5,2
   16eda:	cb01                	beqz	a4,16eea <__smakebuf_r+0x18>
   16edc:	07758793          	addi	a5,a1,119
   16ee0:	4705                	li	a4,1
   16ee2:	e19c                	sd	a5,0(a1)
   16ee4:	ed9c                	sd	a5,24(a1)
   16ee6:	d198                	sw	a4,32(a1)
   16ee8:	8082                	ret
   16eea:	872e                	mv	a4,a1
   16eec:	01259583          	lh	a1,18(a1)
   16ef0:	7135                	addi	sp,sp,-160
   16ef2:	e922                	sd	s0,144(sp)
   16ef4:	ed06                	sd	ra,152(sp)
   16ef6:	842a                	mv	s0,a0
   16ef8:	0605c863          	bltz	a1,16f68 <__smakebuf_r+0x96>
   16efc:	0830                	addi	a2,sp,24
   16efe:	e03a                	sd	a4,0(sp)
   16f00:	20e000ef          	jal	1710e <_fstat_r>
   16f04:	6702                	ld	a4,0(sp)
   16f06:	04054f63          	bltz	a0,16f64 <__smakebuf_r+0x92>
   16f0a:	40000593          	li	a1,1024
   16f0e:	8522                	mv	a0,s0
   16f10:	e526                	sd	s1,136(sp)
   16f12:	e03a                	sd	a4,0(sp)
   16f14:	44f2                	lw	s1,28(sp)
   16f16:	876fa0ef          	jal	10f8c <_malloc_r>
   16f1a:	6702                	ld	a4,0(sp)
   16f1c:	01071783          	lh	a5,16(a4)
   16f20:	c549                	beqz	a0,16faa <__smakebuf_r+0xd8>
   16f22:	40000693          	li	a3,1024
   16f26:	0807e793          	ori	a5,a5,128
   16f2a:	d314                	sw	a3,32(a4)
   16f2c:	40c4d693          	srai	a3,s1,0xc
   16f30:	00f71823          	sh	a5,16(a4)
   16f34:	e308                	sd	a0,0(a4)
   16f36:	ef08                	sd	a0,24(a4)
   16f38:	8abd                	andi	a3,a3,15
   16f3a:	4609                	li	a2,2
   16f3c:	08c69963          	bne	a3,a2,16fce <__smakebuf_r+0xfc>
   16f40:	01271583          	lh	a1,18(a4)
   16f44:	8522                	mv	a0,s0
   16f46:	e03a                	sd	a4,0(sp)
   16f48:	200000ef          	jal	17148 <_isatty_r>
   16f4c:	6702                	ld	a4,0(sp)
   16f4e:	6685                	lui	a3,0x1
   16f50:	80068693          	addi	a3,a3,-2048 # 800 <exit-0xf920>
   16f54:	01071783          	lh	a5,16(a4)
   16f58:	c92d                	beqz	a0,16fca <__smakebuf_r+0xf8>
   16f5a:	9bf1                	andi	a5,a5,-4
   16f5c:	64aa                	ld	s1,136(sp)
   16f5e:	0017e793          	ori	a5,a5,1
   16f62:	a82d                	j	16f9c <__smakebuf_r+0xca>
   16f64:	01071783          	lh	a5,16(a4)
   16f68:	0807f793          	andi	a5,a5,128
   16f6c:	0017b593          	seqz	a1,a5
   16f70:	40b005b3          	neg	a1,a1
   16f74:	3c05f593          	andi	a1,a1,960
   16f78:	04058593          	addi	a1,a1,64
   16f7c:	8522                	mv	a0,s0
   16f7e:	e43a                	sd	a4,8(sp)
   16f80:	e02e                	sd	a1,0(sp)
   16f82:	80afa0ef          	jal	10f8c <_malloc_r>
   16f86:	6722                	ld	a4,8(sp)
   16f88:	6582                	ld	a1,0(sp)
   16f8a:	01071783          	lh	a5,16(a4)
   16f8e:	cd19                	beqz	a0,16fac <__smakebuf_r+0xda>
   16f90:	0807e793          	ori	a5,a5,128
   16f94:	e308                	sd	a0,0(a4)
   16f96:	ef08                	sd	a0,24(a4)
   16f98:	d30c                	sw	a1,32(a4)
   16f9a:	4681                	li	a3,0
   16f9c:	8fd5                	or	a5,a5,a3
   16f9e:	00f71823          	sh	a5,16(a4)
   16fa2:	60ea                	ld	ra,152(sp)
   16fa4:	644a                	ld	s0,144(sp)
   16fa6:	610d                	addi	sp,sp,160
   16fa8:	8082                	ret
   16faa:	64aa                	ld	s1,136(sp)
   16fac:	2007f693          	andi	a3,a5,512
   16fb0:	faed                	bnez	a3,16fa2 <__smakebuf_r+0xd0>
   16fb2:	9bf1                	andi	a5,a5,-4
   16fb4:	07770693          	addi	a3,a4,119
   16fb8:	0027e793          	ori	a5,a5,2
   16fbc:	4605                	li	a2,1
   16fbe:	00f71823          	sh	a5,16(a4)
   16fc2:	e314                	sd	a3,0(a4)
   16fc4:	ef14                	sd	a3,24(a4)
   16fc6:	d310                	sw	a2,32(a4)
   16fc8:	bfe9                	j	16fa2 <__smakebuf_r+0xd0>
   16fca:	64aa                	ld	s1,136(sp)
   16fcc:	bfc1                	j	16f9c <__smakebuf_r+0xca>
   16fce:	6685                	lui	a3,0x1
   16fd0:	64aa                	ld	s1,136(sp)
   16fd2:	80068693          	addi	a3,a3,-2048 # 800 <exit-0xf920>
   16fd6:	b7d9                	j	16f9c <__smakebuf_r+0xca>

0000000000016fd8 <__swhatbuf_r>:
   16fd8:	87ae                	mv	a5,a1
   16fda:	01259583          	lh	a1,18(a1)
   16fde:	8732                	mv	a4,a2
   16fe0:	0605c163          	bltz	a1,17042 <__swhatbuf_r+0x6a>
   16fe4:	7135                	addi	sp,sp,-160
   16fe6:	e832                	sd	a2,16(sp)
   16fe8:	1030                	addi	a2,sp,40
   16fea:	ec36                	sd	a3,24(sp)
   16fec:	e43e                	sd	a5,8(sp)
   16fee:	ed06                	sd	ra,152(sp)
   16ff0:	11e000ef          	jal	1710e <_fstat_r>
   16ff4:	67a2                	ld	a5,8(sp)
   16ff6:	6742                	ld	a4,16(sp)
   16ff8:	66e2                	ld	a3,24(sp)
   16ffa:	02054363          	bltz	a0,17020 <__swhatbuf_r+0x48>
   16ffe:	57b2                	lw	a5,44(sp)
   17000:	65bd                	lui	a1,0xf
   17002:	6609                	lui	a2,0x2
   17004:	8fed                	and	a5,a5,a1
   17006:	8f91                	sub	a5,a5,a2
   17008:	6505                	lui	a0,0x1
   1700a:	0017b793          	seqz	a5,a5
   1700e:	80050513          	addi	a0,a0,-2048 # 800 <exit-0xf920>
   17012:	40000613          	li	a2,1024
   17016:	60ea                	ld	ra,152(sp)
   17018:	c29c                	sw	a5,0(a3)
   1701a:	e310                	sd	a2,0(a4)
   1701c:	610d                	addi	sp,sp,160
   1701e:	8082                	ret
   17020:	0107d783          	lhu	a5,16(a5)
   17024:	40000613          	li	a2,1024
   17028:	4501                	li	a0,0
   1702a:	0807f793          	andi	a5,a5,128
   1702e:	d7e5                	beqz	a5,17016 <__swhatbuf_r+0x3e>
   17030:	60ea                	ld	ra,152(sp)
   17032:	4781                	li	a5,0
   17034:	c29c                	sw	a5,0(a3)
   17036:	04000613          	li	a2,64
   1703a:	e310                	sd	a2,0(a4)
   1703c:	4501                	li	a0,0
   1703e:	610d                	addi	sp,sp,160
   17040:	8082                	ret
   17042:	0107d783          	lhu	a5,16(a5)
   17046:	40000613          	li	a2,1024
   1704a:	4501                	li	a0,0
   1704c:	0807f793          	andi	a5,a5,128
   17050:	c789                	beqz	a5,1705a <__swhatbuf_r+0x82>
   17052:	4781                	li	a5,0
   17054:	04000613          	li	a2,64
   17058:	4501                	li	a0,0
   1705a:	c29c                	sw	a5,0(a3)
   1705c:	e310                	sd	a2,0(a4)
   1705e:	8082                	ret

0000000000017060 <_setlocale_r>:
   17060:	c21d                	beqz	a2,17086 <_setlocale_r+0x26>
   17062:	65e9                	lui	a1,0x1a
   17064:	1101                	addi	sp,sp,-32
   17066:	ae858593          	addi	a1,a1,-1304 # 19ae8 <__clzdi2+0x18a>
   1706a:	8532                	mv	a0,a2
   1706c:	e822                	sd	s0,16(sp)
   1706e:	ec06                	sd	ra,24(sp)
   17070:	8432                	mv	s0,a2
   17072:	10c000ef          	jal	1717e <strcmp>
   17076:	67e9                	lui	a5,0x1a
   17078:	e919                	bnez	a0,1708e <_setlocale_r+0x2e>
   1707a:	ae078513          	addi	a0,a5,-1312 # 19ae0 <__clzdi2+0x182>
   1707e:	60e2                	ld	ra,24(sp)
   17080:	6442                	ld	s0,16(sp)
   17082:	6105                	addi	sp,sp,32
   17084:	8082                	ret
   17086:	67e9                	lui	a5,0x1a
   17088:	ae078513          	addi	a0,a5,-1312 # 19ae0 <__clzdi2+0x182>
   1708c:	8082                	ret
   1708e:	ae078593          	addi	a1,a5,-1312
   17092:	8522                	mv	a0,s0
   17094:	e43e                	sd	a5,8(sp)
   17096:	0e8000ef          	jal	1717e <strcmp>
   1709a:	67a2                	ld	a5,8(sp)
   1709c:	dd79                	beqz	a0,1707a <_setlocale_r+0x1a>
   1709e:	65e9                	lui	a1,0x1a
   170a0:	8522                	mv	a0,s0
   170a2:	a0858593          	addi	a1,a1,-1528 # 19a08 <__clzdi2+0xaa>
   170a6:	0d8000ef          	jal	1717e <strcmp>
   170aa:	872a                	mv	a4,a0
   170ac:	4501                	li	a0,0
   170ae:	fb61                	bnez	a4,1707e <_setlocale_r+0x1e>
   170b0:	67a2                	ld	a5,8(sp)
   170b2:	b7e1                	j	1707a <_setlocale_r+0x1a>

00000000000170b4 <__locale_mb_cur_max>:
   170b4:	1381c503          	lbu	a0,312(gp) # 1bd50 <__global_pointer$+0x138>
   170b8:	8082                	ret

00000000000170ba <setlocale>:
   170ba:	c19d                	beqz	a1,170e0 <setlocale+0x26>
   170bc:	1101                	addi	sp,sp,-32
   170be:	e822                	sd	s0,16(sp)
   170c0:	852e                	mv	a0,a1
   170c2:	842e                	mv	s0,a1
   170c4:	65e9                	lui	a1,0x1a
   170c6:	ae858593          	addi	a1,a1,-1304 # 19ae8 <__clzdi2+0x18a>
   170ca:	ec06                	sd	ra,24(sp)
   170cc:	0b2000ef          	jal	1717e <strcmp>
   170d0:	67e9                	lui	a5,0x1a
   170d2:	e919                	bnez	a0,170e8 <setlocale+0x2e>
   170d4:	ae078513          	addi	a0,a5,-1312 # 19ae0 <__clzdi2+0x182>
   170d8:	60e2                	ld	ra,24(sp)
   170da:	6442                	ld	s0,16(sp)
   170dc:	6105                	addi	sp,sp,32
   170de:	8082                	ret
   170e0:	67e9                	lui	a5,0x1a
   170e2:	ae078513          	addi	a0,a5,-1312 # 19ae0 <__clzdi2+0x182>
   170e6:	8082                	ret
   170e8:	ae078593          	addi	a1,a5,-1312
   170ec:	8522                	mv	a0,s0
   170ee:	e43e                	sd	a5,8(sp)
   170f0:	08e000ef          	jal	1717e <strcmp>
   170f4:	67a2                	ld	a5,8(sp)
   170f6:	dd79                	beqz	a0,170d4 <setlocale+0x1a>
   170f8:	65e9                	lui	a1,0x1a
   170fa:	8522                	mv	a0,s0
   170fc:	a0858593          	addi	a1,a1,-1528 # 19a08 <__clzdi2+0xaa>
   17100:	07e000ef          	jal	1717e <strcmp>
   17104:	872a                	mv	a4,a0
   17106:	4501                	li	a0,0
   17108:	fb61                	bnez	a4,170d8 <setlocale+0x1e>
   1710a:	67a2                	ld	a5,8(sp)
   1710c:	b7e1                	j	170d4 <setlocale+0x1a>

000000000001710e <_fstat_r>:
   1710e:	1101                	addi	sp,sp,-32
   17110:	87ae                	mv	a5,a1
   17112:	e822                	sd	s0,16(sp)
   17114:	e426                	sd	s1,8(sp)
   17116:	85b2                	mv	a1,a2
   17118:	84aa                	mv	s1,a0
   1711a:	853e                	mv	a0,a5
   1711c:	ec06                	sd	ra,24(sp)
   1711e:	2001ac23          	sw	zero,536(gp) # 1be30 <errno>
   17122:	476010ef          	jal	18598 <_fstat>
   17126:	57fd                	li	a5,-1
   17128:	00f50763          	beq	a0,a5,17136 <_fstat_r+0x28>
   1712c:	60e2                	ld	ra,24(sp)
   1712e:	6442                	ld	s0,16(sp)
   17130:	64a2                	ld	s1,8(sp)
   17132:	6105                	addi	sp,sp,32
   17134:	8082                	ret
   17136:	2181a783          	lw	a5,536(gp) # 1be30 <errno>
   1713a:	dbed                	beqz	a5,1712c <_fstat_r+0x1e>
   1713c:	60e2                	ld	ra,24(sp)
   1713e:	6442                	ld	s0,16(sp)
   17140:	c09c                	sw	a5,0(s1)
   17142:	64a2                	ld	s1,8(sp)
   17144:	6105                	addi	sp,sp,32
   17146:	8082                	ret

0000000000017148 <_isatty_r>:
   17148:	1101                	addi	sp,sp,-32
   1714a:	e822                	sd	s0,16(sp)
   1714c:	e426                	sd	s1,8(sp)
   1714e:	84aa                	mv	s1,a0
   17150:	852e                	mv	a0,a1
   17152:	ec06                	sd	ra,24(sp)
   17154:	2001ac23          	sw	zero,536(gp) # 1be30 <errno>
   17158:	486010ef          	jal	185de <_isatty>
   1715c:	57fd                	li	a5,-1
   1715e:	00f50763          	beq	a0,a5,1716c <_isatty_r+0x24>
   17162:	60e2                	ld	ra,24(sp)
   17164:	6442                	ld	s0,16(sp)
   17166:	64a2                	ld	s1,8(sp)
   17168:	6105                	addi	sp,sp,32
   1716a:	8082                	ret
   1716c:	2181a783          	lw	a5,536(gp) # 1be30 <errno>
   17170:	dbed                	beqz	a5,17162 <_isatty_r+0x1a>
   17172:	60e2                	ld	ra,24(sp)
   17174:	6442                	ld	s0,16(sp)
   17176:	c09c                	sw	a5,0(s1)
   17178:	64a2                	ld	s1,8(sp)
   1717a:	6105                	addi	sp,sp,32
   1717c:	8082                	ret

000000000001717e <strcmp>:
   1717e:	53fd                	li	t2,-1
   17180:	00005797          	auipc	a5,0x5
   17184:	c807b783          	ld	a5,-896(a5) # 1be00 <mask>
   17188:	6110                	ld	a2,0(a0)
   1718a:	6194                	ld	a3,0(a1)
   1718c:	00f67733          	and	a4,a2,a5
   17190:	00f66333          	or	t1,a2,a5
   17194:	973e                	add	a4,a4,a5
   17196:	00676733          	or	a4,a4,t1
   1719a:	0a771963          	bne	a4,t2,1724c <strcmp+0xce>
   1719e:	02d61e63          	bne	a2,a3,171da <strcmp+0x5c>
   171a2:	6510                	ld	a2,8(a0)
   171a4:	6594                	ld	a3,8(a1)
   171a6:	00f67733          	and	a4,a2,a5
   171aa:	00f66333          	or	t1,a2,a5
   171ae:	973e                	add	a4,a4,a5
   171b0:	00676733          	or	a4,a4,t1
   171b4:	08771a63          	bne	a4,t2,17248 <strcmp+0xca>
   171b8:	02d61163          	bne	a2,a3,171da <strcmp+0x5c>
   171bc:	6910                	ld	a2,16(a0)
   171be:	6994                	ld	a3,16(a1)
   171c0:	00f67733          	and	a4,a2,a5
   171c4:	00f66333          	or	t1,a2,a5
   171c8:	973e                	add	a4,a4,a5
   171ca:	00676733          	or	a4,a4,t1
   171ce:	08771363          	bne	a4,t2,17254 <strcmp+0xd6>
   171d2:	0561                	addi	a0,a0,24
   171d4:	05e1                	addi	a1,a1,24
   171d6:	fad609e3          	beq	a2,a3,17188 <strcmp+0xa>
   171da:	03061713          	slli	a4,a2,0x30
   171de:	03069793          	slli	a5,a3,0x30
   171e2:	02f71863          	bne	a4,a5,17212 <strcmp+0x94>
   171e6:	02061713          	slli	a4,a2,0x20
   171ea:	02069793          	slli	a5,a3,0x20
   171ee:	02f71263          	bne	a4,a5,17212 <strcmp+0x94>
   171f2:	01061713          	slli	a4,a2,0x10
   171f6:	01069793          	slli	a5,a3,0x10
   171fa:	00f71c63          	bne	a4,a5,17212 <strcmp+0x94>
   171fe:	03065713          	srli	a4,a2,0x30
   17202:	0306d793          	srli	a5,a3,0x30
   17206:	40f70533          	sub	a0,a4,a5
   1720a:	0ff57593          	zext.b	a1,a0
   1720e:	e991                	bnez	a1,17222 <strcmp+0xa4>
   17210:	8082                	ret
   17212:	9341                	srli	a4,a4,0x30
   17214:	93c1                	srli	a5,a5,0x30
   17216:	40f70533          	sub	a0,a4,a5
   1721a:	0ff57593          	zext.b	a1,a0
   1721e:	e191                	bnez	a1,17222 <strcmp+0xa4>
   17220:	8082                	ret
   17222:	0ff77713          	zext.b	a4,a4
   17226:	0ff7f793          	zext.b	a5,a5
   1722a:	40f70533          	sub	a0,a4,a5
   1722e:	8082                	ret
   17230:	00054603          	lbu	a2,0(a0)
   17234:	0005c683          	lbu	a3,0(a1)
   17238:	0505                	addi	a0,a0,1
   1723a:	0585                	addi	a1,a1,1
   1723c:	00d61363          	bne	a2,a3,17242 <strcmp+0xc4>
   17240:	fa65                	bnez	a2,17230 <strcmp+0xb2>
   17242:	40d60533          	sub	a0,a2,a3
   17246:	8082                	ret
   17248:	0521                	addi	a0,a0,8
   1724a:	05a1                	addi	a1,a1,8
   1724c:	fed612e3          	bne	a2,a3,17230 <strcmp+0xb2>
   17250:	4501                	li	a0,0
   17252:	8082                	ret
   17254:	0541                	addi	a0,a0,16
   17256:	05c1                	addi	a1,a1,16
   17258:	fcd61ce3          	bne	a2,a3,17230 <strcmp+0xb2>
   1725c:	4501                	li	a0,0
   1725e:	8082                	ret

0000000000017260 <__assert_func>:
   17260:	1f81b783          	ld	a5,504(gp) # 1be10 <_impure_ptr>
   17264:	1141                	addi	sp,sp,-16
   17266:	8832                	mv	a6,a2
   17268:	e406                	sd	ra,8(sp)
   1726a:	832a                	mv	t1,a0
   1726c:	872e                	mv	a4,a1
   1726e:	6f88                	ld	a0,24(a5)
   17270:	8636                	mv	a2,a3
   17272:	00080d63          	beqz	a6,1728c <__assert_func+0x2c>
   17276:	67e9                	lui	a5,0x1a
   17278:	af878793          	addi	a5,a5,-1288 # 19af8 <__clzdi2+0x19a>
   1727c:	65e9                	lui	a1,0x1a
   1727e:	869a                	mv	a3,t1
   17280:	b0858593          	addi	a1,a1,-1272 # 19b08 <__clzdi2+0x1aa>
   17284:	150000ef          	jal	173d4 <fiprintf>
   17288:	783000ef          	jal	1820a <abort>
   1728c:	67e9                	lui	a5,0x1a
   1728e:	a0878793          	addi	a5,a5,-1528 # 19a08 <__clzdi2+0xaa>
   17292:	883e                	mv	a6,a5
   17294:	b7e5                	j	1727c <__assert_func+0x1c>

0000000000017296 <__assert>:
   17296:	1141                	addi	sp,sp,-16
   17298:	86b2                	mv	a3,a2
   1729a:	4601                	li	a2,0
   1729c:	e406                	sd	ra,8(sp)
   1729e:	fc3ff0ef          	jal	17260 <__assert_func>

00000000000172a2 <_calloc_r>:
   172a2:	02c5b7b3          	mulhu	a5,a1,a2
   172a6:	1101                	addi	sp,sp,-32
   172a8:	ec06                	sd	ra,24(sp)
   172aa:	02c585b3          	mul	a1,a1,a2
   172ae:	efb5                	bnez	a5,1732a <_calloc_r+0x88>
   172b0:	cddf90ef          	jal	10f8c <_malloc_r>
   172b4:	87aa                	mv	a5,a0
   172b6:	c521                	beqz	a0,172fe <_calloc_r+0x5c>
   172b8:	ff853603          	ld	a2,-8(a0)
   172bc:	04800693          	li	a3,72
   172c0:	9a71                	andi	a2,a2,-4
   172c2:	1661                	addi	a2,a2,-8 # 1ff8 <exit-0xe128>
   172c4:	04c6e163          	bltu	a3,a2,17306 <_calloc_r+0x64>
   172c8:	02700593          	li	a1,39
   172cc:	872a                	mv	a4,a0
   172ce:	02c5f263          	bgeu	a1,a2,172f2 <_calloc_r+0x50>
   172d2:	00053023          	sd	zero,0(a0)
   172d6:	00053423          	sd	zero,8(a0)
   172da:	03700713          	li	a4,55
   172de:	02c77d63          	bgeu	a4,a2,17318 <_calloc_r+0x76>
   172e2:	00053823          	sd	zero,16(a0)
   172e6:	00053c23          	sd	zero,24(a0)
   172ea:	02050713          	addi	a4,a0,32
   172ee:	04d60763          	beq	a2,a3,1733c <_calloc_r+0x9a>
   172f2:	00073023          	sd	zero,0(a4)
   172f6:	00073423          	sd	zero,8(a4)
   172fa:	00073823          	sd	zero,16(a4)
   172fe:	60e2                	ld	ra,24(sp)
   17300:	853e                	mv	a0,a5
   17302:	6105                	addi	sp,sp,32
   17304:	8082                	ret
   17306:	4581                	li	a1,0
   17308:	e42a                	sd	a0,8(sp)
   1730a:	e66f90ef          	jal	10970 <memset>
   1730e:	67a2                	ld	a5,8(sp)
   17310:	60e2                	ld	ra,24(sp)
   17312:	853e                	mv	a0,a5
   17314:	6105                	addi	sp,sp,32
   17316:	8082                	ret
   17318:	01050713          	addi	a4,a0,16
   1731c:	00073023          	sd	zero,0(a4)
   17320:	00073423          	sd	zero,8(a4)
   17324:	00073823          	sd	zero,16(a4)
   17328:	bfd9                	j	172fe <_calloc_r+0x5c>
   1732a:	6db000ef          	jal	18204 <__errno>
   1732e:	60e2                	ld	ra,24(sp)
   17330:	47b1                	li	a5,12
   17332:	c11c                	sw	a5,0(a0)
   17334:	4781                	li	a5,0
   17336:	853e                	mv	a0,a5
   17338:	6105                	addi	sp,sp,32
   1733a:	8082                	ret
   1733c:	02053023          	sd	zero,32(a0)
   17340:	02053423          	sd	zero,40(a0)
   17344:	03050713          	addi	a4,a0,48
   17348:	b76d                	j	172f2 <_calloc_r+0x50>

000000000001734a <_mbtowc_r>:
   1734a:	0c01b783          	ld	a5,192(gp) # 1bcd8 <__global_pointer$+0xc0>
   1734e:	8782                	jr	a5

0000000000017350 <__ascii_mbtowc>:
   17350:	cd89                	beqz	a1,1736a <__ascii_mbtowc+0x1a>
   17352:	4501                	li	a0,0
   17354:	ca11                	beqz	a2,17368 <__ascii_mbtowc+0x18>
   17356:	ca85                	beqz	a3,17386 <__ascii_mbtowc+0x36>
   17358:	00064783          	lbu	a5,0(a2)
   1735c:	c19c                	sw	a5,0(a1)
   1735e:	00064503          	lbu	a0,0(a2)
   17362:	00a03533          	snez	a0,a0
   17366:	8082                	ret
   17368:	8082                	ret
   1736a:	1141                	addi	sp,sp,-16
   1736c:	006c                	addi	a1,sp,12
   1736e:	4501                	li	a0,0
   17370:	ca09                	beqz	a2,17382 <__ascii_mbtowc+0x32>
   17372:	ce81                	beqz	a3,1738a <__ascii_mbtowc+0x3a>
   17374:	00064783          	lbu	a5,0(a2)
   17378:	c19c                	sw	a5,0(a1)
   1737a:	00064503          	lbu	a0,0(a2)
   1737e:	00a03533          	snez	a0,a0
   17382:	0141                	addi	sp,sp,16
   17384:	8082                	ret
   17386:	5579                	li	a0,-2
   17388:	8082                	ret
   1738a:	5579                	li	a0,-2
   1738c:	bfdd                	j	17382 <__ascii_mbtowc+0x32>

000000000001738e <_wctomb_r>:
   1738e:	0b81b783          	ld	a5,184(gp) # 1bcd0 <__global_pointer$+0xb8>
   17392:	8782                	jr	a5

0000000000017394 <__ascii_wctomb>:
   17394:	c989                	beqz	a1,173a6 <__ascii_wctomb+0x12>
   17396:	0ff00793          	li	a5,255
   1739a:	00c7e863          	bltu	a5,a2,173aa <__ascii_wctomb+0x16>
   1739e:	00c58023          	sb	a2,0(a1)
   173a2:	4505                	li	a0,1
   173a4:	8082                	ret
   173a6:	4501                	li	a0,0
   173a8:	8082                	ret
   173aa:	08a00793          	li	a5,138
   173ae:	c11c                	sw	a5,0(a0)
   173b0:	557d                	li	a0,-1
   173b2:	8082                	ret

00000000000173b4 <_fiprintf_r>:
   173b4:	715d                	addi	sp,sp,-80
   173b6:	02810313          	addi	t1,sp,40
   173ba:	f436                	sd	a3,40(sp)
   173bc:	869a                	mv	a3,t1
   173be:	ec06                	sd	ra,24(sp)
   173c0:	f83a                	sd	a4,48(sp)
   173c2:	fc3e                	sd	a5,56(sp)
   173c4:	e0c2                	sd	a6,64(sp)
   173c6:	e4c6                	sd	a7,72(sp)
   173c8:	e41a                	sd	t1,8(sp)
   173ca:	038000ef          	jal	17402 <_vfiprintf_r>
   173ce:	60e2                	ld	ra,24(sp)
   173d0:	6161                	addi	sp,sp,80
   173d2:	8082                	ret

00000000000173d4 <fiprintf>:
   173d4:	715d                	addi	sp,sp,-80
   173d6:	8eaa                	mv	t4,a0
   173d8:	1f81b503          	ld	a0,504(gp) # 1be10 <_impure_ptr>
   173dc:	8e2e                	mv	t3,a1
   173de:	02010313          	addi	t1,sp,32
   173e2:	f032                	sd	a2,32(sp)
   173e4:	f436                	sd	a3,40(sp)
   173e6:	85f6                	mv	a1,t4
   173e8:	8672                	mv	a2,t3
   173ea:	869a                	mv	a3,t1
   173ec:	ec06                	sd	ra,24(sp)
   173ee:	f83a                	sd	a4,48(sp)
   173f0:	fc3e                	sd	a5,56(sp)
   173f2:	e0c2                	sd	a6,64(sp)
   173f4:	e4c6                	sd	a7,72(sp)
   173f6:	e41a                	sd	t1,8(sp)
   173f8:	00a000ef          	jal	17402 <_vfiprintf_r>
   173fc:	60e2                	ld	ra,24(sp)
   173fe:	6161                	addi	sp,sp,80
   17400:	8082                	ret

0000000000017402 <_vfiprintf_r>:
   17402:	7145                	addi	sp,sp,-464
   17404:	f74e                	sd	s3,424(sp)
   17406:	e362                	sd	s8,384(sp)
   17408:	f6ee                	sd	s11,360(sp)
   1740a:	e786                	sd	ra,456(sp)
   1740c:	e02a                	sd	a0,0(sp)
   1740e:	8db2                	mv	s11,a2
   17410:	8c36                	mv	s8,a3
   17412:	89ae                	mv	s3,a1
   17414:	c501                	beqz	a0,1741c <_vfiprintf_r+0x1a>
   17416:	653c                	ld	a5,72(a0)
   17418:	36078ae3          	beqz	a5,17f8c <_vfiprintf_r+0xb8a>
   1741c:	01099783          	lh	a5,16(s3)
   17420:	0ac9a703          	lw	a4,172(s3)
   17424:	6609                	lui	a2,0x2
   17426:	03279693          	slli	a3,a5,0x32
   1742a:	2606c563          	bltz	a3,17694 <_vfiprintf_r+0x292>
   1742e:	76f9                	lui	a3,0xffffe
   17430:	8fd1                	or	a5,a5,a2
   17432:	16fd                	addi	a3,a3,-1 # ffffffffffffdfff <__BSS_END__+0xfffffffffffe1be7>
   17434:	8f75                	and	a4,a4,a3
   17436:	00f99823          	sh	a5,16(s3)
   1743a:	0107979b          	slliw	a5,a5,0x10
   1743e:	4107d79b          	sraiw	a5,a5,0x10
   17442:	0ae9a623          	sw	a4,172(s3)
   17446:	0087f713          	andi	a4,a5,8
   1744a:	1c070863          	beqz	a4,1761a <_vfiprintf_r+0x218>
   1744e:	0189b703          	ld	a4,24(s3)
   17452:	1c070463          	beqz	a4,1761a <_vfiprintf_r+0x218>
   17456:	8be9                	andi	a5,a5,26
   17458:	4729                	li	a4,10
   1745a:	1ce78b63          	beq	a5,a4,17630 <_vfiprintf_r+0x22e>
   1745e:	6769                	lui	a4,0x1a
   17460:	ef56                	sd	s5,408(sp)
   17462:	e75e                	sd	s7,392(sp)
   17464:	0e010a93          	addi	s5,sp,224
   17468:	6be9                	lui	s7,0x1a
   1746a:	fc470713          	addi	a4,a4,-60 # 19fc4 <_ctype_+0x104>
   1746e:	e3a2                	sd	s0,448(sp)
   17470:	ff26                	sd	s1,440(sp)
   17472:	fb4a                	sd	s2,432(sp)
   17474:	f352                	sd	s4,416(sp)
   17476:	eb5a                	sd	s6,400(sp)
   17478:	fee6                	sd	s9,376(sp)
   1747a:	faea                	sd	s10,368(sp)
   1747c:	f882                	sd	zero,112(sp)
   1747e:	d482                	sw	zero,104(sp)
   17480:	f0d6                	sd	s5,96(sp)
   17482:	87d6                	mv	a5,s5
   17484:	ec3a                	sd	a4,24(sp)
   17486:	130b8b93          	addi	s7,s7,304 # 1a130 <zeroes.0>
   1748a:	f802                	sd	zero,48(sp)
   1748c:	e082                	sd	zero,64(sp)
   1748e:	fc02                	sd	zero,56(sp)
   17490:	e402                	sd	zero,8(sp)
   17492:	4441                	li	s0,16
   17494:	000dc583          	lbu	a1,0(s11)
   17498:	84ee                	mv	s1,s11
   1749a:	fdb58693          	addi	a3,a1,-37
   1749e:	00d036b3          	snez	a3,a3
   174a2:	00b03733          	snez	a4,a1
   174a6:	8f75                	and	a4,a4,a3
   174a8:	c331                	beqz	a4,174ec <_vfiprintf_r+0xea>
   174aa:	0014c583          	lbu	a1,1(s1)
   174ae:	0485                	addi	s1,s1,1
   174b0:	fdb58693          	addi	a3,a1,-37
   174b4:	00d036b3          	snez	a3,a3
   174b8:	00b03733          	snez	a4,a1
   174bc:	8f75                	and	a4,a4,a3
   174be:	f775                	bnez	a4,174aa <_vfiprintf_r+0xa8>
   174c0:	41b4893b          	subw	s2,s1,s11
   174c4:	02090463          	beqz	s2,174ec <_vfiprintf_r+0xea>
   174c8:	76c6                	ld	a3,112(sp)
   174ca:	5726                	lw	a4,104(sp)
   174cc:	01b7b023          	sd	s11,0(a5)
   174d0:	96ca                	add	a3,a3,s2
   174d2:	2705                	addiw	a4,a4,1
   174d4:	0127b423          	sd	s2,8(a5)
   174d8:	f8b6                	sd	a3,112(sp)
   174da:	d4ba                	sw	a4,104(sp)
   174dc:	469d                	li	a3,7
   174de:	07c1                	addi	a5,a5,16
   174e0:	16e6c763          	blt	a3,a4,1764e <_vfiprintf_r+0x24c>
   174e4:	6722                	ld	a4,8(sp)
   174e6:	0127073b          	addw	a4,a4,s2
   174ea:	e43a                	sd	a4,8(sp)
   174ec:	16058b63          	beqz	a1,17662 <_vfiprintf_r+0x260>
   174f0:	0014c703          	lbu	a4,1(s1)
   174f4:	00148d93          	addi	s11,s1,1
   174f8:	04010ba3          	sb	zero,87(sp)
   174fc:	58fd                	li	a7,-1
   174fe:	4481                	li	s1,0
   17500:	4c81                	li	s9,0
   17502:	05a00913          	li	s2,90
   17506:	0d85                	addi	s11,s11,1
   17508:	2701                	sext.w	a4,a4
   1750a:	fe07069b          	addiw	a3,a4,-32
   1750e:	04d96263          	bltu	s2,a3,17552 <_vfiprintf_r+0x150>
   17512:	02069613          	slli	a2,a3,0x20
   17516:	01e65693          	srli	a3,a2,0x1e
   1751a:	6662                	ld	a2,24(sp)
   1751c:	96b2                	add	a3,a3,a2
   1751e:	4294                	lw	a3,0(a3)
   17520:	8682                	jr	a3
   17522:	4481                	li	s1,0
   17524:	4525                	li	a0,9
   17526:	000dc603          	lbu	a2,0(s11)
   1752a:	0024969b          	slliw	a3,s1,0x2
   1752e:	9ea5                	addw	a3,a3,s1
   17530:	fd07071b          	addiw	a4,a4,-48
   17534:	0016969b          	slliw	a3,a3,0x1
   17538:	fd06059b          	addiw	a1,a2,-48 # 1fd0 <exit-0xe150>
   1753c:	0d85                	addi	s11,s11,1
   1753e:	00d704bb          	addw	s1,a4,a3
   17542:	0006071b          	sext.w	a4,a2
   17546:	feb570e3          	bgeu	a0,a1,17526 <_vfiprintf_r+0x124>
   1754a:	fe07069b          	addiw	a3,a4,-32
   1754e:	fcd972e3          	bgeu	s2,a3,17512 <_vfiprintf_r+0x110>
   17552:	10070863          	beqz	a4,17662 <_vfiprintf_r+0x260>
   17556:	4b05                	li	s6,1
   17558:	06e10c23          	sb	a4,120(sp)
   1755c:	04010ba3          	sb	zero,87(sp)
   17560:	895a                	mv	s2,s6
   17562:	4881                	li	a7,0
   17564:	07810a13          	addi	s4,sp,120
   17568:	75c6                	ld	a1,112(sp)
   1756a:	5626                	lw	a2,104(sp)
   1756c:	084cff93          	andi	t6,s9,132
   17570:	86ae                	mv	a3,a1
   17572:	8732                	mv	a4,a2
   17574:	040f9663          	bnez	t6,175c0 <_vfiprintf_r+0x1be>
   17578:	41248d3b          	subw	s10,s1,s2
   1757c:	45a04a63          	bgtz	s10,179d0 <_vfiprintf_r+0x5ce>
   17580:	05714603          	lbu	a2,87(sp)
   17584:	c231                	beqz	a2,175c8 <_vfiprintf_r+0x1c6>
   17586:	4f81                	li	t6,0
   17588:	f402                	sd	zero,40(sp)
   1758a:	05710613          	addi	a2,sp,87
   1758e:	e390                	sd	a2,0(a5)
   17590:	0685                	addi	a3,a3,1
   17592:	4605                	li	a2,1
   17594:	2705                	addiw	a4,a4,1
   17596:	e790                	sd	a2,8(a5)
   17598:	f8b6                	sd	a3,112(sp)
   1759a:	d4ba                	sw	a4,104(sp)
   1759c:	461d                	li	a2,7
   1759e:	07c1                	addi	a5,a5,16
   175a0:	76e64763          	blt	a2,a4,17d0e <_vfiprintf_r+0x90c>
   175a4:	7622                	ld	a2,40(sp)
   175a6:	ce09                	beqz	a2,175c0 <_vfiprintf_r+0x1be>
   175a8:	08b0                	addi	a2,sp,88
   175aa:	e390                	sd	a2,0(a5)
   175ac:	0689                	addi	a3,a3,2
   175ae:	4609                	li	a2,2
   175b0:	2705                	addiw	a4,a4,1
   175b2:	e790                	sd	a2,8(a5)
   175b4:	f8b6                	sd	a3,112(sp)
   175b6:	d4ba                	sw	a4,104(sp)
   175b8:	461d                	li	a2,7
   175ba:	07c1                	addi	a5,a5,16
   175bc:	72e64a63          	blt	a2,a4,17cf0 <_vfiprintf_r+0x8ee>
   175c0:	08000613          	li	a2,128
   175c4:	60cf8563          	beq	t6,a2,17bce <_vfiprintf_r+0x7cc>
   175c8:	41688d3b          	subw	s10,a7,s6
   175cc:	69a04963          	bgtz	s10,17c5e <_vfiprintf_r+0x85c>
   175d0:	96da                	add	a3,a3,s6
   175d2:	2705                	addiw	a4,a4,1
   175d4:	0147b023          	sd	s4,0(a5)
   175d8:	0167b423          	sd	s6,8(a5)
   175dc:	f8b6                	sd	a3,112(sp)
   175de:	d4ba                	sw	a4,104(sp)
   175e0:	461d                	li	a2,7
   175e2:	07c1                	addi	a5,a5,16
   175e4:	6ee64463          	blt	a2,a4,17ccc <_vfiprintf_r+0x8ca>
   175e8:	004cf313          	andi	t1,s9,4
   175ec:	00030663          	beqz	t1,175f8 <_vfiprintf_r+0x1f6>
   175f0:	41248b3b          	subw	s6,s1,s2
   175f4:	73604c63          	bgtz	s6,17d2c <_vfiprintf_r+0x92a>
   175f8:	87a6                	mv	a5,s1
   175fa:	0124d363          	bge	s1,s2,17600 <_vfiprintf_r+0x1fe>
   175fe:	87ca                	mv	a5,s2
   17600:	6722                	ld	a4,8(sp)
   17602:	9fb9                	addw	a5,a5,a4
   17604:	e43e                	sd	a5,8(sp)
   17606:	6c069d63          	bnez	a3,17ce0 <_vfiprintf_r+0x8de>
   1760a:	d482                	sw	zero,104(sp)
   1760c:	87d6                	mv	a5,s5
   1760e:	b559                	j	17494 <_vfiprintf_r+0x92>
   17610:	000dc703          	lbu	a4,0(s11)
   17614:	010cec93          	ori	s9,s9,16
   17618:	b5fd                	j	17506 <_vfiprintf_r+0x104>
   1761a:	6502                	ld	a0,0(sp)
   1761c:	85ce                	mv	a1,s3
   1761e:	871fc0ef          	jal	13e8e <__swsetup_r>
   17622:	ed2d                	bnez	a0,1769c <_vfiprintf_r+0x29a>
   17624:	01099783          	lh	a5,16(s3)
   17628:	4729                	li	a4,10
   1762a:	8be9                	andi	a5,a5,26
   1762c:	e2e799e3          	bne	a5,a4,1745e <_vfiprintf_r+0x5c>
   17630:	01299783          	lh	a5,18(s3)
   17634:	e207c5e3          	bltz	a5,1745e <_vfiprintf_r+0x5c>
   17638:	6502                	ld	a0,0(sp)
   1763a:	60be                	ld	ra,456(sp)
   1763c:	86e2                	mv	a3,s8
   1763e:	866e                	mv	a2,s11
   17640:	6c1a                	ld	s8,384(sp)
   17642:	7db6                	ld	s11,360(sp)
   17644:	85ce                	mv	a1,s3
   17646:	79ba                	ld	s3,424(sp)
   17648:	6179                	addi	sp,sp,464
   1764a:	3290006f          	j	18172 <__sbprintf>
   1764e:	6502                	ld	a0,0(sp)
   17650:	1090                	addi	a2,sp,96
   17652:	85ce                	mv	a1,s3
   17654:	f89fb0ef          	jal	135dc <__sprint_r>
   17658:	e901                	bnez	a0,17668 <_vfiprintf_r+0x266>
   1765a:	0004c583          	lbu	a1,0(s1)
   1765e:	87d6                	mv	a5,s5
   17660:	b551                	j	174e4 <_vfiprintf_r+0xe2>
   17662:	77c6                	ld	a5,112(sp)
   17664:	22079ae3          	bnez	a5,18098 <_vfiprintf_r+0xc96>
   17668:	0109d783          	lhu	a5,16(s3)
   1766c:	0407f793          	andi	a5,a5,64
   17670:	2a079be3          	bnez	a5,18126 <_vfiprintf_r+0xd24>
   17674:	641e                	ld	s0,448(sp)
   17676:	74fa                	ld	s1,440(sp)
   17678:	795a                	ld	s2,432(sp)
   1767a:	7a1a                	ld	s4,416(sp)
   1767c:	6afa                	ld	s5,408(sp)
   1767e:	6b5a                	ld	s6,400(sp)
   17680:	6bba                	ld	s7,392(sp)
   17682:	7cf6                	ld	s9,376(sp)
   17684:	7d56                	ld	s10,368(sp)
   17686:	60be                	ld	ra,456(sp)
   17688:	6522                	ld	a0,8(sp)
   1768a:	79ba                	ld	s3,424(sp)
   1768c:	6c1a                	ld	s8,384(sp)
   1768e:	7db6                	ld	s11,360(sp)
   17690:	6179                	addi	sp,sp,464
   17692:	8082                	ret
   17694:	03271693          	slli	a3,a4,0x32
   17698:	da06d7e3          	bgez	a3,17446 <_vfiprintf_r+0x44>
   1769c:	57fd                	li	a5,-1
   1769e:	e43e                	sd	a5,8(sp)
   176a0:	b7dd                	j	17686 <_vfiprintf_r+0x284>
   176a2:	020cf713          	andi	a4,s9,32
   176a6:	008c0513          	addi	a0,s8,8
   176aa:	eb79                	bnez	a4,17780 <_vfiprintf_r+0x37e>
   176ac:	010cf713          	andi	a4,s9,16
   176b0:	76071363          	bnez	a4,17e16 <_vfiprintf_r+0xa14>
   176b4:	040cf713          	andi	a4,s9,64
   176b8:	000c2d03          	lw	s10,0(s8)
   176bc:	12070fe3          	beqz	a4,17ffa <_vfiprintf_r+0xbf8>
   176c0:	010d1d1b          	slliw	s10,s10,0x10
   176c4:	410d5d1b          	sraiw	s10,s10,0x10
   176c8:	8c2a                	mv	s8,a0
   176ca:	876a                	mv	a4,s10
   176cc:	0c074063          	bltz	a4,1778c <_vfiprintf_r+0x38a>
   176d0:	0c08c863          	bltz	a7,177a0 <_vfiprintf_r+0x39e>
   176d4:	01a8e733          	or	a4,a7,s10
   176d8:	f7fcf513          	andi	a0,s9,-129
   176dc:	1a071be3          	bnez	a4,18092 <_vfiprintf_r+0xc90>
   176e0:	05714703          	lbu	a4,87(sp)
   176e4:	0c0706e3          	beqz	a4,17fb0 <_vfiprintf_r+0xbae>
   176e8:	8caa                	mv	s9,a0
   176ea:	4b01                	li	s6,0
   176ec:	4881                	li	a7,0
   176ee:	0dc10a13          	addi	s4,sp,220
   176f2:	4905                	li	s2,1
   176f4:	76c6                	ld	a3,112(sp)
   176f6:	5726                	lw	a4,104(sp)
   176f8:	084cff93          	andi	t6,s9,132
   176fc:	85b6                	mv	a1,a3
   176fe:	863a                	mv	a2,a4
   17700:	e60f8ce3          	beqz	t6,17578 <_vfiprintf_r+0x176>
   17704:	f402                	sd	zero,40(sp)
   17706:	b551                	j	1758a <_vfiprintf_r+0x188>
   17708:	000c3a03          	ld	s4,0(s8)
   1770c:	04010ba3          	sb	zero,87(sp)
   17710:	0c21                	addi	s8,s8,8
   17712:	0a0a0fe3          	beqz	s4,17fd0 <_vfiprintf_r+0xbce>
   17716:	7e08c463          	bltz	a7,17efe <_vfiprintf_r+0xafc>
   1771a:	8646                	mv	a2,a7
   1771c:	4581                	li	a1,0
   1771e:	8552                	mv	a0,s4
   17720:	f03e                	sd	a5,32(sp)
   17722:	e846                	sd	a7,16(sp)
   17724:	de1fc0ef          	jal	14504 <memchr>
   17728:	05714703          	lbu	a4,87(sp)
   1772c:	68c2                	ld	a7,16(sp)
   1772e:	7782                	ld	a5,32(sp)
   17730:	1c050fe3          	beqz	a0,1810e <_vfiprintf_r+0xd0c>
   17734:	41450b3b          	subw	s6,a0,s4
   17738:	86da                	mv	a3,s6
   1773a:	000b5363          	bgez	s6,17740 <_vfiprintf_r+0x33e>
   1773e:	4681                	li	a3,0
   17740:	0006891b          	sext.w	s2,a3
   17744:	7e070463          	beqz	a4,17f2c <_vfiprintf_r+0xb2a>
   17748:	0016891b          	addiw	s2,a3,1
   1774c:	4881                	li	a7,0
   1774e:	b75d                	j	176f4 <_vfiprintf_r+0x2f2>
   17750:	000c2703          	lw	a4,0(s8)
   17754:	4b05                	li	s6,1
   17756:	04010ba3          	sb	zero,87(sp)
   1775a:	06e10c23          	sb	a4,120(sp)
   1775e:	0c21                	addi	s8,s8,8
   17760:	895a                	mv	s2,s6
   17762:	4881                	li	a7,0
   17764:	07810a13          	addi	s4,sp,120
   17768:	b501                	j	17568 <_vfiprintf_r+0x166>
   1776a:	020cf713          	andi	a4,s9,32
   1776e:	010ce313          	ori	t1,s9,16
   17772:	008c0513          	addi	a0,s8,8
   17776:	6a070163          	beqz	a4,17e18 <_vfiprintf_r+0xa16>
   1777a:	8c9a                	mv	s9,t1
   1777c:	008c0513          	addi	a0,s8,8
   17780:	000c3703          	ld	a4,0(s8)
   17784:	8c2a                	mv	s8,a0
   17786:	8d3a                	mv	s10,a4
   17788:	f40754e3          	bgez	a4,176d0 <_vfiprintf_r+0x2ce>
   1778c:	02d00713          	li	a4,45
   17790:	04e10ba3          	sb	a4,87(sp)
   17794:	41a00d33          	neg	s10,s10
   17798:	0008c463          	bltz	a7,177a0 <_vfiprintf_r+0x39e>
   1779c:	f7fcfc93          	andi	s9,s9,-129
   177a0:	46a5                	li	a3,9
   177a2:	2da6e663          	bltu	a3,s10,17a6e <_vfiprintf_r+0x66c>
   177a6:	030d0d1b          	addiw	s10,s10,48
   177aa:	0da10da3          	sb	s10,219(sp)
   177ae:	8746                	mv	a4,a7
   177b0:	01104363          	bgtz	a7,177b6 <_vfiprintf_r+0x3b4>
   177b4:	4705                	li	a4,1
   177b6:	05714683          	lbu	a3,87(sp)
   177ba:	0007091b          	sext.w	s2,a4
   177be:	4b05                	li	s6,1
   177c0:	0db10a13          	addi	s4,sp,219
   177c4:	da0682e3          	beqz	a3,17568 <_vfiprintf_r+0x166>
   177c8:	0017091b          	addiw	s2,a4,1
   177cc:	4b05                	li	s6,1
   177ce:	0db10a13          	addi	s4,sp,219
   177d2:	b70d                	j	176f4 <_vfiprintf_r+0x2f2>
   177d4:	000c2483          	lw	s1,0(s8)
   177d8:	6204d463          	bgez	s1,17e00 <_vfiprintf_r+0x9fe>
   177dc:	409004bb          	negw	s1,s1
   177e0:	0c21                	addi	s8,s8,8
   177e2:	000dc703          	lbu	a4,0(s11)
   177e6:	004cec93          	ori	s9,s9,4
   177ea:	bb31                	j	17506 <_vfiprintf_r+0x104>
   177ec:	010ce913          	ori	s2,s9,16
   177f0:	008c0513          	addi	a0,s8,8
   177f4:	000c3683          	ld	a3,0(s8)
   177f8:	8c2a                	mv	s8,a0
   177fa:	04010ba3          	sb	zero,87(sp)
   177fe:	5a08c163          	bltz	a7,17da0 <_vfiprintf_r+0x99e>
   17802:	00d8e733          	or	a4,a7,a3
   17806:	b7f97c93          	andi	s9,s2,-1153
   1780a:	58071d63          	bnez	a4,17da4 <_vfiprintf_r+0x9a2>
   1780e:	00197913          	andi	s2,s2,1
   17812:	64090d63          	beqz	s2,17e6c <_vfiprintf_r+0xa6a>
   17816:	03000713          	li	a4,48
   1781a:	0ce10da3          	sb	a4,219(sp)
   1781e:	8b4a                	mv	s6,s2
   17820:	4881                	li	a7,0
   17822:	0db10a13          	addi	s4,sp,219
   17826:	ab75                	j	17de2 <_vfiprintf_r+0x9e0>
   17828:	02b00713          	li	a4,43
   1782c:	04e10ba3          	sb	a4,87(sp)
   17830:	000dc703          	lbu	a4,0(s11)
   17834:	b9c9                	j	17506 <_vfiprintf_r+0x104>
   17836:	020cf713          	andi	a4,s9,32
   1783a:	20071c63          	bnez	a4,17a52 <_vfiprintf_r+0x650>
   1783e:	010cfb13          	andi	s6,s9,16
   17842:	008c0513          	addi	a0,s8,8
   17846:	100b1be3          	bnez	s6,1815c <_vfiprintf_r+0xd5a>
   1784a:	040cf713          	andi	a4,s9,64
   1784e:	6e070263          	beqz	a4,17f32 <_vfiprintf_r+0xb30>
   17852:	04010ba3          	sb	zero,87(sp)
   17856:	000c5d03          	lhu	s10,0(s8)
   1785a:	6e08c663          	bltz	a7,17f46 <_vfiprintf_r+0xb44>
   1785e:	01a8e733          	or	a4,a7,s10
   17862:	f7fcfe13          	andi	t3,s9,-129
   17866:	0c0717e3          	bnez	a4,18134 <_vfiprintf_r+0xd32>
   1786a:	05714703          	lbu	a4,87(sp)
   1786e:	7c071e63          	bnez	a4,1804a <_vfiprintf_r+0xc48>
   17872:	76c6                	ld	a3,112(sp)
   17874:	5726                	lw	a4,104(sp)
   17876:	004cf913          	andi	s2,s9,4
   1787a:	85b6                	mv	a1,a3
   1787c:	863a                	mv	a2,a4
   1787e:	0a0918e3          	bnez	s2,1812e <_vfiprintf_r+0xd2c>
   17882:	8cf2                	mv	s9,t3
   17884:	8c2a                	mv	s8,a0
   17886:	4b01                	li	s6,0
   17888:	aa2d                	j	179c2 <_vfiprintf_r+0x5c0>
   1788a:	000dc703          	lbu	a4,0(s11)
   1788e:	020cec93          	ori	s9,s9,32
   17892:	b995                	j	17506 <_vfiprintf_r+0x104>
   17894:	6721                	lui	a4,0x8
   17896:	83070713          	addi	a4,a4,-2000 # 7830 <exit-0x88f0>
   1789a:	04010ba3          	sb	zero,87(sp)
   1789e:	04e11c23          	sh	a4,88(sp)
   178a2:	000c3683          	ld	a3,0(s8)
   178a6:	002cec93          	ori	s9,s9,2
   178aa:	008c0e13          	addi	t3,s8,8
   178ae:	6669                	lui	a2,0x1a
   178b0:	5808c363          	bltz	a7,17e36 <_vfiprintf_r+0xa34>
   178b4:	9e060613          	addi	a2,a2,-1568 # 199e0 <__clzdi2+0x82>
   178b8:	00d035b3          	snez	a1,a3
   178bc:	4509                	li	a0,2
   178be:	00b8e5b3          	or	a1,a7,a1
   178c2:	f7fcfc93          	andi	s9,s9,-129
   178c6:	8c72                	mv	s8,t3
   178c8:	76059863          	bnez	a1,18038 <_vfiprintf_r+0xc36>
   178cc:	05714e83          	lbu	t4,87(sp)
   178d0:	4901                	li	s2,0
   178d2:	4b01                	li	s6,0
   178d4:	4881                	li	a7,0
   178d6:	0dc10a13          	addi	s4,sp,220
   178da:	000e8363          	beqz	t4,178e0 <_vfiprintf_r+0x4de>
   178de:	2905                	addiw	s2,s2,1
   178e0:	50050163          	beqz	a0,17de2 <_vfiprintf_r+0x9e0>
   178e4:	76c6                	ld	a3,112(sp)
   178e6:	5726                	lw	a4,104(sp)
   178e8:	084cff93          	andi	t6,s9,132
   178ec:	2909                	addiw	s2,s2,2
   178ee:	85b6                	mv	a1,a3
   178f0:	863a                	mv	a2,a4
   178f2:	000f9663          	bnez	t6,178fe <_vfiprintf_r+0x4fc>
   178f6:	41248d3b          	subw	s10,s1,s2
   178fa:	51a04863          	bgtz	s10,17e0a <_vfiprintf_r+0xa08>
   178fe:	ca0e85e3          	beqz	t4,175a8 <_vfiprintf_r+0x1a6>
   17902:	4609                	li	a2,2
   17904:	f432                	sd	a2,40(sp)
   17906:	b151                	j	1758a <_vfiprintf_r+0x188>
   17908:	020cf713          	andi	a4,s9,32
   1790c:	008c0513          	addi	a0,s8,8
   17910:	50071a63          	bnez	a4,17e24 <_vfiprintf_r+0xa22>
   17914:	010cf713          	andi	a4,s9,16
   17918:	50071663          	bnez	a4,17e24 <_vfiprintf_r+0xa22>
   1791c:	040cf713          	andi	a4,s9,64
   17920:	6c070463          	beqz	a4,17fe8 <_vfiprintf_r+0xbe6>
   17924:	000c5683          	lhu	a3,0(s8)
   17928:	8966                	mv	s2,s9
   1792a:	8c2a                	mv	s8,a0
   1792c:	b5f9                	j	177fa <_vfiprintf_r+0x3f8>
   1792e:	020cf713          	andi	a4,s9,32
   17932:	008c0693          	addi	a3,s8,8
   17936:	e31d                	bnez	a4,1795c <_vfiprintf_r+0x55a>
   17938:	010cf713          	andi	a4,s9,16
   1793c:	e305                	bnez	a4,1795c <_vfiprintf_r+0x55a>
   1793e:	040cf713          	andi	a4,s9,64
   17942:	70071c63          	bnez	a4,1805a <_vfiprintf_r+0xc58>
   17946:	200cf313          	andi	t1,s9,512
   1794a:	000c3703          	ld	a4,0(s8)
   1794e:	6622                	ld	a2,8(sp)
   17950:	7c030763          	beqz	t1,1811e <_vfiprintf_r+0xd1c>
   17954:	00c70023          	sb	a2,0(a4)
   17958:	8c36                	mv	s8,a3
   1795a:	be2d                	j	17494 <_vfiprintf_r+0x92>
   1795c:	000c3703          	ld	a4,0(s8)
   17960:	6622                	ld	a2,8(sp)
   17962:	8c36                	mv	s8,a3
   17964:	e310                	sd	a2,0(a4)
   17966:	b63d                	j	17494 <_vfiprintf_r+0x92>
   17968:	000dc703          	lbu	a4,0(s11)
   1796c:	06c00693          	li	a3,108
   17970:	62d70963          	beq	a4,a3,17fa2 <_vfiprintf_r+0xba0>
   17974:	010cec93          	ori	s9,s9,16
   17978:	b679                	j	17506 <_vfiprintf_r+0x104>
   1797a:	020cf713          	andi	a4,s9,32
   1797e:	010ce913          	ori	s2,s9,16
   17982:	008c0513          	addi	a0,s8,8
   17986:	e779                	bnez	a4,17a54 <_vfiprintf_r+0x652>
   17988:	04010ba3          	sb	zero,87(sp)
   1798c:	000c3d03          	ld	s10,0(s8)
   17990:	8e2a                	mv	t3,a0
   17992:	8c2a                	mv	s8,a0
   17994:	8cca                	mv	s9,s2
   17996:	e008c5e3          	bltz	a7,177a0 <_vfiprintf_r+0x39e>
   1799a:	01a8e733          	or	a4,a7,s10
   1799e:	f7f97c93          	andi	s9,s2,-129
   179a2:	7a071a63          	bnez	a4,18156 <_vfiprintf_r+0xd54>
   179a6:	05714703          	lbu	a4,87(sp)
   179aa:	46071f63          	bnez	a4,17e28 <_vfiprintf_r+0xa26>
   179ae:	76c6                	ld	a3,112(sp)
   179b0:	5726                	lw	a4,104(sp)
   179b2:	00497913          	andi	s2,s2,4
   179b6:	85b6                	mv	a1,a3
   179b8:	863a                	mv	a2,a4
   179ba:	8c72                	mv	s8,t3
   179bc:	4b01                	li	s6,0
   179be:	60091363          	bnez	s2,17fc4 <_vfiprintf_r+0xbc2>
   179c2:	41248d3b          	subw	s10,s1,s2
   179c6:	4881                	li	a7,0
   179c8:	0dc10a13          	addi	s4,sp,220
   179cc:	bba05ae3          	blez	s10,17580 <_vfiprintf_r+0x17e>
   179d0:	f402                	sd	zero,40(sp)
   179d2:	6ee9                	lui	t4,0x1a
   179d4:	4fc1                	li	t6,16
   179d6:	86ae                	mv	a3,a1
   179d8:	8732                	mv	a4,a2
   179da:	140e8e93          	addi	t4,t4,320 # 1a140 <blanks.1>
   179de:	429d                	li	t0,7
   179e0:	01afc663          	blt	t6,s10,179ec <_vfiprintf_r+0x5ea>
   179e4:	a091                	j	17a28 <_vfiprintf_r+0x626>
   179e6:	3d41                	addiw	s10,s10,-16
   179e8:	05afd063          	bge	t6,s10,17a28 <_vfiprintf_r+0x626>
   179ec:	06c1                	addi	a3,a3,16
   179ee:	2705                	addiw	a4,a4,1
   179f0:	01d7b023          	sd	t4,0(a5)
   179f4:	01f7b423          	sd	t6,8(a5)
   179f8:	f8b6                	sd	a3,112(sp)
   179fa:	d4ba                	sw	a4,104(sp)
   179fc:	07c1                	addi	a5,a5,16
   179fe:	fee2d4e3          	bge	t0,a4,179e6 <_vfiprintf_r+0x5e4>
   17a02:	6502                	ld	a0,0(sp)
   17a04:	1090                	addi	a2,sp,96
   17a06:	85ce                	mv	a1,s3
   17a08:	f076                	sd	t4,32(sp)
   17a0a:	e846                	sd	a7,16(sp)
   17a0c:	bd1fb0ef          	jal	135dc <__sprint_r>
   17a10:	c4051ce3          	bnez	a0,17668 <_vfiprintf_r+0x266>
   17a14:	4fc1                	li	t6,16
   17a16:	3d41                	addiw	s10,s10,-16
   17a18:	76c6                	ld	a3,112(sp)
   17a1a:	5726                	lw	a4,104(sp)
   17a1c:	7e82                	ld	t4,32(sp)
   17a1e:	68c2                	ld	a7,16(sp)
   17a20:	87d6                	mv	a5,s5
   17a22:	429d                	li	t0,7
   17a24:	fdafc4e3          	blt	t6,s10,179ec <_vfiprintf_r+0x5ea>
   17a28:	96ea                	add	a3,a3,s10
   17a2a:	2705                	addiw	a4,a4,1
   17a2c:	f8b6                	sd	a3,112(sp)
   17a2e:	d4ba                	sw	a4,104(sp)
   17a30:	01d7b023          	sd	t4,0(a5)
   17a34:	01a7b423          	sd	s10,8(a5)
   17a38:	461d                	li	a2,7
   17a3a:	50e64863          	blt	a2,a4,17f4a <_vfiprintf_r+0xb48>
   17a3e:	05714603          	lbu	a2,87(sp)
   17a42:	07c1                	addi	a5,a5,16
   17a44:	3c061663          	bnez	a2,17e10 <_vfiprintf_r+0xa0e>
   17a48:	7622                	ld	a2,40(sp)
   17a4a:	b6060fe3          	beqz	a2,175c8 <_vfiprintf_r+0x1c6>
   17a4e:	4f81                	li	t6,0
   17a50:	bea1                	j	175a8 <_vfiprintf_r+0x1a6>
   17a52:	8966                	mv	s2,s9
   17a54:	008c0e13          	addi	t3,s8,8
   17a58:	04010ba3          	sb	zero,87(sp)
   17a5c:	000c3d03          	ld	s10,0(s8)
   17a60:	8cca                	mv	s9,s2
   17a62:	8c72                	mv	s8,t3
   17a64:	f208dbe3          	bgez	a7,1799a <_vfiprintf_r+0x598>
   17a68:	46a5                	li	a3,9
   17a6a:	d3a6fee3          	bgeu	a3,s10,177a6 <_vfiprintf_r+0x3a4>
   17a6e:	ccccd737          	lui	a4,0xccccd
   17a72:	ccd70713          	addi	a4,a4,-819 # ffffffffcccccccd <__BSS_END__+0xffffffffcccb08b5>
   17a76:	02071913          	slli	s2,a4,0x20
   17a7a:	0dc10b13          	addi	s6,sp,220
   17a7e:	993a                	add	s2,s2,a4
   17a80:	865a                	mv	a2,s6
   17a82:	400cfe93          	andi	t4,s9,1024
   17a86:	4581                	li	a1,0
   17a88:	a809                	j	17a9a <_vfiprintf_r+0x698>
   17a8a:	856a                	mv	a0,s10
   17a8c:	8652                	mv	a2,s4
   17a8e:	032d3d33          	mulhu	s10,s10,s2
   17a92:	003d5d13          	srli	s10,s10,0x3
   17a96:	04a6f663          	bgeu	a3,a0,17ae2 <_vfiprintf_r+0x6e0>
   17a9a:	032d3f33          	mulhu	t5,s10,s2
   17a9e:	fff60a13          	addi	s4,a2,-1
   17aa2:	2585                	addiw	a1,a1,1
   17aa4:	856a                	mv	a0,s10
   17aa6:	003f5f13          	srli	t5,t5,0x3
   17aaa:	002f1713          	slli	a4,t5,0x2
   17aae:	977a                	add	a4,a4,t5
   17ab0:	0706                	slli	a4,a4,0x1
   17ab2:	40ed0733          	sub	a4,s10,a4
   17ab6:	0307071b          	addiw	a4,a4,48
   17aba:	fee60fa3          	sb	a4,-1(a2)
   17abe:	8652                	mv	a2,s4
   17ac0:	fc0e87e3          	beqz	t4,17a8e <_vfiprintf_r+0x68c>
   17ac4:	7742                	ld	a4,48(sp)
   17ac6:	00074703          	lbu	a4,0(a4)
   17aca:	40b70633          	sub	a2,a4,a1
   17ace:	f0170713          	addi	a4,a4,-255
   17ad2:	00163613          	seqz	a2,a2
   17ad6:	00e03733          	snez	a4,a4
   17ada:	8f71                	and	a4,a4,a2
   17adc:	d75d                	beqz	a4,17a8a <_vfiprintf_r+0x688>
   17ade:	5da6e463          	bltu	a3,s10,180a6 <_vfiprintf_r+0xca4>
   17ae2:	414b0b3b          	subw	s6,s6,s4
   17ae6:	8746                	mv	a4,a7
   17ae8:	0168d363          	bge	a7,s6,17aee <_vfiprintf_r+0x6ec>
   17aec:	875a                	mv	a4,s6
   17aee:	05714683          	lbu	a3,87(sp)
   17af2:	0007091b          	sext.w	s2,a4
   17af6:	2e068663          	beqz	a3,17de2 <_vfiprintf_r+0x9e0>
   17afa:	0017091b          	addiw	s2,a4,1
   17afe:	a4d5                	j	17de2 <_vfiprintf_r+0x9e0>
   17b00:	000dc703          	lbu	a4,0(s11)
   17b04:	06800693          	li	a3,104
   17b08:	48d70663          	beq	a4,a3,17f94 <_vfiprintf_r+0xb92>
   17b0c:	040cec93          	ori	s9,s9,64
   17b10:	badd                	j	17506 <_vfiprintf_r+0x104>
   17b12:	6a02                	ld	s4,0(sp)
   17b14:	f046                	sd	a7,32(sp)
   17b16:	e83e                	sd	a5,16(sp)
   17b18:	8552                	mv	a0,s4
   17b1a:	ceafc0ef          	jal	14004 <_localeconv_r>
   17b1e:	651c                	ld	a5,8(a0)
   17b20:	853e                	mv	a0,a5
   17b22:	fc3e                	sd	a5,56(sp)
   17b24:	fdff80ef          	jal	10b02 <strlen>
   17b28:	872a                	mv	a4,a0
   17b2a:	8552                	mv	a0,s4
   17b2c:	e0ba                	sd	a4,64(sp)
   17b2e:	8a3a                	mv	s4,a4
   17b30:	cd4fc0ef          	jal	14004 <_localeconv_r>
   17b34:	690c                	ld	a1,16(a0)
   17b36:	014036b3          	snez	a3,s4
   17b3a:	000dc703          	lbu	a4,0(s11)
   17b3e:	00b03633          	snez	a2,a1
   17b42:	f82e                	sd	a1,48(sp)
   17b44:	8ef1                	and	a3,a3,a2
   17b46:	67c2                	ld	a5,16(sp)
   17b48:	7882                	ld	a7,32(sp)
   17b4a:	9a068ee3          	beqz	a3,17506 <_vfiprintf_r+0x104>
   17b4e:	0005c683          	lbu	a3,0(a1)
   17b52:	9a068ae3          	beqz	a3,17506 <_vfiprintf_r+0x104>
   17b56:	400cec93          	ori	s9,s9,1024
   17b5a:	b275                	j	17506 <_vfiprintf_r+0x104>
   17b5c:	000dc703          	lbu	a4,0(s11)
   17b60:	080cec93          	ori	s9,s9,128
   17b64:	b24d                	j	17506 <_vfiprintf_r+0x104>
   17b66:	000dc703          	lbu	a4,0(s11)
   17b6a:	02a00693          	li	a3,42
   17b6e:	001d8513          	addi	a0,s11,1
   17b72:	5cd70563          	beq	a4,a3,1813c <_vfiprintf_r+0xd3a>
   17b76:	fd07061b          	addiw	a2,a4,-48
   17b7a:	4825                	li	a6,9
   17b7c:	4581                	li	a1,0
   17b7e:	8daa                	mv	s11,a0
   17b80:	4881                	li	a7,0
   17b82:	98c864e3          	bltu	a6,a2,1750a <_vfiprintf_r+0x108>
   17b86:	0025969b          	slliw	a3,a1,0x2
   17b8a:	00054703          	lbu	a4,0(a0)
   17b8e:	9ead                	addw	a3,a3,a1
   17b90:	0016969b          	slliw	a3,a3,0x1
   17b94:	00c685bb          	addw	a1,a3,a2
   17b98:	fd07061b          	addiw	a2,a4,-48
   17b9c:	0505                	addi	a0,a0,1
   17b9e:	fec874e3          	bgeu	a6,a2,17b86 <_vfiprintf_r+0x784>
   17ba2:	0005889b          	sext.w	a7,a1
   17ba6:	2c05c863          	bltz	a1,17e76 <_vfiprintf_r+0xa74>
   17baa:	8daa                	mv	s11,a0
   17bac:	bab9                	j	1750a <_vfiprintf_r+0x108>
   17bae:	000dc703          	lbu	a4,0(s11)
   17bb2:	001cec93          	ori	s9,s9,1
   17bb6:	ba81                	j	17506 <_vfiprintf_r+0x104>
   17bb8:	05714683          	lbu	a3,87(sp)
   17bbc:	000dc703          	lbu	a4,0(s11)
   17bc0:	940693e3          	bnez	a3,17506 <_vfiprintf_r+0x104>
   17bc4:	02000693          	li	a3,32
   17bc8:	04d10ba3          	sb	a3,87(sp)
   17bcc:	ba2d                	j	17506 <_vfiprintf_r+0x104>
   17bce:	41248d3b          	subw	s10,s1,s2
   17bd2:	9fa05be3          	blez	s10,175c8 <_vfiprintf_r+0x1c6>
   17bd6:	6669                	lui	a2,0x1a
   17bd8:	13060613          	addi	a2,a2,304 # 1a130 <zeroes.0>
   17bdc:	4f41                	li	t5,16
   17bde:	e832                	sd	a2,16(sp)
   17be0:	4f9d                	li	t6,7
   17be2:	01af4663          	blt	t5,s10,17bee <_vfiprintf_r+0x7ec>
   17be6:	a081                	j	17c26 <_vfiprintf_r+0x824>
   17be8:	3d41                	addiw	s10,s10,-16
   17bea:	03af5e63          	bge	t5,s10,17c26 <_vfiprintf_r+0x824>
   17bee:	6642                	ld	a2,16(sp)
   17bf0:	06c1                	addi	a3,a3,16
   17bf2:	2705                	addiw	a4,a4,1
   17bf4:	e390                	sd	a2,0(a5)
   17bf6:	01e7b423          	sd	t5,8(a5)
   17bfa:	f8b6                	sd	a3,112(sp)
   17bfc:	d4ba                	sw	a4,104(sp)
   17bfe:	07c1                	addi	a5,a5,16
   17c00:	feefd4e3          	bge	t6,a4,17be8 <_vfiprintf_r+0x7e6>
   17c04:	6502                	ld	a0,0(sp)
   17c06:	1090                	addi	a2,sp,96
   17c08:	85ce                	mv	a1,s3
   17c0a:	f046                	sd	a7,32(sp)
   17c0c:	9d1fb0ef          	jal	135dc <__sprint_r>
   17c10:	a4051ce3          	bnez	a0,17668 <_vfiprintf_r+0x266>
   17c14:	4f41                	li	t5,16
   17c16:	3d41                	addiw	s10,s10,-16
   17c18:	76c6                	ld	a3,112(sp)
   17c1a:	5726                	lw	a4,104(sp)
   17c1c:	7882                	ld	a7,32(sp)
   17c1e:	87d6                	mv	a5,s5
   17c20:	4f9d                	li	t6,7
   17c22:	fdaf46e3          	blt	t5,s10,17bee <_vfiprintf_r+0x7ec>
   17c26:	6642                	ld	a2,16(sp)
   17c28:	96ea                	add	a3,a3,s10
   17c2a:	2705                	addiw	a4,a4,1
   17c2c:	e390                	sd	a2,0(a5)
   17c2e:	01a7b423          	sd	s10,8(a5)
   17c32:	f8b6                	sd	a3,112(sp)
   17c34:	d4ba                	sw	a4,104(sp)
   17c36:	461d                	li	a2,7
   17c38:	07c1                	addi	a5,a5,16
   17c3a:	98e657e3          	bge	a2,a4,175c8 <_vfiprintf_r+0x1c6>
   17c3e:	6502                	ld	a0,0(sp)
   17c40:	1090                	addi	a2,sp,96
   17c42:	85ce                	mv	a1,s3
   17c44:	e846                	sd	a7,16(sp)
   17c46:	997fb0ef          	jal	135dc <__sprint_r>
   17c4a:	a0051fe3          	bnez	a0,17668 <_vfiprintf_r+0x266>
   17c4e:	68c2                	ld	a7,16(sp)
   17c50:	76c6                	ld	a3,112(sp)
   17c52:	5726                	lw	a4,104(sp)
   17c54:	41688d3b          	subw	s10,a7,s6
   17c58:	87d6                	mv	a5,s5
   17c5a:	97a05be3          	blez	s10,175d0 <_vfiprintf_r+0x1ce>
   17c5e:	3da45263          	bge	s0,s10,18022 <_vfiprintf_r+0xc20>
   17c62:	e85e                	sd	s7,16(sp)
   17c64:	4e9d                	li	t4,7
   17c66:	a021                	j	17c6e <_vfiprintf_r+0x86c>
   17c68:	3d41                	addiw	s10,s10,-16
   17c6a:	03a45a63          	bge	s0,s10,17c9e <_vfiprintf_r+0x89c>
   17c6e:	06c1                	addi	a3,a3,16
   17c70:	2705                	addiw	a4,a4,1
   17c72:	0177b023          	sd	s7,0(a5)
   17c76:	e780                	sd	s0,8(a5)
   17c78:	f8b6                	sd	a3,112(sp)
   17c7a:	d4ba                	sw	a4,104(sp)
   17c7c:	07c1                	addi	a5,a5,16
   17c7e:	feeed5e3          	bge	t4,a4,17c68 <_vfiprintf_r+0x866>
   17c82:	6502                	ld	a0,0(sp)
   17c84:	1090                	addi	a2,sp,96
   17c86:	85ce                	mv	a1,s3
   17c88:	955fb0ef          	jal	135dc <__sprint_r>
   17c8c:	9c051ee3          	bnez	a0,17668 <_vfiprintf_r+0x266>
   17c90:	3d41                	addiw	s10,s10,-16
   17c92:	76c6                	ld	a3,112(sp)
   17c94:	5726                	lw	a4,104(sp)
   17c96:	87d6                	mv	a5,s5
   17c98:	4e9d                	li	t4,7
   17c9a:	fda44ae3          	blt	s0,s10,17c6e <_vfiprintf_r+0x86c>
   17c9e:	6642                	ld	a2,16(sp)
   17ca0:	96ea                	add	a3,a3,s10
   17ca2:	2705                	addiw	a4,a4,1
   17ca4:	e390                	sd	a2,0(a5)
   17ca6:	01a7b423          	sd	s10,8(a5)
   17caa:	f8b6                	sd	a3,112(sp)
   17cac:	d4ba                	sw	a4,104(sp)
   17cae:	461d                	li	a2,7
   17cb0:	07c1                	addi	a5,a5,16
   17cb2:	90e65fe3          	bge	a2,a4,175d0 <_vfiprintf_r+0x1ce>
   17cb6:	6502                	ld	a0,0(sp)
   17cb8:	1090                	addi	a2,sp,96
   17cba:	85ce                	mv	a1,s3
   17cbc:	921fb0ef          	jal	135dc <__sprint_r>
   17cc0:	9a0514e3          	bnez	a0,17668 <_vfiprintf_r+0x266>
   17cc4:	76c6                	ld	a3,112(sp)
   17cc6:	5726                	lw	a4,104(sp)
   17cc8:	87d6                	mv	a5,s5
   17cca:	b219                	j	175d0 <_vfiprintf_r+0x1ce>
   17ccc:	6502                	ld	a0,0(sp)
   17cce:	1090                	addi	a2,sp,96
   17cd0:	85ce                	mv	a1,s3
   17cd2:	90bfb0ef          	jal	135dc <__sprint_r>
   17cd6:	980519e3          	bnez	a0,17668 <_vfiprintf_r+0x266>
   17cda:	76c6                	ld	a3,112(sp)
   17cdc:	87d6                	mv	a5,s5
   17cde:	b229                	j	175e8 <_vfiprintf_r+0x1e6>
   17ce0:	6502                	ld	a0,0(sp)
   17ce2:	1090                	addi	a2,sp,96
   17ce4:	85ce                	mv	a1,s3
   17ce6:	8f7fb0ef          	jal	135dc <__sprint_r>
   17cea:	920500e3          	beqz	a0,1760a <_vfiprintf_r+0x208>
   17cee:	baad                	j	17668 <_vfiprintf_r+0x266>
   17cf0:	6502                	ld	a0,0(sp)
   17cf2:	1090                	addi	a2,sp,96
   17cf4:	85ce                	mv	a1,s3
   17cf6:	f046                	sd	a7,32(sp)
   17cf8:	e87e                	sd	t6,16(sp)
   17cfa:	8e3fb0ef          	jal	135dc <__sprint_r>
   17cfe:	960515e3          	bnez	a0,17668 <_vfiprintf_r+0x266>
   17d02:	76c6                	ld	a3,112(sp)
   17d04:	5726                	lw	a4,104(sp)
   17d06:	7882                	ld	a7,32(sp)
   17d08:	6fc2                	ld	t6,16(sp)
   17d0a:	87d6                	mv	a5,s5
   17d0c:	b855                	j	175c0 <_vfiprintf_r+0x1be>
   17d0e:	6502                	ld	a0,0(sp)
   17d10:	1090                	addi	a2,sp,96
   17d12:	85ce                	mv	a1,s3
   17d14:	f046                	sd	a7,32(sp)
   17d16:	e87e                	sd	t6,16(sp)
   17d18:	8c5fb0ef          	jal	135dc <__sprint_r>
   17d1c:	940516e3          	bnez	a0,17668 <_vfiprintf_r+0x266>
   17d20:	76c6                	ld	a3,112(sp)
   17d22:	5726                	lw	a4,104(sp)
   17d24:	7882                	ld	a7,32(sp)
   17d26:	6fc2                	ld	t6,16(sp)
   17d28:	87d6                	mv	a5,s5
   17d2a:	b8ad                	j	175a4 <_vfiprintf_r+0x1a2>
   17d2c:	6ee9                	lui	t4,0x1a
   17d2e:	4d41                	li	s10,16
   17d30:	5726                	lw	a4,104(sp)
   17d32:	140e8e93          	addi	t4,t4,320 # 1a140 <blanks.1>
   17d36:	4a1d                	li	s4,7
   17d38:	016d4663          	blt	s10,s6,17d44 <_vfiprintf_r+0x942>
   17d3c:	a835                	j	17d78 <_vfiprintf_r+0x976>
   17d3e:	3b41                	addiw	s6,s6,-16
   17d40:	036d5c63          	bge	s10,s6,17d78 <_vfiprintf_r+0x976>
   17d44:	06c1                	addi	a3,a3,16
   17d46:	2705                	addiw	a4,a4,1
   17d48:	01d7b023          	sd	t4,0(a5)
   17d4c:	01a7b423          	sd	s10,8(a5)
   17d50:	f8b6                	sd	a3,112(sp)
   17d52:	d4ba                	sw	a4,104(sp)
   17d54:	07c1                	addi	a5,a5,16
   17d56:	feea54e3          	bge	s4,a4,17d3e <_vfiprintf_r+0x93c>
   17d5a:	6502                	ld	a0,0(sp)
   17d5c:	1090                	addi	a2,sp,96
   17d5e:	85ce                	mv	a1,s3
   17d60:	e876                	sd	t4,16(sp)
   17d62:	87bfb0ef          	jal	135dc <__sprint_r>
   17d66:	900511e3          	bnez	a0,17668 <_vfiprintf_r+0x266>
   17d6a:	3b41                	addiw	s6,s6,-16
   17d6c:	76c6                	ld	a3,112(sp)
   17d6e:	5726                	lw	a4,104(sp)
   17d70:	6ec2                	ld	t4,16(sp)
   17d72:	87d6                	mv	a5,s5
   17d74:	fd6d48e3          	blt	s10,s6,17d44 <_vfiprintf_r+0x942>
   17d78:	96da                	add	a3,a3,s6
   17d7a:	2705                	addiw	a4,a4,1
   17d7c:	01d7b023          	sd	t4,0(a5)
   17d80:	0167b423          	sd	s6,8(a5)
   17d84:	f8b6                	sd	a3,112(sp)
   17d86:	d4ba                	sw	a4,104(sp)
   17d88:	479d                	li	a5,7
   17d8a:	86e7d7e3          	bge	a5,a4,175f8 <_vfiprintf_r+0x1f6>
   17d8e:	6502                	ld	a0,0(sp)
   17d90:	1090                	addi	a2,sp,96
   17d92:	85ce                	mv	a1,s3
   17d94:	849fb0ef          	jal	135dc <__sprint_r>
   17d98:	8c0518e3          	bnez	a0,17668 <_vfiprintf_r+0x266>
   17d9c:	76c6                	ld	a3,112(sp)
   17d9e:	b8a9                	j	175f8 <_vfiprintf_r+0x1f6>
   17da0:	bff97c93          	andi	s9,s2,-1025
   17da4:	0dc10b13          	addi	s6,sp,220
   17da8:	8a5a                	mv	s4,s6
   17daa:	0076f713          	andi	a4,a3,7
   17dae:	8652                	mv	a2,s4
   17db0:	03070713          	addi	a4,a4,48
   17db4:	828d                	srli	a3,a3,0x3
   17db6:	feea0fa3          	sb	a4,-1(s4)
   17dba:	1a7d                	addi	s4,s4,-1
   17dbc:	f6fd                	bnez	a3,17daa <_vfiprintf_r+0x9a8>
   17dbe:	fd070713          	addi	a4,a4,-48
   17dc2:	00e03733          	snez	a4,a4
   17dc6:	00ecf733          	and	a4,s9,a4
   17dca:	03000693          	li	a3,48
   17dce:	1a071263          	bnez	a4,17f72 <_vfiprintf_r+0xb70>
   17dd2:	414b0b3b          	subw	s6,s6,s4
   17dd6:	0008891b          	sext.w	s2,a7
   17dda:	0168d463          	bge	a7,s6,17de2 <_vfiprintf_r+0x9e0>
   17dde:	000b091b          	sext.w	s2,s6
   17de2:	76c6                	ld	a3,112(sp)
   17de4:	5726                	lw	a4,104(sp)
   17de6:	084cff93          	andi	t6,s9,132
   17dea:	85b6                	mv	a1,a3
   17dec:	863a                	mv	a2,a4
   17dee:	f80f8563          	beqz	t6,17578 <_vfiprintf_r+0x176>
   17df2:	05714603          	lbu	a2,87(sp)
   17df6:	f402                	sd	zero,40(sp)
   17df8:	f8061963          	bnez	a2,1758a <_vfiprintf_r+0x188>
   17dfc:	fc4ff06f          	j	175c0 <_vfiprintf_r+0x1be>
   17e00:	000dc703          	lbu	a4,0(s11)
   17e04:	0c21                	addi	s8,s8,8
   17e06:	f00ff06f          	j	17506 <_vfiprintf_r+0x104>
   17e0a:	4709                	li	a4,2
   17e0c:	f43a                	sd	a4,40(sp)
   17e0e:	b6d1                	j	179d2 <_vfiprintf_r+0x5d0>
   17e10:	4f81                	li	t6,0
   17e12:	f78ff06f          	j	1758a <_vfiprintf_r+0x188>
   17e16:	8366                	mv	t1,s9
   17e18:	000c3703          	ld	a4,0(s8)
   17e1c:	8c9a                	mv	s9,t1
   17e1e:	8c2a                	mv	s8,a0
   17e20:	8d3a                	mv	s10,a4
   17e22:	b06d                	j	176cc <_vfiprintf_r+0x2ca>
   17e24:	8966                	mv	s2,s9
   17e26:	b2f9                	j	177f4 <_vfiprintf_r+0x3f2>
   17e28:	8c72                	mv	s8,t3
   17e2a:	4b01                	li	s6,0
   17e2c:	4881                	li	a7,0
   17e2e:	0dc10a13          	addi	s4,sp,220
   17e32:	4905                	li	s2,1
   17e34:	b0c1                	j	176f4 <_vfiprintf_r+0x2f2>
   17e36:	8c72                	mv	s8,t3
   17e38:	9e060613          	addi	a2,a2,-1568
   17e3c:	4e81                	li	t4,0
   17e3e:	4509                	li	a0,2
   17e40:	0dc10b13          	addi	s6,sp,220
   17e44:	8a5a                	mv	s4,s6
   17e46:	00f6f713          	andi	a4,a3,15
   17e4a:	9732                	add	a4,a4,a2
   17e4c:	00074703          	lbu	a4,0(a4)
   17e50:	8291                	srli	a3,a3,0x4
   17e52:	1a7d                	addi	s4,s4,-1
   17e54:	00ea0023          	sb	a4,0(s4)
   17e58:	f6fd                	bnez	a3,17e46 <_vfiprintf_r+0xa44>
   17e5a:	414b0b3b          	subw	s6,s6,s4
   17e5e:	0008891b          	sext.w	s2,a7
   17e62:	a768dce3          	bge	a7,s6,178da <_vfiprintf_r+0x4d8>
   17e66:	000b091b          	sext.w	s2,s6
   17e6a:	bc85                	j	178da <_vfiprintf_r+0x4d8>
   17e6c:	4b01                	li	s6,0
   17e6e:	4881                	li	a7,0
   17e70:	0dc10a13          	addi	s4,sp,220
   17e74:	b7bd                	j	17de2 <_vfiprintf_r+0x9e0>
   17e76:	58fd                	li	a7,-1
   17e78:	8daa                	mv	s11,a0
   17e7a:	e90ff06f          	j	1750a <_vfiprintf_r+0x108>
   17e7e:	6669                	lui	a2,0x1a
   17e80:	020cf693          	andi	a3,s9,32
   17e84:	9f860613          	addi	a2,a2,-1544 # 199f8 <__clzdi2+0x9a>
   17e88:	008c0e13          	addi	t3,s8,8
   17e8c:	e2a1                	bnez	a3,17ecc <_vfiprintf_r+0xaca>
   17e8e:	010cf693          	andi	a3,s9,16
   17e92:	ee8d                	bnez	a3,17ecc <_vfiprintf_r+0xaca>
   17e94:	040cf693          	andi	a3,s9,64
   17e98:	16068c63          	beqz	a3,18010 <_vfiprintf_r+0xc0e>
   17e9c:	000c5683          	lhu	a3,0(s8)
   17ea0:	00d035b3          	snez	a1,a3
   17ea4:	00bcf533          	and	a0,s9,a1
   17ea8:	e90d                	bnez	a0,17eda <_vfiprintf_r+0xad8>
   17eaa:	04010ba3          	sb	zero,87(sp)
   17eae:	bffcfc93          	andi	s9,s9,-1025
   17eb2:	8c72                	mv	s8,t3
   17eb4:	4e81                	li	t4,0
   17eb6:	a008d4e3          	bgez	a7,178be <_vfiprintf_r+0x4bc>
   17eba:	b759                	j	17e40 <_vfiprintf_r+0xa3e>
   17ebc:	6669                	lui	a2,0x1a
   17ebe:	020cf693          	andi	a3,s9,32
   17ec2:	9e060613          	addi	a2,a2,-1568 # 199e0 <__clzdi2+0x82>
   17ec6:	008c0e13          	addi	t3,s8,8
   17eca:	d2f1                	beqz	a3,17e8e <_vfiprintf_r+0xa8c>
   17ecc:	000c3683          	ld	a3,0(s8)
   17ed0:	00d035b3          	snez	a1,a3
   17ed4:	00bcf533          	and	a0,s9,a1
   17ed8:	d969                	beqz	a0,17eaa <_vfiprintf_r+0xaa8>
   17eda:	04e10ca3          	sb	a4,89(sp)
   17ede:	03000713          	li	a4,48
   17ee2:	04010ba3          	sb	zero,87(sp)
   17ee6:	04e10c23          	sb	a4,88(sp)
   17eea:	1408d163          	bgez	a7,1802c <_vfiprintf_r+0xc2a>
   17eee:	bffcf313          	andi	t1,s9,-1025
   17ef2:	00236c93          	ori	s9,t1,2
   17ef6:	8c72                	mv	s8,t3
   17ef8:	4e81                	li	t4,0
   17efa:	4509                	li	a0,2
   17efc:	b791                	j	17e40 <_vfiprintf_r+0xa3e>
   17efe:	8552                	mv	a0,s4
   17f00:	e83e                	sd	a5,16(sp)
   17f02:	c01f80ef          	jal	10b02 <strlen>
   17f06:	00050b1b          	sext.w	s6,a0
   17f0a:	67c2                	ld	a5,16(sp)
   17f0c:	875a                	mv	a4,s6
   17f0e:	000b5363          	bgez	s6,17f14 <_vfiprintf_r+0xb12>
   17f12:	4701                	li	a4,0
   17f14:	05714683          	lbu	a3,87(sp)
   17f18:	0007091b          	sext.w	s2,a4
   17f1c:	ca81                	beqz	a3,17f2c <_vfiprintf_r+0xb2a>
   17f1e:	0017091b          	addiw	s2,a4,1
   17f22:	4881                	li	a7,0
   17f24:	fd0ff06f          	j	176f4 <_vfiprintf_r+0x2f2>
   17f28:	8b46                	mv	s6,a7
   17f2a:	8946                	mv	s2,a7
   17f2c:	4881                	li	a7,0
   17f2e:	e3aff06f          	j	17568 <_vfiprintf_r+0x166>
   17f32:	200cf713          	andi	a4,s9,512
   17f36:	04010ba3          	sb	zero,87(sp)
   17f3a:	12071863          	bnez	a4,1806a <_vfiprintf_r+0xc68>
   17f3e:	000c6d03          	lwu	s10,0(s8)
   17f42:	9008dee3          	bgez	a7,1785e <_vfiprintf_r+0x45c>
   17f46:	8c2a                	mv	s8,a0
   17f48:	b8a1                	j	177a0 <_vfiprintf_r+0x39e>
   17f4a:	6502                	ld	a0,0(sp)
   17f4c:	1090                	addi	a2,sp,96
   17f4e:	85ce                	mv	a1,s3
   17f50:	e846                	sd	a7,16(sp)
   17f52:	e8afb0ef          	jal	135dc <__sprint_r>
   17f56:	8faa                	mv	t6,a0
   17f58:	f0051863          	bnez	a0,17668 <_vfiprintf_r+0x266>
   17f5c:	05714783          	lbu	a5,87(sp)
   17f60:	76c6                	ld	a3,112(sp)
   17f62:	5726                	lw	a4,104(sp)
   17f64:	68c2                	ld	a7,16(sp)
   17f66:	ebdd                	bnez	a5,1801c <_vfiprintf_r+0xc1a>
   17f68:	77a2                	ld	a5,40(sp)
   17f6a:	cfe9                	beqz	a5,18044 <_vfiprintf_r+0xc42>
   17f6c:	87d6                	mv	a5,s5
   17f6e:	e3aff06f          	j	175a8 <_vfiprintf_r+0x1a6>
   17f72:	1679                	addi	a2,a2,-2
   17f74:	40cb0b3b          	subw	s6,s6,a2
   17f78:	feda0fa3          	sb	a3,-1(s4)
   17f7c:	0008891b          	sext.w	s2,a7
   17f80:	0168d463          	bge	a7,s6,17f88 <_vfiprintf_r+0xb86>
   17f84:	000b091b          	sext.w	s2,s6
   17f88:	8a32                	mv	s4,a2
   17f8a:	bda1                	j	17de2 <_vfiprintf_r+0x9e0>
   17f8c:	d8cf80ef          	jal	10518 <__sinit>
   17f90:	c8cff06f          	j	1741c <_vfiprintf_r+0x1a>
   17f94:	001dc703          	lbu	a4,1(s11)
   17f98:	200cec93          	ori	s9,s9,512
   17f9c:	0d85                	addi	s11,s11,1
   17f9e:	d68ff06f          	j	17506 <_vfiprintf_r+0x104>
   17fa2:	001dc703          	lbu	a4,1(s11)
   17fa6:	020cec93          	ori	s9,s9,32
   17faa:	0d85                	addi	s11,s11,1
   17fac:	d5aff06f          	j	17506 <_vfiprintf_r+0x104>
   17fb0:	76c6                	ld	a3,112(sp)
   17fb2:	5726                	lw	a4,104(sp)
   17fb4:	004cf913          	andi	s2,s9,4
   17fb8:	85b6                	mv	a1,a3
   17fba:	863a                	mv	a2,a4
   17fbc:	8caa                	mv	s9,a0
   17fbe:	4b01                	li	s6,0
   17fc0:	a00901e3          	beqz	s2,179c2 <_vfiprintf_r+0x5c0>
   17fc4:	4901                	li	s2,0
   17fc6:	4881                	li	a7,0
   17fc8:	0dc10a13          	addi	s4,sp,220
   17fcc:	dfcff06f          	j	175c8 <_vfiprintf_r+0x1c6>
   17fd0:	4719                	li	a4,6
   17fd2:	0008891b          	sext.w	s2,a7
   17fd6:	07176463          	bltu	a4,a7,1803e <_vfiprintf_r+0xc3c>
   17fda:	6e69                	lui	t3,0x1a
   17fdc:	8b4a                	mv	s6,s2
   17fde:	a10e0a13          	addi	s4,t3,-1520 # 19a10 <__clzdi2+0xb2>
   17fe2:	4881                	li	a7,0
   17fe4:	d84ff06f          	j	17568 <_vfiprintf_r+0x166>
   17fe8:	200cf713          	andi	a4,s9,512
   17fec:	cf49                	beqz	a4,18086 <_vfiprintf_r+0xc84>
   17fee:	000c4683          	lbu	a3,0(s8)
   17ff2:	8966                	mv	s2,s9
   17ff4:	8c2a                	mv	s8,a0
   17ff6:	805ff06f          	j	177fa <_vfiprintf_r+0x3f8>
   17ffa:	200cf713          	andi	a4,s9,512
   17ffe:	c341                	beqz	a4,1807e <_vfiprintf_r+0xc7c>
   18000:	018d1d1b          	slliw	s10,s10,0x18
   18004:	418d5d1b          	sraiw	s10,s10,0x18
   18008:	8c2a                	mv	s8,a0
   1800a:	876a                	mv	a4,s10
   1800c:	ec0ff06f          	j	176cc <_vfiprintf_r+0x2ca>
   18010:	200cf693          	andi	a3,s9,512
   18014:	c2b5                	beqz	a3,18078 <_vfiprintf_r+0xc76>
   18016:	000c4683          	lbu	a3,0(s8)
   1801a:	b559                	j	17ea0 <_vfiprintf_r+0xa9e>
   1801c:	87d6                	mv	a5,s5
   1801e:	d6cff06f          	j	1758a <_vfiprintf_r+0x188>
   18022:	6669                	lui	a2,0x1a
   18024:	13060613          	addi	a2,a2,304 # 1a130 <zeroes.0>
   18028:	e832                	sd	a2,16(sp)
   1802a:	b995                	j	17c9e <_vfiprintf_r+0x89c>
   1802c:	b7fcf313          	andi	t1,s9,-1153
   18030:	00236c93          	ori	s9,t1,2
   18034:	8c72                	mv	s8,t3
   18036:	4509                	li	a0,2
   18038:	05714e83          	lbu	t4,87(sp)
   1803c:	b511                	j	17e40 <_vfiprintf_r+0xa3e>
   1803e:	0007091b          	sext.w	s2,a4
   18042:	bf61                	j	17fda <_vfiprintf_r+0xbd8>
   18044:	87d6                	mv	a5,s5
   18046:	d82ff06f          	j	175c8 <_vfiprintf_r+0x1c6>
   1804a:	8c2a                	mv	s8,a0
   1804c:	8cf2                	mv	s9,t3
   1804e:	4881                	li	a7,0
   18050:	0dc10a13          	addi	s4,sp,220
   18054:	4905                	li	s2,1
   18056:	e9eff06f          	j	176f4 <_vfiprintf_r+0x2f2>
   1805a:	000c3703          	ld	a4,0(s8)
   1805e:	6622                	ld	a2,8(sp)
   18060:	8c36                	mv	s8,a3
   18062:	00c71023          	sh	a2,0(a4)
   18066:	c2eff06f          	j	17494 <_vfiprintf_r+0x92>
   1806a:	000c4d03          	lbu	s10,0(s8)
   1806e:	fe08d863          	bgez	a7,1785e <_vfiprintf_r+0x45c>
   18072:	8c2a                	mv	s8,a0
   18074:	f2cff06f          	j	177a0 <_vfiprintf_r+0x39e>
   18078:	000c6683          	lwu	a3,0(s8)
   1807c:	b515                	j	17ea0 <_vfiprintf_r+0xa9e>
   1807e:	8c2a                	mv	s8,a0
   18080:	876a                	mv	a4,s10
   18082:	e4aff06f          	j	176cc <_vfiprintf_r+0x2ca>
   18086:	000c6683          	lwu	a3,0(s8)
   1808a:	8966                	mv	s2,s9
   1808c:	8c2a                	mv	s8,a0
   1808e:	f6cff06f          	j	177fa <_vfiprintf_r+0x3f8>
   18092:	8caa                	mv	s9,a0
   18094:	f0cff06f          	j	177a0 <_vfiprintf_r+0x39e>
   18098:	6502                	ld	a0,0(sp)
   1809a:	1090                	addi	a2,sp,96
   1809c:	85ce                	mv	a1,s3
   1809e:	d3efb0ef          	jal	135dc <__sprint_r>
   180a2:	dc6ff06f          	j	17668 <_vfiprintf_r+0x266>
   180a6:	6606                	ld	a2,64(sp)
   180a8:	75e2                	ld	a1,56(sp)
   180aa:	e4c6                	sd	a7,72(sp)
   180ac:	40ca0733          	sub	a4,s4,a2
   180b0:	853a                	mv	a0,a4
   180b2:	f43e                	sd	a5,40(sp)
   180b4:	f076                	sd	t4,32(sp)
   180b6:	e83a                	sd	a4,16(sp)
   180b8:	ec5fb0ef          	jal	13f7c <strncpy>
   180bc:	ccccd5b7          	lui	a1,0xccccd
   180c0:	ccd58593          	addi	a1,a1,-819 # ffffffffcccccccd <__BSS_END__+0xffffffffcccb08b5>
   180c4:	02059613          	slli	a2,a1,0x20
   180c8:	962e                	add	a2,a2,a1
   180ca:	02cd3d33          	mulhu	s10,s10,a2
   180ce:	77c2                	ld	a5,48(sp)
   180d0:	6742                	ld	a4,16(sp)
   180d2:	7e82                	ld	t4,32(sp)
   180d4:	0017c583          	lbu	a1,1(a5)
   180d8:	68a6                	ld	a7,72(sp)
   180da:	fff70a13          	addi	s4,a4,-1
   180de:	00b035b3          	snez	a1,a1
   180e2:	97ae                	add	a5,a5,a1
   180e4:	f83e                	sd	a5,48(sp)
   180e6:	003d5d13          	srli	s10,s10,0x3
   180ea:	02cd3633          	mulhu	a2,s10,a2
   180ee:	77a2                	ld	a5,40(sp)
   180f0:	4585                	li	a1,1
   180f2:	46a5                	li	a3,9
   180f4:	00365513          	srli	a0,a2,0x3
   180f8:	00251613          	slli	a2,a0,0x2
   180fc:	962a                	add	a2,a2,a0
   180fe:	0606                	slli	a2,a2,0x1
   18100:	40cd0633          	sub	a2,s10,a2
   18104:	0306061b          	addiw	a2,a2,48
   18108:	fec70fa3          	sb	a2,-1(a4)
   1810c:	ba65                	j	17ac4 <_vfiprintf_r+0x6c2>
   1810e:	e0070de3          	beqz	a4,17f28 <_vfiprintf_r+0xb26>
   18112:	0018891b          	addiw	s2,a7,1
   18116:	8b46                	mv	s6,a7
   18118:	4881                	li	a7,0
   1811a:	ddaff06f          	j	176f4 <_vfiprintf_r+0x2f2>
   1811e:	c310                	sw	a2,0(a4)
   18120:	8c36                	mv	s8,a3
   18122:	b72ff06f          	j	17494 <_vfiprintf_r+0x92>
   18126:	57fd                	li	a5,-1
   18128:	e43e                	sd	a5,8(sp)
   1812a:	d4aff06f          	j	17674 <_vfiprintf_r+0x272>
   1812e:	8c2a                	mv	s8,a0
   18130:	8cf2                	mv	s9,t3
   18132:	bd49                	j	17fc4 <_vfiprintf_r+0xbc2>
   18134:	8c2a                	mv	s8,a0
   18136:	8cf2                	mv	s9,t3
   18138:	e68ff06f          	j	177a0 <_vfiprintf_r+0x39e>
   1813c:	000c2703          	lw	a4,0(s8)
   18140:	0c21                	addi	s8,s8,8
   18142:	0007089b          	sext.w	a7,a4
   18146:	00075363          	bgez	a4,1814c <_vfiprintf_r+0xd4a>
   1814a:	58fd                	li	a7,-1
   1814c:	001dc703          	lbu	a4,1(s11)
   18150:	8daa                	mv	s11,a0
   18152:	bb4ff06f          	j	17506 <_vfiprintf_r+0x104>
   18156:	8c72                	mv	s8,t3
   18158:	e48ff06f          	j	177a0 <_vfiprintf_r+0x39e>
   1815c:	8966                	mv	s2,s9
   1815e:	82bff06f          	j	17988 <_vfiprintf_r+0x586>

0000000000018162 <vfiprintf>:
   18162:	872a                	mv	a4,a0
   18164:	1f81b503          	ld	a0,504(gp) # 1be10 <_impure_ptr>
   18168:	86b2                	mv	a3,a2
   1816a:	862e                	mv	a2,a1
   1816c:	85ba                	mv	a1,a4
   1816e:	a94ff06f          	j	17402 <_vfiprintf_r>

0000000000018172 <__sbprintf>:
   18172:	0105d783          	lhu	a5,16(a1)
   18176:	0ac5ae83          	lw	t4,172(a1)
   1817a:	0125de03          	lhu	t3,18(a1)
   1817e:	0305b303          	ld	t1,48(a1)
   18182:	0405b883          	ld	a7,64(a1)
   18186:	b2010113          	addi	sp,sp,-1248
   1818a:	9bf5                	andi	a5,a5,-3
   1818c:	0c010813          	addi	a6,sp,192
   18190:	40000713          	li	a4,1024
   18194:	4c813823          	sd	s0,1232(sp)
   18198:	842e                	mv	s0,a1
   1819a:	080c                	addi	a1,sp,16
   1819c:	4c913423          	sd	s1,1224(sp)
   181a0:	02f11023          	sh	a5,32(sp)
   181a4:	4c113c23          	sd	ra,1240(sp)
   181a8:	dc02                	sw	zero,56(sp)
   181aa:	df76                	sw	t4,188(sp)
   181ac:	03c11123          	sh	t3,34(sp)
   181b0:	e09a                	sd	t1,64(sp)
   181b2:	e8c6                	sd	a7,80(sp)
   181b4:	e842                	sd	a6,16(sp)
   181b6:	f442                	sd	a6,40(sp)
   181b8:	ce3a                	sw	a4,28(sp)
   181ba:	d83a                	sw	a4,48(sp)
   181bc:	84aa                	mv	s1,a0
   181be:	a44ff0ef          	jal	17402 <_vfiprintf_r>
   181c2:	87aa                	mv	a5,a0
   181c4:	02055763          	bgez	a0,181f2 <__sbprintf+0x80>
   181c8:	02015703          	lhu	a4,32(sp)
   181cc:	04077713          	andi	a4,a4,64
   181d0:	c719                	beqz	a4,181de <__sbprintf+0x6c>
   181d2:	01045703          	lhu	a4,16(s0)
   181d6:	04076713          	ori	a4,a4,64
   181da:	00e41823          	sh	a4,16(s0)
   181de:	4d813083          	ld	ra,1240(sp)
   181e2:	4d013403          	ld	s0,1232(sp)
   181e6:	4c813483          	ld	s1,1224(sp)
   181ea:	853e                	mv	a0,a5
   181ec:	4e010113          	addi	sp,sp,1248
   181f0:	8082                	ret
   181f2:	e42a                	sd	a0,8(sp)
   181f4:	080c                	addi	a1,sp,16
   181f6:	8526                	mv	a0,s1
   181f8:	e76fb0ef          	jal	1386e <_fflush_r>
   181fc:	67a2                	ld	a5,8(sp)
   181fe:	d569                	beqz	a0,181c8 <__sbprintf+0x56>
   18200:	57fd                	li	a5,-1
   18202:	b7d9                	j	181c8 <__sbprintf+0x56>

0000000000018204 <__errno>:
   18204:	1f81b503          	ld	a0,504(gp) # 1be10 <_impure_ptr>
   18208:	8082                	ret

000000000001820a <abort>:
   1820a:	1141                	addi	sp,sp,-16
   1820c:	4519                	li	a0,6
   1820e:	e406                	sd	ra,8(sp)
   18210:	178000ef          	jal	18388 <raise>
   18214:	4505                	li	a0,1
   18216:	360000ef          	jal	18576 <_exit>

000000000001821a <_init_signal_r>:
   1821a:	15053703          	ld	a4,336(a0)
   1821e:	c319                	beqz	a4,18224 <_init_signal_r+0xa>
   18220:	4501                	li	a0,0
   18222:	8082                	ret
   18224:	1101                	addi	sp,sp,-32
   18226:	10000593          	li	a1,256
   1822a:	ec06                	sd	ra,24(sp)
   1822c:	e42a                	sd	a0,8(sp)
   1822e:	d5ff80ef          	jal	10f8c <_malloc_r>
   18232:	67a2                	ld	a5,8(sp)
   18234:	14a7b823          	sd	a0,336(a5)
   18238:	cd01                	beqz	a0,18250 <_init_signal_r+0x36>
   1823a:	10050793          	addi	a5,a0,256
   1823e:	00053023          	sd	zero,0(a0)
   18242:	0521                	addi	a0,a0,8
   18244:	fef51de3          	bne	a0,a5,1823e <_init_signal_r+0x24>
   18248:	4501                	li	a0,0
   1824a:	60e2                	ld	ra,24(sp)
   1824c:	6105                	addi	sp,sp,32
   1824e:	8082                	ret
   18250:	557d                	li	a0,-1
   18252:	bfe5                	j	1824a <_init_signal_r+0x30>

0000000000018254 <_signal_r>:
   18254:	477d                	li	a4,31
   18256:	00b76a63          	bltu	a4,a1,1826a <_signal_r+0x16>
   1825a:	15053683          	ld	a3,336(a0)
   1825e:	ca91                	beqz	a3,18272 <_signal_r+0x1e>
   18260:	058e                	slli	a1,a1,0x3
   18262:	96ae                	add	a3,a3,a1
   18264:	6288                	ld	a0,0(a3)
   18266:	e290                	sd	a2,0(a3)
   18268:	8082                	ret
   1826a:	4759                	li	a4,22
   1826c:	c118                	sw	a4,0(a0)
   1826e:	557d                	li	a0,-1
   18270:	8082                	ret
   18272:	7179                	addi	sp,sp,-48
   18274:	e42e                	sd	a1,8(sp)
   18276:	10000593          	li	a1,256
   1827a:	f406                	sd	ra,40(sp)
   1827c:	ec2a                	sd	a0,24(sp)
   1827e:	e832                	sd	a2,16(sp)
   18280:	d0df80ef          	jal	10f8c <_malloc_r>
   18284:	67e2                	ld	a5,24(sp)
   18286:	86aa                	mv	a3,a0
   18288:	14a7b823          	sd	a0,336(a5)
   1828c:	c11d                	beqz	a0,182b2 <_signal_r+0x5e>
   1828e:	6642                	ld	a2,16(sp)
   18290:	6722                	ld	a4,8(sp)
   18292:	87aa                	mv	a5,a0
   18294:	10050593          	addi	a1,a0,256
   18298:	0007b023          	sd	zero,0(a5)
   1829c:	07a1                	addi	a5,a5,8
   1829e:	fef59de3          	bne	a1,a5,18298 <_signal_r+0x44>
   182a2:	00371593          	slli	a1,a4,0x3
   182a6:	96ae                	add	a3,a3,a1
   182a8:	6288                	ld	a0,0(a3)
   182aa:	e290                	sd	a2,0(a3)
   182ac:	70a2                	ld	ra,40(sp)
   182ae:	6145                	addi	sp,sp,48
   182b0:	8082                	ret
   182b2:	557d                	li	a0,-1
   182b4:	bfe5                	j	182ac <_signal_r+0x58>

00000000000182b6 <_raise_r>:
   182b6:	47fd                	li	a5,31
   182b8:	04b7ec63          	bltu	a5,a1,18310 <_raise_r+0x5a>
   182bc:	15053783          	ld	a5,336(a0)
   182c0:	1101                	addi	sp,sp,-32
   182c2:	ec06                	sd	ra,24(sp)
   182c4:	872a                	mv	a4,a0
   182c6:	862e                	mv	a2,a1
   182c8:	c785                	beqz	a5,182f0 <_raise_r+0x3a>
   182ca:	00359693          	slli	a3,a1,0x3
   182ce:	97b6                	add	a5,a5,a3
   182d0:	6394                	ld	a3,0(a5)
   182d2:	ce99                	beqz	a3,182f0 <_raise_r+0x3a>
   182d4:	4505                	li	a0,1
   182d6:	00a68963          	beq	a3,a0,182e8 <_raise_r+0x32>
   182da:	55fd                	li	a1,-1
   182dc:	02b68563          	beq	a3,a1,18306 <_raise_r+0x50>
   182e0:	0007b023          	sd	zero,0(a5)
   182e4:	8532                	mv	a0,a2
   182e6:	9682                	jalr	a3
   182e8:	60e2                	ld	ra,24(sp)
   182ea:	4501                	li	a0,0
   182ec:	6105                	addi	sp,sp,32
   182ee:	8082                	ret
   182f0:	853a                	mv	a0,a4
   182f2:	e432                	sd	a2,8(sp)
   182f4:	e03a                	sd	a4,0(sp)
   182f6:	254000ef          	jal	1854a <_getpid_r>
   182fa:	6622                	ld	a2,8(sp)
   182fc:	60e2                	ld	ra,24(sp)
   182fe:	85aa                	mv	a1,a0
   18300:	6502                	ld	a0,0(sp)
   18302:	6105                	addi	sp,sp,32
   18304:	a431                	j	18510 <_kill_r>
   18306:	60e2                	ld	ra,24(sp)
   18308:	47d9                	li	a5,22
   1830a:	c31c                	sw	a5,0(a4)
   1830c:	6105                	addi	sp,sp,32
   1830e:	8082                	ret
   18310:	47d9                	li	a5,22
   18312:	c11c                	sw	a5,0(a0)
   18314:	557d                	li	a0,-1
   18316:	8082                	ret

0000000000018318 <__sigtramp_r>:
   18318:	477d                	li	a4,31
   1831a:	06b76563          	bltu	a4,a1,18384 <__sigtramp_r+0x6c>
   1831e:	15053703          	ld	a4,336(a0)
   18322:	1101                	addi	sp,sp,-32
   18324:	ec06                	sd	ra,24(sp)
   18326:	862e                	mv	a2,a1
   18328:	c715                	beqz	a4,18354 <__sigtramp_r+0x3c>
   1832a:	00361793          	slli	a5,a2,0x3
   1832e:	973e                	add	a4,a4,a5
   18330:	631c                	ld	a5,0(a4)
   18332:	4505                	li	a0,1
   18334:	cf89                	beqz	a5,1834e <__sigtramp_r+0x36>
   18336:	56fd                	li	a3,-1
   18338:	04d78463          	beq	a5,a3,18380 <__sigtramp_r+0x68>
   1833c:	86aa                	mv	a3,a0
   1833e:	450d                	li	a0,3
   18340:	00d78763          	beq	a5,a3,1834e <__sigtramp_r+0x36>
   18344:	8532                	mv	a0,a2
   18346:	00073023          	sd	zero,0(a4)
   1834a:	9782                	jalr	a5
   1834c:	4501                	li	a0,0
   1834e:	60e2                	ld	ra,24(sp)
   18350:	6105                	addi	sp,sp,32
   18352:	8082                	ret
   18354:	e02e                	sd	a1,0(sp)
   18356:	10000593          	li	a1,256
   1835a:	e42a                	sd	a0,8(sp)
   1835c:	c31f80ef          	jal	10f8c <_malloc_r>
   18360:	67a2                	ld	a5,8(sp)
   18362:	872a                	mv	a4,a0
   18364:	10050693          	addi	a3,a0,256
   18368:	14a7b823          	sd	a0,336(a5)
   1836c:	6602                	ld	a2,0(sp)
   1836e:	87aa                	mv	a5,a0
   18370:	557d                	li	a0,-1
   18372:	df71                	beqz	a4,1834e <__sigtramp_r+0x36>
   18374:	0007b023          	sd	zero,0(a5)
   18378:	07a1                	addi	a5,a5,8
   1837a:	fef69de3          	bne	a3,a5,18374 <__sigtramp_r+0x5c>
   1837e:	b775                	j	1832a <__sigtramp_r+0x12>
   18380:	4509                	li	a0,2
   18382:	b7f1                	j	1834e <__sigtramp_r+0x36>
   18384:	557d                	li	a0,-1
   18386:	8082                	ret

0000000000018388 <raise>:
   18388:	47fd                	li	a5,31
   1838a:	1f81b803          	ld	a6,504(gp) # 1be10 <_impure_ptr>
   1838e:	04a7ec63          	bltu	a5,a0,183e6 <raise+0x5e>
   18392:	15083783          	ld	a5,336(a6)
   18396:	1101                	addi	sp,sp,-32
   18398:	ec06                	sd	ra,24(sp)
   1839a:	862a                	mv	a2,a0
   1839c:	c39d                	beqz	a5,183c2 <raise+0x3a>
   1839e:	00351713          	slli	a4,a0,0x3
   183a2:	97ba                	add	a5,a5,a4
   183a4:	6398                	ld	a4,0(a5)
   183a6:	cf11                	beqz	a4,183c2 <raise+0x3a>
   183a8:	4685                	li	a3,1
   183aa:	00d70863          	beq	a4,a3,183ba <raise+0x32>
   183ae:	567d                	li	a2,-1
   183b0:	02c70463          	beq	a4,a2,183d8 <raise+0x50>
   183b4:	0007b023          	sd	zero,0(a5)
   183b8:	9702                	jalr	a4
   183ba:	60e2                	ld	ra,24(sp)
   183bc:	4501                	li	a0,0
   183be:	6105                	addi	sp,sp,32
   183c0:	8082                	ret
   183c2:	8542                	mv	a0,a6
   183c4:	e432                	sd	a2,8(sp)
   183c6:	e042                	sd	a6,0(sp)
   183c8:	182000ef          	jal	1854a <_getpid_r>
   183cc:	6622                	ld	a2,8(sp)
   183ce:	60e2                	ld	ra,24(sp)
   183d0:	85aa                	mv	a1,a0
   183d2:	6502                	ld	a0,0(sp)
   183d4:	6105                	addi	sp,sp,32
   183d6:	aa2d                	j	18510 <_kill_r>
   183d8:	60e2                	ld	ra,24(sp)
   183da:	47d9                	li	a5,22
   183dc:	00f82023          	sw	a5,0(a6)
   183e0:	8536                	mv	a0,a3
   183e2:	6105                	addi	sp,sp,32
   183e4:	8082                	ret
   183e6:	47d9                	li	a5,22
   183e8:	00f82023          	sw	a5,0(a6)
   183ec:	557d                	li	a0,-1
   183ee:	8082                	ret

00000000000183f0 <signal>:
   183f0:	477d                	li	a4,31
   183f2:	1f81b783          	ld	a5,504(gp) # 1be10 <_impure_ptr>
   183f6:	00a76c63          	bltu	a4,a0,1840e <signal+0x1e>
   183fa:	872a                	mv	a4,a0
   183fc:	1507b503          	ld	a0,336(a5)
   18400:	c919                	beqz	a0,18416 <signal+0x26>
   18402:	070e                	slli	a4,a4,0x3
   18404:	00e507b3          	add	a5,a0,a4
   18408:	6388                	ld	a0,0(a5)
   1840a:	e38c                	sd	a1,0(a5)
   1840c:	8082                	ret
   1840e:	4759                	li	a4,22
   18410:	c398                	sw	a4,0(a5)
   18412:	557d                	li	a0,-1
   18414:	8082                	ret
   18416:	7179                	addi	sp,sp,-48
   18418:	ec2e                	sd	a1,24(sp)
   1841a:	853e                	mv	a0,a5
   1841c:	10000593          	li	a1,256
   18420:	e43e                	sd	a5,8(sp)
   18422:	f406                	sd	ra,40(sp)
   18424:	e83a                	sd	a4,16(sp)
   18426:	b67f80ef          	jal	10f8c <_malloc_r>
   1842a:	67a2                	ld	a5,8(sp)
   1842c:	14a7b823          	sd	a0,336(a5)
   18430:	c11d                	beqz	a0,18456 <signal+0x66>
   18432:	6662                	ld	a2,24(sp)
   18434:	6742                	ld	a4,16(sp)
   18436:	87aa                	mv	a5,a0
   18438:	10050693          	addi	a3,a0,256
   1843c:	0007b023          	sd	zero,0(a5)
   18440:	07a1                	addi	a5,a5,8
   18442:	fef69de3          	bne	a3,a5,1843c <signal+0x4c>
   18446:	070e                	slli	a4,a4,0x3
   18448:	00e507b3          	add	a5,a0,a4
   1844c:	6388                	ld	a0,0(a5)
   1844e:	e390                	sd	a2,0(a5)
   18450:	70a2                	ld	ra,40(sp)
   18452:	6145                	addi	sp,sp,48
   18454:	8082                	ret
   18456:	557d                	li	a0,-1
   18458:	bfe5                	j	18450 <signal+0x60>

000000000001845a <_init_signal>:
   1845a:	1f81b783          	ld	a5,504(gp) # 1be10 <_impure_ptr>
   1845e:	1507b703          	ld	a4,336(a5)
   18462:	c319                	beqz	a4,18468 <_init_signal+0xe>
   18464:	4501                	li	a0,0
   18466:	8082                	ret
   18468:	1101                	addi	sp,sp,-32
   1846a:	853e                	mv	a0,a5
   1846c:	10000593          	li	a1,256
   18470:	e43e                	sd	a5,8(sp)
   18472:	ec06                	sd	ra,24(sp)
   18474:	b19f80ef          	jal	10f8c <_malloc_r>
   18478:	67a2                	ld	a5,8(sp)
   1847a:	14a7b823          	sd	a0,336(a5)
   1847e:	cd01                	beqz	a0,18496 <_init_signal+0x3c>
   18480:	10050793          	addi	a5,a0,256
   18484:	00053023          	sd	zero,0(a0)
   18488:	0521                	addi	a0,a0,8
   1848a:	fef51de3          	bne	a0,a5,18484 <_init_signal+0x2a>
   1848e:	4501                	li	a0,0
   18490:	60e2                	ld	ra,24(sp)
   18492:	6105                	addi	sp,sp,32
   18494:	8082                	ret
   18496:	557d                	li	a0,-1
   18498:	bfe5                	j	18490 <_init_signal+0x36>

000000000001849a <__sigtramp>:
   1849a:	47fd                	li	a5,31
   1849c:	06a7e863          	bltu	a5,a0,1850c <__sigtramp+0x72>
   184a0:	1f81b783          	ld	a5,504(gp) # 1be10 <_impure_ptr>
   184a4:	1101                	addi	sp,sp,-32
   184a6:	ec06                	sd	ra,24(sp)
   184a8:	1507b703          	ld	a4,336(a5)
   184ac:	862a                	mv	a2,a0
   184ae:	c715                	beqz	a4,184da <__sigtramp+0x40>
   184b0:	00361793          	slli	a5,a2,0x3
   184b4:	973e                	add	a4,a4,a5
   184b6:	631c                	ld	a5,0(a4)
   184b8:	4505                	li	a0,1
   184ba:	cf89                	beqz	a5,184d4 <__sigtramp+0x3a>
   184bc:	56fd                	li	a3,-1
   184be:	04d78563          	beq	a5,a3,18508 <__sigtramp+0x6e>
   184c2:	86aa                	mv	a3,a0
   184c4:	450d                	li	a0,3
   184c6:	00d78763          	beq	a5,a3,184d4 <__sigtramp+0x3a>
   184ca:	8532                	mv	a0,a2
   184cc:	00073023          	sd	zero,0(a4)
   184d0:	9782                	jalr	a5
   184d2:	4501                	li	a0,0
   184d4:	60e2                	ld	ra,24(sp)
   184d6:	6105                	addi	sp,sp,32
   184d8:	8082                	ret
   184da:	e42a                	sd	a0,8(sp)
   184dc:	10000593          	li	a1,256
   184e0:	853e                	mv	a0,a5
   184e2:	e03e                	sd	a5,0(sp)
   184e4:	aa9f80ef          	jal	10f8c <_malloc_r>
   184e8:	6782                	ld	a5,0(sp)
   184ea:	872a                	mv	a4,a0
   184ec:	10050693          	addi	a3,a0,256
   184f0:	14a7b823          	sd	a0,336(a5)
   184f4:	6622                	ld	a2,8(sp)
   184f6:	87aa                	mv	a5,a0
   184f8:	557d                	li	a0,-1
   184fa:	df69                	beqz	a4,184d4 <__sigtramp+0x3a>
   184fc:	0007b023          	sd	zero,0(a5)
   18500:	07a1                	addi	a5,a5,8
   18502:	fef69de3          	bne	a3,a5,184fc <__sigtramp+0x62>
   18506:	b76d                	j	184b0 <__sigtramp+0x16>
   18508:	4509                	li	a0,2
   1850a:	b7e9                	j	184d4 <__sigtramp+0x3a>
   1850c:	557d                	li	a0,-1
   1850e:	8082                	ret

0000000000018510 <_kill_r>:
   18510:	1101                	addi	sp,sp,-32
   18512:	87ae                	mv	a5,a1
   18514:	e822                	sd	s0,16(sp)
   18516:	e426                	sd	s1,8(sp)
   18518:	85b2                	mv	a1,a2
   1851a:	84aa                	mv	s1,a0
   1851c:	853e                	mv	a0,a5
   1851e:	ec06                	sd	ra,24(sp)
   18520:	2001ac23          	sw	zero,536(gp) # 1be30 <errno>
   18524:	0e0000ef          	jal	18604 <_kill>
   18528:	57fd                	li	a5,-1
   1852a:	00f50763          	beq	a0,a5,18538 <_kill_r+0x28>
   1852e:	60e2                	ld	ra,24(sp)
   18530:	6442                	ld	s0,16(sp)
   18532:	64a2                	ld	s1,8(sp)
   18534:	6105                	addi	sp,sp,32
   18536:	8082                	ret
   18538:	2181a783          	lw	a5,536(gp) # 1be30 <errno>
   1853c:	dbed                	beqz	a5,1852e <_kill_r+0x1e>
   1853e:	60e2                	ld	ra,24(sp)
   18540:	6442                	ld	s0,16(sp)
   18542:	c09c                	sw	a5,0(s1)
   18544:	64a2                	ld	s1,8(sp)
   18546:	6105                	addi	sp,sp,32
   18548:	8082                	ret

000000000001854a <_getpid_r>:
   1854a:	a841                	j	185da <_getpid>

000000000001854c <_close>:
   1854c:	03900893          	li	a7,57
   18550:	00000073          	ecall
   18554:	00054463          	bltz	a0,1855c <_close+0x10>
   18558:	2501                	sext.w	a0,a0
   1855a:	8082                	ret
   1855c:	1101                	addi	sp,sp,-32
   1855e:	ec06                	sd	ra,24(sp)
   18560:	e42a                	sd	a0,8(sp)
   18562:	ca3ff0ef          	jal	18204 <__errno>
   18566:	67a2                	ld	a5,8(sp)
   18568:	60e2                	ld	ra,24(sp)
   1856a:	40f007bb          	negw	a5,a5
   1856e:	c11c                	sw	a5,0(a0)
   18570:	557d                	li	a0,-1
   18572:	6105                	addi	sp,sp,32
   18574:	8082                	ret

0000000000018576 <_exit>:
   18576:	05d00893          	li	a7,93
   1857a:	00000073          	ecall
   1857e:	00054363          	bltz	a0,18584 <_exit+0xe>
   18582:	a001                	j	18582 <_exit+0xc>
   18584:	1101                	addi	sp,sp,-32
   18586:	ec06                	sd	ra,24(sp)
   18588:	e42a                	sd	a0,8(sp)
   1858a:	c7bff0ef          	jal	18204 <__errno>
   1858e:	67a2                	ld	a5,8(sp)
   18590:	40f007bb          	negw	a5,a5
   18594:	c11c                	sw	a5,0(a0)
   18596:	a001                	j	18596 <_exit+0x20>

0000000000018598 <_fstat>:
   18598:	7135                	addi	sp,sp,-160
   1859a:	872e                	mv	a4,a1
   1859c:	ed06                	sd	ra,152(sp)
   1859e:	e922                	sd	s0,144(sp)
   185a0:	05000893          	li	a7,80
   185a4:	080c                	addi	a1,sp,16
   185a6:	00000073          	ecall
   185aa:	00054d63          	bltz	a0,185c4 <_fstat+0x2c>
   185ae:	0005041b          	sext.w	s0,a0
   185b2:	080c                	addi	a1,sp,16
   185b4:	853a                	mv	a0,a4
   185b6:	134000ef          	jal	186ea <_conv_stat>
   185ba:	60ea                	ld	ra,152(sp)
   185bc:	8522                	mv	a0,s0
   185be:	644a                	ld	s0,144(sp)
   185c0:	610d                	addi	sp,sp,160
   185c2:	8082                	ret
   185c4:	e03a                	sd	a4,0(sp)
   185c6:	e42a                	sd	a0,8(sp)
   185c8:	c3dff0ef          	jal	18204 <__errno>
   185cc:	67a2                	ld	a5,8(sp)
   185ce:	6702                	ld	a4,0(sp)
   185d0:	547d                	li	s0,-1
   185d2:	40f007bb          	negw	a5,a5
   185d6:	c11c                	sw	a5,0(a0)
   185d8:	bfe9                	j	185b2 <_fstat+0x1a>

00000000000185da <_getpid>:
   185da:	4505                	li	a0,1
   185dc:	8082                	ret

00000000000185de <_isatty>:
   185de:	7119                	addi	sp,sp,-128
   185e0:	002c                	addi	a1,sp,8
   185e2:	fc86                	sd	ra,120(sp)
   185e4:	fb5ff0ef          	jal	18598 <_fstat>
   185e8:	57fd                	li	a5,-1
   185ea:	00f50963          	beq	a0,a5,185fc <_isatty+0x1e>
   185ee:	4532                	lw	a0,12(sp)
   185f0:	70e6                	ld	ra,120(sp)
   185f2:	00d5551b          	srliw	a0,a0,0xd
   185f6:	8905                	andi	a0,a0,1
   185f8:	6109                	addi	sp,sp,128
   185fa:	8082                	ret
   185fc:	70e6                	ld	ra,120(sp)
   185fe:	4501                	li	a0,0
   18600:	6109                	addi	sp,sp,128
   18602:	8082                	ret

0000000000018604 <_kill>:
   18604:	1141                	addi	sp,sp,-16
   18606:	e406                	sd	ra,8(sp)
   18608:	bfdff0ef          	jal	18204 <__errno>
   1860c:	60a2                	ld	ra,8(sp)
   1860e:	47d9                	li	a5,22
   18610:	c11c                	sw	a5,0(a0)
   18612:	557d                	li	a0,-1
   18614:	0141                	addi	sp,sp,16
   18616:	8082                	ret

0000000000018618 <_lseek>:
   18618:	03e00893          	li	a7,62
   1861c:	00000073          	ecall
   18620:	00054363          	bltz	a0,18626 <_lseek+0xe>
   18624:	8082                	ret
   18626:	1101                	addi	sp,sp,-32
   18628:	ec06                	sd	ra,24(sp)
   1862a:	e42a                	sd	a0,8(sp)
   1862c:	bd9ff0ef          	jal	18204 <__errno>
   18630:	67a2                	ld	a5,8(sp)
   18632:	60e2                	ld	ra,24(sp)
   18634:	40f007bb          	negw	a5,a5
   18638:	c11c                	sw	a5,0(a0)
   1863a:	57fd                	li	a5,-1
   1863c:	853e                	mv	a0,a5
   1863e:	6105                	addi	sp,sp,32
   18640:	8082                	ret

0000000000018642 <_read>:
   18642:	03f00893          	li	a7,63
   18646:	00000073          	ecall
   1864a:	00054363          	bltz	a0,18650 <_read+0xe>
   1864e:	8082                	ret
   18650:	1101                	addi	sp,sp,-32
   18652:	ec06                	sd	ra,24(sp)
   18654:	e42a                	sd	a0,8(sp)
   18656:	bafff0ef          	jal	18204 <__errno>
   1865a:	67a2                	ld	a5,8(sp)
   1865c:	60e2                	ld	ra,24(sp)
   1865e:	40f007bb          	negw	a5,a5
   18662:	c11c                	sw	a5,0(a0)
   18664:	57fd                	li	a5,-1
   18666:	853e                	mv	a0,a5
   18668:	6105                	addi	sp,sp,32
   1866a:	8082                	ret

000000000001866c <_sbrk>:
   1866c:	2481b783          	ld	a5,584(gp) # 1be60 <heap_end.0>
   18670:	1141                	addi	sp,sp,-16
   18672:	e406                	sd	ra,8(sp)
   18674:	872a                	mv	a4,a0
   18676:	ef81                	bnez	a5,1868e <_sbrk+0x22>
   18678:	0d600893          	li	a7,214
   1867c:	4501                	li	a0,0
   1867e:	00000073          	ecall
   18682:	57fd                	li	a5,-1
   18684:	02f50663          	beq	a0,a5,186b0 <_sbrk+0x44>
   18688:	87aa                	mv	a5,a0
   1868a:	24a1b423          	sd	a0,584(gp) # 1be60 <heap_end.0>
   1868e:	00f70533          	add	a0,a4,a5
   18692:	0d600893          	li	a7,214
   18696:	00000073          	ecall
   1869a:	2481b783          	ld	a5,584(gp) # 1be60 <heap_end.0>
   1869e:	973e                	add	a4,a4,a5
   186a0:	00e51863          	bne	a0,a4,186b0 <_sbrk+0x44>
   186a4:	60a2                	ld	ra,8(sp)
   186a6:	24a1b423          	sd	a0,584(gp) # 1be60 <heap_end.0>
   186aa:	853e                	mv	a0,a5
   186ac:	0141                	addi	sp,sp,16
   186ae:	8082                	ret
   186b0:	b55ff0ef          	jal	18204 <__errno>
   186b4:	60a2                	ld	ra,8(sp)
   186b6:	47b1                	li	a5,12
   186b8:	c11c                	sw	a5,0(a0)
   186ba:	557d                	li	a0,-1
   186bc:	0141                	addi	sp,sp,16
   186be:	8082                	ret

00000000000186c0 <_write>:
   186c0:	04000893          	li	a7,64
   186c4:	00000073          	ecall
   186c8:	00054363          	bltz	a0,186ce <_write+0xe>
   186cc:	8082                	ret
   186ce:	1101                	addi	sp,sp,-32
   186d0:	ec06                	sd	ra,24(sp)
   186d2:	e42a                	sd	a0,8(sp)
   186d4:	b31ff0ef          	jal	18204 <__errno>
   186d8:	67a2                	ld	a5,8(sp)
   186da:	60e2                	ld	ra,24(sp)
   186dc:	40f007bb          	negw	a5,a5
   186e0:	c11c                	sw	a5,0(a0)
   186e2:	57fd                	li	a5,-1
   186e4:	853e                	mv	a0,a5
   186e6:	6105                	addi	sp,sp,32
   186e8:	8082                	ret

00000000000186ea <_conv_stat>:
   186ea:	0005b383          	ld	t2,0(a1)
   186ee:	0085b283          	ld	t0,8(a1)
   186f2:	0105af83          	lw	t6,16(a1)
   186f6:	0145af03          	lw	t5,20(a1)
   186fa:	0185ae83          	lw	t4,24(a1)
   186fe:	01c5ae03          	lw	t3,28(a1)
   18702:	0205b303          	ld	t1,32(a1)
   18706:	0305b883          	ld	a7,48(a1)
   1870a:	0405b803          	ld	a6,64(a1)
   1870e:	5d90                	lw	a2,56(a1)
   18710:	65b4                	ld	a3,72(a1)
   18712:	6db8                	ld	a4,88(a1)
   18714:	75bc                	ld	a5,104(a1)
   18716:	00751023          	sh	t2,0(a0)
   1871a:	00551123          	sh	t0,2(a0)
   1871e:	01f52223          	sw	t6,4(a0)
   18722:	01e51423          	sh	t5,8(a0)
   18726:	01d51523          	sh	t4,10(a0)
   1872a:	01c51623          	sh	t3,12(a0)
   1872e:	00651723          	sh	t1,14(a0)
   18732:	01153823          	sd	a7,16(a0)
   18736:	05053823          	sd	a6,80(a0)
   1873a:	e530                	sd	a2,72(a0)
   1873c:	ed14                	sd	a3,24(a0)
   1873e:	f518                	sd	a4,40(a0)
   18740:	fd1c                	sd	a5,56(a0)
   18742:	8082                	ret

0000000000018744 <__eqtf2>:
   18744:	002027f3          	frrm	a5
   18748:	00169313          	slli	t1,a3,0x1
   1874c:	00159713          	slli	a4,a1,0x1
   18750:	03135813          	srli	a6,t1,0x31
   18754:	6321                	lui	t1,0x8
   18756:	01059793          	slli	a5,a1,0x10
   1875a:	03175893          	srli	a7,a4,0x31
   1875e:	137d                	addi	t1,t1,-1 # 7fff <exit-0x8121>
   18760:	01069713          	slli	a4,a3,0x10
   18764:	83c1                	srli	a5,a5,0x10
   18766:	91fd                	srli	a1,a1,0x3f
   18768:	8341                	srli	a4,a4,0x10
   1876a:	92fd                	srli	a3,a3,0x3f
   1876c:	00689963          	bne	a7,t1,1877e <__eqtf2+0x3a>
   18770:	00a7e333          	or	t1,a5,a0
   18774:	00031f63          	bnez	t1,18792 <__eqtf2+0x4e>
   18778:	05181763          	bne	a6,a7,187c6 <__eqtf2+0x82>
   1877c:	a019                	j	18782 <__eqtf2+0x3e>
   1877e:	02681b63          	bne	a6,t1,187b4 <__eqtf2+0x70>
   18782:	00e66333          	or	t1,a2,a4
   18786:	02030763          	beqz	t1,187b4 <__eqtf2+0x70>
   1878a:	66a1                	lui	a3,0x8
   1878c:	16fd                	addi	a3,a3,-1 # 7fff <exit-0x8121>
   1878e:	00d89a63          	bne	a7,a3,187a2 <__eqtf2+0x5e>
   18792:	8d5d                	or	a0,a0,a5
   18794:	c119                	beqz	a0,1879a <__eqtf2+0x56>
   18796:	93bd                	srli	a5,a5,0x2f
   18798:	cb99                	beqz	a5,187ae <__eqtf2+0x6a>
   1879a:	67a1                	lui	a5,0x8
   1879c:	17fd                	addi	a5,a5,-1 # 7fff <exit-0x8121>
   1879e:	00f81663          	bne	a6,a5,187aa <__eqtf2+0x66>
   187a2:	8e59                	or	a2,a2,a4
   187a4:	c219                	beqz	a2,187aa <__eqtf2+0x66>
   187a6:	933d                	srli	a4,a4,0x2f
   187a8:	c319                	beqz	a4,187ae <__eqtf2+0x6a>
   187aa:	4505                	li	a0,1
   187ac:	8082                	ret
   187ae:	00186073          	csrsi	fflags,16
   187b2:	bfe5                	j	187aa <__eqtf2+0x66>
   187b4:	41088833          	sub	a6,a7,a6
   187b8:	8e09                	sub	a2,a2,a0
   187ba:	00c86833          	or	a6,a6,a2
   187be:	00081463          	bnez	a6,187c6 <__eqtf2+0x82>
   187c2:	00e78563          	beq	a5,a4,187cc <__eqtf2+0x88>
   187c6:	4705                	li	a4,1
   187c8:	853a                	mv	a0,a4
   187ca:	8082                	ret
   187cc:	4701                	li	a4,0
   187ce:	fed58de3          	beq	a1,a3,187c8 <__eqtf2+0x84>
   187d2:	fe089ae3          	bnez	a7,187c6 <__eqtf2+0x82>
   187d6:	8fc9                	or	a5,a5,a0
   187d8:	00f03733          	snez	a4,a5
   187dc:	b7f5                	j	187c8 <__eqtf2+0x84>

00000000000187de <__getf2>:
   187de:	002027f3          	frrm	a5
   187e2:	00159793          	slli	a5,a1,0x1
   187e6:	0317de13          	srli	t3,a5,0x31
   187ea:	00169793          	slli	a5,a3,0x1
   187ee:	0317d813          	srli	a6,a5,0x31
   187f2:	67a1                	lui	a5,0x8
   187f4:	01059713          	slli	a4,a1,0x10
   187f8:	17fd                	addi	a5,a5,-1 # 7fff <exit-0x8121>
   187fa:	8341                	srli	a4,a4,0x10
   187fc:	91fd                	srli	a1,a1,0x3f
   187fe:	03f6d313          	srli	t1,a3,0x3f
   18802:	04fe0163          	beq	t3,a5,18844 <__getf2+0x66>
   18806:	68a1                	lui	a7,0x8
   18808:	06c2                	slli	a3,a3,0x10
   1880a:	18fd                	addi	a7,a7,-1 # 7fff <exit-0x8121>
   1880c:	82c1                	srli	a3,a3,0x10
   1880e:	87c2                	mv	a5,a6
   18810:	01181663          	bne	a6,a7,1881c <__getf2+0x3e>
   18814:	00c6e8b3          	or	a7,a3,a2
   18818:	02089963          	bnez	a7,1884a <__getf2+0x6c>
   1881c:	4881                	li	a7,0
   1881e:	000e1663          	bnez	t3,1882a <__getf2+0x4c>
   18822:	00a768b3          	or	a7,a4,a0
   18826:	0018b893          	seqz	a7,a7
   1882a:	04081a63          	bnez	a6,1887e <__getf2+0xa0>
   1882e:	00c6eeb3          	or	t4,a3,a2
   18832:	02088063          	beqz	a7,18852 <__getf2+0x74>
   18836:	020e8263          	beqz	t4,1885a <__getf2+0x7c>
   1883a:	4785                	li	a5,1
   1883c:	00031f63          	bnez	t1,1885a <__getf2+0x7c>
   18840:	57fd                	li	a5,-1
   18842:	a821                	j	1885a <__getf2+0x7c>
   18844:	00a767b3          	or	a5,a4,a0
   18848:	dfdd                	beqz	a5,18806 <__getf2+0x28>
   1884a:	00186073          	csrsi	fflags,16
   1884e:	57f9                	li	a5,-2
   18850:	a029                	j	1885a <__getf2+0x7c>
   18852:	020e9863          	bnez	t4,18882 <__getf2+0xa4>
   18856:	57fd                	li	a5,-1
   18858:	cd85                	beqz	a1,18890 <__getf2+0xb2>
   1885a:	853e                	mv	a0,a5
   1885c:	8082                	ret
   1885e:	fd0e4ee3          	blt	t3,a6,1883a <__getf2+0x5c>
   18862:	fee6eae3          	bltu	a3,a4,18856 <__getf2+0x78>
   18866:	00a67463          	bgeu	a2,a0,1886e <__getf2+0x90>
   1886a:	fed706e3          	beq	a4,a3,18856 <__getf2+0x78>
   1886e:	00c56563          	bltu	a0,a2,18878 <__getf2+0x9a>
   18872:	4781                	li	a5,0
   18874:	fed773e3          	bgeu	a4,a3,1885a <__getf2+0x7c>
   18878:	4785                	li	a5,1
   1887a:	f1e5                	bnez	a1,1885a <__getf2+0x7c>
   1887c:	b7d1                	j	18840 <__getf2+0x62>
   1887e:	fa089ee3          	bnez	a7,1883a <__getf2+0x5c>
   18882:	fcb31ae3          	bne	t1,a1,18856 <__getf2+0x78>
   18886:	fdc85ce3          	bge	a6,t3,1885e <__getf2+0x80>
   1888a:	57fd                	li	a5,-1
   1888c:	fc0317e3          	bnez	t1,1885a <__getf2+0x7c>
   18890:	4785                	li	a5,1
   18892:	b7e1                	j	1885a <__getf2+0x7c>

0000000000018894 <__letf2>:
   18894:	002027f3          	frrm	a5
   18898:	00159793          	slli	a5,a1,0x1
   1889c:	0317de13          	srli	t3,a5,0x31
   188a0:	00169793          	slli	a5,a3,0x1
   188a4:	0317d813          	srli	a6,a5,0x31
   188a8:	67a1                	lui	a5,0x8
   188aa:	01059713          	slli	a4,a1,0x10
   188ae:	17fd                	addi	a5,a5,-1 # 7fff <exit-0x8121>
   188b0:	8341                	srli	a4,a4,0x10
   188b2:	91fd                	srli	a1,a1,0x3f
   188b4:	03f6d313          	srli	t1,a3,0x3f
   188b8:	04fe0163          	beq	t3,a5,188fa <__letf2+0x66>
   188bc:	68a1                	lui	a7,0x8
   188be:	06c2                	slli	a3,a3,0x10
   188c0:	18fd                	addi	a7,a7,-1 # 7fff <exit-0x8121>
   188c2:	82c1                	srli	a3,a3,0x10
   188c4:	87c2                	mv	a5,a6
   188c6:	01181663          	bne	a6,a7,188d2 <__letf2+0x3e>
   188ca:	00c6e8b3          	or	a7,a3,a2
   188ce:	02089963          	bnez	a7,18900 <__letf2+0x6c>
   188d2:	4881                	li	a7,0
   188d4:	000e1663          	bnez	t3,188e0 <__letf2+0x4c>
   188d8:	00a768b3          	or	a7,a4,a0
   188dc:	0018b893          	seqz	a7,a7
   188e0:	04081a63          	bnez	a6,18934 <__letf2+0xa0>
   188e4:	00c6eeb3          	or	t4,a3,a2
   188e8:	02088063          	beqz	a7,18908 <__letf2+0x74>
   188ec:	020e8263          	beqz	t4,18910 <__letf2+0x7c>
   188f0:	4785                	li	a5,1
   188f2:	00031f63          	bnez	t1,18910 <__letf2+0x7c>
   188f6:	57fd                	li	a5,-1
   188f8:	a821                	j	18910 <__letf2+0x7c>
   188fa:	00a767b3          	or	a5,a4,a0
   188fe:	dfdd                	beqz	a5,188bc <__letf2+0x28>
   18900:	00186073          	csrsi	fflags,16
   18904:	4789                	li	a5,2
   18906:	a029                	j	18910 <__letf2+0x7c>
   18908:	020e9863          	bnez	t4,18938 <__letf2+0xa4>
   1890c:	57fd                	li	a5,-1
   1890e:	cd85                	beqz	a1,18946 <__letf2+0xb2>
   18910:	853e                	mv	a0,a5
   18912:	8082                	ret
   18914:	fd0e4ee3          	blt	t3,a6,188f0 <__letf2+0x5c>
   18918:	fee6eae3          	bltu	a3,a4,1890c <__letf2+0x78>
   1891c:	00a67463          	bgeu	a2,a0,18924 <__letf2+0x90>
   18920:	fed706e3          	beq	a4,a3,1890c <__letf2+0x78>
   18924:	00c56563          	bltu	a0,a2,1892e <__letf2+0x9a>
   18928:	4781                	li	a5,0
   1892a:	fed773e3          	bgeu	a4,a3,18910 <__letf2+0x7c>
   1892e:	4785                	li	a5,1
   18930:	f1e5                	bnez	a1,18910 <__letf2+0x7c>
   18932:	b7d1                	j	188f6 <__letf2+0x62>
   18934:	fa089ee3          	bnez	a7,188f0 <__letf2+0x5c>
   18938:	fcb31ae3          	bne	t1,a1,1890c <__letf2+0x78>
   1893c:	fdc85ce3          	bge	a6,t3,18914 <__letf2+0x80>
   18940:	57fd                	li	a5,-1
   18942:	fc0317e3          	bnez	t1,18910 <__letf2+0x7c>
   18946:	4785                	li	a5,1
   18948:	b7e1                	j	18910 <__letf2+0x7c>

000000000001894a <__multf3>:
   1894a:	711d                	addi	sp,sp,-96
   1894c:	e8a2                	sd	s0,80(sp)
   1894e:	f852                	sd	s4,48(sp)
   18950:	e862                	sd	s8,16(sp)
   18952:	ec86                	sd	ra,88(sp)
   18954:	e4a6                	sd	s1,72(sp)
   18956:	e0ca                	sd	s2,64(sp)
   18958:	fc4e                	sd	s3,56(sp)
   1895a:	f456                	sd	s5,40(sp)
   1895c:	f05a                	sd	s6,32(sp)
   1895e:	ec5e                	sd	s7,24(sp)
   18960:	e466                	sd	s9,8(sp)
   18962:	842a                	mv	s0,a0
   18964:	8c32                	mv	s8,a2
   18966:	8a36                	mv	s4,a3
   18968:	002029f3          	frrm	s3
   1896c:	00159793          	slli	a5,a1,0x1
   18970:	01059913          	slli	s2,a1,0x10
   18974:	0317db13          	srli	s6,a5,0x31
   18978:	2981                	sext.w	s3,s3
   1897a:	01095913          	srli	s2,s2,0x10
   1897e:	03f5da93          	srli	s5,a1,0x3f
   18982:	020b0763          	beqz	s6,189b0 <__multf3+0x66>
   18986:	67a1                	lui	a5,0x8
   18988:	17fd                	addi	a5,a5,-1 # 7fff <exit-0x8121>
   1898a:	08fb0363          	beq	s6,a5,18a10 <__multf3+0xc6>
   1898e:	090e                	slli	s2,s2,0x3
   18990:	03d55793          	srli	a5,a0,0x3d
   18994:	0127e7b3          	or	a5,a5,s2
   18998:	4905                	li	s2,1
   1899a:	194e                	slli	s2,s2,0x33
   1899c:	0127e933          	or	s2,a5,s2
   189a0:	77f1                	lui	a5,0xffffc
   189a2:	0785                	addi	a5,a5,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffdfbe9>
   189a4:	00351b93          	slli	s7,a0,0x3
   189a8:	9b3e                	add	s6,s6,a5
   189aa:	4c81                	li	s9,0
   189ac:	4481                	li	s1,0
   189ae:	a8b5                	j	18a2a <__multf3+0xe0>
   189b0:	00a96bb3          	or	s7,s2,a0
   189b4:	120b8063          	beqz	s7,18ad4 <__multf3+0x18a>
   189b8:	02090d63          	beqz	s2,189f2 <__multf3+0xa8>
   189bc:	854a                	mv	a0,s2
   189be:	7a1000ef          	jal	1995e <__clzdi2>
   189c2:	2501                	sext.w	a0,a0
   189c4:	ff150793          	addi	a5,a0,-15
   189c8:	03d00713          	li	a4,61
   189cc:	0037869b          	addiw	a3,a5,3
   189d0:	40f707bb          	subw	a5,a4,a5
   189d4:	00d91933          	sll	s2,s2,a3
   189d8:	00f457b3          	srl	a5,s0,a5
   189dc:	0127e7b3          	or	a5,a5,s2
   189e0:	00d41933          	sll	s2,s0,a3
   189e4:	7b71                	lui	s6,0xffffc
   189e6:	0b45                	addi	s6,s6,17 # ffffffffffffc011 <__BSS_END__+0xfffffffffffdfbf9>
   189e8:	8bca                	mv	s7,s2
   189ea:	40ab0b33          	sub	s6,s6,a0
   189ee:	893e                	mv	s2,a5
   189f0:	bf6d                	j	189aa <__multf3+0x60>
   189f2:	76d000ef          	jal	1995e <__clzdi2>
   189f6:	0405051b          	addiw	a0,a0,64
   189fa:	ff150793          	addi	a5,a0,-15
   189fe:	03c00713          	li	a4,60
   18a02:	fcf753e3          	bge	a4,a5,189c8 <__multf3+0x7e>
   18a06:	fc37879b          	addiw	a5,a5,-61
   18a0a:	00f417b3          	sll	a5,s0,a5
   18a0e:	bfd9                	j	189e4 <__multf3+0x9a>
   18a10:	00a96bb3          	or	s7,s2,a0
   18a14:	0c0b8463          	beqz	s7,18adc <__multf3+0x192>
   18a18:	02f95493          	srli	s1,s2,0x2f
   18a1c:	0014b493          	seqz	s1,s1
   18a20:	0044949b          	slliw	s1,s1,0x4
   18a24:	8baa                	mv	s7,a0
   18a26:	2b01                	sext.w	s6,s6
   18a28:	4c8d                	li	s9,3
   18a2a:	001a1693          	slli	a3,s4,0x1
   18a2e:	010a1413          	slli	s0,s4,0x10
   18a32:	0316d713          	srli	a4,a3,0x31
   18a36:	87e2                	mv	a5,s8
   18a38:	8041                	srli	s0,s0,0x10
   18a3a:	03fa5a13          	srli	s4,s4,0x3f
   18a3e:	c35d                	beqz	a4,18ae4 <__multf3+0x19a>
   18a40:	66a1                	lui	a3,0x8
   18a42:	16fd                	addi	a3,a3,-1 # 7fff <exit-0x8121>
   18a44:	0ed70e63          	beq	a4,a3,18b40 <__multf3+0x1f6>
   18a48:	040e                	slli	s0,s0,0x3
   18a4a:	03dc5693          	srli	a3,s8,0x3d
   18a4e:	8ec1                	or	a3,a3,s0
   18a50:	4405                	li	s0,1
   18a52:	144e                	slli	s0,s0,0x33
   18a54:	8c55                	or	s0,s0,a3
   18a56:	76f1                	lui	a3,0xffffc
   18a58:	0685                	addi	a3,a3,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffdfbe9>
   18a5a:	003c1793          	slli	a5,s8,0x3
   18a5e:	9736                	add	a4,a4,a3
   18a60:	4881                	li	a7,0
   18a62:	002c9693          	slli	a3,s9,0x2
   18a66:	01670633          	add	a2,a4,s6
   18a6a:	0116e6b3          	or	a3,a3,a7
   18a6e:	472d                	li	a4,11
   18a70:	00160813          	addi	a6,a2,1
   18a74:	10d74e63          	blt	a4,a3,18b90 <__multf3+0x246>
   18a78:	4509                	li	a0,2
   18a7a:	014ac5b3          	xor	a1,s5,s4
   18a7e:	4705                	li	a4,1
   18a80:	0ed54463          	blt	a0,a3,18b68 <__multf3+0x21e>
   18a84:	16fd                	addi	a3,a3,-1
   18a86:	10d76c63          	bltu	a4,a3,18b9e <__multf3+0x254>
   18a8a:	8cc6                	mv	s9,a7
   18a8c:	4709                	li	a4,2
   18a8e:	4cec8263          	beq	s9,a4,18f52 <__multf3+0x608>
   18a92:	470d                	li	a4,3
   18a94:	2eec9763          	bne	s9,a4,18d82 <__multf3+0x438>
   18a98:	4705                	li	a4,1
   18a9a:	66a1                	lui	a3,0x8
   18a9c:	173e                	slli	a4,a4,0x2f
   18a9e:	4501                	li	a0,0
   18aa0:	16fd                	addi	a3,a3,-1 # 7fff <exit-0x8121>
   18aa2:	4581                	li	a1,0
   18aa4:	00f5979b          	slliw	a5,a1,0xf
   18aa8:	8fd5                	or	a5,a5,a3
   18aaa:	0742                	slli	a4,a4,0x10
   18aac:	17c2                	slli	a5,a5,0x30
   18aae:	01075593          	srli	a1,a4,0x10
   18ab2:	8ddd                	or	a1,a1,a5
   18ab4:	c099                	beqz	s1,18aba <__multf3+0x170>
   18ab6:	0014a073          	csrs	fflags,s1
   18aba:	60e6                	ld	ra,88(sp)
   18abc:	6446                	ld	s0,80(sp)
   18abe:	64a6                	ld	s1,72(sp)
   18ac0:	6906                	ld	s2,64(sp)
   18ac2:	79e2                	ld	s3,56(sp)
   18ac4:	7a42                	ld	s4,48(sp)
   18ac6:	7aa2                	ld	s5,40(sp)
   18ac8:	7b02                	ld	s6,32(sp)
   18aca:	6be2                	ld	s7,24(sp)
   18acc:	6c42                	ld	s8,16(sp)
   18ace:	6ca2                	ld	s9,8(sp)
   18ad0:	6125                	addi	sp,sp,96
   18ad2:	8082                	ret
   18ad4:	4901                	li	s2,0
   18ad6:	4b01                	li	s6,0
   18ad8:	4c85                	li	s9,1
   18ada:	bdc9                	j	189ac <__multf3+0x62>
   18adc:	4901                	li	s2,0
   18ade:	2b01                	sext.w	s6,s6
   18ae0:	4c89                	li	s9,2
   18ae2:	b5e9                	j	189ac <__multf3+0x62>
   18ae4:	018467b3          	or	a5,s0,s8
   18ae8:	c7bd                	beqz	a5,18b56 <__multf3+0x20c>
   18aea:	c81d                	beqz	s0,18b20 <__multf3+0x1d6>
   18aec:	8522                	mv	a0,s0
   18aee:	671000ef          	jal	1995e <__clzdi2>
   18af2:	2501                	sext.w	a0,a0
   18af4:	ff150793          	addi	a5,a0,-15
   18af8:	03d00713          	li	a4,61
   18afc:	0037861b          	addiw	a2,a5,3
   18b00:	40f707bb          	subw	a5,a4,a5
   18b04:	00c41433          	sll	s0,s0,a2
   18b08:	00fc57b3          	srl	a5,s8,a5
   18b0c:	0087e6b3          	or	a3,a5,s0
   18b10:	00cc1433          	sll	s0,s8,a2
   18b14:	7771                	lui	a4,0xffffc
   18b16:	0745                	addi	a4,a4,17 # ffffffffffffc011 <__BSS_END__+0xfffffffffffdfbf9>
   18b18:	87a2                	mv	a5,s0
   18b1a:	8f09                	sub	a4,a4,a0
   18b1c:	8436                	mv	s0,a3
   18b1e:	b789                	j	18a60 <__multf3+0x116>
   18b20:	8562                	mv	a0,s8
   18b22:	63d000ef          	jal	1995e <__clzdi2>
   18b26:	0405051b          	addiw	a0,a0,64
   18b2a:	ff150793          	addi	a5,a0,-15
   18b2e:	03c00713          	li	a4,60
   18b32:	fcf753e3          	bge	a4,a5,18af8 <__multf3+0x1ae>
   18b36:	fc37879b          	addiw	a5,a5,-61
   18b3a:	00fc16b3          	sll	a3,s8,a5
   18b3e:	bfd9                	j	18b14 <__multf3+0x1ca>
   18b40:	018466b3          	or	a3,s0,s8
   18b44:	ce89                	beqz	a3,18b5e <__multf3+0x214>
   18b46:	56fd                	li	a3,-1
   18b48:	82c5                	srli	a3,a3,0x11
   18b4a:	2701                	sext.w	a4,a4
   18b4c:	488d                	li	a7,3
   18b4e:	f086eae3          	bltu	a3,s0,18a62 <__multf3+0x118>
   18b52:	44c1                	li	s1,16
   18b54:	b739                	j	18a62 <__multf3+0x118>
   18b56:	4401                	li	s0,0
   18b58:	4701                	li	a4,0
   18b5a:	4885                	li	a7,1
   18b5c:	b719                	j	18a62 <__multf3+0x118>
   18b5e:	4401                	li	s0,0
   18b60:	4781                	li	a5,0
   18b62:	2701                	sext.w	a4,a4
   18b64:	4889                	li	a7,2
   18b66:	bdf5                	j	18a62 <__multf3+0x118>
   18b68:	00d716b3          	sll	a3,a4,a3
   18b6c:	5306f513          	andi	a0,a3,1328
   18b70:	e505                	bnez	a0,18b98 <__multf3+0x24e>
   18b72:	6505                	lui	a0,0x1
   18b74:	88850513          	addi	a0,a0,-1912 # 888 <exit-0xf898>
   18b78:	8d75                	and	a0,a0,a3
   18b7a:	20051263          	bnez	a0,18d7e <__multf3+0x434>
   18b7e:	2406f693          	andi	a3,a3,576
   18b82:	ce91                	beqz	a3,18b9e <__multf3+0x254>
   18b84:	66a1                	lui	a3,0x8
   18b86:	173e                	slli	a4,a4,0x2f
   18b88:	16fd                	addi	a3,a3,-1 # 7fff <exit-0x8121>
   18b8a:	4581                	li	a1,0
   18b8c:	44c1                	li	s1,16
   18b8e:	bf19                	j	18aa4 <__multf3+0x15a>
   18b90:	47bd                	li	a5,15
   18b92:	f0f683e3          	beq	a3,a5,18a98 <__multf3+0x14e>
   18b96:	85d6                	mv	a1,s5
   18b98:	844a                	mv	s0,s2
   18b9a:	87de                	mv	a5,s7
   18b9c:	bdc5                	j	18a8c <__multf3+0x142>
   18b9e:	008786b3          	add	a3,a5,s0
   18ba2:	020bd513          	srli	a0,s7,0x20
   18ba6:	0207d893          	srli	a7,a5,0x20
   18baa:	01790733          	add	a4,s2,s7
   18bae:	00f6bfb3          	sltu	t6,a3,a5
   18bb2:	1b82                	slli	s7,s7,0x20
   18bb4:	1782                	slli	a5,a5,0x20
   18bb6:	020bdb93          	srli	s7,s7,0x20
   18bba:	9381                	srli	a5,a5,0x20
   18bbc:	02fb8eb3          	mul	t4,s7,a5
   18bc0:	01273f33          	sltu	t5,a4,s2
   18bc4:	02f507b3          	mul	a5,a0,a5
   18bc8:	03150533          	mul	a0,a0,a7
   18bcc:	037888b3          	mul	a7,a7,s7
   18bd0:	00f88333          	add	t1,a7,a5
   18bd4:	020ed893          	srli	a7,t4,0x20
   18bd8:	989a                	add	a7,a7,t1
   18bda:	00f8f563          	bgeu	a7,a5,18be4 <__multf3+0x29a>
   18bde:	4785                	li	a5,1
   18be0:	1782                	slli	a5,a5,0x20
   18be2:	953e                	add	a0,a0,a5
   18be4:	0208de13          	srli	t3,a7,0x20
   18be8:	9e2a                	add	t3,t3,a0
   18bea:	1e82                	slli	t4,t4,0x20
   18bec:	02071313          	slli	t1,a4,0x20
   18bf0:	02069513          	slli	a0,a3,0x20
   18bf4:	02035313          	srli	t1,t1,0x20
   18bf8:	020ede93          	srli	t4,t4,0x20
   18bfc:	02075293          	srli	t0,a4,0x20
   18c00:	0206d793          	srli	a5,a3,0x20
   18c04:	9101                	srli	a0,a0,0x20
   18c06:	1882                	slli	a7,a7,0x20
   18c08:	98f6                	add	a7,a7,t4
   18c0a:	02a30eb3          	mul	t4,t1,a0
   18c0e:	02a28533          	mul	a0,t0,a0
   18c12:	02f282b3          	mul	t0,t0,a5
   18c16:	026787b3          	mul	a5,a5,t1
   18c1a:	020ed313          	srli	t1,t4,0x20
   18c1e:	97aa                	add	a5,a5,a0
   18c20:	933e                	add	t1,t1,a5
   18c22:	00a37563          	bgeu	t1,a0,18c2c <__multf3+0x2e2>
   18c26:	4785                	li	a5,1
   18c28:	1782                	slli	a5,a5,0x20
   18c2a:	92be                	add	t0,t0,a5
   18c2c:	02095393          	srli	t2,s2,0x20
   18c30:	02045793          	srli	a5,s0,0x20
   18c34:	1902                	slli	s2,s2,0x20
   18c36:	1402                	slli	s0,s0,0x20
   18c38:	02095913          	srli	s2,s2,0x20
   18c3c:	9001                	srli	s0,s0,0x20
   18c3e:	02890a33          	mul	s4,s2,s0
   18c42:	1e82                	slli	t4,t4,0x20
   18c44:	020ede93          	srli	t4,t4,0x20
   18c48:	02035513          	srli	a0,t1,0x20
   18c4c:	1302                	slli	t1,t1,0x20
   18c4e:	9376                	add	t1,t1,t4
   18c50:	02838433          	mul	s0,t2,s0
   18c54:	02f383b3          	mul	t2,t2,a5
   18c58:	032787b3          	mul	a5,a5,s2
   18c5c:	00878eb3          	add	t4,a5,s0
   18c60:	020a5793          	srli	a5,s4,0x20
   18c64:	97f6                	add	a5,a5,t4
   18c66:	0087f563          	bgeu	a5,s0,18c70 <__multf3+0x326>
   18c6a:	4e85                	li	t4,1
   18c6c:	1e82                	slli	t4,t4,0x20
   18c6e:	93f6                	add	t2,t2,t4
   18c70:	0207de93          	srli	t4,a5,0x20
   18c74:	9e9e                	add	t4,t4,t2
   18c76:	020a1393          	slli	t2,s4,0x20
   18c7a:	0203d393          	srli	t2,t2,0x20
   18c7e:	1782                	slli	a5,a5,0x20
   18c80:	979e                	add	a5,a5,t2
   18c82:	41f003b3          	neg	t2,t6
   18c86:	00777733          	and	a4,a4,t2
   18c8a:	41e003b3          	neg	t2,t5
   18c8e:	0076f6b3          	and	a3,a3,t2
   18c92:	01c303b3          	add	t2,t1,t3
   18c96:	0063b333          	sltu	t1,t2,t1
   18c9a:	951a                	add	a0,a0,t1
   18c9c:	9516                	add	a0,a0,t0
   18c9e:	01ff7f33          	and	t5,t5,t6
   18ca2:	00653333          	sltu	t1,a0,t1
   18ca6:	972a                	add	a4,a4,a0
   18ca8:	937a                	add	t1,t1,t5
   18caa:	00a73533          	sltu	a0,a4,a0
   18cae:	9736                	add	a4,a4,a3
   18cb0:	951a                	add	a0,a0,t1
   18cb2:	00d736b3          	sltu	a3,a4,a3
   18cb6:	41c70fb3          	sub	t6,a4,t3
   18cba:	96aa                	add	a3,a3,a0
   18cbc:	40ee0e33          	sub	t3,t3,a4
   18cc0:	41138533          	sub	a0,t2,a7
   18cc4:	00a3b333          	sltu	t1,t2,a0
   18cc8:	001e3e13          	seqz	t3,t3
   18ccc:	406f8f33          	sub	t5,t6,t1
   18cd0:	01f73733          	sltu	a4,a4,t6
   18cd4:	01c37333          	and	t1,t1,t3
   18cd8:	00676733          	or	a4,a4,t1
   18cdc:	40f50333          	sub	t1,a0,a5
   18ce0:	00653533          	sltu	a0,a0,t1
   18ce4:	41df0fb3          	sub	t6,t5,t4
   18ce8:	40a78e33          	sub	t3,a5,a0
   18cec:	9e7e                	add	t3,t3,t6
   18cee:	8e99                	sub	a3,a3,a4
   18cf0:	00fe3733          	sltu	a4,t3,a5
   18cf4:	001fb793          	seqz	a5,t6
   18cf8:	96f6                	add	a3,a3,t4
   18cfa:	8d7d                	and	a0,a0,a5
   18cfc:	01ff37b3          	sltu	a5,t5,t6
   18d00:	9736                	add	a4,a4,a3
   18d02:	8fc9                	or	a5,a5,a0
   18d04:	8f1d                	sub	a4,a4,a5
   18d06:	00d31793          	slli	a5,t1,0xd
   18d0a:	0117e7b3          	or	a5,a5,a7
   18d0e:	00f037b3          	snez	a5,a5
   18d12:	03335313          	srli	t1,t1,0x33
   18d16:	0736                	slli	a4,a4,0xd
   18d18:	00de1693          	slli	a3,t3,0xd
   18d1c:	0067e7b3          	or	a5,a5,t1
   18d20:	033e5413          	srli	s0,t3,0x33
   18d24:	8fd5                	or	a5,a5,a3
   18d26:	00b71693          	slli	a3,a4,0xb
   18d2a:	8c59                	or	s0,s0,a4
   18d2c:	0606d163          	bgez	a3,18d8e <__multf3+0x444>
   18d30:	0017d713          	srli	a4,a5,0x1
   18d34:	8b85                	andi	a5,a5,1
   18d36:	8f5d                	or	a4,a4,a5
   18d38:	03f41793          	slli	a5,s0,0x3f
   18d3c:	8fd9                	or	a5,a5,a4
   18d3e:	8005                	srli	s0,s0,0x1
   18d40:	6691                	lui	a3,0x4
   18d42:	16fd                	addi	a3,a3,-1 # 3fff <exit-0xc121>
   18d44:	96c2                	add	a3,a3,a6
   18d46:	0ad05763          	blez	a3,18df4 <__multf3+0x4aa>
   18d4a:	0077f713          	andi	a4,a5,7
   18d4e:	c739                	beqz	a4,18d9c <__multf3+0x452>
   18d50:	0014e493          	ori	s1,s1,1
   18d54:	4709                	li	a4,2
   18d56:	2481                	sext.w	s1,s1
   18d58:	04e98163          	beq	s3,a4,18d9a <__multf3+0x450>
   18d5c:	470d                	li	a4,3
   18d5e:	02e98a63          	beq	s3,a4,18d92 <__multf3+0x448>
   18d62:	02099d63          	bnez	s3,18d9c <__multf3+0x452>
   18d66:	00f7f713          	andi	a4,a5,15
   18d6a:	4611                	li	a2,4
   18d6c:	02c70863          	beq	a4,a2,18d9c <__multf3+0x452>
   18d70:	00c78733          	add	a4,a5,a2
   18d74:	00f73633          	sltu	a2,a4,a5
   18d78:	9432                	add	s0,s0,a2
   18d7a:	87ba                	mv	a5,a4
   18d7c:	a005                	j	18d9c <__multf3+0x452>
   18d7e:	85d2                	mv	a1,s4
   18d80:	b329                	j	18a8a <__multf3+0x140>
   18d82:	4705                	li	a4,1
   18d84:	faec9ee3          	bne	s9,a4,18d40 <__multf3+0x3f6>
   18d88:	4701                	li	a4,0
   18d8a:	4501                	li	a0,0
   18d8c:	aa55                	j	18f40 <__multf3+0x5f6>
   18d8e:	8832                	mv	a6,a2
   18d90:	bf45                	j	18d40 <__multf3+0x3f6>
   18d92:	e589                	bnez	a1,18d9c <__multf3+0x452>
   18d94:	00878713          	addi	a4,a5,8
   18d98:	bff1                	j	18d74 <__multf3+0x42a>
   18d9a:	fded                	bnez	a1,18d94 <__multf3+0x44a>
   18d9c:	00b41713          	slli	a4,s0,0xb
   18da0:	00075863          	bgez	a4,18db0 <__multf3+0x466>
   18da4:	577d                	li	a4,-1
   18da6:	1752                	slli	a4,a4,0x34
   18da8:	177d                	addi	a4,a4,-1
   18daa:	6691                	lui	a3,0x4
   18dac:	8c79                	and	s0,s0,a4
   18dae:	96c2                	add	a3,a3,a6
   18db0:	6621                	lui	a2,0x8
   18db2:	ffe60713          	addi	a4,a2,-2 # 7ffe <exit-0x8122>
   18db6:	00d74963          	blt	a4,a3,18dc8 <__multf3+0x47e>
   18dba:	838d                	srli	a5,a5,0x3
   18dbc:	03d41513          	slli	a0,s0,0x3d
   18dc0:	8d5d                	or	a0,a0,a5
   18dc2:	00345713          	srli	a4,s0,0x3
   18dc6:	b9f9                	j	18aa4 <__multf3+0x15a>
   18dc8:	4789                	li	a5,2
   18dca:	02f98363          	beq	s3,a5,18df0 <__multf3+0x4a6>
   18dce:	478d                	li	a5,3
   18dd0:	00f98863          	beq	s3,a5,18de0 <__multf3+0x496>
   18dd4:	00099763          	bnez	s3,18de2 <__multf3+0x498>
   18dd8:	4501                	li	a0,0
   18dda:	fff60693          	addi	a3,a2,-1
   18dde:	a021                	j	18de6 <__multf3+0x49c>
   18de0:	dde5                	beqz	a1,18dd8 <__multf3+0x48e>
   18de2:	557d                	li	a0,-1
   18de4:	86ba                	mv	a3,a4
   18de6:	0054e493          	ori	s1,s1,5
   18dea:	2481                	sext.w	s1,s1
   18dec:	872a                	mv	a4,a0
   18dee:	b95d                	j	18aa4 <__multf3+0x15a>
   18df0:	f5e5                	bnez	a1,18dd8 <__multf3+0x48e>
   18df2:	bfc5                	j	18de2 <__multf3+0x498>
   18df4:	eed9                	bnez	a3,18e92 <__multf3+0x548>
   18df6:	0077f693          	andi	a3,a5,7
   18dfa:	8722                	mv	a4,s0
   18dfc:	ce85                	beqz	a3,18e34 <__multf3+0x4ea>
   18dfe:	0014e493          	ori	s1,s1,1
   18e02:	4689                	li	a3,2
   18e04:	2481                	sext.w	s1,s1
   18e06:	02d98663          	beq	s3,a3,18e32 <__multf3+0x4e8>
   18e0a:	468d                	li	a3,3
   18e0c:	00d98f63          	beq	s3,a3,18e2a <__multf3+0x4e0>
   18e10:	02099263          	bnez	s3,18e34 <__multf3+0x4ea>
   18e14:	00f7f693          	andi	a3,a5,15
   18e18:	4611                	li	a2,4
   18e1a:	00c68d63          	beq	a3,a2,18e34 <__multf3+0x4ea>
   18e1e:	ffc7b713          	sltiu	a4,a5,-4
   18e22:	00173713          	seqz	a4,a4
   18e26:	9722                	add	a4,a4,s0
   18e28:	a031                	j	18e34 <__multf3+0x4ea>
   18e2a:	e589                	bnez	a1,18e34 <__multf3+0x4ea>
   18e2c:	ff87b713          	sltiu	a4,a5,-8
   18e30:	bfcd                	j	18e22 <__multf3+0x4d8>
   18e32:	fded                	bnez	a1,18e2c <__multf3+0x4e2>
   18e34:	9351                	srli	a4,a4,0x34
   18e36:	8b05                	andi	a4,a4,1
   18e38:	00174813          	xori	a6,a4,1
   18e3c:	4705                	li	a4,1
   18e3e:	04000613          	li	a2,64
   18e42:	9e19                	subw	a2,a2,a4
   18e44:	00e7d533          	srl	a0,a5,a4
   18e48:	00c416b3          	sll	a3,s0,a2
   18e4c:	00c79633          	sll	a2,a5,a2
   18e50:	8ec9                	or	a3,a3,a0
   18e52:	00c03633          	snez	a2,a2
   18e56:	00c6e7b3          	or	a5,a3,a2
   18e5a:	00e45733          	srl	a4,s0,a4
   18e5e:	0077f693          	andi	a3,a5,7
   18e62:	c2c1                	beqz	a3,18ee2 <__multf3+0x598>
   18e64:	0014e493          	ori	s1,s1,1
   18e68:	4689                	li	a3,2
   18e6a:	2481                	sext.w	s1,s1
   18e6c:	06d98a63          	beq	s3,a3,18ee0 <__multf3+0x596>
   18e70:	468d                	li	a3,3
   18e72:	06d98363          	beq	s3,a3,18ed8 <__multf3+0x58e>
   18e76:	06099663          	bnez	s3,18ee2 <__multf3+0x598>
   18e7a:	00f7f693          	andi	a3,a5,15
   18e7e:	4611                	li	a2,4
   18e80:	06c68163          	beq	a3,a2,18ee2 <__multf3+0x598>
   18e84:	00c786b3          	add	a3,a5,a2
   18e88:	00f6b633          	sltu	a2,a3,a5
   18e8c:	9732                	add	a4,a4,a2
   18e8e:	87b6                	mv	a5,a3
   18e90:	a889                	j	18ee2 <__multf3+0x598>
   18e92:	f8d00713          	li	a4,-115
   18e96:	08e6c163          	blt	a3,a4,18f18 <__multf3+0x5ce>
   18e9a:	4605                	li	a2,1
   18e9c:	fc200513          	li	a0,-62
   18ea0:	40d60733          	sub	a4,a2,a3
   18ea4:	00a6c463          	blt	a3,a0,18eac <__multf3+0x562>
   18ea8:	8832                	mv	a6,a2
   18eaa:	bf51                	j	18e3e <__multf3+0x4f4>
   18eac:	fc07061b          	addiw	a2,a4,-64
   18eb0:	fc100813          	li	a6,-63
   18eb4:	00c45633          	srl	a2,s0,a2
   18eb8:	4501                	li	a0,0
   18eba:	01068763          	beq	a3,a6,18ec8 <__multf3+0x57e>
   18ebe:	08000513          	li	a0,128
   18ec2:	9d19                	subw	a0,a0,a4
   18ec4:	00a41533          	sll	a0,s0,a0
   18ec8:	8d5d                	or	a0,a0,a5
   18eca:	00a03533          	snez	a0,a0
   18ece:	00a667b3          	or	a5,a2,a0
   18ed2:	4805                	li	a6,1
   18ed4:	4701                	li	a4,0
   18ed6:	b761                	j	18e5e <__multf3+0x514>
   18ed8:	e589                	bnez	a1,18ee2 <__multf3+0x598>
   18eda:	00878693          	addi	a3,a5,8
   18ede:	b76d                	j	18e88 <__multf3+0x53e>
   18ee0:	fded                	bnez	a1,18eda <__multf3+0x590>
   18ee2:	00c71693          	slli	a3,a4,0xc
   18ee6:	0206d263          	bgez	a3,18f0a <__multf3+0x5c0>
   18eea:	0014e493          	ori	s1,s1,1
   18eee:	2481                	sext.w	s1,s1
   18ef0:	4701                	li	a4,0
   18ef2:	4501                	li	a0,0
   18ef4:	4685                	li	a3,1
   18ef6:	ba0807e3          	beqz	a6,18aa4 <__multf3+0x15a>
   18efa:	0014f793          	andi	a5,s1,1
   18efe:	0017979b          	slliw	a5,a5,0x1
   18f02:	8fc5                	or	a5,a5,s1
   18f04:	0007849b          	sext.w	s1,a5
   18f08:	be71                	j	18aa4 <__multf3+0x15a>
   18f0a:	03d71513          	slli	a0,a4,0x3d
   18f0e:	838d                	srli	a5,a5,0x3
   18f10:	8d5d                	or	a0,a0,a5
   18f12:	830d                	srli	a4,a4,0x3
   18f14:	4681                	li	a3,0
   18f16:	b7c5                	j	18ef6 <__multf3+0x5ac>
   18f18:	00f46533          	or	a0,s0,a5
   18f1c:	cd11                	beqz	a0,18f38 <__multf3+0x5ee>
   18f1e:	4789                	li	a5,2
   18f20:	0014e493          	ori	s1,s1,1
   18f24:	02f98463          	beq	s3,a5,18f4c <__multf3+0x602>
   18f28:	478d                	li	a5,3
   18f2a:	00f98d63          	beq	s3,a5,18f44 <__multf3+0x5fa>
   18f2e:	4505                	li	a0,1
   18f30:	00099363          	bnez	s3,18f36 <__multf3+0x5ec>
   18f34:	4515                	li	a0,5
   18f36:	810d                	srli	a0,a0,0x3
   18f38:	0024e493          	ori	s1,s1,2
   18f3c:	2481                	sext.w	s1,s1
   18f3e:	4701                	li	a4,0
   18f40:	4681                	li	a3,0
   18f42:	b68d                	j	18aa4 <__multf3+0x15a>
   18f44:	4525                	li	a0,9
   18f46:	d9e5                	beqz	a1,18f36 <__multf3+0x5ec>
   18f48:	4505                	li	a0,1
   18f4a:	b7f5                	j	18f36 <__multf3+0x5ec>
   18f4c:	4525                	li	a0,9
   18f4e:	f5e5                	bnez	a1,18f36 <__multf3+0x5ec>
   18f50:	bfe5                	j	18f48 <__multf3+0x5fe>
   18f52:	66a1                	lui	a3,0x8
   18f54:	4701                	li	a4,0
   18f56:	4501                	li	a0,0
   18f58:	16fd                	addi	a3,a3,-1 # 7fff <exit-0x8121>
   18f5a:	b6a9                	j	18aa4 <__multf3+0x15a>

0000000000018f5c <__subtf3>:
   18f5c:	7179                	addi	sp,sp,-48
   18f5e:	f406                	sd	ra,40(sp)
   18f60:	f022                	sd	s0,32(sp)
   18f62:	ec26                	sd	s1,24(sp)
   18f64:	e84a                	sd	s2,16(sp)
   18f66:	e44e                	sd	s3,8(sp)
   18f68:	e052                	sd	s4,0(sp)
   18f6a:	00202773          	frrm	a4
   18f6e:	00159793          	slli	a5,a1,0x1
   18f72:	0317d313          	srli	t1,a5,0x31
   18f76:	03f5d993          	srli	s3,a1,0x3f
   18f7a:	00169793          	slli	a5,a3,0x1
   18f7e:	05c2                	slli	a1,a1,0x10
   18f80:	81b5                	srli	a1,a1,0xd
   18f82:	03d55813          	srli	a6,a0,0x3d
   18f86:	0317d893          	srli	a7,a5,0x31
   18f8a:	01069793          	slli	a5,a3,0x10
   18f8e:	83b5                	srli	a5,a5,0xd
   18f90:	00b86833          	or	a6,a6,a1
   18f94:	03d65593          	srli	a1,a2,0x3d
   18f98:	8ddd                	or	a1,a1,a5
   18f9a:	67a1                	lui	a5,0x8
   18f9c:	17fd                	addi	a5,a5,-1 # 7fff <exit-0x8121>
   18f9e:	0007091b          	sext.w	s2,a4
   18fa2:	849a                	mv	s1,t1
   18fa4:	050e                	slli	a0,a0,0x3
   18fa6:	03f6d713          	srli	a4,a3,0x3f
   18faa:	060e                	slli	a2,a2,0x3
   18fac:	00f89663          	bne	a7,a5,18fb8 <__subtf3+0x5c>
   18fb0:	00c5e7b3          	or	a5,a1,a2
   18fb4:	86ba                	mv	a3,a4
   18fb6:	e399                	bnez	a5,18fbc <__subtf3+0x60>
   18fb8:	00174693          	xori	a3,a4,1
   18fbc:	6721                	lui	a4,0x8
   18fbe:	411307bb          	subw	a5,t1,a7
   18fc2:	177d                	addi	a4,a4,-1 # 7fff <exit-0x8121>
   18fc4:	35369263          	bne	a3,s3,19308 <__subtf3+0x3ac>
   18fc8:	0ef05b63          	blez	a5,190be <__subtf3+0x162>
   18fcc:	06089b63          	bnez	a7,19042 <__subtf3+0xe6>
   18fd0:	00c5e6b3          	or	a3,a1,a2
   18fd4:	e699                	bnez	a3,18fe2 <__subtf3+0x86>
   18fd6:	04e30863          	beq	t1,a4,19026 <__subtf3+0xca>
   18fda:	85c2                	mv	a1,a6
   18fdc:	862a                	mv	a2,a0
   18fde:	4781                	li	a5,0
   18fe0:	a2d5                	j	191c4 <__subtf3+0x268>
   18fe2:	37fd                	addiw	a5,a5,-1
   18fe4:	ef9d                	bnez	a5,19022 <__subtf3+0xc6>
   18fe6:	962a                	add	a2,a2,a0
   18fe8:	982e                	add	a6,a6,a1
   18fea:	00a63533          	sltu	a0,a2,a0
   18fee:	00a805b3          	add	a1,a6,a0
   18ff2:	00c59793          	slli	a5,a1,0xc
   18ff6:	0207d463          	bgez	a5,1901e <__subtf3+0xc2>
   18ffa:	67a1                	lui	a5,0x8
   18ffc:	0485                	addi	s1,s1,1
   18ffe:	17fd                	addi	a5,a5,-1 # 7fff <exit-0x8121>
   19000:	2cf48a63          	beq	s1,a5,192d4 <__subtf3+0x378>
   19004:	57fd                	li	a5,-1
   19006:	17ce                	slli	a5,a5,0x33
   19008:	17fd                	addi	a5,a5,-1
   1900a:	8fed                	and	a5,a5,a1
   1900c:	00165713          	srli	a4,a2,0x1
   19010:	8a05                	andi	a2,a2,1
   19012:	8f51                	or	a4,a4,a2
   19014:	03f79613          	slli	a2,a5,0x3f
   19018:	8e59                	or	a2,a2,a4
   1901a:	0017d593          	srli	a1,a5,0x1
   1901e:	4781                	li	a5,0
   19020:	a4a9                	j	1926a <__subtf3+0x30e>
   19022:	02e31563          	bne	t1,a4,1904c <__subtf3+0xf0>
   19026:	00a86633          	or	a2,a6,a0
   1902a:	6c060b63          	beqz	a2,19700 <__subtf3+0x7a4>
   1902e:	03285793          	srli	a5,a6,0x32
   19032:	8b85                	andi	a5,a5,1
   19034:	0017c793          	xori	a5,a5,1
   19038:	0047979b          	slliw	a5,a5,0x4
   1903c:	85c2                	mv	a1,a6
   1903e:	862a                	mv	a2,a0
   19040:	a251                	j	191c4 <__subtf3+0x268>
   19042:	fee302e3          	beq	t1,a4,19026 <__subtf3+0xca>
   19046:	4705                	li	a4,1
   19048:	174e                	slli	a4,a4,0x33
   1904a:	8dd9                	or	a1,a1,a4
   1904c:	07400713          	li	a4,116
   19050:	06f74263          	blt	a4,a5,190b4 <__subtf3+0x158>
   19054:	03f00713          	li	a4,63
   19058:	02f74a63          	blt	a4,a5,1908c <__subtf3+0x130>
   1905c:	04000693          	li	a3,64
   19060:	9e9d                	subw	a3,a3,a5
   19062:	00d59733          	sll	a4,a1,a3
   19066:	00f658b3          	srl	a7,a2,a5
   1906a:	00d616b3          	sll	a3,a2,a3
   1906e:	01176733          	or	a4,a4,a7
   19072:	00d036b3          	snez	a3,a3
   19076:	8f55                	or	a4,a4,a3
   19078:	00f5d7b3          	srl	a5,a1,a5
   1907c:	00a70633          	add	a2,a4,a0
   19080:	97c2                	add	a5,a5,a6
   19082:	00e63733          	sltu	a4,a2,a4
   19086:	00e785b3          	add	a1,a5,a4
   1908a:	b7a5                	j	18ff2 <__subtf3+0x96>
   1908c:	fc07871b          	addiw	a4,a5,-64
   19090:	04000893          	li	a7,64
   19094:	00e5d733          	srl	a4,a1,a4
   19098:	4681                	li	a3,0
   1909a:	01178763          	beq	a5,a7,190a8 <__subtf3+0x14c>
   1909e:	08000693          	li	a3,128
   190a2:	9e9d                	subw	a3,a3,a5
   190a4:	00d596b3          	sll	a3,a1,a3
   190a8:	8ed1                	or	a3,a3,a2
   190aa:	00d036b3          	snez	a3,a3
   190ae:	8f55                	or	a4,a4,a3
   190b0:	4781                	li	a5,0
   190b2:	b7e9                	j	1907c <__subtf3+0x120>
   190b4:	00c5e733          	or	a4,a1,a2
   190b8:	00e03733          	snez	a4,a4
   190bc:	bfd5                	j	190b0 <__subtf3+0x154>
   190be:	c7e1                	beqz	a5,19186 <__subtf3+0x22a>
   190c0:	08031163          	bnez	t1,19142 <__subtf3+0x1e6>
   190c4:	00a866b3          	or	a3,a6,a0
   190c8:	e285                	bnez	a3,190e8 <__subtf3+0x18c>
   190ca:	62e89d63          	bne	a7,a4,19704 <__subtf3+0x7a8>
   190ce:	00c5e7b3          	or	a5,a1,a2
   190d2:	62078c63          	beqz	a5,1970a <__subtf3+0x7ae>
   190d6:	0325d793          	srli	a5,a1,0x32
   190da:	8b85                	andi	a5,a5,1
   190dc:	0017c793          	xori	a5,a5,1
   190e0:	0047979b          	slliw	a5,a5,0x4
   190e4:	84c6                	mv	s1,a7
   190e6:	a8f9                	j	191c4 <__subtf3+0x268>
   190e8:	fff7c793          	not	a5,a5
   190ec:	2781                	sext.w	a5,a5
   190ee:	eb89                	bnez	a5,19100 <__subtf3+0x1a4>
   190f0:	962a                	add	a2,a2,a0
   190f2:	982e                	add	a6,a6,a1
   190f4:	00a63533          	sltu	a0,a2,a0
   190f8:	00a805b3          	add	a1,a6,a0
   190fc:	84c6                	mv	s1,a7
   190fe:	bdd5                	j	18ff2 <__subtf3+0x96>
   19100:	fce887e3          	beq	a7,a4,190ce <__subtf3+0x172>
   19104:	07400713          	li	a4,116
   19108:	06f74a63          	blt	a4,a5,1917c <__subtf3+0x220>
   1910c:	03f00713          	li	a4,63
   19110:	04f74263          	blt	a4,a5,19154 <__subtf3+0x1f8>
   19114:	04000693          	li	a3,64
   19118:	9e9d                	subw	a3,a3,a5
   1911a:	00d81733          	sll	a4,a6,a3
   1911e:	00f55333          	srl	t1,a0,a5
   19122:	00d516b3          	sll	a3,a0,a3
   19126:	00676733          	or	a4,a4,t1
   1912a:	00d036b3          	snez	a3,a3
   1912e:	8f55                	or	a4,a4,a3
   19130:	00f857b3          	srl	a5,a6,a5
   19134:	963a                	add	a2,a2,a4
   19136:	97ae                	add	a5,a5,a1
   19138:	00e63733          	sltu	a4,a2,a4
   1913c:	00e785b3          	add	a1,a5,a4
   19140:	bf75                	j	190fc <__subtf3+0x1a0>
   19142:	f8e886e3          	beq	a7,a4,190ce <__subtf3+0x172>
   19146:	4705                	li	a4,1
   19148:	174e                	slli	a4,a4,0x33
   1914a:	40f007bb          	negw	a5,a5
   1914e:	00e86833          	or	a6,a6,a4
   19152:	bf4d                	j	19104 <__subtf3+0x1a8>
   19154:	fc07871b          	addiw	a4,a5,-64
   19158:	04000313          	li	t1,64
   1915c:	00e85733          	srl	a4,a6,a4
   19160:	4681                	li	a3,0
   19162:	00678763          	beq	a5,t1,19170 <__subtf3+0x214>
   19166:	08000693          	li	a3,128
   1916a:	9e9d                	subw	a3,a3,a5
   1916c:	00d816b3          	sll	a3,a6,a3
   19170:	8ec9                	or	a3,a3,a0
   19172:	00d036b3          	snez	a3,a3
   19176:	8f55                	or	a4,a4,a3
   19178:	4781                	li	a5,0
   1917a:	bf6d                	j	19134 <__subtf3+0x1d8>
   1917c:	00a86733          	or	a4,a6,a0
   19180:	00e03733          	snez	a4,a4
   19184:	bfd5                	j	19178 <__subtf3+0x21c>
   19186:	00130493          	addi	s1,t1,1
   1918a:	03149693          	slli	a3,s1,0x31
   1918e:	92c9                	srli	a3,a3,0x32
   19190:	e2e1                	bnez	a3,19250 <__subtf3+0x2f4>
   19192:	00a86733          	or	a4,a6,a0
   19196:	06031e63          	bnez	t1,19212 <__subtf3+0x2b6>
   1919a:	42070a63          	beqz	a4,195ce <__subtf3+0x672>
   1919e:	00c5e733          	or	a4,a1,a2
   191a2:	4e070563          	beqz	a4,1968c <__subtf3+0x730>
   191a6:	962a                	add	a2,a2,a0
   191a8:	982e                	add	a6,a6,a1
   191aa:	00a63533          	sltu	a0,a2,a0
   191ae:	00a805b3          	add	a1,a6,a0
   191b2:	00c59713          	slli	a4,a1,0xc
   191b6:	40075c63          	bgez	a4,195ce <__subtf3+0x672>
   191ba:	577d                	li	a4,-1
   191bc:	174e                	slli	a4,a4,0x33
   191be:	177d                	addi	a4,a4,-1
   191c0:	8df9                	and	a1,a1,a4
   191c2:	4485                	li	s1,1
   191c4:	6721                	lui	a4,0x8
   191c6:	03d59513          	slli	a0,a1,0x3d
   191ca:	820d                	srli	a2,a2,0x3
   191cc:	177d                	addi	a4,a4,-1 # 7fff <exit-0x8121>
   191ce:	8d51                	or	a0,a0,a2
   191d0:	818d                	srli	a1,a1,0x3
   191d2:	00e49963          	bne	s1,a4,191e4 <__subtf3+0x288>
   191d6:	8d4d                	or	a0,a0,a1
   191d8:	4581                	li	a1,0
   191da:	c509                	beqz	a0,191e4 <__subtf3+0x288>
   191dc:	4585                	li	a1,1
   191de:	15be                	slli	a1,a1,0x2f
   191e0:	4501                	li	a0,0
   191e2:	4981                	li	s3,0
   191e4:	14c6                	slli	s1,s1,0x31
   191e6:	0019f993          	andi	s3,s3,1
   191ea:	90c5                	srli	s1,s1,0x31
   191ec:	09be                	slli	s3,s3,0xf
   191ee:	0099e9b3          	or	s3,s3,s1
   191f2:	05c2                	slli	a1,a1,0x10
   191f4:	19c2                	slli	s3,s3,0x30
   191f6:	81c1                	srli	a1,a1,0x10
   191f8:	0135e5b3          	or	a1,a1,s3
   191fc:	c399                	beqz	a5,19202 <__subtf3+0x2a6>
   191fe:	0017a073          	csrs	fflags,a5
   19202:	70a2                	ld	ra,40(sp)
   19204:	7402                	ld	s0,32(sp)
   19206:	64e2                	ld	s1,24(sp)
   19208:	6942                	ld	s2,16(sp)
   1920a:	69a2                	ld	s3,8(sp)
   1920c:	6a02                	ld	s4,0(sp)
   1920e:	6145                	addi	sp,sp,48
   19210:	8082                	ret
   19212:	cb01                	beqz	a4,19222 <__subtf3+0x2c6>
   19214:	03285793          	srli	a5,a6,0x32
   19218:	8b85                	andi	a5,a5,1
   1921a:	0017c793          	xori	a5,a5,1
   1921e:	0047979b          	slliw	a5,a5,0x4
   19222:	66a1                	lui	a3,0x8
   19224:	16fd                	addi	a3,a3,-1 # 7fff <exit-0x8121>
   19226:	00d89a63          	bne	a7,a3,1923a <__subtf3+0x2de>
   1922a:	00c5e6b3          	or	a3,a1,a2
   1922e:	c691                	beqz	a3,1923a <__subtf3+0x2de>
   19230:	00d59693          	slli	a3,a1,0xd
   19234:	0006c363          	bltz	a3,1923a <__subtf3+0x2de>
   19238:	47c1                	li	a5,16
   1923a:	cb01                	beqz	a4,1924a <__subtf3+0x2ee>
   1923c:	8dd1                	or	a1,a1,a2
   1923e:	50058663          	beqz	a1,1974a <__subtf3+0x7ee>
   19242:	4585                	li	a1,1
   19244:	4981                	li	s3,0
   19246:	15ca                	slli	a1,a1,0x32
   19248:	4601                	li	a2,0
   1924a:	64a1                	lui	s1,0x8
   1924c:	14fd                	addi	s1,s1,-1 # 7fff <exit-0x8121>
   1924e:	bf9d                	j	191c4 <__subtf3+0x268>
   19250:	00e48f63          	beq	s1,a4,1926e <__subtf3+0x312>
   19254:	962a                	add	a2,a2,a0
   19256:	982e                	add	a6,a6,a1
   19258:	00a63533          	sltu	a0,a2,a0
   1925c:	982a                	add	a6,a6,a0
   1925e:	03f81713          	slli	a4,a6,0x3f
   19262:	8205                	srli	a2,a2,0x1
   19264:	8e59                	or	a2,a2,a4
   19266:	00185593          	srli	a1,a6,0x1
   1926a:	4701                	li	a4,0
   1926c:	a66d                	j	19616 <__subtf3+0x6ba>
   1926e:	06090563          	beqz	s2,192d8 <__subtf3+0x37c>
   19272:	470d                	li	a4,3
   19274:	02e91a63          	bne	s2,a4,192a8 <__subtf3+0x34c>
   19278:	06098063          	beqz	s3,192d8 <__subtf3+0x37c>
   1927c:	64a1                	lui	s1,0x8
   1927e:	567d                	li	a2,-1
   19280:	14f9                	addi	s1,s1,-2 # 7ffe <exit-0x8122>
   19282:	85b2                	mv	a1,a2
   19284:	4715                	li	a4,5
   19286:	468d                	li	a3,3
   19288:	42d90563          	beq	s2,a3,196b2 <__subtf3+0x756>
   1928c:	42091b63          	bnez	s2,196c2 <__subtf3+0x766>
   19290:	00f67693          	andi	a3,a2,15
   19294:	4511                	li	a0,4
   19296:	42a68663          	beq	a3,a0,196c2 <__subtf3+0x766>
   1929a:	00a606b3          	add	a3,a2,a0
   1929e:	00c6b533          	sltu	a0,a3,a2
   192a2:	95aa                	add	a1,a1,a0
   192a4:	8636                	mv	a2,a3
   192a6:	a931                	j	196c2 <__subtf3+0x766>
   192a8:	4789                	li	a5,2
   192aa:	04f90663          	beq	s2,a5,192f6 <__subtf3+0x39a>
   192ae:	64a1                	lui	s1,0x8
   192b0:	55fd                	li	a1,-1
   192b2:	14f9                	addi	s1,s1,-2 # 7ffe <exit-0x8122>
   192b4:	862e                	mv	a2,a1
   192b6:	4795                	li	a5,5
   192b8:	00c59713          	slli	a4,a1,0xc
   192bc:	f00754e3          	bgez	a4,191c4 <__subtf3+0x268>
   192c0:	6721                	lui	a4,0x8
   192c2:	0485                	addi	s1,s1,1
   192c4:	177d                	addi	a4,a4,-1 # 7fff <exit-0x8121>
   192c6:	40e48663          	beq	s1,a4,196d2 <__subtf3+0x776>
   192ca:	577d                	li	a4,-1
   192cc:	174e                	slli	a4,a4,0x33
   192ce:	177d                	addi	a4,a4,-1
   192d0:	8df9                	and	a1,a1,a4
   192d2:	bdcd                	j	191c4 <__subtf3+0x268>
   192d4:	00091663          	bnez	s2,192e0 <__subtf3+0x384>
   192d8:	4581                	li	a1,0
   192da:	4601                	li	a2,0
   192dc:	4795                	li	a5,5
   192de:	b5dd                	j	191c4 <__subtf3+0x268>
   192e0:	478d                	li	a5,3
   192e2:	fcf913e3          	bne	s2,a5,192a8 <__subtf3+0x34c>
   192e6:	fe0989e3          	beqz	s3,192d8 <__subtf3+0x37c>
   192ea:	64a1                	lui	s1,0x8
   192ec:	567d                	li	a2,-1
   192ee:	14f9                	addi	s1,s1,-2 # 7ffe <exit-0x8122>
   192f0:	85b2                	mv	a1,a2
   192f2:	4781                	li	a5,0
   192f4:	bf41                	j	19284 <__subtf3+0x328>
   192f6:	fe0991e3          	bnez	s3,192d8 <__subtf3+0x37c>
   192fa:	64a1                	lui	s1,0x8
   192fc:	567d                	li	a2,-1
   192fe:	14f9                	addi	s1,s1,-2 # 7ffe <exit-0x8122>
   19300:	85b2                	mv	a1,a2
   19302:	4715                	li	a4,5
   19304:	87ba                	mv	a5,a4
   19306:	bf4d                	j	192b8 <__subtf3+0x35c>
   19308:	0af05d63          	blez	a5,193c2 <__subtf3+0x466>
   1930c:	06089c63          	bnez	a7,19384 <__subtf3+0x428>
   19310:	00c5e6b3          	or	a3,a1,a2
   19314:	cc0681e3          	beqz	a3,18fd6 <__subtf3+0x7a>
   19318:	37fd                	addiw	a5,a5,-1
   1931a:	e395                	bnez	a5,1933e <__subtf3+0x3e2>
   1931c:	40c50633          	sub	a2,a0,a2
   19320:	40b80833          	sub	a6,a6,a1
   19324:	00c53533          	sltu	a0,a0,a2
   19328:	40a805b3          	sub	a1,a6,a0
   1932c:	00c59793          	slli	a5,a1,0xc
   19330:	ce07d7e3          	bgez	a5,1901e <__subtf3+0xc2>
   19334:	00d59413          	slli	s0,a1,0xd
   19338:	8035                	srli	s0,s0,0xd
   1933a:	8a32                	mv	s4,a2
   1933c:	a489                	j	1957e <__subtf3+0x622>
   1933e:	cee304e3          	beq	t1,a4,19026 <__subtf3+0xca>
   19342:	07400713          	li	a4,116
   19346:	06f74963          	blt	a4,a5,193b8 <__subtf3+0x45c>
   1934a:	03f00713          	li	a4,63
   1934e:	04f74163          	blt	a4,a5,19390 <__subtf3+0x434>
   19352:	04000693          	li	a3,64
   19356:	9e9d                	subw	a3,a3,a5
   19358:	00d59733          	sll	a4,a1,a3
   1935c:	00f658b3          	srl	a7,a2,a5
   19360:	00d616b3          	sll	a3,a2,a3
   19364:	01176733          	or	a4,a4,a7
   19368:	00d036b3          	snez	a3,a3
   1936c:	8f55                	or	a4,a4,a3
   1936e:	00f5d7b3          	srl	a5,a1,a5
   19372:	40e50633          	sub	a2,a0,a4
   19376:	40f807b3          	sub	a5,a6,a5
   1937a:	00c53533          	sltu	a0,a0,a2
   1937e:	40a785b3          	sub	a1,a5,a0
   19382:	b76d                	j	1932c <__subtf3+0x3d0>
   19384:	cae301e3          	beq	t1,a4,19026 <__subtf3+0xca>
   19388:	4705                	li	a4,1
   1938a:	174e                	slli	a4,a4,0x33
   1938c:	8dd9                	or	a1,a1,a4
   1938e:	bf55                	j	19342 <__subtf3+0x3e6>
   19390:	fc07871b          	addiw	a4,a5,-64
   19394:	04000893          	li	a7,64
   19398:	00e5d733          	srl	a4,a1,a4
   1939c:	4681                	li	a3,0
   1939e:	01178763          	beq	a5,a7,193ac <__subtf3+0x450>
   193a2:	08000693          	li	a3,128
   193a6:	9e9d                	subw	a3,a3,a5
   193a8:	00d596b3          	sll	a3,a1,a3
   193ac:	8ed1                	or	a3,a3,a2
   193ae:	00d036b3          	snez	a3,a3
   193b2:	8f55                	or	a4,a4,a3
   193b4:	4781                	li	a5,0
   193b6:	bf75                	j	19372 <__subtf3+0x416>
   193b8:	00c5e733          	or	a4,a1,a2
   193bc:	00e03733          	snez	a4,a4
   193c0:	bfd5                	j	193b4 <__subtf3+0x458>
   193c2:	c3f5                	beqz	a5,194a6 <__subtf3+0x54a>
   193c4:	08031c63          	bnez	t1,1945c <__subtf3+0x500>
   193c8:	00a86333          	or	t1,a6,a0
   193cc:	02031263          	bnez	t1,193f0 <__subtf3+0x494>
   193d0:	89b6                	mv	s3,a3
   193d2:	32e89963          	bne	a7,a4,19704 <__subtf3+0x7a8>
   193d6:	00c5e7b3          	or	a5,a1,a2
   193da:	32078763          	beqz	a5,19708 <__subtf3+0x7ac>
   193de:	0325d793          	srli	a5,a1,0x32
   193e2:	8b85                	andi	a5,a5,1
   193e4:	0017c793          	xori	a5,a5,1
   193e8:	0047979b          	slliw	a5,a5,0x4
   193ec:	89b6                	mv	s3,a3
   193ee:	b9dd                	j	190e4 <__subtf3+0x188>
   193f0:	fff7c793          	not	a5,a5
   193f4:	2781                	sext.w	a5,a5
   193f6:	ef89                	bnez	a5,19410 <__subtf3+0x4b4>
   193f8:	40a60533          	sub	a0,a2,a0
   193fc:	00a637b3          	sltu	a5,a2,a0
   19400:	41058833          	sub	a6,a1,a6
   19404:	862a                	mv	a2,a0
   19406:	40f805b3          	sub	a1,a6,a5
   1940a:	84c6                	mv	s1,a7
   1940c:	89b6                	mv	s3,a3
   1940e:	bf39                	j	1932c <__subtf3+0x3d0>
   19410:	fce883e3          	beq	a7,a4,193d6 <__subtf3+0x47a>
   19414:	07400713          	li	a4,116
   19418:	08f74263          	blt	a4,a5,1949c <__subtf3+0x540>
   1941c:	03f00713          	li	a4,63
   19420:	04f74763          	blt	a4,a5,1946e <__subtf3+0x512>
   19424:	04000313          	li	t1,64
   19428:	40f3033b          	subw	t1,t1,a5
   1942c:	00681733          	sll	a4,a6,t1
   19430:	00f55e33          	srl	t3,a0,a5
   19434:	00651333          	sll	t1,a0,t1
   19438:	01c76733          	or	a4,a4,t3
   1943c:	00603333          	snez	t1,t1
   19440:	00676733          	or	a4,a4,t1
   19444:	00f857b3          	srl	a5,a6,a5
   19448:	40e60733          	sub	a4,a2,a4
   1944c:	00e63533          	sltu	a0,a2,a4
   19450:	40f587b3          	sub	a5,a1,a5
   19454:	863a                	mv	a2,a4
   19456:	40a785b3          	sub	a1,a5,a0
   1945a:	bf45                	j	1940a <__subtf3+0x4ae>
   1945c:	f6e88de3          	beq	a7,a4,193d6 <__subtf3+0x47a>
   19460:	4705                	li	a4,1
   19462:	174e                	slli	a4,a4,0x33
   19464:	40f007bb          	negw	a5,a5
   19468:	00e86833          	or	a6,a6,a4
   1946c:	b765                	j	19414 <__subtf3+0x4b8>
   1946e:	fc07871b          	addiw	a4,a5,-64
   19472:	04000e13          	li	t3,64
   19476:	00e85733          	srl	a4,a6,a4
   1947a:	4301                	li	t1,0
   1947c:	01c78863          	beq	a5,t3,1948c <__subtf3+0x530>
   19480:	08000313          	li	t1,128
   19484:	40f3033b          	subw	t1,t1,a5
   19488:	00681333          	sll	t1,a6,t1
   1948c:	00a36333          	or	t1,t1,a0
   19490:	00603333          	snez	t1,t1
   19494:	00676733          	or	a4,a4,t1
   19498:	4781                	li	a5,0
   1949a:	b77d                	j	19448 <__subtf3+0x4ec>
   1949c:	00a86733          	or	a4,a6,a0
   194a0:	00e03733          	snez	a4,a4
   194a4:	bfd5                	j	19498 <__subtf3+0x53c>
   194a6:	00130e13          	addi	t3,t1,1
   194aa:	031e1e93          	slli	t4,t3,0x31
   194ae:	032ede93          	srli	t4,t4,0x32
   194b2:	0a0e9163          	bnez	t4,19554 <__subtf3+0x5f8>
   194b6:	00c5ee33          	or	t3,a1,a2
   194ba:	00a86eb3          	or	t4,a6,a0
   194be:	06031063          	bnez	t1,1951e <__subtf3+0x5c2>
   194c2:	000e9b63          	bnez	t4,194d8 <__subtf3+0x57c>
   194c6:	040e1063          	bnez	t3,19506 <__subtf3+0x5aa>
   194ca:	ffe90993          	addi	s3,s2,-2
   194ce:	0019b993          	seqz	s3,s3
   194d2:	4581                	li	a1,0
   194d4:	4601                	li	a2,0
   194d6:	b1fd                	j	191c4 <__subtf3+0x268>
   194d8:	1a0e0a63          	beqz	t3,1968c <__subtf3+0x730>
   194dc:	40c508b3          	sub	a7,a0,a2
   194e0:	01153333          	sltu	t1,a0,a7
   194e4:	40b80733          	sub	a4,a6,a1
   194e8:	40670733          	sub	a4,a4,t1
   194ec:	00c71313          	slli	t1,a4,0xc
   194f0:	00035d63          	bgez	t1,1950a <__subtf3+0x5ae>
   194f4:	40a60533          	sub	a0,a2,a0
   194f8:	00a637b3          	sltu	a5,a2,a0
   194fc:	41058833          	sub	a6,a1,a6
   19500:	862a                	mv	a2,a0
   19502:	40f805b3          	sub	a1,a6,a5
   19506:	89b6                	mv	s3,a3
   19508:	a0d9                	j	195ce <__subtf3+0x672>
   1950a:	00e8e633          	or	a2,a7,a4
   1950e:	18061263          	bnez	a2,19692 <__subtf3+0x736>
   19512:	ffe90993          	addi	s3,s2,-2
   19516:	0019b993          	seqz	s3,s3
   1951a:	4581                	li	a1,0
   1951c:	b165                	j	191c4 <__subtf3+0x268>
   1951e:	200e8863          	beqz	t4,1972e <__subtf3+0x7d2>
   19522:	03285793          	srli	a5,a6,0x32
   19526:	8b85                	andi	a5,a5,1
   19528:	0017c793          	xori	a5,a5,1
   1952c:	0047979b          	slliw	a5,a5,0x4
   19530:	00e89c63          	bne	a7,a4,19548 <__subtf3+0x5ec>
   19534:	200e0963          	beqz	t3,19746 <__subtf3+0x7ea>
   19538:	00d59713          	slli	a4,a1,0xd
   1953c:	20075a63          	bgez	a4,19750 <__subtf3+0x7f4>
   19540:	89b6                	mv	s3,a3
   19542:	d00e84e3          	beqz	t4,1924a <__subtf3+0x2ee>
   19546:	b9f5                	j	19242 <__subtf3+0x2e6>
   19548:	1c0e1463          	bnez	t3,19710 <__subtf3+0x7b4>
   1954c:	85c2                	mv	a1,a6
   1954e:	862a                	mv	a2,a0
   19550:	84ba                	mv	s1,a4
   19552:	b98d                	j	191c4 <__subtf3+0x268>
   19554:	40c50733          	sub	a4,a0,a2
   19558:	00e538b3          	sltu	a7,a0,a4
   1955c:	40b80433          	sub	s0,a6,a1
   19560:	41140433          	sub	s0,s0,a7
   19564:	00c41893          	slli	a7,s0,0xc
   19568:	8a3a                	mv	s4,a4
   1956a:	0a08de63          	bgez	a7,19626 <__subtf3+0x6ca>
   1956e:	40a60a33          	sub	s4,a2,a0
   19572:	41058433          	sub	s0,a1,a6
   19576:	01463633          	sltu	a2,a2,s4
   1957a:	8c11                	sub	s0,s0,a2
   1957c:	89b6                	mv	s3,a3
   1957e:	cc55                	beqz	s0,1963a <__subtf3+0x6de>
   19580:	8522                	mv	a0,s0
   19582:	3dc000ef          	jal	1995e <__clzdi2>
   19586:	ff45061b          	addiw	a2,a0,-12
   1958a:	04000593          	li	a1,64
   1958e:	9d91                	subw	a1,a1,a2
   19590:	00c41433          	sll	s0,s0,a2
   19594:	00ba55b3          	srl	a1,s4,a1
   19598:	8dc1                	or	a1,a1,s0
   1959a:	00ca1433          	sll	s0,s4,a2
   1959e:	0e964063          	blt	a2,s1,1967e <__subtf3+0x722>
   195a2:	9e05                	subw	a2,a2,s1
   195a4:	0016071b          	addiw	a4,a2,1
   195a8:	03f00793          	li	a5,63
   195ac:	0ae7c563          	blt	a5,a4,19656 <__subtf3+0x6fa>
   195b0:	04000793          	li	a5,64
   195b4:	9f99                	subw	a5,a5,a4
   195b6:	00f59633          	sll	a2,a1,a5
   195ba:	00e456b3          	srl	a3,s0,a4
   195be:	00f417b3          	sll	a5,s0,a5
   195c2:	8e55                	or	a2,a2,a3
   195c4:	00f037b3          	snez	a5,a5
   195c8:	8e5d                	or	a2,a2,a5
   195ca:	00e5d5b3          	srl	a1,a1,a4
   195ce:	00c5e7b3          	or	a5,a1,a2
   195d2:	14078463          	beqz	a5,1971a <__subtf3+0x7be>
   195d6:	00161693          	slli	a3,a2,0x1
   195da:	03f65713          	srli	a4,a2,0x3f
   195de:	00159793          	slli	a5,a1,0x1
   195e2:	0076f513          	andi	a0,a3,7
   195e6:	97ba                	add	a5,a5,a4
   195e8:	4701                	li	a4,0
   195ea:	c10d                	beqz	a0,1960c <__subtf3+0x6b0>
   195ec:	4709                	li	a4,2
   195ee:	0ae90e63          	beq	s2,a4,196aa <__subtf3+0x74e>
   195f2:	470d                	li	a4,3
   195f4:	0ae90263          	beq	s2,a4,19698 <__subtf3+0x73c>
   195f8:	4705                	li	a4,1
   195fa:	00091963          	bnez	s2,1960c <__subtf3+0x6b0>
   195fe:	00f6f513          	andi	a0,a3,15
   19602:	4811                	li	a6,4
   19604:	ffc6b693          	sltiu	a3,a3,-4
   19608:	09051d63          	bne	a0,a6,196a2 <__subtf3+0x746>
   1960c:	93d1                	srli	a5,a5,0x34
   1960e:	8b85                	andi	a5,a5,1
   19610:	0017c793          	xori	a5,a5,1
   19614:	4481                	li	s1,0
   19616:	00767693          	andi	a3,a2,7
   1961a:	c6c5                	beqz	a3,196c2 <__subtf3+0x766>
   1961c:	4709                	li	a4,2
   1961e:	08e90f63          	beq	s2,a4,196bc <__subtf3+0x760>
   19622:	4705                	li	a4,1
   19624:	b18d                	j	19286 <__subtf3+0x32a>
   19626:	00876633          	or	a2,a4,s0
   1962a:	fa31                	bnez	a2,1957e <__subtf3+0x622>
   1962c:	ffe90993          	addi	s3,s2,-2
   19630:	0019b993          	seqz	s3,s3
   19634:	4581                	li	a1,0
   19636:	4481                	li	s1,0
   19638:	b671                	j	191c4 <__subtf3+0x268>
   1963a:	8552                	mv	a0,s4
   1963c:	322000ef          	jal	1995e <__clzdi2>
   19640:	0345061b          	addiw	a2,a0,52
   19644:	03f00793          	li	a5,63
   19648:	f4c7d1e3          	bge	a5,a2,1958a <__subtf3+0x62e>
   1964c:	ff45059b          	addiw	a1,a0,-12
   19650:	00ba15b3          	sll	a1,s4,a1
   19654:	b7a9                	j	1959e <__subtf3+0x642>
   19656:	fc16061b          	addiw	a2,a2,-63
   1965a:	04000693          	li	a3,64
   1965e:	00c5d633          	srl	a2,a1,a2
   19662:	4781                	li	a5,0
   19664:	00d70763          	beq	a4,a3,19672 <__subtf3+0x716>
   19668:	08000793          	li	a5,128
   1966c:	9f99                	subw	a5,a5,a4
   1966e:	00f597b3          	sll	a5,a1,a5
   19672:	8fc1                	or	a5,a5,s0
   19674:	00f037b3          	snez	a5,a5
   19678:	8e5d                	or	a2,a2,a5
   1967a:	4581                	li	a1,0
   1967c:	bf89                	j	195ce <__subtf3+0x672>
   1967e:	57fd                	li	a5,-1
   19680:	17ce                	slli	a5,a5,0x33
   19682:	17fd                	addi	a5,a5,-1
   19684:	8c91                	sub	s1,s1,a2
   19686:	8dfd                	and	a1,a1,a5
   19688:	8622                	mv	a2,s0
   1968a:	ba51                	j	1901e <__subtf3+0xc2>
   1968c:	85c2                	mv	a1,a6
   1968e:	862a                	mv	a2,a0
   19690:	bf3d                	j	195ce <__subtf3+0x672>
   19692:	85ba                	mv	a1,a4
   19694:	8646                	mv	a2,a7
   19696:	bf25                	j	195ce <__subtf3+0x672>
   19698:	4705                	li	a4,1
   1969a:	f60999e3          	bnez	s3,1960c <__subtf3+0x6b0>
   1969e:	ff86b693          	sltiu	a3,a3,-8
   196a2:	0016b693          	seqz	a3,a3
   196a6:	97b6                	add	a5,a5,a3
   196a8:	b795                	j	1960c <__subtf3+0x6b0>
   196aa:	4705                	li	a4,1
   196ac:	f60980e3          	beqz	s3,1960c <__subtf3+0x6b0>
   196b0:	b7fd                	j	1969e <__subtf3+0x742>
   196b2:	00099863          	bnez	s3,196c2 <__subtf3+0x766>
   196b6:	00860693          	addi	a3,a2,8
   196ba:	b6d5                	j	1929e <__subtf3+0x342>
   196bc:	4705                	li	a4,1
   196be:	fe099ce3          	bnez	s3,196b6 <__subtf3+0x75a>
   196c2:	c40781e3          	beqz	a5,19304 <__subtf3+0x3a8>
   196c6:	00177793          	andi	a5,a4,1
   196ca:	0017979b          	slliw	a5,a5,0x1
   196ce:	8fd9                	or	a5,a5,a4
   196d0:	b6e5                	j	192b8 <__subtf3+0x35c>
   196d2:	4601                	li	a2,0
   196d4:	02090163          	beqz	s2,196f6 <__subtf3+0x79a>
   196d8:	470d                	li	a4,3
   196da:	00e91863          	bne	s2,a4,196ea <__subtf3+0x78e>
   196de:	00098c63          	beqz	s3,196f6 <__subtf3+0x79a>
   196e2:	64a1                	lui	s1,0x8
   196e4:	567d                	li	a2,-1
   196e6:	14f9                	addi	s1,s1,-2 # 7ffe <exit-0x8122>
   196e8:	a039                	j	196f6 <__subtf3+0x79a>
   196ea:	ffe90713          	addi	a4,s2,-2
   196ee:	fb75                	bnez	a4,196e2 <__subtf3+0x786>
   196f0:	0019f713          	andi	a4,s3,1
   196f4:	d77d                	beqz	a4,196e2 <__subtf3+0x786>
   196f6:	0057e793          	ori	a5,a5,5
   196fa:	2781                	sext.w	a5,a5
   196fc:	85b2                	mv	a1,a2
   196fe:	b4d9                	j	191c4 <__subtf3+0x268>
   19700:	4581                	li	a1,0
   19702:	b8f1                	j	18fde <__subtf3+0x82>
   19704:	84c6                	mv	s1,a7
   19706:	b8e1                	j	18fde <__subtf3+0x82>
   19708:	89b6                	mv	s3,a3
   1970a:	4581                	li	a1,0
   1970c:	4601                	li	a2,0
   1970e:	bad9                	j	190e4 <__subtf3+0x188>
   19710:	4585                	li	a1,1
   19712:	4981                	li	s3,0
   19714:	15ca                	slli	a1,a1,0x32
   19716:	4601                	li	a2,0
   19718:	bd25                	j	19550 <__subtf3+0x5f4>
   1971a:	4581                	li	a1,0
   1971c:	4601                	li	a2,0
   1971e:	bf21                	j	19636 <__subtf3+0x6da>
   19720:	4585                	li	a1,1
   19722:	64a1                	lui	s1,0x8
   19724:	4981                	li	s3,0
   19726:	15ca                	slli	a1,a1,0x32
   19728:	4601                	li	a2,0
   1972a:	14fd                	addi	s1,s1,-1 # 7fff <exit-0x8121>
   1972c:	a819                	j	19742 <__subtf3+0x7e6>
   1972e:	e0e883e3          	beq	a7,a4,19534 <__subtf3+0x5d8>
   19732:	89b6                	mv	s3,a3
   19734:	e00e1ee3          	bnez	t3,19550 <__subtf3+0x5f4>
   19738:	4585                	li	a1,1
   1973a:	4981                	li	s3,0
   1973c:	15ca                	slli	a1,a1,0x32
   1973e:	4601                	li	a2,0
   19740:	84ba                	mv	s1,a4
   19742:	47c1                	li	a5,16
   19744:	b441                	j	191c4 <__subtf3+0x268>
   19746:	fc0e8de3          	beqz	t4,19720 <__subtf3+0x7c4>
   1974a:	85c2                	mv	a1,a6
   1974c:	862a                	mv	a2,a0
   1974e:	bcf5                	j	1924a <__subtf3+0x2ee>
   19750:	47c1                	li	a5,16
   19752:	b3fd                	j	19540 <__subtf3+0x5e4>

0000000000019754 <__unordtf2>:
   19754:	002027f3          	frrm	a5
   19758:	00159793          	slli	a5,a1,0x1
   1975c:	00169813          	slli	a6,a3,0x1
   19760:	01059713          	slli	a4,a1,0x10
   19764:	0317d593          	srli	a1,a5,0x31
   19768:	01069793          	slli	a5,a3,0x10
   1976c:	03185693          	srli	a3,a6,0x31
   19770:	6821                	lui	a6,0x8
   19772:	187d                	addi	a6,a6,-1 # 7fff <exit-0x8121>
   19774:	8341                	srli	a4,a4,0x10
   19776:	83c1                	srli	a5,a5,0x10
   19778:	01059663          	bne	a1,a6,19784 <__unordtf2+0x30>
   1977c:	00a768b3          	or	a7,a4,a0
   19780:	00089c63          	bnez	a7,19798 <__unordtf2+0x44>
   19784:	01068463          	beq	a3,a6,1978c <__unordtf2+0x38>
   19788:	4501                	li	a0,0
   1978a:	8082                	ret
   1978c:	00c7e833          	or	a6,a5,a2
   19790:	fe080ce3          	beqz	a6,19788 <__unordtf2+0x34>
   19794:	00d59a63          	bne	a1,a3,197a8 <__unordtf2+0x54>
   19798:	8d59                	or	a0,a0,a4
   1979a:	c119                	beqz	a0,197a0 <__unordtf2+0x4c>
   1979c:	933d                	srli	a4,a4,0x2f
   1979e:	cb09                	beqz	a4,197b0 <__unordtf2+0x5c>
   197a0:	6721                	lui	a4,0x8
   197a2:	177d                	addi	a4,a4,-1 # 7fff <exit-0x8121>
   197a4:	00e69863          	bne	a3,a4,197b4 <__unordtf2+0x60>
   197a8:	8e5d                	or	a2,a2,a5
   197aa:	c609                	beqz	a2,197b4 <__unordtf2+0x60>
   197ac:	93bd                	srli	a5,a5,0x2f
   197ae:	e399                	bnez	a5,197b4 <__unordtf2+0x60>
   197b0:	00186073          	csrsi	fflags,16
   197b4:	4505                	li	a0,1
   197b6:	8082                	ret

00000000000197b8 <__fixtfsi>:
   197b8:	862a                	mv	a2,a0
   197ba:	002027f3          	frrm	a5
   197be:	00159513          	slli	a0,a1,0x1
   197c2:	03155693          	srli	a3,a0,0x31
   197c6:	6511                	lui	a0,0x4
   197c8:	01059713          	slli	a4,a1,0x10
   197cc:	1579                	addi	a0,a0,-2 # 3ffe <exit-0xc122>
   197ce:	01075793          	srli	a5,a4,0x10
   197d2:	91fd                	srli	a1,a1,0x3f
   197d4:	00d54763          	blt	a0,a3,197e2 <__fixtfsi+0x2a>
   197d8:	e6a5                	bnez	a3,19840 <__fixtfsi+0x88>
   197da:	8e5d                	or	a2,a2,a5
   197dc:	4501                	li	a0,0
   197de:	ee39                	bnez	a2,1983c <__fixtfsi+0x84>
   197e0:	8082                	ret
   197e2:	6511                	lui	a0,0x4
   197e4:	0575                	addi	a0,a0,29 # 401d <exit-0xc103>
   197e6:	02d55563          	bge	a0,a3,19810 <__fixtfsi+0x58>
   197ea:	80000537          	lui	a0,0x80000
   197ee:	c9b9                	beqz	a1,19844 <__fixtfsi+0x8c>
   197f0:	6591                	lui	a1,0x4
   197f2:	05f9                	addi	a1,a1,30 # 401e <exit-0xc102>
   197f4:	00b68863          	beq	a3,a1,19804 <__fixtfsi+0x4c>
   197f8:	80000537          	lui	a0,0x80000
   197fc:	47c1                	li	a5,16
   197fe:	0017a073          	csrs	fflags,a5
   19802:	8082                	ret
   19804:	9305                	srli	a4,a4,0x21
   19806:	fb6d                	bnez	a4,197f8 <__fixtfsi+0x40>
   19808:	17be                	slli	a5,a5,0x2f
   1980a:	8fd1                	or	a5,a5,a2
   1980c:	eb85                	bnez	a5,1983c <__fixtfsi+0x84>
   1980e:	8082                	ret
   19810:	4705                	li	a4,1
   19812:	1742                	slli	a4,a4,0x30
   19814:	8fd9                	or	a5,a5,a4
   19816:	7771                	lui	a4,0xffffc
   19818:	2745                	addiw	a4,a4,17 # ffffffffffffc011 <__BSS_END__+0xfffffffffffdfbf9>
   1981a:	9f35                	addw	a4,a4,a3
   1981c:	00e79733          	sll	a4,a5,a4
   19820:	8f51                	or	a4,a4,a2
   19822:	6611                	lui	a2,0x4
   19824:	02f6061b          	addiw	a2,a2,47 # 402f <exit-0xc0f1>
   19828:	40d606bb          	subw	a3,a2,a3
   1982c:	00d7d7b3          	srl	a5,a5,a3
   19830:	0007851b          	sext.w	a0,a5
   19834:	c199                	beqz	a1,1983a <__fixtfsi+0x82>
   19836:	40a0053b          	negw	a0,a0
   1983a:	d761                	beqz	a4,19802 <__fixtfsi+0x4a>
   1983c:	4785                	li	a5,1
   1983e:	b7c1                	j	197fe <__fixtfsi+0x46>
   19840:	4501                	li	a0,0
   19842:	bfed                	j	1983c <__fixtfsi+0x84>
   19844:	fff54513          	not	a0,a0
   19848:	bf55                	j	197fc <__fixtfsi+0x44>

000000000001984a <__floatsitf>:
   1984a:	1101                	addi	sp,sp,-32
   1984c:	ec06                	sd	ra,24(sp)
   1984e:	e822                	sd	s0,16(sp)
   19850:	e426                	sd	s1,8(sp)
   19852:	c129                	beqz	a0,19894 <__floatsitf+0x4a>
   19854:	41f5579b          	sraiw	a5,a0,0x1f
   19858:	00f54433          	xor	s0,a0,a5
   1985c:	9c1d                	subw	s0,s0,a5
   1985e:	1402                	slli	s0,s0,0x20
   19860:	9001                	srli	s0,s0,0x20
   19862:	01f5549b          	srliw	s1,a0,0x1f
   19866:	8522                	mv	a0,s0
   19868:	0f6000ef          	jal	1995e <__clzdi2>
   1986c:	6791                	lui	a5,0x4
   1986e:	03e7879b          	addiw	a5,a5,62 # 403e <exit-0xc0e2>
   19872:	9f89                	subw	a5,a5,a0
   19874:	3545                	addiw	a0,a0,-15 # 7ffffff1 <__BSS_END__+0x7ffe3bd9>
   19876:	00a41433          	sll	s0,s0,a0
   1987a:	00f4959b          	slliw	a1,s1,0xf
   1987e:	8ddd                	or	a1,a1,a5
   19880:	0442                	slli	s0,s0,0x10
   19882:	8041                	srli	s0,s0,0x10
   19884:	15c2                	slli	a1,a1,0x30
   19886:	60e2                	ld	ra,24(sp)
   19888:	8dc1                	or	a1,a1,s0
   1988a:	6442                	ld	s0,16(sp)
   1988c:	64a2                	ld	s1,8(sp)
   1988e:	4501                	li	a0,0
   19890:	6105                	addi	sp,sp,32
   19892:	8082                	ret
   19894:	4481                	li	s1,0
   19896:	4401                	li	s0,0
   19898:	4781                	li	a5,0
   1989a:	b7c5                	j	1987a <__floatsitf+0x30>

000000000001989c <__extenddftf2>:
   1989c:	1101                	addi	sp,sp,-32
   1989e:	e20506d3          	fmv.x.d	a3,fa0
   198a2:	ec06                	sd	ra,24(sp)
   198a4:	e822                	sd	s0,16(sp)
   198a6:	e426                	sd	s1,8(sp)
   198a8:	002027f3          	frrm	a5
   198ac:	0346d513          	srli	a0,a3,0x34
   198b0:	7ff57513          	andi	a0,a0,2047
   198b4:	00150713          	addi	a4,a0,1
   198b8:	00c69793          	slli	a5,a3,0xc
   198bc:	7fe77713          	andi	a4,a4,2046
   198c0:	00c7d413          	srli	s0,a5,0xc
   198c4:	03f6d493          	srli	s1,a3,0x3f
   198c8:	cb09                	beqz	a4,198da <__extenddftf2+0x3e>
   198ca:	6711                	lui	a4,0x4
   198cc:	c0070713          	addi	a4,a4,-1024 # 3c00 <exit-0xc520>
   198d0:	953a                	add	a0,a0,a4
   198d2:	83c1                	srli	a5,a5,0x10
   198d4:	1472                	slli	s0,s0,0x3c
   198d6:	4701                	li	a4,0
   198d8:	a8b1                	j	19934 <__extenddftf2+0x98>
   198da:	ed1d                	bnez	a0,19918 <__extenddftf2+0x7c>
   198dc:	4781                	li	a5,0
   198de:	dc65                	beqz	s0,198d6 <__extenddftf2+0x3a>
   198e0:	8522                	mv	a0,s0
   198e2:	07c000ef          	jal	1995e <__clzdi2>
   198e6:	0005071b          	sext.w	a4,a0
   198ea:	47b9                	li	a5,14
   198ec:	02e7c063          	blt	a5,a4,1990c <__extenddftf2+0x70>
   198f0:	47bd                	li	a5,15
   198f2:	9f89                	subw	a5,a5,a0
   198f4:	0315071b          	addiw	a4,a0,49
   198f8:	00f457b3          	srl	a5,s0,a5
   198fc:	00e41433          	sll	s0,s0,a4
   19900:	6711                	lui	a4,0x4
   19902:	c0c7071b          	addiw	a4,a4,-1012 # 3c0c <exit-0xc514>
   19906:	40a7053b          	subw	a0,a4,a0
   1990a:	b7f1                	j	198d6 <__extenddftf2+0x3a>
   1990c:	ff15079b          	addiw	a5,a0,-15
   19910:	00f417b3          	sll	a5,s0,a5
   19914:	4401                	li	s0,0
   19916:	b7ed                	j	19900 <__extenddftf2+0x64>
   19918:	cc1d                	beqz	s0,19956 <__extenddftf2+0xba>
   1991a:	4605                	li	a2,1
   1991c:	03361713          	slli	a4,a2,0x33
   19920:	00e43733          	sltu	a4,s0,a4
   19924:	83c1                	srli	a5,a5,0x10
   19926:	163e                	slli	a2,a2,0x2f
   19928:	6521                	lui	a0,0x8
   1992a:	0047171b          	slliw	a4,a4,0x4
   1992e:	1472                	slli	s0,s0,0x3c
   19930:	8fd1                	or	a5,a5,a2
   19932:	157d                	addi	a0,a0,-1 # 7fff <exit-0x8121>
   19934:	00f4969b          	slliw	a3,s1,0xf
   19938:	8ec9                	or	a3,a3,a0
   1993a:	01079593          	slli	a1,a5,0x10
   1993e:	16c2                	slli	a3,a3,0x30
   19940:	81c1                	srli	a1,a1,0x10
   19942:	8dd5                	or	a1,a1,a3
   19944:	c319                	beqz	a4,1994a <__extenddftf2+0xae>
   19946:	00186073          	csrsi	fflags,16
   1994a:	60e2                	ld	ra,24(sp)
   1994c:	8522                	mv	a0,s0
   1994e:	6442                	ld	s0,16(sp)
   19950:	64a2                	ld	s1,8(sp)
   19952:	6105                	addi	sp,sp,32
   19954:	8082                	ret
   19956:	6521                	lui	a0,0x8
   19958:	4781                	li	a5,0
   1995a:	157d                	addi	a0,a0,-1 # 7fff <exit-0x8121>
   1995c:	bfad                	j	198d6 <__extenddftf2+0x3a>

000000000001995e <__clzdi2>:
   1995e:	03800793          	li	a5,56
   19962:	00f55733          	srl	a4,a0,a5
   19966:	0ff77693          	zext.b	a3,a4
   1996a:	ee99                	bnez	a3,19988 <__clzdi2+0x2a>
   1996c:	17e1                	addi	a5,a5,-8
   1996e:	fbf5                	bnez	a5,19962 <__clzdi2+0x4>
   19970:	04000713          	li	a4,64
   19974:	8f1d                	sub	a4,a4,a5
   19976:	67e9                	lui	a5,0x1a
   19978:	15078793          	addi	a5,a5,336 # 1a150 <__clz_tab>
   1997c:	97aa                	add	a5,a5,a0
   1997e:	0007c503          	lbu	a0,0(a5)
   19982:	40a7053b          	subw	a0,a4,a0
   19986:	8082                	ret
   19988:	853a                	mv	a0,a4
   1998a:	b7dd                	j	19970 <__clzdi2+0x12>
