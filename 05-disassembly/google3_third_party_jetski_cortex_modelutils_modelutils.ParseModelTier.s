/tmp/jetski_disasm/google3_third_party_jetski_cortex_modelutils_modelutils.ParseModelTier.macho:
(__TEXT,__text) section
100000100:	ldr	x16, [x28, #0x10]
100000104:	cmp	sp, x16
100000108:	b.ls	0x100000200
10000010c:	str	x30, [sp, #-0x60]!
100000110:	stur	x29, [sp, #-0x8]
100000114:	sub	x29, sp, #0x8
100000118:	stp	x0, x1, [sp, #0x68]
10000011c:	bl	0xfe912d90
100000120:	bl	0xfe9118a0
100000124:	adrp	x27, 43584 ; 0x10aa40000
100000128:	ldr	x2, [x27, #0x6b8]
10000012c:	mov	x3, x1
100000130:	mov	x1, x2
100000134:	mov	x2, x0
100000138:	adrp	x0, 26945 ; 0x106941000
10000013c:	add	x0, x0, #0xcc8
100000140:	bl	0xfe7eaf20
100000144:	tbnz	w1, #0x0, 0x1000001e8
100000148:	stp	xzr, xzr, [sp, #0x48]
10000014c:	ldp	x0, x1, [sp, #0x68]
100000150:	bl	0xfe867440
100000154:	adrp	x2, 27613 ; 0x106bdd000
100000158:	add	x2, x2, #0xdc8
10000015c:	stp	x2, x0, [sp, #0x48]
100000160:	orr	x0, xzr, #0x1
100000164:	adrp	x1, 7167 ; 0x101bff000
100000168:	add	x1, x1, #0xb44
10000016c:	mov	x2, #0x15
100000170:	add	x3, sp, #0x48
100000174:	mov	x4, x0
100000178:	mov	x5, x0
10000017c:	bl	0xff145ea0
100000180:	stp	x0, x1, [sp, #0x38]
100000184:	adrp	x0, 29797 ; 0x107465000
100000188:	add	x0, x0, #0xaf8
10000018c:	bl	0xfe801890
100000190:	ldr	x2, [sp, #0x38]
100000194:	str	x2, [x0]
100000198:	adrp	x27, 43667 ; 0x10aa93000
10000019c:	ldr	w2, [x27, #0x360]
1000001a0:	cbnz	w2, 0x1000001ac
1000001a4:	ldr	x3, [sp, #0x40]
1000001a8:	b	0x1000001b8
1000001ac:	bl	0xfe872250
1000001b0:	ldr	x3, [sp, #0x40]
1000001b4:	str	x3, [x25]
1000001b8:	str	x3, [x0, #0x8]
1000001bc:	orr	x3, xzr, #0x1
1000001c0:	strb	w3, [x0, #0x48]
1000001c4:	mov	x3, #0x5
1000001c8:	str	x3, [x0, #0x50]
1000001cc:	adrp	x1, 30507 ; 0x10772b000
1000001d0:	add	x1, x1, #0xa08
1000001d4:	mov	x2, x0
1000001d8:	mov	x0, xzr
1000001dc:	ldur	x29, [sp, #-0x8]
1000001e0:	ldr	x30, [sp], #0x60
1000001e4:	ret
1000001e8:	ldrsw	x0, [x0]
1000001ec:	mov	x1, xzr
1000001f0:	mov	x2, xzr
1000001f4:	ldur	x29, [sp, #-0x8]
1000001f8:	ldr	x30, [sp], #0x60
1000001fc:	ret
100000200:	stp	x0, x1, [sp, #0x8]
100000204:	mov	x3, x30
100000208:	bl	0xfe8702d0
10000020c:	ldp	x0, x1, [sp, #0x8]
100000210:	b	0x100000100
100000214:	udf	#0x0
100000218:	udf	#0x0
10000021c:	udf	#0x0
