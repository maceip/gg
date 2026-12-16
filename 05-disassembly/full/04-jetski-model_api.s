
# ====== 0x101960e60  google3/third_party/jetski/modelapiinterface/modelapiinterface.isNilClient ======
101960e60:	ldr	x16, [x28, #0x10]
101960e64:	cmp	sp, x16
101960e68:	b.ls	0x101960f94
101960e6c:	str	x30, [sp, #-0x40]!
101960e70:	stur	x29, [sp, #-0x8]
101960e74:	sub	x29, sp, #0x8
101960e78:	stp	x0, x1, [sp, #0x48]
101960e7c:	cbz	x0, 0x101960f44
101960e80:	ldr	x3, [x0, #0x8]
101960e84:	cbz	x3, 0x101960eb4
101960e88:	cbz	x3, 0x101960ea8
101960e8c:	ldrb	w4, [x3, #0x17]
101960e90:	ldrb	w3, [x3, #0x14]
101960e94:	nop
101960e98:	tst	w3, #0x20
101960e9c:	cset	x3, eq
101960ea0:	orr	x3, x4, x3, lsl #7
101960ea4:	b	0x101960ebc
101960ea8:	mov	x3, xzr
101960eac:	mov	x1, xzr
101960eb0:	b	0x101960ebc
101960eb4:	mov	x3, xzr
101960eb8:	mov	x1, xzr
101960ebc:	and	x4, x3, #0x1f
101960ec0:	sub	x5, x4, #0x12
101960ec4:	nop
101960ec8:	nop
101960ecc:	cmp	x5, #0x5
101960ed0:	b.hi	0x101960f34
101960ed4:	str	x4, [sp, #0x30]
101960ed8:	cmp	x4, #0x14
101960edc:	b.hi	0x101960ef4
101960ee0:	cmp	x4, #0x13
101960ee4:	b.ls	0x101960efc
101960ee8:	cmp	x4, #0x14
101960eec:	b.eq	0x101960f18
101960ef0:	b	0x101960f54
101960ef4:	cmp	x4, #0x16
101960ef8:	b.hi	0x101960f10
101960efc:	tbz	w3, #0x7, 0x101960f04
101960f00:	ldr	x1, [x1]
101960f04:	cmp	x1, #0x0
101960f08:	cset	x1, ne
101960f0c:	b	0x101960f24
101960f10:	cmp	x4, #0x17
101960f14:	b.ne	0x101960f54
101960f18:	ldr	x2, [x1]
101960f1c:	cmp	x2, #0x0
101960f20:	cset	x1, ne
101960f24:	eor	x0, x1, #0x1
101960f28:	ldur	x29, [sp, #-0x8]
101960f2c:	ldr	x30, [sp], #0x40
101960f30:	ret
101960f34:	mov	x0, xzr
101960f38:	ldur	x29, [sp, #-0x8]
101960f3c:	ldr	x30, [sp], #0x40
101960f40:	ret
101960f44:	orr	x0, xzr, #0x1
101960f48:	ldur	x29, [sp, #-0x8]
101960f4c:	ldr	x30, [sp], #0x40
101960f50:	ret
101960f54:	orr	x0, xzr, #0x18
101960f58:	adrp	x1, 28242 ; 0x1087b2000
101960f5c:	add	x1, x1, #0xbf0
101960f60:	orr	x2, xzr, #0x1
101960f64:	bl	0x100022040
101960f68:	adrp	x3, 6812 ; 0x1033fc000
101960f6c:	add	x3, x3, #0xe4a
101960f70:	mov	x4, #0x13
101960f74:	stp	x3, x4, [x0]
101960f78:	ldr	x3, [sp, #0x30]
101960f7c:	str	x3, [x0, #0x10]
101960f80:	mov	x1, x0
101960f84:	adrp	x0, 25867 ; 0x107e6b000
101960f88:	add	x0, x0, #0x800
101960f8c:	bl	0x100089790
101960f90:	nop
101960f94:	stp	x0, x1, [sp, #0x8]
101960f98:	mov	x3, x30
101960f9c:	bl	0x10008fe50
101960fa0:	ldp	x0, x1, [sp, #0x8]
101960fa4:	b	0x101960e60
101960fa8:	udf	#0x0
101960fac:	udf	#0x0

# ====== 0x101960fb0  google3/third_party/jetski/modelapiinterface/modelapiinterface.GetModelInfos ======
101960fb0:	ldr	x16, [x28, #0x10]
101960fb4:	cmp	sp, x16
101960fb8:	b.ls	0x101961020
101960fbc:	str	x30, [sp, #-0x30]!
101960fc0:	stur	x29, [sp, #-0x8]
101960fc4:	sub	x29, sp, #0x8
101960fc8:	stp	x2, x3, [sp, #0x48]
101960fcc:	stp	x0, x1, [sp, #0x38]
101960fd0:	adrp	x0, 23885 ; 0x1076ad000
101960fd4:	add	x0, x0, #0x60
101960fd8:	mov	x1, x2
101960fdc:	mov	x2, x3
101960fe0:	bl	0x1019627d0
101960fe4:	tbz	w2, #0x0, 0x101961004
101960fe8:	ldr	x3, [x0, #0x18]
101960fec:	mov	x0, x1
101960ff0:	ldp	x1, x2, [sp, #0x38]
101960ff4:	blr	x3
101960ff8:	ldur	x29, [sp, #-0x8]
101960ffc:	ldr	x30, [sp], #0x30
101961000:	ret
101961004:	adrp	x27, 43006 ; 0x10c15f000
101961008:	add	x27, x27, #0x890
10196100c:	ldp	x1, x2, [x27]
101961010:	mov	x0, xzr
101961014:	ldur	x29, [sp, #-0x8]
101961018:	ldr	x30, [sp], #0x30
10196101c:	ret
101961020:	stp	x0, x1, [sp, #0x8]
101961024:	stp	x2, x3, [sp, #0x18]
101961028:	mov	x3, x30
10196102c:	bl	0x10008fe50
101961030:	ldp	x0, x1, [sp, #0x8]
101961034:	ldp	x2, x3, [sp, #0x18]
101961038:	b	0x101960fb0
10196103c:	udf	#0x0

# ====== 0x101961040  google3/third_party/jetski/modelapiinterface/modelapiinterface.GetCascadeModelConfigData ======
101961040:	ldr	x16, [x28, #0x10]
101961044:	cmp	sp, x16
101961048:	b.ls	0x1019610b0
10196104c:	str	x30, [sp, #-0x30]!
101961050:	stur	x29, [sp, #-0x8]
101961054:	sub	x29, sp, #0x8
101961058:	stp	x2, x3, [sp, #0x48]
10196105c:	stp	x0, x1, [sp, #0x38]
101961060:	adrp	x0, 23884 ; 0x1076ad000
101961064:	add	x0, x0, #0x58
101961068:	mov	x1, x2
10196106c:	mov	x2, x3
101961070:	bl	0x101962540
101961074:	tbz	w2, #0x0, 0x101961094
101961078:	ldr	x3, [x0, #0x18]
10196107c:	mov	x0, x1
101961080:	ldp	x1, x2, [sp, #0x38]
101961084:	blr	x3
101961088:	ldur	x29, [sp, #-0x8]
10196108c:	ldr	x30, [sp], #0x30
101961090:	ret
101961094:	adrp	x27, 43006 ; 0x10c15f000
101961098:	add	x27, x27, #0x8a0
10196109c:	ldp	x1, x2, [x27]
1019610a0:	mov	x0, xzr
1019610a4:	ldur	x29, [sp, #-0x8]
1019610a8:	ldr	x30, [sp], #0x30
1019610ac:	ret
1019610b0:	stp	x0, x1, [sp, #0x8]
1019610b4:	stp	x2, x3, [sp, #0x18]
1019610b8:	mov	x3, x30
1019610bc:	bl	0x10008fe50
1019610c0:	ldp	x0, x1, [sp, #0x8]
1019610c4:	ldp	x2, x3, [sp, #0x18]
1019610c8:	b	0x101961040
1019610cc:	udf	#0x0

# ====== 0x1019610d0  google3/third_party/jetski/modelapiinterface/modelapiinterface.GetDeprecatedModelReroute ======
1019610d0:	ldr	x16, [x28, #0x10]
1019610d4:	cmp	sp, x16
1019610d8:	b.ls	0x101961144
1019610dc:	str	x30, [sp, #-0x30]!
1019610e0:	stur	x29, [sp, #-0x8]
1019610e4:	sub	x29, sp, #0x8
1019610e8:	stp	x2, x3, [sp, #0x48]
1019610ec:	str	w4, [sp, #0x58]
1019610f0:	stp	x0, x1, [sp, #0x38]
1019610f4:	adrp	x0, 23884 ; 0x1076ad000
1019610f8:	add	x0, x0, #0x50
1019610fc:	mov	x1, x2
101961100:	mov	x2, x3
101961104:	bl	0x1019622b0
101961108:	tbz	w2, #0x0, 0x10196112c
10196110c:	ldr	x4, [x0, #0x18]
101961110:	mov	x0, x1
101961114:	ldp	x1, x2, [sp, #0x38]
101961118:	ldrsw	x3, [sp, #0x58]
10196111c:	blr	x4
101961120:	ldur	x29, [sp, #-0x8]
101961124:	ldr	x30, [sp], #0x30
101961128:	ret
10196112c:	ldrsw	x0, [sp, #0x58]
101961130:	mov	x1, xzr
101961134:	mov	x2, xzr
101961138:	ldur	x29, [sp, #-0x8]
10196113c:	ldr	x30, [sp], #0x30
101961140:	ret
101961144:	stp	x0, x1, [sp, #0x8]
101961148:	stp	x2, x3, [sp, #0x18]
10196114c:	str	w4, [sp, #0x28]
101961150:	mov	x3, x30
101961154:	bl	0x10008fe50
101961158:	ldp	x0, x1, [sp, #0x8]
10196115c:	ldp	x2, x3, [sp, #0x18]
101961160:	ldrsw	x4, [sp, #0x28]
101961164:	b	0x1019610d0
101961168:	udf	#0x0
10196116c:	udf	#0x0

# ====== 0x101961170  google3/third_party/jetski/modelapiinterface/modelapiinterface.GetCommitMessageModelEnum ======
101961170:	ldr	x16, [x28, #0x10]
101961174:	cmp	sp, x16
101961178:	b.ls	0x1019611dc
10196117c:	str	x30, [sp, #-0x30]!
101961180:	stur	x29, [sp, #-0x8]
101961184:	sub	x29, sp, #0x8
101961188:	stp	x2, x3, [sp, #0x48]
10196118c:	stp	x0, x1, [sp, #0x38]
101961190:	adrp	x0, 23884 ; 0x1076ad000
101961194:	add	x0, x0, #0x48
101961198:	mov	x1, x2
10196119c:	mov	x2, x3
1019611a0:	bl	0x101962020
1019611a4:	tbz	w2, #0x0, 0x1019611c4
1019611a8:	ldr	x3, [x0, #0x18]
1019611ac:	mov	x0, x1
1019611b0:	ldp	x1, x2, [sp, #0x38]
1019611b4:	blr	x3
1019611b8:	ldur	x29, [sp, #-0x8]
1019611bc:	ldr	x30, [sp], #0x30
1019611c0:	ret
1019611c4:	mov	x0, xzr
1019611c8:	mov	x1, xzr
1019611cc:	mov	x2, xzr
1019611d0:	ldur	x29, [sp, #-0x8]
1019611d4:	ldr	x30, [sp], #0x30
1019611d8:	ret
1019611dc:	stp	x0, x1, [sp, #0x8]
1019611e0:	stp	x2, x3, [sp, #0x18]
1019611e4:	mov	x3, x30
1019611e8:	bl	0x10008fe50
1019611ec:	ldp	x0, x1, [sp, #0x8]
1019611f0:	ldp	x2, x3, [sp, #0x18]
1019611f4:	b	0x101961170
1019611f8:	udf	#0x0
1019611fc:	udf	#0x0

# ====== 0x101961200  google3/third_party/jetski/modelapiinterface/modelapiinterface.GetVideoSummarization ======
101961200:	ldr	x16, [x28, #0x10]
101961204:	cmp	sp, x16
101961208:	b.ls	0x101961278
10196120c:	str	x30, [sp, #-0x30]!
101961210:	stur	x29, [sp, #-0x8]
101961214:	sub	x29, sp, #0x8
101961218:	stp	x2, x3, [sp, #0x48]
10196121c:	str	x4, [sp, #0x58]
101961220:	stp	x0, x1, [sp, #0x38]
101961224:	adrp	x0, 23884 ; 0x1076ad000
101961228:	add	x0, x0, #0x40
10196122c:	mov	x1, x2
101961230:	mov	x2, x3
101961234:	bl	0x101961d90
101961238:	tbz	w2, #0x0, 0x10196125c
10196123c:	ldr	x4, [x0, #0x18]
101961240:	mov	x0, x1
101961244:	ldp	x1, x2, [sp, #0x38]
101961248:	ldr	x3, [sp, #0x58]
10196124c:	blr	x4
101961250:	ldur	x29, [sp, #-0x8]
101961254:	ldr	x30, [sp], #0x30
101961258:	ret
10196125c:	adrp	x27, 43006 ; 0x10c15f000
101961260:	add	x27, x27, #0x8b0
101961264:	ldp	x1, x2, [x27]
101961268:	mov	x0, xzr
10196126c:	ldur	x29, [sp, #-0x8]
101961270:	ldr	x30, [sp], #0x30
101961274:	ret
101961278:	stp	x0, x1, [sp, #0x8]
10196127c:	stp	x2, x3, [sp, #0x18]
101961280:	str	x4, [sp, #0x28]
101961284:	mov	x3, x30
101961288:	bl	0x10008fe50
10196128c:	ldp	x0, x1, [sp, #0x8]
101961290:	ldp	x2, x3, [sp, #0x18]
101961294:	ldr	x4, [sp, #0x28]
101961298:	b	0x101961200
10196129c:	udf	#0x0

# ====== 0x1019612a0  google3/third_party/jetski/modelapiinterface/modelapiinterface.GetChatMessage ======
1019612a0:	ldr	x16, [x28, #0x10]
1019612a4:	cmp	sp, x16
1019612a8:	b.ls	0x10196131c
1019612ac:	str	x30, [sp, #-0x30]!
1019612b0:	stur	x29, [sp, #-0x8]
1019612b4:	sub	x29, sp, #0x8
1019612b8:	stp	x2, x3, [sp, #0x48]
1019612bc:	str	x4, [sp, #0x58]
1019612c0:	stp	x0, x1, [sp, #0x38]
1019612c4:	adrp	x0, 23884 ; 0x1076ad000
1019612c8:	add	x0, x0, #0x38
1019612cc:	mov	x1, x2
1019612d0:	mov	x2, x3
1019612d4:	bl	0x101961b00
1019612d8:	tbz	w2, #0x0, 0x1019612fc
1019612dc:	ldr	x4, [x0, #0x18]
1019612e0:	mov	x0, x1
1019612e4:	ldp	x1, x2, [sp, #0x38]
1019612e8:	ldr	x3, [sp, #0x58]
1019612ec:	blr	x4
1019612f0:	ldur	x29, [sp, #-0x8]
1019612f4:	ldr	x30, [sp], #0x30
1019612f8:	ret
1019612fc:	adrp	x27, 43006 ; 0x10c15f000
101961300:	add	x27, x27, #0x8c0
101961304:	ldp	x2, x3, [x27]
101961308:	mov	x0, xzr
10196130c:	mov	x1, xzr
101961310:	ldur	x29, [sp, #-0x8]
101961314:	ldr	x30, [sp], #0x30
101961318:	ret
10196131c:	stp	x0, x1, [sp, #0x8]
101961320:	stp	x2, x3, [sp, #0x18]
101961324:	str	x4, [sp, #0x28]
101961328:	mov	x3, x30
10196132c:	bl	0x10008fe50
101961330:	ldp	x0, x1, [sp, #0x8]
101961334:	ldp	x2, x3, [sp, #0x18]
101961338:	ldr	x4, [sp, #0x28]
10196133c:	b	0x1019612a0

# ====== 0x101961340  google3/third_party/jetski/modelapiinterface/modelapiinterface.GenerateNonStreaming ======
101961340:	ldr	x16, [x28, #0x10]
101961344:	sub	x17, sp, #0x60
101961348:	cmp	x17, x16
10196134c:	b.ls	0x101961574
101961350:	str	x30, [sp, #-0xe0]!
101961354:	stur	x29, [sp, #-0x8]
101961358:	sub	x29, sp, #0x8
10196135c:	stp	x0, x1, [sp, #0xe8]
101961360:	stp	x2, x3, [sp, #0xf8]
101961364:	str	xzr, [sp, #0xd0]
101961368:	str	x5, [sp, #0x110]
10196136c:	strb	wzr, [sp, #0x3f]
101961370:	stp	xzr, xzr, [sp, #0x70]
101961374:	stp	xzr, xzr, [sp, #0x60]
101961378:	ldr	x5, [x2, #0x20]
10196137c:	mov	x2, x1
101961380:	mov	x1, x0
101961384:	mov	x0, x3
101961388:	mov	x3, x4
10196138c:	blr	x5
101961390:	cbnz	x2, 0x1019613d4
101961394:	str	x1, [sp, #0x80]
101961398:	str	x0, [sp, #0x40]
10196139c:	ldrsb	x27, [x0]
1019613a0:	adrp	x2, 0 ; 0x101961000
1019613a4:	add	x2, x2, #0x5a0
1019613a8:	stp	x2, x0, [sp, #0xb8]
1019613ac:	str	x1, [sp, #0xc8]
1019613b0:	add	x2, sp, #0xb8
1019613b4:	str	x2, [sp, #0xd0]
1019613b8:	orr	x2, xzr, #0x1
1019613bc:	strb	w2, [sp, #0x3f]
1019613c0:	str	xzr, [sp, #0x90]
1019613c4:	str	xzr, [sp, #0x98]
1019613c8:	str	xzr, [sp, #0xa0]
1019613cc:	str	xzr, [sp, #0xa8]
1019613d0:	b	0x1019613f0
1019613d4:	stp	xzr, xzr, [sp, #0x70]
1019613d8:	stp	x2, x3, [sp, #0x60]
1019613dc:	ldp	x0, x1, [sp, #0x70]
1019613e0:	ldur	x29, [sp, #-0x8]
1019613e4:	ldr	x30, [sp], #0xe0
1019613e8:	ret
1019613ec:	ldr	x0, [sp, #0x40]
1019613f0:	ldr	x1, [x0, #0x30]
1019613f4:	ldr	x0, [sp, #0x80]
1019613f8:	blr	x1
1019613fc:	tbz	w0, #0x0, 0x1019614b8
101961400:	ldr	x1, [sp, #0x40]
101961404:	ldr	x1, [x1, #0x28]
101961408:	ldr	x0, [sp, #0x80]
10196140c:	blr	x1
101961410:	cbz	x0, 0x1019613ec
101961414:	ldp	x1, x3, [x0, #0x20]
101961418:	nop
10196141c:	ldr	x5, [sp, #0x90]
101961420:	cbz	x5, 0x101961434
101961424:	add	x6, sp, #0x90
101961428:	cmp	x5, x6
10196142c:	b.eq	0x10196143c
101961430:	b	0x101961544
101961434:	add	x5, sp, #0x90
101961438:	str	x5, [sp, #0x90]
10196143c:	ldr	x2, [sp, #0xa8]
101961440:	ldp	x0, x5, [sp, #0x98]
101961444:	add	x6, x5, x3
101961448:	cmp	x2, x6
10196144c:	b.hs	0x10196147c
101961450:	str	x1, [sp, #0x88]
101961454:	str	x3, [sp, #0x48]
101961458:	str	x5, [sp, #0x58]
10196145c:	mov	x1, x6
101961460:	adrp	x4, 27291 ; 0x1083fc000
101961464:	add	x4, x4, #0xe48
101961468:	bl	0x10008c680
10196146c:	ldr	x3, [sp, #0x48]
101961470:	ldr	x5, [sp, #0x58]
101961474:	mov	x6, x1
101961478:	ldr	x1, [sp, #0x88]
10196147c:	stp	x6, x2, [sp, #0x50]
101961480:	str	x0, [sp, #0xb0]
101961484:	add	x0, x0, x5
101961488:	mov	x2, x3
10196148c:	bl	0x1000922c0
101961490:	ldr	x3, [sp, #0x58]
101961494:	str	x3, [sp, #0xa8]
101961498:	ldr	x3, [sp, #0xb0]
10196149c:	ldr	x4, [sp, #0x50]
1019614a0:	stp	x3, x4, [sp, #0x98]
1019614a4:	ldr	x3, [sp, #0x110]
1019614a8:	cmp	x3, #0x0
1019614ac:	b.le	0x1019613ec
1019614b0:	cmp	x3, x4
1019614b4:	b.ge	0x1019613ec
1019614b8:	ldr	x1, [sp, #0x40]
1019614bc:	ldr	x1, [x1, #0x20]
1019614c0:	ldr	x0, [sp, #0x80]
1019614c4:	blr	x1
1019614c8:	cbnz	x0, 0x10196150c
1019614cc:	ldp	x0, x1, [sp, #0x98]
1019614d0:	mov	x2, x0
1019614d4:	neg	x0, x0
1019614d8:	cmp	x1, x0
1019614dc:	b.hi	0x101961538
1019614e0:	stp	x2, x1, [sp, #0x70]
1019614e4:	stp	xzr, xzr, [sp, #0x60]
1019614e8:	strb	wzr, [sp, #0x3f]
1019614ec:	ldr	x26, [sp, #0xd0]
1019614f0:	ldr	x0, [x26]
1019614f4:	blr	x0
1019614f8:	ldp	x2, x3, [sp, #0x60]
1019614fc:	ldp	x0, x1, [sp, #0x70]
101961500:	ldur	x29, [sp, #-0x8]
101961504:	ldr	x30, [sp], #0xe0
101961508:	ret
10196150c:	stp	xzr, xzr, [sp, #0x70]
101961510:	stp	x0, x1, [sp, #0x60]
101961514:	strb	wzr, [sp, #0x3f]
101961518:	ldr	x26, [sp, #0xd0]
10196151c:	ldr	x0, [x26]
101961520:	blr	x0
101961524:	ldp	x2, x3, [sp, #0x60]
101961528:	ldp	x0, x1, [sp, #0x70]
10196152c:	ldur	x29, [sp, #-0x8]
101961530:	ldr	x30, [sp], #0xe0
101961534:	ret
101961538:	cbz	x2, 0x101961540
10196153c:	bl	0x10007d670
101961540:	bl	0x10007d6b0
101961544:	adrp	x0, 27291 ; 0x1083fc000
101961548:	add	x0, x0, #0xdc8
10196154c:	adrp	x1, 23884 ; 0x1076ad000
101961550:	add	x1, x1, #0x710
101961554:	bl	0x100089790
101961558:	nop
10196155c:	bl	0x10004cdc0
101961560:	ldp	x0, x1, [sp, #0x70]
101961564:	ldp	x2, x3, [sp, #0x60]
101961568:	ldur	x29, [sp, #-0x8]
10196156c:	ldr	x30, [sp], #0xe0
101961570:	ret
101961574:	stp	x0, x1, [sp, #0x8]
101961578:	stp	x2, x3, [sp, #0x18]
10196157c:	stp	x4, x5, [sp, #0x28]
101961580:	mov	x3, x30
101961584:	bl	0x10008fe50
101961588:	ldp	x0, x1, [sp, #0x8]
10196158c:	ldp	x2, x3, [sp, #0x18]
101961590:	ldp	x4, x5, [sp, #0x28]
101961594:	b	0x101961340
101961598:	udf	#0x0
10196159c:	udf	#0x0

# ====== 0x1019615a0  google3/third_party/jetski/modelapiinterface/modelapiinterface.GenerateNonStreaming.deferwrap1 ======
1019615a0:	ldr	x16, [x28, #0x10]
1019615a4:	cmp	sp, x16
1019615a8:	b.ls	0x1019615d0
1019615ac:	str	x30, [sp, #-0x20]!
1019615b0:	stur	x29, [sp, #-0x8]
1019615b4:	sub	x29, sp, #0x8
1019615b8:	ldp	x1, x0, [x26, #0x8]
1019615bc:	ldr	x1, [x1, #0x18]
1019615c0:	blr	x1
1019615c4:	ldur	x29, [sp, #-0x8]
1019615c8:	ldr	x30, [sp], #0x20
1019615cc:	ret
1019615d0:	mov	x3, x30
1019615d4:	bl	0x10008fdd0
1019615d8:	b	0x1019615a0
1019615dc:	udf	#0x0

# ====== 0x1019615e0  google3/third_party/jetski/modelapiinterface/modelapiinterface.unwrapAs[go.shape.interface { GetWebSearchResults(context.Context ======
1019615e0:	ldr	x16, [x28, #0x10]
1019615e4:	sub	x17, sp, #0x1d0
1019615e8:	cmp	x17, x16
1019615ec:	b.ls	0x10196184c
1019615f0:	sub	x20, sp, #0x250
1019615f4:	stp	x29, x30, [x20, #-0x8]
1019615f8:	mov	sp, x20
1019615fc:	sub	x29, sp, #0x8
101961600:	str	x1, [sp, #0x260]
101961604:	str	x2, [sp, #0x268]
101961608:	str	x0, [sp, #0x258]
10196160c:	add	x3, sp, #0x40
101961610:	orr	x4, xzr, #0x8
101961614:	stp	xzr, xzr, [x3], #0x10
101961618:	stp	xzr, xzr, [x3], #0x10
10196161c:	stp	xzr, xzr, [x3], #0x10
101961620:	stp	xzr, xzr, [x3], #0x10
101961624:	sub	x4, x4, #0x1
101961628:	cbnz	x4, 0x101961614
10196162c:	mov	x3, xzr
101961630:	b	0x101961650
101961634:	ldr	x1, [x0, #0x18]
101961638:	ldr	x0, [sp, #0x240]
10196163c:	blr	x1
101961640:	ldr	x2, [sp, #0x30]
101961644:	add	x3, x2, #0x1
101961648:	mov	x2, x1
10196164c:	mov	x1, x0
101961650:	cmp	x3, #0x20
101961654:	b.ge	0x10196173c
101961658:	stp	x3, x1, [sp, #0x30]
10196165c:	str	x2, [sp, #0x240]
101961660:	mov	x0, x1
101961664:	mov	x1, x2
101961668:	bl	0x101960e60
10196166c:	tbnz	w0, #0x0, 0x10196173c
101961670:	ldr	x0, [sp, #0x38]
101961674:	cbz	x0, 0x101961680
101961678:	ldr	x1, [x0, #0x8]
10196167c:	b	0x101961684
101961680:	mov	x1, x0
101961684:	cbz	x1, 0x1019616bc
101961688:	cbz	x1, 0x1019616ac
10196168c:	ldrb	w3, [x1, #0x17]
101961690:	ldrb	w4, [x1, #0x14]
101961694:	nop
101961698:	tst	w4, #0x20
10196169c:	cset	x4, eq
1019616a0:	orr	x2, x3, x4, lsl #7
1019616a4:	ldr	x3, [sp, #0x240]
1019616a8:	b	0x1019616c8
1019616ac:	mov	x2, xzr
1019616b0:	mov	x1, xzr
1019616b4:	mov	x3, xzr
1019616b8:	b	0x1019616c8
1019616bc:	mov	x2, xzr
1019616c0:	mov	x1, xzr
1019616c4:	mov	x3, xzr
1019616c8:	mov	x0, x1
1019616cc:	mov	x1, x3
1019616d0:	bl	0x1000e1020
1019616d4:	tbz	w0, #0x0, 0x1019616e4
1019616d8:	mov	x3, xzr
1019616dc:	ldp	x4, x0, [sp, #0x30]
1019616e0:	b	0x1019617c0
1019616e4:	ldr	x0, [sp, #0x38]
1019616e8:	cbz	x0, 0x1019616f4
1019616ec:	ldr	x1, [x0, #0x8]
1019616f0:	b	0x1019616f8
1019616f4:	mov	x1, x0
1019616f8:	cbz	x1, 0x101961710
1019616fc:	ldr	x2, [sp, #0x258]
101961700:	ldr	x0, [x2]
101961704:	bl	0x10001dbd0
101961708:	mov	x1, x0
10196170c:	ldr	x0, [sp, #0x38]
101961710:	cbnz	x1, 0x101961754
101961714:	cbz	x0, 0x101961734
101961718:	ldr	x1, [x0, #0x8]
10196171c:	adrp	x3, 43032 ; 0x10c179000
101961720:	add	x3, x3, #0x210
101961724:	ldar	x4, [x3]
101961728:	ldr	x5, [x4]
10196172c:	ldr	w6, [x0, #0x10]
101961730:	b	0x101961784
101961734:	cbnz	x0, 0x101961634
101961738:	b	0x10196176c
10196173c:	mov	x0, xzr
101961740:	mov	x1, xzr
101961744:	mov	x2, xzr
101961748:	ldp	x29, x30, [sp, #-0x8]
10196174c:	add	sp, sp, #0x250
101961750:	ret
101961754:	mov	x0, x1
101961758:	ldr	x1, [sp, #0x240]
10196175c:	orr	x2, xzr, #0x1
101961760:	ldp	x29, x30, [sp, #-0x8]
101961764:	add	sp, sp, #0x250
101961768:	ret
10196176c:	mov	x0, xzr
101961770:	mov	x1, xzr
101961774:	mov	x2, xzr
101961778:	ldp	x29, x30, [sp, #-0x8]
10196177c:	add	sp, sp, #0x250
101961780:	ret
101961784:	and	x7, x6, x5
101961788:	lsl	x7, x7, #4
10196178c:	add	x7, x7, #0x8
101961790:	ldr	x8, [x4, x7]
101961794:	add	x7, x4, x7
101961798:	cmp	x8, x1
10196179c:	b.eq	0x1019617b4
1019617a0:	add	x6, x6, #0x1
1019617a4:	cbnz	x8, 0x101961784
1019617a8:	mov	x0, x3
1019617ac:	bl	0x10001dc30
1019617b0:	b	0x101961734
1019617b4:	ldr	x0, [x7, #0x8]
1019617b8:	b	0x101961734
1019617bc:	add	x3, x3, #0x1
1019617c0:	cmp	x3, x4
1019617c4:	b.ge	0x101961828
1019617c8:	cbz	x0, 0x1019617d4
1019617cc:	ldr	x1, [x0, #0x8]
1019617d0:	b	0x1019617d8
1019617d4:	mov	x1, x0
1019617d8:	add	x5, sp, #0x40
1019617dc:	add	x6, x5, x3, lsl #4
1019617e0:	ldp	x6, x2, [x6]
1019617e4:	cmp	x1, x6
1019617e8:	b.ne	0x1019617bc
1019617ec:	str	x3, [sp, #0x28]
1019617f0:	mov	x0, x1
1019617f4:	ldr	x1, [sp, #0x240]
1019617f8:	bl	0x1000140d0
1019617fc:	tbnz	w0, #0x0, 0x101961810
101961800:	ldr	x0, [sp, #0x38]
101961804:	ldp	x3, x4, [sp, #0x28]
101961808:	add	x5, sp, #0x40
10196180c:	b	0x1019617bc
101961810:	mov	x0, xzr
101961814:	mov	x1, xzr
101961818:	mov	x2, xzr
10196181c:	ldp	x29, x30, [sp, #-0x8]
101961820:	add	sp, sp, #0x250
101961824:	ret
101961828:	cbz	x0, 0x101961834
10196182c:	ldr	x1, [x0, #0x8]
101961830:	b	0x101961838
101961834:	mov	x1, x0
101961838:	add	x3, sp, #0x40
10196183c:	add	x3, x3, x4, lsl #4
101961840:	ldr	x5, [sp, #0x240]
101961844:	stp	x1, x5, [x3]
101961848:	b	0x1019616e4
10196184c:	stp	x0, x1, [sp, #0x8]
101961850:	str	x2, [sp, #0x18]
101961854:	mov	x3, x30
101961858:	bl	0x10008fe50
10196185c:	ldp	x0, x1, [sp, #0x8]
101961860:	ldr	x2, [sp, #0x18]
101961864:	b	0x1019615e0
101961868:	udf	#0x0
10196186c:	udf	#0x0

# ====== 0x101961870  google3/third_party/jetski/modelapiinterface/modelapiinterface.unwrapAs[go.shape.interface { GetImageGeneration(context.Context ======
101961870:	ldr	x16, [x28, #0x10]
101961874:	sub	x17, sp, #0x1d0
101961878:	cmp	x17, x16
10196187c:	b.ls	0x101961adc
101961880:	sub	x20, sp, #0x250
101961884:	stp	x29, x30, [x20, #-0x8]
101961888:	mov	sp, x20
10196188c:	sub	x29, sp, #0x8
101961890:	str	x1, [sp, #0x260]
101961894:	str	x2, [sp, #0x268]
101961898:	str	x0, [sp, #0x258]
10196189c:	add	x3, sp, #0x40
1019618a0:	orr	x4, xzr, #0x8
1019618a4:	stp	xzr, xzr, [x3], #0x10
1019618a8:	stp	xzr, xzr, [x3], #0x10
1019618ac:	stp	xzr, xzr, [x3], #0x10
1019618b0:	stp	xzr, xzr, [x3], #0x10
1019618b4:	sub	x4, x4, #0x1
1019618b8:	cbnz	x4, 0x1019618a4
1019618bc:	mov	x3, xzr
1019618c0:	b	0x1019618e0
1019618c4:	ldr	x1, [x0, #0x18]
1019618c8:	ldr	x0, [sp, #0x240]
1019618cc:	blr	x1
1019618d0:	ldr	x2, [sp, #0x30]
1019618d4:	add	x3, x2, #0x1
1019618d8:	mov	x2, x1
1019618dc:	mov	x1, x0
1019618e0:	cmp	x3, #0x20
1019618e4:	b.ge	0x1019619cc
1019618e8:	stp	x3, x1, [sp, #0x30]
1019618ec:	str	x2, [sp, #0x240]
1019618f0:	mov	x0, x1
1019618f4:	mov	x1, x2
1019618f8:	bl	0x101960e60
1019618fc:	tbnz	w0, #0x0, 0x1019619cc
101961900:	ldr	x0, [sp, #0x38]
101961904:	cbz	x0, 0x101961910
101961908:	ldr	x1, [x0, #0x8]
10196190c:	b	0x101961914
101961910:	mov	x1, x0
101961914:	cbz	x1, 0x10196194c
101961918:	cbz	x1, 0x10196193c
10196191c:	ldrb	w3, [x1, #0x17]
101961920:	ldrb	w4, [x1, #0x14]
101961924:	nop
101961928:	tst	w4, #0x20
10196192c:	cset	x4, eq
101961930:	orr	x2, x3, x4, lsl #7
101961934:	ldr	x3, [sp, #0x240]
101961938:	b	0x101961958
10196193c:	mov	x2, xzr
101961940:	mov	x1, xzr
101961944:	mov	x3, xzr
101961948:	b	0x101961958
10196194c:	mov	x2, xzr
101961950:	mov	x1, xzr
101961954:	mov	x3, xzr
101961958:	mov	x0, x1
10196195c:	mov	x1, x3
101961960:	bl	0x1000e1020
101961964:	tbz	w0, #0x0, 0x101961974
101961968:	mov	x3, xzr
10196196c:	ldp	x4, x0, [sp, #0x30]
101961970:	b	0x101961a50
101961974:	ldr	x0, [sp, #0x38]
101961978:	cbz	x0, 0x101961984
10196197c:	ldr	x1, [x0, #0x8]
101961980:	b	0x101961988
101961984:	mov	x1, x0
101961988:	cbz	x1, 0x1019619a0
10196198c:	ldr	x2, [sp, #0x258]
101961990:	ldr	x0, [x2]
101961994:	bl	0x10001dbd0
101961998:	mov	x1, x0
10196199c:	ldr	x0, [sp, #0x38]
1019619a0:	cbnz	x1, 0x1019619e4
1019619a4:	cbz	x0, 0x1019619c4
1019619a8:	ldr	x1, [x0, #0x8]
1019619ac:	adrp	x3, 43032 ; 0x10c179000
1019619b0:	add	x3, x3, #0x230
1019619b4:	ldar	x4, [x3]
1019619b8:	ldr	x5, [x4]
1019619bc:	ldr	w6, [x0, #0x10]
1019619c0:	b	0x101961a14
1019619c4:	cbnz	x0, 0x1019618c4
1019619c8:	b	0x1019619fc
1019619cc:	mov	x0, xzr
1019619d0:	mov	x1, xzr
1019619d4:	mov	x2, xzr
1019619d8:	ldp	x29, x30, [sp, #-0x8]
1019619dc:	add	sp, sp, #0x250
1019619e0:	ret
1019619e4:	mov	x0, x1
1019619e8:	ldr	x1, [sp, #0x240]
1019619ec:	orr	x2, xzr, #0x1
1019619f0:	ldp	x29, x30, [sp, #-0x8]
1019619f4:	add	sp, sp, #0x250
1019619f8:	ret
1019619fc:	mov	x0, xzr
101961a00:	mov	x1, xzr
101961a04:	mov	x2, xzr
101961a08:	ldp	x29, x30, [sp, #-0x8]
101961a0c:	add	sp, sp, #0x250
101961a10:	ret
101961a14:	and	x7, x6, x5
101961a18:	lsl	x7, x7, #4
101961a1c:	add	x7, x7, #0x8
101961a20:	ldr	x8, [x4, x7]
101961a24:	add	x7, x4, x7
101961a28:	cmp	x8, x1
101961a2c:	b.eq	0x101961a44
101961a30:	add	x6, x6, #0x1
101961a34:	cbnz	x8, 0x101961a14
101961a38:	mov	x0, x3
101961a3c:	bl	0x10001dc30
101961a40:	b	0x1019619c4
101961a44:	ldr	x0, [x7, #0x8]
101961a48:	b	0x1019619c4
101961a4c:	add	x3, x3, #0x1
101961a50:	cmp	x3, x4
101961a54:	b.ge	0x101961ab8
101961a58:	cbz	x0, 0x101961a64
101961a5c:	ldr	x1, [x0, #0x8]
101961a60:	b	0x101961a68
101961a64:	mov	x1, x0
101961a68:	add	x5, sp, #0x40
101961a6c:	add	x6, x5, x3, lsl #4
101961a70:	ldp	x6, x2, [x6]
101961a74:	cmp	x1, x6
101961a78:	b.ne	0x101961a4c
101961a7c:	str	x3, [sp, #0x28]
101961a80:	mov	x0, x1
101961a84:	ldr	x1, [sp, #0x240]
101961a88:	bl	0x1000140d0
101961a8c:	tbnz	w0, #0x0, 0x101961aa0
101961a90:	ldr	x0, [sp, #0x38]
101961a94:	ldp	x3, x4, [sp, #0x28]
101961a98:	add	x5, sp, #0x40
101961a9c:	b	0x101961a4c
101961aa0:	mov	x0, xzr
101961aa4:	mov	x1, xzr
101961aa8:	mov	x2, xzr
101961aac:	ldp	x29, x30, [sp, #-0x8]
101961ab0:	add	sp, sp, #0x250
101961ab4:	ret
101961ab8:	cbz	x0, 0x101961ac4
101961abc:	ldr	x1, [x0, #0x8]
101961ac0:	b	0x101961ac8
101961ac4:	mov	x1, x0
101961ac8:	add	x3, sp, #0x40
101961acc:	add	x3, x3, x4, lsl #4
101961ad0:	ldr	x5, [sp, #0x240]
101961ad4:	stp	x1, x5, [x3]
101961ad8:	b	0x101961974
101961adc:	stp	x0, x1, [sp, #0x8]
101961ae0:	str	x2, [sp, #0x18]
101961ae4:	mov	x3, x30
101961ae8:	bl	0x10008fe50
101961aec:	ldp	x0, x1, [sp, #0x8]
101961af0:	ldr	x2, [sp, #0x18]
101961af4:	b	0x101961870
101961af8:	udf	#0x0
101961afc:	udf	#0x0

# ====== 0x101961b00  google3/third_party/jetski/modelapiinterface/modelapiinterface.unwrapAs[go.shape.interface { GetChatMessage(context.Context ======
101961b00:	ldr	x16, [x28, #0x10]
101961b04:	sub	x17, sp, #0x1d0
101961b08:	cmp	x17, x16
101961b0c:	b.ls	0x101961d6c
101961b10:	sub	x20, sp, #0x250
101961b14:	stp	x29, x30, [x20, #-0x8]
101961b18:	mov	sp, x20
101961b1c:	sub	x29, sp, #0x8
101961b20:	str	x1, [sp, #0x260]
101961b24:	str	x2, [sp, #0x268]
101961b28:	str	x0, [sp, #0x258]
101961b2c:	add	x3, sp, #0x40
101961b30:	orr	x4, xzr, #0x8
101961b34:	stp	xzr, xzr, [x3], #0x10
101961b38:	stp	xzr, xzr, [x3], #0x10
101961b3c:	stp	xzr, xzr, [x3], #0x10
101961b40:	stp	xzr, xzr, [x3], #0x10
101961b44:	sub	x4, x4, #0x1
101961b48:	cbnz	x4, 0x101961b34
101961b4c:	mov	x3, xzr
101961b50:	b	0x101961b70
101961b54:	ldr	x1, [x0, #0x18]
101961b58:	ldr	x0, [sp, #0x240]
101961b5c:	blr	x1
101961b60:	ldr	x2, [sp, #0x30]
101961b64:	add	x3, x2, #0x1
101961b68:	mov	x2, x1
101961b6c:	mov	x1, x0
101961b70:	cmp	x3, #0x20
101961b74:	b.ge	0x101961c5c
101961b78:	stp	x3, x1, [sp, #0x30]
101961b7c:	str	x2, [sp, #0x240]
101961b80:	mov	x0, x1
101961b84:	mov	x1, x2
101961b88:	bl	0x101960e60
101961b8c:	tbnz	w0, #0x0, 0x101961c5c
101961b90:	ldr	x0, [sp, #0x38]
101961b94:	cbz	x0, 0x101961ba0
101961b98:	ldr	x1, [x0, #0x8]
101961b9c:	b	0x101961ba4
101961ba0:	mov	x1, x0
101961ba4:	cbz	x1, 0x101961bdc
101961ba8:	cbz	x1, 0x101961bcc
101961bac:	ldrb	w3, [x1, #0x17]
101961bb0:	ldrb	w4, [x1, #0x14]
101961bb4:	nop
101961bb8:	tst	w4, #0x20
101961bbc:	cset	x4, eq
101961bc0:	orr	x2, x3, x4, lsl #7
101961bc4:	ldr	x3, [sp, #0x240]
101961bc8:	b	0x101961be8
101961bcc:	mov	x2, xzr
101961bd0:	mov	x1, xzr
101961bd4:	mov	x3, xzr
101961bd8:	b	0x101961be8
101961bdc:	mov	x2, xzr
101961be0:	mov	x1, xzr
101961be4:	mov	x3, xzr
101961be8:	mov	x0, x1
101961bec:	mov	x1, x3
101961bf0:	bl	0x1000e1020
101961bf4:	tbz	w0, #0x0, 0x101961c04
101961bf8:	mov	x3, xzr
101961bfc:	ldp	x4, x0, [sp, #0x30]
101961c00:	b	0x101961ce0
101961c04:	ldr	x0, [sp, #0x38]
101961c08:	cbz	x0, 0x101961c14
101961c0c:	ldr	x1, [x0, #0x8]
101961c10:	b	0x101961c18
101961c14:	mov	x1, x0
101961c18:	cbz	x1, 0x101961c30
101961c1c:	ldr	x2, [sp, #0x258]
101961c20:	ldr	x0, [x2]
101961c24:	bl	0x10001dbd0
101961c28:	mov	x1, x0
101961c2c:	ldr	x0, [sp, #0x38]
101961c30:	cbnz	x1, 0x101961c74
101961c34:	cbz	x0, 0x101961c54
101961c38:	ldr	x1, [x0, #0x8]
101961c3c:	adrp	x3, 43032 ; 0x10c179000
101961c40:	add	x3, x3, #0x250
101961c44:	ldar	x4, [x3]
101961c48:	ldr	x5, [x4]
101961c4c:	ldr	w6, [x0, #0x10]
101961c50:	b	0x101961ca4
101961c54:	cbnz	x0, 0x101961b54
101961c58:	b	0x101961c8c
101961c5c:	mov	x0, xzr
101961c60:	mov	x1, xzr
101961c64:	mov	x2, xzr
101961c68:	ldp	x29, x30, [sp, #-0x8]
101961c6c:	add	sp, sp, #0x250
101961c70:	ret
101961c74:	mov	x0, x1
101961c78:	ldr	x1, [sp, #0x240]
101961c7c:	orr	x2, xzr, #0x1
101961c80:	ldp	x29, x30, [sp, #-0x8]
101961c84:	add	sp, sp, #0x250
101961c88:	ret
101961c8c:	mov	x0, xzr
101961c90:	mov	x1, xzr
101961c94:	mov	x2, xzr
101961c98:	ldp	x29, x30, [sp, #-0x8]
101961c9c:	add	sp, sp, #0x250
101961ca0:	ret
101961ca4:	and	x7, x6, x5
101961ca8:	lsl	x7, x7, #4
101961cac:	add	x7, x7, #0x8
101961cb0:	ldr	x8, [x4, x7]
101961cb4:	add	x7, x4, x7
101961cb8:	cmp	x8, x1
101961cbc:	b.eq	0x101961cd4
101961cc0:	add	x6, x6, #0x1
101961cc4:	cbnz	x8, 0x101961ca4
101961cc8:	mov	x0, x3
101961ccc:	bl	0x10001dc30
101961cd0:	b	0x101961c54
101961cd4:	ldr	x0, [x7, #0x8]
101961cd8:	b	0x101961c54
101961cdc:	add	x3, x3, #0x1
101961ce0:	cmp	x3, x4
101961ce4:	b.ge	0x101961d48
101961ce8:	cbz	x0, 0x101961cf4
101961cec:	ldr	x1, [x0, #0x8]
101961cf0:	b	0x101961cf8
101961cf4:	mov	x1, x0
101961cf8:	add	x5, sp, #0x40
101961cfc:	add	x6, x5, x3, lsl #4
101961d00:	ldp	x6, x2, [x6]
101961d04:	cmp	x1, x6
101961d08:	b.ne	0x101961cdc
101961d0c:	str	x3, [sp, #0x28]
101961d10:	mov	x0, x1
101961d14:	ldr	x1, [sp, #0x240]
101961d18:	bl	0x1000140d0
101961d1c:	tbnz	w0, #0x0, 0x101961d30
101961d20:	ldr	x0, [sp, #0x38]
101961d24:	ldp	x3, x4, [sp, #0x28]
101961d28:	add	x5, sp, #0x40
101961d2c:	b	0x101961cdc
101961d30:	mov	x0, xzr
101961d34:	mov	x1, xzr
101961d38:	mov	x2, xzr
101961d3c:	ldp	x29, x30, [sp, #-0x8]
101961d40:	add	sp, sp, #0x250
101961d44:	ret
101961d48:	cbz	x0, 0x101961d54
101961d4c:	ldr	x1, [x0, #0x8]
101961d50:	b	0x101961d58
101961d54:	mov	x1, x0
101961d58:	add	x3, sp, #0x40
101961d5c:	add	x3, x3, x4, lsl #4
101961d60:	ldr	x5, [sp, #0x240]
101961d64:	stp	x1, x5, [x3]
101961d68:	b	0x101961c04
101961d6c:	stp	x0, x1, [sp, #0x8]
101961d70:	str	x2, [sp, #0x18]
101961d74:	mov	x3, x30
101961d78:	bl	0x10008fe50
101961d7c:	ldp	x0, x1, [sp, #0x8]
101961d80:	ldr	x2, [sp, #0x18]
101961d84:	b	0x101961b00
101961d88:	udf	#0x0
101961d8c:	udf	#0x0

# ====== 0x101961d90  google3/third_party/jetski/modelapiinterface/modelapiinterface.unwrapAs[go.shape.interface { GetVideoSummarization(context.Context ======
101961d90:	ldr	x16, [x28, #0x10]
101961d94:	sub	x17, sp, #0x1d0
101961d98:	cmp	x17, x16
101961d9c:	b.ls	0x101961ffc
101961da0:	sub	x20, sp, #0x250
101961da4:	stp	x29, x30, [x20, #-0x8]
101961da8:	mov	sp, x20
101961dac:	sub	x29, sp, #0x8
101961db0:	str	x1, [sp, #0x260]
101961db4:	str	x2, [sp, #0x268]
101961db8:	str	x0, [sp, #0x258]
101961dbc:	add	x3, sp, #0x40
101961dc0:	orr	x4, xzr, #0x8
101961dc4:	stp	xzr, xzr, [x3], #0x10
101961dc8:	stp	xzr, xzr, [x3], #0x10
101961dcc:	stp	xzr, xzr, [x3], #0x10
101961dd0:	stp	xzr, xzr, [x3], #0x10
101961dd4:	sub	x4, x4, #0x1
101961dd8:	cbnz	x4, 0x101961dc4
101961ddc:	mov	x3, xzr
101961de0:	b	0x101961e00
101961de4:	ldr	x1, [x0, #0x18]
101961de8:	ldr	x0, [sp, #0x240]
101961dec:	blr	x1
101961df0:	ldr	x2, [sp, #0x30]
101961df4:	add	x3, x2, #0x1
101961df8:	mov	x2, x1
101961dfc:	mov	x1, x0
101961e00:	cmp	x3, #0x20
101961e04:	b.ge	0x101961eec
101961e08:	stp	x3, x1, [sp, #0x30]
101961e0c:	str	x2, [sp, #0x240]
101961e10:	mov	x0, x1
101961e14:	mov	x1, x2
101961e18:	bl	0x101960e60
101961e1c:	tbnz	w0, #0x0, 0x101961eec
101961e20:	ldr	x0, [sp, #0x38]
101961e24:	cbz	x0, 0x101961e30
101961e28:	ldr	x1, [x0, #0x8]
101961e2c:	b	0x101961e34
101961e30:	mov	x1, x0
101961e34:	cbz	x1, 0x101961e6c
101961e38:	cbz	x1, 0x101961e5c
101961e3c:	ldrb	w3, [x1, #0x17]
101961e40:	ldrb	w4, [x1, #0x14]
101961e44:	nop
101961e48:	tst	w4, #0x20
101961e4c:	cset	x4, eq
101961e50:	orr	x2, x3, x4, lsl #7
101961e54:	ldr	x3, [sp, #0x240]
101961e58:	b	0x101961e78
101961e5c:	mov	x2, xzr
101961e60:	mov	x1, xzr
101961e64:	mov	x3, xzr
101961e68:	b	0x101961e78
101961e6c:	mov	x2, xzr
101961e70:	mov	x1, xzr
101961e74:	mov	x3, xzr
101961e78:	mov	x0, x1
101961e7c:	mov	x1, x3
101961e80:	bl	0x1000e1020
101961e84:	tbz	w0, #0x0, 0x101961e94
101961e88:	mov	x3, xzr
101961e8c:	ldp	x4, x0, [sp, #0x30]
101961e90:	b	0x101961f70
101961e94:	ldr	x0, [sp, #0x38]
101961e98:	cbz	x0, 0x101961ea4
101961e9c:	ldr	x1, [x0, #0x8]
101961ea0:	b	0x101961ea8
101961ea4:	mov	x1, x0
101961ea8:	cbz	x1, 0x101961ec0
101961eac:	ldr	x2, [sp, #0x258]
101961eb0:	ldr	x0, [x2]
101961eb4:	bl	0x10001dbd0
101961eb8:	mov	x1, x0
101961ebc:	ldr	x0, [sp, #0x38]
101961ec0:	cbnz	x1, 0x101961f04
101961ec4:	cbz	x0, 0x101961ee4
101961ec8:	ldr	x1, [x0, #0x8]
101961ecc:	adrp	x3, 43032 ; 0x10c179000
101961ed0:	add	x3, x3, #0x270
101961ed4:	ldar	x4, [x3]
101961ed8:	ldr	x5, [x4]
101961edc:	ldr	w6, [x0, #0x10]
101961ee0:	b	0x101961f34
101961ee4:	cbnz	x0, 0x101961de4
101961ee8:	b	0x101961f1c
101961eec:	mov	x0, xzr
101961ef0:	mov	x1, xzr
101961ef4:	mov	x2, xzr
101961ef8:	ldp	x29, x30, [sp, #-0x8]
101961efc:	add	sp, sp, #0x250
101961f00:	ret
101961f04:	mov	x0, x1
101961f08:	ldr	x1, [sp, #0x240]
101961f0c:	orr	x2, xzr, #0x1
101961f10:	ldp	x29, x30, [sp, #-0x8]
101961f14:	add	sp, sp, #0x250
101961f18:	ret
101961f1c:	mov	x0, xzr
101961f20:	mov	x1, xzr
101961f24:	mov	x2, xzr
101961f28:	ldp	x29, x30, [sp, #-0x8]
101961f2c:	add	sp, sp, #0x250
101961f30:	ret
101961f34:	and	x7, x6, x5
101961f38:	lsl	x7, x7, #4
101961f3c:	add	x7, x7, #0x8
101961f40:	ldr	x8, [x4, x7]
101961f44:	add	x7, x4, x7
101961f48:	cmp	x8, x1
101961f4c:	b.eq	0x101961f64
101961f50:	add	x6, x6, #0x1
101961f54:	cbnz	x8, 0x101961f34
101961f58:	mov	x0, x3
101961f5c:	bl	0x10001dc30
101961f60:	b	0x101961ee4
101961f64:	ldr	x0, [x7, #0x8]
101961f68:	b	0x101961ee4
101961f6c:	add	x3, x3, #0x1
101961f70:	cmp	x3, x4
101961f74:	b.ge	0x101961fd8
101961f78:	cbz	x0, 0x101961f84
101961f7c:	ldr	x1, [x0, #0x8]
101961f80:	b	0x101961f88
101961f84:	mov	x1, x0
101961f88:	add	x5, sp, #0x40
101961f8c:	add	x6, x5, x3, lsl #4
101961f90:	ldp	x6, x2, [x6]
101961f94:	cmp	x1, x6
101961f98:	b.ne	0x101961f6c
101961f9c:	str	x3, [sp, #0x28]
101961fa0:	mov	x0, x1
101961fa4:	ldr	x1, [sp, #0x240]
101961fa8:	bl	0x1000140d0
101961fac:	tbnz	w0, #0x0, 0x101961fc0
101961fb0:	ldr	x0, [sp, #0x38]
101961fb4:	ldp	x3, x4, [sp, #0x28]
101961fb8:	add	x5, sp, #0x40
101961fbc:	b	0x101961f6c
101961fc0:	mov	x0, xzr
101961fc4:	mov	x1, xzr
101961fc8:	mov	x2, xzr
101961fcc:	ldp	x29, x30, [sp, #-0x8]
101961fd0:	add	sp, sp, #0x250
101961fd4:	ret
101961fd8:	cbz	x0, 0x101961fe4
101961fdc:	ldr	x1, [x0, #0x8]
101961fe0:	b	0x101961fe8
101961fe4:	mov	x1, x0
101961fe8:	add	x3, sp, #0x40
101961fec:	add	x3, x3, x4, lsl #4
101961ff0:	ldr	x5, [sp, #0x240]
101961ff4:	stp	x1, x5, [x3]
101961ff8:	b	0x101961e94
101961ffc:	stp	x0, x1, [sp, #0x8]
101962000:	str	x2, [sp, #0x18]
101962004:	mov	x3, x30
101962008:	bl	0x10008fe50
10196200c:	ldp	x0, x1, [sp, #0x8]
101962010:	ldr	x2, [sp, #0x18]
101962014:	b	0x101961d90
101962018:	udf	#0x0
10196201c:	udf	#0x0

# ====== 0x101962020  google3/third_party/jetski/modelapiinterface/modelapiinterface.unwrapAs[go.shape.interface { GetCommitMessageModelEnum(context.Context) (google3/third_party/jetski/codeium_common_pb/codeium_common_go_proto.Model ======
101962020:	ldr	x16, [x28, #0x10]
101962024:	sub	x17, sp, #0x1d0
101962028:	cmp	x17, x16
10196202c:	b.ls	0x10196228c
101962030:	sub	x20, sp, #0x250
101962034:	stp	x29, x30, [x20, #-0x8]
101962038:	mov	sp, x20
10196203c:	sub	x29, sp, #0x8
101962040:	str	x1, [sp, #0x260]
101962044:	str	x2, [sp, #0x268]
101962048:	str	x0, [sp, #0x258]
10196204c:	add	x3, sp, #0x40
101962050:	orr	x4, xzr, #0x8
101962054:	stp	xzr, xzr, [x3], #0x10
101962058:	stp	xzr, xzr, [x3], #0x10
10196205c:	stp	xzr, xzr, [x3], #0x10
101962060:	stp	xzr, xzr, [x3], #0x10
101962064:	sub	x4, x4, #0x1
101962068:	cbnz	x4, 0x101962054
10196206c:	mov	x3, xzr
101962070:	b	0x101962090
101962074:	ldr	x1, [x0, #0x18]
101962078:	ldr	x0, [sp, #0x240]
10196207c:	blr	x1
101962080:	ldr	x2, [sp, #0x30]
101962084:	add	x3, x2, #0x1
101962088:	mov	x2, x1
10196208c:	mov	x1, x0
101962090:	cmp	x3, #0x20
101962094:	b.ge	0x10196217c
101962098:	stp	x3, x1, [sp, #0x30]
10196209c:	str	x2, [sp, #0x240]
1019620a0:	mov	x0, x1
1019620a4:	mov	x1, x2
1019620a8:	bl	0x101960e60
1019620ac:	tbnz	w0, #0x0, 0x10196217c
1019620b0:	ldr	x0, [sp, #0x38]
1019620b4:	cbz	x0, 0x1019620c0
1019620b8:	ldr	x1, [x0, #0x8]
1019620bc:	b	0x1019620c4
1019620c0:	mov	x1, x0
1019620c4:	cbz	x1, 0x1019620fc
1019620c8:	cbz	x1, 0x1019620ec
1019620cc:	ldrb	w3, [x1, #0x17]
1019620d0:	ldrb	w4, [x1, #0x14]
1019620d4:	nop
1019620d8:	tst	w4, #0x20
1019620dc:	cset	x4, eq
1019620e0:	orr	x2, x3, x4, lsl #7
1019620e4:	ldr	x3, [sp, #0x240]
1019620e8:	b	0x101962108
1019620ec:	mov	x2, xzr
1019620f0:	mov	x1, xzr
1019620f4:	mov	x3, xzr
1019620f8:	b	0x101962108
1019620fc:	mov	x2, xzr
101962100:	mov	x1, xzr
101962104:	mov	x3, xzr
101962108:	mov	x0, x1
10196210c:	mov	x1, x3
101962110:	bl	0x1000e1020
101962114:	tbz	w0, #0x0, 0x101962124
101962118:	mov	x3, xzr
10196211c:	ldp	x4, x0, [sp, #0x30]
101962120:	b	0x101962200
101962124:	ldr	x0, [sp, #0x38]
101962128:	cbz	x0, 0x101962134
10196212c:	ldr	x1, [x0, #0x8]
101962130:	b	0x101962138
101962134:	mov	x1, x0
101962138:	cbz	x1, 0x101962150
10196213c:	ldr	x2, [sp, #0x258]
101962140:	ldr	x0, [x2]
101962144:	bl	0x10001dbd0
101962148:	mov	x1, x0
10196214c:	ldr	x0, [sp, #0x38]
101962150:	cbnz	x1, 0x101962194
101962154:	cbz	x0, 0x101962174
101962158:	ldr	x1, [x0, #0x8]
10196215c:	adrp	x3, 43031 ; 0x10c179000
101962160:	add	x3, x3, #0x290
101962164:	ldar	x4, [x3]
101962168:	ldr	x5, [x4]
10196216c:	ldr	w6, [x0, #0x10]
101962170:	b	0x1019621c4
101962174:	cbnz	x0, 0x101962074
101962178:	b	0x1019621ac
10196217c:	mov	x0, xzr
101962180:	mov	x1, xzr
101962184:	mov	x2, xzr
101962188:	ldp	x29, x30, [sp, #-0x8]
10196218c:	add	sp, sp, #0x250
101962190:	ret
101962194:	mov	x0, x1
101962198:	ldr	x1, [sp, #0x240]
10196219c:	orr	x2, xzr, #0x1
1019621a0:	ldp	x29, x30, [sp, #-0x8]
1019621a4:	add	sp, sp, #0x250
1019621a8:	ret
1019621ac:	mov	x0, xzr
1019621b0:	mov	x1, xzr
1019621b4:	mov	x2, xzr
1019621b8:	ldp	x29, x30, [sp, #-0x8]
1019621bc:	add	sp, sp, #0x250
1019621c0:	ret
1019621c4:	and	x7, x6, x5
1019621c8:	lsl	x7, x7, #4
1019621cc:	add	x7, x7, #0x8
1019621d0:	ldr	x8, [x4, x7]
1019621d4:	add	x7, x4, x7
1019621d8:	cmp	x8, x1
1019621dc:	b.eq	0x1019621f4
1019621e0:	add	x6, x6, #0x1
1019621e4:	cbnz	x8, 0x1019621c4
1019621e8:	mov	x0, x3
1019621ec:	bl	0x10001dc30
1019621f0:	b	0x101962174
1019621f4:	ldr	x0, [x7, #0x8]
1019621f8:	b	0x101962174
1019621fc:	add	x3, x3, #0x1
101962200:	cmp	x3, x4
101962204:	b.ge	0x101962268
101962208:	cbz	x0, 0x101962214
10196220c:	ldr	x1, [x0, #0x8]
101962210:	b	0x101962218
101962214:	mov	x1, x0
101962218:	add	x5, sp, #0x40
10196221c:	add	x6, x5, x3, lsl #4
101962220:	ldp	x6, x2, [x6]
101962224:	cmp	x1, x6
101962228:	b.ne	0x1019621fc
10196222c:	str	x3, [sp, #0x28]
101962230:	mov	x0, x1
101962234:	ldr	x1, [sp, #0x240]
101962238:	bl	0x1000140d0
10196223c:	tbnz	w0, #0x0, 0x101962250
101962240:	ldr	x0, [sp, #0x38]
101962244:	ldp	x3, x4, [sp, #0x28]
101962248:	add	x5, sp, #0x40
10196224c:	b	0x1019621fc
101962250:	mov	x0, xzr
101962254:	mov	x1, xzr
101962258:	mov	x2, xzr
10196225c:	ldp	x29, x30, [sp, #-0x8]
101962260:	add	sp, sp, #0x250
101962264:	ret
101962268:	cbz	x0, 0x101962274
10196226c:	ldr	x1, [x0, #0x8]
101962270:	b	0x101962278
101962274:	mov	x1, x0
101962278:	add	x3, sp, #0x40
10196227c:	add	x3, x3, x4, lsl #4
101962280:	ldr	x5, [sp, #0x240]
101962284:	stp	x1, x5, [x3]
101962288:	b	0x101962124
10196228c:	stp	x0, x1, [sp, #0x8]
101962290:	str	x2, [sp, #0x18]
101962294:	mov	x3, x30
101962298:	bl	0x10008fe50
10196229c:	ldp	x0, x1, [sp, #0x8]
1019622a0:	ldr	x2, [sp, #0x18]
1019622a4:	b	0x101962020
1019622a8:	udf	#0x0
1019622ac:	udf	#0x0

# ====== 0x1019622b0  google3/third_party/jetski/modelapiinterface/modelapiinterface.unwrapAs[go.shape.interface { GetDeprecatedModelReroute(context.Context ======
1019622b0:	ldr	x16, [x28, #0x10]
1019622b4:	sub	x17, sp, #0x1d0
1019622b8:	cmp	x17, x16
1019622bc:	b.ls	0x10196251c
1019622c0:	sub	x20, sp, #0x250
1019622c4:	stp	x29, x30, [x20, #-0x8]
1019622c8:	mov	sp, x20
1019622cc:	sub	x29, sp, #0x8
1019622d0:	str	x1, [sp, #0x260]
1019622d4:	str	x2, [sp, #0x268]
1019622d8:	str	x0, [sp, #0x258]
1019622dc:	add	x3, sp, #0x40
1019622e0:	orr	x4, xzr, #0x8
1019622e4:	stp	xzr, xzr, [x3], #0x10
1019622e8:	stp	xzr, xzr, [x3], #0x10
1019622ec:	stp	xzr, xzr, [x3], #0x10
1019622f0:	stp	xzr, xzr, [x3], #0x10
1019622f4:	sub	x4, x4, #0x1
1019622f8:	cbnz	x4, 0x1019622e4
1019622fc:	mov	x3, xzr
101962300:	b	0x101962320
101962304:	ldr	x1, [x0, #0x18]
101962308:	ldr	x0, [sp, #0x240]
10196230c:	blr	x1
101962310:	ldr	x2, [sp, #0x30]
101962314:	add	x3, x2, #0x1
101962318:	mov	x2, x1
10196231c:	mov	x1, x0
101962320:	cmp	x3, #0x20
101962324:	b.ge	0x10196240c
101962328:	stp	x3, x1, [sp, #0x30]
10196232c:	str	x2, [sp, #0x240]
101962330:	mov	x0, x1
101962334:	mov	x1, x2
101962338:	bl	0x101960e60
10196233c:	tbnz	w0, #0x0, 0x10196240c
101962340:	ldr	x0, [sp, #0x38]
101962344:	cbz	x0, 0x101962350
101962348:	ldr	x1, [x0, #0x8]
10196234c:	b	0x101962354
101962350:	mov	x1, x0
101962354:	cbz	x1, 0x10196238c
101962358:	cbz	x1, 0x10196237c
10196235c:	ldrb	w3, [x1, #0x17]
101962360:	ldrb	w4, [x1, #0x14]
101962364:	nop
101962368:	tst	w4, #0x20
10196236c:	cset	x4, eq
101962370:	orr	x2, x3, x4, lsl #7
101962374:	ldr	x3, [sp, #0x240]
101962378:	b	0x101962398
10196237c:	mov	x2, xzr
101962380:	mov	x1, xzr
101962384:	mov	x3, xzr
101962388:	b	0x101962398
10196238c:	mov	x2, xzr
101962390:	mov	x1, xzr
101962394:	mov	x3, xzr
101962398:	mov	x0, x1
10196239c:	mov	x1, x3
1019623a0:	bl	0x1000e1020
1019623a4:	tbz	w0, #0x0, 0x1019623b4
1019623a8:	mov	x3, xzr
1019623ac:	ldp	x4, x0, [sp, #0x30]
1019623b0:	b	0x101962490
1019623b4:	ldr	x0, [sp, #0x38]
1019623b8:	cbz	x0, 0x1019623c4
1019623bc:	ldr	x1, [x0, #0x8]
1019623c0:	b	0x1019623c8
1019623c4:	mov	x1, x0
1019623c8:	cbz	x1, 0x1019623e0
1019623cc:	ldr	x2, [sp, #0x258]
1019623d0:	ldr	x0, [x2]
1019623d4:	bl	0x10001dbd0
1019623d8:	mov	x1, x0
1019623dc:	ldr	x0, [sp, #0x38]
1019623e0:	cbnz	x1, 0x101962424
1019623e4:	cbz	x0, 0x101962404
1019623e8:	ldr	x1, [x0, #0x8]
1019623ec:	adrp	x3, 43031 ; 0x10c179000
1019623f0:	add	x3, x3, #0x2b0
1019623f4:	ldar	x4, [x3]
1019623f8:	ldr	x5, [x4]
1019623fc:	ldr	w6, [x0, #0x10]
101962400:	b	0x101962454
101962404:	cbnz	x0, 0x101962304
101962408:	b	0x10196243c
10196240c:	mov	x0, xzr
101962410:	mov	x1, xzr
101962414:	mov	x2, xzr
101962418:	ldp	x29, x30, [sp, #-0x8]
10196241c:	add	sp, sp, #0x250
101962420:	ret
101962424:	mov	x0, x1
101962428:	ldr	x1, [sp, #0x240]
10196242c:	orr	x2, xzr, #0x1
101962430:	ldp	x29, x30, [sp, #-0x8]
101962434:	add	sp, sp, #0x250
101962438:	ret
10196243c:	mov	x0, xzr
101962440:	mov	x1, xzr
101962444:	mov	x2, xzr
101962448:	ldp	x29, x30, [sp, #-0x8]
10196244c:	add	sp, sp, #0x250
101962450:	ret
101962454:	and	x7, x6, x5
101962458:	lsl	x7, x7, #4
10196245c:	add	x7, x7, #0x8
101962460:	ldr	x8, [x4, x7]
101962464:	add	x7, x4, x7
101962468:	cmp	x8, x1
10196246c:	b.eq	0x101962484
101962470:	add	x6, x6, #0x1
101962474:	cbnz	x8, 0x101962454
101962478:	mov	x0, x3
10196247c:	bl	0x10001dc30
101962480:	b	0x101962404
101962484:	ldr	x0, [x7, #0x8]
101962488:	b	0x101962404
10196248c:	add	x3, x3, #0x1
101962490:	cmp	x3, x4
101962494:	b.ge	0x1019624f8
101962498:	cbz	x0, 0x1019624a4
10196249c:	ldr	x1, [x0, #0x8]
1019624a0:	b	0x1019624a8
1019624a4:	mov	x1, x0
1019624a8:	add	x5, sp, #0x40
1019624ac:	add	x6, x5, x3, lsl #4
1019624b0:	ldp	x6, x2, [x6]
1019624b4:	cmp	x1, x6
1019624b8:	b.ne	0x10196248c
1019624bc:	str	x3, [sp, #0x28]
1019624c0:	mov	x0, x1
1019624c4:	ldr	x1, [sp, #0x240]
1019624c8:	bl	0x1000140d0
1019624cc:	tbnz	w0, #0x0, 0x1019624e0
1019624d0:	ldr	x0, [sp, #0x38]
1019624d4:	ldp	x3, x4, [sp, #0x28]
1019624d8:	add	x5, sp, #0x40
1019624dc:	b	0x10196248c
1019624e0:	mov	x0, xzr
1019624e4:	mov	x1, xzr
1019624e8:	mov	x2, xzr
1019624ec:	ldp	x29, x30, [sp, #-0x8]
1019624f0:	add	sp, sp, #0x250
1019624f4:	ret
1019624f8:	cbz	x0, 0x101962504
1019624fc:	ldr	x1, [x0, #0x8]
101962500:	b	0x101962508
101962504:	mov	x1, x0
101962508:	add	x3, sp, #0x40
10196250c:	add	x3, x3, x4, lsl #4
101962510:	ldr	x5, [sp, #0x240]
101962514:	stp	x1, x5, [x3]
101962518:	b	0x1019623b4
10196251c:	stp	x0, x1, [sp, #0x8]
101962520:	str	x2, [sp, #0x18]
101962524:	mov	x3, x30
101962528:	bl	0x10008fe50
10196252c:	ldp	x0, x1, [sp, #0x8]
101962530:	ldr	x2, [sp, #0x18]
101962534:	b	0x1019622b0
101962538:	udf	#0x0
10196253c:	udf	#0x0

# ====== 0x101962540  google3/third_party/jetski/modelapiinterface/modelapiinterface.unwrapAs[go.shape.interface { GetCascadeModelConfigData(context.Context) (*google3/third_party/jetski/codeium_common_pb/codeium_common_go_proto.CascadeModelConfigData ======
101962540:	ldr	x16, [x28, #0x10]
101962544:	sub	x17, sp, #0x1d0
101962548:	cmp	x17, x16
10196254c:	b.ls	0x1019627ac
101962550:	sub	x20, sp, #0x250
101962554:	stp	x29, x30, [x20, #-0x8]
101962558:	mov	sp, x20
10196255c:	sub	x29, sp, #0x8
101962560:	str	x1, [sp, #0x260]
101962564:	str	x2, [sp, #0x268]
101962568:	str	x0, [sp, #0x258]
10196256c:	add	x3, sp, #0x40
101962570:	orr	x4, xzr, #0x8
101962574:	stp	xzr, xzr, [x3], #0x10
101962578:	stp	xzr, xzr, [x3], #0x10
10196257c:	stp	xzr, xzr, [x3], #0x10
101962580:	stp	xzr, xzr, [x3], #0x10
101962584:	sub	x4, x4, #0x1
101962588:	cbnz	x4, 0x101962574
10196258c:	mov	x3, xzr
101962590:	b	0x1019625b0
101962594:	ldr	x1, [x0, #0x18]
101962598:	ldr	x0, [sp, #0x240]
10196259c:	blr	x1
1019625a0:	ldr	x2, [sp, #0x30]
1019625a4:	add	x3, x2, #0x1
1019625a8:	mov	x2, x1
1019625ac:	mov	x1, x0
1019625b0:	cmp	x3, #0x20
1019625b4:	b.ge	0x10196269c
1019625b8:	stp	x3, x1, [sp, #0x30]
1019625bc:	str	x2, [sp, #0x240]
1019625c0:	mov	x0, x1
1019625c4:	mov	x1, x2
1019625c8:	bl	0x101960e60
1019625cc:	tbnz	w0, #0x0, 0x10196269c
1019625d0:	ldr	x0, [sp, #0x38]
1019625d4:	cbz	x0, 0x1019625e0
1019625d8:	ldr	x1, [x0, #0x8]
1019625dc:	b	0x1019625e4
1019625e0:	mov	x1, x0
1019625e4:	cbz	x1, 0x10196261c
1019625e8:	cbz	x1, 0x10196260c
1019625ec:	ldrb	w3, [x1, #0x17]
1019625f0:	ldrb	w4, [x1, #0x14]
1019625f4:	nop
1019625f8:	tst	w4, #0x20
1019625fc:	cset	x4, eq
101962600:	orr	x2, x3, x4, lsl #7
101962604:	ldr	x3, [sp, #0x240]
101962608:	b	0x101962628
10196260c:	mov	x2, xzr
101962610:	mov	x1, xzr
101962614:	mov	x3, xzr
101962618:	b	0x101962628
10196261c:	mov	x2, xzr
101962620:	mov	x1, xzr
101962624:	mov	x3, xzr
101962628:	mov	x0, x1
10196262c:	mov	x1, x3
101962630:	bl	0x1000e1020
101962634:	tbz	w0, #0x0, 0x101962644
101962638:	mov	x3, xzr
10196263c:	ldp	x4, x0, [sp, #0x30]
101962640:	b	0x101962720
101962644:	ldr	x0, [sp, #0x38]
101962648:	cbz	x0, 0x101962654
10196264c:	ldr	x1, [x0, #0x8]
101962650:	b	0x101962658
101962654:	mov	x1, x0
101962658:	cbz	x1, 0x101962670
10196265c:	ldr	x2, [sp, #0x258]
101962660:	ldr	x0, [x2]
101962664:	bl	0x10001dbd0
101962668:	mov	x1, x0
10196266c:	ldr	x0, [sp, #0x38]
101962670:	cbnz	x1, 0x1019626b4
101962674:	cbz	x0, 0x101962694
101962678:	ldr	x1, [x0, #0x8]
10196267c:	adrp	x3, 43031 ; 0x10c179000
101962680:	add	x3, x3, #0x2d0
101962684:	ldar	x4, [x3]
101962688:	ldr	x5, [x4]
10196268c:	ldr	w6, [x0, #0x10]
101962690:	b	0x1019626e4
101962694:	cbnz	x0, 0x101962594
101962698:	b	0x1019626cc
10196269c:	mov	x0, xzr
1019626a0:	mov	x1, xzr
1019626a4:	mov	x2, xzr
1019626a8:	ldp	x29, x30, [sp, #-0x8]
1019626ac:	add	sp, sp, #0x250
1019626b0:	ret
1019626b4:	mov	x0, x1
1019626b8:	ldr	x1, [sp, #0x240]
1019626bc:	orr	x2, xzr, #0x1
1019626c0:	ldp	x29, x30, [sp, #-0x8]
1019626c4:	add	sp, sp, #0x250
1019626c8:	ret
1019626cc:	mov	x0, xzr
1019626d0:	mov	x1, xzr
1019626d4:	mov	x2, xzr
1019626d8:	ldp	x29, x30, [sp, #-0x8]
1019626dc:	add	sp, sp, #0x250
1019626e0:	ret
1019626e4:	and	x7, x6, x5
1019626e8:	lsl	x7, x7, #4
1019626ec:	add	x7, x7, #0x8
1019626f0:	ldr	x8, [x4, x7]
1019626f4:	add	x7, x4, x7
1019626f8:	cmp	x8, x1
1019626fc:	b.eq	0x101962714
101962700:	add	x6, x6, #0x1
101962704:	cbnz	x8, 0x1019626e4
101962708:	mov	x0, x3
10196270c:	bl	0x10001dc30
101962710:	b	0x101962694
101962714:	ldr	x0, [x7, #0x8]
101962718:	b	0x101962694
10196271c:	add	x3, x3, #0x1
101962720:	cmp	x3, x4
101962724:	b.ge	0x101962788
101962728:	cbz	x0, 0x101962734
10196272c:	ldr	x1, [x0, #0x8]
101962730:	b	0x101962738
101962734:	mov	x1, x0
101962738:	add	x5, sp, #0x40
10196273c:	add	x6, x5, x3, lsl #4
101962740:	ldp	x6, x2, [x6]
101962744:	cmp	x1, x6
101962748:	b.ne	0x10196271c
10196274c:	str	x3, [sp, #0x28]
101962750:	mov	x0, x1
101962754:	ldr	x1, [sp, #0x240]
101962758:	bl	0x1000140d0
10196275c:	tbnz	w0, #0x0, 0x101962770
101962760:	ldr	x0, [sp, #0x38]
101962764:	ldp	x3, x4, [sp, #0x28]
101962768:	add	x5, sp, #0x40
10196276c:	b	0x10196271c
101962770:	mov	x0, xzr
101962774:	mov	x1, xzr
101962778:	mov	x2, xzr
10196277c:	ldp	x29, x30, [sp, #-0x8]
101962780:	add	sp, sp, #0x250
101962784:	ret
101962788:	cbz	x0, 0x101962794
10196278c:	ldr	x1, [x0, #0x8]
101962790:	b	0x101962798
101962794:	mov	x1, x0
101962798:	add	x3, sp, #0x40
10196279c:	add	x3, x3, x4, lsl #4
1019627a0:	ldr	x5, [sp, #0x240]
1019627a4:	stp	x1, x5, [x3]
1019627a8:	b	0x101962644
1019627ac:	stp	x0, x1, [sp, #0x8]
1019627b0:	str	x2, [sp, #0x18]
1019627b4:	mov	x3, x30
1019627b8:	bl	0x10008fe50
1019627bc:	ldp	x0, x1, [sp, #0x8]
1019627c0:	ldr	x2, [sp, #0x18]
1019627c4:	b	0x101962540
1019627c8:	udf	#0x0
1019627cc:	udf	#0x0

# ====== 0x1019627d0  google3/third_party/jetski/modelapiinterface/modelapiinterface.unwrapAs[go.shape.interface { GetModelInfos(context.Context) (*google3/third_party/jetski/api_server_pb/api_server_go_proto.GetModelInfosResponse ======
1019627d0:	ldr	x16, [x28, #0x10]
1019627d4:	sub	x17, sp, #0x1d0
1019627d8:	cmp	x17, x16
1019627dc:	b.ls	0x101962a3c
1019627e0:	sub	x20, sp, #0x250
1019627e4:	stp	x29, x30, [x20, #-0x8]
1019627e8:	mov	sp, x20
1019627ec:	sub	x29, sp, #0x8
1019627f0:	str	x1, [sp, #0x260]
1019627f4:	str	x2, [sp, #0x268]
1019627f8:	str	x0, [sp, #0x258]
1019627fc:	add	x3, sp, #0x40
101962800:	orr	x4, xzr, #0x8
101962804:	stp	xzr, xzr, [x3], #0x10
101962808:	stp	xzr, xzr, [x3], #0x10
10196280c:	stp	xzr, xzr, [x3], #0x10
101962810:	stp	xzr, xzr, [x3], #0x10
101962814:	sub	x4, x4, #0x1
101962818:	cbnz	x4, 0x101962804
10196281c:	mov	x3, xzr
101962820:	b	0x101962840
101962824:	ldr	x1, [x0, #0x18]
101962828:	ldr	x0, [sp, #0x240]
10196282c:	blr	x1
101962830:	ldr	x2, [sp, #0x30]
101962834:	add	x3, x2, #0x1
101962838:	mov	x2, x1
10196283c:	mov	x1, x0
101962840:	cmp	x3, #0x20
101962844:	b.ge	0x10196292c
101962848:	stp	x3, x1, [sp, #0x30]
10196284c:	str	x2, [sp, #0x240]
101962850:	mov	x0, x1
101962854:	mov	x1, x2
101962858:	bl	0x101960e60
10196285c:	tbnz	w0, #0x0, 0x10196292c
101962860:	ldr	x0, [sp, #0x38]
101962864:	cbz	x0, 0x101962870
101962868:	ldr	x1, [x0, #0x8]
10196286c:	b	0x101962874
101962870:	mov	x1, x0
101962874:	cbz	x1, 0x1019628ac
101962878:	cbz	x1, 0x10196289c
10196287c:	ldrb	w3, [x1, #0x17]
101962880:	ldrb	w4, [x1, #0x14]
101962884:	nop
101962888:	tst	w4, #0x20
10196288c:	cset	x4, eq
101962890:	orr	x2, x3, x4, lsl #7
101962894:	ldr	x3, [sp, #0x240]
101962898:	b	0x1019628b8
10196289c:	mov	x2, xzr
1019628a0:	mov	x1, xzr
1019628a4:	mov	x3, xzr
1019628a8:	b	0x1019628b8
1019628ac:	mov	x2, xzr
1019628b0:	mov	x1, xzr
1019628b4:	mov	x3, xzr
1019628b8:	mov	x0, x1
1019628bc:	mov	x1, x3
1019628c0:	bl	0x1000e1020
1019628c4:	tbz	w0, #0x0, 0x1019628d4
1019628c8:	mov	x3, xzr
1019628cc:	ldp	x4, x0, [sp, #0x30]
1019628d0:	b	0x1019629b0
1019628d4:	ldr	x0, [sp, #0x38]
1019628d8:	cbz	x0, 0x1019628e4
1019628dc:	ldr	x1, [x0, #0x8]
1019628e0:	b	0x1019628e8
1019628e4:	mov	x1, x0
1019628e8:	cbz	x1, 0x101962900
1019628ec:	ldr	x2, [sp, #0x258]
1019628f0:	ldr	x0, [x2]
1019628f4:	bl	0x10001dbd0
1019628f8:	mov	x1, x0
1019628fc:	ldr	x0, [sp, #0x38]
101962900:	cbnz	x1, 0x101962944
101962904:	cbz	x0, 0x101962924
101962908:	ldr	x1, [x0, #0x8]
10196290c:	adrp	x3, 43031 ; 0x10c179000
101962910:	add	x3, x3, #0x2f0
101962914:	ldar	x4, [x3]
101962918:	ldr	x5, [x4]
10196291c:	ldr	w6, [x0, #0x10]
101962920:	b	0x101962974
101962924:	cbnz	x0, 0x101962824
101962928:	b	0x10196295c
10196292c:	mov	x0, xzr
101962930:	mov	x1, xzr
101962934:	mov	x2, xzr
101962938:	ldp	x29, x30, [sp, #-0x8]
10196293c:	add	sp, sp, #0x250
101962940:	ret
101962944:	mov	x0, x1
101962948:	ldr	x1, [sp, #0x240]
10196294c:	orr	x2, xzr, #0x1
101962950:	ldp	x29, x30, [sp, #-0x8]
101962954:	add	sp, sp, #0x250
101962958:	ret
10196295c:	mov	x0, xzr
101962960:	mov	x1, xzr
101962964:	mov	x2, xzr
101962968:	ldp	x29, x30, [sp, #-0x8]
10196296c:	add	sp, sp, #0x250
101962970:	ret
101962974:	and	x7, x6, x5
101962978:	lsl	x7, x7, #4
10196297c:	add	x7, x7, #0x8
101962980:	ldr	x8, [x4, x7]
101962984:	add	x7, x4, x7
101962988:	cmp	x8, x1
10196298c:	b.eq	0x1019629a4
101962990:	add	x6, x6, #0x1
101962994:	cbnz	x8, 0x101962974
101962998:	mov	x0, x3
10196299c:	bl	0x10001dc30
1019629a0:	b	0x101962924
1019629a4:	ldr	x0, [x7, #0x8]
1019629a8:	b	0x101962924
1019629ac:	add	x3, x3, #0x1
1019629b0:	cmp	x3, x4
1019629b4:	b.ge	0x101962a18
1019629b8:	cbz	x0, 0x1019629c4
1019629bc:	ldr	x1, [x0, #0x8]
1019629c0:	b	0x1019629c8
1019629c4:	mov	x1, x0
1019629c8:	add	x5, sp, #0x40
1019629cc:	add	x6, x5, x3, lsl #4
1019629d0:	ldp	x6, x2, [x6]
1019629d4:	cmp	x1, x6
1019629d8:	b.ne	0x1019629ac
1019629dc:	str	x3, [sp, #0x28]
1019629e0:	mov	x0, x1
1019629e4:	ldr	x1, [sp, #0x240]
1019629e8:	bl	0x1000140d0
1019629ec:	tbnz	w0, #0x0, 0x101962a00
1019629f0:	ldr	x0, [sp, #0x38]
1019629f4:	ldp	x3, x4, [sp, #0x28]
1019629f8:	add	x5, sp, #0x40
1019629fc:	b	0x1019629ac
101962a00:	mov	x0, xzr
101962a04:	mov	x1, xzr
101962a08:	mov	x2, xzr
101962a0c:	ldp	x29, x30, [sp, #-0x8]
101962a10:	add	sp, sp, #0x250
101962a14:	ret
101962a18:	cbz	x0, 0x101962a24
101962a1c:	ldr	x1, [x0, #0x8]
101962a20:	b	0x101962a28
101962a24:	mov	x1, x0
101962a28:	add	x3, sp, #0x40
101962a2c:	add	x3, x3, x4, lsl #4
101962a30:	ldr	x5, [sp, #0x240]
101962a34:	stp	x1, x5, [x3]
101962a38:	b	0x1019628d4
101962a3c:	stp	x0, x1, [sp, #0x8]
101962a40:	str	x2, [sp, #0x18]
101962a44:	mov	x3, x30
101962a48:	bl	0x10008fe50
101962a4c:	ldp	x0, x1, [sp, #0x8]
101962a50:	ldr	x2, [sp, #0x18]
101962a54:	b	0x1019627d0
101962a58:	udf	#0x0
101962a5c:	udf	#0x0

# ====== 0x101dadfd0  google3/third_party/jetski/model_api/backends/components/continuation/continuation.(*Orchestrator).RecordCandidate ======
101dadfd0:	ldr	x16, [x28, #0x10]
101dadfd4:	sub	x17, sp, #0x70
101dadfd8:	cmp	x17, x16
101dadfdc:	b.ls	0x101dae388
101dadfe0:	str	x30, [sp, #-0xf0]!
101dadfe4:	stur	x29, [sp, #-0x8]
101dadfe8:	sub	x29, sp, #0x8
101dadfec:	stp	x1, x2, [sp, #0x100]
101dadff0:	str	x3, [sp, #0x110]
101dadff4:	strb	w4, [sp, #0x118]
101dadff8:	strb	w5, [sp, #0x119]
101dadffc:	strb	w6, [sp, #0x11a]
101dae000:	add	x27, sp, #0x11c
101dae004:	stp	w7, w8, [x27]
101dae008:	add	x27, sp, #0x124
101dae00c:	stp	w9, w10, [x27]
101dae010:	add	x12, sp, #0x50
101dae014:	stp	xzr, xzr, [x12]
101dae018:	stp	xzr, xzr, [x12, #0x10]
101dae01c:	stp	xzr, xzr, [x12, #0x20]
101dae020:	stp	xzr, xzr, [x12, #0x30]
101dae024:	str	xzr, [x12, #0x40]
101dae028:	orr	x13, xzr, #0x1
101dae02c:	strb	w13, [x0, #0x5a]
101dae030:	strb	wzr, [x0, #0xdd]
101dae034:	str	xzr, [x0, #0xc8]
101dae038:	adrp	x27, 42244 ; 0x10c2b2000
101dae03c:	ldr	w14, [x27, #0x360]
101dae040:	cbz	w14, 0x101dae050
101dae044:	ldr	x14, [x0, #0xd0]
101dae048:	bl	0x100091dd0
101dae04c:	str	x14, [x25]
101dae050:	str	xzr, [x0, #0xd0]
101dae054:	ldrb	w14, [sp, #0x118]
101dae058:	tbz	w14, #0x0, 0x101dae068
101dae05c:	ldrb	w14, [x0, #0x58]
101dae060:	cbnz	w14, 0x101dae068
101dae064:	strb	wzr, [x0, #0xdb]
101dae068:	ldp	x14, x3, [sp, #0x100]
101dae06c:	cbz	x3, 0x101dae14c
101dae070:	str	x0, [sp, #0xf8]
101dae074:	str	x3, [sp, #0xd0]
101dae078:	str	x14, [sp, #0xe0]
101dae07c:	ldp	x1, x15, [x0]
101dae080:	cmp	x15, x3
101dae084:	b.eq	0x101dae090
101dae088:	mov	x1, xzr
101dae08c:	b	0x101dae0b4
101dae090:	mov	x0, x14
101dae094:	mov	x2, x3
101dae098:	bl	0x10000c320
101dae09c:	ldr	x3, [sp, #0xd0]
101dae0a0:	add	x12, sp, #0x50
101dae0a4:	orr	x13, xzr, #0x1
101dae0a8:	ldr	x14, [sp, #0xe0]
101dae0ac:	mov	x1, x0
101dae0b0:	ldr	x0, [sp, #0xf8]
101dae0b4:	cbnz	x14, 0x101dae0c8
101dae0b8:	mov	x2, xzr
101dae0bc:	mov	x4, xzr
101dae0c0:	mov	x5, xzr
101dae0c4:	b	0x101dae118
101dae0c8:	strb	w1, [sp, #0x3f]
101dae0cc:	adrp	x0, 42240 ; 0x10c2ae000
101dae0d0:	add	x0, x0, #0x780
101dae0d4:	mov	x1, x3
101dae0d8:	mov	x2, xzr
101dae0dc:	adrp	x4, 26190 ; 0x1083fc000
101dae0e0:	add	x4, x4, #0xe48
101dae0e4:	bl	0x10008c680
101dae0e8:	str	x0, [sp, #0xd8]
101dae0ec:	stp	x1, x2, [sp, #0x40]
101dae0f0:	ldr	x1, [sp, #0xe0]
101dae0f4:	ldr	x2, [sp, #0xd0]
101dae0f8:	bl	0x1000922c0
101dae0fc:	ldr	x0, [sp, #0xf8]
101dae100:	ldrb	w1, [sp, #0x3f]
101dae104:	ldr	x3, [sp, #0xd0]
101dae108:	add	x12, sp, #0x50
101dae10c:	orr	x13, xzr, #0x1
101dae110:	ldp	x4, x2, [sp, #0x40]
101dae114:	ldr	x5, [sp, #0xd8]
101dae118:	stp	x4, x2, [x0, #0x8]
101dae11c:	adrp	x27, 42244 ; 0x10c2b2000
101dae120:	ldr	w14, [x27, #0x360]
101dae124:	cbz	w14, 0x101dae134
101dae128:	ldr	x14, [x0]
101dae12c:	bl	0x100091de0
101dae130:	stp	x5, x14, [x25]
101dae134:	str	x5, [x0]
101dae138:	strb	wzr, [x0, #0xdc]
101dae13c:	strb	w13, [x0, #0x59]
101dae140:	tbnz	w1, #0x0, 0x101dae16c
101dae144:	str	xzr, [x0, #0xb0]
101dae148:	b	0x101dae16c
101dae14c:	ldrb	w14, [sp, #0x118]
101dae150:	tbz	w14, #0x0, 0x101dae16c
101dae154:	strb	w13, [x0, #0xdc]
101dae158:	ldrb	w14, [x0, #0x58]
101dae15c:	cbz	w14, 0x101dae16c
101dae160:	ldrb	w14, [sp, #0x119]
101dae164:	cbnz	w14, 0x101dae16c
101dae168:	strb	wzr, [x0, #0xdb]
101dae16c:	stp	xzr, xzr, [x12]
101dae170:	stp	xzr, xzr, [x12, #0x10]
101dae174:	stp	xzr, xzr, [x12, #0x20]
101dae178:	stp	xzr, xzr, [x12, #0x30]
101dae17c:	str	xzr, [x12, #0x40]
101dae180:	ldrb	w12, [sp, #0x11a]
101dae184:	tbz	w12, #0x0, 0x101dae2c0
101dae188:	add	x27, sp, #0x11c
101dae18c:	ldpsw	x12, x14, [x27]
101dae190:	add	x27, sp, #0x124
101dae194:	ldpsw	x15, x16, [x27]
101dae198:	cmp	w15, #0x0
101dae19c:	csel	x15, x15, xzr, gt
101dae1a0:	sxtw	x15, w15
101dae1a4:	cmp	w16, #0x0
101dae1a8:	csel	x16, x16, xzr, gt
101dae1ac:	sxtw	x16, w16
101dae1b0:	stp	x15, x16, [x0, #0x38]
101dae1b4:	cbnz	x3, 0x101dae1c8
101dae1b8:	ldrb	w17, [x0, #0xdc]
101dae1bc:	tbnz	w17, #0x0, 0x101dae1cc
101dae1c0:	ldrb	w17, [x0, #0x59]
101dae1c4:	tbz	w17, #0x0, 0x101dae1cc
101dae1c8:	stp	x15, x16, [x0, #0x48]
101dae1cc:	add	x15, sp, #0x98
101dae1d0:	stp	xzr, xzr, [x15]
101dae1d4:	stp	xzr, xzr, [x15, #0x10]
101dae1d8:	stp	xzr, xzr, [x15, #0x20]
101dae1dc:	str	xzr, [x15, #0x30]
101dae1e0:	cmp	w12, #0x0
101dae1e4:	csel	x12, x12, xzr, gt
101dae1e8:	cmp	w14, #0x0
101dae1ec:	csel	x14, x14, xzr, gt
101dae1f0:	sub	x12, x12, x14
101dae1f4:	cmp	w12, #0x0
101dae1f8:	csel	x12, x12, xzr, gt
101dae1fc:	sxtw	x12, w12
101dae200:	ldrb	w15, [x0, #0xd8]
101dae204:	tbz	w15, #0x0, 0x101dae234
101dae208:	ldrb	w15, [x0, #0xd9]
101dae20c:	tbz	w15, #0x0, 0x101dae228
101dae210:	ldr	x12, [x0, #0x18]
101dae214:	str	x12, [sp, #0x98]
101dae218:	ldr	x12, [x0, #0x20]
101dae21c:	str	x12, [sp, #0xa0]
101dae220:	strb	w13, [sp, #0xcd]
101dae224:	b	0x101dae248
101dae228:	sxtw	x14, w14
101dae22c:	stp	x12, x14, [sp, #0x98]
101dae230:	b	0x101dae248
101dae234:	sxtw	x14, w14
101dae238:	stp	x12, x14, [x0, #0x18]
101dae23c:	strb	w13, [x0, #0xd9]
101dae240:	stp	x12, x14, [sp, #0x98]
101dae244:	strb	w13, [sp, #0xcc]
101dae248:	ldp	x12, x14, [sp, #0x98]
101dae24c:	add	x12, x14, x12
101dae250:	stp	w12, w14, [sp, #0xa8]
101dae254:	ldr	x12, [x0, #0x28]
101dae258:	ldr	x14, [x0, #0x38]
101dae25c:	add	x12, x12, x14
101dae260:	str	x12, [sp, #0xb0]
101dae264:	ldr	x14, [x0, #0x30]
101dae268:	ldr	x15, [x0, #0x40]
101dae26c:	add	x14, x14, x15
101dae270:	add	x12, x12, x14
101dae274:	stp	x14, x12, [sp, #0xb8]
101dae278:	ldrsw	x14, [sp, #0xa8]
101dae27c:	add	x12, x14, x12
101dae280:	str	w12, [sp, #0xc8]
101dae284:	add	x27, sp, #0x98
101dae288:	ldp	q0, q1, [x27]
101dae28c:	ldp	q2, q3, [sp, #0xb0]
101dae290:	stp	q0, q1, [x0, #0x60]
101dae294:	add	x27, x0, #0x78
101dae298:	stp	q2, q3, [x27]
101dae29c:	strb	w13, [x0, #0xda]
101dae2a0:	strb	w13, [sp, #0x50]
101dae2a4:	add	x27, sp, #0x98
101dae2a8:	ldp	q0, q1, [x27]
101dae2ac:	ldp	q2, q3, [sp, #0xb0]
101dae2b0:	add	x27, sp, #0x58
101dae2b4:	stp	q0, q1, [x27]
101dae2b8:	stp	q2, q3, [sp, #0x70]
101dae2bc:	b	0x101dae2d4
101dae2c0:	cbz	x3, 0x101dae2d4
101dae2c4:	ldr	x12, [x0, #0x38]
101dae2c8:	str	x12, [x0, #0x48]
101dae2cc:	ldr	x12, [x0, #0x40]
101dae2d0:	str	x12, [x0, #0x50]
101dae2d4:	ldrb	w12, [sp, #0x119]
101dae2d8:	cbz	w12, 0x101dae358
101dae2dc:	strb	w12, [x0, #0x58]
101dae2e0:	strb	wzr, [x0, #0xdb]
101dae2e4:	cmp	w12, #0x1
101dae2e8:	b.eq	0x101dae2f4
101dae2ec:	cmp	w12, #0x2
101dae2f0:	b.ne	0x101dae358
101dae2f4:	ldrb	w14, [x0, #0x59]
101dae2f8:	tbz	w14, #0x0, 0x101dae358
101dae2fc:	ldrb	w14, [x0, #0xdc]
101dae300:	tbnz	w14, #0x0, 0x101dae358
101dae304:	ldr	x14, [x0, #0x8]
101dae308:	cbz	x14, 0x101dae358
101dae30c:	ldp	x14, x15, [x0, #0x98]
101dae310:	cmp	x14, x15
101dae314:	b.le	0x101dae358
101dae318:	sub	x12, x12, #0x1
101dae31c:	ubfx	x12, x12, #0, #8
101dae320:	cmp	w12, #0x1
101dae324:	b.hi	0x101dae358
101dae328:	ldrsw	x12, [x0, #0xc0]
101dae32c:	cmp	w12, #0x0
101dae330:	b.le	0x101dae350
101dae334:	ldp	x14, x15, [x0, #0x28]
101dae338:	add	x14, x15, x14
101dae33c:	ldp	x15, x16, [x0, #0x38]
101dae340:	add	x14, x14, x15
101dae344:	add	x14, x14, x16
101dae348:	cmp	x12, x14
101dae34c:	b.ls	0x101dae358
101dae350:	strb	w13, [x0, #0xdb]
101dae354:	strb	w13, [sp, #0x90]
101dae358:	ldrb	w0, [sp, #0x50]
101dae35c:	ldp	x1, x2, [sp, #0x58]
101dae360:	ldpsw	x3, x4, [sp, #0x68]
101dae364:	ldp	x5, x6, [sp, #0x70]
101dae368:	ldr	x7, [sp, #0x80]
101dae36c:	ldrsw	x8, [sp, #0x88]
101dae370:	ldrb	w9, [sp, #0x8c]
101dae374:	ldrb	w10, [sp, #0x8d]
101dae378:	ldrb	w11, [sp, #0x90]
101dae37c:	ldur	x29, [sp, #-0x8]
101dae380:	ldr	x30, [sp], #0xf0
101dae384:	ret
101dae388:	stp	x0, x1, [sp, #0x8]
101dae38c:	stp	x2, x3, [sp, #0x18]
101dae390:	strb	w4, [sp, #0x28]
101dae394:	strb	w5, [sp, #0x29]
101dae398:	strb	w6, [sp, #0x2a]
101dae39c:	stp	w7, w8, [sp, #0x2c]
101dae3a0:	stp	w9, w10, [sp, #0x34]
101dae3a4:	mov	x3, x30
101dae3a8:	bl	0x10008fe50
101dae3ac:	ldp	x0, x1, [sp, #0x8]
101dae3b0:	ldp	x2, x3, [sp, #0x18]
101dae3b4:	ldrb	w4, [sp, #0x28]
101dae3b8:	ldrb	w5, [sp, #0x29]
101dae3bc:	ldrb	w6, [sp, #0x2a]
101dae3c0:	ldp	w7, w8, [sp, #0x2c]
101dae3c4:	ldp	w9, w10, [sp, #0x34]
101dae3c8:	b	0x101dadfd0
101dae3cc:	udf	#0x0

# ====== 0x101dae3d0  google3/third_party/jetski/model_api/backends/components/continuation/continuation.(*Orchestrator).canResumeOnError ======
101dae3d0:	ldr	x16, [x28, #0x10]
101dae3d4:	cmp	sp, x16
101dae3d8:	b.ls	0x101dae594
101dae3dc:	str	x30, [sp, #-0x30]!
101dae3e0:	stur	x29, [sp, #-0x8]
101dae3e4:	sub	x29, sp, #0x8
101dae3e8:	stp	x1, x2, [sp, #0x40]
101dae3ec:	stp	x3, x4, [sp, #0x50]
101dae3f0:	ldrb	w6, [x0, #0xdc]
101dae3f4:	tbnz	w6, #0x0, 0x101dae400
101dae3f8:	ldr	x6, [x0, #0x8]
101dae3fc:	cbnz	x6, 0x101dae414
101dae400:	mov	x0, xzr
101dae404:	mov	x1, xzr
101dae408:	ldur	x29, [sp, #-0x8]
101dae40c:	ldr	x30, [sp], #0x30
101dae410:	ret
101dae414:	ldrb	w6, [x0, #0x58]
101dae418:	cbz	w6, 0x101dae438
101dae41c:	ldrb	w6, [x0, #0xdb]
101dae420:	tbnz	w6, #0x0, 0x101dae438
101dae424:	mov	x0, xzr
101dae428:	mov	x1, xzr
101dae42c:	ldur	x29, [sp, #-0x8]
101dae430:	ldr	x30, [sp], #0x30
101dae434:	ret
101dae438:	ldp	x6, x7, [x0, #0x98]
101dae43c:	cmp	x6, #0x0
101dae440:	b.le	0x101dae458
101dae444:	cmp	x7, x6
101dae448:	b.gt	0x101dae458
101dae44c:	ldp	x6, x7, [x0, #0xa8]
101dae450:	cmp	x6, x7
101dae454:	b.gt	0x101dae46c
101dae458:	mov	x0, xzr
101dae45c:	mov	x1, xzr
101dae460:	ldur	x29, [sp, #-0x8]
101dae464:	ldr	x30, [sp], #0x30
101dae468:	ret
101dae46c:	stp	x4, x5, [sp, #0x58]
101dae470:	str	x3, [sp, #0x50]
101dae474:	ldr	x1, [x1, #0x28]
101dae478:	mov	x0, x2
101dae47c:	blr	x1
101dae480:	cbnz	x0, 0x101dae580
101dae484:	ldr	x0, [sp, #0x50]
101dae488:	cbnz	x0, 0x101dae494
101dae48c:	orr	x1, xzr, #0x1
101dae490:	b	0x101dae4b0
101dae494:	adrp	x27, 41904 ; 0x10c15e000
101dae498:	add	x27, x27, #0x730
101dae49c:	ldp	x2, x3, [x27]
101dae4a0:	ldr	x1, [sp, #0x58]
101dae4a4:	bl	0x100099120
101dae4a8:	mov	x1, x0
101dae4ac:	ldr	x0, [sp, #0x50]
101dae4b0:	tbnz	w1, #0x0, 0x101dae4cc
101dae4b4:	adrp	x27, 41903 ; 0x10c15d000
101dae4b8:	add	x27, x27, #0xe20
101dae4bc:	ldp	x2, x3, [x27]
101dae4c0:	ldr	x1, [sp, #0x58]
101dae4c4:	bl	0x100099120
101dae4c8:	tbz	w0, #0x0, 0x101dae4e0
101dae4cc:	mov	x0, xzr
101dae4d0:	mov	x1, xzr
101dae4d4:	ldur	x29, [sp, #-0x8]
101dae4d8:	ldr	x30, [sp], #0x30
101dae4dc:	ret
101dae4e0:	ldp	x0, x1, [sp, #0x50]
101dae4e4:	bl	0x101daed80
101dae4e8:	tbnz	w0, #0x0, 0x101dae56c
101dae4ec:	ldr	x0, [sp, #0x60]
101dae4f0:	cbz	x0, 0x101dae558
101dae4f4:	ldr	x2, [x0]
101dae4f8:	ldr	x1, [sp, #0x58]
101dae4fc:	mov	x26, x0
101dae500:	ldr	x0, [sp, #0x50]
101dae504:	blr	x2
101dae508:	tbz	w0, #0x0, 0x101dae544
101dae50c:	mov	x2, #0x5800
101dae510:	movk	x2, #0xf847, lsl #16
101dae514:	movk	x2, #0xd, lsl #32
101dae518:	cmp	x1, x2
101dae51c:	b.le	0x101dae534
101dae520:	mov	x0, xzr
101dae524:	mov	x1, xzr
101dae528:	ldur	x29, [sp, #-0x8]
101dae52c:	ldr	x30, [sp], #0x30
101dae530:	ret
101dae534:	orr	x0, xzr, #0x1
101dae538:	ldur	x29, [sp, #-0x8]
101dae53c:	ldr	x30, [sp], #0x30
101dae540:	ret
101dae544:	mov	x0, xzr
101dae548:	mov	x1, xzr
101dae54c:	ldur	x29, [sp, #-0x8]
101dae550:	ldr	x30, [sp], #0x30
101dae554:	ret
101dae558:	mov	x0, xzr
101dae55c:	mov	x1, xzr
101dae560:	ldur	x29, [sp, #-0x8]
101dae564:	ldr	x30, [sp], #0x30
101dae568:	ret
101dae56c:	mov	x0, xzr
101dae570:	mov	x1, xzr
101dae574:	ldur	x29, [sp, #-0x8]
101dae578:	ldr	x30, [sp], #0x30
101dae57c:	ret
101dae580:	mov	x0, xzr
101dae584:	mov	x1, xzr
101dae588:	ldur	x29, [sp, #-0x8]
101dae58c:	ldr	x30, [sp], #0x30
101dae590:	ret
101dae594:	stp	x0, x1, [sp, #0x8]
101dae598:	stp	x2, x3, [sp, #0x18]
101dae59c:	stp	x4, x5, [sp, #0x28]
101dae5a0:	mov	x3, x30
101dae5a4:	bl	0x10008fe50
101dae5a8:	ldp	x0, x1, [sp, #0x8]
101dae5ac:	ldp	x2, x3, [sp, #0x18]
101dae5b0:	ldp	x4, x5, [sp, #0x28]
101dae5b4:	b	0x101dae3d0
101dae5b8:	udf	#0x0
101dae5bc:	udf	#0x0

# ====== 0x101dae5c0  google3/third_party/jetski/model_api/backends/components/continuation/continuation.(*Orchestrator).EvaluateLegEnd ======
101dae5c0:	ldr	x16, [x28, #0x10]
101dae5c4:	cmp	sp, x16
101dae5c8:	b.ls	0x101dae9e8
101dae5cc:	str	x30, [sp, #-0x70]!
101dae5d0:	stur	x29, [sp, #-0x8]
101dae5d4:	sub	x29, sp, #0x8
101dae5d8:	stp	x3, x4, [sp, #0x90]
101dae5dc:	str	x0, [sp, #0x78]
101dae5e0:	str	x5, [sp, #0xa0]
101dae5e4:	stp	x1, x2, [sp, #0x80]
101dae5e8:	add	x6, sp, #0x40
101dae5ec:	stp	xzr, xzr, [x6]
101dae5f0:	stp	xzr, xzr, [x6, #0x10]
101dae5f4:	cbnz	x3, 0x101dae600
101dae5f8:	orr	x7, xzr, #0x1
101dae5fc:	b	0x101dae638
101dae600:	stp	x3, x4, [sp, #0x90]
101dae604:	adrp	x27, 41904 ; 0x10c15e000
101dae608:	add	x27, x27, #0x730
101dae60c:	ldp	x2, x5, [x27]
101dae610:	mov	x0, x3
101dae614:	mov	x1, x4
101dae618:	mov	x3, x5
101dae61c:	bl	0x100099120
101dae620:	ldp	x1, x2, [sp, #0x80]
101dae624:	ldp	x3, x4, [sp, #0x90]
101dae628:	ldr	x5, [sp, #0xa0]
101dae62c:	add	x6, sp, #0x40
101dae630:	mov	x7, x0
101dae634:	ldr	x0, [sp, #0x78]
101dae638:	tbz	w7, #0x0, 0x101dae800
101dae63c:	ldrb	w7, [x0, #0xdd]
101dae640:	tbz	w7, #0x0, 0x101dae66c
101dae644:	ldrb	w7, [x0, #0x5a]
101dae648:	tbnz	w7, #0x0, 0x101dae66c
101dae64c:	ldrb	w7, [x0, #0xdb]
101dae650:	tbnz	w7, #0x0, 0x101dae66c
101dae654:	ldp	x3, x4, [x0, #0xc8]
101dae658:	cbnz	x3, 0x101dae800
101dae65c:	adrp	x27, 41904 ; 0x10c15e000
101dae660:	add	x27, x27, #0x740
101dae664:	ldp	x3, x4, [x27]
101dae668:	b	0x101dae800
101dae66c:	ldrb	w7, [x0, #0x59]
101dae670:	tbz	w7, #0x0, 0x101dae770
101dae674:	ldrb	w7, [x0, #0xdc]
101dae678:	tbnz	w7, #0x0, 0x101dae770
101dae67c:	ldr	x7, [x0, #0x8]
101dae680:	cbz	x7, 0x101dae770
101dae684:	ldp	x7, x8, [x0, #0x98]
101dae688:	cmp	x7, x8
101dae68c:	b.le	0x101dae770
101dae690:	ldrb	w7, [x0, #0x58]
101dae694:	sub	x7, x7, #0x1
101dae698:	ubfx	x7, x7, #0, #8
101dae69c:	cmp	w7, #0x1
101dae6a0:	b.hi	0x101dae770
101dae6a4:	ldrsw	x7, [x0, #0xc0]
101dae6a8:	nop
101dae6ac:	cmp	w7, #0x0
101dae6b0:	b.le	0x101dae6d0
101dae6b4:	ldp	x8, x9, [x0, #0x28]
101dae6b8:	add	x8, x8, x9
101dae6bc:	ldp	x9, x10, [x0, #0x38]
101dae6c0:	add	x8, x8, x9
101dae6c4:	add	x8, x8, x10
101dae6c8:	cmp	x7, x8
101dae6cc:	b.ls	0x101dae770
101dae6d0:	ldr	x7, [x0, #0x28]
101dae6d4:	ldr	x8, [x0, #0x38]
101dae6d8:	add	x7, x8, x7
101dae6dc:	nop
101dae6e0:	str	x7, [x0, #0x28]
101dae6e4:	ldr	x7, [x0, #0x30]
101dae6e8:	ldr	x8, [x0, #0x40]
101dae6ec:	add	x7, x8, x7
101dae6f0:	str	x7, [x0, #0x30]
101dae6f4:	ldr	x7, [x0, #0xa0]
101dae6f8:	add	x7, x7, #0x1
101dae6fc:	str	x7, [x0, #0xa0]
101dae700:	orr	x7, xzr, #0x1
101dae704:	strb	w7, [x0, #0xd8]
101dae708:	strb	wzr, [x0, #0xdd]
101dae70c:	str	xzr, [x0, #0xc8]
101dae710:	adrp	x27, 42244 ; 0x10c2b2000
101dae714:	ldr	w8, [x27, #0x360]
101dae718:	cbz	w8, 0x101dae728
101dae71c:	ldr	x8, [x0, #0xd0]
101dae720:	bl	0x100091dd0
101dae724:	str	x8, [x25]
101dae728:	str	xzr, [x0, #0xd0]
101dae72c:	add	x8, x0, #0x38
101dae730:	nop
101dae734:	stp	xzr, xzr, [x8]
101dae738:	stp	xzr, xzr, [x8, #0x10]
101dae73c:	str	xzr, [x8, #0x20]
101dae740:	stp	xzr, xzr, [x6]
101dae744:	stp	xzr, xzr, [x6, #0x10]
101dae748:	ldr	x5, [sp, #0x58]
101dae74c:	strb	w7, [sp, #0x40]
101dae750:	mov	x0, x7
101dae754:	mov	x1, xzr
101dae758:	mov	x2, xzr
101dae75c:	mov	x3, xzr
101dae760:	mov	x4, xzr
101dae764:	ldur	x29, [sp, #-0x8]
101dae768:	ldr	x30, [sp], #0x70
101dae76c:	ret
101dae770:	ldrb	w7, [x0, #0xdb]
101dae774:	tbz	w7, #0x0, 0x101dae7d4
101dae778:	nop
101dae77c:	strb	wzr, [x0, #0xdb]
101dae780:	strb	wzr, [x0, #0xdd]
101dae784:	str	xzr, [x0, #0xc8]
101dae788:	adrp	x27, 42244 ; 0x10c2b2000
101dae78c:	ldr	w7, [x27, #0x360]
101dae790:	cbz	w7, 0x101dae7a0
101dae794:	ldr	x7, [x0, #0xd0]
101dae798:	bl	0x100091dd0
101dae79c:	str	x7, [x25]
101dae7a0:	str	xzr, [x0, #0xd0]
101dae7a4:	stp	xzr, xzr, [x6]
101dae7a8:	stp	xzr, xzr, [x6, #0x10]
101dae7ac:	ldr	x5, [sp, #0x58]
101dae7b0:	orr	x2, xzr, #0x1
101dae7b4:	strb	w2, [sp, #0x42]
101dae7b8:	mov	x0, xzr
101dae7bc:	mov	x1, xzr
101dae7c0:	mov	x3, xzr
101dae7c4:	mov	x4, xzr
101dae7c8:	ldur	x29, [sp, #-0x8]
101dae7cc:	ldr	x30, [sp], #0x70
101dae7d0:	ret
101dae7d4:	stp	xzr, xzr, [x6]
101dae7d8:	stp	xzr, xzr, [x6, #0x10]
101dae7dc:	ldr	x5, [sp, #0x58]
101dae7e0:	mov	x0, xzr
101dae7e4:	mov	x1, xzr
101dae7e8:	mov	x2, xzr
101dae7ec:	mov	x3, xzr
101dae7f0:	mov	x4, xzr
101dae7f4:	ldur	x29, [sp, #-0x8]
101dae7f8:	ldr	x30, [sp], #0x70
101dae7fc:	ret
101dae800:	str	x4, [sp, #0x60]
101dae804:	str	x3, [sp, #0x38]
101dae808:	ldr	x6, [x0, #0xa0]
101dae80c:	cmp	x6, #0x0
101dae810:	b.gt	0x101dae81c
101dae814:	ldrb	w6, [x0, #0xdd]
101dae818:	tbz	w6, #0x0, 0x101dae8ac
101dae81c:	ldrb	w6, [x0, #0xdc]
101dae820:	tbnz	w6, #0x0, 0x101dae8ac
101dae824:	mov	x0, x3
101dae828:	mov	x1, x4
101dae82c:	bl	0x101daee20
101dae830:	tbz	w0, #0x0, 0x101dae898
101dae834:	nop
101dae838:	ldr	x6, [sp, #0x78]
101dae83c:	strb	wzr, [x6, #0xdb]
101dae840:	strb	wzr, [x6, #0xdd]
101dae844:	str	xzr, [x6, #0xc8]
101dae848:	adrp	x27, 42244 ; 0x10c2b2000
101dae84c:	ldr	w7, [x27, #0x360]
101dae850:	cbz	w7, 0x101dae860
101dae854:	ldr	x7, [x6, #0xd0]
101dae858:	bl	0x100091dd0
101dae85c:	str	x7, [x25]
101dae860:	str	xzr, [x6, #0xd0]
101dae864:	add	x6, sp, #0x40
101dae868:	stp	xzr, xzr, [x6]
101dae86c:	stp	xzr, xzr, [x6, #0x10]
101dae870:	ldr	x5, [sp, #0x58]
101dae874:	orr	x2, xzr, #0x1
101dae878:	strb	w2, [sp, #0x42]
101dae87c:	mov	x0, xzr
101dae880:	mov	x1, xzr
101dae884:	mov	x3, xzr
101dae888:	mov	x4, xzr
101dae88c:	ldur	x29, [sp, #-0x8]
101dae890:	ldr	x30, [sp], #0x70
101dae894:	ret
101dae898:	ldp	x0, x1, [sp, #0x78]
101dae89c:	ldr	x2, [sp, #0x88]
101dae8a0:	ldr	x3, [sp, #0x38]
101dae8a4:	ldr	x4, [sp, #0x60]
101dae8a8:	ldr	x5, [sp, #0xa0]
101dae8ac:	bl	0x101dae3d0
101dae8b0:	tbz	w0, #0x0, 0x101dae9b4
101dae8b4:	ldr	x6, [sp, #0x78]
101dae8b8:	ldr	x7, [x6, #0xb0]
101dae8bc:	add	x7, x7, #0x1
101dae8c0:	nop
101dae8c4:	str	x7, [x6, #0xb0]
101dae8c8:	ldrb	w7, [x6, #0xdd]
101dae8cc:	tbz	w7, #0x0, 0x101dae904
101dae8d0:	ldr	x4, [sp, #0x38]
101dae8d4:	str	x4, [x6, #0xc8]
101dae8d8:	adrp	x27, 42244 ; 0x10c2b2000
101dae8dc:	ldr	w7, [x27, #0x360]
101dae8e0:	cbnz	w7, 0x101dae8ec
101dae8e4:	ldr	x5, [sp, #0x60]
101dae8e8:	b	0x101dae8fc
101dae8ec:	ldr	x7, [x6, #0xd0]
101dae8f0:	bl	0x100091de0
101dae8f4:	ldr	x5, [sp, #0x60]
101dae8f8:	stp	x5, x7, [x25]
101dae8fc:	str	x5, [x6, #0xd0]
101dae900:	b	0x101dae90c
101dae904:	ldr	x4, [sp, #0x38]
101dae908:	ldr	x5, [sp, #0x60]
101dae90c:	ldr	x7, [x6, #0x28]
101dae910:	ldr	x8, [x6, #0x48]
101dae914:	add	x7, x8, x7
101dae918:	nop
101dae91c:	str	x7, [x6, #0x28]
101dae920:	ldr	x7, [x6, #0x30]
101dae924:	ldr	x8, [x6, #0x50]
101dae928:	add	x7, x8, x7
101dae92c:	str	x7, [x6, #0x30]
101dae930:	ldr	x7, [x6, #0xa0]
101dae934:	add	x7, x7, #0x1
101dae938:	str	x7, [x6, #0xa0]
101dae93c:	orr	x7, xzr, #0x1
101dae940:	strb	w7, [x6, #0xd8]
101dae944:	strb	w7, [x6, #0xdd]
101dae948:	str	x4, [x6, #0xc8]
101dae94c:	adrp	x27, 42244 ; 0x10c2b2000
101dae950:	ldr	w8, [x27, #0x360]
101dae954:	cbz	w8, 0x101dae964
101dae958:	ldr	x8, [x6, #0xd0]
101dae95c:	bl	0x100091de0
101dae960:	stp	x5, x8, [x25]
101dae964:	str	x5, [x6, #0xd0]
101dae968:	add	x6, x6, #0x38
101dae96c:	nop
101dae970:	stp	xzr, xzr, [x6]
101dae974:	stp	xzr, xzr, [x6, #0x10]
101dae978:	str	xzr, [x6, #0x20]
101dae97c:	add	x6, sp, #0x40
101dae980:	stp	xzr, xzr, [x6]
101dae984:	stp	xzr, xzr, [x6, #0x10]
101dae988:	mov	x6, #0x101
101dae98c:	strh	w6, [sp, #0x40]
101dae990:	stp	x1, x4, [sp, #0x48]
101dae994:	str	x5, [sp, #0x58]
101dae998:	ldrb	w0, [sp, #0x40]
101dae99c:	ldrb	w2, [sp, #0x42]
101dae9a0:	mov	x3, x1
101dae9a4:	mov	x1, x7
101dae9a8:	ldur	x29, [sp, #-0x8]
101dae9ac:	ldr	x30, [sp], #0x70
101dae9b0:	ret
101dae9b4:	add	x6, sp, #0x40
101dae9b8:	stp	xzr, xzr, [x6]
101dae9bc:	stp	xzr, xzr, [x6, #0x10]
101dae9c0:	ldr	x4, [sp, #0x38]
101dae9c4:	ldr	x5, [sp, #0x60]
101dae9c8:	stp	x4, x5, [sp, #0x50]
101dae9cc:	mov	x0, xzr
101dae9d0:	mov	x1, xzr
101dae9d4:	mov	x2, xzr
101dae9d8:	mov	x3, xzr
101dae9dc:	ldur	x29, [sp, #-0x8]
101dae9e0:	ldr	x30, [sp], #0x70
101dae9e4:	ret
101dae9e8:	stp	x0, x1, [sp, #0x8]
101dae9ec:	stp	x2, x3, [sp, #0x18]
101dae9f0:	stp	x4, x5, [sp, #0x28]
101dae9f4:	mov	x3, x30
101dae9f8:	bl	0x10008fe50
101dae9fc:	ldp	x0, x1, [sp, #0x8]
101daea00:	ldp	x2, x3, [sp, #0x18]
101daea04:	ldp	x4, x5, [sp, #0x28]
101daea08:	b	0x101dae5c0
101daea0c:	udf	#0x0

# ====== 0x101daea10  google3/third_party/jetski/model_api/backends/components/continuation/continuation.(*Orchestrator).EvaluateDialError ======
101daea10:	ldr	x16, [x28, #0x10]
101daea14:	cmp	sp, x16
101daea18:	b.ls	0x101daeb4c
101daea1c:	str	x30, [sp, #-0x50]!
101daea20:	stur	x29, [sp, #-0x8]
101daea24:	sub	x29, sp, #0x8
101daea28:	stp	x3, x4, [sp, #0x70]
101daea2c:	str	x0, [sp, #0x58]
101daea30:	str	x5, [sp, #0x80]
101daea34:	stp	x1, x2, [sp, #0x60]
101daea38:	cbnz	x3, 0x101daea48
101daea3c:	adrp	x27, 41904 ; 0x10c15e000
101daea40:	add	x27, x27, #0x740
101daea44:	ldp	x3, x4, [x27]
101daea48:	stp	x3, x4, [sp, #0x38]
101daea4c:	mov	x0, x3
101daea50:	mov	x1, x4
101daea54:	bl	0x101daee20
101daea58:	tbz	w0, #0x0, 0x101daeaac
101daea5c:	nop
101daea60:	ldr	x5, [sp, #0x58]
101daea64:	strb	wzr, [x5, #0xdb]
101daea68:	strb	wzr, [x5, #0xdd]
101daea6c:	str	xzr, [x5, #0xc8]
101daea70:	adrp	x27, 42244 ; 0x10c2b2000
101daea74:	ldr	w6, [x27, #0x360]
101daea78:	cbz	w6, 0x101daea88
101daea7c:	ldr	x6, [x5, #0xd0]
101daea80:	bl	0x100091dd0
101daea84:	str	x6, [x25]
101daea88:	str	xzr, [x5, #0xd0]
101daea8c:	mov	x0, xzr
101daea90:	orr	x1, xzr, #0x1
101daea94:	mov	x2, xzr
101daea98:	mov	x3, xzr
101daea9c:	mov	x4, xzr
101daeaa0:	ldur	x29, [sp, #-0x8]
101daeaa4:	ldr	x30, [sp], #0x50
101daeaa8:	ret
101daeaac:	ldp	x0, x1, [sp, #0x58]
101daeab0:	ldr	x2, [sp, #0x68]
101daeab4:	ldp	x3, x4, [sp, #0x38]
101daeab8:	ldr	x5, [sp, #0x80]
101daeabc:	bl	0x101dae3d0
101daeac0:	tbz	w0, #0x0, 0x101daeb30
101daeac4:	ldr	x5, [sp, #0x58]
101daeac8:	ldr	x6, [x5, #0xb0]
101daeacc:	add	x6, x6, #0x1
101daead0:	nop
101daead4:	str	x6, [x5, #0xb0]
101daead8:	ldrb	w6, [x5, #0xdd]
101daeadc:	tbz	w6, #0x0, 0x101daeb14
101daeae0:	ldr	x3, [sp, #0x38]
101daeae4:	str	x3, [x5, #0xc8]
101daeae8:	adrp	x27, 42244 ; 0x10c2b2000
101daeaec:	ldr	w6, [x27, #0x360]
101daeaf0:	cbnz	w6, 0x101daeafc
101daeaf4:	ldr	x4, [sp, #0x40]
101daeaf8:	b	0x101daeb0c
101daeafc:	ldr	x6, [x5, #0xd0]
101daeb00:	bl	0x100091de0
101daeb04:	ldr	x4, [sp, #0x40]
101daeb08:	stp	x4, x6, [x25]
101daeb0c:	str	x4, [x5, #0xd0]
101daeb10:	b	0x101daeb18
101daeb14:	ldp	x3, x4, [sp, #0x38]
101daeb18:	orr	x0, xzr, #0x1
101daeb1c:	mov	x2, x1
101daeb20:	mov	x1, xzr
101daeb24:	ldur	x29, [sp, #-0x8]
101daeb28:	ldr	x30, [sp], #0x50
101daeb2c:	ret
101daeb30:	mov	x0, xzr
101daeb34:	mov	x1, xzr
101daeb38:	mov	x2, xzr
101daeb3c:	ldp	x3, x4, [sp, #0x38]
101daeb40:	ldur	x29, [sp, #-0x8]
101daeb44:	ldr	x30, [sp], #0x50
101daeb48:	ret
101daeb4c:	stp	x0, x1, [sp, #0x8]
101daeb50:	stp	x2, x3, [sp, #0x18]
101daeb54:	stp	x4, x5, [sp, #0x28]
101daeb58:	mov	x3, x30
101daeb5c:	bl	0x10008fe50
101daeb60:	ldp	x0, x1, [sp, #0x8]
101daeb64:	ldp	x2, x3, [sp, #0x18]
101daeb68:	ldp	x4, x5, [sp, #0x28]
101daeb6c:	b	0x101daea10

# ====== 0x101daeb70  google3/third_party/jetski/model_api/backends/components/continuation/continuation.SleepForMidStreamRetry ======
101daeb70:	ldr	x16, [x28, #0x10]
101daeb74:	sub	x17, sp, #0x30
101daeb78:	cmp	x17, x16
101daeb7c:	b.ls	0x101daed58
101daeb80:	str	x30, [sp, #-0xb0]!
101daeb84:	stur	x29, [sp, #-0x8]
101daeb88:	sub	x29, sp, #0x8
101daeb8c:	str	xzr, [sp, #0xa0]
101daeb90:	stp	x2, x3, [sp, #0xc8]
101daeb94:	str	x4, [sp, #0xd8]
101daeb98:	stp	x0, x1, [sp, #0xb8]
101daeb9c:	strb	wzr, [sp, #0x47]
101daeba0:	stp	xzr, xzr, [sp, #0x58]
101daeba4:	ldr	x2, [x0, #0x28]
101daeba8:	mov	x0, x1
101daebac:	blr	x2
101daebb0:	cbnz	x0, 0x101daed24
101daebb4:	ldr	x2, [sp, #0xd0]
101daebb8:	cmp	x2, #0x0
101daebbc:	b.le	0x101daec2c
101daebc0:	ldr	x3, [sp, #0xc8]
101daebc4:	sub	x3, x3, #0x1
101daebc8:	cmp	x3, #0x0
101daebcc:	csel	x3, x3, xzr, gt
101daebd0:	cmp	x3, #0x6
101daebd4:	orr	x4, xzr, #0x6
101daebd8:	csel	x3, x4, x3, gt
101daebdc:	lsl	x2, x2, x3
101daebe0:	mov	x3, #0xf200
101daebe4:	movk	x3, #0x2a05, lsl #16
101daebe8:	movk	x3, #0x1, lsl #32
101daebec:	cmp	x2, x3
101daebf0:	mov	x3, #0xf200
101daebf4:	movk	x3, #0x2a05, lsl #16
101daebf8:	movk	x3, #0x1, lsl #32
101daebfc:	csel	x2, x3, x2, gt
101daec00:	add	x3, x2, x2, lsr #63
101daec04:	asr	x1, x3, #1
101daec08:	cmp	x1, #0x0
101daec0c:	b.le	0x101daec30
101daec10:	str	x3, [sp, #0x50]
101daec14:	adrp	x27, 41902 ; 0x10c15c000
101daec18:	ldr	x0, [x27, #0x6d0]
101daec1c:	bl	0x1002852c0
101daec20:	ldr	x2, [sp, #0x50]
101daec24:	add	x2, x0, x2, asr #1
101daec28:	b	0x101daec30
101daec2c:	mov	x2, xzr
101daec30:	ldr	x3, [sp, #0xd8]
101daec34:	cmp	x3, x2
101daec38:	csel	x0, x3, x2, gt
101daec3c:	cmp	x0, #0x0
101daec40:	b.le	0x101daed0c
101daec44:	bl	0x1000b0670
101daec48:	str	x0, [sp, #0x68]
101daec4c:	adrp	x1, 2 ; 0x101db0000
101daec50:	add	x1, x1, #0x540
101daec54:	stp	x1, x0, [sp, #0x90]
101daec58:	add	x1, sp, #0x90
101daec5c:	str	x1, [sp, #0xa0]
101daec60:	orr	x1, xzr, #0x1
101daec64:	strb	w1, [sp, #0x47]
101daec68:	ldr	x1, [sp, #0xb8]
101daec6c:	ldr	x1, [x1, #0x20]
101daec70:	ldr	x0, [sp, #0xc0]
101daec74:	blr	x1
101daec78:	ldr	x1, [sp, #0x68]
101daec7c:	ldr	x1, [x1]
101daec80:	add	x2, sp, #0x70
101daec84:	stp	xzr, xzr, [x2]
101daec88:	stp	xzr, xzr, [x2, #0x10]
101daec8c:	str	x0, [sp, #0x80]
101daec90:	str	x1, [sp, #0x70]
101daec94:	add	x0, sp, #0x70
101daec98:	add	x1, sp, #0x48
101daec9c:	mov	x2, xzr
101daeca0:	mov	x3, xzr
101daeca4:	orr	x4, xzr, #0x2
101daeca8:	orr	x5, xzr, #0x1
101daecac:	bl	0x100063570
101daecb0:	cbnz	x0, 0x101daecd8
101daecb4:	stp	xzr, xzr, [sp, #0x58]
101daecb8:	strb	wzr, [sp, #0x47]
101daecbc:	ldr	x26, [sp, #0xa0]
101daecc0:	ldr	x0, [x26]
101daecc4:	blr	x0
101daecc8:	ldp	x0, x1, [sp, #0x58]
101daeccc:	ldur	x29, [sp, #-0x8]
101daecd0:	ldr	x30, [sp], #0xb0
101daecd4:	ret
101daecd8:	ldr	x1, [sp, #0xb8]
101daecdc:	ldr	x1, [x1, #0x28]
101daece0:	ldr	x0, [sp, #0xc0]
101daece4:	blr	x1
101daece8:	stp	x0, x1, [sp, #0x58]
101daecec:	strb	wzr, [sp, #0x47]
101daecf0:	ldr	x26, [sp, #0xa0]
101daecf4:	ldr	x1, [x26]
101daecf8:	blr	x1
101daecfc:	ldp	x0, x1, [sp, #0x58]
101daed00:	ldur	x29, [sp, #-0x8]
101daed04:	ldr	x30, [sp], #0xb0
101daed08:	ret
101daed0c:	stp	xzr, xzr, [sp, #0x58]
101daed10:	mov	x0, xzr
101daed14:	mov	x1, xzr
101daed18:	ldur	x29, [sp, #-0x8]
101daed1c:	ldr	x30, [sp], #0xb0
101daed20:	ret
101daed24:	ldr	x1, [sp, #0xb8]
101daed28:	ldr	x1, [x1, #0x28]
101daed2c:	ldr	x0, [sp, #0xc0]
101daed30:	blr	x1
101daed34:	stp	x0, x1, [sp, #0x58]
101daed38:	ldur	x29, [sp, #-0x8]
101daed3c:	ldr	x30, [sp], #0xb0
101daed40:	ret
101daed44:	bl	0x10004cdc0
101daed48:	ldp	x0, x1, [sp, #0x58]
101daed4c:	ldur	x29, [sp, #-0x8]
101daed50:	ldr	x30, [sp], #0xb0
101daed54:	ret
101daed58:	stp	x0, x1, [sp, #0x8]
101daed5c:	stp	x2, x3, [sp, #0x18]
101daed60:	str	x4, [sp, #0x28]
101daed64:	mov	x3, x30
101daed68:	bl	0x10008fe50
101daed6c:	ldp	x0, x1, [sp, #0x8]
101daed70:	ldp	x2, x3, [sp, #0x18]
101daed74:	ldr	x4, [sp, #0x28]
101daed78:	b	0x101daeb70
101daed7c:	udf	#0x0

# ====== 0x101daed80  google3/third_party/jetski/model_api/backends/components/continuation/continuation.isResourceExhaustedError ======
101daed80:	ldr	x16, [x28, #0x10]
101daed84:	cmp	sp, x16
101daed88:	b.ls	0x101daee0c
101daed8c:	str	x30, [sp, #-0x20]!
101daed90:	stur	x29, [sp, #-0x8]
101daed94:	sub	x29, sp, #0x8
101daed98:	stp	x0, x1, [sp, #0x28]
101daed9c:	bl	0x1006645a0
101daeda0:	tbz	w1, #0x0, 0x101daedd4
101daeda4:	cbz	x0, 0x101daedb8
101daeda8:	ldr	x2, [x0]
101daedac:	cbz	x2, 0x101daedb8
101daedb0:	ldrsw	x2, [x2, #0x8]
101daedb4:	b	0x101daedbc
101daedb8:	mov	x2, xzr
101daedbc:	cmp	w2, #0x8
101daedc0:	b.ne	0x101daedd4
101daedc4:	orr	x0, xzr, #0x1
101daedc8:	ldur	x29, [sp, #-0x8]
101daedcc:	ldr	x30, [sp], #0x20
101daedd0:	ret
101daedd4:	ldp	x0, x1, [sp, #0x28]
101daedd8:	bl	0x100660f20
101daeddc:	tbz	w1, #0x0, 0x101daedec
101daede0:	bl	0x1006618c0
101daede4:	cmp	w0, #0x8
101daede8:	b.eq	0x101daedfc
101daedec:	mov	x0, xzr
101daedf0:	ldur	x29, [sp, #-0x8]
101daedf4:	ldr	x30, [sp], #0x20
101daedf8:	ret
101daedfc:	orr	x0, xzr, #0x1
101daee00:	ldur	x29, [sp, #-0x8]
101daee04:	ldr	x30, [sp], #0x20
101daee08:	ret
101daee0c:	stp	x0, x1, [sp, #0x8]
101daee10:	mov	x3, x30
101daee14:	bl	0x10008fe50
101daee18:	ldp	x0, x1, [sp, #0x8]
101daee1c:	b	0x101daed80

# ====== 0x101daee20  google3/third_party/jetski/model_api/backends/components/continuation/continuation.isContinuationBudgetExhaustedError ======
101daee20:	ldr	x16, [x28, #0x10]
101daee24:	cmp	sp, x16
101daee28:	b.ls	0x101daef60
101daee2c:	str	x30, [sp, #-0x40]!
101daee30:	stur	x29, [sp, #-0x8]
101daee34:	sub	x29, sp, #0x8
101daee38:	stp	x0, x1, [sp, #0x48]
101daee3c:	cbz	x0, 0x101daef50
101daee40:	stp	x0, x1, [sp, #0x48]
101daee44:	bl	0x1006645a0
101daee48:	tbz	w1, #0x0, 0x101daee68
101daee4c:	cbz	x0, 0x101daee60
101daee50:	ldr	x1, [x0]
101daee54:	cbz	x1, 0x101daee60
101daee58:	ldrsw	x1, [x1, #0x8]
101daee5c:	b	0x101daee84
101daee60:	mov	x1, xzr
101daee64:	b	0x101daee84
101daee68:	ldp	x0, x1, [sp, #0x48]
101daee6c:	bl	0x100660f20
101daee70:	tbnz	w1, #0x0, 0x101daee7c
101daee74:	orr	x0, xzr, #0x2
101daee78:	b	0x101daee80
101daee7c:	bl	0x1006618c0
101daee80:	mov	x1, x0
101daee84:	orr	x1, x1, #0x8
101daee88:	cmp	w1, #0xb
101daee8c:	b.ne	0x101daef40
101daee90:	ldr	x1, [sp, #0x48]
101daee94:	ldr	x1, [x1, #0x18]
101daee98:	ldr	x0, [sp, #0x50]
101daee9c:	blr	x1
101daeea0:	bl	0x100131420
101daeea4:	stp	x1, x0, [sp, #0x28]
101daeea8:	nop
101daeeac:	adrp	x2, 5678 ; 0x1033dc000
101daeeb0:	add	x2, x2, #0x532
101daeeb4:	mov	x3, #0x11
101daeeb8:	bl	0x100012b50
101daeebc:	tbz	x0, #0x3f, 0x101daeec8
101daeec0:	mov	x4, xzr
101daeec4:	b	0x101daeee4
101daeec8:	ldp	x1, x0, [sp, #0x28]
101daeecc:	adrp	x2, 5822 ; 0x10346c000
101daeed0:	add	x2, x2, #0x554
101daeed4:	mov	x3, #0x1a
101daeed8:	bl	0x100012b50
101daeedc:	lsr	x4, x0, #63
101daeee0:	eor	x4, x4, #0x1
101daeee4:	tbz	w4, #0x0, 0x101daeef0
101daeee8:	orr	x0, xzr, #0x1
101daeeec:	b	0x101daef34
101daeef0:	nop
101daeef4:	ldp	x1, x0, [sp, #0x28]
101daeef8:	adrp	x2, 6047 ; 0x10354d000
101daeefc:	add	x2, x2, #0xadd
101daef00:	mov	x3, #0x42
101daef04:	bl	0x100012b50
101daef08:	tbnz	x0, #0x3f, 0x101daef14
101daef0c:	orr	x0, xzr, #0x1
101daef10:	b	0x101daef34
101daef14:	nop
101daef18:	ldp	x1, x0, [sp, #0x28]
101daef1c:	adrp	x2, 5926 ; 0x1034d4000
101daef20:	add	x2, x2, #0xcf4
101daef24:	mov	x3, #0x26
101daef28:	bl	0x100012b50
101daef2c:	lsr	x4, x0, #63
101daef30:	eor	x0, x4, #0x1
101daef34:	ldur	x29, [sp, #-0x8]
101daef38:	ldr	x30, [sp], #0x40
101daef3c:	ret
101daef40:	mov	x0, xzr
101daef44:	ldur	x29, [sp, #-0x8]
101daef48:	ldr	x30, [sp], #0x40
101daef4c:	ret
101daef50:	mov	x0, xzr
101daef54:	ldur	x29, [sp, #-0x8]
101daef58:	ldr	x30, [sp], #0x40
101daef5c:	ret
101daef60:	stp	x0, x1, [sp, #0x8]
101daef64:	mov	x3, x30
101daef68:	bl	0x10008fe50
101daef6c:	ldp	x0, x1, [sp, #0x8]
101daef70:	b	0x101daee20
101daef74:	udf	#0x0
101daef78:	udf	#0x0
101daef7c:	udf	#0x0

# ====== 0x101daef80  google3/third_party/jetski/model_api/backends/components/continuation/continuation.CopyReflectFieldsExcept ======
101daef80:	ldr	x16, [x28, #0x10]
101daef84:	cmp	sp, x16
101daef88:	b.ls	0x101daf0d0
101daef8c:	str	x30, [sp, #-0x60]!
101daef90:	stur	x29, [sp, #-0x8]
101daef94:	sub	x29, sp, #0x8
101daef98:	stp	x0, x1, [sp, #0x68]
101daef9c:	stp	x2, x3, [sp, #0x78]
101daefa0:	str	x4, [sp, #0x88]
101daefa4:	cbz	x0, 0x101daf0c4
101daefa8:	cbz	x2, 0x101daf0c4
101daefac:	str	x1, [sp, #0x70]
101daefb0:	str	x4, [sp, #0x88]
101daefb4:	str	x0, [sp, #0x68]
101daefb8:	stp	x2, x3, [sp, #0x78]
101daefbc:	stp	x5, x6, [sp, #0x90]
101daefc0:	orr	x0, xzr, #0x30
101daefc4:	adrp	x1, 27315 ; 0x108861000
101daefc8:	add	x1, x1, #0x1b0
101daefcc:	orr	x2, xzr, #0x1
101daefd0:	bl	0x100022750
101daefd4:	adrp	x3, 2 ; 0x101db0000
101daefd8:	add	x3, x3, #0x580
101daefdc:	str	x3, [x0]
101daefe0:	ldp	x3, x4, [sp, #0x90]
101daefe4:	stp	x3, x4, [x0, #0x10]
101daefe8:	adrp	x27, 42244 ; 0x10c2b2000
101daefec:	ldr	w3, [x27, #0x360]
101daeff0:	cbnz	w3, 0x101daf000
101daeff4:	ldr	x2, [sp, #0x88]
101daeff8:	ldr	x3, [sp, #0x70]
101daeffc:	b	0x101daf010
101daf000:	bl	0x100091de0
101daf004:	ldr	x2, [sp, #0x88]
101daf008:	ldr	x3, [sp, #0x70]
101daf00c:	stp	x2, x3, [x25]
101daf010:	str	x2, [x0, #0x8]
101daf014:	ldr	x2, [sp, #0x68]
101daf018:	stp	x2, x3, [x0, #0x20]
101daf01c:	ldr	x2, [sp, #0x78]
101daf020:	ldr	x2, [x2, #0x70]
101daf024:	mov	x1, x0
101daf028:	ldr	x0, [sp, #0x80]
101daf02c:	blr	x2
101daf030:	ldr	x2, [sp, #0x78]
101daf034:	ldr	x2, [x2, #0x30]
101daf038:	ldr	x0, [sp, #0x80]
101daf03c:	blr	x2
101daf040:	cbz	x1, 0x101daf0b8
101daf044:	cbnz	x0, 0x101daf058
101daf048:	mov	x0, xzr
101daf04c:	mov	x1, xzr
101daf050:	mov	x2, xzr
101daf054:	b	0x101daf098
101daf058:	str	x1, [sp, #0x40]
101daf05c:	str	x0, [sp, #0x50]
101daf060:	adrp	x0, 42239 ; 0x10c2ae000
101daf064:	add	x0, x0, #0x780
101daf068:	mov	x2, xzr
101daf06c:	mov	x3, x1
101daf070:	adrp	x4, 26189 ; 0x1083fc000
101daf074:	add	x4, x4, #0xe48
101daf078:	bl	0x10008c680
101daf07c:	str	x0, [sp, #0x48]
101daf080:	stp	x1, x2, [sp, #0x30]
101daf084:	ldr	x1, [sp, #0x50]
101daf088:	ldr	x2, [sp, #0x40]
101daf08c:	bl	0x1000922c0
101daf090:	ldp	x1, x0, [sp, #0x30]
101daf094:	ldr	x2, [sp, #0x48]
101daf098:	ldr	x4, [sp, #0x68]
101daf09c:	ldr	x4, [x4, #0x80]
101daf0a0:	mov	x3, x0
101daf0a4:	ldr	x0, [sp, #0x70]
101daf0a8:	mov	x5, x1
101daf0ac:	mov	x1, x2
101daf0b0:	mov	x2, x5
101daf0b4:	blr	x4
101daf0b8:	ldur	x29, [sp, #-0x8]
101daf0bc:	ldr	x30, [sp], #0x60
101daf0c0:	ret
101daf0c4:	ldur	x29, [sp, #-0x8]
101daf0c8:	ldr	x30, [sp], #0x60
101daf0cc:	ret
101daf0d0:	stp	x0, x1, [sp, #0x8]
101daf0d4:	stp	x2, x3, [sp, #0x18]
101daf0d8:	stp	x4, x5, [sp, #0x28]
101daf0dc:	str	x6, [sp, #0x38]
101daf0e0:	mov	x3, x30
101daf0e4:	bl	0x10008fe50
101daf0e8:	ldp	x0, x1, [sp, #0x8]
101daf0ec:	ldp	x2, x3, [sp, #0x18]
101daf0f0:	ldp	x4, x5, [sp, #0x28]
101daf0f4:	ldr	x6, [sp, #0x38]
101daf0f8:	b	0x101daef80
101daf0fc:	udf	#0x0

# ====== 0x101daf100  google3/third_party/jetski/model_api/backends/components/continuation/continuation.CloneCCPARequestWithContinuationToken ======
101daf100:	ldr	x16, [x28, #0x10]
101daf104:	cmp	sp, x16
101daf108:	b.ls	0x101daf228
101daf10c:	str	x30, [sp, #-0x80]!
101daf110:	stur	x29, [sp, #-0x8]
101daf114:	sub	x29, sp, #0x8
101daf118:	str	x3, [sp, #0xa0]
101daf11c:	stp	x0, x1, [sp, #0x88]
101daf120:	str	x2, [sp, #0x98]
101daf124:	cbz	x0, 0x101daf130
101daf128:	ldr	x6, [x0, #0x28]
101daf12c:	b	0x101daf134
101daf130:	mov	x6, xzr
101daf134:	mov	x0, x6
101daf138:	mov	x1, x3
101daf13c:	mov	x2, x4
101daf140:	mov	x3, x5
101daf144:	bl	0x101daf250
101daf148:	str	x0, [sp, #0x70]
101daf14c:	adrp	x0, 28685 ; 0x108dbc000
101daf150:	add	x0, x0, #0xd28
101daf154:	bl	0x100021410
101daf158:	ldr	x4, [sp, #0x98]
101daf15c:	str	x4, [x0, #0x20]
101daf160:	adrp	x27, 42243 ; 0x10c2b2000
101daf164:	ldr	w4, [x27, #0x360]
101daf168:	cbnz	w4, 0x101daf178
101daf16c:	ldr	x1, [sp, #0x90]
101daf170:	ldr	x2, [sp, #0x70]
101daf174:	b	0x101daf188
101daf178:	bl	0x100091de0
101daf17c:	ldr	x1, [sp, #0x90]
101daf180:	ldr	x2, [sp, #0x70]
101daf184:	stp	x1, x2, [x25]
101daf188:	str	x1, [x0, #0x18]
101daf18c:	str	x2, [x0, #0x28]
101daf190:	ldr	x1, [sp, #0x88]
101daf194:	cbz	x1, 0x101daf21c
101daf198:	str	x0, [sp, #0x58]
101daf19c:	bl	0x100c10d40
101daf1a0:	str	x0, [sp, #0x50]
101daf1a4:	str	x1, [sp, #0x68]
101daf1a8:	ldr	x0, [sp, #0x88]
101daf1ac:	bl	0x100c10d40
101daf1b0:	str	x0, [sp, #0x48]
101daf1b4:	str	x1, [sp, #0x60]
101daf1b8:	orr	x0, xzr, #0x20
101daf1bc:	adrp	x1, 26283 ; 0x10845a000
101daf1c0:	add	x1, x1, #0xfa8
101daf1c4:	orr	x2, xzr, #0x1
101daf1c8:	bl	0x100022410
101daf1cc:	adrp	x1, 5520 ; 0x10333f000
101daf1d0:	add	x1, x1, #0xc78
101daf1d4:	mov	x2, #0xa
101daf1d8:	stp	x1, x2, [x0]
101daf1dc:	adrp	x1, 5451 ; 0x1032fa000
101daf1e0:	add	x1, x1, #0xe3c
101daf1e4:	orr	x2, xzr, #0x7
101daf1e8:	stp	x1, x2, [x0, #0x10]
101daf1ec:	ldr	x1, [sp, #0x68]
101daf1f0:	ldr	x2, [sp, #0x48]
101daf1f4:	ldr	x3, [sp, #0x60]
101daf1f8:	mov	x4, x0
101daf1fc:	orr	x5, xzr, #0x2
101daf200:	mov	x6, x5
101daf204:	ldr	x0, [sp, #0x50]
101daf208:	bl	0x101daef80
101daf20c:	ldr	x0, [sp, #0x58]
101daf210:	ldur	x29, [sp, #-0x8]
101daf214:	ldr	x30, [sp], #0x80
101daf218:	ret
101daf21c:	ldur	x29, [sp, #-0x8]
101daf220:	ldr	x30, [sp], #0x80
101daf224:	ret
101daf228:	stp	x0, x1, [sp, #0x8]
101daf22c:	stp	x2, x3, [sp, #0x18]
101daf230:	stp	x4, x5, [sp, #0x28]
101daf234:	mov	x3, x30
101daf238:	bl	0x10008fe50
101daf23c:	ldp	x0, x1, [sp, #0x8]
101daf240:	ldp	x2, x3, [sp, #0x18]
101daf244:	ldp	x4, x5, [sp, #0x28]
101daf248:	b	0x101daf100
101daf24c:	udf	#0x0

# ====== 0x101daf250  google3/third_party/jetski/model_api/backends/components/continuation/continuation.cloneMasterGenerateContentRequestWithContinuationToken ======
101daf250:	ldr	x16, [x28, #0x10]
101daf254:	sub	x17, sp, #0x10
101daf258:	cmp	x17, x16
101daf25c:	b.ls	0x101daf4c4
101daf260:	str	x30, [sp, #-0x90]!
101daf264:	stur	x29, [sp, #-0x8]
101daf268:	sub	x29, sp, #0x8
101daf26c:	str	x1, [sp, #0xa0]
101daf270:	str	x0, [sp, #0x98]
101daf274:	cbz	x1, 0x101daf2e0
101daf278:	cbnz	x2, 0x101daf290
101daf27c:	adrp	x3, 42239 ; 0x10c2ae000
101daf280:	add	x3, x3, #0x780
101daf284:	mov	x4, xzr
101daf288:	mov	x5, xzr
101daf28c:	b	0x101daf2c4
101daf290:	stp	x1, x2, [sp, #0xa0]
101daf294:	adrp	x0, 42239 ; 0x10c2ae000
101daf298:	add	x0, x0, #0x780
101daf29c:	mov	x1, x2
101daf2a0:	mov	x2, xzr
101daf2a4:	mov	x3, x1
101daf2a8:	adrp	x4, 26189 ; 0x1083fc000
101daf2ac:	add	x4, x4, #0xe48
101daf2b0:	bl	0x10008c680
101daf2b4:	mov	x3, x0
101daf2b8:	mov	x4, x1
101daf2bc:	mov	x5, x2
101daf2c0:	ldp	x1, x2, [sp, #0xa0]
101daf2c4:	str	x3, [sp, #0x68]
101daf2c8:	stp	x4, x5, [sp, #0x48]
101daf2cc:	mov	x0, x3
101daf2d0:	bl	0x1000922c0
101daf2d4:	ldp	x1, x2, [sp, #0x48]
101daf2d8:	ldr	x3, [sp, #0x68]
101daf2dc:	b	0x101daf2ec
101daf2e0:	mov	x1, xzr
101daf2e4:	mov	x2, xzr
101daf2e8:	mov	x3, xzr
101daf2ec:	str	x3, [sp, #0x68]
101daf2f0:	stp	x1, x2, [sp, #0x48]
101daf2f4:	adrp	x0, 28953 ; 0x108ec8000
101daf2f8:	add	x0, x0, #0x8f8
101daf2fc:	bl	0x100021410
101daf300:	ldp	x1, x2, [sp, #0x48]
101daf304:	stp	x1, x2, [x0, #0x118]
101daf308:	adrp	x27, 42243 ; 0x10c2b2000
101daf30c:	ldr	w1, [x27, #0x360]
101daf310:	cbnz	w1, 0x101daf31c
101daf314:	ldr	x1, [sp, #0x68]
101daf318:	b	0x101daf328
101daf31c:	bl	0x100091dd0
101daf320:	ldr	x1, [sp, #0x68]
101daf324:	str	x1, [x25]
101daf328:	str	x1, [x0, #0x110]
101daf32c:	ldr	x1, [sp, #0x98]
101daf330:	cbz	x1, 0x101daf4a0
101daf334:	str	x0, [sp, #0x70]
101daf338:	bl	0x100bf4f00
101daf33c:	str	x0, [sp, #0x60]
101daf340:	str	x1, [sp, #0x80]
101daf344:	ldr	x0, [sp, #0x98]
101daf348:	bl	0x100bf4f00
101daf34c:	str	x0, [sp, #0x58]
101daf350:	str	x1, [sp, #0x78]
101daf354:	mov	x0, #0x50
101daf358:	adrp	x1, 26283 ; 0x10845a000
101daf35c:	add	x1, x1, #0xff0
101daf360:	orr	x2, xzr, #0x1
101daf364:	bl	0x100022e60
101daf368:	adrp	x1, 5474 ; 0x103311000
101daf36c:	add	x1, x1, #0x76a
101daf370:	orr	x2, xzr, #0x8
101daf374:	stp	x1, x2, [x0]
101daf378:	adrp	x1, 5421 ; 0x1032dc000
101daf37c:	add	x1, x1, #0x61f
101daf380:	mov	x6, #0x5
101daf384:	stp	x1, x6, [x0, #0x10]
101daf388:	adrp	x1, 5694 ; 0x1033ed000
101daf38c:	add	x1, x1, #0xbeb
101daf390:	mov	x2, #0x12
101daf394:	stp	x1, x2, [x0, #0x20]
101daf398:	adrp	x1, 5677 ; 0x1033dc000
101daf39c:	add	x1, x1, #0x543
101daf3a0:	mov	x3, #0x11
101daf3a4:	stp	x1, x3, [x0, #0x30]
101daf3a8:	adrp	x1, 5694 ; 0x1033ed000
101daf3ac:	add	x1, x1, #0xbfd
101daf3b0:	stp	x1, x2, [x0, #0x40]
101daf3b4:	ldr	x1, [sp, #0x80]
101daf3b8:	ldr	x2, [sp, #0x58]
101daf3bc:	ldr	x3, [sp, #0x78]
101daf3c0:	mov	x4, x0
101daf3c4:	mov	x5, x6
101daf3c8:	ldr	x0, [sp, #0x60]
101daf3cc:	bl	0x101daef80
101daf3d0:	ldr	x1, [sp, #0x98]
101daf3d4:	ldp	x2, x3, [x1, #0x28]
101daf3d8:	ldr	x4, [x1, #0x38]
101daf3dc:	ldr	x0, [sp, #0x70]
101daf3e0:	stp	x3, x4, [x0, #0x30]
101daf3e4:	adrp	x27, 42243 ; 0x10c2b2000
101daf3e8:	ldr	w3, [x27, #0x360]
101daf3ec:	cbz	w3, 0x101daf3fc
101daf3f0:	ldr	x3, [x0, #0x28]
101daf3f4:	bl	0x100091de0
101daf3f8:	stp	x2, x3, [x25]
101daf3fc:	str	x2, [x0, #0x28]
101daf400:	ldp	x2, x3, [x1, #0x60]
101daf404:	ldr	x4, [x1, #0x70]
101daf408:	stp	x3, x4, [x0, #0x68]
101daf40c:	adrp	x27, 42243 ; 0x10c2b2000
101daf410:	ldr	w3, [x27, #0x360]
101daf414:	cbz	w3, 0x101daf424
101daf418:	ldr	x3, [x0, #0x60]
101daf41c:	bl	0x100091de0
101daf420:	stp	x2, x3, [x25]
101daf424:	str	x2, [x0, #0x60]
101daf428:	ldr	x2, [x1, #0x40]
101daf42c:	adrp	x27, 42243 ; 0x10c2b2000
101daf430:	ldr	w3, [x27, #0x360]
101daf434:	cbz	w3, 0x101daf444
101daf438:	ldr	x3, [x0, #0x40]
101daf43c:	bl	0x100091de0
101daf440:	stp	x2, x3, [x25]
101daf444:	str	x2, [x0, #0x40]
101daf448:	ldr	x1, [x1, #0xa8]
101daf44c:	cbz	x1, 0x101daf494
101daf450:	adrp	x0, 29096 ; 0x108f57000
101daf454:	add	x0, x0, #0x268
101daf458:	bl	0x1003f8d20
101daf45c:	adrp	x2, 29096 ; 0x108f57000
101daf460:	add	x2, x2, #0x268
101daf464:	cmp	x0, x2
101daf468:	b.ne	0x101daf4ac
101daf46c:	adrp	x27, 42243 ; 0x10c2b2000
101daf470:	ldr	w2, [x27, #0x360]
101daf474:	cbnz	w2, 0x101daf480
101daf478:	ldr	x0, [sp, #0x70]
101daf47c:	b	0x101daf490
101daf480:	ldr	x0, [sp, #0x70]
101daf484:	ldr	x2, [x0, #0xa8]
101daf488:	bl	0x100091de0
101daf48c:	stp	x1, x2, [x25]
101daf490:	str	x1, [x0, #0xa8]
101daf494:	ldur	x29, [sp, #-0x8]
101daf498:	ldr	x30, [sp], #0x90
101daf49c:	ret
101daf4a0:	ldur	x29, [sp, #-0x8]
101daf4a4:	ldr	x30, [sp], #0x90
101daf4a8:	ret
101daf4ac:	adrp	x1, 24230 ; 0x107c55000
101daf4b0:	add	x1, x1, #0x930
101daf4b4:	adrp	x2, 26572 ; 0x10857b000
101daf4b8:	add	x2, x2, #0x940
101daf4bc:	bl	0x10001d830
101daf4c0:	nop
101daf4c4:	stp	x0, x1, [sp, #0x8]
101daf4c8:	stp	x2, x3, [sp, #0x18]
101daf4cc:	mov	x3, x30
101daf4d0:	bl	0x10008fe50
101daf4d4:	ldp	x0, x1, [sp, #0x8]
101daf4d8:	ldp	x2, x3, [sp, #0x18]
101daf4dc:	b	0x101daf250

# ====== 0x101daf4e0  google3/third_party/jetski/model_api/backends/components/continuation/continuation.(*MasterStreamTracker).RecordResponse ======
101daf4e0:	ldr	x16, [x28, #0x10]
101daf4e4:	sub	x17, sp, #0xd0
101daf4e8:	cmp	x17, x16
101daf4ec:	b.ls	0x101daf9f0
101daf4f0:	sub	x20, sp, #0x150
101daf4f4:	stp	x29, x30, [x20, #-0x8]
101daf4f8:	mov	sp, x20
101daf4fc:	sub	x29, sp, #0x8
101daf500:	cbz	x1, 0x101daf78c
101daf504:	ldp	x14, x15, [x1, #0x10]
101daf508:	cbz	x15, 0x101daf52c
101daf50c:	str	x15, [x0, #0xf8]
101daf510:	adrp	x27, 42243 ; 0x10c2b2000
101daf514:	ldr	w15, [x27, #0x360]
101daf518:	cbz	w15, 0x101daf528
101daf51c:	ldr	x15, [x0, #0xf0]
101daf520:	bl	0x100091de0
101daf524:	stp	x14, x15, [x25]
101daf528:	str	x14, [x0, #0xf0]
101daf52c:	nop
101daf530:	ldr	x14, [x1, #0x8]
101daf534:	cbz	x14, 0x101daf780
101daf538:	ldp	x15, x16, [x14, #0x20]
101daf53c:	cbz	x16, 0x101daf568
101daf540:	str	x16, [x0, #0xe8]
101daf544:	adrp	x27, 42243 ; 0x10c2b2000
101daf548:	ldr	w16, [x27, #0x360]
101daf54c:	cbz	w16, 0x101daf564
101daf550:	ldr	x16, [x0, #0xe0]
101daf554:	str	x16, [sp, #0xf8]
101daf558:	bl	0x100091de0
101daf55c:	ldr	x16, [sp, #0xf8]
101daf560:	stp	x15, x16, [x25]
101daf564:	str	x15, [x0, #0xe0]
101daf568:	str	x0, [sp, #0x158]
101daf56c:	nop
101daf570:	ldp	x15, x16, [x14, #0x8]
101daf574:	cbz	x16, 0x101daf5dc
101daf578:	ldr	x11, [x15]
101daf57c:	cbz	x11, 0x101daf588
101daf580:	ldrsw	x12, [x11, #0x30]
101daf584:	b	0x101daf58c
101daf588:	mov	x12, xzr
101daf58c:	cbz	x11, 0x101daf59c
101daf590:	ldp	x13, x15, [x11, #0x70]
101daf594:	ldr	x16, [x11, #0x80]
101daf598:	b	0x101daf5a8
101daf59c:	mov	x16, xzr
101daf5a0:	mov	x15, xzr
101daf5a4:	mov	x13, xzr
101daf5a8:	cbz	x11, 0x101daf5b4
101daf5ac:	ldr	x17, [x11, #0x10]
101daf5b0:	b	0x101daf5b8
101daf5b4:	mov	x17, xzr
101daf5b8:	cbz	x17, 0x101daf5c4
101daf5bc:	ldp	x17, x19, [x17, #0x18]
101daf5c0:	b	0x101daf5cc
101daf5c4:	mov	x19, xzr
101daf5c8:	mov	x17, xzr
101daf5cc:	mov	x20, xzr
101daf5d0:	mov	x21, #0x8dca
101daf5d4:	movk	x21, #0x20d2, lsl #16
101daf5d8:	b	0x101daf79c
101daf5dc:	ldr	x15, [x14, #0x48]
101daf5e0:	cbz	x15, 0x101daf5ec
101daf5e4:	ldrsw	x15, [x15, #0x8]
101daf5e8:	b	0x101daf5f0
101daf5ec:	mov	x15, xzr
101daf5f0:	nop
101daf5f4:	ldr	x1, [x14, #0x50]
101daf5f8:	cbnz	w15, 0x101daf608
101daf5fc:	cbz	x1, 0x101daf774
101daf600:	ldrb	w16, [x0, #0x5a]
101daf604:	tbz	w16, #0x0, 0x101daf6e0
101daf608:	add	x11, sp, #0x110
101daf60c:	stp	xzr, xzr, [x11]
101daf610:	stp	xzr, xzr, [x11, #0x10]
101daf614:	stp	xzr, xzr, [x11, #0x20]
101daf618:	cbz	w15, 0x101daf624
101daf61c:	mov	x11, #0x301
101daf620:	strh	w11, [sp, #0x128]
101daf624:	str	x1, [sp, #0x108]
101daf628:	cbz	x1, 0x101daf654
101daf62c:	orr	x11, xzr, #0x1
101daf630:	strb	w11, [sp, #0x12a]
101daf634:	ldrsw	x11, [x1, #0x8]
101daf638:	str	w11, [sp, #0x12c]
101daf63c:	ldrsw	x11, [x1, #0x1c]
101daf640:	str	w11, [sp, #0x130]
101daf644:	ldrsw	x11, [x1, #0x18]
101daf648:	str	w11, [sp, #0x134]
101daf64c:	ldrsw	x11, [x1, #0xc]
101daf650:	str	w11, [sp, #0x138]
101daf654:	ldrsb	x27, [x0]
101daf658:	ldp	x1, x2, [sp, #0x110]
101daf65c:	add	x27, sp, #0x12c
101daf660:	ldpsw	x7, x8, [x27]
101daf664:	add	x27, sp, #0x134
101daf668:	ldpsw	x9, x10, [x27]
101daf66c:	ldr	x3, [sp, #0x120]
101daf670:	ldrb	w4, [sp, #0x128]
101daf674:	ldrb	w5, [sp, #0x129]
101daf678:	ldrb	w6, [sp, #0x12a]
101daf67c:	bl	0x101dadfd0
101daf680:	strb	w0, [sp, #0xb0]
101daf684:	stp	x1, x2, [sp, #0xb8]
101daf688:	stp	w3, w4, [sp, #0xc8]
101daf68c:	stp	x5, x6, [sp, #0xd0]
101daf690:	str	x7, [sp, #0xe0]
101daf694:	str	w8, [sp, #0xe8]
101daf698:	strb	w9, [sp, #0xec]
101daf69c:	strb	w10, [sp, #0xed]
101daf6a0:	strb	w11, [sp, #0xf0]
101daf6a4:	ldrb	w2, [sp, #0xb0]
101daf6a8:	ldp	x3, x4, [sp, #0xb8]
101daf6ac:	ldpsw	x5, x6, [sp, #0xc8]
101daf6b0:	ldp	x7, x8, [sp, #0xd0]
101daf6b4:	ldr	x9, [sp, #0xe0]
101daf6b8:	ldrsw	x10, [sp, #0xe8]
101daf6bc:	ldrb	w11, [sp, #0xec]
101daf6c0:	ldrb	w12, [sp, #0xed]
101daf6c4:	ldrb	w13, [sp, #0xf0]
101daf6c8:	ldr	x0, [sp, #0x158]
101daf6cc:	ldr	x1, [sp, #0x108]
101daf6d0:	bl	0x101dafa10
101daf6d4:	ldp	x29, x30, [sp, #-0x8]
101daf6d8:	add	sp, sp, #0x150
101daf6dc:	ret
101daf6e0:	cbz	x1, 0x101daf774
101daf6e4:	ldrb	w15, [x0, #0xd8]
101daf6e8:	tbz	w15, #0x0, 0x101daf774
101daf6ec:	ldrb	w15, [x0, #0xda]
101daf6f0:	tbnz	w15, #0x0, 0x101daf714
101daf6f4:	adrp	x27, 42243 ; 0x10c2b2000
101daf6f8:	ldr	w0, [x27, #0x360]
101daf6fc:	cbz	w0, 0x101daf70c
101daf700:	ldr	x0, [x14, #0x50]
101daf704:	bl	0x100091dd0
101daf708:	str	x0, [x25]
101daf70c:	str	xzr, [x14, #0x50]
101daf710:	b	0x101daf774
101daf714:	add	x14, sp, #0xb0
101daf718:	stp	xzr, xzr, [x14]
101daf71c:	stp	xzr, xzr, [x14, #0x10]
101daf720:	stp	xzr, xzr, [x14, #0x20]
101daf724:	stp	xzr, xzr, [x14, #0x30]
101daf728:	str	xzr, [x14, #0x40]
101daf72c:	orr	x14, xzr, #0x1
101daf730:	strb	w14, [sp, #0xb0]
101daf734:	ldp	x3, x4, [x0, #0x60]
101daf738:	ldpsw	x5, x6, [x0, #0x70]
101daf73c:	ldp	x7, x8, [x0, #0x78]
101daf740:	ldr	x9, [x0, #0x88]
101daf744:	ldrsw	x10, [x0, #0x90]
101daf748:	ldrb	w11, [x0, #0x94]
101daf74c:	ldrb	w12, [x0, #0x95]
101daf750:	ldp	q0, q1, [x0, #0x60]
101daf754:	add	x27, x0, #0x78
101daf758:	ldp	q2, q3, [x27]
101daf75c:	add	x27, sp, #0xb8
101daf760:	stp	q0, q1, [x27]
101daf764:	stp	q2, q3, [sp, #0xd0]
101daf768:	ldrb	w2, [sp, #0xb0]
101daf76c:	ldrb	w13, [sp, #0xf0]
101daf770:	bl	0x101dafa10
101daf774:	ldp	x29, x30, [sp, #-0x8]
101daf778:	add	sp, sp, #0x150
101daf77c:	ret
101daf780:	ldp	x29, x30, [sp, #-0x8]
101daf784:	add	sp, sp, #0x150
101daf788:	ret
101daf78c:	ldp	x29, x30, [sp, #-0x8]
101daf790:	add	sp, sp, #0x150
101daf794:	ret
101daf798:	add	x20, x20, #0x1
101daf79c:	cmp	x19, x20
101daf7a0:	b.le	0x101daf804
101daf7a4:	ldr	x22, [x17, x20, lsl #3]
101daf7a8:	cbz	x22, 0x101daf7b4
101daf7ac:	ldp	x22, x23, [x22, #0x8]
101daf7b0:	b	0x101daf7bc
101daf7b4:	mov	x22, xzr
101daf7b8:	mov	x23, xzr
101daf7bc:	cbz	x22, 0x101daf7e8
101daf7c0:	ldr	w24, [x22, #0x10]
101daf7c4:	cmp	w24, w21
101daf7c8:	b.ne	0x101daf7fc
101daf7cc:	adrp	x24, 29065 ; 0x108f38000
101daf7d0:	add	x24, x24, #0x908
101daf7d4:	cmp	x22, x24
101daf7d8:	b.ne	0x101daf7fc
101daf7dc:	ldr	x22, [x23, #0x8]
101daf7e0:	cbz	x22, 0x101daf798
101daf7e4:	b	0x101daf7f4
101daf7e8:	adrp	x24, 29065 ; 0x108f38000
101daf7ec:	add	x24, x24, #0x908
101daf7f0:	b	0x101daf798
101daf7f4:	orr	x1, xzr, #0x1
101daf7f8:	b	0x101daf808
101daf7fc:	orr	x1, xzr, #0x1
101daf800:	b	0x101daf808
101daf804:	mov	x1, xzr
101daf808:	cbnz	w12, 0x101daf814
101daf80c:	mov	x2, xzr
101daf810:	b	0x101daf838
101daf814:	cmp	w12, #0x2
101daf818:	b.ne	0x101daf824
101daf81c:	orr	x2, xzr, #0x2
101daf820:	b	0x101daf838
101daf824:	cmp	w12, #0x12
101daf828:	b.ne	0x101daf834
101daf82c:	orr	x2, xzr, #0x1
101daf830:	b	0x101daf838
101daf834:	orr	x2, xzr, #0x3
101daf838:	str	x11, [sp, #0x140]
101daf83c:	str	w12, [sp, #0x64]
101daf840:	add	x17, sp, #0x110
101daf844:	stp	xzr, xzr, [x17]
101daf848:	stp	xzr, xzr, [x17, #0x10]
101daf84c:	stp	xzr, xzr, [x17, #0x20]
101daf850:	stp	x13, x15, [sp, #0x110]
101daf854:	str	x16, [sp, #0x120]
101daf858:	strb	w1, [sp, #0x128]
101daf85c:	strb	w2, [sp, #0x129]
101daf860:	nop
101daf864:	ldr	x13, [x14, #0x50]
101daf868:	str	x13, [sp, #0x100]
101daf86c:	cbz	x13, 0x101daf898
101daf870:	orr	x14, xzr, #0x1
101daf874:	strb	w14, [sp, #0x12a]
101daf878:	ldrsw	x14, [x13, #0x8]
101daf87c:	str	w14, [sp, #0x12c]
101daf880:	ldrsw	x14, [x13, #0x1c]
101daf884:	str	w14, [sp, #0x130]
101daf888:	ldrsw	x14, [x13, #0x18]
101daf88c:	str	w14, [sp, #0x134]
101daf890:	ldrsw	x14, [x13, #0xc]
101daf894:	str	w14, [sp, #0x138]
101daf898:	ldrsb	x27, [x0]
101daf89c:	ldp	x1, x2, [sp, #0x110]
101daf8a0:	add	x27, sp, #0x12c
101daf8a4:	ldpsw	x7, x8, [x27]
101daf8a8:	add	x27, sp, #0x134
101daf8ac:	ldpsw	x9, x10, [x27]
101daf8b0:	ldr	x3, [sp, #0x120]
101daf8b4:	ldrb	w4, [sp, #0x128]
101daf8b8:	ldrb	w5, [sp, #0x129]
101daf8bc:	ldrb	w6, [sp, #0x12a]
101daf8c0:	bl	0x101dadfd0
101daf8c4:	strb	w0, [sp, #0xb0]
101daf8c8:	stp	x1, x2, [sp, #0xb8]
101daf8cc:	stp	w3, w4, [sp, #0xc8]
101daf8d0:	stp	x5, x6, [sp, #0xd0]
101daf8d4:	str	x7, [sp, #0xe0]
101daf8d8:	str	w8, [sp, #0xe8]
101daf8dc:	strb	w9, [sp, #0xec]
101daf8e0:	strb	w10, [sp, #0xed]
101daf8e4:	strb	w11, [sp, #0xf0]
101daf8e8:	ldrb	w2, [sp, #0xb0]
101daf8ec:	ldp	x3, x4, [sp, #0xb8]
101daf8f0:	ldpsw	x5, x6, [sp, #0xc8]
101daf8f4:	ldp	x7, x8, [sp, #0xd0]
101daf8f8:	ldr	x9, [sp, #0xe0]
101daf8fc:	ldrsw	x10, [sp, #0xe8]
101daf900:	ldrb	w11, [sp, #0xec]
101daf904:	ldrb	w12, [sp, #0xed]
101daf908:	ldrb	w13, [sp, #0xf0]
101daf90c:	add	x14, sp, #0x68
101daf910:	add	x15, sp, #0xb0
101daf914:	ldp	q16, q17, [x15]
101daf918:	stp	q16, q17, [x14]
101daf91c:	ldp	q16, q17, [x15, #0x20]
101daf920:	stp	q16, q17, [x14, #0x20]
101daf924:	ldr	x25, [x15, #0x40]
101daf928:	str	x25, [x14, #0x40]
101daf92c:	ldr	x0, [sp, #0x158]
101daf930:	ldr	x1, [sp, #0x100]
101daf934:	bl	0x101dafa10
101daf938:	ldrb	w11, [sp, #0xa8]
101daf93c:	tbz	w11, #0x0, 0x101daf968
101daf940:	ldr	x0, [sp, #0x140]
101daf944:	str	wzr, [x0, #0x30]
101daf948:	adrp	x27, 42243 ; 0x10c2b2000
101daf94c:	ldr	w1, [x27, #0x360]
101daf950:	cbz	w1, 0x101daf960
101daf954:	ldr	x1, [x0, #0x50]
101daf958:	bl	0x100091dd0
101daf95c:	str	x1, [x25]
101daf960:	str	xzr, [x0, #0x50]
101daf964:	b	0x101daf9e4
101daf968:	ldrsw	x3, [sp, #0x64]
101daf96c:	cmp	w3, #0x12
101daf970:	b.ne	0x101daf984
101daf974:	orr	x3, xzr, #0x2
101daf978:	ldr	x4, [sp, #0x140]
101daf97c:	str	w3, [x4, #0x30]
101daf980:	b	0x101daf988
101daf984:	ldr	x4, [sp, #0x140]
101daf988:	ldrsw	x3, [x4, #0x30]
101daf98c:	cbz	w3, 0x101daf9e4
101daf990:	ldr	x3, [x4, #0x10]
101daf994:	cbnz	x3, 0x101daf9e4
101daf998:	orr	x0, xzr, #0x40
101daf99c:	adrp	x1, 27984 ; 0x108aff000
101daf9a0:	add	x1, x1, #0x960
101daf9a4:	orr	x2, xzr, #0x1
101daf9a8:	bl	0x100022b20
101daf9ac:	adrp	x3, 5421 ; 0x1032dc000
101daf9b0:	add	x3, x3, #0x228
101daf9b4:	mov	x4, #0x5
101daf9b8:	stp	x3, x4, [x0, #0x8]
101daf9bc:	adrp	x27, 42243 ; 0x10c2b2000
101daf9c0:	ldr	w3, [x27, #0x360]
101daf9c4:	cbnz	w3, 0x101daf9d0
101daf9c8:	ldr	x1, [sp, #0x140]
101daf9cc:	b	0x101daf9e0
101daf9d0:	ldr	x1, [sp, #0x140]
101daf9d4:	ldr	x2, [x1, #0x10]
101daf9d8:	bl	0x100091de0
101daf9dc:	stp	x0, x2, [x25]
101daf9e0:	str	x0, [x1, #0x10]
101daf9e4:	ldp	x29, x30, [sp, #-0x8]
101daf9e8:	add	sp, sp, #0x150
101daf9ec:	ret
101daf9f0:	stp	x0, x1, [sp, #0x8]
101daf9f4:	mov	x3, x30
101daf9f8:	bl	0x10008fe50
101daf9fc:	ldp	x0, x1, [sp, #0x8]
101dafa00:	b	0x101daf4e0
101dafa04:	udf	#0x0
101dafa08:	udf	#0x0
101dafa0c:	udf	#0x0

# ====== 0x101dafa10  google3/third_party/jetski/model_api/backends/components/continuation/continuation.(*MasterStreamTracker).applyUsageOutcome ======
101dafa10:	ldr	x16, [x28, #0x10]
101dafa14:	sub	x17, sp, #0xd0
101dafa18:	cmp	x17, x16
101dafa1c:	b.ls	0x101daffc8
101dafa20:	sub	x20, sp, #0x150
101dafa24:	stp	x29, x30, [x20, #-0x8]
101dafa28:	mov	sp, x20
101dafa2c:	sub	x29, sp, #0x8
101dafa30:	strb	w2, [sp, #0x168]
101dafa34:	stp	x3, x4, [sp, #0x170]
101dafa38:	add	x27, sp, #0x180
101dafa3c:	stp	w5, w6, [x27]
101dafa40:	stp	x7, x8, [sp, #0x188]
101dafa44:	str	x9, [sp, #0x198]
101dafa48:	str	w10, [sp, #0x1a0]
101dafa4c:	strb	w11, [sp, #0x1a4]
101dafa50:	strb	w12, [sp, #0x1a5]
101dafa54:	strb	w13, [sp, #0x1a8]
101dafa58:	ldrb	w5, [sp, #0x168]
101dafa5c:	tbz	w5, #0x0, 0x101daffbc
101dafa60:	cbz	x1, 0x101daffbc
101dafa64:	stp	x0, x1, [sp, #0x158]
101dafa68:	tbz	w11, #0x0, 0x101dafc98
101dafa6c:	ldp	x3, x4, [x1, #0x20]
101dafa70:	cbz	x3, 0x101dafaf8
101dafa74:	cbnz	x4, 0x101dafa8c
101dafa78:	mov	x2, xzr
101dafa7c:	adrp	x5, 42239 ; 0x10c2ae000
101dafa80:	add	x5, x5, #0x780
101dafa84:	mov	x6, xzr
101dafa88:	b	0x101dafac8
101dafa8c:	str	x3, [sp, #0x128]
101dafa90:	str	x4, [sp, #0x80]
101dafa94:	adrp	x0, 42239 ; 0x10c2ae000
101dafa98:	add	x0, x0, #0x780
101dafa9c:	mov	x1, x4
101dafaa0:	mov	x2, xzr
101dafaa4:	mov	x3, x1
101dafaa8:	adrp	x4, 24237 ; 0x107c5c000
101dafaac:	add	x4, x4, #0x3a8
101dafab0:	bl	0x10008c680
101dafab4:	ldr	x3, [sp, #0x128]
101dafab8:	ldr	x4, [sp, #0x80]
101dafabc:	mov	x5, x0
101dafac0:	mov	x6, x2
101dafac4:	mov	x2, x1
101dafac8:	str	x6, [sp, #0xb8]
101dafacc:	str	x2, [sp, #0x78]
101dafad0:	str	x5, [sp, #0x120]
101dafad4:	adrp	x0, 24237 ; 0x107c5c000
101dafad8:	add	x0, x0, #0x3a8
101dafadc:	mov	x1, x5
101dafae0:	bl	0x100087cb0
101dafae4:	ldp	x0, x1, [sp, #0x158]
101dafae8:	ldr	x2, [sp, #0xb8]
101dafaec:	ldr	x3, [sp, #0x78]
101dafaf0:	ldr	x4, [sp, #0x120]
101dafaf4:	b	0x101dafb04
101dafaf8:	mov	x2, xzr
101dafafc:	mov	x3, xzr
101dafb00:	mov	x4, xzr
101dafb04:	stp	x3, x2, [x0, #0x108]
101dafb08:	adrp	x27, 42243 ; 0x10c2b2000
101dafb0c:	ldr	w5, [x27, #0x360]
101dafb10:	cbz	w5, 0x101dafb20
101dafb14:	ldr	x5, [x0, #0x100]
101dafb18:	bl	0x100091de0
101dafb1c:	stp	x4, x5, [x25]
101dafb20:	str	x4, [x0, #0x100]
101dafb24:	ldp	x3, x4, [x1, #0x38]
101dafb28:	cbz	x3, 0x101dafbb0
101dafb2c:	cbnz	x4, 0x101dafb44
101dafb30:	mov	x2, xzr
101dafb34:	adrp	x5, 42239 ; 0x10c2ae000
101dafb38:	add	x5, x5, #0x780
101dafb3c:	mov	x6, xzr
101dafb40:	b	0x101dafb80
101dafb44:	str	x4, [sp, #0x70]
101dafb48:	str	x3, [sp, #0x118]
101dafb4c:	adrp	x0, 42239 ; 0x10c2ae000
101dafb50:	add	x0, x0, #0x780
101dafb54:	mov	x1, x4
101dafb58:	mov	x2, xzr
101dafb5c:	mov	x3, x1
101dafb60:	adrp	x4, 24237 ; 0x107c5c000
101dafb64:	add	x4, x4, #0x3a8
101dafb68:	bl	0x10008c680
101dafb6c:	ldr	x3, [sp, #0x118]
101dafb70:	ldr	x4, [sp, #0x70]
101dafb74:	mov	x5, x0
101dafb78:	mov	x6, x2
101dafb7c:	mov	x2, x1
101dafb80:	str	x5, [sp, #0x110]
101dafb84:	str	x6, [sp, #0xb0]
101dafb88:	str	x2, [sp, #0x68]
101dafb8c:	adrp	x0, 24237 ; 0x107c5c000
101dafb90:	add	x0, x0, #0x3a8
101dafb94:	mov	x1, x5
101dafb98:	bl	0x100087cb0
101dafb9c:	ldp	x0, x1, [sp, #0x158]
101dafba0:	ldr	x2, [sp, #0xb0]
101dafba4:	ldr	x3, [sp, #0x68]
101dafba8:	ldr	x4, [sp, #0x110]
101dafbac:	b	0x101dafbbc
101dafbb0:	mov	x2, xzr
101dafbb4:	mov	x3, xzr
101dafbb8:	mov	x4, xzr
101dafbbc:	stp	x3, x2, [x0, #0x120]
101dafbc0:	adrp	x27, 42243 ; 0x10c2b2000
101dafbc4:	ldr	w5, [x27, #0x360]
101dafbc8:	cbz	w5, 0x101dafbd8
101dafbcc:	ldr	x5, [x0, #0x118]
101dafbd0:	bl	0x100091de0
101dafbd4:	stp	x4, x5, [x25]
101dafbd8:	str	x4, [x0, #0x118]
101dafbdc:	ldp	x3, x4, [x1, #0x68]
101dafbe0:	cbz	x3, 0x101dafc68
101dafbe4:	cbnz	x4, 0x101dafbfc
101dafbe8:	mov	x2, xzr
101dafbec:	adrp	x5, 42239 ; 0x10c2ae000
101dafbf0:	add	x5, x5, #0x780
101dafbf4:	mov	x6, xzr
101dafbf8:	b	0x101dafc38
101dafbfc:	str	x4, [sp, #0x60]
101dafc00:	str	x3, [sp, #0x108]
101dafc04:	adrp	x0, 42239 ; 0x10c2ae000
101dafc08:	add	x0, x0, #0x780
101dafc0c:	mov	x1, x4
101dafc10:	mov	x2, xzr
101dafc14:	mov	x3, x1
101dafc18:	adrp	x4, 24237 ; 0x107c5c000
101dafc1c:	add	x4, x4, #0x3a8
101dafc20:	bl	0x10008c680
101dafc24:	ldr	x3, [sp, #0x108]
101dafc28:	ldr	x4, [sp, #0x60]
101dafc2c:	mov	x5, x0
101dafc30:	mov	x6, x2
101dafc34:	mov	x2, x1
101dafc38:	str	x2, [sp, #0x58]
101dafc3c:	str	x5, [sp, #0x100]
101dafc40:	str	x6, [sp, #0xa8]
101dafc44:	adrp	x0, 24237 ; 0x107c5c000
101dafc48:	add	x0, x0, #0x3a8
101dafc4c:	mov	x1, x5
101dafc50:	bl	0x100087cb0
101dafc54:	ldp	x0, x1, [sp, #0x158]
101dafc58:	ldr	x2, [sp, #0x58]
101dafc5c:	ldr	x3, [sp, #0xa8]
101dafc60:	ldr	x4, [sp, #0x100]
101dafc64:	b	0x101dafc74
101dafc68:	mov	x2, xzr
101dafc6c:	mov	x3, xzr
101dafc70:	mov	x4, xzr
101dafc74:	stp	x2, x3, [x0, #0x138]
101dafc78:	adrp	x27, 42243 ; 0x10c2b2000
101dafc7c:	ldr	w5, [x27, #0x360]
101dafc80:	cbz	w5, 0x101dafc90
101dafc84:	ldr	x5, [x0, #0x130]
101dafc88:	bl	0x100091de0
101dafc8c:	stp	x4, x5, [x25]
101dafc90:	str	x4, [x0, #0x130]
101dafc94:	b	0x101dafed0
101dafc98:	tbz	w12, #0x0, 0x101dafed0
101dafc9c:	ldp	x3, x4, [x0, #0x100]
101dafca0:	cbz	x3, 0x101dafd2c
101dafca4:	cbnz	x4, 0x101dafcbc
101dafca8:	mov	x2, xzr
101dafcac:	adrp	x5, 42239 ; 0x10c2ae000
101dafcb0:	add	x5, x5, #0x780
101dafcb4:	mov	x6, xzr
101dafcb8:	b	0x101dafcf8
101dafcbc:	str	x4, [sp, #0xd0]
101dafcc0:	str	x3, [sp, #0x140]
101dafcc4:	adrp	x0, 42239 ; 0x10c2ae000
101dafcc8:	add	x0, x0, #0x780
101dafccc:	mov	x1, x4
101dafcd0:	mov	x2, xzr
101dafcd4:	mov	x3, x1
101dafcd8:	adrp	x4, 24237 ; 0x107c5c000
101dafcdc:	add	x4, x4, #0x3a8
101dafce0:	bl	0x10008c680
101dafce4:	ldr	x3, [sp, #0x140]
101dafce8:	ldr	x4, [sp, #0xd0]
101dafcec:	mov	x5, x0
101dafcf0:	mov	x6, x2
101dafcf4:	mov	x2, x1
101dafcf8:	str	x6, [sp, #0xa0]
101dafcfc:	str	x2, [sp, #0x50]
101dafd00:	str	x5, [sp, #0xf8]
101dafd04:	adrp	x0, 24237 ; 0x107c5c000
101dafd08:	add	x0, x0, #0x3a8
101dafd0c:	mov	x1, x5
101dafd10:	bl	0x100087cb0
101dafd14:	ldr	x0, [sp, #0x158]
101dafd18:	ldr	x1, [sp, #0x160]
101dafd1c:	ldr	x2, [sp, #0xa0]
101dafd20:	ldr	x3, [sp, #0x50]
101dafd24:	ldr	x4, [sp, #0xf8]
101dafd28:	b	0x101dafd38
101dafd2c:	mov	x2, xzr
101dafd30:	mov	x3, xzr
101dafd34:	mov	x4, xzr
101dafd38:	stp	x3, x2, [x1, #0x28]
101dafd3c:	adrp	x27, 42243 ; 0x10c2b2000
101dafd40:	ldr	w5, [x27, #0x360]
101dafd44:	cbz	w5, 0x101dafd54
101dafd48:	ldr	x5, [x1, #0x20]
101dafd4c:	bl	0x100091de0
101dafd50:	stp	x4, x5, [x25]
101dafd54:	str	x4, [x1, #0x20]
101dafd58:	ldp	x3, x4, [x0, #0x118]
101dafd5c:	cbz	x3, 0x101dafde8
101dafd60:	cbnz	x4, 0x101dafd78
101dafd64:	mov	x2, xzr
101dafd68:	adrp	x5, 42239 ; 0x10c2ae000
101dafd6c:	add	x5, x5, #0x780
101dafd70:	mov	x6, xzr
101dafd74:	b	0x101dafdb4
101dafd78:	str	x4, [sp, #0xc8]
101dafd7c:	str	x3, [sp, #0x138]
101dafd80:	adrp	x0, 42239 ; 0x10c2ae000
101dafd84:	add	x0, x0, #0x780
101dafd88:	mov	x1, x4
101dafd8c:	mov	x2, xzr
101dafd90:	mov	x3, x1
101dafd94:	adrp	x4, 24237 ; 0x107c5c000
101dafd98:	add	x4, x4, #0x3a8
101dafd9c:	bl	0x10008c680
101dafda0:	ldr	x3, [sp, #0x138]
101dafda4:	ldr	x4, [sp, #0xc8]
101dafda8:	mov	x5, x0
101dafdac:	mov	x6, x2
101dafdb0:	mov	x2, x1
101dafdb4:	str	x6, [sp, #0x98]
101dafdb8:	str	x2, [sp, #0x48]
101dafdbc:	str	x5, [sp, #0xf0]
101dafdc0:	adrp	x0, 24237 ; 0x107c5c000
101dafdc4:	add	x0, x0, #0x3a8
101dafdc8:	mov	x1, x5
101dafdcc:	bl	0x100087cb0
101dafdd0:	ldr	x0, [sp, #0x158]
101dafdd4:	ldr	x1, [sp, #0x160]
101dafdd8:	ldr	x2, [sp, #0x98]
101dafddc:	ldr	x3, [sp, #0x48]
101dafde0:	ldr	x4, [sp, #0xf0]
101dafde4:	b	0x101dafdf4
101dafde8:	mov	x2, xzr
101dafdec:	mov	x3, xzr
101dafdf0:	mov	x4, xzr
101dafdf4:	stp	x3, x2, [x1, #0x40]
101dafdf8:	adrp	x27, 42243 ; 0x10c2b2000
101dafdfc:	ldr	w5, [x27, #0x360]
101dafe00:	cbz	w5, 0x101dafe10
101dafe04:	ldr	x5, [x1, #0x38]
101dafe08:	bl	0x100091de0
101dafe0c:	stp	x4, x5, [x25]
101dafe10:	str	x4, [x1, #0x38]
101dafe14:	ldp	x3, x4, [x0, #0x130]
101dafe18:	cbz	x3, 0x101dafea4
101dafe1c:	cbnz	x4, 0x101dafe34
101dafe20:	mov	x2, xzr
101dafe24:	adrp	x5, 42239 ; 0x10c2ae000
101dafe28:	add	x5, x5, #0x780
101dafe2c:	mov	x6, xzr
101dafe30:	b	0x101dafe70
101dafe34:	str	x4, [sp, #0xc0]
101dafe38:	str	x3, [sp, #0x130]
101dafe3c:	adrp	x0, 42239 ; 0x10c2ae000
101dafe40:	add	x0, x0, #0x780
101dafe44:	mov	x1, x4
101dafe48:	mov	x2, xzr
101dafe4c:	mov	x3, x1
101dafe50:	adrp	x4, 24237 ; 0x107c5c000
101dafe54:	add	x4, x4, #0x3a8
101dafe58:	bl	0x10008c680
101dafe5c:	ldr	x3, [sp, #0x130]
101dafe60:	ldr	x4, [sp, #0xc0]
101dafe64:	mov	x5, x0
101dafe68:	mov	x6, x2
101dafe6c:	mov	x2, x1
101dafe70:	str	x5, [sp, #0xe8]
101dafe74:	str	x6, [sp, #0x90]
101dafe78:	str	x2, [sp, #0x40]
101dafe7c:	adrp	x0, 24237 ; 0x107c5c000
101dafe80:	add	x0, x0, #0x3a8
101dafe84:	mov	x1, x5
101dafe88:	bl	0x100087cb0
101dafe8c:	ldr	x0, [sp, #0x158]
101dafe90:	ldr	x1, [sp, #0x160]
101dafe94:	ldr	x2, [sp, #0x90]
101dafe98:	ldr	x3, [sp, #0x40]
101dafe9c:	ldr	x4, [sp, #0xe8]
101dafea0:	b	0x101dafeb0
101dafea4:	mov	x2, xzr
101dafea8:	mov	x3, xzr
101dafeac:	mov	x4, xzr
101dafeb0:	stp	x3, x2, [x1, #0x70]
101dafeb4:	adrp	x27, 42243 ; 0x10c2b2000
101dafeb8:	ldr	w5, [x27, #0x360]
101dafebc:	cbz	w5, 0x101dafecc
101dafec0:	ldr	x5, [x1, #0x68]
101dafec4:	bl	0x100091de0
101dafec8:	stp	x4, x5, [x25]
101dafecc:	str	x4, [x1, #0x68]
101dafed0:	ldp	x3, x4, [x1, #0x50]
101dafed4:	cbz	x3, 0x101daff5c
101dafed8:	cbnz	x4, 0x101dafef0
101dafedc:	mov	x2, xzr
101dafee0:	adrp	x5, 42239 ; 0x10c2ae000
101dafee4:	add	x5, x5, #0x780
101dafee8:	mov	x6, xzr
101dafeec:	b	0x101daff2c
101dafef0:	str	x3, [sp, #0xe0]
101dafef4:	str	x4, [sp, #0x38]
101dafef8:	adrp	x0, 42239 ; 0x10c2ae000
101dafefc:	add	x0, x0, #0x780
101daff00:	mov	x1, x4
101daff04:	mov	x2, xzr
101daff08:	mov	x3, x1
101daff0c:	adrp	x4, 24237 ; 0x107c5c000
101daff10:	add	x4, x4, #0x3a8
101daff14:	bl	0x10008c680
101daff18:	ldr	x3, [sp, #0xe0]
101daff1c:	ldr	x4, [sp, #0x38]
101daff20:	mov	x5, x0
101daff24:	mov	x6, x2
101daff28:	mov	x2, x1
101daff2c:	str	x6, [sp, #0x88]
101daff30:	str	x2, [sp, #0x30]
101daff34:	str	x5, [sp, #0xd8]
101daff38:	adrp	x0, 24237 ; 0x107c5c000
101daff3c:	add	x0, x0, #0x3a8
101daff40:	mov	x1, x5
101daff44:	bl	0x100087cb0
101daff48:	ldp	x0, x1, [sp, #0x158]
101daff4c:	ldr	x2, [sp, #0x88]
101daff50:	ldr	x3, [sp, #0x30]
101daff54:	ldr	x4, [sp, #0xd8]
101daff58:	b	0x101daff68
101daff5c:	mov	x2, xzr
101daff60:	mov	x3, xzr
101daff64:	mov	x4, xzr
101daff68:	stp	x3, x2, [x0, #0x150]
101daff6c:	adrp	x27, 42243 ; 0x10c2b2000
101daff70:	ldr	w2, [x27, #0x360]
101daff74:	cbz	w2, 0x101daff84
101daff78:	ldr	x2, [x0, #0x148]
101daff7c:	bl	0x100091de0
101daff80:	stp	x4, x2, [x25]
101daff84:	str	x4, [x0, #0x148]
101daff88:	ldrsw	x0, [sp, #0x180]
101daff8c:	str	w0, [x1, #0x8]
101daff90:	ldrsw	x0, [sp, #0x184]
101daff94:	str	w0, [x1, #0x1c]
101daff98:	ldr	x0, [sp, #0x188]
101daff9c:	str	w0, [x1, #0x18]
101daffa0:	ldr	x0, [sp, #0x190]
101daffa4:	str	w0, [x1, #0xc]
101daffa8:	ldrsw	x0, [sp, #0x1a0]
101daffac:	str	w0, [x1, #0x10]
101daffb0:	ldp	x29, x30, [sp, #-0x8]
101daffb4:	add	sp, sp, #0x150
101daffb8:	ret
101daffbc:	ldp	x29, x30, [sp, #-0x8]
101daffc0:	add	sp, sp, #0x150
101daffc4:	ret
101daffc8:	stp	x0, x1, [sp, #0x8]
101daffcc:	strb	w2, [sp, #0x18]
101daffd0:	stp	x3, x4, [sp, #0x20]
101daffd4:	stp	w5, w6, [sp, #0x30]
101daffd8:	stp	x7, x8, [sp, #0x38]
101daffdc:	str	x9, [sp, #0x48]
101daffe0:	str	w10, [sp, #0x50]
101daffe4:	strb	w11, [sp, #0x54]
101daffe8:	strb	w12, [sp, #0x55]
101daffec:	strb	w13, [sp, #0x58]
101dafff0:	mov	x3, x30
101dafff4:	bl	0x10008fe50
101dafff8:	ldp	x0, x1, [sp, #0x8]
101dafffc:	ldrb	w2, [sp, #0x18]
101db0000:	ldp	x3, x4, [sp, #0x20]
101db0004:	ldp	w5, w6, [sp, #0x30]
101db0008:	ldp	x7, x8, [sp, #0x38]
101db000c:	ldr	x9, [sp, #0x48]
101db0010:	ldrsw	x10, [sp, #0x50]
101db0014:	ldrb	w11, [sp, #0x54]
101db0018:	ldrb	w12, [sp, #0x55]
101db001c:	ldrb	w13, [sp, #0x58]
101db0020:	b	0x101dafa10
101db0024:	udf	#0x0
101db0028:	udf	#0x0
101db002c:	udf	#0x0

# ====== 0x101db0030  google3/third_party/jetski/model_api/backends/components/continuation/continuation.(*MasterStreamTracker).NewSyntheticMaxTokensResponse ======
101db0030:	ldr	x16, [x28, #0x10]
101db0034:	sub	x17, sp, #0xc0
101db0038:	cmp	x17, x16
101db003c:	b.ls	0x101db0520
101db0040:	sub	x20, sp, #0x140
101db0044:	stp	x29, x30, [x20, #-0x8]
101db0048:	mov	sp, x20
101db004c:	sub	x29, sp, #0x8
101db0050:	str	x0, [sp, #0x148]
101db0054:	ldrb	w5, [x0, #0xda]
101db0058:	tbz	w5, #0x0, 0x101db03c8
101db005c:	ldp	q0, q1, [x0, #0x60]
101db0060:	add	x27, x0, #0x78
101db0064:	ldp	q2, q3, [x27]
101db0068:	add	x27, sp, #0x78
101db006c:	stp	q0, q1, [x27]
101db0070:	stp	q2, q3, [sp, #0x90]
101db0074:	ldp	x3, x1, [x0, #0x100]
101db0078:	cbz	x3, 0x101db0104
101db007c:	cbnz	x1, 0x101db0094
101db0080:	mov	x2, xzr
101db0084:	adrp	x4, 42238 ; 0x10c2ae000
101db0088:	add	x4, x4, #0x780
101db008c:	mov	x5, xzr
101db0090:	b	0x101db00cc
101db0094:	str	x1, [sp, #0xc8]
101db0098:	str	x3, [sp, #0x110]
101db009c:	adrp	x0, 42238 ; 0x10c2ae000
101db00a0:	add	x0, x0, #0x780
101db00a4:	mov	x2, xzr
101db00a8:	mov	x3, x1
101db00ac:	adrp	x4, 24236 ; 0x107c5c000
101db00b0:	add	x4, x4, #0x3a8
101db00b4:	bl	0x10008c680
101db00b8:	ldr	x3, [sp, #0x110]
101db00bc:	mov	x4, x0
101db00c0:	mov	x5, x2
101db00c4:	mov	x2, x1
101db00c8:	ldr	x1, [sp, #0xc8]
101db00cc:	str	x2, [sp, #0x50]
101db00d0:	str	x4, [sp, #0xe8]
101db00d4:	str	x5, [sp, #0x70]
101db00d8:	adrp	x0, 24236 ; 0x107c5c000
101db00dc:	add	x0, x0, #0x3a8
101db00e0:	mov	x5, x1
101db00e4:	mov	x1, x4
101db00e8:	mov	x4, x5
101db00ec:	bl	0x100087cb0
101db00f0:	ldr	x0, [sp, #0x148]
101db00f4:	ldr	x1, [sp, #0xe8]
101db00f8:	ldr	x2, [sp, #0x50]
101db00fc:	ldr	x3, [sp, #0x70]
101db0100:	b	0x101db0110
101db0104:	mov	x1, xzr
101db0108:	mov	x2, xzr
101db010c:	mov	x3, xzr
101db0110:	str	x1, [sp, #0xe8]
101db0114:	str	x2, [sp, #0x50]
101db0118:	str	x3, [sp, #0x70]
101db011c:	ldp	x5, x4, [x0, #0x118]
101db0120:	cbz	x5, 0x101db01b0
101db0124:	cbnz	x4, 0x101db013c
101db0128:	mov	x6, xzr
101db012c:	adrp	x7, 42238 ; 0x10c2ae000
101db0130:	add	x7, x7, #0x780
101db0134:	mov	x8, xzr
101db0138:	b	0x101db0178
101db013c:	str	x5, [sp, #0x108]
101db0140:	str	x4, [sp, #0xc0]
101db0144:	adrp	x0, 42238 ; 0x10c2ae000
101db0148:	add	x0, x0, #0x780
101db014c:	mov	x1, x4
101db0150:	mov	x2, xzr
101db0154:	mov	x3, x1
101db0158:	adrp	x4, 24236 ; 0x107c5c000
101db015c:	add	x4, x4, #0x3a8
101db0160:	bl	0x10008c680
101db0164:	ldr	x4, [sp, #0xc0]
101db0168:	ldr	x5, [sp, #0x108]
101db016c:	mov	x6, x1
101db0170:	mov	x7, x0
101db0174:	mov	x8, x2
101db0178:	str	x8, [sp, #0x68]
101db017c:	str	x6, [sp, #0x48]
101db0180:	str	x7, [sp, #0xe0]
101db0184:	adrp	x0, 24236 ; 0x107c5c000
101db0188:	add	x0, x0, #0x3a8
101db018c:	mov	x1, x7
101db0190:	mov	x2, x6
101db0194:	mov	x3, x5
101db0198:	bl	0x100087cb0
101db019c:	ldr	x0, [sp, #0x148]
101db01a0:	ldr	x4, [sp, #0xe0]
101db01a4:	ldr	x5, [sp, #0x68]
101db01a8:	ldr	x6, [sp, #0x48]
101db01ac:	b	0x101db01bc
101db01b0:	mov	x4, xzr
101db01b4:	mov	x5, xzr
101db01b8:	mov	x6, xzr
101db01bc:	str	x4, [sp, #0xe0]
101db01c0:	str	x5, [sp, #0x68]
101db01c4:	str	x6, [sp, #0x48]
101db01c8:	ldp	x7, x8, [x0, #0x130]
101db01cc:	cbz	x7, 0x101db0260
101db01d0:	cbnz	x8, 0x101db01e8
101db01d4:	mov	x9, xzr
101db01d8:	adrp	x10, 42238 ; 0x10c2ae000
101db01dc:	add	x10, x10, #0x780
101db01e0:	mov	x11, xzr
101db01e4:	b	0x101db0224
101db01e8:	str	x7, [sp, #0x100]
101db01ec:	str	x8, [sp, #0xb8]
101db01f0:	adrp	x0, 42238 ; 0x10c2ae000
101db01f4:	add	x0, x0, #0x780
101db01f8:	mov	x1, x8
101db01fc:	mov	x2, xzr
101db0200:	mov	x3, x1
101db0204:	adrp	x4, 24236 ; 0x107c5c000
101db0208:	add	x4, x4, #0x3a8
101db020c:	bl	0x10008c680
101db0210:	ldr	x7, [sp, #0x100]
101db0214:	ldr	x8, [sp, #0xb8]
101db0218:	mov	x9, x1
101db021c:	mov	x10, x0
101db0220:	mov	x11, x2
101db0224:	str	x10, [sp, #0xd8]
101db0228:	str	x11, [sp, #0x60]
101db022c:	str	x9, [sp, #0x40]
101db0230:	adrp	x0, 24236 ; 0x107c5c000
101db0234:	add	x0, x0, #0x3a8
101db0238:	mov	x1, x10
101db023c:	mov	x2, x9
101db0240:	mov	x3, x7
101db0244:	mov	x4, x8
101db0248:	bl	0x100087cb0
101db024c:	ldr	x0, [sp, #0x148]
101db0250:	ldr	x7, [sp, #0xd8]
101db0254:	ldr	x8, [sp, #0x60]
101db0258:	ldr	x9, [sp, #0x40]
101db025c:	b	0x101db026c
101db0260:	mov	x7, xzr
101db0264:	mov	x8, xzr
101db0268:	mov	x9, xzr
101db026c:	str	x8, [sp, #0x60]
101db0270:	str	x7, [sp, #0xd8]
101db0274:	str	x9, [sp, #0x40]
101db0278:	ldp	x10, x11, [x0, #0x148]
101db027c:	cbz	x10, 0x101db030c
101db0280:	cbnz	x11, 0x101db0298
101db0284:	mov	x12, xzr
101db0288:	adrp	x13, 42238 ; 0x10c2ae000
101db028c:	add	x13, x13, #0x780
101db0290:	mov	x14, xzr
101db0294:	b	0x101db02d4
101db0298:	str	x11, [sp, #0xb0]
101db029c:	str	x10, [sp, #0xf8]
101db02a0:	adrp	x0, 42238 ; 0x10c2ae000
101db02a4:	add	x0, x0, #0x780
101db02a8:	mov	x1, x11
101db02ac:	mov	x2, xzr
101db02b0:	mov	x3, x1
101db02b4:	adrp	x4, 24236 ; 0x107c5c000
101db02b8:	add	x4, x4, #0x3a8
101db02bc:	bl	0x10008c680
101db02c0:	ldr	x10, [sp, #0xf8]
101db02c4:	ldr	x11, [sp, #0xb0]
101db02c8:	mov	x12, x1
101db02cc:	mov	x13, x0
101db02d0:	mov	x14, x2
101db02d4:	str	x14, [sp, #0x58]
101db02d8:	str	x12, [sp, #0x38]
101db02dc:	str	x13, [sp, #0xd0]
101db02e0:	adrp	x0, 24236 ; 0x107c5c000
101db02e4:	add	x0, x0, #0x3a8
101db02e8:	mov	x1, x13
101db02ec:	mov	x2, x12
101db02f0:	mov	x3, x10
101db02f4:	mov	x4, x11
101db02f8:	bl	0x100087cb0
101db02fc:	ldr	x10, [sp, #0xd0]
101db0300:	ldr	x11, [sp, #0x58]
101db0304:	ldr	x12, [sp, #0x38]
101db0308:	b	0x101db0318
101db030c:	mov	x10, xzr
101db0310:	mov	x11, xzr
101db0314:	mov	x12, xzr
101db0318:	str	x11, [sp, #0x58]
101db031c:	str	x12, [sp, #0x38]
101db0320:	str	x10, [sp, #0xd0]
101db0324:	adrp	x0, 28794 ; 0x108e2a000
101db0328:	add	x0, x0, #0x368
101db032c:	bl	0x100021410
101db0330:	ldrsw	x1, [sp, #0x88]
101db0334:	str	w1, [x0, #0x8]
101db0338:	ldrsw	x1, [sp, #0x8c]
101db033c:	str	w1, [x0, #0x1c]
101db0340:	ldr	x1, [sp, #0x90]
101db0344:	str	w1, [x0, #0x18]
101db0348:	ldr	x1, [sp, #0x98]
101db034c:	str	w1, [x0, #0xc]
101db0350:	ldrsw	x1, [sp, #0xa8]
101db0354:	str	w1, [x0, #0x10]
101db0358:	ldr	x1, [sp, #0x50]
101db035c:	ldr	x2, [sp, #0x70]
101db0360:	stp	x1, x2, [x0, #0x28]
101db0364:	adrp	x27, 42242 ; 0x10c2b2000
101db0368:	ldr	w1, [x27, #0x360]
101db036c:	cbnz	w1, 0x101db037c
101db0370:	ldp	x2, x1, [sp, #0xe0]
101db0374:	ldp	x4, x3, [sp, #0xd0]
101db0378:	b	0x101db0390
101db037c:	bl	0x100091e00
101db0380:	ldp	x2, x1, [sp, #0xe0]
101db0384:	stp	x1, x2, [x25]
101db0388:	ldp	x4, x3, [sp, #0xd0]
101db038c:	stp	x3, x4, [x25, #0x10]
101db0390:	str	x1, [x0, #0x20]
101db0394:	ldr	x1, [sp, #0x68]
101db0398:	stp	x1, x4, [x0, #0x48]
101db039c:	ldr	x1, [sp, #0x48]
101db03a0:	stp	x2, x1, [x0, #0x38]
101db03a4:	ldr	x1, [sp, #0x60]
101db03a8:	str	x1, [x0, #0x78]
101db03ac:	ldr	x1, [sp, #0x40]
101db03b0:	stp	x3, x1, [x0, #0x68]
101db03b4:	ldr	x1, [sp, #0x38]
101db03b8:	ldr	x2, [sp, #0x58]
101db03bc:	stp	x1, x2, [x0, #0x58]
101db03c0:	mov	x1, x0
101db03c4:	b	0x101db03cc
101db03c8:	mov	x1, xzr
101db03cc:	str	x1, [sp, #0xf0]
101db03d0:	adrp	x0, 28517 ; 0x108d15000
101db03d4:	add	x0, x0, #0x8c8
101db03d8:	bl	0x100021410
101db03dc:	ldr	x1, [sp, #0x148]
101db03e0:	ldp	x2, x3, [x1, #0xf0]
101db03e4:	str	x3, [x0, #0x18]
101db03e8:	adrp	x27, 42242 ; 0x10c2b2000
101db03ec:	ldr	w3, [x27, #0x360]
101db03f0:	cbz	w3, 0x101db03fc
101db03f4:	bl	0x100091dd0
101db03f8:	str	x2, [x25]
101db03fc:	str	x0, [sp, #0x130]
101db0400:	str	x2, [x0, #0x10]
101db0404:	adrp	x0, 28737 ; 0x108df1000
101db0408:	add	x0, x0, #0x270
101db040c:	bl	0x100021410
101db0410:	ldr	x1, [sp, #0x148]
101db0414:	ldp	x1, x2, [x1, #0xe0]
101db0418:	str	x2, [x0, #0x28]
101db041c:	adrp	x27, 42242 ; 0x10c2b2000
101db0420:	ldr	w2, [x27, #0x360]
101db0424:	cbz	w2, 0x101db0430
101db0428:	bl	0x100091dd0
101db042c:	str	x1, [x25]
101db0430:	str	x0, [sp, #0x128]
101db0434:	str	x1, [x0, #0x20]
101db0438:	orr	x0, xzr, #0x8
101db043c:	adrp	x1, 26282 ; 0x10845a000
101db0440:	add	x1, x1, #0xf60
101db0444:	orr	x2, xzr, #0x1
101db0448:	bl	0x100021ac0
101db044c:	str	x0, [sp, #0x120]
101db0450:	adrp	x0, 28773 ; 0x108e15000
101db0454:	add	x0, x0, #0x9e8
101db0458:	bl	0x100021410
101db045c:	str	x0, [sp, #0x118]
101db0460:	orr	x0, xzr, #0x40
101db0464:	adrp	x1, 27983 ; 0x108aff000
101db0468:	add	x1, x1, #0x960
101db046c:	orr	x2, xzr, #0x1
101db0470:	bl	0x100022b20
101db0474:	adrp	x3, 5420 ; 0x1032dc000
101db0478:	add	x3, x3, #0x228
101db047c:	mov	x4, #0x5
101db0480:	stp	x3, x4, [x0, #0x8]
101db0484:	adrp	x27, 42242 ; 0x10c2b2000
101db0488:	ldr	w3, [x27, #0x360]
101db048c:	cbnz	w3, 0x101db04a8
101db0490:	ldr	x1, [sp, #0x128]
101db0494:	ldr	x2, [sp, #0xf0]
101db0498:	ldr	x3, [sp, #0x120]
101db049c:	ldr	x4, [sp, #0x130]
101db04a0:	ldr	x5, [sp, #0x118]
101db04a4:	b	0x101db04ec
101db04a8:	ldr	x1, [sp, #0x128]
101db04ac:	ldr	x2, [x1, #0x8]
101db04b0:	ldr	x3, [sp, #0x120]
101db04b4:	ldr	x4, [x3]
101db04b8:	ldr	x5, [sp, #0x118]
101db04bc:	ldr	x6, [x5, #0x10]
101db04c0:	ldr	x7, [x1, #0x50]
101db04c4:	bl	0x100091e40
101db04c8:	stp	x0, x6, [x25]
101db04cc:	stp	x5, x4, [x25, #0x10]
101db04d0:	stp	x3, x2, [x25, #0x20]
101db04d4:	ldr	x2, [sp, #0xf0]
101db04d8:	stp	x2, x7, [x25, #0x30]
101db04dc:	ldr	x4, [sp, #0x130]
101db04e0:	ldr	x6, [x4, #0x8]
101db04e4:	bl	0x100091de0
101db04e8:	stp	x1, x6, [x25]
101db04ec:	str	x0, [x5, #0x10]
101db04f0:	orr	x6, xzr, #0x2
101db04f4:	str	w6, [x5, #0x30]
101db04f8:	str	x5, [x3]
101db04fc:	orr	x5, xzr, #0x1
101db0500:	str	x5, [x1, #0x18]
101db0504:	stp	x3, x5, [x1, #0x8]
101db0508:	str	x2, [x1, #0x50]
101db050c:	str	x1, [x4, #0x8]
101db0510:	mov	x0, x4
101db0514:	ldp	x29, x30, [sp, #-0x8]
101db0518:	add	sp, sp, #0x140
101db051c:	ret
101db0520:	str	x0, [sp, #0x8]
101db0524:	mov	x3, x30
101db0528:	bl	0x10008fe50
101db052c:	ldr	x0, [sp, #0x8]
101db0530:	b	0x101db0030
101db0534:	udf	#0x0
101db0538:	udf	#0x0
101db053c:	udf	#0x0

# ====== 0x101db0540  google3/third_party/jetski/model_api/backends/components/continuation/continuation.SleepForMidStreamRetry.deferwrap1 ======
101db0540:	ldr	x16, [x28, #0x10]
101db0544:	cmp	sp, x16
101db0548:	b.ls	0x101db056c
101db054c:	str	x30, [sp, #-0x20]!
101db0550:	stur	x29, [sp, #-0x8]
101db0554:	sub	x29, sp, #0x8
101db0558:	ldr	x0, [x26, #0x8]
101db055c:	bl	0x1000b0590
101db0560:	ldur	x29, [sp, #-0x8]
101db0564:	ldr	x30, [sp], #0x20
101db0568:	ret
101db056c:	mov	x3, x30
101db0570:	bl	0x10008fdd0
101db0574:	b	0x101db0540
101db0578:	udf	#0x0
101db057c:	udf	#0x0

# ====== 0x101db0580  google3/third_party/jetski/model_api/backends/components/continuation/continuation.CopyReflectFieldsExcept.func1 ======
101db0580:	ldr	x16, [x28, #0x10]
101db0584:	sub	x17, sp, #0x10
101db0588:	cmp	x17, x16
101db058c:	b.ls	0x101db0678
101db0590:	str	x30, [sp, #-0x90]!
101db0594:	stur	x29, [sp, #-0x8]
101db0598:	sub	x29, sp, #0x8
101db059c:	stp	x2, x3, [sp, #0xa8]
101db05a0:	stp	x0, x1, [sp, #0x98]
101db05a4:	str	x4, [sp, #0x58]
101db05a8:	stp	x2, x3, [sp, #0x78]
101db05ac:	ldp	x2, x3, [x26, #0x8]
101db05b0:	str	x3, [sp, #0x48]
101db05b4:	str	x2, [sp, #0x68]
101db05b8:	ldp	x2, x3, [x26, #0x20]
101db05bc:	str	x2, [sp, #0x50]
101db05c0:	str	x3, [sp, #0x70]
101db05c4:	ldr	x2, [x0, #0xd0]
101db05c8:	mov	x0, x1
101db05cc:	blr	x2
101db05d0:	str	x0, [sp, #0x60]
101db05d4:	str	x1, [sp, #0x40]
101db05d8:	mov	x2, xzr
101db05dc:	ldr	x3, [sp, #0x48]
101db05e0:	ldr	x4, [sp, #0x68]
101db05e4:	b	0x101db05ec
101db05e8:	add	x2, x2, #0x1
101db05ec:	cmp	x2, x3
101db05f0:	b.ge	0x101db0634
101db05f4:	add	x6, x4, x2, lsl #4
101db05f8:	ldp	x6, x7, [x6]
101db05fc:	cmp	x1, x7
101db0600:	b.ne	0x101db05e8
101db0604:	str	x2, [sp, #0x38]
101db0608:	mov	x2, x1
101db060c:	mov	x1, x6
101db0610:	bl	0x10000c320
101db0614:	tbnz	w0, #0x0, 0x101db062c
101db0618:	ldr	x0, [sp, #0x60]
101db061c:	ldp	x2, x1, [sp, #0x38]
101db0620:	ldr	x3, [sp, #0x48]
101db0624:	ldr	x4, [sp, #0x68]
101db0628:	b	0x101db05e8
101db062c:	ldr	x0, [sp, #0x38]
101db0630:	b	0x101db0638
101db0634:	mov	x0, #-0x1
101db0638:	tbnz	x0, #0x3f, 0x101db064c
101db063c:	orr	x0, xzr, #0x1
101db0640:	ldur	x29, [sp, #-0x8]
101db0644:	ldr	x30, [sp], #0x90
101db0648:	ret
101db064c:	ldr	x6, [sp, #0x50]
101db0650:	ldr	x6, [x6, #0x78]
101db0654:	ldr	x0, [sp, #0x70]
101db0658:	ldp	x1, x2, [sp, #0x98]
101db065c:	ldp	x3, x4, [sp, #0x78]
101db0660:	ldr	x5, [sp, #0x58]
101db0664:	blr	x6
101db0668:	orr	x0, xzr, #0x1
101db066c:	ldur	x29, [sp, #-0x8]
101db0670:	ldr	x30, [sp], #0x90
101db0674:	ret
101db0678:	stp	x0, x1, [sp, #0x8]
101db067c:	stp	x2, x3, [sp, #0x18]
101db0680:	str	x4, [sp, #0x28]
101db0684:	mov	x3, x30
101db0688:	bl	0x10008fdd0
101db068c:	ldp	x0, x1, [sp, #0x8]
101db0690:	ldp	x2, x3, [sp, #0x18]
101db0694:	ldr	x4, [sp, #0x28]
101db0698:	b	0x101db0580
101db069c:	udf	#0x0

# ====== 0x1021b8e70  google3/third_party/jetski/model_api/backends/components/websearch/websearch.init ======
1021b8e70:	ldr	x16, [x28, #0x10]
1021b8e74:	sub	x17, sp, #0x30
1021b8e78:	cmp	x17, x16
1021b8e7c:	b.ls	0x1021b8f80
1021b8e80:	str	x30, [sp, #-0xb0]!
1021b8e84:	stur	x29, [sp, #-0x8]
1021b8e88:	sub	x29, sp, #0x8
1021b8e8c:	adrp	x5, 6817 ; 0x103c59000
1021b8e90:	add	x5, x5, #0x4a8
1021b8e94:	orr	x6, xzr, #0x1
1021b8e98:	stp	x5, x6, [sp, #0x40]
1021b8e9c:	adrp	x5, 4369 ; 0x1032c9000
1021b8ea0:	add	x5, x5, #0xb2e
1021b8ea4:	orr	x7, xzr, #0x2
1021b8ea8:	stp	x5, x7, [sp, #0x50]
1021b8eac:	adrp	x5, 6817 ; 0x103c59000
1021b8eb0:	add	x5, x5, #0x120
1021b8eb4:	stp	x5, x6, [sp, #0x60]
1021b8eb8:	adrp	x5, 4369 ; 0x1032c9000
1021b8ebc:	add	x5, x5, #0xc72
1021b8ec0:	stp	x5, x7, [sp, #0x70]
1021b8ec4:	adrp	x5, 6817 ; 0x103c59000
1021b8ec8:	add	x5, x5, #0x4d8
1021b8ecc:	stp	x5, x6, [sp, #0x80]
1021b8ed0:	adrp	x5, 4369 ; 0x1032c9000
1021b8ed4:	add	x5, x5, #0xc74
1021b8ed8:	stp	x5, x7, [sp, #0x90]
1021b8edc:	mov	x0, xzr
1021b8ee0:	orr	x1, xzr, #0x6
1021b8ee4:	mov	x2, xzr
1021b8ee8:	mov	x3, x1
1021b8eec:	adrp	x4, 25156 ; 0x1083fc000
1021b8ef0:	add	x4, x4, #0xdc8
1021b8ef4:	bl	0x10008c680
1021b8ef8:	str	x0, [sp, #0xa0]
1021b8efc:	str	x2, [sp, #0x38]
1021b8f00:	mov	x1, x0
1021b8f04:	orr	x2, xzr, #0x6
1021b8f08:	add	x3, sp, #0x40
1021b8f0c:	mov	x4, x2
1021b8f10:	adrp	x0, 25156 ; 0x1083fc000
1021b8f14:	add	x0, x0, #0xdc8
1021b8f18:	bl	0x100087cb0
1021b8f1c:	orr	x0, xzr, #0x38
1021b8f20:	adrp	x1, 26438 ; 0x1088fe000
1021b8f24:	add	x1, x1, #0x118
1021b8f28:	orr	x2, xzr, #0x1
1021b8f2c:	bl	0x100022b20
1021b8f30:	orr	x5, xzr, #0x6
1021b8f34:	ldr	x6, [sp, #0x38]
1021b8f38:	stp	x5, x6, [x0, #0x28]
1021b8f3c:	adrp	x27, 41210 ; 0x10c2b2000
1021b8f40:	ldr	w5, [x27, #0x360]
1021b8f44:	cbnz	w5, 0x1021b8f50
1021b8f48:	ldr	x2, [sp, #0xa0]
1021b8f4c:	b	0x1021b8f68
1021b8f50:	adrp	x27, 41128 ; 0x10c260000
1021b8f54:	ldr	x1, [x27, #0x9d0]
1021b8f58:	bl	0x100091df0
1021b8f5c:	ldr	x2, [sp, #0xa0]
1021b8f60:	stp	x2, x0, [x25]
1021b8f64:	str	x1, [x25, #0x10]
1021b8f68:	str	x2, [x0, #0x20]
1021b8f6c:	adrp	x27, 41128 ; 0x10c260000
1021b8f70:	str	x0, [x27, #0x9d0]
1021b8f74:	ldur	x29, [sp, #-0x8]
1021b8f78:	ldr	x30, [sp], #0xb0
1021b8f7c:	ret
1021b8f80:	mov	x3, x30
1021b8f84:	bl	0x10008fe50
1021b8f88:	b	0x1021b8e70
1021b8f8c:	udf	#0x0

# ====== 0x1021b8f90  google3/third_party/jetski/model_api/backends/components/websearch/websearch.NewCCPARequest ======
1021b8f90:	ldr	x16, [x28, #0x10]
1021b8f94:	sub	x17, sp, #0x30
1021b8f98:	cmp	x17, x16
1021b8f9c:	b.ls	0x1021b94d4
1021b8fa0:	str	x30, [sp, #-0xb0]!
1021b8fa4:	stur	x29, [sp, #-0x8]
1021b8fa8:	sub	x29, sp, #0x8
1021b8fac:	stp	x0, x1, [sp, #0xb8]
1021b8fb0:	stp	x2, x3, [sp, #0xc8]
1021b8fb4:	stp	x4, x5, [sp, #0xd8]
1021b8fb8:	stp	x6, x7, [sp, #0xe8]
1021b8fbc:	stp	x8, x9, [sp, #0xf8]
1021b8fc0:	stp	x10, x11, [sp, #0x108]
1021b8fc4:	strb	w12, [sp, #0x118]
1021b8fc8:	str	w13, [sp, #0x11c]
1021b8fcc:	ldp	x2, x3, [sp, #0xf8]
1021b8fd0:	str	x3, [sp, #0x40]
1021b8fd4:	str	x2, [sp, #0x50]
1021b8fd8:	mov	x0, x10
1021b8fdc:	mov	x1, x11
1021b8fe0:	bl	0x100132910
1021b8fe4:	cbnz	x1, 0x1021b8ff4
1021b8fe8:	ldr	x0, [sp, #0x50]
1021b8fec:	ldr	x1, [sp, #0x40]
1021b8ff0:	b	0x1021b9018
1021b8ff4:	ldr	x2, [sp, #0x40]
1021b8ff8:	adrp	x3, 4401 ; 0x1032e9000
1021b8ffc:	add	x3, x3, #0xdfe
1021b9000:	orr	x4, xzr, #0x6
1021b9004:	mov	x5, x0
1021b9008:	mov	x6, x1
1021b900c:	mov	x0, xzr
1021b9010:	ldr	x1, [sp, #0x50]
1021b9014:	bl	0x10006be20
1021b9018:	str	x1, [sp, #0x40]
1021b901c:	str	x0, [sp, #0x50]
1021b9020:	ldrb	w2, [sp, #0x118]
1021b9024:	tbz	w2, #0x0, 0x1021b9078
1021b9028:	adrp	x0, 27794 ; 0x108e4b000
1021b902c:	add	x0, x0, #0x118
1021b9030:	bl	0x100021410
1021b9034:	str	x0, [sp, #0x48]
1021b9038:	orr	x0, xzr, #0x40
1021b903c:	adrp	x1, 27198 ; 0x108bf7000
1021b9040:	add	x1, x1, #0x230
1021b9044:	orr	x2, xzr, #0x1
1021b9048:	bl	0x100022b20
1021b904c:	adrp	x27, 41209 ; 0x10c2b2000
1021b9050:	ldr	w1, [x27, #0x360]
1021b9054:	cbnz	w1, 0x1021b9060
1021b9058:	ldr	x3, [sp, #0x48]
1021b905c:	b	0x1021b9070
1021b9060:	ldr	x3, [sp, #0x48]
1021b9064:	ldr	x4, [x3, #0x48]
1021b9068:	bl	0x100091de0
1021b906c:	stp	x0, x4, [x25]
1021b9070:	str	x0, [x3, #0x48]
1021b9074:	b	0x1021b9138
1021b9078:	adrp	x0, 27613 ; 0x108d96000
1021b907c:	add	x0, x0, #0xa60
1021b9080:	bl	0x100021410
1021b9084:	str	x0, [sp, #0x58]
1021b9088:	ldrsw	x1, [sp, #0x11c]
1021b908c:	cmp	w1, #0x0
1021b9090:	b.le	0x1021b9104
1021b9094:	mov	x0, #0x28
1021b9098:	adrp	x1, 26951 ; 0x108b00000
1021b909c:	add	x1, x1, #0xbf0
1021b90a0:	orr	x2, xzr, #0x1
1021b90a4:	bl	0x100022750
1021b90a8:	str	x0, [sp, #0x98]
1021b90ac:	orr	x0, xzr, #0x20
1021b90b0:	adrp	x1, 26735 ; 0x108a28000
1021b90b4:	add	x1, x1, #0x8d8
1021b90b8:	orr	x2, xzr, #0x1
1021b90bc:	bl	0x100022410
1021b90c0:	ldrsw	x3, [sp, #0x11c]
1021b90c4:	str	w3, [x0, #0x8]
1021b90c8:	adrp	x27, 41209 ; 0x10c2b2000
1021b90cc:	ldr	w3, [x27, #0x360]
1021b90d0:	cbnz	w3, 0x1021b90e0
1021b90d4:	ldr	x1, [sp, #0x58]
1021b90d8:	ldr	x3, [sp, #0x98]
1021b90dc:	b	0x1021b90fc
1021b90e0:	ldr	x1, [sp, #0x58]
1021b90e4:	ldr	x2, [x1, #0x10]
1021b90e8:	ldr	x3, [sp, #0x98]
1021b90ec:	ldr	x4, [x3, #0x8]
1021b90f0:	bl	0x100091e00
1021b90f4:	stp	x0, x4, [x25]
1021b90f8:	stp	x3, x2, [x25, #0x10]
1021b90fc:	str	x0, [x3, #0x8]
1021b9100:	str	x3, [x1, #0x10]
1021b9104:	adrp	x0, 27794 ; 0x108e4b000
1021b9108:	add	x0, x0, #0x118
1021b910c:	bl	0x100021410
1021b9110:	adrp	x27, 41209 ; 0x10c2b2000
1021b9114:	ldr	w1, [x27, #0x360]
1021b9118:	cbnz	w1, 0x1021b9124
1021b911c:	ldr	x3, [sp, #0x58]
1021b9120:	b	0x1021b9130
1021b9124:	bl	0x100091dd0
1021b9128:	ldr	x3, [sp, #0x58]
1021b912c:	str	x3, [x25]
1021b9130:	str	x3, [x0, #0x28]
1021b9134:	mov	x3, x0
1021b9138:	str	x3, [sp, #0x48]
1021b913c:	orr	x0, xzr, #0x10
1021b9140:	adrp	x1, 25742 ; 0x108647000
1021b9144:	add	x1, x1, #0xe28
1021b9148:	orr	x2, xzr, #0x1
1021b914c:	bl	0x100021d10
1021b9150:	str	x0, [sp, #0x90]
1021b9154:	adrp	x3, 5110 ; 0x1035af000
1021b9158:	add	x3, x3, #0x89c
1021b915c:	mov	x4, #0x11a
1021b9160:	stp	x3, x4, [x0]
1021b9164:	orr	x0, xzr, #0x10
1021b9168:	adrp	x1, 25742 ; 0x108647000
1021b916c:	add	x1, x1, #0xe28
1021b9170:	orr	x2, xzr, #0x1
1021b9174:	bl	0x100021d10
1021b9178:	ldr	x3, [sp, #0x40]
1021b917c:	str	x3, [x0, #0x8]
1021b9180:	adrp	x27, 41209 ; 0x10c2b2000
1021b9184:	ldr	w3, [x27, #0x360]
1021b9188:	cbnz	w3, 0x1021b9194
1021b918c:	ldr	x1, [sp, #0x50]
1021b9190:	b	0x1021b91a0
1021b9194:	bl	0x100091dd0
1021b9198:	ldr	x1, [sp, #0x50]
1021b919c:	str	x1, [x25]
1021b91a0:	str	x0, [sp, #0x88]
1021b91a4:	str	x1, [x0]
1021b91a8:	adrp	x0, 25155 ; 0x1083fc000
1021b91ac:	add	x0, x0, #0xf08
1021b91b0:	bl	0x100021410
1021b91b4:	str	x0, [sp, #0xa0]
1021b91b8:	orr	x1, xzr, #0x1
1021b91bc:	str	w1, [x0]
1021b91c0:	adrp	x0, 27651 ; 0x108dbc000
1021b91c4:	add	x0, x0, #0xd28
1021b91c8:	bl	0x100021410
1021b91cc:	ldp	x1, x2, [sp, #0xb8]
1021b91d0:	str	x2, [x0, #0x10]
1021b91d4:	adrp	x27, 41209 ; 0x10c2b2000
1021b91d8:	ldr	w2, [x27, #0x360]
1021b91dc:	cbz	w2, 0x1021b91e8
1021b91e0:	bl	0x100091dd0
1021b91e4:	str	x1, [x25]
1021b91e8:	str	x1, [x0, #0x8]
1021b91ec:	ldp	x1, x2, [sp, #0xc8]
1021b91f0:	str	x2, [x0, #0x20]
1021b91f4:	adrp	x27, 41209 ; 0x10c2b2000
1021b91f8:	ldr	w2, [x27, #0x360]
1021b91fc:	cbz	w2, 0x1021b9208
1021b9200:	bl	0x100091dd0
1021b9204:	str	x1, [x25]
1021b9208:	str	x1, [x0, #0x18]
1021b920c:	ldp	x1, x2, [sp, #0xd8]
1021b9210:	str	x2, [x0, #0x38]
1021b9214:	adrp	x27, 41209 ; 0x10c2b2000
1021b9218:	ldr	w2, [x27, #0x360]
1021b921c:	cbz	w2, 0x1021b9228
1021b9220:	bl	0x100091dd0
1021b9224:	str	x1, [x25]
1021b9228:	str	x1, [x0, #0x30]
1021b922c:	ldp	x1, x2, [sp, #0xe8]
1021b9230:	str	x2, [x0, #0x58]
1021b9234:	adrp	x27, 41209 ; 0x10c2b2000
1021b9238:	ldr	w2, [x27, #0x360]
1021b923c:	cbz	w2, 0x1021b9248
1021b9240:	bl	0x100091dd0
1021b9244:	str	x1, [x25]
1021b9248:	str	x0, [sp, #0x80]
1021b924c:	str	x1, [x0, #0x50]
1021b9250:	adrp	x1, 4487 ; 0x103340000
1021b9254:	add	x1, x1, #0xc36
1021b9258:	mov	x2, #0xa
1021b925c:	stp	x1, x2, [x0, #0x60]
1021b9260:	adrp	x0, 27919 ; 0x108ec8000
1021b9264:	add	x0, x0, #0x8f8
1021b9268:	bl	0x100021410
1021b926c:	str	x0, [sp, #0x78]
1021b9270:	orr	x0, xzr, #0x40
1021b9274:	adrp	x1, 26950 ; 0x108aff000
1021b9278:	add	x1, x1, #0x960
1021b927c:	orr	x2, xzr, #0x1
1021b9280:	bl	0x100022b20
1021b9284:	str	x0, [sp, #0x70]
1021b9288:	adrp	x1, 4376 ; 0x1032d1000
1021b928c:	add	x1, x1, #0xe77
1021b9290:	orr	x2, xzr, #0x4
1021b9294:	stp	x1, x2, [x0, #0x8]
1021b9298:	orr	x0, xzr, #0x8
1021b929c:	adrp	x1, 25236 ; 0x10844d000
1021b92a0:	add	x1, x1, #0x370
1021b92a4:	orr	x2, xzr, #0x1
1021b92a8:	bl	0x100021ac0
1021b92ac:	str	x0, [sp, #0x68]
1021b92b0:	adrp	x0, 27740 ; 0x108e15000
1021b92b4:	add	x0, x0, #0xbb0
1021b92b8:	bl	0x100021410
1021b92bc:	adrp	x1, 28031 ; 0x108f38000
1021b92c0:	add	x1, x1, #0x908
1021b92c4:	str	x1, [x0, #0x8]
1021b92c8:	adrp	x27, 41209 ; 0x10c2b2000
1021b92cc:	ldr	w1, [x27, #0x360]
1021b92d0:	cbnz	w1, 0x1021b92e4
1021b92d4:	ldp	x5, x3, [sp, #0x70]
1021b92d8:	ldr	x7, [sp, #0x68]
1021b92dc:	ldr	x9, [sp, #0x90]
1021b92e0:	b	0x1021b9314
1021b92e4:	ldr	x3, [sp, #0x78]
1021b92e8:	ldr	x4, [x3, #0x40]
1021b92ec:	ldr	x5, [sp, #0x70]
1021b92f0:	ldr	x6, [x5, #0x18]
1021b92f4:	ldr	x7, [sp, #0x68]
1021b92f8:	ldr	x8, [x7]
1021b92fc:	bl	0x100091e30
1021b9300:	ldr	x9, [sp, #0x90]
1021b9304:	stp	x9, x0, [x25]
1021b9308:	stp	x8, x7, [x25, #0x10]
1021b930c:	stp	x6, x5, [x25, #0x20]
1021b9310:	str	x4, [x25, #0x30]
1021b9314:	str	x9, [x0, #0x10]
1021b9318:	str	x0, [x7]
1021b931c:	orr	x4, xzr, #0x1
1021b9320:	str	x4, [x5, #0x28]
1021b9324:	stp	x7, x4, [x5, #0x18]
1021b9328:	str	x5, [x3, #0x40]
1021b932c:	orr	x0, xzr, #0x8
1021b9330:	adrp	x1, 25236 ; 0x10844d000
1021b9334:	add	x1, x1, #0x328
1021b9338:	orr	x2, xzr, #0x1
1021b933c:	bl	0x100021ac0
1021b9340:	str	x0, [sp, #0x60]
1021b9344:	orr	x0, xzr, #0x40
1021b9348:	adrp	x1, 26950 ; 0x108aff000
1021b934c:	add	x1, x1, #0x960
1021b9350:	orr	x2, xzr, #0x1
1021b9354:	bl	0x100022b20
1021b9358:	str	x0, [sp, #0x70]
1021b935c:	adrp	x3, 4376 ; 0x1032d1000
1021b9360:	add	x3, x3, #0xe77
1021b9364:	orr	x4, xzr, #0x4
1021b9368:	stp	x3, x4, [x0, #0x8]
1021b936c:	orr	x0, xzr, #0x8
1021b9370:	adrp	x1, 25236 ; 0x10844d000
1021b9374:	add	x1, x1, #0x370
1021b9378:	orr	x2, xzr, #0x1
1021b937c:	bl	0x100021ac0
1021b9380:	str	x0, [sp, #0x68]
1021b9384:	adrp	x0, 27740 ; 0x108e15000
1021b9388:	add	x0, x0, #0xbb0
1021b938c:	bl	0x100021410
1021b9390:	adrp	x3, 28031 ; 0x108f38000
1021b9394:	add	x3, x3, #0x908
1021b9398:	str	x3, [x0, #0x8]
1021b939c:	adrp	x27, 41209 ; 0x10c2b2000
1021b93a0:	ldr	w3, [x27, #0x360]
1021b93a4:	cbnz	w3, 0x1021b93bc
1021b93a8:	ldr	x3, [sp, #0x60]
1021b93ac:	ldp	x5, x4, [sp, #0x70]
1021b93b0:	ldr	x7, [sp, #0x68]
1021b93b4:	ldr	x9, [sp, #0x88]
1021b93b8:	b	0x1021b93fc
1021b93bc:	ldr	x3, [sp, #0x60]
1021b93c0:	ldr	x4, [x3]
1021b93c4:	ldr	x5, [sp, #0x70]
1021b93c8:	ldr	x6, [x5, #0x18]
1021b93cc:	ldr	x7, [sp, #0x68]
1021b93d0:	ldr	x8, [x7]
1021b93d4:	bl	0x100091e40
1021b93d8:	ldr	x9, [sp, #0x88]
1021b93dc:	stp	x9, x0, [x25]
1021b93e0:	stp	x8, x7, [x25, #0x10]
1021b93e4:	stp	x6, x5, [x25, #0x20]
1021b93e8:	stp	x4, x3, [x25, #0x30]
1021b93ec:	ldr	x4, [sp, #0x78]
1021b93f0:	ldr	x6, [x4, #0x28]
1021b93f4:	bl	0x100091dd0
1021b93f8:	str	x6, [x25]
1021b93fc:	str	x9, [x0, #0x10]
1021b9400:	str	x0, [x7]
1021b9404:	orr	x6, xzr, #0x1
1021b9408:	str	x6, [x5, #0x28]
1021b940c:	stp	x7, x6, [x5, #0x18]
1021b9410:	str	x5, [x3]
1021b9414:	str	x6, [x4, #0x38]
1021b9418:	stp	x3, x6, [x4, #0x28]
1021b941c:	orr	x0, xzr, #0x8
1021b9420:	adrp	x1, 25236 ; 0x10844d000
1021b9424:	add	x1, x1, #0x400
1021b9428:	orr	x2, xzr, #0x1
1021b942c:	bl	0x100021ac0
1021b9430:	adrp	x27, 41209 ; 0x10c2b2000
1021b9434:	ldr	w3, [x27, #0x360]
1021b9438:	cbnz	w3, 0x1021b9448
1021b943c:	ldr	x1, [sp, #0x78]
1021b9440:	ldr	x3, [sp, #0x48]
1021b9444:	b	0x1021b9460
1021b9448:	ldr	x1, [sp, #0x78]
1021b944c:	ldr	x2, [x1, #0x60]
1021b9450:	bl	0x100091df0
1021b9454:	ldr	x3, [sp, #0x48]
1021b9458:	stp	x3, x0, [x25]
1021b945c:	str	x2, [x25, #0x10]
1021b9460:	str	x3, [x0]
1021b9464:	orr	x2, xzr, #0x1
1021b9468:	str	x2, [x1, #0x70]
1021b946c:	stp	x0, x2, [x1, #0x60]
1021b9470:	adrp	x0, 27986 ; 0x108f0b000
1021b9474:	add	x0, x0, #0xba8
1021b9478:	bl	0x100021410
1021b947c:	adrp	x27, 41209 ; 0x10c2b2000
1021b9480:	ldr	w1, [x27, #0x360]
1021b9484:	cbnz	w1, 0x1021b9494
1021b9488:	ldp	x3, x1, [sp, #0x78]
1021b948c:	ldr	x5, [sp, #0xa0]
1021b9490:	b	0x1021b94b8
1021b9494:	ldr	x1, [sp, #0x80]
1021b9498:	ldr	x2, [x1, #0x28]
1021b949c:	ldr	x3, [sp, #0x78]
1021b94a0:	ldr	x4, [x3, #0xa8]
1021b94a4:	bl	0x100091e10
1021b94a8:	ldr	x5, [sp, #0xa0]
1021b94ac:	stp	x5, x0, [x25]
1021b94b0:	stp	x4, x3, [x25, #0x10]
1021b94b4:	str	x2, [x25, #0x20]
1021b94b8:	str	x5, [x0, #0x20]
1021b94bc:	str	x0, [x3, #0xa8]
1021b94c0:	str	x3, [x1, #0x28]
1021b94c4:	mov	x0, x1
1021b94c8:	ldur	x29, [sp, #-0x8]
1021b94cc:	ldr	x30, [sp], #0xb0
1021b94d0:	ret
1021b94d4:	stp	x0, x1, [sp, #0x8]
1021b94d8:	stp	x2, x3, [sp, #0x18]
1021b94dc:	stp	x4, x5, [sp, #0x28]
1021b94e0:	stp	x6, x7, [sp, #0x38]
1021b94e4:	stp	x8, x9, [sp, #0x48]
1021b94e8:	stp	x10, x11, [sp, #0x58]
1021b94ec:	strb	w12, [sp, #0x68]
1021b94f0:	str	w13, [sp, #0x6c]
1021b94f4:	mov	x3, x30
1021b94f8:	bl	0x10008fe50
1021b94fc:	ldp	x0, x1, [sp, #0x8]
1021b9500:	ldp	x2, x3, [sp, #0x18]
1021b9504:	ldp	x4, x5, [sp, #0x28]
1021b9508:	ldp	x6, x7, [sp, #0x38]
1021b950c:	ldp	x8, x9, [sp, #0x48]
1021b9510:	ldp	x10, x11, [sp, #0x58]
1021b9514:	ldrb	w12, [sp, #0x68]
1021b9518:	ldrsw	x13, [sp, #0x6c]
1021b951c:	b	0x1021b8f90

# ====== 0x1021b9520  google3/third_party/jetski/model_api/backends/components/websearch/websearch.FormatMasterResponse ======
1021b9520:	ldr	x16, [x28, #0x10]
1021b9524:	sub	x17, sp, #0x110
1021b9528:	cmp	x17, x16
1021b952c:	b.ls	0x1021b9b3c
1021b9530:	sub	x20, sp, #0x190
1021b9534:	stp	x29, x30, [x20, #-0x8]
1021b9538:	mov	sp, x20
1021b953c:	sub	x29, sp, #0x8
1021b9540:	cbz	x0, 0x1021b954c
1021b9544:	ldp	x5, x6, [x0, #0x8]
1021b9548:	b	0x1021b9554
1021b954c:	mov	x6, xzr
1021b9550:	mov	x5, xzr
1021b9554:	cbz	x6, 0x1021b95e0
1021b9558:	ldr	x5, [x5]
1021b955c:	cbz	x5, 0x1021b9568
1021b9560:	ldr	x6, [x5, #0x10]
1021b9564:	b	0x1021b956c
1021b9568:	mov	x6, xzr
1021b956c:	cbz	x6, 0x1021b957c
1021b9570:	ldp	x7, x2, [x6, #0x18]
1021b9574:	ldr	x6, [x6, #0x28]
1021b9578:	b	0x1021b9588
1021b957c:	mov	x2, xzr
1021b9580:	mov	x7, xzr
1021b9584:	mov	x6, xzr
1021b9588:	str	x5, [sp, #0x128]
1021b958c:	str	x7, [sp, #0x110]
1021b9590:	str	x2, [sp, #0x90]
1021b9594:	str	x6, [sp, #0xa0]
1021b9598:	cmp	x2, #0x4
1021b959c:	b.hi	0x1021b95b4
1021b95a0:	add	x8, sp, #0xd0
1021b95a4:	stp	xzr, xzr, [x8]
1021b95a8:	stp	xzr, xzr, [x8, #0x10]
1021b95ac:	add	x0, sp, #0xd0
1021b95b0:	b	0x1021b95cc
1021b95b4:	adrp	x0, 25156 ; 0x1083fd000
1021b95b8:	add	x0, x0, #0x8
1021b95bc:	mov	x1, x2
1021b95c0:	bl	0x10008c5b0
1021b95c4:	ldr	x2, [sp, #0x90]
1021b95c8:	ldr	x7, [sp, #0x110]
1021b95cc:	str	x0, [sp, #0x168]
1021b95d0:	stp	xzr, xzr, [sp, #0x138]
1021b95d4:	stp	xzr, xzr, [sp, #0x148]
1021b95d8:	mov	x3, xzr
1021b95dc:	b	0x1021b9624
1021b95e0:	orr	x0, xzr, #0x10
1021b95e4:	adrp	x1, 25711 ; 0x108628000
1021b95e8:	add	x1, x1, #0xa78
1021b95ec:	orr	x2, xzr, #0x1
1021b95f0:	bl	0x100021d10
1021b95f4:	adrp	x3, 4922 ; 0x1034f3000
1021b95f8:	add	x3, x3, #0x71
1021b95fc:	mov	x4, #0x2b
1021b9600:	stp	x3, x4, [x0]
1021b9604:	adrp	x1, 28029 ; 0x108f36000
1021b9608:	add	x1, x1, #0xfe8
1021b960c:	mov	x2, x0
1021b9610:	mov	x0, xzr
1021b9614:	ldp	x29, x30, [sp, #-0x8]
1021b9618:	add	sp, sp, #0x190
1021b961c:	ret
1021b9620:	add	x3, x3, #0x1
1021b9624:	cmp	x3, x2
1021b9628:	b.ge	0x1021b9770
1021b962c:	ldr	x8, [x7, x3, lsl #3]
1021b9630:	cbz	x8, 0x1021b963c
1021b9634:	ldrb	w9, [x8, #0x28]
1021b9638:	tbnz	w9, #0x0, 0x1021b9674
1021b963c:	cbz	x8, 0x1021b9664
1021b9640:	ldp	x9, x10, [x8, #0x8]
1021b9644:	adrp	x11, 28031 ; 0x108f38000
1021b9648:	add	x11, x11, #0x908
1021b964c:	cmp	x9, x11
1021b9650:	b.eq	0x1021b9658
1021b9654:	mov	x10, xzr
1021b9658:	b.ne	0x1021b966c
1021b965c:	ldr	x9, [x10, #0x8]
1021b9660:	b	0x1021b9670
1021b9664:	adrp	x11, 28031 ; 0x108f38000
1021b9668:	add	x11, x11, #0x908
1021b966c:	mov	x9, xzr
1021b9670:	cbnz	x9, 0x1021b9680
1021b9674:	mov	x8, #-0x1
1021b9678:	str	x8, [x0, x3, lsl #3]
1021b967c:	b	0x1021b9620
1021b9680:	ldr	x9, [sp, #0x148]
1021b9684:	str	x9, [x0, x3, lsl #3]
1021b9688:	cbz	x8, 0x1021b96a8
1021b968c:	ldp	x8, x9, [x8, #0x8]
1021b9690:	cmp	x8, x11
1021b9694:	b.eq	0x1021b969c
1021b9698:	mov	x9, xzr
1021b969c:	b.ne	0x1021b96a8
1021b96a0:	ldp	x1, x8, [x9]
1021b96a4:	b	0x1021b96b0
1021b96a8:	mov	x8, xzr
1021b96ac:	mov	x1, xzr
1021b96b0:	nop
1021b96b4:	ldr	x9, [sp, #0x138]
1021b96b8:	cbz	x9, 0x1021b96cc
1021b96bc:	add	x10, sp, #0x138
1021b96c0:	cmp	x9, x10
1021b96c4:	b.eq	0x1021b96d8
1021b96c8:	b	0x1021b9b24
1021b96cc:	add	x9, sp, #0x138
1021b96d0:	str	x9, [sp, #0x138]
1021b96d4:	add	x10, sp, #0x138
1021b96d8:	str	x3, [sp, #0xc8]
1021b96dc:	ldr	x9, [sp, #0x150]
1021b96e0:	ldp	x12, x13, [sp, #0x140]
1021b96e4:	add	x14, x13, x8
1021b96e8:	cmp	x9, x14
1021b96ec:	b.hs	0x1021b9730
1021b96f0:	str	x8, [sp, #0x88]
1021b96f4:	str	x1, [sp, #0x108]
1021b96f8:	str	x13, [sp, #0xf8]
1021b96fc:	mov	x0, x12
1021b9700:	mov	x1, x14
1021b9704:	mov	x2, x9
1021b9708:	mov	x3, x8
1021b970c:	adrp	x4, 25155 ; 0x1083fc000
1021b9710:	add	x4, x4, #0xe48
1021b9714:	bl	0x10008c680
1021b9718:	ldr	x8, [sp, #0x88]
1021b971c:	ldr	x13, [sp, #0xf8]
1021b9720:	mov	x12, x0
1021b9724:	mov	x14, x1
1021b9728:	mov	x9, x2
1021b972c:	ldr	x1, [sp, #0x108]
1021b9730:	str	x12, [sp, #0x180]
1021b9734:	stp	x9, x14, [sp, #0xf0]
1021b9738:	add	x0, x12, x13
1021b973c:	mov	x2, x8
1021b9740:	bl	0x1000922c0
1021b9744:	ldr	x3, [sp, #0xf0]
1021b9748:	str	x3, [sp, #0x150]
1021b974c:	ldr	x3, [sp, #0x180]
1021b9750:	ldr	x4, [sp, #0xf8]
1021b9754:	stp	x3, x4, [sp, #0x140]
1021b9758:	ldr	x0, [sp, #0x168]
1021b975c:	ldr	x2, [sp, #0x90]
1021b9760:	ldr	x3, [sp, #0xc8]
1021b9764:	ldr	x7, [sp, #0x110]
1021b9768:	mov	x8, #-0x1
1021b976c:	b	0x1021b9620
1021b9770:	ldp	x3, x1, [sp, #0x140]
1021b9774:	mov	x4, x3
1021b9778:	neg	x3, x3
1021b977c:	nop
1021b9780:	cmp	x1, x3
1021b9784:	b.hi	0x1021b9b18
1021b9788:	str	x1, [sp, #0x80]
1021b978c:	str	x4, [sp, #0x180]
1021b9790:	mov	x0, x4
1021b9794:	bl	0x100132910
1021b9798:	cbz	x1, 0x1021b9838
1021b979c:	ldr	x0, [sp, #0x128]
1021b97a0:	cbz	x0, 0x1021b97ac
1021b97a4:	ldr	x14, [x0, #0x60]
1021b97a8:	b	0x1021b97b0
1021b97ac:	mov	x14, xzr
1021b97b0:	cbz	x14, 0x1021b97e4
1021b97b4:	str	x14, [sp, #0x118]
1021b97b8:	ldp	x8, x9, [x14, #0x70]
1021b97bc:	str	x9, [sp, #0x78]
1021b97c0:	str	x8, [sp, #0x100]
1021b97c4:	nop
1021b97c8:	ldr	x10, [x14, #0x80]
1021b97cc:	str	x10, [sp, #0x98]
1021b97d0:	mov	x1, xzr
1021b97d4:	mov	x15, xzr
1021b97d8:	mov	x0, xzr
1021b97dc:	mov	x2, xzr
1021b97e0:	b	0x1021b987c
1021b97e4:	mov	x0, #0x50
1021b97e8:	adrp	x1, 27185 ; 0x108bea000
1021b97ec:	add	x1, x1, #0xa80
1021b97f0:	orr	x2, xzr, #0x1
1021b97f4:	bl	0x100022e60
1021b97f8:	ldr	x3, [sp, #0x80]
1021b97fc:	str	x3, [x0, #0x38]
1021b9800:	adrp	x27, 41209 ; 0x10c2b2000
1021b9804:	ldr	w3, [x27, #0x360]
1021b9808:	cbnz	w3, 0x1021b9814
1021b980c:	ldr	x3, [sp, #0x180]
1021b9810:	b	0x1021b9820
1021b9814:	bl	0x100091dd0
1021b9818:	ldr	x3, [sp, #0x180]
1021b981c:	str	x3, [x25]
1021b9820:	str	x3, [x0, #0x30]
1021b9824:	mov	x1, xzr
1021b9828:	mov	x2, xzr
1021b982c:	ldp	x29, x30, [sp, #-0x8]
1021b9830:	add	sp, sp, #0x190
1021b9834:	ret
1021b9838:	orr	x0, xzr, #0x10
1021b983c:	adrp	x1, 25711 ; 0x108628000
1021b9840:	add	x1, x1, #0xa78
1021b9844:	orr	x2, xzr, #0x1
1021b9848:	bl	0x100021d10
1021b984c:	adrp	x3, 4904 ; 0x1034e1000
1021b9850:	add	x3, x3, #0x1dd
1021b9854:	mov	x4, #0x28
1021b9858:	stp	x3, x4, [x0]
1021b985c:	adrp	x1, 28029 ; 0x108f36000
1021b9860:	add	x1, x1, #0xfe8
1021b9864:	mov	x2, x0
1021b9868:	mov	x0, xzr
1021b986c:	ldp	x29, x30, [sp, #-0x8]
1021b9870:	add	sp, sp, #0x190
1021b9874:	ret
1021b9878:	add	x1, x1, #0x1
1021b987c:	str	x2, [sp, #0xb8]
1021b9880:	str	x15, [sp, #0x160]
1021b9884:	str	x0, [sp, #0xc0]
1021b9888:	cmp	x1, x9
1021b988c:	b.ge	0x1021b9a2c
1021b9890:	ldr	x16, [x8, x1, lsl #3]
1021b9894:	cbz	x16, 0x1021b98bc
1021b9898:	ldp	x16, x17, [x16, #0x8]
1021b989c:	adrp	x19, 28062 ; 0x108f57000
1021b98a0:	add	x19, x19, #0xc68
1021b98a4:	cmp	x16, x19
1021b98a8:	b.eq	0x1021b98b0
1021b98ac:	mov	x17, xzr
1021b98b0:	b.ne	0x1021b98c4
1021b98b4:	ldr	x16, [x17]
1021b98b8:	b	0x1021b98c8
1021b98bc:	adrp	x19, 28062 ; 0x108f57000
1021b98c0:	add	x19, x19, #0xc68
1021b98c4:	mov	x16, xzr
1021b98c8:	cbz	x16, 0x1021b9878
1021b98cc:	str	x1, [sp, #0xf8]
1021b98d0:	str	x16, [sp, #0x120]
1021b98d4:	ldr	x3, [x16, #0x8]
1021b98d8:	cbz	x3, 0x1021b98e4
1021b98dc:	ldp	x3, x4, [x3]
1021b98e0:	b	0x1021b98ec
1021b98e4:	mov	x4, xzr
1021b98e8:	mov	x3, xzr
1021b98ec:	mov	x0, x3
1021b98f0:	mov	x1, x4
1021b98f4:	bl	0x100132910
1021b98f8:	cbnz	x1, 0x1021b9920
1021b98fc:	ldp	x1, x8, [sp, #0xf8]
1021b9900:	ldr	x9, [sp, #0x78]
1021b9904:	ldr	x10, [sp, #0x98]
1021b9908:	ldr	x14, [sp, #0x118]
1021b990c:	adrp	x19, 28062 ; 0x108f57000
1021b9910:	add	x19, x19, #0xc68
1021b9914:	ldp	x2, x0, [sp, #0xb8]
1021b9918:	ldr	x15, [sp, #0x160]
1021b991c:	b	0x1021b9878
1021b9920:	str	x1, [sp, #0xa8]
1021b9924:	str	x0, [sp, #0x130]
1021b9928:	ldr	x2, [sp, #0x120]
1021b992c:	ldr	x2, [x2, #0x10]
1021b9930:	cbz	x2, 0x1021b993c
1021b9934:	ldp	x2, x3, [x2]
1021b9938:	b	0x1021b9944
1021b993c:	mov	x3, xzr
1021b9940:	mov	x2, xzr
1021b9944:	mov	x0, x2
1021b9948:	mov	x1, x3
1021b994c:	bl	0x1021ba6b0
1021b9950:	str	x0, [sp, #0x178]
1021b9954:	str	x1, [sp, #0xf0]
1021b9958:	adrp	x0, 27700 ; 0x108ded000
1021b995c:	add	x0, x0, #0xaa8
1021b9960:	bl	0x100021410
1021b9964:	ldr	x2, [sp, #0xa8]
1021b9968:	str	x2, [x0, #0x10]
1021b996c:	adrp	x27, 41209 ; 0x10c2b2000
1021b9970:	ldr	w3, [x27, #0x360]
1021b9974:	cbnz	w3, 0x1021b9984
1021b9978:	ldr	x14, [sp, #0x130]
1021b997c:	ldr	x15, [sp, #0x178]
1021b9980:	b	0x1021b9994
1021b9984:	bl	0x100091de0
1021b9988:	ldr	x14, [sp, #0x130]
1021b998c:	ldr	x15, [sp, #0x178]
1021b9990:	stp	x14, x15, [x25]
1021b9994:	str	x14, [x0, #0x8]
1021b9998:	stp	x14, x2, [x0, #0x18]
1021b999c:	ldr	x14, [sp, #0xf0]
1021b99a0:	stp	x15, x14, [x0, #0x28]
1021b99a4:	ldr	x14, [sp, #0xb8]
1021b99a8:	add	x1, x14, #0x1
1021b99ac:	ldr	x2, [sp, #0xc0]
1021b99b0:	cmp	x2, x1
1021b99b4:	b.lo	0x1021b99c0
1021b99b8:	ldr	x3, [sp, #0x160]
1021b99bc:	b	0x1021b99e0
1021b99c0:	str	x0, [sp, #0x170]
1021b99c4:	ldr	x0, [sp, #0x160]
1021b99c8:	orr	x3, xzr, #0x1
1021b99cc:	adrp	x4, 23099 ; 0x107bf4000
1021b99d0:	add	x4, x4, #0x710
1021b99d4:	bl	0x10008c680
1021b99d8:	mov	x3, x0
1021b99dc:	ldr	x0, [sp, #0x170]
1021b99e0:	sub	x14, x1, #0x1
1021b99e4:	adrp	x27, 41209 ; 0x10c2b2000
1021b99e8:	ldr	w15, [x27, #0x360]
1021b99ec:	cbz	w15, 0x1021b99fc
1021b99f0:	ldr	x15, [x3, x14, lsl #3]
1021b99f4:	bl	0x100091de0
1021b99f8:	stp	x0, x15, [x25]
1021b99fc:	str	x0, [x3, x14, lsl #3]
1021b9a00:	ldr	x8, [sp, #0x100]
1021b9a04:	ldr	x9, [sp, #0x78]
1021b9a08:	ldr	x10, [sp, #0x98]
1021b9a0c:	ldr	x14, [sp, #0x118]
1021b9a10:	adrp	x19, 28062 ; 0x108f57000
1021b9a14:	add	x19, x19, #0xc68
1021b9a18:	mov	x0, x2
1021b9a1c:	mov	x2, x1
1021b9a20:	mov	x15, x3
1021b9a24:	ldr	x1, [sp, #0xf8]
1021b9a28:	b	0x1021b9878
1021b9a2c:	ldp	x11, x12, [x14, #0x88]
1021b9a30:	ldr	x13, [x14, #0x98]
1021b9a34:	ldr	x0, [sp, #0x180]
1021b9a38:	ldr	x1, [sp, #0x80]
1021b9a3c:	ldr	x2, [sp, #0x110]
1021b9a40:	ldr	x3, [sp, #0x90]
1021b9a44:	ldr	x4, [sp, #0xa0]
1021b9a48:	ldr	x5, [sp, #0x168]
1021b9a4c:	mov	x6, x3
1021b9a50:	mov	x7, x3
1021b9a54:	bl	0x1021b9f00
1021b9a58:	str	x0, [sp, #0x158]
1021b9a5c:	str	x1, [sp, #0xb0]
1021b9a60:	ldr	x0, [sp, #0x100]
1021b9a64:	ldr	x1, [sp, #0x78]
1021b9a68:	ldr	x2, [sp, #0x98]
1021b9a6c:	bl	0x1021b9b50
1021b9a70:	cbnz	x1, 0x1021b9a80
1021b9a74:	ldr	x0, [sp, #0x158]
1021b9a78:	ldr	x1, [sp, #0xb0]
1021b9a7c:	b	0x1021b9ab4
1021b9a80:	adrp	x3, 6816 ; 0x103c59000
1021b9a84:	add	x3, x3, #0x2f8
1021b9a88:	orr	x4, xzr, #0x1
1021b9a8c:	bl	0x100130360
1021b9a90:	ldr	x2, [sp, #0xb0]
1021b9a94:	adrp	x3, 4512 ; 0x103359000
1021b9a98:	add	x3, x3, #0x8d4
1021b9a9c:	mov	x4, #0xb
1021b9aa0:	mov	x5, x0
1021b9aa4:	mov	x6, x1
1021b9aa8:	mov	x0, xzr
1021b9aac:	ldr	x1, [sp, #0x158]
1021b9ab0:	bl	0x10006be20
1021b9ab4:	str	x1, [sp, #0xb0]
1021b9ab8:	str	x0, [sp, #0x158]
1021b9abc:	mov	x0, #0x50
1021b9ac0:	adrp	x1, 27185 ; 0x108bea000
1021b9ac4:	add	x1, x1, #0xa80
1021b9ac8:	orr	x2, xzr, #0x1
1021b9acc:	bl	0x100022e60
1021b9ad0:	ldp	x3, x4, [sp, #0xb8]
1021b9ad4:	stp	x3, x4, [x0, #0x10]
1021b9ad8:	adrp	x27, 41209 ; 0x10c2b2000
1021b9adc:	ldr	w3, [x27, #0x360]
1021b9ae0:	cbnz	w3, 0x1021b9aec
1021b9ae4:	ldp	x4, x3, [sp, #0x158]
1021b9ae8:	b	0x1021b9af8
1021b9aec:	bl	0x100091de0
1021b9af0:	ldp	x4, x3, [sp, #0x158]
1021b9af4:	stp	x3, x4, [x25]
1021b9af8:	str	x3, [x0, #0x8]
1021b9afc:	ldr	x3, [sp, #0xb0]
1021b9b00:	stp	x4, x3, [x0, #0x30]
1021b9b04:	mov	x1, xzr
1021b9b08:	mov	x2, xzr
1021b9b0c:	ldp	x29, x30, [sp, #-0x8]
1021b9b10:	add	sp, sp, #0x190
1021b9b14:	ret
1021b9b18:	cbz	x4, 0x1021b9b20
1021b9b1c:	bl	0x10007d670
1021b9b20:	bl	0x10007d6b0
1021b9b24:	adrp	x0, 25155 ; 0x1083fc000
1021b9b28:	add	x0, x0, #0xdc8
1021b9b2c:	adrp	x1, 21748 ; 0x1076ad000
1021b9b30:	add	x1, x1, #0x710
1021b9b34:	bl	0x100089790
1021b9b38:	nop
1021b9b3c:	str	x0, [sp, #0x8]
1021b9b40:	mov	x3, x30
1021b9b44:	bl	0x10008fe50
1021b9b48:	ldr	x0, [sp, #0x8]
1021b9b4c:	b	0x1021b9520

# ====== 0x1021b9b50  google3/third_party/jetski/model_api/backends/components/websearch/websearch.citationSources ======
1021b9b50:	ldr	x16, [x28, #0x10]
1021b9b54:	sub	x17, sp, #0xb0
1021b9b58:	cmp	x17, x16
1021b9b5c:	b.ls	0x1021b9ee4
1021b9b60:	sub	x20, sp, #0x130
1021b9b64:	stp	x29, x30, [x20, #-0x8]
1021b9b68:	mov	sp, x20
1021b9b6c:	sub	x29, sp, #0x8
1021b9b70:	stp	x0, x1, [sp, #0x138]
1021b9b74:	mov	x3, xzr
1021b9b78:	mov	x4, xzr
1021b9b7c:	mov	x5, xzr
1021b9b80:	mov	x2, xzr
1021b9b84:	mov	x6, xzr
1021b9b88:	b	0x1021b9b90
1021b9b8c:	add	x3, x3, #0x1
1021b9b90:	cmp	x1, x3
1021b9b94:	b.le	0x1021b9ea0
1021b9b98:	ldr	x7, [x0, x3, lsl #3]
1021b9b9c:	cbz	x7, 0x1021b9bc4
1021b9ba0:	ldp	x7, x8, [x7, #0x8]
1021b9ba4:	adrp	x9, 28062 ; 0x108f57000
1021b9ba8:	add	x9, x9, #0xc68
1021b9bac:	cmp	x7, x9
1021b9bb0:	b.eq	0x1021b9bb8
1021b9bb4:	mov	x8, xzr
1021b9bb8:	b.ne	0x1021b9bcc
1021b9bbc:	ldr	x7, [x8]
1021b9bc0:	b	0x1021b9bd0
1021b9bc4:	adrp	x9, 28062 ; 0x108f57000
1021b9bc8:	add	x9, x9, #0xc68
1021b9bcc:	mov	x7, xzr
1021b9bd0:	cbz	x7, 0x1021b9b8c
1021b9bd4:	str	x3, [sp, #0x68]
1021b9bd8:	str	x7, [sp, #0x90]
1021b9bdc:	str	x5, [sp, #0xb0]
1021b9be0:	stp	x2, x6, [sp, #0x80]
1021b9be4:	strb	w4, [sp, #0x57]
1021b9be8:	ldr	x8, [x7, #0x10]
1021b9bec:	cbz	x8, 0x1021b9bf8
1021b9bf0:	ldp	x8, x10, [x8]
1021b9bf4:	b	0x1021b9c00
1021b9bf8:	mov	x10, xzr
1021b9bfc:	mov	x8, xzr
1021b9c00:	mov	x0, x8
1021b9c04:	mov	x1, x10
1021b9c08:	bl	0x1021ba6b0
1021b9c0c:	adrp	x27, 41127 ; 0x10c260000
1021b9c10:	ldr	x2, [x27, #0x9d0]
1021b9c14:	cmp	x1, #0x0
1021b9c18:	orr	x3, xzr, #0x8
1021b9c1c:	csel	x3, x3, x1, eq
1021b9c20:	adrp	x4, 4439 ; 0x103310000
1021b9c24:	add	x4, x4, #0xfe2
1021b9c28:	csel	x1, x4, x0, eq
1021b9c2c:	mov	x0, x2
1021b9c30:	mov	x2, x3
1021b9c34:	bl	0x10012ced0
1021b9c38:	str	x0, [sp, #0xa0]
1021b9c3c:	str	x1, [sp, #0x60]
1021b9c40:	ldr	x2, [sp, #0x90]
1021b9c44:	ldr	x2, [x2, #0x8]
1021b9c48:	cbz	x2, 0x1021b9c54
1021b9c4c:	ldp	x2, x3, [x2]
1021b9c50:	b	0x1021b9c5c
1021b9c54:	mov	x3, xzr
1021b9c58:	mov	x2, xzr
1021b9c5c:	mov	x0, x2
1021b9c60:	mov	x1, x3
1021b9c64:	bl	0x1021ba700
1021b9c68:	cbnz	x1, 0x1021b9d8c
1021b9c6c:	ldr	x1, [sp, #0x88]
1021b9c70:	add	x1, x1, #0x1
1021b9c74:	str	x1, [sp, #0x78]
1021b9c78:	add	x1, sp, #0x108
1021b9c7c:	stp	xzr, xzr, [x1]
1021b9c80:	stp	xzr, xzr, [x1, #0x10]
1021b9c84:	ldr	x1, [sp, #0x68]
1021b9c88:	add	x0, x1, #0x1
1021b9c8c:	bl	0x100086f50
1021b9c90:	adrp	x1, 25156 ; 0x1083fd000
1021b9c94:	add	x1, x1, #0x8
1021b9c98:	stp	x1, x0, [sp, #0x108]
1021b9c9c:	ldr	x0, [sp, #0xa0]
1021b9ca0:	ldr	x1, [sp, #0x60]
1021b9ca4:	bl	0x100086fc0
1021b9ca8:	adrp	x1, 25155 ; 0x1083fc000
1021b9cac:	add	x1, x1, #0xdc8
1021b9cb0:	stp	x1, x0, [sp, #0x118]
1021b9cb4:	adrp	x0, 4418 ; 0x1032fb000
1021b9cb8:	add	x0, x0, #0x788
1021b9cbc:	orr	x1, xzr, #0x7
1021b9cc0:	add	x2, sp, #0x108
1021b9cc4:	orr	x3, xzr, #0x2
1021b9cc8:	mov	x4, x3
1021b9ccc:	bl	0x100112000
1021b9cd0:	ldp	x3, x2, [sp, #0x78]
1021b9cd4:	cmp	x2, x3
1021b9cd8:	b.lo	0x1021b9ce8
1021b9cdc:	ldr	x5, [sp, #0xb0]
1021b9ce0:	ldrb	w4, [sp, #0x57]
1021b9ce4:	b	0x1021b9d4c
1021b9ce8:	str	x1, [sp, #0x70]
1021b9cec:	str	x0, [sp, #0xa8]
1021b9cf0:	cmp	x3, #0x2
1021b9cf4:	b.gt	0x1021b9d20
1021b9cf8:	ldrb	w4, [sp, #0x57]
1021b9cfc:	tbnz	w4, #0x0, 0x1021b9d20
1021b9d00:	ldr	x5, [sp, #0x88]
1021b9d04:	cbnz	x5, 0x1021b9d20
1021b9d08:	add	x5, sp, #0xb8
1021b9d0c:	stp	xzr, xzr, [x5]
1021b9d10:	stp	xzr, xzr, [x5, #0x10]
1021b9d14:	orr	x2, xzr, #0x2
1021b9d18:	orr	x4, xzr, #0x1
1021b9d1c:	b	0x1021b9d4c
1021b9d20:	ldr	x0, [sp, #0xb0]
1021b9d24:	mov	x1, x3
1021b9d28:	orr	x3, xzr, #0x1
1021b9d2c:	adrp	x4, 25155 ; 0x1083fc000
1021b9d30:	add	x4, x4, #0xdc8
1021b9d34:	bl	0x10008c680
1021b9d38:	mov	x3, x1
1021b9d3c:	mov	x5, x0
1021b9d40:	ldrb	w4, [sp, #0x57]
1021b9d44:	ldr	x0, [sp, #0xa8]
1021b9d48:	ldr	x1, [sp, #0x70]
1021b9d4c:	sub	x6, x3, #0x1
1021b9d50:	add	x6, x5, x6, lsl #4
1021b9d54:	str	x1, [x6, #0x8]
1021b9d58:	adrp	x27, 41209 ; 0x10c2b2000
1021b9d5c:	ldr	w7, [x27, #0x360]
1021b9d60:	cbz	w7, 0x1021b9d70
1021b9d64:	ldr	x7, [x6]
1021b9d68:	bl	0x100091de0
1021b9d6c:	stp	x0, x7, [x25]
1021b9d70:	str	x0, [x6]
1021b9d74:	ldp	x0, x1, [sp, #0x138]
1021b9d78:	adrp	x9, 28062 ; 0x108f57000
1021b9d7c:	add	x9, x9, #0xc68
1021b9d80:	mov	x6, x3
1021b9d84:	ldr	x3, [sp, #0x68]
1021b9d88:	b	0x1021b9b8c
1021b9d8c:	str	x1, [sp, #0x58]
1021b9d90:	str	x0, [sp, #0x98]
1021b9d94:	ldr	x1, [sp, #0x88]
1021b9d98:	add	x1, x1, #0x1
1021b9d9c:	str	x1, [sp, #0x78]
1021b9da0:	add	x1, sp, #0xd8
1021b9da4:	stp	xzr, xzr, [x1]
1021b9da8:	stp	xzr, xzr, [x1, #0x10]
1021b9dac:	stp	xzr, xzr, [x1, #0x20]
1021b9db0:	ldr	x1, [sp, #0x68]
1021b9db4:	add	x0, x1, #0x1
1021b9db8:	bl	0x100086f50
1021b9dbc:	adrp	x1, 25156 ; 0x1083fd000
1021b9dc0:	add	x1, x1, #0x8
1021b9dc4:	stp	x1, x0, [sp, #0xd8]
1021b9dc8:	ldr	x0, [sp, #0xa0]
1021b9dcc:	ldr	x1, [sp, #0x60]
1021b9dd0:	bl	0x100086fc0
1021b9dd4:	adrp	x1, 25155 ; 0x1083fc000
1021b9dd8:	add	x1, x1, #0xdc8
1021b9ddc:	stp	x1, x0, [sp, #0xe8]
1021b9de0:	ldr	x0, [sp, #0x98]
1021b9de4:	ldr	x1, [sp, #0x58]
1021b9de8:	bl	0x100086fc0
1021b9dec:	adrp	x1, 25155 ; 0x1083fc000
1021b9df0:	add	x1, x1, #0xdc8
1021b9df4:	stp	x1, x0, [sp, #0xf8]
1021b9df8:	adrp	x0, 4561 ; 0x10338a000
1021b9dfc:	add	x0, x0, #0x386
1021b9e00:	mov	x1, #0xd
1021b9e04:	add	x2, sp, #0xd8
1021b9e08:	orr	x3, xzr, #0x3
1021b9e0c:	mov	x4, x3
1021b9e10:	bl	0x100112000
1021b9e14:	ldp	x3, x2, [sp, #0x78]
1021b9e18:	cmp	x2, x3
1021b9e1c:	b.lo	0x1021b9e28
1021b9e20:	ldr	x4, [sp, #0xb0]
1021b9e24:	b	0x1021b9e58
1021b9e28:	str	x1, [sp, #0x78]
1021b9e2c:	str	x0, [sp, #0xa8]
1021b9e30:	ldr	x0, [sp, #0xb0]
1021b9e34:	mov	x1, x3
1021b9e38:	orr	x3, xzr, #0x1
1021b9e3c:	adrp	x4, 25155 ; 0x1083fc000
1021b9e40:	add	x4, x4, #0xdc8
1021b9e44:	bl	0x10008c680
1021b9e48:	mov	x3, x1
1021b9e4c:	mov	x4, x0
1021b9e50:	ldr	x0, [sp, #0xa8]
1021b9e54:	ldr	x1, [sp, #0x78]
1021b9e58:	sub	x5, x3, #0x1
1021b9e5c:	add	x5, x4, x5, lsl #4
1021b9e60:	str	x1, [x5, #0x8]
1021b9e64:	adrp	x27, 41209 ; 0x10c2b2000
1021b9e68:	ldr	w6, [x27, #0x360]
1021b9e6c:	cbz	w6, 0x1021b9e7c
1021b9e70:	ldr	x6, [x5]
1021b9e74:	bl	0x100091de0
1021b9e78:	stp	x0, x6, [x25]
1021b9e7c:	str	x0, [x5]
1021b9e80:	ldp	x0, x1, [sp, #0x138]
1021b9e84:	adrp	x9, 28062 ; 0x108f57000
1021b9e88:	add	x9, x9, #0xc68
1021b9e8c:	mov	x6, x3
1021b9e90:	mov	x5, x4
1021b9e94:	ldr	x3, [sp, #0x68]
1021b9e98:	ldrb	w4, [sp, #0x57]
1021b9e9c:	b	0x1021b9b8c
1021b9ea0:	add	x3, sp, #0x130
1021b9ea4:	mov	x4, sp
1021b9ea8:	sub	x3, x3, x4
1021b9eac:	mov	x0, x5
1021b9eb0:	sub	x4, x5, x4
1021b9eb4:	cmp	x4, x3
1021b9eb8:	b.hs	0x1021b9ed4
1021b9ebc:	mov	x1, x0
1021b9ec0:	mov	x2, x6
1021b9ec4:	adrp	x0, 25155 ; 0x1083fc000
1021b9ec8:	add	x0, x0, #0xdc8
1021b9ecc:	bl	0x100068870
1021b9ed0:	mov	x6, x1
1021b9ed4:	mov	x1, x6
1021b9ed8:	ldp	x29, x30, [sp, #-0x8]
1021b9edc:	add	sp, sp, #0x130
1021b9ee0:	ret
1021b9ee4:	stp	x0, x1, [sp, #0x8]
1021b9ee8:	str	x2, [sp, #0x18]
1021b9eec:	mov	x3, x30
1021b9ef0:	bl	0x10008fe50
1021b9ef4:	ldp	x0, x1, [sp, #0x8]
1021b9ef8:	ldr	x2, [sp, #0x18]
1021b9efc:	b	0x1021b9b50

# ====== 0x1021b9f00  google3/third_party/jetski/model_api/backends/components/websearch/websearch.summaryWithCitations ======
1021b9f00:	ldr	x16, [x28, #0x10]
1021b9f04:	sub	x17, sp, #0x70
1021b9f08:	cmp	x17, x16
1021b9f0c:	b.ls	0x1021ba2a0
1021b9f10:	str	x30, [sp, #-0xf0]!
1021b9f14:	stur	x29, [sp, #-0x8]
1021b9f18:	sub	x29, sp, #0x8
1021b9f1c:	str	x2, [sp, #0x108]
1021b9f20:	str	x12, [sp, #0x158]
1021b9f24:	stp	x0, x1, [sp, #0xf8]
1021b9f28:	str	x11, [sp, #0x150]
1021b9f2c:	stp	x8, x9, [sp, #0x138]
1021b9f30:	stp	x6, x7, [sp, #0x128]
1021b9f34:	stp	x4, x5, [sp, #0x118]
1021b9f38:	str	x3, [sp, #0x110]
1021b9f3c:	mov	x10, xzr
1021b9f40:	mov	x13, xzr
1021b9f44:	mov	x14, xzr
1021b9f48:	mov	x15, xzr
1021b9f4c:	mov	x16, xzr
1021b9f50:	b	0x1021b9f80
1021b9f54:	ldr	x9, [sp, #0x90]
1021b9f58:	add	x10, x9, #0x1
1021b9f5c:	ldp	x3, x4, [sp, #0x110]
1021b9f60:	ldp	x5, x6, [sp, #0x120]
1021b9f64:	ldr	x7, [sp, #0x130]
1021b9f68:	ldp	x11, x12, [sp, #0x150]
1021b9f6c:	mov	x13, x0
1021b9f70:	mov	x15, x2
1021b9f74:	mov	x16, x1
1021b9f78:	ldp	x0, x1, [sp, #0xf8]
1021b9f7c:	ldr	x2, [sp, #0x108]
1021b9f80:	str	x16, [sp, #0x68]
1021b9f84:	str	x14, [sp, #0xa8]
1021b9f88:	cmp	x12, x10
1021b9f8c:	b.le	0x1021ba1e8
1021b9f90:	str	x10, [sp, #0x90]
1021b9f94:	str	x15, [sp, #0x70]
1021b9f98:	strb	w13, [sp, #0x57]
1021b9f9c:	ldr	x9, [x11, x10, lsl #3]
1021b9fa0:	str	x9, [sp, #0xa0]
1021b9fa4:	cbz	x9, 0x1021b9fb0
1021b9fa8:	ldr	x17, [x9, #0x8]
1021b9fac:	b	0x1021b9fb4
1021b9fb0:	mov	x17, xzr
1021b9fb4:	mov	x8, x1
1021b9fb8:	mov	x1, x2
1021b9fbc:	mov	x2, x3
1021b9fc0:	mov	x3, x4
1021b9fc4:	mov	x4, x5
1021b9fc8:	mov	x5, x6
1021b9fcc:	mov	x6, x7
1021b9fd0:	mov	x7, x0
1021b9fd4:	mov	x0, x17
1021b9fd8:	bl	0x1021ba2f0
1021b9fdc:	tbnz	w1, #0x0, 0x1021b9ff0
1021b9fe0:	ldrb	w0, [sp, #0x57]
1021b9fe4:	ldp	x1, x2, [sp, #0x68]
1021b9fe8:	ldr	x14, [sp, #0xa8]
1021b9fec:	b	0x1021b9f54
1021b9ff0:	str	x0, [sp, #0x78]
1021b9ff4:	orr	x0, xzr, #0x20
1021b9ff8:	adrp	x1, 26078 ; 0x108797000
1021b9ffc:	add	x1, x1, #0xec0
1021ba000:	orr	x2, xzr, #0x1
1021ba004:	bl	0x100022410
1021ba008:	ldr	x1, [sp, #0xa0]
1021ba00c:	cbz	x1, 0x1021ba018
1021ba010:	ldp	x9, x10, [x1, #0x10]
1021ba014:	b	0x1021ba020
1021ba018:	mov	x10, xzr
1021ba01c:	mov	x9, xzr
1021ba020:	str	x0, [sp, #0xb0]
1021ba024:	str	x10, [sp, #0x60]
1021ba028:	str	x9, [sp, #0x98]
1021ba02c:	mov	x11, xzr
1021ba030:	ldp	x13, x12, [sp, #0x138]
1021ba034:	b	0x1021ba03c
1021ba038:	add	x11, x11, #0x1
1021ba03c:	cmp	x11, x10
1021ba040:	b.ge	0x1021ba110
1021ba044:	ldrsw	x14, [x9, x11, lsl #2]
1021ba048:	tbnz	w14, #0x1f, 0x1021ba104
1021ba04c:	mov	x15, x14
1021ba050:	cmp	x12, x15
1021ba054:	b.le	0x1021ba0f8
1021ba058:	ldr	x15, [x13, x15, lsl #3]
1021ba05c:	cbz	x15, 0x1021ba084
1021ba060:	ldp	x15, x16, [x15, #0x8]
1021ba064:	adrp	x17, 28061 ; 0x108f57000
1021ba068:	add	x17, x17, #0xc68
1021ba06c:	cmp	x15, x17
1021ba070:	b.eq	0x1021ba078
1021ba074:	mov	x16, xzr
1021ba078:	b.ne	0x1021ba08c
1021ba07c:	ldr	x15, [x16]
1021ba080:	b	0x1021ba090
1021ba084:	adrp	x17, 28061 ; 0x108f57000
1021ba088:	add	x17, x17, #0xc68
1021ba08c:	mov	x15, xzr
1021ba090:	cbz	x15, 0x1021ba038
1021ba094:	str	x11, [sp, #0x88]
1021ba098:	stp	xzr, xzr, [sp, #0xd8]
1021ba09c:	add	x0, x14, #0x1
1021ba0a0:	bl	0x10001dac0
1021ba0a4:	adrp	x1, 25154 ; 0x1083fc000
1021ba0a8:	add	x1, x1, #0xf08
1021ba0ac:	stp	x1, x0, [sp, #0xd8]
1021ba0b0:	adrp	x0, 28029 ; 0x108f37000
1021ba0b4:	add	x0, x0, #0x388
1021ba0b8:	ldr	x1, [sp, #0xb0]
1021ba0bc:	adrp	x2, 4376 ; 0x1032d2000
1021ba0c0:	add	x2, x2, #0x1b7
1021ba0c4:	orr	x3, xzr, #0x4
1021ba0c8:	add	x4, sp, #0xd8
1021ba0cc:	orr	x5, xzr, #0x1
1021ba0d0:	mov	x6, x5
1021ba0d4:	bl	0x100111f40
1021ba0d8:	ldr	x0, [sp, #0xb0]
1021ba0dc:	ldr	x9, [sp, #0x98]
1021ba0e0:	ldr	x10, [sp, #0x60]
1021ba0e4:	ldr	x11, [sp, #0x88]
1021ba0e8:	ldp	x13, x12, [sp, #0x138]
1021ba0ec:	adrp	x17, 28061 ; 0x108f57000
1021ba0f0:	add	x17, x17, #0xc68
1021ba0f4:	b	0x1021ba038
1021ba0f8:	adrp	x17, 28061 ; 0x108f57000
1021ba0fc:	add	x17, x17, #0xc68
1021ba100:	b	0x1021ba038
1021ba104:	adrp	x17, 28061 ; 0x108f57000
1021ba108:	add	x17, x17, #0xc68
1021ba10c:	b	0x1021ba038
1021ba110:	ldp	x9, x10, [x0, #0x8]
1021ba114:	cbz	x10, 0x1021ba1d8
1021ba118:	mov	x11, x9
1021ba11c:	neg	x9, x9
1021ba120:	cmp	x10, x9
1021ba124:	b.hi	0x1021ba290
1021ba128:	ldr	x9, [sp, #0x68]
1021ba12c:	add	x1, x9, #0x1
1021ba130:	ldr	x2, [sp, #0x70]
1021ba134:	cmp	x2, x1
1021ba138:	b.lo	0x1021ba148
1021ba13c:	ldr	x14, [sp, #0xa8]
1021ba140:	ldrb	w0, [sp, #0x57]
1021ba144:	b	0x1021ba19c
1021ba148:	str	x10, [sp, #0x58]
1021ba14c:	str	x11, [sp, #0xb8]
1021ba150:	cmp	x1, #0x1
1021ba154:	b.gt	0x1021ba178
1021ba158:	ldrb	w0, [sp, #0x57]
1021ba15c:	tbnz	w0, #0x0, 0x1021ba178
1021ba160:	add	x14, sp, #0xc0
1021ba164:	stp	xzr, xzr, [x14]
1021ba168:	str	xzr, [x14, #0x10]
1021ba16c:	orr	x2, xzr, #0x1
1021ba170:	orr	x0, xzr, #0x1
1021ba174:	b	0x1021ba19c
1021ba178:	ldr	x0, [sp, #0xa8]
1021ba17c:	orr	x3, xzr, #0x1
1021ba180:	adrp	x4, 26109 ; 0x1087b7000
1021ba184:	add	x4, x4, #0x3f0
1021ba188:	bl	0x10008c680
1021ba18c:	ldr	x10, [sp, #0x58]
1021ba190:	ldr	x11, [sp, #0xb8]
1021ba194:	mov	x14, x0
1021ba198:	ldrb	w0, [sp, #0x57]
1021ba19c:	add	x9, x1, x1, lsl #1
1021ba1a0:	lsl	x9, x9, #3
1021ba1a4:	sub	x9, x9, #0x18
1021ba1a8:	ldr	x15, [sp, #0x78]
1021ba1ac:	str	x15, [x14, x9]
1021ba1b0:	add	x9, x14, x9
1021ba1b4:	str	x10, [x9, #0x10]
1021ba1b8:	adrp	x27, 41208 ; 0x10c2b2000
1021ba1bc:	ldr	w10, [x27, #0x360]
1021ba1c0:	cbz	w10, 0x1021ba1d0
1021ba1c4:	ldr	x10, [x9, #0x8]
1021ba1c8:	bl	0x100091de0
1021ba1cc:	stp	x11, x10, [x25]
1021ba1d0:	str	x11, [x9, #0x8]
1021ba1d4:	b	0x1021b9f54
1021ba1d8:	ldp	x1, x2, [sp, #0x68]
1021ba1dc:	ldrb	w0, [sp, #0x57]
1021ba1e0:	ldr	x14, [sp, #0xa8]
1021ba1e4:	b	0x1021b9f54
1021ba1e8:	adrp	x0, 21781 ; 0x1076cf000
1021ba1ec:	add	x0, x0, #0x8e0
1021ba1f0:	nop
1021ba1f4:	mov	x1, x14
1021ba1f8:	mov	x2, x16
1021ba1fc:	mov	x3, x15
1021ba200:	mov	x4, x2
1021ba204:	adrp	x5, 28186 ; 0x108fd4000
1021ba208:	add	x5, x5, #0x208
1021ba20c:	bl	0x1021ba930
1021ba210:	ldr	x6, [sp, #0x68]
1021ba214:	sub	x6, x6, #0x1
1021ba218:	ldp	x1, x0, [sp, #0xf8]
1021ba21c:	b	0x1021ba250
1021ba220:	str	x6, [sp, #0x80]
1021ba224:	sub	x7, x2, x0
1021ba228:	sub	x6, x0, x2
1021ba22c:	and	x7, x2, x7, asr #63
1021ba230:	add	x5, x1, x7
1021ba234:	mov	x0, xzr
1021ba238:	bl	0x10006be20
1021ba23c:	ldr	x7, [sp, #0x80]
1021ba240:	sub	x6, x7, #0x1
1021ba244:	mov	x2, x0
1021ba248:	mov	x0, x1
1021ba24c:	mov	x1, x2
1021ba250:	tbnz	x6, #0x3f, 0x1021ba274
1021ba254:	add	x7, x6, x6, lsl #1
1021ba258:	ldr	x8, [sp, #0xa8]
1021ba25c:	ldr	x2, [x8, x7, lsl #3]
1021ba260:	add	x7, x8, x7, lsl #3
1021ba264:	ldp	x3, x4, [x7, #0x8]
1021ba268:	cmp	x0, x2
1021ba26c:	b.hs	0x1021ba220
1021ba270:	b	0x1021ba28c
1021ba274:	mov	x2, x0
1021ba278:	mov	x0, x1
1021ba27c:	mov	x1, x2
1021ba280:	ldur	x29, [sp, #-0x8]
1021ba284:	ldr	x30, [sp], #0xf0
1021ba288:	ret
1021ba28c:	bl	0x1000920b0
1021ba290:	cbz	x11, 0x1021ba298
1021ba294:	bl	0x10007d670
1021ba298:	bl	0x10007d6b0
1021ba29c:	nop
1021ba2a0:	stp	x0, x1, [sp, #0x8]
1021ba2a4:	stp	x2, x3, [sp, #0x18]
1021ba2a8:	stp	x4, x5, [sp, #0x28]
1021ba2ac:	stp	x6, x7, [sp, #0x38]
1021ba2b0:	stp	x8, x9, [sp, #0x48]
1021ba2b4:	stp	x10, x11, [sp, #0x58]
1021ba2b8:	stp	x12, x13, [sp, #0x68]
1021ba2bc:	mov	x3, x30
1021ba2c0:	bl	0x10008fe50
1021ba2c4:	ldp	x0, x1, [sp, #0x8]
1021ba2c8:	ldp	x2, x3, [sp, #0x18]
1021ba2cc:	ldp	x4, x5, [sp, #0x28]
1021ba2d0:	ldp	x6, x7, [sp, #0x38]
1021ba2d4:	ldp	x8, x9, [sp, #0x48]
1021ba2d8:	ldp	x10, x11, [sp, #0x58]
1021ba2dc:	ldp	x12, x13, [sp, #0x68]
1021ba2e0:	b	0x1021b9f00
1021ba2e4:	udf	#0x0
1021ba2e8:	udf	#0x0
1021ba2ec:	udf	#0x0

# ====== 0x1021ba2f0  google3/third_party/jetski/model_api/backends/components/websearch/websearch.resolveCitationOffset ======
1021ba2f0:	ldr	x16, [x28, #0x10]
1021ba2f4:	cmp	sp, x16
1021ba2f8:	b.ls	0x1021ba678
1021ba2fc:	str	x30, [sp, #-0x80]!
1021ba300:	stur	x29, [sp, #-0x8]
1021ba304:	sub	x29, sp, #0x8
1021ba308:	str	x1, [sp, #0x90]
1021ba30c:	str	x4, [sp, #0xa8]
1021ba310:	str	x7, [sp, #0xc0]
1021ba314:	cbz	x0, 0x1021ba4c0
1021ba318:	str	x7, [sp, #0xc0]
1021ba31c:	stp	x4, x5, [sp, #0xa8]
1021ba320:	str	x1, [sp, #0x90]
1021ba324:	str	x8, [sp, #0xc8]
1021ba328:	ldpsw	x6, x9, [x0, #0x8]
1021ba32c:	ldrsw	x10, [x0, #0x10]
1021ba330:	ldp	x11, x3, [x0, #0x18]
1021ba334:	str	x3, [sp, #0x28]
1021ba338:	str	x11, [sp, #0x70]
1021ba33c:	str	x9, [sp, #0x30]
1021ba340:	str	x10, [sp, #0x50]
1021ba344:	nop
1021ba348:	tbnz	x6, #0x3f, 0x1021ba484
1021ba34c:	cmp	x2, x6
1021ba350:	b.le	0x1021ba378
1021ba354:	ldr	x12, [x1, x6, lsl #3]
1021ba358:	cbz	x12, 0x1021ba378
1021ba35c:	ldrb	w12, [x12, #0x28]
1021ba360:	tbz	w12, #0x0, 0x1021ba378
1021ba364:	mov	x0, xzr
1021ba368:	mov	x1, xzr
1021ba36c:	ldur	x29, [sp, #-0x8]
1021ba370:	ldr	x30, [sp], #0x80
1021ba374:	ret
1021ba378:	tbnz	x6, #0x3f, 0x1021ba478
1021ba37c:	b.le	0x1021ba46c
1021ba380:	cmp	x5, x6
1021ba384:	b.ls	0x1021ba670
1021ba388:	ldr	x12, [x4, x6, lsl #3]
1021ba38c:	tbnz	x12, #0x3f, 0x1021ba460
1021ba390:	ldr	x13, [x1, x6, lsl #3]
1021ba394:	cbz	x13, 0x1021ba3bc
1021ba398:	ldp	x13, x14, [x13, #0x8]
1021ba39c:	adrp	x15, 28030 ; 0x108f38000
1021ba3a0:	add	x15, x15, #0x908
1021ba3a4:	cmp	x13, x15
1021ba3a8:	b.eq	0x1021ba3b0
1021ba3ac:	mov	x14, xzr
1021ba3b0:	b.ne	0x1021ba3c4
1021ba3b4:	ldp	x13, x14, [x14]
1021ba3b8:	b	0x1021ba3cc
1021ba3bc:	adrp	x15, 28030 ; 0x108f38000
1021ba3c0:	add	x15, x15, #0x908
1021ba3c4:	mov	x14, xzr
1021ba3c8:	mov	x13, xzr
1021ba3cc:	tbnz	x9, #0x3f, 0x1021ba48c
1021ba3d0:	cmp	x10, x9
1021ba3d4:	b.lt	0x1021ba48c
1021ba3d8:	cmp	x10, #0x0
1021ba3dc:	b.le	0x1021ba48c
1021ba3e0:	cmp	x14, x10
1021ba3e4:	b.lt	0x1021ba48c
1021ba3e8:	cbz	x3, 0x1021ba42c
1021ba3ec:	sub	x14, x10, x9
1021ba3f0:	sub	x16, x9, x10
1021ba3f4:	and	x16, x9, x16, asr #63
1021ba3f8:	add	x0, x13, x16
1021ba3fc:	cmp	x3, x14
1021ba400:	b.ne	0x1021ba48c
1021ba404:	str	x6, [sp, #0x38]
1021ba408:	str	x12, [sp, #0x68]
1021ba40c:	str	x2, [sp, #0x98]
1021ba410:	mov	x1, x11
1021ba414:	mov	x2, x14
1021ba418:	bl	0x10000c320
1021ba41c:	tbz	w0, #0x0, 0x1021ba434
1021ba420:	ldp	x7, x8, [sp, #0xc0]
1021ba424:	ldr	x10, [sp, #0x50]
1021ba428:	ldr	x12, [sp, #0x68]
1021ba42c:	add	x0, x12, x10
1021ba430:	b	0x1021ba640
1021ba434:	ldp	x1, x2, [sp, #0x90]
1021ba438:	ldr	x3, [sp, #0x28]
1021ba43c:	ldp	x4, x5, [sp, #0xa8]
1021ba440:	ldr	x6, [sp, #0x38]
1021ba444:	ldp	x7, x8, [sp, #0xc0]
1021ba448:	ldr	x9, [sp, #0x30]
1021ba44c:	ldr	x10, [sp, #0x50]
1021ba450:	ldr	x11, [sp, #0x70]
1021ba454:	adrp	x15, 28030 ; 0x108f38000
1021ba458:	add	x15, x15, #0x908
1021ba45c:	b	0x1021ba48c
1021ba460:	adrp	x15, 28030 ; 0x108f38000
1021ba464:	add	x15, x15, #0x908
1021ba468:	b	0x1021ba48c
1021ba46c:	adrp	x15, 28030 ; 0x108f38000
1021ba470:	add	x15, x15, #0x908
1021ba474:	b	0x1021ba48c
1021ba478:	adrp	x15, 28030 ; 0x108f38000
1021ba47c:	add	x15, x15, #0x908
1021ba480:	b	0x1021ba48c
1021ba484:	adrp	x15, 28030 ; 0x108f38000
1021ba488:	add	x15, x15, #0x908
1021ba48c:	cbz	x3, 0x1021ba4d4
1021ba490:	sub	x12, x9, x10
1021ba494:	sub	x13, x10, x9
1021ba498:	str	x13, [sp, #0x68]
1021ba49c:	and	x12, x9, x12, asr #63
1021ba4a0:	str	x12, [sp, #0x60]
1021ba4a4:	cmp	x6, #0x0
1021ba4a8:	csel	x6, x6, xzr, ge
1021ba4ac:	cmp	x2, x6
1021ba4b0:	csel	x6, x2, x6, lt
1021ba4b4:	str	x6, [sp, #0x40]
1021ba4b8:	mov	x14, xzr
1021ba4bc:	b	0x1021ba4ec
1021ba4c0:	mov	x0, xzr
1021ba4c4:	mov	x1, xzr
1021ba4c8:	ldur	x29, [sp, #-0x8]
1021ba4cc:	ldr	x30, [sp], #0x80
1021ba4d0:	ret
1021ba4d4:	mov	x0, xzr
1021ba4d8:	mov	x1, xzr
1021ba4dc:	ldur	x29, [sp, #-0x8]
1021ba4e0:	ldr	x30, [sp], #0x80
1021ba4e4:	ret
1021ba4e8:	add	x14, x14, #0x1
1021ba4ec:	cmp	x14, x6
1021ba4f0:	b.ge	0x1021ba5ac
1021ba4f4:	cmp	x5, x14
1021ba4f8:	b.ls	0x1021ba638
1021ba4fc:	ldr	x16, [x4, x14, lsl #3]
1021ba500:	tbnz	x16, #0x3f, 0x1021ba4e8
1021ba504:	ldr	x17, [x1, x14, lsl #3]
1021ba508:	cbz	x17, 0x1021ba528
1021ba50c:	ldp	x17, x19, [x17, #0x8]
1021ba510:	cmp	x17, x15
1021ba514:	b.eq	0x1021ba51c
1021ba518:	mov	x19, xzr
1021ba51c:	b.ne	0x1021ba528
1021ba520:	ldp	x17, x19, [x19]
1021ba524:	b	0x1021ba530
1021ba528:	mov	x19, xzr
1021ba52c:	mov	x17, xzr
1021ba530:	tbnz	x9, #0x3f, 0x1021ba4e8
1021ba534:	cmp	x10, x9
1021ba538:	b.lt	0x1021ba4e8
1021ba53c:	cmp	x19, x10
1021ba540:	b.lt	0x1021ba4e8
1021ba544:	add	x0, x17, x12
1021ba548:	cmp	x3, x13
1021ba54c:	b.ne	0x1021ba4e8
1021ba550:	str	x14, [sp, #0x48]
1021ba554:	str	x16, [sp, #0x58]
1021ba558:	mov	x1, x11
1021ba55c:	mov	x2, x13
1021ba560:	bl	0x10000c320
1021ba564:	tbnz	w0, #0x0, 0x1021ba59c
1021ba568:	ldr	x1, [sp, #0x90]
1021ba56c:	ldr	x3, [sp, #0x28]
1021ba570:	ldp	x4, x5, [sp, #0xa8]
1021ba574:	ldr	x6, [sp, #0x40]
1021ba578:	ldp	x7, x8, [sp, #0xc0]
1021ba57c:	ldr	x9, [sp, #0x30]
1021ba580:	ldr	x10, [sp, #0x50]
1021ba584:	ldr	x11, [sp, #0x70]
1021ba588:	ldp	x12, x13, [sp, #0x60]
1021ba58c:	ldr	x14, [sp, #0x48]
1021ba590:	adrp	x15, 28030 ; 0x108f38000
1021ba594:	add	x15, x15, #0x908
1021ba598:	b	0x1021ba4e8
1021ba59c:	ldp	x3, x2, [sp, #0x50]
1021ba5a0:	add	x0, x2, x3
1021ba5a4:	ldp	x3, x2, [sp, #0xc0]
1021ba5a8:	b	0x1021ba608
1021ba5ac:	mov	x0, x7
1021ba5b0:	mov	x1, x8
1021ba5b4:	mov	x2, x11
1021ba5b8:	bl	0x100012b50
1021ba5bc:	tbnz	x0, #0x3f, 0x1021ba4d4
1021ba5c0:	ldr	x2, [sp, #0x28]
1021ba5c4:	add	x0, x0, x2
1021ba5c8:	ldp	x3, x2, [sp, #0xc0]
1021ba5cc:	b	0x1021ba5d4
1021ba5d0:	add	x0, x0, #0x1
1021ba5d4:	cmp	x2, x0
1021ba5d8:	b.le	0x1021ba5f0
1021ba5dc:	b.ls	0x1021ba600
1021ba5e0:	ldrb	w4, [x3, x0]
1021ba5e4:	and	x4, x4, #0xc0
1021ba5e8:	cmp	w4, #0x80
1021ba5ec:	b.eq	0x1021ba5d0
1021ba5f0:	orr	x1, xzr, #0x1
1021ba5f4:	ldur	x29, [sp, #-0x8]
1021ba5f8:	ldr	x30, [sp], #0x80
1021ba5fc:	ret
1021ba600:	bl	0x1000920b0
1021ba604:	add	x0, x0, #0x1
1021ba608:	cmp	x2, x0
1021ba60c:	b.le	0x1021ba624
1021ba610:	b.ls	0x1021ba634
1021ba614:	ldrb	w4, [x3, x0]
1021ba618:	and	x4, x4, #0xc0
1021ba61c:	cmp	w4, #0x80
1021ba620:	b.eq	0x1021ba604
1021ba624:	orr	x1, xzr, #0x1
1021ba628:	ldur	x29, [sp, #-0x8]
1021ba62c:	ldr	x30, [sp], #0x80
1021ba630:	ret
1021ba634:	bl	0x1000920b0
1021ba638:	bl	0x1000920b0
1021ba63c:	add	x0, x0, #0x1
1021ba640:	cmp	x8, x0
1021ba644:	b.le	0x1021ba65c
1021ba648:	b.ls	0x1021ba66c
1021ba64c:	ldrb	w2, [x7, x0]
1021ba650:	and	x2, x2, #0xc0
1021ba654:	cmp	w2, #0x80
1021ba658:	b.eq	0x1021ba63c
1021ba65c:	orr	x1, xzr, #0x1
1021ba660:	ldur	x29, [sp, #-0x8]
1021ba664:	ldr	x30, [sp], #0x80
1021ba668:	ret
1021ba66c:	bl	0x1000920b0
1021ba670:	bl	0x1000920b0
1021ba674:	nop
1021ba678:	stp	x0, x1, [sp, #0x8]
1021ba67c:	stp	x2, x3, [sp, #0x18]
1021ba680:	stp	x4, x5, [sp, #0x28]
1021ba684:	stp	x6, x7, [sp, #0x38]
1021ba688:	str	x8, [sp, #0x48]
1021ba68c:	mov	x3, x30
1021ba690:	bl	0x10008fe50
1021ba694:	ldp	x0, x1, [sp, #0x8]
1021ba698:	ldp	x2, x3, [sp, #0x18]
1021ba69c:	ldp	x4, x5, [sp, #0x28]
1021ba6a0:	ldp	x6, x7, [sp, #0x38]
1021ba6a4:	ldr	x8, [sp, #0x48]
1021ba6a8:	b	0x1021ba2f0
1021ba6ac:	udf	#0x0

# ====== 0x1021ba6b0  google3/third_party/jetski/model_api/backends/components/websearch/websearch.collapseWhitespace ======
1021ba6b0:	ldr	x16, [x28, #0x10]
1021ba6b4:	cmp	sp, x16
1021ba6b8:	b.ls	0x1021ba6ec
1021ba6bc:	str	x30, [sp, #-0x40]!
1021ba6c0:	stur	x29, [sp, #-0x8]
1021ba6c4:	sub	x29, sp, #0x8
1021ba6c8:	str	x0, [sp, #0x48]
1021ba6cc:	bl	0x10012fea0
1021ba6d0:	adrp	x3, 6815 ; 0x103c59000
1021ba6d4:	add	x3, x3, #0x4c0
1021ba6d8:	orr	x4, xzr, #0x1
1021ba6dc:	bl	0x100130360
1021ba6e0:	ldur	x29, [sp, #-0x8]
1021ba6e4:	ldr	x30, [sp], #0x40
1021ba6e8:	ret
1021ba6ec:	stp	x0, x1, [sp, #0x8]
1021ba6f0:	mov	x3, x30
1021ba6f4:	bl	0x10008fe50
1021ba6f8:	ldp	x0, x1, [sp, #0x8]
1021ba6fc:	b	0x1021ba6b0

# ====== 0x1021ba700  google3/third_party/jetski/model_api/backends/components/websearch/websearch.escapeMarkdownDestination ======
1021ba700:	ldr	x16, [x28, #0x10]
1021ba704:	sub	x17, sp, #0x10
1021ba708:	cmp	x17, x16
1021ba70c:	b.ls	0x1021ba8ec
1021ba710:	str	x30, [sp, #-0x90]!
1021ba714:	stur	x29, [sp, #-0x8]
1021ba718:	sub	x29, sp, #0x8
1021ba71c:	str	x0, [sp, #0x98]
1021ba720:	bl	0x100132910
1021ba724:	cbz	x1, 0x1021ba760
1021ba728:	str	x0, [sp, #0x68]
1021ba72c:	str	x1, [sp, #0x58]
1021ba730:	orr	x0, xzr, #0x20
1021ba734:	adrp	x1, 26077 ; 0x108797000
1021ba738:	add	x1, x1, #0xec0
1021ba73c:	orr	x2, xzr, #0x1
1021ba740:	bl	0x100022410
1021ba744:	str	x0, [sp, #0x70]
1021ba748:	ldr	x1, [sp, #0x58]
1021ba74c:	bl	0x10012be10
1021ba750:	mov	x3, xzr
1021ba754:	ldr	x4, [sp, #0x58]
1021ba758:	ldp	x5, x6, [sp, #0x68]
1021ba75c:	b	0x1021ba778
1021ba760:	mov	x0, xzr
1021ba764:	mov	x1, xzr
1021ba768:	ldur	x29, [sp, #-0x8]
1021ba76c:	ldr	x30, [sp], #0x90
1021ba770:	ret
1021ba774:	add	x3, x3, #0x1
1021ba778:	cmp	x4, x3
1021ba77c:	b.le	0x1021ba8a8
1021ba780:	str	x3, [sp, #0x60]
1021ba784:	ldrb	w7, [x5, x3]
1021ba788:	cmp	w7, #0x20
1021ba78c:	b.ls	0x1021ba85c
1021ba790:	cmp	w7, #0x7f
1021ba794:	b.eq	0x1021ba85c
1021ba798:	orr	x8, x7, #0x1
1021ba79c:	ubfx	x8, x8, #0, #8
1021ba7a0:	cmp	w8, #0x29
1021ba7a4:	b.eq	0x1021ba85c
1021ba7a8:	orr	x8, x7, #0x2
1021ba7ac:	ubfx	x8, x8, #0, #8
1021ba7b0:	cmp	w8, #0x3e
1021ba7b4:	b.eq	0x1021ba85c
1021ba7b8:	cmp	w7, #0x5c
1021ba7bc:	b.eq	0x1021ba85c
1021ba7c0:	nop
1021ba7c4:	ldr	x8, [x6]
1021ba7c8:	cbz	x8, 0x1021ba7d8
1021ba7cc:	cmp	x6, x8
1021ba7d0:	b.eq	0x1021ba7f4
1021ba7d4:	b	0x1021ba8d4
1021ba7d8:	adrp	x27, 41208 ; 0x10c2b2000
1021ba7dc:	ldr	w8, [x27, #0x360]
1021ba7e0:	cbz	w8, 0x1021ba7f0
1021ba7e4:	ldr	x8, [x6]
1021ba7e8:	bl	0x100091de0
1021ba7ec:	stp	x6, x8, [x25]
1021ba7f0:	str	x6, [x6]
1021ba7f4:	ldp	x0, x8, [x6, #0x8]
1021ba7f8:	ldr	x2, [x6, #0x18]
1021ba7fc:	add	x1, x8, #0x1
1021ba800:	cmp	x2, x1
1021ba804:	b.hs	0x1021ba84c
1021ba808:	strb	w7, [sp, #0x57]
1021ba80c:	orr	x3, xzr, #0x1
1021ba810:	adrp	x4, 25154 ; 0x1083fc000
1021ba814:	add	x4, x4, #0xe48
1021ba818:	bl	0x10008c680
1021ba81c:	ldr	x5, [sp, #0x70]
1021ba820:	str	x2, [x5, #0x18]
1021ba824:	adrp	x27, 41208 ; 0x10c2b2000
1021ba828:	ldr	w6, [x27, #0x360]
1021ba82c:	cbz	w6, 0x1021ba83c
1021ba830:	ldr	x7, [x5, #0x8]
1021ba834:	bl	0x100091de0
1021ba838:	stp	x0, x7, [x25]
1021ba83c:	str	x0, [x5, #0x8]
1021ba840:	ldp	x4, x3, [sp, #0x58]
1021ba844:	ldp	x5, x6, [sp, #0x68]
1021ba848:	ldrb	w7, [sp, #0x57]
1021ba84c:	str	x1, [x6, #0x10]
1021ba850:	sub	x8, x1, #0x1
1021ba854:	strb	w7, [x0, x8]
1021ba858:	b	0x1021ba774
1021ba85c:	adrp	x8, 6951 ; 0x103ce1000
1021ba860:	add	x8, x8, #0x740
1021ba864:	add	x7, x8, x7, lsl #3
1021ba868:	adrp	x8, 25154 ; 0x1083fc000
1021ba86c:	add	x8, x8, #0xe48
1021ba870:	stp	x8, x7, [sp, #0x78]
1021ba874:	adrp	x0, 28029 ; 0x108f37000
1021ba878:	add	x0, x0, #0x388
1021ba87c:	mov	x1, x6
1021ba880:	adrp	x2, 4400 ; 0x1032ea000
1021ba884:	add	x2, x2, #0x66e
1021ba888:	orr	x3, xzr, #0x6
1021ba88c:	add	x4, sp, #0x78
1021ba890:	orr	x5, xzr, #0x1
1021ba894:	mov	x6, x5
1021ba898:	bl	0x100111f40
1021ba89c:	ldp	x4, x3, [sp, #0x58]
1021ba8a0:	ldp	x5, x6, [sp, #0x68]
1021ba8a4:	b	0x1021ba774
1021ba8a8:	ldp	x0, x1, [x6, #0x8]
1021ba8ac:	mov	x2, x0
1021ba8b0:	neg	x2, x2
1021ba8b4:	cmp	x1, x2
1021ba8b8:	b.hi	0x1021ba8c8
1021ba8bc:	ldur	x29, [sp, #-0x8]
1021ba8c0:	ldr	x30, [sp], #0x90
1021ba8c4:	ret
1021ba8c8:	cbz	x0, 0x1021ba8d0
1021ba8cc:	bl	0x10007d670
1021ba8d0:	bl	0x10007d6b0
1021ba8d4:	adrp	x0, 25154 ; 0x1083fc000
1021ba8d8:	add	x0, x0, #0xdc8
1021ba8dc:	adrp	x1, 21747 ; 0x1076ad000
1021ba8e0:	add	x1, x1, #0x710
1021ba8e4:	bl	0x100089790
1021ba8e8:	nop
1021ba8ec:	stp	x0, x1, [sp, #0x8]
1021ba8f0:	mov	x3, x30
1021ba8f4:	bl	0x10008fe50
1021ba8f8:	ldp	x0, x1, [sp, #0x8]
1021ba8fc:	b	0x1021ba700

# ====== 0x1021ba900  google3/third_party/jetski/model_api/backends/components/websearch/websearch.summaryWithCitations.func1 ======
1021ba900:	str	x1, [sp, #0x10]
1021ba904:	str	x4, [sp, #0x28]
1021ba908:	nop
1021ba90c:	cmp	x0, x3
1021ba910:	b.ge	0x1021ba91c
1021ba914:	mov	x0, #-0x1
1021ba918:	b	0x1021ba92c
1021ba91c:	b.le	0x1021ba928
1021ba920:	orr	x0, xzr, #0x1
1021ba924:	b	0x1021ba92c
1021ba928:	mov	x0, xzr
1021ba92c:	ret

# ====== 0x1025db150  google3/third_party/jetski/model_api/backends/components/genairequest/genairequest.hashToSessionID ======
1025db150:	ldr	x16, [x28, #0x10]
1025db154:	cmp	sp, x16
1025db158:	b.ls	0x1025db1c8
1025db15c:	str	x30, [sp, #-0x20]!
1025db160:	stur	x29, [sp, #-0x8]
1025db164:	sub	x29, sp, #0x8
1025db168:	str	x0, [sp, #0x28]
1025db16c:	cbnz	x0, 0x1025db178
1025db170:	adrp	x0, 40147 ; 0x10c2ae000
1025db174:	add	x0, x0, #0x780
1025db178:	mov	x2, #0x2325
1025db17c:	movk	x2, #0x8422, lsl #16
1025db180:	movk	x2, #0x9ce4, lsl #32
1025db184:	movk	x2, #0xcbf2, lsl #48
1025db188:	mov	x3, xzr
1025db18c:	mov	x4, #0x1b3
1025db190:	movk	x4, #0x100, lsl #32
1025db194:	b	0x1025db1a8
1025db198:	ldrb	w5, [x0, x3]
1025db19c:	eor	x5, x2, x5
1025db1a0:	mul	x2, x5, x4
1025db1a4:	add	x3, x3, #0x1
1025db1a8:	cmp	x1, x3
1025db1ac:	b.gt	0x1025db198
1025db1b0:	mov	x0, x2
1025db1b4:	mov	x1, #0xa
1025db1b8:	bl	0x100011490
1025db1bc:	ldur	x29, [sp, #-0x8]
1025db1c0:	ldr	x30, [sp], #0x20
1025db1c4:	ret
1025db1c8:	stp	x0, x1, [sp, #0x8]
1025db1cc:	mov	x3, x30
1025db1d0:	bl	0x10008fe50
1025db1d4:	ldp	x0, x1, [sp, #0x8]
1025db1d8:	b	0x1025db150
1025db1dc:	udf	#0x0

# ====== 0x1025db1e0  google3/third_party/jetski/model_api/backends/components/genairequest/genairequest.functionResponseFromString ======
1025db1e0:	ldr	x16, [x28, #0x10]
1025db1e4:	sub	x17, sp, #0x100
1025db1e8:	cmp	x17, x16
1025db1ec:	b.ls	0x1025db880
1025db1f0:	sub	x20, sp, #0x180
1025db1f4:	stp	x29, x30, [x20, #-0x8]
1025db1f8:	mov	sp, x20
1025db1fc:	sub	x29, sp, #0x8
1025db200:	str	x1, [sp, #0x190]
1025db204:	cbz	x3, 0x1025db210
1025db208:	ldp	x5, x6, [x3, #0xa0]
1025db20c:	b	0x1025db218
1025db210:	mov	x6, xzr
1025db214:	mov	x5, xzr
1025db218:	stp	x2, x3, [sp, #0x198]
1025db21c:	str	x1, [sp, #0x190]
1025db220:	cbnz	x6, 0x1025db260
1025db224:	cbz	x0, 0x1025db250
1025db228:	ldrb	w5, [x0, #0x70]
1025db22c:	tbz	w5, #0x0, 0x1025db240
1025db230:	mov	x4, #0x5
1025db234:	adrp	x5, 3329 ; 0x1032dc000
1025db238:	add	x5, x5, #0x3d6
1025db23c:	b	0x1025db264
1025db240:	orr	x4, xzr, #0x6
1025db244:	adrp	x5, 3342 ; 0x1032e9000
1025db248:	add	x5, x5, #0x468
1025db24c:	b	0x1025db264
1025db250:	orr	x4, xzr, #0x6
1025db254:	adrp	x5, 3342 ; 0x1032e9000
1025db258:	add	x5, x5, #0x468
1025db25c:	b	0x1025db264
1025db260:	mov	x4, x6
1025db264:	str	x0, [sp, #0x188]
1025db268:	str	x4, [sp, #0x80]
1025db26c:	str	x5, [sp, #0x100]
1025db270:	ldp	x5, x1, [x0, #0x20]
1025db274:	ldp	x2, x3, [x0, #0x90]
1025db278:	ldr	x4, [x0, #0xa0]
1025db27c:	mov	x0, x5
1025db280:	bl	0x100a08730
1025db284:	str	x0, [sp, #0x110]
1025db288:	str	x1, [sp, #0x88]
1025db28c:	ldr	x5, [sp, #0x188]
1025db290:	ldp	x6, x7, [x5, #0x90]
1025db294:	str	x7, [sp, #0xc0]
1025db298:	str	x6, [sp, #0x170]
1025db29c:	mov	x2, xzr
1025db2a0:	mov	x3, xzr
1025db2a4:	mov	x4, xzr
1025db2a8:	mov	x8, xzr
1025db2ac:	mov	x9, xzr
1025db2b0:	b	0x1025db2d4
1025db2b4:	ldr	x5, [sp, #0xb8]
1025db2b8:	add	x5, x5, #0x1
1025db2bc:	ldr	x6, [sp, #0x170]
1025db2c0:	ldr	x7, [sp, #0xc0]
1025db2c4:	mov	x3, x0
1025db2c8:	mov	x4, x2
1025db2cc:	mov	x9, x1
1025db2d0:	mov	x2, x5
1025db2d4:	cmp	x2, x7
1025db2d8:	b.ge	0x1025db648
1025db2dc:	str	x2, [sp, #0xb8]
1025db2e0:	stp	x9, x4, [sp, #0xa0]
1025db2e4:	str	x8, [sp, #0x128]
1025db2e8:	strb	w3, [sp, #0x5f]
1025db2ec:	ldr	x3, [x6, x2, lsl #3]
1025db2f0:	str	x3, [sp, #0xf8]
1025db2f4:	ldp	x1, x2, [x3, #0x8]
1025db2f8:	ldr	x0, [sp, #0x1a0]
1025db2fc:	bl	0x100c1a060
1025db300:	tbz	w0, #0x0, 0x1025db594
1025db304:	ldr	x3, [sp, #0xf8]
1025db308:	ldp	x4, x5, [x3, #0x28]
1025db30c:	adrp	x6, 26972 ; 0x108f37000
1025db310:	add	x6, x6, #0xa08
1025db314:	cmp	x4, x6
1025db318:	b.ne	0x1025db324
1025db31c:	mov	x0, x5
1025db320:	b	0x1025db32c
1025db324:	mov	x0, x5
1025db328:	mov	x5, xzr
1025db32c:	b.ne	0x1025db338
1025db330:	ldr	x4, [x5, #0x8]
1025db334:	b	0x1025db33c
1025db338:	mov	x4, xzr
1025db33c:	cbnz	x4, 0x1025db448
1025db340:	ldr	x4, [x3, #0x40]
1025db344:	cbnz	x4, 0x1025db354
1025db348:	ldp	x1, x2, [sp, #0xa0]
1025db34c:	ldr	x0, [sp, #0x128]
1025db350:	b	0x1025db43c
1025db354:	ldp	x4, x5, [x3, #0x8]
1025db358:	str	x4, [sp, #0x118]
1025db35c:	str	x5, [sp, #0x90]
1025db360:	ldp	x3, x4, [x3, #0x38]
1025db364:	str	x4, [sp, #0x60]
1025db368:	str	x3, [sp, #0xc8]
1025db36c:	orr	x0, xzr, #0x20
1025db370:	adrp	x1, 25416 ; 0x108923000
1025db374:	add	x1, x1, #0x300
1025db378:	orr	x2, xzr, #0x1
1025db37c:	bl	0x100022410
1025db380:	str	x0, [sp, #0xe8]
1025db384:	orr	x0, xzr, #0x30
1025db388:	adrp	x1, 25416 ; 0x108923000
1025db38c:	add	x1, x1, #0x258
1025db390:	orr	x2, xzr, #0x1
1025db394:	bl	0x100022750
1025db398:	ldr	x3, [sp, #0x60]
1025db39c:	str	x3, [x0, #0x8]
1025db3a0:	adrp	x27, 40151 ; 0x10c2b2000
1025db3a4:	ldr	w3, [x27, #0x360]
1025db3a8:	cbnz	w3, 0x1025db3bc
1025db3ac:	ldr	x5, [sp, #0xe8]
1025db3b0:	ldr	x7, [sp, #0xc8]
1025db3b4:	ldr	x8, [sp, #0x118]
1025db3b8:	b	0x1025db3d8
1025db3bc:	ldr	x5, [sp, #0xe8]
1025db3c0:	ldr	x6, [x5, #0x8]
1025db3c4:	bl	0x100091e00
1025db3c8:	ldr	x7, [sp, #0xc8]
1025db3cc:	ldr	x8, [sp, #0x118]
1025db3d0:	stp	x7, x8, [x25]
1025db3d4:	stp	x0, x6, [x25, #0x10]
1025db3d8:	str	x7, [x0]
1025db3dc:	ldr	x6, [sp, #0x90]
1025db3e0:	stp	x8, x6, [x0, #0x10]
1025db3e4:	str	x0, [x5, #0x8]
1025db3e8:	ldr	x6, [sp, #0xa0]
1025db3ec:	add	x1, x6, #0x1
1025db3f0:	ldr	x2, [sp, #0xa8]
1025db3f4:	cmp	x2, x1
1025db3f8:	b.lo	0x1025db404
1025db3fc:	ldr	x0, [sp, #0x128]
1025db400:	b	0x1025db41c
1025db404:	ldr	x0, [sp, #0x128]
1025db408:	orr	x3, xzr, #0x1
1025db40c:	adrp	x4, 22305 ; 0x107cfc000
1025db410:	add	x4, x4, #0x5b0
1025db414:	bl	0x10008c680
1025db418:	ldr	x5, [sp, #0xe8]
1025db41c:	sub	x3, x1, #0x1
1025db420:	adrp	x27, 40151 ; 0x10c2b2000
1025db424:	ldr	w4, [x27, #0x360]
1025db428:	cbz	w4, 0x1025db438
1025db42c:	ldr	x4, [x0, x3, lsl #3]
1025db430:	bl	0x100091de0
1025db434:	stp	x5, x4, [x25]
1025db438:	str	x5, [x0, x3, lsl #3]
1025db43c:	mov	x8, x0
1025db440:	ldrb	w0, [sp, #0x5f]
1025db444:	b	0x1025db2b4
1025db448:	b.eq	0x1025db450
1025db44c:	mov	x0, xzr
1025db450:	b.ne	0x1025db460
1025db454:	ldp	x4, x5, [x0]
1025db458:	ldr	x6, [x0, #0x10]
1025db45c:	b	0x1025db46c
1025db460:	mov	x5, xzr
1025db464:	mov	x6, xzr
1025db468:	mov	x4, xzr
1025db46c:	str	x4, [sp, #0xd0]
1025db470:	str	x5, [sp, #0x68]
1025db474:	str	x6, [sp, #0x78]
1025db478:	ldp	x3, x4, [x3, #0x8]
1025db47c:	str	x3, [sp, #0x120]
1025db480:	str	x4, [sp, #0x98]
1025db484:	orr	x0, xzr, #0x20
1025db488:	adrp	x1, 25416 ; 0x108923000
1025db48c:	add	x1, x1, #0x300
1025db490:	orr	x2, xzr, #0x1
1025db494:	bl	0x100022410
1025db498:	str	x0, [sp, #0xf0]
1025db49c:	orr	x0, xzr, #0x38
1025db4a0:	adrp	x1, 25416 ; 0x108923000
1025db4a4:	add	x1, x1, #0x1b0
1025db4a8:	orr	x2, xzr, #0x1
1025db4ac:	bl	0x100022b20
1025db4b0:	ldr	x3, [sp, #0x68]
1025db4b4:	ldr	x4, [sp, #0x78]
1025db4b8:	stp	x3, x4, [x0, #0x18]
1025db4bc:	adrp	x27, 40151 ; 0x10c2b2000
1025db4c0:	ldr	w3, [x27, #0x360]
1025db4c4:	cbnz	w3, 0x1025db4d8
1025db4c8:	ldr	x5, [sp, #0xf0]
1025db4cc:	ldr	x7, [sp, #0xd0]
1025db4d0:	ldr	x8, [sp, #0x120]
1025db4d4:	b	0x1025db4f4
1025db4d8:	ldr	x5, [sp, #0xf0]
1025db4dc:	ldr	x6, [x5]
1025db4e0:	bl	0x100091e00
1025db4e4:	ldr	x7, [sp, #0xd0]
1025db4e8:	ldr	x8, [sp, #0x120]
1025db4ec:	stp	x7, x8, [x25]
1025db4f0:	stp	x0, x6, [x25, #0x10]
1025db4f4:	str	x7, [x0, #0x10]
1025db4f8:	ldr	x6, [sp, #0x98]
1025db4fc:	stp	x8, x6, [x0]
1025db500:	str	x0, [x5]
1025db504:	ldr	x6, [sp, #0xa0]
1025db508:	add	x1, x6, #0x1
1025db50c:	ldr	x2, [sp, #0xa8]
1025db510:	cmp	x2, x1
1025db514:	b.lo	0x1025db524
1025db518:	ldr	x8, [sp, #0x128]
1025db51c:	ldrb	w0, [sp, #0x5f]
1025db520:	b	0x1025db570
1025db524:	cmp	x1, #0x4
1025db528:	b.gt	0x1025db550
1025db52c:	ldrb	w0, [sp, #0x5f]
1025db530:	tbnz	w0, #0x0, 0x1025db550
1025db534:	cbnz	x6, 0x1025db550
1025db538:	add	x8, sp, #0x138
1025db53c:	stp	xzr, xzr, [x8]
1025db540:	stp	xzr, xzr, [x8, #0x10]
1025db544:	orr	x2, xzr, #0x4
1025db548:	orr	x0, xzr, #0x1
1025db54c:	b	0x1025db570
1025db550:	ldr	x0, [sp, #0x128]
1025db554:	orr	x3, xzr, #0x1
1025db558:	adrp	x4, 22305 ; 0x107cfc000
1025db55c:	add	x4, x4, #0x5b0
1025db560:	bl	0x10008c680
1025db564:	ldr	x5, [sp, #0xf0]
1025db568:	mov	x8, x0
1025db56c:	ldrb	w0, [sp, #0x5f]
1025db570:	sub	x3, x1, #0x1
1025db574:	adrp	x27, 40151 ; 0x10c2b2000
1025db578:	ldr	w4, [x27, #0x360]
1025db57c:	cbz	w4, 0x1025db58c
1025db580:	ldr	x4, [x8, x3, lsl #3]
1025db584:	bl	0x100091de0
1025db588:	stp	x5, x4, [x25]
1025db58c:	str	x5, [x8, x3, lsl #3]
1025db590:	b	0x1025db2b4
1025db594:	stp	xzr, xzr, [sp, #0x158]
1025db598:	ldr	x2, [sp, #0xf8]
1025db59c:	ldp	x0, x1, [x2, #0x8]
1025db5a0:	bl	0x100086fc0
1025db5a4:	adrp	x2, 24097 ; 0x1083fc000
1025db5a8:	add	x2, x2, #0xdc8
1025db5ac:	stp	x2, x0, [sp, #0x158]
1025db5b0:	orr	x0, xzr, #0x1
1025db5b4:	adrp	x1, 3702 ; 0x103451000
1025db5b8:	add	x1, x1, #0xa47
1025db5bc:	orr	x2, xzr, #0x18
1025db5c0:	add	x3, sp, #0x158
1025db5c4:	mov	x4, x0
1025db5c8:	mov	x5, x0
1025db5cc:	bl	0x100965a20
1025db5d0:	cbz	x0, 0x1025db630
1025db5d4:	str	x0, [sp, #0x70]
1025db5d8:	str	x1, [sp, #0xd8]
1025db5dc:	orr	x0, xzr, #0x18
1025db5e0:	adrp	x1, 25021 ; 0x108798000
1025db5e4:	add	x1, x1, #0x220
1025db5e8:	orr	x2, xzr, #0x1
1025db5ec:	bl	0x100022040
1025db5f0:	ldr	x3, [sp, #0x70]
1025db5f4:	str	x3, [x0]
1025db5f8:	adrp	x27, 40151 ; 0x10c2b2000
1025db5fc:	ldr	w3, [x27, #0x360]
1025db600:	cbnz	w3, 0x1025db60c
1025db604:	ldr	x3, [sp, #0xd8]
1025db608:	b	0x1025db618
1025db60c:	bl	0x100091dd0
1025db610:	ldr	x3, [sp, #0xd8]
1025db614:	str	x3, [x25]
1025db618:	str	x3, [x0, #0x8]
1025db61c:	orr	x3, xzr, #0x3
1025db620:	str	w3, [x0, #0x10]
1025db624:	mov	x1, x0
1025db628:	adrp	x0, 26972 ; 0x108f37000
1025db62c:	add	x0, x0, #0xf88
1025db630:	mov	x2, x1
1025db634:	mov	x1, x0
1025db638:	mov	x0, xzr
1025db63c:	ldp	x29, x30, [sp, #-0x8]
1025db640:	add	sp, sp, #0x180
1025db644:	ret
1025db648:	add	x3, sp, #0x180
1025db64c:	mov	x5, sp
1025db650:	sub	x3, x3, x5
1025db654:	mov	x1, x8
1025db658:	sub	x5, x8, x5
1025db65c:	cmp	x5, x3
1025db660:	b.hs	0x1025db680
1025db664:	adrp	x0, 22305 ; 0x107cfc000
1025db668:	add	x0, x0, #0x5b0
1025db66c:	mov	x2, x9
1025db670:	bl	0x100068870
1025db674:	mov	x9, x1
1025db678:	mov	x4, x2
1025db67c:	mov	x1, x0
1025db680:	str	x1, [sp, #0x128]
1025db684:	stp	x9, x4, [sp, #0xa0]
1025db688:	bl	0x1000876c0
1025db68c:	str	x0, [sp, #0x108]
1025db690:	ldr	x0, [sp, #0x110]
1025db694:	ldr	x1, [sp, #0x88]
1025db698:	bl	0x100086fc0
1025db69c:	str	x0, [sp, #0x168]
1025db6a0:	adrp	x0, 23431 ; 0x108162000
1025db6a4:	add	x0, x0, #0xe40
1025db6a8:	ldp	x2, x1, [sp, #0x100]
1025db6ac:	ldr	x3, [sp, #0x80]
1025db6b0:	bl	0x10000ad40
1025db6b4:	adrp	x1, 24097 ; 0x1083fc000
1025db6b8:	add	x1, x1, #0xdc8
1025db6bc:	str	x1, [x0]
1025db6c0:	adrp	x27, 40151 ; 0x10c2b2000
1025db6c4:	ldr	w1, [x27, #0x360]
1025db6c8:	cbnz	w1, 0x1025db6d4
1025db6cc:	ldr	x2, [sp, #0x168]
1025db6d0:	b	0x1025db6e4
1025db6d4:	ldr	x1, [x0, #0x8]
1025db6d8:	bl	0x100091de0
1025db6dc:	ldr	x2, [sp, #0x168]
1025db6e0:	stp	x2, x1, [x25]
1025db6e4:	str	x2, [x0, #0x8]
1025db6e8:	adrp	x0, 26737 ; 0x108e4c000
1025db6ec:	add	x0, x0, #0x4c8
1025db6f0:	bl	0x100021410
1025db6f4:	str	x0, [sp, #0xe0]
1025db6f8:	adrp	x0, 26149 ; 0x108c00000
1025db6fc:	add	x0, x0, #0x1a0
1025db700:	bl	0x100021410
1025db704:	ldr	x1, [sp, #0x198]
1025db708:	str	x1, [x0, #0x48]
1025db70c:	adrp	x27, 40151 ; 0x10c2b2000
1025db710:	ldr	w1, [x27, #0x360]
1025db714:	cbnz	w1, 0x1025db72c
1025db718:	ldr	x3, [sp, #0xe0]
1025db71c:	ldr	x5, [sp, #0x190]
1025db720:	ldr	x6, [sp, #0x108]
1025db724:	ldr	x7, [sp, #0x128]
1025db728:	b	0x1025db750
1025db72c:	ldr	x3, [sp, #0xe0]
1025db730:	ldr	x4, [x3, #0x28]
1025db734:	bl	0x100091e10
1025db738:	ldr	x5, [sp, #0x190]
1025db73c:	ldr	x6, [sp, #0x108]
1025db740:	stp	x5, x6, [x25]
1025db744:	ldr	x7, [sp, #0x128]
1025db748:	stp	x7, x0, [x25, #0x10]
1025db74c:	str	x4, [x25, #0x20]
1025db750:	str	x5, [x0, #0x40]
1025db754:	str	x6, [x0, #0x50]
1025db758:	ldr	x4, [sp, #0xa8]
1025db75c:	str	x4, [x0, #0x28]
1025db760:	ldr	x4, [sp, #0xa0]
1025db764:	stp	x7, x4, [x0, #0x18]
1025db768:	str	x0, [x3, #0x28]
1025db76c:	ldr	x4, [sp, #0x188]
1025db770:	ldp	x5, x6, [x4, #0x58]
1025db774:	str	x6, [x0, #0x38]
1025db778:	adrp	x27, 40151 ; 0x10c2b2000
1025db77c:	ldr	w6, [x27, #0x360]
1025db780:	cbz	w6, 0x1025db790
1025db784:	ldr	x6, [x0, #0x30]
1025db788:	bl	0x100091de0
1025db78c:	stp	x5, x6, [x25]
1025db790:	str	x5, [x0, #0x30]
1025db794:	ldp	x4, x5, [x4, #0x90]
1025db798:	str	x5, [sp, #0xc0]
1025db79c:	str	x4, [sp, #0x170]
1025db7a0:	mov	x6, xzr
1025db7a4:	b	0x1025db7ac
1025db7a8:	add	x6, x6, #0x1
1025db7ac:	cmp	x6, x5
1025db7b0:	b.ge	0x1025db868
1025db7b4:	ldr	x7, [x4, x6, lsl #3]
1025db7b8:	cbz	x7, 0x1025db7c4
1025db7bc:	ldrsw	x7, [x7, #0xb8]
1025db7c0:	b	0x1025db7c8
1025db7c4:	mov	x7, xzr
1025db7c8:	sxtw	x7, w7
1025db7cc:	sub	x7, x7, #0x1
1025db7d0:	cmp	x7, #0x3
1025db7d4:	b.ls	0x1025db7e0
1025db7d8:	mov	x0, xzr
1025db7dc:	b	0x1025db848
1025db7e0:	str	x6, [sp, #0xb8]
1025db7e4:	adrp	x3, 20747 ; 0x1076e6000
1025db7e8:	add	x3, x3, #0x6a0
1025db7ec:	add	x3, x3, x7, lsl #4
1025db7f0:	ldp	x3, x4, [x3]
1025db7f4:	str	x4, [sp, #0xb0]
1025db7f8:	str	x3, [sp, #0x130]
1025db7fc:	orr	x0, xzr, #0x18
1025db800:	adrp	x1, 25061 ; 0x1087c0000
1025db804:	add	x1, x1, #0x360
1025db808:	orr	x2, xzr, #0x1
1025db80c:	bl	0x100022040
1025db810:	ldr	x3, [sp, #0xb0]
1025db814:	str	x3, [x0, #0x8]
1025db818:	adrp	x27, 40151 ; 0x10c2b2000
1025db81c:	ldr	w3, [x27, #0x360]
1025db820:	cbnz	w3, 0x1025db82c
1025db824:	ldr	x3, [sp, #0x130]
1025db828:	b	0x1025db838
1025db82c:	bl	0x100091dd0
1025db830:	ldr	x3, [sp, #0x130]
1025db834:	str	x3, [x25]
1025db838:	str	x3, [x0]
1025db83c:	ldr	x3, [sp, #0xe0]
1025db840:	ldr	x4, [sp, #0x170]
1025db844:	ldp	x6, x5, [sp, #0xb8]
1025db848:	cbz	x0, 0x1025db7a8
1025db84c:	adrp	x27, 40151 ; 0x10c2b2000
1025db850:	ldr	w4, [x27, #0x360]
1025db854:	cbz	w4, 0x1025db864
1025db858:	ldr	x4, [x3]
1025db85c:	bl	0x100091de0
1025db860:	stp	x0, x4, [x25]
1025db864:	str	x0, [x3]
1025db868:	mov	x0, x3
1025db86c:	mov	x1, xzr
1025db870:	mov	x2, xzr
1025db874:	ldp	x29, x30, [sp, #-0x8]
1025db878:	add	sp, sp, #0x180
1025db87c:	ret
1025db880:	stp	x0, x1, [sp, #0x8]
1025db884:	stp	x2, x3, [sp, #0x18]
1025db888:	mov	x3, x30
1025db88c:	bl	0x10008fe50
1025db890:	ldp	x0, x1, [sp, #0x8]
1025db894:	ldp	x2, x3, [sp, #0x18]
1025db898:	b	0x1025db1e0
1025db89c:	udf	#0x0

# ====== 0x1025db8a0  google3/third_party/jetski/model_api/backends/components/genairequest/genairequest.(*structConverter).fromStruct ======
1025db8a0:	ldr	x16, [x28, #0x10]
1025db8a4:	cmp	sp, x16
1025db8a8:	b.ls	0x1025db9e8
1025db8ac:	str	x30, [sp, #-0x80]!
1025db8b0:	stur	x29, [sp, #-0x8]
1025db8b4:	sub	x29, sp, #0x8
1025db8b8:	stp	x0, x1, [sp, #0x88]
1025db8bc:	bl	0x1000876c0
1025db8c0:	ldr	x1, [sp, #0x90]
1025db8c4:	cbz	x1, 0x1025db8d8
1025db8c8:	ldr	x3, [x1, #0x10]
1025db8cc:	cbz	x3, 0x1025db8d8
1025db8d0:	ldp	x3, x4, [x3]
1025db8d4:	b	0x1025db8e0
1025db8d8:	mov	x4, xzr
1025db8dc:	mov	x3, xzr
1025db8e0:	str	x0, [sp, #0x60]
1025db8e4:	str	x4, [sp, #0x30]
1025db8e8:	str	x3, [sp, #0x58]
1025db8ec:	mov	x1, xzr
1025db8f0:	b	0x1025db904
1025db8f4:	ldr	x5, [sp, #0x48]
1025db8f8:	add	x1, x5, #0x1
1025db8fc:	ldr	x3, [sp, #0x58]
1025db900:	ldr	x4, [sp, #0x30]
1025db904:	cmp	x4, x1
1025db908:	b.le	0x1025db9d0
1025db90c:	ldr	x2, [x3, x1, lsl #3]
1025db910:	cbz	x2, 0x1025db930
1025db914:	ldr	x5, [x2, #0x10]
1025db918:	cbz	x5, 0x1025db924
1025db91c:	ldp	x5, x6, [x5]
1025db920:	b	0x1025db938
1025db924:	mov	x6, xzr
1025db928:	mov	x5, xzr
1025db92c:	b	0x1025db938
1025db930:	mov	x6, xzr
1025db934:	mov	x5, xzr
1025db938:	str	x1, [sp, #0x48]
1025db93c:	str	x6, [sp, #0x28]
1025db940:	str	x5, [sp, #0x50]
1025db944:	cbz	x2, 0x1025db950
1025db948:	ldr	x2, [x2, #0x18]
1025db94c:	b	0x1025db954
1025db950:	mov	x2, xzr
1025db954:	ldr	x0, [sp, #0x88]
1025db958:	mov	x1, x2
1025db95c:	bl	0x1025dba00
1025db960:	stp	x2, x0, [sp, #0x38]
1025db964:	stp	x3, x1, [sp, #0x68]
1025db968:	adrp	x0, 23431 ; 0x108162000
1025db96c:	add	x0, x0, #0xe40
1025db970:	ldr	x1, [sp, #0x60]
1025db974:	ldr	x2, [sp, #0x50]
1025db978:	ldr	x3, [sp, #0x28]
1025db97c:	bl	0x10000ad40
1025db980:	ldr	x2, [sp, #0x40]
1025db984:	str	x2, [x0]
1025db988:	adrp	x27, 40151 ; 0x10c2b2000
1025db98c:	ldr	w2, [x27, #0x360]
1025db990:	cbnz	w2, 0x1025db99c
1025db994:	ldr	x4, [sp, #0x70]
1025db998:	b	0x1025db9ac
1025db99c:	ldr	x3, [x0, #0x8]
1025db9a0:	bl	0x100091de0
1025db9a4:	ldr	x4, [sp, #0x70]
1025db9a8:	stp	x4, x3, [x25]
1025db9ac:	str	x4, [x0, #0x8]
1025db9b0:	ldr	x0, [sp, #0x38]
1025db9b4:	cbz	x0, 0x1025db8f4
1025db9b8:	mov	x1, x0
1025db9bc:	ldr	x2, [sp, #0x68]
1025db9c0:	mov	x0, xzr
1025db9c4:	ldur	x29, [sp, #-0x8]
1025db9c8:	ldr	x30, [sp], #0x80
1025db9cc:	ret
1025db9d0:	ldr	x0, [sp, #0x60]
1025db9d4:	mov	x1, xzr
1025db9d8:	mov	x2, xzr
1025db9dc:	ldur	x29, [sp, #-0x8]
1025db9e0:	ldr	x30, [sp], #0x80
1025db9e4:	ret
1025db9e8:	stp	x0, x1, [sp, #0x8]
1025db9ec:	mov	x3, x30
1025db9f0:	bl	0x10008fe50
1025db9f4:	ldp	x0, x1, [sp, #0x8]
1025db9f8:	b	0x1025db8a0
1025db9fc:	udf	#0x0

# ====== 0x1025dba00  google3/third_party/jetski/model_api/backends/components/genairequest/genairequest.(*structConverter).fromValue ======
1025dba00:	ldr	x16, [x28, #0x10]
1025dba04:	cmp	sp, x16
1025dba08:	b.ls	0x1025dbf9c
1025dba0c:	str	x30, [sp, #-0x60]!
1025dba10:	stur	x29, [sp, #-0x8]
1025dba14:	sub	x29, sp, #0x8
1025dba18:	cbz	x1, 0x1025dbbf8
1025dba1c:	ldr	x4, [x1, #0x10]
1025dba20:	cbz	x4, 0x1025dbbe8
1025dba24:	ldr	w5, [x4, #0x10]
1025dba28:	ubfx	x5, x5, #8, #4
1025dba2c:	adrp	x2, 20812 ; 0x107727000
1025dba30:	add	x2, x2, #0x300
1025dba34:	ldr	x27, [x2, x5, lsl #3]
1025dba38:	br	x27
1025dba3c:	adrp	x5, 27009 ; 0x108f5c000
1025dba40:	add	x5, x5, #0x328
1025dba44:	cmp	x4, x5
1025dba48:	b.ne	0x1025dbbf0
1025dba4c:	mov	x2, #0x9
1025dba50:	b	0x1025dbc04
1025dba54:	adrp	x5, 27009 ; 0x108f5c000
1025dba58:	add	x5, x5, #0x328
1025dba5c:	b	0x1025dbbf0
1025dba60:	adrp	x5, 27009 ; 0x108f5c000
1025dba64:	add	x5, x5, #0x2e8
1025dba68:	cmp	x4, x5
1025dba6c:	b.ne	0x1025dba80
1025dba70:	adrp	x5, 27009 ; 0x108f5c000
1025dba74:	add	x5, x5, #0x328
1025dba78:	orr	x2, xzr, #0x1
1025dba7c:	b	0x1025dbc04
1025dba80:	adrp	x5, 27009 ; 0x108f5c000
1025dba84:	add	x5, x5, #0x328
1025dba88:	b	0x1025dbbf0
1025dba8c:	adrp	x5, 26997 ; 0x108f50000
1025dba90:	add	x5, x5, #0x668
1025dba94:	cmp	x4, x5
1025dba98:	b.ne	0x1025dbaac
1025dba9c:	adrp	x5, 27009 ; 0x108f5c000
1025dbaa0:	add	x5, x5, #0x328
1025dbaa4:	orr	x2, xzr, #0x6
1025dbaa8:	b	0x1025dbc04
1025dbaac:	adrp	x5, 27009 ; 0x108f5c000
1025dbab0:	add	x5, x5, #0x328
1025dbab4:	b	0x1025dbbf0
1025dbab8:	adrp	x5, 27009 ; 0x108f5c000
1025dbabc:	add	x5, x5, #0x328
1025dbac0:	b	0x1025dbbf0
1025dbac4:	adrp	x5, 26997 ; 0x108f50000
1025dbac8:	add	x5, x5, #0x5e8
1025dbacc:	cmp	x4, x5
1025dbad0:	b.ne	0x1025dbae4
1025dbad4:	adrp	x5, 27009 ; 0x108f5c000
1025dbad8:	add	x5, x5, #0x328
1025dbadc:	orr	x2, xzr, #0x3
1025dbae0:	b	0x1025dbc04
1025dbae4:	adrp	x5, 27009 ; 0x108f5c000
1025dbae8:	add	x5, x5, #0x328
1025dbaec:	b	0x1025dbbf0
1025dbaf0:	adrp	x5, 27009 ; 0x108f5c000
1025dbaf4:	add	x5, x5, #0x328
1025dbaf8:	b	0x1025dbbf0
1025dbafc:	adrp	x5, 27009 ; 0x108f5c000
1025dbb00:	add	x5, x5, #0x328
1025dbb04:	b	0x1025dbbf0
1025dbb08:	adrp	x5, 27009 ; 0x108f5c000
1025dbb0c:	add	x5, x5, #0x328
1025dbb10:	b	0x1025dbbf0
1025dbb14:	adrp	x5, 27009 ; 0x108f5c000
1025dbb18:	add	x5, x5, #0x328
1025dbb1c:	b	0x1025dbbf0
1025dbb20:	adrp	x5, 26997 ; 0x108f50000
1025dbb24:	add	x5, x5, #0x648
1025dbb28:	cmp	x4, x5
1025dbb2c:	b.ne	0x1025dbb40
1025dbb30:	adrp	x5, 27009 ; 0x108f5c000
1025dbb34:	add	x5, x5, #0x328
1025dbb38:	mov	x2, #0x5
1025dbb3c:	b	0x1025dbc04
1025dbb40:	adrp	x5, 27009 ; 0x108f5c000
1025dbb44:	add	x5, x5, #0x328
1025dbb48:	b	0x1025dbbf0
1025dbb4c:	adrp	x5, 26997 ; 0x108f50000
1025dbb50:	add	x5, x5, #0x608
1025dbb54:	cmp	x4, x5
1025dbb58:	b.ne	0x1025dbb6c
1025dbb5c:	adrp	x5, 27009 ; 0x108f5c000
1025dbb60:	add	x5, x5, #0x328
1025dbb64:	orr	x2, xzr, #0x2
1025dbb68:	b	0x1025dbc04
1025dbb6c:	adrp	x5, 27009 ; 0x108f5c000
1025dbb70:	add	x5, x5, #0x328
1025dbb74:	b	0x1025dbbf0
1025dbb78:	adrp	x5, 27009 ; 0x108f5c000
1025dbb7c:	add	x5, x5, #0x328
1025dbb80:	b	0x1025dbbf0
1025dbb84:	adrp	x5, 26997 ; 0x108f50000
1025dbb88:	add	x5, x5, #0x628
1025dbb8c:	cmp	x4, x5
1025dbb90:	b.ne	0x1025dbba4
1025dbb94:	adrp	x5, 27009 ; 0x108f5c000
1025dbb98:	add	x5, x5, #0x328
1025dbb9c:	orr	x2, xzr, #0x4
1025dbba0:	b	0x1025dbc04
1025dbba4:	adrp	x5, 27009 ; 0x108f5c000
1025dbba8:	add	x5, x5, #0x328
1025dbbac:	b	0x1025dbbf0
1025dbbb0:	adrp	x5, 27009 ; 0x108f5c000
1025dbbb4:	add	x5, x5, #0x308
1025dbbb8:	cmp	x4, x5
1025dbbbc:	b.ne	0x1025dbbd0
1025dbbc0:	adrp	x5, 27009 ; 0x108f5c000
1025dbbc4:	add	x5, x5, #0x328
1025dbbc8:	orr	x2, xzr, #0x7
1025dbbcc:	b	0x1025dbc04
1025dbbd0:	adrp	x5, 27009 ; 0x108f5c000
1025dbbd4:	add	x5, x5, #0x328
1025dbbd8:	b	0x1025dbbf0
1025dbbdc:	adrp	x5, 27009 ; 0x108f5c000
1025dbbe0:	add	x5, x5, #0x328
1025dbbe4:	b	0x1025dbbf0
1025dbbe8:	adrp	x5, 27009 ; 0x108f5c000
1025dbbec:	add	x5, x5, #0x328
1025dbbf0:	mov	x2, xzr
1025dbbf4:	b	0x1025dbc04
1025dbbf8:	adrp	x5, 27009 ; 0x108f5c000
1025dbbfc:	add	x5, x5, #0x328
1025dbc00:	mov	x2, xzr
1025dbc04:	str	x0, [sp, #0x68]
1025dbc08:	cmp	w2, #0x3
1025dbc0c:	b.gt	0x1025dbce0
1025dbc10:	cmp	w2, #0x1
1025dbc14:	b.eq	0x1025dbccc
1025dbc18:	cmp	w2, #0x2
1025dbc1c:	b.eq	0x1025dbc7c
1025dbc20:	cmp	w2, #0x3
1025dbc24:	b.ne	0x1025dbcf8
1025dbc28:	cbz	x1, 0x1025dbc50
1025dbc2c:	ldp	x2, x3, [x1, #0x10]
1025dbc30:	adrp	x4, 26997 ; 0x108f50000
1025dbc34:	add	x4, x4, #0x5e8
1025dbc38:	cmp	x2, x4
1025dbc3c:	b.eq	0x1025dbc44
1025dbc40:	mov	x3, xzr
1025dbc44:	b.ne	0x1025dbc50
1025dbc48:	ldp	x2, x1, [x3]
1025dbc4c:	b	0x1025dbc58
1025dbc50:	mov	x1, xzr
1025dbc54:	mov	x2, xzr
1025dbc58:	mov	x0, x2
1025dbc5c:	bl	0x100086fc0
1025dbc60:	mov	x2, xzr
1025dbc64:	adrp	x3, 24097 ; 0x1083fc000
1025dbc68:	add	x3, x3, #0xdc8
1025dbc6c:	mov	x4, xzr
1025dbc70:	mov	x1, x0
1025dbc74:	ldr	x0, [sp, #0x68]
1025dbc78:	b	0x1025dbf64
1025dbc7c:	cbz	x1, 0x1025dbca4
1025dbc80:	ldp	x1, x2, [x1, #0x10]
1025dbc84:	adrp	x3, 26997 ; 0x108f50000
1025dbc88:	add	x3, x3, #0x608
1025dbc8c:	cmp	x1, x3
1025dbc90:	b.eq	0x1025dbc98
1025dbc94:	mov	x2, xzr
1025dbc98:	b.ne	0x1025dbca4
1025dbc9c:	ldr	d0, [x2]
1025dbca0:	b	0x1025dbca8
1025dbca4:	fmov	d0, xzr
1025dbca8:	fmov	x0, d0
1025dbcac:	bl	0x100086f50
1025dbcb0:	mov	x2, xzr
1025dbcb4:	adrp	x3, 24098 ; 0x1083fd000
1025dbcb8:	add	x3, x3, #0x188
1025dbcbc:	mov	x4, xzr
1025dbcc0:	mov	x1, x0
1025dbcc4:	ldr	x0, [sp, #0x68]
1025dbcc8:	b	0x1025dbf64
1025dbccc:	mov	x2, xzr
1025dbcd0:	mov	x3, xzr
1025dbcd4:	mov	x4, xzr
1025dbcd8:	mov	x1, xzr
1025dbcdc:	b	0x1025dbf64
1025dbce0:	cmp	w2, #0x5
1025dbce4:	b.le	0x1025dbec8
1025dbce8:	cmp	w2, #0x6
1025dbcec:	b.eq	0x1025dbe70
1025dbcf0:	cmp	w2, #0x7
1025dbcf4:	b.eq	0x1025dbe30
1025dbcf8:	cbz	x1, 0x1025dbddc
1025dbcfc:	ldr	x1, [x1, #0x10]
1025dbd00:	cbz	x1, 0x1025dbdd4
1025dbd04:	ldr	w2, [x1, #0x10]
1025dbd08:	ubfx	x2, x2, #8, #4
1025dbd0c:	adrp	x0, 20812 ; 0x107727000
1025dbd10:	add	x0, x0, #0x380
1025dbd14:	ldr	x27, [x0, x2, lsl #3]
1025dbd18:	br	x27
1025dbd1c:	cmp	x1, x5
1025dbd20:	b.ne	0x1025dbdd4
1025dbd24:	mov	x0, #0x9
1025dbd28:	b	0x1025dbde0
1025dbd2c:	adrp	x2, 27009 ; 0x108f5c000
1025dbd30:	add	x2, x2, #0x2e8
1025dbd34:	cmp	x1, x2
1025dbd38:	b.ne	0x1025dbdd4
1025dbd3c:	orr	x0, xzr, #0x1
1025dbd40:	b	0x1025dbde0
1025dbd44:	adrp	x2, 26997 ; 0x108f50000
1025dbd48:	add	x2, x2, #0x668
1025dbd4c:	cmp	x1, x2
1025dbd50:	b.ne	0x1025dbdd4
1025dbd54:	orr	x0, xzr, #0x6
1025dbd58:	b	0x1025dbde0
1025dbd5c:	adrp	x2, 26997 ; 0x108f50000
1025dbd60:	add	x2, x2, #0x5e8
1025dbd64:	cmp	x1, x2
1025dbd68:	b.ne	0x1025dbdd4
1025dbd6c:	orr	x0, xzr, #0x3
1025dbd70:	b	0x1025dbde0
1025dbd74:	adrp	x2, 26997 ; 0x108f50000
1025dbd78:	add	x2, x2, #0x648
1025dbd7c:	cmp	x1, x2
1025dbd80:	b.ne	0x1025dbdd4
1025dbd84:	mov	x0, #0x5
1025dbd88:	b	0x1025dbde0
1025dbd8c:	adrp	x2, 26997 ; 0x108f50000
1025dbd90:	add	x2, x2, #0x608
1025dbd94:	cmp	x1, x2
1025dbd98:	b.ne	0x1025dbdd4
1025dbd9c:	orr	x0, xzr, #0x2
1025dbda0:	b	0x1025dbde0
1025dbda4:	adrp	x2, 26997 ; 0x108f50000
1025dbda8:	add	x2, x2, #0x628
1025dbdac:	cmp	x1, x2
1025dbdb0:	b.ne	0x1025dbdd4
1025dbdb4:	orr	x0, xzr, #0x4
1025dbdb8:	b	0x1025dbde0
1025dbdbc:	adrp	x2, 27009 ; 0x108f5c000
1025dbdc0:	add	x2, x2, #0x308
1025dbdc4:	cmp	x1, x2
1025dbdc8:	b.ne	0x1025dbdd4
1025dbdcc:	orr	x0, xzr, #0x7
1025dbdd0:	b	0x1025dbde0
1025dbdd4:	mov	x0, xzr
1025dbdd8:	b	0x1025dbde0
1025dbddc:	mov	x0, xzr
1025dbde0:	stp	xzr, xzr, [sp, #0x40]
1025dbde4:	bl	0x10001dac0
1025dbde8:	adrp	x1, 24272 ; 0x1084ab000
1025dbdec:	add	x1, x1, #0x468
1025dbdf0:	stp	x1, x0, [sp, #0x40]
1025dbdf4:	orr	x0, xzr, #0x1
1025dbdf8:	adrp	x1, 3705 ; 0x103454000
1025dbdfc:	add	x1, x1, #0x66f
1025dbe00:	orr	x2, xzr, #0x18
1025dbe04:	add	x3, sp, #0x40
1025dbe08:	mov	x4, x0
1025dbe0c:	mov	x5, x0
1025dbe10:	bl	0x100965a20
1025dbe14:	mov	x2, x0
1025dbe18:	mov	x3, x1
1025dbe1c:	mov	x0, xzr
1025dbe20:	mov	x1, xzr
1025dbe24:	ldur	x29, [sp, #-0x8]
1025dbe28:	ldr	x30, [sp], #0x60
1025dbe2c:	ret
1025dbe30:	cbz	x1, 0x1025dbe58
1025dbe34:	ldp	x2, x3, [x1, #0x10]
1025dbe38:	adrp	x4, 27009 ; 0x108f5c000
1025dbe3c:	add	x4, x4, #0x308
1025dbe40:	cmp	x2, x4
1025dbe44:	b.eq	0x1025dbe4c
1025dbe48:	mov	x3, xzr
1025dbe4c:	b.ne	0x1025dbe58
1025dbe50:	ldr	x1, [x3]
1025dbe54:	b	0x1025dbe5c
1025dbe58:	mov	x1, xzr
1025dbe5c:	bl	0x1025dc140
1025dbe60:	mov	x4, x3
1025dbe64:	mov	x3, x0
1025dbe68:	ldr	x0, [sp, #0x68]
1025dbe6c:	b	0x1025dbf64
1025dbe70:	cbz	x1, 0x1025dbe98
1025dbe74:	ldp	x2, x3, [x1, #0x10]
1025dbe78:	adrp	x4, 26997 ; 0x108f50000
1025dbe7c:	add	x4, x4, #0x668
1025dbe80:	cmp	x2, x4
1025dbe84:	b.eq	0x1025dbe8c
1025dbe88:	mov	x3, xzr
1025dbe8c:	b.ne	0x1025dbe98
1025dbe90:	ldr	x1, [x3]
1025dbe94:	b	0x1025dbe9c
1025dbe98:	mov	x1, xzr
1025dbe9c:	bl	0x1025dbfb0
1025dbea0:	str	x3, [sp, #0x38]
1025dbea4:	str	x4, [sp, #0x50]
1025dbea8:	bl	0x100087060
1025dbeac:	ldr	x2, [sp, #0x38]
1025dbeb0:	adrp	x3, 23039 ; 0x107fda000
1025dbeb4:	add	x3, x3, #0x738
1025dbeb8:	ldr	x4, [sp, #0x50]
1025dbebc:	mov	x1, x0
1025dbec0:	ldr	x0, [sp, #0x68]
1025dbec4:	b	0x1025dbf64
1025dbec8:	cmp	w2, #0x4
1025dbecc:	b.ne	0x1025dbf1c
1025dbed0:	cbz	x1, 0x1025dbef8
1025dbed4:	ldp	x4, x5, [x1, #0x10]
1025dbed8:	adrp	x6, 26997 ; 0x108f50000
1025dbedc:	add	x6, x6, #0x628
1025dbee0:	cmp	x4, x6
1025dbee4:	b.eq	0x1025dbeec
1025dbee8:	mov	x5, xzr
1025dbeec:	b.ne	0x1025dbef8
1025dbef0:	ldrb	w4, [x5]
1025dbef4:	b	0x1025dbefc
1025dbef8:	mov	x4, xzr
1025dbefc:	adrp	x5, 5894 ; 0x103ce1000
1025dbf00:	add	x5, x5, #0x740
1025dbf04:	add	x1, x5, x4, lsl #3
1025dbf08:	mov	x2, xzr
1025dbf0c:	adrp	x3, 24098 ; 0x1083fd000
1025dbf10:	add	x3, x3, #0x1c8
1025dbf14:	mov	x4, xzr
1025dbf18:	b	0x1025dbf64
1025dbf1c:	cbz	x1, 0x1025dbf44
1025dbf20:	ldp	x2, x3, [x1, #0x10]
1025dbf24:	adrp	x4, 26997 ; 0x108f50000
1025dbf28:	add	x4, x4, #0x648
1025dbf2c:	cmp	x2, x4
1025dbf30:	b.eq	0x1025dbf38
1025dbf34:	mov	x3, xzr
1025dbf38:	b.ne	0x1025dbf44
1025dbf3c:	ldr	x1, [x3]
1025dbf40:	b	0x1025dbf48
1025dbf44:	mov	x1, xzr
1025dbf48:	bl	0x1025db8a0
1025dbf4c:	adrp	x3, 23431 ; 0x108162000
1025dbf50:	add	x3, x3, #0xe40
1025dbf54:	mov	x4, x2
1025dbf58:	mov	x2, x1
1025dbf5c:	mov	x1, x0
1025dbf60:	ldr	x0, [sp, #0x68]
1025dbf64:	cbz	x2, 0x1025dbf80
1025dbf68:	mov	x0, xzr
1025dbf6c:	mov	x1, xzr
1025dbf70:	mov	x3, x4
1025dbf74:	ldur	x29, [sp, #-0x8]
1025dbf78:	ldr	x30, [sp], #0x60
1025dbf7c:	ret
1025dbf80:	ldrsb	x27, [x0]
1025dbf84:	mov	x0, x3
1025dbf88:	mov	x2, xzr
1025dbf8c:	mov	x3, xzr
1025dbf90:	ldur	x29, [sp, #-0x8]
1025dbf94:	ldr	x30, [sp], #0x60
1025dbf98:	ret
1025dbf9c:	stp	x0, x1, [sp, #0x8]
1025dbfa0:	mov	x3, x30
1025dbfa4:	bl	0x10008fe50
1025dbfa8:	ldp	x0, x1, [sp, #0x8]
1025dbfac:	b	0x1025dba00

# ====== 0x1025dbfb0  google3/third_party/jetski/model_api/backends/components/genairequest/genairequest.(*structConverter).fromList ======
1025dbfb0:	ldr	x16, [x28, #0x10]
1025dbfb4:	sub	x17, sp, #0x20
1025dbfb8:	cmp	x17, x16
1025dbfbc:	b.ls	0x1025dc120
1025dbfc0:	str	x30, [sp, #-0xa0]!
1025dbfc4:	stur	x29, [sp, #-0x8]
1025dbfc8:	sub	x29, sp, #0x8
1025dbfcc:	stp	x0, x1, [sp, #0xa8]
1025dbfd0:	cbz	x1, 0x1025dbfe4
1025dbfd4:	ldr	x3, [x1, #0x10]
1025dbfd8:	cbz	x3, 0x1025dbfe4
1025dbfdc:	ldr	x2, [x3, #0x8]
1025dbfe0:	b	0x1025dbfe8
1025dbfe4:	mov	x2, xzr
1025dbfe8:	str	x2, [sp, #0x58]
1025dbfec:	adrp	x0, 24279 ; 0x1084b2000
1025dbff0:	add	x0, x0, #0x178
1025dbff4:	mov	x1, xzr
1025dbff8:	bl	0x10008c5b0
1025dbffc:	ldr	x1, [sp, #0xb0]
1025dc000:	cbz	x1, 0x1025dc014
1025dc004:	ldr	x5, [x1, #0x10]
1025dc008:	cbz	x5, 0x1025dc014
1025dc00c:	ldp	x5, x6, [x5]
1025dc010:	b	0x1025dc01c
1025dc014:	mov	x6, xzr
1025dc018:	mov	x5, xzr
1025dc01c:	str	x5, [sp, #0x80]
1025dc020:	str	x6, [sp, #0x50]
1025dc024:	mov	x1, xzr
1025dc028:	ldr	x2, [sp, #0x58]
1025dc02c:	mov	x3, xzr
1025dc030:	b	0x1025dc050
1025dc034:	str	x1, [x6, #0x8]
1025dc038:	ldr	x7, [sp, #0x78]
1025dc03c:	add	x1, x7, #0x1
1025dc040:	ldr	x6, [sp, #0x50]
1025dc044:	mov	x0, x3
1025dc048:	mov	x3, x5
1025dc04c:	ldr	x5, [sp, #0x80]
1025dc050:	cmp	x6, x1
1025dc054:	b.le	0x1025dc108
1025dc058:	str	x3, [sp, #0x68]
1025dc05c:	str	x0, [sp, #0x90]
1025dc060:	stp	x2, x1, [sp, #0x70]
1025dc064:	ldr	x1, [x5, x1, lsl #3]
1025dc068:	ldr	x0, [sp, #0xa8]
1025dc06c:	bl	0x1025dba00
1025dc070:	cbnz	x2, 0x1025dc0e8
1025dc074:	ldr	x5, [sp, #0x68]
1025dc078:	add	x5, x5, #0x1
1025dc07c:	ldr	x2, [sp, #0x70]
1025dc080:	cmp	x2, x5
1025dc084:	b.lo	0x1025dc090
1025dc088:	ldr	x3, [sp, #0x90]
1025dc08c:	b	0x1025dc0c0
1025dc090:	str	x1, [sp, #0x88]
1025dc094:	str	x0, [sp, #0x60]
1025dc098:	ldr	x0, [sp, #0x90]
1025dc09c:	mov	x1, x5
1025dc0a0:	orr	x3, xzr, #0x1
1025dc0a4:	adrp	x4, 24278 ; 0x1084b2000
1025dc0a8:	add	x4, x4, #0x178
1025dc0ac:	bl	0x10008c680
1025dc0b0:	mov	x5, x1
1025dc0b4:	mov	x3, x0
1025dc0b8:	ldr	x0, [sp, #0x60]
1025dc0bc:	ldr	x1, [sp, #0x88]
1025dc0c0:	sub	x6, x5, #0x1
1025dc0c4:	add	x6, x3, x6, lsl #4
1025dc0c8:	str	x0, [x6]
1025dc0cc:	adrp	x27, 40150 ; 0x10c2b2000
1025dc0d0:	ldr	w7, [x27, #0x360]
1025dc0d4:	cbz	w7, 0x1025dc034
1025dc0d8:	ldr	x7, [x6, #0x8]
1025dc0dc:	bl	0x100091de0
1025dc0e0:	stp	x1, x7, [x25]
1025dc0e4:	b	0x1025dc034
1025dc0e8:	mov	x0, xzr
1025dc0ec:	mov	x1, xzr
1025dc0f0:	mov	x4, x3
1025dc0f4:	mov	x3, x2
1025dc0f8:	mov	x2, xzr
1025dc0fc:	ldur	x29, [sp, #-0x8]
1025dc100:	ldr	x30, [sp], #0xa0
1025dc104:	ret
1025dc108:	mov	x1, x3
1025dc10c:	mov	x3, xzr
1025dc110:	mov	x4, xzr
1025dc114:	ldur	x29, [sp, #-0x8]
1025dc118:	ldr	x30, [sp], #0xa0
1025dc11c:	ret
1025dc120:	stp	x0, x1, [sp, #0x8]
1025dc124:	mov	x3, x30
1025dc128:	bl	0x10008fe50
1025dc12c:	ldp	x0, x1, [sp, #0x8]
1025dc130:	b	0x1025dbfb0
1025dc134:	udf	#0x0
1025dc138:	udf	#0x0
1025dc13c:	udf	#0x0

# ====== 0x1025dc140  google3/third_party/jetski/model_api/backends/components/genairequest/genairequest.(*structConverter).fromContent ======
1025dc140:	ldr	x16, [x28, #0x10]
1025dc144:	sub	x17, sp, #0x80
1025dc148:	cmp	x17, x16
1025dc14c:	b.ls	0x1025dcc7c
1025dc150:	sub	x20, sp, #0x100
1025dc154:	stp	x29, x30, [x20, #-0x8]
1025dc158:	mov	sp, x20
1025dc15c:	sub	x29, sp, #0x8
1025dc160:	cbz	x1, 0x1025dc188
1025dc164:	ldp	x2, x3, [x1, #0x10]
1025dc168:	adrp	x4, 26996 ; 0x108f50000
1025dc16c:	add	x4, x4, #0x408
1025dc170:	cmp	x2, x4
1025dc174:	b.eq	0x1025dc17c
1025dc178:	mov	x3, xzr
1025dc17c:	b.ne	0x1025dc190
1025dc180:	ldr	x2, [x3]
1025dc184:	b	0x1025dc194
1025dc188:	adrp	x4, 26996 ; 0x108f50000
1025dc18c:	add	x4, x4, #0x408
1025dc190:	mov	x2, xzr
1025dc194:	cbnz	x2, 0x1025dc5cc
1025dc198:	cbz	x1, 0x1025dc1c0
1025dc19c:	ldp	x2, x3, [x1, #0x10]
1025dc1a0:	adrp	x5, 27008 ; 0x108f5c000
1025dc1a4:	add	x5, x5, #0x348
1025dc1a8:	cmp	x2, x5
1025dc1ac:	b.eq	0x1025dc1b4
1025dc1b0:	mov	x3, xzr
1025dc1b4:	b.ne	0x1025dc1c8
1025dc1b8:	ldr	x2, [x3]
1025dc1bc:	b	0x1025dc1cc
1025dc1c0:	adrp	x5, 27008 ; 0x108f5c000
1025dc1c4:	add	x5, x5, #0x348
1025dc1c8:	mov	x2, xzr
1025dc1cc:	str	x0, [sp, #0x108]
1025dc1d0:	cbnz	x2, 0x1025dc544
1025dc1d4:	cbz	x1, 0x1025dc1fc
1025dc1d8:	ldp	x2, x3, [x1, #0x10]
1025dc1dc:	adrp	x6, 27008 ; 0x108f5c000
1025dc1e0:	add	x6, x6, #0x368
1025dc1e4:	cmp	x2, x6
1025dc1e8:	b.eq	0x1025dc1f0
1025dc1ec:	mov	x3, xzr
1025dc1f0:	b.ne	0x1025dc204
1025dc1f4:	ldr	x2, [x3]
1025dc1f8:	b	0x1025dc208
1025dc1fc:	adrp	x6, 27008 ; 0x108f5c000
1025dc200:	add	x6, x6, #0x368
1025dc204:	mov	x2, xzr
1025dc208:	cbnz	x2, 0x1025dc4bc
1025dc20c:	cbz	x1, 0x1025dc234
1025dc210:	ldp	x2, x3, [x1, #0x10]
1025dc214:	adrp	x7, 27008 ; 0x108f5c000
1025dc218:	add	x7, x7, #0x388
1025dc21c:	cmp	x2, x7
1025dc220:	b.eq	0x1025dc228
1025dc224:	mov	x3, xzr
1025dc228:	b.ne	0x1025dc23c
1025dc22c:	ldr	x2, [x3]
1025dc230:	b	0x1025dc240
1025dc234:	adrp	x7, 27008 ; 0x108f5c000
1025dc238:	add	x7, x7, #0x388
1025dc23c:	mov	x2, xzr
1025dc240:	cbnz	x2, 0x1025dc434
1025dc244:	cbz	x1, 0x1025dc26c
1025dc248:	ldp	x2, x3, [x1, #0x10]
1025dc24c:	adrp	x8, 27008 ; 0x108f5c000
1025dc250:	add	x8, x8, #0x3a8
1025dc254:	cmp	x2, x8
1025dc258:	b.eq	0x1025dc260
1025dc25c:	mov	x3, xzr
1025dc260:	b.ne	0x1025dc274
1025dc264:	ldr	x2, [x3]
1025dc268:	b	0x1025dc278
1025dc26c:	adrp	x8, 27008 ; 0x108f5c000
1025dc270:	add	x8, x8, #0x3a8
1025dc274:	mov	x2, xzr
1025dc278:	cbnz	x2, 0x1025dc3ac
1025dc27c:	cbz	x1, 0x1025dc358
1025dc280:	ldr	x1, [x1, #0x10]
1025dc284:	cbz	x1, 0x1025dc350
1025dc288:	ldr	w2, [x1, #0x10]
1025dc28c:	ubfx	x2, x2, #22, #5
1025dc290:	adrp	x0, 20884 ; 0x107770000
1025dc294:	add	x0, x0, #0x860
1025dc298:	ldr	x27, [x0, x2, lsl #3]
1025dc29c:	br	x27
1025dc2a0:	adrp	x2, 27008 ; 0x108f5c000
1025dc2a4:	add	x2, x2, #0x3c8
1025dc2a8:	cmp	x1, x2
1025dc2ac:	b.ne	0x1025dc350
1025dc2b0:	mov	x0, #0x5
1025dc2b4:	b	0x1025dc35c
1025dc2b8:	adrp	x2, 27008 ; 0x108f5c000
1025dc2bc:	add	x2, x2, #0x408
1025dc2c0:	cmp	x1, x2
1025dc2c4:	b.ne	0x1025dc350
1025dc2c8:	mov	x0, #0x19
1025dc2cc:	b	0x1025dc35c
1025dc2d0:	cmp	x1, x6
1025dc2d4:	b.ne	0x1025dc350
1025dc2d8:	orr	x0, xzr, #0xc
1025dc2dc:	b	0x1025dc35c
1025dc2e0:	cmp	x1, x5
1025dc2e4:	b.ne	0x1025dc350
1025dc2e8:	mov	x0, #0xb
1025dc2ec:	b	0x1025dc35c
1025dc2f0:	cmp	x1, x8
1025dc2f4:	b.ne	0x1025dc350
1025dc2f8:	orr	x0, xzr, #0xe
1025dc2fc:	b	0x1025dc35c
1025dc300:	cmp	x1, x7
1025dc304:	b.ne	0x1025dc350
1025dc308:	mov	x0, #0xd
1025dc30c:	b	0x1025dc35c
1025dc310:	adrp	x2, 27008 ; 0x108f5c000
1025dc314:	add	x2, x2, #0x3e8
1025dc318:	cmp	x1, x2
1025dc31c:	b.ne	0x1025dc350
1025dc320:	orr	x0, xzr, #0x18
1025dc324:	b	0x1025dc35c
1025dc328:	adrp	x2, 27008 ; 0x108f5c000
1025dc32c:	add	x2, x2, #0x428
1025dc330:	cmp	x1, x2
1025dc334:	b.ne	0x1025dc350
1025dc338:	orr	x0, xzr, #0x1c
1025dc33c:	b	0x1025dc35c
1025dc340:	cmp	x1, x4
1025dc344:	b.ne	0x1025dc350
1025dc348:	mov	x0, #0xa
1025dc34c:	b	0x1025dc35c
1025dc350:	mov	x0, xzr
1025dc354:	b	0x1025dc35c
1025dc358:	mov	x0, xzr
1025dc35c:	stp	xzr, xzr, [sp, #0xe8]
1025dc360:	bl	0x10001dac0
1025dc364:	adrp	x1, 24271 ; 0x1084ab000
1025dc368:	add	x1, x1, #0x418
1025dc36c:	stp	x1, x0, [sp, #0xe8]
1025dc370:	orr	x0, xzr, #0x1
1025dc374:	adrp	x1, 3857 ; 0x1034ed000
1025dc378:	add	x1, x1, #0xd40
1025dc37c:	mov	x2, #0x2a
1025dc380:	add	x3, sp, #0xe8
1025dc384:	mov	x4, x0
1025dc388:	mov	x5, x0
1025dc38c:	bl	0x100965a20
1025dc390:	mov	x2, x0
1025dc394:	mov	x3, x1
1025dc398:	mov	x0, xzr
1025dc39c:	mov	x1, xzr
1025dc3a0:	ldp	x29, x30, [sp, #-0x8]
1025dc3a4:	add	sp, sp, #0x100
1025dc3a8:	ret
1025dc3ac:	cbz	x1, 0x1025dc3cc
1025dc3b0:	ldp	x1, x2, [x1, #0x10]
1025dc3b4:	cmp	x1, x8
1025dc3b8:	b.eq	0x1025dc3c0
1025dc3bc:	mov	x2, xzr
1025dc3c0:	b.ne	0x1025dc3cc
1025dc3c4:	ldr	x1, [x2]
1025dc3c8:	b	0x1025dc3d0
1025dc3cc:	mov	x1, xzr
1025dc3d0:	str	x1, [sp, #0xa0]
1025dc3d4:	mov	x0, x1
1025dc3d8:	bl	0x101722af0
1025dc3dc:	ldr	x2, [sp, #0xa0]
1025dc3e0:	cbz	x2, 0x1025dc40c
1025dc3e4:	ldp	x3, x4, [x2, #0x10]
1025dc3e8:	adrp	x5, 27008 ; 0x108f5c000
1025dc3ec:	add	x5, x5, #0xd68
1025dc3f0:	cmp	x3, x5
1025dc3f4:	b.eq	0x1025dc3fc
1025dc3f8:	mov	x4, xzr
1025dc3fc:	b.ne	0x1025dc40c
1025dc400:	ldp	x3, x5, [x4]
1025dc404:	ldr	x4, [x4, #0x10]
1025dc408:	b	0x1025dc418
1025dc40c:	mov	x4, xzr
1025dc410:	mov	x5, xzr
1025dc414:	mov	x3, xzr
1025dc418:	adrp	x6, 39864 ; 0x10c194000
1025dc41c:	add	x6, x6, #0x600
1025dc420:	ldar	x7, [x6]
1025dc424:	ldr	x8, [x7]
1025dc428:	mov	x9, #0x788b
1025dc42c:	movk	x9, #0x67fb, lsl #16
1025dc430:	b	0x1025dcba4
1025dc434:	cbz	x1, 0x1025dc454
1025dc438:	ldp	x1, x2, [x1, #0x10]
1025dc43c:	cmp	x1, x7
1025dc440:	b.eq	0x1025dc448
1025dc444:	mov	x2, xzr
1025dc448:	b.ne	0x1025dc454
1025dc44c:	ldr	x1, [x2]
1025dc450:	b	0x1025dc458
1025dc454:	mov	x1, xzr
1025dc458:	str	x1, [sp, #0x88]
1025dc45c:	mov	x0, x1
1025dc460:	bl	0x1017229f0
1025dc464:	ldr	x2, [sp, #0x88]
1025dc468:	cbz	x2, 0x1025dc494
1025dc46c:	ldp	x3, x4, [x2, #0x10]
1025dc470:	adrp	x5, 27008 ; 0x108f5c000
1025dc474:	add	x5, x5, #0xde8
1025dc478:	cmp	x3, x5
1025dc47c:	b.eq	0x1025dc484
1025dc480:	mov	x4, xzr
1025dc484:	b.ne	0x1025dc494
1025dc488:	ldp	x3, x5, [x4]
1025dc48c:	ldr	x4, [x4, #0x10]
1025dc490:	b	0x1025dc4a0
1025dc494:	mov	x4, xzr
1025dc498:	mov	x5, xzr
1025dc49c:	mov	x3, xzr
1025dc4a0:	adrp	x6, 39864 ; 0x10c194000
1025dc4a4:	add	x6, x6, #0x5e0
1025dc4a8:	ldar	x7, [x6]
1025dc4ac:	ldr	x8, [x7]
1025dc4b0:	mov	x9, #0xe50c
1025dc4b4:	movk	x9, #0xd9b4, lsl #16
1025dc4b8:	b	0x1025dcad0
1025dc4bc:	cbz	x1, 0x1025dc4dc
1025dc4c0:	ldp	x1, x2, [x1, #0x10]
1025dc4c4:	cmp	x1, x6
1025dc4c8:	b.eq	0x1025dc4d0
1025dc4cc:	mov	x2, xzr
1025dc4d0:	b.ne	0x1025dc4dc
1025dc4d4:	ldr	x1, [x2]
1025dc4d8:	b	0x1025dc4e0
1025dc4dc:	mov	x1, xzr
1025dc4e0:	str	x1, [sp, #0x90]
1025dc4e4:	mov	x0, x1
1025dc4e8:	bl	0x101722830
1025dc4ec:	ldr	x2, [sp, #0x90]
1025dc4f0:	cbz	x2, 0x1025dc51c
1025dc4f4:	ldp	x3, x4, [x2, #0x10]
1025dc4f8:	adrp	x5, 27008 ; 0x108f5c000
1025dc4fc:	add	x5, x5, #0xe68
1025dc500:	cmp	x3, x5
1025dc504:	b.eq	0x1025dc50c
1025dc508:	mov	x4, xzr
1025dc50c:	b.ne	0x1025dc51c
1025dc510:	ldp	x3, x5, [x4]
1025dc514:	ldr	x4, [x4, #0x10]
1025dc518:	b	0x1025dc528
1025dc51c:	mov	x4, xzr
1025dc520:	mov	x5, xzr
1025dc524:	mov	x3, xzr
1025dc528:	adrp	x6, 39864 ; 0x10c194000
1025dc52c:	add	x6, x6, #0x5c0
1025dc530:	ldar	x7, [x6]
1025dc534:	ldr	x8, [x7]
1025dc538:	mov	x9, #0x97ed
1025dc53c:	movk	x9, #0x17e5, lsl #16
1025dc540:	b	0x1025dc9fc
1025dc544:	cbz	x1, 0x1025dc564
1025dc548:	ldp	x1, x2, [x1, #0x10]
1025dc54c:	cmp	x1, x5
1025dc550:	b.eq	0x1025dc558
1025dc554:	mov	x2, xzr
1025dc558:	b.ne	0x1025dc564
1025dc55c:	ldr	x1, [x2]
1025dc560:	b	0x1025dc568
1025dc564:	mov	x1, xzr
1025dc568:	str	x1, [sp, #0x98]
1025dc56c:	mov	x0, x1
1025dc570:	bl	0x101722730
1025dc574:	ldr	x2, [sp, #0x98]
1025dc578:	cbz	x2, 0x1025dc5a4
1025dc57c:	ldp	x3, x4, [x2, #0x10]
1025dc580:	adrp	x5, 27008 ; 0x108f5c000
1025dc584:	add	x5, x5, #0xee8
1025dc588:	cmp	x3, x5
1025dc58c:	b.eq	0x1025dc594
1025dc590:	mov	x4, xzr
1025dc594:	b.ne	0x1025dc5a4
1025dc598:	ldp	x3, x5, [x4]
1025dc59c:	ldr	x4, [x4, #0x10]
1025dc5a0:	b	0x1025dc5b0
1025dc5a4:	mov	x4, xzr
1025dc5a8:	mov	x5, xzr
1025dc5ac:	mov	x3, xzr
1025dc5b0:	adrp	x6, 39864 ; 0x10c194000
1025dc5b4:	add	x6, x6, #0x5a0
1025dc5b8:	ldar	x7, [x6]
1025dc5bc:	ldr	x8, [x7]
1025dc5c0:	mov	x9, #0x92b2
1025dc5c4:	movk	x9, #0xf90e, lsl #16
1025dc5c8:	b	0x1025dc63c
1025dc5cc:	cbz	x1, 0x1025dc5ec
1025dc5d0:	ldp	x2, x3, [x1, #0x10]
1025dc5d4:	cmp	x2, x4
1025dc5d8:	b.eq	0x1025dc5e0
1025dc5dc:	mov	x3, xzr
1025dc5e0:	b.ne	0x1025dc5ec
1025dc5e4:	ldr	x2, [x3]
1025dc5e8:	b	0x1025dc5f0
1025dc5ec:	mov	x2, xzr
1025dc5f0:	cbz	x2, 0x1025dc610
1025dc5f4:	ldr	x2, [x2, #0x10]
1025dc5f8:	cbz	x2, 0x1025dc604
1025dc5fc:	ldp	x0, x1, [x2]
1025dc600:	b	0x1025dc618
1025dc604:	mov	x1, xzr
1025dc608:	mov	x0, xzr
1025dc60c:	b	0x1025dc618
1025dc610:	mov	x1, xzr
1025dc614:	mov	x0, xzr
1025dc618:	bl	0x100086fc0
1025dc61c:	mov	x1, x0
1025dc620:	mov	x2, xzr
1025dc624:	mov	x3, xzr
1025dc628:	adrp	x0, 24096 ; 0x1083fc000
1025dc62c:	add	x0, x0, #0xdc8
1025dc630:	ldp	x29, x30, [sp, #-0x8]
1025dc634:	add	sp, sp, #0x100
1025dc638:	ret
1025dc63c:	and	x10, x9, x8
1025dc640:	lsl	x10, x10, #4
1025dc644:	add	x10, x10, #0x8
1025dc648:	ldr	x11, [x7, x10]
1025dc64c:	add	x10, x7, x10
1025dc650:	adrp	x12, 22142 ; 0x107c5a000
1025dc654:	add	x12, x12, #0x670
1025dc658:	cmp	x11, x12
1025dc65c:	b.eq	0x1025dc6a8
1025dc660:	add	x9, x9, #0x1
1025dc664:	cbnz	x11, 0x1025dc63c
1025dc668:	stp	x5, x4, [sp, #0x70]
1025dc66c:	str	x3, [sp, #0xc0]
1025dc670:	str	x1, [sp, #0x60]
1025dc674:	str	x0, [sp, #0xa8]
1025dc678:	mov	x0, x6
1025dc67c:	mov	x1, x12
1025dc680:	bl	0x10001dc30
1025dc684:	ldr	x1, [sp, #0x60]
1025dc688:	ldr	x2, [sp, #0x98]
1025dc68c:	ldr	x3, [sp, #0xc0]
1025dc690:	ldp	x5, x4, [sp, #0x70]
1025dc694:	adrp	x12, 22142 ; 0x107c5a000
1025dc698:	add	x12, x12, #0x670
1025dc69c:	mov	x6, x0
1025dc6a0:	ldr	x0, [sp, #0xa8]
1025dc6a4:	b	0x1025dc6ac
1025dc6a8:	ldr	x6, [x10, #0x8]
1025dc6ac:	cbz	x6, 0x1025dc6f0
1025dc6b0:	ldrsb	x27, [x6]
1025dc6b4:	adrp	x7, 27019 ; 0x108f67000
1025dc6b8:	add	x7, x7, #0xce8
1025dc6bc:	cmp	x6, x7
1025dc6c0:	b.ne	0x1025dc9e8
1025dc6c4:	cbz	x2, 0x1025dc6e4
1025dc6c8:	ldr	x6, [x2, #0x30]
1025dc6cc:	cbz	x6, 0x1025dc6d8
1025dc6d0:	ldp	x6, x7, [x6]
1025dc6d4:	b	0x1025dc6f8
1025dc6d8:	mov	x7, xzr
1025dc6dc:	mov	x6, xzr
1025dc6e0:	b	0x1025dc6f8
1025dc6e4:	mov	x7, xzr
1025dc6e8:	mov	x6, xzr
1025dc6ec:	b	0x1025dc6f8
1025dc6f0:	mov	x7, xzr
1025dc6f4:	mov	x6, xzr
1025dc6f8:	cbz	x1, 0x1025dc9b8
1025dc6fc:	str	x6, [sp, #0xb8]
1025dc700:	str	x7, [sp, #0x68]
1025dc704:	str	x0, [sp, #0xa8]
1025dc708:	str	x1, [sp, #0x60]
1025dc70c:	stp	x5, x4, [sp, #0x70]
1025dc710:	str	x3, [sp, #0xc0]
1025dc714:	ldr	x3, [sp, #0x108]
1025dc718:	ldr	x3, [x3]
1025dc71c:	mov	x2, x1
1025dc720:	mov	x1, x0
1025dc724:	mov	x0, x3
1025dc728:	bl	0x100c1a060
1025dc72c:	tbz	w0, #0x0, 0x1025dc900
1025dc730:	ldr	x0, [sp, #0x68]
1025dc734:	cbz	x0, 0x1025dc744
1025dc738:	ldr	x0, [sp, #0xb8]
1025dc73c:	ldr	x1, [sp, #0x68]
1025dc740:	b	0x1025dc768
1025dc744:	ldr	x8, [sp, #0x108]
1025dc748:	ldr	x0, [x8, #0x10]
1025dc74c:	ldr	x1, [sp, #0xa8]
1025dc750:	ldr	x2, [sp, #0x60]
1025dc754:	mov	x3, xzr
1025dc758:	mov	x4, xzr
1025dc75c:	ldr	x5, [sp, #0xc0]
1025dc760:	ldp	x6, x7, [sp, #0x70]
1025dc764:	bl	0x100a06ac0
1025dc768:	str	x0, [sp, #0xb8]
1025dc76c:	str	x1, [sp, #0x68]
1025dc770:	orr	x0, xzr, #0x20
1025dc774:	adrp	x1, 25415 ; 0x108923000
1025dc778:	add	x1, x1, #0x300
1025dc77c:	orr	x2, xzr, #0x1
1025dc780:	bl	0x100022410
1025dc784:	str	x0, [sp, #0xb0]
1025dc788:	orr	x0, xzr, #0x38
1025dc78c:	adrp	x1, 25415 ; 0x108923000
1025dc790:	add	x1, x1, #0x1b0
1025dc794:	orr	x2, xzr, #0x1
1025dc798:	bl	0x100022b20
1025dc79c:	ldp	x3, x4, [sp, #0x70]
1025dc7a0:	stp	x3, x4, [x0, #0x18]
1025dc7a4:	adrp	x27, 40150 ; 0x10c2b2000
1025dc7a8:	ldr	w3, [x27, #0x360]
1025dc7ac:	cbnz	w3, 0x1025dc7c0
1025dc7b0:	ldp	x6, x7, [sp, #0xb0]
1025dc7b4:	ldr	x8, [sp, #0xc0]
1025dc7b8:	ldr	x9, [sp, #0xa8]
1025dc7bc:	b	0x1025dc7e8
1025dc7c0:	ldr	x5, [x0, #0x28]
1025dc7c4:	ldr	x6, [sp, #0xb0]
1025dc7c8:	ldr	x7, [x6]
1025dc7cc:	bl	0x100091e20
1025dc7d0:	ldr	x8, [sp, #0xc0]
1025dc7d4:	ldr	x9, [sp, #0xa8]
1025dc7d8:	stp	x8, x9, [x25]
1025dc7dc:	stp	x0, x7, [x25, #0x10]
1025dc7e0:	ldr	x7, [sp, #0xb8]
1025dc7e4:	stp	x7, x5, [x25, #0x20]
1025dc7e8:	str	x8, [x0, #0x10]
1025dc7ec:	ldr	x5, [sp, #0x60]
1025dc7f0:	stp	x9, x5, [x0]
1025dc7f4:	str	x0, [x6]
1025dc7f8:	ldr	x5, [sp, #0x68]
1025dc7fc:	stp	x7, x5, [x0, #0x28]
1025dc800:	ldr	x8, [sp, #0x108]
1025dc804:	ldp	x0, x9, [x8, #0x8]
1025dc808:	add	x1, x9, #0x1
1025dc80c:	ldr	x2, [x8, #0x18]
1025dc810:	cmp	x2, x1
1025dc814:	b.hs	0x1025dc854
1025dc818:	orr	x3, xzr, #0x1
1025dc81c:	adrp	x4, 22304 ; 0x107cfc000
1025dc820:	add	x4, x4, #0x5b0
1025dc824:	bl	0x10008c680
1025dc828:	ldr	x5, [sp, #0x108]
1025dc82c:	str	x2, [x5, #0x18]
1025dc830:	adrp	x27, 40150 ; 0x10c2b2000
1025dc834:	ldr	w6, [x27, #0x360]
1025dc838:	cbz	w6, 0x1025dc848
1025dc83c:	ldr	x2, [x5, #0x8]
1025dc840:	bl	0x100091de0
1025dc844:	stp	x0, x2, [x25]
1025dc848:	str	x0, [x5, #0x8]
1025dc84c:	ldr	x6, [sp, #0xb0]
1025dc850:	mov	x8, x5
1025dc854:	str	x1, [x8, #0x10]
1025dc858:	sub	x1, x1, #0x1
1025dc85c:	adrp	x27, 40150 ; 0x10c2b2000
1025dc860:	ldr	w2, [x27, #0x360]
1025dc864:	cbz	w2, 0x1025dc874
1025dc868:	ldr	x2, [x0, x1, lsl #3]
1025dc86c:	bl	0x100091de0
1025dc870:	stp	x6, x2, [x25]
1025dc874:	str	x6, [x0, x1, lsl #3]
1025dc878:	bl	0x1000876c0
1025dc87c:	str	x0, [sp, #0xd0]
1025dc880:	ldr	x0, [sp, #0xb8]
1025dc884:	ldr	x1, [sp, #0x68]
1025dc888:	bl	0x100086fc0
1025dc88c:	str	x0, [sp, #0xc8]
1025dc890:	adrp	x0, 23430 ; 0x108162000
1025dc894:	add	x0, x0, #0xe40
1025dc898:	ldr	x1, [sp, #0xd0]
1025dc89c:	adrp	x2, 3318 ; 0x1032d2000
1025dc8a0:	add	x2, x2, #0x13b
1025dc8a4:	orr	x3, xzr, #0x4
1025dc8a8:	bl	0x10000ad40
1025dc8ac:	adrp	x1, 24096 ; 0x1083fc000
1025dc8b0:	add	x1, x1, #0xdc8
1025dc8b4:	str	x1, [x0]
1025dc8b8:	adrp	x27, 40150 ; 0x10c2b2000
1025dc8bc:	ldr	w1, [x27, #0x360]
1025dc8c0:	cbnz	w1, 0x1025dc8cc
1025dc8c4:	ldr	x5, [sp, #0xc8]
1025dc8c8:	b	0x1025dc8dc
1025dc8cc:	ldr	x4, [x0, #0x8]
1025dc8d0:	bl	0x100091de0
1025dc8d4:	ldr	x5, [sp, #0xc8]
1025dc8d8:	stp	x5, x4, [x25]
1025dc8dc:	str	x5, [x0, #0x8]
1025dc8e0:	adrp	x0, 23430 ; 0x108162000
1025dc8e4:	add	x0, x0, #0xe40
1025dc8e8:	ldr	x1, [sp, #0xd0]
1025dc8ec:	mov	x2, xzr
1025dc8f0:	mov	x3, xzr
1025dc8f4:	ldp	x29, x30, [sp, #-0x8]
1025dc8f8:	add	sp, sp, #0x100
1025dc8fc:	ret
1025dc900:	stp	xzr, xzr, [sp, #0xd8]
1025dc904:	ldr	x0, [sp, #0xa8]
1025dc908:	ldr	x1, [sp, #0x60]
1025dc90c:	bl	0x100086fc0
1025dc910:	adrp	x2, 24096 ; 0x1083fc000
1025dc914:	add	x2, x2, #0xdc8
1025dc918:	stp	x2, x0, [sp, #0xd8]
1025dc91c:	orr	x0, xzr, #0x1
1025dc920:	adrp	x1, 3704 ; 0x103454000
1025dc924:	add	x1, x1, #0x687
1025dc928:	orr	x2, xzr, #0x18
1025dc92c:	add	x3, sp, #0xd8
1025dc930:	mov	x4, x0
1025dc934:	mov	x5, x0
1025dc938:	bl	0x100965a20
1025dc93c:	cbz	x0, 0x1025dc99c
1025dc940:	str	x1, [sp, #0x80]
1025dc944:	str	x0, [sp, #0x58]
1025dc948:	orr	x0, xzr, #0x18
1025dc94c:	adrp	x1, 25020 ; 0x108798000
1025dc950:	add	x1, x1, #0x220
1025dc954:	orr	x2, xzr, #0x1
1025dc958:	bl	0x100022040
1025dc95c:	ldr	x3, [sp, #0x58]
1025dc960:	str	x3, [x0]
1025dc964:	adrp	x27, 40150 ; 0x10c2b2000
1025dc968:	ldr	w3, [x27, #0x360]
1025dc96c:	cbnz	w3, 0x1025dc978
1025dc970:	ldr	x4, [sp, #0x80]
1025dc974:	b	0x1025dc984
1025dc978:	bl	0x100091dd0
1025dc97c:	ldr	x4, [sp, #0x80]
1025dc980:	str	x4, [x25]
1025dc984:	str	x4, [x0, #0x8]
1025dc988:	orr	x4, xzr, #0x3
1025dc98c:	str	w4, [x0, #0x10]
1025dc990:	mov	x1, x0
1025dc994:	adrp	x0, 26971 ; 0x108f37000
1025dc998:	add	x0, x0, #0xf88
1025dc99c:	mov	x2, x0
1025dc9a0:	mov	x3, x1
1025dc9a4:	mov	x0, xzr
1025dc9a8:	mov	x1, xzr
1025dc9ac:	ldp	x29, x30, [sp, #-0x8]
1025dc9b0:	add	sp, sp, #0x100
1025dc9b4:	ret
1025dc9b8:	orr	x0, xzr, #0x1
1025dc9bc:	adrp	x1, 3909 ; 0x103521000
1025dc9c0:	add	x1, x1, #0x317
1025dc9c4:	mov	x2, #0x35
1025dc9c8:	bl	0x1009658e0
1025dc9cc:	mov	x2, x0
1025dc9d0:	mov	x3, x1
1025dc9d4:	mov	x0, xzr
1025dc9d8:	mov	x1, xzr
1025dc9dc:	ldp	x29, x30, [sp, #-0x8]
1025dc9e0:	add	sp, sp, #0x100
1025dc9e4:	ret
1025dc9e8:	mov	x0, x6
1025dc9ec:	mov	x1, x12
1025dc9f0:	adrp	x2, 24487 ; 0x108583000
1025dc9f4:	add	x2, x2, #0xb0
1025dc9f8:	bl	0x10001d830
1025dc9fc:	and	x10, x9, x8
1025dca00:	lsl	x10, x10, #4
1025dca04:	add	x10, x10, #0x8
1025dca08:	ldr	x11, [x7, x10]
1025dca0c:	add	x10, x7, x10
1025dca10:	adrp	x12, 22133 ; 0x107c51000
1025dca14:	add	x12, x12, #0xa78
1025dca18:	cmp	x11, x12
1025dca1c:	b.eq	0x1025dca68
1025dca20:	add	x9, x9, #0x1
1025dca24:	cbnz	x11, 0x1025dc9fc
1025dca28:	str	x1, [sp, #0x60]
1025dca2c:	str	x0, [sp, #0xa8]
1025dca30:	stp	x5, x4, [sp, #0x70]
1025dca34:	str	x3, [sp, #0xc0]
1025dca38:	mov	x0, x6
1025dca3c:	mov	x1, x12
1025dca40:	bl	0x10001dc30
1025dca44:	ldr	x1, [sp, #0x60]
1025dca48:	ldr	x2, [sp, #0x90]
1025dca4c:	ldr	x3, [sp, #0xc0]
1025dca50:	ldp	x5, x4, [sp, #0x70]
1025dca54:	adrp	x12, 22133 ; 0x107c51000
1025dca58:	add	x12, x12, #0xa78
1025dca5c:	mov	x6, x0
1025dca60:	ldr	x0, [sp, #0xa8]
1025dca64:	b	0x1025dca6c
1025dca68:	ldr	x6, [x10, #0x8]
1025dca6c:	cbz	x6, 0x1025dcab0
1025dca70:	ldrsb	x27, [x6]
1025dca74:	adrp	x7, 27019 ; 0x108f67000
1025dca78:	add	x7, x7, #0xd08
1025dca7c:	cmp	x6, x7
1025dca80:	b.ne	0x1025dcabc
1025dca84:	cbz	x2, 0x1025dcaa4
1025dca88:	ldr	x6, [x2, #0x48]
1025dca8c:	cbz	x6, 0x1025dca98
1025dca90:	ldp	x6, x7, [x6]
1025dca94:	b	0x1025dc6f8
1025dca98:	mov	x7, xzr
1025dca9c:	mov	x6, xzr
1025dcaa0:	b	0x1025dc6f8
1025dcaa4:	mov	x7, xzr
1025dcaa8:	mov	x6, xzr
1025dcaac:	b	0x1025dc6f8
1025dcab0:	mov	x7, xzr
1025dcab4:	mov	x6, xzr
1025dcab8:	b	0x1025dc6f8
1025dcabc:	mov	x0, x6
1025dcac0:	mov	x1, x12
1025dcac4:	adrp	x2, 24487 ; 0x108583000
1025dcac8:	add	x2, x2, #0xb0
1025dcacc:	bl	0x10001d830
1025dcad0:	and	x10, x9, x8
1025dcad4:	lsl	x10, x10, #4
1025dcad8:	add	x10, x10, #0x8
1025dcadc:	ldr	x11, [x7, x10]
1025dcae0:	add	x10, x7, x10
1025dcae4:	adrp	x12, 22136 ; 0x107c54000
1025dcae8:	add	x12, x12, #0x810
1025dcaec:	cmp	x11, x12
1025dcaf0:	b.eq	0x1025dcb3c
1025dcaf4:	add	x9, x9, #0x1
1025dcaf8:	cbnz	x11, 0x1025dcad0
1025dcafc:	str	x1, [sp, #0x60]
1025dcb00:	str	x0, [sp, #0xa8]
1025dcb04:	stp	x5, x4, [sp, #0x70]
1025dcb08:	str	x3, [sp, #0xc0]
1025dcb0c:	mov	x0, x6
1025dcb10:	mov	x1, x12
1025dcb14:	bl	0x10001dc30
1025dcb18:	ldr	x1, [sp, #0x60]
1025dcb1c:	ldr	x2, [sp, #0x88]
1025dcb20:	ldr	x3, [sp, #0xc0]
1025dcb24:	ldp	x5, x4, [sp, #0x70]
1025dcb28:	adrp	x12, 22136 ; 0x107c54000
1025dcb2c:	add	x12, x12, #0x810
1025dcb30:	mov	x6, x0
1025dcb34:	ldr	x0, [sp, #0xa8]
1025dcb38:	b	0x1025dcb40
1025dcb3c:	ldr	x6, [x10, #0x8]
1025dcb40:	cbz	x6, 0x1025dcb84
1025dcb44:	ldrsb	x27, [x6]
1025dcb48:	adrp	x7, 27019 ; 0x108f67000
1025dcb4c:	add	x7, x7, #0xd28
1025dcb50:	cmp	x6, x7
1025dcb54:	b.ne	0x1025dcb90
1025dcb58:	cbz	x2, 0x1025dcb78
1025dcb5c:	ldr	x6, [x2, #0x40]
1025dcb60:	cbz	x6, 0x1025dcb6c
1025dcb64:	ldp	x6, x7, [x6]
1025dcb68:	b	0x1025dc6f8
1025dcb6c:	mov	x7, xzr
1025dcb70:	mov	x6, xzr
1025dcb74:	b	0x1025dc6f8
1025dcb78:	mov	x7, xzr
1025dcb7c:	mov	x6, xzr
1025dcb80:	b	0x1025dc6f8
1025dcb84:	mov	x7, xzr
1025dcb88:	mov	x6, xzr
1025dcb8c:	b	0x1025dc6f8
1025dcb90:	mov	x0, x6
1025dcb94:	mov	x1, x12
1025dcb98:	adrp	x2, 24487 ; 0x108583000
1025dcb9c:	add	x2, x2, #0xb0
1025dcba0:	bl	0x10001d830
1025dcba4:	and	x10, x9, x8
1025dcba8:	lsl	x10, x10, #4
1025dcbac:	add	x10, x10, #0x8
1025dcbb0:	ldr	x11, [x7, x10]
1025dcbb4:	add	x10, x7, x10
1025dcbb8:	adrp	x12, 22150 ; 0x107c62000
1025dcbbc:	add	x12, x12, #0x120
1025dcbc0:	cmp	x11, x12
1025dcbc4:	b.eq	0x1025dcc10
1025dcbc8:	add	x9, x9, #0x1
1025dcbcc:	cbnz	x11, 0x1025dcba4
1025dcbd0:	str	x1, [sp, #0x60]
1025dcbd4:	str	x0, [sp, #0xa8]
1025dcbd8:	str	x3, [sp, #0xc0]
1025dcbdc:	stp	x5, x4, [sp, #0x70]
1025dcbe0:	mov	x0, x6
1025dcbe4:	mov	x1, x12
1025dcbe8:	bl	0x10001dc30
1025dcbec:	ldr	x1, [sp, #0x60]
1025dcbf0:	ldr	x2, [sp, #0xa0]
1025dcbf4:	ldr	x3, [sp, #0xc0]
1025dcbf8:	ldp	x5, x4, [sp, #0x70]
1025dcbfc:	adrp	x12, 22150 ; 0x107c62000
1025dcc00:	add	x12, x12, #0x120
1025dcc04:	mov	x6, x0
1025dcc08:	ldr	x0, [sp, #0xa8]
1025dcc0c:	b	0x1025dcc14
1025dcc10:	ldr	x6, [x10, #0x8]
1025dcc14:	cbz	x6, 0x1025dcc58
1025dcc18:	ldrsb	x27, [x6]
1025dcc1c:	adrp	x7, 27019 ; 0x108f67000
1025dcc20:	add	x7, x7, #0xd48
1025dcc24:	cmp	x6, x7
1025dcc28:	b.ne	0x1025dcc64
1025dcc2c:	cbz	x2, 0x1025dcc4c
1025dcc30:	ldr	x6, [x2, #0x40]
1025dcc34:	cbz	x6, 0x1025dcc40
1025dcc38:	ldp	x6, x7, [x6]
1025dcc3c:	b	0x1025dc6f8
1025dcc40:	mov	x7, xzr
1025dcc44:	mov	x6, xzr
1025dcc48:	b	0x1025dc6f8
1025dcc4c:	mov	x7, xzr
1025dcc50:	mov	x6, xzr
1025dcc54:	b	0x1025dc6f8
1025dcc58:	mov	x7, xzr
1025dcc5c:	mov	x6, xzr
1025dcc60:	b	0x1025dc6f8
1025dcc64:	mov	x0, x6
1025dcc68:	mov	x1, x12
1025dcc6c:	adrp	x2, 24487 ; 0x108583000
1025dcc70:	add	x2, x2, #0xb0
1025dcc74:	bl	0x10001d830
1025dcc78:	nop
1025dcc7c:	stp	x0, x1, [sp, #0x8]
1025dcc80:	mov	x3, x30
1025dcc84:	bl	0x10008fe50
1025dcc88:	ldp	x0, x1, [sp, #0x8]
1025dcc8c:	b	0x1025dc140

# ====== 0x1025dcc90  google3/third_party/jetski/model_api/backends/components/genairequest/genairequest.functionResponseFromStruct ======
1025dcc90:	ldr	x16, [x28, #0x10]
1025dcc94:	cmp	sp, x16
1025dcc98:	b.ls	0x1025dcdd0
1025dcc9c:	str	x30, [sp, #-0x80]!
1025dcca0:	stur	x29, [sp, #-0x8]
1025dcca4:	sub	x29, sp, #0x8
1025dcca8:	str	x0, [sp, #0x88]
1025dccac:	stp	x1, x2, [sp, #0x90]
1025dccb0:	stp	x3, xzr, [sp, #0x50]
1025dccb4:	stp	xzr, xzr, [sp, #0x60]
1025dccb8:	cbz	x0, 0x1025dccc4
1025dccbc:	ldr	x3, [x0, #0x30]
1025dccc0:	b	0x1025dccc8
1025dccc4:	mov	x3, xzr
1025dccc8:	add	x0, sp, #0x50
1025dcccc:	mov	x1, x3
1025dccd0:	bl	0x1025db8a0
1025dccd4:	cbnz	x1, 0x1025dcdc0
1025dccd8:	str	x0, [sp, #0x48]
1025dccdc:	ldp	x1, x2, [sp, #0x58]
1025dcce0:	str	x1, [sp, #0x40]
1025dcce4:	str	x2, [sp, #0x28]
1025dcce8:	ldr	x1, [sp, #0x68]
1025dccec:	str	x1, [sp, #0x30]
1025dccf0:	adrp	x0, 26736 ; 0x108e4c000
1025dccf4:	add	x0, x0, #0x4c8
1025dccf8:	bl	0x100021410
1025dccfc:	str	x0, [sp, #0x38]
1025dcd00:	adrp	x0, 26148 ; 0x108c00000
1025dcd04:	add	x0, x0, #0x1a0
1025dcd08:	bl	0x100021410
1025dcd0c:	ldr	x1, [sp, #0x98]
1025dcd10:	str	x1, [x0, #0x48]
1025dcd14:	adrp	x27, 40150 ; 0x10c2b2000
1025dcd18:	ldr	w1, [x27, #0x360]
1025dcd1c:	cbnz	w1, 0x1025dcd30
1025dcd20:	ldr	x3, [sp, #0x38]
1025dcd24:	ldr	x5, [sp, #0x90]
1025dcd28:	ldp	x7, x6, [sp, #0x40]
1025dcd2c:	b	0x1025dcd54
1025dcd30:	ldr	x3, [sp, #0x38]
1025dcd34:	ldr	x4, [x3, #0x28]
1025dcd38:	bl	0x100091e10
1025dcd3c:	ldr	x5, [sp, #0x90]
1025dcd40:	ldr	x6, [sp, #0x48]
1025dcd44:	stp	x5, x6, [x25]
1025dcd48:	ldr	x7, [sp, #0x40]
1025dcd4c:	stp	x7, x0, [x25, #0x10]
1025dcd50:	str	x4, [x25, #0x20]
1025dcd54:	str	x5, [x0, #0x40]
1025dcd58:	str	x6, [x0, #0x50]
1025dcd5c:	ldr	x4, [sp, #0x30]
1025dcd60:	str	x4, [x0, #0x28]
1025dcd64:	ldr	x4, [sp, #0x28]
1025dcd68:	stp	x7, x4, [x0, #0x18]
1025dcd6c:	str	x0, [x3, #0x28]
1025dcd70:	ldr	x1, [sp, #0x88]
1025dcd74:	cbz	x1, 0x1025dcd80
1025dcd78:	ldp	x4, x5, [x1, #0x58]
1025dcd7c:	b	0x1025dcd88
1025dcd80:	mov	x5, xzr
1025dcd84:	mov	x4, xzr
1025dcd88:	str	x5, [x0, #0x38]
1025dcd8c:	adrp	x27, 40150 ; 0x10c2b2000
1025dcd90:	ldr	w5, [x27, #0x360]
1025dcd94:	cbz	w5, 0x1025dcda4
1025dcd98:	ldr	x5, [x0, #0x30]
1025dcd9c:	bl	0x100091de0
1025dcda0:	stp	x4, x5, [x25]
1025dcda4:	str	x4, [x0, #0x30]
1025dcda8:	mov	x0, x3
1025dcdac:	mov	x1, xzr
1025dcdb0:	mov	x2, xzr
1025dcdb4:	ldur	x29, [sp, #-0x8]
1025dcdb8:	ldr	x30, [sp], #0x80
1025dcdbc:	ret
1025dcdc0:	mov	x0, xzr
1025dcdc4:	ldur	x29, [sp, #-0x8]
1025dcdc8:	ldr	x30, [sp], #0x80
1025dcdcc:	ret
1025dcdd0:	stp	x0, x1, [sp, #0x8]
1025dcdd4:	stp	x2, x3, [sp, #0x18]
1025dcdd8:	mov	x3, x30
1025dcddc:	bl	0x10008fe50
1025dcde0:	ldp	x0, x1, [sp, #0x8]
1025dcde4:	ldp	x2, x3, [sp, #0x18]
1025dcde8:	b	0x1025dcc90
1025dcdec:	udf	#0x0

# ====== 0x1025dcdf0  google3/third_party/jetski/model_api/backends/components/genairequest/genairequest.mediaToParts ======
1025dcdf0:	ldr	x16, [x28, #0x10]
1025dcdf4:	sub	x17, sp, #0xa0
1025dcdf8:	cmp	x17, x16
1025dcdfc:	b.ls	0x1025dd2f0
1025dce00:	sub	x20, sp, #0x120
1025dce04:	stp	x29, x30, [x20, #-0x8]
1025dce08:	mov	sp, x20
1025dce0c:	sub	x29, sp, #0x8
1025dce10:	str	x0, [sp, #0x128]
1025dce14:	stp	x1, x2, [sp, #0x130]
1025dce18:	mov	x3, xzr
1025dce1c:	mov	x4, xzr
1025dce20:	mov	x5, xzr
1025dce24:	mov	x6, xzr
1025dce28:	b	0x1025dce48
1025dce2c:	ldr	x7, [sp, #0xa8]
1025dce30:	add	x3, x7, #0x1
1025dce34:	mov	x4, x2
1025dce38:	mov	x5, x0
1025dce3c:	mov	x6, x1
1025dce40:	ldp	x0, x1, [sp, #0x128]
1025dce44:	ldr	x2, [sp, #0x138]
1025dce48:	cmp	x2, x3
1025dce4c:	b.le	0x1025dd29c
1025dce50:	stp	x4, x3, [sp, #0xa0]
1025dce54:	str	x6, [sp, #0x98]
1025dce58:	str	x5, [sp, #0x110]
1025dce5c:	ldr	x3, [x1, x3, lsl #3]
1025dce60:	str	x3, [sp, #0xd0]
1025dce64:	ldp	x1, x2, [x3, #0x8]
1025dce68:	bl	0x100c1a060
1025dce6c:	tbz	w0, #0x0, 0x1025dd1e0
1025dce70:	ldr	x1, [sp, #0xd0]
1025dce74:	ldp	x2, x5, [x1, #0x28]
1025dce78:	adrp	x6, 26971 ; 0x108f37000
1025dce7c:	add	x6, x6, #0xa08
1025dce80:	cmp	x2, x6
1025dce84:	b.ne	0x1025dce90
1025dce88:	mov	x0, x5
1025dce8c:	b	0x1025dce98
1025dce90:	mov	x0, x5
1025dce94:	mov	x5, xzr
1025dce98:	b.ne	0x1025dcea4
1025dce9c:	ldr	x2, [x5, #0x8]
1025dcea0:	b	0x1025dcea8
1025dcea4:	mov	x2, xzr
1025dcea8:	cbnz	x2, 0x1025dd040
1025dceac:	ldr	x2, [x1, #0x40]
1025dceb0:	cbnz	x2, 0x1025dcec0
1025dceb4:	ldp	x1, x2, [sp, #0x98]
1025dceb8:	ldr	x0, [sp, #0x110]
1025dcebc:	b	0x1025dce2c
1025dcec0:	ldp	x2, x3, [x1, #0x8]
1025dcec4:	str	x2, [sp, #0xe0]
1025dcec8:	str	x3, [sp, #0x78]
1025dcecc:	ldp	x1, x2, [x1, #0x38]
1025dced0:	str	x2, [sp, #0x58]
1025dced4:	str	x1, [sp, #0xb0]
1025dced8:	nop
1025dcedc:	nop
1025dcee0:	adrp	x0, 26736 ; 0x108e4c000
1025dcee4:	add	x0, x0, #0x4c8
1025dcee8:	bl	0x100021410
1025dceec:	str	x0, [sp, #0xd8]
1025dcef0:	orr	x0, xzr, #0x30
1025dcef4:	adrp	x1, 25414 ; 0x108922000
1025dcef8:	add	x1, x1, #0xe68
1025dcefc:	orr	x2, xzr, #0x1
1025dcf00:	bl	0x100022750
1025dcf04:	ldr	x1, [sp, #0x58]
1025dcf08:	str	x1, [x0, #0x18]
1025dcf0c:	adrp	x27, 40150 ; 0x10c2b2000
1025dcf10:	ldr	w1, [x27, #0x360]
1025dcf14:	cbnz	w1, 0x1025dcf28
1025dcf18:	ldr	x5, [sp, #0xd8]
1025dcf1c:	ldr	x7, [sp, #0xb0]
1025dcf20:	ldr	x8, [sp, #0xe0]
1025dcf24:	b	0x1025dcf44
1025dcf28:	ldr	x5, [sp, #0xd8]
1025dcf2c:	ldr	x6, [x5, #0x18]
1025dcf30:	bl	0x100091e00
1025dcf34:	ldr	x7, [sp, #0xb0]
1025dcf38:	ldr	x8, [sp, #0xe0]
1025dcf3c:	stp	x7, x8, [x25]
1025dcf40:	stp	x0, x6, [x25, #0x10]
1025dcf44:	str	x7, [x0, #0x10]
1025dcf48:	ldr	x6, [sp, #0x78]
1025dcf4c:	stp	x8, x6, [x0, #0x20]
1025dcf50:	str	x0, [x5, #0x18]
1025dcf54:	ldr	x6, [sp, #0xd0]
1025dcf58:	ldrsw	x6, [x6, #0xb8]
1025dcf5c:	sub	x6, x6, #0x1
1025dcf60:	cmp	x6, #0x3
1025dcf64:	b.ls	0x1025dcf70
1025dcf68:	mov	x0, xzr
1025dcf6c:	b	0x1025dcfcc
1025dcf70:	adrp	x3, 20746 ; 0x1076e6000
1025dcf74:	add	x3, x3, #0x6a0
1025dcf78:	add	x3, x3, x6, lsl #4
1025dcf7c:	ldp	x3, x4, [x3]
1025dcf80:	str	x4, [sp, #0x88]
1025dcf84:	str	x3, [sp, #0xf0]
1025dcf88:	orr	x0, xzr, #0x18
1025dcf8c:	adrp	x1, 25060 ; 0x1087c0000
1025dcf90:	add	x1, x1, #0x360
1025dcf94:	orr	x2, xzr, #0x1
1025dcf98:	bl	0x100022040
1025dcf9c:	ldr	x3, [sp, #0x88]
1025dcfa0:	str	x3, [x0, #0x8]
1025dcfa4:	adrp	x27, 40150 ; 0x10c2b2000
1025dcfa8:	ldr	w3, [x27, #0x360]
1025dcfac:	cbnz	w3, 0x1025dcfb8
1025dcfb0:	ldr	x5, [sp, #0xf0]
1025dcfb4:	b	0x1025dcfc4
1025dcfb8:	bl	0x100091dd0
1025dcfbc:	ldr	x5, [sp, #0xf0]
1025dcfc0:	str	x5, [x25]
1025dcfc4:	str	x5, [x0]
1025dcfc8:	ldr	x5, [sp, #0xd8]
1025dcfcc:	adrp	x27, 40150 ; 0x10c2b2000
1025dcfd0:	ldr	w6, [x27, #0x360]
1025dcfd4:	cbz	w6, 0x1025dcfe4
1025dcfd8:	ldr	x6, [x5]
1025dcfdc:	bl	0x100091de0
1025dcfe0:	stp	x0, x6, [x25]
1025dcfe4:	str	x0, [x5]
1025dcfe8:	ldr	x6, [sp, #0x98]
1025dcfec:	add	x1, x6, #0x1
1025dcff0:	ldr	x2, [sp, #0xa0]
1025dcff4:	cmp	x2, x1
1025dcff8:	b.lo	0x1025dd004
1025dcffc:	ldr	x0, [sp, #0x110]
1025dd000:	b	0x1025dd01c
1025dd004:	ldr	x0, [sp, #0x110]
1025dd008:	orr	x3, xzr, #0x1
1025dd00c:	adrp	x4, 22305 ; 0x107cfe000
1025dd010:	add	x4, x4, #0xd60
1025dd014:	bl	0x10008c680
1025dd018:	ldr	x5, [sp, #0xd8]
1025dd01c:	sub	x6, x1, #0x1
1025dd020:	adrp	x27, 40149 ; 0x10c2b2000
1025dd024:	ldr	w7, [x27, #0x360]
1025dd028:	cbz	w7, 0x1025dd038
1025dd02c:	ldr	x7, [x0, x6, lsl #3]
1025dd030:	bl	0x100091de0
1025dd034:	stp	x5, x7, [x25]
1025dd038:	str	x5, [x0, x6, lsl #3]
1025dd03c:	b	0x1025dce2c
1025dd040:	b.eq	0x1025dd048
1025dd044:	mov	x0, xzr
1025dd048:	b.ne	0x1025dd058
1025dd04c:	ldp	x2, x3, [x0]
1025dd050:	ldr	x4, [x0, #0x10]
1025dd054:	b	0x1025dd064
1025dd058:	mov	x3, xzr
1025dd05c:	mov	x4, xzr
1025dd060:	mov	x2, xzr
1025dd064:	str	x3, [sp, #0x60]
1025dd068:	str	x4, [sp, #0x70]
1025dd06c:	str	x2, [sp, #0xb8]
1025dd070:	ldp	x1, x2, [x1, #0x8]
1025dd074:	str	x1, [sp, #0xe8]
1025dd078:	str	x2, [sp, #0x80]
1025dd07c:	adrp	x0, 26735 ; 0x108e4c000
1025dd080:	add	x0, x0, #0x4c8
1025dd084:	bl	0x100021410
1025dd088:	str	x0, [sp, #0xc8]
1025dd08c:	orr	x0, xzr, #0x38
1025dd090:	adrp	x1, 25413 ; 0x108922000
1025dd094:	add	x1, x1, #0x7d8
1025dd098:	orr	x2, xzr, #0x1
1025dd09c:	bl	0x100022b20
1025dd0a0:	ldr	x1, [sp, #0x60]
1025dd0a4:	ldr	x2, [sp, #0x70]
1025dd0a8:	stp	x1, x2, [x0, #0x8]
1025dd0ac:	adrp	x27, 40149 ; 0x10c2b2000
1025dd0b0:	ldr	w1, [x27, #0x360]
1025dd0b4:	cbnz	w1, 0x1025dd0c8
1025dd0b8:	ldr	x5, [sp, #0xc8]
1025dd0bc:	ldr	x7, [sp, #0xb8]
1025dd0c0:	ldr	x8, [sp, #0xe8]
1025dd0c4:	b	0x1025dd0e4
1025dd0c8:	ldr	x5, [sp, #0xc8]
1025dd0cc:	ldr	x6, [x5, #0x30]
1025dd0d0:	bl	0x100091e00
1025dd0d4:	ldr	x7, [sp, #0xb8]
1025dd0d8:	ldr	x8, [sp, #0xe8]
1025dd0dc:	stp	x7, x8, [x25]
1025dd0e0:	stp	x0, x6, [x25, #0x10]
1025dd0e4:	str	x7, [x0]
1025dd0e8:	ldr	x6, [sp, #0x80]
1025dd0ec:	stp	x8, x6, [x0, #0x28]
1025dd0f0:	str	x0, [x5, #0x30]
1025dd0f4:	ldr	x6, [sp, #0xd0]
1025dd0f8:	ldrsw	x6, [x6, #0xb8]
1025dd0fc:	sub	x6, x6, #0x1
1025dd100:	cmp	x6, #0x3
1025dd104:	b.ls	0x1025dd110
1025dd108:	mov	x0, xzr
1025dd10c:	b	0x1025dd16c
1025dd110:	adrp	x3, 20745 ; 0x1076e6000
1025dd114:	add	x3, x3, #0x6a0
1025dd118:	add	x3, x3, x6, lsl #4
1025dd11c:	ldp	x3, x4, [x3]
1025dd120:	str	x4, [sp, #0x90]
1025dd124:	str	x3, [sp, #0xf8]
1025dd128:	orr	x0, xzr, #0x18
1025dd12c:	adrp	x1, 25059 ; 0x1087c0000
1025dd130:	add	x1, x1, #0x360
1025dd134:	orr	x2, xzr, #0x1
1025dd138:	bl	0x100022040
1025dd13c:	ldr	x3, [sp, #0x90]
1025dd140:	str	x3, [x0, #0x8]
1025dd144:	adrp	x27, 40149 ; 0x10c2b2000
1025dd148:	ldr	w3, [x27, #0x360]
1025dd14c:	cbnz	w3, 0x1025dd158
1025dd150:	ldr	x5, [sp, #0xf8]
1025dd154:	b	0x1025dd164
1025dd158:	bl	0x100091dd0
1025dd15c:	ldr	x5, [sp, #0xf8]
1025dd160:	str	x5, [x25]
1025dd164:	str	x5, [x0]
1025dd168:	ldr	x5, [sp, #0xc8]
1025dd16c:	adrp	x27, 40149 ; 0x10c2b2000
1025dd170:	ldr	w6, [x27, #0x360]
1025dd174:	cbz	w6, 0x1025dd184
1025dd178:	ldr	x6, [x5]
1025dd17c:	bl	0x100091de0
1025dd180:	stp	x0, x6, [x25]
1025dd184:	str	x0, [x5]
1025dd188:	ldr	x6, [sp, #0x98]
1025dd18c:	add	x1, x6, #0x1
1025dd190:	ldr	x2, [sp, #0xa0]
1025dd194:	cmp	x2, x1
1025dd198:	b.lo	0x1025dd1a4
1025dd19c:	ldr	x0, [sp, #0x110]
1025dd1a0:	b	0x1025dd1bc
1025dd1a4:	ldr	x0, [sp, #0x110]
1025dd1a8:	orr	x3, xzr, #0x1
1025dd1ac:	adrp	x4, 22305 ; 0x107cfe000
1025dd1b0:	add	x4, x4, #0xd60
1025dd1b4:	bl	0x10008c680
1025dd1b8:	ldr	x5, [sp, #0xc8]
1025dd1bc:	sub	x6, x1, #0x1
1025dd1c0:	adrp	x27, 40149 ; 0x10c2b2000
1025dd1c4:	ldr	w7, [x27, #0x360]
1025dd1c8:	cbz	w7, 0x1025dd1d8
1025dd1cc:	ldr	x7, [x0, x6, lsl #3]
1025dd1d0:	bl	0x100091de0
1025dd1d4:	stp	x5, x7, [x25]
1025dd1d8:	str	x5, [x0, x6, lsl #3]
1025dd1dc:	b	0x1025dce2c
1025dd1e0:	stp	xzr, xzr, [sp, #0x100]
1025dd1e4:	ldr	x2, [sp, #0xd0]
1025dd1e8:	ldp	x0, x1, [x2, #0x8]
1025dd1ec:	bl	0x100086fc0
1025dd1f0:	adrp	x2, 24095 ; 0x1083fc000
1025dd1f4:	add	x2, x2, #0xdc8
1025dd1f8:	stp	x2, x0, [sp, #0x100]
1025dd1fc:	orr	x0, xzr, #0x1
1025dd200:	adrp	x1, 3700 ; 0x103451000
1025dd204:	add	x1, x1, #0xa47
1025dd208:	orr	x2, xzr, #0x18
1025dd20c:	add	x3, sp, #0x100
1025dd210:	mov	x4, x0
1025dd214:	mov	x5, x0
1025dd218:	bl	0x100965a20
1025dd21c:	cbz	x0, 0x1025dd27c
1025dd220:	str	x0, [sp, #0x68]
1025dd224:	str	x1, [sp, #0xc0]
1025dd228:	orr	x0, xzr, #0x18
1025dd22c:	adrp	x1, 25019 ; 0x108798000
1025dd230:	add	x1, x1, #0x220
1025dd234:	orr	x2, xzr, #0x1
1025dd238:	bl	0x100022040
1025dd23c:	ldr	x3, [sp, #0x68]
1025dd240:	str	x3, [x0]
1025dd244:	adrp	x27, 40149 ; 0x10c2b2000
1025dd248:	ldr	w3, [x27, #0x360]
1025dd24c:	cbnz	w3, 0x1025dd258
1025dd250:	ldr	x5, [sp, #0xc0]
1025dd254:	b	0x1025dd264
1025dd258:	bl	0x100091dd0
1025dd25c:	ldr	x5, [sp, #0xc0]
1025dd260:	str	x5, [x25]
1025dd264:	str	x5, [x0, #0x8]
1025dd268:	orr	x5, xzr, #0x3
1025dd26c:	str	w5, [x0, #0x10]
1025dd270:	mov	x1, x0
1025dd274:	adrp	x0, 26970 ; 0x108f37000
1025dd278:	add	x0, x0, #0xf88
1025dd27c:	mov	x2, xzr
1025dd280:	mov	x3, x0
1025dd284:	mov	x4, x1
1025dd288:	mov	x0, xzr
1025dd28c:	mov	x1, xzr
1025dd290:	ldp	x29, x30, [sp, #-0x8]
1025dd294:	add	sp, sp, #0x120
1025dd298:	ret
1025dd29c:	add	x7, sp, #0x120
1025dd2a0:	mov	x8, sp
1025dd2a4:	sub	x7, x7, x8
1025dd2a8:	mov	x0, x5
1025dd2ac:	sub	x5, x5, x8
1025dd2b0:	cmp	x5, x7
1025dd2b4:	b.hs	0x1025dd2d4
1025dd2b8:	mov	x1, x0
1025dd2bc:	mov	x2, x6
1025dd2c0:	adrp	x0, 22305 ; 0x107cfe000
1025dd2c4:	add	x0, x0, #0xd60
1025dd2c8:	bl	0x100068870
1025dd2cc:	mov	x6, x1
1025dd2d0:	mov	x4, x2
1025dd2d4:	mov	x1, x6
1025dd2d8:	mov	x2, x4
1025dd2dc:	mov	x3, xzr
1025dd2e0:	mov	x4, xzr
1025dd2e4:	ldp	x29, x30, [sp, #-0x8]
1025dd2e8:	add	sp, sp, #0x120
1025dd2ec:	ret
1025dd2f0:	stp	x0, x1, [sp, #0x8]
1025dd2f4:	stp	x2, x3, [sp, #0x18]
1025dd2f8:	mov	x3, x30
1025dd2fc:	bl	0x10008fe50
1025dd300:	ldp	x0, x1, [sp, #0x8]
1025dd304:	ldp	x2, x3, [sp, #0x18]
1025dd308:	b	0x1025dcdf0
1025dd30c:	udf	#0x0

# ====== 0x1025dd310  google3/third_party/jetski/model_api/backends/components/genairequest/genairequest.BuildGenerateContentRequest ======
1025dd310:	ldr	x16, [x28, #0x10]
1025dd314:	sub	x17, sp, #0x500
1025dd318:	cmp	x17, x16
1025dd31c:	b.ls	0x1025df824
1025dd320:	sub	x20, sp, #0x580
1025dd324:	stp	x29, x30, [x20, #-0x8]
1025dd328:	mov	sp, x20
1025dd32c:	sub	x29, sp, #0x8
1025dd330:	str	x0, [sp, #0x588]
1025dd334:	str	x6, [sp, #0x5b8]
1025dd338:	str	x10, [sp, #0x5d8]
1025dd33c:	str	x1, [sp, #0x590]
1025dd340:	str	x3, [sp, #0x5a0]
1025dd344:	str	x2, [sp, #0x598]
1025dd348:	str	x14, [sp, #0x5f8]
1025dd34c:	str	x13, [sp, #0x5f0]
1025dd350:	str	x12, [sp, #0x5e8]
1025dd354:	str	x11, [sp, #0x5e0]
1025dd358:	str	x8, [sp, #0x5c8]
1025dd35c:	str	x7, [sp, #0x5c0]
1025dd360:	str	x4, [sp, #0x5a8]
1025dd364:	orr	x0, xzr, #0x18
1025dd368:	adrp	x1, 25064 ; 0x1087c5000
1025dd36c:	add	x1, x1, #0x190
1025dd370:	orr	x2, xzr, #0x1
1025dd374:	bl	0x100022040
1025dd378:	str	x0, [sp, #0x568]
1025dd37c:	mov	x1, xzr
1025dd380:	b	0x1025dd3a4
1025dd384:	str	x1, [sp, #0x198]
1025dd388:	ldr	x2, [sp, #0x5f0]
1025dd38c:	ldr	x26, [x2, x1, lsl #3]
1025dd390:	ldr	x1, [x26]
1025dd394:	blr	x1
1025dd398:	ldr	x1, [sp, #0x198]
1025dd39c:	add	x1, x1, #0x1
1025dd3a0:	ldr	x0, [sp, #0x568]
1025dd3a4:	ldr	x2, [sp, #0x5f8]
1025dd3a8:	cmp	x2, x1
1025dd3ac:	b.gt	0x1025dd384
1025dd3b0:	add	x0, sp, #0x510
1025dd3b4:	stp	xzr, xzr, [x0]
1025dd3b8:	stp	xzr, xzr, [x0, #0x10]
1025dd3bc:	stp	xzr, xzr, [x0, #0x20]
1025dd3c0:	add	x0, sp, #0x408
1025dd3c4:	orr	x1, xzr, #0x4
1025dd3c8:	stp	xzr, xzr, [x0], #0x10
1025dd3cc:	stp	xzr, xzr, [x0], #0x10
1025dd3d0:	stp	xzr, xzr, [x0], #0x10
1025dd3d4:	stp	xzr, xzr, [x0], #0x10
1025dd3d8:	sub	x1, x1, #0x1
1025dd3dc:	cbnz	x1, 0x1025dd3c8
1025dd3e0:	str	xzr, [x0]
1025dd3e4:	mov	x0, #-0x7f7f7f7f7f7f7f80
1025dd3e8:	str	x0, [sp, #0x408]
1025dd3ec:	add	x0, sp, #0x408
1025dd3f0:	str	x0, [sp, #0x520]
1025dd3f4:	bl	0x10008a8d0
1025dd3f8:	str	x0, [sp, #0x518]
1025dd3fc:	mov	x0, xzr
1025dd400:	mov	x1, xzr
1025dd404:	mov	x2, xzr
1025dd408:	mov	x3, xzr
1025dd40c:	mov	x4, xzr
1025dd410:	mov	x5, xzr
1025dd414:	b	0x1025dd42c
1025dd418:	mov	x5, x0
1025dd41c:	mov	x0, x6
1025dd420:	mov	x7, x1
1025dd424:	mov	x1, x3
1025dd428:	mov	x3, x7
1025dd42c:	str	x2, [sp, #0x368]
1025dd430:	stp	x1, x3, [sp, #0x190]
1025dd434:	ldr	x6, [sp, #0x5a8]
1025dd438:	cmp	x6, x0
1025dd43c:	b.le	0x1025ddd64
1025dd440:	b.ls	0x1025df81c
1025dd444:	str	x0, [sp, #0x140]
1025dd448:	strb	w4, [sp, #0x5f]
1025dd44c:	strb	w5, [sp, #0x5e]
1025dd450:	ldr	x1, [sp, #0x5a0]
1025dd454:	ldr	x0, [x1, x0, lsl #3]
1025dd458:	str	x0, [sp, #0x300]
1025dd45c:	bl	0x100a08a70
1025dd460:	ldr	x1, [sp, #0x300]
1025dd464:	ldrsw	x2, [x1, #0x18]
1025dd468:	cmp	w2, #0x1
1025dd46c:	b.eq	0x1025dd834
1025dd470:	cmp	w2, #0x2
1025dd474:	b.eq	0x1025dd498
1025dd478:	cmp	w2, #0x4
1025dd47c:	b.ne	0x1025ddb9c
1025dd480:	ldr	x0, [sp, #0x140]
1025dd484:	mov	x1, xzr
1025dd488:	mov	x2, xzr
1025dd48c:	mov	x3, xzr
1025dd490:	ldrb	w4, [sp, #0x5e]
1025dd494:	b	0x1025df3d0
1025dd498:	ldp	x0, x1, [x1, #0xa8]
1025dd49c:	bl	0x100132910
1025dd4a0:	str	x1, [sp, #0x188]
1025dd4a4:	ldr	x2, [sp, #0x300]
1025dd4a8:	ldp	x0, x1, [x2, #0xb8]
1025dd4ac:	bl	0x100132910
1025dd4b0:	nop
1025dd4b4:	ldr	x2, [sp, #0x300]
1025dd4b8:	ldr	x3, [x2, #0xe8]
1025dd4bc:	ldp	x4, x5, [x2, #0xd8]
1025dd4c0:	cbnz	x5, 0x1025dd4f8
1025dd4c4:	ldr	x6, [x2, #0xd0]
1025dd4c8:	cbz	x6, 0x1025dd4f8
1025dd4cc:	str	x1, [sp, #0x180]
1025dd4d0:	adrp	x27, 40067 ; 0x10c260000
1025dd4d4:	ldr	x0, [x27, #0x408]
1025dd4d8:	ldp	x1, x2, [x2, #0xc8]
1025dd4dc:	bl	0x10021a620
1025dd4e0:	cbnz	x3, 0x1025ddc7c
1025dd4e4:	mov	x5, x1
1025dd4e8:	mov	x4, x0
1025dd4ec:	mov	x3, x2
1025dd4f0:	ldr	x1, [sp, #0x180]
1025dd4f4:	ldr	x2, [sp, #0x300]
1025dd4f8:	str	x4, [sp, #0x268]
1025dd4fc:	stp	x5, x3, [sp, #0xc8]
1025dd500:	cbnz	x1, 0x1025dd514
1025dd504:	mov	x0, xzr
1025dd508:	mov	x1, xzr
1025dd50c:	mov	x6, xzr
1025dd510:	b	0x1025dd5bc
1025dd514:	ldp	x1, x2, [x2, #0xb8]
1025dd518:	str	x2, [sp, #0xe8]
1025dd51c:	str	x1, [sp, #0x280]
1025dd520:	adrp	x0, 26735 ; 0x108e4c000
1025dd524:	add	x0, x0, #0x4c8
1025dd528:	bl	0x100021410
1025dd52c:	ldr	x1, [sp, #0xe8]
1025dd530:	str	x1, [x0, #0x40]
1025dd534:	adrp	x27, 40149 ; 0x10c2b2000
1025dd538:	ldr	w1, [x27, #0x360]
1025dd53c:	cbnz	w1, 0x1025dd548
1025dd540:	ldr	x5, [sp, #0x280]
1025dd544:	b	0x1025dd554
1025dd548:	bl	0x100091dd0
1025dd54c:	ldr	x5, [sp, #0x280]
1025dd550:	str	x5, [x25]
1025dd554:	str	x0, [sp, #0x238]
1025dd558:	str	x5, [x0, #0x38]
1025dd55c:	orr	x5, xzr, #0x1
1025dd560:	strb	w5, [x0, #0x48]
1025dd564:	mov	x0, xzr
1025dd568:	orr	x1, xzr, #0x1
1025dd56c:	mov	x2, xzr
1025dd570:	mov	x3, x1
1025dd574:	adrp	x4, 22305 ; 0x107cfe000
1025dd578:	add	x4, x4, #0xd60
1025dd57c:	bl	0x10008c680
1025dd580:	adrp	x27, 40149 ; 0x10c2b2000
1025dd584:	ldr	w5, [x27, #0x360]
1025dd588:	cbnz	w5, 0x1025dd594
1025dd58c:	ldr	x4, [sp, #0x238]
1025dd590:	b	0x1025dd5a4
1025dd594:	ldr	x3, [x0]
1025dd598:	bl	0x100091de0
1025dd59c:	ldr	x4, [sp, #0x238]
1025dd5a0:	stp	x4, x3, [x25]
1025dd5a4:	str	x4, [x0]
1025dd5a8:	ldr	x5, [sp, #0xc8]
1025dd5ac:	mov	x1, x0
1025dd5b0:	orr	x6, xzr, #0x1
1025dd5b4:	mov	x0, x2
1025dd5b8:	ldr	x2, [sp, #0x300]
1025dd5bc:	cbnz	x5, 0x1025dd5e0
1025dd5c0:	ldr	x7, [sp, #0x588]
1025dd5c4:	cbz	x7, 0x1025dd5d0
1025dd5c8:	ldr	x8, [x7, #0x28]
1025dd5cc:	b	0x1025dd5d4
1025dd5d0:	mov	x8, xzr
1025dd5d4:	cbz	x8, 0x1025dd6ac
1025dd5d8:	ldrb	w8, [x8, #0x2d]
1025dd5dc:	tbz	w8, #0x0, 0x1025dd6ac
1025dd5e0:	ldr	x8, [sp, #0x188]
1025dd5e4:	cbz	x8, 0x1025dd6ac
1025dd5e8:	str	x0, [sp, #0x110]
1025dd5ec:	str	x6, [sp, #0xf8]
1025dd5f0:	str	x1, [sp, #0x290]
1025dd5f4:	ldp	x1, x2, [x2, #0xa8]
1025dd5f8:	str	x2, [sp, #0xe0]
1025dd5fc:	str	x1, [sp, #0x278]
1025dd600:	adrp	x0, 26735 ; 0x108e4c000
1025dd604:	add	x0, x0, #0x4c8
1025dd608:	bl	0x100021410
1025dd60c:	ldr	x1, [sp, #0xe0]
1025dd610:	str	x1, [x0, #0x40]
1025dd614:	adrp	x27, 40149 ; 0x10c2b2000
1025dd618:	ldr	w1, [x27, #0x360]
1025dd61c:	cbnz	w1, 0x1025dd628
1025dd620:	ldr	x5, [sp, #0x278]
1025dd624:	b	0x1025dd634
1025dd628:	bl	0x100091dd0
1025dd62c:	ldr	x5, [sp, #0x278]
1025dd630:	str	x5, [x25]
1025dd634:	str	x5, [x0, #0x38]
1025dd638:	orr	x5, xzr, #0x1
1025dd63c:	strb	w5, [x0, #0x48]
1025dd640:	ldr	x5, [sp, #0xf8]
1025dd644:	add	x1, x5, #0x1
1025dd648:	ldr	x2, [sp, #0x110]
1025dd64c:	cmp	x2, x1
1025dd650:	b.lo	0x1025dd65c
1025dd654:	ldr	x3, [sp, #0x290]
1025dd658:	b	0x1025dd67c
1025dd65c:	str	x0, [sp, #0x230]
1025dd660:	ldr	x0, [sp, #0x290]
1025dd664:	orr	x3, xzr, #0x1
1025dd668:	adrp	x4, 22305 ; 0x107cfe000
1025dd66c:	add	x4, x4, #0xd60
1025dd670:	bl	0x10008c680
1025dd674:	mov	x3, x0
1025dd678:	ldr	x0, [sp, #0x230]
1025dd67c:	sub	x4, x1, #0x1
1025dd680:	adrp	x27, 40149 ; 0x10c2b2000
1025dd684:	ldr	w5, [x27, #0x360]
1025dd688:	cbz	w5, 0x1025dd698
1025dd68c:	ldr	x5, [x3, x4, lsl #3]
1025dd690:	bl	0x100091de0
1025dd694:	stp	x0, x5, [x25]
1025dd698:	str	x0, [x3, x4, lsl #3]
1025dd69c:	mov	x0, x2
1025dd6a0:	mov	x6, x1
1025dd6a4:	ldr	x2, [sp, #0x300]
1025dd6a8:	mov	x1, x3
1025dd6ac:	stp	x6, x0, [sp, #0x180]
1025dd6b0:	str	x1, [sp, #0x360]
1025dd6b4:	ldp	x0, x1, [x2, #0x20]
1025dd6b8:	bl	0x100132910
1025dd6bc:	cbnz	x1, 0x1025dd6cc
1025dd6c0:	ldp	x1, x2, [sp, #0x180]
1025dd6c4:	ldr	x3, [sp, #0x360]
1025dd6c8:	b	0x1025dd770
1025dd6cc:	ldr	x1, [sp, #0x300]
1025dd6d0:	ldp	x1, x2, [x1, #0x20]
1025dd6d4:	str	x2, [sp, #0xd8]
1025dd6d8:	str	x1, [sp, #0x270]
1025dd6dc:	adrp	x0, 26735 ; 0x108e4c000
1025dd6e0:	add	x0, x0, #0x4c8
1025dd6e4:	bl	0x100021410
1025dd6e8:	ldr	x1, [sp, #0xd8]
1025dd6ec:	str	x1, [x0, #0x40]
1025dd6f0:	adrp	x27, 40149 ; 0x10c2b2000
1025dd6f4:	ldr	w1, [x27, #0x360]
1025dd6f8:	cbnz	w1, 0x1025dd704
1025dd6fc:	ldr	x5, [sp, #0x270]
1025dd700:	b	0x1025dd710
1025dd704:	bl	0x100091dd0
1025dd708:	ldr	x5, [sp, #0x270]
1025dd70c:	str	x5, [x25]
1025dd710:	str	x5, [x0, #0x38]
1025dd714:	ldr	x5, [sp, #0x180]
1025dd718:	add	x1, x5, #0x1
1025dd71c:	ldr	x2, [sp, #0x188]
1025dd720:	cmp	x2, x1
1025dd724:	b.lo	0x1025dd730
1025dd728:	ldr	x3, [sp, #0x360]
1025dd72c:	b	0x1025dd750
1025dd730:	str	x0, [sp, #0x228]
1025dd734:	ldr	x0, [sp, #0x360]
1025dd738:	orr	x3, xzr, #0x1
1025dd73c:	adrp	x4, 22305 ; 0x107cfe000
1025dd740:	add	x4, x4, #0xd60
1025dd744:	bl	0x10008c680
1025dd748:	mov	x3, x0
1025dd74c:	ldr	x0, [sp, #0x228]
1025dd750:	sub	x4, x1, #0x1
1025dd754:	adrp	x27, 40149 ; 0x10c2b2000
1025dd758:	ldr	w5, [x27, #0x360]
1025dd75c:	cbz	w5, 0x1025dd76c
1025dd760:	ldr	x5, [x3, x4, lsl #3]
1025dd764:	bl	0x100091de0
1025dd768:	stp	x0, x5, [x25]
1025dd76c:	str	x0, [x3, x4, lsl #3]
1025dd770:	stp	x1, x2, [sp, #0x180]
1025dd774:	str	x3, [sp, #0x360]
1025dd778:	ldr	x4, [sp, #0x300]
1025dd77c:	ldp	x1, x2, [x4, #0x90]
1025dd780:	ldr	x3, [x4, #0xa0]
1025dd784:	ldr	x0, [sp, #0x588]
1025dd788:	bl	0x1025dcdf0
1025dd78c:	cbnz	x3, 0x1025ddd1c
1025dd790:	ldr	x5, [sp, #0x180]
1025dd794:	add	x6, x5, x1
1025dd798:	ldr	x2, [sp, #0x188]
1025dd79c:	cmp	x2, x6
1025dd7a0:	b.lo	0x1025dd7ac
1025dd7a4:	ldr	x3, [sp, #0x360]
1025dd7a8:	b	0x1025dd7e0
1025dd7ac:	str	x1, [sp, #0x130]
1025dd7b0:	str	x0, [sp, #0x2c8]
1025dd7b4:	ldr	x0, [sp, #0x360]
1025dd7b8:	mov	x3, x1
1025dd7bc:	adrp	x4, 22305 ; 0x107cfe000
1025dd7c0:	add	x4, x4, #0xd60
1025dd7c4:	mov	x1, x6
1025dd7c8:	bl	0x10008c680
1025dd7cc:	ldr	x5, [sp, #0x180]
1025dd7d0:	mov	x6, x1
1025dd7d4:	mov	x3, x0
1025dd7d8:	ldr	x0, [sp, #0x2c8]
1025dd7dc:	ldr	x1, [sp, #0x130]
1025dd7e0:	stp	x6, x2, [sp, #0x180]
1025dd7e4:	str	x3, [sp, #0x360]
1025dd7e8:	sub	x6, x6, x5
1025dd7ec:	sub	x7, x5, x2
1025dd7f0:	and	x5, x5, x7, asr #63
1025dd7f4:	add	x5, x3, x5, lsl #3
1025dd7f8:	mov	x2, x6
1025dd7fc:	mov	x3, x0
1025dd800:	mov	x4, x1
1025dd804:	adrp	x0, 22305 ; 0x107cfe000
1025dd808:	add	x0, x0, #0xd60
1025dd80c:	mov	x1, x5
1025dd810:	bl	0x100087cb0
1025dd814:	ldr	x5, [sp, #0x300]
1025dd818:	ldp	x6, x7, [x5, #0x40]
1025dd81c:	str	x7, [sp, #0x178]
1025dd820:	str	x6, [sp, #0x358]
1025dd824:	mov	x0, xzr
1025dd828:	ldr	x1, [sp, #0x360]
1025dd82c:	ldp	x2, x3, [sp, #0x180]
1025dd830:	b	0x1025decf4
1025dd834:	ldp	x4, x5, [x1, #0x20]
1025dd838:	cbnz	x5, 0x1025dd84c
1025dd83c:	mov	x0, xzr
1025dd840:	mov	x2, xzr
1025dd844:	mov	x3, xzr
1025dd848:	b	0x1025dd8e4
1025dd84c:	str	x4, [sp, #0x350]
1025dd850:	str	x5, [sp, #0x188]
1025dd854:	nop
1025dd858:	adrp	x0, 26735 ; 0x108e4c000
1025dd85c:	add	x0, x0, #0x4c8
1025dd860:	bl	0x100021410
1025dd864:	ldr	x1, [sp, #0x188]
1025dd868:	str	x1, [x0, #0x40]
1025dd86c:	adrp	x27, 40149 ; 0x10c2b2000
1025dd870:	ldr	w1, [x27, #0x360]
1025dd874:	cbnz	w1, 0x1025dd880
1025dd878:	ldr	x5, [sp, #0x350]
1025dd87c:	b	0x1025dd88c
1025dd880:	bl	0x100091dd0
1025dd884:	ldr	x5, [sp, #0x350]
1025dd888:	str	x5, [x25]
1025dd88c:	str	x0, [sp, #0x248]
1025dd890:	str	x5, [x0, #0x38]
1025dd894:	mov	x0, xzr
1025dd898:	orr	x1, xzr, #0x1
1025dd89c:	mov	x2, xzr
1025dd8a0:	mov	x3, x1
1025dd8a4:	adrp	x4, 22305 ; 0x107cfe000
1025dd8a8:	add	x4, x4, #0xd60
1025dd8ac:	bl	0x10008c680
1025dd8b0:	adrp	x27, 40149 ; 0x10c2b2000
1025dd8b4:	ldr	w5, [x27, #0x360]
1025dd8b8:	cbnz	w5, 0x1025dd8c4
1025dd8bc:	ldr	x5, [sp, #0x248]
1025dd8c0:	b	0x1025dd8d4
1025dd8c4:	ldr	x4, [x0]
1025dd8c8:	bl	0x100091de0
1025dd8cc:	ldr	x5, [sp, #0x248]
1025dd8d0:	stp	x5, x4, [x25]
1025dd8d4:	str	x5, [x0]
1025dd8d8:	ldr	x1, [sp, #0x300]
1025dd8dc:	mov	x3, x0
1025dd8e0:	orr	x0, xzr, #0x1
1025dd8e4:	str	x0, [sp, #0x100]
1025dd8e8:	str	x3, [sp, #0x298]
1025dd8ec:	str	x2, [sp, #0x118]
1025dd8f0:	ldp	x4, x2, [x1, #0x90]
1025dd8f4:	ldr	x3, [x1, #0xa0]
1025dd8f8:	ldr	x0, [sp, #0x588]
1025dd8fc:	mov	x1, x4
1025dd900:	bl	0x1025dcdf0
1025dd904:	cbnz	x3, 0x1025ddd40
1025dd908:	ldr	x5, [sp, #0x100]
1025dd90c:	add	x6, x5, x1
1025dd910:	ldr	x2, [sp, #0x118]
1025dd914:	cmp	x2, x6
1025dd918:	b.lo	0x1025dd924
1025dd91c:	ldr	x3, [sp, #0x298]
1025dd920:	b	0x1025dd958
1025dd924:	str	x1, [sp, #0x138]
1025dd928:	str	x0, [sp, #0x2d0]
1025dd92c:	ldr	x0, [sp, #0x298]
1025dd930:	mov	x3, x1
1025dd934:	adrp	x4, 22305 ; 0x107cfe000
1025dd938:	add	x4, x4, #0xd60
1025dd93c:	mov	x1, x6
1025dd940:	bl	0x10008c680
1025dd944:	ldr	x5, [sp, #0x100]
1025dd948:	mov	x3, x0
1025dd94c:	mov	x6, x1
1025dd950:	ldr	x0, [sp, #0x2d0]
1025dd954:	ldr	x1, [sp, #0x138]
1025dd958:	str	x2, [sp, #0x118]
1025dd95c:	str	x6, [sp, #0x100]
1025dd960:	str	x3, [sp, #0x298]
1025dd964:	sub	x6, x6, x5
1025dd968:	sub	x7, x5, x2
1025dd96c:	and	x5, x5, x7, asr #63
1025dd970:	add	x5, x3, x5, lsl #3
1025dd974:	mov	x2, x6
1025dd978:	mov	x3, x0
1025dd97c:	mov	x4, x1
1025dd980:	adrp	x0, 22305 ; 0x107cfe000
1025dd984:	add	x0, x0, #0xd60
1025dd988:	mov	x1, x5
1025dd98c:	bl	0x100087cb0
1025dd990:	ldr	x0, [sp, #0x298]
1025dd994:	cbnz	x0, 0x1025dd9a8
1025dd998:	ldp	x3, x1, [sp, #0x190]
1025dd99c:	ldrb	w4, [sp, #0x5f]
1025dd9a0:	ldr	x2, [sp, #0x368]
1025dd9a4:	b	0x1025ddb8c
1025dd9a8:	ldr	x3, [sp, #0x300]
1025dd9ac:	ldr	x4, [x3, #0x148]
1025dd9b0:	cbz	x4, 0x1025dda70
1025dd9b4:	ldr	x1, [sp, #0x100]
1025dd9b8:	cbz	x1, 0x1025dda74
1025dd9bc:	ldr	x4, [x0]
1025dd9c0:	ldr	x4, [x4, #0x80]
1025dd9c4:	cbnz	x4, 0x1025dd9f8
1025dd9c8:	bl	0x1000876c0
1025dd9cc:	ldr	x1, [sp, #0x298]
1025dd9d0:	ldr	x2, [x1]
1025dd9d4:	ldrsb	x27, [x2]
1025dd9d8:	adrp	x27, 40149 ; 0x10c2b2000
1025dd9dc:	ldr	w3, [x27, #0x360]
1025dd9e0:	cbz	w3, 0x1025dd9f0
1025dd9e4:	ldr	x3, [x2, #0x80]
1025dd9e8:	bl	0x100091de0
1025dd9ec:	stp	x0, x3, [x25]
1025dd9f0:	str	x0, [x2, #0x80]
1025dd9f4:	ldr	x3, [sp, #0x300]
1025dd9f8:	ldp	x0, x1, [x3, #0x140]
1025dd9fc:	ldr	x2, [x3, #0x150]
1025dda00:	bl	0x100087060
1025dda04:	str	x0, [sp, #0x348]
1025dda08:	ldr	x3, [sp, #0x298]
1025dda0c:	ldr	x3, [x3]
1025dda10:	ldr	x1, [x3, #0x80]
1025dda14:	adrp	x0, 23429 ; 0x108162000
1025dda18:	add	x0, x0, #0xe40
1025dda1c:	adrp	x2, 3502 ; 0x10338b000
1025dda20:	add	x2, x2, #0x8da
1025dda24:	mov	x3, #0xd
1025dda28:	bl	0x10000ad40
1025dda2c:	adrp	x3, 22995 ; 0x107fb0000
1025dda30:	add	x3, x3, #0x428
1025dda34:	str	x3, [x0]
1025dda38:	adrp	x27, 40149 ; 0x10c2b2000
1025dda3c:	ldr	w3, [x27, #0x360]
1025dda40:	cbnz	w3, 0x1025dda4c
1025dda44:	ldr	x4, [sp, #0x348]
1025dda48:	b	0x1025dda5c
1025dda4c:	ldr	x3, [x0, #0x8]
1025dda50:	bl	0x100091de0
1025dda54:	ldr	x4, [sp, #0x348]
1025dda58:	stp	x4, x3, [x25]
1025dda5c:	str	x4, [x0, #0x8]
1025dda60:	ldr	x0, [sp, #0x298]
1025dda64:	ldr	x1, [sp, #0x100]
1025dda68:	ldr	x3, [sp, #0x300]
1025dda6c:	b	0x1025dda74
1025dda70:	ldr	x1, [sp, #0x100]
1025dda74:	ldp	x3, x4, [x3, #0x130]
1025dda78:	nop
1025dda7c:	nop
1025dda80:	ldr	x5, [sp, #0x568]
1025dda84:	ldrb	w6, [x5]
1025dda88:	tbz	w6, #0x0, 0x1025ddaa0
1025dda8c:	cbz	x4, 0x1025ddaa0
1025dda90:	str	x4, [sp, #0x78]
1025dda94:	str	x3, [sp, #0x1b8]
1025dda98:	mov	x2, xzr
1025dda9c:	b	0x1025dec1c
1025ddaa0:	mov	x0, #0x28
1025ddaa4:	adrp	x1, 25057 ; 0x1087be000
1025ddaa8:	add	x1, x1, #0xfb0
1025ddaac:	orr	x2, xzr, #0x1
1025ddab0:	bl	0x100022750
1025ddab4:	ldr	x3, [sp, #0x100]
1025ddab8:	ldr	x4, [sp, #0x118]
1025ddabc:	stp	x3, x4, [x0, #0x8]
1025ddac0:	adrp	x27, 40149 ; 0x10c2b2000
1025ddac4:	ldr	w3, [x27, #0x360]
1025ddac8:	cbnz	w3, 0x1025ddad4
1025ddacc:	ldr	x5, [sp, #0x298]
1025ddad0:	b	0x1025ddae0
1025ddad4:	bl	0x100091dd0
1025ddad8:	ldr	x5, [sp, #0x298]
1025ddadc:	str	x5, [x25]
1025ddae0:	str	x5, [x0]
1025ddae4:	ldr	x5, [sp, #0x198]
1025ddae8:	add	x1, x5, #0x1
1025ddaec:	adrp	x6, 3316 ; 0x1032d1000
1025ddaf0:	add	x6, x6, #0xe77
1025ddaf4:	orr	x7, xzr, #0x4
1025ddaf8:	stp	x6, x7, [x0, #0x18]
1025ddafc:	ldr	x2, [sp, #0x190]
1025ddb00:	cmp	x2, x1
1025ddb04:	b.lo	0x1025ddb18
1025ddb08:	ldr	x2, [sp, #0x368]
1025ddb0c:	ldr	x3, [sp, #0x190]
1025ddb10:	ldrb	w4, [sp, #0x5f]
1025ddb14:	b	0x1025ddb6c
1025ddb18:	str	x0, [sp, #0x240]
1025ddb1c:	cmp	x1, #0x4
1025ddb20:	b.gt	0x1025ddb48
1025ddb24:	ldrb	w3, [sp, #0x5f]
1025ddb28:	tbnz	w3, #0x0, 0x1025ddb48
1025ddb2c:	cbnz	x5, 0x1025ddb48
1025ddb30:	add	x2, sp, #0x390
1025ddb34:	stp	xzr, xzr, [x2]
1025ddb38:	stp	xzr, xzr, [x2, #0x10]
1025ddb3c:	orr	x3, xzr, #0x4
1025ddb40:	orr	x4, xzr, #0x1
1025ddb44:	b	0x1025ddb6c
1025ddb48:	ldr	x0, [sp, #0x368]
1025ddb4c:	orr	x3, xzr, #0x1
1025ddb50:	adrp	x4, 22301 ; 0x107cfa000
1025ddb54:	add	x4, x4, #0xef8
1025ddb58:	bl	0x10008c680
1025ddb5c:	mov	x3, x2
1025ddb60:	ldrb	w4, [sp, #0x5f]
1025ddb64:	mov	x2, x0
1025ddb68:	ldr	x0, [sp, #0x240]
1025ddb6c:	sub	x5, x1, #0x1
1025ddb70:	adrp	x27, 40149 ; 0x10c2b2000
1025ddb74:	ldr	w6, [x27, #0x360]
1025ddb78:	cbz	w6, 0x1025ddb88
1025ddb7c:	ldr	x6, [x2, x5, lsl #3]
1025ddb80:	bl	0x100091de0
1025ddb84:	stp	x0, x6, [x25]
1025ddb88:	str	x0, [x2, x5, lsl #3]
1025ddb8c:	ldr	x6, [sp, #0x140]
1025ddb90:	add	x6, x6, #0x1
1025ddb94:	ldrb	w0, [sp, #0x5e]
1025ddb98:	b	0x1025dd418
1025ddb9c:	add	x2, sp, #0x3d0
1025ddba0:	stp	xzr, xzr, [x2]
1025ddba4:	stp	xzr, xzr, [x2, #0x10]
1025ddba8:	ldrsw	x0, [x1, #0x18]
1025ddbac:	bl	0x10001dac0
1025ddbb0:	adrp	x1, 25024 ; 0x10879d000
1025ddbb4:	add	x1, x1, #0x5f0
1025ddbb8:	add	x27, sp, #0x3d0
1025ddbbc:	stp	x1, x0, [x27]
1025ddbc0:	ldr	x0, [sp, #0x140]
1025ddbc4:	bl	0x100086f50
1025ddbc8:	adrp	x1, 24096 ; 0x1083fd000
1025ddbcc:	add	x1, x1, #0x8
1025ddbd0:	add	x27, sp, #0x3e0
1025ddbd4:	stp	x1, x0, [x27]
1025ddbd8:	orr	x0, xzr, #0x1
1025ddbdc:	adrp	x1, 3867 ; 0x1034f8000
1025ddbe0:	add	x1, x1, #0xda6
1025ddbe4:	mov	x2, #0x2c
1025ddbe8:	add	x3, sp, #0x3d0
1025ddbec:	orr	x4, xzr, #0x2
1025ddbf0:	mov	x5, x4
1025ddbf4:	bl	0x100965a20
1025ddbf8:	cbz	x0, 0x1025ddc58
1025ddbfc:	str	x1, [sp, #0x1e0]
1025ddc00:	str	x0, [sp, #0xa0]
1025ddc04:	orr	x0, xzr, #0x18
1025ddc08:	adrp	x1, 25019 ; 0x108798000
1025ddc0c:	add	x1, x1, #0x220
1025ddc10:	orr	x2, xzr, #0x1
1025ddc14:	bl	0x100022040
1025ddc18:	ldr	x3, [sp, #0xa0]
1025ddc1c:	str	x3, [x0]
1025ddc20:	adrp	x27, 40149 ; 0x10c2b2000
1025ddc24:	ldr	w3, [x27, #0x360]
1025ddc28:	cbnz	w3, 0x1025ddc34
1025ddc2c:	ldr	x6, [sp, #0x1e0]
1025ddc30:	b	0x1025ddc40
1025ddc34:	bl	0x100091dd0
1025ddc38:	ldr	x6, [sp, #0x1e0]
1025ddc3c:	str	x6, [x25]
1025ddc40:	str	x6, [x0, #0x8]
1025ddc44:	orr	x6, xzr, #0x3
1025ddc48:	str	w6, [x0, #0x10]
1025ddc4c:	mov	x1, x0
1025ddc50:	adrp	x0, 26970 ; 0x108f37000
1025ddc54:	add	x0, x0, #0xf88
1025ddc58:	mov	x2, xzr
1025ddc5c:	mov	x3, xzr
1025ddc60:	mov	x4, x0
1025ddc64:	mov	x5, x1
1025ddc68:	mov	x0, xzr
1025ddc6c:	mov	x1, xzr
1025ddc70:	ldp	x29, x30, [sp, #-0x8]
1025ddc74:	add	sp, sp, #0x580
1025ddc78:	ret
1025ddc7c:	orr	x0, xzr, #0x1
1025ddc80:	mov	x1, x3
1025ddc84:	mov	x2, x4
1025ddc88:	adrp	x3, 3802 ; 0x1034b7000
1025ddc8c:	add	x3, x3, #0x2d4
1025ddc90:	mov	x4, #0x22
1025ddc94:	bl	0x100965df0
1025ddc98:	cbz	x0, 0x1025ddcf8
1025ddc9c:	str	x1, [sp, #0x1f8]
1025ddca0:	str	x0, [sp, #0xb8]
1025ddca4:	orr	x0, xzr, #0x18
1025ddca8:	adrp	x1, 25019 ; 0x108798000
1025ddcac:	add	x1, x1, #0x220
1025ddcb0:	orr	x2, xzr, #0x1
1025ddcb4:	bl	0x100022040
1025ddcb8:	ldr	x3, [sp, #0xb8]
1025ddcbc:	str	x3, [x0]
1025ddcc0:	adrp	x27, 40149 ; 0x10c2b2000
1025ddcc4:	ldr	w3, [x27, #0x360]
1025ddcc8:	cbnz	w3, 0x1025ddcd4
1025ddccc:	ldr	x6, [sp, #0x1f8]
1025ddcd0:	b	0x1025ddce0
1025ddcd4:	bl	0x100091dd0
1025ddcd8:	ldr	x6, [sp, #0x1f8]
1025ddcdc:	str	x6, [x25]
1025ddce0:	str	x6, [x0, #0x8]
1025ddce4:	orr	x6, xzr, #0x3
1025ddce8:	str	w6, [x0, #0x10]
1025ddcec:	mov	x1, x0
1025ddcf0:	adrp	x0, 26970 ; 0x108f37000
1025ddcf4:	add	x0, x0, #0xf88
1025ddcf8:	mov	x2, xzr
1025ddcfc:	mov	x3, xzr
1025ddd00:	mov	x4, x0
1025ddd04:	mov	x5, x1
1025ddd08:	mov	x0, xzr
1025ddd0c:	mov	x1, xzr
1025ddd10:	ldp	x29, x30, [sp, #-0x8]
1025ddd14:	add	sp, sp, #0x580
1025ddd18:	ret
1025ddd1c:	mov	x0, xzr
1025ddd20:	mov	x1, xzr
1025ddd24:	mov	x2, xzr
1025ddd28:	mov	x5, x4
1025ddd2c:	mov	x4, x3
1025ddd30:	mov	x3, xzr
1025ddd34:	ldp	x29, x30, [sp, #-0x8]
1025ddd38:	add	sp, sp, #0x580
1025ddd3c:	ret
1025ddd40:	mov	x0, xzr
1025ddd44:	mov	x1, xzr
1025ddd48:	mov	x2, xzr
1025ddd4c:	mov	x5, x4
1025ddd50:	mov	x4, x3
1025ddd54:	mov	x3, xzr
1025ddd58:	ldp	x29, x30, [sp, #-0x8]
1025ddd5c:	add	sp, sp, #0x580
1025ddd60:	ret
1025ddd64:	ldr	x0, [sp, #0x5b8]
1025ddd68:	cbz	x0, 0x1025ddd74
1025ddd6c:	ldr	x4, [x0, #0x8]
1025ddd70:	b	0x1025ddd78
1025ddd74:	mov	x4, xzr
1025ddd78:	str	x4, [sp, #0xc0]
1025ddd7c:	bl	0x1000876c0
1025ddd80:	str	x0, [sp, #0x340]
1025ddd84:	ldr	x0, [sp, #0x5e0]
1025ddd88:	ldr	x1, [sp, #0x5e8]
1025ddd8c:	bl	0x1025db150
1025ddd90:	bl	0x100086fc0
1025ddd94:	str	x0, [sp, #0x348]
1025ddd98:	adrp	x0, 23429 ; 0x108162000
1025ddd9c:	add	x0, x0, #0xe40
1025ddda0:	ldr	x1, [sp, #0x340]
1025ddda4:	adrp	x2, 3402 ; 0x103327000
1025ddda8:	add	x2, x2, #0xf98
1025dddac:	mov	x3, #0x9
1025dddb0:	bl	0x10000ad40
1025dddb4:	adrp	x1, 24095 ; 0x1083fc000
1025dddb8:	add	x1, x1, #0xdc8
1025dddbc:	str	x1, [x0]
1025dddc0:	adrp	x27, 40149 ; 0x10c2b2000
1025dddc4:	ldr	w1, [x27, #0x360]
1025dddc8:	cbnz	w1, 0x1025dddd4
1025dddcc:	ldr	x2, [sp, #0x348]
1025dddd0:	b	0x1025ddde4
1025dddd4:	ldr	x1, [x0, #0x8]
1025dddd8:	bl	0x100091de0
1025ddddc:	ldr	x2, [sp, #0x348]
1025ddde0:	stp	x2, x1, [x25]
1025ddde4:	str	x2, [x0, #0x8]
1025ddde8:	adrp	x0, 26917 ; 0x108f02000
1025dddec:	add	x0, x0, #0x4b0
1025dddf0:	bl	0x100021410
1025dddf4:	str	x0, [sp, #0x2d8]
1025dddf8:	ldr	x1, [sp, #0xc0]
1025dddfc:	str	w1, [x0, #0x2c]
1025dde00:	adrp	x0, 26431 ; 0x108d1c000
1025dde04:	add	x0, x0, #0x3a8
1025dde08:	bl	0x100021410
1025dde0c:	adrp	x27, 40149 ; 0x10c2b2000
1025dde10:	ldr	w1, [x27, #0x360]
1025dde14:	cbnz	w1, 0x1025dde24
1025dde18:	ldr	x6, [sp, #0x2d8]
1025dde1c:	ldr	x8, [sp, #0x340]
1025dde20:	b	0x1025dde3c
1025dde24:	ldr	x6, [sp, #0x2d8]
1025dde28:	ldr	x7, [x6]
1025dde2c:	bl	0x100091df0
1025dde30:	ldr	x8, [sp, #0x340]
1025dde34:	stp	x8, x0, [x25]
1025dde38:	str	x7, [x25, #0x10]
1025dde3c:	str	x8, [x0, #0x40]
1025dde40:	str	x0, [x6]
1025dde44:	ldr	x7, [sp, #0x568]
1025dde48:	ldrb	w8, [x7]
1025dde4c:	tbz	w8, #0x0, 0x1025dded8
1025dde50:	ldr	x8, [x7, #0x10]
1025dde54:	cbz	x8, 0x1025dded8
1025dde58:	bl	0x1000876c0
1025dde5c:	str	x0, [sp, #0x338]
1025dde60:	ldr	x1, [sp, #0x568]
1025dde64:	ldp	x1, x2, [x1, #0x8]
1025dde68:	str	x2, [sp, #0x188]
1025dde6c:	str	x1, [sp, #0x350]
1025dde70:	mov	x1, x0
1025dde74:	adrp	x2, 3542 ; 0x1033b3000
1025dde78:	add	x2, x2, #0xf3d
1025dde7c:	orr	x3, xzr, #0xf
1025dde80:	adrp	x0, 23433 ; 0x108166000
1025dde84:	add	x0, x0, #0xad0
1025dde88:	bl	0x10000ad40
1025dde8c:	ldr	x1, [sp, #0x188]
1025dde90:	str	x1, [x0, #0x8]
1025dde94:	adrp	x27, 40149 ; 0x10c2b2000
1025dde98:	ldr	w1, [x27, #0x360]
1025dde9c:	cbnz	w1, 0x1025ddeb0
1025ddea0:	ldr	x6, [sp, #0x2d8]
1025ddea4:	ldr	x8, [sp, #0x338]
1025ddea8:	ldr	x9, [sp, #0x350]
1025ddeac:	b	0x1025dded0
1025ddeb0:	ldr	x6, [sp, #0x2d8]
1025ddeb4:	ldr	x7, [x6, #0xe0]
1025ddeb8:	ldr	x8, [x0]
1025ddebc:	bl	0x100091e00
1025ddec0:	ldr	x9, [sp, #0x350]
1025ddec4:	stp	x9, x8, [x25]
1025ddec8:	ldr	x8, [sp, #0x338]
1025ddecc:	stp	x8, x7, [x25, #0x10]
1025dded0:	str	x9, [x0]
1025dded4:	str	x8, [x6, #0xe0]
1025dded8:	ldr	x0, [sp, #0x5b8]
1025ddedc:	cbz	x0, 0x1025ddf78
1025ddee0:	ldrb	w7, [x0, #0x11]
1025ddee4:	tbz	w7, #0x0, 0x1025ddf78
1025ddee8:	orr	x0, xzr, #0x8
1025ddeec:	adrp	x1, 24196 ; 0x108461000
1025ddef0:	add	x1, x1, #0x68
1025ddef4:	orr	x2, xzr, #0x1
1025ddef8:	bl	0x100021ac0
1025ddefc:	str	x0, [sp, #0x330]
1025ddf00:	orr	x0, xzr, #0x30
1025ddf04:	adrp	x1, 25415 ; 0x108924000
1025ddf08:	add	x1, x1, #0xe90
1025ddf0c:	orr	x2, xzr, #0x1
1025ddf10:	bl	0x100022750
1025ddf14:	adrp	x3, 3778 ; 0x10349f000
1025ddf18:	add	x3, x3, #0x262
1025ddf1c:	orr	x4, xzr, #0x1f
1025ddf20:	stp	x3, x4, [x0]
1025ddf24:	adrp	x3, 3427 ; 0x103340000
1025ddf28:	add	x3, x3, #0x394
1025ddf2c:	mov	x4, #0xa
1025ddf30:	stp	x3, x4, [x0, #0x20]
1025ddf34:	adrp	x27, 40149 ; 0x10c2b2000
1025ddf38:	ldr	w3, [x27, #0x360]
1025ddf3c:	cbnz	w3, 0x1025ddf4c
1025ddf40:	ldr	x6, [sp, #0x2d8]
1025ddf44:	ldr	x8, [sp, #0x330]
1025ddf48:	b	0x1025ddf68
1025ddf4c:	ldr	x6, [sp, #0x2d8]
1025ddf50:	ldr	x7, [x6, #0xa8]
1025ddf54:	ldr	x8, [sp, #0x330]
1025ddf58:	ldr	x9, [x8]
1025ddf5c:	bl	0x100091e00
1025ddf60:	stp	x0, x9, [x25]
1025ddf64:	stp	x8, x7, [x25, #0x10]
1025ddf68:	str	x0, [x8]
1025ddf6c:	orr	x5, xzr, #0x1
1025ddf70:	str	x5, [x6, #0xb8]
1025ddf74:	stp	x8, x5, [x6, #0xa8]
1025ddf78:	ldr	x1, [sp, #0x598]
1025ddf7c:	cbz	x1, 0x1025de054
1025ddf80:	nop
1025ddf84:	adrp	x0, 26735 ; 0x108e4c000
1025ddf88:	add	x0, x0, #0x4c8
1025ddf8c:	bl	0x100021410
1025ddf90:	ldr	x1, [sp, #0x598]
1025ddf94:	str	x1, [x0, #0x40]
1025ddf98:	adrp	x27, 40149 ; 0x10c2b2000
1025ddf9c:	ldr	w1, [x27, #0x360]
1025ddfa0:	cbnz	w1, 0x1025ddfac
1025ddfa4:	ldr	x3, [sp, #0x590]
1025ddfa8:	b	0x1025ddfb8
1025ddfac:	bl	0x100091dd0
1025ddfb0:	ldr	x3, [sp, #0x590]
1025ddfb4:	str	x3, [x25]
1025ddfb8:	str	x0, [sp, #0x200]
1025ddfbc:	str	x3, [x0, #0x38]
1025ddfc0:	mov	x0, #0x28
1025ddfc4:	adrp	x1, 25057 ; 0x1087be000
1025ddfc8:	add	x1, x1, #0xfb0
1025ddfcc:	orr	x2, xzr, #0x1
1025ddfd0:	bl	0x100022750
1025ddfd4:	str	x0, [sp, #0x208]
1025ddfd8:	orr	x0, xzr, #0x8
1025ddfdc:	adrp	x1, 24182 ; 0x108453000
1025ddfe0:	add	x1, x1, #0x7d8
1025ddfe4:	orr	x2, xzr, #0x1
1025ddfe8:	bl	0x100021ac0
1025ddfec:	adrp	x27, 40149 ; 0x10c2b2000
1025ddff0:	ldr	w3, [x27, #0x360]
1025ddff4:	cbnz	w3, 0x1025de008
1025ddff8:	ldr	x6, [sp, #0x2d8]
1025ddffc:	ldr	x8, [sp, #0x208]
1025de000:	ldr	x11, [sp, #0x200]
1025de004:	b	0x1025de030
1025de008:	ldr	x6, [sp, #0x2d8]
1025de00c:	ldr	x7, [x6, #0x8]
1025de010:	ldr	x8, [sp, #0x208]
1025de014:	ldr	x9, [x8]
1025de018:	ldr	x10, [x8, #0x18]
1025de01c:	bl	0x100091e20
1025de020:	ldr	x11, [sp, #0x200]
1025de024:	stp	x11, x0, [x25]
1025de028:	stp	x9, x10, [x25, #0x10]
1025de02c:	stp	x8, x7, [x25, #0x20]
1025de030:	str	x11, [x0]
1025de034:	orr	x5, xzr, #0x1
1025de038:	adrp	x7, 3315 ; 0x1032d1000
1025de03c:	add	x7, x7, #0xe77
1025de040:	stp	x5, x7, [x8, #0x10]
1025de044:	stp	x0, x5, [x8]
1025de048:	orr	x7, xzr, #0x4
1025de04c:	str	x7, [x8, #0x20]
1025de050:	str	x8, [x6, #0x8]
1025de054:	ldr	x1, [sp, #0x588]
1025de058:	cbz	x1, 0x1025de064
1025de05c:	ldrsw	x7, [x1, #0x30]
1025de060:	b	0x1025de068
1025de064:	mov	x7, xzr
1025de068:	cmp	w7, #0x1a
1025de06c:	b.eq	0x1025de078
1025de070:	cmp	w7, #0x1f
1025de074:	b.ne	0x1025de080
1025de078:	orr	x2, xzr, #0x1
1025de07c:	b	0x1025de084
1025de080:	mov	x2, xzr
1025de084:	strb	w2, [sp, #0x5d]
1025de088:	mov	x3, xzr
1025de08c:	mov	x4, xzr
1025de090:	mov	x5, xzr
1025de094:	mov	x7, xzr
1025de098:	b	0x1025de0b4
1025de09c:	str	x7, [x0, x6, lsl #3]
1025de0a0:	ldr	x6, [sp, #0x188]
1025de0a4:	add	x3, x6, #0x1
1025de0a8:	mov	x4, x1
1025de0ac:	mov	x5, x2
1025de0b0:	mov	x7, x0
1025de0b4:	str	x7, [sp, #0x2e0]
1025de0b8:	stp	x4, x5, [sp, #0x148]
1025de0bc:	ldr	x6, [sp, #0x5c8]
1025de0c0:	cmp	x6, x3
1025de0c4:	b.le	0x1025de4f8
1025de0c8:	str	x3, [sp, #0x188]
1025de0cc:	ldr	x1, [sp, #0x5c0]
1025de0d0:	ldr	x1, [x1, x3, lsl #3]
1025de0d4:	str	x1, [sp, #0x260]
1025de0d8:	adrp	x0, 26296 ; 0x108c96000
1025de0dc:	add	x0, x0, #0x9a8
1025de0e0:	bl	0x100021410
1025de0e4:	ldr	x1, [sp, #0x260]
1025de0e8:	ldp	x2, x3, [x1, #0x18]
1025de0ec:	str	x3, [x0, #0x8]
1025de0f0:	adrp	x27, 40148 ; 0x10c2b2000
1025de0f4:	ldr	w3, [x27, #0x360]
1025de0f8:	cbz	w3, 0x1025de104
1025de0fc:	bl	0x100091dd0
1025de100:	str	x2, [x25]
1025de104:	str	x2, [x0]
1025de108:	ldp	x3, x4, [x1, #0x8]
1025de10c:	str	x4, [x0, #0x18]
1025de110:	adrp	x27, 40148 ; 0x10c2b2000
1025de114:	ldr	w4, [x27, #0x360]
1025de118:	cbz	w4, 0x1025de124
1025de11c:	bl	0x100091dd0
1025de120:	str	x3, [x25]
1025de124:	str	x0, [sp, #0x2f8]
1025de128:	str	x3, [x0, #0x10]
1025de12c:	ldrb	w2, [sp, #0x5d]
1025de130:	tbz	w2, #0x0, 0x1025de16c
1025de134:	ldp	x0, x1, [x1, #0x28]
1025de138:	bl	0x1025df9f0
1025de13c:	cbnz	x1, 0x1025de340
1025de140:	adrp	x27, 40148 ; 0x10c2b2000
1025de144:	ldr	w2, [x27, #0x360]
1025de148:	cbnz	w2, 0x1025de154
1025de14c:	ldr	x2, [sp, #0x2f8]
1025de150:	b	0x1025de164
1025de154:	ldr	x2, [sp, #0x2f8]
1025de158:	ldr	x3, [x2, #0x20]
1025de15c:	bl	0x100091de0
1025de160:	stp	x0, x3, [x25]
1025de164:	str	x0, [x2, #0x20]
1025de168:	b	0x1025de200
1025de16c:	orr	x0, xzr, #0x8
1025de170:	adrp	x1, 23428 ; 0x108162000
1025de174:	add	x1, x1, #0xe40
1025de178:	orr	x2, xzr, #0x1
1025de17c:	bl	0x100021ac0
1025de180:	str	x0, [sp, #0x560]
1025de184:	ldr	x3, [sp, #0x260]
1025de188:	ldp	x1, x2, [x3, #0x28]
1025de18c:	mov	x0, xzr
1025de190:	bl	0x10006c490
1025de194:	adrp	x3, 26969 ; 0x108f37000
1025de198:	add	x3, x3, #0xd08
1025de19c:	adrp	x4, 39925 ; 0x10c1d3000
1025de1a0:	add	x4, x4, #0x7e0
1025de1a4:	add	x27, sp, #0x540
1025de1a8:	stp	x3, x4, [x27]
1025de1ac:	adrp	x3, 22505 ; 0x107dc7000
1025de1b0:	add	x3, x3, #0xe0
1025de1b4:	ldr	x4, [sp, #0x560]
1025de1b8:	add	x5, sp, #0x540
1025de1bc:	orr	x6, xzr, #0x1
1025de1c0:	mov	x7, x6
1025de1c4:	bl	0x10021d2d0
1025de1c8:	cbnz	x0, 0x1025de458
1025de1cc:	ldr	x2, [sp, #0x560]
1025de1d0:	ldr	x2, [x2]
1025de1d4:	adrp	x3, 23428 ; 0x108162000
1025de1d8:	add	x3, x3, #0xe40
1025de1dc:	ldr	x4, [sp, #0x2f8]
1025de1e0:	str	x3, [x4, #0x28]
1025de1e4:	adrp	x27, 40148 ; 0x10c2b2000
1025de1e8:	ldr	w3, [x27, #0x360]
1025de1ec:	cbz	w3, 0x1025de1fc
1025de1f0:	ldr	x3, [x4, #0x30]
1025de1f4:	bl	0x100091de0
1025de1f8:	stp	x2, x3, [x25]
1025de1fc:	str	x2, [x4, #0x30]
1025de200:	ldr	x2, [sp, #0x260]
1025de204:	ldp	x0, x1, [x2, #0x80]
1025de208:	bl	0x100132910
1025de20c:	cbnz	x1, 0x1025de21c
1025de210:	mov	x6, xzr
1025de214:	mov	x0, xzr
1025de218:	b	0x1025de2c8
1025de21c:	orr	x0, xzr, #0x10
1025de220:	adrp	x1, 24276 ; 0x1084b2000
1025de224:	add	x1, x1, #0x178
1025de228:	orr	x2, xzr, #0x1
1025de22c:	bl	0x100021d10
1025de230:	str	x0, [sp, #0x550]
1025de234:	ldr	x3, [sp, #0x260]
1025de238:	ldp	x1, x2, [x3, #0x80]
1025de23c:	mov	x0, xzr
1025de240:	bl	0x10006c490
1025de244:	adrp	x3, 26969 ; 0x108f37000
1025de248:	add	x3, x3, #0xd08
1025de24c:	adrp	x4, 39925 ; 0x10c1d3000
1025de250:	add	x4, x4, #0x7e0
1025de254:	add	x27, sp, #0x540
1025de258:	stp	x3, x4, [x27]
1025de25c:	adrp	x3, 22393 ; 0x107d57000
1025de260:	add	x3, x3, #0x588
1025de264:	ldr	x4, [sp, #0x550]
1025de268:	add	x5, sp, #0x540
1025de26c:	orr	x6, xzr, #0x1
1025de270:	mov	x7, x6
1025de274:	bl	0x10021d2d0
1025de278:	cbnz	x0, 0x1025de3b8
1025de27c:	ldr	x6, [sp, #0x550]
1025de280:	ldp	x6, x7, [x6]
1025de284:	adrp	x8, 23428 ; 0x108162000
1025de288:	add	x8, x8, #0xe40
1025de28c:	cmp	x6, x8
1025de290:	b.ne	0x1025de29c
1025de294:	mov	x0, x7
1025de298:	b	0x1025de2a4
1025de29c:	mov	x0, x7
1025de2a0:	mov	x7, xzr
1025de2a4:	b.ne	0x1025de2c8
1025de2a8:	cbz	x7, 0x1025de2b4
1025de2ac:	ldr	x7, [x7]
1025de2b0:	b	0x1025de2b8
1025de2b4:	mov	x7, xzr
1025de2b8:	cmp	x7, #0x0
1025de2bc:	b.gt	0x1025de2c8
1025de2c0:	mov	x6, xzr
1025de2c4:	mov	x0, xzr
1025de2c8:	ldr	x7, [sp, #0x2f8]
1025de2cc:	str	x6, [x7, #0x40]
1025de2d0:	adrp	x27, 40148 ; 0x10c2b2000
1025de2d4:	ldr	w6, [x27, #0x360]
1025de2d8:	cbz	w6, 0x1025de2e8
1025de2dc:	ldr	x6, [x7, #0x48]
1025de2e0:	bl	0x100091de0
1025de2e4:	stp	x0, x6, [x25]
1025de2e8:	str	x0, [x7, #0x48]
1025de2ec:	ldr	x6, [sp, #0x148]
1025de2f0:	add	x1, x6, #0x1
1025de2f4:	ldr	x2, [sp, #0x150]
1025de2f8:	cmp	x2, x1
1025de2fc:	b.lo	0x1025de308
1025de300:	ldr	x0, [sp, #0x2e0]
1025de304:	b	0x1025de320
1025de308:	ldr	x0, [sp, #0x2e0]
1025de30c:	orr	x3, xzr, #0x1
1025de310:	adrp	x4, 22302 ; 0x107cfc000
1025de314:	add	x4, x4, #0x4d0
1025de318:	bl	0x10008c680
1025de31c:	ldr	x7, [sp, #0x2f8]
1025de320:	sub	x6, x1, #0x1
1025de324:	adrp	x27, 40148 ; 0x10c2b2000
1025de328:	ldr	w8, [x27, #0x360]
1025de32c:	cbz	w8, 0x1025de09c
1025de330:	ldr	x8, [x0, x6, lsl #3]
1025de334:	bl	0x100091de0
1025de338:	stp	x7, x8, [x25]
1025de33c:	b	0x1025de09c
1025de340:	str	x2, [sp, #0x2f0]
1025de344:	str	x1, [sp, #0x160]
1025de348:	orr	x0, xzr, #0x18
1025de34c:	adrp	x1, 25018 ; 0x108798000
1025de350:	add	x1, x1, #0x220
1025de354:	orr	x2, xzr, #0x1
1025de358:	bl	0x100022040
1025de35c:	ldr	x3, [sp, #0x160]
1025de360:	str	x3, [x0]
1025de364:	adrp	x27, 40148 ; 0x10c2b2000
1025de368:	ldr	w3, [x27, #0x360]
1025de36c:	cbnz	w3, 0x1025de378
1025de370:	ldr	x6, [sp, #0x2f0]
1025de374:	b	0x1025de384
1025de378:	bl	0x100091dd0
1025de37c:	ldr	x6, [sp, #0x2f0]
1025de380:	str	x6, [x25]
1025de384:	str	x6, [x0, #0x8]
1025de388:	orr	x6, xzr, #0x3
1025de38c:	str	w6, [x0, #0x10]
1025de390:	mov	x1, xzr
1025de394:	mov	x2, xzr
1025de398:	mov	x3, xzr
1025de39c:	adrp	x4, 26969 ; 0x108f37000
1025de3a0:	add	x4, x4, #0xf88
1025de3a4:	mov	x5, x0
1025de3a8:	mov	x0, xzr
1025de3ac:	ldp	x29, x30, [sp, #-0x8]
1025de3b0:	add	sp, sp, #0x580
1025de3b4:	ret
1025de3b8:	mov	x2, x1
1025de3bc:	adrp	x3, 3843 ; 0x1034e1000
1025de3c0:	add	x3, x3, #0xdbd
1025de3c4:	mov	x4, #0x28
1025de3c8:	mov	x1, x0
1025de3cc:	orr	x0, xzr, #0x1
1025de3d0:	bl	0x100965df0
1025de3d4:	cbz	x0, 0x1025de434
1025de3d8:	str	x1, [sp, #0x1d0]
1025de3dc:	str	x0, [sp, #0x90]
1025de3e0:	orr	x0, xzr, #0x18
1025de3e4:	adrp	x1, 25018 ; 0x108798000
1025de3e8:	add	x1, x1, #0x220
1025de3ec:	orr	x2, xzr, #0x1
1025de3f0:	bl	0x100022040
1025de3f4:	ldr	x3, [sp, #0x90]
1025de3f8:	str	x3, [x0]
1025de3fc:	adrp	x27, 40148 ; 0x10c2b2000
1025de400:	ldr	w3, [x27, #0x360]
1025de404:	cbnz	w3, 0x1025de410
1025de408:	ldr	x6, [sp, #0x1d0]
1025de40c:	b	0x1025de41c
1025de410:	bl	0x100091dd0
1025de414:	ldr	x6, [sp, #0x1d0]
1025de418:	str	x6, [x25]
1025de41c:	str	x6, [x0, #0x8]
1025de420:	orr	x6, xzr, #0x3
1025de424:	str	w6, [x0, #0x10]
1025de428:	mov	x1, x0
1025de42c:	adrp	x0, 26969 ; 0x108f37000
1025de430:	add	x0, x0, #0xf88
1025de434:	mov	x2, xzr
1025de438:	mov	x3, xzr
1025de43c:	mov	x4, x0
1025de440:	mov	x5, x1
1025de444:	mov	x0, xzr
1025de448:	mov	x1, xzr
1025de44c:	ldp	x29, x30, [sp, #-0x8]
1025de450:	add	sp, sp, #0x580
1025de454:	ret
1025de458:	mov	x2, x1
1025de45c:	adrp	x3, 3779 ; 0x1034a1000
1025de460:	add	x3, x3, #0x162
1025de464:	orr	x4, xzr, #0x1f
1025de468:	mov	x1, x0
1025de46c:	orr	x0, xzr, #0x1
1025de470:	bl	0x100965df0
1025de474:	cbz	x0, 0x1025de4d4
1025de478:	str	x1, [sp, #0x1d8]
1025de47c:	str	x0, [sp, #0x98]
1025de480:	orr	x0, xzr, #0x18
1025de484:	adrp	x1, 25018 ; 0x108798000
1025de488:	add	x1, x1, #0x220
1025de48c:	orr	x2, xzr, #0x1
1025de490:	bl	0x100022040
1025de494:	ldr	x3, [sp, #0x98]
1025de498:	str	x3, [x0]
1025de49c:	adrp	x27, 40148 ; 0x10c2b2000
1025de4a0:	ldr	w3, [x27, #0x360]
1025de4a4:	cbnz	w3, 0x1025de4b0
1025de4a8:	ldr	x6, [sp, #0x1d8]
1025de4ac:	b	0x1025de4bc
1025de4b0:	bl	0x100091dd0
1025de4b4:	ldr	x6, [sp, #0x1d8]
1025de4b8:	str	x6, [x25]
1025de4bc:	str	x6, [x0, #0x8]
1025de4c0:	orr	x6, xzr, #0x3
1025de4c4:	str	w6, [x0, #0x10]
1025de4c8:	mov	x1, x0
1025de4cc:	adrp	x0, 26969 ; 0x108f37000
1025de4d0:	add	x0, x0, #0xf88
1025de4d4:	mov	x2, xzr
1025de4d8:	mov	x3, xzr
1025de4dc:	mov	x4, x0
1025de4e0:	mov	x5, x1
1025de4e4:	mov	x0, xzr
1025de4e8:	mov	x1, xzr
1025de4ec:	ldp	x29, x30, [sp, #-0x8]
1025de4f0:	add	sp, sp, #0x580
1025de4f4:	ret
1025de4f8:	cmp	x4, #0x320
1025de4fc:	b.gt	0x1025deb44
1025de500:	cbz	x4, 0x1025de584
1025de504:	orr	x0, xzr, #0x8
1025de508:	adrp	x1, 24181 ; 0x108453000
1025de50c:	add	x1, x1, #0x820
1025de510:	orr	x2, xzr, #0x1
1025de514:	bl	0x100021ac0
1025de518:	str	x0, [sp, #0x328]
1025de51c:	adrp	x0, 26645 ; 0x108df3000
1025de520:	add	x0, x0, #0x718
1025de524:	bl	0x100021410
1025de528:	ldp	x3, x4, [sp, #0x148]
1025de52c:	stp	x3, x4, [x0, #0x40]
1025de530:	adrp	x27, 40148 ; 0x10c2b2000
1025de534:	ldr	w3, [x27, #0x360]
1025de538:	cbnz	w3, 0x1025de54c
1025de53c:	ldr	x3, [sp, #0x2d8]
1025de540:	ldr	x5, [sp, #0x328]
1025de544:	ldr	x7, [sp, #0x2e0]
1025de548:	b	0x1025de570
1025de54c:	ldr	x3, [sp, #0x2d8]
1025de550:	ldr	x4, [x3, #0xc0]
1025de554:	ldr	x5, [sp, #0x328]
1025de558:	ldr	x6, [x5]
1025de55c:	bl	0x100091e10
1025de560:	ldr	x7, [sp, #0x2e0]
1025de564:	stp	x7, x0, [x25]
1025de568:	stp	x6, x5, [x25, #0x10]
1025de56c:	str	x4, [x25, #0x20]
1025de570:	str	x7, [x0, #0x38]
1025de574:	str	x0, [x5]
1025de578:	orr	x4, xzr, #0x1
1025de57c:	str	x4, [x3, #0xd0]
1025de580:	stp	x5, x4, [x3, #0xc0]
1025de584:	ldr	x0, [sp, #0x5d8]
1025de588:	cbz	x0, 0x1025de904
1025de58c:	ldp	x4, x5, [x0, #0x8]
1025de590:	adrp	x6, 26971 ; 0x108f39000
1025de594:	add	x6, x6, #0xe68
1025de598:	cmp	x4, x6
1025de59c:	b.ne	0x1025de5a8
1025de5a0:	mov	x0, x5
1025de5a4:	b	0x1025de5b0
1025de5a8:	mov	x0, x5
1025de5ac:	mov	x5, xzr
1025de5b0:	b.ne	0x1025de5bc
1025de5b4:	ldr	x5, [x5, #0x8]
1025de5b8:	b	0x1025de5c0
1025de5bc:	mov	x5, xzr
1025de5c0:	cbz	x5, 0x1025de6b0
1025de5c4:	b.eq	0x1025de5cc
1025de5c8:	mov	x0, xzr
1025de5cc:	b.ne	0x1025de5d8
1025de5d0:	ldp	x4, x5, [x0]
1025de5d4:	b	0x1025de5e0
1025de5d8:	mov	x5, xzr
1025de5dc:	mov	x4, xzr
1025de5e0:	str	x5, [sp, #0x60]
1025de5e4:	str	x4, [sp, #0x1a0]
1025de5e8:	orr	x0, xzr, #0x18
1025de5ec:	adrp	x1, 25415 ; 0x108925000
1025de5f0:	add	x1, x1, #0x328
1025de5f4:	orr	x2, xzr, #0x1
1025de5f8:	bl	0x100022040
1025de5fc:	str	x0, [sp, #0x320]
1025de600:	orr	x0, xzr, #0x30
1025de604:	adrp	x1, 25413 ; 0x108923000
1025de608:	add	x1, x1, #0x108
1025de60c:	orr	x2, xzr, #0x1
1025de610:	bl	0x100022750
1025de614:	str	x0, [sp, #0x318]
1025de618:	adrp	x3, 3309 ; 0x1032cb000
1025de61c:	add	x3, x3, #0x89d
1025de620:	orr	x4, xzr, #0x3
1025de624:	stp	x3, x4, [x0, #0x18]
1025de628:	orr	x0, xzr, #0x10
1025de62c:	adrp	x1, 22988 ; 0x107faa000
1025de630:	add	x1, x1, #0x670
1025de634:	orr	x2, xzr, #0x1
1025de638:	bl	0x100021d10
1025de63c:	ldr	x3, [sp, #0x60]
1025de640:	str	x3, [x0, #0x8]
1025de644:	adrp	x27, 40148 ; 0x10c2b2000
1025de648:	ldr	w3, [x27, #0x360]
1025de64c:	cbnz	w3, 0x1025de664
1025de650:	ldr	x3, [sp, #0x2d8]
1025de654:	ldr	x5, [sp, #0x320]
1025de658:	ldr	x7, [sp, #0x318]
1025de65c:	ldr	x9, [sp, #0x1a0]
1025de660:	b	0x1025de694
1025de664:	ldr	x3, [sp, #0x2d8]
1025de668:	ldr	x4, [x3, #0xd8]
1025de66c:	ldr	x5, [sp, #0x320]
1025de670:	ldr	x6, [x5, #0x8]
1025de674:	ldr	x7, [sp, #0x318]
1025de678:	ldr	x8, [x7]
1025de67c:	bl	0x100091e30
1025de680:	ldr	x9, [sp, #0x1a0]
1025de684:	stp	x9, x0, [x25]
1025de688:	stp	x8, x7, [x25, #0x10]
1025de68c:	stp	x6, x5, [x25, #0x20]
1025de690:	str	x4, [x25, #0x30]
1025de694:	str	x9, [x0]
1025de698:	orr	x4, xzr, #0x1
1025de69c:	str	x4, [x7, #0x10]
1025de6a0:	stp	x0, x4, [x7]
1025de6a4:	str	x7, [x5, #0x8]
1025de6a8:	str	x5, [x3, #0xd8]
1025de6ac:	b	0x1025de904
1025de6b0:	adrp	x5, 26971 ; 0x108f39000
1025de6b4:	add	x5, x5, #0xe88
1025de6b8:	cmp	x4, x5
1025de6bc:	b.ne	0x1025de6c8
1025de6c0:	mov	x1, x0
1025de6c4:	b	0x1025de6d0
1025de6c8:	mov	x1, x0
1025de6cc:	mov	x0, xzr
1025de6d0:	b.ne	0x1025de6dc
1025de6d4:	ldr	x6, [x0, #0x8]
1025de6d8:	b	0x1025de6e0
1025de6dc:	mov	x6, xzr
1025de6e0:	cbz	x6, 0x1025de904
1025de6e4:	b.ne	0x1025de6f0
1025de6e8:	mov	x0, x1
1025de6ec:	b	0x1025de6f8
1025de6f0:	mov	x0, x1
1025de6f4:	mov	x1, xzr
1025de6f8:	b.ne	0x1025de704
1025de6fc:	ldp	x6, x7, [x1]
1025de700:	b	0x1025de70c
1025de704:	mov	x7, xzr
1025de708:	mov	x6, xzr
1025de70c:	cmp	x7, #0x4
1025de710:	b.ne	0x1025de760
1025de714:	ldr	w6, [x6]
1025de718:	mov	x7, #0x7561
1025de71c:	movk	x7, #0x6f74, lsl #16
1025de720:	cmp	w6, w7
1025de724:	b.ne	0x1025de738
1025de728:	orr	x0, xzr, #0x4
1025de72c:	adrp	x1, 3316 ; 0x1032d2000
1025de730:	add	x1, x1, #0x19f
1025de734:	b	0x1025de790
1025de738:	mov	x7, #0x6f6e
1025de73c:	movk	x7, #0x656e, lsl #16
1025de740:	cmp	w6, w7
1025de744:	b.ne	0x1025de758
1025de748:	orr	x0, xzr, #0x4
1025de74c:	adrp	x1, 3316 ; 0x1032d2000
1025de750:	add	x1, x1, #0x1cf
1025de754:	b	0x1025de790
1025de758:	cmp	x4, x5
1025de75c:	b	0x1025de828
1025de760:	cmp	x7, #0x8
1025de764:	b.ne	0x1025de824
1025de768:	ldr	x6, [x6]
1025de76c:	mov	x7, #0x6572
1025de770:	movk	x7, #0x7571, lsl #16
1025de774:	movk	x7, #0x7269, lsl #32
1025de778:	movk	x7, #0x6465, lsl #48
1025de77c:	cmp	x6, x7
1025de780:	b.ne	0x1025de81c
1025de784:	orr	x0, xzr, #0x3
1025de788:	adrp	x1, 3309 ; 0x1032cb000
1025de78c:	add	x1, x1, #0x89d
1025de790:	str	x1, [sp, #0x2c0]
1025de794:	str	x0, [sp, #0x128]
1025de798:	orr	x0, xzr, #0x18
1025de79c:	adrp	x1, 25415 ; 0x108925000
1025de7a0:	add	x1, x1, #0x328
1025de7a4:	orr	x2, xzr, #0x1
1025de7a8:	bl	0x100022040
1025de7ac:	str	x0, [sp, #0x320]
1025de7b0:	orr	x0, xzr, #0x30
1025de7b4:	adrp	x1, 25413 ; 0x108923000
1025de7b8:	add	x1, x1, #0x108
1025de7bc:	orr	x2, xzr, #0x1
1025de7c0:	bl	0x100022750
1025de7c4:	ldr	x3, [sp, #0x128]
1025de7c8:	str	x3, [x0, #0x20]
1025de7cc:	adrp	x27, 40148 ; 0x10c2b2000
1025de7d0:	ldr	w3, [x27, #0x360]
1025de7d4:	cbnz	w3, 0x1025de7e8
1025de7d8:	ldr	x3, [sp, #0x2d8]
1025de7dc:	ldr	x5, [sp, #0x320]
1025de7e0:	ldr	x7, [sp, #0x2c0]
1025de7e4:	b	0x1025de80c
1025de7e8:	ldr	x3, [sp, #0x2d8]
1025de7ec:	ldr	x4, [x3, #0xd8]
1025de7f0:	ldr	x5, [sp, #0x320]
1025de7f4:	ldr	x6, [x5, #0x8]
1025de7f8:	bl	0x100091e10
1025de7fc:	ldr	x7, [sp, #0x2c0]
1025de800:	stp	x7, x0, [x25]
1025de804:	stp	x6, x5, [x25, #0x10]
1025de808:	str	x4, [x25, #0x20]
1025de80c:	str	x7, [x0, #0x18]
1025de810:	str	x0, [x5, #0x8]
1025de814:	str	x5, [x3, #0xd8]
1025de818:	b	0x1025de904
1025de81c:	cmp	x4, x5
1025de820:	b	0x1025de828
1025de824:	cmp	x4, x5
1025de828:	b.eq	0x1025de830
1025de82c:	mov	x0, xzr
1025de830:	b.ne	0x1025de83c
1025de834:	ldp	x0, x1, [x0]
1025de838:	b	0x1025de844
1025de83c:	mov	x1, xzr
1025de840:	mov	x0, xzr
1025de844:	add	x27, sp, #0x3b0
1025de848:	stp	xzr, xzr, [x27]
1025de84c:	bl	0x100086fc0
1025de850:	adrp	x2, 24094 ; 0x1083fc000
1025de854:	add	x2, x2, #0xdc8
1025de858:	add	x27, sp, #0x3b0
1025de85c:	stp	x2, x0, [x27]
1025de860:	orr	x0, xzr, #0x1
1025de864:	adrp	x1, 3801 ; 0x1034b7000
1025de868:	add	x1, x1, #0x2f6
1025de86c:	mov	x2, #0x22
1025de870:	add	x3, sp, #0x3b0
1025de874:	mov	x4, x0
1025de878:	mov	x5, x0
1025de87c:	bl	0x100965a20
1025de880:	cbz	x0, 0x1025de8e0
1025de884:	str	x1, [sp, #0x1c0]
1025de888:	str	x0, [sp, #0x80]
1025de88c:	orr	x0, xzr, #0x18
1025de890:	adrp	x1, 25018 ; 0x108798000
1025de894:	add	x1, x1, #0x220
1025de898:	orr	x2, xzr, #0x1
1025de89c:	bl	0x100022040
1025de8a0:	ldr	x3, [sp, #0x80]
1025de8a4:	str	x3, [x0]
1025de8a8:	adrp	x27, 40148 ; 0x10c2b2000
1025de8ac:	ldr	w3, [x27, #0x360]
1025de8b0:	cbnz	w3, 0x1025de8bc
1025de8b4:	ldr	x6, [sp, #0x1c0]
1025de8b8:	b	0x1025de8c8
1025de8bc:	bl	0x100091dd0
1025de8c0:	ldr	x6, [sp, #0x1c0]
1025de8c4:	str	x6, [x25]
1025de8c8:	str	x6, [x0, #0x8]
1025de8cc:	orr	x6, xzr, #0x3
1025de8d0:	str	w6, [x0, #0x10]
1025de8d4:	mov	x1, x0
1025de8d8:	adrp	x0, 26969 ; 0x108f37000
1025de8dc:	add	x0, x0, #0xf88
1025de8e0:	mov	x2, xzr
1025de8e4:	mov	x3, xzr
1025de8e8:	mov	x4, x0
1025de8ec:	mov	x5, x1
1025de8f0:	mov	x0, xzr
1025de8f4:	mov	x1, xzr
1025de8f8:	ldp	x29, x30, [sp, #-0x8]
1025de8fc:	add	sp, sp, #0x580
1025de900:	ret
1025de904:	ldr	x0, [sp, #0x588]
1025de908:	cbz	x0, 0x1025de914
1025de90c:	ldr	x4, [x0, #0x28]
1025de910:	b	0x1025de918
1025de914:	mov	x4, xzr
1025de918:	cbz	x4, 0x1025dea94
1025de91c:	ldrb	w4, [x4, #0x24]
1025de920:	tbz	w4, #0x0, 0x1025dea94
1025de924:	orr	x0, xzr, #0x20
1025de928:	adrp	x1, 25415 ; 0x108925000
1025de92c:	add	x1, x1, #0x130
1025de930:	orr	x2, xzr, #0x1
1025de934:	bl	0x100022410
1025de938:	orr	x3, xzr, #0x1
1025de93c:	strb	w3, [x0]
1025de940:	adrp	x27, 40148 ; 0x10c2b2000
1025de944:	ldr	w3, [x27, #0x360]
1025de948:	cbnz	w3, 0x1025de954
1025de94c:	ldr	x1, [sp, #0x2d8]
1025de950:	b	0x1025de964
1025de954:	ldr	x1, [sp, #0x2d8]
1025de958:	ldr	x2, [x1, #0x130]
1025de95c:	bl	0x100091de0
1025de960:	stp	x0, x2, [x25]
1025de964:	str	x0, [x1, #0x130]
1025de968:	ldr	x0, [sp, #0x5b8]
1025de96c:	cbz	x0, 0x1025de978
1025de970:	ldrsw	x0, [x0, #0x14]
1025de974:	b	0x1025de97c
1025de978:	mov	x0, xzr
1025de97c:	cbz	w0, 0x1025de988
1025de980:	mov	x2, x0
1025de984:	b	0x1025de99c
1025de988:	ldr	x0, [sp, #0x588]
1025de98c:	cbz	x0, 0x1025de998
1025de990:	ldrsw	x2, [x0, #0x88]
1025de994:	b	0x1025de99c
1025de998:	mov	x2, xzr
1025de99c:	cbz	w2, 0x1025dea50
1025de9a0:	mov	x0, x2
1025de9a4:	bl	0x1025df870
1025de9a8:	cbnz	x2, 0x1025de9d8
1025de9ac:	ldr	x3, [sp, #0x2d8]
1025de9b0:	ldr	x6, [x3, #0x130]
1025de9b4:	str	x1, [x6, #0x18]
1025de9b8:	adrp	x27, 40148 ; 0x10c2b2000
1025de9bc:	ldr	w7, [x27, #0x360]
1025de9c0:	cbz	w7, 0x1025de9d0
1025de9c4:	ldr	x7, [x6, #0x10]
1025de9c8:	bl	0x100091de0
1025de9cc:	stp	x0, x7, [x25]
1025de9d0:	str	x0, [x6, #0x10]
1025de9d4:	b	0x1025deaf0
1025de9d8:	str	x3, [sp, #0x2e8]
1025de9dc:	str	x2, [sp, #0x158]
1025de9e0:	orr	x0, xzr, #0x18
1025de9e4:	adrp	x1, 25018 ; 0x108798000
1025de9e8:	add	x1, x1, #0x220
1025de9ec:	orr	x2, xzr, #0x1
1025de9f0:	bl	0x100022040
1025de9f4:	ldr	x3, [sp, #0x158]
1025de9f8:	str	x3, [x0]
1025de9fc:	adrp	x27, 40148 ; 0x10c2b2000
1025dea00:	ldr	w3, [x27, #0x360]
1025dea04:	cbnz	w3, 0x1025dea10
1025dea08:	ldr	x6, [sp, #0x2e8]
1025dea0c:	b	0x1025dea1c
1025dea10:	bl	0x100091dd0
1025dea14:	ldr	x6, [sp, #0x2e8]
1025dea18:	str	x6, [x25]
1025dea1c:	str	x6, [x0, #0x8]
1025dea20:	orr	x6, xzr, #0x3
1025dea24:	str	w6, [x0, #0x10]
1025dea28:	mov	x1, xzr
1025dea2c:	mov	x2, xzr
1025dea30:	mov	x3, xzr
1025dea34:	adrp	x4, 26969 ; 0x108f37000
1025dea38:	add	x4, x4, #0xf88
1025dea3c:	mov	x5, x0
1025dea40:	mov	x0, xzr
1025dea44:	ldp	x29, x30, [sp, #-0x8]
1025dea48:	add	sp, sp, #0x580
1025dea4c:	ret
1025dea50:	adrp	x0, 24107 ; 0x108409000
1025dea54:	add	x0, x0, #0x688
1025dea58:	bl	0x100021410
1025dea5c:	ldr	x1, [sp, #0x588]
1025dea60:	ldrsw	x1, [x1, #0x7c]
1025dea64:	str	w1, [x0]
1025dea68:	ldr	x3, [sp, #0x2d8]
1025dea6c:	ldr	x1, [x3, #0x130]
1025dea70:	ldrsb	x27, [x1]
1025dea74:	adrp	x27, 40148 ; 0x10c2b2000
1025dea78:	ldr	w2, [x27, #0x360]
1025dea7c:	cbz	w2, 0x1025dea8c
1025dea80:	ldr	x6, [x1, #0x8]
1025dea84:	bl	0x100091de0
1025dea88:	stp	x0, x6, [x25]
1025dea8c:	str	x0, [x1, #0x8]
1025dea90:	b	0x1025deaf0
1025dea94:	adrp	x0, 24107 ; 0x108409000
1025dea98:	add	x0, x0, #0x688
1025dea9c:	bl	0x100021410
1025deaa0:	str	x0, [sp, #0x558]
1025deaa4:	orr	x0, xzr, #0x20
1025deaa8:	adrp	x1, 25415 ; 0x108925000
1025deaac:	add	x1, x1, #0x130
1025deab0:	orr	x2, xzr, #0x1
1025deab4:	bl	0x100022410
1025deab8:	adrp	x27, 40148 ; 0x10c2b2000
1025deabc:	ldr	w1, [x27, #0x360]
1025deac0:	cbnz	w1, 0x1025dead0
1025deac4:	ldr	x3, [sp, #0x2d8]
1025deac8:	ldr	x7, [sp, #0x558]
1025deacc:	b	0x1025deae8
1025dead0:	ldr	x3, [sp, #0x2d8]
1025dead4:	ldr	x6, [x3, #0x130]
1025dead8:	bl	0x100091df0
1025deadc:	ldr	x7, [sp, #0x558]
1025deae0:	stp	x7, x0, [x25]
1025deae4:	str	x6, [x25, #0x10]
1025deae8:	str	x7, [x0, #0x8]
1025deaec:	str	x0, [x3, #0x130]
1025deaf0:	add	x6, sp, #0x580
1025deaf4:	mov	x7, sp
1025deaf8:	sub	x6, x6, x7
1025deafc:	ldr	x0, [sp, #0x368]
1025deb00:	mov	x1, x0
1025deb04:	sub	x7, x0, x7
1025deb08:	cmp	x7, x6
1025deb0c:	b.lo	0x1025deb1c
1025deb10:	ldp	x2, x1, [sp, #0x190]
1025deb14:	ldr	x0, [sp, #0x368]
1025deb18:	b	0x1025deb2c
1025deb1c:	adrp	x0, 22300 ; 0x107cfa000
1025deb20:	add	x0, x0, #0xef8
1025deb24:	ldr	x2, [sp, #0x198]
1025deb28:	bl	0x100068870
1025deb2c:	ldr	x3, [sp, #0x2d8]
1025deb30:	mov	x4, xzr
1025deb34:	mov	x5, xzr
1025deb38:	ldp	x29, x30, [sp, #-0x8]
1025deb3c:	add	sp, sp, #0x580
1025deb40:	ret
1025deb44:	adrp	x6, 24095 ; 0x1083fd000
1025deb48:	add	x6, x6, #0x8
1025deb4c:	adrp	x7, 5765 ; 0x103c63000
1025deb50:	add	x7, x7, #0x9a0
1025deb54:	add	x27, sp, #0x3c0
1025deb58:	stp	x6, x7, [x27]
1025deb5c:	orr	x0, xzr, #0x1
1025deb60:	adrp	x1, 3724 ; 0x10346a000
1025deb64:	add	x1, x1, #0x94c
1025deb68:	mov	x2, #0x1a
1025deb6c:	add	x3, sp, #0x3c0
1025deb70:	mov	x4, x0
1025deb74:	mov	x5, x0
1025deb78:	bl	0x100965a20
1025deb7c:	cbz	x0, 0x1025debdc
1025deb80:	str	x1, [sp, #0x1c8]
1025deb84:	str	x0, [sp, #0x88]
1025deb88:	orr	x0, xzr, #0x18
1025deb8c:	adrp	x1, 25018 ; 0x108798000
1025deb90:	add	x1, x1, #0x220
1025deb94:	orr	x2, xzr, #0x1
1025deb98:	bl	0x100022040
1025deb9c:	ldr	x3, [sp, #0x88]
1025deba0:	str	x3, [x0]
1025deba4:	adrp	x27, 40148 ; 0x10c2b2000
1025deba8:	ldr	w3, [x27, #0x360]
1025debac:	cbnz	w3, 0x1025debb8
1025debb0:	ldr	x6, [sp, #0x1c8]
1025debb4:	b	0x1025debc4
1025debb8:	bl	0x100091dd0
1025debbc:	ldr	x6, [sp, #0x1c8]
1025debc0:	str	x6, [x25]
1025debc4:	str	x6, [x0, #0x8]
1025debc8:	orr	x6, xzr, #0x3
1025debcc:	str	w6, [x0, #0x10]
1025debd0:	mov	x1, x0
1025debd4:	adrp	x0, 26969 ; 0x108f37000
1025debd8:	add	x0, x0, #0xf88
1025debdc:	mov	x2, xzr
1025debe0:	mov	x3, xzr
1025debe4:	mov	x4, x0
1025debe8:	mov	x5, x1
1025debec:	mov	x0, xzr
1025debf0:	mov	x1, xzr
1025debf4:	ldp	x29, x30, [sp, #-0x8]
1025debf8:	add	sp, sp, #0x580
1025debfc:	ret
1025dec00:	str	x4, [x0, #0x8]
1025dec04:	ldr	x5, [sp, #0x188]
1025dec08:	add	x2, x5, #0x1
1025dec0c:	ldr	x0, [sp, #0x298]
1025dec10:	ldr	x1, [sp, #0x100]
1025dec14:	ldr	x3, [sp, #0x1b8]
1025dec18:	ldr	x4, [sp, #0x78]
1025dec1c:	cmp	x2, x1
1025dec20:	b.ge	0x1025ddaa0
1025dec24:	str	x2, [sp, #0x188]
1025dec28:	ldr	x5, [x0, x2, lsl #3]
1025dec2c:	str	x5, [sp, #0x2b0]
1025dec30:	ldr	x6, [x5, #0x80]
1025dec34:	cbnz	x6, 0x1025dec6c
1025dec38:	bl	0x1000876c0
1025dec3c:	adrp	x27, 40148 ; 0x10c2b2000
1025dec40:	ldr	w1, [x27, #0x360]
1025dec44:	cbnz	w1, 0x1025dec50
1025dec48:	ldr	x2, [sp, #0x2b0]
1025dec4c:	b	0x1025dec60
1025dec50:	ldr	x2, [sp, #0x2b0]
1025dec54:	ldr	x3, [x2, #0x80]
1025dec58:	bl	0x100091de0
1025dec5c:	stp	x0, x3, [x25]
1025dec60:	str	x0, [x2, #0x80]
1025dec64:	ldr	x3, [sp, #0x1b8]
1025dec68:	ldr	x4, [sp, #0x78]
1025dec6c:	mov	x0, x3
1025dec70:	mov	x1, x4
1025dec74:	bl	0x100086fc0
1025dec78:	str	x0, [sp, #0x348]
1025dec7c:	ldr	x2, [sp, #0x2b0]
1025dec80:	ldr	x1, [x2, #0x80]
1025dec84:	adrp	x0, 23428 ; 0x108162000
1025dec88:	add	x0, x0, #0xe40
1025dec8c:	adrp	x2, 3307 ; 0x1032c9000
1025dec90:	add	x2, x2, #0xc5c
1025dec94:	orr	x3, xzr, #0x2
1025dec98:	bl	0x10000ad40
1025dec9c:	adrp	x2, 24094 ; 0x1083fc000
1025deca0:	add	x2, x2, #0xdc8
1025deca4:	str	x2, [x0]
1025deca8:	adrp	x27, 40148 ; 0x10c2b2000
1025decac:	ldr	w2, [x27, #0x360]
1025decb0:	cbnz	w2, 0x1025decbc
1025decb4:	ldr	x4, [sp, #0x348]
1025decb8:	b	0x1025dec00
1025decbc:	ldr	x3, [x0, #0x8]
1025decc0:	bl	0x100091de0
1025decc4:	ldr	x4, [sp, #0x348]
1025decc8:	stp	x4, x3, [x25]
1025deccc:	b	0x1025dec00
1025decd0:	str	x5, [x0, x3, lsl #3]
1025decd4:	ldr	x4, [sp, #0x170]
1025decd8:	add	x4, x4, #0x1
1025decdc:	ldr	x6, [sp, #0x358]
1025dece0:	ldr	x7, [sp, #0x178]
1025dece4:	mov	x3, x2
1025dece8:	mov	x2, x1
1025decec:	mov	x1, x0
1025decf0:	mov	x0, x4
1025decf4:	stp	x3, x2, [sp, #0x180]
1025decf8:	str	x1, [sp, #0x360]
1025decfc:	cmp	x0, x7
1025ded00:	b.ge	0x1025df074
1025ded04:	str	x0, [sp, #0x170]
1025ded08:	ldr	x3, [x6, x0, lsl #3]
1025ded0c:	str	x3, [sp, #0x258]
1025ded10:	orr	x0, xzr, #0x8
1025ded14:	adrp	x1, 23428 ; 0x108162000
1025ded18:	add	x1, x1, #0xe40
1025ded1c:	orr	x2, xzr, #0x1
1025ded20:	bl	0x100021ac0
1025ded24:	str	x0, [sp, #0x570]
1025ded28:	ldr	x3, [sp, #0x258]
1025ded2c:	ldp	x1, x2, [x3, #0x28]
1025ded30:	mov	x0, xzr
1025ded34:	bl	0x10006c490
1025ded38:	adrp	x3, 26969 ; 0x108f37000
1025ded3c:	add	x3, x3, #0xd08
1025ded40:	adrp	x4, 39925 ; 0x10c1d3000
1025ded44:	add	x4, x4, #0x7e0
1025ded48:	add	x27, sp, #0x540
1025ded4c:	stp	x3, x4, [x27]
1025ded50:	adrp	x3, 22505 ; 0x107dc7000
1025ded54:	add	x3, x3, #0xe0
1025ded58:	ldr	x4, [sp, #0x570]
1025ded5c:	add	x5, sp, #0x540
1025ded60:	orr	x6, xzr, #0x1
1025ded64:	mov	x7, x6
1025ded68:	bl	0x10021d2d0
1025ded6c:	cbnz	x0, 0x1025defd4
1025ded70:	ldr	x4, [sp, #0x258]
1025ded74:	ldp	x2, x3, [x4, #0x8]
1025ded78:	ldp	x4, x5, [x4, #0x18]
1025ded7c:	str	x5, [sp, #0x168]
1025ded80:	str	x4, [sp, #0x350]
1025ded84:	adrp	x0, 23432 ; 0x108166000
1025ded88:	add	x0, x0, #0xad0
1025ded8c:	add	x1, sp, #0x510
1025ded90:	bl	0x10000ad40
1025ded94:	ldr	x4, [sp, #0x168]
1025ded98:	str	x4, [x0, #0x8]
1025ded9c:	adrp	x27, 40148 ; 0x10c2b2000
1025deda0:	ldr	w4, [x27, #0x360]
1025deda4:	cbnz	w4, 0x1025dedb0
1025deda8:	ldr	x2, [sp, #0x350]
1025dedac:	b	0x1025dedc0
1025dedb0:	ldr	x1, [x0]
1025dedb4:	bl	0x100091de0
1025dedb8:	ldr	x2, [sp, #0x350]
1025dedbc:	stp	x2, x1, [x25]
1025dedc0:	str	x2, [x0]
1025dedc4:	ldr	x1, [sp, #0x258]
1025dedc8:	ldp	x1, x2, [x1, #0x18]
1025dedcc:	str	x2, [sp, #0x120]
1025dedd0:	str	x1, [sp, #0x2b8]
1025dedd4:	ldr	x1, [sp, #0x570]
1025dedd8:	ldr	x1, [x1]
1025deddc:	str	x1, [sp, #0x308]
1025dede0:	adrp	x0, 26734 ; 0x108e4c000
1025dede4:	add	x0, x0, #0x4c8
1025dede8:	bl	0x100021410
1025dedec:	str	x0, [sp, #0x220]
1025dedf0:	mov	x0, #0x48
1025dedf4:	adrp	x1, 25901 ; 0x108b0b000
1025dedf8:	add	x1, x1, #0xc48
1025dedfc:	orr	x2, xzr, #0x1
1025dee00:	bl	0x100022e60
1025dee04:	ldr	x1, [sp, #0x120]
1025dee08:	str	x1, [x0, #0x20]
1025dee0c:	adrp	x27, 40148 ; 0x10c2b2000
1025dee10:	ldr	w1, [x27, #0x360]
1025dee14:	cbnz	w1, 0x1025dee28
1025dee18:	ldr	x5, [sp, #0x220]
1025dee1c:	ldr	x7, [sp, #0x2b8]
1025dee20:	ldr	x8, [sp, #0x308]
1025dee24:	b	0x1025dee44
1025dee28:	ldr	x5, [sp, #0x220]
1025dee2c:	ldr	x6, [x5, #0x20]
1025dee30:	bl	0x100091e00
1025dee34:	ldr	x7, [sp, #0x2b8]
1025dee38:	ldr	x8, [sp, #0x308]
1025dee3c:	stp	x7, x8, [x25]
1025dee40:	stp	x0, x6, [x25, #0x10]
1025dee44:	stp	x8, x7, [x0, #0x10]
1025dee48:	str	x0, [x5, #0x20]
1025dee4c:	ldr	x6, [sp, #0x258]
1025dee50:	ldp	x7, x8, [x6, #0x8]
1025dee54:	str	x8, [x0, #0x8]
1025dee58:	adrp	x27, 40148 ; 0x10c2b2000
1025dee5c:	ldr	w8, [x27, #0x360]
1025dee60:	cbz	w8, 0x1025dee70
1025dee64:	ldr	x8, [x0]
1025dee68:	bl	0x100091de0
1025dee6c:	stp	x7, x8, [x25]
1025dee70:	str	x7, [x0]
1025dee74:	ldp	x7, x8, [x6, #0x68]
1025dee78:	ldr	x9, [x6, #0x78]
1025dee7c:	stp	x8, x9, [x5, #0x58]
1025dee80:	adrp	x27, 40148 ; 0x10c2b2000
1025dee84:	ldr	w9, [x27, #0x360]
1025dee88:	cbz	w9, 0x1025dee98
1025dee8c:	ldr	x9, [x5, #0x50]
1025dee90:	bl	0x100091de0
1025dee94:	stp	x7, x9, [x25]
1025dee98:	str	x7, [x5, #0x50]
1025dee9c:	cbnz	x8, 0x1025deee0
1025deea0:	ldr	x7, [x6, #0x60]
1025deea4:	cbz	x7, 0x1025deee0
1025deea8:	adrp	x27, 40066 ; 0x10c260000
1025deeac:	ldr	x0, [x27, #0x408]
1025deeb0:	ldp	x1, x2, [x6, #0x58]
1025deeb4:	bl	0x10021a620
1025deeb8:	ldr	x5, [sp, #0x220]
1025deebc:	stp	x1, x2, [x5, #0x58]
1025deec0:	adrp	x27, 40148 ; 0x10c2b2000
1025deec4:	ldr	w6, [x27, #0x360]
1025deec8:	cbz	w6, 0x1025deed8
1025deecc:	ldr	x6, [x5, #0x50]
1025deed0:	bl	0x100091de0
1025deed4:	stp	x0, x6, [x25]
1025deed8:	str	x0, [x5, #0x50]
1025deedc:	cbnz	x3, 0x1025def34
1025deee0:	ldr	x6, [sp, #0x188]
1025deee4:	add	x1, x6, #0x1
1025deee8:	ldr	x2, [sp, #0x180]
1025deeec:	cmp	x2, x1
1025deef0:	b.lo	0x1025deefc
1025deef4:	ldr	x0, [sp, #0x360]
1025deef8:	b	0x1025def14
1025deefc:	ldr	x0, [sp, #0x360]
1025def00:	orr	x3, xzr, #0x1
1025def04:	adrp	x4, 22304 ; 0x107cfe000
1025def08:	add	x4, x4, #0xd60
1025def0c:	bl	0x10008c680
1025def10:	ldr	x5, [sp, #0x220]
1025def14:	sub	x3, x1, #0x1
1025def18:	adrp	x27, 40148 ; 0x10c2b2000
1025def1c:	ldr	w4, [x27, #0x360]
1025def20:	cbz	w4, 0x1025decd0
1025def24:	ldr	x4, [x0, x3, lsl #3]
1025def28:	bl	0x100091de0
1025def2c:	stp	x5, x4, [x25]
1025def30:	b	0x1025decd0
1025def34:	orr	x0, xzr, #0x1
1025def38:	mov	x1, x3
1025def3c:	mov	x2, x4
1025def40:	adrp	x3, 3801 ; 0x1034b7000
1025def44:	add	x3, x3, #0x2d4
1025def48:	mov	x4, #0x22
1025def4c:	bl	0x100965df0
1025def50:	cbz	x0, 0x1025defb0
1025def54:	str	x1, [sp, #0x1e8]
1025def58:	str	x0, [sp, #0xa8]
1025def5c:	orr	x0, xzr, #0x18
1025def60:	adrp	x1, 25018 ; 0x108798000
1025def64:	add	x1, x1, #0x220
1025def68:	orr	x2, xzr, #0x1
1025def6c:	bl	0x100022040
1025def70:	ldr	x3, [sp, #0xa8]
1025def74:	str	x3, [x0]
1025def78:	adrp	x27, 40148 ; 0x10c2b2000
1025def7c:	ldr	w3, [x27, #0x360]
1025def80:	cbnz	w3, 0x1025def8c
1025def84:	ldr	x6, [sp, #0x1e8]
1025def88:	b	0x1025def98
1025def8c:	bl	0x100091dd0
1025def90:	ldr	x6, [sp, #0x1e8]
1025def94:	str	x6, [x25]
1025def98:	str	x6, [x0, #0x8]
1025def9c:	orr	x6, xzr, #0x3
1025defa0:	str	w6, [x0, #0x10]
1025defa4:	mov	x1, x0
1025defa8:	adrp	x0, 26969 ; 0x108f37000
1025defac:	add	x0, x0, #0xf88
1025defb0:	mov	x2, xzr
1025defb4:	mov	x3, xzr
1025defb8:	mov	x4, x0
1025defbc:	mov	x5, x1
1025defc0:	mov	x0, xzr
1025defc4:	mov	x1, xzr
1025defc8:	ldp	x29, x30, [sp, #-0x8]
1025defcc:	add	sp, sp, #0x580
1025defd0:	ret
1025defd4:	mov	x2, x1
1025defd8:	adrp	x3, 3835 ; 0x1034d9000
1025defdc:	add	x3, x3, #0x56a
1025defe0:	mov	x4, #0x27
1025defe4:	mov	x1, x0
1025defe8:	orr	x0, xzr, #0x1
1025defec:	bl	0x100965df0
1025deff0:	cbz	x0, 0x1025df050
1025deff4:	str	x1, [sp, #0x1f0]
1025deff8:	str	x0, [sp, #0xb0]
1025deffc:	orr	x0, xzr, #0x18
1025df000:	adrp	x1, 25017 ; 0x108798000
1025df004:	add	x1, x1, #0x220
1025df008:	orr	x2, xzr, #0x1
1025df00c:	bl	0x100022040
1025df010:	ldr	x3, [sp, #0xb0]
1025df014:	str	x3, [x0]
1025df018:	adrp	x27, 40147 ; 0x10c2b2000
1025df01c:	ldr	w3, [x27, #0x360]
1025df020:	cbnz	w3, 0x1025df02c
1025df024:	ldr	x6, [sp, #0x1f0]
1025df028:	b	0x1025df038
1025df02c:	bl	0x100091dd0
1025df030:	ldr	x6, [sp, #0x1f0]
1025df034:	str	x6, [x25]
1025df038:	str	x6, [x0, #0x8]
1025df03c:	orr	x6, xzr, #0x3
1025df040:	str	w6, [x0, #0x10]
1025df044:	mov	x1, x0
1025df048:	adrp	x0, 26968 ; 0x108f37000
1025df04c:	add	x0, x0, #0xf88
1025df050:	mov	x2, xzr
1025df054:	mov	x3, xzr
1025df058:	mov	x4, x0
1025df05c:	mov	x5, x1
1025df060:	mov	x0, xzr
1025df064:	mov	x1, xzr
1025df068:	ldp	x29, x30, [sp, #-0x8]
1025df06c:	add	sp, sp, #0x580
1025df070:	ret
1025df074:	cbz	x2, 0x1025df160
1025df078:	ldr	x4, [sp, #0x300]
1025df07c:	ldr	x5, [x4, #0x148]
1025df080:	cbz	x5, 0x1025df134
1025df084:	ldr	x5, [x1]
1025df088:	ldr	x5, [x5, #0x80]
1025df08c:	cbnz	x5, 0x1025df0c0
1025df090:	bl	0x1000876c0
1025df094:	ldr	x1, [sp, #0x360]
1025df098:	ldr	x2, [x1]
1025df09c:	ldrsb	x27, [x2]
1025df0a0:	adrp	x27, 40147 ; 0x10c2b2000
1025df0a4:	ldr	w3, [x27, #0x360]
1025df0a8:	cbz	w3, 0x1025df0b8
1025df0ac:	ldr	x3, [x2, #0x80]
1025df0b0:	bl	0x100091de0
1025df0b4:	stp	x0, x3, [x25]
1025df0b8:	str	x0, [x2, #0x80]
1025df0bc:	ldr	x4, [sp, #0x300]
1025df0c0:	ldp	x0, x1, [x4, #0x140]
1025df0c4:	ldr	x2, [x4, #0x150]
1025df0c8:	bl	0x100087060
1025df0cc:	str	x0, [sp, #0x348]
1025df0d0:	ldr	x3, [sp, #0x360]
1025df0d4:	ldr	x3, [x3]
1025df0d8:	ldr	x1, [x3, #0x80]
1025df0dc:	adrp	x0, 23427 ; 0x108162000
1025df0e0:	add	x0, x0, #0xe40
1025df0e4:	adrp	x2, 3500 ; 0x10338b000
1025df0e8:	add	x2, x2, #0x8da
1025df0ec:	mov	x3, #0xd
1025df0f0:	bl	0x10000ad40
1025df0f4:	adrp	x3, 22993 ; 0x107fb0000
1025df0f8:	add	x3, x3, #0x428
1025df0fc:	str	x3, [x0]
1025df100:	adrp	x27, 40147 ; 0x10c2b2000
1025df104:	ldr	w3, [x27, #0x360]
1025df108:	cbnz	w3, 0x1025df114
1025df10c:	ldr	x4, [sp, #0x348]
1025df110:	b	0x1025df124
1025df114:	ldr	x3, [x0, #0x8]
1025df118:	bl	0x100091de0
1025df11c:	ldr	x4, [sp, #0x348]
1025df120:	stp	x4, x3, [x25]
1025df124:	str	x4, [x0, #0x8]
1025df128:	ldr	x1, [sp, #0x360]
1025df12c:	ldr	x2, [sp, #0x188]
1025df130:	ldr	x4, [sp, #0x300]
1025df134:	ldp	x0, x4, [x4, #0x130]
1025df138:	nop
1025df13c:	nop
1025df140:	ldr	x5, [sp, #0x568]
1025df144:	ldrb	w6, [x5]
1025df148:	tbz	w6, #0x0, 0x1025df180
1025df14c:	cbz	x4, 0x1025df180
1025df150:	str	x0, [sp, #0x1b0]
1025df154:	str	x4, [sp, #0x70]
1025df158:	mov	x6, xzr
1025df15c:	b	0x1025df308
1025df160:	ldp	x0, x1, [sp, #0x190]
1025df164:	ldr	x2, [sp, #0x368]
1025df168:	ldr	x5, [sp, #0x140]
1025df16c:	add	x6, x5, #0x1
1025df170:	ldrb	w4, [sp, #0x5f]
1025df174:	mov	x3, x0
1025df178:	ldrb	w0, [sp, #0x5e]
1025df17c:	b	0x1025dd418
1025df180:	ldr	x0, [sp, #0x588]
1025df184:	cbz	x0, 0x1025df190
1025df188:	ldr	x4, [x0, #0x28]
1025df18c:	b	0x1025df194
1025df190:	mov	x4, xzr
1025df194:	cbz	x4, 0x1025df1b0
1025df198:	ldrb	w4, [x4, #0x24]
1025df19c:	tbz	w4, #0x0, 0x1025df1b0
1025df1a0:	ldr	x4, [sp, #0xc8]
1025df1a4:	cbz	x4, 0x1025df1b0
1025df1a8:	mov	x6, xzr
1025df1ac:	b	0x1025df26c
1025df1b0:	mov	x0, #0x28
1025df1b4:	adrp	x1, 25055 ; 0x1087be000
1025df1b8:	add	x1, x1, #0xfb0
1025df1bc:	orr	x2, xzr, #0x1
1025df1c0:	bl	0x100022750
1025df1c4:	ldp	x4, x3, [sp, #0x180]
1025df1c8:	stp	x3, x4, [x0, #0x8]
1025df1cc:	adrp	x27, 40147 ; 0x10c2b2000
1025df1d0:	ldr	w3, [x27, #0x360]
1025df1d4:	cbnz	w3, 0x1025df1e0
1025df1d8:	ldr	x5, [sp, #0x360]
1025df1dc:	b	0x1025df1ec
1025df1e0:	bl	0x100091dd0
1025df1e4:	ldr	x5, [sp, #0x360]
1025df1e8:	str	x5, [x25]
1025df1ec:	str	x5, [x0]
1025df1f0:	ldr	x5, [sp, #0x198]
1025df1f4:	add	x1, x5, #0x1
1025df1f8:	adrp	x5, 3325 ; 0x1032dc000
1025df1fc:	add	x5, x5, #0x228
1025df200:	mov	x6, #0x5
1025df204:	stp	x5, x6, [x0, #0x18]
1025df208:	ldr	x2, [sp, #0x190]
1025df20c:	cmp	x2, x1
1025df210:	b.lo	0x1025df21c
1025df214:	ldr	x3, [sp, #0x368]
1025df218:	b	0x1025df23c
1025df21c:	str	x0, [sp, #0x218]
1025df220:	ldr	x0, [sp, #0x368]
1025df224:	orr	x3, xzr, #0x1
1025df228:	adrp	x4, 22299 ; 0x107cfa000
1025df22c:	add	x4, x4, #0xef8
1025df230:	bl	0x10008c680
1025df234:	mov	x3, x0
1025df238:	ldr	x0, [sp, #0x218]
1025df23c:	sub	x4, x1, #0x1
1025df240:	adrp	x27, 40147 ; 0x10c2b2000
1025df244:	ldr	w5, [x27, #0x360]
1025df248:	cbz	w5, 0x1025df258
1025df24c:	ldr	x5, [x3, x4, lsl #3]
1025df250:	bl	0x100091de0
1025df254:	stp	x0, x5, [x25]
1025df258:	str	x0, [x3, x4, lsl #3]
1025df25c:	mov	x0, x2
1025df260:	mov	x2, x3
1025df264:	b	0x1025df168
1025df268:	add	x6, x6, #0x1
1025df26c:	cmp	x6, x2
1025df270:	b.ge	0x1025df2b8
1025df274:	ldr	x7, [x1, x6, lsl #3]
1025df278:	ldrb	w8, [x7, #0x48]
1025df27c:	tbnz	w8, #0x0, 0x1025df268
1025df280:	ldr	x8, [sp, #0xd0]
1025df284:	stp	x4, x8, [x7, #0x58]
1025df288:	adrp	x27, 40147 ; 0x10c2b2000
1025df28c:	ldr	w9, [x27, #0x360]
1025df290:	cbnz	w9, 0x1025df29c
1025df294:	ldr	x10, [sp, #0x268]
1025df298:	b	0x1025df2b0
1025df29c:	ldr	x9, [x7, #0x50]
1025df2a0:	bl	0x100091de0
1025df2a4:	ldr	x10, [sp, #0x268]
1025df2a8:	stp	x10, x9, [x25]
1025df2ac:	cmp	x6, x2
1025df2b0:	str	x10, [x7, #0x50]
1025df2b4:	b	0x1025df2c0
1025df2b8:	ldr	x8, [sp, #0xd0]
1025df2bc:	ldr	x10, [sp, #0x268]
1025df2c0:	b.lt	0x1025df1b0
1025df2c4:	ldr	x6, [x1]
1025df2c8:	stp	x4, x8, [x6, #0x58]
1025df2cc:	adrp	x27, 40147 ; 0x10c2b2000
1025df2d0:	ldr	w4, [x27, #0x360]
1025df2d4:	cbz	w4, 0x1025df2e4
1025df2d8:	ldr	x4, [x6, #0x50]
1025df2dc:	bl	0x100091de0
1025df2e0:	stp	x10, x4, [x25]
1025df2e4:	str	x10, [x6, #0x50]
1025df2e8:	b	0x1025df1b0
1025df2ec:	str	x4, [x0, #0x8]
1025df2f0:	ldr	x3, [sp, #0x178]
1025df2f4:	add	x6, x3, #0x1
1025df2f8:	ldr	x0, [sp, #0x1b0]
1025df2fc:	ldr	x1, [sp, #0x360]
1025df300:	ldr	x2, [sp, #0x188]
1025df304:	ldr	x4, [sp, #0x70]
1025df308:	cmp	x6, x2
1025df30c:	b.ge	0x1025df180
1025df310:	str	x6, [sp, #0x178]
1025df314:	ldr	x3, [x1, x6, lsl #3]
1025df318:	str	x3, [sp, #0x2a8]
1025df31c:	ldr	x5, [x3, #0x80]
1025df320:	cbnz	x5, 0x1025df358
1025df324:	bl	0x1000876c0
1025df328:	adrp	x27, 40147 ; 0x10c2b2000
1025df32c:	ldr	w1, [x27, #0x360]
1025df330:	cbnz	w1, 0x1025df33c
1025df334:	ldr	x2, [sp, #0x2a8]
1025df338:	b	0x1025df34c
1025df33c:	ldr	x2, [sp, #0x2a8]
1025df340:	ldr	x3, [x2, #0x80]
1025df344:	bl	0x100091de0
1025df348:	stp	x0, x3, [x25]
1025df34c:	str	x0, [x2, #0x80]
1025df350:	ldr	x0, [sp, #0x1b0]
1025df354:	ldr	x4, [sp, #0x70]
1025df358:	mov	x1, x4
1025df35c:	bl	0x100086fc0
1025df360:	str	x0, [sp, #0x348]
1025df364:	ldr	x2, [sp, #0x2a8]
1025df368:	ldr	x1, [x2, #0x80]
1025df36c:	adrp	x0, 23427 ; 0x108162000
1025df370:	add	x0, x0, #0xe40
1025df374:	adrp	x2, 3306 ; 0x1032c9000
1025df378:	add	x2, x2, #0xc5c
1025df37c:	orr	x3, xzr, #0x2
1025df380:	bl	0x10000ad40
1025df384:	adrp	x2, 24093 ; 0x1083fc000
1025df388:	add	x2, x2, #0xdc8
1025df38c:	str	x2, [x0]
1025df390:	adrp	x27, 40147 ; 0x10c2b2000
1025df394:	ldr	w2, [x27, #0x360]
1025df398:	cbnz	w2, 0x1025df3a4
1025df39c:	ldr	x4, [sp, #0x348]
1025df3a0:	b	0x1025df2ec
1025df3a4:	ldr	x3, [x0, #0x8]
1025df3a8:	bl	0x100091de0
1025df3ac:	ldr	x4, [sp, #0x348]
1025df3b0:	stp	x4, x3, [x25]
1025df3b4:	b	0x1025df2ec
1025df3b8:	str	x0, [x5, x4, lsl #3]
1025df3bc:	ldr	x7, [sp, #0x140]
1025df3c0:	add	x0, x7, #0x1
1025df3c4:	mov	x4, x3
1025df3c8:	mov	x3, x1
1025df3cc:	mov	x1, x5
1025df3d0:	str	x0, [sp, #0x140]
1025df3d4:	strb	w4, [sp, #0x5e]
1025df3d8:	ldr	x5, [sp, #0x5a8]
1025df3dc:	cmp	x5, x0
1025df3e0:	b.le	0x1025df654
1025df3e4:	ldr	x6, [sp, #0x5a0]
1025df3e8:	ldr	x7, [x6, x0, lsl #3]
1025df3ec:	ldrsw	x8, [x7, #0x18]
1025df3f0:	cmp	w8, #0x4
1025df3f4:	b.ne	0x1025df654
1025df3f8:	str	x7, [sp, #0x310]
1025df3fc:	str	x2, [sp, #0x108]
1025df400:	str	x3, [sp, #0xf0]
1025df404:	str	x1, [sp, #0x288]
1025df408:	ldp	x2, x3, [x7, #0x58]
1025df40c:	adrp	x0, 23431 ; 0x108166000
1025df410:	add	x0, x0, #0xad0
1025df414:	add	x1, sp, #0x510
1025df418:	bl	0x10000aaa0
1025df41c:	ldp	x4, x2, [x0]
1025df420:	tbz	w1, #0x0, 0x1025df5ec
1025df424:	ldr	x0, [sp, #0x310]
1025df428:	ldr	x5, [x0, #0x30]
1025df42c:	cbz	x5, 0x1025df43c
1025df430:	adrp	x1, 27126 ; 0x108fd5000
1025df434:	add	x1, x1, #0xcd8
1025df438:	b	0x1025df444
1025df43c:	adrp	x1, 27126 ; 0x108fd5000
1025df440:	add	x1, x1, #0xcd0
1025df444:	ldr	x5, [x1]
1025df448:	ldr	x3, [sp, #0x588]
1025df44c:	mov	x26, x1
1025df450:	mov	x1, x4
1025df454:	blr	x5
1025df458:	cbnz	x1, 0x1025df5c8
1025df45c:	str	x0, [sp, #0x250]
1025df460:	ldr	x5, [sp, #0x310]
1025df464:	ldr	x6, [x5, #0x148]
1025df468:	cbz	x6, 0x1025df510
1025df46c:	ldr	x3, [x0, #0x80]
1025df470:	cbnz	x3, 0x1025df4a4
1025df474:	bl	0x1000876c0
1025df478:	adrp	x27, 40147 ; 0x10c2b2000
1025df47c:	ldr	w1, [x27, #0x360]
1025df480:	cbnz	w1, 0x1025df48c
1025df484:	ldr	x3, [sp, #0x250]
1025df488:	b	0x1025df49c
1025df48c:	ldr	x3, [sp, #0x250]
1025df490:	ldr	x4, [x3, #0x80]
1025df494:	bl	0x100091de0
1025df498:	stp	x0, x4, [x25]
1025df49c:	str	x0, [x3, #0x80]
1025df4a0:	ldr	x5, [sp, #0x310]
1025df4a4:	ldp	x0, x1, [x5, #0x140]
1025df4a8:	ldr	x2, [x5, #0x150]
1025df4ac:	bl	0x100087060
1025df4b0:	str	x0, [sp, #0x348]
1025df4b4:	ldr	x3, [sp, #0x250]
1025df4b8:	ldr	x1, [x3, #0x80]
1025df4bc:	adrp	x0, 23427 ; 0x108162000
1025df4c0:	add	x0, x0, #0xe40
1025df4c4:	adrp	x2, 3500 ; 0x10338b000
1025df4c8:	add	x2, x2, #0x8da
1025df4cc:	mov	x3, #0xd
1025df4d0:	bl	0x10000ad40
1025df4d4:	adrp	x3, 22993 ; 0x107fb0000
1025df4d8:	add	x3, x3, #0x428
1025df4dc:	str	x3, [x0]
1025df4e0:	adrp	x27, 40147 ; 0x10c2b2000
1025df4e4:	ldr	w3, [x27, #0x360]
1025df4e8:	cbnz	w3, 0x1025df4f4
1025df4ec:	ldr	x6, [sp, #0x348]
1025df4f0:	b	0x1025df504
1025df4f4:	ldr	x5, [x0, #0x8]
1025df4f8:	bl	0x100091de0
1025df4fc:	ldr	x6, [sp, #0x348]
1025df500:	stp	x6, x5, [x25]
1025df504:	str	x6, [x0, #0x8]
1025df508:	ldr	x0, [sp, #0x250]
1025df50c:	ldr	x5, [sp, #0x310]
1025df510:	str	x0, [sp, #0x3f0]
1025df514:	ldp	x5, x1, [x5, #0x130]
1025df518:	nop
1025df51c:	ldr	x6, [sp, #0x568]
1025df520:	ldrb	w7, [x6]
1025df524:	tbz	w7, #0x0, 0x1025df53c
1025df528:	cbz	x1, 0x1025df53c
1025df52c:	str	x1, [sp, #0x68]
1025df530:	str	x5, [sp, #0x1a8]
1025df534:	mov	x2, xzr
1025df538:	b	0x1025df768
1025df53c:	ldr	x5, [sp, #0xf0]
1025df540:	add	x1, x5, #0x1
1025df544:	ldr	x2, [sp, #0x108]
1025df548:	cmp	x2, x1
1025df54c:	b.lo	0x1025df55c
1025df550:	ldr	x5, [sp, #0x288]
1025df554:	ldrb	w3, [sp, #0x5e]
1025df558:	b	0x1025df5a8
1025df55c:	cmp	x1, #0x4
1025df560:	b.gt	0x1025df588
1025df564:	ldrb	w3, [sp, #0x5e]
1025df568:	tbnz	w3, #0x0, 0x1025df588
1025df56c:	cbnz	x5, 0x1025df588
1025df570:	add	x5, sp, #0x370
1025df574:	stp	xzr, xzr, [x5]
1025df578:	stp	xzr, xzr, [x5, #0x10]
1025df57c:	orr	x2, xzr, #0x4
1025df580:	orr	x3, xzr, #0x1
1025df584:	b	0x1025df5a8
1025df588:	ldr	x0, [sp, #0x288]
1025df58c:	orr	x3, xzr, #0x1
1025df590:	adrp	x4, 22303 ; 0x107cfe000
1025df594:	add	x4, x4, #0xd60
1025df598:	bl	0x10008c680
1025df59c:	mov	x5, x0
1025df5a0:	ldrb	w3, [sp, #0x5e]
1025df5a4:	ldr	x0, [sp, #0x250]
1025df5a8:	sub	x4, x1, #0x1
1025df5ac:	adrp	x27, 40147 ; 0x10c2b2000
1025df5b0:	ldr	w7, [x27, #0x360]
1025df5b4:	cbz	w7, 0x1025df3b8
1025df5b8:	ldr	x7, [x5, x4, lsl #3]
1025df5bc:	bl	0x100091de0
1025df5c0:	stp	x0, x7, [x25]
1025df5c4:	b	0x1025df3b8
1025df5c8:	mov	x0, xzr
1025df5cc:	mov	x3, xzr
1025df5d0:	mov	x4, x1
1025df5d4:	mov	x5, x2
1025df5d8:	mov	x1, xzr
1025df5dc:	mov	x2, xzr
1025df5e0:	ldp	x29, x30, [sp, #-0x8]
1025df5e4:	add	sp, sp, #0x580
1025df5e8:	ret
1025df5ec:	add	x27, sp, #0x3f8
1025df5f0:	stp	xzr, xzr, [x27]
1025df5f4:	ldr	x2, [sp, #0x310]
1025df5f8:	ldp	x0, x1, [x2, #0x58]
1025df5fc:	bl	0x100086fc0
1025df600:	adrp	x2, 24093 ; 0x1083fc000
1025df604:	add	x2, x2, #0xdc8
1025df608:	add	x27, sp, #0x3f8
1025df60c:	stp	x2, x0, [x27]
1025df610:	orr	x0, xzr, #0x1
1025df614:	adrp	x1, 3783 ; 0x1034a6000
1025df618:	add	x1, x1, #0xafc
1025df61c:	orr	x2, xzr, #0x20
1025df620:	add	x3, sp, #0x3f8
1025df624:	mov	x4, x0
1025df628:	mov	x5, x0
1025df62c:	bl	0x100965a20
1025df630:	mov	x2, xzr
1025df634:	mov	x3, xzr
1025df638:	mov	x4, x0
1025df63c:	mov	x5, x1
1025df640:	mov	x0, xzr
1025df644:	mov	x1, xzr
1025df648:	ldp	x29, x30, [sp, #-0x8]
1025df64c:	add	sp, sp, #0x580
1025df650:	ret
1025df654:	add	x7, sp, #0x580
1025df658:	mov	x8, sp
1025df65c:	sub	x7, x7, x8
1025df660:	mov	x9, x1
1025df664:	sub	x9, x9, x8
1025df668:	cmp	x9, x7
1025df66c:	b.hs	0x1025df688
1025df670:	adrp	x0, 22303 ; 0x107cfe000
1025df674:	add	x0, x0, #0xd60
1025df678:	mov	x2, x3
1025df67c:	bl	0x100068870
1025df680:	mov	x3, x1
1025df684:	mov	x1, x0
1025df688:	str	x1, [sp, #0x360]
1025df68c:	stp	x2, x3, [sp, #0x180]
1025df690:	mov	x0, #0x28
1025df694:	adrp	x1, 25055 ; 0x1087be000
1025df698:	add	x1, x1, #0xfb0
1025df69c:	orr	x2, xzr, #0x1
1025df6a0:	bl	0x100022750
1025df6a4:	ldp	x4, x3, [sp, #0x180]
1025df6a8:	stp	x3, x4, [x0, #0x8]
1025df6ac:	adrp	x27, 40147 ; 0x10c2b2000
1025df6b0:	ldr	w3, [x27, #0x360]
1025df6b4:	cbnz	w3, 0x1025df6c0
1025df6b8:	ldr	x5, [sp, #0x360]
1025df6bc:	b	0x1025df6cc
1025df6c0:	bl	0x100091dd0
1025df6c4:	ldr	x5, [sp, #0x360]
1025df6c8:	str	x5, [x25]
1025df6cc:	str	x5, [x0]
1025df6d0:	ldr	x5, [sp, #0x198]
1025df6d4:	add	x1, x5, #0x1
1025df6d8:	adrp	x5, 3325 ; 0x1032dc000
1025df6dc:	add	x5, x5, #0x228
1025df6e0:	mov	x6, #0x5
1025df6e4:	stp	x5, x6, [x0, #0x18]
1025df6e8:	ldr	x2, [sp, #0x190]
1025df6ec:	cmp	x2, x1
1025df6f0:	b.lo	0x1025df6fc
1025df6f4:	ldr	x3, [sp, #0x368]
1025df6f8:	b	0x1025df71c
1025df6fc:	str	x0, [sp, #0x210]
1025df700:	ldr	x0, [sp, #0x368]
1025df704:	orr	x3, xzr, #0x1
1025df708:	adrp	x4, 22299 ; 0x107cfa000
1025df70c:	add	x4, x4, #0xef8
1025df710:	bl	0x10008c680
1025df714:	mov	x3, x0
1025df718:	ldr	x0, [sp, #0x210]
1025df71c:	sub	x4, x1, #0x1
1025df720:	adrp	x27, 40147 ; 0x10c2b2000
1025df724:	ldr	w5, [x27, #0x360]
1025df728:	cbz	w5, 0x1025df738
1025df72c:	ldr	x5, [x3, x4, lsl #3]
1025df730:	bl	0x100091de0
1025df734:	stp	x0, x5, [x25]
1025df738:	str	x0, [x3, x4, lsl #3]
1025df73c:	ldrb	w4, [sp, #0x5f]
1025df740:	ldr	x6, [sp, #0x140]
1025df744:	ldrb	w0, [sp, #0x5e]
1025df748:	mov	x5, x3
1025df74c:	mov	x3, x2
1025df750:	mov	x2, x5
1025df754:	b	0x1025dd418
1025df758:	str	x6, [x0, #0x8]
1025df75c:	ldr	x1, [sp, #0x68]
1025df760:	ldr	x5, [sp, #0x1a8]
1025df764:	orr	x2, xzr, #0x1
1025df768:	cmp	x2, #0x0
1025df76c:	b.gt	0x1025df814
1025df770:	ldr	x2, [sp, #0x3f0]
1025df774:	str	x2, [sp, #0x2a0]
1025df778:	ldr	x3, [x2, #0x80]
1025df77c:	cbnz	x3, 0x1025df7b4
1025df780:	bl	0x1000876c0
1025df784:	adrp	x27, 40147 ; 0x10c2b2000
1025df788:	ldr	w1, [x27, #0x360]
1025df78c:	cbnz	w1, 0x1025df798
1025df790:	ldr	x2, [sp, #0x2a0]
1025df794:	b	0x1025df7a8
1025df798:	ldr	x2, [sp, #0x2a0]
1025df79c:	ldr	x3, [x2, #0x80]
1025df7a0:	bl	0x100091de0
1025df7a4:	stp	x0, x3, [x25]
1025df7a8:	str	x0, [x2, #0x80]
1025df7ac:	ldr	x1, [sp, #0x68]
1025df7b0:	ldr	x5, [sp, #0x1a8]
1025df7b4:	mov	x0, x5
1025df7b8:	bl	0x100086fc0
1025df7bc:	str	x0, [sp, #0x348]
1025df7c0:	ldr	x2, [sp, #0x2a0]
1025df7c4:	ldr	x1, [x2, #0x80]
1025df7c8:	adrp	x0, 23427 ; 0x108162000
1025df7cc:	add	x0, x0, #0xe40
1025df7d0:	adrp	x2, 3306 ; 0x1032c9000
1025df7d4:	add	x2, x2, #0xc5c
1025df7d8:	orr	x3, xzr, #0x2
1025df7dc:	bl	0x10000ad40
1025df7e0:	adrp	x2, 24093 ; 0x1083fc000
1025df7e4:	add	x2, x2, #0xdc8
1025df7e8:	str	x2, [x0]
1025df7ec:	adrp	x27, 40147 ; 0x10c2b2000
1025df7f0:	ldr	w2, [x27, #0x360]
1025df7f4:	cbnz	w2, 0x1025df800
1025df7f8:	ldr	x6, [sp, #0x348]
1025df7fc:	b	0x1025df758
1025df800:	ldr	x5, [x0, #0x8]
1025df804:	bl	0x100091de0
1025df808:	ldr	x6, [sp, #0x348]
1025df80c:	stp	x6, x5, [x25]
1025df810:	b	0x1025df758
1025df814:	ldr	x0, [sp, #0x250]
1025df818:	b	0x1025df53c
1025df81c:	bl	0x1000920b0
1025df820:	nop
1025df824:	stp	x0, x1, [sp, #0x8]
1025df828:	stp	x2, x3, [sp, #0x18]
1025df82c:	stp	x4, x5, [sp, #0x28]
1025df830:	stp	x6, x7, [sp, #0x38]
1025df834:	stp	x8, x9, [sp, #0x48]
1025df838:	stp	x10, x11, [sp, #0x58]
1025df83c:	stp	x12, x13, [sp, #0x68]
1025df840:	stp	x14, x15, [sp, #0x78]
1025df844:	mov	x3, x30
1025df848:	bl	0x10008fe50
1025df84c:	ldp	x0, x1, [sp, #0x8]
1025df850:	ldp	x2, x3, [sp, #0x18]
1025df854:	ldp	x4, x5, [sp, #0x28]
1025df858:	ldp	x6, x7, [sp, #0x38]
1025df85c:	ldp	x8, x9, [sp, #0x48]
1025df860:	ldp	x10, x11, [sp, #0x58]
1025df864:	ldp	x12, x13, [sp, #0x68]
1025df868:	ldp	x14, x15, [sp, #0x78]
1025df86c:	b	0x1025dd310

# ====== 0x1025df870  google3/third_party/jetski/model_api/backends/components/genairequest/genairequest.toGenaiThinkingLevel ======
1025df870:	ldr	x16, [x28, #0x10]
1025df874:	cmp	sp, x16
1025df878:	b.ls	0x1025df9d8
1025df87c:	str	x30, [sp, #-0x50]!
1025df880:	stur	x29, [sp, #-0x8]
1025df884:	sub	x29, sp, #0x8
1025df888:	cmp	w0, #0x3
1025df88c:	b.gt	0x1025df908
1025df890:	cmp	w0, #0x1
1025df894:	b.eq	0x1025df8e8
1025df898:	cmp	w0, #0x2
1025df89c:	b.eq	0x1025df8c8
1025df8a0:	cmp	w0, #0x3
1025df8a4:	b.ne	0x1025df968
1025df8a8:	adrp	x0, 3314 ; 0x1032d1000
1025df8ac:	add	x0, x0, #0xfe7
1025df8b0:	orr	x1, xzr, #0x4
1025df8b4:	mov	x2, xzr
1025df8b8:	mov	x3, xzr
1025df8bc:	ldur	x29, [sp, #-0x8]
1025df8c0:	ldr	x30, [sp], #0x50
1025df8c4:	ret
1025df8c8:	adrp	x0, 3338 ; 0x1032e9000
1025df8cc:	add	x0, x0, #0x426
1025df8d0:	orr	x1, xzr, #0x6
1025df8d4:	mov	x2, xzr
1025df8d8:	mov	x3, xzr
1025df8dc:	ldur	x29, [sp, #-0x8]
1025df8e0:	ldr	x30, [sp], #0x50
1025df8e4:	ret
1025df8e8:	adrp	x0, 3308 ; 0x1032cb000
1025df8ec:	add	x0, x0, #0x89a
1025df8f0:	orr	x1, xzr, #0x3
1025df8f4:	mov	x2, xzr
1025df8f8:	mov	x3, xzr
1025df8fc:	ldur	x29, [sp, #-0x8]
1025df900:	ldr	x30, [sp], #0x50
1025df904:	ret
1025df908:	cmp	w0, #0x5
1025df90c:	b.gt	0x1025df938
1025df910:	cmp	w0, #0x4
1025df914:	b.ne	0x1025df940
1025df918:	adrp	x0, 3356 ; 0x1032fb000
1025df91c:	add	x0, x0, #0x2d
1025df920:	orr	x1, xzr, #0x7
1025df924:	mov	x2, xzr
1025df928:	mov	x3, xzr
1025df92c:	ldur	x29, [sp, #-0x8]
1025df930:	ldr	x30, [sp], #0x50
1025df934:	ret
1025df938:	cmp	w0, #0x64
1025df93c:	b.ne	0x1025df960
1025df940:	adrp	x0, 3425 ; 0x103340000
1025df944:	add	x0, x0, #0xa7e
1025df948:	mov	x1, #0xa
1025df94c:	mov	x2, xzr
1025df950:	mov	x3, xzr
1025df954:	ldur	x29, [sp, #-0x8]
1025df958:	ldr	x30, [sp], #0x50
1025df95c:	ret
1025df960:	cmp	w0, #0xc8
1025df964:	b.eq	0x1025df9b8
1025df968:	stp	xzr, xzr, [sp, #0x38]
1025df96c:	bl	0x10001dac0
1025df970:	adrp	x1, 24093 ; 0x1083fc000
1025df974:	add	x1, x1, #0xf08
1025df978:	stp	x1, x0, [sp, #0x38]
1025df97c:	orr	x0, xzr, #0x1
1025df980:	adrp	x1, 3769 ; 0x103498000
1025df984:	add	x1, x1, #0x6e
1025df988:	orr	x2, xzr, #0x1e
1025df98c:	add	x3, sp, #0x38
1025df990:	mov	x4, x0
1025df994:	mov	x5, x0
1025df998:	bl	0x100965a20
1025df99c:	mov	x2, x0
1025df9a0:	mov	x3, x1
1025df9a4:	mov	x0, xzr
1025df9a8:	mov	x1, xzr
1025df9ac:	ldur	x29, [sp, #-0x8]
1025df9b0:	ldr	x30, [sp], #0x50
1025df9b4:	ret
1025df9b8:	adrp	x0, 3308 ; 0x1032cb000
1025df9bc:	add	x0, x0, #0xc63
1025df9c0:	orr	x1, xzr, #0x3
1025df9c4:	mov	x2, xzr
1025df9c8:	mov	x3, xzr
1025df9cc:	ldur	x29, [sp, #-0x8]
1025df9d0:	ldr	x30, [sp], #0x50
1025df9d4:	ret
1025df9d8:	str	w0, [sp, #0x8]
1025df9dc:	mov	x3, x30
1025df9e0:	bl	0x10008fe50
1025df9e4:	ldrsw	x0, [sp, #0x8]
1025df9e8:	b	0x1025df870
1025df9ec:	udf	#0x0

# ====== 0x1025df9f0  google3/third_party/jetski/model_api/backends/components/genairequest/genairequest.paramsToSchema ======
1025df9f0:	ldr	x16, [x28, #0x10]
1025df9f4:	cmp	sp, x16
1025df9f8:	b.ls	0x1025dfadc
1025df9fc:	str	x30, [sp, #-0x70]!
1025dfa00:	stur	x29, [sp, #-0x8]
1025dfa04:	sub	x29, sp, #0x8
1025dfa08:	stp	x0, x1, [sp, #0x78]
1025dfa0c:	orr	x0, xzr, #0x8
1025dfa10:	adrp	x1, 22304 ; 0x107cff000
1025dfa14:	add	x1, x1, #0xab0
1025dfa18:	orr	x2, xzr, #0x1
1025dfa1c:	bl	0x100021ac0
1025dfa20:	str	x0, [sp, #0x60]
1025dfa24:	mov	x0, xzr
1025dfa28:	ldp	x1, x2, [sp, #0x78]
1025dfa2c:	bl	0x10006c490
1025dfa30:	adrp	x3, 26968 ; 0x108f37000
1025dfa34:	add	x3, x3, #0xd08
1025dfa38:	adrp	x4, 39924 ; 0x10c1d3000
1025dfa3c:	add	x4, x4, #0x7e0
1025dfa40:	stp	x3, x4, [sp, #0x50]
1025dfa44:	adrp	x3, 21902 ; 0x107b6d000
1025dfa48:	add	x3, x3, #0xef8
1025dfa4c:	ldr	x4, [sp, #0x60]
1025dfa50:	add	x5, sp, #0x50
1025dfa54:	orr	x6, xzr, #0x1
1025dfa58:	mov	x7, x6
1025dfa5c:	bl	0x10021d2d0
1025dfa60:	cbnz	x0, 0x1025dfaa8
1025dfa64:	ldr	x1, [sp, #0x60]
1025dfa68:	ldr	x0, [x1]
1025dfa6c:	bl	0x1025dfaf0
1025dfa70:	cbz	x0, 0x1025dfa8c
1025dfa74:	mov	x2, x1
1025dfa78:	mov	x1, x0
1025dfa7c:	mov	x0, xzr
1025dfa80:	ldur	x29, [sp, #-0x8]
1025dfa84:	ldr	x30, [sp], #0x70
1025dfa88:	ret
1025dfa8c:	ldr	x3, [sp, #0x60]
1025dfa90:	ldr	x0, [x3]
1025dfa94:	mov	x1, xzr
1025dfa98:	mov	x2, xzr
1025dfa9c:	ldur	x29, [sp, #-0x8]
1025dfaa0:	ldr	x30, [sp], #0x70
1025dfaa4:	ret
1025dfaa8:	mov	x2, x1
1025dfaac:	adrp	x3, 3778 ; 0x1034a1000
1025dfab0:	add	x3, x3, #0x162
1025dfab4:	orr	x4, xzr, #0x1f
1025dfab8:	mov	x1, x0
1025dfabc:	orr	x0, xzr, #0x1
1025dfac0:	bl	0x100965df0
1025dfac4:	mov	x2, x1
1025dfac8:	mov	x1, x0
1025dfacc:	mov	x0, xzr
1025dfad0:	ldur	x29, [sp, #-0x8]
1025dfad4:	ldr	x30, [sp], #0x70
1025dfad8:	ret
1025dfadc:	stp	x0, x1, [sp, #0x8]
1025dfae0:	mov	x3, x30
1025dfae4:	bl	0x10008fe50
1025dfae8:	ldp	x0, x1, [sp, #0x8]
1025dfaec:	b	0x1025df9f0

# ====== 0x1025dfaf0  google3/third_party/jetski/model_api/backends/components/genairequest/genairequest.normalizeSchemaTypes ======
1025dfaf0:	ldr	x16, [x28, #0x10]
1025dfaf4:	sub	x17, sp, #0x70
1025dfaf8:	cmp	x17, x16
1025dfafc:	b.ls	0x1025e0078
1025dfb00:	str	x30, [sp, #-0xf0]!
1025dfb04:	stur	x29, [sp, #-0x8]
1025dfb08:	sub	x29, sp, #0x8
1025dfb0c:	cbz	x0, 0x1025dfed0
1025dfb10:	str	x0, [sp, #0xf8]
1025dfb14:	ldp	x0, x1, [x0, #0x118]
1025dfb18:	bl	0x100131420
1025dfb1c:	cmp	x1, #0x5
1025dfb20:	b.gt	0x1025dfbd0
1025dfb24:	cmp	x1, #0x4
1025dfb28:	b.ne	0x1025dfb74
1025dfb2c:	ldr	w3, [x0]
1025dfb30:	mov	x4, #0x756e
1025dfb34:	movk	x4, #0x6c6c, lsl #16
1025dfb38:	cmp	w3, w4
1025dfb3c:	b.ne	0x1025dfe0c
1025dfb40:	orr	x3, xzr, #0x4
1025dfb44:	ldr	x4, [sp, #0xf8]
1025dfb48:	str	x3, [x4, #0x120]
1025dfb4c:	adrp	x27, 40147 ; 0x10c2b2000
1025dfb50:	ldr	w3, [x27, #0x360]
1025dfb54:	cbz	w3, 0x1025dfb64
1025dfb58:	ldr	x3, [x4, #0x118]
1025dfb5c:	bl	0x100091dd0
1025dfb60:	str	x3, [x25]
1025dfb64:	adrp	x3, 3315 ; 0x1032d2000
1025dfb68:	add	x3, x3, #0x1d3
1025dfb6c:	str	x3, [x4, #0x118]
1025dfb70:	b	0x1025dfe1c
1025dfb74:	cmp	x1, #0x5
1025dfb78:	b.ne	0x1025dfe0c
1025dfb7c:	ldr	w3, [x0]
1025dfb80:	mov	x4, #0x7261
1025dfb84:	movk	x4, #0x6172, lsl #16
1025dfb88:	cmp	w3, w4
1025dfb8c:	b.ne	0x1025dfe0c
1025dfb90:	ldrb	w3, [x0, #0x4]
1025dfb94:	cmp	w3, #0x79
1025dfb98:	b.ne	0x1025dfe0c
1025dfb9c:	mov	x3, #0x5
1025dfba0:	ldr	x4, [sp, #0xf8]
1025dfba4:	str	x3, [x4, #0x120]
1025dfba8:	adrp	x27, 40147 ; 0x10c2b2000
1025dfbac:	ldr	w5, [x27, #0x360]
1025dfbb0:	cbz	w5, 0x1025dfbc0
1025dfbb4:	ldr	x5, [x4, #0x118]
1025dfbb8:	bl	0x100091dd0
1025dfbbc:	str	x5, [x25]
1025dfbc0:	adrp	x5, 3325 ; 0x1032dc000
1025dfbc4:	add	x5, x5, #0x70f
1025dfbc8:	str	x5, [x4, #0x118]
1025dfbcc:	b	0x1025dfe1c
1025dfbd0:	cmp	x1, #0x6
1025dfbd4:	b.ne	0x1025dfcd8
1025dfbd8:	ldr	w3, [x0]
1025dfbdc:	mov	x4, #0x756e
1025dfbe0:	movk	x4, #0x626d, lsl #16
1025dfbe4:	cmp	w3, w4
1025dfbe8:	b.ne	0x1025dfc30
1025dfbec:	ldrh	w4, [x0, #0x4]
1025dfbf0:	mov	x5, #0x7265
1025dfbf4:	cmp	w4, w5
1025dfbf8:	b.ne	0x1025dfc30
1025dfbfc:	orr	x3, xzr, #0x6
1025dfc00:	ldr	x4, [sp, #0xf8]
1025dfc04:	str	x3, [x4, #0x120]
1025dfc08:	adrp	x27, 40147 ; 0x10c2b2000
1025dfc0c:	ldr	w5, [x27, #0x360]
1025dfc10:	cbz	w5, 0x1025dfc20
1025dfc14:	ldr	x5, [x4, #0x118]
1025dfc18:	bl	0x100091dd0
1025dfc1c:	str	x5, [x25]
1025dfc20:	adrp	x5, 3338 ; 0x1032e9000
1025dfc24:	add	x5, x5, #0xe58
1025dfc28:	str	x5, [x4, #0x118]
1025dfc2c:	b	0x1025dfe1c
1025dfc30:	mov	x4, #0x626f
1025dfc34:	movk	x4, #0x656a, lsl #16
1025dfc38:	cmp	w3, w4
1025dfc3c:	b.ne	0x1025dfc84
1025dfc40:	ldrh	w4, [x0, #0x4]
1025dfc44:	mov	x5, #0x7463
1025dfc48:	cmp	w4, w5
1025dfc4c:	b.ne	0x1025dfc84
1025dfc50:	orr	x3, xzr, #0x6
1025dfc54:	ldr	x4, [sp, #0xf8]
1025dfc58:	str	x3, [x4, #0x120]
1025dfc5c:	adrp	x27, 40147 ; 0x10c2b2000
1025dfc60:	ldr	w5, [x27, #0x360]
1025dfc64:	cbz	w5, 0x1025dfc74
1025dfc68:	ldr	x5, [x4, #0x118]
1025dfc6c:	bl	0x100091dd0
1025dfc70:	str	x5, [x25]
1025dfc74:	adrp	x5, 3338 ; 0x1032e9000
1025dfc78:	add	x5, x5, #0xe5e
1025dfc7c:	str	x5, [x4, #0x118]
1025dfc80:	b	0x1025dfe1c
1025dfc84:	mov	x4, #0x7473
1025dfc88:	movk	x4, #0x6972, lsl #16
1025dfc8c:	cmp	w3, w4
1025dfc90:	b.ne	0x1025dfe0c
1025dfc94:	ldrh	w3, [x0, #0x4]
1025dfc98:	mov	x4, #0x676e
1025dfc9c:	cmp	w3, w4
1025dfca0:	b.ne	0x1025dfe0c
1025dfca4:	orr	x3, xzr, #0x6
1025dfca8:	ldr	x4, [sp, #0xf8]
1025dfcac:	str	x3, [x4, #0x120]
1025dfcb0:	adrp	x27, 40147 ; 0x10c2b2000
1025dfcb4:	ldr	w5, [x27, #0x360]
1025dfcb8:	cbz	w5, 0x1025dfcc8
1025dfcbc:	ldr	x5, [x4, #0x118]
1025dfcc0:	bl	0x100091dd0
1025dfcc4:	str	x5, [x25]
1025dfcc8:	adrp	x5, 3338 ; 0x1032e9000
1025dfccc:	add	x5, x5, #0xe52
1025dfcd0:	str	x5, [x4, #0x118]
1025dfcd4:	b	0x1025dfe1c
1025dfcd8:	cmp	x1, #0x7
1025dfcdc:	b.ne	0x1025dfda4
1025dfce0:	ldr	w3, [x0]
1025dfce4:	mov	x4, #0x6f62
1025dfce8:	movk	x4, #0x6c6f, lsl #16
1025dfcec:	cmp	w3, w4
1025dfcf0:	b.ne	0x1025dfd44
1025dfcf4:	ldrh	w4, [x0, #0x4]
1025dfcf8:	mov	x5, #0x6165
1025dfcfc:	cmp	w4, w5
1025dfd00:	b.ne	0x1025dfd44
1025dfd04:	ldrb	w4, [x0, #0x6]
1025dfd08:	cmp	w4, #0x6e
1025dfd0c:	b.ne	0x1025dfd44
1025dfd10:	orr	x3, xzr, #0x7
1025dfd14:	ldr	x4, [sp, #0xf8]
1025dfd18:	str	x3, [x4, #0x120]
1025dfd1c:	adrp	x27, 40147 ; 0x10c2b2000
1025dfd20:	ldr	w3, [x27, #0x360]
1025dfd24:	cbz	w3, 0x1025dfd34
1025dfd28:	ldr	x3, [x4, #0x118]
1025dfd2c:	bl	0x100091dd0
1025dfd30:	str	x3, [x25]
1025dfd34:	adrp	x3, 3356 ; 0x1032fb000
1025dfd38:	add	x3, x3, #0x42
1025dfd3c:	str	x3, [x4, #0x118]
1025dfd40:	b	0x1025dfe1c
1025dfd44:	mov	x4, #0x6e69
1025dfd48:	movk	x4, #0x6574, lsl #16
1025dfd4c:	cmp	w3, w4
1025dfd50:	b.ne	0x1025dfe0c
1025dfd54:	ldrh	w3, [x0, #0x4]
1025dfd58:	mov	x4, #0x6567
1025dfd5c:	cmp	w3, w4
1025dfd60:	b.ne	0x1025dfe0c
1025dfd64:	ldrb	w3, [x0, #0x6]
1025dfd68:	cmp	w3, #0x72
1025dfd6c:	b.ne	0x1025dfe0c
1025dfd70:	orr	x3, xzr, #0x7
1025dfd74:	ldr	x4, [sp, #0xf8]
1025dfd78:	str	x3, [x4, #0x120]
1025dfd7c:	adrp	x27, 40147 ; 0x10c2b2000
1025dfd80:	ldr	w3, [x27, #0x360]
1025dfd84:	cbz	w3, 0x1025dfd94
1025dfd88:	ldr	x3, [x4, #0x118]
1025dfd8c:	bl	0x100091dd0
1025dfd90:	str	x3, [x25]
1025dfd94:	adrp	x3, 3356 ; 0x1032fb000
1025dfd98:	add	x3, x3, #0x3b
1025dfd9c:	str	x3, [x4, #0x118]
1025dfda0:	b	0x1025dfe1c
1025dfda4:	cmp	x1, #0x10
1025dfda8:	b.ne	0x1025dfe0c
1025dfdac:	ldp	x3, x4, [x0]
1025dfdb0:	mov	x5, #0x7974
1025dfdb4:	movk	x5, #0x6570, lsl #16
1025dfdb8:	movk	x5, #0x755f, lsl #32
1025dfdbc:	movk	x5, #0x736e, lsl #48
1025dfdc0:	cmp	x3, x5
1025dfdc4:	b.ne	0x1025dfe0c
1025dfdc8:	mov	x3, #0x6570
1025dfdcc:	movk	x3, #0x6963, lsl #16
1025dfdd0:	movk	x3, #0x6966, lsl #32
1025dfdd4:	movk	x3, #0x6465, lsl #48
1025dfdd8:	cmp	x4, x3
1025dfddc:	b.ne	0x1025dfe0c
1025dfde0:	ldr	x3, [sp, #0xf8]
1025dfde4:	str	xzr, [x3, #0x120]
1025dfde8:	adrp	x27, 40147 ; 0x10c2b2000
1025dfdec:	ldr	w4, [x27, #0x360]
1025dfdf0:	cbz	w4, 0x1025dfe00
1025dfdf4:	ldr	x4, [x3, #0x118]
1025dfdf8:	bl	0x100091dd0
1025dfdfc:	str	x4, [x25]
1025dfe00:	str	xzr, [x3, #0x118]
1025dfe04:	mov	x4, x3
1025dfe08:	b	0x1025dfe1c
1025dfe0c:	ldr	x3, [sp, #0xf8]
1025dfe10:	ldr	x4, [x3, #0x120]
1025dfe14:	cbnz	x4, 0x1025dfe8c
1025dfe18:	mov	x4, x3
1025dfe1c:	ldr	x3, [x4, #0x70]
1025dfe20:	cbz	x3, 0x1025dfe68
1025dfe24:	ldr	x1, [x4, #0x120]
1025dfe28:	cbnz	x1, 0x1025dfe58
1025dfe2c:	mov	x1, #0x5
1025dfe30:	str	x1, [x4, #0x120]
1025dfe34:	adrp	x27, 40147 ; 0x10c2b2000
1025dfe38:	ldr	w1, [x27, #0x360]
1025dfe3c:	cbz	w1, 0x1025dfe4c
1025dfe40:	ldr	x1, [x4, #0x118]
1025dfe44:	bl	0x100091dd0
1025dfe48:	str	x1, [x25]
1025dfe4c:	adrp	x1, 3325 ; 0x1032dc000
1025dfe50:	add	x1, x1, #0x70f
1025dfe54:	str	x1, [x4, #0x118]
1025dfe58:	ldr	x0, [x4, #0x70]
1025dfe5c:	bl	0x1025dfaf0
1025dfe60:	cbnz	x0, 0x1025dfe80
1025dfe64:	ldr	x4, [sp, #0xf8]
1025dfe68:	ldp	x3, x5, [x4]
1025dfe6c:	cbz	x5, 0x1025dfee4
1025dfe70:	str	x5, [sp, #0x48]
1025dfe74:	str	x3, [sp, #0x60]
1025dfe78:	mov	x0, xzr
1025dfe7c:	b	0x1025e004c
1025dfe80:	ldur	x29, [sp, #-0x8]
1025dfe84:	ldr	x30, [sp], #0xf0
1025dfe88:	ret
1025dfe8c:	stp	xzr, xzr, [sp, #0x78]
1025dfe90:	ldp	x0, x1, [x3, #0x118]
1025dfe94:	bl	0x100086fc0
1025dfe98:	adrp	x2, 24098 ; 0x108401000
1025dfe9c:	add	x2, x2, #0x648
1025dfea0:	stp	x2, x0, [sp, #0x78]
1025dfea4:	orr	x0, xzr, #0x1
1025dfea8:	adrp	x1, 3688 ; 0x103447000
1025dfeac:	add	x1, x1, #0x49
1025dfeb0:	mov	x2, #0x17
1025dfeb4:	add	x3, sp, #0x78
1025dfeb8:	mov	x4, x0
1025dfebc:	mov	x5, x0
1025dfec0:	bl	0x100965a20
1025dfec4:	ldur	x29, [sp, #-0x8]
1025dfec8:	ldr	x30, [sp], #0xf0
1025dfecc:	ret
1025dfed0:	mov	x0, xzr
1025dfed4:	mov	x1, xzr
1025dfed8:	ldur	x29, [sp, #-0x8]
1025dfedc:	ldr	x30, [sp], #0xf0
1025dfee0:	ret
1025dfee4:	ldr	x3, [x4, #0xd0]
1025dfee8:	cbz	x3, 0x1025dfef4
1025dfeec:	ldr	x3, [x3]
1025dfef0:	b	0x1025dfef8
1025dfef4:	mov	x3, xzr
1025dfef8:	cmp	x3, #0x0
1025dfefc:	b.le	0x1025dff64
1025dff00:	ldr	x3, [x4, #0x120]
1025dff04:	cbnz	x3, 0x1025dff34
1025dff08:	orr	x3, xzr, #0x6
1025dff0c:	str	x3, [x4, #0x120]
1025dff10:	adrp	x27, 40147 ; 0x10c2b2000
1025dff14:	ldr	w3, [x27, #0x360]
1025dff18:	cbz	w3, 0x1025dff28
1025dff1c:	ldr	x3, [x4, #0x118]
1025dff20:	bl	0x100091dd0
1025dff24:	str	x3, [x25]
1025dff28:	adrp	x3, 3338 ; 0x1032e9000
1025dff2c:	add	x3, x3, #0xe5e
1025dff30:	str	x3, [x4, #0x118]
1025dff34:	ldr	x1, [x4, #0xd0]
1025dff38:	add	x2, sp, #0x88
1025dff3c:	stp	xzr, xzr, [x2]
1025dff40:	stp	xzr, xzr, [x2, #0x10]
1025dff44:	stp	xzr, xzr, [x2, #0x20]
1025dff48:	stp	xzr, xzr, [x2, #0x30]
1025dff4c:	stp	xzr, xzr, [x2, #0x40]
1025dff50:	stp	xzr, xzr, [x2, #0x50]
1025dff54:	adrp	x0, 23415 ; 0x108156000
1025dff58:	add	x0, x0, #0x240
1025dff5c:	bl	0x100025010
1025dff60:	b	0x1025dff80
1025dff64:	mov	x0, xzr
1025dff68:	mov	x1, xzr
1025dff6c:	ldur	x29, [sp, #-0x8]
1025dff70:	ldr	x30, [sp], #0xf0
1025dff74:	ret
1025dff78:	add	x0, sp, #0x88
1025dff7c:	bl	0x100025080
1025dff80:	ldp	x4, x5, [sp, #0x88]
1025dff84:	cbz	x4, 0x1025dffa0
1025dff88:	ldr	x0, [x5]
1025dff8c:	bl	0x1025dfaf0
1025dff90:	cbz	x0, 0x1025dff78
1025dff94:	ldur	x29, [sp, #-0x8]
1025dff98:	ldr	x30, [sp], #0xf0
1025dff9c:	ret
1025dffa0:	ldr	x4, [sp, #0xf8]
1025dffa4:	ldp	x5, x6, [x4, #0xf0]
1025dffa8:	cbz	x6, 0x1025dff64
1025dffac:	b	0x1025dffc4
1025dffb0:	ldr	x7, [sp, #0x58]
1025dffb4:	add	x5, x7, #0x10
1025dffb8:	ldr	x7, [sp, #0x48]
1025dffbc:	sub	x6, x7, #0x1
1025dffc0:	ldr	x4, [sp, #0xf8]
1025dffc4:	cmp	x6, #0x0
1025dffc8:	b.le	0x1025dff64
1025dffcc:	str	x6, [sp, #0x48]
1025dffd0:	str	x5, [sp, #0x58]
1025dffd4:	ldp	x2, x3, [x5]
1025dffd8:	str	x3, [sp, #0x38]
1025dffdc:	str	x2, [sp, #0x50]
1025dffe0:	ldr	x1, [x4, #0xd0]
1025dffe4:	adrp	x0, 23415 ; 0x108156000
1025dffe8:	add	x0, x0, #0x240
1025dffec:	bl	0x10000aaa0
1025dfff0:	tbnz	w1, #0x0, 0x1025dffb0
1025dfff4:	stp	xzr, xzr, [sp, #0x68]
1025dfff8:	ldr	x0, [sp, #0x50]
1025dfffc:	ldr	x1, [sp, #0x38]
1025e0000:	bl	0x100086fc0
1025e0004:	adrp	x2, 24092 ; 0x1083fc000
1025e0008:	add	x2, x2, #0xdc8
1025e000c:	stp	x2, x0, [sp, #0x68]
1025e0010:	orr	x0, xzr, #0x1
1025e0014:	adrp	x1, 3957 ; 0x103555000
1025e0018:	add	x1, x1, #0xf81
1025e001c:	mov	x2, #0x45
1025e0020:	add	x3, sp, #0x68
1025e0024:	mov	x4, x0
1025e0028:	mov	x5, x0
1025e002c:	bl	0x100965a20
1025e0030:	ldur	x29, [sp, #-0x8]
1025e0034:	ldr	x30, [sp], #0xf0
1025e0038:	ret
1025e003c:	ldr	x4, [sp, #0x40]
1025e0040:	add	x0, x4, #0x1
1025e0044:	ldr	x3, [sp, #0x60]
1025e0048:	ldr	x5, [sp, #0x48]
1025e004c:	cmp	x0, x5
1025e0050:	b.ge	0x1025e0070
1025e0054:	str	x0, [sp, #0x40]
1025e0058:	ldr	x0, [x3, x0, lsl #3]
1025e005c:	bl	0x1025dfaf0
1025e0060:	cbz	x0, 0x1025e003c
1025e0064:	ldur	x29, [sp, #-0x8]
1025e0068:	ldr	x30, [sp], #0xf0
1025e006c:	ret
1025e0070:	ldr	x4, [sp, #0xf8]
1025e0074:	b	0x1025dfee4
1025e0078:	str	x0, [sp, #0x8]
1025e007c:	mov	x3, x30
1025e0080:	bl	0x10008fe50
1025e0084:	ldr	x0, [sp, #0x8]
1025e0088:	b	0x1025dfaf0
1025e008c:	udf	#0x0

# ====== 0x1025e0090  google3/third_party/jetski/model_api/backends/components/genairequest/genairequest.WithContentIDs.func1 ======
1025e0090:	ldr	x16, [x28, #0x10]
1025e0094:	cmp	sp, x16
1025e0098:	b.ls	0x1025e00e0
1025e009c:	str	x30, [sp, #-0x10]!
1025e00a0:	stur	x29, [sp, #-0x8]
1025e00a4:	sub	x29, sp, #0x8
1025e00a8:	ldp	x1, x2, [x26, #0x8]
1025e00ac:	orr	x3, xzr, #0x1
1025e00b0:	strb	w3, [x0]
1025e00b4:	str	x2, [x0, #0x10]
1025e00b8:	adrp	x27, 40146 ; 0x10c2b2000
1025e00bc:	ldr	w2, [x27, #0x360]
1025e00c0:	cbz	w2, 0x1025e00d0
1025e00c4:	ldr	x2, [x0, #0x8]
1025e00c8:	bl	0x100091de0
1025e00cc:	stp	x1, x2, [x25]
1025e00d0:	str	x1, [x0, #0x8]
1025e00d4:	ldur	x29, [sp, #-0x8]
1025e00d8:	ldr	x30, [sp], #0x10
1025e00dc:	ret
1025e00e0:	str	x0, [sp, #0x8]
1025e00e4:	mov	x3, x30
1025e00e8:	bl	0x10008fdd0
1025e00ec:	ldr	x0, [sp, #0x8]
1025e00f0:	b	0x1025e0090
1025e00f4:	udf	#0x0
1025e00f8:	udf	#0x0
1025e00fc:	udf	#0x0

# ====== 0x1025e0100  google3/third_party/jetski/model_api/backends/components/genairesponse/genairesponse.MapUsageMetadata ======
1025e0100:	ldr	x16, [x28, #0x10]
1025e0104:	sub	x17, sp, #0xf0
1025e0108:	cmp	x17, x16
1025e010c:	b.ls	0x1025e0b00
1025e0110:	sub	x20, sp, #0x170
1025e0114:	stp	x29, x30, [x20, #-0x8]
1025e0118:	mov	sp, x20
1025e011c:	sub	x29, sp, #0x8
1025e0120:	ldr	x3, [x0, #0x60]
1025e0124:	cbz	x3, 0x1025e0194
1025e0128:	str	x0, [sp, #0x178]
1025e012c:	ldrsw	x4, [x3, #0x38]
1025e0130:	str	w4, [sp, #0x8c]
1025e0134:	ldpsw	x4, x5, [x3, #0x18]
1025e0138:	str	w4, [sp, #0x88]
1025e013c:	str	w5, [sp, #0x80]
1025e0140:	ldp	x4, x2, [x3, #0x40]
1025e0144:	str	x2, [sp, #0x108]
1025e0148:	str	x4, [sp, #0x158]
1025e014c:	ldrsw	x3, [x3, #0x58]
1025e0150:	str	w3, [sp, #0x7c]
1025e0154:	adrp	x0, 22038 ; 0x107bf6000
1025e0158:	add	x0, x0, #0xb58
1025e015c:	mov	x1, xzr
1025e0160:	bl	0x10008c5b0
1025e0164:	ldrsw	x3, [sp, #0x8c]
1025e0168:	cmp	w3, #0x0
1025e016c:	csel	x3, x3, xzr, gt
1025e0170:	ldrsw	x4, [sp, #0x88]
1025e0174:	cmp	w4, #0x0
1025e0178:	csel	x5, x4, xzr, gt
1025e017c:	sub	x3, x3, x5
1025e0180:	str	w3, [sp, #0x84]
1025e0184:	mov	x1, xzr
1025e0188:	ldr	x2, [sp, #0x108]
1025e018c:	mov	x5, xzr
1025e0190:	b	0x1025e01bc
1025e0194:	mov	x0, xzr
1025e0198:	ldp	x29, x30, [sp, #-0x8]
1025e019c:	add	sp, sp, #0x170
1025e01a0:	ret
1025e01a4:	str	x0, [x3, x4, lsl #3]
1025e01a8:	ldr	x4, [sp, #0x118]
1025e01ac:	add	x4, x4, #0x1
1025e01b0:	mov	x0, x3
1025e01b4:	mov	x5, x1
1025e01b8:	mov	x1, x4
1025e01bc:	str	x2, [sp, #0xe8]
1025e01c0:	str	x0, [sp, #0x138]
1025e01c4:	ldr	x3, [sp, #0x108]
1025e01c8:	cmp	x1, x3
1025e01cc:	b.ge	0x1025e039c
1025e01d0:	str	x1, [sp, #0x118]
1025e01d4:	ldr	x4, [sp, #0x158]
1025e01d8:	ldr	x6, [x4, x1, lsl #3]
1025e01dc:	ldp	x7, x8, [x6]
1025e01e0:	cmp	x8, #0x4
1025e01e4:	b.ne	0x1025e0220
1025e01e8:	ldr	w7, [x7]
1025e01ec:	mov	x8, #0x4554
1025e01f0:	movk	x8, #0x5458, lsl #16
1025e01f4:	cmp	w7, w8
1025e01f8:	b.ne	0x1025e0204
1025e01fc:	orr	x7, xzr, #0x1
1025e0200:	b	0x1025e02fc
1025e0204:	mov	x9, #0x5541
1025e0208:	movk	x9, #0x4944, lsl #16
1025e020c:	mov	x10, #0x4d49
1025e0210:	movk	x10, #0x4741, lsl #16
1025e0214:	mov	x11, #0x4956
1025e0218:	movk	x11, #0x4544, lsl #16
1025e021c:	b	0x1025e02f8
1025e0220:	cmp	x8, #0x5
1025e0224:	b.ne	0x1025e0298
1025e0228:	ldr	w8, [x7]
1025e022c:	mov	x9, #0x5541
1025e0230:	movk	x9, #0x4944, lsl #16
1025e0234:	cmp	w8, w9
1025e0238:	b.ne	0x1025e0250
1025e023c:	ldrb	w10, [x7, #0x4]
1025e0240:	cmp	w10, #0x4f
1025e0244:	b.ne	0x1025e0250
1025e0248:	orr	x7, xzr, #0x4
1025e024c:	b	0x1025e02fc
1025e0250:	mov	x10, #0x4d49
1025e0254:	movk	x10, #0x4741, lsl #16
1025e0258:	cmp	w8, w10
1025e025c:	b.ne	0x1025e0274
1025e0260:	ldrb	w11, [x7, #0x4]
1025e0264:	cmp	w11, #0x45
1025e0268:	b.ne	0x1025e0274
1025e026c:	orr	x7, xzr, #0x2
1025e0270:	b	0x1025e02fc
1025e0274:	mov	x11, #0x4956
1025e0278:	movk	x11, #0x4544, lsl #16
1025e027c:	cmp	w8, w11
1025e0280:	b.ne	0x1025e02f8
1025e0284:	ldrb	w7, [x7, #0x4]
1025e0288:	cmp	w7, #0x4f
1025e028c:	b.ne	0x1025e02f8
1025e0290:	orr	x7, xzr, #0x3
1025e0294:	b	0x1025e02fc
1025e0298:	cmp	x8, #0x8
1025e029c:	b.ne	0x1025e02e0
1025e02a0:	ldr	x7, [x7]
1025e02a4:	mov	x8, #0x4f44
1025e02a8:	movk	x8, #0x5543, lsl #16
1025e02ac:	movk	x8, #0x454d, lsl #32
1025e02b0:	movk	x8, #0x544e, lsl #48
1025e02b4:	cmp	x7, x8
1025e02b8:	b.ne	0x1025e02c4
1025e02bc:	mov	x7, #0x5
1025e02c0:	b	0x1025e02fc
1025e02c4:	mov	x9, #0x5541
1025e02c8:	movk	x9, #0x4944, lsl #16
1025e02cc:	mov	x10, #0x4d49
1025e02d0:	movk	x10, #0x4741, lsl #16
1025e02d4:	mov	x11, #0x4956
1025e02d8:	movk	x11, #0x4544, lsl #16
1025e02dc:	b	0x1025e02f8
1025e02e0:	mov	x9, #0x5541
1025e02e4:	movk	x9, #0x4944, lsl #16
1025e02e8:	mov	x10, #0x4d49
1025e02ec:	movk	x10, #0x4741, lsl #16
1025e02f0:	mov	x11, #0x4956
1025e02f4:	movk	x11, #0x4544, lsl #16
1025e02f8:	mov	x7, xzr
1025e02fc:	str	w7, [sp, #0x68]
1025e0300:	add	x3, x5, #0x1
1025e0304:	str	x3, [sp, #0x110]
1025e0308:	ldrsw	x3, [x6, #0x10]
1025e030c:	str	w3, [sp, #0x78]
1025e0310:	str	x3, [sp, #0xa8]
1025e0314:	mov	x0, #0x28
1025e0318:	adrp	x1, 25862 ; 0x108ae6000
1025e031c:	add	x1, x1, #0xe80
1025e0320:	orr	x2, xzr, #0x1
1025e0324:	bl	0x100022750
1025e0328:	ldrsw	x3, [sp, #0x68]
1025e032c:	str	w3, [x0, #0x8]
1025e0330:	ldrsw	x3, [sp, #0x78]
1025e0334:	cmp	w3, #0x0
1025e0338:	ldr	x3, [sp, #0xa8]
1025e033c:	csel	x3, x3, xzr, ge
1025e0340:	str	x3, [x0, #0x10]
1025e0344:	ldr	x2, [sp, #0xe8]
1025e0348:	ldr	x1, [sp, #0x110]
1025e034c:	cmp	x2, x1
1025e0350:	b.lo	0x1025e035c
1025e0354:	ldr	x3, [sp, #0x138]
1025e0358:	b	0x1025e037c
1025e035c:	str	x0, [sp, #0x160]
1025e0360:	ldr	x0, [sp, #0x138]
1025e0364:	orr	x3, xzr, #0x1
1025e0368:	adrp	x4, 22038 ; 0x107bf6000
1025e036c:	add	x4, x4, #0xb58
1025e0370:	bl	0x10008c680
1025e0374:	mov	x3, x0
1025e0378:	ldr	x0, [sp, #0x160]
1025e037c:	sub	x4, x1, #0x1
1025e0380:	adrp	x27, 40146 ; 0x10c2b2000
1025e0384:	ldr	w5, [x27, #0x360]
1025e0388:	cbz	w5, 0x1025e01a4
1025e038c:	ldr	x5, [x3, x4, lsl #3]
1025e0390:	bl	0x100091de0
1025e0394:	stp	x0, x5, [x25]
1025e0398:	b	0x1025e01a4
1025e039c:	str	x5, [sp, #0xc8]
1025e03a0:	ldr	x3, [sp, #0x178]
1025e03a4:	ldr	x3, [x3, #0x60]
1025e03a8:	ldp	x3, x2, [x3]
1025e03ac:	str	x2, [sp, #0x100]
1025e03b0:	str	x3, [sp, #0x150]
1025e03b4:	adrp	x0, 22038 ; 0x107bf6000
1025e03b8:	add	x0, x0, #0xb58
1025e03bc:	mov	x1, xzr
1025e03c0:	bl	0x10008c5b0
1025e03c4:	mov	x1, xzr
1025e03c8:	ldr	x2, [sp, #0x100]
1025e03cc:	mov	x3, xzr
1025e03d0:	b	0x1025e03ec
1025e03d4:	str	x0, [x3, x4, lsl #3]
1025e03d8:	ldr	x4, [sp, #0x118]
1025e03dc:	add	x4, x4, #0x1
1025e03e0:	mov	x0, x3
1025e03e4:	mov	x3, x1
1025e03e8:	mov	x1, x4
1025e03ec:	str	x2, [sp, #0xe0]
1025e03f0:	str	x0, [sp, #0x130]
1025e03f4:	ldr	x4, [sp, #0x100]
1025e03f8:	cmp	x1, x4
1025e03fc:	b.ge	0x1025e05cc
1025e0400:	str	x1, [sp, #0x118]
1025e0404:	ldr	x5, [sp, #0x150]
1025e0408:	ldr	x6, [x5, x1, lsl #3]
1025e040c:	ldp	x7, x8, [x6]
1025e0410:	cmp	x8, #0x4
1025e0414:	b.ne	0x1025e0450
1025e0418:	ldr	w7, [x7]
1025e041c:	mov	x8, #0x4554
1025e0420:	movk	x8, #0x5458, lsl #16
1025e0424:	cmp	w7, w8
1025e0428:	b.ne	0x1025e0434
1025e042c:	orr	x7, xzr, #0x1
1025e0430:	b	0x1025e052c
1025e0434:	mov	x9, #0x5541
1025e0438:	movk	x9, #0x4944, lsl #16
1025e043c:	mov	x10, #0x4d49
1025e0440:	movk	x10, #0x4741, lsl #16
1025e0444:	mov	x11, #0x4956
1025e0448:	movk	x11, #0x4544, lsl #16
1025e044c:	b	0x1025e0528
1025e0450:	cmp	x8, #0x5
1025e0454:	b.ne	0x1025e04c8
1025e0458:	ldr	w8, [x7]
1025e045c:	mov	x9, #0x5541
1025e0460:	movk	x9, #0x4944, lsl #16
1025e0464:	cmp	w8, w9
1025e0468:	b.ne	0x1025e0480
1025e046c:	ldrb	w10, [x7, #0x4]
1025e0470:	cmp	w10, #0x4f
1025e0474:	b.ne	0x1025e0480
1025e0478:	orr	x7, xzr, #0x4
1025e047c:	b	0x1025e052c
1025e0480:	mov	x10, #0x4d49
1025e0484:	movk	x10, #0x4741, lsl #16
1025e0488:	cmp	w8, w10
1025e048c:	b.ne	0x1025e04a4
1025e0490:	ldrb	w11, [x7, #0x4]
1025e0494:	cmp	w11, #0x45
1025e0498:	b.ne	0x1025e04a4
1025e049c:	orr	x7, xzr, #0x2
1025e04a0:	b	0x1025e052c
1025e04a4:	mov	x11, #0x4956
1025e04a8:	movk	x11, #0x4544, lsl #16
1025e04ac:	cmp	w8, w11
1025e04b0:	b.ne	0x1025e0528
1025e04b4:	ldrb	w7, [x7, #0x4]
1025e04b8:	cmp	w7, #0x4f
1025e04bc:	b.ne	0x1025e0528
1025e04c0:	orr	x7, xzr, #0x3
1025e04c4:	b	0x1025e052c
1025e04c8:	cmp	x8, #0x8
1025e04cc:	b.ne	0x1025e0510
1025e04d0:	ldr	x7, [x7]
1025e04d4:	mov	x8, #0x4f44
1025e04d8:	movk	x8, #0x5543, lsl #16
1025e04dc:	movk	x8, #0x454d, lsl #32
1025e04e0:	movk	x8, #0x544e, lsl #48
1025e04e4:	cmp	x7, x8
1025e04e8:	b.ne	0x1025e04f4
1025e04ec:	mov	x7, #0x5
1025e04f0:	b	0x1025e052c
1025e04f4:	mov	x9, #0x5541
1025e04f8:	movk	x9, #0x4944, lsl #16
1025e04fc:	mov	x10, #0x4d49
1025e0500:	movk	x10, #0x4741, lsl #16
1025e0504:	mov	x11, #0x4956
1025e0508:	movk	x11, #0x4544, lsl #16
1025e050c:	b	0x1025e0528
1025e0510:	mov	x9, #0x5541
1025e0514:	movk	x9, #0x4944, lsl #16
1025e0518:	mov	x10, #0x4d49
1025e051c:	movk	x10, #0x4741, lsl #16
1025e0520:	mov	x11, #0x4956
1025e0524:	movk	x11, #0x4544, lsl #16
1025e0528:	mov	x7, xzr
1025e052c:	str	w7, [sp, #0x64]
1025e0530:	add	x3, x3, #0x1
1025e0534:	str	x3, [sp, #0x110]
1025e0538:	ldrsw	x3, [x6, #0x10]
1025e053c:	str	w3, [sp, #0x74]
1025e0540:	str	x3, [sp, #0xa0]
1025e0544:	mov	x0, #0x28
1025e0548:	adrp	x1, 25862 ; 0x108ae6000
1025e054c:	add	x1, x1, #0xe80
1025e0550:	orr	x2, xzr, #0x1
1025e0554:	bl	0x100022750
1025e0558:	ldrsw	x3, [sp, #0x64]
1025e055c:	str	w3, [x0, #0x8]
1025e0560:	ldrsw	x3, [sp, #0x74]
1025e0564:	cmp	w3, #0x0
1025e0568:	ldr	x3, [sp, #0xa0]
1025e056c:	csel	x3, x3, xzr, ge
1025e0570:	str	x3, [x0, #0x10]
1025e0574:	ldr	x2, [sp, #0xe0]
1025e0578:	ldr	x1, [sp, #0x110]
1025e057c:	cmp	x2, x1
1025e0580:	b.lo	0x1025e058c
1025e0584:	ldr	x3, [sp, #0x130]
1025e0588:	b	0x1025e05ac
1025e058c:	str	x0, [sp, #0x160]
1025e0590:	ldr	x0, [sp, #0x130]
1025e0594:	orr	x3, xzr, #0x1
1025e0598:	adrp	x4, 22038 ; 0x107bf6000
1025e059c:	add	x4, x4, #0xb58
1025e05a0:	bl	0x10008c680
1025e05a4:	mov	x3, x0
1025e05a8:	ldr	x0, [sp, #0x160]
1025e05ac:	sub	x4, x1, #0x1
1025e05b0:	adrp	x27, 40146 ; 0x10c2b2000
1025e05b4:	ldr	w5, [x27, #0x360]
1025e05b8:	cbz	w5, 0x1025e03d4
1025e05bc:	ldr	x5, [x3, x4, lsl #3]
1025e05c0:	bl	0x100091de0
1025e05c4:	stp	x0, x5, [x25]
1025e05c8:	b	0x1025e03d4
1025e05cc:	str	x3, [sp, #0xc0]
1025e05d0:	ldr	x3, [sp, #0x178]
1025e05d4:	ldr	x3, [x3, #0x60]
1025e05d8:	ldp	x3, x2, [x3, #0x20]
1025e05dc:	str	x2, [sp, #0xf8]
1025e05e0:	str	x3, [sp, #0x148]
1025e05e4:	adrp	x0, 22038 ; 0x107bf6000
1025e05e8:	add	x0, x0, #0xb58
1025e05ec:	mov	x1, xzr
1025e05f0:	bl	0x10008c5b0
1025e05f4:	mov	x1, xzr
1025e05f8:	ldr	x2, [sp, #0xf8]
1025e05fc:	mov	x3, xzr
1025e0600:	b	0x1025e061c
1025e0604:	str	x0, [x3, x4, lsl #3]
1025e0608:	ldr	x4, [sp, #0x118]
1025e060c:	add	x4, x4, #0x1
1025e0610:	mov	x0, x3
1025e0614:	mov	x3, x1
1025e0618:	mov	x1, x4
1025e061c:	str	x2, [sp, #0xd8]
1025e0620:	str	x0, [sp, #0x128]
1025e0624:	ldr	x4, [sp, #0xf8]
1025e0628:	cmp	x1, x4
1025e062c:	b.ge	0x1025e07fc
1025e0630:	str	x1, [sp, #0x118]
1025e0634:	ldr	x5, [sp, #0x148]
1025e0638:	ldr	x6, [x5, x1, lsl #3]
1025e063c:	ldp	x7, x8, [x6]
1025e0640:	cmp	x8, #0x4
1025e0644:	b.ne	0x1025e0680
1025e0648:	ldr	w7, [x7]
1025e064c:	mov	x8, #0x4554
1025e0650:	movk	x8, #0x5458, lsl #16
1025e0654:	cmp	w7, w8
1025e0658:	b.ne	0x1025e0664
1025e065c:	orr	x7, xzr, #0x1
1025e0660:	b	0x1025e075c
1025e0664:	mov	x9, #0x5541
1025e0668:	movk	x9, #0x4944, lsl #16
1025e066c:	mov	x10, #0x4d49
1025e0670:	movk	x10, #0x4741, lsl #16
1025e0674:	mov	x11, #0x4956
1025e0678:	movk	x11, #0x4544, lsl #16
1025e067c:	b	0x1025e0758
1025e0680:	cmp	x8, #0x5
1025e0684:	b.ne	0x1025e06f8
1025e0688:	ldr	w8, [x7]
1025e068c:	mov	x9, #0x5541
1025e0690:	movk	x9, #0x4944, lsl #16
1025e0694:	cmp	w8, w9
1025e0698:	b.ne	0x1025e06b0
1025e069c:	ldrb	w10, [x7, #0x4]
1025e06a0:	cmp	w10, #0x4f
1025e06a4:	b.ne	0x1025e06b0
1025e06a8:	orr	x7, xzr, #0x4
1025e06ac:	b	0x1025e075c
1025e06b0:	mov	x10, #0x4d49
1025e06b4:	movk	x10, #0x4741, lsl #16
1025e06b8:	cmp	w8, w10
1025e06bc:	b.ne	0x1025e06d4
1025e06c0:	ldrb	w11, [x7, #0x4]
1025e06c4:	cmp	w11, #0x45
1025e06c8:	b.ne	0x1025e06d4
1025e06cc:	orr	x7, xzr, #0x2
1025e06d0:	b	0x1025e075c
1025e06d4:	mov	x11, #0x4956
1025e06d8:	movk	x11, #0x4544, lsl #16
1025e06dc:	cmp	w8, w11
1025e06e0:	b.ne	0x1025e0758
1025e06e4:	ldrb	w7, [x7, #0x4]
1025e06e8:	cmp	w7, #0x4f
1025e06ec:	b.ne	0x1025e0758
1025e06f0:	orr	x7, xzr, #0x3
1025e06f4:	b	0x1025e075c
1025e06f8:	cmp	x8, #0x8
1025e06fc:	b.ne	0x1025e0740
1025e0700:	ldr	x7, [x7]
1025e0704:	mov	x8, #0x4f44
1025e0708:	movk	x8, #0x5543, lsl #16
1025e070c:	movk	x8, #0x454d, lsl #32
1025e0710:	movk	x8, #0x544e, lsl #48
1025e0714:	cmp	x7, x8
1025e0718:	b.ne	0x1025e0724
1025e071c:	mov	x7, #0x5
1025e0720:	b	0x1025e075c
1025e0724:	mov	x9, #0x5541
1025e0728:	movk	x9, #0x4944, lsl #16
1025e072c:	mov	x10, #0x4d49
1025e0730:	movk	x10, #0x4741, lsl #16
1025e0734:	mov	x11, #0x4956
1025e0738:	movk	x11, #0x4544, lsl #16
1025e073c:	b	0x1025e0758
1025e0740:	mov	x9, #0x5541
1025e0744:	movk	x9, #0x4944, lsl #16
1025e0748:	mov	x10, #0x4d49
1025e074c:	movk	x10, #0x4741, lsl #16
1025e0750:	mov	x11, #0x4956
1025e0754:	movk	x11, #0x4544, lsl #16
1025e0758:	mov	x7, xzr
1025e075c:	str	w7, [sp, #0x60]
1025e0760:	add	x3, x3, #0x1
1025e0764:	str	x3, [sp, #0x110]
1025e0768:	ldrsw	x3, [x6, #0x10]
1025e076c:	str	w3, [sp, #0x70]
1025e0770:	str	x3, [sp, #0x98]
1025e0774:	mov	x0, #0x28
1025e0778:	adrp	x1, 25862 ; 0x108ae6000
1025e077c:	add	x1, x1, #0xe80
1025e0780:	orr	x2, xzr, #0x1
1025e0784:	bl	0x100022750
1025e0788:	ldrsw	x3, [sp, #0x60]
1025e078c:	str	w3, [x0, #0x8]
1025e0790:	ldrsw	x3, [sp, #0x70]
1025e0794:	cmp	w3, #0x0
1025e0798:	ldr	x3, [sp, #0x98]
1025e079c:	csel	x3, x3, xzr, ge
1025e07a0:	str	x3, [x0, #0x10]
1025e07a4:	ldr	x2, [sp, #0xd8]
1025e07a8:	ldr	x1, [sp, #0x110]
1025e07ac:	cmp	x2, x1
1025e07b0:	b.lo	0x1025e07bc
1025e07b4:	ldr	x3, [sp, #0x128]
1025e07b8:	b	0x1025e07dc
1025e07bc:	str	x0, [sp, #0x160]
1025e07c0:	ldr	x0, [sp, #0x128]
1025e07c4:	orr	x3, xzr, #0x1
1025e07c8:	adrp	x4, 22038 ; 0x107bf6000
1025e07cc:	add	x4, x4, #0xb58
1025e07d0:	bl	0x10008c680
1025e07d4:	mov	x3, x0
1025e07d8:	ldr	x0, [sp, #0x160]
1025e07dc:	sub	x4, x1, #0x1
1025e07e0:	adrp	x27, 40146 ; 0x10c2b2000
1025e07e4:	ldr	w5, [x27, #0x360]
1025e07e8:	cbz	w5, 0x1025e0604
1025e07ec:	ldr	x5, [x3, x4, lsl #3]
1025e07f0:	bl	0x100091de0
1025e07f4:	stp	x0, x5, [x25]
1025e07f8:	b	0x1025e0604
1025e07fc:	str	x3, [sp, #0xb8]
1025e0800:	ldr	x3, [sp, #0x178]
1025e0804:	ldr	x3, [x3, #0x60]
1025e0808:	ldp	x3, x2, [x3, #0x60]
1025e080c:	str	x2, [sp, #0xf0]
1025e0810:	str	x3, [sp, #0x140]
1025e0814:	adrp	x0, 22038 ; 0x107bf6000
1025e0818:	add	x0, x0, #0xb58
1025e081c:	mov	x1, xzr
1025e0820:	bl	0x10008c5b0
1025e0824:	mov	x1, xzr
1025e0828:	ldr	x2, [sp, #0xf0]
1025e082c:	mov	x3, xzr
1025e0830:	b	0x1025e084c
1025e0834:	str	x0, [x3, x4, lsl #3]
1025e0838:	ldr	x4, [sp, #0x118]
1025e083c:	add	x4, x4, #0x1
1025e0840:	mov	x0, x3
1025e0844:	mov	x3, x1
1025e0848:	mov	x1, x4
1025e084c:	str	x2, [sp, #0xd0]
1025e0850:	str	x0, [sp, #0x120]
1025e0854:	ldr	x4, [sp, #0xf0]
1025e0858:	cmp	x1, x4
1025e085c:	b.ge	0x1025e0a2c
1025e0860:	str	x1, [sp, #0x118]
1025e0864:	ldr	x5, [sp, #0x140]
1025e0868:	ldr	x6, [x5, x1, lsl #3]
1025e086c:	ldp	x7, x8, [x6]
1025e0870:	cmp	x8, #0x4
1025e0874:	b.ne	0x1025e08b0
1025e0878:	ldr	w7, [x7]
1025e087c:	mov	x8, #0x4554
1025e0880:	movk	x8, #0x5458, lsl #16
1025e0884:	cmp	w7, w8
1025e0888:	b.ne	0x1025e0894
1025e088c:	orr	x7, xzr, #0x1
1025e0890:	b	0x1025e098c
1025e0894:	mov	x9, #0x5541
1025e0898:	movk	x9, #0x4944, lsl #16
1025e089c:	mov	x10, #0x4d49
1025e08a0:	movk	x10, #0x4741, lsl #16
1025e08a4:	mov	x11, #0x4956
1025e08a8:	movk	x11, #0x4544, lsl #16
1025e08ac:	b	0x1025e0988
1025e08b0:	cmp	x8, #0x5
1025e08b4:	b.ne	0x1025e0928
1025e08b8:	ldr	w8, [x7]
1025e08bc:	mov	x9, #0x5541
1025e08c0:	movk	x9, #0x4944, lsl #16
1025e08c4:	cmp	w8, w9
1025e08c8:	b.ne	0x1025e08e0
1025e08cc:	ldrb	w10, [x7, #0x4]
1025e08d0:	cmp	w10, #0x4f
1025e08d4:	b.ne	0x1025e08e0
1025e08d8:	orr	x7, xzr, #0x4
1025e08dc:	b	0x1025e098c
1025e08e0:	mov	x10, #0x4d49
1025e08e4:	movk	x10, #0x4741, lsl #16
1025e08e8:	cmp	w8, w10
1025e08ec:	b.ne	0x1025e0904
1025e08f0:	ldrb	w11, [x7, #0x4]
1025e08f4:	cmp	w11, #0x45
1025e08f8:	b.ne	0x1025e0904
1025e08fc:	orr	x7, xzr, #0x2
1025e0900:	b	0x1025e098c
1025e0904:	mov	x11, #0x4956
1025e0908:	movk	x11, #0x4544, lsl #16
1025e090c:	cmp	w8, w11
1025e0910:	b.ne	0x1025e0988
1025e0914:	ldrb	w7, [x7, #0x4]
1025e0918:	cmp	w7, #0x4f
1025e091c:	b.ne	0x1025e0988
1025e0920:	orr	x7, xzr, #0x3
1025e0924:	b	0x1025e098c
1025e0928:	cmp	x8, #0x8
1025e092c:	b.ne	0x1025e0970
1025e0930:	ldr	x7, [x7]
1025e0934:	mov	x8, #0x4f44
1025e0938:	movk	x8, #0x5543, lsl #16
1025e093c:	movk	x8, #0x454d, lsl #32
1025e0940:	movk	x8, #0x544e, lsl #48
1025e0944:	cmp	x7, x8
1025e0948:	b.ne	0x1025e0954
1025e094c:	mov	x7, #0x5
1025e0950:	b	0x1025e098c
1025e0954:	mov	x9, #0x5541
1025e0958:	movk	x9, #0x4944, lsl #16
1025e095c:	mov	x10, #0x4d49
1025e0960:	movk	x10, #0x4741, lsl #16
1025e0964:	mov	x11, #0x4956
1025e0968:	movk	x11, #0x4544, lsl #16
1025e096c:	b	0x1025e0988
1025e0970:	mov	x9, #0x5541
1025e0974:	movk	x9, #0x4944, lsl #16
1025e0978:	mov	x10, #0x4d49
1025e097c:	movk	x10, #0x4741, lsl #16
1025e0980:	mov	x11, #0x4956
1025e0984:	movk	x11, #0x4544, lsl #16
1025e0988:	mov	x7, xzr
1025e098c:	str	w7, [sp, #0x5c]
1025e0990:	add	x3, x3, #0x1
1025e0994:	str	x3, [sp, #0x110]
1025e0998:	ldrsw	x3, [x6, #0x10]
1025e099c:	str	w3, [sp, #0x6c]
1025e09a0:	str	x3, [sp, #0x90]
1025e09a4:	mov	x0, #0x28
1025e09a8:	adrp	x1, 25862 ; 0x108ae6000
1025e09ac:	add	x1, x1, #0xe80
1025e09b0:	orr	x2, xzr, #0x1
1025e09b4:	bl	0x100022750
1025e09b8:	ldrsw	x3, [sp, #0x5c]
1025e09bc:	str	w3, [x0, #0x8]
1025e09c0:	ldrsw	x3, [sp, #0x6c]
1025e09c4:	cmp	w3, #0x0
1025e09c8:	ldr	x3, [sp, #0x90]
1025e09cc:	csel	x3, x3, xzr, ge
1025e09d0:	str	x3, [x0, #0x10]
1025e09d4:	ldr	x2, [sp, #0xd0]
1025e09d8:	ldr	x1, [sp, #0x110]
1025e09dc:	cmp	x2, x1
1025e09e0:	b.lo	0x1025e09ec
1025e09e4:	ldr	x3, [sp, #0x120]
1025e09e8:	b	0x1025e0a0c
1025e09ec:	str	x0, [sp, #0x160]
1025e09f0:	ldr	x0, [sp, #0x120]
1025e09f4:	orr	x3, xzr, #0x1
1025e09f8:	adrp	x4, 22038 ; 0x107bf6000
1025e09fc:	add	x4, x4, #0xb58
1025e0a00:	bl	0x10008c680
1025e0a04:	mov	x3, x0
1025e0a08:	ldr	x0, [sp, #0x160]
1025e0a0c:	sub	x4, x1, #0x1
1025e0a10:	adrp	x27, 40146 ; 0x10c2b2000
1025e0a14:	ldr	w5, [x27, #0x360]
1025e0a18:	cbz	w5, 0x1025e0834
1025e0a1c:	ldr	x5, [x3, x4, lsl #3]
1025e0a20:	bl	0x100091de0
1025e0a24:	stp	x0, x5, [x25]
1025e0a28:	b	0x1025e0834
1025e0a2c:	str	x3, [sp, #0xb0]
1025e0a30:	adrp	x0, 26814 ; 0x108e9e000
1025e0a34:	add	x0, x0, #0x9a8
1025e0a38:	bl	0x100021410
1025e0a3c:	ldrsw	x1, [sp, #0x84]
1025e0a40:	mov	x2, x1
1025e0a44:	ldrsw	x3, [sp, #0x80]
1025e0a48:	mov	x4, x3
1025e0a4c:	ldrsw	x5, [sp, #0x7c]
1025e0a50:	mov	x6, x5
1025e0a54:	ldrsw	x7, [sp, #0x88]
1025e0a58:	mov	x8, x7
1025e0a5c:	cmp	w7, #0x0
1025e0a60:	csel	x7, x8, xzr, ge
1025e0a64:	cmp	w1, #0x0
1025e0a68:	csel	x1, x2, xzr, ge
1025e0a6c:	cmp	w3, #0x0
1025e0a70:	csel	x2, x4, xzr, ge
1025e0a74:	cmp	w5, #0x0
1025e0a78:	csel	x3, x6, xzr, ge
1025e0a7c:	add	x4, x2, x3
1025e0a80:	stp	x1, x4, [x0, #0x10]
1025e0a84:	stp	x3, x2, [x0, #0x20]
1025e0a88:	str	x7, [x0, #0x38]
1025e0a8c:	ldr	x1, [sp, #0xc8]
1025e0a90:	ldr	x2, [sp, #0xe8]
1025e0a94:	stp	x1, x2, [x0, #0x98]
1025e0a98:	adrp	x27, 40146 ; 0x10c2b2000
1025e0a9c:	ldr	w1, [x27, #0x360]
1025e0aa0:	cbnz	w1, 0x1025e0ab0
1025e0aa4:	ldp	x2, x1, [sp, #0x130]
1025e0aa8:	ldp	x4, x3, [sp, #0x120]
1025e0aac:	b	0x1025e0ac4
1025e0ab0:	bl	0x100091e00
1025e0ab4:	ldp	x2, x1, [sp, #0x130]
1025e0ab8:	stp	x1, x2, [x25]
1025e0abc:	ldp	x4, x3, [sp, #0x120]
1025e0ac0:	stp	x3, x4, [x25, #0x10]
1025e0ac4:	str	x1, [x0, #0x90]
1025e0ac8:	ldr	x1, [sp, #0xe0]
1025e0acc:	stp	x1, x3, [x0, #0xb8]
1025e0ad0:	ldr	x1, [sp, #0xc0]
1025e0ad4:	stp	x2, x1, [x0, #0xa8]
1025e0ad8:	ldr	x1, [sp, #0xb8]
1025e0adc:	ldr	x2, [sp, #0xd8]
1025e0ae0:	stp	x1, x2, [x0, #0xc8]
1025e0ae4:	ldr	x1, [sp, #0xd0]
1025e0ae8:	str	x1, [x0, #0xe8]
1025e0aec:	ldr	x1, [sp, #0xb0]
1025e0af0:	stp	x4, x1, [x0, #0xd8]
1025e0af4:	ldp	x29, x30, [sp, #-0x8]
1025e0af8:	add	sp, sp, #0x170
1025e0afc:	ret
1025e0b00:	str	x0, [sp, #0x8]
1025e0b04:	mov	x3, x30
1025e0b08:	bl	0x10008fe50
1025e0b0c:	ldr	x0, [sp, #0x8]
1025e0b10:	b	0x1025e0100
1025e0b14:	udf	#0x0
1025e0b18:	udf	#0x0
1025e0b1c:	udf	#0x0

# ====== 0x1025e0b20  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.init ======
1025e0b20:	ldr	x16, [x28, #0x10]
1025e0b24:	sub	x17, sp, #0x30
1025e0b28:	cmp	x17, x16
1025e0b2c:	b.ls	0x1025e0ce0
1025e0b30:	str	x30, [sp, #-0xb0]!
1025e0b34:	stur	x29, [sp, #-0x8]
1025e0b38:	sub	x29, sp, #0x8
1025e0b3c:	bl	0x1000876c0
1025e0b40:	str	x0, [sp, #0x40]
1025e0b44:	mov	x1, x0
1025e0b48:	adrp	x2, 3305 ; 0x1032c9000
1025e0b4c:	add	x2, x2, #0xbe6
1025e0b50:	orr	x3, xzr, #0x2
1025e0b54:	adrp	x0, 23423 ; 0x10815f000
1025e0b58:	add	x0, x0, #0x458
1025e0b5c:	bl	0x10000ad40
1025e0b60:	orr	x1, xzr, #0x1
1025e0b64:	strb	w1, [x0]
1025e0b68:	adrp	x0, 23423 ; 0x10815f000
1025e0b6c:	add	x0, x0, #0x458
1025e0b70:	ldr	x1, [sp, #0x40]
1025e0b74:	adrp	x2, 3305 ; 0x1032c9000
1025e0b78:	add	x2, x2, #0xc70
1025e0b7c:	orr	x3, xzr, #0x2
1025e0b80:	bl	0x10000ad40
1025e0b84:	orr	x1, xzr, #0x1
1025e0b88:	strb	w1, [x0]
1025e0b8c:	adrp	x27, 40146 ; 0x10c2b2000
1025e0b90:	ldr	w0, [x27, #0x360]
1025e0b94:	cbnz	w0, 0x1025e0ba0
1025e0b98:	ldr	x3, [sp, #0x40]
1025e0b9c:	b	0x1025e0bb4
1025e0ba0:	adrp	x27, 40063 ; 0x10c25f000
1025e0ba4:	ldr	x2, [x27, #0x7b8]
1025e0ba8:	bl	0x100091de0
1025e0bac:	ldr	x3, [sp, #0x40]
1025e0bb0:	stp	x3, x2, [x25]
1025e0bb4:	adrp	x27, 40063 ; 0x10c25f000
1025e0bb8:	str	x3, [x27, #0x7b8]
1025e0bbc:	adrp	x0, 3698 ; 0x103452000
1025e0bc0:	add	x0, x0, #0x56f
1025e0bc4:	orr	x1, xzr, #0x18
1025e0bc8:	bl	0x100192a50
1025e0bcc:	adrp	x27, 40146 ; 0x10c2b2000
1025e0bd0:	ldr	w2, [x27, #0x360]
1025e0bd4:	cbz	w2, 0x1025e0be8
1025e0bd8:	adrp	x27, 40063 ; 0x10c25f000
1025e0bdc:	ldr	x5, [x27, #0x7c0]
1025e0be0:	bl	0x100091de0
1025e0be4:	stp	x0, x5, [x25]
1025e0be8:	adrp	x27, 40063 ; 0x10c25f000
1025e0bec:	str	x0, [x27, #0x7c0]
1025e0bf0:	adrp	x5, 5753 ; 0x103c59000
1025e0bf4:	add	x5, x5, #0x4a8
1025e0bf8:	orr	x6, xzr, #0x1
1025e0bfc:	stp	x5, x6, [sp, #0x48]
1025e0c00:	adrp	x5, 3305 ; 0x1032c9000
1025e0c04:	add	x5, x5, #0xb2e
1025e0c08:	orr	x7, xzr, #0x2
1025e0c0c:	stp	x5, x7, [sp, #0x58]
1025e0c10:	adrp	x5, 5753 ; 0x103c59000
1025e0c14:	add	x5, x5, #0x120
1025e0c18:	stp	x5, x6, [sp, #0x68]
1025e0c1c:	adrp	x5, 3305 ; 0x1032c9000
1025e0c20:	add	x5, x5, #0xc72
1025e0c24:	stp	x5, x7, [sp, #0x78]
1025e0c28:	adrp	x5, 5753 ; 0x103c59000
1025e0c2c:	add	x5, x5, #0x4d8
1025e0c30:	stp	x5, x6, [sp, #0x88]
1025e0c34:	adrp	x5, 3305 ; 0x1032c9000
1025e0c38:	add	x5, x5, #0xc74
1025e0c3c:	stp	x5, x7, [sp, #0x98]
1025e0c40:	mov	x0, xzr
1025e0c44:	orr	x1, xzr, #0x6
1025e0c48:	mov	x2, xzr
1025e0c4c:	mov	x3, x1
1025e0c50:	adrp	x4, 24092 ; 0x1083fc000
1025e0c54:	add	x4, x4, #0xdc8
1025e0c58:	bl	0x10008c680
1025e0c5c:	stp	x2, x0, [sp, #0x30]
1025e0c60:	mov	x1, x0
1025e0c64:	orr	x2, xzr, #0x6
1025e0c68:	add	x3, sp, #0x48
1025e0c6c:	mov	x4, x2
1025e0c70:	adrp	x0, 24092 ; 0x1083fc000
1025e0c74:	add	x0, x0, #0xdc8
1025e0c78:	bl	0x100087cb0
1025e0c7c:	orr	x0, xzr, #0x38
1025e0c80:	adrp	x1, 25374 ; 0x1088fe000
1025e0c84:	add	x1, x1, #0x118
1025e0c88:	orr	x2, xzr, #0x1
1025e0c8c:	bl	0x100022b20
1025e0c90:	orr	x5, xzr, #0x6
1025e0c94:	ldr	x6, [sp, #0x30]
1025e0c98:	stp	x5, x6, [x0, #0x28]
1025e0c9c:	adrp	x27, 40146 ; 0x10c2b2000
1025e0ca0:	ldr	w5, [x27, #0x360]
1025e0ca4:	cbnz	w5, 0x1025e0cb0
1025e0ca8:	ldr	x2, [sp, #0x38]
1025e0cac:	b	0x1025e0cc8
1025e0cb0:	adrp	x27, 40063 ; 0x10c25f000
1025e0cb4:	ldr	x1, [x27, #0x7c8]
1025e0cb8:	bl	0x100091df0
1025e0cbc:	ldr	x2, [sp, #0x38]
1025e0cc0:	stp	x2, x0, [x25]
1025e0cc4:	str	x1, [x25, #0x10]
1025e0cc8:	str	x2, [x0, #0x20]
1025e0ccc:	adrp	x27, 40063 ; 0x10c25f000
1025e0cd0:	str	x0, [x27, #0x7c8]
1025e0cd4:	ldur	x29, [sp, #-0x8]
1025e0cd8:	ldr	x30, [sp], #0xb0
1025e0cdc:	ret
1025e0ce0:	mov	x3, x30
1025e0ce4:	bl	0x10008fe50
1025e0ce8:	b	0x1025e0b20
1025e0cec:	udf	#0x0

# ====== 0x1025e0cf0  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*Client).Generate ======
1025e0cf0:	ldr	x16, [x28, #0x10]
1025e0cf4:	sub	x17, sp, #0x140
1025e0cf8:	cmp	x17, x16
1025e0cfc:	b.ls	0x1025e0f6c
1025e0d00:	sub	x20, sp, #0x1c0
1025e0d04:	stp	x29, x30, [x20, #-0x8]
1025e0d08:	mov	sp, x20
1025e0d0c:	sub	x29, sp, #0x8
1025e0d10:	str	x0, [sp, #0x1c8]
1025e0d14:	stp	x2, x3, [sp, #0x1d8]
1025e0d18:	str	x1, [sp, #0x1d0]
1025e0d1c:	orr	x0, xzr, #0x20
1025e0d20:	adrp	x1, 25662 ; 0x108a1e000
1025e0d24:	add	x1, x1, #0xd8
1025e0d28:	orr	x2, xzr, #0x1
1025e0d2c:	bl	0x100022410
1025e0d30:	str	x0, [sp, #0x50]
1025e0d34:	orr	x3, xzr, #0x1
1025e0d38:	str	w3, [x0, #0x8]
1025e0d3c:	bl	0x1000876c0
1025e0d40:	str	x0, [sp, #0x60]
1025e0d44:	ldr	x3, [sp, #0x1e0]
1025e0d48:	ldr	x1, [x3, #0x80]
1025e0d4c:	add	x2, sp, #0x158
1025e0d50:	stp	xzr, xzr, [x2]
1025e0d54:	stp	xzr, xzr, [x2, #0x10]
1025e0d58:	stp	xzr, xzr, [x2, #0x20]
1025e0d5c:	stp	xzr, xzr, [x2, #0x30]
1025e0d60:	stp	xzr, xzr, [x2, #0x40]
1025e0d64:	stp	xzr, xzr, [x2, #0x50]
1025e0d68:	adrp	x0, 23430 ; 0x108166000
1025e0d6c:	add	x0, x0, #0xad0
1025e0d70:	bl	0x100025010
1025e0d74:	b	0x1025e0d84
1025e0d78:	str	x2, [x0]
1025e0d7c:	add	x0, sp, #0x158
1025e0d80:	bl	0x100025080
1025e0d84:	ldp	x4, x5, [sp, #0x158]
1025e0d88:	cbz	x4, 0x1025e0ddc
1025e0d8c:	ldp	x5, x6, [x5]
1025e0d90:	str	x6, [sp, #0x30]
1025e0d94:	str	x5, [sp, #0x48]
1025e0d98:	ldp	x2, x3, [x4]
1025e0d9c:	adrp	x0, 23430 ; 0x108166000
1025e0da0:	add	x0, x0, #0xad0
1025e0da4:	ldr	x1, [sp, #0x60]
1025e0da8:	bl	0x10000ad40
1025e0dac:	ldr	x4, [sp, #0x30]
1025e0db0:	str	x4, [x0, #0x8]
1025e0db4:	adrp	x27, 40146 ; 0x10c2b2000
1025e0db8:	ldr	w4, [x27, #0x360]
1025e0dbc:	cbnz	w4, 0x1025e0dc8
1025e0dc0:	ldr	x2, [sp, #0x48]
1025e0dc4:	b	0x1025e0d78
1025e0dc8:	ldr	x1, [x0]
1025e0dcc:	bl	0x100091de0
1025e0dd0:	ldr	x2, [sp, #0x48]
1025e0dd4:	stp	x2, x1, [x25]
1025e0dd8:	b	0x1025e0d78
1025e0ddc:	ldr	x4, [sp, #0x1e0]
1025e0de0:	ldp	x5, x6, [x4, #0x88]
1025e0de4:	cbz	x6, 0x1025e0e40
1025e0de8:	str	x5, [sp, #0x68]
1025e0dec:	str	x6, [sp, #0x40]
1025e0df0:	adrp	x0, 23430 ; 0x108166000
1025e0df4:	add	x0, x0, #0xad0
1025e0df8:	ldr	x1, [sp, #0x60]
1025e0dfc:	adrp	x2, 3423 ; 0x10333f000
1025e0e00:	add	x2, x2, #0xc78
1025e0e04:	mov	x3, #0xa
1025e0e08:	bl	0x10000ad40
1025e0e0c:	ldr	x4, [sp, #0x40]
1025e0e10:	str	x4, [x0, #0x8]
1025e0e14:	adrp	x27, 40146 ; 0x10c2b2000
1025e0e18:	ldr	w4, [x27, #0x360]
1025e0e1c:	cbnz	w4, 0x1025e0e28
1025e0e20:	ldr	x5, [sp, #0x68]
1025e0e24:	b	0x1025e0e38
1025e0e28:	ldr	x4, [x0]
1025e0e2c:	bl	0x100091de0
1025e0e30:	ldr	x5, [sp, #0x68]
1025e0e34:	stp	x5, x4, [x25]
1025e0e38:	str	x5, [x0]
1025e0e3c:	ldr	x4, [sp, #0x1e0]
1025e0e40:	add	x3, sp, #0x70
1025e0e44:	orr	x5, xzr, #0x3
1025e0e48:	stp	xzr, xzr, [x3], #0x10
1025e0e4c:	stp	xzr, xzr, [x3], #0x10
1025e0e50:	stp	xzr, xzr, [x3], #0x10
1025e0e54:	stp	xzr, xzr, [x3], #0x10
1025e0e58:	sub	x5, x5, #0x1
1025e0e5c:	cbnz	x5, 0x1025e0e48
1025e0e60:	stp	xzr, xzr, [x3]
1025e0e64:	stp	xzr, xzr, [x3, #0x10]
1025e0e68:	str	xzr, [x3, #0x20]
1025e0e6c:	ldp	x5, x6, [x4, #0x10]
1025e0e70:	stp	x5, x6, [sp, #0x80]
1025e0e74:	ldp	x5, x6, [x4, #0x40]
1025e0e78:	ldr	x7, [x4, #0x50]
1025e0e7c:	str	x7, [sp, #0xa0]
1025e0e80:	stp	x5, x6, [sp, #0x90]
1025e0e84:	ldp	x5, x6, [x4, #0x20]
1025e0e88:	ldr	x7, [x4, #0x30]
1025e0e8c:	str	x7, [sp, #0xe0]
1025e0e90:	stp	x5, x6, [sp, #0xd0]
1025e0e94:	ldr	x5, [x4, #0x38]
1025e0e98:	str	x5, [sp, #0xe8]
1025e0e9c:	ldr	x5, [x4, #0x68]
1025e0ea0:	str	x5, [sp, #0xc0]
1025e0ea4:	ldrsw	x5, [x4, #0x58]
1025e0ea8:	str	w5, [sp, #0xac]
1025e0eac:	ldr	x5, [x4, #0x60]
1025e0eb0:	str	x5, [sp, #0xb0]
1025e0eb4:	ldrsw	x5, [x4, #0x78]
1025e0eb8:	str	w5, [sp, #0xb8]
1025e0ebc:	ldr	x5, [sp, #0x50]
1025e0ec0:	str	x5, [sp, #0xf0]
1025e0ec4:	ldr	x5, [x4, #0x70]
1025e0ec8:	str	x5, [sp, #0x108]
1025e0ecc:	ldp	x4, x5, [x4]
1025e0ed0:	stp	x4, x5, [sp, #0x130]
1025e0ed4:	ldr	x4, [sp, #0x60]
1025e0ed8:	str	x4, [sp, #0x140]
1025e0edc:	ldp	x0, x1, [sp, #0x1c8]
1025e0ee0:	ldr	x2, [sp, #0x1d8]
1025e0ee4:	add	x3, sp, #0x70
1025e0ee8:	bl	0x1025e2040
1025e0eec:	cbnz	x2, 0x1025e0f58
1025e0ef0:	str	x1, [sp, #0x58]
1025e0ef4:	str	x0, [sp, #0x38]
1025e0ef8:	orr	x0, xzr, #0x10
1025e0efc:	adrp	x1, 24662 ; 0x108636000
1025e0f00:	add	x1, x1, #0xf38
1025e0f04:	orr	x2, xzr, #0x1
1025e0f08:	bl	0x100021d10
1025e0f0c:	ldr	x3, [sp, #0x38]
1025e0f10:	str	x3, [x0]
1025e0f14:	adrp	x27, 40146 ; 0x10c2b2000
1025e0f18:	ldr	w3, [x27, #0x360]
1025e0f1c:	cbnz	w3, 0x1025e0f28
1025e0f20:	ldr	x4, [sp, #0x58]
1025e0f24:	b	0x1025e0f34
1025e0f28:	bl	0x100091dd0
1025e0f2c:	ldr	x4, [sp, #0x58]
1025e0f30:	str	x4, [x25]
1025e0f34:	str	x4, [x0, #0x8]
1025e0f38:	mov	x1, x0
1025e0f3c:	mov	x2, xzr
1025e0f40:	mov	x3, xzr
1025e0f44:	adrp	x0, 27069 ; 0x108f9d000
1025e0f48:	add	x0, x0, #0xd98
1025e0f4c:	ldp	x29, x30, [sp, #-0x8]
1025e0f50:	add	sp, sp, #0x1c0
1025e0f54:	ret
1025e0f58:	mov	x0, xzr
1025e0f5c:	mov	x1, xzr
1025e0f60:	ldp	x29, x30, [sp, #-0x8]
1025e0f64:	add	sp, sp, #0x1c0
1025e0f68:	ret
1025e0f6c:	stp	x0, x1, [sp, #0x8]
1025e0f70:	stp	x2, x3, [sp, #0x18]
1025e0f74:	mov	x3, x30
1025e0f78:	bl	0x10008fe50
1025e0f7c:	ldp	x0, x1, [sp, #0x8]
1025e0f80:	ldp	x2, x3, [sp, #0x18]
1025e0f84:	b	0x1025e0cf0
1025e0f88:	udf	#0x0
1025e0f8c:	udf	#0x0

# ====== 0x1025e0f90  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*Client).ClassifyError ======
1025e0f90:	ldr	x16, [x28, #0x10]
1025e0f94:	sub	x17, sp, #0x10
1025e0f98:	cmp	x17, x16
1025e0f9c:	b.ls	0x1025e1014
1025e0fa0:	str	x30, [sp, #-0x90]!
1025e0fa4:	stur	x29, [sp, #-0x8]
1025e0fa8:	sub	x29, sp, #0x8
1025e0fac:	stp	x1, x2, [sp, #0xa0]
1025e0fb0:	add	x3, sp, #0x28
1025e0fb4:	stp	xzr, xzr, [x3]
1025e0fb8:	stp	xzr, xzr, [x3, #0x10]
1025e0fbc:	stp	xzr, xzr, [x3, #0x20]
1025e0fc0:	mov	x0, x1
1025e0fc4:	mov	x1, x2
1025e0fc8:	mov	x2, xzr
1025e0fcc:	bl	0x10146a2a0
1025e0fd0:	strb	w0, [sp, #0x58]
1025e0fd4:	stp	x1, x2, [sp, #0x60]
1025e0fd8:	stp	x3, x4, [sp, #0x70]
1025e0fdc:	str	x5, [sp, #0x80]
1025e0fe0:	add	x27, sp, #0x58
1025e0fe4:	ldp	q0, q1, [x27]
1025e0fe8:	ldrb	w0, [sp, #0x58]
1025e0fec:	ldur	q2, [sp, #0x78]
1025e0ff0:	ldp	x1, x2, [sp, #0x60]
1025e0ff4:	ldp	x3, x4, [sp, #0x70]
1025e0ff8:	ldr	x5, [sp, #0x80]
1025e0ffc:	add	x27, sp, #0x28
1025e1000:	stp	q0, q1, [x27]
1025e1004:	stur	q2, [sp, #0x48]
1025e1008:	ldur	x29, [sp, #-0x8]
1025e100c:	ldr	x30, [sp], #0x90
1025e1010:	ret
1025e1014:	stp	x0, x1, [sp, #0x8]
1025e1018:	str	x2, [sp, #0x18]
1025e101c:	mov	x3, x30
1025e1020:	bl	0x10008fe50
1025e1024:	ldp	x0, x1, [sp, #0x8]
1025e1028:	ldr	x2, [sp, #0x18]
1025e102c:	b	0x1025e0f90

# ====== 0x1025e1030  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*apiServerModelResponseStream).Receive ======
1025e1030:	ldr	x16, [x28, #0x10]
1025e1034:	cmp	sp, x16
1025e1038:	b.ls	0x1025e1060
1025e103c:	str	x30, [sp, #-0x20]!
1025e1040:	stur	x29, [sp, #-0x8]
1025e1044:	sub	x29, sp, #0x8
1025e1048:	ldp	x1, x0, [x0]
1025e104c:	ldr	x1, [x1, #0x30]
1025e1050:	blr	x1
1025e1054:	ldur	x29, [sp, #-0x8]
1025e1058:	ldr	x30, [sp], #0x20
1025e105c:	ret
1025e1060:	str	x0, [sp, #0x8]
1025e1064:	mov	x3, x30
1025e1068:	bl	0x10008fe50
1025e106c:	ldr	x0, [sp, #0x8]
1025e1070:	b	0x1025e1030
1025e1074:	udf	#0x0
1025e1078:	udf	#0x0
1025e107c:	udf	#0x0

# ====== 0x1025e1080  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*apiServerModelResponseStream).Msg ======
1025e1080:	ldr	x16, [x28, #0x10]
1025e1084:	cmp	sp, x16
1025e1088:	b.ls	0x1025e12ac
1025e108c:	str	x30, [sp, #-0x30]!
1025e1090:	stur	x29, [sp, #-0x8]
1025e1094:	sub	x29, sp, #0x8
1025e1098:	ldp	x1, x0, [x0]
1025e109c:	ldr	x1, [x1, #0x28]
1025e10a0:	blr	x1
1025e10a4:	cbz	x0, 0x1025e129c
1025e10a8:	str	x0, [sp, #0x20]
1025e10ac:	adrp	x0, 26839 ; 0x108eb8000
1025e10b0:	add	x0, x0, #0xbf0
1025e10b4:	bl	0x100021410
1025e10b8:	ldr	x1, [sp, #0x20]
1025e10bc:	ldp	x2, x3, [x1, #0x8]
1025e10c0:	str	x3, [x0, #0x8]
1025e10c4:	adrp	x27, 40145 ; 0x10c2b2000
1025e10c8:	ldr	w3, [x27, #0x360]
1025e10cc:	cbz	w3, 0x1025e10d8
1025e10d0:	bl	0x100091dd0
1025e10d4:	str	x2, [x25]
1025e10d8:	str	x2, [x0]
1025e10dc:	ldp	x2, x3, [x1, #0x108]
1025e10e0:	str	x3, [x0, #0x18]
1025e10e4:	adrp	x27, 40145 ; 0x10c2b2000
1025e10e8:	ldr	w3, [x27, #0x360]
1025e10ec:	cbz	w3, 0x1025e10f8
1025e10f0:	bl	0x100091dd0
1025e10f4:	str	x2, [x25]
1025e10f8:	str	x2, [x0, #0x10]
1025e10fc:	ldp	x2, x3, [x1, #0x18]
1025e1100:	str	x3, [x0, #0x28]
1025e1104:	adrp	x27, 40145 ; 0x10c2b2000
1025e1108:	ldr	w3, [x27, #0x360]
1025e110c:	cbz	w3, 0x1025e1118
1025e1110:	bl	0x100091dd0
1025e1114:	str	x2, [x25]
1025e1118:	str	x2, [x0, #0x20]
1025e111c:	ldp	x2, x3, [x1, #0x50]
1025e1120:	str	x3, [x0, #0x38]
1025e1124:	adrp	x27, 40145 ; 0x10c2b2000
1025e1128:	ldr	w3, [x27, #0x360]
1025e112c:	cbz	w3, 0x1025e1138
1025e1130:	bl	0x100091dd0
1025e1134:	str	x2, [x25]
1025e1138:	str	x2, [x0, #0x30]
1025e113c:	ldp	x2, x3, [x1, #0x60]
1025e1140:	str	x3, [x0, #0x48]
1025e1144:	adrp	x27, 40145 ; 0x10c2b2000
1025e1148:	ldr	w3, [x27, #0x360]
1025e114c:	cbz	w3, 0x1025e1158
1025e1150:	bl	0x100091dd0
1025e1154:	str	x2, [x25]
1025e1158:	str	x2, [x0, #0x40]
1025e115c:	ldp	x2, x3, [x1, #0x80]
1025e1160:	ldr	x4, [x1, #0x90]
1025e1164:	stp	x3, x4, [x0, #0x68]
1025e1168:	adrp	x27, 40145 ; 0x10c2b2000
1025e116c:	ldr	w3, [x27, #0x360]
1025e1170:	cbz	w3, 0x1025e117c
1025e1174:	bl	0x100091dd0
1025e1178:	str	x2, [x25]
1025e117c:	str	x2, [x0, #0x60]
1025e1180:	ldp	x2, x3, [x1, #0x30]
1025e1184:	ldr	x4, [x1, #0x40]
1025e1188:	stp	x3, x4, [x0, #0x80]
1025e118c:	adrp	x27, 40145 ; 0x10c2b2000
1025e1190:	ldr	w3, [x27, #0x360]
1025e1194:	cbz	w3, 0x1025e11a0
1025e1198:	bl	0x100091dd0
1025e119c:	str	x2, [x25]
1025e11a0:	str	x2, [x0, #0x78]
1025e11a4:	ldrb	w2, [x1, #0x98]
1025e11a8:	strb	w2, [x0, #0x94]
1025e11ac:	ldrsw	x2, [x1, #0x2c]
1025e11b0:	str	w2, [x0, #0x98]
1025e11b4:	ldr	x2, [x1, #0x48]
1025e11b8:	adrp	x27, 40145 ; 0x10c2b2000
1025e11bc:	ldr	w3, [x27, #0x360]
1025e11c0:	cbz	w3, 0x1025e11cc
1025e11c4:	bl	0x100091dd0
1025e11c8:	str	x2, [x25]
1025e11cc:	str	x2, [x0, #0xa0]
1025e11d0:	ldr	x2, [x1, #0xa8]
1025e11d4:	adrp	x27, 40145 ; 0x10c2b2000
1025e11d8:	ldr	w3, [x27, #0x360]
1025e11dc:	cbz	w3, 0x1025e11e8
1025e11e0:	bl	0x100091dd0
1025e11e4:	str	x2, [x25]
1025e11e8:	str	x2, [x0, #0xb0]
1025e11ec:	ldp	x2, x3, [x1, #0xb0]
1025e11f0:	str	x3, [x0, #0xc8]
1025e11f4:	adrp	x27, 40145 ; 0x10c2b2000
1025e11f8:	ldr	w3, [x27, #0x360]
1025e11fc:	cbz	w3, 0x1025e1208
1025e1200:	bl	0x100091dd0
1025e1204:	str	x2, [x25]
1025e1208:	str	x2, [x0, #0xc0]
1025e120c:	ldp	x2, x3, [x1, #0xc0]
1025e1210:	str	x3, [x0, #0xd8]
1025e1214:	adrp	x27, 40145 ; 0x10c2b2000
1025e1218:	ldr	w3, [x27, #0x360]
1025e121c:	cbz	w3, 0x1025e1228
1025e1220:	bl	0x100091dd0
1025e1224:	str	x2, [x25]
1025e1228:	str	x2, [x0, #0xd0]
1025e122c:	ldp	x2, x3, [x1, #0xd0]
1025e1230:	str	x3, [x0, #0xe8]
1025e1234:	adrp	x27, 40145 ; 0x10c2b2000
1025e1238:	ldr	w3, [x27, #0x360]
1025e123c:	cbz	w3, 0x1025e1248
1025e1240:	bl	0x100091dd0
1025e1244:	str	x2, [x25]
1025e1248:	str	x2, [x0, #0xe0]
1025e124c:	ldp	x2, x3, [x1, #0xe0]
1025e1250:	ldr	x4, [x1, #0xf0]
1025e1254:	stp	x3, x4, [x0, #0xf8]
1025e1258:	adrp	x27, 40145 ; 0x10c2b2000
1025e125c:	ldr	w3, [x27, #0x360]
1025e1260:	cbz	w3, 0x1025e126c
1025e1264:	bl	0x100091dd0
1025e1268:	str	x2, [x25]
1025e126c:	str	x2, [x0, #0xf0]
1025e1270:	ldp	x1, x2, [x1, #0xf8]
1025e1274:	str	x2, [x0, #0x110]
1025e1278:	adrp	x27, 40145 ; 0x10c2b2000
1025e127c:	ldr	w2, [x27, #0x360]
1025e1280:	cbz	w2, 0x1025e128c
1025e1284:	bl	0x100091dd0
1025e1288:	str	x1, [x25]
1025e128c:	str	x1, [x0, #0x108]
1025e1290:	ldur	x29, [sp, #-0x8]
1025e1294:	ldr	x30, [sp], #0x30
1025e1298:	ret
1025e129c:	mov	x0, xzr
1025e12a0:	ldur	x29, [sp, #-0x8]
1025e12a4:	ldr	x30, [sp], #0x30
1025e12a8:	ret
1025e12ac:	str	x0, [sp, #0x8]
1025e12b0:	mov	x3, x30
1025e12b4:	bl	0x10008fe50
1025e12b8:	ldr	x0, [sp, #0x8]
1025e12bc:	b	0x1025e1080

# ====== 0x1025e12c0  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*apiServerModelResponseStream).Err ======
1025e12c0:	ldr	x16, [x28, #0x10]
1025e12c4:	cmp	sp, x16
1025e12c8:	b.ls	0x1025e12f0
1025e12cc:	str	x30, [sp, #-0x20]!
1025e12d0:	stur	x29, [sp, #-0x8]
1025e12d4:	sub	x29, sp, #0x8
1025e12d8:	ldp	x1, x0, [x0]
1025e12dc:	ldr	x1, [x1, #0x20]
1025e12e0:	blr	x1
1025e12e4:	ldur	x29, [sp, #-0x8]
1025e12e8:	ldr	x30, [sp], #0x20
1025e12ec:	ret
1025e12f0:	str	x0, [sp, #0x8]
1025e12f4:	mov	x3, x30
1025e12f8:	bl	0x10008fe50
1025e12fc:	ldr	x0, [sp, #0x8]
1025e1300:	b	0x1025e12c0
1025e1304:	udf	#0x0
1025e1308:	udf	#0x0
1025e130c:	udf	#0x0

# ====== 0x1025e1310  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*apiServerModelResponseStream).Close ======
1025e1310:	ldr	x16, [x28, #0x10]
1025e1314:	cmp	sp, x16
1025e1318:	b.ls	0x1025e1340
1025e131c:	str	x30, [sp, #-0x20]!
1025e1320:	stur	x29, [sp, #-0x8]
1025e1324:	sub	x29, sp, #0x8
1025e1328:	ldp	x1, x0, [x0]
1025e132c:	ldr	x1, [x1, #0x18]
1025e1330:	blr	x1
1025e1334:	ldur	x29, [sp, #-0x8]
1025e1338:	ldr	x30, [sp], #0x20
1025e133c:	ret
1025e1340:	str	x0, [sp, #0x8]
1025e1344:	mov	x3, x30
1025e1348:	bl	0x10008fe50
1025e134c:	ldr	x0, [sp, #0x8]
1025e1350:	b	0x1025e1310
1025e1354:	udf	#0x0
1025e1358:	udf	#0x0
1025e135c:	udf	#0x0

# ====== 0x1025e1360  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*Client).GetImageGeneration ======
1025e1360:	ldr	x16, [x28, #0x10]
1025e1364:	sub	x17, sp, #0xc0
1025e1368:	cmp	x17, x16
1025e136c:	b.ls	0x1025e1944
1025e1370:	sub	x20, sp, #0x140
1025e1374:	stp	x29, x30, [x20, #-0x8]
1025e1378:	mov	sp, x20
1025e137c:	sub	x29, sp, #0x8
1025e1380:	str	x0, [sp, #0x148]
1025e1384:	stp	x2, x3, [sp, #0x158]
1025e1388:	str	x1, [sp, #0x150]
1025e138c:	bl	0x1025e1a30
1025e1390:	cbnz	x1, 0x1025e1460
1025e1394:	str	x0, [sp, #0xe0]
1025e1398:	ldp	x0, x1, [sp, #0x148]
1025e139c:	ldr	x2, [sp, #0x158]
1025e13a0:	bl	0x1025e1960
1025e13a4:	str	x0, [sp, #0xf0]
1025e13a8:	str	x1, [sp, #0x90]
1025e13ac:	ldr	x2, [sp, #0x160]
1025e13b0:	cbz	x2, 0x1025e13bc
1025e13b4:	ldp	x3, x4, [x2, #0x10]
1025e13b8:	b	0x1025e13c4
1025e13bc:	mov	x4, xzr
1025e13c0:	mov	x3, xzr
1025e13c4:	str	x4, [sp, #0x70]
1025e13c8:	str	x3, [sp, #0xd8]
1025e13cc:	orr	x0, xzr, #0x8
1025e13d0:	adrp	x1, 24178 ; 0x108453000
1025e13d4:	add	x1, x1, #0x7d8
1025e13d8:	orr	x2, xzr, #0x1
1025e13dc:	bl	0x100021ac0
1025e13e0:	str	x0, [sp, #0x130]
1025e13e4:	adrp	x0, 26731 ; 0x108e4c000
1025e13e8:	add	x0, x0, #0x4c8
1025e13ec:	bl	0x100021410
1025e13f0:	ldr	x3, [sp, #0x70]
1025e13f4:	str	x3, [x0, #0x40]
1025e13f8:	adrp	x27, 40145 ; 0x10c2b2000
1025e13fc:	ldr	w3, [x27, #0x360]
1025e1400:	cbnz	w3, 0x1025e1410
1025e1404:	ldr	x3, [sp, #0x130]
1025e1408:	ldr	x5, [sp, #0xd8]
1025e140c:	b	0x1025e1428
1025e1410:	ldr	x3, [sp, #0x130]
1025e1414:	ldr	x4, [x3]
1025e1418:	bl	0x100091df0
1025e141c:	ldr	x5, [sp, #0xd8]
1025e1420:	stp	x5, x0, [x25]
1025e1424:	str	x4, [x25, #0x10]
1025e1428:	str	x5, [x0, #0x38]
1025e142c:	str	x0, [x3]
1025e1430:	ldr	x0, [sp, #0x160]
1025e1434:	cbz	x0, 0x1025e1440
1025e1438:	ldp	x4, x5, [x0, #0x48]
1025e143c:	b	0x1025e1448
1025e1440:	mov	x5, xzr
1025e1444:	mov	x4, xzr
1025e1448:	str	x5, [sp, #0x68]
1025e144c:	str	x4, [sp, #0xd0]
1025e1450:	mov	x6, xzr
1025e1454:	orr	x7, xzr, #0x1
1025e1458:	orr	x8, xzr, #0x1
1025e145c:	b	0x1025e1490
1025e1460:	orr	x0, xzr, #0x1
1025e1464:	adrp	x3, 3765 ; 0x103496000
1025e1468:	add	x3, x3, #0x340
1025e146c:	orr	x4, xzr, #0x1e
1025e1470:	bl	0x100965df0
1025e1474:	mov	x2, x1
1025e1478:	mov	x1, x0
1025e147c:	mov	x0, xzr
1025e1480:	ldp	x29, x30, [sp, #-0x8]
1025e1484:	add	sp, sp, #0x140
1025e1488:	ret
1025e148c:	add	x6, x6, #0x1
1025e1490:	stp	x7, x8, [sp, #0x80]
1025e1494:	str	x3, [sp, #0xe8]
1025e1498:	cmp	x5, x6
1025e149c:	b.le	0x1025e15fc
1025e14a0:	ldr	x9, [x4, x6, lsl #3]
1025e14a4:	cbz	x9, 0x1025e14d0
1025e14a8:	ldp	x10, x11, [x9, #0x28]
1025e14ac:	adrp	x12, 26966 ; 0x108f37000
1025e14b0:	add	x12, x12, #0xa08
1025e14b4:	cmp	x10, x12
1025e14b8:	b.eq	0x1025e14c0
1025e14bc:	mov	x11, xzr
1025e14c0:	b.ne	0x1025e14d8
1025e14c4:	ldp	x10, x13, [x11]
1025e14c8:	ldr	x11, [x11, #0x10]
1025e14cc:	b	0x1025e14e4
1025e14d0:	adrp	x12, 26966 ; 0x108f37000
1025e14d4:	add	x12, x12, #0xa08
1025e14d8:	mov	x13, xzr
1025e14dc:	mov	x10, xzr
1025e14e0:	mov	x11, xzr
1025e14e4:	cbz	x13, 0x1025e148c
1025e14e8:	str	x6, [sp, #0xb0]
1025e14ec:	str	x11, [sp, #0x78]
1025e14f0:	str	x13, [sp, #0x60]
1025e14f4:	str	x10, [sp, #0xc8]
1025e14f8:	cbz	x9, 0x1025e1504
1025e14fc:	ldp	x1, x2, [x9, #0x8]
1025e1500:	b	0x1025e150c
1025e1504:	mov	x1, xzr
1025e1508:	mov	x2, xzr
1025e150c:	str	x2, [sp, #0x58]
1025e1510:	str	x1, [sp, #0xc0]
1025e1514:	adrp	x0, 26731 ; 0x108e4c000
1025e1518:	add	x0, x0, #0x4c8
1025e151c:	bl	0x100021410
1025e1520:	str	x0, [sp, #0x128]
1025e1524:	orr	x0, xzr, #0x38
1025e1528:	adrp	x1, 25409 ; 0x108922000
1025e152c:	add	x1, x1, #0x7d8
1025e1530:	orr	x2, xzr, #0x1
1025e1534:	bl	0x100022b20
1025e1538:	ldr	x1, [sp, #0x60]
1025e153c:	ldr	x2, [sp, #0x78]
1025e1540:	stp	x1, x2, [x0, #0x8]
1025e1544:	adrp	x27, 40145 ; 0x10c2b2000
1025e1548:	ldr	w1, [x27, #0x360]
1025e154c:	cbnz	w1, 0x1025e155c
1025e1550:	ldr	x5, [sp, #0x128]
1025e1554:	ldp	x8, x7, [sp, #0xc0]
1025e1558:	b	0x1025e1574
1025e155c:	ldr	x5, [sp, #0x128]
1025e1560:	ldr	x6, [x5, #0x30]
1025e1564:	bl	0x100091e00
1025e1568:	ldp	x8, x7, [sp, #0xc0]
1025e156c:	stp	x7, x8, [x25]
1025e1570:	stp	x0, x6, [x25, #0x10]
1025e1574:	str	x7, [x0]
1025e1578:	ldr	x6, [sp, #0x58]
1025e157c:	stp	x8, x6, [x0, #0x28]
1025e1580:	str	x0, [x5, #0x30]
1025e1584:	ldr	x6, [sp, #0x80]
1025e1588:	add	x1, x6, #0x1
1025e158c:	ldr	x2, [sp, #0x88]
1025e1590:	cmp	x2, x1
1025e1594:	b.lo	0x1025e15a0
1025e1598:	ldr	x0, [sp, #0xe8]
1025e159c:	b	0x1025e15b8
1025e15a0:	ldr	x0, [sp, #0xe8]
1025e15a4:	orr	x3, xzr, #0x1
1025e15a8:	adrp	x4, 22301 ; 0x107cfe000
1025e15ac:	add	x4, x4, #0xd60
1025e15b0:	bl	0x10008c680
1025e15b4:	ldr	x5, [sp, #0x128]
1025e15b8:	sub	x3, x1, #0x1
1025e15bc:	adrp	x27, 40145 ; 0x10c2b2000
1025e15c0:	ldr	w4, [x27, #0x360]
1025e15c4:	cbz	w4, 0x1025e15d4
1025e15c8:	ldr	x4, [x0, x3, lsl #3]
1025e15cc:	bl	0x100091de0
1025e15d0:	stp	x5, x4, [x25]
1025e15d4:	str	x5, [x0, x3, lsl #3]
1025e15d8:	ldr	x4, [sp, #0xd0]
1025e15dc:	ldr	x5, [sp, #0x68]
1025e15e0:	ldr	x6, [sp, #0xb0]
1025e15e4:	adrp	x12, 26966 ; 0x108f37000
1025e15e8:	add	x12, x12, #0xa08
1025e15ec:	mov	x8, x2
1025e15f0:	mov	x7, x1
1025e15f4:	mov	x3, x0
1025e15f8:	b	0x1025e148c
1025e15fc:	orr	x0, xzr, #0x8
1025e1600:	adrp	x1, 24178 ; 0x108453000
1025e1604:	add	x1, x1, #0x790
1025e1608:	orr	x2, xzr, #0x1
1025e160c:	bl	0x100021ac0
1025e1610:	str	x0, [sp, #0x120]
1025e1614:	mov	x0, #0x28
1025e1618:	adrp	x1, 25053 ; 0x1087be000
1025e161c:	add	x1, x1, #0xfb0
1025e1620:	orr	x2, xzr, #0x1
1025e1624:	bl	0x100022750
1025e1628:	adrp	x3, 3312 ; 0x1032d1000
1025e162c:	add	x3, x3, #0xe77
1025e1630:	orr	x4, xzr, #0x4
1025e1634:	stp	x3, x4, [x0, #0x18]
1025e1638:	ldp	x3, x4, [sp, #0x80]
1025e163c:	stp	x3, x4, [x0, #0x8]
1025e1640:	adrp	x27, 40145 ; 0x10c2b2000
1025e1644:	ldr	w3, [x27, #0x360]
1025e1648:	cbnz	w3, 0x1025e1658
1025e164c:	ldr	x1, [sp, #0x120]
1025e1650:	ldr	x3, [sp, #0xe8]
1025e1654:	b	0x1025e1670
1025e1658:	ldr	x1, [sp, #0x120]
1025e165c:	ldr	x2, [x1]
1025e1660:	bl	0x100091df0
1025e1664:	ldr	x3, [sp, #0xe8]
1025e1668:	stp	x3, x0, [x25]
1025e166c:	str	x2, [x25, #0x10]
1025e1670:	str	x3, [x0]
1025e1674:	str	x0, [x1]
1025e1678:	adrp	x0, 26913 ; 0x108f02000
1025e167c:	add	x0, x0, #0x4b0
1025e1680:	bl	0x100021410
1025e1684:	str	x0, [sp, #0x108]
1025e1688:	orr	x0, xzr, #0x10
1025e168c:	adrp	x1, 22985 ; 0x107faa000
1025e1690:	add	x1, x1, #0x670
1025e1694:	orr	x2, xzr, #0x1
1025e1698:	bl	0x100021d10
1025e169c:	adrp	x1, 3323 ; 0x1032dc000
1025e16a0:	add	x1, x1, #0x6d8
1025e16a4:	mov	x2, #0x5
1025e16a8:	stp	x1, x2, [x0]
1025e16ac:	orr	x7, xzr, #0x1
1025e16b0:	ldr	x8, [sp, #0x108]
1025e16b4:	stp	x7, x7, [x8, #0x100]
1025e16b8:	adrp	x27, 40145 ; 0x10c2b2000
1025e16bc:	ldr	w1, [x27, #0x360]
1025e16c0:	cbz	w1, 0x1025e16d0
1025e16c4:	ldr	x9, [x8, #0xf8]
1025e16c8:	bl	0x100091de0
1025e16cc:	stp	x0, x9, [x25]
1025e16d0:	str	x0, [x8, #0xf8]
1025e16d4:	ldr	x0, [sp, #0x160]
1025e16d8:	cbz	x0, 0x1025e16e4
1025e16dc:	ldr	x9, [x0, #0x80]
1025e16e0:	b	0x1025e16e8
1025e16e4:	mov	x9, xzr
1025e16e8:	cbz	x9, 0x1025e1754
1025e16ec:	cbz	x0, 0x1025e16f8
1025e16f0:	ldp	x1, x2, [x0, #0x78]
1025e16f4:	b	0x1025e1700
1025e16f8:	mov	x2, xzr
1025e16fc:	mov	x1, xzr
1025e1700:	str	x1, [sp, #0xb8]
1025e1704:	str	x2, [sp, #0x50]
1025e1708:	adrp	x0, 26293 ; 0x108c96000
1025e170c:	add	x0, x0, #0xbb8
1025e1710:	bl	0x100021410
1025e1714:	ldr	x1, [sp, #0x50]
1025e1718:	str	x1, [x0, #0x8]
1025e171c:	adrp	x27, 40145 ; 0x10c2b2000
1025e1720:	ldr	w1, [x27, #0x360]
1025e1724:	cbnz	w1, 0x1025e1734
1025e1728:	ldr	x8, [sp, #0x108]
1025e172c:	ldr	x10, [sp, #0xb8]
1025e1730:	b	0x1025e174c
1025e1734:	ldr	x8, [sp, #0x108]
1025e1738:	ldr	x9, [x8, #0x138]
1025e173c:	bl	0x100091df0
1025e1740:	ldr	x10, [sp, #0xb8]
1025e1744:	stp	x10, x0, [x25]
1025e1748:	str	x9, [x25, #0x10]
1025e174c:	str	x10, [x0]
1025e1750:	str	x0, [x8, #0x138]
1025e1754:	ldr	x9, [sp, #0xe0]
1025e1758:	ldr	x9, [x9, #0xa8]
1025e175c:	ldr	x0, [x9]
1025e1760:	ldp	x1, x2, [sp, #0x150]
1025e1764:	ldr	x3, [sp, #0xf0]
1025e1768:	ldr	x4, [sp, #0x90]
1025e176c:	ldr	x5, [sp, #0x120]
1025e1770:	orr	x6, xzr, #0x1
1025e1774:	mov	x7, x6
1025e1778:	bl	0x101182cb0
1025e177c:	cbnz	x1, 0x1025e17a0
1025e1780:	ldp	x3, x4, [x0, #0x8]
1025e1784:	mov	x5, xzr
1025e1788:	mov	x6, xzr
1025e178c:	mov	x0, xzr
1025e1790:	mov	x1, xzr
1025e1794:	mov	x2, xzr
1025e1798:	mov	x7, xzr
1025e179c:	b	0x1025e17d0
1025e17a0:	orr	x0, xzr, #0x1
1025e17a4:	adrp	x3, 3665 ; 0x103432000
1025e17a8:	add	x3, x3, #0x7ad
1025e17ac:	mov	x4, #0x16
1025e17b0:	bl	0x100965df0
1025e17b4:	mov	x2, x1
1025e17b8:	mov	x1, x0
1025e17bc:	mov	x0, xzr
1025e17c0:	ldp	x29, x30, [sp, #-0x8]
1025e17c4:	add	sp, sp, #0x140
1025e17c8:	ret
1025e17cc:	add	x5, x5, #0x1
1025e17d0:	cmp	x5, x4
1025e17d4:	b.ge	0x1025e17f0
1025e17d8:	ldr	x8, [x3, x5, lsl #3]
1025e17dc:	ldr	x8, [x8]
1025e17e0:	cbz	x8, 0x1025e17cc
1025e17e4:	ldp	x8, x9, [x8]
1025e17e8:	mov	x10, xzr
1025e17ec:	b	0x1025e191c
1025e17f0:	cbz	x0, 0x1025e18ec
1025e17f4:	stp	x0, x1, [sp, #0xa0]
1025e17f8:	str	x2, [sp, #0x98]
1025e17fc:	stp	x7, x6, [sp, #0xf8]
1025e1800:	orr	x0, xzr, #0x18
1025e1804:	adrp	x1, 24652 ; 0x10862d000
1025e1808:	add	x1, x1, #0x140
1025e180c:	orr	x2, xzr, #0x1
1025e1810:	bl	0x100022040
1025e1814:	ldp	x3, x4, [sp, #0xa0]
1025e1818:	stp	x3, x4, [x0, #0x8]
1025e181c:	adrp	x27, 40145 ; 0x10c2b2000
1025e1820:	ldr	w3, [x27, #0x360]
1025e1824:	cbnz	w3, 0x1025e1830
1025e1828:	ldr	x3, [sp, #0x100]
1025e182c:	b	0x1025e183c
1025e1830:	bl	0x100091dd0
1025e1834:	ldr	x3, [sp, #0x100]
1025e1838:	str	x3, [x25]
1025e183c:	str	x0, [sp, #0x118]
1025e1840:	str	x3, [x0]
1025e1844:	orr	x0, xzr, #0x38
1025e1848:	adrp	x1, 26121 ; 0x108bea000
1025e184c:	add	x1, x1, #0x7b0
1025e1850:	orr	x2, xzr, #0x1
1025e1854:	bl	0x100022b20
1025e1858:	str	x0, [sp, #0x110]
1025e185c:	adrp	x0, 26838 ; 0x108eb7000
1025e1860:	add	x0, x0, #0xf48
1025e1864:	bl	0x100021410
1025e1868:	adrp	x3, 26966 ; 0x108f37000
1025e186c:	add	x3, x3, #0xa08
1025e1870:	str	x3, [x0, #0x28]
1025e1874:	adrp	x27, 40145 ; 0x10c2b2000
1025e1878:	ldr	w3, [x27, #0x360]
1025e187c:	cbnz	w3, 0x1025e1894
1025e1880:	ldr	x3, [sp, #0x110]
1025e1884:	ldr	x4, [sp, #0xf0]
1025e1888:	ldr	x6, [sp, #0x118]
1025e188c:	ldr	x7, [sp, #0xf8]
1025e1890:	b	0x1025e18bc
1025e1894:	ldr	x3, [sp, #0x110]
1025e1898:	ldr	x4, [x3, #0x20]
1025e189c:	ldr	x5, [x3, #0x10]
1025e18a0:	bl	0x100091e20
1025e18a4:	ldr	x6, [sp, #0x118]
1025e18a8:	ldr	x7, [sp, #0xf8]
1025e18ac:	stp	x6, x7, [x25]
1025e18b0:	stp	x0, x4, [x25, #0x10]
1025e18b4:	ldr	x4, [sp, #0xf0]
1025e18b8:	stp	x4, x5, [x25, #0x20]
1025e18bc:	str	x6, [x0, #0x30]
1025e18c0:	ldr	x5, [sp, #0x98]
1025e18c4:	stp	x7, x5, [x0, #0x8]
1025e18c8:	str	x0, [x3, #0x20]
1025e18cc:	ldr	x5, [sp, #0x90]
1025e18d0:	stp	x4, x5, [x3, #0x10]
1025e18d4:	mov	x0, x3
1025e18d8:	mov	x1, xzr
1025e18dc:	mov	x2, xzr
1025e18e0:	ldp	x29, x30, [sp, #-0x8]
1025e18e4:	add	sp, sp, #0x140
1025e18e8:	ret
1025e18ec:	orr	x0, xzr, #0x1
1025e18f0:	adrp	x1, 3806 ; 0x1034bf000
1025e18f4:	add	x1, x1, #0x4aa
1025e18f8:	mov	x2, #0x23
1025e18fc:	bl	0x1009658e0
1025e1900:	mov	x2, x1
1025e1904:	mov	x1, x0
1025e1908:	mov	x0, xzr
1025e190c:	ldp	x29, x30, [sp, #-0x8]
1025e1910:	add	sp, sp, #0x140
1025e1914:	ret
1025e1918:	add	x10, x10, #0x1
1025e191c:	cmp	x10, x9
1025e1920:	b.ge	0x1025e193c
1025e1924:	ldr	x11, [x8, x10, lsl #3]
1025e1928:	ldr	x11, [x11, #0x30]
1025e192c:	cbz	x11, 0x1025e1918
1025e1930:	ldp	x6, x0, [x11]
1025e1934:	ldp	x7, x2, [x11, #0x28]
1025e1938:	ldr	x1, [x11, #0x10]
1025e193c:	cbz	x0, 0x1025e17cc
1025e1940:	b	0x1025e17f0
1025e1944:	stp	x0, x1, [sp, #0x8]
1025e1948:	stp	x2, x3, [sp, #0x18]
1025e194c:	mov	x3, x30
1025e1950:	bl	0x10008fe50
1025e1954:	ldp	x0, x1, [sp, #0x8]
1025e1958:	ldp	x2, x3, [sp, #0x18]
1025e195c:	b	0x1025e1360

# ====== 0x1025e1960  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*Client).imageGenerationModelName ======
1025e1960:	ldr	x16, [x28, #0x10]
1025e1964:	cmp	sp, x16
1025e1968:	b.ls	0x1025e1a10
1025e196c:	str	x30, [sp, #-0x30]!
1025e1970:	stur	x29, [sp, #-0x8]
1025e1974:	sub	x29, sp, #0x8
1025e1978:	stp	x1, x2, [sp, #0x40]
1025e197c:	ldr	x0, [x0]
1025e1980:	cbz	x0, 0x1025e19f8
1025e1984:	mov	x3, xzr
1025e1988:	bl	0x1021f2140
1025e198c:	cbnz	x1, 0x1025e19e0
1025e1990:	cbz	x0, 0x1025e19e0
1025e1994:	ldp	x2, x3, [x0, #0x68]
1025e1998:	cbnz	x3, 0x1025e19d0
1025e199c:	bl	0x100c10060
1025e19a0:	bl	0x100c0fba0
1025e19a4:	cbz	x1, 0x1025e19b8
1025e19a8:	ldp	x0, x1, [x0]
1025e19ac:	ldur	x29, [sp, #-0x8]
1025e19b0:	ldr	x30, [sp], #0x30
1025e19b4:	ret
1025e19b8:	adrp	x0, 3665 ; 0x103432000
1025e19bc:	add	x0, x0, #0x7c3
1025e19c0:	mov	x1, #0x16
1025e19c4:	ldur	x29, [sp, #-0x8]
1025e19c8:	ldr	x30, [sp], #0x30
1025e19cc:	ret
1025e19d0:	ldp	x0, x1, [x2]
1025e19d4:	ldur	x29, [sp, #-0x8]
1025e19d8:	ldr	x30, [sp], #0x30
1025e19dc:	ret
1025e19e0:	adrp	x0, 3665 ; 0x103432000
1025e19e4:	add	x0, x0, #0x7c3
1025e19e8:	mov	x1, #0x16
1025e19ec:	ldur	x29, [sp, #-0x8]
1025e19f0:	ldr	x30, [sp], #0x30
1025e19f4:	ret
1025e19f8:	adrp	x0, 3665 ; 0x103432000
1025e19fc:	add	x0, x0, #0x7c3
1025e1a00:	mov	x1, #0x16
1025e1a04:	ldur	x29, [sp, #-0x8]
1025e1a08:	ldr	x30, [sp], #0x30
1025e1a0c:	ret
1025e1a10:	stp	x0, x1, [sp, #0x8]
1025e1a14:	str	x2, [sp, #0x18]
1025e1a18:	mov	x3, x30
1025e1a1c:	bl	0x10008fe50
1025e1a20:	ldp	x0, x1, [sp, #0x8]
1025e1a24:	ldr	x2, [sp, #0x18]
1025e1a28:	b	0x1025e1960
1025e1a2c:	udf	#0x0

# ====== 0x1025e1a30  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*Client).newGenAIClient ======
1025e1a30:	ldr	x16, [x28, #0x10]
1025e1a34:	sub	x17, sp, #0x90
1025e1a38:	cmp	x17, x16
1025e1a3c:	b.ls	0x1025e1d48
1025e1a40:	sub	x20, sp, #0x110
1025e1a44:	stp	x29, x30, [x20, #-0x8]
1025e1a48:	mov	sp, x20
1025e1a4c:	sub	x29, sp, #0x8
1025e1a50:	stp	x1, x2, [sp, #0x120]
1025e1a54:	ldr	x3, [x0, #0x48]
1025e1a58:	cbnz	x3, 0x1025e1b04
1025e1a5c:	str	x0, [sp, #0x118]
1025e1a60:	stp	x1, x2, [sp, #0x120]
1025e1a64:	ldp	x3, x4, [x0, #0x8]
1025e1a68:	cbnz	x4, 0x1025e1a88
1025e1a6c:	adrp	x0, 3519 ; 0x1033a0000
1025e1a70:	add	x0, x0, #0x96d
1025e1a74:	orr	x1, xzr, #0xe
1025e1a78:	bl	0x1001003c0
1025e1a7c:	mov	x3, x0
1025e1a80:	mov	x4, x1
1025e1a84:	ldr	x0, [sp, #0x118]
1025e1a88:	str	x4, [sp, #0x60]
1025e1a8c:	str	x3, [sp, #0x90]
1025e1a90:	ldp	x5, x6, [x0, #0x18]
1025e1a94:	cbnz	x6, 0x1025e1ab4
1025e1a98:	adrp	x0, 3665 ; 0x103432000
1025e1a9c:	add	x0, x0, #0x7d9
1025e1aa0:	mov	x1, #0x16
1025e1aa4:	bl	0x1001003c0
1025e1aa8:	mov	x5, x0
1025e1aac:	mov	x6, x1
1025e1ab0:	ldr	x0, [sp, #0x118]
1025e1ab4:	str	x5, [sp, #0x68]
1025e1ab8:	str	x6, [sp, #0x30]
1025e1abc:	ldr	x7, [x0, #0x28]
1025e1ac0:	cbz	x7, 0x1025e1afc
1025e1ac4:	str	x7, [sp, #0x88]
1025e1ac8:	add	x2, sp, #0xa8
1025e1acc:	stp	xzr, xzr, [x2]
1025e1ad0:	stp	xzr, xzr, [x2, #0x10]
1025e1ad4:	stp	xzr, xzr, [x2, #0x20]
1025e1ad8:	stp	xzr, xzr, [x2, #0x30]
1025e1adc:	stp	xzr, xzr, [x2, #0x40]
1025e1ae0:	stp	xzr, xzr, [x2, #0x50]
1025e1ae4:	adrp	x0, 26581 ; 0x108db6000
1025e1ae8:	add	x0, x0, #0xe0
1025e1aec:	mov	x1, x7
1025e1af0:	bl	0x100025010
1025e1af4:	mov	x0, xzr
1025e1af8:	b	0x1025e1bb4
1025e1afc:	mov	x0, xzr
1025e1b00:	b	0x1025e1b1c
1025e1b04:	mov	x0, x3
1025e1b08:	mov	x1, xzr
1025e1b0c:	mov	x2, xzr
1025e1b10:	ldp	x29, x30, [sp, #-0x8]
1025e1b14:	add	sp, sp, #0x110
1025e1b18:	ret
1025e1b1c:	str	x0, [sp, #0x70]
1025e1b20:	adrp	x0, 26426 ; 0x108d1b000
1025e1b24:	add	x0, x0, #0xe08
1025e1b28:	bl	0x100021410
1025e1b2c:	ldr	x1, [sp, #0x60]
1025e1b30:	str	x1, [x0, #0x8]
1025e1b34:	adrp	x27, 40145 ; 0x10c2b2000
1025e1b38:	ldr	w1, [x27, #0x360]
1025e1b3c:	cbnz	w1, 0x1025e1b4c
1025e1b40:	ldr	x3, [sp, #0x90]
1025e1b44:	ldp	x4, x5, [sp, #0x68]
1025e1b48:	b	0x1025e1b64
1025e1b4c:	bl	0x100091df0
1025e1b50:	ldr	x3, [sp, #0x90]
1025e1b54:	ldr	x4, [sp, #0x68]
1025e1b58:	stp	x3, x4, [x25]
1025e1b5c:	ldr	x5, [sp, #0x70]
1025e1b60:	str	x5, [x25, #0x10]
1025e1b64:	str	x3, [x0]
1025e1b68:	orr	x3, xzr, #0x1
1025e1b6c:	str	x3, [x0, #0x10]
1025e1b70:	ldr	x3, [sp, #0x30]
1025e1b74:	stp	x4, x3, [x0, #0x48]
1025e1b78:	str	x5, [x0, #0x78]
1025e1b7c:	ldr	x1, [sp, #0x128]
1025e1b80:	mov	x2, x0
1025e1b84:	ldr	x0, [sp, #0x120]
1025e1b88:	bl	0x10114ea60
1025e1b8c:	ldp	x29, x30, [sp, #-0x8]
1025e1b90:	add	sp, sp, #0x110
1025e1b94:	ret
1025e1b98:	ldr	x1, [x4, #0x8]
1025e1b9c:	str	x1, [sp, #0x38]
1025e1ba0:	add	x0, sp, #0xa8
1025e1ba4:	bl	0x100025080
1025e1ba8:	ldr	x1, [sp, #0x48]
1025e1bac:	ldr	x2, [sp, #0x38]
1025e1bb0:	add	x0, x1, x2
1025e1bb4:	str	x0, [sp, #0x48]
1025e1bb8:	ldp	x3, x4, [sp, #0xa8]
1025e1bbc:	cbnz	x3, 0x1025e1b98
1025e1bc0:	mov	x1, x0
1025e1bc4:	mov	x2, x1
1025e1bc8:	adrp	x0, 24091 ; 0x1083fc000
1025e1bcc:	add	x0, x0, #0xdc8
1025e1bd0:	bl	0x10008c5b0
1025e1bd4:	str	x0, [sp, #0xa0]
1025e1bd8:	ldr	x3, [sp, #0x88]
1025e1bdc:	ldr	x1, [x3]
1025e1be0:	adrp	x0, 26581 ; 0x108db6000
1025e1be4:	add	x0, x0, #0xe0
1025e1be8:	mov	x2, xzr
1025e1bec:	bl	0x100087710
1025e1bf0:	str	x0, [sp, #0x98]
1025e1bf4:	add	x2, sp, #0xa8
1025e1bf8:	stp	xzr, xzr, [x2]
1025e1bfc:	stp	xzr, xzr, [x2, #0x10]
1025e1c00:	stp	xzr, xzr, [x2, #0x20]
1025e1c04:	stp	xzr, xzr, [x2, #0x30]
1025e1c08:	stp	xzr, xzr, [x2, #0x40]
1025e1c0c:	stp	xzr, xzr, [x2, #0x50]
1025e1c10:	adrp	x0, 26581 ; 0x108db6000
1025e1c14:	add	x0, x0, #0xe0
1025e1c18:	ldr	x1, [sp, #0x88]
1025e1c1c:	bl	0x100025010
1025e1c20:	ldr	x0, [sp, #0x48]
1025e1c24:	ldr	x1, [sp, #0xa0]
1025e1c28:	b	0x1025e1c44
1025e1c2c:	str	x0, [sp, #0x40]
1025e1c30:	str	x1, [sp, #0x78]
1025e1c34:	add	x0, sp, #0xa8
1025e1c38:	bl	0x100025080
1025e1c3c:	ldr	x0, [sp, #0x40]
1025e1c40:	ldr	x1, [sp, #0x78]
1025e1c44:	ldp	x5, x6, [sp, #0xa8]
1025e1c48:	cbz	x5, 0x1025e1d34
1025e1c4c:	str	x0, [sp, #0x40]
1025e1c50:	str	x1, [sp, #0x78]
1025e1c54:	ldp	x2, x3, [x5]
1025e1c58:	ldp	x5, x4, [x6]
1025e1c5c:	cbz	x5, 0x1025e1cf8
1025e1c60:	str	x2, [sp, #0x80]
1025e1c64:	str	x3, [sp, #0x58]
1025e1c68:	mov	x2, x0
1025e1c6c:	mov	x3, x5
1025e1c70:	adrp	x0, 24091 ; 0x1083fc000
1025e1c74:	add	x0, x0, #0xdc8
1025e1c78:	bl	0x100087cb0
1025e1c7c:	ldr	x5, [sp, #0x40]
1025e1c80:	cmp	x0, x5
1025e1c84:	b.hi	0x1025e1d40
1025e1c88:	str	x0, [sp, #0x50]
1025e1c8c:	adrp	x0, 26581 ; 0x108db6000
1025e1c90:	add	x0, x0, #0xe0
1025e1c94:	ldr	x1, [sp, #0x98]
1025e1c98:	ldr	x2, [sp, #0x80]
1025e1c9c:	ldr	x3, [sp, #0x58]
1025e1ca0:	bl	0x10000ad40
1025e1ca4:	ldr	x4, [sp, #0x50]
1025e1ca8:	stp	x4, x4, [x0, #0x8]
1025e1cac:	adrp	x27, 40145 ; 0x10c2b2000
1025e1cb0:	ldr	w5, [x27, #0x360]
1025e1cb4:	ldr	x6, [sp, #0x40]
1025e1cb8:	cmp	x4, x6
1025e1cbc:	cbnz	w5, 0x1025e1cc8
1025e1cc0:	ldr	x2, [sp, #0x78]
1025e1cc4:	b	0x1025e1cdc
1025e1cc8:	ldr	x1, [x0]
1025e1ccc:	bl	0x100091de0
1025e1cd0:	ldr	x2, [sp, #0x78]
1025e1cd4:	stp	x2, x1, [x25]
1025e1cd8:	cmp	x4, x6
1025e1cdc:	str	x2, [x0]
1025e1ce0:	b.hi	0x1025e1d3c
1025e1ce4:	sub	x3, x4, x6
1025e1ce8:	and	x3, x4, x3, asr #63
1025e1cec:	sub	x0, x6, x4
1025e1cf0:	add	x1, x2, x3, lsl #4
1025e1cf4:	b	0x1025e1c2c
1025e1cf8:	adrp	x0, 26581 ; 0x108db6000
1025e1cfc:	add	x0, x0, #0xe0
1025e1d00:	ldr	x1, [sp, #0x98]
1025e1d04:	bl	0x10000ad40
1025e1d08:	stp	xzr, xzr, [x0, #0x8]
1025e1d0c:	adrp	x27, 40145 ; 0x10c2b2000
1025e1d10:	ldr	w4, [x27, #0x360]
1025e1d14:	cbz	w4, 0x1025e1d24
1025e1d18:	ldr	x1, [x0]
1025e1d1c:	bl	0x100091dd0
1025e1d20:	str	x1, [x25]
1025e1d24:	str	xzr, [x0]
1025e1d28:	ldr	x0, [sp, #0x40]
1025e1d2c:	ldr	x1, [sp, #0x78]
1025e1d30:	b	0x1025e1c2c
1025e1d34:	ldr	x0, [sp, #0x98]
1025e1d38:	b	0x1025e1b1c
1025e1d3c:	bl	0x1000920b0
1025e1d40:	bl	0x1000920b0
1025e1d44:	nop
1025e1d48:	stp	x0, x1, [sp, #0x8]
1025e1d4c:	str	x2, [sp, #0x18]
1025e1d50:	mov	x3, x30
1025e1d54:	bl	0x10008fe50
1025e1d58:	ldp	x0, x1, [sp, #0x8]
1025e1d5c:	ldr	x2, [sp, #0x18]
1025e1d60:	b	0x1025e1a30
1025e1d64:	udf	#0x0
1025e1d68:	udf	#0x0
1025e1d6c:	udf	#0x0

# ====== 0x1025e1d70  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*Client).sendsSessionID ======
1025e1d70:	ldr	x16, [x28, #0x10]
1025e1d74:	cmp	sp, x16
1025e1d78:	b.ls	0x1025e1e14
1025e1d7c:	str	x30, [sp, #-0x20]!
1025e1d80:	stur	x29, [sp, #-0x8]
1025e1d84:	sub	x29, sp, #0x8
1025e1d88:	ldr	x3, [x0, #0x48]
1025e1d8c:	cbz	x3, 0x1025e1d98
1025e1d90:	mov	x0, xzr
1025e1d94:	b	0x1025e1e08
1025e1d98:	ldp	x1, x3, [x0, #0x18]
1025e1d9c:	cbnz	x3, 0x1025e1db8
1025e1da0:	adrp	x0, 3665 ; 0x103432000
1025e1da4:	add	x0, x0, #0x7d9
1025e1da8:	mov	x1, #0x16
1025e1dac:	bl	0x1001003c0
1025e1db0:	mov	x3, x1
1025e1db4:	mov	x1, x0
1025e1db8:	cbnz	x3, 0x1025e1dc4
1025e1dbc:	mov	x3, xzr
1025e1dc0:	b	0x1025e1e04
1025e1dc4:	sub	x4, x3, #0x1
1025e1dc8:	ldrsb	x5, [x1, x4]
1025e1dcc:	ubfx	x5, x5, #0, #8
1025e1dd0:	nop
1025e1dd4:	cmp	w5, #0x2f
1025e1dd8:	b.eq	0x1025e1de0
1025e1ddc:	mov	x4, x3
1025e1de0:	cmp	x4, #0x29
1025e1de4:	b.eq	0x1025e1df0
1025e1de8:	orr	x3, xzr, #0x1
1025e1dec:	b	0x1025e1e04
1025e1df0:	adrp	x0, 3845 ; 0x1034e6000
1025e1df4:	add	x0, x0, #0x625
1025e1df8:	mov	x2, #0x29
1025e1dfc:	bl	0x10000c320
1025e1e00:	eor	x3, x0, #0x1
1025e1e04:	eor	x0, x3, #0x1
1025e1e08:	ldur	x29, [sp, #-0x8]
1025e1e0c:	ldr	x30, [sp], #0x20
1025e1e10:	ret
1025e1e14:	str	x0, [sp, #0x8]
1025e1e18:	mov	x3, x30
1025e1e1c:	bl	0x10008fe50
1025e1e20:	ldr	x0, [sp, #0x8]
1025e1e24:	b	0x1025e1d70
1025e1e28:	udf	#0x0
1025e1e2c:	udf	#0x0

# ====== 0x1025e1e30  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*Client).GetModelInfos ======
1025e1e30:	ldr	x16, [x28, #0x10]
1025e1e34:	cmp	sp, x16
1025e1e38:	b.ls	0x1025e1f1c
1025e1e3c:	str	x30, [sp, #-0x50]!
1025e1e40:	stur	x29, [sp, #-0x8]
1025e1e44:	sub	x29, sp, #0x8
1025e1e48:	stp	x1, x2, [sp, #0x60]
1025e1e4c:	ldp	x3, x4, [x0, #0x30]
1025e1e50:	cbnz	x3, 0x1025e1e98
1025e1e54:	ldr	x0, [x0]
1025e1e58:	cbz	x0, 0x1025e1e6c
1025e1e5c:	bl	0x1021f34f0
1025e1e60:	ldur	x29, [sp, #-0x8]
1025e1e64:	ldr	x30, [sp], #0x50
1025e1e68:	ret
1025e1e6c:	orr	x0, xzr, #0x1
1025e1e70:	adrp	x1, 3765 ; 0x103496000
1025e1e74:	add	x1, x1, #0x35e
1025e1e78:	orr	x2, xzr, #0x1e
1025e1e7c:	bl	0x1009658e0
1025e1e80:	mov	x2, x1
1025e1e84:	mov	x1, x0
1025e1e88:	mov	x0, xzr
1025e1e8c:	ldur	x29, [sp, #-0x8]
1025e1e90:	ldr	x30, [sp], #0x50
1025e1e94:	ret
1025e1e98:	ldr	x1, [x3, #0x28]
1025e1e9c:	mov	x0, x4
1025e1ea0:	blr	x1
1025e1ea4:	cbnz	x3, 0x1025e1f04
1025e1ea8:	stp	x1, x2, [sp, #0x30]
1025e1eac:	str	x0, [sp, #0x40]
1025e1eb0:	orr	x0, xzr, #0x30
1025e1eb4:	adrp	x1, 25652 ; 0x108a15000
1025e1eb8:	add	x1, x1, #0x558
1025e1ebc:	orr	x2, xzr, #0x1
1025e1ec0:	bl	0x100022750
1025e1ec4:	ldp	x3, x4, [sp, #0x30]
1025e1ec8:	stp	x3, x4, [x0, #0x10]
1025e1ecc:	adrp	x27, 40145 ; 0x10c2b2000
1025e1ed0:	ldr	w3, [x27, #0x360]
1025e1ed4:	cbnz	w3, 0x1025e1ee0
1025e1ed8:	ldr	x3, [sp, #0x40]
1025e1edc:	b	0x1025e1eec
1025e1ee0:	bl	0x100091dd0
1025e1ee4:	ldr	x3, [sp, #0x40]
1025e1ee8:	str	x3, [x25]
1025e1eec:	str	x3, [x0, #0x8]
1025e1ef0:	mov	x1, xzr
1025e1ef4:	mov	x2, xzr
1025e1ef8:	ldur	x29, [sp, #-0x8]
1025e1efc:	ldr	x30, [sp], #0x50
1025e1f00:	ret
1025e1f04:	mov	x0, xzr
1025e1f08:	mov	x1, x3
1025e1f0c:	mov	x2, x4
1025e1f10:	ldur	x29, [sp, #-0x8]
1025e1f14:	ldr	x30, [sp], #0x50
1025e1f18:	ret
1025e1f1c:	stp	x0, x1, [sp, #0x8]
1025e1f20:	str	x2, [sp, #0x18]
1025e1f24:	mov	x3, x30
1025e1f28:	bl	0x10008fe50
1025e1f2c:	ldp	x0, x1, [sp, #0x8]
1025e1f30:	ldr	x2, [sp, #0x18]
1025e1f34:	b	0x1025e1e30
1025e1f38:	udf	#0x0
1025e1f3c:	udf	#0x0

# ====== 0x1025e1f40  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*Client).GetCascadeModelConfigData ======
1025e1f40:	ldr	x16, [x28, #0x10]
1025e1f44:	cmp	sp, x16
1025e1f48:	b.ls	0x1025e1fa0
1025e1f4c:	str	x30, [sp, #-0x30]!
1025e1f50:	stur	x29, [sp, #-0x8]
1025e1f54:	sub	x29, sp, #0x8
1025e1f58:	stp	x1, x2, [sp, #0x40]
1025e1f5c:	ldr	x0, [x0]
1025e1f60:	cbz	x0, 0x1025e1f74
1025e1f64:	bl	0x1021f3b10
1025e1f68:	ldur	x29, [sp, #-0x8]
1025e1f6c:	ldr	x30, [sp], #0x30
1025e1f70:	ret
1025e1f74:	orr	x0, xzr, #0x1
1025e1f78:	adrp	x1, 3765 ; 0x103496000
1025e1f7c:	add	x1, x1, #0x35e
1025e1f80:	orr	x2, xzr, #0x1e
1025e1f84:	bl	0x1009658e0
1025e1f88:	mov	x2, x1
1025e1f8c:	mov	x1, x0
1025e1f90:	mov	x0, xzr
1025e1f94:	ldur	x29, [sp, #-0x8]
1025e1f98:	ldr	x30, [sp], #0x30
1025e1f9c:	ret
1025e1fa0:	stp	x0, x1, [sp, #0x8]
1025e1fa4:	str	x2, [sp, #0x18]
1025e1fa8:	mov	x3, x30
1025e1fac:	bl	0x10008fe50
1025e1fb0:	ldp	x0, x1, [sp, #0x8]
1025e1fb4:	ldr	x2, [sp, #0x18]
1025e1fb8:	b	0x1025e1f40
1025e1fbc:	udf	#0x0

# ====== 0x1025e1fc0  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*Client).getModelInfoFromKey ======
1025e1fc0:	ldr	x16, [x28, #0x10]
1025e1fc4:	cmp	sp, x16
1025e1fc8:	b.ls	0x1025e2018
1025e1fcc:	str	x30, [sp, #-0x30]!
1025e1fd0:	stur	x29, [sp, #-0x8]
1025e1fd4:	sub	x29, sp, #0x8
1025e1fd8:	stp	x1, x2, [sp, #0x40]
1025e1fdc:	ldp	x4, x0, [x0, #0x30]
1025e1fe0:	cbz	x4, 0x1025e1ffc
1025e1fe4:	ldr	x2, [x4, #0x20]
1025e1fe8:	mov	x1, x3
1025e1fec:	blr	x2
1025e1ff0:	ldur	x29, [sp, #-0x8]
1025e1ff4:	ldr	x30, [sp], #0x30
1025e1ff8:	ret
1025e1ffc:	mov	x0, x1
1025e2000:	mov	x1, x2
1025e2004:	mov	x2, x3
1025e2008:	bl	0x100c19dd0
1025e200c:	ldur	x29, [sp, #-0x8]
1025e2010:	ldr	x30, [sp], #0x30
1025e2014:	ret
1025e2018:	stp	x0, x1, [sp, #0x8]
1025e201c:	str	x2, [sp, #0x18]
1025e2020:	str	w3, [sp, #0x20]
1025e2024:	mov	x3, x30
1025e2028:	bl	0x10008fe50
1025e202c:	ldp	x0, x1, [sp, #0x8]
1025e2030:	ldr	x2, [sp, #0x18]
1025e2034:	ldrsw	x3, [sp, #0x20]
1025e2038:	b	0x1025e1fc0
1025e203c:	udf	#0x0

# ====== 0x1025e2040  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*Client).GetChatMessage ======
1025e2040:	ldr	x16, [x28, #0x10]
1025e2044:	sub	x17, sp, #0xd0
1025e2048:	cmp	x17, x16
1025e204c:	b.ls	0x1025e25fc
1025e2050:	sub	x20, sp, #0x150
1025e2054:	stp	x29, x30, [x20, #-0x8]
1025e2058:	mov	sp, x20
1025e205c:	sub	x29, sp, #0x8
1025e2060:	str	x0, [sp, #0x158]
1025e2064:	stp	x2, x3, [sp, #0x168]
1025e2068:	str	x1, [sp, #0x160]
1025e206c:	bl	0x1025e1a30
1025e2070:	cbnz	x1, 0x1025e21e4
1025e2074:	str	x0, [sp, #0xd8]
1025e2078:	ldr	x16, [sp, #0x170]
1025e207c:	ldr	x17, [x16, #0x40]
1025e2080:	cbnz	x17, 0x1025e2118
1025e2084:	ldr	x17, [sp, #0x158]
1025e2088:	ldr	x19, [x17]
1025e208c:	cbz	x19, 0x1025e20e8
1025e2090:	ldr	x20, [x17, #0x30]
1025e2094:	cbnz	x20, 0x1025e20e8
1025e2098:	mov	x0, x19
1025e209c:	ldp	x1, x2, [sp, #0x160]
1025e20a0:	bl	0x1021f34f0
1025e20a4:	cbnz	x1, 0x1025e20b8
1025e20a8:	ldp	x16, x17, [x0, #0x8]
1025e20ac:	mov	x14, xzr
1025e20b0:	ldr	x19, [sp, #0x170]
1025e20b4:	b	0x1025e25cc
1025e20b8:	orr	x0, xzr, #0x1
1025e20bc:	adrp	x3, 3812 ; 0x1034c6000
1025e20c0:	add	x3, x3, #0x5c8
1025e20c4:	mov	x4, #0x24
1025e20c8:	bl	0x100965df0
1025e20cc:	mov	x2, x0
1025e20d0:	mov	x3, x1
1025e20d4:	mov	x0, xzr
1025e20d8:	mov	x1, xzr
1025e20dc:	ldp	x29, x30, [sp, #-0x8]
1025e20e0:	add	sp, sp, #0x150
1025e20e4:	ret
1025e20e8:	ldrsw	x3, [x16, #0x3c]
1025e20ec:	cbnz	w3, 0x1025e20f8
1025e20f0:	mov	x1, xzr
1025e20f4:	b	0x1025e25c0
1025e20f8:	mov	x0, x17
1025e20fc:	ldp	x1, x2, [sp, #0x160]
1025e2100:	bl	0x1025e1fc0
1025e2104:	cbz	x1, 0x1025e210c
1025e2108:	mov	x0, xzr
1025e210c:	ldr	x16, [sp, #0x170]
1025e2110:	mov	x1, x0
1025e2114:	b	0x1025e25c0
1025e2118:	ldrsw	x4, [x16, #0x3c]
1025e211c:	cmp	w4, #0x0
1025e2120:	mov	x5, #0x146
1025e2124:	csel	x3, x5, x4, eq
1025e2128:	ldp	x0, x1, [sp, #0x158]
1025e212c:	ldr	x2, [sp, #0x168]
1025e2130:	bl	0x1025e1fc0
1025e2134:	cbz	x1, 0x1025e213c
1025e2138:	mov	x0, xzr
1025e213c:	cbnz	x0, 0x1025e214c
1025e2140:	ldr	x16, [sp, #0x170]
1025e2144:	ldr	x0, [x16, #0x40]
1025e2148:	b	0x1025e2214
1025e214c:	str	x0, [sp, #0xf0]
1025e2150:	ldr	x4, [sp, #0x170]
1025e2154:	ldr	x3, [x4, #0x40]
1025e2158:	mov	x1, x0
1025e215c:	adrp	x2, 26965 ; 0x108f37000
1025e2160:	add	x2, x2, #0xc8
1025e2164:	mov	x0, x2
1025e2168:	bl	0x1003f8b50
1025e216c:	ldr	x4, [sp, #0x170]
1025e2170:	ldr	x5, [x4, #0x40]
1025e2174:	cbz	x5, 0x1025e2180
1025e2178:	ldr	x1, [x5, #0x28]
1025e217c:	b	0x1025e2184
1025e2180:	mov	x1, xzr
1025e2184:	cbz	x1, 0x1025e21d8
1025e2188:	adrp	x0, 26977 ; 0x108f43000
1025e218c:	add	x0, x0, #0xbe8
1025e2190:	bl	0x1003f8d20
1025e2194:	adrp	x2, 26977 ; 0x108f43000
1025e2198:	add	x2, x2, #0xbe8
1025e219c:	cmp	x0, x2
1025e21a0:	b.ne	0x1025e25ac
1025e21a4:	adrp	x27, 40144 ; 0x10c2b2000
1025e21a8:	ldr	w16, [x27, #0x360]
1025e21ac:	cbnz	w16, 0x1025e21b8
1025e21b0:	ldr	x0, [sp, #0xf0]
1025e21b4:	b	0x1025e21d0
1025e21b8:	ldr	x0, [sp, #0xf0]
1025e21bc:	ldr	x16, [x0, #0x28]
1025e21c0:	str	x16, [sp, #0xc0]
1025e21c4:	bl	0x100091de0
1025e21c8:	ldr	x16, [sp, #0xc0]
1025e21cc:	stp	x1, x16, [x25]
1025e21d0:	str	x1, [x0, #0x28]
1025e21d4:	ldr	x4, [sp, #0x170]
1025e21d8:	mov	x16, x4
1025e21dc:	ldr	x0, [sp, #0xf0]
1025e21e0:	b	0x1025e2214
1025e21e4:	orr	x0, xzr, #0x1
1025e21e8:	adrp	x3, 3764 ; 0x103496000
1025e21ec:	add	x3, x3, #0x340
1025e21f0:	orr	x4, xzr, #0x1e
1025e21f4:	bl	0x100965df0
1025e21f8:	mov	x2, x0
1025e21fc:	mov	x3, x1
1025e2200:	mov	x0, xzr
1025e2204:	mov	x1, xzr
1025e2208:	ldp	x29, x30, [sp, #-0x8]
1025e220c:	add	sp, sp, #0x150
1025e2210:	ret
1025e2214:	cbz	x0, 0x1025e2558
1025e2218:	str	x0, [sp, #0xf0]
1025e221c:	ldr	x17, [sp, #0x158]
1025e2220:	ldrb	w19, [x17, #0x40]
1025e2224:	tbnz	w19, #0x0, 0x1025e2238
1025e2228:	mov	x1, xzr
1025e222c:	mov	x2, xzr
1025e2230:	mov	x13, xzr
1025e2234:	b	0x1025e22b0
1025e2238:	ldp	x3, x4, [x16, #0xc0]
1025e223c:	str	x4, [sp, #0x98]
1025e2240:	str	x3, [sp, #0xc8]
1025e2244:	orr	x0, xzr, #0x18
1025e2248:	adrp	x1, 24850 ; 0x1086f4000
1025e224c:	add	x1, x1, #0xed8
1025e2250:	orr	x2, xzr, #0x1
1025e2254:	bl	0x100022040
1025e2258:	adrp	x3, -2 ; 0x1025e0000
1025e225c:	add	x3, x3, #0x90
1025e2260:	str	x3, [x0]
1025e2264:	ldr	x3, [sp, #0x98]
1025e2268:	str	x3, [x0, #0x10]
1025e226c:	adrp	x27, 40144 ; 0x10c2b2000
1025e2270:	ldr	w3, [x27, #0x360]
1025e2274:	cbnz	w3, 0x1025e2280
1025e2278:	ldr	x16, [sp, #0xc8]
1025e227c:	b	0x1025e228c
1025e2280:	bl	0x100091dd0
1025e2284:	ldr	x16, [sp, #0xc8]
1025e2288:	str	x16, [x25]
1025e228c:	str	x16, [x0, #0x8]
1025e2290:	add	x13, sp, #0x128
1025e2294:	stp	xzr, xzr, [x13]
1025e2298:	stp	xzr, xzr, [x13, #0x10]
1025e229c:	str	x0, [sp, #0x128]
1025e22a0:	ldr	x0, [sp, #0xf0]
1025e22a4:	ldr	x16, [sp, #0x170]
1025e22a8:	orr	x1, xzr, #0x1
1025e22ac:	orr	x2, xzr, #0x4
1025e22b0:	ldp	x17, x19, [x16, #0x10]
1025e22b4:	ldp	x3, x4, [x16, #0x20]
1025e22b8:	ldr	x5, [x16, #0x30]
1025e22bc:	ldr	x6, [x16, #0x50]
1025e22c0:	ldp	x7, x8, [x16, #0x60]
1025e22c4:	ldp	x9, x10, [x16, #0x70]
1025e22c8:	ldp	x11, x12, [x16, #0xc0]
1025e22cc:	nop
1025e22d0:	mov	x14, x1
1025e22d4:	mov	x15, x2
1025e22d8:	mov	x1, x17
1025e22dc:	mov	x2, x19
1025e22e0:	bl	0x1025dd310
1025e22e4:	cbnz	x4, 0x1025e2520
1025e22e8:	str	x1, [sp, #0xb0]
1025e22ec:	str	x0, [sp, #0x100]
1025e22f0:	str	x2, [sp, #0xb8]
1025e22f4:	str	x3, [sp, #0xf8]
1025e22f8:	ldr	x0, [sp, #0x158]
1025e22fc:	bl	0x1025e1d70
1025e2300:	tbnz	w0, #0x0, 0x1025e232c
1025e2304:	ldr	x4, [sp, #0xf8]
1025e2308:	ldr	x5, [x4]
1025e230c:	cbz	x5, 0x1025e232c
1025e2310:	ldr	x1, [x5, #0x40]
1025e2314:	adrp	x0, 23424 ; 0x108162000
1025e2318:	add	x0, x0, #0xe40
1025e231c:	adrp	x2, 3397 ; 0x103327000
1025e2320:	add	x2, x2, #0xf98
1025e2324:	mov	x3, #0x9
1025e2328:	bl	0x10000b1f0
1025e232c:	ldr	x4, [sp, #0xf0]
1025e2330:	ldp	x2, x3, [x4, #0x38]
1025e2334:	str	x3, [sp, #0xa8]
1025e2338:	str	x2, [sp, #0xe8]
1025e233c:	adrp	x27, 40062 ; 0x10c260000
1025e2340:	ldr	x1, [x27, #0x4a8]
1025e2344:	adrp	x0, 23428 ; 0x108166000
1025e2348:	add	x0, x0, #0xad0
1025e234c:	bl	0x10000aaa0
1025e2350:	ldr	x4, [sp, #0xf0]
1025e2354:	ldp	x4, x5, [x4, #0x60]
1025e2358:	ldr	x6, [sp, #0xd8]
1025e235c:	ldr	x6, [x6, #0xa8]
1025e2360:	ldp	x7, x8, [x0]
1025e2364:	ldr	x6, [x6]
1025e2368:	tst	w1, #0x1
1025e236c:	ldr	x9, [sp, #0xa8]
1025e2370:	csel	x8, x8, x9, ne
1025e2374:	ldr	x9, [sp, #0xe8]
1025e2378:	csel	x7, x7, x9, ne
1025e237c:	cmp	x5, #0x0
1025e2380:	csel	x4, x4, x7, ne
1025e2384:	csel	x5, x5, x8, ne
1025e2388:	ldr	x0, [sp, #0xf8]
1025e238c:	cbz	x0, 0x1025e23d4
1025e2390:	nop
1025e2394:	ldr	x1, [x0, #0x8]
1025e2398:	cbz	x1, 0x1025e23d4
1025e239c:	ldr	x2, [x1, #0x20]
1025e23a0:	cbnz	x2, 0x1025e23d4
1025e23a4:	nop
1025e23a8:	orr	x2, xzr, #0x4
1025e23ac:	str	x2, [x1, #0x20]
1025e23b0:	adrp	x27, 40144 ; 0x10c2b2000
1025e23b4:	ldr	w2, [x27, #0x360]
1025e23b8:	cbz	w2, 0x1025e23c8
1025e23bc:	ldr	x2, [x1, #0x18]
1025e23c0:	bl	0x100091dd0
1025e23c4:	str	x2, [x25]
1025e23c8:	adrp	x2, 3311 ; 0x1032d1000
1025e23cc:	add	x2, x2, #0xe77
1025e23d0:	str	x2, [x1, #0x18]
1025e23d4:	str	x5, [sp, #0xa0]
1025e23d8:	str	x4, [sp, #0xe0]
1025e23dc:	str	x6, [sp, #0x120]
1025e23e0:	cbz	x0, 0x1025e23f4
1025e23e4:	ldr	x1, [x0, #0x180]
1025e23e8:	cbz	x1, 0x1025e23f4
1025e23ec:	ldrb	w1, [x1]
1025e23f0:	b	0x1025e23f8
1025e23f4:	orr	x1, xzr, #0x1
1025e23f8:	strb	w1, [sp, #0x97]
1025e23fc:	adrp	x0, 26224 ; 0x108c52000
1025e2400:	add	x0, x0, #0x178
1025e2404:	bl	0x100021410
1025e2408:	adrp	x1, -5186 ; 0x1011a0000
1025e240c:	add	x1, x1, #0x690
1025e2410:	str	x1, [x0]
1025e2414:	adrp	x27, 40144 ; 0x10c2b2000
1025e2418:	ldr	w1, [x27, #0x360]
1025e241c:	cbnz	w1, 0x1025e2438
1025e2420:	ldr	x2, [sp, #0xf8]
1025e2424:	ldr	x3, [sp, #0x120]
1025e2428:	ldr	x4, [sp, #0x168]
1025e242c:	ldr	x5, [sp, #0xe0]
1025e2430:	ldr	x6, [sp, #0x100]
1025e2434:	b	0x1025e245c
1025e2438:	bl	0x100091e10
1025e243c:	ldr	x2, [sp, #0xf8]
1025e2440:	ldr	x3, [sp, #0x120]
1025e2444:	stp	x2, x3, [x25]
1025e2448:	ldr	x4, [sp, #0x168]
1025e244c:	ldr	x5, [sp, #0xe0]
1025e2450:	stp	x4, x5, [x25, #0x10]
1025e2454:	ldr	x6, [sp, #0x100]
1025e2458:	str	x6, [x25, #0x20]
1025e245c:	str	x2, [x0, #0x8]
1025e2460:	ldrb	w2, [sp, #0x97]
1025e2464:	strb	w2, [x0, #0x10]
1025e2468:	ldr	x2, [sp, #0x160]
1025e246c:	stp	x3, x2, [x0, #0x18]
1025e2470:	stp	x4, x5, [x0, #0x28]
1025e2474:	ldr	x2, [sp, #0xa0]
1025e2478:	stp	x2, x6, [x0, #0x38]
1025e247c:	ldp	x2, x3, [sp, #0xb0]
1025e2480:	stp	x2, x3, [x0, #0x48]
1025e2484:	mov	x1, x0
1025e2488:	adrp	x0, 20729 ; 0x1076db000
1025e248c:	add	x0, x0, #0xd20
1025e2490:	bl	0x1019aca60
1025e2494:	str	x0, [sp, #0x118]
1025e2498:	str	x1, [sp, #0xd0]
1025e249c:	orr	x0, xzr, #0x40
1025e24a0:	adrp	x1, 26123 ; 0x108bed000
1025e24a4:	add	x1, x1, #0x0
1025e24a8:	orr	x2, xzr, #0x1
1025e24ac:	bl	0x100022b20
1025e24b0:	ldr	x2, [sp, #0x160]
1025e24b4:	str	x2, [x0]
1025e24b8:	adrp	x27, 40144 ; 0x10c2b2000
1025e24bc:	ldr	w2, [x27, #0x360]
1025e24c0:	cbnz	w2, 0x1025e24d4
1025e24c4:	ldr	x4, [sp, #0x168]
1025e24c8:	ldr	x5, [sp, #0x118]
1025e24cc:	ldr	x6, [sp, #0xd0]
1025e24d0:	b	0x1025e24ec
1025e24d4:	bl	0x100091df0
1025e24d8:	ldr	x4, [sp, #0x168]
1025e24dc:	ldr	x5, [sp, #0x118]
1025e24e0:	stp	x4, x5, [x25]
1025e24e4:	ldr	x6, [sp, #0xd0]
1025e24e8:	str	x6, [x25, #0x10]
1025e24ec:	stp	x4, x5, [x0, #0x8]
1025e24f0:	str	x6, [x0, #0x18]
1025e24f4:	ldr	x4, [sp, #0x158]
1025e24f8:	ldrb	w4, [x4, #0x40]
1025e24fc:	strb	w4, [x0, #0x20]
1025e2500:	mov	x1, x0
1025e2504:	mov	x2, xzr
1025e2508:	mov	x3, xzr
1025e250c:	adrp	x0, 27067 ; 0x108f9d000
1025e2510:	add	x0, x0, #0xd60
1025e2514:	ldp	x29, x30, [sp, #-0x8]
1025e2518:	add	sp, sp, #0x150
1025e251c:	ret
1025e2520:	orr	x0, xzr, #0x1
1025e2524:	mov	x1, x4
1025e2528:	mov	x2, x5
1025e252c:	adrp	x3, 3838 ; 0x1034e0000
1025e2530:	add	x3, x3, #0x355
1025e2534:	mov	x4, #0x28
1025e2538:	bl	0x100965df0
1025e253c:	mov	x2, x0
1025e2540:	mov	x3, x1
1025e2544:	mov	x0, xzr
1025e2548:	mov	x1, xzr
1025e254c:	ldp	x29, x30, [sp, #-0x8]
1025e2550:	add	sp, sp, #0x150
1025e2554:	ret
1025e2558:	stp	xzr, xzr, [sp, #0x108]
1025e255c:	ldrsw	x0, [x16, #0x3c]
1025e2560:	bl	0x10001dac0
1025e2564:	adrp	x1, 25020 ; 0x10879e000
1025e2568:	add	x1, x1, #0xa30
1025e256c:	stp	x1, x0, [sp, #0x108]
1025e2570:	orr	x0, xzr, #0x1
1025e2574:	adrp	x1, 3825 ; 0x1034d3000
1025e2578:	add	x1, x1, #0xc2e
1025e257c:	mov	x2, #0x26
1025e2580:	add	x3, sp, #0x108
1025e2584:	mov	x4, x0
1025e2588:	mov	x5, x0
1025e258c:	bl	0x100965a20
1025e2590:	mov	x2, x0
1025e2594:	mov	x3, x1
1025e2598:	mov	x0, xzr
1025e259c:	mov	x1, xzr
1025e25a0:	ldp	x29, x30, [sp, #-0x8]
1025e25a4:	add	sp, sp, #0x150
1025e25a8:	ret
1025e25ac:	adrp	x1, 22036 ; 0x107bf6000
1025e25b0:	add	x1, x1, #0xdd8
1025e25b4:	adrp	x2, 24473 ; 0x10857b000
1025e25b8:	add	x2, x2, #0x940
1025e25bc:	bl	0x10001d830
1025e25c0:	mov	x0, x1
1025e25c4:	b	0x1025e2214
1025e25c8:	add	x14, x14, #0x1
1025e25cc:	cmp	x14, x17
1025e25d0:	b.ge	0x1025e25ec
1025e25d4:	ldr	x0, [x16, x14, lsl #3]
1025e25d8:	ldrsw	x20, [x0, #0x8]
1025e25dc:	ldrsw	x21, [x19, #0x3c]
1025e25e0:	cmp	w21, w20
1025e25e4:	b.ne	0x1025e25c8
1025e25e8:	b	0x1025e25f0
1025e25ec:	mov	x0, xzr
1025e25f0:	mov	x16, x19
1025e25f4:	mov	x1, x0
1025e25f8:	b	0x1025e25c0
1025e25fc:	stp	x0, x1, [sp, #0x8]
1025e2600:	stp	x2, x3, [sp, #0x18]
1025e2604:	mov	x3, x30
1025e2608:	bl	0x10008fe50
1025e260c:	ldp	x0, x1, [sp, #0x8]
1025e2610:	ldp	x2, x3, [sp, #0x18]
1025e2614:	b	0x1025e2040
1025e2618:	udf	#0x0
1025e261c:	udf	#0x0

# ====== 0x1025e2620  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*geminiModelResponseStream).Receive ======
1025e2620:	ldr	x16, [x28, #0x10]
1025e2624:	sub	x17, sp, #0x10
1025e2628:	cmp	x17, x16
1025e262c:	b.ls	0x1025e27e4
1025e2630:	str	x30, [sp, #-0x90]!
1025e2634:	stur	x29, [sp, #-0x8]
1025e2638:	sub	x29, sp, #0x8
1025e263c:	str	x0, [sp, #0x98]
1025e2640:	ldr	x26, [x0, #0x10]
1025e2644:	ldr	x0, [x26]
1025e2648:	blr	x0
1025e264c:	tbz	w3, #0x0, 0x1025e27d4
1025e2650:	cbz	x1, 0x1025e2764
1025e2654:	str	x2, [sp, #0x60]
1025e2658:	str	x1, [sp, #0x50]
1025e265c:	adrp	x27, 39803 ; 0x10c15d000
1025e2660:	add	x27, x27, #0xe20
1025e2664:	ldp	x4, x3, [x27]
1025e2668:	mov	x0, x1
1025e266c:	mov	x1, x2
1025e2670:	mov	x2, x4
1025e2674:	bl	0x10093bf90
1025e2678:	tbnz	w0, #0x0, 0x1025e2688
1025e267c:	ldr	x0, [sp, #0x50]
1025e2680:	ldr	x1, [sp, #0x60]
1025e2684:	b	0x1025e26f4
1025e2688:	ldr	x1, [sp, #0x98]
1025e268c:	ldp	x1, x0, [x1]
1025e2690:	ldr	x1, [x1, #0x28]
1025e2694:	blr	x1
1025e2698:	cbz	x0, 0x1025e26a8
1025e269c:	ldr	x0, [sp, #0x50]
1025e26a0:	ldr	x1, [sp, #0x60]
1025e26a4:	b	0x1025e26f4
1025e26a8:	adrp	x27, 39803 ; 0x10c15d000
1025e26ac:	add	x27, x27, #0xe30
1025e26b0:	ldp	x1, x2, [x27]
1025e26b4:	stp	xzr, xzr, [sp, #0x68]
1025e26b8:	ldr	x0, [sp, #0x50]
1025e26bc:	cbz	x0, 0x1025e26c8
1025e26c0:	ldr	x8, [x0, #0x8]
1025e26c4:	b	0x1025e26cc
1025e26c8:	mov	x8, x0
1025e26cc:	ldr	x9, [sp, #0x60]
1025e26d0:	stp	x8, x9, [sp, #0x68]
1025e26d4:	orr	x0, xzr, #0x1
1025e26d8:	adrp	x3, 3709 ; 0x10345f000
1025e26dc:	add	x3, x3, #0xff
1025e26e0:	mov	x4, #0x19
1025e26e4:	add	x5, sp, #0x68
1025e26e8:	mov	x6, x0
1025e26ec:	mov	x7, x0
1025e26f0:	bl	0x100965ef0
1025e26f4:	ldr	x2, [sp, #0x98]
1025e26f8:	ldr	x3, [x2, #0x28]
1025e26fc:	cbz	x3, 0x1025e2734
1025e2700:	cbnz	x0, 0x1025e2710
1025e2704:	mov	x0, xzr
1025e2708:	mov	x1, xzr
1025e270c:	b	0x1025e2734
1025e2710:	stp	x0, x1, [sp, #0x78]
1025e2714:	adrp	x0, 25169 ; 0x108833000
1025e2718:	add	x0, x0, #0x500
1025e271c:	add	x1, sp, #0x78
1025e2720:	bl	0x10001d960
1025e2724:	ldr	x2, [sp, #0x98]
1025e2728:	mov	x1, x0
1025e272c:	adrp	x0, 26984 ; 0x108f4a000
1025e2730:	add	x0, x0, #0xbc8
1025e2734:	str	x0, [x2, #0x30]
1025e2738:	adrp	x27, 40144 ; 0x10c2b2000
1025e273c:	ldr	w3, [x27, #0x360]
1025e2740:	cbz	w3, 0x1025e2750
1025e2744:	ldr	x3, [x2, #0x38]
1025e2748:	bl	0x100091de0
1025e274c:	stp	x1, x3, [x25]
1025e2750:	str	x1, [x2, #0x38]
1025e2754:	mov	x0, xzr
1025e2758:	ldur	x29, [sp, #-0x8]
1025e275c:	ldr	x30, [sp], #0x90
1025e2760:	ret
1025e2764:	str	x0, [sp, #0x58]
1025e2768:	bl	0x1025e2870
1025e276c:	adrp	x27, 40144 ; 0x10c2b2000
1025e2770:	ldr	w1, [x27, #0x360]
1025e2774:	cbnz	w1, 0x1025e2780
1025e2778:	ldr	x1, [sp, #0x98]
1025e277c:	b	0x1025e2790
1025e2780:	ldr	x1, [sp, #0x98]
1025e2784:	ldr	x2, [x1, #0x28]
1025e2788:	bl	0x100091de0
1025e278c:	stp	x0, x2, [x25]
1025e2790:	str	x0, [x1, #0x28]
1025e2794:	ldrb	w1, [x1, #0x20]
1025e2798:	tbz	w1, #0x0, 0x1025e27c4
1025e279c:	ldr	x1, [sp, #0x58]
1025e27a0:	ldp	x1, x2, [x1, #0x50]
1025e27a4:	str	x2, [x0, #0x110]
1025e27a8:	adrp	x27, 40144 ; 0x10c2b2000
1025e27ac:	ldr	w2, [x27, #0x360]
1025e27b0:	cbz	w2, 0x1025e27c0
1025e27b4:	ldr	x2, [x0, #0x108]
1025e27b8:	bl	0x100091de0
1025e27bc:	stp	x1, x2, [x25]
1025e27c0:	str	x1, [x0, #0x108]
1025e27c4:	orr	x0, xzr, #0x1
1025e27c8:	ldur	x29, [sp, #-0x8]
1025e27cc:	ldr	x30, [sp], #0x90
1025e27d0:	ret
1025e27d4:	mov	x0, xzr
1025e27d8:	ldur	x29, [sp, #-0x8]
1025e27dc:	ldr	x30, [sp], #0x90
1025e27e0:	ret
1025e27e4:	str	x0, [sp, #0x8]
1025e27e8:	mov	x3, x30
1025e27ec:	bl	0x10008fe50
1025e27f0:	ldr	x0, [sp, #0x8]
1025e27f4:	b	0x1025e2620
1025e27f8:	udf	#0x0
1025e27fc:	udf	#0x0

# ====== 0x1025e2800  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*geminiModelResponseStream).Msg ======
1025e2800:	ldr	x0, [x0, #0x28]
1025e2804:	ret
1025e2808:	udf	#0x0
1025e280c:	udf	#0x0

# ====== 0x1025e2810  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*geminiModelResponseStream).Err ======
1025e2810:	ldp	x0, x1, [x0, #0x30]
1025e2814:	ret
1025e2818:	udf	#0x0
1025e281c:	udf	#0x0

# ====== 0x1025e2820  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*geminiModelResponseStream).Close ======
1025e2820:	ldr	x16, [x28, #0x10]
1025e2824:	cmp	sp, x16
1025e2828:	b.ls	0x1025e2858
1025e282c:	str	x30, [sp, #-0x10]!
1025e2830:	stur	x29, [sp, #-0x8]
1025e2834:	sub	x29, sp, #0x8
1025e2838:	ldr	x26, [x0, #0x18]
1025e283c:	ldr	x0, [x26]
1025e2840:	blr	x0
1025e2844:	mov	x0, xzr
1025e2848:	mov	x1, xzr
1025e284c:	ldur	x29, [sp, #-0x8]
1025e2850:	ldr	x30, [sp], #0x10
1025e2854:	ret
1025e2858:	str	x0, [sp, #0x8]
1025e285c:	mov	x3, x30
1025e2860:	bl	0x10008fe50
1025e2864:	ldr	x0, [sp, #0x8]
1025e2868:	b	0x1025e2820
1025e286c:	udf	#0x0

# ====== 0x1025e2870  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.convertGeminiResponseToAPIServerResponse ======
1025e2870:	ldr	x16, [x28, #0x10]
1025e2874:	sub	x17, sp, #0xb0
1025e2878:	cmp	x17, x16
1025e287c:	b.ls	0x1025e2fec
1025e2880:	sub	x20, sp, #0x130
1025e2884:	stp	x29, x30, [x20, #-0x8]
1025e2888:	mov	sp, x20
1025e288c:	sub	x29, sp, #0x8
1025e2890:	str	x0, [sp, #0x138]
1025e2894:	adrp	x0, 26838 ; 0x108eb8000
1025e2898:	add	x0, x0, #0x968
1025e289c:	bl	0x100021410
1025e28a0:	ldr	x1, [sp, #0x138]
1025e28a4:	ldp	x2, x3, [x1, #0x50]
1025e28a8:	str	x3, [x0, #0x10]
1025e28ac:	adrp	x27, 40144 ; 0x10c2b2000
1025e28b0:	ldr	w3, [x27, #0x360]
1025e28b4:	cbz	w3, 0x1025e28c0
1025e28b8:	bl	0x100091dd0
1025e28bc:	str	x2, [x25]
1025e28c0:	str	x2, [x0, #0x8]
1025e28c4:	ldp	x2, x3, [x1, #0x38]
1025e28c8:	str	x3, [x0, #0x100]
1025e28cc:	adrp	x27, 40144 ; 0x10c2b2000
1025e28d0:	ldr	w3, [x27, #0x360]
1025e28d4:	cbz	w3, 0x1025e28e0
1025e28d8:	bl	0x100091dd0
1025e28dc:	str	x2, [x25]
1025e28e0:	str	x0, [sp, #0xf8]
1025e28e4:	str	x2, [x0, #0xf8]
1025e28e8:	mov	x0, x1
1025e28ec:	bl	0x1025e0100
1025e28f0:	adrp	x27, 40144 ; 0x10c2b2000
1025e28f4:	ldr	w1, [x27, #0x360]
1025e28f8:	cbnz	w1, 0x1025e2904
1025e28fc:	ldr	x5, [sp, #0xf8]
1025e2900:	b	0x1025e2914
1025e2904:	ldr	x5, [sp, #0xf8]
1025e2908:	ldr	x6, [x5, #0x48]
1025e290c:	bl	0x100091de0
1025e2910:	stp	x0, x6, [x25]
1025e2914:	str	x0, [x5, #0x48]
1025e2918:	ldr	x6, [sp, #0x138]
1025e291c:	ldp	x7, x8, [x6, #0x8]
1025e2920:	str	x8, [sp, #0xd0]
1025e2924:	str	x7, [sp, #0x110]
1025e2928:	mov	x9, xzr
1025e292c:	b	0x1025e2934
1025e2930:	add	x9, x9, #0x1
1025e2934:	cmp	x9, x8
1025e2938:	b.ge	0x1025e2be4
1025e293c:	ldr	x10, [x7, x9, lsl #3]
1025e2940:	ldr	x11, [x10]
1025e2944:	cbz	x11, 0x1025e2964
1025e2948:	str	x9, [sp, #0xc8]
1025e294c:	str	x10, [sp, #0xf0]
1025e2950:	ldp	x11, x12, [x11]
1025e2954:	str	x12, [sp, #0xc0]
1025e2958:	str	x11, [sp, #0x108]
1025e295c:	mov	x13, xzr
1025e2960:	b	0x1025e2ce4
1025e2964:	ldp	x11, x12, [x10, #0x28]
1025e2968:	cbz	x12, 0x1025e2930
1025e296c:	sub	x12, x12, #0x4
1025e2970:	cmp	x12, #0x13
1025e2974:	b.hi	0x1025e2bb4
1025e2978:	adrp	x0, 20814 ; 0x107730000
1025e297c:	add	x0, x0, #0x6c0
1025e2980:	ldr	x27, [x0, x12, lsl #3]
1025e2984:	br	x27
1025e2988:	ldr	w11, [x11]
1025e298c:	mov	x12, #0x5053
1025e2990:	movk	x12, #0x4949, lsl #16
1025e2994:	cmp	w11, w12
1025e2998:	b.eq	0x1025e2af0
1025e299c:	mov	x12, #0x5453
1025e29a0:	movk	x12, #0x504f, lsl #16
1025e29a4:	cmp	w11, w12
1025e29a8:	b.ne	0x1025e2bb4
1025e29ac:	orr	x0, xzr, #0x2
1025e29b0:	b	0x1025e2bb8
1025e29b4:	ldr	w12, [x11]
1025e29b8:	mov	x13, #0x4153
1025e29bc:	movk	x13, #0x4546, lsl #16
1025e29c0:	cmp	w12, w13
1025e29c4:	b.ne	0x1025e2bb4
1025e29c8:	ldrh	w11, [x11, #0x4]
1025e29cc:	mov	x12, #0x5954
1025e29d0:	cmp	w11, w12
1025e29d4:	b.eq	0x1025e2af0
1025e29d8:	b	0x1025e2bb4
1025e29dc:	ldr	x12, [x11]
1025e29e0:	mov	x13, #0x4c42
1025e29e4:	movk	x13, #0x434f, lsl #16
1025e29e8:	movk	x13, #0x4c4b, lsl #32
1025e29ec:	movk	x13, #0x5349, lsl #48
1025e29f0:	cmp	x12, x13
1025e29f4:	b.ne	0x1025e2bb4
1025e29f8:	ldrb	w11, [x11, #0x8]
1025e29fc:	cmp	w11, #0x54
1025e2a00:	b.eq	0x1025e2af0
1025e2a04:	b	0x1025e2bb4
1025e2a08:	ldr	x12, [x11]
1025e2a0c:	mov	x13, #0x414d
1025e2a10:	movk	x13, #0x5f58, lsl #16
1025e2a14:	movk	x13, #0x4f54, lsl #32
1025e2a18:	movk	x13, #0x454b, lsl #48
1025e2a1c:	cmp	x12, x13
1025e2a20:	b.ne	0x1025e2a3c
1025e2a24:	ldrh	w13, [x11, #0x8]
1025e2a28:	mov	x14, #0x534e
1025e2a2c:	cmp	w13, w14
1025e2a30:	b.ne	0x1025e2a3c
1025e2a34:	orr	x0, xzr, #0x3
1025e2a38:	b	0x1025e2bb8
1025e2a3c:	mov	x13, #0x4552
1025e2a40:	movk	x13, #0x4943, lsl #16
1025e2a44:	movk	x13, #0x4154, lsl #32
1025e2a48:	movk	x13, #0x4954, lsl #48
1025e2a4c:	cmp	x12, x13
1025e2a50:	b.ne	0x1025e2bb4
1025e2a54:	ldrh	w11, [x11, #0x8]
1025e2a58:	mov	x12, #0x4e4f
1025e2a5c:	cmp	w11, w12
1025e2a60:	b.eq	0x1025e2af0
1025e2a64:	b	0x1025e2bb4
1025e2a68:	ldr	x12, [x11]
1025e2a6c:	mov	x13, #0x4d49
1025e2a70:	movk	x13, #0x4741, lsl #16
1025e2a74:	movk	x13, #0x5f45, lsl #32
1025e2a78:	movk	x13, #0x4153, lsl #48
1025e2a7c:	cmp	x12, x13
1025e2a80:	b.ne	0x1025e2bb4
1025e2a84:	ldr	w11, [x11, #0x8]
1025e2a88:	mov	x12, #0x4546
1025e2a8c:	movk	x12, #0x5954, lsl #16
1025e2a90:	cmp	w11, w12
1025e2a94:	b.eq	0x1025e2af0
1025e2a98:	b	0x1025e2bb4
1025e2a9c:	ldrsh	x12, [x11, #0x10]
1025e2aa0:	ubfx	x12, x12, #0, #16
1025e2aa4:	ldp	x11, x13, [x11]
1025e2aa8:	mov	x14, #0x4445
1025e2aac:	movk	x14, #0x435f, lsl #16
1025e2ab0:	movk	x14, #0x4e4f, lsl #32
1025e2ab4:	movk	x14, #0x4554, lsl #48
1025e2ab8:	cmp	x13, x14
1025e2abc:	cset	x13, eq
1025e2ac0:	mov	x14, #0x5250
1025e2ac4:	movk	x14, #0x484f, lsl #16
1025e2ac8:	movk	x14, #0x4249, lsl #32
1025e2acc:	movk	x14, #0x5449, lsl #48
1025e2ad0:	cmp	x11, x14
1025e2ad4:	cset	x11, eq
1025e2ad8:	and	x11, x11, x13
1025e2adc:	mov	x13, #0x544e
1025e2ae0:	cmp	w12, w13
1025e2ae4:	cset	x12, eq
1025e2ae8:	and	x11, x11, x12
1025e2aec:	tbz	w11, #0x0, 0x1025e2bb4
1025e2af0:	mov	x0, #0xb
1025e2af4:	b	0x1025e2bb8
1025e2af8:	ldp	x12, x13, [x11]
1025e2afc:	ldrsw	x11, [x11, #0x10]
1025e2b00:	mov	x14, #0x4445
1025e2b04:	movk	x14, #0x545f, lsl #16
1025e2b08:	movk	x14, #0x4f4f, lsl #32
1025e2b0c:	movk	x14, #0x5f4c, lsl #48
1025e2b10:	cmp	x13, x14
1025e2b14:	cset	x13, eq
1025e2b18:	mov	x14, #0x4e55
1025e2b1c:	movk	x14, #0x5845, lsl #16
1025e2b20:	movk	x14, #0x4550, lsl #32
1025e2b24:	movk	x14, #0x5443, lsl #48
1025e2b28:	cmp	x12, x14
1025e2b2c:	cset	x12, eq
1025e2b30:	and	x12, x13, x12
1025e2b34:	mov	x13, #0x4143
1025e2b38:	movk	x13, #0x4c4c, lsl #16
1025e2b3c:	cmp	w11, w13
1025e2b40:	cset	x11, eq
1025e2b44:	and	x11, x11, x12
1025e2b48:	tbnz	w11, #0x0, 0x1025e2bac
1025e2b4c:	b	0x1025e2bb4
1025e2b50:	ldur	x12, [x11, #0xf]
1025e2b54:	ldp	x11, x13, [x11]
1025e2b58:	mov	x14, #0x5f44
1025e2b5c:	movk	x14, #0x5546, lsl #16
1025e2b60:	movk	x14, #0x434e, lsl #32
1025e2b64:	movk	x14, #0x4954, lsl #48
1025e2b68:	cmp	x13, x14
1025e2b6c:	cset	x13, eq
1025e2b70:	mov	x14, #0x414d
1025e2b74:	movk	x14, #0x464c, lsl #16
1025e2b78:	movk	x14, #0x524f, lsl #32
1025e2b7c:	movk	x14, #0x454d, lsl #48
1025e2b80:	cmp	x11, x14
1025e2b84:	cset	x11, eq
1025e2b88:	and	x11, x11, x13
1025e2b8c:	mov	x13, #0x4f49
1025e2b90:	movk	x13, #0x5f4e, lsl #16
1025e2b94:	movk	x13, #0x4143, lsl #32
1025e2b98:	movk	x13, #0x4c4c, lsl #48
1025e2b9c:	cmp	x12, x13
1025e2ba0:	cset	x12, eq
1025e2ba4:	and	x11, x11, x12
1025e2ba8:	tbz	w11, #0x0, 0x1025e2bb4
1025e2bac:	orr	x0, xzr, #0xe
1025e2bb0:	b	0x1025e2bb8
1025e2bb4:	mov	x0, xzr
1025e2bb8:	str	w0, [x5, #0x2c]
1025e2bbc:	ldp	x10, x11, [x10, #0x10]
1025e2bc0:	str	x11, [x5, #0xd8]
1025e2bc4:	adrp	x27, 40144 ; 0x10c2b2000
1025e2bc8:	ldr	w11, [x27, #0x360]
1025e2bcc:	cbz	w11, 0x1025e2bdc
1025e2bd0:	ldr	x11, [x5, #0xd0]
1025e2bd4:	bl	0x100091de0
1025e2bd8:	stp	x10, x11, [x25]
1025e2bdc:	str	x10, [x5, #0xd0]
1025e2be0:	b	0x1025e2930
1025e2be4:	ldr	x1, [x6, #0x10]
1025e2be8:	cbnz	x1, 0x1025e2cd0
1025e2bec:	ldr	x1, [x6, #0x48]
1025e2bf0:	cbz	x1, 0x1025e2cd0
1025e2bf4:	ldp	x2, x3, [x1]
1025e2bf8:	cbz	x3, 0x1025e2cd0
1025e2bfc:	cmp	x3, #0x1a
1025e2c00:	b.ne	0x1025e2c78
1025e2c04:	ldp	x3, x4, [x2]
1025e2c08:	ldr	x7, [x2, #0x10]
1025e2c0c:	ldrsh	x2, [x2, #0x18]
1025e2c10:	ubfx	x2, x2, #0, #16
1025e2c14:	mov	x8, #0x4c42
1025e2c18:	movk	x8, #0x434f, lsl #16
1025e2c1c:	movk	x8, #0x454b, lsl #32
1025e2c20:	movk	x8, #0x5f44, lsl #48
1025e2c24:	cmp	x3, x8
1025e2c28:	cset	x3, eq
1025e2c2c:	mov	x8, #0x534e
1025e2c30:	movk	x8, #0x4550, lsl #16
1025e2c34:	movk	x8, #0x4943, lsl #32
1025e2c38:	movk	x8, #0x4946, lsl #48
1025e2c3c:	cmp	x7, x8
1025e2c40:	cset	x7, eq
1025e2c44:	mov	x8, #0x4552
1025e2c48:	movk	x8, #0x5341, lsl #16
1025e2c4c:	movk	x8, #0x4e4f, lsl #32
1025e2c50:	movk	x8, #0x555f, lsl #48
1025e2c54:	cmp	x4, x8
1025e2c58:	cset	x4, eq
1025e2c5c:	and	x3, x3, x4
1025e2c60:	mov	x4, #0x4445
1025e2c64:	cmp	w2, w4
1025e2c68:	cset	x2, eq
1025e2c6c:	and	x2, x7, x2
1025e2c70:	and	x2, x3, x2
1025e2c74:	tbnz	w2, #0x0, 0x1025e2cd0
1025e2c78:	mov	x2, #0xb
1025e2c7c:	str	w2, [x5, #0x2c]
1025e2c80:	ldp	x1, x2, [x1, #0x10]
1025e2c84:	str	x2, [x5, #0xd8]
1025e2c88:	adrp	x27, 40144 ; 0x10c2b2000
1025e2c8c:	ldr	w3, [x27, #0x360]
1025e2c90:	cbz	w3, 0x1025e2ca0
1025e2c94:	ldr	x3, [x5, #0xd0]
1025e2c98:	bl	0x100091de0
1025e2c9c:	stp	x1, x3, [x25]
1025e2ca0:	str	x1, [x5, #0xd0]
1025e2ca4:	cbnz	x2, 0x1025e2cd0
1025e2ca8:	ldr	x1, [x6, #0x48]
1025e2cac:	ldp	x1, x2, [x1]
1025e2cb0:	str	x2, [x5, #0xd8]
1025e2cb4:	adrp	x27, 40144 ; 0x10c2b2000
1025e2cb8:	ldr	w2, [x27, #0x360]
1025e2cbc:	cbz	w2, 0x1025e2ccc
1025e2cc0:	ldr	x2, [x5, #0xd0]
1025e2cc4:	bl	0x100091de0
1025e2cc8:	stp	x1, x2, [x25]
1025e2ccc:	str	x1, [x5, #0xd0]
1025e2cd0:	mov	x0, x5
1025e2cd4:	ldp	x29, x30, [sp, #-0x8]
1025e2cd8:	add	sp, sp, #0x130
1025e2cdc:	ret
1025e2ce0:	add	x13, x13, #0x1
1025e2ce4:	cmp	x13, x12
1025e2ce8:	b.ge	0x1025e2964
1025e2cec:	ldr	x14, [x11, x13, lsl #3]
1025e2cf0:	ldp	x15, x16, [x14, #0x50]
1025e2cf4:	cbz	x16, 0x1025e2d24
1025e2cf8:	ldr	x17, [x14, #0x60]
1025e2cfc:	stp	x16, x17, [x5, #0x88]
1025e2d00:	adrp	x27, 40144 ; 0x10c2b2000
1025e2d04:	ldr	w16, [x27, #0x360]
1025e2d08:	cbz	w16, 0x1025e2d20
1025e2d0c:	ldr	x16, [x5, #0x80]
1025e2d10:	str	x16, [sp, #0xb8]
1025e2d14:	bl	0x100091de0
1025e2d18:	ldr	x16, [sp, #0xb8]
1025e2d1c:	stp	x15, x16, [x25]
1025e2d20:	str	x15, [x5, #0x80]
1025e2d24:	str	x13, [sp, #0xb0]
1025e2d28:	ldp	x3, x4, [x14, #0x38]
1025e2d2c:	cbnz	x4, 0x1025e2f54
1025e2d30:	ldr	x15, [x14, #0x20]
1025e2d34:	cbz	x15, 0x1025e2ce0
1025e2d38:	str	x14, [sp, #0xe8]
1025e2d3c:	ldr	x1, [x15, #0x10]
1025e2d40:	adrp	x5, 26965 ; 0x108f37000
1025e2d44:	add	x5, x5, #0xd08
1025e2d48:	adrp	x6, 39921 ; 0x10c1d3000
1025e2d4c:	add	x6, x6, #0x7e0
1025e2d50:	stp	x5, x6, [sp, #0x118]
1025e2d54:	adrp	x0, 23424 ; 0x108162000
1025e2d58:	add	x0, x0, #0xe40
1025e2d5c:	add	x2, sp, #0x118
1025e2d60:	orr	x3, xzr, #0x1
1025e2d64:	mov	x4, x3
1025e2d68:	bl	0x10021ca70
1025e2d6c:	cbz	x3, 0x1025e2d78
1025e2d70:	ldr	x0, [sp, #0xf8]
1025e2d74:	b	0x1025e2f30
1025e2d78:	str	x1, [sp, #0xa0]
1025e2d7c:	str	x0, [sp, #0xd8]
1025e2d80:	ldr	x2, [sp, #0xe8]
1025e2d84:	ldr	x3, [x2, #0x20]
1025e2d88:	ldp	x3, x4, [x3]
1025e2d8c:	cbnz	x4, 0x1025e2de4
1025e2d90:	bl	0x10096bff0
1025e2d94:	ldur	q0, [sp, #0x8]
1025e2d98:	str	q0, [sp, #0x90]
1025e2d9c:	cbnz	x0, 0x1025e2fe0
1025e2da0:	ldr	q0, [sp, #0x90]
1025e2da4:	stur	q0, [sp, #0x5c]
1025e2da8:	add	x0, sp, #0x6c
1025e2dac:	stp	xzr, xzr, [x0]
1025e2db0:	stp	xzr, xzr, [x0, #0x10]
1025e2db4:	stur	xzr, [x0, #0x1c]
1025e2db8:	ldur	q0, [sp, #0x5c]
1025e2dbc:	stur	q0, [sp, #0x8]
1025e2dc0:	mov	x1, #0x24
1025e2dc4:	mov	x2, x1
1025e2dc8:	bl	0x10096bae0
1025e2dcc:	mov	x0, xzr
1025e2dd0:	add	x1, sp, #0x6c
1025e2dd4:	mov	x2, #0x24
1025e2dd8:	bl	0x10006c2e0
1025e2ddc:	mov	x4, x1
1025e2de0:	mov	x3, x0
1025e2de4:	str	x4, [sp, #0xa8]
1025e2de8:	str	x3, [sp, #0xe0]
1025e2dec:	adrp	x0, 26635 ; 0x108ded000
1025e2df0:	add	x0, x0, #0x778
1025e2df4:	bl	0x100021410
1025e2df8:	ldr	x1, [sp, #0xa8]
1025e2dfc:	str	x1, [x0, #0x10]
1025e2e00:	adrp	x27, 40144 ; 0x10c2b2000
1025e2e04:	ldr	w1, [x27, #0x360]
1025e2e08:	cbnz	w1, 0x1025e2e14
1025e2e0c:	ldr	x3, [sp, #0xe0]
1025e2e10:	b	0x1025e2e20
1025e2e14:	bl	0x100091dd0
1025e2e18:	ldr	x3, [sp, #0xe0]
1025e2e1c:	str	x3, [x25]
1025e2e20:	str	x3, [x0, #0x8]
1025e2e24:	ldr	x3, [sp, #0xe8]
1025e2e28:	ldr	x4, [x3, #0x20]
1025e2e2c:	ldp	x4, x5, [x4, #0x18]
1025e2e30:	str	x5, [x0, #0x20]
1025e2e34:	adrp	x27, 40144 ; 0x10c2b2000
1025e2e38:	ldr	w5, [x27, #0x360]
1025e2e3c:	cbz	w5, 0x1025e2e48
1025e2e40:	bl	0x100091dd0
1025e2e44:	str	x4, [x25]
1025e2e48:	str	x0, [sp, #0x100]
1025e2e4c:	str	x4, [x0, #0x18]
1025e2e50:	mov	x0, xzr
1025e2e54:	ldr	x1, [sp, #0xd8]
1025e2e58:	ldr	x2, [sp, #0xa0]
1025e2e5c:	bl	0x10006c2e0
1025e2e60:	ldr	x3, [sp, #0x100]
1025e2e64:	str	x1, [x3, #0x30]
1025e2e68:	adrp	x27, 40144 ; 0x10c2b2000
1025e2e6c:	ldr	w4, [x27, #0x360]
1025e2e70:	cbz	w4, 0x1025e2e80
1025e2e74:	ldr	x5, [x3, #0x28]
1025e2e78:	bl	0x100091de0
1025e2e7c:	stp	x0, x5, [x25]
1025e2e80:	str	x0, [x3, #0x28]
1025e2e84:	ldr	x5, [sp, #0xe8]
1025e2e88:	ldp	x6, x7, [x5, #0x50]
1025e2e8c:	ldr	x5, [x5, #0x60]
1025e2e90:	stp	x7, x5, [x3, #0x70]
1025e2e94:	adrp	x27, 40144 ; 0x10c2b2000
1025e2e98:	ldr	w5, [x27, #0x360]
1025e2e9c:	cbz	w5, 0x1025e2eac
1025e2ea0:	ldr	x5, [x3, #0x68]
1025e2ea4:	bl	0x100091de0
1025e2ea8:	stp	x6, x5, [x25]
1025e2eac:	str	x6, [x3, #0x68]
1025e2eb0:	ldr	x0, [sp, #0xf8]
1025e2eb4:	ldp	x5, x6, [x0, #0x30]
1025e2eb8:	ldr	x2, [x0, #0x40]
1025e2ebc:	add	x1, x6, #0x1
1025e2ec0:	cmp	x2, x1
1025e2ec4:	b.hs	0x1025e2f0c
1025e2ec8:	mov	x0, x5
1025e2ecc:	orr	x3, xzr, #0x1
1025e2ed0:	adrp	x4, 22027 ; 0x107bed000
1025e2ed4:	add	x4, x4, #0x608
1025e2ed8:	bl	0x10008c680
1025e2edc:	ldr	x5, [sp, #0xf8]
1025e2ee0:	str	x2, [x5, #0x40]
1025e2ee4:	adrp	x27, 40144 ; 0x10c2b2000
1025e2ee8:	ldr	w6, [x27, #0x360]
1025e2eec:	cbz	w6, 0x1025e2efc
1025e2ef0:	ldr	x6, [x5, #0x30]
1025e2ef4:	bl	0x100091de0
1025e2ef8:	stp	x0, x6, [x25]
1025e2efc:	str	x0, [x5, #0x30]
1025e2f00:	ldr	x3, [sp, #0x100]
1025e2f04:	mov	x5, x0
1025e2f08:	ldr	x0, [sp, #0xf8]
1025e2f0c:	str	x1, [x0, #0x38]
1025e2f10:	sub	x6, x1, #0x1
1025e2f14:	adrp	x27, 40144 ; 0x10c2b2000
1025e2f18:	ldr	w7, [x27, #0x360]
1025e2f1c:	cbz	w7, 0x1025e2f2c
1025e2f20:	ldr	x7, [x5, x6, lsl #3]
1025e2f24:	bl	0x100091de0
1025e2f28:	stp	x3, x7, [x25]
1025e2f2c:	str	x3, [x5, x6, lsl #3]
1025e2f30:	mov	x5, x0
1025e2f34:	ldr	x6, [sp, #0x138]
1025e2f38:	ldr	x7, [sp, #0x110]
1025e2f3c:	ldp	x9, x8, [sp, #0xc8]
1025e2f40:	ldr	x10, [sp, #0xf0]
1025e2f44:	ldr	x11, [sp, #0x108]
1025e2f48:	ldr	x12, [sp, #0xc0]
1025e2f4c:	ldr	x13, [sp, #0xb0]
1025e2f50:	b	0x1025e2ce0
1025e2f54:	ldrb	w14, [x14, #0x48]
1025e2f58:	tbz	w14, #0x0, 0x1025e2f90
1025e2f5c:	ldp	x1, x2, [x5, #0x60]
1025e2f60:	mov	x0, xzr
1025e2f64:	bl	0x10006bdb0
1025e2f68:	ldr	x5, [sp, #0xf8]
1025e2f6c:	str	x1, [x5, #0x68]
1025e2f70:	adrp	x27, 40144 ; 0x10c2b2000
1025e2f74:	ldr	w6, [x27, #0x360]
1025e2f78:	cbz	w6, 0x1025e2f88
1025e2f7c:	ldr	x6, [x5, #0x60]
1025e2f80:	bl	0x100091de0
1025e2f84:	stp	x0, x6, [x25]
1025e2f88:	str	x0, [x5, #0x60]
1025e2f8c:	b	0x1025e2fc0
1025e2f90:	ldp	x1, x2, [x5, #0x18]
1025e2f94:	mov	x0, xzr
1025e2f98:	bl	0x10006bdb0
1025e2f9c:	ldr	x5, [sp, #0xf8]
1025e2fa0:	str	x1, [x5, #0x20]
1025e2fa4:	adrp	x27, 40144 ; 0x10c2b2000
1025e2fa8:	ldr	w6, [x27, #0x360]
1025e2fac:	cbz	w6, 0x1025e2fbc
1025e2fb0:	ldr	x6, [x5, #0x18]
1025e2fb4:	bl	0x100091de0
1025e2fb8:	stp	x0, x6, [x25]
1025e2fbc:	str	x0, [x5, #0x18]
1025e2fc0:	ldr	x6, [sp, #0x138]
1025e2fc4:	ldr	x7, [sp, #0x110]
1025e2fc8:	ldp	x9, x8, [sp, #0xc8]
1025e2fcc:	ldr	x10, [sp, #0xf0]
1025e2fd0:	ldr	x11, [sp, #0x108]
1025e2fd4:	ldr	x12, [sp, #0xc0]
1025e2fd8:	ldr	x13, [sp, #0xb0]
1025e2fdc:	b	0x1025e2ce0
1025e2fe0:	ldr	x0, [x0, #0x8]
1025e2fe4:	bl	0x100089790
1025e2fe8:	nop
1025e2fec:	str	x0, [sp, #0x8]
1025e2ff0:	mov	x3, x30
1025e2ff4:	bl	0x10008fe50
1025e2ff8:	ldr	x0, [sp, #0x8]
1025e2ffc:	b	0x1025e2870

# ====== 0x1025e3000  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*Client).GetWebSearchResults ======
1025e3000:	ldr	x16, [x28, #0x10]
1025e3004:	sub	x17, sp, #0xc0
1025e3008:	cmp	x17, x16
1025e300c:	b.ls	0x1025e3660
1025e3010:	sub	x20, sp, #0x140
1025e3014:	stp	x29, x30, [x20, #-0x8]
1025e3018:	mov	sp, x20
1025e301c:	sub	x29, sp, #0x8
1025e3020:	str	x0, [sp, #0x148]
1025e3024:	stp	x2, x3, [sp, #0x158]
1025e3028:	str	x1, [sp, #0x150]
1025e302c:	bl	0x1025e1a30
1025e3030:	cbnz	x1, 0x1025e33f8
1025e3034:	ldr	x1, [sp, #0x160]
1025e3038:	cbz	x1, 0x1025e3044
1025e303c:	ldp	x7, x2, [x1, #0x10]
1025e3040:	b	0x1025e304c
1025e3044:	mov	x2, xzr
1025e3048:	mov	x7, xzr
1025e304c:	cbz	x1, 0x1025e3058
1025e3050:	ldr	x8, [x1, #0x40]
1025e3054:	b	0x1025e305c
1025e3058:	mov	x8, xzr
1025e305c:	str	x0, [sp, #0xc8]
1025e3060:	cbz	x8, 0x1025e3098
1025e3064:	cbz	x1, 0x1025e3070
1025e3068:	ldp	x5, x6, [x1, #0x38]
1025e306c:	b	0x1025e3078
1025e3070:	mov	x6, xzr
1025e3074:	mov	x5, xzr
1025e3078:	mov	x0, xzr
1025e307c:	mov	x1, x7
1025e3080:	adrp	x3, 3334 ; 0x1032e9000
1025e3084:	add	x3, x3, #0xdfe
1025e3088:	orr	x4, xzr, #0x6
1025e308c:	bl	0x10006be20
1025e3090:	mov	x2, x1
1025e3094:	mov	x7, x0
1025e3098:	str	x2, [sp, #0x78]
1025e309c:	str	x7, [sp, #0xd8]
1025e30a0:	orr	x0, xzr, #0x8
1025e30a4:	adrp	x1, 24176 ; 0x108453000
1025e30a8:	add	x1, x1, #0x790
1025e30ac:	orr	x2, xzr, #0x1
1025e30b0:	bl	0x100021ac0
1025e30b4:	str	x0, [sp, #0x130]
1025e30b8:	mov	x0, #0x28
1025e30bc:	adrp	x1, 25051 ; 0x1087be000
1025e30c0:	add	x1, x1, #0xfb0
1025e30c4:	orr	x2, xzr, #0x1
1025e30c8:	bl	0x100022750
1025e30cc:	str	x0, [sp, #0x128]
1025e30d0:	adrp	x3, 3310 ; 0x1032d1000
1025e30d4:	add	x3, x3, #0xe77
1025e30d8:	orr	x4, xzr, #0x4
1025e30dc:	stp	x3, x4, [x0, #0x18]
1025e30e0:	orr	x0, xzr, #0x8
1025e30e4:	adrp	x1, 24176 ; 0x108453000
1025e30e8:	add	x1, x1, #0x7d8
1025e30ec:	orr	x2, xzr, #0x1
1025e30f0:	bl	0x100021ac0
1025e30f4:	str	x0, [sp, #0x120]
1025e30f8:	adrp	x0, 26729 ; 0x108e4c000
1025e30fc:	add	x0, x0, #0x4c8
1025e3100:	bl	0x100021410
1025e3104:	ldr	x3, [sp, #0x78]
1025e3108:	str	x3, [x0, #0x40]
1025e310c:	adrp	x27, 40143 ; 0x10c2b2000
1025e3110:	ldr	w3, [x27, #0x360]
1025e3114:	cbnz	w3, 0x1025e3128
1025e3118:	ldp	x3, x1, [sp, #0x128]
1025e311c:	ldr	x5, [sp, #0x120]
1025e3120:	ldr	x7, [sp, #0xd8]
1025e3124:	b	0x1025e3158
1025e3128:	ldr	x1, [sp, #0x130]
1025e312c:	ldr	x2, [x1]
1025e3130:	ldr	x3, [sp, #0x128]
1025e3134:	ldr	x4, [x3]
1025e3138:	ldr	x5, [sp, #0x120]
1025e313c:	ldr	x6, [x5]
1025e3140:	bl	0x100091e30
1025e3144:	ldr	x7, [sp, #0xd8]
1025e3148:	stp	x7, x0, [x25]
1025e314c:	stp	x6, x5, [x25, #0x10]
1025e3150:	stp	x4, x3, [x25, #0x20]
1025e3154:	str	x2, [x25, #0x30]
1025e3158:	str	x7, [x0, #0x38]
1025e315c:	str	x0, [x5]
1025e3160:	orr	x2, xzr, #0x1
1025e3164:	str	x2, [x3, #0x10]
1025e3168:	stp	x5, x2, [x3]
1025e316c:	str	x3, [x1]
1025e3170:	adrp	x0, 26911 ; 0x108f02000
1025e3174:	add	x0, x0, #0x4b0
1025e3178:	bl	0x100021410
1025e317c:	str	x0, [sp, #0xf0]
1025e3180:	mov	x0, #0x28
1025e3184:	adrp	x1, 25051 ; 0x1087be000
1025e3188:	add	x1, x1, #0xfb0
1025e318c:	orr	x2, xzr, #0x1
1025e3190:	bl	0x100022750
1025e3194:	str	x0, [sp, #0x128]
1025e3198:	orr	x0, xzr, #0x8
1025e319c:	adrp	x1, 24176 ; 0x108453000
1025e31a0:	add	x1, x1, #0x7d8
1025e31a4:	orr	x2, xzr, #0x1
1025e31a8:	bl	0x100021ac0
1025e31ac:	str	x0, [sp, #0x120]
1025e31b0:	adrp	x0, 26729 ; 0x108e4c000
1025e31b4:	add	x0, x0, #0x4c8
1025e31b8:	bl	0x100021410
1025e31bc:	adrp	x1, 4044 ; 0x1035af000
1025e31c0:	add	x1, x1, #0x89c
1025e31c4:	mov	x2, #0x11a
1025e31c8:	stp	x1, x2, [x0, #0x38]
1025e31cc:	adrp	x27, 40143 ; 0x10c2b2000
1025e31d0:	ldr	w1, [x27, #0x360]
1025e31d4:	cbnz	w1, 0x1025e31e4
1025e31d8:	ldr	x3, [sp, #0xf0]
1025e31dc:	ldp	x7, x5, [sp, #0x120]
1025e31e0:	b	0x1025e320c
1025e31e4:	ldr	x3, [sp, #0xf0]
1025e31e8:	ldr	x4, [x3, #0x8]
1025e31ec:	ldr	x5, [sp, #0x128]
1025e31f0:	ldr	x6, [x5]
1025e31f4:	ldr	x7, [sp, #0x120]
1025e31f8:	ldr	x8, [x7]
1025e31fc:	bl	0x100091e20
1025e3200:	stp	x0, x8, [x25]
1025e3204:	stp	x7, x6, [x25, #0x10]
1025e3208:	stp	x5, x4, [x25, #0x20]
1025e320c:	str	x0, [x7]
1025e3210:	orr	x4, xzr, #0x1
1025e3214:	str	x4, [x5, #0x10]
1025e3218:	stp	x7, x4, [x5]
1025e321c:	str	x5, [x3, #0x8]
1025e3220:	orr	x0, xzr, #0x8
1025e3224:	adrp	x1, 24176 ; 0x108453000
1025e3228:	add	x1, x1, #0x820
1025e322c:	orr	x2, xzr, #0x1
1025e3230:	bl	0x100021ac0
1025e3234:	str	x0, [sp, #0x118]
1025e3238:	adrp	x0, 26640 ; 0x108df3000
1025e323c:	add	x0, x0, #0x718
1025e3240:	bl	0x100021410
1025e3244:	str	x0, [sp, #0x110]
1025e3248:	orr	x0, xzr, #0x38
1025e324c:	adrp	x1, 25684 ; 0x108a37000
1025e3250:	add	x1, x1, #0x758
1025e3254:	orr	x2, xzr, #0x1
1025e3258:	bl	0x100022b20
1025e325c:	adrp	x27, 40143 ; 0x10c2b2000
1025e3260:	ldr	w3, [x27, #0x360]
1025e3264:	cbnz	w3, 0x1025e3274
1025e3268:	ldr	x3, [sp, #0xf0]
1025e326c:	ldp	x7, x5, [sp, #0x110]
1025e3270:	b	0x1025e329c
1025e3274:	ldr	x3, [sp, #0xf0]
1025e3278:	ldr	x4, [x3, #0xc0]
1025e327c:	ldr	x5, [sp, #0x118]
1025e3280:	ldr	x6, [x5]
1025e3284:	ldr	x7, [sp, #0x110]
1025e3288:	ldr	x8, [x7, #0x18]
1025e328c:	bl	0x100091e20
1025e3290:	stp	x0, x8, [x25]
1025e3294:	stp	x7, x6, [x25, #0x10]
1025e3298:	stp	x5, x4, [x25, #0x20]
1025e329c:	str	x0, [x7, #0x18]
1025e32a0:	str	x7, [x5]
1025e32a4:	orr	x4, xzr, #0x1
1025e32a8:	str	x4, [x3, #0xd0]
1025e32ac:	stp	x5, x4, [x3, #0xc0]
1025e32b0:	ldp	x0, x1, [sp, #0x148]
1025e32b4:	ldr	x2, [sp, #0x158]
1025e32b8:	bl	0x1025e3680
1025e32bc:	ldr	x3, [sp, #0xc8]
1025e32c0:	ldr	x3, [x3, #0xa8]
1025e32c4:	ldr	x3, [x3]
1025e32c8:	ldr	x2, [sp, #0x158]
1025e32cc:	mov	x4, x1
1025e32d0:	ldr	x5, [sp, #0x130]
1025e32d4:	orr	x6, xzr, #0x1
1025e32d8:	mov	x7, x6
1025e32dc:	ldr	x8, [sp, #0xf0]
1025e32e0:	ldr	x1, [sp, #0x150]
1025e32e4:	mov	x9, x0
1025e32e8:	mov	x0, x3
1025e32ec:	mov	x3, x9
1025e32f0:	bl	0x101182cb0
1025e32f4:	cbnz	x1, 0x1025e33cc
1025e32f8:	ldp	x3, x4, [x0, #0x8]
1025e32fc:	cbz	x4, 0x1025e33a0
1025e3300:	ldr	x3, [x3]
1025e3304:	ldr	x4, [x3]
1025e3308:	cbz	x4, 0x1025e332c
1025e330c:	ldp	x4, x5, [x4]
1025e3310:	cbz	x5, 0x1025e3320
1025e3314:	ldr	x4, [x4]
1025e3318:	ldp	x4, x5, [x4, #0x38]
1025e331c:	b	0x1025e3334
1025e3320:	mov	x5, xzr
1025e3324:	mov	x4, xzr
1025e3328:	b	0x1025e3334
1025e332c:	mov	x5, xzr
1025e3330:	mov	x4, xzr
1025e3334:	str	x5, [sp, #0x60]
1025e3338:	str	x4, [sp, #0xc0]
1025e333c:	ldr	x3, [x3, #0x38]
1025e3340:	cbz	x3, 0x1025e3378
1025e3344:	ldp	x0, x1, [x3, #0x18]
1025e3348:	str	x1, [sp, #0x90]
1025e334c:	str	x0, [sp, #0xe8]
1025e3350:	ldp	x2, x6, [x3, #0x28]
1025e3354:	str	x2, [sp, #0x98]
1025e3358:	str	x6, [sp, #0xe0]
1025e335c:	ldp	x3, x7, [x3, #0x38]
1025e3360:	stp	x3, x7, [sp, #0x80]
1025e3364:	mov	x8, xzr
1025e3368:	mov	x9, xzr
1025e336c:	mov	x10, xzr
1025e3370:	mov	x11, xzr
1025e3374:	b	0x1025e3524
1025e3378:	mov	x0, xzr
1025e337c:	mov	x1, xzr
1025e3380:	mov	x2, xzr
1025e3384:	mov	x3, xzr
1025e3388:	mov	x6, xzr
1025e338c:	mov	x7, xzr
1025e3390:	mov	x8, xzr
1025e3394:	mov	x9, xzr
1025e3398:	mov	x10, xzr
1025e339c:	b	0x1025e3424
1025e33a0:	orr	x0, xzr, #0x1
1025e33a4:	adrp	x1, 3804 ; 0x1034bf000
1025e33a8:	add	x1, x1, #0x4cd
1025e33ac:	mov	x2, #0x23
1025e33b0:	bl	0x1009658e0
1025e33b4:	mov	x2, x1
1025e33b8:	mov	x1, x0
1025e33bc:	mov	x0, xzr
1025e33c0:	ldp	x29, x30, [sp, #-0x8]
1025e33c4:	add	sp, sp, #0x140
1025e33c8:	ret
1025e33cc:	orr	x0, xzr, #0x1
1025e33d0:	adrp	x3, 3663 ; 0x103432000
1025e33d4:	add	x3, x3, #0x7ad
1025e33d8:	mov	x4, #0x16
1025e33dc:	bl	0x100965df0
1025e33e0:	mov	x2, x1
1025e33e4:	mov	x1, x0
1025e33e8:	mov	x0, xzr
1025e33ec:	ldp	x29, x30, [sp, #-0x8]
1025e33f0:	add	sp, sp, #0x140
1025e33f4:	ret
1025e33f8:	orr	x0, xzr, #0x1
1025e33fc:	adrp	x3, 3763 ; 0x103496000
1025e3400:	add	x3, x3, #0x340
1025e3404:	orr	x4, xzr, #0x1e
1025e3408:	bl	0x100965df0
1025e340c:	mov	x2, x1
1025e3410:	mov	x1, x0
1025e3414:	mov	x0, xzr
1025e3418:	ldp	x29, x30, [sp, #-0x8]
1025e341c:	add	sp, sp, #0x140
1025e3420:	ret
1025e3424:	str	x9, [sp, #0x68]
1025e3428:	str	x8, [sp, #0xd0]
1025e342c:	str	x7, [sp, #0xe0]
1025e3430:	str	x10, [sp, #0x70]
1025e3434:	stp	x3, x2, [sp, #0x80]
1025e3438:	mov	x2, x1
1025e343c:	mov	x1, x0
1025e3440:	mov	x0, x6
1025e3444:	bl	0x1025e3750
1025e3448:	str	x0, [sp, #0xf8]
1025e344c:	stp	x1, x2, [sp, #0xa0]
1025e3450:	ldr	x0, [sp, #0xc0]
1025e3454:	ldr	x1, [sp, #0x60]
1025e3458:	ldr	x2, [sp, #0xe0]
1025e345c:	ldp	x3, x4, [sp, #0x80]
1025e3460:	bl	0x1025e39b0
1025e3464:	ldr	x2, [sp, #0xa0]
1025e3468:	cbz	x2, 0x1025e34b4
1025e346c:	str	x1, [sp, #0x58]
1025e3470:	str	x0, [sp, #0xb8]
1025e3474:	ldr	x0, [sp, #0xf8]
1025e3478:	mov	x1, x2
1025e347c:	ldr	x2, [sp, #0xa8]
1025e3480:	adrp	x3, 5750 ; 0x103c59000
1025e3484:	add	x3, x3, #0x2f8
1025e3488:	orr	x4, xzr, #0x1
1025e348c:	bl	0x100130360
1025e3490:	ldr	x2, [sp, #0x58]
1025e3494:	adrp	x3, 3446 ; 0x103359000
1025e3498:	add	x3, x3, #0x8d4
1025e349c:	mov	x4, #0xb
1025e34a0:	mov	x5, x0
1025e34a4:	mov	x6, x1
1025e34a8:	mov	x0, xzr
1025e34ac:	ldr	x1, [sp, #0xb8]
1025e34b0:	bl	0x10006be20
1025e34b4:	str	x1, [sp, #0x58]
1025e34b8:	str	x0, [sp, #0xb8]
1025e34bc:	mov	x0, #0x50
1025e34c0:	adrp	x1, 26119 ; 0x108bea000
1025e34c4:	add	x1, x1, #0xa80
1025e34c8:	orr	x2, xzr, #0x1
1025e34cc:	bl	0x100022e60
1025e34d0:	ldp	x3, x4, [sp, #0x68]
1025e34d4:	stp	x3, x4, [x0, #0x10]
1025e34d8:	adrp	x27, 40143 ; 0x10c2b2000
1025e34dc:	ldr	w3, [x27, #0x360]
1025e34e0:	cbnz	w3, 0x1025e34f0
1025e34e4:	ldr	x3, [sp, #0xd0]
1025e34e8:	ldr	x4, [sp, #0xb8]
1025e34ec:	b	0x1025e3500
1025e34f0:	bl	0x100091de0
1025e34f4:	ldr	x3, [sp, #0xd0]
1025e34f8:	ldr	x4, [sp, #0xb8]
1025e34fc:	stp	x3, x4, [x25]
1025e3500:	str	x3, [x0, #0x8]
1025e3504:	ldr	x3, [sp, #0x58]
1025e3508:	stp	x4, x3, [x0, #0x30]
1025e350c:	mov	x1, xzr
1025e3510:	mov	x2, xzr
1025e3514:	ldp	x29, x30, [sp, #-0x8]
1025e3518:	add	sp, sp, #0x140
1025e351c:	ret
1025e3520:	add	x8, x8, #0x1
1025e3524:	cmp	x8, x1
1025e3528:	b.ge	0x1025e3644
1025e352c:	ldr	x12, [x0, x8, lsl #3]
1025e3530:	ldr	x13, [x12, #0x18]
1025e3534:	cbz	x13, 0x1025e3520
1025e3538:	stp	x11, x10, [sp, #0x68]
1025e353c:	str	x9, [sp, #0xd0]
1025e3540:	str	x8, [sp, #0xb0]
1025e3544:	str	x12, [sp, #0x100]
1025e3548:	adrp	x0, 26634 ; 0x108ded000
1025e354c:	add	x0, x0, #0xaa8
1025e3550:	bl	0x100021410
1025e3554:	ldr	x1, [sp, #0x100]
1025e3558:	ldr	x2, [x1, #0x18]
1025e355c:	ldp	x2, x3, [x2, #0x20]
1025e3560:	str	x3, [x0, #0x10]
1025e3564:	adrp	x27, 40143 ; 0x10c2b2000
1025e3568:	ldr	w3, [x27, #0x360]
1025e356c:	cbz	w3, 0x1025e3578
1025e3570:	bl	0x100091dd0
1025e3574:	str	x2, [x25]
1025e3578:	str	x2, [x0, #0x8]
1025e357c:	ldr	x5, [x1, #0x18]
1025e3580:	ldp	x5, x6, [x5, #0x20]
1025e3584:	str	x6, [x0, #0x20]
1025e3588:	adrp	x27, 40143 ; 0x10c2b2000
1025e358c:	ldr	w6, [x27, #0x360]
1025e3590:	cbz	w6, 0x1025e359c
1025e3594:	bl	0x100091dd0
1025e3598:	str	x5, [x25]
1025e359c:	str	x5, [x0, #0x18]
1025e35a0:	ldr	x5, [x1, #0x18]
1025e35a4:	ldp	x5, x6, [x5, #0x10]
1025e35a8:	str	x6, [x0, #0x30]
1025e35ac:	adrp	x27, 40143 ; 0x10c2b2000
1025e35b0:	ldr	w6, [x27, #0x360]
1025e35b4:	cbz	w6, 0x1025e35c0
1025e35b8:	bl	0x100091dd0
1025e35bc:	str	x5, [x25]
1025e35c0:	str	x5, [x0, #0x28]
1025e35c4:	ldr	x5, [sp, #0x68]
1025e35c8:	add	x1, x5, #0x1
1025e35cc:	ldr	x2, [sp, #0x70]
1025e35d0:	cmp	x2, x1
1025e35d4:	b.lo	0x1025e35e0
1025e35d8:	ldr	x3, [sp, #0xd0]
1025e35dc:	b	0x1025e3600
1025e35e0:	str	x0, [sp, #0x108]
1025e35e4:	ldr	x0, [sp, #0xd0]
1025e35e8:	orr	x3, xzr, #0x1
1025e35ec:	adrp	x4, 22033 ; 0x107bf4000
1025e35f0:	add	x4, x4, #0x710
1025e35f4:	bl	0x10008c680
1025e35f8:	mov	x3, x0
1025e35fc:	ldr	x0, [sp, #0x108]
1025e3600:	sub	x4, x1, #0x1
1025e3604:	adrp	x27, 40143 ; 0x10c2b2000
1025e3608:	ldr	w5, [x27, #0x360]
1025e360c:	cbz	w5, 0x1025e361c
1025e3610:	ldr	x5, [x3, x4, lsl #3]
1025e3614:	bl	0x100091de0
1025e3618:	stp	x0, x5, [x25]
1025e361c:	str	x0, [x3, x4, lsl #3]
1025e3620:	ldr	x0, [sp, #0xe8]
1025e3624:	ldr	x7, [sp, #0x88]
1025e3628:	ldr	x8, [sp, #0xb0]
1025e362c:	mov	x10, x2
1025e3630:	mov	x11, x1
1025e3634:	mov	x9, x3
1025e3638:	ldp	x1, x2, [sp, #0x90]
1025e363c:	ldr	x3, [sp, #0x80]
1025e3640:	b	0x1025e3520
1025e3644:	mov	x0, x1
1025e3648:	mov	x1, x2
1025e364c:	mov	x2, x7
1025e3650:	ldp	x7, x6, [sp, #0xe0]
1025e3654:	mov	x8, x9
1025e3658:	mov	x9, x11
1025e365c:	b	0x1025e3424
1025e3660:	stp	x0, x1, [sp, #0x8]
1025e3664:	stp	x2, x3, [sp, #0x18]
1025e3668:	mov	x3, x30
1025e366c:	bl	0x10008fe50
1025e3670:	ldp	x0, x1, [sp, #0x8]
1025e3674:	ldp	x2, x3, [sp, #0x18]
1025e3678:	b	0x1025e3000
1025e367c:	udf	#0x0

# ====== 0x1025e3680  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.(*Client).webSearchModelName ======
1025e3680:	ldr	x16, [x28, #0x10]
1025e3684:	cmp	sp, x16
1025e3688:	b.ls	0x1025e3730
1025e368c:	str	x30, [sp, #-0x30]!
1025e3690:	stur	x29, [sp, #-0x8]
1025e3694:	sub	x29, sp, #0x8
1025e3698:	stp	x1, x2, [sp, #0x40]
1025e369c:	ldr	x0, [x0]
1025e36a0:	cbz	x0, 0x1025e3718
1025e36a4:	mov	x3, xzr
1025e36a8:	bl	0x1021f2140
1025e36ac:	cbnz	x1, 0x1025e3700
1025e36b0:	cbz	x0, 0x1025e3700
1025e36b4:	ldp	x2, x3, [x0, #0x98]
1025e36b8:	cbnz	x3, 0x1025e36f0
1025e36bc:	bl	0x100c10060
1025e36c0:	bl	0x100c0fb70
1025e36c4:	cbz	x1, 0x1025e36d8
1025e36c8:	ldp	x0, x1, [x0]
1025e36cc:	ldur	x29, [sp, #-0x8]
1025e36d0:	ldr	x30, [sp], #0x30
1025e36d4:	ret
1025e36d8:	adrp	x0, 3752 ; 0x10348b000
1025e36dc:	add	x0, x0, #0x72f
1025e36e0:	mov	x1, #0x1d
1025e36e4:	ldur	x29, [sp, #-0x8]
1025e36e8:	ldr	x30, [sp], #0x30
1025e36ec:	ret
1025e36f0:	ldp	x0, x1, [x2]
1025e36f4:	ldur	x29, [sp, #-0x8]
1025e36f8:	ldr	x30, [sp], #0x30
1025e36fc:	ret
1025e3700:	adrp	x0, 3752 ; 0x10348b000
1025e3704:	add	x0, x0, #0x72f
1025e3708:	mov	x1, #0x1d
1025e370c:	ldur	x29, [sp, #-0x8]
1025e3710:	ldr	x30, [sp], #0x30
1025e3714:	ret
1025e3718:	adrp	x0, 3752 ; 0x10348b000
1025e371c:	add	x0, x0, #0x72f
1025e3720:	mov	x1, #0x1d
1025e3724:	ldur	x29, [sp, #-0x8]
1025e3728:	ldr	x30, [sp], #0x30
1025e372c:	ret
1025e3730:	stp	x0, x1, [sp, #0x8]
1025e3734:	str	x2, [sp, #0x18]
1025e3738:	mov	x3, x30
1025e373c:	bl	0x10008fe50
1025e3740:	ldp	x0, x1, [sp, #0x8]
1025e3744:	ldr	x2, [sp, #0x18]
1025e3748:	b	0x1025e3680
1025e374c:	udf	#0x0

# ====== 0x1025e3750  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.citationSources ======
1025e3750:	ldr	x16, [x28, #0x10]
1025e3754:	sub	x17, sp, #0x90
1025e3758:	cmp	x17, x16
1025e375c:	b.ls	0x1025e398c
1025e3760:	sub	x20, sp, #0x110
1025e3764:	stp	x29, x30, [x20, #-0x8]
1025e3768:	mov	sp, x20
1025e376c:	sub	x29, sp, #0x8
1025e3770:	stp	x0, x1, [sp, #0x118]
1025e3774:	mov	x3, xzr
1025e3778:	mov	x4, xzr
1025e377c:	mov	x5, xzr
1025e3780:	mov	x2, xzr
1025e3784:	mov	x6, xzr
1025e3788:	b	0x1025e3790
1025e378c:	add	x3, x3, #0x1
1025e3790:	cmp	x1, x3
1025e3794:	b.le	0x1025e3948
1025e3798:	ldr	x7, [x0, x3, lsl #3]
1025e379c:	ldr	x7, [x7, #0x18]
1025e37a0:	cbz	x7, 0x1025e378c
1025e37a4:	str	x3, [sp, #0x68]
1025e37a8:	str	x7, [sp, #0x90]
1025e37ac:	str	x5, [sp, #0xe0]
1025e37b0:	strb	w4, [sp, #0x57]
1025e37b4:	stp	x6, x2, [sp, #0x80]
1025e37b8:	ldp	x4, x5, [x7, #0x10]
1025e37bc:	adrp	x27, 40060 ; 0x10c25f000
1025e37c0:	ldr	x0, [x27, #0x7c8]
1025e37c4:	add	x6, x6, #0x1
1025e37c8:	str	x6, [sp, #0x78]
1025e37cc:	add	x3, x3, #0x1
1025e37d0:	str	x3, [sp, #0x70]
1025e37d4:	cmp	x5, #0x0
1025e37d8:	orr	x3, xzr, #0x8
1025e37dc:	csel	x2, x3, x5, eq
1025e37e0:	adrp	x3, 3373 ; 0x103310000
1025e37e4:	add	x3, x3, #0xfe2
1025e37e8:	csel	x1, x3, x4, eq
1025e37ec:	bl	0x10012ced0
1025e37f0:	str	x0, [sp, #0xa0]
1025e37f4:	str	x1, [sp, #0x60]
1025e37f8:	ldr	x3, [sp, #0x90]
1025e37fc:	ldp	x3, x4, [x3, #0x20]
1025e3800:	str	x4, [sp, #0x58]
1025e3804:	str	x3, [sp, #0x98]
1025e3808:	add	x3, sp, #0xa8
1025e380c:	stp	xzr, xzr, [x3]
1025e3810:	stp	xzr, xzr, [x3, #0x10]
1025e3814:	stp	xzr, xzr, [x3, #0x20]
1025e3818:	ldr	x0, [sp, #0x70]
1025e381c:	bl	0x100086f50
1025e3820:	adrp	x3, 24090 ; 0x1083fd000
1025e3824:	add	x3, x3, #0x8
1025e3828:	stp	x3, x0, [sp, #0xa8]
1025e382c:	ldr	x0, [sp, #0xa0]
1025e3830:	ldr	x1, [sp, #0x60]
1025e3834:	bl	0x100086fc0
1025e3838:	adrp	x3, 24089 ; 0x1083fc000
1025e383c:	add	x3, x3, #0xdc8
1025e3840:	stp	x3, x0, [sp, #0xb8]
1025e3844:	ldr	x3, [sp, #0x58]
1025e3848:	cmp	x3, #0x0
1025e384c:	orr	x4, xzr, #0x6
1025e3850:	csel	x1, x4, x3, eq
1025e3854:	adrp	x3, 3334 ; 0x1032e9000
1025e3858:	add	x3, x3, #0xe04
1025e385c:	ldr	x4, [sp, #0x98]
1025e3860:	csel	x0, x3, x4, eq
1025e3864:	bl	0x100086fc0
1025e3868:	adrp	x3, 24089 ; 0x1083fc000
1025e386c:	add	x3, x3, #0xdc8
1025e3870:	stp	x3, x0, [sp, #0xc8]
1025e3874:	adrp	x0, 3495 ; 0x10338a000
1025e3878:	add	x0, x0, #0x386
1025e387c:	mov	x1, #0xd
1025e3880:	add	x2, sp, #0xa8
1025e3884:	orr	x3, xzr, #0x3
1025e3888:	mov	x4, x3
1025e388c:	bl	0x100112000
1025e3890:	ldr	x2, [sp, #0x88]
1025e3894:	ldr	x3, [sp, #0x78]
1025e3898:	cmp	x2, x3
1025e389c:	b.hs	0x1025e3908
1025e38a0:	str	x0, [sp, #0xd8]
1025e38a4:	str	x1, [sp, #0x70]
1025e38a8:	cmp	x3, #0x2
1025e38ac:	b.gt	0x1025e38d8
1025e38b0:	ldrb	w4, [sp, #0x57]
1025e38b4:	tbnz	w4, #0x0, 0x1025e38d8
1025e38b8:	ldr	x5, [sp, #0x80]
1025e38bc:	cbnz	x5, 0x1025e38d8
1025e38c0:	add	x5, sp, #0xe8
1025e38c4:	stp	xzr, xzr, [x5]
1025e38c8:	stp	xzr, xzr, [x5, #0x10]
1025e38cc:	orr	x2, xzr, #0x2
1025e38d0:	orr	x4, xzr, #0x1
1025e38d4:	b	0x1025e3910
1025e38d8:	ldr	x0, [sp, #0xe0]
1025e38dc:	mov	x1, x3
1025e38e0:	orr	x3, xzr, #0x1
1025e38e4:	adrp	x4, 24089 ; 0x1083fc000
1025e38e8:	add	x4, x4, #0xdc8
1025e38ec:	bl	0x10008c680
1025e38f0:	mov	x3, x1
1025e38f4:	mov	x5, x0
1025e38f8:	ldrb	w4, [sp, #0x57]
1025e38fc:	ldr	x0, [sp, #0xd8]
1025e3900:	ldr	x1, [sp, #0x70]
1025e3904:	b	0x1025e3910
1025e3908:	ldr	x5, [sp, #0xe0]
1025e390c:	ldrb	w4, [sp, #0x57]
1025e3910:	sub	x6, x3, #0x1
1025e3914:	add	x6, x5, x6, lsl #4
1025e3918:	str	x1, [x6, #0x8]
1025e391c:	adrp	x27, 40143 ; 0x10c2b2000
1025e3920:	ldr	w1, [x27, #0x360]
1025e3924:	cbz	w1, 0x1025e3934
1025e3928:	ldr	x1, [x6]
1025e392c:	bl	0x100091de0
1025e3930:	stp	x0, x1, [x25]
1025e3934:	str	x0, [x6]
1025e3938:	ldp	x0, x1, [sp, #0x118]
1025e393c:	mov	x6, x3
1025e3940:	ldr	x3, [sp, #0x68]
1025e3944:	b	0x1025e378c
1025e3948:	add	x3, sp, #0x110
1025e394c:	mov	x4, sp
1025e3950:	sub	x3, x3, x4
1025e3954:	mov	x0, x5
1025e3958:	sub	x4, x5, x4
1025e395c:	cmp	x4, x3
1025e3960:	b.hs	0x1025e397c
1025e3964:	mov	x1, x0
1025e3968:	mov	x2, x6
1025e396c:	adrp	x0, 24089 ; 0x1083fc000
1025e3970:	add	x0, x0, #0xdc8
1025e3974:	bl	0x100068870
1025e3978:	mov	x6, x1
1025e397c:	mov	x1, x6
1025e3980:	ldp	x29, x30, [sp, #-0x8]
1025e3984:	add	sp, sp, #0x110
1025e3988:	ret
1025e398c:	stp	x0, x1, [sp, #0x8]
1025e3990:	str	x2, [sp, #0x18]
1025e3994:	mov	x3, x30
1025e3998:	bl	0x10008fe50
1025e399c:	ldp	x0, x1, [sp, #0x8]
1025e39a0:	ldr	x2, [sp, #0x18]
1025e39a4:	b	0x1025e3750
1025e39a8:	udf	#0x0
1025e39ac:	udf	#0x0

# ====== 0x1025e39b0  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.summaryWithCitations ======
1025e39b0:	ldr	x16, [x28, #0x10]
1025e39b4:	sub	x17, sp, #0xb0
1025e39b8:	cmp	x17, x16
1025e39bc:	b.ls	0x1025e3d0c
1025e39c0:	sub	x20, sp, #0x130
1025e39c4:	stp	x29, x30, [x20, #-0x8]
1025e39c8:	mov	sp, x20
1025e39cc:	sub	x29, sp, #0x8
1025e39d0:	str	x0, [sp, #0x138]
1025e39d4:	str	x2, [sp, #0x148]
1025e39d8:	cbz	x3, 0x1025e39fc
1025e39dc:	stp	x2, x3, [sp, #0x148]
1025e39e0:	stp	x0, x1, [sp, #0x138]
1025e39e4:	mov	x5, xzr
1025e39e8:	mov	x6, xzr
1025e39ec:	mov	x7, xzr
1025e39f0:	mov	x4, xzr
1025e39f4:	mov	x8, xzr
1025e39f8:	b	0x1025e3a0c
1025e39fc:	ldp	x29, x30, [sp, #-0x8]
1025e3a00:	add	sp, sp, #0x130
1025e3a04:	ret
1025e3a08:	add	x5, x5, #0x1
1025e3a0c:	stp	x8, x4, [sp, #0x70]
1025e3a10:	str	x7, [sp, #0xb8]
1025e3a14:	cmp	x3, x5
1025e3a18:	b.le	0x1025e3a50
1025e3a1c:	ldr	x9, [x2, x5, lsl #3]
1025e3a20:	ldr	x10, [x9, #0x30]
1025e3a24:	cbz	x10, 0x1025e3a08
1025e3a28:	ldp	x10, x11, [x9, #0x18]
1025e3a2c:	cbz	x11, 0x1025e3a08
1025e3a30:	stp	x5, x9, [sp, #0xa0]
1025e3a34:	str	x10, [sp, #0xd0]
1025e3a38:	str	x11, [sp, #0x98]
1025e3a3c:	mov	x12, xzr
1025e3a40:	mov	x13, xzr
1025e3a44:	mov	x14, xzr
1025e3a48:	mov	x15, xzr
1025e3a4c:	b	0x1025e3b44
1025e3a50:	mov	x0, x7
1025e3a54:	mov	x1, x8
1025e3a58:	mov	x2, x4
1025e3a5c:	bl	0x100087060
1025e3a60:	adrp	x3, 0 ; 0x1025e3000
1025e3a64:	add	x3, x3, #0xd30
1025e3a68:	str	x3, [sp, #0xf8]
1025e3a6c:	ldr	x3, [sp, #0x70]
1025e3a70:	str	x3, [sp, #0x108]
1025e3a74:	ldr	x3, [sp, #0x78]
1025e3a78:	str	x3, [sp, #0x110]
1025e3a7c:	ldr	x3, [sp, #0xb8]
1025e3a80:	str	x3, [sp, #0x100]
1025e3a84:	mov	x1, x0
1025e3a88:	add	x2, sp, #0xf8
1025e3a8c:	adrp	x0, 23028 ; 0x107fd7000
1025e3a90:	add	x0, x0, #0x280
1025e3a94:	bl	0x100137700
1025e3a98:	ldr	x3, [sp, #0xb8]
1025e3a9c:	ldr	x1, [sp, #0x70]
1025e3aa0:	ldp	x5, x4, [sp, #0x138]
1025e3aa4:	b	0x1025e3ab0
1025e3aa8:	add	x3, x3, #0x18
1025e3aac:	sub	x1, x1, #0x1
1025e3ab0:	cmp	x1, #0x0
1025e3ab4:	b.le	0x1025e3b10
1025e3ab8:	ldp	x2, x7, [x3]
1025e3abc:	tbnz	x2, #0x3f, 0x1025e3aa8
1025e3ac0:	cmp	x4, x2
1025e3ac4:	b.lt	0x1025e3aa8
1025e3ac8:	str	x1, [sp, #0xa0]
1025e3acc:	str	x3, [sp, #0xc8]
1025e3ad0:	ldr	x8, [x3, #0x10]
1025e3ad4:	sub	x9, x2, x4
1025e3ad8:	and	x9, x2, x9, asr #63
1025e3adc:	add	x9, x5, x9
1025e3ae0:	sub	x6, x4, x2
1025e3ae4:	mov	x0, xzr
1025e3ae8:	mov	x1, x5
1025e3aec:	mov	x3, x7
1025e3af0:	mov	x4, x8
1025e3af4:	mov	x5, x9
1025e3af8:	bl	0x10006be20
1025e3afc:	ldr	x3, [sp, #0xc8]
1025e3b00:	mov	x4, x1
1025e3b04:	mov	x5, x0
1025e3b08:	ldr	x1, [sp, #0xa0]
1025e3b0c:	b	0x1025e3aa8
1025e3b10:	mov	x0, x5
1025e3b14:	mov	x1, x4
1025e3b18:	ldp	x29, x30, [sp, #-0x8]
1025e3b1c:	add	sp, sp, #0x130
1025e3b20:	ret
1025e3b24:	str	x0, [x5]
1025e3b28:	ldr	x0, [sp, #0x90]
1025e3b2c:	add	x12, x0, #0x1
1025e3b30:	ldr	x10, [sp, #0xd0]
1025e3b34:	ldr	x11, [sp, #0x98]
1025e3b38:	mov	x6, x4
1025e3b3c:	mov	x13, x2
1025e3b40:	mov	x14, x3
1025e3b44:	strb	w6, [sp, #0x5b]
1025e3b48:	cmp	x12, x11
1025e3b4c:	b.ge	0x1025e3c44
1025e3b50:	str	x12, [sp, #0x90]
1025e3b54:	str	x15, [sp, #0xb0]
1025e3b58:	stp	x14, x13, [sp, #0x60]
1025e3b5c:	ldrsw	x1, [x10, x12, lsl #2]
1025e3b60:	add	x2, x14, #0x1
1025e3b64:	str	x2, [sp, #0x88]
1025e3b68:	stp	xzr, xzr, [sp, #0x118]
1025e3b6c:	add	x0, x1, #0x1
1025e3b70:	bl	0x10001dac0
1025e3b74:	adrp	x1, 24089 ; 0x1083fc000
1025e3b78:	add	x1, x1, #0xf08
1025e3b7c:	stp	x1, x0, [sp, #0x118]
1025e3b80:	adrp	x0, 3311 ; 0x1032d2000
1025e3b84:	add	x0, x0, #0x1b7
1025e3b88:	orr	x1, xzr, #0x4
1025e3b8c:	add	x2, sp, #0x118
1025e3b90:	orr	x3, xzr, #0x1
1025e3b94:	mov	x4, x3
1025e3b98:	bl	0x100112000
1025e3b9c:	ldr	x2, [sp, #0x68]
1025e3ba0:	ldr	x3, [sp, #0x88]
1025e3ba4:	cmp	x2, x3
1025e3ba8:	b.lo	0x1025e3bb8
1025e3bac:	ldr	x15, [sp, #0xb0]
1025e3bb0:	ldrb	w4, [sp, #0x5b]
1025e3bb4:	b	0x1025e3c1c
1025e3bb8:	str	x0, [sp, #0xc0]
1025e3bbc:	str	x1, [sp, #0x80]
1025e3bc0:	cmp	x3, #0x2
1025e3bc4:	b.gt	0x1025e3bf0
1025e3bc8:	ldrb	w4, [sp, #0x5b]
1025e3bcc:	tbnz	w4, #0x0, 0x1025e3bf0
1025e3bd0:	ldr	x5, [sp, #0x60]
1025e3bd4:	cbnz	x5, 0x1025e3bf0
1025e3bd8:	add	x15, sp, #0xd8
1025e3bdc:	stp	xzr, xzr, [x15]
1025e3be0:	stp	xzr, xzr, [x15, #0x10]
1025e3be4:	orr	x2, xzr, #0x2
1025e3be8:	orr	x4, xzr, #0x1
1025e3bec:	b	0x1025e3c1c
1025e3bf0:	ldr	x0, [sp, #0xb0]
1025e3bf4:	mov	x1, x3
1025e3bf8:	orr	x3, xzr, #0x1
1025e3bfc:	adrp	x4, 24089 ; 0x1083fc000
1025e3c00:	add	x4, x4, #0xdc8
1025e3c04:	bl	0x10008c680
1025e3c08:	mov	x3, x1
1025e3c0c:	mov	x15, x0
1025e3c10:	ldrb	w4, [sp, #0x5b]
1025e3c14:	ldr	x0, [sp, #0xc0]
1025e3c18:	ldr	x1, [sp, #0x80]
1025e3c1c:	sub	x5, x3, #0x1
1025e3c20:	add	x5, x15, x5, lsl #4
1025e3c24:	str	x1, [x5, #0x8]
1025e3c28:	adrp	x27, 40143 ; 0x10c2b2000
1025e3c2c:	ldr	w1, [x27, #0x360]
1025e3c30:	cbz	w1, 0x1025e3b24
1025e3c34:	ldr	x1, [x5]
1025e3c38:	bl	0x100091de0
1025e3c3c:	stp	x0, x1, [x25]
1025e3c40:	b	0x1025e3b24
1025e3c44:	mov	x0, x15
1025e3c48:	mov	x1, x14
1025e3c4c:	mov	x2, x13
1025e3c50:	mov	x3, xzr
1025e3c54:	mov	x4, xzr
1025e3c58:	bl	0x100130360
1025e3c5c:	ldr	x5, [sp, #0x70]
1025e3c60:	add	x5, x5, #0x1
1025e3c64:	ldr	x6, [sp, #0xa8]
1025e3c68:	ldr	x6, [x6, #0x30]
1025e3c6c:	ldrsw	x6, [x6, #0x4]
1025e3c70:	ldr	x2, [sp, #0x78]
1025e3c74:	cmp	x2, x5
1025e3c78:	b.lo	0x1025e3c84
1025e3c7c:	ldr	x3, [sp, #0xb8]
1025e3c80:	b	0x1025e3cbc
1025e3c84:	str	x1, [sp, #0x98]
1025e3c88:	str	x0, [sp, #0xc0]
1025e3c8c:	str	w6, [sp, #0x5c]
1025e3c90:	ldr	x0, [sp, #0xb8]
1025e3c94:	mov	x1, x5
1025e3c98:	orr	x3, xzr, #0x1
1025e3c9c:	adrp	x4, 25030 ; 0x1087a9000
1025e3ca0:	add	x4, x4, #0x260
1025e3ca4:	bl	0x10008c680
1025e3ca8:	ldrsw	x6, [sp, #0x5c]
1025e3cac:	mov	x5, x1
1025e3cb0:	mov	x3, x0
1025e3cb4:	ldr	x0, [sp, #0xc0]
1025e3cb8:	ldr	x1, [sp, #0x98]
1025e3cbc:	add	x7, x5, x5, lsl #1
1025e3cc0:	lsl	x7, x7, #3
1025e3cc4:	sub	x7, x7, #0x18
1025e3cc8:	add	x8, x3, x7
1025e3ccc:	str	x6, [x3, x7]
1025e3cd0:	str	x1, [x8, #0x10]
1025e3cd4:	adrp	x27, 40143 ; 0x10c2b2000
1025e3cd8:	ldr	w6, [x27, #0x360]
1025e3cdc:	cbz	w6, 0x1025e3cec
1025e3ce0:	ldr	x6, [x8, #0x8]
1025e3ce4:	bl	0x100091de0
1025e3ce8:	stp	x0, x6, [x25]
1025e3cec:	str	x0, [x8, #0x8]
1025e3cf0:	mov	x4, x2
1025e3cf4:	mov	x8, x5
1025e3cf8:	ldrb	w6, [sp, #0x5b]
1025e3cfc:	mov	x7, x3
1025e3d00:	ldp	x2, x3, [sp, #0x148]
1025e3d04:	ldr	x5, [sp, #0xa0]
1025e3d08:	b	0x1025e3a08
1025e3d0c:	stp	x0, x1, [sp, #0x8]
1025e3d10:	stp	x2, x3, [sp, #0x18]
1025e3d14:	str	x4, [sp, #0x28]
1025e3d18:	mov	x3, x30
1025e3d1c:	bl	0x10008fe50
1025e3d20:	ldp	x0, x1, [sp, #0x8]
1025e3d24:	ldp	x2, x3, [sp, #0x18]
1025e3d28:	ldr	x4, [sp, #0x28]
1025e3d2c:	b	0x1025e39b0

# ====== 0x1025e3d30  google3/third_party/jetski/model_api/backends/geminiapi/geminiapi.summaryWithCitations.func1 ======
1025e3d30:	ldr	x16, [x28, #0x10]
1025e3d34:	cmp	sp, x16
1025e3d38:	b.ls	0x1025e3d8c
1025e3d3c:	str	x30, [sp, #-0x10]!
1025e3d40:	stur	x29, [sp, #-0x8]
1025e3d44:	sub	x29, sp, #0x8
1025e3d48:	ldp	x2, x3, [x26, #0x8]
1025e3d4c:	cmp	x0, x3
1025e3d50:	b.hs	0x1025e3d84
1025e3d54:	add	x4, x0, x0, lsl #1
1025e3d58:	ldr	x4, [x2, x4, lsl #3]
1025e3d5c:	cmp	x1, x3
1025e3d60:	b.hs	0x1025e3d80
1025e3d64:	add	x1, x1, x1, lsl #1
1025e3d68:	ldr	x1, [x2, x1, lsl #3]
1025e3d6c:	cmp	x1, x4
1025e3d70:	cset	x0, lt
1025e3d74:	ldur	x29, [sp, #-0x8]
1025e3d78:	ldr	x30, [sp], #0x10
1025e3d7c:	ret
1025e3d80:	bl	0x1000920b0
1025e3d84:	bl	0x1000920b0
1025e3d88:	nop
1025e3d8c:	stp	x0, x1, [sp, #0x8]
1025e3d90:	mov	x3, x30
1025e3d94:	bl	0x10008fdd0
1025e3d98:	ldp	x0, x1, [sp, #0x8]
1025e3d9c:	b	0x1025e3d30
