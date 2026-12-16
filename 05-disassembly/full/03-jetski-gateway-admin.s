
# ====== 0x101679630  google3/third_party/jetski/admin_controls/admincontrols.init ======
101679630:	ldr	x16, [x28, #0x10]
101679634:	cmp	sp, x16
101679638:	b.ls	0x101679930
10167963c:	str	x30, [sp, #-0x50]!
101679640:	stur	x29, [sp, #-0x8]
101679644:	sub	x29, sp, #0x8
101679648:	bl	0x1000876c0
10167964c:	str	x0, [sp, #0x40]
101679650:	mov	x1, x0
101679654:	adrp	x2, 7280 ; 0x1032e9000
101679658:	add	x2, x2, #0xc4e
10167965c:	orr	x3, xzr, #0x6
101679660:	adrp	x0, 27367 ; 0x108160000
101679664:	add	x0, x0, #0x90
101679668:	bl	0x10000ad40
10167966c:	orr	x1, xzr, #0x4
101679670:	str	w1, [x0]
101679674:	adrp	x0, 27367 ; 0x108160000
101679678:	add	x0, x0, #0x90
10167967c:	ldr	x1, [sp, #0x40]
101679680:	adrp	x2, 7280 ; 0x1032e9000
101679684:	add	x2, x2, #0x456
101679688:	orr	x3, xzr, #0x6
10167968c:	bl	0x10000ad40
101679690:	orr	x1, xzr, #0x2
101679694:	str	w1, [x0]
101679698:	adrp	x0, 27367 ; 0x108160000
10167969c:	add	x0, x0, #0x90
1016796a0:	ldr	x1, [sp, #0x40]
1016796a4:	adrp	x2, 7342 ; 0x103327000
1016796a8:	add	x2, x2, #0xfa1
1016796ac:	mov	x3, #0x9
1016796b0:	bl	0x10000ad40
1016796b4:	orr	x1, xzr, #0x3
1016796b8:	str	w1, [x0]
1016796bc:	adrp	x27, 44089 ; 0x10c2b2000
1016796c0:	ldr	w0, [x27, #0x360]
1016796c4:	cbnz	w0, 0x1016796d0
1016796c8:	ldr	x1, [sp, #0x40]
1016796cc:	b	0x1016796e4
1016796d0:	adrp	x27, 44006 ; 0x10c25f000
1016796d4:	ldr	x0, [x27, #0x800]
1016796d8:	bl	0x100091de0
1016796dc:	ldr	x1, [sp, #0x40]
1016796e0:	stp	x1, x0, [x25]
1016796e4:	adrp	x27, 44006 ; 0x10c25f000
1016796e8:	str	x1, [x27, #0x800]
1016796ec:	bl	0x1000876c0
1016796f0:	str	x0, [sp, #0x38]
1016796f4:	mov	x1, x0
1016796f8:	adrp	x2, 7366 ; 0x10333f000
1016796fc:	add	x2, x2, #0x9a8
101679700:	mov	x3, #0xa
101679704:	adrp	x0, 27366 ; 0x10815f000
101679708:	add	x0, x0, #0x458
10167970c:	bl	0x10000ad40
101679710:	orr	x1, xzr, #0x1
101679714:	strb	w1, [x0]
101679718:	adrp	x0, 27366 ; 0x10815f000
10167971c:	add	x0, x0, #0x458
101679720:	ldr	x1, [sp, #0x38]
101679724:	adrp	x2, 7462 ; 0x10339f000
101679728:	add	x2, x2, #0xa9b
10167972c:	orr	x3, xzr, #0xe
101679730:	bl	0x10000ad40
101679734:	orr	x1, xzr, #0x1
101679738:	strb	w1, [x0]
10167973c:	adrp	x0, 27366 ; 0x10815f000
101679740:	add	x0, x0, #0x458
101679744:	ldr	x1, [sp, #0x38]
101679748:	adrp	x2, 7416 ; 0x103371000
10167974c:	add	x2, x2, #0xc37
101679750:	orr	x3, xzr, #0xc
101679754:	bl	0x10000ad40
101679758:	orr	x1, xzr, #0x1
10167975c:	strb	w1, [x0]
101679760:	adrp	x0, 27366 ; 0x10815f000
101679764:	add	x0, x0, #0x458
101679768:	ldr	x1, [sp, #0x38]
10167976c:	adrp	x2, 7256 ; 0x1032d1000
101679770:	add	x2, x2, #0xfeb
101679774:	orr	x3, xzr, #0x4
101679778:	bl	0x10000ad40
10167977c:	orr	x1, xzr, #0x1
101679780:	strb	w1, [x0]
101679784:	adrp	x0, 27366 ; 0x10815f000
101679788:	add	x0, x0, #0x458
10167978c:	ldr	x1, [sp, #0x38]
101679790:	adrp	x2, 7521 ; 0x1033da000
101679794:	add	x2, x2, #0xfbf
101679798:	mov	x3, #0x11
10167979c:	bl	0x10000ad40
1016797a0:	orr	x1, xzr, #0x1
1016797a4:	strb	w1, [x0]
1016797a8:	adrp	x0, 27366 ; 0x10815f000
1016797ac:	add	x0, x0, #0x458
1016797b0:	ldr	x1, [sp, #0x38]
1016797b4:	adrp	x2, 7366 ; 0x10333f000
1016797b8:	add	x2, x2, #0xcb4
1016797bc:	mov	x3, #0xa
1016797c0:	bl	0x10000ad40
1016797c4:	orr	x1, xzr, #0x1
1016797c8:	strb	w1, [x0]
1016797cc:	adrp	x27, 44089 ; 0x10c2b2000
1016797d0:	ldr	w0, [x27, #0x360]
1016797d4:	cbnz	w0, 0x1016797e0
1016797d8:	ldr	x1, [sp, #0x38]
1016797dc:	b	0x1016797f4
1016797e0:	adrp	x27, 44006 ; 0x10c25f000
1016797e4:	ldr	x0, [x27, #0x808]
1016797e8:	bl	0x100091de0
1016797ec:	ldr	x1, [sp, #0x38]
1016797f0:	stp	x1, x0, [x25]
1016797f4:	adrp	x27, 44006 ; 0x10c25f000
1016797f8:	str	x1, [x27, #0x808]
1016797fc:	bl	0x1000876c0
101679800:	str	x0, [sp, #0x30]
101679804:	mov	x1, x0
101679808:	adrp	x2, 7640 ; 0x103451000
10167980c:	add	x2, x2, #0xb67
101679810:	orr	x3, xzr, #0x18
101679814:	adrp	x0, 27365 ; 0x10815e000
101679818:	add	x0, x0, #0x688
10167981c:	bl	0x10000ad40
101679820:	adrp	x27, 44089 ; 0x10c2b2000
101679824:	ldr	w1, [x27, #0x360]
101679828:	cbz	w1, 0x101679838
10167982c:	ldr	x4, [x0]
101679830:	bl	0x100091dd0
101679834:	str	x4, [x25]
101679838:	adrp	x4, 31064 ; 0x108fd1000
10167983c:	add	x4, x4, #0xdb0
101679840:	str	x4, [x0]
101679844:	adrp	x0, 27365 ; 0x10815e000
101679848:	add	x0, x0, #0x688
10167984c:	ldr	x1, [sp, #0x30]
101679850:	adrp	x2, 7557 ; 0x1033fe000
101679854:	add	x2, x2, #0x2a0
101679858:	mov	x3, #0x13
10167985c:	bl	0x10000ad40
101679860:	adrp	x27, 44089 ; 0x10c2b2000
101679864:	ldr	w4, [x27, #0x360]
101679868:	cbz	w4, 0x101679878
10167986c:	ldr	x4, [x0]
101679870:	bl	0x100091dd0
101679874:	str	x4, [x25]
101679878:	adrp	x4, 31064 ; 0x108fd1000
10167987c:	add	x4, x4, #0xdb0
101679880:	str	x4, [x0]
101679884:	adrp	x0, 27365 ; 0x10815e000
101679888:	add	x0, x0, #0x688
10167988c:	ldr	x1, [sp, #0x30]
101679890:	adrp	x2, 7589 ; 0x10341e000
101679894:	add	x2, x2, #0xbec
101679898:	mov	x3, #0x15
10167989c:	bl	0x10000ad40
1016798a0:	adrp	x27, 44089 ; 0x10c2b2000
1016798a4:	ldr	w4, [x27, #0x360]
1016798a8:	cbz	w4, 0x1016798b8
1016798ac:	ldr	x4, [x0]
1016798b0:	bl	0x100091dd0
1016798b4:	str	x4, [x25]
1016798b8:	adrp	x4, 31064 ; 0x108fd1000
1016798bc:	add	x4, x4, #0xdb0
1016798c0:	str	x4, [x0]
1016798c4:	adrp	x0, 27365 ; 0x10815e000
1016798c8:	add	x0, x0, #0x688
1016798cc:	ldr	x1, [sp, #0x30]
1016798d0:	adrp	x2, 7640 ; 0x103451000
1016798d4:	add	x2, x2, #0xb7f
1016798d8:	orr	x3, xzr, #0x18
1016798dc:	bl	0x10000ad40
1016798e0:	adrp	x27, 44089 ; 0x10c2b2000
1016798e4:	ldr	w4, [x27, #0x360]
1016798e8:	cbnz	w4, 0x1016798f4
1016798ec:	ldr	x3, [sp, #0x30]
1016798f0:	b	0x101679910
1016798f4:	adrp	x27, 44006 ; 0x10c25f000
1016798f8:	ldr	x1, [x27, #0x810]
1016798fc:	ldr	x2, [x0]
101679900:	bl	0x100091df0
101679904:	ldr	x3, [sp, #0x30]
101679908:	stp	x2, x3, [x25]
10167990c:	str	x1, [x25, #0x10]
101679910:	adrp	x1, 31064 ; 0x108fd1000
101679914:	add	x1, x1, #0xd88
101679918:	str	x1, [x0]
10167991c:	adrp	x27, 44006 ; 0x10c25f000
101679920:	str	x3, [x27, #0x810]
101679924:	ldur	x29, [sp, #-0x8]
101679928:	ldr	x30, [sp], #0x50
10167992c:	ret
101679930:	mov	x3, x30
101679934:	bl	0x10008fe50
101679938:	b	0x101679630
10167993c:	udf	#0x0

# ====== 0x101679940  google3/third_party/jetski/admin_controls/admincontrols.NewManager ======
101679940:	ldr	x16, [x28, #0x10]
101679944:	cmp	sp, x16
101679948:	b.ls	0x101679a64
10167994c:	str	x30, [sp, #-0x80]!
101679950:	stur	x29, [sp, #-0x8]
101679954:	sub	x29, sp, #0x8
101679958:	stp	x0, x1, [sp, #0x88]
10167995c:	bl	0x101679a80
101679960:	strb	w0, [sp, #0x5f]
101679964:	adrp	x0, 7716 ; 0x10349d000
101679968:	add	x0, x0, #0xb60
10167996c:	orr	x1, xzr, #0x1f
101679970:	bl	0x1001003c0
101679974:	str	x0, [sp, #0x70]
101679978:	str	x1, [sp, #0x60]
10167997c:	orr	x0, xzr, #0x20
101679980:	adrp	x1, 29334 ; 0x10890f000
101679984:	add	x1, x1, #0xbf0
101679988:	orr	x2, xzr, #0x1
10167998c:	bl	0x100022410
101679990:	ldrb	w2, [sp, #0x5f]
101679994:	tst	w2, #0x1
101679998:	ldr	x2, [sp, #0x88]
10167999c:	csel	x2, x2, xzr, eq
1016799a0:	str	x2, [x0]
1016799a4:	ldr	x2, [sp, #0x90]
1016799a8:	csel	x2, x2, xzr, eq
1016799ac:	adrp	x27, 44089 ; 0x10c2b2000
1016799b0:	ldr	w3, [x27, #0x360]
1016799b4:	cbz	w3, 0x1016799c0
1016799b8:	bl	0x100091dd0
1016799bc:	str	x2, [x25]
1016799c0:	str	x2, [x0, #0x8]
1016799c4:	ldr	x3, [sp, #0x60]
1016799c8:	cmp	x3, #0x1
1016799cc:	b.ne	0x1016799e4
1016799d0:	ldr	x3, [sp, #0x70]
1016799d4:	ldrb	w3, [x3]
1016799d8:	cmp	w3, #0x31
1016799dc:	cset	x3, eq
1016799e0:	b	0x1016799e8
1016799e4:	mov	x3, xzr
1016799e8:	strb	w3, [x0, #0x10]
1016799ec:	tbz	w3, #0x0, 0x101679a58
1016799f0:	str	x0, [sp, #0x68]
1016799f4:	orr	x0, xzr, #0x10
1016799f8:	adrp	x1, 28113 ; 0x10844a000
1016799fc:	add	x1, x1, #0xaf0
101679a00:	orr	x2, xzr, #0x1
101679a04:	bl	0x100021d10
101679a08:	adrp	x3, 28035 ; 0x1083fc000
101679a0c:	add	x3, x3, #0xdc8
101679a10:	adrp	x4, 24633 ; 0x1076b2000
101679a14:	add	x4, x4, #0x240
101679a18:	stp	x3, x4, [x0]
101679a1c:	nop
101679a20:	mov	x1, xzr
101679a24:	orr	x2, xzr, #0x2
101679a28:	orr	x3, xzr, #0x1
101679a2c:	mov	x4, xzr
101679a30:	mov	x5, xzr
101679a34:	adrp	x6, 7885 ; 0x103546000
101679a38:	add	x6, x6, #0x79d
101679a3c:	orr	x7, xzr, #0x40
101679a40:	mov	x8, x0
101679a44:	orr	x9, xzr, #0x1
101679a48:	mov	x10, x9
101679a4c:	mov	x0, xzr
101679a50:	bl	0x10025ade0
101679a54:	ldr	x0, [sp, #0x68]
101679a58:	ldur	x29, [sp, #-0x8]
101679a5c:	ldr	x30, [sp], #0x80
101679a60:	ret
101679a64:	stp	x0, x1, [sp, #0x8]
101679a68:	mov	x3, x30
101679a6c:	bl	0x10008fe50
101679a70:	ldp	x0, x1, [sp, #0x8]
101679a74:	b	0x101679940
101679a78:	udf	#0x0
101679a7c:	udf	#0x0

# ====== 0x101679a80  google3/third_party/jetski/admin_controls/admincontrols.isNilBAICClient ======
101679a80:	stp	x0, x1, [sp, #0x8]
101679a84:	cbz	x0, 0x101679af4
101679a88:	ldr	x2, [x0, #0x8]
101679a8c:	cbz	x2, 0x101679abc
101679a90:	cbz	x2, 0x101679ab0
101679a94:	ldrb	w3, [x2, #0x17]
101679a98:	ldrb	w2, [x2, #0x14]
101679a9c:	nop
101679aa0:	tst	w2, #0x20
101679aa4:	cset	x2, eq
101679aa8:	orr	x2, x3, x2, lsl #7
101679aac:	b	0x101679ac4
101679ab0:	mov	x2, xzr
101679ab4:	mov	x1, xzr
101679ab8:	b	0x101679ac4
101679abc:	mov	x2, xzr
101679ac0:	mov	x1, xzr
101679ac4:	and	x3, x2, #0x1f
101679ac8:	nop
101679acc:	cmp	x3, #0x16
101679ad0:	b.ne	0x101679aec
101679ad4:	tbz	w2, #0x7, 0x101679adc
101679ad8:	ldr	x1, [x1]
101679adc:	cmp	x1, #0x0
101679ae0:	cset	x1, ne
101679ae4:	eor	x0, x1, #0x1
101679ae8:	b	0x101679af0
101679aec:	mov	x0, xzr
101679af0:	ret
101679af4:	orr	x0, xzr, #0x1
101679af8:	ret
101679afc:	udf	#0x0

# ====== 0x101679b00  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).SetFlagChecker ======
101679b00:	ldr	x16, [x28, #0x10]
101679b04:	cmp	sp, x16
101679b08:	b.ls	0x101679bbc
101679b0c:	str	x30, [sp, #-0x50]!
101679b10:	stur	x29, [sp, #-0x8]
101679b14:	sub	x29, sp, #0x8
101679b18:	str	x0, [sp, #0x58]
101679b1c:	str	x1, [sp, #0x60]
101679b20:	orr	x0, xzr, #0x8
101679b24:	adrp	x1, 28332 ; 0x108525000
101679b28:	add	x1, x1, #0x4d8
101679b2c:	orr	x2, xzr, #0x1
101679b30:	bl	0x100021ac0
101679b34:	ldr	x3, [sp, #0x60]
101679b38:	adrp	x27, 44089 ; 0x10c2b2000
101679b3c:	ldr	w4, [x27, #0x360]
101679b40:	cbz	w4, 0x101679b60
101679b44:	stp	x3, x0, [sp, #0x38]
101679b48:	mov	x1, x0
101679b4c:	add	x2, sp, #0x60
101679b50:	adrp	x0, 28332 ; 0x108525000
101679b54:	add	x0, x0, #0x4d8
101679b58:	bl	0x100025140
101679b5c:	ldp	x3, x0, [sp, #0x38]
101679b60:	ldr	x2, [sp, #0x60]
101679b64:	str	x2, [x0]
101679b68:	ldr	x1, [sp, #0x58]
101679b6c:	cbz	x1, 0x101679bb0
101679b70:	cbz	x3, 0x101679b94
101679b74:	add	x2, x1, #0x18
101679b78:	nop
101679b7c:	mov	x1, x0
101679b80:	mov	x0, x2
101679b84:	bl	0x100086480
101679b88:	ldur	x29, [sp, #-0x8]
101679b8c:	ldr	x30, [sp], #0x50
101679b90:	ret
101679b94:	add	x0, x1, #0x18
101679b98:	nop
101679b9c:	mov	x1, xzr
101679ba0:	bl	0x100086480
101679ba4:	ldur	x29, [sp, #-0x8]
101679ba8:	ldr	x30, [sp], #0x50
101679bac:	ret
101679bb0:	ldur	x29, [sp, #-0x8]
101679bb4:	ldr	x30, [sp], #0x50
101679bb8:	ret
101679bbc:	stp	x0, x1, [sp, #0x8]
101679bc0:	mov	x3, x30
101679bc4:	bl	0x10008fe50
101679bc8:	ldp	x0, x1, [sp, #0x8]
101679bcc:	b	0x101679b00

# ====== 0x101679bd0  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).IsPermissionPresetLocked ======
101679bd0:	ldr	x16, [x28, #0x10]
101679bd4:	cmp	sp, x16
101679bd8:	b.ls	0x101679c68
101679bdc:	str	x30, [sp, #-0x30]!
101679be0:	stur	x29, [sp, #-0x8]
101679be4:	sub	x29, sp, #0x8
101679be8:	stp	x1, x2, [sp, #0x40]
101679bec:	cbz	x0, 0x101679c58
101679bf0:	ldrb	w4, [x0, #0x10]
101679bf4:	tbnz	w4, #0x0, 0x101679c48
101679bf8:	add	x4, x0, #0x18
101679bfc:	ldar	x4, [x4]
101679c00:	cbz	x4, 0x101679c28
101679c04:	ldr	x26, [x4]
101679c08:	ldr	x4, [x26]
101679c0c:	mov	x0, x1
101679c10:	mov	x1, x2
101679c14:	adrp	x2, 7735 ; 0x1034b0000
101679c18:	add	x2, x2, #0x4c3
101679c1c:	mov	x3, #0x21
101679c20:	blr	x4
101679c24:	tbnz	w0, #0x0, 0x101679c38
101679c28:	mov	x0, xzr
101679c2c:	ldur	x29, [sp, #-0x8]
101679c30:	ldr	x30, [sp], #0x30
101679c34:	ret
101679c38:	orr	x0, xzr, #0x1
101679c3c:	ldur	x29, [sp, #-0x8]
101679c40:	ldr	x30, [sp], #0x30
101679c44:	ret
101679c48:	orr	x0, xzr, #0x1
101679c4c:	ldur	x29, [sp, #-0x8]
101679c50:	ldr	x30, [sp], #0x30
101679c54:	ret
101679c58:	mov	x0, xzr
101679c5c:	ldur	x29, [sp, #-0x8]
101679c60:	ldr	x30, [sp], #0x30
101679c64:	ret
101679c68:	stp	x0, x1, [sp, #0x8]
101679c6c:	str	x2, [sp, #0x18]
101679c70:	mov	x3, x30
101679c74:	bl	0x10008fe50
101679c78:	ldp	x0, x1, [sp, #0x8]
101679c7c:	ldr	x2, [sp, #0x18]
101679c80:	b	0x101679bd0
101679c84:	udf	#0x0
101679c88:	udf	#0x0
101679c8c:	udf	#0x0

# ====== 0x101679c90  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).IsAdminControlApplicable ======
101679c90:	ldr	x16, [x28, #0x10]
101679c94:	cmp	sp, x16
101679c98:	b.ls	0x101679d44
101679c9c:	str	x30, [sp, #-0x30]!
101679ca0:	stur	x29, [sp, #-0x8]
101679ca4:	sub	x29, sp, #0x8
101679ca8:	stp	x1, x2, [sp, #0x40]
101679cac:	cbz	x0, 0x101679d34
101679cb0:	str	x0, [sp, #0x38]
101679cb4:	stp	x1, x2, [sp, #0x40]
101679cb8:	bl	0x101679bd0
101679cbc:	tbnz	w0, #0x0, 0x101679d24
101679cc0:	ldr	x2, [sp, #0x38]
101679cc4:	ldp	x0, x1, [x2]
101679cc8:	bl	0x101679a80
101679ccc:	tbz	w0, #0x0, 0x101679ce0
101679cd0:	mov	x0, xzr
101679cd4:	ldur	x29, [sp, #-0x8]
101679cd8:	ldr	x30, [sp], #0x30
101679cdc:	ret
101679ce0:	ldr	x3, [sp, #0x38]
101679ce4:	ldp	x3, x0, [x3]
101679ce8:	ldr	x3, [x3, #0x18]
101679cec:	ldp	x1, x2, [sp, #0x40]
101679cf0:	blr	x3
101679cf4:	adrp	x27, 43750 ; 0x10c15f000
101679cf8:	add	x27, x27, #0x9e0
101679cfc:	ldp	x3, x4, [x27]
101679d00:	mov	x0, x1
101679d04:	mov	x1, x2
101679d08:	mov	x2, x3
101679d0c:	mov	x3, x4
101679d10:	bl	0x100099120
101679d14:	eor	x0, x0, #0x1
101679d18:	ldur	x29, [sp, #-0x8]
101679d1c:	ldr	x30, [sp], #0x30
101679d20:	ret
101679d24:	orr	x0, xzr, #0x1
101679d28:	ldur	x29, [sp, #-0x8]
101679d2c:	ldr	x30, [sp], #0x30
101679d30:	ret
101679d34:	mov	x0, xzr
101679d38:	ldur	x29, [sp, #-0x8]
101679d3c:	ldr	x30, [sp], #0x30
101679d40:	ret
101679d44:	stp	x0, x1, [sp, #0x8]
101679d48:	str	x2, [sp, #0x18]
101679d4c:	mov	x3, x30
101679d50:	bl	0x10008fe50
101679d54:	ldp	x0, x1, [sp, #0x8]
101679d58:	ldr	x2, [sp, #0x18]
101679d5c:	b	0x101679c90

# ====== 0x101679d60  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).OverrideCascadeConfig ======
101679d60:	ldr	x16, [x28, #0x10]
101679d64:	sub	x17, sp, #0xb0
101679d68:	cmp	x17, x16
101679d6c:	b.ls	0x10167a22c
101679d70:	sub	x20, sp, #0x130
101679d74:	stp	x29, x30, [x20, #-0x8]
101679d78:	mov	sp, x20
101679d7c:	sub	x29, sp, #0x8
101679d80:	stp	x1, x2, [sp, #0x140]
101679d84:	stp	x4, x5, [sp, #0x158]
101679d88:	str	x6, [sp, #0x168]
101679d8c:	str	x9, [sp, #0x180]
101679d90:	str	xzr, [sp, #0x120]
101679d94:	strb	wzr, [sp, #0x5f]
101679d98:	stp	xzr, xzr, [sp, #0x98]
101679d9c:	cbz	x0, 0x101679dc8
101679da0:	str	x0, [sp, #0x138]
101679da4:	stp	x3, x4, [sp, #0x150]
101679da8:	stp	x1, x2, [sp, #0x140]
101679dac:	str	x10, [sp, #0x188]
101679db0:	stp	x7, x8, [sp, #0x170]
101679db4:	stp	x5, x6, [sp, #0x160]
101679db8:	str	x9, [sp, #0x180]
101679dbc:	ldp	x0, x1, [x0]
101679dc0:	bl	0x101679a80
101679dc4:	tbz	w0, #0x0, 0x101679de0
101679dc8:	stp	xzr, xzr, [sp, #0x98]
101679dcc:	mov	x0, xzr
101679dd0:	mov	x1, xzr
101679dd4:	ldp	x29, x30, [sp, #-0x8]
101679dd8:	add	sp, sp, #0x130
101679ddc:	ret
101679de0:	ldr	x3, [sp, #0x138]
101679de4:	ldp	x3, x0, [x3]
101679de8:	ldr	x3, [x3, #0x18]
101679dec:	ldp	x1, x2, [sp, #0x140]
101679df0:	blr	x3
101679df4:	cbnz	x1, 0x101679fcc
101679df8:	nop
101679dfc:	ldr	x1, [sp, #0x150]
101679e00:	cbz	x1, 0x101679e0c
101679e04:	ldr	x3, [x1, #0x8]
101679e08:	b	0x101679e10
101679e0c:	mov	x3, xzr
101679e10:	cbz	x3, 0x101679e1c
101679e14:	ldr	x3, [x3, #0x30]
101679e18:	b	0x101679e20
101679e1c:	mov	x3, xzr
101679e20:	cbz	x3, 0x101679e2c
101679e24:	ldr	x3, [x3, #0xb8]
101679e28:	b	0x101679e30
101679e2c:	mov	x3, xzr
101679e30:	cbz	x3, 0x101679e50
101679e34:	adrp	x27, 44089 ; 0x10c2b2000
101679e38:	ldr	w4, [x27, #0x360]
101679e3c:	cbz	w4, 0x101679e4c
101679e40:	ldr	x4, [x3, #0x28]
101679e44:	bl	0x100091dd0
101679e48:	str	x4, [x25]
101679e4c:	str	xzr, [x3, #0x28]
101679e50:	adrp	x3, 14 ; 0x101687000
101679e54:	add	x3, x3, #0xd10
101679e58:	stp	x3, x1, [sp, #0x110]
101679e5c:	add	x3, sp, #0x110
101679e60:	str	x3, [sp, #0x120]
101679e64:	orr	x3, xzr, #0x1
101679e68:	strb	w3, [sp, #0x5f]
101679e6c:	cbz	x0, 0x101679fa8
101679e70:	str	x0, [sp, #0xb0]
101679e74:	orr	x0, xzr, #0x10
101679e78:	adrp	x1, 28113 ; 0x10844a000
101679e7c:	add	x1, x1, #0xaf0
101679e80:	orr	x2, xzr, #0x1
101679e84:	bl	0x100021d10
101679e88:	str	x0, [sp, #0xc8]
101679e8c:	ldp	x0, x1, [sp, #0x180]
101679e90:	bl	0x100086fc0
101679e94:	adrp	x3, 28035 ; 0x1083fc000
101679e98:	add	x3, x3, #0xdc8
101679e9c:	ldr	x8, [sp, #0xc8]
101679ea0:	str	x3, [x8]
101679ea4:	adrp	x27, 44089 ; 0x10c2b2000
101679ea8:	ldr	w3, [x27, #0x360]
101679eac:	cbz	w3, 0x101679ebc
101679eb0:	ldr	x11, [x8, #0x8]
101679eb4:	bl	0x100091de0
101679eb8:	stp	x0, x11, [x25]
101679ebc:	str	x0, [x8, #0x8]
101679ec0:	ldp	x0, x1, [sp, #0x140]
101679ec4:	orr	x2, xzr, #0x1
101679ec8:	mov	x3, xzr
101679ecc:	mov	x4, xzr
101679ed0:	mov	x5, xzr
101679ed4:	adrp	x6, 7894 ; 0x10354f000
101679ed8:	add	x6, x6, #0xfeb
101679edc:	mov	x7, #0x43
101679ee0:	mov	x9, x2
101679ee4:	mov	x10, x2
101679ee8:	bl	0x10025ade0
101679eec:	ldp	x0, x1, [sp, #0x138]
101679ef0:	ldp	x2, x3, [sp, #0x148]
101679ef4:	ldr	x4, [sp, #0xb0]
101679ef8:	bl	0x101681cc0
101679efc:	cbnz	x0, 0x101679f84
101679f00:	ldp	x0, x1, [sp, #0x138]
101679f04:	ldp	x2, x3, [sp, #0x148]
101679f08:	ldr	x4, [sp, #0xb0]
101679f0c:	bl	0x101681ef0
101679f10:	cbnz	x0, 0x101679f60
101679f14:	ldr	x2, [sp, #0x170]
101679f18:	cmp	x2, #0x2
101679f1c:	b.hi	0x101679f34
101679f20:	add	x10, sp, #0xf0
101679f24:	stp	xzr, xzr, [x10]
101679f28:	stp	xzr, xzr, [x10, #0x10]
101679f2c:	add	x0, sp, #0xf0
101679f30:	b	0x101679f48
101679f34:	adrp	x0, 28035 ; 0x1083fc000
101679f38:	add	x0, x0, #0xdc8
101679f3c:	mov	x1, xzr
101679f40:	bl	0x10008c5b0
101679f44:	ldr	x2, [sp, #0x170]
101679f48:	ldr	x10, [sp, #0x168]
101679f4c:	mov	x1, x2
101679f50:	mov	x3, xzr
101679f54:	mov	x4, x1
101679f58:	mov	x5, xzr
101679f5c:	b	0x10167a048
101679f60:	stp	x0, x1, [sp, #0x98]
101679f64:	strb	wzr, [sp, #0x5f]
101679f68:	ldr	x26, [sp, #0x120]
101679f6c:	ldr	x0, [x26]
101679f70:	blr	x0
101679f74:	ldp	x0, x1, [sp, #0x98]
101679f78:	ldp	x29, x30, [sp, #-0x8]
101679f7c:	add	sp, sp, #0x130
101679f80:	ret
101679f84:	stp	x0, x1, [sp, #0x98]
101679f88:	strb	wzr, [sp, #0x5f]
101679f8c:	ldr	x26, [sp, #0x120]
101679f90:	ldr	x0, [x26]
101679f94:	blr	x0
101679f98:	ldp	x0, x1, [sp, #0x98]
101679f9c:	ldp	x29, x30, [sp, #-0x8]
101679fa0:	add	sp, sp, #0x130
101679fa4:	ret
101679fa8:	stp	xzr, xzr, [sp, #0x98]
101679fac:	strb	wzr, [sp, #0x5f]
101679fb0:	ldr	x26, [sp, #0x120]
101679fb4:	ldr	x0, [x26]
101679fb8:	blr	x0
101679fbc:	ldp	x0, x1, [sp, #0x98]
101679fc0:	ldp	x29, x30, [sp, #-0x8]
101679fc4:	add	sp, sp, #0x130
101679fc8:	ret
101679fcc:	str	x1, [sp, #0x78]
101679fd0:	str	x2, [sp, #0xb8]
101679fd4:	adrp	x27, 43750 ; 0x10c15f000
101679fd8:	add	x27, x27, #0x9e0
101679fdc:	ldp	x4, x3, [x27]
101679fe0:	mov	x0, x1
101679fe4:	mov	x1, x2
101679fe8:	mov	x2, x4
101679fec:	bl	0x100099120
101679ff0:	tbz	w0, #0x0, 0x10167a00c
101679ff4:	stp	xzr, xzr, [sp, #0x98]
101679ff8:	mov	x0, xzr
101679ffc:	mov	x1, xzr
10167a000:	ldp	x29, x30, [sp, #-0x8]
10167a004:	add	sp, sp, #0x130
10167a008:	ret
10167a00c:	ldr	x0, [sp, #0x78]
10167a010:	ldr	x1, [sp, #0xb8]
10167a014:	stp	x0, x1, [sp, #0x98]
10167a018:	ldp	x29, x30, [sp, #-0x8]
10167a01c:	add	sp, sp, #0x130
10167a020:	ret
10167a024:	str	x0, [x6]
10167a028:	ldr	x6, [sp, #0xc0]
10167a02c:	add	x10, x6, #0x20
10167a030:	ldr	x6, [sp, #0x88]
10167a034:	sub	x6, x6, #0x1
10167a038:	mov	x0, x5
10167a03c:	mov	x5, x4
10167a040:	mov	x4, x2
10167a044:	mov	x2, x6
10167a048:	cmp	x2, #0x0
10167a04c:	b.le	0x10167a120
10167a050:	stp	x5, x4, [sp, #0x68]
10167a054:	str	x0, [sp, #0xa8]
10167a058:	str	x2, [sp, #0x88]
10167a05c:	strb	w3, [sp, #0x5e]
10167a060:	str	x10, [sp, #0xc0]
10167a064:	ldp	x0, x1, [x10]
10167a068:	ldp	x2, x3, [x10, #0x10]
10167a06c:	add	x4, x5, #0x1
10167a070:	str	x4, [sp, #0x80]
10167a074:	bl	0x100993030
10167a078:	ldr	x2, [sp, #0x70]
10167a07c:	ldr	x4, [sp, #0x80]
10167a080:	cmp	x2, x4
10167a084:	b.lo	0x10167a094
10167a088:	ldr	x5, [sp, #0xa8]
10167a08c:	ldrb	w3, [sp, #0x5e]
10167a090:	b	0x10167a0f8
10167a094:	str	x0, [sp, #0x90]
10167a098:	str	x1, [sp, #0x60]
10167a09c:	cmp	x4, #0x2
10167a0a0:	b.gt	0x10167a0cc
10167a0a4:	ldrb	w3, [sp, #0x5e]
10167a0a8:	tbnz	w3, #0x0, 0x10167a0cc
10167a0ac:	ldr	x5, [sp, #0x68]
10167a0b0:	cbnz	x5, 0x10167a0cc
10167a0b4:	add	x5, sp, #0xd0
10167a0b8:	stp	xzr, xzr, [x5]
10167a0bc:	stp	xzr, xzr, [x5, #0x10]
10167a0c0:	orr	x2, xzr, #0x2
10167a0c4:	orr	x3, xzr, #0x1
10167a0c8:	b	0x10167a0f8
10167a0cc:	ldr	x0, [sp, #0xa8]
10167a0d0:	mov	x1, x4
10167a0d4:	orr	x3, xzr, #0x1
10167a0d8:	adrp	x4, 28034 ; 0x1083fc000
10167a0dc:	add	x4, x4, #0xdc8
10167a0e0:	bl	0x10008c680
10167a0e4:	mov	x4, x1
10167a0e8:	mov	x5, x0
10167a0ec:	ldrb	w3, [sp, #0x5e]
10167a0f0:	ldr	x0, [sp, #0x90]
10167a0f4:	ldr	x1, [sp, #0x60]
10167a0f8:	sub	x6, x4, #0x1
10167a0fc:	add	x6, x5, x6, lsl #4
10167a100:	str	x1, [x6, #0x8]
10167a104:	adrp	x27, 44088 ; 0x10c2b2000
10167a108:	ldr	w7, [x27, #0x360]
10167a10c:	cbz	w7, 0x10167a024
10167a110:	ldr	x7, [x6]
10167a114:	bl	0x100091de0
10167a118:	stp	x0, x7, [x25]
10167a11c:	b	0x10167a024
10167a120:	ldp	x1, x2, [sp, #0x140]
10167a124:	ldr	x3, [sp, #0x150]
10167a128:	mov	x6, x5
10167a12c:	mov	x7, x4
10167a130:	ldp	x8, x9, [sp, #0x180]
10167a134:	ldr	x4, [sp, #0xb0]
10167a138:	mov	x5, x0
10167a13c:	ldr	x0, [sp, #0x138]
10167a140:	bl	0x101682710
10167a144:	cbnz	x0, 0x10167a1f4
10167a148:	ldp	x0, x1, [sp, #0x138]
10167a14c:	ldp	x2, x3, [sp, #0x148]
10167a150:	ldr	x4, [sp, #0xb0]
10167a154:	ldp	x5, x6, [sp, #0x158]
10167a158:	ldp	x7, x8, [sp, #0x168]
10167a15c:	ldr	x9, [sp, #0x178]
10167a160:	bl	0x101684290
10167a164:	cbnz	x0, 0x10167a1d0
10167a168:	ldp	x0, x1, [sp, #0x138]
10167a16c:	ldp	x2, x3, [sp, #0x148]
10167a170:	ldr	x4, [sp, #0xb0]
10167a174:	bl	0x101686bc0
10167a178:	cbz	x0, 0x10167a1a0
10167a17c:	stp	x0, x1, [sp, #0x98]
10167a180:	strb	wzr, [sp, #0x5f]
10167a184:	ldr	x26, [sp, #0x120]
10167a188:	ldr	x0, [x26]
10167a18c:	blr	x0
10167a190:	ldp	x0, x1, [sp, #0x98]
10167a194:	ldp	x29, x30, [sp, #-0x8]
10167a198:	add	sp, sp, #0x130
10167a19c:	ret
10167a1a0:	ldr	x0, [sp, #0x150]
10167a1a4:	ldr	x1, [sp, #0xb0]
10167a1a8:	bl	0x101687690
10167a1ac:	stp	xzr, xzr, [sp, #0x98]
10167a1b0:	strb	wzr, [sp, #0x5f]
10167a1b4:	ldr	x26, [sp, #0x120]
10167a1b8:	ldr	x2, [x26]
10167a1bc:	blr	x2
10167a1c0:	ldp	x0, x1, [sp, #0x98]
10167a1c4:	ldp	x29, x30, [sp, #-0x8]
10167a1c8:	add	sp, sp, #0x130
10167a1cc:	ret
10167a1d0:	stp	x0, x1, [sp, #0x98]
10167a1d4:	strb	wzr, [sp, #0x5f]
10167a1d8:	ldr	x26, [sp, #0x120]
10167a1dc:	ldr	x0, [x26]
10167a1e0:	blr	x0
10167a1e4:	ldp	x0, x1, [sp, #0x98]
10167a1e8:	ldp	x29, x30, [sp, #-0x8]
10167a1ec:	add	sp, sp, #0x130
10167a1f0:	ret
10167a1f4:	stp	x0, x1, [sp, #0x98]
10167a1f8:	strb	wzr, [sp, #0x5f]
10167a1fc:	ldr	x26, [sp, #0x120]
10167a200:	ldr	x0, [x26]
10167a204:	blr	x0
10167a208:	ldp	x0, x1, [sp, #0x98]
10167a20c:	ldp	x29, x30, [sp, #-0x8]
10167a210:	add	sp, sp, #0x130
10167a214:	ret
10167a218:	bl	0x10004cdc0
10167a21c:	ldp	x0, x1, [sp, #0x98]
10167a220:	ldp	x29, x30, [sp, #-0x8]
10167a224:	add	sp, sp, #0x130
10167a228:	ret
10167a22c:	stp	x0, x1, [sp, #0x8]
10167a230:	stp	x2, x3, [sp, #0x18]
10167a234:	stp	x4, x5, [sp, #0x28]
10167a238:	stp	x6, x7, [sp, #0x38]
10167a23c:	stp	x8, x9, [sp, #0x48]
10167a240:	str	x10, [sp, #0x58]
10167a244:	mov	x3, x30
10167a248:	bl	0x10008fe50
10167a24c:	ldp	x0, x1, [sp, #0x8]
10167a250:	ldp	x2, x3, [sp, #0x18]
10167a254:	ldp	x4, x5, [sp, #0x28]
10167a258:	ldp	x6, x7, [sp, #0x38]
10167a25c:	ldp	x8, x9, [sp, #0x48]
10167a260:	ldr	x10, [sp, #0x58]
10167a264:	b	0x101679d60
10167a268:	udf	#0x0
10167a26c:	udf	#0x0

# ====== 0x10167a270  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).GetMcpSettings ======
10167a270:	ldr	x16, [x28, #0x10]
10167a274:	cmp	sp, x16
10167a278:	b.ls	0x10167a47c
10167a27c:	str	x30, [sp, #-0x50]!
10167a280:	stur	x29, [sp, #-0x8]
10167a284:	sub	x29, sp, #0x8
10167a288:	stp	x1, x2, [sp, #0x60]
10167a28c:	cbz	x0, 0x10167a2a4
10167a290:	str	x0, [sp, #0x58]
10167a294:	stp	x1, x2, [sp, #0x60]
10167a298:	ldp	x0, x1, [x0]
10167a29c:	bl	0x101679a80
10167a2a0:	tbz	w0, #0x0, 0x10167a2c8
10167a2a4:	adrp	x27, 43749 ; 0x10c15f000
10167a2a8:	add	x27, x27, #0x9e0
10167a2ac:	ldp	x3, x4, [x27]
10167a2b0:	orr	x0, xzr, #0x1
10167a2b4:	mov	x1, xzr
10167a2b8:	mov	x2, xzr
10167a2bc:	ldur	x29, [sp, #-0x8]
10167a2c0:	ldr	x30, [sp], #0x50
10167a2c4:	ret
10167a2c8:	ldr	x3, [sp, #0x58]
10167a2cc:	ldp	x3, x0, [x3]
10167a2d0:	ldr	x3, [x3, #0x18]
10167a2d4:	ldp	x1, x2, [sp, #0x60]
10167a2d8:	blr	x3
10167a2dc:	cbnz	x1, 0x10167a410
10167a2e0:	cbz	x0, 0x10167a2ec
10167a2e4:	ldr	x5, [x0, #0x10]
10167a2e8:	b	0x10167a2f0
10167a2ec:	mov	x5, xzr
10167a2f0:	cbz	x5, 0x10167a3f0
10167a2f4:	cbz	x0, 0x10167a300
10167a2f8:	ldr	x3, [x0, #0x10]
10167a2fc:	b	0x10167a304
10167a300:	mov	x3, xzr
10167a304:	cbz	x3, 0x10167a310
10167a308:	ldr	x3, [x3, #0x10]
10167a30c:	b	0x10167a314
10167a310:	mov	x3, xzr
10167a314:	cbz	x3, 0x10167a390
10167a318:	cbz	x0, 0x10167a324
10167a31c:	ldr	x2, [x0, #0x10]
10167a320:	b	0x10167a328
10167a324:	mov	x2, xzr
10167a328:	str	x0, [sp, #0x38]
10167a32c:	cbz	x2, 0x10167a338
10167a330:	ldr	x1, [x2, #0x10]
10167a334:	b	0x10167a33c
10167a338:	mov	x1, xzr
10167a33c:	adrp	x0, 30910 ; 0x108f38000
10167a340:	add	x0, x0, #0x688
10167a344:	bl	0x1004258f0
10167a348:	cbz	x3, 0x10167a384
10167a34c:	ldr	x0, [sp, #0x38]
10167a350:	cbz	x0, 0x10167a35c
10167a354:	ldr	x5, [x0, #0x10]
10167a358:	b	0x10167a360
10167a35c:	mov	x5, xzr
10167a360:	cbz	x5, 0x10167a36c
10167a364:	ldrb	w0, [x5, #0x8]
10167a368:	b	0x10167a370
10167a36c:	mov	x0, xzr
10167a370:	mov	x1, xzr
10167a374:	mov	x2, xzr
10167a378:	ldur	x29, [sp, #-0x8]
10167a37c:	ldr	x30, [sp], #0x50
10167a380:	ret
10167a384:	mov	x2, x0
10167a388:	ldr	x0, [sp, #0x38]
10167a38c:	b	0x10167a398
10167a390:	mov	x1, xzr
10167a394:	mov	x2, xzr
10167a398:	cbz	x0, 0x10167a3a4
10167a39c:	ldr	x3, [x0, #0x10]
10167a3a0:	b	0x10167a3a8
10167a3a4:	mov	x3, xzr
10167a3a8:	cbz	x3, 0x10167a3b4
10167a3ac:	ldrb	w3, [x3, #0x8]
10167a3b0:	b	0x10167a3b8
10167a3b4:	mov	x3, xzr
10167a3b8:	strb	w3, [sp, #0x2f]
10167a3bc:	mov	x0, xzr
10167a3c0:	mov	x3, x1
10167a3c4:	mov	x1, x2
10167a3c8:	mov	x2, x3
10167a3cc:	bl	0x10006c2e0
10167a3d0:	mov	x2, x1
10167a3d4:	mov	x3, xzr
10167a3d8:	mov	x4, xzr
10167a3dc:	mov	x1, x0
10167a3e0:	ldrb	w0, [sp, #0x2f]
10167a3e4:	ldur	x29, [sp, #-0x8]
10167a3e8:	ldr	x30, [sp], #0x50
10167a3ec:	ret
10167a3f0:	mov	x0, xzr
10167a3f4:	mov	x1, xzr
10167a3f8:	mov	x2, xzr
10167a3fc:	mov	x3, xzr
10167a400:	mov	x4, xzr
10167a404:	ldur	x29, [sp, #-0x8]
10167a408:	ldr	x30, [sp], #0x50
10167a40c:	ret
10167a410:	str	x2, [sp, #0x40]
10167a414:	str	x1, [sp, #0x30]
10167a418:	adrp	x27, 43749 ; 0x10c15f000
10167a41c:	add	x27, x27, #0x9e0
10167a420:	ldp	x4, x3, [x27]
10167a424:	mov	x0, x1
10167a428:	mov	x1, x2
10167a42c:	mov	x2, x4
10167a430:	bl	0x100099120
10167a434:	tbz	w0, #0x0, 0x10167a45c
10167a438:	adrp	x27, 43749 ; 0x10c15f000
10167a43c:	add	x27, x27, #0x9e0
10167a440:	ldp	x3, x4, [x27]
10167a444:	orr	x0, xzr, #0x1
10167a448:	mov	x1, xzr
10167a44c:	mov	x2, xzr
10167a450:	ldur	x29, [sp, #-0x8]
10167a454:	ldr	x30, [sp], #0x50
10167a458:	ret
10167a45c:	mov	x0, xzr
10167a460:	mov	x1, xzr
10167a464:	mov	x2, xzr
10167a468:	ldr	x3, [sp, #0x30]
10167a46c:	ldr	x4, [sp, #0x40]
10167a470:	ldur	x29, [sp, #-0x8]
10167a474:	ldr	x30, [sp], #0x50
10167a478:	ret
10167a47c:	stp	x0, x1, [sp, #0x8]
10167a480:	str	x2, [sp, #0x18]
10167a484:	mov	x3, x30
10167a488:	bl	0x10008fe50
10167a48c:	ldp	x0, x1, [sp, #0x8]
10167a490:	ldr	x2, [sp, #0x18]
10167a494:	b	0x10167a270
10167a498:	udf	#0x0
10167a49c:	udf	#0x0

# ====== 0x10167a4a0  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).IsMcpEnabled ======
10167a4a0:	ldr	x16, [x28, #0x10]
10167a4a4:	cmp	sp, x16
10167a4a8:	b.ls	0x10167a4d4
10167a4ac:	str	x30, [sp, #-0x30]!
10167a4b0:	stur	x29, [sp, #-0x8]
10167a4b4:	sub	x29, sp, #0x8
10167a4b8:	stp	x1, x2, [sp, #0x40]
10167a4bc:	bl	0x10167a270
10167a4c0:	mov	x1, x3
10167a4c4:	mov	x2, x4
10167a4c8:	ldur	x29, [sp, #-0x8]
10167a4cc:	ldr	x30, [sp], #0x30
10167a4d0:	ret
10167a4d4:	stp	x0, x1, [sp, #0x8]
10167a4d8:	str	x2, [sp, #0x18]
10167a4dc:	mov	x3, x30
10167a4e0:	bl	0x10008fe50
10167a4e4:	ldp	x0, x1, [sp, #0x8]
10167a4e8:	ldr	x2, [sp, #0x18]
10167a4ec:	b	0x10167a4a0

# ====== 0x10167a4f0  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).GetMcpAllowlist ======
10167a4f0:	ldr	x16, [x28, #0x10]
10167a4f4:	cmp	sp, x16
10167a4f8:	b.ls	0x10167a52c
10167a4fc:	str	x30, [sp, #-0x30]!
10167a500:	stur	x29, [sp, #-0x8]
10167a504:	sub	x29, sp, #0x8
10167a508:	stp	x1, x2, [sp, #0x40]
10167a50c:	bl	0x10167a270
10167a510:	mov	x0, x1
10167a514:	mov	x1, x2
10167a518:	mov	x2, x3
10167a51c:	mov	x3, x4
10167a520:	ldur	x29, [sp, #-0x8]
10167a524:	ldr	x30, [sp], #0x30
10167a528:	ret
10167a52c:	stp	x0, x1, [sp, #0x8]
10167a530:	str	x2, [sp, #0x18]
10167a534:	mov	x3, x30
10167a538:	bl	0x10008fe50
10167a53c:	ldp	x0, x1, [sp, #0x8]
10167a540:	ldr	x2, [sp, #0x18]
10167a544:	b	0x10167a4f0
10167a548:	udf	#0x0
10167a54c:	udf	#0x0

# ====== 0x10167a550  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).initializePermissionConfig ======
10167a550:	ldr	x16, [x28, #0x10]
10167a554:	cmp	sp, x16
10167a558:	b.ls	0x10167a798
10167a55c:	str	x30, [sp, #-0x40]!
10167a560:	stur	x29, [sp, #-0x8]
10167a564:	sub	x29, sp, #0x8
10167a568:	str	x1, [sp, #0x50]
10167a56c:	ldr	x3, [x1, #0x8]
10167a570:	cbnz	x3, 0x10167a5ac
10167a574:	adrp	x0, 30839 ; 0x108ef1000
10167a578:	add	x0, x0, #0xc08
10167a57c:	bl	0x100021410
10167a580:	adrp	x27, 44088 ; 0x10c2b2000
10167a584:	ldr	w1, [x27, #0x360]
10167a588:	cbnz	w1, 0x10167a594
10167a58c:	ldr	x3, [sp, #0x50]
10167a590:	b	0x10167a5a4
10167a594:	ldr	x3, [sp, #0x50]
10167a598:	ldr	x4, [x3, #0x8]
10167a59c:	bl	0x100091de0
10167a5a0:	stp	x0, x4, [x25]
10167a5a4:	str	x0, [x3, #0x8]
10167a5a8:	mov	x1, x3
10167a5ac:	ldr	x3, [x1, #0x8]
10167a5b0:	ldr	x3, [x3, #0x30]
10167a5b4:	cbnz	x3, 0x10167a5ec
10167a5b8:	adrp	x0, 30884 ; 0x108f1e000
10167a5bc:	add	x0, x0, #0x6a0
10167a5c0:	bl	0x100021410
10167a5c4:	ldr	x1, [sp, #0x50]
10167a5c8:	ldr	x2, [x1, #0x8]
10167a5cc:	ldrsb	x27, [x2]
10167a5d0:	adrp	x27, 44088 ; 0x10c2b2000
10167a5d4:	ldr	w3, [x27, #0x360]
10167a5d8:	cbz	w3, 0x10167a5e8
10167a5dc:	ldr	x3, [x2, #0x30]
10167a5e0:	bl	0x100091de0
10167a5e4:	stp	x0, x3, [x25]
10167a5e8:	str	x0, [x2, #0x30]
10167a5ec:	ldr	x3, [x1, #0x8]
10167a5f0:	ldr	x3, [x3, #0x30]
10167a5f4:	str	x3, [sp, #0x30]
10167a5f8:	ldr	x4, [x3, #0xb8]
10167a5fc:	cbnz	x4, 0x10167a63c
10167a600:	mov	x0, #0x48
10167a604:	adrp	x1, 30433 ; 0x108d5b000
10167a608:	add	x1, x1, #0x6e8
10167a60c:	orr	x2, xzr, #0x1
10167a610:	bl	0x100022e60
10167a614:	adrp	x27, 44088 ; 0x10c2b2000
10167a618:	ldr	w3, [x27, #0x360]
10167a61c:	cbnz	w3, 0x10167a628
10167a620:	ldr	x3, [sp, #0x30]
10167a624:	b	0x10167a638
10167a628:	ldr	x3, [sp, #0x30]
10167a62c:	ldr	x4, [x3, #0xb8]
10167a630:	bl	0x100091de0
10167a634:	stp	x0, x4, [x25]
10167a638:	str	x0, [x3, #0xb8]
10167a63c:	ldr	x4, [x3, #0xb8]
10167a640:	ldr	x4, [x4, #0x8]
10167a644:	cbnz	x4, 0x10167a684
10167a648:	mov	x0, #0x48
10167a64c:	adrp	x1, 30217 ; 0x108c83000
10167a650:	add	x1, x1, #0x28
10167a654:	orr	x2, xzr, #0x1
10167a658:	bl	0x100022e60
10167a65c:	ldr	x3, [sp, #0x30]
10167a660:	ldr	x4, [x3, #0xb8]
10167a664:	ldrsb	x27, [x4]
10167a668:	adrp	x27, 44088 ; 0x10c2b2000
10167a66c:	ldr	w5, [x27, #0x360]
10167a670:	cbz	w5, 0x10167a680
10167a674:	ldr	x1, [x4, #0x8]
10167a678:	bl	0x100091de0
10167a67c:	stp	x0, x1, [x25]
10167a680:	str	x0, [x4, #0x8]
10167a684:	ldr	x1, [x3, #0xb8]
10167a688:	ldr	x1, [x1, #0x10]
10167a68c:	cbnz	x1, 0x10167a6c8
10167a690:	adrp	x0, 30056 ; 0x108be2000
10167a694:	add	x0, x0, #0xec0
10167a698:	bl	0x100021410
10167a69c:	ldr	x1, [sp, #0x30]
10167a6a0:	ldr	x2, [x1, #0xb8]
10167a6a4:	ldrsb	x27, [x2]
10167a6a8:	adrp	x27, 44088 ; 0x10c2b2000
10167a6ac:	ldr	w3, [x27, #0x360]
10167a6b0:	cbz	w3, 0x10167a6c0
10167a6b4:	ldr	x3, [x2, #0x10]
10167a6b8:	bl	0x100091de0
10167a6bc:	stp	x0, x3, [x25]
10167a6c0:	str	x0, [x2, #0x10]
10167a6c4:	mov	x3, x1
10167a6c8:	ldr	x1, [x3, #0xb8]
10167a6cc:	ldr	x1, [x1, #0x18]
10167a6d0:	cbnz	x1, 0x10167a70c
10167a6d4:	adrp	x0, 30056 ; 0x108be2000
10167a6d8:	add	x0, x0, #0xec0
10167a6dc:	bl	0x100021410
10167a6e0:	ldr	x1, [sp, #0x30]
10167a6e4:	ldr	x2, [x1, #0xb8]
10167a6e8:	ldrsb	x27, [x2]
10167a6ec:	adrp	x27, 44088 ; 0x10c2b2000
10167a6f0:	ldr	w3, [x27, #0x360]
10167a6f4:	cbz	w3, 0x10167a704
10167a6f8:	ldr	x3, [x2, #0x18]
10167a6fc:	bl	0x100091de0
10167a700:	stp	x0, x3, [x25]
10167a704:	str	x0, [x2, #0x18]
10167a708:	mov	x3, x1
10167a70c:	ldr	x1, [x3, #0x28]
10167a710:	cbnz	x1, 0x10167a74c
10167a714:	adrp	x0, 30809 ; 0x108ed3000
10167a718:	add	x0, x0, #0x4e8
10167a71c:	bl	0x100021410
10167a720:	adrp	x27, 44088 ; 0x10c2b2000
10167a724:	ldr	w1, [x27, #0x360]
10167a728:	cbnz	w1, 0x10167a734
10167a72c:	ldr	x1, [sp, #0x30]
10167a730:	b	0x10167a744
10167a734:	ldr	x1, [sp, #0x30]
10167a738:	ldr	x2, [x1, #0x28]
10167a73c:	bl	0x100091de0
10167a740:	stp	x0, x2, [x25]
10167a744:	str	x0, [x1, #0x28]
10167a748:	mov	x3, x1
10167a74c:	ldr	x1, [x3, #0x28]
10167a750:	ldr	x1, [x1, #0x18]
10167a754:	cbnz	x1, 0x10167a78c
10167a758:	adrp	x0, 30555 ; 0x108dd5000
10167a75c:	add	x0, x0, #0x780
10167a760:	bl	0x100021410
10167a764:	ldr	x1, [sp, #0x30]
10167a768:	ldr	x1, [x1, #0x28]
10167a76c:	ldrsb	x27, [x1]
10167a770:	adrp	x27, 44088 ; 0x10c2b2000
10167a774:	ldr	w2, [x27, #0x360]
10167a778:	cbz	w2, 0x10167a788
10167a77c:	ldr	x2, [x1, #0x18]
10167a780:	bl	0x100091de0
10167a784:	stp	x0, x2, [x25]
10167a788:	str	x0, [x1, #0x18]
10167a78c:	ldur	x29, [sp, #-0x8]
10167a790:	ldr	x30, [sp], #0x40
10167a794:	ret
10167a798:	stp	x0, x1, [sp, #0x8]
10167a79c:	mov	x3, x30
10167a7a0:	bl	0x10008fe50
10167a7a4:	ldp	x0, x1, [sp, #0x8]
10167a7a8:	b	0x10167a550
10167a7ac:	udf	#0x0

# ====== 0x10167a7b0  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).ApplyPermissionModel ======
10167a7b0:	ldr	x16, [x28, #0x10]
10167a7b4:	cmp	sp, x16
10167a7b8:	b.ls	0x10167a890
10167a7bc:	str	x30, [sp, #-0x30]!
10167a7c0:	stur	x29, [sp, #-0x8]
10167a7c4:	sub	x29, sp, #0x8
10167a7c8:	stp	x1, x2, [sp, #0x40]
10167a7cc:	cbz	x0, 0x10167a7e8
10167a7d0:	str	x0, [sp, #0x38]
10167a7d4:	stp	x2, x3, [sp, #0x48]
10167a7d8:	str	x1, [sp, #0x40]
10167a7dc:	ldp	x0, x1, [x0]
10167a7e0:	bl	0x101679a80
10167a7e4:	tbz	w0, #0x0, 0x10167a7f4
10167a7e8:	ldur	x29, [sp, #-0x8]
10167a7ec:	ldr	x30, [sp], #0x30
10167a7f0:	ret
10167a7f4:	ldr	x3, [sp, #0x38]
10167a7f8:	ldp	x3, x0, [x3]
10167a7fc:	ldr	x3, [x3, #0x18]
10167a800:	ldp	x1, x2, [sp, #0x40]
10167a804:	blr	x3
10167a808:	adrp	x27, 43749 ; 0x10c15f000
10167a80c:	add	x27, x27, #0x9e0
10167a810:	ldp	x3, x4, [x27]
10167a814:	mov	x0, x1
10167a818:	mov	x1, x2
10167a81c:	mov	x2, x3
10167a820:	mov	x3, x4
10167a824:	bl	0x100099120
10167a828:	tbnz	w0, #0x0, 0x10167a884
10167a82c:	nop
10167a830:	ldr	x0, [sp, #0x50]
10167a834:	cbz	x0, 0x10167a840
10167a838:	ldr	x0, [x0, #0x8]
10167a83c:	b	0x10167a844
10167a840:	mov	x0, xzr
10167a844:	cbz	x0, 0x10167a850
10167a848:	ldr	x0, [x0, #0x30]
10167a84c:	b	0x10167a854
10167a850:	mov	x0, xzr
10167a854:	cbz	x0, 0x10167a860
10167a858:	ldr	x0, [x0, #0xb8]
10167a85c:	b	0x10167a864
10167a860:	mov	x0, xzr
10167a864:	cbz	x0, 0x10167a884
10167a868:	adrp	x27, 44088 ; 0x10c2b2000
10167a86c:	ldr	w1, [x27, #0x360]
10167a870:	cbz	w1, 0x10167a880
10167a874:	ldr	x1, [x0, #0x28]
10167a878:	bl	0x100091dd0
10167a87c:	str	x1, [x25]
10167a880:	str	xzr, [x0, #0x28]
10167a884:	ldur	x29, [sp, #-0x8]
10167a888:	ldr	x30, [sp], #0x30
10167a88c:	ret
10167a890:	stp	x0, x1, [sp, #0x8]
10167a894:	stp	x2, x3, [sp, #0x18]
10167a898:	mov	x3, x30
10167a89c:	bl	0x10008fe50
10167a8a0:	ldp	x0, x1, [sp, #0x8]
10167a8a4:	ldp	x2, x3, [sp, #0x18]
10167a8a8:	b	0x10167a7b0
10167a8ac:	udf	#0x0

# ====== 0x10167a8b0  google3/third_party/jetski/admin_controls/admincontrols.keepAutoAdjudicatorOff ======
10167a8b0:	ldr	x16, [x28, #0x10]
10167a8b4:	cmp	sp, x16
10167a8b8:	b.ls	0x10167a9ec
10167a8bc:	str	x30, [sp, #-0x50]!
10167a8c0:	stur	x29, [sp, #-0x8]
10167a8c4:	sub	x29, sp, #0x8
10167a8c8:	cbz	x0, 0x10167a8d4
10167a8cc:	ldr	x3, [x0, #0x8]
10167a8d0:	b	0x10167a8d8
10167a8d4:	mov	x3, xzr
10167a8d8:	cbz	x3, 0x10167a8e4
10167a8dc:	ldr	x3, [x3, #0x30]
10167a8e0:	b	0x10167a8e8
10167a8e4:	mov	x3, xzr
10167a8e8:	cbz	x3, 0x10167a8f4
10167a8ec:	ldr	x4, [x3, #0xb8]
10167a8f0:	b	0x10167a8f8
10167a8f4:	mov	x4, xzr
10167a8f8:	cbz	x4, 0x10167a90c
10167a8fc:	ldr	x5, [x4, #0x30]
10167a900:	cbz	x5, 0x10167a90c
10167a904:	ldrsw	x5, [x5]
10167a908:	b	0x10167a910
10167a90c:	mov	x5, xzr
10167a910:	cmp	w5, #0x3
10167a914:	b.ls	0x10167a9e0
10167a918:	cbz	x3, 0x10167a924
10167a91c:	ldr	x3, [x3, #0x28]
10167a920:	b	0x10167a928
10167a924:	mov	x3, xzr
10167a928:	cbz	x3, 0x10167a934
10167a92c:	ldr	x5, [x3, #0x18]
10167a930:	b	0x10167a938
10167a934:	mov	x5, xzr
10167a938:	cbz	x5, 0x10167a944
10167a93c:	ldrsw	x5, [x5, #0xb8]
10167a940:	b	0x10167a948
10167a944:	mov	x5, xzr
10167a948:	str	x4, [sp, #0x40]
10167a94c:	cmp	w5, #0x2
10167a950:	b.ne	0x10167a95c
10167a954:	orr	x0, xzr, #0x6
10167a958:	b	0x10167a984
10167a95c:	cbz	x3, 0x10167a970
10167a960:	ldr	x3, [x3, #0x88]
10167a964:	cbz	x3, 0x10167a970
10167a968:	ldrb	w3, [x3]
10167a96c:	tbnz	w3, #0x0, 0x10167a980
10167a970:	cmp	w5, #0x3
10167a974:	b.ne	0x10167a980
10167a978:	orr	x0, xzr, #0x3
10167a97c:	b	0x10167a984
10167a980:	orr	x0, xzr, #0x1
10167a984:	str	w0, [sp, #0x3c]
10167a988:	orr	x0, xzr, #0x4
10167a98c:	adrp	x1, 28962 ; 0x10879c000
10167a990:	add	x1, x1, #0x870
10167a994:	orr	x2, xzr, #0x1
10167a998:	bl	0x100023230
10167a99c:	ldrsw	x3, [sp, #0x3c]
10167a9a0:	cmp	w3, #0x6
10167a9a4:	orr	x4, xzr, #0x1
10167a9a8:	csel	x3, x4, x3, eq
10167a9ac:	str	w3, [x0]
10167a9b0:	ldr	x3, [sp, #0x40]
10167a9b4:	ldrsb	x27, [x3]
10167a9b8:	adrp	x27, 44088 ; 0x10c2b2000
10167a9bc:	ldr	w4, [x27, #0x360]
10167a9c0:	cbz	w4, 0x10167a9d0
10167a9c4:	ldr	x1, [x3, #0x30]
10167a9c8:	bl	0x100091de0
10167a9cc:	stp	x0, x1, [x25]
10167a9d0:	str	x0, [x3, #0x30]
10167a9d4:	ldur	x29, [sp, #-0x8]
10167a9d8:	ldr	x30, [sp], #0x50
10167a9dc:	ret
10167a9e0:	ldur	x29, [sp, #-0x8]
10167a9e4:	ldr	x30, [sp], #0x50
10167a9e8:	ret
10167a9ec:	str	x0, [sp, #0x8]
10167a9f0:	mov	x3, x30
10167a9f4:	bl	0x10008fe50
10167a9f8:	ldr	x0, [sp, #0x8]
10167a9fc:	b	0x10167a8b0

# ====== 0x10167aa00  google3/third_party/jetski/admin_controls/admincontrols.(*AdminSettings).IsGatewayEnabled ======
10167aa00:	cbz	x0, 0x10167aa24
10167aa04:	ldr	x1, [x0, #0x18]
10167aa08:	cbz	x1, 0x10167aa1c
10167aa0c:	ldr	x1, [x1]
10167aa10:	cbz	x1, 0x10167aa1c
10167aa14:	ldrb	w0, [x1]
10167aa18:	b	0x10167aa28
10167aa1c:	mov	x0, xzr
10167aa20:	b	0x10167aa28
10167aa24:	mov	x0, xzr
10167aa28:	ret
10167aa2c:	udf	#0x0

# ====== 0x10167aa30  google3/third_party/jetski/admin_controls/admincontrols.(*AdminSettings).AdminFileSetsModels ======
10167aa30:	cbz	x0, 0x10167aa3c
10167aa34:	ldrb	w0, [x0, #0x48]
10167aa38:	b	0x10167aa40
10167aa3c:	mov	x0, xzr
10167aa40:	ret
10167aa44:	udf	#0x0
10167aa48:	udf	#0x0
10167aa4c:	udf	#0x0

# ====== 0x10167aa50  google3/third_party/jetski/admin_controls/admincontrols.(*AdminSettings).HasGovernanceControls ======
10167aa50:	cbz	x0, 0x10167ab04
10167aa54:	ldr	x1, [x0, #0x28]
10167aa58:	cbz	x1, 0x10167aa64
10167aa5c:	ldr	x1, [x1, #0x8]
10167aa60:	cbnz	x1, 0x10167aaa8
10167aa64:	ldr	x1, [x0, #0x30]
10167aa68:	cbz	x1, 0x10167aa84
10167aa6c:	ldr	x2, [x1]
10167aa70:	cbnz	x2, 0x10167aaa8
10167aa74:	ldr	x2, [x1, #0x10]
10167aa78:	cbnz	x2, 0x10167aaa8
10167aa7c:	ldr	x1, [x1, #0x20]
10167aa80:	cbnz	x1, 0x10167aaa8
10167aa84:	ldr	x1, [x0, #0x38]
10167aa88:	cbz	x1, 0x10167aab0
10167aa8c:	ldp	x1, x2, [x1]
10167aa90:	cbnz	x1, 0x10167aaa8
10167aa94:	cbz	x2, 0x10167aaa0
10167aa98:	ldr	x1, [x2]
10167aa9c:	b	0x10167aaa4
10167aaa0:	mov	x1, xzr
10167aaa4:	cbz	x1, 0x10167aab0
10167aaa8:	orr	x0, xzr, #0x1
10167aaac:	b	0x10167ab00
10167aab0:	ldr	x1, [x0, #0x40]
10167aab4:	cbz	x1, 0x10167aaf8
10167aab8:	ldr	x2, [x1, #0x8]
10167aabc:	cbz	x2, 0x10167aadc
10167aac0:	ldp	x2, x3, [x2]
10167aac4:	cbz	x2, 0x10167aad0
10167aac8:	orr	x2, xzr, #0x1
10167aacc:	b	0x10167aae0
10167aad0:	cmp	x3, #0x0
10167aad4:	cset	x2, ne
10167aad8:	b	0x10167aae0
10167aadc:	mov	x2, xzr
10167aae0:	ldr	x1, [x1]
10167aae4:	cbz	x1, 0x10167aaf0
10167aae8:	mov	x1, xzr
10167aaec:	b	0x10167aafc
10167aaf0:	eor	x1, x2, #0x1
10167aaf4:	b	0x10167aafc
10167aaf8:	orr	x1, xzr, #0x1
10167aafc:	eor	x0, x1, #0x1
10167ab00:	ret
10167ab04:	mov	x0, xzr
10167ab08:	ret
10167ab0c:	udf	#0x0

# ====== 0x10167ab10  google3/third_party/jetski/admin_controls/admincontrols.(*AdminSettings).HasPolicyControls ======
10167ab10:	ldr	x16, [x28, #0x10]
10167ab14:	cmp	sp, x16
10167ab18:	b.ls	0x10167ab38
10167ab1c:	str	x30, [sp, #-0x20]!
10167ab20:	stur	x29, [sp, #-0x8]
10167ab24:	sub	x29, sp, #0x8
10167ab28:	bl	0x10167aa50
10167ab2c:	ldur	x29, [sp, #-0x8]
10167ab30:	ldr	x30, [sp], #0x20
10167ab34:	ret
10167ab38:	str	x0, [sp, #0x8]
10167ab3c:	mov	x3, x30
10167ab40:	bl	0x10008fe50
10167ab44:	ldr	x0, [sp, #0x8]
10167ab48:	b	0x10167ab10
10167ab4c:	udf	#0x0

# ====== 0x10167ab50  google3/third_party/jetski/admin_controls/admincontrols.(*AdminSettings).EffectivePermissionPreset ======
10167ab50:	ldr	x16, [x28, #0x10]
10167ab54:	cmp	sp, x16
10167ab58:	b.ls	0x10167ac78
10167ab5c:	str	x30, [sp, #-0x20]!
10167ab60:	stur	x29, [sp, #-0x8]
10167ab64:	sub	x29, sp, #0x8
10167ab68:	str	x0, [sp, #0x28]
10167ab6c:	bl	0x10167aa50
10167ab70:	tbz	w0, #0x0, 0x10167ac68
10167ab74:	ldr	x1, [sp, #0x28]
10167ab78:	ldr	x1, [x1, #0x28]
10167ab7c:	cbz	x1, 0x10167ac58
10167ab80:	ldp	x1, x2, [x1]
10167ab84:	cbz	x2, 0x10167ac58
10167ab88:	cmp	x2, #0x5
10167ab8c:	b.ne	0x10167abb8
10167ab90:	ldr	w2, [x1]
10167ab94:	mov	x3, #0x7574
10167ab98:	movk	x3, #0x6272, lsl #16
10167ab9c:	cmp	w2, w3
10167aba0:	b.ne	0x10167ac48
10167aba4:	ldrb	w1, [x1, #0x4]
10167aba8:	cmp	w1, #0x6f
10167abac:	b.ne	0x10167ac48
10167abb0:	orr	x0, xzr, #0x3
10167abb4:	b	0x10167ac4c
10167abb8:	cmp	x2, #0x7
10167abbc:	b.ne	0x10167abf8
10167abc0:	ldr	w2, [x1]
10167abc4:	mov	x3, #0x6564
10167abc8:	movk	x3, #0x6166, lsl #16
10167abcc:	cmp	w2, w3
10167abd0:	b.ne	0x10167ac48
10167abd4:	ldrh	w2, [x1, #0x4]
10167abd8:	mov	x3, #0x6c75
10167abdc:	cmp	w2, w3
10167abe0:	b.ne	0x10167ac48
10167abe4:	ldrb	w1, [x1, #0x6]
10167abe8:	cmp	w1, #0x74
10167abec:	b.ne	0x10167ac48
10167abf0:	orr	x0, xzr, #0x1
10167abf4:	b	0x10167ac4c
10167abf8:	cmp	x2, #0xe
10167abfc:	b.ne	0x10167ac48
10167ac00:	ldr	x2, [x1]
10167ac04:	mov	x3, #0x6572
10167ac08:	movk	x3, #0x7571, lsl #16
10167ac0c:	movk	x3, #0x7365, lsl #32
10167ac10:	movk	x3, #0x5f74, lsl #48
10167ac14:	cmp	x2, x3
10167ac18:	b.ne	0x10167ac48
10167ac1c:	ldr	w2, [x1, #0x8]
10167ac20:	mov	x3, #0x6572
10167ac24:	movk	x3, #0x6976, lsl #16
10167ac28:	cmp	w2, w3
10167ac2c:	b.ne	0x10167ac48
10167ac30:	ldrh	w1, [x1, #0xc]
10167ac34:	mov	x2, #0x7765
10167ac38:	cmp	w1, w2
10167ac3c:	b.ne	0x10167ac48
10167ac40:	orr	x0, xzr, #0x2
10167ac44:	b	0x10167ac4c
10167ac48:	mov	x0, xzr
10167ac4c:	ldur	x29, [sp, #-0x8]
10167ac50:	ldr	x30, [sp], #0x20
10167ac54:	ret
10167ac58:	orr	x0, xzr, #0x3
10167ac5c:	ldur	x29, [sp, #-0x8]
10167ac60:	ldr	x30, [sp], #0x20
10167ac64:	ret
10167ac68:	mov	x0, xzr
10167ac6c:	ldur	x29, [sp, #-0x8]
10167ac70:	ldr	x30, [sp], #0x20
10167ac74:	ret
10167ac78:	str	x0, [sp, #0x8]
10167ac7c:	mov	x3, x30
10167ac80:	bl	0x10008fe50
10167ac84:	ldr	x0, [sp, #0x8]
10167ac88:	b	0x10167ab50
10167ac8c:	udf	#0x0

# ====== 0x10167ac90  google3/third_party/jetski/admin_controls/admincontrols.(*GatewayConfig).HasClientCertificate ======
10167ac90:	cbz	x0, 0x10167acb4
10167ac94:	ldr	x1, [x0, #0x50]
10167ac98:	cbz	x1, 0x10167aca4
10167ac9c:	orr	x0, xzr, #0x1
10167aca0:	b	0x10167acb8
10167aca4:	ldr	x1, [x0, #0x60]
10167aca8:	cmp	x1, #0x0
10167acac:	cset	x0, ne
10167acb0:	b	0x10167acb8
10167acb4:	mov	x0, xzr
10167acb8:	ret
10167acbc:	udf	#0x0

# ====== 0x10167acc0  google3/third_party/jetski/admin_controls/admincontrols.(*GatewayConfig).IsEnabled ======
10167acc0:	cbz	x0, 0x10167acd4
10167acc4:	ldr	x1, [x0]
10167acc8:	cbz	x1, 0x10167acd4
10167accc:	ldrb	w0, [x1]
10167acd0:	b	0x10167acd8
10167acd4:	mov	x0, xzr
10167acd8:	ret
10167acdc:	udf	#0x0

# ====== 0x10167ace0  google3/third_party/jetski/admin_controls/admincontrols.(*GatewayConfig).IsRouteWebFetch ======
10167ace0:	cbz	x0, 0x10167acf4
10167ace4:	ldr	x1, [x0, #0x40]
10167ace8:	cbz	x1, 0x10167acf4
10167acec:	ldrb	w0, [x1]
10167acf0:	b	0x10167acf8
10167acf4:	mov	x0, xzr
10167acf8:	ret
10167acfc:	udf	#0x0

# ====== 0x10167ad00  google3/third_party/jetski/admin_controls/admincontrols.(*TieredModelConfig).ApplyToProto ======
10167ad00:	ldr	x16, [x28, #0x10]
10167ad04:	sub	x17, sp, #0x10
10167ad08:	cmp	x17, x16
10167ad0c:	b.ls	0x10167af2c
10167ad10:	str	x30, [sp, #-0x90]!
10167ad14:	stur	x29, [sp, #-0x8]
10167ad18:	sub	x29, sp, #0x8
10167ad1c:	cbz	x0, 0x10167af1c
10167ad20:	cbz	x1, 0x10167af1c
10167ad24:	stp	x0, x1, [sp, #0x98]
10167ad28:	ldp	x5, x3, [x0]
10167ad2c:	cbz	x3, 0x10167adc4
10167ad30:	cbnz	x5, 0x10167ad44
10167ad34:	mov	x2, xzr
10167ad38:	mov	x4, xzr
10167ad3c:	mov	x5, xzr
10167ad40:	b	0x10167ada4
10167ad44:	str	x5, [sp, #0x80]
10167ad48:	str	x3, [sp, #0x60]
10167ad4c:	adrp	x0, 44084 ; 0x10c2ae000
10167ad50:	add	x0, x0, #0x780
10167ad54:	mov	x1, x3
10167ad58:	mov	x2, xzr
10167ad5c:	adrp	x4, 28034 ; 0x1083fc000
10167ad60:	add	x4, x4, #0xdc8
10167ad64:	bl	0x10008c680
10167ad68:	str	x0, [sp, #0x78]
10167ad6c:	str	x1, [sp, #0x40]
10167ad70:	str	x2, [sp, #0x58]
10167ad74:	adrp	x5, 28034 ; 0x1083fc000
10167ad78:	add	x5, x5, #0xdc8
10167ad7c:	mov	x2, x1
10167ad80:	ldr	x3, [sp, #0x80]
10167ad84:	ldr	x4, [sp, #0x60]
10167ad88:	mov	x1, x0
10167ad8c:	mov	x0, x5
10167ad90:	bl	0x100087cb0
10167ad94:	ldp	x0, x1, [sp, #0x98]
10167ad98:	ldp	x2, x3, [sp, #0x58]
10167ad9c:	ldr	x4, [sp, #0x40]
10167ada0:	ldr	x5, [sp, #0x78]
10167ada4:	stp	x4, x2, [x1, #0x10]
10167ada8:	adrp	x27, 44088 ; 0x10c2b2000
10167adac:	ldr	w6, [x27, #0x360]
10167adb0:	cbz	w6, 0x10167adc0
10167adb4:	ldr	x6, [x1, #0x8]
10167adb8:	bl	0x100091de0
10167adbc:	stp	x5, x6, [x25]
10167adc0:	str	x5, [x1, #0x8]
10167adc4:	cmp	x3, #0x0
10167adc8:	cset	x5, ne
10167adcc:	ldp	x6, x3, [x0, #0x18]
10167add0:	cbz	x3, 0x10167ae6c
10167add4:	cbnz	x6, 0x10167ade8
10167add8:	mov	x2, xzr
10167addc:	mov	x3, xzr
10167ade0:	mov	x4, xzr
10167ade4:	b	0x10167ae48
10167ade8:	str	x3, [sp, #0x60]
10167adec:	str	x6, [sp, #0x80]
10167adf0:	adrp	x0, 44084 ; 0x10c2ae000
10167adf4:	add	x0, x0, #0x780
10167adf8:	mov	x1, x3
10167adfc:	mov	x2, xzr
10167ae00:	adrp	x4, 28034 ; 0x1083fc000
10167ae04:	add	x4, x4, #0xdc8
10167ae08:	bl	0x10008c680
10167ae0c:	str	x0, [sp, #0x70]
10167ae10:	str	x1, [sp, #0x38]
10167ae14:	str	x2, [sp, #0x50]
10167ae18:	adrp	x5, 28034 ; 0x1083fc000
10167ae1c:	add	x5, x5, #0xdc8
10167ae20:	mov	x2, x1
10167ae24:	ldr	x3, [sp, #0x80]
10167ae28:	ldr	x4, [sp, #0x60]
10167ae2c:	mov	x1, x0
10167ae30:	mov	x0, x5
10167ae34:	bl	0x100087cb0
10167ae38:	ldp	x0, x1, [sp, #0x98]
10167ae3c:	ldr	x2, [sp, #0x38]
10167ae40:	ldr	x3, [sp, #0x50]
10167ae44:	ldr	x4, [sp, #0x70]
10167ae48:	stp	x2, x3, [x1, #0x28]
10167ae4c:	adrp	x27, 44088 ; 0x10c2b2000
10167ae50:	ldr	w5, [x27, #0x360]
10167ae54:	cbz	w5, 0x10167ae64
10167ae58:	ldr	x5, [x1, #0x20]
10167ae5c:	bl	0x100091de0
10167ae60:	stp	x4, x5, [x25]
10167ae64:	str	x4, [x1, #0x20]
10167ae68:	orr	x5, xzr, #0x1
10167ae6c:	ldp	x6, x3, [x0, #0x30]
10167ae70:	cbz	x3, 0x10167af0c
10167ae74:	cbnz	x6, 0x10167ae88
10167ae78:	mov	x0, xzr
10167ae7c:	mov	x2, xzr
10167ae80:	mov	x3, xzr
10167ae84:	b	0x10167aee8
10167ae88:	str	x6, [sp, #0x80]
10167ae8c:	str	x3, [sp, #0x60]
10167ae90:	adrp	x0, 44084 ; 0x10c2ae000
10167ae94:	add	x0, x0, #0x780
10167ae98:	mov	x1, x3
10167ae9c:	mov	x2, xzr
10167aea0:	adrp	x4, 28034 ; 0x1083fc000
10167aea4:	add	x4, x4, #0xdc8
10167aea8:	bl	0x10008c680
10167aeac:	str	x0, [sp, #0x68]
10167aeb0:	str	x1, [sp, #0x30]
10167aeb4:	str	x2, [sp, #0x48]
10167aeb8:	adrp	x5, 28034 ; 0x1083fc000
10167aebc:	add	x5, x5, #0xdc8
10167aec0:	mov	x2, x1
10167aec4:	ldr	x3, [sp, #0x80]
10167aec8:	ldr	x4, [sp, #0x60]
10167aecc:	mov	x1, x0
10167aed0:	mov	x0, x5
10167aed4:	bl	0x100087cb0
10167aed8:	ldr	x1, [sp, #0xa0]
10167aedc:	ldr	x0, [sp, #0x30]
10167aee0:	ldr	x2, [sp, #0x48]
10167aee4:	ldr	x3, [sp, #0x68]
10167aee8:	stp	x0, x2, [x1, #0x40]
10167aeec:	adrp	x27, 44088 ; 0x10c2b2000
10167aef0:	ldr	w2, [x27, #0x360]
10167aef4:	cbz	w2, 0x10167af04
10167aef8:	ldr	x2, [x1, #0x38]
10167aefc:	bl	0x100091de0
10167af00:	stp	x3, x2, [x25]
10167af04:	str	x3, [x1, #0x38]
10167af08:	orr	x5, xzr, #0x1
10167af0c:	mov	x0, x5
10167af10:	ldur	x29, [sp, #-0x8]
10167af14:	ldr	x30, [sp], #0x90
10167af18:	ret
10167af1c:	mov	x0, xzr
10167af20:	ldur	x29, [sp, #-0x8]
10167af24:	ldr	x30, [sp], #0x90
10167af28:	ret
10167af2c:	stp	x0, x1, [sp, #0x8]
10167af30:	mov	x3, x30
10167af34:	bl	0x10008fe50
10167af38:	ldp	x0, x1, [sp, #0x8]
10167af3c:	b	0x10167ad00

# ====== 0x10167af40  google3/third_party/jetski/admin_controls/admincontrols.(*TieredModelConfig).ToProto ======
10167af40:	ldr	x16, [x28, #0x10]
10167af44:	cmp	sp, x16
10167af48:	b.ls	0x10167af9c
10167af4c:	str	x30, [sp, #-0x30]!
10167af50:	stur	x29, [sp, #-0x8]
10167af54:	sub	x29, sp, #0x8
10167af58:	cbz	x0, 0x10167af8c
10167af5c:	str	x0, [sp, #0x38]
10167af60:	adrp	x0, 30075 ; 0x108bf5000
10167af64:	add	x0, x0, #0xac0
10167af68:	bl	0x100021410
10167af6c:	str	x0, [sp, #0x20]
10167af70:	mov	x1, x0
10167af74:	ldr	x0, [sp, #0x38]
10167af78:	bl	0x10167ad00
10167af7c:	ldr	x0, [sp, #0x20]
10167af80:	ldur	x29, [sp, #-0x8]
10167af84:	ldr	x30, [sp], #0x30
10167af88:	ret
10167af8c:	mov	x0, xzr
10167af90:	ldur	x29, [sp, #-0x8]
10167af94:	ldr	x30, [sp], #0x30
10167af98:	ret
10167af9c:	str	x0, [sp, #0x8]
10167afa0:	mov	x3, x30
10167afa4:	bl	0x10008fe50
10167afa8:	ldr	x0, [sp, #0x8]
10167afac:	b	0x10167af40

# ====== 0x10167afb0  google3/third_party/jetski/admin_controls/admincontrols.(*ModelEntry).ApplyToModelDetails ======
10167afb0:	ldr	x16, [x28, #0x10]
10167afb4:	sub	x17, sp, #0x40
10167afb8:	cmp	x17, x16
10167afbc:	b.ls	0x10167b364
10167afc0:	str	x30, [sp, #-0xc0]!
10167afc4:	stur	x29, [sp, #-0x8]
10167afc8:	sub	x29, sp, #0x8
10167afcc:	cbz	x0, 0x10167b28c
10167afd0:	cbz	x1, 0x10167b28c
10167afd4:	stp	x0, x1, [sp, #0xc8]
10167afd8:	ldp	x0, x1, [x0]
10167afdc:	bl	0x100132910
10167afe0:	str	x1, [sp, #0x30]
10167afe4:	str	x0, [sp, #0x48]
10167afe8:	nop
10167afec:	cmp	x1, #0x7
10167aff0:	b.lt	0x10167b040
10167aff4:	ldrsw	x2, [x0]
10167aff8:	ldursw	x3, [x0, #0x3]
10167affc:	mov	x4, #0x6c65
10167b000:	movk	x4, #0x2f73, lsl #16
10167b004:	cmp	w3, w4
10167b008:	cset	x3, eq
10167b00c:	mov	x4, #0x6f6d
10167b010:	movk	x4, #0x6564, lsl #16
10167b014:	cmp	w2, w4
10167b018:	cset	x2, eq
10167b01c:	and	x2, x2, x3
10167b020:	tbz	w2, #0x0, 0x10167b040
10167b024:	sub	x2, x1, #0x7
10167b028:	neg	x3, x2
10167b02c:	asr	x3, x3, #63
10167b030:	and	x3, x3, #0x7
10167b034:	add	x3, x0, x3
10167b038:	mov	x1, x2
10167b03c:	mov	x0, x3
10167b040:	str	x0, [sp, #0x40]
10167b044:	str	x1, [sp, #0x28]
10167b048:	ldr	x2, [sp, #0xc8]
10167b04c:	ldp	x0, x1, [x2, #0x10]
10167b050:	bl	0x100132910
10167b054:	cbz	x1, 0x10167b0d0
10167b058:	str	x1, [sp, #0x38]
10167b05c:	str	x0, [sp, #0x50]
10167b060:	ldr	x3, [sp, #0x30]
10167b064:	cmp	x1, x3
10167b068:	b.ne	0x10167b084
10167b06c:	mov	x2, x1
10167b070:	ldr	x1, [sp, #0x48]
10167b074:	bl	0x10000c320
10167b078:	tbnz	w0, #0x0, 0x10167b0d0
10167b07c:	ldr	x0, [sp, #0x50]
10167b080:	ldr	x1, [sp, #0x38]
10167b084:	ldr	x3, [sp, #0x28]
10167b088:	cmp	x1, x3
10167b08c:	b.ne	0x10167b0ac
10167b090:	mov	x2, x1
10167b094:	mov	x1, x0
10167b098:	ldr	x0, [sp, #0x40]
10167b09c:	bl	0x10000c320
10167b0a0:	tbnz	w0, #0x0, 0x10167b0d0
10167b0a4:	ldr	x0, [sp, #0x50]
10167b0a8:	ldr	x1, [sp, #0x38]
10167b0ac:	ldr	x2, [sp, #0xd0]
10167b0b0:	str	x1, [x2, #0x10]
10167b0b4:	adrp	x27, 44087 ; 0x10c2b2000
10167b0b8:	ldr	w3, [x27, #0x360]
10167b0bc:	cbz	w3, 0x10167b0cc
10167b0c0:	ldr	x3, [x2, #0x8]
10167b0c4:	bl	0x100091de0
10167b0c8:	stp	x0, x3, [x25]
10167b0cc:	str	x0, [x2, #0x8]
10167b0d0:	ldr	x2, [sp, #0xc8]
10167b0d4:	ldp	x0, x1, [x2, #0x20]
10167b0d8:	bl	0x100132910
10167b0dc:	cbz	x1, 0x10167b104
10167b0e0:	ldr	x2, [sp, #0xd0]
10167b0e4:	str	x1, [x2, #0x68]
10167b0e8:	adrp	x27, 44087 ; 0x10c2b2000
10167b0ec:	ldr	w3, [x27, #0x360]
10167b0f0:	cbz	w3, 0x10167b100
10167b0f4:	ldr	x3, [x2, #0x60]
10167b0f8:	bl	0x100091de0
10167b0fc:	stp	x0, x3, [x25]
10167b100:	str	x0, [x2, #0x60]
10167b104:	ldr	x2, [sp, #0xc8]
10167b108:	ldp	x0, x1, [x2, #0x30]
10167b10c:	bl	0x100132910
10167b110:	bl	0x100131420
10167b114:	adrp	x27, 44004 ; 0x10c25f000
10167b118:	ldr	x2, [x27, #0x800]
10167b11c:	mov	x3, x1
10167b120:	mov	x1, x2
10167b124:	mov	x2, x0
10167b128:	adrp	x0, 27365 ; 0x108160000
10167b12c:	add	x0, x0, #0x90
10167b130:	bl	0x10000aaa0
10167b134:	tbz	w1, #0x0, 0x10167b148
10167b138:	ldrsw	x3, [x0]
10167b13c:	ldr	x4, [sp, #0xd0]
10167b140:	str	w3, [x4, #0x78]
10167b144:	b	0x10167b14c
10167b148:	ldr	x4, [sp, #0xd0]
10167b14c:	ldr	x3, [sp, #0xc8]
10167b150:	ldr	x5, [x3, #0x40]
10167b154:	cmp	x5, #0x0
10167b158:	b.le	0x10167b174
10167b15c:	mov	x6, #0x7fffffff
10167b160:	cmp	x5, x6
10167b164:	mov	x6, #0x7fffffff
10167b168:	csel	x5, x6, x5, gt
10167b16c:	str	w5, [x4, #0x28]
10167b170:	b	0x10167b178
10167b174:	mov	x6, #0x7fffffff
10167b178:	ldr	x5, [x3, #0x48]
10167b17c:	cmp	x5, #0x0
10167b180:	b.le	0x10167b194
10167b184:	mov	x7, #0x7fffffff
10167b188:	cmp	x5, x7
10167b18c:	csel	x5, x6, x5, gt
10167b190:	str	w5, [x4, #0x2c]
10167b194:	ldp	x5, x7, [x3, #0x50]
10167b198:	cbz	x5, 0x10167b1a8
10167b19c:	ldrb	w5, [x5]
10167b1a0:	strb	w5, [x4, #0x19]
10167b1a4:	b	0x10167b1b4
10167b1a8:	cbz	x7, 0x10167b1b4
10167b1ac:	orr	x5, xzr, #0x1
10167b1b0:	strb	w5, [x4, #0x19]
10167b1b4:	ldr	x5, [x3, #0x58]
10167b1b8:	cbz	x5, 0x10167b1dc
10167b1bc:	mov	x7, #0x7fffffff
10167b1c0:	cmp	x5, x7
10167b1c4:	csel	x5, x6, x5, gt
10167b1c8:	mov	x6, #0x80000000
10167b1cc:	cmn	x5, x6
10167b1d0:	mov	x6, #-0x80000000
10167b1d4:	csel	x5, x6, x5, lt
10167b1d8:	str	w5, [x4, #0x1c]
10167b1dc:	ldr	x5, [x3, #0x60]
10167b1e0:	cbz	x5, 0x10167b1ec
10167b1e4:	ldrb	w5, [x5]
10167b1e8:	strb	w5, [x4, #0xe0]
10167b1ec:	ldr	x5, [x3, #0x68]
10167b1f0:	cbz	x5, 0x10167b1fc
10167b1f4:	ldr	x6, [x5]
10167b1f8:	b	0x10167b200
10167b1fc:	mov	x6, xzr
10167b200:	cmp	x6, #0x0
10167b204:	b.le	0x10167b25c
10167b208:	ldr	x6, [x4, #0xb8]
10167b20c:	cbnz	x6, 0x10167b25c
10167b210:	cbz	x5, 0x10167b21c
10167b214:	ldr	x1, [x5]
10167b218:	b	0x10167b220
10167b21c:	mov	x1, xzr
10167b220:	adrp	x0, 27364 ; 0x10815f000
10167b224:	add	x0, x0, #0x458
10167b228:	mov	x2, xzr
10167b22c:	bl	0x100087710
10167b230:	adrp	x27, 44087 ; 0x10c2b2000
10167b234:	ldr	w3, [x27, #0x360]
10167b238:	cbnz	w3, 0x10167b244
10167b23c:	ldr	x3, [sp, #0xd0]
10167b240:	b	0x10167b254
10167b244:	ldr	x3, [sp, #0xd0]
10167b248:	ldr	x4, [x3, #0xb8]
10167b24c:	bl	0x100091de0
10167b250:	stp	x0, x4, [x25]
10167b254:	str	x0, [x3, #0xb8]
10167b258:	ldr	x3, [sp, #0xc8]
10167b25c:	ldr	x1, [x3, #0x68]
10167b260:	add	x2, sp, #0x58
10167b264:	stp	xzr, xzr, [x2]
10167b268:	stp	xzr, xzr, [x2, #0x10]
10167b26c:	stp	xzr, xzr, [x2, #0x20]
10167b270:	stp	xzr, xzr, [x2, #0x30]
10167b274:	stp	xzr, xzr, [x2, #0x40]
10167b278:	stp	xzr, xzr, [x2, #0x50]
10167b27c:	adrp	x0, 27364 ; 0x10815f000
10167b280:	add	x0, x0, #0x458
10167b284:	bl	0x100025010
10167b288:	b	0x10167b2b4
10167b28c:	ldur	x29, [sp, #-0x8]
10167b290:	ldr	x30, [sp], #0xc0
10167b294:	ret
10167b298:	ldp	x1, x2, [x4]
10167b29c:	ldrb	w3, [x5]
10167b2a0:	ldr	x4, [sp, #0xd0]
10167b2a4:	ldr	x0, [x4, #0xb8]
10167b2a8:	bl	0x10167b380
10167b2ac:	add	x0, sp, #0x58
10167b2b0:	bl	0x100025080
10167b2b4:	ldp	x4, x5, [sp, #0x58]
10167b2b8:	cbnz	x4, 0x10167b298
10167b2bc:	ldr	x4, [sp, #0xc8]
10167b2c0:	ldr	x5, [x4, #0x70]
10167b2c4:	cbz	x5, 0x10167b2f8
10167b2c8:	ldrb	w6, [x5]
10167b2cc:	ldr	x7, [sp, #0xd0]
10167b2d0:	strb	w6, [x7, #0x18]
10167b2d4:	ldr	x0, [x7, #0xb8]
10167b2d8:	cbz	x0, 0x10167b2fc
10167b2dc:	ldrb	w3, [x5]
10167b2e0:	adrp	x1, 7295 ; 0x1032fa000
10167b2e4:	add	x1, x1, #0xfe7
10167b2e8:	orr	x2, xzr, #0x7
10167b2ec:	bl	0x10167b380
10167b2f0:	ldp	x4, x7, [sp, #0xc8]
10167b2f4:	b	0x10167b2fc
10167b2f8:	ldr	x7, [sp, #0xd0]
10167b2fc:	ldr	x5, [x4, #0x78]
10167b300:	cbz	x5, 0x10167b32c
10167b304:	ldrb	w6, [x5]
10167b308:	strb	w6, [x7, #0x8d]
10167b30c:	ldr	x0, [x7, #0xb8]
10167b310:	cbz	x0, 0x10167b32c
10167b314:	ldrb	w3, [x5]
10167b318:	adrp	x1, 7295 ; 0x1032fa000
10167b31c:	add	x1, x1, #0xfee
10167b320:	orr	x2, xzr, #0x7
10167b324:	bl	0x10167b380
10167b328:	ldp	x4, x7, [sp, #0xc8]
10167b32c:	ldr	x4, [x4, #0x80]
10167b330:	cbz	x4, 0x10167b358
10167b334:	ldrb	w5, [x4]
10167b338:	strb	w5, [x7, #0x8e]
10167b33c:	ldr	x0, [x7, #0xb8]
10167b340:	cbz	x0, 0x10167b358
10167b344:	ldrb	w3, [x4]
10167b348:	adrp	x1, 7481 ; 0x1033b4000
10167b34c:	add	x1, x1, #0x2a3
10167b350:	orr	x2, xzr, #0xf
10167b354:	bl	0x10167b380
10167b358:	ldur	x29, [sp, #-0x8]
10167b35c:	ldr	x30, [sp], #0xc0
10167b360:	ret
10167b364:	stp	x0, x1, [sp, #0x8]
10167b368:	mov	x3, x30
10167b36c:	bl	0x10008fe50
10167b370:	ldp	x0, x1, [sp, #0x8]
10167b374:	b	0x10167afb0
10167b378:	udf	#0x0
10167b37c:	udf	#0x0

# ====== 0x10167b380  google3/third_party/jetski/admin_controls/admincontrols.setMimeFamily ======
10167b380:	ldr	x16, [x28, #0x10]
10167b384:	sub	x17, sp, #0x70
10167b388:	cmp	x17, x16
10167b38c:	b.ls	0x10167b4e4
10167b390:	str	x30, [sp, #-0xf0]!
10167b394:	stur	x29, [sp, #-0x8]
10167b398:	sub	x29, sp, #0x8
10167b39c:	str	x1, [sp, #0x100]
10167b3a0:	tbnz	w3, #0x0, 0x10167b434
10167b3a4:	stp	x0, x1, [sp, #0xf8]
10167b3a8:	str	x2, [sp, #0x108]
10167b3ac:	mov	x3, x2
10167b3b0:	mov	x2, x1
10167b3b4:	mov	x1, x0
10167b3b8:	adrp	x0, 27364 ; 0x10815f000
10167b3bc:	add	x0, x0, #0x458
10167b3c0:	bl	0x10000b1f0
10167b3c4:	ldr	x4, [sp, #0x108]
10167b3c8:	cmp	x4, #0x2
10167b3cc:	b.lt	0x10167b3f4
10167b3d0:	sub	x3, x4, #0x2
10167b3d4:	ldr	x5, [sp, #0x100]
10167b3d8:	ldrsh	x6, [x5, x3]
10167b3dc:	ubfx	x6, x6, #0, #16
10167b3e0:	mov	x7, #0x2a2f
10167b3e4:	cmp	w6, w7
10167b3e8:	b.ne	0x10167b3f4
10167b3ec:	orr	x0, xzr, #0x1
10167b3f0:	b	0x10167b3fc
10167b3f4:	mov	x0, xzr
10167b3f8:	mov	x3, x4
10167b3fc:	tbz	w0, #0x0, 0x10167b460
10167b400:	str	x3, [sp, #0x78]
10167b404:	add	x2, sp, #0x88
10167b408:	stp	xzr, xzr, [x2]
10167b40c:	stp	xzr, xzr, [x2, #0x10]
10167b410:	stp	xzr, xzr, [x2, #0x20]
10167b414:	stp	xzr, xzr, [x2, #0x30]
10167b418:	stp	xzr, xzr, [x2, #0x40]
10167b41c:	stp	xzr, xzr, [x2, #0x50]
10167b420:	adrp	x0, 27364 ; 0x10815f000
10167b424:	add	x0, x0, #0x458
10167b428:	ldr	x1, [sp, #0xf8]
10167b42c:	bl	0x100025010
10167b430:	b	0x10167b474
10167b434:	mov	x3, x2
10167b438:	mov	x2, x1
10167b43c:	mov	x1, x0
10167b440:	adrp	x0, 27364 ; 0x10815f000
10167b444:	add	x0, x0, #0x458
10167b448:	bl	0x10000ad40
10167b44c:	orr	x4, xzr, #0x1
10167b450:	strb	w4, [x0]
10167b454:	ldur	x29, [sp, #-0x8]
10167b458:	ldr	x30, [sp], #0xf0
10167b45c:	ret
10167b460:	ldur	x29, [sp, #-0x8]
10167b464:	ldr	x30, [sp], #0xf0
10167b468:	ret
10167b46c:	add	x0, sp, #0x88
10167b470:	bl	0x100025080
10167b474:	ldr	x5, [sp, #0x88]
10167b478:	cbz	x5, 0x10167b460
10167b47c:	ldp	x5, x6, [x5]
10167b480:	str	x6, [sp, #0x70]
10167b484:	str	x5, [sp, #0x80]
10167b488:	add	x0, sp, #0x30
10167b48c:	ldr	x1, [sp, #0x100]
10167b490:	ldr	x2, [sp, #0x78]
10167b494:	adrp	x3, 9693 ; 0x103c58000
10167b498:	add	x3, x3, #0xf88
10167b49c:	orr	x4, xzr, #0x1
10167b4a0:	bl	0x10006bdb0
10167b4a4:	nop
10167b4a8:	ldr	x5, [sp, #0x70]
10167b4ac:	cmp	x1, x5
10167b4b0:	b.gt	0x10167b46c
10167b4b4:	mov	x2, x1
10167b4b8:	mov	x1, x0
10167b4bc:	ldr	x0, [sp, #0x80]
10167b4c0:	bl	0x10000c320
10167b4c4:	tbz	w0, #0x0, 0x10167b46c
10167b4c8:	adrp	x0, 27364 ; 0x10815f000
10167b4cc:	add	x0, x0, #0x458
10167b4d0:	ldr	x1, [sp, #0xf8]
10167b4d4:	ldr	x2, [sp, #0x80]
10167b4d8:	ldr	x3, [sp, #0x70]
10167b4dc:	bl	0x10000b1f0
10167b4e0:	b	0x10167b46c
10167b4e4:	stp	x0, x1, [sp, #0x8]
10167b4e8:	str	x2, [sp, #0x18]
10167b4ec:	strb	w3, [sp, #0x20]
10167b4f0:	mov	x3, x30
10167b4f4:	bl	0x10008fe50
10167b4f8:	ldp	x0, x1, [sp, #0x8]
10167b4fc:	ldr	x2, [sp, #0x18]
10167b500:	ldrb	w3, [sp, #0x20]
10167b504:	b	0x10167b380
10167b508:	udf	#0x0
10167b50c:	udf	#0x0

# ====== 0x10167b510  google3/third_party/jetski/admin_controls/admincontrols.HydrateModelsConfigDefaults ======
10167b510:	ldr	x16, [x28, #0x10]
10167b514:	cmp	sp, x16
10167b518:	b.ls	0x10167b554
10167b51c:	str	x30, [sp, #-0x20]!
10167b520:	stur	x29, [sp, #-0x8]
10167b524:	sub	x29, sp, #0x8
10167b528:	cbz	x0, 0x10167b548
10167b52c:	str	x0, [sp, #0x28]
10167b530:	bl	0x10167b600
10167b534:	ldr	x0, [sp, #0x28]
10167b538:	bl	0x10167b9d0
10167b53c:	ldur	x29, [sp, #-0x8]
10167b540:	ldr	x30, [sp], #0x20
10167b544:	ret
10167b548:	ldur	x29, [sp, #-0x8]
10167b54c:	ldr	x30, [sp], #0x20
10167b550:	ret
10167b554:	str	x0, [sp, #0x8]
10167b558:	mov	x3, x30
10167b55c:	bl	0x10008fe50
10167b560:	ldr	x0, [sp, #0x8]
10167b564:	b	0x10167b510
10167b568:	udf	#0x0
10167b56c:	udf	#0x0

# ====== 0x10167b570  google3/third_party/jetski/admin_controls/admincontrols.CanonicalModelID ======
10167b570:	ldr	x16, [x28, #0x10]
10167b574:	cmp	sp, x16
10167b578:	b.ls	0x10167b5ec
10167b57c:	str	x30, [sp, #-0x20]!
10167b580:	stur	x29, [sp, #-0x8]
10167b584:	sub	x29, sp, #0x8
10167b588:	str	x0, [sp, #0x28]
10167b58c:	bl	0x100132910
10167b590:	nop
10167b594:	cmp	x1, #0x7
10167b598:	b.lt	0x10167b5e0
10167b59c:	ldrsw	x2, [x0]
10167b5a0:	ldursw	x3, [x0, #0x3]
10167b5a4:	mov	x4, #0x6c65
10167b5a8:	movk	x4, #0x2f73, lsl #16
10167b5ac:	cmp	w3, w4
10167b5b0:	cset	x3, eq
10167b5b4:	mov	x4, #0x6f6d
10167b5b8:	movk	x4, #0x6564, lsl #16
10167b5bc:	cmp	w2, w4
10167b5c0:	cset	x2, eq
10167b5c4:	and	x2, x2, x3
10167b5c8:	tbz	w2, #0x0, 0x10167b5e0
10167b5cc:	sub	x1, x1, #0x7
10167b5d0:	neg	x2, x1
10167b5d4:	asr	x2, x2, #63
10167b5d8:	and	x2, x2, #0x7
10167b5dc:	add	x0, x0, x2
10167b5e0:	ldur	x29, [sp, #-0x8]
10167b5e4:	ldr	x30, [sp], #0x20
10167b5e8:	ret
10167b5ec:	stp	x0, x1, [sp, #0x8]
10167b5f0:	mov	x3, x30
10167b5f4:	bl	0x10008fe50
10167b5f8:	ldp	x0, x1, [sp, #0x8]
10167b5fc:	b	0x10167b570

# ====== 0x10167b600  google3/third_party/jetski/admin_controls/admincontrols.canonicalizeModelIDs ======
10167b600:	ldr	x16, [x28, #0x10]
10167b604:	sub	x17, sp, #0xb0
10167b608:	cmp	x17, x16
10167b60c:	b.ls	0x10167b868
10167b610:	sub	x20, sp, #0x130
10167b614:	stp	x29, x30, [x20, #-0x8]
10167b618:	mov	sp, x20
10167b61c:	sub	x29, sp, #0x8
10167b620:	str	x0, [sp, #0x138]
10167b624:	ldp	x0, x1, [x0, #0x28]
10167b628:	bl	0x10167b570
10167b62c:	ldr	x2, [sp, #0x138]
10167b630:	str	x1, [x2, #0x30]
10167b634:	adrp	x27, 44087 ; 0x10c2b2000
10167b638:	ldr	w3, [x27, #0x360]
10167b63c:	cbz	w3, 0x10167b64c
10167b640:	ldr	x3, [x2, #0x28]
10167b644:	bl	0x100091de0
10167b648:	stp	x0, x3, [x25]
10167b64c:	str	x0, [x2, #0x28]
10167b650:	ldp	x3, x1, [x2]
10167b654:	cbz	x3, 0x10167b684
10167b658:	str	x1, [sp, #0x30]
10167b65c:	adrp	x0, 30580 ; 0x108def000
10167b660:	add	x0, x0, #0x8f0
10167b664:	mov	x2, x1
10167b668:	bl	0x10008c5b0
10167b66c:	str	x0, [sp, #0x120]
10167b670:	ldr	x3, [sp, #0x138]
10167b674:	ldp	x4, x5, [x3]
10167b678:	str	x5, [sp, #0x68]
10167b67c:	mov	x1, xzr
10167b680:	b	0x10167b798
10167b684:	ldr	x3, [x2, #0x38]
10167b688:	cbz	x3, 0x10167b750
10167b68c:	ldp	x0, x1, [x3]
10167b690:	ldr	x2, [x3, #0x10]
10167b694:	bl	0x10167b880
10167b698:	stp	x2, x1, [sp, #0x60]
10167b69c:	str	x0, [sp, #0x118]
10167b6a0:	ldr	x3, [sp, #0x138]
10167b6a4:	ldr	x3, [x3, #0x38]
10167b6a8:	ldp	x0, x1, [x3, #0x18]
10167b6ac:	ldr	x2, [x3, #0x28]
10167b6b0:	bl	0x10167b880
10167b6b4:	str	x0, [sp, #0x110]
10167b6b8:	stp	x2, x1, [sp, #0x50]
10167b6bc:	ldr	x3, [sp, #0x138]
10167b6c0:	ldr	x3, [x3, #0x38]
10167b6c4:	ldp	x0, x1, [x3, #0x30]
10167b6c8:	ldr	x2, [x3, #0x40]
10167b6cc:	bl	0x10167b880
10167b6d0:	str	x0, [sp, #0x108]
10167b6d4:	stp	x2, x1, [sp, #0x40]
10167b6d8:	mov	x0, #0x48
10167b6dc:	adrp	x1, 29332 ; 0x10890f000
10167b6e0:	add	x1, x1, #0xc98
10167b6e4:	orr	x2, xzr, #0x1
10167b6e8:	bl	0x100022e60
10167b6ec:	ldp	x4, x3, [sp, #0x60]
10167b6f0:	stp	x3, x4, [x0, #0x8]
10167b6f4:	adrp	x27, 44087 ; 0x10c2b2000
10167b6f8:	ldr	w3, [x27, #0x360]
10167b6fc:	cbnz	w3, 0x10167b710
10167b700:	ldr	x1, [sp, #0x138]
10167b704:	ldp	x4, x3, [sp, #0x110]
10167b708:	ldr	x5, [sp, #0x108]
10167b70c:	b	0x10167b730
10167b710:	ldr	x1, [sp, #0x138]
10167b714:	ldr	x2, [x1, #0x38]
10167b718:	bl	0x100091e10
10167b71c:	ldp	x4, x3, [sp, #0x110]
10167b720:	stp	x3, x4, [x25]
10167b724:	ldr	x5, [sp, #0x108]
10167b728:	stp	x5, x0, [x25, #0x10]
10167b72c:	str	x2, [x25, #0x20]
10167b730:	str	x3, [x0]
10167b734:	ldr	x2, [sp, #0x50]
10167b738:	stp	x2, x5, [x0, #0x28]
10167b73c:	ldr	x2, [sp, #0x58]
10167b740:	stp	x4, x2, [x0, #0x18]
10167b744:	ldp	x3, x2, [sp, #0x40]
10167b748:	stp	x2, x3, [x0, #0x38]
10167b74c:	str	x0, [x1, #0x38]
10167b750:	ldp	x29, x30, [sp, #-0x8]
10167b754:	add	sp, sp, #0x130
10167b758:	ret
10167b75c:	add	x6, sp, #0x70
10167b760:	ldp	q16, q17, [x6]
10167b764:	stp	q16, q17, [x1]
10167b768:	ldp	q16, q17, [x6, #0x20]
10167b76c:	stp	q16, q17, [x1, #0x20]
10167b770:	ldp	q16, q17, [x6, #0x40]
10167b774:	stp	q16, q17, [x1, #0x40]
10167b778:	ldp	q16, q17, [x6, #0x60]
10167b77c:	stp	q16, q17, [x1, #0x60]
10167b780:	ldr	x25, [x6, #0x80]
10167b784:	str	x25, [x1, #0x80]
10167b788:	ldr	x6, [sp, #0x100]
10167b78c:	add	x4, x6, #0x88
10167b790:	add	x1, x2, #0x1
10167b794:	ldr	x5, [sp, #0x68]
10167b798:	cmp	x1, x5
10167b79c:	b.ge	0x10167b824
10167b7a0:	str	x1, [sp, #0x38]
10167b7a4:	str	x4, [sp, #0x100]
10167b7a8:	ldp	x0, x1, [x4]
10167b7ac:	add	x2, sp, #0x70
10167b7b0:	ldp	q16, q17, [x4]
10167b7b4:	stp	q16, q17, [x2]
10167b7b8:	ldp	q16, q17, [x4, #0x20]
10167b7bc:	stp	q16, q17, [x2, #0x20]
10167b7c0:	ldp	q16, q17, [x4, #0x40]
10167b7c4:	stp	q16, q17, [x2, #0x40]
10167b7c8:	ldp	q16, q17, [x4, #0x60]
10167b7cc:	stp	q16, q17, [x2, #0x60]
10167b7d0:	ldr	x25, [x4, #0x80]
10167b7d4:	str	x25, [x2, #0x80]
10167b7d8:	bl	0x10167b570
10167b7dc:	stp	x0, x1, [sp, #0x70]
10167b7e0:	ldp	x3, x2, [sp, #0x30]
10167b7e4:	cmp	x2, x3
10167b7e8:	b.hs	0x10167b860
10167b7ec:	add	x4, x2, x2, lsl #4
10167b7f0:	ldr	x5, [sp, #0x120]
10167b7f4:	add	x1, x5, x4, lsl #3
10167b7f8:	adrp	x27, 44087 ; 0x10c2b2000
10167b7fc:	ldr	w4, [x27, #0x360]
10167b800:	cbz	w4, 0x10167b75c
10167b804:	str	x1, [sp, #0xf8]
10167b808:	adrp	x0, 30580 ; 0x108def000
10167b80c:	add	x0, x0, #0x8f0
10167b810:	add	x2, sp, #0x70
10167b814:	bl	0x100025140
10167b818:	ldr	x1, [sp, #0xf8]
10167b81c:	ldr	x2, [sp, #0x38]
10167b820:	b	0x10167b75c
10167b824:	ldr	x3, [sp, #0x30]
10167b828:	ldr	x4, [sp, #0x138]
10167b82c:	stp	x3, x3, [x4, #0x8]
10167b830:	adrp	x27, 44087 ; 0x10c2b2000
10167b834:	ldr	w3, [x27, #0x360]
10167b838:	cbnz	w3, 0x10167b844
10167b83c:	ldr	x5, [sp, #0x120]
10167b840:	b	0x10167b854
10167b844:	ldr	x3, [x4]
10167b848:	bl	0x100091de0
10167b84c:	ldr	x5, [sp, #0x120]
10167b850:	stp	x5, x3, [x25]
10167b854:	str	x5, [x4]
10167b858:	mov	x2, x4
10167b85c:	b	0x10167b684
10167b860:	bl	0x1000920b0
10167b864:	nop
10167b868:	str	x0, [sp, #0x8]
10167b86c:	mov	x3, x30
10167b870:	bl	0x10008fe50
10167b874:	ldr	x0, [sp, #0x8]
10167b878:	b	0x10167b600
10167b87c:	udf	#0x0

# ====== 0x10167b880  google3/third_party/jetski/admin_controls/admincontrols.canonicalModelIDs ======
10167b880:	ldr	x16, [x28, #0x10]
10167b884:	sub	x17, sp, #0x10
10167b888:	cmp	x17, x16
10167b88c:	b.ls	0x10167b9b4
10167b890:	str	x30, [sp, #-0x90]!
10167b894:	stur	x29, [sp, #-0x8]
10167b898:	sub	x29, sp, #0x8
10167b89c:	str	x0, [sp, #0x98]
10167b8a0:	cbz	x0, 0x10167b8cc
10167b8a4:	stp	x0, x1, [sp, #0x98]
10167b8a8:	adrp	x0, 28033 ; 0x1083fc000
10167b8ac:	add	x0, x0, #0xdc8
10167b8b0:	mov	x2, x1
10167b8b4:	mov	x1, xzr
10167b8b8:	bl	0x10008c5b0
10167b8bc:	ldp	x3, x1, [sp, #0x98]
10167b8c0:	mov	x2, x1
10167b8c4:	mov	x4, xzr
10167b8c8:	b	0x10167b900
10167b8cc:	mov	x0, xzr
10167b8d0:	mov	x1, xzr
10167b8d4:	mov	x2, xzr
10167b8d8:	ldur	x29, [sp, #-0x8]
10167b8dc:	ldr	x30, [sp], #0x90
10167b8e0:	ret
10167b8e4:	ldr	x6, [sp, #0x80]
10167b8e8:	add	x6, x6, #0x10
10167b8ec:	ldr	x7, [sp, #0x68]
10167b8f0:	sub	x1, x7, #0x1
10167b8f4:	mov	x0, x3
10167b8f8:	mov	x4, x5
10167b8fc:	mov	x3, x6
10167b900:	cmp	x1, #0x0
10167b904:	b.le	0x10167b9a4
10167b908:	stp	x4, x2, [sp, #0x50]
10167b90c:	stp	x1, x0, [sp, #0x68]
10167b910:	str	x3, [sp, #0x80]
10167b914:	ldp	x0, x1, [x3]
10167b918:	bl	0x10167b570
10167b91c:	cbz	x1, 0x10167b998
10167b920:	ldr	x5, [sp, #0x50]
10167b924:	add	x5, x5, #0x1
10167b928:	ldr	x2, [sp, #0x58]
10167b92c:	cmp	x2, x5
10167b930:	b.lo	0x10167b93c
10167b934:	ldr	x3, [sp, #0x70]
10167b938:	b	0x10167b96c
10167b93c:	str	x0, [sp, #0x78]
10167b940:	str	x1, [sp, #0x60]
10167b944:	ldr	x0, [sp, #0x70]
10167b948:	mov	x1, x5
10167b94c:	orr	x3, xzr, #0x1
10167b950:	adrp	x4, 28033 ; 0x1083fc000
10167b954:	add	x4, x4, #0xdc8
10167b958:	bl	0x10008c680
10167b95c:	mov	x5, x1
10167b960:	mov	x3, x0
10167b964:	ldr	x0, [sp, #0x78]
10167b968:	ldr	x1, [sp, #0x60]
10167b96c:	sub	x4, x5, #0x1
10167b970:	add	x4, x3, x4, lsl #4
10167b974:	str	x1, [x4, #0x8]
10167b978:	adrp	x27, 44087 ; 0x10c2b2000
10167b97c:	ldr	w1, [x27, #0x360]
10167b980:	cbz	w1, 0x10167b990
10167b984:	ldr	x1, [x4]
10167b988:	bl	0x100091de0
10167b98c:	stp	x0, x1, [x25]
10167b990:	str	x0, [x4]
10167b994:	b	0x10167b8e4
10167b998:	ldp	x5, x2, [sp, #0x50]
10167b99c:	ldr	x3, [sp, #0x70]
10167b9a0:	b	0x10167b8e4
10167b9a4:	mov	x1, x4
10167b9a8:	ldur	x29, [sp, #-0x8]
10167b9ac:	ldr	x30, [sp], #0x90
10167b9b0:	ret
10167b9b4:	stp	x0, x1, [sp, #0x8]
10167b9b8:	str	x2, [sp, #0x18]
10167b9bc:	mov	x3, x30
10167b9c0:	bl	0x10008fe50
10167b9c4:	ldp	x0, x1, [sp, #0x8]
10167b9c8:	ldr	x2, [sp, #0x18]
10167b9cc:	b	0x10167b880

# ====== 0x10167b9d0  google3/third_party/jetski/admin_controls/admincontrols.backfillModelsListFromTiers ======
10167b9d0:	ldr	x16, [x28, #0x10]
10167b9d4:	sub	x17, sp, #0x290
10167b9d8:	cmp	x17, x16
10167b9dc:	b.ls	0x10167be70
10167b9e0:	sub	x20, sp, #0x310
10167b9e4:	stp	x29, x30, [x20, #-0x8]
10167b9e8:	mov	sp, x20
10167b9ec:	sub	x29, sp, #0x8
10167b9f0:	cbz	x0, 0x10167ba90
10167b9f4:	ldr	x3, [x0, #0x20]
10167b9f8:	cbnz	x3, 0x10167ba90
10167b9fc:	ldr	x1, [x0, #0x8]
10167ba00:	cbz	x1, 0x10167ba90
10167ba04:	ldr	x3, [x0, #0x38]
10167ba08:	cbz	x3, 0x10167ba90
10167ba0c:	ldr	x4, [x3, #0x8]
10167ba10:	cbnz	x4, 0x10167ba24
10167ba14:	ldr	x4, [x3, #0x20]
10167ba18:	cbnz	x4, 0x10167ba24
10167ba1c:	ldr	x3, [x3, #0x38]
10167ba20:	cbz	x3, 0x10167ba90
10167ba24:	str	x0, [sp, #0x318]
10167ba28:	add	x2, sp, #0x2d8
10167ba2c:	stp	xzr, xzr, [x2]
10167ba30:	stp	xzr, xzr, [x2, #0x10]
10167ba34:	stp	xzr, xzr, [x2, #0x20]
10167ba38:	cmp	x1, #0x8
10167ba3c:	b.gt	0x10167ba74
10167ba40:	add	x3, sp, #0x248
10167ba44:	stp	xzr, xzr, [x3]
10167ba48:	stp	xzr, xzr, [x3, #0x10]
10167ba4c:	stp	xzr, xzr, [x3, #0x20]
10167ba50:	stp	xzr, xzr, [x3, #0x30]
10167ba54:	stp	xzr, xzr, [x3, #0x40]
10167ba58:	stp	xzr, xzr, [x3, #0x50]
10167ba5c:	stp	xzr, xzr, [x3, #0x60]
10167ba60:	stp	xzr, xzr, [x3, #0x70]
10167ba64:	stp	xzr, xzr, [x3, #0x80]
10167ba68:	mov	x4, #-0x7f7f7f7f7f7f7f80
10167ba6c:	str	x4, [sp, #0x248]
10167ba70:	str	x3, [sp, #0x2e8]
10167ba74:	adrp	x0, 27364 ; 0x10815f000
10167ba78:	add	x0, x0, #0x458
10167ba7c:	bl	0x100087710
10167ba80:	str	x0, [sp, #0xc0]
10167ba84:	ldr	x3, [sp, #0x318]
10167ba88:	ldp	x4, x5, [x3]
10167ba8c:	b	0x10167baac
10167ba90:	ldp	x29, x30, [sp, #-0x8]
10167ba94:	add	sp, sp, #0x310
10167ba98:	ret
10167ba9c:	ldr	x2, [sp, #0xe8]
10167baa0:	add	x4, x2, #0x88
10167baa4:	ldr	x2, [sp, #0x70]
10167baa8:	sub	x5, x2, #0x1
10167baac:	cmp	x5, #0x0
10167bab0:	b.le	0x10167baec
10167bab4:	str	x5, [sp, #0x70]
10167bab8:	str	x4, [sp, #0xe8]
10167babc:	ldp	x0, x1, [x4]
10167bac0:	bl	0x100132910
10167bac4:	cbz	x1, 0x10167ba9c
10167bac8:	mov	x2, x0
10167bacc:	mov	x3, x1
10167bad0:	adrp	x0, 27364 ; 0x10815f000
10167bad4:	add	x0, x0, #0x458
10167bad8:	ldr	x1, [sp, #0xc0]
10167badc:	bl	0x10000ad40
10167bae0:	orr	x4, xzr, #0x1
10167bae4:	strb	w4, [x0]
10167bae8:	b	0x10167ba9c
10167baec:	ldr	x2, [sp, #0x318]
10167baf0:	ldp	x0, x1, [x2, #0x28]
10167baf4:	cbz	x1, 0x10167bc50
10167baf8:	nop
10167bafc:	bl	0x100132910
10167bb00:	cbnz	x1, 0x10167bb0c
10167bb04:	ldr	x4, [sp, #0x318]
10167bb08:	b	0x10167bc4c
10167bb0c:	str	x1, [sp, #0x60]
10167bb10:	str	x0, [sp, #0xd0]
10167bb14:	mov	x2, x0
10167bb18:	mov	x3, x1
10167bb1c:	adrp	x0, 27364 ; 0x10815f000
10167bb20:	add	x0, x0, #0x458
10167bb24:	ldr	x1, [sp, #0xc0]
10167bb28:	bl	0x10000a840
10167bb2c:	ldrb	w4, [x0]
10167bb30:	tbz	w4, #0x0, 0x10167bb3c
10167bb34:	ldr	x4, [sp, #0x318]
10167bb38:	b	0x10167bc4c
10167bb3c:	adrp	x0, 27364 ; 0x10815f000
10167bb40:	add	x0, x0, #0x458
10167bb44:	ldr	x1, [sp, #0xc0]
10167bb48:	ldr	x2, [sp, #0xd0]
10167bb4c:	ldr	x3, [sp, #0x60]
10167bb50:	bl	0x10000ad40
10167bb54:	orr	x4, xzr, #0x1
10167bb58:	strb	w4, [x0]
10167bb5c:	add	x2, sp, #0x1c0
10167bb60:	stp	xzr, xzr, [x2]
10167bb64:	stp	xzr, xzr, [x2, #0x10]
10167bb68:	stp	xzr, xzr, [x2, #0x20]
10167bb6c:	stp	xzr, xzr, [x2, #0x30]
10167bb70:	stp	xzr, xzr, [x2, #0x40]
10167bb74:	stp	xzr, xzr, [x2, #0x50]
10167bb78:	stp	xzr, xzr, [x2, #0x60]
10167bb7c:	stp	xzr, xzr, [x2, #0x70]
10167bb80:	str	xzr, [x2, #0x80]
10167bb84:	ldr	x4, [sp, #0xd0]
10167bb88:	ldr	x5, [sp, #0x60]
10167bb8c:	stp	x4, x5, [sp, #0x1c0]
10167bb90:	ldr	x4, [sp, #0x318]
10167bb94:	ldp	x0, x5, [x4]
10167bb98:	ldr	x6, [x4, #0x10]
10167bb9c:	add	x1, x5, #0x1
10167bba0:	cmp	x6, x1
10167bba4:	b.hs	0x10167bbe8
10167bba8:	mov	x2, x6
10167bbac:	orr	x3, xzr, #0x1
10167bbb0:	adrp	x4, 30580 ; 0x108def000
10167bbb4:	add	x4, x4, #0x8f0
10167bbb8:	bl	0x10008c680
10167bbbc:	ldr	x5, [sp, #0x318]
10167bbc0:	str	x2, [x5, #0x10]
10167bbc4:	adrp	x27, 44087 ; 0x10c2b2000
10167bbc8:	ldr	w6, [x27, #0x360]
10167bbcc:	cbz	w6, 0x10167bbdc
10167bbd0:	ldr	x3, [x5]
10167bbd4:	bl	0x100091de0
10167bbd8:	stp	x0, x3, [x25]
10167bbdc:	str	x0, [x5]
10167bbe0:	add	x2, sp, #0x1c0
10167bbe4:	mov	x4, x5
10167bbe8:	str	x1, [x4, #0x8]
10167bbec:	add	x3, x1, x1, lsl #4
10167bbf0:	lsl	x3, x3, #3
10167bbf4:	sub	x3, x3, #0x88
10167bbf8:	add	x1, x0, x3
10167bbfc:	adrp	x27, 44087 ; 0x10c2b2000
10167bc00:	ldr	w3, [x27, #0x360]
10167bc04:	cbz	w3, 0x10167bc24
10167bc08:	str	x1, [sp, #0xe0]
10167bc0c:	adrp	x0, 30580 ; 0x108def000
10167bc10:	add	x0, x0, #0x8f0
10167bc14:	bl	0x100025140
10167bc18:	ldr	x1, [sp, #0xe0]
10167bc1c:	add	x2, sp, #0x1c0
10167bc20:	ldr	x4, [sp, #0x318]
10167bc24:	ldp	q16, q17, [x2]
10167bc28:	stp	q16, q17, [x1]
10167bc2c:	ldp	q16, q17, [x2, #0x20]
10167bc30:	stp	q16, q17, [x1, #0x20]
10167bc34:	ldp	q16, q17, [x2, #0x40]
10167bc38:	stp	q16, q17, [x1, #0x40]
10167bc3c:	ldp	q16, q17, [x2, #0x60]
10167bc40:	stp	q16, q17, [x1, #0x60]
10167bc44:	ldr	x25, [x2, #0x80]
10167bc48:	str	x25, [x1, #0x80]
10167bc4c:	mov	x2, x4
10167bc50:	add	x3, sp, #0x78
10167bc54:	stp	xzr, xzr, [x3]
10167bc58:	stp	xzr, xzr, [x3, #0x10]
10167bc5c:	stp	xzr, xzr, [x3, #0x20]
10167bc60:	stp	xzr, xzr, [x3, #0x30]
10167bc64:	str	xzr, [x3, #0x40]
10167bc68:	ldr	x4, [x2, #0x38]
10167bc6c:	cbz	x4, 0x10167bc88
10167bc70:	ldp	q16, q17, [x4]
10167bc74:	stp	q16, q17, [x3]
10167bc78:	ldp	q16, q17, [x4, #0x20]
10167bc7c:	stp	q16, q17, [x3, #0x20]
10167bc80:	ldr	x25, [x4, #0x40]
10167bc84:	str	x25, [x3, #0x40]
10167bc88:	add	x3, sp, #0x178
10167bc8c:	stp	xzr, xzr, [x3]
10167bc90:	stp	xzr, xzr, [x3, #0x10]
10167bc94:	stp	xzr, xzr, [x3, #0x20]
10167bc98:	stp	xzr, xzr, [x3, #0x30]
10167bc9c:	str	xzr, [x3, #0x40]
10167bca0:	ldp	x4, x5, [sp, #0x90]
10167bca4:	ldr	x6, [sp, #0xa0]
10167bca8:	str	x6, [sp, #0x188]
10167bcac:	stp	x4, x5, [sp, #0x178]
10167bcb0:	ldp	x4, x5, [sp, #0xa8]
10167bcb4:	ldr	x6, [sp, #0xb8]
10167bcb8:	str	x6, [sp, #0x1a0]
10167bcbc:	stp	x4, x5, [sp, #0x190]
10167bcc0:	ldp	x4, x5, [sp, #0x78]
10167bcc4:	ldr	x6, [sp, #0x88]
10167bcc8:	str	x6, [sp, #0x1b8]
10167bccc:	stp	x4, x5, [sp, #0x1a8]
10167bcd0:	mov	x4, xzr
10167bcd4:	b	0x10167bce8
10167bcd8:	ldr	x5, [sp, #0xe8]
10167bcdc:	add	x3, x5, #0x18
10167bce0:	ldr	x5, [sp, #0x70]
10167bce4:	add	x4, x5, #0x1
10167bce8:	cmp	x4, #0x3
10167bcec:	b.ge	0x10167be64
10167bcf0:	str	x4, [sp, #0x70]
10167bcf4:	str	x3, [sp, #0xe8]
10167bcf8:	ldp	x5, x6, [x3]
10167bcfc:	b	0x10167bd10
10167bd00:	ldr	x2, [sp, #0xd8]
10167bd04:	add	x5, x2, #0x10
10167bd08:	ldr	x2, [sp, #0x68]
10167bd0c:	sub	x6, x2, #0x1
10167bd10:	cmp	x6, #0x0
10167bd14:	b.le	0x10167bcd8
10167bd18:	str	x6, [sp, #0x68]
10167bd1c:	str	x5, [sp, #0xd8]
10167bd20:	ldp	x0, x1, [x5]
10167bd24:	nop
10167bd28:	bl	0x100132910
10167bd2c:	cbz	x1, 0x10167bd00
10167bd30:	str	x1, [sp, #0x58]
10167bd34:	str	x0, [sp, #0xc8]
10167bd38:	mov	x2, x0
10167bd3c:	mov	x3, x1
10167bd40:	adrp	x0, 27364 ; 0x10815f000
10167bd44:	add	x0, x0, #0x458
10167bd48:	ldr	x1, [sp, #0xc0]
10167bd4c:	bl	0x10000a840
10167bd50:	ldrb	w4, [x0]
10167bd54:	tbnz	w4, #0x0, 0x10167bd00
10167bd58:	adrp	x0, 27364 ; 0x10815f000
10167bd5c:	add	x0, x0, #0x458
10167bd60:	ldp	x1, x2, [sp, #0xc0]
10167bd64:	ldr	x3, [sp, #0x58]
10167bd68:	bl	0x10000ad40
10167bd6c:	orr	x4, xzr, #0x1
10167bd70:	strb	w4, [x0]
10167bd74:	add	x2, sp, #0xf0
10167bd78:	stp	xzr, xzr, [x2]
10167bd7c:	stp	xzr, xzr, [x2, #0x10]
10167bd80:	stp	xzr, xzr, [x2, #0x20]
10167bd84:	stp	xzr, xzr, [x2, #0x30]
10167bd88:	stp	xzr, xzr, [x2, #0x40]
10167bd8c:	stp	xzr, xzr, [x2, #0x50]
10167bd90:	stp	xzr, xzr, [x2, #0x60]
10167bd94:	stp	xzr, xzr, [x2, #0x70]
10167bd98:	str	xzr, [x2, #0x80]
10167bd9c:	ldr	x4, [sp, #0xc8]
10167bda0:	ldr	x5, [sp, #0x58]
10167bda4:	stp	x4, x5, [sp, #0xf0]
10167bda8:	ldr	x4, [sp, #0x318]
10167bdac:	ldp	x0, x5, [x4]
10167bdb0:	ldr	x6, [x4, #0x10]
10167bdb4:	add	x1, x5, #0x1
10167bdb8:	cmp	x6, x1
10167bdbc:	b.hs	0x10167be00
10167bdc0:	mov	x2, x6
10167bdc4:	orr	x3, xzr, #0x1
10167bdc8:	adrp	x4, 30580 ; 0x108def000
10167bdcc:	add	x4, x4, #0x8f0
10167bdd0:	bl	0x10008c680
10167bdd4:	ldr	x5, [sp, #0x318]
10167bdd8:	str	x2, [x5, #0x10]
10167bddc:	adrp	x27, 44087 ; 0x10c2b2000
10167bde0:	ldr	w6, [x27, #0x360]
10167bde4:	cbz	w6, 0x10167bdf4
10167bde8:	ldr	x3, [x5]
10167bdec:	bl	0x100091de0
10167bdf0:	stp	x0, x3, [x25]
10167bdf4:	str	x0, [x5]
10167bdf8:	add	x2, sp, #0xf0
10167bdfc:	mov	x4, x5
10167be00:	str	x1, [x4, #0x8]
10167be04:	add	x3, x1, x1, lsl #4
10167be08:	lsl	x3, x3, #3
10167be0c:	sub	x3, x3, #0x88
10167be10:	add	x1, x0, x3
10167be14:	adrp	x27, 44087 ; 0x10c2b2000
10167be18:	ldr	w3, [x27, #0x360]
10167be1c:	cbz	w3, 0x10167be38
10167be20:	str	x1, [sp, #0xe0]
10167be24:	adrp	x0, 30580 ; 0x108def000
10167be28:	add	x0, x0, #0x8f0
10167be2c:	bl	0x100025140
10167be30:	ldr	x1, [sp, #0xe0]
10167be34:	add	x2, sp, #0xf0
10167be38:	ldp	q16, q17, [x2]
10167be3c:	stp	q16, q17, [x1]
10167be40:	ldp	q16, q17, [x2, #0x20]
10167be44:	stp	q16, q17, [x1, #0x20]
10167be48:	ldp	q16, q17, [x2, #0x40]
10167be4c:	stp	q16, q17, [x1, #0x40]
10167be50:	ldp	q16, q17, [x2, #0x60]
10167be54:	stp	q16, q17, [x1, #0x60]
10167be58:	ldr	x25, [x2, #0x80]
10167be5c:	str	x25, [x1, #0x80]
10167be60:	b	0x10167bd00
10167be64:	ldp	x29, x30, [sp, #-0x8]
10167be68:	add	sp, sp, #0x310
10167be6c:	ret
10167be70:	str	x0, [sp, #0x8]
10167be74:	mov	x3, x30
10167be78:	bl	0x10008fe50
10167be7c:	ldr	x0, [sp, #0x8]
10167be80:	b	0x10167b9d0
10167be84:	udf	#0x0
10167be88:	udf	#0x0
10167be8c:	udf	#0x0

# ====== 0x10167be90  google3/third_party/jetski/admin_controls/admincontrols.modelIDTokens ======
10167be90:	ldr	x16, [x28, #0x10]
10167be94:	cmp	sp, x16
10167be98:	b.ls	0x10167bec8
10167be9c:	str	x30, [sp, #-0x30]!
10167bea0:	stur	x29, [sp, #-0x8]
10167bea4:	sub	x29, sp, #0x8
10167bea8:	str	x0, [sp, #0x38]
10167beac:	bl	0x100131420
10167beb0:	adrp	x2, 31062 ; 0x108fd1000
10167beb4:	add	x2, x2, #0xda8
10167beb8:	bl	0x1001300a0
10167bebc:	ldur	x29, [sp, #-0x8]
10167bec0:	ldr	x30, [sp], #0x30
10167bec4:	ret
10167bec8:	stp	x0, x1, [sp, #0x8]
10167becc:	mov	x3, x30
10167bed0:	bl	0x10008fe50
10167bed4:	ldp	x0, x1, [sp, #0x8]
10167bed8:	b	0x10167be90
10167bedc:	udf	#0x0

# ====== 0x10167bee0  google3/third_party/jetski/admin_controls/admincontrols.versionAfter ======
10167bee0:	ldr	x16, [x28, #0x10]
10167bee4:	sub	x17, sp, #0x40
10167bee8:	cmp	x17, x16
10167beec:	b.ls	0x10167c0e8
10167bef0:	str	x30, [sp, #-0xc0]!
10167bef4:	stur	x29, [sp, #-0x8]
10167bef8:	sub	x29, sp, #0x8
10167befc:	str	x3, [sp, #0xe0]
10167bf00:	str	x0, [sp, #0xc8]
10167bf04:	str	x4, [sp, #0xe8]
10167bf08:	stp	x1, x2, [sp, #0xd0]
10167bf0c:	mov	x5, xzr
10167bf10:	b	0x10167bf18
10167bf14:	add	x5, x5, #0x1
10167bf18:	cmp	x1, x5
10167bf1c:	b.le	0x10167bf6c
10167bf20:	add	x6, x0, x5, lsl #4
10167bf24:	ldp	x6, x7, [x6]
10167bf28:	cmp	x4, x7
10167bf2c:	b.ne	0x10167bf14
10167bf30:	str	x5, [sp, #0x60]
10167bf34:	mov	x0, x3
10167bf38:	mov	x1, x6
10167bf3c:	mov	x2, x4
10167bf40:	bl	0x10000c320
10167bf44:	tbnz	w0, #0x0, 0x10167bf5c
10167bf48:	ldp	x0, x1, [sp, #0xc8]
10167bf4c:	ldp	x2, x3, [sp, #0xd8]
10167bf50:	ldr	x4, [sp, #0xe8]
10167bf54:	ldr	x5, [sp, #0x60]
10167bf58:	b	0x10167bf14
10167bf5c:	ldp	x0, x1, [sp, #0xc8]
10167bf60:	ldr	x2, [sp, #0xd8]
10167bf64:	ldr	x3, [sp, #0x60]
10167bf68:	b	0x10167bf70
10167bf6c:	mov	x3, #-0x1
10167bf70:	tbnz	x3, #0x3f, 0x10167bfb0
10167bf74:	add	x4, x3, #0x1
10167bf78:	cmp	x1, x4
10167bf7c:	b.lo	0x10167c0e0
10167bf80:	sub	x5, x2, x3
10167bf84:	sub	x3, x1, x3
10167bf88:	sub	x5, x5, #0x1
10167bf8c:	neg	x5, x5
10167bf90:	and	x4, x4, x5, asr #63
10167bf94:	add	x4, x0, x4, lsl #4
10167bf98:	sub	x3, x3, #0x1
10167bf9c:	mov	x0, xzr
10167bfa0:	mov	x1, xzr
10167bfa4:	mov	x2, xzr
10167bfa8:	mov	x5, xzr
10167bfac:	b	0x10167bfec
10167bfb0:	mov	x0, xzr
10167bfb4:	mov	x1, xzr
10167bfb8:	mov	x2, xzr
10167bfbc:	ldur	x29, [sp, #-0x8]
10167bfc0:	ldr	x30, [sp], #0xc0
10167bfc4:	ret
10167bfc8:	ldr	x6, [sp, #0xa8]
10167bfcc:	add	x6, x6, #0x10
10167bfd0:	ldr	x7, [sp, #0x70]
10167bfd4:	sub	x7, x7, #0x1
10167bfd8:	mov	x0, x4
10167bfdc:	mov	x4, x6
10167bfe0:	mov	x5, x1
10167bfe4:	mov	x1, x3
10167bfe8:	mov	x3, x7
10167bfec:	cmp	x3, #0x0
10167bff0:	b.le	0x10167c0a0
10167bff4:	str	x1, [sp, #0xb0]
10167bff8:	stp	x5, x2, [sp, #0x78]
10167bffc:	str	x3, [sp, #0x70]
10167c000:	strb	w0, [sp, #0x5f]
10167c004:	str	x4, [sp, #0xa8]
10167c008:	ldp	x0, x1, [x4]
10167c00c:	bl	0x1000c1400
10167c010:	cbz	x1, 0x10167c024
10167c014:	ldp	x1, x2, [sp, #0x78]
10167c018:	ldrb	w4, [sp, #0x5f]
10167c01c:	ldr	x3, [sp, #0xb0]
10167c020:	b	0x10167bfc8
10167c024:	ldr	x5, [sp, #0x78]
10167c028:	add	x1, x5, #0x1
10167c02c:	ldr	x2, [sp, #0x80]
10167c030:	cmp	x2, x1
10167c034:	b.lo	0x10167c044
10167c038:	ldr	x3, [sp, #0xb0]
10167c03c:	ldrb	w4, [sp, #0x5f]
10167c040:	b	0x10167c094
10167c044:	str	x0, [sp, #0x68]
10167c048:	cmp	x1, #0x4
10167c04c:	b.gt	0x10167c074
10167c050:	ldrb	w3, [sp, #0x5f]
10167c054:	tbnz	w3, #0x0, 0x10167c074
10167c058:	cbnz	x5, 0x10167c074
10167c05c:	add	x3, sp, #0x88
10167c060:	stp	xzr, xzr, [x3]
10167c064:	stp	xzr, xzr, [x3, #0x10]
10167c068:	orr	x2, xzr, #0x4
10167c06c:	orr	x4, xzr, #0x1
10167c070:	b	0x10167c094
10167c074:	ldr	x0, [sp, #0xb0]
10167c078:	orr	x3, xzr, #0x1
10167c07c:	adrp	x4, 28033 ; 0x1083fd000
10167c080:	add	x4, x4, #0x8
10167c084:	bl	0x10008c680
10167c088:	mov	x3, x0
10167c08c:	ldrb	w4, [sp, #0x5f]
10167c090:	ldr	x0, [sp, #0x68]
10167c094:	sub	x6, x1, #0x1
10167c098:	str	x0, [x3, x6, lsl #3]
10167c09c:	b	0x10167bfc8
10167c0a0:	add	x3, sp, #0xc0
10167c0a4:	mov	x4, sp
10167c0a8:	sub	x3, x3, x4
10167c0ac:	mov	x0, x1
10167c0b0:	sub	x4, x1, x4
10167c0b4:	cmp	x4, x3
10167c0b8:	b.hs	0x10167c0d0
10167c0bc:	mov	x1, x0
10167c0c0:	mov	x2, x5
10167c0c4:	orr	x0, xzr, #0x8
10167c0c8:	bl	0x100068a30
10167c0cc:	mov	x5, x1
10167c0d0:	mov	x1, x5
10167c0d4:	ldur	x29, [sp, #-0x8]
10167c0d8:	ldr	x30, [sp], #0xc0
10167c0dc:	ret
10167c0e0:	bl	0x1000920b0
10167c0e4:	nop
10167c0e8:	stp	x0, x1, [sp, #0x8]
10167c0ec:	stp	x2, x3, [sp, #0x18]
10167c0f0:	str	x4, [sp, #0x28]
10167c0f4:	mov	x3, x30
10167c0f8:	bl	0x10008fe50
10167c0fc:	ldp	x0, x1, [sp, #0x8]
10167c100:	ldp	x2, x3, [sp, #0x18]
10167c104:	ldr	x4, [sp, #0x28]
10167c108:	b	0x10167bee0
10167c10c:	udf	#0x0

# ====== 0x10167c110  google3/third_party/jetski/admin_controls/admincontrols.claudeSupportsExtendedThinking ======
10167c110:	ldr	x16, [x28, #0x10]
10167c114:	cmp	sp, x16
10167c118:	b.ls	0x10167c1a4
10167c11c:	str	x30, [sp, #-0x40]!
10167c120:	stur	x29, [sp, #-0x8]
10167c124:	sub	x29, sp, #0x8
10167c128:	str	x0, [sp, #0x48]
10167c12c:	adrp	x3, 7277 ; 0x1032e9000
10167c130:	add	x3, x3, #0x43e
10167c134:	orr	x4, xzr, #0x6
10167c138:	bl	0x10167bee0
10167c13c:	cbz	x1, 0x10167c194
10167c140:	ldr	x2, [x0]
10167c144:	cmp	x2, #0x4
10167c148:	b.lt	0x10167c164
10167c14c:	cmp	x2, #0x64
10167c150:	b.ge	0x10167c184
10167c154:	orr	x0, xzr, #0x1
10167c158:	ldur	x29, [sp, #-0x8]
10167c15c:	ldr	x30, [sp], #0x40
10167c160:	ret
10167c164:	cmp	x2, #0x3
10167c168:	b.ne	0x10167c184
10167c16c:	cmp	x1, #0x1
10167c170:	b.le	0x10167c184
10167c174:	ldr	x1, [x0, #0x8]
10167c178:	cmp	x1, #0x7
10167c17c:	cset	x0, eq
10167c180:	b	0x10167c188
10167c184:	mov	x0, xzr
10167c188:	ldur	x29, [sp, #-0x8]
10167c18c:	ldr	x30, [sp], #0x40
10167c190:	ret
10167c194:	mov	x0, xzr
10167c198:	ldur	x29, [sp, #-0x8]
10167c19c:	ldr	x30, [sp], #0x40
10167c1a0:	ret
10167c1a4:	stp	x0, x1, [sp, #0x8]
10167c1a8:	str	x2, [sp, #0x18]
10167c1ac:	mov	x3, x30
10167c1b0:	bl	0x10008fe50
10167c1b4:	ldp	x0, x1, [sp, #0x8]
10167c1b8:	ldr	x2, [sp, #0x18]
10167c1bc:	b	0x10167c110

# ====== 0x10167c1c0  google3/third_party/jetski/admin_controls/admincontrols.HydrateModelEntryDefaults ======
10167c1c0:	ldr	x16, [x28, #0x10]
10167c1c4:	sub	x17, sp, #0x100
10167c1c8:	cmp	x17, x16
10167c1cc:	b.ls	0x10167d054
10167c1d0:	sub	x20, sp, #0x180
10167c1d4:	stp	x29, x30, [x20, #-0x8]
10167c1d8:	mov	sp, x20
10167c1dc:	sub	x29, sp, #0x8
10167c1e0:	cbz	x0, 0x10167c300
10167c1e4:	str	x0, [sp, #0x188]
10167c1e8:	ldp	x0, x1, [x0]
10167c1ec:	bl	0x100132910
10167c1f0:	cbz	x1, 0x10167c300
10167c1f4:	ldr	x2, [sp, #0x188]
10167c1f8:	ldr	x3, [x2, #0x18]
10167c1fc:	cbnz	x3, 0x10167c224
10167c200:	ldp	x3, x4, [x2]
10167c204:	str	x4, [x2, #0x18]
10167c208:	adrp	x27, 44086 ; 0x10c2b2000
10167c20c:	ldr	w4, [x27, #0x360]
10167c210:	cbz	w4, 0x10167c220
10167c214:	ldr	x4, [x2, #0x10]
10167c218:	bl	0x100091de0
10167c21c:	stp	x3, x4, [x25]
10167c220:	str	x3, [x2, #0x10]
10167c224:	ldp	x3, x4, [x2, #0x50]
10167c228:	cbnz	x3, 0x10167c26c
10167c22c:	cbz	x4, 0x10167c26c
10167c230:	adrp	x0, 28033 ; 0x1083fd000
10167c234:	add	x0, x0, #0x1c8
10167c238:	bl	0x100021410
10167c23c:	orr	x1, xzr, #0x1
10167c240:	strb	w1, [x0]
10167c244:	adrp	x27, 44086 ; 0x10c2b2000
10167c248:	ldr	w1, [x27, #0x360]
10167c24c:	cbnz	w1, 0x10167c258
10167c250:	ldr	x2, [sp, #0x188]
10167c254:	b	0x10167c268
10167c258:	ldr	x2, [sp, #0x188]
10167c25c:	ldr	x3, [x2, #0x50]
10167c260:	bl	0x100091de0
10167c264:	stp	x0, x3, [x25]
10167c268:	str	x0, [x2, #0x50]
10167c26c:	ldp	x0, x1, [x2]
10167c270:	bl	0x10167be90
10167c274:	str	x0, [sp, #0x100]
10167c278:	stp	x1, x2, [sp, #0xb8]
10167c27c:	bl	0x1000876c0
10167c280:	str	x0, [sp, #0x130]
10167c284:	mov	x1, x0
10167c288:	adrp	x2, 7339 ; 0x103327000
10167c28c:	add	x2, x2, #0x86c
10167c290:	mov	x3, #0x9
10167c294:	adrp	x0, 27363 ; 0x10815f000
10167c298:	add	x0, x0, #0x458
10167c29c:	bl	0x10000ad40
10167c2a0:	orr	x2, xzr, #0x1
10167c2a4:	strb	w2, [x0]
10167c2a8:	adrp	x0, 27363 ; 0x10815f000
10167c2ac:	add	x0, x0, #0x458
10167c2b0:	ldr	x1, [sp, #0x130]
10167c2b4:	adrp	x2, 7363 ; 0x10333f000
10167c2b8:	add	x2, x2, #0xc50
10167c2bc:	mov	x3, #0xa
10167c2c0:	bl	0x10000ad40
10167c2c4:	orr	x2, xzr, #0x1
10167c2c8:	strb	w2, [x0]
10167c2cc:	adrp	x0, 27363 ; 0x10815f000
10167c2d0:	add	x0, x0, #0x458
10167c2d4:	ldr	x1, [sp, #0x130]
10167c2d8:	adrp	x2, 7363 ; 0x10333f000
10167c2dc:	add	x2, x2, #0xc5a
10167c2e0:	mov	x3, #0xa
10167c2e4:	bl	0x10000ad40
10167c2e8:	orr	x2, xzr, #0x1
10167c2ec:	strb	w2, [x0]
10167c2f0:	mov	x2, xzr
10167c2f4:	ldr	x3, [sp, #0xb8]
10167c2f8:	ldr	x4, [sp, #0x100]
10167c2fc:	b	0x10167c310
10167c300:	ldp	x29, x30, [sp, #-0x8]
10167c304:	add	sp, sp, #0x180
10167c308:	ret
10167c30c:	add	x2, x2, #0x1
10167c310:	cmp	x3, x2
10167c314:	b.le	0x10167c398
10167c318:	str	x2, [sp, #0xa8]
10167c31c:	add	x5, x4, x2, lsl #4
10167c320:	ldp	x0, x5, [x5]
10167c324:	str	x5, [sp, #0xe8]
10167c328:	str	x0, [sp, #0x128]
10167c32c:	mov	x6, xzr
10167c330:	b	0x10167c338
10167c334:	orr	x6, xzr, #0x1
10167c338:	cmp	x6, #0x0
10167c33c:	b.gt	0x10167c38c
10167c340:	cmp	x5, #0x6
10167c344:	b.ne	0x10167c334
10167c348:	str	x6, [sp, #0x80]
10167c34c:	adrp	x1, 7277 ; 0x1032e9000
10167c350:	add	x1, x1, #0x24c
10167c354:	mov	x2, x5
10167c358:	bl	0x10000c320
10167c35c:	tbnz	w0, #0x0, 0x10167c378
10167c360:	ldr	x0, [sp, #0x128]
10167c364:	ldr	x2, [sp, #0xa8]
10167c368:	ldr	x3, [sp, #0xb8]
10167c36c:	ldr	x4, [sp, #0x100]
10167c370:	ldr	x5, [sp, #0xe8]
10167c374:	b	0x10167c334
10167c378:	ldr	x2, [sp, #0xa8]
10167c37c:	ldr	x3, [sp, #0xb8]
10167c380:	ldr	x4, [sp, #0x100]
10167c384:	ldr	x0, [sp, #0x80]
10167c388:	b	0x10167c390
10167c38c:	mov	x0, #-0x1
10167c390:	tbnz	x0, #0x3f, 0x10167c30c
10167c394:	b	0x10167d04c
10167c398:	mov	x0, #-0x1
10167c39c:	tbz	x0, #0x3f, 0x10167c3d0
10167c3a0:	adrp	x5, 7245 ; 0x1032c9000
10167c3a4:	add	x5, x5, #0xc76
10167c3a8:	orr	x1, xzr, #0x2
10167c3ac:	stp	x5, x1, [sp, #0x148]
10167c3b0:	adrp	x5, 7245 ; 0x1032c9000
10167c3b4:	add	x5, x5, #0xc78
10167c3b8:	stp	x5, x1, [sp, #0x158]
10167c3bc:	adrp	x5, 7245 ; 0x1032c9000
10167c3c0:	add	x5, x5, #0xc7a
10167c3c4:	stp	x5, x1, [sp, #0x168]
10167c3c8:	mov	x5, xzr
10167c3cc:	b	0x10167c7f0
10167c3d0:	nop
10167c3d4:	ldr	x5, [sp, #0x188]
10167c3d8:	ldr	x6, [x5, #0x40]
10167c3dc:	cbnz	x6, 0x10167c3e8
10167c3e0:	orr	x6, xzr, #0x100000
10167c3e4:	str	x6, [x5, #0x40]
10167c3e8:	mov	x0, x4
10167c3ec:	mov	x1, x3
10167c3f0:	ldr	x2, [sp, #0xc0]
10167c3f4:	adrp	x3, 7277 ; 0x1032e9000
10167c3f8:	add	x3, x3, #0x24c
10167c3fc:	orr	x4, xzr, #0x6
10167c400:	bl	0x10167bee0
10167c404:	cbz	x1, 0x10167c430
10167c408:	ldr	x4, [x0]
10167c40c:	cmp	x4, #0x1
10167c410:	b.ne	0x10167c430
10167c414:	nop
10167c418:	ldr	x4, [sp, #0x188]
10167c41c:	ldr	x5, [x4, #0x48]
10167c420:	cbnz	x5, 0x10167c448
10167c424:	orr	x5, xzr, #0x2000
10167c428:	str	x5, [x4, #0x48]
10167c42c:	b	0x10167c448
10167c430:	nop
10167c434:	ldr	x4, [sp, #0x188]
10167c438:	ldr	x5, [x4, #0x48]
10167c43c:	cbnz	x5, 0x10167c448
10167c440:	mov	x5, #0xffff
10167c444:	str	x5, [x4, #0x48]
10167c448:	nop
10167c44c:	ldr	x5, [x4, #0x50]
10167c450:	cbnz	x5, 0x10167c490
10167c454:	adrp	x0, 28033 ; 0x1083fd000
10167c458:	add	x0, x0, #0x1c8
10167c45c:	bl	0x100021410
10167c460:	orr	x1, xzr, #0x1
10167c464:	strb	w1, [x0]
10167c468:	adrp	x27, 44086 ; 0x10c2b2000
10167c46c:	ldr	w1, [x27, #0x360]
10167c470:	cbnz	w1, 0x10167c47c
10167c474:	ldr	x4, [sp, #0x188]
10167c478:	b	0x10167c48c
10167c47c:	ldr	x4, [sp, #0x188]
10167c480:	ldr	x5, [x4, #0x50]
10167c484:	bl	0x100091de0
10167c488:	stp	x0, x5, [x25]
10167c48c:	str	x0, [x4, #0x50]
10167c490:	ldp	x5, x6, [x4, #0x50]
10167c494:	ldrb	w5, [x5]
10167c498:	tbz	w5, #0x0, 0x10167c4ac
10167c49c:	nop
10167c4a0:	cbnz	x6, 0x10167c4ac
10167c4a4:	orr	x5, xzr, #0x1000
10167c4a8:	str	x5, [x4, #0x58]
10167c4ac:	nop
10167c4b0:	ldr	x5, [x4, #0x70]
10167c4b4:	cbnz	x5, 0x10167c4f4
10167c4b8:	adrp	x0, 28033 ; 0x1083fd000
10167c4bc:	add	x0, x0, #0x1c8
10167c4c0:	bl	0x100021410
10167c4c4:	orr	x1, xzr, #0x1
10167c4c8:	strb	w1, [x0]
10167c4cc:	adrp	x27, 44086 ; 0x10c2b2000
10167c4d0:	ldr	w1, [x27, #0x360]
10167c4d4:	cbnz	w1, 0x10167c4e0
10167c4d8:	ldr	x4, [sp, #0x188]
10167c4dc:	b	0x10167c4f0
10167c4e0:	ldr	x4, [sp, #0x188]
10167c4e4:	ldr	x5, [x4, #0x70]
10167c4e8:	bl	0x100091de0
10167c4ec:	stp	x0, x5, [x25]
10167c4f0:	str	x0, [x4, #0x70]
10167c4f4:	nop
10167c4f8:	ldr	x5, [x4, #0x78]
10167c4fc:	cbnz	x5, 0x10167c53c
10167c500:	adrp	x0, 28033 ; 0x1083fd000
10167c504:	add	x0, x0, #0x1c8
10167c508:	bl	0x100021410
10167c50c:	orr	x1, xzr, #0x1
10167c510:	strb	w1, [x0]
10167c514:	adrp	x27, 44086 ; 0x10c2b2000
10167c518:	ldr	w1, [x27, #0x360]
10167c51c:	cbnz	w1, 0x10167c528
10167c520:	ldr	x4, [sp, #0x188]
10167c524:	b	0x10167c538
10167c528:	ldr	x4, [sp, #0x188]
10167c52c:	ldr	x5, [x4, #0x78]
10167c530:	bl	0x100091de0
10167c534:	stp	x0, x5, [x25]
10167c538:	str	x0, [x4, #0x78]
10167c53c:	nop
10167c540:	ldr	x5, [x4, #0x80]
10167c544:	cbnz	x5, 0x10167c584
10167c548:	adrp	x0, 28033 ; 0x1083fd000
10167c54c:	add	x0, x0, #0x1c8
10167c550:	bl	0x100021410
10167c554:	orr	x1, xzr, #0x1
10167c558:	strb	w1, [x0]
10167c55c:	adrp	x27, 44086 ; 0x10c2b2000
10167c560:	ldr	w1, [x27, #0x360]
10167c564:	cbnz	w1, 0x10167c570
10167c568:	ldr	x4, [sp, #0x188]
10167c56c:	b	0x10167c580
10167c570:	ldr	x4, [sp, #0x188]
10167c574:	ldr	x5, [x4, #0x80]
10167c578:	bl	0x100091de0
10167c57c:	stp	x0, x5, [x25]
10167c580:	str	x0, [x4, #0x80]
10167c584:	ldr	x5, [x4, #0x68]
10167c588:	cbnz	x5, 0x10167c600
10167c58c:	ldr	x0, [sp, #0x130]
10167c590:	cbnz	x0, 0x10167c59c
10167c594:	mov	x1, xzr
10167c598:	b	0x10167c5c4
10167c59c:	adrp	x2, 27363 ; 0x10815f000
10167c5a0:	add	x2, x2, #0x458
10167c5a4:	mov	x1, x0
10167c5a8:	mov	x0, x2
10167c5ac:	bl	0x100087ae0
10167c5b0:	adrp	x2, 27363 ; 0x10815f000
10167c5b4:	add	x2, x2, #0x458
10167c5b8:	cmp	x0, x2
10167c5bc:	b.ne	0x10167c7dc
10167c5c0:	ldr	x4, [sp, #0x188]
10167c5c4:	adrp	x27, 44086 ; 0x10c2b2000
10167c5c8:	ldr	w5, [x27, #0x360]
10167c5cc:	cbz	w5, 0x10167c5dc
10167c5d0:	ldr	x5, [x4, #0x68]
10167c5d4:	bl	0x100091de0
10167c5d8:	stp	x1, x5, [x25]
10167c5dc:	str	x1, [x4, #0x68]
10167c5e0:	adrp	x0, 27363 ; 0x10815f000
10167c5e4:	add	x0, x0, #0x458
10167c5e8:	adrp	x2, 7480 ; 0x1033b4000
10167c5ec:	add	x2, x2, #0x2a3
10167c5f0:	orr	x3, xzr, #0xf
10167c5f4:	bl	0x10000ad40
10167c5f8:	orr	x4, xzr, #0x1
10167c5fc:	strb	w4, [x0]
10167c600:	orr	x0, xzr, #0x6
10167c604:	adrp	x1, 7277 ; 0x1032e9000
10167c608:	add	x1, x1, #0x24c
10167c60c:	str	x0, [sp, #0xf0]
10167c610:	str	x1, [sp, #0x138]
10167c614:	nop
10167c618:	adrp	x0, 44029 ; 0x10c279000
10167c61c:	add	x0, x0, #0x6e0
10167c620:	orr	x1, xzr, #0x2
10167c624:	orr	x2, xzr, #0x1
10167c628:	bl	0x10025ecd0
10167c62c:	strb	w0, [sp, #0x5f]
10167c630:	adrp	x0, 28112 ; 0x10844c000
10167c634:	add	x0, x0, #0x5a8
10167c638:	bl	0x100021410
10167c63c:	str	x0, [sp, #0x140]
10167c640:	ldr	x3, [sp, #0x188]
10167c644:	ldp	x0, x1, [x3]
10167c648:	bl	0x100086fc0
10167c64c:	adrp	x3, 28032 ; 0x1083fc000
10167c650:	add	x3, x3, #0xdc8
10167c654:	ldr	x4, [sp, #0x140]
10167c658:	str	x3, [x4]
10167c65c:	adrp	x27, 44086 ; 0x10c2b2000
10167c660:	ldr	w3, [x27, #0x360]
10167c664:	cbz	w3, 0x10167c674
10167c668:	ldr	x2, [x4, #0x8]
10167c66c:	bl	0x100091de0
10167c670:	stp	x0, x2, [x25]
10167c674:	str	x0, [x4, #0x8]
10167c678:	ldr	x0, [sp, #0x138]
10167c67c:	ldr	x1, [sp, #0xf0]
10167c680:	bl	0x100086fc0
10167c684:	adrp	x2, 28032 ; 0x1083fc000
10167c688:	add	x2, x2, #0xdc8
10167c68c:	ldr	x3, [sp, #0x140]
10167c690:	str	x2, [x3, #0x10]
10167c694:	adrp	x27, 44086 ; 0x10c2b2000
10167c698:	ldr	w2, [x27, #0x360]
10167c69c:	cbz	w2, 0x10167c6ac
10167c6a0:	ldr	x1, [x3, #0x18]
10167c6a4:	bl	0x100091de0
10167c6a8:	stp	x0, x1, [x25]
10167c6ac:	str	x0, [x3, #0x18]
10167c6b0:	ldr	x1, [sp, #0x188]
10167c6b4:	ldr	x0, [x1, #0x40]
10167c6b8:	bl	0x100086f50
10167c6bc:	adrp	x1, 28032 ; 0x1083fc000
10167c6c0:	add	x1, x1, #0xf88
10167c6c4:	ldr	x2, [sp, #0x140]
10167c6c8:	str	x1, [x2, #0x20]
10167c6cc:	adrp	x27, 44086 ; 0x10c2b2000
10167c6d0:	ldr	w1, [x27, #0x360]
10167c6d4:	cbz	w1, 0x10167c6e4
10167c6d8:	ldr	x1, [x2, #0x28]
10167c6dc:	bl	0x100091de0
10167c6e0:	stp	x0, x1, [x25]
10167c6e4:	str	x0, [x2, #0x28]
10167c6e8:	ldr	x1, [sp, #0x188]
10167c6ec:	ldr	x0, [x1, #0x48]
10167c6f0:	bl	0x100086f50
10167c6f4:	adrp	x1, 28032 ; 0x1083fc000
10167c6f8:	add	x1, x1, #0xf88
10167c6fc:	ldr	x2, [sp, #0x140]
10167c700:	str	x1, [x2, #0x30]
10167c704:	adrp	x27, 44086 ; 0x10c2b2000
10167c708:	ldr	w1, [x27, #0x360]
10167c70c:	cbz	w1, 0x10167c71c
10167c710:	ldr	x1, [x2, #0x38]
10167c714:	bl	0x100091de0
10167c718:	stp	x0, x1, [x25]
10167c71c:	str	x0, [x2, #0x38]
10167c720:	ldr	x1, [sp, #0x188]
10167c724:	ldr	x3, [x1, #0x50]
10167c728:	ldrb	w3, [x3]
10167c72c:	adrp	x4, 28033 ; 0x1083fd000
10167c730:	add	x4, x4, #0x1c8
10167c734:	str	x4, [x2, #0x40]
10167c738:	adrp	x4, 9829 ; 0x103ce1000
10167c73c:	add	x4, x4, #0x740
10167c740:	add	x3, x4, x3, lsl #3
10167c744:	adrp	x27, 44086 ; 0x10c2b2000
10167c748:	ldr	w4, [x27, #0x360]
10167c74c:	cbz	w4, 0x10167c75c
10167c750:	ldr	x4, [x2, #0x48]
10167c754:	bl	0x100091dd0
10167c758:	str	x4, [x25]
10167c75c:	str	x3, [x2, #0x48]
10167c760:	ldr	x0, [x1, #0x58]
10167c764:	bl	0x100086f50
10167c768:	adrp	x1, 28032 ; 0x1083fc000
10167c76c:	add	x1, x1, #0xf88
10167c770:	ldr	x8, [sp, #0x140]
10167c774:	str	x1, [x8, #0x50]
10167c778:	adrp	x27, 44086 ; 0x10c2b2000
10167c77c:	ldr	w1, [x27, #0x360]
10167c780:	cbz	w1, 0x10167c790
10167c784:	ldr	x11, [x8, #0x58]
10167c788:	bl	0x100091de0
10167c78c:	stp	x0, x11, [x25]
10167c790:	str	x0, [x8, #0x58]
10167c794:	ldrb	w0, [sp, #0x5f]
10167c798:	tbz	w0, #0x0, 0x10167c7d0
10167c79c:	nop
10167c7a0:	mov	x0, xzr
10167c7a4:	mov	x1, xzr
10167c7a8:	orr	x2, xzr, #0x2
10167c7ac:	mov	x3, xzr
10167c7b0:	orr	x4, xzr, #0x1
10167c7b4:	mov	x5, xzr
10167c7b8:	adrp	x6, 7966 ; 0x10359a000
10167c7bc:	add	x6, x6, #0x22
10167c7c0:	mov	x7, #0xa7
10167c7c4:	orr	x9, xzr, #0x6
10167c7c8:	mov	x10, x9
10167c7cc:	bl	0x10025ade0
10167c7d0:	ldp	x29, x30, [sp, #-0x8]
10167c7d4:	add	sp, sp, #0x180
10167c7d8:	ret
10167c7dc:	mov	x1, x2
10167c7e0:	adrp	x2, 28214 ; 0x1084b2000
10167c7e4:	add	x2, x2, #0x178
10167c7e8:	bl	0x10001d790
10167c7ec:	add	x5, x5, #0x1
10167c7f0:	cmp	x3, x5
10167c7f4:	b.le	0x10167c88c
10167c7f8:	str	x5, [sp, #0x88]
10167c7fc:	add	x6, x4, x5, lsl #4
10167c800:	ldp	x0, x2, [x6]
10167c804:	str	x2, [sp, #0xe0]
10167c808:	str	x0, [sp, #0x120]
10167c80c:	mov	x6, xzr
10167c810:	b	0x10167c818
10167c814:	add	x6, x6, #0x1
10167c818:	cmp	x6, #0x3
10167c81c:	b.ge	0x10167c880
10167c820:	add	x7, sp, #0x148
10167c824:	add	x8, x7, x6, lsl #4
10167c828:	ldp	x8, x9, [x8]
10167c82c:	cmp	x9, x2
10167c830:	b.ne	0x10167c814
10167c834:	str	x6, [sp, #0x60]
10167c838:	mov	x1, x8
10167c83c:	bl	0x10000c320
10167c840:	tbnz	w0, #0x0, 0x10167c868
10167c844:	ldr	x0, [sp, #0x120]
10167c848:	orr	x1, xzr, #0x2
10167c84c:	ldr	x2, [sp, #0xe0]
10167c850:	ldr	x3, [sp, #0xb8]
10167c854:	ldr	x4, [sp, #0x100]
10167c858:	ldr	x5, [sp, #0x88]
10167c85c:	ldr	x6, [sp, #0x60]
10167c860:	add	x7, sp, #0x148
10167c864:	b	0x10167c814
10167c868:	orr	x1, xzr, #0x2
10167c86c:	ldr	x3, [sp, #0xb8]
10167c870:	ldr	x4, [sp, #0x100]
10167c874:	ldr	x5, [sp, #0x88]
10167c878:	ldr	x0, [sp, #0x60]
10167c87c:	b	0x10167c884
10167c880:	mov	x0, #-0x1
10167c884:	tbnz	x0, #0x3f, 0x10167c7ec
10167c888:	b	0x10167d044
10167c88c:	mov	x0, #-0x1
10167c890:	tbz	x0, #0x3f, 0x10167c89c
10167c894:	mov	x5, xzr
10167c898:	b	0x10167c9ec
10167c89c:	nop
10167c8a0:	ldr	x3, [sp, #0x188]
10167c8a4:	ldr	x4, [x3, #0x40]
10167c8a8:	cbnz	x4, 0x10167c8b8
10167c8ac:	mov	x4, #0xf400
10167c8b0:	movk	x4, #0x1, lsl #16
10167c8b4:	str	x4, [x3, #0x40]
10167c8b8:	nop
10167c8bc:	ldr	x4, [x3, #0x48]
10167c8c0:	cbnz	x4, 0x10167c8cc
10167c8c4:	orr	x4, xzr, #0x10000
10167c8c8:	str	x4, [x3, #0x48]
10167c8cc:	nop
10167c8d0:	ldr	x4, [x3, #0x50]
10167c8d4:	cbnz	x4, 0x10167c918
10167c8d8:	adrp	x0, 28033 ; 0x1083fd000
10167c8dc:	add	x0, x0, #0x1c8
10167c8e0:	bl	0x100021410
10167c8e4:	orr	x1, xzr, #0x1
10167c8e8:	strb	w1, [x0]
10167c8ec:	adrp	x27, 44086 ; 0x10c2b2000
10167c8f0:	ldr	w1, [x27, #0x360]
10167c8f4:	cbnz	w1, 0x10167c900
10167c8f8:	ldr	x3, [sp, #0x188]
10167c8fc:	b	0x10167c910
10167c900:	ldr	x3, [sp, #0x188]
10167c904:	ldr	x4, [x3, #0x50]
10167c908:	bl	0x100091de0
10167c90c:	stp	x0, x4, [x25]
10167c910:	str	x0, [x3, #0x50]
10167c914:	orr	x1, xzr, #0x2
10167c918:	nop
10167c91c:	ldr	x4, [x3, #0x70]
10167c920:	cbnz	x4, 0x10167c964
10167c924:	adrp	x0, 28033 ; 0x1083fd000
10167c928:	add	x0, x0, #0x1c8
10167c92c:	bl	0x100021410
10167c930:	orr	x1, xzr, #0x1
10167c934:	strb	w1, [x0]
10167c938:	adrp	x27, 44086 ; 0x10c2b2000
10167c93c:	ldr	w1, [x27, #0x360]
10167c940:	cbnz	w1, 0x10167c94c
10167c944:	ldr	x3, [sp, #0x188]
10167c948:	b	0x10167c95c
10167c94c:	ldr	x3, [sp, #0x188]
10167c950:	ldr	x4, [x3, #0x70]
10167c954:	bl	0x100091de0
10167c958:	stp	x0, x4, [x25]
10167c95c:	str	x0, [x3, #0x70]
10167c960:	orr	x1, xzr, #0x2
10167c964:	ldr	x4, [x3, #0x68]
10167c968:	cbnz	x4, 0x10167c9c8
10167c96c:	ldr	x0, [sp, #0x130]
10167c970:	cbnz	x0, 0x10167c97c
10167c974:	mov	x0, xzr
10167c978:	b	0x10167c9ac
10167c97c:	adrp	x2, 27363 ; 0x10815f000
10167c980:	add	x2, x2, #0x458
10167c984:	mov	x1, x0
10167c988:	mov	x0, x2
10167c98c:	bl	0x100087ae0
10167c990:	adrp	x2, 27363 ; 0x10815f000
10167c994:	add	x2, x2, #0x458
10167c998:	cmp	x0, x2
10167c99c:	b.ne	0x10167c9d8
10167c9a0:	ldr	x3, [sp, #0x188]
10167c9a4:	mov	x0, x1
10167c9a8:	orr	x1, xzr, #0x2
10167c9ac:	adrp	x27, 44086 ; 0x10c2b2000
10167c9b0:	ldr	w4, [x27, #0x360]
10167c9b4:	cbz	w4, 0x10167c9c4
10167c9b8:	ldr	x4, [x3, #0x68]
10167c9bc:	bl	0x100091de0
10167c9c0:	stp	x0, x4, [x25]
10167c9c4:	str	x0, [x3, #0x68]
10167c9c8:	orr	x0, xzr, #0xf
10167c9cc:	adrp	x1, 7480 ; 0x1033b4000
10167c9d0:	add	x1, x1, #0xbe5
10167c9d4:	b	0x10167c60c
10167c9d8:	mov	x1, x2
10167c9dc:	adrp	x2, 28214 ; 0x1084b2000
10167c9e0:	add	x2, x2, #0x178
10167c9e4:	bl	0x10001d790
10167c9e8:	add	x5, x5, #0x1
10167c9ec:	cmp	x3, x5
10167c9f0:	b.le	0x10167ca78
10167c9f4:	str	x5, [sp, #0xa0]
10167c9f8:	add	x6, x4, x5, lsl #4
10167c9fc:	ldp	x0, x2, [x6]
10167ca00:	str	x2, [sp, #0xd8]
10167ca04:	str	x0, [sp, #0x118]
10167ca08:	mov	x6, xzr
10167ca0c:	b	0x10167ca14
10167ca10:	orr	x6, xzr, #0x1
10167ca14:	cmp	x6, #0x0
10167ca18:	b.gt	0x10167ca6c
10167ca1c:	cmp	x2, #0x3
10167ca20:	b.ne	0x10167ca10
10167ca24:	str	x6, [sp, #0x78]
10167ca28:	adrp	x1, 7247 ; 0x1032cb000
10167ca2c:	add	x1, x1, #0x750
10167ca30:	bl	0x10000c320
10167ca34:	tbnz	w0, #0x0, 0x10167ca54
10167ca38:	ldr	x0, [sp, #0x118]
10167ca3c:	orr	x1, xzr, #0x2
10167ca40:	ldr	x2, [sp, #0xd8]
10167ca44:	ldr	x3, [sp, #0xb8]
10167ca48:	ldr	x4, [sp, #0x100]
10167ca4c:	ldr	x5, [sp, #0xa0]
10167ca50:	b	0x10167ca10
10167ca54:	orr	x1, xzr, #0x2
10167ca58:	ldr	x3, [sp, #0xb8]
10167ca5c:	ldr	x4, [sp, #0x100]
10167ca60:	ldr	x5, [sp, #0xa0]
10167ca64:	ldr	x0, [sp, #0x78]
10167ca68:	b	0x10167ca70
10167ca6c:	mov	x0, #-0x1
10167ca70:	tbnz	x0, #0x3f, 0x10167c9e8
10167ca74:	b	0x10167d03c
10167ca78:	mov	x0, #-0x1
10167ca7c:	tbz	x0, #0x3f, 0x10167ca88
10167ca80:	mov	x5, xzr
10167ca84:	b	0x10167cd18
10167ca88:	mov	x0, x4
10167ca8c:	mov	x1, x3
10167ca90:	ldr	x2, [sp, #0xc0]
10167ca94:	adrp	x3, 7247 ; 0x1032cb000
10167ca98:	add	x3, x3, #0x750
10167ca9c:	orr	x4, xzr, #0x3
10167caa0:	bl	0x10167bee0
10167caa4:	str	x0, [sp, #0xf8]
10167caa8:	str	x1, [sp, #0xb0]
10167caac:	mov	x5, xzr
10167cab0:	mov	x2, x1
10167cab4:	ldr	x1, [sp, #0xb8]
10167cab8:	mov	x3, x0
10167cabc:	ldr	x0, [sp, #0x100]
10167cac0:	b	0x10167cac8
10167cac4:	add	x5, x5, #0x1
10167cac8:	cmp	x1, x5
10167cacc:	b.le	0x10167cb5c
10167cad0:	str	x5, [sp, #0x98]
10167cad4:	add	x4, x0, x5, lsl #4
10167cad8:	ldp	x4, x6, [x4]
10167cadc:	str	x6, [sp, #0xc8]
10167cae0:	str	x4, [sp, #0x108]
10167cae4:	mov	x7, xzr
10167cae8:	b	0x10167caf0
10167caec:	orr	x7, xzr, #0x1
10167caf0:	cmp	x7, #0x0
10167caf4:	b.gt	0x10167cb50
10167caf8:	cmp	x6, #0x2
10167cafc:	b.ne	0x10167caec
10167cb00:	str	x7, [sp, #0x70]
10167cb04:	mov	x0, x4
10167cb08:	adrp	x1, 7245 ; 0x1032c9000
10167cb0c:	add	x1, x1, #0xc7c
10167cb10:	mov	x2, x6
10167cb14:	bl	0x10000c320
10167cb18:	tbnz	w0, #0x0, 0x10167cb38
10167cb1c:	ldr	x0, [sp, #0x100]
10167cb20:	ldp	x2, x1, [sp, #0xb0]
10167cb24:	ldr	x3, [sp, #0xf8]
10167cb28:	ldr	x4, [sp, #0x108]
10167cb2c:	ldr	x5, [sp, #0x98]
10167cb30:	ldr	x6, [sp, #0xc8]
10167cb34:	b	0x10167caec
10167cb38:	ldr	x0, [sp, #0x100]
10167cb3c:	ldp	x2, x1, [sp, #0xb0]
10167cb40:	ldr	x3, [sp, #0xf8]
10167cb44:	ldr	x5, [sp, #0x98]
10167cb48:	ldr	x4, [sp, #0x70]
10167cb4c:	b	0x10167cb54
10167cb50:	mov	x4, #-0x1
10167cb54:	tbnz	x4, #0x3f, 0x10167cac4
10167cb58:	b	0x10167cd0c
10167cb5c:	mov	x0, #-0x1
10167cb60:	tbnz	x0, #0x3f, 0x10167cb98
10167cb64:	nop
10167cb68:	ldr	x3, [sp, #0x188]
10167cb6c:	ldr	x4, [x3, #0x40]
10167cb70:	cbnz	x4, 0x10167cb80
10167cb74:	mov	x4, #0xf400
10167cb78:	movk	x4, #0x1, lsl #16
10167cb7c:	str	x4, [x3, #0x40]
10167cb80:	nop
10167cb84:	ldr	x4, [x3, #0x48]
10167cb88:	cbnz	x4, 0x10167cc08
10167cb8c:	orr	x4, xzr, #0x4000
10167cb90:	str	x4, [x3, #0x48]
10167cb94:	b	0x10167cc08
10167cb98:	cbz	x2, 0x10167cbd8
10167cb9c:	ldr	x3, [x3]
10167cba0:	cmp	x3, #0x3
10167cba4:	b.ne	0x10167cbd8
10167cba8:	nop
10167cbac:	ldr	x3, [sp, #0x188]
10167cbb0:	ldr	x4, [x3, #0x40]
10167cbb4:	cbnz	x4, 0x10167cbc0
10167cbb8:	orr	x4, xzr, #0x4000
10167cbbc:	str	x4, [x3, #0x40]
10167cbc0:	nop
10167cbc4:	ldr	x4, [x3, #0x48]
10167cbc8:	cbnz	x4, 0x10167cc08
10167cbcc:	orr	x4, xzr, #0x1000
10167cbd0:	str	x4, [x3, #0x48]
10167cbd4:	b	0x10167cc08
10167cbd8:	nop
10167cbdc:	ldr	x3, [sp, #0x188]
10167cbe0:	ldr	x4, [x3, #0x40]
10167cbe4:	cbnz	x4, 0x10167cbf4
10167cbe8:	mov	x4, #0xf400
10167cbec:	movk	x4, #0x1, lsl #16
10167cbf0:	str	x4, [x3, #0x40]
10167cbf4:	nop
10167cbf8:	ldr	x4, [x3, #0x48]
10167cbfc:	cbnz	x4, 0x10167cc08
10167cc00:	orr	x4, xzr, #0x1000
10167cc04:	str	x4, [x3, #0x48]
10167cc08:	nop
10167cc0c:	ldr	x4, [x3, #0x50]
10167cc10:	cbnz	x4, 0x10167cc48
10167cc14:	adrp	x0, 28033 ; 0x1083fd000
10167cc18:	add	x0, x0, #0x1c8
10167cc1c:	bl	0x100021410
10167cc20:	adrp	x27, 44086 ; 0x10c2b2000
10167cc24:	ldr	w1, [x27, #0x360]
10167cc28:	cbnz	w1, 0x10167cc34
10167cc2c:	ldr	x3, [sp, #0x188]
10167cc30:	b	0x10167cc44
10167cc34:	ldr	x3, [sp, #0x188]
10167cc38:	ldr	x4, [x3, #0x50]
10167cc3c:	bl	0x100091de0
10167cc40:	stp	x0, x4, [x25]
10167cc44:	str	x0, [x3, #0x50]
10167cc48:	nop
10167cc4c:	ldr	x4, [x3, #0x70]
10167cc50:	cbnz	x4, 0x10167cc90
10167cc54:	adrp	x0, 28033 ; 0x1083fd000
10167cc58:	add	x0, x0, #0x1c8
10167cc5c:	bl	0x100021410
10167cc60:	orr	x1, xzr, #0x1
10167cc64:	strb	w1, [x0]
10167cc68:	adrp	x27, 44086 ; 0x10c2b2000
10167cc6c:	ldr	w1, [x27, #0x360]
10167cc70:	cbnz	w1, 0x10167cc7c
10167cc74:	ldr	x3, [sp, #0x188]
10167cc78:	b	0x10167cc8c
10167cc7c:	ldr	x3, [sp, #0x188]
10167cc80:	ldr	x4, [x3, #0x70]
10167cc84:	bl	0x100091de0
10167cc88:	stp	x0, x4, [x25]
10167cc8c:	str	x0, [x3, #0x70]
10167cc90:	ldr	x4, [x3, #0x68]
10167cc94:	cbnz	x4, 0x10167ccec
10167cc98:	ldr	x0, [sp, #0x130]
10167cc9c:	cbnz	x0, 0x10167cca8
10167cca0:	mov	x1, xzr
10167cca4:	b	0x10167ccd0
10167cca8:	adrp	x2, 27363 ; 0x10815f000
10167ccac:	add	x2, x2, #0x458
10167ccb0:	mov	x1, x0
10167ccb4:	mov	x0, x2
10167ccb8:	bl	0x100087ae0
10167ccbc:	adrp	x2, 27363 ; 0x10815f000
10167ccc0:	add	x2, x2, #0x458
10167ccc4:	cmp	x0, x2
10167ccc8:	b.ne	0x10167ccfc
10167cccc:	ldr	x3, [sp, #0x188]
10167ccd0:	adrp	x27, 44086 ; 0x10c2b2000
10167ccd4:	ldr	w4, [x27, #0x360]
10167ccd8:	cbz	w4, 0x10167cce8
10167ccdc:	ldr	x4, [x3, #0x68]
10167cce0:	bl	0x100091de0
10167cce4:	stp	x1, x4, [x25]
10167cce8:	str	x1, [x3, #0x68]
10167ccec:	orr	x0, xzr, #0x3
10167ccf0:	adrp	x1, 7247 ; 0x1032cb000
10167ccf4:	add	x1, x1, #0x750
10167ccf8:	b	0x10167c60c
10167ccfc:	mov	x1, x2
10167cd00:	adrp	x2, 28214 ; 0x1084b2000
10167cd04:	add	x2, x2, #0x178
10167cd08:	bl	0x10001d790
10167cd0c:	mov	x0, x5
10167cd10:	b	0x10167cb60
10167cd14:	add	x5, x5, #0x1
10167cd18:	cmp	x3, x5
10167cd1c:	b.le	0x10167cda4
10167cd20:	str	x5, [sp, #0x90]
10167cd24:	add	x6, x4, x5, lsl #4
10167cd28:	ldp	x0, x2, [x6]
10167cd2c:	str	x2, [sp, #0xd0]
10167cd30:	str	x0, [sp, #0x110]
10167cd34:	mov	x6, xzr
10167cd38:	b	0x10167cd40
10167cd3c:	orr	x6, xzr, #0x1
10167cd40:	cmp	x6, #0x0
10167cd44:	b.gt	0x10167cd98
10167cd48:	cmp	x2, #0x6
10167cd4c:	b.ne	0x10167cd3c
10167cd50:	str	x6, [sp, #0x68]
10167cd54:	adrp	x1, 7277 ; 0x1032e9000
10167cd58:	add	x1, x1, #0x43e
10167cd5c:	bl	0x10000c320
10167cd60:	tbnz	w0, #0x0, 0x10167cd80
10167cd64:	ldr	x0, [sp, #0x110]
10167cd68:	orr	x1, xzr, #0x2
10167cd6c:	ldr	x2, [sp, #0xd0]
10167cd70:	ldr	x3, [sp, #0xb8]
10167cd74:	ldr	x4, [sp, #0x100]
10167cd78:	ldr	x5, [sp, #0x90]
10167cd7c:	b	0x10167cd3c
10167cd80:	orr	x1, xzr, #0x2
10167cd84:	ldr	x3, [sp, #0xb8]
10167cd88:	ldr	x4, [sp, #0x100]
10167cd8c:	ldr	x5, [sp, #0x90]
10167cd90:	ldr	x0, [sp, #0x68]
10167cd94:	b	0x10167cd9c
10167cd98:	mov	x0, #-0x1
10167cd9c:	tbnz	x0, #0x3f, 0x10167cd14
10167cda0:	b	0x10167d034
10167cda4:	mov	x0, #-0x1
10167cda8:	tbnz	x0, #0x3f, 0x10167cf08
10167cdac:	nop
10167cdb0:	ldr	x5, [sp, #0x188]
10167cdb4:	ldr	x6, [x5, #0x40]
10167cdb8:	cbnz	x6, 0x10167cdc8
10167cdbc:	mov	x6, #0xd40
10167cdc0:	movk	x6, #0x3, lsl #16
10167cdc4:	str	x6, [x5, #0x40]
10167cdc8:	nop
10167cdcc:	ldr	x6, [x5, #0x48]
10167cdd0:	cbnz	x6, 0x10167cddc
10167cdd4:	orr	x6, xzr, #0x2000
10167cdd8:	str	x6, [x5, #0x48]
10167cddc:	mov	x0, x4
10167cde0:	mov	x1, x3
10167cde4:	ldr	x2, [sp, #0xc0]
10167cde8:	bl	0x10167c110
10167cdec:	ldr	x3, [sp, #0x188]
10167cdf0:	ldr	x4, [x3, #0x50]
10167cdf4:	cbnz	x4, 0x10167ce38
10167cdf8:	strb	w0, [sp, #0x5e]
10167cdfc:	adrp	x0, 28033 ; 0x1083fd000
10167ce00:	add	x0, x0, #0x1c8
10167ce04:	bl	0x100021410
10167ce08:	ldrb	w1, [sp, #0x5e]
10167ce0c:	strb	w1, [x0]
10167ce10:	adrp	x27, 44086 ; 0x10c2b2000
10167ce14:	ldr	w1, [x27, #0x360]
10167ce18:	cbnz	w1, 0x10167ce24
10167ce1c:	ldr	x3, [sp, #0x188]
10167ce20:	b	0x10167ce34
10167ce24:	ldr	x3, [sp, #0x188]
10167ce28:	ldr	x4, [x3, #0x50]
10167ce2c:	bl	0x100091de0
10167ce30:	stp	x0, x4, [x25]
10167ce34:	str	x0, [x3, #0x50]
10167ce38:	ldp	x4, x5, [x3, #0x50]
10167ce3c:	ldrb	w4, [x4]
10167ce40:	tbz	w4, #0x0, 0x10167ce54
10167ce44:	nop
10167ce48:	cbnz	x5, 0x10167ce54
10167ce4c:	orr	x4, xzr, #0x1000
10167ce50:	str	x4, [x3, #0x58]
10167ce54:	nop
10167ce58:	ldr	x4, [x3, #0x70]
10167ce5c:	cbnz	x4, 0x10167ce9c
10167ce60:	adrp	x0, 28033 ; 0x1083fd000
10167ce64:	add	x0, x0, #0x1c8
10167ce68:	bl	0x100021410
10167ce6c:	orr	x1, xzr, #0x1
10167ce70:	strb	w1, [x0]
10167ce74:	adrp	x27, 44086 ; 0x10c2b2000
10167ce78:	ldr	w1, [x27, #0x360]
10167ce7c:	cbnz	w1, 0x10167ce88
10167ce80:	ldr	x3, [sp, #0x188]
10167ce84:	b	0x10167ce98
10167ce88:	ldr	x3, [sp, #0x188]
10167ce8c:	ldr	x4, [x3, #0x70]
10167ce90:	bl	0x100091de0
10167ce94:	stp	x0, x4, [x25]
10167ce98:	str	x0, [x3, #0x70]
10167ce9c:	ldr	x4, [x3, #0x68]
10167cea0:	cbnz	x4, 0x10167cef8
10167cea4:	ldr	x0, [sp, #0x130]
10167cea8:	cbnz	x0, 0x10167ceb4
10167ceac:	mov	x1, xzr
10167ceb0:	b	0x10167cedc
10167ceb4:	adrp	x2, 27363 ; 0x10815f000
10167ceb8:	add	x2, x2, #0x458
10167cebc:	mov	x1, x0
10167cec0:	mov	x0, x2
10167cec4:	bl	0x100087ae0
10167cec8:	adrp	x2, 27363 ; 0x10815f000
10167cecc:	add	x2, x2, #0x458
10167ced0:	cmp	x0, x2
10167ced4:	b.ne	0x10167d024
10167ced8:	ldr	x3, [sp, #0x188]
10167cedc:	adrp	x27, 44086 ; 0x10c2b2000
10167cee0:	ldr	w4, [x27, #0x360]
10167cee4:	cbz	w4, 0x10167cef4
10167cee8:	ldr	x4, [x3, #0x68]
10167ceec:	bl	0x100091de0
10167cef0:	stp	x1, x4, [x25]
10167cef4:	str	x1, [x3, #0x68]
10167cef8:	orr	x0, xzr, #0x6
10167cefc:	adrp	x1, 7277 ; 0x1032e9000
10167cf00:	add	x1, x1, #0x43e
10167cf04:	b	0x10167c60c
10167cf08:	nop
10167cf0c:	ldr	x3, [sp, #0x188]
10167cf10:	ldr	x4, [x3, #0x40]
10167cf14:	cbnz	x4, 0x10167cf20
10167cf18:	orr	x4, xzr, #0x8000
10167cf1c:	str	x4, [x3, #0x40]
10167cf20:	ldr	x4, [x3, #0x48]
10167cf24:	cbnz	x4, 0x10167cf38
10167cf28:	ldp	x0, x1, [x3]
10167cf2c:	bl	0x10167d070
10167cf30:	orr	x1, xzr, #0x2
10167cf34:	ldr	x3, [sp, #0x188]
10167cf38:	nop
10167cf3c:	ldr	x4, [x3, #0x48]
10167cf40:	cbnz	x4, 0x10167cf4c
10167cf44:	orr	x4, xzr, #0x1000
10167cf48:	str	x4, [x3, #0x48]
10167cf4c:	nop
10167cf50:	ldr	x4, [x3, #0x50]
10167cf54:	cbnz	x4, 0x10167cf90
10167cf58:	adrp	x0, 28033 ; 0x1083fd000
10167cf5c:	add	x0, x0, #0x1c8
10167cf60:	bl	0x100021410
10167cf64:	adrp	x27, 44086 ; 0x10c2b2000
10167cf68:	ldr	w1, [x27, #0x360]
10167cf6c:	cbnz	w1, 0x10167cf78
10167cf70:	ldr	x3, [sp, #0x188]
10167cf74:	b	0x10167cf88
10167cf78:	ldr	x3, [sp, #0x188]
10167cf7c:	ldr	x4, [x3, #0x50]
10167cf80:	bl	0x100091de0
10167cf84:	stp	x0, x4, [x25]
10167cf88:	str	x0, [x3, #0x50]
10167cf8c:	orr	x1, xzr, #0x2
10167cf90:	nop
10167cf94:	ldr	x4, [x3, #0x70]
10167cf98:	cbnz	x4, 0x10167cfd4
10167cf9c:	adrp	x0, 28033 ; 0x1083fd000
10167cfa0:	add	x0, x0, #0x1c8
10167cfa4:	bl	0x100021410
10167cfa8:	adrp	x27, 44086 ; 0x10c2b2000
10167cfac:	ldr	w1, [x27, #0x360]
10167cfb0:	cbnz	w1, 0x10167cfbc
10167cfb4:	ldr	x3, [sp, #0x188]
10167cfb8:	b	0x10167cfcc
10167cfbc:	ldr	x3, [sp, #0x188]
10167cfc0:	ldr	x4, [x3, #0x70]
10167cfc4:	bl	0x100091de0
10167cfc8:	stp	x0, x4, [x25]
10167cfcc:	str	x0, [x3, #0x70]
10167cfd0:	orr	x1, xzr, #0x2
10167cfd4:	ldr	x4, [x3, #0x78]
10167cfd8:	cbnz	x4, 0x10167d014
10167cfdc:	adrp	x0, 28033 ; 0x1083fd000
10167cfe0:	add	x0, x0, #0x1c8
10167cfe4:	bl	0x100021410
10167cfe8:	adrp	x27, 44086 ; 0x10c2b2000
10167cfec:	ldr	w1, [x27, #0x360]
10167cff0:	cbnz	w1, 0x10167cffc
10167cff4:	ldr	x3, [sp, #0x188]
10167cff8:	b	0x10167d00c
10167cffc:	ldr	x3, [sp, #0x188]
10167d000:	ldr	x4, [x3, #0x78]
10167d004:	bl	0x100091de0
10167d008:	stp	x0, x4, [x25]
10167d00c:	str	x0, [x3, #0x78]
10167d010:	orr	x1, xzr, #0x2
10167d014:	orr	x0, xzr, #0x7
10167d018:	adrp	x1, 7293 ; 0x1032fa000
10167d01c:	add	x1, x1, #0x838
10167d020:	b	0x10167c60c
10167d024:	mov	x1, x2
10167d028:	adrp	x2, 28213 ; 0x1084b2000
10167d02c:	add	x2, x2, #0x178
10167d030:	bl	0x10001d790
10167d034:	mov	x0, x5
10167d038:	b	0x10167cda8
10167d03c:	mov	x0, x5
10167d040:	b	0x10167ca7c
10167d044:	mov	x0, x5
10167d048:	b	0x10167c890
10167d04c:	mov	x0, x2
10167d050:	b	0x10167c39c
10167d054:	str	x0, [sp, #0x8]
10167d058:	mov	x3, x30
10167d05c:	bl	0x10008fe50
10167d060:	ldr	x0, [sp, #0x8]
10167d064:	b	0x10167c1c0
10167d068:	udf	#0x0
10167d06c:	udf	#0x0

# ====== 0x10167d070  google3/third_party/jetski/admin_controls/admincontrols.warnUnknownModelOutputDefault ======
10167d070:	ldr	x16, [x28, #0x10]
10167d074:	cmp	sp, x16
10167d078:	b.ls	0x10167d1b4
10167d07c:	str	x30, [sp, #-0x60]!
10167d080:	stur	x29, [sp, #-0x8]
10167d084:	sub	x29, sp, #0x8
10167d088:	stp	x0, x1, [sp, #0x68]
10167d08c:	bl	0x100086fc0
10167d090:	adrp	x1, 24880 ; 0x1077ad000
10167d094:	add	x1, x1, #0x780
10167d098:	adrp	x2, 28031 ; 0x1083fc000
10167d09c:	add	x2, x2, #0xdc8
10167d0a0:	mov	x3, x0
10167d0a4:	adrp	x4, 28032 ; 0x1083fd000
10167d0a8:	add	x4, x4, #0x1c8
10167d0ac:	adrp	x5, 9828 ; 0x103ce1000
10167d0b0:	add	x5, x5, #0x748
10167d0b4:	adrp	x0, 44027 ; 0x10c278000
10167d0b8:	add	x0, x0, #0x3c0
10167d0bc:	bl	0x10009e720
10167d0c0:	tbnz	w2, #0x0, 0x10167d1a4
10167d0c4:	orr	x0, xzr, #0x30
10167d0c8:	adrp	x1, 28109 ; 0x10844a000
10167d0cc:	add	x1, x1, #0xb38
10167d0d0:	orr	x2, xzr, #0x1
10167d0d4:	bl	0x100022750
10167d0d8:	str	x0, [sp, #0x50]
10167d0dc:	ldp	x0, x1, [sp, #0x68]
10167d0e0:	bl	0x100086fc0
10167d0e4:	adrp	x3, 28031 ; 0x1083fc000
10167d0e8:	add	x3, x3, #0xdc8
10167d0ec:	ldr	x4, [sp, #0x50]
10167d0f0:	str	x3, [x4]
10167d0f4:	adrp	x27, 44085 ; 0x10c2b2000
10167d0f8:	ldr	w3, [x27, #0x360]
10167d0fc:	cbz	w3, 0x10167d114
10167d100:	ldr	x2, [x4, #0x8]
10167d104:	ldr	x3, [x4, #0x18]
10167d108:	bl	0x100091df0
10167d10c:	stp	x0, x2, [x25]
10167d110:	str	x3, [x25, #0x10]
10167d114:	adrp	x2, 28032 ; 0x1083fd000
10167d118:	add	x2, x2, #0x8
10167d11c:	stp	x0, x2, [x4, #0x8]
10167d120:	adrp	x2, 9702 ; 0x103c63000
10167d124:	add	x2, x2, #0xa88
10167d128:	str	x2, [x4, #0x18]
10167d12c:	ldp	x0, x1, [sp, #0x68]
10167d130:	bl	0x100086fc0
10167d134:	adrp	x2, 28031 ; 0x1083fc000
10167d138:	add	x2, x2, #0xdc8
10167d13c:	ldr	x8, [sp, #0x50]
10167d140:	str	x2, [x8, #0x20]
10167d144:	adrp	x27, 44085 ; 0x10c2b2000
10167d148:	ldr	w2, [x27, #0x360]
10167d14c:	cbz	w2, 0x10167d15c
10167d150:	ldr	x11, [x8, #0x28]
10167d154:	bl	0x100091de0
10167d158:	stp	x0, x11, [x25]
10167d15c:	str	x0, [x8, #0x28]
10167d160:	nop
10167d164:	mov	x0, xzr
10167d168:	mov	x1, xzr
10167d16c:	orr	x2, xzr, #0x2
10167d170:	orr	x3, xzr, #0x1
10167d174:	mov	x4, xzr
10167d178:	mov	x5, xzr
10167d17c:	adrp	x6, 7975 ; 0x1035a4000
10167d180:	add	x6, x6, #0x150
10167d184:	mov	x7, #0xd8
10167d188:	orr	x9, xzr, #0x3
10167d18c:	mov	x10, x9
10167d190:	bl	0x10025ade0
10167d194:	orr	x0, xzr, #0x1
10167d198:	ldur	x29, [sp, #-0x8]
10167d19c:	ldr	x30, [sp], #0x60
10167d1a0:	ret
10167d1a4:	mov	x0, xzr
10167d1a8:	ldur	x29, [sp, #-0x8]
10167d1ac:	ldr	x30, [sp], #0x60
10167d1b0:	ret
10167d1b4:	stp	x0, x1, [sp, #0x8]
10167d1b8:	mov	x3, x30
10167d1bc:	bl	0x10008fe50
10167d1c0:	ldp	x0, x1, [sp, #0x8]
10167d1c4:	b	0x10167d070
10167d1c8:	udf	#0x0
10167d1cc:	udf	#0x0

# ====== 0x10167d1d0  google3/third_party/jetski/admin_controls/admincontrols.defaultAdminSettingsPathForOS ======
10167d1d0:	ldr	x16, [x28, #0x10]
10167d1d4:	cmp	sp, x16
10167d1d8:	b.ls	0x10167d2e0
10167d1dc:	str	x30, [sp, #-0x50]!
10167d1e0:	stur	x29, [sp, #-0x8]
10167d1e4:	sub	x29, sp, #0x8
10167d1e8:	str	x0, [sp, #0x58]
10167d1ec:	cmp	x1, #0x6
10167d1f0:	b.ne	0x10167d230
10167d1f4:	ldr	w2, [x0]
10167d1f8:	mov	x3, #0x6164
10167d1fc:	movk	x3, #0x7772, lsl #16
10167d200:	cmp	w2, w3
10167d204:	b.ne	0x10167d2c8
10167d208:	ldrh	w2, [x0, #0x4]
10167d20c:	mov	x3, #0x6e69
10167d210:	cmp	w2, w3
10167d214:	b.ne	0x10167d2c8
10167d218:	adrp	x0, 7868 ; 0x103539000
10167d21c:	add	x0, x0, #0xc8b
10167d220:	orr	x1, xzr, #0x3c
10167d224:	ldur	x29, [sp, #-0x8]
10167d228:	ldr	x30, [sp], #0x50
10167d22c:	ret
10167d230:	cmp	x1, #0x7
10167d234:	b.ne	0x10167d2c8
10167d238:	ldr	w3, [x0]
10167d23c:	mov	x4, #0x6977
10167d240:	movk	x4, #0x646e, lsl #16
10167d244:	cmp	w3, w4
10167d248:	b.ne	0x10167d2c8
10167d24c:	ldrh	w3, [x0, #0x4]
10167d250:	mov	x4, #0x776f
10167d254:	cmp	w3, w4
10167d258:	b.ne	0x10167d2c8
10167d25c:	ldrb	w3, [x0, #0x6]
10167d260:	cmp	w3, #0x73
10167d264:	b.ne	0x10167d2c8
10167d268:	ldr	x3, [x2]
10167d26c:	adrp	x0, 7388 ; 0x103359000
10167d270:	add	x0, x0, #0x8ea
10167d274:	mov	x1, #0xb
10167d278:	mov	x26, x2
10167d27c:	blr	x3
10167d280:	cmp	x1, #0x0
10167d284:	orr	x2, xzr, #0xe
10167d288:	csel	x2, x2, x1, eq
10167d28c:	adrp	x3, 7459 ; 0x1033a0000
10167d290:	add	x3, x3, #0x989
10167d294:	csel	x3, x3, x0, eq
10167d298:	stp	x3, x2, [sp, #0x28]
10167d29c:	adrp	x2, 7714 ; 0x10349f000
10167d2a0:	add	x2, x2, #0x14b
10167d2a4:	orr	x3, xzr, #0x1f
10167d2a8:	stp	x2, x3, [sp, #0x38]
10167d2ac:	add	x0, sp, #0x28
10167d2b0:	orr	x1, xzr, #0x2
10167d2b4:	mov	x2, x1
10167d2b8:	bl	0x1001670e0
10167d2bc:	ldur	x29, [sp, #-0x8]
10167d2c0:	ldr	x30, [sp], #0x50
10167d2c4:	ret
10167d2c8:	adrp	x0, 7753 ; 0x1034c6000
10167d2cc:	add	x0, x0, #0x5ec
10167d2d0:	mov	x1, #0x24
10167d2d4:	ldur	x29, [sp, #-0x8]
10167d2d8:	ldr	x30, [sp], #0x50
10167d2dc:	ret
10167d2e0:	stp	x0, x1, [sp, #0x8]
10167d2e4:	str	x2, [sp, #0x18]
10167d2e8:	mov	x3, x30
10167d2ec:	bl	0x10008fe50
10167d2f0:	ldp	x0, x1, [sp, #0x8]
10167d2f4:	ldr	x2, [sp, #0x18]
10167d2f8:	b	0x10167d1d0
10167d2fc:	udf	#0x0

# ====== 0x10167d300  google3/third_party/jetski/admin_controls/admincontrols.(*AdminSettings).Validate ======
10167d300:	ldr	x16, [x28, #0x10]
10167d304:	sub	x17, sp, #0x150
10167d308:	cmp	x17, x16
10167d30c:	b.ls	0x10167de14
10167d310:	sub	x20, sp, #0x1d0
10167d314:	stp	x29, x30, [x20, #-0x8]
10167d318:	mov	sp, x20
10167d31c:	sub	x29, sp, #0x8
10167d320:	cbz	x0, 0x10167da6c
10167d324:	str	x0, [sp, #0x1d8]
10167d328:	ldr	x2, [x0, #0x10]
10167d32c:	cbnz	x2, 0x10167d338
10167d330:	mov	x2, xzr
10167d334:	b	0x10167d34c
10167d338:	ldp	x0, x1, [x2]
10167d33c:	bl	0x100132910
10167d340:	cmp	x1, #0x0
10167d344:	cset	x2, ne
10167d348:	ldr	x0, [sp, #0x1d8]
10167d34c:	tbz	w2, #0x0, 0x10167d488
10167d350:	ldr	x2, [x0, #0x10]
10167d354:	ldp	x0, x1, [x2]
10167d358:	bl	0x100132910
10167d35c:	bl	0x1002ac980
10167d360:	cbnz	x1, 0x10167d9c0
10167d364:	ldp	x2, x3, [x0]
10167d368:	cmp	x3, #0x4
10167d36c:	b.ne	0x10167d384
10167d370:	ldr	w4, [x2]
10167d374:	mov	x5, #0x7468
10167d378:	movk	x5, #0x7074, lsl #16
10167d37c:	cmp	w4, w5
10167d380:	b.eq	0x10167d47c
10167d384:	cmp	x3, #0x5
10167d388:	b.ne	0x10167d3ac
10167d38c:	ldr	w4, [x2]
10167d390:	mov	x5, #0x7468
10167d394:	movk	x5, #0x7074, lsl #16
10167d398:	cmp	w4, w5
10167d39c:	b.ne	0x10167d3ac
10167d3a0:	ldrb	w4, [x2, #0x4]
10167d3a4:	cmp	w4, #0x73
10167d3a8:	b.eq	0x10167d47c
10167d3ac:	str	x0, [sp, #0x68]
10167d3b0:	cmp	x3, #0x6
10167d3b4:	b.ne	0x10167d3dc
10167d3b8:	ldr	w3, [x2]
10167d3bc:	mov	x4, #0x6f73
10167d3c0:	movk	x4, #0x6b63, lsl #16
10167d3c4:	cmp	w3, w4
10167d3c8:	b.ne	0x10167d3dc
10167d3cc:	ldrh	w2, [x2, #0x4]
10167d3d0:	mov	x3, #0x3573
10167d3d4:	cmp	w2, w3
10167d3d8:	b.eq	0x10167d47c
10167d3dc:	add	x2, sp, #0x188
10167d3e0:	stp	xzr, xzr, [x2]
10167d3e4:	stp	xzr, xzr, [x2, #0x10]
10167d3e8:	ldr	x2, [sp, #0x1d8]
10167d3ec:	ldr	x2, [x2, #0x10]
10167d3f0:	ldp	x0, x1, [x2]
10167d3f4:	bl	0x100086fc0
10167d3f8:	adrp	x2, 28031 ; 0x1083fc000
10167d3fc:	add	x2, x2, #0xdc8
10167d400:	stp	x2, x0, [sp, #0x188]
10167d404:	ldr	x2, [sp, #0x68]
10167d408:	ldp	x0, x1, [x2]
10167d40c:	bl	0x100086fc0
10167d410:	adrp	x2, 28031 ; 0x1083fc000
10167d414:	add	x2, x2, #0xdc8
10167d418:	stp	x2, x0, [sp, #0x198]
10167d41c:	adrp	x0, 7907 ; 0x103560000
10167d420:	add	x0, x0, #0x8f7
10167d424:	mov	x1, #0x4a
10167d428:	add	x2, sp, #0x188
10167d42c:	orr	x3, xzr, #0x2
10167d430:	mov	x4, x3
10167d434:	bl	0x10010f4d0
10167d438:	cbnz	x0, 0x10167d470
10167d43c:	nop
10167d440:	orr	x0, xzr, #0x10
10167d444:	adrp	x1, 28587 ; 0x108628000
10167d448:	add	x1, x1, #0xa78
10167d44c:	orr	x2, xzr, #0x1
10167d450:	bl	0x100021d10
10167d454:	adrp	x3, 7907 ; 0x103560000
10167d458:	add	x3, x3, #0x8f7
10167d45c:	mov	x4, #0x4a
10167d460:	stp	x3, x4, [x0]
10167d464:	mov	x1, x0
10167d468:	adrp	x0, 30905 ; 0x108f36000
10167d46c:	add	x0, x0, #0xfe8
10167d470:	ldp	x29, x30, [sp, #-0x8]
10167d474:	add	sp, sp, #0x1d0
10167d478:	ret
10167d47c:	ldr	x2, [x0, #0x30]
10167d480:	cbz	x2, 0x10167d940
10167d484:	ldr	x0, [sp, #0x1d8]
10167d488:	ldr	x2, [x0, #0x18]
10167d48c:	cbz	x2, 0x10167d58c
10167d490:	ldp	x3, x4, [x2, #0x18]
10167d494:	cbz	x4, 0x10167d58c
10167d498:	cmp	x4, #0x5
10167d49c:	b.ne	0x10167d4c0
10167d4a0:	ldr	w5, [x3]
10167d4a4:	mov	x6, #0x6567
10167d4a8:	movk	x6, #0x616e, lsl #16
10167d4ac:	cmp	w5, w6
10167d4b0:	b.ne	0x10167d4c0
10167d4b4:	ldrb	w5, [x3, #0x4]
10167d4b8:	cmp	w5, #0x69
10167d4bc:	b.eq	0x10167d58c
10167d4c0:	cmp	x4, #0x6
10167d4c4:	b.ne	0x10167d4ec
10167d4c8:	ldr	w4, [x3]
10167d4cc:	mov	x5, #0x706f
10167d4d0:	movk	x5, #0x6e65, lsl #16
10167d4d4:	cmp	w4, w5
10167d4d8:	b.ne	0x10167d4ec
10167d4dc:	ldrh	w3, [x3, #0x4]
10167d4e0:	mov	x4, #0x6961
10167d4e4:	cmp	w3, w4
10167d4e8:	b.eq	0x10167d58c
10167d4ec:	add	x2, sp, #0x148
10167d4f0:	stp	xzr, xzr, [x2]
10167d4f4:	stp	xzr, xzr, [x2, #0x10]
10167d4f8:	stp	xzr, xzr, [x2, #0x20]
10167d4fc:	ldr	x2, [x0, #0x18]
10167d500:	ldp	x0, x1, [x2, #0x18]
10167d504:	bl	0x100086fc0
10167d508:	adrp	x2, 28031 ; 0x1083fc000
10167d50c:	add	x2, x2, #0xdc8
10167d510:	stp	x2, x0, [sp, #0x148]
10167d514:	adrp	x3, 24629 ; 0x1076b2000
10167d518:	add	x3, x3, #0x250
10167d51c:	stp	x2, x3, [sp, #0x158]
10167d520:	adrp	x3, 24629 ; 0x1076b2000
10167d524:	add	x3, x3, #0x260
10167d528:	stp	x2, x3, [sp, #0x168]
10167d52c:	adrp	x0, 7854 ; 0x10352b000
10167d530:	add	x0, x0, #0x629
10167d534:	orr	x1, xzr, #0x38
10167d538:	add	x2, sp, #0x148
10167d53c:	orr	x3, xzr, #0x3
10167d540:	mov	x4, x3
10167d544:	bl	0x10010f4d0
10167d548:	cbnz	x0, 0x10167d580
10167d54c:	nop
10167d550:	orr	x0, xzr, #0x10
10167d554:	adrp	x1, 28587 ; 0x108628000
10167d558:	add	x1, x1, #0xa78
10167d55c:	orr	x2, xzr, #0x1
10167d560:	bl	0x100021d10
10167d564:	adrp	x3, 7854 ; 0x10352b000
10167d568:	add	x3, x3, #0x629
10167d56c:	orr	x4, xzr, #0x38
10167d570:	stp	x3, x4, [x0]
10167d574:	mov	x1, x0
10167d578:	adrp	x0, 30905 ; 0x108f36000
10167d57c:	add	x0, x0, #0xfe8
10167d580:	ldp	x29, x30, [sp, #-0x8]
10167d584:	add	sp, sp, #0x1d0
10167d588:	ret
10167d58c:	cbz	x2, 0x10167d924
10167d590:	ldr	x3, [x2]
10167d594:	cbz	x3, 0x10167d924
10167d598:	ldrb	w3, [x3]
10167d59c:	tbz	w3, #0x0, 0x10167d924
10167d5a0:	ldp	x0, x1, [x2, #0x8]
10167d5a4:	bl	0x100132910
10167d5a8:	cbz	x1, 0x10167d8e8
10167d5ac:	ldr	x2, [sp, #0x1d8]
10167d5b0:	ldr	x2, [x2, #0x18]
10167d5b4:	ldp	x0, x1, [x2, #0x8]
10167d5b8:	bl	0x1002ac980
10167d5bc:	cbnz	x1, 0x10167d83c
10167d5c0:	ldp	x4, x5, [x0]
10167d5c4:	cmp	x5, #0x4
10167d5c8:	b.ne	0x10167d5e0
10167d5cc:	ldr	w6, [x4]
10167d5d0:	mov	x7, #0x7468
10167d5d4:	movk	x7, #0x7074, lsl #16
10167d5d8:	cmp	w6, w7
10167d5dc:	b.eq	0x10167d6b4
10167d5e0:	str	x0, [sp, #0x60]
10167d5e4:	cmp	x5, #0x5
10167d5e8:	b.ne	0x10167d60c
10167d5ec:	ldr	w6, [x4]
10167d5f0:	mov	x7, #0x7468
10167d5f4:	movk	x7, #0x7074, lsl #16
10167d5f8:	cmp	w6, w7
10167d5fc:	b.ne	0x10167d60c
10167d600:	ldrb	w6, [x4, #0x4]
10167d604:	cmp	w6, #0x73
10167d608:	b.eq	0x10167d6ac
10167d60c:	add	x2, sp, #0x108
10167d610:	stp	xzr, xzr, [x2]
10167d614:	stp	xzr, xzr, [x2, #0x10]
10167d618:	ldr	x2, [sp, #0x1d8]
10167d61c:	ldr	x2, [x2, #0x18]
10167d620:	ldp	x0, x1, [x2, #0x8]
10167d624:	bl	0x100086fc0
10167d628:	adrp	x2, 28031 ; 0x1083fc000
10167d62c:	add	x2, x2, #0xdc8
10167d630:	stp	x2, x0, [sp, #0x108]
10167d634:	ldr	x2, [sp, #0x60]
10167d638:	ldp	x0, x1, [x2]
10167d63c:	bl	0x100086fc0
10167d640:	adrp	x2, 28031 ; 0x1083fc000
10167d644:	add	x2, x2, #0xdc8
10167d648:	stp	x2, x0, [sp, #0x118]
10167d64c:	adrp	x0, 7878 ; 0x103543000
10167d650:	add	x0, x0, #0x56c
10167d654:	orr	x1, xzr, #0x3f
10167d658:	add	x2, sp, #0x108
10167d65c:	orr	x3, xzr, #0x2
10167d660:	mov	x4, x3
10167d664:	bl	0x10010f4d0
10167d668:	cbnz	x0, 0x10167d6a0
10167d66c:	nop
10167d670:	orr	x0, xzr, #0x10
10167d674:	adrp	x1, 28587 ; 0x108628000
10167d678:	add	x1, x1, #0xa78
10167d67c:	orr	x2, xzr, #0x1
10167d680:	bl	0x100021d10
10167d684:	adrp	x3, 7878 ; 0x103543000
10167d688:	add	x3, x3, #0x56c
10167d68c:	orr	x4, xzr, #0x3f
10167d690:	stp	x3, x4, [x0]
10167d694:	mov	x1, x0
10167d698:	adrp	x0, 30905 ; 0x108f36000
10167d69c:	add	x0, x0, #0xfe8
10167d6a0:	ldp	x29, x30, [sp, #-0x8]
10167d6a4:	add	sp, sp, #0x1d0
10167d6a8:	ret
10167d6ac:	cmp	x5, #0x4
10167d6b0:	b	0x10167d6b8
10167d6b4:	cmp	x5, #0x4
10167d6b8:	ldp	x0, x1, [x0, #0x28]
10167d6bc:	cbz	x1, 0x10167d7bc
10167d6c0:	b.ne	0x10167d6f0
10167d6c4:	ldr	w4, [x4]
10167d6c8:	mov	x5, #0x7468
10167d6cc:	movk	x5, #0x7074, lsl #16
10167d6d0:	cmp	w4, w5
10167d6d4:	b.eq	0x10167d6e0
10167d6d8:	mov	x2, xzr
10167d6dc:	b	0x10167d6f4
10167d6e0:	bl	0x1002b03a0
10167d6e4:	bl	0x10167de30
10167d6e8:	eor	x2, x0, #0x1
10167d6ec:	b	0x10167d6f4
10167d6f0:	mov	x2, xzr
10167d6f4:	tbnz	w2, #0x0, 0x10167d73c
10167d6f8:	ldr	x4, [sp, #0x1d8]
10167d6fc:	ldr	x5, [x4, #0x18]
10167d700:	cbz	x5, 0x10167d928
10167d704:	ldr	x6, [x5, #0x50]
10167d708:	cbnz	x6, 0x10167d714
10167d70c:	ldr	x6, [x5, #0x60]
10167d710:	cbz	x6, 0x10167d928
10167d714:	ldp	x0, x1, [x5, #0x48]
10167d718:	ldp	x2, x3, [x5, #0x58]
10167d71c:	bl	0x101681310
10167d720:	ldp	x0, x1, [sp, #0x8]
10167d724:	cbnz	x0, 0x10167d730
10167d728:	ldr	x4, [sp, #0x1d8]
10167d72c:	b	0x10167d928
10167d730:	ldp	x29, x30, [sp, #-0x8]
10167d734:	add	sp, sp, #0x1d0
10167d738:	ret
10167d73c:	stp	xzr, xzr, [sp, #0xe8]
10167d740:	ldr	x2, [sp, #0x1d8]
10167d744:	ldr	x2, [x2, #0x18]
10167d748:	ldp	x0, x1, [x2, #0x8]
10167d74c:	bl	0x100086fc0
10167d750:	adrp	x2, 28031 ; 0x1083fc000
10167d754:	add	x2, x2, #0xdc8
10167d758:	stp	x2, x0, [sp, #0xe8]
10167d75c:	adrp	x0, 7949 ; 0x10358a000
10167d760:	add	x0, x0, #0xed8
10167d764:	mov	x1, #0x7a
10167d768:	add	x2, sp, #0xe8
10167d76c:	orr	x3, xzr, #0x1
10167d770:	mov	x4, x3
10167d774:	bl	0x10010f4d0
10167d778:	cbnz	x0, 0x10167d7b0
10167d77c:	nop
10167d780:	orr	x0, xzr, #0x10
10167d784:	adrp	x1, 28587 ; 0x108628000
10167d788:	add	x1, x1, #0xa78
10167d78c:	orr	x2, xzr, #0x1
10167d790:	bl	0x100021d10
10167d794:	adrp	x3, 7949 ; 0x10358a000
10167d798:	add	x3, x3, #0xed8
10167d79c:	mov	x4, #0x7a
10167d7a0:	stp	x3, x4, [x0]
10167d7a4:	mov	x1, x0
10167d7a8:	adrp	x0, 30905 ; 0x108f36000
10167d7ac:	add	x0, x0, #0xfe8
10167d7b0:	ldp	x29, x30, [sp, #-0x8]
10167d7b4:	add	sp, sp, #0x1d0
10167d7b8:	ret
10167d7bc:	stp	xzr, xzr, [sp, #0xf8]
10167d7c0:	ldr	x2, [sp, #0x1d8]
10167d7c4:	ldr	x2, [x2, #0x18]
10167d7c8:	ldp	x0, x1, [x2, #0x8]
10167d7cc:	bl	0x100086fc0
10167d7d0:	adrp	x2, 28031 ; 0x1083fc000
10167d7d4:	add	x2, x2, #0xdc8
10167d7d8:	stp	x2, x0, [sp, #0xf8]
10167d7dc:	adrp	x0, 7927 ; 0x103574000
10167d7e0:	add	x0, x0, #0x74
10167d7e4:	mov	x1, #0x59
10167d7e8:	add	x2, sp, #0xf8
10167d7ec:	orr	x3, xzr, #0x1
10167d7f0:	mov	x4, x3
10167d7f4:	bl	0x10010f4d0
10167d7f8:	cbnz	x0, 0x10167d830
10167d7fc:	nop
10167d800:	orr	x0, xzr, #0x10
10167d804:	adrp	x1, 28587 ; 0x108628000
10167d808:	add	x1, x1, #0xa78
10167d80c:	orr	x2, xzr, #0x1
10167d810:	bl	0x100021d10
10167d814:	adrp	x3, 7927 ; 0x103574000
10167d818:	add	x3, x3, #0x74
10167d81c:	mov	x4, #0x59
10167d820:	stp	x3, x4, [x0]
10167d824:	mov	x1, x0
10167d828:	adrp	x0, 30905 ; 0x108f36000
10167d82c:	add	x0, x0, #0xfe8
10167d830:	ldp	x29, x30, [sp, #-0x8]
10167d834:	add	sp, sp, #0x1d0
10167d838:	ret
10167d83c:	str	x2, [sp, #0x70]
10167d840:	str	x1, [sp, #0x48]
10167d844:	add	x2, sp, #0x128
10167d848:	stp	xzr, xzr, [x2]
10167d84c:	stp	xzr, xzr, [x2, #0x10]
10167d850:	ldr	x2, [sp, #0x1d8]
10167d854:	ldr	x2, [x2, #0x18]
10167d858:	ldp	x0, x1, [x2, #0x8]
10167d85c:	bl	0x100086fc0
10167d860:	adrp	x2, 28031 ; 0x1083fc000
10167d864:	add	x2, x2, #0xdc8
10167d868:	stp	x2, x0, [sp, #0x128]
10167d86c:	ldr	x0, [sp, #0x48]
10167d870:	cbz	x0, 0x10167d87c
10167d874:	ldr	x1, [x0, #0x8]
10167d878:	b	0x10167d880
10167d87c:	mov	x1, x0
10167d880:	ldr	x5, [sp, #0x70]
10167d884:	stp	x1, x5, [sp, #0x138]
10167d888:	adrp	x0, 7695 ; 0x10348c000
10167d88c:	add	x0, x0, #0x94f
10167d890:	mov	x1, #0x1d
10167d894:	add	x2, sp, #0x128
10167d898:	orr	x3, xzr, #0x2
10167d89c:	mov	x4, x3
10167d8a0:	bl	0x10010f4d0
10167d8a4:	cbnz	x0, 0x10167d8dc
10167d8a8:	nop
10167d8ac:	orr	x0, xzr, #0x10
10167d8b0:	adrp	x1, 28587 ; 0x108628000
10167d8b4:	add	x1, x1, #0xa78
10167d8b8:	orr	x2, xzr, #0x1
10167d8bc:	bl	0x100021d10
10167d8c0:	adrp	x3, 7695 ; 0x10348c000
10167d8c4:	add	x3, x3, #0x94f
10167d8c8:	mov	x4, #0x1d
10167d8cc:	stp	x3, x4, [x0]
10167d8d0:	mov	x1, x0
10167d8d4:	adrp	x0, 30905 ; 0x108f36000
10167d8d8:	add	x0, x0, #0xfe8
10167d8dc:	ldp	x29, x30, [sp, #-0x8]
10167d8e0:	add	sp, sp, #0x1d0
10167d8e4:	ret
10167d8e8:	orr	x0, xzr, #0x10
10167d8ec:	adrp	x1, 28587 ; 0x108628000
10167d8f0:	add	x1, x1, #0xa78
10167d8f4:	orr	x2, xzr, #0x1
10167d8f8:	bl	0x100021d10
10167d8fc:	adrp	x3, 7746 ; 0x1034bf000
10167d900:	add	x3, x3, #0x4f0
10167d904:	mov	x4, #0x23
10167d908:	stp	x3, x4, [x0]
10167d90c:	mov	x1, x0
10167d910:	adrp	x0, 30905 ; 0x108f36000
10167d914:	add	x0, x0, #0xfe8
10167d918:	ldp	x29, x30, [sp, #-0x8]
10167d91c:	add	sp, sp, #0x1d0
10167d920:	ret
10167d924:	mov	x4, x0
10167d928:	ldr	x2, [x4, #0x20]
10167d92c:	cbz	x2, 0x10167da80
10167d930:	ldp	x2, x3, [x2]
10167d934:	str	x3, [sp, #0x58]
10167d938:	mov	x0, xzr
10167d93c:	b	0x10167dd78
10167d940:	stp	xzr, xzr, [sp, #0x178]
10167d944:	ldr	x2, [sp, #0x1d8]
10167d948:	ldr	x2, [x2, #0x10]
10167d94c:	ldp	x0, x1, [x2]
10167d950:	bl	0x100086fc0
10167d954:	adrp	x2, 28031 ; 0x1083fc000
10167d958:	add	x2, x2, #0xdc8
10167d95c:	stp	x2, x0, [sp, #0x178]
10167d960:	adrp	x0, 7766 ; 0x1034d3000
10167d964:	add	x0, x0, #0xc54
10167d968:	mov	x1, #0x26
10167d96c:	add	x2, sp, #0x178
10167d970:	orr	x3, xzr, #0x1
10167d974:	mov	x4, x3
10167d978:	bl	0x10010f4d0
10167d97c:	cbnz	x0, 0x10167d9b4
10167d980:	nop
10167d984:	orr	x0, xzr, #0x10
10167d988:	adrp	x1, 28587 ; 0x108628000
10167d98c:	add	x1, x1, #0xa78
10167d990:	orr	x2, xzr, #0x1
10167d994:	bl	0x100021d10
10167d998:	adrp	x3, 7766 ; 0x1034d3000
10167d99c:	add	x3, x3, #0xc54
10167d9a0:	mov	x4, #0x26
10167d9a4:	stp	x3, x4, [x0]
10167d9a8:	mov	x1, x0
10167d9ac:	adrp	x0, 30905 ; 0x108f36000
10167d9b0:	add	x0, x0, #0xfe8
10167d9b4:	ldp	x29, x30, [sp, #-0x8]
10167d9b8:	add	sp, sp, #0x1d0
10167d9bc:	ret
10167d9c0:	str	x2, [sp, #0x78]
10167d9c4:	str	x1, [sp, #0x50]
10167d9c8:	add	x2, sp, #0x1a8
10167d9cc:	stp	xzr, xzr, [x2]
10167d9d0:	stp	xzr, xzr, [x2, #0x10]
10167d9d4:	ldr	x2, [sp, #0x1d8]
10167d9d8:	ldr	x2, [x2, #0x10]
10167d9dc:	ldp	x0, x1, [x2]
10167d9e0:	bl	0x100086fc0
10167d9e4:	adrp	x2, 28031 ; 0x1083fc000
10167d9e8:	add	x2, x2, #0xdc8
10167d9ec:	stp	x2, x0, [sp, #0x1a8]
10167d9f0:	ldr	x0, [sp, #0x50]
10167d9f4:	cbz	x0, 0x10167da00
10167d9f8:	ldr	x1, [x0, #0x8]
10167d9fc:	b	0x10167da04
10167da00:	mov	x1, x0
10167da04:	ldr	x5, [sp, #0x78]
10167da08:	stp	x1, x5, [sp, #0x1b8]
10167da0c:	adrp	x0, 7714 ; 0x10349f000
10167da10:	add	x0, x0, #0x16a
10167da14:	orr	x1, xzr, #0x1f
10167da18:	add	x2, sp, #0x1a8
10167da1c:	orr	x3, xzr, #0x2
10167da20:	mov	x4, x3
10167da24:	bl	0x10010f4d0
10167da28:	cbnz	x0, 0x10167da60
10167da2c:	nop
10167da30:	orr	x0, xzr, #0x10
10167da34:	adrp	x1, 28587 ; 0x108628000
10167da38:	add	x1, x1, #0xa78
10167da3c:	orr	x2, xzr, #0x1
10167da40:	bl	0x100021d10
10167da44:	adrp	x3, 7714 ; 0x10349f000
10167da48:	add	x3, x3, #0x16a
10167da4c:	orr	x4, xzr, #0x1f
10167da50:	stp	x3, x4, [x0]
10167da54:	mov	x1, x0
10167da58:	adrp	x0, 30905 ; 0x108f36000
10167da5c:	add	x0, x0, #0xfe8
10167da60:	ldp	x29, x30, [sp, #-0x8]
10167da64:	add	sp, sp, #0x1d0
10167da68:	ret
10167da6c:	mov	x0, xzr
10167da70:	mov	x1, xzr
10167da74:	ldp	x29, x30, [sp, #-0x8]
10167da78:	add	sp, sp, #0x1d0
10167da7c:	ret
10167da80:	ldr	x2, [x4, #0x28]
10167da84:	cbz	x2, 0x10167dc04
10167da88:	ldp	x3, x5, [x2]
10167da8c:	cbz	x5, 0x10167dc04
10167da90:	cmp	x5, #0x5
10167da94:	b.ne	0x10167dac0
10167da98:	ldr	w5, [x3]
10167da9c:	mov	x6, #0x7574
10167daa0:	movk	x6, #0x6272, lsl #16
10167daa4:	cmp	w5, w6
10167daa8:	b.ne	0x10167db50
10167daac:	ldrb	w3, [x3, #0x4]
10167dab0:	cmp	w3, #0x6f
10167dab4:	b.ne	0x10167db50
10167dab8:	orr	x0, xzr, #0x3
10167dabc:	b	0x10167db54
10167dac0:	cmp	x5, #0x7
10167dac4:	b.ne	0x10167db00
10167dac8:	ldr	w5, [x3]
10167dacc:	mov	x6, #0x6564
10167dad0:	movk	x6, #0x6166, lsl #16
10167dad4:	cmp	w5, w6
10167dad8:	b.ne	0x10167db50
10167dadc:	ldrh	w5, [x3, #0x4]
10167dae0:	mov	x6, #0x6c75
10167dae4:	cmp	w5, w6
10167dae8:	b.ne	0x10167db50
10167daec:	ldrb	w3, [x3, #0x6]
10167daf0:	cmp	w3, #0x74
10167daf4:	b.ne	0x10167db50
10167daf8:	orr	x0, xzr, #0x1
10167dafc:	b	0x10167db54
10167db00:	cmp	x5, #0xe
10167db04:	b.ne	0x10167db50
10167db08:	ldr	x5, [x3]
10167db0c:	mov	x6, #0x6572
10167db10:	movk	x6, #0x7571, lsl #16
10167db14:	movk	x6, #0x7365, lsl #32
10167db18:	movk	x6, #0x5f74, lsl #48
10167db1c:	cmp	x5, x6
10167db20:	b.ne	0x10167db50
10167db24:	ldr	w5, [x3, #0x8]
10167db28:	mov	x6, #0x6572
10167db2c:	movk	x6, #0x6976, lsl #16
10167db30:	cmp	w5, w6
10167db34:	b.ne	0x10167db50
10167db38:	ldrh	w3, [x3, #0xc]
10167db3c:	mov	x5, #0x7765
10167db40:	cmp	w3, w5
10167db44:	b.ne	0x10167db50
10167db48:	orr	x0, xzr, #0x2
10167db4c:	b	0x10167db54
10167db50:	mov	x0, xzr
10167db54:	cbnz	w0, 0x10167dc04
10167db58:	add	x3, sp, #0x98
10167db5c:	stp	xzr, xzr, [x3]
10167db60:	stp	xzr, xzr, [x3, #0x10]
10167db64:	stp	xzr, xzr, [x3, #0x20]
10167db68:	stp	xzr, xzr, [x3, #0x30]
10167db6c:	ldp	x0, x1, [x2]
10167db70:	bl	0x100086fc0
10167db74:	adrp	x2, 28031 ; 0x1083fc000
10167db78:	add	x2, x2, #0xdc8
10167db7c:	stp	x2, x0, [sp, #0x98]
10167db80:	adrp	x3, 24629 ; 0x1076b2000
10167db84:	add	x3, x3, #0x270
10167db88:	stp	x2, x3, [sp, #0xa8]
10167db8c:	adrp	x3, 24629 ; 0x1076b2000
10167db90:	add	x3, x3, #0x280
10167db94:	stp	x2, x3, [sp, #0xb8]
10167db98:	adrp	x3, 24629 ; 0x1076b2000
10167db9c:	add	x3, x3, #0x290
10167dba0:	stp	x2, x3, [sp, #0xc8]
10167dba4:	adrp	x0, 7900 ; 0x103559000
10167dba8:	add	x0, x0, #0xd81
10167dbac:	mov	x1, #0x47
10167dbb0:	add	x2, sp, #0x98
10167dbb4:	orr	x3, xzr, #0x4
10167dbb8:	mov	x4, x3
10167dbbc:	bl	0x10010f4d0
10167dbc0:	cbnz	x0, 0x10167dbf8
10167dbc4:	nop
10167dbc8:	orr	x0, xzr, #0x10
10167dbcc:	adrp	x1, 28587 ; 0x108628000
10167dbd0:	add	x1, x1, #0xa78
10167dbd4:	orr	x2, xzr, #0x1
10167dbd8:	bl	0x100021d10
10167dbdc:	adrp	x3, 7900 ; 0x103559000
10167dbe0:	add	x3, x3, #0xd81
10167dbe4:	mov	x4, #0x47
10167dbe8:	stp	x3, x4, [x0]
10167dbec:	mov	x1, x0
10167dbf0:	adrp	x0, 30905 ; 0x108f36000
10167dbf4:	add	x0, x0, #0xfe8
10167dbf8:	ldp	x29, x30, [sp, #-0x8]
10167dbfc:	add	sp, sp, #0x1d0
10167dc00:	ret
10167dc04:	ldr	x2, [x4, #0x30]
10167dc08:	cbz	x2, 0x10167dd50
10167dc0c:	ldp	x3, x4, [x2, #0x8]
10167dc10:	cbz	x4, 0x10167dd50
10167dc14:	cmp	x4, #0x8
10167dc18:	b.ne	0x10167dc40
10167dc1c:	ldr	x3, [x3]
10167dc20:	mov	x4, #0x6964
10167dc24:	movk	x4, #0x6173, lsl #16
10167dc28:	movk	x4, #0x6c62, lsl #32
10167dc2c:	movk	x4, #0x6465, lsl #48
10167dc30:	cmp	x3, x4
10167dc34:	b.ne	0x10167dcd0
10167dc38:	orr	x0, xzr, #0x1
10167dc3c:	b	0x10167dcd4
10167dc40:	cmp	x4, #0xc
10167dc44:	b.ne	0x10167dc80
10167dc48:	ldr	x4, [x3]
10167dc4c:	mov	x5, #0x6f6e
10167dc50:	movk	x5, #0x5f74, lsl #16
10167dc54:	movk	x5, #0x6e65, lsl #32
10167dc58:	movk	x5, #0x6f66, lsl #48
10167dc5c:	cmp	x4, x5
10167dc60:	b.ne	0x10167dcd0
10167dc64:	ldr	w3, [x3, #0x8]
10167dc68:	mov	x4, #0x6372
10167dc6c:	movk	x4, #0x6465, lsl #16
10167dc70:	cmp	w3, w4
10167dc74:	b.ne	0x10167dcd0
10167dc78:	orr	x0, xzr, #0x3
10167dc7c:	b	0x10167dcd4
10167dc80:	cmp	x4, #0xe
10167dc84:	b.ne	0x10167dcd0
10167dc88:	ldr	x4, [x3]
10167dc8c:	mov	x5, #0x6572
10167dc90:	movk	x5, #0x7571, lsl #16
10167dc94:	movk	x5, #0x7365, lsl #32
10167dc98:	movk	x5, #0x5f74, lsl #48
10167dc9c:	cmp	x4, x5
10167dca0:	b.ne	0x10167dcd0
10167dca4:	ldr	w4, [x3, #0x8]
10167dca8:	mov	x5, #0x6572
10167dcac:	movk	x5, #0x6976, lsl #16
10167dcb0:	cmp	w4, w5
10167dcb4:	b.ne	0x10167dcd0
10167dcb8:	ldrh	w3, [x3, #0xc]
10167dcbc:	mov	x4, #0x7765
10167dcc0:	cmp	w3, w4
10167dcc4:	b.ne	0x10167dcd0
10167dcc8:	orr	x0, xzr, #0x2
10167dccc:	b	0x10167dcd4
10167dcd0:	mov	x0, xzr
10167dcd4:	cbnz	w0, 0x10167dd50
10167dcd8:	stp	xzr, xzr, [sp, #0x88]
10167dcdc:	ldp	x0, x1, [x2, #0x8]
10167dce0:	bl	0x100086fc0
10167dce4:	adrp	x2, 28031 ; 0x1083fc000
10167dce8:	add	x2, x2, #0xdc8
10167dcec:	stp	x2, x0, [sp, #0x88]
10167dcf0:	adrp	x0, 7946 ; 0x103587000
10167dcf4:	add	x0, x0, #0x240
10167dcf8:	mov	x1, #0x74
10167dcfc:	add	x2, sp, #0x88
10167dd00:	orr	x3, xzr, #0x1
10167dd04:	mov	x4, x3
10167dd08:	bl	0x10010f4d0
10167dd0c:	cbnz	x0, 0x10167dd44
10167dd10:	nop
10167dd14:	orr	x0, xzr, #0x10
10167dd18:	adrp	x1, 28587 ; 0x108628000
10167dd1c:	add	x1, x1, #0xa78
10167dd20:	orr	x2, xzr, #0x1
10167dd24:	bl	0x100021d10
10167dd28:	adrp	x3, 7946 ; 0x103587000
10167dd2c:	add	x3, x3, #0x240
10167dd30:	mov	x4, #0x74
10167dd34:	stp	x3, x4, [x0]
10167dd38:	mov	x1, x0
10167dd3c:	adrp	x0, 30905 ; 0x108f36000
10167dd40:	add	x0, x0, #0xfe8
10167dd44:	ldp	x29, x30, [sp, #-0x8]
10167dd48:	add	sp, sp, #0x1d0
10167dd4c:	ret
10167dd50:	mov	x0, xzr
10167dd54:	mov	x1, xzr
10167dd58:	ldp	x29, x30, [sp, #-0x8]
10167dd5c:	add	sp, sp, #0x1d0
10167dd60:	ret
10167dd64:	ldr	x4, [sp, #0x80]
10167dd68:	add	x2, x4, #0x88
10167dd6c:	ldr	x4, [sp, #0x40]
10167dd70:	add	x0, x4, #0x1
10167dd74:	ldr	x3, [sp, #0x58]
10167dd78:	cmp	x0, x3
10167dd7c:	b.ge	0x10167de0c
10167dd80:	str	x0, [sp, #0x40]
10167dd84:	str	x2, [sp, #0x80]
10167dd88:	ldp	x0, x1, [x2]
10167dd8c:	bl	0x100132910
10167dd90:	cbnz	x1, 0x10167dd64
10167dd94:	stp	xzr, xzr, [sp, #0xd8]
10167dd98:	ldr	x0, [sp, #0x40]
10167dd9c:	bl	0x100086f50
10167dda0:	adrp	x1, 28032 ; 0x1083fd000
10167dda4:	add	x1, x1, #0x8
10167dda8:	stp	x1, x0, [sp, #0xd8]
10167ddac:	adrp	x0, 7753 ; 0x1034c6000
10167ddb0:	add	x0, x0, #0x610
10167ddb4:	mov	x1, #0x24
10167ddb8:	add	x2, sp, #0xd8
10167ddbc:	orr	x3, xzr, #0x1
10167ddc0:	mov	x4, x3
10167ddc4:	bl	0x10010f4d0
10167ddc8:	cbnz	x0, 0x10167de00
10167ddcc:	nop
10167ddd0:	orr	x0, xzr, #0x10
10167ddd4:	adrp	x1, 28587 ; 0x108628000
10167ddd8:	add	x1, x1, #0xa78
10167dddc:	orr	x2, xzr, #0x1
10167dde0:	bl	0x100021d10
10167dde4:	adrp	x3, 7753 ; 0x1034c6000
10167dde8:	add	x3, x3, #0x610
10167ddec:	mov	x4, #0x24
10167ddf0:	stp	x3, x4, [x0]
10167ddf4:	mov	x1, x0
10167ddf8:	adrp	x0, 30905 ; 0x108f36000
10167ddfc:	add	x0, x0, #0xfe8
10167de00:	ldp	x29, x30, [sp, #-0x8]
10167de04:	add	sp, sp, #0x1d0
10167de08:	ret
10167de0c:	ldr	x4, [sp, #0x1d8]
10167de10:	b	0x10167da80
10167de14:	str	x0, [sp, #0x8]
10167de18:	mov	x3, x30
10167de1c:	bl	0x10008fe50
10167de20:	ldr	x0, [sp, #0x8]
10167de24:	b	0x10167d300
10167de28:	udf	#0x0
10167de2c:	udf	#0x0

# ====== 0x10167de30  google3/third_party/jetski/admin_controls/admincontrols.isLoopbackHost ======
10167de30:	ldr	x16, [x28, #0x10]
10167de34:	cmp	sp, x16
10167de38:	b.ls	0x10167dec8
10167de3c:	str	x30, [sp, #-0x50]!
10167de40:	stur	x29, [sp, #-0x8]
10167de44:	sub	x29, sp, #0x8
10167de48:	stp	x0, x1, [sp, #0x58]
10167de4c:	adrp	x2, 7338 ; 0x103327000
10167de50:	add	x2, x2, #0x59c
10167de54:	mov	x3, #0x9
10167de58:	bl	0x100133210
10167de5c:	tbnz	w0, #0x0, 0x10167deb8
10167de60:	ldp	x0, x1, [sp, #0x58]
10167de64:	bl	0x1001da080
10167de68:	ldur	q0, [sp, #0x8]
10167de6c:	stur	q0, [sp, #0x38]
10167de70:	ldur	q0, [sp, #0x38]
10167de74:	stur	q0, [sp, #0x28]
10167de78:	tbz	w0, #0x0, 0x10167de88
10167de7c:	orr	x0, xzr, #0x10
10167de80:	add	x1, sp, #0x28
10167de84:	b	0x10167de90
10167de88:	mov	x0, xzr
10167de8c:	mov	x1, xzr
10167de90:	cbnz	x1, 0x10167de9c
10167de94:	mov	x0, xzr
10167de98:	b	0x10167deac
10167de9c:	mov	x2, x0
10167dea0:	mov	x0, x1
10167dea4:	mov	x1, x2
10167dea8:	bl	0x1001d7f90
10167deac:	ldur	x29, [sp, #-0x8]
10167deb0:	ldr	x30, [sp], #0x50
10167deb4:	ret
10167deb8:	orr	x0, xzr, #0x1
10167debc:	ldur	x29, [sp, #-0x8]
10167dec0:	ldr	x30, [sp], #0x50
10167dec4:	ret
10167dec8:	stp	x0, x1, [sp, #0x8]
10167decc:	mov	x3, x30
10167ded0:	bl	0x10008fe50
10167ded4:	ldp	x0, x1, [sp, #0x8]
10167ded8:	b	0x10167de30
10167dedc:	udf	#0x0

# ====== 0x10167dee0  google3/third_party/jetski/admin_controls/admincontrols.ParseAdminSettings ======
10167dee0:	ldr	x16, [x28, #0x10]
10167dee4:	sub	x17, sp, #0x20
10167dee8:	cmp	x17, x16
10167deec:	b.ls	0x10167e058
10167def0:	str	x30, [sp, #-0xa0]!
10167def4:	stur	x29, [sp, #-0x8]
10167def8:	sub	x29, sp, #0x8
10167defc:	stp	x1, x2, [sp, #0xb0]
10167df00:	str	x0, [sp, #0xa8]
10167df04:	bl	0x100122420
10167df08:	cbz	x1, 0x10167e040
10167df0c:	ldp	x0, x1, [sp, #0xa8]
10167df10:	ldr	x2, [sp, #0xb8]
10167df14:	bl	0x10162f470
10167df18:	stp	x3, x0, [sp, #0x60]
10167df1c:	stp	x1, x2, [sp, #0x50]
10167df20:	mov	x0, #0x50
10167df24:	adrp	x1, 30433 ; 0x108d5e000
10167df28:	add	x1, x1, #0xa18
10167df2c:	orr	x2, xzr, #0x1
10167df30:	bl	0x100022e60
10167df34:	str	x0, [sp, #0x90]
10167df38:	nop
10167df3c:	adrp	x3, 30906 ; 0x108f37000
10167df40:	add	x3, x3, #0xd08
10167df44:	adrp	x4, 43862 ; 0x10c1d3000
10167df48:	add	x4, x4, #0x7e0
10167df4c:	stp	x3, x4, [sp, #0x80]
10167df50:	ldr	x3, [sp, #0x60]
10167df54:	cmp	x3, #0x0
10167df58:	cset	x3, ne
10167df5c:	eor	x3, x3, #0x1
10167df60:	tst	w3, #0x1
10167df64:	ldr	x3, [sp, #0x58]
10167df68:	ldr	x4, [sp, #0xb8]
10167df6c:	csel	x2, x3, x4, ne
10167df70:	ldr	x3, [sp, #0x50]
10167df74:	ldr	x4, [sp, #0xb0]
10167df78:	csel	x1, x3, x4, ne
10167df7c:	ldr	x3, [sp, #0x68]
10167df80:	ldr	x4, [sp, #0xa8]
10167df84:	csel	x3, x3, x4, ne
10167df88:	mov	x4, x0
10167df8c:	add	x5, sp, #0x80
10167df90:	orr	x6, xzr, #0x1
10167df94:	mov	x7, x6
10167df98:	mov	x0, x3
10167df9c:	adrp	x3, 25858 ; 0x107b7f000
10167dfa0:	add	x3, x3, #0x328
10167dfa4:	bl	0x10021d2d0
10167dfa8:	cbz	x0, 0x10167e028
10167dfac:	stp	xzr, xzr, [sp, #0x70]
10167dfb0:	cbz	x0, 0x10167dfb8
10167dfb4:	ldr	x0, [x0, #0x8]
10167dfb8:	stp	x0, x1, [sp, #0x70]
10167dfbc:	adrp	x0, 7773 ; 0x1034da000
10167dfc0:	add	x0, x0, #0x2ab
10167dfc4:	mov	x1, #0x27
10167dfc8:	add	x2, sp, #0x70
10167dfcc:	orr	x3, xzr, #0x1
10167dfd0:	mov	x4, x3
10167dfd4:	bl	0x10010f4d0
10167dfd8:	cbnz	x0, 0x10167e010
10167dfdc:	nop
10167dfe0:	orr	x0, xzr, #0x10
10167dfe4:	adrp	x1, 28587 ; 0x108628000
10167dfe8:	add	x1, x1, #0xa78
10167dfec:	orr	x2, xzr, #0x1
10167dff0:	bl	0x100021d10
10167dff4:	adrp	x3, 7773 ; 0x1034da000
10167dff8:	add	x3, x3, #0x2ab
10167dffc:	mov	x4, #0x27
10167e000:	stp	x3, x4, [x0]
10167e004:	mov	x1, x0
10167e008:	adrp	x0, 30904 ; 0x108f36000
10167e00c:	add	x0, x0, #0xfe8
10167e010:	mov	x2, x1
10167e014:	mov	x1, x0
10167e018:	mov	x0, xzr
10167e01c:	ldur	x29, [sp, #-0x8]
10167e020:	ldr	x30, [sp], #0xa0
10167e024:	ret
10167e028:	ldr	x0, [sp, #0x90]
10167e02c:	mov	x1, xzr
10167e030:	mov	x2, xzr
10167e034:	ldur	x29, [sp, #-0x8]
10167e038:	ldr	x30, [sp], #0xa0
10167e03c:	ret
10167e040:	mov	x0, xzr
10167e044:	mov	x1, xzr
10167e048:	mov	x2, xzr
10167e04c:	ldur	x29, [sp, #-0x8]
10167e050:	ldr	x30, [sp], #0xa0
10167e054:	ret
10167e058:	stp	x0, x1, [sp, #0x8]
10167e05c:	str	x2, [sp, #0x18]
10167e060:	mov	x3, x30
10167e064:	bl	0x10008fe50
10167e068:	ldp	x0, x1, [sp, #0x8]
10167e06c:	ldr	x2, [sp, #0x18]
10167e070:	b	0x10167dee0
10167e074:	udf	#0x0
10167e078:	udf	#0x0
10167e07c:	udf	#0x0

# ====== 0x10167e080  google3/third_party/jetski/admin_controls/admincontrols.ParseEnvOverrides ======
10167e080:	ldr	x16, [x28, #0x10]
10167e084:	sub	x17, sp, #0x200
10167e088:	cmp	x17, x16
10167e08c:	b.ls	0x10167e904
10167e090:	sub	x20, sp, #0x280
10167e094:	stp	x29, x30, [x20, #-0x8]
10167e098:	mov	sp, x20
10167e09c:	sub	x29, sp, #0x8
10167e0a0:	cbnz	x0, 0x10167e0ac
10167e0a4:	adrp	x0, 31057 ; 0x108fcf000
10167e0a8:	add	x0, x0, #0xf08
10167e0ac:	str	x0, [sp, #0x110]
10167e0b0:	mov	x0, #0x50
10167e0b4:	adrp	x1, 30432 ; 0x108d5e000
10167e0b8:	add	x1, x1, #0xa18
10167e0bc:	orr	x2, xzr, #0x1
10167e0c0:	bl	0x100022e60
10167e0c4:	str	x0, [sp, #0x268]
10167e0c8:	adrp	x0, 30355 ; 0x108d11000
10167e0cc:	add	x0, x0, #0xf68
10167e0d0:	bl	0x100021410
10167e0d4:	str	x0, [sp, #0x270]
10167e0d8:	ldr	x26, [sp, #0x110]
10167e0dc:	ldr	x3, [x26]
10167e0e0:	adrp	x0, 7552 ; 0x1033fe000
10167e0e4:	add	x0, x0, #0x2b3
10167e0e8:	mov	x1, #0x13
10167e0ec:	blr	x3
10167e0f0:	str	x1, [sp, #0x60]
10167e0f4:	cbz	x1, 0x10167e158
10167e0f8:	ldr	x2, [sp, #0x270]
10167e0fc:	str	x1, [x2, #0x10]
10167e100:	adrp	x27, 44084 ; 0x10c2b2000
10167e104:	ldr	w3, [x27, #0x360]
10167e108:	cbz	w3, 0x10167e118
10167e10c:	ldr	x3, [x2, #0x8]
10167e110:	bl	0x100091de0
10167e114:	stp	x0, x3, [x25]
10167e118:	str	x0, [x2, #0x8]
10167e11c:	adrp	x0, 28031 ; 0x1083fd000
10167e120:	add	x0, x0, #0x1c8
10167e124:	bl	0x100021410
10167e128:	orr	x1, xzr, #0x1
10167e12c:	strb	w1, [x0]
10167e130:	adrp	x27, 44084 ; 0x10c2b2000
10167e134:	ldr	w1, [x27, #0x360]
10167e138:	cbnz	w1, 0x10167e144
10167e13c:	ldr	x2, [sp, #0x270]
10167e140:	b	0x10167e154
10167e144:	ldr	x2, [sp, #0x270]
10167e148:	ldr	x3, [x2]
10167e14c:	bl	0x100091de0
10167e150:	stp	x0, x3, [x25]
10167e154:	str	x0, [x2]
10167e158:	ldr	x26, [sp, #0x110]
10167e15c:	ldr	x2, [x26]
10167e160:	adrp	x0, 7694 ; 0x10348c000
10167e164:	add	x0, x0, #0x96c
10167e168:	mov	x1, #0x1d
10167e16c:	blr	x2
10167e170:	cbz	x1, 0x10167e198
10167e174:	ldr	x2, [sp, #0x270]
10167e178:	str	x1, [x2, #0x20]
10167e17c:	adrp	x27, 44084 ; 0x10c2b2000
10167e180:	ldr	w3, [x27, #0x360]
10167e184:	cbz	w3, 0x10167e194
10167e188:	ldr	x3, [x2, #0x18]
10167e18c:	bl	0x100091de0
10167e190:	stp	x0, x3, [x25]
10167e194:	str	x0, [x2, #0x18]
10167e198:	ldr	x26, [sp, #0x110]
10167e19c:	ldr	x2, [x26]
10167e1a0:	ldr	x3, [sp, #0x60]
10167e1a4:	cmp	x3, #0x0
10167e1a8:	cset	x3, ne
10167e1ac:	cmp	x1, #0x0
10167e1b0:	cset	x4, ne
10167e1b4:	orr	x3, x4, x3
10167e1b8:	strb	w3, [sp, #0x5f]
10167e1bc:	adrp	x0, 7623 ; 0x103445000
10167e1c0:	add	x0, x0, #0x458
10167e1c4:	mov	x1, #0x17
10167e1c8:	blr	x2
10167e1cc:	cbz	x1, 0x10167e1f4
10167e1d0:	ldr	x2, [sp, #0x270]
10167e1d4:	str	x1, [x2, #0x30]
10167e1d8:	adrp	x27, 44084 ; 0x10c2b2000
10167e1dc:	ldr	w3, [x27, #0x360]
10167e1e0:	cbz	w3, 0x10167e1f0
10167e1e4:	ldr	x3, [x2, #0x28]
10167e1e8:	bl	0x100091de0
10167e1ec:	stp	x0, x3, [x25]
10167e1f0:	str	x0, [x2, #0x28]
10167e1f4:	ldr	x26, [sp, #0x110]
10167e1f8:	ldr	x2, [x26]
10167e1fc:	cmp	x1, #0x0
10167e200:	cset	x3, ne
10167e204:	ldrb	w4, [sp, #0x5f]
10167e208:	orr	x3, x4, x3
10167e20c:	strb	w3, [sp, #0x5f]
10167e210:	adrp	x0, 7623 ; 0x103445000
10167e214:	add	x0, x0, #0x46f
10167e218:	mov	x1, #0x17
10167e21c:	blr	x2
10167e220:	cbnz	x1, 0x10167e22c
10167e224:	ldrb	w2, [sp, #0x5f]
10167e228:	b	0x10167e280
10167e22c:	bl	0x101680ce0
10167e230:	cbz	x0, 0x10167e23c
10167e234:	ldr	x2, [x0]
10167e238:	b	0x10167e240
10167e23c:	mov	x2, xzr
10167e240:	cmp	x2, #0x0
10167e244:	b.le	0x10167e274
10167e248:	adrp	x27, 44084 ; 0x10c2b2000
10167e24c:	ldr	w3, [x27, #0x360]
10167e250:	cbnz	w3, 0x10167e25c
10167e254:	ldr	x3, [sp, #0x270]
10167e258:	b	0x10167e270
10167e25c:	ldr	x3, [sp, #0x270]
10167e260:	ldr	x4, [x3, #0x38]
10167e264:	bl	0x100091de0
10167e268:	stp	x0, x4, [x25]
10167e26c:	cmp	x2, #0x0
10167e270:	str	x0, [x3, #0x38]
10167e274:	cset	x2, gt
10167e278:	ldrb	w4, [sp, #0x5f]
10167e27c:	orr	x2, x2, x4
10167e280:	strb	w2, [sp, #0x5f]
10167e284:	ldr	x26, [sp, #0x110]
10167e288:	ldr	x2, [x26]
10167e28c:	adrp	x0, 7673 ; 0x103477000
10167e290:	add	x0, x0, #0xc7
10167e294:	mov	x1, #0x1b
10167e298:	blr	x2
10167e29c:	cbz	x1, 0x10167e2c4
10167e2a0:	ldr	x2, [sp, #0x270]
10167e2a4:	str	x1, [x2, #0x50]
10167e2a8:	adrp	x27, 44084 ; 0x10c2b2000
10167e2ac:	ldr	w3, [x27, #0x360]
10167e2b0:	cbz	w3, 0x10167e2c0
10167e2b4:	ldr	x3, [x2, #0x48]
10167e2b8:	bl	0x100091de0
10167e2bc:	stp	x0, x3, [x25]
10167e2c0:	str	x0, [x2, #0x48]
10167e2c4:	ldr	x26, [sp, #0x110]
10167e2c8:	ldr	x2, [x26]
10167e2cc:	cmp	x1, #0x0
10167e2d0:	cset	x3, ne
10167e2d4:	ldrb	w4, [sp, #0x5f]
10167e2d8:	orr	x3, x4, x3
10167e2dc:	strb	w3, [sp, #0x5f]
10167e2e0:	adrp	x0, 7661 ; 0x10346b000
10167e2e4:	add	x0, x0, #0x736
10167e2e8:	mov	x1, #0x1a
10167e2ec:	blr	x2
10167e2f0:	cbz	x1, 0x10167e31c
10167e2f4:	ldr	x2, [sp, #0x270]
10167e2f8:	str	x1, [x2, #0x60]
10167e2fc:	adrp	x27, 44084 ; 0x10c2b2000
10167e300:	ldr	w3, [x27, #0x360]
10167e304:	cbz	w3, 0x10167e314
10167e308:	ldr	x3, [x2, #0x58]
10167e30c:	bl	0x100091de0
10167e310:	stp	x0, x3, [x25]
10167e314:	str	x0, [x2, #0x58]
10167e318:	b	0x10167e328
10167e31c:	ldrb	w0, [sp, #0x5f]
10167e320:	tbz	w0, #0x0, 0x10167e350
10167e324:	ldr	x2, [sp, #0x270]
10167e328:	adrp	x27, 44084 ; 0x10c2b2000
10167e32c:	ldr	w3, [x27, #0x360]
10167e330:	cbnz	w3, 0x10167e33c
10167e334:	ldr	x3, [sp, #0x268]
10167e338:	b	0x10167e34c
10167e33c:	ldr	x3, [sp, #0x268]
10167e340:	ldr	x4, [x3, #0x18]
10167e344:	bl	0x100091de0
10167e348:	stp	x2, x4, [x25]
10167e34c:	str	x2, [x3, #0x18]
10167e350:	ldr	x26, [sp, #0x110]
10167e354:	ldr	x2, [x26]
10167e358:	adrp	x0, 7618 ; 0x103440000
10167e35c:	add	x0, x0, #0x998
10167e360:	mov	x1, #0x17
10167e364:	blr	x2
10167e368:	cbnz	x1, 0x10167e384
10167e36c:	ldr	x26, [sp, #0x110]
10167e370:	ldr	x2, [x26]
10167e374:	adrp	x0, 7436 ; 0x10338a000
10167e378:	add	x0, x0, #0x3a0
10167e37c:	mov	x1, #0xd
10167e380:	blr	x2
10167e384:	cbz	x1, 0x10167e3ac
10167e388:	ldr	x2, [sp, #0x268]
10167e38c:	str	x1, [x2, #0x8]
10167e390:	adrp	x27, 44084 ; 0x10c2b2000
10167e394:	ldr	w3, [x27, #0x360]
10167e398:	cbz	w3, 0x10167e3a8
10167e39c:	ldr	x3, [x2]
10167e3a0:	bl	0x100091de0
10167e3a4:	stp	x0, x3, [x25]
10167e3a8:	str	x0, [x2]
10167e3ac:	ldr	x26, [sp, #0x110]
10167e3b0:	ldr	x2, [x26]
10167e3b4:	adrp	x0, 7604 ; 0x103432000
10167e3b8:	add	x0, x0, #0x7ef
10167e3bc:	mov	x1, #0x16
10167e3c0:	blr	x2
10167e3c4:	cbz	x1, 0x10167e44c
10167e3c8:	str	x1, [sp, #0x78]
10167e3cc:	str	x0, [sp, #0xd0]
10167e3d0:	add	x0, sp, #0x230
10167e3d4:	stp	xzr, xzr, [x0]
10167e3d8:	stp	xzr, xzr, [x0, #0x10]
10167e3dc:	stp	xzr, xzr, [x0, #0x20]
10167e3e0:	add	x0, sp, #0x1a0
10167e3e4:	stp	xzr, xzr, [x0]
10167e3e8:	stp	xzr, xzr, [x0, #0x10]
10167e3ec:	stp	xzr, xzr, [x0, #0x20]
10167e3f0:	stp	xzr, xzr, [x0, #0x30]
10167e3f4:	stp	xzr, xzr, [x0, #0x40]
10167e3f8:	stp	xzr, xzr, [x0, #0x50]
10167e3fc:	stp	xzr, xzr, [x0, #0x60]
10167e400:	stp	xzr, xzr, [x0, #0x70]
10167e404:	stp	xzr, xzr, [x0, #0x80]
10167e408:	mov	x1, #-0x7f7f7f7f7f7f7f80
10167e40c:	str	x1, [sp, #0x1a0]
10167e410:	str	x0, [sp, #0x240]
10167e414:	bl	0x10008a8d0
10167e418:	str	x0, [sp, #0x238]
10167e41c:	ldr	x0, [sp, #0xd0]
10167e420:	ldr	x1, [sp, #0x78]
10167e424:	adrp	x2, 9691 ; 0x103c59000
10167e428:	add	x2, x2, #0x4d0
10167e42c:	orr	x3, xzr, #0x1
10167e430:	mov	x4, xzr
10167e434:	mov	x5, #-0x1
10167e438:	bl	0x10012fc00
10167e43c:	mov	x2, xzr
10167e440:	mov	x3, xzr
10167e444:	mov	x4, xzr
10167e448:	b	0x10167e74c
10167e44c:	mov	x0, #0x48
10167e450:	adrp	x1, 29329 ; 0x10890f000
10167e454:	add	x1, x1, #0xc98
10167e458:	orr	x2, xzr, #0x1
10167e45c:	bl	0x100022e60
10167e460:	str	x0, [sp, #0x260]
10167e464:	ldr	x26, [sp, #0x110]
10167e468:	ldr	x3, [x26]
10167e46c:	adrp	x0, 7713 ; 0x10349f000
10167e470:	add	x0, x0, #0x189
10167e474:	orr	x1, xzr, #0x1f
10167e478:	blr	x3
10167e47c:	str	x1, [sp, #0x88]
10167e480:	cbz	x1, 0x10167e4e4
10167e484:	str	x0, [sp, #0xe0]
10167e488:	orr	x0, xzr, #0x10
10167e48c:	adrp	x1, 26924 ; 0x107faa000
10167e490:	add	x1, x1, #0x670
10167e494:	orr	x2, xzr, #0x1
10167e498:	bl	0x100021d10
10167e49c:	ldr	x3, [sp, #0x88]
10167e4a0:	str	x3, [x0, #0x8]
10167e4a4:	adrp	x27, 44084 ; 0x10c2b2000
10167e4a8:	ldr	w4, [x27, #0x360]
10167e4ac:	cbnz	w4, 0x10167e4bc
10167e4b0:	ldr	x2, [sp, #0x260]
10167e4b4:	ldr	x5, [sp, #0xe0]
10167e4b8:	b	0x10167e4d4
10167e4bc:	ldr	x2, [sp, #0x260]
10167e4c0:	ldr	x4, [x2]
10167e4c4:	bl	0x100091df0
10167e4c8:	ldr	x5, [sp, #0xe0]
10167e4cc:	stp	x5, x0, [x25]
10167e4d0:	str	x4, [x25, #0x10]
10167e4d4:	str	x5, [x0]
10167e4d8:	orr	x4, xzr, #0x1
10167e4dc:	str	x4, [x2, #0x10]
10167e4e0:	stp	x0, x4, [x2]
10167e4e4:	ldr	x26, [sp, #0x110]
10167e4e8:	ldr	x2, [x26]
10167e4ec:	adrp	x0, 7661 ; 0x10346b000
10167e4f0:	add	x0, x0, #0x750
10167e4f4:	mov	x1, #0x1a
10167e4f8:	blr	x2
10167e4fc:	cbnz	x1, 0x10167e508
10167e500:	mov	x3, x1
10167e504:	b	0x10167e56c
10167e508:	str	x1, [sp, #0x90]
10167e50c:	str	x0, [sp, #0xe8]
10167e510:	orr	x0, xzr, #0x10
10167e514:	adrp	x1, 26924 ; 0x107faa000
10167e518:	add	x1, x1, #0x670
10167e51c:	orr	x2, xzr, #0x1
10167e520:	bl	0x100021d10
10167e524:	ldr	x3, [sp, #0x90]
10167e528:	str	x3, [x0, #0x8]
10167e52c:	adrp	x27, 44084 ; 0x10c2b2000
10167e530:	ldr	w4, [x27, #0x360]
10167e534:	cbnz	w4, 0x10167e544
10167e538:	ldr	x2, [sp, #0x260]
10167e53c:	ldr	x5, [sp, #0xe8]
10167e540:	b	0x10167e55c
10167e544:	ldr	x2, [sp, #0x260]
10167e548:	ldr	x4, [x2, #0x18]
10167e54c:	bl	0x100091df0
10167e550:	ldr	x5, [sp, #0xe8]
10167e554:	stp	x5, x0, [x25]
10167e558:	str	x4, [x25, #0x10]
10167e55c:	str	x5, [x0]
10167e560:	orr	x4, xzr, #0x1
10167e564:	str	x4, [x2, #0x28]
10167e568:	stp	x0, x4, [x2, #0x18]
10167e56c:	ldr	x26, [sp, #0x110]
10167e570:	ldr	x2, [x26]
10167e574:	ldr	x4, [sp, #0x88]
10167e578:	cmp	x4, #0x0
10167e57c:	cset	x4, ne
10167e580:	cmp	x3, #0x0
10167e584:	cset	x3, ne
10167e588:	orr	x3, x3, x4
10167e58c:	strb	w3, [sp, #0x5e]
10167e590:	adrp	x0, 7636 ; 0x103452000
10167e594:	add	x0, x0, #0x9bf
10167e598:	orr	x1, xzr, #0x18
10167e59c:	blr	x2
10167e5a0:	cbnz	x1, 0x10167e5b0
10167e5a4:	mov	x3, x1
10167e5a8:	ldr	x4, [sp, #0x260]
10167e5ac:	b	0x10167e614
10167e5b0:	str	x1, [sp, #0x70]
10167e5b4:	str	x0, [sp, #0xc8]
10167e5b8:	orr	x0, xzr, #0x10
10167e5bc:	adrp	x1, 26924 ; 0x107faa000
10167e5c0:	add	x1, x1, #0x670
10167e5c4:	orr	x2, xzr, #0x1
10167e5c8:	bl	0x100021d10
10167e5cc:	ldr	x3, [sp, #0x70]
10167e5d0:	str	x3, [x0, #0x8]
10167e5d4:	adrp	x27, 44084 ; 0x10c2b2000
10167e5d8:	ldr	w4, [x27, #0x360]
10167e5dc:	cbnz	w4, 0x10167e5ec
10167e5e0:	ldr	x4, [sp, #0x260]
10167e5e4:	ldr	x6, [sp, #0xc8]
10167e5e8:	b	0x10167e604
10167e5ec:	ldr	x4, [sp, #0x260]
10167e5f0:	ldr	x5, [x4, #0x30]
10167e5f4:	bl	0x100091df0
10167e5f8:	ldr	x6, [sp, #0xc8]
10167e5fc:	stp	x6, x0, [x25]
10167e600:	str	x5, [x25, #0x10]
10167e604:	str	x6, [x0]
10167e608:	orr	x5, xzr, #0x1
10167e60c:	str	x5, [x4, #0x40]
10167e610:	stp	x0, x5, [x4, #0x30]
10167e614:	cmp	x3, #0x0
10167e618:	cset	x3, ne
10167e61c:	ldrb	w5, [sp, #0x5e]
10167e620:	orr	x3, x5, x3
10167e624:	tbz	w3, #0x0, 0x10167e69c
10167e628:	ldr	x3, [sp, #0x268]
10167e62c:	ldr	x5, [x3, #0x20]
10167e630:	cbnz	x5, 0x10167e678
10167e634:	orr	x0, xzr, #0x40
10167e638:	adrp	x1, 29596 ; 0x108a1a000
10167e63c:	add	x1, x1, #0x58
10167e640:	orr	x2, xzr, #0x1
10167e644:	bl	0x100022b20
10167e648:	adrp	x27, 44084 ; 0x10c2b2000
10167e64c:	ldr	w3, [x27, #0x360]
10167e650:	cbnz	w3, 0x10167e65c
10167e654:	ldr	x2, [sp, #0x268]
10167e658:	b	0x10167e66c
10167e65c:	ldr	x2, [sp, #0x268]
10167e660:	ldr	x3, [x2, #0x20]
10167e664:	bl	0x100091de0
10167e668:	stp	x0, x3, [x25]
10167e66c:	str	x0, [x2, #0x20]
10167e670:	mov	x3, x2
10167e674:	ldr	x4, [sp, #0x260]
10167e678:	ldr	x2, [x3, #0x20]
10167e67c:	ldrsb	x27, [x2]
10167e680:	adrp	x27, 44084 ; 0x10c2b2000
10167e684:	ldr	w5, [x27, #0x360]
10167e688:	cbz	w5, 0x10167e698
10167e68c:	ldr	x5, [x2, #0x38]
10167e690:	bl	0x100091de0
10167e694:	stp	x4, x5, [x25]
10167e698:	str	x4, [x2, #0x38]
10167e69c:	ldr	x26, [sp, #0x110]
10167e6a0:	ldr	x2, [x26]
10167e6a4:	adrp	x0, 7648 ; 0x10345e000
10167e6a8:	add	x0, x0, #0x308
10167e6ac:	mov	x1, #0x19
10167e6b0:	blr	x2
10167e6b4:	cbnz	x1, 0x10167e6c0
10167e6b8:	ldr	x1, [sp, #0x268]
10167e6bc:	b	0x10167e71c
10167e6c0:	str	x1, [sp, #0x68]
10167e6c4:	str	x0, [sp, #0xc0]
10167e6c8:	orr	x0, xzr, #0x10
10167e6cc:	adrp	x1, 28601 ; 0x108637000
10167e6d0:	add	x1, x1, #0x5c8
10167e6d4:	orr	x2, xzr, #0x1
10167e6d8:	bl	0x100021d10
10167e6dc:	ldr	x3, [sp, #0x68]
10167e6e0:	str	x3, [x0, #0x8]
10167e6e4:	adrp	x27, 44084 ; 0x10c2b2000
10167e6e8:	ldr	w3, [x27, #0x360]
10167e6ec:	cbnz	w3, 0x10167e6fc
10167e6f0:	ldr	x1, [sp, #0x268]
10167e6f4:	ldr	x3, [sp, #0xc0]
10167e6f8:	b	0x10167e714
10167e6fc:	ldr	x1, [sp, #0x268]
10167e700:	ldr	x2, [x1, #0x10]
10167e704:	bl	0x100091df0
10167e708:	ldr	x3, [sp, #0xc0]
10167e70c:	stp	x3, x0, [x25]
10167e710:	str	x2, [x25, #0x10]
10167e714:	str	x3, [x0]
10167e718:	str	x0, [x1, #0x10]
10167e71c:	mov	x0, x1
10167e720:	ldp	x29, x30, [sp, #-0x8]
10167e724:	add	sp, sp, #0x280
10167e728:	ret
10167e72c:	ldr	x5, [sp, #0x108]
10167e730:	add	x5, x5, #0x10
10167e734:	ldr	x6, [sp, #0xb8]
10167e738:	sub	x6, x6, #0x1
10167e73c:	mov	x3, x0
10167e740:	mov	x4, x1
10167e744:	mov	x1, x6
10167e748:	mov	x0, x5
10167e74c:	str	x3, [sp, #0xf0]
10167e750:	stp	x4, x2, [sp, #0x98]
10167e754:	cmp	x1, #0x0
10167e758:	b.le	0x10167e8a8
10167e75c:	str	x1, [sp, #0xb8]
10167e760:	str	x0, [sp, #0x108]
10167e764:	ldp	x0, x1, [x0]
10167e768:	bl	0x100132910
10167e76c:	cbz	x1, 0x10167e798
10167e770:	str	x1, [sp, #0x80]
10167e774:	str	x0, [sp, #0xd8]
10167e778:	mov	x2, x0
10167e77c:	mov	x3, x1
10167e780:	adrp	x0, 27361 ; 0x10815f000
10167e784:	add	x0, x0, #0x458
10167e788:	add	x1, sp, #0x230
10167e78c:	bl	0x10000a840
10167e790:	ldrb	w4, [x0]
10167e794:	tbz	w4, #0x0, 0x10167e7a4
10167e798:	ldp	x1, x2, [sp, #0x98]
10167e79c:	ldr	x0, [sp, #0xf0]
10167e7a0:	b	0x10167e72c
10167e7a4:	adrp	x0, 27361 ; 0x10815f000
10167e7a8:	add	x0, x0, #0x458
10167e7ac:	add	x1, sp, #0x230
10167e7b0:	ldr	x2, [sp, #0xd8]
10167e7b4:	ldr	x3, [sp, #0x80]
10167e7b8:	bl	0x10000ad40
10167e7bc:	orr	x2, xzr, #0x1
10167e7c0:	strb	w2, [x0]
10167e7c4:	add	x4, sp, #0x118
10167e7c8:	stp	xzr, xzr, [x4]
10167e7cc:	stp	xzr, xzr, [x4, #0x10]
10167e7d0:	stp	xzr, xzr, [x4, #0x20]
10167e7d4:	stp	xzr, xzr, [x4, #0x30]
10167e7d8:	stp	xzr, xzr, [x4, #0x40]
10167e7dc:	stp	xzr, xzr, [x4, #0x50]
10167e7e0:	stp	xzr, xzr, [x4, #0x60]
10167e7e4:	stp	xzr, xzr, [x4, #0x70]
10167e7e8:	str	xzr, [x4, #0x80]
10167e7ec:	ldr	x5, [sp, #0xd8]
10167e7f0:	ldr	x6, [sp, #0x80]
10167e7f4:	stp	x5, x6, [sp, #0x118]
10167e7f8:	ldr	x5, [sp, #0x98]
10167e7fc:	add	x1, x5, #0x1
10167e800:	ldr	x5, [sp, #0xa0]
10167e804:	cmp	x5, x1
10167e808:	b.lo	0x10167e818
10167e80c:	ldr	x0, [sp, #0xf0]
10167e810:	mov	x2, x5
10167e814:	b	0x10167e830
10167e818:	ldr	x0, [sp, #0xf0]
10167e81c:	mov	x2, x5
10167e820:	orr	x3, xzr, #0x1
10167e824:	adrp	x4, 30577 ; 0x108def000
10167e828:	add	x4, x4, #0x8f0
10167e82c:	bl	0x10008c680
10167e830:	add	x3, x1, x1, lsl #4
10167e834:	lsl	x3, x3, #3
10167e838:	sub	x3, x3, #0x88
10167e83c:	add	x3, x0, x3
10167e840:	adrp	x27, 44084 ; 0x10c2b2000
10167e844:	ldr	w4, [x27, #0x360]
10167e848:	cbz	w4, 0x10167e878
10167e84c:	str	x0, [sp, #0x100]
10167e850:	stp	x2, x1, [sp, #0xa8]
10167e854:	str	x3, [sp, #0xf8]
10167e858:	adrp	x0, 30577 ; 0x108def000
10167e85c:	add	x0, x0, #0x8f0
10167e860:	mov	x1, x3
10167e864:	add	x2, sp, #0x118
10167e868:	bl	0x100025140
10167e86c:	ldr	x0, [sp, #0x100]
10167e870:	ldp	x2, x1, [sp, #0xa8]
10167e874:	ldr	x3, [sp, #0xf8]
10167e878:	add	x5, sp, #0x118
10167e87c:	ldp	q16, q17, [x5]
10167e880:	stp	q16, q17, [x3]
10167e884:	ldp	q16, q17, [x5, #0x20]
10167e888:	stp	q16, q17, [x3, #0x20]
10167e88c:	ldp	q16, q17, [x5, #0x40]
10167e890:	stp	q16, q17, [x3, #0x40]
10167e894:	ldp	q16, q17, [x5, #0x60]
10167e898:	stp	q16, q17, [x3, #0x60]
10167e89c:	ldr	x25, [x5, #0x80]
10167e8a0:	str	x25, [x3, #0x80]
10167e8a4:	b	0x10167e72c
10167e8a8:	cbz	x4, 0x10167e44c
10167e8ac:	orr	x0, xzr, #0x40
10167e8b0:	adrp	x1, 29596 ; 0x108a1a000
10167e8b4:	add	x1, x1, #0x58
10167e8b8:	orr	x2, xzr, #0x1
10167e8bc:	bl	0x100022b20
10167e8c0:	ldp	x3, x4, [sp, #0x98]
10167e8c4:	stp	x3, x4, [x0, #0x8]
10167e8c8:	adrp	x27, 44084 ; 0x10c2b2000
10167e8cc:	ldr	w3, [x27, #0x360]
10167e8d0:	cbnz	w3, 0x10167e8e0
10167e8d4:	ldr	x3, [sp, #0x268]
10167e8d8:	ldr	x5, [sp, #0xf0]
10167e8dc:	b	0x10167e8f8
10167e8e0:	ldr	x3, [sp, #0x268]
10167e8e4:	ldr	x4, [x3, #0x20]
10167e8e8:	bl	0x100091df0
10167e8ec:	ldr	x5, [sp, #0xf0]
10167e8f0:	stp	x5, x0, [x25]
10167e8f4:	str	x4, [x25, #0x10]
10167e8f8:	str	x5, [x0]
10167e8fc:	str	x0, [x3, #0x20]
10167e900:	b	0x10167e44c
10167e904:	str	x0, [sp, #0x8]
10167e908:	mov	x3, x30
10167e90c:	bl	0x10008fe50
10167e910:	ldr	x0, [sp, #0x8]
10167e914:	b	0x10167e080
10167e918:	udf	#0x0
10167e91c:	udf	#0x0

# ====== 0x10167e920  google3/third_party/jetski/admin_controls/admincontrols.MergeSettings ======
10167e920:	ldr	x16, [x28, #0x10]
10167e924:	cmp	sp, x16
10167e928:	b.ls	0x10167ea14
10167e92c:	str	x30, [sp, #-0x40]!
10167e930:	stur	x29, [sp, #-0x8]
10167e934:	sub	x29, sp, #0x8
10167e938:	stp	x0, x1, [sp, #0x48]
10167e93c:	str	x2, [sp, #0x58]
10167e940:	mov	x0, #0x50
10167e944:	adrp	x1, 30432 ; 0x108d5e000
10167e948:	add	x1, x1, #0xa18
10167e94c:	orr	x2, xzr, #0x1
10167e950:	bl	0x100022e60
10167e954:	str	x0, [sp, #0x30]
10167e958:	ldr	x1, [sp, #0x58]
10167e95c:	adrp	x2, 7436 ; 0x10338a000
10167e960:	add	x2, x2, #0x3ad
10167e964:	mov	x3, #0xd
10167e968:	bl	0x10167ec60
10167e96c:	ldr	x0, [sp, #0x30]
10167e970:	ldr	x1, [sp, #0x50]
10167e974:	adrp	x2, 7387 ; 0x103359000
10167e978:	add	x2, x2, #0x8f5
10167e97c:	mov	x3, #0xb
10167e980:	bl	0x10167ec60
10167e984:	ldr	x0, [sp, #0x30]
10167e988:	ldr	x1, [sp, #0x48]
10167e98c:	adrp	x2, 7552 ; 0x1033fe000
10167e990:	add	x2, x2, #0x2c6
10167e994:	mov	x3, #0x13
10167e998:	bl	0x10167ec60
10167e99c:	ldr	x0, [sp, #0x30]
10167e9a0:	ldr	x1, [sp, #0x48]
10167e9a4:	bl	0x10167ee60
10167e9a8:	ldr	x0, [sp, #0x30]
10167e9ac:	bl	0x10167ea30
10167e9b0:	ldr	x0, [sp, #0x30]
10167e9b4:	ldr	x3, [x0, #0x20]
10167e9b8:	cbz	x3, 0x10167e9c8
10167e9bc:	mov	x0, x3
10167e9c0:	bl	0x10167b510
10167e9c4:	ldr	x0, [sp, #0x30]
10167e9c8:	ldr	x1, [sp, #0x48]
10167e9cc:	cbz	x1, 0x10167ea00
10167e9d0:	ldr	x1, [x1, #0x20]
10167e9d4:	cbz	x1, 0x10167e9f8
10167e9d8:	ldr	x2, [x1, #0x8]
10167e9dc:	cbz	x2, 0x10167e9e8
10167e9e0:	orr	x1, xzr, #0x1
10167e9e4:	b	0x10167ea04
10167e9e8:	ldr	x1, [x1, #0x20]
10167e9ec:	cmp	x1, #0x0
10167e9f0:	cset	x1, ne
10167e9f4:	b	0x10167ea04
10167e9f8:	mov	x1, xzr
10167e9fc:	b	0x10167ea04
10167ea00:	mov	x1, xzr
10167ea04:	strb	w1, [x0, #0x48]
10167ea08:	ldur	x29, [sp, #-0x8]
10167ea0c:	ldr	x30, [sp], #0x40
10167ea10:	ret
10167ea14:	stp	x0, x1, [sp, #0x8]
10167ea18:	str	x2, [sp, #0x18]
10167ea1c:	mov	x3, x30
10167ea20:	bl	0x10008fe50
10167ea24:	ldp	x0, x1, [sp, #0x8]
10167ea28:	ldr	x2, [sp, #0x18]
10167ea2c:	b	0x10167e920

# ====== 0x10167ea30  google3/third_party/jetski/admin_controls/admincontrols.cleanEmptySections ======
10167ea30:	ldr	x16, [x28, #0x10]
10167ea34:	cmp	sp, x16
10167ea38:	b.ls	0x10167ec4c
10167ea3c:	str	x30, [sp, #-0x10]!
10167ea40:	stur	x29, [sp, #-0x8]
10167ea44:	sub	x29, sp, #0x8
10167ea48:	ldr	x1, [x0, #0x18]
10167ea4c:	cbz	x1, 0x10167ea9c
10167ea50:	ldr	x2, [x1]
10167ea54:	cbnz	x2, 0x10167eab8
10167ea58:	ldr	x2, [x1, #0x10]
10167ea5c:	cbnz	x2, 0x10167eab8
10167ea60:	ldr	x2, [x1, #0x20]
10167ea64:	cbnz	x2, 0x10167eab8
10167ea68:	ldp	x2, x3, [x1, #0x30]
10167ea6c:	cbnz	x2, 0x10167eab8
10167ea70:	cbz	x3, 0x10167ea7c
10167ea74:	ldr	x2, [x3]
10167ea78:	b	0x10167ea80
10167ea7c:	mov	x2, xzr
10167ea80:	cbnz	x2, 0x10167eab8
10167ea84:	ldr	x2, [x1, #0x40]
10167ea88:	cbnz	x2, 0x10167eab8
10167ea8c:	ldr	x2, [x1, #0x50]
10167ea90:	cbnz	x2, 0x10167eab8
10167ea94:	ldr	x1, [x1, #0x60]
10167ea98:	cbnz	x1, 0x10167eab8
10167ea9c:	adrp	x27, 44084 ; 0x10c2b2000
10167eaa0:	ldr	w1, [x27, #0x360]
10167eaa4:	cbz	w1, 0x10167eab4
10167eaa8:	ldr	x1, [x0, #0x18]
10167eaac:	bl	0x100091dd0
10167eab0:	str	x1, [x25]
10167eab4:	str	xzr, [x0, #0x18]
10167eab8:	ldr	x1, [x0, #0x20]
10167eabc:	cbz	x1, 0x10167eaf8
10167eac0:	ldr	x2, [x1, #0x8]
10167eac4:	cbnz	x2, 0x10167eb14
10167eac8:	ldr	x2, [x1, #0x20]
10167eacc:	cbnz	x2, 0x10167eb14
10167ead0:	ldr	x2, [x1, #0x38]
10167ead4:	cbz	x2, 0x10167eaf0
10167ead8:	ldr	x3, [x2, #0x8]
10167eadc:	cbnz	x3, 0x10167eb14
10167eae0:	ldr	x3, [x2, #0x20]
10167eae4:	cbnz	x3, 0x10167eb14
10167eae8:	ldr	x2, [x2, #0x38]
10167eaec:	cbnz	x2, 0x10167eb14
10167eaf0:	ldr	x1, [x1, #0x30]
10167eaf4:	cbnz	x1, 0x10167eb14
10167eaf8:	adrp	x27, 44084 ; 0x10c2b2000
10167eafc:	ldr	w1, [x27, #0x360]
10167eb00:	cbz	w1, 0x10167eb10
10167eb04:	ldr	x1, [x0, #0x20]
10167eb08:	bl	0x100091dd0
10167eb0c:	str	x1, [x25]
10167eb10:	str	xzr, [x0, #0x20]
10167eb14:	ldr	x1, [x0, #0x28]
10167eb18:	cbz	x1, 0x10167eb24
10167eb1c:	ldr	x1, [x1, #0x8]
10167eb20:	cbnz	x1, 0x10167eb40
10167eb24:	adrp	x27, 44084 ; 0x10c2b2000
10167eb28:	ldr	w1, [x27, #0x360]
10167eb2c:	cbz	w1, 0x10167eb3c
10167eb30:	ldr	x1, [x0, #0x28]
10167eb34:	bl	0x100091dd0
10167eb38:	str	x1, [x25]
10167eb3c:	str	xzr, [x0, #0x28]
10167eb40:	ldr	x1, [x0, #0x30]
10167eb44:	cbz	x1, 0x10167eb60
10167eb48:	ldr	x2, [x1]
10167eb4c:	cbnz	x2, 0x10167eb7c
10167eb50:	ldr	x2, [x1, #0x10]
10167eb54:	cbnz	x2, 0x10167eb7c
10167eb58:	ldr	x1, [x1, #0x20]
10167eb5c:	cbnz	x1, 0x10167eb7c
10167eb60:	adrp	x27, 44084 ; 0x10c2b2000
10167eb64:	ldr	w1, [x27, #0x360]
10167eb68:	cbz	w1, 0x10167eb78
10167eb6c:	ldr	x1, [x0, #0x30]
10167eb70:	bl	0x100091dd0
10167eb74:	str	x1, [x25]
10167eb78:	str	xzr, [x0, #0x30]
10167eb7c:	ldr	x1, [x0, #0x38]
10167eb80:	cbz	x1, 0x10167eba0
10167eb84:	ldp	x1, x2, [x1]
10167eb88:	cbnz	x1, 0x10167ebbc
10167eb8c:	cbz	x2, 0x10167eb98
10167eb90:	ldr	x1, [x2]
10167eb94:	b	0x10167eb9c
10167eb98:	mov	x1, xzr
10167eb9c:	cbnz	x1, 0x10167ebbc
10167eba0:	adrp	x27, 44084 ; 0x10c2b2000
10167eba4:	ldr	w1, [x27, #0x360]
10167eba8:	cbz	w1, 0x10167ebb8
10167ebac:	ldr	x1, [x0, #0x38]
10167ebb0:	bl	0x100091dd0
10167ebb4:	str	x1, [x25]
10167ebb8:	str	xzr, [x0, #0x38]
10167ebbc:	ldr	x1, [x0, #0x40]
10167ebc0:	cbz	x1, 0x10167ebf8
10167ebc4:	ldr	x2, [x1, #0x8]
10167ebc8:	cbz	x2, 0x10167ebe8
10167ebcc:	ldp	x2, x3, [x2]
10167ebd0:	cbz	x2, 0x10167ebdc
10167ebd4:	orr	x2, xzr, #0x1
10167ebd8:	b	0x10167ebec
10167ebdc:	cmp	x3, #0x0
10167ebe0:	cset	x2, ne
10167ebe4:	b	0x10167ebec
10167ebe8:	mov	x2, xzr
10167ebec:	ldr	x1, [x1]
10167ebf0:	cbnz	x1, 0x10167ec14
10167ebf4:	tbnz	w2, #0x0, 0x10167ec14
10167ebf8:	adrp	x27, 44084 ; 0x10c2b2000
10167ebfc:	ldr	w1, [x27, #0x360]
10167ec00:	cbz	w1, 0x10167ec10
10167ec04:	ldr	x1, [x0, #0x40]
10167ec08:	bl	0x100091dd0
10167ec0c:	str	x1, [x25]
10167ec10:	str	xzr, [x0, #0x40]
10167ec14:	ldr	x1, [x0, #0x10]
10167ec18:	cbz	x1, 0x10167ec24
10167ec1c:	ldr	x1, [x1, #0x8]
10167ec20:	cbnz	x1, 0x10167ec40
10167ec24:	adrp	x27, 44084 ; 0x10c2b2000
10167ec28:	ldr	w1, [x27, #0x360]
10167ec2c:	cbz	w1, 0x10167ec3c
10167ec30:	ldr	x1, [x0, #0x10]
10167ec34:	bl	0x100091dd0
10167ec38:	str	x1, [x25]
10167ec3c:	str	xzr, [x0, #0x10]
10167ec40:	ldur	x29, [sp, #-0x8]
10167ec44:	ldr	x30, [sp], #0x10
10167ec48:	ret
10167ec4c:	str	x0, [sp, #0x8]
10167ec50:	mov	x3, x30
10167ec54:	bl	0x10008fe50
10167ec58:	ldr	x0, [sp, #0x8]
10167ec5c:	b	0x10167ea30

# ====== 0x10167ec60  google3/third_party/jetski/admin_controls/admincontrols.mergeInto ======
10167ec60:	ldr	x16, [x28, #0x10]
10167ec64:	cmp	sp, x16
10167ec68:	b.ls	0x10167ee40
10167ec6c:	str	x30, [sp, #-0x80]!
10167ec70:	stur	x29, [sp, #-0x8]
10167ec74:	sub	x29, sp, #0x8
10167ec78:	str	x2, [sp, #0x98]
10167ec7c:	cbz	x1, 0x10167eca4
10167ec80:	add	x4, sp, #0x58
10167ec84:	stp	xzr, xzr, [x4]
10167ec88:	stp	xzr, xzr, [x4, #0x10]
10167ec8c:	ldp	x5, x6, [x1]
10167ec90:	stp	x5, x6, [sp, #0x58]
10167ec94:	ldp	x5, x6, [x0]
10167ec98:	stp	x5, x6, [sp, #0x68]
10167ec9c:	mov	x5, xzr
10167eca0:	b	0x10167ecb8
10167eca4:	ldur	x29, [sp, #-0x8]
10167eca8:	ldr	x30, [sp], #0x80
10167ecac:	ret
10167ecb0:	add	x4, x6, #0x10
10167ecb4:	add	x5, x5, #0x1
10167ecb8:	cmp	x5, #0x2
10167ecbc:	b.ge	0x10167ecd0
10167ecc0:	mov	x6, x4
10167ecc4:	ldp	x4, x7, [x4]
10167ecc8:	cbz	x7, 0x10167ecb0
10167eccc:	b	0x10167ecd8
10167ecd0:	mov	x7, xzr
10167ecd4:	mov	x4, xzr
10167ecd8:	str	x7, [x0, #0x8]
10167ecdc:	adrp	x27, 44084 ; 0x10c2b2000
10167ece0:	ldr	w5, [x27, #0x360]
10167ece4:	cbz	w5, 0x10167ecf4
10167ece8:	ldr	x5, [x0]
10167ecec:	bl	0x100091de0
10167ecf0:	stp	x4, x5, [x25]
10167ecf4:	stp	x0, x1, [sp, #0x88]
10167ecf8:	str	x4, [x0]
10167ecfc:	ldr	x4, [x0, #0x10]
10167ed00:	ldr	x5, [x1, #0x10]
10167ed04:	cbz	x5, 0x10167ed60
10167ed08:	cbnz	x4, 0x10167ed3c
10167ed0c:	str	x5, [sp, #0x30]
10167ed10:	stp	x2, x3, [sp, #0x98]
10167ed14:	orr	x0, xzr, #0x10
10167ed18:	adrp	x1, 28601 ; 0x108637000
10167ed1c:	add	x1, x1, #0x5c8
10167ed20:	orr	x2, xzr, #0x1
10167ed24:	bl	0x100021d10
10167ed28:	ldp	x1, x2, [sp, #0x90]
10167ed2c:	ldr	x3, [sp, #0xa0]
10167ed30:	ldr	x5, [sp, #0x30]
10167ed34:	mov	x4, x0
10167ed38:	ldr	x0, [sp, #0x88]
10167ed3c:	add	x6, sp, #0x38
10167ed40:	stp	xzr, xzr, [x6]
10167ed44:	stp	xzr, xzr, [x6, #0x10]
10167ed48:	ldp	x5, x7, [x5]
10167ed4c:	stp	x5, x7, [sp, #0x38]
10167ed50:	ldp	x5, x7, [x4]
10167ed54:	stp	x5, x7, [sp, #0x48]
10167ed58:	mov	x5, xzr
10167ed5c:	b	0x10167edfc
10167ed60:	adrp	x27, 44084 ; 0x10c2b2000
10167ed64:	ldr	w5, [x27, #0x360]
10167ed68:	cbz	w5, 0x10167ed78
10167ed6c:	ldr	x5, [x0, #0x10]
10167ed70:	bl	0x100091de0
10167ed74:	stp	x4, x5, [x25]
10167ed78:	str	x4, [x0, #0x10]
10167ed7c:	ldr	x0, [x0, #0x18]
10167ed80:	ldr	x1, [x1, #0x18]
10167ed84:	bl	0x10167f3c0
10167ed88:	adrp	x27, 44084 ; 0x10c2b2000
10167ed8c:	ldr	w4, [x27, #0x360]
10167ed90:	cbnz	w4, 0x10167ed9c
10167ed94:	ldr	x2, [sp, #0x88]
10167ed98:	b	0x10167edac
10167ed9c:	ldr	x2, [sp, #0x88]
10167eda0:	ldr	x3, [x2, #0x18]
10167eda4:	bl	0x100091de0
10167eda8:	stp	x0, x3, [x25]
10167edac:	str	x0, [x2, #0x18]
10167edb0:	ldr	x0, [x2, #0x20]
10167edb4:	ldr	x2, [sp, #0x90]
10167edb8:	ldr	x1, [x2, #0x20]
10167edbc:	bl	0x10167f8e0
10167edc0:	adrp	x27, 44084 ; 0x10c2b2000
10167edc4:	ldr	w2, [x27, #0x360]
10167edc8:	cbnz	w2, 0x10167edd4
10167edcc:	ldr	x1, [sp, #0x88]
10167edd0:	b	0x10167ede4
10167edd4:	ldr	x1, [sp, #0x88]
10167edd8:	ldr	x2, [x1, #0x20]
10167eddc:	bl	0x100091de0
10167ede0:	stp	x0, x2, [x25]
10167ede4:	str	x0, [x1, #0x20]
10167ede8:	ldur	x29, [sp, #-0x8]
10167edec:	ldr	x30, [sp], #0x80
10167edf0:	ret
10167edf4:	add	x6, x7, #0x10
10167edf8:	add	x5, x5, #0x1
10167edfc:	cmp	x5, #0x2
10167ee00:	b.ge	0x10167ee14
10167ee04:	mov	x7, x6
10167ee08:	ldp	x6, x8, [x6]
10167ee0c:	cbz	x8, 0x10167edf4
10167ee10:	b	0x10167ee1c
10167ee14:	mov	x8, xzr
10167ee18:	mov	x6, xzr
10167ee1c:	str	x8, [x4, #0x8]
10167ee20:	adrp	x27, 44084 ; 0x10c2b2000
10167ee24:	ldr	w5, [x27, #0x360]
10167ee28:	cbz	w5, 0x10167ee38
10167ee2c:	ldr	x5, [x4]
10167ee30:	bl	0x100091de0
10167ee34:	stp	x6, x5, [x25]
10167ee38:	str	x6, [x4]
10167ee3c:	b	0x10167ed60
10167ee40:	stp	x0, x1, [sp, #0x8]
10167ee44:	stp	x2, x3, [sp, #0x18]
10167ee48:	mov	x3, x30
10167ee4c:	bl	0x10008fe50
10167ee50:	ldp	x0, x1, [sp, #0x8]
10167ee54:	ldp	x2, x3, [sp, #0x18]
10167ee58:	b	0x10167ec60
10167ee5c:	udf	#0x0

# ====== 0x10167ee60  google3/third_party/jetski/admin_controls/admincontrols.copyMDMControls ======
10167ee60:	ldr	x16, [x28, #0x10]
10167ee64:	cmp	sp, x16
10167ee68:	b.ls	0x10167f0fc
10167ee6c:	str	x30, [sp, #-0x80]!
10167ee70:	stur	x29, [sp, #-0x8]
10167ee74:	sub	x29, sp, #0x8
10167ee78:	cbz	x1, 0x10167f0f0
10167ee7c:	stp	x0, x1, [sp, #0x88]
10167ee80:	ldr	x5, [x1, #0x28]
10167ee84:	cbnz	x5, 0x10167ee90
10167ee88:	mov	x2, xzr
10167ee8c:	b	0x10167eed8
10167ee90:	str	x5, [sp, #0x60]
10167ee94:	orr	x0, xzr, #0x10
10167ee98:	adrp	x1, 28601 ; 0x108637000
10167ee9c:	add	x1, x1, #0x550
10167eea0:	orr	x2, xzr, #0x1
10167eea4:	bl	0x100021d10
10167eea8:	ldr	x3, [sp, #0x60]
10167eeac:	ldp	x3, x4, [x3]
10167eeb0:	str	x4, [x0, #0x8]
10167eeb4:	adrp	x27, 44084 ; 0x10c2b2000
10167eeb8:	ldr	w4, [x27, #0x360]
10167eebc:	cbz	w4, 0x10167eec8
10167eec0:	bl	0x100091dd0
10167eec4:	str	x3, [x25]
10167eec8:	str	x3, [x0]
10167eecc:	ldr	x1, [sp, #0x90]
10167eed0:	mov	x2, x0
10167eed4:	ldr	x0, [sp, #0x88]
10167eed8:	ldrsb	x27, [x0]
10167eedc:	adrp	x27, 44084 ; 0x10c2b2000
10167eee0:	ldr	w5, [x27, #0x360]
10167eee4:	cbz	w5, 0x10167eef4
10167eee8:	ldr	x5, [x0, #0x28]
10167eeec:	bl	0x100091de0
10167eef0:	stp	x2, x5, [x25]
10167eef4:	str	x2, [x0, #0x28]
10167eef8:	ldr	x5, [x1, #0x30]
10167eefc:	cbz	x5, 0x10167f060
10167ef00:	str	x5, [sp, #0x58]
10167ef04:	ldr	x6, [x5]
10167ef08:	cbnz	x6, 0x10167ef14
10167ef0c:	mov	x2, xzr
10167ef10:	b	0x10167ef38
10167ef14:	str	x6, [sp, #0x70]
10167ef18:	adrp	x0, 28043 ; 0x108409000
10167ef1c:	add	x0, x0, #0x348
10167ef20:	bl	0x100021410
10167ef24:	ldr	x1, [sp, #0x70]
10167ef28:	ldrb	w1, [x1]
10167ef2c:	strb	w1, [x0]
10167ef30:	ldr	x5, [sp, #0x58]
10167ef34:	mov	x2, x0
10167ef38:	str	x2, [sp, #0x50]
10167ef3c:	ldp	x3, x4, [x5, #0x18]
10167ef40:	cbz	x3, 0x10167efc0
10167ef44:	cbnz	x4, 0x10167ef5c
10167ef48:	mov	x6, xzr
10167ef4c:	adrp	x7, 44080 ; 0x10c2ae000
10167ef50:	add	x7, x7, #0x780
10167ef54:	mov	x8, xzr
10167ef58:	b	0x10167ef98
10167ef5c:	str	x4, [sp, #0x40]
10167ef60:	str	x3, [sp, #0x68]
10167ef64:	adrp	x0, 44080 ; 0x10c2ae000
10167ef68:	add	x0, x0, #0x780
10167ef6c:	mov	x1, x4
10167ef70:	mov	x2, xzr
10167ef74:	mov	x3, x1
10167ef78:	adrp	x4, 28030 ; 0x1083fc000
10167ef7c:	add	x4, x4, #0xdc8
10167ef80:	bl	0x10008c680
10167ef84:	ldr	x3, [sp, #0x68]
10167ef88:	ldr	x4, [sp, #0x40]
10167ef8c:	mov	x6, x1
10167ef90:	mov	x7, x0
10167ef94:	mov	x8, x2
10167ef98:	stp	x6, x8, [sp, #0x30]
10167ef9c:	str	x7, [sp, #0x48]
10167efa0:	adrp	x0, 28030 ; 0x1083fc000
10167efa4:	add	x0, x0, #0xdc8
10167efa8:	mov	x1, x7
10167efac:	mov	x2, x6
10167efb0:	bl	0x100087cb0
10167efb4:	ldr	x3, [sp, #0x48]
10167efb8:	ldp	x4, x6, [sp, #0x30]
10167efbc:	b	0x10167efcc
10167efc0:	mov	x3, xzr
10167efc4:	mov	x4, xzr
10167efc8:	mov	x6, xzr
10167efcc:	str	x4, [sp, #0x30]
10167efd0:	str	x3, [sp, #0x48]
10167efd4:	str	x6, [sp, #0x38]
10167efd8:	orr	x0, xzr, #0x30
10167efdc:	adrp	x1, 29329 ; 0x10890f000
10167efe0:	add	x1, x1, #0xb48
10167efe4:	orr	x2, xzr, #0x1
10167efe8:	bl	0x100022750
10167efec:	adrp	x27, 44084 ; 0x10c2b2000
10167eff0:	ldr	w3, [x27, #0x360]
10167eff4:	cbnz	w3, 0x10167f000
10167eff8:	ldr	x1, [sp, #0x50]
10167effc:	b	0x10167f00c
10167f000:	bl	0x100091dd0
10167f004:	ldr	x1, [sp, #0x50]
10167f008:	str	x1, [x25]
10167f00c:	str	x1, [x0]
10167f010:	ldr	x1, [sp, #0x58]
10167f014:	ldp	x1, x2, [x1, #0x8]
10167f018:	str	x2, [x0, #0x10]
10167f01c:	adrp	x27, 44083 ; 0x10c2b2000
10167f020:	ldr	w2, [x27, #0x360]
10167f024:	cbnz	w2, 0x10167f030
10167f028:	ldr	x2, [sp, #0x48]
10167f02c:	b	0x10167f03c
10167f030:	bl	0x100091de0
10167f034:	ldr	x2, [sp, #0x48]
10167f038:	stp	x1, x2, [x25]
10167f03c:	str	x1, [x0, #0x8]
10167f040:	ldr	x1, [sp, #0x38]
10167f044:	str	x1, [x0, #0x28]
10167f048:	ldr	x1, [sp, #0x30]
10167f04c:	stp	x2, x1, [x0, #0x18]
10167f050:	ldr	x1, [sp, #0x90]
10167f054:	mov	x2, x0
10167f058:	ldr	x0, [sp, #0x88]
10167f05c:	b	0x10167f064
10167f060:	mov	x2, xzr
10167f064:	adrp	x27, 44083 ; 0x10c2b2000
10167f068:	ldr	w3, [x27, #0x360]
10167f06c:	cbz	w3, 0x10167f07c
10167f070:	ldr	x3, [x0, #0x30]
10167f074:	bl	0x100091de0
10167f078:	stp	x2, x3, [x25]
10167f07c:	str	x2, [x0, #0x30]
10167f080:	ldr	x0, [x1, #0x38]
10167f084:	bl	0x10167f110
10167f088:	adrp	x27, 44083 ; 0x10c2b2000
10167f08c:	ldr	w1, [x27, #0x360]
10167f090:	cbnz	w1, 0x10167f09c
10167f094:	ldr	x1, [sp, #0x88]
10167f098:	b	0x10167f0ac
10167f09c:	ldr	x1, [sp, #0x88]
10167f0a0:	ldr	x2, [x1, #0x38]
10167f0a4:	bl	0x100091de0
10167f0a8:	stp	x0, x2, [x25]
10167f0ac:	str	x0, [x1, #0x38]
10167f0b0:	ldr	x1, [sp, #0x90]
10167f0b4:	ldr	x0, [x1, #0x40]
10167f0b8:	bl	0x10167f220
10167f0bc:	adrp	x27, 44083 ; 0x10c2b2000
10167f0c0:	ldr	w1, [x27, #0x360]
10167f0c4:	cbnz	w1, 0x10167f0d0
10167f0c8:	ldr	x1, [sp, #0x88]
10167f0cc:	b	0x10167f0e0
10167f0d0:	ldr	x1, [sp, #0x88]
10167f0d4:	ldr	x2, [x1, #0x40]
10167f0d8:	bl	0x100091de0
10167f0dc:	stp	x0, x2, [x25]
10167f0e0:	str	x0, [x1, #0x40]
10167f0e4:	ldur	x29, [sp, #-0x8]
10167f0e8:	ldr	x30, [sp], #0x80
10167f0ec:	ret
10167f0f0:	ldur	x29, [sp, #-0x8]
10167f0f4:	ldr	x30, [sp], #0x80
10167f0f8:	ret
10167f0fc:	stp	x0, x1, [sp, #0x8]
10167f100:	mov	x3, x30
10167f104:	bl	0x10008fe50
10167f108:	ldp	x0, x1, [sp, #0x8]
10167f10c:	b	0x10167ee60

# ====== 0x10167f110  google3/third_party/jetski/admin_controls/admincontrols.cloneMcpControls ======
10167f110:	ldr	x16, [x28, #0x10]
10167f114:	cmp	sp, x16
10167f118:	b.ls	0x10167f208
10167f11c:	str	x30, [sp, #-0x50]!
10167f120:	stur	x29, [sp, #-0x8]
10167f124:	sub	x29, sp, #0x8
10167f128:	cbz	x0, 0x10167f1e4
10167f12c:	ldr	x3, [x0]
10167f130:	cbnz	x3, 0x10167f13c
10167f134:	mov	x1, xzr
10167f138:	b	0x10167f164
10167f13c:	str	x0, [sp, #0x58]
10167f140:	str	x3, [sp, #0x40]
10167f144:	adrp	x0, 28042 ; 0x108409000
10167f148:	add	x0, x0, #0x348
10167f14c:	bl	0x100021410
10167f150:	ldr	x1, [sp, #0x40]
10167f154:	ldrb	w1, [x1]
10167f158:	strb	w1, [x0]
10167f15c:	mov	x1, x0
10167f160:	ldr	x0, [sp, #0x58]
10167f164:	str	x1, [sp, #0x38]
10167f168:	ldr	x3, [x0, #0x8]
10167f16c:	cbnz	x3, 0x10167f178
10167f170:	mov	x0, xzr
10167f174:	b	0x10167f19c
10167f178:	adrp	x0, 27363 ; 0x108162000
10167f17c:	add	x0, x0, #0xe40
10167f180:	mov	x1, x3
10167f184:	bl	0x100087ae0
10167f188:	adrp	x2, 27363 ; 0x108162000
10167f18c:	add	x2, x2, #0xe40
10167f190:	cmp	x0, x2
10167f194:	b.ne	0x10167f1f4
10167f198:	mov	x0, x1
10167f19c:	str	x0, [sp, #0x30]
10167f1a0:	orr	x0, xzr, #0x10
10167f1a4:	adrp	x1, 28970 ; 0x1087a9000
10167f1a8:	add	x1, x1, #0x380
10167f1ac:	orr	x2, xzr, #0x1
10167f1b0:	bl	0x100021d10
10167f1b4:	adrp	x27, 44083 ; 0x10c2b2000
10167f1b8:	ldr	w3, [x27, #0x360]
10167f1bc:	cbnz	w3, 0x10167f1c8
10167f1c0:	ldp	x2, x1, [sp, #0x30]
10167f1c4:	b	0x10167f1d4
10167f1c8:	bl	0x100091de0
10167f1cc:	ldp	x2, x1, [sp, #0x30]
10167f1d0:	stp	x1, x2, [x25]
10167f1d4:	stp	x1, x2, [x0]
10167f1d8:	ldur	x29, [sp, #-0x8]
10167f1dc:	ldr	x30, [sp], #0x50
10167f1e0:	ret
10167f1e4:	mov	x0, xzr
10167f1e8:	ldur	x29, [sp, #-0x8]
10167f1ec:	ldr	x30, [sp], #0x50
10167f1f0:	ret
10167f1f4:	mov	x1, x2
10167f1f8:	adrp	x2, 28211 ; 0x1084b2000
10167f1fc:	add	x2, x2, #0x178
10167f200:	bl	0x10001d790
10167f204:	nop
10167f208:	str	x0, [sp, #0x8]
10167f20c:	mov	x3, x30
10167f210:	bl	0x10008fe50
10167f214:	ldr	x0, [sp, #0x8]
10167f218:	b	0x10167f110
10167f21c:	udf	#0x0

# ====== 0x10167f220  google3/third_party/jetski/admin_controls/admincontrols.cloneFeatureControls ======
10167f220:	ldr	x16, [x28, #0x10]
10167f224:	cmp	sp, x16
10167f228:	b.ls	0x10167f3a0
10167f22c:	str	x30, [sp, #-0x60]!
10167f230:	stur	x29, [sp, #-0x8]
10167f234:	sub	x29, sp, #0x8
10167f238:	cbz	x0, 0x10167f390
10167f23c:	str	x0, [sp, #0x68]
10167f240:	ldr	x3, [x0]
10167f244:	cbnz	x3, 0x10167f250
10167f248:	mov	x1, xzr
10167f24c:	b	0x10167f270
10167f250:	str	x3, [sp, #0x50]
10167f254:	adrp	x0, 28042 ; 0x108409000
10167f258:	add	x0, x0, #0x348
10167f25c:	bl	0x100021410
10167f260:	ldr	x1, [sp, #0x50]
10167f264:	ldrb	w1, [x1]
10167f268:	strb	w1, [x0]
10167f26c:	mov	x1, x0
10167f270:	str	x1, [sp, #0x40]
10167f274:	orr	x0, xzr, #0x10
10167f278:	adrp	x1, 28970 ; 0x1087a9000
10167f27c:	add	x1, x1, #0x2f0
10167f280:	orr	x2, xzr, #0x1
10167f284:	bl	0x100021d10
10167f288:	adrp	x27, 44083 ; 0x10c2b2000
10167f28c:	ldr	w3, [x27, #0x360]
10167f290:	cbnz	w3, 0x10167f29c
10167f294:	ldr	x3, [sp, #0x40]
10167f298:	b	0x10167f2a8
10167f29c:	bl	0x100091dd0
10167f2a0:	ldr	x3, [sp, #0x40]
10167f2a4:	str	x3, [x25]
10167f2a8:	str	x3, [x0]
10167f2ac:	ldr	x3, [sp, #0x68]
10167f2b0:	ldr	x4, [x3, #0x8]
10167f2b4:	cbz	x4, 0x10167f37c
10167f2b8:	str	x0, [sp, #0x48]
10167f2bc:	ldr	x4, [x4]
10167f2c0:	cbnz	x4, 0x10167f2cc
10167f2c4:	mov	x1, xzr
10167f2c8:	b	0x10167f2f0
10167f2cc:	str	x4, [sp, #0x50]
10167f2d0:	adrp	x0, 28042 ; 0x108409000
10167f2d4:	add	x0, x0, #0x348
10167f2d8:	bl	0x100021410
10167f2dc:	ldr	x1, [sp, #0x50]
10167f2e0:	ldrb	w1, [x1]
10167f2e4:	strb	w1, [x0]
10167f2e8:	ldr	x3, [sp, #0x68]
10167f2ec:	mov	x1, x0
10167f2f0:	str	x1, [sp, #0x38]
10167f2f4:	ldr	x3, [x3, #0x8]
10167f2f8:	ldr	x3, [x3, #0x8]
10167f2fc:	cbnz	x3, 0x10167f308
10167f300:	mov	x2, xzr
10167f304:	b	0x10167f328
10167f308:	str	x3, [sp, #0x50]
10167f30c:	adrp	x0, 28042 ; 0x108409000
10167f310:	add	x0, x0, #0x348
10167f314:	bl	0x100021410
10167f318:	ldr	x1, [sp, #0x50]
10167f31c:	ldrb	w1, [x1]
10167f320:	strb	w1, [x0]
10167f324:	mov	x2, x0
10167f328:	str	x2, [sp, #0x30]
10167f32c:	orr	x0, xzr, #0x10
10167f330:	adrp	x1, 28970 ; 0x1087a9000
10167f334:	add	x1, x1, #0x410
10167f338:	orr	x2, xzr, #0x1
10167f33c:	bl	0x100021d10
10167f340:	adrp	x27, 44083 ; 0x10c2b2000
10167f344:	ldr	w3, [x27, #0x360]
10167f348:	cbnz	w3, 0x10167f358
10167f34c:	ldr	x1, [sp, #0x48]
10167f350:	ldp	x4, x3, [sp, #0x30]
10167f354:	b	0x10167f370
10167f358:	ldr	x1, [sp, #0x48]
10167f35c:	ldr	x2, [x1, #0x8]
10167f360:	bl	0x100091e00
10167f364:	ldp	x4, x3, [sp, #0x30]
10167f368:	stp	x3, x4, [x25]
10167f36c:	stp	x0, x2, [x25, #0x10]
10167f370:	stp	x3, x4, [x0]
10167f374:	str	x0, [x1, #0x8]
10167f378:	b	0x10167f380
10167f37c:	mov	x1, x0
10167f380:	mov	x0, x1
10167f384:	ldur	x29, [sp, #-0x8]
10167f388:	ldr	x30, [sp], #0x60
10167f38c:	ret
10167f390:	mov	x0, xzr
10167f394:	ldur	x29, [sp, #-0x8]
10167f398:	ldr	x30, [sp], #0x60
10167f39c:	ret
10167f3a0:	str	x0, [sp, #0x8]
10167f3a4:	mov	x3, x30
10167f3a8:	bl	0x10008fe50
10167f3ac:	ldr	x0, [sp, #0x8]
10167f3b0:	b	0x10167f220
10167f3b4:	udf	#0x0
10167f3b8:	udf	#0x0
10167f3bc:	udf	#0x0

# ====== 0x10167f3c0  google3/third_party/jetski/admin_controls/admincontrols.mergeGateway ======
10167f3c0:	ldr	x16, [x28, #0x10]
10167f3c4:	sub	x17, sp, #0x100
10167f3c8:	cmp	x17, x16
10167f3cc:	b.ls	0x10167f8c0
10167f3d0:	sub	x20, sp, #0x180
10167f3d4:	stp	x29, x30, [x20, #-0x8]
10167f3d8:	mov	sp, x20
10167f3dc:	sub	x29, sp, #0x8
10167f3e0:	str	x2, [sp, #0x198]
10167f3e4:	cbz	x1, 0x10167f484
10167f3e8:	str	x1, [sp, #0x190]
10167f3ec:	stp	x2, x3, [sp, #0x198]
10167f3f0:	cbnz	x0, 0x10167f408
10167f3f4:	adrp	x0, 30354 ; 0x108d11000
10167f3f8:	add	x0, x0, #0xf68
10167f3fc:	bl	0x100021410
10167f400:	ldp	x1, x2, [sp, #0x190]
10167f404:	ldr	x3, [sp, #0x1a0]
10167f408:	str	x0, [sp, #0x170]
10167f40c:	ldr	x5, [x1]
10167f410:	cbz	x5, 0x10167f460
10167f414:	str	x5, [sp, #0x168]
10167f418:	adrp	x0, 28042 ; 0x108409000
10167f41c:	add	x0, x0, #0x348
10167f420:	bl	0x100021410
10167f424:	ldr	x1, [sp, #0x168]
10167f428:	ldrb	w1, [x1]
10167f42c:	strb	w1, [x0]
10167f430:	ldr	x1, [sp, #0x170]
10167f434:	ldrsb	x27, [x1]
10167f438:	adrp	x27, 44083 ; 0x10c2b2000
10167f43c:	ldr	w2, [x27, #0x360]
10167f440:	cbz	w2, 0x10167f450
10167f444:	ldr	x5, [x1]
10167f448:	bl	0x100091de0
10167f44c:	stp	x0, x5, [x25]
10167f450:	str	x0, [x1]
10167f454:	mov	x0, x1
10167f458:	ldp	x1, x2, [sp, #0x190]
10167f45c:	ldr	x3, [sp, #0x1a0]
10167f460:	add	x5, sp, #0xd8
10167f464:	stp	xzr, xzr, [x5]
10167f468:	stp	xzr, xzr, [x5, #0x10]
10167f46c:	ldp	x6, x7, [x1, #0x8]
10167f470:	stp	x6, x7, [sp, #0xd8]
10167f474:	ldp	x6, x7, [x0, #0x8]
10167f478:	stp	x6, x7, [sp, #0xe8]
10167f47c:	mov	x6, xzr
10167f480:	b	0x10167f498
10167f484:	ldp	x29, x30, [sp, #-0x8]
10167f488:	add	sp, sp, #0x180
10167f48c:	ret
10167f490:	add	x5, x7, #0x10
10167f494:	add	x6, x6, #0x1
10167f498:	cmp	x6, #0x2
10167f49c:	b.ge	0x10167f4b0
10167f4a0:	mov	x7, x5
10167f4a4:	ldp	x5, x8, [x5]
10167f4a8:	cbz	x8, 0x10167f490
10167f4ac:	b	0x10167f4b8
10167f4b0:	mov	x8, xzr
10167f4b4:	mov	x5, xzr
10167f4b8:	str	x8, [x0, #0x10]
10167f4bc:	adrp	x27, 44083 ; 0x10c2b2000
10167f4c0:	ldr	w6, [x27, #0x360]
10167f4c4:	cbz	w6, 0x10167f4d4
10167f4c8:	ldr	x6, [x0, #0x8]
10167f4cc:	bl	0x100091de0
10167f4d0:	stp	x5, x6, [x25]
10167f4d4:	str	x5, [x0, #0x8]
10167f4d8:	add	x5, sp, #0xb8
10167f4dc:	stp	xzr, xzr, [x5]
10167f4e0:	stp	xzr, xzr, [x5, #0x10]
10167f4e4:	ldp	x6, x7, [x1, #0x18]
10167f4e8:	stp	x6, x7, [sp, #0xb8]
10167f4ec:	ldp	x6, x7, [x0, #0x18]
10167f4f0:	stp	x6, x7, [sp, #0xc8]
10167f4f4:	mov	x6, xzr
10167f4f8:	b	0x10167f504
10167f4fc:	add	x5, x7, #0x10
10167f500:	add	x6, x6, #0x1
10167f504:	cmp	x6, #0x2
10167f508:	b.ge	0x10167f51c
10167f50c:	mov	x7, x5
10167f510:	ldp	x5, x8, [x5]
10167f514:	cbz	x8, 0x10167f4fc
10167f518:	b	0x10167f524
10167f51c:	mov	x8, xzr
10167f520:	mov	x5, xzr
10167f524:	str	x8, [x0, #0x20]
10167f528:	adrp	x27, 44083 ; 0x10c2b2000
10167f52c:	ldr	w6, [x27, #0x360]
10167f530:	cbz	w6, 0x10167f540
10167f534:	ldr	x6, [x0, #0x18]
10167f538:	bl	0x100091de0
10167f53c:	stp	x5, x6, [x25]
10167f540:	str	x5, [x0, #0x18]
10167f544:	ldr	x5, [x1, #0x40]
10167f548:	cbz	x5, 0x10167f59c
10167f54c:	str	x5, [sp, #0x168]
10167f550:	adrp	x0, 28042 ; 0x108409000
10167f554:	add	x0, x0, #0x348
10167f558:	bl	0x100021410
10167f55c:	ldr	x1, [sp, #0x168]
10167f560:	ldrb	w1, [x1]
10167f564:	strb	w1, [x0]
10167f568:	adrp	x27, 44083 ; 0x10c2b2000
10167f56c:	ldr	w1, [x27, #0x360]
10167f570:	cbnz	w1, 0x10167f57c
10167f574:	ldr	x5, [sp, #0x170]
10167f578:	b	0x10167f58c
10167f57c:	ldr	x5, [sp, #0x170]
10167f580:	ldr	x6, [x5, #0x40]
10167f584:	bl	0x100091de0
10167f588:	stp	x0, x6, [x25]
10167f58c:	str	x0, [x5, #0x40]
10167f590:	mov	x0, x5
10167f594:	ldp	x1, x2, [sp, #0x190]
10167f598:	ldr	x3, [sp, #0x1a0]
10167f59c:	ldp	x5, x6, [x1, #0x48]
10167f5a0:	cbnz	x6, 0x10167f5ac
10167f5a4:	ldr	x7, [x1, #0x60]
10167f5a8:	cbz	x7, 0x10167f5dc
10167f5ac:	ldp	x7, x8, [x1, #0x58]
10167f5b0:	str	x6, [x0, #0x50]
10167f5b4:	adrp	x27, 44083 ; 0x10c2b2000
10167f5b8:	ldr	w6, [x27, #0x360]
10167f5bc:	cbz	w6, 0x10167f5d4
10167f5c0:	ldr	x6, [x0, #0x58]
10167f5c4:	ldr	x9, [x0, #0x48]
10167f5c8:	bl	0x100091e00
10167f5cc:	stp	x5, x9, [x25]
10167f5d0:	stp	x7, x6, [x25, #0x10]
10167f5d4:	str	x5, [x0, #0x48]
10167f5d8:	stp	x7, x8, [x0, #0x58]
10167f5dc:	ldr	x5, [x1, #0x38]
10167f5e0:	cbz	x5, 0x10167f610
10167f5e4:	ldr	x5, [x5]
10167f5e8:	cbnz	x5, 0x10167f610
10167f5ec:	adrp	x27, 44083 ; 0x10c2b2000
10167f5f0:	ldr	w5, [x27, #0x360]
10167f5f4:	cbz	w5, 0x10167f608
10167f5f8:	ldr	x5, [x0, #0x38]
10167f5fc:	ldr	x6, [x0, #0x28]
10167f600:	bl	0x100091de0
10167f604:	stp	x5, x6, [x25]
10167f608:	str	xzr, [x0, #0x38]
10167f60c:	stp	xzr, xzr, [x0, #0x28]
10167f610:	ldp	x0, x5, [x1, #0x28]
10167f614:	ldr	x6, [x1, #0x38]
10167f618:	mov	x1, x5
10167f61c:	mov	x4, x3
10167f620:	mov	x3, x2
10167f624:	mov	x2, x6
10167f628:	bl	0x101681ac0
10167f62c:	str	x0, [sp, #0xa8]
10167f630:	mov	x1, x0
10167f634:	adrp	x2, 7434 ; 0x103389000
10167f638:	add	x2, x2, #0x54e
10167f63c:	mov	x3, #0xd
10167f640:	adrp	x0, 27367 ; 0x108166000
10167f644:	add	x0, x0, #0xad0
10167f648:	bl	0x10000aaa0
10167f64c:	ldp	x5, x6, [x0]
10167f650:	tbnz	w1, #0x0, 0x10167f65c
10167f654:	ldr	x0, [sp, #0x170]
10167f658:	b	0x10167f79c
10167f65c:	str	x6, [sp, #0x98]
10167f660:	str	x5, [sp, #0xb0]
10167f664:	ldr	x4, [sp, #0x170]
10167f668:	ldr	x1, [x4, #0x38]
10167f66c:	adrp	x0, 27367 ; 0x108166000
10167f670:	add	x0, x0, #0xad0
10167f674:	adrp	x2, 7434 ; 0x103389000
10167f678:	add	x2, x2, #0x54e
10167f67c:	mov	x3, #0xd
10167f680:	bl	0x10000aaa0
10167f684:	tbz	w1, #0x0, 0x10167f708
10167f688:	orr	x0, xzr, #0x10
10167f68c:	adrp	x1, 28107 ; 0x10844a000
10167f690:	add	x1, x1, #0xaf0
10167f694:	orr	x2, xzr, #0x1
10167f698:	bl	0x100021d10
10167f69c:	str	x0, [sp, #0x160]
10167f6a0:	ldp	x0, x1, [sp, #0x198]
10167f6a4:	bl	0x100086fc0
10167f6a8:	adrp	x3, 28029 ; 0x1083fc000
10167f6ac:	add	x3, x3, #0xdc8
10167f6b0:	ldr	x8, [sp, #0x160]
10167f6b4:	str	x3, [x8]
10167f6b8:	adrp	x27, 44083 ; 0x10c2b2000
10167f6bc:	ldr	w3, [x27, #0x360]
10167f6c0:	cbz	w3, 0x10167f6d0
10167f6c4:	ldr	x11, [x8, #0x8]
10167f6c8:	bl	0x100091de0
10167f6cc:	stp	x0, x11, [x25]
10167f6d0:	str	x0, [x8, #0x8]
10167f6d4:	nop
10167f6d8:	mov	x0, xzr
10167f6dc:	mov	x1, xzr
10167f6e0:	orr	x2, xzr, #0x2
10167f6e4:	mov	x3, xzr
10167f6e8:	mov	x4, xzr
10167f6ec:	mov	x5, xzr
10167f6f0:	adrp	x6, 7924 ; 0x103573000
10167f6f4:	add	x6, x6, #0x35a
10167f6f8:	mov	x7, #0x58
10167f6fc:	orr	x9, xzr, #0x1
10167f700:	mov	x10, x9
10167f704:	bl	0x10025ade0
10167f708:	ldr	x0, [sp, #0x170]
10167f70c:	str	xzr, [x0, #0x30]
10167f710:	adrp	x27, 44083 ; 0x10c2b2000
10167f714:	ldr	w5, [x27, #0x360]
10167f718:	cbz	w5, 0x10167f728
10167f71c:	ldr	x5, [x0, #0x28]
10167f720:	bl	0x100091dd0
10167f724:	str	x5, [x25]
10167f728:	str	xzr, [x0, #0x28]
10167f72c:	ldr	x5, [sp, #0x190]
10167f730:	ldp	x3, x4, [x5, #0x28]
10167f734:	cbz	x4, 0x10167f79c
10167f738:	add	x0, sp, #0x50
10167f73c:	adrp	x1, 7291 ; 0x1032fa000
10167f740:	add	x1, x1, #0x7d6
10167f744:	orr	x2, xzr, #0x7
10167f748:	bl	0x10006bdb0
10167f74c:	ldr	x2, [sp, #0x98]
10167f750:	cmp	x1, x2
10167f754:	b.ne	0x10167f798
10167f758:	mov	x1, x0
10167f75c:	ldr	x0, [sp, #0xb0]
10167f760:	bl	0x10000c320
10167f764:	tbz	w0, #0x0, 0x10167f798
10167f768:	ldr	x3, [sp, #0x190]
10167f76c:	ldp	x3, x4, [x3, #0x28]
10167f770:	ldr	x0, [sp, #0x170]
10167f774:	str	x4, [x0, #0x30]
10167f778:	adrp	x27, 44083 ; 0x10c2b2000
10167f77c:	ldr	w4, [x27, #0x360]
10167f780:	cbz	w4, 0x10167f790
10167f784:	ldr	x4, [x0, #0x28]
10167f788:	bl	0x100091de0
10167f78c:	stp	x3, x4, [x25]
10167f790:	str	x3, [x0, #0x28]
10167f794:	b	0x10167f79c
10167f798:	ldr	x0, [sp, #0x170]
10167f79c:	ldr	x1, [sp, #0xa8]
10167f7a0:	cbz	x1, 0x10167f7ac
10167f7a4:	ldr	x3, [x1]
10167f7a8:	b	0x10167f7b0
10167f7ac:	mov	x3, xzr
10167f7b0:	cmp	x3, #0x0
10167f7b4:	b.le	0x10167f848
10167f7b8:	ldr	x3, [x0, #0x38]
10167f7bc:	cbnz	x3, 0x10167f814
10167f7c0:	cbz	x1, 0x10167f7cc
10167f7c4:	ldr	x3, [x1]
10167f7c8:	b	0x10167f7d0
10167f7cc:	mov	x3, xzr
10167f7d0:	adrp	x0, 27367 ; 0x108166000
10167f7d4:	add	x0, x0, #0xad0
10167f7d8:	mov	x1, x3
10167f7dc:	mov	x2, xzr
10167f7e0:	bl	0x100087710
10167f7e4:	adrp	x27, 44083 ; 0x10c2b2000
10167f7e8:	ldr	w3, [x27, #0x360]
10167f7ec:	cbnz	w3, 0x10167f7f8
10167f7f0:	ldr	x3, [sp, #0x170]
10167f7f4:	b	0x10167f808
10167f7f8:	ldr	x3, [sp, #0x170]
10167f7fc:	ldr	x4, [x3, #0x38]
10167f800:	bl	0x100091de0
10167f804:	stp	x0, x4, [x25]
10167f808:	str	x0, [x3, #0x38]
10167f80c:	mov	x0, x3
10167f810:	ldr	x1, [sp, #0xa8]
10167f814:	ldr	x3, [x0, #0x38]
10167f818:	str	x3, [sp, #0x158]
10167f81c:	add	x2, sp, #0xf8
10167f820:	stp	xzr, xzr, [x2]
10167f824:	stp	xzr, xzr, [x2, #0x10]
10167f828:	stp	xzr, xzr, [x2, #0x20]
10167f82c:	stp	xzr, xzr, [x2, #0x30]
10167f830:	stp	xzr, xzr, [x2, #0x40]
10167f834:	stp	xzr, xzr, [x2, #0x50]
10167f838:	adrp	x0, 27367 ; 0x108166000
10167f83c:	add	x0, x0, #0xad0
10167f840:	bl	0x100025010
10167f844:	b	0x10167f860
10167f848:	ldp	x29, x30, [sp, #-0x8]
10167f84c:	add	sp, sp, #0x180
10167f850:	ret
10167f854:	str	x2, [x0]
10167f858:	add	x0, sp, #0xf8
10167f85c:	bl	0x100025080
10167f860:	ldp	x4, x5, [sp, #0xf8]
10167f864:	cbz	x4, 0x10167f8b8
10167f868:	ldp	x5, x6, [x5]
10167f86c:	str	x6, [sp, #0x90]
10167f870:	str	x5, [sp, #0xa0]
10167f874:	ldp	x2, x3, [x4]
10167f878:	adrp	x0, 27367 ; 0x108166000
10167f87c:	add	x0, x0, #0xad0
10167f880:	ldr	x1, [sp, #0x158]
10167f884:	bl	0x10000ad40
10167f888:	ldr	x4, [sp, #0x90]
10167f88c:	str	x4, [x0, #0x8]
10167f890:	adrp	x27, 44083 ; 0x10c2b2000
10167f894:	ldr	w4, [x27, #0x360]
10167f898:	cbnz	w4, 0x10167f8a4
10167f89c:	ldr	x2, [sp, #0xa0]
10167f8a0:	b	0x10167f854
10167f8a4:	ldr	x1, [x0]
10167f8a8:	bl	0x100091de0
10167f8ac:	ldr	x2, [sp, #0xa0]
10167f8b0:	stp	x2, x1, [x25]
10167f8b4:	b	0x10167f854
10167f8b8:	ldr	x0, [sp, #0x170]
10167f8bc:	b	0x10167f848
10167f8c0:	stp	x0, x1, [sp, #0x8]
10167f8c4:	stp	x2, x3, [sp, #0x18]
10167f8c8:	mov	x3, x30
10167f8cc:	bl	0x10008fe50
10167f8d0:	ldp	x0, x1, [sp, #0x8]
10167f8d4:	ldp	x2, x3, [sp, #0x18]
10167f8d8:	b	0x10167f3c0
10167f8dc:	udf	#0x0

# ====== 0x10167f8e0  google3/third_party/jetski/admin_controls/admincontrols.mergeModels ======
10167f8e0:	ldr	x16, [x28, #0x10]
10167f8e4:	sub	x17, sp, #0x20
10167f8e8:	cmp	x17, x16
10167f8ec:	b.ls	0x10167fe64
10167f8f0:	str	x30, [sp, #-0xa0]!
10167f8f4:	stur	x29, [sp, #-0x8]
10167f8f8:	sub	x29, sp, #0x8
10167f8fc:	cbz	x1, 0x10167f9e8
10167f900:	str	x1, [sp, #0xb0]
10167f904:	cbnz	x0, 0x10167f920
10167f908:	orr	x0, xzr, #0x40
10167f90c:	adrp	x1, 29595 ; 0x108a1a000
10167f910:	add	x1, x1, #0x58
10167f914:	orr	x2, xzr, #0x1
10167f918:	bl	0x100022b20
10167f91c:	ldr	x1, [sp, #0xb0]
10167f920:	str	x0, [sp, #0x70]
10167f924:	ldp	x3, x4, [x1]
10167f928:	cbz	x3, 0x10167f9f4
10167f92c:	cbnz	x3, 0x10167f940
10167f930:	mov	x2, xzr
10167f934:	mov	x3, xzr
10167f938:	mov	x4, xzr
10167f93c:	b	0x10167f9bc
10167f940:	cbnz	x4, 0x10167f958
10167f944:	mov	x2, xzr
10167f948:	adrp	x5, 44079 ; 0x10c2ae000
10167f94c:	add	x5, x5, #0x780
10167f950:	mov	x6, xzr
10167f954:	b	0x10167f994
10167f958:	str	x4, [sp, #0x50]
10167f95c:	str	x3, [sp, #0x68]
10167f960:	adrp	x0, 44079 ; 0x10c2ae000
10167f964:	add	x0, x0, #0x780
10167f968:	mov	x1, x4
10167f96c:	mov	x2, xzr
10167f970:	mov	x3, x1
10167f974:	adrp	x4, 30576 ; 0x108def000
10167f978:	add	x4, x4, #0x8f0
10167f97c:	bl	0x10008c680
10167f980:	ldr	x3, [sp, #0x68]
10167f984:	ldr	x4, [sp, #0x50]
10167f988:	mov	x5, x0
10167f98c:	mov	x6, x2
10167f990:	mov	x2, x1
10167f994:	stp	x2, x6, [sp, #0x38]
10167f998:	str	x5, [sp, #0x58]
10167f99c:	adrp	x0, 30576 ; 0x108def000
10167f9a0:	add	x0, x0, #0x8f0
10167f9a4:	mov	x1, x5
10167f9a8:	bl	0x100087cb0
10167f9ac:	ldr	x0, [sp, #0x70]
10167f9b0:	ldr	x1, [sp, #0xb0]
10167f9b4:	ldp	x2, x3, [sp, #0x38]
10167f9b8:	ldr	x4, [sp, #0x58]
10167f9bc:	stp	x2, x3, [x0, #0x8]
10167f9c0:	adrp	x27, 44083 ; 0x10c2b2000
10167f9c4:	ldr	w3, [x27, #0x360]
10167f9c8:	cbz	w3, 0x10167f9d8
10167f9cc:	ldr	x3, [x0]
10167f9d0:	bl	0x100091de0
10167f9d4:	stp	x4, x3, [x25]
10167f9d8:	str	x2, [sp, #0x38]
10167f9dc:	str	x4, [x0]
10167f9e0:	mov	x3, xzr
10167f9e4:	b	0x10167fafc
10167f9e8:	ldur	x29, [sp, #-0x8]
10167f9ec:	ldr	x30, [sp], #0xa0
10167f9f0:	ret
10167f9f4:	ldp	x2, x3, [x1, #0x18]
10167f9f8:	cbz	x3, 0x10167fa44
10167f9fc:	str	x3, [x0, #0x20]
10167fa00:	adrp	x27, 44083 ; 0x10c2b2000
10167fa04:	ldr	w3, [x27, #0x360]
10167fa08:	cbz	w3, 0x10167fa18
10167fa0c:	ldr	x3, [x0, #0x18]
10167fa10:	bl	0x100091de0
10167fa14:	stp	x2, x3, [x25]
10167fa18:	str	x2, [x0, #0x18]
10167fa1c:	ldr	x2, [x1, #0x8]
10167fa20:	cbnz	x2, 0x10167fa44
10167fa24:	stp	xzr, xzr, [x0, #0x8]
10167fa28:	adrp	x27, 44083 ; 0x10c2b2000
10167fa2c:	ldr	w2, [x27, #0x360]
10167fa30:	cbz	w2, 0x10167fa40
10167fa34:	ldr	x2, [x0]
10167fa38:	bl	0x100091dd0
10167fa3c:	str	x2, [x25]
10167fa40:	str	xzr, [x0]
10167fa44:	add	x2, sp, #0x78
10167fa48:	stp	xzr, xzr, [x2]
10167fa4c:	stp	xzr, xzr, [x2, #0x10]
10167fa50:	ldp	x3, x4, [x1, #0x28]
10167fa54:	stp	x3, x4, [sp, #0x78]
10167fa58:	ldp	x3, x4, [x0, #0x28]
10167fa5c:	stp	x3, x4, [sp, #0x88]
10167fa60:	mov	x3, xzr
10167fa64:	b	0x10167fa70
10167fa68:	add	x2, x4, #0x10
10167fa6c:	add	x3, x3, #0x1
10167fa70:	cmp	x3, #0x2
10167fa74:	b.ge	0x10167fa88
10167fa78:	mov	x4, x2
10167fa7c:	ldp	x2, x5, [x2]
10167fa80:	cbz	x5, 0x10167fa68
10167fa84:	b	0x10167fa90
10167fa88:	mov	x5, xzr
10167fa8c:	mov	x2, xzr
10167fa90:	str	x5, [x0, #0x30]
10167fa94:	adrp	x27, 44083 ; 0x10c2b2000
10167fa98:	ldr	w3, [x27, #0x360]
10167fa9c:	cbz	w3, 0x10167faac
10167faa0:	ldr	x3, [x0, #0x28]
10167faa4:	bl	0x100091de0
10167faa8:	stp	x2, x3, [x25]
10167faac:	str	x2, [x0, #0x28]
10167fab0:	ldr	x0, [x0, #0x38]
10167fab4:	ldr	x1, [x1, #0x38]
10167fab8:	bl	0x10167fe80
10167fabc:	adrp	x27, 44083 ; 0x10c2b2000
10167fac0:	ldr	w2, [x27, #0x360]
10167fac4:	cbnz	w2, 0x10167fad0
10167fac8:	ldr	x1, [sp, #0x70]
10167facc:	b	0x10167fae0
10167fad0:	ldr	x1, [sp, #0x70]
10167fad4:	ldr	x2, [x1, #0x38]
10167fad8:	bl	0x100091de0
10167fadc:	stp	x0, x2, [x25]
10167fae0:	str	x0, [x1, #0x38]
10167fae4:	mov	x0, x1
10167fae8:	ldur	x29, [sp, #-0x8]
10167faec:	ldr	x30, [sp], #0xa0
10167faf0:	ret
10167faf4:	str	x4, [x5, #0x68]
10167faf8:	add	x3, x3, #0x1
10167fafc:	cmp	x3, x2
10167fb00:	b.ge	0x10167fdfc
10167fb04:	ldp	x4, x5, [x0]
10167fb08:	cmp	x3, x5
10167fb0c:	b.hs	0x10167fe5c
10167fb10:	str	x3, [sp, #0x48]
10167fb14:	add	x5, x3, x3, lsl #4
10167fb18:	str	x5, [sp, #0x50]
10167fb1c:	add	x4, x4, x5, lsl #3
10167fb20:	ldr	x4, [x4, #0x50]
10167fb24:	cbnz	x4, 0x10167fb30
10167fb28:	mov	x4, xzr
10167fb2c:	b	0x10167fb60
10167fb30:	str	x4, [sp, #0x60]
10167fb34:	adrp	x0, 28042 ; 0x108409000
10167fb38:	add	x0, x0, #0x348
10167fb3c:	bl	0x100021410
10167fb40:	ldr	x1, [sp, #0x60]
10167fb44:	ldrb	w1, [x1]
10167fb48:	strb	w1, [x0]
10167fb4c:	ldr	x1, [sp, #0xb0]
10167fb50:	ldr	x2, [sp, #0x38]
10167fb54:	ldp	x3, x5, [sp, #0x48]
10167fb58:	mov	x4, x0
10167fb5c:	ldr	x0, [sp, #0x70]
10167fb60:	ldp	x6, x7, [x0]
10167fb64:	cmp	x3, x7
10167fb68:	b.hs	0x10167fe58
10167fb6c:	add	x6, x6, x5, lsl #3
10167fb70:	adrp	x27, 44083 ; 0x10c2b2000
10167fb74:	ldr	w7, [x27, #0x360]
10167fb78:	cbz	w7, 0x10167fb88
10167fb7c:	ldr	x7, [x6, #0x50]
10167fb80:	bl	0x100091de0
10167fb84:	stp	x4, x7, [x25]
10167fb88:	str	x4, [x6, #0x50]
10167fb8c:	ldp	x4, x6, [x0]
10167fb90:	cmp	x3, x6
10167fb94:	b.hs	0x10167fe54
10167fb98:	add	x4, x4, x5, lsl #3
10167fb9c:	ldr	x4, [x4, #0x70]
10167fba0:	cbnz	x4, 0x10167fbac
10167fba4:	mov	x4, xzr
10167fba8:	b	0x10167fbdc
10167fbac:	str	x4, [sp, #0x60]
10167fbb0:	adrp	x0, 28042 ; 0x108409000
10167fbb4:	add	x0, x0, #0x348
10167fbb8:	bl	0x100021410
10167fbbc:	ldr	x1, [sp, #0x60]
10167fbc0:	ldrb	w1, [x1]
10167fbc4:	strb	w1, [x0]
10167fbc8:	ldr	x1, [sp, #0xb0]
10167fbcc:	ldr	x2, [sp, #0x38]
10167fbd0:	ldp	x3, x5, [sp, #0x48]
10167fbd4:	mov	x4, x0
10167fbd8:	ldr	x0, [sp, #0x70]
10167fbdc:	ldp	x6, x7, [x0]
10167fbe0:	cmp	x3, x7
10167fbe4:	b.hs	0x10167fe50
10167fbe8:	add	x6, x6, x5, lsl #3
10167fbec:	adrp	x27, 44083 ; 0x10c2b2000
10167fbf0:	ldr	w7, [x27, #0x360]
10167fbf4:	cbz	w7, 0x10167fc04
10167fbf8:	ldr	x7, [x6, #0x70]
10167fbfc:	bl	0x100091de0
10167fc00:	stp	x4, x7, [x25]
10167fc04:	str	x4, [x6, #0x70]
10167fc08:	ldp	x4, x6, [x0]
10167fc0c:	cmp	x3, x6
10167fc10:	b.hs	0x10167fe4c
10167fc14:	add	x4, x4, x5, lsl #3
10167fc18:	ldr	x4, [x4, #0x78]
10167fc1c:	cbnz	x4, 0x10167fc28
10167fc20:	mov	x4, xzr
10167fc24:	b	0x10167fc58
10167fc28:	str	x4, [sp, #0x60]
10167fc2c:	adrp	x0, 28042 ; 0x108409000
10167fc30:	add	x0, x0, #0x348
10167fc34:	bl	0x100021410
10167fc38:	ldr	x1, [sp, #0x60]
10167fc3c:	ldrb	w1, [x1]
10167fc40:	strb	w1, [x0]
10167fc44:	ldr	x1, [sp, #0xb0]
10167fc48:	ldr	x2, [sp, #0x38]
10167fc4c:	ldp	x3, x5, [sp, #0x48]
10167fc50:	mov	x4, x0
10167fc54:	ldr	x0, [sp, #0x70]
10167fc58:	ldp	x6, x7, [x0]
10167fc5c:	cmp	x3, x7
10167fc60:	b.hs	0x10167fe48
10167fc64:	add	x6, x6, x5, lsl #3
10167fc68:	adrp	x27, 44083 ; 0x10c2b2000
10167fc6c:	ldr	w7, [x27, #0x360]
10167fc70:	cbz	w7, 0x10167fc80
10167fc74:	ldr	x7, [x6, #0x78]
10167fc78:	bl	0x100091de0
10167fc7c:	stp	x4, x7, [x25]
10167fc80:	str	x4, [x6, #0x78]
10167fc84:	ldp	x4, x6, [x0]
10167fc88:	cmp	x3, x6
10167fc8c:	b.hs	0x10167fe44
10167fc90:	add	x4, x4, x5, lsl #3
10167fc94:	ldr	x4, [x4, #0x80]
10167fc98:	cbnz	x4, 0x10167fca4
10167fc9c:	mov	x4, xzr
10167fca0:	b	0x10167fcd4
10167fca4:	str	x4, [sp, #0x60]
10167fca8:	adrp	x0, 28042 ; 0x108409000
10167fcac:	add	x0, x0, #0x348
10167fcb0:	bl	0x100021410
10167fcb4:	ldr	x1, [sp, #0x60]
10167fcb8:	ldrb	w1, [x1]
10167fcbc:	strb	w1, [x0]
10167fcc0:	ldr	x1, [sp, #0xb0]
10167fcc4:	ldr	x2, [sp, #0x38]
10167fcc8:	ldp	x3, x5, [sp, #0x48]
10167fccc:	mov	x4, x0
10167fcd0:	ldr	x0, [sp, #0x70]
10167fcd4:	ldp	x6, x7, [x0]
10167fcd8:	cmp	x3, x7
10167fcdc:	b.hs	0x10167fe40
10167fce0:	add	x6, x6, x5, lsl #3
10167fce4:	adrp	x27, 44083 ; 0x10c2b2000
10167fce8:	ldr	w7, [x27, #0x360]
10167fcec:	cbz	w7, 0x10167fcfc
10167fcf0:	ldr	x7, [x6, #0x80]
10167fcf4:	bl	0x100091de0
10167fcf8:	stp	x4, x7, [x25]
10167fcfc:	str	x4, [x6, #0x80]
10167fd00:	ldp	x4, x6, [x0]
10167fd04:	cmp	x3, x6
10167fd08:	b.hs	0x10167fe3c
10167fd0c:	add	x4, x4, x5, lsl #3
10167fd10:	ldr	x4, [x4, #0x60]
10167fd14:	cbnz	x4, 0x10167fd20
10167fd18:	mov	x4, xzr
10167fd1c:	b	0x10167fd50
10167fd20:	str	x4, [sp, #0x60]
10167fd24:	adrp	x0, 28042 ; 0x108409000
10167fd28:	add	x0, x0, #0x348
10167fd2c:	bl	0x100021410
10167fd30:	ldr	x1, [sp, #0x60]
10167fd34:	ldrb	w1, [x1]
10167fd38:	strb	w1, [x0]
10167fd3c:	ldr	x1, [sp, #0xb0]
10167fd40:	ldr	x2, [sp, #0x38]
10167fd44:	ldp	x3, x5, [sp, #0x48]
10167fd48:	mov	x4, x0
10167fd4c:	ldr	x0, [sp, #0x70]
10167fd50:	ldp	x6, x7, [x0]
10167fd54:	cmp	x3, x7
10167fd58:	b.hs	0x10167fe38
10167fd5c:	add	x6, x6, x5, lsl #3
10167fd60:	adrp	x27, 44083 ; 0x10c2b2000
10167fd64:	ldr	w7, [x27, #0x360]
10167fd68:	cbz	w7, 0x10167fd78
10167fd6c:	ldr	x7, [x6, #0x60]
10167fd70:	bl	0x100091de0
10167fd74:	stp	x4, x7, [x25]
10167fd78:	str	x4, [x6, #0x60]
10167fd7c:	ldp	x4, x6, [x0]
10167fd80:	cmp	x3, x6
10167fd84:	b.hs	0x10167fe34
10167fd88:	add	x4, x4, x5, lsl #3
10167fd8c:	ldr	x4, [x4, #0x68]
10167fd90:	cbnz	x4, 0x10167fd9c
10167fd94:	mov	x4, xzr
10167fd98:	b	0x10167fdd0
10167fd9c:	adrp	x0, 27360 ; 0x10815f000
10167fda0:	add	x0, x0, #0x458
10167fda4:	mov	x1, x4
10167fda8:	bl	0x100087ae0
10167fdac:	adrp	x2, 27360 ; 0x10815f000
10167fdb0:	add	x2, x2, #0x458
10167fdb4:	cmp	x0, x2
10167fdb8:	b.ne	0x10167fe24
10167fdbc:	ldr	x0, [sp, #0x70]
10167fdc0:	ldr	x2, [sp, #0x38]
10167fdc4:	ldp	x3, x5, [sp, #0x48]
10167fdc8:	mov	x4, x1
10167fdcc:	ldr	x1, [sp, #0xb0]
10167fdd0:	ldp	x6, x7, [x0]
10167fdd4:	cmp	x3, x7
10167fdd8:	b.hs	0x10167fe20
10167fddc:	add	x5, x6, x5, lsl #3
10167fde0:	adrp	x27, 44083 ; 0x10c2b2000
10167fde4:	ldr	w6, [x27, #0x360]
10167fde8:	cbz	w6, 0x10167faf4
10167fdec:	ldr	x6, [x5, #0x68]
10167fdf0:	bl	0x100091de0
10167fdf4:	stp	x4, x6, [x25]
10167fdf8:	b	0x10167faf4
10167fdfc:	str	xzr, [x0, #0x20]
10167fe00:	adrp	x27, 44083 ; 0x10c2b2000
10167fe04:	ldr	w2, [x27, #0x360]
10167fe08:	cbz	w2, 0x10167fe18
10167fe0c:	ldr	x2, [x0, #0x18]
10167fe10:	bl	0x100091dd0
10167fe14:	str	x2, [x25]
10167fe18:	str	xzr, [x0, #0x18]
10167fe1c:	b	0x10167f9f4
10167fe20:	bl	0x1000920b0
10167fe24:	mov	x1, x2
10167fe28:	adrp	x2, 28211 ; 0x1084b2000
10167fe2c:	add	x2, x2, #0x178
10167fe30:	bl	0x10001d790
10167fe34:	bl	0x1000920b0
10167fe38:	bl	0x1000920b0
10167fe3c:	bl	0x1000920b0
10167fe40:	bl	0x1000920b0
10167fe44:	bl	0x1000920b0
10167fe48:	bl	0x1000920b0
10167fe4c:	bl	0x1000920b0
10167fe50:	bl	0x1000920b0
10167fe54:	bl	0x1000920b0
10167fe58:	bl	0x1000920b0
10167fe5c:	bl	0x1000920b0
10167fe60:	nop
10167fe64:	stp	x0, x1, [sp, #0x8]
10167fe68:	mov	x3, x30
10167fe6c:	bl	0x10008fe50
10167fe70:	ldp	x0, x1, [sp, #0x8]
10167fe74:	b	0x10167f8e0
10167fe78:	udf	#0x0
10167fe7c:	udf	#0x0

# ====== 0x10167fe80  google3/third_party/jetski/admin_controls/admincontrols.mergeTiers ======
10167fe80:	ldr	x16, [x28, #0x10]
10167fe84:	sub	x17, sp, #0x20
10167fe88:	cmp	x17, x16
10167fe8c:	b.ls	0x10168011c
10167fe90:	str	x30, [sp, #-0xa0]!
10167fe94:	stur	x29, [sp, #-0x8]
10167fe98:	sub	x29, sp, #0x8
10167fe9c:	cbz	x1, 0x101680110
10167fea0:	str	x1, [sp, #0xb0]
10167fea4:	cbnz	x0, 0x10167fec0
10167fea8:	mov	x0, #0x48
10167feac:	adrp	x1, 29328 ; 0x10890f000
10167feb0:	add	x1, x1, #0xc98
10167feb4:	orr	x2, xzr, #0x1
10167feb8:	bl	0x100022e60
10167febc:	ldr	x1, [sp, #0xb0]
10167fec0:	str	x0, [sp, #0x90]
10167fec4:	ldp	x3, x4, [x1]
10167fec8:	cbz	x3, 0x10167ff84
10167fecc:	cbz	x3, 0x10167ff58
10167fed0:	cbnz	x4, 0x10167fee8
10167fed4:	mov	x2, xzr
10167fed8:	adrp	x5, 44079 ; 0x10c2ae000
10167fedc:	add	x5, x5, #0x780
10167fee0:	mov	x6, xzr
10167fee4:	b	0x10167ff24
10167fee8:	str	x4, [sp, #0x68]
10167feec:	str	x3, [sp, #0x88]
10167fef0:	adrp	x0, 44079 ; 0x10c2ae000
10167fef4:	add	x0, x0, #0x780
10167fef8:	mov	x1, x4
10167fefc:	mov	x2, xzr
10167ff00:	mov	x3, x1
10167ff04:	adrp	x4, 28029 ; 0x1083fc000
10167ff08:	add	x4, x4, #0xdc8
10167ff0c:	bl	0x10008c680
10167ff10:	ldr	x3, [sp, #0x88]
10167ff14:	ldr	x4, [sp, #0x68]
10167ff18:	mov	x5, x0
10167ff1c:	mov	x6, x2
10167ff20:	mov	x2, x1
10167ff24:	str	x6, [sp, #0x60]
10167ff28:	str	x2, [sp, #0x48]
10167ff2c:	str	x5, [sp, #0x80]
10167ff30:	adrp	x0, 28029 ; 0x1083fc000
10167ff34:	add	x0, x0, #0xdc8
10167ff38:	mov	x1, x5
10167ff3c:	bl	0x100087cb0
10167ff40:	ldr	x0, [sp, #0x90]
10167ff44:	ldr	x1, [sp, #0xb0]
10167ff48:	ldr	x2, [sp, #0x48]
10167ff4c:	ldr	x3, [sp, #0x60]
10167ff50:	ldr	x4, [sp, #0x80]
10167ff54:	b	0x10167ff64
10167ff58:	mov	x2, xzr
10167ff5c:	mov	x3, xzr
10167ff60:	mov	x4, xzr
10167ff64:	stp	x2, x3, [x0, #0x8]
10167ff68:	adrp	x27, 44083 ; 0x10c2b2000
10167ff6c:	ldr	w5, [x27, #0x360]
10167ff70:	cbz	w5, 0x10167ff80
10167ff74:	ldr	x5, [x0]
10167ff78:	bl	0x100091de0
10167ff7c:	stp	x4, x5, [x25]
10167ff80:	str	x4, [x0]
10167ff84:	ldp	x3, x4, [x1, #0x18]
10167ff88:	cbz	x3, 0x101680044
10167ff8c:	cbz	x3, 0x101680018
10167ff90:	cbnz	x4, 0x10167ffa8
10167ff94:	mov	x2, xzr
10167ff98:	adrp	x5, 44079 ; 0x10c2ae000
10167ff9c:	add	x5, x5, #0x780
10167ffa0:	mov	x6, xzr
10167ffa4:	b	0x10167ffe4
10167ffa8:	str	x3, [sp, #0x88]
10167ffac:	str	x4, [sp, #0x68]
10167ffb0:	adrp	x0, 44079 ; 0x10c2ae000
10167ffb4:	add	x0, x0, #0x780
10167ffb8:	mov	x1, x4
10167ffbc:	mov	x2, xzr
10167ffc0:	mov	x3, x1
10167ffc4:	adrp	x4, 28029 ; 0x1083fc000
10167ffc8:	add	x4, x4, #0xdc8
10167ffcc:	bl	0x10008c680
10167ffd0:	ldr	x3, [sp, #0x88]
10167ffd4:	ldr	x4, [sp, #0x68]
10167ffd8:	mov	x5, x0
10167ffdc:	mov	x6, x2
10167ffe0:	mov	x2, x1
10167ffe4:	str	x2, [sp, #0x40]
10167ffe8:	str	x6, [sp, #0x58]
10167ffec:	str	x5, [sp, #0x78]
10167fff0:	adrp	x0, 28029 ; 0x1083fc000
10167fff4:	add	x0, x0, #0xdc8
10167fff8:	mov	x1, x5
10167fffc:	bl	0x100087cb0
101680000:	ldr	x0, [sp, #0x90]
101680004:	ldr	x1, [sp, #0xb0]
101680008:	ldr	x2, [sp, #0x58]
10168000c:	ldr	x3, [sp, #0x40]
101680010:	ldr	x4, [sp, #0x78]
101680014:	b	0x101680024
101680018:	mov	x2, xzr
10168001c:	mov	x3, xzr
101680020:	mov	x4, xzr
101680024:	stp	x3, x2, [x0, #0x20]
101680028:	adrp	x27, 44082 ; 0x10c2b2000
10168002c:	ldr	w5, [x27, #0x360]
101680030:	cbz	w5, 0x101680040
101680034:	ldr	x5, [x0, #0x18]
101680038:	bl	0x100091de0
10168003c:	stp	x4, x5, [x25]
101680040:	str	x4, [x0, #0x18]
101680044:	ldp	x3, x1, [x1, #0x30]
101680048:	cbz	x3, 0x101680104
10168004c:	cbz	x3, 0x1016800d8
101680050:	cbnz	x1, 0x101680068
101680054:	mov	x2, xzr
101680058:	adrp	x4, 44078 ; 0x10c2ae000
10168005c:	add	x4, x4, #0x780
101680060:	mov	x5, xzr
101680064:	b	0x1016800a0
101680068:	str	x1, [sp, #0x68]
10168006c:	str	x3, [sp, #0x88]
101680070:	adrp	x0, 44078 ; 0x10c2ae000
101680074:	add	x0, x0, #0x780
101680078:	mov	x2, xzr
10168007c:	mov	x3, x1
101680080:	adrp	x4, 28028 ; 0x1083fc000
101680084:	add	x4, x4, #0xdc8
101680088:	bl	0x10008c680
10168008c:	ldr	x3, [sp, #0x88]
101680090:	mov	x4, x0
101680094:	mov	x5, x2
101680098:	mov	x2, x1
10168009c:	ldr	x1, [sp, #0x68]
1016800a0:	str	x5, [sp, #0x50]
1016800a4:	str	x2, [sp, #0x38]
1016800a8:	str	x4, [sp, #0x70]
1016800ac:	adrp	x0, 28028 ; 0x1083fc000
1016800b0:	add	x0, x0, #0xdc8
1016800b4:	mov	x5, x1
1016800b8:	mov	x1, x4
1016800bc:	mov	x4, x5
1016800c0:	bl	0x100087cb0
1016800c4:	ldr	x0, [sp, #0x90]
1016800c8:	ldr	x1, [sp, #0x50]
1016800cc:	ldr	x2, [sp, #0x38]
1016800d0:	ldr	x3, [sp, #0x70]
1016800d4:	b	0x1016800e4
1016800d8:	mov	x1, xzr
1016800dc:	mov	x2, xzr
1016800e0:	mov	x3, xzr
1016800e4:	stp	x2, x1, [x0, #0x38]
1016800e8:	adrp	x27, 44082 ; 0x10c2b2000
1016800ec:	ldr	w1, [x27, #0x360]
1016800f0:	cbz	w1, 0x101680100
1016800f4:	ldr	x1, [x0, #0x30]
1016800f8:	bl	0x100091de0
1016800fc:	stp	x3, x1, [x25]
101680100:	str	x3, [x0, #0x30]
101680104:	ldur	x29, [sp, #-0x8]
101680108:	ldr	x30, [sp], #0xa0
10168010c:	ret
101680110:	ldur	x29, [sp, #-0x8]
101680114:	ldr	x30, [sp], #0xa0
101680118:	ret
10168011c:	stp	x0, x1, [sp, #0x8]
101680120:	mov	x3, x30
101680124:	bl	0x10008fe50
101680128:	ldp	x0, x1, [sp, #0x8]
10168012c:	b	0x10167fe80

# ====== 0x101680130  google3/third_party/jetski/admin_controls/admincontrols.LoadDefaultEffectiveSettings ======
101680130:	ldr	x16, [x28, #0x10]
101680134:	cmp	sp, x16
101680138:	b.ls	0x10168019c
10168013c:	str	x30, [sp, #-0x60]!
101680140:	stur	x29, [sp, #-0x8]
101680144:	sub	x29, sp, #0x8
101680148:	stp	x2, x3, [sp, #0x78]
10168014c:	stp	x0, x1, [sp, #0x68]
101680150:	adrp	x0, 7273 ; 0x1032e9000
101680154:	add	x0, x0, #0x228
101680158:	orr	x1, xzr, #0x6
10168015c:	adrp	x2, 31055 ; 0x108fcf000
101680160:	add	x2, x2, #0xf08
101680164:	bl	0x10167d1d0
101680168:	stp	x1, x0, [sp, #0x48]
10168016c:	ldp	x0, x1, [sp, #0x68]
101680170:	ldp	x2, x3, [sp, #0x78]
101680174:	bl	0x1016801c0
101680178:	ldp	x1, x2, [sp, #0x70]
10168017c:	ldr	x3, [sp, #0x80]
101680180:	ldp	x5, x4, [sp, #0x48]
101680184:	mov	x6, x0
101680188:	ldr	x0, [sp, #0x68]
10168018c:	bl	0x101680570
101680190:	ldur	x29, [sp, #-0x8]
101680194:	ldr	x30, [sp], #0x60
101680198:	ret
10168019c:	stp	x0, x1, [sp, #0x8]
1016801a0:	stp	x2, x3, [sp, #0x18]
1016801a4:	mov	x3, x30
1016801a8:	bl	0x10008fe50
1016801ac:	ldp	x0, x1, [sp, #0x8]
1016801b0:	ldp	x2, x3, [sp, #0x18]
1016801b4:	b	0x101680130
1016801b8:	udf	#0x0
1016801bc:	udf	#0x0

# ====== 0x1016801c0  google3/third_party/jetski/admin_controls/admincontrols.loadUserConfigSettings ======
1016801c0:	ldr	x16, [x28, #0x10]
1016801c4:	sub	x17, sp, #0x40
1016801c8:	cmp	x17, x16
1016801cc:	b.ls	0x101680554
1016801d0:	str	x30, [sp, #-0xc0]!
1016801d4:	stur	x29, [sp, #-0x8]
1016801d8:	sub	x29, sp, #0x8
1016801dc:	stp	x0, x1, [sp, #0xc8]
1016801e0:	stp	x2, x3, [sp, #0xd8]
1016801e4:	cbz	x2, 0x101680544
1016801e8:	stp	x0, x1, [sp, #0xc8]
1016801ec:	mov	x0, x2
1016801f0:	mov	x1, x3
1016801f4:	bl	0x1009999b0
1016801f8:	cbz	x4, 0x101680298
1016801fc:	str	x5, [sp, #0x98]
101680200:	str	x4, [sp, #0x68]
101680204:	orr	x0, xzr, #0x10
101680208:	adrp	x1, 28106 ; 0x10844a000
10168020c:	add	x1, x1, #0xaf0
101680210:	orr	x2, xzr, #0x1
101680214:	bl	0x100021d10
101680218:	ldr	x1, [sp, #0x68]
10168021c:	cbz	x1, 0x101680228
101680220:	ldr	x4, [x1, #0x8]
101680224:	b	0x10168022c
101680228:	mov	x4, x1
10168022c:	str	x4, [x0]
101680230:	adrp	x27, 44082 ; 0x10c2b2000
101680234:	ldr	w11, [x27, #0x360]
101680238:	cbnz	w11, 0x101680244
10168023c:	ldr	x11, [sp, #0x98]
101680240:	b	0x101680250
101680244:	bl	0x100091dd0
101680248:	ldr	x11, [sp, #0x98]
10168024c:	str	x11, [x25]
101680250:	str	x11, [x0, #0x8]
101680254:	ldr	x1, [sp, #0xd0]
101680258:	orr	x2, xzr, #0x1
10168025c:	orr	x3, xzr, #0x1
101680260:	mov	x4, xzr
101680264:	mov	x5, xzr
101680268:	adrp	x6, 7858 ; 0x103532000
10168026c:	add	x6, x6, #0xc11
101680270:	mov	x7, #0x3a
101680274:	mov	x8, x0
101680278:	mov	x9, x2
10168027c:	mov	x10, x2
101680280:	ldr	x0, [sp, #0xc8]
101680284:	bl	0x10025ade0
101680288:	mov	x0, xzr
10168028c:	ldur	x29, [sp, #-0x8]
101680290:	ldr	x30, [sp], #0xc0
101680294:	ret
101680298:	str	x3, [sp, #0x78]
10168029c:	stp	x1, x2, [sp, #0xa8]
1016802a0:	str	x0, [sp, #0x70]
1016802a4:	ldr	x5, [x0, #0x38]
1016802a8:	nop
1016802ac:	mov	x0, x1
1016802b0:	ldr	x1, [sp, #0xc8]
1016802b4:	mov	x4, x3
1016802b8:	mov	x3, x2
1016802bc:	ldr	x2, [sp, #0xd0]
1016802c0:	blr	x5
1016802c4:	cbz	x3, 0x1016803d4
1016802c8:	str	x3, [sp, #0x68]
1016802cc:	str	x4, [sp, #0x98]
1016802d0:	adrp	x27, 44006 ; 0x10c266000
1016802d4:	add	x27, x27, #0xf00
1016802d8:	ldp	x2, x5, [x27]
1016802dc:	mov	x0, x3
1016802e0:	mov	x1, x4
1016802e4:	mov	x3, x5
1016802e8:	bl	0x100099120
1016802ec:	tbnz	w0, #0x0, 0x1016803c4
1016802f0:	ldr	x0, [sp, #0x70]
1016802f4:	ldp	x1, x2, [sp, #0xa8]
1016802f8:	ldr	x3, [sp, #0x78]
1016802fc:	bl	0x100993030
101680300:	str	x0, [sp, #0x88]
101680304:	str	x1, [sp, #0x60]
101680308:	orr	x0, xzr, #0x20
10168030c:	adrp	x1, 26923 ; 0x107fab000
101680310:	add	x1, x1, #0xb88
101680314:	orr	x2, xzr, #0x1
101680318:	bl	0x100022410
10168031c:	str	x0, [sp, #0xa0]
101680320:	ldr	x0, [sp, #0x88]
101680324:	ldr	x1, [sp, #0x60]
101680328:	bl	0x100086fc0
10168032c:	adrp	x4, 28028 ; 0x1083fc000
101680330:	add	x4, x4, #0xdc8
101680334:	ldr	x8, [sp, #0xa0]
101680338:	str	x4, [x8]
10168033c:	adrp	x27, 44082 ; 0x10c2b2000
101680340:	ldr	w4, [x27, #0x360]
101680344:	cbz	w4, 0x101680354
101680348:	ldr	x11, [x8, #0x8]
10168034c:	bl	0x100091de0
101680350:	stp	x0, x11, [x25]
101680354:	str	x0, [x8, #0x8]
101680358:	ldr	x0, [sp, #0x68]
10168035c:	cbz	x0, 0x101680368
101680360:	ldr	x3, [x0, #0x8]
101680364:	b	0x10168036c
101680368:	mov	x3, x0
10168036c:	str	x3, [x8, #0x10]
101680370:	adrp	x27, 44082 ; 0x10c2b2000
101680374:	ldr	w11, [x27, #0x360]
101680378:	cbnz	w11, 0x101680384
10168037c:	ldr	x12, [sp, #0x98]
101680380:	b	0x101680394
101680384:	ldr	x11, [x8, #0x18]
101680388:	bl	0x100091de0
10168038c:	ldr	x12, [sp, #0x98]
101680390:	stp	x12, x11, [x25]
101680394:	str	x12, [x8, #0x18]
101680398:	ldp	x0, x1, [sp, #0xc8]
10168039c:	orr	x2, xzr, #0x1
1016803a0:	orr	x3, xzr, #0x1
1016803a4:	mov	x4, xzr
1016803a8:	mov	x5, xzr
1016803ac:	adrp	x6, 7851 ; 0x10352b000
1016803b0:	add	x6, x6, #0x661
1016803b4:	orr	x7, xzr, #0x38
1016803b8:	orr	x9, xzr, #0x2
1016803bc:	mov	x10, x9
1016803c0:	bl	0x10025ade0
1016803c4:	mov	x0, xzr
1016803c8:	ldur	x29, [sp, #-0x8]
1016803cc:	ldr	x30, [sp], #0xc0
1016803d0:	ret
1016803d4:	bl	0x10167dee0
1016803d8:	cbnz	x1, 0x101680458
1016803dc:	cbz	x0, 0x101680444
1016803e0:	ldr	x1, [x0, #0x18]
1016803e4:	cbz	x1, 0x10168043c
1016803e8:	ldr	x2, [x1, #0x10]
1016803ec:	cbz	x2, 0x10168043c
1016803f0:	ldr	x1, [x1]
1016803f4:	cbnz	x1, 0x10168043c
1016803f8:	str	x0, [sp, #0x90]
1016803fc:	adrp	x0, 28029 ; 0x1083fd000
101680400:	add	x0, x0, #0x1c8
101680404:	bl	0x100021410
101680408:	orr	x1, xzr, #0x1
10168040c:	strb	w1, [x0]
101680410:	ldr	x1, [sp, #0x90]
101680414:	ldr	x2, [x1, #0x18]
101680418:	ldrsb	x27, [x2]
10168041c:	adrp	x27, 44082 ; 0x10c2b2000
101680420:	ldr	w3, [x27, #0x360]
101680424:	cbz	w3, 0x101680434
101680428:	ldr	x3, [x2]
10168042c:	bl	0x100091de0
101680430:	stp	x0, x3, [x25]
101680434:	str	x0, [x2]
101680438:	b	0x101680448
10168043c:	mov	x1, x0
101680440:	b	0x101680448
101680444:	mov	x1, x0
101680448:	mov	x0, x1
10168044c:	ldur	x29, [sp, #-0x8]
101680450:	ldr	x30, [sp], #0xc0
101680454:	ret
101680458:	str	x1, [sp, #0x68]
10168045c:	str	x2, [sp, #0x98]
101680460:	ldr	x0, [sp, #0x70]
101680464:	ldp	x1, x2, [sp, #0xa8]
101680468:	ldr	x3, [sp, #0x78]
10168046c:	bl	0x100993030
101680470:	str	x0, [sp, #0x80]
101680474:	str	x1, [sp, #0x58]
101680478:	orr	x0, xzr, #0x20
10168047c:	adrp	x1, 26923 ; 0x107fab000
101680480:	add	x1, x1, #0xb88
101680484:	orr	x2, xzr, #0x1
101680488:	bl	0x100022410
10168048c:	str	x0, [sp, #0xa0]
101680490:	ldr	x0, [sp, #0x80]
101680494:	ldr	x1, [sp, #0x58]
101680498:	bl	0x100086fc0
10168049c:	adrp	x4, 28028 ; 0x1083fc000
1016804a0:	add	x4, x4, #0xdc8
1016804a4:	ldr	x8, [sp, #0xa0]
1016804a8:	str	x4, [x8]
1016804ac:	adrp	x27, 44082 ; 0x10c2b2000
1016804b0:	ldr	w4, [x27, #0x360]
1016804b4:	cbz	w4, 0x1016804c4
1016804b8:	ldr	x11, [x8, #0x8]
1016804bc:	bl	0x100091de0
1016804c0:	stp	x0, x11, [x25]
1016804c4:	str	x0, [x8, #0x8]
1016804c8:	ldr	x0, [sp, #0x68]
1016804cc:	cbz	x0, 0x1016804d8
1016804d0:	ldr	x1, [x0, #0x8]
1016804d4:	b	0x1016804dc
1016804d8:	mov	x1, x0
1016804dc:	str	x1, [x8, #0x10]
1016804e0:	adrp	x27, 44082 ; 0x10c2b2000
1016804e4:	ldr	w11, [x27, #0x360]
1016804e8:	cbnz	w11, 0x1016804f4
1016804ec:	ldr	x12, [sp, #0x98]
1016804f0:	b	0x101680504
1016804f4:	ldr	x11, [x8, #0x18]
1016804f8:	bl	0x100091de0
1016804fc:	ldr	x12, [sp, #0x98]
101680500:	stp	x12, x11, [x25]
101680504:	str	x12, [x8, #0x18]
101680508:	ldp	x0, x1, [sp, #0xc8]
10168050c:	orr	x2, xzr, #0x1
101680510:	orr	x3, xzr, #0x1
101680514:	mov	x4, xzr
101680518:	mov	x5, xzr
10168051c:	adrp	x6, 7855 ; 0x10352f000
101680520:	add	x6, x6, #0x3e8
101680524:	mov	x7, #0x39
101680528:	orr	x9, xzr, #0x2
10168052c:	mov	x10, x9
101680530:	bl	0x10025ade0
101680534:	mov	x0, xzr
101680538:	ldur	x29, [sp, #-0x8]
10168053c:	ldr	x30, [sp], #0xc0
101680540:	ret
101680544:	mov	x0, xzr
101680548:	ldur	x29, [sp, #-0x8]
10168054c:	ldr	x30, [sp], #0xc0
101680550:	ret
101680554:	stp	x0, x1, [sp, #0x8]
101680558:	stp	x2, x3, [sp, #0x18]
10168055c:	mov	x3, x30
101680560:	bl	0x10008fe50
101680564:	ldp	x0, x1, [sp, #0x8]
101680568:	ldp	x2, x3, [sp, #0x18]
10168056c:	b	0x1016801c0

# ====== 0x101680570  google3/third_party/jetski/admin_controls/admincontrols.loadEffectiveSettings ======
101680570:	ldr	x16, [x28, #0x10]
101680574:	sub	x17, sp, #0xb0
101680578:	cmp	x17, x16
10168057c:	b.ls	0x101680960
101680580:	sub	x20, sp, #0x130
101680584:	stp	x29, x30, [x20, #-0x8]
101680588:	mov	sp, x20
10168058c:	sub	x29, sp, #0x8
101680590:	stp	x2, x3, [sp, #0x148]
101680594:	str	x4, [sp, #0x158]
101680598:	str	x6, [sp, #0x168]
10168059c:	stp	x0, x1, [sp, #0x138]
1016805a0:	cbnz	x5, 0x1016805d4
1016805a4:	stp	x2, x3, [sp, #0x148]
1016805a8:	nop
1016805ac:	adrp	x0, 7273 ; 0x1032e9000
1016805b0:	add	x0, x0, #0x228
1016805b4:	orr	x1, xzr, #0x6
1016805b8:	adrp	x2, 31055 ; 0x108fcf000
1016805bc:	add	x2, x2, #0xf08
1016805c0:	bl	0x10167d1d0
1016805c4:	ldp	x2, x3, [sp, #0x148]
1016805c8:	mov	x5, x1
1016805cc:	mov	x4, x0
1016805d0:	ldp	x0, x1, [sp, #0x138]
1016805d4:	cbnz	x5, 0x1016805e0
1016805d8:	mov	x2, xzr
1016805dc:	b	0x1016805f4
1016805e0:	str	x4, [sp, #0x120]
1016805e4:	str	x5, [sp, #0x60]
1016805e8:	bl	0x101680990
1016805ec:	cbnz	x1, 0x101680698
1016805f0:	mov	x2, x0
1016805f4:	str	x2, [sp, #0x68]
1016805f8:	adrp	x0, 31055 ; 0x108fcf000
1016805fc:	add	x0, x0, #0xf08
101680600:	bl	0x10167e080
101680604:	str	x0, [sp, #0x80]
101680608:	mov	x1, x0
10168060c:	ldr	x2, [sp, #0x168]
101680610:	ldr	x0, [sp, #0x68]
101680614:	bl	0x10167e920
101680618:	str	x0, [sp, #0x88]
10168061c:	bl	0x10167d300
101680620:	cbz	x0, 0x101680680
101680624:	ldr	x2, [sp, #0x68]
101680628:	cbz	x2, 0x101680768
10168062c:	str	x1, [sp, #0x70]
101680630:	str	x0, [sp, #0x50]
101680634:	mov	x0, x2
101680638:	ldr	x1, [sp, #0x80]
10168063c:	mov	x2, xzr
101680640:	bl	0x10167e920
101680644:	str	x0, [sp, #0x118]
101680648:	ldr	x0, [sp, #0x68]
10168064c:	mov	x1, xzr
101680650:	ldr	x2, [sp, #0x168]
101680654:	bl	0x10167e920
101680658:	str	x0, [sp, #0x110]
10168065c:	ldr	x0, [sp, #0x68]
101680660:	mov	x1, xzr
101680664:	mov	x2, xzr
101680668:	bl	0x10167e920
10168066c:	ldp	x4, x3, [sp, #0x110]
101680670:	stp	x3, x4, [sp, #0xc8]
101680674:	str	x0, [sp, #0xd8]
101680678:	mov	x0, xzr
10168067c:	b	0x1016807ec
101680680:	ldr	x0, [sp, #0x88]
101680684:	mov	x1, xzr
101680688:	mov	x2, xzr
10168068c:	ldp	x29, x30, [sp, #-0x8]
101680690:	add	sp, sp, #0x130
101680694:	ret
101680698:	str	x2, [sp, #0x78]
10168069c:	str	x1, [sp, #0x58]
1016806a0:	add	x3, sp, #0xe0
1016806a4:	stp	xzr, xzr, [x3]
1016806a8:	stp	xzr, xzr, [x3, #0x10]
1016806ac:	stp	xzr, xzr, [x3, #0x20]
1016806b0:	adrp	x27, 43743 ; 0x10c15f000
1016806b4:	add	x27, x27, #0x9f0
1016806b8:	ldp	x3, x4, [x27]
1016806bc:	cbz	x3, 0x1016806c4
1016806c0:	ldr	x3, [x3, #0x8]
1016806c4:	stp	x3, x4, [sp, #0xe0]
1016806c8:	ldr	x0, [sp, #0x120]
1016806cc:	ldr	x1, [sp, #0x60]
1016806d0:	bl	0x100086fc0
1016806d4:	adrp	x2, 28028 ; 0x1083fc000
1016806d8:	add	x2, x2, #0xdc8
1016806dc:	stp	x2, x0, [sp, #0xf0]
1016806e0:	ldr	x0, [sp, #0x58]
1016806e4:	cbz	x0, 0x1016806f0
1016806e8:	ldr	x1, [x0, #0x8]
1016806ec:	b	0x1016806f4
1016806f0:	mov	x1, x0
1016806f4:	ldr	x5, [sp, #0x78]
1016806f8:	stp	x1, x5, [sp, #0x100]
1016806fc:	adrp	x0, 7456 ; 0x1033a0000
101680700:	add	x0, x0, #0x9a5
101680704:	orr	x1, xzr, #0xe
101680708:	add	x2, sp, #0xe0
10168070c:	orr	x3, xzr, #0x3
101680710:	mov	x4, x3
101680714:	bl	0x10010f4d0
101680718:	cbnz	x0, 0x101680750
10168071c:	nop
101680720:	orr	x0, xzr, #0x10
101680724:	adrp	x1, 28584 ; 0x108628000
101680728:	add	x1, x1, #0xa78
10168072c:	orr	x2, xzr, #0x1
101680730:	bl	0x100021d10
101680734:	adrp	x3, 7456 ; 0x1033a0000
101680738:	add	x3, x3, #0x9a5
10168073c:	orr	x4, xzr, #0xe
101680740:	stp	x3, x4, [x0]
101680744:	mov	x1, x0
101680748:	adrp	x0, 30902 ; 0x108f36000
10168074c:	add	x0, x0, #0xfe8
101680750:	mov	x2, x1
101680754:	mov	x1, x0
101680758:	mov	x0, xzr
10168075c:	ldp	x29, x30, [sp, #-0x8]
101680760:	add	sp, sp, #0x130
101680764:	ret
101680768:	stp	xzr, xzr, [sp, #0x98]
10168076c:	cbz	x0, 0x101680774
101680770:	ldr	x0, [x0, #0x8]
101680774:	stp	x0, x1, [sp, #0x98]
101680778:	adrp	x0, 7659 ; 0x10346b000
10168077c:	add	x0, x0, #0x76a
101680780:	mov	x1, #0x1a
101680784:	add	x2, sp, #0x98
101680788:	orr	x3, xzr, #0x1
10168078c:	mov	x4, x3
101680790:	bl	0x10010f4d0
101680794:	cbnz	x0, 0x1016807cc
101680798:	nop
10168079c:	orr	x0, xzr, #0x10
1016807a0:	adrp	x1, 28584 ; 0x108628000
1016807a4:	add	x1, x1, #0xa78
1016807a8:	orr	x2, xzr, #0x1
1016807ac:	bl	0x100021d10
1016807b0:	adrp	x3, 7659 ; 0x10346b000
1016807b4:	add	x3, x3, #0x76a
1016807b8:	mov	x4, #0x1a
1016807bc:	stp	x3, x4, [x0]
1016807c0:	mov	x1, x0
1016807c4:	adrp	x0, 30902 ; 0x108f36000
1016807c8:	add	x0, x0, #0xfe8
1016807cc:	mov	x2, x1
1016807d0:	mov	x1, x0
1016807d4:	ldr	x0, [sp, #0x88]
1016807d8:	ldp	x29, x30, [sp, #-0x8]
1016807dc:	add	sp, sp, #0x130
1016807e0:	ret
1016807e4:	ldr	x1, [sp, #0x60]
1016807e8:	add	x0, x1, #0x1
1016807ec:	cmp	x0, #0x3
1016807f0:	b.ge	0x1016808a8
1016807f4:	str	x0, [sp, #0x60]
1016807f8:	add	x1, sp, #0xc8
1016807fc:	ldr	x0, [x1, x0, lsl #3]
101680800:	str	x0, [sp, #0x90]
101680804:	bl	0x10167d300
101680808:	cbnz	x0, 0x1016807e4
10168080c:	orr	x0, xzr, #0x10
101680810:	adrp	x1, 28106 ; 0x10844a000
101680814:	add	x1, x1, #0xaf0
101680818:	orr	x2, xzr, #0x1
10168081c:	bl	0x100021d10
101680820:	ldr	x1, [sp, #0x50]
101680824:	cbz	x1, 0x101680830
101680828:	ldr	x11, [x1, #0x8]
10168082c:	b	0x101680834
101680830:	mov	x11, x1
101680834:	str	x11, [x0]
101680838:	adrp	x27, 44082 ; 0x10c2b2000
10168083c:	ldr	w11, [x27, #0x360]
101680840:	cbnz	w11, 0x10168084c
101680844:	ldr	x11, [sp, #0x70]
101680848:	b	0x101680858
10168084c:	bl	0x100091dd0
101680850:	ldr	x11, [sp, #0x70]
101680854:	str	x11, [x25]
101680858:	str	x11, [x0, #0x8]
10168085c:	ldr	x1, [sp, #0x140]
101680860:	orr	x2, xzr, #0x1
101680864:	orr	x3, xzr, #0x1
101680868:	mov	x4, xzr
10168086c:	mov	x5, xzr
101680870:	adrp	x6, 7932 ; 0x10357c000
101680874:	add	x6, x6, #0xc9d
101680878:	mov	x7, #0x64
10168087c:	mov	x8, x0
101680880:	mov	x9, x2
101680884:	mov	x10, x2
101680888:	ldr	x0, [sp, #0x138]
10168088c:	bl	0x10025ade0
101680890:	ldr	x0, [sp, #0x90]
101680894:	mov	x1, xzr
101680898:	mov	x2, xzr
10168089c:	ldp	x29, x30, [sp, #-0x8]
1016808a0:	add	sp, sp, #0x130
1016808a4:	ret
1016808a8:	ldr	x0, [sp, #0x68]
1016808ac:	bl	0x10167aa50
1016808b0:	tbz	w0, #0x0, 0x101680954
1016808b4:	add	x2, sp, #0xa8
1016808b8:	stp	xzr, xzr, [x2]
1016808bc:	stp	xzr, xzr, [x2, #0x10]
1016808c0:	adrp	x27, 43743 ; 0x10c15f000
1016808c4:	add	x27, x27, #0x9f0
1016808c8:	ldp	x5, x6, [x27]
1016808cc:	cbz	x5, 0x1016808d4
1016808d0:	ldr	x5, [x5, #0x8]
1016808d4:	stp	x5, x6, [sp, #0xa8]
1016808d8:	ldr	x0, [sp, #0x50]
1016808dc:	cbz	x0, 0x1016808e4
1016808e0:	ldr	x0, [x0, #0x8]
1016808e4:	ldr	x5, [sp, #0x70]
1016808e8:	stp	x0, x5, [sp, #0xb8]
1016808ec:	adrp	x0, 7273 ; 0x1032e9000
1016808f0:	add	x0, x0, #0xc30
1016808f4:	orr	x1, xzr, #0x6
1016808f8:	orr	x3, xzr, #0x2
1016808fc:	mov	x4, x3
101680900:	bl	0x10010f4d0
101680904:	cbnz	x0, 0x10168093c
101680908:	nop
10168090c:	orr	x0, xzr, #0x10
101680910:	adrp	x1, 28584 ; 0x108628000
101680914:	add	x1, x1, #0xa78
101680918:	orr	x2, xzr, #0x1
10168091c:	bl	0x100021d10
101680920:	adrp	x3, 7273 ; 0x1032e9000
101680924:	add	x3, x3, #0xc30
101680928:	orr	x4, xzr, #0x6
10168092c:	stp	x3, x4, [x0]
101680930:	mov	x1, x0
101680934:	adrp	x0, 30902 ; 0x108f36000
101680938:	add	x0, x0, #0xfe8
10168093c:	mov	x2, x1
101680940:	mov	x1, x0
101680944:	ldr	x0, [sp, #0x88]
101680948:	ldp	x29, x30, [sp, #-0x8]
10168094c:	add	sp, sp, #0x130
101680950:	ret
101680954:	ldr	x0, [sp, #0x50]
101680958:	ldr	x1, [sp, #0x70]
10168095c:	b	0x101680768
101680960:	stp	x0, x1, [sp, #0x8]
101680964:	stp	x2, x3, [sp, #0x18]
101680968:	stp	x4, x5, [sp, #0x28]
10168096c:	str	x6, [sp, #0x38]
101680970:	mov	x3, x30
101680974:	bl	0x10008fe50
101680978:	ldp	x0, x1, [sp, #0x8]
10168097c:	ldp	x2, x3, [sp, #0x18]
101680980:	ldp	x4, x5, [sp, #0x28]
101680984:	ldr	x6, [sp, #0x38]
101680988:	b	0x101680570
10168098c:	udf	#0x0

# ====== 0x101680990  google3/third_party/jetski/admin_controls/admincontrols.loadSettingsFile ======
101680990:	ldr	x16, [x28, #0x10]
101680994:	cmp	sp, x16
101680998:	b.ls	0x101680af0
10168099c:	str	x30, [sp, #-0x70]!
1016809a0:	stur	x29, [sp, #-0x8]
1016809a4:	sub	x29, sp, #0x8
1016809a8:	stp	x0, x1, [sp, #0x78]
1016809ac:	stp	x2, x3, [sp, #0x88]
1016809b0:	str	x4, [sp, #0x98]
1016809b4:	cbz	x2, 0x1016809d8
1016809b8:	ldr	x6, [x2, #0x38]
1016809bc:	mov	x2, x1
1016809c0:	mov	x1, x0
1016809c4:	mov	x0, x3
1016809c8:	mov	x3, x4
1016809cc:	mov	x4, x5
1016809d0:	blr	x6
1016809d4:	b	0x1016809e4
1016809d8:	mov	x0, x4
1016809dc:	mov	x1, x5
1016809e0:	bl	0x100103410
1016809e4:	cbz	x3, 0x101680a38
1016809e8:	stp	x3, x4, [sp, #0x38]
1016809ec:	adrp	x27, 44006 ; 0x10c266000
1016809f0:	add	x27, x27, #0xb80
1016809f4:	ldp	x2, x5, [x27]
1016809f8:	mov	x0, x3
1016809fc:	mov	x1, x4
101680a00:	mov	x3, x5
101680a04:	bl	0x100099120
101680a08:	tbz	w0, #0x0, 0x101680a24
101680a0c:	mov	x0, xzr
101680a10:	mov	x1, xzr
101680a14:	mov	x2, xzr
101680a18:	ldur	x29, [sp, #-0x8]
101680a1c:	ldr	x30, [sp], #0x70
101680a20:	ret
101680a24:	mov	x0, xzr
101680a28:	ldp	x1, x2, [sp, #0x38]
101680a2c:	ldur	x29, [sp, #-0x8]
101680a30:	ldr	x30, [sp], #0x70
101680a34:	ret
101680a38:	bl	0x10167dee0
101680a3c:	cbz	x1, 0x101680adc
101680a40:	add	x5, sp, #0x48
101680a44:	stp	xzr, xzr, [x5]
101680a48:	stp	xzr, xzr, [x5, #0x10]
101680a4c:	adrp	x27, 43743 ; 0x10c15f000
101680a50:	add	x27, x27, #0xa00
101680a54:	ldp	x6, x7, [x27]
101680a58:	cbz	x6, 0x101680a60
101680a5c:	ldr	x6, [x6, #0x8]
101680a60:	stp	x6, x7, [sp, #0x48]
101680a64:	cbz	x1, 0x101680a6c
101680a68:	ldr	x1, [x1, #0x8]
101680a6c:	stp	x1, x2, [sp, #0x58]
101680a70:	adrp	x0, 7273 ; 0x1032e9000
101680a74:	add	x0, x0, #0xc30
101680a78:	orr	x1, xzr, #0x6
101680a7c:	mov	x2, x5
101680a80:	orr	x3, xzr, #0x2
101680a84:	mov	x4, x3
101680a88:	bl	0x10010f4d0
101680a8c:	cbnz	x0, 0x101680ac4
101680a90:	nop
101680a94:	orr	x0, xzr, #0x10
101680a98:	adrp	x1, 28584 ; 0x108628000
101680a9c:	add	x1, x1, #0xa78
101680aa0:	orr	x2, xzr, #0x1
101680aa4:	bl	0x100021d10
101680aa8:	adrp	x3, 7273 ; 0x1032e9000
101680aac:	add	x3, x3, #0xc30
101680ab0:	orr	x4, xzr, #0x6
101680ab4:	stp	x3, x4, [x0]
101680ab8:	mov	x1, x0
101680abc:	adrp	x0, 30902 ; 0x108f36000
101680ac0:	add	x0, x0, #0xfe8
101680ac4:	mov	x2, x1
101680ac8:	mov	x1, x0
101680acc:	mov	x0, xzr
101680ad0:	ldur	x29, [sp, #-0x8]
101680ad4:	ldr	x30, [sp], #0x70
101680ad8:	ret
101680adc:	mov	x1, xzr
101680ae0:	mov	x2, xzr
101680ae4:	ldur	x29, [sp, #-0x8]
101680ae8:	ldr	x30, [sp], #0x70
101680aec:	ret
101680af0:	stp	x0, x1, [sp, #0x8]
101680af4:	stp	x2, x3, [sp, #0x18]
101680af8:	stp	x4, x5, [sp, #0x28]
101680afc:	mov	x3, x30
101680b00:	bl	0x10008fe50
101680b04:	ldp	x0, x1, [sp, #0x8]
101680b08:	ldp	x2, x3, [sp, #0x18]
101680b0c:	ldp	x4, x5, [sp, #0x28]
101680b10:	b	0x101680990
101680b14:	udf	#0x0
101680b18:	udf	#0x0
101680b1c:	udf	#0x0

# ====== 0x101680b20  google3/third_party/jetski/admin_controls/admincontrols.sanitizeHeaderValue ======
101680b20:	ldr	x16, [x28, #0x10]
101680b24:	cmp	sp, x16
101680b28:	b.ls	0x101680b94
101680b2c:	str	x30, [sp, #-0x20]!
101680b30:	stur	x29, [sp, #-0x8]
101680b34:	sub	x29, sp, #0x8
101680b38:	str	x0, [sp, #0x28]
101680b3c:	bl	0x100132910
101680b40:	mov	x2, xzr
101680b44:	b	0x101680b4c
101680b48:	add	x2, x2, #0x1
101680b4c:	cmp	x1, x2
101680b50:	b.le	0x101680b84
101680b54:	ldrb	w3, [x0, x2]
101680b58:	cmp	w3, #0xd
101680b5c:	b.eq	0x101680b6c
101680b60:	cmp	w3, #0xa
101680b64:	b.eq	0x101680b6c
101680b68:	cbnz	w3, 0x101680b48
101680b6c:	mov	x0, xzr
101680b70:	mov	x1, xzr
101680b74:	mov	x2, xzr
101680b78:	ldur	x29, [sp, #-0x8]
101680b7c:	ldr	x30, [sp], #0x20
101680b80:	ret
101680b84:	orr	x2, xzr, #0x1
101680b88:	ldur	x29, [sp, #-0x8]
101680b8c:	ldr	x30, [sp], #0x20
101680b90:	ret
101680b94:	stp	x0, x1, [sp, #0x8]
101680b98:	mov	x3, x30
101680b9c:	bl	0x10008fe50
101680ba0:	ldp	x0, x1, [sp, #0x8]
101680ba4:	b	0x101680b20
101680ba8:	udf	#0x0
101680bac:	udf	#0x0

# ====== 0x101680bb0  google3/third_party/jetski/admin_controls/admincontrols.NormalizeGatewayBaseURL ======
101680bb0:	ldr	x16, [x28, #0x10]
101680bb4:	cmp	sp, x16
101680bb8:	b.ls	0x101680ccc
101680bbc:	str	x30, [sp, #-0x40]!
101680bc0:	stur	x29, [sp, #-0x8]
101680bc4:	sub	x29, sp, #0x8
101680bc8:	str	x0, [sp, #0x48]
101680bcc:	bl	0x100132910
101680bd0:	adrp	x2, 9688 ; 0x103c58000
101680bd4:	add	x2, x2, #0xf88
101680bd8:	orr	x3, xzr, #0x1
101680bdc:	bl	0x1001324b0
101680be0:	stp	x1, x0, [sp, #0x28]
101680be4:	bl	0x1002ac980
101680be8:	cbnz	x1, 0x101680c04
101680bec:	ldr	x2, [x0, #0x30]
101680bf0:	cbz	x2, 0x101680c04
101680bf4:	ldr	x2, [x0, #0x60]
101680bf8:	cbnz	x2, 0x101680c04
101680bfc:	ldr	x2, [x0, #0x50]
101680c00:	cbz	x2, 0x101680c14
101680c04:	ldp	x1, x0, [sp, #0x28]
101680c08:	ldur	x29, [sp, #-0x8]
101680c0c:	ldr	x30, [sp], #0x40
101680c10:	ret
101680c14:	bl	0x1002adc30
101680c18:	nop
101680c1c:	cmp	x1, #0x7
101680c20:	b.lt	0x101680cbc
101680c24:	sub	x4, x1, #0x7
101680c28:	add	x5, x0, x4
101680c2c:	ldrsw	x4, [x0, x4]
101680c30:	ldursw	x5, [x5, #0x3]
101680c34:	mov	x6, #0x6562
101680c38:	movk	x6, #0x6174, lsl #16
101680c3c:	cmp	w5, w6
101680c40:	cset	x5, eq
101680c44:	mov	x7, #0x762f
101680c48:	movk	x7, #0x6231, lsl #16
101680c4c:	cmp	w4, w7
101680c50:	cset	x4, eq
101680c54:	and	x4, x4, x5
101680c58:	tbz	w4, #0x0, 0x101680cbc
101680c5c:	ldr	x1, [sp, #0x28]
101680c60:	cmp	x1, #0x7
101680c64:	b.lt	0x101680c9c
101680c68:	sub	x4, x1, #0x7
101680c6c:	ldr	x0, [sp, #0x30]
101680c70:	add	x5, x0, x4
101680c74:	ldrsw	x8, [x0, x4]
101680c78:	ldursw	x5, [x5, #0x3]
101680c7c:	cmp	w5, w6
101680c80:	cset	x5, eq
101680c84:	cmp	w8, w7
101680c88:	cset	x6, eq
101680c8c:	and	x5, x6, x5
101680c90:	tbz	w5, #0x0, 0x101680ca0
101680c94:	mov	x1, x4
101680c98:	b	0x101680ca0
101680c9c:	ldr	x0, [sp, #0x30]
101680ca0:	adrp	x2, 9688 ; 0x103c58000
101680ca4:	add	x2, x2, #0xf88
101680ca8:	orr	x3, xzr, #0x1
101680cac:	bl	0x1001324b0
101680cb0:	ldur	x29, [sp, #-0x8]
101680cb4:	ldr	x30, [sp], #0x40
101680cb8:	ret
101680cbc:	ldp	x1, x0, [sp, #0x28]
101680cc0:	ldur	x29, [sp, #-0x8]
101680cc4:	ldr	x30, [sp], #0x40
101680cc8:	ret
101680ccc:	stp	x0, x1, [sp, #0x8]
101680cd0:	mov	x3, x30
101680cd4:	bl	0x10008fe50
101680cd8:	ldp	x0, x1, [sp, #0x8]
101680cdc:	b	0x101680bb0

# ====== 0x101680ce0  google3/third_party/jetski/admin_controls/admincontrols.ParseCustomHeaders ======
101680ce0:	ldr	x16, [x28, #0x10]
101680ce4:	sub	x17, sp, #0x2b0
101680ce8:	cmp	x17, x16
101680cec:	b.ls	0x1016812fc
101680cf0:	sub	x20, sp, #0x330
101680cf4:	stp	x29, x30, [x20, #-0x8]
101680cf8:	mov	sp, x20
101680cfc:	sub	x29, sp, #0x8
101680d00:	str	x1, [sp, #0x340]
101680d04:	str	x0, [sp, #0x338]
101680d08:	bl	0x1000876c0
101680d0c:	str	x0, [sp, #0xd8]
101680d10:	ldr	x0, [sp, #0x338]
101680d14:	ldr	x1, [sp, #0x340]
101680d18:	bl	0x100132910
101680d1c:	cbz	x1, 0x101680e84
101680d20:	ldrsb	x3, [x0]
101680d24:	ubfx	x3, x3, #0, #8
101680d28:	nop
101680d2c:	cmp	w3, #0x7b
101680d30:	b.ne	0x101680de8
101680d34:	sub	x3, x1, #0x1
101680d38:	ldrsb	x3, [x0, x3]
101680d3c:	ubfx	x3, x3, #0, #8
101680d40:	nop
101680d44:	cmp	w3, #0x7d
101680d48:	b.ne	0x101680de8
101680d4c:	str	x1, [sp, #0x58]
101680d50:	str	x0, [sp, #0xb8]
101680d54:	orr	x0, xzr, #0x8
101680d58:	adrp	x1, 27366 ; 0x108166000
101680d5c:	add	x1, x1, #0xad0
101680d60:	orr	x2, xzr, #0x1
101680d64:	bl	0x100021ac0
101680d68:	str	x0, [sp, #0x320]
101680d6c:	mov	x0, xzr
101680d70:	ldr	x1, [sp, #0xb8]
101680d74:	ldr	x2, [sp, #0x58]
101680d78:	bl	0x10006c490
101680d7c:	adrp	x3, 30903 ; 0x108f37000
101680d80:	add	x3, x3, #0xd08
101680d84:	adrp	x4, 43859 ; 0x10c1d3000
101680d88:	add	x4, x4, #0x7e0
101680d8c:	add	x27, sp, #0x310
101680d90:	stp	x3, x4, [x27]
101680d94:	adrp	x3, 26439 ; 0x107dc7000
101680d98:	add	x3, x3, #0x1c0
101680d9c:	ldr	x4, [sp, #0x320]
101680da0:	add	x5, sp, #0x310
101680da4:	orr	x6, xzr, #0x1
101680da8:	mov	x7, x6
101680dac:	bl	0x10021d2d0
101680db0:	cbnz	x0, 0x101680de8
101680db4:	ldr	x3, [sp, #0x320]
101680db8:	ldr	x1, [x3]
101680dbc:	add	x2, sp, #0x2b0
101680dc0:	stp	xzr, xzr, [x2]
101680dc4:	stp	xzr, xzr, [x2, #0x10]
101680dc8:	stp	xzr, xzr, [x2, #0x20]
101680dcc:	stp	xzr, xzr, [x2, #0x30]
101680dd0:	stp	xzr, xzr, [x2, #0x40]
101680dd4:	stp	xzr, xzr, [x2, #0x50]
101680dd8:	adrp	x0, 27366 ; 0x108166000
101680ddc:	add	x0, x0, #0xad0
101680de0:	bl	0x100025010
101680de4:	b	0x1016811dc
101680de8:	nop
101680dec:	orr	x0, xzr, #0x20
101680df0:	adrp	x1, 29310 ; 0x1088fe000
101680df4:	add	x1, x1, #0x70
101680df8:	orr	x2, xzr, #0x1
101680dfc:	bl	0x100022410
101680e00:	ldr	x3, [sp, #0x340]
101680e04:	str	x3, [x0, #0x8]
101680e08:	adrp	x27, 44082 ; 0x10c2b2000
101680e0c:	ldr	w3, [x27, #0x360]
101680e10:	cbnz	w3, 0x101680e1c
101680e14:	ldr	x1, [sp, #0x338]
101680e18:	b	0x101680e28
101680e1c:	bl	0x100091dd0
101680e20:	ldr	x1, [sp, #0x338]
101680e24:	str	x1, [x25]
101680e28:	str	x1, [x0]
101680e2c:	mov	x1, #-0x1
101680e30:	stp	xzr, x1, [x0, #0x10]
101680e34:	nop
101680e38:	add	x1, sp, #0x230
101680e3c:	stp	xzr, xzr, [x1]
101680e40:	stp	xzr, xzr, [x1, #0x10]
101680e44:	stp	xzr, xzr, [x1, #0x20]
101680e48:	stp	xzr, xzr, [x1, #0x30]
101680e4c:	stp	xzr, xzr, [x1, #0x40]
101680e50:	stp	xzr, xzr, [x1, #0x50]
101680e54:	stp	xzr, xzr, [x1, #0x60]
101680e58:	stp	xzr, xzr, [x1, #0x70]
101680e5c:	adrp	x2, 30903 ; 0x108f37000
101680e60:	add	x2, x2, #0xb88
101680e64:	add	x27, sp, #0x230
101680e68:	stp	x2, x0, [x27]
101680e6c:	adrp	x2, 31055 ; 0x108fcf000
101680e70:	add	x2, x2, #0xd40
101680e74:	orr	x3, xzr, #0x10000
101680e78:	add	x27, sp, #0x240
101680e7c:	stp	x2, x3, [x27]
101680e80:	b	0x101680e94
101680e84:	ldr	x0, [sp, #0xd8]
101680e88:	ldp	x29, x30, [sp, #-0x8]
101680e8c:	add	sp, sp, #0x330
101680e90:	ret
101680e94:	add	x0, sp, #0x230
101680e98:	bl	0x1001361f0
101680e9c:	tbz	w0, #0x0, 0x1016811c4
101680ea0:	add	x27, sp, #0x250
101680ea4:	ldp	x1, x2, [x27]
101680ea8:	mov	x0, xzr
101680eac:	bl	0x10006c2e0
101680eb0:	bl	0x100132910
101680eb4:	cbz	x1, 0x101680e94
101680eb8:	ldrsb	x3, [x0]
101680ebc:	ubfx	x3, x3, #0, #8
101680ec0:	nop
101680ec4:	cmp	w3, #0x23
101680ec8:	b.eq	0x101680e94
101680ecc:	str	x1, [sp, #0x60]
101680ed0:	str	x0, [sp, #0xc0]
101680ed4:	nop
101680ed8:	orr	x0, xzr, #0x20
101680edc:	adrp	x1, 29310 ; 0x1088fe000
101680ee0:	add	x1, x1, #0x70
101680ee4:	orr	x2, xzr, #0x1
101680ee8:	bl	0x100022410
101680eec:	ldr	x3, [sp, #0x60]
101680ef0:	str	x3, [x0, #0x8]
101680ef4:	adrp	x27, 44082 ; 0x10c2b2000
101680ef8:	ldr	w4, [x27, #0x360]
101680efc:	cbnz	w4, 0x101680f08
101680f00:	ldr	x1, [sp, #0xc0]
101680f04:	b	0x101680f14
101680f08:	bl	0x100091dd0
101680f0c:	ldr	x1, [sp, #0xc0]
101680f10:	str	x1, [x25]
101680f14:	str	x0, [sp, #0xa8]
101680f18:	str	x1, [x0]
101680f1c:	mov	x1, #-0x1
101680f20:	stp	xzr, x1, [x0, #0x10]
101680f24:	nop
101680f28:	nop
101680f2c:	adrp	x0, 30216 ; 0x108c88000
101680f30:	add	x0, x0, #0x98
101680f34:	bl	0x100021410
101680f38:	str	x0, [sp, #0xa0]
101680f3c:	adrp	x0, 28028 ; 0x1083fc000
101680f40:	add	x0, x0, #0xe48
101680f44:	orr	x1, xzr, #0x1000
101680f48:	mov	x2, x1
101680f4c:	bl	0x10008c5b0
101680f50:	add	x2, sp, #0x1d8
101680f54:	stp	xzr, xzr, [x2]
101680f58:	stp	xzr, xzr, [x2, #0x10]
101680f5c:	stp	xzr, xzr, [x2, #0x20]
101680f60:	stp	xzr, xzr, [x2, #0x30]
101680f64:	stp	xzr, xzr, [x2, #0x40]
101680f68:	str	xzr, [x2, #0x50]
101680f6c:	orr	x1, xzr, #0x1000
101680f70:	stp	x0, x1, [sp, #0x1d8]
101680f74:	adrp	x3, 30903 ; 0x108f37000
101680f78:	add	x3, x3, #0xb88
101680f7c:	stp	x1, x3, [sp, #0x1e8]
101680f80:	ldr	x1, [sp, #0xa8]
101680f84:	str	x1, [sp, #0x1f8]
101680f88:	mov	x1, #-0x1
101680f8c:	add	x27, sp, #0x220
101680f90:	stp	x1, x1, [x27]
101680f94:	adrp	x27, 44082 ; 0x10c2b2000
101680f98:	ldr	w1, [x27, #0x360]
101680f9c:	cbz	w1, 0x101680fb4
101680fa0:	adrp	x0, 30216 ; 0x108c88000
101680fa4:	add	x0, x0, #0x98
101680fa8:	ldr	x1, [sp, #0xa0]
101680fac:	bl	0x100025140
101680fb0:	add	x2, sp, #0x1d8
101680fb4:	ldr	x1, [sp, #0xa0]
101680fb8:	ldp	q16, q17, [x2]
101680fbc:	stp	q16, q17, [x1]
101680fc0:	ldp	q16, q17, [x2, #0x20]
101680fc4:	stp	q16, q17, [x1, #0x20]
101680fc8:	ldr	q16, [x2, #0x40]
101680fcc:	str	q16, [x1, #0x40]
101680fd0:	ldr	x25, [x2, #0x50]
101680fd4:	str	x25, [x1, #0x50]
101680fd8:	add	x0, sp, #0x130
101680fdc:	stp	xzr, xzr, [x0]
101680fe0:	stp	xzr, xzr, [x0, #0x10]
101680fe4:	stp	xzr, xzr, [x0, #0x20]
101680fe8:	stp	xzr, xzr, [x0, #0x30]
101680fec:	stp	xzr, xzr, [x0, #0x40]
101680ff0:	stp	xzr, xzr, [x0, #0x50]
101680ff4:	stp	xzr, xzr, [x0, #0x60]
101680ff8:	stp	xzr, xzr, [x0, #0x70]
101680ffc:	stp	xzr, xzr, [x0, #0x80]
101681000:	stp	xzr, xzr, [x0, #0x90]
101681004:	str	xzr, [x0, #0xa0]
101681008:	mov	x2, #0x2c
10168100c:	str	w2, [sp, #0x130]
101681010:	str	x1, [sp, #0x148]
101681014:	orr	x1, xzr, #0x1
101681018:	strb	w1, [sp, #0x141]
10168101c:	bl	0x1016745a0
101681020:	cbz	x3, 0x10168105c
101681024:	ldr	x2, [sp, #0xc0]
101681028:	ldr	x3, [sp, #0x60]
10168102c:	stp	x2, x3, [sp, #0x108]
101681030:	orr	x2, xzr, #0x1
101681034:	str	x2, [sp, #0x128]
101681038:	add	x3, sp, #0x108
10168103c:	stp	x3, x2, [sp, #0x118]
101681040:	add	x0, sp, #0x118
101681044:	orr	x1, xzr, #0x1
101681048:	b	0x10168105c
10168104c:	ldr	x2, [sp, #0x100]
101681050:	add	x0, x2, #0x18
101681054:	ldr	x2, [sp, #0x98]
101681058:	sub	x1, x2, #0x1
10168105c:	cmp	x1, #0x0
101681060:	b.le	0x101680e94
101681064:	str	x1, [sp, #0x98]
101681068:	str	x0, [sp, #0x100]
10168106c:	ldp	x2, x3, [x0]
101681070:	b	0x101681084
101681074:	ldr	x4, [sp, #0xf8]
101681078:	add	x2, x4, #0x10
10168107c:	ldr	x4, [sp, #0x90]
101681080:	sub	x3, x4, #0x1
101681084:	cmp	x3, #0x0
101681088:	b.le	0x10168104c
10168108c:	str	x3, [sp, #0x90]
101681090:	str	x2, [sp, #0xf8]
101681094:	ldp	x0, x1, [x2]
101681098:	bl	0x100132910
10168109c:	cbz	x1, 0x101681074
1016810a0:	ldrsb	x4, [x0]
1016810a4:	ubfx	x4, x4, #0, #8
1016810a8:	nop
1016810ac:	cmp	w4, #0x23
1016810b0:	b.eq	0x101681074
1016810b4:	adrp	x2, 9688 ; 0x103c59000
1016810b8:	add	x2, x2, #0x4b8
1016810bc:	orr	x3, xzr, #0x1
1016810c0:	bl	0x100012e60
1016810c4:	tbz	w4, #0x0, 0x101681074
1016810c8:	str	x3, [sp, #0x88]
1016810cc:	str	x2, [sp, #0xf0]
1016810d0:	bl	0x100132910
1016810d4:	str	x0, [sp, #0xc8]
1016810d8:	str	x1, [sp, #0x68]
1016810dc:	cbnz	x1, 0x1016810e8
1016810e0:	mov	x2, xzr
1016810e4:	b	0x10168115c
1016810e8:	mov	x2, xzr
1016810ec:	cmp	x1, x2
1016810f0:	b.le	0x101681158
1016810f4:	ldrb	w3, [x0, x2]
1016810f8:	cmp	w3, #0x7f
1016810fc:	b.gt	0x101681108
101681100:	add	x2, x2, #0x1
101681104:	b	0x10168111c
101681108:	bl	0x10007d8c0
10168110c:	mov	x3, x0
101681110:	mov	x2, x1
101681114:	ldr	x0, [sp, #0xc8]
101681118:	ldr	x1, [sp, #0x68]
10168111c:	sub	x4, x3, #0x61
101681120:	cmp	w4, #0x19
101681124:	b.ls	0x1016810ec
101681128:	sub	x4, x3, #0x41
10168112c:	cmp	w4, #0x19
101681130:	b.ls	0x1016810ec
101681134:	sub	x4, x3, #0x30
101681138:	cmp	w4, #0x9
10168113c:	b.ls	0x1016810ec
101681140:	cmp	w3, #0x2d
101681144:	b.eq	0x1016810ec
101681148:	cmp	w3, #0x5f
10168114c:	b.eq	0x1016810ec
101681150:	mov	x2, xzr
101681154:	b	0x10168115c
101681158:	orr	x2, xzr, #0x1
10168115c:	tbz	w2, #0x0, 0x101681074
101681160:	ldr	x0, [sp, #0xf0]
101681164:	ldr	x1, [sp, #0x88]
101681168:	bl	0x101680b20
10168116c:	tbz	w2, #0x0, 0x101681074
101681170:	str	x1, [sp, #0x78]
101681174:	str	x0, [sp, #0xe0]
101681178:	adrp	x0, 27365 ; 0x108166000
10168117c:	add	x0, x0, #0xad0
101681180:	ldr	x1, [sp, #0xd8]
101681184:	ldr	x2, [sp, #0xc8]
101681188:	ldr	x3, [sp, #0x68]
10168118c:	bl	0x10000ad40
101681190:	ldr	x4, [sp, #0x78]
101681194:	str	x4, [x0, #0x8]
101681198:	adrp	x27, 44081 ; 0x10c2b2000
10168119c:	ldr	w4, [x27, #0x360]
1016811a0:	cbnz	w4, 0x1016811ac
1016811a4:	ldr	x3, [sp, #0xe0]
1016811a8:	b	0x1016811bc
1016811ac:	ldr	x2, [x0]
1016811b0:	bl	0x100091de0
1016811b4:	ldr	x3, [sp, #0xe0]
1016811b8:	stp	x3, x2, [x25]
1016811bc:	str	x3, [x0]
1016811c0:	b	0x101681074
1016811c4:	ldr	x0, [sp, #0xd8]
1016811c8:	ldp	x29, x30, [sp, #-0x8]
1016811cc:	add	sp, sp, #0x330
1016811d0:	ret
1016811d4:	add	x0, sp, #0x2b0
1016811d8:	bl	0x100025080
1016811dc:	add	x27, sp, #0x2b0
1016811e0:	ldp	x2, x3, [x27]
1016811e4:	cbz	x2, 0x101681278
1016811e8:	ldp	x3, x4, [x3]
1016811ec:	str	x4, [sp, #0x50]
1016811f0:	str	x3, [sp, #0xb0]
1016811f4:	ldp	x0, x1, [x2]
1016811f8:	bl	0x100132910
1016811fc:	str	x0, [sp, #0xd0]
101681200:	str	x1, [sp, #0x70]
101681204:	cbz	x1, 0x101681210
101681208:	mov	x2, xzr
10168120c:	b	0x101681288
101681210:	mov	x2, xzr
101681214:	tbz	w2, #0x0, 0x1016811d4
101681218:	ldr	x0, [sp, #0xb0]
10168121c:	ldr	x1, [sp, #0x50]
101681220:	bl	0x101680b20
101681224:	tbz	w2, #0x0, 0x1016811d4
101681228:	str	x1, [sp, #0x80]
10168122c:	str	x0, [sp, #0xe8]
101681230:	adrp	x0, 27365 ; 0x108166000
101681234:	add	x0, x0, #0xad0
101681238:	ldp	x2, x1, [sp, #0xd0]
10168123c:	ldr	x3, [sp, #0x70]
101681240:	bl	0x10000ad40
101681244:	ldr	x4, [sp, #0x80]
101681248:	str	x4, [x0, #0x8]
10168124c:	adrp	x27, 44081 ; 0x10c2b2000
101681250:	ldr	w4, [x27, #0x360]
101681254:	cbnz	w4, 0x101681260
101681258:	ldr	x2, [sp, #0xe8]
10168125c:	b	0x101681270
101681260:	ldr	x1, [x0]
101681264:	bl	0x100091de0
101681268:	ldr	x2, [sp, #0xe8]
10168126c:	stp	x2, x1, [x25]
101681270:	str	x2, [x0]
101681274:	b	0x1016811d4
101681278:	ldr	x0, [sp, #0xd8]
10168127c:	ldp	x29, x30, [sp, #-0x8]
101681280:	add	sp, sp, #0x330
101681284:	ret
101681288:	cmp	x1, x2
10168128c:	b.le	0x1016812f4
101681290:	ldrb	w3, [x0, x2]
101681294:	cmp	w3, #0x7f
101681298:	b.gt	0x1016812a4
10168129c:	add	x2, x2, #0x1
1016812a0:	b	0x1016812b8
1016812a4:	bl	0x10007d8c0
1016812a8:	mov	x3, x0
1016812ac:	mov	x2, x1
1016812b0:	ldr	x0, [sp, #0xd0]
1016812b4:	ldr	x1, [sp, #0x70]
1016812b8:	sub	x4, x3, #0x61
1016812bc:	cmp	w4, #0x19
1016812c0:	b.ls	0x101681288
1016812c4:	sub	x4, x3, #0x41
1016812c8:	cmp	w4, #0x19
1016812cc:	b.ls	0x101681288
1016812d0:	sub	x4, x3, #0x30
1016812d4:	cmp	w4, #0x9
1016812d8:	b.ls	0x101681288
1016812dc:	cmp	w3, #0x2d
1016812e0:	b.eq	0x101681288
1016812e4:	cmp	w3, #0x5f
1016812e8:	b.eq	0x101681288
1016812ec:	mov	x2, xzr
1016812f0:	b	0x101681214
1016812f4:	orr	x2, xzr, #0x1
1016812f8:	b	0x101681214
1016812fc:	stp	x0, x1, [sp, #0x8]
101681300:	mov	x3, x30
101681304:	bl	0x10008fe50
101681308:	ldp	x0, x1, [sp, #0x8]
10168130c:	b	0x101680ce0

# ====== 0x101681310  google3/third_party/jetski/admin_controls/admincontrols.LoadGatewayClientCertificate ======
101681310:	ldr	x16, [x28, #0x10]
101681314:	sub	x17, sp, #0x130
101681318:	cmp	x17, x16
10168131c:	b.ls	0x101681648
101681320:	sub	x20, sp, #0x1b0
101681324:	stp	x29, x30, [x20, #-0x8]
101681328:	mov	sp, x20
10168132c:	sub	x29, sp, #0x8
101681330:	str	x0, [sp, #0x1c8]
101681334:	stp	x2, x3, [sp, #0x1d8]
101681338:	add	x2, sp, #0x50
10168133c:	stp	xzr, xzr, [x2]
101681340:	stp	xzr, xzr, [x2, #0x10]
101681344:	stp	xzr, xzr, [x2, #0x20]
101681348:	stp	xzr, xzr, [x2, #0x30]
10168134c:	stp	xzr, xzr, [x2, #0x40]
101681350:	stp	xzr, xzr, [x2, #0x50]
101681354:	stp	xzr, xzr, [x2, #0x60]
101681358:	str	xzr, [x2, #0x70]
10168135c:	bl	0x100132910
101681360:	str	x0, [sp, #0xd8]
101681364:	str	x1, [sp, #0x48]
101681368:	ldp	x0, x1, [sp, #0x1d8]
10168136c:	bl	0x100132910
101681370:	str	x0, [sp, #0xd0]
101681374:	str	x1, [sp, #0x40]
101681378:	ldr	x2, [sp, #0x48]
10168137c:	cbz	x2, 0x101681384
101681380:	cbnz	x1, 0x101681484
101681384:	add	x3, sp, #0x188
101681388:	stp	xzr, xzr, [x3]
10168138c:	stp	xzr, xzr, [x3, #0x10]
101681390:	ldr	x0, [sp, #0xd8]
101681394:	mov	x1, x2
101681398:	bl	0x100086fc0
10168139c:	adrp	x2, 28027 ; 0x1083fc000
1016813a0:	add	x2, x2, #0xdc8
1016813a4:	stp	x2, x0, [sp, #0x188]
1016813a8:	ldr	x0, [sp, #0xd0]
1016813ac:	ldr	x1, [sp, #0x40]
1016813b0:	bl	0x100086fc0
1016813b4:	adrp	x2, 28027 ; 0x1083fc000
1016813b8:	add	x2, x2, #0xdc8
1016813bc:	stp	x2, x0, [sp, #0x198]
1016813c0:	adrp	x0, 7896 ; 0x103559000
1016813c4:	add	x0, x0, #0xdc8
1016813c8:	mov	x1, #0x47
1016813cc:	add	x2, sp, #0x188
1016813d0:	orr	x3, xzr, #0x2
1016813d4:	mov	x4, x3
1016813d8:	bl	0x10010f4d0
1016813dc:	cbnz	x0, 0x101681414
1016813e0:	nop
1016813e4:	orr	x0, xzr, #0x10
1016813e8:	adrp	x1, 28583 ; 0x108628000
1016813ec:	add	x1, x1, #0xa78
1016813f0:	orr	x2, xzr, #0x1
1016813f4:	bl	0x100021d10
1016813f8:	adrp	x3, 7896 ; 0x103559000
1016813fc:	add	x3, x3, #0xdc8
101681400:	mov	x4, #0x47
101681404:	stp	x3, x4, [x0]
101681408:	mov	x1, x0
10168140c:	adrp	x0, 30901 ; 0x108f36000
101681410:	add	x0, x0, #0xfe8
101681414:	add	x15, sp, #0x50
101681418:	stp	xzr, xzr, [x15]
10168141c:	stp	xzr, xzr, [x15, #0x10]
101681420:	stp	xzr, xzr, [x15, #0x20]
101681424:	stp	xzr, xzr, [x15, #0x30]
101681428:	stp	xzr, xzr, [x15, #0x40]
10168142c:	stp	xzr, xzr, [x15, #0x50]
101681430:	stp	xzr, xzr, [x15, #0x60]
101681434:	str	xzr, [x15, #0x70]
101681438:	ldp	x4, x5, [sp, #0x70]
10168143c:	ldr	x15, [sp, #0x50]
101681440:	ldr	x8, [sp, #0x90]
101681444:	ldr	x11, [sp, #0xa8]
101681448:	ldr	x14, [sp, #0xc0]
10168144c:	stp	x0, x1, [sp, #0x1b8]
101681450:	mov	x0, x15
101681454:	mov	x1, xzr
101681458:	mov	x2, xzr
10168145c:	mov	x3, xzr
101681460:	mov	x6, xzr
101681464:	mov	x7, xzr
101681468:	mov	x9, xzr
10168146c:	mov	x10, xzr
101681470:	mov	x12, xzr
101681474:	mov	x13, xzr
101681478:	ldp	x29, x30, [sp, #-0x8]
10168147c:	add	sp, sp, #0x1b0
101681480:	ret
101681484:	mov	x3, x1
101681488:	mov	x1, x2
10168148c:	mov	x2, x0
101681490:	ldr	x0, [sp, #0xd8]
101681494:	bl	0x100324750
101681498:	ldp	x15, x16, [sp, #0x8]
10168149c:	stp	x0, x1, [sp, #0xe0]
1016814a0:	stp	x2, x3, [sp, #0xf0]
1016814a4:	stp	x4, x5, [sp, #0x100]
1016814a8:	stp	x6, x7, [sp, #0x110]
1016814ac:	stp	x8, x9, [sp, #0x120]
1016814b0:	stp	x10, x11, [sp, #0x130]
1016814b4:	stp	x12, x13, [sp, #0x140]
1016814b8:	str	x14, [sp, #0x150]
1016814bc:	cbz	x15, 0x1016815e8
1016814c0:	str	x16, [sp, #0xc8]
1016814c4:	str	x15, [sp, #0x38]
1016814c8:	add	x2, sp, #0x158
1016814cc:	stp	xzr, xzr, [x2]
1016814d0:	stp	xzr, xzr, [x2, #0x10]
1016814d4:	stp	xzr, xzr, [x2, #0x20]
1016814d8:	ldr	x0, [sp, #0xd8]
1016814dc:	ldr	x1, [sp, #0x48]
1016814e0:	bl	0x100086fc0
1016814e4:	adrp	x2, 28027 ; 0x1083fc000
1016814e8:	add	x2, x2, #0xdc8
1016814ec:	stp	x2, x0, [sp, #0x158]
1016814f0:	ldr	x0, [sp, #0xd0]
1016814f4:	ldr	x1, [sp, #0x40]
1016814f8:	bl	0x100086fc0
1016814fc:	adrp	x2, 28027 ; 0x1083fc000
101681500:	add	x2, x2, #0xdc8
101681504:	stp	x2, x0, [sp, #0x168]
101681508:	ldr	x0, [sp, #0x38]
10168150c:	cbz	x0, 0x101681518
101681510:	ldr	x15, [x0, #0x8]
101681514:	b	0x10168151c
101681518:	mov	x15, x0
10168151c:	ldr	x5, [sp, #0xc8]
101681520:	stp	x15, x5, [sp, #0x178]
101681524:	adrp	x0, 7864 ; 0x103539000
101681528:	add	x0, x0, #0xcc7
10168152c:	orr	x1, xzr, #0x3c
101681530:	add	x2, sp, #0x158
101681534:	orr	x3, xzr, #0x3
101681538:	mov	x4, x3
10168153c:	bl	0x10010f4d0
101681540:	cbnz	x0, 0x101681578
101681544:	nop
101681548:	orr	x0, xzr, #0x10
10168154c:	adrp	x1, 28583 ; 0x108628000
101681550:	add	x1, x1, #0xa78
101681554:	orr	x2, xzr, #0x1
101681558:	bl	0x100021d10
10168155c:	adrp	x3, 7864 ; 0x103539000
101681560:	add	x3, x3, #0xcc7
101681564:	orr	x4, xzr, #0x3c
101681568:	stp	x3, x4, [x0]
10168156c:	mov	x1, x0
101681570:	adrp	x0, 30901 ; 0x108f36000
101681574:	add	x0, x0, #0xfe8
101681578:	add	x15, sp, #0x50
10168157c:	stp	xzr, xzr, [x15]
101681580:	stp	xzr, xzr, [x15, #0x10]
101681584:	stp	xzr, xzr, [x15, #0x20]
101681588:	stp	xzr, xzr, [x15, #0x30]
10168158c:	stp	xzr, xzr, [x15, #0x40]
101681590:	stp	xzr, xzr, [x15, #0x50]
101681594:	stp	xzr, xzr, [x15, #0x60]
101681598:	str	xzr, [x15, #0x70]
10168159c:	ldp	x4, x5, [sp, #0x70]
1016815a0:	ldr	x15, [sp, #0x50]
1016815a4:	ldr	x8, [sp, #0x90]
1016815a8:	ldr	x11, [sp, #0xa8]
1016815ac:	ldr	x14, [sp, #0xc0]
1016815b0:	stp	x0, x1, [sp, #0x1b8]
1016815b4:	mov	x0, x15
1016815b8:	mov	x1, xzr
1016815bc:	mov	x2, xzr
1016815c0:	mov	x3, xzr
1016815c4:	mov	x6, xzr
1016815c8:	mov	x7, xzr
1016815cc:	mov	x9, xzr
1016815d0:	mov	x10, xzr
1016815d4:	mov	x12, xzr
1016815d8:	mov	x13, xzr
1016815dc:	ldp	x29, x30, [sp, #-0x8]
1016815e0:	add	sp, sp, #0x1b0
1016815e4:	ret
1016815e8:	ldp	x0, x1, [sp, #0xe0]
1016815ec:	ldp	x2, x3, [sp, #0xf0]
1016815f0:	ldp	x4, x5, [sp, #0x100]
1016815f4:	ldp	x6, x7, [sp, #0x110]
1016815f8:	ldp	x8, x9, [sp, #0x120]
1016815fc:	ldp	x10, x11, [sp, #0x130]
101681600:	ldp	x12, x13, [sp, #0x140]
101681604:	ldr	x14, [sp, #0x150]
101681608:	add	x15, sp, #0x50
10168160c:	add	x16, sp, #0xe0
101681610:	ldp	q16, q17, [x16]
101681614:	stp	q16, q17, [x15]
101681618:	ldp	q16, q17, [x16, #0x20]
10168161c:	stp	q16, q17, [x15, #0x20]
101681620:	ldp	q16, q17, [x16, #0x40]
101681624:	stp	q16, q17, [x15, #0x40]
101681628:	ldr	q16, [x16, #0x60]
10168162c:	str	q16, [x15, #0x60]
101681630:	ldr	x25, [x16, #0x70]
101681634:	str	x25, [x15, #0x70]
101681638:	stp	xzr, xzr, [sp, #0x1b8]
10168163c:	ldp	x29, x30, [sp, #-0x8]
101681640:	add	sp, sp, #0x1b0
101681644:	ret
101681648:	stp	x0, x1, [sp, #0x18]
10168164c:	stp	x2, x3, [sp, #0x28]
101681650:	mov	x3, x30
101681654:	bl	0x10008fe50
101681658:	ldp	x0, x1, [sp, #0x18]
10168165c:	ldp	x2, x3, [sp, #0x28]
101681660:	b	0x101681310
101681664:	udf	#0x0
101681668:	udf	#0x0
10168166c:	udf	#0x0

# ====== 0x101681670  google3/third_party/jetski/admin_controls/admincontrols.NormalizeCustomHeaders ======
101681670:	ldr	x16, [x28, #0x10]
101681674:	sub	x17, sp, #0x1a0
101681678:	cmp	x17, x16
10168167c:	b.ls	0x101681aa4
101681680:	sub	x20, sp, #0x220
101681684:	stp	x29, x30, [x20, #-0x8]
101681688:	mov	sp, x20
10168168c:	sub	x29, sp, #0x8
101681690:	str	x1, [sp, #0x230]
101681694:	cbz	x0, 0x101681750
101681698:	str	x0, [sp, #0x228]
10168169c:	str	x2, [sp, #0x238]
1016816a0:	str	x1, [sp, #0x230]
1016816a4:	ldr	x1, [x0]
1016816a8:	adrp	x0, 27365 ; 0x108166000
1016816ac:	add	x0, x0, #0xad0
1016816b0:	mov	x2, xzr
1016816b4:	bl	0x100087710
1016816b8:	str	x0, [sp, #0x90]
1016816bc:	ldr	x3, [sp, #0x228]
1016816c0:	ldr	x1, [x3]
1016816c4:	add	x2, sp, #0x1e8
1016816c8:	stp	xzr, xzr, [x2]
1016816cc:	stp	xzr, xzr, [x2, #0x10]
1016816d0:	stp	xzr, xzr, [x2, #0x20]
1016816d4:	cmp	x1, #0x8
1016816d8:	b.gt	0x101681710
1016816dc:	add	x4, sp, #0xe0
1016816e0:	orr	x5, xzr, #0x4
1016816e4:	stp	xzr, xzr, [x4], #0x10
1016816e8:	stp	xzr, xzr, [x4], #0x10
1016816ec:	stp	xzr, xzr, [x4], #0x10
1016816f0:	stp	xzr, xzr, [x4], #0x10
1016816f4:	sub	x5, x5, #0x1
1016816f8:	cbnz	x5, 0x1016816e4
1016816fc:	str	xzr, [x4]
101681700:	mov	x4, #-0x7f7f7f7f7f7f7f80
101681704:	str	x4, [sp, #0xe0]
101681708:	add	x4, sp, #0xe0
10168170c:	str	x4, [sp, #0x1f8]
101681710:	adrp	x0, 27365 ; 0x108166000
101681714:	add	x0, x0, #0xad0
101681718:	bl	0x100087710
10168171c:	str	x0, [sp, #0x88]
101681720:	adrp	x3, -4921 ; 0x100348000
101681724:	add	x3, x3, #0xbb0
101681728:	ldr	x4, [sp, #0x228]
10168172c:	stp	x3, x4, [sp, #0xc8]
101681730:	adrp	x3, 24671 ; 0x1076e0000
101681734:	add	x3, x3, #0xae0
101681738:	str	x3, [sp, #0xd8]
10168173c:	adrp	x0, 24659 ; 0x1076d4000
101681740:	add	x0, x0, #0x360
101681744:	add	x1, sp, #0xc8
101681748:	bl	0x100348d60
10168174c:	b	0x101681770
101681750:	mov	x0, xzr
101681754:	ldp	x29, x30, [sp, #-0x8]
101681758:	add	sp, sp, #0x220
10168175c:	ret
101681760:	ldr	x2, [sp, #0xc0]
101681764:	add	x0, x2, #0x10
101681768:	ldr	x2, [sp, #0x78]
10168176c:	sub	x1, x2, #0x1
101681770:	cmp	x1, #0x0
101681774:	b.le	0x101681a94
101681778:	str	x1, [sp, #0x78]
10168177c:	str	x0, [sp, #0xc0]
101681780:	ldp	x0, x1, [x0]
101681784:	str	x0, [sp, #0x98]
101681788:	str	x1, [sp, #0x60]
10168178c:	bl	0x100132910
101681790:	bl	0x1003384a0
101681794:	cbz	x1, 0x101681760
101681798:	str	x1, [sp, #0x68]
10168179c:	str	x0, [sp, #0xa0]
1016817a0:	adrp	x27, 43998 ; 0x10c25f000
1016817a4:	ldr	x4, [x27, #0x808]
1016817a8:	mov	x2, x0
1016817ac:	mov	x3, x1
1016817b0:	adrp	x0, 27358 ; 0x10815f000
1016817b4:	add	x0, x0, #0x458
1016817b8:	mov	x1, x4
1016817bc:	bl	0x10000a840
1016817c0:	ldrb	w4, [x0]
1016817c4:	tbz	w4, #0x0, 0x101681888
1016817c8:	orr	x0, xzr, #0x20
1016817cc:	adrp	x1, 26922 ; 0x107fab000
1016817d0:	add	x1, x1, #0xb88
1016817d4:	orr	x2, xzr, #0x1
1016817d8:	bl	0x100022410
1016817dc:	str	x0, [sp, #0xb8]
1016817e0:	ldr	x0, [sp, #0x98]
1016817e4:	ldr	x1, [sp, #0x60]
1016817e8:	bl	0x100086fc0
1016817ec:	adrp	x3, 28027 ; 0x1083fc000
1016817f0:	add	x3, x3, #0xdc8
1016817f4:	ldr	x4, [sp, #0xb8]
1016817f8:	str	x3, [x4]
1016817fc:	adrp	x27, 44081 ; 0x10c2b2000
101681800:	ldr	w3, [x27, #0x360]
101681804:	cbz	w3, 0x101681814
101681808:	ldr	x2, [x4, #0x8]
10168180c:	bl	0x100091de0
101681810:	stp	x0, x2, [x25]
101681814:	str	x0, [x4, #0x8]
101681818:	ldr	x0, [sp, #0x230]
10168181c:	ldr	x1, [sp, #0x238]
101681820:	bl	0x100086fc0
101681824:	adrp	x2, 28027 ; 0x1083fc000
101681828:	add	x2, x2, #0xdc8
10168182c:	ldr	x8, [sp, #0xb8]
101681830:	str	x2, [x8, #0x10]
101681834:	adrp	x27, 44081 ; 0x10c2b2000
101681838:	ldr	w2, [x27, #0x360]
10168183c:	cbz	w2, 0x10168184c
101681840:	ldr	x11, [x8, #0x18]
101681844:	bl	0x100091de0
101681848:	stp	x0, x11, [x25]
10168184c:	str	x0, [x8, #0x18]
101681850:	nop
101681854:	mov	x0, xzr
101681858:	mov	x1, xzr
10168185c:	orr	x2, xzr, #0x2
101681860:	orr	x3, xzr, #0x1
101681864:	mov	x4, xzr
101681868:	mov	x5, xzr
10168186c:	adrp	x6, 7861 ; 0x103536000
101681870:	add	x6, x6, #0x782
101681874:	mov	x7, #0x3b
101681878:	mov	x9, x2
10168187c:	mov	x10, x2
101681880:	bl	0x10025ade0
101681884:	b	0x101681760
101681888:	adrp	x0, 27365 ; 0x108166000
10168188c:	add	x0, x0, #0xad0
101681890:	ldr	x1, [sp, #0x88]
101681894:	ldr	x2, [sp, #0xa0]
101681898:	ldr	x3, [sp, #0x68]
10168189c:	bl	0x10000aaa0
1016818a0:	ldp	x4, x5, [x0]
1016818a4:	tbz	w1, #0x0, 0x1016819dc
1016818a8:	str	x5, [sp, #0x58]
1016818ac:	str	x4, [sp, #0x80]
1016818b0:	orr	x0, xzr, #0x40
1016818b4:	adrp	x1, 28107 ; 0x10844c000
1016818b8:	add	x1, x1, #0x560
1016818bc:	orr	x2, xzr, #0x1
1016818c0:	bl	0x100022b20
1016818c4:	str	x0, [sp, #0xb0]
1016818c8:	ldr	x0, [sp, #0x80]
1016818cc:	ldr	x1, [sp, #0x58]
1016818d0:	bl	0x100086fc0
1016818d4:	adrp	x3, 28027 ; 0x1083fc000
1016818d8:	add	x3, x3, #0xdc8
1016818dc:	ldr	x4, [sp, #0xb0]
1016818e0:	str	x3, [x4]
1016818e4:	adrp	x27, 44081 ; 0x10c2b2000
1016818e8:	ldr	w3, [x27, #0x360]
1016818ec:	cbz	w3, 0x1016818fc
1016818f0:	ldr	x2, [x4, #0x8]
1016818f4:	bl	0x100091de0
1016818f8:	stp	x0, x2, [x25]
1016818fc:	str	x0, [x4, #0x8]
101681900:	ldr	x0, [sp, #0x98]
101681904:	ldr	x1, [sp, #0x60]
101681908:	bl	0x100086fc0
10168190c:	adrp	x2, 28027 ; 0x1083fc000
101681910:	add	x2, x2, #0xdc8
101681914:	ldr	x3, [sp, #0xb0]
101681918:	str	x2, [x3, #0x10]
10168191c:	adrp	x27, 44081 ; 0x10c2b2000
101681920:	ldr	w2, [x27, #0x360]
101681924:	cbz	w2, 0x101681934
101681928:	ldr	x2, [x3, #0x18]
10168192c:	bl	0x100091de0
101681930:	stp	x0, x2, [x25]
101681934:	str	x0, [x3, #0x18]
101681938:	ldr	x0, [sp, #0x230]
10168193c:	ldr	x1, [sp, #0x238]
101681940:	bl	0x100086fc0
101681944:	adrp	x2, 28027 ; 0x1083fc000
101681948:	add	x2, x2, #0xdc8
10168194c:	ldr	x3, [sp, #0xb0]
101681950:	str	x2, [x3, #0x20]
101681954:	adrp	x27, 44081 ; 0x10c2b2000
101681958:	ldr	w2, [x27, #0x360]
10168195c:	cbz	w2, 0x10168196c
101681960:	ldr	x2, [x3, #0x28]
101681964:	bl	0x100091de0
101681968:	stp	x0, x2, [x25]
10168196c:	str	x0, [x3, #0x28]
101681970:	ldr	x0, [sp, #0x98]
101681974:	ldr	x1, [sp, #0x60]
101681978:	bl	0x100086fc0
10168197c:	adrp	x2, 28027 ; 0x1083fc000
101681980:	add	x2, x2, #0xdc8
101681984:	ldr	x8, [sp, #0xb0]
101681988:	str	x2, [x8, #0x30]
10168198c:	adrp	x27, 44081 ; 0x10c2b2000
101681990:	ldr	w2, [x27, #0x360]
101681994:	cbz	w2, 0x1016819a4
101681998:	ldr	x11, [x8, #0x38]
10168199c:	bl	0x100091de0
1016819a0:	stp	x0, x11, [x25]
1016819a4:	str	x0, [x8, #0x38]
1016819a8:	nop
1016819ac:	mov	x0, xzr
1016819b0:	mov	x1, xzr
1016819b4:	orr	x2, xzr, #0x2
1016819b8:	orr	x3, xzr, #0x1
1016819bc:	mov	x4, xzr
1016819c0:	mov	x5, xzr
1016819c4:	adrp	x6, 7912 ; 0x103569000
1016819c8:	add	x6, x6, #0x4af
1016819cc:	mov	x7, #0x4f
1016819d0:	orr	x9, xzr, #0x4
1016819d4:	mov	x10, x9
1016819d8:	bl	0x10025ade0
1016819dc:	adrp	x0, 27365 ; 0x108166000
1016819e0:	add	x0, x0, #0xad0
1016819e4:	ldr	x1, [sp, #0x228]
1016819e8:	ldr	x2, [sp, #0x98]
1016819ec:	ldr	x3, [sp, #0x60]
1016819f0:	bl	0x10000a840
1016819f4:	ldp	x4, x5, [x0]
1016819f8:	str	x5, [sp, #0x70]
1016819fc:	str	x4, [sp, #0xa8]
101681a00:	adrp	x0, 27365 ; 0x108166000
101681a04:	add	x0, x0, #0xad0
101681a08:	ldr	x1, [sp, #0x90]
101681a0c:	ldr	x2, [sp, #0xa0]
101681a10:	ldr	x3, [sp, #0x68]
101681a14:	bl	0x10000ad40
101681a18:	ldr	x4, [sp, #0x70]
101681a1c:	str	x4, [x0, #0x8]
101681a20:	adrp	x27, 44081 ; 0x10c2b2000
101681a24:	ldr	w4, [x27, #0x360]
101681a28:	cbnz	w4, 0x101681a34
101681a2c:	ldr	x5, [sp, #0xa8]
101681a30:	b	0x101681a44
101681a34:	ldr	x4, [x0]
101681a38:	bl	0x100091de0
101681a3c:	ldr	x5, [sp, #0xa8]
101681a40:	stp	x5, x4, [x25]
101681a44:	str	x5, [x0]
101681a48:	adrp	x0, 27365 ; 0x108166000
101681a4c:	add	x0, x0, #0xad0
101681a50:	ldr	x1, [sp, #0x88]
101681a54:	ldr	x2, [sp, #0xa0]
101681a58:	ldr	x3, [sp, #0x68]
101681a5c:	bl	0x10000ad40
101681a60:	ldr	x4, [sp, #0x60]
101681a64:	str	x4, [x0, #0x8]
101681a68:	adrp	x27, 44081 ; 0x10c2b2000
101681a6c:	ldr	w4, [x27, #0x360]
101681a70:	cbnz	w4, 0x101681a7c
101681a74:	ldr	x3, [sp, #0x98]
101681a78:	b	0x101681a8c
101681a7c:	ldr	x2, [x0]
101681a80:	bl	0x100091de0
101681a84:	ldr	x3, [sp, #0x98]
101681a88:	stp	x3, x2, [x25]
101681a8c:	str	x3, [x0]
101681a90:	b	0x101681760
101681a94:	ldr	x0, [sp, #0x90]
101681a98:	ldp	x29, x30, [sp, #-0x8]
101681a9c:	add	sp, sp, #0x220
101681aa0:	ret
101681aa4:	stp	x0, x1, [sp, #0x8]
101681aa8:	str	x2, [sp, #0x18]
101681aac:	mov	x3, x30
101681ab0:	bl	0x10008fe50
101681ab4:	ldp	x0, x1, [sp, #0x8]
101681ab8:	ldr	x2, [sp, #0x18]
101681abc:	b	0x101681670

# ====== 0x101681ac0  google3/third_party/jetski/admin_controls/admincontrols.CanonicalGatewayHeaders ======
101681ac0:	ldr	x16, [x28, #0x10]
101681ac4:	sub	x17, sp, #0x50
101681ac8:	cmp	x17, x16
101681acc:	b.ls	0x101681c98
101681ad0:	str	x30, [sp, #-0xd0]!
101681ad4:	stur	x29, [sp, #-0x8]
101681ad8:	sub	x29, sp, #0x8
101681adc:	stp	x3, x4, [sp, #0xf0]
101681ae0:	stp	x0, x1, [sp, #0xd8]
101681ae4:	mov	x0, x2
101681ae8:	mov	x1, x3
101681aec:	mov	x2, x4
101681af0:	bl	0x101681670
101681af4:	ldr	x1, [sp, #0xe0]
101681af8:	cbz	x1, 0x101681c68
101681afc:	str	x0, [sp, #0xb0]
101681b00:	mov	x1, x0
101681b04:	adrp	x2, 7432 ; 0x103389000
101681b08:	add	x2, x2, #0x54e
101681b0c:	mov	x3, #0xd
101681b10:	adrp	x0, 27365 ; 0x108166000
101681b14:	add	x0, x0, #0xad0
101681b18:	bl	0x10000aaa0
101681b1c:	ldp	x4, x5, [x0]
101681b20:	tbnz	w1, #0x0, 0x101681ba8
101681b24:	ldr	x0, [sp, #0xb0]
101681b28:	cbnz	x0, 0x101681b30
101681b2c:	bl	0x1000876c0
101681b30:	str	x0, [sp, #0xb0]
101681b34:	mov	x0, xzr
101681b38:	adrp	x1, 7289 ; 0x1032fa000
101681b3c:	add	x1, x1, #0x7d6
101681b40:	orr	x2, xzr, #0x7
101681b44:	ldp	x3, x4, [sp, #0xd8]
101681b48:	bl	0x10006bdb0
101681b4c:	str	x1, [sp, #0x98]
101681b50:	str	x0, [sp, #0xa8]
101681b54:	adrp	x0, 27365 ; 0x108166000
101681b58:	add	x0, x0, #0xad0
101681b5c:	ldr	x1, [sp, #0xb0]
101681b60:	adrp	x2, 7432 ; 0x103389000
101681b64:	add	x2, x2, #0x54e
101681b68:	mov	x3, #0xd
101681b6c:	bl	0x10000ad40
101681b70:	ldr	x5, [sp, #0x98]
101681b74:	str	x5, [x0, #0x8]
101681b78:	adrp	x27, 44081 ; 0x10c2b2000
101681b7c:	ldr	w5, [x27, #0x360]
101681b80:	cbnz	w5, 0x101681b8c
101681b84:	ldr	x2, [sp, #0xa8]
101681b88:	b	0x101681b9c
101681b8c:	ldr	x1, [x0]
101681b90:	bl	0x100091de0
101681b94:	ldr	x2, [sp, #0xa8]
101681b98:	stp	x2, x1, [x25]
101681b9c:	str	x2, [x0]
101681ba0:	ldr	x0, [sp, #0xb0]
101681ba4:	b	0x101681c68
101681ba8:	str	x5, [sp, #0xa0]
101681bac:	str	x4, [sp, #0xb8]
101681bb0:	add	x0, sp, #0x58
101681bb4:	adrp	x1, 7289 ; 0x1032fa000
101681bb8:	add	x1, x1, #0x7d6
101681bbc:	orr	x2, xzr, #0x7
101681bc0:	ldp	x3, x4, [sp, #0xd8]
101681bc4:	bl	0x10006bdb0
101681bc8:	ldr	x2, [sp, #0xa0]
101681bcc:	cmp	x1, x2
101681bd0:	b.ne	0x101681be4
101681bd4:	mov	x1, x0
101681bd8:	ldr	x0, [sp, #0xb8]
101681bdc:	bl	0x10000c320
101681be0:	tbnz	w0, #0x0, 0x101681c64
101681be4:	orr	x0, xzr, #0x10
101681be8:	adrp	x1, 28105 ; 0x10844a000
101681bec:	add	x1, x1, #0xaf0
101681bf0:	orr	x2, xzr, #0x1
101681bf4:	bl	0x100021d10
101681bf8:	str	x0, [sp, #0xc0]
101681bfc:	ldp	x0, x1, [sp, #0xf0]
101681c00:	bl	0x100086fc0
101681c04:	adrp	x3, 28027 ; 0x1083fc000
101681c08:	add	x3, x3, #0xdc8
101681c0c:	ldr	x8, [sp, #0xc0]
101681c10:	str	x3, [x8]
101681c14:	adrp	x27, 44081 ; 0x10c2b2000
101681c18:	ldr	w3, [x27, #0x360]
101681c1c:	cbz	w3, 0x101681c2c
101681c20:	ldr	x11, [x8, #0x8]
101681c24:	bl	0x100091de0
101681c28:	stp	x0, x11, [x25]
101681c2c:	str	x0, [x8, #0x8]
101681c30:	nop
101681c34:	mov	x0, xzr
101681c38:	mov	x1, xzr
101681c3c:	orr	x2, xzr, #0x2
101681c40:	mov	x3, xzr
101681c44:	mov	x4, xzr
101681c48:	mov	x5, xzr
101681c4c:	adrp	x6, 7942 ; 0x103587000
101681c50:	add	x6, x6, #0x2b4
101681c54:	mov	x7, #0x74
101681c58:	orr	x9, xzr, #0x1
101681c5c:	mov	x10, x9
101681c60:	bl	0x10025ade0
101681c64:	ldr	x0, [sp, #0xb0]
101681c68:	cbz	x0, 0x101681c74
101681c6c:	ldr	x1, [x0]
101681c70:	b	0x101681c78
101681c74:	mov	x1, xzr
101681c78:	cbnz	x1, 0x101681c8c
101681c7c:	mov	x0, xzr
101681c80:	ldur	x29, [sp, #-0x8]
101681c84:	ldr	x30, [sp], #0xd0
101681c88:	ret
101681c8c:	ldur	x29, [sp, #-0x8]
101681c90:	ldr	x30, [sp], #0xd0
101681c94:	ret
101681c98:	stp	x0, x1, [sp, #0x8]
101681c9c:	stp	x2, x3, [sp, #0x18]
101681ca0:	str	x4, [sp, #0x28]
101681ca4:	mov	x3, x30
101681ca8:	bl	0x10008fe50
101681cac:	ldp	x0, x1, [sp, #0x8]
101681cb0:	ldp	x2, x3, [sp, #0x18]
101681cb4:	ldr	x4, [sp, #0x28]
101681cb8:	b	0x101681ac0
101681cbc:	udf	#0x0

# ====== 0x101681cc0  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).overrideSandboxModeEnabled ======
101681cc0:	ldr	x16, [x28, #0x10]
101681cc4:	cmp	sp, x16
101681cc8:	b.ls	0x101681ecc
101681ccc:	str	x30, [sp, #-0x80]!
101681cd0:	stur	x29, [sp, #-0x8]
101681cd4:	sub	x29, sp, #0x8
101681cd8:	stp	x1, x2, [sp, #0x90]
101681cdc:	cbz	x4, 0x101681ce8
101681ce0:	ldr	x4, [x4, #0x8]
101681ce4:	b	0x101681cec
101681ce8:	mov	x4, xzr
101681cec:	cbz	x4, 0x101681eb8
101681cf0:	ldrb	w4, [x4, #0x8]
101681cf4:	tbz	w4, #0x0, 0x101681eb8
101681cf8:	str	x3, [sp, #0xa0]
101681cfc:	stp	x1, x2, [sp, #0x90]
101681d00:	ldr	x4, [x3, #0x8]
101681d04:	cbnz	x4, 0x101681d40
101681d08:	adrp	x0, 30832 ; 0x108ef1000
101681d0c:	add	x0, x0, #0xc08
101681d10:	bl	0x100021410
101681d14:	adrp	x27, 44081 ; 0x10c2b2000
101681d18:	ldr	w1, [x27, #0x360]
101681d1c:	cbnz	w1, 0x101681d28
101681d20:	ldr	x1, [sp, #0xa0]
101681d24:	b	0x101681d38
101681d28:	ldr	x1, [sp, #0xa0]
101681d2c:	ldr	x2, [x1, #0x8]
101681d30:	bl	0x100091de0
101681d34:	stp	x0, x2, [x25]
101681d38:	str	x0, [x1, #0x8]
101681d3c:	ldr	x3, [sp, #0xa0]
101681d40:	ldr	x4, [x3, #0x8]
101681d44:	ldr	x4, [x4, #0x30]
101681d48:	cbnz	x4, 0x101681d84
101681d4c:	adrp	x0, 30877 ; 0x108f1e000
101681d50:	add	x0, x0, #0x6a0
101681d54:	bl	0x100021410
101681d58:	ldr	x1, [sp, #0xa0]
101681d5c:	ldr	x2, [x1, #0x8]
101681d60:	ldrsb	x27, [x2]
101681d64:	adrp	x27, 44081 ; 0x10c2b2000
101681d68:	ldr	w3, [x27, #0x360]
101681d6c:	cbz	w3, 0x101681d7c
101681d70:	ldr	x3, [x2, #0x30]
101681d74:	bl	0x100091de0
101681d78:	stp	x0, x3, [x25]
101681d7c:	str	x0, [x2, #0x30]
101681d80:	ldr	x3, [sp, #0xa0]
101681d84:	ldr	x4, [x3, #0x8]
101681d88:	ldr	x4, [x4, #0x30]
101681d8c:	ldr	x4, [x4, #0x28]
101681d90:	cbnz	x4, 0x101681dcc
101681d94:	adrp	x0, 30802 ; 0x108ed3000
101681d98:	add	x0, x0, #0x4e8
101681d9c:	bl	0x100021410
101681da0:	ldr	x1, [sp, #0xa0]
101681da4:	ldr	x2, [x1, #0x8]
101681da8:	ldr	x2, [x2, #0x30]
101681dac:	ldrsb	x27, [x2]
101681db0:	adrp	x27, 44081 ; 0x10c2b2000
101681db4:	ldr	w3, [x27, #0x360]
101681db8:	cbz	w3, 0x101681dc8
101681dbc:	ldr	x3, [x2, #0x28]
101681dc0:	bl	0x100091de0
101681dc4:	stp	x0, x3, [x25]
101681dc8:	str	x0, [x2, #0x28]
101681dcc:	adrp	x27, 43738 ; 0x10c15b000
101681dd0:	ldr	x26, [x27, #0xc08]
101681dd4:	ldr	x0, [x26]
101681dd8:	blr	x0
101681ddc:	strb	w0, [sp, #0x5f]
101681de0:	tbnz	w0, #0x0, 0x101681e60
101681de4:	stp	x2, x1, [sp, #0x60]
101681de8:	orr	x0, xzr, #0x10
101681dec:	adrp	x1, 28105 ; 0x10844a000
101681df0:	add	x1, x1, #0xaf0
101681df4:	orr	x2, xzr, #0x1
101681df8:	bl	0x100021d10
101681dfc:	str	x0, [sp, #0x70]
101681e00:	ldp	x1, x0, [sp, #0x60]
101681e04:	bl	0x100086fc0
101681e08:	adrp	x3, 28027 ; 0x1083fc000
101681e0c:	add	x3, x3, #0xdc8
101681e10:	ldr	x8, [sp, #0x70]
101681e14:	str	x3, [x8]
101681e18:	adrp	x27, 44081 ; 0x10c2b2000
101681e1c:	ldr	w3, [x27, #0x360]
101681e20:	cbz	w3, 0x101681e30
101681e24:	ldr	x11, [x8, #0x8]
101681e28:	bl	0x100091de0
101681e2c:	stp	x0, x11, [x25]
101681e30:	str	x0, [x8, #0x8]
101681e34:	ldp	x0, x1, [sp, #0x90]
101681e38:	orr	x2, xzr, #0x1
101681e3c:	orr	x3, xzr, #0x1
101681e40:	mov	x4, xzr
101681e44:	mov	x5, xzr
101681e48:	adrp	x6, 7950 ; 0x10358f000
101681e4c:	add	x6, x6, #0x5d1
101681e50:	mov	x7, #0x83
101681e54:	mov	x9, x2
101681e58:	mov	x10, x2
101681e5c:	bl	0x10025ade0
101681e60:	adrp	x0, 28028 ; 0x1083fd000
101681e64:	add	x0, x0, #0x1c8
101681e68:	bl	0x100021410
101681e6c:	ldrb	w1, [sp, #0x5f]
101681e70:	strb	w1, [x0]
101681e74:	ldr	x1, [sp, #0xa0]
101681e78:	ldr	x1, [x1, #0x8]
101681e7c:	ldr	x1, [x1, #0x30]
101681e80:	ldr	x1, [x1, #0x28]
101681e84:	ldrsb	x27, [x1]
101681e88:	adrp	x27, 44081 ; 0x10c2b2000
101681e8c:	ldr	w2, [x27, #0x360]
101681e90:	cbz	w2, 0x101681ea0
101681e94:	ldr	x2, [x1, #0x88]
101681e98:	bl	0x100091de0
101681e9c:	stp	x0, x2, [x25]
101681ea0:	str	x0, [x1, #0x88]
101681ea4:	mov	x0, xzr
101681ea8:	mov	x1, xzr
101681eac:	ldur	x29, [sp, #-0x8]
101681eb0:	ldr	x30, [sp], #0x80
101681eb4:	ret
101681eb8:	mov	x0, xzr
101681ebc:	mov	x1, xzr
101681ec0:	ldur	x29, [sp, #-0x8]
101681ec4:	ldr	x30, [sp], #0x80
101681ec8:	ret
101681ecc:	stp	x0, x1, [sp, #0x8]
101681ed0:	stp	x2, x3, [sp, #0x18]
101681ed4:	str	x4, [sp, #0x28]
101681ed8:	mov	x3, x30
101681edc:	bl	0x10008fe50
101681ee0:	ldp	x0, x1, [sp, #0x8]
101681ee4:	ldp	x2, x3, [sp, #0x18]
101681ee8:	ldr	x4, [sp, #0x28]
101681eec:	b	0x101681cc0

# ====== 0x101681ef0  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).overrideTerminalCommandAutoExecutionPolicy ======
101681ef0:	ldr	x16, [x28, #0x10]
101681ef4:	sub	x17, sp, #0x110
101681ef8:	cmp	x17, x16
101681efc:	b.ls	0x1016826e4
101681f00:	sub	x20, sp, #0x190
101681f04:	stp	x29, x30, [x20, #-0x8]
101681f08:	mov	sp, x20
101681f0c:	sub	x29, sp, #0x8
101681f10:	cbz	x4, 0x101681f1c
101681f14:	ldr	x2, [x4, #0x8]
101681f18:	b	0x101681f20
101681f1c:	mov	x2, xzr
101681f20:	cbz	x2, 0x101681f2c
101681f24:	ldrsw	x2, [x2, #0x10]
101681f28:	b	0x101681f30
101681f2c:	mov	x2, xzr
101681f30:	cmp	w2, #0x0
101681f34:	orr	x4, xzr, #0x1
101681f38:	csel	x2, x4, x2, eq
101681f3c:	cmp	w2, #0x3
101681f40:	b.eq	0x101682140
101681f44:	str	x3, [sp, #0x1b0]
101681f48:	str	w2, [sp, #0x64]
101681f4c:	mov	x1, x3
101681f50:	bl	0x10167a550
101681f54:	ldr	x2, [sp, #0x1b0]
101681f58:	ldr	x2, [x2, #0x8]
101681f5c:	ldr	x2, [x2, #0x30]
101681f60:	str	x2, [sp, #0x130]
101681f64:	ldr	x3, [x2, #0x28]
101681f68:	ldr	x3, [x3, #0x18]
101681f6c:	ldr	x2, [x2, #0xb8]
101681f70:	str	x2, [sp, #0xf8]
101681f74:	ldrsw	x2, [x3, #0xb8]
101681f78:	str	w2, [sp, #0x60]
101681f7c:	adrp	x0, 28028 ; 0x1083fd000
101681f80:	add	x0, x0, #0x1c8
101681f84:	bl	0x100021410
101681f88:	orr	x2, xzr, #0x1
101681f8c:	strb	w2, [x0]
101681f90:	ldr	x2, [sp, #0xf8]
101681f94:	ldr	x3, [x2, #0x8]
101681f98:	ldrsb	x27, [x3]
101681f9c:	adrp	x27, 44081 ; 0x10c2b2000
101681fa0:	ldr	w4, [x27, #0x360]
101681fa4:	cbz	w4, 0x101681fb4
101681fa8:	ldr	x5, [x3, #0x28]
101681fac:	bl	0x100091de0
101681fb0:	stp	x0, x5, [x25]
101681fb4:	str	x0, [x3, #0x28]
101681fb8:	ldr	x0, [sp, #0x1b0]
101681fbc:	cbz	x0, 0x101681fc8
101681fc0:	ldr	x5, [x0, #0x18]
101681fc4:	b	0x101681fcc
101681fc8:	mov	x5, xzr
101681fcc:	cbz	x5, 0x101681fd8
101681fd0:	ldr	x5, [x5, #0x90]
101681fd4:	b	0x101681fdc
101681fd8:	mov	x5, xzr
101681fdc:	cbz	x5, 0x101681fe8
101681fe0:	ldr	x5, [x5, #0x10]
101681fe4:	b	0x101681fec
101681fe8:	mov	x5, xzr
101681fec:	cbz	x5, 0x101681ff4
101681ff0:	strb	wzr, [x5, #0x8]
101681ff4:	ldr	x5, [sp, #0x130]
101681ff8:	ldrsw	x6, [x5, #0x108]
101681ffc:	nop
101682000:	nop
101682004:	cmp	w6, #0x1
101682008:	b.eq	0x101682020
10168200c:	cbnz	w6, 0x101682028
101682010:	ldr	x6, [x5, #0x170]
101682014:	cbz	x6, 0x101682028
101682018:	ldrb	w6, [x6]
10168201c:	tbz	w6, #0x0, 0x101682028
101682020:	orr	x6, xzr, #0x2
101682024:	str	w6, [x5, #0x108]
101682028:	ldr	x6, [x5, #0x170]
10168202c:	cbz	x6, 0x101682074
101682030:	ldrb	w6, [x6]
101682034:	tbz	w6, #0x0, 0x101682074
101682038:	adrp	x0, 28027 ; 0x1083fd000
10168203c:	add	x0, x0, #0x1c8
101682040:	bl	0x100021410
101682044:	adrp	x27, 44080 ; 0x10c2b2000
101682048:	ldr	w1, [x27, #0x360]
10168204c:	cbnz	w1, 0x101682058
101682050:	ldr	x5, [sp, #0x130]
101682054:	b	0x101682068
101682058:	ldr	x5, [sp, #0x130]
10168205c:	ldr	x6, [x5, #0x170]
101682060:	bl	0x100091de0
101682064:	stp	x0, x6, [x25]
101682068:	str	x0, [x5, #0x170]
10168206c:	ldr	x0, [sp, #0x1b0]
101682070:	ldr	x2, [sp, #0xf8]
101682074:	ldr	x5, [x5, #0x28]
101682078:	cbz	x5, 0x10168208c
10168207c:	ldr	x5, [x5, #0x88]
101682080:	cbz	x5, 0x10168208c
101682084:	ldrb	w5, [x5]
101682088:	b	0x101682090
10168208c:	mov	x5, xzr
101682090:	ldrsw	x6, [sp, #0x64]
101682094:	cmp	w6, #0x1
101682098:	b.eq	0x10168211c
10168209c:	cmp	w6, #0x2
1016820a0:	b.ne	0x101682154
1016820a4:	ldrsw	x6, [sp, #0x60]
1016820a8:	cmp	w6, #0x1
1016820ac:	b.eq	0x101682100
1016820b0:	ldr	x6, [x0, #0x8]
1016820b4:	ldr	x6, [x6, #0x30]
1016820b8:	ldr	x6, [x6, #0x28]
1016820bc:	ldr	x6, [x6, #0x18]
1016820c0:	orr	x7, xzr, #0x4
1016820c4:	str	w7, [x6, #0xb8]
1016820c8:	tbz	w5, #0x0, 0x1016820f4
1016820cc:	ldr	x5, [x2, #0x10]
1016820d0:	ldp	x0, x6, [x5, #0x8]
1016820d4:	ldr	x5, [x5, #0x18]
1016820d8:	adrp	x7, 7358 ; 0x103340000
1016820dc:	add	x7, x7, #0x312
1016820e0:	mov	x8, #0xa
1016820e4:	stp	x7, x8, [sp, #0x118]
1016820e8:	add	x7, sp, #0x118
1016820ec:	mov	x8, xzr
1016820f0:	b	0x101682174
1016820f4:	mov	x0, x2
1016820f8:	bl	0x1016837d0
1016820fc:	b	0x101682154
101682100:	mov	x0, x2
101682104:	bl	0x1016837d0
101682108:	mov	x0, xzr
10168210c:	mov	x1, xzr
101682110:	ldp	x29, x30, [sp, #-0x8]
101682114:	add	sp, sp, #0x190
101682118:	ret
10168211c:	ldr	x1, [x0, #0x8]
101682120:	ldr	x1, [x1, #0x30]
101682124:	ldr	x1, [x1, #0x28]
101682128:	ldr	x1, [x1, #0x18]
10168212c:	orr	x3, xzr, #0x1
101682130:	str	w3, [x1, #0xb8]
101682134:	mov	x0, x2
101682138:	bl	0x101683600
10168213c:	b	0x101682154
101682140:	mov	x0, xzr
101682144:	mov	x1, xzr
101682148:	ldp	x29, x30, [sp, #-0x8]
10168214c:	add	sp, sp, #0x190
101682150:	ret
101682154:	mov	x0, xzr
101682158:	mov	x1, xzr
10168215c:	ldp	x29, x30, [sp, #-0x8]
101682160:	add	sp, sp, #0x190
101682164:	ret
101682168:	add	x7, x7, #0x10
10168216c:	add	x8, x8, #0x1
101682170:	mov	x2, x1
101682174:	cmp	x8, #0x0
101682178:	b.gt	0x101682294
10168217c:	stp	x6, x5, [sp, #0x90]
101682180:	str	x0, [sp, #0xe0]
101682184:	str	x8, [sp, #0xc8]
101682188:	str	x7, [sp, #0x128]
10168218c:	ldp	x9, x10, [x7]
101682190:	str	x10, [sp, #0xc0]
101682194:	str	x9, [sp, #0x100]
101682198:	mov	x1, x2
10168219c:	mov	x2, xzr
1016821a0:	b	0x1016821a8
1016821a4:	add	x2, x2, #0x1
1016821a8:	cmp	x2, x6
1016821ac:	b.ge	0x101682220
1016821b0:	add	x11, x0, x2, lsl #4
1016821b4:	ldp	x11, x12, [x11]
1016821b8:	cmp	x12, x10
1016821bc:	b.ne	0x1016821a4
1016821c0:	str	x2, [sp, #0x78]
1016821c4:	mov	x0, x9
1016821c8:	mov	x1, x11
1016821cc:	mov	x2, x10
1016821d0:	bl	0x10000c320
1016821d4:	tbnz	w0, #0x0, 0x1016821fc
1016821d8:	ldr	x0, [sp, #0xe0]
1016821dc:	ldr	x1, [sp, #0xf8]
1016821e0:	ldr	x2, [sp, #0x78]
1016821e4:	ldp	x6, x5, [sp, #0x90]
1016821e8:	ldr	x7, [sp, #0x128]
1016821ec:	ldr	x8, [sp, #0xc8]
1016821f0:	ldr	x9, [sp, #0x100]
1016821f4:	ldr	x10, [sp, #0xc0]
1016821f8:	b	0x1016821a4
1016821fc:	ldr	x0, [sp, #0xe0]
101682200:	ldr	x1, [sp, #0xf8]
101682204:	ldp	x6, x5, [sp, #0x90]
101682208:	ldr	x7, [sp, #0x128]
10168220c:	ldr	x8, [sp, #0xc8]
101682210:	ldr	x9, [sp, #0x100]
101682214:	ldr	x10, [sp, #0xc0]
101682218:	ldr	x2, [sp, #0x78]
10168221c:	b	0x101682224
101682220:	mov	x2, #-0x1
101682224:	tbz	x2, #0x3f, 0x101682168
101682228:	add	x6, x6, #0x1
10168222c:	cmp	x5, x6
101682230:	b.hs	0x101682268
101682234:	mov	x1, x6
101682238:	mov	x2, x5
10168223c:	orr	x3, xzr, #0x1
101682240:	adrp	x4, 28026 ; 0x1083fc000
101682244:	add	x4, x4, #0xdc8
101682248:	bl	0x10008c680
10168224c:	ldr	x7, [sp, #0x128]
101682250:	ldr	x8, [sp, #0xc8]
101682254:	ldr	x9, [sp, #0x100]
101682258:	ldr	x10, [sp, #0xc0]
10168225c:	mov	x6, x1
101682260:	mov	x5, x2
101682264:	ldr	x1, [sp, #0xf8]
101682268:	sub	x11, x6, #0x1
10168226c:	add	x11, x0, x11, lsl #4
101682270:	str	x10, [x11, #0x8]
101682274:	adrp	x27, 44080 ; 0x10c2b2000
101682278:	ldr	w10, [x27, #0x360]
10168227c:	cbz	w10, 0x10168228c
101682280:	ldr	x10, [x11]
101682284:	bl	0x100091de0
101682288:	stp	x9, x10, [x25]
10168228c:	str	x9, [x11]
101682290:	b	0x101682168
101682294:	ldr	x7, [x2, #0x10]
101682298:	stp	x6, x5, [x7, #0x10]
10168229c:	adrp	x27, 44080 ; 0x10c2b2000
1016822a0:	ldr	w5, [x27, #0x360]
1016822a4:	cbz	w5, 0x1016822b4
1016822a8:	ldr	x5, [x7, #0x8]
1016822ac:	bl	0x100091de0
1016822b0:	stp	x0, x5, [x25]
1016822b4:	str	x0, [x7, #0x8]
1016822b8:	ldr	x5, [x2, #0x10]
1016822bc:	ldp	x5, x6, [x5, #0x8]
1016822c0:	adrp	x7, 7454 ; 0x1033a0000
1016822c4:	add	x7, x7, #0x9b3
1016822c8:	orr	x8, xzr, #0xe
1016822cc:	stp	x7, x8, [sp, #0x108]
1016822d0:	mov	x9, xzr
1016822d4:	mov	x0, x2
1016822d8:	mov	x2, xzr
1016822dc:	mov	x10, xzr
1016822e0:	mov	x1, xzr
1016822e4:	b	0x1016822f8
1016822e8:	add	x5, x5, #0x10
1016822ec:	sub	x6, x6, #0x1
1016822f0:	mov	x2, x3
1016822f4:	mov	x1, x13
1016822f8:	cmp	x6, #0x0
1016822fc:	b.le	0x101682488
101682300:	str	x2, [sp, #0xb8]
101682304:	str	x1, [sp, #0xa8]
101682308:	str	x10, [sp, #0xf0]
10168230c:	str	x6, [sp, #0xc8]
101682310:	strb	w9, [sp, #0x5f]
101682314:	str	x5, [sp, #0x128]
101682318:	ldp	x11, x12, [x5]
10168231c:	str	x12, [sp, #0x88]
101682320:	str	x11, [sp, #0xd8]
101682324:	mov	x3, x2
101682328:	mov	x2, xzr
10168232c:	b	0x101682334
101682330:	orr	x2, xzr, #0x1
101682334:	cmp	x2, #0x0
101682338:	b.gt	0x1016823cc
10168233c:	ldp	x13, x14, [sp, #0x108]
101682340:	cmp	x14, x12
101682344:	b.ne	0x101682330
101682348:	str	x2, [sp, #0x70]
10168234c:	mov	x0, x11
101682350:	mov	x1, x13
101682354:	mov	x2, x12
101682358:	bl	0x10000c320
10168235c:	tbnz	w0, #0x0, 0x101682394
101682360:	ldr	x0, [sp, #0xf8]
101682364:	ldr	x1, [sp, #0xa8]
101682368:	ldr	x3, [sp, #0xb8]
10168236c:	ldr	x5, [sp, #0x128]
101682370:	ldr	x6, [sp, #0xc8]
101682374:	adrp	x7, 7454 ; 0x1033a0000
101682378:	add	x7, x7, #0x9b3
10168237c:	orr	x8, xzr, #0xe
101682380:	ldrb	w9, [sp, #0x5f]
101682384:	ldr	x10, [sp, #0xf0]
101682388:	ldr	x11, [sp, #0xd8]
10168238c:	ldr	x12, [sp, #0x88]
101682390:	b	0x101682330
101682394:	ldr	x0, [sp, #0xf8]
101682398:	ldr	x1, [sp, #0xa8]
10168239c:	ldr	x3, [sp, #0xb8]
1016823a0:	ldr	x5, [sp, #0x128]
1016823a4:	ldr	x6, [sp, #0xc8]
1016823a8:	adrp	x7, 7454 ; 0x1033a0000
1016823ac:	add	x7, x7, #0x9b3
1016823b0:	orr	x8, xzr, #0xe
1016823b4:	ldrb	w9, [sp, #0x5f]
1016823b8:	ldr	x10, [sp, #0xf0]
1016823bc:	ldr	x11, [sp, #0xd8]
1016823c0:	ldr	x12, [sp, #0x88]
1016823c4:	ldr	x2, [sp, #0x70]
1016823c8:	b	0x1016823d0
1016823cc:	mov	x2, #-0x1
1016823d0:	tbnz	x2, #0x3f, 0x1016823dc
1016823d4:	mov	x13, x1
1016823d8:	b	0x1016822e8
1016823dc:	add	x13, x1, #0x1
1016823e0:	cmp	x3, x13
1016823e4:	b.hs	0x10168245c
1016823e8:	cmp	x13, #0x2
1016823ec:	b.gt	0x101682410
1016823f0:	tbnz	w9, #0x0, 0x101682410
1016823f4:	cbnz	x1, 0x101682410
1016823f8:	add	x10, sp, #0x158
1016823fc:	stp	xzr, xzr, [x10]
101682400:	stp	xzr, xzr, [x10, #0x10]
101682404:	orr	x3, xzr, #0x2
101682408:	orr	x9, xzr, #0x1
10168240c:	b	0x10168245c
101682410:	mov	x0, x10
101682414:	mov	x1, x13
101682418:	mov	x2, x3
10168241c:	orr	x3, xzr, #0x1
101682420:	adrp	x4, 28026 ; 0x1083fc000
101682424:	add	x4, x4, #0xdc8
101682428:	bl	0x10008c680
10168242c:	ldr	x5, [sp, #0x128]
101682430:	ldr	x6, [sp, #0xc8]
101682434:	adrp	x7, 7454 ; 0x1033a0000
101682438:	add	x7, x7, #0x9b3
10168243c:	orr	x8, xzr, #0xe
101682440:	ldr	x11, [sp, #0xd8]
101682444:	ldr	x12, [sp, #0x88]
101682448:	mov	x13, x1
10168244c:	mov	x10, x0
101682450:	mov	x3, x2
101682454:	ldrb	w9, [sp, #0x5f]
101682458:	ldr	x0, [sp, #0xf8]
10168245c:	sub	x14, x13, #0x1
101682460:	add	x14, x10, x14, lsl #4
101682464:	str	x12, [x14, #0x8]
101682468:	adrp	x27, 44080 ; 0x10c2b2000
10168246c:	ldr	w12, [x27, #0x360]
101682470:	cbz	w12, 0x101682480
101682474:	ldr	x12, [x14]
101682478:	bl	0x100091de0
10168247c:	stp	x11, x12, [x25]
101682480:	str	x11, [x14]
101682484:	b	0x1016822e8
101682488:	add	x5, sp, #0x190
10168248c:	mov	x6, sp
101682490:	sub	x5, x5, x6
101682494:	mov	x9, x10
101682498:	sub	x10, x10, x6
10168249c:	cmp	x10, x5
1016824a0:	b.hs	0x1016824d0
1016824a4:	adrp	x0, 28026 ; 0x1083fc000
1016824a8:	add	x0, x0, #0xdc8
1016824ac:	mov	x2, x1
1016824b0:	mov	x1, x9
1016824b4:	bl	0x100068870
1016824b8:	mov	x6, sp
1016824bc:	adrp	x7, 7454 ; 0x1033a0000
1016824c0:	add	x7, x7, #0x9b3
1016824c4:	orr	x8, xzr, #0xe
1016824c8:	mov	x9, x0
1016824cc:	ldr	x0, [sp, #0xf8]
1016824d0:	ldr	x5, [x0, #0x10]
1016824d4:	stp	x1, x2, [x5, #0x10]
1016824d8:	adrp	x27, 44080 ; 0x10c2b2000
1016824dc:	ldr	w10, [x27, #0x360]
1016824e0:	cbz	w10, 0x1016824f0
1016824e4:	ldr	x10, [x5, #0x8]
1016824e8:	bl	0x100091de0
1016824ec:	stp	x9, x10, [x25]
1016824f0:	str	x9, [x5, #0x8]
1016824f4:	ldr	x5, [x0, #0x18]
1016824f8:	ldp	x5, x9, [x5, #0x8]
1016824fc:	stp	x7, x8, [sp, #0x178]
101682500:	mov	x7, xzr
101682504:	mov	x2, xzr
101682508:	mov	x1, xzr
10168250c:	mov	x3, xzr
101682510:	b	0x101682520
101682514:	add	x5, x5, #0x10
101682518:	sub	x9, x9, #0x1
10168251c:	mov	x2, x11
101682520:	cmp	x9, #0x0
101682524:	b.le	0x101682688
101682528:	str	x1, [sp, #0xe8]
10168252c:	str	x9, [sp, #0xc8]
101682530:	str	x2, [sp, #0xa0]
101682534:	strb	w7, [sp, #0x5f]
101682538:	str	x3, [sp, #0xb0]
10168253c:	str	x5, [sp, #0x128]
101682540:	ldp	x8, x10, [x5]
101682544:	str	x10, [sp, #0x80]
101682548:	str	x8, [sp, #0xd0]
10168254c:	mov	x11, xzr
101682550:	b	0x101682558
101682554:	orr	x11, xzr, #0x1
101682558:	cmp	x11, #0x0
10168255c:	b.gt	0x1016825d8
101682560:	ldp	x12, x13, [sp, #0x178]
101682564:	cmp	x13, x10
101682568:	b.ne	0x101682554
10168256c:	str	x11, [sp, #0x68]
101682570:	mov	x0, x8
101682574:	mov	x1, x12
101682578:	mov	x2, x10
10168257c:	bl	0x10000c320
101682580:	tbnz	w0, #0x0, 0x1016825ac
101682584:	ldr	x0, [sp, #0xf8]
101682588:	ldr	x1, [sp, #0xe8]
10168258c:	ldr	x2, [sp, #0xa0]
101682590:	ldr	x3, [sp, #0xb0]
101682594:	ldr	x5, [sp, #0x128]
101682598:	mov	x6, sp
10168259c:	ldrb	w7, [sp, #0x5f]
1016825a0:	ldp	x9, x8, [sp, #0xc8]
1016825a4:	ldr	x10, [sp, #0x80]
1016825a8:	b	0x101682554
1016825ac:	ldr	x0, [sp, #0xf8]
1016825b0:	ldr	x1, [sp, #0xe8]
1016825b4:	ldr	x2, [sp, #0xa0]
1016825b8:	ldr	x3, [sp, #0xb0]
1016825bc:	ldr	x5, [sp, #0x128]
1016825c0:	mov	x6, sp
1016825c4:	ldrb	w7, [sp, #0x5f]
1016825c8:	ldp	x9, x8, [sp, #0xc8]
1016825cc:	ldr	x10, [sp, #0x80]
1016825d0:	ldr	x4, [sp, #0x68]
1016825d4:	b	0x1016825dc
1016825d8:	mov	x4, #-0x1
1016825dc:	tbnz	x4, #0x3f, 0x1016825e8
1016825e0:	mov	x11, x2
1016825e4:	b	0x101682514
1016825e8:	add	x11, x2, #0x1
1016825ec:	cmp	x3, x11
1016825f0:	b.hs	0x10168265c
1016825f4:	cmp	x11, #0x2
1016825f8:	b.gt	0x10168261c
1016825fc:	tbnz	w7, #0x0, 0x10168261c
101682600:	cbnz	x2, 0x10168261c
101682604:	add	x1, sp, #0x138
101682608:	stp	xzr, xzr, [x1]
10168260c:	stp	xzr, xzr, [x1, #0x10]
101682610:	orr	x3, xzr, #0x2
101682614:	orr	x7, xzr, #0x1
101682618:	b	0x10168265c
10168261c:	mov	x0, x1
101682620:	mov	x1, x11
101682624:	mov	x2, x3
101682628:	orr	x3, xzr, #0x1
10168262c:	adrp	x4, 28026 ; 0x1083fc000
101682630:	add	x4, x4, #0xdc8
101682634:	bl	0x10008c680
101682638:	ldr	x5, [sp, #0x128]
10168263c:	mov	x6, sp
101682640:	ldp	x9, x8, [sp, #0xc8]
101682644:	ldr	x10, [sp, #0x80]
101682648:	mov	x11, x1
10168264c:	mov	x1, x0
101682650:	mov	x3, x2
101682654:	ldrb	w7, [sp, #0x5f]
101682658:	ldr	x0, [sp, #0xf8]
10168265c:	sub	x2, x11, #0x1
101682660:	add	x2, x1, x2, lsl #4
101682664:	str	x10, [x2, #0x8]
101682668:	adrp	x27, 44080 ; 0x10c2b2000
10168266c:	ldr	w10, [x27, #0x360]
101682670:	cbz	w10, 0x101682680
101682674:	ldr	x10, [x2]
101682678:	bl	0x100091de0
10168267c:	stp	x8, x10, [x25]
101682680:	str	x8, [x2]
101682684:	b	0x101682514
101682688:	add	x4, sp, #0x190
10168268c:	sub	x4, x4, x6
101682690:	mov	x5, x1
101682694:	sub	x5, x5, x6
101682698:	cmp	x5, x4
10168269c:	b.hs	0x1016826bc
1016826a0:	adrp	x0, 28026 ; 0x1083fc000
1016826a4:	add	x0, x0, #0xdc8
1016826a8:	bl	0x100068870
1016826ac:	mov	x3, x2
1016826b0:	mov	x2, x1
1016826b4:	mov	x1, x0
1016826b8:	ldr	x0, [sp, #0xf8]
1016826bc:	ldr	x4, [x0, #0x18]
1016826c0:	stp	x2, x3, [x4, #0x10]
1016826c4:	adrp	x27, 44080 ; 0x10c2b2000
1016826c8:	ldr	w2, [x27, #0x360]
1016826cc:	cbz	w2, 0x1016826dc
1016826d0:	ldr	x2, [x4, #0x8]
1016826d4:	bl	0x100091de0
1016826d8:	stp	x1, x2, [x25]
1016826dc:	str	x1, [x4, #0x8]
1016826e0:	b	0x101682154
1016826e4:	stp	x0, x1, [sp, #0x8]
1016826e8:	stp	x2, x3, [sp, #0x18]
1016826ec:	str	x4, [sp, #0x28]
1016826f0:	mov	x3, x30
1016826f4:	bl	0x10008fe50
1016826f8:	ldp	x0, x1, [sp, #0x8]
1016826fc:	ldp	x2, x3, [sp, #0x18]
101682700:	ldr	x4, [sp, #0x28]
101682704:	b	0x101681ef0
101682708:	udf	#0x0
10168270c:	udf	#0x0

# ====== 0x101682710  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).overrideOutsideWorkspaceFileAccessPolicy ======
101682710:	ldr	x16, [x28, #0x10]
101682714:	sub	x17, sp, #0x210
101682718:	cmp	x17, x16
10168271c:	b.ls	0x1016835c4
101682720:	sub	x20, sp, #0x290
101682724:	stp	x29, x30, [x20, #-0x8]
101682728:	mov	sp, x20
10168272c:	sub	x29, sp, #0x8
101682730:	str	x5, [sp, #0x2c0]
101682734:	str	x8, [sp, #0x2d8]
101682738:	cbz	x4, 0x101682744
10168273c:	ldr	x2, [x4, #0x8]
101682740:	b	0x101682748
101682744:	mov	x2, xzr
101682748:	cbz	x2, 0x101682754
10168274c:	ldrsw	x2, [x2, #0xc]
101682750:	b	0x101682758
101682754:	mov	x2, xzr
101682758:	cmp	w2, #0x0
10168275c:	orr	x4, xzr, #0x1
101682760:	csel	x2, x4, x2, eq
101682764:	cmp	w2, #0x3
101682768:	b.eq	0x101682970
10168276c:	str	x3, [sp, #0x2b0]
101682770:	str	w2, [sp, #0x5c]
101682774:	str	x9, [sp, #0x2e0]
101682778:	str	x8, [sp, #0x2d8]
10168277c:	str	x6, [sp, #0x2c8]
101682780:	str	x5, [sp, #0x2c0]
101682784:	mov	x1, x3
101682788:	bl	0x10167a550
10168278c:	ldr	x2, [sp, #0x2b0]
101682790:	ldr	x2, [x2, #0x8]
101682794:	ldr	x2, [x2, #0x30]
101682798:	ldr	x3, [x2, #0xb8]
10168279c:	ldp	x4, x5, [x3, #0x8]
1016827a0:	stp	x4, x5, [sp, #0x148]
1016827a4:	ldr	x3, [x3, #0x18]
1016827a8:	str	x3, [sp, #0x158]
1016827ac:	ldrsw	x6, [sp, #0x5c]
1016827b0:	cmp	w6, #0x1
1016827b4:	b.eq	0x10168287c
1016827b8:	cmp	w6, #0x2
1016827bc:	b.ne	0x1016830d8
1016827c0:	str	x2, [sp, #0xf8]
1016827c4:	adrp	x0, 28027 ; 0x1083fd000
1016827c8:	add	x0, x0, #0x1c8
1016827cc:	bl	0x100021410
1016827d0:	orr	x1, xzr, #0x1
1016827d4:	strb	w1, [x0]
1016827d8:	ldr	x1, [sp, #0x148]
1016827dc:	ldrsb	x27, [x1]
1016827e0:	adrp	x27, 44080 ; 0x10c2b2000
1016827e4:	ldr	w2, [x27, #0x360]
1016827e8:	cbz	w2, 0x1016827f8
1016827ec:	ldr	x2, [x1, #0x8]
1016827f0:	bl	0x100091de0
1016827f4:	stp	x0, x2, [x25]
1016827f8:	str	x0, [x1, #0x8]
1016827fc:	adrp	x0, 28027 ; 0x1083fd000
101682800:	add	x0, x0, #0x1c8
101682804:	bl	0x100021410
101682808:	orr	x1, xzr, #0x1
10168280c:	strb	w1, [x0]
101682810:	adrp	x27, 44080 ; 0x10c2b2000
101682814:	ldr	w1, [x27, #0x360]
101682818:	cbnz	w1, 0x101682824
10168281c:	ldr	x5, [sp, #0x148]
101682820:	b	0x101682834
101682824:	ldr	x5, [sp, #0x148]
101682828:	ldr	x6, [x5, #0x30]
10168282c:	bl	0x100091de0
101682830:	stp	x0, x6, [x25]
101682834:	str	x0, [x5, #0x30]
101682838:	ldr	x5, [sp, #0x150]
10168283c:	ldp	x6, x7, [x5, #0x8]
101682840:	adrp	x8, 7408 ; 0x103372000
101682844:	add	x8, x8, #0x9b7
101682848:	orr	x9, xzr, #0xc
10168284c:	add	x27, sp, #0x248
101682850:	stp	x8, x9, [x27]
101682854:	adrp	x10, 7432 ; 0x10338a000
101682858:	add	x10, x10, #0x3ba
10168285c:	mov	x11, #0xd
101682860:	add	x27, sp, #0x258
101682864:	stp	x10, x11, [x27]
101682868:	mov	x2, xzr
10168286c:	mov	x12, xzr
101682870:	mov	x1, xzr
101682874:	mov	x0, xzr
101682878:	b	0x1016830f8
10168287c:	adrp	x0, 28027 ; 0x1083fd000
101682880:	add	x0, x0, #0x1c8
101682884:	bl	0x100021410
101682888:	orr	x1, xzr, #0x1
10168288c:	strb	w1, [x0]
101682890:	ldr	x1, [sp, #0x148]
101682894:	ldrsb	x27, [x1]
101682898:	adrp	x27, 44080 ; 0x10c2b2000
10168289c:	ldr	w2, [x27, #0x360]
1016828a0:	cbz	w2, 0x1016828b0
1016828a4:	ldr	x5, [x1, #0x8]
1016828a8:	bl	0x100091de0
1016828ac:	stp	x0, x5, [x25]
1016828b0:	str	x0, [x1, #0x8]
1016828b4:	ldr	x5, [sp, #0x158]
1016828b8:	ldp	x0, x6, [x5, #0x20]
1016828bc:	ldr	x2, [x5, #0x30]
1016828c0:	add	x1, x6, #0x2
1016828c4:	cmp	x2, x1
1016828c8:	b.hs	0x101682900
1016828cc:	orr	x3, xzr, #0x2
1016828d0:	adrp	x4, 28026 ; 0x1083fc000
1016828d4:	add	x4, x4, #0xdc8
1016828d8:	bl	0x10008c680
1016828dc:	ldr	x5, [sp, #0x158]
1016828e0:	str	x2, [x5, #0x30]
1016828e4:	adrp	x27, 44080 ; 0x10c2b2000
1016828e8:	ldr	w6, [x27, #0x360]
1016828ec:	cbz	w6, 0x1016828fc
1016828f0:	ldr	x6, [x5, #0x20]
1016828f4:	bl	0x100091de0
1016828f8:	stp	x0, x6, [x25]
1016828fc:	str	x0, [x5, #0x20]
101682900:	str	x1, [x5, #0x28]
101682904:	sub	x5, x1, #0x2
101682908:	add	x5, x0, x5, lsl #4
10168290c:	orr	x6, xzr, #0xc
101682910:	str	x6, [x5, #0x8]
101682914:	adrp	x27, 44080 ; 0x10c2b2000
101682918:	ldr	w7, [x27, #0x360]
10168291c:	cbz	w7, 0x101682930
101682920:	ldr	x7, [x5]
101682924:	ldr	x8, [x5, #0x10]
101682928:	bl	0x100091de0
10168292c:	stp	x7, x8, [x25]
101682930:	adrp	x7, 7408 ; 0x103372000
101682934:	add	x7, x7, #0x9b7
101682938:	str	x7, [x5]
10168293c:	adrp	x8, 7432 ; 0x10338a000
101682940:	add	x8, x8, #0x3ba
101682944:	mov	x9, #0xd
101682948:	stp	x8, x9, [x5, #0x10]
10168294c:	ldr	x5, [sp, #0x150]
101682950:	ldp	x10, x11, [x5, #0x8]
101682954:	stp	x7, x6, [sp, #0x160]
101682958:	stp	x8, x9, [sp, #0x170]
10168295c:	mov	x2, xzr
101682960:	mov	x12, xzr
101682964:	mov	x1, xzr
101682968:	mov	x0, xzr
10168296c:	b	0x101682994
101682970:	mov	x0, xzr
101682974:	mov	x1, xzr
101682978:	ldp	x29, x30, [sp, #-0x8]
10168297c:	add	sp, sp, #0x290
101682980:	ret
101682984:	add	x10, x10, #0x10
101682988:	sub	x11, x11, #0x1
10168298c:	mov	x2, x3
101682990:	mov	x0, x15
101682994:	cmp	x11, #0x0
101682998:	b.le	0x101682b60
10168299c:	str	x11, [sp, #0xf0]
1016829a0:	str	x2, [sp, #0xe0]
1016829a4:	str	x0, [sp, #0xc0]
1016829a8:	str	x1, [sp, #0x140]
1016829ac:	strb	w12, [sp, #0x5b]
1016829b0:	str	x10, [sp, #0x1a0]
1016829b4:	ldp	x13, x14, [x10]
1016829b8:	str	x14, [sp, #0xa0]
1016829bc:	str	x13, [sp, #0x120]
1016829c0:	mov	x3, x2
1016829c4:	mov	x2, xzr
1016829c8:	b	0x1016829d0
1016829cc:	add	x2, x2, #0x1
1016829d0:	cmp	x2, #0x2
1016829d4:	b.ge	0x101682a90
1016829d8:	add	x15, sp, #0x160
1016829dc:	add	x16, x15, x2, lsl #4
1016829e0:	ldp	x16, x17, [x16]
1016829e4:	cmp	x17, x14
1016829e8:	b.ne	0x1016829cc
1016829ec:	str	x2, [sp, #0x78]
1016829f0:	mov	x0, x13
1016829f4:	mov	x1, x16
1016829f8:	mov	x2, x14
1016829fc:	bl	0x10000c320
101682a00:	tbnz	w0, #0x0, 0x101682a4c
101682a04:	ldr	x0, [sp, #0xc0]
101682a08:	ldr	x1, [sp, #0x140]
101682a0c:	ldr	x2, [sp, #0x78]
101682a10:	ldr	x3, [sp, #0xe0]
101682a14:	ldr	x5, [sp, #0x150]
101682a18:	orr	x6, xzr, #0xc
101682a1c:	adrp	x7, 7408 ; 0x103372000
101682a20:	add	x7, x7, #0x9b7
101682a24:	adrp	x8, 7432 ; 0x10338a000
101682a28:	add	x8, x8, #0x3ba
101682a2c:	mov	x9, #0xd
101682a30:	ldr	x10, [sp, #0x1a0]
101682a34:	ldr	x11, [sp, #0xf0]
101682a38:	ldrb	w12, [sp, #0x5b]
101682a3c:	ldr	x13, [sp, #0x120]
101682a40:	ldr	x14, [sp, #0xa0]
101682a44:	add	x15, sp, #0x160
101682a48:	b	0x1016829cc
101682a4c:	ldr	x0, [sp, #0xc0]
101682a50:	ldr	x1, [sp, #0x140]
101682a54:	ldr	x3, [sp, #0xe0]
101682a58:	ldr	x5, [sp, #0x150]
101682a5c:	orr	x6, xzr, #0xc
101682a60:	adrp	x7, 7408 ; 0x103372000
101682a64:	add	x7, x7, #0x9b7
101682a68:	adrp	x8, 7432 ; 0x10338a000
101682a6c:	add	x8, x8, #0x3ba
101682a70:	mov	x9, #0xd
101682a74:	ldr	x10, [sp, #0x1a0]
101682a78:	ldr	x11, [sp, #0xf0]
101682a7c:	ldrb	w12, [sp, #0x5b]
101682a80:	ldr	x13, [sp, #0x120]
101682a84:	ldr	x14, [sp, #0xa0]
101682a88:	ldr	x2, [sp, #0x78]
101682a8c:	b	0x101682a94
101682a90:	mov	x2, #-0x1
101682a94:	tbnz	x2, #0x3f, 0x101682aa0
101682a98:	mov	x15, x0
101682a9c:	b	0x101682984
101682aa0:	add	x15, x0, #0x1
101682aa4:	cmp	x3, x15
101682aa8:	b.hs	0x101682b2c
101682aac:	cmp	x15, #0x2
101682ab0:	b.gt	0x101682ad4
101682ab4:	tbnz	w12, #0x0, 0x101682ad4
101682ab8:	cbnz	x0, 0x101682ad4
101682abc:	add	x1, sp, #0x208
101682ac0:	stp	xzr, xzr, [x1]
101682ac4:	stp	xzr, xzr, [x1, #0x10]
101682ac8:	orr	x3, xzr, #0x2
101682acc:	orr	x12, xzr, #0x1
101682ad0:	b	0x101682b2c
101682ad4:	mov	x0, x1
101682ad8:	mov	x1, x15
101682adc:	mov	x2, x3
101682ae0:	orr	x3, xzr, #0x1
101682ae4:	adrp	x4, 28026 ; 0x1083fc000
101682ae8:	add	x4, x4, #0xdc8
101682aec:	bl	0x10008c680
101682af0:	ldr	x5, [sp, #0x150]
101682af4:	orr	x6, xzr, #0xc
101682af8:	adrp	x7, 7408 ; 0x103372000
101682afc:	add	x7, x7, #0x9b7
101682b00:	adrp	x8, 7432 ; 0x10338a000
101682b04:	add	x8, x8, #0x3ba
101682b08:	mov	x9, #0xd
101682b0c:	ldr	x10, [sp, #0x1a0]
101682b10:	ldr	x11, [sp, #0xf0]
101682b14:	ldr	x13, [sp, #0x120]
101682b18:	ldr	x14, [sp, #0xa0]
101682b1c:	mov	x15, x1
101682b20:	mov	x1, x0
101682b24:	mov	x3, x2
101682b28:	ldrb	w12, [sp, #0x5b]
101682b2c:	sub	x16, x15, #0x1
101682b30:	add	x16, x1, x16, lsl #4
101682b34:	str	x14, [x16, #0x8]
101682b38:	adrp	x27, 44080 ; 0x10c2b2000
101682b3c:	ldr	w14, [x27, #0x360]
101682b40:	cbz	w14, 0x101682b58
101682b44:	str	x16, [sp, #0x190]
101682b48:	ldr	x14, [x16]
101682b4c:	bl	0x100091de0
101682b50:	stp	x13, x14, [x25]
101682b54:	ldr	x16, [sp, #0x190]
101682b58:	str	x13, [x16]
101682b5c:	b	0x101682984
101682b60:	add	x10, sp, #0x290
101682b64:	mov	x11, sp
101682b68:	sub	x10, x10, x11
101682b6c:	mov	x12, x1
101682b70:	sub	x12, x12, x11
101682b74:	cmp	x12, x10
101682b78:	b.hs	0x101682bb8
101682b7c:	mov	x2, x0
101682b80:	adrp	x0, 28026 ; 0x1083fc000
101682b84:	add	x0, x0, #0xdc8
101682b88:	bl	0x100068870
101682b8c:	ldr	x5, [sp, #0x150]
101682b90:	orr	x6, xzr, #0xc
101682b94:	adrp	x7, 7408 ; 0x103372000
101682b98:	add	x7, x7, #0x9b7
101682b9c:	adrp	x8, 7432 ; 0x10338a000
101682ba0:	add	x8, x8, #0x3ba
101682ba4:	mov	x9, #0xd
101682ba8:	mov	x11, sp
101682bac:	mov	x3, x0
101682bb0:	mov	x0, x1
101682bb4:	mov	x1, x3
101682bb8:	stp	x0, x2, [x5, #0x10]
101682bbc:	adrp	x27, 44080 ; 0x10c2b2000
101682bc0:	ldr	w10, [x27, #0x360]
101682bc4:	cbz	w10, 0x101682bd4
101682bc8:	ldr	x10, [x5, #0x8]
101682bcc:	bl	0x100091de0
101682bd0:	stp	x1, x10, [x25]
101682bd4:	str	x1, [x5, #0x8]
101682bd8:	ldp	x10, x12, [x5, #0x38]
101682bdc:	add	x27, sp, #0x268
101682be0:	stp	x7, x6, [x27]
101682be4:	add	x27, sp, #0x278
101682be8:	stp	x8, x9, [x27]
101682bec:	mov	x2, xzr
101682bf0:	mov	x6, xzr
101682bf4:	mov	x1, xzr
101682bf8:	mov	x0, xzr
101682bfc:	b	0x101682c0c
101682c00:	add	x10, x10, #0x10
101682c04:	sub	x12, x12, #0x1
101682c08:	mov	x2, x9
101682c0c:	cmp	x12, #0x0
101682c10:	b.le	0x101682d90
101682c14:	str	x12, [sp, #0xf0]
101682c18:	str	x1, [sp, #0x138]
101682c1c:	str	x2, [sp, #0xb8]
101682c20:	str	x0, [sp, #0xd8]
101682c24:	strb	w6, [sp, #0x5b]
101682c28:	str	x10, [sp, #0x1a0]
101682c2c:	ldp	x7, x8, [x10]
101682c30:	str	x8, [sp, #0x98]
101682c34:	str	x7, [sp, #0x118]
101682c38:	mov	x9, xzr
101682c3c:	b	0x101682c44
101682c40:	add	x9, x9, #0x1
101682c44:	cmp	x9, #0x2
101682c48:	b.ge	0x101682cdc
101682c4c:	add	x13, sp, #0x268
101682c50:	add	x14, x13, x9, lsl #4
101682c54:	ldp	x14, x15, [x14]
101682c58:	cmp	x15, x8
101682c5c:	b.ne	0x101682c40
101682c60:	str	x9, [sp, #0x70]
101682c64:	mov	x0, x7
101682c68:	mov	x1, x14
101682c6c:	mov	x2, x8
101682c70:	bl	0x10000c320
101682c74:	tbnz	w0, #0x0, 0x101682cac
101682c78:	ldr	x0, [sp, #0xd8]
101682c7c:	ldr	x1, [sp, #0x138]
101682c80:	ldr	x2, [sp, #0xb8]
101682c84:	ldr	x5, [sp, #0x150]
101682c88:	ldrb	w6, [sp, #0x5b]
101682c8c:	ldr	x7, [sp, #0x118]
101682c90:	ldr	x8, [sp, #0x98]
101682c94:	ldr	x9, [sp, #0x70]
101682c98:	ldr	x10, [sp, #0x1a0]
101682c9c:	mov	x11, sp
101682ca0:	ldr	x12, [sp, #0xf0]
101682ca4:	add	x13, sp, #0x268
101682ca8:	b	0x101682c40
101682cac:	ldr	x0, [sp, #0xd8]
101682cb0:	ldr	x1, [sp, #0x138]
101682cb4:	ldr	x2, [sp, #0xb8]
101682cb8:	ldr	x5, [sp, #0x150]
101682cbc:	ldrb	w6, [sp, #0x5b]
101682cc0:	ldr	x7, [sp, #0x118]
101682cc4:	ldr	x8, [sp, #0x98]
101682cc8:	ldr	x10, [sp, #0x1a0]
101682ccc:	mov	x11, sp
101682cd0:	ldr	x12, [sp, #0xf0]
101682cd4:	ldr	x3, [sp, #0x70]
101682cd8:	b	0x101682ce0
101682cdc:	mov	x3, #-0x1
101682ce0:	tbnz	x3, #0x3f, 0x101682cec
101682ce4:	mov	x9, x2
101682ce8:	b	0x101682c00
101682cec:	add	x9, x2, #0x1
101682cf0:	cmp	x0, x9
101682cf4:	b.hs	0x101682d64
101682cf8:	cmp	x9, #0x2
101682cfc:	b.gt	0x101682d20
101682d00:	tbnz	w6, #0x0, 0x101682d20
101682d04:	cbnz	x2, 0x101682d20
101682d08:	add	x1, sp, #0x1e8
101682d0c:	stp	xzr, xzr, [x1]
101682d10:	stp	xzr, xzr, [x1, #0x10]
101682d14:	orr	x0, xzr, #0x2
101682d18:	orr	x6, xzr, #0x1
101682d1c:	b	0x101682d64
101682d20:	mov	x2, x0
101682d24:	orr	x3, xzr, #0x1
101682d28:	adrp	x4, 28026 ; 0x1083fc000
101682d2c:	add	x4, x4, #0xdc8
101682d30:	mov	x0, x1
101682d34:	mov	x1, x9
101682d38:	bl	0x10008c680
101682d3c:	ldr	x5, [sp, #0x150]
101682d40:	ldr	x7, [sp, #0x118]
101682d44:	ldr	x8, [sp, #0x98]
101682d48:	ldr	x10, [sp, #0x1a0]
101682d4c:	mov	x11, sp
101682d50:	ldr	x12, [sp, #0xf0]
101682d54:	mov	x9, x1
101682d58:	mov	x1, x0
101682d5c:	mov	x0, x2
101682d60:	ldrb	w6, [sp, #0x5b]
101682d64:	sub	x2, x9, #0x1
101682d68:	add	x2, x1, x2, lsl #4
101682d6c:	str	x8, [x2, #0x8]
101682d70:	adrp	x27, 44080 ; 0x10c2b2000
101682d74:	ldr	w8, [x27, #0x360]
101682d78:	cbz	w8, 0x101682d88
101682d7c:	ldr	x8, [x2]
101682d80:	bl	0x100091de0
101682d84:	stp	x7, x8, [x25]
101682d88:	str	x7, [x2]
101682d8c:	b	0x101682c00
101682d90:	add	x3, sp, #0x290
101682d94:	sub	x3, x3, x11
101682d98:	mov	x4, x1
101682d9c:	sub	x4, x4, x11
101682da0:	cmp	x4, x3
101682da4:	b.hs	0x101682dc8
101682da8:	adrp	x0, 28026 ; 0x1083fc000
101682dac:	add	x0, x0, #0xdc8
101682db0:	bl	0x100068870
101682db4:	ldr	x5, [sp, #0x150]
101682db8:	mov	x3, x2
101682dbc:	mov	x2, x1
101682dc0:	mov	x1, x0
101682dc4:	mov	x0, x3
101682dc8:	stp	x2, x0, [x5, #0x40]
101682dcc:	adrp	x27, 44080 ; 0x10c2b2000
101682dd0:	ldr	w2, [x27, #0x360]
101682dd4:	cbz	w2, 0x101682de4
101682dd8:	ldr	x2, [x5, #0x38]
101682ddc:	bl	0x100091de0
101682de0:	stp	x1, x2, [x25]
101682de4:	str	x1, [x5, #0x38]
101682de8:	ldr	x2, [sp, #0x2c0]
101682dec:	ldr	x0, [sp, #0x2c8]
101682df0:	b	0x101682e08
101682df4:	ldr	x3, [sp, #0x1a0]
101682df8:	add	x3, x3, #0x10
101682dfc:	ldr	x4, [sp, #0xf0]
101682e00:	sub	x0, x4, #0x1
101682e04:	mov	x2, x3
101682e08:	cmp	x0, #0x0
101682e0c:	b.le	0x1016830d8
101682e10:	str	x0, [sp, #0xf0]
101682e14:	str	x2, [sp, #0x1a0]
101682e18:	ldp	x0, x1, [x2]
101682e1c:	str	x1, [sp, #0x80]
101682e20:	str	x0, [sp, #0x100]
101682e24:	stp	xzr, xzr, [sp, #0x180]
101682e28:	bl	0x100086fc0
101682e2c:	adrp	x2, 28026 ; 0x1083fc000
101682e30:	add	x2, x2, #0xdc8
101682e34:	stp	x2, x0, [sp, #0x180]
101682e38:	adrp	x0, 7432 ; 0x10338a000
101682e3c:	add	x0, x0, #0x3c7
101682e40:	mov	x1, #0xd
101682e44:	add	x2, sp, #0x180
101682e48:	orr	x3, xzr, #0x1
101682e4c:	mov	x4, x3
101682e50:	bl	0x100112000
101682e54:	ldr	x2, [sp, #0x150]
101682e58:	ldp	x3, x4, [x2, #0x8]
101682e5c:	ldr	x5, [x2, #0x18]
101682e60:	add	x4, x4, #0x1
101682e64:	cmp	x5, x4
101682e68:	b.hs	0x101682ec8
101682e6c:	str	x1, [sp, #0xe8]
101682e70:	str	x0, [sp, #0x198]
101682e74:	mov	x0, x3
101682e78:	mov	x1, x4
101682e7c:	mov	x2, x5
101682e80:	orr	x3, xzr, #0x1
101682e84:	adrp	x4, 28026 ; 0x1083fc000
101682e88:	add	x4, x4, #0xdc8
101682e8c:	bl	0x10008c680
101682e90:	ldr	x5, [sp, #0x150]
101682e94:	str	x2, [x5, #0x18]
101682e98:	adrp	x27, 44080 ; 0x10c2b2000
101682e9c:	ldr	w6, [x27, #0x360]
101682ea0:	cbz	w6, 0x101682eb0
101682ea4:	ldr	x2, [x5, #0x8]
101682ea8:	bl	0x100091de0
101682eac:	stp	x0, x2, [x25]
101682eb0:	str	x0, [x5, #0x8]
101682eb4:	mov	x2, x5
101682eb8:	mov	x4, x1
101682ebc:	mov	x3, x0
101682ec0:	ldr	x0, [sp, #0x198]
101682ec4:	ldr	x1, [sp, #0xe8]
101682ec8:	str	x4, [x2, #0x10]
101682ecc:	sub	x4, x4, #0x1
101682ed0:	add	x3, x3, x4, lsl #4
101682ed4:	str	x1, [x3, #0x8]
101682ed8:	adrp	x27, 44080 ; 0x10c2b2000
101682edc:	ldr	w4, [x27, #0x360]
101682ee0:	cbz	w4, 0x101682ef0
101682ee4:	ldr	x4, [x3]
101682ee8:	bl	0x100091de0
101682eec:	stp	x0, x4, [x25]
101682ef0:	str	x0, [x3]
101682ef4:	ldr	x3, [sp, #0x2e0]
101682ef8:	cmp	x3, #0x3
101682efc:	b.ne	0x101682f20
101682f00:	ldr	x4, [sp, #0x2d8]
101682f04:	ldrh	w5, [x4]
101682f08:	mov	x6, #0x6c63
101682f0c:	cmp	w5, w6
101682f10:	b.ne	0x101682f20
101682f14:	ldrb	w5, [x4, #0x2]
101682f18:	cmp	w5, #0x69
101682f1c:	b.eq	0x101682ffc
101682f20:	stp	xzr, xzr, [sp, #0x180]
101682f24:	ldr	x0, [sp, #0x100]
101682f28:	ldr	x1, [sp, #0x80]
101682f2c:	bl	0x100086fc0
101682f30:	adrp	x2, 28026 ; 0x1083fc000
101682f34:	add	x2, x2, #0xdc8
101682f38:	stp	x2, x0, [sp, #0x180]
101682f3c:	adrp	x0, 7454 ; 0x1033a0000
101682f40:	add	x0, x0, #0x9c1
101682f44:	orr	x1, xzr, #0xe
101682f48:	add	x2, sp, #0x180
101682f4c:	orr	x3, xzr, #0x1
101682f50:	mov	x4, x3
101682f54:	bl	0x100112000
101682f58:	ldr	x2, [sp, #0x150]
101682f5c:	ldp	x3, x4, [x2, #0x8]
101682f60:	ldr	x5, [x2, #0x18]
101682f64:	add	x4, x4, #0x1
101682f68:	cmp	x5, x4
101682f6c:	b.hs	0x101682fcc
101682f70:	str	x1, [sp, #0xe8]
101682f74:	str	x0, [sp, #0x198]
101682f78:	mov	x0, x3
101682f7c:	mov	x1, x4
101682f80:	mov	x2, x5
101682f84:	orr	x3, xzr, #0x1
101682f88:	adrp	x4, 28026 ; 0x1083fc000
101682f8c:	add	x4, x4, #0xdc8
101682f90:	bl	0x10008c680
101682f94:	ldr	x5, [sp, #0x150]
101682f98:	str	x2, [x5, #0x18]
101682f9c:	adrp	x27, 44080 ; 0x10c2b2000
101682fa0:	ldr	w6, [x27, #0x360]
101682fa4:	cbz	w6, 0x101682fb4
101682fa8:	ldr	x2, [x5, #0x8]
101682fac:	bl	0x100091de0
101682fb0:	stp	x0, x2, [x25]
101682fb4:	str	x0, [x5, #0x8]
101682fb8:	mov	x2, x5
101682fbc:	mov	x4, x1
101682fc0:	mov	x3, x0
101682fc4:	ldr	x0, [sp, #0x198]
101682fc8:	ldr	x1, [sp, #0xe8]
101682fcc:	str	x4, [x2, #0x10]
101682fd0:	sub	x4, x4, #0x1
101682fd4:	add	x3, x3, x4, lsl #4
101682fd8:	str	x1, [x3, #0x8]
101682fdc:	adrp	x27, 44080 ; 0x10c2b2000
101682fe0:	ldr	w4, [x27, #0x360]
101682fe4:	cbz	w4, 0x101682ff4
101682fe8:	ldr	x4, [x3]
101682fec:	bl	0x100091de0
101682ff0:	stp	x0, x4, [x25]
101682ff4:	str	x0, [x3]
101682ff8:	b	0x101682df4
101682ffc:	stp	xzr, xzr, [sp, #0x180]
101683000:	ldr	x0, [sp, #0x100]
101683004:	ldr	x1, [sp, #0x80]
101683008:	bl	0x100086fc0
10168300c:	adrp	x2, 28025 ; 0x1083fc000
101683010:	add	x2, x2, #0xdc8
101683014:	stp	x2, x0, [sp, #0x180]
101683018:	adrp	x0, 7453 ; 0x1033a0000
10168301c:	add	x0, x0, #0x9c1
101683020:	orr	x1, xzr, #0xe
101683024:	add	x2, sp, #0x180
101683028:	orr	x3, xzr, #0x1
10168302c:	mov	x4, x3
101683030:	bl	0x100112000
101683034:	ldr	x2, [sp, #0x150]
101683038:	ldp	x3, x4, [x2, #0x38]
10168303c:	ldr	x5, [x2, #0x48]
101683040:	add	x4, x4, #0x1
101683044:	cmp	x5, x4
101683048:	b.hs	0x1016830a8
10168304c:	str	x1, [sp, #0xe8]
101683050:	str	x0, [sp, #0x198]
101683054:	mov	x0, x3
101683058:	mov	x1, x4
10168305c:	mov	x2, x5
101683060:	orr	x3, xzr, #0x1
101683064:	adrp	x4, 28025 ; 0x1083fc000
101683068:	add	x4, x4, #0xdc8
10168306c:	bl	0x10008c680
101683070:	ldr	x5, [sp, #0x150]
101683074:	str	x2, [x5, #0x48]
101683078:	adrp	x27, 44079 ; 0x10c2b2000
10168307c:	ldr	w6, [x27, #0x360]
101683080:	cbz	w6, 0x101683090
101683084:	ldr	x2, [x5, #0x38]
101683088:	bl	0x100091de0
10168308c:	stp	x0, x2, [x25]
101683090:	str	x0, [x5, #0x38]
101683094:	mov	x2, x5
101683098:	mov	x4, x1
10168309c:	mov	x3, x0
1016830a0:	ldr	x0, [sp, #0x198]
1016830a4:	ldr	x1, [sp, #0xe8]
1016830a8:	str	x4, [x2, #0x40]
1016830ac:	sub	x4, x4, #0x1
1016830b0:	add	x3, x3, x4, lsl #4
1016830b4:	str	x1, [x3, #0x8]
1016830b8:	adrp	x27, 44079 ; 0x10c2b2000
1016830bc:	ldr	w4, [x27, #0x360]
1016830c0:	cbz	w4, 0x1016830d0
1016830c4:	ldr	x4, [x3]
1016830c8:	bl	0x100091de0
1016830cc:	stp	x0, x4, [x25]
1016830d0:	str	x0, [x3]
1016830d4:	b	0x101682df4
1016830d8:	mov	x0, xzr
1016830dc:	mov	x1, xzr
1016830e0:	ldp	x29, x30, [sp, #-0x8]
1016830e4:	add	sp, sp, #0x290
1016830e8:	ret
1016830ec:	add	x6, x6, #0x10
1016830f0:	sub	x7, x7, #0x1
1016830f4:	mov	x2, x15
1016830f8:	cmp	x7, #0x0
1016830fc:	b.le	0x1016832c4
101683100:	str	x1, [sp, #0x130]
101683104:	str	x7, [sp, #0xf0]
101683108:	str	x2, [sp, #0xb0]
10168310c:	str	x0, [sp, #0xd0]
101683110:	strb	w12, [sp, #0x5b]
101683114:	str	x6, [sp, #0x1a0]
101683118:	ldp	x13, x14, [x6]
10168311c:	str	x14, [sp, #0x90]
101683120:	str	x13, [sp, #0x110]
101683124:	mov	x3, x2
101683128:	mov	x2, xzr
10168312c:	b	0x101683134
101683130:	add	x2, x2, #0x1
101683134:	cmp	x2, #0x2
101683138:	b.ge	0x1016831f4
10168313c:	add	x15, sp, #0x248
101683140:	add	x16, x15, x2, lsl #4
101683144:	ldp	x16, x17, [x16]
101683148:	cmp	x17, x14
10168314c:	b.ne	0x101683130
101683150:	str	x2, [sp, #0x68]
101683154:	mov	x0, x13
101683158:	mov	x1, x16
10168315c:	mov	x2, x14
101683160:	bl	0x10000c320
101683164:	tbnz	w0, #0x0, 0x1016831b0
101683168:	ldr	x0, [sp, #0xd0]
10168316c:	ldr	x1, [sp, #0x130]
101683170:	ldr	x2, [sp, #0x68]
101683174:	ldr	x3, [sp, #0xb0]
101683178:	ldr	x5, [sp, #0x150]
10168317c:	ldr	x6, [sp, #0x1a0]
101683180:	ldr	x7, [sp, #0xf0]
101683184:	adrp	x8, 7407 ; 0x103372000
101683188:	add	x8, x8, #0x9b7
10168318c:	orr	x9, xzr, #0xc
101683190:	adrp	x10, 7431 ; 0x10338a000
101683194:	add	x10, x10, #0x3ba
101683198:	mov	x11, #0xd
10168319c:	ldrb	w12, [sp, #0x5b]
1016831a0:	ldr	x13, [sp, #0x110]
1016831a4:	ldr	x14, [sp, #0x90]
1016831a8:	add	x15, sp, #0x248
1016831ac:	b	0x101683130
1016831b0:	ldr	x0, [sp, #0xd0]
1016831b4:	ldr	x1, [sp, #0x130]
1016831b8:	ldr	x3, [sp, #0xb0]
1016831bc:	ldr	x5, [sp, #0x150]
1016831c0:	ldr	x6, [sp, #0x1a0]
1016831c4:	ldr	x7, [sp, #0xf0]
1016831c8:	adrp	x8, 7407 ; 0x103372000
1016831cc:	add	x8, x8, #0x9b7
1016831d0:	orr	x9, xzr, #0xc
1016831d4:	adrp	x10, 7431 ; 0x10338a000
1016831d8:	add	x10, x10, #0x3ba
1016831dc:	mov	x11, #0xd
1016831e0:	ldrb	w12, [sp, #0x5b]
1016831e4:	ldr	x13, [sp, #0x110]
1016831e8:	ldr	x14, [sp, #0x90]
1016831ec:	ldr	x2, [sp, #0x68]
1016831f0:	b	0x1016831f8
1016831f4:	mov	x2, #-0x1
1016831f8:	tbnz	x2, #0x3f, 0x101683204
1016831fc:	mov	x15, x3
101683200:	b	0x1016830ec
101683204:	add	x15, x3, #0x1
101683208:	cmp	x0, x15
10168320c:	b.hs	0x101683290
101683210:	cmp	x15, #0x2
101683214:	b.gt	0x101683238
101683218:	tbnz	w12, #0x0, 0x101683238
10168321c:	cbnz	x3, 0x101683238
101683220:	add	x1, sp, #0x1c8
101683224:	stp	xzr, xzr, [x1]
101683228:	stp	xzr, xzr, [x1, #0x10]
10168322c:	orr	x0, xzr, #0x2
101683230:	orr	x12, xzr, #0x1
101683234:	b	0x101683290
101683238:	mov	x2, x0
10168323c:	orr	x3, xzr, #0x1
101683240:	adrp	x4, 28025 ; 0x1083fc000
101683244:	add	x4, x4, #0xdc8
101683248:	mov	x0, x1
10168324c:	mov	x1, x15
101683250:	bl	0x10008c680
101683254:	ldr	x5, [sp, #0x150]
101683258:	ldr	x6, [sp, #0x1a0]
10168325c:	ldr	x7, [sp, #0xf0]
101683260:	adrp	x8, 7407 ; 0x103372000
101683264:	add	x8, x8, #0x9b7
101683268:	orr	x9, xzr, #0xc
10168326c:	adrp	x10, 7431 ; 0x10338a000
101683270:	add	x10, x10, #0x3ba
101683274:	mov	x11, #0xd
101683278:	ldr	x13, [sp, #0x110]
10168327c:	ldr	x14, [sp, #0x90]
101683280:	mov	x15, x1
101683284:	mov	x1, x0
101683288:	mov	x0, x2
10168328c:	ldrb	w12, [sp, #0x5b]
101683290:	sub	x16, x15, #0x1
101683294:	add	x16, x1, x16, lsl #4
101683298:	str	x14, [x16, #0x8]
10168329c:	adrp	x27, 44079 ; 0x10c2b2000
1016832a0:	ldr	w14, [x27, #0x360]
1016832a4:	cbz	w14, 0x1016832bc
1016832a8:	str	x16, [sp, #0x190]
1016832ac:	ldr	x14, [x16]
1016832b0:	bl	0x100091de0
1016832b4:	stp	x13, x14, [x25]
1016832b8:	ldr	x16, [sp, #0x190]
1016832bc:	str	x13, [x16]
1016832c0:	b	0x1016830ec
1016832c4:	add	x6, sp, #0x290
1016832c8:	mov	x7, sp
1016832cc:	sub	x6, x6, x7
1016832d0:	mov	x12, x1
1016832d4:	sub	x12, x12, x7
1016832d8:	cmp	x12, x6
1016832dc:	b.hs	0x10168331c
1016832e0:	adrp	x0, 28025 ; 0x1083fc000
1016832e4:	add	x0, x0, #0xdc8
1016832e8:	bl	0x100068870
1016832ec:	ldr	x5, [sp, #0x150]
1016832f0:	mov	x7, sp
1016832f4:	adrp	x8, 7407 ; 0x103372000
1016832f8:	add	x8, x8, #0x9b7
1016832fc:	orr	x9, xzr, #0xc
101683300:	adrp	x10, 7431 ; 0x10338a000
101683304:	add	x10, x10, #0x3ba
101683308:	mov	x11, #0xd
10168330c:	mov	x3, x2
101683310:	mov	x2, x1
101683314:	mov	x1, x0
101683318:	mov	x0, x3
10168331c:	stp	x2, x0, [x5, #0x10]
101683320:	adrp	x27, 44079 ; 0x10c2b2000
101683324:	ldr	w6, [x27, #0x360]
101683328:	cbz	w6, 0x101683338
10168332c:	ldr	x6, [x5, #0x8]
101683330:	bl	0x100091de0
101683334:	stp	x1, x6, [x25]
101683338:	str	x1, [x5, #0x8]
10168333c:	ldr	x5, [sp, #0x158]
101683340:	ldp	x6, x12, [x5, #0x8]
101683344:	add	x27, sp, #0x228
101683348:	stp	x8, x9, [x27]
10168334c:	add	x27, sp, #0x238
101683350:	stp	x10, x11, [x27]
101683354:	mov	x2, xzr
101683358:	mov	x8, xzr
10168335c:	mov	x1, xzr
101683360:	mov	x0, xzr
101683364:	b	0x101683374
101683368:	add	x6, x6, #0x10
10168336c:	sub	x12, x12, #0x1
101683370:	mov	x0, x11
101683374:	cmp	x12, #0x0
101683378:	b.le	0x1016834f0
10168337c:	str	x12, [sp, #0xf0]
101683380:	str	x2, [sp, #0xc8]
101683384:	str	x0, [sp, #0xa8]
101683388:	str	x1, [sp, #0x128]
10168338c:	strb	w8, [sp, #0x5b]
101683390:	str	x6, [sp, #0x1a0]
101683394:	ldp	x9, x10, [x6]
101683398:	str	x10, [sp, #0x88]
10168339c:	str	x9, [sp, #0x108]
1016833a0:	mov	x11, xzr
1016833a4:	b	0x1016833ac
1016833a8:	add	x11, x11, #0x1
1016833ac:	cmp	x11, #0x2
1016833b0:	b.ge	0x101683444
1016833b4:	add	x13, sp, #0x228
1016833b8:	add	x14, x13, x11, lsl #4
1016833bc:	ldp	x14, x15, [x14]
1016833c0:	cmp	x15, x10
1016833c4:	b.ne	0x1016833a8
1016833c8:	str	x11, [sp, #0x60]
1016833cc:	mov	x0, x9
1016833d0:	mov	x1, x14
1016833d4:	mov	x2, x10
1016833d8:	bl	0x10000c320
1016833dc:	tbnz	w0, #0x0, 0x101683414
1016833e0:	ldr	x0, [sp, #0xa8]
1016833e4:	ldr	x1, [sp, #0x128]
1016833e8:	ldr	x2, [sp, #0xc8]
1016833ec:	ldr	x5, [sp, #0x158]
1016833f0:	ldr	x6, [sp, #0x1a0]
1016833f4:	mov	x7, sp
1016833f8:	ldrb	w8, [sp, #0x5b]
1016833fc:	ldr	x9, [sp, #0x108]
101683400:	ldr	x10, [sp, #0x88]
101683404:	ldr	x11, [sp, #0x60]
101683408:	ldr	x12, [sp, #0xf0]
10168340c:	add	x13, sp, #0x228
101683410:	b	0x1016833a8
101683414:	ldr	x0, [sp, #0xa8]
101683418:	ldr	x1, [sp, #0x128]
10168341c:	ldr	x2, [sp, #0xc8]
101683420:	ldr	x5, [sp, #0x158]
101683424:	ldr	x6, [sp, #0x1a0]
101683428:	mov	x7, sp
10168342c:	ldrb	w8, [sp, #0x5b]
101683430:	ldr	x9, [sp, #0x108]
101683434:	ldr	x10, [sp, #0x88]
101683438:	ldr	x12, [sp, #0xf0]
10168343c:	ldr	x3, [sp, #0x60]
101683440:	b	0x101683448
101683444:	mov	x3, #-0x1
101683448:	tbnz	x3, #0x3f, 0x101683454
10168344c:	mov	x11, x0
101683450:	b	0x101683368
101683454:	add	x11, x0, #0x1
101683458:	cmp	x2, x11
10168345c:	b.hs	0x1016834c4
101683460:	cmp	x11, #0x2
101683464:	b.gt	0x101683488
101683468:	tbnz	w8, #0x0, 0x101683488
10168346c:	cbnz	x0, 0x101683488
101683470:	add	x1, sp, #0x1a8
101683474:	stp	xzr, xzr, [x1]
101683478:	stp	xzr, xzr, [x1, #0x10]
10168347c:	orr	x2, xzr, #0x2
101683480:	orr	x8, xzr, #0x1
101683484:	b	0x1016834c4
101683488:	mov	x0, x1
10168348c:	mov	x1, x11
101683490:	orr	x3, xzr, #0x1
101683494:	adrp	x4, 28025 ; 0x1083fc000
101683498:	add	x4, x4, #0xdc8
10168349c:	bl	0x10008c680
1016834a0:	ldr	x5, [sp, #0x158]
1016834a4:	ldr	x6, [sp, #0x1a0]
1016834a8:	mov	x7, sp
1016834ac:	ldr	x9, [sp, #0x108]
1016834b0:	ldr	x10, [sp, #0x88]
1016834b4:	ldr	x12, [sp, #0xf0]
1016834b8:	mov	x11, x1
1016834bc:	mov	x1, x0
1016834c0:	ldrb	w8, [sp, #0x5b]
1016834c4:	sub	x13, x11, #0x1
1016834c8:	add	x13, x1, x13, lsl #4
1016834cc:	str	x10, [x13, #0x8]
1016834d0:	adrp	x27, 44079 ; 0x10c2b2000
1016834d4:	ldr	w10, [x27, #0x360]
1016834d8:	cbz	w10, 0x1016834e8
1016834dc:	ldr	x10, [x13]
1016834e0:	bl	0x100091de0
1016834e4:	stp	x9, x10, [x25]
1016834e8:	str	x9, [x13]
1016834ec:	b	0x101683368
1016834f0:	add	x3, sp, #0x290
1016834f4:	sub	x3, x3, x7
1016834f8:	mov	x4, x1
1016834fc:	sub	x4, x4, x7
101683500:	cmp	x4, x3
101683504:	b.hs	0x101683528
101683508:	mov	x2, x0
10168350c:	adrp	x0, 28025 ; 0x1083fc000
101683510:	add	x0, x0, #0xdc8
101683514:	bl	0x100068870
101683518:	ldr	x5, [sp, #0x158]
10168351c:	mov	x3, x0
101683520:	mov	x0, x1
101683524:	mov	x1, x3
101683528:	stp	x0, x2, [x5, #0x10]
10168352c:	adrp	x27, 44079 ; 0x10c2b2000
101683530:	ldr	w2, [x27, #0x360]
101683534:	cbz	w2, 0x101683544
101683538:	ldr	x2, [x5, #0x8]
10168353c:	bl	0x100091de0
101683540:	stp	x1, x2, [x25]
101683544:	str	x1, [x5, #0x8]
101683548:	ldr	x2, [sp, #0xf8]
10168354c:	ldrsw	x3, [x2, #0x108]
101683550:	nop
101683554:	nop
101683558:	cmp	w3, #0x1
10168355c:	b.eq	0x101683574
101683560:	cbnz	w3, 0x10168357c
101683564:	ldr	x3, [x2, #0x170]
101683568:	cbz	x3, 0x10168357c
10168356c:	ldrb	w3, [x3]
101683570:	tbz	w3, #0x0, 0x10168357c
101683574:	orr	x3, xzr, #0x2
101683578:	str	w3, [x2, #0x108]
10168357c:	ldr	x3, [x2, #0x170]
101683580:	cbz	x3, 0x1016830d8
101683584:	ldrb	w3, [x3]
101683588:	tbz	w3, #0x0, 0x1016830d8
10168358c:	adrp	x0, 28026 ; 0x1083fd000
101683590:	add	x0, x0, #0x1c8
101683594:	bl	0x100021410
101683598:	adrp	x27, 44079 ; 0x10c2b2000
10168359c:	ldr	w1, [x27, #0x360]
1016835a0:	cbnz	w1, 0x1016835ac
1016835a4:	ldr	x2, [sp, #0xf8]
1016835a8:	b	0x1016835bc
1016835ac:	ldr	x2, [sp, #0xf8]
1016835b0:	ldr	x3, [x2, #0x170]
1016835b4:	bl	0x100091de0
1016835b8:	stp	x0, x3, [x25]
1016835bc:	str	x0, [x2, #0x170]
1016835c0:	b	0x1016830d8
1016835c4:	stp	x0, x1, [sp, #0x8]
1016835c8:	stp	x2, x3, [sp, #0x18]
1016835cc:	stp	x4, x5, [sp, #0x28]
1016835d0:	stp	x6, x7, [sp, #0x38]
1016835d4:	stp	x8, x9, [sp, #0x48]
1016835d8:	mov	x3, x30
1016835dc:	bl	0x10008fe50
1016835e0:	ldp	x0, x1, [sp, #0x8]
1016835e4:	ldp	x2, x3, [sp, #0x18]
1016835e8:	ldp	x4, x5, [sp, #0x28]
1016835ec:	ldp	x6, x7, [sp, #0x38]
1016835f0:	ldp	x8, x9, [sp, #0x48]
1016835f4:	b	0x101682710
1016835f8:	udf	#0x0
1016835fc:	udf	#0x0

# ====== 0x101683600  google3/third_party/jetski/admin_controls/admincontrols.requireReviewTerminalGrants ======
101683600:	ldr	x16, [x28, #0x10]
101683604:	sub	x17, sp, #0x40
101683608:	cmp	x17, x16
10168360c:	b.ls	0x1016837b4
101683610:	str	x30, [sp, #-0xc0]!
101683614:	stur	x29, [sp, #-0x8]
101683618:	sub	x29, sp, #0x8
10168361c:	str	x0, [sp, #0xc8]
101683620:	bl	0x1016837d0
101683624:	ldr	x1, [sp, #0xc8]
101683628:	ldr	x2, [x1, #0x10]
10168362c:	ldp	x0, x3, [x2, #0x38]
101683630:	ldr	x2, [x2, #0x48]
101683634:	adrp	x4, 7357 ; 0x103340000
101683638:	add	x4, x4, #0x312
10168363c:	mov	x5, #0xa
101683640:	stp	x4, x5, [sp, #0x98]
101683644:	adrp	x4, 7453 ; 0x1033a0000
101683648:	add	x4, x4, #0x9b3
10168364c:	orr	x5, xzr, #0xe
101683650:	stp	x4, x5, [sp, #0xa8]
101683654:	add	x4, sp, #0x98
101683658:	mov	x5, xzr
10168365c:	b	0x10168366c
101683660:	add	x4, x4, #0x10
101683664:	add	x5, x5, #0x1
101683668:	mov	x3, x8
10168366c:	cmp	x5, #0x2
101683670:	b.ge	0x101683784
101683674:	stp	x5, x0, [sp, #0x78]
101683678:	stp	x3, x2, [sp, #0x60]
10168367c:	str	x4, [sp, #0x90]
101683680:	ldp	x6, x7, [x4]
101683684:	str	x7, [sp, #0x70]
101683688:	str	x6, [sp, #0x88]
10168368c:	mov	x8, xzr
101683690:	b	0x101683698
101683694:	add	x8, x8, #0x1
101683698:	cmp	x8, x3
10168369c:	b.ge	0x101683710
1016836a0:	add	x9, x0, x8, lsl #4
1016836a4:	ldp	x9, x10, [x9]
1016836a8:	cmp	x10, x7
1016836ac:	b.ne	0x101683694
1016836b0:	str	x8, [sp, #0x58]
1016836b4:	mov	x0, x6
1016836b8:	mov	x1, x9
1016836bc:	mov	x2, x7
1016836c0:	bl	0x10000c320
1016836c4:	tbnz	w0, #0x0, 0x1016836ec
1016836c8:	ldr	x0, [sp, #0x80]
1016836cc:	ldr	x1, [sp, #0xc8]
1016836d0:	ldp	x3, x2, [sp, #0x60]
1016836d4:	ldr	x4, [sp, #0x90]
1016836d8:	ldr	x5, [sp, #0x78]
1016836dc:	ldr	x6, [sp, #0x88]
1016836e0:	ldr	x7, [sp, #0x70]
1016836e4:	ldr	x8, [sp, #0x58]
1016836e8:	b	0x101683694
1016836ec:	ldr	x0, [sp, #0x80]
1016836f0:	ldr	x1, [sp, #0xc8]
1016836f4:	ldp	x3, x2, [sp, #0x60]
1016836f8:	ldr	x4, [sp, #0x90]
1016836fc:	ldr	x5, [sp, #0x78]
101683700:	ldr	x6, [sp, #0x88]
101683704:	ldr	x7, [sp, #0x70]
101683708:	ldr	x8, [sp, #0x58]
10168370c:	b	0x101683714
101683710:	mov	x8, #-0x1
101683714:	tbnz	x8, #0x3f, 0x101683720
101683718:	mov	x8, x3
10168371c:	b	0x101683660
101683720:	add	x8, x3, #0x1
101683724:	cmp	x2, x8
101683728:	b.hs	0x101683758
10168372c:	mov	x1, x8
101683730:	orr	x3, xzr, #0x1
101683734:	adrp	x4, 28025 ; 0x1083fc000
101683738:	add	x4, x4, #0xdc8
10168373c:	bl	0x10008c680
101683740:	ldr	x4, [sp, #0x90]
101683744:	ldr	x5, [sp, #0x78]
101683748:	ldr	x6, [sp, #0x88]
10168374c:	ldr	x7, [sp, #0x70]
101683750:	mov	x8, x1
101683754:	ldr	x1, [sp, #0xc8]
101683758:	sub	x9, x8, #0x1
10168375c:	add	x9, x0, x9, lsl #4
101683760:	str	x7, [x9, #0x8]
101683764:	adrp	x27, 44079 ; 0x10c2b2000
101683768:	ldr	w7, [x27, #0x360]
10168376c:	cbz	w7, 0x10168377c
101683770:	ldr	x7, [x9]
101683774:	bl	0x100091de0
101683778:	stp	x6, x7, [x25]
10168377c:	str	x6, [x9]
101683780:	b	0x101683660
101683784:	ldr	x1, [x1, #0x10]
101683788:	stp	x3, x2, [x1, #0x40]
10168378c:	adrp	x27, 44079 ; 0x10c2b2000
101683790:	ldr	w2, [x27, #0x360]
101683794:	cbz	w2, 0x1016837a4
101683798:	ldr	x2, [x1, #0x38]
10168379c:	bl	0x100091de0
1016837a0:	stp	x0, x2, [x25]
1016837a4:	str	x0, [x1, #0x38]
1016837a8:	ldur	x29, [sp, #-0x8]
1016837ac:	ldr	x30, [sp], #0xc0
1016837b0:	ret
1016837b4:	str	x0, [sp, #0x8]
1016837b8:	mov	x3, x30
1016837bc:	bl	0x10008fe50
1016837c0:	ldr	x0, [sp, #0x8]
1016837c4:	b	0x101683600
1016837c8:	udf	#0x0
1016837cc:	udf	#0x0

# ====== 0x1016837d0  google3/third_party/jetski/admin_controls/admincontrols.defaultAskTerminalGrants ======
1016837d0:	ldr	x16, [x28, #0x10]
1016837d4:	sub	x17, sp, #0xe0
1016837d8:	cmp	x17, x16
1016837dc:	b.ls	0x101683d88
1016837e0:	sub	x20, sp, #0x160
1016837e4:	stp	x29, x30, [x20, #-0x8]
1016837e8:	mov	sp, x20
1016837ec:	sub	x29, sp, #0x8
1016837f0:	str	x0, [sp, #0x168]
1016837f4:	adrp	x5, 7357 ; 0x103340000
1016837f8:	add	x5, x5, #0x312
1016837fc:	mov	x6, #0xa
101683800:	stp	x5, x6, [sp, #0x130]
101683804:	adrp	x5, 7453 ; 0x1033a0000
101683808:	add	x5, x5, #0x9b3
10168380c:	orr	x6, xzr, #0xe
101683810:	stp	x5, x6, [sp, #0x140]
101683814:	ldr	x5, [x0, #0x10]
101683818:	ldp	x5, x6, [x5, #0x8]
10168381c:	mov	x7, xzr
101683820:	mov	x8, xzr
101683824:	mov	x9, xzr
101683828:	mov	x1, xzr
10168382c:	b	0x10168383c
101683830:	add	x5, x5, #0x10
101683834:	sub	x6, x6, #0x1
101683838:	mov	x7, x11
10168383c:	cmp	x6, #0x0
101683840:	b.le	0x1016839b0
101683844:	str	x6, [sp, #0xb8]
101683848:	str	x9, [sp, #0xe0]
10168384c:	str	x7, [sp, #0x90]
101683850:	str	x1, [sp, #0xa0]
101683854:	strb	w8, [sp, #0x57]
101683858:	str	x5, [sp, #0x150]
10168385c:	ldp	x10, x2, [x5]
101683860:	str	x2, [sp, #0x70]
101683864:	str	x10, [sp, #0xc8]
101683868:	mov	x11, xzr
10168386c:	b	0x101683874
101683870:	add	x11, x11, #0x1
101683874:	cmp	x11, #0x2
101683878:	b.ge	0x101683900
10168387c:	add	x12, sp, #0x130
101683880:	add	x13, x12, x11, lsl #4
101683884:	ldp	x13, x14, [x13]
101683888:	cmp	x14, x2
10168388c:	b.ne	0x101683870
101683890:	str	x11, [sp, #0x60]
101683894:	mov	x0, x10
101683898:	mov	x1, x13
10168389c:	bl	0x10000c320
1016838a0:	tbnz	w0, #0x0, 0x1016838d4
1016838a4:	ldr	x0, [sp, #0x168]
1016838a8:	ldr	x1, [sp, #0xa0]
1016838ac:	ldr	x2, [sp, #0x70]
1016838b0:	ldr	x5, [sp, #0x150]
1016838b4:	ldr	x6, [sp, #0xb8]
1016838b8:	ldr	x7, [sp, #0x90]
1016838bc:	ldrb	w8, [sp, #0x57]
1016838c0:	ldr	x9, [sp, #0xe0]
1016838c4:	ldr	x10, [sp, #0xc8]
1016838c8:	ldr	x11, [sp, #0x60]
1016838cc:	add	x12, sp, #0x130
1016838d0:	b	0x101683870
1016838d4:	ldr	x0, [sp, #0x168]
1016838d8:	ldr	x1, [sp, #0xa0]
1016838dc:	ldr	x2, [sp, #0x70]
1016838e0:	ldr	x5, [sp, #0x150]
1016838e4:	ldr	x6, [sp, #0xb8]
1016838e8:	ldr	x7, [sp, #0x90]
1016838ec:	ldrb	w8, [sp, #0x57]
1016838f0:	ldr	x9, [sp, #0xe0]
1016838f4:	ldr	x10, [sp, #0xc8]
1016838f8:	ldr	x3, [sp, #0x60]
1016838fc:	b	0x101683904
101683900:	mov	x3, #-0x1
101683904:	tbnz	x3, #0x3f, 0x101683910
101683908:	mov	x11, x7
10168390c:	b	0x101683830
101683910:	add	x11, x7, #0x1
101683914:	cmp	x1, x11
101683918:	b.hs	0x101683984
10168391c:	cmp	x11, #0x2
101683920:	b.gt	0x101683944
101683924:	tbnz	w8, #0x0, 0x101683944
101683928:	cbnz	x7, 0x101683944
10168392c:	add	x9, sp, #0x110
101683930:	stp	xzr, xzr, [x9]
101683934:	stp	xzr, xzr, [x9, #0x10]
101683938:	orr	x1, xzr, #0x2
10168393c:	orr	x8, xzr, #0x1
101683940:	b	0x101683984
101683944:	mov	x0, x9
101683948:	mov	x2, x1
10168394c:	orr	x3, xzr, #0x1
101683950:	adrp	x4, 28025 ; 0x1083fc000
101683954:	add	x4, x4, #0xdc8
101683958:	mov	x1, x11
10168395c:	bl	0x10008c680
101683960:	ldr	x5, [sp, #0x150]
101683964:	ldr	x6, [sp, #0xb8]
101683968:	ldr	x10, [sp, #0xc8]
10168396c:	mov	x11, x1
101683970:	mov	x9, x0
101683974:	mov	x1, x2
101683978:	ldrb	w8, [sp, #0x57]
10168397c:	ldr	x0, [sp, #0x168]
101683980:	ldr	x2, [sp, #0x70]
101683984:	sub	x7, x11, #0x1
101683988:	add	x7, x9, x7, lsl #4
10168398c:	str	x2, [x7, #0x8]
101683990:	adrp	x27, 44079 ; 0x10c2b2000
101683994:	ldr	w12, [x27, #0x360]
101683998:	cbz	w12, 0x1016839a8
10168399c:	ldr	x12, [x7]
1016839a0:	bl	0x100091de0
1016839a4:	stp	x10, x12, [x25]
1016839a8:	str	x10, [x7]
1016839ac:	b	0x101683830
1016839b0:	add	x5, sp, #0x160
1016839b4:	mov	x6, sp
1016839b8:	sub	x5, x5, x6
1016839bc:	mov	x8, x9
1016839c0:	sub	x9, x9, x6
1016839c4:	cmp	x9, x5
1016839c8:	b.hs	0x1016839f4
1016839cc:	adrp	x0, 28025 ; 0x1083fc000
1016839d0:	add	x0, x0, #0xdc8
1016839d4:	mov	x1, x8
1016839d8:	mov	x2, x7
1016839dc:	bl	0x100068870
1016839e0:	mov	x6, sp
1016839e4:	mov	x7, x1
1016839e8:	mov	x1, x2
1016839ec:	mov	x8, x0
1016839f0:	ldr	x0, [sp, #0x168]
1016839f4:	ldr	x5, [x0, #0x10]
1016839f8:	stp	x7, x1, [x5, #0x10]
1016839fc:	adrp	x27, 44079 ; 0x10c2b2000
101683a00:	ldr	w7, [x27, #0x360]
101683a04:	cbz	w7, 0x101683a14
101683a08:	ldr	x7, [x5, #0x8]
101683a0c:	bl	0x100091de0
101683a10:	stp	x8, x7, [x25]
101683a14:	str	x8, [x5, #0x8]
101683a18:	ldr	x5, [x0, #0x18]
101683a1c:	ldp	x5, x7, [x5, #0x8]
101683a20:	mov	x2, xzr
101683a24:	mov	x8, xzr
101683a28:	mov	x1, xzr
101683a2c:	mov	x3, xzr
101683a30:	b	0x101683a40
101683a34:	add	x5, x5, #0x10
101683a38:	sub	x7, x7, #0x1
101683a3c:	mov	x2, x11
101683a40:	cmp	x7, #0x0
101683a44:	b.le	0x101683bc0
101683a48:	str	x7, [sp, #0xb8]
101683a4c:	str	x1, [sp, #0xd8]
101683a50:	str	x2, [sp, #0x88]
101683a54:	str	x3, [sp, #0x98]
101683a58:	strb	w8, [sp, #0x57]
101683a5c:	str	x5, [sp, #0x150]
101683a60:	ldp	x9, x10, [x5]
101683a64:	str	x10, [sp, #0x68]
101683a68:	str	x9, [sp, #0xc0]
101683a6c:	mov	x11, xzr
101683a70:	b	0x101683a78
101683a74:	add	x11, x11, #0x1
101683a78:	cmp	x11, #0x2
101683a7c:	b.ge	0x101683b10
101683a80:	add	x12, sp, #0x130
101683a84:	add	x13, x12, x11, lsl #4
101683a88:	ldp	x13, x14, [x13]
101683a8c:	cmp	x14, x10
101683a90:	b.ne	0x101683a74
101683a94:	str	x11, [sp, #0x58]
101683a98:	mov	x0, x9
101683a9c:	mov	x1, x13
101683aa0:	mov	x2, x10
101683aa4:	bl	0x10000c320
101683aa8:	tbnz	w0, #0x0, 0x101683ae0
101683aac:	ldr	x0, [sp, #0x168]
101683ab0:	ldr	x1, [sp, #0xd8]
101683ab4:	ldr	x2, [sp, #0x88]
101683ab8:	ldr	x3, [sp, #0x98]
101683abc:	ldr	x5, [sp, #0x150]
101683ac0:	mov	x6, sp
101683ac4:	ldr	x7, [sp, #0xb8]
101683ac8:	ldrb	w8, [sp, #0x57]
101683acc:	ldr	x9, [sp, #0xc0]
101683ad0:	ldr	x10, [sp, #0x68]
101683ad4:	ldr	x11, [sp, #0x58]
101683ad8:	add	x12, sp, #0x130
101683adc:	b	0x101683a74
101683ae0:	ldr	x0, [sp, #0x168]
101683ae4:	ldr	x1, [sp, #0xd8]
101683ae8:	ldr	x2, [sp, #0x88]
101683aec:	ldr	x3, [sp, #0x98]
101683af0:	ldr	x5, [sp, #0x150]
101683af4:	mov	x6, sp
101683af8:	ldr	x7, [sp, #0xb8]
101683afc:	ldrb	w8, [sp, #0x57]
101683b00:	ldr	x9, [sp, #0xc0]
101683b04:	ldr	x10, [sp, #0x68]
101683b08:	ldr	x4, [sp, #0x58]
101683b0c:	b	0x101683b14
101683b10:	mov	x4, #-0x1
101683b14:	tbnz	x4, #0x3f, 0x101683b20
101683b18:	mov	x11, x2
101683b1c:	b	0x101683a34
101683b20:	add	x11, x2, #0x1
101683b24:	cmp	x3, x11
101683b28:	b.hs	0x101683b94
101683b2c:	cmp	x11, #0x2
101683b30:	b.gt	0x101683b54
101683b34:	tbnz	w8, #0x0, 0x101683b54
101683b38:	cbnz	x2, 0x101683b54
101683b3c:	add	x1, sp, #0xf0
101683b40:	stp	xzr, xzr, [x1]
101683b44:	stp	xzr, xzr, [x1, #0x10]
101683b48:	orr	x3, xzr, #0x2
101683b4c:	orr	x8, xzr, #0x1
101683b50:	b	0x101683b94
101683b54:	mov	x0, x1
101683b58:	mov	x1, x11
101683b5c:	mov	x2, x3
101683b60:	orr	x3, xzr, #0x1
101683b64:	adrp	x4, 28025 ; 0x1083fc000
101683b68:	add	x4, x4, #0xdc8
101683b6c:	bl	0x10008c680
101683b70:	ldr	x5, [sp, #0x150]
101683b74:	mov	x6, sp
101683b78:	ldp	x7, x9, [sp, #0xb8]
101683b7c:	ldr	x10, [sp, #0x68]
101683b80:	mov	x11, x1
101683b84:	mov	x1, x0
101683b88:	mov	x3, x2
101683b8c:	ldrb	w8, [sp, #0x57]
101683b90:	ldr	x0, [sp, #0x168]
101683b94:	sub	x2, x11, #0x1
101683b98:	add	x2, x1, x2, lsl #4
101683b9c:	str	x10, [x2, #0x8]
101683ba0:	adrp	x27, 44079 ; 0x10c2b2000
101683ba4:	ldr	w10, [x27, #0x360]
101683ba8:	cbz	w10, 0x101683bb8
101683bac:	ldr	x10, [x2]
101683bb0:	bl	0x100091de0
101683bb4:	stp	x9, x10, [x25]
101683bb8:	str	x9, [x2]
101683bbc:	b	0x101683a34
101683bc0:	add	x5, sp, #0x160
101683bc4:	sub	x5, x5, x6
101683bc8:	mov	x7, x1
101683bcc:	sub	x6, x7, x6
101683bd0:	cmp	x6, x5
101683bd4:	b.hs	0x101683bf4
101683bd8:	adrp	x0, 28025 ; 0x1083fc000
101683bdc:	add	x0, x0, #0xdc8
101683be0:	bl	0x100068870
101683be4:	mov	x3, x2
101683be8:	mov	x2, x1
101683bec:	mov	x1, x0
101683bf0:	ldr	x0, [sp, #0x168]
101683bf4:	ldr	x5, [x0, #0x18]
101683bf8:	stp	x2, x3, [x5, #0x10]
101683bfc:	adrp	x27, 44079 ; 0x10c2b2000
101683c00:	ldr	w6, [x27, #0x360]
101683c04:	cbz	w6, 0x101683c14
101683c08:	ldr	x6, [x5, #0x8]
101683c0c:	bl	0x100091de0
101683c10:	stp	x1, x6, [x25]
101683c14:	str	x1, [x5, #0x8]
101683c18:	ldr	x5, [x0, #0x18]
101683c1c:	ldp	x6, x7, [x5, #0x38]
101683c20:	ldr	x2, [x5, #0x48]
101683c24:	add	x5, sp, #0x130
101683c28:	mov	x8, xzr
101683c2c:	b	0x101683c3c
101683c30:	add	x5, x5, #0x10
101683c34:	add	x8, x8, #0x1
101683c38:	mov	x7, x1
101683c3c:	cmp	x8, #0x2
101683c40:	b.ge	0x101683d58
101683c44:	stp	x7, x2, [sp, #0x78]
101683c48:	str	x8, [sp, #0xb8]
101683c4c:	str	x6, [sp, #0xd0]
101683c50:	str	x5, [sp, #0x150]
101683c54:	ldp	x9, x10, [x5]
101683c58:	str	x10, [sp, #0xb0]
101683c5c:	str	x9, [sp, #0xe8]
101683c60:	mov	x11, xzr
101683c64:	b	0x101683c6c
101683c68:	add	x11, x11, #0x1
101683c6c:	cmp	x11, x7
101683c70:	b.ge	0x101683ce4
101683c74:	add	x12, x6, x11, lsl #4
101683c78:	ldp	x1, x12, [x12]
101683c7c:	cmp	x12, x10
101683c80:	b.ne	0x101683c68
101683c84:	str	x11, [sp, #0xa8]
101683c88:	mov	x0, x9
101683c8c:	mov	x2, x10
101683c90:	bl	0x10000c320
101683c94:	tbnz	w0, #0x0, 0x101683cbc
101683c98:	ldr	x0, [sp, #0x168]
101683c9c:	ldr	x2, [sp, #0x80]
101683ca0:	ldr	x5, [sp, #0x150]
101683ca4:	ldr	x6, [sp, #0xd0]
101683ca8:	ldr	x7, [sp, #0x78]
101683cac:	ldr	x8, [sp, #0xb8]
101683cb0:	ldr	x9, [sp, #0xe8]
101683cb4:	ldp	x11, x10, [sp, #0xa8]
101683cb8:	b	0x101683c68
101683cbc:	ldr	x0, [sp, #0x168]
101683cc0:	ldr	x2, [sp, #0x80]
101683cc4:	ldr	x5, [sp, #0x150]
101683cc8:	ldr	x6, [sp, #0xd0]
101683ccc:	ldr	x7, [sp, #0x78]
101683cd0:	ldr	x8, [sp, #0xb8]
101683cd4:	ldr	x9, [sp, #0xe8]
101683cd8:	ldr	x10, [sp, #0xb0]
101683cdc:	ldr	x1, [sp, #0xa8]
101683ce0:	b	0x101683ce8
101683ce4:	mov	x1, #-0x1
101683ce8:	tbnz	x1, #0x3f, 0x101683cf4
101683cec:	mov	x1, x7
101683cf0:	b	0x101683c30
101683cf4:	add	x1, x7, #0x1
101683cf8:	cmp	x2, x1
101683cfc:	b.hs	0x101683d2c
101683d00:	mov	x0, x6
101683d04:	orr	x3, xzr, #0x1
101683d08:	adrp	x4, 28025 ; 0x1083fc000
101683d0c:	add	x4, x4, #0xdc8
101683d10:	bl	0x10008c680
101683d14:	ldr	x5, [sp, #0x150]
101683d18:	ldr	x8, [sp, #0xb8]
101683d1c:	ldr	x9, [sp, #0xe8]
101683d20:	ldr	x10, [sp, #0xb0]
101683d24:	mov	x6, x0
101683d28:	ldr	x0, [sp, #0x168]
101683d2c:	sub	x7, x1, #0x1
101683d30:	add	x7, x6, x7, lsl #4
101683d34:	str	x10, [x7, #0x8]
101683d38:	adrp	x27, 44079 ; 0x10c2b2000
101683d3c:	ldr	w10, [x27, #0x360]
101683d40:	cbz	w10, 0x101683d50
101683d44:	ldr	x10, [x7]
101683d48:	bl	0x100091de0
101683d4c:	stp	x9, x10, [x25]
101683d50:	str	x9, [x7]
101683d54:	b	0x101683c30
101683d58:	ldr	x0, [x0, #0x18]
101683d5c:	stp	x7, x2, [x0, #0x40]
101683d60:	adrp	x27, 44079 ; 0x10c2b2000
101683d64:	ldr	w1, [x27, #0x360]
101683d68:	cbz	w1, 0x101683d78
101683d6c:	ldr	x1, [x0, #0x38]
101683d70:	bl	0x100091de0
101683d74:	stp	x6, x1, [x25]
101683d78:	str	x6, [x0, #0x38]
101683d7c:	ldp	x29, x30, [sp, #-0x8]
101683d80:	add	sp, sp, #0x160
101683d84:	ret
101683d88:	str	x0, [sp, #0x8]
101683d8c:	mov	x3, x30
101683d90:	bl	0x10008fe50
101683d94:	ldr	x0, [sp, #0x8]
101683d98:	b	0x1016837d0
101683d9c:	udf	#0x0

# ====== 0x101683da0  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).ValidateBrowserActuationURL ======
101683da0:	ldr	x16, [x28, #0x10]
101683da4:	sub	x17, sp, #0x1a0
101683da8:	cmp	x17, x16
101683dac:	b.ls	0x1016840f4
101683db0:	sub	x20, sp, #0x220
101683db4:	stp	x29, x30, [x20, #-0x8]
101683db8:	mov	sp, x20
101683dbc:	sub	x29, sp, #0x8
101683dc0:	str	x1, [sp, #0x230]
101683dc4:	str	x2, [sp, #0x238]
101683dc8:	str	x3, [sp, #0x240]
101683dcc:	str	x5, [sp, #0x250]
101683dd0:	str	x6, [sp, #0x258]
101683dd4:	str	x7, [sp, #0x260]
101683dd8:	cbz	x0, 0x101683e14
101683ddc:	str	x0, [sp, #0x228]
101683de0:	strb	w10, [sp, #0x278]
101683de4:	str	x4, [sp, #0x248]
101683de8:	str	x3, [sp, #0x240]
101683dec:	str	x2, [sp, #0x238]
101683df0:	str	x1, [sp, #0x230]
101683df4:	str	x6, [sp, #0x258]
101683df8:	str	x9, [sp, #0x270]
101683dfc:	str	x8, [sp, #0x268]
101683e00:	str	x7, [sp, #0x260]
101683e04:	str	x5, [sp, #0x250]
101683e08:	ldp	x0, x1, [x0]
101683e0c:	bl	0x101679a80
101683e10:	tbz	w0, #0x0, 0x101683e28
101683e14:	mov	x0, xzr
101683e18:	mov	x1, xzr
101683e1c:	ldp	x29, x30, [sp, #-0x8]
101683e20:	add	sp, sp, #0x220
101683e24:	ret
101683e28:	ldr	x3, [sp, #0x228]
101683e2c:	ldp	x3, x0, [x3]
101683e30:	ldr	x3, [x3, #0x18]
101683e34:	ldr	x1, [sp, #0x230]
101683e38:	ldr	x2, [sp, #0x238]
101683e3c:	blr	x3
101683e40:	cbnz	x1, 0x101683f28
101683e44:	cbz	x0, 0x101683e50
101683e48:	ldr	x16, [x0, #0x28]
101683e4c:	b	0x101683e54
101683e50:	mov	x16, xzr
101683e54:	cbz	x16, 0x101683f14
101683e58:	cbz	x0, 0x101683e64
101683e5c:	ldr	x16, [x0, #0x28]
101683e60:	b	0x101683e68
101683e64:	mov	x16, xzr
101683e68:	cbz	x16, 0x101683ed8
101683e6c:	ldrb	w17, [x16, #0x8]
101683e70:	tbz	w17, #0x0, 0x101683ed8
101683e74:	ldr	x17, [x16, #0x18]
101683e78:	cbz	x17, 0x101683ec4
101683e7c:	str	x16, [sp, #0x120]
101683e80:	add	x17, sp, #0x128
101683e84:	stp	xzr, xzr, [x17]
101683e88:	stp	xzr, xzr, [x17, #0x10]
101683e8c:	stp	xzr, xzr, [x17, #0x20]
101683e90:	stp	xzr, xzr, [x17, #0x30]
101683e94:	stp	xzr, xzr, [x17, #0x40]
101683e98:	stp	xzr, xzr, [x17, #0x50]
101683e9c:	stp	xzr, xzr, [x17, #0x60]
101683ea0:	adrp	x19, 7382 ; 0x103359000
101683ea4:	add	x19, x19, #0x5d2
101683ea8:	mov	x1, #0xb
101683eac:	stp	x19, x1, [sp, #0x128]
101683eb0:	ldr	x0, [sp, #0x240]
101683eb4:	ldr	x20, [sp, #0x248]
101683eb8:	stp	x0, x20, [sp, #0x138]
101683ebc:	ldp	x21, x22, [x16, #0x10]
101683ec0:	b	0x101683f98
101683ec4:	mov	x0, xzr
101683ec8:	mov	x1, xzr
101683ecc:	ldp	x29, x30, [sp, #-0x8]
101683ed0:	add	sp, sp, #0x220
101683ed4:	ret
101683ed8:	orr	x0, xzr, #0x10
101683edc:	adrp	x1, 28581 ; 0x108628000
101683ee0:	add	x1, x1, #0xa78
101683ee4:	orr	x2, xzr, #0x1
101683ee8:	bl	0x100021d10
101683eec:	adrp	x3, 7785 ; 0x1034ec000
101683ef0:	add	x3, x3, #0x32a
101683ef4:	mov	x4, #0x2a
101683ef8:	stp	x3, x4, [x0]
101683efc:	mov	x1, x0
101683f00:	adrp	x0, 30899 ; 0x108f36000
101683f04:	add	x0, x0, #0xfe8
101683f08:	ldp	x29, x30, [sp, #-0x8]
101683f0c:	add	sp, sp, #0x220
101683f10:	ret
101683f14:	mov	x0, xzr
101683f18:	mov	x1, xzr
101683f1c:	ldp	x29, x30, [sp, #-0x8]
101683f20:	add	sp, sp, #0x220
101683f24:	ret
101683f28:	str	x2, [sp, #0x198]
101683f2c:	str	x1, [sp, #0x108]
101683f30:	adrp	x27, 43740 ; 0x10c15f000
101683f34:	add	x27, x27, #0x9e0
101683f38:	ldp	x4, x3, [x27]
101683f3c:	mov	x0, x1
101683f40:	mov	x1, x2
101683f44:	mov	x2, x4
101683f48:	bl	0x100099120
101683f4c:	tbz	w0, #0x0, 0x101683f64
101683f50:	mov	x0, xzr
101683f54:	mov	x1, xzr
101683f58:	ldp	x29, x30, [sp, #-0x8]
101683f5c:	add	sp, sp, #0x220
101683f60:	ret
101683f64:	ldr	x0, [sp, #0x108]
101683f68:	ldr	x1, [sp, #0x198]
101683f6c:	ldp	x29, x30, [sp, #-0x8]
101683f70:	add	sp, sp, #0x220
101683f74:	ret
101683f78:	ldr	x16, [sp, #0x1f0]
101683f7c:	add	x21, x16, #0x10
101683f80:	ldr	x16, [sp, #0x110]
101683f84:	sub	x22, x16, #0x1
101683f88:	mov	x1, #0xb
101683f8c:	add	x17, sp, #0x128
101683f90:	adrp	x19, 7382 ; 0x103359000
101683f94:	add	x19, x19, #0x5d2
101683f98:	cmp	x22, #0x0
101683f9c:	b.le	0x10168403c
101683fa0:	str	x22, [sp, #0x110]
101683fa4:	str	x21, [sp, #0x1f0]
101683fa8:	ldp	x2, x3, [x21]
101683fac:	add	x16, sp, #0x1a0
101683fb0:	stp	xzr, xzr, [x16]
101683fb4:	stp	xzr, xzr, [x16, #0x10]
101683fb8:	stp	xzr, xzr, [x16, #0x20]
101683fbc:	stp	xzr, xzr, [x16, #0x30]
101683fc0:	stp	xzr, xzr, [x16, #0x40]
101683fc4:	stp	x19, x1, [sp, #0x1a0]
101683fc8:	stp	x2, x3, [sp, #0x1b0]
101683fcc:	orr	x4, xzr, #0x2
101683fd0:	str	x4, [sp, #0x1c0]
101683fd4:	ldp	x5, x6, [sp, #0x1c8]
101683fd8:	ldp	x8, x9, [sp, #0x1e0]
101683fdc:	ldr	x0, [sp, #0x1a0]
101683fe0:	ldrsw	x7, [sp, #0x1d8]
101683fe4:	add	x16, sp, #0x8
101683fe8:	ldp	q16, q17, [x17]
101683fec:	stp	q16, q17, [x16]
101683ff0:	ldp	q16, q17, [x17, #0x20]
101683ff4:	stp	q16, q17, [x16, #0x20]
101683ff8:	ldp	q16, q17, [x17, #0x40]
101683ffc:	stp	q16, q17, [x16, #0x40]
101684000:	ldr	q16, [x17, #0x60]
101684004:	str	q16, [x16, #0x60]
101684008:	ldr	x10, [sp, #0x250]
10168400c:	ldr	x11, [sp, #0x258]
101684010:	ldr	x12, [sp, #0x260]
101684014:	ldr	x13, [sp, #0x268]
101684018:	ldr	x14, [sp, #0x270]
10168401c:	ldrb	w15, [sp, #0x278]
101684020:	bl	0x10101dce0
101684024:	tbz	w0, #0x0, 0x101683f78
101684028:	mov	x0, xzr
10168402c:	mov	x1, xzr
101684030:	ldp	x29, x30, [sp, #-0x8]
101684034:	add	sp, sp, #0x220
101684038:	ret
10168403c:	ldr	x2, [sp, #0x120]
101684040:	ldp	x3, x4, [x2, #0x10]
101684044:	str	x4, [sp, #0xf8]
101684048:	str	x3, [sp, #0x118]
10168404c:	ldr	x2, [x2, #0x20]
101684050:	str	x2, [sp, #0x100]
101684054:	add	x2, sp, #0x1f8
101684058:	stp	xzr, xzr, [x2]
10168405c:	stp	xzr, xzr, [x2, #0x10]
101684060:	ldr	x0, [sp, #0x240]
101684064:	ldr	x1, [sp, #0x248]
101684068:	bl	0x100086fc0
10168406c:	adrp	x2, 28024 ; 0x1083fc000
101684070:	add	x2, x2, #0xdc8
101684074:	stp	x2, x0, [sp, #0x1f8]
101684078:	ldr	x0, [sp, #0x118]
10168407c:	ldp	x1, x2, [sp, #0xf8]
101684080:	bl	0x100087060
101684084:	adrp	x2, 26977 ; 0x107fe5000
101684088:	add	x2, x2, #0xa60
10168408c:	add	x27, sp, #0x208
101684090:	stp	x2, x0, [x27]
101684094:	adrp	x0, 7820 ; 0x103510000
101684098:	add	x0, x0, #0xc9
10168409c:	mov	x1, #0x31
1016840a0:	add	x2, sp, #0x1f8
1016840a4:	orr	x3, xzr, #0x2
1016840a8:	mov	x4, x3
1016840ac:	bl	0x10010f4d0
1016840b0:	cbnz	x0, 0x1016840e8
1016840b4:	nop
1016840b8:	orr	x0, xzr, #0x10
1016840bc:	adrp	x1, 28580 ; 0x108628000
1016840c0:	add	x1, x1, #0xa78
1016840c4:	orr	x2, xzr, #0x1
1016840c8:	bl	0x100021d10
1016840cc:	adrp	x3, 7820 ; 0x103510000
1016840d0:	add	x3, x3, #0xc9
1016840d4:	mov	x4, #0x31
1016840d8:	stp	x3, x4, [x0]
1016840dc:	mov	x1, x0
1016840e0:	adrp	x0, 30898 ; 0x108f36000
1016840e4:	add	x0, x0, #0xfe8
1016840e8:	ldp	x29, x30, [sp, #-0x8]
1016840ec:	add	sp, sp, #0x220
1016840f0:	ret
1016840f4:	stp	x0, x1, [sp, #0x8]
1016840f8:	stp	x2, x3, [sp, #0x18]
1016840fc:	stp	x4, x5, [sp, #0x28]
101684100:	stp	x6, x7, [sp, #0x38]
101684104:	stp	x8, x9, [sp, #0x48]
101684108:	strb	w10, [sp, #0x58]
10168410c:	mov	x3, x30
101684110:	bl	0x10008fe50
101684114:	ldp	x0, x1, [sp, #0x8]
101684118:	ldp	x2, x3, [sp, #0x18]
10168411c:	ldp	x4, x5, [sp, #0x28]
101684120:	ldp	x6, x7, [sp, #0x38]
101684124:	ldp	x8, x9, [sp, #0x48]
101684128:	ldrb	w10, [sp, #0x58]
10168412c:	b	0x101683da0

# ====== 0x101684130  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).IsURLAdminBlocked ======
101684130:	ldr	x16, [x28, #0x10]
101684134:	cmp	sp, x16
101684138:	b.ls	0x101684170
10168413c:	str	x30, [sp, #-0x70]!
101684140:	stur	x29, [sp, #-0x8]
101684144:	sub	x29, sp, #0x8
101684148:	stp	x1, x2, [sp, #0x80]
10168414c:	str	x3, [sp, #0x90]
101684150:	stp	x5, x6, [sp, #0xa0]
101684154:	str	x7, [sp, #0xb0]
101684158:	bl	0x101683da0
10168415c:	cmp	x0, #0x0
101684160:	cset	x0, ne
101684164:	ldur	x29, [sp, #-0x8]
101684168:	ldr	x30, [sp], #0x70
10168416c:	ret
101684170:	stp	x0, x1, [sp, #0x8]
101684174:	stp	x2, x3, [sp, #0x18]
101684178:	stp	x4, x5, [sp, #0x28]
10168417c:	stp	x6, x7, [sp, #0x38]
101684180:	stp	x8, x9, [sp, #0x48]
101684184:	strb	w10, [sp, #0x58]
101684188:	mov	x3, x30
10168418c:	bl	0x10008fe50
101684190:	ldp	x0, x1, [sp, #0x8]
101684194:	ldp	x2, x3, [sp, #0x18]
101684198:	ldp	x4, x5, [sp, #0x28]
10168419c:	ldp	x6, x7, [sp, #0x38]
1016841a0:	ldp	x8, x9, [sp, #0x48]
1016841a4:	ldrb	w10, [sp, #0x58]
1016841a8:	b	0x101684130
1016841ac:	udf	#0x0

# ====== 0x1016841b0  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).IsBrowserDisabled ======
1016841b0:	ldr	x16, [x28, #0x10]
1016841b4:	cmp	sp, x16
1016841b8:	b.ls	0x101684270
1016841bc:	str	x30, [sp, #-0x30]!
1016841c0:	stur	x29, [sp, #-0x8]
1016841c4:	sub	x29, sp, #0x8
1016841c8:	stp	x1, x2, [sp, #0x40]
1016841cc:	cbz	x0, 0x1016841e4
1016841d0:	stp	x0, x1, [sp, #0x38]
1016841d4:	str	x2, [sp, #0x48]
1016841d8:	ldp	x0, x1, [x0]
1016841dc:	bl	0x101679a80
1016841e0:	tbz	w0, #0x0, 0x1016841f4
1016841e4:	mov	x0, xzr
1016841e8:	ldur	x29, [sp, #-0x8]
1016841ec:	ldr	x30, [sp], #0x30
1016841f0:	ret
1016841f4:	ldr	x3, [sp, #0x38]
1016841f8:	ldp	x3, x0, [x3]
1016841fc:	ldr	x3, [x3, #0x18]
101684200:	ldp	x1, x2, [sp, #0x40]
101684204:	blr	x3
101684208:	cbnz	x1, 0x101684260
10168420c:	cbz	x0, 0x101684218
101684210:	ldr	x1, [x0, #0x28]
101684214:	b	0x10168421c
101684218:	mov	x1, xzr
10168421c:	cbz	x1, 0x101684250
101684220:	cbz	x0, 0x10168422c
101684224:	ldr	x1, [x0, #0x28]
101684228:	b	0x101684230
10168422c:	mov	x1, xzr
101684230:	cbz	x1, 0x10168423c
101684234:	ldrb	w1, [x1, #0x8]
101684238:	b	0x101684240
10168423c:	mov	x1, xzr
101684240:	eor	x0, x1, #0x1
101684244:	ldur	x29, [sp, #-0x8]
101684248:	ldr	x30, [sp], #0x30
10168424c:	ret
101684250:	mov	x0, xzr
101684254:	ldur	x29, [sp, #-0x8]
101684258:	ldr	x30, [sp], #0x30
10168425c:	ret
101684260:	orr	x0, xzr, #0x1
101684264:	ldur	x29, [sp, #-0x8]
101684268:	ldr	x30, [sp], #0x30
10168426c:	ret
101684270:	stp	x0, x1, [sp, #0x8]
101684274:	str	x2, [sp, #0x18]
101684278:	mov	x3, x30
10168427c:	bl	0x10008fe50
101684280:	ldp	x0, x1, [sp, #0x8]
101684284:	ldr	x2, [sp, #0x18]
101684288:	b	0x1016841b0
10168428c:	udf	#0x0

# ====== 0x101684290  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).overrideBrowserSettings ======
101684290:	ldr	x16, [x28, #0x10]
101684294:	sub	x17, sp, #0xb0
101684298:	cmp	x17, x16
10168429c:	b.ls	0x101684bc8
1016842a0:	sub	x20, sp, #0x130
1016842a4:	stp	x29, x30, [x20, #-0x8]
1016842a8:	mov	sp, x20
1016842ac:	sub	x29, sp, #0x8
1016842b0:	str	x0, [sp, #0x138]
1016842b4:	stp	x3, x4, [sp, #0x150]
1016842b8:	stp	x8, x9, [sp, #0x178]
1016842bc:	stp	x6, x7, [sp, #0x168]
1016842c0:	str	x5, [sp, #0x160]
1016842c4:	ldr	x1, [x3, #0x8]
1016842c8:	cbnz	x1, 0x101684308
1016842cc:	adrp	x0, 30829 ; 0x108ef1000
1016842d0:	add	x0, x0, #0xc08
1016842d4:	bl	0x100021410
1016842d8:	adrp	x27, 44078 ; 0x10c2b2000
1016842dc:	ldr	w1, [x27, #0x360]
1016842e0:	cbnz	w1, 0x1016842ec
1016842e4:	ldr	x1, [sp, #0x150]
1016842e8:	b	0x1016842fc
1016842ec:	ldr	x1, [sp, #0x150]
1016842f0:	ldr	x2, [x1, #0x8]
1016842f4:	bl	0x100091de0
1016842f8:	stp	x0, x2, [x25]
1016842fc:	str	x0, [x1, #0x8]
101684300:	mov	x3, x1
101684304:	ldr	x4, [sp, #0x158]
101684308:	ldr	x1, [x3, #0x8]
10168430c:	ldr	x1, [x1, #0x30]
101684310:	cbnz	x1, 0x101684350
101684314:	adrp	x0, 30874 ; 0x108f1e000
101684318:	add	x0, x0, #0x6a0
10168431c:	bl	0x100021410
101684320:	ldr	x1, [sp, #0x150]
101684324:	ldr	x2, [x1, #0x8]
101684328:	ldrsb	x27, [x2]
10168432c:	adrp	x27, 44078 ; 0x10c2b2000
101684330:	ldr	w3, [x27, #0x360]
101684334:	cbz	w3, 0x101684344
101684338:	ldr	x3, [x2, #0x30]
10168433c:	bl	0x100091de0
101684340:	stp	x0, x3, [x25]
101684344:	str	x0, [x2, #0x30]
101684348:	mov	x3, x1
10168434c:	ldr	x4, [sp, #0x158]
101684350:	ldr	x1, [x3, #0x8]
101684354:	ldr	x1, [x1, #0x30]
101684358:	ldr	x1, [x1, #0x78]
10168435c:	cbnz	x1, 0x10168439c
101684360:	adrp	x0, 30841 ; 0x108efd000
101684364:	add	x0, x0, #0xf10
101684368:	bl	0x100021410
10168436c:	ldr	x1, [sp, #0x150]
101684370:	ldr	x2, [x1, #0x8]
101684374:	ldr	x2, [x2, #0x30]
101684378:	ldrsb	x27, [x2]
10168437c:	adrp	x27, 44078 ; 0x10c2b2000
101684380:	ldr	w3, [x27, #0x360]
101684384:	cbz	w3, 0x101684394
101684388:	ldr	x3, [x2, #0x78]
10168438c:	bl	0x100091de0
101684390:	stp	x0, x3, [x25]
101684394:	str	x0, [x2, #0x78]
101684398:	ldr	x4, [sp, #0x158]
10168439c:	cbz	x4, 0x1016843a8
1016843a0:	ldr	x1, [x4, #0x28]
1016843a4:	b	0x1016843ac
1016843a8:	mov	x1, xzr
1016843ac:	cbz	x1, 0x101684400
1016843b0:	ldrb	w1, [x1, #0x8]
1016843b4:	tbz	w1, #0x0, 0x101684400
1016843b8:	adrp	x0, 28025 ; 0x1083fd000
1016843bc:	add	x0, x0, #0x1c8
1016843c0:	bl	0x100021410
1016843c4:	orr	x1, xzr, #0x1
1016843c8:	strb	w1, [x0]
1016843cc:	ldr	x1, [sp, #0x150]
1016843d0:	ldr	x2, [x1, #0x8]
1016843d4:	ldr	x2, [x2, #0x30]
1016843d8:	ldr	x2, [x2, #0x78]
1016843dc:	ldrsb	x27, [x2]
1016843e0:	adrp	x27, 44078 ; 0x10c2b2000
1016843e4:	ldr	w3, [x27, #0x360]
1016843e8:	cbz	w3, 0x1016843f8
1016843ec:	ldr	x10, [x2, #0x8]
1016843f0:	bl	0x100091de0
1016843f4:	stp	x0, x10, [x25]
1016843f8:	str	x0, [x2, #0x8]
1016843fc:	b	0x1016844a0
101684400:	adrp	x0, 28025 ; 0x1083fd000
101684404:	add	x0, x0, #0x1c8
101684408:	bl	0x100021410
10168440c:	ldr	x1, [sp, #0x150]
101684410:	ldr	x2, [x1, #0x8]
101684414:	ldr	x2, [x2, #0x30]
101684418:	ldr	x2, [x2, #0x78]
10168441c:	ldrsb	x27, [x2]
101684420:	adrp	x27, 44078 ; 0x10c2b2000
101684424:	ldr	w3, [x27, #0x360]
101684428:	cbz	w3, 0x101684438
10168442c:	ldr	x3, [x2, #0x8]
101684430:	bl	0x100091de0
101684434:	stp	x0, x3, [x25]
101684438:	str	x0, [x2, #0x8]
10168443c:	mov	x0, x1
101684440:	bl	0x1016856a0
101684444:	ldr	x0, [sp, #0x150]
101684448:	ldr	x1, [x0, #0x8]
10168444c:	cbz	x1, 0x101684458
101684450:	ldr	x10, [x1, #0x20]
101684454:	b	0x10168445c
101684458:	mov	x10, xzr
10168445c:	cbz	x10, 0x101684468
101684460:	ldr	x10, [x10, #0x10]
101684464:	b	0x10168446c
101684468:	mov	x10, xzr
10168446c:	cbz	x10, 0x10168449c
101684470:	str	x10, [sp, #0xa0]
101684474:	ldp	x11, x12, [x10, #0x10]
101684478:	mov	x13, xzr
10168447c:	mov	x2, xzr
101684480:	mov	x1, xzr
101684484:	mov	x14, #0x7262
101684488:	movk	x14, #0x776f, lsl #16
10168448c:	mov	x15, #0x7377
101684490:	movk	x15, #0x7265, lsl #16
101684494:	mov	x3, xzr
101684498:	b	0x101684668
10168449c:	mov	x1, x0
1016844a0:	ldr	x0, [sp, #0x158]
1016844a4:	cbz	x0, 0x1016844b0
1016844a8:	ldr	x10, [x0, #0x28]
1016844ac:	b	0x1016844b4
1016844b0:	mov	x10, xzr
1016844b4:	cbz	x10, 0x1016845a4
1016844b8:	cbz	x0, 0x1016844c4
1016844bc:	ldr	x10, [x0, #0x28]
1016844c0:	b	0x1016844c8
1016844c4:	mov	x10, xzr
1016844c8:	cbz	x10, 0x1016844d4
1016844cc:	ldrsw	x10, [x10, #0xc]
1016844d0:	b	0x1016844d8
1016844d4:	mov	x10, xzr
1016844d8:	cmp	w10, #0x1
1016844dc:	b.ne	0x1016844e8
1016844e0:	orr	x2, xzr, #0x1
1016844e4:	b	0x10168450c
1016844e8:	cmp	w10, #0x2
1016844ec:	b.ne	0x1016844f8
1016844f0:	orr	x2, xzr, #0x2
1016844f4:	b	0x10168450c
1016844f8:	cmp	w10, #0x3
1016844fc:	b.ne	0x101684508
101684500:	orr	x2, xzr, #0x3
101684504:	b	0x10168450c
101684508:	orr	x2, xzr, #0x1
10168450c:	ldr	x10, [x1, #0x8]
101684510:	ldr	x10, [x10, #0x30]
101684514:	ldr	x10, [x10, #0x78]
101684518:	cbz	x10, 0x101684524
10168451c:	ldrsw	x11, [x10, #0x40]
101684520:	b	0x101684528
101684524:	mov	x11, xzr
101684528:	cmp	w2, #0x1
10168452c:	b.gt	0x101684538
101684530:	mov	x3, xzr
101684534:	b	0x10168454c
101684538:	cmp	w2, #0x2
10168453c:	b.ne	0x101684548
101684540:	orr	x3, xzr, #0x1
101684544:	b	0x10168454c
101684548:	orr	x3, xzr, #0x2
10168454c:	cmp	w11, #0x1
101684550:	b.gt	0x101684564
101684554:	cbz	w11, 0x10168456c
101684558:	b.ne	0x101684594
10168455c:	mov	x4, xzr
101684560:	b	0x101684598
101684564:	cmp	w11, #0x2
101684568:	b.ne	0x101684574
10168456c:	orr	x4, xzr, #0x1
101684570:	b	0x101684598
101684574:	cmp	w11, #0x3
101684578:	b.ne	0x101684584
10168457c:	orr	x4, xzr, #0x2
101684580:	b	0x101684598
101684584:	cmp	w11, #0x4
101684588:	b.ne	0x101684594
10168458c:	orr	x4, xzr, #0x3
101684590:	b	0x101684598
101684594:	orr	x4, xzr, #0x1
101684598:	cmp	x3, x4
10168459c:	b.ge	0x1016845a4
1016845a0:	str	w2, [x10, #0x40]
1016845a4:	cbz	x0, 0x1016845b0
1016845a8:	ldr	x10, [x0, #0x28]
1016845ac:	b	0x1016845b4
1016845b0:	mov	x10, xzr
1016845b4:	cbz	x10, 0x101684620
1016845b8:	cbz	x0, 0x1016845c4
1016845bc:	ldr	x10, [x0, #0x28]
1016845c0:	b	0x1016845c8
1016845c4:	mov	x10, xzr
1016845c8:	cbz	x10, 0x1016845d4
1016845cc:	ldr	x10, [x10, #0x18]
1016845d0:	b	0x1016845d8
1016845d4:	mov	x10, xzr
1016845d8:	cbz	x10, 0x101684620
1016845dc:	cbz	x0, 0x1016845e8
1016845e0:	ldr	x10, [x0, #0x28]
1016845e4:	b	0x1016845ec
1016845e8:	mov	x10, xzr
1016845ec:	cbz	x10, 0x1016845fc
1016845f0:	ldp	x2, x3, [x10, #0x10]
1016845f4:	ldr	x4, [x10, #0x20]
1016845f8:	b	0x101684608
1016845fc:	mov	x4, xzr
101684600:	mov	x3, xzr
101684604:	mov	x2, xzr
101684608:	ldr	x0, [sp, #0x138]
10168460c:	ldp	x5, x6, [sp, #0x160]
101684610:	ldp	x7, x8, [sp, #0x170]
101684614:	ldr	x9, [sp, #0x180]
101684618:	bl	0x101684c00
10168461c:	ldr	x1, [sp, #0x150]
101684620:	ldr	x2, [x1, #0x8]
101684624:	ldr	x2, [x2, #0x30]
101684628:	ldr	x2, [x2, #0x78]
10168462c:	cbz	x2, 0x101684638
101684630:	ldrsw	x2, [x2, #0x40]
101684634:	b	0x10168463c
101684638:	mov	x2, xzr
10168463c:	mov	x0, x1
101684640:	mov	x1, x2
101684644:	bl	0x101685db0
101684648:	mov	x0, xzr
10168464c:	mov	x1, xzr
101684650:	ldp	x29, x30, [sp, #-0x8]
101684654:	add	sp, sp, #0x130
101684658:	ret
10168465c:	add	x11, x11, #0x10
101684660:	sub	x12, x12, #0x1
101684664:	mov	x2, x19
101684668:	cmp	x12, #0x0
10168466c:	b.le	0x101684778
101684670:	ldp	x16, x17, [x11]
101684674:	cmp	x17, #0x7
101684678:	b.ne	0x1016846a4
10168467c:	ldrsw	x19, [x16]
101684680:	ldursw	x20, [x16, #0x3]
101684684:	cmp	w19, w14
101684688:	cset	x19, eq
10168468c:	cmp	w20, w15
101684690:	cset	x20, eq
101684694:	and	x19, x20, x19
101684698:	tbz	w19, #0x0, 0x1016846a4
10168469c:	mov	x19, x2
1016846a0:	b	0x10168465c
1016846a4:	str	x16, [sp, #0xb0]
1016846a8:	add	x19, x2, #0x1
1016846ac:	cmp	x3, x19
1016846b0:	b.hs	0x101684740
1016846b4:	str	x12, [sp, #0x90]
1016846b8:	str	x11, [sp, #0x120]
1016846bc:	str	x17, [sp, #0x78]
1016846c0:	strb	w13, [sp, #0x67]
1016846c4:	cmp	x19, #0x2
1016846c8:	b.gt	0x1016846ec
1016846cc:	tbnz	w13, #0x0, 0x1016846ec
1016846d0:	cbnz	x2, 0x1016846ec
1016846d4:	add	x1, sp, #0x100
1016846d8:	stp	xzr, xzr, [x1]
1016846dc:	stp	xzr, xzr, [x1, #0x10]
1016846e0:	orr	x3, xzr, #0x2
1016846e4:	orr	x13, xzr, #0x1
1016846e8:	b	0x101684740
1016846ec:	mov	x0, x1
1016846f0:	mov	x1, x19
1016846f4:	mov	x2, x3
1016846f8:	orr	x3, xzr, #0x1
1016846fc:	adrp	x4, 28024 ; 0x1083fc000
101684700:	add	x4, x4, #0xdc8
101684704:	bl	0x10008c680
101684708:	ldr	x10, [sp, #0xa0]
10168470c:	ldr	x11, [sp, #0x120]
101684710:	ldr	x12, [sp, #0x90]
101684714:	mov	x14, #0x7262
101684718:	movk	x14, #0x776f, lsl #16
10168471c:	mov	x15, #0x7377
101684720:	movk	x15, #0x7265, lsl #16
101684724:	ldr	x16, [sp, #0xb0]
101684728:	ldr	x17, [sp, #0x78]
10168472c:	mov	x19, x1
101684730:	mov	x1, x0
101684734:	mov	x3, x2
101684738:	ldrb	w13, [sp, #0x67]
10168473c:	ldr	x0, [sp, #0x150]
101684740:	sub	x20, x19, #0x1
101684744:	add	x20, x1, x20, lsl #4
101684748:	str	x17, [x20, #0x8]
10168474c:	adrp	x27, 44078 ; 0x10c2b2000
101684750:	ldr	w17, [x27, #0x360]
101684754:	cbz	w17, 0x101684770
101684758:	ldr	x17, [x20]
10168475c:	str	x17, [sp, #0x88]
101684760:	bl	0x100091de0
101684764:	ldr	x16, [sp, #0xb0]
101684768:	ldr	x17, [sp, #0x88]
10168476c:	stp	x16, x17, [x25]
101684770:	str	x16, [x20]
101684774:	b	0x10168465c
101684778:	add	x11, sp, #0x130
10168477c:	mov	x12, sp
101684780:	sub	x11, x11, x12
101684784:	mov	x13, x1
101684788:	sub	x13, x13, x12
10168478c:	cmp	x13, x11
101684790:	b.hs	0x1016847b8
101684794:	adrp	x0, 28024 ; 0x1083fc000
101684798:	add	x0, x0, #0xdc8
10168479c:	bl	0x100068870
1016847a0:	ldr	x10, [sp, #0xa0]
1016847a4:	mov	x12, sp
1016847a8:	mov	x3, x2
1016847ac:	mov	x2, x1
1016847b0:	mov	x1, x0
1016847b4:	ldr	x0, [sp, #0x150]
1016847b8:	stp	x2, x3, [x10, #0x18]
1016847bc:	adrp	x27, 44078 ; 0x10c2b2000
1016847c0:	ldr	w11, [x27, #0x360]
1016847c4:	cbz	w11, 0x1016847d4
1016847c8:	ldr	x11, [x10, #0x10]
1016847cc:	bl	0x100091de0
1016847d0:	stp	x1, x11, [x25]
1016847d4:	str	x1, [x10, #0x10]
1016847d8:	mov	x11, xzr
1016847dc:	mov	x4, xzr
1016847e0:	mov	x3, x0
1016847e4:	mov	x0, xzr
1016847e8:	mov	x13, #0x7262
1016847ec:	movk	x13, #0x776f, lsl #16
1016847f0:	movk	x13, #0x6573, lsl #32
1016847f4:	movk	x13, #0x2d72, lsl #48
1016847f8:	mov	x14, #0x2d72
1016847fc:	movk	x14, #0x6976, lsl #16
101684800:	movk	x14, #0x6973, lsl #32
101684804:	movk	x14, #0x6e6f, lsl #48
101684808:	mov	x5, xzr
10168480c:	b	0x10168481c
101684810:	add	x1, x1, #0x10
101684814:	sub	x2, x2, #0x1
101684818:	mov	x5, x17
10168481c:	cmp	x2, #0x0
101684820:	b.le	0x10168493c
101684824:	ldp	x15, x16, [x1]
101684828:	cmp	x16, #0xe
10168482c:	b.ne	0x101684858
101684830:	ldr	x17, [x15]
101684834:	ldur	x19, [x15, #0x6]
101684838:	cmp	x17, x13
10168483c:	cset	x17, eq
101684840:	cmp	x19, x14
101684844:	cset	x19, eq
101684848:	and	x17, x17, x19
10168484c:	tbz	w17, #0x0, 0x101684858
101684850:	mov	x17, x5
101684854:	b	0x101684810
101684858:	add	x17, x5, #0x1
10168485c:	cmp	x4, x17
101684860:	b.hs	0x101684900
101684864:	str	x16, [sp, #0x70]
101684868:	str	x15, [sp, #0xa8]
10168486c:	str	x2, [sp, #0x90]
101684870:	str	x1, [sp, #0x120]
101684874:	strb	w11, [sp, #0x66]
101684878:	cmp	x17, #0x2
10168487c:	b.gt	0x1016848a0
101684880:	tbnz	w11, #0x0, 0x1016848a0
101684884:	cbnz	x5, 0x1016848a0
101684888:	add	x0, sp, #0xe0
10168488c:	stp	xzr, xzr, [x0]
101684890:	stp	xzr, xzr, [x0, #0x10]
101684894:	orr	x4, xzr, #0x2
101684898:	orr	x11, xzr, #0x1
10168489c:	b	0x101684900
1016848a0:	mov	x1, x17
1016848a4:	mov	x2, x4
1016848a8:	orr	x3, xzr, #0x1
1016848ac:	adrp	x4, 28024 ; 0x1083fc000
1016848b0:	add	x4, x4, #0xdc8
1016848b4:	bl	0x10008c680
1016848b8:	ldr	x3, [sp, #0x150]
1016848bc:	ldr	x10, [sp, #0xa0]
1016848c0:	mov	x12, sp
1016848c4:	mov	x13, #0x7262
1016848c8:	movk	x13, #0x776f, lsl #16
1016848cc:	movk	x13, #0x6573, lsl #32
1016848d0:	movk	x13, #0x2d72, lsl #48
1016848d4:	mov	x14, #0x2d72
1016848d8:	movk	x14, #0x6976, lsl #16
1016848dc:	movk	x14, #0x6973, lsl #32
1016848e0:	movk	x14, #0x6e6f, lsl #48
1016848e4:	ldr	x15, [sp, #0xa8]
1016848e8:	ldr	x16, [sp, #0x70]
1016848ec:	mov	x17, x1
1016848f0:	mov	x4, x2
1016848f4:	ldrb	w11, [sp, #0x66]
1016848f8:	ldr	x1, [sp, #0x120]
1016848fc:	ldr	x2, [sp, #0x90]
101684900:	sub	x19, x17, #0x1
101684904:	add	x19, x0, x19, lsl #4
101684908:	str	x16, [x19, #0x8]
10168490c:	adrp	x27, 44078 ; 0x10c2b2000
101684910:	ldr	w16, [x27, #0x360]
101684914:	cbz	w16, 0x101684934
101684918:	str	x17, [sp, #0x80]
10168491c:	ldr	x16, [x19]
101684920:	str	x16, [sp, #0x88]
101684924:	bl	0x100091de0
101684928:	ldr	x16, [sp, #0x88]
10168492c:	stp	x15, x16, [x25]
101684930:	ldr	x17, [sp, #0x80]
101684934:	str	x15, [x19]
101684938:	b	0x101684810
10168493c:	add	x11, sp, #0x130
101684940:	sub	x11, x11, x12
101684944:	mov	x1, x0
101684948:	sub	x13, x0, x12
10168494c:	cmp	x13, x11
101684950:	b.hs	0x10168497c
101684954:	adrp	x0, 28024 ; 0x1083fc000
101684958:	add	x0, x0, #0xdc8
10168495c:	mov	x2, x5
101684960:	bl	0x100068870
101684964:	ldr	x3, [sp, #0x150]
101684968:	ldr	x10, [sp, #0xa0]
10168496c:	mov	x12, sp
101684970:	mov	x5, x1
101684974:	mov	x4, x2
101684978:	mov	x1, x0
10168497c:	stp	x5, x4, [x10, #0x18]
101684980:	adrp	x27, 44078 ; 0x10c2b2000
101684984:	ldr	w11, [x27, #0x360]
101684988:	cbz	w11, 0x101684998
10168498c:	ldr	x11, [x10, #0x10]
101684990:	bl	0x100091de0
101684994:	stp	x1, x11, [x25]
101684998:	str	x1, [x10, #0x10]
10168499c:	ldp	x11, x13, [x10, #0x28]
1016849a0:	str	x13, [sp, #0x68]
1016849a4:	str	x11, [sp, #0x98]
1016849a8:	mov	x14, xzr
1016849ac:	mov	x2, xzr
1016849b0:	mov	x15, xzr
1016849b4:	mov	x16, #0x7262
1016849b8:	movk	x16, #0x776f, lsl #16
1016849bc:	mov	x17, #0x7262
1016849c0:	movk	x17, #0x776f, lsl #16
1016849c4:	movk	x17, #0x6573, lsl #32
1016849c8:	movk	x17, #0x2d72, lsl #48
1016849cc:	mov	x0, xzr
1016849d0:	mov	x1, xzr
1016849d4:	b	0x1016849e0
1016849d8:	add	x2, x2, #0x1
1016849dc:	mov	x1, x20
1016849e0:	cmp	x2, x13
1016849e4:	b.ge	0x101684b64
1016849e8:	ldr	x19, [x11, x2, lsl #3]
1016849ec:	cbz	x19, 0x1016849f8
1016849f0:	ldp	x20, x21, [x19, #0x8]
1016849f4:	b	0x101684a00
1016849f8:	mov	x21, xzr
1016849fc:	mov	x20, xzr
101684a00:	cmp	x21, #0x7
101684a04:	b.ne	0x101684a30
101684a08:	ldr	w21, [x20]
101684a0c:	cmp	w21, w16
101684a10:	b.ne	0x101684a30
101684a14:	ldrh	w21, [x20, #0x4]
101684a18:	mov	x22, #0x6573
101684a1c:	cmp	w21, w22
101684a20:	b.ne	0x101684a30
101684a24:	ldrb	w20, [x20, #0x6]
101684a28:	cmp	w20, #0x72
101684a2c:	b.eq	0x101684b5c
101684a30:	cbz	x19, 0x101684a3c
101684a34:	ldp	x20, x21, [x19, #0x8]
101684a38:	b	0x101684a44
101684a3c:	mov	x21, xzr
101684a40:	mov	x20, xzr
101684a44:	cmp	x21, #0xe
101684a48:	b.ne	0x101684a7c
101684a4c:	ldr	x21, [x20]
101684a50:	cmp	x21, x17
101684a54:	b.ne	0x101684a7c
101684a58:	ldr	w21, [x20, #0x8]
101684a5c:	mov	x22, #0x6976
101684a60:	movk	x22, #0x6973, lsl #16
101684a64:	cmp	w21, w22
101684a68:	b.ne	0x101684a7c
101684a6c:	ldrh	w20, [x20, #0xc]
101684a70:	mov	x21, #0x6e6f
101684a74:	cmp	w20, w21
101684a78:	b.eq	0x101684b54
101684a7c:	add	x20, x1, #0x1
101684a80:	cmp	x0, x20
101684a84:	b.hs	0x101684b18
101684a88:	str	x2, [sp, #0x90]
101684a8c:	str	x19, [sp, #0xb8]
101684a90:	strb	w14, [sp, #0x65]
101684a94:	cmp	x20, #0x4
101684a98:	b.gt	0x101684abc
101684a9c:	tbnz	w14, #0x0, 0x101684abc
101684aa0:	cbnz	x1, 0x101684abc
101684aa4:	add	x15, sp, #0xc0
101684aa8:	stp	xzr, xzr, [x15]
101684aac:	stp	xzr, xzr, [x15, #0x10]
101684ab0:	orr	x0, xzr, #0x4
101684ab4:	orr	x14, xzr, #0x1
101684ab8:	b	0x101684b18
101684abc:	mov	x1, x20
101684ac0:	mov	x2, x0
101684ac4:	orr	x3, xzr, #0x1
101684ac8:	adrp	x4, 26091 ; 0x107c6f000
101684acc:	add	x4, x4, #0xdb0
101684ad0:	mov	x0, x15
101684ad4:	bl	0x10008c680
101684ad8:	ldr	x3, [sp, #0x150]
101684adc:	ldp	x11, x10, [sp, #0x98]
101684ae0:	mov	x12, sp
101684ae4:	ldr	x13, [sp, #0x68]
101684ae8:	mov	x16, #0x7262
101684aec:	movk	x16, #0x776f, lsl #16
101684af0:	mov	x17, #0x7262
101684af4:	movk	x17, #0x776f, lsl #16
101684af8:	movk	x17, #0x6573, lsl #32
101684afc:	movk	x17, #0x2d72, lsl #48
101684b00:	ldr	x19, [sp, #0xb8]
101684b04:	mov	x20, x1
101684b08:	mov	x15, x0
101684b0c:	mov	x0, x2
101684b10:	ldrb	w14, [sp, #0x65]
101684b14:	ldr	x2, [sp, #0x90]
101684b18:	sub	x21, x20, #0x1
101684b1c:	adrp	x27, 44078 ; 0x10c2b2000
101684b20:	ldr	w22, [x27, #0x360]
101684b24:	cbz	w22, 0x101684b4c
101684b28:	ldr	x22, [x15, x21, lsl #3]
101684b2c:	bl	0x100091de0
101684b30:	stp	x19, x22, [x25]
101684b34:	mov	x16, #0x7262
101684b38:	movk	x16, #0x776f, lsl #16
101684b3c:	mov	x17, #0x7262
101684b40:	movk	x17, #0x776f, lsl #16
101684b44:	movk	x17, #0x6573, lsl #32
101684b48:	movk	x17, #0x2d72, lsl #48
101684b4c:	str	x19, [x15, x21, lsl #3]
101684b50:	b	0x1016849d8
101684b54:	mov	x20, x1
101684b58:	b	0x1016849d8
101684b5c:	mov	x20, x1
101684b60:	b	0x1016849d8
101684b64:	add	x11, sp, #0x130
101684b68:	sub	x11, x11, x12
101684b6c:	mov	x13, x15
101684b70:	sub	x12, x15, x12
101684b74:	cmp	x12, x11
101684b78:	b.hs	0x101684ba0
101684b7c:	adrp	x0, 26091 ; 0x107c6f000
101684b80:	add	x0, x0, #0xdb0
101684b84:	mov	x2, x1
101684b88:	mov	x1, x13
101684b8c:	bl	0x100068870
101684b90:	ldr	x3, [sp, #0x150]
101684b94:	ldr	x10, [sp, #0xa0]
101684b98:	mov	x13, x0
101684b9c:	mov	x0, x2
101684ba0:	stp	x1, x0, [x10, #0x30]
101684ba4:	adrp	x27, 44078 ; 0x10c2b2000
101684ba8:	ldr	w11, [x27, #0x360]
101684bac:	cbz	w11, 0x101684bbc
101684bb0:	ldr	x11, [x10, #0x28]
101684bb4:	bl	0x100091de0
101684bb8:	stp	x13, x11, [x25]
101684bbc:	str	x13, [x10, #0x28]
101684bc0:	mov	x0, x3
101684bc4:	b	0x10168449c
101684bc8:	stp	x0, x1, [sp, #0x8]
101684bcc:	stp	x2, x3, [sp, #0x18]
101684bd0:	stp	x4, x5, [sp, #0x28]
101684bd4:	stp	x6, x7, [sp, #0x38]
101684bd8:	stp	x8, x9, [sp, #0x48]
101684bdc:	mov	x3, x30
101684be0:	bl	0x10008fe50
101684be4:	ldp	x0, x1, [sp, #0x8]
101684be8:	ldp	x2, x3, [sp, #0x18]
101684bec:	ldp	x4, x5, [sp, #0x28]
101684bf0:	ldp	x6, x7, [sp, #0x38]
101684bf4:	ldp	x8, x9, [sp, #0x48]
101684bf8:	b	0x101684290
101684bfc:	udf	#0x0

# ====== 0x101684c00  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).enforceActuationAllowedUrlsGrants ======
101684c00:	ldr	x16, [x28, #0x10]
101684c04:	sub	x17, sp, #0x2e0
101684c08:	cmp	x17, x16
101684c0c:	b.ls	0x101685664
101684c10:	sub	x20, sp, #0x360
101684c14:	stp	x29, x30, [x20, #-0x8]
101684c18:	mov	sp, x20
101684c1c:	sub	x29, sp, #0x8
101684c20:	str	x2, [sp, #0x378]
101684c24:	str	x5, [sp, #0x390]
101684c28:	str	x6, [sp, #0x398]
101684c2c:	str	x7, [sp, #0x3a0]
101684c30:	cbz	x3, 0x101684cb8
101684c34:	str	x1, [sp, #0x370]
101684c38:	str	x9, [sp, #0x3b0]
101684c3c:	str	x7, [sp, #0x3a0]
101684c40:	str	x6, [sp, #0x398]
101684c44:	str	x5, [sp, #0x390]
101684c48:	str	x3, [sp, #0x380]
101684c4c:	str	x2, [sp, #0x378]
101684c50:	str	x8, [sp, #0x3a8]
101684c54:	str	x4, [sp, #0x388]
101684c58:	bl	0x10167a550
101684c5c:	ldr	x2, [sp, #0x370]
101684c60:	ldr	x2, [x2, #0x8]
101684c64:	ldr	x2, [x2, #0x30]
101684c68:	ldr	x2, [x2, #0xb8]
101684c6c:	ldp	x2, x3, [x2, #0x10]
101684c70:	stp	x2, x3, [sp, #0x160]
101684c74:	adrp	x4, 7381 ; 0x103359000
101684c78:	add	x4, x4, #0x5d2
101684c7c:	mov	x5, #0xb
101684c80:	stp	x4, x5, [sp, #0x1e8]
101684c84:	stp	x4, x5, [sp, #0x1f8]
101684c88:	adrp	x4, 7406 ; 0x103372000
101684c8c:	add	x4, x4, #0x63f
101684c90:	orr	x5, xzr, #0xc
101684c94:	add	x27, sp, #0x208
101684c98:	stp	x4, x5, [x27]
101684c9c:	add	x27, sp, #0x218
101684ca0:	stp	x4, x5, [x27]
101684ca4:	add	x4, sp, #0x1e8
101684ca8:	mov	x0, xzr
101684cac:	mov	x1, xzr
101684cb0:	mov	x5, xzr
101684cb4:	b	0x101684ce0
101684cb8:	ldp	x29, x30, [sp, #-0x8]
101684cbc:	add	sp, sp, #0x360
101684cc0:	ret
101684cc4:	str	x0, [x10, #0x20]
101684cc8:	ldr	x11, [sp, #0x250]
101684ccc:	add	x4, x11, #0x20
101684cd0:	ldr	x11, [sp, #0x110]
101684cd4:	add	x0, x11, #0x1
101684cd8:	ldrb	w1, [sp, #0x67]
101684cdc:	ldrb	w5, [sp, #0x66]
101684ce0:	cmp	x0, #0x2
101684ce4:	b.ge	0x101685658
101684ce8:	str	x0, [sp, #0x110]
101684cec:	strb	w1, [sp, #0x67]
101684cf0:	strb	w5, [sp, #0x66]
101684cf4:	str	x4, [sp, #0x250]
101684cf8:	ldp	x0, x1, [x4]
101684cfc:	str	x1, [sp, #0x108]
101684d00:	str	x0, [sp, #0x248]
101684d04:	ldp	x10, x11, [x4, #0x10]
101684d08:	str	x11, [sp, #0x100]
101684d0c:	str	x10, [sp, #0x240]
101684d10:	adrp	x12, 3 ; 0x101687000
101684d14:	add	x12, x12, #0xf40
101684d18:	stp	x12, x0, [sp, #0x198]
101684d1c:	stp	x1, x10, [sp, #0x1a8]
101684d20:	ldr	x10, [sp, #0x390]
101684d24:	stp	x11, x10, [sp, #0x1b8]
101684d28:	ldr	x10, [sp, #0x398]
101684d2c:	ldr	x11, [sp, #0x3a0]
101684d30:	stp	x10, x11, [sp, #0x1c8]
101684d34:	ldr	x10, [sp, #0x3a8]
101684d38:	ldr	x11, [sp, #0x3b0]
101684d3c:	stp	x10, x11, [sp, #0x1d8]
101684d40:	add	x10, sp, #0x2b8
101684d44:	stp	xzr, xzr, [x10]
101684d48:	stp	xzr, xzr, [x10, #0x10]
101684d4c:	stp	xzr, xzr, [x10, #0x20]
101684d50:	stp	xzr, xzr, [x10, #0x30]
101684d54:	stp	xzr, xzr, [x10, #0x40]
101684d58:	ldr	x5, [sp, #0x2e0]
101684d5c:	ldr	x8, [sp, #0x2f8]
101684d60:	add	x27, sp, #0x2b8
101684d64:	stp	x0, x1, [x27]
101684d68:	adrp	x2, 9684 ; 0x103c58000
101684d6c:	add	x2, x2, #0xf68
101684d70:	orr	x3, xzr, #0x1
101684d74:	add	x27, sp, #0x2c8
101684d78:	stp	x2, x3, [x27]
101684d7c:	mov	x4, xzr
101684d80:	mov	x6, xzr
101684d84:	mov	x7, xzr
101684d88:	mov	x9, xzr
101684d8c:	bl	0x10101d460
101684d90:	str	x0, [sp, #0x118]
101684d94:	str	x1, [sp, #0x80]
101684d98:	ldr	x10, [sp, #0x160]
101684d9c:	ldp	x11, x12, [x10, #0x8]
101684da0:	stp	x0, x1, [sp, #0x188]
101684da4:	mov	x9, xzr
101684da8:	mov	x13, xzr
101684dac:	ldrb	w14, [sp, #0x66]
101684db0:	mov	x2, xzr
101684db4:	b	0x101684dc8
101684db8:	add	x11, x11, #0x10
101684dbc:	sub	x12, x12, #0x1
101684dc0:	mov	x9, x15
101684dc4:	mov	x2, x3
101684dc8:	strb	w14, [sp, #0x66]
101684dcc:	cmp	x12, #0x0
101684dd0:	b.le	0x101684f4c
101684dd4:	str	x12, [sp, #0xf8]
101684dd8:	str	x9, [sp, #0xc0]
101684ddc:	str	x2, [sp, #0xd0]
101684de0:	str	x13, [sp, #0x148]
101684de4:	str	x11, [sp, #0x238]
101684de8:	ldp	x7, x8, [x11]
101684dec:	str	x8, [sp, #0x90]
101684df0:	str	x7, [sp, #0x128]
101684df4:	mov	x3, x2
101684df8:	mov	x2, xzr
101684dfc:	b	0x101684e04
101684e00:	orr	x2, xzr, #0x1
101684e04:	cmp	x2, #0x0
101684e08:	b.gt	0x101684e94
101684e0c:	ldp	x15, x16, [sp, #0x188]
101684e10:	cmp	x16, x8
101684e14:	b.ne	0x101684e00
101684e18:	str	x2, [sp, #0x78]
101684e1c:	mov	x0, x7
101684e20:	mov	x1, x15
101684e24:	mov	x2, x8
101684e28:	bl	0x10000c320
101684e2c:	tbnz	w0, #0x0, 0x101684e60
101684e30:	ldr	x0, [sp, #0x118]
101684e34:	ldr	x1, [sp, #0x80]
101684e38:	ldr	x3, [sp, #0xd0]
101684e3c:	ldr	x7, [sp, #0x128]
101684e40:	ldr	x8, [sp, #0x90]
101684e44:	ldr	x9, [sp, #0xc0]
101684e48:	ldr	x10, [sp, #0x160]
101684e4c:	ldr	x11, [sp, #0x238]
101684e50:	ldr	x12, [sp, #0xf8]
101684e54:	ldr	x13, [sp, #0x148]
101684e58:	ldrb	w14, [sp, #0x66]
101684e5c:	b	0x101684e00
101684e60:	ldr	x0, [sp, #0x118]
101684e64:	ldr	x1, [sp, #0x80]
101684e68:	ldr	x3, [sp, #0xd0]
101684e6c:	ldr	x7, [sp, #0x128]
101684e70:	ldr	x8, [sp, #0x90]
101684e74:	ldr	x9, [sp, #0xc0]
101684e78:	ldr	x10, [sp, #0x160]
101684e7c:	ldr	x11, [sp, #0x238]
101684e80:	ldr	x12, [sp, #0xf8]
101684e84:	ldr	x13, [sp, #0x148]
101684e88:	ldrb	w14, [sp, #0x66]
101684e8c:	ldr	x2, [sp, #0x78]
101684e90:	b	0x101684e98
101684e94:	mov	x2, #-0x1
101684e98:	tbnz	x2, #0x3f, 0x101684ea4
101684e9c:	mov	x15, x9
101684ea0:	b	0x101684db8
101684ea4:	add	x15, x9, #0x1
101684ea8:	cmp	x3, x15
101684eac:	b.hs	0x101684f20
101684eb0:	cmp	x15, #0x2
101684eb4:	b.gt	0x101684ed8
101684eb8:	tbnz	w14, #0x0, 0x101684ed8
101684ebc:	cbnz	x9, 0x101684ed8
101684ec0:	add	x13, sp, #0x278
101684ec4:	stp	xzr, xzr, [x13]
101684ec8:	stp	xzr, xzr, [x13, #0x10]
101684ecc:	orr	x3, xzr, #0x2
101684ed0:	orr	x14, xzr, #0x1
101684ed4:	b	0x101684f20
101684ed8:	mov	x0, x13
101684edc:	mov	x1, x15
101684ee0:	mov	x2, x3
101684ee4:	orr	x3, xzr, #0x1
101684ee8:	adrp	x4, 28024 ; 0x1083fc000
101684eec:	add	x4, x4, #0xdc8
101684ef0:	bl	0x10008c680
101684ef4:	ldr	x7, [sp, #0x128]
101684ef8:	ldr	x8, [sp, #0x90]
101684efc:	ldr	x10, [sp, #0x160]
101684f00:	ldr	x11, [sp, #0x238]
101684f04:	ldr	x12, [sp, #0xf8]
101684f08:	mov	x15, x1
101684f0c:	mov	x13, x0
101684f10:	mov	x3, x2
101684f14:	ldrb	w14, [sp, #0x66]
101684f18:	ldr	x0, [sp, #0x118]
101684f1c:	ldr	x1, [sp, #0x80]
101684f20:	sub	x9, x15, #0x1
101684f24:	add	x9, x13, x9, lsl #4
101684f28:	str	x8, [x9, #0x8]
101684f2c:	adrp	x27, 44078 ; 0x10c2b2000
101684f30:	ldr	w8, [x27, #0x360]
101684f34:	cbz	w8, 0x101684f44
101684f38:	ldr	x8, [x9]
101684f3c:	bl	0x100091de0
101684f40:	stp	x7, x8, [x25]
101684f44:	str	x7, [x9]
101684f48:	b	0x101684db8
101684f4c:	add	x7, sp, #0x360
101684f50:	mov	x8, sp
101684f54:	sub	x7, x7, x8
101684f58:	mov	x11, x13
101684f5c:	sub	x12, x13, x8
101684f60:	cmp	x12, x7
101684f64:	b.hs	0x101684f94
101684f68:	adrp	x0, 28024 ; 0x1083fc000
101684f6c:	add	x0, x0, #0xdc8
101684f70:	mov	x1, x11
101684f74:	mov	x2, x9
101684f78:	bl	0x100068870
101684f7c:	mov	x8, sp
101684f80:	ldr	x10, [sp, #0x160]
101684f84:	mov	x9, x1
101684f88:	mov	x11, x0
101684f8c:	ldr	x0, [sp, #0x118]
101684f90:	ldr	x1, [sp, #0x80]
101684f94:	stp	x9, x2, [x10, #0x10]
101684f98:	adrp	x27, 44078 ; 0x10c2b2000
101684f9c:	ldr	w7, [x27, #0x360]
101684fa0:	cbz	w7, 0x101684fb0
101684fa4:	ldr	x7, [x10, #0x8]
101684fa8:	bl	0x100091de0
101684fac:	stp	x11, x7, [x25]
101684fb0:	str	x11, [x10, #0x8]
101684fb4:	ldp	x7, x9, [x10, #0x38]
101684fb8:	stp	x0, x1, [sp, #0x178]
101684fbc:	mov	x2, xzr
101684fc0:	mov	x1, xzr
101684fc4:	ldrb	w11, [sp, #0x67]
101684fc8:	mov	x4, xzr
101684fcc:	b	0x101684fdc
101684fd0:	add	x7, x7, #0x10
101684fd4:	sub	x9, x9, #0x1
101684fd8:	mov	x4, x15
101684fdc:	strb	w11, [sp, #0x67]
101684fe0:	cmp	x9, #0x0
101684fe4:	b.le	0x101685150
101684fe8:	str	x9, [sp, #0xf8]
101684fec:	str	x2, [sp, #0xc8]
101684ff0:	str	x1, [sp, #0x140]
101684ff4:	str	x4, [sp, #0xb8]
101684ff8:	str	x7, [sp, #0x238]
101684ffc:	ldp	x12, x13, [x7]
101685000:	str	x13, [sp, #0x88]
101685004:	str	x12, [sp, #0x120]
101685008:	mov	x15, xzr
10168500c:	b	0x101685014
101685010:	orr	x15, xzr, #0x1
101685014:	cmp	x15, #0x0
101685018:	b.gt	0x10168509c
10168501c:	ldp	x16, x17, [sp, #0x178]
101685020:	cmp	x17, x13
101685024:	b.ne	0x101685010
101685028:	str	x15, [sp, #0x70]
10168502c:	mov	x0, x12
101685030:	mov	x1, x16
101685034:	mov	x2, x13
101685038:	bl	0x10000c320
10168503c:	tbnz	w0, #0x0, 0x10168506c
101685040:	ldr	x1, [sp, #0x140]
101685044:	ldr	x2, [sp, #0xc8]
101685048:	ldr	x4, [sp, #0xb8]
10168504c:	ldr	x7, [sp, #0x238]
101685050:	mov	x8, sp
101685054:	ldr	x9, [sp, #0xf8]
101685058:	ldr	x10, [sp, #0x160]
10168505c:	ldrb	w11, [sp, #0x67]
101685060:	ldr	x12, [sp, #0x120]
101685064:	ldr	x13, [sp, #0x88]
101685068:	b	0x101685010
10168506c:	ldr	x1, [sp, #0x140]
101685070:	ldr	x2, [sp, #0xc8]
101685074:	ldr	x4, [sp, #0xb8]
101685078:	ldr	x7, [sp, #0x238]
10168507c:	mov	x8, sp
101685080:	ldr	x9, [sp, #0xf8]
101685084:	ldr	x10, [sp, #0x160]
101685088:	ldrb	w11, [sp, #0x67]
10168508c:	ldr	x12, [sp, #0x120]
101685090:	ldr	x13, [sp, #0x88]
101685094:	ldr	x5, [sp, #0x70]
101685098:	b	0x1016850a0
10168509c:	mov	x5, #-0x1
1016850a0:	tbnz	x5, #0x3f, 0x1016850ac
1016850a4:	mov	x15, x4
1016850a8:	b	0x101684fd0
1016850ac:	add	x15, x4, #0x1
1016850b0:	cmp	x2, x15
1016850b4:	b.hs	0x10168511c
1016850b8:	cmp	x15, #0x2
1016850bc:	b.gt	0x1016850e0
1016850c0:	tbnz	w11, #0x0, 0x1016850e0
1016850c4:	cbnz	x4, 0x1016850e0
1016850c8:	add	x1, sp, #0x258
1016850cc:	stp	xzr, xzr, [x1]
1016850d0:	stp	xzr, xzr, [x1, #0x10]
1016850d4:	orr	x2, xzr, #0x2
1016850d8:	orr	x11, xzr, #0x1
1016850dc:	b	0x10168511c
1016850e0:	mov	x0, x1
1016850e4:	mov	x1, x15
1016850e8:	orr	x3, xzr, #0x1
1016850ec:	adrp	x4, 28023 ; 0x1083fc000
1016850f0:	add	x4, x4, #0xdc8
1016850f4:	bl	0x10008c680
1016850f8:	ldr	x7, [sp, #0x238]
1016850fc:	mov	x8, sp
101685100:	ldr	x9, [sp, #0xf8]
101685104:	ldr	x10, [sp, #0x160]
101685108:	ldr	x12, [sp, #0x120]
10168510c:	ldr	x13, [sp, #0x88]
101685110:	mov	x15, x1
101685114:	mov	x1, x0
101685118:	ldrb	w11, [sp, #0x67]
10168511c:	sub	x16, x15, #0x1
101685120:	add	x16, x1, x16, lsl #4
101685124:	str	x13, [x16, #0x8]
101685128:	adrp	x27, 44077 ; 0x10c2b2000
10168512c:	ldr	w13, [x27, #0x360]
101685130:	cbz	w13, 0x101685148
101685134:	str	x16, [sp, #0x228]
101685138:	ldr	x13, [x16]
10168513c:	bl	0x100091de0
101685140:	stp	x12, x13, [x25]
101685144:	ldr	x16, [sp, #0x228]
101685148:	str	x12, [x16]
10168514c:	b	0x101684fd0
101685150:	add	x7, sp, #0x360
101685154:	sub	x7, x7, x8
101685158:	mov	x9, x1
10168515c:	sub	x9, x9, x8
101685160:	cmp	x9, x7
101685164:	b.hs	0x101685184
101685168:	adrp	x0, 28023 ; 0x1083fc000
10168516c:	add	x0, x0, #0xdc8
101685170:	mov	x2, x4
101685174:	bl	0x100068870
101685178:	ldr	x10, [sp, #0x160]
10168517c:	mov	x4, x1
101685180:	mov	x1, x0
101685184:	stp	x4, x2, [x10, #0x40]
101685188:	adrp	x27, 44077 ; 0x10c2b2000
10168518c:	ldr	w7, [x27, #0x360]
101685190:	cbz	w7, 0x1016851a0
101685194:	ldr	x7, [x10, #0x38]
101685198:	bl	0x100091de0
10168519c:	stp	x1, x7, [x25]
1016851a0:	str	x1, [x10, #0x38]
1016851a4:	ldr	x7, [sp, #0x198]
1016851a8:	ldp	x0, x1, [x10, #0x8]
1016851ac:	ldr	x2, [x10, #0x18]
1016851b0:	ldr	x3, [sp, #0x378]
1016851b4:	ldr	x4, [sp, #0x380]
1016851b8:	ldr	x5, [sp, #0x388]
1016851bc:	orr	x6, xzr, #0x2
1016851c0:	add	x26, sp, #0x198
1016851c4:	blr	x7
1016851c8:	ldr	x7, [sp, #0x160]
1016851cc:	stp	x1, x2, [x7, #0x10]
1016851d0:	adrp	x27, 44077 ; 0x10c2b2000
1016851d4:	ldr	w8, [x27, #0x360]
1016851d8:	cbz	w8, 0x1016851e8
1016851dc:	ldr	x8, [x7, #0x8]
1016851e0:	bl	0x100091de0
1016851e4:	stp	x0, x8, [x25]
1016851e8:	str	x0, [x7, #0x8]
1016851ec:	ldr	x8, [sp, #0x198]
1016851f0:	ldp	x0, x1, [x7, #0x38]
1016851f4:	ldr	x2, [x7, #0x48]
1016851f8:	ldr	x3, [sp, #0x378]
1016851fc:	ldr	x4, [sp, #0x380]
101685200:	ldr	x5, [sp, #0x388]
101685204:	orr	x6, xzr, #0x1
101685208:	add	x26, sp, #0x198
10168520c:	blr	x8
101685210:	ldr	x7, [sp, #0x160]
101685214:	stp	x1, x2, [x7, #0x40]
101685218:	adrp	x27, 44077 ; 0x10c2b2000
10168521c:	ldr	w8, [x27, #0x360]
101685220:	cbz	w8, 0x101685230
101685224:	ldr	x10, [x7, #0x38]
101685228:	bl	0x100091de0
10168522c:	stp	x0, x10, [x25]
101685230:	str	x0, [x7, #0x38]
101685234:	adrp	x10, 2 ; 0x101687000
101685238:	add	x10, x10, #0xd50
10168523c:	ldr	x11, [sp, #0x248]
101685240:	add	x27, sp, #0x308
101685244:	stp	x10, x11, [x27]
101685248:	ldr	x10, [sp, #0x108]
10168524c:	ldr	x12, [sp, #0x240]
101685250:	add	x27, sp, #0x318
101685254:	stp	x10, x12, [x27]
101685258:	ldr	x12, [sp, #0x100]
10168525c:	ldr	x13, [sp, #0x390]
101685260:	add	x27, sp, #0x328
101685264:	stp	x12, x13, [x27]
101685268:	ldr	x12, [sp, #0x398]
10168526c:	ldr	x14, [sp, #0x3a0]
101685270:	add	x27, sp, #0x338
101685274:	stp	x12, x14, [x27]
101685278:	ldr	x15, [sp, #0x3a8]
10168527c:	ldr	x16, [sp, #0x3b0]
101685280:	add	x27, sp, #0x348
101685284:	stp	x15, x16, [x27]
101685288:	ldr	x17, [sp, #0x378]
10168528c:	ldr	x0, [sp, #0x380]
101685290:	b	0x1016852a8
101685294:	ldr	x11, [sp, #0x238]
101685298:	add	x17, x11, #0x10
10168529c:	ldr	x11, [sp, #0x100]
1016852a0:	sub	x0, x11, #0x1
1016852a4:	mov	x7, x10
1016852a8:	cmp	x0, #0x0
1016852ac:	b.le	0x1016854e4
1016852b0:	str	x0, [sp, #0x100]
1016852b4:	str	x17, [sp, #0x238]
1016852b8:	ldp	x4, x5, [x17]
1016852bc:	str	x5, [sp, #0xf0]
1016852c0:	str	x4, [sp, #0x170]
1016852c4:	ldr	x6, [sp, #0x308]
1016852c8:	ldp	x0, x1, [x7, #0x8]
1016852cc:	ldr	x2, [x7, #0x18]
1016852d0:	orr	x3, xzr, #0x2
1016852d4:	add	x26, sp, #0x308
1016852d8:	blr	x6
1016852dc:	tbz	w0, #0x0, 0x1016852e8
1016852e0:	mov	x6, xzr
1016852e4:	b	0x101685310
1016852e8:	ldr	x6, [sp, #0x308]
1016852ec:	ldr	x7, [sp, #0x160]
1016852f0:	ldp	x0, x1, [x7, #0x20]
1016852f4:	ldr	x2, [x7, #0x30]
1016852f8:	mov	x3, xzr
1016852fc:	ldr	x4, [sp, #0x170]
101685300:	ldr	x5, [sp, #0xf0]
101685304:	add	x26, sp, #0x308
101685308:	blr	x6
10168530c:	eor	x6, x0, #0x1
101685310:	tbnz	w6, #0x0, 0x10168531c
101685314:	ldr	x10, [sp, #0x160]
101685318:	b	0x101685294
10168531c:	add	x10, sp, #0x2b8
101685320:	stp	xzr, xzr, [x10]
101685324:	stp	xzr, xzr, [x10, #0x10]
101685328:	stp	xzr, xzr, [x10, #0x20]
10168532c:	stp	xzr, xzr, [x10, #0x30]
101685330:	stp	xzr, xzr, [x10, #0x40]
101685334:	ldr	x5, [sp, #0x2e0]
101685338:	ldr	x8, [sp, #0x2f8]
10168533c:	ldr	x0, [sp, #0x248]
101685340:	ldr	x1, [sp, #0x108]
101685344:	add	x27, sp, #0x2b8
101685348:	stp	x0, x1, [x27]
10168534c:	ldr	x2, [sp, #0x170]
101685350:	ldr	x3, [sp, #0xf0]
101685354:	add	x27, sp, #0x2c8
101685358:	stp	x2, x3, [x27]
10168535c:	mov	x4, xzr
101685360:	mov	x6, xzr
101685364:	mov	x7, xzr
101685368:	mov	x9, xzr
10168536c:	bl	0x10101d460
101685370:	ldr	x10, [sp, #0x160]
101685374:	ldp	x11, x12, [x10, #0x38]
101685378:	ldr	x2, [x10, #0x48]
10168537c:	add	x27, sp, #0x2a8
101685380:	stp	x0, x1, [x27]
101685384:	add	x13, sp, #0x2a8
101685388:	mov	x9, xzr
10168538c:	b	0x101685398
101685390:	add	x13, x13, #0x10
101685394:	add	x9, x1, #0x1
101685398:	cmp	x9, #0x0
10168539c:	b.gt	0x1016854c0
1016853a0:	str	x2, [sp, #0xb0]
1016853a4:	str	x9, [sp, #0xf8]
1016853a8:	str	x11, [sp, #0x138]
1016853ac:	str	x12, [sp, #0xa0]
1016853b0:	str	x13, [sp, #0x230]
1016853b4:	ldp	x0, x14, [x13]
1016853b8:	str	x14, [sp, #0xe8]
1016853bc:	str	x0, [sp, #0x158]
1016853c0:	mov	x1, x9
1016853c4:	mov	x9, xzr
1016853c8:	b	0x1016853d0
1016853cc:	add	x9, x9, #0x1
1016853d0:	cmp	x9, x12
1016853d4:	b.ge	0x10168544c
1016853d8:	add	x15, x11, x9, lsl #4
1016853dc:	ldp	x15, x16, [x15]
1016853e0:	cmp	x16, x14
1016853e4:	b.ne	0x1016853cc
1016853e8:	str	x9, [sp, #0x68]
1016853ec:	mov	x1, x15
1016853f0:	mov	x2, x14
1016853f4:	bl	0x10000c320
1016853f8:	tbnz	w0, #0x0, 0x101685424
1016853fc:	ldr	x0, [sp, #0x158]
101685400:	ldr	x1, [sp, #0xf8]
101685404:	ldr	x2, [sp, #0xb0]
101685408:	ldr	x9, [sp, #0x68]
10168540c:	ldr	x10, [sp, #0x160]
101685410:	ldr	x11, [sp, #0x138]
101685414:	ldr	x12, [sp, #0xa0]
101685418:	ldr	x13, [sp, #0x230]
10168541c:	ldr	x14, [sp, #0xe8]
101685420:	b	0x1016853cc
101685424:	ldr	x0, [sp, #0x158]
101685428:	ldr	x1, [sp, #0xf8]
10168542c:	ldr	x2, [sp, #0xb0]
101685430:	ldr	x10, [sp, #0x160]
101685434:	ldr	x11, [sp, #0x138]
101685438:	ldr	x12, [sp, #0xa0]
10168543c:	ldr	x13, [sp, #0x230]
101685440:	ldr	x14, [sp, #0xe8]
101685444:	ldr	x3, [sp, #0x68]
101685448:	b	0x101685450
10168544c:	mov	x3, #-0x1
101685450:	tbz	x3, #0x3f, 0x101685390
101685454:	add	x12, x12, #0x1
101685458:	cmp	x2, x12
10168545c:	b.hs	0x101685494
101685460:	mov	x0, x11
101685464:	mov	x1, x12
101685468:	orr	x3, xzr, #0x1
10168546c:	adrp	x4, 28023 ; 0x1083fc000
101685470:	add	x4, x4, #0xdc8
101685474:	bl	0x10008c680
101685478:	ldr	x10, [sp, #0x160]
10168547c:	ldr	x13, [sp, #0x230]
101685480:	ldr	x14, [sp, #0xe8]
101685484:	mov	x12, x1
101685488:	mov	x11, x0
10168548c:	ldr	x0, [sp, #0x158]
101685490:	ldr	x1, [sp, #0xf8]
101685494:	sub	x15, x12, #0x1
101685498:	add	x15, x11, x15, lsl #4
10168549c:	str	x14, [x15, #0x8]
1016854a0:	adrp	x27, 44077 ; 0x10c2b2000
1016854a4:	ldr	w14, [x27, #0x360]
1016854a8:	cbz	w14, 0x1016854b8
1016854ac:	ldr	x14, [x15]
1016854b0:	bl	0x100091de0
1016854b4:	stp	x0, x14, [x25]
1016854b8:	str	x0, [x15]
1016854bc:	b	0x101685390
1016854c0:	stp	x12, x2, [x10, #0x40]
1016854c4:	adrp	x27, 44077 ; 0x10c2b2000
1016854c8:	ldr	w12, [x27, #0x360]
1016854cc:	cbz	w12, 0x1016854dc
1016854d0:	ldr	x12, [x10, #0x38]
1016854d4:	bl	0x100091de0
1016854d8:	stp	x11, x12, [x25]
1016854dc:	str	x11, [x10, #0x38]
1016854e0:	b	0x101685294
1016854e4:	ldr	x10, [sp, #0x168]
1016854e8:	ldp	x0, x11, [x10, #0x20]
1016854ec:	ldr	x2, [x10, #0x30]
1016854f0:	ldr	x12, [sp, #0x118]
1016854f4:	ldr	x13, [sp, #0x80]
1016854f8:	add	x27, sp, #0x298
1016854fc:	stp	x12, x13, [x27]
101685500:	add	x12, sp, #0x298
101685504:	mov	x9, xzr
101685508:	b	0x101685514
10168550c:	add	x12, x12, #0x10
101685510:	add	x9, x1, #0x1
101685514:	cmp	x9, #0x0
101685518:	b.gt	0x101685638
10168551c:	str	x2, [sp, #0xa8]
101685520:	str	x11, [sp, #0x98]
101685524:	str	x0, [sp, #0x130]
101685528:	str	x9, [sp, #0x108]
10168552c:	str	x12, [sp, #0x238]
101685530:	ldp	x13, x14, [x12]
101685534:	str	x14, [sp, #0xe0]
101685538:	str	x13, [sp, #0x150]
10168553c:	mov	x1, x9
101685540:	mov	x9, xzr
101685544:	b	0x10168554c
101685548:	add	x9, x9, #0x1
10168554c:	cmp	x9, x11
101685550:	b.ge	0x1016855cc
101685554:	add	x15, x0, x9, lsl #4
101685558:	ldp	x15, x16, [x15]
10168555c:	cmp	x16, x14
101685560:	b.ne	0x101685548
101685564:	str	x9, [sp, #0xd8]
101685568:	mov	x0, x13
10168556c:	mov	x1, x15
101685570:	mov	x2, x14
101685574:	bl	0x10000c320
101685578:	tbnz	w0, #0x0, 0x1016855a4
10168557c:	ldr	x0, [sp, #0x130]
101685580:	ldr	x1, [sp, #0x108]
101685584:	ldr	x2, [sp, #0xa8]
101685588:	ldr	x9, [sp, #0xd8]
10168558c:	ldr	x10, [sp, #0x168]
101685590:	ldr	x11, [sp, #0x98]
101685594:	ldr	x12, [sp, #0x238]
101685598:	ldr	x13, [sp, #0x150]
10168559c:	ldr	x14, [sp, #0xe0]
1016855a0:	b	0x101685548
1016855a4:	ldr	x0, [sp, #0x130]
1016855a8:	ldr	x1, [sp, #0x108]
1016855ac:	ldr	x2, [sp, #0xa8]
1016855b0:	ldr	x10, [sp, #0x168]
1016855b4:	ldr	x11, [sp, #0x98]
1016855b8:	ldr	x12, [sp, #0x238]
1016855bc:	ldr	x13, [sp, #0x150]
1016855c0:	ldr	x14, [sp, #0xe0]
1016855c4:	ldr	x3, [sp, #0xd8]
1016855c8:	b	0x1016855d0
1016855cc:	mov	x3, #-0x1
1016855d0:	tbz	x3, #0x3f, 0x10168550c
1016855d4:	add	x11, x11, #0x1
1016855d8:	cmp	x2, x11
1016855dc:	b.hs	0x10168560c
1016855e0:	mov	x1, x11
1016855e4:	orr	x3, xzr, #0x1
1016855e8:	adrp	x4, 28023 ; 0x1083fc000
1016855ec:	add	x4, x4, #0xdc8
1016855f0:	bl	0x10008c680
1016855f4:	ldr	x10, [sp, #0x168]
1016855f8:	ldr	x12, [sp, #0x238]
1016855fc:	ldr	x13, [sp, #0x150]
101685600:	ldr	x14, [sp, #0xe0]
101685604:	mov	x11, x1
101685608:	ldr	x1, [sp, #0x108]
10168560c:	sub	x15, x11, #0x1
101685610:	add	x15, x0, x15, lsl #4
101685614:	str	x14, [x15, #0x8]
101685618:	adrp	x27, 44077 ; 0x10c2b2000
10168561c:	ldr	w14, [x27, #0x360]
101685620:	cbz	w14, 0x101685630
101685624:	ldr	x14, [x15]
101685628:	bl	0x100091de0
10168562c:	stp	x13, x14, [x25]
101685630:	str	x13, [x15]
101685634:	b	0x10168550c
101685638:	stp	x11, x2, [x10, #0x28]
10168563c:	adrp	x27, 44077 ; 0x10c2b2000
101685640:	ldr	w11, [x27, #0x360]
101685644:	cbz	w11, 0x101684cc4
101685648:	ldr	x11, [x10, #0x20]
10168564c:	bl	0x100091de0
101685650:	stp	x0, x11, [x25]
101685654:	b	0x101684cc4
101685658:	ldp	x29, x30, [sp, #-0x8]
10168565c:	add	sp, sp, #0x360
101685660:	ret
101685664:	stp	x0, x1, [sp, #0x8]
101685668:	stp	x2, x3, [sp, #0x18]
10168566c:	stp	x4, x5, [sp, #0x28]
101685670:	stp	x6, x7, [sp, #0x38]
101685674:	stp	x8, x9, [sp, #0x48]
101685678:	mov	x3, x30
10168567c:	bl	0x10008fe50
101685680:	ldp	x0, x1, [sp, #0x8]
101685684:	ldp	x2, x3, [sp, #0x18]
101685688:	ldp	x4, x5, [sp, #0x28]
10168568c:	ldp	x6, x7, [sp, #0x38]
101685690:	ldp	x8, x9, [sp, #0x48]
101685694:	b	0x101684c00
101685698:	udf	#0x0
10168569c:	udf	#0x0

# ====== 0x1016856a0  google3/third_party/jetski/admin_controls/admincontrols.denyBrowserGrants ======
1016856a0:	ldr	x16, [x28, #0x10]
1016856a4:	sub	x17, sp, #0x100
1016856a8:	cmp	x17, x16
1016856ac:	b.ls	0x101685d94
1016856b0:	sub	x20, sp, #0x180
1016856b4:	stp	x29, x30, [x20, #-0x8]
1016856b8:	mov	sp, x20
1016856bc:	sub	x29, sp, #0x8
1016856c0:	str	x0, [sp, #0x188]
1016856c4:	ldr	x5, [x0, #0x8]
1016856c8:	cbnz	x5, 0x101685704
1016856cc:	adrp	x0, 30828 ; 0x108ef1000
1016856d0:	add	x0, x0, #0xc08
1016856d4:	bl	0x100021410
1016856d8:	adrp	x27, 44077 ; 0x10c2b2000
1016856dc:	ldr	w1, [x27, #0x360]
1016856e0:	cbnz	w1, 0x1016856ec
1016856e4:	ldr	x5, [sp, #0x188]
1016856e8:	b	0x1016856fc
1016856ec:	ldr	x5, [sp, #0x188]
1016856f0:	ldr	x6, [x5, #0x8]
1016856f4:	bl	0x100091de0
1016856f8:	stp	x0, x6, [x25]
1016856fc:	str	x0, [x5, #0x8]
101685700:	mov	x0, x5
101685704:	ldr	x5, [x0, #0x8]
101685708:	ldr	x5, [x5, #0x30]
10168570c:	cbnz	x5, 0x101685748
101685710:	adrp	x0, 30873 ; 0x108f1e000
101685714:	add	x0, x0, #0x6a0
101685718:	bl	0x100021410
10168571c:	ldr	x1, [sp, #0x188]
101685720:	ldr	x2, [x1, #0x8]
101685724:	ldrsb	x27, [x2]
101685728:	adrp	x27, 44077 ; 0x10c2b2000
10168572c:	ldr	w3, [x27, #0x360]
101685730:	cbz	w3, 0x101685740
101685734:	ldr	x5, [x2, #0x30]
101685738:	bl	0x100091de0
10168573c:	stp	x0, x5, [x25]
101685740:	str	x0, [x2, #0x30]
101685744:	mov	x0, x1
101685748:	ldr	x5, [x0, #0x8]
10168574c:	ldr	x5, [x5, #0x30]
101685750:	ldr	x5, [x5, #0xb8]
101685754:	cbnz	x5, 0x10168579c
101685758:	mov	x0, #0x48
10168575c:	adrp	x1, 30422 ; 0x108d5b000
101685760:	add	x1, x1, #0x6e8
101685764:	orr	x2, xzr, #0x1
101685768:	bl	0x100022e60
10168576c:	ldr	x3, [sp, #0x188]
101685770:	ldr	x4, [x3, #0x8]
101685774:	ldr	x4, [x4, #0x30]
101685778:	ldrsb	x27, [x4]
10168577c:	adrp	x27, 44077 ; 0x10c2b2000
101685780:	ldr	w5, [x27, #0x360]
101685784:	cbz	w5, 0x101685794
101685788:	ldr	x5, [x4, #0xb8]
10168578c:	bl	0x100091de0
101685790:	stp	x0, x5, [x25]
101685794:	str	x0, [x4, #0xb8]
101685798:	mov	x0, x3
10168579c:	ldr	x5, [x0, #0x8]
1016857a0:	ldr	x5, [x5, #0x30]
1016857a4:	ldr	x5, [x5, #0xb8]
1016857a8:	ldr	x5, [x5, #0x10]
1016857ac:	cbnz	x5, 0x1016857f0
1016857b0:	adrp	x0, 30045 ; 0x108be2000
1016857b4:	add	x0, x0, #0xec0
1016857b8:	bl	0x100021410
1016857bc:	ldr	x1, [sp, #0x188]
1016857c0:	ldr	x1, [x1, #0x8]
1016857c4:	ldr	x1, [x1, #0x30]
1016857c8:	ldr	x1, [x1, #0xb8]
1016857cc:	ldrsb	x27, [x1]
1016857d0:	adrp	x27, 44077 ; 0x10c2b2000
1016857d4:	ldr	w2, [x27, #0x360]
1016857d8:	cbz	w2, 0x1016857e8
1016857dc:	ldr	x5, [x1, #0x10]
1016857e0:	bl	0x100091de0
1016857e4:	stp	x0, x5, [x25]
1016857e8:	str	x0, [x1, #0x10]
1016857ec:	mov	x5, x0
1016857f0:	str	x5, [sp, #0xd8]
1016857f4:	adrp	x6, 7450 ; 0x10339f000
1016857f8:	add	x6, x6, #0xfdb
1016857fc:	orr	x7, xzr, #0xe
101685800:	stp	x6, x7, [sp, #0x130]
101685804:	adrp	x6, 7471 ; 0x1033b4000
101685808:	add	x6, x6, #0xbf4
10168580c:	orr	x7, xzr, #0xf
101685810:	stp	x6, x7, [sp, #0x140]
101685814:	adrp	x6, 7591 ; 0x10342c000
101685818:	add	x6, x6, #0xbe5
10168581c:	mov	x7, #0x16
101685820:	stp	x6, x7, [sp, #0x150]
101685824:	adrp	x6, 7597 ; 0x103432000
101685828:	add	x6, x6, #0x805
10168582c:	stp	x6, x7, [sp, #0x160]
101685830:	add	x6, sp, #0x130
101685834:	mov	x7, xzr
101685838:	mov	x8, xzr
10168583c:	mov	x0, xzr
101685840:	b	0x10168584c
101685844:	add	x6, x6, #0x10
101685848:	add	x7, x7, #0x1
10168584c:	cmp	x7, #0x4
101685850:	b.ge	0x101685d88
101685854:	str	x7, [sp, #0xa8]
101685858:	strb	w8, [sp, #0x57]
10168585c:	str	x6, [sp, #0xe8]
101685860:	ldp	x1, x2, [x6]
101685864:	str	x2, [sp, #0x98]
101685868:	str	x1, [sp, #0xe0]
10168586c:	ldp	x9, x10, [x5, #0x8]
101685870:	mov	x11, xzr
101685874:	mov	x3, x1
101685878:	mov	x1, xzr
10168587c:	mov	x4, xzr
101685880:	b	0x101685890
101685884:	add	x9, x9, #0x10
101685888:	sub	x10, x10, #0x1
10168588c:	mov	x11, x14
101685890:	strb	w0, [sp, #0x56]
101685894:	cmp	x10, #0x0
101685898:	b.le	0x1016859f0
10168589c:	str	x10, [sp, #0xa0]
1016858a0:	str	x9, [sp, #0x170]
1016858a4:	ldp	x12, x13, [x9]
1016858a8:	str	x13, [sp, #0x68]
1016858ac:	str	x12, [sp, #0xb8]
1016858b0:	cmp	x13, x2
1016858b4:	b.ne	0x101685940
1016858b8:	str	x11, [sp, #0x80]
1016858bc:	str	x1, [sp, #0xd0]
1016858c0:	str	x4, [sp, #0x90]
1016858c4:	mov	x0, x12
1016858c8:	mov	x1, x3
1016858cc:	mov	x2, x13
1016858d0:	bl	0x10000c320
1016858d4:	tbz	w0, #0x0, 0x101685908
1016858d8:	ldr	x2, [sp, #0x98]
1016858dc:	ldp	x5, x3, [sp, #0xd8]
1016858e0:	ldr	x6, [sp, #0xe8]
1016858e4:	ldr	x7, [sp, #0xa8]
1016858e8:	ldrb	w8, [sp, #0x57]
1016858ec:	ldr	x9, [sp, #0x170]
1016858f0:	ldr	x10, [sp, #0xa0]
1016858f4:	ldr	x14, [sp, #0x80]
1016858f8:	ldr	x4, [sp, #0x90]
1016858fc:	ldrb	w0, [sp, #0x56]
101685900:	ldr	x1, [sp, #0xd0]
101685904:	b	0x101685884
101685908:	ldrb	w0, [sp, #0x56]
10168590c:	ldr	x1, [sp, #0xd0]
101685910:	ldr	x2, [sp, #0x98]
101685914:	ldr	x3, [sp, #0xe0]
101685918:	ldr	x4, [sp, #0x90]
10168591c:	ldr	x5, [sp, #0xd8]
101685920:	ldr	x6, [sp, #0xe8]
101685924:	ldr	x7, [sp, #0xa8]
101685928:	ldrb	w8, [sp, #0x57]
10168592c:	ldr	x9, [sp, #0x170]
101685930:	ldr	x10, [sp, #0xa0]
101685934:	ldr	x11, [sp, #0x80]
101685938:	ldr	x12, [sp, #0xb8]
10168593c:	ldr	x13, [sp, #0x68]
101685940:	add	x14, x11, #0x1
101685944:	cmp	x4, x14
101685948:	b.hs	0x1016859c4
10168594c:	cmp	x14, #0x2
101685950:	b.gt	0x101685974
101685954:	tbnz	w0, #0x0, 0x101685974
101685958:	cbnz	x11, 0x101685974
10168595c:	add	x1, sp, #0x110
101685960:	stp	xzr, xzr, [x1]
101685964:	stp	xzr, xzr, [x1, #0x10]
101685968:	orr	x4, xzr, #0x2
10168596c:	orr	x0, xzr, #0x1
101685970:	b	0x1016859c4
101685974:	mov	x0, x1
101685978:	mov	x1, x14
10168597c:	mov	x2, x4
101685980:	orr	x3, xzr, #0x1
101685984:	adrp	x4, 28023 ; 0x1083fc000
101685988:	add	x4, x4, #0xdc8
10168598c:	bl	0x10008c680
101685990:	ldp	x5, x3, [sp, #0xd8]
101685994:	ldr	x6, [sp, #0xe8]
101685998:	ldr	x7, [sp, #0xa8]
10168599c:	ldrb	w8, [sp, #0x57]
1016859a0:	ldr	x9, [sp, #0x170]
1016859a4:	ldr	x10, [sp, #0xa0]
1016859a8:	ldr	x12, [sp, #0xb8]
1016859ac:	ldr	x13, [sp, #0x68]
1016859b0:	mov	x14, x1
1016859b4:	mov	x1, x0
1016859b8:	mov	x4, x2
1016859bc:	ldrb	w0, [sp, #0x56]
1016859c0:	ldr	x2, [sp, #0x98]
1016859c4:	sub	x11, x14, #0x1
1016859c8:	add	x11, x1, x11, lsl #4
1016859cc:	str	x13, [x11, #0x8]
1016859d0:	adrp	x27, 44077 ; 0x10c2b2000
1016859d4:	ldr	w13, [x27, #0x360]
1016859d8:	cbz	w13, 0x1016859e8
1016859dc:	ldr	x13, [x11]
1016859e0:	bl	0x100091de0
1016859e4:	stp	x12, x13, [x25]
1016859e8:	str	x12, [x11]
1016859ec:	b	0x101685884
1016859f0:	add	x9, sp, #0x180
1016859f4:	mov	x10, sp
1016859f8:	sub	x9, x9, x10
1016859fc:	mov	x12, x1
101685a00:	sub	x12, x12, x10
101685a04:	cmp	x12, x9
101685a08:	b.hs	0x101685a44
101685a0c:	adrp	x0, 28023 ; 0x1083fc000
101685a10:	add	x0, x0, #0xdc8
101685a14:	mov	x2, x11
101685a18:	bl	0x100068870
101685a1c:	ldp	x5, x3, [sp, #0xd8]
101685a20:	ldr	x6, [sp, #0xe8]
101685a24:	ldr	x7, [sp, #0xa8]
101685a28:	ldrb	w8, [sp, #0x57]
101685a2c:	mov	x10, sp
101685a30:	mov	x11, x1
101685a34:	mov	x4, x2
101685a38:	mov	x1, x0
101685a3c:	ldrb	w0, [sp, #0x56]
101685a40:	ldr	x2, [sp, #0x98]
101685a44:	stp	x11, x4, [x5, #0x10]
101685a48:	adrp	x27, 44077 ; 0x10c2b2000
101685a4c:	ldr	w9, [x27, #0x360]
101685a50:	cbz	w9, 0x101685a60
101685a54:	ldr	x9, [x5, #0x8]
101685a58:	bl	0x100091de0
101685a5c:	stp	x1, x9, [x25]
101685a60:	str	x1, [x5, #0x8]
101685a64:	ldp	x9, x11, [x5, #0x38]
101685a68:	mov	x12, xzr
101685a6c:	mov	x1, xzr
101685a70:	mov	x4, xzr
101685a74:	b	0x101685a84
101685a78:	add	x9, x9, #0x10
101685a7c:	sub	x11, x11, #0x1
101685a80:	mov	x12, x15
101685a84:	strb	w8, [sp, #0x57]
101685a88:	cmp	x11, #0x0
101685a8c:	b.le	0x101685bf0
101685a90:	str	x11, [sp, #0xa0]
101685a94:	str	x9, [sp, #0x170]
101685a98:	ldp	x13, x14, [x9]
101685a9c:	str	x14, [sp, #0x60]
101685aa0:	str	x13, [sp, #0xb0]
101685aa4:	cmp	x14, x2
101685aa8:	b.ne	0x101685b3c
101685aac:	str	x1, [sp, #0xc8]
101685ab0:	str	x12, [sp, #0x78]
101685ab4:	str	x4, [sp, #0x88]
101685ab8:	mov	x0, x13
101685abc:	mov	x1, x3
101685ac0:	mov	x2, x14
101685ac4:	bl	0x10000c320
101685ac8:	tbz	w0, #0x0, 0x101685b00
101685acc:	ldrb	w0, [sp, #0x56]
101685ad0:	ldr	x2, [sp, #0x98]
101685ad4:	ldp	x5, x3, [sp, #0xd8]
101685ad8:	ldr	x6, [sp, #0xe8]
101685adc:	ldr	x7, [sp, #0xa8]
101685ae0:	ldr	x9, [sp, #0x170]
101685ae4:	mov	x10, sp
101685ae8:	ldr	x11, [sp, #0xa0]
101685aec:	ldr	x4, [sp, #0x88]
101685af0:	ldr	x15, [sp, #0x78]
101685af4:	ldrb	w8, [sp, #0x57]
101685af8:	ldr	x1, [sp, #0xc8]
101685afc:	b	0x101685a78
101685b00:	ldrb	w0, [sp, #0x56]
101685b04:	ldr	x1, [sp, #0xc8]
101685b08:	ldr	x2, [sp, #0x98]
101685b0c:	ldr	x3, [sp, #0xe0]
101685b10:	ldr	x4, [sp, #0x88]
101685b14:	ldr	x5, [sp, #0xd8]
101685b18:	ldr	x6, [sp, #0xe8]
101685b1c:	ldr	x7, [sp, #0xa8]
101685b20:	ldrb	w8, [sp, #0x57]
101685b24:	ldr	x9, [sp, #0x170]
101685b28:	mov	x10, sp
101685b2c:	ldr	x11, [sp, #0xa0]
101685b30:	ldr	x12, [sp, #0x78]
101685b34:	ldr	x13, [sp, #0xb0]
101685b38:	ldr	x14, [sp, #0x60]
101685b3c:	add	x15, x12, #0x1
101685b40:	cmp	x4, x15
101685b44:	b.hs	0x101685bc4
101685b48:	cmp	x15, #0x2
101685b4c:	b.gt	0x101685b70
101685b50:	tbnz	w8, #0x0, 0x101685b70
101685b54:	cbnz	x12, 0x101685b70
101685b58:	add	x1, sp, #0xf0
101685b5c:	stp	xzr, xzr, [x1]
101685b60:	stp	xzr, xzr, [x1, #0x10]
101685b64:	orr	x4, xzr, #0x2
101685b68:	orr	x8, xzr, #0x1
101685b6c:	b	0x101685bc4
101685b70:	mov	x0, x1
101685b74:	mov	x1, x15
101685b78:	mov	x2, x4
101685b7c:	orr	x3, xzr, #0x1
101685b80:	adrp	x4, 28023 ; 0x1083fc000
101685b84:	add	x4, x4, #0xdc8
101685b88:	bl	0x10008c680
101685b8c:	ldp	x5, x3, [sp, #0xd8]
101685b90:	ldr	x6, [sp, #0xe8]
101685b94:	ldr	x7, [sp, #0xa8]
101685b98:	ldr	x9, [sp, #0x170]
101685b9c:	mov	x10, sp
101685ba0:	ldr	x11, [sp, #0xa0]
101685ba4:	ldr	x13, [sp, #0xb0]
101685ba8:	ldr	x14, [sp, #0x60]
101685bac:	mov	x15, x1
101685bb0:	mov	x1, x0
101685bb4:	mov	x4, x2
101685bb8:	ldrb	w8, [sp, #0x57]
101685bbc:	ldrb	w0, [sp, #0x56]
101685bc0:	ldr	x2, [sp, #0x98]
101685bc4:	sub	x12, x15, #0x1
101685bc8:	add	x12, x1, x12, lsl #4
101685bcc:	str	x14, [x12, #0x8]
101685bd0:	adrp	x27, 44077 ; 0x10c2b2000
101685bd4:	ldr	w14, [x27, #0x360]
101685bd8:	cbz	w14, 0x101685be8
101685bdc:	ldr	x14, [x12]
101685be0:	bl	0x100091de0
101685be4:	stp	x13, x14, [x25]
101685be8:	str	x13, [x12]
101685bec:	b	0x101685a78
101685bf0:	add	x9, sp, #0x180
101685bf4:	sub	x9, x9, x10
101685bf8:	mov	x11, x1
101685bfc:	sub	x11, x11, x10
101685c00:	cmp	x11, x9
101685c04:	b.hs	0x101685c3c
101685c08:	adrp	x0, 28023 ; 0x1083fc000
101685c0c:	add	x0, x0, #0xdc8
101685c10:	mov	x2, x12
101685c14:	bl	0x100068870
101685c18:	ldp	x5, x3, [sp, #0xd8]
101685c1c:	ldr	x6, [sp, #0xe8]
101685c20:	ldr	x7, [sp, #0xa8]
101685c24:	ldrb	w8, [sp, #0x57]
101685c28:	mov	x12, x1
101685c2c:	mov	x4, x2
101685c30:	mov	x1, x0
101685c34:	ldrb	w0, [sp, #0x56]
101685c38:	ldr	x2, [sp, #0x98]
101685c3c:	stp	x12, x4, [x5, #0x40]
101685c40:	adrp	x27, 44077 ; 0x10c2b2000
101685c44:	ldr	w9, [x27, #0x360]
101685c48:	cbz	w9, 0x101685c58
101685c4c:	ldr	x9, [x5, #0x38]
101685c50:	bl	0x100091de0
101685c54:	stp	x1, x9, [x25]
101685c58:	str	x1, [x5, #0x38]
101685c5c:	ldp	x9, x11, [x5, #0x20]
101685c60:	str	x9, [sp, #0xc0]
101685c64:	str	x11, [sp, #0x70]
101685c68:	mov	x12, xzr
101685c6c:	b	0x101685c74
101685c70:	add	x12, x12, #0x1
101685c74:	cmp	x12, x11
101685c78:	b.ge	0x101685cec
101685c7c:	add	x13, x9, x12, lsl #4
101685c80:	ldp	x1, x13, [x13]
101685c84:	cmp	x13, x2
101685c88:	b.ne	0x101685c70
101685c8c:	str	x12, [sp, #0x58]
101685c90:	mov	x0, x3
101685c94:	bl	0x10000c320
101685c98:	tbnz	w0, #0x0, 0x101685cc4
101685c9c:	ldrb	w0, [sp, #0x56]
101685ca0:	ldr	x2, [sp, #0x98]
101685ca4:	ldp	x5, x3, [sp, #0xd8]
101685ca8:	ldr	x6, [sp, #0xe8]
101685cac:	ldr	x7, [sp, #0xa8]
101685cb0:	ldrb	w8, [sp, #0x57]
101685cb4:	ldr	x9, [sp, #0xc0]
101685cb8:	ldr	x11, [sp, #0x70]
101685cbc:	ldr	x12, [sp, #0x58]
101685cc0:	b	0x101685c70
101685cc4:	ldrb	w0, [sp, #0x56]
101685cc8:	ldr	x2, [sp, #0x98]
101685ccc:	ldp	x5, x3, [sp, #0xd8]
101685cd0:	ldr	x6, [sp, #0xe8]
101685cd4:	ldr	x7, [sp, #0xa8]
101685cd8:	ldrb	w8, [sp, #0x57]
101685cdc:	ldr	x9, [sp, #0xc0]
101685ce0:	ldr	x11, [sp, #0x70]
101685ce4:	ldr	x1, [sp, #0x58]
101685ce8:	b	0x101685cf0
101685cec:	mov	x1, #-0x1
101685cf0:	tbz	x1, #0x3f, 0x101685844
101685cf4:	ldr	x12, [x5, #0x30]
101685cf8:	add	x1, x11, #0x1
101685cfc:	cmp	x12, x1
101685d00:	b.hs	0x101685d58
101685d04:	mov	x0, x9
101685d08:	mov	x2, x12
101685d0c:	orr	x3, xzr, #0x1
101685d10:	adrp	x4, 28023 ; 0x1083fc000
101685d14:	add	x4, x4, #0xdc8
101685d18:	bl	0x10008c680
101685d1c:	ldr	x5, [sp, #0xd8]
101685d20:	str	x2, [x5, #0x30]
101685d24:	adrp	x27, 44077 ; 0x10c2b2000
101685d28:	ldr	w6, [x27, #0x360]
101685d2c:	cbz	w6, 0x101685d3c
101685d30:	ldr	x6, [x5, #0x20]
101685d34:	bl	0x100091de0
101685d38:	stp	x0, x6, [x25]
101685d3c:	str	x0, [x5, #0x20]
101685d40:	ldr	x2, [sp, #0x98]
101685d44:	ldp	x3, x6, [sp, #0xe0]
101685d48:	ldr	x7, [sp, #0xa8]
101685d4c:	ldrb	w8, [sp, #0x57]
101685d50:	mov	x9, x0
101685d54:	ldrb	w0, [sp, #0x56]
101685d58:	str	x1, [x5, #0x28]
101685d5c:	sub	x11, x1, #0x1
101685d60:	add	x9, x9, x11, lsl #4
101685d64:	str	x2, [x9, #0x8]
101685d68:	adrp	x27, 44077 ; 0x10c2b2000
101685d6c:	ldr	w11, [x27, #0x360]
101685d70:	cbz	w11, 0x101685d80
101685d74:	ldr	x11, [x9]
101685d78:	bl	0x100091de0
101685d7c:	stp	x3, x11, [x25]
101685d80:	str	x3, [x9]
101685d84:	b	0x101685844
101685d88:	ldp	x29, x30, [sp, #-0x8]
101685d8c:	add	sp, sp, #0x180
101685d90:	ret
101685d94:	str	x0, [sp, #0x8]
101685d98:	mov	x3, x30
101685d9c:	bl	0x10008fe50
101685da0:	ldr	x0, [sp, #0x8]
101685da4:	b	0x1016856a0
101685da8:	udf	#0x0
101685dac:	udf	#0x0

# ====== 0x101685db0  google3/third_party/jetski/admin_controls/admincontrols.updateJsPolicyGrants ======
101685db0:	ldr	x16, [x28, #0x10]
101685db4:	cmp	sp, x16
101685db8:	b.ls	0x101685e54
101685dbc:	str	x30, [sp, #-0x30]!
101685dc0:	stur	x29, [sp, #-0x8]
101685dc4:	sub	x29, sp, #0x8
101685dc8:	ldr	x2, [x0, #0x8]
101685dcc:	cbz	x2, 0x101685e48
101685dd0:	ldr	x2, [x2, #0x30]
101685dd4:	cbz	x2, 0x101685e48
101685dd8:	ldr	x2, [x2, #0xb8]
101685ddc:	cbz	x2, 0x101685e48
101685de0:	ldr	x2, [x2, #0x10]
101685de4:	cbnz	x2, 0x101685e34
101685de8:	str	x0, [sp, #0x38]
101685dec:	str	w1, [sp, #0x40]
101685df0:	adrp	x0, 30045 ; 0x108be2000
101685df4:	add	x0, x0, #0xec0
101685df8:	bl	0x100021410
101685dfc:	ldr	x1, [sp, #0x38]
101685e00:	ldr	x1, [x1, #0x8]
101685e04:	ldr	x1, [x1, #0x30]
101685e08:	ldr	x1, [x1, #0xb8]
101685e0c:	ldrsb	x27, [x1]
101685e10:	adrp	x27, 44077 ; 0x10c2b2000
101685e14:	ldr	w2, [x27, #0x360]
101685e18:	cbz	w2, 0x101685e28
101685e1c:	ldr	x2, [x1, #0x10]
101685e20:	bl	0x100091de0
101685e24:	stp	x0, x2, [x25]
101685e28:	str	x0, [x1, #0x10]
101685e2c:	ldrsw	x1, [sp, #0x40]
101685e30:	mov	x2, x0
101685e34:	mov	x0, x2
101685e38:	bl	0x10101a2b0
101685e3c:	ldur	x29, [sp, #-0x8]
101685e40:	ldr	x30, [sp], #0x30
101685e44:	ret
101685e48:	ldur	x29, [sp, #-0x8]
101685e4c:	ldr	x30, [sp], #0x30
101685e50:	ret
101685e54:	str	x0, [sp, #0x8]
101685e58:	str	w1, [sp, #0x10]
101685e5c:	mov	x3, x30
101685e60:	bl	0x10008fe50
101685e64:	ldr	x0, [sp, #0x8]
101685e68:	ldrsw	x1, [sp, #0x10]
101685e6c:	b	0x101685db0

# ====== 0x101685e70  google3/third_party/jetski/admin_controls/admincontrols.(*AdminSettings).ToEffectiveAdminControlsProto ======
101685e70:	ldr	x16, [x28, #0x10]
101685e74:	sub	x17, sp, #0x70
101685e78:	cmp	x17, x16
101685e7c:	b.ls	0x10168651c
101685e80:	str	x30, [sp, #-0xf0]!
101685e84:	stur	x29, [sp, #-0x8]
101685e88:	sub	x29, sp, #0x8
101685e8c:	str	x0, [sp, #0xf8]
101685e90:	orr	x3, xzr, #0x3
101685e94:	cmp	w3, #0x1
101685e98:	b.eq	0x101685f08
101685e9c:	cmp	w3, #0x2
101685ea0:	b.eq	0x101685ee4
101685ea4:	cmp	w3, #0x3
101685ea8:	b.ne	0x101685ecc
101685eac:	mov	x0, #0x28
101685eb0:	adrp	x1, 30056 ; 0x108bed000
101685eb4:	add	x1, x1, #0xf0
101685eb8:	orr	x2, xzr, #0x1
101685ebc:	bl	0x100022750
101685ec0:	mov	x3, #0x300000003
101685ec4:	stur	x3, [x0, #0xc]
101685ec8:	b	0x101685f2c
101685ecc:	mov	x0, #0x28
101685ed0:	adrp	x1, 30056 ; 0x108bed000
101685ed4:	add	x1, x1, #0xf0
101685ed8:	orr	x2, xzr, #0x1
101685edc:	bl	0x100022750
101685ee0:	b	0x101685f2c
101685ee4:	mov	x0, #0x28
101685ee8:	adrp	x1, 30056 ; 0x108bed000
101685eec:	add	x1, x1, #0xf0
101685ef0:	orr	x2, xzr, #0x1
101685ef4:	bl	0x100022750
101685ef8:	mov	x3, #0x2
101685efc:	movk	x3, #0x1, lsl #32
101685f00:	stur	x3, [x0, #0xc]
101685f04:	b	0x101685f2c
101685f08:	mov	x0, #0x28
101685f0c:	adrp	x1, 30056 ; 0x108bed000
101685f10:	add	x1, x1, #0xf0
101685f14:	orr	x2, xzr, #0x1
101685f18:	bl	0x100022750
101685f1c:	orr	x2, xzr, #0x1
101685f20:	strb	w2, [x0, #0x8]
101685f24:	mov	x3, #0x200000002
101685f28:	stur	x3, [x0, #0xc]
101685f2c:	str	x0, [sp, #0x90]
101685f30:	mov	x0, #0x48
101685f34:	adrp	x1, 30425 ; 0x108d5e000
101685f38:	add	x1, x1, #0x7a8
101685f3c:	orr	x2, xzr, #0x1
101685f40:	bl	0x100022e60
101685f44:	adrp	x27, 44077 ; 0x10c2b2000
101685f48:	ldr	w3, [x27, #0x360]
101685f4c:	cbnz	w3, 0x101685f58
101685f50:	ldr	x3, [sp, #0x90]
101685f54:	b	0x101685f64
101685f58:	bl	0x100091dd0
101685f5c:	ldr	x3, [sp, #0x90]
101685f60:	str	x3, [x25]
101685f64:	str	x0, [sp, #0x98]
101685f68:	str	x3, [x0, #0x8]
101685f6c:	orr	x0, xzr, #0x38
101685f70:	adrp	x1, 30056 ; 0x108bed000
101685f74:	add	x1, x1, #0x1e0
101685f78:	orr	x2, xzr, #0x1
101685f7c:	bl	0x100022b20
101685f80:	orr	x2, xzr, #0x1
101685f84:	strb	w2, [x0, #0x8]
101685f88:	orr	x3, xzr, #0x3
101685f8c:	str	w3, [x0, #0xc]
101685f90:	adrp	x27, 44077 ; 0x10c2b2000
101685f94:	ldr	w3, [x27, #0x360]
101685f98:	cbnz	w3, 0x101685fa4
101685f9c:	ldr	x3, [sp, #0x98]
101685fa0:	b	0x101685fb4
101685fa4:	ldr	x3, [sp, #0x98]
101685fa8:	ldr	x4, [x3, #0x28]
101685fac:	bl	0x100091de0
101685fb0:	stp	x0, x4, [x25]
101685fb4:	str	x0, [x3, #0x28]
101685fb8:	mov	x0, #0x28
101685fbc:	adrp	x1, 29805 ; 0x108af2000
101685fc0:	add	x1, x1, #0x3e8
101685fc4:	bl	0x100022750
101685fc8:	orr	x2, xzr, #0x1
101685fcc:	strb	w2, [x0, #0x8]
101685fd0:	adrp	x27, 44077 ; 0x10c2b2000
101685fd4:	ldr	w3, [x27, #0x360]
101685fd8:	cbnz	w3, 0x101685fe4
101685fdc:	ldr	x3, [sp, #0x98]
101685fe0:	b	0x101685ff4
101685fe4:	ldr	x3, [sp, #0x98]
101685fe8:	ldr	x4, [x3, #0x10]
101685fec:	bl	0x100091de0
101685ff0:	stp	x0, x4, [x25]
101685ff4:	str	x0, [x3, #0x10]
101685ff8:	mov	x0, #0x28
101685ffc:	adrp	x1, 29805 ; 0x108af2000
101686000:	add	x1, x1, #0x160
101686004:	bl	0x100022750
101686008:	str	x0, [sp, #0xd8]
10168600c:	orr	x2, xzr, #0x1
101686010:	strb	w2, [x0, #0x8]
101686014:	orr	x0, xzr, #0x20
101686018:	adrp	x1, 29804 ; 0x108af2000
10168601c:	add	x1, x1, #0x238
101686020:	bl	0x100022410
101686024:	adrp	x27, 44076 ; 0x10c2b2000
101686028:	ldr	w3, [x27, #0x360]
10168602c:	cbnz	w3, 0x10168603c
101686030:	ldr	x5, [sp, #0x98]
101686034:	ldr	x7, [sp, #0xd8]
101686038:	b	0x101686058
10168603c:	ldr	x5, [sp, #0x98]
101686040:	ldr	x6, [x5, #0x20]
101686044:	ldr	x7, [sp, #0xd8]
101686048:	ldr	x8, [x7, #0x10]
10168604c:	bl	0x100091e00
101686050:	stp	x0, x8, [x25]
101686054:	stp	x7, x6, [x25, #0x10]
101686058:	str	x0, [x7, #0x10]
10168605c:	str	x7, [x5, #0x20]
101686060:	ldr	x0, [sp, #0xf8]
101686064:	cbz	x0, 0x10168650c
101686068:	ldr	x6, [x0, #0x28]
10168606c:	cbz	x6, 0x101686200
101686070:	ldp	x6, x7, [x6]
101686074:	cbz	x7, 0x101686200
101686078:	cmp	x7, #0x5
10168607c:	b.ne	0x1016860a8
101686080:	ldr	w3, [x6]
101686084:	mov	x4, #0x7574
101686088:	movk	x4, #0x6272, lsl #16
10168608c:	cmp	w3, w4
101686090:	b.ne	0x101686138
101686094:	ldrb	w3, [x6, #0x4]
101686098:	cmp	w3, #0x6f
10168609c:	b.ne	0x101686138
1016860a0:	orr	x1, xzr, #0x3
1016860a4:	b	0x10168613c
1016860a8:	cmp	x7, #0x7
1016860ac:	b.ne	0x1016860e8
1016860b0:	ldr	w3, [x6]
1016860b4:	mov	x4, #0x6564
1016860b8:	movk	x4, #0x6166, lsl #16
1016860bc:	cmp	w3, w4
1016860c0:	b.ne	0x101686138
1016860c4:	ldrh	w3, [x6, #0x4]
1016860c8:	mov	x4, #0x6c75
1016860cc:	cmp	w3, w4
1016860d0:	b.ne	0x101686138
1016860d4:	ldrb	w3, [x6, #0x6]
1016860d8:	cmp	w3, #0x74
1016860dc:	b.ne	0x101686138
1016860e0:	orr	x1, xzr, #0x1
1016860e4:	b	0x10168613c
1016860e8:	cmp	x7, #0xe
1016860ec:	b.ne	0x101686138
1016860f0:	ldr	x3, [x6]
1016860f4:	mov	x4, #0x6572
1016860f8:	movk	x4, #0x7571, lsl #16
1016860fc:	movk	x4, #0x7365, lsl #32
101686100:	movk	x4, #0x5f74, lsl #48
101686104:	cmp	x3, x4
101686108:	b.ne	0x101686138
10168610c:	ldr	w3, [x6, #0x8]
101686110:	mov	x4, #0x6572
101686114:	movk	x4, #0x6976, lsl #16
101686118:	cmp	w3, w4
10168611c:	b.ne	0x101686138
101686120:	ldrh	w3, [x6, #0xc]
101686124:	mov	x4, #0x7765
101686128:	cmp	w3, w4
10168612c:	b.ne	0x101686138
101686130:	orr	x1, xzr, #0x2
101686134:	b	0x10168613c
101686138:	mov	x1, xzr
10168613c:	cmp	w1, #0x1
101686140:	b.eq	0x1016861b0
101686144:	cmp	w1, #0x2
101686148:	b.eq	0x10168618c
10168614c:	cmp	w1, #0x3
101686150:	b.ne	0x101686174
101686154:	mov	x0, #0x28
101686158:	adrp	x1, 30055 ; 0x108bed000
10168615c:	add	x1, x1, #0xf0
101686160:	orr	x2, xzr, #0x1
101686164:	bl	0x100022750
101686168:	mov	x3, #0x300000003
10168616c:	stur	x3, [x0, #0xc]
101686170:	b	0x1016861d4
101686174:	mov	x0, #0x28
101686178:	adrp	x1, 30055 ; 0x108bed000
10168617c:	add	x1, x1, #0xf0
101686180:	orr	x2, xzr, #0x1
101686184:	bl	0x100022750
101686188:	b	0x1016861d4
10168618c:	mov	x0, #0x28
101686190:	adrp	x1, 30055 ; 0x108bed000
101686194:	add	x1, x1, #0xf0
101686198:	orr	x2, xzr, #0x1
10168619c:	bl	0x100022750
1016861a0:	mov	x3, #0x2
1016861a4:	movk	x3, #0x1, lsl #32
1016861a8:	stur	x3, [x0, #0xc]
1016861ac:	b	0x1016861d4
1016861b0:	mov	x0, #0x28
1016861b4:	adrp	x1, 30055 ; 0x108bed000
1016861b8:	add	x1, x1, #0xf0
1016861bc:	orr	x2, xzr, #0x1
1016861c0:	bl	0x100022750
1016861c4:	orr	x3, xzr, #0x1
1016861c8:	strb	w3, [x0, #0x8]
1016861cc:	mov	x3, #0x200000002
1016861d0:	stur	x3, [x0, #0xc]
1016861d4:	adrp	x27, 44076 ; 0x10c2b2000
1016861d8:	ldr	w5, [x27, #0x360]
1016861dc:	cbnz	w5, 0x1016861e8
1016861e0:	ldr	x5, [sp, #0x98]
1016861e4:	b	0x1016861f8
1016861e8:	ldr	x5, [sp, #0x98]
1016861ec:	ldr	x6, [x5, #0x8]
1016861f0:	bl	0x100091de0
1016861f4:	stp	x0, x6, [x25]
1016861f8:	str	x0, [x5, #0x8]
1016861fc:	ldr	x0, [sp, #0xf8]
101686200:	ldr	x6, [x0, #0x30]
101686204:	cbz	x6, 0x101686390
101686208:	ldr	x7, [x6]
10168620c:	cbz	x7, 0x10168621c
101686210:	ldr	x8, [x5, #0x28]
101686214:	ldrb	w7, [x7]
101686218:	strb	w7, [x8, #0x8]
10168621c:	ldp	x7, x8, [x6, #0x8]
101686220:	cbz	x8, 0x1016862ec
101686224:	cmp	x8, #0x8
101686228:	b.ne	0x101686250
10168622c:	ldr	x7, [x7]
101686230:	mov	x8, #0x6964
101686234:	movk	x8, #0x6173, lsl #16
101686238:	movk	x8, #0x6c62, lsl #32
10168623c:	movk	x8, #0x6465, lsl #48
101686240:	cmp	x7, x8
101686244:	b.ne	0x1016862e0
101686248:	orr	x1, xzr, #0x1
10168624c:	b	0x1016862e4
101686250:	cmp	x8, #0xc
101686254:	b.ne	0x101686290
101686258:	ldr	x8, [x7]
10168625c:	mov	x9, #0x6f6e
101686260:	movk	x9, #0x5f74, lsl #16
101686264:	movk	x9, #0x6e65, lsl #32
101686268:	movk	x9, #0x6f66, lsl #48
10168626c:	cmp	x8, x9
101686270:	b.ne	0x1016862e0
101686274:	ldr	w7, [x7, #0x8]
101686278:	mov	x8, #0x6372
10168627c:	movk	x8, #0x6465, lsl #16
101686280:	cmp	w7, w8
101686284:	b.ne	0x1016862e0
101686288:	orr	x1, xzr, #0x3
10168628c:	b	0x1016862e4
101686290:	cmp	x8, #0xe
101686294:	b.ne	0x1016862e0
101686298:	ldr	x8, [x7]
10168629c:	mov	x9, #0x6572
1016862a0:	movk	x9, #0x7571, lsl #16
1016862a4:	movk	x9, #0x7365, lsl #32
1016862a8:	movk	x9, #0x5f74, lsl #48
1016862ac:	cmp	x8, x9
1016862b0:	b.ne	0x1016862e0
1016862b4:	ldr	w8, [x7, #0x8]
1016862b8:	mov	x9, #0x6572
1016862bc:	movk	x9, #0x6976, lsl #16
1016862c0:	cmp	w8, w9
1016862c4:	b.ne	0x1016862e0
1016862c8:	ldrh	w7, [x7, #0xc]
1016862cc:	mov	x8, #0x7765
1016862d0:	cmp	w7, w8
1016862d4:	b.ne	0x1016862e0
1016862d8:	orr	x1, xzr, #0x2
1016862dc:	b	0x1016862e4
1016862e0:	mov	x1, xzr
1016862e4:	ldr	x7, [x5, #0x28]
1016862e8:	str	w1, [x7, #0xc]
1016862ec:	ldp	x6, x3, [x6, #0x18]
1016862f0:	cbz	x3, 0x101686390
1016862f4:	cbnz	x6, 0x101686308
1016862f8:	mov	x1, xzr
1016862fc:	mov	x2, xzr
101686300:	mov	x3, xzr
101686304:	b	0x10168636c
101686308:	str	x3, [sp, #0x78]
10168630c:	str	x6, [sp, #0xd0]
101686310:	adrp	x0, 44072 ; 0x10c2ae000
101686314:	add	x0, x0, #0x780
101686318:	mov	x1, x3
10168631c:	mov	x2, xzr
101686320:	adrp	x4, 28022 ; 0x1083fc000
101686324:	add	x4, x4, #0xdc8
101686328:	bl	0x10008c680
10168632c:	str	x0, [sp, #0x88]
101686330:	str	x1, [sp, #0x60]
101686334:	str	x2, [sp, #0x70]
101686338:	adrp	x5, 28022 ; 0x1083fc000
10168633c:	add	x5, x5, #0xdc8
101686340:	mov	x2, x1
101686344:	ldr	x3, [sp, #0xd0]
101686348:	ldr	x4, [sp, #0x78]
10168634c:	mov	x1, x0
101686350:	mov	x0, x5
101686354:	bl	0x100087cb0
101686358:	ldr	x0, [sp, #0xf8]
10168635c:	ldr	x5, [sp, #0x98]
101686360:	ldr	x1, [sp, #0x70]
101686364:	ldr	x2, [sp, #0x60]
101686368:	ldr	x3, [sp, #0x88]
10168636c:	ldr	x6, [x5, #0x28]
101686370:	stp	x2, x1, [x6, #0x18]
101686374:	adrp	x27, 44076 ; 0x10c2b2000
101686378:	ldr	w7, [x27, #0x360]
10168637c:	cbz	w7, 0x10168638c
101686380:	ldr	x7, [x6, #0x10]
101686384:	bl	0x100091de0
101686388:	stp	x3, x7, [x25]
10168638c:	str	x3, [x6, #0x10]
101686390:	ldr	x6, [x0, #0x38]
101686394:	cbz	x6, 0x1016864a8
101686398:	ldr	x7, [x6]
10168639c:	cbz	x7, 0x1016863ac
1016863a0:	ldr	x8, [x5, #0x10]
1016863a4:	ldrb	w7, [x7]
1016863a8:	strb	w7, [x8, #0x8]
1016863ac:	ldr	x1, [x6, #0x8]
1016863b0:	cbz	x1, 0x1016863bc
1016863b4:	ldr	x6, [x1]
1016863b8:	b	0x1016863c0
1016863bc:	mov	x6, xzr
1016863c0:	cmp	x6, #0x0
1016863c4:	b.le	0x1016864a8
1016863c8:	adrp	x5, 30897 ; 0x108f37000
1016863cc:	add	x5, x5, #0xd08
1016863d0:	adrp	x6, 43853 ; 0x10c1d3000
1016863d4:	add	x6, x6, #0x7e0
1016863d8:	stp	x5, x6, [sp, #0xc0]
1016863dc:	adrp	x0, 27356 ; 0x108162000
1016863e0:	add	x0, x0, #0xe40
1016863e4:	add	x2, sp, #0xc0
1016863e8:	orr	x3, xzr, #0x1
1016863ec:	mov	x4, x3
1016863f0:	bl	0x10021ca70
1016863f4:	cbz	x3, 0x101686400
1016863f8:	ldr	x0, [sp, #0x98]
1016863fc:	b	0x1016864a0
101686400:	str	x0, [sp, #0x80]
101686404:	str	x1, [sp, #0x58]
101686408:	str	x2, [sp, #0x68]
10168640c:	orr	x0, xzr, #0x20
101686410:	adrp	x1, 29603 ; 0x108a29000
101686414:	add	x1, x1, #0x118
101686418:	orr	x2, xzr, #0x1
10168641c:	bl	0x100022410
101686420:	str	x0, [sp, #0xe0]
101686424:	add	x3, sp, #0xa0
101686428:	stp	xzr, xzr, [x3]
10168642c:	stp	xzr, xzr, [x3, #0x10]
101686430:	ldr	x3, [sp, #0xb0]
101686434:	mov	x1, xzr
101686438:	mov	x2, xzr
10168643c:	mov	x4, xzr
101686440:	ldr	x5, [sp, #0x80]
101686444:	ldr	x6, [sp, #0x58]
101686448:	ldr	x7, [sp, #0x68]
10168644c:	adrp	x8, 30898 ; 0x108f38000
101686450:	add	x8, x8, #0x688
101686454:	mov	x9, x0
101686458:	mov	x0, xzr
10168645c:	bl	0x100421eb0
101686460:	cbz	x0, 0x10168646c
101686464:	ldr	x0, [sp, #0x98]
101686468:	b	0x1016864a0
10168646c:	ldr	x0, [sp, #0x98]
101686470:	ldr	x1, [x0, #0x10]
101686474:	ldrsb	x27, [x1]
101686478:	adrp	x27, 44076 ; 0x10c2b2000
10168647c:	ldr	w2, [x27, #0x360]
101686480:	cbnz	w2, 0x10168648c
101686484:	ldr	x3, [sp, #0xe0]
101686488:	b	0x10168649c
10168648c:	ldr	x2, [x1, #0x10]
101686490:	bl	0x100091de0
101686494:	ldr	x3, [sp, #0xe0]
101686498:	stp	x3, x2, [x25]
10168649c:	str	x3, [x1, #0x10]
1016864a0:	mov	x5, x0
1016864a4:	ldr	x0, [sp, #0xf8]
1016864a8:	ldr	x1, [x0, #0x40]
1016864ac:	cbz	x1, 0x1016864fc
1016864b0:	ldr	x2, [x1]
1016864b4:	cbz	x2, 0x1016864c4
1016864b8:	ldr	x3, [x5, #0x20]
1016864bc:	ldrb	w2, [x2]
1016864c0:	strb	w2, [x3, #0x8]
1016864c4:	ldr	x1, [x1, #0x8]
1016864c8:	cbz	x1, 0x1016864fc
1016864cc:	ldr	x2, [x1]
1016864d0:	cbz	x2, 0x1016864e4
1016864d4:	ldr	x3, [x5, #0x20]
1016864d8:	ldr	x3, [x3, #0x10]
1016864dc:	ldrb	w2, [x2]
1016864e0:	strb	w2, [x3, #0x8]
1016864e4:	ldr	x1, [x1, #0x8]
1016864e8:	cbz	x1, 0x1016864fc
1016864ec:	ldr	x2, [x5, #0x20]
1016864f0:	ldr	x2, [x2, #0x10]
1016864f4:	ldrb	w1, [x1]
1016864f8:	strb	w1, [x2, #0x9]
1016864fc:	mov	x0, x5
101686500:	ldur	x29, [sp, #-0x8]
101686504:	ldr	x30, [sp], #0xf0
101686508:	ret
10168650c:	mov	x0, x5
101686510:	ldur	x29, [sp, #-0x8]
101686514:	ldr	x30, [sp], #0xf0
101686518:	ret
10168651c:	str	x0, [sp, #0x8]
101686520:	mov	x3, x30
101686524:	bl	0x10008fe50
101686528:	ldr	x0, [sp, #0x8]
10168652c:	b	0x101685e70

# ====== 0x101686530  google3/third_party/jetski/admin_controls/admincontrols.teamworkDisabled ======
101686530:	nop
101686534:	cbz	x0, 0x101686540
101686538:	ldrb	w0, [x0, #0x9]
10168653c:	b	0x101686544
101686540:	mov	x0, xzr
101686544:	ret
101686548:	udf	#0x0
10168654c:	udf	#0x0

# ====== 0x101686550  google3/third_party/jetski/admin_controls/admincontrols.boostDisabled ======
101686550:	nop
101686554:	cbz	x0, 0x101686560
101686558:	ldrb	w0, [x0, #0x8]
10168655c:	b	0x101686564
101686560:	mov	x0, xzr
101686564:	ret
101686568:	udf	#0x0
10168656c:	udf	#0x0

# ====== 0x101686570  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).WrapFeatureProviderFactory ======
101686570:	ldr	x16, [x28, #0x10]
101686574:	cmp	sp, x16
101686578:	b.ls	0x101686634
10168657c:	str	x30, [sp, #-0x40]!
101686580:	stur	x29, [sp, #-0x8]
101686584:	sub	x29, sp, #0x8
101686588:	stp	x1, x2, [sp, #0x50]
10168658c:	cbz	x1, 0x101686620
101686590:	str	x0, [sp, #0x48]
101686594:	stp	x1, x2, [sp, #0x50]
101686598:	cbnz	x0, 0x1016865a4
10168659c:	mov	x3, xzr
1016865a0:	b	0x1016865bc
1016865a4:	ldp	x0, x1, [x0]
1016865a8:	bl	0x101679a80
1016865ac:	eor	x2, x0, #0x1
1016865b0:	ldr	x1, [sp, #0x50]
1016865b4:	mov	x3, x2
1016865b8:	ldr	x2, [sp, #0x58]
1016865bc:	tbz	w3, #0x0, 0x101686620
1016865c0:	orr	x0, xzr, #0x18
1016865c4:	adrp	x1, 28963 ; 0x1087a9000
1016865c8:	add	x1, x1, #0x4a0
1016865cc:	orr	x2, xzr, #0x1
1016865d0:	bl	0x100022040
1016865d4:	ldr	x3, [sp, #0x50]
1016865d8:	str	x3, [x0]
1016865dc:	adrp	x27, 44076 ; 0x10c2b2000
1016865e0:	ldr	w3, [x27, #0x360]
1016865e4:	cbnz	w3, 0x1016865f4
1016865e8:	ldr	x2, [sp, #0x58]
1016865ec:	ldr	x3, [sp, #0x48]
1016865f0:	b	0x101686604
1016865f4:	bl	0x100091de0
1016865f8:	ldr	x2, [sp, #0x58]
1016865fc:	ldr	x3, [sp, #0x48]
101686600:	stp	x2, x3, [x25]
101686604:	stp	x2, x3, [x0, #0x8]
101686608:	mov	x1, x0
10168660c:	adrp	x0, 30921 ; 0x108f4f000
101686610:	add	x0, x0, #0x88
101686614:	ldur	x29, [sp, #-0x8]
101686618:	ldr	x30, [sp], #0x40
10168661c:	ret
101686620:	mov	x0, x1
101686624:	mov	x1, x2
101686628:	ldur	x29, [sp, #-0x8]
10168662c:	ldr	x30, [sp], #0x40
101686630:	ret
101686634:	stp	x0, x1, [sp, #0x8]
101686638:	str	x2, [sp, #0x18]
10168663c:	mov	x3, x30
101686640:	bl	0x10008fe50
101686644:	ldp	x0, x1, [sp, #0x8]
101686648:	ldr	x2, [sp, #0x18]
10168664c:	b	0x101686570

# ====== 0x101686650  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).flagDisabled ======
101686650:	ldr	x16, [x28, #0x10]
101686654:	sub	x17, sp, #0x10
101686658:	cmp	x17, x16
10168665c:	b.ls	0x101686834
101686660:	str	x30, [sp, #-0x90]!
101686664:	stur	x29, [sp, #-0x8]
101686668:	sub	x29, sp, #0x8
10168666c:	str	x0, [sp, #0x98]
101686670:	stp	x2, x3, [sp, #0xa8]
101686674:	str	x1, [sp, #0xa0]
101686678:	str	x4, [sp, #0xb8]
10168667c:	adrp	x27, 43993 ; 0x10c25f000
101686680:	ldr	x1, [x27, #0x810]
101686684:	adrp	x0, 27352 ; 0x10815e000
101686688:	add	x0, x0, #0x688
10168668c:	mov	x2, x3
101686690:	mov	x3, x4
101686694:	bl	0x10000aaa0
101686698:	ldr	x4, [x0]
10168669c:	tbz	w1, #0x0, 0x101686824
1016866a0:	str	x4, [sp, #0x78]
1016866a4:	ldr	x3, [sp, #0x98]
1016866a8:	ldp	x3, x0, [x3]
1016866ac:	ldr	x3, [x3, #0x18]
1016866b0:	ldp	x1, x2, [sp, #0xa0]
1016866b4:	blr	x3
1016866b8:	str	x1, [sp, #0x60]
1016866bc:	stp	x0, x2, [sp, #0x68]
1016866c0:	adrp	x27, 43737 ; 0x10c15f000
1016866c4:	add	x27, x27, #0x9e0
1016866c8:	ldp	x3, x4, [x27]
1016866cc:	mov	x0, x1
1016866d0:	mov	x1, x2
1016866d4:	mov	x2, x3
1016866d8:	mov	x3, x4
1016866dc:	bl	0x100099120
1016866e0:	tbnz	w0, #0x0, 0x101686814
1016866e4:	ldr	x0, [sp, #0x60]
1016866e8:	cbnz	x0, 0x101686728
1016866ec:	ldr	x0, [sp, #0x68]
1016866f0:	cbz	x0, 0x1016866fc
1016866f4:	ldr	x1, [x0, #0x20]
1016866f8:	b	0x101686700
1016866fc:	mov	x1, xzr
101686700:	cbz	x1, 0x10168670c
101686704:	ldr	x0, [x1, #0x10]
101686708:	b	0x101686710
10168670c:	mov	x0, xzr
101686710:	ldr	x26, [sp, #0x78]
101686714:	ldr	x1, [x26]
101686718:	blr	x1
10168671c:	ldur	x29, [sp, #-0x8]
101686720:	ldr	x30, [sp], #0x90
101686724:	ret
101686728:	nop
10168672c:	adrp	x0, 44019 ; 0x10c279000
101686730:	add	x0, x0, #0x6e0
101686734:	orr	x1, xzr, #0x2
101686738:	orr	x2, xzr, #0x1
10168673c:	bl	0x10025ecd0
101686740:	strb	w0, [sp, #0x5f]
101686744:	orr	x0, xzr, #0x20
101686748:	adrp	x1, 26917 ; 0x107fab000
10168674c:	add	x1, x1, #0xb88
101686750:	orr	x2, xzr, #0x1
101686754:	bl	0x100022410
101686758:	str	x0, [sp, #0x80]
10168675c:	ldp	x0, x1, [sp, #0xb0]
101686760:	bl	0x100086fc0
101686764:	adrp	x3, 28022 ; 0x1083fc000
101686768:	add	x3, x3, #0xdc8
10168676c:	ldr	x8, [sp, #0x80]
101686770:	str	x3, [x8]
101686774:	adrp	x27, 44076 ; 0x10c2b2000
101686778:	ldr	w3, [x27, #0x360]
10168677c:	cbz	w3, 0x10168678c
101686780:	ldr	x11, [x8, #0x8]
101686784:	bl	0x100091de0
101686788:	stp	x0, x11, [x25]
10168678c:	str	x0, [x8, #0x8]
101686790:	ldr	x0, [sp, #0x60]
101686794:	cbz	x0, 0x1016867a0
101686798:	ldr	x1, [x0, #0x8]
10168679c:	b	0x1016867a4
1016867a0:	mov	x1, x0
1016867a4:	str	x1, [x8, #0x10]
1016867a8:	adrp	x27, 44076 ; 0x10c2b2000
1016867ac:	ldr	w11, [x27, #0x360]
1016867b0:	cbnz	w11, 0x1016867bc
1016867b4:	ldr	x12, [sp, #0x70]
1016867b8:	b	0x1016867cc
1016867bc:	ldr	x11, [x8, #0x18]
1016867c0:	bl	0x100091de0
1016867c4:	ldr	x12, [sp, #0x70]
1016867c8:	stp	x12, x11, [x25]
1016867cc:	str	x12, [x8, #0x18]
1016867d0:	ldrb	w0, [sp, #0x5f]
1016867d4:	tbz	w0, #0x0, 0x101686804
1016867d8:	ldp	x0, x1, [sp, #0xa0]
1016867dc:	orr	x2, xzr, #0x1
1016867e0:	mov	x3, xzr
1016867e4:	orr	x4, xzr, #0x1
1016867e8:	mov	x5, xzr
1016867ec:	adrp	x6, 7879 ; 0x10354d000
1016867f0:	add	x6, x6, #0x219
1016867f4:	mov	x7, #0x42
1016867f8:	orr	x9, xzr, #0x2
1016867fc:	mov	x10, x9
101686800:	bl	0x10025ade0
101686804:	orr	x0, xzr, #0x1
101686808:	ldur	x29, [sp, #-0x8]
10168680c:	ldr	x30, [sp], #0x90
101686810:	ret
101686814:	mov	x0, xzr
101686818:	ldur	x29, [sp, #-0x8]
10168681c:	ldr	x30, [sp], #0x90
101686820:	ret
101686824:	mov	x0, xzr
101686828:	ldur	x29, [sp, #-0x8]
10168682c:	ldr	x30, [sp], #0x90
101686830:	ret
101686834:	stp	x0, x1, [sp, #0x8]
101686838:	stp	x2, x3, [sp, #0x18]
10168683c:	str	x4, [sp, #0x28]
101686840:	mov	x3, x30
101686844:	bl	0x10008fe50
101686848:	ldp	x0, x1, [sp, #0x8]
10168684c:	ldp	x2, x3, [sp, #0x18]
101686850:	ldr	x4, [sp, #0x28]
101686854:	b	0x101686650
101686858:	udf	#0x0
10168685c:	udf	#0x0

# ====== 0x101686860  google3/third_party/jetski/admin_controls/admincontrols.(*adminControlsFactory).NewProvider ======
101686860:	ldr	x16, [x28, #0x10]
101686864:	cmp	sp, x16
101686868:	b.ls	0x101686918
10168686c:	str	x30, [sp, #-0x50]!
101686870:	stur	x29, [sp, #-0x8]
101686874:	sub	x29, sp, #0x8
101686878:	str	x0, [sp, #0x58]
10168687c:	stp	x1, x2, [sp, #0x60]
101686880:	ldp	x4, x0, [x0]
101686884:	ldr	x4, [x4, #0x18]
101686888:	blr	x4
10168688c:	stp	x0, x1, [sp, #0x38]
101686890:	mov	x0, #0x28
101686894:	adrp	x1, 30209 ; 0x108c87000
101686898:	add	x1, x1, #0xb70
10168689c:	orr	x2, xzr, #0x1
1016868a0:	bl	0x100022750
1016868a4:	ldr	x4, [sp, #0x38]
1016868a8:	str	x4, [x0]
1016868ac:	adrp	x27, 44076 ; 0x10c2b2000
1016868b0:	ldr	w4, [x27, #0x360]
1016868b4:	cbnz	w4, 0x1016868c4
1016868b8:	ldr	x2, [sp, #0x40]
1016868bc:	ldr	x3, [sp, #0x68]
1016868c0:	b	0x1016868d4
1016868c4:	bl	0x100091de0
1016868c8:	ldr	x2, [sp, #0x40]
1016868cc:	ldr	x3, [sp, #0x68]
1016868d0:	stp	x2, x3, [x25]
1016868d4:	ldr	x4, [sp, #0x60]
1016868d8:	stp	x2, x4, [x0, #0x8]
1016868dc:	str	x3, [x0, #0x18]
1016868e0:	ldr	x2, [sp, #0x58]
1016868e4:	ldr	x2, [x2, #0x10]
1016868e8:	adrp	x27, 44076 ; 0x10c2b2000
1016868ec:	ldr	w3, [x27, #0x360]
1016868f0:	cbz	w3, 0x1016868fc
1016868f4:	bl	0x100091dd0
1016868f8:	str	x2, [x25]
1016868fc:	str	x2, [x0, #0x20]
101686900:	mov	x1, x0
101686904:	adrp	x0, 31028 ; 0x108fba000
101686908:	add	x0, x0, #0x408
10168690c:	ldur	x29, [sp, #-0x8]
101686910:	ldr	x30, [sp], #0x50
101686914:	ret
101686918:	stp	x0, x1, [sp, #0x8]
10168691c:	str	x2, [sp, #0x18]
101686920:	str	w3, [sp, #0x20]
101686924:	mov	x3, x30
101686928:	bl	0x10008fe50
10168692c:	ldp	x0, x1, [sp, #0x8]
101686930:	ldr	x2, [sp, #0x18]
101686934:	ldrsw	x3, [sp, #0x20]
101686938:	b	0x101686860
10168693c:	udf	#0x0

# ====== 0x101686940  google3/third_party/jetski/admin_controls/admincontrols.(*adminControlsFactory).Unwrap ======
101686940:	ldp	x0, x1, [x0]
101686944:	ret
101686948:	udf	#0x0
10168694c:	udf	#0x0

# ====== 0x101686950  google3/third_party/jetski/admin_controls/admincontrols.(*adminControlsProvider).IsEnabled ======
101686950:	ldr	x16, [x28, #0x10]
101686954:	cmp	sp, x16
101686958:	b.ls	0x1016869bc
10168695c:	str	x30, [sp, #-0x40]!
101686960:	stur	x29, [sp, #-0x8]
101686964:	sub	x29, sp, #0x8
101686968:	str	x0, [sp, #0x48]
10168696c:	stp	x1, x2, [sp, #0x50]
101686970:	ldr	x5, [x0, #0x20]
101686974:	ldp	x6, x7, [x0, #0x10]
101686978:	mov	x0, x5
10168697c:	mov	x3, x1
101686980:	mov	x4, x2
101686984:	mov	x1, x6
101686988:	mov	x2, x7
10168698c:	bl	0x101686650
101686990:	tbz	w0, #0x0, 0x10168699c
101686994:	mov	x0, xzr
101686998:	b	0x1016869b0
10168699c:	ldr	x3, [sp, #0x48]
1016869a0:	ldp	x3, x0, [x3]
1016869a4:	ldr	x3, [x3, #0x50]
1016869a8:	ldp	x1, x2, [sp, #0x50]
1016869ac:	blr	x3
1016869b0:	ldur	x29, [sp, #-0x8]
1016869b4:	ldr	x30, [sp], #0x40
1016869b8:	ret
1016869bc:	stp	x0, x1, [sp, #0x8]
1016869c0:	str	x2, [sp, #0x18]
1016869c4:	mov	x3, x30
1016869c8:	bl	0x10008fe50
1016869cc:	ldp	x0, x1, [sp, #0x8]
1016869d0:	ldr	x2, [sp, #0x18]
1016869d4:	b	0x101686950
1016869d8:	udf	#0x0
1016869dc:	udf	#0x0

# ====== 0x1016869e0  google3/third_party/jetski/admin_controls/admincontrols.(*adminControlsProvider).GetBool ======
1016869e0:	ldr	x16, [x28, #0x10]
1016869e4:	cmp	sp, x16
1016869e8:	b.ls	0x101686a58
1016869ec:	str	x30, [sp, #-0x40]!
1016869f0:	stur	x29, [sp, #-0x8]
1016869f4:	sub	x29, sp, #0x8
1016869f8:	str	x0, [sp, #0x48]
1016869fc:	stp	x1, x2, [sp, #0x50]
101686a00:	ldr	x5, [x0, #0x20]
101686a04:	ldp	x6, x7, [x0, #0x10]
101686a08:	mov	x0, x5
101686a0c:	mov	x3, x1
101686a10:	mov	x4, x2
101686a14:	mov	x1, x6
101686a18:	mov	x2, x7
101686a1c:	bl	0x101686650
101686a20:	tbz	w0, #0x0, 0x101686a38
101686a24:	mov	x0, xzr
101686a28:	orr	x1, xzr, #0x1
101686a2c:	ldur	x29, [sp, #-0x8]
101686a30:	ldr	x30, [sp], #0x40
101686a34:	ret
101686a38:	ldr	x3, [sp, #0x48]
101686a3c:	ldp	x3, x0, [x3]
101686a40:	ldr	x3, [x3, #0x18]
101686a44:	ldp	x1, x2, [sp, #0x50]
101686a48:	blr	x3
101686a4c:	ldur	x29, [sp, #-0x8]
101686a50:	ldr	x30, [sp], #0x40
101686a54:	ret
101686a58:	stp	x0, x1, [sp, #0x8]
101686a5c:	str	x2, [sp, #0x18]
101686a60:	mov	x3, x30
101686a64:	bl	0x10008fe50
101686a68:	ldp	x0, x1, [sp, #0x8]
101686a6c:	ldr	x2, [sp, #0x18]
101686a70:	b	0x1016869e0
101686a74:	udf	#0x0
101686a78:	udf	#0x0
101686a7c:	udf	#0x0

# ====== 0x101686a80  google3/third_party/jetski/admin_controls/admincontrols.(*adminControlsProvider).Loaded ======
101686a80:	ldr	x16, [x28, #0x10]
101686a84:	cmp	sp, x16
101686a88:	b.ls	0x101686ba4
101686a8c:	str	x30, [sp, #-0x40]!
101686a90:	stur	x29, [sp, #-0x8]
101686a94:	sub	x29, sp, #0x8
101686a98:	ldp	x2, x0, [x0]
101686a9c:	str	x0, [sp, #0x30]
101686aa0:	cbz	x2, 0x101686ac0
101686aa4:	ldr	x1, [x2, #0x8]
101686aa8:	adrp	x3, 43763 ; 0x10c179000
101686aac:	add	x3, x3, #0x8d0
101686ab0:	ldar	x4, [x3]
101686ab4:	ldr	x5, [x4]
101686ab8:	ldr	w2, [x2, #0x10]
101686abc:	b	0x101686b64
101686ac0:	cbz	x2, 0x101686b00
101686ac4:	ldr	w3, [x2, #0x10]
101686ac8:	mov	x4, #0x6d8a
101686acc:	movk	x4, #0x5b57, lsl #16
101686ad0:	cmp	w3, w4
101686ad4:	b.ne	0x101686ae8
101686ad8:	adrp	x4, 30897 ; 0x108f37000
101686adc:	add	x4, x4, #0xd28
101686ae0:	cmp	x2, x4
101686ae4:	b.eq	0x101686b00
101686ae8:	ldr	x1, [x2, #0x8]
101686aec:	adrp	x2, 43763 ; 0x10c179000
101686af0:	add	x2, x2, #0x8f0
101686af4:	ldar	x4, [x2]
101686af8:	ldr	x5, [x4]
101686afc:	b	0x101686b10
101686b00:	mov	x0, xzr
101686b04:	ldur	x29, [sp, #-0x8]
101686b08:	ldr	x30, [sp], #0x40
101686b0c:	ret
101686b10:	and	x6, x3, x5
101686b14:	add	x6, x6, x6, lsl #1
101686b18:	add	x7, x4, #0x8
101686b1c:	ldr	x8, [x7, x6, lsl #3]
101686b20:	add	x6, x7, x6, lsl #3
101686b24:	cmp	x8, x1
101686b28:	b.eq	0x101686b48
101686b2c:	add	x3, x3, #0x1
101686b30:	cbnz	x8, 0x101686b10
101686b34:	mov	x0, x2
101686b38:	bl	0x10001dfc0
101686b3c:	mov	x2, x0
101686b40:	ldr	x0, [sp, #0x30]
101686b44:	b	0x101686b4c
101686b48:	ldp	x2, x1, [x6, #0x8]
101686b4c:	cbz	x2, 0x101686b58
101686b50:	orr	x0, xzr, #0x1
101686b54:	b	0x101686b04
101686b58:	ldr	x1, [x1, #0x18]
101686b5c:	blr	x1
101686b60:	b	0x101686b04
101686b64:	and	x6, x2, x5
101686b68:	lsl	x6, x6, #4
101686b6c:	add	x6, x6, #0x8
101686b70:	ldr	x7, [x4, x6]
101686b74:	add	x6, x4, x6
101686b78:	cmp	x7, x1
101686b7c:	b.eq	0x101686b9c
101686b80:	add	x2, x2, #0x1
101686b84:	cbnz	x7, 0x101686b64
101686b88:	mov	x0, x3
101686b8c:	bl	0x10001dc30
101686b90:	mov	x2, x0
101686b94:	ldr	x0, [sp, #0x30]
101686b98:	b	0x101686ac0
101686b9c:	ldr	x2, [x6, #0x8]
101686ba0:	b	0x101686ac0
101686ba4:	str	x0, [sp, #0x8]
101686ba8:	mov	x3, x30
101686bac:	bl	0x10008fe50
101686bb0:	ldr	x0, [sp, #0x8]
101686bb4:	b	0x101686a80
101686bb8:	udf	#0x0
101686bbc:	udf	#0x0

# ====== 0x101686bc0  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).overrideMultiagentControls ======
101686bc0:	ldr	x16, [x28, #0x10]
101686bc4:	sub	x17, sp, #0xc0
101686bc8:	cmp	x17, x16
101686bcc:	b.ls	0x101687200
101686bd0:	sub	x20, sp, #0x140
101686bd4:	stp	x29, x30, [x20, #-0x8]
101686bd8:	mov	sp, x20
101686bdc:	sub	x29, sp, #0x8
101686be0:	cbz	x4, 0x101686bec
101686be4:	ldr	x5, [x4, #0x20]
101686be8:	b	0x101686bf0
101686bec:	mov	x5, xzr
101686bf0:	cbz	x5, 0x101686bfc
101686bf4:	ldr	x5, [x5, #0x10]
101686bf8:	b	0x101686c00
101686bfc:	mov	x5, xzr
101686c00:	cbz	x5, 0x101686c0c
101686c04:	ldrb	w6, [x5, #0x9]
101686c08:	tbnz	w6, #0x0, 0x101686c18
101686c0c:	cbz	x5, 0x101686f94
101686c10:	ldrb	w6, [x5, #0x8]
101686c14:	tbz	w6, #0x0, 0x101686f94
101686c18:	str	x5, [sp, #0x98]
101686c1c:	ldr	x6, [x3, #0x8]
101686c20:	cbnz	x6, 0x101686c64
101686c24:	str	x3, [sp, #0x160]
101686c28:	adrp	x0, 30827 ; 0x108ef1000
101686c2c:	add	x0, x0, #0xc08
101686c30:	bl	0x100021410
101686c34:	adrp	x27, 44076 ; 0x10c2b2000
101686c38:	ldr	w1, [x27, #0x360]
101686c3c:	cbnz	w1, 0x101686c48
101686c40:	ldr	x5, [sp, #0x160]
101686c44:	b	0x101686c58
101686c48:	ldr	x5, [sp, #0x160]
101686c4c:	ldr	x6, [x5, #0x8]
101686c50:	bl	0x100091de0
101686c54:	stp	x0, x6, [x25]
101686c58:	str	x0, [x5, #0x8]
101686c5c:	mov	x3, x5
101686c60:	ldr	x5, [sp, #0x98]
101686c64:	ldr	x6, [x3, #0x8]
101686c68:	str	x6, [sp, #0xb0]
101686c6c:	ldr	x7, [x6, #0xb8]
101686c70:	cbnz	x7, 0x101686cb8
101686c74:	orr	x0, xzr, #0x20
101686c78:	adrp	x1, 29578 ; 0x108a10000
101686c7c:	add	x1, x1, #0xc98
101686c80:	orr	x2, xzr, #0x1
101686c84:	bl	0x100022410
101686c88:	adrp	x27, 44076 ; 0x10c2b2000
101686c8c:	ldr	w3, [x27, #0x360]
101686c90:	cbnz	w3, 0x101686c9c
101686c94:	ldr	x5, [sp, #0xb0]
101686c98:	b	0x101686cac
101686c9c:	ldr	x5, [sp, #0xb0]
101686ca0:	ldr	x6, [x5, #0xb8]
101686ca4:	bl	0x100091de0
101686ca8:	stp	x0, x6, [x25]
101686cac:	str	x0, [x5, #0xb8]
101686cb0:	ldr	x5, [sp, #0x98]
101686cb4:	ldr	x6, [sp, #0xb0]
101686cb8:	ldr	x7, [x6, #0xb8]
101686cbc:	ldr	x7, [x7, #0x8]
101686cc0:	cbnz	x7, 0x101686cf8
101686cc4:	bl	0x1000876c0
101686cc8:	ldr	x1, [sp, #0xb0]
101686ccc:	ldr	x2, [x1, #0xb8]
101686cd0:	ldrsb	x27, [x2]
101686cd4:	adrp	x27, 44076 ; 0x10c2b2000
101686cd8:	ldr	w3, [x27, #0x360]
101686cdc:	cbz	w3, 0x101686cec
101686ce0:	ldr	x5, [x2, #0x8]
101686ce4:	bl	0x100091de0
101686ce8:	stp	x0, x5, [x25]
101686cec:	str	x0, [x2, #0x8]
101686cf0:	ldr	x5, [sp, #0x98]
101686cf4:	mov	x6, x1
101686cf8:	cbz	x5, 0x101686dfc
101686cfc:	ldrb	w7, [x5, #0x9]
101686d00:	tbnz	w7, #0x0, 0x101686d14
101686d04:	mov	x0, xzr
101686d08:	mov	x1, xzr
101686d0c:	mov	x2, xzr
101686d10:	b	0x101686e08
101686d14:	add	x3, sp, #0xe0
101686d18:	stp	xzr, xzr, [x3]
101686d1c:	stp	xzr, xzr, [x3, #0x10]
101686d20:	adrp	x3, 7306 ; 0x103310000
101686d24:	add	x3, x3, #0xb62
101686d28:	orr	x4, xzr, #0x8
101686d2c:	stp	x3, x4, [sp, #0xe0]
101686d30:	orr	x0, xzr, #0x1
101686d34:	adrp	x1, 28586 ; 0x108630000
101686d38:	add	x1, x1, #0xbd8
101686d3c:	orr	x2, xzr, #0x1
101686d40:	bl	0x100023230
101686d44:	str	x0, [sp, #0x130]
101686d48:	mov	x0, #0x28
101686d4c:	adrp	x1, 29578 ; 0x108a10000
101686d50:	add	x1, x1, #0xbd8
101686d54:	orr	x2, xzr, #0x1
101686d58:	bl	0x100022750
101686d5c:	adrp	x3, 30900 ; 0x108f3a000
101686d60:	add	x3, x3, #0x428
101686d64:	str	x3, [x0, #0x8]
101686d68:	adrp	x27, 44076 ; 0x10c2b2000
101686d6c:	ldr	w3, [x27, #0x360]
101686d70:	cbnz	w3, 0x101686d7c
101686d74:	ldr	x4, [sp, #0x130]
101686d78:	b	0x101686d88
101686d7c:	bl	0x100091dd0
101686d80:	ldr	x4, [sp, #0x130]
101686d84:	str	x4, [x25]
101686d88:	str	x0, [sp, #0x128]
101686d8c:	str	x4, [x0, #0x10]
101686d90:	ldr	x4, [sp, #0xb0]
101686d94:	ldr	x4, [x4, #0xb8]
101686d98:	ldr	x1, [x4, #0x8]
101686d9c:	adrp	x0, 27342 ; 0x108154000
101686da0:	add	x0, x0, #0x8c0
101686da4:	adrp	x2, 7627 ; 0x103451000
101686da8:	add	x2, x2, #0xb67
101686dac:	orr	x3, xzr, #0x18
101686db0:	bl	0x10000ad40
101686db4:	adrp	x27, 44076 ; 0x10c2b2000
101686db8:	ldr	w4, [x27, #0x360]
101686dbc:	cbnz	w4, 0x101686dc8
101686dc0:	ldr	x2, [sp, #0x128]
101686dc4:	b	0x101686dd8
101686dc8:	ldr	x1, [x0]
101686dcc:	bl	0x100091de0
101686dd0:	ldr	x2, [sp, #0x128]
101686dd4:	stp	x2, x1, [x25]
101686dd8:	str	x2, [x0]
101686ddc:	ldr	x0, [sp, #0xb0]
101686de0:	bl	0x101687230
101686de4:	ldr	x5, [sp, #0x98]
101686de8:	ldr	x6, [sp, #0xb0]
101686dec:	orr	x0, xzr, #0x2
101686df0:	add	x1, sp, #0xe0
101686df4:	orr	x2, xzr, #0x1
101686df8:	b	0x101686e08
101686dfc:	mov	x0, xzr
101686e00:	mov	x1, xzr
101686e04:	mov	x2, xzr
101686e08:	cbz	x5, 0x101686f54
101686e0c:	ldrb	w5, [x5, #0x8]
101686e10:	tbz	w5, #0x0, 0x101686f54
101686e14:	add	x5, x2, #0x2
101686e18:	cmp	x0, x5
101686e1c:	b.hs	0x101686e48
101686e20:	mov	x2, x0
101686e24:	orr	x3, xzr, #0x2
101686e28:	adrp	x4, 28022 ; 0x1083fc000
101686e2c:	add	x4, x4, #0xdc8
101686e30:	mov	x0, x1
101686e34:	mov	x1, x5
101686e38:	bl	0x10008c680
101686e3c:	mov	x5, x1
101686e40:	mov	x1, x0
101686e44:	mov	x0, x2
101686e48:	str	x1, [sp, #0xb8]
101686e4c:	stp	x5, x0, [sp, #0x78]
101686e50:	sub	x3, x5, #0x2
101686e54:	add	x3, x1, x3, lsl #4
101686e58:	mov	x4, #0x9
101686e5c:	str	x4, [x3, #0x8]
101686e60:	adrp	x27, 44076 ; 0x10c2b2000
101686e64:	ldr	w4, [x27, #0x360]
101686e68:	cbz	w4, 0x101686e7c
101686e6c:	ldr	x4, [x3]
101686e70:	ldr	x7, [x3, #0x10]
101686e74:	bl	0x100091de0
101686e78:	stp	x4, x7, [x25]
101686e7c:	adrp	x4, 7329 ; 0x103327000
101686e80:	add	x4, x4, #0x8fc
101686e84:	str	x4, [x3]
101686e88:	adrp	x4, 7490 ; 0x1033c8000
101686e8c:	add	x4, x4, #0x223
101686e90:	orr	x5, xzr, #0x10
101686e94:	stp	x4, x5, [x3, #0x10]
101686e98:	orr	x0, xzr, #0x1
101686e9c:	adrp	x1, 28586 ; 0x108630000
101686ea0:	add	x1, x1, #0xbd8
101686ea4:	orr	x2, xzr, #0x1
101686ea8:	bl	0x100023230
101686eac:	str	x0, [sp, #0x130]
101686eb0:	mov	x0, #0x28
101686eb4:	adrp	x1, 29578 ; 0x108a10000
101686eb8:	add	x1, x1, #0xbd8
101686ebc:	orr	x2, xzr, #0x1
101686ec0:	bl	0x100022750
101686ec4:	adrp	x3, 30900 ; 0x108f3a000
101686ec8:	add	x3, x3, #0x428
101686ecc:	str	x3, [x0, #0x8]
101686ed0:	adrp	x27, 44076 ; 0x10c2b2000
101686ed4:	ldr	w3, [x27, #0x360]
101686ed8:	cbnz	w3, 0x101686ee4
101686edc:	ldr	x4, [sp, #0x130]
101686ee0:	b	0x101686ef0
101686ee4:	bl	0x100091dd0
101686ee8:	ldr	x4, [sp, #0x130]
101686eec:	str	x4, [x25]
101686ef0:	str	x0, [sp, #0x128]
101686ef4:	str	x4, [x0, #0x10]
101686ef8:	ldr	x4, [sp, #0xb0]
101686efc:	ldr	x4, [x4, #0xb8]
101686f00:	ldr	x1, [x4, #0x8]
101686f04:	adrp	x0, 27342 ; 0x108154000
101686f08:	add	x0, x0, #0x8c0
101686f0c:	adrp	x2, 7627 ; 0x103451000
101686f10:	add	x2, x2, #0xb7f
101686f14:	orr	x3, xzr, #0x18
101686f18:	bl	0x10000ad40
101686f1c:	adrp	x27, 44076 ; 0x10c2b2000
101686f20:	ldr	w4, [x27, #0x360]
101686f24:	cbnz	w4, 0x101686f30
101686f28:	ldr	x6, [sp, #0x128]
101686f2c:	b	0x101686f40
101686f30:	ldr	x5, [x0]
101686f34:	bl	0x100091de0
101686f38:	ldr	x6, [sp, #0x128]
101686f3c:	stp	x6, x5, [x25]
101686f40:	str	x6, [x0]
101686f44:	ldr	x6, [sp, #0xb0]
101686f48:	ldr	x2, [sp, #0x78]
101686f4c:	ldr	x1, [sp, #0xb8]
101686f50:	ldr	x0, [sp, #0x80]
101686f54:	ldr	x5, [x6, #0x20]
101686f58:	cbz	x5, 0x101686f64
101686f5c:	ldr	x5, [x5, #0x10]
101686f60:	b	0x101686f68
101686f64:	mov	x5, xzr
101686f68:	cbz	x5, 0x101686fa8
101686f6c:	stp	x2, x0, [sp, #0x78]
101686f70:	str	x1, [sp, #0xb8]
101686f74:	str	x5, [sp, #0x90]
101686f78:	ldp	x6, x7, [x5, #0x10]
101686f7c:	mov	x8, xzr
101686f80:	mov	x3, x0
101686f84:	mov	x0, xzr
101686f88:	mov	x9, xzr
101686f8c:	mov	x4, xzr
101686f90:	b	0x101686fc8
101686f94:	mov	x0, xzr
101686f98:	mov	x1, xzr
101686f9c:	ldp	x29, x30, [sp, #-0x8]
101686fa0:	add	sp, sp, #0x140
101686fa4:	ret
101686fa8:	mov	x0, xzr
101686fac:	mov	x1, xzr
101686fb0:	ldp	x29, x30, [sp, #-0x8]
101686fb4:	add	sp, sp, #0x140
101686fb8:	ret
101686fbc:	add	x6, x6, #0x10
101686fc0:	sub	x7, x7, #0x1
101686fc4:	mov	x9, x12
101686fc8:	cmp	x7, #0x0
101686fcc:	b.le	0x101687144
101686fd0:	str	x7, [sp, #0x88]
101686fd4:	stp	x9, x4, [sp, #0x68]
101686fd8:	str	x0, [sp, #0xa8]
101686fdc:	strb	w8, [sp, #0x57]
101686fe0:	str	x6, [sp, #0x120]
101686fe4:	ldp	x10, x11, [x6]
101686fe8:	str	x11, [sp, #0x60]
101686fec:	str	x10, [sp, #0xa0]
101686ff0:	mov	x12, xzr
101686ff4:	b	0x101686ffc
101686ff8:	add	x12, x12, #0x1
101686ffc:	cmp	x12, x2
101687000:	b.ge	0x101687090
101687004:	add	x13, x1, x12, lsl #4
101687008:	ldp	x13, x14, [x13]
10168700c:	cmp	x14, x11
101687010:	b.ne	0x101686ff8
101687014:	str	x12, [sp, #0x58]
101687018:	mov	x0, x10
10168701c:	mov	x1, x13
101687020:	mov	x2, x11
101687024:	bl	0x10000c320
101687028:	tbnz	w0, #0x0, 0x10168705c
10168702c:	ldr	x0, [sp, #0xa8]
101687030:	ldr	x1, [sp, #0xb8]
101687034:	ldp	x2, x3, [sp, #0x78]
101687038:	ldr	x4, [sp, #0x70]
10168703c:	ldr	x5, [sp, #0x90]
101687040:	ldr	x6, [sp, #0x120]
101687044:	ldr	x7, [sp, #0x88]
101687048:	ldrb	w8, [sp, #0x57]
10168704c:	ldr	x9, [sp, #0x68]
101687050:	ldr	x10, [sp, #0xa0]
101687054:	ldp	x12, x11, [sp, #0x58]
101687058:	b	0x101686ff8
10168705c:	ldr	x0, [sp, #0xa8]
101687060:	ldr	x1, [sp, #0xb8]
101687064:	ldp	x2, x3, [sp, #0x78]
101687068:	ldr	x4, [sp, #0x70]
10168706c:	ldr	x5, [sp, #0x90]
101687070:	ldr	x6, [sp, #0x120]
101687074:	ldr	x7, [sp, #0x88]
101687078:	ldrb	w8, [sp, #0x57]
10168707c:	ldr	x9, [sp, #0x68]
101687080:	ldr	x10, [sp, #0xa0]
101687084:	ldr	x11, [sp, #0x60]
101687088:	ldr	x12, [sp, #0x58]
10168708c:	b	0x101687094
101687090:	mov	x12, #-0x1
101687094:	tbnz	x12, #0x3f, 0x1016870a0
101687098:	mov	x12, x9
10168709c:	b	0x101686fbc
1016870a0:	add	x12, x9, #0x1
1016870a4:	cmp	x4, x12
1016870a8:	b.hs	0x101687118
1016870ac:	cmp	x12, #0x2
1016870b0:	b.gt	0x1016870d4
1016870b4:	tbnz	w8, #0x0, 0x1016870d4
1016870b8:	cbnz	x9, 0x1016870d4
1016870bc:	add	x0, sp, #0xc0
1016870c0:	stp	xzr, xzr, [x0]
1016870c4:	stp	xzr, xzr, [x0, #0x10]
1016870c8:	orr	x4, xzr, #0x2
1016870cc:	orr	x8, xzr, #0x1
1016870d0:	b	0x101687118
1016870d4:	mov	x1, x12
1016870d8:	mov	x2, x4
1016870dc:	orr	x3, xzr, #0x1
1016870e0:	adrp	x4, 28021 ; 0x1083fc000
1016870e4:	add	x4, x4, #0xdc8
1016870e8:	bl	0x10008c680
1016870ec:	ldr	x3, [sp, #0x80]
1016870f0:	ldr	x5, [sp, #0x90]
1016870f4:	ldr	x6, [sp, #0x120]
1016870f8:	ldr	x7, [sp, #0x88]
1016870fc:	ldr	x10, [sp, #0xa0]
101687100:	ldr	x11, [sp, #0x60]
101687104:	mov	x12, x1
101687108:	mov	x4, x2
10168710c:	ldrb	w8, [sp, #0x57]
101687110:	ldr	x1, [sp, #0xb8]
101687114:	ldr	x2, [sp, #0x78]
101687118:	sub	x9, x12, #0x1
10168711c:	add	x9, x0, x9, lsl #4
101687120:	str	x11, [x9, #0x8]
101687124:	adrp	x27, 44075 ; 0x10c2b2000
101687128:	ldr	w11, [x27, #0x360]
10168712c:	cbz	w11, 0x10168713c
101687130:	ldr	x11, [x9]
101687134:	bl	0x100091de0
101687138:	stp	x10, x11, [x25]
10168713c:	str	x10, [x9]
101687140:	b	0x101686fbc
101687144:	add	x6, sp, #0x140
101687148:	mov	x7, sp
10168714c:	sub	x6, x6, x7
101687150:	mov	x8, x0
101687154:	sub	x10, x0, x7
101687158:	cmp	x10, x6
10168715c:	b.hs	0x101687190
101687160:	adrp	x0, 28021 ; 0x1083fc000
101687164:	add	x0, x0, #0xdc8
101687168:	mov	x1, x8
10168716c:	mov	x2, x9
101687170:	bl	0x100068870
101687174:	ldr	x3, [sp, #0x80]
101687178:	ldr	x5, [sp, #0x90]
10168717c:	mov	x9, x1
101687180:	mov	x4, x2
101687184:	mov	x8, x0
101687188:	ldr	x1, [sp, #0xb8]
10168718c:	ldr	x2, [sp, #0x78]
101687190:	stp	x9, x4, [x5, #0x18]
101687194:	adrp	x27, 44075 ; 0x10c2b2000
101687198:	ldr	w6, [x27, #0x360]
10168719c:	cbz	w6, 0x1016871ac
1016871a0:	ldr	x6, [x5, #0x10]
1016871a4:	bl	0x100091de0
1016871a8:	stp	x8, x6, [x25]
1016871ac:	str	x8, [x5, #0x10]
1016871b0:	adrp	x6, 1 ; 0x101688000
1016871b4:	add	x6, x6, #0x320
1016871b8:	stp	x6, x1, [sp, #0x100]
1016871bc:	stp	x2, x3, [sp, #0x110]
1016871c0:	ldp	x1, x2, [x5, #0x28]
1016871c4:	ldr	x3, [x5, #0x38]
1016871c8:	adrp	x0, 24647 ; 0x1076ce000
1016871cc:	add	x0, x0, #0xf80
1016871d0:	add	x4, sp, #0x100
1016871d4:	bl	0x101688b40
1016871d8:	ldr	x5, [sp, #0x90]
1016871dc:	stp	x1, x2, [x5, #0x30]
1016871e0:	adrp	x27, 44075 ; 0x10c2b2000
1016871e4:	ldr	w6, [x27, #0x360]
1016871e8:	cbz	w6, 0x1016871f8
1016871ec:	ldr	x2, [x5, #0x28]
1016871f0:	bl	0x100091de0
1016871f4:	stp	x0, x2, [x25]
1016871f8:	str	x0, [x5, #0x28]
1016871fc:	b	0x101686fa8
101687200:	stp	x0, x1, [sp, #0x8]
101687204:	stp	x2, x3, [sp, #0x18]
101687208:	str	x4, [sp, #0x28]
10168720c:	mov	x3, x30
101687210:	bl	0x10008fe50
101687214:	ldp	x0, x1, [sp, #0x8]
101687218:	ldp	x2, x3, [sp, #0x18]
10168721c:	ldr	x4, [sp, #0x28]
101687220:	b	0x101686bc0
101687224:	udf	#0x0
101687228:	udf	#0x0
10168722c:	udf	#0x0

# ====== 0x101687230  google3/third_party/jetski/admin_controls/admincontrols.disableNativeSwarm ======
101687230:	ldr	x16, [x28, #0x10]
101687234:	cmp	sp, x16
101687238:	b.ls	0x101687488
10168723c:	str	x30, [sp, #-0x60]!
101687240:	stur	x29, [sp, #-0x8]
101687244:	sub	x29, sp, #0x8
101687248:	cbz	x0, 0x101687270
10168724c:	ldp	x5, x6, [x0, #0x8]
101687250:	adrp	x7, 30899 ; 0x108f3a000
101687254:	add	x7, x7, #0x308
101687258:	cmp	x5, x7
10168725c:	b.eq	0x101687264
101687260:	mov	x6, xzr
101687264:	b.ne	0x101687270
101687268:	ldr	x5, [x6]
10168726c:	b	0x101687274
101687270:	mov	x5, xzr
101687274:	cbz	x5, 0x1016873c4
101687278:	str	x0, [sp, #0x68]
10168727c:	str	x5, [sp, #0x40]
101687280:	ldp	x1, x2, [x5, #0x38]
101687284:	ldr	x3, [x5, #0x48]
101687288:	adrp	x0, 24647 ; 0x1076ce000
10168728c:	add	x0, x0, #0x720
101687290:	adrp	x4, 31050 ; 0x108fd1000
101687294:	add	x4, x4, #0xd90
101687298:	bl	0x101688980
10168729c:	ldr	x5, [sp, #0x40]
1016872a0:	stp	x1, x2, [x5, #0x40]
1016872a4:	adrp	x27, 44075 ; 0x10c2b2000
1016872a8:	ldr	w6, [x27, #0x360]
1016872ac:	cbz	w6, 0x1016872bc
1016872b0:	ldr	x6, [x5, #0x38]
1016872b4:	bl	0x100091de0
1016872b8:	stp	x0, x6, [x25]
1016872bc:	str	x0, [x5, #0x38]
1016872c0:	ldp	x1, x2, [x5, #0x50]
1016872c4:	ldr	x3, [x5, #0x60]
1016872c8:	adrp	x0, 24647 ; 0x1076ce000
1016872cc:	add	x0, x0, #0x720
1016872d0:	adrp	x4, 31050 ; 0x108fd1000
1016872d4:	add	x4, x4, #0xd90
1016872d8:	bl	0x101688980
1016872dc:	ldr	x5, [sp, #0x40]
1016872e0:	stp	x1, x2, [x5, #0x58]
1016872e4:	adrp	x27, 44075 ; 0x10c2b2000
1016872e8:	ldr	w6, [x27, #0x360]
1016872ec:	cbz	w6, 0x1016872fc
1016872f0:	ldr	x6, [x5, #0x50]
1016872f4:	bl	0x100091de0
1016872f8:	stp	x0, x6, [x25]
1016872fc:	str	x0, [x5, #0x50]
101687300:	ldp	x1, x2, [x5, #0x68]
101687304:	ldr	x3, [x5, #0x78]
101687308:	adrp	x0, 24647 ; 0x1076ce000
10168730c:	add	x0, x0, #0x720
101687310:	adrp	x4, 31050 ; 0x108fd1000
101687314:	add	x4, x4, #0xd90
101687318:	bl	0x101688980
10168731c:	ldr	x5, [sp, #0x40]
101687320:	stp	x1, x2, [x5, #0x70]
101687324:	adrp	x27, 44075 ; 0x10c2b2000
101687328:	ldr	w6, [x27, #0x360]
10168732c:	cbz	w6, 0x10168733c
101687330:	ldr	x6, [x5, #0x68]
101687334:	bl	0x100091de0
101687338:	stp	x0, x6, [x25]
10168733c:	str	x0, [x5, #0x68]
101687340:	ldp	x1, x2, [x5, #0xb0]
101687344:	ldr	x3, [x5, #0xc0]
101687348:	adrp	x0, 24647 ; 0x1076ce000
10168734c:	add	x0, x0, #0x720
101687350:	adrp	x4, 31050 ; 0x108fd1000
101687354:	add	x4, x4, #0xd90
101687358:	bl	0x101688980
10168735c:	ldr	x5, [sp, #0x40]
101687360:	stp	x1, x2, [x5, #0xb8]
101687364:	adrp	x27, 44075 ; 0x10c2b2000
101687368:	ldr	w6, [x27, #0x360]
10168736c:	cbz	w6, 0x10168737c
101687370:	ldr	x6, [x5, #0xb0]
101687374:	bl	0x100091de0
101687378:	stp	x0, x6, [x25]
10168737c:	str	x0, [x5, #0xb0]
101687380:	ldp	x1, x2, [x5, #0x20]
101687384:	ldr	x3, [x5, #0x30]
101687388:	adrp	x0, 24647 ; 0x1076ce000
10168738c:	add	x0, x0, #0x700
101687390:	adrp	x4, 31050 ; 0x108fd1000
101687394:	add	x4, x4, #0xd98
101687398:	bl	0x1015c28e0
10168739c:	ldr	x5, [sp, #0x40]
1016873a0:	stp	x1, x2, [x5, #0x28]
1016873a4:	adrp	x27, 44075 ; 0x10c2b2000
1016873a8:	ldr	w6, [x27, #0x360]
1016873ac:	cbz	w6, 0x1016873bc
1016873b0:	ldr	x6, [x5, #0x20]
1016873b4:	bl	0x100091de0
1016873b8:	stp	x0, x6, [x25]
1016873bc:	str	x0, [x5, #0x20]
1016873c0:	ldr	x0, [sp, #0x68]
1016873c4:	cbz	x0, 0x1016873d0
1016873c8:	ldr	x5, [x0, #0x20]
1016873cc:	b	0x1016873d4
1016873d0:	mov	x5, xzr
1016873d4:	cbz	x5, 0x1016873e0
1016873d8:	ldr	x5, [x5, #0x8]
1016873dc:	b	0x1016873e4
1016873e0:	mov	x5, xzr
1016873e4:	cbz	x5, 0x10168747c
1016873e8:	str	x5, [sp, #0x38]
1016873ec:	ldp	x1, x2, [x5, #0x40]
1016873f0:	ldr	x3, [x5, #0x50]
1016873f4:	adrp	x0, 24647 ; 0x1076ce000
1016873f8:	add	x0, x0, #0x440
1016873fc:	adrp	x4, 31050 ; 0x108fd1000
101687400:	add	x4, x4, #0xda0
101687404:	bl	0x1003cb0b0
101687408:	ldr	x5, [sp, #0x38]
10168740c:	stp	x1, x2, [x5, #0x48]
101687410:	adrp	x27, 44075 ; 0x10c2b2000
101687414:	ldr	w6, [x27, #0x360]
101687418:	cbz	w6, 0x101687428
10168741c:	ldr	x6, [x5, #0x40]
101687420:	bl	0x100091de0
101687424:	stp	x0, x6, [x25]
101687428:	str	x0, [x5, #0x40]
10168742c:	adrp	x6, 1 ; 0x101688000
101687430:	add	x6, x6, #0x3e0
101687434:	adrp	x7, 31050 ; 0x108fd1000
101687438:	add	x7, x7, #0xda0
10168743c:	stp	x6, x7, [sp, #0x48]
101687440:	ldp	x1, x2, [x5, #0x28]
101687444:	ldr	x3, [x5, #0x38]
101687448:	adrp	x0, 24647 ; 0x1076ce000
10168744c:	add	x0, x0, #0x440
101687450:	add	x4, sp, #0x48
101687454:	bl	0x1003cb0b0
101687458:	ldr	x5, [sp, #0x38]
10168745c:	stp	x1, x2, [x5, #0x30]
101687460:	adrp	x27, 44075 ; 0x10c2b2000
101687464:	ldr	w6, [x27, #0x360]
101687468:	cbz	w6, 0x101687478
10168746c:	ldr	x1, [x5, #0x28]
101687470:	bl	0x100091de0
101687474:	stp	x0, x1, [x25]
101687478:	str	x0, [x5, #0x28]
10168747c:	ldur	x29, [sp, #-0x8]
101687480:	ldr	x30, [sp], #0x60
101687484:	ret
101687488:	str	x0, [sp, #0x8]
10168748c:	mov	x3, x30
101687490:	bl	0x10008fe50
101687494:	ldr	x0, [sp, #0x8]
101687498:	b	0x101687230
10168749c:	udf	#0x0

# ====== 0x1016874a0  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).IsPluginsDisabled ======
1016874a0:	ldr	x16, [x28, #0x10]
1016874a4:	cmp	sp, x16
1016874a8:	b.ls	0x10168750c
1016874ac:	str	x30, [sp, #-0x30]!
1016874b0:	stur	x29, [sp, #-0x8]
1016874b4:	sub	x29, sp, #0x8
1016874b8:	stp	x1, x2, [sp, #0x40]
1016874bc:	bl	0x1016875d0
1016874c0:	cbnz	x1, 0x1016874e0
1016874c4:	cbz	x0, 0x1016874d0
1016874c8:	ldrb	w0, [x0, #0x8]
1016874cc:	b	0x1016874d4
1016874d0:	mov	x0, xzr
1016874d4:	ldur	x29, [sp, #-0x8]
1016874d8:	ldr	x30, [sp], #0x30
1016874dc:	ret
1016874e0:	adrp	x27, 43736 ; 0x10c15f000
1016874e4:	add	x27, x27, #0x9e0
1016874e8:	ldp	x4, x3, [x27]
1016874ec:	mov	x0, x1
1016874f0:	mov	x1, x2
1016874f4:	mov	x2, x4
1016874f8:	bl	0x100099120
1016874fc:	eor	x0, x0, #0x1
101687500:	ldur	x29, [sp, #-0x8]
101687504:	ldr	x30, [sp], #0x30
101687508:	ret
10168750c:	stp	x0, x1, [sp, #0x8]
101687510:	str	x2, [sp, #0x18]
101687514:	mov	x3, x30
101687518:	bl	0x10008fe50
10168751c:	ldp	x0, x1, [sp, #0x8]
101687520:	ldr	x2, [sp, #0x18]
101687524:	b	0x1016874a0
101687528:	udf	#0x0
10168752c:	udf	#0x0

# ====== 0x101687530  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).IsMarketplaceDisabled ======
101687530:	ldr	x16, [x28, #0x10]
101687534:	cmp	sp, x16
101687538:	b.ls	0x1016875b0
10168753c:	str	x30, [sp, #-0x30]!
101687540:	stur	x29, [sp, #-0x8]
101687544:	sub	x29, sp, #0x8
101687548:	stp	x1, x2, [sp, #0x40]
10168754c:	bl	0x1016875d0
101687550:	cbnz	x1, 0x101687584
101687554:	cbz	x0, 0x101687568
101687558:	ldrb	w1, [x0, #0x8]
10168755c:	tbz	w1, #0x0, 0x101687568
101687560:	orr	x0, xzr, #0x1
101687564:	b	0x101687578
101687568:	cbz	x0, 0x101687574
10168756c:	ldrb	w0, [x0, #0x9]
101687570:	b	0x101687578
101687574:	mov	x0, xzr
101687578:	ldur	x29, [sp, #-0x8]
10168757c:	ldr	x30, [sp], #0x30
101687580:	ret
101687584:	adrp	x27, 43736 ; 0x10c15f000
101687588:	add	x27, x27, #0x9e0
10168758c:	ldp	x4, x3, [x27]
101687590:	mov	x0, x1
101687594:	mov	x1, x2
101687598:	mov	x2, x4
10168759c:	bl	0x100099120
1016875a0:	eor	x0, x0, #0x1
1016875a4:	ldur	x29, [sp, #-0x8]
1016875a8:	ldr	x30, [sp], #0x30
1016875ac:	ret
1016875b0:	stp	x0, x1, [sp, #0x8]
1016875b4:	str	x2, [sp, #0x18]
1016875b8:	mov	x3, x30
1016875bc:	bl	0x10008fe50
1016875c0:	ldp	x0, x1, [sp, #0x8]
1016875c4:	ldr	x2, [sp, #0x18]
1016875c8:	b	0x101687530
1016875cc:	udf	#0x0

# ====== 0x1016875d0  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).pluginControls ======
1016875d0:	ldr	x16, [x28, #0x10]
1016875d4:	cmp	sp, x16
1016875d8:	b.ls	0x10168766c
1016875dc:	str	x30, [sp, #-0x30]!
1016875e0:	stur	x29, [sp, #-0x8]
1016875e4:	sub	x29, sp, #0x8
1016875e8:	stp	x1, x2, [sp, #0x40]
1016875ec:	cbz	x0, 0x101687604
1016875f0:	stp	x0, x1, [sp, #0x38]
1016875f4:	str	x2, [sp, #0x48]
1016875f8:	ldp	x0, x1, [x0]
1016875fc:	bl	0x101679a80
101687600:	tbz	w0, #0x0, 0x101687620
101687604:	adrp	x27, 43736 ; 0x10c15f000
101687608:	add	x27, x27, #0x9e0
10168760c:	ldp	x1, x2, [x27]
101687610:	mov	x0, xzr
101687614:	ldur	x29, [sp, #-0x8]
101687618:	ldr	x30, [sp], #0x30
10168761c:	ret
101687620:	ldr	x3, [sp, #0x38]
101687624:	ldp	x3, x0, [x3]
101687628:	ldr	x3, [x3, #0x18]
10168762c:	ldp	x1, x2, [sp, #0x40]
101687630:	blr	x3
101687634:	cbnz	x1, 0x10168765c
101687638:	cbz	x0, 0x101687644
10168763c:	ldr	x0, [x0, #0x30]
101687640:	b	0x101687648
101687644:	mov	x0, xzr
101687648:	mov	x1, xzr
10168764c:	mov	x2, xzr
101687650:	ldur	x29, [sp, #-0x8]
101687654:	ldr	x30, [sp], #0x30
101687658:	ret
10168765c:	mov	x0, xzr
101687660:	ldur	x29, [sp, #-0x8]
101687664:	ldr	x30, [sp], #0x30
101687668:	ret
10168766c:	stp	x0, x1, [sp, #0x8]
101687670:	str	x2, [sp, #0x18]
101687674:	mov	x3, x30
101687678:	bl	0x10008fe50
10168767c:	ldp	x0, x1, [sp, #0x8]
101687680:	ldr	x2, [sp, #0x18]
101687684:	b	0x1016875d0
101687688:	udf	#0x0
10168768c:	udf	#0x0

# ====== 0x101687690  google3/third_party/jetski/admin_controls/admincontrols.overridePluginControls ======
101687690:	ldr	x16, [x28, #0x10]
101687694:	sub	x17, sp, #0x20
101687698:	cmp	x17, x16
10168769c:	b.ls	0x10168789c
1016876a0:	str	x30, [sp, #-0xa0]!
1016876a4:	stur	x29, [sp, #-0x8]
1016876a8:	sub	x29, sp, #0x8
1016876ac:	cbz	x1, 0x1016876b8
1016876b0:	ldr	x6, [x1, #0x30]
1016876b4:	b	0x1016876bc
1016876b8:	mov	x6, xzr
1016876bc:	cbz	x6, 0x1016876c8
1016876c0:	ldrb	w7, [x6, #0x8]
1016876c4:	b	0x1016876cc
1016876c8:	mov	x7, xzr
1016876cc:	tbnz	w7, #0x0, 0x1016876dc
1016876d0:	cbz	x6, 0x101687890
1016876d4:	ldrb	w6, [x6, #0x9]
1016876d8:	tbz	w6, #0x0, 0x101687890
1016876dc:	ldr	x6, [x0, #0x8]
1016876e0:	cbnz	x6, 0x101687728
1016876e4:	str	x0, [sp, #0xa8]
1016876e8:	strb	w7, [sp, #0x57]
1016876ec:	adrp	x0, 30826 ; 0x108ef1000
1016876f0:	add	x0, x0, #0xc08
1016876f4:	bl	0x100021410
1016876f8:	adrp	x27, 44075 ; 0x10c2b2000
1016876fc:	ldr	w1, [x27, #0x360]
101687700:	cbnz	w1, 0x10168770c
101687704:	ldr	x6, [sp, #0xa8]
101687708:	b	0x10168771c
10168770c:	ldr	x6, [sp, #0xa8]
101687710:	ldr	x7, [x6, #0x8]
101687714:	bl	0x100091de0
101687718:	stp	x0, x7, [x25]
10168771c:	str	x0, [x6, #0x8]
101687720:	mov	x0, x6
101687724:	ldrb	w7, [sp, #0x57]
101687728:	ldr	x6, [x0, #0x8]
10168772c:	adrp	x8, 7526 ; 0x1033ed000
101687730:	add	x8, x8, #0x99
101687734:	mov	x9, #0x12
101687738:	stp	x8, x9, [sp, #0x78]
10168773c:	tbnz	w7, #0x0, 0x101687750
101687740:	orr	x0, xzr, #0x1
101687744:	orr	x1, xzr, #0x1
101687748:	add	x2, sp, #0x78
10168774c:	b	0x1016877bc
101687750:	str	x6, [sp, #0x68]
101687754:	add	x0, sp, #0x78
101687758:	orr	x1, xzr, #0x2
10168775c:	orr	x2, xzr, #0x1
101687760:	mov	x3, x2
101687764:	adrp	x4, 28021 ; 0x1083fc000
101687768:	add	x4, x4, #0xdc8
10168776c:	bl	0x10008c680
101687770:	str	x2, [sp, #0x58]
101687774:	mov	x5, #0x14
101687778:	str	x5, [x0, #0x18]
10168777c:	adrp	x27, 44075 ; 0x10c2b2000
101687780:	ldr	w5, [x27, #0x360]
101687784:	cbz	w5, 0x101687794
101687788:	ldr	x1, [x0, #0x10]
10168778c:	bl	0x100091dd0
101687790:	str	x1, [x25]
101687794:	str	x0, [sp, #0x60]
101687798:	adrp	x1, 7559 ; 0x10340e000
10168779c:	add	x1, x1, #0x4d3
1016877a0:	str	x1, [x0, #0x10]
1016877a4:	ldr	x0, [sp, #0x68]
1016877a8:	bl	0x1016878b0
1016877ac:	ldr	x6, [sp, #0x68]
1016877b0:	ldr	x0, [sp, #0x58]
1016877b4:	orr	x1, xzr, #0x2
1016877b8:	ldr	x2, [sp, #0x60]
1016877bc:	cbz	x6, 0x1016877e4
1016877c0:	ldp	x6, x7, [x6, #0x8]
1016877c4:	adrp	x8, 30899 ; 0x108f3a000
1016877c8:	add	x8, x8, #0x308
1016877cc:	cmp	x6, x8
1016877d0:	b.eq	0x1016877d8
1016877d4:	mov	x7, xzr
1016877d8:	b.ne	0x1016877e4
1016877dc:	ldr	x6, [x7]
1016877e0:	b	0x1016877e8
1016877e4:	mov	x6, xzr
1016877e8:	cbz	x6, 0x101687884
1016877ec:	str	x6, [sp, #0x70]
1016877f0:	ldp	x7, x8, [x6, #0x38]
1016877f4:	ldr	x6, [x6, #0x48]
1016877f8:	mov	x3, x2
1016877fc:	mov	x4, x1
101687800:	mov	x5, x0
101687804:	mov	x0, x7
101687808:	mov	x1, x8
10168780c:	mov	x2, x6
101687810:	bl	0x101687bd0
101687814:	ldr	x6, [sp, #0x70]
101687818:	stp	x1, x2, [x6, #0x40]
10168781c:	adrp	x27, 44075 ; 0x10c2b2000
101687820:	ldr	w7, [x27, #0x360]
101687824:	cbz	w7, 0x101687834
101687828:	ldr	x7, [x6, #0x38]
10168782c:	bl	0x100091de0
101687830:	stp	x0, x7, [x25]
101687834:	str	x0, [x6, #0x38]
101687838:	adrp	x7, 7489 ; 0x1033c8000
10168783c:	add	x7, x7, #0xcd3
101687840:	orr	x8, xzr, #0x10
101687844:	stp	x7, x8, [sp, #0x88]
101687848:	ldp	x0, x1, [x6, #0x20]
10168784c:	ldr	x2, [x6, #0x30]
101687850:	add	x3, sp, #0x88
101687854:	orr	x4, xzr, #0x1
101687858:	mov	x5, x4
10168785c:	bl	0x101687c70
101687860:	ldr	x6, [sp, #0x70]
101687864:	stp	x1, x2, [x6, #0x28]
101687868:	adrp	x27, 44075 ; 0x10c2b2000
10168786c:	ldr	w7, [x27, #0x360]
101687870:	cbz	w7, 0x101687880
101687874:	ldr	x1, [x6, #0x20]
101687878:	bl	0x100091de0
10168787c:	stp	x0, x1, [x25]
101687880:	str	x0, [x6, #0x20]
101687884:	ldur	x29, [sp, #-0x8]
101687888:	ldr	x30, [sp], #0xa0
10168788c:	ret
101687890:	ldur	x29, [sp, #-0x8]
101687894:	ldr	x30, [sp], #0xa0
101687898:	ret
10168789c:	stp	x0, x1, [sp, #0x8]
1016878a0:	mov	x3, x30
1016878a4:	bl	0x10008fe50
1016878a8:	ldp	x0, x1, [sp, #0x8]
1016878ac:	b	0x101687690

# ====== 0x1016878b0  google3/third_party/jetski/admin_controls/admincontrols.disablePluginKind ======
1016878b0:	ldr	x16, [x28, #0x10]
1016878b4:	sub	x17, sp, #0x90
1016878b8:	cmp	x17, x16
1016878bc:	b.ls	0x101687bb0
1016878c0:	sub	x20, sp, #0x110
1016878c4:	stp	x29, x30, [x20, #-0x8]
1016878c8:	mov	sp, x20
1016878cc:	sub	x29, sp, #0x8
1016878d0:	ldr	x4, [x0, #0x20]
1016878d4:	cbnz	x4, 0x101687914
1016878d8:	str	x0, [sp, #0x118]
1016878dc:	adrp	x0, 30604 ; 0x108e13000
1016878e0:	add	x0, x0, #0xf30
1016878e4:	bl	0x100021410
1016878e8:	adrp	x27, 44075 ; 0x10c2b2000
1016878ec:	ldr	w1, [x27, #0x360]
1016878f0:	cbnz	w1, 0x1016878fc
1016878f4:	ldr	x4, [sp, #0x118]
1016878f8:	b	0x10168790c
1016878fc:	ldr	x4, [sp, #0x118]
101687900:	ldr	x5, [x4, #0x20]
101687904:	bl	0x100091de0
101687908:	stp	x0, x5, [x25]
10168790c:	str	x0, [x4, #0x20]
101687910:	mov	x0, x4
101687914:	ldr	x4, [x0, #0x20]
101687918:	str	x4, [sp, #0x98]
10168791c:	ldr	x5, [x4, #0x70]
101687920:	cbnz	x5, 0x101687950
101687924:	bl	0x1000876c0
101687928:	adrp	x27, 44075 ; 0x10c2b2000
10168792c:	ldr	w1, [x27, #0x360]
101687930:	cbnz	w1, 0x10168793c
101687934:	ldr	x4, [sp, #0x98]
101687938:	b	0x10168794c
10168793c:	ldr	x4, [sp, #0x98]
101687940:	ldr	x5, [x4, #0x70]
101687944:	bl	0x100091de0
101687948:	stp	x0, x5, [x25]
10168794c:	str	x0, [x4, #0x70]
101687950:	ldr	x1, [x4, #0x70]
101687954:	adrp	x0, 27352 ; 0x10815f000
101687958:	add	x0, x0, #0x458
10168795c:	adrp	x2, 7266 ; 0x1032e9000
101687960:	add	x2, x2, #0x28e
101687964:	orr	x3, xzr, #0x6
101687968:	bl	0x10000ad40
10168796c:	strb	wzr, [x0]
101687970:	ldr	x4, [sp, #0x98]
101687974:	ldr	x4, [x4, #0x8]
101687978:	cbz	x4, 0x1016879d8
10168797c:	str	x4, [sp, #0x80]
101687980:	adrp	x5, 7595 ; 0x103432000
101687984:	add	x5, x5, #0x81b
101687988:	mov	x6, #0x16
10168798c:	stp	x5, x6, [sp, #0xc8]
101687990:	adrp	x5, 7266 ; 0x1032e9000
101687994:	add	x5, x5, #0x28e
101687998:	orr	x6, xzr, #0x6
10168799c:	stp	x5, x6, [sp, #0xd8]
1016879a0:	adrp	x5, 7575 ; 0x10341e000
1016879a4:	add	x5, x5, #0xc01
1016879a8:	mov	x6, #0x15
1016879ac:	stp	x5, x6, [sp, #0xe8]
1016879b0:	adrp	x5, 7559 ; 0x10340e000
1016879b4:	add	x5, x5, #0x4e7
1016879b8:	mov	x6, #0x14
1016879bc:	stp	x5, x6, [sp, #0xf8]
1016879c0:	ldp	x5, x6, [x4, #0x40]
1016879c4:	mov	x7, xzr
1016879c8:	mov	x8, xzr
1016879cc:	mov	x9, xzr
1016879d0:	mov	x0, xzr
1016879d4:	b	0x1016879f0
1016879d8:	ldp	x29, x30, [sp, #-0x8]
1016879dc:	add	sp, sp, #0x110
1016879e0:	ret
1016879e4:	add	x5, x5, #0x10
1016879e8:	sub	x6, x6, #0x1
1016879ec:	mov	x8, x1
1016879f0:	cmp	x6, #0x0
1016879f4:	b.le	0x101687b50
1016879f8:	str	x9, [sp, #0x90]
1016879fc:	str	x6, [sp, #0x78]
101687a00:	str	x8, [sp, #0x68]
101687a04:	strb	w7, [sp, #0x57]
101687a08:	str	x0, [sp, #0x70]
101687a0c:	str	x5, [sp, #0xa0]
101687a10:	ldp	x10, x2, [x5]
101687a14:	str	x2, [sp, #0x60]
101687a18:	str	x10, [sp, #0x88]
101687a1c:	mov	x11, xzr
101687a20:	b	0x101687a28
101687a24:	add	x11, x11, #0x1
101687a28:	cmp	x11, #0x4
101687a2c:	b.ge	0x101687aa8
101687a30:	add	x12, sp, #0xc8
101687a34:	add	x13, x12, x11, lsl #4
101687a38:	ldp	x1, x13, [x13]
101687a3c:	cmp	x13, x2
101687a40:	b.ne	0x101687a24
101687a44:	str	x11, [sp, #0x58]
101687a48:	mov	x0, x10
101687a4c:	bl	0x10000c320
101687a50:	tbnz	w0, #0x0, 0x101687a80
101687a54:	ldr	x0, [sp, #0x70]
101687a58:	ldr	x2, [sp, #0x60]
101687a5c:	ldr	x4, [sp, #0x80]
101687a60:	ldr	x5, [sp, #0xa0]
101687a64:	ldr	x6, [sp, #0x78]
101687a68:	ldrb	w7, [sp, #0x57]
101687a6c:	ldr	x8, [sp, #0x68]
101687a70:	ldp	x10, x9, [sp, #0x88]
101687a74:	ldr	x11, [sp, #0x58]
101687a78:	add	x12, sp, #0xc8
101687a7c:	b	0x101687a24
101687a80:	ldr	x0, [sp, #0x70]
101687a84:	ldr	x2, [sp, #0x60]
101687a88:	ldr	x4, [sp, #0x80]
101687a8c:	ldr	x5, [sp, #0xa0]
101687a90:	ldr	x6, [sp, #0x78]
101687a94:	ldrb	w7, [sp, #0x57]
101687a98:	ldr	x8, [sp, #0x68]
101687a9c:	ldp	x10, x9, [sp, #0x88]
101687aa0:	ldr	x1, [sp, #0x58]
101687aa4:	b	0x101687aac
101687aa8:	mov	x1, #-0x1
101687aac:	tbnz	x1, #0x3f, 0x101687ab8
101687ab0:	mov	x1, x8
101687ab4:	b	0x1016879e4
101687ab8:	add	x1, x8, #0x1
101687abc:	cmp	x0, x1
101687ac0:	b.hs	0x101687b24
101687ac4:	cmp	x1, #0x2
101687ac8:	b.gt	0x101687aec
101687acc:	tbnz	w7, #0x0, 0x101687aec
101687ad0:	cbnz	x8, 0x101687aec
101687ad4:	add	x9, sp, #0xa8
101687ad8:	stp	xzr, xzr, [x9]
101687adc:	stp	xzr, xzr, [x9, #0x10]
101687ae0:	orr	x0, xzr, #0x2
101687ae4:	orr	x7, xzr, #0x1
101687ae8:	b	0x101687b24
101687aec:	mov	x2, x0
101687af0:	orr	x3, xzr, #0x1
101687af4:	adrp	x4, 28021 ; 0x1083fc000
101687af8:	add	x4, x4, #0xdc8
101687afc:	mov	x0, x9
101687b00:	bl	0x10008c680
101687b04:	ldr	x4, [sp, #0x80]
101687b08:	ldr	x5, [sp, #0xa0]
101687b0c:	ldr	x6, [sp, #0x78]
101687b10:	ldr	x10, [sp, #0x88]
101687b14:	mov	x9, x0
101687b18:	mov	x0, x2
101687b1c:	ldrb	w7, [sp, #0x57]
101687b20:	ldr	x2, [sp, #0x60]
101687b24:	sub	x8, x1, #0x1
101687b28:	add	x8, x9, x8, lsl #4
101687b2c:	str	x2, [x8, #0x8]
101687b30:	adrp	x27, 44075 ; 0x10c2b2000
101687b34:	ldr	w2, [x27, #0x360]
101687b38:	cbz	w2, 0x101687b48
101687b3c:	ldr	x2, [x8]
101687b40:	bl	0x100091de0
101687b44:	stp	x10, x2, [x25]
101687b48:	str	x10, [x8]
101687b4c:	b	0x1016879e4
101687b50:	add	x3, sp, #0x110
101687b54:	mov	x5, sp
101687b58:	sub	x3, x3, x5
101687b5c:	mov	x1, x9
101687b60:	sub	x5, x9, x5
101687b64:	cmp	x5, x3
101687b68:	b.hs	0x101687b8c
101687b6c:	adrp	x0, 28021 ; 0x1083fc000
101687b70:	add	x0, x0, #0xdc8
101687b74:	mov	x2, x8
101687b78:	bl	0x100068870
101687b7c:	ldr	x4, [sp, #0x80]
101687b80:	mov	x8, x1
101687b84:	mov	x1, x0
101687b88:	mov	x0, x2
101687b8c:	stp	x8, x0, [x4, #0x48]
101687b90:	adrp	x27, 44075 ; 0x10c2b2000
101687b94:	ldr	w0, [x27, #0x360]
101687b98:	cbz	w0, 0x101687ba8
101687b9c:	ldr	x0, [x4, #0x40]
101687ba0:	bl	0x100091de0
101687ba4:	stp	x1, x0, [x25]
101687ba8:	str	x1, [x4, #0x40]
101687bac:	b	0x1016879d8
101687bb0:	str	x0, [sp, #0x8]
101687bb4:	mov	x3, x30
101687bb8:	bl	0x10008fe50
101687bbc:	ldr	x0, [sp, #0x8]
101687bc0:	b	0x1016878b0
101687bc4:	udf	#0x0
101687bc8:	udf	#0x0
101687bcc:	udf	#0x0

# ====== 0x101687bd0  google3/third_party/jetski/admin_controls/admincontrols.withoutComponents ======
101687bd0:	ldr	x16, [x28, #0x10]
101687bd4:	cmp	sp, x16
101687bd8:	b.ls	0x101687c48
101687bdc:	str	x30, [sp, #-0x60]!
101687be0:	stur	x29, [sp, #-0x8]
101687be4:	sub	x29, sp, #0x8
101687be8:	str	x0, [sp, #0x68]
101687bec:	str	x3, [sp, #0x80]
101687bf0:	adrp	x6, 1 ; 0x101688000
101687bf4:	add	x6, x6, #0x510
101687bf8:	str	x6, [sp, #0x38]
101687bfc:	stp	x4, x5, [sp, #0x48]
101687c00:	str	x3, [sp, #0x40]
101687c04:	mov	x3, x2
101687c08:	add	x4, sp, #0x38
101687c0c:	mov	x2, x1
101687c10:	mov	x1, x0
101687c14:	adrp	x0, 24647 ; 0x1076ce000
101687c18:	add	x0, x0, #0x720
101687c1c:	bl	0x101688980
101687c20:	cbnz	x1, 0x101687c3c
101687c24:	mov	x0, xzr
101687c28:	mov	x1, xzr
101687c2c:	mov	x2, xzr
101687c30:	ldur	x29, [sp, #-0x8]
101687c34:	ldr	x30, [sp], #0x60
101687c38:	ret
101687c3c:	ldur	x29, [sp, #-0x8]
101687c40:	ldr	x30, [sp], #0x60
101687c44:	ret
101687c48:	stp	x0, x1, [sp, #0x8]
101687c4c:	stp	x2, x3, [sp, #0x18]
101687c50:	stp	x4, x5, [sp, #0x28]
101687c54:	mov	x3, x30
101687c58:	bl	0x10008fe50
101687c5c:	ldp	x0, x1, [sp, #0x8]
101687c60:	ldp	x2, x3, [sp, #0x18]
101687c64:	ldp	x4, x5, [sp, #0x28]
101687c68:	b	0x101687bd0
101687c6c:	udf	#0x0

# ====== 0x101687c70  google3/third_party/jetski/admin_controls/admincontrols.withoutBuiltinSections ======
101687c70:	ldr	x16, [x28, #0x10]
101687c74:	cmp	sp, x16
101687c78:	b.ls	0x101687ce8
101687c7c:	str	x30, [sp, #-0x60]!
101687c80:	stur	x29, [sp, #-0x8]
101687c84:	sub	x29, sp, #0x8
101687c88:	str	x0, [sp, #0x68]
101687c8c:	str	x3, [sp, #0x80]
101687c90:	adrp	x6, 1 ; 0x101688000
101687c94:	add	x6, x6, #0x590
101687c98:	str	x6, [sp, #0x38]
101687c9c:	stp	x4, x5, [sp, #0x48]
101687ca0:	str	x3, [sp, #0x40]
101687ca4:	mov	x3, x2
101687ca8:	add	x4, sp, #0x38
101687cac:	mov	x2, x1
101687cb0:	mov	x1, x0
101687cb4:	adrp	x0, 24647 ; 0x1076ce000
101687cb8:	add	x0, x0, #0x700
101687cbc:	bl	0x1015c28e0
101687cc0:	cbnz	x1, 0x101687cdc
101687cc4:	mov	x0, xzr
101687cc8:	mov	x1, xzr
101687ccc:	mov	x2, xzr
101687cd0:	ldur	x29, [sp, #-0x8]
101687cd4:	ldr	x30, [sp], #0x60
101687cd8:	ret
101687cdc:	ldur	x29, [sp, #-0x8]
101687ce0:	ldr	x30, [sp], #0x60
101687ce4:	ret
101687ce8:	stp	x0, x1, [sp, #0x8]
101687cec:	stp	x2, x3, [sp, #0x18]
101687cf0:	stp	x4, x5, [sp, #0x28]
101687cf4:	mov	x3, x30
101687cf8:	bl	0x10008fe50
101687cfc:	ldp	x0, x1, [sp, #0x8]
101687d00:	ldp	x2, x3, [sp, #0x18]
101687d04:	ldp	x4, x5, [sp, #0x28]
101687d08:	b	0x101687c70
101687d0c:	udf	#0x0

# ====== 0x101687d10  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).OverrideCascadeConfig.deferwrap1 ======
101687d10:	ldr	x16, [x28, #0x10]
101687d14:	cmp	sp, x16
101687d18:	b.ls	0x101687d3c
101687d1c:	str	x30, [sp, #-0x20]!
101687d20:	stur	x29, [sp, #-0x8]
101687d24:	sub	x29, sp, #0x8
101687d28:	ldr	x0, [x26, #0x8]
101687d2c:	bl	0x10167a8b0
101687d30:	ldur	x29, [sp, #-0x8]
101687d34:	ldr	x30, [sp], #0x20
101687d38:	ret
101687d3c:	mov	x3, x30
101687d40:	bl	0x10008fdd0
101687d44:	b	0x101687d10
101687d48:	udf	#0x0
101687d4c:	udf	#0x0

# ====== 0x101687d50  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).enforceActuationAllowedUrlsGrants.func2 ======
101687d50:	ldr	x16, [x28, #0x10]
101687d54:	sub	x17, sp, #0x1d0
101687d58:	cmp	x17, x16
101687d5c:	b.ls	0x101687f10
101687d60:	sub	x20, sp, #0x250
101687d64:	stp	x29, x30, [x20, #-0x8]
101687d68:	mov	sp, x20
101687d6c:	sub	x29, sp, #0x8
101687d70:	str	x0, [sp, #0x258]
101687d74:	str	x4, [sp, #0x278]
101687d78:	str	x3, [sp, #0x270]
101687d7c:	ldp	x6, x7, [x26, #0x8]
101687d80:	str	x7, [sp, #0x140]
101687d84:	str	x6, [sp, #0x1f0]
101687d88:	ldp	x8, x9, [x26, #0x18]
101687d8c:	ldp	x10, x11, [x26, #0x28]
101687d90:	str	x10, [sp, #0x108]
101687d94:	str	x11, [sp, #0x1c0]
101687d98:	ldp	x12, x13, [x26, #0x38]
101687d9c:	str	x13, [sp, #0xf8]
101687da0:	str	x12, [sp, #0x148]
101687da4:	ldr	x14, [x26, #0x48]
101687da8:	str	x14, [sp, #0x100]
101687dac:	add	x15, sp, #0x150
101687db0:	stp	xzr, xzr, [x15]
101687db4:	stp	xzr, xzr, [x15, #0x10]
101687db8:	stp	xzr, xzr, [x15, #0x20]
101687dbc:	stp	xzr, xzr, [x15, #0x30]
101687dc0:	stp	xzr, xzr, [x15, #0x40]
101687dc4:	stp	xzr, xzr, [x15, #0x50]
101687dc8:	stp	xzr, xzr, [x15, #0x60]
101687dcc:	stp	x8, x9, [sp, #0x150]
101687dd0:	stp	x4, x5, [sp, #0x160]
101687dd4:	b	0x101687dec
101687dd8:	ldr	x4, [sp, #0x1e8]
101687ddc:	add	x0, x4, #0x10
101687de0:	ldr	x4, [sp, #0x138]
101687de4:	sub	x1, x4, #0x1
101687de8:	ldr	x3, [sp, #0x270]
101687dec:	cmp	x1, #0x0
101687df0:	b.le	0x101687f00
101687df4:	str	x1, [sp, #0x138]
101687df8:	str	x0, [sp, #0x1e8]
101687dfc:	ldp	x0, x1, [x0]
101687e00:	mov	x2, x3
101687e04:	bl	0x10101d1f0
101687e08:	stp	x0, x1, [sp, #0x1f8]
101687e0c:	add	x27, sp, #0x208
101687e10:	stp	x2, x3, [x27]
101687e14:	add	x27, sp, #0x218
101687e18:	stp	x4, x5, [x27]
101687e1c:	str	x6, [sp, #0x228]
101687e20:	str	w7, [sp, #0x230]
101687e24:	add	x27, sp, #0x238
101687e28:	stp	x8, x9, [x27]
101687e2c:	ldp	x3, x2, [sp, #0x1f8]
101687e30:	add	x27, sp, #0x200
101687e34:	ldp	x4, x5, [x27]
101687e38:	add	x27, sp, #0x210
101687e3c:	ldp	x6, x7, [x27]
101687e40:	add	x27, sp, #0x220
101687e44:	ldp	x8, x9, [x27]
101687e48:	add	x27, sp, #0x238
101687e4c:	ldp	x11, x12, [x27]
101687e50:	cbnz	x10, 0x101687dd8
101687e54:	ldr	x10, [sp, #0x140]
101687e58:	cmp	x2, x10
101687e5c:	b.ne	0x101687dd8
101687e60:	str	x4, [sp, #0x130]
101687e64:	str	x5, [sp, #0x1e0]
101687e68:	stp	x7, x12, [sp, #0x120]
101687e6c:	stp	x11, x8, [sp, #0x1d0]
101687e70:	str	x6, [sp, #0x118]
101687e74:	str	x3, [sp, #0x1c8]
101687e78:	str	x9, [sp, #0x110]
101687e7c:	ldp	x1, x0, [sp, #0x1f0]
101687e80:	bl	0x10000c320
101687e84:	tbz	w0, #0x0, 0x101687dd8
101687e88:	ldrsw	x7, [sp, #0x230]
101687e8c:	add	x16, sp, #0x8
101687e90:	add	x17, sp, #0x150
101687e94:	ldp	q16, q17, [x17]
101687e98:	stp	q16, q17, [x16]
101687e9c:	ldp	q16, q17, [x17, #0x20]
101687ea0:	stp	q16, q17, [x16, #0x20]
101687ea4:	ldp	q16, q17, [x17, #0x40]
101687ea8:	stp	q16, q17, [x16, #0x40]
101687eac:	ldr	q16, [x17, #0x60]
101687eb0:	str	q16, [x16, #0x60]
101687eb4:	ldr	x0, [sp, #0x1c8]
101687eb8:	ldr	x1, [sp, #0x130]
101687ebc:	ldr	x2, [sp, #0x1e0]
101687ec0:	ldp	x3, x4, [sp, #0x118]
101687ec4:	ldr	x5, [sp, #0x1d8]
101687ec8:	ldr	x6, [sp, #0x110]
101687ecc:	ldr	x8, [sp, #0x1d0]
101687ed0:	ldr	x9, [sp, #0x128]
101687ed4:	ldr	x10, [sp, #0x108]
101687ed8:	ldr	x11, [sp, #0x1c0]
101687edc:	ldr	x12, [sp, #0x148]
101687ee0:	ldp	x13, x14, [sp, #0xf8]
101687ee4:	mov	x15, xzr
101687ee8:	bl	0x10101dce0
101687eec:	tbz	w0, #0x0, 0x101687dd8
101687ef0:	orr	x0, xzr, #0x1
101687ef4:	ldp	x29, x30, [sp, #-0x8]
101687ef8:	add	sp, sp, #0x250
101687efc:	ret
101687f00:	mov	x0, xzr
101687f04:	ldp	x29, x30, [sp, #-0x8]
101687f08:	add	sp, sp, #0x250
101687f0c:	ret
101687f10:	stp	x0, x1, [sp, #0x8]
101687f14:	stp	x2, x3, [sp, #0x18]
101687f18:	stp	x4, x5, [sp, #0x28]
101687f1c:	mov	x3, x30
101687f20:	bl	0x10008fdd0
101687f24:	ldp	x0, x1, [sp, #0x8]
101687f28:	ldp	x2, x3, [sp, #0x18]
101687f2c:	ldp	x4, x5, [sp, #0x28]
101687f30:	b	0x101687d50
101687f34:	udf	#0x0
101687f38:	udf	#0x0
101687f3c:	udf	#0x0

# ====== 0x101687f40  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).enforceActuationAllowedUrlsGrants.func1 ======
101687f40:	ldr	x16, [x28, #0x10]
101687f44:	sub	x17, sp, #0x250
101687f48:	cmp	x17, x16
101687f4c:	b.ls	0x1016882ec
101687f50:	sub	x20, sp, #0x2d0
101687f54:	stp	x29, x30, [x20, #-0x8]
101687f58:	mov	sp, x20
101687f5c:	sub	x29, sp, #0x8
101687f60:	str	x0, [sp, #0x2d8]
101687f64:	str	x6, [sp, #0x308]
101687f68:	str	x4, [sp, #0x2f8]
101687f6c:	str	x3, [sp, #0x2f0]
101687f70:	ldp	x5, x7, [x26, #0x8]
101687f74:	str	x7, [sp, #0x148]
101687f78:	str	x5, [sp, #0x250]
101687f7c:	ldp	x8, x9, [x26, #0x18]
101687f80:	str	x9, [sp, #0x140]
101687f84:	str	x8, [sp, #0x248]
101687f88:	ldp	x10, x11, [x26, #0x28]
101687f8c:	str	x10, [sp, #0x118]
101687f90:	str	x11, [sp, #0x220]
101687f94:	ldp	x12, x13, [x26, #0x38]
101687f98:	str	x13, [sp, #0x100]
101687f9c:	str	x12, [sp, #0x150]
101687fa0:	ldr	x14, [x26, #0x48]
101687fa4:	str	x14, [sp, #0x108]
101687fa8:	mov	x2, xzr
101687fac:	mov	x15, xzr
101687fb0:	mov	x16, xzr
101687fb4:	mov	x17, xzr
101687fb8:	b	0x101687fe4
101687fbc:	ldr	x3, [sp, #0x238]
101687fc0:	add	x3, x3, #0x10
101687fc4:	ldr	x4, [sp, #0x138]
101687fc8:	sub	x4, x4, #0x1
101687fcc:	ldr	x6, [sp, #0x308]
101687fd0:	mov	x15, x2
101687fd4:	mov	x17, x1
101687fd8:	mov	x1, x4
101687fdc:	mov	x2, x0
101687fe0:	mov	x0, x3
101687fe4:	cmp	x1, #0x0
101687fe8:	b.le	0x101688168
101687fec:	stp	x15, x1, [sp, #0x130]
101687ff0:	str	x17, [sp, #0x128]
101687ff4:	str	x16, [sp, #0x240]
101687ff8:	strb	w2, [sp, #0xff]
101687ffc:	str	x0, [sp, #0x238]
101688000:	ldp	x0, x1, [x0]
101688004:	str	x0, [sp, #0x1c8]
101688008:	str	x1, [sp, #0x110]
10168800c:	mov	x2, x6
101688010:	bl	0x10101d1f0
101688014:	add	x27, sp, #0x278
101688018:	stp	x0, x1, [x27]
10168801c:	add	x27, sp, #0x288
101688020:	stp	x2, x3, [x27]
101688024:	add	x27, sp, #0x298
101688028:	stp	x4, x5, [x27]
10168802c:	str	x6, [sp, #0x2a8]
101688030:	str	w7, [sp, #0x2b0]
101688034:	add	x27, sp, #0x2b8
101688038:	stp	x8, x9, [x27]
10168803c:	add	x27, sp, #0x278
101688040:	ldp	x0, x2, [x27]
101688044:	add	x3, sp, #0x1d0
101688048:	add	x4, sp, #0x278
10168804c:	ldp	q16, q17, [x4]
101688050:	stp	q16, q17, [x3]
101688054:	ldp	q16, q17, [x4, #0x20]
101688058:	stp	q16, q17, [x3, #0x20]
10168805c:	ldr	q16, [x4, #0x40]
101688060:	str	q16, [x3, #0x40]
101688064:	cbnz	x10, 0x1016880c0
101688068:	ldr	x5, [sp, #0x148]
10168806c:	cmp	x2, x5
101688070:	b.ne	0x1016880c0
101688074:	ldr	x1, [sp, #0x250]
101688078:	bl	0x10000c320
10168807c:	tbz	w0, #0x0, 0x1016880c0
101688080:	add	x16, sp, #0x158
101688084:	stp	xzr, xzr, [x16]
101688088:	stp	xzr, xzr, [x16, #0x10]
10168808c:	stp	xzr, xzr, [x16, #0x20]
101688090:	stp	xzr, xzr, [x16, #0x30]
101688094:	stp	xzr, xzr, [x16, #0x40]
101688098:	stp	xzr, xzr, [x16, #0x50]
10168809c:	stp	xzr, xzr, [x16, #0x60]
1016880a0:	ldr	x17, [sp, #0x248]
1016880a4:	ldr	x19, [sp, #0x140]
1016880a8:	stp	x17, x19, [sp, #0x158]
1016880ac:	ldp	x20, x21, [sp, #0x1e0]
1016880b0:	stp	x20, x21, [sp, #0x168]
1016880b4:	ldr	x20, [sp, #0x2f0]
1016880b8:	ldr	x0, [sp, #0x2f8]
1016880bc:	b	0x1016881c8
1016880c0:	ldr	x6, [sp, #0x128]
1016880c4:	add	x1, x6, #0x1
1016880c8:	ldr	x2, [sp, #0x130]
1016880cc:	cmp	x2, x1
1016880d0:	b.lo	0x1016880e0
1016880d4:	ldr	x16, [sp, #0x240]
1016880d8:	ldrb	w0, [sp, #0xff]
1016880dc:	b	0x101688128
1016880e0:	cmp	x1, #0x2
1016880e4:	b.gt	0x10168810c
1016880e8:	ldrb	w0, [sp, #0xff]
1016880ec:	tbnz	w0, #0x0, 0x10168810c
1016880f0:	cbnz	x6, 0x10168810c
1016880f4:	add	x16, sp, #0x258
1016880f8:	stp	xzr, xzr, [x16]
1016880fc:	stp	xzr, xzr, [x16, #0x10]
101688100:	orr	x2, xzr, #0x2
101688104:	orr	x0, xzr, #0x1
101688108:	b	0x101688128
10168810c:	ldr	x0, [sp, #0x240]
101688110:	orr	x3, xzr, #0x1
101688114:	adrp	x4, 28020 ; 0x1083fc000
101688118:	add	x4, x4, #0xdc8
10168811c:	bl	0x10008c680
101688120:	mov	x16, x0
101688124:	ldrb	w0, [sp, #0xff]
101688128:	sub	x3, x1, #0x1
10168812c:	add	x3, x16, x3, lsl #4
101688130:	ldr	x4, [sp, #0x110]
101688134:	str	x4, [x3, #0x8]
101688138:	adrp	x27, 44074 ; 0x10c2b2000
10168813c:	ldr	w4, [x27, #0x360]
101688140:	cbz	w4, 0x10168815c
101688144:	str	x16, [sp, #0x230]
101688148:	ldr	x4, [x3]
10168814c:	bl	0x100091de0
101688150:	ldr	x6, [sp, #0x1c8]
101688154:	stp	x6, x4, [x25]
101688158:	ldr	x16, [sp, #0x230]
10168815c:	ldr	x4, [sp, #0x1c8]
101688160:	str	x4, [x3]
101688164:	b	0x101687fbc
101688168:	add	x3, sp, #0x2d0
10168816c:	mov	x4, sp
101688170:	sub	x3, x3, x4
101688174:	mov	x0, x16
101688178:	sub	x4, x16, x4
10168817c:	cmp	x4, x3
101688180:	b.hs	0x1016881a0
101688184:	mov	x1, x0
101688188:	mov	x2, x17
10168818c:	adrp	x0, 28020 ; 0x1083fc000
101688190:	add	x0, x0, #0xdc8
101688194:	bl	0x100068870
101688198:	mov	x17, x1
10168819c:	mov	x15, x2
1016881a0:	mov	x1, x17
1016881a4:	mov	x2, x15
1016881a8:	ldp	x29, x30, [sp, #-0x8]
1016881ac:	add	sp, sp, #0x2d0
1016881b0:	ret
1016881b4:	ldr	x17, [sp, #0x228]
1016881b8:	add	x20, x17, #0x10
1016881bc:	ldr	x17, [sp, #0x120]
1016881c0:	sub	x0, x17, #0x1
1016881c4:	add	x16, sp, #0x158
1016881c8:	cmp	x0, #0x0
1016881cc:	b.le	0x1016882d8
1016881d0:	str	x0, [sp, #0x120]
1016881d4:	str	x20, [sp, #0x228]
1016881d8:	ldp	x2, x3, [x20]
1016881dc:	add	x17, sp, #0x278
1016881e0:	stp	xzr, xzr, [x17]
1016881e4:	stp	xzr, xzr, [x17, #0x10]
1016881e8:	stp	xzr, xzr, [x17, #0x20]
1016881ec:	stp	xzr, xzr, [x17, #0x30]
1016881f0:	stp	xzr, xzr, [x17, #0x40]
1016881f4:	ldr	x17, [sp, #0x250]
1016881f8:	ldr	x1, [sp, #0x148]
1016881fc:	add	x27, sp, #0x278
101688200:	stp	x17, x1, [x27]
101688204:	add	x27, sp, #0x288
101688208:	stp	x2, x3, [x27]
10168820c:	orr	x4, xzr, #0x2
101688210:	str	x4, [sp, #0x298]
101688214:	add	x27, sp, #0x2a0
101688218:	ldp	x5, x6, [x27]
10168821c:	add	x27, sp, #0x2b8
101688220:	ldp	x8, x9, [x27]
101688224:	ldr	x0, [sp, #0x278]
101688228:	ldrsw	x7, [sp, #0x2b0]
10168822c:	add	x17, sp, #0x8
101688230:	ldp	q16, q17, [x16]
101688234:	stp	q16, q17, [x17]
101688238:	ldp	q16, q17, [x16, #0x20]
10168823c:	stp	q16, q17, [x17, #0x20]
101688240:	ldp	q16, q17, [x16, #0x40]
101688244:	stp	q16, q17, [x17, #0x40]
101688248:	ldr	q16, [x16, #0x60]
10168824c:	str	q16, [x17, #0x60]
101688250:	ldr	x10, [sp, #0x118]
101688254:	ldr	x11, [sp, #0x220]
101688258:	ldr	x12, [sp, #0x150]
10168825c:	ldp	x13, x14, [sp, #0x100]
101688260:	mov	x15, xzr
101688264:	bl	0x10101dce0
101688268:	tbz	w0, #0x0, 0x1016881b4
10168826c:	ldr	x5, [sp, #0x128]
101688270:	add	x1, x5, #0x1
101688274:	ldr	x2, [sp, #0x130]
101688278:	cmp	x2, x1
10168827c:	b.lo	0x101688288
101688280:	ldr	x0, [sp, #0x240]
101688284:	b	0x10168829c
101688288:	ldr	x0, [sp, #0x240]
10168828c:	orr	x3, xzr, #0x1
101688290:	adrp	x4, 28020 ; 0x1083fc000
101688294:	add	x4, x4, #0xdc8
101688298:	bl	0x10008c680
10168829c:	sub	x3, x1, #0x1
1016882a0:	add	x3, x0, x3, lsl #4
1016882a4:	ldr	x4, [sp, #0x110]
1016882a8:	str	x4, [x3, #0x8]
1016882ac:	adrp	x27, 44074 ; 0x10c2b2000
1016882b0:	ldr	w4, [x27, #0x360]
1016882b4:	cbnz	w4, 0x1016882c0
1016882b8:	ldr	x5, [sp, #0x1c8]
1016882bc:	b	0x1016882d0
1016882c0:	ldr	x4, [x3]
1016882c4:	bl	0x100091de0
1016882c8:	ldr	x5, [sp, #0x1c8]
1016882cc:	stp	x5, x4, [x25]
1016882d0:	str	x5, [x3]
1016882d4:	b	0x1016882e0
1016882d8:	ldp	x1, x2, [sp, #0x128]
1016882dc:	ldr	x0, [sp, #0x240]
1016882e0:	mov	x16, x0
1016882e4:	ldrb	w0, [sp, #0xff]
1016882e8:	b	0x101687fbc
1016882ec:	stp	x0, x1, [sp, #0x8]
1016882f0:	stp	x2, x3, [sp, #0x18]
1016882f4:	stp	x4, x5, [sp, #0x28]
1016882f8:	str	x6, [sp, #0x38]
1016882fc:	mov	x3, x30
101688300:	bl	0x10008fdd0
101688304:	ldp	x0, x1, [sp, #0x8]
101688308:	ldp	x2, x3, [sp, #0x18]
10168830c:	ldp	x4, x5, [sp, #0x28]
101688310:	ldr	x6, [sp, #0x38]
101688314:	b	0x101687f40
101688318:	udf	#0x0
10168831c:	udf	#0x0

# ====== 0x101688320  google3/third_party/jetski/admin_controls/admincontrols.(*Manager).overrideMultiagentControls.func1 ======
101688320:	ldr	x16, [x28, #0x10]
101688324:	cmp	sp, x16
101688328:	b.ls	0x1016883c0
10168832c:	str	x30, [sp, #-0x40]!
101688330:	stur	x29, [sp, #-0x8]
101688334:	sub	x29, sp, #0x8
101688338:	ldp	x3, x4, [x26, #0x8]
10168833c:	cbz	x0, 0x101688348
101688340:	ldp	x0, x2, [x0, #0x8]
101688344:	b	0x101688350
101688348:	mov	x2, xzr
10168834c:	mov	x0, xzr
101688350:	str	x2, [sp, #0x10]
101688354:	str	x4, [sp, #0x20]
101688358:	stp	x0, x3, [sp, #0x28]
10168835c:	mov	x5, xzr
101688360:	b	0x101688368
101688364:	add	x5, x5, #0x1
101688368:	cmp	x5, x4
10168836c:	b.ge	0x1016883a8
101688370:	add	x6, x3, x5, lsl #4
101688374:	ldp	x1, x6, [x6]
101688378:	cmp	x2, x6
10168837c:	b.ne	0x101688364
101688380:	str	x5, [sp, #0x18]
101688384:	bl	0x10000c320
101688388:	tbnz	w0, #0x0, 0x1016883a0
10168838c:	ldr	x0, [sp, #0x28]
101688390:	ldr	x2, [sp, #0x10]
101688394:	ldr	x3, [sp, #0x30]
101688398:	ldp	x5, x4, [sp, #0x18]
10168839c:	b	0x101688364
1016883a0:	ldr	x0, [sp, #0x18]
1016883a4:	b	0x1016883ac
1016883a8:	mov	x0, #-0x1
1016883ac:	lsr	x1, x0, #63
1016883b0:	eor	x0, x1, #0x1
1016883b4:	ldur	x29, [sp, #-0x8]
1016883b8:	ldr	x30, [sp], #0x40
1016883bc:	ret
1016883c0:	str	x0, [sp, #0x8]
1016883c4:	mov	x3, x30
1016883c8:	bl	0x10008fdd0
1016883cc:	ldr	x0, [sp, #0x8]
1016883d0:	b	0x101688320
1016883d4:	udf	#0x0
1016883d8:	udf	#0x0
1016883dc:	udf	#0x0

# ====== 0x1016883e0  google3/third_party/jetski/admin_controls/admincontrols.disableNativeSwarm.func4 ======
1016883e0:	ldr	x16, [x28, #0x10]
1016883e4:	cmp	sp, x16
1016883e8:	b.ls	0x1016884f8
1016883ec:	str	x30, [sp, #-0x70]!
1016883f0:	stur	x29, [sp, #-0x8]
1016883f4:	sub	x29, sp, #0x8
1016883f8:	str	x0, [sp, #0x78]
1016883fc:	cmp	x1, #0x5
101688400:	b.ne	0x10168842c
101688404:	ldr	w3, [x0]
101688408:	mov	x4, #0x7773
10168840c:	movk	x4, #0x7261, lsl #16
101688410:	cmp	w3, w4
101688414:	b.ne	0x10168842c
101688418:	ldrb	w3, [x0, #0x4]
10168841c:	cmp	w3, #0x6d
101688420:	b.ne	0x10168842c
101688424:	orr	x0, xzr, #0x1
101688428:	b	0x1016884ec
10168842c:	stp	x0, x1, [sp, #0x78]
101688430:	adrp	x3, 7252 ; 0x1032dc000
101688434:	add	x3, x3, #0x241
101688438:	str	x3, [sp, #0x48]
10168843c:	mov	x3, #0x5
101688440:	stp	x3, x0, [sp, #0x50]
101688444:	str	x1, [sp, #0x60]
101688448:	adrp	x27, 43990 ; 0x10c25e000
10168844c:	ldr	x1, [x27, #0xe30]
101688450:	adrp	x0, 27337 ; 0x108151000
101688454:	add	x0, x0, #0xe40
101688458:	add	x2, sp, #0x48
10168845c:	bl	0x1000089d0
101688460:	adrp	x27, 43761 ; 0x10c179000
101688464:	add	x27, x27, #0x8b0
101688468:	ldp	x3, x4, [x27]
10168846c:	str	x4, [sp, #0x30]
101688470:	str	x3, [sp, #0x40]
101688474:	ldp	x5, x6, [x0]
101688478:	tst	w1, #0x1
10168847c:	ldr	x7, [sp, #0x80]
101688480:	csel	x2, x6, x7, ne
101688484:	str	x2, [sp, #0x20]
101688488:	ldr	x6, [sp, #0x78]
10168848c:	csel	x0, x5, x6, ne
101688490:	str	x0, [sp, #0x38]
101688494:	mov	x5, xzr
101688498:	b	0x1016884a0
10168849c:	add	x5, x5, #0x1
1016884a0:	cmp	x5, x4
1016884a4:	b.ge	0x1016884e0
1016884a8:	add	x6, x3, x5, lsl #4
1016884ac:	ldp	x1, x6, [x6]
1016884b0:	cmp	x2, x6
1016884b4:	b.ne	0x10168849c
1016884b8:	str	x5, [sp, #0x28]
1016884bc:	bl	0x10000c320
1016884c0:	tbnz	w0, #0x0, 0x1016884d8
1016884c4:	ldr	x0, [sp, #0x38]
1016884c8:	ldr	x2, [sp, #0x20]
1016884cc:	ldr	x3, [sp, #0x40]
1016884d0:	ldp	x5, x4, [sp, #0x28]
1016884d4:	b	0x10168849c
1016884d8:	ldr	x0, [sp, #0x28]
1016884dc:	b	0x1016884e4
1016884e0:	mov	x0, #-0x1
1016884e4:	lsr	x1, x0, #63
1016884e8:	eor	x0, x1, #0x1
1016884ec:	ldur	x29, [sp, #-0x8]
1016884f0:	ldr	x30, [sp], #0x70
1016884f4:	ret
1016884f8:	stp	x0, x1, [sp, #0x8]
1016884fc:	mov	x3, x30
101688500:	bl	0x10008fdd0
101688504:	ldp	x0, x1, [sp, #0x8]
101688508:	b	0x1016883e0
10168850c:	udf	#0x0

# ====== 0x101688510  google3/third_party/jetski/admin_controls/admincontrols.withoutComponents.func1 ======
101688510:	ldr	x16, [x28, #0x10]
101688514:	cmp	sp, x16
101688518:	b.ls	0x101688570
10168851c:	str	x30, [sp, #-0x40]!
101688520:	stur	x29, [sp, #-0x8]
101688524:	sub	x29, sp, #0x8
101688528:	ldp	x2, x3, [x26, #0x8]
10168852c:	cbz	x0, 0x101688554
101688530:	ldp	x5, x6, [x0, #0x8]
101688534:	adrp	x7, 30898 ; 0x108f3a000
101688538:	add	x7, x7, #0x328
10168853c:	cmp	x5, x7
101688540:	b.eq	0x101688548
101688544:	mov	x6, xzr
101688548:	b.ne	0x101688554
10168854c:	ldp	x0, x1, [x6]
101688550:	b	0x10168855c
101688554:	mov	x1, xzr
101688558:	mov	x0, xzr
10168855c:	ldr	x4, [x26, #0x18]
101688560:	bl	0x10101adb0
101688564:	ldur	x29, [sp, #-0x8]
101688568:	ldr	x30, [sp], #0x40
10168856c:	ret
101688570:	str	x0, [sp, #0x8]
101688574:	mov	x3, x30
101688578:	bl	0x10008fdd0
10168857c:	ldr	x0, [sp, #0x8]
101688580:	b	0x101688510
101688584:	udf	#0x0
101688588:	udf	#0x0
10168858c:	udf	#0x0

# ====== 0x101688590  google3/third_party/jetski/admin_controls/admincontrols.withoutBuiltinSections.func1 ======
101688590:	ldr	x16, [x28, #0x10]
101688594:	cmp	sp, x16
101688598:	b.ls	0x1016885f0
10168859c:	str	x30, [sp, #-0x40]!
1016885a0:	stur	x29, [sp, #-0x8]
1016885a4:	sub	x29, sp, #0x8
1016885a8:	ldp	x2, x3, [x26, #0x8]
1016885ac:	cbz	x0, 0x1016885d4
1016885b0:	ldp	x5, x6, [x0, #0x8]
1016885b4:	adrp	x7, 30898 ; 0x108f3a000
1016885b8:	add	x7, x7, #0x368
1016885bc:	cmp	x5, x7
1016885c0:	b.eq	0x1016885c8
1016885c4:	mov	x6, xzr
1016885c8:	b.ne	0x1016885d4
1016885cc:	ldp	x0, x1, [x6]
1016885d0:	b	0x1016885dc
1016885d4:	mov	x1, xzr
1016885d8:	mov	x0, xzr
1016885dc:	ldr	x4, [x26, #0x18]
1016885e0:	bl	0x10101adb0
1016885e4:	ldur	x29, [sp, #-0x8]
1016885e8:	ldr	x30, [sp], #0x40
1016885ec:	ret
1016885f0:	str	x0, [sp, #0x8]
1016885f4:	mov	x3, x30
1016885f8:	bl	0x10008fdd0
1016885fc:	ldr	x0, [sp, #0x8]
101688600:	b	0x101688590
101688604:	udf	#0x0
101688608:	udf	#0x0
10168860c:	udf	#0x0

# ====== 0x101688610  google3/third_party/jetski/admin_controls/admincontrols.disableNativeSwarm.func1 ======
101688610:	ldr	x16, [x28, #0x10]
101688614:	cmp	sp, x16
101688618:	b.ls	0x10168867c
10168861c:	str	x30, [sp, #-0x40]!
101688620:	stur	x29, [sp, #-0x8]
101688624:	sub	x29, sp, #0x8
101688628:	cbz	x0, 0x101688650
10168862c:	ldp	x5, x6, [x0, #0x8]
101688630:	adrp	x7, 30898 ; 0x108f3a000
101688634:	add	x7, x7, #0x328
101688638:	cmp	x5, x7
10168863c:	b.eq	0x101688644
101688640:	mov	x6, xzr
101688644:	b.ne	0x101688650
101688648:	ldp	x0, x1, [x6]
10168864c:	b	0x101688658
101688650:	mov	x1, xzr
101688654:	mov	x0, xzr
101688658:	adrp	x27, 43761 ; 0x10c179000
10168865c:	add	x27, x27, #0x890
101688660:	ldp	x2, x3, [x27]
101688664:	adrp	x27, 43761 ; 0x10c179000
101688668:	ldr	x4, [x27, #0x8a0]
10168866c:	bl	0x10101adb0
101688670:	ldur	x29, [sp, #-0x8]
101688674:	ldr	x30, [sp], #0x40
101688678:	ret
10168867c:	str	x0, [sp, #0x8]
101688680:	mov	x3, x30
101688684:	bl	0x10008fe50
101688688:	ldr	x0, [sp, #0x8]
10168868c:	b	0x101688610

# ====== 0x101688690  google3/third_party/jetski/admin_controls/admincontrols.disableNativeSwarm.func2 ======
101688690:	ldr	x16, [x28, #0x10]
101688694:	cmp	sp, x16
101688698:	b.ls	0x10168879c
10168869c:	str	x30, [sp, #-0x50]!
1016886a0:	stur	x29, [sp, #-0x8]
1016886a4:	sub	x29, sp, #0x8
1016886a8:	str	x0, [sp, #0x58]
1016886ac:	cbz	x0, 0x1016886d4
1016886b0:	ldp	x5, x6, [x0, #0x8]
1016886b4:	adrp	x7, 30898 ; 0x108f3a000
1016886b8:	add	x7, x7, #0x368
1016886bc:	cmp	x5, x7
1016886c0:	b.eq	0x1016886c8
1016886c4:	mov	x6, xzr
1016886c8:	b.ne	0x1016886d4
1016886cc:	ldp	x5, x1, [x6]
1016886d0:	b	0x1016886dc
1016886d4:	mov	x1, xzr
1016886d8:	mov	x5, xzr
1016886dc:	adrp	x6, 7402 ; 0x103372000
1016886e0:	add	x6, x6, #0x6c3
1016886e4:	orr	x7, xzr, #0xc
1016886e8:	stp	x6, x7, [sp, #0x38]
1016886ec:	mov	x0, x5
1016886f0:	add	x2, sp, #0x38
1016886f4:	orr	x3, xzr, #0x1
1016886f8:	mov	x4, x3
1016886fc:	bl	0x10101adb0
101688700:	tbz	w0, #0x0, 0x10168870c
101688704:	orr	x0, xzr, #0x1
101688708:	b	0x101688790
10168870c:	ldr	x0, [sp, #0x58]
101688710:	cbz	x0, 0x101688738
101688714:	ldp	x1, x2, [x0, #0x8]
101688718:	adrp	x3, 30898 ; 0x108f3a000
10168871c:	add	x3, x3, #0x388
101688720:	cmp	x1, x3
101688724:	b.eq	0x10168872c
101688728:	mov	x2, xzr
10168872c:	b.ne	0x101688738
101688730:	ldr	x1, [x2]
101688734:	b	0x10168873c
101688738:	mov	x1, xzr
10168873c:	cbz	x1, 0x101688748
101688740:	ldp	x1, x2, [x1, #0x8]
101688744:	b	0x101688750
101688748:	mov	x2, xzr
10168874c:	mov	x1, xzr
101688750:	cmp	x2, #0xc
101688754:	b.ne	0x10168878c
101688758:	ldr	x2, [x1]
10168875c:	mov	x3, #0x7773
101688760:	movk	x3, #0x7261, lsl #16
101688764:	movk	x3, #0x5f6d, lsl #32
101688768:	movk	x3, #0x6f77, lsl #48
10168876c:	cmp	x2, x3
101688770:	b.ne	0x10168878c
101688774:	ldr	w1, [x1, #0x8]
101688778:	mov	x2, #0x6b72
10168877c:	movk	x2, #0x7265, lsl #16
101688780:	cmp	w1, w2
101688784:	cset	x0, eq
101688788:	b	0x101688790
10168878c:	mov	x0, xzr
101688790:	ldur	x29, [sp, #-0x8]
101688794:	ldr	x30, [sp], #0x50
101688798:	ret
10168879c:	str	x0, [sp, #0x8]
1016887a0:	mov	x3, x30
1016887a4:	bl	0x10008fe50
1016887a8:	ldr	x0, [sp, #0x8]
1016887ac:	b	0x101688690

# ====== 0x1016887b0  google3/third_party/jetski/admin_controls/admincontrols.disableNativeSwarm.func3 ======
1016887b0:	ldr	x16, [x28, #0x10]
1016887b4:	cmp	sp, x16
1016887b8:	b.ls	0x101688894
1016887bc:	str	x30, [sp, #-0x70]!
1016887c0:	stur	x29, [sp, #-0x8]
1016887c4:	sub	x29, sp, #0x8
1016887c8:	stp	x0, x1, [sp, #0x78]
1016887cc:	adrp	x3, 7252 ; 0x1032dc000
1016887d0:	add	x3, x3, #0x241
1016887d4:	str	x3, [sp, #0x48]
1016887d8:	mov	x3, #0x5
1016887dc:	stp	x3, x0, [sp, #0x50]
1016887e0:	str	x1, [sp, #0x60]
1016887e4:	adrp	x27, 43990 ; 0x10c25e000
1016887e8:	ldr	x1, [x27, #0xe30]
1016887ec:	adrp	x0, 27337 ; 0x108151000
1016887f0:	add	x0, x0, #0xe40
1016887f4:	add	x2, sp, #0x48
1016887f8:	bl	0x1000089d0
1016887fc:	adrp	x27, 43761 ; 0x10c179000
101688800:	add	x27, x27, #0x8b0
101688804:	ldp	x3, x4, [x27]
101688808:	str	x4, [sp, #0x28]
10168880c:	str	x3, [sp, #0x40]
101688810:	ldp	x5, x6, [x0]
101688814:	tst	w1, #0x1
101688818:	ldr	x7, [sp, #0x80]
10168881c:	csel	x2, x6, x7, ne
101688820:	str	x2, [sp, #0x20]
101688824:	ldr	x6, [sp, #0x78]
101688828:	csel	x0, x5, x6, ne
10168882c:	str	x0, [sp, #0x38]
101688830:	mov	x5, xzr
101688834:	b	0x10168883c
101688838:	add	x5, x5, #0x1
10168883c:	cmp	x5, x4
101688840:	b.ge	0x10168887c
101688844:	add	x6, x3, x5, lsl #4
101688848:	ldp	x1, x6, [x6]
10168884c:	cmp	x2, x6
101688850:	b.ne	0x101688838
101688854:	str	x5, [sp, #0x30]
101688858:	bl	0x10000c320
10168885c:	tbnz	w0, #0x0, 0x101688874
101688860:	ldr	x0, [sp, #0x38]
101688864:	ldr	x2, [sp, #0x20]
101688868:	ldr	x3, [sp, #0x40]
10168886c:	ldp	x4, x5, [sp, #0x28]
101688870:	b	0x101688838
101688874:	ldr	x0, [sp, #0x30]
101688878:	b	0x101688880
10168887c:	mov	x0, #-0x1
101688880:	lsr	x1, x0, #63
101688884:	eor	x0, x1, #0x1
101688888:	ldur	x29, [sp, #-0x8]
10168888c:	ldr	x30, [sp], #0x70
101688890:	ret
101688894:	stp	x0, x1, [sp, #0x8]
101688898:	mov	x3, x30
10168889c:	bl	0x10008fe50
1016888a0:	ldp	x0, x1, [sp, #0x8]
1016888a4:	b	0x1016887b0
1016888a8:	udf	#0x0
1016888ac:	udf	#0x0

# ====== 0x1016888b0  google3/third_party/jetski/admin_controls/admincontrols.modelIDTokens.func1 ======
1016888b0:	ldr	x16, [x28, #0x10]
1016888b4:	cmp	sp, x16
1016888b8:	b.ls	0x10168896c
1016888bc:	str	x30, [sp, #-0x20]!
1016888c0:	stur	x29, [sp, #-0x8]
1016888c4:	sub	x29, sp, #0x8
1016888c8:	cmp	w0, #0xff
1016888cc:	b.hi	0x1016888f0
1016888d0:	ubfx	x2, x0, #0, #8
1016888d4:	adrp	x3, 31083 ; 0x108ff3000
1016888d8:	add	x3, x3, #0x7a0
1016888dc:	ldrb	w2, [x3, x2]
1016888e0:	tst	w2, #0x60
1016888e4:	cset	x2, ne
1016888e8:	cmp	w0, #0xff
1016888ec:	b	0x101688918
1016888f0:	str	w0, [sp, #0x28]
1016888f4:	adrp	x27, 43731 ; 0x10c15b000
1016888f8:	ldr	x2, [x27, #0xe00]
1016888fc:	mov	x1, x0
101688900:	mov	x0, x2
101688904:	bl	0x1000c7800
101688908:	ldrsw	x1, [sp, #0x28]
10168890c:	cmp	w1, #0xff
101688910:	mov	x2, x0
101688914:	mov	x0, x1
101688918:	tbz	w2, #0x0, 0x101688924
10168891c:	mov	x0, xzr
101688920:	b	0x101688960
101688924:	b.gt	0x101688944
101688928:	cmp	w0, #0x30
10168892c:	b.lt	0x10168893c
101688930:	cmp	w0, #0x39
101688934:	cset	x1, le
101688938:	b	0x10168895c
10168893c:	mov	x1, xzr
101688940:	b	0x10168895c
101688944:	adrp	x27, 43731 ; 0x10c15b000
101688948:	ldr	x2, [x27, #0xde8]
10168894c:	mov	x1, x0
101688950:	mov	x0, x2
101688954:	bl	0x1000c7800
101688958:	mov	x1, x0
10168895c:	eor	x0, x1, #0x1
101688960:	ldur	x29, [sp, #-0x8]
101688964:	ldr	x30, [sp], #0x20
101688968:	ret
10168896c:	str	w0, [sp, #0x8]
101688970:	mov	x3, x30
101688974:	bl	0x10008fe50
101688978:	ldrsw	x0, [sp, #0x8]
10168897c:	b	0x1016888b0

# ====== 0x101688de0  google3/third_party/jetski/admin_controls/admincontrols.adminControlsProvider.GetExperimentConfig ======
101688de0:	ldr	x16, [x28, #0x10]
101688de4:	cmp	sp, x16
101688de8:	b.ls	0x101688e20
101688dec:	str	x30, [sp, #-0x20]!
101688df0:	stur	x29, [sp, #-0x8]
101688df4:	sub	x29, sp, #0x8
101688df8:	stp	x0, x1, [sp, #0x28]
101688dfc:	stp	x2, x3, [sp, #0x38]
101688e00:	str	x4, [sp, #0x48]
101688e04:	ldr	x2, [sp, #0x28]
101688e08:	ldr	x2, [x2, #0x20]
101688e0c:	mov	x0, x1
101688e10:	blr	x2
101688e14:	ldur	x29, [sp, #-0x8]
101688e18:	ldr	x30, [sp], #0x20
101688e1c:	ret
101688e20:	stp	x0, x1, [sp, #0x8]
101688e24:	stp	x2, x3, [sp, #0x18]
101688e28:	str	x4, [sp, #0x28]
101688e2c:	mov	x3, x30
101688e30:	bl	0x10008fe50
101688e34:	ldp	x0, x1, [sp, #0x8]
101688e38:	ldp	x2, x3, [sp, #0x18]
101688e3c:	ldr	x4, [sp, #0x28]
101688e40:	b	0x101688de0
101688e44:	udf	#0x0
101688e48:	udf	#0x0
101688e4c:	udf	#0x0

# ====== 0x101688e50  google3/third_party/jetski/admin_controls/admincontrols.(*adminControlsProvider).GetExperimentConfig ======
101688e50:	ldp	x1, x0, [x0]
101688e54:	ldr	x1, [x1, #0x20]
101688e58:	ret	x1
101688e5c:	udf	#0x0

# ====== 0x101688e60  google3/third_party/jetski/admin_controls/admincontrols.adminControlsProvider.GetExperimentIDs ======
101688e60:	ldr	x16, [x28, #0x10]
101688e64:	cmp	sp, x16
101688e68:	b.ls	0x101688ea0
101688e6c:	str	x30, [sp, #-0x20]!
101688e70:	stur	x29, [sp, #-0x8]
101688e74:	sub	x29, sp, #0x8
101688e78:	stp	x0, x1, [sp, #0x28]
101688e7c:	stp	x2, x3, [sp, #0x38]
101688e80:	str	x4, [sp, #0x48]
101688e84:	ldr	x2, [sp, #0x28]
101688e88:	ldr	x2, [x2, #0x28]
101688e8c:	mov	x0, x1
101688e90:	blr	x2
101688e94:	ldur	x29, [sp, #-0x8]
101688e98:	ldr	x30, [sp], #0x20
101688e9c:	ret
101688ea0:	stp	x0, x1, [sp, #0x8]
101688ea4:	stp	x2, x3, [sp, #0x18]
101688ea8:	str	x4, [sp, #0x28]
101688eac:	mov	x3, x30
101688eb0:	bl	0x10008fe50
101688eb4:	ldp	x0, x1, [sp, #0x8]
101688eb8:	ldp	x2, x3, [sp, #0x18]
101688ebc:	ldr	x4, [sp, #0x28]
101688ec0:	b	0x101688e60
101688ec4:	udf	#0x0
101688ec8:	udf	#0x0
101688ecc:	udf	#0x0

# ====== 0x101688ed0  google3/third_party/jetski/admin_controls/admincontrols.(*adminControlsProvider).GetExperimentIDs ======
101688ed0:	ldp	x1, x0, [x0]
101688ed4:	ldr	x1, [x1, #0x28]
101688ed8:	ret	x1
101688edc:	udf	#0x0

# ====== 0x101688ee0  google3/third_party/jetski/admin_controls/admincontrols.adminControlsProvider.GetInt ======
101688ee0:	ldr	x16, [x28, #0x10]
101688ee4:	cmp	sp, x16
101688ee8:	b.ls	0x101688f2c
101688eec:	str	x30, [sp, #-0x30]!
101688ef0:	stur	x29, [sp, #-0x8]
101688ef4:	sub	x29, sp, #0x8
101688ef8:	str	x5, [sp, #0x60]
101688efc:	stp	x0, x1, [sp, #0x38]
101688f00:	stp	x2, x3, [sp, #0x48]
101688f04:	str	x4, [sp, #0x58]
101688f08:	ldr	x3, [sp, #0x38]
101688f0c:	ldr	x3, [x3, #0x30]
101688f10:	mov	x0, x1
101688f14:	mov	x1, x5
101688f18:	mov	x2, x6
101688f1c:	blr	x3
101688f20:	ldur	x29, [sp, #-0x8]
101688f24:	ldr	x30, [sp], #0x30
101688f28:	ret
101688f2c:	stp	x0, x1, [sp, #0x8]
101688f30:	stp	x2, x3, [sp, #0x18]
101688f34:	stp	x4, x5, [sp, #0x28]
101688f38:	str	x6, [sp, #0x38]
101688f3c:	mov	x3, x30
101688f40:	bl	0x10008fe50
101688f44:	ldp	x0, x1, [sp, #0x8]
101688f48:	ldp	x2, x3, [sp, #0x18]
101688f4c:	ldp	x4, x5, [sp, #0x28]
101688f50:	ldr	x6, [sp, #0x38]
101688f54:	b	0x101688ee0
101688f58:	udf	#0x0
101688f5c:	udf	#0x0

# ====== 0x101688f60  google3/third_party/jetski/admin_controls/admincontrols.(*adminControlsProvider).GetInt ======
101688f60:	str	x1, [sp, #0x10]
101688f64:	ldp	x3, x0, [x0]
101688f68:	ldr	x3, [x3, #0x30]
101688f6c:	ret	x3

# ====== 0x101688f70  google3/third_party/jetski/admin_controls/admincontrols.adminControlsProvider.GetProto ======
101688f70:	ldr	x16, [x28, #0x10]
101688f74:	cmp	sp, x16
101688f78:	b.ls	0x101688fc8
101688f7c:	str	x30, [sp, #-0x40]!
101688f80:	stur	x29, [sp, #-0x8]
101688f84:	sub	x29, sp, #0x8
101688f88:	str	x5, [sp, #0x70]
101688f8c:	stp	x7, x8, [sp, #0x80]
101688f90:	stp	x0, x1, [sp, #0x48]
101688f94:	stp	x2, x3, [sp, #0x58]
101688f98:	str	x4, [sp, #0x68]
101688f9c:	ldr	x9, [sp, #0x48]
101688fa0:	ldr	x9, [x9, #0x38]
101688fa4:	mov	x0, x1
101688fa8:	mov	x1, x5
101688fac:	mov	x2, x6
101688fb0:	mov	x3, x7
101688fb4:	mov	x4, x8
101688fb8:	blr	x9
101688fbc:	ldur	x29, [sp, #-0x8]
101688fc0:	ldr	x30, [sp], #0x40
101688fc4:	ret
101688fc8:	stp	x0, x1, [sp, #0x8]
101688fcc:	stp	x2, x3, [sp, #0x18]
101688fd0:	stp	x4, x5, [sp, #0x28]
101688fd4:	stp	x6, x7, [sp, #0x38]
101688fd8:	str	x8, [sp, #0x48]
101688fdc:	mov	x3, x30
101688fe0:	bl	0x10008fe50
101688fe4:	ldp	x0, x1, [sp, #0x8]
101688fe8:	ldp	x2, x3, [sp, #0x18]
101688fec:	ldp	x4, x5, [sp, #0x28]
101688ff0:	ldp	x6, x7, [sp, #0x38]
101688ff4:	ldr	x8, [sp, #0x48]
101688ff8:	b	0x101688f70
101688ffc:	udf	#0x0

# ====== 0x101689000  google3/third_party/jetski/admin_controls/admincontrols.(*adminControlsProvider).GetProto ======
101689000:	str	x1, [sp, #0x10]
101689004:	stp	x3, x4, [sp, #0x20]
101689008:	ldp	x5, x0, [x0]
10168900c:	ldr	x5, [x5, #0x38]
101689010:	ret	x5
101689014:	udf	#0x0
101689018:	udf	#0x0
10168901c:	udf	#0x0

# ====== 0x101689020  google3/third_party/jetski/admin_controls/admincontrols.adminControlsProvider.GetString ======
101689020:	ldr	x16, [x28, #0x10]
101689024:	cmp	sp, x16
101689028:	b.ls	0x10168906c
10168902c:	str	x30, [sp, #-0x30]!
101689030:	stur	x29, [sp, #-0x8]
101689034:	sub	x29, sp, #0x8
101689038:	str	x5, [sp, #0x60]
10168903c:	stp	x0, x1, [sp, #0x38]
101689040:	stp	x2, x3, [sp, #0x48]
101689044:	str	x4, [sp, #0x58]
101689048:	ldr	x3, [sp, #0x38]
10168904c:	ldr	x3, [x3, #0x40]
101689050:	mov	x0, x1
101689054:	mov	x1, x5
101689058:	mov	x2, x6
10168905c:	blr	x3
101689060:	ldur	x29, [sp, #-0x8]
101689064:	ldr	x30, [sp], #0x30
101689068:	ret
10168906c:	stp	x0, x1, [sp, #0x8]
101689070:	stp	x2, x3, [sp, #0x18]
101689074:	stp	x4, x5, [sp, #0x28]
101689078:	str	x6, [sp, #0x38]
10168907c:	mov	x3, x30
101689080:	bl	0x10008fe50
101689084:	ldp	x0, x1, [sp, #0x8]
101689088:	ldp	x2, x3, [sp, #0x18]
10168908c:	ldp	x4, x5, [sp, #0x28]
101689090:	ldr	x6, [sp, #0x38]
101689094:	b	0x101689020
101689098:	udf	#0x0
10168909c:	udf	#0x0

# ====== 0x1016890a0  google3/third_party/jetski/admin_controls/admincontrols.(*adminControlsProvider).GetString ======
1016890a0:	str	x1, [sp, #0x10]
1016890a4:	ldp	x3, x0, [x0]
1016890a8:	ldr	x3, [x3, #0x40]
1016890ac:	ret	x3

# ====== 0x1016890b0  google3/third_party/jetski/admin_controls/admincontrols.adminControlsProvider.GetStringList ======
1016890b0:	ldr	x16, [x28, #0x10]
1016890b4:	cmp	sp, x16
1016890b8:	b.ls	0x1016890fc
1016890bc:	str	x30, [sp, #-0x30]!
1016890c0:	stur	x29, [sp, #-0x8]
1016890c4:	sub	x29, sp, #0x8
1016890c8:	str	x5, [sp, #0x60]
1016890cc:	stp	x0, x1, [sp, #0x38]
1016890d0:	stp	x2, x3, [sp, #0x48]
1016890d4:	str	x4, [sp, #0x58]
1016890d8:	ldr	x3, [sp, #0x38]
1016890dc:	ldr	x3, [x3, #0x48]
1016890e0:	mov	x0, x1
1016890e4:	mov	x1, x5
1016890e8:	mov	x2, x6
1016890ec:	blr	x3
1016890f0:	ldur	x29, [sp, #-0x8]
1016890f4:	ldr	x30, [sp], #0x30
1016890f8:	ret
1016890fc:	stp	x0, x1, [sp, #0x8]
101689100:	stp	x2, x3, [sp, #0x18]
101689104:	stp	x4, x5, [sp, #0x28]
101689108:	str	x6, [sp, #0x38]
10168910c:	mov	x3, x30
101689110:	bl	0x10008fe50
101689114:	ldp	x0, x1, [sp, #0x8]
101689118:	ldp	x2, x3, [sp, #0x18]
10168911c:	ldp	x4, x5, [sp, #0x28]
101689120:	ldr	x6, [sp, #0x38]
101689124:	b	0x1016890b0
101689128:	udf	#0x0
10168912c:	udf	#0x0

# ====== 0x101689130  google3/third_party/jetski/admin_controls/admincontrols.(*adminControlsProvider).GetStringList ======
101689130:	str	x1, [sp, #0x10]
101689134:	ldp	x3, x0, [x0]
101689138:	ldr	x3, [x3, #0x48]
10168913c:	ret	x3

# ====== 0x102aa92e0  google3/third_party/jetski/gateway/gateway.NewAuthProviderWithOptions ======
102aa92e0:	ldr	x16, [x28, #0x10]
102aa92e4:	sub	x17, sp, #0x20
102aa92e8:	cmp	x17, x16
102aa92ec:	b.ls	0x102aa9584
102aa92f0:	str	x30, [sp, #-0xa0]!
102aa92f4:	stur	x29, [sp, #-0x8]
102aa92f8:	sub	x29, sp, #0x8
102aa92fc:	str	x6, [sp, #0xd8]
102aa9300:	str	x10, [sp, #0xf8]
102aa9304:	stp	x3, x4, [sp, #0xc0]
102aa9308:	str	x5, [sp, #0xd0]
102aa930c:	stp	x1, x2, [sp, #0xb0]
102aa9310:	str	x0, [sp, #0xa8]
102aa9314:	stp	x7, x8, [sp, #0xe0]
102aa9318:	str	x9, [sp, #0xf0]
102aa931c:	mov	x0, x7
102aa9320:	mov	x1, x8
102aa9324:	bl	0x102aaabc0
102aa9328:	str	x0, [sp, #0x68]
102aa932c:	cbz	x1, 0x102aa93b8
102aa9330:	str	x2, [sp, #0x80]
102aa9334:	str	x1, [sp, #0x50]
102aa9338:	orr	x0, xzr, #0x10
102aa933c:	adrp	x1, 22945 ; 0x10844a000
102aa9340:	add	x1, x1, #0xaf0
102aa9344:	orr	x2, xzr, #0x1
102aa9348:	bl	0x100021d10
102aa934c:	ldr	x1, [sp, #0x50]
102aa9350:	cbz	x1, 0x102aa9358
102aa9354:	ldr	x1, [x1, #0x8]
102aa9358:	str	x1, [x0]
102aa935c:	adrp	x27, 38921 ; 0x10c2b2000
102aa9360:	ldr	w11, [x27, #0x360]
102aa9364:	cbnz	w11, 0x102aa9370
102aa9368:	ldr	x11, [sp, #0x80]
102aa936c:	b	0x102aa937c
102aa9370:	bl	0x100091dd0
102aa9374:	ldr	x11, [sp, #0x80]
102aa9378:	str	x11, [x25]
102aa937c:	str	x11, [x0, #0x8]
102aa9380:	nop
102aa9384:	mov	x1, xzr
102aa9388:	orr	x2, xzr, #0x2
102aa938c:	orr	x3, xzr, #0x1
102aa9390:	mov	x4, xzr
102aa9394:	mov	x5, xzr
102aa9398:	adrp	x6, 2644 ; 0x1034fd000
102aa939c:	add	x6, x6, #0xb1
102aa93a0:	mov	x7, #0x2d
102aa93a4:	mov	x8, x0
102aa93a8:	orr	x9, xzr, #0x1
102aa93ac:	mov	x10, x9
102aa93b0:	mov	x0, xzr
102aa93b4:	bl	0x10025ade0
102aa93b8:	ldp	x0, x1, [sp, #0xf0]
102aa93bc:	bl	0x102aaae20
102aa93c0:	str	x0, [sp, #0x70]
102aa93c4:	cbz	x1, 0x102aa9450
102aa93c8:	str	x2, [sp, #0x80]
102aa93cc:	str	x1, [sp, #0x50]
102aa93d0:	orr	x0, xzr, #0x10
102aa93d4:	adrp	x1, 22945 ; 0x10844a000
102aa93d8:	add	x1, x1, #0xaf0
102aa93dc:	orr	x2, xzr, #0x1
102aa93e0:	bl	0x100021d10
102aa93e4:	ldr	x1, [sp, #0x50]
102aa93e8:	cbz	x1, 0x102aa93f0
102aa93ec:	ldr	x1, [x1, #0x8]
102aa93f0:	str	x1, [x0]
102aa93f4:	adrp	x27, 38921 ; 0x10c2b2000
102aa93f8:	ldr	w11, [x27, #0x360]
102aa93fc:	cbnz	w11, 0x102aa9408
102aa9400:	ldr	x11, [sp, #0x80]
102aa9404:	b	0x102aa9414
102aa9408:	bl	0x100091dd0
102aa940c:	ldr	x11, [sp, #0x80]
102aa9410:	str	x11, [x25]
102aa9414:	str	x11, [x0, #0x8]
102aa9418:	nop
102aa941c:	mov	x1, xzr
102aa9420:	orr	x2, xzr, #0x2
102aa9424:	orr	x3, xzr, #0x1
102aa9428:	mov	x4, xzr
102aa942c:	mov	x5, xzr
102aa9430:	adrp	x6, 2582 ; 0x1034bf000
102aa9434:	add	x6, x6, #0xf0e
102aa9438:	mov	x7, #0x23
102aa943c:	mov	x8, x0
102aa9440:	orr	x9, xzr, #0x1
102aa9444:	mov	x10, x9
102aa9448:	mov	x0, xzr
102aa944c:	bl	0x10025ade0
102aa9450:	ldp	x0, x1, [sp, #0xc8]
102aa9454:	ldr	x2, [sp, #0xd8]
102aa9458:	adrp	x3, 2422 ; 0x10341f000
102aa945c:	add	x3, x3, #0x435
102aa9460:	mov	x4, #0x15
102aa9464:	bl	0x101681ac0
102aa9468:	str	x0, [sp, #0x78]
102aa946c:	nop
102aa9470:	ldp	x0, x1, [sp, #0x68]
102aa9474:	mov	x2, xzr
102aa9478:	mov	x3, xzr
102aa947c:	bl	0x102aab080
102aa9480:	str	x0, [sp, #0x90]
102aa9484:	orr	x0, xzr, #0x30
102aa9488:	adrp	x1, 24403 ; 0x1089fc000
102aa948c:	add	x1, x1, #0x898
102aa9490:	orr	x2, xzr, #0x1
102aa9494:	bl	0x100022750
102aa9498:	adrp	x5, 25743 ; 0x108f38000
102aa949c:	add	x5, x5, #0x48
102aa94a0:	str	x5, [x0]
102aa94a4:	adrp	x27, 38921 ; 0x10c2b2000
102aa94a8:	ldr	w5, [x27, #0x360]
102aa94ac:	cbnz	w5, 0x102aa94b8
102aa94b0:	ldr	x2, [sp, #0x90]
102aa94b4:	b	0x102aa94c4
102aa94b8:	bl	0x100091dd0
102aa94bc:	ldr	x2, [sp, #0x90]
102aa94c0:	str	x2, [x25]
102aa94c4:	str	x0, [sp, #0x60]
102aa94c8:	str	x2, [x0, #0x8]
102aa94cc:	ldp	x0, x1, [sp, #0xa8]
102aa94d0:	bl	0x101680bb0
102aa94d4:	str	x1, [sp, #0x58]
102aa94d8:	str	x0, [sp, #0x88]
102aa94dc:	adrp	x0, 25362 ; 0x108dbb000
102aa94e0:	add	x0, x0, #0xf18
102aa94e4:	bl	0x100021410
102aa94e8:	ldr	x2, [sp, #0x58]
102aa94ec:	str	x2, [x0, #0x20]
102aa94f0:	adrp	x27, 38921 ; 0x10c2b2000
102aa94f4:	ldr	w2, [x27, #0x360]
102aa94f8:	cbnz	w2, 0x102aa9520
102aa94fc:	ldr	x1, [sp, #0x88]
102aa9500:	ldr	x2, [sp, #0xb8]
102aa9504:	ldr	x3, [sp, #0x78]
102aa9508:	ldr	x4, [sp, #0xe0]
102aa950c:	ldr	x5, [sp, #0x68]
102aa9510:	ldr	x6, [sp, #0xf0]
102aa9514:	ldr	x7, [sp, #0x70]
102aa9518:	ldr	x8, [sp, #0x60]
102aa951c:	b	0x102aa9554
102aa9520:	bl	0x100091e40
102aa9524:	ldr	x1, [sp, #0x88]
102aa9528:	ldr	x2, [sp, #0xb8]
102aa952c:	stp	x1, x2, [x25]
102aa9530:	ldr	x3, [sp, #0x78]
102aa9534:	ldr	x4, [sp, #0xe0]
102aa9538:	stp	x3, x4, [x25, #0x10]
102aa953c:	ldr	x5, [sp, #0x68]
102aa9540:	ldr	x6, [sp, #0xf0]
102aa9544:	stp	x5, x6, [x25, #0x20]
102aa9548:	ldr	x7, [sp, #0x70]
102aa954c:	ldr	x8, [sp, #0x60]
102aa9550:	stp	x7, x8, [x25, #0x30]
102aa9554:	str	x1, [x0, #0x18]
102aa9558:	ldr	x1, [sp, #0xc0]
102aa955c:	stp	x2, x1, [x0, #0x28]
102aa9560:	stp	x3, x4, [x0, #0x38]
102aa9564:	ldr	x1, [sp, #0xe8]
102aa9568:	stp	x1, x5, [x0, #0x48]
102aa956c:	ldr	x1, [sp, #0xf8]
102aa9570:	stp	x6, x1, [x0, #0x58]
102aa9574:	stp	x7, x8, [x0, #0x68]
102aa9578:	ldur	x29, [sp, #-0x8]
102aa957c:	ldr	x30, [sp], #0xa0
102aa9580:	ret
102aa9584:	stp	x0, x1, [sp, #0x8]
102aa9588:	stp	x2, x3, [sp, #0x18]
102aa958c:	stp	x4, x5, [sp, #0x28]
102aa9590:	stp	x6, x7, [sp, #0x38]
102aa9594:	stp	x8, x9, [sp, #0x48]
102aa9598:	str	x10, [sp, #0x58]
102aa959c:	mov	x3, x30
102aa95a0:	bl	0x10008fe50
102aa95a4:	ldp	x0, x1, [sp, #0x8]
102aa95a8:	ldp	x2, x3, [sp, #0x18]
102aa95ac:	ldp	x4, x5, [sp, #0x28]
102aa95b0:	ldp	x6, x7, [sp, #0x38]
102aa95b4:	ldp	x8, x9, [sp, #0x48]
102aa95b8:	ldr	x10, [sp, #0x58]
102aa95bc:	b	0x102aa92e0

# ====== 0x102aa95c0  google3/third_party/jetski/gateway/gateway.NewAuthProviderFromSettings ======
102aa95c0:	ldr	x16, [x28, #0x10]
102aa95c4:	cmp	sp, x16
102aa95c8:	b.ls	0x102aa96d8
102aa95cc:	str	x30, [sp, #-0x70]!
102aa95d0:	stur	x29, [sp, #-0x8]
102aa95d4:	sub	x29, sp, #0x8
102aa95d8:	cbz	x0, 0x102aa969c
102aa95dc:	ldr	x11, [x0, #0x18]
102aa95e0:	cbz	x11, 0x102aa95f8
102aa95e4:	ldp	x12, x1, [x11, #0x8]
102aa95e8:	ldp	x2, x3, [x11, #0x18]
102aa95ec:	ldp	x4, x5, [x11, #0x28]
102aa95f0:	ldr	x6, [x11, #0x38]
102aa95f4:	b	0x102aa9614
102aa95f8:	mov	x6, xzr
102aa95fc:	mov	x5, xzr
102aa9600:	mov	x1, xzr
102aa9604:	mov	x3, xzr
102aa9608:	mov	x2, xzr
102aa960c:	mov	x4, xzr
102aa9610:	mov	x12, xzr
102aa9614:	ldr	x11, [x0, #0x10]
102aa9618:	cbz	x11, 0x102aa9624
102aa961c:	ldp	x9, x10, [x11]
102aa9620:	b	0x102aa962c
102aa9624:	mov	x10, xzr
102aa9628:	mov	x9, xzr
102aa962c:	str	x0, [sp, #0x78]
102aa9630:	ldp	x7, x8, [x0]
102aa9634:	mov	x0, x12
102aa9638:	bl	0x102aa92e0
102aa963c:	ldrsb	x27, [x0]
102aa9640:	adrp	x27, 38921 ; 0x10c2b2000
102aa9644:	ldr	w11, [x27, #0x360]
102aa9648:	cbnz	w11, 0x102aa9654
102aa964c:	ldr	x6, [sp, #0x78]
102aa9650:	b	0x102aa9664
102aa9654:	ldr	x5, [x0, #0x78]
102aa9658:	bl	0x100091de0
102aa965c:	ldr	x6, [sp, #0x78]
102aa9660:	stp	x6, x5, [x25]
102aa9664:	str	x6, [x0, #0x78]
102aa9668:	ldr	x5, [x6, #0x18]
102aa966c:	cbz	x5, 0x102aa9690
102aa9670:	ldp	x1, x2, [x5, #0x48]
102aa9674:	cbnz	x2, 0x102aa9680
102aa9678:	ldr	x6, [x5, #0x60]
102aa967c:	cbz	x6, 0x102aa9690
102aa9680:	str	x0, [sp, #0x60]
102aa9684:	ldp	x3, x4, [x5, #0x58]
102aa9688:	bl	0x102aa96f0
102aa968c:	ldr	x0, [sp, #0x60]
102aa9690:	ldur	x29, [sp, #-0x8]
102aa9694:	ldr	x30, [sp], #0x70
102aa9698:	ret
102aa969c:	mov	x0, xzr
102aa96a0:	mov	x1, xzr
102aa96a4:	mov	x2, xzr
102aa96a8:	mov	x3, xzr
102aa96ac:	mov	x4, xzr
102aa96b0:	mov	x5, xzr
102aa96b4:	mov	x6, xzr
102aa96b8:	mov	x7, xzr
102aa96bc:	mov	x8, xzr
102aa96c0:	mov	x9, xzr
102aa96c4:	mov	x10, xzr
102aa96c8:	bl	0x102aa92e0
102aa96cc:	ldur	x29, [sp, #-0x8]
102aa96d0:	ldr	x30, [sp], #0x70
102aa96d4:	ret
102aa96d8:	str	x0, [sp, #0x8]
102aa96dc:	mov	x3, x30
102aa96e0:	bl	0x10008fe50
102aa96e4:	ldr	x0, [sp, #0x8]
102aa96e8:	b	0x102aa95c0
102aa96ec:	udf	#0x0

# ====== 0x102aa96f0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).configureClientCertificate ======
102aa96f0:	ldr	x16, [x28, #0x10]
102aa96f4:	sub	x17, sp, #0x150
102aa96f8:	cmp	x17, x16
102aa96fc:	b.ls	0x102aa99e4
102aa9700:	sub	x20, sp, #0x1d0
102aa9704:	stp	x29, x30, [x20, #-0x8]
102aa9708:	mov	sp, x20
102aa970c:	sub	x29, sp, #0x8
102aa9710:	str	x1, [sp, #0x1e0]
102aa9714:	str	x3, [sp, #0x1f0]
102aa9718:	str	xzr, [sp, #0x1c0]
102aa971c:	str	x0, [sp, #0x1d8]
102aa9720:	strb	wzr, [sp, #0x9f]
102aa9724:	mov	x0, x1
102aa9728:	mov	x1, x2
102aa972c:	mov	x2, x3
102aa9730:	mov	x3, x4
102aa9734:	bl	0x101681310
102aa9738:	ldp	x15, x16, [sp, #0x8]
102aa973c:	stp	x0, x1, [sp, #0x138]
102aa9740:	stp	x2, x3, [sp, #0x148]
102aa9744:	stp	x4, x5, [sp, #0x158]
102aa9748:	stp	x6, x7, [sp, #0x168]
102aa974c:	stp	x8, x9, [sp, #0x178]
102aa9750:	stp	x10, x11, [sp, #0x188]
102aa9754:	stp	x12, x13, [sp, #0x198]
102aa9758:	str	x14, [sp, #0x1a8]
102aa975c:	add	x4, sp, #0xb0
102aa9760:	add	x5, sp, #0x138
102aa9764:	ldp	q16, q17, [x5]
102aa9768:	stp	q16, q17, [x4]
102aa976c:	ldp	q16, q17, [x5, #0x20]
102aa9770:	stp	q16, q17, [x4, #0x20]
102aa9774:	ldp	q16, q17, [x5, #0x40]
102aa9778:	stp	q16, q17, [x4, #0x40]
102aa977c:	ldr	q16, [x5, #0x60]
102aa9780:	str	q16, [x4, #0x60]
102aa9784:	ldr	x25, [x5, #0x70]
102aa9788:	str	x25, [x4, #0x70]
102aa978c:	cbz	x15, 0x102aa9828
102aa9790:	stp	x15, x16, [sp, #0xa0]
102aa9794:	orr	x0, xzr, #0x10
102aa9798:	adrp	x1, 22945 ; 0x10844a000
102aa979c:	add	x1, x1, #0xaf0
102aa97a0:	orr	x2, xzr, #0x1
102aa97a4:	bl	0x100021d10
102aa97a8:	ldr	x1, [sp, #0xa0]
102aa97ac:	cbz	x1, 0x102aa97b8
102aa97b0:	ldr	x15, [x1, #0x8]
102aa97b4:	b	0x102aa97bc
102aa97b8:	mov	x15, x1
102aa97bc:	str	x15, [x0]
102aa97c0:	adrp	x27, 38921 ; 0x10c2b2000
102aa97c4:	ldr	w11, [x27, #0x360]
102aa97c8:	cbnz	w11, 0x102aa97d4
102aa97cc:	ldr	x11, [sp, #0xa8]
102aa97d0:	b	0x102aa97e0
102aa97d4:	bl	0x100091dd0
102aa97d8:	ldr	x11, [sp, #0xa8]
102aa97dc:	str	x11, [x25]
102aa97e0:	str	x11, [x0, #0x8]
102aa97e4:	nop
102aa97e8:	mov	x1, xzr
102aa97ec:	orr	x2, xzr, #0x2
102aa97f0:	orr	x3, xzr, #0x1
102aa97f4:	mov	x4, xzr
102aa97f8:	mov	x5, xzr
102aa97fc:	adrp	x6, 2644 ; 0x1034fd000
102aa9800:	add	x6, x6, #0xde
102aa9804:	mov	x7, #0x2d
102aa9808:	mov	x8, x0
102aa980c:	orr	x9, xzr, #0x1
102aa9810:	mov	x10, x9
102aa9814:	mov	x0, xzr
102aa9818:	bl	0x10025ade0
102aa981c:	ldp	x29, x30, [sp, #-0x8]
102aa9820:	add	sp, sp, #0x1d0
102aa9824:	ret
102aa9828:	ldr	x0, [sp, #0x1d8]
102aa982c:	ldrsb	x27, [x0]
102aa9830:	bl	0x10009c2b0
102aa9834:	adrp	x1, 6 ; 0x102aaf000
102aa9838:	add	x1, x1, #0xd70
102aa983c:	ldr	x2, [sp, #0x1d8]
102aa9840:	stp	x1, x2, [sp, #0x1b0]
102aa9844:	add	x1, sp, #0x1b0
102aa9848:	str	x1, [sp, #0x1c0]
102aa984c:	orr	x1, xzr, #0x1
102aa9850:	strb	w1, [sp, #0x9f]
102aa9854:	ldr	x1, [x2, #0x70]
102aa9858:	ldp	x1, x3, [x1]
102aa985c:	adrp	x4, 25743 ; 0x108f38000
102aa9860:	add	x4, x4, #0x48
102aa9864:	cmp	x1, x4
102aa9868:	b.eq	0x102aa9870
102aa986c:	mov	x3, xzr
102aa9870:	b.ne	0x102aa993c
102aa9874:	str	x3, [sp, #0x128]
102aa9878:	orr	x0, xzr, #0x10
102aa987c:	adrp	x1, 23638 ; 0x1086ff000
102aa9880:	add	x1, x1, #0x4d8
102aa9884:	orr	x2, xzr, #0x1
102aa9888:	bl	0x100021d10
102aa988c:	adrp	x3, 6 ; 0x102aaf000
102aa9890:	add	x3, x3, #0xd20
102aa9894:	str	x3, [x0]
102aa9898:	adrp	x27, 38921 ; 0x10c2b2000
102aa989c:	ldr	w3, [x27, #0x360]
102aa98a0:	cbnz	w3, 0x102aa98ac
102aa98a4:	ldr	x16, [sp, #0x1d8]
102aa98a8:	b	0x102aa98b8
102aa98ac:	bl	0x100091dd0
102aa98b0:	ldr	x16, [sp, #0x1d8]
102aa98b4:	str	x16, [x25]
102aa98b8:	str	x16, [x0, #0x8]
102aa98bc:	ldp	x1, x2, [sp, #0xb0]
102aa98c0:	ldp	x3, x4, [sp, #0xc0]
102aa98c4:	ldp	x5, x6, [sp, #0xd0]
102aa98c8:	ldp	x7, x8, [sp, #0xe0]
102aa98cc:	ldp	x9, x10, [sp, #0xf0]
102aa98d0:	ldp	x11, x12, [sp, #0x100]
102aa98d4:	ldp	x13, x14, [sp, #0x110]
102aa98d8:	ldr	x15, [sp, #0x120]
102aa98dc:	str	x0, [sp, #0x8]
102aa98e0:	ldr	x0, [sp, #0x128]
102aa98e4:	bl	0x102aab3e0
102aa98e8:	ldr	x16, [sp, #0x1d8]
102aa98ec:	ldr	x16, [x16, #0x70]
102aa98f0:	adrp	x17, 25770 ; 0x108f53000
102aa98f4:	add	x17, x17, #0xd28
102aa98f8:	str	x17, [x16]
102aa98fc:	adrp	x27, 38921 ; 0x10c2b2000
102aa9900:	ldr	w17, [x27, #0x360]
102aa9904:	cbz	w17, 0x102aa991c
102aa9908:	str	x16, [sp, #0x130]
102aa990c:	ldr	x1, [x16, #0x8]
102aa9910:	bl	0x100091de0
102aa9914:	stp	x0, x1, [x25]
102aa9918:	ldr	x16, [sp, #0x130]
102aa991c:	str	x0, [x16, #0x8]
102aa9920:	strb	wzr, [sp, #0x9f]
102aa9924:	ldr	x26, [sp, #0x1c0]
102aa9928:	ldr	x0, [x26]
102aa992c:	blr	x0
102aa9930:	ldp	x29, x30, [sp, #-0x8]
102aa9934:	add	sp, sp, #0x1d0
102aa9938:	ret
102aa993c:	orr	x0, xzr, #0x10
102aa9940:	adrp	x1, 22945 ; 0x10844a000
102aa9944:	add	x1, x1, #0xaf0
102aa9948:	orr	x2, xzr, #0x1
102aa994c:	bl	0x100021d10
102aa9950:	ldr	x3, [sp, #0x1d8]
102aa9954:	ldr	x3, [x3, #0x70]
102aa9958:	ldp	x3, x4, [x3]
102aa995c:	cbz	x3, 0x102aa9964
102aa9960:	ldr	x3, [x3, #0x8]
102aa9964:	str	x3, [x0]
102aa9968:	adrp	x27, 38921 ; 0x10c2b2000
102aa996c:	ldr	w11, [x27, #0x360]
102aa9970:	cbz	w11, 0x102aa997c
102aa9974:	bl	0x100091dd0
102aa9978:	str	x4, [x25]
102aa997c:	str	x4, [x0, #0x8]
102aa9980:	nop
102aa9984:	mov	x1, xzr
102aa9988:	orr	x2, xzr, #0x2
102aa998c:	orr	x3, xzr, #0x1
102aa9990:	mov	x4, xzr
102aa9994:	mov	x5, xzr
102aa9998:	adrp	x6, 2724 ; 0x10354d000
102aa999c:	add	x6, x6, #0x4ef
102aa99a0:	mov	x7, #0x42
102aa99a4:	mov	x8, x0
102aa99a8:	orr	x9, xzr, #0x1
102aa99ac:	mov	x10, x9
102aa99b0:	mov	x0, xzr
102aa99b4:	bl	0x10025ade0
102aa99b8:	strb	wzr, [sp, #0x9f]
102aa99bc:	ldr	x26, [sp, #0x1c0]
102aa99c0:	ldr	x11, [x26]
102aa99c4:	blr	x11
102aa99c8:	ldp	x29, x30, [sp, #-0x8]
102aa99cc:	add	sp, sp, #0x1d0
102aa99d0:	ret
102aa99d4:	bl	0x10004cdc0
102aa99d8:	ldp	x29, x30, [sp, #-0x8]
102aa99dc:	add	sp, sp, #0x1d0
102aa99e0:	ret
102aa99e4:	stp	x0, x1, [sp, #0x8]
102aa99e8:	stp	x2, x3, [sp, #0x18]
102aa99ec:	str	x4, [sp, #0x28]
102aa99f0:	mov	x3, x30
102aa99f4:	bl	0x10008fe50
102aa99f8:	ldp	x0, x1, [sp, #0x8]
102aa99fc:	ldp	x2, x3, [sp, #0x18]
102aa9a00:	ldr	x4, [sp, #0x28]
102aa9a04:	b	0x102aa96f0
102aa9a08:	udf	#0x0
102aa9a0c:	udf	#0x0

# ====== 0x102aa9a10  google3/third_party/jetski/gateway/gateway.(*AuthProvider).AdminSettings ======
102aa9a10:	ldr	x16, [x28, #0x10]
102aa9a14:	cmp	sp, x16
102aa9a18:	b.ls	0x102aa9af8
102aa9a1c:	str	x30, [sp, #-0x50]!
102aa9a20:	stur	x29, [sp, #-0x8]
102aa9a24:	sub	x29, sp, #0x8
102aa9a28:	str	xzr, [sp, #0x40]
102aa9a2c:	strb	wzr, [sp, #0x27]
102aa9a30:	str	xzr, [sp, #0x28]
102aa9a34:	cbz	x0, 0x102aa9ad0
102aa9a38:	nop
102aa9a3c:	add	x3, x0, #0x10
102aa9a40:	adrp	x27, 38917 ; 0x10c2ae000
102aa9a44:	ldrb	w4, [x27, #0x78e]
102aa9a48:	tbz	w4, #0x0, 0x102aa9a5c
102aa9a4c:	orr	x4, xzr, #0x1
102aa9a54:	add	x5, x5, x4
102aa9a58:	b	0x102aa9a70
102aa9a5c:	orr	x4, xzr, #0x1
102aa9a60:	ldaxr	w5, [x3]
102aa9a64:	add	x5, x5, x4
102aa9a68:	stlxr	w27, w5, [x3]
102aa9a6c:	cbnz	x27, 0x102aa9a60
102aa9a70:	tbz	w5, #0x1f, 0x102aa9a8c
102aa9a74:	str	x0, [sp, #0x58]
102aa9a78:	add	x0, x0, #0xc
102aa9a7c:	mov	x1, xzr
102aa9a80:	mov	x2, xzr
102aa9a84:	bl	0x10008b640
102aa9a88:	ldr	x0, [sp, #0x58]
102aa9a8c:	adrp	x1, 6 ; 0x102aaf000
102aa9a90:	add	x1, x1, #0xdb0
102aa9a94:	stp	x1, x0, [sp, #0x30]
102aa9a98:	add	x1, sp, #0x30
102aa9a9c:	str	x1, [sp, #0x40]
102aa9aa0:	orr	x1, xzr, #0x1
102aa9aa4:	strb	w1, [sp, #0x27]
102aa9aa8:	ldr	x0, [x0, #0x78]
102aa9aac:	str	x0, [sp, #0x28]
102aa9ab0:	strb	wzr, [sp, #0x27]
102aa9ab4:	ldr	x26, [sp, #0x40]
102aa9ab8:	ldr	x0, [x26]
102aa9abc:	blr	x0
102aa9ac0:	ldr	x0, [sp, #0x28]
102aa9ac4:	ldur	x29, [sp, #-0x8]
102aa9ac8:	ldr	x30, [sp], #0x50
102aa9acc:	ret
102aa9ad0:	str	xzr, [sp, #0x28]
102aa9ad4:	mov	x0, xzr
102aa9ad8:	ldur	x29, [sp, #-0x8]
102aa9adc:	ldr	x30, [sp], #0x50
102aa9ae0:	ret
102aa9ae4:	bl	0x10004cdc0
102aa9ae8:	ldr	x0, [sp, #0x28]
102aa9aec:	ldur	x29, [sp, #-0x8]
102aa9af0:	ldr	x30, [sp], #0x50
102aa9af4:	ret
102aa9af8:	str	x0, [sp, #0x8]
102aa9afc:	mov	x3, x30
102aa9b00:	bl	0x10008fe50
102aa9b04:	ldr	x0, [sp, #0x8]
102aa9b08:	b	0x102aa9a10
102aa9b0c:	udf	#0x0

# ====== 0x102aa9b10  google3/third_party/jetski/gateway/gateway.(*AuthProvider).setLastDiscoveredCatalog ======
102aa9b10:	ldr	x16, [x28, #0x10]
102aa9b14:	cmp	sp, x16
102aa9b18:	b.ls	0x102aa9bb4
102aa9b1c:	str	x30, [sp, #-0x40]!
102aa9b20:	stur	x29, [sp, #-0x8]
102aa9b24:	sub	x29, sp, #0x8
102aa9b28:	str	xzr, [sp, #0x30]
102aa9b2c:	strb	wzr, [sp, #0x1f]
102aa9b30:	cbz	x0, 0x102aa9b98
102aa9b34:	cbz	x1, 0x102aa9b98
102aa9b38:	stp	x0, x1, [sp, #0x48]
102aa9b3c:	bl	0x10009c2b0
102aa9b40:	adrp	x1, 6 ; 0x102aaf000
102aa9b44:	add	x1, x1, #0xe30
102aa9b48:	ldr	x2, [sp, #0x48]
102aa9b4c:	stp	x1, x2, [sp, #0x20]
102aa9b50:	add	x26, sp, #0x20
102aa9b54:	str	x26, [sp, #0x30]
102aa9b58:	adrp	x27, 38921 ; 0x10c2b2000
102aa9b5c:	ldr	w1, [x27, #0x360]
102aa9b60:	cbnz	w1, 0x102aa9b6c
102aa9b64:	ldr	x1, [sp, #0x50]
102aa9b68:	b	0x102aa9b7c
102aa9b6c:	ldr	x0, [x2, #0x80]
102aa9b70:	bl	0x100091de0
102aa9b74:	ldr	x1, [sp, #0x50]
102aa9b78:	stp	x1, x0, [x25]
102aa9b7c:	str	x1, [x2, #0x80]
102aa9b80:	strb	wzr, [sp, #0x1f]
102aa9b84:	ldr	x0, [sp, #0x20]
102aa9b88:	blr	x0
102aa9b8c:	ldur	x29, [sp, #-0x8]
102aa9b90:	ldr	x30, [sp], #0x40
102aa9b94:	ret
102aa9b98:	ldur	x29, [sp, #-0x8]
102aa9b9c:	ldr	x30, [sp], #0x40
102aa9ba0:	ret
102aa9ba4:	bl	0x10004cdc0
102aa9ba8:	ldur	x29, [sp, #-0x8]
102aa9bac:	ldr	x30, [sp], #0x40
102aa9bb0:	ret
102aa9bb4:	stp	x0, x1, [sp, #0x8]
102aa9bb8:	mov	x3, x30
102aa9bbc:	bl	0x10008fe50
102aa9bc0:	ldp	x0, x1, [sp, #0x8]
102aa9bc4:	b	0x102aa9b10
102aa9bc8:	udf	#0x0
102aa9bcc:	udf	#0x0

# ====== 0x102aa9bd0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).getLastDiscoveredCatalog ======
102aa9bd0:	ldr	x16, [x28, #0x10]
102aa9bd4:	cmp	sp, x16
102aa9bd8:	b.ls	0x102aa9cb8
102aa9bdc:	str	x30, [sp, #-0x50]!
102aa9be0:	stur	x29, [sp, #-0x8]
102aa9be4:	sub	x29, sp, #0x8
102aa9be8:	str	xzr, [sp, #0x40]
102aa9bec:	strb	wzr, [sp, #0x27]
102aa9bf0:	str	xzr, [sp, #0x28]
102aa9bf4:	cbz	x0, 0x102aa9c90
102aa9bf8:	nop
102aa9bfc:	add	x3, x0, #0x10
102aa9c00:	adrp	x27, 38917 ; 0x10c2ae000
102aa9c04:	ldrb	w4, [x27, #0x78e]
102aa9c08:	tbz	w4, #0x0, 0x102aa9c1c
102aa9c0c:	orr	x4, xzr, #0x1
102aa9c14:	add	x5, x5, x4
102aa9c18:	b	0x102aa9c30
102aa9c1c:	orr	x4, xzr, #0x1
102aa9c20:	ldaxr	w5, [x3]
102aa9c24:	add	x5, x5, x4
102aa9c28:	stlxr	w27, w5, [x3]
102aa9c2c:	cbnz	x27, 0x102aa9c20
102aa9c30:	tbz	w5, #0x1f, 0x102aa9c4c
102aa9c34:	str	x0, [sp, #0x58]
102aa9c38:	add	x0, x0, #0xc
102aa9c3c:	mov	x1, xzr
102aa9c40:	mov	x2, xzr
102aa9c44:	bl	0x10008b640
102aa9c48:	ldr	x0, [sp, #0x58]
102aa9c4c:	adrp	x1, 6 ; 0x102aaf000
102aa9c50:	add	x1, x1, #0xe70
102aa9c54:	stp	x1, x0, [sp, #0x30]
102aa9c58:	add	x1, sp, #0x30
102aa9c5c:	str	x1, [sp, #0x40]
102aa9c60:	orr	x1, xzr, #0x1
102aa9c64:	strb	w1, [sp, #0x27]
102aa9c68:	ldr	x0, [x0, #0x80]
102aa9c6c:	str	x0, [sp, #0x28]
102aa9c70:	strb	wzr, [sp, #0x27]
102aa9c74:	ldr	x26, [sp, #0x40]
102aa9c78:	ldr	x0, [x26]
102aa9c7c:	blr	x0
102aa9c80:	ldr	x0, [sp, #0x28]
102aa9c84:	ldur	x29, [sp, #-0x8]
102aa9c88:	ldr	x30, [sp], #0x50
102aa9c8c:	ret
102aa9c90:	str	xzr, [sp, #0x28]
102aa9c94:	mov	x0, xzr
102aa9c98:	ldur	x29, [sp, #-0x8]
102aa9c9c:	ldr	x30, [sp], #0x50
102aa9ca0:	ret
102aa9ca4:	bl	0x10004cdc0
102aa9ca8:	ldr	x0, [sp, #0x28]
102aa9cac:	ldur	x29, [sp, #-0x8]
102aa9cb0:	ldr	x30, [sp], #0x50
102aa9cb4:	ret
102aa9cb8:	str	x0, [sp, #0x8]
102aa9cbc:	mov	x3, x30
102aa9cc0:	bl	0x10008fe50
102aa9cc4:	ldr	x0, [sp, #0x8]
102aa9cc8:	b	0x102aa9bd0
102aa9ccc:	udf	#0x0

# ====== 0x102aa9cd0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetTokenSource ======
102aa9cd0:	adrp	x27, 38845 ; 0x10c266000
102aa9cd4:	add	x27, x27, #0xd50
102aa9cd8:	ldp	x3, x4, [x27]
102aa9cdc:	mov	x0, xzr
102aa9ce0:	mov	x1, xzr
102aa9ce4:	mov	x2, xzr
102aa9ce8:	ret
102aa9cec:	udf	#0x0

# ====== 0x102aa9cf0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetCAICProject ======
102aa9cf0:	mov	x0, xzr
102aa9cf4:	mov	x1, xzr
102aa9cf8:	mov	x2, xzr
102aa9cfc:	mov	x3, xzr
102aa9d00:	ret
102aa9d04:	udf	#0x0
102aa9d08:	udf	#0x0
102aa9d0c:	udf	#0x0

# ====== 0x102aa9d10  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetGCPLocation ======
102aa9d10:	mov	x0, xzr
102aa9d14:	mov	x1, xzr
102aa9d18:	mov	x2, xzr
102aa9d1c:	mov	x3, xzr
102aa9d20:	ret
102aa9d24:	udf	#0x0
102aa9d28:	udf	#0x0
102aa9d2c:	udf	#0x0

# ====== 0x102aa9d30  google3/third_party/jetski/gateway/gateway.(*AuthProvider).IsBusinessPayGo ======
102aa9d30:	mov	x0, xzr
102aa9d34:	mov	x1, xzr
102aa9d38:	mov	x2, xzr
102aa9d3c:	ret

# ====== 0x102aa9d40  google3/third_party/jetski/gateway/gateway.(*AuthProvider).IsBusinessEnterprise ======
102aa9d40:	mov	x0, xzr
102aa9d44:	ret
102aa9d48:	udf	#0x0
102aa9d4c:	udf	#0x0

# ====== 0x102aa9d50  google3/third_party/jetski/gateway/gateway.(*AuthProvider).ResolveAuthMode ======
102aa9d50:	adrp	x0, 2129 ; 0x1032fa000
102aa9d54:	add	x0, x0, #0xa99
102aa9d58:	orr	x1, xzr, #0x7
102aa9d5c:	mov	x2, xzr
102aa9d60:	mov	x3, xzr
102aa9d64:	ret
102aa9d68:	udf	#0x0
102aa9d6c:	udf	#0x0

# ====== 0x102aa9d70  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetHTTPClient ======
102aa9d70:	ldr	x16, [x28, #0x10]
102aa9d74:	cmp	sp, x16
102aa9d78:	b.ls	0x102aa9e7c
102aa9d7c:	str	x30, [sp, #-0x60]!
102aa9d80:	stur	x29, [sp, #-0x8]
102aa9d84:	sub	x29, sp, #0x8
102aa9d88:	str	xzr, [sp, #0x50]
102aa9d8c:	strb	wzr, [sp, #0x27]
102aa9d90:	str	xzr, [sp, #0x38]
102aa9d94:	stp	xzr, xzr, [sp, #0x28]
102aa9d98:	cbz	x0, 0x102aa9e3c
102aa9d9c:	nop
102aa9da0:	add	x3, x0, #0x10
102aa9da4:	adrp	x27, 38917 ; 0x10c2ae000
102aa9da8:	ldrb	w4, [x27, #0x78e]
102aa9dac:	tbz	w4, #0x0, 0x102aa9dc0
102aa9db0:	orr	x4, xzr, #0x1
102aa9db8:	add	x5, x5, x4
102aa9dbc:	b	0x102aa9dd4
102aa9dc0:	orr	x4, xzr, #0x1
102aa9dc4:	ldaxr	w5, [x3]
102aa9dc8:	add	x5, x5, x4
102aa9dcc:	stlxr	w27, w5, [x3]
102aa9dd0:	cbnz	x27, 0x102aa9dc4
102aa9dd4:	tbz	w5, #0x1f, 0x102aa9df0
102aa9dd8:	str	x0, [sp, #0x68]
102aa9ddc:	add	x0, x0, #0xc
102aa9de0:	mov	x1, xzr
102aa9de4:	mov	x2, xzr
102aa9de8:	bl	0x10008b640
102aa9dec:	ldr	x0, [sp, #0x68]
102aa9df0:	adrp	x1, 6 ; 0x102aaf000
102aa9df4:	add	x1, x1, #0xef0
102aa9df8:	stp	x1, x0, [sp, #0x40]
102aa9dfc:	add	x1, sp, #0x40
102aa9e00:	str	x1, [sp, #0x50]
102aa9e04:	orr	x1, xzr, #0x1
102aa9e08:	strb	w1, [sp, #0x27]
102aa9e0c:	ldr	x0, [x0, #0x70]
102aa9e10:	str	x0, [sp, #0x38]
102aa9e14:	stp	xzr, xzr, [sp, #0x28]
102aa9e18:	strb	wzr, [sp, #0x27]
102aa9e1c:	ldr	x26, [sp, #0x50]
102aa9e20:	ldr	x0, [x26]
102aa9e24:	blr	x0
102aa9e28:	ldp	x1, x2, [sp, #0x28]
102aa9e2c:	ldr	x0, [sp, #0x38]
102aa9e30:	ldur	x29, [sp, #-0x8]
102aa9e34:	ldr	x30, [sp], #0x60
102aa9e38:	ret
102aa9e3c:	adrp	x27, 38578 ; 0x10c15b000
102aa9e40:	ldr	x3, [x27, #0x940]
102aa9e44:	str	x3, [sp, #0x38]
102aa9e48:	stp	xzr, xzr, [sp, #0x28]
102aa9e4c:	ldr	x0, [sp, #0x38]
102aa9e50:	mov	x1, xzr
102aa9e54:	mov	x2, xzr
102aa9e58:	ldur	x29, [sp, #-0x8]
102aa9e5c:	ldr	x30, [sp], #0x60
102aa9e60:	ret
102aa9e64:	bl	0x10004cdc0
102aa9e68:	ldr	x0, [sp, #0x38]
102aa9e6c:	ldp	x1, x2, [sp, #0x28]
102aa9e70:	ldur	x29, [sp, #-0x8]
102aa9e74:	ldr	x30, [sp], #0x60
102aa9e78:	ret
102aa9e7c:	stp	x0, x1, [sp, #0x8]
102aa9e80:	stp	x2, x3, [sp, #0x18]
102aa9e84:	mov	x3, x30
102aa9e88:	bl	0x10008fe50
102aa9e8c:	ldp	x0, x1, [sp, #0x8]
102aa9e90:	ldp	x2, x3, [sp, #0x18]
102aa9e94:	b	0x102aa9d70
102aa9e98:	udf	#0x0
102aa9e9c:	udf	#0x0

# ====== 0x102aa9ea0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetCACertPool ======
102aa9ea0:	ldr	x16, [x28, #0x10]
102aa9ea4:	cmp	sp, x16
102aa9ea8:	b.ls	0x102aa9f70
102aa9eac:	str	x30, [sp, #-0x50]!
102aa9eb0:	stur	x29, [sp, #-0x8]
102aa9eb4:	sub	x29, sp, #0x8
102aa9eb8:	str	xzr, [sp, #0x40]
102aa9ebc:	strb	wzr, [sp, #0x27]
102aa9ec0:	str	xzr, [sp, #0x28]
102aa9ec4:	ldrsb	x27, [x0]
102aa9ec8:	add	x3, x0, #0x10
102aa9ecc:	adrp	x27, 38917 ; 0x10c2ae000
102aa9ed0:	ldrb	w4, [x27, #0x78e]
102aa9ed4:	tbz	w4, #0x0, 0x102aa9ee8
102aa9ed8:	orr	x4, xzr, #0x1
102aa9ee0:	add	x5, x5, x4
102aa9ee4:	b	0x102aa9efc
102aa9ee8:	orr	x4, xzr, #0x1
102aa9eec:	ldaxr	w5, [x3]
102aa9ef0:	add	x5, x5, x4
102aa9ef4:	stlxr	w27, w5, [x3]
102aa9ef8:	cbnz	x27, 0x102aa9eec
102aa9efc:	tbz	w5, #0x1f, 0x102aa9f18
102aa9f00:	str	x0, [sp, #0x58]
102aa9f04:	add	x0, x0, #0xc
102aa9f08:	mov	x1, xzr
102aa9f0c:	mov	x2, xzr
102aa9f10:	bl	0x10008b640
102aa9f14:	ldr	x0, [sp, #0x58]
102aa9f18:	adrp	x1, 6 ; 0x102aaf000
102aa9f1c:	add	x1, x1, #0xf70
102aa9f20:	stp	x1, x0, [sp, #0x30]
102aa9f24:	add	x1, sp, #0x30
102aa9f28:	str	x1, [sp, #0x40]
102aa9f2c:	orr	x1, xzr, #0x1
102aa9f30:	strb	w1, [sp, #0x27]
102aa9f34:	ldr	x0, [x0, #0x50]
102aa9f38:	str	x0, [sp, #0x28]
102aa9f3c:	strb	wzr, [sp, #0x27]
102aa9f40:	ldr	x26, [sp, #0x40]
102aa9f44:	ldr	x0, [x26]
102aa9f48:	blr	x0
102aa9f4c:	ldr	x0, [sp, #0x28]
102aa9f50:	ldur	x29, [sp, #-0x8]
102aa9f54:	ldr	x30, [sp], #0x50
102aa9f58:	ret
102aa9f5c:	bl	0x10004cdc0
102aa9f60:	ldr	x0, [sp, #0x28]
102aa9f64:	ldur	x29, [sp, #-0x8]
102aa9f68:	ldr	x30, [sp], #0x50
102aa9f6c:	ret
102aa9f70:	str	x0, [sp, #0x8]
102aa9f74:	mov	x3, x30
102aa9f78:	bl	0x10008fe50
102aa9f7c:	ldr	x0, [sp, #0x8]
102aa9f80:	b	0x102aa9ea0
102aa9f84:	udf	#0x0
102aa9f88:	udf	#0x0
102aa9f8c:	udf	#0x0

# ====== 0x102aa9f90  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetCACertPath ======
102aa9f90:	ldr	x16, [x28, #0x10]
102aa9f94:	cmp	sp, x16
102aa9f98:	b.ls	0x102aaa060
102aa9f9c:	str	x30, [sp, #-0x60]!
102aa9fa0:	stur	x29, [sp, #-0x8]
102aa9fa4:	sub	x29, sp, #0x8
102aa9fa8:	str	xzr, [sp, #0x50]
102aa9fac:	strb	wzr, [sp, #0x2f]
102aa9fb0:	stp	xzr, xzr, [sp, #0x30]
102aa9fb4:	ldrsb	x27, [x0]
102aa9fb8:	add	x3, x0, #0x10
102aa9fbc:	adrp	x27, 38917 ; 0x10c2ae000
102aa9fc0:	ldrb	w4, [x27, #0x78e]
102aa9fc4:	tbz	w4, #0x0, 0x102aa9fd8
102aa9fc8:	orr	x4, xzr, #0x1
102aa9fd0:	add	x5, x5, x4
102aa9fd4:	b	0x102aa9fec
102aa9fd8:	orr	x4, xzr, #0x1
102aa9fdc:	ldaxr	w5, [x3]
102aa9fe0:	add	x5, x5, x4
102aa9fe4:	stlxr	w27, w5, [x3]
102aa9fe8:	cbnz	x27, 0x102aa9fdc
102aa9fec:	tbz	w5, #0x1f, 0x102aaa008
102aa9ff0:	str	x0, [sp, #0x68]
102aa9ff4:	add	x0, x0, #0xc
102aa9ff8:	mov	x1, xzr
102aa9ffc:	mov	x2, xzr
102aaa000:	bl	0x10008b640
102aaa004:	ldr	x0, [sp, #0x68]
102aaa008:	adrp	x1, 5 ; 0x102aaf000
102aaa00c:	add	x1, x1, #0xff0
102aaa010:	stp	x1, x0, [sp, #0x40]
102aaa014:	add	x1, sp, #0x40
102aaa018:	str	x1, [sp, #0x50]
102aaa01c:	orr	x1, xzr, #0x1
102aaa020:	strb	w1, [sp, #0x2f]
102aaa024:	ldp	x0, x1, [x0, #0x40]
102aaa028:	stp	x0, x1, [sp, #0x30]
102aaa02c:	strb	wzr, [sp, #0x2f]
102aaa030:	ldr	x26, [sp, #0x50]
102aaa034:	ldr	x0, [x26]
102aaa038:	blr	x0
102aaa03c:	ldp	x0, x1, [sp, #0x30]
102aaa040:	ldur	x29, [sp, #-0x8]
102aaa044:	ldr	x30, [sp], #0x60
102aaa048:	ret
102aaa04c:	bl	0x10004cdc0
102aaa050:	ldp	x0, x1, [sp, #0x30]
102aaa054:	ldur	x29, [sp, #-0x8]
102aaa058:	ldr	x30, [sp], #0x60
102aaa05c:	ret
102aaa060:	str	x0, [sp, #0x8]
102aaa064:	mov	x3, x30
102aaa068:	bl	0x10008fe50
102aaa06c:	ldr	x0, [sp, #0x8]
102aaa070:	b	0x102aa9f90
102aaa074:	udf	#0x0
102aaa078:	udf	#0x0
102aaa07c:	udf	#0x0

# ====== 0x102aaa080  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetProxyURL ======
102aaa080:	ldr	x16, [x28, #0x10]
102aaa084:	cmp	sp, x16
102aaa088:	b.ls	0x102aaa150
102aaa08c:	str	x30, [sp, #-0x50]!
102aaa090:	stur	x29, [sp, #-0x8]
102aaa094:	sub	x29, sp, #0x8
102aaa098:	str	xzr, [sp, #0x40]
102aaa09c:	strb	wzr, [sp, #0x27]
102aaa0a0:	str	xzr, [sp, #0x28]
102aaa0a4:	ldrsb	x27, [x0]
102aaa0a8:	add	x3, x0, #0x10
102aaa0ac:	adrp	x27, 38916 ; 0x10c2ae000
102aaa0b0:	ldrb	w4, [x27, #0x78e]
102aaa0b4:	tbz	w4, #0x0, 0x102aaa0c8
102aaa0b8:	orr	x4, xzr, #0x1
102aaa0c0:	add	x5, x5, x4
102aaa0c4:	b	0x102aaa0dc
102aaa0c8:	orr	x4, xzr, #0x1
102aaa0cc:	ldaxr	w5, [x3]
102aaa0d0:	add	x5, x5, x4
102aaa0d4:	stlxr	w27, w5, [x3]
102aaa0d8:	cbnz	x27, 0x102aaa0cc
102aaa0dc:	tbz	w5, #0x1f, 0x102aaa0f8
102aaa0e0:	str	x0, [sp, #0x58]
102aaa0e4:	add	x0, x0, #0xc
102aaa0e8:	mov	x1, xzr
102aaa0ec:	mov	x2, xzr
102aaa0f0:	bl	0x10008b640
102aaa0f4:	ldr	x0, [sp, #0x58]
102aaa0f8:	adrp	x1, 6 ; 0x102ab0000
102aaa0fc:	add	x1, x1, #0x70
102aaa100:	stp	x1, x0, [sp, #0x30]
102aaa104:	add	x1, sp, #0x30
102aaa108:	str	x1, [sp, #0x40]
102aaa10c:	orr	x1, xzr, #0x1
102aaa110:	strb	w1, [sp, #0x27]
102aaa114:	ldr	x0, [x0, #0x68]
102aaa118:	str	x0, [sp, #0x28]
102aaa11c:	strb	wzr, [sp, #0x27]
102aaa120:	ldr	x26, [sp, #0x40]
102aaa124:	ldr	x0, [x26]
102aaa128:	blr	x0
102aaa12c:	ldr	x0, [sp, #0x28]
102aaa130:	ldur	x29, [sp, #-0x8]
102aaa134:	ldr	x30, [sp], #0x50
102aaa138:	ret
102aaa13c:	bl	0x10004cdc0
102aaa140:	ldr	x0, [sp, #0x28]
102aaa144:	ldur	x29, [sp, #-0x8]
102aaa148:	ldr	x30, [sp], #0x50
102aaa14c:	ret
102aaa150:	str	x0, [sp, #0x8]
102aaa154:	mov	x3, x30
102aaa158:	bl	0x10008fe50
102aaa15c:	ldr	x0, [sp, #0x8]
102aaa160:	b	0x102aaa080
102aaa164:	udf	#0x0
102aaa168:	udf	#0x0
102aaa16c:	udf	#0x0

# ====== 0x102aaa170  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetProxyURLString ======
102aaa170:	ldr	x16, [x28, #0x10]
102aaa174:	cmp	sp, x16
102aaa178:	b.ls	0x102aaa240
102aaa17c:	str	x30, [sp, #-0x60]!
102aaa180:	stur	x29, [sp, #-0x8]
102aaa184:	sub	x29, sp, #0x8
102aaa188:	str	xzr, [sp, #0x50]
102aaa18c:	strb	wzr, [sp, #0x2f]
102aaa190:	stp	xzr, xzr, [sp, #0x30]
102aaa194:	ldrsb	x27, [x0]
102aaa198:	add	x3, x0, #0x10
102aaa19c:	adrp	x27, 38916 ; 0x10c2ae000
102aaa1a0:	ldrb	w4, [x27, #0x78e]
102aaa1a4:	tbz	w4, #0x0, 0x102aaa1b8
102aaa1a8:	orr	x4, xzr, #0x1
102aaa1b0:	add	x5, x5, x4
102aaa1b4:	b	0x102aaa1cc
102aaa1b8:	orr	x4, xzr, #0x1
102aaa1bc:	ldaxr	w5, [x3]
102aaa1c0:	add	x5, x5, x4
102aaa1c4:	stlxr	w27, w5, [x3]
102aaa1c8:	cbnz	x27, 0x102aaa1bc
102aaa1cc:	tbz	w5, #0x1f, 0x102aaa1e8
102aaa1d0:	str	x0, [sp, #0x68]
102aaa1d4:	add	x0, x0, #0xc
102aaa1d8:	mov	x1, xzr
102aaa1dc:	mov	x2, xzr
102aaa1e0:	bl	0x10008b640
102aaa1e4:	ldr	x0, [sp, #0x68]
102aaa1e8:	adrp	x1, 6 ; 0x102ab0000
102aaa1ec:	add	x1, x1, #0xf0
102aaa1f0:	stp	x1, x0, [sp, #0x40]
102aaa1f4:	add	x1, sp, #0x40
102aaa1f8:	str	x1, [sp, #0x50]
102aaa1fc:	orr	x1, xzr, #0x1
102aaa200:	strb	w1, [sp, #0x2f]
102aaa204:	ldp	x0, x1, [x0, #0x58]
102aaa208:	stp	x0, x1, [sp, #0x30]
102aaa20c:	strb	wzr, [sp, #0x2f]
102aaa210:	ldr	x26, [sp, #0x50]
102aaa214:	ldr	x0, [x26]
102aaa218:	blr	x0
102aaa21c:	ldp	x0, x1, [sp, #0x30]
102aaa220:	ldur	x29, [sp, #-0x8]
102aaa224:	ldr	x30, [sp], #0x60
102aaa228:	ret
102aaa22c:	bl	0x10004cdc0
102aaa230:	ldp	x0, x1, [sp, #0x30]
102aaa234:	ldur	x29, [sp, #-0x8]
102aaa238:	ldr	x30, [sp], #0x60
102aaa23c:	ret
102aaa240:	str	x0, [sp, #0x8]
102aaa244:	mov	x3, x30
102aaa248:	bl	0x10008fe50
102aaa24c:	ldr	x0, [sp, #0x8]
102aaa250:	b	0x102aaa170
102aaa254:	udf	#0x0
102aaa258:	udf	#0x0
102aaa25c:	udf	#0x0

# ====== 0x102aaa260  google3/third_party/jetski/gateway/gateway.(*AuthProvider).SetHTTPClient ======
102aaa260:	ldr	x16, [x28, #0x10]
102aaa264:	cmp	sp, x16
102aaa268:	b.ls	0x102aaa300
102aaa26c:	str	x30, [sp, #-0x40]!
102aaa270:	stur	x29, [sp, #-0x8]
102aaa274:	sub	x29, sp, #0x8
102aaa278:	str	xzr, [sp, #0x30]
102aaa27c:	strb	wzr, [sp, #0x1f]
102aaa280:	cbz	x0, 0x102aaa2e4
102aaa284:	stp	x0, x1, [sp, #0x48]
102aaa288:	bl	0x10009c2b0
102aaa28c:	adrp	x1, 6 ; 0x102ab0000
102aaa290:	add	x1, x1, #0x170
102aaa294:	ldr	x2, [sp, #0x48]
102aaa298:	stp	x1, x2, [sp, #0x20]
102aaa29c:	add	x26, sp, #0x20
102aaa2a0:	str	x26, [sp, #0x30]
102aaa2a4:	adrp	x27, 38920 ; 0x10c2b2000
102aaa2a8:	ldr	w1, [x27, #0x360]
102aaa2ac:	cbnz	w1, 0x102aaa2b8
102aaa2b0:	ldr	x1, [sp, #0x50]
102aaa2b4:	b	0x102aaa2c8
102aaa2b8:	ldr	x0, [x2, #0x70]
102aaa2bc:	bl	0x100091de0
102aaa2c0:	ldr	x1, [sp, #0x50]
102aaa2c4:	stp	x1, x0, [x25]
102aaa2c8:	str	x1, [x2, #0x70]
102aaa2cc:	strb	wzr, [sp, #0x1f]
102aaa2d0:	ldr	x0, [sp, #0x20]
102aaa2d4:	blr	x0
102aaa2d8:	ldur	x29, [sp, #-0x8]
102aaa2dc:	ldr	x30, [sp], #0x40
102aaa2e0:	ret
102aaa2e4:	ldur	x29, [sp, #-0x8]
102aaa2e8:	ldr	x30, [sp], #0x40
102aaa2ec:	ret
102aaa2f0:	bl	0x10004cdc0
102aaa2f4:	ldur	x29, [sp, #-0x8]
102aaa2f8:	ldr	x30, [sp], #0x40
102aaa2fc:	ret
102aaa300:	stp	x0, x1, [sp, #0x8]
102aaa304:	mov	x3, x30
102aaa308:	bl	0x10008fe50
102aaa30c:	ldp	x0, x1, [sp, #0x8]
102aaa310:	b	0x102aaa260
102aaa314:	udf	#0x0
102aaa318:	udf	#0x0
102aaa31c:	udf	#0x0

# ====== 0x102aaa320  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetUserAgentName ======
102aaa320:	nop
102aaa324:	adrp	x27, 38844 ; 0x10c266000
102aaa328:	add	x27, x27, #0xc80
102aaa32c:	ldp	x2, x3, [x27]
102aaa330:	nop
102aaa334:	cmp	x3, #0x0
102aaa338:	mov	x4, #0xb
102aaa33c:	csel	x1, x3, x4, ne
102aaa340:	adrp	x3, 2222 ; 0x103358000
102aaa344:	add	x3, x3, #0xe4d
102aaa348:	csel	x0, x2, x3, ne
102aaa34c:	ret

# ====== 0x102aaa350  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetAuthMethod ======
102aaa350:	adrp	x0, 2128 ; 0x1032fa000
102aaa354:	add	x0, x0, #0xa99
102aaa358:	orr	x1, xzr, #0x7
102aaa35c:	ret

# ====== 0x102aaa360  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetWIFProvider ======
102aaa360:	mov	x0, xzr
102aaa364:	mov	x1, xzr
102aaa368:	ret
102aaa36c:	udf	#0x0

# ====== 0x102aaa370  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetUserTier ======
102aaa370:	mov	x0, xzr
102aaa374:	mov	x1, xzr
102aaa378:	mov	x2, xzr
102aaa37c:	mov	x3, xzr
102aaa380:	ret
102aaa384:	udf	#0x0
102aaa388:	udf	#0x0
102aaa38c:	udf	#0x0

# ====== 0x102aaa390  google3/third_party/jetski/gateway/gateway.(*AuthProvider).SetUserTier ======
102aaa390:	ret
102aaa394:	udf	#0x0
102aaa398:	udf	#0x0
102aaa39c:	udf	#0x0

# ====== 0x102aaa3a0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetEndpointURL ======
102aaa3a0:	ldr	x16, [x28, #0x10]
102aaa3a4:	cmp	sp, x16
102aaa3a8:	b.ls	0x102aaa48c
102aaa3ac:	str	x30, [sp, #-0x60]!
102aaa3b0:	stur	x29, [sp, #-0x8]
102aaa3b4:	sub	x29, sp, #0x8
102aaa3b8:	str	xzr, [sp, #0x50]
102aaa3bc:	strb	wzr, [sp, #0x2f]
102aaa3c0:	stp	xzr, xzr, [sp, #0x30]
102aaa3c4:	cbz	x0, 0x102aaa460
102aaa3c8:	nop
102aaa3cc:	add	x3, x0, #0x10
102aaa3d0:	adrp	x27, 38916 ; 0x10c2ae000
102aaa3d4:	ldrb	w4, [x27, #0x78e]
102aaa3d8:	tbz	w4, #0x0, 0x102aaa3ec
102aaa3dc:	orr	x4, xzr, #0x1
102aaa3e4:	add	x5, x5, x4
102aaa3e8:	b	0x102aaa400
102aaa3ec:	orr	x4, xzr, #0x1
102aaa3f0:	ldaxr	w5, [x3]
102aaa3f4:	add	x5, x5, x4
102aaa3f8:	stlxr	w27, w5, [x3]
102aaa3fc:	cbnz	x27, 0x102aaa3f0
102aaa400:	tbz	w5, #0x1f, 0x102aaa41c
102aaa404:	str	x0, [sp, #0x68]
102aaa408:	add	x0, x0, #0xc
102aaa40c:	mov	x1, xzr
102aaa410:	mov	x2, xzr
102aaa414:	bl	0x10008b640
102aaa418:	ldr	x0, [sp, #0x68]
102aaa41c:	adrp	x1, 6 ; 0x102ab0000
102aaa420:	add	x1, x1, #0x1b0
102aaa424:	stp	x1, x0, [sp, #0x40]
102aaa428:	add	x1, sp, #0x40
102aaa42c:	str	x1, [sp, #0x50]
102aaa430:	orr	x1, xzr, #0x1
102aaa434:	strb	w1, [sp, #0x2f]
102aaa438:	ldp	x0, x1, [x0, #0x18]
102aaa43c:	stp	x0, x1, [sp, #0x30]
102aaa440:	strb	wzr, [sp, #0x2f]
102aaa444:	ldr	x26, [sp, #0x50]
102aaa448:	ldr	x0, [x26]
102aaa44c:	blr	x0
102aaa450:	ldp	x0, x1, [sp, #0x30]
102aaa454:	ldur	x29, [sp, #-0x8]
102aaa458:	ldr	x30, [sp], #0x60
102aaa45c:	ret
102aaa460:	stp	xzr, xzr, [sp, #0x30]
102aaa464:	mov	x0, xzr
102aaa468:	mov	x1, xzr
102aaa46c:	ldur	x29, [sp, #-0x8]
102aaa470:	ldr	x30, [sp], #0x60
102aaa474:	ret
102aaa478:	bl	0x10004cdc0
102aaa47c:	ldp	x0, x1, [sp, #0x30]
102aaa480:	ldur	x29, [sp, #-0x8]
102aaa484:	ldr	x30, [sp], #0x60
102aaa488:	ret
102aaa48c:	stp	x0, x1, [sp, #0x8]
102aaa490:	str	x2, [sp, #0x18]
102aaa494:	mov	x3, x30
102aaa498:	bl	0x10008fe50
102aaa49c:	ldp	x0, x1, [sp, #0x8]
102aaa4a0:	ldr	x2, [sp, #0x18]
102aaa4a4:	b	0x102aaa3a0
102aaa4a8:	udf	#0x0
102aaa4ac:	udf	#0x0

# ====== 0x102aaa4b0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).SetEndpointURL ======
102aaa4b0:	ldr	x16, [x28, #0x10]
102aaa4b4:	sub	x17, sp, #0x10
102aaa4b8:	cmp	x17, x16
102aaa4bc:	b.ls	0x102aaa69c
102aaa4c0:	str	x30, [sp, #-0x90]!
102aaa4c4:	stur	x29, [sp, #-0x8]
102aaa4c8:	sub	x29, sp, #0x8
102aaa4cc:	str	x1, [sp, #0xa0]
102aaa4d0:	cbz	x0, 0x102aaa690
102aaa4d4:	str	x0, [sp, #0x98]
102aaa4d8:	stp	x1, x2, [sp, #0xa0]
102aaa4dc:	mov	x0, x1
102aaa4e0:	mov	x1, x2
102aaa4e4:	bl	0x101680bb0
102aaa4e8:	nop
102aaa4ec:	ldr	x2, [sp, #0x98]
102aaa4f0:	add	x3, x2, #0x10
102aaa4f4:	adrp	x27, 38916 ; 0x10c2ae000
102aaa4f8:	ldrb	w4, [x27, #0x78e]
102aaa4fc:	tbz	w4, #0x0, 0x102aaa510
102aaa500:	orr	x4, xzr, #0x1
102aaa508:	add	x5, x5, x4
102aaa50c:	b	0x102aaa524
102aaa510:	orr	x4, xzr, #0x1
102aaa514:	ldaxr	w5, [x3]
102aaa518:	add	x5, x5, x4
102aaa51c:	stlxr	w27, w5, [x3]
102aaa520:	cbnz	x27, 0x102aaa514
102aaa524:	str	x1, [sp, #0x58]
102aaa528:	str	x0, [sp, #0x68]
102aaa52c:	tbz	w5, #0x1f, 0x102aaa554
102aaa530:	str	x3, [sp, #0x80]
102aaa534:	add	x0, x2, #0xc
102aaa538:	mov	x1, xzr
102aaa53c:	mov	x2, xzr
102aaa540:	bl	0x10008b640
102aaa544:	ldr	x0, [sp, #0x68]
102aaa548:	ldr	x1, [sp, #0x58]
102aaa54c:	ldr	x2, [sp, #0x98]
102aaa550:	ldr	x3, [sp, #0x80]
102aaa554:	ldp	x4, x5, [x2, #0x18]
102aaa558:	nop
102aaa55c:	adrp	x27, 38916 ; 0x10c2ae000
102aaa560:	ldrb	w6, [x27, #0x78e]
102aaa564:	tbz	w6, #0x0, 0x102aaa578
102aaa568:	mov	x6, #-0x1
102aaa570:	add	x7, x7, x6
102aaa574:	b	0x102aaa58c
102aaa578:	mov	x6, #-0x1
102aaa57c:	ldaxr	w7, [x3]
102aaa580:	add	x7, x7, x6
102aaa584:	stlxr	w27, w7, [x3]
102aaa588:	cbnz	x27, 0x102aaa57c
102aaa58c:	str	x4, [sp, #0x70]
102aaa590:	str	x5, [sp, #0x60]
102aaa594:	tbz	w7, #0x1f, 0x102aaa5b4
102aaa598:	mov	x0, x2
102aaa59c:	mov	x1, x7
102aaa5a0:	bl	0x10009c200
102aaa5a4:	ldr	x0, [sp, #0x68]
102aaa5a8:	ldr	x1, [sp, #0x58]
102aaa5ac:	ldr	x4, [sp, #0x70]
102aaa5b0:	ldr	x5, [sp, #0x60]
102aaa5b4:	cmp	x1, x5
102aaa5b8:	b.ne	0x102aaa5cc
102aaa5bc:	mov	x2, x1
102aaa5c0:	mov	x1, x4
102aaa5c4:	bl	0x10000c320
102aaa5c8:	tbnz	w0, #0x0, 0x102aaa684
102aaa5cc:	orr	x0, xzr, #0x20
102aaa5d0:	adrp	x1, 21761 ; 0x107fab000
102aaa5d4:	add	x1, x1, #0xb88
102aaa5d8:	orr	x2, xzr, #0x1
102aaa5dc:	bl	0x100022410
102aaa5e0:	str	x0, [sp, #0x78]
102aaa5e4:	ldr	x0, [sp, #0x70]
102aaa5e8:	ldr	x1, [sp, #0x60]
102aaa5ec:	bl	0x100086fc0
102aaa5f0:	adrp	x3, 22866 ; 0x1083fc000
102aaa5f4:	add	x3, x3, #0xdc8
102aaa5f8:	ldr	x4, [sp, #0x78]
102aaa5fc:	str	x3, [x4]
102aaa600:	adrp	x27, 38920 ; 0x10c2b2000
102aaa604:	ldr	w3, [x27, #0x360]
102aaa608:	cbz	w3, 0x102aaa618
102aaa60c:	ldr	x2, [x4, #0x8]
102aaa610:	bl	0x100091de0
102aaa614:	stp	x0, x2, [x25]
102aaa618:	str	x0, [x4, #0x8]
102aaa61c:	ldp	x0, x1, [sp, #0xa0]
102aaa620:	bl	0x100086fc0
102aaa624:	adrp	x2, 22866 ; 0x1083fc000
102aaa628:	add	x2, x2, #0xdc8
102aaa62c:	ldr	x8, [sp, #0x78]
102aaa630:	str	x2, [x8, #0x10]
102aaa634:	adrp	x27, 38920 ; 0x10c2b2000
102aaa638:	ldr	w2, [x27, #0x360]
102aaa63c:	cbz	w2, 0x102aaa64c
102aaa640:	ldr	x11, [x8, #0x18]
102aaa644:	bl	0x100091de0
102aaa648:	stp	x0, x11, [x25]
102aaa64c:	str	x0, [x8, #0x18]
102aaa650:	nop
102aaa654:	mov	x0, xzr
102aaa658:	mov	x1, xzr
102aaa65c:	orr	x2, xzr, #0x2
102aaa660:	orr	x3, xzr, #0x1
102aaa664:	mov	x4, xzr
102aaa668:	mov	x5, xzr
102aaa66c:	adrp	x6, 2779 ; 0x103585000
102aaa670:	add	x6, x6, #0x137
102aaa674:	mov	x7, #0x71
102aaa678:	mov	x9, x2
102aaa67c:	mov	x10, x2
102aaa680:	bl	0x10025ade0
102aaa684:	ldur	x29, [sp, #-0x8]
102aaa688:	ldr	x30, [sp], #0x90
102aaa68c:	ret
102aaa690:	ldur	x29, [sp, #-0x8]
102aaa694:	ldr	x30, [sp], #0x90
102aaa698:	ret
102aaa69c:	stp	x0, x1, [sp, #0x8]
102aaa6a0:	str	x2, [sp, #0x18]
102aaa6a4:	mov	x3, x30
102aaa6a8:	bl	0x10008fe50
102aaa6ac:	ldp	x0, x1, [sp, #0x8]
102aaa6b0:	ldr	x2, [sp, #0x18]
102aaa6b4:	b	0x102aaa4b0
102aaa6b8:	udf	#0x0
102aaa6bc:	udf	#0x0

# ====== 0x102aaa6c0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetWireProtocol ======
102aaa6c0:	ldr	x16, [x28, #0x10]
102aaa6c4:	cmp	sp, x16
102aaa6c8:	b.ls	0x102aaa790
102aaa6cc:	str	x30, [sp, #-0x60]!
102aaa6d0:	stur	x29, [sp, #-0x8]
102aaa6d4:	sub	x29, sp, #0x8
102aaa6d8:	str	xzr, [sp, #0x50]
102aaa6dc:	strb	wzr, [sp, #0x2f]
102aaa6e0:	stp	xzr, xzr, [sp, #0x30]
102aaa6e4:	ldrsb	x27, [x0]
102aaa6e8:	add	x3, x0, #0x10
102aaa6ec:	adrp	x27, 38916 ; 0x10c2ae000
102aaa6f0:	ldrb	w4, [x27, #0x78e]
102aaa6f4:	tbz	w4, #0x0, 0x102aaa708
102aaa6f8:	orr	x4, xzr, #0x1
102aaa700:	add	x5, x5, x4
102aaa704:	b	0x102aaa71c
102aaa708:	orr	x4, xzr, #0x1
102aaa70c:	ldaxr	w5, [x3]
102aaa710:	add	x5, x5, x4
102aaa714:	stlxr	w27, w5, [x3]
102aaa718:	cbnz	x27, 0x102aaa70c
102aaa71c:	tbz	w5, #0x1f, 0x102aaa738
102aaa720:	str	x0, [sp, #0x68]
102aaa724:	add	x0, x0, #0xc
102aaa728:	mov	x1, xzr
102aaa72c:	mov	x2, xzr
102aaa730:	bl	0x10008b640
102aaa734:	ldr	x0, [sp, #0x68]
102aaa738:	adrp	x1, 6 ; 0x102ab0000
102aaa73c:	add	x1, x1, #0x230
102aaa740:	stp	x1, x0, [sp, #0x40]
102aaa744:	add	x1, sp, #0x40
102aaa748:	str	x1, [sp, #0x50]
102aaa74c:	orr	x1, xzr, #0x1
102aaa750:	strb	w1, [sp, #0x2f]
102aaa754:	ldp	x0, x1, [x0, #0x28]
102aaa758:	stp	x0, x1, [sp, #0x30]
102aaa75c:	strb	wzr, [sp, #0x2f]
102aaa760:	ldr	x26, [sp, #0x50]
102aaa764:	ldr	x0, [x26]
102aaa768:	blr	x0
102aaa76c:	ldp	x0, x1, [sp, #0x30]
102aaa770:	ldur	x29, [sp, #-0x8]
102aaa774:	ldr	x30, [sp], #0x60
102aaa778:	ret
102aaa77c:	bl	0x10004cdc0
102aaa780:	ldp	x0, x1, [sp, #0x30]
102aaa784:	ldur	x29, [sp, #-0x8]
102aaa788:	ldr	x30, [sp], #0x60
102aaa78c:	ret
102aaa790:	str	x0, [sp, #0x8]
102aaa794:	mov	x3, x30
102aaa798:	bl	0x10008fe50
102aaa79c:	ldr	x0, [sp, #0x8]
102aaa7a0:	b	0x102aaa6c0
102aaa7a4:	udf	#0x0
102aaa7a8:	udf	#0x0
102aaa7ac:	udf	#0x0

# ====== 0x102aaa7b0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).SetWireProtocol ======
102aaa7b0:	ldr	x16, [x28, #0x10]
102aaa7b4:	cmp	sp, x16
102aaa7b8:	b.ls	0x102aaa854
102aaa7bc:	str	x30, [sp, #-0x40]!
102aaa7c0:	stur	x29, [sp, #-0x8]
102aaa7c4:	sub	x29, sp, #0x8
102aaa7c8:	str	xzr, [sp, #0x30]
102aaa7cc:	stp	x0, x1, [sp, #0x48]
102aaa7d0:	str	x2, [sp, #0x58]
102aaa7d4:	strb	wzr, [sp, #0x1f]
102aaa7d8:	ldrsb	x27, [x0]
102aaa7dc:	bl	0x10009c2b0
102aaa7e0:	adrp	x1, 6 ; 0x102ab0000
102aaa7e4:	add	x1, x1, #0x2b0
102aaa7e8:	ldr	x2, [sp, #0x48]
102aaa7ec:	stp	x1, x2, [sp, #0x20]
102aaa7f0:	add	x1, sp, #0x20
102aaa7f4:	str	x1, [sp, #0x30]
102aaa7f8:	ldr	x1, [sp, #0x58]
102aaa7fc:	str	x1, [x2, #0x30]
102aaa800:	adrp	x27, 38920 ; 0x10c2b2000
102aaa804:	ldr	w1, [x27, #0x360]
102aaa808:	cbnz	w1, 0x102aaa814
102aaa80c:	ldr	x1, [sp, #0x50]
102aaa810:	b	0x102aaa824
102aaa814:	ldr	x0, [x2, #0x28]
102aaa818:	bl	0x100091de0
102aaa81c:	ldr	x1, [sp, #0x50]
102aaa820:	stp	x1, x0, [x25]
102aaa824:	str	x1, [x2, #0x28]
102aaa828:	strb	wzr, [sp, #0x1f]
102aaa82c:	ldr	x26, [sp, #0x30]
102aaa830:	ldr	x0, [x26]
102aaa834:	blr	x0
102aaa838:	ldur	x29, [sp, #-0x8]
102aaa83c:	ldr	x30, [sp], #0x40
102aaa840:	ret
102aaa844:	bl	0x10004cdc0
102aaa848:	ldur	x29, [sp, #-0x8]
102aaa84c:	ldr	x30, [sp], #0x40
102aaa850:	ret
102aaa854:	stp	x0, x1, [sp, #0x8]
102aaa858:	str	x2, [sp, #0x18]
102aaa85c:	mov	x3, x30
102aaa860:	bl	0x10008fe50
102aaa864:	ldp	x0, x1, [sp, #0x8]
102aaa868:	ldr	x2, [sp, #0x18]
102aaa86c:	b	0x102aaa7b0

# ====== 0x102aaa870  google3/third_party/jetski/gateway/gateway.(*AuthProvider).IsEval ======
102aaa870:	mov	x0, xzr
102aaa874:	ret
102aaa878:	udf	#0x0
102aaa87c:	udf	#0x0

# ====== 0x102aaa880  google3/third_party/jetski/gateway/gateway.(*AuthProvider).ShouldUseCAICProjectAsOverride ======
102aaa880:	orr	x0, xzr, #0x1
102aaa884:	ret
102aaa888:	udf	#0x0
102aaa88c:	udf	#0x0

# ====== 0x102aaa890  google3/third_party/jetski/gateway/gateway.(*AuthProvider).SetHTTPHeaders ======
102aaa890:	ldr	x16, [x28, #0x10]
102aaa894:	sub	x17, sp, #0x90
102aaa898:	cmp	x17, x16
102aaa89c:	b.ls	0x102aaab98
102aaa8a0:	sub	x20, sp, #0x110
102aaa8a4:	stp	x29, x30, [x20, #-0x8]
102aaa8a8:	mov	sp, x20
102aaa8ac:	sub	x29, sp, #0x8
102aaa8b0:	str	xzr, [sp, #0x100]
102aaa8b4:	strb	wzr, [sp, #0x47]
102aaa8b8:	cbz	x0, 0x102aaaa94
102aaa8bc:	cbz	x1, 0x102aaaa94
102aaa8c0:	nop
102aaa8c4:	add	x3, x0, #0x10
102aaa8c8:	adrp	x27, 38916 ; 0x10c2ae000
102aaa8cc:	ldrb	w4, [x27, #0x78e]
102aaa8d0:	tbz	w4, #0x0, 0x102aaa8e4
102aaa8d4:	orr	x4, xzr, #0x1
102aaa8dc:	add	x5, x5, x4
102aaa8e0:	b	0x102aaa8f8
102aaa8e4:	orr	x4, xzr, #0x1
102aaa8e8:	ldaxr	w5, [x3]
102aaa8ec:	add	x5, x5, x4
102aaa8f0:	stlxr	w27, w5, [x3]
102aaa8f4:	cbnz	x27, 0x102aaa8e8
102aaa8f8:	stp	x0, x1, [sp, #0x118]
102aaa8fc:	tbz	w5, #0x1f, 0x102aaa918
102aaa900:	add	x0, x0, #0xc
102aaa904:	mov	x1, xzr
102aaa908:	mov	x2, xzr
102aaa90c:	bl	0x10008b640
102aaa910:	ldr	x0, [sp, #0x118]
102aaa914:	ldr	x1, [sp, #0x120]
102aaa918:	adrp	x3, 6 ; 0x102ab0000
102aaa91c:	add	x3, x3, #0x2f0
102aaa920:	stp	x3, x0, [sp, #0x90]
102aaa924:	add	x3, sp, #0x90
102aaa928:	str	x3, [sp, #0x100]
102aaa92c:	orr	x3, xzr, #0x1
102aaa930:	strb	w3, [sp, #0x47]
102aaa934:	ldr	x0, [x1, #0x38]
102aaa938:	adrp	x1, 2197 ; 0x10333f000
102aaa93c:	add	x1, x1, #0xcb4
102aaa940:	mov	x2, #0xa
102aaa944:	bl	0x100336660
102aaa948:	cbnz	x1, 0x102aaaa60
102aaa94c:	ldr	x7, [sp, #0x120]
102aaa950:	ldp	x0, x1, [x7, #0xf8]
102aaa954:	cbnz	x0, 0x102aaa968
102aaa958:	adrp	x0, 25843 ; 0x108f9d000
102aaa95c:	add	x0, x0, #0x628
102aaa960:	adrp	x1, 38916 ; 0x10c2ae000
102aaa964:	add	x1, x1, #0x780
102aaa968:	adrp	x27, 38844 ; 0x10c266000
102aaa96c:	add	x27, x27, #0xc80
102aaa970:	ldp	x7, x8, [x27]
102aaa974:	nop
102aaa978:	cmp	x8, #0x0
102aaa97c:	mov	x9, #0xb
102aaa980:	csel	x3, x8, x9, ne
102aaa984:	adrp	x8, 2222 ; 0x103358000
102aaa988:	add	x8, x8, #0xe4d
102aaa98c:	csel	x2, x7, x8, ne
102aaa990:	adrp	x4, 2128 ; 0x1032fa000
102aaa994:	add	x4, x4, #0xa99
102aaa998:	orr	x5, xzr, #0x7
102aaa99c:	mov	x6, xzr
102aaa9a0:	bl	0x1021ec050
102aaa9a4:	str	x1, [sp, #0x48]
102aaa9a8:	str	x0, [sp, #0x60]
102aaa9ac:	ldr	x7, [sp, #0x120]
102aaa9b0:	ldr	x7, [x7, #0x38]
102aaa9b4:	str	x7, [sp, #0x78]
102aaa9b8:	nop
102aaa9bc:	adrp	x0, 2197 ; 0x10333f000
102aaa9c0:	add	x0, x0, #0xcb4
102aaa9c4:	mov	x1, #0xa
102aaa9c8:	bl	0x1003384a0
102aaa9cc:	str	x0, [sp, #0x88]
102aaa9d0:	str	x1, [sp, #0x58]
102aaa9d4:	orr	x0, xzr, #0x10
102aaa9d8:	adrp	x1, 21760 ; 0x107faa000
102aaa9dc:	add	x1, x1, #0x670
102aaa9e0:	orr	x2, xzr, #0x1
102aaa9e4:	bl	0x100021d10
102aaa9e8:	ldr	x7, [sp, #0x48]
102aaa9ec:	str	x7, [x0, #0x8]
102aaa9f0:	adrp	x27, 38920 ; 0x10c2b2000
102aaa9f4:	ldr	w7, [x27, #0x360]
102aaa9f8:	cbnz	w7, 0x102aaaa04
102aaa9fc:	ldr	x4, [sp, #0x60]
102aaaa00:	b	0x102aaaa10
102aaaa04:	bl	0x100091dd0
102aaaa08:	ldr	x4, [sp, #0x60]
102aaaa0c:	str	x4, [x25]
102aaaa10:	str	x0, [sp, #0x80]
102aaaa14:	str	x4, [x0]
102aaaa18:	adrp	x0, 24849 ; 0x108bbb000
102aaaa1c:	add	x0, x0, #0x598
102aaaa20:	ldr	x1, [sp, #0x78]
102aaaa24:	ldr	x2, [sp, #0x88]
102aaaa28:	ldr	x3, [sp, #0x58]
102aaaa2c:	bl	0x10000ad40
102aaaa30:	orr	x4, xzr, #0x1
102aaaa34:	stp	x4, x4, [x0, #0x8]
102aaaa38:	adrp	x27, 38920 ; 0x10c2b2000
102aaaa3c:	ldr	w4, [x27, #0x360]
102aaaa40:	cbnz	w4, 0x102aaaa4c
102aaaa44:	ldr	x4, [sp, #0x80]
102aaaa48:	b	0x102aaaa5c
102aaaa4c:	ldr	x3, [x0]
102aaaa50:	bl	0x100091de0
102aaaa54:	ldr	x4, [sp, #0x80]
102aaaa58:	stp	x4, x3, [x25]
102aaaa5c:	str	x4, [x0]
102aaaa60:	ldr	x3, [sp, #0x118]
102aaaa64:	ldr	x1, [x3, #0x38]
102aaaa68:	add	x2, sp, #0xa0
102aaaa6c:	stp	xzr, xzr, [x2]
102aaaa70:	stp	xzr, xzr, [x2, #0x10]
102aaaa74:	stp	xzr, xzr, [x2, #0x20]
102aaaa78:	stp	xzr, xzr, [x2, #0x30]
102aaaa7c:	stp	xzr, xzr, [x2, #0x40]
102aaaa80:	stp	xzr, xzr, [x2, #0x50]
102aaaa84:	adrp	x0, 22204 ; 0x108166000
102aaaa88:	add	x0, x0, #0xad0
102aaaa8c:	bl	0x100025010
102aaaa90:	b	0x102aaaaac
102aaaa94:	ldp	x29, x30, [sp, #-0x8]
102aaaa98:	add	sp, sp, #0x110
102aaaa9c:	ret
102aaaaa0:	str	x2, [x0]
102aaaaa4:	add	x0, sp, #0xa0
102aaaaa8:	bl	0x100025080
102aaaaac:	ldp	x2, x3, [sp, #0xa0]
102aaaab0:	cbz	x2, 0x102aaab6c
102aaaab4:	ldp	x3, x4, [x3]
102aaaab8:	str	x4, [sp, #0x50]
102aaaabc:	str	x3, [sp, #0x68]
102aaaac0:	ldp	x0, x1, [x2]
102aaaac4:	ldr	x2, [sp, #0x120]
102aaaac8:	ldr	x2, [x2, #0x38]
102aaaacc:	str	x2, [sp, #0x70]
102aaaad0:	nop
102aaaad4:	bl	0x1003384a0
102aaaad8:	str	x0, [sp, #0x88]
102aaaadc:	str	x1, [sp, #0x58]
102aaaae0:	orr	x0, xzr, #0x10
102aaaae4:	adrp	x1, 21760 ; 0x107faa000
102aaaae8:	add	x1, x1, #0x670
102aaaaec:	orr	x2, xzr, #0x1
102aaaaf0:	bl	0x100021d10
102aaaaf4:	ldr	x2, [sp, #0x50]
102aaaaf8:	str	x2, [x0, #0x8]
102aaaafc:	adrp	x27, 38920 ; 0x10c2b2000
102aaab00:	ldr	w2, [x27, #0x360]
102aaab04:	cbnz	w2, 0x102aaab10
102aaab08:	ldr	x4, [sp, #0x68]
102aaab0c:	b	0x102aaab1c
102aaab10:	bl	0x100091dd0
102aaab14:	ldr	x4, [sp, #0x68]
102aaab18:	str	x4, [x25]
102aaab1c:	str	x0, [sp, #0x80]
102aaab20:	str	x4, [x0]
102aaab24:	adrp	x0, 24849 ; 0x108bbb000
102aaab28:	add	x0, x0, #0x598
102aaab2c:	ldr	x1, [sp, #0x70]
102aaab30:	ldr	x2, [sp, #0x88]
102aaab34:	ldr	x3, [sp, #0x58]
102aaab38:	bl	0x10000ad40
102aaab3c:	orr	x4, xzr, #0x1
102aaab40:	stp	x4, x4, [x0, #0x8]
102aaab44:	adrp	x27, 38920 ; 0x10c2b2000
102aaab48:	ldr	w4, [x27, #0x360]
102aaab4c:	cbnz	w4, 0x102aaab58
102aaab50:	ldr	x2, [sp, #0x80]
102aaab54:	b	0x102aaaaa0
102aaab58:	ldr	x1, [x0]
102aaab5c:	bl	0x100091de0
102aaab60:	ldr	x2, [sp, #0x80]
102aaab64:	stp	x2, x1, [x25]
102aaab68:	b	0x102aaaaa0
102aaab6c:	strb	wzr, [sp, #0x47]
102aaab70:	ldr	x26, [sp, #0x100]
102aaab74:	ldr	x0, [x26]
102aaab78:	blr	x0
102aaab7c:	ldp	x29, x30, [sp, #-0x8]
102aaab80:	add	sp, sp, #0x110
102aaab84:	ret
102aaab88:	bl	0x10004cdc0
102aaab8c:	ldp	x29, x30, [sp, #-0x8]
102aaab90:	add	sp, sp, #0x110
102aaab94:	ret
102aaab98:	stp	x0, x1, [sp, #0x8]
102aaab9c:	mov	x3, x30
102aaaba0:	bl	0x10008fe50
102aaaba4:	ldp	x0, x1, [sp, #0x8]
102aaaba8:	b	0x102aaa890
102aaabac:	udf	#0x0

# ====== 0x102aaabb0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetEntitlement ======
102aaabb0:	mov	x0, xzr
102aaabb4:	mov	x1, xzr
102aaabb8:	mov	x2, xzr
102aaabbc:	ret

# ====== 0x102aaabc0  google3/third_party/jetski/gateway/gateway.LoadCACertPool ======
102aaabc0:	ldr	x16, [x28, #0x10]
102aaabc4:	sub	x17, sp, #0x40
102aaabc8:	cmp	x17, x16
102aaabcc:	b.ls	0x102aaae0c
102aaabd0:	str	x30, [sp, #-0xc0]!
102aaabd4:	stur	x29, [sp, #-0x8]
102aaabd8:	sub	x29, sp, #0x8
102aaabdc:	str	x0, [sp, #0xc8]
102aaabe0:	bl	0x100132910
102aaabe4:	cbnz	x1, 0x102aaabfc
102aaabe8:	adrp	x0, 2454 ; 0x103440000
102aaabec:	add	x0, x0, #0x998
102aaabf0:	mov	x1, #0x17
102aaabf4:	bl	0x1001003c0
102aaabf8:	bl	0x100132910
102aaabfc:	cbnz	x1, 0x102aaac14
102aaac00:	adrp	x0, 2272 ; 0x10338a000
102aaac04:	add	x0, x0, #0x3a0
102aaac08:	mov	x1, #0xd
102aaac0c:	bl	0x1001003c0
102aaac10:	bl	0x100132910
102aaac14:	cbz	x1, 0x102aaadf4
102aaac18:	str	x0, [sp, #0x58]
102aaac1c:	str	x1, [sp, #0x38]
102aaac20:	bl	0x100103410
102aaac24:	cbz	x3, 0x102aaacdc
102aaac28:	str	x3, [sp, #0x50]
102aaac2c:	str	x4, [sp, #0x70]
102aaac30:	add	x2, sp, #0x98
102aaac34:	stp	xzr, xzr, [x2]
102aaac38:	stp	xzr, xzr, [x2, #0x10]
102aaac3c:	ldr	x0, [sp, #0x58]
102aaac40:	ldr	x1, [sp, #0x38]
102aaac44:	bl	0x100086fc0
102aaac48:	adrp	x2, 22866 ; 0x1083fc000
102aaac4c:	add	x2, x2, #0xdc8
102aaac50:	stp	x2, x0, [sp, #0x98]
102aaac54:	ldr	x0, [sp, #0x50]
102aaac58:	cbz	x0, 0x102aaac64
102aaac5c:	ldr	x3, [x0, #0x8]
102aaac60:	b	0x102aaac68
102aaac64:	mov	x3, x0
102aaac68:	ldr	x5, [sp, #0x70]
102aaac6c:	stp	x3, x5, [sp, #0xa8]
102aaac70:	adrp	x0, 2620 ; 0x1034e6000
102aaac74:	add	x0, x0, #0xd08
102aaac78:	mov	x1, #0x29
102aaac7c:	add	x2, sp, #0x98
102aaac80:	orr	x3, xzr, #0x2
102aaac84:	mov	x4, x3
102aaac88:	bl	0x10010f4d0
102aaac8c:	cbnz	x0, 0x102aaacc4
102aaac90:	nop
102aaac94:	orr	x0, xzr, #0x10
102aaac98:	adrp	x1, 23422 ; 0x108628000
102aaac9c:	add	x1, x1, #0xa78
102aaaca0:	orr	x2, xzr, #0x1
102aaaca4:	bl	0x100021d10
102aaaca8:	adrp	x3, 2620 ; 0x1034e6000
102aaacac:	add	x3, x3, #0xd08
102aaacb0:	mov	x4, #0x29
102aaacb4:	stp	x3, x4, [x0]
102aaacb8:	mov	x1, x0
102aaacbc:	adrp	x0, 25740 ; 0x108f36000
102aaacc0:	add	x0, x0, #0xfe8
102aaacc4:	mov	x2, x1
102aaacc8:	mov	x1, x0
102aaaccc:	mov	x0, xzr
102aaacd0:	ldur	x29, [sp, #-0x8]
102aaacd4:	ldr	x30, [sp], #0xc0
102aaacd8:	ret
102aaacdc:	stp	x1, x2, [sp, #0x40]
102aaace0:	str	x0, [sp, #0x68]
102aaace4:	bl	0x1002bd390
102aaace8:	cbnz	x1, 0x102aaacf0
102aaacec:	cbnz	x0, 0x102aaad40
102aaacf0:	nop
102aaacf4:	bl	0x1000876c0
102aaacf8:	str	x0, [sp, #0x80]
102aaacfc:	bl	0x1000876c0
102aaad00:	str	x0, [sp, #0x78]
102aaad04:	orr	x0, xzr, #0x30
102aaad08:	adrp	x1, 24447 ; 0x108a29000
102aaad0c:	add	x1, x1, #0x298
102aaad10:	orr	x2, xzr, #0x1
102aaad14:	bl	0x100022750
102aaad18:	adrp	x27, 38920 ; 0x10c2b2000
102aaad1c:	ldr	w1, [x27, #0x360]
102aaad20:	cbnz	w1, 0x102aaad2c
102aaad24:	ldp	x5, x4, [sp, #0x78]
102aaad28:	b	0x102aaad38
102aaad2c:	bl	0x100091de0
102aaad30:	ldp	x5, x4, [sp, #0x78]
102aaad34:	stp	x4, x5, [x25]
102aaad38:	str	x4, [x0]
102aaad3c:	str	x5, [x0, #0x20]
102aaad40:	str	x0, [sp, #0x60]
102aaad44:	ldr	x1, [sp, #0x68]
102aaad48:	ldp	x2, x3, [sp, #0x40]
102aaad4c:	bl	0x1002bde90
102aaad50:	tbnz	w0, #0x0, 0x102aaaddc
102aaad54:	stp	xzr, xzr, [sp, #0x88]
102aaad58:	ldr	x0, [sp, #0x58]
102aaad5c:	ldr	x1, [sp, #0x38]
102aaad60:	bl	0x100086fc0
102aaad64:	adrp	x2, 22866 ; 0x1083fc000
102aaad68:	add	x2, x2, #0xdc8
102aaad6c:	stp	x2, x0, [sp, #0x88]
102aaad70:	adrp	x0, 2666 ; 0x103514000
102aaad74:	add	x0, x0, #0x98d
102aaad78:	mov	x1, #0x32
102aaad7c:	add	x2, sp, #0x88
102aaad80:	orr	x3, xzr, #0x1
102aaad84:	mov	x4, x3
102aaad88:	bl	0x10010f4d0
102aaad8c:	cbnz	x0, 0x102aaadc4
102aaad90:	nop
102aaad94:	orr	x0, xzr, #0x10
102aaad98:	adrp	x1, 23422 ; 0x108628000
102aaad9c:	add	x1, x1, #0xa78
102aaada0:	orr	x2, xzr, #0x1
102aaada4:	bl	0x100021d10
102aaada8:	adrp	x3, 2666 ; 0x103514000
102aaadac:	add	x3, x3, #0x98d
102aaadb0:	mov	x4, #0x32
102aaadb4:	stp	x3, x4, [x0]
102aaadb8:	mov	x1, x0
102aaadbc:	adrp	x0, 25740 ; 0x108f36000
102aaadc0:	add	x0, x0, #0xfe8
102aaadc4:	mov	x2, x1
102aaadc8:	mov	x1, x0
102aaadcc:	mov	x0, xzr
102aaadd0:	ldur	x29, [sp, #-0x8]
102aaadd4:	ldr	x30, [sp], #0xc0
102aaadd8:	ret
102aaaddc:	ldr	x0, [sp, #0x60]
102aaade0:	mov	x1, xzr
102aaade4:	mov	x2, xzr
102aaade8:	ldur	x29, [sp, #-0x8]
102aaadec:	ldr	x30, [sp], #0xc0
102aaadf0:	ret
102aaadf4:	mov	x0, xzr
102aaadf8:	mov	x1, xzr
102aaadfc:	mov	x2, xzr
102aaae00:	ldur	x29, [sp, #-0x8]
102aaae04:	ldr	x30, [sp], #0xc0
102aaae08:	ret
102aaae0c:	stp	x0, x1, [sp, #0x8]
102aaae10:	mov	x3, x30
102aaae14:	bl	0x10008fe50
102aaae18:	ldp	x0, x1, [sp, #0x8]
102aaae1c:	b	0x102aaabc0

# ====== 0x102aaae20  google3/third_party/jetski/gateway/gateway.LoadProxyURL ======
102aaae20:	ldr	x16, [x28, #0x10]
102aaae24:	sub	x17, sp, #0x20
102aaae28:	cmp	x17, x16
102aaae2c:	b.ls	0x102aab068
102aaae30:	str	x30, [sp, #-0xa0]!
102aaae34:	stur	x29, [sp, #-0x8]
102aaae38:	sub	x29, sp, #0x8
102aaae3c:	str	x0, [sp, #0xa8]
102aaae40:	bl	0x100132910
102aaae44:	cbnz	x1, 0x102aaae5c
102aaae48:	adrp	x0, 2484 ; 0x10345e000
102aaae4c:	add	x0, x0, #0x308
102aaae50:	mov	x1, #0x19
102aaae54:	bl	0x1001003c0
102aaae58:	bl	0x100132910
102aaae5c:	cbz	x1, 0x102aab050
102aaae60:	str	x0, [sp, #0x48]
102aaae64:	str	x1, [sp, #0x38]
102aaae68:	bl	0x1002ac980
102aaae6c:	cbnz	x1, 0x102aaaf9c
102aaae70:	ldp	x3, x4, [x0]
102aaae74:	cmp	x4, #0x4
102aaae78:	b.ne	0x102aaae90
102aaae7c:	ldr	w5, [x3]
102aaae80:	mov	x6, #0x7468
102aaae84:	movk	x6, #0x7074, lsl #16
102aaae88:	cmp	w5, w6
102aaae8c:	b.eq	0x102aaaf88
102aaae90:	cmp	x4, #0x5
102aaae94:	b.ne	0x102aaaeb8
102aaae98:	ldr	w5, [x3]
102aaae9c:	mov	x6, #0x7468
102aaaea0:	movk	x6, #0x7074, lsl #16
102aaaea4:	cmp	w5, w6
102aaaea8:	b.ne	0x102aaaeb8
102aaaeac:	ldrb	w5, [x3, #0x4]
102aaaeb0:	cmp	w5, #0x73
102aaaeb4:	b.eq	0x102aaaf88
102aaaeb8:	cmp	x4, #0x6
102aaaebc:	b.ne	0x102aaaee4
102aaaec0:	ldr	w4, [x3]
102aaaec4:	mov	x5, #0x6f73
102aaaec8:	movk	x5, #0x6b63, lsl #16
102aaaecc:	cmp	w4, w5
102aaaed0:	b.ne	0x102aaaee4
102aaaed4:	ldrh	w3, [x3, #0x4]
102aaaed8:	mov	x4, #0x3573
102aaaedc:	cmp	w3, w4
102aaaee0:	b.eq	0x102aaaf88
102aaaee4:	add	x2, sp, #0x58
102aaaee8:	stp	xzr, xzr, [x2]
102aaaeec:	stp	xzr, xzr, [x2, #0x10]
102aaaef0:	ldp	x0, x1, [x0]
102aaaef4:	bl	0x100086fc0
102aaaef8:	adrp	x2, 22866 ; 0x1083fc000
102aaaefc:	add	x2, x2, #0xdc8
102aaaf00:	stp	x2, x0, [sp, #0x58]
102aaaf04:	ldr	x0, [sp, #0x48]
102aaaf08:	ldr	x1, [sp, #0x38]
102aaaf0c:	bl	0x100086fc0
102aaaf10:	adrp	x2, 22866 ; 0x1083fc000
102aaaf14:	add	x2, x2, #0xdc8
102aaaf18:	stp	x2, x0, [sp, #0x68]
102aaaf1c:	adrp	x0, 2733 ; 0x103557000
102aaaf20:	add	x0, x0, #0x71a
102aaaf24:	mov	x1, #0x46
102aaaf28:	add	x2, sp, #0x58
102aaaf2c:	orr	x3, xzr, #0x2
102aaaf30:	mov	x4, x3
102aaaf34:	bl	0x10010f4d0
102aaaf38:	cbnz	x0, 0x102aaaf70
102aaaf3c:	nop
102aaaf40:	orr	x0, xzr, #0x10
102aaaf44:	adrp	x1, 23422 ; 0x108628000
102aaaf48:	add	x1, x1, #0xa78
102aaaf4c:	orr	x2, xzr, #0x1
102aaaf50:	bl	0x100021d10
102aaaf54:	adrp	x3, 2733 ; 0x103557000
102aaaf58:	add	x3, x3, #0x71a
102aaaf5c:	mov	x4, #0x46
102aaaf60:	stp	x3, x4, [x0]
102aaaf64:	mov	x1, x0
102aaaf68:	adrp	x0, 25740 ; 0x108f36000
102aaaf6c:	add	x0, x0, #0xfe8
102aaaf70:	mov	x2, x1
102aaaf74:	mov	x1, x0
102aaaf78:	mov	x0, xzr
102aaaf7c:	ldur	x29, [sp, #-0x8]
102aaaf80:	ldr	x30, [sp], #0xa0
102aaaf84:	ret
102aaaf88:	mov	x1, xzr
102aaaf8c:	mov	x2, xzr
102aaaf90:	ldur	x29, [sp, #-0x8]
102aaaf94:	ldr	x30, [sp], #0xa0
102aaaf98:	ret
102aaaf9c:	str	x2, [sp, #0x50]
102aaafa0:	str	x1, [sp, #0x40]
102aaafa4:	add	x2, sp, #0x78
102aaafa8:	stp	xzr, xzr, [x2]
102aaafac:	stp	xzr, xzr, [x2, #0x10]
102aaafb0:	ldr	x0, [sp, #0x48]
102aaafb4:	ldr	x1, [sp, #0x38]
102aaafb8:	bl	0x100086fc0
102aaafbc:	adrp	x2, 22866 ; 0x1083fc000
102aaafc0:	add	x2, x2, #0xdc8
102aaafc4:	stp	x2, x0, [sp, #0x78]
102aaafc8:	ldr	x0, [sp, #0x40]
102aaafcc:	cbz	x0, 0x102aaafd8
102aaafd0:	ldr	x1, [x0, #0x8]
102aaafd4:	b	0x102aaafdc
102aaafd8:	mov	x1, x0
102aaafdc:	ldr	x5, [sp, #0x50]
102aaafe0:	stp	x1, x5, [sp, #0x88]
102aaafe4:	adrp	x0, 2558 ; 0x1034a8000
102aaafe8:	add	x0, x0, #0x63c
102aaafec:	orr	x1, xzr, #0x20
102aaaff0:	add	x2, sp, #0x78
102aaaff4:	orr	x3, xzr, #0x2
102aaaff8:	mov	x4, x3
102aaaffc:	bl	0x10010f4d0
102aab000:	cbnz	x0, 0x102aab038
102aab004:	nop
102aab008:	orr	x0, xzr, #0x10
102aab00c:	adrp	x1, 23421 ; 0x108628000
102aab010:	add	x1, x1, #0xa78
102aab014:	orr	x2, xzr, #0x1
102aab018:	bl	0x100021d10
102aab01c:	adrp	x3, 2557 ; 0x1034a8000
102aab020:	add	x3, x3, #0x63c
102aab024:	orr	x4, xzr, #0x20
102aab028:	stp	x3, x4, [x0]
102aab02c:	mov	x1, x0
102aab030:	adrp	x0, 25739 ; 0x108f36000
102aab034:	add	x0, x0, #0xfe8
102aab038:	mov	x2, x1
102aab03c:	mov	x1, x0
102aab040:	mov	x0, xzr
102aab044:	ldur	x29, [sp, #-0x8]
102aab048:	ldr	x30, [sp], #0xa0
102aab04c:	ret
102aab050:	mov	x0, xzr
102aab054:	mov	x1, xzr
102aab058:	mov	x2, xzr
102aab05c:	ldur	x29, [sp, #-0x8]
102aab060:	ldr	x30, [sp], #0xa0
102aab064:	ret
102aab068:	stp	x0, x1, [sp, #0x8]
102aab06c:	mov	x3, x30
102aab070:	bl	0x10008fe50
102aab074:	ldp	x0, x1, [sp, #0x8]
102aab078:	b	0x102aaae20
102aab07c:	udf	#0x0

# ====== 0x102aab080  google3/third_party/jetski/gateway/gateway.NewHTTPTransportWithOptions ======
102aab080:	ldr	x16, [x28, #0x10]
102aab084:	cmp	sp, x16
102aab088:	b.ls	0x102aab2c0
102aab08c:	str	x30, [sp, #-0x70]!
102aab090:	stur	x29, [sp, #-0x8]
102aab094:	sub	x29, sp, #0x8
102aab098:	stp	x0, x1, [sp, #0x78]
102aab09c:	stp	x3, x2, [sp, #0x38]
102aab0a0:	stp	x0, x1, [sp, #0x58]
102aab0a4:	adrp	x27, 38579 ; 0x10c15e000
102aab0a8:	add	x27, x27, #0x9a0
102aab0ac:	ldp	x4, x5, [x27]
102aab0b0:	adrp	x6, 25741 ; 0x108f38000
102aab0b4:	add	x6, x6, #0x48
102aab0b8:	cmp	x4, x6
102aab0bc:	b.ne	0x102aab0cc
102aab0c0:	mov	x0, x5
102aab0c4:	bl	0x1003b74b0
102aab0c8:	b	0x102aab0e4
102aab0cc:	adrp	x0, 25670 ; 0x108ef1000
102aab0d0:	add	x0, x0, #0x4e8
102aab0d4:	bl	0x100021410
102aab0d8:	adrp	x1, 25892 ; 0x108fcf000
102aab0dc:	add	x1, x1, #0xea0
102aab0e0:	str	x1, [x0, #0x48]
102aab0e4:	str	x0, [sp, #0x50]
102aab0e8:	orr	x0, xzr, #0x10
102aab0ec:	adrp	x1, 23626 ; 0x1086f5000
102aab0f0:	add	x1, x1, #0x758
102aab0f4:	orr	x2, xzr, #0x1
102aab0f8:	bl	0x100021d10
102aab0fc:	str	x0, [sp, #0x48]
102aab100:	adrp	x3, -9945 ; 0x1003d2000
102aab104:	add	x3, x3, #0xf00
102aab108:	str	x3, [x0]
102aab10c:	adrp	x0, 25389 ; 0x108dd8000
102aab110:	add	x0, x0, #0x300
102aab114:	bl	0x100021410
102aab118:	ldr	x3, [sp, #0x40]
102aab11c:	cmp	x3, #0x0
102aab120:	mov	x4, #0xd600
102aab124:	movk	x4, #0x7e11, lsl #16
102aab128:	movk	x4, #0x3, lsl #32
102aab12c:	csel	x3, x4, x3, eq
102aab130:	str	x3, [x0]
102aab134:	mov	x3, #0xac00
102aab138:	movk	x3, #0xfc23, lsl #16
102aab13c:	movk	x3, #0x6, lsl #32
102aab140:	str	x3, [x0, #0x40]
102aab144:	adrp	x27, 38919 ; 0x10c2b2000
102aab148:	ldr	w3, [x27, #0x360]
102aab14c:	cbnz	w3, 0x102aab158
102aab150:	ldr	x3, [sp, #0x48]
102aab154:	b	0x102aab168
102aab158:	ldr	x3, [sp, #0x48]
102aab15c:	ldr	x4, [x3, #0x8]
102aab160:	bl	0x100091de0
102aab164:	stp	x0, x4, [x25]
102aab168:	str	x0, [x3, #0x8]
102aab16c:	ldr	x0, [sp, #0x50]
102aab170:	ldrsb	x27, [x0]
102aab174:	adrp	x27, 38919 ; 0x10c2b2000
102aab178:	ldr	w4, [x27, #0x360]
102aab17c:	cbz	w4, 0x102aab18c
102aab180:	ldr	x4, [x0, #0x58]
102aab184:	bl	0x100091de0
102aab188:	stp	x3, x4, [x25]
102aab18c:	str	x3, [x0, #0x58]
102aab190:	ldr	x1, [sp, #0x38]
102aab194:	cbz	x1, 0x102aab1a0
102aab198:	str	x1, [x0, #0xb0]
102aab19c:	b	0x102aab1b0
102aab1a0:	mov	x3, #0x5800
102aab1a4:	movk	x3, #0xf847, lsl #16
102aab1a8:	movk	x3, #0xd, lsl #32
102aab1ac:	str	x3, [x0, #0xb0]
102aab1b0:	ldr	x1, [sp, #0x60]
102aab1b4:	cbnz	x1, 0x102aab1e0
102aab1b8:	adrp	x27, 38919 ; 0x10c2b2000
102aab1bc:	ldr	w1, [x27, #0x360]
102aab1c0:	cbz	w1, 0x102aab1d0
102aab1c4:	ldr	x1, [x0, #0x48]
102aab1c8:	bl	0x100091dd0
102aab1cc:	str	x1, [x25]
102aab1d0:	adrp	x1, 25895 ; 0x108fd2000
102aab1d4:	add	x1, x1, #0xa90
102aab1d8:	str	x1, [x0, #0x48]
102aab1dc:	b	0x102aab23c
102aab1e0:	orr	x0, xzr, #0x10
102aab1e4:	adrp	x1, 23627 ; 0x1086f6000
102aab1e8:	add	x1, x1, #0x758
102aab1ec:	orr	x2, xzr, #0x1
102aab1f0:	bl	0x100021d10
102aab1f4:	adrp	x3, -9957 ; 0x1003c6000
102aab1f8:	add	x3, x3, #0xaa0
102aab1fc:	str	x3, [x0]
102aab200:	adrp	x27, 38919 ; 0x10c2b2000
102aab204:	ldr	w3, [x27, #0x360]
102aab208:	cbnz	w3, 0x102aab218
102aab20c:	ldr	x1, [sp, #0x50]
102aab210:	ldr	x3, [sp, #0x60]
102aab214:	b	0x102aab230
102aab218:	ldr	x1, [sp, #0x50]
102aab21c:	ldr	x2, [x1, #0x48]
102aab220:	bl	0x100091df0
102aab224:	ldr	x3, [sp, #0x60]
102aab228:	stp	x3, x0, [x25]
102aab22c:	str	x2, [x25, #0x10]
102aab230:	str	x3, [x0, #0x8]
102aab234:	str	x0, [x1, #0x48]
102aab238:	mov	x0, x1
102aab23c:	ldr	x1, [sp, #0x58]
102aab240:	cbz	x1, 0x102aab2b4
102aab244:	ldr	x2, [x0, #0x78]
102aab248:	cbz	x2, 0x102aab26c
102aab24c:	adrp	x27, 38919 ; 0x10c2b2000
102aab250:	ldr	w3, [x27, #0x360]
102aab254:	cbz	w3, 0x102aab264
102aab258:	ldr	x3, [x2, #0x60]
102aab25c:	bl	0x100091de0
102aab260:	stp	x1, x3, [x25]
102aab264:	str	x1, [x2, #0x60]
102aab268:	b	0x102aab2b4
102aab26c:	adrp	x0, 25676 ; 0x108ef7000
102aab270:	add	x0, x0, #0x260
102aab274:	bl	0x100021410
102aab278:	adrp	x27, 38919 ; 0x10c2b2000
102aab27c:	ldr	w1, [x27, #0x360]
102aab280:	cbnz	w1, 0x102aab290
102aab284:	ldr	x1, [sp, #0x50]
102aab288:	ldr	x3, [sp, #0x58]
102aab28c:	b	0x102aab2a8
102aab290:	ldr	x1, [sp, #0x50]
102aab294:	ldr	x2, [x1, #0x78]
102aab298:	bl	0x100091df0
102aab29c:	ldr	x3, [sp, #0x58]
102aab2a0:	stp	x3, x0, [x25]
102aab2a4:	str	x2, [x25, #0x10]
102aab2a8:	str	x3, [x0, #0x60]
102aab2ac:	str	x0, [x1, #0x78]
102aab2b0:	mov	x0, x1
102aab2b4:	ldur	x29, [sp, #-0x8]
102aab2b8:	ldr	x30, [sp], #0x70
102aab2bc:	ret
102aab2c0:	stp	x0, x1, [sp, #0x8]
102aab2c4:	stp	x2, x3, [sp, #0x18]
102aab2c8:	mov	x3, x30
102aab2cc:	bl	0x10008fe50
102aab2d0:	ldp	x0, x1, [sp, #0x8]
102aab2d4:	ldp	x2, x3, [sp, #0x18]
102aab2d8:	b	0x102aab080
102aab2dc:	udf	#0x0

# ====== 0x102aab2e0  google3/third_party/jetski/gateway/gateway.ConfigureDefaultTransport ======
102aab2e0:	ldr	x16, [x28, #0x10]
102aab2e4:	cmp	sp, x16
102aab2e8:	b.ls	0x102aab3bc
102aab2ec:	str	x30, [sp, #-0x40]!
102aab2f0:	stur	x29, [sp, #-0x8]
102aab2f4:	sub	x29, sp, #0x8
102aab2f8:	str	x0, [sp, #0x48]
102aab2fc:	stp	x2, x3, [sp, #0x58]
102aab300:	bl	0x102aaabc0
102aab304:	cbnz	x1, 0x102aab3ac
102aab308:	str	x0, [sp, #0x30]
102aab30c:	ldp	x0, x1, [sp, #0x58]
102aab310:	bl	0x102aaae20
102aab314:	cbnz	x1, 0x102aab39c
102aab318:	ldr	x1, [sp, #0x30]
102aab31c:	cbnz	x1, 0x102aab324
102aab320:	cbz	x0, 0x102aab384
102aab324:	mov	x2, xzr
102aab328:	mov	x3, xzr
102aab32c:	mov	x4, x0
102aab330:	mov	x0, x1
102aab334:	mov	x1, x4
102aab338:	bl	0x102aab080
102aab33c:	adrp	x4, 25741 ; 0x108f38000
102aab340:	add	x4, x4, #0x48
102aab344:	adrp	x27, 38579 ; 0x10c15e000
102aab348:	str	x4, [x27, #0x9a0]
102aab34c:	adrp	x27, 38919 ; 0x10c2b2000
102aab350:	ldr	w4, [x27, #0x360]
102aab354:	cbz	w4, 0x102aab368
102aab358:	adrp	x27, 38579 ; 0x10c15e000
102aab35c:	ldr	x3, [x27, #0x9a8]
102aab360:	bl	0x100091de0
102aab364:	stp	x0, x3, [x25]
102aab368:	adrp	x27, 38579 ; 0x10c15e000
102aab36c:	str	x0, [x27, #0x9a8]
102aab370:	mov	x1, xzr
102aab374:	mov	x2, xzr
102aab378:	ldur	x29, [sp, #-0x8]
102aab37c:	ldr	x30, [sp], #0x40
102aab380:	ret
102aab384:	mov	x0, xzr
102aab388:	mov	x1, xzr
102aab38c:	mov	x2, xzr
102aab390:	ldur	x29, [sp, #-0x8]
102aab394:	ldr	x30, [sp], #0x40
102aab398:	ret
102aab39c:	mov	x0, xzr
102aab3a0:	ldur	x29, [sp, #-0x8]
102aab3a4:	ldr	x30, [sp], #0x40
102aab3a8:	ret
102aab3ac:	mov	x0, xzr
102aab3b0:	ldur	x29, [sp, #-0x8]
102aab3b4:	ldr	x30, [sp], #0x40
102aab3b8:	ret
102aab3bc:	stp	x0, x1, [sp, #0x8]
102aab3c0:	stp	x2, x3, [sp, #0x18]
102aab3c4:	mov	x3, x30
102aab3c8:	bl	0x10008fe50
102aab3cc:	ldp	x0, x1, [sp, #0x8]
102aab3d0:	ldp	x2, x3, [sp, #0x18]
102aab3d4:	b	0x102aab2e0
102aab3d8:	udf	#0x0
102aab3dc:	udf	#0x0

# ====== 0x102aab3e0  google3/third_party/jetski/gateway/gateway.newGatewayScopedTransport ======
102aab3e0:	ldr	x16, [x28, #0x10]
102aab3e4:	cmp	sp, x16
102aab3e8:	b.ls	0x102aab554
102aab3ec:	str	x30, [sp, #-0x50]!
102aab3f0:	stur	x29, [sp, #-0x8]
102aab3f4:	sub	x29, sp, #0x8
102aab3f8:	str	x0, [sp, #0x60]
102aab3fc:	stp	x1, x2, [sp, #0x68]
102aab400:	stp	x3, x4, [sp, #0x78]
102aab404:	stp	x5, x6, [sp, #0x88]
102aab408:	stp	x7, x8, [sp, #0x98]
102aab40c:	stp	x9, x10, [sp, #0xa8]
102aab410:	stp	x11, x12, [sp, #0xb8]
102aab414:	stp	x13, x14, [sp, #0xc8]
102aab418:	str	x15, [sp, #0xd8]
102aab41c:	bl	0x1003b74b0
102aab420:	str	x0, [sp, #0x38]
102aab424:	ldr	x1, [x0, #0x78]
102aab428:	cbnz	x1, 0x102aab460
102aab42c:	adrp	x0, 25676 ; 0x108ef7000
102aab430:	add	x0, x0, #0x260
102aab434:	bl	0x100021410
102aab438:	adrp	x27, 38919 ; 0x10c2b2000
102aab43c:	ldr	w1, [x27, #0x360]
102aab440:	cbnz	w1, 0x102aab44c
102aab444:	ldr	x1, [sp, #0x38]
102aab448:	b	0x102aab45c
102aab44c:	ldr	x1, [sp, #0x38]
102aab450:	ldr	x2, [x1, #0x78]
102aab454:	bl	0x100091de0
102aab458:	stp	x0, x2, [x25]
102aab45c:	str	x0, [x1, #0x78]
102aab460:	adrp	x0, 22945 ; 0x10844c000
102aab464:	add	x0, x0, #0x290
102aab468:	bl	0x100021410
102aab46c:	adrp	x27, 38919 ; 0x10c2b2000
102aab470:	ldr	w1, [x27, #0x360]
102aab474:	cbz	w1, 0x102aab494
102aab478:	str	x0, [sp, #0x40]
102aab47c:	mov	x1, x0
102aab480:	add	x2, sp, #0x68
102aab484:	adrp	x0, 24903 ; 0x108bf2000
102aab488:	add	x0, x0, #0x820
102aab48c:	bl	0x100025140
102aab490:	ldr	x0, [sp, #0x40]
102aab494:	add	x3, sp, #0x68
102aab498:	ldp	q16, q17, [x3]
102aab49c:	stp	q16, q17, [x0]
102aab4a0:	ldp	q16, q17, [x3, #0x20]
102aab4a4:	stp	q16, q17, [x0, #0x20]
102aab4a8:	ldp	q16, q17, [x3, #0x40]
102aab4ac:	stp	q16, q17, [x0, #0x40]
102aab4b0:	ldr	q16, [x3, #0x60]
102aab4b4:	str	q16, [x0, #0x60]
102aab4b8:	ldr	x25, [x3, #0x70]
102aab4bc:	str	x25, [x0, #0x70]
102aab4c0:	ldr	x3, [sp, #0x38]
102aab4c4:	ldr	x4, [x3, #0x78]
102aab4c8:	orr	x5, xzr, #0x1
102aab4cc:	stp	x5, x5, [x4, #0x20]
102aab4d0:	adrp	x27, 38919 ; 0x10c2b2000
102aab4d4:	ldr	w5, [x27, #0x360]
102aab4d8:	cbz	w5, 0x102aab4e8
102aab4dc:	ldr	x5, [x4, #0x18]
102aab4e0:	bl	0x100091de0
102aab4e4:	stp	x0, x5, [x25]
102aab4e8:	str	x0, [x4, #0x18]
102aab4ec:	mov	x0, #0x28
102aab4f0:	adrp	x1, 24170 ; 0x108915000
102aab4f4:	add	x1, x1, #0xa70
102aab4f8:	orr	x2, xzr, #0x1
102aab4fc:	bl	0x100022750
102aab500:	adrp	x27, 38919 ; 0x10c2b2000
102aab504:	ldr	w3, [x27, #0x360]
102aab508:	cbnz	w3, 0x102aab51c
102aab50c:	ldr	x1, [sp, #0x58]
102aab510:	ldr	x2, [sp, #0x38]
102aab514:	ldr	x3, [sp, #0x60]
102aab518:	b	0x102aab534
102aab51c:	bl	0x100091df0
102aab520:	ldr	x1, [sp, #0x58]
102aab524:	ldr	x2, [sp, #0x38]
102aab528:	stp	x1, x2, [x25]
102aab52c:	ldr	x3, [sp, #0x60]
102aab530:	str	x3, [x25, #0x10]
102aab534:	adrp	x4, 25741 ; 0x108f38000
102aab538:	add	x4, x4, #0x48
102aab53c:	stp	x1, x4, [x0]
102aab540:	stp	x2, x4, [x0, #0x10]
102aab544:	str	x3, [x0, #0x20]
102aab548:	ldur	x29, [sp, #-0x8]
102aab54c:	ldr	x30, [sp], #0x50
102aab550:	ret
102aab554:	stp	x0, x1, [sp, #0x10]
102aab558:	stp	x2, x3, [sp, #0x20]
102aab55c:	stp	x4, x5, [sp, #0x30]
102aab560:	stp	x6, x7, [sp, #0x40]
102aab564:	stp	x8, x9, [sp, #0x50]
102aab568:	stp	x10, x11, [sp, #0x60]
102aab56c:	stp	x12, x13, [sp, #0x70]
102aab570:	stp	x14, x15, [sp, #0x80]
102aab574:	mov	x3, x30
102aab578:	bl	0x10008fe50
102aab57c:	ldp	x0, x1, [sp, #0x10]
102aab580:	ldp	x2, x3, [sp, #0x20]
102aab584:	ldp	x4, x5, [sp, #0x30]
102aab588:	ldp	x6, x7, [sp, #0x40]
102aab58c:	ldp	x8, x9, [sp, #0x50]
102aab590:	ldp	x10, x11, [sp, #0x60]
102aab594:	ldp	x12, x13, [sp, #0x70]
102aab598:	ldp	x14, x15, [sp, #0x80]
102aab59c:	b	0x102aab3e0

# ====== 0x102aab5a0  google3/third_party/jetski/gateway/gateway.(*gatewayScopedTransport).RoundTrip ======
102aab5a0:	ldr	x16, [x28, #0x10]
102aab5a4:	cmp	sp, x16
102aab5a8:	b.ls	0x102aab630
102aab5ac:	str	x30, [sp, #-0x40]!
102aab5b0:	stur	x29, [sp, #-0x8]
102aab5b4:	sub	x29, sp, #0x8
102aab5b8:	ldr	x2, [x1, #0x10]
102aab5bc:	cbz	x2, 0x102aab5f8
102aab5c0:	stp	x0, x1, [sp, #0x48]
102aab5c4:	mov	x0, x2
102aab5c8:	bl	0x1002ae040
102aab5cc:	stp	x1, x0, [sp, #0x28]
102aab5d0:	ldr	x1, [sp, #0x48]
102aab5d4:	ldr	x26, [x1]
102aab5d8:	ldr	x1, [x26]
102aab5dc:	blr	x1
102aab5e0:	mov	x2, x0
102aab5e4:	mov	x3, x1
102aab5e8:	ldp	x1, x0, [sp, #0x28]
102aab5ec:	bl	0x102aadd40
102aab5f0:	tbnz	w0, #0x0, 0x102aab610
102aab5f4:	ldp	x0, x1, [sp, #0x48]
102aab5f8:	ldp	x2, x0, [x0, #0x18]
102aab5fc:	ldr	x2, [x2, #0x18]
102aab600:	blr	x2
102aab604:	ldur	x29, [sp, #-0x8]
102aab608:	ldr	x30, [sp], #0x40
102aab60c:	ret
102aab610:	ldr	x2, [sp, #0x48]
102aab614:	ldp	x2, x0, [x2, #0x8]
102aab618:	ldr	x2, [x2, #0x18]
102aab61c:	ldr	x1, [sp, #0x50]
102aab620:	blr	x2
102aab624:	ldur	x29, [sp, #-0x8]
102aab628:	ldr	x30, [sp], #0x40
102aab62c:	ret
102aab630:	stp	x0, x1, [sp, #0x8]
102aab634:	mov	x3, x30
102aab638:	bl	0x10008fe50
102aab63c:	ldp	x0, x1, [sp, #0x8]
102aab640:	b	0x102aab5a0
102aab644:	udf	#0x0
102aab648:	udf	#0x0
102aab64c:	udf	#0x0

# ====== 0x102aab650  google3/third_party/jetski/gateway/gateway.(*gatewayScopedTransport).CloseIdleConnections ======
102aab650:	ldr	x16, [x28, #0x10]
102aab654:	cmp	sp, x16
102aab658:	b.ls	0x102aab738
102aab65c:	str	x30, [sp, #-0x70]!
102aab660:	stur	x29, [sp, #-0x8]
102aab664:	sub	x29, sp, #0x8
102aab668:	add	x2, sp, #0x48
102aab66c:	stp	xzr, xzr, [x2]
102aab670:	stp	xzr, xzr, [x2, #0x10]
102aab674:	ldp	x3, x4, [x0, #0x8]
102aab678:	stp	x3, x4, [sp, #0x48]
102aab67c:	ldp	x3, x4, [x0, #0x18]
102aab680:	stp	x3, x4, [sp, #0x58]
102aab684:	mov	x3, xzr
102aab688:	b	0x102aab694
102aab68c:	add	x2, x2, #0x10
102aab690:	add	x3, x3, #0x1
102aab694:	cmp	x3, #0x2
102aab698:	b.ge	0x102aab6e0
102aab69c:	str	x3, [sp, #0x30]
102aab6a0:	str	x2, [sp, #0x40]
102aab6a4:	ldp	x4, x0, [x2]
102aab6a8:	cbz	x4, 0x102aab6c8
102aab6ac:	ldr	x1, [x4, #0x8]
102aab6b0:	adrp	x5, 38616 ; 0x10c183000
102aab6b4:	add	x5, x5, #0x2a0
102aab6b8:	ldar	x6, [x5]
102aab6bc:	ldr	x7, [x6]
102aab6c0:	ldr	w4, [x4, #0x10]
102aab6c4:	b	0x102aab6ec
102aab6c8:	cbz	x4, 0x102aab68c
102aab6cc:	ldr	x1, [x4, #0x18]
102aab6d0:	blr	x1
102aab6d4:	ldr	x2, [sp, #0x40]
102aab6d8:	ldr	x3, [sp, #0x30]
102aab6dc:	b	0x102aab68c
102aab6e0:	ldur	x29, [sp, #-0x8]
102aab6e4:	ldr	x30, [sp], #0x70
102aab6e8:	ret
102aab6ec:	and	x8, x4, x7
102aab6f0:	lsl	x8, x8, #4
102aab6f4:	add	x8, x8, #0x8
102aab6f8:	ldr	x9, [x6, x8]
102aab6fc:	add	x8, x6, x8
102aab700:	cmp	x9, x1
102aab704:	b.eq	0x102aab730
102aab708:	add	x4, x4, #0x1
102aab70c:	cbnz	x9, 0x102aab6ec
102aab710:	str	x0, [sp, #0x38]
102aab714:	mov	x0, x5
102aab718:	bl	0x10001dc30
102aab71c:	ldr	x2, [sp, #0x40]
102aab720:	ldr	x3, [sp, #0x30]
102aab724:	mov	x4, x0
102aab728:	ldr	x0, [sp, #0x38]
102aab72c:	b	0x102aab6c8
102aab730:	ldr	x4, [x8, #0x8]
102aab734:	b	0x102aab6c8
102aab738:	str	x0, [sp, #0x8]
102aab73c:	mov	x3, x30
102aab740:	bl	0x10008fe50
102aab744:	ldr	x0, [sp, #0x8]
102aab748:	b	0x102aab650
102aab74c:	udf	#0x0

# ====== 0x102aab750  google3/third_party/jetski/gateway/gateway.redactURL ======
102aab750:	ldr	x16, [x28, #0x10]
102aab754:	cmp	sp, x16
102aab758:	b.ls	0x102aab7b4
102aab75c:	str	x30, [sp, #-0x60]!
102aab760:	stur	x29, [sp, #-0x8]
102aab764:	sub	x29, sp, #0x8
102aab768:	stp	x0, x1, [sp, #0x68]
102aab76c:	bl	0x1002ac980
102aab770:	cbnz	x1, 0x102aab77c
102aab774:	ldp	x5, x6, [x0, #0x28]
102aab778:	cbnz	x6, 0x102aab78c
102aab77c:	ldp	x0, x1, [sp, #0x68]
102aab780:	ldur	x29, [sp, #-0x8]
102aab784:	ldr	x30, [sp], #0x60
102aab788:	ret
102aab78c:	ldp	x1, x2, [x0]
102aab790:	ldp	x7, x8, [x0, #0x38]
102aab794:	mov	x0, xzr
102aab798:	adrp	x3, 2080 ; 0x1032cb000
102aab79c:	add	x3, x3, #0x690
102aab7a0:	orr	x4, xzr, #0x3
102aab7a4:	bl	0x10006bea0
102aab7a8:	ldur	x29, [sp, #-0x8]
102aab7ac:	ldr	x30, [sp], #0x60
102aab7b0:	ret
102aab7b4:	stp	x0, x1, [sp, #0x8]
102aab7b8:	mov	x3, x30
102aab7bc:	bl	0x10008fe50
102aab7c0:	ldp	x0, x1, [sp, #0x8]
102aab7c4:	b	0x102aab750
102aab7c8:	udf	#0x0
102aab7cc:	udf	#0x0

# ====== 0x102aab7d0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetModelCatalog ======
102aab7d0:	ldr	x16, [x28, #0x10]
102aab7d4:	sub	x17, sp, #0xb0
102aab7d8:	cmp	x17, x16
102aab7dc:	b.ls	0x102aabf18
102aab7e0:	sub	x20, sp, #0x130
102aab7e4:	stp	x29, x30, [x20, #-0x8]
102aab7e8:	mov	sp, x20
102aab7ec:	sub	x29, sp, #0x8
102aab7f0:	stp	x0, x1, [sp, #0x138]
102aab7f4:	str	x2, [sp, #0x148]
102aab7f8:	bl	0x102aa9a10
102aab7fc:	str	x0, [sp, #0xa0]
102aab800:	ldr	x1, [sp, #0x138]
102aab804:	cbnz	x1, 0x102aab814
102aab808:	mov	x2, xzr
102aab80c:	mov	x3, xzr
102aab810:	b	0x102aab828
102aab814:	mov	x0, x1
102aab818:	bl	0x102aaa6c0
102aab81c:	mov	x2, x1
102aab820:	mov	x3, x0
102aab824:	ldr	x0, [sp, #0xa0]
102aab828:	str	x2, [sp, #0x50]
102aab82c:	str	x3, [sp, #0x98]
102aab830:	cbz	x0, 0x102aab96c
102aab834:	ldr	x11, [x0, #0x20]
102aab838:	cbz	x11, 0x102aab96c
102aab83c:	ldr	x11, [x11, #0x8]
102aab840:	cbz	x11, 0x102aab96c
102aab844:	nop
102aab848:	ldp	x0, x1, [sp, #0x140]
102aab84c:	orr	x2, xzr, #0x1
102aab850:	mov	x3, xzr
102aab854:	mov	x4, xzr
102aab858:	mov	x5, xzr
102aab85c:	adrp	x6, 2712 ; 0x103543000
102aab860:	add	x6, x6, #0xa19
102aab864:	orr	x7, xzr, #0x3f
102aab868:	mov	x8, xzr
102aab86c:	mov	x9, xzr
102aab870:	mov	x10, xzr
102aab874:	bl	0x10025ade0
102aab878:	ldr	x11, [sp, #0xa0]
102aab87c:	ldr	x11, [x11, #0x20]
102aab880:	ldp	x0, x1, [x11]
102aab884:	ldr	x2, [x11, #0x10]
102aab888:	bl	0x102aac900
102aab88c:	ldr	x11, [sp, #0x98]
102aab890:	ldr	x12, [sp, #0x50]
102aab894:	stp	x11, x12, [sp, #0x108]
102aab898:	ldr	x11, [sp, #0xa0]
102aab89c:	ldr	x11, [x11, #0x20]
102aab8a0:	ldp	x3, x4, [x11, #0x28]
102aab8a4:	add	x5, sp, #0x108
102aab8a8:	orr	x6, xzr, #0x1
102aab8ac:	mov	x7, x6
102aab8b0:	bl	0x102aacb20
102aab8b4:	str	x1, [sp, #0x80]
102aab8b8:	str	x2, [sp, #0xf0]
102aab8bc:	cbnz	x1, 0x102aab8c4
102aab8c0:	cbnz	x0, 0x102aab944
102aab8c4:	orr	x0, xzr, #0x10
102aab8c8:	adrp	x1, 22943 ; 0x10844a000
102aab8cc:	add	x1, x1, #0xaf0
102aab8d0:	orr	x2, xzr, #0x1
102aab8d4:	bl	0x100021d10
102aab8d8:	ldr	x1, [sp, #0x80]
102aab8dc:	cbz	x1, 0x102aab8e4
102aab8e0:	ldr	x1, [x1, #0x8]
102aab8e4:	str	x1, [x0]
102aab8e8:	adrp	x27, 38919 ; 0x10c2b2000
102aab8ec:	ldr	w11, [x27, #0x360]
102aab8f0:	cbnz	w11, 0x102aab8fc
102aab8f4:	ldr	x11, [sp, #0xf0]
102aab8f8:	b	0x102aab908
102aab8fc:	bl	0x100091dd0
102aab900:	ldr	x11, [sp, #0xf0]
102aab904:	str	x11, [x25]
102aab908:	str	x11, [x0, #0x8]
102aab90c:	ldr	x1, [sp, #0x148]
102aab910:	orr	x2, xzr, #0x1
102aab914:	orr	x3, xzr, #0x1
102aab918:	mov	x4, xzr
102aab91c:	mov	x5, xzr
102aab920:	adrp	x6, 2746 ; 0x103565000
102aab924:	add	x6, x6, #0xd1f
102aab928:	mov	x7, #0x4d
102aab92c:	mov	x8, x0
102aab930:	mov	x9, x2
102aab934:	mov	x10, x2
102aab938:	ldr	x0, [sp, #0x140]
102aab93c:	bl	0x10025ade0
102aab940:	b	0x102aab96c
102aab944:	str	x0, [sp, #0xc0]
102aab948:	ldp	x2, x1, [sp, #0x98]
102aab94c:	ldr	x3, [sp, #0x50]
102aab950:	bl	0x102aabf40
102aab954:	ldr	x0, [sp, #0xc0]
102aab958:	mov	x1, xzr
102aab95c:	mov	x2, xzr
102aab960:	ldp	x29, x30, [sp, #-0x8]
102aab964:	add	sp, sp, #0x130
102aab968:	ret
102aab96c:	ldr	x1, [sp, #0x140]
102aab970:	ldr	x1, [x1, #0x28]
102aab974:	ldr	x0, [sp, #0x148]
102aab978:	blr	x1
102aab97c:	cbnz	x0, 0x102aabf00
102aab980:	ldr	x0, [sp, #0xa0]
102aab984:	cbz	x0, 0x102aabb24
102aab988:	ldr	x2, [x0, #0x20]
102aab98c:	cbz	x2, 0x102aabb24
102aab990:	ldp	x2, x1, [x2, #0x18]
102aab994:	cbz	x1, 0x102aabb24
102aab998:	mov	x0, x2
102aab99c:	bl	0x102aab750
102aab9a0:	str	x0, [sp, #0xc8]
102aab9a4:	str	x1, [sp, #0x58]
102aab9a8:	orr	x0, xzr, #0x10
102aab9ac:	adrp	x1, 22943 ; 0x10844a000
102aab9b0:	add	x1, x1, #0xaf0
102aab9b4:	orr	x2, xzr, #0x1
102aab9b8:	bl	0x100021d10
102aab9bc:	str	x0, [sp, #0x120]
102aab9c0:	ldr	x0, [sp, #0xc8]
102aab9c4:	ldr	x1, [sp, #0x58]
102aab9c8:	bl	0x100086fc0
102aab9cc:	adrp	x2, 22865 ; 0x1083fc000
102aab9d0:	add	x2, x2, #0xdc8
102aab9d4:	ldr	x8, [sp, #0x120]
102aab9d8:	str	x2, [x8]
102aab9dc:	adrp	x27, 38919 ; 0x10c2b2000
102aab9e0:	ldr	w2, [x27, #0x360]
102aab9e4:	cbz	w2, 0x102aab9f4
102aab9e8:	ldr	x11, [x8, #0x8]
102aab9ec:	bl	0x100091de0
102aab9f0:	stp	x0, x11, [x25]
102aab9f4:	str	x0, [x8, #0x8]
102aab9f8:	ldp	x0, x1, [sp, #0x140]
102aab9fc:	orr	x2, xzr, #0x1
102aaba00:	mov	x3, xzr
102aaba04:	mov	x4, xzr
102aaba08:	mov	x5, xzr
102aaba0c:	adrp	x6, 2741 ; 0x103560000
102aaba10:	add	x6, x6, #0xb47
102aaba14:	mov	x7, #0x4a
102aaba18:	mov	x9, x2
102aaba1c:	mov	x10, x2
102aaba20:	bl	0x10025ade0
102aaba24:	ldr	x11, [sp, #0xa0]
102aaba28:	ldr	x11, [x11, #0x20]
102aaba2c:	ldp	x3, x4, [x11, #0x18]
102aaba30:	ldp	x5, x6, [x11, #0x28]
102aaba34:	ldp	x0, x1, [sp, #0x138]
102aaba38:	ldr	x2, [sp, #0x148]
102aaba3c:	ldr	x7, [sp, #0x98]
102aaba40:	ldr	x8, [sp, #0x50]
102aaba44:	bl	0x102aadeb0
102aaba48:	str	x1, [sp, #0x78]
102aaba4c:	str	x2, [sp, #0xe8]
102aaba50:	cbnz	x1, 0x102aabaa8
102aaba54:	cbz	x0, 0x102aabaa8
102aaba58:	ldr	x4, [x0, #0x8]
102aaba5c:	cbz	x4, 0x102aaba68
102aaba60:	ldr	x4, [x4]
102aaba64:	b	0x102aaba6c
102aaba68:	mov	x4, xzr
102aaba6c:	cmp	x4, #0x0
102aaba70:	b.le	0x102aabaa8
102aaba74:	str	x0, [sp, #0xb8]
102aaba78:	ldp	x2, x1, [sp, #0x98]
102aaba7c:	ldr	x3, [sp, #0x50]
102aaba80:	bl	0x102aabf40
102aaba84:	ldr	x0, [sp, #0x138]
102aaba88:	ldr	x1, [sp, #0xb8]
102aaba8c:	bl	0x102aa9b10
102aaba90:	ldr	x0, [sp, #0xb8]
102aaba94:	mov	x1, xzr
102aaba98:	mov	x2, xzr
102aaba9c:	ldp	x29, x30, [sp, #-0x8]
102aabaa0:	add	sp, sp, #0x130
102aabaa4:	ret
102aabaa8:	orr	x0, xzr, #0x10
102aabaac:	adrp	x1, 22943 ; 0x10844a000
102aabab0:	add	x1, x1, #0xaf0
102aabab4:	orr	x2, xzr, #0x1
102aabab8:	bl	0x100021d10
102aababc:	ldr	x1, [sp, #0x78]
102aabac0:	cbz	x1, 0x102aabac8
102aabac4:	ldr	x1, [x1, #0x8]
102aabac8:	str	x1, [x0]
102aabacc:	adrp	x27, 38919 ; 0x10c2b2000
102aabad0:	ldr	w11, [x27, #0x360]
102aabad4:	cbnz	w11, 0x102aabae0
102aabad8:	ldr	x11, [sp, #0xe8]
102aabadc:	b	0x102aabaec
102aabae0:	bl	0x100091dd0
102aabae4:	ldr	x11, [sp, #0xe8]
102aabae8:	str	x11, [x25]
102aabaec:	str	x11, [x0, #0x8]
102aabaf0:	ldr	x1, [sp, #0x148]
102aabaf4:	orr	x2, xzr, #0x1
102aabaf8:	orr	x3, xzr, #0x1
102aabafc:	mov	x4, xzr
102aabb00:	mov	x5, xzr
102aabb04:	adrp	x6, 2746 ; 0x103565000
102aabb08:	add	x6, x6, #0xd6c
102aabb0c:	mov	x7, #0x4d
102aabb10:	mov	x8, x0
102aabb14:	mov	x9, x2
102aabb18:	mov	x10, x2
102aabb1c:	ldr	x0, [sp, #0x140]
102aabb20:	bl	0x10025ade0
102aabb24:	ldr	x1, [sp, #0x140]
102aabb28:	ldr	x1, [x1, #0x28]
102aabb2c:	ldr	x0, [sp, #0x148]
102aabb30:	blr	x1
102aabb34:	cbnz	x0, 0x102aabee8
102aabb38:	ldp	x0, x1, [sp, #0x138]
102aabb3c:	ldr	x2, [sp, #0x148]
102aabb40:	bl	0x102aaa3a0
102aabb44:	cbnz	x1, 0x102aabb68
102aabb48:	ldr	x2, [sp, #0xa0]
102aabb4c:	cbz	x2, 0x102aabb6c
102aabb50:	ldr	x3, [x2, #0x18]
102aabb54:	cbz	x3, 0x102aabb6c
102aabb58:	ldp	x0, x1, [x3, #0x8]
102aabb5c:	bl	0x101680bb0
102aabb60:	ldr	x2, [sp, #0xa0]
102aabb64:	b	0x102aabb6c
102aabb68:	ldr	x2, [sp, #0xa0]
102aabb6c:	cbz	x2, 0x102aabb8c
102aabb70:	ldr	x3, [x2, #0x20]
102aabb74:	cbz	x3, 0x102aabb80
102aabb78:	ldp	x3, x4, [x3, #0x28]
102aabb7c:	b	0x102aabb94
102aabb80:	mov	x4, xzr
102aabb84:	mov	x3, xzr
102aabb88:	b	0x102aabb94
102aabb8c:	mov	x4, xzr
102aabb90:	mov	x3, xzr
102aabb94:	str	x3, [sp, #0xf8]
102aabb98:	str	x4, [sp, #0x88]
102aabb9c:	cbz	x1, 0x102aabd5c
102aabba0:	str	x1, [sp, #0x60]
102aabba4:	str	x0, [sp, #0xd0]
102aabba8:	orr	x0, xzr, #0x20
102aabbac:	adrp	x1, 21760 ; 0x107fab000
102aabbb0:	add	x1, x1, #0xb88
102aabbb4:	orr	x2, xzr, #0x1
102aabbb8:	bl	0x100022410
102aabbbc:	str	x0, [sp, #0x118]
102aabbc0:	ldr	x0, [sp, #0xd0]
102aabbc4:	ldr	x1, [sp, #0x60]
102aabbc8:	bl	0x100086fc0
102aabbcc:	adrp	x3, 22865 ; 0x1083fc000
102aabbd0:	add	x3, x3, #0xdc8
102aabbd4:	ldr	x4, [sp, #0x118]
102aabbd8:	str	x3, [x4]
102aabbdc:	adrp	x27, 38919 ; 0x10c2b2000
102aabbe0:	ldr	w3, [x27, #0x360]
102aabbe4:	cbz	w3, 0x102aabbf4
102aabbe8:	ldr	x2, [x4, #0x8]
102aabbec:	bl	0x100091de0
102aabbf0:	stp	x0, x2, [x25]
102aabbf4:	str	x0, [x4, #0x8]
102aabbf8:	ldr	x0, [sp, #0x98]
102aabbfc:	ldr	x1, [sp, #0x50]
102aabc00:	bl	0x100086fc0
102aabc04:	adrp	x2, 22865 ; 0x1083fc000
102aabc08:	add	x2, x2, #0xdc8
102aabc0c:	ldr	x8, [sp, #0x118]
102aabc10:	str	x2, [x8, #0x10]
102aabc14:	adrp	x27, 38919 ; 0x10c2b2000
102aabc18:	ldr	w2, [x27, #0x360]
102aabc1c:	cbz	w2, 0x102aabc2c
102aabc20:	ldr	x11, [x8, #0x18]
102aabc24:	bl	0x100091de0
102aabc28:	stp	x0, x11, [x25]
102aabc2c:	str	x0, [x8, #0x18]
102aabc30:	ldp	x0, x1, [sp, #0x140]
102aabc34:	orr	x2, xzr, #0x1
102aabc38:	mov	x3, xzr
102aabc3c:	mov	x4, xzr
102aabc40:	mov	x5, xzr
102aabc44:	adrp	x6, 2758 ; 0x103571000
102aabc48:	add	x6, x6, #0x84b
102aabc4c:	mov	x7, #0x56
102aabc50:	orr	x9, xzr, #0x2
102aabc54:	mov	x10, x9
102aabc58:	bl	0x10025ade0
102aabc5c:	ldp	x0, x1, [sp, #0x138]
102aabc60:	ldr	x2, [sp, #0x148]
102aabc64:	ldr	x3, [sp, #0xd0]
102aabc68:	ldr	x4, [sp, #0x60]
102aabc6c:	ldr	x5, [sp, #0x98]
102aabc70:	ldr	x6, [sp, #0x50]
102aabc74:	ldr	x7, [sp, #0xf8]
102aabc78:	ldr	x8, [sp, #0x88]
102aabc7c:	bl	0x102aae6f0
102aabc80:	str	x1, [sp, #0x70]
102aabc84:	str	x2, [sp, #0xe0]
102aabc88:	cbnz	x1, 0x102aabce0
102aabc8c:	cbz	x0, 0x102aabce0
102aabc90:	ldr	x4, [x0, #0x8]
102aabc94:	cbz	x4, 0x102aabca0
102aabc98:	ldr	x4, [x4]
102aabc9c:	b	0x102aabca4
102aabca0:	mov	x4, xzr
102aabca4:	cmp	x4, #0x0
102aabca8:	b.le	0x102aabce0
102aabcac:	str	x0, [sp, #0xb0]
102aabcb0:	ldp	x2, x1, [sp, #0x98]
102aabcb4:	ldr	x3, [sp, #0x50]
102aabcb8:	bl	0x102aabf40
102aabcbc:	ldr	x0, [sp, #0x138]
102aabcc0:	ldr	x1, [sp, #0xb0]
102aabcc4:	bl	0x102aa9b10
102aabcc8:	ldr	x0, [sp, #0xb0]
102aabccc:	mov	x1, xzr
102aabcd0:	mov	x2, xzr
102aabcd4:	ldp	x29, x30, [sp, #-0x8]
102aabcd8:	add	sp, sp, #0x130
102aabcdc:	ret
102aabce0:	orr	x0, xzr, #0x10
102aabce4:	adrp	x1, 22943 ; 0x10844a000
102aabce8:	add	x1, x1, #0xaf0
102aabcec:	orr	x2, xzr, #0x1
102aabcf0:	bl	0x100021d10
102aabcf4:	ldr	x1, [sp, #0x70]
102aabcf8:	cbz	x1, 0x102aabd00
102aabcfc:	ldr	x1, [x1, #0x8]
102aabd00:	str	x1, [x0]
102aabd04:	adrp	x27, 38919 ; 0x10c2b2000
102aabd08:	ldr	w11, [x27, #0x360]
102aabd0c:	cbnz	w11, 0x102aabd18
102aabd10:	ldr	x11, [sp, #0xe0]
102aabd14:	b	0x102aabd24
102aabd18:	bl	0x100091dd0
102aabd1c:	ldr	x11, [sp, #0xe0]
102aabd20:	str	x11, [x25]
102aabd24:	str	x11, [x0, #0x8]
102aabd28:	ldr	x1, [sp, #0x148]
102aabd2c:	orr	x2, xzr, #0x1
102aabd30:	orr	x3, xzr, #0x1
102aabd34:	mov	x4, xzr
102aabd38:	mov	x5, xzr
102aabd3c:	adrp	x6, 2741 ; 0x103560000
102aabd40:	add	x6, x6, #0xb91
102aabd44:	mov	x7, #0x4a
102aabd48:	mov	x8, x0
102aabd4c:	mov	x9, x2
102aabd50:	mov	x10, x2
102aabd54:	ldr	x0, [sp, #0x140]
102aabd58:	bl	0x10025ade0
102aabd5c:	ldr	x1, [sp, #0x140]
102aabd60:	ldr	x1, [x1, #0x28]
102aabd64:	ldr	x0, [sp, #0x148]
102aabd68:	blr	x1
102aabd6c:	cbnz	x0, 0x102aabed0
102aabd70:	ldr	x0, [sp, #0x138]
102aabd74:	bl	0x102aa9bd0
102aabd78:	cbz	x0, 0x102aabe40
102aabd7c:	ldr	x11, [x0, #0x8]
102aabd80:	cbz	x11, 0x102aabd8c
102aabd84:	ldr	x12, [x11]
102aabd88:	b	0x102aabd90
102aabd8c:	mov	x12, xzr
102aabd90:	cmp	x12, #0x0
102aabd94:	b.le	0x102aabe40
102aabd98:	str	x0, [sp, #0x100]
102aabd9c:	cbz	x11, 0x102aabda8
102aabda0:	ldr	x3, [x11]
102aabda4:	b	0x102aabdac
102aabda8:	mov	x3, xzr
102aabdac:	str	x3, [sp, #0x90]
102aabdb0:	orr	x0, xzr, #0x10
102aabdb4:	adrp	x1, 22943 ; 0x10844a000
102aabdb8:	add	x1, x1, #0xaf0
102aabdbc:	orr	x2, xzr, #0x1
102aabdc0:	bl	0x100021d10
102aabdc4:	str	x0, [sp, #0x120]
102aabdc8:	ldr	x0, [sp, #0x90]
102aabdcc:	bl	0x100086f50
102aabdd0:	adrp	x3, 22866 ; 0x1083fd000
102aabdd4:	add	x3, x3, #0x8
102aabdd8:	ldr	x8, [sp, #0x120]
102aabddc:	str	x3, [x8]
102aabde0:	adrp	x27, 38919 ; 0x10c2b2000
102aabde4:	ldr	w3, [x27, #0x360]
102aabde8:	cbz	w3, 0x102aabdf8
102aabdec:	ldr	x11, [x8, #0x8]
102aabdf0:	bl	0x100091de0
102aabdf4:	stp	x0, x11, [x25]
102aabdf8:	str	x0, [x8, #0x8]
102aabdfc:	ldp	x0, x1, [sp, #0x140]
102aabe00:	orr	x2, xzr, #0x1
102aabe04:	orr	x3, xzr, #0x1
102aabe08:	mov	x4, xzr
102aabe0c:	mov	x5, xzr
102aabe10:	adrp	x6, 2775 ; 0x103582000
102aabe14:	add	x6, x6, #0x984
102aabe18:	mov	x7, #0x6d
102aabe1c:	mov	x9, x2
102aabe20:	mov	x10, x2
102aabe24:	bl	0x10025ade0
102aabe28:	ldr	x0, [sp, #0x100]
102aabe2c:	mov	x1, xzr
102aabe30:	mov	x2, xzr
102aabe34:	ldp	x29, x30, [sp, #-0x8]
102aabe38:	add	sp, sp, #0x130
102aabe3c:	ret
102aabe40:	nop
102aabe44:	ldp	x0, x1, [sp, #0x140]
102aabe48:	orr	x2, xzr, #0x1
102aabe4c:	mov	x3, xzr
102aabe50:	mov	x4, xzr
102aabe54:	mov	x5, xzr
102aabe58:	adrp	x6, 2748 ; 0x103567000
102aabe5c:	add	x6, x6, #0x894
102aabe60:	mov	x7, #0x4e
102aabe64:	mov	x8, xzr
102aabe68:	mov	x9, xzr
102aabe6c:	mov	x10, xzr
102aabe70:	bl	0x10025ade0
102aabe74:	ldr	x11, [sp, #0x98]
102aabe78:	ldr	x12, [sp, #0x50]
102aabe7c:	stp	x11, x12, [sp, #0x108]
102aabe80:	ldr	x0, [sp, #0xf8]
102aabe84:	ldr	x1, [sp, #0x88]
102aabe88:	add	x2, sp, #0x108
102aabe8c:	orr	x3, xzr, #0x1
102aabe90:	mov	x4, x3
102aabe94:	bl	0x102aafc60
102aabe98:	cbnz	x1, 0x102aabec4
102aabe9c:	cbz	x0, 0x102aabec4
102aabea0:	str	x2, [sp, #0xd8]
102aabea4:	str	x1, [sp, #0x68]
102aabea8:	str	x0, [sp, #0xa8]
102aabeac:	ldp	x2, x1, [sp, #0x98]
102aabeb0:	ldr	x3, [sp, #0x50]
102aabeb4:	bl	0x102aabf40
102aabeb8:	ldr	x0, [sp, #0xa8]
102aabebc:	ldr	x1, [sp, #0x68]
102aabec0:	ldr	x2, [sp, #0xd8]
102aabec4:	ldp	x29, x30, [sp, #-0x8]
102aabec8:	add	sp, sp, #0x130
102aabecc:	ret
102aabed0:	mov	x2, x1
102aabed4:	mov	x1, x0
102aabed8:	mov	x0, xzr
102aabedc:	ldp	x29, x30, [sp, #-0x8]
102aabee0:	add	sp, sp, #0x130
102aabee4:	ret
102aabee8:	mov	x2, x1
102aabeec:	mov	x1, x0
102aabef0:	mov	x0, xzr
102aabef4:	ldp	x29, x30, [sp, #-0x8]
102aabef8:	add	sp, sp, #0x130
102aabefc:	ret
102aabf00:	mov	x2, x1
102aabf04:	mov	x1, x0
102aabf08:	mov	x0, xzr
102aabf0c:	ldp	x29, x30, [sp, #-0x8]
102aabf10:	add	sp, sp, #0x130
102aabf14:	ret
102aabf18:	stp	x0, x1, [sp, #0x8]
102aabf1c:	str	x2, [sp, #0x18]
102aabf20:	mov	x3, x30
102aabf24:	bl	0x10008fe50
102aabf28:	ldp	x0, x1, [sp, #0x8]
102aabf2c:	ldr	x2, [sp, #0x18]
102aabf30:	b	0x102aab7d0
102aabf34:	udf	#0x0
102aabf38:	udf	#0x0
102aabf3c:	udf	#0x0

# ====== 0x102aabf40  google3/third_party/jetski/gateway/gateway.applyConfiguredModelTiers ======
102aabf40:	ldr	x16, [x28, #0x10]
102aabf44:	sub	x17, sp, #0x30
102aabf48:	cmp	x17, x16
102aabf4c:	b.ls	0x102aac260
102aabf50:	str	x30, [sp, #-0xb0]!
102aabf54:	stur	x29, [sp, #-0x8]
102aabf58:	sub	x29, sp, #0x8
102aabf5c:	str	x2, [sp, #0xc8]
102aabf60:	cbz	x0, 0x102aac254
102aabf64:	cbz	x1, 0x102aac254
102aabf68:	ldr	x1, [x1, #0x20]
102aabf6c:	cbz	x1, 0x102aac254
102aabf70:	str	x0, [sp, #0xb8]
102aabf74:	str	x1, [sp, #0xa0]
102aabf78:	bl	0x102aac280
102aabf7c:	ldr	x4, [sp, #0xa0]
102aabf80:	ldr	x5, [x4, #0x38]
102aabf84:	cbz	x5, 0x102aabfdc
102aabf88:	ldr	x2, [sp, #0xb8]
102aabf8c:	ldr	x3, [x2, #0x100]
102aabf90:	cbnz	x3, 0x102aabfcc
102aabf94:	adrp	x0, 24906 ; 0x108bf5000
102aabf98:	add	x0, x0, #0xac0
102aabf9c:	bl	0x100021410
102aabfa0:	adrp	x27, 38919 ; 0x10c2b2000
102aabfa4:	ldr	w1, [x27, #0x360]
102aabfa8:	cbnz	w1, 0x102aabfb4
102aabfac:	ldr	x2, [sp, #0xb8]
102aabfb0:	b	0x102aabfc4
102aabfb4:	ldr	x2, [sp, #0xb8]
102aabfb8:	ldr	x3, [x2, #0x100]
102aabfbc:	bl	0x100091de0
102aabfc0:	stp	x0, x3, [x25]
102aabfc4:	str	x0, [x2, #0x100]
102aabfc8:	ldr	x4, [sp, #0xa0]
102aabfcc:	ldr	x0, [x4, #0x38]
102aabfd0:	ldr	x1, [x2, #0x100]
102aabfd4:	bl	0x10167ad00
102aabfd8:	ldr	x4, [sp, #0xa0]
102aabfdc:	ldr	x5, [x4, #0x38]
102aabfe0:	cbz	x5, 0x102aabfec
102aabfe4:	ldp	x5, x3, [x5]
102aabfe8:	b	0x102aabff4
102aabfec:	mov	x3, xzr
102aabff0:	mov	x5, xzr
102aabff4:	cbz	x3, 0x102aac248
102aabff8:	str	x3, [sp, #0x70]
102aabffc:	str	x5, [sp, #0x98]
102aac000:	cbnz	x5, 0x102aac014
102aac004:	mov	x0, xzr
102aac008:	mov	x1, xzr
102aac00c:	mov	x2, xzr
102aac010:	b	0x102aac070
102aac014:	adrp	x0, 38914 ; 0x10c2ae000
102aac018:	add	x0, x0, #0x780
102aac01c:	mov	x1, x3
102aac020:	mov	x2, xzr
102aac024:	adrp	x4, 22864 ; 0x1083fc000
102aac028:	add	x4, x4, #0xdc8
102aac02c:	bl	0x10008c680
102aac030:	str	x0, [sp, #0x90]
102aac034:	str	x1, [sp, #0x48]
102aac038:	str	x2, [sp, #0x68]
102aac03c:	adrp	x5, 22864 ; 0x1083fc000
102aac040:	add	x5, x5, #0xdc8
102aac044:	mov	x2, x1
102aac048:	ldr	x3, [sp, #0x98]
102aac04c:	ldr	x4, [sp, #0x70]
102aac050:	mov	x1, x0
102aac054:	mov	x0, x5
102aac058:	bl	0x100087cb0
102aac05c:	ldr	x3, [sp, #0x70]
102aac060:	ldr	x5, [sp, #0x98]
102aac064:	ldr	x0, [sp, #0x68]
102aac068:	ldr	x1, [sp, #0x48]
102aac06c:	ldr	x2, [sp, #0x90]
102aac070:	ldr	x6, [sp, #0xb8]
102aac074:	stp	x1, x0, [x6, #0x40]
102aac078:	adrp	x27, 38918 ; 0x10c2b2000
102aac07c:	ldr	w7, [x27, #0x360]
102aac080:	cbz	w7, 0x102aac090
102aac084:	ldr	x7, [x6, #0x38]
102aac088:	bl	0x100091de0
102aac08c:	stp	x2, x7, [x25]
102aac090:	str	x2, [x6, #0x38]
102aac094:	cbnz	x5, 0x102aac0a8
102aac098:	mov	x0, xzr
102aac09c:	mov	x1, xzr
102aac0a0:	mov	x2, xzr
102aac0a4:	b	0x102aac108
102aac0a8:	adrp	x0, 38914 ; 0x10c2ae000
102aac0ac:	add	x0, x0, #0x780
102aac0b0:	mov	x1, x3
102aac0b4:	mov	x2, xzr
102aac0b8:	adrp	x4, 22864 ; 0x1083fc000
102aac0bc:	add	x4, x4, #0xdc8
102aac0c0:	bl	0x10008c680
102aac0c4:	str	x0, [sp, #0x88]
102aac0c8:	str	x1, [sp, #0x40]
102aac0cc:	str	x2, [sp, #0x60]
102aac0d0:	adrp	x5, 22864 ; 0x1083fc000
102aac0d4:	add	x5, x5, #0xdc8
102aac0d8:	mov	x2, x1
102aac0dc:	ldr	x3, [sp, #0x98]
102aac0e0:	ldr	x4, [sp, #0x70]
102aac0e4:	mov	x1, x0
102aac0e8:	mov	x0, x5
102aac0ec:	bl	0x100087cb0
102aac0f0:	ldr	x3, [sp, #0x70]
102aac0f4:	ldr	x5, [sp, #0x98]
102aac0f8:	ldr	x6, [sp, #0xb8]
102aac0fc:	ldr	x0, [sp, #0x60]
102aac100:	ldr	x1, [sp, #0x40]
102aac104:	ldr	x2, [sp, #0x88]
102aac108:	stp	x1, x0, [x6, #0xb8]
102aac10c:	adrp	x27, 38918 ; 0x10c2b2000
102aac110:	ldr	w7, [x27, #0x360]
102aac114:	cbz	w7, 0x102aac124
102aac118:	ldr	x7, [x6, #0xb0]
102aac11c:	bl	0x100091de0
102aac120:	stp	x2, x7, [x25]
102aac124:	str	x2, [x6, #0xb0]
102aac128:	cbnz	x5, 0x102aac13c
102aac12c:	mov	x0, xzr
102aac130:	mov	x1, xzr
102aac134:	mov	x2, xzr
102aac138:	b	0x102aac19c
102aac13c:	adrp	x0, 38914 ; 0x10c2ae000
102aac140:	add	x0, x0, #0x780
102aac144:	mov	x1, x3
102aac148:	mov	x2, xzr
102aac14c:	adrp	x4, 22864 ; 0x1083fc000
102aac150:	add	x4, x4, #0xdc8
102aac154:	bl	0x10008c680
102aac158:	str	x0, [sp, #0x80]
102aac15c:	str	x1, [sp, #0x38]
102aac160:	str	x2, [sp, #0x58]
102aac164:	adrp	x5, 22864 ; 0x1083fc000
102aac168:	add	x5, x5, #0xdc8
102aac16c:	mov	x2, x1
102aac170:	ldr	x3, [sp, #0x98]
102aac174:	ldr	x4, [sp, #0x70]
102aac178:	mov	x1, x0
102aac17c:	mov	x0, x5
102aac180:	bl	0x100087cb0
102aac184:	ldr	x3, [sp, #0x70]
102aac188:	ldr	x5, [sp, #0x98]
102aac18c:	ldr	x6, [sp, #0xb8]
102aac190:	ldr	x0, [sp, #0x58]
102aac194:	ldr	x1, [sp, #0x38]
102aac198:	ldr	x2, [sp, #0x80]
102aac19c:	stp	x1, x0, [x6, #0xa0]
102aac1a0:	adrp	x27, 38918 ; 0x10c2b2000
102aac1a4:	ldr	w7, [x27, #0x360]
102aac1a8:	cbz	w7, 0x102aac1b8
102aac1ac:	ldr	x7, [x6, #0x98]
102aac1b0:	bl	0x100091de0
102aac1b4:	stp	x2, x7, [x25]
102aac1b8:	str	x2, [x6, #0x98]
102aac1bc:	cbnz	x5, 0x102aac1d0
102aac1c0:	mov	x0, xzr
102aac1c4:	mov	x1, xzr
102aac1c8:	mov	x2, xzr
102aac1cc:	b	0x102aac228
102aac1d0:	adrp	x0, 38914 ; 0x10c2ae000
102aac1d4:	add	x0, x0, #0x780
102aac1d8:	mov	x1, x3
102aac1dc:	mov	x2, xzr
102aac1e0:	adrp	x4, 22864 ; 0x1083fc000
102aac1e4:	add	x4, x4, #0xdc8
102aac1e8:	bl	0x10008c680
102aac1ec:	str	x0, [sp, #0x78]
102aac1f0:	str	x1, [sp, #0x30]
102aac1f4:	str	x2, [sp, #0x50]
102aac1f8:	adrp	x5, 22864 ; 0x1083fc000
102aac1fc:	add	x5, x5, #0xdc8
102aac200:	mov	x2, x1
102aac204:	ldr	x3, [sp, #0x98]
102aac208:	ldr	x4, [sp, #0x70]
102aac20c:	mov	x1, x0
102aac210:	mov	x0, x5
102aac214:	bl	0x100087cb0
102aac218:	ldr	x6, [sp, #0xb8]
102aac21c:	ldr	x0, [sp, #0x50]
102aac220:	ldr	x1, [sp, #0x30]
102aac224:	ldr	x2, [sp, #0x78]
102aac228:	stp	x1, x0, [x6, #0x88]
102aac22c:	adrp	x27, 38918 ; 0x10c2b2000
102aac230:	ldr	w0, [x27, #0x360]
102aac234:	cbz	w0, 0x102aac244
102aac238:	ldr	x0, [x6, #0x80]
102aac23c:	bl	0x100091de0
102aac240:	stp	x2, x0, [x25]
102aac244:	str	x2, [x6, #0x80]
102aac248:	ldur	x29, [sp, #-0x8]
102aac24c:	ldr	x30, [sp], #0xb0
102aac250:	ret
102aac254:	ldur	x29, [sp, #-0x8]
102aac258:	ldr	x30, [sp], #0xb0
102aac25c:	ret
102aac260:	stp	x0, x1, [sp, #0x8]
102aac264:	stp	x2, x3, [sp, #0x18]
102aac268:	mov	x3, x30
102aac26c:	bl	0x10008fe50
102aac270:	ldp	x0, x1, [sp, #0x8]
102aac274:	ldp	x2, x3, [sp, #0x18]
102aac278:	b	0x102aabf40
102aac27c:	udf	#0x0

# ====== 0x102aac280  google3/third_party/jetski/gateway/gateway.ensureConfiguredModelsInCatalog ======
102aac280:	ldr	x16, [x28, #0x10]
102aac284:	sub	x17, sp, #0x1d0
102aac288:	cmp	x17, x16
102aac28c:	b.ls	0x102aac8d8
102aac290:	sub	x20, sp, #0x250
102aac294:	stp	x29, x30, [x20, #-0x8]
102aac298:	mov	sp, x20
102aac29c:	sub	x29, sp, #0x8
102aac2a0:	str	x2, [sp, #0x268]
102aac2a4:	cbz	x0, 0x102aac560
102aac2a8:	cbz	x1, 0x102aac560
102aac2ac:	ldp	x5, x6, [x1, #0x28]
102aac2b0:	cbz	x6, 0x102aac2d0
102aac2b4:	add	x7, sp, #0x198
102aac2b8:	stp	xzr, xzr, [x7]
102aac2bc:	stp	xzr, xzr, [x7, #0x10]
102aac2c0:	stp	x5, x6, [sp, #0x198]
102aac2c4:	orr	x4, xzr, #0x1
102aac2c8:	orr	x5, xzr, #0x2
102aac2cc:	b	0x102aac2dc
102aac2d0:	mov	x4, xzr
102aac2d4:	mov	x5, xzr
102aac2d8:	mov	x7, xzr
102aac2dc:	str	x0, [sp, #0x258]
102aac2e0:	str	x3, [sp, #0x270]
102aac2e4:	str	x2, [sp, #0x268]
102aac2e8:	ldr	x6, [x1, #0x38]
102aac2ec:	cbz	x6, 0x102aac470
102aac2f0:	str	x1, [sp, #0x260]
102aac2f4:	ldp	x6, x8, [x6, #0x18]
102aac2f8:	add	x9, x4, x8
102aac2fc:	cmp	x5, x9
102aac300:	b.hs	0x102aac344
102aac304:	str	x6, [sp, #0x190]
102aac308:	str	x4, [sp, #0x78]
102aac30c:	str	x8, [sp, #0x98]
102aac310:	mov	x0, x7
102aac314:	mov	x1, x9
102aac318:	mov	x2, x5
102aac31c:	mov	x3, x8
102aac320:	adrp	x4, 22864 ; 0x1083fc000
102aac324:	add	x4, x4, #0xdc8
102aac328:	bl	0x10008c680
102aac32c:	ldr	x4, [sp, #0x78]
102aac330:	ldr	x6, [sp, #0x190]
102aac334:	ldr	x8, [sp, #0x98]
102aac338:	mov	x9, x1
102aac33c:	mov	x5, x2
102aac340:	mov	x7, x0
102aac344:	str	x9, [sp, #0x78]
102aac348:	str	x7, [sp, #0xe0]
102aac34c:	str	x5, [sp, #0x80]
102aac350:	sub	x2, x9, x4
102aac354:	sub	x5, x4, x5
102aac358:	and	x5, x4, x5, asr #63
102aac35c:	add	x1, x7, x5, lsl #4
102aac360:	adrp	x0, 22864 ; 0x1083fc000
102aac364:	add	x0, x0, #0xdc8
102aac368:	mov	x3, x6
102aac36c:	mov	x4, x8
102aac370:	bl	0x100087cb0
102aac374:	ldr	x5, [sp, #0x260]
102aac378:	ldr	x6, [x5, #0x38]
102aac37c:	ldp	x3, x4, [x6, #0x30]
102aac380:	ldr	x6, [sp, #0x78]
102aac384:	add	x1, x6, x4
102aac388:	ldr	x2, [sp, #0x80]
102aac38c:	cmp	x2, x1
102aac390:	b.lo	0x102aac39c
102aac394:	ldr	x0, [sp, #0xe0]
102aac398:	b	0x102aac3c4
102aac39c:	str	x4, [sp, #0x98]
102aac3a0:	str	x3, [sp, #0x190]
102aac3a4:	ldr	x0, [sp, #0xe0]
102aac3a8:	mov	x3, x4
102aac3ac:	adrp	x4, 22864 ; 0x1083fc000
102aac3b0:	add	x4, x4, #0xdc8
102aac3b4:	bl	0x10008c680
102aac3b8:	ldr	x3, [sp, #0x190]
102aac3bc:	ldr	x4, [sp, #0x98]
102aac3c0:	ldr	x6, [sp, #0x78]
102aac3c4:	stp	x1, x2, [sp, #0x78]
102aac3c8:	str	x0, [sp, #0xe0]
102aac3cc:	sub	x5, x1, x6
102aac3d0:	sub	x7, x6, x2
102aac3d4:	and	x6, x6, x7, asr #63
102aac3d8:	add	x1, x0, x6, lsl #4
102aac3dc:	adrp	x0, 22864 ; 0x1083fc000
102aac3e0:	add	x0, x0, #0xdc8
102aac3e4:	mov	x2, x5
102aac3e8:	bl	0x100087cb0
102aac3ec:	ldr	x5, [sp, #0x260]
102aac3f0:	ldr	x5, [x5, #0x38]
102aac3f4:	ldp	x3, x4, [x5]
102aac3f8:	ldr	x5, [sp, #0x78]
102aac3fc:	add	x1, x5, x4
102aac400:	ldr	x2, [sp, #0x80]
102aac404:	cmp	x2, x1
102aac408:	b.lo	0x102aac414
102aac40c:	ldr	x0, [sp, #0xe0]
102aac410:	b	0x102aac43c
102aac414:	str	x4, [sp, #0x98]
102aac418:	str	x3, [sp, #0x190]
102aac41c:	ldr	x0, [sp, #0xe0]
102aac420:	mov	x3, x4
102aac424:	adrp	x4, 22864 ; 0x1083fc000
102aac428:	add	x4, x4, #0xdc8
102aac42c:	bl	0x10008c680
102aac430:	ldr	x3, [sp, #0x190]
102aac434:	ldr	x4, [sp, #0x98]
102aac438:	ldr	x5, [sp, #0x78]
102aac43c:	str	x1, [sp, #0x78]
102aac440:	str	x0, [sp, #0xe0]
102aac444:	sub	x6, x1, x5
102aac448:	sub	x7, x5, x2
102aac44c:	and	x5, x5, x7, asr #63
102aac450:	add	x1, x0, x5, lsl #4
102aac454:	adrp	x0, 22864 ; 0x1083fc000
102aac458:	add	x0, x0, #0xdc8
102aac45c:	mov	x2, x6
102aac460:	bl	0x100087cb0
102aac464:	ldr	x0, [sp, #0x258]
102aac468:	ldr	x4, [sp, #0x78]
102aac46c:	ldr	x7, [sp, #0xe0]
102aac470:	cbz	x4, 0x102aac554
102aac474:	str	x7, [sp, #0xe0]
102aac478:	str	x4, [sp, #0x78]
102aac47c:	ldr	x5, [x0, #0x8]
102aac480:	cbnz	x5, 0x102aac4c4
102aac484:	adrp	x0, 22192 ; 0x10815c000
102aac488:	add	x0, x0, #0xd0
102aac48c:	mov	x1, x4
102aac490:	mov	x2, xzr
102aac494:	bl	0x100087710
102aac498:	adrp	x27, 38918 ; 0x10c2b2000
102aac49c:	ldr	w3, [x27, #0x360]
102aac4a0:	cbnz	w3, 0x102aac4ac
102aac4a4:	ldr	x3, [sp, #0x258]
102aac4a8:	b	0x102aac4bc
102aac4ac:	ldr	x3, [sp, #0x258]
102aac4b0:	ldr	x4, [x3, #0x8]
102aac4b4:	bl	0x100091de0
102aac4b8:	stp	x0, x4, [x25]
102aac4bc:	str	x0, [x3, #0x8]
102aac4c0:	mov	x0, x3
102aac4c4:	ldr	x5, [x0, #0x8]
102aac4c8:	cbz	x5, 0x102aac4d4
102aac4cc:	ldr	x1, [x5]
102aac4d0:	b	0x102aac4d8
102aac4d4:	mov	x1, xzr
102aac4d8:	add	x5, sp, #0x1b8
102aac4dc:	stp	xzr, xzr, [x5]
102aac4e0:	stp	xzr, xzr, [x5, #0x10]
102aac4e4:	stp	xzr, xzr, [x5, #0x20]
102aac4e8:	cmp	x1, #0x8
102aac4ec:	b.gt	0x102aac50c
102aac4f0:	add	x6, sp, #0xa0
102aac4f4:	stp	xzr, xzr, [x6]
102aac4f8:	stp	xzr, xzr, [x6, #0x10]
102aac4fc:	stp	xzr, xzr, [x6, #0x20]
102aac500:	mov	x8, #-0x7f7f7f7f7f7f7f80
102aac504:	str	x8, [sp, #0xa0]
102aac508:	str	x6, [sp, #0x1c8]
102aac50c:	adrp	x0, 22165 ; 0x108141000
102aac510:	add	x0, x0, #0xe30
102aac514:	mov	x2, x5
102aac518:	bl	0x100087710
102aac51c:	str	x0, [sp, #0xd0]
102aac520:	ldr	x3, [sp, #0x258]
102aac524:	ldr	x1, [x3, #0x8]
102aac528:	add	x2, sp, #0x1e8
102aac52c:	stp	xzr, xzr, [x2]
102aac530:	stp	xzr, xzr, [x2, #0x10]
102aac534:	stp	xzr, xzr, [x2, #0x20]
102aac538:	stp	xzr, xzr, [x2, #0x30]
102aac53c:	stp	xzr, xzr, [x2, #0x40]
102aac540:	stp	xzr, xzr, [x2, #0x50]
102aac544:	adrp	x0, 22192 ; 0x10815c000
102aac548:	add	x0, x0, #0xd0
102aac54c:	bl	0x100025010
102aac550:	b	0x102aac574
102aac554:	ldp	x29, x30, [sp, #-0x8]
102aac558:	add	sp, sp, #0x250
102aac55c:	ret
102aac560:	ldp	x29, x30, [sp, #-0x8]
102aac564:	add	sp, sp, #0x250
102aac568:	ret
102aac56c:	add	x0, sp, #0x1e8
102aac570:	bl	0x100025080
102aac574:	ldp	x3, x4, [sp, #0x1e8]
102aac578:	cbz	x3, 0x102aac5a4
102aac57c:	ldr	x3, [x4]
102aac580:	cbz	x3, 0x102aac56c
102aac584:	ldrsw	x2, [x3, #0x70]
102aac588:	adrp	x0, 22165 ; 0x108141000
102aac58c:	add	x0, x0, #0xe30
102aac590:	ldr	x1, [sp, #0xd0]
102aac594:	bl	0x100009690
102aac598:	orr	x3, xzr, #0x1
102aac59c:	strb	w3, [x0]
102aac5a0:	b	0x102aac56c
102aac5a4:	ldr	x2, [sp, #0xe0]
102aac5a8:	ldr	x0, [sp, #0x78]
102aac5ac:	b	0x102aac5c0
102aac5b0:	ldr	x3, [sp, #0x188]
102aac5b4:	add	x2, x3, #0x10
102aac5b8:	ldr	x3, [sp, #0x98]
102aac5bc:	sub	x0, x3, #0x1
102aac5c0:	cmp	x0, #0x0
102aac5c4:	b.le	0x102aac7dc
102aac5c8:	str	x0, [sp, #0x98]
102aac5cc:	str	x2, [sp, #0x188]
102aac5d0:	ldp	x0, x1, [x2]
102aac5d4:	bl	0x10167b570
102aac5d8:	str	x0, [sp, #0x180]
102aac5dc:	str	x1, [sp, #0x90]
102aac5e0:	cbnz	x1, 0x102aac5ec
102aac5e4:	orr	x4, xzr, #0x1
102aac5e8:	b	0x102aac620
102aac5ec:	ldr	x4, [sp, #0x258]
102aac5f0:	ldr	x4, [x4, #0x8]
102aac5f4:	mov	x2, x0
102aac5f8:	mov	x3, x1
102aac5fc:	adrp	x0, 22192 ; 0x10815c000
102aac600:	add	x0, x0, #0xd0
102aac604:	mov	x1, x4
102aac608:	bl	0x10000a840
102aac60c:	ldr	x4, [x0]
102aac610:	cmp	x4, #0x0
102aac614:	cset	x4, ne
102aac618:	ldr	x0, [sp, #0x180]
102aac61c:	ldr	x1, [sp, #0x90]
102aac620:	tbnz	w4, #0x0, 0x102aac5b0
102aac624:	add	x2, sp, #0xf0
102aac628:	stp	xzr, xzr, [x2]
102aac62c:	stp	xzr, xzr, [x2, #0x10]
102aac630:	stp	xzr, xzr, [x2, #0x20]
102aac634:	stp	xzr, xzr, [x2, #0x30]
102aac638:	stp	xzr, xzr, [x2, #0x40]
102aac63c:	stp	xzr, xzr, [x2, #0x50]
102aac640:	stp	xzr, xzr, [x2, #0x60]
102aac644:	stp	xzr, xzr, [x2, #0x70]
102aac648:	str	xzr, [x2, #0x80]
102aac64c:	stp	x0, x1, [sp, #0xf0]
102aac650:	bl	0x102aaca80
102aac654:	cbnz	x0, 0x102aac660
102aac658:	add	x0, sp, #0xf0
102aac65c:	bl	0x10167c1c0
102aac660:	ldr	x0, [sp, #0x180]
102aac664:	ldr	x1, [sp, #0x90]
102aac668:	ldr	x2, [sp, #0x268]
102aac66c:	ldr	x3, [sp, #0x270]
102aac670:	add	x4, sp, #0xf0
102aac674:	bl	0x1021e0790
102aac678:	str	x0, [sp, #0x178]
102aac67c:	tbz	w1, #0x0, 0x102aac6ac
102aac680:	cbz	x0, 0x102aac68c
102aac684:	ldrsw	x2, [x0, #0x70]
102aac688:	b	0x102aac690
102aac68c:	mov	x2, xzr
102aac690:	adrp	x0, 22165 ; 0x108141000
102aac694:	add	x0, x0, #0xe30
102aac698:	ldr	x1, [sp, #0xd0]
102aac69c:	bl	0x100009180
102aac6a0:	ldrb	w3, [x0]
102aac6a4:	ldr	x0, [sp, #0x178]
102aac6a8:	b	0x102aac6b0
102aac6ac:	orr	x3, xzr, #0x1
102aac6b0:	tbz	w3, #0x0, 0x102aac738
102aac6b4:	mov	x0, xzr
102aac6b8:	ldr	x1, [sp, #0x180]
102aac6bc:	ldr	x2, [sp, #0x90]
102aac6c0:	bl	0x10006c490
102aac6c4:	bl	0x10014d4a0
102aac6c8:	and	x3, x0, #0x1f
102aac6cc:	str	x3, [sp, #0x68]
102aac6d0:	mov	x0, xzr
102aac6d4:	b	0x102aac6e0
102aac6d8:	add	x0, x4, #0x1
102aac6dc:	ldr	x3, [sp, #0x68]
102aac6e0:	cmp	x0, #0x20
102aac6e4:	b.ge	0x102aac72c
102aac6e8:	str	x0, [sp, #0x88]
102aac6ec:	add	x3, x0, x3
102aac6f0:	and	x3, x3, #0x1f
102aac6f4:	add	x2, x3, #0x536
102aac6f8:	str	w2, [sp, #0x5c]
102aac6fc:	adrp	x0, 22165 ; 0x108141000
102aac700:	add	x0, x0, #0xe30
102aac704:	ldr	x1, [sp, #0xd0]
102aac708:	bl	0x100009180
102aac70c:	ldrb	w3, [x0]
102aac710:	ldr	x4, [sp, #0x88]
102aac714:	cmp	x4, #0x20
102aac718:	tbnz	w3, #0x0, 0x102aac6d8
102aac71c:	ldrsw	x3, [sp, #0x5c]
102aac720:	ldr	x4, [sp, #0x178]
102aac724:	str	w3, [x4, #0x70]
102aac728:	b	0x102aac730
102aac72c:	ldr	x4, [sp, #0x178]
102aac730:	b.ge	0x102aac5b0
102aac734:	mov	x0, x4
102aac738:	cbz	x0, 0x102aac744
102aac73c:	ldrsw	x2, [x0, #0x70]
102aac740:	b	0x102aac748
102aac744:	mov	x2, xzr
102aac748:	adrp	x0, 22165 ; 0x108141000
102aac74c:	add	x0, x0, #0xe30
102aac750:	ldr	x1, [sp, #0xd0]
102aac754:	bl	0x100009690
102aac758:	orr	x3, xzr, #0x1
102aac75c:	strb	w3, [x0]
102aac760:	ldr	x3, [sp, #0x258]
102aac764:	ldr	x1, [x3, #0x8]
102aac768:	adrp	x0, 22192 ; 0x10815c000
102aac76c:	add	x0, x0, #0xd0
102aac770:	ldr	x2, [sp, #0x180]
102aac774:	ldr	x3, [sp, #0x90]
102aac778:	bl	0x10000ad40
102aac77c:	adrp	x27, 38918 ; 0x10c2b2000
102aac780:	ldr	w3, [x27, #0x360]
102aac784:	cbnz	w3, 0x102aac790
102aac788:	ldr	x6, [sp, #0x178]
102aac78c:	b	0x102aac7a0
102aac790:	ldr	x5, [x0]
102aac794:	bl	0x100091de0
102aac798:	ldr	x6, [sp, #0x178]
102aac79c:	stp	x6, x5, [x25]
102aac7a0:	str	x6, [x0]
102aac7a4:	ldr	x5, [sp, #0x258]
102aac7a8:	ldp	x6, x7, [x5, #0x20]
102aac7ac:	cbz	x7, 0x102aac5b0
102aac7b0:	ldr	x6, [x6]
102aac7b4:	ldp	x6, x7, [x6, #0x18]
102aac7b8:	cbz	x7, 0x102aac5b0
102aac7bc:	ldr	x6, [x6]
102aac7c0:	str	x6, [sp, #0xe8]
102aac7c4:	ldp	x0, x7, [x6, #0x18]
102aac7c8:	str	x0, [sp, #0xd8]
102aac7cc:	str	x7, [sp, #0x70]
102aac7d0:	mov	x8, xzr
102aac7d4:	ldr	x2, [sp, #0x90]
102aac7d8:	b	0x102aac7ec
102aac7dc:	ldp	x29, x30, [sp, #-0x8]
102aac7e0:	add	sp, sp, #0x250
102aac7e4:	ret
102aac7e8:	add	x8, x8, #0x1
102aac7ec:	cmp	x8, x7
102aac7f0:	b.ge	0x102aac844
102aac7f4:	add	x9, x0, x8, lsl #4
102aac7f8:	ldp	x1, x9, [x9]
102aac7fc:	cmp	x2, x9
102aac800:	b.ne	0x102aac7e8
102aac804:	str	x8, [sp, #0x60]
102aac808:	ldr	x0, [sp, #0x180]
102aac80c:	bl	0x10000c320
102aac810:	tbnz	w0, #0x0, 0x102aac82c
102aac814:	ldr	x0, [sp, #0xd8]
102aac818:	ldr	x2, [sp, #0x90]
102aac81c:	ldr	x6, [sp, #0xe8]
102aac820:	ldr	x7, [sp, #0x70]
102aac824:	ldr	x8, [sp, #0x60]
102aac828:	b	0x102aac7e8
102aac82c:	ldr	x0, [sp, #0xd8]
102aac830:	ldr	x2, [sp, #0x90]
102aac834:	ldr	x6, [sp, #0xe8]
102aac838:	ldr	x7, [sp, #0x70]
102aac83c:	ldr	x1, [sp, #0x60]
102aac840:	b	0x102aac848
102aac844:	mov	x1, #-0x1
102aac848:	tbz	x1, #0x3f, 0x102aac5b0
102aac84c:	ldr	x8, [x6, #0x28]
102aac850:	add	x1, x7, #0x1
102aac854:	cmp	x8, x1
102aac858:	b.hs	0x102aac89c
102aac85c:	mov	x2, x8
102aac860:	orr	x3, xzr, #0x1
102aac864:	adrp	x4, 22864 ; 0x1083fc000
102aac868:	add	x4, x4, #0xdc8
102aac86c:	bl	0x10008c680
102aac870:	ldr	x5, [sp, #0xe8]
102aac874:	str	x2, [x5, #0x28]
102aac878:	adrp	x27, 38918 ; 0x10c2b2000
102aac87c:	ldr	w6, [x27, #0x360]
102aac880:	cbz	w6, 0x102aac890
102aac884:	ldr	x2, [x5, #0x18]
102aac888:	bl	0x100091de0
102aac88c:	stp	x0, x2, [x25]
102aac890:	str	x0, [x5, #0x18]
102aac894:	ldr	x2, [sp, #0x90]
102aac898:	mov	x6, x5
102aac89c:	str	x1, [x6, #0x20]
102aac8a0:	sub	x3, x1, #0x1
102aac8a4:	add	x3, x0, x3, lsl #4
102aac8a8:	str	x2, [x3, #0x8]
102aac8ac:	adrp	x27, 38918 ; 0x10c2b2000
102aac8b0:	ldr	w2, [x27, #0x360]
102aac8b4:	cbnz	w2, 0x102aac8c0
102aac8b8:	ldr	x4, [sp, #0x180]
102aac8bc:	b	0x102aac8d0
102aac8c0:	ldr	x2, [x3]
102aac8c4:	bl	0x100091de0
102aac8c8:	ldr	x4, [sp, #0x180]
102aac8cc:	stp	x4, x2, [x25]
102aac8d0:	str	x4, [x3]
102aac8d4:	b	0x102aac5b0
102aac8d8:	stp	x0, x1, [sp, #0x8]
102aac8dc:	stp	x2, x3, [sp, #0x18]
102aac8e0:	mov	x3, x30
102aac8e4:	bl	0x10008fe50
102aac8e8:	ldp	x0, x1, [sp, #0x8]
102aac8ec:	ldp	x2, x3, [sp, #0x18]
102aac8f0:	b	0x102aac280
102aac8f4:	udf	#0x0
102aac8f8:	udf	#0x0
102aac8fc:	udf	#0x0

# ====== 0x102aac900  google3/third_party/jetski/gateway/gateway.withFamilyDefaults ======
102aac900:	ldr	x16, [x28, #0x10]
102aac904:	cmp	sp, x16
102aac908:	b.ls	0x102aaca0c
102aac90c:	str	x30, [sp, #-0x60]!
102aac910:	stur	x29, [sp, #-0x8]
102aac914:	sub	x29, sp, #0x8
102aac918:	str	x0, [sp, #0x68]
102aac91c:	cbz	x0, 0x102aac99c
102aac920:	cbnz	x1, 0x102aac938
102aac924:	mov	x2, xzr
102aac928:	adrp	x3, 38914 ; 0x10c2ae000
102aac92c:	add	x3, x3, #0x780
102aac930:	mov	x4, xzr
102aac934:	b	0x102aac96c
102aac938:	stp	x0, x1, [sp, #0x68]
102aac93c:	adrp	x0, 38914 ; 0x10c2ae000
102aac940:	add	x0, x0, #0x780
102aac944:	mov	x2, xzr
102aac948:	mov	x3, x1
102aac94c:	adrp	x4, 25411 ; 0x108def000
102aac950:	add	x4, x4, #0x8f0
102aac954:	bl	0x10008c680
102aac958:	mov	x3, x0
102aac95c:	mov	x4, x2
102aac960:	ldr	x0, [sp, #0x68]
102aac964:	mov	x2, x1
102aac968:	ldr	x1, [sp, #0x70]
102aac96c:	str	x3, [sp, #0x48]
102aac970:	stp	x2, x4, [sp, #0x30]
102aac974:	adrp	x5, 25411 ; 0x108def000
102aac978:	add	x5, x5, #0x8f0
102aac97c:	mov	x4, x1
102aac980:	mov	x1, x3
102aac984:	mov	x3, x0
102aac988:	mov	x0, x5
102aac98c:	bl	0x100087cb0
102aac990:	ldr	x0, [sp, #0x48]
102aac994:	ldp	x1, x2, [sp, #0x30]
102aac998:	b	0x102aac9a8
102aac99c:	mov	x0, xzr
102aac9a0:	mov	x1, xzr
102aac9a4:	mov	x2, xzr
102aac9a8:	str	x0, [sp, #0x48]
102aac9ac:	stp	x1, x2, [sp, #0x30]
102aac9b0:	mov	x3, xzr
102aac9b4:	b	0x102aac9c8
102aac9b8:	ldr	x4, [sp, #0x40]
102aac9bc:	add	x3, x4, #0x1
102aac9c0:	ldr	x0, [sp, #0x48]
102aac9c4:	ldr	x1, [sp, #0x30]
102aac9c8:	cmp	x3, x1
102aac9cc:	b.ge	0x102aac9fc
102aac9d0:	str	x3, [sp, #0x40]
102aac9d4:	add	x2, x3, x3, lsl #4
102aac9d8:	add	x3, x0, x2, lsl #3
102aac9dc:	str	x3, [sp, #0x50]
102aac9e0:	ldr	x0, [x0, x2, lsl #3]
102aac9e4:	ldr	x1, [x3, #0x8]
102aac9e8:	bl	0x102aaca80
102aac9ec:	cbnz	x0, 0x102aac9b8
102aac9f0:	ldr	x0, [sp, #0x50]
102aac9f4:	bl	0x10167c1c0
102aac9f8:	b	0x102aac9b8
102aac9fc:	ldr	x2, [sp, #0x38]
102aaca00:	ldur	x29, [sp, #-0x8]
102aaca04:	ldr	x30, [sp], #0x60
102aaca08:	ret
102aaca0c:	stp	x0, x1, [sp, #0x8]
102aaca10:	str	x2, [sp, #0x18]
102aaca14:	mov	x3, x30
102aaca18:	bl	0x10008fe50
102aaca1c:	ldp	x0, x1, [sp, #0x8]
102aaca20:	ldr	x2, [sp, #0x18]
102aaca24:	b	0x102aac900
102aaca28:	udf	#0x0
102aaca2c:	udf	#0x0

# ====== 0x102aaca30  google3/third_party/jetski/gateway/gateway.(*AuthProvider).AdminFileSetsModels ======
102aaca30:	ldr	x16, [x28, #0x10]
102aaca34:	cmp	sp, x16
102aaca38:	b.ls	0x102aaca68
102aaca3c:	str	x30, [sp, #-0x20]!
102aaca40:	stur	x29, [sp, #-0x8]
102aaca44:	sub	x29, sp, #0x8
102aaca48:	bl	0x102aa9a10
102aaca4c:	cbz	x0, 0x102aaca58
102aaca50:	ldrb	w0, [x0, #0x48]
102aaca54:	b	0x102aaca5c
102aaca58:	mov	x0, xzr
102aaca5c:	ldur	x29, [sp, #-0x8]
102aaca60:	ldr	x30, [sp], #0x20
102aaca64:	ret
102aaca68:	str	x0, [sp, #0x8]
102aaca6c:	mov	x3, x30
102aaca70:	bl	0x10008fe50
102aaca74:	ldr	x0, [sp, #0x8]
102aaca78:	b	0x102aaca30
102aaca7c:	udf	#0x0

# ====== 0x102aaca80  google3/third_party/jetski/gateway/gateway.findKnownModelInfo ======
102aaca80:	ldr	x16, [x28, #0x10]
102aaca84:	cmp	sp, x16
102aaca88:	b.ls	0x102aacb00
102aaca8c:	str	x30, [sp, #-0x20]!
102aaca90:	stur	x29, [sp, #-0x8]
102aaca94:	sub	x29, sp, #0x8
102aaca98:	str	x0, [sp, #0x28]
102aaca9c:	bl	0x100132910
102aacaa0:	nop
102aacaa4:	cmp	x1, #0x7
102aacaa8:	b.lt	0x102aacaf0
102aacaac:	ldrsw	x2, [x0]
102aacab0:	ldursw	x3, [x0, #0x3]
102aacab4:	mov	x4, #0x6c65
102aacab8:	movk	x4, #0x2f73, lsl #16
102aacabc:	cmp	w3, w4
102aacac0:	cset	x3, eq
102aacac4:	mov	x4, #0x6f6d
102aacac8:	movk	x4, #0x6564, lsl #16
102aacacc:	cmp	w2, w4
102aacad0:	cset	x2, eq
102aacad4:	and	x2, x2, x3
102aacad8:	tbz	w2, #0x0, 0x102aacaf0
102aacadc:	sub	x1, x1, #0x7
102aacae0:	neg	x2, x1
102aacae4:	asr	x2, x2, #63
102aacae8:	and	x2, x2, #0x7
102aacaec:	add	x0, x0, x2
102aacaf0:	bl	0x101dac620
102aacaf4:	ldur	x29, [sp, #-0x8]
102aacaf8:	ldr	x30, [sp], #0x20
102aacafc:	ret
102aacb00:	stp	x0, x1, [sp, #0x8]
102aacb04:	mov	x3, x30
102aacb08:	bl	0x10008fe50
102aacb0c:	ldp	x0, x1, [sp, #0x8]
102aacb10:	b	0x102aaca80
102aacb14:	udf	#0x0
102aacb18:	udf	#0x0
102aacb1c:	udf	#0x0

# ====== 0x102aacb20  google3/third_party/jetski/gateway/gateway.buildResponseFromAdminModelList ======
102aacb20:	ldr	x16, [x28, #0x10]
102aacb24:	sub	x17, sp, #0x370
102aacb28:	cmp	x17, x16
102aacb2c:	b.ls	0x102aadc38
102aacb30:	sub	x20, sp, #0x3f0
102aacb34:	stp	x29, x30, [x20, #-0x8]
102aacb38:	mov	sp, x20
102aacb3c:	sub	x29, sp, #0x8
102aacb40:	str	x0, [sp, #0x3f8]
102aacb44:	str	x3, [sp, #0x410]
102aacb48:	str	x5, [sp, #0x420]
102aacb4c:	cbz	x6, 0x102aacb58
102aacb50:	ldp	x5, x6, [x5]
102aacb54:	b	0x102aacb60
102aacb58:	mov	x6, xzr
102aacb5c:	mov	x5, xzr
102aacb60:	cbz	x1, 0x102aacc5c
102aacb64:	str	x4, [sp, #0x418]
102aacb68:	str	x0, [sp, #0x3f8]
102aacb6c:	str	x1, [sp, #0x400]
102aacb70:	str	x6, [sp, #0x78]
102aacb74:	str	x5, [sp, #0x160]
102aacb78:	str	x3, [sp, #0x410]
102aacb7c:	adrp	x0, 22192 ; 0x10815c000
102aacb80:	add	x0, x0, #0xd0
102aacb84:	mov	x2, xzr
102aacb88:	bl	0x100087710
102aacb8c:	str	x0, [sp, #0x178]
102aacb90:	add	x3, sp, #0x3b8
102aacb94:	stp	xzr, xzr, [x3]
102aacb98:	stp	xzr, xzr, [x3, #0x10]
102aacb9c:	stp	xzr, xzr, [x3, #0x20]
102aacba0:	add	x3, sp, #0x328
102aacba4:	stp	xzr, xzr, [x3]
102aacba8:	stp	xzr, xzr, [x3, #0x10]
102aacbac:	stp	xzr, xzr, [x3, #0x20]
102aacbb0:	stp	xzr, xzr, [x3, #0x30]
102aacbb4:	stp	xzr, xzr, [x3, #0x40]
102aacbb8:	stp	xzr, xzr, [x3, #0x50]
102aacbbc:	stp	xzr, xzr, [x3, #0x60]
102aacbc0:	stp	xzr, xzr, [x3, #0x70]
102aacbc4:	stp	xzr, xzr, [x3, #0x80]
102aacbc8:	mov	x4, #-0x7f7f7f7f7f7f7f80
102aacbcc:	str	x4, [sp, #0x328]
102aacbd0:	str	x3, [sp, #0x3c8]
102aacbd4:	bl	0x10008a8d0
102aacbd8:	str	x0, [sp, #0x3c0]
102aacbdc:	add	x3, sp, #0x2f8
102aacbe0:	stp	xzr, xzr, [x3]
102aacbe4:	stp	xzr, xzr, [x3, #0x10]
102aacbe8:	stp	xzr, xzr, [x3, #0x20]
102aacbec:	add	x3, sp, #0x118
102aacbf0:	stp	xzr, xzr, [x3]
102aacbf4:	stp	xzr, xzr, [x3, #0x10]
102aacbf8:	stp	xzr, xzr, [x3, #0x20]
102aacbfc:	mov	x4, #-0x7f7f7f7f7f7f7f80
102aacc00:	str	x4, [sp, #0x118]
102aacc04:	str	x3, [sp, #0x308]
102aacc08:	bl	0x10008a8d0
102aacc0c:	str	x0, [sp, #0x300]
102aacc10:	ldr	x3, [sp, #0x3f8]
102aacc14:	ldr	x0, [sp, #0x400]
102aacc18:	mov	x1, xzr
102aacc1c:	mov	x2, xzr
102aacc20:	mov	x4, xzr
102aacc24:	mov	x5, xzr
102aacc28:	mov	x6, xzr
102aacc2c:	mov	x7, xzr
102aacc30:	mov	x8, xzr
102aacc34:	mov	x9, xzr
102aacc38:	mov	x10, xzr
102aacc3c:	mov	x11, xzr
102aacc40:	mov	x12, xzr
102aacc44:	mov	x13, xzr
102aacc48:	mov	x14, xzr
102aacc4c:	mov	x15, xzr
102aacc50:	mov	x16, xzr
102aacc54:	mov	x17, xzr
102aacc58:	b	0x102aaccf0
102aacc5c:	orr	x0, xzr, #0x10
102aacc60:	adrp	x1, 23420 ; 0x108628000
102aacc64:	add	x1, x1, #0xa78
102aacc68:	orr	x2, xzr, #0x1
102aacc6c:	bl	0x100021d10
102aacc70:	adrp	x3, 2687 ; 0x10352b000
102aacc74:	add	x3, x3, #0x901
102aacc78:	orr	x4, xzr, #0x38
102aacc7c:	stp	x3, x4, [x0]
102aacc80:	adrp	x1, 25738 ; 0x108f36000
102aacc84:	add	x1, x1, #0xfe8
102aacc88:	mov	x2, x0
102aacc8c:	mov	x0, xzr
102aacc90:	ldp	x29, x30, [sp, #-0x8]
102aacc94:	add	sp, sp, #0x3f0
102aacc98:	ret
102aacc9c:	ldr	x19, [sp, #0x2f0]
102aacca0:	add	x19, x19, #0x88
102aacca4:	ldr	x20, [sp, #0x110]
102aacca8:	sub	x20, x20, #0x1
102aaccac:	mov	x16, x10
102aaccb0:	mov	x17, x12
102aaccb4:	mov	x10, x4
102aaccb8:	mov	x12, x0
102aaccbc:	mov	x0, x20
102aaccc0:	mov	x4, x13
102aaccc4:	mov	x13, x5
102aaccc8:	mov	x5, x2
102aacccc:	mov	x2, x11
102aaccd0:	mov	x11, x14
102aaccd4:	mov	x14, x8
102aaccd8:	mov	x8, x6
102aaccdc:	mov	x6, x3
102aacce0:	mov	x3, x19
102aacce4:	mov	x21, x1
102aacce8:	mov	x1, x9
102aaccec:	mov	x9, x21
102aaccf0:	stp	x2, x16, [sp, #0xb8]
102aaccf4:	str	x11, [sp, #0x190]
102aaccf8:	stp	x17, x4, [sp, #0xa0]
102aaccfc:	stp	x9, x5, [sp, #0xd8]
102aacd00:	str	x12, [sp, #0x1a0]
102aacd04:	str	x13, [sp, #0x170]
102aacd08:	stp	x10, x6, [sp, #0x88]
102aacd0c:	stp	x7, x8, [sp, #0xe8]
102aacd10:	str	x14, [sp, #0x1a8]
102aacd14:	str	x15, [sp, #0x180]
102aacd18:	str	x1, [sp, #0x98]
102aacd1c:	cmp	x0, #0x0
102aacd20:	b.le	0x102aad3c8
102aacd24:	str	x0, [sp, #0x110]
102aacd28:	str	x3, [sp, #0x2f0]
102aacd2c:	add	x2, sp, #0x238
102aacd30:	ldp	q16, q17, [x3]
102aacd34:	stp	q16, q17, [x2]
102aacd38:	ldp	q16, q17, [x3, #0x20]
102aacd3c:	stp	q16, q17, [x2, #0x20]
102aacd40:	ldp	q16, q17, [x3, #0x40]
102aacd44:	stp	q16, q17, [x2, #0x40]
102aacd48:	ldp	q16, q17, [x3, #0x60]
102aacd4c:	stp	q16, q17, [x2, #0x60]
102aacd50:	ldr	x25, [x3, #0x80]
102aacd54:	str	x25, [x2, #0x80]
102aacd58:	add	x27, sp, #0x238
102aacd5c:	ldp	x0, x1, [x27]
102aacd60:	add	x3, sp, #0x1b0
102aacd64:	ldp	q16, q17, [x2]
102aacd68:	stp	q16, q17, [x3]
102aacd6c:	ldp	q16, q17, [x2, #0x20]
102aacd70:	stp	q16, q17, [x3, #0x20]
102aacd74:	ldp	q16, q17, [x2, #0x40]
102aacd78:	stp	q16, q17, [x3, #0x40]
102aacd7c:	ldp	q16, q17, [x2, #0x60]
102aacd80:	stp	q16, q17, [x3, #0x60]
102aacd84:	ldr	x25, [x2, #0x80]
102aacd88:	str	x25, [x3, #0x80]
102aacd8c:	bl	0x100132910
102aacd90:	nop
102aacd94:	cmp	x1, #0x7
102aacd98:	b.lt	0x102aacde0
102aacd9c:	ldrsw	x5, [x0]
102aacda0:	ldursw	x6, [x0, #0x3]
102aacda4:	mov	x7, #0x6c65
102aacda8:	movk	x7, #0x2f73, lsl #16
102aacdac:	cmp	w6, w7
102aacdb0:	cset	x6, eq
102aacdb4:	mov	x7, #0x6f6d
102aacdb8:	movk	x7, #0x6564, lsl #16
102aacdbc:	cmp	w5, w7
102aacdc0:	cset	x5, eq
102aacdc4:	and	x5, x5, x6
102aacdc8:	tbz	w5, #0x0, 0x102aacde0
102aacdcc:	sub	x1, x1, #0x7
102aacdd0:	neg	x5, x1
102aacdd4:	asr	x5, x5, #63
102aacdd8:	and	x5, x5, #0x7
102aacddc:	add	x0, x0, x5
102aacde0:	str	x0, [sp, #0x150]
102aacde4:	str	x1, [sp, #0x68]
102aacde8:	cbnz	x1, 0x102aacdf4
102aacdec:	orr	x4, xzr, #0x1
102aacdf0:	b	0x102aace18
102aacdf4:	mov	x2, x0
102aacdf8:	mov	x3, x1
102aacdfc:	adrp	x0, 22195 ; 0x10815f000
102aace00:	add	x0, x0, #0x458
102aace04:	add	x1, sp, #0x3b8
102aace08:	bl	0x10000a840
102aace0c:	ldrb	w4, [x0]
102aace10:	ldr	x0, [sp, #0x150]
102aace14:	ldr	x1, [sp, #0x68]
102aace18:	tbz	w4, #0x0, 0x102aace50
102aace1c:	ldr	x9, [sp, #0x98]
102aace20:	ldp	x11, x10, [sp, #0xb8]
102aace24:	ldr	x12, [sp, #0xa0]
102aace28:	ldp	x7, x6, [sp, #0xe8]
102aace2c:	ldr	x13, [sp, #0xa8]
102aace30:	ldp	x4, x3, [sp, #0x88]
102aace34:	ldp	x1, x2, [sp, #0xd8]
102aace38:	ldr	x14, [sp, #0x190]
102aace3c:	ldr	x15, [sp, #0x180]
102aace40:	ldr	x8, [sp, #0x1a8]
102aace44:	ldr	x5, [sp, #0x170]
102aace48:	ldr	x0, [sp, #0x1a0]
102aace4c:	b	0x102aacc9c
102aace50:	ldr	x2, [sp, #0x160]
102aace54:	ldr	x3, [sp, #0x78]
102aace58:	add	x4, sp, #0x1b0
102aace5c:	bl	0x1021e0790
102aace60:	str	x0, [sp, #0x158]
102aace64:	strb	w1, [sp, #0x5b]
102aace68:	ldr	x0, [sp, #0x150]
102aace6c:	ldr	x1, [sp, #0x68]
102aace70:	bl	0x1021e0430
102aace74:	tbnz	w0, #0x0, 0x102aacec4
102aace78:	ldr	x0, [sp, #0x158]
102aace7c:	cbz	x0, 0x102aace88
102aace80:	ldrsw	x5, [x0, #0x70]
102aace84:	b	0x102aace8c
102aace88:	mov	x5, xzr
102aace8c:	cmp	w5, #0x3fd
102aace90:	b.eq	0x102aacec4
102aace94:	cbz	x0, 0x102aacea0
102aace98:	ldrsw	x5, [x0, #0x70]
102aace9c:	b	0x102aacea4
102aacea0:	mov	x5, xzr
102aacea4:	cmp	w5, #0x3f1
102aacea8:	b.eq	0x102aacec4
102aaceac:	cbz	x0, 0x102aaceb8
102aaceb0:	ldrsw	x5, [x0, #0x70]
102aaceb4:	b	0x102aacebc
102aaceb8:	mov	x5, xzr
102aacebc:	cmp	w5, #0x14c
102aacec0:	b.ne	0x102aacfcc
102aacec4:	ldr	x5, [sp, #0xb8]
102aacec8:	add	x1, x5, #0x1
102aacecc:	ldr	x2, [sp, #0xc0]
102aaced0:	cmp	x2, x1
102aaced4:	b.lo	0x102aacee0
102aaced8:	ldr	x3, [sp, #0x190]
102aacedc:	b	0x102aacef8
102aacee0:	ldr	x0, [sp, #0x190]
102aacee4:	orr	x3, xzr, #0x1
102aacee8:	adrp	x4, 22864 ; 0x1083fc000
102aaceec:	add	x4, x4, #0xdc8
102aacef0:	bl	0x10008c680
102aacef4:	mov	x3, x0
102aacef8:	str	x3, [sp, #0x190]
102aacefc:	stp	x1, x2, [sp, #0xb8]
102aacf00:	sub	x4, x1, #0x1
102aacf04:	add	x4, x3, x4, lsl #4
102aacf08:	ldr	x5, [sp, #0x68]
102aacf0c:	str	x5, [x4, #0x8]
102aacf10:	adrp	x27, 38918 ; 0x10c2b2000
102aacf14:	ldr	w6, [x27, #0x360]
102aacf18:	cbnz	w6, 0x102aacf24
102aacf1c:	ldr	x7, [sp, #0x150]
102aacf20:	b	0x102aacf34
102aacf24:	ldr	x6, [x4]
102aacf28:	bl	0x100091de0
102aacf2c:	ldr	x7, [sp, #0x150]
102aacf30:	stp	x7, x6, [x25]
102aacf34:	str	x7, [x4]
102aacf38:	adrp	x0, 22192 ; 0x10815c000
102aacf3c:	add	x0, x0, #0xd0
102aacf40:	ldr	x1, [sp, #0x178]
102aacf44:	mov	x2, x7
102aacf48:	mov	x3, x5
102aacf4c:	bl	0x10000ad40
102aacf50:	adrp	x27, 38918 ; 0x10c2b2000
102aacf54:	ldr	w4, [x27, #0x360]
102aacf58:	cbnz	w4, 0x102aacf64
102aacf5c:	ldr	x5, [sp, #0x158]
102aacf60:	b	0x102aacf74
102aacf64:	ldr	x4, [x0]
102aacf68:	bl	0x100091de0
102aacf6c:	ldr	x5, [sp, #0x158]
102aacf70:	stp	x5, x4, [x25]
102aacf74:	str	x5, [x0]
102aacf78:	adrp	x0, 22195 ; 0x10815f000
102aacf7c:	add	x0, x0, #0x458
102aacf80:	add	x1, sp, #0x3b8
102aacf84:	ldr	x2, [sp, #0x150]
102aacf88:	ldr	x3, [sp, #0x68]
102aacf8c:	bl	0x10000ad40
102aacf90:	orr	x2, xzr, #0x1
102aacf94:	strb	w2, [x0]
102aacf98:	ldr	x9, [sp, #0x98]
102aacf9c:	ldp	x11, x10, [sp, #0xb8]
102aacfa0:	ldr	x12, [sp, #0xa0]
102aacfa4:	ldp	x7, x6, [sp, #0xe8]
102aacfa8:	ldr	x13, [sp, #0xa8]
102aacfac:	ldp	x4, x3, [sp, #0x88]
102aacfb0:	ldp	x1, x2, [sp, #0xd8]
102aacfb4:	ldr	x14, [sp, #0x190]
102aacfb8:	ldr	x15, [sp, #0x180]
102aacfbc:	ldr	x8, [sp, #0x1a8]
102aacfc0:	ldr	x5, [sp, #0x170]
102aacfc4:	ldr	x0, [sp, #0x1a0]
102aacfc8:	b	0x102aacc9c
102aacfcc:	ldrb	w1, [sp, #0x5b]
102aacfd0:	tbz	w1, #0x0, 0x102aad000
102aacfd4:	cbz	x0, 0x102aacfe0
102aacfd8:	ldrsw	x2, [x0, #0x70]
102aacfdc:	b	0x102aacfe4
102aacfe0:	mov	x2, xzr
102aacfe4:	adrp	x0, 22165 ; 0x108141000
102aacfe8:	add	x0, x0, #0xe30
102aacfec:	add	x1, sp, #0x2f8
102aacff0:	bl	0x100009180
102aacff4:	ldrb	w3, [x0]
102aacff8:	ldr	x0, [sp, #0x158]
102aacffc:	b	0x102aad004
102aad000:	orr	x3, xzr, #0x1
102aad004:	tbz	w3, #0x0, 0x102aad0c8
102aad008:	mov	x0, xzr
102aad00c:	ldr	x1, [sp, #0x150]
102aad010:	ldr	x2, [sp, #0x68]
102aad014:	bl	0x10006c490
102aad018:	bl	0x10014d4a0
102aad01c:	and	x3, x0, #0x1f
102aad020:	str	x3, [sp, #0x80]
102aad024:	mov	x0, xzr
102aad028:	b	0x102aad034
102aad02c:	add	x0, x4, #0x1
102aad030:	ldr	x3, [sp, #0x80]
102aad034:	cmp	x0, #0x20
102aad038:	b.ge	0x102aad080
102aad03c:	str	x0, [sp, #0xd0]
102aad040:	add	x3, x0, x3
102aad044:	and	x3, x3, #0x1f
102aad048:	add	x2, x3, #0x536
102aad04c:	str	w2, [sp, #0x5c]
102aad050:	adrp	x0, 22164 ; 0x108141000
102aad054:	add	x0, x0, #0xe30
102aad058:	add	x1, sp, #0x2f8
102aad05c:	bl	0x100009180
102aad060:	ldrb	w3, [x0]
102aad064:	ldr	x4, [sp, #0xd0]
102aad068:	cmp	x4, #0x20
102aad06c:	tbnz	w3, #0x0, 0x102aad02c
102aad070:	ldrsw	x3, [sp, #0x5c]
102aad074:	ldr	x5, [sp, #0x158]
102aad078:	str	w3, [x5, #0x70]
102aad07c:	b	0x102aad084
102aad080:	ldr	x5, [sp, #0x158]
102aad084:	b.lt	0x102aad0c4
102aad088:	ldr	x3, [sp, #0x98]
102aad08c:	add	x1, x3, #0x1
102aad090:	mov	x9, x1
102aad094:	ldp	x11, x10, [sp, #0xb8]
102aad098:	ldr	x12, [sp, #0xa0]
102aad09c:	ldp	x7, x6, [sp, #0xe8]
102aad0a0:	ldr	x13, [sp, #0xa8]
102aad0a4:	ldp	x4, x3, [sp, #0x88]
102aad0a8:	ldp	x1, x2, [sp, #0xd8]
102aad0ac:	ldr	x14, [sp, #0x190]
102aad0b0:	ldr	x15, [sp, #0x180]
102aad0b4:	ldr	x8, [sp, #0x1a8]
102aad0b8:	ldr	x5, [sp, #0x170]
102aad0bc:	ldr	x0, [sp, #0x1a0]
102aad0c0:	b	0x102aacc9c
102aad0c4:	mov	x0, x5
102aad0c8:	cbz	x0, 0x102aad0d4
102aad0cc:	ldrsw	x2, [x0, #0x70]
102aad0d0:	b	0x102aad0d8
102aad0d4:	mov	x2, xzr
102aad0d8:	adrp	x0, 22164 ; 0x108141000
102aad0dc:	add	x0, x0, #0xe30
102aad0e0:	add	x1, sp, #0x2f8
102aad0e4:	bl	0x100009690
102aad0e8:	orr	x3, xzr, #0x1
102aad0ec:	strb	w3, [x0]
102aad0f0:	adrp	x0, 22194 ; 0x10815f000
102aad0f4:	add	x0, x0, #0x458
102aad0f8:	add	x1, sp, #0x3b8
102aad0fc:	ldr	x2, [sp, #0x150]
102aad100:	ldr	x3, [sp, #0x68]
102aad104:	bl	0x10000ad40
102aad108:	orr	x3, xzr, #0x1
102aad10c:	strb	w3, [x0]
102aad110:	adrp	x0, 22191 ; 0x10815c000
102aad114:	add	x0, x0, #0xd0
102aad118:	ldr	x1, [sp, #0x178]
102aad11c:	ldr	x2, [sp, #0x150]
102aad120:	ldr	x3, [sp, #0x68]
102aad124:	bl	0x10000ad40
102aad128:	adrp	x27, 38917 ; 0x10c2b2000
102aad12c:	ldr	w3, [x27, #0x360]
102aad130:	cbnz	w3, 0x102aad13c
102aad134:	ldr	x6, [sp, #0x158]
102aad138:	b	0x102aad14c
102aad13c:	ldr	x5, [x0]
102aad140:	bl	0x100091de0
102aad144:	ldr	x6, [sp, #0x158]
102aad148:	stp	x6, x5, [x25]
102aad14c:	str	x6, [x0]
102aad150:	ldr	x5, [sp, #0xa0]
102aad154:	add	x1, x5, #0x1
102aad158:	ldr	x2, [sp, #0xa8]
102aad15c:	cmp	x2, x1
102aad160:	b.lo	0x102aad16c
102aad164:	ldr	x0, [sp, #0x180]
102aad168:	b	0x102aad180
102aad16c:	ldr	x0, [sp, #0x180]
102aad170:	orr	x3, xzr, #0x1
102aad174:	adrp	x4, 22863 ; 0x1083fc000
102aad178:	add	x4, x4, #0xdc8
102aad17c:	bl	0x10008c680
102aad180:	str	x0, [sp, #0x180]
102aad184:	stp	x1, x2, [sp, #0xa0]
102aad188:	sub	x3, x1, #0x1
102aad18c:	add	x3, x0, x3, lsl #4
102aad190:	ldr	x4, [sp, #0x68]
102aad194:	str	x4, [x3, #0x8]
102aad198:	adrp	x27, 38917 ; 0x10c2b2000
102aad19c:	ldr	w5, [x27, #0x360]
102aad1a0:	cbnz	w5, 0x102aad1ac
102aad1a4:	ldr	x7, [sp, #0x150]
102aad1a8:	b	0x102aad1bc
102aad1ac:	ldr	x5, [x3]
102aad1b0:	bl	0x100091de0
102aad1b4:	ldr	x7, [sp, #0x150]
102aad1b8:	stp	x7, x5, [x25]
102aad1bc:	str	x7, [x3]
102aad1c0:	mov	x0, x7
102aad1c4:	mov	x1, x4
102aad1c8:	bl	0x100131420
102aad1cc:	str	x0, [sp, #0x188]
102aad1d0:	str	x1, [sp, #0xb0]
102aad1d4:	nop
102aad1d8:	adrp	x2, 2195 ; 0x103340000
102aad1dc:	add	x2, x2, #0x6d2
102aad1e0:	mov	x3, #0xa
102aad1e4:	bl	0x100012b50
102aad1e8:	tbz	x0, #0x3f, 0x102aad208
102aad1ec:	ldr	x0, [sp, #0x158]
102aad1f0:	cbz	x0, 0x102aad1fc
102aad1f4:	ldrsw	x5, [x0, #0x70]
102aad1f8:	b	0x102aad200
102aad1fc:	mov	x5, xzr
102aad200:	cmp	w5, #0x41a
102aad204:	b.ne	0x102aad294
102aad208:	ldr	x5, [sp, #0xe8]
102aad20c:	add	x1, x5, #0x1
102aad210:	ldr	x2, [sp, #0xf0]
102aad214:	cmp	x2, x1
102aad218:	b.lo	0x102aad224
102aad21c:	ldr	x0, [sp, #0x1a8]
102aad220:	b	0x102aad238
102aad224:	ldr	x0, [sp, #0x1a8]
102aad228:	orr	x3, xzr, #0x1
102aad22c:	adrp	x4, 22863 ; 0x1083fc000
102aad230:	add	x4, x4, #0xdc8
102aad234:	bl	0x10008c680
102aad238:	sub	x3, x1, #0x1
102aad23c:	add	x3, x0, x3, lsl #4
102aad240:	ldr	x5, [sp, #0x68]
102aad244:	str	x5, [x3, #0x8]
102aad248:	adrp	x27, 38917 ; 0x10c2b2000
102aad24c:	ldr	w5, [x27, #0x360]
102aad250:	cbnz	w5, 0x102aad25c
102aad254:	ldr	x6, [sp, #0x150]
102aad258:	b	0x102aad26c
102aad25c:	ldr	x5, [x3]
102aad260:	bl	0x100091de0
102aad264:	ldr	x6, [sp, #0x150]
102aad268:	stp	x6, x5, [x25]
102aad26c:	str	x6, [x3]
102aad270:	ldr	x3, [sp, #0x90]
102aad274:	mov	x6, x2
102aad278:	mov	x7, x1
102aad27c:	ldr	x4, [sp, #0x88]
102aad280:	ldr	x5, [sp, #0x170]
102aad284:	mov	x8, x0
102aad288:	ldp	x1, x2, [sp, #0xd8]
102aad28c:	ldr	x0, [sp, #0x1a0]
102aad290:	b	0x102aad3b0
102aad294:	nop
102aad298:	ldr	x0, [sp, #0x188]
102aad29c:	ldr	x1, [sp, #0xb0]
102aad2a0:	adrp	x2, 2095 ; 0x1032dc000
102aad2a4:	add	x2, x2, #0x421
102aad2a8:	mov	x3, #0x5
102aad2ac:	bl	0x100012b50
102aad2b0:	tbnz	x0, #0x3f, 0x102aad328
102aad2b4:	ldr	x5, [sp, #0xd8]
102aad2b8:	add	x1, x5, #0x1
102aad2bc:	ldr	x2, [sp, #0xe0]
102aad2c0:	cmp	x2, x1
102aad2c4:	b.lo	0x102aad2d0
102aad2c8:	ldr	x0, [sp, #0x1a0]
102aad2cc:	b	0x102aad2e4
102aad2d0:	ldr	x0, [sp, #0x1a0]
102aad2d4:	orr	x3, xzr, #0x1
102aad2d8:	adrp	x4, 22863 ; 0x1083fc000
102aad2dc:	add	x4, x4, #0xdc8
102aad2e0:	bl	0x10008c680
102aad2e4:	sub	x3, x1, #0x1
102aad2e8:	add	x3, x0, x3, lsl #4
102aad2ec:	ldr	x5, [sp, #0x68]
102aad2f0:	str	x5, [x3, #0x8]
102aad2f4:	adrp	x27, 38917 ; 0x10c2b2000
102aad2f8:	ldr	w5, [x27, #0x360]
102aad2fc:	cbnz	w5, 0x102aad308
102aad300:	ldr	x6, [sp, #0x150]
102aad304:	b	0x102aad318
102aad308:	ldr	x5, [x3]
102aad30c:	bl	0x100091de0
102aad310:	ldr	x6, [sp, #0x150]
102aad314:	stp	x6, x5, [x25]
102aad318:	str	x6, [x3]
102aad31c:	ldp	x4, x3, [sp, #0x88]
102aad320:	ldr	x5, [sp, #0x170]
102aad324:	b	0x102aad3a8
102aad328:	ldr	x5, [sp, #0x88]
102aad32c:	add	x1, x5, #0x1
102aad330:	ldr	x2, [sp, #0x90]
102aad334:	cmp	x2, x1
102aad338:	b.lo	0x102aad344
102aad33c:	ldr	x0, [sp, #0x170]
102aad340:	b	0x102aad358
102aad344:	ldr	x0, [sp, #0x170]
102aad348:	orr	x3, xzr, #0x1
102aad34c:	adrp	x4, 22863 ; 0x1083fc000
102aad350:	add	x4, x4, #0xdc8
102aad354:	bl	0x10008c680
102aad358:	sub	x3, x1, #0x1
102aad35c:	add	x3, x0, x3, lsl #4
102aad360:	ldr	x5, [sp, #0x68]
102aad364:	str	x5, [x3, #0x8]
102aad368:	adrp	x27, 38917 ; 0x10c2b2000
102aad36c:	ldr	w5, [x27, #0x360]
102aad370:	cbnz	w5, 0x102aad37c
102aad374:	ldr	x6, [sp, #0x150]
102aad378:	b	0x102aad38c
102aad37c:	ldr	x5, [x3]
102aad380:	bl	0x100091de0
102aad384:	ldr	x6, [sp, #0x150]
102aad388:	stp	x6, x5, [x25]
102aad38c:	str	x6, [x3]
102aad390:	mov	x3, x2
102aad394:	mov	x4, x1
102aad398:	ldr	x2, [sp, #0xe0]
102aad39c:	mov	x5, x0
102aad3a0:	ldr	x0, [sp, #0x1a0]
102aad3a4:	ldr	x1, [sp, #0xd8]
102aad3a8:	ldp	x7, x6, [sp, #0xe8]
102aad3ac:	ldr	x8, [sp, #0x1a8]
102aad3b0:	ldr	x9, [sp, #0x98]
102aad3b4:	ldp	x11, x10, [sp, #0xb8]
102aad3b8:	ldp	x12, x13, [sp, #0xa0]
102aad3bc:	ldr	x14, [sp, #0x190]
102aad3c0:	ldr	x15, [sp, #0x180]
102aad3c4:	b	0x102aacc9c
102aad3c8:	cmp	x1, #0x0
102aad3cc:	b.le	0x102aad478
102aad3d0:	orr	x0, xzr, #0x20
102aad3d4:	adrp	x1, 21758 ; 0x107fab000
102aad3d8:	add	x1, x1, #0xb88
102aad3dc:	orr	x2, xzr, #0x1
102aad3e0:	bl	0x100022410
102aad3e4:	str	x0, [sp, #0x2e8]
102aad3e8:	ldr	x0, [sp, #0x98]
102aad3ec:	bl	0x100086f50
102aad3f0:	adrp	x3, 22864 ; 0x1083fd000
102aad3f4:	add	x3, x3, #0x8
102aad3f8:	ldr	x8, [sp, #0x2e8]
102aad3fc:	str	x3, [x8]
102aad400:	adrp	x27, 38917 ; 0x10c2b2000
102aad404:	ldr	w4, [x27, #0x360]
102aad408:	cbz	w4, 0x102aad420
102aad40c:	ldr	x11, [x8, #0x8]
102aad410:	ldr	x12, [x8, #0x18]
102aad414:	bl	0x100091df0
102aad418:	stp	x0, x11, [x25]
102aad41c:	str	x12, [x25, #0x10]
102aad420:	stp	x0, x3, [x8, #0x8]
102aad424:	adrp	x11, 4660 ; 0x103ce1000
102aad428:	add	x11, x11, #0x840
102aad42c:	str	x11, [x8, #0x18]
102aad430:	nop
102aad434:	mov	x0, xzr
102aad438:	mov	x1, xzr
102aad43c:	orr	x2, xzr, #0x2
102aad440:	orr	x3, xzr, #0x1
102aad444:	mov	x4, xzr
102aad448:	mov	x5, xzr
102aad44c:	adrp	x6, 2783 ; 0x10358c000
102aad450:	add	x6, x6, #0x5f0
102aad454:	mov	x7, #0x7d
102aad458:	mov	x9, x2
102aad45c:	mov	x10, x2
102aad460:	bl	0x10025ade0
102aad464:	ldr	x2, [sp, #0xb8]
102aad468:	ldr	x4, [sp, #0xa8]
102aad46c:	ldr	x11, [sp, #0x190]
102aad470:	ldr	x15, [sp, #0x180]
102aad474:	ldr	x17, [sp, #0xa0]
102aad478:	cbnz	x17, 0x102aad530
102aad47c:	cbz	x2, 0x102aad4f0
102aad480:	cmp	x4, x2
102aad484:	b.lo	0x102aad490
102aad488:	mov	x0, x2
102aad48c:	b	0x102aad4c0
102aad490:	mov	x0, x15
102aad494:	mov	x1, x2
102aad498:	mov	x2, x4
102aad49c:	mov	x3, x1
102aad4a0:	adrp	x4, 22863 ; 0x1083fc000
102aad4a4:	add	x4, x4, #0xdc8
102aad4a8:	bl	0x10008c680
102aad4ac:	ldr	x11, [sp, #0x190]
102aad4b0:	mov	x15, x0
102aad4b4:	mov	x4, x2
102aad4b8:	ldr	x0, [sp, #0xb8]
102aad4bc:	mov	x2, x1
102aad4c0:	stp	x2, x4, [sp, #0xa0]
102aad4c4:	str	x15, [sp, #0x180]
102aad4c8:	mov	x1, x15
102aad4cc:	mov	x3, x11
102aad4d0:	mov	x4, x0
102aad4d4:	adrp	x0, 22863 ; 0x1083fc000
102aad4d8:	add	x0, x0, #0xdc8
102aad4dc:	bl	0x100087cb0
102aad4e0:	ldr	x17, [sp, #0xa0]
102aad4e4:	ldr	x15, [sp, #0x180]
102aad4e8:	ldr	x4, [sp, #0xa8]
102aad4ec:	b	0x102aad530
102aad4f0:	orr	x0, xzr, #0x10
102aad4f4:	adrp	x1, 23419 ; 0x108628000
102aad4f8:	add	x1, x1, #0xa78
102aad4fc:	orr	x2, xzr, #0x1
102aad500:	bl	0x100021d10
102aad504:	adrp	x3, 2671 ; 0x10351c000
102aad508:	add	x3, x3, #0x67a
102aad50c:	mov	x4, #0x34
102aad510:	stp	x3, x4, [x0]
102aad514:	adrp	x1, 25737 ; 0x108f36000
102aad518:	add	x1, x1, #0xfe8
102aad51c:	mov	x2, x0
102aad520:	mov	x0, xzr
102aad524:	ldp	x29, x30, [sp, #-0x8]
102aad528:	add	sp, sp, #0x3f0
102aad52c:	ret
102aad530:	str	x17, [sp, #0xa0]
102aad534:	str	x15, [sp, #0x180]
102aad538:	str	x4, [sp, #0xa8]
102aad53c:	ldr	x0, [sp, #0x410]
102aad540:	ldr	x1, [sp, #0x418]
102aad544:	bl	0x100132910
102aad548:	nop
102aad54c:	cmp	x1, #0x7
102aad550:	b.lt	0x102aad598
102aad554:	ldrsw	x3, [x0]
102aad558:	ldursw	x4, [x0, #0x3]
102aad55c:	mov	x5, #0x6f6d
102aad560:	movk	x5, #0x6564, lsl #16
102aad564:	cmp	w3, w5
102aad568:	cset	x3, eq
102aad56c:	mov	x5, #0x6c65
102aad570:	movk	x5, #0x2f73, lsl #16
102aad574:	cmp	w4, w5
102aad578:	cset	x4, eq
102aad57c:	and	x3, x4, x3
102aad580:	tbz	w3, #0x0, 0x102aad598
102aad584:	sub	x1, x1, #0x7
102aad588:	neg	x3, x1
102aad58c:	asr	x3, x3, #63
102aad590:	and	x3, x3, #0x7
102aad594:	add	x0, x0, x3
102aad598:	str	x1, [sp, #0x60]
102aad59c:	str	x0, [sp, #0x148]
102aad5a0:	mov	x3, xzr
102aad5a4:	ldr	x2, [sp, #0xa0]
102aad5a8:	ldr	x4, [sp, #0x180]
102aad5ac:	b	0x102aad5b4
102aad5b0:	add	x3, x3, #0x1
102aad5b4:	cmp	x3, x2
102aad5b8:	b.ge	0x102aad610
102aad5bc:	add	x5, x4, x3, lsl #4
102aad5c0:	ldp	x5, x6, [x5]
102aad5c4:	cmp	x1, x6
102aad5c8:	b.ne	0x102aad5b0
102aad5cc:	str	x3, [sp, #0x70]
102aad5d0:	mov	x2, x1
102aad5d4:	mov	x1, x5
102aad5d8:	bl	0x10000c320
102aad5dc:	tbnz	w0, #0x0, 0x102aad5f8
102aad5e0:	ldr	x0, [sp, #0x148]
102aad5e4:	ldr	x1, [sp, #0x60]
102aad5e8:	ldr	x2, [sp, #0xa0]
102aad5ec:	ldr	x3, [sp, #0x70]
102aad5f0:	ldr	x4, [sp, #0x180]
102aad5f4:	b	0x102aad5b0
102aad5f8:	ldr	x0, [sp, #0x148]
102aad5fc:	ldr	x1, [sp, #0x60]
102aad600:	ldr	x2, [sp, #0xa0]
102aad604:	ldr	x4, [sp, #0x180]
102aad608:	ldr	x3, [sp, #0x70]
102aad60c:	b	0x102aad614
102aad610:	mov	x3, #-0x1
102aad614:	tbz	x3, #0x3f, 0x102aad620
102aad618:	cbz	x2, 0x102aadc30
102aad61c:	ldp	x0, x1, [x4]
102aad620:	cbz	x2, 0x102aadc2c
102aad624:	str	x0, [sp, #0x2e0]
102aad628:	str	x1, [sp, #0x110]
102aad62c:	ldp	x3, x5, [x4]
102aad630:	cmp	x1, x5
102aad634:	b.ne	0x102aad64c
102aad638:	mov	x1, x3
102aad63c:	mov	x2, x5
102aad640:	bl	0x10000c320
102aad644:	tbnz	w0, #0x0, 0x102aad6a0
102aad648:	ldr	x2, [sp, #0xa0]
102aad64c:	adrp	x0, 22863 ; 0x1083fc000
102aad650:	add	x0, x0, #0xdc8
102aad654:	mov	x1, xzr
102aad658:	bl	0x10008c5b0
102aad65c:	ldr	x3, [sp, #0x110]
102aad660:	str	x3, [x0, #0x8]
102aad664:	adrp	x27, 38917 ; 0x10c2b2000
102aad668:	ldr	w4, [x27, #0x360]
102aad66c:	cbnz	w4, 0x102aad678
102aad670:	ldr	x1, [sp, #0x2e0]
102aad674:	b	0x102aad688
102aad678:	ldr	x5, [x0]
102aad67c:	bl	0x100091de0
102aad680:	ldr	x1, [sp, #0x2e0]
102aad684:	stp	x1, x5, [x25]
102aad688:	str	x1, [x0]
102aad68c:	ldr	x5, [sp, #0x180]
102aad690:	orr	x6, xzr, #0x1
102aad694:	ldr	x17, [sp, #0xa0]
102aad698:	mov	x2, x17
102aad69c:	b	0x102aadb3c
102aad6a0:	ldr	x0, [sp, #0x180]
102aad6a4:	ldp	x1, x2, [sp, #0xa0]
102aad6a8:	str	x1, [sp, #0xa0]
102aad6ac:	str	x0, [sp, #0x180]
102aad6b0:	str	x2, [sp, #0xa8]
102aad6b4:	ldr	x3, [sp, #0xd8]
102aad6b8:	cbnz	x3, 0x102aad728
102aad6bc:	ldr	x3, [sp, #0xe8]
102aad6c0:	cbz	x3, 0x102aad6d4
102aad6c4:	mov	x4, x3
102aad6c8:	ldr	x5, [sp, #0xf0]
102aad6cc:	ldr	x6, [sp, #0x1a8]
102aad6d0:	b	0x102aad734
102aad6d4:	orr	x0, xzr, #0x10
102aad6d8:	adrp	x1, 21757 ; 0x107faa000
102aad6dc:	add	x1, x1, #0x670
102aad6e0:	orr	x2, xzr, #0x1
102aad6e4:	bl	0x100021d10
102aad6e8:	ldr	x3, [sp, #0x110]
102aad6ec:	str	x3, [x0, #0x8]
102aad6f0:	adrp	x27, 38917 ; 0x10c2b2000
102aad6f4:	ldr	w4, [x27, #0x360]
102aad6f8:	cbnz	w4, 0x102aad704
102aad6fc:	ldr	x4, [sp, #0x2e0]
102aad700:	b	0x102aad710
102aad704:	bl	0x100091dd0
102aad708:	ldr	x4, [sp, #0x2e0]
102aad70c:	str	x4, [x25]
102aad710:	str	x4, [x0]
102aad714:	ldr	x4, [sp, #0xe8]
102aad718:	orr	x5, xzr, #0x1
102aad71c:	orr	x3, xzr, #0x1
102aad720:	mov	x6, x0
102aad724:	b	0x102aad734
102aad728:	ldr	x4, [sp, #0xe8]
102aad72c:	ldr	x6, [sp, #0x1a0]
102aad730:	ldr	x5, [sp, #0xe0]
102aad734:	str	x3, [sp, #0x108]
102aad738:	str	x6, [sp, #0x2d8]
102aad73c:	str	x5, [sp, #0x100]
102aad740:	ldr	x7, [sp, #0x88]
102aad744:	cbz	x7, 0x102aad754
102aad748:	ldr	x8, [sp, #0x170]
102aad74c:	ldr	x9, [sp, #0x90]
102aad750:	b	0x102aad7b0
102aad754:	orr	x0, xzr, #0x10
102aad758:	adrp	x1, 21757 ; 0x107faa000
102aad75c:	add	x1, x1, #0x670
102aad760:	orr	x2, xzr, #0x1
102aad764:	bl	0x100021d10
102aad768:	ldr	x3, [sp, #0x110]
102aad76c:	str	x3, [x0, #0x8]
102aad770:	adrp	x27, 38917 ; 0x10c2b2000
102aad774:	ldr	w3, [x27, #0x360]
102aad778:	cbnz	w3, 0x102aad784
102aad77c:	ldr	x3, [sp, #0x2e0]
102aad780:	b	0x102aad790
102aad784:	bl	0x100091dd0
102aad788:	ldr	x3, [sp, #0x2e0]
102aad78c:	str	x3, [x25]
102aad790:	str	x3, [x0]
102aad794:	ldr	x3, [sp, #0x108]
102aad798:	ldr	x4, [sp, #0xe8]
102aad79c:	ldr	x5, [sp, #0x100]
102aad7a0:	ldr	x6, [sp, #0x2d8]
102aad7a4:	mov	x8, x0
102aad7a8:	orr	x7, xzr, #0x1
102aad7ac:	orr	x9, xzr, #0x1
102aad7b0:	str	x8, [sp, #0x170]
102aad7b4:	stp	x7, x9, [sp, #0x88]
102aad7b8:	cbz	x4, 0x102aad7c8
102aad7bc:	ldr	x6, [sp, #0x1a8]
102aad7c0:	mov	x3, x4
102aad7c4:	ldr	x5, [sp, #0xf0]
102aad7c8:	stp	x3, x5, [sp, #0xe8]
102aad7cc:	str	x6, [sp, #0x1a8]
102aad7d0:	orr	x0, xzr, #0x40
102aad7d4:	adrp	x1, 24657 ; 0x108afe000
102aad7d8:	add	x1, x1, #0xf40
102aad7dc:	orr	x2, xzr, #0x1
102aad7e0:	bl	0x100022b20
102aad7e4:	adrp	x3, 2350 ; 0x1033db000
102aad7e8:	add	x3, x3, #0xf8d
102aad7ec:	mov	x4, #0x11
102aad7f0:	stp	x3, x4, [x0, #0x8]
102aad7f4:	ldp	x3, x4, [sp, #0xa0]
102aad7f8:	stp	x3, x4, [x0, #0x20]
102aad7fc:	adrp	x27, 38917 ; 0x10c2b2000
102aad800:	ldr	w3, [x27, #0x360]
102aad804:	cbnz	w3, 0x102aad810
102aad808:	ldr	x1, [sp, #0x180]
102aad80c:	b	0x102aad81c
102aad810:	bl	0x100091dd0
102aad814:	ldr	x1, [sp, #0x180]
102aad818:	str	x1, [x25]
102aad81c:	str	x0, [sp, #0x168]
102aad820:	str	x1, [x0, #0x18]
102aad824:	adrp	x0, 25537 ; 0x108e6e000
102aad828:	add	x0, x0, #0xab0
102aad82c:	bl	0x100021410
102aad830:	adrp	x27, 38917 ; 0x10c2b2000
102aad834:	ldr	w1, [x27, #0x360]
102aad838:	cbnz	w1, 0x102aad844
102aad83c:	ldr	x3, [sp, #0x178]
102aad840:	b	0x102aad850
102aad844:	bl	0x100091dd0
102aad848:	ldr	x3, [sp, #0x178]
102aad84c:	str	x3, [x25]
102aad850:	str	x0, [sp, #0x2d0]
102aad854:	str	x3, [x0, #0x8]
102aad858:	orr	x0, xzr, #0x8
102aad85c:	adrp	x1, 22944 ; 0x10844d000
102aad860:	add	x1, x1, #0x490
102aad864:	orr	x2, xzr, #0x1
102aad868:	bl	0x100021ac0
102aad86c:	str	x0, [sp, #0x2c8]
102aad870:	orr	x0, xzr, #0x40
102aad874:	adrp	x1, 24658 ; 0x108aff000
102aad878:	add	x1, x1, #0x18
102aad87c:	orr	x2, xzr, #0x1
102aad880:	bl	0x100022b20
102aad884:	str	x0, [sp, #0x2c0]
102aad888:	adrp	x3, 2220 ; 0x103359000
102aad88c:	add	x3, x3, #0x1f4
102aad890:	mov	x4, #0xb
102aad894:	stp	x3, x4, [x0, #0x8]
102aad898:	orr	x0, xzr, #0x8
102aad89c:	adrp	x1, 22944 ; 0x10844d000
102aad8a0:	add	x1, x1, #0x448
102aad8a4:	orr	x2, xzr, #0x1
102aad8a8:	bl	0x100021ac0
102aad8ac:	adrp	x27, 38917 ; 0x10c2b2000
102aad8b0:	ldr	w3, [x27, #0x360]
102aad8b4:	cbnz	w3, 0x102aad8cc
102aad8b8:	ldr	x3, [sp, #0x2d0]
102aad8bc:	ldr	x5, [sp, #0x2c8]
102aad8c0:	ldr	x7, [sp, #0x2c0]
102aad8c4:	ldr	x9, [sp, #0x168]
102aad8c8:	b	0x102aad8fc
102aad8cc:	ldr	x3, [sp, #0x2d0]
102aad8d0:	ldr	x4, [x3, #0x20]
102aad8d4:	ldr	x5, [sp, #0x2c8]
102aad8d8:	ldr	x6, [x5]
102aad8dc:	ldr	x7, [sp, #0x2c0]
102aad8e0:	ldr	x8, [x7, #0x18]
102aad8e4:	bl	0x100091e30
102aad8e8:	ldr	x9, [sp, #0x168]
102aad8ec:	stp	x9, x0, [x25]
102aad8f0:	stp	x8, x7, [x25, #0x10]
102aad8f4:	stp	x6, x5, [x25, #0x20]
102aad8f8:	str	x4, [x25, #0x30]
102aad8fc:	str	x9, [x0]
102aad900:	orr	x4, xzr, #0x1
102aad904:	str	x4, [x7, #0x28]
102aad908:	stp	x0, x4, [x7, #0x18]
102aad90c:	str	x7, [x5]
102aad910:	str	x4, [x3, #0x30]
102aad914:	stp	x5, x4, [x3, #0x20]
102aad918:	orr	x0, xzr, #0x10
102aad91c:	adrp	x1, 21757 ; 0x107faa000
102aad920:	add	x1, x1, #0x670
102aad924:	orr	x2, xzr, #0x1
102aad928:	bl	0x100021d10
102aad92c:	ldr	x1, [sp, #0xe8]
102aad930:	cbz	x1, 0x102aadb30
102aad934:	ldr	x3, [sp, #0x1a8]
102aad938:	ldp	x4, x5, [x3]
102aad93c:	str	x5, [x0, #0x8]
102aad940:	adrp	x27, 38917 ; 0x10c2b2000
102aad944:	ldr	w5, [x27, #0x360]
102aad948:	cbnz	w5, 0x102aad954
102aad94c:	ldr	x5, [sp, #0x2d0]
102aad950:	b	0x102aad968
102aad954:	ldr	x5, [sp, #0x2d0]
102aad958:	ldr	x6, [x5, #0x38]
102aad95c:	bl	0x100091df0
102aad960:	stp	x4, x0, [x25]
102aad964:	str	x6, [x25, #0x10]
102aad968:	str	x4, [x0]
102aad96c:	orr	x3, xzr, #0x1
102aad970:	str	x3, [x5, #0x48]
102aad974:	stp	x0, x3, [x5, #0x38]
102aad978:	orr	x0, xzr, #0x10
102aad97c:	adrp	x1, 21757 ; 0x107faa000
102aad980:	add	x1, x1, #0x670
102aad984:	orr	x2, xzr, #0x1
102aad988:	bl	0x100021d10
102aad98c:	ldr	x3, [sp, #0x1a8]
102aad990:	ldp	x4, x5, [x3]
102aad994:	str	x5, [x0, #0x8]
102aad998:	adrp	x27, 38917 ; 0x10c2b2000
102aad99c:	ldr	w5, [x27, #0x360]
102aad9a0:	cbnz	w5, 0x102aad9ac
102aad9a4:	ldr	x5, [sp, #0x2d0]
102aad9a8:	b	0x102aad9c0
102aad9ac:	ldr	x5, [sp, #0x2d0]
102aad9b0:	ldr	x6, [x5, #0xb0]
102aad9b4:	bl	0x100091df0
102aad9b8:	stp	x4, x0, [x25]
102aad9bc:	str	x6, [x25, #0x10]
102aad9c0:	str	x4, [x0]
102aad9c4:	orr	x3, xzr, #0x1
102aad9c8:	str	x3, [x5, #0xc0]
102aad9cc:	stp	x0, x3, [x5, #0xb0]
102aad9d0:	orr	x0, xzr, #0x10
102aad9d4:	adrp	x1, 21757 ; 0x107faa000
102aad9d8:	add	x1, x1, #0x670
102aad9dc:	orr	x2, xzr, #0x1
102aad9e0:	bl	0x100021d10
102aad9e4:	ldr	x3, [sp, #0x1a8]
102aad9e8:	ldp	x4, x5, [x3]
102aad9ec:	str	x5, [x0, #0x8]
102aad9f0:	adrp	x27, 38917 ; 0x10c2b2000
102aad9f4:	ldr	w5, [x27, #0x360]
102aad9f8:	cbnz	w5, 0x102aada04
102aad9fc:	ldr	x5, [sp, #0x2d0]
102aada00:	b	0x102aada18
102aada04:	ldr	x5, [sp, #0x2d0]
102aada08:	ldr	x6, [x5, #0x98]
102aada0c:	bl	0x100091df0
102aada10:	stp	x4, x0, [x25]
102aada14:	str	x6, [x25, #0x10]
102aada18:	str	x4, [x0]
102aada1c:	orr	x3, xzr, #0x1
102aada20:	str	x3, [x5, #0xa8]
102aada24:	stp	x0, x3, [x5, #0x98]
102aada28:	orr	x0, xzr, #0x10
102aada2c:	adrp	x1, 21757 ; 0x107faa000
102aada30:	add	x1, x1, #0x670
102aada34:	orr	x2, xzr, #0x1
102aada38:	bl	0x100021d10
102aada3c:	ldr	x3, [sp, #0x1a8]
102aada40:	ldp	x4, x5, [x3]
102aada44:	str	x5, [x0, #0x8]
102aada48:	adrp	x27, 38917 ; 0x10c2b2000
102aada4c:	ldr	w5, [x27, #0x360]
102aada50:	cbnz	w5, 0x102aada60
102aada54:	ldr	x1, [sp, #0x2d0]
102aada58:	ldr	x6, [sp, #0x190]
102aada5c:	b	0x102aada80
102aada60:	ldr	x1, [sp, #0x2d0]
102aada64:	ldr	x2, [x1, #0x80]
102aada68:	ldr	x5, [x1, #0x68]
102aada6c:	bl	0x100091e10
102aada70:	stp	x4, x0, [x25]
102aada74:	ldr	x6, [sp, #0x190]
102aada78:	stp	x2, x6, [x25, #0x10]
102aada7c:	str	x5, [x25, #0x20]
102aada80:	str	x4, [x0]
102aada84:	orr	x2, xzr, #0x1
102aada88:	stp	x2, x2, [x1, #0x88]
102aada8c:	ldr	x2, [sp, #0xc0]
102aada90:	stp	x2, x0, [x1, #0x78]
102aada94:	ldr	x2, [sp, #0xb8]
102aada98:	stp	x6, x2, [x1, #0x68]
102aada9c:	adrp	x0, 24904 ; 0x108bf5000
102aadaa0:	add	x0, x0, #0xac0
102aadaa4:	bl	0x100021410
102aadaa8:	ldp	x2, x1, [sp, #0x100]
102aadaac:	stp	x1, x2, [x0, #0x28]
102aadab0:	adrp	x27, 38917 ; 0x10c2b2000
102aadab4:	ldr	w1, [x27, #0x360]
102aadab8:	cbnz	w1, 0x102aadad0
102aadabc:	ldr	x3, [sp, #0x2d0]
102aadac0:	ldr	x5, [sp, #0x2d8]
102aadac4:	ldr	x6, [sp, #0x170]
102aadac8:	ldr	x7, [sp, #0x1a8]
102aadacc:	b	0x102aadaf4
102aadad0:	ldr	x3, [sp, #0x2d0]
102aadad4:	ldr	x4, [x3, #0x100]
102aadad8:	bl	0x100091e10
102aadadc:	ldr	x5, [sp, #0x2d8]
102aadae0:	ldr	x6, [sp, #0x170]
102aadae4:	stp	x5, x6, [x25]
102aadae8:	ldr	x7, [sp, #0x1a8]
102aadaec:	stp	x7, x0, [x25, #0x10]
102aadaf0:	str	x4, [x25, #0x20]
102aadaf4:	ldr	x4, [sp, #0x90]
102aadaf8:	str	x4, [x0, #0x48]
102aadafc:	ldr	x4, [sp, #0x88]
102aadb00:	stp	x6, x4, [x0, #0x38]
102aadb04:	ldr	x4, [sp, #0xf0]
102aadb08:	stp	x4, x5, [x0, #0x18]
102aadb0c:	ldr	x4, [sp, #0xe8]
102aadb10:	stp	x7, x4, [x0, #0x8]
102aadb14:	str	x0, [x3, #0x100]
102aadb18:	mov	x0, x3
102aadb1c:	mov	x1, xzr
102aadb20:	mov	x2, xzr
102aadb24:	ldp	x29, x30, [sp, #-0x8]
102aadb28:	add	sp, sp, #0x3f0
102aadb2c:	ret
102aadb30:	bl	0x1000920b0
102aadb34:	add	x5, x5, #0x10
102aadb38:	sub	x17, x17, #0x1
102aadb3c:	cmp	x17, #0x0
102aadb40:	b.le	0x102aadc24
102aadb44:	str	x17, [sp, #0x108]
102aadb48:	str	x5, [sp, #0x2f0]
102aadb4c:	ldp	x7, x8, [x5]
102aadb50:	str	x8, [sp, #0xc8]
102aadb54:	str	x7, [sp, #0x198]
102aadb58:	cmp	x3, x8
102aadb5c:	b.ne	0x102aadbb8
102aadb60:	stp	x2, x6, [sp, #0xf8]
102aadb64:	str	x0, [sp, #0x2d8]
102aadb68:	mov	x0, x7
102aadb6c:	mov	x2, x8
102aadb70:	bl	0x10000c320
102aadb74:	tbz	w0, #0x0, 0x102aadb94
102aadb78:	ldr	x1, [sp, #0x2e0]
102aadb7c:	ldr	x3, [sp, #0x110]
102aadb80:	ldr	x5, [sp, #0x2f0]
102aadb84:	ldr	x17, [sp, #0x108]
102aadb88:	ldp	x2, x6, [sp, #0xf8]
102aadb8c:	ldr	x0, [sp, #0x2d8]
102aadb90:	b	0x102aadb34
102aadb94:	ldr	x0, [sp, #0x2d8]
102aadb98:	ldr	x1, [sp, #0x2e0]
102aadb9c:	ldr	x2, [sp, #0xf8]
102aadba0:	ldr	x3, [sp, #0x110]
102aadba4:	ldr	x5, [sp, #0x2f0]
102aadba8:	ldr	x6, [sp, #0x100]
102aadbac:	ldr	x7, [sp, #0x198]
102aadbb0:	ldr	x8, [sp, #0xc8]
102aadbb4:	ldr	x17, [sp, #0x108]
102aadbb8:	add	x6, x6, #0x1
102aadbbc:	cmp	x2, x6
102aadbc0:	b.hs	0x102aadbf4
102aadbc4:	mov	x1, x6
102aadbc8:	orr	x3, xzr, #0x1
102aadbcc:	adrp	x4, 22863 ; 0x1083fc000
102aadbd0:	add	x4, x4, #0xdc8
102aadbd4:	bl	0x10008c680
102aadbd8:	ldr	x3, [sp, #0x110]
102aadbdc:	ldr	x5, [sp, #0x2f0]
102aadbe0:	ldr	x7, [sp, #0x198]
102aadbe4:	ldr	x8, [sp, #0xc8]
102aadbe8:	ldr	x17, [sp, #0x108]
102aadbec:	mov	x6, x1
102aadbf0:	ldr	x1, [sp, #0x2e0]
102aadbf4:	sub	x9, x6, #0x1
102aadbf8:	add	x9, x0, x9, lsl #4
102aadbfc:	str	x8, [x9, #0x8]
102aadc00:	adrp	x27, 38917 ; 0x10c2b2000
102aadc04:	ldr	w8, [x27, #0x360]
102aadc08:	cbz	w8, 0x102aadc1c
102aadc0c:	ldr	x8, [x9]
102aadc10:	bl	0x100091de0
102aadc14:	stp	x7, x8, [x25]
102aadc18:	ldr	x17, [sp, #0x108]
102aadc1c:	str	x7, [x9]
102aadc20:	b	0x102aadb34
102aadc24:	mov	x1, x6
102aadc28:	b	0x102aad6a8
102aadc2c:	bl	0x1000920b0
102aadc30:	bl	0x1000920b0
102aadc34:	nop
102aadc38:	stp	x0, x1, [sp, #0x8]
102aadc3c:	stp	x2, x3, [sp, #0x18]
102aadc40:	stp	x4, x5, [sp, #0x28]
102aadc44:	stp	x6, x7, [sp, #0x38]
102aadc48:	mov	x3, x30
102aadc4c:	bl	0x10008fe50
102aadc50:	ldp	x0, x1, [sp, #0x8]
102aadc54:	ldp	x2, x3, [sp, #0x18]
102aadc58:	ldp	x4, x5, [sp, #0x28]
102aadc5c:	ldp	x6, x7, [sp, #0x38]
102aadc60:	b	0x102aacb20
102aadc64:	udf	#0x0
102aadc68:	udf	#0x0
102aadc6c:	udf	#0x0

# ====== 0x102aadc70  google3/third_party/jetski/gateway/gateway.effectivePort ======
102aadc70:	ldr	x16, [x28, #0x10]
102aadc74:	cmp	sp, x16
102aadc78:	b.ls	0x102aadd2c
102aadc7c:	str	x30, [sp, #-0x30]!
102aadc80:	stur	x29, [sp, #-0x8]
102aadc84:	sub	x29, sp, #0x8
102aadc88:	str	x0, [sp, #0x38]
102aadc8c:	ldp	x0, x1, [x0, #0x28]
102aadc90:	nop
102aadc94:	bl	0x1002b03a0
102aadc98:	cbnz	x3, 0x102aadd18
102aadc9c:	ldr	x4, [sp, #0x38]
102aadca0:	ldp	x0, x1, [x4]
102aadca4:	adrp	x2, 2095 ; 0x1032dc000
102aadca8:	add	x2, x2, #0x27d
102aadcac:	mov	x3, #0x5
102aadcb0:	bl	0x100133210
102aadcb4:	tbnz	w0, #0x0, 0x102aadd00
102aadcb8:	ldr	x4, [sp, #0x38]
102aadcbc:	ldp	x0, x1, [x4]
102aadcc0:	adrp	x2, 2084 ; 0x1032d1000
102aadcc4:	add	x2, x2, #0xebf
102aadcc8:	orr	x3, xzr, #0x4
102aadccc:	bl	0x100133210
102aadcd0:	tbz	w0, #0x0, 0x102aadcec
102aadcd4:	adrp	x0, 2076 ; 0x1032c9000
102aadcd8:	add	x0, x0, #0xbbe
102aadcdc:	orr	x1, xzr, #0x2
102aadce0:	ldur	x29, [sp, #-0x8]
102aadce4:	ldr	x30, [sp], #0x30
102aadce8:	ret
102aadcec:	mov	x0, xzr
102aadcf0:	mov	x1, xzr
102aadcf4:	ldur	x29, [sp, #-0x8]
102aadcf8:	ldr	x30, [sp], #0x30
102aadcfc:	ret
102aadd00:	adrp	x0, 2078 ; 0x1032cb000
102aadd04:	add	x0, x0, #0x747
102aadd08:	orr	x1, xzr, #0x3
102aadd0c:	ldur	x29, [sp, #-0x8]
102aadd10:	ldr	x30, [sp], #0x30
102aadd14:	ret
102aadd18:	mov	x0, x2
102aadd1c:	mov	x1, x3
102aadd20:	ldur	x29, [sp, #-0x8]
102aadd24:	ldr	x30, [sp], #0x30
102aadd28:	ret
102aadd2c:	str	x0, [sp, #0x8]
102aadd30:	mov	x3, x30
102aadd34:	bl	0x10008fe50
102aadd38:	ldr	x0, [sp, #0x8]
102aadd3c:	b	0x102aadc70

# ====== 0x102aadd40  google3/third_party/jetski/gateway/gateway.shouldAttachGatewayHeaders ======
102aadd40:	ldr	x16, [x28, #0x10]
102aadd44:	cmp	sp, x16
102aadd48:	b.ls	0x102aade94
102aadd4c:	str	x30, [sp, #-0x60]!
102aadd50:	stur	x29, [sp, #-0x8]
102aadd54:	sub	x29, sp, #0x8
102aadd58:	str	x0, [sp, #0x68]
102aadd5c:	str	x2, [sp, #0x78]
102aadd60:	cbz	x3, 0x102aadd68
102aadd64:	cbnz	x1, 0x102aadd78
102aadd68:	mov	x0, xzr
102aadd6c:	ldur	x29, [sp, #-0x8]
102aadd70:	ldr	x30, [sp], #0x60
102aadd74:	ret
102aadd78:	stp	x2, x3, [sp, #0x78]
102aadd7c:	bl	0x1002ac980
102aadd80:	cbnz	x1, 0x102aade84
102aadd84:	str	x0, [sp, #0x40]
102aadd88:	ldp	x0, x1, [sp, #0x78]
102aadd8c:	bl	0x1002ac980
102aadd90:	cbnz	x1, 0x102aade74
102aadd94:	str	x0, [sp, #0x38]
102aadd98:	ldr	x2, [sp, #0x40]
102aadd9c:	ldp	x0, x1, [x2, #0x28]
102aadda0:	bl	0x1002b03a0
102aadda4:	cbz	x1, 0x102aaddb8
102aadda8:	ldr	x2, [sp, #0x38]
102aaddac:	ldp	x0, x1, [x2, #0x28]
102aaddb0:	bl	0x1002b03a0
102aaddb4:	cbnz	x1, 0x102aaddc8
102aaddb8:	mov	x0, xzr
102aaddbc:	ldur	x29, [sp, #-0x8]
102aaddc0:	ldr	x30, [sp], #0x60
102aaddc4:	ret
102aaddc8:	ldr	x4, [sp, #0x40]
102aaddcc:	ldp	x0, x1, [x4]
102aaddd0:	ldr	x4, [sp, #0x38]
102aaddd4:	ldp	x2, x3, [x4]
102aaddd8:	bl	0x100133210
102aadddc:	tbz	w0, #0x0, 0x102aade64
102aadde0:	ldr	x2, [sp, #0x40]
102aadde4:	ldp	x0, x1, [x2, #0x28]
102aadde8:	bl	0x1002b03a0
102aaddec:	str	x0, [sp, #0x48]
102aaddf0:	str	x1, [sp, #0x28]
102aaddf4:	ldr	x2, [sp, #0x38]
102aaddf8:	ldp	x0, x1, [x2, #0x28]
102aaddfc:	bl	0x1002b03a0
102aade00:	mov	x2, x0
102aade04:	mov	x3, x1
102aade08:	ldr	x0, [sp, #0x48]
102aade0c:	ldr	x1, [sp, #0x28]
102aade10:	bl	0x100133210
102aade14:	tbnz	w0, #0x0, 0x102aade20
102aade18:	mov	x0, xzr
102aade1c:	b	0x102aade58
102aade20:	ldr	x0, [sp, #0x40]
102aade24:	bl	0x102aadc70
102aade28:	str	x1, [sp, #0x30]
102aade2c:	str	x0, [sp, #0x50]
102aade30:	ldr	x0, [sp, #0x38]
102aade34:	bl	0x102aadc70
102aade38:	ldr	x2, [sp, #0x30]
102aade3c:	cmp	x2, x1
102aade40:	b.eq	0x102aade4c
102aade44:	mov	x0, xzr
102aade48:	b	0x102aade58
102aade4c:	mov	x1, x0
102aade50:	ldr	x0, [sp, #0x50]
102aade54:	bl	0x10000c320
102aade58:	ldur	x29, [sp, #-0x8]
102aade5c:	ldr	x30, [sp], #0x60
102aade60:	ret
102aade64:	mov	x0, xzr
102aade68:	ldur	x29, [sp, #-0x8]
102aade6c:	ldr	x30, [sp], #0x60
102aade70:	ret
102aade74:	mov	x0, xzr
102aade78:	ldur	x29, [sp, #-0x8]
102aade7c:	ldr	x30, [sp], #0x60
102aade80:	ret
102aade84:	mov	x0, xzr
102aade88:	ldur	x29, [sp, #-0x8]
102aade8c:	ldr	x30, [sp], #0x60
102aade90:	ret
102aade94:	stp	x0, x1, [sp, #0x8]
102aade98:	stp	x2, x3, [sp, #0x18]
102aade9c:	mov	x3, x30
102aadea0:	bl	0x10008fe50
102aadea4:	ldp	x0, x1, [sp, #0x8]
102aadea8:	ldp	x2, x3, [sp, #0x18]
102aadeac:	b	0x102aadd40

# ====== 0x102aadeb0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).fetchRemoteModelCatalog ======
102aadeb0:	ldr	x16, [x28, #0x10]
102aadeb4:	sub	x17, sp, #0x170
102aadeb8:	cmp	x17, x16
102aadebc:	b.ls	0x102aae6bc
102aadec0:	sub	x20, sp, #0x1f0
102aadec4:	stp	x29, x30, [x20, #-0x8]
102aadec8:	mov	sp, x20
102aadecc:	sub	x29, sp, #0x8
102aaded0:	str	x1, [sp, #0x200]
102aaded4:	str	x2, [sp, #0x208]
102aaded8:	str	x0, [sp, #0x1f8]
102aadedc:	str	x5, [sp, #0x220]
102aadee0:	str	x8, [sp, #0x238]
102aadee4:	str	x7, [sp, #0x230]
102aadee8:	str	x6, [sp, #0x228]
102aadeec:	str	x4, [sp, #0x218]
102aadef0:	str	x3, [sp, #0x210]
102aadef4:	str	xzr, [sp, #0xe0]
102aadef8:	stp	xzr, xzr, [sp, #0xc8]
102aadefc:	mov	x0, x1
102aadf00:	mov	x1, x2
102aadf04:	mov	x2, #0xd600
102aadf08:	movk	x2, #0x7e11, lsl #16
102aadf0c:	movk	x2, #0x3, lsl #32
102aadf10:	bl	0x1000be840
102aadf14:	str	x0, [sp, #0x60]
102aadf18:	str	x1, [sp, #0x110]
102aadf1c:	str	x2, [sp, #0xb0]
102aadf20:	add	x0, sp, #0x98
102aadf24:	bl	0x10004c8c0
102aadf28:	ldr	x0, [sp, #0x60]
102aadf2c:	ldr	x1, [sp, #0x110]
102aadf30:	adrp	x2, 2078 ; 0x1032cb000
102aadf34:	add	x2, x2, #0x6a8
102aadf38:	orr	x3, xzr, #0x3
102aadf3c:	ldr	x4, [sp, #0x210]
102aadf40:	ldr	x5, [sp, #0x218]
102aadf44:	mov	x6, xzr
102aadf48:	mov	x7, xzr
102aadf4c:	bl	0x10039c970
102aadf50:	cbz	x1, 0x102aadfd8
102aadf54:	stp	xzr, xzr, [sp, #0x1a0]
102aadf58:	cbz	x1, 0x102aadf60
102aadf5c:	ldr	x1, [x1, #0x8]
102aadf60:	stp	x1, x2, [sp, #0x1a0]
102aadf64:	adrp	x0, 2629 ; 0x1034f2000
102aadf68:	add	x0, x0, #0x8e2
102aadf6c:	mov	x1, #0x2b
102aadf70:	add	x2, sp, #0x1a0
102aadf74:	orr	x3, xzr, #0x1
102aadf78:	mov	x4, x3
102aadf7c:	bl	0x10010f4d0
102aadf80:	cbnz	x0, 0x102aadfb8
102aadf84:	nop
102aadf88:	orr	x0, xzr, #0x10
102aadf8c:	adrp	x1, 23419 ; 0x108628000
102aadf90:	add	x1, x1, #0xa78
102aadf94:	orr	x2, xzr, #0x1
102aadf98:	bl	0x100021d10
102aadf9c:	adrp	x3, 2629 ; 0x1034f2000
102aadfa0:	add	x3, x3, #0x8e2
102aadfa4:	mov	x4, #0x2b
102aadfa8:	stp	x3, x4, [x0]
102aadfac:	mov	x1, x0
102aadfb0:	adrp	x0, 25737 ; 0x108f36000
102aadfb4:	add	x0, x0, #0xfe8
102aadfb8:	str	xzr, [sp, #0xe0]
102aadfbc:	stp	x0, x1, [sp, #0xc8]
102aadfc0:	bl	0x10004cdc0
102aadfc4:	ldp	x1, x2, [sp, #0xc8]
102aadfc8:	ldr	x0, [sp, #0xe0]
102aadfcc:	ldp	x29, x30, [sp, #-0x8]
102aadfd0:	add	sp, sp, #0x1f0
102aadfd4:	ret
102aadfd8:	adrp	x27, 38574 ; 0x10c15b000
102aadfdc:	ldr	x3, [x27, #0x940]
102aadfe0:	ldr	x1, [sp, #0x1f8]
102aadfe4:	cbz	x1, 0x102aae0d0
102aadfe8:	str	x0, [sp, #0xe8]
102aadfec:	str	x3, [sp, #0x100]
102aadff0:	mov	x0, x1
102aadff4:	ldr	x1, [sp, #0x60]
102aadff8:	ldr	x2, [sp, #0x110]
102aadffc:	bl	0x102aaa3a0
102aae000:	mov	x2, x0
102aae004:	mov	x3, x1
102aae008:	ldr	x0, [sp, #0x210]
102aae00c:	ldr	x1, [sp, #0x218]
102aae010:	bl	0x102aadd40
102aae014:	tbz	w0, #0x0, 0x102aae024
102aae018:	ldr	x0, [sp, #0x1f8]
102aae01c:	ldr	x1, [sp, #0xe8]
102aae020:	bl	0x102aaa890
102aae024:	ldr	x0, [sp, #0x1f8]
102aae028:	ldr	x1, [sp, #0x60]
102aae02c:	ldr	x2, [sp, #0x110]
102aae030:	mov	x3, xzr
102aae034:	bl	0x102aa9d70
102aae038:	cbz	x1, 0x102aae0c0
102aae03c:	stp	xzr, xzr, [sp, #0x190]
102aae040:	cbz	x1, 0x102aae048
102aae044:	ldr	x1, [x1, #0x8]
102aae048:	stp	x1, x2, [sp, #0x190]
102aae04c:	adrp	x0, 2653 ; 0x10350b000
102aae050:	add	x0, x0, #0x89f
102aae054:	orr	x1, xzr, #0x30
102aae058:	add	x2, sp, #0x190
102aae05c:	orr	x3, xzr, #0x1
102aae060:	mov	x4, x3
102aae064:	bl	0x10010f4d0
102aae068:	cbnz	x0, 0x102aae0a0
102aae06c:	nop
102aae070:	orr	x0, xzr, #0x10
102aae074:	adrp	x1, 23418 ; 0x108628000
102aae078:	add	x1, x1, #0xa78
102aae07c:	orr	x2, xzr, #0x1
102aae080:	bl	0x100021d10
102aae084:	adrp	x3, 2653 ; 0x10350b000
102aae088:	add	x3, x3, #0x89f
102aae08c:	orr	x4, xzr, #0x30
102aae090:	stp	x3, x4, [x0]
102aae094:	mov	x1, x0
102aae098:	adrp	x0, 25736 ; 0x108f36000
102aae09c:	add	x0, x0, #0xfe8
102aae0a0:	str	xzr, [sp, #0xe0]
102aae0a4:	stp	x0, x1, [sp, #0xc8]
102aae0a8:	bl	0x10004cdc0
102aae0ac:	ldp	x1, x2, [sp, #0xc8]
102aae0b0:	ldr	x0, [sp, #0xe0]
102aae0b4:	ldp	x29, x30, [sp, #-0x8]
102aae0b8:	add	sp, sp, #0x1f0
102aae0bc:	ret
102aae0c0:	cmp	x0, #0x0
102aae0c4:	ldr	x2, [sp, #0x100]
102aae0c8:	csel	x3, x0, x2, ne
102aae0cc:	ldr	x0, [sp, #0xe8]
102aae0d0:	nop
102aae0d4:	mov	x1, x0
102aae0d8:	mov	x0, x3
102aae0dc:	bl	0x100389af0
102aae0e0:	cbnz	x1, 0x102aae1d4
102aae0e4:	str	x0, [sp, #0xd8]
102aae0e8:	ldp	x1, x2, [x0, #0x40]
102aae0ec:	ldrsb	x27, [x1]
102aae0f0:	adrp	x3, 2 ; 0x102ab0000
102aae0f4:	add	x3, x3, #0x370
102aae0f8:	stp	x3, x1, [sp, #0x158]
102aae0fc:	str	x2, [sp, #0x168]
102aae100:	add	x1, sp, #0x158
102aae104:	str	x1, [sp, #0x80]
102aae108:	add	x0, sp, #0x68
102aae10c:	bl	0x10004c8c0
102aae110:	ldr	x3, [sp, #0xd8]
102aae114:	ldr	x4, [x3, #0x10]
102aae118:	cmp	x4, #0xc8
102aae11c:	b.ne	0x102aae148
102aae120:	ldp	x3, x4, [x3, #0x40]
102aae124:	str	x4, [sp, #0xf0]
102aae128:	cbz	x3, 0x102aae300
102aae12c:	ldr	x1, [x3, #0x8]
102aae130:	adrp	x0, 38613 ; 0x10c183000
102aae134:	add	x0, x0, #0x2c0
102aae138:	ldar	x5, [x0]
102aae13c:	ldr	x6, [x5]
102aae140:	ldr	w3, [x3, #0x10]
102aae144:	b	0x102aae684
102aae148:	stp	xzr, xzr, [sp, #0x148]
102aae14c:	ldr	x0, [x3, #0x10]
102aae150:	bl	0x100086f50
102aae154:	adrp	x1, 22863 ; 0x1083fd000
102aae158:	add	x1, x1, #0x8
102aae15c:	stp	x1, x0, [sp, #0x148]
102aae160:	adrp	x0, 2562 ; 0x1034b0000
102aae164:	add	x0, x0, #0xe6e
102aae168:	mov	x1, #0x21
102aae16c:	add	x2, sp, #0x148
102aae170:	orr	x3, xzr, #0x1
102aae174:	mov	x4, x3
102aae178:	bl	0x10010f4d0
102aae17c:	cbnz	x0, 0x102aae1b4
102aae180:	nop
102aae184:	orr	x0, xzr, #0x10
102aae188:	adrp	x1, 23418 ; 0x108628000
102aae18c:	add	x1, x1, #0xa78
102aae190:	orr	x2, xzr, #0x1
102aae194:	bl	0x100021d10
102aae198:	adrp	x3, 2562 ; 0x1034b0000
102aae19c:	add	x3, x3, #0xe6e
102aae1a0:	mov	x4, #0x21
102aae1a4:	stp	x3, x4, [x0]
102aae1a8:	mov	x1, x0
102aae1ac:	adrp	x0, 25736 ; 0x108f36000
102aae1b0:	add	x0, x0, #0xfe8
102aae1b4:	str	xzr, [sp, #0xe0]
102aae1b8:	stp	x0, x1, [sp, #0xc8]
102aae1bc:	bl	0x10004cdc0
102aae1c0:	ldp	x1, x2, [sp, #0xc8]
102aae1c4:	ldr	x0, [sp, #0xe0]
102aae1c8:	ldp	x29, x30, [sp, #-0x8]
102aae1cc:	add	sp, sp, #0x1f0
102aae1d0:	ret
102aae1d4:	str	x2, [sp, #0xf8]
102aae1d8:	str	x1, [sp, #0x48]
102aae1dc:	orr	x0, xzr, #0x8
102aae1e0:	adrp	x1, 21634 ; 0x107f30000
102aae1e4:	add	x1, x1, #0xd78
102aae1e8:	orr	x2, xzr, #0x1
102aae1ec:	bl	0x100021ac0
102aae1f0:	str	x0, [sp, #0x1d0]
102aae1f4:	ldr	x1, [sp, #0xf8]
102aae1f8:	adrp	x2, 20676 ; 0x107b72000
102aae1fc:	add	x2, x2, #0xfb0
102aae200:	mov	x3, x0
102aae204:	ldr	x0, [sp, #0x48]
102aae208:	bl	0x100099430
102aae20c:	tbz	w0, #0x0, 0x102aae220
102aae210:	ldr	x3, [sp, #0x1d0]
102aae214:	ldr	x3, [x3]
102aae218:	ldp	x1, x2, [x3, #0x20]
102aae21c:	b	0x102aae228
102aae220:	ldr	x1, [sp, #0x48]
102aae224:	ldr	x2, [sp, #0xf8]
102aae228:	str	x2, [sp, #0xf8]
102aae22c:	str	x1, [sp, #0x48]
102aae230:	ldr	x0, [sp, #0x210]
102aae234:	ldr	x1, [sp, #0x218]
102aae238:	bl	0x102aab750
102aae23c:	add	x2, sp, #0x170
102aae240:	stp	xzr, xzr, [x2]
102aae244:	stp	xzr, xzr, [x2, #0x10]
102aae248:	bl	0x100086fc0
102aae24c:	adrp	x2, 22862 ; 0x1083fc000
102aae250:	add	x2, x2, #0xdc8
102aae254:	stp	x2, x0, [sp, #0x170]
102aae258:	ldr	x0, [sp, #0x48]
102aae25c:	cbz	x0, 0x102aae268
102aae260:	ldr	x1, [x0, #0x8]
102aae264:	b	0x102aae26c
102aae268:	mov	x1, x0
102aae26c:	ldr	x5, [sp, #0xf8]
102aae270:	stp	x1, x5, [sp, #0x180]
102aae274:	adrp	x0, 2653 ; 0x10350b000
102aae278:	add	x0, x0, #0x8cf
102aae27c:	orr	x1, xzr, #0x30
102aae280:	add	x2, sp, #0x170
102aae284:	orr	x3, xzr, #0x2
102aae288:	mov	x4, x3
102aae28c:	bl	0x10010f4d0
102aae290:	cbnz	x0, 0x102aae2c8
102aae294:	nop
102aae298:	orr	x0, xzr, #0x10
102aae29c:	adrp	x1, 23418 ; 0x108628000
102aae2a0:	add	x1, x1, #0xa78
102aae2a4:	orr	x2, xzr, #0x1
102aae2a8:	bl	0x100021d10
102aae2ac:	adrp	x3, 2653 ; 0x10350b000
102aae2b0:	add	x3, x3, #0x8cf
102aae2b4:	orr	x4, xzr, #0x30
102aae2b8:	stp	x3, x4, [x0]
102aae2bc:	mov	x1, x0
102aae2c0:	adrp	x0, 25736 ; 0x108f36000
102aae2c4:	add	x0, x0, #0xfe8
102aae2c8:	str	xzr, [sp, #0xe0]
102aae2cc:	stp	x0, x1, [sp, #0xc8]
102aae2d0:	bl	0x10004cdc0
102aae2d4:	ldp	x1, x2, [sp, #0xc8]
102aae2d8:	ldr	x0, [sp, #0xe0]
102aae2dc:	ldp	x29, x30, [sp, #-0x8]
102aae2e0:	add	sp, sp, #0x1f0
102aae2e4:	ret
102aae2e8:	bl	0x10004cdc0
102aae2ec:	ldp	x1, x2, [sp, #0xc8]
102aae2f0:	ldr	x0, [sp, #0xe0]
102aae2f4:	ldp	x29, x30, [sp, #-0x8]
102aae2f8:	add	sp, sp, #0x1f0
102aae2fc:	ret
102aae300:	str	x3, [sp, #0x110]
102aae304:	orr	x0, xzr, #0x18
102aae308:	adrp	x1, 23787 ; 0x108799000
102aae30c:	add	x1, x1, #0x810
102aae310:	orr	x2, xzr, #0x1
102aae314:	bl	0x100022040
102aae318:	ldr	x3, [sp, #0x110]
102aae31c:	str	x3, [x0]
102aae320:	adrp	x27, 38916 ; 0x10c2b2000
102aae324:	ldr	w3, [x27, #0x360]
102aae328:	cbnz	w3, 0x102aae334
102aae32c:	ldr	x2, [sp, #0xf0]
102aae330:	b	0x102aae340
102aae334:	bl	0x100091dd0
102aae338:	ldr	x2, [sp, #0xf0]
102aae33c:	str	x2, [x25]
102aae340:	str	x2, [x0, #0x8]
102aae344:	mov	x2, #0x1
102aae348:	movk	x2, #0xa0, lsl #16
102aae34c:	str	x2, [x0, #0x10]
102aae350:	mov	x1, x0
102aae354:	adrp	x0, 25738 ; 0x108f38000
102aae358:	add	x0, x0, #0x1c8
102aae35c:	bl	0x1000ed670
102aae360:	cbz	x3, 0x102aae3e8
102aae364:	stp	xzr, xzr, [sp, #0x138]
102aae368:	cbz	x3, 0x102aae370
102aae36c:	ldr	x3, [x3, #0x8]
102aae370:	stp	x3, x4, [sp, #0x138]
102aae374:	adrp	x0, 2622 ; 0x1034ec000
102aae378:	add	x0, x0, #0x8e8
102aae37c:	mov	x1, #0x2a
102aae380:	add	x2, sp, #0x138
102aae384:	orr	x3, xzr, #0x1
102aae388:	mov	x4, x3
102aae38c:	bl	0x10010f4d0
102aae390:	cbnz	x0, 0x102aae3c8
102aae394:	nop
102aae398:	orr	x0, xzr, #0x10
102aae39c:	adrp	x1, 23418 ; 0x108628000
102aae3a0:	add	x1, x1, #0xa78
102aae3a4:	orr	x2, xzr, #0x1
102aae3a8:	bl	0x100021d10
102aae3ac:	adrp	x3, 2622 ; 0x1034ec000
102aae3b0:	add	x3, x3, #0x8e8
102aae3b4:	mov	x4, #0x2a
102aae3b8:	stp	x3, x4, [x0]
102aae3bc:	mov	x1, x0
102aae3c0:	adrp	x0, 25736 ; 0x108f36000
102aae3c4:	add	x0, x0, #0xfe8
102aae3c8:	str	xzr, [sp, #0xe0]
102aae3cc:	stp	x0, x1, [sp, #0xc8]
102aae3d0:	bl	0x10004cdc0
102aae3d4:	ldp	x1, x2, [sp, #0xc8]
102aae3d8:	ldr	x0, [sp, #0xe0]
102aae3dc:	ldp	x29, x30, [sp, #-0x8]
102aae3e0:	add	sp, sp, #0x1f0
102aae3e4:	ret
102aae3e8:	cmp	x1, #0xa00, lsl #12
102aae3ec:	b.le	0x102aae478
102aae3f0:	adrp	x5, 22863 ; 0x1083fd000
102aae3f4:	add	x5, x5, #0x8
102aae3f8:	adrp	x6, 4533 ; 0x103c63000
102aae3fc:	add	x6, x6, #0xc58
102aae400:	stp	x5, x6, [sp, #0x128]
102aae404:	adrp	x0, 2674 ; 0x103520000
102aae408:	add	x0, x0, #0x499
102aae40c:	mov	x1, #0x35
102aae410:	add	x2, sp, #0x128
102aae414:	orr	x3, xzr, #0x1
102aae418:	mov	x4, x3
102aae41c:	bl	0x10010f4d0
102aae420:	cbnz	x0, 0x102aae458
102aae424:	nop
102aae428:	orr	x0, xzr, #0x10
102aae42c:	adrp	x1, 23418 ; 0x108628000
102aae430:	add	x1, x1, #0xa78
102aae434:	orr	x2, xzr, #0x1
102aae438:	bl	0x100021d10
102aae43c:	adrp	x3, 2674 ; 0x103520000
102aae440:	add	x3, x3, #0x499
102aae444:	mov	x4, #0x35
102aae448:	stp	x3, x4, [x0]
102aae44c:	mov	x1, x0
102aae450:	adrp	x0, 25736 ; 0x108f36000
102aae454:	add	x0, x0, #0xfe8
102aae458:	str	xzr, [sp, #0xe0]
102aae45c:	stp	x0, x1, [sp, #0xc8]
102aae460:	bl	0x10004cdc0
102aae464:	ldp	x1, x2, [sp, #0xc8]
102aae468:	ldr	x0, [sp, #0xe0]
102aae46c:	ldp	x29, x30, [sp, #-0x8]
102aae470:	add	sp, sp, #0x1f0
102aae474:	ret
102aae478:	str	x0, [sp, #0x108]
102aae47c:	stp	x1, x2, [sp, #0x50]
102aae480:	orr	x0, xzr, #0x40
102aae484:	adrp	x1, 24428 ; 0x108a1a000
102aae488:	add	x1, x1, #0x58
102aae48c:	orr	x2, xzr, #0x1
102aae490:	bl	0x100022b20
102aae494:	str	x0, [sp, #0x1d8]
102aae498:	adrp	x3, 25737 ; 0x108f37000
102aae49c:	add	x3, x3, #0xd08
102aae4a0:	adrp	x4, 38693 ; 0x10c1d3000
102aae4a4:	add	x4, x4, #0x7e0
102aae4a8:	stp	x3, x4, [sp, #0x1c0]
102aae4ac:	ldp	x1, x2, [sp, #0x50]
102aae4b0:	adrp	x3, 20689 ; 0x107b7f000
102aae4b4:	add	x3, x3, #0x7c8
102aae4b8:	mov	x4, x0
102aae4bc:	add	x5, sp, #0x1c0
102aae4c0:	orr	x6, xzr, #0x1
102aae4c4:	mov	x7, x6
102aae4c8:	ldr	x0, [sp, #0x108]
102aae4cc:	bl	0x10021d2d0
102aae4d0:	cbnz	x0, 0x102aae544
102aae4d4:	ldr	x8, [sp, #0x1d8]
102aae4d8:	ldr	x9, [x8, #0x8]
102aae4dc:	cbz	x9, 0x102aae544
102aae4e0:	ldr	x0, [sp, #0x228]
102aae4e4:	cbnz	x0, 0x102aae4f0
102aae4e8:	ldp	x5, x6, [x8, #0x28]
102aae4ec:	b	0x102aae4f8
102aae4f0:	mov	x6, x0
102aae4f4:	ldr	x5, [sp, #0x220]
102aae4f8:	ldr	x9, [sp, #0x230]
102aae4fc:	ldr	x10, [sp, #0x238]
102aae500:	stp	x9, x10, [sp, #0x1b0]
102aae504:	ldp	x0, x1, [x8]
102aae508:	ldr	x2, [x8, #0x10]
102aae50c:	mov	x3, x5
102aae510:	mov	x4, x6
102aae514:	add	x5, sp, #0x1b0
102aae518:	orr	x6, xzr, #0x1
102aae51c:	mov	x7, x6
102aae520:	bl	0x102aacb20
102aae524:	str	x0, [sp, #0xe0]
102aae528:	stp	x1, x2, [sp, #0xc8]
102aae52c:	bl	0x10004cdc0
102aae530:	ldp	x1, x2, [sp, #0xc8]
102aae534:	ldr	x0, [sp, #0xe0]
102aae538:	ldp	x29, x30, [sp, #-0x8]
102aae53c:	add	sp, sp, #0x1f0
102aae540:	ret
102aae544:	orr	x0, xzr, #0x18
102aae548:	adrp	x1, 21792 ; 0x107fce000
102aae54c:	add	x1, x1, #0xe60
102aae550:	orr	x2, xzr, #0x1
102aae554:	bl	0x100022040
102aae558:	str	x0, [sp, #0x1e0]
102aae55c:	adrp	x3, 25737 ; 0x108f37000
102aae560:	add	x3, x3, #0xd08
102aae564:	adrp	x4, 38693 ; 0x10c1d3000
102aae568:	add	x4, x4, #0x7e0
102aae56c:	stp	x3, x4, [sp, #0x1c0]
102aae570:	ldp	x1, x2, [sp, #0x50]
102aae574:	adrp	x3, 20682 ; 0x107b78000
102aae578:	add	x3, x3, #0x30
102aae57c:	mov	x4, x0
102aae580:	add	x5, sp, #0x1c0
102aae584:	orr	x6, xzr, #0x1
102aae588:	mov	x7, x6
102aae58c:	ldr	x0, [sp, #0x108]
102aae590:	bl	0x10021d2d0
102aae594:	cbnz	x0, 0x102aae5a4
102aae598:	ldr	x8, [sp, #0x1e0]
102aae59c:	ldr	x9, [x8, #0x8]
102aae5a0:	cbnz	x9, 0x102aae638
102aae5a4:	ldr	x0, [sp, #0x210]
102aae5a8:	ldr	x1, [sp, #0x218]
102aae5ac:	bl	0x102aab750
102aae5b0:	stp	xzr, xzr, [sp, #0x118]
102aae5b4:	bl	0x100086fc0
102aae5b8:	adrp	x2, 22862 ; 0x1083fc000
102aae5bc:	add	x2, x2, #0xdc8
102aae5c0:	stp	x2, x0, [sp, #0x118]
102aae5c4:	adrp	x0, 2662 ; 0x103514000
102aae5c8:	add	x0, x0, #0x9bf
102aae5cc:	mov	x1, #0x32
102aae5d0:	add	x2, sp, #0x118
102aae5d4:	orr	x3, xzr, #0x1
102aae5d8:	mov	x4, x3
102aae5dc:	bl	0x10010f4d0
102aae5e0:	cbnz	x0, 0x102aae618
102aae5e4:	nop
102aae5e8:	orr	x0, xzr, #0x10
102aae5ec:	adrp	x1, 23418 ; 0x108628000
102aae5f0:	add	x1, x1, #0xa78
102aae5f4:	orr	x2, xzr, #0x1
102aae5f8:	bl	0x100021d10
102aae5fc:	adrp	x3, 2662 ; 0x103514000
102aae600:	add	x3, x3, #0x9bf
102aae604:	mov	x4, #0x32
102aae608:	stp	x3, x4, [x0]
102aae60c:	mov	x1, x0
102aae610:	adrp	x0, 25736 ; 0x108f36000
102aae614:	add	x0, x0, #0xfe8
102aae618:	str	xzr, [sp, #0xe0]
102aae61c:	stp	x0, x1, [sp, #0xc8]
102aae620:	bl	0x10004cdc0
102aae624:	ldp	x1, x2, [sp, #0xc8]
102aae628:	ldr	x0, [sp, #0xe0]
102aae62c:	ldp	x29, x30, [sp, #-0x8]
102aae630:	add	sp, sp, #0x1f0
102aae634:	ret
102aae638:	ldr	x9, [sp, #0x230]
102aae63c:	ldr	x10, [sp, #0x238]
102aae640:	stp	x9, x10, [sp, #0x1b0]
102aae644:	ldp	x0, x1, [x8]
102aae648:	ldr	x2, [x8, #0x10]
102aae64c:	ldr	x3, [sp, #0x220]
102aae650:	ldr	x4, [sp, #0x228]
102aae654:	add	x5, sp, #0x1b0
102aae658:	orr	x6, xzr, #0x1
102aae65c:	mov	x7, x6
102aae660:	bl	0x102aacb20
102aae664:	str	x0, [sp, #0xe0]
102aae668:	stp	x1, x2, [sp, #0xc8]
102aae66c:	bl	0x10004cdc0
102aae670:	ldp	x1, x2, [sp, #0xc8]
102aae674:	ldr	x0, [sp, #0xe0]
102aae678:	ldp	x29, x30, [sp, #-0x8]
102aae67c:	add	sp, sp, #0x1f0
102aae680:	ret
102aae684:	and	x7, x3, x6
102aae688:	lsl	x7, x7, #4
102aae68c:	add	x7, x7, #0x8
102aae690:	ldr	x8, [x5, x7]
102aae694:	add	x7, x5, x7
102aae698:	cmp	x8, x1
102aae69c:	b.eq	0x102aae6b4
102aae6a0:	add	x3, x3, #0x1
102aae6a4:	cbnz	x8, 0x102aae684
102aae6a8:	bl	0x10001dc30
102aae6ac:	mov	x3, x0
102aae6b0:	b	0x102aae300
102aae6b4:	ldr	x3, [x7, #0x8]
102aae6b8:	b	0x102aae300
102aae6bc:	stp	x0, x1, [sp, #0x8]
102aae6c0:	stp	x2, x3, [sp, #0x18]
102aae6c4:	stp	x4, x5, [sp, #0x28]
102aae6c8:	stp	x6, x7, [sp, #0x38]
102aae6cc:	str	x8, [sp, #0x48]
102aae6d0:	mov	x3, x30
102aae6d4:	bl	0x10008fe50
102aae6d8:	ldp	x0, x1, [sp, #0x8]
102aae6dc:	ldp	x2, x3, [sp, #0x18]
102aae6e0:	ldp	x4, x5, [sp, #0x28]
102aae6e4:	ldp	x6, x7, [sp, #0x38]
102aae6e8:	ldr	x8, [sp, #0x48]
102aae6ec:	b	0x102aadeb0

# ====== 0x102aae6f0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).fetchGatewayDiscoveredModels ======
102aae6f0:	ldr	x16, [x28, #0x10]
102aae6f4:	sub	x17, sp, #0x550
102aae6f8:	cmp	x17, x16
102aae6fc:	b.ls	0x102aafc28
102aae700:	sub	x20, sp, #0x5d0
102aae704:	stp	x29, x30, [x20, #-0x8]
102aae708:	mov	sp, x20
102aae70c:	sub	x29, sp, #0x8
102aae710:	str	x1, [sp, #0x5e0]
102aae714:	str	x2, [sp, #0x5e8]
102aae718:	str	xzr, [sp, #0x5c0]
102aae71c:	str	x0, [sp, #0x5d8]
102aae720:	str	x6, [sp, #0x608]
102aae724:	str	x5, [sp, #0x600]
102aae728:	str	x3, [sp, #0x5f0]
102aae72c:	str	x4, [sp, #0x5f8]
102aae730:	str	x8, [sp, #0x618]
102aae734:	str	x7, [sp, #0x610]
102aae738:	strb	wzr, [sp, #0x57]
102aae73c:	str	xzr, [sp, #0x1b0]
102aae740:	stp	xzr, xzr, [sp, #0x180]
102aae744:	mov	x0, x1
102aae748:	mov	x1, x2
102aae74c:	mov	x2, #0xd600
102aae750:	movk	x2, #0x7e11, lsl #16
102aae754:	movk	x2, #0x3, lsl #32
102aae758:	bl	0x1000be840
102aae75c:	str	x0, [sp, #0xc8]
102aae760:	str	x1, [sp, #0x278]
102aae764:	str	x2, [sp, #0x5c0]
102aae768:	orr	x3, xzr, #0x1
102aae76c:	strb	w3, [sp, #0x57]
102aae770:	ldr	x0, [sp, #0x600]
102aae774:	ldr	x1, [sp, #0x608]
102aae778:	adrp	x2, 2107 ; 0x1032e9000
102aae77c:	add	x2, x2, #0x456
102aae780:	orr	x3, xzr, #0x6
102aae784:	bl	0x100133210
102aae788:	tbz	w0, #0x0, 0x102aae834
102aae78c:	nop
102aae790:	ldr	x2, [sp, #0x5f8]
102aae794:	cmp	x2, #0x3
102aae798:	b.lt	0x102aae800
102aae79c:	sub	x5, x2, #0x3
102aae7a0:	ldr	x1, [sp, #0x5f0]
102aae7a4:	add	x6, x1, x5
102aae7a8:	ldrsh	x5, [x1, x5]
102aae7ac:	ldrsb	x6, [x6, #0x2]
102aae7b0:	ubfx	x6, x6, #0, #8
102aae7b4:	ubfx	x5, x5, #0, #16
102aae7b8:	mov	x7, #0x762f
102aae7bc:	cmp	w5, w7
102aae7c0:	cset	x5, eq
102aae7c4:	cmp	w6, #0x31
102aae7c8:	cset	x6, eq
102aae7cc:	and	x5, x6, x5
102aae7d0:	tbz	w5, #0x0, 0x102aae804
102aae7d4:	add	x27, sp, #0x558
102aae7d8:	stp	xzr, xzr, [x27]
102aae7dc:	mov	x0, xzr
102aae7e0:	adrp	x3, 2125 ; 0x1032fb000
102aae7e4:	add	x3, x3, #0x313
102aae7e8:	orr	x4, xzr, #0x7
102aae7ec:	bl	0x10006bdb0
102aae7f0:	add	x27, sp, #0x558
102aae7f4:	stp	x0, x1, [x27]
102aae7f8:	add	x0, sp, #0x558
102aae7fc:	b	0x102aae82c
102aae800:	ldr	x1, [sp, #0x5f0]
102aae804:	add	x27, sp, #0x548
102aae808:	stp	xzr, xzr, [x27]
102aae80c:	mov	x0, xzr
102aae810:	adrp	x3, 2194 ; 0x103340000
102aae814:	add	x3, x3, #0x6dc
102aae818:	mov	x4, #0xa
102aae81c:	bl	0x10006bdb0
102aae820:	add	x27, sp, #0x548
102aae824:	stp	x0, x1, [x27]
102aae828:	add	x0, sp, #0x548
102aae82c:	orr	x1, xzr, #0x1
102aae830:	b	0x102aaea00
102aae834:	ldr	x0, [sp, #0x600]
102aae838:	ldr	x1, [sp, #0x608]
102aae83c:	adrp	x2, 2094 ; 0x1032dc000
102aae840:	add	x2, x2, #0x6dd
102aae844:	mov	x3, #0x5
102aae848:	bl	0x100133210
102aae84c:	tbz	w0, #0x0, 0x102aae924
102aae850:	nop
102aae854:	ldr	x2, [sp, #0x5f8]
102aae858:	cmp	x2, #0x3
102aae85c:	b.lt	0x102aae8c8
102aae860:	sub	x5, x2, #0x3
102aae864:	ldr	x1, [sp, #0x5f0]
102aae868:	add	x6, x1, x5
102aae86c:	ldrsh	x5, [x1, x5]
102aae870:	ldrsb	x6, [x6, #0x2]
102aae874:	ubfx	x6, x6, #0, #8
102aae878:	ubfx	x5, x5, #0, #16
102aae87c:	mov	x7, #0x762f
102aae880:	cmp	w5, w7
102aae884:	cset	x5, eq
102aae888:	cmp	w6, #0x31
102aae88c:	cset	x6, eq
102aae890:	and	x5, x6, x5
102aae894:	tbz	w5, #0x0, 0x102aae8cc
102aae898:	add	x27, sp, #0x538
102aae89c:	stp	xzr, xzr, [x27]
102aae8a0:	mov	x0, xzr
102aae8a4:	adrp	x3, 2417 ; 0x10341f000
102aae8a8:	add	x3, x3, #0x44a
102aae8ac:	mov	x4, #0x15
102aae8b0:	bl	0x10006bdb0
102aae8b4:	add	x27, sp, #0x538
102aae8b8:	stp	x0, x1, [x27]
102aae8bc:	orr	x0, xzr, #0x1
102aae8c0:	add	x1, sp, #0x538
102aae8c4:	b	0x102aae9f4
102aae8c8:	ldr	x1, [sp, #0x5f0]
102aae8cc:	add	x5, sp, #0x518
102aae8d0:	stp	xzr, xzr, [x5]
102aae8d4:	stp	xzr, xzr, [x5, #0x10]
102aae8d8:	mov	x0, xzr
102aae8dc:	adrp	x3, 2516 ; 0x103482000
102aae8e0:	add	x3, x3, #0xd4d
102aae8e4:	orr	x4, xzr, #0x1c
102aae8e8:	bl	0x10006bdb0
102aae8ec:	add	x27, sp, #0x518
102aae8f0:	stp	x0, x1, [x27]
102aae8f4:	mov	x0, xzr
102aae8f8:	ldr	x1, [sp, #0x5f0]
102aae8fc:	ldr	x2, [sp, #0x5f8]
102aae900:	adrp	x3, 2194 ; 0x103340000
102aae904:	add	x3, x3, #0x6dc
102aae908:	mov	x4, #0xa
102aae90c:	bl	0x10006bdb0
102aae910:	add	x27, sp, #0x528
102aae914:	stp	x0, x1, [x27]
102aae918:	orr	x0, xzr, #0x2
102aae91c:	add	x1, sp, #0x518
102aae920:	b	0x102aae9f4
102aae924:	nop
102aae928:	ldr	x2, [sp, #0x5f8]
102aae92c:	cmp	x2, #0x3
102aae930:	b.lt	0x102aae99c
102aae934:	sub	x5, x2, #0x3
102aae938:	ldr	x1, [sp, #0x5f0]
102aae93c:	add	x6, x1, x5
102aae940:	ldrsh	x5, [x1, x5]
102aae944:	ldrsb	x6, [x6, #0x2]
102aae948:	ubfx	x6, x6, #0, #8
102aae94c:	ubfx	x5, x5, #0, #16
102aae950:	mov	x7, #0x762f
102aae954:	cmp	w5, w7
102aae958:	cset	x5, eq
102aae95c:	cmp	w6, #0x31
102aae960:	cset	x6, eq
102aae964:	and	x5, x6, x5
102aae968:	tbz	w5, #0x0, 0x102aae9a0
102aae96c:	add	x27, sp, #0x508
102aae970:	stp	xzr, xzr, [x27]
102aae974:	mov	x0, xzr
102aae978:	adrp	x3, 2125 ; 0x1032fb000
102aae97c:	add	x3, x3, #0x313
102aae980:	orr	x4, xzr, #0x7
102aae984:	bl	0x10006bdb0
102aae988:	add	x27, sp, #0x508
102aae98c:	stp	x0, x1, [x27]
102aae990:	orr	x0, xzr, #0x1
102aae994:	add	x1, sp, #0x508
102aae998:	b	0x102aae9f4
102aae99c:	ldr	x1, [sp, #0x5f0]
102aae9a0:	add	x5, sp, #0x4e8
102aae9a4:	stp	xzr, xzr, [x5]
102aae9a8:	stp	xzr, xzr, [x5, #0x10]
102aae9ac:	mov	x0, xzr
102aae9b0:	adrp	x3, 2516 ; 0x103482000
102aae9b4:	add	x3, x3, #0xd4d
102aae9b8:	orr	x4, xzr, #0x1c
102aae9bc:	bl	0x10006bdb0
102aae9c0:	add	x27, sp, #0x4e8
102aae9c4:	stp	x0, x1, [x27]
102aae9c8:	mov	x0, xzr
102aae9cc:	ldr	x1, [sp, #0x5f0]
102aae9d0:	ldr	x2, [sp, #0x5f8]
102aae9d4:	adrp	x3, 2194 ; 0x103340000
102aae9d8:	add	x3, x3, #0x6dc
102aae9dc:	mov	x4, #0xa
102aae9e0:	bl	0x10006bdb0
102aae9e4:	add	x27, sp, #0x4f8
102aae9e8:	stp	x0, x1, [x27]
102aae9ec:	orr	x0, xzr, #0x2
102aae9f0:	add	x1, sp, #0x4e8
102aae9f4:	mov	x2, x1
102aae9f8:	mov	x1, x0
102aae9fc:	mov	x0, x2
102aaea00:	adrp	x27, 38573 ; 0x10c15b000
102aaea04:	ldr	x8, [x27, #0x940]
102aaea08:	ldr	x2, [sp, #0x5d8]
102aaea0c:	cbz	x2, 0x102aaea48
102aaea10:	str	x8, [sp, #0x280]
102aaea14:	str	x0, [sp, #0x288]
102aaea18:	str	x1, [sp, #0xd0]
102aaea1c:	mov	x0, x2
102aaea20:	ldr	x1, [sp, #0xc8]
102aaea24:	ldr	x2, [sp, #0x278]
102aaea28:	mov	x3, xzr
102aaea2c:	bl	0x102aa9d70
102aaea30:	cbnz	x1, 0x102aaea64
102aaea34:	cmp	x0, #0x0
102aaea38:	ldr	x9, [sp, #0x280]
102aaea3c:	csel	x8, x0, x9, ne
102aaea40:	ldr	x0, [sp, #0x288]
102aaea44:	ldr	x1, [sp, #0xd0]
102aaea48:	str	x8, [sp, #0x290]
102aaea4c:	mov	x3, xzr
102aaea50:	mov	x4, xzr
102aaea54:	mov	x5, xzr
102aaea58:	mov	x6, xzr
102aaea5c:	mov	x7, xzr
102aaea60:	b	0x102aaeb24
102aaea64:	add	x27, sp, #0x4d8
102aaea68:	stp	xzr, xzr, [x27]
102aaea6c:	cbz	x1, 0x102aaea74
102aaea70:	ldr	x1, [x1, #0x8]
102aaea74:	add	x27, sp, #0x4d8
102aaea78:	stp	x1, x2, [x27]
102aaea7c:	adrp	x0, 2666 ; 0x103518000
102aaea80:	add	x0, x0, #0xb5e
102aaea84:	mov	x1, #0x33
102aaea88:	add	x2, sp, #0x4d8
102aaea8c:	orr	x3, xzr, #0x1
102aaea90:	mov	x4, x3
102aaea94:	bl	0x10010f4d0
102aaea98:	cbnz	x0, 0x102aaead0
102aaea9c:	nop
102aaeaa0:	orr	x0, xzr, #0x10
102aaeaa4:	adrp	x1, 23418 ; 0x108628000
102aaeaa8:	add	x1, x1, #0xa78
102aaeaac:	orr	x2, xzr, #0x1
102aaeab0:	bl	0x100021d10
102aaeab4:	adrp	x3, 2666 ; 0x103518000
102aaeab8:	add	x3, x3, #0xb5e
102aaeabc:	mov	x4, #0x33
102aaeac0:	stp	x3, x4, [x0]
102aaeac4:	mov	x1, x0
102aaeac8:	adrp	x0, 25736 ; 0x108f36000
102aaeacc:	add	x0, x0, #0xfe8
102aaead0:	str	xzr, [sp, #0x1b0]
102aaead4:	stp	x0, x1, [sp, #0x180]
102aaead8:	strb	wzr, [sp, #0x57]
102aaeadc:	ldr	x26, [sp, #0x5c0]
102aaeae0:	ldr	x0, [x26]
102aaeae4:	blr	x0
102aaeae8:	ldp	x1, x2, [sp, #0x180]
102aaeaec:	ldr	x0, [sp, #0x1b0]
102aaeaf0:	ldp	x29, x30, [sp, #-0x8]
102aaeaf4:	add	sp, sp, #0x5d0
102aaeaf8:	ret
102aaeafc:	ldr	x8, [sp, #0x2f8]
102aaeb00:	add	x8, x8, #0x10
102aaeb04:	ldr	x9, [sp, #0x178]
102aaeb08:	sub	x9, x9, #0x1
102aaeb0c:	mov	x5, x4
102aaeb10:	mov	x6, x1
102aaeb14:	mov	x7, x2
102aaeb18:	mov	x1, x9
102aaeb1c:	mov	x4, x0
102aaeb20:	mov	x0, x8
102aaeb24:	cmp	x1, #0x0
102aaeb28:	b.le	0x102aaecb4
102aaeb2c:	str	x1, [sp, #0x178]
102aaeb30:	stp	x3, x4, [sp, #0xb0]
102aaeb34:	str	x5, [sp, #0x268]
102aaeb38:	str	x7, [sp, #0x258]
102aaeb3c:	str	x6, [sp, #0xa0]
102aaeb40:	str	x0, [sp, #0x2f8]
102aaeb44:	ldp	x4, x5, [x0]
102aaeb48:	str	x5, [sp, #0xc0]
102aaeb4c:	str	x4, [sp, #0x270]
102aaeb50:	ldr	x0, [sp, #0xc8]
102aaeb54:	ldr	x1, [sp, #0x278]
102aaeb58:	adrp	x2, 2077 ; 0x1032cb000
102aaeb5c:	add	x2, x2, #0x6a8
102aaeb60:	orr	x3, xzr, #0x3
102aaeb64:	mov	x6, xzr
102aaeb68:	mov	x7, xzr
102aaeb6c:	bl	0x10039c970
102aaeb70:	cbz	x1, 0x102aaeb80
102aaeb74:	ldp	x3, x0, [sp, #0xb0]
102aaeb78:	ldr	x4, [sp, #0x268]
102aaeb7c:	b	0x102aaeafc
102aaeb80:	ldr	x1, [sp, #0x5d8]
102aaeb84:	cbz	x1, 0x102aaeba0
102aaeb88:	str	x0, [sp, #0x1b8]
102aaeb8c:	mov	x2, x0
102aaeb90:	mov	x0, x1
102aaeb94:	mov	x1, x2
102aaeb98:	bl	0x102aaa890
102aaeb9c:	ldr	x0, [sp, #0x1b8]
102aaeba0:	nop
102aaeba4:	mov	x1, x0
102aaeba8:	ldr	x0, [sp, #0x290]
102aaebac:	bl	0x100389af0
102aaebb0:	cbz	x1, 0x102aaebc0
102aaebb4:	ldp	x3, x0, [sp, #0xb0]
102aaebb8:	ldr	x4, [sp, #0x268]
102aaebbc:	b	0x102aaeafc
102aaebc0:	str	x0, [sp, #0x1a8]
102aaebc4:	ldr	x3, [x0, #0x10]
102aaebc8:	cmp	x3, #0xc8
102aaebcc:	b.ne	0x102aaebf8
102aaebd0:	ldp	x3, x4, [x0, #0x40]
102aaebd4:	str	x4, [sp, #0x1c8]
102aaebd8:	cbz	x3, 0x102aaee0c
102aaebdc:	ldr	x1, [x3, #0x8]
102aaebe0:	adrp	x5, 38613 ; 0x10c183000
102aaebe4:	add	x5, x5, #0x2e0
102aaebe8:	ldar	x6, [x5]
102aaebec:	ldr	x7, [x6]
102aaebf0:	ldr	w3, [x3, #0x10]
102aaebf4:	b	0x102aafbd4
102aaebf8:	ldp	x1, x0, [x0, #0x40]
102aaebfc:	ldr	x1, [x1, #0x18]
102aaec00:	blr	x1
102aaec04:	add	x1, sp, #0x4b8
102aaec08:	stp	xzr, xzr, [x1]
102aaec0c:	stp	xzr, xzr, [x1, #0x10]
102aaec10:	ldr	x0, [sp, #0x270]
102aaec14:	ldr	x1, [sp, #0xc0]
102aaec18:	bl	0x100086fc0
102aaec1c:	adrp	x1, 22862 ; 0x1083fc000
102aaec20:	add	x1, x1, #0xdc8
102aaec24:	add	x27, sp, #0x4b8
102aaec28:	stp	x1, x0, [x27]
102aaec2c:	ldr	x1, [sp, #0x1a8]
102aaec30:	ldr	x0, [x1, #0x10]
102aaec34:	bl	0x100086f50
102aaec38:	adrp	x1, 22863 ; 0x1083fd000
102aaec3c:	add	x1, x1, #0x8
102aaec40:	add	x27, sp, #0x4c8
102aaec44:	stp	x1, x0, [x27]
102aaec48:	adrp	x0, 2653 ; 0x10350b000
102aaec4c:	add	x0, x0, #0x8ff
102aaec50:	orr	x1, xzr, #0x30
102aaec54:	add	x2, sp, #0x4b8
102aaec58:	orr	x3, xzr, #0x2
102aaec5c:	mov	x4, x3
102aaec60:	bl	0x10010f4d0
102aaec64:	cbnz	x0, 0x102aaec9c
102aaec68:	nop
102aaec6c:	orr	x0, xzr, #0x10
102aaec70:	adrp	x1, 23418 ; 0x108628000
102aaec74:	add	x1, x1, #0xa78
102aaec78:	orr	x2, xzr, #0x1
102aaec7c:	bl	0x100021d10
102aaec80:	adrp	x3, 2653 ; 0x10350b000
102aaec84:	add	x3, x3, #0x8ff
102aaec88:	orr	x4, xzr, #0x30
102aaec8c:	stp	x3, x4, [x0]
102aaec90:	mov	x1, x0
102aaec94:	adrp	x0, 25736 ; 0x108f36000
102aaec98:	add	x0, x0, #0xfe8
102aaec9c:	ldr	x3, [sp, #0xb0]
102aaeca0:	mov	x2, x1
102aaeca4:	ldr	x4, [sp, #0x268]
102aaeca8:	mov	x1, x0
102aaecac:	ldr	x0, [sp, #0xb8]
102aaecb0:	b	0x102aaeafc
102aaecb4:	cbnz	x3, 0x102aaedac
102aaecb8:	cbz	x6, 0x102aaed54
102aaecbc:	add	x27, sp, #0x300
102aaecc0:	stp	xzr, xzr, [x27]
102aaecc4:	cbz	x6, 0x102aaeccc
102aaecc8:	ldr	x6, [x6, #0x8]
102aaeccc:	add	x27, sp, #0x300
102aaecd0:	stp	x6, x7, [x27]
102aaecd4:	adrp	x0, 2674 ; 0x103520000
102aaecd8:	add	x0, x0, #0x4ce
102aaecdc:	mov	x1, #0x35
102aaece0:	add	x2, sp, #0x300
102aaece4:	orr	x3, xzr, #0x1
102aaece8:	mov	x4, x3
102aaecec:	bl	0x10010f4d0
102aaecf0:	cbnz	x0, 0x102aaed28
102aaecf4:	nop
102aaecf8:	orr	x0, xzr, #0x10
102aaecfc:	adrp	x1, 23418 ; 0x108628000
102aaed00:	add	x1, x1, #0xa78
102aaed04:	orr	x2, xzr, #0x1
102aaed08:	bl	0x100021d10
102aaed0c:	adrp	x3, 2674 ; 0x103520000
102aaed10:	add	x3, x3, #0x4ce
102aaed14:	mov	x4, #0x35
102aaed18:	stp	x3, x4, [x0]
102aaed1c:	mov	x1, x0
102aaed20:	adrp	x0, 25736 ; 0x108f36000
102aaed24:	add	x0, x0, #0xfe8
102aaed28:	str	xzr, [sp, #0x1b0]
102aaed2c:	stp	x0, x1, [sp, #0x180]
102aaed30:	strb	wzr, [sp, #0x57]
102aaed34:	ldr	x26, [sp, #0x5c0]
102aaed38:	ldr	x0, [x26]
102aaed3c:	blr	x0
102aaed40:	ldp	x1, x2, [sp, #0x180]
102aaed44:	ldr	x0, [sp, #0x1b0]
102aaed48:	ldp	x29, x30, [sp, #-0x8]
102aaed4c:	add	sp, sp, #0x5d0
102aaed50:	ret
102aaed54:	orr	x0, xzr, #0x10
102aaed58:	adrp	x1, 23418 ; 0x108628000
102aaed5c:	add	x1, x1, #0xa78
102aaed60:	orr	x2, xzr, #0x1
102aaed64:	bl	0x100021d10
102aaed68:	adrp	x3, 2748 ; 0x10356a000
102aaed6c:	add	x3, x3, #0x91d
102aaed70:	mov	x4, #0x50
102aaed74:	stp	x3, x4, [x0]
102aaed78:	str	xzr, [sp, #0x1b0]
102aaed7c:	adrp	x3, 25736 ; 0x108f36000
102aaed80:	add	x3, x3, #0xfe8
102aaed84:	stp	x3, x0, [sp, #0x180]
102aaed88:	strb	wzr, [sp, #0x57]
102aaed8c:	ldr	x26, [sp, #0x5c0]
102aaed90:	ldr	x3, [x26]
102aaed94:	blr	x3
102aaed98:	ldp	x1, x2, [sp, #0x180]
102aaed9c:	ldr	x0, [sp, #0x1b0]
102aaeda0:	ldp	x29, x30, [sp, #-0x8]
102aaeda4:	add	sp, sp, #0x5d0
102aaeda8:	ret
102aaedac:	ldr	x8, [sp, #0x600]
102aaedb0:	ldr	x9, [sp, #0x608]
102aaedb4:	add	x27, sp, #0x568
102aaedb8:	stp	x8, x9, [x27]
102aaedbc:	mov	x0, x5
102aaedc0:	mov	x1, x3
102aaedc4:	mov	x2, x4
102aaedc8:	ldr	x3, [sp, #0x610]
102aaedcc:	ldr	x4, [sp, #0x618]
102aaedd0:	add	x5, sp, #0x568
102aaedd4:	orr	x6, xzr, #0x1
102aaedd8:	mov	x7, x6
102aaeddc:	bl	0x102aacb20
102aaede0:	str	x0, [sp, #0x1b0]
102aaede4:	stp	x1, x2, [sp, #0x180]
102aaede8:	strb	wzr, [sp, #0x57]
102aaedec:	ldr	x26, [sp, #0x5c0]
102aaedf0:	ldr	x8, [x26]
102aaedf4:	blr	x8
102aaedf8:	ldr	x0, [sp, #0x1b0]
102aaedfc:	ldp	x1, x2, [sp, #0x180]
102aaee00:	ldp	x29, x30, [sp, #-0x8]
102aaee04:	add	sp, sp, #0x5d0
102aaee08:	ret
102aaee0c:	str	x3, [sp, #0x2f0]
102aaee10:	orr	x0, xzr, #0x18
102aaee14:	adrp	x1, 23787 ; 0x108799000
102aaee18:	add	x1, x1, #0x810
102aaee1c:	orr	x2, xzr, #0x1
102aaee20:	bl	0x100022040
102aaee24:	ldr	x3, [sp, #0x2f0]
102aaee28:	str	x3, [x0]
102aaee2c:	adrp	x27, 38916 ; 0x10c2b2000
102aaee30:	ldr	w3, [x27, #0x360]
102aaee34:	cbnz	w3, 0x102aaee40
102aaee38:	ldr	x2, [sp, #0x1c8]
102aaee3c:	b	0x102aaee4c
102aaee40:	bl	0x100091dd0
102aaee44:	ldr	x2, [sp, #0x1c8]
102aaee48:	str	x2, [x25]
102aaee4c:	str	x2, [x0, #0x8]
102aaee50:	mov	x2, #0x1
102aaee54:	movk	x2, #0xa0, lsl #16
102aaee58:	str	x2, [x0, #0x10]
102aaee5c:	mov	x1, x0
102aaee60:	adrp	x0, 25738 ; 0x108f38000
102aaee64:	add	x0, x0, #0x1c8
102aaee68:	bl	0x1000ed670
102aaee6c:	str	x0, [sp, #0x298]
102aaee70:	str	x3, [sp, #0x170]
102aaee74:	stp	x1, x2, [sp, #0xd8]
102aaee78:	str	x4, [sp, #0x2f0]
102aaee7c:	ldr	x2, [sp, #0x1a8]
102aaee80:	ldp	x2, x0, [x2, #0x40]
102aaee84:	ldr	x2, [x2, #0x18]
102aaee88:	blr	x2
102aaee8c:	ldr	x0, [sp, #0x170]
102aaee90:	cbz	x0, 0x102aaeea8
102aaee94:	ldp	x3, x0, [sp, #0xb0]
102aaee98:	ldr	x1, [sp, #0x170]
102aaee9c:	ldr	x2, [sp, #0x2f0]
102aaeea0:	ldr	x4, [sp, #0x268]
102aaeea4:	b	0x102aaeafc
102aaeea8:	ldr	x5, [sp, #0xd8]
102aaeeac:	cmp	x5, #0xa00, lsl #12
102aaeeb0:	b.le	0x102aaef38
102aaeeb4:	adrp	x5, 22863 ; 0x1083fd000
102aaeeb8:	add	x5, x5, #0x8
102aaeebc:	adrp	x6, 4533 ; 0x103c63000
102aaeec0:	add	x6, x6, #0xc58
102aaeec4:	add	x27, sp, #0x4a8
102aaeec8:	stp	x5, x6, [x27]
102aaeecc:	adrp	x0, 2662 ; 0x103514000
102aaeed0:	add	x0, x0, #0x9f1
102aaeed4:	mov	x1, #0x32
102aaeed8:	add	x2, sp, #0x4a8
102aaeedc:	orr	x3, xzr, #0x1
102aaeee0:	mov	x4, x3
102aaeee4:	bl	0x10010f4d0
102aaeee8:	cbnz	x0, 0x102aaef20
102aaeeec:	nop
102aaeef0:	orr	x0, xzr, #0x10
102aaeef4:	adrp	x1, 23418 ; 0x108628000
102aaeef8:	add	x1, x1, #0xa78
102aaeefc:	orr	x2, xzr, #0x1
102aaef00:	bl	0x100021d10
102aaef04:	adrp	x3, 2662 ; 0x103514000
102aaef08:	add	x3, x3, #0x9f1
102aaef0c:	mov	x4, #0x32
102aaef10:	stp	x3, x4, [x0]
102aaef14:	mov	x1, x0
102aaef18:	adrp	x0, 25736 ; 0x108f36000
102aaef1c:	add	x0, x0, #0xfe8
102aaef20:	ldr	x3, [sp, #0xb0]
102aaef24:	mov	x2, x1
102aaef28:	ldr	x4, [sp, #0x268]
102aaef2c:	mov	x1, x0
102aaef30:	ldr	x0, [sp, #0xb8]
102aaef34:	b	0x102aaeafc
102aaef38:	mov	x0, #0x28
102aaef3c:	adrp	x1, 23810 ; 0x1087b0000
102aaef40:	add	x1, x1, #0xe20
102aaef44:	orr	x2, xzr, #0x1
102aaef48:	bl	0x100022750
102aaef4c:	str	x0, [sp, #0x5a8]
102aaef50:	adrp	x3, 25737 ; 0x108f37000
102aaef54:	add	x3, x3, #0xd08
102aaef58:	adrp	x4, 38693 ; 0x10c1d3000
102aaef5c:	add	x4, x4, #0x7e0
102aaef60:	add	x27, sp, #0x598
102aaef64:	stp	x3, x4, [x27]
102aaef68:	ldp	x1, x2, [sp, #0xd8]
102aaef6c:	adrp	x3, 21052 ; 0x107cea000
102aaef70:	add	x3, x3, #0x5b0
102aaef74:	mov	x4, x0
102aaef78:	add	x5, sp, #0x598
102aaef7c:	orr	x6, xzr, #0x1
102aaef80:	mov	x7, x6
102aaef84:	ldr	x0, [sp, #0x298]
102aaef88:	bl	0x10021d2d0
102aaef8c:	cbz	x0, 0x102aaef9c
102aaef90:	ldp	x0, x1, [sp, #0xb0]
102aaef94:	ldr	x2, [sp, #0x268]
102aaef98:	b	0x102aaefbc
102aaef9c:	ldr	x8, [sp, #0x5a8]
102aaefa0:	ldp	x9, x10, [x8]
102aaefa4:	cbz	x10, 0x102aaefb4
102aaefa8:	ldp	x3, x4, [sp, #0xb0]
102aaefac:	ldr	x5, [sp, #0x268]
102aaefb0:	b	0x102aaf308
102aaefb4:	ldp	x0, x1, [sp, #0xb0]
102aaefb8:	ldr	x2, [sp, #0x268]
102aaefbc:	cbnz	x0, 0x102aaf05c
102aaefc0:	str	x2, [sp, #0x2e8]
102aaefc4:	stp	x1, x0, [sp, #0x160]
102aaefc8:	mov	x0, #0x28
102aaefcc:	adrp	x1, 23810 ; 0x1087b0000
102aaefd0:	add	x1, x1, #0xd90
102aaefd4:	orr	x2, xzr, #0x1
102aaefd8:	bl	0x100022750
102aaefdc:	str	x0, [sp, #0x5b8]
102aaefe0:	adrp	x3, 25737 ; 0x108f37000
102aaefe4:	add	x3, x3, #0xd08
102aaefe8:	adrp	x4, 38693 ; 0x10c1d3000
102aaefec:	add	x4, x4, #0x7e0
102aaeff0:	add	x27, sp, #0x598
102aaeff4:	stp	x3, x4, [x27]
102aaeff8:	ldp	x1, x2, [sp, #0xd8]
102aaeffc:	adrp	x3, 21052 ; 0x107cea000
102aaf000:	add	x3, x3, #0x540
102aaf004:	mov	x4, x0
102aaf008:	add	x5, sp, #0x598
102aaf00c:	orr	x6, xzr, #0x1
102aaf010:	mov	x7, x6
102aaf014:	ldr	x0, [sp, #0x298]
102aaf018:	bl	0x10021d2d0
102aaf01c:	cbz	x0, 0x102aaf02c
102aaf020:	ldp	x0, x1, [sp, #0x160]
102aaf024:	ldr	x2, [sp, #0x2e8]
102aaf028:	b	0x102aaf050
102aaf02c:	ldr	x8, [sp, #0x5b8]
102aaf030:	ldp	x8, x9, [x8, #0x10]
102aaf034:	cbz	x9, 0x102aaf048
102aaf038:	ldr	x0, [sp, #0x160]
102aaf03c:	ldr	x1, [sp, #0x2e8]
102aaf040:	ldr	x2, [sp, #0x168]
102aaf044:	b	0x102aaf0b0
102aaf048:	ldp	x0, x1, [sp, #0x160]
102aaf04c:	ldr	x2, [sp, #0x2e8]
102aaf050:	mov	x3, x0
102aaf054:	mov	x0, x1
102aaf058:	mov	x1, x3
102aaf05c:	cbnz	x0, 0x102aaf078
102aaf060:	mov	x3, x0
102aaf064:	mov	x4, x2
102aaf068:	mov	x0, x1
102aaf06c:	ldr	x1, [sp, #0xa0]
102aaf070:	ldr	x2, [sp, #0x258]
102aaf074:	b	0x102aaeafc
102aaf078:	ldr	x6, [sp, #0xa0]
102aaf07c:	ldr	x7, [sp, #0x258]
102aaf080:	mov	x3, x0
102aaf084:	mov	x4, x1
102aaf088:	mov	x5, x2
102aaf08c:	b	0x102aaecb4
102aaf090:	ldr	x10, [sp, #0x2d8]
102aaf094:	add	x8, x10, #0x38
102aaf098:	ldr	x10, [sp, #0x150]
102aaf09c:	sub	x9, x10, #0x1
102aaf0a0:	mov	x3, x0
102aaf0a4:	mov	x0, x2
102aaf0a8:	mov	x2, x1
102aaf0ac:	mov	x1, x3
102aaf0b0:	cmp	x9, #0x0
102aaf0b4:	b.le	0x102aaf2d8
102aaf0b8:	str	x2, [sp, #0x158]
102aaf0bc:	str	x1, [sp, #0x2e0]
102aaf0c0:	stp	x0, x9, [sp, #0x148]
102aaf0c4:	str	x8, [sp, #0x2d8]
102aaf0c8:	ldp	x0, x1, [x8]
102aaf0cc:	bl	0x100132910
102aaf0d0:	nop
102aaf0d4:	cmp	x1, #0x7
102aaf0d8:	b.lt	0x102aaf120
102aaf0dc:	ldrsw	x8, [x0]
102aaf0e0:	ldursw	x9, [x0, #0x3]
102aaf0e4:	mov	x10, #0x6f6d
102aaf0e8:	movk	x10, #0x6564, lsl #16
102aaf0ec:	cmp	w8, w10
102aaf0f0:	cset	x8, eq
102aaf0f4:	mov	x10, #0x6c65
102aaf0f8:	movk	x10, #0x2f73, lsl #16
102aaf0fc:	cmp	w9, w10
102aaf100:	cset	x9, eq
102aaf104:	and	x8, x8, x9
102aaf108:	tbz	w8, #0x0, 0x102aaf120
102aaf10c:	sub	x1, x1, #0x7
102aaf110:	neg	x8, x1
102aaf114:	asr	x8, x8, #63
102aaf118:	and	x8, x8, #0x7
102aaf11c:	add	x0, x0, x8
102aaf120:	cbnz	x1, 0x102aaf134
102aaf124:	ldr	x2, [sp, #0x148]
102aaf128:	ldr	x1, [sp, #0x158]
102aaf12c:	ldr	x0, [sp, #0x2e0]
102aaf130:	b	0x102aaf090
102aaf134:	str	x0, [sp, #0x190]
102aaf138:	str	x1, [sp, #0x58]
102aaf13c:	bl	0x100131420
102aaf140:	str	x0, [sp, #0x250]
102aaf144:	str	x1, [sp, #0x98]
102aaf148:	nop
102aaf14c:	adrp	x2, 2168 ; 0x103327000
102aaf150:	add	x2, x2, #0x863
102aaf154:	mov	x3, #0x9
102aaf158:	bl	0x100012b50
102aaf15c:	tbnz	x0, #0x3f, 0x102aaf168
102aaf160:	orr	x4, xzr, #0x1
102aaf164:	b	0x102aaf188
102aaf168:	ldr	x0, [sp, #0x250]
102aaf16c:	ldr	x1, [sp, #0x98]
102aaf170:	adrp	x2, 2124 ; 0x1032fb000
102aaf174:	add	x2, x2, #0x31a
102aaf178:	orr	x3, xzr, #0x7
102aaf17c:	bl	0x100012b50
102aaf180:	lsr	x4, x0, #63
102aaf184:	eor	x4, x4, #0x1
102aaf188:	tbz	w4, #0x0, 0x102aaf194
102aaf18c:	orr	x4, xzr, #0x1
102aaf190:	b	0x102aaf1dc
102aaf194:	nop
102aaf198:	ldr	x0, [sp, #0x250]
102aaf19c:	ldr	x1, [sp, #0x98]
102aaf1a0:	adrp	x2, 2076 ; 0x1032cb000
102aaf1a4:	add	x2, x2, #0xa6b
102aaf1a8:	orr	x3, xzr, #0x3
102aaf1ac:	bl	0x100012b50
102aaf1b0:	tbnz	x0, #0x3f, 0x102aaf1bc
102aaf1b4:	orr	x4, xzr, #0x1
102aaf1b8:	b	0x102aaf1dc
102aaf1bc:	ldr	x0, [sp, #0x250]
102aaf1c0:	ldr	x1, [sp, #0x98]
102aaf1c4:	adrp	x2, 2193 ; 0x103340000
102aaf1c8:	add	x2, x2, #0x6e6
102aaf1cc:	mov	x3, #0xa
102aaf1d0:	bl	0x100012b50
102aaf1d4:	lsr	x4, x0, #63
102aaf1d8:	eor	x4, x4, #0x1
102aaf1dc:	tbz	w4, #0x0, 0x102aaf1f0
102aaf1e0:	ldr	x2, [sp, #0x148]
102aaf1e4:	ldr	x1, [sp, #0x158]
102aaf1e8:	ldr	x0, [sp, #0x2e0]
102aaf1ec:	b	0x102aaf090
102aaf1f0:	add	x2, sp, #0x310
102aaf1f4:	stp	xzr, xzr, [x2]
102aaf1f8:	stp	xzr, xzr, [x2, #0x10]
102aaf1fc:	stp	xzr, xzr, [x2, #0x20]
102aaf200:	stp	xzr, xzr, [x2, #0x30]
102aaf204:	stp	xzr, xzr, [x2, #0x40]
102aaf208:	stp	xzr, xzr, [x2, #0x50]
102aaf20c:	stp	xzr, xzr, [x2, #0x60]
102aaf210:	stp	xzr, xzr, [x2, #0x70]
102aaf214:	str	xzr, [x2, #0x80]
102aaf218:	ldr	x8, [sp, #0x190]
102aaf21c:	ldr	x9, [sp, #0x58]
102aaf220:	add	x27, sp, #0x310
102aaf224:	stp	x8, x9, [x27]
102aaf228:	ldr	x8, [sp, #0x158]
102aaf22c:	add	x1, x8, #0x1
102aaf230:	ldr	x8, [sp, #0x148]
102aaf234:	cmp	x8, x1
102aaf238:	b.lo	0x102aaf248
102aaf23c:	ldr	x0, [sp, #0x2e0]
102aaf240:	mov	x2, x8
102aaf244:	b	0x102aaf260
102aaf248:	ldr	x0, [sp, #0x2e0]
102aaf24c:	mov	x2, x8
102aaf250:	orr	x3, xzr, #0x1
102aaf254:	adrp	x4, 25408 ; 0x108def000
102aaf258:	add	x4, x4, #0x8f0
102aaf25c:	bl	0x10008c680
102aaf260:	add	x8, x1, x1, lsl #4
102aaf264:	lsl	x8, x8, #3
102aaf268:	sub	x8, x8, #0x88
102aaf26c:	add	x8, x0, x8
102aaf270:	adrp	x27, 38915 ; 0x10c2b2000
102aaf274:	ldr	w9, [x27, #0x360]
102aaf278:	cbz	w9, 0x102aaf2a8
102aaf27c:	str	x0, [sp, #0x2d0]
102aaf280:	stp	x2, x1, [sp, #0x138]
102aaf284:	str	x8, [sp, #0x2c8]
102aaf288:	adrp	x0, 25408 ; 0x108def000
102aaf28c:	add	x0, x0, #0x8f0
102aaf290:	mov	x1, x8
102aaf294:	add	x2, sp, #0x310
102aaf298:	bl	0x100025140
102aaf29c:	ldr	x0, [sp, #0x2d0]
102aaf2a0:	ldp	x2, x1, [sp, #0x138]
102aaf2a4:	ldr	x8, [sp, #0x2c8]
102aaf2a8:	add	x9, sp, #0x310
102aaf2ac:	ldp	q16, q17, [x9]
102aaf2b0:	stp	q16, q17, [x8]
102aaf2b4:	ldp	q16, q17, [x9, #0x20]
102aaf2b8:	stp	q16, q17, [x8, #0x20]
102aaf2bc:	ldp	q16, q17, [x9, #0x40]
102aaf2c0:	stp	q16, q17, [x8, #0x40]
102aaf2c4:	ldp	q16, q17, [x9, #0x60]
102aaf2c8:	stp	q16, q17, [x8, #0x60]
102aaf2cc:	ldr	x25, [x9, #0x80]
102aaf2d0:	str	x25, [x8, #0x80]
102aaf2d4:	b	0x102aaf090
102aaf2d8:	mov	x3, x1
102aaf2dc:	mov	x1, x2
102aaf2e0:	mov	x2, x3
102aaf2e4:	b	0x102aaf050
102aaf2e8:	ldr	x6, [sp, #0x2d8]
102aaf2ec:	add	x9, x6, #0x60
102aaf2f0:	ldr	x6, [sp, #0x128]
102aaf2f4:	sub	x10, x6, #0x1
102aaf2f8:	ldr	x8, [sp, #0x5a8]
102aaf2fc:	mov	x4, x2
102aaf300:	mov	x5, x0
102aaf304:	mov	x3, x1
102aaf308:	str	x5, [sp, #0x2c8]
102aaf30c:	str	x3, [sp, #0x150]
102aaf310:	str	x4, [sp, #0x130]
102aaf314:	cmp	x10, #0x0
102aaf318:	b.le	0x102aaf4f4
102aaf31c:	str	x10, [sp, #0x128]
102aaf320:	str	x9, [sp, #0x2d8]
102aaf324:	ldp	x0, x1, [x9]
102aaf328:	ldp	x6, x7, [x9, #0x40]
102aaf32c:	add	x11, sp, #0x1f0
102aaf330:	ldp	q16, q17, [x9]
102aaf334:	stp	q16, q17, [x11]
102aaf338:	ldp	q16, q17, [x9, #0x20]
102aaf33c:	stp	q16, q17, [x11, #0x20]
102aaf340:	ldp	q16, q17, [x9, #0x40]
102aaf344:	stp	q16, q17, [x11, #0x40]
102aaf348:	cbz	x7, 0x102aaf37c
102aaf34c:	nop
102aaf350:	mov	x2, x4
102aaf354:	mov	x4, xzr
102aaf358:	mov	x11, #0x6567
102aaf35c:	movk	x11, #0x656e, lsl #16
102aaf360:	movk	x11, #0x6172, lsl #32
102aaf364:	movk	x11, #0x6574, lsl #48
102aaf368:	mov	x12, #0x4365
102aaf36c:	movk	x12, #0x6e6f, lsl #16
102aaf370:	movk	x12, #0x6574, lsl #32
102aaf374:	movk	x12, #0x746e, lsl #48
102aaf378:	b	0x102aafb84
102aaf37c:	bl	0x100132910
102aaf380:	nop
102aaf384:	cmp	x1, #0x7
102aaf388:	b.lt	0x102aaf3d0
102aaf38c:	ldrsw	x6, [x0]
102aaf390:	ldursw	x7, [x0, #0x3]
102aaf394:	mov	x8, #0x6f6d
102aaf398:	movk	x8, #0x6564, lsl #16
102aaf39c:	cmp	w6, w8
102aaf3a0:	cset	x6, eq
102aaf3a4:	mov	x8, #0x6c65
102aaf3a8:	movk	x8, #0x2f73, lsl #16
102aaf3ac:	cmp	w7, w8
102aaf3b0:	cset	x7, eq
102aaf3b4:	and	x6, x6, x7
102aaf3b8:	tbz	w6, #0x0, 0x102aaf3d0
102aaf3bc:	sub	x1, x1, #0x7
102aaf3c0:	neg	x6, x1
102aaf3c4:	asr	x6, x6, #63
102aaf3c8:	and	x6, x6, #0x7
102aaf3cc:	add	x0, x0, x6
102aaf3d0:	cbnz	x1, 0x102aaf3e4
102aaf3d4:	ldr	x1, [sp, #0x150]
102aaf3d8:	ldr	x2, [sp, #0x130]
102aaf3dc:	ldr	x0, [sp, #0x2c8]
102aaf3e0:	b	0x102aaf2e8
102aaf3e4:	ldr	x6, [sp, #0x150]
102aaf3e8:	add	x6, x6, #0x1
102aaf3ec:	add	x2, sp, #0x420
102aaf3f0:	stp	xzr, xzr, [x2]
102aaf3f4:	stp	xzr, xzr, [x2, #0x10]
102aaf3f8:	stp	xzr, xzr, [x2, #0x20]
102aaf3fc:	stp	xzr, xzr, [x2, #0x30]
102aaf400:	stp	xzr, xzr, [x2, #0x40]
102aaf404:	stp	xzr, xzr, [x2, #0x50]
102aaf408:	stp	xzr, xzr, [x2, #0x60]
102aaf40c:	stp	xzr, xzr, [x2, #0x70]
102aaf410:	str	xzr, [x2, #0x80]
102aaf414:	add	x27, sp, #0x420
102aaf418:	stp	x0, x1, [x27]
102aaf41c:	add	x27, sp, #0x200
102aaf420:	ldp	x7, x8, [x27]
102aaf424:	add	x27, sp, #0x430
102aaf428:	stp	x7, x8, [x27]
102aaf42c:	ldr	x7, [sp, #0x220]
102aaf430:	str	x7, [sp, #0x460]
102aaf434:	ldr	x7, [sp, #0x228]
102aaf438:	str	x7, [sp, #0x468]
102aaf43c:	ldr	x7, [sp, #0x248]
102aaf440:	str	x7, [sp, #0x470]
102aaf444:	ldr	x7, [sp, #0x130]
102aaf448:	cmp	x7, x6
102aaf44c:	b.lo	0x102aaf460
102aaf450:	mov	x1, x6
102aaf454:	ldr	x0, [sp, #0x2c8]
102aaf458:	mov	x2, x7
102aaf45c:	b	0x102aaf47c
102aaf460:	ldr	x0, [sp, #0x2c8]
102aaf464:	mov	x1, x6
102aaf468:	mov	x2, x7
102aaf46c:	orr	x3, xzr, #0x1
102aaf470:	adrp	x4, 25408 ; 0x108def000
102aaf474:	add	x4, x4, #0x8f0
102aaf478:	bl	0x10008c680
102aaf47c:	add	x6, x1, x1, lsl #4
102aaf480:	lsl	x6, x6, #3
102aaf484:	sub	x6, x6, #0x88
102aaf488:	add	x6, x0, x6
102aaf48c:	adrp	x27, 38915 ; 0x10c2b2000
102aaf490:	ldr	w7, [x27, #0x360]
102aaf494:	cbz	w7, 0x102aaf4c4
102aaf498:	str	x0, [sp, #0x2a0]
102aaf49c:	stp	x2, x1, [sp, #0xe8]
102aaf4a0:	str	x6, [sp, #0x2c8]
102aaf4a4:	adrp	x0, 25408 ; 0x108def000
102aaf4a8:	add	x0, x0, #0x8f0
102aaf4ac:	mov	x1, x6
102aaf4b0:	add	x2, sp, #0x420
102aaf4b4:	bl	0x100025140
102aaf4b8:	ldr	x0, [sp, #0x2a0]
102aaf4bc:	ldp	x2, x1, [sp, #0xe8]
102aaf4c0:	ldr	x6, [sp, #0x2c8]
102aaf4c4:	add	x7, sp, #0x420
102aaf4c8:	ldp	q16, q17, [x7]
102aaf4cc:	stp	q16, q17, [x6]
102aaf4d0:	ldp	q16, q17, [x7, #0x20]
102aaf4d4:	stp	q16, q17, [x6, #0x20]
102aaf4d8:	ldp	q16, q17, [x7, #0x40]
102aaf4dc:	stp	q16, q17, [x6, #0x40]
102aaf4e0:	ldp	q16, q17, [x7, #0x60]
102aaf4e4:	stp	q16, q17, [x6, #0x60]
102aaf4e8:	ldr	x25, [x7, #0x80]
102aaf4ec:	str	x25, [x6, #0x80]
102aaf4f0:	b	0x102aaf2e8
102aaf4f4:	ldp	x6, x7, [x8, #0x18]
102aaf4f8:	str	x7, [sp, #0x90]
102aaf4fc:	str	x6, [sp, #0x1e8]
102aaf500:	ldr	x0, [sp, #0x270]
102aaf504:	ldr	x1, [sp, #0xc0]
102aaf508:	adrp	x2, 4522 ; 0x103c59000
102aaf50c:	add	x2, x2, #0x328
102aaf510:	orr	x3, xzr, #0x1
102aaf514:	mov	x4, xzr
102aaf518:	mov	x5, #-0x1
102aaf51c:	bl	0x10012fc00
102aaf520:	cbz	x1, 0x102aafb7c
102aaf524:	ldp	x8, x9, [x0]
102aaf528:	str	x9, [sp, #0x80]
102aaf52c:	str	x8, [sp, #0x1e0]
102aaf530:	orr	x0, xzr, #0x1
102aaf534:	ldr	x1, [sp, #0x130]
102aaf538:	ldr	x2, [sp, #0x150]
102aaf53c:	ldr	x3, [sp, #0x90]
102aaf540:	ldr	x4, [sp, #0x2c8]
102aaf544:	ldr	x5, [sp, #0x1e8]
102aaf548:	b	0x102aaf558
102aaf54c:	ldp	x5, x3, [x8, #0x18]
102aaf550:	ldr	x8, [sp, #0x88]
102aaf554:	add	x0, x8, #0x1
102aaf558:	cmp	x0, #0x5
102aaf55c:	b.ge	0x102aafac4
102aaf560:	cbz	x3, 0x102aafac4
102aaf564:	stp	x2, x1, [sp, #0x118]
102aaf568:	str	x4, [sp, #0x2c0]
102aaf56c:	str	x0, [sp, #0x88]
102aaf570:	mov	x0, x5
102aaf574:	mov	x1, x3
102aaf578:	orr	x2, xzr, #0x20
102aaf57c:	bl	0x1002ac460
102aaf580:	str	x0, [sp, #0x198]
102aaf584:	str	x1, [sp, #0x60]
102aaf588:	add	x3, sp, #0x578
102aaf58c:	stp	xzr, xzr, [x3]
102aaf590:	stp	xzr, xzr, [x3, #0x10]
102aaf594:	ldr	x0, [sp, #0x1e0]
102aaf598:	ldr	x1, [sp, #0x80]
102aaf59c:	bl	0x100086fc0
102aaf5a0:	adrp	x3, 22861 ; 0x1083fc000
102aaf5a4:	add	x3, x3, #0xdc8
102aaf5a8:	add	x27, sp, #0x578
102aaf5ac:	stp	x3, x0, [x27]
102aaf5b0:	ldr	x0, [sp, #0x198]
102aaf5b4:	ldr	x1, [sp, #0x60]
102aaf5b8:	bl	0x100086fc0
102aaf5bc:	adrp	x3, 22861 ; 0x1083fc000
102aaf5c0:	add	x3, x3, #0xdc8
102aaf5c4:	add	x27, sp, #0x588
102aaf5c8:	stp	x3, x0, [x27]
102aaf5cc:	adrp	x0, 2526 ; 0x10348d000
102aaf5d0:	add	x0, x0, #0x364
102aaf5d4:	mov	x1, #0x1d
102aaf5d8:	add	x2, sp, #0x578
102aaf5dc:	orr	x3, xzr, #0x2
102aaf5e0:	mov	x4, x3
102aaf5e4:	bl	0x100112000
102aaf5e8:	adrp	x2, 2076 ; 0x1032cb000
102aaf5ec:	add	x2, x2, #0x6a8
102aaf5f0:	orr	x3, xzr, #0x3
102aaf5f4:	mov	x4, x0
102aaf5f8:	mov	x5, x1
102aaf5fc:	mov	x6, xzr
102aaf600:	mov	x7, xzr
102aaf604:	ldr	x0, [sp, #0xc8]
102aaf608:	ldr	x1, [sp, #0x278]
102aaf60c:	bl	0x10039c970
102aaf610:	cbnz	x1, 0x102aafabc
102aaf614:	ldr	x1, [sp, #0x5d8]
102aaf618:	cbz	x1, 0x102aaf634
102aaf61c:	str	x0, [sp, #0x1d0]
102aaf620:	mov	x2, x0
102aaf624:	mov	x0, x1
102aaf628:	mov	x1, x2
102aaf62c:	bl	0x102aaa890
102aaf630:	ldr	x0, [sp, #0x1d0]
102aaf634:	nop
102aaf638:	mov	x1, x0
102aaf63c:	ldr	x0, [sp, #0x290]
102aaf640:	bl	0x100389af0
102aaf644:	cbnz	x1, 0x102aaf988
102aaf648:	ldr	x3, [x0, #0x10]
102aaf64c:	cmp	x3, #0xc8
102aaf650:	b.ne	0x102aaf988
102aaf654:	str	x0, [sp, #0x1a0]
102aaf658:	ldp	x3, x4, [x0, #0x40]
102aaf65c:	str	x4, [sp, #0x1c0]
102aaf660:	cbz	x3, 0x102aaf680
102aaf664:	ldr	x1, [x3, #0x8]
102aaf668:	adrp	x5, 38612 ; 0x10c183000
102aaf66c:	add	x5, x5, #0x300
102aaf670:	ldar	x6, [x5]
102aaf674:	ldr	x7, [x6]
102aaf678:	ldr	w3, [x3, #0x10]
102aaf67c:	b	0x102aafb40
102aaf680:	str	x3, [sp, #0x2f0]
102aaf684:	orr	x0, xzr, #0x18
102aaf688:	adrp	x1, 23786 ; 0x108799000
102aaf68c:	add	x1, x1, #0x810
102aaf690:	orr	x2, xzr, #0x1
102aaf694:	bl	0x100022040
102aaf698:	ldr	x3, [sp, #0x2f0]
102aaf69c:	str	x3, [x0]
102aaf6a0:	adrp	x27, 38915 ; 0x10c2b2000
102aaf6a4:	ldr	w3, [x27, #0x360]
102aaf6a8:	cbnz	w3, 0x102aaf6b4
102aaf6ac:	ldr	x2, [sp, #0x1c0]
102aaf6b0:	b	0x102aaf6c0
102aaf6b4:	bl	0x100091dd0
102aaf6b8:	ldr	x2, [sp, #0x1c0]
102aaf6bc:	str	x2, [x25]
102aaf6c0:	str	x2, [x0, #0x8]
102aaf6c4:	mov	x2, #0x1
102aaf6c8:	movk	x2, #0xa0, lsl #16
102aaf6cc:	str	x2, [x0, #0x10]
102aaf6d0:	mov	x1, x0
102aaf6d4:	adrp	x0, 25737 ; 0x108f38000
102aaf6d8:	add	x0, x0, #0x1c8
102aaf6dc:	bl	0x1000ed670
102aaf6e0:	str	x0, [sp, #0x1d8]
102aaf6e4:	str	x3, [sp, #0xa8]
102aaf6e8:	stp	x1, x2, [sp, #0x70]
102aaf6ec:	ldr	x2, [sp, #0x1a0]
102aaf6f0:	ldp	x2, x0, [x2, #0x40]
102aaf6f4:	ldr	x2, [x2, #0x18]
102aaf6f8:	blr	x2
102aaf6fc:	ldr	x0, [sp, #0xa8]
102aaf700:	cbnz	x0, 0x102aafadc
102aaf704:	ldr	x8, [sp, #0x70]
102aaf708:	cmp	x8, #0xa00, lsl #12
102aaf70c:	b.gt	0x102aafadc
102aaf710:	mov	x0, #0x28
102aaf714:	adrp	x1, 23809 ; 0x1087b0000
102aaf718:	add	x1, x1, #0xe20
102aaf71c:	orr	x2, xzr, #0x1
102aaf720:	bl	0x100022750
102aaf724:	str	x0, [sp, #0x5b0]
102aaf728:	adrp	x3, 25736 ; 0x108f37000
102aaf72c:	add	x3, x3, #0xd08
102aaf730:	adrp	x4, 38692 ; 0x10c1d3000
102aaf734:	add	x4, x4, #0x7e0
102aaf738:	add	x27, sp, #0x598
102aaf73c:	stp	x3, x4, [x27]
102aaf740:	ldp	x1, x2, [sp, #0x70]
102aaf744:	adrp	x3, 21051 ; 0x107cea000
102aaf748:	add	x3, x3, #0x5b0
102aaf74c:	mov	x4, x0
102aaf750:	add	x5, sp, #0x598
102aaf754:	orr	x6, xzr, #0x1
102aaf758:	mov	x7, x6
102aaf75c:	ldr	x0, [sp, #0x1d8]
102aaf760:	bl	0x10021d2d0
102aaf764:	cbnz	x0, 0x102aafad0
102aaf768:	ldr	x8, [sp, #0x5b0]
102aaf76c:	ldp	x9, x10, [x8]
102aaf770:	cbz	x10, 0x102aafad0
102aaf774:	ldp	x2, x1, [sp, #0x118]
102aaf778:	ldr	x4, [sp, #0x2c0]
102aaf77c:	b	0x102aaf7a4
102aaf780:	ldr	x11, [sp, #0x2d8]
102aaf784:	add	x9, x11, #0x60
102aaf788:	ldr	x11, [sp, #0x150]
102aaf78c:	sub	x10, x11, #0x1
102aaf790:	ldr	x8, [sp, #0x5b0]
102aaf794:	mov	x4, x0
102aaf798:	mov	x3, x1
102aaf79c:	mov	x1, x2
102aaf7a0:	mov	x2, x3
102aaf7a4:	cmp	x10, #0x0
102aaf7a8:	b.le	0x102aaf54c
102aaf7ac:	str	x4, [sp, #0x2b0]
102aaf7b0:	str	x10, [sp, #0x150]
102aaf7b4:	stp	x1, x2, [sp, #0x108]
102aaf7b8:	str	x9, [sp, #0x2d8]
102aaf7bc:	ldp	x0, x11, [x9]
102aaf7c0:	ldp	x12, x13, [x9, #0x40]
102aaf7c4:	add	x14, sp, #0x1f0
102aaf7c8:	ldp	q16, q17, [x9]
102aaf7cc:	stp	q16, q17, [x14]
102aaf7d0:	ldp	q16, q17, [x9, #0x20]
102aaf7d4:	stp	q16, q17, [x14, #0x20]
102aaf7d8:	ldp	q16, q17, [x9, #0x40]
102aaf7dc:	stp	q16, q17, [x14, #0x40]
102aaf7e0:	cbz	x13, 0x102aaf810
102aaf7e4:	nop
102aaf7e8:	mov	x14, xzr
102aaf7ec:	mov	x15, #0x6567
102aaf7f0:	movk	x15, #0x656e, lsl #16
102aaf7f4:	movk	x15, #0x6172, lsl #32
102aaf7f8:	movk	x15, #0x6574, lsl #48
102aaf7fc:	mov	x16, #0x4365
102aaf800:	movk	x16, #0x6e6f, lsl #16
102aaf804:	movk	x16, #0x6574, lsl #32
102aaf808:	movk	x16, #0x746e, lsl #48
102aaf80c:	b	0x102aafaec
102aaf810:	mov	x1, x11
102aaf814:	bl	0x100132910
102aaf818:	nop
102aaf81c:	cmp	x1, #0x7
102aaf820:	b.lt	0x102aaf868
102aaf824:	ldrsw	x8, [x0]
102aaf828:	ldursw	x9, [x0, #0x3]
102aaf82c:	mov	x10, #0x6f6d
102aaf830:	movk	x10, #0x6564, lsl #16
102aaf834:	cmp	w8, w10
102aaf838:	cset	x8, eq
102aaf83c:	mov	x10, #0x6c65
102aaf840:	movk	x10, #0x2f73, lsl #16
102aaf844:	cmp	w9, w10
102aaf848:	cset	x9, eq
102aaf84c:	and	x8, x8, x9
102aaf850:	tbz	w8, #0x0, 0x102aaf868
102aaf854:	sub	x1, x1, #0x7
102aaf858:	neg	x8, x1
102aaf85c:	asr	x8, x8, #63
102aaf860:	and	x8, x8, #0x7
102aaf864:	add	x0, x0, x8
102aaf868:	cbnz	x1, 0x102aaf878
102aaf86c:	ldp	x2, x1, [sp, #0x108]
102aaf870:	ldr	x0, [sp, #0x2b0]
102aaf874:	b	0x102aaf780
102aaf878:	ldr	x8, [sp, #0x110]
102aaf87c:	add	x8, x8, #0x1
102aaf880:	add	x2, sp, #0x398
102aaf884:	stp	xzr, xzr, [x2]
102aaf888:	stp	xzr, xzr, [x2, #0x10]
102aaf88c:	stp	xzr, xzr, [x2, #0x20]
102aaf890:	stp	xzr, xzr, [x2, #0x30]
102aaf894:	stp	xzr, xzr, [x2, #0x40]
102aaf898:	stp	xzr, xzr, [x2, #0x50]
102aaf89c:	stp	xzr, xzr, [x2, #0x60]
102aaf8a0:	stp	xzr, xzr, [x2, #0x70]
102aaf8a4:	str	xzr, [x2, #0x80]
102aaf8a8:	add	x27, sp, #0x398
102aaf8ac:	stp	x0, x1, [x27]
102aaf8b0:	add	x27, sp, #0x200
102aaf8b4:	ldp	x9, x10, [x27]
102aaf8b8:	add	x27, sp, #0x3a8
102aaf8bc:	stp	x9, x10, [x27]
102aaf8c0:	ldr	x9, [sp, #0x220]
102aaf8c4:	str	x9, [sp, #0x3d8]
102aaf8c8:	ldr	x9, [sp, #0x228]
102aaf8cc:	str	x9, [sp, #0x3e0]
102aaf8d0:	ldr	x9, [sp, #0x248]
102aaf8d4:	str	x9, [sp, #0x3e8]
102aaf8d8:	ldr	x9, [sp, #0x108]
102aaf8dc:	cmp	x9, x8
102aaf8e0:	b.lo	0x102aaf8f4
102aaf8e4:	mov	x1, x8
102aaf8e8:	ldr	x0, [sp, #0x2b0]
102aaf8ec:	mov	x2, x9
102aaf8f0:	b	0x102aaf910
102aaf8f4:	ldr	x0, [sp, #0x2b0]
102aaf8f8:	mov	x1, x8
102aaf8fc:	mov	x2, x9
102aaf900:	orr	x3, xzr, #0x1
102aaf904:	adrp	x4, 25408 ; 0x108def000
102aaf908:	add	x4, x4, #0x8f0
102aaf90c:	bl	0x10008c680
102aaf910:	add	x8, x1, x1, lsl #4
102aaf914:	lsl	x8, x8, #3
102aaf918:	sub	x8, x8, #0x88
102aaf91c:	add	x8, x0, x8
102aaf920:	adrp	x27, 38915 ; 0x10c2b2000
102aaf924:	ldr	w9, [x27, #0x360]
102aaf928:	cbz	w9, 0x102aaf958
102aaf92c:	str	x0, [sp, #0x2a8]
102aaf930:	stp	x2, x1, [sp, #0xf8]
102aaf934:	str	x8, [sp, #0x2c8]
102aaf938:	adrp	x0, 25408 ; 0x108def000
102aaf93c:	add	x0, x0, #0x8f0
102aaf940:	mov	x1, x8
102aaf944:	add	x2, sp, #0x398
102aaf948:	bl	0x100025140
102aaf94c:	ldr	x0, [sp, #0x2a8]
102aaf950:	ldp	x2, x1, [sp, #0xf8]
102aaf954:	ldr	x8, [sp, #0x2c8]
102aaf958:	add	x9, sp, #0x398
102aaf95c:	ldp	q16, q17, [x9]
102aaf960:	stp	q16, q17, [x8]
102aaf964:	ldp	q16, q17, [x9, #0x20]
102aaf968:	stp	q16, q17, [x8, #0x20]
102aaf96c:	ldp	q16, q17, [x9, #0x40]
102aaf970:	stp	q16, q17, [x8, #0x40]
102aaf974:	ldp	q16, q17, [x9, #0x60]
102aaf978:	stp	q16, q17, [x8, #0x60]
102aaf97c:	ldr	x25, [x9, #0x80]
102aaf980:	str	x25, [x8, #0x80]
102aaf984:	b	0x102aaf780
102aaf988:	str	x2, [sp, #0x260]
102aaf98c:	str	x1, [sp, #0xa8]
102aaf990:	cbnz	x0, 0x102aaf99c
102aaf994:	mov	x0, xzr
102aaf998:	b	0x102aaf9b8
102aaf99c:	ldp	x1, x2, [x0, #0x40]
102aaf9a0:	ldr	x1, [x1, #0x18]
102aaf9a4:	ldr	x3, [x0, #0x10]
102aaf9a8:	str	x3, [sp, #0x68]
102aaf9ac:	mov	x0, x2
102aaf9b0:	blr	x1
102aaf9b4:	ldr	x0, [sp, #0x68]
102aaf9b8:	str	x0, [sp, #0x68]
102aaf9bc:	orr	x0, xzr, #0x30
102aaf9c0:	adrp	x1, 22939 ; 0x10844a000
102aaf9c4:	add	x1, x1, #0xb38
102aaf9c8:	orr	x2, xzr, #0x1
102aaf9cc:	bl	0x100022750
102aaf9d0:	str	x0, [sp, #0x2b8]
102aaf9d4:	ldr	x3, [sp, #0x88]
102aaf9d8:	add	x0, x3, #0x1
102aaf9dc:	bl	0x100086f50
102aaf9e0:	adrp	x3, 22862 ; 0x1083fd000
102aaf9e4:	add	x3, x3, #0x8
102aaf9e8:	ldr	x4, [sp, #0x2b8]
102aaf9ec:	str	x3, [x4]
102aaf9f0:	adrp	x27, 38915 ; 0x10c2b2000
102aaf9f4:	ldr	w3, [x27, #0x360]
102aaf9f8:	cbz	w3, 0x102aafa08
102aaf9fc:	ldr	x1, [x4, #0x8]
102aafa00:	bl	0x100091de0
102aafa04:	stp	x0, x1, [x25]
102aafa08:	str	x0, [x4, #0x8]
102aafa0c:	ldr	x0, [sp, #0x68]
102aafa10:	bl	0x100086f50
102aafa14:	adrp	x1, 22862 ; 0x1083fd000
102aafa18:	add	x1, x1, #0x8
102aafa1c:	ldr	x8, [sp, #0x2b8]
102aafa20:	str	x1, [x8, #0x10]
102aafa24:	adrp	x27, 38915 ; 0x10c2b2000
102aafa28:	ldr	w1, [x27, #0x360]
102aafa2c:	cbz	w1, 0x102aafa3c
102aafa30:	ldr	x11, [x8, #0x18]
102aafa34:	bl	0x100091de0
102aafa38:	stp	x0, x11, [x25]
102aafa3c:	str	x0, [x8, #0x18]
102aafa40:	ldr	x0, [sp, #0xa8]
102aafa44:	cbz	x0, 0x102aafa50
102aafa48:	ldr	x1, [x0, #0x8]
102aafa4c:	b	0x102aafa54
102aafa50:	mov	x1, x0
102aafa54:	str	x1, [x8, #0x20]
102aafa58:	adrp	x27, 38915 ; 0x10c2b2000
102aafa5c:	ldr	w11, [x27, #0x360]
102aafa60:	cbnz	w11, 0x102aafa6c
102aafa64:	ldr	x12, [sp, #0x260]
102aafa68:	b	0x102aafa7c
102aafa6c:	ldr	x11, [x8, #0x28]
102aafa70:	bl	0x100091de0
102aafa74:	ldr	x12, [sp, #0x260]
102aafa78:	stp	x12, x11, [x25]
102aafa7c:	str	x12, [x8, #0x28]
102aafa80:	ldr	x0, [sp, #0xc8]
102aafa84:	ldr	x1, [sp, #0x278]
102aafa88:	orr	x2, xzr, #0x1
102aafa8c:	orr	x3, xzr, #0x1
102aafa90:	mov	x4, xzr
102aafa94:	mov	x5, xzr
102aafa98:	adrp	x6, 2771 ; 0x103582000
102aafa9c:	add	x6, x6, #0x9f1
102aafaa0:	mov	x7, #0x6d
102aafaa4:	orr	x9, xzr, #0x3
102aafaa8:	mov	x10, x9
102aafaac:	bl	0x10025ade0
102aafab0:	ldp	x2, x1, [sp, #0x118]
102aafab4:	ldr	x4, [sp, #0x2c0]
102aafab8:	b	0x102aafac4
102aafabc:	ldp	x2, x1, [sp, #0x118]
102aafac0:	ldr	x4, [sp, #0x2c0]
102aafac4:	mov	x0, x2
102aafac8:	mov	x2, x4
102aafacc:	b	0x102aaefbc
102aafad0:	ldp	x2, x1, [sp, #0x118]
102aafad4:	ldr	x4, [sp, #0x2c0]
102aafad8:	b	0x102aafac4
102aafadc:	ldp	x2, x1, [sp, #0x118]
102aafae0:	ldr	x4, [sp, #0x2c0]
102aafae4:	b	0x102aafac4
102aafae8:	add	x14, x14, #0x1
102aafaec:	cmp	x14, x13
102aafaf0:	b.ge	0x102aafb28
102aafaf4:	add	x17, x12, x14, lsl #4
102aafaf8:	ldp	x17, x19, [x17]
102aafafc:	cmp	x19, #0xf
102aafb00:	b.ne	0x102aafae8
102aafb04:	ldr	x19, [x17]
102aafb08:	ldur	x17, [x17, #0x7]
102aafb0c:	cmp	x19, x15
102aafb10:	cset	x19, eq
102aafb14:	cmp	x17, x16
102aafb18:	cset	x17, eq
102aafb1c:	and	x17, x19, x17
102aafb20:	tbz	w17, #0x0, 0x102aafae8
102aafb24:	b	0x102aafb2c
102aafb28:	mov	x14, #-0x1
102aafb2c:	tbz	x14, #0x3f, 0x102aaf810
102aafb30:	mov	x1, x2
102aafb34:	ldr	x2, [sp, #0x108]
102aafb38:	mov	x0, x4
102aafb3c:	b	0x102aaf780
102aafb40:	and	x8, x3, x7
102aafb44:	lsl	x8, x8, #4
102aafb48:	add	x8, x8, #0x8
102aafb4c:	ldr	x9, [x6, x8]
102aafb50:	add	x8, x6, x8
102aafb54:	cmp	x9, x1
102aafb58:	b.eq	0x102aafb74
102aafb5c:	add	x3, x3, #0x1
102aafb60:	cbnz	x9, 0x102aafb40
102aafb64:	mov	x0, x5
102aafb68:	bl	0x10001dc30
102aafb6c:	mov	x3, x0
102aafb70:	b	0x102aaf680
102aafb74:	ldr	x3, [x8, #0x8]
102aafb78:	b	0x102aaf680
102aafb7c:	bl	0x1000920b0
102aafb80:	add	x4, x4, #0x1
102aafb84:	cmp	x4, x7
102aafb88:	b.ge	0x102aafbc0
102aafb8c:	add	x13, x6, x4, lsl #4
102aafb90:	ldp	x13, x14, [x13]
102aafb94:	cmp	x14, #0xf
102aafb98:	b.ne	0x102aafb80
102aafb9c:	ldr	x14, [x13]
102aafba0:	ldur	x13, [x13, #0x7]
102aafba4:	cmp	x14, x11
102aafba8:	cset	x14, eq
102aafbac:	cmp	x13, x12
102aafbb0:	cset	x13, eq
102aafbb4:	and	x13, x14, x13
102aafbb8:	tbz	w13, #0x0, 0x102aafb80
102aafbbc:	b	0x102aafbc4
102aafbc0:	mov	x4, #-0x1
102aafbc4:	tbz	x4, #0x3f, 0x102aaf37c
102aafbc8:	mov	x1, x3
102aafbcc:	mov	x0, x5
102aafbd0:	b	0x102aaf2e8
102aafbd4:	and	x8, x3, x7
102aafbd8:	lsl	x8, x8, #4
102aafbdc:	add	x8, x8, #0x8
102aafbe0:	ldr	x9, [x6, x8]
102aafbe4:	add	x8, x6, x8
102aafbe8:	cmp	x9, x1
102aafbec:	b.eq	0x102aafc08
102aafbf0:	add	x3, x3, #0x1
102aafbf4:	cbnz	x9, 0x102aafbd4
102aafbf8:	mov	x0, x5
102aafbfc:	bl	0x10001dc30
102aafc00:	mov	x3, x0
102aafc04:	b	0x102aaee0c
102aafc08:	ldr	x3, [x8, #0x8]
102aafc0c:	b	0x102aaee0c
102aafc10:	bl	0x10004cdc0
102aafc14:	ldr	x0, [sp, #0x1b0]
102aafc18:	ldp	x1, x2, [sp, #0x180]
102aafc1c:	ldp	x29, x30, [sp, #-0x8]
102aafc20:	add	sp, sp, #0x5d0
102aafc24:	ret
102aafc28:	stp	x0, x1, [sp, #0x8]
102aafc2c:	stp	x2, x3, [sp, #0x18]
102aafc30:	stp	x4, x5, [sp, #0x28]
102aafc34:	stp	x6, x7, [sp, #0x38]
102aafc38:	str	x8, [sp, #0x48]
102aafc3c:	mov	x3, x30
102aafc40:	bl	0x10008fe50
102aafc44:	ldp	x0, x1, [sp, #0x8]
102aafc48:	ldp	x2, x3, [sp, #0x18]
102aafc4c:	ldp	x4, x5, [sp, #0x28]
102aafc50:	ldp	x6, x7, [sp, #0x38]
102aafc54:	ldr	x8, [sp, #0x48]
102aafc58:	b	0x102aae6f0
102aafc5c:	udf	#0x0

# ====== 0x102aafc60  google3/third_party/jetski/gateway/gateway.buildDefaultGatewayCatalog ======
102aafc60:	ldr	x16, [x28, #0x10]
102aafc64:	sub	x17, sp, #0x170
102aafc68:	cmp	x17, x16
102aafc6c:	b.ls	0x102aafcf0
102aafc70:	sub	x20, sp, #0x1f0
102aafc74:	stp	x29, x30, [x20, #-0x8]
102aafc78:	mov	sp, x20
102aafc7c:	sub	x29, sp, #0x8
102aafc80:	str	x0, [sp, #0x1f8]
102aafc84:	str	x2, [sp, #0x208]
102aafc88:	add	x8, sp, #0x50
102aafc8c:	adrp	x9, 19659 ; 0x10777a000
102aafc90:	add	x9, x9, #0xed0
102aafc94:	orr	x24, xzr, #0x6
102aafc98:	ldp	q16, q17, [x9], #0x20
102aafc9c:	stp	q16, q17, [x8], #0x20
102aafca0:	ldp	q16, q17, [x9], #0x20
102aafca4:	stp	q16, q17, [x8], #0x20
102aafca8:	sub	x24, x24, #0x1
102aafcac:	cbnz	x24, 0x102aafc98
102aafcb0:	ldr	q16, [x9]
102aafcb4:	str	q16, [x8]
102aafcb8:	ldr	x25, [x9, #0x10]
102aafcbc:	str	x25, [x8, #0x10]
102aafcc0:	mov	x5, x2
102aafcc4:	mov	x6, x3
102aafcc8:	mov	x7, x4
102aafccc:	orr	x2, xzr, #0x3
102aafcd0:	mov	x3, x0
102aafcd4:	mov	x4, x1
102aafcd8:	add	x0, sp, #0x50
102aafcdc:	mov	x1, x2
102aafce0:	bl	0x102aacb20
102aafce4:	ldp	x29, x30, [sp, #-0x8]
102aafce8:	add	sp, sp, #0x1f0
102aafcec:	ret
102aafcf0:	stp	x0, x1, [sp, #0x8]
102aafcf4:	stp	x2, x3, [sp, #0x18]
102aafcf8:	str	x4, [sp, #0x28]
102aafcfc:	mov	x3, x30
102aafd00:	bl	0x10008fe50
102aafd04:	ldp	x0, x1, [sp, #0x8]
102aafd08:	ldp	x2, x3, [sp, #0x18]
102aafd0c:	ldr	x4, [sp, #0x28]
102aafd10:	b	0x102aafc60
102aafd14:	udf	#0x0
102aafd18:	udf	#0x0
102aafd1c:	udf	#0x0

# ====== 0x102aafd20  google3/third_party/jetski/gateway/gateway.(*AuthProvider).configureClientCertificate.func1 ======
102aafd20:	ldr	x16, [x28, #0x10]
102aafd24:	cmp	sp, x16
102aafd28:	b.ls	0x102aafd5c
102aafd2c:	str	x30, [sp, #-0x30]!
102aafd30:	stur	x29, [sp, #-0x8]
102aafd34:	sub	x29, sp, #0x8
102aafd38:	ldr	x0, [x26, #0x8]
102aafd3c:	adrp	x1, 25838 ; 0x108f9d000
102aafd40:	add	x1, x1, #0x628
102aafd44:	adrp	x2, 38911 ; 0x10c2ae000
102aafd48:	add	x2, x2, #0x780
102aafd4c:	bl	0x102aaa3a0
102aafd50:	ldur	x29, [sp, #-0x8]
102aafd54:	ldr	x30, [sp], #0x30
102aafd58:	ret
102aafd5c:	mov	x3, x30
102aafd60:	bl	0x10008fdd0
102aafd64:	b	0x102aafd20
102aafd68:	udf	#0x0
102aafd6c:	udf	#0x0

# ====== 0x102aafd70  google3/third_party/jetski/gateway/gateway.(*AuthProvider).configureClientCertificate.deferwrap1 ======
102aafd70:	ldr	x16, [x28, #0x10]
102aafd74:	cmp	sp, x16
102aafd78:	b.ls	0x102aafd9c
102aafd7c:	str	x30, [sp, #-0x20]!
102aafd80:	stur	x29, [sp, #-0x8]
102aafd84:	sub	x29, sp, #0x8
102aafd88:	ldr	x0, [x26, #0x8]
102aafd8c:	bl	0x10009c510
102aafd90:	ldur	x29, [sp, #-0x8]
102aafd94:	ldr	x30, [sp], #0x20
102aafd98:	ret
102aafd9c:	mov	x3, x30
102aafda0:	bl	0x10008fdd0
102aafda4:	b	0x102aafd70
102aafda8:	udf	#0x0
102aafdac:	udf	#0x0

# ====== 0x102aafdb0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).AdminSettings.deferwrap1 ======
102aafdb0:	ldr	x16, [x28, #0x10]
102aafdb4:	cmp	sp, x16
102aafdb8:	b.ls	0x102aafe18
102aafdbc:	str	x30, [sp, #-0x20]!
102aafdc0:	stur	x29, [sp, #-0x8]
102aafdc4:	sub	x29, sp, #0x8
102aafdc8:	ldr	x0, [x26, #0x8]
102aafdcc:	ldrsb	x27, [x0]
102aafdd0:	add	x2, x0, #0x10
102aafdd4:	adrp	x27, 38911 ; 0x10c2ae000
102aafdd8:	ldrb	w3, [x27, #0x78e]
102aafddc:	tbz	w3, #0x0, 0x102aafdf0
102aafde0:	mov	x3, #-0x1
102aafde8:	add	x1, x1, x3
102aafdec:	b	0x102aafe04
102aafdf0:	mov	x3, #-0x1
102aafdf4:	ldaxr	w1, [x2]
102aafdf8:	add	x1, x1, x3
102aafdfc:	stlxr	w27, w1, [x2]
102aafe00:	cbnz	x27, 0x102aafdf4
102aafe04:	tbz	w1, #0x1f, 0x102aafe0c
102aafe08:	bl	0x10009c200
102aafe0c:	ldur	x29, [sp, #-0x8]
102aafe10:	ldr	x30, [sp], #0x20
102aafe14:	ret
102aafe18:	mov	x3, x30
102aafe1c:	bl	0x10008fdd0
102aafe20:	b	0x102aafdb0
102aafe24:	udf	#0x0
102aafe28:	udf	#0x0
102aafe2c:	udf	#0x0

# ====== 0x102aafe30  google3/third_party/jetski/gateway/gateway.(*AuthProvider).setLastDiscoveredCatalog.deferwrap1 ======
102aafe30:	ldr	x16, [x28, #0x10]
102aafe34:	cmp	sp, x16
102aafe38:	b.ls	0x102aafe5c
102aafe3c:	str	x30, [sp, #-0x20]!
102aafe40:	stur	x29, [sp, #-0x8]
102aafe44:	sub	x29, sp, #0x8
102aafe48:	ldr	x0, [x26, #0x8]
102aafe4c:	bl	0x10009c510
102aafe50:	ldur	x29, [sp, #-0x8]
102aafe54:	ldr	x30, [sp], #0x20
102aafe58:	ret
102aafe5c:	mov	x3, x30
102aafe60:	bl	0x10008fdd0
102aafe64:	b	0x102aafe30
102aafe68:	udf	#0x0
102aafe6c:	udf	#0x0

# ====== 0x102aafe70  google3/third_party/jetski/gateway/gateway.(*AuthProvider).getLastDiscoveredCatalog.deferwrap1 ======
102aafe70:	ldr	x16, [x28, #0x10]
102aafe74:	cmp	sp, x16
102aafe78:	b.ls	0x102aafed8
102aafe7c:	str	x30, [sp, #-0x20]!
102aafe80:	stur	x29, [sp, #-0x8]
102aafe84:	sub	x29, sp, #0x8
102aafe88:	ldr	x0, [x26, #0x8]
102aafe8c:	ldrsb	x27, [x0]
102aafe90:	add	x2, x0, #0x10
102aafe94:	adrp	x27, 38911 ; 0x10c2ae000
102aafe98:	ldrb	w3, [x27, #0x78e]
102aafe9c:	tbz	w3, #0x0, 0x102aafeb0
102aafea0:	mov	x3, #-0x1
102aafea8:	add	x1, x1, x3
102aafeac:	b	0x102aafec4
102aafeb0:	mov	x3, #-0x1
102aafeb4:	ldaxr	w1, [x2]
102aafeb8:	add	x1, x1, x3
102aafebc:	stlxr	w27, w1, [x2]
102aafec0:	cbnz	x27, 0x102aafeb4
102aafec4:	tbz	w1, #0x1f, 0x102aafecc
102aafec8:	bl	0x10009c200
102aafecc:	ldur	x29, [sp, #-0x8]
102aafed0:	ldr	x30, [sp], #0x20
102aafed4:	ret
102aafed8:	mov	x3, x30
102aafedc:	bl	0x10008fdd0
102aafee0:	b	0x102aafe70
102aafee4:	udf	#0x0
102aafee8:	udf	#0x0
102aafeec:	udf	#0x0

# ====== 0x102aafef0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetHTTPClient.deferwrap1 ======
102aafef0:	ldr	x16, [x28, #0x10]
102aafef4:	cmp	sp, x16
102aafef8:	b.ls	0x102aaff58
102aafefc:	str	x30, [sp, #-0x20]!
102aaff00:	stur	x29, [sp, #-0x8]
102aaff04:	sub	x29, sp, #0x8
102aaff08:	ldr	x0, [x26, #0x8]
102aaff0c:	ldrsb	x27, [x0]
102aaff10:	add	x2, x0, #0x10
102aaff14:	adrp	x27, 38911 ; 0x10c2ae000
102aaff18:	ldrb	w3, [x27, #0x78e]
102aaff1c:	tbz	w3, #0x0, 0x102aaff30
102aaff20:	mov	x3, #-0x1
102aaff28:	add	x1, x1, x3
102aaff2c:	b	0x102aaff44
102aaff30:	mov	x3, #-0x1
102aaff34:	ldaxr	w1, [x2]
102aaff38:	add	x1, x1, x3
102aaff3c:	stlxr	w27, w1, [x2]
102aaff40:	cbnz	x27, 0x102aaff34
102aaff44:	tbz	w1, #0x1f, 0x102aaff4c
102aaff48:	bl	0x10009c200
102aaff4c:	ldur	x29, [sp, #-0x8]
102aaff50:	ldr	x30, [sp], #0x20
102aaff54:	ret
102aaff58:	mov	x3, x30
102aaff5c:	bl	0x10008fdd0
102aaff60:	b	0x102aafef0
102aaff64:	udf	#0x0
102aaff68:	udf	#0x0
102aaff6c:	udf	#0x0

# ====== 0x102aaff70  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetCACertPool.deferwrap1 ======
102aaff70:	ldr	x16, [x28, #0x10]
102aaff74:	cmp	sp, x16
102aaff78:	b.ls	0x102aaffd8
102aaff7c:	str	x30, [sp, #-0x20]!
102aaff80:	stur	x29, [sp, #-0x8]
102aaff84:	sub	x29, sp, #0x8
102aaff88:	ldr	x0, [x26, #0x8]
102aaff8c:	ldrsb	x27, [x0]
102aaff90:	add	x2, x0, #0x10
102aaff94:	adrp	x27, 38911 ; 0x10c2ae000
102aaff98:	ldrb	w3, [x27, #0x78e]
102aaff9c:	tbz	w3, #0x0, 0x102aaffb0
102aaffa0:	mov	x3, #-0x1
102aaffa8:	add	x1, x1, x3
102aaffac:	b	0x102aaffc4
102aaffb0:	mov	x3, #-0x1
102aaffb4:	ldaxr	w1, [x2]
102aaffb8:	add	x1, x1, x3
102aaffbc:	stlxr	w27, w1, [x2]
102aaffc0:	cbnz	x27, 0x102aaffb4
102aaffc4:	tbz	w1, #0x1f, 0x102aaffcc
102aaffc8:	bl	0x10009c200
102aaffcc:	ldur	x29, [sp, #-0x8]
102aaffd0:	ldr	x30, [sp], #0x20
102aaffd4:	ret
102aaffd8:	mov	x3, x30
102aaffdc:	bl	0x10008fdd0
102aaffe0:	b	0x102aaff70
102aaffe4:	udf	#0x0
102aaffe8:	udf	#0x0
102aaffec:	udf	#0x0

# ====== 0x102aafff0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetCACertPath.deferwrap1 ======
102aafff0:	ldr	x16, [x28, #0x10]
102aafff4:	cmp	sp, x16
102aafff8:	b.ls	0x102ab0058
102aafffc:	str	x30, [sp, #-0x20]!
102ab0000:	stur	x29, [sp, #-0x8]
102ab0004:	sub	x29, sp, #0x8
102ab0008:	ldr	x0, [x26, #0x8]
102ab000c:	ldrsb	x27, [x0]
102ab0010:	add	x2, x0, #0x10
102ab0014:	adrp	x27, 38910 ; 0x10c2ae000
102ab0018:	ldrb	w3, [x27, #0x78e]
102ab001c:	tbz	w3, #0x0, 0x102ab0030
102ab0020:	mov	x3, #-0x1
102ab0028:	add	x1, x1, x3
102ab002c:	b	0x102ab0044
102ab0030:	mov	x3, #-0x1
102ab0034:	ldaxr	w1, [x2]
102ab0038:	add	x1, x1, x3
102ab003c:	stlxr	w27, w1, [x2]
102ab0040:	cbnz	x27, 0x102ab0034
102ab0044:	tbz	w1, #0x1f, 0x102ab004c
102ab0048:	bl	0x10009c200
102ab004c:	ldur	x29, [sp, #-0x8]
102ab0050:	ldr	x30, [sp], #0x20
102ab0054:	ret
102ab0058:	mov	x3, x30
102ab005c:	bl	0x10008fdd0
102ab0060:	b	0x102aafff0
102ab0064:	udf	#0x0
102ab0068:	udf	#0x0
102ab006c:	udf	#0x0

# ====== 0x102ab0070  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetProxyURL.deferwrap1 ======
102ab0070:	ldr	x16, [x28, #0x10]
102ab0074:	cmp	sp, x16
102ab0078:	b.ls	0x102ab00d8
102ab007c:	str	x30, [sp, #-0x20]!
102ab0080:	stur	x29, [sp, #-0x8]
102ab0084:	sub	x29, sp, #0x8
102ab0088:	ldr	x0, [x26, #0x8]
102ab008c:	ldrsb	x27, [x0]
102ab0090:	add	x2, x0, #0x10
102ab0094:	adrp	x27, 38910 ; 0x10c2ae000
102ab0098:	ldrb	w3, [x27, #0x78e]
102ab009c:	tbz	w3, #0x0, 0x102ab00b0
102ab00a0:	mov	x3, #-0x1
102ab00a8:	add	x1, x1, x3
102ab00ac:	b	0x102ab00c4
102ab00b0:	mov	x3, #-0x1
102ab00b4:	ldaxr	w1, [x2]
102ab00b8:	add	x1, x1, x3
102ab00bc:	stlxr	w27, w1, [x2]
102ab00c0:	cbnz	x27, 0x102ab00b4
102ab00c4:	tbz	w1, #0x1f, 0x102ab00cc
102ab00c8:	bl	0x10009c200
102ab00cc:	ldur	x29, [sp, #-0x8]
102ab00d0:	ldr	x30, [sp], #0x20
102ab00d4:	ret
102ab00d8:	mov	x3, x30
102ab00dc:	bl	0x10008fdd0
102ab00e0:	b	0x102ab0070
102ab00e4:	udf	#0x0
102ab00e8:	udf	#0x0
102ab00ec:	udf	#0x0

# ====== 0x102ab00f0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetProxyURLString.deferwrap1 ======
102ab00f0:	ldr	x16, [x28, #0x10]
102ab00f4:	cmp	sp, x16
102ab00f8:	b.ls	0x102ab0158
102ab00fc:	str	x30, [sp, #-0x20]!
102ab0100:	stur	x29, [sp, #-0x8]
102ab0104:	sub	x29, sp, #0x8
102ab0108:	ldr	x0, [x26, #0x8]
102ab010c:	ldrsb	x27, [x0]
102ab0110:	add	x2, x0, #0x10
102ab0114:	adrp	x27, 38910 ; 0x10c2ae000
102ab0118:	ldrb	w3, [x27, #0x78e]
102ab011c:	tbz	w3, #0x0, 0x102ab0130
102ab0120:	mov	x3, #-0x1
102ab0128:	add	x1, x1, x3
102ab012c:	b	0x102ab0144
102ab0130:	mov	x3, #-0x1
102ab0134:	ldaxr	w1, [x2]
102ab0138:	add	x1, x1, x3
102ab013c:	stlxr	w27, w1, [x2]
102ab0140:	cbnz	x27, 0x102ab0134
102ab0144:	tbz	w1, #0x1f, 0x102ab014c
102ab0148:	bl	0x10009c200
102ab014c:	ldur	x29, [sp, #-0x8]
102ab0150:	ldr	x30, [sp], #0x20
102ab0154:	ret
102ab0158:	mov	x3, x30
102ab015c:	bl	0x10008fdd0
102ab0160:	b	0x102ab00f0
102ab0164:	udf	#0x0
102ab0168:	udf	#0x0
102ab016c:	udf	#0x0

# ====== 0x102ab0170  google3/third_party/jetski/gateway/gateway.(*AuthProvider).SetHTTPClient.deferwrap1 ======
102ab0170:	ldr	x16, [x28, #0x10]
102ab0174:	cmp	sp, x16
102ab0178:	b.ls	0x102ab019c
102ab017c:	str	x30, [sp, #-0x20]!
102ab0180:	stur	x29, [sp, #-0x8]
102ab0184:	sub	x29, sp, #0x8
102ab0188:	ldr	x0, [x26, #0x8]
102ab018c:	bl	0x10009c510
102ab0190:	ldur	x29, [sp, #-0x8]
102ab0194:	ldr	x30, [sp], #0x20
102ab0198:	ret
102ab019c:	mov	x3, x30
102ab01a0:	bl	0x10008fdd0
102ab01a4:	b	0x102ab0170
102ab01a8:	udf	#0x0
102ab01ac:	udf	#0x0

# ====== 0x102ab01b0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetEndpointURL.deferwrap1 ======
102ab01b0:	ldr	x16, [x28, #0x10]
102ab01b4:	cmp	sp, x16
102ab01b8:	b.ls	0x102ab0218
102ab01bc:	str	x30, [sp, #-0x20]!
102ab01c0:	stur	x29, [sp, #-0x8]
102ab01c4:	sub	x29, sp, #0x8
102ab01c8:	ldr	x0, [x26, #0x8]
102ab01cc:	ldrsb	x27, [x0]
102ab01d0:	add	x2, x0, #0x10
102ab01d4:	adrp	x27, 38910 ; 0x10c2ae000
102ab01d8:	ldrb	w3, [x27, #0x78e]
102ab01dc:	tbz	w3, #0x0, 0x102ab01f0
102ab01e0:	mov	x3, #-0x1
102ab01e8:	add	x1, x1, x3
102ab01ec:	b	0x102ab0204
102ab01f0:	mov	x3, #-0x1
102ab01f4:	ldaxr	w1, [x2]
102ab01f8:	add	x1, x1, x3
102ab01fc:	stlxr	w27, w1, [x2]
102ab0200:	cbnz	x27, 0x102ab01f4
102ab0204:	tbz	w1, #0x1f, 0x102ab020c
102ab0208:	bl	0x10009c200
102ab020c:	ldur	x29, [sp, #-0x8]
102ab0210:	ldr	x30, [sp], #0x20
102ab0214:	ret
102ab0218:	mov	x3, x30
102ab021c:	bl	0x10008fdd0
102ab0220:	b	0x102ab01b0
102ab0224:	udf	#0x0
102ab0228:	udf	#0x0
102ab022c:	udf	#0x0

# ====== 0x102ab0230  google3/third_party/jetski/gateway/gateway.(*AuthProvider).GetWireProtocol.deferwrap1 ======
102ab0230:	ldr	x16, [x28, #0x10]
102ab0234:	cmp	sp, x16
102ab0238:	b.ls	0x102ab0298
102ab023c:	str	x30, [sp, #-0x20]!
102ab0240:	stur	x29, [sp, #-0x8]
102ab0244:	sub	x29, sp, #0x8
102ab0248:	ldr	x0, [x26, #0x8]
102ab024c:	ldrsb	x27, [x0]
102ab0250:	add	x2, x0, #0x10
102ab0254:	adrp	x27, 38910 ; 0x10c2ae000
102ab0258:	ldrb	w3, [x27, #0x78e]
102ab025c:	tbz	w3, #0x0, 0x102ab0270
102ab0260:	mov	x3, #-0x1
102ab0268:	add	x1, x1, x3
102ab026c:	b	0x102ab0284
102ab0270:	mov	x3, #-0x1
102ab0274:	ldaxr	w1, [x2]
102ab0278:	add	x1, x1, x3
102ab027c:	stlxr	w27, w1, [x2]
102ab0280:	cbnz	x27, 0x102ab0274
102ab0284:	tbz	w1, #0x1f, 0x102ab028c
102ab0288:	bl	0x10009c200
102ab028c:	ldur	x29, [sp, #-0x8]
102ab0290:	ldr	x30, [sp], #0x20
102ab0294:	ret
102ab0298:	mov	x3, x30
102ab029c:	bl	0x10008fdd0
102ab02a0:	b	0x102ab0230
102ab02a4:	udf	#0x0
102ab02a8:	udf	#0x0
102ab02ac:	udf	#0x0

# ====== 0x102ab02b0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).SetWireProtocol.deferwrap1 ======
102ab02b0:	ldr	x16, [x28, #0x10]
102ab02b4:	cmp	sp, x16
102ab02b8:	b.ls	0x102ab02dc
102ab02bc:	str	x30, [sp, #-0x20]!
102ab02c0:	stur	x29, [sp, #-0x8]
102ab02c4:	sub	x29, sp, #0x8
102ab02c8:	ldr	x0, [x26, #0x8]
102ab02cc:	bl	0x10009c510
102ab02d0:	ldur	x29, [sp, #-0x8]
102ab02d4:	ldr	x30, [sp], #0x20
102ab02d8:	ret
102ab02dc:	mov	x3, x30
102ab02e0:	bl	0x10008fdd0
102ab02e4:	b	0x102ab02b0
102ab02e8:	udf	#0x0
102ab02ec:	udf	#0x0

# ====== 0x102ab02f0  google3/third_party/jetski/gateway/gateway.(*AuthProvider).SetHTTPHeaders.deferwrap1 ======
102ab02f0:	ldr	x16, [x28, #0x10]
102ab02f4:	cmp	sp, x16
102ab02f8:	b.ls	0x102ab0358
102ab02fc:	str	x30, [sp, #-0x20]!
102ab0300:	stur	x29, [sp, #-0x8]
102ab0304:	sub	x29, sp, #0x8
102ab0308:	ldr	x0, [x26, #0x8]
102ab030c:	ldrsb	x27, [x0]
102ab0310:	add	x2, x0, #0x10
102ab0314:	adrp	x27, 38910 ; 0x10c2ae000
102ab0318:	ldrb	w3, [x27, #0x78e]
102ab031c:	tbz	w3, #0x0, 0x102ab0330
102ab0320:	mov	x3, #-0x1
102ab0328:	add	x1, x1, x3
102ab032c:	b	0x102ab0344
102ab0330:	mov	x3, #-0x1
102ab0334:	ldaxr	w1, [x2]
102ab0338:	add	x1, x1, x3
102ab033c:	stlxr	w27, w1, [x2]
102ab0340:	cbnz	x27, 0x102ab0334
102ab0344:	tbz	w1, #0x1f, 0x102ab034c
102ab0348:	bl	0x10009c200
102ab034c:	ldur	x29, [sp, #-0x8]
102ab0350:	ldr	x30, [sp], #0x20
102ab0354:	ret
102ab0358:	mov	x3, x30
102ab035c:	bl	0x10008fdd0
102ab0360:	b	0x102ab02f0
102ab0364:	udf	#0x0
102ab0368:	udf	#0x0
102ab036c:	udf	#0x0

# ====== 0x102ab0370  google3/third_party/jetski/gateway/gateway.(*AuthProvider).fetchRemoteModelCatalog.deferwrap1 ======
102ab0370:	ldr	x16, [x28, #0x10]
102ab0374:	cmp	sp, x16
102ab0378:	b.ls	0x102ab03a0
102ab037c:	str	x30, [sp, #-0x20]!
102ab0380:	stur	x29, [sp, #-0x8]
102ab0384:	sub	x29, sp, #0x8
102ab0388:	ldp	x1, x0, [x26, #0x8]
102ab038c:	ldr	x1, [x1, #0x18]
102ab0390:	blr	x1
102ab0394:	ldur	x29, [sp, #-0x8]
102ab0398:	ldr	x30, [sp], #0x20
102ab039c:	ret
102ab03a0:	mov	x3, x30
102ab03a4:	bl	0x10008fdd0
102ab03a8:	b	0x102ab0370
102ab03ac:	udf	#0x0

# ====== 0x102ab03b0  google3/third_party/jetski/gateway/gateway.NewHTTPTransportWithOptions.func1 ======
102ab03b0:	ldr	x16, [x28, #0x10]
102ab03b4:	sub	x17, sp, #0x30
102ab03b8:	cmp	x17, x16
102ab03bc:	b.ls	0x102ab04fc
102ab03c0:	str	x30, [sp, #-0xb0]!
102ab03c4:	stur	x29, [sp, #-0x8]
102ab03c8:	sub	x29, sp, #0x8
102ab03cc:	str	x0, [sp, #0xb8]
102ab03d0:	ldr	x2, [x0, #0x10]
102ab03d4:	ldp	x0, x1, [x2, #0x28]
102ab03d8:	bl	0x1002b03a0
102ab03dc:	cmp	x1, #0x9
102ab03e0:	b.ne	0x102ab0440
102ab03e4:	ldr	x3, [x0]
102ab03e8:	mov	x4, #0x6f6c
102ab03ec:	movk	x4, #0x6163, lsl #16
102ab03f0:	movk	x4, #0x686c, lsl #32
102ab03f4:	movk	x4, #0x736f, lsl #48
102ab03f8:	cmp	x3, x4
102ab03fc:	b.ne	0x102ab0414
102ab0400:	ldrb	w4, [x0, #0x8]
102ab0404:	cmp	w4, #0x74
102ab0408:	b.eq	0x102ab0464
102ab040c:	cmp	x1, #0x9
102ab0410:	b	0x102ab0418
102ab0414:	cmp	x1, #0x9
102ab0418:	b.ne	0x102ab0440
102ab041c:	mov	x4, #0x3231
102ab0420:	movk	x4, #0x2e37, lsl #16
102ab0424:	movk	x4, #0x2e30, lsl #32
102ab0428:	movk	x4, #0x2e30, lsl #48
102ab042c:	cmp	x3, x4
102ab0430:	b.ne	0x102ab0440
102ab0434:	ldrb	w3, [x0, #0x8]
102ab0438:	cmp	w3, #0x31
102ab043c:	b.eq	0x102ab0464
102ab0440:	cmp	x1, #0x3
102ab0444:	b.ne	0x102ab047c
102ab0448:	ldrh	w3, [x0]
102ab044c:	mov	x4, #0x3a3a
102ab0450:	cmp	w3, w4
102ab0454:	b.ne	0x102ab047c
102ab0458:	ldrb	w3, [x0, #0x2]
102ab045c:	cmp	w3, #0x31
102ab0460:	b.ne	0x102ab047c
102ab0464:	mov	x0, xzr
102ab0468:	mov	x1, xzr
102ab046c:	mov	x2, xzr
102ab0470:	ldur	x29, [sp, #-0x8]
102ab0474:	ldr	x30, [sp], #0xb0
102ab0478:	ret
102ab047c:	bl	0x101db07d0
102ab0480:	add	x1, sp, #0x30
102ab0484:	stp	xzr, xzr, [x1]
102ab0488:	stp	xzr, xzr, [x1, #0x10]
102ab048c:	stp	xzr, xzr, [x1, #0x20]
102ab0490:	stp	xzr, xzr, [x1, #0x30]
102ab0494:	stp	xzr, xzr, [x1, #0x40]
102ab0498:	stp	xzr, xzr, [x1, #0x50]
102ab049c:	stp	xzr, xzr, [x1, #0x60]
102ab04a0:	str	xzr, [x1, #0x70]
102ab04a4:	ldp	q0, q1, [x0]
102ab04a8:	add	x27, x0, #0x18
102ab04ac:	ldp	q2, q3, [x27]
102ab04b0:	stp	q0, q1, [sp, #0x30]
102ab04b4:	add	x27, sp, #0x48
102ab04b8:	stp	q2, q3, [x27]
102ab04bc:	mov	x0, x1
102ab04c0:	bl	0x101db0f40
102ab04c4:	adrp	x0, -3327 ; 0x101db1000
102ab04c8:	add	x0, x0, #0x940
102ab04cc:	add	x1, sp, #0x30
102ab04d0:	stp	x0, x1, [sp, #0x20]
102ab04d4:	ldr	x1, [sp, #0xb8]
102ab04d8:	ldr	x1, [x1, #0x10]
102ab04dc:	add	x26, sp, #0x20
102ab04e0:	mov	x0, x1
102ab04e4:	adrp	x2, -3327 ; 0x101db1000
102ab04e8:	add	x2, x2, #0x940
102ab04ec:	blr	x2
102ab04f0:	ldur	x29, [sp, #-0x8]
102ab04f4:	ldr	x30, [sp], #0xb0
102ab04f8:	ret
102ab04fc:	str	x0, [sp, #0x8]
102ab0500:	mov	x3, x30
102ab0504:	bl	0x10008fe50
102ab0508:	ldr	x0, [sp, #0x8]
102ab050c:	b	0x102ab03b0
