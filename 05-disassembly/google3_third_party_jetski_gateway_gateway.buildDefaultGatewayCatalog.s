/tmp/jetski_disasm/google3_third_party_jetski_gateway_gateway.buildDefaultGatewayCatalog.macho:
(__TEXT,__text) section
100000100:	ldr	x16, [x28, #0x10]
100000104:	sub	x17, sp, #0x170
100000108:	cmp	x17, x16
10000010c:	b.ls	0x100000190
100000110:	sub	x20, sp, #0x1f0
100000114:	stp	x29, x30, [x20, #-0x8]
100000118:	mov	sp, x20
10000011c:	sub	x29, sp, #0x8
100000120:	str	x0, [sp, #0x1f8]
100000124:	str	x2, [sp, #0x208]
100000128:	add	x8, sp, #0x50
10000012c:	adrp	x9, 19659 ; 0x104ccb000
100000130:	add	x9, x9, #0xed0
100000134:	orr	x24, xzr, #0x6
100000138:	ldp	q16, q17, [x9], #0x20
10000013c:	stp	q16, q17, [x8], #0x20
100000140:	ldp	q16, q17, [x9], #0x20
100000144:	stp	q16, q17, [x8], #0x20
100000148:	sub	x24, x24, #0x1
10000014c:	cbnz	x24, 0x100000138
100000150:	ldr	q16, [x9]
100000154:	str	q16, [x8]
100000158:	ldr	x25, [x9, #0x10]
10000015c:	str	x25, [x8, #0x10]
100000160:	mov	x5, x2
100000164:	mov	x6, x3
100000168:	mov	x7, x4
10000016c:	orr	x2, xzr, #0x3
100000170:	mov	x3, x0
100000174:	mov	x4, x1
100000178:	add	x0, sp, #0x50
10000017c:	mov	x1, x2
100000180:	bl	0xffffcfc0
100000184:	ldp	x29, x30, [sp, #-0x8]
100000188:	add	sp, sp, #0x1f0
10000018c:	ret
100000190:	stp	x0, x1, [sp, #0x8]
100000194:	stp	x2, x3, [sp, #0x18]
100000198:	str	x4, [sp, #0x28]
10000019c:	mov	x3, x30
1000001a0:	bl	0xfd5e02f0
1000001a4:	ldp	x0, x1, [sp, #0x8]
1000001a8:	ldp	x2, x3, [sp, #0x18]
1000001ac:	ldr	x4, [sp, #0x28]
1000001b0:	b	0x100000100
1000001b4:	udf	#0x0
1000001b8:	udf	#0x0
1000001bc:	udf	#0x0
