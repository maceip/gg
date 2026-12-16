/tmp/jetski_disasm/google3_third_party_jetski_cortex_policyguardian_fastpath_fastpath.classifyShell.macho:
(__TEXT,__text) section
100000100:	ldr	x16, [x28, #0x10]
100000104:	sub	x17, sp, #0x70
100000108:	cmp	x17, x16
10000010c:	b.ls	0x1000003a4
100000110:	str	x30, [sp, #-0xf0]!
100000114:	stur	x29, [sp, #-0x8]
100000118:	sub	x29, sp, #0x8
10000011c:	str	x0, [sp, #0xf8]
100000120:	add	x6, sp, #0x98
100000124:	stp	xzr, xzr, [x6]
100000128:	stp	xzr, xzr, [x6, #0x10]
10000012c:	stp	xzr, xzr, [x6, #0x20]
100000130:	add	x6, sp, #0x68
100000134:	stp	xzr, xzr, [x6]
100000138:	stp	xzr, xzr, [x6, #0x10]
10000013c:	stp	xzr, xzr, [x6, #0x20]
100000140:	adrp	x2, 8641 ; 0x1021c1000
100000144:	add	x2, x2, #0x2f8
100000148:	orr	x3, xzr, #0x1
10000014c:	mov	x4, xzr
100000150:	mov	x5, #-0x1
100000154:	bl	0xfe697360
100000158:	mov	x2, xzr
10000015c:	mov	x3, xzr
100000160:	b	0x100000184
100000164:	ldr	x6, [sp, #0xd8]
100000168:	add	x6, x6, #0x10
10000016c:	ldr	x7, [sp, #0x60]
100000170:	sub	x7, x7, #0x1
100000174:	mov	x2, x1
100000178:	mov	x3, x0
10000017c:	mov	x0, x6
100000180:	mov	x1, x7
100000184:	cmp	x1, #0x0
100000188:	b.le	0x100000210
10000018c:	str	x1, [sp, #0x60]
100000190:	strb	w3, [sp, #0x3d]
100000194:	strb	w2, [sp, #0x3c]
100000198:	str	x0, [sp, #0xd8]
10000019c:	nop
1000001a0:	ldp	x4, x5, [x0]
1000001a4:	cbz	x5, 0x1000001c0
1000001a8:	sub	x6, x5, #0x1
1000001ac:	ldrsb	x7, [x4, x6]
1000001b0:	ubfx	x7, x7, #0, #8
1000001b4:	cmp	w7, #0xd
1000001b8:	b.ne	0x1000001c0
1000001bc:	mov	x5, x6
1000001c0:	mov	x0, x4
1000001c4:	mov	x1, x5
1000001c8:	bl	0xfe69a070
1000001cc:	cbz	x1, 0x1000001e4
1000001d0:	ldrsb	x6, [x0]
1000001d4:	ubfx	x6, x6, #0, #8
1000001d8:	nop
1000001dc:	cmp	w6, #0x23
1000001e0:	b.ne	0x1000001f0
1000001e4:	ldrb	w0, [sp, #0x3d]
1000001e8:	ldrb	w1, [sp, #0x3c]
1000001ec:	b	0x100000164
1000001f0:	bl	0xfffb8880
1000001f4:	tbz	w3, #0x0, 0x100000204
1000001f8:	ldrb	w2, [sp, #0x3d]
1000001fc:	ldrb	w3, [sp, #0x3c]
100000200:	b	0x1000002bc
100000204:	orr	x0, xzr, #0x1
100000208:	ldrb	w1, [sp, #0x3c]
10000020c:	b	0x100000164
100000210:	tbz	w2, #0x0, 0x10000026c
100000214:	tbnz	w3, #0x0, 0x10000024c
100000218:	ldr	x6, [sp, #0x78]
10000021c:	cbnz	x6, 0x10000022c
100000220:	orr	x6, xzr, #0x1
100000224:	str	x6, [sp, #0x68]
100000228:	b	0x100000234
10000022c:	orr	x6, xzr, #0x2
100000230:	str	x6, [sp, #0x68]
100000234:	ldp	x0, x1, [sp, #0x68]
100000238:	ldp	x2, x3, [sp, #0x78]
10000023c:	ldp	x4, x5, [sp, #0x88]
100000240:	ldur	x29, [sp, #-0x8]
100000244:	ldr	x30, [sp], #0xf0
100000248:	ret
10000024c:	str	xzr, [sp, #0x68]
100000250:	ldp	x1, x2, [sp, #0x70]
100000254:	ldp	x3, x4, [sp, #0x80]
100000258:	ldr	x5, [sp, #0x90]
10000025c:	mov	x0, xzr
100000260:	ldur	x29, [sp, #-0x8]
100000264:	ldr	x30, [sp], #0xf0
100000268:	ret
10000026c:	ldp	x0, x1, [sp, #0x98]
100000270:	add	x27, sp, #0x98
100000274:	ldp	q0, q1, [x27]
100000278:	ldur	q2, [sp, #0xb8]
10000027c:	ldp	x2, x3, [sp, #0xa8]
100000280:	ldp	x4, x5, [sp, #0xb8]
100000284:	add	x27, sp, #0x68
100000288:	stp	q0, q1, [x27]
10000028c:	stur	q2, [sp, #0x88]
100000290:	ldur	x29, [sp, #-0x8]
100000294:	ldr	x30, [sp], #0xf0
100000298:	ret
10000029c:	ldr	x6, [sp, #0xd0]
1000002a0:	add	x6, x6, #0x20
1000002a4:	ldr	x7, [sp, #0x58]
1000002a8:	sub	x7, x7, #0x1
1000002ac:	mov	x2, x0
1000002b0:	mov	x3, x1
1000002b4:	mov	x0, x6
1000002b8:	mov	x1, x7
1000002bc:	cmp	x1, #0x0
1000002c0:	b.le	0x100000398
1000002c4:	str	x1, [sp, #0x58]
1000002c8:	strb	w2, [sp, #0x3f]
1000002cc:	strb	w3, [sp, #0x3e]
1000002d0:	str	x0, [sp, #0xd0]
1000002d4:	ldp	x4, x1, [x0]
1000002d8:	ldr	x2, [x0, #0x10]
1000002dc:	ldrb	w3, [x0, #0x18]
1000002e0:	mov	x0, x4
1000002e4:	bl	0x100000f40
1000002e8:	tbnz	w5, #0x0, 0x1000002f8
1000002ec:	orr	x0, xzr, #0x1
1000002f0:	ldrb	w1, [sp, #0x3e]
1000002f4:	b	0x10000029c
1000002f8:	ldr	x5, [sp, #0x90]
1000002fc:	cbnz	x5, 0x100000304
100000300:	stp	x0, x1, [sp, #0x88]
100000304:	ldr	x5, [sp, #0x80]
100000308:	ldp	x0, x6, [sp, #0x70]
10000030c:	add	x1, x6, x3
100000310:	cmp	x5, x1
100000314:	b.hs	0x100000344
100000318:	str	x6, [sp, #0x50]
10000031c:	str	x2, [sp, #0xc8]
100000320:	str	x3, [sp, #0x40]
100000324:	mov	x2, x5
100000328:	adrp	x4, 29056 ; 0x107180000
10000032c:	add	x4, x4, #0x3e0
100000330:	bl	0xfe5f3de0
100000334:	ldr	x3, [sp, #0x40]
100000338:	ldr	x6, [sp, #0x50]
10000033c:	mov	x5, x2
100000340:	ldr	x2, [sp, #0xc8]
100000344:	stp	x1, x5, [sp, #0x48]
100000348:	str	x0, [sp, #0xe0]
10000034c:	sub	x7, x1, x6
100000350:	sub	x5, x6, x5
100000354:	add	x6, x6, x6, lsl #2
100000358:	and	x5, x6, x5, asr #63
10000035c:	add	x1, x0, x5, lsl #5
100000360:	adrp	x0, 29056 ; 0x107180000
100000364:	add	x0, x0, #0x3e0
100000368:	mov	x4, x3
10000036c:	mov	x3, x2
100000370:	mov	x2, x7
100000374:	bl	0xfe5ef410
100000378:	ldr	x5, [sp, #0xe0]
10000037c:	ldr	x6, [sp, #0x48]
100000380:	stp	x5, x6, [sp, #0x70]
100000384:	ldr	x5, [sp, #0x50]
100000388:	str	x5, [sp, #0x80]
10000038c:	ldrb	w0, [sp, #0x3f]
100000390:	orr	x1, xzr, #0x1
100000394:	b	0x10000029c
100000398:	mov	x0, x2
10000039c:	mov	x1, x3
1000003a0:	b	0x100000164
1000003a4:	stp	x0, x1, [sp, #0x8]
1000003a8:	mov	x3, x30
1000003ac:	bl	0xfe5f75b0
1000003b0:	ldp	x0, x1, [sp, #0x8]
1000003b4:	b	0x100000100
1000003b8:	udf	#0x0
1000003bc:	udf	#0x0
