/tmp/jetski_disasm/google3_third_party_jetski_admin_controls_admincontrols.*Manager.OverrideCascadeConfig.macho:
(__TEXT,__text) section
100000100:	ldr	x16, [x28, #0x10]
100000104:	sub	x17, sp, #0xb0
100000108:	cmp	x17, x16
10000010c:	b.ls	0x1000005cc
100000110:	sub	x20, sp, #0x130
100000114:	stp	x29, x30, [x20, #-0x8]
100000118:	mov	sp, x20
10000011c:	sub	x29, sp, #0x8
100000120:	stp	x1, x2, [sp, #0x140]
100000124:	stp	x4, x5, [sp, #0x158]
100000128:	str	x6, [sp, #0x168]
10000012c:	str	x9, [sp, #0x180]
100000130:	str	xzr, [sp, #0x120]
100000134:	strb	wzr, [sp, #0x5f]
100000138:	stp	xzr, xzr, [sp, #0x98]
10000013c:	cbz	x0, 0x100000168
100000140:	str	x0, [sp, #0x138]
100000144:	stp	x3, x4, [sp, #0x150]
100000148:	stp	x1, x2, [sp, #0x140]
10000014c:	str	x10, [sp, #0x188]
100000150:	stp	x7, x8, [sp, #0x170]
100000154:	stp	x5, x6, [sp, #0x160]
100000158:	str	x9, [sp, #0x180]
10000015c:	ldp	x0, x1, [x0]
100000160:	bl	0xfffffe20
100000164:	tbz	w0, #0x0, 0x100000180
100000168:	stp	xzr, xzr, [sp, #0x98]
10000016c:	mov	x0, xzr
100000170:	mov	x1, xzr
100000174:	ldp	x29, x30, [sp, #-0x8]
100000178:	add	sp, sp, #0x130
10000017c:	ret
100000180:	ldr	x3, [sp, #0x138]
100000184:	ldp	x3, x0, [x3]
100000188:	ldr	x3, [x3, #0x18]
10000018c:	ldp	x1, x2, [sp, #0x140]
100000190:	blr	x3
100000194:	cbnz	x1, 0x10000036c
100000198:	nop
10000019c:	ldr	x1, [sp, #0x150]
1000001a0:	cbz	x1, 0x1000001ac
1000001a4:	ldr	x3, [x1, #0x8]
1000001a8:	b	0x1000001b0
1000001ac:	mov	x3, xzr
1000001b0:	cbz	x3, 0x1000001bc
1000001b4:	ldr	x3, [x3, #0x30]
1000001b8:	b	0x1000001c0
1000001bc:	mov	x3, xzr
1000001c0:	cbz	x3, 0x1000001cc
1000001c4:	ldr	x3, [x3, #0xb8]
1000001c8:	b	0x1000001d0
1000001cc:	mov	x3, xzr
1000001d0:	cbz	x3, 0x1000001f0
1000001d4:	adrp	x27, 44089 ; 0x10ac39000
1000001d8:	ldr	w4, [x27, #0x360]
1000001dc:	cbz	w4, 0x1000001ec
1000001e0:	ldr	x4, [x3, #0x28]
1000001e4:	bl	0xfea18170
1000001e8:	str	x4, [x25]
1000001ec:	str	xzr, [x3, #0x28]
1000001f0:	adrp	x3, 14 ; 0x10000e000
1000001f4:	add	x3, x3, #0xd10
1000001f8:	stp	x3, x1, [sp, #0x110]
1000001fc:	add	x3, sp, #0x110
100000200:	str	x3, [sp, #0x120]
100000204:	orr	x3, xzr, #0x1
100000208:	strb	w3, [sp, #0x5f]
10000020c:	cbz	x0, 0x100000348
100000210:	str	x0, [sp, #0xb0]
100000214:	orr	x0, xzr, #0x10
100000218:	adrp	x1, 28113 ; 0x106dd1000
10000021c:	add	x1, x1, #0xaf0
100000220:	orr	x2, xzr, #0x1
100000224:	bl	0xfe9a80b0
100000228:	str	x0, [sp, #0xc8]
10000022c:	ldp	x0, x1, [sp, #0x180]
100000230:	bl	0xfea0d360
100000234:	adrp	x3, 28035 ; 0x106d83000
100000238:	add	x3, x3, #0xdc8
10000023c:	ldr	x8, [sp, #0xc8]
100000240:	str	x3, [x8]
100000244:	adrp	x27, 44089 ; 0x10ac39000
100000248:	ldr	w3, [x27, #0x360]
10000024c:	cbz	w3, 0x10000025c
100000250:	ldr	x11, [x8, #0x8]
100000254:	bl	0xfea18180
100000258:	stp	x0, x11, [x25]
10000025c:	str	x0, [x8, #0x8]
100000260:	ldp	x0, x1, [sp, #0x140]
100000264:	orr	x2, xzr, #0x1
100000268:	mov	x3, xzr
10000026c:	mov	x4, xzr
100000270:	mov	x5, xzr
100000274:	adrp	x6, 7894 ; 0x101ed6000
100000278:	add	x6, x6, #0xfeb
10000027c:	mov	x7, #0x43
100000280:	mov	x9, x2
100000284:	mov	x10, x2
100000288:	bl	0xfebe1180
10000028c:	ldp	x0, x1, [sp, #0x138]
100000290:	ldp	x2, x3, [sp, #0x148]
100000294:	ldr	x4, [sp, #0xb0]
100000298:	bl	0x100008060
10000029c:	cbnz	x0, 0x100000324
1000002a0:	ldp	x0, x1, [sp, #0x138]
1000002a4:	ldp	x2, x3, [sp, #0x148]
1000002a8:	ldr	x4, [sp, #0xb0]
1000002ac:	bl	0x100008290
1000002b0:	cbnz	x0, 0x100000300
1000002b4:	ldr	x2, [sp, #0x170]
1000002b8:	cmp	x2, #0x2
1000002bc:	b.hi	0x1000002d4
1000002c0:	add	x10, sp, #0xf0
1000002c4:	stp	xzr, xzr, [x10]
1000002c8:	stp	xzr, xzr, [x10, #0x10]
1000002cc:	add	x0, sp, #0xf0
1000002d0:	b	0x1000002e8
1000002d4:	adrp	x0, 28035 ; 0x106d83000
1000002d8:	add	x0, x0, #0xdc8
1000002dc:	mov	x1, xzr
1000002e0:	bl	0xfea12950
1000002e4:	ldr	x2, [sp, #0x170]
1000002e8:	ldr	x10, [sp, #0x168]
1000002ec:	mov	x1, x2
1000002f0:	mov	x3, xzr
1000002f4:	mov	x4, x1
1000002f8:	mov	x5, xzr
1000002fc:	b	0x1000003e8
100000300:	stp	x0, x1, [sp, #0x98]
100000304:	strb	wzr, [sp, #0x5f]
100000308:	ldr	x26, [sp, #0x120]
10000030c:	ldr	x0, [x26]
100000310:	blr	x0
100000314:	ldp	x0, x1, [sp, #0x98]
100000318:	ldp	x29, x30, [sp, #-0x8]
10000031c:	add	sp, sp, #0x130
100000320:	ret
100000324:	stp	x0, x1, [sp, #0x98]
100000328:	strb	wzr, [sp, #0x5f]
10000032c:	ldr	x26, [sp, #0x120]
100000330:	ldr	x0, [x26]
100000334:	blr	x0
100000338:	ldp	x0, x1, [sp, #0x98]
10000033c:	ldp	x29, x30, [sp, #-0x8]
100000340:	add	sp, sp, #0x130
100000344:	ret
100000348:	stp	xzr, xzr, [sp, #0x98]
10000034c:	strb	wzr, [sp, #0x5f]
100000350:	ldr	x26, [sp, #0x120]
100000354:	ldr	x0, [x26]
100000358:	blr	x0
10000035c:	ldp	x0, x1, [sp, #0x98]
100000360:	ldp	x29, x30, [sp, #-0x8]
100000364:	add	sp, sp, #0x130
100000368:	ret
10000036c:	str	x1, [sp, #0x78]
100000370:	str	x2, [sp, #0xb8]
100000374:	adrp	x27, 43750 ; 0x10aae6000
100000378:	add	x27, x27, #0x9e0
10000037c:	ldp	x4, x3, [x27]
100000380:	mov	x0, x1
100000384:	mov	x1, x2
100000388:	mov	x2, x4
10000038c:	bl	0xfea1f4c0
100000390:	tbz	w0, #0x0, 0x1000003ac
100000394:	stp	xzr, xzr, [sp, #0x98]
100000398:	mov	x0, xzr
10000039c:	mov	x1, xzr
1000003a0:	ldp	x29, x30, [sp, #-0x8]
1000003a4:	add	sp, sp, #0x130
1000003a8:	ret
1000003ac:	ldr	x0, [sp, #0x78]
1000003b0:	ldr	x1, [sp, #0xb8]
1000003b4:	stp	x0, x1, [sp, #0x98]
1000003b8:	ldp	x29, x30, [sp, #-0x8]
1000003bc:	add	sp, sp, #0x130
1000003c0:	ret
1000003c4:	str	x0, [x6]
1000003c8:	ldr	x6, [sp, #0xc0]
1000003cc:	add	x10, x6, #0x20
1000003d0:	ldr	x6, [sp, #0x88]
1000003d4:	sub	x6, x6, #0x1
1000003d8:	mov	x0, x5
1000003dc:	mov	x5, x4
1000003e0:	mov	x4, x2
1000003e4:	mov	x2, x6
1000003e8:	cmp	x2, #0x0
1000003ec:	b.le	0x1000004c0
1000003f0:	stp	x5, x4, [sp, #0x68]
1000003f4:	str	x0, [sp, #0xa8]
1000003f8:	str	x2, [sp, #0x88]
1000003fc:	strb	w3, [sp, #0x5e]
100000400:	str	x10, [sp, #0xc0]
100000404:	ldp	x0, x1, [x10]
100000408:	ldp	x2, x3, [x10, #0x10]
10000040c:	add	x4, x5, #0x1
100000410:	str	x4, [sp, #0x80]
100000414:	bl	0xff3193d0
100000418:	ldr	x2, [sp, #0x70]
10000041c:	ldr	x4, [sp, #0x80]
100000420:	cmp	x2, x4
100000424:	b.lo	0x100000434
100000428:	ldr	x5, [sp, #0xa8]
10000042c:	ldrb	w3, [sp, #0x5e]
100000430:	b	0x100000498
100000434:	str	x0, [sp, #0x90]
100000438:	str	x1, [sp, #0x60]
10000043c:	cmp	x4, #0x2
100000440:	b.gt	0x10000046c
100000444:	ldrb	w3, [sp, #0x5e]
100000448:	tbnz	w3, #0x0, 0x10000046c
10000044c:	ldr	x5, [sp, #0x68]
100000450:	cbnz	x5, 0x10000046c
100000454:	add	x5, sp, #0xd0
100000458:	stp	xzr, xzr, [x5]
10000045c:	stp	xzr, xzr, [x5, #0x10]
100000460:	orr	x2, xzr, #0x2
100000464:	orr	x3, xzr, #0x1
100000468:	b	0x100000498
10000046c:	ldr	x0, [sp, #0xa8]
100000470:	mov	x1, x4
100000474:	orr	x3, xzr, #0x1
100000478:	adrp	x4, 28034 ; 0x106d82000
10000047c:	add	x4, x4, #0xdc8
100000480:	bl	0xfea12a20
100000484:	mov	x4, x1
100000488:	mov	x5, x0
10000048c:	ldrb	w3, [sp, #0x5e]
100000490:	ldr	x0, [sp, #0x90]
100000494:	ldr	x1, [sp, #0x60]
100000498:	sub	x6, x4, #0x1
10000049c:	add	x6, x5, x6, lsl #4
1000004a0:	str	x1, [x6, #0x8]
1000004a4:	adrp	x27, 44088 ; 0x10ac38000
1000004a8:	ldr	w7, [x27, #0x360]
1000004ac:	cbz	w7, 0x1000003c4
1000004b0:	ldr	x7, [x6]
1000004b4:	bl	0xfea18180
1000004b8:	stp	x0, x7, [x25]
1000004bc:	b	0x1000003c4
1000004c0:	ldp	x1, x2, [sp, #0x140]
1000004c4:	ldr	x3, [sp, #0x150]
1000004c8:	mov	x6, x5
1000004cc:	mov	x7, x4
1000004d0:	ldp	x8, x9, [sp, #0x180]
1000004d4:	ldr	x4, [sp, #0xb0]
1000004d8:	mov	x5, x0
1000004dc:	ldr	x0, [sp, #0x138]
1000004e0:	bl	0x100008ab0
1000004e4:	cbnz	x0, 0x100000594
1000004e8:	ldp	x0, x1, [sp, #0x138]
1000004ec:	ldp	x2, x3, [sp, #0x148]
1000004f0:	ldr	x4, [sp, #0xb0]
1000004f4:	ldp	x5, x6, [sp, #0x158]
1000004f8:	ldp	x7, x8, [sp, #0x168]
1000004fc:	ldr	x9, [sp, #0x178]
100000500:	bl	0x10000a630
100000504:	cbnz	x0, 0x100000570
100000508:	ldp	x0, x1, [sp, #0x138]
10000050c:	ldp	x2, x3, [sp, #0x148]
100000510:	ldr	x4, [sp, #0xb0]
100000514:	bl	0x10000cf60
100000518:	cbz	x0, 0x100000540
10000051c:	stp	x0, x1, [sp, #0x98]
100000520:	strb	wzr, [sp, #0x5f]
100000524:	ldr	x26, [sp, #0x120]
100000528:	ldr	x0, [x26]
10000052c:	blr	x0
100000530:	ldp	x0, x1, [sp, #0x98]
100000534:	ldp	x29, x30, [sp, #-0x8]
100000538:	add	sp, sp, #0x130
10000053c:	ret
100000540:	ldr	x0, [sp, #0x150]
100000544:	ldr	x1, [sp, #0xb0]
100000548:	bl	0x10000da30
10000054c:	stp	xzr, xzr, [sp, #0x98]
100000550:	strb	wzr, [sp, #0x5f]
100000554:	ldr	x26, [sp, #0x120]
100000558:	ldr	x2, [x26]
10000055c:	blr	x2
100000560:	ldp	x0, x1, [sp, #0x98]
100000564:	ldp	x29, x30, [sp, #-0x8]
100000568:	add	sp, sp, #0x130
10000056c:	ret
100000570:	stp	x0, x1, [sp, #0x98]
100000574:	strb	wzr, [sp, #0x5f]
100000578:	ldr	x26, [sp, #0x120]
10000057c:	ldr	x0, [x26]
100000580:	blr	x0
100000584:	ldp	x0, x1, [sp, #0x98]
100000588:	ldp	x29, x30, [sp, #-0x8]
10000058c:	add	sp, sp, #0x130
100000590:	ret
100000594:	stp	x0, x1, [sp, #0x98]
100000598:	strb	wzr, [sp, #0x5f]
10000059c:	ldr	x26, [sp, #0x120]
1000005a0:	ldr	x0, [x26]
1000005a4:	blr	x0
1000005a8:	ldp	x0, x1, [sp, #0x98]
1000005ac:	ldp	x29, x30, [sp, #-0x8]
1000005b0:	add	sp, sp, #0x130
1000005b4:	ret
1000005b8:	bl	0xfe9d3160
1000005bc:	ldp	x0, x1, [sp, #0x98]
1000005c0:	ldp	x29, x30, [sp, #-0x8]
1000005c4:	add	sp, sp, #0x130
1000005c8:	ret
1000005cc:	stp	x0, x1, [sp, #0x8]
1000005d0:	stp	x2, x3, [sp, #0x18]
1000005d4:	stp	x4, x5, [sp, #0x28]
1000005d8:	stp	x6, x7, [sp, #0x38]
1000005dc:	stp	x8, x9, [sp, #0x48]
1000005e0:	str	x10, [sp, #0x58]
1000005e4:	mov	x3, x30
1000005e8:	bl	0xfea161f0
1000005ec:	ldp	x0, x1, [sp, #0x8]
1000005f0:	ldp	x2, x3, [sp, #0x18]
1000005f4:	ldp	x4, x5, [sp, #0x28]
1000005f8:	ldp	x6, x7, [sp, #0x38]
1000005fc:	ldp	x8, x9, [sp, #0x48]
100000600:	ldr	x10, [sp, #0x58]
100000604:	b	0x100000100
100000608:	udf	#0x0
10000060c:	udf	#0x0
