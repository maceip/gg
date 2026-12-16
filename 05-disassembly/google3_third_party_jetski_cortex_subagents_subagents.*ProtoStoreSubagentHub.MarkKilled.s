/tmp/jetski_disasm/google3_third_party_jetski_cortex_subagents_subagents.*ProtoStoreSubagentHub.MarkKilled.macho:
(__TEXT,__text) section
100000100:	ldr	x16, [x28, #0x10]
100000104:	sub	x17, sp, #0x30
100000108:	cmp	x17, x16
10000010c:	b.ls	0x100000370
100000110:	str	x30, [sp, #-0xb0]!
100000114:	stur	x29, [sp, #-0x8]
100000118:	sub	x29, sp, #0x8
10000011c:	stp	x1, x2, [sp, #0xc0]
100000120:	str	x3, [sp, #0xd0]
100000124:	str	x5, [sp, #0xe0]
100000128:	str	xzr, [sp, #0xa0]
10000012c:	strb	wzr, [sp, #0x4f]
100000130:	stp	xzr, xzr, [sp, #0x58]
100000134:	cbz	x4, 0x10000013c
100000138:	cbnz	x6, 0x100000160
10000013c:	orr	x0, xzr, #0x1
100000140:	adrp	x1, 8297 ; 0x102069000
100000144:	add	x1, x1, #0xe38
100000148:	mov	x2, #0x24
10000014c:	bl	0xff507f90
100000150:	stp	x0, x1, [sp, #0x58]
100000154:	ldur	x29, [sp, #-0x8]
100000158:	ldr	x30, [sp], #0xb0
10000015c:	ret
100000160:	ldrsb	x27, [x0]
100000164:	add	x7, x0, #0x10
100000168:	adrp	x27, 44625 ; 0x10ae51000
10000016c:	ldrb	w8, [x27, #0x78e]
100000170:	tbz	w8, #0x0, 0x10000018c
100000174:	orr	x8, xzr, #0x1
100000178:	mov	w27, wzr
100000180:	cmp	w27, wzr
100000184:	cset	x9, eq
100000188:	b	0x1000001a8
10000018c:	orr	x8, xzr, #0x1
100000190:	ldaxr	w27, [x7]
100000194:	cmp	w27, wzr
100000198:	b.ne	0x1000001a4
10000019c:	stlxr	w27, w8, [x7]
1000001a0:	cbnz	x27, 0x100000190
1000001a4:	cset	x9, eq
1000001a8:	str	x0, [sp, #0xb8]
1000001ac:	stp	x3, x4, [sp, #0xd0]
1000001b0:	stp	x1, x2, [sp, #0xc0]
1000001b4:	stp	x5, x6, [sp, #0xe0]
1000001b8:	tbnz	w9, #0x0, 0x1000001d4
1000001bc:	add	x0, x0, #0x10
1000001c0:	bl	0xfec3cc00
1000001c4:	ldp	x0, x1, [sp, #0xb8]
1000001c8:	ldp	x2, x3, [sp, #0xc8]
1000001cc:	ldp	x4, x5, [sp, #0xd8]
1000001d0:	ldr	x6, [sp, #0xe8]
1000001d4:	add	x7, x0, #0x10
1000001d8:	adrp	x8, 1 ; 0x100001000
1000001dc:	add	x8, x8, #0xa50
1000001e0:	stp	x8, x7, [sp, #0x90]
1000001e4:	add	x7, sp, #0x90
1000001e8:	str	x7, [sp, #0xa0]
1000001ec:	orr	x7, xzr, #0x1
1000001f0:	strb	w7, [sp, #0x4f]
1000001f4:	ldp	x7, x0, [x0]
1000001f8:	ldr	x7, [x7, #0x28]
1000001fc:	blr	x7
100000200:	cbnz	x1, 0x100000290
100000204:	cbz	x0, 0x100000210
100000208:	ldrsw	x8, [x0, #0x20]
10000020c:	b	0x100000214
100000210:	mov	x8, xzr
100000214:	cmp	w8, #0x2
100000218:	b.ne	0x100000240
10000021c:	stp	xzr, xzr, [sp, #0x58]
100000220:	strb	wzr, [sp, #0x4f]
100000224:	ldr	x26, [sp, #0xa0]
100000228:	ldr	x0, [x26]
10000022c:	blr	x0
100000230:	ldp	x0, x1, [sp, #0x58]
100000234:	ldur	x29, [sp, #-0x8]
100000238:	ldr	x30, [sp], #0xb0
10000023c:	ret
100000240:	orr	x8, xzr, #0x2
100000244:	str	w8, [x0, #0x20]
100000248:	ldr	x8, [sp, #0xb8]
10000024c:	ldp	x8, x9, [x8]
100000250:	ldr	x8, [x8, #0x38]
100000254:	ldp	x1, x2, [sp, #0xc0]
100000258:	ldp	x3, x4, [sp, #0xd0]
10000025c:	ldp	x5, x6, [sp, #0xe0]
100000260:	mov	x7, x0
100000264:	mov	x0, x9
100000268:	blr	x8
10000026c:	stp	x0, x1, [sp, #0x58]
100000270:	strb	wzr, [sp, #0x4f]
100000274:	ldr	x26, [sp, #0xa0]
100000278:	ldr	x8, [x26]
10000027c:	blr	x8
100000280:	ldp	x0, x1, [sp, #0x58]
100000284:	ldur	x29, [sp, #-0x8]
100000288:	ldr	x30, [sp], #0xb0
10000028c:	ret
100000290:	str	x2, [sp, #0x68]
100000294:	str	x1, [sp, #0x50]
100000298:	adrp	x27, 44553 ; 0x10ae09000
10000029c:	add	x27, x27, #0xf00
1000002a0:	ldp	x4, x3, [x27]
1000002a4:	mov	x0, x1
1000002a8:	mov	x1, x2
1000002ac:	mov	x2, x4
1000002b0:	bl	0xff4de640
1000002b4:	tbz	w0, #0x0, 0x1000002dc
1000002b8:	stp	xzr, xzr, [sp, #0x58]
1000002bc:	strb	wzr, [sp, #0x4f]
1000002c0:	ldr	x26, [sp, #0xa0]
1000002c4:	ldr	x0, [x26]
1000002c8:	blr	x0
1000002cc:	ldp	x0, x1, [sp, #0x58]
1000002d0:	ldur	x29, [sp, #-0x8]
1000002d4:	ldr	x30, [sp], #0xb0
1000002d8:	ret
1000002dc:	add	x2, sp, #0x70
1000002e0:	stp	xzr, xzr, [x2]
1000002e4:	stp	xzr, xzr, [x2, #0x10]
1000002e8:	ldp	x0, x1, [sp, #0xe0]
1000002ec:	bl	0xfec29670
1000002f0:	adrp	x2, 28575 ; 0x106f9f000
1000002f4:	add	x2, x2, #0xdc8
1000002f8:	stp	x2, x0, [sp, #0x70]
1000002fc:	ldp	x0, x1, [sp, #0xd0]
100000300:	bl	0xfec29670
100000304:	adrp	x2, 28575 ; 0x106f9f000
100000308:	add	x2, x2, #0xdc8
10000030c:	stp	x2, x0, [sp, #0x80]
100000310:	orr	x0, xzr, #0x1
100000314:	ldr	x1, [sp, #0x50]
100000318:	ldr	x2, [sp, #0x68]
10000031c:	adrp	x3, 8275 ; 0x102053000
100000320:	add	x3, x3, #0xe4d
100000324:	mov	x4, #0x21
100000328:	add	x5, sp, #0x70
10000032c:	orr	x6, xzr, #0x2
100000330:	mov	x7, x6
100000334:	bl	0xff5085a0
100000338:	stp	x0, x1, [sp, #0x58]
10000033c:	strb	wzr, [sp, #0x4f]
100000340:	ldr	x26, [sp, #0xa0]
100000344:	ldr	x2, [x26]
100000348:	blr	x2
10000034c:	ldp	x0, x1, [sp, #0x58]
100000350:	ldur	x29, [sp, #-0x8]
100000354:	ldr	x30, [sp], #0xb0
100000358:	ret
10000035c:	bl	0xfebef470
100000360:	ldp	x0, x1, [sp, #0x58]
100000364:	ldur	x29, [sp, #-0x8]
100000368:	ldr	x30, [sp], #0xb0
10000036c:	ret
100000370:	stp	x0, x1, [sp, #0x8]
100000374:	stp	x2, x3, [sp, #0x18]
100000378:	stp	x4, x5, [sp, #0x28]
10000037c:	str	x6, [sp, #0x38]
100000380:	mov	x3, x30
100000384:	bl	0xfec32500
100000388:	ldp	x0, x1, [sp, #0x8]
10000038c:	ldp	x2, x3, [sp, #0x18]
100000390:	ldp	x4, x5, [sp, #0x28]
100000394:	ldr	x6, [sp, #0x38]
100000398:	b	0x100000100
10000039c:	udf	#0x0
