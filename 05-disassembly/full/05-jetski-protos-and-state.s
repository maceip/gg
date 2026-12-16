
# ====== 0x100c46570  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.PostOnboardingStepType.Enum ======
100c46570:	ldr	x16, [x28, #0x10]
100c46574:	cmp	sp, x16
100c46578:	b.ls	0x100c465b4
100c4657c:	str	x30, [sp, #-0x40]!
100c46580:	stur	x29, [sp, #-0x8]
100c46584:	sub	x29, sp, #0x8
100c46588:	str	w0, [sp, #0x48]
100c4658c:	orr	x0, xzr, #0x4
100c46590:	adrp	x1, 31854 ; 0x1088b4000
100c46594:	add	x1, x1, #0x670
100c46598:	orr	x2, xzr, #0x1
100c4659c:	bl	0x100023230
100c465a0:	ldrsw	x3, [sp, #0x48]
100c465a4:	str	w3, [x0]
100c465a8:	ldur	x29, [sp, #-0x8]
100c465ac:	ldr	x30, [sp], #0x40
100c465b0:	ret
100c465b4:	str	w0, [sp, #0x8]
100c465b8:	mov	x3, x30
100c465bc:	bl	0x10008fe50
100c465c0:	ldrsw	x0, [sp, #0x8]
100c465c4:	b	0x100c46570
100c465c8:	udf	#0x0
100c465cc:	udf	#0x0

# ====== 0x100c465d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.PostOnboardingStepType.String ======
100c465d0:	ldr	x16, [x28, #0x10]
100c465d4:	cmp	sp, x16
100c465d8:	b.ls	0x100c46620
100c465dc:	str	x30, [sp, #-0x30]!
100c465e0:	stur	x29, [sp, #-0x8]
100c465e4:	sub	x29, sp, #0x8
100c465e8:	adrp	x27, 46630 ; 0x10c26c000
100c465ec:	add	x27, x27, #0x460
100c465f0:	ldp	x1, x2, [x27]
100c465f4:	cbz	x2, 0x100c46618
100c465f8:	str	w0, [sp, #0x38]
100c465fc:	mov	x0, x1
100c46600:	bl	0x100467c10
100c46604:	ldrsw	x2, [sp, #0x38]
100c46608:	bl	0x10043b580
100c4660c:	ldur	x29, [sp, #-0x8]
100c46610:	ldr	x30, [sp], #0x30
100c46614:	ret
100c46618:	bl	0x1000920b0
100c4661c:	nop
100c46620:	str	w0, [sp, #0x8]
100c46624:	mov	x3, x30
100c46628:	bl	0x10008fe50
100c4662c:	ldrsw	x0, [sp, #0x8]
100c46630:	b	0x100c465d0
100c46634:	udf	#0x0
100c46638:	udf	#0x0
100c4663c:	udf	#0x0

# ====== 0x100c46640  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.PostOnboardingStepType.Descriptor ======
100c46640:	ldr	x16, [x28, #0x10]
100c46644:	cmp	sp, x16
100c46648:	b.ls	0x100c46680
100c4664c:	str	x30, [sp, #-0x20]!
100c46650:	stur	x29, [sp, #-0x8]
100c46654:	sub	x29, sp, #0x8
100c46658:	adrp	x27, 46630 ; 0x10c26c000
100c4665c:	add	x27, x27, #0x460
100c46660:	ldp	x0, x1, [x27]
100c46664:	cbz	x1, 0x100c46678
100c46668:	bl	0x100467c10
100c4666c:	ldur	x29, [sp, #-0x8]
100c46670:	ldr	x30, [sp], #0x20
100c46674:	ret
100c46678:	bl	0x1000920b0
100c4667c:	nop
100c46680:	mov	x3, x30
100c46684:	bl	0x10008fe50
100c46688:	b	0x100c46640
100c4668c:	udf	#0x0

# ====== 0x100c46690  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.PostOnboardingStepType.Type ======
100c46690:	ldr	x16, [x28, #0x10]
100c46694:	cmp	sp, x16
100c46698:	b.ls	0x100c466d4
100c4669c:	str	x30, [sp, #-0x10]!
100c466a0:	stur	x29, [sp, #-0x8]
100c466a4:	sub	x29, sp, #0x8
100c466a8:	adrp	x27, 46630 ; 0x10c26c000
100c466ac:	add	x27, x27, #0x460
100c466b0:	ldp	x1, x2, [x27]
100c466b4:	cbz	x2, 0x100c466cc
100c466b8:	adrp	x0, 33607 ; 0x108f8d000
100c466bc:	add	x0, x0, #0xcb8
100c466c0:	ldur	x29, [sp, #-0x8]
100c466c4:	ldr	x30, [sp], #0x10
100c466c8:	ret
100c466cc:	bl	0x1000920b0
100c466d0:	nop
100c466d4:	mov	x3, x30
100c466d8:	bl	0x10008fe50
100c466dc:	b	0x100c46690

# ====== 0x100c466e0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.PostOnboardingStepType.Number ======
100c466e0:	ret
100c466e4:	udf	#0x0
100c466e8:	udf	#0x0
100c466ec:	udf	#0x0

# ====== 0x100c466f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.PostOnboardingStepType.EnumDescriptor ======
100c466f0:	ldr	x16, [x28, #0x10]
100c466f4:	cmp	sp, x16
100c466f8:	b.ls	0x100c46748
100c466fc:	str	x30, [sp, #-0x50]!
100c46700:	stur	x29, [sp, #-0x8]
100c46704:	sub	x29, sp, #0x8
100c46708:	bl	0x100c4b580
100c4670c:	stp	x1, x0, [sp, #0x38]
100c46710:	str	x2, [sp, #0x30]
100c46714:	orr	x0, xzr, #0x8
100c46718:	adrp	x1, 30732 ; 0x108452000
100c4671c:	add	x1, x1, #0x500
100c46720:	orr	x2, xzr, #0x1
100c46724:	bl	0x100023230
100c46728:	ldp	x2, x1, [sp, #0x30]
100c4672c:	mov	x3, x0
100c46730:	orr	x4, xzr, #0x1
100c46734:	mov	x5, x4
100c46738:	ldr	x0, [sp, #0x40]
100c4673c:	ldur	x29, [sp, #-0x8]
100c46740:	ldr	x30, [sp], #0x50
100c46744:	ret
100c46748:	mov	x3, x30
100c4674c:	bl	0x10008fe50
100c46750:	b	0x100c466f0
100c46754:	udf	#0x0
100c46758:	udf	#0x0
100c4675c:	udf	#0x0

# ====== 0x100c46760  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.AgentEnvironment.Enum ======
100c46760:	ldr	x16, [x28, #0x10]
100c46764:	cmp	sp, x16
100c46768:	b.ls	0x100c467a4
100c4676c:	str	x30, [sp, #-0x40]!
100c46770:	stur	x29, [sp, #-0x8]
100c46774:	sub	x29, sp, #0x8
100c46778:	str	w0, [sp, #0x48]
100c4677c:	orr	x0, xzr, #0x4
100c46780:	adrp	x1, 31854 ; 0x1088b4000
100c46784:	add	x1, x1, #0x350
100c46788:	orr	x2, xzr, #0x1
100c4678c:	bl	0x100023230
100c46790:	ldrsw	x3, [sp, #0x48]
100c46794:	str	w3, [x0]
100c46798:	ldur	x29, [sp, #-0x8]
100c4679c:	ldr	x30, [sp], #0x40
100c467a0:	ret
100c467a4:	str	w0, [sp, #0x8]
100c467a8:	mov	x3, x30
100c467ac:	bl	0x10008fe50
100c467b0:	ldrsw	x0, [sp, #0x8]
100c467b4:	b	0x100c46760
100c467b8:	udf	#0x0
100c467bc:	udf	#0x0

# ====== 0x100c467c0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.AgentEnvironment.String ======
100c467c0:	ldr	x16, [x28, #0x10]
100c467c4:	cmp	sp, x16
100c467c8:	b.ls	0x100c46814
100c467cc:	str	x30, [sp, #-0x30]!
100c467d0:	stur	x29, [sp, #-0x8]
100c467d4:	sub	x29, sp, #0x8
100c467d8:	adrp	x27, 46630 ; 0x10c26c000
100c467dc:	add	x27, x27, #0x460
100c467e0:	ldp	x1, x2, [x27]
100c467e4:	cmp	x2, #0x1
100c467e8:	b.ls	0x100c4680c
100c467ec:	str	w0, [sp, #0x38]
100c467f0:	add	x0, x1, #0x20
100c467f4:	bl	0x100467c10
100c467f8:	ldrsw	x2, [sp, #0x38]
100c467fc:	bl	0x10043b580
100c46800:	ldur	x29, [sp, #-0x8]
100c46804:	ldr	x30, [sp], #0x30
100c46808:	ret
100c4680c:	bl	0x1000920b0
100c46810:	nop
100c46814:	str	w0, [sp, #0x8]
100c46818:	mov	x3, x30
100c4681c:	bl	0x10008fe50
100c46820:	ldrsw	x0, [sp, #0x8]
100c46824:	b	0x100c467c0
100c46828:	udf	#0x0
100c4682c:	udf	#0x0

# ====== 0x100c46830  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.AgentEnvironment.Descriptor ======
100c46830:	ldr	x16, [x28, #0x10]
100c46834:	cmp	sp, x16
100c46838:	b.ls	0x100c46878
100c4683c:	str	x30, [sp, #-0x20]!
100c46840:	stur	x29, [sp, #-0x8]
100c46844:	sub	x29, sp, #0x8
100c46848:	adrp	x27, 46630 ; 0x10c26c000
100c4684c:	add	x27, x27, #0x460
100c46850:	ldp	x1, x2, [x27]
100c46854:	cmp	x2, #0x1
100c46858:	b.ls	0x100c46870
100c4685c:	add	x0, x1, #0x20
100c46860:	bl	0x100467c10
100c46864:	ldur	x29, [sp, #-0x8]
100c46868:	ldr	x30, [sp], #0x20
100c4686c:	ret
100c46870:	bl	0x1000920b0
100c46874:	nop
100c46878:	mov	x3, x30
100c4687c:	bl	0x10008fe50
100c46880:	b	0x100c46830
100c46884:	udf	#0x0
100c46888:	udf	#0x0
100c4688c:	udf	#0x0

# ====== 0x100c46890  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.AgentEnvironment.Type ======
100c46890:	ldr	x16, [x28, #0x10]
100c46894:	cmp	sp, x16
100c46898:	b.ls	0x100c468dc
100c4689c:	str	x30, [sp, #-0x10]!
100c468a0:	stur	x29, [sp, #-0x8]
100c468a4:	sub	x29, sp, #0x8
100c468a8:	adrp	x27, 46630 ; 0x10c26c000
100c468ac:	add	x27, x27, #0x460
100c468b0:	ldp	x2, x3, [x27]
100c468b4:	cmp	x3, #0x1
100c468b8:	b.ls	0x100c468d4
100c468bc:	add	x1, x2, #0x20
100c468c0:	adrp	x0, 33607 ; 0x108f8d000
100c468c4:	add	x0, x0, #0xcb8
100c468c8:	ldur	x29, [sp, #-0x8]
100c468cc:	ldr	x30, [sp], #0x10
100c468d0:	ret
100c468d4:	bl	0x1000920b0
100c468d8:	nop
100c468dc:	mov	x3, x30
100c468e0:	bl	0x10008fe50
100c468e4:	b	0x100c46890
100c468e8:	udf	#0x0
100c468ec:	udf	#0x0

# ====== 0x100c468f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.AgentEnvironment.Number ======
100c468f0:	ret
100c468f4:	udf	#0x0
100c468f8:	udf	#0x0
100c468fc:	udf	#0x0

# ====== 0x100c46900  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.AgentEnvironment.EnumDescriptor ======
100c46900:	ldr	x16, [x28, #0x10]
100c46904:	cmp	sp, x16
100c46908:	b.ls	0x100c4695c
100c4690c:	str	x30, [sp, #-0x50]!
100c46910:	stur	x29, [sp, #-0x8]
100c46914:	sub	x29, sp, #0x8
100c46918:	bl	0x100c4b580
100c4691c:	stp	x1, x0, [sp, #0x38]
100c46920:	str	x2, [sp, #0x30]
100c46924:	orr	x0, xzr, #0x8
100c46928:	adrp	x1, 30732 ; 0x108452000
100c4692c:	add	x1, x1, #0x500
100c46930:	orr	x2, xzr, #0x1
100c46934:	bl	0x100023230
100c46938:	orr	x5, xzr, #0x1
100c4693c:	str	x5, [x0]
100c46940:	ldp	x2, x1, [sp, #0x30]
100c46944:	mov	x3, x0
100c46948:	mov	x4, x5
100c4694c:	ldr	x0, [sp, #0x40]
100c46950:	ldur	x29, [sp, #-0x8]
100c46954:	ldr	x30, [sp], #0x50
100c46958:	ret
100c4695c:	mov	x3, x30
100c46960:	bl	0x10008fe50
100c46964:	b	0x100c46900
100c46968:	udf	#0x0
100c4696c:	udf	#0x0

# ====== 0x100c46970  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ThemeMode.Enum ======
100c46970:	ldr	x16, [x28, #0x10]
100c46974:	cmp	sp, x16
100c46978:	b.ls	0x100c469b4
100c4697c:	str	x30, [sp, #-0x40]!
100c46980:	stur	x29, [sp, #-0x8]
100c46984:	sub	x29, sp, #0x8
100c46988:	str	w0, [sp, #0x48]
100c4698c:	orr	x0, xzr, #0x4
100c46990:	adrp	x1, 31854 ; 0x1088b4000
100c46994:	add	x1, x1, #0x8f0
100c46998:	orr	x2, xzr, #0x1
100c4699c:	bl	0x100023230
100c469a0:	ldrsw	x3, [sp, #0x48]
100c469a4:	str	w3, [x0]
100c469a8:	ldur	x29, [sp, #-0x8]
100c469ac:	ldr	x30, [sp], #0x40
100c469b0:	ret
100c469b4:	str	w0, [sp, #0x8]
100c469b8:	mov	x3, x30
100c469bc:	bl	0x10008fe50
100c469c0:	ldrsw	x0, [sp, #0x8]
100c469c4:	b	0x100c46970
100c469c8:	udf	#0x0
100c469cc:	udf	#0x0

# ====== 0x100c469d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ThemeMode.String ======
100c469d0:	ldr	x16, [x28, #0x10]
100c469d4:	cmp	sp, x16
100c469d8:	b.ls	0x100c46a24
100c469dc:	str	x30, [sp, #-0x30]!
100c469e0:	stur	x29, [sp, #-0x8]
100c469e4:	sub	x29, sp, #0x8
100c469e8:	adrp	x27, 46630 ; 0x10c26c000
100c469ec:	add	x27, x27, #0x460
100c469f0:	ldp	x1, x2, [x27]
100c469f4:	cmp	x2, #0x2
100c469f8:	b.ls	0x100c46a1c
100c469fc:	str	w0, [sp, #0x38]
100c46a00:	add	x0, x1, #0x40
100c46a04:	bl	0x100467c10
100c46a08:	ldrsw	x2, [sp, #0x38]
100c46a0c:	bl	0x10043b580
100c46a10:	ldur	x29, [sp, #-0x8]
100c46a14:	ldr	x30, [sp], #0x30
100c46a18:	ret
100c46a1c:	bl	0x1000920b0
100c46a20:	nop
100c46a24:	str	w0, [sp, #0x8]
100c46a28:	mov	x3, x30
100c46a2c:	bl	0x10008fe50
100c46a30:	ldrsw	x0, [sp, #0x8]
100c46a34:	b	0x100c469d0
100c46a38:	udf	#0x0
100c46a3c:	udf	#0x0

# ====== 0x100c46a40  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ThemeMode.Descriptor ======
100c46a40:	ldr	x16, [x28, #0x10]
100c46a44:	cmp	sp, x16
100c46a48:	b.ls	0x100c46a88
100c46a4c:	str	x30, [sp, #-0x20]!
100c46a50:	stur	x29, [sp, #-0x8]
100c46a54:	sub	x29, sp, #0x8
100c46a58:	adrp	x27, 46630 ; 0x10c26c000
100c46a5c:	add	x27, x27, #0x460
100c46a60:	ldp	x1, x2, [x27]
100c46a64:	cmp	x2, #0x2
100c46a68:	b.ls	0x100c46a80
100c46a6c:	add	x0, x1, #0x40
100c46a70:	bl	0x100467c10
100c46a74:	ldur	x29, [sp, #-0x8]
100c46a78:	ldr	x30, [sp], #0x20
100c46a7c:	ret
100c46a80:	bl	0x1000920b0
100c46a84:	nop
100c46a88:	mov	x3, x30
100c46a8c:	bl	0x10008fe50
100c46a90:	b	0x100c46a40
100c46a94:	udf	#0x0
100c46a98:	udf	#0x0
100c46a9c:	udf	#0x0

# ====== 0x100c46aa0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ThemeMode.Type ======
100c46aa0:	ldr	x16, [x28, #0x10]
100c46aa4:	cmp	sp, x16
100c46aa8:	b.ls	0x100c46aec
100c46aac:	str	x30, [sp, #-0x10]!
100c46ab0:	stur	x29, [sp, #-0x8]
100c46ab4:	sub	x29, sp, #0x8
100c46ab8:	adrp	x27, 46630 ; 0x10c26c000
100c46abc:	add	x27, x27, #0x460
100c46ac0:	ldp	x2, x3, [x27]
100c46ac4:	cmp	x3, #0x2
100c46ac8:	b.ls	0x100c46ae4
100c46acc:	add	x1, x2, #0x40
100c46ad0:	adrp	x0, 33607 ; 0x108f8d000
100c46ad4:	add	x0, x0, #0xcb8
100c46ad8:	ldur	x29, [sp, #-0x8]
100c46adc:	ldr	x30, [sp], #0x10
100c46ae0:	ret
100c46ae4:	bl	0x1000920b0
100c46ae8:	nop
100c46aec:	mov	x3, x30
100c46af0:	bl	0x10008fe50
100c46af4:	b	0x100c46aa0
100c46af8:	udf	#0x0
100c46afc:	udf	#0x0

# ====== 0x100c46b00  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ThemeMode.Number ======
100c46b00:	ret
100c46b04:	udf	#0x0
100c46b08:	udf	#0x0
100c46b0c:	udf	#0x0

# ====== 0x100c46b10  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ThemeMode.EnumDescriptor ======
100c46b10:	ldr	x16, [x28, #0x10]
100c46b14:	cmp	sp, x16
100c46b18:	b.ls	0x100c46b70
100c46b1c:	str	x30, [sp, #-0x50]!
100c46b20:	stur	x29, [sp, #-0x8]
100c46b24:	sub	x29, sp, #0x8
100c46b28:	bl	0x100c4b580
100c46b2c:	stp	x1, x0, [sp, #0x38]
100c46b30:	str	x2, [sp, #0x30]
100c46b34:	orr	x0, xzr, #0x8
100c46b38:	adrp	x1, 30732 ; 0x108452000
100c46b3c:	add	x1, x1, #0x500
100c46b40:	orr	x2, xzr, #0x1
100c46b44:	bl	0x100023230
100c46b48:	orr	x1, xzr, #0x2
100c46b4c:	str	x1, [x0]
100c46b50:	ldp	x2, x1, [sp, #0x30]
100c46b54:	mov	x3, x0
100c46b58:	orr	x4, xzr, #0x1
100c46b5c:	mov	x5, x4
100c46b60:	ldr	x0, [sp, #0x40]
100c46b64:	ldur	x29, [sp, #-0x8]
100c46b68:	ldr	x30, [sp], #0x50
100c46b6c:	ret
100c46b70:	mov	x3, x30
100c46b74:	bl	0x10008fe50
100c46b78:	b	0x100c46b10
100c46b7c:	udf	#0x0

# ====== 0x100c46b80  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ConversationWidth.Enum ======
100c46b80:	ldr	x16, [x28, #0x10]
100c46b84:	cmp	sp, x16
100c46b88:	b.ls	0x100c46bc4
100c46b8c:	str	x30, [sp, #-0x40]!
100c46b90:	stur	x29, [sp, #-0x8]
100c46b94:	sub	x29, sp, #0x8
100c46b98:	str	w0, [sp, #0x48]
100c46b9c:	orr	x0, xzr, #0x4
100c46ba0:	adrp	x1, 31854 ; 0x1088b4000
100c46ba4:	add	x1, x1, #0x490
100c46ba8:	orr	x2, xzr, #0x1
100c46bac:	bl	0x100023230
100c46bb0:	ldrsw	x3, [sp, #0x48]
100c46bb4:	str	w3, [x0]
100c46bb8:	ldur	x29, [sp, #-0x8]
100c46bbc:	ldr	x30, [sp], #0x40
100c46bc0:	ret
100c46bc4:	str	w0, [sp, #0x8]
100c46bc8:	mov	x3, x30
100c46bcc:	bl	0x10008fe50
100c46bd0:	ldrsw	x0, [sp, #0x8]
100c46bd4:	b	0x100c46b80
100c46bd8:	udf	#0x0
100c46bdc:	udf	#0x0

# ====== 0x100c46be0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ConversationWidth.String ======
100c46be0:	ldr	x16, [x28, #0x10]
100c46be4:	cmp	sp, x16
100c46be8:	b.ls	0x100c46c34
100c46bec:	str	x30, [sp, #-0x30]!
100c46bf0:	stur	x29, [sp, #-0x8]
100c46bf4:	sub	x29, sp, #0x8
100c46bf8:	adrp	x27, 46630 ; 0x10c26c000
100c46bfc:	add	x27, x27, #0x460
100c46c00:	ldp	x1, x2, [x27]
100c46c04:	cmp	x2, #0x3
100c46c08:	b.ls	0x100c46c2c
100c46c0c:	str	w0, [sp, #0x38]
100c46c10:	add	x0, x1, #0x60
100c46c14:	bl	0x100467c10
100c46c18:	ldrsw	x2, [sp, #0x38]
100c46c1c:	bl	0x10043b580
100c46c20:	ldur	x29, [sp, #-0x8]
100c46c24:	ldr	x30, [sp], #0x30
100c46c28:	ret
100c46c2c:	bl	0x1000920b0
100c46c30:	nop
100c46c34:	str	w0, [sp, #0x8]
100c46c38:	mov	x3, x30
100c46c3c:	bl	0x10008fe50
100c46c40:	ldrsw	x0, [sp, #0x8]
100c46c44:	b	0x100c46be0
100c46c48:	udf	#0x0
100c46c4c:	udf	#0x0

# ====== 0x100c46c50  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ConversationWidth.Descriptor ======
100c46c50:	ldr	x16, [x28, #0x10]
100c46c54:	cmp	sp, x16
100c46c58:	b.ls	0x100c46c98
100c46c5c:	str	x30, [sp, #-0x20]!
100c46c60:	stur	x29, [sp, #-0x8]
100c46c64:	sub	x29, sp, #0x8
100c46c68:	adrp	x27, 46630 ; 0x10c26c000
100c46c6c:	add	x27, x27, #0x460
100c46c70:	ldp	x1, x2, [x27]
100c46c74:	cmp	x2, #0x3
100c46c78:	b.ls	0x100c46c90
100c46c7c:	add	x0, x1, #0x60
100c46c80:	bl	0x100467c10
100c46c84:	ldur	x29, [sp, #-0x8]
100c46c88:	ldr	x30, [sp], #0x20
100c46c8c:	ret
100c46c90:	bl	0x1000920b0
100c46c94:	nop
100c46c98:	mov	x3, x30
100c46c9c:	bl	0x10008fe50
100c46ca0:	b	0x100c46c50
100c46ca4:	udf	#0x0
100c46ca8:	udf	#0x0
100c46cac:	udf	#0x0

# ====== 0x100c46cb0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ConversationWidth.Type ======
100c46cb0:	ldr	x16, [x28, #0x10]
100c46cb4:	cmp	sp, x16
100c46cb8:	b.ls	0x100c46cfc
100c46cbc:	str	x30, [sp, #-0x10]!
100c46cc0:	stur	x29, [sp, #-0x8]
100c46cc4:	sub	x29, sp, #0x8
100c46cc8:	adrp	x27, 46630 ; 0x10c26c000
100c46ccc:	add	x27, x27, #0x460
100c46cd0:	ldp	x2, x3, [x27]
100c46cd4:	cmp	x3, #0x3
100c46cd8:	b.ls	0x100c46cf4
100c46cdc:	add	x1, x2, #0x60
100c46ce0:	adrp	x0, 33607 ; 0x108f8d000
100c46ce4:	add	x0, x0, #0xcb8
100c46ce8:	ldur	x29, [sp, #-0x8]
100c46cec:	ldr	x30, [sp], #0x10
100c46cf0:	ret
100c46cf4:	bl	0x1000920b0
100c46cf8:	nop
100c46cfc:	mov	x3, x30
100c46d00:	bl	0x10008fe50
100c46d04:	b	0x100c46cb0
100c46d08:	udf	#0x0
100c46d0c:	udf	#0x0

# ====== 0x100c46d10  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ConversationWidth.Number ======
100c46d10:	ret
100c46d14:	udf	#0x0
100c46d18:	udf	#0x0
100c46d1c:	udf	#0x0

# ====== 0x100c46d20  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ConversationWidth.EnumDescriptor ======
100c46d20:	ldr	x16, [x28, #0x10]
100c46d24:	cmp	sp, x16
100c46d28:	b.ls	0x100c46d80
100c46d2c:	str	x30, [sp, #-0x50]!
100c46d30:	stur	x29, [sp, #-0x8]
100c46d34:	sub	x29, sp, #0x8
100c46d38:	bl	0x100c4b580
100c46d3c:	stp	x1, x0, [sp, #0x38]
100c46d40:	str	x2, [sp, #0x30]
100c46d44:	orr	x0, xzr, #0x8
100c46d48:	adrp	x1, 30732 ; 0x108452000
100c46d4c:	add	x1, x1, #0x500
100c46d50:	orr	x2, xzr, #0x1
100c46d54:	bl	0x100023230
100c46d58:	orr	x1, xzr, #0x3
100c46d5c:	str	x1, [x0]
100c46d60:	ldp	x2, x1, [sp, #0x30]
100c46d64:	mov	x3, x0
100c46d68:	orr	x4, xzr, #0x1
100c46d6c:	mov	x5, x4
100c46d70:	ldr	x0, [sp, #0x40]
100c46d74:	ldur	x29, [sp, #-0x8]
100c46d78:	ldr	x30, [sp], #0x50
100c46d7c:	ret
100c46d80:	mov	x3, x30
100c46d84:	bl	0x10008fe50
100c46d88:	b	0x100c46d20
100c46d8c:	udf	#0x0

# ====== 0x100c46d90  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.TerminalPlacement.Enum ======
100c46d90:	ldr	x16, [x28, #0x10]
100c46d94:	cmp	sp, x16
100c46d98:	b.ls	0x100c46dd4
100c46d9c:	str	x30, [sp, #-0x40]!
100c46da0:	stur	x29, [sp, #-0x8]
100c46da4:	sub	x29, sp, #0x8
100c46da8:	str	w0, [sp, #0x48]
100c46dac:	orr	x0, xzr, #0x4
100c46db0:	adrp	x1, 31854 ; 0x1088b4000
100c46db4:	add	x1, x1, #0x850
100c46db8:	orr	x2, xzr, #0x1
100c46dbc:	bl	0x100023230
100c46dc0:	ldrsw	x3, [sp, #0x48]
100c46dc4:	str	w3, [x0]
100c46dc8:	ldur	x29, [sp, #-0x8]
100c46dcc:	ldr	x30, [sp], #0x40
100c46dd0:	ret
100c46dd4:	str	w0, [sp, #0x8]
100c46dd8:	mov	x3, x30
100c46ddc:	bl	0x10008fe50
100c46de0:	ldrsw	x0, [sp, #0x8]
100c46de4:	b	0x100c46d90
100c46de8:	udf	#0x0
100c46dec:	udf	#0x0

# ====== 0x100c46df0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.TerminalPlacement.String ======
100c46df0:	ldr	x16, [x28, #0x10]
100c46df4:	cmp	sp, x16
100c46df8:	b.ls	0x100c46e44
100c46dfc:	str	x30, [sp, #-0x30]!
100c46e00:	stur	x29, [sp, #-0x8]
100c46e04:	sub	x29, sp, #0x8
100c46e08:	adrp	x27, 46630 ; 0x10c26c000
100c46e0c:	add	x27, x27, #0x460
100c46e10:	ldp	x1, x2, [x27]
100c46e14:	cmp	x2, #0x4
100c46e18:	b.ls	0x100c46e3c
100c46e1c:	str	w0, [sp, #0x38]
100c46e20:	add	x0, x1, #0x80
100c46e24:	bl	0x100467c10
100c46e28:	ldrsw	x2, [sp, #0x38]
100c46e2c:	bl	0x10043b580
100c46e30:	ldur	x29, [sp, #-0x8]
100c46e34:	ldr	x30, [sp], #0x30
100c46e38:	ret
100c46e3c:	bl	0x1000920b0
100c46e40:	nop
100c46e44:	str	w0, [sp, #0x8]
100c46e48:	mov	x3, x30
100c46e4c:	bl	0x10008fe50
100c46e50:	ldrsw	x0, [sp, #0x8]
100c46e54:	b	0x100c46df0
100c46e58:	udf	#0x0
100c46e5c:	udf	#0x0

# ====== 0x100c46e60  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.TerminalPlacement.Descriptor ======
100c46e60:	ldr	x16, [x28, #0x10]
100c46e64:	cmp	sp, x16
100c46e68:	b.ls	0x100c46ea8
100c46e6c:	str	x30, [sp, #-0x20]!
100c46e70:	stur	x29, [sp, #-0x8]
100c46e74:	sub	x29, sp, #0x8
100c46e78:	adrp	x27, 46630 ; 0x10c26c000
100c46e7c:	add	x27, x27, #0x460
100c46e80:	ldp	x1, x2, [x27]
100c46e84:	cmp	x2, #0x4
100c46e88:	b.ls	0x100c46ea0
100c46e8c:	add	x0, x1, #0x80
100c46e90:	bl	0x100467c10
100c46e94:	ldur	x29, [sp, #-0x8]
100c46e98:	ldr	x30, [sp], #0x20
100c46e9c:	ret
100c46ea0:	bl	0x1000920b0
100c46ea4:	nop
100c46ea8:	mov	x3, x30
100c46eac:	bl	0x10008fe50
100c46eb0:	b	0x100c46e60
100c46eb4:	udf	#0x0
100c46eb8:	udf	#0x0
100c46ebc:	udf	#0x0

# ====== 0x100c46ec0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.TerminalPlacement.Type ======
100c46ec0:	ldr	x16, [x28, #0x10]
100c46ec4:	cmp	sp, x16
100c46ec8:	b.ls	0x100c46f0c
100c46ecc:	str	x30, [sp, #-0x10]!
100c46ed0:	stur	x29, [sp, #-0x8]
100c46ed4:	sub	x29, sp, #0x8
100c46ed8:	adrp	x27, 46630 ; 0x10c26c000
100c46edc:	add	x27, x27, #0x460
100c46ee0:	ldp	x2, x3, [x27]
100c46ee4:	cmp	x3, #0x4
100c46ee8:	b.ls	0x100c46f04
100c46eec:	add	x1, x2, #0x80
100c46ef0:	adrp	x0, 33607 ; 0x108f8d000
100c46ef4:	add	x0, x0, #0xcb8
100c46ef8:	ldur	x29, [sp, #-0x8]
100c46efc:	ldr	x30, [sp], #0x10
100c46f00:	ret
100c46f04:	bl	0x1000920b0
100c46f08:	nop
100c46f0c:	mov	x3, x30
100c46f10:	bl	0x10008fe50
100c46f14:	b	0x100c46ec0
100c46f18:	udf	#0x0
100c46f1c:	udf	#0x0

# ====== 0x100c46f20  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.TerminalPlacement.Number ======
100c46f20:	ret
100c46f24:	udf	#0x0
100c46f28:	udf	#0x0
100c46f2c:	udf	#0x0

# ====== 0x100c46f30  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.TerminalPlacement.EnumDescriptor ======
100c46f30:	ldr	x16, [x28, #0x10]
100c46f34:	cmp	sp, x16
100c46f38:	b.ls	0x100c46f90
100c46f3c:	str	x30, [sp, #-0x50]!
100c46f40:	stur	x29, [sp, #-0x8]
100c46f44:	sub	x29, sp, #0x8
100c46f48:	bl	0x100c4b580
100c46f4c:	stp	x1, x0, [sp, #0x38]
100c46f50:	str	x2, [sp, #0x30]
100c46f54:	orr	x0, xzr, #0x8
100c46f58:	adrp	x1, 30732 ; 0x108452000
100c46f5c:	add	x1, x1, #0x500
100c46f60:	orr	x2, xzr, #0x1
100c46f64:	bl	0x100023230
100c46f68:	orr	x1, xzr, #0x4
100c46f6c:	str	x1, [x0]
100c46f70:	ldp	x2, x1, [sp, #0x30]
100c46f74:	mov	x3, x0
100c46f78:	orr	x4, xzr, #0x1
100c46f7c:	mov	x5, x4
100c46f80:	ldr	x0, [sp, #0x40]
100c46f84:	ldur	x29, [sp, #-0x8]
100c46f88:	ldr	x30, [sp], #0x50
100c46f8c:	ret
100c46f90:	mov	x3, x30
100c46f94:	bl	0x10008fe50
100c46f98:	b	0x100c46f30
100c46f9c:	udf	#0x0

# ====== 0x100c46fa0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.AgentOnboardingState.Enum ======
100c46fa0:	ldr	x16, [x28, #0x10]
100c46fa4:	cmp	sp, x16
100c46fa8:	b.ls	0x100c46fe4
100c46fac:	str	x30, [sp, #-0x40]!
100c46fb0:	stur	x29, [sp, #-0x8]
100c46fb4:	sub	x29, sp, #0x8
100c46fb8:	str	w0, [sp, #0x48]
100c46fbc:	orr	x0, xzr, #0x4
100c46fc0:	adrp	x1, 31854 ; 0x1088b4000
100c46fc4:	add	x1, x1, #0x3f0
100c46fc8:	orr	x2, xzr, #0x1
100c46fcc:	bl	0x100023230
100c46fd0:	ldrsw	x3, [sp, #0x48]
100c46fd4:	str	w3, [x0]
100c46fd8:	ldur	x29, [sp, #-0x8]
100c46fdc:	ldr	x30, [sp], #0x40
100c46fe0:	ret
100c46fe4:	str	w0, [sp, #0x8]
100c46fe8:	mov	x3, x30
100c46fec:	bl	0x10008fe50
100c46ff0:	ldrsw	x0, [sp, #0x8]
100c46ff4:	b	0x100c46fa0
100c46ff8:	udf	#0x0
100c46ffc:	udf	#0x0

# ====== 0x100c47000  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.AgentOnboardingState.String ======
100c47000:	ldr	x16, [x28, #0x10]
100c47004:	cmp	sp, x16
100c47008:	b.ls	0x100c47054
100c4700c:	str	x30, [sp, #-0x30]!
100c47010:	stur	x29, [sp, #-0x8]
100c47014:	sub	x29, sp, #0x8
100c47018:	adrp	x27, 46629 ; 0x10c26c000
100c4701c:	add	x27, x27, #0x460
100c47020:	ldp	x1, x2, [x27]
100c47024:	cmp	x2, #0x5
100c47028:	b.ls	0x100c4704c
100c4702c:	str	w0, [sp, #0x38]
100c47030:	add	x0, x1, #0xa0
100c47034:	bl	0x100467c10
100c47038:	ldrsw	x2, [sp, #0x38]
100c4703c:	bl	0x10043b580
100c47040:	ldur	x29, [sp, #-0x8]
100c47044:	ldr	x30, [sp], #0x30
100c47048:	ret
100c4704c:	bl	0x1000920b0
100c47050:	nop
100c47054:	str	w0, [sp, #0x8]
100c47058:	mov	x3, x30
100c4705c:	bl	0x10008fe50
100c47060:	ldrsw	x0, [sp, #0x8]
100c47064:	b	0x100c47000
100c47068:	udf	#0x0
100c4706c:	udf	#0x0

# ====== 0x100c47070  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.AgentOnboardingState.Descriptor ======
100c47070:	ldr	x16, [x28, #0x10]
100c47074:	cmp	sp, x16
100c47078:	b.ls	0x100c470b8
100c4707c:	str	x30, [sp, #-0x20]!
100c47080:	stur	x29, [sp, #-0x8]
100c47084:	sub	x29, sp, #0x8
100c47088:	adrp	x27, 46629 ; 0x10c26c000
100c4708c:	add	x27, x27, #0x460
100c47090:	ldp	x1, x2, [x27]
100c47094:	cmp	x2, #0x5
100c47098:	b.ls	0x100c470b0
100c4709c:	add	x0, x1, #0xa0
100c470a0:	bl	0x100467c10
100c470a4:	ldur	x29, [sp, #-0x8]
100c470a8:	ldr	x30, [sp], #0x20
100c470ac:	ret
100c470b0:	bl	0x1000920b0
100c470b4:	nop
100c470b8:	mov	x3, x30
100c470bc:	bl	0x10008fe50
100c470c0:	b	0x100c47070
100c470c4:	udf	#0x0
100c470c8:	udf	#0x0
100c470cc:	udf	#0x0

# ====== 0x100c470d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.AgentOnboardingState.Type ======
100c470d0:	ldr	x16, [x28, #0x10]
100c470d4:	cmp	sp, x16
100c470d8:	b.ls	0x100c4711c
100c470dc:	str	x30, [sp, #-0x10]!
100c470e0:	stur	x29, [sp, #-0x8]
100c470e4:	sub	x29, sp, #0x8
100c470e8:	adrp	x27, 46629 ; 0x10c26c000
100c470ec:	add	x27, x27, #0x460
100c470f0:	ldp	x2, x3, [x27]
100c470f4:	cmp	x3, #0x5
100c470f8:	b.ls	0x100c47114
100c470fc:	add	x1, x2, #0xa0
100c47100:	adrp	x0, 33606 ; 0x108f8d000
100c47104:	add	x0, x0, #0xcb8
100c47108:	ldur	x29, [sp, #-0x8]
100c4710c:	ldr	x30, [sp], #0x10
100c47110:	ret
100c47114:	bl	0x1000920b0
100c47118:	nop
100c4711c:	mov	x3, x30
100c47120:	bl	0x10008fe50
100c47124:	b	0x100c470d0
100c47128:	udf	#0x0
100c4712c:	udf	#0x0

# ====== 0x100c47130  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.AgentOnboardingState.Number ======
100c47130:	ret
100c47134:	udf	#0x0
100c47138:	udf	#0x0
100c4713c:	udf	#0x0

# ====== 0x100c47140  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.AgentOnboardingState.EnumDescriptor ======
100c47140:	ldr	x16, [x28, #0x10]
100c47144:	cmp	sp, x16
100c47148:	b.ls	0x100c471a0
100c4714c:	str	x30, [sp, #-0x50]!
100c47150:	stur	x29, [sp, #-0x8]
100c47154:	sub	x29, sp, #0x8
100c47158:	bl	0x100c4b580
100c4715c:	stp	x1, x0, [sp, #0x38]
100c47160:	str	x2, [sp, #0x30]
100c47164:	orr	x0, xzr, #0x8
100c47168:	adrp	x1, 30731 ; 0x108452000
100c4716c:	add	x1, x1, #0x500
100c47170:	orr	x2, xzr, #0x1
100c47174:	bl	0x100023230
100c47178:	mov	x1, #0x5
100c4717c:	str	x1, [x0]
100c47180:	ldp	x2, x1, [sp, #0x30]
100c47184:	mov	x3, x0
100c47188:	orr	x4, xzr, #0x1
100c4718c:	mov	x5, x4
100c47190:	ldr	x0, [sp, #0x40]
100c47194:	ldur	x29, [sp, #-0x8]
100c47198:	ldr	x30, [sp], #0x50
100c4719c:	ret
100c471a0:	mov	x3, x30
100c471a4:	bl	0x10008fe50
100c471a8:	b	0x100c47140
100c471ac:	udf	#0x0

# ====== 0x100c471b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ProductSkin.Enum ======
100c471b0:	ldr	x16, [x28, #0x10]
100c471b4:	cmp	sp, x16
100c471b8:	b.ls	0x100c471f4
100c471bc:	str	x30, [sp, #-0x40]!
100c471c0:	stur	x29, [sp, #-0x8]
100c471c4:	sub	x29, sp, #0x8
100c471c8:	str	w0, [sp, #0x48]
100c471cc:	orr	x0, xzr, #0x4
100c471d0:	adrp	x1, 31853 ; 0x1088b4000
100c471d4:	add	x1, x1, #0x710
100c471d8:	orr	x2, xzr, #0x1
100c471dc:	bl	0x100023230
100c471e0:	ldrsw	x3, [sp, #0x48]
100c471e4:	str	w3, [x0]
100c471e8:	ldur	x29, [sp, #-0x8]
100c471ec:	ldr	x30, [sp], #0x40
100c471f0:	ret
100c471f4:	str	w0, [sp, #0x8]
100c471f8:	mov	x3, x30
100c471fc:	bl	0x10008fe50
100c47200:	ldrsw	x0, [sp, #0x8]
100c47204:	b	0x100c471b0
100c47208:	udf	#0x0
100c4720c:	udf	#0x0

# ====== 0x100c47210  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ProductSkin.String ======
100c47210:	ldr	x16, [x28, #0x10]
100c47214:	cmp	sp, x16
100c47218:	b.ls	0x100c47264
100c4721c:	str	x30, [sp, #-0x30]!
100c47220:	stur	x29, [sp, #-0x8]
100c47224:	sub	x29, sp, #0x8
100c47228:	adrp	x27, 46629 ; 0x10c26c000
100c4722c:	add	x27, x27, #0x460
100c47230:	ldp	x1, x2, [x27]
100c47234:	cmp	x2, #0x6
100c47238:	b.ls	0x100c4725c
100c4723c:	str	w0, [sp, #0x38]
100c47240:	add	x0, x1, #0xc0
100c47244:	bl	0x100467c10
100c47248:	ldrsw	x2, [sp, #0x38]
100c4724c:	bl	0x10043b580
100c47250:	ldur	x29, [sp, #-0x8]
100c47254:	ldr	x30, [sp], #0x30
100c47258:	ret
100c4725c:	bl	0x1000920b0
100c47260:	nop
100c47264:	str	w0, [sp, #0x8]
100c47268:	mov	x3, x30
100c4726c:	bl	0x10008fe50
100c47270:	ldrsw	x0, [sp, #0x8]
100c47274:	b	0x100c47210
100c47278:	udf	#0x0
100c4727c:	udf	#0x0

# ====== 0x100c47280  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ProductSkin.Descriptor ======
100c47280:	ldr	x16, [x28, #0x10]
100c47284:	cmp	sp, x16
100c47288:	b.ls	0x100c472c8
100c4728c:	str	x30, [sp, #-0x20]!
100c47290:	stur	x29, [sp, #-0x8]
100c47294:	sub	x29, sp, #0x8
100c47298:	adrp	x27, 46629 ; 0x10c26c000
100c4729c:	add	x27, x27, #0x460
100c472a0:	ldp	x1, x2, [x27]
100c472a4:	cmp	x2, #0x6
100c472a8:	b.ls	0x100c472c0
100c472ac:	add	x0, x1, #0xc0
100c472b0:	bl	0x100467c10
100c472b4:	ldur	x29, [sp, #-0x8]
100c472b8:	ldr	x30, [sp], #0x20
100c472bc:	ret
100c472c0:	bl	0x1000920b0
100c472c4:	nop
100c472c8:	mov	x3, x30
100c472cc:	bl	0x10008fe50
100c472d0:	b	0x100c47280
100c472d4:	udf	#0x0
100c472d8:	udf	#0x0
100c472dc:	udf	#0x0

# ====== 0x100c472e0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ProductSkin.Type ======
100c472e0:	ldr	x16, [x28, #0x10]
100c472e4:	cmp	sp, x16
100c472e8:	b.ls	0x100c4732c
100c472ec:	str	x30, [sp, #-0x10]!
100c472f0:	stur	x29, [sp, #-0x8]
100c472f4:	sub	x29, sp, #0x8
100c472f8:	adrp	x27, 46629 ; 0x10c26c000
100c472fc:	add	x27, x27, #0x460
100c47300:	ldp	x2, x3, [x27]
100c47304:	cmp	x3, #0x6
100c47308:	b.ls	0x100c47324
100c4730c:	add	x1, x2, #0xc0
100c47310:	adrp	x0, 33606 ; 0x108f8d000
100c47314:	add	x0, x0, #0xcb8
100c47318:	ldur	x29, [sp, #-0x8]
100c4731c:	ldr	x30, [sp], #0x10
100c47320:	ret
100c47324:	bl	0x1000920b0
100c47328:	nop
100c4732c:	mov	x3, x30
100c47330:	bl	0x10008fe50
100c47334:	b	0x100c472e0
100c47338:	udf	#0x0
100c4733c:	udf	#0x0

# ====== 0x100c47340  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ProductSkin.Number ======
100c47340:	ret
100c47344:	udf	#0x0
100c47348:	udf	#0x0
100c4734c:	udf	#0x0

# ====== 0x100c47350  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.ProductSkin.EnumDescriptor ======
100c47350:	ldr	x16, [x28, #0x10]
100c47354:	cmp	sp, x16
100c47358:	b.ls	0x100c473b0
100c4735c:	str	x30, [sp, #-0x50]!
100c47360:	stur	x29, [sp, #-0x8]
100c47364:	sub	x29, sp, #0x8
100c47368:	bl	0x100c4b580
100c4736c:	stp	x1, x0, [sp, #0x38]
100c47370:	str	x2, [sp, #0x30]
100c47374:	orr	x0, xzr, #0x8
100c47378:	adrp	x1, 30731 ; 0x108452000
100c4737c:	add	x1, x1, #0x500
100c47380:	orr	x2, xzr, #0x1
100c47384:	bl	0x100023230
100c47388:	orr	x1, xzr, #0x6
100c4738c:	str	x1, [x0]
100c47390:	ldp	x2, x1, [sp, #0x30]
100c47394:	mov	x3, x0
100c47398:	orr	x4, xzr, #0x1
100c4739c:	mov	x5, x4
100c473a0:	ldr	x0, [sp, #0x40]
100c473a4:	ldur	x29, [sp, #-0x8]
100c473a8:	ldr	x30, [sp], #0x50
100c473ac:	ret
100c473b0:	mov	x3, x30
100c473b4:	bl	0x10008fe50
100c473b8:	b	0x100c47350
100c473bc:	udf	#0x0

# ====== 0x100c473c0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.MigrationID.Enum ======
100c473c0:	ldr	x16, [x28, #0x10]
100c473c4:	cmp	sp, x16
100c473c8:	b.ls	0x100c47404
100c473cc:	str	x30, [sp, #-0x40]!
100c473d0:	stur	x29, [sp, #-0x8]
100c473d4:	sub	x29, sp, #0x8
100c473d8:	str	w0, [sp, #0x48]
100c473dc:	orr	x0, xzr, #0x4
100c473e0:	adrp	x1, 31853 ; 0x1088b4000
100c473e4:	add	x1, x1, #0x530
100c473e8:	orr	x2, xzr, #0x1
100c473ec:	bl	0x100023230
100c473f0:	ldrsw	x3, [sp, #0x48]
100c473f4:	str	w3, [x0]
100c473f8:	ldur	x29, [sp, #-0x8]
100c473fc:	ldr	x30, [sp], #0x40
100c47400:	ret
100c47404:	str	w0, [sp, #0x8]
100c47408:	mov	x3, x30
100c4740c:	bl	0x10008fe50
100c47410:	ldrsw	x0, [sp, #0x8]
100c47414:	b	0x100c473c0
100c47418:	udf	#0x0
100c4741c:	udf	#0x0

# ====== 0x100c47420  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.MigrationID.String ======
100c47420:	ldr	x16, [x28, #0x10]
100c47424:	cmp	sp, x16
100c47428:	b.ls	0x100c47474
100c4742c:	str	x30, [sp, #-0x30]!
100c47430:	stur	x29, [sp, #-0x8]
100c47434:	sub	x29, sp, #0x8
100c47438:	adrp	x27, 46629 ; 0x10c26c000
100c4743c:	add	x27, x27, #0x460
100c47440:	ldp	x1, x2, [x27]
100c47444:	cmp	x2, #0x7
100c47448:	b.ls	0x100c4746c
100c4744c:	str	w0, [sp, #0x38]
100c47450:	add	x0, x1, #0xe0
100c47454:	bl	0x100467c10
100c47458:	ldrsw	x2, [sp, #0x38]
100c4745c:	bl	0x10043b580
100c47460:	ldur	x29, [sp, #-0x8]
100c47464:	ldr	x30, [sp], #0x30
100c47468:	ret
100c4746c:	bl	0x1000920b0
100c47470:	nop
100c47474:	str	w0, [sp, #0x8]
100c47478:	mov	x3, x30
100c4747c:	bl	0x10008fe50
100c47480:	ldrsw	x0, [sp, #0x8]
100c47484:	b	0x100c47420
100c47488:	udf	#0x0
100c4748c:	udf	#0x0

# ====== 0x100c47490  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.MigrationID.Descriptor ======
100c47490:	ldr	x16, [x28, #0x10]
100c47494:	cmp	sp, x16
100c47498:	b.ls	0x100c474d8
100c4749c:	str	x30, [sp, #-0x20]!
100c474a0:	stur	x29, [sp, #-0x8]
100c474a4:	sub	x29, sp, #0x8
100c474a8:	adrp	x27, 46629 ; 0x10c26c000
100c474ac:	add	x27, x27, #0x460
100c474b0:	ldp	x1, x2, [x27]
100c474b4:	cmp	x2, #0x7
100c474b8:	b.ls	0x100c474d0
100c474bc:	add	x0, x1, #0xe0
100c474c0:	bl	0x100467c10
100c474c4:	ldur	x29, [sp, #-0x8]
100c474c8:	ldr	x30, [sp], #0x20
100c474cc:	ret
100c474d0:	bl	0x1000920b0
100c474d4:	nop
100c474d8:	mov	x3, x30
100c474dc:	bl	0x10008fe50
100c474e0:	b	0x100c47490
100c474e4:	udf	#0x0
100c474e8:	udf	#0x0
100c474ec:	udf	#0x0

# ====== 0x100c474f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.MigrationID.Type ======
100c474f0:	ldr	x16, [x28, #0x10]
100c474f4:	cmp	sp, x16
100c474f8:	b.ls	0x100c4753c
100c474fc:	str	x30, [sp, #-0x10]!
100c47500:	stur	x29, [sp, #-0x8]
100c47504:	sub	x29, sp, #0x8
100c47508:	adrp	x27, 46629 ; 0x10c26c000
100c4750c:	add	x27, x27, #0x460
100c47510:	ldp	x2, x3, [x27]
100c47514:	cmp	x3, #0x7
100c47518:	b.ls	0x100c47534
100c4751c:	add	x1, x2, #0xe0
100c47520:	adrp	x0, 33606 ; 0x108f8d000
100c47524:	add	x0, x0, #0xcb8
100c47528:	ldur	x29, [sp, #-0x8]
100c4752c:	ldr	x30, [sp], #0x10
100c47530:	ret
100c47534:	bl	0x1000920b0
100c47538:	nop
100c4753c:	mov	x3, x30
100c47540:	bl	0x10008fe50
100c47544:	b	0x100c474f0
100c47548:	udf	#0x0
100c4754c:	udf	#0x0

# ====== 0x100c47550  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.MigrationID.Number ======
100c47550:	ret
100c47554:	udf	#0x0
100c47558:	udf	#0x0
100c4755c:	udf	#0x0

# ====== 0x100c47560  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.MigrationID.EnumDescriptor ======
100c47560:	ldr	x16, [x28, #0x10]
100c47564:	cmp	sp, x16
100c47568:	b.ls	0x100c475c0
100c4756c:	str	x30, [sp, #-0x50]!
100c47570:	stur	x29, [sp, #-0x8]
100c47574:	sub	x29, sp, #0x8
100c47578:	bl	0x100c4b580
100c4757c:	stp	x1, x0, [sp, #0x38]
100c47580:	str	x2, [sp, #0x30]
100c47584:	orr	x0, xzr, #0x8
100c47588:	adrp	x1, 30731 ; 0x108452000
100c4758c:	add	x1, x1, #0x500
100c47590:	orr	x2, xzr, #0x1
100c47594:	bl	0x100023230
100c47598:	orr	x1, xzr, #0x7
100c4759c:	str	x1, [x0]
100c475a0:	ldp	x2, x1, [sp, #0x30]
100c475a4:	mov	x3, x0
100c475a8:	orr	x4, xzr, #0x1
100c475ac:	mov	x5, x4
100c475b0:	ldr	x0, [sp, #0x40]
100c475b4:	ldur	x29, [sp, #-0x8]
100c475b8:	ldr	x30, [sp], #0x50
100c475bc:	ret
100c475c0:	mov	x3, x30
100c475c4:	bl	0x10008fe50
100c475c8:	b	0x100c47560
100c475cc:	udf	#0x0

# ====== 0x100c475d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.MigrationStatus.Enum ======
100c475d0:	ldr	x16, [x28, #0x10]
100c475d4:	cmp	sp, x16
100c475d8:	b.ls	0x100c47614
100c475dc:	str	x30, [sp, #-0x40]!
100c475e0:	stur	x29, [sp, #-0x8]
100c475e4:	sub	x29, sp, #0x8
100c475e8:	str	w0, [sp, #0x48]
100c475ec:	orr	x0, xzr, #0x4
100c475f0:	adrp	x1, 31853 ; 0x1088b4000
100c475f4:	add	x1, x1, #0x5d0
100c475f8:	orr	x2, xzr, #0x1
100c475fc:	bl	0x100023230
100c47600:	ldrsw	x3, [sp, #0x48]
100c47604:	str	w3, [x0]
100c47608:	ldur	x29, [sp, #-0x8]
100c4760c:	ldr	x30, [sp], #0x40
100c47610:	ret
100c47614:	str	w0, [sp, #0x8]
100c47618:	mov	x3, x30
100c4761c:	bl	0x10008fe50
100c47620:	ldrsw	x0, [sp, #0x8]
100c47624:	b	0x100c475d0
100c47628:	udf	#0x0
100c4762c:	udf	#0x0

# ====== 0x100c47630  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.MigrationStatus.String ======
100c47630:	ldr	x16, [x28, #0x10]
100c47634:	cmp	sp, x16
100c47638:	b.ls	0x100c47684
100c4763c:	str	x30, [sp, #-0x30]!
100c47640:	stur	x29, [sp, #-0x8]
100c47644:	sub	x29, sp, #0x8
100c47648:	adrp	x27, 46629 ; 0x10c26c000
100c4764c:	add	x27, x27, #0x460
100c47650:	ldp	x1, x2, [x27]
100c47654:	cmp	x2, #0x8
100c47658:	b.ls	0x100c4767c
100c4765c:	str	w0, [sp, #0x38]
100c47660:	add	x0, x1, #0x100
100c47664:	bl	0x100467c10
100c47668:	ldrsw	x2, [sp, #0x38]
100c4766c:	bl	0x10043b580
100c47670:	ldur	x29, [sp, #-0x8]
100c47674:	ldr	x30, [sp], #0x30
100c47678:	ret
100c4767c:	bl	0x1000920b0
100c47680:	nop
100c47684:	str	w0, [sp, #0x8]
100c47688:	mov	x3, x30
100c4768c:	bl	0x10008fe50
100c47690:	ldrsw	x0, [sp, #0x8]
100c47694:	b	0x100c47630
100c47698:	udf	#0x0
100c4769c:	udf	#0x0

# ====== 0x100c476a0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.MigrationStatus.Descriptor ======
100c476a0:	ldr	x16, [x28, #0x10]
100c476a4:	cmp	sp, x16
100c476a8:	b.ls	0x100c476e8
100c476ac:	str	x30, [sp, #-0x20]!
100c476b0:	stur	x29, [sp, #-0x8]
100c476b4:	sub	x29, sp, #0x8
100c476b8:	adrp	x27, 46629 ; 0x10c26c000
100c476bc:	add	x27, x27, #0x460
100c476c0:	ldp	x1, x2, [x27]
100c476c4:	cmp	x2, #0x8
100c476c8:	b.ls	0x100c476e0
100c476cc:	add	x0, x1, #0x100
100c476d0:	bl	0x100467c10
100c476d4:	ldur	x29, [sp, #-0x8]
100c476d8:	ldr	x30, [sp], #0x20
100c476dc:	ret
100c476e0:	bl	0x1000920b0
100c476e4:	nop
100c476e8:	mov	x3, x30
100c476ec:	bl	0x10008fe50
100c476f0:	b	0x100c476a0
100c476f4:	udf	#0x0
100c476f8:	udf	#0x0
100c476fc:	udf	#0x0

# ====== 0x100c47700  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.MigrationStatus.Type ======
100c47700:	ldr	x16, [x28, #0x10]
100c47704:	cmp	sp, x16
100c47708:	b.ls	0x100c4774c
100c4770c:	str	x30, [sp, #-0x10]!
100c47710:	stur	x29, [sp, #-0x8]
100c47714:	sub	x29, sp, #0x8
100c47718:	adrp	x27, 46629 ; 0x10c26c000
100c4771c:	add	x27, x27, #0x460
100c47720:	ldp	x2, x3, [x27]
100c47724:	cmp	x3, #0x8
100c47728:	b.ls	0x100c47744
100c4772c:	add	x1, x2, #0x100
100c47730:	adrp	x0, 33606 ; 0x108f8d000
100c47734:	add	x0, x0, #0xcb8
100c47738:	ldur	x29, [sp, #-0x8]
100c4773c:	ldr	x30, [sp], #0x10
100c47740:	ret
100c47744:	bl	0x1000920b0
100c47748:	nop
100c4774c:	mov	x3, x30
100c47750:	bl	0x10008fe50
100c47754:	b	0x100c47700
100c47758:	udf	#0x0
100c4775c:	udf	#0x0

# ====== 0x100c47760  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.MigrationStatus.Number ======
100c47760:	ret
100c47764:	udf	#0x0
100c47768:	udf	#0x0
100c4776c:	udf	#0x0

# ====== 0x100c47770  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.MigrationStatus.EnumDescriptor ======
100c47770:	ldr	x16, [x28, #0x10]
100c47774:	cmp	sp, x16
100c47778:	b.ls	0x100c477d0
100c4777c:	str	x30, [sp, #-0x50]!
100c47780:	stur	x29, [sp, #-0x8]
100c47784:	sub	x29, sp, #0x8
100c47788:	bl	0x100c4b580
100c4778c:	stp	x1, x0, [sp, #0x38]
100c47790:	str	x2, [sp, #0x30]
100c47794:	orr	x0, xzr, #0x8
100c47798:	adrp	x1, 30731 ; 0x108452000
100c4779c:	add	x1, x1, #0x500
100c477a0:	orr	x2, xzr, #0x1
100c477a4:	bl	0x100023230
100c477a8:	orr	x1, xzr, #0x8
100c477ac:	str	x1, [x0]
100c477b0:	ldp	x2, x1, [sp, #0x30]
100c477b4:	mov	x3, x0
100c477b8:	orr	x4, xzr, #0x1
100c477bc:	mov	x5, x4
100c477c0:	ldr	x0, [sp, #0x40]
100c477c4:	ldur	x29, [sp, #-0x8]
100c477c8:	ldr	x30, [sp], #0x50
100c477cc:	ret
100c477d0:	mov	x3, x30
100c477d4:	bl	0x10008fe50
100c477d8:	b	0x100c47770
100c477dc:	udf	#0x0

# ====== 0x100c477e0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.RetroactiveMigrationStatus.Enum ======
100c477e0:	ldr	x16, [x28, #0x10]
100c477e4:	cmp	sp, x16
100c477e8:	b.ls	0x100c47824
100c477ec:	str	x30, [sp, #-0x40]!
100c477f0:	stur	x29, [sp, #-0x8]
100c477f4:	sub	x29, sp, #0x8
100c477f8:	str	w0, [sp, #0x48]
100c477fc:	orr	x0, xzr, #0x4
100c47800:	adrp	x1, 31853 ; 0x1088b4000
100c47804:	add	x1, x1, #0x7b0
100c47808:	orr	x2, xzr, #0x1
100c4780c:	bl	0x100023230
100c47810:	ldrsw	x3, [sp, #0x48]
100c47814:	str	w3, [x0]
100c47818:	ldur	x29, [sp, #-0x8]
100c4781c:	ldr	x30, [sp], #0x40
100c47820:	ret
100c47824:	str	w0, [sp, #0x8]
100c47828:	mov	x3, x30
100c4782c:	bl	0x10008fe50
100c47830:	ldrsw	x0, [sp, #0x8]
100c47834:	b	0x100c477e0
100c47838:	udf	#0x0
100c4783c:	udf	#0x0

# ====== 0x100c47840  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.RetroactiveMigrationStatus.String ======
100c47840:	ldr	x16, [x28, #0x10]
100c47844:	cmp	sp, x16
100c47848:	b.ls	0x100c47894
100c4784c:	str	x30, [sp, #-0x30]!
100c47850:	stur	x29, [sp, #-0x8]
100c47854:	sub	x29, sp, #0x8
100c47858:	adrp	x27, 46629 ; 0x10c26c000
100c4785c:	add	x27, x27, #0x460
100c47860:	ldp	x1, x2, [x27]
100c47864:	cmp	x2, #0x9
100c47868:	b.ls	0x100c4788c
100c4786c:	str	w0, [sp, #0x38]
100c47870:	add	x0, x1, #0x120
100c47874:	bl	0x100467c10
100c47878:	ldrsw	x2, [sp, #0x38]
100c4787c:	bl	0x10043b580
100c47880:	ldur	x29, [sp, #-0x8]
100c47884:	ldr	x30, [sp], #0x30
100c47888:	ret
100c4788c:	bl	0x1000920b0
100c47890:	nop
100c47894:	str	w0, [sp, #0x8]
100c47898:	mov	x3, x30
100c4789c:	bl	0x10008fe50
100c478a0:	ldrsw	x0, [sp, #0x8]
100c478a4:	b	0x100c47840
100c478a8:	udf	#0x0
100c478ac:	udf	#0x0

# ====== 0x100c478b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.RetroactiveMigrationStatus.Descriptor ======
100c478b0:	ldr	x16, [x28, #0x10]
100c478b4:	cmp	sp, x16
100c478b8:	b.ls	0x100c478f8
100c478bc:	str	x30, [sp, #-0x20]!
100c478c0:	stur	x29, [sp, #-0x8]
100c478c4:	sub	x29, sp, #0x8
100c478c8:	adrp	x27, 46629 ; 0x10c26c000
100c478cc:	add	x27, x27, #0x460
100c478d0:	ldp	x1, x2, [x27]
100c478d4:	cmp	x2, #0x9
100c478d8:	b.ls	0x100c478f0
100c478dc:	add	x0, x1, #0x120
100c478e0:	bl	0x100467c10
100c478e4:	ldur	x29, [sp, #-0x8]
100c478e8:	ldr	x30, [sp], #0x20
100c478ec:	ret
100c478f0:	bl	0x1000920b0
100c478f4:	nop
100c478f8:	mov	x3, x30
100c478fc:	bl	0x10008fe50
100c47900:	b	0x100c478b0
100c47904:	udf	#0x0
100c47908:	udf	#0x0
100c4790c:	udf	#0x0

# ====== 0x100c47910  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.RetroactiveMigrationStatus.Type ======
100c47910:	ldr	x16, [x28, #0x10]
100c47914:	cmp	sp, x16
100c47918:	b.ls	0x100c4795c
100c4791c:	str	x30, [sp, #-0x10]!
100c47920:	stur	x29, [sp, #-0x8]
100c47924:	sub	x29, sp, #0x8
100c47928:	adrp	x27, 46629 ; 0x10c26c000
100c4792c:	add	x27, x27, #0x460
100c47930:	ldp	x2, x3, [x27]
100c47934:	cmp	x3, #0x9
100c47938:	b.ls	0x100c47954
100c4793c:	add	x1, x2, #0x120
100c47940:	adrp	x0, 33606 ; 0x108f8d000
100c47944:	add	x0, x0, #0xcb8
100c47948:	ldur	x29, [sp, #-0x8]
100c4794c:	ldr	x30, [sp], #0x10
100c47950:	ret
100c47954:	bl	0x1000920b0
100c47958:	nop
100c4795c:	mov	x3, x30
100c47960:	bl	0x10008fe50
100c47964:	b	0x100c47910
100c47968:	udf	#0x0
100c4796c:	udf	#0x0

# ====== 0x100c47970  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.RetroactiveMigrationStatus.Number ======
100c47970:	ret
100c47974:	udf	#0x0
100c47978:	udf	#0x0
100c4797c:	udf	#0x0

# ====== 0x100c47980  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.RetroactiveMigrationStatus.EnumDescriptor ======
100c47980:	ldr	x16, [x28, #0x10]
100c47984:	cmp	sp, x16
100c47988:	b.ls	0x100c479e0
100c4798c:	str	x30, [sp, #-0x50]!
100c47990:	stur	x29, [sp, #-0x8]
100c47994:	sub	x29, sp, #0x8
100c47998:	bl	0x100c4b580
100c4799c:	stp	x1, x0, [sp, #0x38]
100c479a0:	str	x2, [sp, #0x30]
100c479a4:	orr	x0, xzr, #0x8
100c479a8:	adrp	x1, 30731 ; 0x108452000
100c479ac:	add	x1, x1, #0x500
100c479b0:	orr	x2, xzr, #0x1
100c479b4:	bl	0x100023230
100c479b8:	mov	x1, #0x9
100c479bc:	str	x1, [x0]
100c479c0:	ldp	x2, x1, [sp, #0x30]
100c479c4:	mov	x3, x0
100c479c8:	orr	x4, xzr, #0x1
100c479cc:	mov	x5, x4
100c479d0:	ldr	x0, [sp, #0x40]
100c479d4:	ldur	x29, [sp, #-0x8]
100c479d8:	ldr	x30, [sp], #0x50
100c479dc:	ret
100c479e0:	mov	x3, x30
100c479e4:	bl	0x10008fe50
100c479e8:	b	0x100c47980
100c479ec:	udf	#0x0

# ====== 0x100c479f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PostOnboardingState).Reset ======
100c479f0:	ldr	x16, [x28, #0x10]
100c479f4:	cmp	sp, x16
100c479f8:	b.ls	0x100c47a70
100c479fc:	str	x30, [sp, #-0x30]!
100c47a00:	stur	x29, [sp, #-0x8]
100c47a04:	sub	x29, sp, #0x8
100c47a08:	adrp	x27, 46699 ; 0x10c2b2000
100c47a0c:	ldr	w2, [x27, #0x360]
100c47a10:	cbz	w2, 0x100c47a30
100c47a14:	str	x0, [sp, #0x38]
100c47a18:	ldrsb	x27, [x0]
100c47a1c:	mov	x1, x0
100c47a20:	adrp	x0, 32210 ; 0x108a19000
100c47a24:	add	x0, x0, #0x2d8
100c47a28:	bl	0x100025110
100c47a2c:	ldr	x0, [sp, #0x38]
100c47a30:	stp	xzr, xzr, [x0]
100c47a34:	stp	xzr, xzr, [x0, #0x10]
100c47a38:	stp	xzr, xzr, [x0, #0x20]
100c47a3c:	adrp	x27, 46629 ; 0x10c26c000
100c47a40:	add	x27, x27, #0x480
100c47a44:	ldp	x1, x2, [x27]
100c47a48:	cbz	x2, 0x100c47a68
100c47a4c:	str	x1, [sp, #0x20]
100c47a50:	bl	0x100481360
100c47a54:	ldr	x1, [sp, #0x20]
100c47a58:	bl	0x100481380
100c47a5c:	ldur	x29, [sp, #-0x8]
100c47a60:	ldr	x30, [sp], #0x30
100c47a64:	ret
100c47a68:	bl	0x1000920b0
100c47a6c:	nop
100c47a70:	str	x0, [sp, #0x8]
100c47a74:	mov	x3, x30
100c47a78:	bl	0x10008fe50
100c47a7c:	ldr	x0, [sp, #0x8]
100c47a80:	b	0x100c479f0
100c47a84:	udf	#0x0
100c47a88:	udf	#0x0
100c47a8c:	udf	#0x0

# ====== 0x100c47a90  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PostOnboardingState).String ======
100c47a90:	ldr	x16, [x28, #0x10]
100c47a94:	cmp	sp, x16
100c47a98:	b.ls	0x100c47ac4
100c47a9c:	str	x30, [sp, #-0x20]!
100c47aa0:	stur	x29, [sp, #-0x8]
100c47aa4:	sub	x29, sp, #0x8
100c47aa8:	mov	x1, x0
100c47aac:	adrp	x0, 33543 ; 0x108f4e000
100c47ab0:	add	x0, x0, #0xb08
100c47ab4:	bl	0x10043bc70
100c47ab8:	ldur	x29, [sp, #-0x8]
100c47abc:	ldr	x30, [sp], #0x20
100c47ac0:	ret
100c47ac4:	str	x0, [sp, #0x8]
100c47ac8:	mov	x3, x30
100c47acc:	bl	0x10008fe50
100c47ad0:	ldr	x0, [sp, #0x8]
100c47ad4:	b	0x100c47a90
100c47ad8:	udf	#0x0
100c47adc:	udf	#0x0

# ====== 0x100c47ae0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PostOnboardingState).ProtoMessage ======
100c47ae0:	ret
100c47ae4:	udf	#0x0
100c47ae8:	udf	#0x0
100c47aec:	udf	#0x0

# ====== 0x100c47af0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PostOnboardingState).ProtoReflect ======
100c47af0:	ldr	x16, [x28, #0x10]
100c47af4:	cmp	sp, x16
100c47af8:	b.ls	0x100c47b78
100c47afc:	str	x30, [sp, #-0x40]!
100c47b00:	stur	x29, [sp, #-0x8]
100c47b04:	sub	x29, sp, #0x8
100c47b08:	adrp	x27, 46629 ; 0x10c26c000
100c47b0c:	add	x27, x27, #0x480
100c47b10:	ldp	x3, x4, [x27]
100c47b14:	cbz	x4, 0x100c47b70
100c47b18:	cbz	x0, 0x100c47b50
100c47b1c:	str	x3, [sp, #0x30]
100c47b20:	bl	0x100481360
100c47b24:	str	x0, [sp, #0x28]
100c47b28:	bl	0x100481370
100c47b2c:	cbnz	x0, 0x100c47b38
100c47b30:	ldp	x0, x1, [sp, #0x28]
100c47b34:	bl	0x100481380
100c47b38:	adrp	x0, 33658 ; 0x108fc1000
100c47b3c:	add	x0, x0, #0xda8
100c47b40:	ldr	x1, [sp, #0x28]
100c47b44:	ldur	x29, [sp, #-0x8]
100c47b48:	ldr	x30, [sp], #0x40
100c47b4c:	ret
100c47b50:	mov	x0, x3
100c47b54:	adrp	x1, 28957 ; 0x107d64000
100c47b58:	add	x1, x1, #0x830
100c47b5c:	mov	x2, xzr
100c47b60:	bl	0x10047bb10
100c47b64:	ldur	x29, [sp, #-0x8]
100c47b68:	ldr	x30, [sp], #0x40
100c47b6c:	ret
100c47b70:	bl	0x1000920b0
100c47b74:	nop
100c47b78:	str	x0, [sp, #0x8]
100c47b7c:	mov	x3, x30
100c47b80:	bl	0x10008fe50
100c47b84:	ldr	x0, [sp, #0x8]
100c47b88:	b	0x100c47af0
100c47b8c:	udf	#0x0

# ====== 0x100c47b90  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PostOnboardingState).Descriptor ======
100c47b90:	ldr	x16, [x28, #0x10]
100c47b94:	cmp	sp, x16
100c47b98:	b.ls	0x100c47be8
100c47b9c:	str	x30, [sp, #-0x50]!
100c47ba0:	stur	x29, [sp, #-0x8]
100c47ba4:	sub	x29, sp, #0x8
100c47ba8:	bl	0x100c4b580
100c47bac:	stp	x1, x0, [sp, #0x38]
100c47bb0:	str	x2, [sp, #0x30]
100c47bb4:	orr	x0, xzr, #0x8
100c47bb8:	adrp	x1, 30731 ; 0x108452000
100c47bbc:	add	x1, x1, #0x500
100c47bc0:	orr	x2, xzr, #0x1
100c47bc4:	bl	0x100023230
100c47bc8:	ldp	x2, x1, [sp, #0x30]
100c47bcc:	mov	x3, x0
100c47bd0:	orr	x4, xzr, #0x1
100c47bd4:	mov	x5, x4
100c47bd8:	ldr	x0, [sp, #0x40]
100c47bdc:	ldur	x29, [sp, #-0x8]
100c47be0:	ldr	x30, [sp], #0x50
100c47be4:	ret
100c47be8:	mov	x3, x30
100c47bec:	bl	0x10008fe50
100c47bf0:	b	0x100c47b90
100c47bf4:	udf	#0x0
100c47bf8:	udf	#0x0
100c47bfc:	udf	#0x0

# ====== 0x100c47c00  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PostOnboardingState).GetCompletedSteps ======
100c47c00:	cbz	x0, 0x100c47c14
100c47c04:	ldp	x3, x1, [x0, #0x8]
100c47c08:	ldr	x2, [x0, #0x18]
100c47c0c:	mov	x0, x3
100c47c10:	ret
100c47c14:	mov	x0, xzr
100c47c18:	mov	x1, xzr
100c47c1c:	mov	x2, xzr
100c47c20:	ret
100c47c24:	udf	#0x0
100c47c28:	udf	#0x0
100c47c2c:	udf	#0x0

# ====== 0x100c47c30  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).Reset ======
100c47c30:	ldr	x16, [x28, #0x10]
100c47c34:	cmp	sp, x16
100c47c38:	b.ls	0x100c47cd4
100c47c3c:	str	x30, [sp, #-0x30]!
100c47c40:	stur	x29, [sp, #-0x8]
100c47c44:	sub	x29, sp, #0x8
100c47c48:	adrp	x27, 46699 ; 0x10c2b2000
100c47c4c:	ldr	w2, [x27, #0x360]
100c47c50:	cbz	w2, 0x100c47c70
100c47c54:	str	x0, [sp, #0x38]
100c47c58:	ldrsb	x27, [x0]
100c47c5c:	mov	x1, x0
100c47c60:	adrp	x0, 33497 ; 0x108f20000
100c47c64:	add	x0, x0, #0xb18
100c47c68:	bl	0x100025110
100c47c6c:	ldr	x0, [sp, #0x38]
100c47c70:	mov	x1, x0
100c47c74:	orr	x2, xzr, #0x7
100c47c78:	stp	xzr, xzr, [x0], #0x10
100c47c7c:	stp	xzr, xzr, [x0], #0x10
100c47c80:	stp	xzr, xzr, [x0], #0x10
100c47c84:	stp	xzr, xzr, [x0], #0x10
100c47c88:	sub	x2, x2, #0x1
100c47c8c:	cbnz	x2, 0x100c47c78
100c47c90:	stp	xzr, xzr, [x0]
100c47c94:	adrp	x27, 46629 ; 0x10c26c000
100c47c98:	add	x27, x27, #0x480
100c47c9c:	ldp	x2, x3, [x27]
100c47ca0:	cmp	x3, #0x1
100c47ca4:	b.ls	0x100c47ccc
100c47ca8:	str	x2, [sp, #0x20]
100c47cac:	mov	x0, x1
100c47cb0:	bl	0x100481360
100c47cb4:	ldr	x1, [sp, #0x20]
100c47cb8:	add	x1, x1, #0x178
100c47cbc:	bl	0x100481380
100c47cc0:	ldur	x29, [sp, #-0x8]
100c47cc4:	ldr	x30, [sp], #0x30
100c47cc8:	ret
100c47ccc:	bl	0x1000920b0
100c47cd0:	nop
100c47cd4:	str	x0, [sp, #0x8]
100c47cd8:	mov	x3, x30
100c47cdc:	bl	0x10008fe50
100c47ce0:	ldr	x0, [sp, #0x8]
100c47ce4:	b	0x100c47c30
100c47ce8:	udf	#0x0
100c47cec:	udf	#0x0

# ====== 0x100c47cf0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).String ======
100c47cf0:	ldr	x16, [x28, #0x10]
100c47cf4:	cmp	sp, x16
100c47cf8:	b.ls	0x100c47d24
100c47cfc:	str	x30, [sp, #-0x20]!
100c47d00:	stur	x29, [sp, #-0x8]
100c47d04:	sub	x29, sp, #0x8
100c47d08:	mov	x1, x0
100c47d0c:	adrp	x0, 33520 ; 0x108f37000
100c47d10:	add	x0, x0, #0x348
100c47d14:	bl	0x10043bc70
100c47d18:	ldur	x29, [sp, #-0x8]
100c47d1c:	ldr	x30, [sp], #0x20
100c47d20:	ret
100c47d24:	str	x0, [sp, #0x8]
100c47d28:	mov	x3, x30
100c47d2c:	bl	0x10008fe50
100c47d30:	ldr	x0, [sp, #0x8]
100c47d34:	b	0x100c47cf0
100c47d38:	udf	#0x0
100c47d3c:	udf	#0x0

# ====== 0x100c47d40  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).ProtoMessage ======
100c47d40:	ret
100c47d44:	udf	#0x0
100c47d48:	udf	#0x0
100c47d4c:	udf	#0x0

# ====== 0x100c47d50  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).ProtoReflect ======
100c47d50:	ldr	x16, [x28, #0x10]
100c47d54:	cmp	sp, x16
100c47d58:	b.ls	0x100c47de0
100c47d5c:	str	x30, [sp, #-0x40]!
100c47d60:	stur	x29, [sp, #-0x8]
100c47d64:	sub	x29, sp, #0x8
100c47d68:	adrp	x27, 46629 ; 0x10c26c000
100c47d6c:	add	x27, x27, #0x480
100c47d70:	ldp	x3, x4, [x27]
100c47d74:	cmp	x4, #0x1
100c47d78:	b.ls	0x100c47dd8
100c47d7c:	add	x3, x3, #0x178
100c47d80:	cbz	x0, 0x100c47db8
100c47d84:	str	x3, [sp, #0x30]
100c47d88:	bl	0x100481360
100c47d8c:	str	x0, [sp, #0x28]
100c47d90:	bl	0x100481370
100c47d94:	cbnz	x0, 0x100c47da0
100c47d98:	ldp	x0, x1, [sp, #0x28]
100c47d9c:	bl	0x100481380
100c47da0:	adrp	x0, 33658 ; 0x108fc1000
100c47da4:	add	x0, x0, #0xda8
100c47da8:	ldr	x1, [sp, #0x28]
100c47dac:	ldur	x29, [sp, #-0x8]
100c47db0:	ldr	x30, [sp], #0x40
100c47db4:	ret
100c47db8:	mov	x0, x3
100c47dbc:	adrp	x1, 28958 ; 0x107d65000
100c47dc0:	add	x1, x1, #0x48
100c47dc4:	mov	x2, xzr
100c47dc8:	bl	0x10047bb10
100c47dcc:	ldur	x29, [sp, #-0x8]
100c47dd0:	ldr	x30, [sp], #0x40
100c47dd4:	ret
100c47dd8:	bl	0x1000920b0
100c47ddc:	nop
100c47de0:	str	x0, [sp, #0x8]
100c47de4:	mov	x3, x30
100c47de8:	bl	0x10008fe50
100c47dec:	ldr	x0, [sp, #0x8]
100c47df0:	b	0x100c47d50
100c47df4:	udf	#0x0
100c47df8:	udf	#0x0
100c47dfc:	udf	#0x0

# ====== 0x100c47e00  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).Descriptor ======
100c47e00:	ldr	x16, [x28, #0x10]
100c47e04:	cmp	sp, x16
100c47e08:	b.ls	0x100c47e5c
100c47e0c:	str	x30, [sp, #-0x50]!
100c47e10:	stur	x29, [sp, #-0x8]
100c47e14:	sub	x29, sp, #0x8
100c47e18:	bl	0x100c4b580
100c47e1c:	stp	x1, x0, [sp, #0x38]
100c47e20:	str	x2, [sp, #0x30]
100c47e24:	orr	x0, xzr, #0x8
100c47e28:	adrp	x1, 30731 ; 0x108452000
100c47e2c:	add	x1, x1, #0x500
100c47e30:	orr	x2, xzr, #0x1
100c47e34:	bl	0x100023230
100c47e38:	orr	x5, xzr, #0x1
100c47e3c:	str	x5, [x0]
100c47e40:	ldp	x2, x1, [sp, #0x30]
100c47e44:	mov	x3, x0
100c47e48:	mov	x4, x5
100c47e4c:	ldr	x0, [sp, #0x40]
100c47e50:	ldur	x29, [sp, #-0x8]
100c47e54:	ldr	x30, [sp], #0x50
100c47e58:	ret
100c47e5c:	mov	x3, x30
100c47e60:	bl	0x10008fe50
100c47e64:	b	0x100c47e00
100c47e68:	udf	#0x0
100c47e6c:	udf	#0x0

# ====== 0x100c47e70  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetAutoExecutionPolicy ======
100c47e70:	cbz	x0, 0x100c47e7c
100c47e74:	ldrsw	x0, [x0, #0x8]
100c47e78:	ret
100c47e7c:	mov	x0, xzr
100c47e80:	ret
100c47e84:	udf	#0x0
100c47e88:	udf	#0x0
100c47e8c:	udf	#0x0

# ====== 0x100c47e90  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetArtifactReviewMode ======
100c47e90:	cbz	x0, 0x100c47e9c
100c47e94:	ldrsw	x0, [x0, #0xc]
100c47e98:	ret
100c47e9c:	mov	x0, xzr
100c47ea0:	ret
100c47ea4:	udf	#0x0
100c47ea8:	udf	#0x0
100c47eac:	udf	#0x0

# ====== 0x100c47eb0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetAllowAgentAccessNonWorkspaceFiles ======
100c47eb0:	cbz	x0, 0x100c47ec4
100c47eb4:	ldr	x1, [x0, #0x10]
100c47eb8:	cbz	x1, 0x100c47ec4
100c47ebc:	ldrb	w0, [x1]
100c47ec0:	ret
100c47ec4:	mov	x0, xzr
100c47ec8:	ret
100c47ecc:	udf	#0x0

# ====== 0x100c47ed0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetAllowedCommands ======
100c47ed0:	cbz	x0, 0x100c47ee4
100c47ed4:	ldp	x3, x1, [x0, #0x18]
100c47ed8:	ldr	x2, [x0, #0x28]
100c47edc:	mov	x0, x3
100c47ee0:	ret
100c47ee4:	mov	x0, xzr
100c47ee8:	mov	x1, xzr
100c47eec:	mov	x2, xzr
100c47ef0:	ret
100c47ef4:	udf	#0x0
100c47ef8:	udf	#0x0
100c47efc:	udf	#0x0

# ====== 0x100c47f00  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetDeniedCommands ======
100c47f00:	cbz	x0, 0x100c47f14
100c47f04:	ldp	x3, x1, [x0, #0x30]
100c47f08:	ldr	x2, [x0, #0x40]
100c47f0c:	mov	x0, x3
100c47f10:	ret
100c47f14:	mov	x0, xzr
100c47f18:	mov	x1, xzr
100c47f1c:	mov	x2, xzr
100c47f20:	ret
100c47f24:	udf	#0x0
100c47f28:	udf	#0x0
100c47f2c:	udf	#0x0

# ====== 0x100c47f30  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetPlanningMode ======
100c47f30:	cbz	x0, 0x100c47f3c
100c47f34:	ldrsw	x0, [x0, #0x48]
100c47f38:	ret
100c47f3c:	mov	x0, xzr
100c47f40:	ret
100c47f44:	udf	#0x0
100c47f48:	udf	#0x0
100c47f4c:	udf	#0x0

# ====== 0x100c47f50  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetSecureModeEnabled ======
100c47f50:	cbz	x0, 0x100c47f64
100c47f54:	ldr	x1, [x0, #0x50]
100c47f58:	cbz	x1, 0x100c47f64
100c47f5c:	ldrb	w0, [x1]
100c47f60:	ret
100c47f64:	mov	x0, xzr
100c47f68:	ret
100c47f6c:	udf	#0x0

# ====== 0x100c47f70  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetAllowCascadeAccessGitignoreFiles ======
100c47f70:	cbz	x0, 0x100c47f84
100c47f74:	ldr	x1, [x0, #0x58]
100c47f78:	cbz	x1, 0x100c47f84
100c47f7c:	ldrb	w0, [x1]
100c47f80:	ret
100c47f84:	mov	x0, xzr
100c47f88:	ret
100c47f8c:	udf	#0x0

# ====== 0x100c47f90  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetEnableTerminalSandbox ======
100c47f90:	cbz	x0, 0x100c47fa4
100c47f94:	ldr	x1, [x0, #0x60]
100c47f98:	cbz	x1, 0x100c47fa4
100c47f9c:	ldrb	w0, [x1]
100c47fa0:	ret
100c47fa4:	mov	x0, xzr
100c47fa8:	ret
100c47fac:	udf	#0x0

# ====== 0x100c47fb0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetDisableDefaultCustomizations ======
100c47fb0:	cbz	x0, 0x100c47fc4
100c47fb4:	ldr	x1, [x0, #0x68]
100c47fb8:	cbz	x1, 0x100c47fc4
100c47fbc:	ldrb	w0, [x1]
100c47fc0:	ret
100c47fc4:	mov	x0, xzr
100c47fc8:	ret
100c47fcc:	udf	#0x0

# ====== 0x100c47fd0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetGlobalPermissionGrants ======
100c47fd0:	cbz	x0, 0x100c47fdc
100c47fd4:	ldr	x0, [x0, #0x70]
100c47fd8:	ret
100c47fdc:	mov	x0, xzr
100c47fe0:	ret
100c47fe4:	udf	#0x0
100c47fe8:	udf	#0x0
100c47fec:	udf	#0x0

# ====== 0x100c47ff0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetAgentEnvironment ======
100c47ff0:	cbz	x0, 0x100c48004
100c47ff4:	ldr	x1, [x0, #0x78]
100c47ff8:	cbz	x1, 0x100c48004
100c47ffc:	ldrsw	x0, [x1]
100c48000:	ret
100c48004:	mov	x0, xzr
100c48008:	ret
100c4800c:	udf	#0x0

# ====== 0x100c48010  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetVerboseAgentChat ======
100c48010:	cbz	x0, 0x100c48024
100c48014:	ldr	x1, [x0, #0x80]
100c48018:	cbz	x1, 0x100c48024
100c4801c:	ldrb	w0, [x1]
100c48020:	ret
100c48024:	mov	x0, xzr
100c48028:	ret
100c4802c:	udf	#0x0

# ====== 0x100c48030  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetSandboxAllowNetwork ======
100c48030:	cbz	x0, 0x100c48044
100c48034:	ldr	x1, [x0, #0x88]
100c48038:	cbz	x1, 0x100c48044
100c4803c:	ldrb	w0, [x1]
100c48040:	ret
100c48044:	mov	x0, xzr
100c48048:	ret
100c4804c:	udf	#0x0

# ====== 0x100c48050  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetNonWorkspaceFileAccessPolicy ======
100c48050:	cbz	x0, 0x100c48064
100c48054:	ldr	x1, [x0, #0x90]
100c48058:	cbz	x1, 0x100c48064
100c4805c:	ldrsw	x0, [x1]
100c48060:	ret
100c48064:	mov	x0, xzr
100c48068:	ret
100c4806c:	udf	#0x0

# ====== 0x100c48070  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetInternetAccessPolicy ======
100c48070:	cbz	x0, 0x100c48084
100c48074:	ldr	x1, [x0, #0x98]
100c48078:	cbz	x1, 0x100c48084
100c4807c:	ldrsw	x0, [x1]
100c48080:	ret
100c48084:	mov	x0, xzr
100c48088:	ret
100c4808c:	udf	#0x0

# ====== 0x100c48090  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetAllowAgentAccessGitignoreFiles ======
100c48090:	cbz	x0, 0x100c480a4
100c48094:	ldr	x1, [x0, #0xa0]
100c48098:	cbz	x1, 0x100c480a4
100c4809c:	ldrb	w0, [x1]
100c480a0:	ret
100c480a4:	mov	x0, xzr
100c480a8:	ret
100c480ac:	udf	#0x0

# ====== 0x100c480b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetThemeMode ======
100c480b0:	cbz	x0, 0x100c480bc
100c480b4:	ldrsw	x0, [x0, #0xa8]
100c480b8:	ret
100c480bc:	mov	x0, xzr
100c480c0:	ret
100c480c4:	udf	#0x0
100c480c8:	udf	#0x0
100c480cc:	udf	#0x0

# ====== 0x100c480d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetCustomThemeSeedsLight ======
100c480d0:	cbz	x0, 0x100c480dc
100c480d4:	ldr	x0, [x0, #0xb0]
100c480d8:	ret
100c480dc:	mov	x0, xzr
100c480e0:	ret
100c480e4:	udf	#0x0
100c480e8:	udf	#0x0
100c480ec:	udf	#0x0

# ====== 0x100c480f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetCustomThemeSeedsDark ======
100c480f0:	cbz	x0, 0x100c480fc
100c480f4:	ldr	x0, [x0, #0xb8]
100c480f8:	ret
100c480fc:	mov	x0, xzr
100c48100:	ret
100c48104:	udf	#0x0
100c48108:	udf	#0x0
100c4810c:	udf	#0x0

# ====== 0x100c48110  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetBrowserJsExecutionPolicy ======
100c48110:	cbz	x0, 0x100c4811c
100c48114:	ldrsw	x0, [x0, #0xc0]
100c48118:	ret
100c4811c:	mov	x0, xzr
100c48120:	ret
100c48124:	udf	#0x0
100c48128:	udf	#0x0
100c4812c:	udf	#0x0

# ====== 0x100c48130  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetMaxClonedWorkspaces ======
100c48130:	cbz	x0, 0x100c48144
100c48134:	ldr	x1, [x0, #0xc8]
100c48138:	cbz	x1, 0x100c48144
100c4813c:	ldrsw	x0, [x1]
100c48140:	ret
100c48144:	mov	x0, xzr
100c48148:	ret
100c4814c:	udf	#0x0

# ====== 0x100c48150  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetMaxClonesPerWorkspace ======
100c48150:	cbz	x0, 0x100c48164
100c48154:	ldr	x1, [x0, #0xd0]
100c48158:	cbz	x1, 0x100c48164
100c4815c:	ldrsw	x0, [x1]
100c48160:	ret
100c48164:	mov	x0, xzr
100c48168:	ret
100c4816c:	udf	#0x0

# ====== 0x100c48170  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetDisableEagerCloning ======
100c48170:	cbz	x0, 0x100c48184
100c48174:	ldr	x1, [x0, #0xd8]
100c48178:	cbz	x1, 0x100c48184
100c4817c:	ldrb	w0, [x1]
100c48180:	ret
100c48184:	mov	x0, xzr
100c48188:	ret
100c4818c:	udf	#0x0

# ====== 0x100c48190  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetGcpRegion ======
100c48190:	cbz	x0, 0x100c481a4
100c48194:	ldr	x2, [x0, #0xe0]
100c48198:	cbz	x2, 0x100c481a4
100c4819c:	ldp	x0, x1, [x2]
100c481a0:	ret
100c481a4:	mov	x0, xzr
100c481a8:	mov	x1, xzr
100c481ac:	ret

# ====== 0x100c481b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetRemoteControlEnabled ======
100c481b0:	cbz	x0, 0x100c481c4
100c481b4:	ldr	x1, [x0, #0xe8]
100c481b8:	cbz	x1, 0x100c481c4
100c481bc:	ldrb	w0, [x1]
100c481c0:	ret
100c481c4:	mov	x0, xzr
100c481c8:	ret
100c481cc:	udf	#0x0

# ====== 0x100c481d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetUseAiCredits ======
100c481d0:	cbz	x0, 0x100c481e4
100c481d4:	ldr	x1, [x0, #0xf0]
100c481d8:	cbz	x1, 0x100c481e4
100c481dc:	ldrb	w0, [x1]
100c481e0:	ret
100c481e4:	mov	x0, xzr
100c481e8:	ret
100c481ec:	udf	#0x0

# ====== 0x100c481f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetActiveProfile ======
100c481f0:	cbz	x0, 0x100c48204
100c481f4:	ldr	x2, [x0, #0xf8]
100c481f8:	cbz	x2, 0x100c48204
100c481fc:	ldp	x0, x1, [x2]
100c48200:	ret
100c48204:	mov	x0, xzr
100c48208:	mov	x1, xzr
100c4820c:	ret

# ====== 0x100c48210  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetConversationWidth ======
100c48210:	cbz	x0, 0x100c48224
100c48214:	ldr	x1, [x0, #0x100]
100c48218:	cbz	x1, 0x100c48224
100c4821c:	ldrsw	x0, [x1]
100c48220:	ret
100c48224:	mov	x0, xzr
100c48228:	ret
100c4822c:	udf	#0x0

# ====== 0x100c48230  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetRemoteControlHostname ======
100c48230:	cbz	x0, 0x100c48244
100c48234:	ldr	x2, [x0, #0x108]
100c48238:	cbz	x2, 0x100c48244
100c4823c:	ldp	x0, x1, [x2]
100c48240:	ret
100c48244:	mov	x0, xzr
100c48248:	mov	x1, xzr
100c4824c:	ret

# ====== 0x100c48250  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetCliRemoteControlHostname ======
100c48250:	cbz	x0, 0x100c48264
100c48254:	ldr	x2, [x0, #0x110]
100c48258:	cbz	x2, 0x100c48264
100c4825c:	ldp	x0, x1, [x2]
100c48260:	ret
100c48264:	mov	x0, xzr
100c48268:	mov	x1, xzr
100c4826c:	ret

# ====== 0x100c48270  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetQueuedMessageDeliveryStrategy ======
100c48270:	cbz	x0, 0x100c48284
100c48274:	ldr	x1, [x0, #0x118]
100c48278:	cbz	x1, 0x100c48284
100c4827c:	ldrsw	x0, [x1]
100c48280:	ret
100c48284:	mov	x0, xzr
100c48288:	ret
100c4828c:	udf	#0x0

# ====== 0x100c48290  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetGoogleConfig ======
100c48290:	cbz	x0, 0x100c4829c
100c48294:	ldr	x0, [x0, #0x120]
100c48298:	ret
100c4829c:	mov	x0, xzr
100c482a0:	ret
100c482a4:	udf	#0x0
100c482a8:	udf	#0x0
100c482ac:	udf	#0x0

# ====== 0x100c482b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetEnableBusinessLogin ======
100c482b0:	cbz	x0, 0x100c482c4
100c482b4:	ldr	x1, [x0, #0x128]
100c482b8:	cbz	x1, 0x100c482c4
100c482bc:	ldrb	w0, [x1]
100c482c0:	ret
100c482c4:	mov	x0, xzr
100c482c8:	ret
100c482cc:	udf	#0x0

# ====== 0x100c482d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetEnableNotificationsForSpecialEvents ======
100c482d0:	cbz	x0, 0x100c482e4
100c482d4:	ldr	x1, [x0, #0x130]
100c482d8:	cbz	x1, 0x100c482e4
100c482dc:	ldrb	w0, [x1]
100c482e0:	ret
100c482e4:	mov	x0, xzr
100c482e8:	ret
100c482ec:	udf	#0x0

# ====== 0x100c482f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetEnablePersonalCustomizations ======
100c482f0:	cbz	x0, 0x100c48304
100c482f4:	ldr	x1, [x0, #0x138]
100c482f8:	cbz	x1, 0x100c48304
100c482fc:	ldrb	w0, [x1]
100c48300:	ret
100c48304:	mov	x0, xzr
100c48308:	ret
100c4830c:	udf	#0x0

# ====== 0x100c48310  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetShellSetupScript ======
100c48310:	cbz	x0, 0x100c48324
100c48314:	ldr	x2, [x0, #0x140]
100c48318:	cbz	x2, 0x100c48324
100c4831c:	ldp	x0, x1, [x2]
100c48320:	ret
100c48324:	mov	x0, xzr
100c48328:	mov	x1, xzr
100c4832c:	ret

# ====== 0x100c48330  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetEnableSoundsForSpecialEvents ======
100c48330:	cbz	x0, 0x100c48344
100c48334:	ldr	x1, [x0, #0x148]
100c48338:	cbz	x1, 0x100c48344
100c4833c:	ldrb	w0, [x1]
100c48340:	ret
100c48344:	mov	x0, xzr
100c48348:	ret
100c4834c:	udf	#0x0

# ====== 0x100c48350  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetPermissionPreset ======
100c48350:	cbz	x0, 0x100c4835c
100c48354:	ldrsw	x0, [x0, #0x150]
100c48358:	ret
100c4835c:	mov	x0, xzr
100c48360:	ret
100c48364:	udf	#0x0
100c48368:	udf	#0x0
100c4836c:	udf	#0x0

# ====== 0x100c48370  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetEnableAdc ======
100c48370:	cbz	x0, 0x100c48384
100c48374:	ldr	x1, [x0, #0x158]
100c48378:	cbz	x1, 0x100c48384
100c4837c:	ldrb	w0, [x1]
100c48380:	ret
100c48384:	mov	x0, xzr
100c48388:	ret
100c4838c:	udf	#0x0

# ====== 0x100c48390  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetPermissionGrantsV2Migrated ======
100c48390:	cbz	x0, 0x100c483a4
100c48394:	ldr	x1, [x0, #0x160]
100c48398:	cbz	x1, 0x100c483a4
100c4839c:	ldrb	w0, [x1]
100c483a0:	ret
100c483a4:	mov	x0, xzr
100c483a8:	ret
100c483ac:	udf	#0x0

# ====== 0x100c483b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetSandboxEnabledAtV2Migration ======
100c483b0:	cbz	x0, 0x100c483c4
100c483b4:	ldr	x1, [x0, #0x168]
100c483b8:	cbz	x1, 0x100c483c4
100c483bc:	ldrb	w0, [x1]
100c483c0:	ret
100c483c4:	mov	x0, xzr
100c483c8:	ret
100c483cc:	udf	#0x0

# ====== 0x100c483d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetVertexServiceTier ======
100c483d0:	cbz	x0, 0x100c483e4
100c483d4:	ldr	x2, [x0, #0x170]
100c483d8:	cbz	x2, 0x100c483e4
100c483dc:	ldp	x0, x1, [x2]
100c483e0:	ret
100c483e4:	mov	x0, xzr
100c483e8:	mov	x1, xzr
100c483ec:	ret

# ====== 0x100c483f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetSandboxProxy ======
100c483f0:	cbz	x0, 0x100c483fc
100c483f4:	ldr	x0, [x0, #0x178]
100c483f8:	ret
100c483fc:	mov	x0, xzr
100c48400:	ret
100c48404:	udf	#0x0
100c48408:	udf	#0x0
100c4840c:	udf	#0x0

# ====== 0x100c48410  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetTerminalPlacement ======
100c48410:	cbz	x0, 0x100c48424
100c48414:	ldr	x1, [x0, #0x180]
100c48418:	cbz	x1, 0x100c48424
100c4841c:	ldrsw	x0, [x1]
100c48420:	ret
100c48424:	mov	x0, xzr
100c48428:	ret
100c4842c:	udf	#0x0

# ====== 0x100c48430  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetAgentSoundVolume ======
100c48430:	cbz	x0, 0x100c48444
100c48434:	ldr	x1, [x0, #0x188]
100c48438:	cbz	x1, 0x100c48444
100c4843c:	ldrsw	x0, [x1]
100c48440:	ret
100c48444:	mov	x0, xzr
100c48448:	ret
100c4844c:	udf	#0x0

# ====== 0x100c48450  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetVoiceName ======
100c48450:	cbz	x0, 0x100c48464
100c48454:	ldr	x2, [x0, #0x190]
100c48458:	cbz	x2, 0x100c48464
100c4845c:	ldp	x0, x1, [x2]
100c48460:	ret
100c48464:	mov	x0, xzr
100c48468:	mov	x1, xzr
100c4846c:	ret

# ====== 0x100c48470  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetVoiceVolume ======
100c48470:	cbz	x0, 0x100c48484
100c48474:	ldr	x1, [x0, #0x198]
100c48478:	cbz	x1, 0x100c48484
100c4847c:	ldrsw	x0, [x1]
100c48480:	ret
100c48484:	mov	x0, xzr
100c48488:	ret
100c4848c:	udf	#0x0

# ====== 0x100c48490  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetVoiceInputDeviceId ======
100c48490:	cbz	x0, 0x100c484a4
100c48494:	ldr	x2, [x0, #0x1a0]
100c48498:	cbz	x2, 0x100c484a4
100c4849c:	ldp	x0, x1, [x2]
100c484a0:	ret
100c484a4:	mov	x0, xzr
100c484a8:	mov	x1, xzr
100c484ac:	ret

# ====== 0x100c484b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetCustomKeybindings ======
100c484b0:	cbz	x0, 0x100c484bc
100c484b4:	ldr	x0, [x0, #0x1a8]
100c484b8:	ret
100c484bc:	mov	x0, xzr
100c484c0:	ret
100c484c4:	udf	#0x0
100c484c8:	udf	#0x0
100c484cc:	udf	#0x0

# ====== 0x100c484d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetVerboseConversationSteps ======
100c484d0:	cbz	x0, 0x100c484e4
100c484d4:	ldr	x1, [x0, #0x1b0]
100c484d8:	cbz	x1, 0x100c484e4
100c484dc:	ldrb	w0, [x1]
100c484e0:	ret
100c484e4:	mov	x0, xzr
100c484e8:	ret
100c484ec:	udf	#0x0

# ====== 0x100c484f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).GetVoiceSpeed ======
100c484f0:	cbz	x0, 0x100c48504
100c484f4:	ldr	x0, [x0, #0x1b8]
100c484f8:	cbz	x0, 0x100c48504
100c484fc:	ldr	d0, [x0]
100c48500:	ret
100c48504:	fmov	d0, xzr
100c48508:	ret
100c4850c:	udf	#0x0

# ====== 0x100c48510  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings).XXX_OneofWrappers ======
100c48510:	adrp	x0, 46694 ; 0x10c2ae000
100c48514:	add	x0, x0, #0x780
100c48518:	mov	x1, xzr
100c4851c:	mov	x2, xzr
100c48520:	ret
100c48524:	udf	#0x0
100c48528:	udf	#0x0
100c4852c:	udf	#0x0

# ====== 0x100c48530  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybinding).Reset ======
100c48530:	ldr	x16, [x28, #0x10]
100c48534:	cmp	sp, x16
100c48538:	b.ls	0x100c485c0
100c4853c:	str	x30, [sp, #-0x30]!
100c48540:	stur	x29, [sp, #-0x8]
100c48544:	sub	x29, sp, #0x8
100c48548:	adrp	x27, 46698 ; 0x10c2b2000
100c4854c:	ldr	w2, [x27, #0x360]
100c48550:	cbz	w2, 0x100c48570
100c48554:	str	x0, [sp, #0x38]
100c48558:	ldrsb	x27, [x0]
100c4855c:	mov	x1, x0
100c48560:	adrp	x0, 33046 ; 0x108d5e000
100c48564:	add	x0, x0, #0x400
100c48568:	bl	0x100025110
100c4856c:	ldr	x0, [sp, #0x38]
100c48570:	stp	xzr, xzr, [x0]
100c48574:	stp	xzr, xzr, [x0, #0x10]
100c48578:	stp	xzr, xzr, [x0, #0x20]
100c4857c:	stp	xzr, xzr, [x0, #0x30]
100c48580:	str	xzr, [x0, #0x40]
100c48584:	adrp	x27, 46628 ; 0x10c26c000
100c48588:	add	x27, x27, #0x480
100c4858c:	ldp	x1, x2, [x27]
100c48590:	cmp	x2, #0x2
100c48594:	b.ls	0x100c485b8
100c48598:	str	x1, [sp, #0x20]
100c4859c:	bl	0x100481360
100c485a0:	ldr	x1, [sp, #0x20]
100c485a4:	add	x1, x1, #0x2f0
100c485a8:	bl	0x100481380
100c485ac:	ldur	x29, [sp, #-0x8]
100c485b0:	ldr	x30, [sp], #0x30
100c485b4:	ret
100c485b8:	bl	0x1000920b0
100c485bc:	nop
100c485c0:	str	x0, [sp, #0x8]
100c485c4:	mov	x3, x30
100c485c8:	bl	0x10008fe50
100c485cc:	ldr	x0, [sp, #0x8]
100c485d0:	b	0x100c48530
100c485d4:	udf	#0x0
100c485d8:	udf	#0x0
100c485dc:	udf	#0x0

# ====== 0x100c485e0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybinding).String ======
100c485e0:	ldr	x16, [x28, #0x10]
100c485e4:	cmp	sp, x16
100c485e8:	b.ls	0x100c48614
100c485ec:	str	x30, [sp, #-0x20]!
100c485f0:	stur	x29, [sp, #-0x8]
100c485f4:	sub	x29, sp, #0x8
100c485f8:	mov	x1, x0
100c485fc:	adrp	x0, 33542 ; 0x108f4e000
100c48600:	add	x0, x0, #0xa48
100c48604:	bl	0x10043bc70
100c48608:	ldur	x29, [sp, #-0x8]
100c4860c:	ldr	x30, [sp], #0x20
100c48610:	ret
100c48614:	str	x0, [sp, #0x8]
100c48618:	mov	x3, x30
100c4861c:	bl	0x10008fe50
100c48620:	ldr	x0, [sp, #0x8]
100c48624:	b	0x100c485e0
100c48628:	udf	#0x0
100c4862c:	udf	#0x0

# ====== 0x100c48630  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybinding).ProtoMessage ======
100c48630:	ret
100c48634:	udf	#0x0
100c48638:	udf	#0x0
100c4863c:	udf	#0x0

# ====== 0x100c48640  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybinding).ProtoReflect ======
100c48640:	ldr	x16, [x28, #0x10]
100c48644:	cmp	sp, x16
100c48648:	b.ls	0x100c486d0
100c4864c:	str	x30, [sp, #-0x40]!
100c48650:	stur	x29, [sp, #-0x8]
100c48654:	sub	x29, sp, #0x8
100c48658:	adrp	x27, 46628 ; 0x10c26c000
100c4865c:	add	x27, x27, #0x480
100c48660:	ldp	x3, x4, [x27]
100c48664:	cmp	x4, #0x2
100c48668:	b.ls	0x100c486c8
100c4866c:	add	x3, x3, #0x2f0
100c48670:	cbz	x0, 0x100c486a8
100c48674:	str	x3, [sp, #0x30]
100c48678:	bl	0x100481360
100c4867c:	str	x0, [sp, #0x28]
100c48680:	bl	0x100481370
100c48684:	cbnz	x0, 0x100c48690
100c48688:	ldp	x0, x1, [sp, #0x28]
100c4868c:	bl	0x100481380
100c48690:	adrp	x0, 33657 ; 0x108fc1000
100c48694:	add	x0, x0, #0xda8
100c48698:	ldr	x1, [sp, #0x28]
100c4869c:	ldur	x29, [sp, #-0x8]
100c486a0:	ldr	x30, [sp], #0x40
100c486a4:	ret
100c486a8:	mov	x0, x3
100c486ac:	adrp	x1, 28955 ; 0x107d63000
100c486b0:	add	x1, x1, #0xeb8
100c486b4:	mov	x2, xzr
100c486b8:	bl	0x10047bb10
100c486bc:	ldur	x29, [sp, #-0x8]
100c486c0:	ldr	x30, [sp], #0x40
100c486c4:	ret
100c486c8:	bl	0x1000920b0
100c486cc:	nop
100c486d0:	str	x0, [sp, #0x8]
100c486d4:	mov	x3, x30
100c486d8:	bl	0x10008fe50
100c486dc:	ldr	x0, [sp, #0x8]
100c486e0:	b	0x100c48640
100c486e4:	udf	#0x0
100c486e8:	udf	#0x0
100c486ec:	udf	#0x0

# ====== 0x100c486f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybinding).Descriptor ======
100c486f0:	ldr	x16, [x28, #0x10]
100c486f4:	cmp	sp, x16
100c486f8:	b.ls	0x100c48750
100c486fc:	str	x30, [sp, #-0x50]!
100c48700:	stur	x29, [sp, #-0x8]
100c48704:	sub	x29, sp, #0x8
100c48708:	bl	0x100c4b580
100c4870c:	stp	x1, x0, [sp, #0x38]
100c48710:	str	x2, [sp, #0x30]
100c48714:	orr	x0, xzr, #0x8
100c48718:	adrp	x1, 30730 ; 0x108452000
100c4871c:	add	x1, x1, #0x500
100c48720:	orr	x2, xzr, #0x1
100c48724:	bl	0x100023230
100c48728:	orr	x1, xzr, #0x2
100c4872c:	str	x1, [x0]
100c48730:	ldp	x2, x1, [sp, #0x30]
100c48734:	mov	x3, x0
100c48738:	orr	x4, xzr, #0x1
100c4873c:	mov	x5, x4
100c48740:	ldr	x0, [sp, #0x40]
100c48744:	ldur	x29, [sp, #-0x8]
100c48748:	ldr	x30, [sp], #0x50
100c4874c:	ret
100c48750:	mov	x3, x30
100c48754:	bl	0x10008fe50
100c48758:	b	0x100c486f0
100c4875c:	udf	#0x0

# ====== 0x100c48760  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybinding).GetMod ======
100c48760:	cbz	x0, 0x100c48774
100c48764:	ldr	x1, [x0, #0x8]
100c48768:	cbz	x1, 0x100c48774
100c4876c:	ldrb	w0, [x1]
100c48770:	ret
100c48774:	mov	x0, xzr
100c48778:	ret
100c4877c:	udf	#0x0

# ====== 0x100c48780  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybinding).GetCtrl ======
100c48780:	cbz	x0, 0x100c48794
100c48784:	ldr	x1, [x0, #0x10]
100c48788:	cbz	x1, 0x100c48794
100c4878c:	ldrb	w0, [x1]
100c48790:	ret
100c48794:	mov	x0, xzr
100c48798:	ret
100c4879c:	udf	#0x0

# ====== 0x100c487a0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybinding).GetAlt ======
100c487a0:	cbz	x0, 0x100c487b4
100c487a4:	ldr	x1, [x0, #0x18]
100c487a8:	cbz	x1, 0x100c487b4
100c487ac:	ldrb	w0, [x1]
100c487b0:	ret
100c487b4:	mov	x0, xzr
100c487b8:	ret
100c487bc:	udf	#0x0

# ====== 0x100c487c0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybinding).GetShift ======
100c487c0:	cbz	x0, 0x100c487d4
100c487c4:	ldr	x1, [x0, #0x20]
100c487c8:	cbz	x1, 0x100c487d4
100c487cc:	ldrb	w0, [x1]
100c487d0:	ret
100c487d4:	mov	x0, xzr
100c487d8:	ret
100c487dc:	udf	#0x0

# ====== 0x100c487e0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybinding).GetKey ======
100c487e0:	cbz	x0, 0x100c487f4
100c487e4:	ldr	x2, [x0, #0x28]
100c487e8:	cbz	x2, 0x100c487f4
100c487ec:	ldp	x0, x1, [x2]
100c487f0:	ret
100c487f4:	mov	x0, xzr
100c487f8:	mov	x1, xzr
100c487fc:	ret

# ====== 0x100c48800  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybinding).GetCode ======
100c48800:	cbz	x0, 0x100c48814
100c48804:	ldr	x2, [x0, #0x30]
100c48808:	cbz	x2, 0x100c48814
100c4880c:	ldp	x0, x1, [x2]
100c48810:	ret
100c48814:	mov	x0, xzr
100c48818:	mov	x1, xzr
100c4881c:	ret

# ====== 0x100c48820  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybinding).XXX_OneofWrappers ======
100c48820:	adrp	x0, 46694 ; 0x10c2ae000
100c48824:	add	x0, x0, #0x780
100c48828:	mov	x1, xzr
100c4882c:	mov	x2, xzr
100c48830:	ret
100c48834:	udf	#0x0
100c48838:	udf	#0x0
100c4883c:	udf	#0x0

# ====== 0x100c48840  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingList).Reset ======
100c48840:	ldr	x16, [x28, #0x10]
100c48844:	cmp	sp, x16
100c48848:	b.ls	0x100c488c8
100c4884c:	str	x30, [sp, #-0x30]!
100c48850:	stur	x29, [sp, #-0x8]
100c48854:	sub	x29, sp, #0x8
100c48858:	adrp	x27, 46698 ; 0x10c2b2000
100c4885c:	ldr	w2, [x27, #0x360]
100c48860:	cbz	w2, 0x100c48880
100c48864:	str	x0, [sp, #0x38]
100c48868:	ldrsb	x27, [x0]
100c4886c:	mov	x1, x0
100c48870:	adrp	x0, 32209 ; 0x108a19000
100c48874:	add	x0, x0, #0x98
100c48878:	bl	0x100025110
100c4887c:	ldr	x0, [sp, #0x38]
100c48880:	stp	xzr, xzr, [x0]
100c48884:	stp	xzr, xzr, [x0, #0x10]
100c48888:	stp	xzr, xzr, [x0, #0x20]
100c4888c:	adrp	x27, 46628 ; 0x10c26c000
100c48890:	add	x27, x27, #0x480
100c48894:	ldp	x1, x2, [x27]
100c48898:	cmp	x2, #0x3
100c4889c:	b.ls	0x100c488c0
100c488a0:	str	x1, [sp, #0x20]
100c488a4:	bl	0x100481360
100c488a8:	ldr	x1, [sp, #0x20]
100c488ac:	add	x1, x1, #0x468
100c488b0:	bl	0x100481380
100c488b4:	ldur	x29, [sp, #-0x8]
100c488b8:	ldr	x30, [sp], #0x30
100c488bc:	ret
100c488c0:	bl	0x1000920b0
100c488c4:	nop
100c488c8:	str	x0, [sp, #0x8]
100c488cc:	mov	x3, x30
100c488d0:	bl	0x10008fe50
100c488d4:	ldr	x0, [sp, #0x8]
100c488d8:	b	0x100c48840
100c488dc:	udf	#0x0

# ====== 0x100c488e0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingList).String ======
100c488e0:	ldr	x16, [x28, #0x10]
100c488e4:	cmp	sp, x16
100c488e8:	b.ls	0x100c48914
100c488ec:	str	x30, [sp, #-0x20]!
100c488f0:	stur	x29, [sp, #-0x8]
100c488f4:	sub	x29, sp, #0x8
100c488f8:	mov	x1, x0
100c488fc:	adrp	x0, 33542 ; 0x108f4e000
100c48900:	add	x0, x0, #0xa28
100c48904:	bl	0x10043bc70
100c48908:	ldur	x29, [sp, #-0x8]
100c4890c:	ldr	x30, [sp], #0x20
100c48910:	ret
100c48914:	str	x0, [sp, #0x8]
100c48918:	mov	x3, x30
100c4891c:	bl	0x10008fe50
100c48920:	ldr	x0, [sp, #0x8]
100c48924:	b	0x100c488e0
100c48928:	udf	#0x0
100c4892c:	udf	#0x0

# ====== 0x100c48930  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingList).ProtoMessage ======
100c48930:	ret
100c48934:	udf	#0x0
100c48938:	udf	#0x0
100c4893c:	udf	#0x0

# ====== 0x100c48940  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingList).ProtoReflect ======
100c48940:	ldr	x16, [x28, #0x10]
100c48944:	cmp	sp, x16
100c48948:	b.ls	0x100c489d0
100c4894c:	str	x30, [sp, #-0x40]!
100c48950:	stur	x29, [sp, #-0x8]
100c48954:	sub	x29, sp, #0x8
100c48958:	adrp	x27, 46628 ; 0x10c26c000
100c4895c:	add	x27, x27, #0x480
100c48960:	ldp	x3, x4, [x27]
100c48964:	cmp	x4, #0x3
100c48968:	b.ls	0x100c489c8
100c4896c:	add	x3, x3, #0x468
100c48970:	cbz	x0, 0x100c489a8
100c48974:	str	x3, [sp, #0x30]
100c48978:	bl	0x100481360
100c4897c:	str	x0, [sp, #0x28]
100c48980:	bl	0x100481370
100c48984:	cbnz	x0, 0x100c48990
100c48988:	ldp	x0, x1, [sp, #0x28]
100c4898c:	bl	0x100481380
100c48990:	adrp	x0, 33657 ; 0x108fc1000
100c48994:	add	x0, x0, #0xda8
100c48998:	ldr	x1, [sp, #0x28]
100c4899c:	ldur	x29, [sp, #-0x8]
100c489a0:	ldr	x30, [sp], #0x40
100c489a4:	ret
100c489a8:	mov	x0, x3
100c489ac:	adrp	x1, 28955 ; 0x107d63000
100c489b0:	add	x1, x1, #0xfc0
100c489b4:	mov	x2, xzr
100c489b8:	bl	0x10047bb10
100c489bc:	ldur	x29, [sp, #-0x8]
100c489c0:	ldr	x30, [sp], #0x40
100c489c4:	ret
100c489c8:	bl	0x1000920b0
100c489cc:	nop
100c489d0:	str	x0, [sp, #0x8]
100c489d4:	mov	x3, x30
100c489d8:	bl	0x10008fe50
100c489dc:	ldr	x0, [sp, #0x8]
100c489e0:	b	0x100c48940
100c489e4:	udf	#0x0
100c489e8:	udf	#0x0
100c489ec:	udf	#0x0

# ====== 0x100c489f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingList).Descriptor ======
100c489f0:	ldr	x16, [x28, #0x10]
100c489f4:	cmp	sp, x16
100c489f8:	b.ls	0x100c48a50
100c489fc:	str	x30, [sp, #-0x50]!
100c48a00:	stur	x29, [sp, #-0x8]
100c48a04:	sub	x29, sp, #0x8
100c48a08:	bl	0x100c4b580
100c48a0c:	stp	x1, x0, [sp, #0x38]
100c48a10:	str	x2, [sp, #0x30]
100c48a14:	orr	x0, xzr, #0x8
100c48a18:	adrp	x1, 30730 ; 0x108452000
100c48a1c:	add	x1, x1, #0x500
100c48a20:	orr	x2, xzr, #0x1
100c48a24:	bl	0x100023230
100c48a28:	orr	x1, xzr, #0x3
100c48a2c:	str	x1, [x0]
100c48a30:	ldp	x2, x1, [sp, #0x30]
100c48a34:	mov	x3, x0
100c48a38:	orr	x4, xzr, #0x1
100c48a3c:	mov	x5, x4
100c48a40:	ldr	x0, [sp, #0x40]
100c48a44:	ldur	x29, [sp, #-0x8]
100c48a48:	ldr	x30, [sp], #0x50
100c48a4c:	ret
100c48a50:	mov	x3, x30
100c48a54:	bl	0x10008fe50
100c48a58:	b	0x100c489f0
100c48a5c:	udf	#0x0

# ====== 0x100c48a60  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingList).GetBindings ======
100c48a60:	cbz	x0, 0x100c48a74
100c48a64:	ldp	x3, x1, [x0, #0x8]
100c48a68:	ldr	x2, [x0, #0x18]
100c48a6c:	mov	x0, x3
100c48a70:	ret
100c48a74:	mov	x0, xzr
100c48a78:	mov	x1, xzr
100c48a7c:	mov	x2, xzr
100c48a80:	ret
100c48a84:	udf	#0x0
100c48a88:	udf	#0x0
100c48a8c:	udf	#0x0

# ====== 0x100c48a90  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PlatformKeybindingOverrides).Reset ======
100c48a90:	ldr	x16, [x28, #0x10]
100c48a94:	cmp	sp, x16
100c48a98:	b.ls	0x100c48b10
100c48a9c:	str	x30, [sp, #-0x30]!
100c48aa0:	stur	x29, [sp, #-0x8]
100c48aa4:	sub	x29, sp, #0x8
100c48aa8:	str	wzr, [x0, #0x18]
100c48aac:	adrp	x27, 46698 ; 0x10c2b2000
100c48ab0:	ldr	w1, [x27, #0x360]
100c48ab4:	cbz	w1, 0x100c48acc
100c48ab8:	ldp	x1, x2, [x0]
100c48abc:	ldr	x3, [x0, #0x10]
100c48ac0:	bl	0x100091df0
100c48ac4:	stp	x1, x2, [x25]
100c48ac8:	str	x3, [x25, #0x10]
100c48acc:	stp	xzr, xzr, [x0]
100c48ad0:	str	xzr, [x0, #0x10]
100c48ad4:	adrp	x27, 46628 ; 0x10c26c000
100c48ad8:	add	x27, x27, #0x480
100c48adc:	ldp	x1, x2, [x27]
100c48ae0:	cmp	x2, #0x4
100c48ae4:	b.ls	0x100c48b08
100c48ae8:	str	x1, [sp, #0x20]
100c48aec:	bl	0x100481360
100c48af0:	ldr	x1, [sp, #0x20]
100c48af4:	add	x1, x1, #0x5e0
100c48af8:	bl	0x100481380
100c48afc:	ldur	x29, [sp, #-0x8]
100c48b00:	ldr	x30, [sp], #0x30
100c48b04:	ret
100c48b08:	bl	0x1000920b0
100c48b0c:	nop
100c48b10:	str	x0, [sp, #0x8]
100c48b14:	mov	x3, x30
100c48b18:	bl	0x10008fe50
100c48b1c:	ldr	x0, [sp, #0x8]
100c48b20:	b	0x100c48a90
100c48b24:	udf	#0x0
100c48b28:	udf	#0x0
100c48b2c:	udf	#0x0

# ====== 0x100c48b30  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PlatformKeybindingOverrides).String ======
100c48b30:	ldr	x16, [x28, #0x10]
100c48b34:	cmp	sp, x16
100c48b38:	b.ls	0x100c48b64
100c48b3c:	str	x30, [sp, #-0x20]!
100c48b40:	stur	x29, [sp, #-0x8]
100c48b44:	sub	x29, sp, #0x8
100c48b48:	mov	x1, x0
100c48b4c:	adrp	x0, 33542 ; 0x108f4e000
100c48b50:	add	x0, x0, #0xa08
100c48b54:	bl	0x10043bc70
100c48b58:	ldur	x29, [sp, #-0x8]
100c48b5c:	ldr	x30, [sp], #0x20
100c48b60:	ret
100c48b64:	str	x0, [sp, #0x8]
100c48b68:	mov	x3, x30
100c48b6c:	bl	0x10008fe50
100c48b70:	ldr	x0, [sp, #0x8]
100c48b74:	b	0x100c48b30
100c48b78:	udf	#0x0
100c48b7c:	udf	#0x0

# ====== 0x100c48b80  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PlatformKeybindingOverrides).ProtoMessage ======
100c48b80:	ret
100c48b84:	udf	#0x0
100c48b88:	udf	#0x0
100c48b8c:	udf	#0x0

# ====== 0x100c48b90  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PlatformKeybindingOverrides).ProtoReflect ======
100c48b90:	ldr	x16, [x28, #0x10]
100c48b94:	cmp	sp, x16
100c48b98:	b.ls	0x100c48c20
100c48b9c:	str	x30, [sp, #-0x40]!
100c48ba0:	stur	x29, [sp, #-0x8]
100c48ba4:	sub	x29, sp, #0x8
100c48ba8:	adrp	x27, 46628 ; 0x10c26c000
100c48bac:	add	x27, x27, #0x480
100c48bb0:	ldp	x3, x4, [x27]
100c48bb4:	cmp	x4, #0x4
100c48bb8:	b.ls	0x100c48c18
100c48bbc:	add	x3, x3, #0x5e0
100c48bc0:	cbz	x0, 0x100c48bf8
100c48bc4:	str	x3, [sp, #0x30]
100c48bc8:	bl	0x100481360
100c48bcc:	str	x0, [sp, #0x28]
100c48bd0:	bl	0x100481370
100c48bd4:	cbnz	x0, 0x100c48be0
100c48bd8:	ldp	x0, x1, [sp, #0x28]
100c48bdc:	bl	0x100481380
100c48be0:	adrp	x0, 33657 ; 0x108fc1000
100c48be4:	add	x0, x0, #0xda8
100c48be8:	ldr	x1, [sp, #0x28]
100c48bec:	ldur	x29, [sp, #-0x8]
100c48bf0:	ldr	x30, [sp], #0x40
100c48bf4:	ret
100c48bf8:	mov	x0, x3
100c48bfc:	adrp	x1, 28956 ; 0x107d64000
100c48c00:	add	x1, x1, #0x788
100c48c04:	mov	x2, xzr
100c48c08:	bl	0x10047bb10
100c48c0c:	ldur	x29, [sp, #-0x8]
100c48c10:	ldr	x30, [sp], #0x40
100c48c14:	ret
100c48c18:	bl	0x1000920b0
100c48c1c:	nop
100c48c20:	str	x0, [sp, #0x8]
100c48c24:	mov	x3, x30
100c48c28:	bl	0x10008fe50
100c48c2c:	ldr	x0, [sp, #0x8]
100c48c30:	b	0x100c48b90
100c48c34:	udf	#0x0
100c48c38:	udf	#0x0
100c48c3c:	udf	#0x0

# ====== 0x100c48c40  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PlatformKeybindingOverrides).Descriptor ======
100c48c40:	ldr	x16, [x28, #0x10]
100c48c44:	cmp	sp, x16
100c48c48:	b.ls	0x100c48ca0
100c48c4c:	str	x30, [sp, #-0x50]!
100c48c50:	stur	x29, [sp, #-0x8]
100c48c54:	sub	x29, sp, #0x8
100c48c58:	bl	0x100c4b580
100c48c5c:	stp	x1, x0, [sp, #0x38]
100c48c60:	str	x2, [sp, #0x30]
100c48c64:	orr	x0, xzr, #0x8
100c48c68:	adrp	x1, 30730 ; 0x108452000
100c48c6c:	add	x1, x1, #0x500
100c48c70:	orr	x2, xzr, #0x1
100c48c74:	bl	0x100023230
100c48c78:	orr	x1, xzr, #0x4
100c48c7c:	str	x1, [x0]
100c48c80:	ldp	x2, x1, [sp, #0x30]
100c48c84:	mov	x3, x0
100c48c88:	orr	x4, xzr, #0x1
100c48c8c:	mov	x5, x4
100c48c90:	ldr	x0, [sp, #0x40]
100c48c94:	ldur	x29, [sp, #-0x8]
100c48c98:	ldr	x30, [sp], #0x50
100c48c9c:	ret
100c48ca0:	mov	x3, x30
100c48ca4:	bl	0x10008fe50
100c48ca8:	b	0x100c48c40
100c48cac:	udf	#0x0

# ====== 0x100c48cb0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PlatformKeybindingOverrides).GetCommands ======
100c48cb0:	cbz	x0, 0x100c48cbc
100c48cb4:	ldr	x0, [x0, #0x8]
100c48cb8:	ret
100c48cbc:	mov	x0, xzr
100c48cc0:	ret
100c48cc4:	udf	#0x0
100c48cc8:	udf	#0x0
100c48ccc:	udf	#0x0

# ====== 0x100c48cd0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingsConfig).Reset ======
100c48cd0:	ldr	x16, [x28, #0x10]
100c48cd4:	cmp	sp, x16
100c48cd8:	b.ls	0x100c48d58
100c48cdc:	str	x30, [sp, #-0x30]!
100c48ce0:	stur	x29, [sp, #-0x8]
100c48ce4:	sub	x29, sp, #0x8
100c48ce8:	adrp	x27, 46698 ; 0x10c2b2000
100c48cec:	ldr	w2, [x27, #0x360]
100c48cf0:	cbz	w2, 0x100c48d10
100c48cf4:	str	x0, [sp, #0x38]
100c48cf8:	ldrsb	x27, [x0]
100c48cfc:	mov	x1, x0
100c48d00:	adrp	x0, 32676 ; 0x108bec000
100c48d04:	add	x0, x0, #0xd30
100c48d08:	bl	0x100025110
100c48d0c:	ldr	x0, [sp, #0x38]
100c48d10:	stp	xzr, xzr, [x0]
100c48d14:	stp	xzr, xzr, [x0, #0x10]
100c48d18:	stp	xzr, xzr, [x0, #0x20]
100c48d1c:	adrp	x27, 46628 ; 0x10c26c000
100c48d20:	add	x27, x27, #0x480
100c48d24:	ldp	x1, x2, [x27]
100c48d28:	cmp	x2, #0x5
100c48d2c:	b.ls	0x100c48d50
100c48d30:	str	x1, [sp, #0x20]
100c48d34:	bl	0x100481360
100c48d38:	ldr	x1, [sp, #0x20]
100c48d3c:	add	x1, x1, #0x758
100c48d40:	bl	0x100481380
100c48d44:	ldur	x29, [sp, #-0x8]
100c48d48:	ldr	x30, [sp], #0x30
100c48d4c:	ret
100c48d50:	bl	0x1000920b0
100c48d54:	nop
100c48d58:	str	x0, [sp, #0x8]
100c48d5c:	mov	x3, x30
100c48d60:	bl	0x10008fe50
100c48d64:	ldr	x0, [sp, #0x8]
100c48d68:	b	0x100c48cd0
100c48d6c:	udf	#0x0

# ====== 0x100c48d70  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingsConfig).String ======
100c48d70:	ldr	x16, [x28, #0x10]
100c48d74:	cmp	sp, x16
100c48d78:	b.ls	0x100c48da4
100c48d7c:	str	x30, [sp, #-0x20]!
100c48d80:	stur	x29, [sp, #-0x8]
100c48d84:	sub	x29, sp, #0x8
100c48d88:	mov	x1, x0
100c48d8c:	adrp	x0, 33542 ; 0x108f4e000
100c48d90:	add	x0, x0, #0x9e8
100c48d94:	bl	0x10043bc70
100c48d98:	ldur	x29, [sp, #-0x8]
100c48d9c:	ldr	x30, [sp], #0x20
100c48da0:	ret
100c48da4:	str	x0, [sp, #0x8]
100c48da8:	mov	x3, x30
100c48dac:	bl	0x10008fe50
100c48db0:	ldr	x0, [sp, #0x8]
100c48db4:	b	0x100c48d70
100c48db8:	udf	#0x0
100c48dbc:	udf	#0x0

# ====== 0x100c48dc0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingsConfig).ProtoMessage ======
100c48dc0:	ret
100c48dc4:	udf	#0x0
100c48dc8:	udf	#0x0
100c48dcc:	udf	#0x0

# ====== 0x100c48dd0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingsConfig).ProtoReflect ======
100c48dd0:	ldr	x16, [x28, #0x10]
100c48dd4:	cmp	sp, x16
100c48dd8:	b.ls	0x100c48e60
100c48ddc:	str	x30, [sp, #-0x40]!
100c48de0:	stur	x29, [sp, #-0x8]
100c48de4:	sub	x29, sp, #0x8
100c48de8:	adrp	x27, 46628 ; 0x10c26c000
100c48dec:	add	x27, x27, #0x480
100c48df0:	ldp	x3, x4, [x27]
100c48df4:	cmp	x4, #0x5
100c48df8:	b.ls	0x100c48e58
100c48dfc:	add	x3, x3, #0x758
100c48e00:	cbz	x0, 0x100c48e38
100c48e04:	str	x3, [sp, #0x30]
100c48e08:	bl	0x100481360
100c48e0c:	str	x0, [sp, #0x28]
100c48e10:	bl	0x100481370
100c48e14:	cbnz	x0, 0x100c48e20
100c48e18:	ldp	x0, x1, [sp, #0x28]
100c48e1c:	bl	0x100481380
100c48e20:	adrp	x0, 33657 ; 0x108fc1000
100c48e24:	add	x0, x0, #0xda8
100c48e28:	ldr	x1, [sp, #0x28]
100c48e2c:	ldur	x29, [sp, #-0x8]
100c48e30:	ldr	x30, [sp], #0x40
100c48e34:	ret
100c48e38:	mov	x0, x3
100c48e3c:	adrp	x1, 28956 ; 0x107d64000
100c48e40:	add	x1, x1, #0x68
100c48e44:	mov	x2, xzr
100c48e48:	bl	0x10047bb10
100c48e4c:	ldur	x29, [sp, #-0x8]
100c48e50:	ldr	x30, [sp], #0x40
100c48e54:	ret
100c48e58:	bl	0x1000920b0
100c48e5c:	nop
100c48e60:	str	x0, [sp, #0x8]
100c48e64:	mov	x3, x30
100c48e68:	bl	0x10008fe50
100c48e6c:	ldr	x0, [sp, #0x8]
100c48e70:	b	0x100c48dd0
100c48e74:	udf	#0x0
100c48e78:	udf	#0x0
100c48e7c:	udf	#0x0

# ====== 0x100c48e80  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingsConfig).Descriptor ======
100c48e80:	ldr	x16, [x28, #0x10]
100c48e84:	cmp	sp, x16
100c48e88:	b.ls	0x100c48ee0
100c48e8c:	str	x30, [sp, #-0x50]!
100c48e90:	stur	x29, [sp, #-0x8]
100c48e94:	sub	x29, sp, #0x8
100c48e98:	bl	0x100c4b580
100c48e9c:	stp	x1, x0, [sp, #0x38]
100c48ea0:	str	x2, [sp, #0x30]
100c48ea4:	orr	x0, xzr, #0x8
100c48ea8:	adrp	x1, 30730 ; 0x108452000
100c48eac:	add	x1, x1, #0x500
100c48eb0:	orr	x2, xzr, #0x1
100c48eb4:	bl	0x100023230
100c48eb8:	mov	x1, #0x5
100c48ebc:	str	x1, [x0]
100c48ec0:	ldp	x2, x1, [sp, #0x30]
100c48ec4:	mov	x3, x0
100c48ec8:	orr	x4, xzr, #0x1
100c48ecc:	mov	x5, x4
100c48ed0:	ldr	x0, [sp, #0x40]
100c48ed4:	ldur	x29, [sp, #-0x8]
100c48ed8:	ldr	x30, [sp], #0x50
100c48edc:	ret
100c48ee0:	mov	x3, x30
100c48ee4:	bl	0x10008fe50
100c48ee8:	b	0x100c48e80
100c48eec:	udf	#0x0

# ====== 0x100c48ef0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingsConfig).GetMac ======
100c48ef0:	cbz	x0, 0x100c48efc
100c48ef4:	ldr	x0, [x0, #0x8]
100c48ef8:	ret
100c48efc:	mov	x0, xzr
100c48f00:	ret
100c48f04:	udf	#0x0
100c48f08:	udf	#0x0
100c48f0c:	udf	#0x0

# ====== 0x100c48f10  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingsConfig).GetWindows ======
100c48f10:	cbz	x0, 0x100c48f1c
100c48f14:	ldr	x0, [x0, #0x10]
100c48f18:	ret
100c48f1c:	mov	x0, xzr
100c48f20:	ret
100c48f24:	udf	#0x0
100c48f28:	udf	#0x0
100c48f2c:	udf	#0x0

# ====== 0x100c48f30  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomKeybindingsConfig).GetLinux ======
100c48f30:	cbz	x0, 0x100c48f3c
100c48f34:	ldr	x0, [x0, #0x18]
100c48f38:	ret
100c48f3c:	mov	x0, xzr
100c48f40:	ret
100c48f44:	udf	#0x0
100c48f48:	udf	#0x0
100c48f4c:	udf	#0x0

# ====== 0x100c48f50  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SidebarWorkspaceInfo).Reset ======
100c48f50:	ldr	x16, [x28, #0x10]
100c48f54:	cmp	sp, x16
100c48f58:	b.ls	0x100c48fd8
100c48f5c:	str	x30, [sp, #-0x30]!
100c48f60:	stur	x29, [sp, #-0x8]
100c48f64:	sub	x29, sp, #0x8
100c48f68:	adrp	x27, 46698 ; 0x10c2b2000
100c48f6c:	ldr	w2, [x27, #0x360]
100c48f70:	cbz	w2, 0x100c48f90
100c48f74:	str	x0, [sp, #0x38]
100c48f78:	ldrsb	x27, [x0]
100c48f7c:	mov	x1, x0
100c48f80:	adrp	x0, 32425 ; 0x108af1000
100c48f84:	add	x0, x0, #0xfb0
100c48f88:	bl	0x100025110
100c48f8c:	ldr	x0, [sp, #0x38]
100c48f90:	stp	xzr, xzr, [x0]
100c48f94:	stp	xzr, xzr, [x0, #0x10]
100c48f98:	str	xzr, [x0, #0x20]
100c48f9c:	adrp	x27, 46628 ; 0x10c26c000
100c48fa0:	add	x27, x27, #0x480
100c48fa4:	ldp	x1, x2, [x27]
100c48fa8:	cmp	x2, #0x6
100c48fac:	b.ls	0x100c48fd0
100c48fb0:	str	x1, [sp, #0x20]
100c48fb4:	bl	0x100481360
100c48fb8:	ldr	x1, [sp, #0x20]
100c48fbc:	add	x1, x1, #0x8d0
100c48fc0:	bl	0x100481380
100c48fc4:	ldur	x29, [sp, #-0x8]
100c48fc8:	ldr	x30, [sp], #0x30
100c48fcc:	ret
100c48fd0:	bl	0x1000920b0
100c48fd4:	nop
100c48fd8:	str	x0, [sp, #0x8]
100c48fdc:	mov	x3, x30
100c48fe0:	bl	0x10008fe50
100c48fe4:	ldr	x0, [sp, #0x8]
100c48fe8:	b	0x100c48f50
100c48fec:	udf	#0x0

# ====== 0x100c48ff0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SidebarWorkspaceInfo).String ======
100c48ff0:	ldr	x16, [x28, #0x10]
100c48ff4:	cmp	sp, x16
100c48ff8:	b.ls	0x100c49024
100c48ffc:	str	x30, [sp, #-0x20]!
100c49000:	stur	x29, [sp, #-0x8]
100c49004:	sub	x29, sp, #0x8
100c49008:	mov	x1, x0
100c4900c:	adrp	x0, 33541 ; 0x108f4e000
100c49010:	add	x0, x0, #0x9c8
100c49014:	bl	0x10043bc70
100c49018:	ldur	x29, [sp, #-0x8]
100c4901c:	ldr	x30, [sp], #0x20
100c49020:	ret
100c49024:	str	x0, [sp, #0x8]
100c49028:	mov	x3, x30
100c4902c:	bl	0x10008fe50
100c49030:	ldr	x0, [sp, #0x8]
100c49034:	b	0x100c48ff0
100c49038:	udf	#0x0
100c4903c:	udf	#0x0

# ====== 0x100c49040  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SidebarWorkspaceInfo).ProtoMessage ======
100c49040:	ret
100c49044:	udf	#0x0
100c49048:	udf	#0x0
100c4904c:	udf	#0x0

# ====== 0x100c49050  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SidebarWorkspaceInfo).ProtoReflect ======
100c49050:	ldr	x16, [x28, #0x10]
100c49054:	cmp	sp, x16
100c49058:	b.ls	0x100c490e0
100c4905c:	str	x30, [sp, #-0x40]!
100c49060:	stur	x29, [sp, #-0x8]
100c49064:	sub	x29, sp, #0x8
100c49068:	adrp	x27, 46627 ; 0x10c26c000
100c4906c:	add	x27, x27, #0x480
100c49070:	ldp	x3, x4, [x27]
100c49074:	cmp	x4, #0x6
100c49078:	b.ls	0x100c490d8
100c4907c:	add	x3, x3, #0x8d0
100c49080:	cbz	x0, 0x100c490b8
100c49084:	str	x3, [sp, #0x30]
100c49088:	bl	0x100481360
100c4908c:	str	x0, [sp, #0x28]
100c49090:	bl	0x100481370
100c49094:	cbnz	x0, 0x100c490a0
100c49098:	ldp	x0, x1, [sp, #0x28]
100c4909c:	bl	0x100481380
100c490a0:	adrp	x0, 33656 ; 0x108fc1000
100c490a4:	add	x0, x0, #0xda8
100c490a8:	ldr	x1, [sp, #0x28]
100c490ac:	ldur	x29, [sp, #-0x8]
100c490b0:	ldr	x30, [sp], #0x40
100c490b4:	ret
100c490b8:	mov	x0, x3
100c490bc:	adrp	x1, 28955 ; 0x107d64000
100c490c0:	add	x1, x1, #0xc20
100c490c4:	mov	x2, xzr
100c490c8:	bl	0x10047bb10
100c490cc:	ldur	x29, [sp, #-0x8]
100c490d0:	ldr	x30, [sp], #0x40
100c490d4:	ret
100c490d8:	bl	0x1000920b0
100c490dc:	nop
100c490e0:	str	x0, [sp, #0x8]
100c490e4:	mov	x3, x30
100c490e8:	bl	0x10008fe50
100c490ec:	ldr	x0, [sp, #0x8]
100c490f0:	b	0x100c49050
100c490f4:	udf	#0x0
100c490f8:	udf	#0x0
100c490fc:	udf	#0x0

# ====== 0x100c49100  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SidebarWorkspaceInfo).Descriptor ======
100c49100:	ldr	x16, [x28, #0x10]
100c49104:	cmp	sp, x16
100c49108:	b.ls	0x100c49160
100c4910c:	str	x30, [sp, #-0x50]!
100c49110:	stur	x29, [sp, #-0x8]
100c49114:	sub	x29, sp, #0x8
100c49118:	bl	0x100c4b580
100c4911c:	stp	x1, x0, [sp, #0x38]
100c49120:	str	x2, [sp, #0x30]
100c49124:	orr	x0, xzr, #0x8
100c49128:	adrp	x1, 30729 ; 0x108452000
100c4912c:	add	x1, x1, #0x500
100c49130:	orr	x2, xzr, #0x1
100c49134:	bl	0x100023230
100c49138:	orr	x1, xzr, #0x6
100c4913c:	str	x1, [x0]
100c49140:	ldp	x2, x1, [sp, #0x30]
100c49144:	mov	x3, x0
100c49148:	orr	x4, xzr, #0x1
100c4914c:	mov	x5, x4
100c49150:	ldr	x0, [sp, #0x40]
100c49154:	ldur	x29, [sp, #-0x8]
100c49158:	ldr	x30, [sp], #0x50
100c4915c:	ret
100c49160:	mov	x3, x30
100c49164:	bl	0x10008fe50
100c49168:	b	0x100c49100
100c4916c:	udf	#0x0

# ====== 0x100c49170  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SidebarWorkspaceInfo).GetIsCollapsed ======
100c49170:	cbz	x0, 0x100c49184
100c49174:	ldr	x1, [x0, #0x8]
100c49178:	cbz	x1, 0x100c49184
100c4917c:	ldrb	w0, [x1]
100c49180:	ret
100c49184:	mov	x0, xzr
100c49188:	ret
100c4918c:	udf	#0x0

# ====== 0x100c49190  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SidebarWorkspaceInfo).GetIsHidden ======
100c49190:	cbz	x0, 0x100c491a4
100c49194:	ldr	x1, [x0, #0x10]
100c49198:	cbz	x1, 0x100c491a4
100c4919c:	ldrb	w0, [x1]
100c491a0:	ret
100c491a4:	mov	x0, xzr
100c491a8:	ret
100c491ac:	udf	#0x0

# ====== 0x100c491b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SidebarWorkspaceInfo).XXX_OneofWrappers ======
100c491b0:	adrp	x0, 46693 ; 0x10c2ae000
100c491b4:	add	x0, x0, #0x780
100c491b8:	mov	x1, xzr
100c491bc:	mov	x2, xzr
100c491c0:	ret
100c491c4:	udf	#0x0
100c491c8:	udf	#0x0
100c491cc:	udf	#0x0

# ====== 0x100c491d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomModelsConfig).Reset ======
100c491d0:	ldr	x16, [x28, #0x10]
100c491d4:	cmp	sp, x16
100c491d8:	b.ls	0x100c49250
100c491dc:	str	x30, [sp, #-0x30]!
100c491e0:	stur	x29, [sp, #-0x8]
100c491e4:	sub	x29, sp, #0x8
100c491e8:	str	wzr, [x0, #0x18]
100c491ec:	adrp	x27, 46697 ; 0x10c2b2000
100c491f0:	ldr	w1, [x27, #0x360]
100c491f4:	cbz	w1, 0x100c4920c
100c491f8:	ldp	x1, x2, [x0]
100c491fc:	ldr	x3, [x0, #0x10]
100c49200:	bl	0x100091df0
100c49204:	stp	x1, x2, [x25]
100c49208:	str	x3, [x25, #0x10]
100c4920c:	stp	xzr, xzr, [x0]
100c49210:	str	xzr, [x0, #0x10]
100c49214:	adrp	x27, 46627 ; 0x10c26c000
100c49218:	add	x27, x27, #0x480
100c4921c:	ldp	x1, x2, [x27]
100c49220:	cmp	x2, #0x7
100c49224:	b.ls	0x100c49248
100c49228:	str	x1, [sp, #0x20]
100c4922c:	bl	0x100481360
100c49230:	ldr	x1, [sp, #0x20]
100c49234:	add	x1, x1, #0xa48
100c49238:	bl	0x100481380
100c4923c:	ldur	x29, [sp, #-0x8]
100c49240:	ldr	x30, [sp], #0x30
100c49244:	ret
100c49248:	bl	0x1000920b0
100c4924c:	nop
100c49250:	str	x0, [sp, #0x8]
100c49254:	mov	x3, x30
100c49258:	bl	0x10008fe50
100c4925c:	ldr	x0, [sp, #0x8]
100c49260:	b	0x100c491d0
100c49264:	udf	#0x0
100c49268:	udf	#0x0
100c4926c:	udf	#0x0

# ====== 0x100c49270  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomModelsConfig).String ======
100c49270:	ldr	x16, [x28, #0x10]
100c49274:	cmp	sp, x16
100c49278:	b.ls	0x100c492a4
100c4927c:	str	x30, [sp, #-0x20]!
100c49280:	stur	x29, [sp, #-0x8]
100c49284:	sub	x29, sp, #0x8
100c49288:	mov	x1, x0
100c4928c:	adrp	x0, 33541 ; 0x108f4e000
100c49290:	add	x0, x0, #0x9a8
100c49294:	bl	0x10043bc70
100c49298:	ldur	x29, [sp, #-0x8]
100c4929c:	ldr	x30, [sp], #0x20
100c492a0:	ret
100c492a4:	str	x0, [sp, #0x8]
100c492a8:	mov	x3, x30
100c492ac:	bl	0x10008fe50
100c492b0:	ldr	x0, [sp, #0x8]
100c492b4:	b	0x100c49270
100c492b8:	udf	#0x0
100c492bc:	udf	#0x0

# ====== 0x100c492c0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomModelsConfig).ProtoMessage ======
100c492c0:	ret
100c492c4:	udf	#0x0
100c492c8:	udf	#0x0
100c492cc:	udf	#0x0

# ====== 0x100c492d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomModelsConfig).ProtoReflect ======
100c492d0:	ldr	x16, [x28, #0x10]
100c492d4:	cmp	sp, x16
100c492d8:	b.ls	0x100c49360
100c492dc:	str	x30, [sp, #-0x40]!
100c492e0:	stur	x29, [sp, #-0x8]
100c492e4:	sub	x29, sp, #0x8
100c492e8:	adrp	x27, 46627 ; 0x10c26c000
100c492ec:	add	x27, x27, #0x480
100c492f0:	ldp	x3, x4, [x27]
100c492f4:	cmp	x4, #0x7
100c492f8:	b.ls	0x100c49358
100c492fc:	add	x3, x3, #0xa48
100c49300:	cbz	x0, 0x100c49338
100c49304:	str	x3, [sp, #0x30]
100c49308:	bl	0x100481360
100c4930c:	str	x0, [sp, #0x28]
100c49310:	bl	0x100481370
100c49314:	cbnz	x0, 0x100c49320
100c49318:	ldp	x0, x1, [sp, #0x28]
100c4931c:	bl	0x100481380
100c49320:	adrp	x0, 33656 ; 0x108fc1000
100c49324:	add	x0, x0, #0xda8
100c49328:	ldr	x1, [sp, #0x28]
100c4932c:	ldur	x29, [sp, #-0x8]
100c49330:	ldr	x30, [sp], #0x40
100c49334:	ret
100c49338:	mov	x0, x3
100c4933c:	adrp	x1, 28955 ; 0x107d64000
100c49340:	add	x1, x1, #0x130
100c49344:	mov	x2, xzr
100c49348:	bl	0x10047bb10
100c4934c:	ldur	x29, [sp, #-0x8]
100c49350:	ldr	x30, [sp], #0x40
100c49354:	ret
100c49358:	bl	0x1000920b0
100c4935c:	nop
100c49360:	str	x0, [sp, #0x8]
100c49364:	mov	x3, x30
100c49368:	bl	0x10008fe50
100c4936c:	ldr	x0, [sp, #0x8]
100c49370:	b	0x100c492d0
100c49374:	udf	#0x0
100c49378:	udf	#0x0
100c4937c:	udf	#0x0

# ====== 0x100c49380  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomModelsConfig).Descriptor ======
100c49380:	ldr	x16, [x28, #0x10]
100c49384:	cmp	sp, x16
100c49388:	b.ls	0x100c493e0
100c4938c:	str	x30, [sp, #-0x50]!
100c49390:	stur	x29, [sp, #-0x8]
100c49394:	sub	x29, sp, #0x8
100c49398:	bl	0x100c4b580
100c4939c:	stp	x1, x0, [sp, #0x38]
100c493a0:	str	x2, [sp, #0x30]
100c493a4:	orr	x0, xzr, #0x8
100c493a8:	adrp	x1, 30729 ; 0x108452000
100c493ac:	add	x1, x1, #0x500
100c493b0:	orr	x2, xzr, #0x1
100c493b4:	bl	0x100023230
100c493b8:	orr	x1, xzr, #0x7
100c493bc:	str	x1, [x0]
100c493c0:	ldp	x2, x1, [sp, #0x30]
100c493c4:	mov	x3, x0
100c493c8:	orr	x4, xzr, #0x1
100c493cc:	mov	x5, x4
100c493d0:	ldr	x0, [sp, #0x40]
100c493d4:	ldur	x29, [sp, #-0x8]
100c493d8:	ldr	x30, [sp], #0x50
100c493dc:	ret
100c493e0:	mov	x3, x30
100c493e4:	bl	0x10008fe50
100c493e8:	b	0x100c49380
100c493ec:	udf	#0x0

# ====== 0x100c493f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomModelsConfig).GetCustomModels ======
100c493f0:	cbz	x0, 0x100c493fc
100c493f4:	ldr	x0, [x0, #0x8]
100c493f8:	ret
100c493fc:	mov	x0, xzr
100c49400:	ret
100c49404:	udf	#0x0
100c49408:	udf	#0x0
100c4940c:	udf	#0x0

# ====== 0x100c49410  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomThemeSeeds).Reset ======
100c49410:	ldr	x16, [x28, #0x10]
100c49414:	cmp	sp, x16
100c49418:	b.ls	0x100c4949c
100c4941c:	str	x30, [sp, #-0x30]!
100c49420:	stur	x29, [sp, #-0x8]
100c49424:	sub	x29, sp, #0x8
100c49428:	adrp	x27, 46697 ; 0x10c2b2000
100c4942c:	ldr	w2, [x27, #0x360]
100c49430:	cbz	w2, 0x100c49450
100c49434:	str	x0, [sp, #0x38]
100c49438:	ldrsb	x27, [x0]
100c4943c:	mov	x1, x0
100c49440:	adrp	x0, 32968 ; 0x108d11000
100c49444:	add	x0, x0, #0xd28
100c49448:	bl	0x100025110
100c4944c:	ldr	x0, [sp, #0x38]
100c49450:	stp	xzr, xzr, [x0]
100c49454:	stp	xzr, xzr, [x0, #0x10]
100c49458:	stp	xzr, xzr, [x0, #0x20]
100c4945c:	stp	xzr, xzr, [x0, #0x30]
100c49460:	adrp	x27, 46627 ; 0x10c26c000
100c49464:	add	x27, x27, #0x480
100c49468:	ldp	x1, x2, [x27]
100c4946c:	cmp	x2, #0x8
100c49470:	b.ls	0x100c49494
100c49474:	str	x1, [sp, #0x20]
100c49478:	bl	0x100481360
100c4947c:	ldr	x1, [sp, #0x20]
100c49480:	add	x1, x1, #0xbc0
100c49484:	bl	0x100481380
100c49488:	ldur	x29, [sp, #-0x8]
100c4948c:	ldr	x30, [sp], #0x30
100c49490:	ret
100c49494:	bl	0x1000920b0
100c49498:	nop
100c4949c:	str	x0, [sp, #0x8]
100c494a0:	mov	x3, x30
100c494a4:	bl	0x10008fe50
100c494a8:	ldr	x0, [sp, #0x8]
100c494ac:	b	0x100c49410

# ====== 0x100c494b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomThemeSeeds).String ======
100c494b0:	ldr	x16, [x28, #0x10]
100c494b4:	cmp	sp, x16
100c494b8:	b.ls	0x100c494e4
100c494bc:	str	x30, [sp, #-0x20]!
100c494c0:	stur	x29, [sp, #-0x8]
100c494c4:	sub	x29, sp, #0x8
100c494c8:	mov	x1, x0
100c494cc:	adrp	x0, 33541 ; 0x108f4e000
100c494d0:	add	x0, x0, #0xae8
100c494d4:	bl	0x10043bc70
100c494d8:	ldur	x29, [sp, #-0x8]
100c494dc:	ldr	x30, [sp], #0x20
100c494e0:	ret
100c494e4:	str	x0, [sp, #0x8]
100c494e8:	mov	x3, x30
100c494ec:	bl	0x10008fe50
100c494f0:	ldr	x0, [sp, #0x8]
100c494f4:	b	0x100c494b0
100c494f8:	udf	#0x0
100c494fc:	udf	#0x0

# ====== 0x100c49500  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomThemeSeeds).ProtoMessage ======
100c49500:	ret
100c49504:	udf	#0x0
100c49508:	udf	#0x0
100c4950c:	udf	#0x0

# ====== 0x100c49510  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomThemeSeeds).ProtoReflect ======
100c49510:	ldr	x16, [x28, #0x10]
100c49514:	cmp	sp, x16
100c49518:	b.ls	0x100c495a0
100c4951c:	str	x30, [sp, #-0x40]!
100c49520:	stur	x29, [sp, #-0x8]
100c49524:	sub	x29, sp, #0x8
100c49528:	adrp	x27, 46627 ; 0x10c26c000
100c4952c:	add	x27, x27, #0x480
100c49530:	ldp	x3, x4, [x27]
100c49534:	cmp	x4, #0x8
100c49538:	b.ls	0x100c49598
100c4953c:	add	x3, x3, #0xbc0
100c49540:	cbz	x0, 0x100c49578
100c49544:	str	x3, [sp, #0x30]
100c49548:	bl	0x100481360
100c4954c:	str	x0, [sp, #0x28]
100c49550:	bl	0x100481370
100c49554:	cbnz	x0, 0x100c49560
100c49558:	ldp	x0, x1, [sp, #0x28]
100c4955c:	bl	0x100481380
100c49560:	adrp	x0, 33656 ; 0x108fc1000
100c49564:	add	x0, x0, #0xda8
100c49568:	ldr	x1, [sp, #0x28]
100c4956c:	ldur	x29, [sp, #-0x8]
100c49570:	ldr	x30, [sp], #0x40
100c49574:	ret
100c49578:	mov	x0, x3
100c4957c:	adrp	x1, 28955 ; 0x107d64000
100c49580:	add	x1, x1, #0x1d8
100c49584:	mov	x2, xzr
100c49588:	bl	0x10047bb10
100c4958c:	ldur	x29, [sp, #-0x8]
100c49590:	ldr	x30, [sp], #0x40
100c49594:	ret
100c49598:	bl	0x1000920b0
100c4959c:	nop
100c495a0:	str	x0, [sp, #0x8]
100c495a4:	mov	x3, x30
100c495a8:	bl	0x10008fe50
100c495ac:	ldr	x0, [sp, #0x8]
100c495b0:	b	0x100c49510
100c495b4:	udf	#0x0
100c495b8:	udf	#0x0
100c495bc:	udf	#0x0

# ====== 0x100c495c0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomThemeSeeds).Descriptor ======
100c495c0:	ldr	x16, [x28, #0x10]
100c495c4:	cmp	sp, x16
100c495c8:	b.ls	0x100c49620
100c495cc:	str	x30, [sp, #-0x50]!
100c495d0:	stur	x29, [sp, #-0x8]
100c495d4:	sub	x29, sp, #0x8
100c495d8:	bl	0x100c4b580
100c495dc:	stp	x1, x0, [sp, #0x38]
100c495e0:	str	x2, [sp, #0x30]
100c495e4:	orr	x0, xzr, #0x8
100c495e8:	adrp	x1, 30729 ; 0x108452000
100c495ec:	add	x1, x1, #0x500
100c495f0:	orr	x2, xzr, #0x1
100c495f4:	bl	0x100023230
100c495f8:	orr	x1, xzr, #0x8
100c495fc:	str	x1, [x0]
100c49600:	ldp	x2, x1, [sp, #0x30]
100c49604:	mov	x3, x0
100c49608:	orr	x4, xzr, #0x1
100c4960c:	mov	x5, x4
100c49610:	ldr	x0, [sp, #0x40]
100c49614:	ldur	x29, [sp, #-0x8]
100c49618:	ldr	x30, [sp], #0x50
100c4961c:	ret
100c49620:	mov	x3, x30
100c49624:	bl	0x10008fe50
100c49628:	b	0x100c495c0
100c4962c:	udf	#0x0

# ====== 0x100c49630  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomThemeSeeds).GetBackground ======
100c49630:	cbz	x0, 0x100c49644
100c49634:	ldr	x2, [x0, #0x8]
100c49638:	cbz	x2, 0x100c49644
100c4963c:	ldp	x0, x1, [x2]
100c49640:	ret
100c49644:	mov	x0, xzr
100c49648:	mov	x1, xzr
100c4964c:	ret

# ====== 0x100c49650  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomThemeSeeds).GetPrimary ======
100c49650:	cbz	x0, 0x100c49664
100c49654:	ldr	x2, [x0, #0x10]
100c49658:	cbz	x2, 0x100c49664
100c4965c:	ldp	x0, x1, [x2]
100c49660:	ret
100c49664:	mov	x0, xzr
100c49668:	mov	x1, xzr
100c4966c:	ret

# ====== 0x100c49670  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomThemeSeeds).GetForegroundOverride ======
100c49670:	cbz	x0, 0x100c49684
100c49674:	ldr	x2, [x0, #0x18]
100c49678:	cbz	x2, 0x100c49684
100c4967c:	ldp	x0, x1, [x2]
100c49680:	ret
100c49684:	mov	x0, xzr
100c49688:	mov	x1, xzr
100c4968c:	ret

# ====== 0x100c49690  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomThemeSeeds).GetPrimaryForegroundOverride ======
100c49690:	cbz	x0, 0x100c496a4
100c49694:	ldr	x2, [x0, #0x20]
100c49698:	cbz	x2, 0x100c496a4
100c4969c:	ldp	x0, x1, [x2]
100c496a0:	ret
100c496a4:	mov	x0, xzr
100c496a8:	mov	x1, xzr
100c496ac:	ret

# ====== 0x100c496b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomThemeSeeds).GetCodeForegroundOverride ======
100c496b0:	cbz	x0, 0x100c496c4
100c496b4:	ldr	x2, [x0, #0x28]
100c496b8:	cbz	x2, 0x100c496c4
100c496bc:	ldp	x0, x1, [x2]
100c496c0:	ret
100c496c4:	mov	x0, xzr
100c496c8:	mov	x1, xzr
100c496cc:	ret

# ====== 0x100c496d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CustomThemeSeeds).XXX_OneofWrappers ======
100c496d0:	adrp	x0, 46693 ; 0x10c2ae000
100c496d4:	add	x0, x0, #0x780
100c496d8:	mov	x1, xzr
100c496dc:	mov	x2, xzr
100c496e0:	ret
100c496e4:	udf	#0x0
100c496e8:	udf	#0x0
100c496ec:	udf	#0x0

# ====== 0x100c496f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CogWorkspaceConfig).Reset ======
100c496f0:	ldr	x16, [x28, #0x10]
100c496f4:	cmp	sp, x16
100c496f8:	b.ls	0x100c49778
100c496fc:	str	x30, [sp, #-0x30]!
100c49700:	stur	x29, [sp, #-0x8]
100c49704:	sub	x29, sp, #0x8
100c49708:	adrp	x27, 46697 ; 0x10c2b2000
100c4970c:	ldr	w2, [x27, #0x360]
100c49710:	cbz	w2, 0x100c49730
100c49714:	str	x0, [sp, #0x38]
100c49718:	ldrsb	x27, [x0]
100c4971c:	mov	x1, x0
100c49720:	adrp	x0, 32424 ; 0x108af1000
100c49724:	add	x0, x0, #0xe00
100c49728:	bl	0x100025110
100c4972c:	ldr	x0, [sp, #0x38]
100c49730:	stp	xzr, xzr, [x0]
100c49734:	stp	xzr, xzr, [x0, #0x10]
100c49738:	str	xzr, [x0, #0x20]
100c4973c:	adrp	x27, 46627 ; 0x10c26c000
100c49740:	add	x27, x27, #0x480
100c49744:	ldp	x1, x2, [x27]
100c49748:	cmp	x2, #0x9
100c4974c:	b.ls	0x100c49770
100c49750:	str	x1, [sp, #0x20]
100c49754:	bl	0x100481360
100c49758:	ldr	x1, [sp, #0x20]
100c4975c:	add	x1, x1, #0xd38
100c49760:	bl	0x100481380
100c49764:	ldur	x29, [sp, #-0x8]
100c49768:	ldr	x30, [sp], #0x30
100c4976c:	ret
100c49770:	bl	0x1000920b0
100c49774:	nop
100c49778:	str	x0, [sp, #0x8]
100c4977c:	mov	x3, x30
100c49780:	bl	0x10008fe50
100c49784:	ldr	x0, [sp, #0x8]
100c49788:	b	0x100c496f0
100c4978c:	udf	#0x0

# ====== 0x100c49790  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CogWorkspaceConfig).String ======
100c49790:	ldr	x16, [x28, #0x10]
100c49794:	cmp	sp, x16
100c49798:	b.ls	0x100c497c4
100c4979c:	str	x30, [sp, #-0x20]!
100c497a0:	stur	x29, [sp, #-0x8]
100c497a4:	sub	x29, sp, #0x8
100c497a8:	mov	x1, x0
100c497ac:	adrp	x0, 33541 ; 0x108f4e000
100c497b0:	add	x0, x0, #0xac8
100c497b4:	bl	0x10043bc70
100c497b8:	ldur	x29, [sp, #-0x8]
100c497bc:	ldr	x30, [sp], #0x20
100c497c0:	ret
100c497c4:	str	x0, [sp, #0x8]
100c497c8:	mov	x3, x30
100c497cc:	bl	0x10008fe50
100c497d0:	ldr	x0, [sp, #0x8]
100c497d4:	b	0x100c49790
100c497d8:	udf	#0x0
100c497dc:	udf	#0x0

# ====== 0x100c497e0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CogWorkspaceConfig).ProtoMessage ======
100c497e0:	ret
100c497e4:	udf	#0x0
100c497e8:	udf	#0x0
100c497ec:	udf	#0x0

# ====== 0x100c497f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CogWorkspaceConfig).ProtoReflect ======
100c497f0:	ldr	x16, [x28, #0x10]
100c497f4:	cmp	sp, x16
100c497f8:	b.ls	0x100c49880
100c497fc:	str	x30, [sp, #-0x40]!
100c49800:	stur	x29, [sp, #-0x8]
100c49804:	sub	x29, sp, #0x8
100c49808:	adrp	x27, 46627 ; 0x10c26c000
100c4980c:	add	x27, x27, #0x480
100c49810:	ldp	x3, x4, [x27]
100c49814:	cmp	x4, #0x9
100c49818:	b.ls	0x100c49878
100c4981c:	add	x3, x3, #0xd38
100c49820:	cbz	x0, 0x100c49858
100c49824:	str	x3, [sp, #0x30]
100c49828:	bl	0x100481360
100c4982c:	str	x0, [sp, #0x28]
100c49830:	bl	0x100481370
100c49834:	cbnz	x0, 0x100c49840
100c49838:	ldp	x0, x1, [sp, #0x28]
100c4983c:	bl	0x100481380
100c49840:	adrp	x0, 33656 ; 0x108fc1000
100c49844:	add	x0, x0, #0xda8
100c49848:	ldr	x1, [sp, #0x28]
100c4984c:	ldur	x29, [sp, #-0x8]
100c49850:	ldr	x30, [sp], #0x40
100c49854:	ret
100c49858:	mov	x0, x3
100c4985c:	adrp	x1, 28954 ; 0x107d63000
100c49860:	add	x1, x1, #0xd48
100c49864:	mov	x2, xzr
100c49868:	bl	0x10047bb10
100c4986c:	ldur	x29, [sp, #-0x8]
100c49870:	ldr	x30, [sp], #0x40
100c49874:	ret
100c49878:	bl	0x1000920b0
100c4987c:	nop
100c49880:	str	x0, [sp, #0x8]
100c49884:	mov	x3, x30
100c49888:	bl	0x10008fe50
100c4988c:	ldr	x0, [sp, #0x8]
100c49890:	b	0x100c497f0
100c49894:	udf	#0x0
100c49898:	udf	#0x0
100c4989c:	udf	#0x0

# ====== 0x100c498a0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CogWorkspaceConfig).Descriptor ======
100c498a0:	ldr	x16, [x28, #0x10]
100c498a4:	cmp	sp, x16
100c498a8:	b.ls	0x100c49900
100c498ac:	str	x30, [sp, #-0x50]!
100c498b0:	stur	x29, [sp, #-0x8]
100c498b4:	sub	x29, sp, #0x8
100c498b8:	bl	0x100c4b580
100c498bc:	stp	x1, x0, [sp, #0x38]
100c498c0:	str	x2, [sp, #0x30]
100c498c4:	orr	x0, xzr, #0x8
100c498c8:	adrp	x1, 30729 ; 0x108452000
100c498cc:	add	x1, x1, #0x500
100c498d0:	orr	x2, xzr, #0x1
100c498d4:	bl	0x100023230
100c498d8:	mov	x1, #0x9
100c498dc:	str	x1, [x0]
100c498e0:	ldp	x2, x1, [sp, #0x30]
100c498e4:	mov	x3, x0
100c498e8:	orr	x4, xzr, #0x1
100c498ec:	mov	x5, x4
100c498f0:	ldr	x0, [sp, #0x40]
100c498f4:	ldur	x29, [sp, #-0x8]
100c498f8:	ldr	x30, [sp], #0x50
100c498fc:	ret
100c49900:	mov	x3, x30
100c49904:	bl	0x10008fe50
100c49908:	b	0x100c498a0
100c4990c:	udf	#0x0

# ====== 0x100c49910  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CogWorkspaceConfig).GetRepoName ======
100c49910:	cbz	x0, 0x100c49924
100c49914:	ldr	x2, [x0, #0x8]
100c49918:	cbz	x2, 0x100c49924
100c4991c:	ldp	x0, x1, [x2]
100c49920:	ret
100c49924:	mov	x0, xzr
100c49928:	mov	x1, xzr
100c4992c:	ret

# ====== 0x100c49930  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CogWorkspaceConfig).GetBranchName ======
100c49930:	cbz	x0, 0x100c49944
100c49934:	ldr	x2, [x0, #0x10]
100c49938:	cbz	x2, 0x100c49944
100c4993c:	ldp	x0, x1, [x2]
100c49940:	ret
100c49944:	mov	x0, xzr
100c49948:	mov	x1, xzr
100c4994c:	ret

# ====== 0x100c49950  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*CogWorkspaceConfig).XXX_OneofWrappers ======
100c49950:	adrp	x0, 46693 ; 0x10c2ae000
100c49954:	add	x0, x0, #0x780
100c49958:	mov	x1, xzr
100c4995c:	mov	x2, xzr
100c49960:	ret
100c49964:	udf	#0x0
100c49968:	udf	#0x0
100c4996c:	udf	#0x0

# ====== 0x100c49970  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificConfig).Reset ======
100c49970:	ldr	x16, [x28, #0x10]
100c49974:	cmp	sp, x16
100c49978:	b.ls	0x100c499f8
100c4997c:	str	x30, [sp, #-0x30]!
100c49980:	stur	x29, [sp, #-0x8]
100c49984:	sub	x29, sp, #0x8
100c49988:	adrp	x27, 46697 ; 0x10c2b2000
100c4998c:	ldr	w2, [x27, #0x360]
100c49990:	cbz	w2, 0x100c499b0
100c49994:	str	x0, [sp, #0x38]
100c49998:	ldrsb	x27, [x0]
100c4999c:	mov	x1, x0
100c499a0:	adrp	x0, 32675 ; 0x108bec000
100c499a4:	add	x0, x0, #0xe20
100c499a8:	bl	0x100025110
100c499ac:	ldr	x0, [sp, #0x38]
100c499b0:	stp	xzr, xzr, [x0]
100c499b4:	stp	xzr, xzr, [x0, #0x10]
100c499b8:	stp	xzr, xzr, [x0, #0x20]
100c499bc:	adrp	x27, 46627 ; 0x10c26c000
100c499c0:	add	x27, x27, #0x480
100c499c4:	ldp	x1, x2, [x27]
100c499c8:	cmp	x2, #0xa
100c499cc:	b.ls	0x100c499f0
100c499d0:	str	x1, [sp, #0x20]
100c499d4:	bl	0x100481360
100c499d8:	ldr	x1, [sp, #0x20]
100c499dc:	add	x1, x1, #0xeb0
100c499e0:	bl	0x100481380
100c499e4:	ldur	x29, [sp, #-0x8]
100c499e8:	ldr	x30, [sp], #0x30
100c499ec:	ret
100c499f0:	bl	0x1000920b0
100c499f4:	nop
100c499f8:	str	x0, [sp, #0x8]
100c499fc:	mov	x3, x30
100c49a00:	bl	0x10008fe50
100c49a04:	ldr	x0, [sp, #0x8]
100c49a08:	b	0x100c49970
100c49a0c:	udf	#0x0

# ====== 0x100c49a10  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificConfig).String ======
100c49a10:	ldr	x16, [x28, #0x10]
100c49a14:	cmp	sp, x16
100c49a18:	b.ls	0x100c49a44
100c49a1c:	str	x30, [sp, #-0x20]!
100c49a20:	stur	x29, [sp, #-0x8]
100c49a24:	sub	x29, sp, #0x8
100c49a28:	mov	x1, x0
100c49a2c:	adrp	x0, 33541 ; 0x108f4e000
100c49a30:	add	x0, x0, #0xaa8
100c49a34:	bl	0x10043bc70
100c49a38:	ldur	x29, [sp, #-0x8]
100c49a3c:	ldr	x30, [sp], #0x20
100c49a40:	ret
100c49a44:	str	x0, [sp, #0x8]
100c49a48:	mov	x3, x30
100c49a4c:	bl	0x10008fe50
100c49a50:	ldr	x0, [sp, #0x8]
100c49a54:	b	0x100c49a10
100c49a58:	udf	#0x0
100c49a5c:	udf	#0x0

# ====== 0x100c49a60  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificConfig).ProtoMessage ======
100c49a60:	ret
100c49a64:	udf	#0x0
100c49a68:	udf	#0x0
100c49a6c:	udf	#0x0

# ====== 0x100c49a70  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificConfig).ProtoReflect ======
100c49a70:	ldr	x16, [x28, #0x10]
100c49a74:	cmp	sp, x16
100c49a78:	b.ls	0x100c49b00
100c49a7c:	str	x30, [sp, #-0x40]!
100c49a80:	stur	x29, [sp, #-0x8]
100c49a84:	sub	x29, sp, #0x8
100c49a88:	adrp	x27, 46627 ; 0x10c26c000
100c49a8c:	add	x27, x27, #0x480
100c49a90:	ldp	x3, x4, [x27]
100c49a94:	cmp	x4, #0xa
100c49a98:	b.ls	0x100c49af8
100c49a9c:	add	x3, x3, #0xeb0
100c49aa0:	cbz	x0, 0x100c49ad8
100c49aa4:	str	x3, [sp, #0x30]
100c49aa8:	bl	0x100481360
100c49aac:	str	x0, [sp, #0x28]
100c49ab0:	bl	0x100481370
100c49ab4:	cbnz	x0, 0x100c49ac0
100c49ab8:	ldp	x0, x1, [sp, #0x28]
100c49abc:	bl	0x100481380
100c49ac0:	adrp	x0, 33656 ; 0x108fc1000
100c49ac4:	add	x0, x0, #0xda8
100c49ac8:	ldr	x1, [sp, #0x28]
100c49acc:	ldur	x29, [sp, #-0x8]
100c49ad0:	ldr	x30, [sp], #0x40
100c49ad4:	ret
100c49ad8:	mov	x0, x3
100c49adc:	adrp	x1, 28955 ; 0x107d64000
100c49ae0:	add	x1, x1, #0x2d0
100c49ae4:	mov	x2, xzr
100c49ae8:	bl	0x10047bb10
100c49aec:	ldur	x29, [sp, #-0x8]
100c49af0:	ldr	x30, [sp], #0x40
100c49af4:	ret
100c49af8:	bl	0x1000920b0
100c49afc:	nop
100c49b00:	str	x0, [sp, #0x8]
100c49b04:	mov	x3, x30
100c49b08:	bl	0x10008fe50
100c49b0c:	ldr	x0, [sp, #0x8]
100c49b10:	b	0x100c49a70
100c49b14:	udf	#0x0
100c49b18:	udf	#0x0
100c49b1c:	udf	#0x0

# ====== 0x100c49b20  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificConfig).Descriptor ======
100c49b20:	ldr	x16, [x28, #0x10]
100c49b24:	cmp	sp, x16
100c49b28:	b.ls	0x100c49b80
100c49b2c:	str	x30, [sp, #-0x50]!
100c49b30:	stur	x29, [sp, #-0x8]
100c49b34:	sub	x29, sp, #0x8
100c49b38:	bl	0x100c4b580
100c49b3c:	stp	x1, x0, [sp, #0x38]
100c49b40:	str	x2, [sp, #0x30]
100c49b44:	orr	x0, xzr, #0x8
100c49b48:	adrp	x1, 30729 ; 0x108452000
100c49b4c:	add	x1, x1, #0x500
100c49b50:	orr	x2, xzr, #0x1
100c49b54:	bl	0x100023230
100c49b58:	mov	x1, #0xa
100c49b5c:	str	x1, [x0]
100c49b60:	ldp	x2, x1, [sp, #0x30]
100c49b64:	mov	x3, x0
100c49b68:	orr	x4, xzr, #0x1
100c49b6c:	mov	x5, x4
100c49b70:	ldr	x0, [sp, #0x40]
100c49b74:	ldur	x29, [sp, #-0x8]
100c49b78:	ldr	x30, [sp], #0x50
100c49b7c:	ret
100c49b80:	mov	x3, x30
100c49b84:	bl	0x10008fe50
100c49b88:	b	0x100c49b20
100c49b8c:	udf	#0x0

# ====== 0x100c49b90  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificConfig).GetMagicWorkspaceVcs ======
100c49b90:	cbz	x0, 0x100c49ba4
100c49b94:	ldr	x1, [x0, #0x8]
100c49b98:	cbz	x1, 0x100c49ba4
100c49b9c:	ldrsw	x0, [x1]
100c49ba0:	ret
100c49ba4:	mov	x0, xzr
100c49ba8:	ret
100c49bac:	udf	#0x0

# ====== 0x100c49bb0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificConfig).GetMagicWorkspaceCogConfig ======
100c49bb0:	cbz	x0, 0x100c49bbc
100c49bb4:	ldr	x0, [x0, #0x10]
100c49bb8:	ret
100c49bbc:	mov	x0, xzr
100c49bc0:	ret
100c49bc4:	udf	#0x0
100c49bc8:	udf	#0x0
100c49bcc:	udf	#0x0

# ====== 0x100c49bd0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificConfig).GetSyncJjWorkspaceToHead ======
100c49bd0:	cbz	x0, 0x100c49be4
100c49bd4:	ldr	x1, [x0, #0x18]
100c49bd8:	cbz	x1, 0x100c49be4
100c49bdc:	ldrb	w0, [x1]
100c49be0:	ret
100c49be4:	mov	x0, xzr
100c49be8:	ret
100c49bec:	udf	#0x0

# ====== 0x100c49bf0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificConfig).XXX_OneofWrappers ======
100c49bf0:	adrp	x0, 46693 ; 0x10c2ae000
100c49bf4:	add	x0, x0, #0x780
100c49bf8:	mov	x1, xzr
100c49bfc:	mov	x2, xzr
100c49c00:	ret
100c49c04:	udf	#0x0
100c49c08:	udf	#0x0
100c49c0c:	udf	#0x0

# ====== 0x100c49c10  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificSettings).Reset ======
100c49c10:	ldr	x16, [x28, #0x10]
100c49c14:	cmp	sp, x16
100c49c18:	b.ls	0x100c49c9c
100c49c1c:	str	x30, [sp, #-0x30]!
100c49c20:	stur	x29, [sp, #-0x8]
100c49c24:	sub	x29, sp, #0x8
100c49c28:	adrp	x27, 46697 ; 0x10c2b2000
100c49c2c:	ldr	w2, [x27, #0x360]
100c49c30:	cbz	w2, 0x100c49c50
100c49c34:	str	x0, [sp, #0x38]
100c49c38:	ldrsb	x27, [x0]
100c49c3c:	mov	x1, x0
100c49c40:	adrp	x0, 32424 ; 0x108af1000
100c49c44:	add	x0, x0, #0xed8
100c49c48:	bl	0x100025110
100c49c4c:	ldr	x0, [sp, #0x38]
100c49c50:	stp	xzr, xzr, [x0]
100c49c54:	stp	xzr, xzr, [x0, #0x10]
100c49c58:	str	xzr, [x0, #0x20]
100c49c5c:	adrp	x27, 46627 ; 0x10c26c000
100c49c60:	add	x27, x27, #0x480
100c49c64:	ldp	x1, x2, [x27]
100c49c68:	cmp	x2, #0xb
100c49c6c:	b.ls	0x100c49c94
100c49c70:	str	x1, [sp, #0x20]
100c49c74:	bl	0x100481360
100c49c78:	ldr	x1, [sp, #0x20]
100c49c7c:	mov	x2, #0x1028
100c49c80:	add	x1, x1, x2
100c49c84:	bl	0x100481380
100c49c88:	ldur	x29, [sp, #-0x8]
100c49c8c:	ldr	x30, [sp], #0x30
100c49c90:	ret
100c49c94:	bl	0x1000920b0
100c49c98:	nop
100c49c9c:	str	x0, [sp, #0x8]
100c49ca0:	mov	x3, x30
100c49ca4:	bl	0x10008fe50
100c49ca8:	ldr	x0, [sp, #0x8]
100c49cac:	b	0x100c49c10

# ====== 0x100c49cb0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificSettings).String ======
100c49cb0:	ldr	x16, [x28, #0x10]
100c49cb4:	cmp	sp, x16
100c49cb8:	b.ls	0x100c49ce4
100c49cbc:	str	x30, [sp, #-0x20]!
100c49cc0:	stur	x29, [sp, #-0x8]
100c49cc4:	sub	x29, sp, #0x8
100c49cc8:	mov	x1, x0
100c49ccc:	adrp	x0, 33541 ; 0x108f4e000
100c49cd0:	add	x0, x0, #0x988
100c49cd4:	bl	0x10043bc70
100c49cd8:	ldur	x29, [sp, #-0x8]
100c49cdc:	ldr	x30, [sp], #0x20
100c49ce0:	ret
100c49ce4:	str	x0, [sp, #0x8]
100c49ce8:	mov	x3, x30
100c49cec:	bl	0x10008fe50
100c49cf0:	ldr	x0, [sp, #0x8]
100c49cf4:	b	0x100c49cb0
100c49cf8:	udf	#0x0
100c49cfc:	udf	#0x0

# ====== 0x100c49d00  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificSettings).ProtoMessage ======
100c49d00:	ret
100c49d04:	udf	#0x0
100c49d08:	udf	#0x0
100c49d0c:	udf	#0x0

# ====== 0x100c49d10  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificSettings).ProtoReflect ======
100c49d10:	ldr	x16, [x28, #0x10]
100c49d14:	cmp	sp, x16
100c49d18:	b.ls	0x100c49da4
100c49d1c:	str	x30, [sp, #-0x40]!
100c49d20:	stur	x29, [sp, #-0x8]
100c49d24:	sub	x29, sp, #0x8
100c49d28:	adrp	x27, 46627 ; 0x10c26c000
100c49d2c:	add	x27, x27, #0x480
100c49d30:	ldp	x3, x4, [x27]
100c49d34:	cmp	x4, #0xb
100c49d38:	b.ls	0x100c49d9c
100c49d3c:	mov	x4, #0x1028
100c49d40:	add	x3, x3, x4
100c49d44:	cbz	x0, 0x100c49d7c
100c49d48:	str	x3, [sp, #0x30]
100c49d4c:	bl	0x100481360
100c49d50:	str	x0, [sp, #0x28]
100c49d54:	bl	0x100481370
100c49d58:	cbnz	x0, 0x100c49d64
100c49d5c:	ldp	x0, x1, [sp, #0x28]
100c49d60:	bl	0x100481380
100c49d64:	adrp	x0, 33656 ; 0x108fc1000
100c49d68:	add	x0, x0, #0xda8
100c49d6c:	ldr	x1, [sp, #0x28]
100c49d70:	ldur	x29, [sp, #-0x8]
100c49d74:	ldr	x30, [sp], #0x40
100c49d78:	ret
100c49d7c:	mov	x0, x3
100c49d80:	adrp	x1, 28955 ; 0x107d64000
100c49d84:	add	x1, x1, #0x3a8
100c49d88:	mov	x2, xzr
100c49d8c:	bl	0x10047bb10
100c49d90:	ldur	x29, [sp, #-0x8]
100c49d94:	ldr	x30, [sp], #0x40
100c49d98:	ret
100c49d9c:	bl	0x1000920b0
100c49da0:	nop
100c49da4:	str	x0, [sp, #0x8]
100c49da8:	mov	x3, x30
100c49dac:	bl	0x10008fe50
100c49db0:	ldr	x0, [sp, #0x8]
100c49db4:	b	0x100c49d10
100c49db8:	udf	#0x0
100c49dbc:	udf	#0x0

# ====== 0x100c49dc0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificSettings).Descriptor ======
100c49dc0:	ldr	x16, [x28, #0x10]
100c49dc4:	cmp	sp, x16
100c49dc8:	b.ls	0x100c49e20
100c49dcc:	str	x30, [sp, #-0x50]!
100c49dd0:	stur	x29, [sp, #-0x8]
100c49dd4:	sub	x29, sp, #0x8
100c49dd8:	bl	0x100c4b580
100c49ddc:	stp	x1, x0, [sp, #0x38]
100c49de0:	str	x2, [sp, #0x30]
100c49de4:	orr	x0, xzr, #0x8
100c49de8:	adrp	x1, 30729 ; 0x108452000
100c49dec:	add	x1, x1, #0x500
100c49df0:	orr	x2, xzr, #0x1
100c49df4:	bl	0x100023230
100c49df8:	mov	x1, #0xb
100c49dfc:	str	x1, [x0]
100c49e00:	ldp	x2, x1, [sp, #0x30]
100c49e04:	mov	x3, x0
100c49e08:	orr	x4, xzr, #0x1
100c49e0c:	mov	x5, x4
100c49e10:	ldr	x0, [sp, #0x40]
100c49e14:	ldur	x29, [sp, #-0x8]
100c49e18:	ldr	x30, [sp], #0x50
100c49e1c:	ret
100c49e20:	mov	x3, x30
100c49e24:	bl	0x10008fe50
100c49e28:	b	0x100c49dc0
100c49e2c:	udf	#0x0

# ====== 0x100c49e30  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificSettings).GetGoogle3ProjectCreated ======
100c49e30:	cbz	x0, 0x100c49e3c
100c49e34:	ldrb	w0, [x0, #0x8]
100c49e38:	ret
100c49e3c:	mov	x0, xzr
100c49e40:	ret
100c49e44:	udf	#0x0
100c49e48:	udf	#0x0
100c49e4c:	udf	#0x0

# ====== 0x100c49e50  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificSettings).GetDefaultMagicWorkspaceVcs ======
100c49e50:	cbz	x0, 0x100c49e64
100c49e54:	ldr	x1, [x0, #0x10]
100c49e58:	cbz	x1, 0x100c49e64
100c49e5c:	ldrsw	x0, [x1]
100c49e60:	ret
100c49e64:	mov	x0, xzr
100c49e68:	ret
100c49e6c:	udf	#0x0

# ====== 0x100c49e70  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*GoogleSpecificSettings).XXX_OneofWrappers ======
100c49e70:	adrp	x0, 46693 ; 0x10c2ae000
100c49e74:	add	x0, x0, #0x780
100c49e78:	mov	x1, xzr
100c49e7c:	mov	x2, xzr
100c49e80:	ret
100c49e84:	udf	#0x0
100c49e88:	udf	#0x0
100c49e8c:	udf	#0x0

# ====== 0x100c49e90  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SeenNuxUids).Reset ======
100c49e90:	ldr	x16, [x28, #0x10]
100c49e94:	cmp	sp, x16
100c49e98:	b.ls	0x100c49f1c
100c49e9c:	str	x30, [sp, #-0x30]!
100c49ea0:	stur	x29, [sp, #-0x8]
100c49ea4:	sub	x29, sp, #0x8
100c49ea8:	adrp	x27, 46697 ; 0x10c2b2000
100c49eac:	ldr	w2, [x27, #0x360]
100c49eb0:	cbz	w2, 0x100c49ed0
100c49eb4:	str	x0, [sp, #0x38]
100c49eb8:	ldrsb	x27, [x0]
100c49ebc:	mov	x1, x0
100c49ec0:	adrp	x0, 32208 ; 0x108a19000
100c49ec4:	add	x0, x0, #0x458
100c49ec8:	bl	0x100025110
100c49ecc:	ldr	x0, [sp, #0x38]
100c49ed0:	stp	xzr, xzr, [x0]
100c49ed4:	stp	xzr, xzr, [x0, #0x10]
100c49ed8:	stp	xzr, xzr, [x0, #0x20]
100c49edc:	adrp	x27, 46627 ; 0x10c26c000
100c49ee0:	add	x27, x27, #0x480
100c49ee4:	ldp	x1, x2, [x27]
100c49ee8:	cmp	x2, #0xc
100c49eec:	b.ls	0x100c49f14
100c49ef0:	str	x1, [sp, #0x20]
100c49ef4:	bl	0x100481360
100c49ef8:	ldr	x1, [sp, #0x20]
100c49efc:	mov	x2, #0x11a0
100c49f00:	add	x1, x1, x2
100c49f04:	bl	0x100481380
100c49f08:	ldur	x29, [sp, #-0x8]
100c49f0c:	ldr	x30, [sp], #0x30
100c49f10:	ret
100c49f14:	bl	0x1000920b0
100c49f18:	nop
100c49f1c:	str	x0, [sp, #0x8]
100c49f20:	mov	x3, x30
100c49f24:	bl	0x10008fe50
100c49f28:	ldr	x0, [sp, #0x8]
100c49f2c:	b	0x100c49e90

# ====== 0x100c49f30  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SeenNuxUids).String ======
100c49f30:	ldr	x16, [x28, #0x10]
100c49f34:	cmp	sp, x16
100c49f38:	b.ls	0x100c49f64
100c49f3c:	str	x30, [sp, #-0x20]!
100c49f40:	stur	x29, [sp, #-0x8]
100c49f44:	sub	x29, sp, #0x8
100c49f48:	mov	x1, x0
100c49f4c:	adrp	x0, 33541 ; 0x108f4e000
100c49f50:	add	x0, x0, #0x968
100c49f54:	bl	0x10043bc70
100c49f58:	ldur	x29, [sp, #-0x8]
100c49f5c:	ldr	x30, [sp], #0x20
100c49f60:	ret
100c49f64:	str	x0, [sp, #0x8]
100c49f68:	mov	x3, x30
100c49f6c:	bl	0x10008fe50
100c49f70:	ldr	x0, [sp, #0x8]
100c49f74:	b	0x100c49f30
100c49f78:	udf	#0x0
100c49f7c:	udf	#0x0

# ====== 0x100c49f80  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SeenNuxUids).ProtoMessage ======
100c49f80:	ret
100c49f84:	udf	#0x0
100c49f88:	udf	#0x0
100c49f8c:	udf	#0x0

# ====== 0x100c49f90  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SeenNuxUids).ProtoReflect ======
100c49f90:	ldr	x16, [x28, #0x10]
100c49f94:	cmp	sp, x16
100c49f98:	b.ls	0x100c4a024
100c49f9c:	str	x30, [sp, #-0x40]!
100c49fa0:	stur	x29, [sp, #-0x8]
100c49fa4:	sub	x29, sp, #0x8
100c49fa8:	adrp	x27, 46627 ; 0x10c26c000
100c49fac:	add	x27, x27, #0x480
100c49fb0:	ldp	x3, x4, [x27]
100c49fb4:	cmp	x4, #0xc
100c49fb8:	b.ls	0x100c4a01c
100c49fbc:	mov	x4, #0x11a0
100c49fc0:	add	x3, x3, x4
100c49fc4:	cbz	x0, 0x100c49ffc
100c49fc8:	str	x3, [sp, #0x30]
100c49fcc:	bl	0x100481360
100c49fd0:	str	x0, [sp, #0x28]
100c49fd4:	bl	0x100481370
100c49fd8:	cbnz	x0, 0x100c49fe4
100c49fdc:	ldp	x0, x1, [sp, #0x28]
100c49fe0:	bl	0x100481380
100c49fe4:	adrp	x0, 33656 ; 0x108fc1000
100c49fe8:	add	x0, x0, #0xda8
100c49fec:	ldr	x1, [sp, #0x28]
100c49ff0:	ldur	x29, [sp, #-0x8]
100c49ff4:	ldr	x30, [sp], #0x40
100c49ff8:	ret
100c49ffc:	mov	x0, x3
100c4a000:	adrp	x1, 28954 ; 0x107d64000
100c4a004:	add	x1, x1, #0xb78
100c4a008:	mov	x2, xzr
100c4a00c:	bl	0x10047bb10
100c4a010:	ldur	x29, [sp, #-0x8]
100c4a014:	ldr	x30, [sp], #0x40
100c4a018:	ret
100c4a01c:	bl	0x1000920b0
100c4a020:	nop
100c4a024:	str	x0, [sp, #0x8]
100c4a028:	mov	x3, x30
100c4a02c:	bl	0x10008fe50
100c4a030:	ldr	x0, [sp, #0x8]
100c4a034:	b	0x100c49f90
100c4a038:	udf	#0x0
100c4a03c:	udf	#0x0

# ====== 0x100c4a040  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SeenNuxUids).Descriptor ======
100c4a040:	ldr	x16, [x28, #0x10]
100c4a044:	cmp	sp, x16
100c4a048:	b.ls	0x100c4a0a0
100c4a04c:	str	x30, [sp, #-0x50]!
100c4a050:	stur	x29, [sp, #-0x8]
100c4a054:	sub	x29, sp, #0x8
100c4a058:	bl	0x100c4b580
100c4a05c:	stp	x1, x0, [sp, #0x38]
100c4a060:	str	x2, [sp, #0x30]
100c4a064:	orr	x0, xzr, #0x8
100c4a068:	adrp	x1, 30728 ; 0x108452000
100c4a06c:	add	x1, x1, #0x500
100c4a070:	orr	x2, xzr, #0x1
100c4a074:	bl	0x100023230
100c4a078:	orr	x1, xzr, #0xc
100c4a07c:	str	x1, [x0]
100c4a080:	ldp	x2, x1, [sp, #0x30]
100c4a084:	mov	x3, x0
100c4a088:	orr	x4, xzr, #0x1
100c4a08c:	mov	x5, x4
100c4a090:	ldr	x0, [sp, #0x40]
100c4a094:	ldur	x29, [sp, #-0x8]
100c4a098:	ldr	x30, [sp], #0x50
100c4a09c:	ret
100c4a0a0:	mov	x3, x30
100c4a0a4:	bl	0x10008fe50
100c4a0a8:	b	0x100c4a040
100c4a0ac:	udf	#0x0

# ====== 0x100c4a0b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*SeenNuxUids).GetUids ======
100c4a0b0:	cbz	x0, 0x100c4a0c4
100c4a0b4:	ldp	x3, x1, [x0, #0x8]
100c4a0b8:	ldr	x2, [x0, #0x18]
100c4a0bc:	mov	x0, x3
100c4a0c0:	ret
100c4a0c4:	mov	x0, xzr
100c4a0c8:	mov	x1, xzr
100c4a0cc:	mov	x2, xzr
100c4a0d0:	ret
100c4a0d4:	udf	#0x0
100c4a0d8:	udf	#0x0
100c4a0dc:	udf	#0x0

# ====== 0x100c4a0e0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).Reset ======
100c4a0e0:	ldr	x16, [x28, #0x10]
100c4a0e4:	cmp	sp, x16
100c4a0e8:	b.ls	0x100c4a188
100c4a0ec:	str	x30, [sp, #-0x30]!
100c4a0f0:	stur	x29, [sp, #-0x8]
100c4a0f4:	sub	x29, sp, #0x8
100c4a0f8:	adrp	x27, 46696 ; 0x10c2b2000
100c4a0fc:	ldr	w2, [x27, #0x360]
100c4a100:	cbz	w2, 0x100c4a120
100c4a104:	str	x0, [sp, #0x38]
100c4a108:	ldrsb	x27, [x0]
100c4a10c:	mov	x1, x0
100c4a110:	adrp	x0, 33375 ; 0x108ea9000
100c4a114:	add	x0, x0, #0xbb0
100c4a118:	bl	0x100025110
100c4a11c:	ldr	x0, [sp, #0x38]
100c4a120:	stp	xzr, xzr, [x0]
100c4a124:	stp	xzr, xzr, [x0, #0x10]
100c4a128:	stp	xzr, xzr, [x0, #0x20]
100c4a12c:	stp	xzr, xzr, [x0, #0x30]
100c4a130:	stp	xzr, xzr, [x0, #0x40]
100c4a134:	stp	xzr, xzr, [x0, #0x50]
100c4a138:	stp	xzr, xzr, [x0, #0x60]
100c4a13c:	stp	xzr, xzr, [x0, #0x70]
100c4a140:	stp	xzr, xzr, [x0, #0x80]
100c4a144:	stp	xzr, xzr, [x0, #0x90]
100c4a148:	adrp	x27, 46626 ; 0x10c26c000
100c4a14c:	add	x27, x27, #0x480
100c4a150:	ldp	x1, x2, [x27]
100c4a154:	cmp	x2, #0xd
100c4a158:	b.ls	0x100c4a180
100c4a15c:	str	x1, [sp, #0x20]
100c4a160:	bl	0x100481360
100c4a164:	ldr	x1, [sp, #0x20]
100c4a168:	mov	x2, #0x1318
100c4a16c:	add	x1, x1, x2
100c4a170:	bl	0x100481380
100c4a174:	ldur	x29, [sp, #-0x8]
100c4a178:	ldr	x30, [sp], #0x30
100c4a17c:	ret
100c4a180:	bl	0x1000920b0
100c4a184:	nop
100c4a188:	str	x0, [sp, #0x8]
100c4a18c:	mov	x3, x30
100c4a190:	bl	0x10008fe50
100c4a194:	ldr	x0, [sp, #0x8]
100c4a198:	b	0x100c4a0e0
100c4a19c:	udf	#0x0

# ====== 0x100c4a1a0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).String ======
100c4a1a0:	ldr	x16, [x28, #0x10]
100c4a1a4:	cmp	sp, x16
100c4a1a8:	b.ls	0x100c4a1d4
100c4a1ac:	str	x30, [sp, #-0x20]!
100c4a1b0:	stur	x29, [sp, #-0x8]
100c4a1b4:	sub	x29, sp, #0x8
100c4a1b8:	mov	x1, x0
100c4a1bc:	adrp	x0, 33540 ; 0x108f4e000
100c4a1c0:	add	x0, x0, #0x948
100c4a1c4:	bl	0x10043bc70
100c4a1c8:	ldur	x29, [sp, #-0x8]
100c4a1cc:	ldr	x30, [sp], #0x20
100c4a1d0:	ret
100c4a1d4:	str	x0, [sp, #0x8]
100c4a1d8:	mov	x3, x30
100c4a1dc:	bl	0x10008fe50
100c4a1e0:	ldr	x0, [sp, #0x8]
100c4a1e4:	b	0x100c4a1a0
100c4a1e8:	udf	#0x0
100c4a1ec:	udf	#0x0

# ====== 0x100c4a1f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).ProtoMessage ======
100c4a1f0:	ret
100c4a1f4:	udf	#0x0
100c4a1f8:	udf	#0x0
100c4a1fc:	udf	#0x0

# ====== 0x100c4a200  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).ProtoReflect ======
100c4a200:	ldr	x16, [x28, #0x10]
100c4a204:	cmp	sp, x16
100c4a208:	b.ls	0x100c4a294
100c4a20c:	str	x30, [sp, #-0x40]!
100c4a210:	stur	x29, [sp, #-0x8]
100c4a214:	sub	x29, sp, #0x8
100c4a218:	adrp	x27, 46626 ; 0x10c26c000
100c4a21c:	add	x27, x27, #0x480
100c4a220:	ldp	x3, x4, [x27]
100c4a224:	cmp	x4, #0xd
100c4a228:	b.ls	0x100c4a28c
100c4a22c:	mov	x4, #0x1318
100c4a230:	add	x3, x3, x4
100c4a234:	cbz	x0, 0x100c4a26c
100c4a238:	str	x3, [sp, #0x30]
100c4a23c:	bl	0x100481360
100c4a240:	str	x0, [sp, #0x28]
100c4a244:	bl	0x100481370
100c4a248:	cbnz	x0, 0x100c4a254
100c4a24c:	ldp	x0, x1, [sp, #0x28]
100c4a250:	bl	0x100481380
100c4a254:	adrp	x0, 33655 ; 0x108fc1000
100c4a258:	add	x0, x0, #0xda8
100c4a25c:	ldr	x1, [sp, #0x28]
100c4a260:	ldur	x29, [sp, #-0x8]
100c4a264:	ldr	x30, [sp], #0x40
100c4a268:	ret
100c4a26c:	mov	x0, x3
100c4a270:	adrp	x1, 28954 ; 0x107d64000
100c4a274:	add	x1, x1, #0x470
100c4a278:	mov	x2, xzr
100c4a27c:	bl	0x10047bb10
100c4a280:	ldur	x29, [sp, #-0x8]
100c4a284:	ldr	x30, [sp], #0x40
100c4a288:	ret
100c4a28c:	bl	0x1000920b0
100c4a290:	nop
100c4a294:	str	x0, [sp, #0x8]
100c4a298:	mov	x3, x30
100c4a29c:	bl	0x10008fe50
100c4a2a0:	ldr	x0, [sp, #0x8]
100c4a2a4:	b	0x100c4a200
100c4a2a8:	udf	#0x0
100c4a2ac:	udf	#0x0

# ====== 0x100c4a2b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).Descriptor ======
100c4a2b0:	ldr	x16, [x28, #0x10]
100c4a2b4:	cmp	sp, x16
100c4a2b8:	b.ls	0x100c4a310
100c4a2bc:	str	x30, [sp, #-0x50]!
100c4a2c0:	stur	x29, [sp, #-0x8]
100c4a2c4:	sub	x29, sp, #0x8
100c4a2c8:	bl	0x100c4b580
100c4a2cc:	stp	x1, x0, [sp, #0x38]
100c4a2d0:	str	x2, [sp, #0x30]
100c4a2d4:	orr	x0, xzr, #0x8
100c4a2d8:	adrp	x1, 30728 ; 0x108452000
100c4a2dc:	add	x1, x1, #0x500
100c4a2e0:	orr	x2, xzr, #0x1
100c4a2e4:	bl	0x100023230
100c4a2e8:	mov	x1, #0xd
100c4a2ec:	str	x1, [x0]
100c4a2f0:	ldp	x2, x1, [sp, #0x30]
100c4a2f4:	mov	x3, x0
100c4a2f8:	orr	x4, xzr, #0x1
100c4a2fc:	mov	x5, x4
100c4a300:	ldr	x0, [sp, #0x40]
100c4a304:	ldur	x29, [sp, #-0x8]
100c4a308:	ldr	x30, [sp], #0x50
100c4a30c:	ret
100c4a310:	mov	x3, x30
100c4a314:	bl	0x10008fe50
100c4a318:	b	0x100c4a2b0
100c4a31c:	udf	#0x0

# ====== 0x100c4a320  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetPostOnboarding ======
100c4a320:	cbz	x0, 0x100c4a32c
100c4a324:	ldr	x0, [x0, #0x8]
100c4a328:	ret
100c4a32c:	mov	x0, xzr
100c4a330:	ret
100c4a334:	udf	#0x0
100c4a338:	udf	#0x0
100c4a33c:	udf	#0x0

# ====== 0x100c4a340  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetSeenNuxs ======
100c4a340:	cbz	x0, 0x100c4a34c
100c4a344:	ldr	x0, [x0, #0x10]
100c4a348:	ret
100c4a34c:	mov	x0, xzr
100c4a350:	ret
100c4a354:	udf	#0x0
100c4a358:	udf	#0x0
100c4a35c:	udf	#0x0

# ====== 0x100c4a360  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetSidebarWorkspacesMigrated ======
100c4a360:	cbz	x0, 0x100c4a36c
100c4a364:	ldrb	w0, [x0, #0x18]
100c4a368:	ret
100c4a36c:	mov	x0, xzr
100c4a370:	ret
100c4a374:	udf	#0x0
100c4a378:	udf	#0x0
100c4a37c:	udf	#0x0

# ====== 0x100c4a380  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetGoogleSettings ======
100c4a380:	cbz	x0, 0x100c4a38c
100c4a384:	ldr	x0, [x0, #0x20]
100c4a388:	ret
100c4a38c:	mov	x0, xzr
100c4a390:	ret
100c4a394:	udf	#0x0
100c4a398:	udf	#0x0
100c4a39c:	udf	#0x0

# ====== 0x100c4a3a0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetAgentOnboardingCompleted ======
100c4a3a0:	cbz	x0, 0x100c4a3ac
100c4a3a4:	ldrsw	x0, [x0, #0x28]
100c4a3a8:	ret
100c4a3ac:	mov	x0, xzr
100c4a3b0:	ret
100c4a3b4:	udf	#0x0
100c4a3b8:	udf	#0x0
100c4a3bc:	udf	#0x0

# ====== 0x100c4a3c0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetSidebarWorkspaces ======
100c4a3c0:	cbz	x0, 0x100c4a3cc
100c4a3c4:	ldr	x0, [x0, #0x30]
100c4a3c8:	ret
100c4a3cc:	mov	x0, xzr
100c4a3d0:	ret
100c4a3d4:	udf	#0x0
100c4a3d8:	udf	#0x0
100c4a3dc:	udf	#0x0

# ====== 0x100c4a3e0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetLastSelectedAgentModel ======
100c4a3e0:	cbz	x0, 0x100c4a3ec
100c4a3e4:	ldrsw	x0, [x0, #0x38]
100c4a3e8:	ret
100c4a3ec:	mov	x0, xzr
100c4a3f0:	ret
100c4a3f4:	udf	#0x0
100c4a3f8:	udf	#0x0
100c4a3fc:	udf	#0x0

# ====== 0x100c4a400  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetCustomModelsConfig ======
100c4a400:	cbz	x0, 0x100c4a40c
100c4a404:	ldr	x0, [x0, #0x40]
100c4a408:	ret
100c4a40c:	mov	x0, xzr
100c4a410:	ret
100c4a414:	udf	#0x0
100c4a418:	udf	#0x0
100c4a41c:	udf	#0x0

# ====== 0x100c4a420  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetAgentEnvironment ======
100c4a420:	cbz	x0, 0x100c4a42c
100c4a424:	ldrsw	x0, [x0, #0x48]
100c4a428:	ret
100c4a42c:	mov	x0, xzr
100c4a430:	ret
100c4a434:	udf	#0x0
100c4a438:	udf	#0x0
100c4a43c:	udf	#0x0

# ====== 0x100c4a440  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetUserConfigMigrated ======
100c4a440:	cbz	x0, 0x100c4a454
100c4a444:	ldr	x1, [x0, #0x50]
100c4a448:	cbz	x1, 0x100c4a454
100c4a44c:	ldrb	w0, [x1]
100c4a450:	ret
100c4a454:	mov	x0, xzr
100c4a458:	ret
100c4a45c:	udf	#0x0

# ====== 0x100c4a460  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetMigrateConvosIntoProjects ======
100c4a460:	cbz	x0, 0x100c4a46c
100c4a464:	ldrsw	x0, [x0, #0x58]
100c4a468:	ret
100c4a46c:	mov	x0, xzr
100c4a470:	ret
100c4a474:	udf	#0x0
100c4a478:	udf	#0x0
100c4a47c:	udf	#0x0

# ====== 0x100c4a480  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetInstallationUuid ======
100c4a480:	cbz	x0, 0x100c4a494
100c4a484:	ldr	x2, [x0, #0x60]
100c4a488:	cbz	x2, 0x100c4a494
100c4a48c:	ldp	x0, x1, [x2]
100c4a490:	ret
100c4a494:	mov	x0, xzr
100c4a498:	mov	x1, xzr
100c4a49c:	ret

# ====== 0x100c4a4a0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetMigrateInternalProjects ======
100c4a4a0:	cbz	x0, 0x100c4a4ac
100c4a4a4:	ldrsw	x0, [x0, #0x68]
100c4a4a8:	ret
100c4a4ac:	mov	x0, xzr
100c4a4b0:	ret
100c4a4b4:	udf	#0x0
100c4a4b8:	udf	#0x0
100c4a4bc:	udf	#0x0

# ====== 0x100c4a4c0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetMigrateRetroactiveProjects ======
100c4a4c0:	cbz	x0, 0x100c4a4cc
100c4a4c4:	ldrsw	x0, [x0, #0x6c]
100c4a4c8:	ret
100c4a4cc:	mov	x0, xzr
100c4a4d0:	ret
100c4a4d4:	udf	#0x0
100c4a4d8:	udf	#0x0
100c4a4dc:	udf	#0x0

# ====== 0x100c4a4e0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetOptedOutBestOfNAutoTriggerAt ======
100c4a4e0:	cbz	x0, 0x100c4a4f4
100c4a4e4:	ldr	x1, [x0, #0x70]
100c4a4e8:	cbz	x1, 0x100c4a4f4
100c4a4ec:	ldr	x0, [x1]
100c4a4f0:	ret
100c4a4f4:	mov	x0, xzr
100c4a4f8:	ret
100c4a4fc:	udf	#0x0

# ====== 0x100c4a500  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetMigrations ======
100c4a500:	cbz	x0, 0x100c4a50c
100c4a504:	ldr	x0, [x0, #0x78]
100c4a508:	ret
100c4a50c:	mov	x0, xzr
100c4a510:	ret
100c4a514:	udf	#0x0
100c4a518:	udf	#0x0
100c4a51c:	udf	#0x0

# ====== 0x100c4a520  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetMigrationFailureCounts ======
100c4a520:	cbz	x0, 0x100c4a52c
100c4a524:	ldr	x0, [x0, #0x80]
100c4a528:	ret
100c4a52c:	mov	x0, xzr
100c4a530:	ret
100c4a534:	udf	#0x0
100c4a538:	udf	#0x0
100c4a53c:	udf	#0x0

# ====== 0x100c4a540  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).GetProductSkin ======
100c4a540:	cbz	x0, 0x100c4a54c
100c4a544:	ldrsw	x0, [x0, #0x88]
100c4a548:	ret
100c4a54c:	mov	x0, xzr
100c4a550:	ret
100c4a554:	udf	#0x0
100c4a558:	udf	#0x0
100c4a55c:	udf	#0x0

# ====== 0x100c4a560  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*JetboxAppState).XXX_OneofWrappers ======
100c4a560:	adrp	x0, 46692 ; 0x10c2ae000
100c4a564:	add	x0, x0, #0x780
100c4a568:	mov	x1, xzr
100c4a56c:	mov	x2, xzr
100c4a570:	ret
100c4a574:	udf	#0x0
100c4a578:	udf	#0x0
100c4a57c:	udf	#0x0

# ====== 0x100c4a580  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).Reset ======
100c4a580:	ldr	x16, [x28, #0x10]
100c4a584:	cmp	sp, x16
100c4a588:	b.ls	0x100c4a624
100c4a58c:	str	x30, [sp, #-0x30]!
100c4a590:	stur	x29, [sp, #-0x8]
100c4a594:	sub	x29, sp, #0x8
100c4a598:	adrp	x27, 46696 ; 0x10c2b2000
100c4a59c:	ldr	w2, [x27, #0x360]
100c4a5a0:	cbz	w2, 0x100c4a5c0
100c4a5a4:	str	x0, [sp, #0x38]
100c4a5a8:	ldrsb	x27, [x0]
100c4a5ac:	mov	x1, x0
100c4a5b0:	adrp	x0, 33247 ; 0x108e29000
100c4a5b4:	add	x0, x0, #0xa8
100c4a5b8:	bl	0x100025110
100c4a5bc:	ldr	x0, [sp, #0x38]
100c4a5c0:	stp	xzr, xzr, [x0]
100c4a5c4:	stp	xzr, xzr, [x0, #0x10]
100c4a5c8:	stp	xzr, xzr, [x0, #0x20]
100c4a5cc:	stp	xzr, xzr, [x0, #0x30]
100c4a5d0:	stp	xzr, xzr, [x0, #0x40]
100c4a5d4:	stp	xzr, xzr, [x0, #0x50]
100c4a5d8:	stp	xzr, xzr, [x0, #0x60]
100c4a5dc:	stp	xzr, xzr, [x0, #0x70]
100c4a5e0:	str	xzr, [x0, #0x80]
100c4a5e4:	adrp	x27, 46626 ; 0x10c26c000
100c4a5e8:	add	x27, x27, #0x480
100c4a5ec:	ldp	x1, x2, [x27]
100c4a5f0:	cmp	x2, #0xe
100c4a5f4:	b.ls	0x100c4a61c
100c4a5f8:	str	x1, [sp, #0x20]
100c4a5fc:	bl	0x100481360
100c4a600:	ldr	x1, [sp, #0x20]
100c4a604:	mov	x2, #0x1490
100c4a608:	add	x1, x1, x2
100c4a60c:	bl	0x100481380
100c4a610:	ldur	x29, [sp, #-0x8]
100c4a614:	ldr	x30, [sp], #0x30
100c4a618:	ret
100c4a61c:	bl	0x1000920b0
100c4a620:	nop
100c4a624:	str	x0, [sp, #0x8]
100c4a628:	mov	x3, x30
100c4a62c:	bl	0x10008fe50
100c4a630:	ldr	x0, [sp, #0x8]
100c4a634:	b	0x100c4a580
100c4a638:	udf	#0x0
100c4a63c:	udf	#0x0

# ====== 0x100c4a640  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).String ======
100c4a640:	ldr	x16, [x28, #0x10]
100c4a644:	cmp	sp, x16
100c4a648:	b.ls	0x100c4a674
100c4a64c:	str	x30, [sp, #-0x20]!
100c4a650:	stur	x29, [sp, #-0x8]
100c4a654:	sub	x29, sp, #0x8
100c4a658:	mov	x1, x0
100c4a65c:	adrp	x0, 33540 ; 0x108f4e000
100c4a660:	add	x0, x0, #0x908
100c4a664:	bl	0x10043bc70
100c4a668:	ldur	x29, [sp, #-0x8]
100c4a66c:	ldr	x30, [sp], #0x20
100c4a670:	ret
100c4a674:	str	x0, [sp, #0x8]
100c4a678:	mov	x3, x30
100c4a67c:	bl	0x10008fe50
100c4a680:	ldr	x0, [sp, #0x8]
100c4a684:	b	0x100c4a640
100c4a688:	udf	#0x0
100c4a68c:	udf	#0x0

# ====== 0x100c4a690  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).ProtoMessage ======
100c4a690:	ret
100c4a694:	udf	#0x0
100c4a698:	udf	#0x0
100c4a69c:	udf	#0x0

# ====== 0x100c4a6a0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).ProtoReflect ======
100c4a6a0:	ldr	x16, [x28, #0x10]
100c4a6a4:	cmp	sp, x16
100c4a6a8:	b.ls	0x100c4a734
100c4a6ac:	str	x30, [sp, #-0x40]!
100c4a6b0:	stur	x29, [sp, #-0x8]
100c4a6b4:	sub	x29, sp, #0x8
100c4a6b8:	adrp	x27, 46626 ; 0x10c26c000
100c4a6bc:	add	x27, x27, #0x480
100c4a6c0:	ldp	x3, x4, [x27]
100c4a6c4:	cmp	x4, #0xe
100c4a6c8:	b.ls	0x100c4a72c
100c4a6cc:	mov	x4, #0x1490
100c4a6d0:	add	x3, x3, x4
100c4a6d4:	cbz	x0, 0x100c4a70c
100c4a6d8:	str	x3, [sp, #0x30]
100c4a6dc:	bl	0x100481360
100c4a6e0:	str	x0, [sp, #0x28]
100c4a6e4:	bl	0x100481370
100c4a6e8:	cbnz	x0, 0x100c4a6f4
100c4a6ec:	ldp	x0, x1, [sp, #0x28]
100c4a6f0:	bl	0x100481380
100c4a6f4:	adrp	x0, 33655 ; 0x108fc1000
100c4a6f8:	add	x0, x0, #0xda8
100c4a6fc:	ldr	x1, [sp, #0x28]
100c4a700:	ldur	x29, [sp, #-0x8]
100c4a704:	ldr	x30, [sp], #0x40
100c4a708:	ret
100c4a70c:	mov	x0, x3
100c4a710:	adrp	x1, 28954 ; 0x107d64000
100c4a714:	add	x1, x1, #0xce8
100c4a718:	mov	x2, xzr
100c4a71c:	bl	0x10047bb10
100c4a720:	ldur	x29, [sp, #-0x8]
100c4a724:	ldr	x30, [sp], #0x40
100c4a728:	ret
100c4a72c:	bl	0x1000920b0
100c4a730:	nop
100c4a734:	str	x0, [sp, #0x8]
100c4a738:	mov	x3, x30
100c4a73c:	bl	0x10008fe50
100c4a740:	ldr	x0, [sp, #0x8]
100c4a744:	b	0x100c4a6a0
100c4a748:	udf	#0x0
100c4a74c:	udf	#0x0

# ====== 0x100c4a750  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).Descriptor ======
100c4a750:	ldr	x16, [x28, #0x10]
100c4a754:	cmp	sp, x16
100c4a758:	b.ls	0x100c4a7b0
100c4a75c:	str	x30, [sp, #-0x50]!
100c4a760:	stur	x29, [sp, #-0x8]
100c4a764:	sub	x29, sp, #0x8
100c4a768:	bl	0x100c4b580
100c4a76c:	stp	x1, x0, [sp, #0x38]
100c4a770:	str	x2, [sp, #0x30]
100c4a774:	orr	x0, xzr, #0x8
100c4a778:	adrp	x1, 30728 ; 0x108452000
100c4a77c:	add	x1, x1, #0x500
100c4a780:	orr	x2, xzr, #0x1
100c4a784:	bl	0x100023230
100c4a788:	orr	x1, xzr, #0xe
100c4a78c:	str	x1, [x0]
100c4a790:	ldp	x2, x1, [sp, #0x30]
100c4a794:	mov	x3, x0
100c4a798:	orr	x4, xzr, #0x1
100c4a79c:	mov	x5, x4
100c4a7a0:	ldr	x0, [sp, #0x40]
100c4a7a4:	ldur	x29, [sp, #-0x8]
100c4a7a8:	ldr	x30, [sp], #0x50
100c4a7ac:	ret
100c4a7b0:	mov	x3, x30
100c4a7b4:	bl	0x10008fe50
100c4a7b8:	b	0x100c4a750
100c4a7bc:	udf	#0x0

# ====== 0x100c4a7c0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).GetPostOnboarding ======
100c4a7c0:	cbz	x0, 0x100c4a7cc
100c4a7c4:	ldr	x0, [x0, #0x8]
100c4a7c8:	ret
100c4a7cc:	mov	x0, xzr
100c4a7d0:	ret
100c4a7d4:	udf	#0x0
100c4a7d8:	udf	#0x0
100c4a7dc:	udf	#0x0

# ====== 0x100c4a7e0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).GetUserSettings ======
100c4a7e0:	cbz	x0, 0x100c4a7ec
100c4a7e4:	ldr	x0, [x0, #0x10]
100c4a7e8:	ret
100c4a7ec:	mov	x0, xzr
100c4a7f0:	ret
100c4a7f4:	udf	#0x0
100c4a7f8:	udf	#0x0
100c4a7fc:	udf	#0x0

# ====== 0x100c4a800  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).GetSidebarWorkspaces ======
100c4a800:	cbz	x0, 0x100c4a80c
100c4a804:	ldr	x0, [x0, #0x18]
100c4a808:	ret
100c4a80c:	mov	x0, xzr
100c4a810:	ret
100c4a814:	udf	#0x0
100c4a818:	udf	#0x0
100c4a81c:	udf	#0x0

# ====== 0x100c4a820  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).GetLastSelectedAgentModel ======
100c4a820:	cbz	x0, 0x100c4a82c
100c4a824:	ldrsw	x0, [x0, #0x20]
100c4a828:	ret
100c4a82c:	mov	x0, xzr
100c4a830:	ret
100c4a834:	udf	#0x0
100c4a838:	udf	#0x0
100c4a83c:	udf	#0x0

# ====== 0x100c4a840  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).GetCustomModelsConfig ======
100c4a840:	cbz	x0, 0x100c4a84c
100c4a844:	ldr	x0, [x0, #0x28]
100c4a848:	ret
100c4a84c:	mov	x0, xzr
100c4a850:	ret
100c4a854:	udf	#0x0
100c4a858:	udf	#0x0
100c4a85c:	udf	#0x0

# ====== 0x100c4a860  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).GetSeenNuxUids ======
100c4a860:	cbz	x0, 0x100c4a874
100c4a864:	ldp	x3, x1, [x0, #0x30]
100c4a868:	ldr	x2, [x0, #0x40]
100c4a86c:	mov	x0, x3
100c4a870:	ret
100c4a874:	mov	x0, xzr
100c4a878:	mov	x1, xzr
100c4a87c:	mov	x2, xzr
100c4a880:	ret
100c4a884:	udf	#0x0
100c4a888:	udf	#0x0
100c4a88c:	udf	#0x0

# ====== 0x100c4a890  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).GetThemeMode ======
100c4a890:	cbz	x0, 0x100c4a89c
100c4a894:	ldrsw	x0, [x0, #0x48]
100c4a898:	ret
100c4a89c:	mov	x0, xzr
100c4a8a0:	ret
100c4a8a4:	udf	#0x0
100c4a8a8:	udf	#0x0
100c4a8ac:	udf	#0x0

# ====== 0x100c4a8b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).GetProjectStore ======
100c4a8b0:	cbz	x0, 0x100c4a8bc
100c4a8b4:	ldr	x0, [x0, #0x50]
100c4a8b8:	ret
100c4a8bc:	mov	x0, xzr
100c4a8c0:	ret
100c4a8c4:	udf	#0x0
100c4a8c8:	udf	#0x0
100c4a8cc:	udf	#0x0

# ====== 0x100c4a8d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).GetSidebarWorkspacesMigrated ======
100c4a8d0:	cbz	x0, 0x100c4a8dc
100c4a8d4:	ldrb	w0, [x0, #0x58]
100c4a8d8:	ret
100c4a8dc:	mov	x0, xzr
100c4a8e0:	ret
100c4a8e4:	udf	#0x0
100c4a8e8:	udf	#0x0
100c4a8ec:	udf	#0x0

# ====== 0x100c4a8f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).GetCustomThemeSeedsLight ======
100c4a8f0:	cbz	x0, 0x100c4a8fc
100c4a8f4:	ldr	x0, [x0, #0x60]
100c4a8f8:	ret
100c4a8fc:	mov	x0, xzr
100c4a900:	ret
100c4a904:	udf	#0x0
100c4a908:	udf	#0x0
100c4a90c:	udf	#0x0

# ====== 0x100c4a910  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).GetCustomThemeSeedsDark ======
100c4a910:	cbz	x0, 0x100c4a91c
100c4a914:	ldr	x0, [x0, #0x68]
100c4a918:	ret
100c4a91c:	mov	x0, xzr
100c4a920:	ret
100c4a924:	udf	#0x0
100c4a928:	udf	#0x0
100c4a92c:	udf	#0x0

# ====== 0x100c4a930  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).GetGoogle3ProjectCreated ======
100c4a930:	cbz	x0, 0x100c4a93c
100c4a934:	ldrb	w0, [x0, #0x70]
100c4a938:	ret
100c4a93c:	mov	x0, xzr
100c4a940:	ret
100c4a944:	udf	#0x0
100c4a948:	udf	#0x0
100c4a94c:	udf	#0x0

# ====== 0x100c4a950  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*State).GetAgentOnboardingCompleted ======
100c4a950:	cbz	x0, 0x100c4a95c
100c4a954:	ldrsw	x0, [x0, #0x74]
100c4a958:	ret
100c4a95c:	mov	x0, xzr
100c4a960:	ret
100c4a964:	udf	#0x0
100c4a968:	udf	#0x0
100c4a96c:	udf	#0x0

# ====== 0x100c4a970  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*Projects).Reset ======
100c4a970:	ldr	x16, [x28, #0x10]
100c4a974:	cmp	sp, x16
100c4a978:	b.ls	0x100c4a9fc
100c4a97c:	str	x30, [sp, #-0x30]!
100c4a980:	stur	x29, [sp, #-0x8]
100c4a984:	sub	x29, sp, #0x8
100c4a988:	adrp	x27, 46696 ; 0x10c2b2000
100c4a98c:	ldr	w2, [x27, #0x360]
100c4a990:	cbz	w2, 0x100c4a9b0
100c4a994:	str	x0, [sp, #0x38]
100c4a998:	ldrsb	x27, [x0]
100c4a99c:	mov	x1, x0
100c4a9a0:	adrp	x0, 32207 ; 0x108a19000
100c4a9a4:	add	x0, x0, #0x398
100c4a9a8:	bl	0x100025110
100c4a9ac:	ldr	x0, [sp, #0x38]
100c4a9b0:	stp	xzr, xzr, [x0]
100c4a9b4:	stp	xzr, xzr, [x0, #0x10]
100c4a9b8:	stp	xzr, xzr, [x0, #0x20]
100c4a9bc:	adrp	x27, 46626 ; 0x10c26c000
100c4a9c0:	add	x27, x27, #0x480
100c4a9c4:	ldp	x1, x2, [x27]
100c4a9c8:	cmp	x2, #0xf
100c4a9cc:	b.ls	0x100c4a9f4
100c4a9d0:	str	x1, [sp, #0x20]
100c4a9d4:	bl	0x100481360
100c4a9d8:	ldr	x1, [sp, #0x20]
100c4a9dc:	mov	x2, #0x1608
100c4a9e0:	add	x1, x1, x2
100c4a9e4:	bl	0x100481380
100c4a9e8:	ldur	x29, [sp, #-0x8]
100c4a9ec:	ldr	x30, [sp], #0x30
100c4a9f0:	ret
100c4a9f4:	bl	0x1000920b0
100c4a9f8:	nop
100c4a9fc:	str	x0, [sp, #0x8]
100c4aa00:	mov	x3, x30
100c4aa04:	bl	0x10008fe50
100c4aa08:	ldr	x0, [sp, #0x8]
100c4aa0c:	b	0x100c4a970

# ====== 0x100c4aa10  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*Projects).String ======
100c4aa10:	ldr	x16, [x28, #0x10]
100c4aa14:	cmp	sp, x16
100c4aa18:	b.ls	0x100c4aa44
100c4aa1c:	str	x30, [sp, #-0x20]!
100c4aa20:	stur	x29, [sp, #-0x8]
100c4aa24:	sub	x29, sp, #0x8
100c4aa28:	mov	x1, x0
100c4aa2c:	adrp	x0, 33540 ; 0x108f4e000
100c4aa30:	add	x0, x0, #0x928
100c4aa34:	bl	0x10043bc70
100c4aa38:	ldur	x29, [sp, #-0x8]
100c4aa3c:	ldr	x30, [sp], #0x20
100c4aa40:	ret
100c4aa44:	str	x0, [sp, #0x8]
100c4aa48:	mov	x3, x30
100c4aa4c:	bl	0x10008fe50
100c4aa50:	ldr	x0, [sp, #0x8]
100c4aa54:	b	0x100c4aa10
100c4aa58:	udf	#0x0
100c4aa5c:	udf	#0x0

# ====== 0x100c4aa60  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*Projects).ProtoMessage ======
100c4aa60:	ret
100c4aa64:	udf	#0x0
100c4aa68:	udf	#0x0
100c4aa6c:	udf	#0x0

# ====== 0x100c4aa70  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*Projects).ProtoReflect ======
100c4aa70:	ldr	x16, [x28, #0x10]
100c4aa74:	cmp	sp, x16
100c4aa78:	b.ls	0x100c4ab04
100c4aa7c:	str	x30, [sp, #-0x40]!
100c4aa80:	stur	x29, [sp, #-0x8]
100c4aa84:	sub	x29, sp, #0x8
100c4aa88:	adrp	x27, 46626 ; 0x10c26c000
100c4aa8c:	add	x27, x27, #0x480
100c4aa90:	ldp	x3, x4, [x27]
100c4aa94:	cmp	x4, #0xf
100c4aa98:	b.ls	0x100c4aafc
100c4aa9c:	mov	x4, #0x1608
100c4aaa0:	add	x3, x3, x4
100c4aaa4:	cbz	x0, 0x100c4aadc
100c4aaa8:	str	x3, [sp, #0x30]
100c4aaac:	bl	0x100481360
100c4aab0:	str	x0, [sp, #0x28]
100c4aab4:	bl	0x100481370
100c4aab8:	cbnz	x0, 0x100c4aac4
100c4aabc:	ldp	x0, x1, [sp, #0x28]
100c4aac0:	bl	0x100481380
100c4aac4:	adrp	x0, 33655 ; 0x108fc1000
100c4aac8:	add	x0, x0, #0xda8
100c4aacc:	ldr	x1, [sp, #0x28]
100c4aad0:	ldur	x29, [sp, #-0x8]
100c4aad4:	ldr	x30, [sp], #0x40
100c4aad8:	ret
100c4aadc:	mov	x0, x3
100c4aae0:	adrp	x1, 28954 ; 0x107d64000
100c4aae4:	add	x1, x1, #0xa28
100c4aae8:	mov	x2, xzr
100c4aaec:	bl	0x10047bb10
100c4aaf0:	ldur	x29, [sp, #-0x8]
100c4aaf4:	ldr	x30, [sp], #0x40
100c4aaf8:	ret
100c4aafc:	bl	0x1000920b0
100c4ab00:	nop
100c4ab04:	str	x0, [sp, #0x8]
100c4ab08:	mov	x3, x30
100c4ab0c:	bl	0x10008fe50
100c4ab10:	ldr	x0, [sp, #0x8]
100c4ab14:	b	0x100c4aa70
100c4ab18:	udf	#0x0
100c4ab1c:	udf	#0x0

# ====== 0x100c4ab20  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*Projects).Descriptor ======
100c4ab20:	ldr	x16, [x28, #0x10]
100c4ab24:	cmp	sp, x16
100c4ab28:	b.ls	0x100c4ab80
100c4ab2c:	str	x30, [sp, #-0x50]!
100c4ab30:	stur	x29, [sp, #-0x8]
100c4ab34:	sub	x29, sp, #0x8
100c4ab38:	bl	0x100c4b580
100c4ab3c:	stp	x1, x0, [sp, #0x38]
100c4ab40:	str	x2, [sp, #0x30]
100c4ab44:	orr	x0, xzr, #0x8
100c4ab48:	adrp	x1, 30728 ; 0x108452000
100c4ab4c:	add	x1, x1, #0x500
100c4ab50:	orr	x2, xzr, #0x1
100c4ab54:	bl	0x100023230
100c4ab58:	orr	x1, xzr, #0xf
100c4ab5c:	str	x1, [x0]
100c4ab60:	ldp	x2, x1, [sp, #0x30]
100c4ab64:	mov	x3, x0
100c4ab68:	orr	x4, xzr, #0x1
100c4ab6c:	mov	x5, x4
100c4ab70:	ldr	x0, [sp, #0x40]
100c4ab74:	ldur	x29, [sp, #-0x8]
100c4ab78:	ldr	x30, [sp], #0x50
100c4ab7c:	ret
100c4ab80:	mov	x3, x30
100c4ab84:	bl	0x10008fe50
100c4ab88:	b	0x100c4ab20
100c4ab8c:	udf	#0x0

# ====== 0x100c4ab90  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*Projects).GetProjects ======
100c4ab90:	cbz	x0, 0x100c4aba4
100c4ab94:	ldp	x3, x1, [x0, #0x8]
100c4ab98:	ldr	x2, [x0, #0x18]
100c4ab9c:	mov	x0, x3
100c4aba0:	ret
100c4aba4:	mov	x0, xzr
100c4aba8:	mov	x1, xzr
100c4abac:	mov	x2, xzr
100c4abb0:	ret
100c4abb4:	udf	#0x0
100c4abb8:	udf	#0x0
100c4abbc:	udf	#0x0

# ====== 0x100c4abc0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*WorkspaceTrustState).Reset ======
100c4abc0:	ldr	x16, [x28, #0x10]
100c4abc4:	cmp	sp, x16
100c4abc8:	b.ls	0x100c4ac4c
100c4abcc:	str	x30, [sp, #-0x30]!
100c4abd0:	stur	x29, [sp, #-0x8]
100c4abd4:	sub	x29, sp, #0x8
100c4abd8:	adrp	x27, 46696 ; 0x10c2b2000
100c4abdc:	ldr	w2, [x27, #0x360]
100c4abe0:	cbz	w2, 0x100c4ac00
100c4abe4:	str	x0, [sp, #0x38]
100c4abe8:	ldrsb	x27, [x0]
100c4abec:	mov	x1, x0
100c4abf0:	adrp	x0, 32207 ; 0x108a19000
100c4abf4:	add	x0, x0, #0x698
100c4abf8:	bl	0x100025110
100c4abfc:	ldr	x0, [sp, #0x38]
100c4ac00:	stp	xzr, xzr, [x0]
100c4ac04:	stp	xzr, xzr, [x0, #0x10]
100c4ac08:	stp	xzr, xzr, [x0, #0x20]
100c4ac0c:	adrp	x27, 46626 ; 0x10c26c000
100c4ac10:	add	x27, x27, #0x480
100c4ac14:	ldp	x1, x2, [x27]
100c4ac18:	cmp	x2, #0x10
100c4ac1c:	b.ls	0x100c4ac44
100c4ac20:	str	x1, [sp, #0x20]
100c4ac24:	bl	0x100481360
100c4ac28:	ldr	x1, [sp, #0x20]
100c4ac2c:	mov	x2, #0x1780
100c4ac30:	add	x1, x1, x2
100c4ac34:	bl	0x100481380
100c4ac38:	ldur	x29, [sp, #-0x8]
100c4ac3c:	ldr	x30, [sp], #0x30
100c4ac40:	ret
100c4ac44:	bl	0x1000920b0
100c4ac48:	nop
100c4ac4c:	str	x0, [sp, #0x8]
100c4ac50:	mov	x3, x30
100c4ac54:	bl	0x10008fe50
100c4ac58:	ldr	x0, [sp, #0x8]
100c4ac5c:	b	0x100c4abc0

# ====== 0x100c4ac60  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*WorkspaceTrustState).String ======
100c4ac60:	ldr	x16, [x28, #0x10]
100c4ac64:	cmp	sp, x16
100c4ac68:	b.ls	0x100c4ac94
100c4ac6c:	str	x30, [sp, #-0x20]!
100c4ac70:	stur	x29, [sp, #-0x8]
100c4ac74:	sub	x29, sp, #0x8
100c4ac78:	mov	x1, x0
100c4ac7c:	adrp	x0, 33540 ; 0x108f4e000
100c4ac80:	add	x0, x0, #0x8c8
100c4ac84:	bl	0x10043bc70
100c4ac88:	ldur	x29, [sp, #-0x8]
100c4ac8c:	ldr	x30, [sp], #0x20
100c4ac90:	ret
100c4ac94:	str	x0, [sp, #0x8]
100c4ac98:	mov	x3, x30
100c4ac9c:	bl	0x10008fe50
100c4aca0:	ldr	x0, [sp, #0x8]
100c4aca4:	b	0x100c4ac60
100c4aca8:	udf	#0x0
100c4acac:	udf	#0x0

# ====== 0x100c4acb0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*WorkspaceTrustState).ProtoMessage ======
100c4acb0:	ret
100c4acb4:	udf	#0x0
100c4acb8:	udf	#0x0
100c4acbc:	udf	#0x0

# ====== 0x100c4acc0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*WorkspaceTrustState).ProtoReflect ======
100c4acc0:	ldr	x16, [x28, #0x10]
100c4acc4:	cmp	sp, x16
100c4acc8:	b.ls	0x100c4ad54
100c4accc:	str	x30, [sp, #-0x40]!
100c4acd0:	stur	x29, [sp, #-0x8]
100c4acd4:	sub	x29, sp, #0x8
100c4acd8:	adrp	x27, 46626 ; 0x10c26c000
100c4acdc:	add	x27, x27, #0x480
100c4ace0:	ldp	x3, x4, [x27]
100c4ace4:	cmp	x4, #0x10
100c4ace8:	b.ls	0x100c4ad4c
100c4acec:	mov	x4, #0x1780
100c4acf0:	add	x3, x3, x4
100c4acf4:	cbz	x0, 0x100c4ad2c
100c4acf8:	str	x3, [sp, #0x30]
100c4acfc:	bl	0x100481360
100c4ad00:	str	x0, [sp, #0x28]
100c4ad04:	bl	0x100481370
100c4ad08:	cbnz	x0, 0x100c4ad14
100c4ad0c:	ldp	x0, x1, [sp, #0x28]
100c4ad10:	bl	0x100481380
100c4ad14:	adrp	x0, 33655 ; 0x108fc1000
100c4ad18:	add	x0, x0, #0xda8
100c4ad1c:	ldr	x1, [sp, #0x28]
100c4ad20:	ldur	x29, [sp, #-0x8]
100c4ad24:	ldr	x30, [sp], #0x40
100c4ad28:	ret
100c4ad2c:	mov	x0, x3
100c4ad30:	adrp	x1, 28955 ; 0x107d65000
100c4ad34:	add	x1, x1, #0x5d0
100c4ad38:	mov	x2, xzr
100c4ad3c:	bl	0x10047bb10
100c4ad40:	ldur	x29, [sp, #-0x8]
100c4ad44:	ldr	x30, [sp], #0x40
100c4ad48:	ret
100c4ad4c:	bl	0x1000920b0
100c4ad50:	nop
100c4ad54:	str	x0, [sp, #0x8]
100c4ad58:	mov	x3, x30
100c4ad5c:	bl	0x10008fe50
100c4ad60:	ldr	x0, [sp, #0x8]
100c4ad64:	b	0x100c4acc0
100c4ad68:	udf	#0x0
100c4ad6c:	udf	#0x0

# ====== 0x100c4ad70  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*WorkspaceTrustState).Descriptor ======
100c4ad70:	ldr	x16, [x28, #0x10]
100c4ad74:	cmp	sp, x16
100c4ad78:	b.ls	0x100c4add0
100c4ad7c:	str	x30, [sp, #-0x50]!
100c4ad80:	stur	x29, [sp, #-0x8]
100c4ad84:	sub	x29, sp, #0x8
100c4ad88:	bl	0x100c4b580
100c4ad8c:	stp	x1, x0, [sp, #0x38]
100c4ad90:	str	x2, [sp, #0x30]
100c4ad94:	orr	x0, xzr, #0x8
100c4ad98:	adrp	x1, 30728 ; 0x108452000
100c4ad9c:	add	x1, x1, #0x500
100c4ada0:	orr	x2, xzr, #0x1
100c4ada4:	bl	0x100023230
100c4ada8:	orr	x1, xzr, #0x10
100c4adac:	str	x1, [x0]
100c4adb0:	ldp	x2, x1, [sp, #0x30]
100c4adb4:	mov	x3, x0
100c4adb8:	orr	x4, xzr, #0x1
100c4adbc:	mov	x5, x4
100c4adc0:	ldr	x0, [sp, #0x40]
100c4adc4:	ldur	x29, [sp, #-0x8]
100c4adc8:	ldr	x30, [sp], #0x50
100c4adcc:	ret
100c4add0:	mov	x3, x30
100c4add4:	bl	0x10008fe50
100c4add8:	b	0x100c4ad70
100c4addc:	udf	#0x0

# ====== 0x100c4ade0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*WorkspaceTrustState).GetTrustedWorkspaces ======
100c4ade0:	cbz	x0, 0x100c4adf4
100c4ade4:	ldp	x3, x1, [x0, #0x8]
100c4ade8:	ldr	x2, [x0, #0x18]
100c4adec:	mov	x0, x3
100c4adf0:	ret
100c4adf4:	mov	x0, xzr
100c4adf8:	mov	x1, xzr
100c4adfc:	mov	x2, xzr
100c4ae00:	ret
100c4ae04:	udf	#0x0
100c4ae08:	udf	#0x0
100c4ae0c:	udf	#0x0

# ====== 0x100c4ae10  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*TrustedWorkspace).Reset ======
100c4ae10:	ldr	x16, [x28, #0x10]
100c4ae14:	cmp	sp, x16
100c4ae18:	b.ls	0x100c4ae9c
100c4ae1c:	str	x30, [sp, #-0x30]!
100c4ae20:	stur	x29, [sp, #-0x8]
100c4ae24:	sub	x29, sp, #0x8
100c4ae28:	adrp	x27, 46696 ; 0x10c2b2000
100c4ae2c:	ldr	w2, [x27, #0x360]
100c4ae30:	cbz	w2, 0x100c4ae50
100c4ae34:	str	x0, [sp, #0x38]
100c4ae38:	ldrsb	x27, [x0]
100c4ae3c:	mov	x1, x0
100c4ae40:	adrp	x0, 32207 ; 0x108a19000
100c4ae44:	add	x0, x0, #0x518
100c4ae48:	bl	0x100025110
100c4ae4c:	ldr	x0, [sp, #0x38]
100c4ae50:	stp	xzr, xzr, [x0]
100c4ae54:	stp	xzr, xzr, [x0, #0x10]
100c4ae58:	str	xzr, [x0, #0x20]
100c4ae5c:	adrp	x27, 46626 ; 0x10c26c000
100c4ae60:	add	x27, x27, #0x480
100c4ae64:	ldp	x1, x2, [x27]
100c4ae68:	cmp	x2, #0x11
100c4ae6c:	b.ls	0x100c4ae94
100c4ae70:	str	x1, [sp, #0x20]
100c4ae74:	bl	0x100481360
100c4ae78:	ldr	x1, [sp, #0x20]
100c4ae7c:	mov	x2, #0x18f8
100c4ae80:	add	x1, x1, x2
100c4ae84:	bl	0x100481380
100c4ae88:	ldur	x29, [sp, #-0x8]
100c4ae8c:	ldr	x30, [sp], #0x30
100c4ae90:	ret
100c4ae94:	bl	0x1000920b0
100c4ae98:	nop
100c4ae9c:	str	x0, [sp, #0x8]
100c4aea0:	mov	x3, x30
100c4aea4:	bl	0x10008fe50
100c4aea8:	ldr	x0, [sp, #0x8]
100c4aeac:	b	0x100c4ae10

# ====== 0x100c4aeb0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*TrustedWorkspace).String ======
100c4aeb0:	ldr	x16, [x28, #0x10]
100c4aeb4:	cmp	sp, x16
100c4aeb8:	b.ls	0x100c4aee4
100c4aebc:	str	x30, [sp, #-0x20]!
100c4aec0:	stur	x29, [sp, #-0x8]
100c4aec4:	sub	x29, sp, #0x8
100c4aec8:	mov	x1, x0
100c4aecc:	adrp	x0, 33540 ; 0x108f4e000
100c4aed0:	add	x0, x0, #0x8e8
100c4aed4:	bl	0x10043bc70
100c4aed8:	ldur	x29, [sp, #-0x8]
100c4aedc:	ldr	x30, [sp], #0x20
100c4aee0:	ret
100c4aee4:	str	x0, [sp, #0x8]
100c4aee8:	mov	x3, x30
100c4aeec:	bl	0x10008fe50
100c4aef0:	ldr	x0, [sp, #0x8]
100c4aef4:	b	0x100c4aeb0
100c4aef8:	udf	#0x0
100c4aefc:	udf	#0x0

# ====== 0x100c4af00  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*TrustedWorkspace).ProtoMessage ======
100c4af00:	ret
100c4af04:	udf	#0x0
100c4af08:	udf	#0x0
100c4af0c:	udf	#0x0

# ====== 0x100c4af10  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*TrustedWorkspace).ProtoReflect ======
100c4af10:	ldr	x16, [x28, #0x10]
100c4af14:	cmp	sp, x16
100c4af18:	b.ls	0x100c4afa4
100c4af1c:	str	x30, [sp, #-0x40]!
100c4af20:	stur	x29, [sp, #-0x8]
100c4af24:	sub	x29, sp, #0x8
100c4af28:	adrp	x27, 46626 ; 0x10c26c000
100c4af2c:	add	x27, x27, #0x480
100c4af30:	ldp	x3, x4, [x27]
100c4af34:	cmp	x4, #0x11
100c4af38:	b.ls	0x100c4af9c
100c4af3c:	mov	x4, #0x18f8
100c4af40:	add	x3, x3, x4
100c4af44:	cbz	x0, 0x100c4af7c
100c4af48:	str	x3, [sp, #0x30]
100c4af4c:	bl	0x100481360
100c4af50:	str	x0, [sp, #0x28]
100c4af54:	bl	0x100481370
100c4af58:	cbnz	x0, 0x100c4af64
100c4af5c:	ldp	x0, x1, [sp, #0x28]
100c4af60:	bl	0x100481380
100c4af64:	adrp	x0, 33655 ; 0x108fc1000
100c4af68:	add	x0, x0, #0xda8
100c4af6c:	ldr	x1, [sp, #0x28]
100c4af70:	ldur	x29, [sp, #-0x8]
100c4af74:	ldr	x30, [sp], #0x40
100c4af78:	ret
100c4af7c:	mov	x0, x3
100c4af80:	adrp	x1, 28954 ; 0x107d64000
100c4af84:	add	x1, x1, #0xfa0
100c4af88:	mov	x2, xzr
100c4af8c:	bl	0x10047bb10
100c4af90:	ldur	x29, [sp, #-0x8]
100c4af94:	ldr	x30, [sp], #0x40
100c4af98:	ret
100c4af9c:	bl	0x1000920b0
100c4afa0:	nop
100c4afa4:	str	x0, [sp, #0x8]
100c4afa8:	mov	x3, x30
100c4afac:	bl	0x10008fe50
100c4afb0:	ldr	x0, [sp, #0x8]
100c4afb4:	b	0x100c4af10
100c4afb8:	udf	#0x0
100c4afbc:	udf	#0x0

# ====== 0x100c4afc0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*TrustedWorkspace).Descriptor ======
100c4afc0:	ldr	x16, [x28, #0x10]
100c4afc4:	cmp	sp, x16
100c4afc8:	b.ls	0x100c4b020
100c4afcc:	str	x30, [sp, #-0x50]!
100c4afd0:	stur	x29, [sp, #-0x8]
100c4afd4:	sub	x29, sp, #0x8
100c4afd8:	bl	0x100c4b580
100c4afdc:	stp	x1, x0, [sp, #0x38]
100c4afe0:	str	x2, [sp, #0x30]
100c4afe4:	orr	x0, xzr, #0x8
100c4afe8:	adrp	x1, 30728 ; 0x108452000
100c4afec:	add	x1, x1, #0x500
100c4aff0:	orr	x2, xzr, #0x1
100c4aff4:	bl	0x100023230
100c4aff8:	mov	x1, #0x11
100c4affc:	str	x1, [x0]
100c4b000:	ldp	x2, x1, [sp, #0x30]
100c4b004:	mov	x3, x0
100c4b008:	orr	x4, xzr, #0x1
100c4b00c:	mov	x5, x4
100c4b010:	ldr	x0, [sp, #0x40]
100c4b014:	ldur	x29, [sp, #-0x8]
100c4b018:	ldr	x30, [sp], #0x50
100c4b01c:	ret
100c4b020:	mov	x3, x30
100c4b024:	bl	0x10008fe50
100c4b028:	b	0x100c4afc0
100c4b02c:	udf	#0x0

# ====== 0x100c4b030  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*TrustedWorkspace).GetPath ======
100c4b030:	cbz	x0, 0x100c4b03c
100c4b034:	ldp	x0, x1, [x0, #0x8]
100c4b038:	ret
100c4b03c:	mov	x0, xzr
100c4b040:	mov	x1, xzr
100c4b044:	ret
100c4b048:	udf	#0x0
100c4b04c:	udf	#0x0

# ====== 0x100c4b050  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy).Reset ======
100c4b050:	ldr	x16, [x28, #0x10]
100c4b054:	cmp	sp, x16
100c4b058:	b.ls	0x100c4b0d4
100c4b05c:	str	x30, [sp, #-0x30]!
100c4b060:	stur	x29, [sp, #-0x8]
100c4b064:	sub	x29, sp, #0x8
100c4b068:	str	wzr, [x0, #0x18]
100c4b06c:	adrp	x27, 46695 ; 0x10c2b2000
100c4b070:	ldr	w1, [x27, #0x360]
100c4b074:	cbz	w1, 0x100c4b08c
100c4b078:	ldp	x1, x2, [x0]
100c4b07c:	ldr	x3, [x0, #0x10]
100c4b080:	bl	0x100091df0
100c4b084:	stp	x1, x2, [x25]
100c4b088:	str	x3, [x25, #0x10]
100c4b08c:	stp	xzr, xzr, [x0]
100c4b090:	str	xzr, [x0, #0x10]
100c4b094:	adrp	x27, 46625 ; 0x10c26c000
100c4b098:	add	x27, x27, #0x480
100c4b09c:	ldp	x1, x2, [x27]
100c4b0a0:	cmp	x2, #0x12
100c4b0a4:	b.ls	0x100c4b0cc
100c4b0a8:	str	x1, [sp, #0x20]
100c4b0ac:	bl	0x100481360
100c4b0b0:	ldr	x1, [sp, #0x20]
100c4b0b4:	mov	x2, #0x1a70
100c4b0b8:	add	x1, x1, x2
100c4b0bc:	bl	0x100481380
100c4b0c0:	ldur	x29, [sp, #-0x8]
100c4b0c4:	ldr	x30, [sp], #0x30
100c4b0c8:	ret
100c4b0cc:	bl	0x1000920b0
100c4b0d0:	nop
100c4b0d4:	str	x0, [sp, #0x8]
100c4b0d8:	mov	x3, x30
100c4b0dc:	bl	0x10008fe50
100c4b0e0:	ldr	x0, [sp, #0x8]
100c4b0e4:	b	0x100c4b050
100c4b0e8:	udf	#0x0
100c4b0ec:	udf	#0x0

# ====== 0x100c4b0f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy).String ======
100c4b0f0:	ldr	x16, [x28, #0x10]
100c4b0f4:	cmp	sp, x16
100c4b0f8:	b.ls	0x100c4b124
100c4b0fc:	str	x30, [sp, #-0x20]!
100c4b100:	stur	x29, [sp, #-0x8]
100c4b104:	sub	x29, sp, #0x8
100c4b108:	mov	x1, x0
100c4b10c:	adrp	x0, 33539 ; 0x108f4e000
100c4b110:	add	x0, x0, #0xa68
100c4b114:	bl	0x10043bc70
100c4b118:	ldur	x29, [sp, #-0x8]
100c4b11c:	ldr	x30, [sp], #0x20
100c4b120:	ret
100c4b124:	str	x0, [sp, #0x8]
100c4b128:	mov	x3, x30
100c4b12c:	bl	0x10008fe50
100c4b130:	ldr	x0, [sp, #0x8]
100c4b134:	b	0x100c4b0f0
100c4b138:	udf	#0x0
100c4b13c:	udf	#0x0

# ====== 0x100c4b140  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy).ProtoMessage ======
100c4b140:	ret
100c4b144:	udf	#0x0
100c4b148:	udf	#0x0
100c4b14c:	udf	#0x0

# ====== 0x100c4b150  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy).ProtoReflect ======
100c4b150:	ldr	x16, [x28, #0x10]
100c4b154:	cmp	sp, x16
100c4b158:	b.ls	0x100c4b1e4
100c4b15c:	str	x30, [sp, #-0x40]!
100c4b160:	stur	x29, [sp, #-0x8]
100c4b164:	sub	x29, sp, #0x8
100c4b168:	adrp	x27, 46625 ; 0x10c26c000
100c4b16c:	add	x27, x27, #0x480
100c4b170:	ldp	x3, x4, [x27]
100c4b174:	cmp	x4, #0x12
100c4b178:	b.ls	0x100c4b1dc
100c4b17c:	mov	x4, #0x1a70
100c4b180:	add	x3, x3, x4
100c4b184:	cbz	x0, 0x100c4b1bc
100c4b188:	str	x3, [sp, #0x30]
100c4b18c:	bl	0x100481360
100c4b190:	str	x0, [sp, #0x28]
100c4b194:	bl	0x100481370
100c4b198:	cbnz	x0, 0x100c4b1a4
100c4b19c:	ldp	x0, x1, [sp, #0x28]
100c4b1a0:	bl	0x100481380
100c4b1a4:	adrp	x0, 33654 ; 0x108fc1000
100c4b1a8:	add	x0, x0, #0xda8
100c4b1ac:	ldr	x1, [sp, #0x28]
100c4b1b0:	ldur	x29, [sp, #-0x8]
100c4b1b4:	ldr	x30, [sp], #0x40
100c4b1b8:	ret
100c4b1bc:	mov	x0, x3
100c4b1c0:	adrp	x1, 28954 ; 0x107d65000
100c4b1c4:	add	x1, x1, #0x430
100c4b1c8:	mov	x2, xzr
100c4b1cc:	bl	0x10047bb10
100c4b1d0:	ldur	x29, [sp, #-0x8]
100c4b1d4:	ldr	x30, [sp], #0x40
100c4b1d8:	ret
100c4b1dc:	bl	0x1000920b0
100c4b1e0:	nop
100c4b1e4:	str	x0, [sp, #0x8]
100c4b1e8:	mov	x3, x30
100c4b1ec:	bl	0x10008fe50
100c4b1f0:	ldr	x0, [sp, #0x8]
100c4b1f4:	b	0x100c4b150
100c4b1f8:	udf	#0x0
100c4b1fc:	udf	#0x0

# ====== 0x100c4b200  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy).Descriptor ======
100c4b200:	ldr	x16, [x28, #0x10]
100c4b204:	cmp	sp, x16
100c4b208:	b.ls	0x100c4b260
100c4b20c:	str	x30, [sp, #-0x50]!
100c4b210:	stur	x29, [sp, #-0x8]
100c4b214:	sub	x29, sp, #0x8
100c4b218:	bl	0x100c4b580
100c4b21c:	stp	x1, x0, [sp, #0x38]
100c4b220:	str	x2, [sp, #0x30]
100c4b224:	orr	x0, xzr, #0x10
100c4b228:	adrp	x1, 29536 ; 0x107fab000
100c4b22c:	add	x1, x1, #0xa68
100c4b230:	orr	x2, xzr, #0x1
100c4b234:	bl	0x100023510
100c4b238:	orr	x1, xzr, #0x1
100c4b23c:	stp	x1, xzr, [x0]
100c4b240:	ldp	x2, x1, [sp, #0x30]
100c4b244:	mov	x3, x0
100c4b248:	orr	x4, xzr, #0x2
100c4b24c:	mov	x5, x4
100c4b250:	ldr	x0, [sp, #0x40]
100c4b254:	ldur	x29, [sp, #-0x8]
100c4b258:	ldr	x30, [sp], #0x50
100c4b25c:	ret
100c4b260:	mov	x3, x30
100c4b264:	bl	0x10008fe50
100c4b268:	b	0x100c4b200
100c4b26c:	udf	#0x0

# ====== 0x100c4b270  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy).GetHttp ======
100c4b270:	cbz	x0, 0x100c4b27c
100c4b274:	ldr	x0, [x0, #0x8]
100c4b278:	ret
100c4b27c:	mov	x0, xzr
100c4b280:	ret
100c4b284:	udf	#0x0
100c4b288:	udf	#0x0
100c4b28c:	udf	#0x0

# ====== 0x100c4b290  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy).XXX_OneofWrappers ======
100c4b290:	adrp	x0, 46691 ; 0x10c2ae000
100c4b294:	add	x0, x0, #0x780
100c4b298:	mov	x1, xzr
100c4b29c:	mov	x2, xzr
100c4b2a0:	ret
100c4b2a4:	udf	#0x0
100c4b2a8:	udf	#0x0
100c4b2ac:	udf	#0x0

# ====== 0x100c4b2b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy_Http).Reset ======
100c4b2b0:	ldr	x16, [x28, #0x10]
100c4b2b4:	cmp	sp, x16
100c4b2b8:	b.ls	0x100c4b340
100c4b2bc:	str	x30, [sp, #-0x30]!
100c4b2c0:	stur	x29, [sp, #-0x8]
100c4b2c4:	sub	x29, sp, #0x8
100c4b2c8:	adrp	x27, 46695 ; 0x10c2b2000
100c4b2cc:	ldr	w2, [x27, #0x360]
100c4b2d0:	cbz	w2, 0x100c4b2f0
100c4b2d4:	str	x0, [sp, #0x38]
100c4b2d8:	ldrsb	x27, [x0]
100c4b2dc:	mov	x1, x0
100c4b2e0:	adrp	x0, 32828 ; 0x108c87000
100c4b2e4:	add	x0, x0, #0x750
100c4b2e8:	bl	0x100025110
100c4b2ec:	ldr	x0, [sp, #0x38]
100c4b2f0:	stp	xzr, xzr, [x0]
100c4b2f4:	stp	xzr, xzr, [x0, #0x10]
100c4b2f8:	stp	xzr, xzr, [x0, #0x20]
100c4b2fc:	str	xzr, [x0, #0x30]
100c4b300:	adrp	x27, 46625 ; 0x10c26c000
100c4b304:	add	x27, x27, #0x480
100c4b308:	ldp	x1, x2, [x27]
100c4b30c:	cmp	x2, #0x13
100c4b310:	b.ls	0x100c4b338
100c4b314:	str	x1, [sp, #0x20]
100c4b318:	bl	0x100481360
100c4b31c:	ldr	x1, [sp, #0x20]
100c4b320:	mov	x2, #0x1be8
100c4b324:	add	x1, x1, x2
100c4b328:	bl	0x100481380
100c4b32c:	ldur	x29, [sp, #-0x8]
100c4b330:	ldr	x30, [sp], #0x30
100c4b334:	ret
100c4b338:	bl	0x1000920b0
100c4b33c:	nop
100c4b340:	str	x0, [sp, #0x8]
100c4b344:	mov	x3, x30
100c4b348:	bl	0x10008fe50
100c4b34c:	ldr	x0, [sp, #0x8]
100c4b350:	b	0x100c4b2b0
100c4b354:	udf	#0x0
100c4b358:	udf	#0x0
100c4b35c:	udf	#0x0

# ====== 0x100c4b360  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy_Http).String ======
100c4b360:	ldr	x16, [x28, #0x10]
100c4b364:	cmp	sp, x16
100c4b368:	b.ls	0x100c4b394
100c4b36c:	str	x30, [sp, #-0x20]!
100c4b370:	stur	x29, [sp, #-0x8]
100c4b374:	sub	x29, sp, #0x8
100c4b378:	mov	x1, x0
100c4b37c:	adrp	x0, 33539 ; 0x108f4e000
100c4b380:	add	x0, x0, #0xa88
100c4b384:	bl	0x10043bc70
100c4b388:	ldur	x29, [sp, #-0x8]
100c4b38c:	ldr	x30, [sp], #0x20
100c4b390:	ret
100c4b394:	str	x0, [sp, #0x8]
100c4b398:	mov	x3, x30
100c4b39c:	bl	0x10008fe50
100c4b3a0:	ldr	x0, [sp, #0x8]
100c4b3a4:	b	0x100c4b360
100c4b3a8:	udf	#0x0
100c4b3ac:	udf	#0x0

# ====== 0x100c4b3b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy_Http).ProtoMessage ======
100c4b3b0:	ret
100c4b3b4:	udf	#0x0
100c4b3b8:	udf	#0x0
100c4b3bc:	udf	#0x0

# ====== 0x100c4b3c0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy_Http).ProtoReflect ======
100c4b3c0:	ldr	x16, [x28, #0x10]
100c4b3c4:	cmp	sp, x16
100c4b3c8:	b.ls	0x100c4b454
100c4b3cc:	str	x30, [sp, #-0x40]!
100c4b3d0:	stur	x29, [sp, #-0x8]
100c4b3d4:	sub	x29, sp, #0x8
100c4b3d8:	adrp	x27, 46625 ; 0x10c26c000
100c4b3dc:	add	x27, x27, #0x480
100c4b3e0:	ldp	x3, x4, [x27]
100c4b3e4:	cmp	x4, #0x13
100c4b3e8:	b.ls	0x100c4b44c
100c4b3ec:	mov	x4, #0x1be8
100c4b3f0:	add	x3, x3, x4
100c4b3f4:	cbz	x0, 0x100c4b42c
100c4b3f8:	str	x3, [sp, #0x30]
100c4b3fc:	bl	0x100481360
100c4b400:	str	x0, [sp, #0x28]
100c4b404:	bl	0x100481370
100c4b408:	cbnz	x0, 0x100c4b414
100c4b40c:	ldp	x0, x1, [sp, #0x28]
100c4b410:	bl	0x100481380
100c4b414:	adrp	x0, 33654 ; 0x108fc1000
100c4b418:	add	x0, x0, #0xda8
100c4b41c:	ldr	x1, [sp, #0x28]
100c4b420:	ldur	x29, [sp, #-0x8]
100c4b424:	ldr	x30, [sp], #0x40
100c4b428:	ret
100c4b42c:	mov	x0, x3
100c4b430:	adrp	x1, 28954 ; 0x107d65000
100c4b434:	add	x1, x1, #0x4e8
100c4b438:	mov	x2, xzr
100c4b43c:	bl	0x10047bb10
100c4b440:	ldur	x29, [sp, #-0x8]
100c4b444:	ldr	x30, [sp], #0x40
100c4b448:	ret
100c4b44c:	bl	0x1000920b0
100c4b450:	nop
100c4b454:	str	x0, [sp, #0x8]
100c4b458:	mov	x3, x30
100c4b45c:	bl	0x10008fe50
100c4b460:	ldr	x0, [sp, #0x8]
100c4b464:	b	0x100c4b3c0
100c4b468:	udf	#0x0
100c4b46c:	udf	#0x0

# ====== 0x100c4b470  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy_Http).Descriptor ======
100c4b470:	ldr	x16, [x28, #0x10]
100c4b474:	cmp	sp, x16
100c4b478:	b.ls	0x100c4b4d4
100c4b47c:	str	x30, [sp, #-0x50]!
100c4b480:	stur	x29, [sp, #-0x8]
100c4b484:	sub	x29, sp, #0x8
100c4b488:	bl	0x100c4b580
100c4b48c:	stp	x1, x0, [sp, #0x38]
100c4b490:	str	x2, [sp, #0x30]
100c4b494:	orr	x0, xzr, #0x18
100c4b498:	adrp	x1, 29537 ; 0x107fac000
100c4b49c:	add	x1, x1, #0x878
100c4b4a0:	orr	x2, xzr, #0x1
100c4b4a4:	bl	0x100023760
100c4b4a8:	orr	x1, xzr, #0x1
100c4b4ac:	stp	x1, xzr, [x0]
100c4b4b0:	str	xzr, [x0, #0x10]
100c4b4b4:	ldp	x2, x1, [sp, #0x30]
100c4b4b8:	mov	x3, x0
100c4b4bc:	orr	x4, xzr, #0x3
100c4b4c0:	mov	x5, x4
100c4b4c4:	ldr	x0, [sp, #0x40]
100c4b4c8:	ldur	x29, [sp, #-0x8]
100c4b4cc:	ldr	x30, [sp], #0x50
100c4b4d0:	ret
100c4b4d4:	mov	x3, x30
100c4b4d8:	bl	0x10008fe50
100c4b4dc:	b	0x100c4b470

# ====== 0x100c4b4e0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy_Http).GetAddress ======
100c4b4e0:	cbz	x0, 0x100c4b4f4
100c4b4e4:	ldr	x2, [x0, #0x8]
100c4b4e8:	cbz	x2, 0x100c4b4f4
100c4b4ec:	ldp	x0, x1, [x2]
100c4b4f0:	ret
100c4b4f4:	mov	x0, xzr
100c4b4f8:	mov	x1, xzr
100c4b4fc:	ret

# ====== 0x100c4b500  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy_Http).GetCertFile ======
100c4b500:	cbz	x0, 0x100c4b514
100c4b504:	ldr	x2, [x0, #0x10]
100c4b508:	cbz	x2, 0x100c4b514
100c4b50c:	ldp	x0, x1, [x2]
100c4b510:	ret
100c4b514:	mov	x0, xzr
100c4b518:	mov	x1, xzr
100c4b51c:	ret

# ====== 0x100c4b520  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy_Http).GetUsername ======
100c4b520:	cbz	x0, 0x100c4b534
100c4b524:	ldr	x2, [x0, #0x18]
100c4b528:	cbz	x2, 0x100c4b534
100c4b52c:	ldp	x0, x1, [x2]
100c4b530:	ret
100c4b534:	mov	x0, xzr
100c4b538:	mov	x1, xzr
100c4b53c:	ret

# ====== 0x100c4b540  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy_Http).GetPassword ======
100c4b540:	cbz	x0, 0x100c4b554
100c4b544:	ldr	x2, [x0, #0x20]
100c4b548:	cbz	x2, 0x100c4b554
100c4b54c:	ldp	x0, x1, [x2]
100c4b550:	ret
100c4b554:	mov	x0, xzr
100c4b558:	mov	x1, xzr
100c4b55c:	ret

# ====== 0x100c4b560  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*UserSettings_SandboxProxy_Http).XXX_OneofWrappers ======
100c4b560:	adrp	x0, 46691 ; 0x10c2ae000
100c4b564:	add	x0, x0, #0x780
100c4b568:	mov	x1, xzr
100c4b56c:	mov	x2, xzr
100c4b570:	ret
100c4b574:	udf	#0x0
100c4b578:	udf	#0x0
100c4b57c:	udf	#0x0

# ====== 0x100c4b580  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.file_third_party_jetski_jetbox_state_pb_jetbox_state_proto_rawDescGZIP ======
100c4b580:	ldr	x16, [x28, #0x10]
100c4b584:	cmp	sp, x16
100c4b588:	b.ls	0x100c4b5e0
100c4b58c:	str	x30, [sp, #-0x20]!
100c4b590:	stur	x29, [sp, #-0x8]
100c4b594:	sub	x29, sp, #0x8
100c4b598:	nop
100c4b59c:	adrp	x3, 46694 ; 0x10c2b1000
100c4b5a0:	add	x3, x3, #0x0
100c4b5a4:	ldar	w3, [x3]
100c4b5a8:	cbnz	w3, 0x100c4b5c0
100c4b5ac:	adrp	x0, 46694 ; 0x10c2b1000
100c4b5b0:	add	x0, x0, #0x0
100c4b5b4:	adrp	x1, 33670 ; 0x108fd1000
100c4b5b8:	add	x1, x1, #0xd18
100c4b5bc:	bl	0x10009b250
100c4b5c0:	adrp	x27, 46625 ; 0x10c26c000
100c4b5c4:	add	x27, x27, #0x440
100c4b5c8:	ldp	x0, x1, [x27]
100c4b5cc:	adrp	x27, 46625 ; 0x10c26c000
100c4b5d0:	ldr	x2, [x27, #0x450]
100c4b5d4:	ldur	x29, [sp, #-0x8]
100c4b5d8:	ldr	x30, [sp], #0x20
100c4b5dc:	ret
100c4b5e0:	mov	x3, x30
100c4b5e4:	bl	0x10008fe50
100c4b5e8:	b	0x100c4b580
100c4b5ec:	udf	#0x0

# ====== 0x100c4b5f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.init.0 ======
100c4b5f0:	ldr	x16, [x28, #0x10]
100c4b5f4:	cmp	sp, x16
100c4b5f8:	b.ls	0x100c4b618
100c4b5fc:	str	x30, [sp, #-0x10]!
100c4b600:	stur	x29, [sp, #-0x8]
100c4b604:	sub	x29, sp, #0x8
100c4b608:	bl	0x100c4b630
100c4b60c:	ldur	x29, [sp, #-0x8]
100c4b610:	ldr	x30, [sp], #0x10
100c4b614:	ret
100c4b618:	mov	x3, x30
100c4b61c:	bl	0x10008fe50
100c4b620:	b	0x100c4b5f0
100c4b624:	udf	#0x0
100c4b628:	udf	#0x0
100c4b62c:	udf	#0x0

# ====== 0x100c4b630  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.file_third_party_jetski_jetbox_state_pb_jetbox_state_proto_init ======
100c4b630:	ldr	x16, [x28, #0x10]
100c4b634:	sub	x17, sp, #0x150
100c4b638:	cmp	x17, x16
100c4b63c:	b.ls	0x100c4ba84
100c4b640:	sub	x20, sp, #0x1d0
100c4b644:	stp	x29, x30, [x20, #-0x8]
100c4b648:	mov	sp, x20
100c4b64c:	sub	x29, sp, #0x8
100c4b650:	adrp	x27, 46620 ; 0x10c267000
100c4b654:	ldr	x3, [x27, #0x2a0]
100c4b658:	cbz	x3, 0x100c4b668
100c4b65c:	ldp	x29, x30, [sp, #-0x8]
100c4b660:	add	sp, sp, #0x1d0
100c4b664:	ret
100c4b668:	adrp	x27, 46625 ; 0x10c26c000
100c4b66c:	add	x27, x27, #0x480
100c4b670:	ldp	x3, x4, [x27]
100c4b674:	cmp	x4, #0x1
100c4b678:	b.ls	0x100c4ba7c
100c4b67c:	stp	xzr, xzr, [x3, #0x1a8]
100c4b680:	adrp	x27, 46695 ; 0x10c2b2000
100c4b684:	ldr	w4, [x27, #0x360]
100c4b688:	cbz	w4, 0x100c4b698
100c4b68c:	ldr	x4, [x3, #0x1a0]
100c4b690:	bl	0x100091dd0
100c4b694:	str	x4, [x25]
100c4b698:	adrp	x4, 46691 ; 0x10c2ae000
100c4b69c:	add	x4, x4, #0x780
100c4b6a0:	str	x4, [x3, #0x1a0]
100c4b6a4:	adrp	x27, 46625 ; 0x10c26c000
100c4b6a8:	add	x27, x27, #0x480
100c4b6ac:	ldp	x3, x5, [x27]
100c4b6b0:	cmp	x5, #0x2
100c4b6b4:	b.ls	0x100c4ba78
100c4b6b8:	add	x27, x3, #0x320
100c4b6bc:	stp	xzr, xzr, [x27]
100c4b6c0:	adrp	x27, 46695 ; 0x10c2b2000
100c4b6c4:	ldr	w5, [x27, #0x360]
100c4b6c8:	cbz	w5, 0x100c4b6d8
100c4b6cc:	ldr	x5, [x3, #0x318]
100c4b6d0:	bl	0x100091dd0
100c4b6d4:	str	x5, [x25]
100c4b6d8:	str	x4, [x3, #0x318]
100c4b6dc:	adrp	x27, 46625 ; 0x10c26c000
100c4b6e0:	add	x27, x27, #0x480
100c4b6e4:	ldp	x3, x5, [x27]
100c4b6e8:	cmp	x5, #0x6
100c4b6ec:	b.ls	0x100c4ba74
100c4b6f0:	add	x27, x3, #0x900
100c4b6f4:	stp	xzr, xzr, [x27]
100c4b6f8:	adrp	x27, 46695 ; 0x10c2b2000
100c4b6fc:	ldr	w5, [x27, #0x360]
100c4b700:	cbz	w5, 0x100c4b710
100c4b704:	ldr	x5, [x3, #0x8f8]
100c4b708:	bl	0x100091dd0
100c4b70c:	str	x5, [x25]
100c4b710:	str	x4, [x3, #0x8f8]
100c4b714:	adrp	x27, 46625 ; 0x10c26c000
100c4b718:	add	x27, x27, #0x480
100c4b71c:	ldp	x3, x5, [x27]
100c4b720:	cmp	x5, #0x8
100c4b724:	b.ls	0x100c4ba70
100c4b728:	add	x27, x3, #0xbf0
100c4b72c:	stp	xzr, xzr, [x27]
100c4b730:	adrp	x27, 46695 ; 0x10c2b2000
100c4b734:	ldr	w5, [x27, #0x360]
100c4b738:	cbz	w5, 0x100c4b748
100c4b73c:	ldr	x5, [x3, #0xbe8]
100c4b740:	bl	0x100091dd0
100c4b744:	str	x5, [x25]
100c4b748:	str	x4, [x3, #0xbe8]
100c4b74c:	adrp	x27, 46625 ; 0x10c26c000
100c4b750:	add	x27, x27, #0x480
100c4b754:	ldp	x3, x5, [x27]
100c4b758:	cmp	x5, #0x9
100c4b75c:	b.ls	0x100c4ba6c
100c4b760:	add	x27, x3, #0xd68
100c4b764:	stp	xzr, xzr, [x27]
100c4b768:	adrp	x27, 46695 ; 0x10c2b2000
100c4b76c:	ldr	w5, [x27, #0x360]
100c4b770:	cbz	w5, 0x100c4b780
100c4b774:	ldr	x5, [x3, #0xd60]
100c4b778:	bl	0x100091dd0
100c4b77c:	str	x5, [x25]
100c4b780:	str	x4, [x3, #0xd60]
100c4b784:	adrp	x27, 46625 ; 0x10c26c000
100c4b788:	add	x27, x27, #0x480
100c4b78c:	ldp	x3, x5, [x27]
100c4b790:	cmp	x5, #0xa
100c4b794:	b.ls	0x100c4ba68
100c4b798:	add	x27, x3, #0xee0
100c4b79c:	stp	xzr, xzr, [x27]
100c4b7a0:	adrp	x27, 46695 ; 0x10c2b2000
100c4b7a4:	ldr	w5, [x27, #0x360]
100c4b7a8:	cbz	w5, 0x100c4b7b8
100c4b7ac:	ldr	x5, [x3, #0xed8]
100c4b7b0:	bl	0x100091dd0
100c4b7b4:	str	x5, [x25]
100c4b7b8:	str	x4, [x3, #0xed8]
100c4b7bc:	adrp	x27, 46625 ; 0x10c26c000
100c4b7c0:	add	x27, x27, #0x480
100c4b7c4:	ldp	x3, x5, [x27]
100c4b7c8:	cmp	x5, #0xb
100c4b7cc:	b.ls	0x100c4ba64
100c4b7d0:	add	x27, x3, #0xfff
100c4b7d4:	add	x27, x27, #0x59
100c4b7d8:	stp	xzr, xzr, [x27]
100c4b7dc:	adrp	x27, 46695 ; 0x10c2b2000
100c4b7e0:	ldr	w5, [x27, #0x360]
100c4b7e4:	cbz	w5, 0x100c4b7f4
100c4b7e8:	ldr	x5, [x3, #0x1050]
100c4b7ec:	bl	0x100091dd0
100c4b7f0:	str	x5, [x25]
100c4b7f4:	str	x4, [x3, #0x1050]
100c4b7f8:	adrp	x27, 46625 ; 0x10c26c000
100c4b7fc:	add	x27, x27, #0x480
100c4b800:	ldp	x3, x5, [x27]
100c4b804:	cmp	x5, #0xd
100c4b808:	b.ls	0x100c4ba60
100c4b80c:	add	x27, x3, #0xfff
100c4b810:	add	x27, x27, #0x349
100c4b814:	stp	xzr, xzr, [x27]
100c4b818:	adrp	x27, 46695 ; 0x10c2b2000
100c4b81c:	ldr	w5, [x27, #0x360]
100c4b820:	cbz	w5, 0x100c4b830
100c4b824:	ldr	x5, [x3, #0x1340]
100c4b828:	bl	0x100091dd0
100c4b82c:	str	x5, [x25]
100c4b830:	str	x4, [x3, #0x1340]
100c4b834:	adrp	x27, 46625 ; 0x10c26c000
100c4b838:	add	x27, x27, #0x480
100c4b83c:	ldp	x3, x5, [x27]
100c4b840:	cmp	x5, #0x12
100c4b844:	b.ls	0x100c4ba5c
100c4b848:	add	x27, x3, #0xfff
100c4b84c:	add	x27, x27, #0xaa1
100c4b850:	stp	xzr, xzr, [x27]
100c4b854:	adrp	x27, 46695 ; 0x10c2b2000
100c4b858:	ldr	w5, [x27, #0x360]
100c4b85c:	cbz	w5, 0x100c4b86c
100c4b860:	ldr	x5, [x3, #0x1a98]
100c4b864:	bl	0x100091dd0
100c4b868:	str	x5, [x25]
100c4b86c:	str	x4, [x3, #0x1a98]
100c4b870:	adrp	x27, 46625 ; 0x10c26c000
100c4b874:	add	x27, x27, #0x480
100c4b878:	ldp	x3, x5, [x27]
100c4b87c:	cmp	x5, #0x13
100c4b880:	b.ls	0x100c4ba58
100c4b884:	add	x27, x3, #0xfff
100c4b888:	add	x27, x27, #0xc19
100c4b88c:	stp	xzr, xzr, [x27]
100c4b890:	adrp	x27, 46695 ; 0x10c2b2000
100c4b894:	ldr	w5, [x27, #0x360]
100c4b898:	cbz	w5, 0x100c4b8a8
100c4b89c:	ldr	x5, [x3, #0x1c10]
100c4b8a0:	bl	0x100091dd0
100c4b8a4:	str	x5, [x25]
100c4b8a8:	str	x4, [x3, #0x1c10]
100c4b8ac:	adrp	x0, 33665 ; 0x108fcc000
100c4b8b0:	add	x0, x0, #0x2d0
100c4b8b4:	ldrsb	x27, [x0]
100c4b8b8:	cmp	x0, x0
100c4b8bc:	b.ne	0x100c4ba44
100c4b8c0:	adrp	x0, 30938 ; 0x108525000
100c4b8c4:	add	x0, x0, #0x298
100c4b8c8:	bl	0x1000e6b60
100c4b8cc:	add	x2, sp, #0xe8
100c4b8d0:	adrp	x3, 12318 ; 0x103c69000
100c4b8d4:	add	x3, x3, #0x620
100c4b8d8:	orr	x24, xzr, #0x3
100c4b8dc:	ldp	q16, q17, [x3], #0x20
100c4b8e0:	stp	q16, q17, [x2], #0x20
100c4b8e4:	ldp	q16, q17, [x3], #0x20
100c4b8e8:	stp	q16, q17, [x2], #0x20
100c4b8ec:	sub	x24, x24, #0x1
100c4b8f0:	cbnz	x24, 0x100c4b8dc
100c4b8f4:	ldp	q16, q17, [x3]
100c4b8f8:	stp	q16, q17, [x2]
100c4b8fc:	stp	x0, x1, [sp, #0xe8]
100c4b900:	adrp	x1, 11067 ; 0x103786000
100c4b904:	add	x1, x1, #0x9ef
100c4b908:	neg	x1, x1
100c4b90c:	mov	x2, #0x3302
100c4b910:	cmp	x1, x2
100c4b914:	b.lo	0x100c4ba40
100c4b918:	adrp	x0, 11067 ; 0x103786000
100c4b91c:	add	x0, x0, #0x9ef
100c4b920:	mov	x1, #0x3302
100c4b924:	stp	x0, x1, [sp, #0xf8]
100c4b928:	str	x1, [sp, #0x108]
100c4b92c:	adrp	x27, 46382 ; 0x10c179000
100c4b930:	add	x27, x27, #0x5f0
100c4b934:	ldp	x0, x1, [x27]
100c4b938:	adrp	x27, 46382 ; 0x10c179000
100c4b93c:	ldr	x2, [x27, #0x600]
100c4b940:	stp	x0, x1, [sp, #0x140]
100c4b944:	str	x2, [sp, #0x150]
100c4b948:	adrp	x27, 46382 ; 0x10c179000
100c4b94c:	add	x27, x27, #0x610
100c4b950:	ldp	x0, x1, [x27]
100c4b954:	adrp	x27, 46382 ; 0x10c179000
100c4b958:	ldr	x2, [x27, #0x620]
100c4b95c:	stp	x0, x1, [sp, #0x158]
100c4b960:	str	x2, [sp, #0x168]
100c4b964:	adrp	x27, 46625 ; 0x10c26c000
100c4b968:	add	x27, x27, #0x460
100c4b96c:	ldp	x0, x1, [x27]
100c4b970:	adrp	x27, 46625 ; 0x10c26c000
100c4b974:	ldr	x2, [x27, #0x470]
100c4b978:	stp	x0, x1, [sp, #0x170]
100c4b97c:	str	x2, [sp, #0x180]
100c4b980:	adrp	x27, 46625 ; 0x10c26c000
100c4b984:	add	x27, x27, #0x480
100c4b988:	ldp	x0, x1, [x27]
100c4b98c:	adrp	x27, 46625 ; 0x10c26c000
100c4b990:	ldr	x2, [x27, #0x490]
100c4b994:	stp	x0, x1, [sp, #0x188]
100c4b998:	str	x2, [sp, #0x198]
100c4b99c:	add	x0, sp, #0x8
100c4b9a0:	add	x1, sp, #0xe8
100c4b9a4:	orr	x24, xzr, #0x3
100c4b9a8:	ldp	q16, q17, [x1], #0x20
100c4b9ac:	stp	q16, q17, [x0], #0x20
100c4b9b0:	ldp	q16, q17, [x1], #0x20
100c4b9b4:	stp	q16, q17, [x0], #0x20
100c4b9b8:	sub	x24, x24, #0x1
100c4b9bc:	cbnz	x24, 0x100c4b9a8
100c4b9c0:	ldp	q16, q17, [x1]
100c4b9c4:	stp	q16, q17, [x0]
100c4b9c8:	bl	0x1004914f0
100c4b9cc:	adrp	x27, 46620 ; 0x10c267000
100c4b9d0:	str	x0, [x27, #0x2a0]
100c4b9d4:	adrp	x27, 46695 ; 0x10c2b2000
100c4b9d8:	ldr	w0, [x27, #0x360]
100c4b9dc:	cbz	w0, 0x100c4ba04
100c4b9e0:	adrp	x27, 46620 ; 0x10c267000
100c4b9e4:	ldr	x0, [x27, #0x2a8]
100c4b9e8:	adrp	x27, 46382 ; 0x10c179000
100c4b9ec:	ldr	x2, [x27, #0x5f0]
100c4b9f0:	adrp	x27, 46382 ; 0x10c179000
100c4b9f4:	ldr	x3, [x27, #0x610]
100c4b9f8:	bl	0x100091e00
100c4b9fc:	stp	x1, x0, [x25]
100c4ba00:	stp	x2, x3, [x25, #0x10]
100c4ba04:	adrp	x27, 46620 ; 0x10c267000
100c4ba08:	str	x1, [x27, #0x2a8]
100c4ba0c:	adrp	x27, 46382 ; 0x10c179000
100c4ba10:	str	xzr, [x27, #0x600]
100c4ba14:	adrp	x27, 46382 ; 0x10c179000
100c4ba18:	add	x27, x27, #0x5f0
100c4ba1c:	stp	xzr, xzr, [x27]
100c4ba20:	adrp	x27, 46382 ; 0x10c179000
100c4ba24:	str	xzr, [x27, #0x620]
100c4ba28:	adrp	x27, 46382 ; 0x10c179000
100c4ba2c:	add	x27, x27, #0x610
100c4ba30:	stp	xzr, xzr, [x27]
100c4ba34:	ldp	x29, x30, [sp, #-0x8]
100c4ba38:	add	sp, sp, #0x1d0
100c4ba3c:	ret
100c4ba40:	bl	0x10007d6f0
100c4ba44:	adrp	x1, 29216 ; 0x107e6b000
100c4ba48:	add	x1, x1, #0xe68
100c4ba4c:	adrp	x2, 33226 ; 0x108e15000
100c4ba50:	add	x2, x2, #0x658
100c4ba54:	bl	0x10001d830
100c4ba58:	bl	0x1000920b0
100c4ba5c:	bl	0x1000920b0
100c4ba60:	bl	0x1000920b0
100c4ba64:	bl	0x1000920b0
100c4ba68:	bl	0x1000920b0
100c4ba6c:	bl	0x1000920b0
100c4ba70:	bl	0x1000920b0
100c4ba74:	bl	0x1000920b0
100c4ba78:	bl	0x1000920b0
100c4ba7c:	bl	0x1000920b0
100c4ba80:	nop
100c4ba84:	mov	x3, x30
100c4ba88:	bl	0x10008fe50
100c4ba8c:	b	0x100c4b630

# ====== 0x100c4ba90  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.file_third_party_jetski_jetbox_state_pb_jetbox_state_proto_rawDescGZIP.func1 ======
100c4ba90:	ldr	x16, [x28, #0x10]
100c4ba94:	cmp	sp, x16
100c4ba98:	b.ls	0x100c4bb18
100c4ba9c:	str	x30, [sp, #-0x30]!
100c4baa0:	stur	x29, [sp, #-0x8]
100c4baa4:	sub	x29, sp, #0x8
100c4baa8:	adrp	x0, 11067 ; 0x103786000
100c4baac:	add	x0, x0, #0x9ef
100c4bab0:	neg	x3, x0
100c4bab4:	mov	x4, #0x3302
100c4bab8:	cmp	x3, x4
100c4babc:	b.lo	0x100c4bb10
100c4bac0:	adrp	x0, 11067 ; 0x103786000
100c4bac4:	add	x0, x0, #0x9ef
100c4bac8:	mov	x1, #0x3302
100c4bacc:	mov	x2, x1
100c4bad0:	bl	0x10046d920
100c4bad4:	adrp	x27, 46625 ; 0x10c26c000
100c4bad8:	add	x27, x27, #0x448
100c4badc:	stp	x1, x2, [x27]
100c4bae0:	adrp	x27, 46695 ; 0x10c2b2000
100c4bae4:	ldr	w3, [x27, #0x360]
100c4bae8:	cbz	w3, 0x100c4bafc
100c4baec:	adrp	x27, 46625 ; 0x10c26c000
100c4baf0:	ldr	x1, [x27, #0x440]
100c4baf4:	bl	0x100091de0
100c4baf8:	stp	x0, x1, [x25]
100c4bafc:	adrp	x27, 46625 ; 0x10c26c000
100c4bb00:	str	x0, [x27, #0x440]
100c4bb04:	ldur	x29, [sp, #-0x8]
100c4bb08:	ldr	x30, [sp], #0x30
100c4bb0c:	ret
100c4bb10:	bl	0x10007d6f0
100c4bb14:	nop
100c4bb18:	mov	x3, x30
100c4bb1c:	bl	0x10008fe50
100c4bb20:	b	0x100c4ba90
100c4bb24:	udf	#0x0
100c4bb28:	udf	#0x0
100c4bb2c:	udf	#0x0

# ====== 0x100c4bb30  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.init ======
100c4bb30:	ldr	x16, [x28, #0x10]
100c4bb34:	cmp	sp, x16
100c4bb38:	b.ls	0x100c4cd38
100c4bb3c:	str	x30, [sp, #-0x40]!
100c4bb40:	stur	x29, [sp, #-0x8]
100c4bb44:	sub	x29, sp, #0x8
100c4bb48:	bl	0x1000876c0
100c4bb4c:	str	x0, [sp, #0x30]
100c4bb50:	mov	x1, x0
100c4bb54:	mov	x2, xzr
100c4bb58:	adrp	x0, 29949 ; 0x108148000
100c4bb5c:	add	x0, x0, #0x8f8
100c4bb60:	bl	0x100009690
100c4bb64:	mov	x1, #0x25
100c4bb68:	str	x1, [x0, #0x8]
100c4bb6c:	adrp	x27, 46695 ; 0x10c2b2000
100c4bb70:	ldr	w1, [x27, #0x360]
100c4bb74:	cbz	w1, 0x100c4bb84
100c4bb78:	ldr	x3, [x0]
100c4bb7c:	bl	0x100091dd0
100c4bb80:	str	x3, [x25]
100c4bb84:	adrp	x3, 10370 ; 0x1034cd000
100c4bb88:	add	x3, x3, #0x416
100c4bb8c:	str	x3, [x0]
100c4bb90:	adrp	x0, 29949 ; 0x108148000
100c4bb94:	add	x0, x0, #0x8f8
100c4bb98:	ldr	x1, [sp, #0x30]
100c4bb9c:	orr	x2, xzr, #0x1
100c4bba0:	bl	0x100009690
100c4bba4:	mov	x3, #0x29
100c4bba8:	str	x3, [x0, #0x8]
100c4bbac:	adrp	x27, 46695 ; 0x10c2b2000
100c4bbb0:	ldr	w3, [x27, #0x360]
100c4bbb4:	cbz	w3, 0x100c4bbc4
100c4bbb8:	ldr	x3, [x0]
100c4bbbc:	bl	0x100091dd0
100c4bbc0:	str	x3, [x25]
100c4bbc4:	adrp	x3, 10395 ; 0x1034e6000
100c4bbc8:	add	x3, x3, #0x5d3
100c4bbcc:	str	x3, [x0]
100c4bbd0:	adrp	x0, 29949 ; 0x108148000
100c4bbd4:	add	x0, x0, #0x8f8
100c4bbd8:	ldr	x1, [sp, #0x30]
100c4bbdc:	orr	x2, xzr, #0x2
100c4bbe0:	bl	0x100009690
100c4bbe4:	mov	x3, #0x24
100c4bbe8:	str	x3, [x0, #0x8]
100c4bbec:	adrp	x27, 46695 ; 0x10c2b2000
100c4bbf0:	ldr	w3, [x27, #0x360]
100c4bbf4:	cbz	w3, 0x100c4bc04
100c4bbf8:	ldr	x3, [x0]
100c4bbfc:	bl	0x100091dd0
100c4bc00:	str	x3, [x25]
100c4bc04:	adrp	x3, 10363 ; 0x1034c6000
100c4bc08:	add	x3, x3, #0x514
100c4bc0c:	str	x3, [x0]
100c4bc10:	adrp	x0, 29949 ; 0x108148000
100c4bc14:	add	x0, x0, #0x8f8
100c4bc18:	ldr	x1, [sp, #0x30]
100c4bc1c:	orr	x2, xzr, #0x3
100c4bc20:	bl	0x100009690
100c4bc24:	mov	x3, #0x2d
100c4bc28:	str	x3, [x0, #0x8]
100c4bc2c:	adrp	x27, 46695 ; 0x10c2b2000
100c4bc30:	ldr	w3, [x27, #0x360]
100c4bc34:	cbz	w3, 0x100c4bc44
100c4bc38:	ldr	x3, [x0]
100c4bc3c:	bl	0x100091dd0
100c4bc40:	str	x3, [x25]
100c4bc44:	adrp	x3, 10417 ; 0x1034fc000
100c4bc48:	add	x3, x3, #0x94f
100c4bc4c:	str	x3, [x0]
100c4bc50:	adrp	x0, 29949 ; 0x108148000
100c4bc54:	add	x0, x0, #0x8f8
100c4bc58:	ldr	x1, [sp, #0x30]
100c4bc5c:	orr	x2, xzr, #0x4
100c4bc60:	bl	0x100009690
100c4bc64:	mov	x3, #0x27
100c4bc68:	str	x3, [x0, #0x8]
100c4bc6c:	adrp	x27, 46695 ; 0x10c2b2000
100c4bc70:	ldr	w3, [x27, #0x360]
100c4bc74:	cbnz	w3, 0x100c4bc80
100c4bc78:	ldr	x3, [sp, #0x30]
100c4bc7c:	b	0x100c4bc9c
100c4bc80:	adrp	x27, 46612 ; 0x10c25f000
100c4bc84:	ldr	x1, [x27, #0x700]
100c4bc88:	ldr	x2, [x0]
100c4bc8c:	bl	0x100091df0
100c4bc90:	ldr	x3, [sp, #0x30]
100c4bc94:	stp	x2, x3, [x25]
100c4bc98:	str	x1, [x25, #0x10]
100c4bc9c:	adrp	x1, 10383 ; 0x1034da000
100c4bca0:	add	x1, x1, #0x236
100c4bca4:	str	x1, [x0]
100c4bca8:	adrp	x27, 46612 ; 0x10c25f000
100c4bcac:	str	x3, [x27, #0x700]
100c4bcb0:	bl	0x1000876c0
100c4bcb4:	str	x0, [sp, #0x28]
100c4bcb8:	mov	x1, x0
100c4bcbc:	adrp	x2, 10370 ; 0x1034cd000
100c4bcc0:	add	x2, x2, #0x416
100c4bcc4:	mov	x3, #0x25
100c4bcc8:	adrp	x0, 29975 ; 0x108162000
100c4bccc:	add	x0, x0, #0xca8
100c4bcd0:	bl	0x10000ad40
100c4bcd4:	str	wzr, [x0]
100c4bcd8:	adrp	x0, 29975 ; 0x108162000
100c4bcdc:	add	x0, x0, #0xca8
100c4bce0:	ldr	x1, [sp, #0x28]
100c4bce4:	adrp	x2, 10395 ; 0x1034e6000
100c4bce8:	add	x2, x2, #0x5d3
100c4bcec:	mov	x3, #0x29
100c4bcf0:	bl	0x10000ad40
100c4bcf4:	orr	x1, xzr, #0x1
100c4bcf8:	str	w1, [x0]
100c4bcfc:	adrp	x0, 29975 ; 0x108162000
100c4bd00:	add	x0, x0, #0xca8
100c4bd04:	ldr	x1, [sp, #0x28]
100c4bd08:	adrp	x2, 10363 ; 0x1034c6000
100c4bd0c:	add	x2, x2, #0x514
100c4bd10:	mov	x3, #0x24
100c4bd14:	bl	0x10000ad40
100c4bd18:	orr	x1, xzr, #0x2
100c4bd1c:	str	w1, [x0]
100c4bd20:	adrp	x0, 29975 ; 0x108162000
100c4bd24:	add	x0, x0, #0xca8
100c4bd28:	ldr	x1, [sp, #0x28]
100c4bd2c:	adrp	x2, 10417 ; 0x1034fc000
100c4bd30:	add	x2, x2, #0x94f
100c4bd34:	mov	x3, #0x2d
100c4bd38:	bl	0x10000ad40
100c4bd3c:	orr	x1, xzr, #0x3
100c4bd40:	str	w1, [x0]
100c4bd44:	adrp	x0, 29975 ; 0x108162000
100c4bd48:	add	x0, x0, #0xca8
100c4bd4c:	ldr	x1, [sp, #0x28]
100c4bd50:	adrp	x2, 10383 ; 0x1034da000
100c4bd54:	add	x2, x2, #0x236
100c4bd58:	mov	x3, #0x27
100c4bd5c:	bl	0x10000ad40
100c4bd60:	orr	x1, xzr, #0x4
100c4bd64:	str	w1, [x0]
100c4bd68:	adrp	x27, 46695 ; 0x10c2b2000
100c4bd6c:	ldr	w0, [x27, #0x360]
100c4bd70:	cbnz	w0, 0x100c4bd7c
100c4bd74:	ldr	x1, [sp, #0x28]
100c4bd78:	b	0x100c4bd90
100c4bd7c:	adrp	x27, 46612 ; 0x10c25f000
100c4bd80:	ldr	x0, [x27, #0x708]
100c4bd84:	bl	0x100091de0
100c4bd88:	ldr	x1, [sp, #0x28]
100c4bd8c:	stp	x1, x0, [x25]
100c4bd90:	adrp	x27, 46612 ; 0x10c25f000
100c4bd94:	str	x1, [x27, #0x708]
100c4bd98:	bl	0x1000876c0
100c4bd9c:	str	x0, [sp, #0x30]
100c4bda0:	mov	x1, x0
100c4bda4:	mov	x2, xzr
100c4bda8:	adrp	x0, 29949 ; 0x108148000
100c4bdac:	add	x0, x0, #0x8f8
100c4bdb0:	bl	0x100009690
100c4bdb4:	mov	x1, #0x1d
100c4bdb8:	str	x1, [x0, #0x8]
100c4bdbc:	adrp	x27, 46695 ; 0x10c2b2000
100c4bdc0:	ldr	w1, [x27, #0x360]
100c4bdc4:	cbz	w1, 0x100c4bdd4
100c4bdc8:	ldr	x3, [x0]
100c4bdcc:	bl	0x100091dd0
100c4bdd0:	str	x3, [x25]
100c4bdd4:	adrp	x3, 10305 ; 0x10348c000
100c4bdd8:	add	x3, x3, #0x884
100c4bddc:	str	x3, [x0]
100c4bde0:	adrp	x0, 29949 ; 0x108148000
100c4bde4:	add	x0, x0, #0x8f8
100c4bde8:	ldr	x1, [sp, #0x30]
100c4bdec:	orr	x2, xzr, #0x1
100c4bdf0:	bl	0x100009690
100c4bdf4:	mov	x3, #0x17
100c4bdf8:	str	x3, [x0, #0x8]
100c4bdfc:	adrp	x27, 46695 ; 0x10c2b2000
100c4be00:	ldr	w3, [x27, #0x360]
100c4be04:	cbz	w3, 0x100c4be14
100c4be08:	ldr	x3, [x0]
100c4be0c:	bl	0x100091dd0
100c4be10:	str	x3, [x25]
100c4be14:	adrp	x3, 10234 ; 0x103445000
100c4be18:	add	x3, x3, #0x389
100c4be1c:	str	x3, [x0]
100c4be20:	adrp	x0, 29949 ; 0x108148000
100c4be24:	add	x0, x0, #0x8f8
100c4be28:	ldr	x1, [sp, #0x30]
100c4be2c:	orr	x2, xzr, #0x2
100c4be30:	bl	0x100009690
100c4be34:	mov	x3, #0x25
100c4be38:	str	x3, [x0, #0x8]
100c4be3c:	adrp	x27, 46695 ; 0x10c2b2000
100c4be40:	ldr	w3, [x27, #0x360]
100c4be44:	cbz	w3, 0x100c4be54
100c4be48:	ldr	x3, [x0]
100c4be4c:	bl	0x100091dd0
100c4be50:	str	x3, [x25]
100c4be54:	adrp	x3, 10370 ; 0x1034cd000
100c4be58:	add	x3, x3, #0x43b
100c4be5c:	str	x3, [x0]
100c4be60:	adrp	x0, 29949 ; 0x108148000
100c4be64:	add	x0, x0, #0x8f8
100c4be68:	ldr	x1, [sp, #0x30]
100c4be6c:	orr	x2, xzr, #0x3
100c4be70:	bl	0x100009690
100c4be74:	mov	x3, #0x2b
100c4be78:	str	x3, [x0, #0x8]
100c4be7c:	adrp	x27, 46695 ; 0x10c2b2000
100c4be80:	ldr	w3, [x27, #0x360]
100c4be84:	cbz	w3, 0x100c4be94
100c4be88:	ldr	x3, [x0]
100c4be8c:	bl	0x100091dd0
100c4be90:	str	x3, [x25]
100c4be94:	adrp	x3, 10407 ; 0x1034f2000
100c4be98:	add	x3, x3, #0xa7
100c4be9c:	str	x3, [x0]
100c4bea0:	adrp	x0, 29949 ; 0x108148000
100c4bea4:	add	x0, x0, #0x8f8
100c4bea8:	ldr	x1, [sp, #0x30]
100c4beac:	orr	x2, xzr, #0x4
100c4beb0:	bl	0x100009690
100c4beb4:	mov	x3, #0x31
100c4beb8:	str	x3, [x0, #0x8]
100c4bebc:	adrp	x27, 46695 ; 0x10c2b2000
100c4bec0:	ldr	w3, [x27, #0x360]
100c4bec4:	cbnz	w3, 0x100c4bed0
100c4bec8:	ldr	x3, [sp, #0x30]
100c4becc:	b	0x100c4beec
100c4bed0:	adrp	x27, 46612 ; 0x10c25f000
100c4bed4:	ldr	x1, [x27, #0x710]
100c4bed8:	ldr	x2, [x0]
100c4bedc:	bl	0x100091df0
100c4bee0:	ldr	x3, [sp, #0x30]
100c4bee4:	stp	x2, x3, [x25]
100c4bee8:	str	x1, [x25, #0x10]
100c4beec:	adrp	x1, 10437 ; 0x103510000
100c4bef0:	add	x1, x1, #0x67
100c4bef4:	str	x1, [x0]
100c4bef8:	adrp	x27, 46612 ; 0x10c25f000
100c4befc:	str	x3, [x27, #0x710]
100c4bf00:	bl	0x1000876c0
100c4bf04:	str	x0, [sp, #0x28]
100c4bf08:	mov	x1, x0
100c4bf0c:	adrp	x2, 10305 ; 0x10348c000
100c4bf10:	add	x2, x2, #0x884
100c4bf14:	mov	x3, #0x1d
100c4bf18:	adrp	x0, 29975 ; 0x108162000
100c4bf1c:	add	x0, x0, #0xca8
100c4bf20:	bl	0x10000ad40
100c4bf24:	str	wzr, [x0]
100c4bf28:	adrp	x0, 29975 ; 0x108162000
100c4bf2c:	add	x0, x0, #0xca8
100c4bf30:	ldr	x1, [sp, #0x28]
100c4bf34:	adrp	x2, 10234 ; 0x103445000
100c4bf38:	add	x2, x2, #0x389
100c4bf3c:	mov	x3, #0x17
100c4bf40:	bl	0x10000ad40
100c4bf44:	orr	x1, xzr, #0x1
100c4bf48:	str	w1, [x0]
100c4bf4c:	adrp	x0, 29975 ; 0x108162000
100c4bf50:	add	x0, x0, #0xca8
100c4bf54:	ldr	x1, [sp, #0x28]
100c4bf58:	adrp	x2, 10370 ; 0x1034cd000
100c4bf5c:	add	x2, x2, #0x43b
100c4bf60:	mov	x3, #0x25
100c4bf64:	bl	0x10000ad40
100c4bf68:	orr	x1, xzr, #0x2
100c4bf6c:	str	w1, [x0]
100c4bf70:	adrp	x0, 29975 ; 0x108162000
100c4bf74:	add	x0, x0, #0xca8
100c4bf78:	ldr	x1, [sp, #0x28]
100c4bf7c:	adrp	x2, 10407 ; 0x1034f2000
100c4bf80:	add	x2, x2, #0xa7
100c4bf84:	mov	x3, #0x2b
100c4bf88:	bl	0x10000ad40
100c4bf8c:	orr	x1, xzr, #0x3
100c4bf90:	str	w1, [x0]
100c4bf94:	adrp	x0, 29975 ; 0x108162000
100c4bf98:	add	x0, x0, #0xca8
100c4bf9c:	ldr	x1, [sp, #0x28]
100c4bfa0:	adrp	x2, 10437 ; 0x103510000
100c4bfa4:	add	x2, x2, #0x67
100c4bfa8:	mov	x3, #0x31
100c4bfac:	bl	0x10000ad40
100c4bfb0:	orr	x1, xzr, #0x4
100c4bfb4:	str	w1, [x0]
100c4bfb8:	adrp	x27, 46695 ; 0x10c2b2000
100c4bfbc:	ldr	w0, [x27, #0x360]
100c4bfc0:	cbnz	w0, 0x100c4bfcc
100c4bfc4:	ldr	x1, [sp, #0x28]
100c4bfc8:	b	0x100c4bfe0
100c4bfcc:	adrp	x27, 46612 ; 0x10c25f000
100c4bfd0:	ldr	x0, [x27, #0x718]
100c4bfd4:	bl	0x100091de0
100c4bfd8:	ldr	x1, [sp, #0x28]
100c4bfdc:	stp	x1, x0, [x25]
100c4bfe0:	adrp	x27, 46612 ; 0x10c25f000
100c4bfe4:	str	x1, [x27, #0x718]
100c4bfe8:	bl	0x1000876c0
100c4bfec:	str	x0, [sp, #0x30]
100c4bff0:	mov	x1, x0
100c4bff4:	mov	x2, xzr
100c4bff8:	adrp	x0, 29949 ; 0x108148000
100c4bffc:	add	x0, x0, #0x8f8
100c4c000:	bl	0x100009690
100c4c004:	mov	x1, #0x16
100c4c008:	str	x1, [x0, #0x8]
100c4c00c:	adrp	x27, 46694 ; 0x10c2b2000
100c4c010:	ldr	w1, [x27, #0x360]
100c4c014:	cbz	w1, 0x100c4c024
100c4c018:	ldr	x3, [x0]
100c4c01c:	bl	0x100091dd0
100c4c020:	str	x3, [x25]
100c4c024:	adrp	x3, 10214 ; 0x103432000
100c4c028:	add	x3, x3, #0x755
100c4c02c:	str	x3, [x0]
100c4c030:	adrp	x0, 29948 ; 0x108148000
100c4c034:	add	x0, x0, #0x8f8
100c4c038:	ldr	x1, [sp, #0x30]
100c4c03c:	orr	x2, xzr, #0x1
100c4c040:	bl	0x100009690
100c4c044:	orr	x3, xzr, #0xf
100c4c048:	str	x3, [x0, #0x8]
100c4c04c:	adrp	x27, 46694 ; 0x10c2b2000
100c4c050:	ldr	w3, [x27, #0x360]
100c4c054:	cbz	w3, 0x100c4c064
100c4c058:	ldr	x3, [x0]
100c4c05c:	bl	0x100091dd0
100c4c060:	str	x3, [x25]
100c4c064:	adrp	x3, 10088 ; 0x1033b4000
100c4c068:	add	x3, x3, #0xb6d
100c4c06c:	str	x3, [x0]
100c4c070:	adrp	x0, 29948 ; 0x108148000
100c4c074:	add	x0, x0, #0x8f8
100c4c078:	ldr	x1, [sp, #0x30]
100c4c07c:	orr	x2, xzr, #0x2
100c4c080:	bl	0x100009690
100c4c084:	orr	x3, xzr, #0x10
100c4c088:	str	x3, [x0, #0x8]
100c4c08c:	adrp	x27, 46694 ; 0x10c2b2000
100c4c090:	ldr	w3, [x27, #0x360]
100c4c094:	cbz	w3, 0x100c4c0a4
100c4c098:	ldr	x3, [x0]
100c4c09c:	bl	0x100091dd0
100c4c0a0:	str	x3, [x25]
100c4c0a4:	adrp	x3, 10108 ; 0x1033c8000
100c4c0a8:	add	x3, x3, #0xc83
100c4c0ac:	str	x3, [x0]
100c4c0b0:	adrp	x0, 29948 ; 0x108148000
100c4c0b4:	add	x0, x0, #0x8f8
100c4c0b8:	ldr	x1, [sp, #0x30]
100c4c0bc:	orr	x2, xzr, #0x3
100c4c0c0:	bl	0x100009690
100c4c0c4:	mov	x3, #0x12
100c4c0c8:	str	x3, [x0, #0x8]
100c4c0cc:	adrp	x27, 46694 ; 0x10c2b2000
100c4c0d0:	ldr	w3, [x27, #0x360]
100c4c0d4:	cbnz	w3, 0x100c4c0e0
100c4c0d8:	ldr	x3, [sp, #0x30]
100c4c0dc:	b	0x100c4c0fc
100c4c0e0:	adrp	x27, 46611 ; 0x10c25f000
100c4c0e4:	ldr	x1, [x27, #0x720]
100c4c0e8:	ldr	x2, [x0]
100c4c0ec:	bl	0x100091df0
100c4c0f0:	ldr	x3, [sp, #0x30]
100c4c0f4:	stp	x2, x3, [x25]
100c4c0f8:	str	x1, [x25, #0x10]
100c4c0fc:	adrp	x1, 10145 ; 0x1033ed000
100c4c100:	add	x1, x1, #0x2d
100c4c104:	str	x1, [x0]
100c4c108:	adrp	x27, 46611 ; 0x10c25f000
100c4c10c:	str	x3, [x27, #0x720]
100c4c110:	bl	0x1000876c0
100c4c114:	str	x0, [sp, #0x28]
100c4c118:	mov	x1, x0
100c4c11c:	adrp	x2, 10214 ; 0x103432000
100c4c120:	add	x2, x2, #0x755
100c4c124:	mov	x3, #0x16
100c4c128:	adrp	x0, 29974 ; 0x108162000
100c4c12c:	add	x0, x0, #0xca8
100c4c130:	bl	0x10000ad40
100c4c134:	str	wzr, [x0]
100c4c138:	adrp	x0, 29974 ; 0x108162000
100c4c13c:	add	x0, x0, #0xca8
100c4c140:	ldr	x1, [sp, #0x28]
100c4c144:	adrp	x2, 10088 ; 0x1033b4000
100c4c148:	add	x2, x2, #0xb6d
100c4c14c:	orr	x3, xzr, #0xf
100c4c150:	bl	0x10000ad40
100c4c154:	orr	x1, xzr, #0x1
100c4c158:	str	w1, [x0]
100c4c15c:	adrp	x0, 29974 ; 0x108162000
100c4c160:	add	x0, x0, #0xca8
100c4c164:	ldr	x1, [sp, #0x28]
100c4c168:	adrp	x2, 10108 ; 0x1033c8000
100c4c16c:	add	x2, x2, #0xc83
100c4c170:	orr	x3, xzr, #0x10
100c4c174:	bl	0x10000ad40
100c4c178:	orr	x1, xzr, #0x2
100c4c17c:	str	w1, [x0]
100c4c180:	adrp	x0, 29974 ; 0x108162000
100c4c184:	add	x0, x0, #0xca8
100c4c188:	ldr	x1, [sp, #0x28]
100c4c18c:	adrp	x2, 10145 ; 0x1033ed000
100c4c190:	add	x2, x2, #0x2d
100c4c194:	mov	x3, #0x12
100c4c198:	bl	0x10000ad40
100c4c19c:	orr	x1, xzr, #0x3
100c4c1a0:	str	w1, [x0]
100c4c1a4:	adrp	x27, 46694 ; 0x10c2b2000
100c4c1a8:	ldr	w0, [x27, #0x360]
100c4c1ac:	cbnz	w0, 0x100c4c1b8
100c4c1b0:	ldr	x1, [sp, #0x28]
100c4c1b4:	b	0x100c4c1cc
100c4c1b8:	adrp	x27, 46611 ; 0x10c25f000
100c4c1bc:	ldr	x0, [x27, #0x728]
100c4c1c0:	bl	0x100091de0
100c4c1c4:	ldr	x1, [sp, #0x28]
100c4c1c8:	stp	x1, x0, [x25]
100c4c1cc:	adrp	x27, 46611 ; 0x10c25f000
100c4c1d0:	str	x1, [x27, #0x728]
100c4c1d4:	bl	0x1000876c0
100c4c1d8:	str	x0, [sp, #0x30]
100c4c1dc:	mov	x1, x0
100c4c1e0:	mov	x2, xzr
100c4c1e4:	adrp	x0, 29948 ; 0x108148000
100c4c1e8:	add	x0, x0, #0x8f8
100c4c1ec:	bl	0x100009690
100c4c1f0:	orr	x1, xzr, #0x1e
100c4c1f4:	str	x1, [x0, #0x8]
100c4c1f8:	adrp	x27, 46694 ; 0x10c2b2000
100c4c1fc:	ldr	w1, [x27, #0x360]
100c4c200:	cbz	w1, 0x100c4c210
100c4c204:	ldr	x3, [x0]
100c4c208:	bl	0x100091dd0
100c4c20c:	str	x3, [x25]
100c4c210:	adrp	x3, 10314 ; 0x103496000
100c4c214:	add	x3, x3, #0x2e6
100c4c218:	str	x3, [x0]
100c4c21c:	adrp	x0, 29948 ; 0x108148000
100c4c220:	add	x0, x0, #0x8f8
100c4c224:	ldr	x1, [sp, #0x30]
100c4c228:	orr	x2, xzr, #0x1
100c4c22c:	bl	0x100009690
100c4c230:	mov	x3, #0x1a
100c4c234:	str	x3, [x0, #0x8]
100c4c238:	adrp	x27, 46694 ; 0x10c2b2000
100c4c23c:	ldr	w3, [x27, #0x360]
100c4c240:	cbz	w3, 0x100c4c250
100c4c244:	ldr	x3, [x0]
100c4c248:	bl	0x100091dd0
100c4c24c:	str	x3, [x25]
100c4c250:	adrp	x3, 10271 ; 0x10346b000
100c4c254:	add	x3, x3, #0x6b4
100c4c258:	str	x3, [x0]
100c4c25c:	adrp	x0, 29948 ; 0x108148000
100c4c260:	add	x0, x0, #0x8f8
100c4c264:	ldr	x1, [sp, #0x30]
100c4c268:	orr	x2, xzr, #0x2
100c4c26c:	bl	0x100009690
100c4c270:	mov	x3, #0x19
100c4c274:	str	x3, [x0, #0x8]
100c4c278:	adrp	x27, 46694 ; 0x10c2b2000
100c4c27c:	ldr	w3, [x27, #0x360]
100c4c280:	cbz	w3, 0x100c4c290
100c4c284:	ldr	x3, [x0]
100c4c288:	bl	0x100091dd0
100c4c28c:	str	x3, [x25]
100c4c290:	adrp	x3, 10259 ; 0x10345f000
100c4c294:	add	x3, x3, #0x9b
100c4c298:	str	x3, [x0]
100c4c29c:	adrp	x0, 29948 ; 0x108148000
100c4c2a0:	add	x0, x0, #0x8f8
100c4c2a4:	ldr	x1, [sp, #0x30]
100c4c2a8:	orr	x2, xzr, #0x3
100c4c2ac:	bl	0x100009690
100c4c2b0:	mov	x3, #0x17
100c4c2b4:	str	x3, [x0, #0x8]
100c4c2b8:	adrp	x27, 46694 ; 0x10c2b2000
100c4c2bc:	ldr	w3, [x27, #0x360]
100c4c2c0:	cbz	w3, 0x100c4c2d0
100c4c2c4:	ldr	x3, [x0]
100c4c2c8:	bl	0x100091dd0
100c4c2cc:	str	x3, [x25]
100c4c2d0:	adrp	x3, 10233 ; 0x103445000
100c4c2d4:	add	x3, x3, #0x3a0
100c4c2d8:	str	x3, [x0]
100c4c2dc:	adrp	x0, 29948 ; 0x108148000
100c4c2e0:	add	x0, x0, #0x8f8
100c4c2e4:	ldr	x1, [sp, #0x30]
100c4c2e8:	orr	x2, xzr, #0x4
100c4c2ec:	bl	0x100009690
100c4c2f0:	mov	x3, #0x17
100c4c2f4:	str	x3, [x0, #0x8]
100c4c2f8:	adrp	x27, 46694 ; 0x10c2b2000
100c4c2fc:	ldr	w3, [x27, #0x360]
100c4c300:	cbnz	w3, 0x100c4c30c
100c4c304:	ldr	x3, [sp, #0x30]
100c4c308:	b	0x100c4c328
100c4c30c:	adrp	x27, 46611 ; 0x10c25f000
100c4c310:	ldr	x1, [x27, #0x730]
100c4c314:	ldr	x2, [x0]
100c4c318:	bl	0x100091df0
100c4c31c:	ldr	x3, [sp, #0x30]
100c4c320:	stp	x2, x3, [x25]
100c4c324:	str	x1, [x25, #0x10]
100c4c328:	adrp	x1, 10233 ; 0x103445000
100c4c32c:	add	x1, x1, #0x3b7
100c4c330:	str	x1, [x0]
100c4c334:	adrp	x27, 46611 ; 0x10c25f000
100c4c338:	str	x3, [x27, #0x730]
100c4c33c:	bl	0x1000876c0
100c4c340:	str	x0, [sp, #0x28]
100c4c344:	mov	x1, x0
100c4c348:	adrp	x2, 10314 ; 0x103496000
100c4c34c:	add	x2, x2, #0x2e6
100c4c350:	orr	x3, xzr, #0x1e
100c4c354:	adrp	x0, 29974 ; 0x108162000
100c4c358:	add	x0, x0, #0xca8
100c4c35c:	bl	0x10000ad40
100c4c360:	str	wzr, [x0]
100c4c364:	adrp	x0, 29974 ; 0x108162000
100c4c368:	add	x0, x0, #0xca8
100c4c36c:	ldr	x1, [sp, #0x28]
100c4c370:	adrp	x2, 10271 ; 0x10346b000
100c4c374:	add	x2, x2, #0x6b4
100c4c378:	mov	x3, #0x1a
100c4c37c:	bl	0x10000ad40
100c4c380:	orr	x1, xzr, #0x1
100c4c384:	str	w1, [x0]
100c4c388:	adrp	x0, 29974 ; 0x108162000
100c4c38c:	add	x0, x0, #0xca8
100c4c390:	ldr	x1, [sp, #0x28]
100c4c394:	adrp	x2, 10259 ; 0x10345f000
100c4c398:	add	x2, x2, #0x9b
100c4c39c:	mov	x3, #0x19
100c4c3a0:	bl	0x10000ad40
100c4c3a4:	orr	x1, xzr, #0x2
100c4c3a8:	str	w1, [x0]
100c4c3ac:	adrp	x0, 29974 ; 0x108162000
100c4c3b0:	add	x0, x0, #0xca8
100c4c3b4:	ldr	x1, [sp, #0x28]
100c4c3b8:	adrp	x2, 10233 ; 0x103445000
100c4c3bc:	add	x2, x2, #0x3a0
100c4c3c0:	mov	x3, #0x17
100c4c3c4:	bl	0x10000ad40
100c4c3c8:	orr	x1, xzr, #0x3
100c4c3cc:	str	w1, [x0]
100c4c3d0:	adrp	x0, 29974 ; 0x108162000
100c4c3d4:	add	x0, x0, #0xca8
100c4c3d8:	ldr	x1, [sp, #0x28]
100c4c3dc:	adrp	x2, 10233 ; 0x103445000
100c4c3e0:	add	x2, x2, #0x3b7
100c4c3e4:	mov	x3, #0x17
100c4c3e8:	bl	0x10000ad40
100c4c3ec:	orr	x1, xzr, #0x4
100c4c3f0:	str	w1, [x0]
100c4c3f4:	adrp	x27, 46694 ; 0x10c2b2000
100c4c3f8:	ldr	w0, [x27, #0x360]
100c4c3fc:	cbnz	w0, 0x100c4c408
100c4c400:	ldr	x1, [sp, #0x28]
100c4c404:	b	0x100c4c41c
100c4c408:	adrp	x27, 46611 ; 0x10c25f000
100c4c40c:	ldr	x0, [x27, #0x738]
100c4c410:	bl	0x100091de0
100c4c414:	ldr	x1, [sp, #0x28]
100c4c418:	stp	x1, x0, [x25]
100c4c41c:	adrp	x27, 46611 ; 0x10c25f000
100c4c420:	str	x1, [x27, #0x738]
100c4c424:	bl	0x1000876c0
100c4c428:	str	x0, [sp, #0x30]
100c4c42c:	mov	x1, x0
100c4c430:	mov	x2, xzr
100c4c434:	adrp	x0, 29948 ; 0x108148000
100c4c438:	add	x0, x0, #0x8f8
100c4c43c:	bl	0x100009690
100c4c440:	orr	x1, xzr, #0x1e
100c4c444:	str	x1, [x0, #0x8]
100c4c448:	adrp	x27, 46694 ; 0x10c2b2000
100c4c44c:	ldr	w1, [x27, #0x360]
100c4c450:	cbz	w1, 0x100c4c460
100c4c454:	ldr	x3, [x0]
100c4c458:	bl	0x100091dd0
100c4c45c:	str	x3, [x25]
100c4c460:	adrp	x3, 10314 ; 0x103496000
100c4c464:	add	x3, x3, #0x304
100c4c468:	str	x3, [x0]
100c4c46c:	adrp	x0, 29948 ; 0x108148000
100c4c470:	add	x0, x0, #0x8f8
100c4c474:	ldr	x1, [sp, #0x30]
100c4c478:	orr	x2, xzr, #0x1
100c4c47c:	bl	0x100009690
100c4c480:	mov	x3, #0x1b
100c4c484:	str	x3, [x0, #0x8]
100c4c488:	adrp	x27, 46694 ; 0x10c2b2000
100c4c48c:	ldr	w3, [x27, #0x360]
100c4c490:	cbz	w3, 0x100c4c4a0
100c4c494:	ldr	x3, [x0]
100c4c498:	bl	0x100091dd0
100c4c49c:	str	x3, [x25]
100c4c4a0:	adrp	x3, 10283 ; 0x103477000
100c4c4a4:	add	x3, x3, #0xa
100c4c4a8:	str	x3, [x0]
100c4c4ac:	adrp	x0, 29948 ; 0x108148000
100c4c4b0:	add	x0, x0, #0x8f8
100c4c4b4:	ldr	x1, [sp, #0x30]
100c4c4b8:	orr	x2, xzr, #0x2
100c4c4bc:	bl	0x100009690
100c4c4c0:	orr	x3, xzr, #0x1f
100c4c4c4:	str	x3, [x0, #0x8]
100c4c4c8:	adrp	x27, 46694 ; 0x10c2b2000
100c4c4cc:	ldr	w3, [x27, #0x360]
100c4c4d0:	cbnz	w3, 0x100c4c4dc
100c4c4d4:	ldr	x3, [sp, #0x30]
100c4c4d8:	b	0x100c4c4f8
100c4c4dc:	adrp	x27, 46611 ; 0x10c25f000
100c4c4e0:	ldr	x1, [x27, #0x740]
100c4c4e4:	ldr	x2, [x0]
100c4c4e8:	bl	0x100091df0
100c4c4ec:	ldr	x3, [sp, #0x30]
100c4c4f0:	stp	x2, x3, [x25]
100c4c4f4:	str	x1, [x25, #0x10]
100c4c4f8:	adrp	x1, 10323 ; 0x10349f000
100c4c4fc:	add	x1, x1, #0x12c
100c4c500:	str	x1, [x0]
100c4c504:	adrp	x27, 46611 ; 0x10c25f000
100c4c508:	str	x3, [x27, #0x740]
100c4c50c:	bl	0x1000876c0
100c4c510:	str	x0, [sp, #0x28]
100c4c514:	mov	x1, x0
100c4c518:	adrp	x2, 10314 ; 0x103496000
100c4c51c:	add	x2, x2, #0x304
100c4c520:	orr	x3, xzr, #0x1e
100c4c524:	adrp	x0, 29974 ; 0x108162000
100c4c528:	add	x0, x0, #0xca8
100c4c52c:	bl	0x10000ad40
100c4c530:	str	wzr, [x0]
100c4c534:	adrp	x0, 29974 ; 0x108162000
100c4c538:	add	x0, x0, #0xca8
100c4c53c:	ldr	x1, [sp, #0x28]
100c4c540:	adrp	x2, 10283 ; 0x103477000
100c4c544:	add	x2, x2, #0xa
100c4c548:	mov	x3, #0x1b
100c4c54c:	bl	0x10000ad40
100c4c550:	orr	x1, xzr, #0x1
100c4c554:	str	w1, [x0]
100c4c558:	adrp	x0, 29974 ; 0x108162000
100c4c55c:	add	x0, x0, #0xca8
100c4c560:	ldr	x1, [sp, #0x28]
100c4c564:	adrp	x2, 10323 ; 0x10349f000
100c4c568:	add	x2, x2, #0x12c
100c4c56c:	orr	x3, xzr, #0x1f
100c4c570:	bl	0x10000ad40
100c4c574:	orr	x1, xzr, #0x2
100c4c578:	str	w1, [x0]
100c4c57c:	adrp	x27, 46694 ; 0x10c2b2000
100c4c580:	ldr	w0, [x27, #0x360]
100c4c584:	cbnz	w0, 0x100c4c590
100c4c588:	ldr	x1, [sp, #0x28]
100c4c58c:	b	0x100c4c5a4
100c4c590:	adrp	x27, 46611 ; 0x10c25f000
100c4c594:	ldr	x0, [x27, #0x748]
100c4c598:	bl	0x100091de0
100c4c59c:	ldr	x1, [sp, #0x28]
100c4c5a0:	stp	x1, x0, [x25]
100c4c5a4:	adrp	x27, 46611 ; 0x10c25f000
100c4c5a8:	str	x1, [x27, #0x748]
100c4c5ac:	bl	0x1000876c0
100c4c5b0:	str	x0, [sp, #0x30]
100c4c5b4:	mov	x1, x0
100c4c5b8:	mov	x2, xzr
100c4c5bc:	adrp	x0, 29948 ; 0x108148000
100c4c5c0:	add	x0, x0, #0x8f8
100c4c5c4:	bl	0x100009690
100c4c5c8:	mov	x1, #0x22
100c4c5cc:	str	x1, [x0, #0x8]
100c4c5d0:	adrp	x27, 46694 ; 0x10c2b2000
100c4c5d4:	ldr	w1, [x27, #0x360]
100c4c5d8:	cbz	w1, 0x100c4c5e8
100c4c5dc:	ldr	x3, [x0]
100c4c5e0:	bl	0x100091dd0
100c4c5e4:	str	x3, [x25]
100c4c5e8:	adrp	x3, 10348 ; 0x1034b8000
100c4c5ec:	add	x3, x3, #0x43a
100c4c5f0:	str	x3, [x0]
100c4c5f4:	adrp	x0, 29948 ; 0x108148000
100c4c5f8:	add	x0, x0, #0x8f8
100c4c5fc:	ldr	x1, [sp, #0x30]
100c4c600:	orr	x2, xzr, #0x1
100c4c604:	bl	0x100009690
100c4c608:	mov	x3, #0x21
100c4c60c:	str	x3, [x0, #0x8]
100c4c610:	adrp	x27, 46694 ; 0x10c2b2000
100c4c614:	ldr	w3, [x27, #0x360]
100c4c618:	cbz	w3, 0x100c4c628
100c4c61c:	ldr	x3, [x0]
100c4c620:	bl	0x100091dd0
100c4c624:	str	x3, [x25]
100c4c628:	adrp	x3, 10340 ; 0x1034b0000
100c4c62c:	add	x3, x3, #0x3bb
100c4c630:	str	x3, [x0]
100c4c634:	adrp	x0, 29948 ; 0x108148000
100c4c638:	add	x0, x0, #0x8f8
100c4c63c:	ldr	x1, [sp, #0x30]
100c4c640:	orr	x2, xzr, #0x2
100c4c644:	bl	0x100009690
100c4c648:	orr	x3, xzr, #0x20
100c4c64c:	str	x3, [x0, #0x8]
100c4c650:	adrp	x27, 46694 ; 0x10c2b2000
100c4c654:	ldr	w3, [x27, #0x360]
100c4c658:	cbnz	w3, 0x100c4c664
100c4c65c:	ldr	x3, [sp, #0x30]
100c4c660:	b	0x100c4c680
100c4c664:	adrp	x27, 46611 ; 0x10c25f000
100c4c668:	ldr	x1, [x27, #0x750]
100c4c66c:	ldr	x2, [x0]
100c4c670:	bl	0x100091df0
100c4c674:	ldr	x3, [sp, #0x30]
100c4c678:	stp	x2, x3, [x25]
100c4c67c:	str	x1, [x25, #0x10]
100c4c680:	adrp	x1, 10331 ; 0x1034a7000
100c4c684:	add	x1, x1, #0xcfc
100c4c688:	str	x1, [x0]
100c4c68c:	adrp	x27, 46611 ; 0x10c25f000
100c4c690:	str	x3, [x27, #0x750]
100c4c694:	bl	0x1000876c0
100c4c698:	str	x0, [sp, #0x28]
100c4c69c:	mov	x1, x0
100c4c6a0:	adrp	x2, 10348 ; 0x1034b8000
100c4c6a4:	add	x2, x2, #0x43a
100c4c6a8:	mov	x3, #0x22
100c4c6ac:	adrp	x0, 29974 ; 0x108162000
100c4c6b0:	add	x0, x0, #0xca8
100c4c6b4:	bl	0x10000ad40
100c4c6b8:	str	wzr, [x0]
100c4c6bc:	adrp	x0, 29974 ; 0x108162000
100c4c6c0:	add	x0, x0, #0xca8
100c4c6c4:	ldr	x1, [sp, #0x28]
100c4c6c8:	adrp	x2, 10340 ; 0x1034b0000
100c4c6cc:	add	x2, x2, #0x3bb
100c4c6d0:	mov	x3, #0x21
100c4c6d4:	bl	0x10000ad40
100c4c6d8:	orr	x1, xzr, #0x1
100c4c6dc:	str	w1, [x0]
100c4c6e0:	adrp	x0, 29974 ; 0x108162000
100c4c6e4:	add	x0, x0, #0xca8
100c4c6e8:	ldr	x1, [sp, #0x28]
100c4c6ec:	adrp	x2, 10331 ; 0x1034a7000
100c4c6f0:	add	x2, x2, #0xcfc
100c4c6f4:	orr	x3, xzr, #0x20
100c4c6f8:	bl	0x10000ad40
100c4c6fc:	orr	x1, xzr, #0x2
100c4c700:	str	w1, [x0]
100c4c704:	adrp	x27, 46694 ; 0x10c2b2000
100c4c708:	ldr	w0, [x27, #0x360]
100c4c70c:	cbnz	w0, 0x100c4c718
100c4c710:	ldr	x1, [sp, #0x28]
100c4c714:	b	0x100c4c72c
100c4c718:	adrp	x27, 46611 ; 0x10c25f000
100c4c71c:	ldr	x0, [x27, #0x758]
100c4c720:	bl	0x100091de0
100c4c724:	ldr	x1, [sp, #0x28]
100c4c728:	stp	x1, x0, [x25]
100c4c72c:	adrp	x27, 46611 ; 0x10c25f000
100c4c730:	str	x1, [x27, #0x758]
100c4c734:	bl	0x1000876c0
100c4c738:	str	x0, [sp, #0x30]
100c4c73c:	mov	x1, x0
100c4c740:	mov	x2, xzr
100c4c744:	adrp	x0, 29948 ; 0x108148000
100c4c748:	add	x0, x0, #0x8f8
100c4c74c:	bl	0x100009690
100c4c750:	orr	x1, xzr, #0x18
100c4c754:	str	x1, [x0, #0x8]
100c4c758:	adrp	x27, 46694 ; 0x10c2b2000
100c4c75c:	ldr	w1, [x27, #0x360]
100c4c760:	cbz	w1, 0x100c4c770
100c4c764:	ldr	x3, [x0]
100c4c768:	bl	0x100091dd0
100c4c76c:	str	x3, [x25]
100c4c770:	adrp	x3, 10246 ; 0x103452000
100c4c774:	add	x3, x3, #0x947
100c4c778:	str	x3, [x0]
100c4c77c:	adrp	x0, 29948 ; 0x108148000
100c4c780:	add	x0, x0, #0x8f8
100c4c784:	ldr	x1, [sp, #0x30]
100c4c788:	orr	x2, xzr, #0x1
100c4c78c:	bl	0x100009690
100c4c790:	mov	x3, #0x16
100c4c794:	str	x3, [x0, #0x8]
100c4c798:	adrp	x27, 46694 ; 0x10c2b2000
100c4c79c:	ldr	w3, [x27, #0x360]
100c4c7a0:	cbz	w3, 0x100c4c7b0
100c4c7a4:	ldr	x3, [x0]
100c4c7a8:	bl	0x100091dd0
100c4c7ac:	str	x3, [x25]
100c4c7b0:	adrp	x3, 10214 ; 0x103432000
100c4c7b4:	add	x3, x3, #0x76b
100c4c7b8:	str	x3, [x0]
100c4c7bc:	adrp	x0, 29948 ; 0x108148000
100c4c7c0:	add	x0, x0, #0x8f8
100c4c7c4:	ldr	x1, [sp, #0x30]
100c4c7c8:	orr	x2, xzr, #0x2
100c4c7cc:	bl	0x100009690
100c4c7d0:	mov	x3, #0x1a
100c4c7d4:	str	x3, [x0, #0x8]
100c4c7d8:	adrp	x27, 46694 ; 0x10c2b2000
100c4c7dc:	ldr	w3, [x27, #0x360]
100c4c7e0:	cbnz	w3, 0x100c4c7ec
100c4c7e4:	ldr	x3, [sp, #0x30]
100c4c7e8:	b	0x100c4c808
100c4c7ec:	adrp	x27, 46611 ; 0x10c25f000
100c4c7f0:	ldr	x1, [x27, #0x760]
100c4c7f4:	ldr	x2, [x0]
100c4c7f8:	bl	0x100091df0
100c4c7fc:	ldr	x3, [sp, #0x30]
100c4c800:	stp	x2, x3, [x25]
100c4c804:	str	x1, [x25, #0x10]
100c4c808:	adrp	x1, 10271 ; 0x10346b000
100c4c80c:	add	x1, x1, #0x6ce
100c4c810:	str	x1, [x0]
100c4c814:	adrp	x27, 46611 ; 0x10c25f000
100c4c818:	str	x3, [x27, #0x760]
100c4c81c:	bl	0x1000876c0
100c4c820:	str	x0, [sp, #0x28]
100c4c824:	mov	x1, x0
100c4c828:	adrp	x2, 10246 ; 0x103452000
100c4c82c:	add	x2, x2, #0x947
100c4c830:	orr	x3, xzr, #0x18
100c4c834:	adrp	x0, 29974 ; 0x108162000
100c4c838:	add	x0, x0, #0xca8
100c4c83c:	bl	0x10000ad40
100c4c840:	str	wzr, [x0]
100c4c844:	adrp	x0, 29974 ; 0x108162000
100c4c848:	add	x0, x0, #0xca8
100c4c84c:	ldr	x1, [sp, #0x28]
100c4c850:	adrp	x2, 10214 ; 0x103432000
100c4c854:	add	x2, x2, #0x76b
100c4c858:	mov	x3, #0x16
100c4c85c:	bl	0x10000ad40
100c4c860:	orr	x1, xzr, #0x1
100c4c864:	str	w1, [x0]
100c4c868:	adrp	x0, 29974 ; 0x108162000
100c4c86c:	add	x0, x0, #0xca8
100c4c870:	ldr	x1, [sp, #0x28]
100c4c874:	adrp	x2, 10271 ; 0x10346b000
100c4c878:	add	x2, x2, #0x6ce
100c4c87c:	mov	x3, #0x1a
100c4c880:	bl	0x10000ad40
100c4c884:	orr	x1, xzr, #0x2
100c4c888:	str	w1, [x0]
100c4c88c:	adrp	x27, 46694 ; 0x10c2b2000
100c4c890:	ldr	w0, [x27, #0x360]
100c4c894:	cbnz	w0, 0x100c4c8a0
100c4c898:	ldr	x1, [sp, #0x28]
100c4c89c:	b	0x100c4c8b4
100c4c8a0:	adrp	x27, 46611 ; 0x10c25f000
100c4c8a4:	ldr	x0, [x27, #0x768]
100c4c8a8:	bl	0x100091de0
100c4c8ac:	ldr	x1, [sp, #0x28]
100c4c8b0:	stp	x1, x0, [x25]
100c4c8b4:	adrp	x27, 46611 ; 0x10c25f000
100c4c8b8:	str	x1, [x27, #0x768]
100c4c8bc:	bl	0x10008f590
100c4c8c0:	bl	0x10008f590
100c4c8c4:	bl	0x1000876c0
100c4c8c8:	str	x0, [sp, #0x30]
100c4c8cc:	mov	x1, x0
100c4c8d0:	mov	x2, xzr
100c4c8d4:	adrp	x0, 29948 ; 0x108148000
100c4c8d8:	add	x0, x0, #0x8f8
100c4c8dc:	bl	0x100009690
100c4c8e0:	orr	x1, xzr, #0x1c
100c4c8e4:	str	x1, [x0, #0x8]
100c4c8e8:	adrp	x27, 46694 ; 0x10c2b2000
100c4c8ec:	ldr	w1, [x27, #0x360]
100c4c8f0:	cbz	w1, 0x100c4c900
100c4c8f4:	ldr	x3, [x0]
100c4c8f8:	bl	0x100091dd0
100c4c8fc:	str	x3, [x25]
100c4c900:	adrp	x3, 10294 ; 0x103482000
100c4c904:	add	x3, x3, #0x321
100c4c908:	str	x3, [x0]
100c4c90c:	adrp	x0, 29948 ; 0x108148000
100c4c910:	add	x0, x0, #0x8f8
100c4c914:	ldr	x1, [sp, #0x30]
100c4c918:	orr	x2, xzr, #0x1
100c4c91c:	bl	0x100009690
100c4c920:	orr	x3, xzr, #0x18
100c4c924:	str	x3, [x0, #0x8]
100c4c928:	adrp	x27, 46694 ; 0x10c2b2000
100c4c92c:	ldr	w3, [x27, #0x360]
100c4c930:	cbz	w3, 0x100c4c940
100c4c934:	ldr	x3, [x0]
100c4c938:	bl	0x100091dd0
100c4c93c:	str	x3, [x25]
100c4c940:	adrp	x3, 10246 ; 0x103452000
100c4c944:	add	x3, x3, #0x95f
100c4c948:	str	x3, [x0]
100c4c94c:	adrp	x0, 29948 ; 0x108148000
100c4c950:	add	x0, x0, #0x8f8
100c4c954:	ldr	x1, [sp, #0x30]
100c4c958:	orr	x2, xzr, #0x2
100c4c95c:	bl	0x100009690
100c4c960:	mov	x3, #0x1a
100c4c964:	str	x3, [x0, #0x8]
100c4c968:	adrp	x27, 46694 ; 0x10c2b2000
100c4c96c:	ldr	w3, [x27, #0x360]
100c4c970:	cbz	w3, 0x100c4c980
100c4c974:	ldr	x3, [x0]
100c4c978:	bl	0x100091dd0
100c4c97c:	str	x3, [x25]
100c4c980:	adrp	x3, 10271 ; 0x10346b000
100c4c984:	add	x3, x3, #0x6e8
100c4c988:	str	x3, [x0]
100c4c98c:	adrp	x0, 29948 ; 0x108148000
100c4c990:	add	x0, x0, #0x8f8
100c4c994:	ldr	x1, [sp, #0x30]
100c4c998:	orr	x2, xzr, #0x3
100c4c99c:	bl	0x100009690
100c4c9a0:	mov	x3, #0x17
100c4c9a4:	str	x3, [x0, #0x8]
100c4c9a8:	adrp	x27, 46694 ; 0x10c2b2000
100c4c9ac:	ldr	w3, [x27, #0x360]
100c4c9b0:	cbnz	w3, 0x100c4c9bc
100c4c9b4:	ldr	x3, [sp, #0x30]
100c4c9b8:	b	0x100c4c9d8
100c4c9bc:	adrp	x27, 46611 ; 0x10c25f000
100c4c9c0:	ldr	x1, [x27, #0x770]
100c4c9c4:	ldr	x2, [x0]
100c4c9c8:	bl	0x100091df0
100c4c9cc:	ldr	x3, [sp, #0x30]
100c4c9d0:	stp	x2, x3, [x25]
100c4c9d4:	str	x1, [x25, #0x10]
100c4c9d8:	adrp	x1, 10233 ; 0x103445000
100c4c9dc:	add	x1, x1, #0x3ce
100c4c9e0:	str	x1, [x0]
100c4c9e4:	adrp	x27, 46611 ; 0x10c25f000
100c4c9e8:	str	x3, [x27, #0x770]
100c4c9ec:	bl	0x1000876c0
100c4c9f0:	str	x0, [sp, #0x28]
100c4c9f4:	mov	x1, x0
100c4c9f8:	adrp	x2, 10294 ; 0x103482000
100c4c9fc:	add	x2, x2, #0x321
100c4ca00:	orr	x3, xzr, #0x1c
100c4ca04:	adrp	x0, 29974 ; 0x108162000
100c4ca08:	add	x0, x0, #0xca8
100c4ca0c:	bl	0x10000ad40
100c4ca10:	str	wzr, [x0]
100c4ca14:	adrp	x0, 29974 ; 0x108162000
100c4ca18:	add	x0, x0, #0xca8
100c4ca1c:	ldr	x1, [sp, #0x28]
100c4ca20:	adrp	x2, 10246 ; 0x103452000
100c4ca24:	add	x2, x2, #0x95f
100c4ca28:	orr	x3, xzr, #0x18
100c4ca2c:	bl	0x10000ad40
100c4ca30:	orr	x1, xzr, #0x1
100c4ca34:	str	w1, [x0]
100c4ca38:	adrp	x0, 29974 ; 0x108162000
100c4ca3c:	add	x0, x0, #0xca8
100c4ca40:	ldr	x1, [sp, #0x28]
100c4ca44:	adrp	x2, 10271 ; 0x10346b000
100c4ca48:	add	x2, x2, #0x6e8
100c4ca4c:	mov	x3, #0x1a
100c4ca50:	bl	0x10000ad40
100c4ca54:	orr	x1, xzr, #0x2
100c4ca58:	str	w1, [x0]
100c4ca5c:	adrp	x0, 29974 ; 0x108162000
100c4ca60:	add	x0, x0, #0xca8
100c4ca64:	ldr	x1, [sp, #0x28]
100c4ca68:	adrp	x2, 10233 ; 0x103445000
100c4ca6c:	add	x2, x2, #0x3ce
100c4ca70:	mov	x3, #0x17
100c4ca74:	bl	0x10000ad40
100c4ca78:	orr	x1, xzr, #0x3
100c4ca7c:	str	w1, [x0]
100c4ca80:	adrp	x27, 46694 ; 0x10c2b2000
100c4ca84:	ldr	w0, [x27, #0x360]
100c4ca88:	cbnz	w0, 0x100c4ca94
100c4ca8c:	ldr	x1, [sp, #0x28]
100c4ca90:	b	0x100c4caa8
100c4ca94:	adrp	x27, 46611 ; 0x10c25f000
100c4ca98:	ldr	x0, [x27, #0x778]
100c4ca9c:	bl	0x100091de0
100c4caa0:	ldr	x1, [sp, #0x28]
100c4caa4:	stp	x1, x0, [x25]
100c4caa8:	adrp	x27, 46611 ; 0x10c25f000
100c4caac:	str	x1, [x27, #0x778]
100c4cab0:	bl	0x1000876c0
100c4cab4:	str	x0, [sp, #0x30]
100c4cab8:	mov	x1, x0
100c4cabc:	mov	x2, xzr
100c4cac0:	adrp	x0, 29948 ; 0x108148000
100c4cac4:	add	x0, x0, #0x8f8
100c4cac8:	bl	0x100009690
100c4cacc:	mov	x1, #0x28
100c4cad0:	str	x1, [x0, #0x8]
100c4cad4:	adrp	x27, 46694 ; 0x10c2b2000
100c4cad8:	ldr	w1, [x27, #0x360]
100c4cadc:	cbz	w1, 0x100c4caec
100c4cae0:	ldr	x3, [x0]
100c4cae4:	bl	0x100091dd0
100c4cae8:	str	x3, [x25]
100c4caec:	adrp	x3, 10388 ; 0x1034e0000
100c4caf0:	add	x3, x3, #0x265
100c4caf4:	str	x3, [x0]
100c4caf8:	adrp	x0, 29948 ; 0x108148000
100c4cafc:	add	x0, x0, #0x8f8
100c4cb00:	ldr	x1, [sp, #0x30]
100c4cb04:	orr	x2, xzr, #0x1
100c4cb08:	bl	0x100009690
100c4cb0c:	mov	x3, #0x24
100c4cb10:	str	x3, [x0, #0x8]
100c4cb14:	adrp	x27, 46694 ; 0x10c2b2000
100c4cb18:	ldr	w3, [x27, #0x360]
100c4cb1c:	cbz	w3, 0x100c4cb2c
100c4cb20:	ldr	x3, [x0]
100c4cb24:	bl	0x100091dd0
100c4cb28:	str	x3, [x25]
100c4cb2c:	adrp	x3, 10362 ; 0x1034c6000
100c4cb30:	add	x3, x3, #0x538
100c4cb34:	str	x3, [x0]
100c4cb38:	adrp	x0, 29948 ; 0x108148000
100c4cb3c:	add	x0, x0, #0x8f8
100c4cb40:	ldr	x1, [sp, #0x30]
100c4cb44:	orr	x2, xzr, #0x2
100c4cb48:	bl	0x100009690
100c4cb4c:	mov	x3, #0x2a
100c4cb50:	str	x3, [x0, #0x8]
100c4cb54:	adrp	x27, 46694 ; 0x10c2b2000
100c4cb58:	ldr	w3, [x27, #0x360]
100c4cb5c:	cbz	w3, 0x100c4cb6c
100c4cb60:	ldr	x3, [x0]
100c4cb64:	bl	0x100091dd0
100c4cb68:	str	x3, [x25]
100c4cb6c:	adrp	x3, 10400 ; 0x1034ec000
100c4cb70:	add	x3, x3, #0x22e
100c4cb74:	str	x3, [x0]
100c4cb78:	adrp	x0, 29948 ; 0x108148000
100c4cb7c:	add	x0, x0, #0x8f8
100c4cb80:	ldr	x1, [sp, #0x30]
100c4cb84:	orr	x2, xzr, #0x3
100c4cb88:	bl	0x100009690
100c4cb8c:	mov	x3, #0x32
100c4cb90:	str	x3, [x0, #0x8]
100c4cb94:	adrp	x27, 46694 ; 0x10c2b2000
100c4cb98:	ldr	w3, [x27, #0x360]
100c4cb9c:	cbnz	w3, 0x100c4cba8
100c4cba0:	ldr	x3, [sp, #0x30]
100c4cba4:	b	0x100c4cbc4
100c4cba8:	adrp	x27, 46611 ; 0x10c25f000
100c4cbac:	ldr	x1, [x27, #0x780]
100c4cbb0:	ldr	x2, [x0]
100c4cbb4:	bl	0x100091df0
100c4cbb8:	ldr	x3, [sp, #0x30]
100c4cbbc:	stp	x2, x3, [x25]
100c4cbc0:	str	x1, [x25, #0x10]
100c4cbc4:	adrp	x1, 10440 ; 0x103514000
100c4cbc8:	add	x1, x1, #0x415
100c4cbcc:	str	x1, [x0]
100c4cbd0:	adrp	x27, 46611 ; 0x10c25f000
100c4cbd4:	str	x3, [x27, #0x780]
100c4cbd8:	bl	0x1000876c0
100c4cbdc:	str	x0, [sp, #0x28]
100c4cbe0:	mov	x1, x0
100c4cbe4:	adrp	x2, 10388 ; 0x1034e0000
100c4cbe8:	add	x2, x2, #0x265
100c4cbec:	mov	x3, #0x28
100c4cbf0:	adrp	x0, 29974 ; 0x108162000
100c4cbf4:	add	x0, x0, #0xca8
100c4cbf8:	bl	0x10000ad40
100c4cbfc:	str	wzr, [x0]
100c4cc00:	adrp	x0, 29974 ; 0x108162000
100c4cc04:	add	x0, x0, #0xca8
100c4cc08:	ldr	x1, [sp, #0x28]
100c4cc0c:	adrp	x2, 10362 ; 0x1034c6000
100c4cc10:	add	x2, x2, #0x538
100c4cc14:	mov	x3, #0x24
100c4cc18:	bl	0x10000ad40
100c4cc1c:	orr	x1, xzr, #0x1
100c4cc20:	str	w1, [x0]
100c4cc24:	adrp	x0, 29974 ; 0x108162000
100c4cc28:	add	x0, x0, #0xca8
100c4cc2c:	ldr	x1, [sp, #0x28]
100c4cc30:	adrp	x2, 10400 ; 0x1034ec000
100c4cc34:	add	x2, x2, #0x22e
100c4cc38:	mov	x3, #0x2a
100c4cc3c:	bl	0x10000ad40
100c4cc40:	orr	x1, xzr, #0x2
100c4cc44:	str	w1, [x0]
100c4cc48:	adrp	x0, 29974 ; 0x108162000
100c4cc4c:	add	x0, x0, #0xca8
100c4cc50:	ldr	x1, [sp, #0x28]
100c4cc54:	adrp	x2, 10440 ; 0x103514000
100c4cc58:	add	x2, x2, #0x415
100c4cc5c:	mov	x3, #0x32
100c4cc60:	bl	0x10000ad40
100c4cc64:	orr	x1, xzr, #0x3
100c4cc68:	str	w1, [x0]
100c4cc6c:	adrp	x27, 46694 ; 0x10c2b2000
100c4cc70:	ldr	w0, [x27, #0x360]
100c4cc74:	cbnz	w0, 0x100c4cc80
100c4cc78:	ldr	x4, [sp, #0x28]
100c4cc7c:	b	0x100c4cc94
100c4cc80:	adrp	x27, 46611 ; 0x10c25f000
100c4cc84:	ldr	x3, [x27, #0x788]
100c4cc88:	bl	0x100091de0
100c4cc8c:	ldr	x4, [sp, #0x28]
100c4cc90:	stp	x4, x3, [x25]
100c4cc94:	adrp	x27, 46611 ; 0x10c25f000
100c4cc98:	str	x4, [x27, #0x788]
100c4cc9c:	adrp	x0, 31630 ; 0x1087da000
100c4cca0:	add	x0, x0, #0xb80
100c4cca4:	mov	x1, #0xa
100c4cca8:	mov	x2, x1
100c4ccac:	bl	0x10008c5b0
100c4ccb0:	mov	x3, #0xa
100c4ccb4:	adrp	x27, 46624 ; 0x10c26c000
100c4ccb8:	add	x27, x27, #0x468
100c4ccbc:	stp	x3, x3, [x27]
100c4ccc0:	adrp	x27, 46694 ; 0x10c2b2000
100c4ccc4:	ldr	w3, [x27, #0x360]
100c4ccc8:	cbz	w3, 0x100c4ccdc
100c4cccc:	adrp	x27, 46624 ; 0x10c26c000
100c4ccd0:	ldr	x3, [x27, #0x460]
100c4ccd4:	bl	0x100091de0
100c4ccd8:	stp	x0, x3, [x25]
100c4ccdc:	adrp	x27, 46624 ; 0x10c26c000
100c4cce0:	str	x0, [x27, #0x460]
100c4cce4:	adrp	x0, 33145 ; 0x108dc5000
100c4cce8:	add	x0, x0, #0x428
100c4ccec:	mov	x1, #0x1a
100c4ccf0:	mov	x2, x1
100c4ccf4:	bl	0x10008c5b0
100c4ccf8:	mov	x3, #0x1a
100c4ccfc:	adrp	x27, 46624 ; 0x10c26c000
100c4cd00:	add	x27, x27, #0x488
100c4cd04:	stp	x3, x3, [x27]
100c4cd08:	adrp	x27, 46694 ; 0x10c2b2000
100c4cd0c:	ldr	w3, [x27, #0x360]
100c4cd10:	cbz	w3, 0x100c4cd24
100c4cd14:	adrp	x27, 46624 ; 0x10c26c000
100c4cd18:	ldr	x1, [x27, #0x480]
100c4cd1c:	bl	0x100091de0
100c4cd20:	stp	x0, x1, [x25]
100c4cd24:	adrp	x27, 46624 ; 0x10c26c000
100c4cd28:	str	x0, [x27, #0x480]
100c4cd2c:	ldur	x29, [sp, #-0x8]
100c4cd30:	ldr	x30, [sp], #0x40
100c4cd34:	ret
100c4cd38:	mov	x3, x30
100c4cd3c:	bl	0x10008fe50
100c4cd40:	b	0x100c4bb30
100c4cd44:	udf	#0x0
100c4cd48:	udf	#0x0
100c4cd4c:	udf	#0x0

# ====== 0x100c4cd50  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PostOnboardingStepType).Descriptor ======
100c4cd50:	ldr	x16, [x28, #0x10]
100c4cd54:	cmp	sp, x16
100c4cd58:	b.ls	0x100c4cd98
100c4cd5c:	str	x30, [sp, #-0x20]!
100c4cd60:	stur	x29, [sp, #-0x8]
100c4cd64:	sub	x29, sp, #0x8
100c4cd68:	cbz	x0, 0x100c4cd90
100c4cd6c:	adrp	x27, 46624 ; 0x10c26c000
100c4cd70:	add	x27, x27, #0x460
100c4cd74:	ldp	x0, x1, [x27]
100c4cd78:	cbz	x1, 0x100c4cd8c
100c4cd7c:	bl	0x100467c10
100c4cd80:	ldur	x29, [sp, #-0x8]
100c4cd84:	ldr	x30, [sp], #0x20
100c4cd88:	ret
100c4cd8c:	bl	0x1000920b0
100c4cd90:	bl	0x10001bac0
100c4cd94:	nop
100c4cd98:	str	x0, [sp, #0x8]
100c4cd9c:	mov	x3, x30
100c4cda0:	bl	0x10008fe50
100c4cda4:	ldr	x0, [sp, #0x8]
100c4cda8:	b	0x100c4cd50
100c4cdac:	udf	#0x0

# ====== 0x100c4cdb0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PostOnboardingStepType).Enum ======
100c4cdb0:	ldr	x16, [x28, #0x10]
100c4cdb4:	cmp	sp, x16
100c4cdb8:	b.ls	0x100c4ce04
100c4cdbc:	str	x30, [sp, #-0x40]!
100c4cdc0:	stur	x29, [sp, #-0x8]
100c4cdc4:	sub	x29, sp, #0x8
100c4cdc8:	cbz	x0, 0x100c4cdfc
100c4cdcc:	ldrsw	x3, [x0]
100c4cdd0:	str	w3, [sp, #0x34]
100c4cdd4:	orr	x0, xzr, #0x4
100c4cdd8:	adrp	x1, 31848 ; 0x1088b4000
100c4cddc:	add	x1, x1, #0x670
100c4cde0:	orr	x2, xzr, #0x1
100c4cde4:	bl	0x100023230
100c4cde8:	ldrsw	x3, [sp, #0x34]
100c4cdec:	str	w3, [x0]
100c4cdf0:	ldur	x29, [sp, #-0x8]
100c4cdf4:	ldr	x30, [sp], #0x40
100c4cdf8:	ret
100c4cdfc:	bl	0x10001bac0
100c4ce00:	nop
100c4ce04:	str	x0, [sp, #0x8]
100c4ce08:	mov	x3, x30
100c4ce0c:	bl	0x10008fe50
100c4ce10:	ldr	x0, [sp, #0x8]
100c4ce14:	b	0x100c4cdb0
100c4ce18:	udf	#0x0
100c4ce1c:	udf	#0x0

# ====== 0x100c4ce20  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PostOnboardingStepType).EnumDescriptor ======
100c4ce20:	ldr	x16, [x28, #0x10]
100c4ce24:	cmp	sp, x16
100c4ce28:	b.ls	0x100c4ce84
100c4ce2c:	str	x30, [sp, #-0x50]!
100c4ce30:	stur	x29, [sp, #-0x8]
100c4ce34:	sub	x29, sp, #0x8
100c4ce38:	cbz	x0, 0x100c4ce7c
100c4ce3c:	bl	0x100c4b580
100c4ce40:	str	x0, [sp, #0x40]
100c4ce44:	stp	x1, x2, [sp, #0x30]
100c4ce48:	orr	x0, xzr, #0x8
100c4ce4c:	adrp	x1, 30726 ; 0x108452000
100c4ce50:	add	x1, x1, #0x500
100c4ce54:	orr	x2, xzr, #0x1
100c4ce58:	bl	0x100023230
100c4ce5c:	ldp	x1, x2, [sp, #0x30]
100c4ce60:	mov	x3, x0
100c4ce64:	orr	x4, xzr, #0x1
100c4ce68:	mov	x5, x4
100c4ce6c:	ldr	x0, [sp, #0x40]
100c4ce70:	ldur	x29, [sp, #-0x8]
100c4ce74:	ldr	x30, [sp], #0x50
100c4ce78:	ret
100c4ce7c:	bl	0x10001bac0
100c4ce80:	nop
100c4ce84:	str	x0, [sp, #0x8]
100c4ce88:	mov	x3, x30
100c4ce8c:	bl	0x10008fe50
100c4ce90:	ldr	x0, [sp, #0x8]
100c4ce94:	b	0x100c4ce20
100c4ce98:	udf	#0x0
100c4ce9c:	udf	#0x0

# ====== 0x100c4cea0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PostOnboardingStepType).Number ======
100c4cea0:	ldr	x16, [x28, #0x10]
100c4cea4:	cmp	sp, x16
100c4cea8:	b.ls	0x100c4ced4
100c4ceac:	str	x30, [sp, #-0x10]!
100c4ceb0:	stur	x29, [sp, #-0x8]
100c4ceb4:	sub	x29, sp, #0x8
100c4ceb8:	cbz	x0, 0x100c4cecc
100c4cebc:	ldrsw	x0, [x0]
100c4cec0:	ldur	x29, [sp, #-0x8]
100c4cec4:	ldr	x30, [sp], #0x10
100c4cec8:	ret
100c4cecc:	bl	0x10001bac0
100c4ced0:	nop
100c4ced4:	str	x0, [sp, #0x8]
100c4ced8:	mov	x3, x30
100c4cedc:	bl	0x10008fe50
100c4cee0:	ldr	x0, [sp, #0x8]
100c4cee4:	b	0x100c4cea0
100c4cee8:	udf	#0x0
100c4ceec:	udf	#0x0

# ====== 0x100c4cef0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PostOnboardingStepType).String ======
100c4cef0:	ldr	x16, [x28, #0x10]
100c4cef4:	cmp	sp, x16
100c4cef8:	b.ls	0x100c4cf28
100c4cefc:	str	x30, [sp, #-0x20]!
100c4cf00:	stur	x29, [sp, #-0x8]
100c4cf04:	sub	x29, sp, #0x8
100c4cf08:	cbz	x0, 0x100c4cf20
100c4cf0c:	ldrsw	x0, [x0]
100c4cf10:	bl	0x100c465d0
100c4cf14:	ldur	x29, [sp, #-0x8]
100c4cf18:	ldr	x30, [sp], #0x20
100c4cf1c:	ret
100c4cf20:	bl	0x10001bac0
100c4cf24:	nop
100c4cf28:	str	x0, [sp, #0x8]
100c4cf2c:	mov	x3, x30
100c4cf30:	bl	0x10008fe50
100c4cf34:	ldr	x0, [sp, #0x8]
100c4cf38:	b	0x100c4cef0
100c4cf3c:	udf	#0x0

# ====== 0x100c4cf40  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*PostOnboardingStepType).Type ======
100c4cf40:	ldr	x16, [x28, #0x10]
100c4cf44:	cmp	sp, x16
100c4cf48:	b.ls	0x100c4cf8c
100c4cf4c:	str	x30, [sp, #-0x10]!
100c4cf50:	stur	x29, [sp, #-0x8]
100c4cf54:	sub	x29, sp, #0x8
100c4cf58:	cbz	x0, 0x100c4cf84
100c4cf5c:	adrp	x27, 46624 ; 0x10c26c000
100c4cf60:	add	x27, x27, #0x460
100c4cf64:	ldp	x1, x2, [x27]
100c4cf68:	cbz	x2, 0x100c4cf80
100c4cf6c:	adrp	x0, 33601 ; 0x108f8d000
100c4cf70:	add	x0, x0, #0xcb8
100c4cf74:	ldur	x29, [sp, #-0x8]
100c4cf78:	ldr	x30, [sp], #0x10
100c4cf7c:	ret
100c4cf80:	bl	0x1000920b0
100c4cf84:	bl	0x10001bac0
100c4cf88:	nop
100c4cf8c:	str	x0, [sp, #0x8]
100c4cf90:	mov	x3, x30
100c4cf94:	bl	0x10008fe50
100c4cf98:	ldr	x0, [sp, #0x8]
100c4cf9c:	b	0x100c4cf40

# ====== 0x100c4cfa0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*AgentEnvironment).Descriptor ======
100c4cfa0:	ldr	x16, [x28, #0x10]
100c4cfa4:	cmp	sp, x16
100c4cfa8:	b.ls	0x100c4cff0
100c4cfac:	str	x30, [sp, #-0x20]!
100c4cfb0:	stur	x29, [sp, #-0x8]
100c4cfb4:	sub	x29, sp, #0x8
100c4cfb8:	cbz	x0, 0x100c4cfe8
100c4cfbc:	adrp	x27, 46624 ; 0x10c26c000
100c4cfc0:	add	x27, x27, #0x460
100c4cfc4:	ldp	x1, x2, [x27]
100c4cfc8:	cmp	x2, #0x1
100c4cfcc:	b.ls	0x100c4cfe4
100c4cfd0:	add	x0, x1, #0x20
100c4cfd4:	bl	0x100467c10
100c4cfd8:	ldur	x29, [sp, #-0x8]
100c4cfdc:	ldr	x30, [sp], #0x20
100c4cfe0:	ret
100c4cfe4:	bl	0x1000920b0
100c4cfe8:	bl	0x10001bac0
100c4cfec:	nop
100c4cff0:	str	x0, [sp, #0x8]
100c4cff4:	mov	x3, x30
100c4cff8:	bl	0x10008fe50
100c4cffc:	ldr	x0, [sp, #0x8]
100c4d000:	b	0x100c4cfa0
100c4d004:	udf	#0x0
100c4d008:	udf	#0x0
100c4d00c:	udf	#0x0

# ====== 0x100c4d010  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*AgentEnvironment).Enum ======
100c4d010:	ldr	x16, [x28, #0x10]
100c4d014:	cmp	sp, x16
100c4d018:	b.ls	0x100c4d064
100c4d01c:	str	x30, [sp, #-0x40]!
100c4d020:	stur	x29, [sp, #-0x8]
100c4d024:	sub	x29, sp, #0x8
100c4d028:	cbz	x0, 0x100c4d05c
100c4d02c:	ldrsw	x3, [x0]
100c4d030:	str	w3, [sp, #0x34]
100c4d034:	orr	x0, xzr, #0x4
100c4d038:	adrp	x1, 31847 ; 0x1088b4000
100c4d03c:	add	x1, x1, #0x350
100c4d040:	orr	x2, xzr, #0x1
100c4d044:	bl	0x100023230
100c4d048:	ldrsw	x3, [sp, #0x34]
100c4d04c:	str	w3, [x0]
100c4d050:	ldur	x29, [sp, #-0x8]
100c4d054:	ldr	x30, [sp], #0x40
100c4d058:	ret
100c4d05c:	bl	0x10001bac0
100c4d060:	nop
100c4d064:	str	x0, [sp, #0x8]
100c4d068:	mov	x3, x30
100c4d06c:	bl	0x10008fe50
100c4d070:	ldr	x0, [sp, #0x8]
100c4d074:	b	0x100c4d010
100c4d078:	udf	#0x0
100c4d07c:	udf	#0x0

# ====== 0x100c4d080  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*AgentEnvironment).EnumDescriptor ======
100c4d080:	ldr	x16, [x28, #0x10]
100c4d084:	cmp	sp, x16
100c4d088:	b.ls	0x100c4d0e8
100c4d08c:	str	x30, [sp, #-0x50]!
100c4d090:	stur	x29, [sp, #-0x8]
100c4d094:	sub	x29, sp, #0x8
100c4d098:	cbz	x0, 0x100c4d0e0
100c4d09c:	bl	0x100c4b580
100c4d0a0:	str	x0, [sp, #0x40]
100c4d0a4:	stp	x1, x2, [sp, #0x30]
100c4d0a8:	orr	x0, xzr, #0x8
100c4d0ac:	adrp	x1, 30725 ; 0x108452000
100c4d0b0:	add	x1, x1, #0x500
100c4d0b4:	orr	x2, xzr, #0x1
100c4d0b8:	bl	0x100023230
100c4d0bc:	orr	x5, xzr, #0x1
100c4d0c0:	str	x5, [x0]
100c4d0c4:	ldp	x1, x2, [sp, #0x30]
100c4d0c8:	mov	x3, x0
100c4d0cc:	mov	x4, x5
100c4d0d0:	ldr	x0, [sp, #0x40]
100c4d0d4:	ldur	x29, [sp, #-0x8]
100c4d0d8:	ldr	x30, [sp], #0x50
100c4d0dc:	ret
100c4d0e0:	bl	0x10001bac0
100c4d0e4:	nop
100c4d0e8:	str	x0, [sp, #0x8]
100c4d0ec:	mov	x3, x30
100c4d0f0:	bl	0x10008fe50
100c4d0f4:	ldr	x0, [sp, #0x8]
100c4d0f8:	b	0x100c4d080
100c4d0fc:	udf	#0x0

# ====== 0x100c4d100  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*AgentEnvironment).Number ======
100c4d100:	ldr	x16, [x28, #0x10]
100c4d104:	cmp	sp, x16
100c4d108:	b.ls	0x100c4d134
100c4d10c:	str	x30, [sp, #-0x10]!
100c4d110:	stur	x29, [sp, #-0x8]
100c4d114:	sub	x29, sp, #0x8
100c4d118:	cbz	x0, 0x100c4d12c
100c4d11c:	ldrsw	x0, [x0]
100c4d120:	ldur	x29, [sp, #-0x8]
100c4d124:	ldr	x30, [sp], #0x10
100c4d128:	ret
100c4d12c:	bl	0x10001bac0
100c4d130:	nop
100c4d134:	str	x0, [sp, #0x8]
100c4d138:	mov	x3, x30
100c4d13c:	bl	0x10008fe50
100c4d140:	ldr	x0, [sp, #0x8]
100c4d144:	b	0x100c4d100
100c4d148:	udf	#0x0
100c4d14c:	udf	#0x0

# ====== 0x100c4d150  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*AgentEnvironment).String ======
100c4d150:	ldr	x16, [x28, #0x10]
100c4d154:	cmp	sp, x16
100c4d158:	b.ls	0x100c4d188
100c4d15c:	str	x30, [sp, #-0x20]!
100c4d160:	stur	x29, [sp, #-0x8]
100c4d164:	sub	x29, sp, #0x8
100c4d168:	cbz	x0, 0x100c4d180
100c4d16c:	ldrsw	x0, [x0]
100c4d170:	bl	0x100c467c0
100c4d174:	ldur	x29, [sp, #-0x8]
100c4d178:	ldr	x30, [sp], #0x20
100c4d17c:	ret
100c4d180:	bl	0x10001bac0
100c4d184:	nop
100c4d188:	str	x0, [sp, #0x8]
100c4d18c:	mov	x3, x30
100c4d190:	bl	0x10008fe50
100c4d194:	ldr	x0, [sp, #0x8]
100c4d198:	b	0x100c4d150
100c4d19c:	udf	#0x0

# ====== 0x100c4d1a0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*AgentEnvironment).Type ======
100c4d1a0:	ldr	x16, [x28, #0x10]
100c4d1a4:	cmp	sp, x16
100c4d1a8:	b.ls	0x100c4d1f4
100c4d1ac:	str	x30, [sp, #-0x10]!
100c4d1b0:	stur	x29, [sp, #-0x8]
100c4d1b4:	sub	x29, sp, #0x8
100c4d1b8:	cbz	x0, 0x100c4d1ec
100c4d1bc:	adrp	x27, 46623 ; 0x10c26c000
100c4d1c0:	add	x27, x27, #0x460
100c4d1c4:	ldp	x2, x3, [x27]
100c4d1c8:	cmp	x3, #0x1
100c4d1cc:	b.ls	0x100c4d1e8
100c4d1d0:	add	x1, x2, #0x20
100c4d1d4:	adrp	x0, 33600 ; 0x108f8d000
100c4d1d8:	add	x0, x0, #0xcb8
100c4d1dc:	ldur	x29, [sp, #-0x8]
100c4d1e0:	ldr	x30, [sp], #0x10
100c4d1e4:	ret
100c4d1e8:	bl	0x1000920b0
100c4d1ec:	bl	0x10001bac0
100c4d1f0:	nop
100c4d1f4:	str	x0, [sp, #0x8]
100c4d1f8:	mov	x3, x30
100c4d1fc:	bl	0x10008fe50
100c4d200:	ldr	x0, [sp, #0x8]
100c4d204:	b	0x100c4d1a0
100c4d208:	udf	#0x0
100c4d20c:	udf	#0x0

# ====== 0x100c4d210  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ThemeMode).Descriptor ======
100c4d210:	ldr	x16, [x28, #0x10]
100c4d214:	cmp	sp, x16
100c4d218:	b.ls	0x100c4d260
100c4d21c:	str	x30, [sp, #-0x20]!
100c4d220:	stur	x29, [sp, #-0x8]
100c4d224:	sub	x29, sp, #0x8
100c4d228:	cbz	x0, 0x100c4d258
100c4d22c:	adrp	x27, 46623 ; 0x10c26c000
100c4d230:	add	x27, x27, #0x460
100c4d234:	ldp	x1, x2, [x27]
100c4d238:	cmp	x2, #0x2
100c4d23c:	b.ls	0x100c4d254
100c4d240:	add	x0, x1, #0x40
100c4d244:	bl	0x100467c10
100c4d248:	ldur	x29, [sp, #-0x8]
100c4d24c:	ldr	x30, [sp], #0x20
100c4d250:	ret
100c4d254:	bl	0x1000920b0
100c4d258:	bl	0x10001bac0
100c4d25c:	nop
100c4d260:	str	x0, [sp, #0x8]
100c4d264:	mov	x3, x30
100c4d268:	bl	0x10008fe50
100c4d26c:	ldr	x0, [sp, #0x8]
100c4d270:	b	0x100c4d210
100c4d274:	udf	#0x0
100c4d278:	udf	#0x0
100c4d27c:	udf	#0x0

# ====== 0x100c4d280  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ThemeMode).Enum ======
100c4d280:	ldr	x16, [x28, #0x10]
100c4d284:	cmp	sp, x16
100c4d288:	b.ls	0x100c4d2d4
100c4d28c:	str	x30, [sp, #-0x40]!
100c4d290:	stur	x29, [sp, #-0x8]
100c4d294:	sub	x29, sp, #0x8
100c4d298:	cbz	x0, 0x100c4d2cc
100c4d29c:	ldrsw	x3, [x0]
100c4d2a0:	str	w3, [sp, #0x34]
100c4d2a4:	orr	x0, xzr, #0x4
100c4d2a8:	adrp	x1, 31847 ; 0x1088b4000
100c4d2ac:	add	x1, x1, #0x8f0
100c4d2b0:	orr	x2, xzr, #0x1
100c4d2b4:	bl	0x100023230
100c4d2b8:	ldrsw	x3, [sp, #0x34]
100c4d2bc:	str	w3, [x0]
100c4d2c0:	ldur	x29, [sp, #-0x8]
100c4d2c4:	ldr	x30, [sp], #0x40
100c4d2c8:	ret
100c4d2cc:	bl	0x10001bac0
100c4d2d0:	nop
100c4d2d4:	str	x0, [sp, #0x8]
100c4d2d8:	mov	x3, x30
100c4d2dc:	bl	0x10008fe50
100c4d2e0:	ldr	x0, [sp, #0x8]
100c4d2e4:	b	0x100c4d280
100c4d2e8:	udf	#0x0
100c4d2ec:	udf	#0x0

# ====== 0x100c4d2f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ThemeMode).EnumDescriptor ======
100c4d2f0:	ldr	x16, [x28, #0x10]
100c4d2f4:	cmp	sp, x16
100c4d2f8:	b.ls	0x100c4d35c
100c4d2fc:	str	x30, [sp, #-0x50]!
100c4d300:	stur	x29, [sp, #-0x8]
100c4d304:	sub	x29, sp, #0x8
100c4d308:	cbz	x0, 0x100c4d354
100c4d30c:	bl	0x100c4b580
100c4d310:	str	x0, [sp, #0x40]
100c4d314:	stp	x1, x2, [sp, #0x30]
100c4d318:	orr	x0, xzr, #0x8
100c4d31c:	adrp	x1, 30725 ; 0x108452000
100c4d320:	add	x1, x1, #0x500
100c4d324:	orr	x2, xzr, #0x1
100c4d328:	bl	0x100023230
100c4d32c:	orr	x1, xzr, #0x2
100c4d330:	str	x1, [x0]
100c4d334:	ldp	x1, x2, [sp, #0x30]
100c4d338:	mov	x3, x0
100c4d33c:	orr	x4, xzr, #0x1
100c4d340:	mov	x5, x4
100c4d344:	ldr	x0, [sp, #0x40]
100c4d348:	ldur	x29, [sp, #-0x8]
100c4d34c:	ldr	x30, [sp], #0x50
100c4d350:	ret
100c4d354:	bl	0x10001bac0
100c4d358:	nop
100c4d35c:	str	x0, [sp, #0x8]
100c4d360:	mov	x3, x30
100c4d364:	bl	0x10008fe50
100c4d368:	ldr	x0, [sp, #0x8]
100c4d36c:	b	0x100c4d2f0

# ====== 0x100c4d370  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ThemeMode).Number ======
100c4d370:	ldr	x16, [x28, #0x10]
100c4d374:	cmp	sp, x16
100c4d378:	b.ls	0x100c4d3a4
100c4d37c:	str	x30, [sp, #-0x10]!
100c4d380:	stur	x29, [sp, #-0x8]
100c4d384:	sub	x29, sp, #0x8
100c4d388:	cbz	x0, 0x100c4d39c
100c4d38c:	ldrsw	x0, [x0]
100c4d390:	ldur	x29, [sp, #-0x8]
100c4d394:	ldr	x30, [sp], #0x10
100c4d398:	ret
100c4d39c:	bl	0x10001bac0
100c4d3a0:	nop
100c4d3a4:	str	x0, [sp, #0x8]
100c4d3a8:	mov	x3, x30
100c4d3ac:	bl	0x10008fe50
100c4d3b0:	ldr	x0, [sp, #0x8]
100c4d3b4:	b	0x100c4d370
100c4d3b8:	udf	#0x0
100c4d3bc:	udf	#0x0

# ====== 0x100c4d3c0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ThemeMode).String ======
100c4d3c0:	ldr	x16, [x28, #0x10]
100c4d3c4:	cmp	sp, x16
100c4d3c8:	b.ls	0x100c4d3f8
100c4d3cc:	str	x30, [sp, #-0x20]!
100c4d3d0:	stur	x29, [sp, #-0x8]
100c4d3d4:	sub	x29, sp, #0x8
100c4d3d8:	cbz	x0, 0x100c4d3f0
100c4d3dc:	ldrsw	x0, [x0]
100c4d3e0:	bl	0x100c469d0
100c4d3e4:	ldur	x29, [sp, #-0x8]
100c4d3e8:	ldr	x30, [sp], #0x20
100c4d3ec:	ret
100c4d3f0:	bl	0x10001bac0
100c4d3f4:	nop
100c4d3f8:	str	x0, [sp, #0x8]
100c4d3fc:	mov	x3, x30
100c4d400:	bl	0x10008fe50
100c4d404:	ldr	x0, [sp, #0x8]
100c4d408:	b	0x100c4d3c0
100c4d40c:	udf	#0x0

# ====== 0x100c4d410  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ThemeMode).Type ======
100c4d410:	ldr	x16, [x28, #0x10]
100c4d414:	cmp	sp, x16
100c4d418:	b.ls	0x100c4d464
100c4d41c:	str	x30, [sp, #-0x10]!
100c4d420:	stur	x29, [sp, #-0x8]
100c4d424:	sub	x29, sp, #0x8
100c4d428:	cbz	x0, 0x100c4d45c
100c4d42c:	adrp	x27, 46623 ; 0x10c26c000
100c4d430:	add	x27, x27, #0x460
100c4d434:	ldp	x2, x3, [x27]
100c4d438:	cmp	x3, #0x2
100c4d43c:	b.ls	0x100c4d458
100c4d440:	add	x1, x2, #0x40
100c4d444:	adrp	x0, 33600 ; 0x108f8d000
100c4d448:	add	x0, x0, #0xcb8
100c4d44c:	ldur	x29, [sp, #-0x8]
100c4d450:	ldr	x30, [sp], #0x10
100c4d454:	ret
100c4d458:	bl	0x1000920b0
100c4d45c:	bl	0x10001bac0
100c4d460:	nop
100c4d464:	str	x0, [sp, #0x8]
100c4d468:	mov	x3, x30
100c4d46c:	bl	0x10008fe50
100c4d470:	ldr	x0, [sp, #0x8]
100c4d474:	b	0x100c4d410
100c4d478:	udf	#0x0
100c4d47c:	udf	#0x0

# ====== 0x100c4d480  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ConversationWidth).Descriptor ======
100c4d480:	ldr	x16, [x28, #0x10]
100c4d484:	cmp	sp, x16
100c4d488:	b.ls	0x100c4d4d0
100c4d48c:	str	x30, [sp, #-0x20]!
100c4d490:	stur	x29, [sp, #-0x8]
100c4d494:	sub	x29, sp, #0x8
100c4d498:	cbz	x0, 0x100c4d4c8
100c4d49c:	adrp	x27, 46623 ; 0x10c26c000
100c4d4a0:	add	x27, x27, #0x460
100c4d4a4:	ldp	x1, x2, [x27]
100c4d4a8:	cmp	x2, #0x3
100c4d4ac:	b.ls	0x100c4d4c4
100c4d4b0:	add	x0, x1, #0x60
100c4d4b4:	bl	0x100467c10
100c4d4b8:	ldur	x29, [sp, #-0x8]
100c4d4bc:	ldr	x30, [sp], #0x20
100c4d4c0:	ret
100c4d4c4:	bl	0x1000920b0
100c4d4c8:	bl	0x10001bac0
100c4d4cc:	nop
100c4d4d0:	str	x0, [sp, #0x8]
100c4d4d4:	mov	x3, x30
100c4d4d8:	bl	0x10008fe50
100c4d4dc:	ldr	x0, [sp, #0x8]
100c4d4e0:	b	0x100c4d480
100c4d4e4:	udf	#0x0
100c4d4e8:	udf	#0x0
100c4d4ec:	udf	#0x0

# ====== 0x100c4d4f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ConversationWidth).Enum ======
100c4d4f0:	ldr	x16, [x28, #0x10]
100c4d4f4:	cmp	sp, x16
100c4d4f8:	b.ls	0x100c4d544
100c4d4fc:	str	x30, [sp, #-0x40]!
100c4d500:	stur	x29, [sp, #-0x8]
100c4d504:	sub	x29, sp, #0x8
100c4d508:	cbz	x0, 0x100c4d53c
100c4d50c:	ldrsw	x3, [x0]
100c4d510:	str	w3, [sp, #0x34]
100c4d514:	orr	x0, xzr, #0x4
100c4d518:	adrp	x1, 31847 ; 0x1088b4000
100c4d51c:	add	x1, x1, #0x490
100c4d520:	orr	x2, xzr, #0x1
100c4d524:	bl	0x100023230
100c4d528:	ldrsw	x3, [sp, #0x34]
100c4d52c:	str	w3, [x0]
100c4d530:	ldur	x29, [sp, #-0x8]
100c4d534:	ldr	x30, [sp], #0x40
100c4d538:	ret
100c4d53c:	bl	0x10001bac0
100c4d540:	nop
100c4d544:	str	x0, [sp, #0x8]
100c4d548:	mov	x3, x30
100c4d54c:	bl	0x10008fe50
100c4d550:	ldr	x0, [sp, #0x8]
100c4d554:	b	0x100c4d4f0
100c4d558:	udf	#0x0
100c4d55c:	udf	#0x0

# ====== 0x100c4d560  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ConversationWidth).EnumDescriptor ======
100c4d560:	ldr	x16, [x28, #0x10]
100c4d564:	cmp	sp, x16
100c4d568:	b.ls	0x100c4d5cc
100c4d56c:	str	x30, [sp, #-0x50]!
100c4d570:	stur	x29, [sp, #-0x8]
100c4d574:	sub	x29, sp, #0x8
100c4d578:	cbz	x0, 0x100c4d5c4
100c4d57c:	bl	0x100c4b580
100c4d580:	str	x0, [sp, #0x40]
100c4d584:	stp	x1, x2, [sp, #0x30]
100c4d588:	orr	x0, xzr, #0x8
100c4d58c:	adrp	x1, 30725 ; 0x108452000
100c4d590:	add	x1, x1, #0x500
100c4d594:	orr	x2, xzr, #0x1
100c4d598:	bl	0x100023230
100c4d59c:	orr	x1, xzr, #0x3
100c4d5a0:	str	x1, [x0]
100c4d5a4:	ldp	x1, x2, [sp, #0x30]
100c4d5a8:	mov	x3, x0
100c4d5ac:	orr	x4, xzr, #0x1
100c4d5b0:	mov	x5, x4
100c4d5b4:	ldr	x0, [sp, #0x40]
100c4d5b8:	ldur	x29, [sp, #-0x8]
100c4d5bc:	ldr	x30, [sp], #0x50
100c4d5c0:	ret
100c4d5c4:	bl	0x10001bac0
100c4d5c8:	nop
100c4d5cc:	str	x0, [sp, #0x8]
100c4d5d0:	mov	x3, x30
100c4d5d4:	bl	0x10008fe50
100c4d5d8:	ldr	x0, [sp, #0x8]
100c4d5dc:	b	0x100c4d560

# ====== 0x100c4d5e0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ConversationWidth).Number ======
100c4d5e0:	ldr	x16, [x28, #0x10]
100c4d5e4:	cmp	sp, x16
100c4d5e8:	b.ls	0x100c4d614
100c4d5ec:	str	x30, [sp, #-0x10]!
100c4d5f0:	stur	x29, [sp, #-0x8]
100c4d5f4:	sub	x29, sp, #0x8
100c4d5f8:	cbz	x0, 0x100c4d60c
100c4d5fc:	ldrsw	x0, [x0]
100c4d600:	ldur	x29, [sp, #-0x8]
100c4d604:	ldr	x30, [sp], #0x10
100c4d608:	ret
100c4d60c:	bl	0x10001bac0
100c4d610:	nop
100c4d614:	str	x0, [sp, #0x8]
100c4d618:	mov	x3, x30
100c4d61c:	bl	0x10008fe50
100c4d620:	ldr	x0, [sp, #0x8]
100c4d624:	b	0x100c4d5e0
100c4d628:	udf	#0x0
100c4d62c:	udf	#0x0

# ====== 0x100c4d630  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ConversationWidth).String ======
100c4d630:	ldr	x16, [x28, #0x10]
100c4d634:	cmp	sp, x16
100c4d638:	b.ls	0x100c4d668
100c4d63c:	str	x30, [sp, #-0x20]!
100c4d640:	stur	x29, [sp, #-0x8]
100c4d644:	sub	x29, sp, #0x8
100c4d648:	cbz	x0, 0x100c4d660
100c4d64c:	ldrsw	x0, [x0]
100c4d650:	bl	0x100c46be0
100c4d654:	ldur	x29, [sp, #-0x8]
100c4d658:	ldr	x30, [sp], #0x20
100c4d65c:	ret
100c4d660:	bl	0x10001bac0
100c4d664:	nop
100c4d668:	str	x0, [sp, #0x8]
100c4d66c:	mov	x3, x30
100c4d670:	bl	0x10008fe50
100c4d674:	ldr	x0, [sp, #0x8]
100c4d678:	b	0x100c4d630
100c4d67c:	udf	#0x0

# ====== 0x100c4d680  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ConversationWidth).Type ======
100c4d680:	ldr	x16, [x28, #0x10]
100c4d684:	cmp	sp, x16
100c4d688:	b.ls	0x100c4d6d4
100c4d68c:	str	x30, [sp, #-0x10]!
100c4d690:	stur	x29, [sp, #-0x8]
100c4d694:	sub	x29, sp, #0x8
100c4d698:	cbz	x0, 0x100c4d6cc
100c4d69c:	adrp	x27, 46623 ; 0x10c26c000
100c4d6a0:	add	x27, x27, #0x460
100c4d6a4:	ldp	x2, x3, [x27]
100c4d6a8:	cmp	x3, #0x3
100c4d6ac:	b.ls	0x100c4d6c8
100c4d6b0:	add	x1, x2, #0x60
100c4d6b4:	adrp	x0, 33600 ; 0x108f8d000
100c4d6b8:	add	x0, x0, #0xcb8
100c4d6bc:	ldur	x29, [sp, #-0x8]
100c4d6c0:	ldr	x30, [sp], #0x10
100c4d6c4:	ret
100c4d6c8:	bl	0x1000920b0
100c4d6cc:	bl	0x10001bac0
100c4d6d0:	nop
100c4d6d4:	str	x0, [sp, #0x8]
100c4d6d8:	mov	x3, x30
100c4d6dc:	bl	0x10008fe50
100c4d6e0:	ldr	x0, [sp, #0x8]
100c4d6e4:	b	0x100c4d680
100c4d6e8:	udf	#0x0
100c4d6ec:	udf	#0x0

# ====== 0x100c4d6f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*TerminalPlacement).Descriptor ======
100c4d6f0:	ldr	x16, [x28, #0x10]
100c4d6f4:	cmp	sp, x16
100c4d6f8:	b.ls	0x100c4d740
100c4d6fc:	str	x30, [sp, #-0x20]!
100c4d700:	stur	x29, [sp, #-0x8]
100c4d704:	sub	x29, sp, #0x8
100c4d708:	cbz	x0, 0x100c4d738
100c4d70c:	adrp	x27, 46623 ; 0x10c26c000
100c4d710:	add	x27, x27, #0x460
100c4d714:	ldp	x1, x2, [x27]
100c4d718:	cmp	x2, #0x4
100c4d71c:	b.ls	0x100c4d734
100c4d720:	add	x0, x1, #0x80
100c4d724:	bl	0x100467c10
100c4d728:	ldur	x29, [sp, #-0x8]
100c4d72c:	ldr	x30, [sp], #0x20
100c4d730:	ret
100c4d734:	bl	0x1000920b0
100c4d738:	bl	0x10001bac0
100c4d73c:	nop
100c4d740:	str	x0, [sp, #0x8]
100c4d744:	mov	x3, x30
100c4d748:	bl	0x10008fe50
100c4d74c:	ldr	x0, [sp, #0x8]
100c4d750:	b	0x100c4d6f0
100c4d754:	udf	#0x0
100c4d758:	udf	#0x0
100c4d75c:	udf	#0x0

# ====== 0x100c4d760  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*TerminalPlacement).Enum ======
100c4d760:	ldr	x16, [x28, #0x10]
100c4d764:	cmp	sp, x16
100c4d768:	b.ls	0x100c4d7b4
100c4d76c:	str	x30, [sp, #-0x40]!
100c4d770:	stur	x29, [sp, #-0x8]
100c4d774:	sub	x29, sp, #0x8
100c4d778:	cbz	x0, 0x100c4d7ac
100c4d77c:	ldrsw	x3, [x0]
100c4d780:	str	w3, [sp, #0x34]
100c4d784:	orr	x0, xzr, #0x4
100c4d788:	adrp	x1, 31847 ; 0x1088b4000
100c4d78c:	add	x1, x1, #0x850
100c4d790:	orr	x2, xzr, #0x1
100c4d794:	bl	0x100023230
100c4d798:	ldrsw	x3, [sp, #0x34]
100c4d79c:	str	w3, [x0]
100c4d7a0:	ldur	x29, [sp, #-0x8]
100c4d7a4:	ldr	x30, [sp], #0x40
100c4d7a8:	ret
100c4d7ac:	bl	0x10001bac0
100c4d7b0:	nop
100c4d7b4:	str	x0, [sp, #0x8]
100c4d7b8:	mov	x3, x30
100c4d7bc:	bl	0x10008fe50
100c4d7c0:	ldr	x0, [sp, #0x8]
100c4d7c4:	b	0x100c4d760
100c4d7c8:	udf	#0x0
100c4d7cc:	udf	#0x0

# ====== 0x100c4d7d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*TerminalPlacement).EnumDescriptor ======
100c4d7d0:	ldr	x16, [x28, #0x10]
100c4d7d4:	cmp	sp, x16
100c4d7d8:	b.ls	0x100c4d83c
100c4d7dc:	str	x30, [sp, #-0x50]!
100c4d7e0:	stur	x29, [sp, #-0x8]
100c4d7e4:	sub	x29, sp, #0x8
100c4d7e8:	cbz	x0, 0x100c4d834
100c4d7ec:	bl	0x100c4b580
100c4d7f0:	str	x0, [sp, #0x40]
100c4d7f4:	stp	x1, x2, [sp, #0x30]
100c4d7f8:	orr	x0, xzr, #0x8
100c4d7fc:	adrp	x1, 30725 ; 0x108452000
100c4d800:	add	x1, x1, #0x500
100c4d804:	orr	x2, xzr, #0x1
100c4d808:	bl	0x100023230
100c4d80c:	orr	x1, xzr, #0x4
100c4d810:	str	x1, [x0]
100c4d814:	ldp	x1, x2, [sp, #0x30]
100c4d818:	mov	x3, x0
100c4d81c:	orr	x4, xzr, #0x1
100c4d820:	mov	x5, x4
100c4d824:	ldr	x0, [sp, #0x40]
100c4d828:	ldur	x29, [sp, #-0x8]
100c4d82c:	ldr	x30, [sp], #0x50
100c4d830:	ret
100c4d834:	bl	0x10001bac0
100c4d838:	nop
100c4d83c:	str	x0, [sp, #0x8]
100c4d840:	mov	x3, x30
100c4d844:	bl	0x10008fe50
100c4d848:	ldr	x0, [sp, #0x8]
100c4d84c:	b	0x100c4d7d0

# ====== 0x100c4d850  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*TerminalPlacement).Number ======
100c4d850:	ldr	x16, [x28, #0x10]
100c4d854:	cmp	sp, x16
100c4d858:	b.ls	0x100c4d884
100c4d85c:	str	x30, [sp, #-0x10]!
100c4d860:	stur	x29, [sp, #-0x8]
100c4d864:	sub	x29, sp, #0x8
100c4d868:	cbz	x0, 0x100c4d87c
100c4d86c:	ldrsw	x0, [x0]
100c4d870:	ldur	x29, [sp, #-0x8]
100c4d874:	ldr	x30, [sp], #0x10
100c4d878:	ret
100c4d87c:	bl	0x10001bac0
100c4d880:	nop
100c4d884:	str	x0, [sp, #0x8]
100c4d888:	mov	x3, x30
100c4d88c:	bl	0x10008fe50
100c4d890:	ldr	x0, [sp, #0x8]
100c4d894:	b	0x100c4d850
100c4d898:	udf	#0x0
100c4d89c:	udf	#0x0

# ====== 0x100c4d8a0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*TerminalPlacement).String ======
100c4d8a0:	ldr	x16, [x28, #0x10]
100c4d8a4:	cmp	sp, x16
100c4d8a8:	b.ls	0x100c4d8d8
100c4d8ac:	str	x30, [sp, #-0x20]!
100c4d8b0:	stur	x29, [sp, #-0x8]
100c4d8b4:	sub	x29, sp, #0x8
100c4d8b8:	cbz	x0, 0x100c4d8d0
100c4d8bc:	ldrsw	x0, [x0]
100c4d8c0:	bl	0x100c46df0
100c4d8c4:	ldur	x29, [sp, #-0x8]
100c4d8c8:	ldr	x30, [sp], #0x20
100c4d8cc:	ret
100c4d8d0:	bl	0x10001bac0
100c4d8d4:	nop
100c4d8d8:	str	x0, [sp, #0x8]
100c4d8dc:	mov	x3, x30
100c4d8e0:	bl	0x10008fe50
100c4d8e4:	ldr	x0, [sp, #0x8]
100c4d8e8:	b	0x100c4d8a0
100c4d8ec:	udf	#0x0

# ====== 0x100c4d8f0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*TerminalPlacement).Type ======
100c4d8f0:	ldr	x16, [x28, #0x10]
100c4d8f4:	cmp	sp, x16
100c4d8f8:	b.ls	0x100c4d944
100c4d8fc:	str	x30, [sp, #-0x10]!
100c4d900:	stur	x29, [sp, #-0x8]
100c4d904:	sub	x29, sp, #0x8
100c4d908:	cbz	x0, 0x100c4d93c
100c4d90c:	adrp	x27, 46623 ; 0x10c26c000
100c4d910:	add	x27, x27, #0x460
100c4d914:	ldp	x2, x3, [x27]
100c4d918:	cmp	x3, #0x4
100c4d91c:	b.ls	0x100c4d938
100c4d920:	add	x1, x2, #0x80
100c4d924:	adrp	x0, 33600 ; 0x108f8d000
100c4d928:	add	x0, x0, #0xcb8
100c4d92c:	ldur	x29, [sp, #-0x8]
100c4d930:	ldr	x30, [sp], #0x10
100c4d934:	ret
100c4d938:	bl	0x1000920b0
100c4d93c:	bl	0x10001bac0
100c4d940:	nop
100c4d944:	str	x0, [sp, #0x8]
100c4d948:	mov	x3, x30
100c4d94c:	bl	0x10008fe50
100c4d950:	ldr	x0, [sp, #0x8]
100c4d954:	b	0x100c4d8f0
100c4d958:	udf	#0x0
100c4d95c:	udf	#0x0

# ====== 0x100c4d960  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*AgentOnboardingState).Descriptor ======
100c4d960:	ldr	x16, [x28, #0x10]
100c4d964:	cmp	sp, x16
100c4d968:	b.ls	0x100c4d9b0
100c4d96c:	str	x30, [sp, #-0x20]!
100c4d970:	stur	x29, [sp, #-0x8]
100c4d974:	sub	x29, sp, #0x8
100c4d978:	cbz	x0, 0x100c4d9a8
100c4d97c:	adrp	x27, 46623 ; 0x10c26c000
100c4d980:	add	x27, x27, #0x460
100c4d984:	ldp	x1, x2, [x27]
100c4d988:	cmp	x2, #0x5
100c4d98c:	b.ls	0x100c4d9a4
100c4d990:	add	x0, x1, #0xa0
100c4d994:	bl	0x100467c10
100c4d998:	ldur	x29, [sp, #-0x8]
100c4d99c:	ldr	x30, [sp], #0x20
100c4d9a0:	ret
100c4d9a4:	bl	0x1000920b0
100c4d9a8:	bl	0x10001bac0
100c4d9ac:	nop
100c4d9b0:	str	x0, [sp, #0x8]
100c4d9b4:	mov	x3, x30
100c4d9b8:	bl	0x10008fe50
100c4d9bc:	ldr	x0, [sp, #0x8]
100c4d9c0:	b	0x100c4d960
100c4d9c4:	udf	#0x0
100c4d9c8:	udf	#0x0
100c4d9cc:	udf	#0x0

# ====== 0x100c4d9d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*AgentOnboardingState).Enum ======
100c4d9d0:	ldr	x16, [x28, #0x10]
100c4d9d4:	cmp	sp, x16
100c4d9d8:	b.ls	0x100c4da24
100c4d9dc:	str	x30, [sp, #-0x40]!
100c4d9e0:	stur	x29, [sp, #-0x8]
100c4d9e4:	sub	x29, sp, #0x8
100c4d9e8:	cbz	x0, 0x100c4da1c
100c4d9ec:	ldrsw	x3, [x0]
100c4d9f0:	str	w3, [sp, #0x34]
100c4d9f4:	orr	x0, xzr, #0x4
100c4d9f8:	adrp	x1, 31847 ; 0x1088b4000
100c4d9fc:	add	x1, x1, #0x3f0
100c4da00:	orr	x2, xzr, #0x1
100c4da04:	bl	0x100023230
100c4da08:	ldrsw	x3, [sp, #0x34]
100c4da0c:	str	w3, [x0]
100c4da10:	ldur	x29, [sp, #-0x8]
100c4da14:	ldr	x30, [sp], #0x40
100c4da18:	ret
100c4da1c:	bl	0x10001bac0
100c4da20:	nop
100c4da24:	str	x0, [sp, #0x8]
100c4da28:	mov	x3, x30
100c4da2c:	bl	0x10008fe50
100c4da30:	ldr	x0, [sp, #0x8]
100c4da34:	b	0x100c4d9d0
100c4da38:	udf	#0x0
100c4da3c:	udf	#0x0

# ====== 0x100c4da40  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*AgentOnboardingState).EnumDescriptor ======
100c4da40:	ldr	x16, [x28, #0x10]
100c4da44:	cmp	sp, x16
100c4da48:	b.ls	0x100c4daac
100c4da4c:	str	x30, [sp, #-0x50]!
100c4da50:	stur	x29, [sp, #-0x8]
100c4da54:	sub	x29, sp, #0x8
100c4da58:	cbz	x0, 0x100c4daa4
100c4da5c:	bl	0x100c4b580
100c4da60:	str	x0, [sp, #0x40]
100c4da64:	stp	x1, x2, [sp, #0x30]
100c4da68:	orr	x0, xzr, #0x8
100c4da6c:	adrp	x1, 30725 ; 0x108452000
100c4da70:	add	x1, x1, #0x500
100c4da74:	orr	x2, xzr, #0x1
100c4da78:	bl	0x100023230
100c4da7c:	mov	x1, #0x5
100c4da80:	str	x1, [x0]
100c4da84:	ldp	x1, x2, [sp, #0x30]
100c4da88:	mov	x3, x0
100c4da8c:	orr	x4, xzr, #0x1
100c4da90:	mov	x5, x4
100c4da94:	ldr	x0, [sp, #0x40]
100c4da98:	ldur	x29, [sp, #-0x8]
100c4da9c:	ldr	x30, [sp], #0x50
100c4daa0:	ret
100c4daa4:	bl	0x10001bac0
100c4daa8:	nop
100c4daac:	str	x0, [sp, #0x8]
100c4dab0:	mov	x3, x30
100c4dab4:	bl	0x10008fe50
100c4dab8:	ldr	x0, [sp, #0x8]
100c4dabc:	b	0x100c4da40

# ====== 0x100c4dac0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*AgentOnboardingState).Number ======
100c4dac0:	ldr	x16, [x28, #0x10]
100c4dac4:	cmp	sp, x16
100c4dac8:	b.ls	0x100c4daf4
100c4dacc:	str	x30, [sp, #-0x10]!
100c4dad0:	stur	x29, [sp, #-0x8]
100c4dad4:	sub	x29, sp, #0x8
100c4dad8:	cbz	x0, 0x100c4daec
100c4dadc:	ldrsw	x0, [x0]
100c4dae0:	ldur	x29, [sp, #-0x8]
100c4dae4:	ldr	x30, [sp], #0x10
100c4dae8:	ret
100c4daec:	bl	0x10001bac0
100c4daf0:	nop
100c4daf4:	str	x0, [sp, #0x8]
100c4daf8:	mov	x3, x30
100c4dafc:	bl	0x10008fe50
100c4db00:	ldr	x0, [sp, #0x8]
100c4db04:	b	0x100c4dac0
100c4db08:	udf	#0x0
100c4db0c:	udf	#0x0

# ====== 0x100c4db10  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*AgentOnboardingState).String ======
100c4db10:	ldr	x16, [x28, #0x10]
100c4db14:	cmp	sp, x16
100c4db18:	b.ls	0x100c4db48
100c4db1c:	str	x30, [sp, #-0x20]!
100c4db20:	stur	x29, [sp, #-0x8]
100c4db24:	sub	x29, sp, #0x8
100c4db28:	cbz	x0, 0x100c4db40
100c4db2c:	ldrsw	x0, [x0]
100c4db30:	bl	0x100c47000
100c4db34:	ldur	x29, [sp, #-0x8]
100c4db38:	ldr	x30, [sp], #0x20
100c4db3c:	ret
100c4db40:	bl	0x10001bac0
100c4db44:	nop
100c4db48:	str	x0, [sp, #0x8]
100c4db4c:	mov	x3, x30
100c4db50:	bl	0x10008fe50
100c4db54:	ldr	x0, [sp, #0x8]
100c4db58:	b	0x100c4db10
100c4db5c:	udf	#0x0

# ====== 0x100c4db60  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*AgentOnboardingState).Type ======
100c4db60:	ldr	x16, [x28, #0x10]
100c4db64:	cmp	sp, x16
100c4db68:	b.ls	0x100c4dbb4
100c4db6c:	str	x30, [sp, #-0x10]!
100c4db70:	stur	x29, [sp, #-0x8]
100c4db74:	sub	x29, sp, #0x8
100c4db78:	cbz	x0, 0x100c4dbac
100c4db7c:	adrp	x27, 46623 ; 0x10c26c000
100c4db80:	add	x27, x27, #0x460
100c4db84:	ldp	x2, x3, [x27]
100c4db88:	cmp	x3, #0x5
100c4db8c:	b.ls	0x100c4dba8
100c4db90:	add	x1, x2, #0xa0
100c4db94:	adrp	x0, 33600 ; 0x108f8d000
100c4db98:	add	x0, x0, #0xcb8
100c4db9c:	ldur	x29, [sp, #-0x8]
100c4dba0:	ldr	x30, [sp], #0x10
100c4dba4:	ret
100c4dba8:	bl	0x1000920b0
100c4dbac:	bl	0x10001bac0
100c4dbb0:	nop
100c4dbb4:	str	x0, [sp, #0x8]
100c4dbb8:	mov	x3, x30
100c4dbbc:	bl	0x10008fe50
100c4dbc0:	ldr	x0, [sp, #0x8]
100c4dbc4:	b	0x100c4db60
100c4dbc8:	udf	#0x0
100c4dbcc:	udf	#0x0

# ====== 0x100c4dbd0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ProductSkin).Descriptor ======
100c4dbd0:	ldr	x16, [x28, #0x10]
100c4dbd4:	cmp	sp, x16
100c4dbd8:	b.ls	0x100c4dc20
100c4dbdc:	str	x30, [sp, #-0x20]!
100c4dbe0:	stur	x29, [sp, #-0x8]
100c4dbe4:	sub	x29, sp, #0x8
100c4dbe8:	cbz	x0, 0x100c4dc18
100c4dbec:	adrp	x27, 46623 ; 0x10c26c000
100c4dbf0:	add	x27, x27, #0x460
100c4dbf4:	ldp	x1, x2, [x27]
100c4dbf8:	cmp	x2, #0x6
100c4dbfc:	b.ls	0x100c4dc14
100c4dc00:	add	x0, x1, #0xc0
100c4dc04:	bl	0x100467c10
100c4dc08:	ldur	x29, [sp, #-0x8]
100c4dc0c:	ldr	x30, [sp], #0x20
100c4dc10:	ret
100c4dc14:	bl	0x1000920b0
100c4dc18:	bl	0x10001bac0
100c4dc1c:	nop
100c4dc20:	str	x0, [sp, #0x8]
100c4dc24:	mov	x3, x30
100c4dc28:	bl	0x10008fe50
100c4dc2c:	ldr	x0, [sp, #0x8]
100c4dc30:	b	0x100c4dbd0
100c4dc34:	udf	#0x0
100c4dc38:	udf	#0x0
100c4dc3c:	udf	#0x0

# ====== 0x100c4dc40  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ProductSkin).Enum ======
100c4dc40:	ldr	x16, [x28, #0x10]
100c4dc44:	cmp	sp, x16
100c4dc48:	b.ls	0x100c4dc94
100c4dc4c:	str	x30, [sp, #-0x40]!
100c4dc50:	stur	x29, [sp, #-0x8]
100c4dc54:	sub	x29, sp, #0x8
100c4dc58:	cbz	x0, 0x100c4dc8c
100c4dc5c:	ldrsw	x3, [x0]
100c4dc60:	str	w3, [sp, #0x34]
100c4dc64:	orr	x0, xzr, #0x4
100c4dc68:	adrp	x1, 31847 ; 0x1088b4000
100c4dc6c:	add	x1, x1, #0x710
100c4dc70:	orr	x2, xzr, #0x1
100c4dc74:	bl	0x100023230
100c4dc78:	ldrsw	x3, [sp, #0x34]
100c4dc7c:	str	w3, [x0]
100c4dc80:	ldur	x29, [sp, #-0x8]
100c4dc84:	ldr	x30, [sp], #0x40
100c4dc88:	ret
100c4dc8c:	bl	0x10001bac0
100c4dc90:	nop
100c4dc94:	str	x0, [sp, #0x8]
100c4dc98:	mov	x3, x30
100c4dc9c:	bl	0x10008fe50
100c4dca0:	ldr	x0, [sp, #0x8]
100c4dca4:	b	0x100c4dc40
100c4dca8:	udf	#0x0
100c4dcac:	udf	#0x0

# ====== 0x100c4dcb0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ProductSkin).EnumDescriptor ======
100c4dcb0:	ldr	x16, [x28, #0x10]
100c4dcb4:	cmp	sp, x16
100c4dcb8:	b.ls	0x100c4dd1c
100c4dcbc:	str	x30, [sp, #-0x50]!
100c4dcc0:	stur	x29, [sp, #-0x8]
100c4dcc4:	sub	x29, sp, #0x8
100c4dcc8:	cbz	x0, 0x100c4dd14
100c4dccc:	bl	0x100c4b580
100c4dcd0:	str	x0, [sp, #0x40]
100c4dcd4:	stp	x1, x2, [sp, #0x30]
100c4dcd8:	orr	x0, xzr, #0x8
100c4dcdc:	adrp	x1, 30725 ; 0x108452000
100c4dce0:	add	x1, x1, #0x500
100c4dce4:	orr	x2, xzr, #0x1
100c4dce8:	bl	0x100023230
100c4dcec:	orr	x1, xzr, #0x6
100c4dcf0:	str	x1, [x0]
100c4dcf4:	ldp	x1, x2, [sp, #0x30]
100c4dcf8:	mov	x3, x0
100c4dcfc:	orr	x4, xzr, #0x1
100c4dd00:	mov	x5, x4
100c4dd04:	ldr	x0, [sp, #0x40]
100c4dd08:	ldur	x29, [sp, #-0x8]
100c4dd0c:	ldr	x30, [sp], #0x50
100c4dd10:	ret
100c4dd14:	bl	0x10001bac0
100c4dd18:	nop
100c4dd1c:	str	x0, [sp, #0x8]
100c4dd20:	mov	x3, x30
100c4dd24:	bl	0x10008fe50
100c4dd28:	ldr	x0, [sp, #0x8]
100c4dd2c:	b	0x100c4dcb0

# ====== 0x100c4dd30  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ProductSkin).Number ======
100c4dd30:	ldr	x16, [x28, #0x10]
100c4dd34:	cmp	sp, x16
100c4dd38:	b.ls	0x100c4dd64
100c4dd3c:	str	x30, [sp, #-0x10]!
100c4dd40:	stur	x29, [sp, #-0x8]
100c4dd44:	sub	x29, sp, #0x8
100c4dd48:	cbz	x0, 0x100c4dd5c
100c4dd4c:	ldrsw	x0, [x0]
100c4dd50:	ldur	x29, [sp, #-0x8]
100c4dd54:	ldr	x30, [sp], #0x10
100c4dd58:	ret
100c4dd5c:	bl	0x10001bac0
100c4dd60:	nop
100c4dd64:	str	x0, [sp, #0x8]
100c4dd68:	mov	x3, x30
100c4dd6c:	bl	0x10008fe50
100c4dd70:	ldr	x0, [sp, #0x8]
100c4dd74:	b	0x100c4dd30
100c4dd78:	udf	#0x0
100c4dd7c:	udf	#0x0

# ====== 0x100c4dd80  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ProductSkin).String ======
100c4dd80:	ldr	x16, [x28, #0x10]
100c4dd84:	cmp	sp, x16
100c4dd88:	b.ls	0x100c4ddb8
100c4dd8c:	str	x30, [sp, #-0x20]!
100c4dd90:	stur	x29, [sp, #-0x8]
100c4dd94:	sub	x29, sp, #0x8
100c4dd98:	cbz	x0, 0x100c4ddb0
100c4dd9c:	ldrsw	x0, [x0]
100c4dda0:	bl	0x100c47210
100c4dda4:	ldur	x29, [sp, #-0x8]
100c4dda8:	ldr	x30, [sp], #0x20
100c4ddac:	ret
100c4ddb0:	bl	0x10001bac0
100c4ddb4:	nop
100c4ddb8:	str	x0, [sp, #0x8]
100c4ddbc:	mov	x3, x30
100c4ddc0:	bl	0x10008fe50
100c4ddc4:	ldr	x0, [sp, #0x8]
100c4ddc8:	b	0x100c4dd80
100c4ddcc:	udf	#0x0

# ====== 0x100c4ddd0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*ProductSkin).Type ======
100c4ddd0:	ldr	x16, [x28, #0x10]
100c4ddd4:	cmp	sp, x16
100c4ddd8:	b.ls	0x100c4de24
100c4dddc:	str	x30, [sp, #-0x10]!
100c4dde0:	stur	x29, [sp, #-0x8]
100c4dde4:	sub	x29, sp, #0x8
100c4dde8:	cbz	x0, 0x100c4de1c
100c4ddec:	adrp	x27, 46623 ; 0x10c26c000
100c4ddf0:	add	x27, x27, #0x460
100c4ddf4:	ldp	x2, x3, [x27]
100c4ddf8:	cmp	x3, #0x6
100c4ddfc:	b.ls	0x100c4de18
100c4de00:	add	x1, x2, #0xc0
100c4de04:	adrp	x0, 33600 ; 0x108f8d000
100c4de08:	add	x0, x0, #0xcb8
100c4de0c:	ldur	x29, [sp, #-0x8]
100c4de10:	ldr	x30, [sp], #0x10
100c4de14:	ret
100c4de18:	bl	0x1000920b0
100c4de1c:	bl	0x10001bac0
100c4de20:	nop
100c4de24:	str	x0, [sp, #0x8]
100c4de28:	mov	x3, x30
100c4de2c:	bl	0x10008fe50
100c4de30:	ldr	x0, [sp, #0x8]
100c4de34:	b	0x100c4ddd0
100c4de38:	udf	#0x0
100c4de3c:	udf	#0x0

# ====== 0x100c4de40  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*MigrationID).Descriptor ======
100c4de40:	ldr	x16, [x28, #0x10]
100c4de44:	cmp	sp, x16
100c4de48:	b.ls	0x100c4de90
100c4de4c:	str	x30, [sp, #-0x20]!
100c4de50:	stur	x29, [sp, #-0x8]
100c4de54:	sub	x29, sp, #0x8
100c4de58:	cbz	x0, 0x100c4de88
100c4de5c:	adrp	x27, 46623 ; 0x10c26c000
100c4de60:	add	x27, x27, #0x460
100c4de64:	ldp	x1, x2, [x27]
100c4de68:	cmp	x2, #0x7
100c4de6c:	b.ls	0x100c4de84
100c4de70:	add	x0, x1, #0xe0
100c4de74:	bl	0x100467c10
100c4de78:	ldur	x29, [sp, #-0x8]
100c4de7c:	ldr	x30, [sp], #0x20
100c4de80:	ret
100c4de84:	bl	0x1000920b0
100c4de88:	bl	0x10001bac0
100c4de8c:	nop
100c4de90:	str	x0, [sp, #0x8]
100c4de94:	mov	x3, x30
100c4de98:	bl	0x10008fe50
100c4de9c:	ldr	x0, [sp, #0x8]
100c4dea0:	b	0x100c4de40
100c4dea4:	udf	#0x0
100c4dea8:	udf	#0x0
100c4deac:	udf	#0x0

# ====== 0x100c4deb0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*MigrationID).Enum ======
100c4deb0:	ldr	x16, [x28, #0x10]
100c4deb4:	cmp	sp, x16
100c4deb8:	b.ls	0x100c4df04
100c4debc:	str	x30, [sp, #-0x40]!
100c4dec0:	stur	x29, [sp, #-0x8]
100c4dec4:	sub	x29, sp, #0x8
100c4dec8:	cbz	x0, 0x100c4defc
100c4decc:	ldrsw	x3, [x0]
100c4ded0:	str	w3, [sp, #0x34]
100c4ded4:	orr	x0, xzr, #0x4
100c4ded8:	adrp	x1, 31847 ; 0x1088b4000
100c4dedc:	add	x1, x1, #0x530
100c4dee0:	orr	x2, xzr, #0x1
100c4dee4:	bl	0x100023230
100c4dee8:	ldrsw	x3, [sp, #0x34]
100c4deec:	str	w3, [x0]
100c4def0:	ldur	x29, [sp, #-0x8]
100c4def4:	ldr	x30, [sp], #0x40
100c4def8:	ret
100c4defc:	bl	0x10001bac0
100c4df00:	nop
100c4df04:	str	x0, [sp, #0x8]
100c4df08:	mov	x3, x30
100c4df0c:	bl	0x10008fe50
100c4df10:	ldr	x0, [sp, #0x8]
100c4df14:	b	0x100c4deb0
100c4df18:	udf	#0x0
100c4df1c:	udf	#0x0

# ====== 0x100c4df20  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*MigrationID).EnumDescriptor ======
100c4df20:	ldr	x16, [x28, #0x10]
100c4df24:	cmp	sp, x16
100c4df28:	b.ls	0x100c4df8c
100c4df2c:	str	x30, [sp, #-0x50]!
100c4df30:	stur	x29, [sp, #-0x8]
100c4df34:	sub	x29, sp, #0x8
100c4df38:	cbz	x0, 0x100c4df84
100c4df3c:	bl	0x100c4b580
100c4df40:	str	x0, [sp, #0x40]
100c4df44:	stp	x1, x2, [sp, #0x30]
100c4df48:	orr	x0, xzr, #0x8
100c4df4c:	adrp	x1, 30725 ; 0x108452000
100c4df50:	add	x1, x1, #0x500
100c4df54:	orr	x2, xzr, #0x1
100c4df58:	bl	0x100023230
100c4df5c:	orr	x1, xzr, #0x7
100c4df60:	str	x1, [x0]
100c4df64:	ldp	x1, x2, [sp, #0x30]
100c4df68:	mov	x3, x0
100c4df6c:	orr	x4, xzr, #0x1
100c4df70:	mov	x5, x4
100c4df74:	ldr	x0, [sp, #0x40]
100c4df78:	ldur	x29, [sp, #-0x8]
100c4df7c:	ldr	x30, [sp], #0x50
100c4df80:	ret
100c4df84:	bl	0x10001bac0
100c4df88:	nop
100c4df8c:	str	x0, [sp, #0x8]
100c4df90:	mov	x3, x30
100c4df94:	bl	0x10008fe50
100c4df98:	ldr	x0, [sp, #0x8]
100c4df9c:	b	0x100c4df20

# ====== 0x100c4dfa0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*MigrationID).Number ======
100c4dfa0:	ldr	x16, [x28, #0x10]
100c4dfa4:	cmp	sp, x16
100c4dfa8:	b.ls	0x100c4dfd4
100c4dfac:	str	x30, [sp, #-0x10]!
100c4dfb0:	stur	x29, [sp, #-0x8]
100c4dfb4:	sub	x29, sp, #0x8
100c4dfb8:	cbz	x0, 0x100c4dfcc
100c4dfbc:	ldrsw	x0, [x0]
100c4dfc0:	ldur	x29, [sp, #-0x8]
100c4dfc4:	ldr	x30, [sp], #0x10
100c4dfc8:	ret
100c4dfcc:	bl	0x10001bac0
100c4dfd0:	nop
100c4dfd4:	str	x0, [sp, #0x8]
100c4dfd8:	mov	x3, x30
100c4dfdc:	bl	0x10008fe50
100c4dfe0:	ldr	x0, [sp, #0x8]
100c4dfe4:	b	0x100c4dfa0
100c4dfe8:	udf	#0x0
100c4dfec:	udf	#0x0

# ====== 0x100c4dff0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*MigrationID).String ======
100c4dff0:	ldr	x16, [x28, #0x10]
100c4dff4:	cmp	sp, x16
100c4dff8:	b.ls	0x100c4e028
100c4dffc:	str	x30, [sp, #-0x20]!
100c4e000:	stur	x29, [sp, #-0x8]
100c4e004:	sub	x29, sp, #0x8
100c4e008:	cbz	x0, 0x100c4e020
100c4e00c:	ldrsw	x0, [x0]
100c4e010:	bl	0x100c47420
100c4e014:	ldur	x29, [sp, #-0x8]
100c4e018:	ldr	x30, [sp], #0x20
100c4e01c:	ret
100c4e020:	bl	0x10001bac0
100c4e024:	nop
100c4e028:	str	x0, [sp, #0x8]
100c4e02c:	mov	x3, x30
100c4e030:	bl	0x10008fe50
100c4e034:	ldr	x0, [sp, #0x8]
100c4e038:	b	0x100c4dff0
100c4e03c:	udf	#0x0

# ====== 0x100c4e040  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*MigrationID).Type ======
100c4e040:	ldr	x16, [x28, #0x10]
100c4e044:	cmp	sp, x16
100c4e048:	b.ls	0x100c4e094
100c4e04c:	str	x30, [sp, #-0x10]!
100c4e050:	stur	x29, [sp, #-0x8]
100c4e054:	sub	x29, sp, #0x8
100c4e058:	cbz	x0, 0x100c4e08c
100c4e05c:	adrp	x27, 46622 ; 0x10c26c000
100c4e060:	add	x27, x27, #0x460
100c4e064:	ldp	x2, x3, [x27]
100c4e068:	cmp	x3, #0x7
100c4e06c:	b.ls	0x100c4e088
100c4e070:	add	x1, x2, #0xe0
100c4e074:	adrp	x0, 33599 ; 0x108f8d000
100c4e078:	add	x0, x0, #0xcb8
100c4e07c:	ldur	x29, [sp, #-0x8]
100c4e080:	ldr	x30, [sp], #0x10
100c4e084:	ret
100c4e088:	bl	0x1000920b0
100c4e08c:	bl	0x10001bac0
100c4e090:	nop
100c4e094:	str	x0, [sp, #0x8]
100c4e098:	mov	x3, x30
100c4e09c:	bl	0x10008fe50
100c4e0a0:	ldr	x0, [sp, #0x8]
100c4e0a4:	b	0x100c4e040
100c4e0a8:	udf	#0x0
100c4e0ac:	udf	#0x0

# ====== 0x100c4e0b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*MigrationStatus).Descriptor ======
100c4e0b0:	ldr	x16, [x28, #0x10]
100c4e0b4:	cmp	sp, x16
100c4e0b8:	b.ls	0x100c4e100
100c4e0bc:	str	x30, [sp, #-0x20]!
100c4e0c0:	stur	x29, [sp, #-0x8]
100c4e0c4:	sub	x29, sp, #0x8
100c4e0c8:	cbz	x0, 0x100c4e0f8
100c4e0cc:	adrp	x27, 46622 ; 0x10c26c000
100c4e0d0:	add	x27, x27, #0x460
100c4e0d4:	ldp	x1, x2, [x27]
100c4e0d8:	cmp	x2, #0x8
100c4e0dc:	b.ls	0x100c4e0f4
100c4e0e0:	add	x0, x1, #0x100
100c4e0e4:	bl	0x100467c10
100c4e0e8:	ldur	x29, [sp, #-0x8]
100c4e0ec:	ldr	x30, [sp], #0x20
100c4e0f0:	ret
100c4e0f4:	bl	0x1000920b0
100c4e0f8:	bl	0x10001bac0
100c4e0fc:	nop
100c4e100:	str	x0, [sp, #0x8]
100c4e104:	mov	x3, x30
100c4e108:	bl	0x10008fe50
100c4e10c:	ldr	x0, [sp, #0x8]
100c4e110:	b	0x100c4e0b0
100c4e114:	udf	#0x0
100c4e118:	udf	#0x0
100c4e11c:	udf	#0x0

# ====== 0x100c4e120  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*MigrationStatus).Enum ======
100c4e120:	ldr	x16, [x28, #0x10]
100c4e124:	cmp	sp, x16
100c4e128:	b.ls	0x100c4e174
100c4e12c:	str	x30, [sp, #-0x40]!
100c4e130:	stur	x29, [sp, #-0x8]
100c4e134:	sub	x29, sp, #0x8
100c4e138:	cbz	x0, 0x100c4e16c
100c4e13c:	ldrsw	x3, [x0]
100c4e140:	str	w3, [sp, #0x34]
100c4e144:	orr	x0, xzr, #0x4
100c4e148:	adrp	x1, 31846 ; 0x1088b4000
100c4e14c:	add	x1, x1, #0x5d0
100c4e150:	orr	x2, xzr, #0x1
100c4e154:	bl	0x100023230
100c4e158:	ldrsw	x3, [sp, #0x34]
100c4e15c:	str	w3, [x0]
100c4e160:	ldur	x29, [sp, #-0x8]
100c4e164:	ldr	x30, [sp], #0x40
100c4e168:	ret
100c4e16c:	bl	0x10001bac0
100c4e170:	nop
100c4e174:	str	x0, [sp, #0x8]
100c4e178:	mov	x3, x30
100c4e17c:	bl	0x10008fe50
100c4e180:	ldr	x0, [sp, #0x8]
100c4e184:	b	0x100c4e120
100c4e188:	udf	#0x0
100c4e18c:	udf	#0x0

# ====== 0x100c4e190  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*MigrationStatus).EnumDescriptor ======
100c4e190:	ldr	x16, [x28, #0x10]
100c4e194:	cmp	sp, x16
100c4e198:	b.ls	0x100c4e1fc
100c4e19c:	str	x30, [sp, #-0x50]!
100c4e1a0:	stur	x29, [sp, #-0x8]
100c4e1a4:	sub	x29, sp, #0x8
100c4e1a8:	cbz	x0, 0x100c4e1f4
100c4e1ac:	bl	0x100c4b580
100c4e1b0:	str	x0, [sp, #0x40]
100c4e1b4:	stp	x1, x2, [sp, #0x30]
100c4e1b8:	orr	x0, xzr, #0x8
100c4e1bc:	adrp	x1, 30724 ; 0x108452000
100c4e1c0:	add	x1, x1, #0x500
100c4e1c4:	orr	x2, xzr, #0x1
100c4e1c8:	bl	0x100023230
100c4e1cc:	orr	x1, xzr, #0x8
100c4e1d0:	str	x1, [x0]
100c4e1d4:	ldp	x1, x2, [sp, #0x30]
100c4e1d8:	mov	x3, x0
100c4e1dc:	orr	x4, xzr, #0x1
100c4e1e0:	mov	x5, x4
100c4e1e4:	ldr	x0, [sp, #0x40]
100c4e1e8:	ldur	x29, [sp, #-0x8]
100c4e1ec:	ldr	x30, [sp], #0x50
100c4e1f0:	ret
100c4e1f4:	bl	0x10001bac0
100c4e1f8:	nop
100c4e1fc:	str	x0, [sp, #0x8]
100c4e200:	mov	x3, x30
100c4e204:	bl	0x10008fe50
100c4e208:	ldr	x0, [sp, #0x8]
100c4e20c:	b	0x100c4e190

# ====== 0x100c4e210  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*MigrationStatus).Number ======
100c4e210:	ldr	x16, [x28, #0x10]
100c4e214:	cmp	sp, x16
100c4e218:	b.ls	0x100c4e244
100c4e21c:	str	x30, [sp, #-0x10]!
100c4e220:	stur	x29, [sp, #-0x8]
100c4e224:	sub	x29, sp, #0x8
100c4e228:	cbz	x0, 0x100c4e23c
100c4e22c:	ldrsw	x0, [x0]
100c4e230:	ldur	x29, [sp, #-0x8]
100c4e234:	ldr	x30, [sp], #0x10
100c4e238:	ret
100c4e23c:	bl	0x10001bac0
100c4e240:	nop
100c4e244:	str	x0, [sp, #0x8]
100c4e248:	mov	x3, x30
100c4e24c:	bl	0x10008fe50
100c4e250:	ldr	x0, [sp, #0x8]
100c4e254:	b	0x100c4e210
100c4e258:	udf	#0x0
100c4e25c:	udf	#0x0

# ====== 0x100c4e260  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*MigrationStatus).String ======
100c4e260:	ldr	x16, [x28, #0x10]
100c4e264:	cmp	sp, x16
100c4e268:	b.ls	0x100c4e298
100c4e26c:	str	x30, [sp, #-0x20]!
100c4e270:	stur	x29, [sp, #-0x8]
100c4e274:	sub	x29, sp, #0x8
100c4e278:	cbz	x0, 0x100c4e290
100c4e27c:	ldrsw	x0, [x0]
100c4e280:	bl	0x100c47630
100c4e284:	ldur	x29, [sp, #-0x8]
100c4e288:	ldr	x30, [sp], #0x20
100c4e28c:	ret
100c4e290:	bl	0x10001bac0
100c4e294:	nop
100c4e298:	str	x0, [sp, #0x8]
100c4e29c:	mov	x3, x30
100c4e2a0:	bl	0x10008fe50
100c4e2a4:	ldr	x0, [sp, #0x8]
100c4e2a8:	b	0x100c4e260
100c4e2ac:	udf	#0x0

# ====== 0x100c4e2b0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*MigrationStatus).Type ======
100c4e2b0:	ldr	x16, [x28, #0x10]
100c4e2b4:	cmp	sp, x16
100c4e2b8:	b.ls	0x100c4e304
100c4e2bc:	str	x30, [sp, #-0x10]!
100c4e2c0:	stur	x29, [sp, #-0x8]
100c4e2c4:	sub	x29, sp, #0x8
100c4e2c8:	cbz	x0, 0x100c4e2fc
100c4e2cc:	adrp	x27, 46622 ; 0x10c26c000
100c4e2d0:	add	x27, x27, #0x460
100c4e2d4:	ldp	x2, x3, [x27]
100c4e2d8:	cmp	x3, #0x8
100c4e2dc:	b.ls	0x100c4e2f8
100c4e2e0:	add	x1, x2, #0x100
100c4e2e4:	adrp	x0, 33599 ; 0x108f8d000
100c4e2e8:	add	x0, x0, #0xcb8
100c4e2ec:	ldur	x29, [sp, #-0x8]
100c4e2f0:	ldr	x30, [sp], #0x10
100c4e2f4:	ret
100c4e2f8:	bl	0x1000920b0
100c4e2fc:	bl	0x10001bac0
100c4e300:	nop
100c4e304:	str	x0, [sp, #0x8]
100c4e308:	mov	x3, x30
100c4e30c:	bl	0x10008fe50
100c4e310:	ldr	x0, [sp, #0x8]
100c4e314:	b	0x100c4e2b0
100c4e318:	udf	#0x0
100c4e31c:	udf	#0x0

# ====== 0x100c4e320  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*RetroactiveMigrationStatus).Descriptor ======
100c4e320:	ldr	x16, [x28, #0x10]
100c4e324:	cmp	sp, x16
100c4e328:	b.ls	0x100c4e370
100c4e32c:	str	x30, [sp, #-0x20]!
100c4e330:	stur	x29, [sp, #-0x8]
100c4e334:	sub	x29, sp, #0x8
100c4e338:	cbz	x0, 0x100c4e368
100c4e33c:	adrp	x27, 46622 ; 0x10c26c000
100c4e340:	add	x27, x27, #0x460
100c4e344:	ldp	x1, x2, [x27]
100c4e348:	cmp	x2, #0x9
100c4e34c:	b.ls	0x100c4e364
100c4e350:	add	x0, x1, #0x120
100c4e354:	bl	0x100467c10
100c4e358:	ldur	x29, [sp, #-0x8]
100c4e35c:	ldr	x30, [sp], #0x20
100c4e360:	ret
100c4e364:	bl	0x1000920b0
100c4e368:	bl	0x10001bac0
100c4e36c:	nop
100c4e370:	str	x0, [sp, #0x8]
100c4e374:	mov	x3, x30
100c4e378:	bl	0x10008fe50
100c4e37c:	ldr	x0, [sp, #0x8]
100c4e380:	b	0x100c4e320
100c4e384:	udf	#0x0
100c4e388:	udf	#0x0
100c4e38c:	udf	#0x0

# ====== 0x100c4e390  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*RetroactiveMigrationStatus).Enum ======
100c4e390:	ldr	x16, [x28, #0x10]
100c4e394:	cmp	sp, x16
100c4e398:	b.ls	0x100c4e3e4
100c4e39c:	str	x30, [sp, #-0x40]!
100c4e3a0:	stur	x29, [sp, #-0x8]
100c4e3a4:	sub	x29, sp, #0x8
100c4e3a8:	cbz	x0, 0x100c4e3dc
100c4e3ac:	ldrsw	x3, [x0]
100c4e3b0:	str	w3, [sp, #0x34]
100c4e3b4:	orr	x0, xzr, #0x4
100c4e3b8:	adrp	x1, 31846 ; 0x1088b4000
100c4e3bc:	add	x1, x1, #0x7b0
100c4e3c0:	orr	x2, xzr, #0x1
100c4e3c4:	bl	0x100023230
100c4e3c8:	ldrsw	x3, [sp, #0x34]
100c4e3cc:	str	w3, [x0]
100c4e3d0:	ldur	x29, [sp, #-0x8]
100c4e3d4:	ldr	x30, [sp], #0x40
100c4e3d8:	ret
100c4e3dc:	bl	0x10001bac0
100c4e3e0:	nop
100c4e3e4:	str	x0, [sp, #0x8]
100c4e3e8:	mov	x3, x30
100c4e3ec:	bl	0x10008fe50
100c4e3f0:	ldr	x0, [sp, #0x8]
100c4e3f4:	b	0x100c4e390
100c4e3f8:	udf	#0x0
100c4e3fc:	udf	#0x0

# ====== 0x100c4e400  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*RetroactiveMigrationStatus).EnumDescriptor ======
100c4e400:	ldr	x16, [x28, #0x10]
100c4e404:	cmp	sp, x16
100c4e408:	b.ls	0x100c4e46c
100c4e40c:	str	x30, [sp, #-0x50]!
100c4e410:	stur	x29, [sp, #-0x8]
100c4e414:	sub	x29, sp, #0x8
100c4e418:	cbz	x0, 0x100c4e464
100c4e41c:	bl	0x100c4b580
100c4e420:	str	x0, [sp, #0x40]
100c4e424:	stp	x1, x2, [sp, #0x30]
100c4e428:	orr	x0, xzr, #0x8
100c4e42c:	adrp	x1, 30724 ; 0x108452000
100c4e430:	add	x1, x1, #0x500
100c4e434:	orr	x2, xzr, #0x1
100c4e438:	bl	0x100023230
100c4e43c:	mov	x1, #0x9
100c4e440:	str	x1, [x0]
100c4e444:	ldp	x1, x2, [sp, #0x30]
100c4e448:	mov	x3, x0
100c4e44c:	orr	x4, xzr, #0x1
100c4e450:	mov	x5, x4
100c4e454:	ldr	x0, [sp, #0x40]
100c4e458:	ldur	x29, [sp, #-0x8]
100c4e45c:	ldr	x30, [sp], #0x50
100c4e460:	ret
100c4e464:	bl	0x10001bac0
100c4e468:	nop
100c4e46c:	str	x0, [sp, #0x8]
100c4e470:	mov	x3, x30
100c4e474:	bl	0x10008fe50
100c4e478:	ldr	x0, [sp, #0x8]
100c4e47c:	b	0x100c4e400

# ====== 0x100c4e480  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*RetroactiveMigrationStatus).Number ======
100c4e480:	ldr	x16, [x28, #0x10]
100c4e484:	cmp	sp, x16
100c4e488:	b.ls	0x100c4e4b4
100c4e48c:	str	x30, [sp, #-0x10]!
100c4e490:	stur	x29, [sp, #-0x8]
100c4e494:	sub	x29, sp, #0x8
100c4e498:	cbz	x0, 0x100c4e4ac
100c4e49c:	ldrsw	x0, [x0]
100c4e4a0:	ldur	x29, [sp, #-0x8]
100c4e4a4:	ldr	x30, [sp], #0x10
100c4e4a8:	ret
100c4e4ac:	bl	0x10001bac0
100c4e4b0:	nop
100c4e4b4:	str	x0, [sp, #0x8]
100c4e4b8:	mov	x3, x30
100c4e4bc:	bl	0x10008fe50
100c4e4c0:	ldr	x0, [sp, #0x8]
100c4e4c4:	b	0x100c4e480
100c4e4c8:	udf	#0x0
100c4e4cc:	udf	#0x0

# ====== 0x100c4e4d0  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*RetroactiveMigrationStatus).String ======
100c4e4d0:	ldr	x16, [x28, #0x10]
100c4e4d4:	cmp	sp, x16
100c4e4d8:	b.ls	0x100c4e508
100c4e4dc:	str	x30, [sp, #-0x20]!
100c4e4e0:	stur	x29, [sp, #-0x8]
100c4e4e4:	sub	x29, sp, #0x8
100c4e4e8:	cbz	x0, 0x100c4e500
100c4e4ec:	ldrsw	x0, [x0]
100c4e4f0:	bl	0x100c47840
100c4e4f4:	ldur	x29, [sp, #-0x8]
100c4e4f8:	ldr	x30, [sp], #0x20
100c4e4fc:	ret
100c4e500:	bl	0x10001bac0
100c4e504:	nop
100c4e508:	str	x0, [sp, #0x8]
100c4e50c:	mov	x3, x30
100c4e510:	bl	0x10008fe50
100c4e514:	ldr	x0, [sp, #0x8]
100c4e518:	b	0x100c4e4d0
100c4e51c:	udf	#0x0

# ====== 0x100c4e520  google3/third_party/jetski/jetbox_state_pb/jetbox_state_go_proto.(*RetroactiveMigrationStatus).Type ======
100c4e520:	ldr	x16, [x28, #0x10]
100c4e524:	cmp	sp, x16
100c4e528:	b.ls	0x100c4e574
100c4e52c:	str	x30, [sp, #-0x10]!
100c4e530:	stur	x29, [sp, #-0x8]
100c4e534:	sub	x29, sp, #0x8
100c4e538:	cbz	x0, 0x100c4e56c
100c4e53c:	adrp	x27, 46622 ; 0x10c26c000
100c4e540:	add	x27, x27, #0x460
100c4e544:	ldp	x2, x3, [x27]
100c4e548:	cmp	x3, #0x9
100c4e54c:	b.ls	0x100c4e568
100c4e550:	add	x1, x2, #0x120
100c4e554:	adrp	x0, 33599 ; 0x108f8d000
100c4e558:	add	x0, x0, #0xcb8
100c4e55c:	ldur	x29, [sp, #-0x8]
100c4e560:	ldr	x30, [sp], #0x10
100c4e564:	ret
100c4e568:	bl	0x1000920b0
100c4e56c:	bl	0x10001bac0
100c4e570:	nop
100c4e574:	str	x0, [sp, #0x8]
100c4e578:	mov	x3, x30
100c4e57c:	bl	0x10008fe50
100c4e580:	ldr	x0, [sp, #0x8]
100c4e584:	b	0x100c4e520
100c4e588:	udf	#0x0
100c4e58c:	udf	#0x0

# ====== 0x102265310  google3/third_party/jetski/jetbox_summaries_pb/jetbox_summaries_go_proto.init ======
102265310:	ldr	x16, [x28, #0x10]
102265314:	cmp	sp, x16
102265318:	b.ls	0x10226537c
10226531c:	str	x30, [sp, #-0x30]!
102265320:	stur	x29, [sp, #-0x8]
102265324:	sub	x29, sp, #0x8
102265328:	adrp	x0, 27488 ; 0x108dc5000
10226532c:	add	x0, x0, #0x428
102265330:	orr	x1, xzr, #0x3
102265334:	mov	x2, x1
102265338:	bl	0x10008c5b0
10226533c:	orr	x3, xzr, #0x3
102265340:	adrp	x27, 40970 ; 0x10c26f000
102265344:	add	x27, x27, #0x9b8
102265348:	stp	x3, x3, [x27]
10226534c:	adrp	x27, 41037 ; 0x10c2b2000
102265350:	ldr	w3, [x27, #0x360]
102265354:	cbz	w3, 0x102265368
102265358:	adrp	x27, 40970 ; 0x10c26f000
10226535c:	ldr	x1, [x27, #0x9b0]
102265360:	bl	0x100091de0
102265364:	stp	x0, x1, [x25]
102265368:	adrp	x27, 40970 ; 0x10c26f000
10226536c:	str	x0, [x27, #0x9b0]
102265370:	ldur	x29, [sp, #-0x8]
102265374:	ldr	x30, [sp], #0x30
102265378:	ret
10226537c:	mov	x3, x30
102265380:	bl	0x10008fe50
102265384:	b	0x102265310
102265388:	udf	#0x0
10226538c:	udf	#0x0

# ====== 0x102265390  google3/third_party/jetski/jetbox_summaries_pb/jetbox_summaries_go_proto.(*SummariesState).Reset ======
102265390:	ldr	x16, [x28, #0x10]
102265394:	cmp	sp, x16
102265398:	b.ls	0x102265410
10226539c:	str	x30, [sp, #-0x30]!
1022653a0:	stur	x29, [sp, #-0x8]
1022653a4:	sub	x29, sp, #0x8
1022653a8:	adrp	x27, 41037 ; 0x10c2b2000
1022653ac:	ldr	w2, [x27, #0x360]
1022653b0:	cbz	w2, 0x1022653d0
1022653b4:	str	x0, [sp, #0x38]
1022653b8:	ldrsb	x27, [x0]
1022653bc:	mov	x1, x0
1022653c0:	adrp	x0, 26807 ; 0x108b1c000
1022653c4:	add	x0, x0, #0xa48
1022653c8:	bl	0x100025110
1022653cc:	ldr	x0, [sp, #0x38]
1022653d0:	stp	xzr, xzr, [x0]
1022653d4:	stp	xzr, xzr, [x0, #0x10]
1022653d8:	str	xzr, [x0, #0x20]
1022653dc:	adrp	x27, 40970 ; 0x10c26f000
1022653e0:	add	x27, x27, #0x9b0
1022653e4:	ldp	x1, x2, [x27]
1022653e8:	cbz	x2, 0x102265408
1022653ec:	str	x1, [sp, #0x20]
1022653f0:	bl	0x100481360
1022653f4:	ldr	x1, [sp, #0x20]
1022653f8:	bl	0x100481380
1022653fc:	ldur	x29, [sp, #-0x8]
102265400:	ldr	x30, [sp], #0x30
102265404:	ret
102265408:	bl	0x1000920b0
10226540c:	nop
102265410:	str	x0, [sp, #0x8]
102265414:	mov	x3, x30
102265418:	bl	0x10008fe50
10226541c:	ldr	x0, [sp, #0x8]
102265420:	b	0x102265390
102265424:	udf	#0x0
102265428:	udf	#0x0
10226542c:	udf	#0x0

# ====== 0x102265430  google3/third_party/jetski/jetbox_summaries_pb/jetbox_summaries_go_proto.(*SummariesState).String ======
102265430:	ldr	x16, [x28, #0x10]
102265434:	cmp	sp, x16
102265438:	b.ls	0x102265464
10226543c:	str	x30, [sp, #-0x20]!
102265440:	stur	x29, [sp, #-0x8]
102265444:	sub	x29, sp, #0x8
102265448:	mov	x1, x0
10226544c:	adrp	x0, 27886 ; 0x108f53000
102265450:	add	x0, x0, #0xd48
102265454:	bl	0x10043bc70
102265458:	ldur	x29, [sp, #-0x8]
10226545c:	ldr	x30, [sp], #0x20
102265460:	ret
102265464:	str	x0, [sp, #0x8]
102265468:	mov	x3, x30
10226546c:	bl	0x10008fe50
102265470:	ldr	x0, [sp, #0x8]
102265474:	b	0x102265430
102265478:	udf	#0x0
10226547c:	udf	#0x0

# ====== 0x102265480  google3/third_party/jetski/jetbox_summaries_pb/jetbox_summaries_go_proto.(*SummariesState).ProtoMessage ======
102265480:	ret
102265484:	udf	#0x0
102265488:	udf	#0x0
10226548c:	udf	#0x0

# ====== 0x102265490  google3/third_party/jetski/jetbox_summaries_pb/jetbox_summaries_go_proto.(*SummariesState).ProtoReflect ======
102265490:	ldr	x16, [x28, #0x10]
102265494:	cmp	sp, x16
102265498:	b.ls	0x102265518
10226549c:	str	x30, [sp, #-0x40]!
1022654a0:	stur	x29, [sp, #-0x8]
1022654a4:	sub	x29, sp, #0x8
1022654a8:	adrp	x27, 40970 ; 0x10c26f000
1022654ac:	add	x27, x27, #0x9b0
1022654b0:	ldp	x3, x4, [x27]
1022654b4:	cbz	x4, 0x102265510
1022654b8:	cbz	x0, 0x1022654f0
1022654bc:	str	x3, [sp, #0x30]
1022654c0:	bl	0x100481360
1022654c4:	str	x0, [sp, #0x28]
1022654c8:	bl	0x100481370
1022654cc:	cbnz	x0, 0x1022654d8
1022654d0:	ldp	x0, x1, [sp, #0x28]
1022654d4:	bl	0x100481380
1022654d8:	adrp	x0, 27996 ; 0x108fc1000
1022654dc:	add	x0, x0, #0xda8
1022654e0:	ldr	x1, [sp, #0x28]
1022654e4:	ldur	x29, [sp, #-0x8]
1022654e8:	ldr	x30, [sp], #0x40
1022654ec:	ret
1022654f0:	mov	x0, x3
1022654f4:	adrp	x1, 23296 ; 0x107d65000
1022654f8:	add	x1, x1, #0x9e0
1022654fc:	mov	x2, xzr
102265500:	bl	0x10047bb10
102265504:	ldur	x29, [sp, #-0x8]
102265508:	ldr	x30, [sp], #0x40
10226550c:	ret
102265510:	bl	0x1000920b0
102265514:	nop
102265518:	str	x0, [sp, #0x8]
10226551c:	mov	x3, x30
102265520:	bl	0x10008fe50
102265524:	ldr	x0, [sp, #0x8]
102265528:	b	0x102265490
10226552c:	udf	#0x0

# ====== 0x102265530  google3/third_party/jetski/jetbox_summaries_pb/jetbox_summaries_go_proto.(*SummariesState).Descriptor ======
102265530:	ldr	x16, [x28, #0x10]
102265534:	cmp	sp, x16
102265538:	b.ls	0x102265588
10226553c:	str	x30, [sp, #-0x50]!
102265540:	stur	x29, [sp, #-0x8]
102265544:	sub	x29, sp, #0x8
102265548:	bl	0x1022655e0
10226554c:	stp	x1, x0, [sp, #0x38]
102265550:	str	x2, [sp, #0x30]
102265554:	orr	x0, xzr, #0x8
102265558:	adrp	x1, 25069 ; 0x108452000
10226555c:	add	x1, x1, #0x500
102265560:	orr	x2, xzr, #0x1
102265564:	bl	0x100023230
102265568:	ldp	x2, x1, [sp, #0x30]
10226556c:	mov	x3, x0
102265570:	orr	x4, xzr, #0x1
102265574:	mov	x5, x4
102265578:	ldr	x0, [sp, #0x40]
10226557c:	ldur	x29, [sp, #-0x8]
102265580:	ldr	x30, [sp], #0x50
102265584:	ret
102265588:	mov	x3, x30
10226558c:	bl	0x10008fe50
102265590:	b	0x102265530
102265594:	udf	#0x0
102265598:	udf	#0x0
10226559c:	udf	#0x0

# ====== 0x1022655a0  google3/third_party/jetski/jetbox_summaries_pb/jetbox_summaries_go_proto.(*SummariesState).GetSummaries ======
1022655a0:	cbz	x0, 0x1022655ac
1022655a4:	ldr	x0, [x0, #0x8]
1022655a8:	ret
1022655ac:	mov	x0, xzr
1022655b0:	ret
1022655b4:	udf	#0x0
1022655b8:	udf	#0x0
1022655bc:	udf	#0x0

# ====== 0x1022655c0  google3/third_party/jetski/jetbox_summaries_pb/jetbox_summaries_go_proto.(*SummariesState).GetFileModTimes ======
1022655c0:	cbz	x0, 0x1022655cc
1022655c4:	ldr	x0, [x0, #0x10]
1022655c8:	ret
1022655cc:	mov	x0, xzr
1022655d0:	ret
1022655d4:	udf	#0x0
1022655d8:	udf	#0x0
1022655dc:	udf	#0x0

# ====== 0x1022655e0  google3/third_party/jetski/jetbox_summaries_pb/jetbox_summaries_go_proto.file_third_party_jetski_jetbox_summaries_pb_jetbox_summaries_proto_rawDescGZIP ======
1022655e0:	ldr	x16, [x28, #0x10]
1022655e4:	cmp	sp, x16
1022655e8:	b.ls	0x102265640
1022655ec:	str	x30, [sp, #-0x20]!
1022655f0:	stur	x29, [sp, #-0x8]
1022655f4:	sub	x29, sp, #0x8
1022655f8:	nop
1022655fc:	adrp	x3, 41036 ; 0x10c2b1000
102265600:	add	x3, x3, #0x860
102265604:	ldar	w3, [x3]
102265608:	cbnz	w3, 0x102265620
10226560c:	adrp	x0, 41036 ; 0x10c2b1000
102265610:	add	x0, x0, #0x860
102265614:	adrp	x1, 28017 ; 0x108fd6000
102265618:	add	x1, x1, #0xd78
10226561c:	bl	0x10009b250
102265620:	adrp	x27, 40970 ; 0x10c26f000
102265624:	add	x27, x27, #0x990
102265628:	ldp	x0, x1, [x27]
10226562c:	adrp	x27, 40970 ; 0x10c26f000
102265630:	ldr	x2, [x27, #0x9a0]
102265634:	ldur	x29, [sp, #-0x8]
102265638:	ldr	x30, [sp], #0x20
10226563c:	ret
102265640:	mov	x3, x30
102265644:	bl	0x10008fe50
102265648:	b	0x1022655e0
10226564c:	udf	#0x0

# ====== 0x102265650  google3/third_party/jetski/jetbox_summaries_pb/jetbox_summaries_go_proto.init.0 ======
102265650:	ldr	x16, [x28, #0x10]
102265654:	cmp	sp, x16
102265658:	b.ls	0x102265678
10226565c:	str	x30, [sp, #-0x10]!
102265660:	stur	x29, [sp, #-0x8]
102265664:	sub	x29, sp, #0x8
102265668:	bl	0x102265690
10226566c:	ldur	x29, [sp, #-0x8]
102265670:	ldr	x30, [sp], #0x10
102265674:	ret
102265678:	mov	x3, x30
10226567c:	bl	0x10008fe50
102265680:	b	0x102265650
102265684:	udf	#0x0
102265688:	udf	#0x0
10226568c:	udf	#0x0

# ====== 0x102265690  google3/third_party/jetski/jetbox_summaries_pb/jetbox_summaries_go_proto.file_third_party_jetski_jetbox_summaries_pb_jetbox_summaries_proto_init ======
102265690:	ldr	x16, [x28, #0x10]
102265694:	sub	x17, sp, #0x150
102265698:	cmp	x17, x16
10226569c:	b.ls	0x102265858
1022656a0:	sub	x20, sp, #0x1d0
1022656a4:	stp	x29, x30, [x20, #-0x8]
1022656a8:	mov	sp, x20
1022656ac:	sub	x29, sp, #0x8
1022656b0:	adrp	x27, 40964 ; 0x10c269000
1022656b4:	ldr	x3, [x27]
1022656b8:	cbz	x3, 0x1022656c8
1022656bc:	ldp	x29, x30, [sp, #-0x8]
1022656c0:	add	sp, sp, #0x1d0
1022656c4:	ret
1022656c8:	adrp	x0, 28007 ; 0x108fcc000
1022656cc:	add	x0, x0, #0x2d0
1022656d0:	ldrsb	x27, [x0]
1022656d4:	cmp	x0, x0
1022656d8:	b.ne	0x102265840
1022656dc:	adrp	x0, 25289 ; 0x10852e000
1022656e0:	add	x0, x0, #0x2f8
1022656e4:	bl	0x1000e6b60
1022656e8:	add	x2, sp, #0xe8
1022656ec:	orr	x3, xzr, #0x3
1022656f0:	stp	xzr, xzr, [x2], #0x10
1022656f4:	stp	xzr, xzr, [x2], #0x10
1022656f8:	stp	xzr, xzr, [x2], #0x10
1022656fc:	stp	xzr, xzr, [x2], #0x10
102265700:	sub	x3, x3, #0x1
102265704:	cbnz	x3, 0x1022656f0
102265708:	stp	xzr, xzr, [x2]
10226570c:	stp	xzr, xzr, [x2, #0x10]
102265710:	stp	x0, x1, [sp, #0xe8]
102265714:	adrp	x1, 4968 ; 0x1035cd000
102265718:	add	x1, x1, #0x70d
10226571c:	neg	x1, x1
102265720:	cmp	x1, #0x238
102265724:	b.lo	0x10226583c
102265728:	adrp	x0, 4968 ; 0x1035cd000
10226572c:	add	x0, x0, #0x70d
102265730:	mov	x1, #0x238
102265734:	stp	x0, x1, [sp, #0xf8]
102265738:	str	x1, [sp, #0x108]
10226573c:	orr	x0, xzr, #0x3
102265740:	str	w0, [sp, #0x114]
102265744:	adrp	x27, 40759 ; 0x10c19c000
102265748:	add	x27, x27, #0xb60
10226574c:	ldp	x0, x1, [x27]
102265750:	adrp	x27, 40759 ; 0x10c19c000
102265754:	ldr	x2, [x27, #0xb70]
102265758:	stp	x0, x1, [sp, #0x140]
10226575c:	str	x2, [sp, #0x150]
102265760:	adrp	x27, 40759 ; 0x10c19c000
102265764:	add	x27, x27, #0xb80
102265768:	ldp	x0, x1, [x27]
10226576c:	adrp	x27, 40759 ; 0x10c19c000
102265770:	ldr	x2, [x27, #0xb90]
102265774:	stp	x0, x1, [sp, #0x158]
102265778:	str	x2, [sp, #0x168]
10226577c:	adrp	x27, 40970 ; 0x10c26f000
102265780:	add	x27, x27, #0x9b0
102265784:	ldp	x0, x1, [x27]
102265788:	adrp	x27, 40970 ; 0x10c26f000
10226578c:	ldr	x2, [x27, #0x9c0]
102265790:	stp	x0, x1, [sp, #0x188]
102265794:	str	x2, [sp, #0x198]
102265798:	add	x0, sp, #0x8
10226579c:	add	x1, sp, #0xe8
1022657a0:	orr	x24, xzr, #0x3
1022657a4:	ldp	q16, q17, [x1], #0x20
1022657a8:	stp	q16, q17, [x0], #0x20
1022657ac:	ldp	q16, q17, [x1], #0x20
1022657b0:	stp	q16, q17, [x0], #0x20
1022657b4:	sub	x24, x24, #0x1
1022657b8:	cbnz	x24, 0x1022657a4
1022657bc:	ldp	q16, q17, [x1]
1022657c0:	stp	q16, q17, [x0]
1022657c4:	bl	0x1004914f0
1022657c8:	adrp	x27, 40964 ; 0x10c269000
1022657cc:	str	x0, [x27]
1022657d0:	adrp	x27, 41037 ; 0x10c2b2000
1022657d4:	ldr	w0, [x27, #0x360]
1022657d8:	cbz	w0, 0x102265800
1022657dc:	adrp	x27, 40964 ; 0x10c269000
1022657e0:	ldr	x0, [x27, #0x8]
1022657e4:	adrp	x27, 40759 ; 0x10c19c000
1022657e8:	ldr	x2, [x27, #0xb60]
1022657ec:	adrp	x27, 40759 ; 0x10c19c000
1022657f0:	ldr	x3, [x27, #0xb80]
1022657f4:	bl	0x100091e00
1022657f8:	stp	x1, x0, [x25]
1022657fc:	stp	x2, x3, [x25, #0x10]
102265800:	adrp	x27, 40964 ; 0x10c269000
102265804:	str	x1, [x27, #0x8]
102265808:	adrp	x27, 40759 ; 0x10c19c000
10226580c:	str	xzr, [x27, #0xb70]
102265810:	adrp	x27, 40759 ; 0x10c19c000
102265814:	add	x27, x27, #0xb60
102265818:	stp	xzr, xzr, [x27]
10226581c:	adrp	x27, 40759 ; 0x10c19c000
102265820:	str	xzr, [x27, #0xb90]
102265824:	adrp	x27, 40759 ; 0x10c19c000
102265828:	add	x27, x27, #0xb80
10226582c:	stp	xzr, xzr, [x27]
102265830:	ldp	x29, x30, [sp, #-0x8]
102265834:	add	sp, sp, #0x1d0
102265838:	ret
10226583c:	bl	0x10007d6f0
102265840:	adrp	x1, 23558 ; 0x107e6b000
102265844:	add	x1, x1, #0xe68
102265848:	adrp	x2, 27568 ; 0x108e15000
10226584c:	add	x2, x2, #0x658
102265850:	bl	0x10001d830
102265854:	nop
102265858:	mov	x3, x30
10226585c:	bl	0x10008fe50
102265860:	b	0x102265690
102265864:	udf	#0x0
102265868:	udf	#0x0
10226586c:	udf	#0x0

# ====== 0x102265870  google3/third_party/jetski/jetbox_summaries_pb/jetbox_summaries_go_proto.file_third_party_jetski_jetbox_summaries_pb_jetbox_summaries_proto_rawDescGZIP.func1 ======
102265870:	ldr	x16, [x28, #0x10]
102265874:	cmp	sp, x16
102265878:	b.ls	0x1022658f4
10226587c:	str	x30, [sp, #-0x30]!
102265880:	stur	x29, [sp, #-0x8]
102265884:	sub	x29, sp, #0x8
102265888:	adrp	x0, 4968 ; 0x1035cd000
10226588c:	add	x0, x0, #0x70d
102265890:	neg	x3, x0
102265894:	cmp	x3, #0x238
102265898:	b.lo	0x1022658ec
10226589c:	adrp	x0, 4968 ; 0x1035cd000
1022658a0:	add	x0, x0, #0x70d
1022658a4:	mov	x1, #0x238
1022658a8:	mov	x2, x1
1022658ac:	bl	0x10046d920
1022658b0:	adrp	x27, 40970 ; 0x10c26f000
1022658b4:	add	x27, x27, #0x998
1022658b8:	stp	x1, x2, [x27]
1022658bc:	adrp	x27, 41037 ; 0x10c2b2000
1022658c0:	ldr	w3, [x27, #0x360]
1022658c4:	cbz	w3, 0x1022658d8
1022658c8:	adrp	x27, 40970 ; 0x10c26f000
1022658cc:	ldr	x1, [x27, #0x990]
1022658d0:	bl	0x100091de0
1022658d4:	stp	x0, x1, [x25]
1022658d8:	adrp	x27, 40970 ; 0x10c26f000
1022658dc:	str	x0, [x27, #0x990]
1022658e0:	ldur	x29, [sp, #-0x8]
1022658e4:	ldr	x30, [sp], #0x30
1022658e8:	ret
1022658ec:	bl	0x10007d6f0
1022658f0:	nop
1022658f4:	mov	x3, x30
1022658f8:	bl	0x10008fe50
1022658fc:	b	0x102265870

# ====== 0x102849e50  google3/third_party/jetski/enterprise/enterprise.init ======
102849e50:	ldr	x16, [x28, #0x10]
102849e54:	cmp	sp, x16
102849e58:	b.ls	0x102849e78
102849e5c:	str	x30, [sp, #-0x10]!
102849e60:	stur	x29, [sp, #-0x8]
102849e64:	sub	x29, sp, #0x8
102849e68:	bl	0x102849e90
102849e6c:	ldur	x29, [sp, #-0x8]
102849e70:	ldr	x30, [sp], #0x10
102849e74:	ret
102849e78:	mov	x3, x30
102849e7c:	bl	0x10008fe50
102849e80:	b	0x102849e50
102849e84:	udf	#0x0
102849e88:	udf	#0x0
102849e8c:	udf	#0x0

# ====== 0x102849e90  google3/third_party/jetski/enterprise/enterprise.map.init.0 ======
102849e90:	ldr	x16, [x28, #0x10]
102849e94:	sub	x17, sp, #0x10
102849e98:	cmp	x17, x16
102849e9c:	b.ls	0x10284a1f8
102849ea0:	str	x30, [sp, #-0x90]!
102849ea4:	stur	x29, [sp, #-0x8]
102849ea8:	sub	x29, sp, #0x8
102849eac:	bl	0x1000876c0
102849eb0:	str	x0, [sp, #0x60]
102849eb4:	bl	0x1000876c0
102849eb8:	str	x0, [sp, #0x58]
102849ebc:	adrp	x1, 2832 ; 0x103359000
102849ec0:	add	x1, x1, #0xa29
102849ec4:	mov	x2, #0xb
102849ec8:	stp	x1, x2, [sp, #0x30]
102849ecc:	adrp	x1, 2903 ; 0x1033a0000
102849ed0:	add	x1, x1, #0xae7
102849ed4:	orr	x2, xzr, #0xe
102849ed8:	stp	x1, x2, [sp, #0x40]
102849edc:	mov	x1, x0
102849ee0:	adrp	x2, 2760 ; 0x103311000
102849ee4:	add	x2, x2, #0x9a
102849ee8:	orr	x3, xzr, #0x8
102849eec:	adrp	x0, 22803 ; 0x10815c000
102849ef0:	add	x0, x0, #0xc80
102849ef4:	bl	0x10000ad40
102849ef8:	adrp	x27, 39529 ; 0x10c2b2000
102849efc:	ldr	w1, [x27, #0x360]
102849f00:	cbz	w1, 0x102849f24
102849f04:	str	x0, [sp, #0x50]
102849f08:	ldrsb	x27, [x0]
102849f0c:	mov	x1, x0
102849f10:	add	x2, sp, #0x30
102849f14:	adrp	x0, 22370 ; 0x107fab000
102849f18:	add	x0, x0, #0xcf0
102849f1c:	bl	0x100025140
102849f20:	ldr	x0, [sp, #0x50]
102849f24:	ldp	q0, q1, [sp, #0x30]
102849f28:	stp	q0, q1, [x0]
102849f2c:	adrp	x4, 2832 ; 0x103359000
102849f30:	add	x4, x4, #0xa34
102849f34:	mov	x5, #0xb
102849f38:	stp	x4, x5, [sp, #0x30]
102849f3c:	adrp	x4, 2832 ; 0x103359000
102849f40:	add	x4, x4, #0xa3f
102849f44:	stp	x4, x5, [sp, #0x40]
102849f48:	adrp	x0, 22803 ; 0x10815c000
102849f4c:	add	x0, x0, #0xc80
102849f50:	ldr	x1, [sp, #0x58]
102849f54:	adrp	x2, 2783 ; 0x103328000
102849f58:	add	x2, x2, #0x5e
102849f5c:	mov	x3, #0x9
102849f60:	bl	0x10000ad40
102849f64:	adrp	x27, 39529 ; 0x10c2b2000
102849f68:	ldr	w4, [x27, #0x360]
102849f6c:	cbz	w4, 0x102849f90
102849f70:	str	x0, [sp, #0x50]
102849f74:	ldrsb	x27, [x0]
102849f78:	mov	x1, x0
102849f7c:	add	x2, sp, #0x30
102849f80:	adrp	x0, 22370 ; 0x107fab000
102849f84:	add	x0, x0, #0xcf0
102849f88:	bl	0x100025140
102849f8c:	ldr	x0, [sp, #0x50]
102849f90:	ldp	q0, q1, [sp, #0x30]
102849f94:	stp	q0, q1, [x0]
102849f98:	adrp	x4, 2832 ; 0x103359000
102849f9c:	add	x4, x4, #0xa4a
102849fa0:	mov	x5, #0xb
102849fa4:	stp	x4, x5, [sp, #0x30]
102849fa8:	stp	x4, x5, [sp, #0x40]
102849fac:	adrp	x0, 22803 ; 0x10815c000
102849fb0:	add	x0, x0, #0xc80
102849fb4:	ldr	x1, [sp, #0x58]
102849fb8:	adrp	x2, 2783 ; 0x103328000
102849fbc:	add	x2, x2, #0x67
102849fc0:	mov	x3, #0x9
102849fc4:	bl	0x10000ad40
102849fc8:	adrp	x27, 39529 ; 0x10c2b2000
102849fcc:	ldr	w4, [x27, #0x360]
102849fd0:	cbz	w4, 0x102849ff4
102849fd4:	str	x0, [sp, #0x50]
102849fd8:	ldrsb	x27, [x0]
102849fdc:	mov	x1, x0
102849fe0:	add	x2, sp, #0x30
102849fe4:	adrp	x0, 22370 ; 0x107fab000
102849fe8:	add	x0, x0, #0xcf0
102849fec:	bl	0x100025140
102849ff0:	ldr	x0, [sp, #0x50]
102849ff4:	ldp	q0, q1, [sp, #0x30]
102849ff8:	stp	q0, q1, [x0]
102849ffc:	adrp	x0, 22775 ; 0x108140000
10284a000:	add	x0, x0, #0xe40
10284a004:	ldr	x1, [sp, #0x60]
10284a008:	adrp	x2, 5145 ; 0x103c63000
10284a00c:	add	x2, x2, #0x8a8
10284a010:	bl	0x100008c80
10284a014:	adrp	x27, 39528 ; 0x10c2b2000
10284a018:	ldr	w3, [x27, #0x360]
10284a01c:	cbnz	w3, 0x10284a028
10284a020:	ldr	x2, [sp, #0x58]
10284a024:	b	0x10284a038
10284a028:	ldr	x1, [x0]
10284a02c:	bl	0x100091de0
10284a030:	ldr	x2, [sp, #0x58]
10284a034:	stp	x2, x1, [x25]
10284a038:	str	x2, [x0]
10284a03c:	bl	0x1000876c0
10284a040:	str	x0, [sp, #0x58]
10284a044:	adrp	x1, 3203 ; 0x1034cd000
10284a048:	add	x1, x1, #0x5ad
10284a04c:	mov	x2, #0x25
10284a050:	stp	x1, x2, [sp, #0x68]
10284a054:	adrp	x1, 3245 ; 0x1034f7000
10284a058:	add	x1, x1, #0x672
10284a05c:	mov	x2, #0x2c
10284a060:	stp	x1, x2, [sp, #0x78]
10284a064:	mov	x1, x0
10284a068:	adrp	x2, 2759 ; 0x103311000
10284a06c:	add	x2, x2, #0x9a
10284a070:	orr	x3, xzr, #0x8
10284a074:	adrp	x0, 22802 ; 0x10815c000
10284a078:	add	x0, x0, #0xc80
10284a07c:	bl	0x10000ad40
10284a080:	adrp	x27, 39528 ; 0x10c2b2000
10284a084:	ldr	w1, [x27, #0x360]
10284a088:	cbz	w1, 0x10284a0ac
10284a08c:	str	x0, [sp, #0x50]
10284a090:	ldrsb	x27, [x0]
10284a094:	mov	x1, x0
10284a098:	add	x2, sp, #0x68
10284a09c:	adrp	x0, 22369 ; 0x107fab000
10284a0a0:	add	x0, x0, #0xcf0
10284a0a4:	bl	0x100025140
10284a0a8:	ldr	x0, [sp, #0x50]
10284a0ac:	add	x27, sp, #0x68
10284a0b0:	ldp	q0, q1, [x27]
10284a0b4:	stp	q0, q1, [x0]
10284a0b8:	adrp	x4, 3117 ; 0x103477000
10284a0bc:	add	x4, x4, #0x241
10284a0c0:	mov	x5, #0x1b
10284a0c4:	stp	x4, x5, [sp, #0x68]
10284a0c8:	adrp	x4, 3240 ; 0x1034f2000
10284a0cc:	add	x4, x4, #0x22a
10284a0d0:	mov	x5, #0x2b
10284a0d4:	stp	x4, x5, [sp, #0x78]
10284a0d8:	adrp	x0, 22802 ; 0x10815c000
10284a0dc:	add	x0, x0, #0xc80
10284a0e0:	ldr	x1, [sp, #0x58]
10284a0e4:	adrp	x2, 2782 ; 0x103328000
10284a0e8:	add	x2, x2, #0x5e
10284a0ec:	mov	x3, #0x9
10284a0f0:	bl	0x10000ad40
10284a0f4:	adrp	x27, 39528 ; 0x10c2b2000
10284a0f8:	ldr	w4, [x27, #0x360]
10284a0fc:	cbz	w4, 0x10284a120
10284a100:	str	x0, [sp, #0x50]
10284a104:	ldrsb	x27, [x0]
10284a108:	mov	x1, x0
10284a10c:	add	x2, sp, #0x68
10284a110:	adrp	x0, 22369 ; 0x107fab000
10284a114:	add	x0, x0, #0xcf0
10284a118:	bl	0x100025140
10284a11c:	ldr	x0, [sp, #0x50]
10284a120:	add	x27, sp, #0x68
10284a124:	ldp	q0, q1, [x27]
10284a128:	stp	q0, q1, [x0]
10284a12c:	adrp	x4, 3265 ; 0x10350b000
10284a130:	add	x4, x4, #0x47f
10284a134:	orr	x5, xzr, #0x30
10284a138:	stp	x4, x5, [sp, #0x68]
10284a13c:	stp	x4, x5, [sp, #0x78]
10284a140:	adrp	x0, 22802 ; 0x10815c000
10284a144:	add	x0, x0, #0xc80
10284a148:	ldr	x1, [sp, #0x58]
10284a14c:	adrp	x2, 2782 ; 0x103328000
10284a150:	add	x2, x2, #0x67
10284a154:	mov	x3, #0x9
10284a158:	bl	0x10000ad40
10284a15c:	adrp	x27, 39528 ; 0x10c2b2000
10284a160:	ldr	w4, [x27, #0x360]
10284a164:	cbz	w4, 0x10284a188
10284a168:	str	x0, [sp, #0x50]
10284a16c:	ldrsb	x27, [x0]
10284a170:	mov	x1, x0
10284a174:	add	x2, sp, #0x68
10284a178:	adrp	x0, 22369 ; 0x107fab000
10284a17c:	add	x0, x0, #0xcf0
10284a180:	bl	0x100025140
10284a184:	ldr	x0, [sp, #0x50]
10284a188:	add	x27, sp, #0x68
10284a18c:	ldp	q0, q1, [x27]
10284a190:	stp	q0, q1, [x0]
10284a194:	adrp	x0, 22774 ; 0x108140000
10284a198:	add	x0, x0, #0xe40
10284a19c:	ldr	x1, [sp, #0x60]
10284a1a0:	adrp	x2, 5134 ; 0x103c58000
10284a1a4:	add	x2, x2, #0xe70
10284a1a8:	bl	0x100008c80
10284a1ac:	adrp	x27, 39528 ; 0x10c2b2000
10284a1b0:	ldr	w3, [x27, #0x360]
10284a1b4:	cbnz	w3, 0x10284a1c0
10284a1b8:	ldp	x3, x2, [sp, #0x58]
10284a1bc:	b	0x10284a1e0
10284a1c0:	adrp	x27, 39445 ; 0x10c25f000
10284a1c4:	ldr	x1, [x27, #0x9c0]
10284a1c8:	ldr	x2, [x0]
10284a1cc:	bl	0x100091e00
10284a1d0:	ldr	x3, [sp, #0x58]
10284a1d4:	stp	x3, x2, [x25]
10284a1d8:	ldr	x2, [sp, #0x60]
10284a1dc:	stp	x2, x1, [x25, #0x10]
10284a1e0:	str	x3, [x0]
10284a1e4:	adrp	x27, 39445 ; 0x10c25f000
10284a1e8:	str	x2, [x27, #0x9c0]
10284a1ec:	ldur	x29, [sp, #-0x8]
10284a1f0:	ldr	x30, [sp], #0x90
10284a1f4:	ret
10284a1f8:	mov	x3, x30
10284a1fc:	bl	0x10008fe50
10284a200:	b	0x102849e90
10284a204:	udf	#0x0
10284a208:	udf	#0x0
10284a20c:	udf	#0x0

# ====== 0x10284a210  google3/third_party/jetski/enterprise/enterprise.(*ErrAgentNotProvisioned).Error ======
10284a210:	ldr	x16, [x28, #0x10]
10284a214:	cmp	sp, x16
10284a218:	b.ls	0x10284a28c
10284a21c:	str	x30, [sp, #-0x60]!
10284a220:	stur	x29, [sp, #-0x8]
10284a224:	sub	x29, sp, #0x8
10284a228:	str	x0, [sp, #0x68]
10284a22c:	add	x2, sp, #0x38
10284a230:	stp	xzr, xzr, [x2]
10284a234:	stp	xzr, xzr, [x2, #0x10]
10284a238:	ldp	x0, x1, [x0]
10284a23c:	bl	0x100086fc0
10284a240:	adrp	x2, 23474 ; 0x1083fc000
10284a244:	add	x2, x2, #0xdc8
10284a248:	stp	x2, x0, [sp, #0x38]
10284a24c:	ldr	x2, [sp, #0x68]
10284a250:	ldp	x0, x1, [x2, #0x10]
10284a254:	bl	0x100086fc0
10284a258:	adrp	x2, 23474 ; 0x1083fc000
10284a25c:	add	x2, x2, #0xdc8
10284a260:	stp	x2, x0, [sp, #0x48]
10284a264:	adrp	x0, 3373 ; 0x103577000
10284a268:	add	x0, x0, #0xb38
10284a26c:	mov	x1, #0x5d
10284a270:	add	x2, sp, #0x38
10284a274:	orr	x3, xzr, #0x2
10284a278:	mov	x4, x3
10284a27c:	bl	0x100112000
10284a280:	ldur	x29, [sp, #-0x8]
10284a284:	ldr	x30, [sp], #0x60
10284a288:	ret
10284a28c:	str	x0, [sp, #0x8]
10284a290:	mov	x3, x30
10284a294:	bl	0x10008fe50
10284a298:	ldr	x0, [sp, #0x8]
10284a29c:	b	0x10284a210

# ====== 0x10284a2a0  google3/third_party/jetski/enterprise/enterprise.(*AgentClient).FindAgent ======
10284a2a0:	ldr	x16, [x28, #0x10]
10284a2a4:	cmp	sp, x16
10284a2a8:	b.ls	0x10284a418
10284a2ac:	str	x30, [sp, #-0x80]!
10284a2b0:	stur	x29, [sp, #-0x8]
10284a2b4:	sub	x29, sp, #0x8
10284a2b8:	stp	x1, x2, [sp, #0x90]
10284a2bc:	str	x0, [sp, #0x88]
10284a2c0:	bl	0x10284a440
10284a2c4:	cbnz	x3, 0x10284a2dc
10284a2c8:	str	x1, [sp, #0x38]
10284a2cc:	str	x0, [sp, #0x68]
10284a2d0:	mov	x4, xzr
10284a2d4:	mov	x5, xzr
10284a2d8:	b	0x10284a300
10284a2dc:	mov	x0, xzr
10284a2e0:	mov	x1, xzr
10284a2e4:	mov	x2, x3
10284a2e8:	mov	x3, x4
10284a2ec:	ldur	x29, [sp, #-0x8]
10284a2f0:	ldr	x30, [sp], #0x80
10284a2f4:	ret
10284a2f8:	add	x5, x5, #0x1
10284a2fc:	mov	x4, x6
10284a300:	cmp	x1, x5
10284a304:	b.le	0x10284a384
10284a308:	ldr	x6, [x0, x5, lsl #3]
10284a30c:	cbz	x4, 0x10284a2f8
10284a310:	str	x5, [sp, #0x50]
10284a314:	stp	x4, x6, [sp, #0x58]
10284a318:	cbz	x6, 0x10284a324
10284a31c:	ldr	x2, [x6, #0x38]
10284a320:	b	0x10284a328
10284a324:	mov	x2, xzr
10284a328:	mov	x0, x2
10284a32c:	bl	0x1004cab90
10284a330:	stp	x1, x0, [sp, #0x40]
10284a334:	str	x2, [sp, #0x70]
10284a338:	ldr	x1, [sp, #0x58]
10284a33c:	ldr	x0, [x1, #0x38]
10284a340:	bl	0x1004cab90
10284a344:	mov	x3, x0
10284a348:	mov	x4, x1
10284a34c:	mov	x5, x2
10284a350:	ldp	x1, x0, [sp, #0x40]
10284a354:	ldr	x2, [sp, #0x70]
10284a358:	bl	0x1000b0ee0
10284a35c:	tbz	w0, #0x0, 0x10284a374
10284a360:	ldr	x0, [sp, #0x68]
10284a364:	ldr	x1, [sp, #0x38]
10284a368:	ldr	x5, [sp, #0x50]
10284a36c:	ldr	x6, [sp, #0x60]
10284a370:	b	0x10284a2f8
10284a374:	ldr	x0, [sp, #0x68]
10284a378:	ldr	x1, [sp, #0x38]
10284a37c:	ldp	x5, x6, [sp, #0x50]
10284a380:	b	0x10284a2f8
10284a384:	cbnz	x4, 0x10284a400
10284a388:	orr	x0, xzr, #0x20
10284a38c:	adrp	x1, 24415 ; 0x1087a9000
10284a390:	add	x1, x1, #0xec0
10284a394:	orr	x2, xzr, #0x1
10284a398:	bl	0x100022410
10284a39c:	ldr	x3, [sp, #0x88]
10284a3a0:	ldp	x4, x5, [x3]
10284a3a4:	str	x5, [x0, #0x8]
10284a3a8:	adrp	x27, 39528 ; 0x10c2b2000
10284a3ac:	ldr	w5, [x27, #0x360]
10284a3b0:	cbz	w5, 0x10284a3bc
10284a3b4:	bl	0x100091dd0
10284a3b8:	str	x4, [x25]
10284a3bc:	str	x4, [x0]
10284a3c0:	ldp	x4, x5, [x3, #0x10]
10284a3c4:	str	x5, [x0, #0x18]
10284a3c8:	adrp	x27, 39528 ; 0x10c2b2000
10284a3cc:	ldr	w5, [x27, #0x360]
10284a3d0:	cbz	w5, 0x10284a3dc
10284a3d4:	bl	0x100091dd0
10284a3d8:	str	x4, [x25]
10284a3dc:	str	x4, [x0, #0x10]
10284a3e0:	mov	x1, xzr
10284a3e4:	adrp	x2, 26374 ; 0x108f50000
10284a3e8:	add	x2, x2, #0x348
10284a3ec:	mov	x3, x0
10284a3f0:	mov	x0, xzr
10284a3f4:	ldur	x29, [sp, #-0x8]
10284a3f8:	ldr	x30, [sp], #0x80
10284a3fc:	ret
10284a400:	ldp	x0, x1, [x4, #0x18]
10284a404:	mov	x2, xzr
10284a408:	mov	x3, xzr
10284a40c:	ldur	x29, [sp, #-0x8]
10284a410:	ldr	x30, [sp], #0x80
10284a414:	ret
10284a418:	stp	x0, x1, [sp, #0x8]
10284a41c:	str	x2, [sp, #0x18]
10284a420:	mov	x3, x30
10284a424:	bl	0x10008fe50
10284a428:	ldp	x0, x1, [sp, #0x8]
10284a42c:	ldr	x2, [sp, #0x18]
10284a430:	b	0x10284a2a0
10284a434:	udf	#0x0
10284a438:	udf	#0x0
10284a43c:	udf	#0x0

# ====== 0x10284a440  google3/third_party/jetski/enterprise/enterprise.(*AgentClient).listAntigravityAgents ======
10284a440:	ldr	x16, [x28, #0x10]
10284a444:	sub	x17, sp, #0x70
10284a448:	cmp	x17, x16
10284a44c:	b.ls	0x10284a7b8
10284a450:	str	x30, [sp, #-0xf0]!
10284a454:	stur	x29, [sp, #-0x8]
10284a458:	sub	x29, sp, #0x8
10284a45c:	str	x0, [sp, #0xf8]
10284a460:	stp	x1, x2, [sp, #0x100]
10284a464:	mov	x3, xzr
10284a468:	mov	x4, xzr
10284a46c:	mov	x5, xzr
10284a470:	mov	x6, xzr
10284a474:	mov	x7, xzr
10284a478:	b	0x10284a498
10284a47c:	ldr	x0, [sp, #0xf8]
10284a480:	mov	x7, x3
10284a484:	mov	x3, x5
10284a488:	mov	x5, x2
10284a48c:	mov	x1, x4
10284a490:	mov	x4, x6
10284a494:	mov	x6, x1
10284a498:	str	x3, [sp, #0xa0]
10284a49c:	str	x4, [sp, #0x68]
10284a4a0:	stp	x6, x5, [sp, #0x80]
10284a4a4:	str	x7, [sp, #0xc0]
10284a4a8:	add	x2, sp, #0xc8
10284a4ac:	stp	xzr, xzr, [x2]
10284a4b0:	stp	xzr, xzr, [x2, #0x10]
10284a4b4:	ldp	x0, x1, [x0]
10284a4b8:	bl	0x100086fc0
10284a4bc:	adrp	x2, 23474 ; 0x1083fc000
10284a4c0:	add	x2, x2, #0xdc8
10284a4c4:	stp	x2, x0, [sp, #0xc8]
10284a4c8:	ldr	x2, [sp, #0xf8]
10284a4cc:	ldp	x0, x1, [x2, #0x10]
10284a4d0:	bl	0x100086fc0
10284a4d4:	adrp	x2, 23474 ; 0x1083fc000
10284a4d8:	add	x2, x2, #0xdc8
10284a4dc:	stp	x2, x0, [sp, #0xd8]
10284a4e0:	adrp	x0, 3079 ; 0x103451000
10284a4e4:	add	x0, x0, #0xa17
10284a4e8:	orr	x1, xzr, #0x18
10284a4ec:	add	x2, sp, #0xc8
10284a4f0:	orr	x3, xzr, #0x2
10284a4f4:	mov	x4, x3
10284a4f8:	bl	0x100112000
10284a4fc:	str	x1, [sp, #0x60]
10284a500:	str	x0, [sp, #0x98]
10284a504:	adrp	x0, 25814 ; 0x108d20000
10284a508:	add	x0, x0, #0x3c8
10284a50c:	bl	0x100021410
10284a510:	ldr	x2, [sp, #0x60]
10284a514:	str	x2, [x0, #0x10]
10284a518:	adrp	x27, 39528 ; 0x10c2b2000
10284a51c:	ldr	w2, [x27, #0x360]
10284a520:	cbnz	w2, 0x10284a52c
10284a524:	ldp	x4, x5, [sp, #0x98]
10284a528:	b	0x10284a538
10284a52c:	bl	0x100091de0
10284a530:	ldp	x4, x5, [sp, #0x98]
10284a534:	stp	x4, x5, [x25]
10284a538:	str	x4, [x0, #0x8]
10284a53c:	mov	x4, #0x64
10284a540:	str	w4, [x0, #0x18]
10284a544:	ldr	x4, [sp, #0x68]
10284a548:	stp	x5, x4, [x0, #0x20]
10284a54c:	ldr	x4, [sp, #0xf8]
10284a550:	ldp	x4, x5, [x4, #0x98]
10284a554:	ldr	x4, [x4, #0x30]
10284a558:	ldp	x1, x2, [sp, #0x100]
10284a55c:	mov	x3, x0
10284a560:	mov	x0, x5
10284a564:	blr	x4
10284a568:	cbnz	x1, 0x10284a77c
10284a56c:	cbz	x0, 0x10284a578
10284a570:	ldp	x5, x6, [x0, #0x8]
10284a574:	b	0x10284a580
10284a578:	mov	x6, xzr
10284a57c:	mov	x5, xzr
10284a580:	str	x0, [sp, #0xa8]
10284a584:	str	x6, [sp, #0x58]
10284a588:	str	x5, [sp, #0x90]
10284a58c:	mov	x1, xzr
10284a590:	ldr	x2, [sp, #0x88]
10284a594:	ldr	x3, [sp, #0xc0]
10284a598:	ldr	x4, [sp, #0x80]
10284a59c:	b	0x10284a5b8
10284a5a0:	ldr	x7, [sp, #0x88]
10284a5a4:	add	x7, x7, #0x1
10284a5a8:	ldr	x5, [sp, #0x90]
10284a5ac:	ldr	x6, [sp, #0x58]
10284a5b0:	mov	x4, x1
10284a5b4:	mov	x1, x7
10284a5b8:	cmp	x6, x1
10284a5bc:	b.le	0x10284a75c
10284a5c0:	str	x1, [sp, #0x88]
10284a5c4:	stp	x2, x4, [sp, #0x70]
10284a5c8:	str	x3, [sp, #0xb8]
10284a5cc:	ldr	x7, [x5, x1, lsl #3]
10284a5d0:	str	x7, [sp, #0xb0]
10284a5d4:	cbz	x7, 0x10284a5e0
10284a5d8:	ldr	x8, [x7, #0xa0]
10284a5dc:	b	0x10284a5e4
10284a5e0:	mov	x8, xzr
10284a5e4:	adrp	x0, 22812 ; 0x108166000
10284a5e8:	add	x0, x0, #0xad0
10284a5ec:	mov	x1, x8
10284a5f0:	adrp	x2, 2782 ; 0x103328000
10284a5f4:	add	x2, x2, #0x70
10284a5f8:	mov	x3, #0x9
10284a5fc:	bl	0x10000a840
10284a600:	ldp	x4, x5, [x0]
10284a604:	cmp	x5, #0x11
10284a608:	b.ne	0x10284a750
10284a60c:	ldp	x5, x6, [x4]
10284a610:	ldrsb	x7, [x4, #0x10]
10284a614:	ubfx	x7, x7, #0, #8
10284a618:	mov	x8, #0x6c75
10284a61c:	movk	x8, #0x2d74, lsl #16
10284a620:	movk	x8, #0x6761, lsl #32
10284a624:	movk	x8, #0x6e65, lsl #48
10284a628:	cmp	x6, x8
10284a62c:	cset	x6, eq
10284a630:	mov	x8, #0x6761
10284a634:	movk	x8, #0x2d79, lsl #16
10284a638:	movk	x8, #0x6564, lsl #32
10284a63c:	movk	x8, #0x6166, lsl #48
10284a640:	cmp	x5, x8
10284a644:	cset	x5, eq
10284a648:	and	x5, x5, x6
10284a64c:	cmp	w7, #0x74
10284a650:	cset	x6, eq
10284a654:	and	x5, x5, x6
10284a658:	tbz	w5, #0x0, 0x10284a744
10284a65c:	ldr	x0, [sp, #0xb0]
10284a660:	cbz	x0, 0x10284a66c
10284a664:	ldp	x5, x6, [x0, #0x90]
10284a668:	b	0x10284a674
10284a66c:	mov	x6, xzr
10284a670:	mov	x5, xzr
10284a674:	cmp	x6, #0xd
10284a678:	b.ne	0x10284a738
10284a67c:	ldr	x6, [x5]
10284a680:	mov	x7, #0x6f73
10284a684:	movk	x7, #0x6962, lsl #16
10284a688:	movk	x7, #0x702d, lsl #32
10284a68c:	movk	x7, #0x616c, lsl #48
10284a690:	cmp	x6, x7
10284a694:	b.ne	0x10284a72c
10284a698:	ldr	w6, [x5, #0x8]
10284a69c:	mov	x7, #0x6674
10284a6a0:	movk	x7, #0x726f, lsl #16
10284a6a4:	cmp	w6, w7
10284a6a8:	b.ne	0x10284a720
10284a6ac:	ldrb	w5, [x5, #0xc]
10284a6b0:	cmp	w5, #0x6d
10284a6b4:	b.ne	0x10284a714
10284a6b8:	ldr	x5, [sp, #0x78]
10284a6bc:	add	x1, x5, #0x1
10284a6c0:	ldr	x2, [sp, #0x70]
10284a6c4:	cmp	x2, x1
10284a6c8:	b.lo	0x10284a6d4
10284a6cc:	ldr	x3, [sp, #0xb8]
10284a6d0:	b	0x10284a6f0
10284a6d4:	ldr	x0, [sp, #0xb8]
10284a6d8:	orr	x3, xzr, #0x1
10284a6dc:	adrp	x4, 21303 ; 0x107b81000
10284a6e0:	add	x4, x4, #0xdf8
10284a6e4:	bl	0x10008c680
10284a6e8:	mov	x3, x0
10284a6ec:	ldr	x0, [sp, #0xb0]
10284a6f0:	sub	x5, x1, #0x1
10284a6f4:	adrp	x27, 39528 ; 0x10c2b2000
10284a6f8:	ldr	w6, [x27, #0x360]
10284a6fc:	cbz	w6, 0x10284a70c
10284a700:	ldr	x6, [x3, x5, lsl #3]
10284a704:	bl	0x100091de0
10284a708:	stp	x0, x6, [x25]
10284a70c:	str	x0, [x3, x5, lsl #3]
10284a710:	b	0x10284a5a0
10284a714:	ldp	x2, x1, [sp, #0x70]
10284a718:	ldr	x3, [sp, #0xb8]
10284a71c:	b	0x10284a5a0
10284a720:	ldp	x2, x1, [sp, #0x70]
10284a724:	ldr	x3, [sp, #0xb8]
10284a728:	b	0x10284a5a0
10284a72c:	ldp	x2, x1, [sp, #0x70]
10284a730:	ldr	x3, [sp, #0xb8]
10284a734:	b	0x10284a5a0
10284a738:	ldp	x2, x1, [sp, #0x70]
10284a73c:	ldr	x3, [sp, #0xb8]
10284a740:	b	0x10284a5a0
10284a744:	ldp	x2, x1, [sp, #0x70]
10284a748:	ldr	x3, [sp, #0xb8]
10284a74c:	b	0x10284a5a0
10284a750:	ldp	x2, x1, [sp, #0x70]
10284a754:	ldr	x3, [sp, #0xb8]
10284a758:	b	0x10284a5a0
10284a75c:	ldr	x0, [sp, #0xa8]
10284a760:	cbz	x0, 0x10284a76c
10284a764:	ldp	x5, x6, [x0, #0x20]
10284a768:	b	0x10284a774
10284a76c:	mov	x6, xzr
10284a770:	mov	x5, xzr
10284a774:	cbnz	x6, 0x10284a47c
10284a778:	b	0x10284a79c
10284a77c:	mov	x0, xzr
10284a780:	mov	x3, x1
10284a784:	mov	x4, x2
10284a788:	mov	x1, xzr
10284a78c:	mov	x2, xzr
10284a790:	ldur	x29, [sp, #-0x8]
10284a794:	ldr	x30, [sp], #0xf0
10284a798:	ret
10284a79c:	mov	x0, x3
10284a7a0:	mov	x1, x4
10284a7a4:	mov	x3, xzr
10284a7a8:	mov	x4, xzr
10284a7ac:	ldur	x29, [sp, #-0x8]
10284a7b0:	ldr	x30, [sp], #0xf0
10284a7b4:	ret
10284a7b8:	stp	x0, x1, [sp, #0x8]
10284a7bc:	str	x2, [sp, #0x18]
10284a7c0:	mov	x3, x30
10284a7c4:	bl	0x10008fe50
10284a7c8:	ldp	x0, x1, [sp, #0x8]
10284a7cc:	ldr	x2, [sp, #0x18]
10284a7d0:	b	0x10284a440
10284a7d4:	udf	#0x0
10284a7d8:	udf	#0x0
10284a7dc:	udf	#0x0

# ====== 0x10284a7e0  google3/third_party/jetski/enterprise/enterprise.codeAssistTokenSource.Token ======
10284a7e0:	ldr	x16, [x28, #0x10]
10284a7e4:	cmp	sp, x16
10284a7e8:	b.ls	0x10284a864
10284a7ec:	str	x30, [sp, #-0x30]!
10284a7f0:	stur	x29, [sp, #-0x8]
10284a7f4:	sub	x29, sp, #0x8
10284a7f8:	adrp	x1, 26451 ; 0x108f9d000
10284a7fc:	add	x1, x1, #0x628
10284a800:	adrp	x2, 39524 ; 0x10c2ae000
10284a804:	add	x2, x2, #0x780
10284a808:	bl	0x1021d47b0
10284a80c:	cbnz	x1, 0x10284a854
10284a810:	cbz	x0, 0x10284a828
10284a814:	mov	x1, xzr
10284a818:	mov	x2, xzr
10284a81c:	ldur	x29, [sp, #-0x8]
10284a820:	ldr	x30, [sp], #0x30
10284a824:	ret
10284a828:	orr	x0, xzr, #0x1
10284a82c:	adrp	x1, 2880 ; 0x10338a000
10284a830:	add	x1, x1, #0x130
10284a834:	mov	x2, #0xd
10284a838:	bl	0x1009658e0
10284a83c:	mov	x2, x1
10284a840:	mov	x1, x0
10284a844:	mov	x0, xzr
10284a848:	ldur	x29, [sp, #-0x8]
10284a84c:	ldr	x30, [sp], #0x30
10284a850:	ret
10284a854:	mov	x0, xzr
10284a858:	ldur	x29, [sp, #-0x8]
10284a85c:	ldr	x30, [sp], #0x30
10284a860:	ret
10284a864:	str	x0, [sp, #0x8]
10284a868:	mov	x3, x30
10284a86c:	bl	0x10008fe50
10284a870:	ldr	x0, [sp, #0x8]
10284a874:	b	0x10284a7e0
10284a878:	udf	#0x0
10284a87c:	udf	#0x0

# ====== 0x10284a880  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).syncProject ======
10284a880:	ldr	x16, [x28, #0x10]
10284a884:	sub	x17, sp, #0x170
10284a888:	cmp	x17, x16
10284a88c:	b.ls	0x10284ac44
10284a890:	sub	x20, sp, #0x1f0
10284a894:	stp	x29, x30, [x20, #-0x8]
10284a898:	mov	sp, x20
10284a89c:	sub	x29, sp, #0x8
10284a8a0:	str	x1, [sp, #0x200]
10284a8a4:	str	x2, [sp, #0x208]
10284a8a8:	ldr	x3, [x0, #0xc8]
10284a8ac:	cbz	x3, 0x10284abc8
10284a8b0:	str	x0, [sp, #0x1f8]
10284a8b4:	str	x2, [sp, #0x208]
10284a8b8:	str	x1, [sp, #0x200]
10284a8bc:	ldp	x3, x0, [x3]
10284a8c0:	ldr	x3, [x3, #0x20]
10284a8c4:	blr	x3
10284a8c8:	cbnz	x2, 0x10284abb4
10284a8cc:	str	x1, [sp, #0xb8]
10284a8d0:	str	x0, [sp, #0xd0]
10284a8d4:	ldr	x3, [sp, #0x1f8]
10284a8d8:	ldr	x3, [x3, #0xc8]
10284a8dc:	ldp	x3, x0, [x3]
10284a8e0:	ldr	x3, [x3, #0x38]
10284a8e4:	ldr	x1, [sp, #0x200]
10284a8e8:	ldr	x2, [sp, #0x208]
10284a8ec:	blr	x3
10284a8f0:	cbnz	x2, 0x10284aba0
10284a8f4:	str	x1, [sp, #0xc0]
10284a8f8:	str	x0, [sp, #0xe0]
10284a8fc:	ldr	x1, [sp, #0x1f8]
10284a900:	add	x0, x1, #0xd8
10284a904:	str	x0, [sp, #0x180]
10284a908:	bl	0x10009c2b0
10284a90c:	ldr	x1, [sp, #0x1f8]
10284a910:	ldp	x0, x2, [x1]
10284a914:	ldr	x3, [sp, #0xc0]
10284a918:	cmp	x3, #0x0
10284a91c:	orr	x4, xzr, #0x6
10284a920:	csel	x3, x4, x3, eq
10284a924:	adrp	x4, 2719 ; 0x1032e9000
10284a928:	add	x4, x4, #0x246
10284a92c:	ldr	x5, [sp, #0xe0]
10284a930:	csel	x4, x4, x5, eq
10284a934:	ldr	x5, [sp, #0xb8]
10284a938:	cmp	x5, x2
10284a93c:	b.ne	0x10284aa64
10284a940:	str	x4, [sp, #0xe0]
10284a944:	str	x3, [sp, #0xc0]
10284a948:	ldr	x1, [sp, #0xd0]
10284a94c:	mov	x2, x5
10284a950:	bl	0x10000c320
10284a954:	tbz	w0, #0x0, 0x10284aa54
10284a958:	ldr	x3, [sp, #0x1f8]
10284a95c:	ldp	x0, x4, [x3, #0x10]
10284a960:	ldr	x2, [sp, #0xc0]
10284a964:	cmp	x2, x4
10284a968:	b.eq	0x10284a980
10284a96c:	mov	x1, x3
10284a970:	mov	x3, x2
10284a974:	ldr	x4, [sp, #0xe0]
10284a978:	ldr	x5, [sp, #0xb8]
10284a97c:	b	0x10284aa64
10284a980:	ldr	x1, [sp, #0xe0]
10284a984:	bl	0x10000c320
10284a988:	tbnz	w0, #0x0, 0x10284a9a0
10284a98c:	ldr	x1, [sp, #0x1f8]
10284a990:	ldr	x3, [sp, #0xc0]
10284a994:	ldr	x4, [sp, #0xe0]
10284a998:	ldr	x5, [sp, #0xb8]
10284a99c:	b	0x10284aa64
10284a9a0:	ldr	x1, [sp, #0x1f8]
10284a9a4:	ldr	x2, [x1, #0x28]
10284a9a8:	str	x2, [sp, #0xc8]
10284a9ac:	add	x2, sp, #0xe8
10284a9b0:	ldp	q16, q17, [x1]
10284a9b4:	stp	q16, q17, [x2]
10284a9b8:	ldp	q16, q17, [x1, #0x20]
10284a9bc:	stp	q16, q17, [x2, #0x20]
10284a9c0:	ldp	q16, q17, [x1, #0x40]
10284a9c4:	stp	q16, q17, [x2, #0x40]
10284a9c8:	ldp	q16, q17, [x1, #0x60]
10284a9cc:	stp	q16, q17, [x2, #0x60]
10284a9d0:	ldr	q16, [x1, #0x80]
10284a9d4:	str	q16, [x2, #0x80]
10284a9d8:	ldr	x25, [x1, #0x90]
10284a9dc:	str	x25, [x2, #0x90]
10284a9e0:	ldr	x0, [sp, #0x180]
10284a9e4:	bl	0x10009c510
10284a9e8:	ldr	x0, [sp, #0xc8]
10284a9ec:	cbz	x0, 0x10284aa04
10284a9f0:	mov	x0, xzr
10284a9f4:	mov	x1, xzr
10284a9f8:	ldp	x29, x30, [sp, #-0x8]
10284a9fc:	add	sp, sp, #0x1f0
10284aa00:	ret
10284aa04:	add	x3, sp, #0x8
10284aa08:	add	x4, sp, #0xe8
10284aa0c:	ldp	q16, q17, [x4]
10284aa10:	stp	q16, q17, [x3]
10284aa14:	ldp	q16, q17, [x4, #0x20]
10284aa18:	stp	q16, q17, [x3, #0x20]
10284aa1c:	ldp	q16, q17, [x4, #0x40]
10284aa20:	stp	q16, q17, [x3, #0x40]
10284aa24:	ldp	q16, q17, [x4, #0x60]
10284aa28:	stp	q16, q17, [x3, #0x60]
10284aa2c:	ldr	q16, [x4, #0x80]
10284aa30:	str	q16, [x3, #0x80]
10284aa34:	ldr	x25, [x4, #0x90]
10284aa38:	str	x25, [x3, #0x90]
10284aa3c:	ldp	x0, x1, [sp, #0x1f8]
10284aa40:	ldr	x2, [sp, #0x208]
10284aa44:	bl	0x10284ac60
10284aa48:	ldp	x29, x30, [sp, #-0x8]
10284aa4c:	add	sp, sp, #0x1f0
10284aa50:	ret
10284aa54:	ldr	x1, [sp, #0x1f8]
10284aa58:	ldr	x3, [sp, #0xc0]
10284aa5c:	ldr	x4, [sp, #0xe0]
10284aa60:	ldr	x5, [sp, #0xb8]
10284aa64:	ldr	x0, [x1, #0xf0]
10284aa68:	str	x0, [sp, #0xd8]
10284aa6c:	str	x5, [x1, #0x8]
10284aa70:	adrp	x27, 39528 ; 0x10c2b2000
10284aa74:	ldr	w2, [x27, #0x360]
10284aa78:	cbnz	w2, 0x10284aa84
10284aa7c:	ldr	x7, [sp, #0xd0]
10284aa80:	b	0x10284aaa4
10284aa84:	ldr	x2, [x1, #0x10]
10284aa88:	ldr	x5, [x1, #0x20]
10284aa8c:	ldr	x6, [x1]
10284aa90:	bl	0x100091e10
10284aa94:	ldr	x7, [sp, #0xd0]
10284aa98:	stp	x7, x6, [x25]
10284aa9c:	stp	x4, x2, [x25, #0x10]
10284aaa0:	str	x5, [x25, #0x20]
10284aaa4:	str	x7, [x1]
10284aaa8:	stp	x4, x3, [x1, #0x10]
10284aaac:	stp	xzr, xzr, [x1, #0x20]
10284aab0:	bl	0x1000876c0
10284aab4:	adrp	x27, 39528 ; 0x10c2b2000
10284aab8:	ldr	w1, [x27, #0x360]
10284aabc:	cbnz	w1, 0x10284aac8
10284aac0:	ldr	x1, [sp, #0x1f8]
10284aac4:	b	0x10284aad8
10284aac8:	ldr	x1, [sp, #0x1f8]
10284aacc:	ldr	x2, [x1, #0xf0]
10284aad0:	bl	0x100091de0
10284aad4:	stp	x0, x2, [x25]
10284aad8:	str	x0, [x1, #0xf0]
10284aadc:	bl	0x1000876c0
10284aae0:	adrp	x27, 39528 ; 0x10c2b2000
10284aae4:	ldr	w1, [x27, #0x360]
10284aae8:	cbnz	w1, 0x10284aaf4
10284aaec:	ldr	x1, [sp, #0x1f8]
10284aaf0:	b	0x10284ab04
10284aaf4:	ldr	x1, [sp, #0x1f8]
10284aaf8:	ldr	x2, [x1, #0xf8]
10284aafc:	bl	0x100091de0
10284ab00:	stp	x0, x2, [x25]
10284ab04:	str	x0, [x1, #0xf8]
10284ab08:	bl	0x1000876c0
10284ab0c:	adrp	x27, 39528 ; 0x10c2b2000
10284ab10:	ldr	w1, [x27, #0x360]
10284ab14:	cbnz	w1, 0x10284ab20
10284ab18:	ldr	x1, [sp, #0x1f8]
10284ab1c:	b	0x10284ab30
10284ab20:	ldr	x1, [sp, #0x1f8]
10284ab24:	ldr	x2, [x1, #0x100]
10284ab28:	bl	0x100091de0
10284ab2c:	stp	x0, x2, [x25]
10284ab30:	str	x0, [x1, #0x100]
10284ab34:	add	x2, sp, #0xe8
10284ab38:	ldp	q16, q17, [x1]
10284ab3c:	stp	q16, q17, [x2]
10284ab40:	ldp	q16, q17, [x1, #0x20]
10284ab44:	stp	q16, q17, [x2, #0x20]
10284ab48:	ldp	q16, q17, [x1, #0x40]
10284ab4c:	stp	q16, q17, [x2, #0x40]
10284ab50:	ldp	q16, q17, [x1, #0x60]
10284ab54:	stp	q16, q17, [x2, #0x60]
10284ab58:	ldr	q16, [x1, #0x80]
10284ab5c:	str	q16, [x2, #0x80]
10284ab60:	ldr	x25, [x1, #0x90]
10284ab64:	str	x25, [x2, #0x90]
10284ab68:	ldr	x0, [sp, #0x180]
10284ab6c:	bl	0x10009c510
10284ab70:	add	x2, sp, #0x188
10284ab74:	stp	xzr, xzr, [x2]
10284ab78:	stp	xzr, xzr, [x2, #0x10]
10284ab7c:	stp	xzr, xzr, [x2, #0x20]
10284ab80:	stp	xzr, xzr, [x2, #0x30]
10284ab84:	stp	xzr, xzr, [x2, #0x40]
10284ab88:	stp	xzr, xzr, [x2, #0x50]
10284ab8c:	adrp	x0, 22795 ; 0x108155000
10284ab90:	add	x0, x0, #0x4f8
10284ab94:	ldr	x1, [sp, #0xd8]
10284ab98:	bl	0x100025010
10284ab9c:	b	0x10284abec
10284aba0:	mov	x0, x2
10284aba4:	mov	x1, x3
10284aba8:	ldp	x29, x30, [sp, #-0x8]
10284abac:	add	sp, sp, #0x1f0
10284abb0:	ret
10284abb4:	mov	x0, x2
10284abb8:	mov	x1, x3
10284abbc:	ldp	x29, x30, [sp, #-0x8]
10284abc0:	add	sp, sp, #0x1f0
10284abc4:	ret
10284abc8:	mov	x0, xzr
10284abcc:	mov	x1, xzr
10284abd0:	ldp	x29, x30, [sp, #-0x8]
10284abd4:	add	sp, sp, #0x1f0
10284abd8:	ret
10284abdc:	ldr	x0, [x4]
10284abe0:	bl	0x102857da0
10284abe4:	add	x0, sp, #0x188
10284abe8:	bl	0x100025080
10284abec:	ldp	x3, x4, [sp, #0x188]
10284abf0:	cbnz	x3, 0x10284abdc
10284abf4:	add	x3, sp, #0x8
10284abf8:	add	x4, sp, #0xe8
10284abfc:	ldp	q16, q17, [x4]
10284ac00:	stp	q16, q17, [x3]
10284ac04:	ldp	q16, q17, [x4, #0x20]
10284ac08:	stp	q16, q17, [x3, #0x20]
10284ac0c:	ldp	q16, q17, [x4, #0x40]
10284ac10:	stp	q16, q17, [x3, #0x40]
10284ac14:	ldp	q16, q17, [x4, #0x60]
10284ac18:	stp	q16, q17, [x3, #0x60]
10284ac1c:	ldr	q16, [x4, #0x80]
10284ac20:	str	q16, [x3, #0x80]
10284ac24:	ldr	x25, [x4, #0x90]
10284ac28:	str	x25, [x3, #0x90]
10284ac2c:	ldp	x0, x1, [sp, #0x1f8]
10284ac30:	ldr	x2, [sp, #0x208]
10284ac34:	bl	0x10284ac60
10284ac38:	ldp	x29, x30, [sp, #-0x8]
10284ac3c:	add	sp, sp, #0x1f0
10284ac40:	ret
10284ac44:	stp	x0, x1, [sp, #0x8]
10284ac48:	str	x2, [sp, #0x18]
10284ac4c:	mov	x3, x30
10284ac50:	bl	0x10008fe50
10284ac54:	ldp	x0, x1, [sp, #0x8]
10284ac58:	ldr	x2, [sp, #0x18]
10284ac5c:	b	0x10284a880

# ====== 0x10284ac60  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).findAgent ======
10284ac60:	ldr	x16, [x28, #0x10]
10284ac64:	sub	x17, sp, #0x230
10284ac68:	cmp	x17, x16
10284ac6c:	b.ls	0x10284b064
10284ac70:	sub	x20, sp, #0x2b0
10284ac74:	stp	x29, x30, [x20, #-0x8]
10284ac78:	mov	sp, x20
10284ac7c:	sub	x29, sp, #0x8
10284ac80:	str	x1, [sp, #0x358]
10284ac84:	str	x2, [sp, #0x360]
10284ac88:	str	xzr, [sp, #0x2a0]
10284ac8c:	strb	wzr, [sp, #0x3f]
10284ac90:	stp	xzr, xzr, [sp, #0xf8]
10284ac94:	ldr	x5, [sp, #0x2c0]
10284ac98:	cbz	x5, 0x10284b020
10284ac9c:	ldp	x3, x4, [x0, #0x98]
10284aca0:	ldr	x5, [sp, #0x2d0]
10284aca4:	add	x6, sp, #0x118
10284aca8:	add	x7, sp, #0x2b8
10284acac:	ldp	q16, q17, [x7]
10284acb0:	stp	q16, q17, [x6]
10284acb4:	ldp	q16, q17, [x7, #0x20]
10284acb8:	stp	q16, q17, [x6, #0x20]
10284acbc:	ldp	q16, q17, [x7, #0x40]
10284acc0:	stp	q16, q17, [x6, #0x40]
10284acc4:	ldp	q16, q17, [x7, #0x60]
10284acc8:	stp	q16, q17, [x6, #0x60]
10284accc:	ldr	q16, [x7, #0x80]
10284acd0:	str	q16, [x6, #0x80]
10284acd4:	ldr	x25, [x7, #0x90]
10284acd8:	str	x25, [x6, #0x90]
10284acdc:	cbnz	x5, 0x10284acf0
10284ace0:	adrp	x5, 2719 ; 0x1032e9000
10284ace4:	add	x5, x5, #0x246
10284ace8:	orr	x7, xzr, #0x6
10284acec:	stp	x5, x7, [sp, #0x128]
10284acf0:	str	x0, [sp, #0x350]
10284acf4:	ldr	x5, [sp, #0x160]
10284acf8:	cbnz	x5, 0x10284ad0c
10284acfc:	adrp	x5, 2695 ; 0x1032d1000
10284ad00:	add	x5, x5, #0xec3
10284ad04:	orr	x7, xzr, #0x4
10284ad08:	stp	x5, x7, [sp, #0x158]
10284ad0c:	add	x5, sp, #0x60
10284ad10:	ldp	q16, q17, [x6]
10284ad14:	stp	q16, q17, [x5]
10284ad18:	ldp	q16, q17, [x6, #0x20]
10284ad1c:	stp	q16, q17, [x5, #0x20]
10284ad20:	ldp	q16, q17, [x6, #0x40]
10284ad24:	stp	q16, q17, [x5, #0x40]
10284ad28:	ldp	q16, q17, [x6, #0x60]
10284ad2c:	stp	q16, q17, [x5, #0x60]
10284ad30:	ldr	q16, [x6, #0x80]
10284ad34:	str	q16, [x5, #0x80]
10284ad38:	ldr	x25, [x6, #0x90]
10284ad3c:	str	x25, [x5, #0x90]
10284ad40:	add	x0, sp, #0x1d0
10284ad44:	stp	xzr, xzr, [x0]
10284ad48:	stp	xzr, xzr, [x0, #0x10]
10284ad4c:	stp	xzr, xzr, [x0, #0x20]
10284ad50:	stp	xzr, xzr, [x0, #0x30]
10284ad54:	stp	xzr, xzr, [x0, #0x40]
10284ad58:	stp	xzr, xzr, [x0, #0x50]
10284ad5c:	stp	xzr, xzr, [x0, #0x60]
10284ad60:	stp	xzr, xzr, [x0, #0x70]
10284ad64:	stp	xzr, xzr, [x0, #0x80]
10284ad68:	stp	xzr, xzr, [x0, #0x90]
10284ad6c:	str	xzr, [x0, #0xa0]
10284ad70:	add	x6, sp, #0x1d0
10284ad74:	ldp	q16, q17, [x5]
10284ad78:	stp	q16, q17, [x6]
10284ad7c:	ldp	q16, q17, [x5, #0x20]
10284ad80:	stp	q16, q17, [x6, #0x20]
10284ad84:	ldp	q16, q17, [x5, #0x40]
10284ad88:	stp	q16, q17, [x6, #0x40]
10284ad8c:	ldp	q16, q17, [x5, #0x60]
10284ad90:	stp	q16, q17, [x6, #0x60]
10284ad94:	ldr	q16, [x5, #0x80]
10284ad98:	str	q16, [x6, #0x80]
10284ad9c:	ldr	x25, [x5, #0x90]
10284ada0:	str	x25, [x6, #0x90]
10284ada4:	add	x27, sp, #0x268
10284ada8:	stp	x3, x4, [x27]
10284adac:	bl	0x10284a2a0
10284adb0:	cbz	x2, 0x10284aeb4
10284adb4:	str	x3, [sp, #0x108]
10284adb8:	str	x2, [sp, #0x48]
10284adbc:	orr	x0, xzr, #0x8
10284adc0:	adrp	x1, 21617 ; 0x107cbb000
10284adc4:	add	x1, x1, #0x4b0
10284adc8:	orr	x2, xzr, #0x1
10284adcc:	bl	0x100021ac0
10284add0:	str	x0, [sp, #0x298]
10284add4:	ldr	x1, [sp, #0x108]
10284add8:	adrp	x2, 21283 ; 0x107b6d000
10284addc:	add	x2, x2, #0xb40
10284ade0:	mov	x3, x0
10284ade4:	ldr	x0, [sp, #0x48]
10284ade8:	bl	0x100963660
10284adec:	tbz	w0, #0x0, 0x10284ae8c
10284adf0:	ldr	x2, [sp, #0x298]
10284adf4:	ldr	x2, [x2]
10284adf8:	str	x2, [sp, #0x110]
10284adfc:	add	x3, sp, #0x278
10284ae00:	stp	xzr, xzr, [x3]
10284ae04:	stp	xzr, xzr, [x3, #0x10]
10284ae08:	ldp	x0, x1, [x2]
10284ae0c:	bl	0x100086fc0
10284ae10:	adrp	x2, 23474 ; 0x1083fc000
10284ae14:	add	x2, x2, #0xdc8
10284ae18:	add	x27, sp, #0x278
10284ae1c:	stp	x2, x0, [x27]
10284ae20:	ldr	x2, [sp, #0x110]
10284ae24:	ldp	x0, x1, [x2, #0x10]
10284ae28:	bl	0x100086fc0
10284ae2c:	adrp	x2, 23474 ; 0x1083fc000
10284ae30:	add	x2, x2, #0xdc8
10284ae34:	add	x27, sp, #0x288
10284ae38:	stp	x2, x0, [x27]
10284ae3c:	adrp	x0, 3373 ; 0x103577000
10284ae40:	add	x0, x0, #0xb38
10284ae44:	mov	x1, #0x5d
10284ae48:	add	x2, sp, #0x278
10284ae4c:	orr	x3, xzr, #0x2
10284ae50:	mov	x4, x3
10284ae54:	bl	0x100112000
10284ae58:	adrp	x27, 39189 ; 0x10c15f000
10284ae5c:	add	x27, x27, #0xca0
10284ae60:	ldp	x2, x3, [x27]
10284ae64:	mov	x4, x1
10284ae68:	mov	x1, x2
10284ae6c:	mov	x2, x3
10284ae70:	mov	x3, x0
10284ae74:	orr	x0, xzr, #0x1
10284ae78:	bl	0x100965df0
10284ae7c:	stp	x0, x1, [sp, #0xf8]
10284ae80:	ldp	x29, x30, [sp, #-0x8]
10284ae84:	add	sp, sp, #0x2b0
10284ae88:	ret
10284ae8c:	adrp	x0, 2782 ; 0x103328000
10284ae90:	add	x0, x0, #0x79
10284ae94:	mov	x1, #0x9
10284ae98:	ldr	x2, [sp, #0x48]
10284ae9c:	ldr	x3, [sp, #0x108]
10284aea0:	bl	0x102851af0
10284aea4:	stp	x0, x1, [sp, #0xf8]
10284aea8:	ldp	x29, x30, [sp, #-0x8]
10284aeac:	add	sp, sp, #0x2b0
10284aeb0:	ret
10284aeb4:	str	x1, [sp, #0x50]
10284aeb8:	str	x0, [sp, #0x1b0]
10284aebc:	ldr	x1, [sp, #0x350]
10284aec0:	add	x0, x1, #0xd8
10284aec4:	str	x0, [sp, #0x1b8]
10284aec8:	bl	0x10009c2b0
10284aecc:	adrp	x1, 16 ; 0x10285a000
10284aed0:	add	x1, x1, #0xed0
10284aed4:	ldr	x2, [sp, #0x1b8]
10284aed8:	stp	x1, x2, [sp, #0x1c0]
10284aedc:	add	x1, sp, #0x1c0
10284aee0:	str	x1, [sp, #0x2a0]
10284aee4:	orr	x1, xzr, #0x1
10284aee8:	strb	w1, [sp, #0x3f]
10284aeec:	ldr	x1, [sp, #0x350]
10284aef0:	ldp	x0, x2, [x1]
10284aef4:	add	x27, sp, #0x2b8
10284aef8:	ldp	x3, x4, [x27]
10284aefc:	cmp	x2, x4
10284af00:	b.ne	0x10284af88
10284af04:	mov	x1, x3
10284af08:	bl	0x10000c320
10284af0c:	tbz	w0, #0x0, 0x10284af88
10284af10:	add	x27, sp, #0x2c8
10284af14:	ldp	x1, x3, [x27]
10284af18:	ldr	x4, [sp, #0x350]
10284af1c:	ldp	x0, x2, [x4, #0x10]
10284af20:	cmp	x2, x3
10284af24:	b.ne	0x10284af88
10284af28:	bl	0x10000c320
10284af2c:	tbz	w0, #0x0, 0x10284af88
10284af30:	ldr	x0, [sp, #0x50]
10284af34:	ldr	x1, [sp, #0x350]
10284af38:	str	x0, [x1, #0x28]
10284af3c:	adrp	x27, 39528 ; 0x10c2b2000
10284af40:	ldr	w0, [x27, #0x360]
10284af44:	cbnz	w0, 0x10284af50
10284af48:	ldr	x2, [sp, #0x1b0]
10284af4c:	b	0x10284af60
10284af50:	ldr	x0, [x1, #0x20]
10284af54:	bl	0x100091de0
10284af58:	ldr	x2, [sp, #0x1b0]
10284af5c:	stp	x2, x0, [x25]
10284af60:	str	x2, [x1, #0x20]
10284af64:	stp	xzr, xzr, [sp, #0xf8]
10284af68:	strb	wzr, [sp, #0x3f]
10284af6c:	ldr	x26, [sp, #0x2a0]
10284af70:	ldr	x0, [x26]
10284af74:	blr	x0
10284af78:	ldp	x0, x1, [sp, #0xf8]
10284af7c:	ldp	x29, x30, [sp, #-0x8]
10284af80:	add	sp, sp, #0x2b0
10284af84:	ret
10284af88:	nop
10284af8c:	orr	x0, xzr, #0x1
10284af90:	adrp	x1, 3165 ; 0x1034a7000
10284af94:	add	x1, x1, #0xf1c
10284af98:	orr	x2, xzr, #0x20
10284af9c:	bl	0x1009658e0
10284afa0:	str	x0, [sp, #0x40]
10284afa4:	str	x1, [sp, #0x58]
10284afa8:	nop
10284afac:	orr	x0, xzr, #0x40
10284afb0:	adrp	x1, 25232 ; 0x108ada000
10284afb4:	add	x1, x1, #0xac0
10284afb8:	orr	x2, xzr, #0x1
10284afbc:	bl	0x100022b20
10284afc0:	mov	x3, #0xa
10284afc4:	str	w3, [x0]
10284afc8:	ldr	x3, [sp, #0x40]
10284afcc:	str	x3, [x0, #0x8]
10284afd0:	adrp	x27, 39528 ; 0x10c2b2000
10284afd4:	ldr	w3, [x27, #0x360]
10284afd8:	cbnz	w3, 0x10284afe4
10284afdc:	ldr	x1, [sp, #0x58]
10284afe0:	b	0x10284aff0
10284afe4:	bl	0x100091dd0
10284afe8:	ldr	x1, [sp, #0x58]
10284afec:	str	x1, [x25]
10284aff0:	str	x1, [x0, #0x10]
10284aff4:	adrp	x1, 26349 ; 0x108f37000
10284aff8:	add	x1, x1, #0x88
10284affc:	stp	x1, x0, [sp, #0xf8]
10284b000:	strb	wzr, [sp, #0x3f]
10284b004:	ldr	x26, [sp, #0x2a0]
10284b008:	ldr	x0, [x26]
10284b00c:	blr	x0
10284b010:	ldp	x0, x1, [sp, #0xf8]
10284b014:	ldp	x29, x30, [sp, #-0x8]
10284b018:	add	sp, sp, #0x2b0
10284b01c:	ret
10284b020:	adrp	x27, 39188 ; 0x10c15f000
10284b024:	add	x27, x27, #0xca0
10284b028:	ldp	x1, x2, [x27]
10284b02c:	orr	x0, xzr, #0x1
10284b030:	adrp	x3, 3349 ; 0x103560000
10284b034:	add	x3, x3, #0x941
10284b038:	mov	x4, #0x4a
10284b03c:	bl	0x100965df0
10284b040:	stp	x0, x1, [sp, #0xf8]
10284b044:	ldp	x29, x30, [sp, #-0x8]
10284b048:	add	sp, sp, #0x2b0
10284b04c:	ret
10284b050:	bl	0x10004cdc0
10284b054:	ldp	x0, x1, [sp, #0xf8]
10284b058:	ldp	x29, x30, [sp, #-0x8]
10284b05c:	add	sp, sp, #0x2b0
10284b060:	ret
10284b064:	stp	x0, x1, [sp, #0xa0]
10284b068:	str	x2, [sp, #0xb0]
10284b06c:	mov	x3, x30
10284b070:	bl	0x10008fe50
10284b074:	ldp	x0, x1, [sp, #0xa0]
10284b078:	ldr	x2, [sp, #0xb0]
10284b07c:	b	0x10284ac60

# ====== 0x10284b080  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).agent ======
10284b080:	ldr	x16, [x28, #0x10]
10284b084:	sub	x17, sp, #0x10
10284b088:	cmp	x17, x16
10284b08c:	b.ls	0x10284b220
10284b090:	str	x30, [sp, #-0x90]!
10284b094:	stur	x29, [sp, #-0x8]
10284b098:	sub	x29, sp, #0x8
10284b09c:	str	xzr, [sp, #0x80]
10284b0a0:	strb	wzr, [sp, #0x3f]
10284b0a4:	stp	xzr, xzr, [sp, #0x60]
10284b0a8:	stp	xzr, xzr, [sp, #0x48]
10284b0ac:	ldrsb	x27, [x0]
10284b0b0:	add	x3, x0, #0xe8
10284b0b4:	adrp	x27, 39523 ; 0x10c2ae000
10284b0b8:	ldrb	w4, [x27, #0x78e]
10284b0bc:	tbz	w4, #0x0, 0x10284b0d0
10284b0c0:	orr	x4, xzr, #0x1
10284b0c8:	add	x5, x5, x4
10284b0cc:	b	0x10284b0e4
10284b0d0:	orr	x4, xzr, #0x1
10284b0d4:	ldaxr	w5, [x3]
10284b0d8:	add	x5, x5, x4
10284b0dc:	stlxr	w27, w5, [x3]
10284b0e0:	cbnz	x27, 0x10284b0d4
10284b0e4:	tbz	w5, #0x1f, 0x10284b100
10284b0e8:	str	x0, [sp, #0x98]
10284b0ec:	add	x0, x0, #0xe4
10284b0f0:	mov	x1, xzr
10284b0f4:	mov	x2, xzr
10284b0f8:	bl	0x10008b640
10284b0fc:	ldr	x0, [sp, #0x98]
10284b100:	add	x3, x0, #0xd8
10284b104:	adrp	x4, 15 ; 0x10285a000
10284b108:	add	x4, x4, #0xf10
10284b10c:	stp	x4, x3, [sp, #0x70]
10284b110:	add	x3, sp, #0x70
10284b114:	str	x3, [sp, #0x80]
10284b118:	orr	x3, xzr, #0x1
10284b11c:	strb	w3, [sp, #0x3f]
10284b120:	ldr	x3, [x0, #0x28]
10284b124:	cbnz	x3, 0x10284b134
10284b128:	mov	x1, xzr
10284b12c:	mov	x0, xzr
10284b130:	b	0x10284b138
10284b134:	bl	0x10284c1d0
10284b138:	cbnz	x1, 0x10284b1dc
10284b13c:	nop
10284b140:	orr	x0, xzr, #0x1
10284b144:	adrp	x1, 3164 ; 0x1034a7000
10284b148:	add	x1, x1, #0xf1c
10284b14c:	orr	x2, xzr, #0x20
10284b150:	bl	0x1009658e0
10284b154:	str	x0, [sp, #0x40]
10284b158:	str	x1, [sp, #0x58]
10284b15c:	nop
10284b160:	orr	x0, xzr, #0x40
10284b164:	adrp	x1, 25231 ; 0x108ada000
10284b168:	add	x1, x1, #0xac0
10284b16c:	orr	x2, xzr, #0x1
10284b170:	bl	0x100022b20
10284b174:	mov	x3, #0xa
10284b178:	str	w3, [x0]
10284b17c:	ldr	x3, [sp, #0x40]
10284b180:	str	x3, [x0, #0x8]
10284b184:	adrp	x27, 39527 ; 0x10c2b2000
10284b188:	ldr	w3, [x27, #0x360]
10284b18c:	cbnz	w3, 0x10284b198
10284b190:	ldr	x1, [sp, #0x58]
10284b194:	b	0x10284b1a4
10284b198:	bl	0x100091dd0
10284b19c:	ldr	x1, [sp, #0x58]
10284b1a0:	str	x1, [x25]
10284b1a4:	str	x1, [x0, #0x10]
10284b1a8:	stp	xzr, xzr, [sp, #0x60]
10284b1ac:	adrp	x1, 26348 ; 0x108f37000
10284b1b0:	add	x1, x1, #0x88
10284b1b4:	stp	x1, x0, [sp, #0x48]
10284b1b8:	strb	wzr, [sp, #0x3f]
10284b1bc:	ldr	x26, [sp, #0x80]
10284b1c0:	ldr	x0, [x26]
10284b1c4:	blr	x0
10284b1c8:	ldp	x2, x3, [sp, #0x48]
10284b1cc:	ldp	x0, x1, [sp, #0x60]
10284b1d0:	ldur	x29, [sp, #-0x8]
10284b1d4:	ldr	x30, [sp], #0x90
10284b1d8:	ret
10284b1dc:	stp	x0, x1, [sp, #0x60]
10284b1e0:	stp	xzr, xzr, [sp, #0x48]
10284b1e4:	strb	wzr, [sp, #0x3f]
10284b1e8:	ldr	x26, [sp, #0x80]
10284b1ec:	ldr	x0, [x26]
10284b1f0:	blr	x0
10284b1f4:	ldp	x2, x3, [sp, #0x48]
10284b1f8:	ldp	x0, x1, [sp, #0x60]
10284b1fc:	ldur	x29, [sp, #-0x8]
10284b200:	ldr	x30, [sp], #0x90
10284b204:	ret
10284b208:	bl	0x10004cdc0
10284b20c:	ldp	x0, x1, [sp, #0x60]
10284b210:	ldp	x2, x3, [sp, #0x48]
10284b214:	ldur	x29, [sp, #-0x8]
10284b218:	ldr	x30, [sp], #0x90
10284b21c:	ret
10284b220:	str	x0, [sp, #0x8]
10284b224:	mov	x3, x30
10284b228:	bl	0x10008fe50
10284b22c:	ldr	x0, [sp, #0x8]
10284b230:	b	0x10284b080
10284b234:	udf	#0x0
10284b238:	udf	#0x0
10284b23c:	udf	#0x0

# ====== 0x10284b240  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).waitForProjectChange ======
10284b240:	ldr	x16, [x28, #0x10]
10284b244:	sub	x17, sp, #0x40
10284b248:	cmp	x17, x16
10284b24c:	b.ls	0x10284b4d4
10284b250:	str	x30, [sp, #-0xc0]!
10284b254:	stur	x29, [sp, #-0x8]
10284b258:	sub	x29, sp, #0x8
10284b25c:	str	xzr, [sp, #0xb0]
10284b260:	stp	x0, x1, [sp, #0xc8]
10284b264:	stp	x3, x4, [sp, #0xe0]
10284b268:	str	x2, [sp, #0xd8]
10284b26c:	strb	wzr, [sp, #0x47]
10284b270:	stp	xzr, xzr, [sp, #0x60]
10284b274:	adrp	x27, 26514 ; 0x108fdd000
10284b278:	ldr	x0, [x27, #0x940]
10284b27c:	bl	0x1000b0b50
10284b280:	str	x0, [sp, #0x70]
10284b284:	adrp	x1, 15 ; 0x10285a000
10284b288:	add	x1, x1, #0xf90
10284b28c:	stp	x1, x0, [sp, #0xa0]
10284b290:	add	x1, sp, #0xa0
10284b294:	str	x1, [sp, #0xb0]
10284b298:	orr	x1, xzr, #0x1
10284b29c:	strb	w1, [sp, #0x47]
10284b2a0:	ldr	x1, [sp, #0xd0]
10284b2a4:	ldr	x1, [x1, #0x20]
10284b2a8:	ldr	x0, [sp, #0xd8]
10284b2ac:	blr	x1
10284b2b0:	ldr	x1, [sp, #0x70]
10284b2b4:	ldr	x1, [x1]
10284b2b8:	add	x2, sp, #0x80
10284b2bc:	stp	xzr, xzr, [x2]
10284b2c0:	stp	xzr, xzr, [x2, #0x10]
10284b2c4:	str	x0, [sp, #0x90]
10284b2c8:	str	x1, [sp, #0x80]
10284b2cc:	add	x0, sp, #0x80
10284b2d0:	add	x1, sp, #0x48
10284b2d4:	mov	x2, xzr
10284b2d8:	mov	x3, xzr
10284b2dc:	orr	x4, xzr, #0x2
10284b2e0:	orr	x5, xzr, #0x1
10284b2e4:	bl	0x100063570
10284b2e8:	cbnz	x0, 0x10284b48c
10284b2ec:	ldp	x0, x1, [sp, #0xc8]
10284b2f0:	ldr	x2, [sp, #0xd8]
10284b2f4:	bl	0x10284a880
10284b2f8:	ldr	x0, [sp, #0xc8]
10284b2fc:	ldrsb	x27, [x0]
10284b300:	add	x3, x0, #0xe8
10284b304:	adrp	x27, 39523 ; 0x10c2ae000
10284b308:	ldrb	w4, [x27, #0x78e]
10284b30c:	tbz	w4, #0x0, 0x10284b320
10284b310:	orr	x4, xzr, #0x1
10284b318:	add	x5, x5, x4
10284b31c:	b	0x10284b334
10284b320:	orr	x4, xzr, #0x1
10284b324:	ldaxr	w5, [x3]
10284b328:	add	x5, x5, x4
10284b32c:	stlxr	w27, w5, [x3]
10284b330:	cbnz	x27, 0x10284b324
10284b334:	str	x3, [sp, #0x78]
10284b338:	tbz	w5, #0x1f, 0x10284b354
10284b33c:	add	x0, x0, #0xe4
10284b340:	mov	x1, xzr
10284b344:	mov	x2, xzr
10284b348:	bl	0x10008b640
10284b34c:	ldr	x0, [sp, #0xc8]
10284b350:	ldr	x3, [sp, #0x78]
10284b354:	ldr	x4, [x0, #0x28]
10284b358:	cbnz	x4, 0x10284b368
10284b35c:	mov	x1, xzr
10284b360:	mov	x2, xzr
10284b364:	b	0x10284b378
10284b368:	bl	0x10284c1d0
10284b36c:	ldr	x3, [sp, #0x78]
10284b370:	mov	x2, x0
10284b374:	ldr	x0, [sp, #0xc8]
10284b378:	ldr	x4, [sp, #0xe8]
10284b37c:	cmp	x4, x1
10284b380:	b.eq	0x10284b38c
10284b384:	orr	x1, xzr, #0x1
10284b388:	b	0x10284b3ac
10284b38c:	mov	x0, x2
10284b390:	mov	x2, x1
10284b394:	ldr	x1, [sp, #0xe0]
10284b398:	bl	0x10000c320
10284b39c:	eor	x3, x0, #0x1
10284b3a0:	ldr	x0, [sp, #0xc8]
10284b3a4:	mov	x1, x3
10284b3a8:	ldr	x3, [sp, #0x78]
10284b3ac:	adrp	x27, 39523 ; 0x10c2ae000
10284b3b0:	ldrb	w5, [x27, #0x78e]
10284b3b4:	tbz	w5, #0x0, 0x10284b3c8
10284b3b8:	mov	x5, #-0x1
10284b3c0:	add	x6, x6, x5
10284b3c4:	b	0x10284b3dc
10284b3c8:	mov	x5, #-0x1
10284b3cc:	ldaxr	w6, [x3]
10284b3d0:	add	x6, x6, x5
10284b3d4:	stlxr	w27, w6, [x3]
10284b3d8:	cbnz	x27, 0x10284b3cc
10284b3dc:	tbz	w6, #0x1f, 0x10284b3f4
10284b3e0:	strb	w1, [sp, #0x46]
10284b3e4:	add	x0, x0, #0xd8
10284b3e8:	mov	x1, x6
10284b3ec:	bl	0x10009c200
10284b3f0:	ldrb	w1, [sp, #0x46]
10284b3f4:	tbz	w1, #0x0, 0x10284b2a0
10284b3f8:	nop
10284b3fc:	orr	x0, xzr, #0x1
10284b400:	adrp	x1, 3164 ; 0x1034a7000
10284b404:	add	x1, x1, #0xf1c
10284b408:	orr	x2, xzr, #0x20
10284b40c:	bl	0x1009658e0
10284b410:	stp	x0, x1, [sp, #0x50]
10284b414:	nop
10284b418:	orr	x0, xzr, #0x40
10284b41c:	adrp	x1, 25231 ; 0x108ada000
10284b420:	add	x1, x1, #0xac0
10284b424:	orr	x2, xzr, #0x1
10284b428:	bl	0x100022b20
10284b42c:	mov	x3, #0xa
10284b430:	str	w3, [x0]
10284b434:	ldr	x3, [sp, #0x50]
10284b438:	str	x3, [x0, #0x8]
10284b43c:	adrp	x27, 39527 ; 0x10c2b2000
10284b440:	ldr	w3, [x27, #0x360]
10284b444:	cbnz	w3, 0x10284b450
10284b448:	ldr	x1, [sp, #0x58]
10284b44c:	b	0x10284b45c
10284b450:	bl	0x100091dd0
10284b454:	ldr	x1, [sp, #0x58]
10284b458:	str	x1, [x25]
10284b45c:	str	x1, [x0, #0x10]
10284b460:	adrp	x1, 26348 ; 0x108f37000
10284b464:	add	x1, x1, #0x88
10284b468:	stp	x1, x0, [sp, #0x60]
10284b46c:	strb	wzr, [sp, #0x47]
10284b470:	ldr	x26, [sp, #0xb0]
10284b474:	ldr	x0, [x26]
10284b478:	blr	x0
10284b47c:	ldp	x0, x1, [sp, #0x60]
10284b480:	ldur	x29, [sp, #-0x8]
10284b484:	ldr	x30, [sp], #0xc0
10284b488:	ret
10284b48c:	ldr	x1, [sp, #0xd0]
10284b490:	ldr	x1, [x1, #0x28]
10284b494:	ldr	x0, [sp, #0xd8]
10284b498:	blr	x1
10284b49c:	stp	x0, x1, [sp, #0x60]
10284b4a0:	strb	wzr, [sp, #0x47]
10284b4a4:	ldr	x26, [sp, #0xb0]
10284b4a8:	ldr	x1, [x26]
10284b4ac:	blr	x1
10284b4b0:	ldp	x0, x1, [sp, #0x60]
10284b4b4:	ldur	x29, [sp, #-0x8]
10284b4b8:	ldr	x30, [sp], #0xc0
10284b4bc:	ret
10284b4c0:	bl	0x10004cdc0
10284b4c4:	ldp	x0, x1, [sp, #0x60]
10284b4c8:	ldur	x29, [sp, #-0x8]
10284b4cc:	ldr	x30, [sp], #0xc0
10284b4d0:	ret
10284b4d4:	stp	x0, x1, [sp, #0x8]
10284b4d8:	stp	x2, x3, [sp, #0x18]
10284b4dc:	str	x4, [sp, #0x28]
10284b4e0:	mov	x3, x30
10284b4e4:	bl	0x10008fe50
10284b4e8:	ldp	x0, x1, [sp, #0x8]
10284b4ec:	ldp	x2, x3, [sp, #0x18]
10284b4f0:	ldr	x4, [sp, #0x28]
10284b4f4:	b	0x10284b240
10284b4f8:	udf	#0x0
10284b4fc:	udf	#0x0

# ====== 0x10284b500  google3/third_party/jetski/enterprise/enterprise.(*grpcBackend).GetTaskStatus ======
10284b500:	ldr	x16, [x28, #0x10]
10284b504:	cmp	sp, x16
10284b508:	b.ls	0x10284b680
10284b50c:	str	x30, [sp, #-0x50]!
10284b510:	stur	x29, [sp, #-0x8]
10284b514:	sub	x29, sp, #0x8
10284b518:	str	x0, [sp, #0x58]
10284b51c:	stp	x2, x3, [sp, #0x68]
10284b520:	str	x1, [sp, #0x60]
10284b524:	str	x4, [sp, #0x78]
10284b528:	mov	x0, #0x28
10284b52c:	adrp	x1, 25080 ; 0x108a43000
10284b530:	add	x1, x1, #0x98
10284b534:	orr	x2, xzr, #0x1
10284b538:	bl	0x100022750
10284b53c:	ldr	x3, [sp, #0x78]
10284b540:	str	x3, [x0, #0x10]
10284b544:	adrp	x27, 39527 ; 0x10c2b2000
10284b548:	ldr	w3, [x27, #0x360]
10284b54c:	cbnz	w3, 0x10284b558
10284b550:	ldr	x7, [sp, #0x70]
10284b554:	b	0x10284b564
10284b558:	bl	0x100091dd0
10284b55c:	ldr	x7, [sp, #0x70]
10284b560:	str	x7, [x25]
10284b564:	str	x7, [x0, #0x8]
10284b568:	ldr	x7, [sp, #0x58]
10284b56c:	ldp	x7, x8, [x7]
10284b570:	ldr	x7, [x7, #0x48]
10284b574:	ldp	x1, x2, [sp, #0x60]
10284b578:	mov	x3, x0
10284b57c:	mov	x4, xzr
10284b580:	mov	x5, xzr
10284b584:	mov	x6, xzr
10284b588:	mov	x0, x8
10284b58c:	blr	x7
10284b590:	cbnz	x1, 0x10284b670
10284b594:	cbz	x0, 0x10284b5a0
10284b598:	ldrsw	x3, [x0, #0x80]
10284b59c:	b	0x10284b5a4
10284b5a0:	mov	x3, xzr
10284b5a4:	cmp	w3, #0x3
10284b5a8:	b.gt	0x10284b5f8
10284b5ac:	cmp	w3, #0x1
10284b5b0:	b.eq	0x10284b5e0
10284b5b4:	cmp	w3, #0x2
10284b5b8:	b.eq	0x10284b5c8
10284b5bc:	cmp	w3, #0x3
10284b5c0:	b.eq	0x10284b610
10284b5c4:	b	0x10284b628
10284b5c8:	orr	x0, xzr, #0x2
10284b5cc:	mov	x1, xzr
10284b5d0:	mov	x2, xzr
10284b5d4:	ldur	x29, [sp, #-0x8]
10284b5d8:	ldr	x30, [sp], #0x50
10284b5dc:	ret
10284b5e0:	orr	x0, xzr, #0x1
10284b5e4:	mov	x1, xzr
10284b5e8:	mov	x2, xzr
10284b5ec:	ldur	x29, [sp, #-0x8]
10284b5f0:	ldr	x30, [sp], #0x50
10284b5f4:	ret
10284b5f8:	cmp	w3, #0x5
10284b5fc:	b.le	0x10284b658
10284b600:	cmp	w3, #0x6
10284b604:	b.eq	0x10284b640
10284b608:	cmp	w3, #0x7
10284b60c:	b.ne	0x10284b628
10284b610:	orr	x0, xzr, #0x4
10284b614:	mov	x1, xzr
10284b618:	mov	x2, xzr
10284b61c:	ldur	x29, [sp, #-0x8]
10284b620:	ldr	x30, [sp], #0x50
10284b624:	ret
10284b628:	mov	x0, xzr
10284b62c:	mov	x1, xzr
10284b630:	mov	x2, xzr
10284b634:	ldur	x29, [sp, #-0x8]
10284b638:	ldr	x30, [sp], #0x50
10284b63c:	ret
10284b640:	orr	x0, xzr, #0x3
10284b644:	mov	x1, xzr
10284b648:	mov	x2, xzr
10284b64c:	ldur	x29, [sp, #-0x8]
10284b650:	ldr	x30, [sp], #0x50
10284b654:	ret
10284b658:	orr	x0, xzr, #0x1
10284b65c:	mov	x1, xzr
10284b660:	mov	x2, xzr
10284b664:	ldur	x29, [sp, #-0x8]
10284b668:	ldr	x30, [sp], #0x50
10284b66c:	ret
10284b670:	mov	x0, xzr
10284b674:	ldur	x29, [sp, #-0x8]
10284b678:	ldr	x30, [sp], #0x50
10284b67c:	ret
10284b680:	stp	x0, x1, [sp, #0x8]
10284b684:	stp	x2, x3, [sp, #0x18]
10284b688:	str	x4, [sp, #0x28]
10284b68c:	mov	x3, x30
10284b690:	bl	0x10008fe50
10284b694:	ldp	x0, x1, [sp, #0x8]
10284b698:	ldp	x2, x3, [sp, #0x18]
10284b69c:	ldr	x4, [sp, #0x28]
10284b6a0:	b	0x10284b500
10284b6a4:	udf	#0x0
10284b6a8:	udf	#0x0
10284b6ac:	udf	#0x0

# ====== 0x10284b6b0  google3/third_party/jetski/enterprise/enterprise.(*grpcBackend).HasTask ======
10284b6b0:	ldr	x16, [x28, #0x10]
10284b6b4:	cmp	sp, x16
10284b6b8:	b.ls	0x10284b750
10284b6bc:	str	x30, [sp, #-0x50]!
10284b6c0:	stur	x29, [sp, #-0x8]
10284b6c4:	sub	x29, sp, #0x8
10284b6c8:	stp	x1, x2, [sp, #0x60]
10284b6cc:	str	x3, [sp, #0x70]
10284b6d0:	bl	0x10284b500
10284b6d4:	cbz	x1, 0x10284b738
10284b6d8:	stp	x1, x2, [sp, #0x38]
10284b6dc:	mov	x0, x1
10284b6e0:	mov	x1, x2
10284b6e4:	bl	0x1006645a0
10284b6e8:	tbz	w1, #0x0, 0x10284b724
10284b6ec:	cbz	x0, 0x10284b700
10284b6f0:	ldr	x3, [x0]
10284b6f4:	cbz	x3, 0x10284b700
10284b6f8:	ldrsw	x3, [x3, #0x8]
10284b6fc:	b	0x10284b704
10284b700:	mov	x3, xzr
10284b704:	cmp	w3, #0x5
10284b708:	b.ne	0x10284b724
10284b70c:	mov	x0, xzr
10284b710:	mov	x1, xzr
10284b714:	mov	x2, xzr
10284b718:	ldur	x29, [sp, #-0x8]
10284b71c:	ldr	x30, [sp], #0x50
10284b720:	ret
10284b724:	mov	x0, xzr
10284b728:	ldp	x1, x2, [sp, #0x38]
10284b72c:	ldur	x29, [sp, #-0x8]
10284b730:	ldr	x30, [sp], #0x50
10284b734:	ret
10284b738:	orr	x0, xzr, #0x1
10284b73c:	mov	x1, xzr
10284b740:	mov	x2, xzr
10284b744:	ldur	x29, [sp, #-0x8]
10284b748:	ldr	x30, [sp], #0x50
10284b74c:	ret
10284b750:	stp	x0, x1, [sp, #0x8]
10284b754:	stp	x2, x3, [sp, #0x18]
10284b758:	str	x4, [sp, #0x28]
10284b75c:	mov	x3, x30
10284b760:	bl	0x10008fe50
10284b764:	ldp	x0, x1, [sp, #0x8]
10284b768:	ldp	x2, x3, [sp, #0x18]
10284b76c:	ldr	x4, [sp, #0x28]
10284b770:	b	0x10284b6b0
10284b774:	udf	#0x0
10284b778:	udf	#0x0
10284b77c:	udf	#0x0

# ====== 0x10284b780  google3/third_party/jetski/enterprise/enterprise.(*grpcBackend).ListTasks ======
10284b780:	ldr	x16, [x28, #0x10]
10284b784:	cmp	sp, x16
10284b788:	b.ls	0x10284b898
10284b78c:	str	x30, [sp, #-0x50]!
10284b790:	stur	x29, [sp, #-0x8]
10284b794:	sub	x29, sp, #0x8
10284b798:	str	x0, [sp, #0x58]
10284b79c:	str	w5, [sp, #0x80]
10284b7a0:	stp	x6, x7, [sp, #0x88]
10284b7a4:	stp	x3, x4, [sp, #0x70]
10284b7a8:	stp	x1, x2, [sp, #0x60]
10284b7ac:	adrp	x0, 25813 ; 0x108d20000
10284b7b0:	add	x0, x0, #0xa88
10284b7b4:	bl	0x100021410
10284b7b8:	ldr	x1, [sp, #0x78]
10284b7bc:	str	x1, [x0, #0x10]
10284b7c0:	adrp	x27, 39527 ; 0x10c2b2000
10284b7c4:	ldr	w1, [x27, #0x360]
10284b7c8:	cbnz	w1, 0x10284b7d8
10284b7cc:	ldr	x7, [sp, #0x70]
10284b7d0:	ldr	x8, [sp, #0x88]
10284b7d4:	b	0x10284b7e8
10284b7d8:	bl	0x100091de0
10284b7dc:	ldr	x7, [sp, #0x70]
10284b7e0:	ldr	x8, [sp, #0x88]
10284b7e4:	stp	x7, x8, [x25]
10284b7e8:	str	x7, [x0, #0x8]
10284b7ec:	ldrsw	x7, [sp, #0x80]
10284b7f0:	str	w7, [x0, #0x18]
10284b7f4:	ldr	x7, [sp, #0x90]
10284b7f8:	stp	x8, x7, [x0, #0x20]
10284b7fc:	ldr	x7, [sp, #0x58]
10284b800:	ldp	x7, x8, [x7]
10284b804:	ldr	x7, [x7, #0x60]
10284b808:	ldp	x1, x2, [sp, #0x60]
10284b80c:	mov	x3, x0
10284b810:	mov	x4, xzr
10284b814:	mov	x5, xzr
10284b818:	mov	x6, xzr
10284b81c:	mov	x0, x8
10284b820:	blr	x7
10284b824:	cbnz	x1, 0x10284b870
10284b828:	cbz	x0, 0x10284b838
10284b82c:	ldp	x7, x1, [x0, #0x8]
10284b830:	ldr	x2, [x0, #0x18]
10284b834:	b	0x10284b844
10284b838:	mov	x1, xzr
10284b83c:	mov	x2, xzr
10284b840:	mov	x7, xzr
10284b844:	cbz	x0, 0x10284b850
10284b848:	ldp	x3, x4, [x0, #0x20]
10284b84c:	b	0x10284b858
10284b850:	mov	x4, xzr
10284b854:	mov	x3, xzr
10284b858:	mov	x0, x7
10284b85c:	mov	x5, xzr
10284b860:	mov	x6, xzr
10284b864:	ldur	x29, [sp, #-0x8]
10284b868:	ldr	x30, [sp], #0x50
10284b86c:	ret
10284b870:	mov	x0, xzr
10284b874:	mov	x3, xzr
10284b878:	mov	x4, xzr
10284b87c:	mov	x5, x1
10284b880:	mov	x6, x2
10284b884:	mov	x1, xzr
10284b888:	mov	x2, xzr
10284b88c:	ldur	x29, [sp, #-0x8]
10284b890:	ldr	x30, [sp], #0x50
10284b894:	ret
10284b898:	stp	x0, x1, [sp, #0x8]
10284b89c:	stp	x2, x3, [sp, #0x18]
10284b8a0:	str	x4, [sp, #0x28]
10284b8a4:	str	w5, [sp, #0x30]
10284b8a8:	stp	x6, x7, [sp, #0x38]
10284b8ac:	mov	x3, x30
10284b8b0:	bl	0x10008fe50
10284b8b4:	ldp	x0, x1, [sp, #0x8]
10284b8b8:	ldp	x2, x3, [sp, #0x18]
10284b8bc:	ldr	x4, [sp, #0x28]
10284b8c0:	ldrsw	x5, [sp, #0x30]
10284b8c4:	ldp	x6, x7, [sp, #0x38]
10284b8c8:	b	0x10284b780
10284b8cc:	udf	#0x0

# ====== 0x10284b8d0  google3/third_party/jetski/enterprise/enterprise.(*grpcBackend).SuspendTask ======
10284b8d0:	ldr	x16, [x28, #0x10]
10284b8d4:	cmp	sp, x16
10284b8d8:	b.ls	0x10284b970
10284b8dc:	str	x30, [sp, #-0x50]!
10284b8e0:	stur	x29, [sp, #-0x8]
10284b8e4:	sub	x29, sp, #0x8
10284b8e8:	stp	x3, x4, [sp, #0x70]
10284b8ec:	str	x0, [sp, #0x58]
10284b8f0:	stp	x1, x2, [sp, #0x60]
10284b8f4:	orr	x0, xzr, #0x38
10284b8f8:	adrp	x1, 25533 ; 0x108c08000
10284b8fc:	add	x1, x1, #0xa80
10284b900:	orr	x2, xzr, #0x1
10284b904:	bl	0x100022b20
10284b908:	ldr	x3, [sp, #0x78]
10284b90c:	str	x3, [x0, #0x10]
10284b910:	adrp	x27, 39527 ; 0x10c2b2000
10284b914:	ldr	w3, [x27, #0x360]
10284b918:	cbnz	w3, 0x10284b924
10284b91c:	ldr	x7, [sp, #0x70]
10284b920:	b	0x10284b930
10284b924:	bl	0x100091dd0
10284b928:	ldr	x7, [sp, #0x70]
10284b92c:	str	x7, [x25]
10284b930:	str	x7, [x0, #0x8]
10284b934:	ldr	x7, [sp, #0x58]
10284b938:	ldp	x7, x8, [x7]
10284b93c:	ldr	x7, [x7, #0x78]
10284b940:	ldp	x1, x2, [sp, #0x60]
10284b944:	mov	x3, x0
10284b948:	mov	x4, xzr
10284b94c:	mov	x5, xzr
10284b950:	mov	x6, xzr
10284b954:	mov	x0, x8
10284b958:	blr	x7
10284b95c:	mov	x0, x1
10284b960:	mov	x1, x2
10284b964:	ldur	x29, [sp, #-0x8]
10284b968:	ldr	x30, [sp], #0x50
10284b96c:	ret
10284b970:	stp	x0, x1, [sp, #0x8]
10284b974:	stp	x2, x3, [sp, #0x18]
10284b978:	str	x4, [sp, #0x28]
10284b97c:	mov	x3, x30
10284b980:	bl	0x10008fe50
10284b984:	ldp	x0, x1, [sp, #0x8]
10284b988:	ldp	x2, x3, [sp, #0x18]
10284b98c:	ldr	x4, [sp, #0x28]
10284b990:	b	0x10284b8d0
10284b994:	udf	#0x0
10284b998:	udf	#0x0
10284b99c:	udf	#0x0

# ====== 0x10284b9a0  google3/third_party/jetski/enterprise/enterprise.(*grpcBackend).DeleteTask ======
10284b9a0:	ldr	x16, [x28, #0x10]
10284b9a4:	cmp	sp, x16
10284b9a8:	b.ls	0x10284ba40
10284b9ac:	str	x30, [sp, #-0x50]!
10284b9b0:	stur	x29, [sp, #-0x8]
10284b9b4:	sub	x29, sp, #0x8
10284b9b8:	stp	x3, x4, [sp, #0x70]
10284b9bc:	str	x0, [sp, #0x58]
10284b9c0:	stp	x1, x2, [sp, #0x60]
10284b9c4:	orr	x0, xzr, #0x30
10284b9c8:	adrp	x1, 25294 ; 0x108b19000
10284b9cc:	add	x1, x1, #0xe8
10284b9d0:	orr	x2, xzr, #0x1
10284b9d4:	bl	0x100022750
10284b9d8:	ldr	x3, [sp, #0x78]
10284b9dc:	str	x3, [x0, #0x10]
10284b9e0:	adrp	x27, 39527 ; 0x10c2b2000
10284b9e4:	ldr	w3, [x27, #0x360]
10284b9e8:	cbnz	w3, 0x10284b9f4
10284b9ec:	ldr	x7, [sp, #0x70]
10284b9f0:	b	0x10284ba00
10284b9f4:	bl	0x100091dd0
10284b9f8:	ldr	x7, [sp, #0x70]
10284b9fc:	str	x7, [x25]
10284ba00:	str	x7, [x0, #0x8]
10284ba04:	ldr	x7, [sp, #0x58]
10284ba08:	ldp	x7, x8, [x7]
10284ba0c:	ldr	x7, [x7, #0x30]
10284ba10:	ldp	x1, x2, [sp, #0x60]
10284ba14:	mov	x3, x0
10284ba18:	mov	x4, xzr
10284ba1c:	mov	x5, xzr
10284ba20:	mov	x6, xzr
10284ba24:	mov	x0, x8
10284ba28:	blr	x7
10284ba2c:	mov	x0, x1
10284ba30:	mov	x1, x2
10284ba34:	ldur	x29, [sp, #-0x8]
10284ba38:	ldr	x30, [sp], #0x50
10284ba3c:	ret
10284ba40:	stp	x0, x1, [sp, #0x8]
10284ba44:	stp	x2, x3, [sp, #0x18]
10284ba48:	str	x4, [sp, #0x28]
10284ba4c:	mov	x3, x30
10284ba50:	bl	0x10008fe50
10284ba54:	ldp	x0, x1, [sp, #0x8]
10284ba58:	ldp	x2, x3, [sp, #0x18]
10284ba5c:	ldr	x4, [sp, #0x28]
10284ba60:	b	0x10284b9a0
10284ba64:	udf	#0x0
10284ba68:	udf	#0x0
10284ba6c:	udf	#0x0

# ====== 0x10284ba70  google3/third_party/jetski/enterprise/enterprise.(*grpcBackend).OpenTaskStream ======
10284ba70:	ldr	x16, [x28, #0x10]
10284ba74:	cmp	sp, x16
10284ba78:	b.ls	0x10284bb1c
10284ba7c:	str	x30, [sp, #-0x60]!
10284ba80:	stur	x29, [sp, #-0x8]
10284ba84:	sub	x29, sp, #0x8
10284ba88:	stp	x1, x2, [sp, #0x70]
10284ba8c:	ldp	x6, x0, [x0]
10284ba90:	ldr	x6, [x6, #0x28]
10284ba94:	mov	x3, xzr
10284ba98:	mov	x4, xzr
10284ba9c:	mov	x5, xzr
10284baa0:	blr	x6
10284baa4:	cbz	x0, 0x10284bac4
10284baa8:	ldr	x4, [x0, #0x8]
10284baac:	adrp	x5, 39221 ; 0x10c180000
10284bab0:	add	x5, x5, #0xcf0
10284bab4:	ldar	x6, [x5]
10284bab8:	ldr	x7, [x6]
10284babc:	ldr	w8, [x0, #0x10]
10284bac0:	b	0x10284bad0
10284bac4:	ldur	x29, [sp, #-0x8]
10284bac8:	ldr	x30, [sp], #0x60
10284bacc:	ret
10284bad0:	and	x9, x8, x7
10284bad4:	lsl	x9, x9, #4
10284bad8:	add	x9, x9, #0x8
10284badc:	ldr	x10, [x6, x9]
10284bae0:	add	x9, x6, x9
10284bae4:	cmp	x10, x4
10284bae8:	b.eq	0x10284bb14
10284baec:	add	x8, x8, #0x1
10284baf0:	cbnz	x10, 0x10284bad0
10284baf4:	str	x3, [sp, #0x50]
10284baf8:	stp	x2, x1, [sp, #0x40]
10284bafc:	mov	x0, x5
10284bb00:	mov	x1, x4
10284bb04:	bl	0x10001dc30
10284bb08:	ldp	x2, x1, [sp, #0x40]
10284bb0c:	ldr	x3, [sp, #0x50]
10284bb10:	b	0x10284bac4
10284bb14:	ldr	x0, [x9, #0x8]
10284bb18:	b	0x10284bac4
10284bb1c:	stp	x0, x1, [sp, #0x8]
10284bb20:	str	x2, [sp, #0x18]
10284bb24:	mov	x3, x30
10284bb28:	bl	0x10008fe50
10284bb2c:	ldp	x0, x1, [sp, #0x8]
10284bb30:	ldr	x2, [sp, #0x18]
10284bb34:	b	0x10284ba70
10284bb38:	udf	#0x0
10284bb3c:	udf	#0x0

# ====== 0x10284bb40  google3/third_party/jetski/enterprise/enterprise.(*grpcBackend).Close ======
10284bb40:	ldr	x16, [x28, #0x10]
10284bb44:	cmp	sp, x16
10284bb48:	b.ls	0x10284bb88
10284bb4c:	str	x30, [sp, #-0x20]!
10284bb50:	stur	x29, [sp, #-0x8]
10284bb54:	sub	x29, sp, #0x8
10284bb58:	ldp	x2, x0, [x0, #0x10]
10284bb5c:	cbz	x2, 0x10284bb74
10284bb60:	ldr	x1, [x2, #0x18]
10284bb64:	blr	x1
10284bb68:	ldur	x29, [sp, #-0x8]
10284bb6c:	ldr	x30, [sp], #0x20
10284bb70:	ret
10284bb74:	mov	x0, xzr
10284bb78:	mov	x1, xzr
10284bb7c:	ldur	x29, [sp, #-0x8]
10284bb80:	ldr	x30, [sp], #0x20
10284bb84:	ret
10284bb88:	str	x0, [sp, #0x8]
10284bb8c:	mov	x3, x30
10284bb90:	bl	0x10008fe50
10284bb94:	ldr	x0, [sp, #0x8]
10284bb98:	b	0x10284bb40
10284bb9c:	udf	#0x0

# ====== 0x10284bba0  google3/third_party/jetski/enterprise/enterprise.(*grpcAgentBackend).ListAgents ======
10284bba0:	ldr	x16, [x28, #0x10]
10284bba4:	cmp	sp, x16
10284bba8:	b.ls	0x10284bbe0
10284bbac:	str	x30, [sp, #-0x50]!
10284bbb0:	stur	x29, [sp, #-0x8]
10284bbb4:	sub	x29, sp, #0x8
10284bbb8:	stp	x1, x2, [sp, #0x60]
10284bbbc:	ldp	x7, x0, [x0]
10284bbc0:	ldr	x7, [x7, #0x30]
10284bbc4:	mov	x4, xzr
10284bbc8:	mov	x5, xzr
10284bbcc:	mov	x6, xzr
10284bbd0:	blr	x7
10284bbd4:	ldur	x29, [sp, #-0x8]
10284bbd8:	ldr	x30, [sp], #0x50
10284bbdc:	ret
10284bbe0:	stp	x0, x1, [sp, #0x8]
10284bbe4:	stp	x2, x3, [sp, #0x18]
10284bbe8:	mov	x3, x30
10284bbec:	bl	0x10008fe50
10284bbf0:	ldp	x0, x1, [sp, #0x8]
10284bbf4:	ldp	x2, x3, [sp, #0x18]
10284bbf8:	b	0x10284bba0
10284bbfc:	udf	#0x0

# ====== 0x10284bc00  google3/third_party/jetski/enterprise/enterprise.(*grpcAgentBackend).GetAgent ======
10284bc00:	ldr	x16, [x28, #0x10]
10284bc04:	cmp	sp, x16
10284bc08:	b.ls	0x10284bc98
10284bc0c:	str	x30, [sp, #-0x50]!
10284bc10:	stur	x29, [sp, #-0x8]
10284bc14:	sub	x29, sp, #0x8
10284bc18:	stp	x3, x4, [sp, #0x70]
10284bc1c:	str	x2, [sp, #0x68]
10284bc20:	stp	x0, x1, [sp, #0x58]
10284bc24:	mov	x0, #0x28
10284bc28:	adrp	x1, 25079 ; 0x108a42000
10284bc2c:	add	x1, x1, #0x18
10284bc30:	orr	x2, xzr, #0x1
10284bc34:	bl	0x100022750
10284bc38:	ldr	x3, [sp, #0x78]
10284bc3c:	str	x3, [x0, #0x10]
10284bc40:	adrp	x27, 39527 ; 0x10c2b2000
10284bc44:	ldr	w3, [x27, #0x360]
10284bc48:	cbnz	w3, 0x10284bc54
10284bc4c:	ldr	x7, [sp, #0x70]
10284bc50:	b	0x10284bc60
10284bc54:	bl	0x100091dd0
10284bc58:	ldr	x7, [sp, #0x70]
10284bc5c:	str	x7, [x25]
10284bc60:	str	x7, [x0, #0x8]
10284bc64:	ldr	x7, [sp, #0x58]
10284bc68:	ldp	x7, x8, [x7]
10284bc6c:	ldr	x7, [x7, #0x28]
10284bc70:	ldp	x1, x2, [sp, #0x60]
10284bc74:	mov	x3, x0
10284bc78:	mov	x4, xzr
10284bc7c:	mov	x5, xzr
10284bc80:	mov	x6, xzr
10284bc84:	mov	x0, x8
10284bc88:	blr	x7
10284bc8c:	ldur	x29, [sp, #-0x8]
10284bc90:	ldr	x30, [sp], #0x50
10284bc94:	ret
10284bc98:	stp	x0, x1, [sp, #0x8]
10284bc9c:	stp	x2, x3, [sp, #0x18]
10284bca0:	str	x4, [sp, #0x28]
10284bca4:	mov	x3, x30
10284bca8:	bl	0x10008fe50
10284bcac:	ldp	x0, x1, [sp, #0x8]
10284bcb0:	ldp	x2, x3, [sp, #0x18]
10284bcb4:	ldr	x4, [sp, #0x28]
10284bcb8:	b	0x10284bc00
10284bcbc:	udf	#0x0

# ====== 0x10284bcc0  google3/third_party/jetski/enterprise/enterprise.(*grpcAgentBackend).CreateAgent ======
10284bcc0:	ldr	x16, [x28, #0x10]
10284bcc4:	cmp	sp, x16
10284bcc8:	b.ls	0x10284bdbc
10284bccc:	str	x30, [sp, #-0x40]!
10284bcd0:	stur	x29, [sp, #-0x8]
10284bcd4:	sub	x29, sp, #0x8
10284bcd8:	nop
10284bcdc:	orr	x0, xzr, #0x8
10284bce0:	adrp	x1, 24081 ; 0x10865c000
10284bce4:	add	x1, x1, #0xaf8
10284bce8:	orr	x2, xzr, #0x1
10284bcec:	bl	0x100021ac0
10284bcf0:	str	x0, [sp, #0x30]
10284bcf4:	mov	x0, #0x48
10284bcf8:	adrp	x1, 25519 ; 0x108bfa000
10284bcfc:	add	x1, x1, #0x980
10284bd00:	orr	x2, xzr, #0x1
10284bd04:	bl	0x100022e60
10284bd08:	orr	x3, xzr, #0xc
10284bd0c:	str	w3, [x0, #0x8]
10284bd10:	adrp	x3, 3365 ; 0x103570000
10284bd14:	add	x3, x3, #0x901
10284bd18:	mov	x4, #0x55
10284bd1c:	stp	x3, x4, [x0, #0x10]
10284bd20:	adrp	x27, 39527 ; 0x10c2b2000
10284bd24:	ldr	w3, [x27, #0x360]
10284bd28:	cbnz	w3, 0x10284bd34
10284bd2c:	ldr	x3, [sp, #0x30]
10284bd30:	b	0x10284bd44
10284bd34:	ldr	x3, [sp, #0x30]
10284bd38:	ldr	x4, [x3]
10284bd3c:	bl	0x100091de0
10284bd40:	stp	x0, x4, [x25]
10284bd44:	str	x0, [x3]
10284bd48:	cbz	x3, 0x10284bd58
10284bd4c:	cbz	x0, 0x10284bd58
10284bd50:	orr	x0, xzr, #0xc
10284bd54:	b	0x10284bd5c
10284bd58:	mov	x0, xzr
10284bd5c:	cbnz	w0, 0x10284bd6c
10284bd60:	mov	x0, xzr
10284bd64:	mov	x1, xzr
10284bd68:	b	0x10284bdb0
10284bd6c:	orr	x0, xzr, #0x8
10284bd70:	adrp	x1, 24081 ; 0x10865c000
10284bd74:	add	x1, x1, #0xa80
10284bd78:	orr	x2, xzr, #0x1
10284bd7c:	bl	0x100021ac0
10284bd80:	adrp	x27, 39527 ; 0x10c2b2000
10284bd84:	ldr	w3, [x27, #0x360]
10284bd88:	cbnz	w3, 0x10284bd94
10284bd8c:	ldr	x2, [sp, #0x30]
10284bd90:	b	0x10284bda0
10284bd94:	bl	0x100091dd0
10284bd98:	ldr	x2, [sp, #0x30]
10284bd9c:	str	x2, [x25]
10284bda0:	str	x2, [x0]
10284bda4:	mov	x1, x0
10284bda8:	adrp	x0, 26350 ; 0x108f39000
10284bdac:	add	x0, x0, #0xe48
10284bdb0:	ldur	x29, [sp, #-0x8]
10284bdb4:	ldr	x30, [sp], #0x40
10284bdb8:	ret
10284bdbc:	mov	x3, x30
10284bdc0:	bl	0x10008fe50
10284bdc4:	b	0x10284bcc0
10284bdc8:	udf	#0x0
10284bdcc:	udf	#0x0

# ====== 0x10284bdd0  google3/third_party/jetski/enterprise/enterprise.(*grpcAgentBackend).Close ======
10284bdd0:	ldr	x16, [x28, #0x10]
10284bdd4:	cmp	sp, x16
10284bdd8:	b.ls	0x10284be18
10284bddc:	str	x30, [sp, #-0x20]!
10284bde0:	stur	x29, [sp, #-0x8]
10284bde4:	sub	x29, sp, #0x8
10284bde8:	ldp	x2, x0, [x0, #0x10]
10284bdec:	cbz	x2, 0x10284be04
10284bdf0:	ldr	x1, [x2, #0x18]
10284bdf4:	blr	x1
10284bdf8:	ldur	x29, [sp, #-0x8]
10284bdfc:	ldr	x30, [sp], #0x20
10284be00:	ret
10284be04:	mov	x0, xzr
10284be08:	mov	x1, xzr
10284be0c:	ldur	x29, [sp, #-0x8]
10284be10:	ldr	x30, [sp], #0x20
10284be14:	ret
10284be18:	str	x0, [sp, #0x8]
10284be1c:	mov	x3, x30
10284be20:	bl	0x10008fe50
10284be24:	ldr	x0, [sp, #0x8]
10284be28:	b	0x10284bdd0
10284be2c:	udf	#0x0

# ====== 0x10284be30  google3/third_party/jetski/enterprise/enterprise.(*Config).ResolvedTransport ======
10284be30:	ldp	x2, x3, [x0, #0x30]
10284be34:	cmp	x3, #0x4
10284be38:	b.ne	0x10284be60
10284be3c:	ldr	w4, [x2]
10284be40:	mov	x5, #0x7267
10284be44:	movk	x5, #0x6370, lsl #16
10284be48:	cmp	w4, w5
10284be4c:	b.ne	0x10284be60
10284be50:	adrp	x0, 2694 ; 0x1032d1000
10284be54:	add	x0, x0, #0xffb
10284be58:	orr	x1, xzr, #0x4
10284be5c:	ret
10284be60:	cmp	x3, #0x6
10284be64:	b.ne	0x10284be9c
10284be68:	ldr	w3, [x2]
10284be6c:	mov	x4, #0x7473
10284be70:	movk	x4, #0x6275, lsl #16
10284be74:	cmp	w3, w4
10284be78:	b.ne	0x10284be9c
10284be7c:	ldrh	w2, [x2, #0x4]
10284be80:	mov	x3, #0x7962
10284be84:	cmp	w2, w3
10284be88:	b.ne	0x10284be9c
10284be8c:	adrp	x0, 2718 ; 0x1032e9000
10284be90:	add	x0, x0, #0x252
10284be94:	orr	x1, xzr, #0x6
10284be98:	ret
10284be9c:	ldp	x2, x3, [x0, #0x50]
10284bea0:	nop
10284bea4:	cmp	x3, #0x6
10284bea8:	b.lt	0x10284beec
10284beac:	ldrsw	x3, [x2]
10284beb0:	ldrsh	x2, [x2, #0x4]
10284beb4:	ubfx	x2, x2, #0, #16
10284beb8:	mov	x4, #0x3a65
10284bebc:	cmp	w2, w4
10284bec0:	cset	x2, eq
10284bec4:	mov	x4, #0x6c62
10284bec8:	movk	x4, #0x6461, lsl #16
10284becc:	cmp	w3, w4
10284bed0:	cset	x3, eq
10284bed4:	and	x2, x3, x2
10284bed8:	tbz	w2, #0x0, 0x10284beec
10284bedc:	adrp	x0, 2718 ; 0x1032e9000
10284bee0:	add	x0, x0, #0x252
10284bee4:	orr	x1, xzr, #0x6
10284bee8:	ret
10284beec:	ldp	x2, x3, [x0, #0x68]
10284bef0:	cbnz	x2, 0x10284bef8
10284bef4:	cbz	x3, 0x10284bf08
10284bef8:	adrp	x0, 2694 ; 0x1032d1000
10284befc:	add	x0, x0, #0xffb
10284bf00:	orr	x1, xzr, #0x4
10284bf04:	ret
10284bf08:	adrp	x0, 2694 ; 0x1032d1000
10284bf0c:	add	x0, x0, #0xffb
10284bf10:	orr	x1, xzr, #0x4
10284bf14:	ret
10284bf18:	udf	#0x0
10284bf1c:	udf	#0x0

# ====== 0x10284bf20  google3/third_party/jetski/enterprise/enterprise.Config.WithDefaults ======
10284bf20:	add	x0, sp, #0xa0
10284bf24:	stp	xzr, xzr, [x0]
10284bf28:	stp	xzr, xzr, [x0, #0x10]
10284bf2c:	stp	xzr, xzr, [x0, #0x20]
10284bf30:	stp	xzr, xzr, [x0, #0x30]
10284bf34:	stp	xzr, xzr, [x0, #0x40]
10284bf38:	stp	xzr, xzr, [x0, #0x50]
10284bf3c:	stp	xzr, xzr, [x0, #0x60]
10284bf40:	stp	xzr, xzr, [x0, #0x70]
10284bf44:	stp	xzr, xzr, [x0, #0x80]
10284bf48:	str	xzr, [x0, #0x90]
10284bf4c:	ldr	x1, [sp, #0x20]
10284bf50:	cbnz	x1, 0x10284bf64
10284bf54:	adrp	x1, 2718 ; 0x1032e9000
10284bf58:	add	x1, x1, #0x246
10284bf5c:	orr	x2, xzr, #0x6
10284bf60:	stp	x1, x2, [sp, #0x18]
10284bf64:	ldr	x1, [sp, #0x50]
10284bf68:	cbnz	x1, 0x10284bf7c
10284bf6c:	adrp	x1, 2694 ; 0x1032d1000
10284bf70:	add	x1, x1, #0xec3
10284bf74:	orr	x2, xzr, #0x4
10284bf78:	stp	x1, x2, [sp, #0x48]
10284bf7c:	add	x1, sp, #0x8
10284bf80:	ldp	q16, q17, [x1]
10284bf84:	stp	q16, q17, [x0]
10284bf88:	ldp	q16, q17, [x1, #0x20]
10284bf8c:	stp	q16, q17, [x0, #0x20]
10284bf90:	ldp	q16, q17, [x1, #0x40]
10284bf94:	stp	q16, q17, [x0, #0x40]
10284bf98:	ldp	q16, q17, [x1, #0x60]
10284bf9c:	stp	q16, q17, [x0, #0x60]
10284bfa0:	ldr	q16, [x1, #0x80]
10284bfa4:	str	q16, [x0, #0x80]
10284bfa8:	ldr	x25, [x1, #0x90]
10284bfac:	str	x25, [x0, #0x90]
10284bfb0:	ret
10284bfb4:	udf	#0x0
10284bfb8:	udf	#0x0
10284bfbc:	udf	#0x0

# ====== 0x10284bfc0  google3/third_party/jetski/enterprise/enterprise.(*Config).RawAgentID ======
10284bfc0:	ldr	x16, [x28, #0x10]
10284bfc4:	cmp	sp, x16
10284bfc8:	b.ls	0x10284c06c
10284bfcc:	str	x30, [sp, #-0x50]!
10284bfd0:	stur	x29, [sp, #-0x8]
10284bfd4:	sub	x29, sp, #0x8
10284bfd8:	ldp	x0, x1, [x0, #0x20]
10284bfdc:	nop
10284bfe0:	cmp	x1, #0x9
10284bfe4:	b.lt	0x10284c060
10284bfe8:	ldr	x5, [x0]
10284bfec:	ldrsb	x6, [x0, #0x8]
10284bff0:	ubfx	x6, x6, #0, #8
10284bff4:	mov	x7, #0x7270
10284bff8:	movk	x7, #0x6a6f, lsl #16
10284bffc:	movk	x7, #0x6365, lsl #32
10284c000:	movk	x7, #0x7374, lsl #48
10284c004:	cmp	x5, x7
10284c008:	cset	x5, eq
10284c00c:	cmp	w6, #0x2f
10284c010:	cset	x6, eq
10284c014:	and	x5, x5, x6
10284c018:	tbz	w5, #0x0, 0x10284c060
10284c01c:	stp	x1, x0, [sp, #0x38]
10284c020:	mov	x2, x1
10284c024:	adrp	x3, 2757 ; 0x103311000
10284c028:	add	x3, x3, #0xa2
10284c02c:	orr	x4, xzr, #0x8
10284c030:	mov	x1, x0
10284c034:	mov	x0, xzr
10284c038:	bl	0x10006bdb0
10284c03c:	bl	0x102851e30
10284c040:	cbz	x8, 0x10284c04c
10284c044:	ldp	x1, x0, [sp, #0x38]
10284c048:	b	0x10284c060
10284c04c:	mov	x0, x4
10284c050:	mov	x1, x5
10284c054:	ldur	x29, [sp, #-0x8]
10284c058:	ldr	x30, [sp], #0x50
10284c05c:	ret
10284c060:	ldur	x29, [sp, #-0x8]
10284c064:	ldr	x30, [sp], #0x50
10284c068:	ret
10284c06c:	str	x0, [sp, #0x8]
10284c070:	mov	x3, x30
10284c074:	bl	0x10008fe50
10284c078:	ldr	x0, [sp, #0x8]
10284c07c:	b	0x10284bfc0

# ====== 0x10284c080  google3/third_party/jetski/enterprise/enterprise.(*Config).LocationParent ======
10284c080:	ldr	x16, [x28, #0x10]
10284c084:	cmp	sp, x16
10284c088:	b.ls	0x10284c1bc
10284c08c:	str	x30, [sp, #-0x80]!
10284c090:	stur	x29, [sp, #-0x8]
10284c094:	sub	x29, sp, #0x8
10284c098:	ldp	x5, x6, [x0, #0x10]
10284c09c:	ldp	x7, x1, [x0]
10284c0a0:	ldp	x8, x2, [x0, #0x20]
10284c0a4:	nop
10284c0a8:	cmp	x6, #0x0
10284c0ac:	orr	x9, xzr, #0x6
10284c0b0:	csel	x6, x9, x6, eq
10284c0b4:	adrp	x9, 2717 ; 0x1032e9000
10284c0b8:	add	x9, x9, #0x246
10284c0bc:	csel	x5, x9, x5, eq
10284c0c0:	cmp	x2, #0x9
10284c0c4:	b.lt	0x10284c154
10284c0c8:	ldr	x9, [x8]
10284c0cc:	ldrsb	x10, [x8, #0x8]
10284c0d0:	ubfx	x10, x10, #0, #8
10284c0d4:	mov	x11, #0x7270
10284c0d8:	movk	x11, #0x6a6f, lsl #16
10284c0dc:	movk	x11, #0x6365, lsl #32
10284c0e0:	movk	x11, #0x7374, lsl #48
10284c0e4:	cmp	x9, x11
10284c0e8:	cset	x9, eq
10284c0ec:	cmp	w10, #0x2f
10284c0f0:	cset	x10, eq
10284c0f4:	and	x9, x9, x10
10284c0f8:	tbz	w9, #0x0, 0x10284c154
10284c0fc:	str	x6, [sp, #0x40]
10284c100:	stp	x7, x5, [sp, #0x48]
10284c104:	str	x1, [sp, #0x38]
10284c108:	mov	x0, xzr
10284c10c:	mov	x1, x8
10284c110:	adrp	x3, 2757 ; 0x103311000
10284c114:	add	x3, x3, #0xa2
10284c118:	orr	x4, xzr, #0x8
10284c11c:	bl	0x10006bdb0
10284c120:	bl	0x102851e30
10284c124:	cmp	x8, #0x0
10284c128:	cset	x5, ne
10284c12c:	eor	x5, x5, #0x1
10284c130:	tst	w5, #0x1
10284c134:	ldr	x5, [sp, #0x40]
10284c138:	csel	x6, x3, x5, ne
10284c13c:	ldr	x5, [sp, #0x38]
10284c140:	csel	x1, x1, x5, ne
10284c144:	ldr	x5, [sp, #0x50]
10284c148:	csel	x5, x2, x5, ne
10284c14c:	ldr	x7, [sp, #0x48]
10284c150:	csel	x7, x0, x7, ne
10284c154:	str	x5, [sp, #0x50]
10284c158:	str	x6, [sp, #0x40]
10284c15c:	add	x2, sp, #0x58
10284c160:	stp	xzr, xzr, [x2]
10284c164:	stp	xzr, xzr, [x2, #0x10]
10284c168:	mov	x0, x7
10284c16c:	bl	0x100086fc0
10284c170:	adrp	x2, 23472 ; 0x1083fc000
10284c174:	add	x2, x2, #0xdc8
10284c178:	stp	x2, x0, [sp, #0x58]
10284c17c:	ldr	x0, [sp, #0x50]
10284c180:	ldr	x1, [sp, #0x40]
10284c184:	bl	0x100086fc0
10284c188:	adrp	x2, 23472 ; 0x1083fc000
10284c18c:	add	x2, x2, #0xdc8
10284c190:	stp	x2, x0, [sp, #0x68]
10284c194:	adrp	x0, 3077 ; 0x103451000
10284c198:	add	x0, x0, #0xa17
10284c19c:	orr	x1, xzr, #0x18
10284c1a0:	add	x2, sp, #0x58
10284c1a4:	orr	x3, xzr, #0x2
10284c1a8:	mov	x4, x3
10284c1ac:	bl	0x100112000
10284c1b0:	ldur	x29, [sp, #-0x8]
10284c1b4:	ldr	x30, [sp], #0x80
10284c1b8:	ret
10284c1bc:	str	x0, [sp, #0x8]
10284c1c0:	mov	x3, x30
10284c1c4:	bl	0x10008fe50
10284c1c8:	ldr	x0, [sp, #0x8]
10284c1cc:	b	0x10284c080

# ====== 0x10284c1d0  google3/third_party/jetski/enterprise/enterprise.(*Config).ParentAgent ======
10284c1d0:	ldr	x16, [x28, #0x10]
10284c1d4:	sub	x17, sp, #0x10
10284c1d8:	cmp	x17, x16
10284c1dc:	b.ls	0x10284c2e8
10284c1e0:	str	x30, [sp, #-0x90]!
10284c1e4:	stur	x29, [sp, #-0x8]
10284c1e8:	sub	x29, sp, #0x8
10284c1ec:	ldp	x2, x3, [x0, #0x10]
10284c1f0:	ldp	x4, x1, [x0, #0x20]
10284c1f4:	str	x1, [sp, #0x40]
10284c1f8:	str	x4, [sp, #0x50]
10284c1fc:	nop
10284c200:	cmp	x3, #0x0
10284c204:	orr	x5, xzr, #0x6
10284c208:	csel	x3, x5, x3, eq
10284c20c:	str	x3, [sp, #0x38]
10284c210:	adrp	x5, 2717 ; 0x1032e9000
10284c214:	add	x5, x5, #0x246
10284c218:	csel	x2, x5, x2, eq
10284c21c:	str	x2, [sp, #0x48]
10284c220:	cmp	x1, #0x9
10284c224:	b.lt	0x10284c26c
10284c228:	ldr	x5, [x4]
10284c22c:	ldrsb	x6, [x4, #0x8]
10284c230:	ubfx	x6, x6, #0, #8
10284c234:	mov	x7, #0x7270
10284c238:	movk	x7, #0x6a6f, lsl #16
10284c23c:	movk	x7, #0x6365, lsl #32
10284c240:	movk	x7, #0x7374, lsl #48
10284c244:	cmp	x5, x7
10284c248:	cset	x5, eq
10284c24c:	cmp	w6, #0x2f
10284c250:	cset	x6, eq
10284c254:	and	x5, x5, x6
10284c258:	tbz	w5, #0x0, 0x10284c26c
10284c25c:	mov	x0, x4
10284c260:	ldur	x29, [sp, #-0x8]
10284c264:	ldr	x30, [sp], #0x90
10284c268:	ret
10284c26c:	add	x2, sp, #0x58
10284c270:	stp	xzr, xzr, [x2]
10284c274:	stp	xzr, xzr, [x2, #0x10]
10284c278:	stp	xzr, xzr, [x2, #0x20]
10284c27c:	ldp	x0, x1, [x0]
10284c280:	bl	0x100086fc0
10284c284:	adrp	x2, 23472 ; 0x1083fc000
10284c288:	add	x2, x2, #0xdc8
10284c28c:	stp	x2, x0, [sp, #0x58]
10284c290:	ldr	x0, [sp, #0x48]
10284c294:	ldr	x1, [sp, #0x38]
10284c298:	bl	0x100086fc0
10284c29c:	adrp	x2, 23472 ; 0x1083fc000
10284c2a0:	add	x2, x2, #0xdc8
10284c2a4:	stp	x2, x0, [sp, #0x68]
10284c2a8:	ldr	x0, [sp, #0x50]
10284c2ac:	ldr	x1, [sp, #0x40]
10284c2b0:	bl	0x100086fc0
10284c2b4:	adrp	x2, 23472 ; 0x1083fc000
10284c2b8:	add	x2, x2, #0xdc8
10284c2bc:	stp	x2, x0, [sp, #0x78]
10284c2c0:	adrp	x0, 3180 ; 0x1034b8000
10284c2c4:	add	x0, x0, #0x616
10284c2c8:	mov	x1, #0x22
10284c2cc:	add	x2, sp, #0x58
10284c2d0:	orr	x3, xzr, #0x3
10284c2d4:	mov	x4, x3
10284c2d8:	bl	0x100112000
10284c2dc:	ldur	x29, [sp, #-0x8]
10284c2e0:	ldr	x30, [sp], #0x90
10284c2e4:	ret
10284c2e8:	str	x0, [sp, #0x8]
10284c2ec:	mov	x3, x30
10284c2f0:	bl	0x10008fe50
10284c2f4:	ldr	x0, [sp, #0x8]
10284c2f8:	b	0x10284c1d0
10284c2fc:	udf	#0x0

# ====== 0x10284c300  google3/third_party/jetski/enterprise/enterprise.(*Config).EffectiveEndpoint ======
10284c300:	ldr	x16, [x28, #0x10]
10284c304:	cmp	sp, x16
10284c308:	b.ls	0x10284c4b4
10284c30c:	str	x30, [sp, #-0x50]!
10284c310:	stur	x29, [sp, #-0x8]
10284c314:	sub	x29, sp, #0x8
10284c318:	ldp	x2, x1, [x0, #0x50]
10284c31c:	cbnz	x1, 0x10284c4a4
10284c320:	ldp	x2, x3, [x0, #0x30]
10284c324:	cmp	x3, #0x4
10284c328:	b.ne	0x10284c350
10284c32c:	ldr	w4, [x2]
10284c330:	mov	x5, #0x7267
10284c334:	movk	x5, #0x6370, lsl #16
10284c338:	cmp	w4, w5
10284c33c:	b.ne	0x10284c350
10284c340:	orr	x1, xzr, #0x4
10284c344:	adrp	x2, 2693 ; 0x1032d1000
10284c348:	add	x2, x2, #0xffb
10284c34c:	b	0x10284c398
10284c350:	cmp	x3, #0x6
10284c354:	b.ne	0x10284c38c
10284c358:	ldr	w3, [x2]
10284c35c:	mov	x4, #0x7473
10284c360:	movk	x4, #0x6275, lsl #16
10284c364:	cmp	w3, w4
10284c368:	b.ne	0x10284c38c
10284c36c:	ldrh	w2, [x2, #0x4]
10284c370:	mov	x3, #0x7962
10284c374:	cmp	w2, w3
10284c378:	b.ne	0x10284c38c
10284c37c:	orr	x1, xzr, #0x6
10284c380:	adrp	x2, 2717 ; 0x1032e9000
10284c384:	add	x2, x2, #0x252
10284c388:	b	0x10284c398
10284c38c:	orr	x1, xzr, #0x4
10284c390:	adrp	x2, 2693 ; 0x1032d1000
10284c394:	add	x2, x2, #0xffb
10284c398:	cmp	x1, #0x6
10284c39c:	b.ne	0x10284c41c
10284c3a0:	ldr	w3, [x2]
10284c3a4:	mov	x4, #0x7473
10284c3a8:	movk	x4, #0x6275, lsl #16
10284c3ac:	cmp	w3, w4
10284c3b0:	b.ne	0x10284c41c
10284c3b4:	ldrh	w2, [x2, #0x4]
10284c3b8:	mov	x3, #0x7962
10284c3bc:	cmp	w2, w3
10284c3c0:	b.ne	0x10284c41c
10284c3c4:	ldp	x2, x3, [x0, #0x40]
10284c3c8:	stp	xzr, xzr, [sp, #0x38]
10284c3cc:	cmp	x3, #0x0
10284c3d0:	orr	x4, xzr, #0x4
10284c3d4:	csel	x1, x4, x3, eq
10284c3d8:	adrp	x3, 2693 ; 0x1032d1000
10284c3dc:	add	x3, x3, #0xec3
10284c3e0:	csel	x0, x3, x2, eq
10284c3e4:	bl	0x100086fc0
10284c3e8:	adrp	x2, 23472 ; 0x1083fc000
10284c3ec:	add	x2, x2, #0xdc8
10284c3f0:	stp	x2, x0, [sp, #0x38]
10284c3f4:	adrp	x0, 3313 ; 0x10353d000
10284c3f8:	add	x0, x0, #0x20
10284c3fc:	mov	x1, #0x3d
10284c400:	add	x2, sp, #0x38
10284c404:	orr	x3, xzr, #0x1
10284c408:	mov	x4, x3
10284c40c:	bl	0x100112000
10284c410:	ldur	x29, [sp, #-0x8]
10284c414:	ldr	x30, [sp], #0x50
10284c418:	ret
10284c41c:	ldp	x0, x1, [x0, #0x10]
10284c420:	cbz	x1, 0x10284c48c
10284c424:	cmp	x1, #0x6
10284c428:	b.ne	0x10284c450
10284c42c:	ldr	w2, [x0]
10284c430:	mov	x3, #0x6c67
10284c434:	movk	x3, #0x626f, lsl #16
10284c438:	cmp	w2, w3
10284c43c:	b.ne	0x10284c450
10284c440:	ldrh	w2, [x0, #0x4]
10284c444:	mov	x3, #0x6c61
10284c448:	cmp	w2, w3
10284c44c:	b.eq	0x10284c48c
10284c450:	stp	xzr, xzr, [sp, #0x38]
10284c454:	bl	0x100086fc0
10284c458:	adrp	x2, 23472 ; 0x1083fc000
10284c45c:	add	x2, x2, #0xdc8
10284c460:	stp	x2, x0, [sp, #0x38]
10284c464:	adrp	x0, 3163 ; 0x1034a7000
10284c468:	add	x0, x0, #0xf3c
10284c46c:	orr	x1, xzr, #0x20
10284c470:	add	x2, sp, #0x38
10284c474:	orr	x3, xzr, #0x1
10284c478:	mov	x4, x3
10284c47c:	bl	0x100112000
10284c480:	ldur	x29, [sp, #-0x8]
10284c484:	ldr	x30, [sp], #0x50
10284c488:	ret
10284c48c:	adrp	x0, 3136 ; 0x10348c000
10284c490:	add	x0, x0, #0xbea
10284c494:	mov	x1, #0x1d
10284c498:	ldur	x29, [sp, #-0x8]
10284c49c:	ldr	x30, [sp], #0x50
10284c4a0:	ret
10284c4a4:	mov	x0, x2
10284c4a8:	ldur	x29, [sp, #-0x8]
10284c4ac:	ldr	x30, [sp], #0x50
10284c4b0:	ret
10284c4b4:	str	x0, [sp, #0x8]
10284c4b8:	mov	x3, x30
10284c4bc:	bl	0x10008fe50
10284c4c0:	ldr	x0, [sp, #0x8]
10284c4c4:	b	0x10284c300
10284c4c8:	udf	#0x0
10284c4cc:	udf	#0x0

# ====== 0x10284c4d0  google3/third_party/jetski/enterprise/enterprise.(*Config).Validate ======
10284c4d0:	ldr	x16, [x28, #0x10]
10284c4d4:	sub	x17, sp, #0x50
10284c4d8:	cmp	x17, x16
10284c4dc:	b.ls	0x10284c678
10284c4e0:	str	x30, [sp, #-0xd0]!
10284c4e4:	stur	x29, [sp, #-0x8]
10284c4e8:	sub	x29, sp, #0x8
10284c4ec:	ldrsb	x27, [x0]
10284c4f0:	ldr	x5, [x0, #0x18]
10284c4f4:	add	x6, sp, #0x30
10284c4f8:	ldp	q16, q17, [x0]
10284c4fc:	stp	q16, q17, [x6]
10284c500:	ldp	q16, q17, [x0, #0x20]
10284c504:	stp	q16, q17, [x6, #0x20]
10284c508:	ldp	q16, q17, [x0, #0x40]
10284c50c:	stp	q16, q17, [x6, #0x40]
10284c510:	ldp	q16, q17, [x0, #0x60]
10284c514:	stp	q16, q17, [x6, #0x60]
10284c518:	ldr	q16, [x0, #0x80]
10284c51c:	str	q16, [x6, #0x80]
10284c520:	ldr	x25, [x0, #0x90]
10284c524:	str	x25, [x6, #0x90]
10284c528:	cbnz	x5, 0x10284c53c
10284c52c:	adrp	x5, 2717 ; 0x1032e9000
10284c530:	add	x5, x5, #0x246
10284c534:	orr	x6, xzr, #0x6
10284c538:	stp	x5, x6, [sp, #0x40]
10284c53c:	ldr	x5, [sp, #0x78]
10284c540:	cbnz	x5, 0x10284c554
10284c544:	adrp	x5, 2693 ; 0x1032d1000
10284c548:	add	x5, x5, #0xec3
10284c54c:	orr	x6, xzr, #0x4
10284c550:	stp	x5, x6, [sp, #0x70]
10284c554:	ldp	x5, x6, [sp, #0x50]
10284c558:	cbz	x6, 0x10284c618
10284c55c:	nop
10284c560:	cmp	x6, #0x9
10284c564:	b.lt	0x10284c59c
10284c568:	ldr	x6, [x5]
10284c56c:	ldrsb	x5, [x5, #0x8]
10284c570:	ubfx	x5, x5, #0, #8
10284c574:	mov	x7, #0x7270
10284c578:	movk	x7, #0x6a6f, lsl #16
10284c57c:	movk	x7, #0x6365, lsl #32
10284c580:	movk	x7, #0x7374, lsl #48
10284c584:	cmp	x6, x7
10284c588:	cset	x6, eq
10284c58c:	cmp	w5, #0x2f
10284c590:	cset	x5, eq
10284c594:	and	x5, x6, x5
10284c598:	tbnz	w5, #0x0, 0x10284c5a4
10284c59c:	ldr	x5, [sp, #0x38]
10284c5a0:	cbz	x5, 0x10284c5b8
10284c5a4:	mov	x0, xzr
10284c5a8:	mov	x1, xzr
10284c5ac:	ldur	x29, [sp, #-0x8]
10284c5b0:	ldr	x30, [sp], #0xd0
10284c5b4:	ret
10284c5b8:	adrp	x0, 3346 ; 0x10355e000
10284c5bc:	add	x0, x0, #0x811
10284c5c0:	mov	x1, #0x49
10284c5c4:	mov	x2, xzr
10284c5c8:	mov	x3, xzr
10284c5cc:	mov	x4, xzr
10284c5d0:	bl	0x10010f4d0
10284c5d4:	cbnz	x0, 0x10284c60c
10284c5d8:	nop
10284c5dc:	orr	x0, xzr, #0x10
10284c5e0:	adrp	x1, 24028 ; 0x108628000
10284c5e4:	add	x1, x1, #0xa78
10284c5e8:	orr	x2, xzr, #0x1
10284c5ec:	bl	0x100021d10
10284c5f0:	adrp	x3, 3346 ; 0x10355e000
10284c5f4:	add	x3, x3, #0x811
10284c5f8:	mov	x4, #0x49
10284c5fc:	stp	x3, x4, [x0]
10284c600:	mov	x1, x0
10284c604:	adrp	x0, 26346 ; 0x108f36000
10284c608:	add	x0, x0, #0xfe8
10284c60c:	ldur	x29, [sp, #-0x8]
10284c610:	ldr	x30, [sp], #0xd0
10284c614:	ret
10284c618:	adrp	x0, 3163 ; 0x1034a7000
10284c61c:	add	x0, x0, #0xf5c
10284c620:	orr	x1, xzr, #0x20
10284c624:	mov	x2, xzr
10284c628:	mov	x3, xzr
10284c62c:	mov	x4, xzr
10284c630:	bl	0x10010f4d0
10284c634:	cbnz	x0, 0x10284c66c
10284c638:	nop
10284c63c:	orr	x0, xzr, #0x10
10284c640:	adrp	x1, 24028 ; 0x108628000
10284c644:	add	x1, x1, #0xa78
10284c648:	orr	x2, xzr, #0x1
10284c64c:	bl	0x100021d10
10284c650:	adrp	x3, 3163 ; 0x1034a7000
10284c654:	add	x3, x3, #0xf5c
10284c658:	orr	x4, xzr, #0x20
10284c65c:	stp	x3, x4, [x0]
10284c660:	mov	x1, x0
10284c664:	adrp	x0, 26346 ; 0x108f36000
10284c668:	add	x0, x0, #0xfe8
10284c66c:	ldur	x29, [sp, #-0x8]
10284c670:	ldr	x30, [sp], #0xd0
10284c674:	ret
10284c678:	str	x0, [sp, #0x8]
10284c67c:	mov	x3, x30
10284c680:	bl	0x10008fe50
10284c684:	ldr	x0, [sp, #0x8]
10284c688:	b	0x10284c4d0
10284c68c:	udf	#0x0

# ====== 0x10284c690  google3/third_party/jetski/enterprise/enterprise.(*Config).DialClient ======
10284c690:	ldr	x16, [x28, #0x10]
10284c694:	cmp	sp, x16
10284c698:	b.ls	0x10284c6f0
10284c69c:	str	x30, [sp, #-0x40]!
10284c6a0:	stur	x29, [sp, #-0x8]
10284c6a4:	sub	x29, sp, #0x8
10284c6a8:	stp	x4, x5, [sp, #0x68]
10284c6ac:	stp	x2, x3, [sp, #0x58]
10284c6b0:	stp	x0, x1, [sp, #0x48]
10284c6b4:	bl	0x10284c4d0
10284c6b8:	cbz	x0, 0x10284c6d4
10284c6bc:	mov	x2, x1
10284c6c0:	mov	x1, x0
10284c6c4:	mov	x0, xzr
10284c6c8:	ldur	x29, [sp, #-0x8]
10284c6cc:	ldr	x30, [sp], #0x40
10284c6d0:	ret
10284c6d4:	ldp	x0, x1, [sp, #0x48]
10284c6d8:	ldp	x2, x3, [sp, #0x58]
10284c6dc:	ldp	x4, x5, [sp, #0x68]
10284c6e0:	bl	0x10284c720
10284c6e4:	ldur	x29, [sp, #-0x8]
10284c6e8:	ldr	x30, [sp], #0x40
10284c6ec:	ret
10284c6f0:	stp	x0, x1, [sp, #0x8]
10284c6f4:	stp	x2, x3, [sp, #0x18]
10284c6f8:	stp	x4, x5, [sp, #0x28]
10284c6fc:	mov	x3, x30
10284c700:	bl	0x10008fe50
10284c704:	ldp	x0, x1, [sp, #0x8]
10284c708:	ldp	x2, x3, [sp, #0x18]
10284c70c:	ldp	x4, x5, [sp, #0x28]
10284c710:	b	0x10284c690
10284c714:	udf	#0x0
10284c718:	udf	#0x0
10284c71c:	udf	#0x0

# ====== 0x10284c720  google3/third_party/jetski/enterprise/enterprise.(*Config).dialGRPC ======
10284c720:	ldr	x16, [x28, #0x10]
10284c724:	sub	x17, sp, #0x10
10284c728:	cmp	x17, x16
10284c72c:	b.ls	0x10284c810
10284c730:	str	x30, [sp, #-0x90]!
10284c734:	stur	x29, [sp, #-0x8]
10284c738:	sub	x29, sp, #0x8
10284c73c:	str	x0, [sp, #0x98]
10284c740:	stp	x3, x4, [sp, #0xb0]
10284c744:	stp	x1, x2, [sp, #0xa0]
10284c748:	bl	0x10284c300
10284c74c:	str	x0, [sp, #0x78]
10284c750:	str	x1, [sp, #0x58]
10284c754:	bl	0x10284c840
10284c758:	ldr	x3, [sp, #0xb8]
10284c75c:	add	x4, x1, x3
10284c760:	cmp	x2, x4
10284c764:	b.hs	0x10284c788
10284c768:	str	x1, [sp, #0x70]
10284c76c:	mov	x1, x4
10284c770:	adrp	x4, 23856 ; 0x10857c000
10284c774:	add	x4, x4, #0x778
10284c778:	bl	0x10008c680
10284c77c:	ldr	x3, [sp, #0xb8]
10284c780:	mov	x4, x1
10284c784:	ldr	x1, [sp, #0x70]
10284c788:	stp	x4, x2, [sp, #0x60]
10284c78c:	str	x0, [sp, #0x80]
10284c790:	sub	x5, x1, x2
10284c794:	sub	x2, x4, x1
10284c798:	and	x5, x1, x5, asr #63
10284c79c:	add	x1, x0, x5, lsl #4
10284c7a0:	adrp	x0, 23856 ; 0x10857c000
10284c7a4:	add	x0, x0, #0x778
10284c7a8:	mov	x4, x3
10284c7ac:	ldr	x3, [sp, #0xb0]
10284c7b0:	bl	0x100087cb0
10284c7b4:	ldr	x5, [sp, #0x98]
10284c7b8:	ldp	x4, x6, [x5, #0x60]
10284c7bc:	cbz	x6, 0x10284c7e8
10284c7c0:	ldp	x0, x1, [sp, #0xa0]
10284c7c4:	ldr	x2, [sp, #0x78]
10284c7c8:	ldr	x3, [sp, #0x58]
10284c7cc:	mov	x5, x6
10284c7d0:	ldr	x6, [sp, #0x80]
10284c7d4:	ldp	x7, x8, [sp, #0x60]
10284c7d8:	bl	0x102848e30
10284c7dc:	ldur	x29, [sp, #-0x8]
10284c7e0:	ldr	x30, [sp], #0x90
10284c7e4:	ret
10284c7e8:	ldp	x4, x5, [x5, #0x70]
10284c7ec:	ldp	x0, x1, [sp, #0xa0]
10284c7f0:	ldr	x2, [sp, #0x78]
10284c7f4:	ldr	x3, [sp, #0x58]
10284c7f8:	ldr	x6, [sp, #0x80]
10284c7fc:	ldp	x7, x8, [sp, #0x60]
10284c800:	bl	0x102848f20
10284c804:	ldur	x29, [sp, #-0x8]
10284c808:	ldr	x30, [sp], #0x90
10284c80c:	ret
10284c810:	stp	x0, x1, [sp, #0x8]
10284c814:	stp	x2, x3, [sp, #0x18]
10284c818:	stp	x4, x5, [sp, #0x28]
10284c81c:	mov	x3, x30
10284c820:	bl	0x10008fe50
10284c824:	ldp	x0, x1, [sp, #0x8]
10284c828:	ldp	x2, x3, [sp, #0x18]
10284c82c:	ldp	x4, x5, [sp, #0x28]
10284c830:	b	0x10284c720
10284c834:	udf	#0x0
10284c838:	udf	#0x0
10284c83c:	udf	#0x0

# ====== 0x10284c840  google3/third_party/jetski/enterprise/enterprise.defaultDialOptions ======
10284c840:	ldr	x16, [x28, #0x10]
10284c844:	cmp	sp, x16
10284c848:	b.ls	0x10284c98c
10284c84c:	str	x30, [sp, #-0x60]!
10284c850:	stur	x29, [sp, #-0x8]
10284c854:	sub	x29, sp, #0x8
10284c858:	nop
10284c85c:	orr	x0, xzr, #0x10
10284c860:	adrp	x1, 24240 ; 0x1086fc000
10284c864:	add	x1, x1, #0xdd8
10284c868:	orr	x2, xzr, #0x1
10284c86c:	bl	0x100021d10
10284c870:	str	x0, [sp, #0x50]
10284c874:	adrp	x3, -8444 ; 0x100750000
10284c878:	add	x3, x3, #0x350
10284c87c:	adrp	x4, 26501 ; 0x108fd1000
10284c880:	add	x4, x4, #0xe88
10284c884:	stp	x3, x4, [x0]
10284c888:	orr	x0, xzr, #0x8
10284c88c:	adrp	x1, 24058 ; 0x108646000
10284c890:	add	x1, x1, #0xc58
10284c894:	orr	x2, xzr, #0x1
10284c898:	bl	0x100021ac0
10284c89c:	adrp	x27, 39526 ; 0x10c2b2000
10284c8a0:	ldr	w3, [x27, #0x360]
10284c8a4:	cbnz	w3, 0x10284c8b0
10284c8a8:	ldr	x3, [sp, #0x50]
10284c8ac:	b	0x10284c8bc
10284c8b0:	bl	0x100091dd0
10284c8b4:	ldr	x3, [sp, #0x50]
10284c8b8:	str	x3, [x25]
10284c8bc:	str	x0, [sp, #0x40]
10284c8c0:	str	x3, [x0]
10284c8c4:	nop
10284c8c8:	orr	x0, xzr, #0x10
10284c8cc:	adrp	x1, 24240 ; 0x1086fc000
10284c8d0:	add	x1, x1, #0xd58
10284c8d4:	orr	x2, xzr, #0x1
10284c8d8:	bl	0x100021d10
10284c8dc:	str	x0, [sp, #0x48]
10284c8e0:	adrp	x3, -8444 ; 0x100750000
10284c8e4:	add	x3, x3, #0x3b0
10284c8e8:	adrp	x4, 26501 ; 0x108fd1000
10284c8ec:	add	x4, x4, #0xe80
10284c8f0:	stp	x3, x4, [x0]
10284c8f4:	orr	x0, xzr, #0x8
10284c8f8:	adrp	x1, 24058 ; 0x108646000
10284c8fc:	add	x1, x1, #0xc58
10284c900:	orr	x2, xzr, #0x1
10284c904:	bl	0x100021ac0
10284c908:	adrp	x27, 39526 ; 0x10c2b2000
10284c90c:	ldr	w3, [x27, #0x360]
10284c910:	cbnz	w3, 0x10284c91c
10284c914:	ldr	x3, [sp, #0x48]
10284c918:	b	0x10284c928
10284c91c:	bl	0x100091dd0
10284c920:	ldr	x3, [sp, #0x48]
10284c924:	str	x3, [x25]
10284c928:	str	x0, [sp, #0x38]
10284c92c:	str	x3, [x0]
10284c930:	orr	x0, xzr, #0x20
10284c934:	adrp	x1, 23560 ; 0x108454000
10284c938:	add	x1, x1, #0x3f0
10284c93c:	orr	x2, xzr, #0x1
10284c940:	bl	0x100022410
10284c944:	adrp	x3, 26349 ; 0x108f39000
10284c948:	add	x3, x3, #0xfa8
10284c94c:	str	x3, [x0]
10284c950:	adrp	x27, 39526 ; 0x10c2b2000
10284c954:	ldr	w4, [x27, #0x360]
10284c958:	cbnz	w4, 0x10284c964
10284c95c:	ldp	x5, x4, [sp, #0x38]
10284c960:	b	0x10284c970
10284c964:	bl	0x100091de0
10284c968:	ldp	x5, x4, [sp, #0x38]
10284c96c:	stp	x4, x5, [x25]
10284c970:	stp	x4, x3, [x0, #0x8]
10284c974:	str	x5, [x0, #0x18]
10284c978:	orr	x1, xzr, #0x2
10284c97c:	mov	x2, x1
10284c980:	ldur	x29, [sp, #-0x8]
10284c984:	ldr	x30, [sp], #0x60
10284c988:	ret
10284c98c:	mov	x3, x30
10284c990:	bl	0x10008fe50
10284c994:	b	0x10284c840
10284c998:	udf	#0x0
10284c99c:	udf	#0x0

# ====== 0x10284c9a0  google3/third_party/jetski/enterprise/enterprise.environmentScope ======
10284c9a0:	ldr	x16, [x28, #0x10]
10284c9a4:	sub	x17, sp, #0x10
10284c9a8:	cmp	x17, x16
10284c9ac:	b.ls	0x10284ccf8
10284c9b0:	str	x30, [sp, #-0x90]!
10284c9b4:	stur	x29, [sp, #-0x8]
10284c9b8:	sub	x29, sp, #0x8
10284c9bc:	stp	x0, x1, [sp, #0x98]
10284c9c0:	nop
10284c9c4:	adrp	x2, 5133 ; 0x103c59000
10284c9c8:	add	x2, x2, #0x4b8
10284c9cc:	orr	x3, xzr, #0x1
10284c9d0:	bl	0x100012e60
10284c9d4:	cmp	x1, #0x5
10284c9d8:	b.gt	0x10284cb34
10284c9dc:	cbz	x1, 0x10284cb6c
10284c9e0:	b.ne	0x10284cca8
10284c9e4:	ldr	w4, [x0]
10284c9e8:	mov	x5, #0x6f6c
10284c9ec:	movk	x5, #0x6163, lsl #16
10284c9f0:	cmp	w4, w5
10284c9f4:	b.ne	0x10284cca8
10284c9f8:	ldrb	w4, [x0, #0x4]
10284c9fc:	cmp	w4, #0x6c
10284ca00:	b.ne	0x10284cca8
10284ca04:	cbnz	x3, 0x10284ca18
10284ca08:	bl	0x1001054d0
10284ca0c:	cbnz	x2, 0x10284cb00
10284ca10:	mov	x3, x1
10284ca14:	mov	x2, x0
10284ca18:	str	x3, [sp, #0x40]
10284ca1c:	str	x2, [sp, #0x50]
10284ca20:	orr	x0, xzr, #0x10
10284ca24:	adrp	x1, 23472 ; 0x1083fc000
10284ca28:	add	x1, x1, #0xdc8
10284ca2c:	orr	x2, xzr, #0x1
10284ca30:	bl	0x100021d10
10284ca34:	ldr	x3, [sp, #0x40]
10284ca38:	str	x3, [x0, #0x8]
10284ca3c:	adrp	x27, 39526 ; 0x10c2b2000
10284ca40:	ldr	w3, [x27, #0x360]
10284ca44:	cbnz	w3, 0x10284ca50
10284ca48:	ldr	x4, [sp, #0x50]
10284ca4c:	b	0x10284ca5c
10284ca50:	bl	0x100091dd0
10284ca54:	ldr	x4, [sp, #0x50]
10284ca58:	str	x4, [x25]
10284ca5c:	str	x4, [x0]
10284ca60:	mov	x1, xzr
10284ca64:	mov	x2, xzr
10284ca68:	mov	x3, xzr
10284ca6c:	bl	0x10170af00
10284ca70:	str	x0, [sp, #0x70]
10284ca74:	orr	x0, xzr, #0x8
10284ca78:	adrp	x1, 24082 ; 0x10865e000
10284ca7c:	add	x1, x1, #0x808
10284ca80:	orr	x2, xzr, #0x1
10284ca84:	bl	0x100021ac0
10284ca88:	adrp	x27, 39526 ; 0x10c2b2000
10284ca8c:	ldr	w4, [x27, #0x360]
10284ca90:	cbnz	w4, 0x10284ca9c
10284ca94:	ldr	x1, [sp, #0x70]
10284ca98:	b	0x10284caa8
10284ca9c:	bl	0x100091dd0
10284caa0:	ldr	x1, [sp, #0x70]
10284caa4:	str	x1, [x25]
10284caa8:	str	x0, [sp, #0x68]
10284caac:	str	x1, [x0]
10284cab0:	adrp	x0, 26000 ; 0x108ddc000
10284cab4:	add	x0, x0, #0xc80
10284cab8:	bl	0x100021410
10284cabc:	adrp	x1, 26372 ; 0x108f50000
10284cac0:	add	x1, x1, #0x308
10284cac4:	str	x1, [x0, #0x8]
10284cac8:	adrp	x27, 39526 ; 0x10c2b2000
10284cacc:	ldr	w1, [x27, #0x360]
10284cad0:	cbnz	w1, 0x10284cadc
10284cad4:	ldr	x3, [sp, #0x68]
10284cad8:	b	0x10284cae8
10284cadc:	bl	0x100091dd0
10284cae0:	ldr	x3, [sp, #0x68]
10284cae4:	str	x3, [x25]
10284cae8:	str	x3, [x0, #0x10]
10284caec:	mov	x1, xzr
10284caf0:	mov	x2, xzr
10284caf4:	ldur	x29, [sp, #-0x8]
10284caf8:	ldr	x30, [sp], #0x90
10284cafc:	ret
10284cb00:	orr	x0, xzr, #0x1
10284cb04:	mov	x1, x2
10284cb08:	mov	x2, x3
10284cb0c:	adrp	x3, 3187 ; 0x1034bf000
10284cb10:	add	x3, x3, #0x62b
10284cb14:	mov	x4, #0x23
10284cb18:	bl	0x100965df0
10284cb1c:	mov	x2, x1
10284cb20:	mov	x1, x0
10284cb24:	mov	x0, xzr
10284cb28:	ldur	x29, [sp, #-0x8]
10284cb2c:	ldr	x30, [sp], #0x90
10284cb30:	ret
10284cb34:	cmp	x1, #0x7
10284cb38:	b.ne	0x10284cb84
10284cb3c:	ldr	w3, [x0]
10284cb40:	mov	x4, #0x6173
10284cb44:	movk	x4, #0x646e, lsl #16
10284cb48:	cmp	w3, w4
10284cb4c:	b.ne	0x10284cca8
10284cb50:	ldrh	w3, [x0, #0x4]
10284cb54:	mov	x4, #0x6f62
10284cb58:	cmp	w3, w4
10284cb5c:	b.ne	0x10284cca8
10284cb60:	ldrb	w3, [x0, #0x6]
10284cb64:	cmp	w3, #0x78
10284cb68:	b.ne	0x10284cca8
10284cb6c:	mov	x0, xzr
10284cb70:	mov	x1, xzr
10284cb74:	mov	x2, xzr
10284cb78:	ldur	x29, [sp, #-0x8]
10284cb7c:	ldr	x30, [sp], #0x90
10284cb80:	ret
10284cb84:	cmp	x1, #0xa
10284cb88:	b.ne	0x10284cca8
10284cb8c:	ldr	x4, [x0]
10284cb90:	mov	x5, #0x7473
10284cb94:	movk	x5, #0x6e61, lsl #16
10284cb98:	movk	x5, #0x6164, lsl #32
10284cb9c:	movk	x5, #0x6f6c, lsl #48
10284cba0:	cmp	x4, x5
10284cba4:	b.ne	0x10284cca8
10284cba8:	ldrh	w4, [x0, #0x8]
10284cbac:	mov	x5, #0x656e
10284cbb0:	cmp	w4, w5
10284cbb4:	b.ne	0x10284cca8
10284cbb8:	cbz	x3, 0x10284cc7c
10284cbbc:	str	x3, [sp, #0x48]
10284cbc0:	str	x2, [sp, #0x58]
10284cbc4:	orr	x0, xzr, #0x8
10284cbc8:	adrp	x1, 24082 ; 0x10865e000
10284cbcc:	add	x1, x1, #0x8f8
10284cbd0:	orr	x2, xzr, #0x1
10284cbd4:	bl	0x100021ac0
10284cbd8:	str	x0, [sp, #0x60]
10284cbdc:	mov	x0, #0x28
10284cbe0:	adrp	x1, 25078 ; 0x108a42000
10284cbe4:	add	x1, x1, #0xc18
10284cbe8:	orr	x2, xzr, #0x1
10284cbec:	bl	0x100022750
10284cbf0:	ldr	x3, [sp, #0x48]
10284cbf4:	str	x3, [x0, #0x10]
10284cbf8:	adrp	x27, 39526 ; 0x10c2b2000
10284cbfc:	ldr	w3, [x27, #0x360]
10284cc00:	cbnz	w3, 0x10284cc0c
10284cc04:	ldp	x3, x1, [sp, #0x58]
10284cc08:	b	0x10284cc24
10284cc0c:	ldr	x1, [sp, #0x60]
10284cc10:	ldr	x2, [x1]
10284cc14:	bl	0x100091df0
10284cc18:	ldr	x3, [sp, #0x58]
10284cc1c:	stp	x3, x0, [x25]
10284cc20:	str	x2, [x25, #0x10]
10284cc24:	str	x3, [x0, #0x8]
10284cc28:	str	x0, [x1]
10284cc2c:	adrp	x0, 26000 ; 0x108ddc000
10284cc30:	add	x0, x0, #0xc80
10284cc34:	bl	0x100021410
10284cc38:	adrp	x1, 26372 ; 0x108f50000
10284cc3c:	add	x1, x1, #0x328
10284cc40:	str	x1, [x0, #0x8]
10284cc44:	adrp	x27, 39526 ; 0x10c2b2000
10284cc48:	ldr	w1, [x27, #0x360]
10284cc4c:	cbnz	w1, 0x10284cc58
10284cc50:	ldr	x3, [sp, #0x60]
10284cc54:	b	0x10284cc64
10284cc58:	bl	0x100091dd0
10284cc5c:	ldr	x3, [sp, #0x60]
10284cc60:	str	x3, [x25]
10284cc64:	str	x3, [x0, #0x10]
10284cc68:	mov	x1, xzr
10284cc6c:	mov	x2, xzr
10284cc70:	ldur	x29, [sp, #-0x8]
10284cc74:	ldr	x30, [sp], #0x90
10284cc78:	ret
10284cc7c:	orr	x0, xzr, #0x1
10284cc80:	adrp	x1, 3376 ; 0x10357c000
10284cc84:	add	x1, x1, #0xd01
10284cc88:	mov	x2, #0x64
10284cc8c:	bl	0x1009658e0
10284cc90:	mov	x2, x1
10284cc94:	mov	x1, x0
10284cc98:	mov	x0, xzr
10284cc9c:	ldur	x29, [sp, #-0x8]
10284cca0:	ldr	x30, [sp], #0x90
10284cca4:	ret
10284cca8:	stp	xzr, xzr, [sp, #0x78]
10284ccac:	ldp	x0, x1, [sp, #0x98]
10284ccb0:	bl	0x100086fc0
10284ccb4:	adrp	x2, 23472 ; 0x1083fc000
10284ccb8:	add	x2, x2, #0xdc8
10284ccbc:	stp	x2, x0, [sp, #0x78]
10284ccc0:	orr	x0, xzr, #0x1
10284ccc4:	adrp	x1, 3350 ; 0x103562000
10284ccc8:	add	x1, x1, #0x969
10284cccc:	mov	x2, #0x4b
10284ccd0:	add	x3, sp, #0x78
10284ccd4:	mov	x4, x0
10284ccd8:	mov	x5, x0
10284ccdc:	bl	0x100965a20
10284cce0:	mov	x2, x1
10284cce4:	mov	x1, x0
10284cce8:	mov	x0, xzr
10284ccec:	ldur	x29, [sp, #-0x8]
10284ccf0:	ldr	x30, [sp], #0x90
10284ccf4:	ret
10284ccf8:	stp	x0, x1, [sp, #0x8]
10284ccfc:	mov	x3, x30
10284cd00:	bl	0x10008fe50
10284cd04:	ldp	x0, x1, [sp, #0x8]
10284cd08:	b	0x10284c9a0
10284cd0c:	udf	#0x0

# ====== 0x10284cd10  google3/third_party/jetski/enterprise/enterprise.New ======
10284cd10:	ldr	x16, [x28, #0x10]
10284cd14:	sub	x17, sp, #0x160
10284cd18:	cmp	x17, x16
10284cd1c:	b.ls	0x10284d184
10284cd20:	sub	x20, sp, #0x1e0
10284cd24:	stp	x29, x30, [x20, #-0x8]
10284cd28:	mov	sp, x20
10284cd2c:	sub	x29, sp, #0x8
10284cd30:	stp	x0, x1, [sp, #0x1e8]
10284cd34:	cbz	x2, 0x10284d158
10284cd38:	str	x2, [sp, #0x1f8]
10284cd3c:	str	x4, [sp, #0x208]
10284cd40:	str	x5, [sp, #0x210]
10284cd44:	stp	x0, x1, [sp, #0x1e8]
10284cd48:	add	x6, sp, #0x110
10284cd4c:	stp	xzr, xzr, [x6]
10284cd50:	stp	xzr, xzr, [x6, #0x10]
10284cd54:	stp	xzr, xzr, [x6, #0x20]
10284cd58:	stp	xzr, xzr, [x6, #0x30]
10284cd5c:	stp	xzr, xzr, [x6, #0x40]
10284cd60:	stp	xzr, xzr, [x6, #0x50]
10284cd64:	stp	xzr, xzr, [x6, #0x60]
10284cd68:	stp	xzr, xzr, [x6, #0x70]
10284cd6c:	stp	xzr, xzr, [x6, #0x80]
10284cd70:	str	xzr, [x6, #0x90]
10284cd74:	adrp	x7, 3136 ; 0x10348c000
10284cd78:	add	x7, x7, #0xbea
10284cd7c:	mov	x8, #0x1d
10284cd80:	stp	x7, x8, [sp, #0x160]
10284cd84:	adrp	x7, 2693 ; 0x1032d1000
10284cd88:	add	x7, x7, #0xffb
10284cd8c:	orr	x8, xzr, #0x4
10284cd90:	stp	x7, x8, [sp, #0x140]
10284cd94:	adrp	x7, 26372 ; 0x108f50000
10284cd98:	add	x7, x7, #0x2e8
10284cd9c:	stp	x7, x2, [sp, #0x180]
10284cda0:	adrp	x7, 2734 ; 0x1032fa000
10284cda4:	add	x7, x7, #0x885
10284cda8:	orr	x9, xzr, #0x7
10284cdac:	stp	x7, x9, [sp, #0x190]
10284cdb0:	adrp	x7, 2717 ; 0x1032e9000
10284cdb4:	add	x7, x7, #0x246
10284cdb8:	orr	x9, xzr, #0x6
10284cdbc:	stp	x7, x9, [sp, #0x120]
10284cdc0:	cmp	x3, #0x0
10284cdc4:	adrp	x7, 26501 ; 0x108fd1000
10284cdc8:	add	x7, x7, #0xe78
10284cdcc:	csel	x3, x3, x7, ne
10284cdd0:	str	x3, [sp, #0x1d0]
10284cdd4:	ldr	x7, [sp, #0x158]
10284cdd8:	cbnz	x7, 0x10284cde8
10284cddc:	adrp	x7, 2693 ; 0x1032d1000
10284cde0:	add	x7, x7, #0xec3
10284cde4:	stp	x7, x8, [sp, #0x150]
10284cde8:	ldp	x0, x1, [sp, #0x190]
10284cdec:	add	x2, sp, #0x70
10284cdf0:	ldp	q16, q17, [x6]
10284cdf4:	stp	q16, q17, [x2]
10284cdf8:	ldp	q16, q17, [x6, #0x20]
10284cdfc:	stp	q16, q17, [x2, #0x20]
10284ce00:	ldp	q16, q17, [x6, #0x40]
10284ce04:	stp	q16, q17, [x2, #0x40]
10284ce08:	ldp	q16, q17, [x6, #0x60]
10284ce0c:	stp	q16, q17, [x2, #0x60]
10284ce10:	ldr	q16, [x6, #0x80]
10284ce14:	str	q16, [x2, #0x80]
10284ce18:	ldr	x25, [x6, #0x90]
10284ce1c:	str	x25, [x2, #0x90]
10284ce20:	bl	0x10284c9a0
10284ce24:	cbnz	x1, 0x10284d148
10284ce28:	str	x0, [sp, #0x58]
10284ce2c:	add	x0, sp, #0x70
10284ce30:	ldp	x1, x2, [sp, #0x1e8]
10284ce34:	mov	x3, xzr
10284ce38:	mov	x4, xzr
10284ce3c:	mov	x5, xzr
10284ce40:	bl	0x10284c720
10284ce44:	cbnz	x1, 0x10284d138
10284ce48:	str	x0, [sp, #0x108]
10284ce4c:	ldp	x3, x4, [x0]
10284ce50:	str	x3, [sp, #0x40]
10284ce54:	str	x4, [sp, #0x68]
10284ce58:	orr	x0, xzr, #0x20
10284ce5c:	adrp	x1, 24413 ; 0x1087a9000
10284ce60:	add	x1, x1, #0xfe0
10284ce64:	orr	x2, xzr, #0x1
10284ce68:	bl	0x100022410
10284ce6c:	ldr	x3, [sp, #0x40]
10284ce70:	str	x3, [x0]
10284ce74:	adrp	x27, 39526 ; 0x10c2b2000
10284ce78:	ldr	w3, [x27, #0x360]
10284ce7c:	cbnz	w3, 0x10284ce8c
10284ce80:	ldr	x3, [sp, #0x68]
10284ce84:	ldr	x4, [sp, #0x108]
10284ce88:	b	0x10284ce9c
10284ce8c:	bl	0x100091de0
10284ce90:	ldr	x3, [sp, #0x68]
10284ce94:	ldr	x4, [sp, #0x108]
10284ce98:	stp	x3, x4, [x25]
10284ce9c:	str	x0, [sp, #0x50]
10284cea0:	adrp	x5, 26372 ; 0x108f50000
10284cea4:	add	x5, x5, #0x2c8
10284cea8:	stp	x3, x5, [x0, #0x8]
10284ceac:	str	x4, [x0, #0x18]
10284ceb0:	ldr	x3, [x4, #0x10]
10284ceb4:	str	x3, [sp, #0x48]
10284ceb8:	orr	x0, xzr, #0x20
10284cebc:	adrp	x1, 24441 ; 0x1087c5000
10284cec0:	add	x1, x1, #0xa00
10284cec4:	orr	x2, xzr, #0x1
10284cec8:	bl	0x100022410
10284cecc:	adrp	x3, 26434 ; 0x108f8e000
10284ced0:	add	x3, x3, #0x2d0
10284ced4:	str	x3, [x0]
10284ced8:	adrp	x27, 39526 ; 0x10c2b2000
10284cedc:	ldr	w3, [x27, #0x360]
10284cee0:	cbnz	w3, 0x10284ceec
10284cee4:	ldr	x3, [sp, #0x48]
10284cee8:	b	0x10284cef8
10284ceec:	bl	0x100091dd0
10284cef0:	ldr	x3, [sp, #0x48]
10284cef4:	str	x3, [x25]
10284cef8:	str	x0, [sp, #0x1c8]
10284cefc:	str	x3, [x0, #0x8]
10284cf00:	adrp	x3, 3243 ; 0x1034f7000
10284cf04:	add	x3, x3, #0x69e
10284cf08:	mov	x4, #0x2c
10284cf0c:	stp	x3, x4, [x0, #0x10]
10284cf10:	orr	x0, xzr, #0x20
10284cf14:	adrp	x1, 24413 ; 0x1087a9000
10284cf18:	add	x1, x1, #0xf50
10284cf1c:	orr	x2, xzr, #0x1
10284cf20:	bl	0x100022410
10284cf24:	adrp	x3, 26463 ; 0x108fab000
10284cf28:	add	x3, x3, #0xd50
10284cf2c:	str	x3, [x0]
10284cf30:	adrp	x27, 39526 ; 0x10c2b2000
10284cf34:	ldr	w3, [x27, #0x360]
10284cf38:	cbnz	w3, 0x10284cf44
10284cf3c:	ldr	x1, [sp, #0x1c8]
10284cf40:	b	0x10284cf50
10284cf44:	bl	0x100091dd0
10284cf48:	ldr	x1, [sp, #0x1c8]
10284cf4c:	str	x1, [x25]
10284cf50:	str	x0, [sp, #0x1c0]
10284cf54:	str	x1, [x0, #0x8]
10284cf58:	bl	0x1000876c0
10284cf5c:	str	x0, [sp, #0x1b8]
10284cf60:	bl	0x1000876c0
10284cf64:	str	x0, [sp, #0x1b0]
10284cf68:	bl	0x1000876c0
10284cf6c:	str	x0, [sp, #0x1a8]
10284cf70:	adrp	x0, 26019 ; 0x108def000
10284cf74:	add	x0, x0, #0xf50
10284cf78:	bl	0x100021410
10284cf7c:	str	x0, [sp, #0x60]
10284cf80:	adrp	x27, 39526 ; 0x10c2b2000
10284cf84:	ldr	w1, [x27, #0x360]
10284cf88:	cbz	w1, 0x10284d00c
10284cf8c:	ldp	x3, x4, [x0, #0xb0]
10284cf90:	ldp	x5, x6, [x0, #0xc0]
10284cf94:	bl	0x100091e40
10284cf98:	ldr	x7, [sp, #0x50]
10284cf9c:	stp	x7, x3, [x25]
10284cfa0:	ldr	x3, [sp, #0x58]
10284cfa4:	stp	x3, x4, [x25, #0x10]
10284cfa8:	ldr	x3, [sp, #0x1d0]
10284cfac:	stp	x3, x5, [x25, #0x20]
10284cfb0:	ldr	x3, [sp, #0x1f8]
10284cfb4:	stp	x3, x6, [x25, #0x30]
10284cfb8:	ldr	x3, [x0, #0xa0]
10284cfbc:	ldp	x4, x5, [x0, #0xf0]
10284cfc0:	ldr	x6, [x0, #0x100]
10284cfc4:	bl	0x100091e40
10284cfc8:	ldr	x7, [sp, #0x1c0]
10284cfcc:	stp	x7, x3, [x25]
10284cfd0:	ldr	x3, [sp, #0x1b8]
10284cfd4:	stp	x3, x4, [x25, #0x10]
10284cfd8:	ldr	x3, [sp, #0x1b0]
10284cfdc:	stp	x3, x5, [x25, #0x20]
10284cfe0:	ldr	x3, [sp, #0x1a8]
10284cfe4:	stp	x3, x6, [x25, #0x30]
10284cfe8:	ldr	x3, [x0, #0x118]
10284cfec:	bl	0x100091dd0
10284cff0:	str	x3, [x25]
10284cff4:	mov	x1, x0
10284cff8:	add	x2, sp, #0x70
10284cffc:	adrp	x0, 25956 ; 0x108db0000
10284d000:	add	x0, x0, #0x188
10284d004:	bl	0x100025140
10284d008:	ldr	x0, [sp, #0x60]
10284d00c:	add	x3, sp, #0x70
10284d010:	ldp	q16, q17, [x3]
10284d014:	stp	q16, q17, [x0]
10284d018:	ldp	q16, q17, [x3, #0x20]
10284d01c:	stp	q16, q17, [x0, #0x20]
10284d020:	ldp	q16, q17, [x3, #0x40]
10284d024:	stp	q16, q17, [x0, #0x40]
10284d028:	ldp	q16, q17, [x3, #0x60]
10284d02c:	stp	q16, q17, [x0, #0x60]
10284d030:	ldr	q16, [x3, #0x80]
10284d034:	str	q16, [x0, #0x80]
10284d038:	ldr	x25, [x3, #0x90]
10284d03c:	str	x25, [x0, #0x90]
10284d040:	adrp	x3, 26473 ; 0x108fb6000
10284d044:	add	x3, x3, #0x2c8
10284d048:	ldr	x4, [sp, #0x50]
10284d04c:	stp	x3, x4, [x0, #0xa8]
10284d050:	ldr	x3, [sp, #0x58]
10284d054:	ldr	x4, [sp, #0x1d0]
10284d058:	stp	x3, x4, [x0, #0xb8]
10284d05c:	ldr	x3, [sp, #0x1f8]
10284d060:	str	x3, [x0, #0xc8]
10284d064:	adrp	x3, 26453 ; 0x108fa2000
10284d068:	add	x3, x3, #0xa98
10284d06c:	ldr	x4, [sp, #0x1c0]
10284d070:	stp	x3, x4, [x0, #0x98]
10284d074:	ldp	x4, x3, [sp, #0x1b0]
10284d078:	stp	x3, x4, [x0, #0xf0]
10284d07c:	ldr	x3, [sp, #0x1a8]
10284d080:	str	x3, [x0, #0x100]
10284d084:	adrp	x3, 2939 ; 0x1033c8000
10284d088:	add	x3, x3, #0xdc3
10284d08c:	orr	x4, xzr, #0x10
10284d090:	stp	x3, x4, [x0, #0x118]
10284d094:	ldr	x1, [sp, #0x210]
10284d098:	cbz	x1, 0x10284d0f8
10284d09c:	orr	x0, xzr, #0x18
10284d0a0:	adrp	x1, 24581 ; 0x108852000
10284d0a4:	add	x1, x1, #0x7c0
10284d0a8:	orr	x2, xzr, #0x1
10284d0ac:	bl	0x100022040
10284d0b0:	adrp	x3, 13 ; 0x10285a000
10284d0b4:	add	x3, x3, #0xfe0
10284d0b8:	str	x3, [x0]
10284d0bc:	adrp	x27, 39525 ; 0x10c2b2000
10284d0c0:	ldr	w3, [x27, #0x360]
10284d0c4:	cbnz	w3, 0x10284d0d4
10284d0c8:	ldr	x3, [sp, #0x60]
10284d0cc:	ldr	x5, [sp, #0x210]
10284d0d0:	b	0x10284d0ec
10284d0d4:	ldr	x3, [sp, #0x60]
10284d0d8:	ldr	x4, [x3, #0xd0]
10284d0dc:	bl	0x100091e00
10284d0e0:	ldr	x5, [sp, #0x210]
10284d0e4:	stp	x5, x3, [x25]
10284d0e8:	stp	x0, x4, [x25, #0x10]
10284d0ec:	stp	x5, x3, [x0, #0x8]
10284d0f0:	str	x0, [x3, #0xd0]
10284d0f4:	mov	x0, x3
10284d0f8:	ldr	x1, [sp, #0x208]
10284d0fc:	cbz	x1, 0x10284d124
10284d100:	bl	0x102855bf0
10284d104:	ldr	x26, [sp, #0x208]
10284d108:	ldr	x2, [x26]
10284d10c:	ldr	x3, [sp, #0x60]
10284d110:	mov	x4, x2
10284d114:	adrp	x2, 26495 ; 0x108fcc000
10284d118:	add	x2, x2, #0xc58
10284d11c:	blr	x4
10284d120:	ldr	x0, [sp, #0x60]
10284d124:	mov	x1, xzr
10284d128:	mov	x2, xzr
10284d12c:	ldp	x29, x30, [sp, #-0x8]
10284d130:	add	sp, sp, #0x1e0
10284d134:	ret
10284d138:	mov	x0, xzr
10284d13c:	ldp	x29, x30, [sp, #-0x8]
10284d140:	add	sp, sp, #0x1e0
10284d144:	ret
10284d148:	mov	x0, xzr
10284d14c:	ldp	x29, x30, [sp, #-0x8]
10284d150:	add	sp, sp, #0x1e0
10284d154:	ret
10284d158:	orr	x0, xzr, #0x1
10284d15c:	adrp	x1, 3179 ; 0x1034b8000
10284d160:	add	x1, x1, #0x638
10284d164:	mov	x2, #0x22
10284d168:	bl	0x1009658e0
10284d16c:	mov	x2, x1
10284d170:	mov	x1, x0
10284d174:	mov	x0, xzr
10284d178:	ldp	x29, x30, [sp, #-0x8]
10284d17c:	add	sp, sp, #0x1e0
10284d180:	ret
10284d184:	stp	x0, x1, [sp, #0x8]
10284d188:	stp	x2, x3, [sp, #0x18]
10284d18c:	stp	x4, x5, [sp, #0x28]
10284d190:	mov	x3, x30
10284d194:	bl	0x10008fe50
10284d198:	ldp	x0, x1, [sp, #0x8]
10284d19c:	ldp	x2, x3, [sp, #0x18]
10284d1a0:	ldp	x4, x5, [sp, #0x28]
10284d1a4:	b	0x10284cd10
10284d1a8:	udf	#0x0
10284d1ac:	udf	#0x0

# ====== 0x10284d1b0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).checkEnabled ======
10284d1b0:	ldr	x16, [x28, #0x10]
10284d1b4:	cmp	sp, x16
10284d1b8:	b.ls	0x10284d228
10284d1bc:	str	x30, [sp, #-0x40]!
10284d1c0:	stur	x29, [sp, #-0x8]
10284d1c4:	sub	x29, sp, #0x8
10284d1c8:	stp	x1, x2, [sp, #0x50]
10284d1cc:	ldr	x26, [x0, #0xc0]
10284d1d0:	cbz	x26, 0x10284d1e8
10284d1d4:	ldr	x3, [x26]
10284d1d8:	mov	x0, x1
10284d1dc:	mov	x1, x2
10284d1e0:	blr	x3
10284d1e4:	tbz	w0, #0x0, 0x10284d1fc
10284d1e8:	mov	x0, xzr
10284d1ec:	mov	x1, xzr
10284d1f0:	ldur	x29, [sp, #-0x8]
10284d1f4:	ldr	x30, [sp], #0x40
10284d1f8:	ret
10284d1fc:	adrp	x27, 39186 ; 0x10c15f000
10284d200:	add	x27, x27, #0xca0
10284d204:	ldp	x1, x2, [x27]
10284d208:	orr	x0, xzr, #0x1
10284d20c:	adrp	x3, 3312 ; 0x10353d000
10284d210:	add	x3, x3, #0x5d
10284d214:	mov	x4, #0x3d
10284d218:	bl	0x100965df0
10284d21c:	ldur	x29, [sp, #-0x8]
10284d220:	ldr	x30, [sp], #0x40
10284d224:	ret
10284d228:	stp	x0, x1, [sp, #0x8]
10284d22c:	str	x2, [sp, #0x18]
10284d230:	mov	x3, x30
10284d234:	bl	0x10008fe50
10284d238:	ldp	x0, x1, [sp, #0x8]
10284d23c:	ldr	x2, [sp, #0x18]
10284d240:	b	0x10284d1b0
10284d244:	udf	#0x0
10284d248:	udf	#0x0
10284d24c:	udf	#0x0

# ====== 0x10284d250  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).TaskServiceClient ======
10284d250:	ldp	x2, x3, [x0, #0xa8]
10284d254:	adrp	x4, 26473 ; 0x108fb6000
10284d258:	add	x4, x4, #0x2c8
10284d25c:	cmp	x2, x4
10284d260:	b.ne	0x10284d26c
10284d264:	ldp	x0, x1, [x3]
10284d268:	ret
10284d26c:	mov	x0, xzr
10284d270:	mov	x1, xzr
10284d274:	ret
10284d278:	udf	#0x0
10284d27c:	udf	#0x0

# ====== 0x10284d280  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).Close ======
10284d280:	ldr	x16, [x28, #0x10]
10284d284:	sub	x17, sp, #0x30
10284d288:	cmp	x17, x16
10284d28c:	b.ls	0x10284d358
10284d290:	str	x30, [sp, #-0xb0]!
10284d294:	stur	x29, [sp, #-0x8]
10284d298:	sub	x29, sp, #0x8
10284d29c:	str	x0, [sp, #0xb8]
10284d2a0:	ldrsb	x27, [x0]
10284d2a4:	add	x0, x0, #0xd8
10284d2a8:	str	x0, [sp, #0xa0]
10284d2ac:	bl	0x10009c2b0
10284d2b0:	ldr	x1, [sp, #0xb8]
10284d2b4:	ldr	x1, [x1, #0xf0]
10284d2b8:	add	x2, sp, #0x40
10284d2bc:	stp	xzr, xzr, [x2]
10284d2c0:	stp	xzr, xzr, [x2, #0x10]
10284d2c4:	stp	xzr, xzr, [x2, #0x20]
10284d2c8:	stp	xzr, xzr, [x2, #0x30]
10284d2cc:	stp	xzr, xzr, [x2, #0x40]
10284d2d0:	stp	xzr, xzr, [x2, #0x50]
10284d2d4:	adrp	x0, 22792 ; 0x108155000
10284d2d8:	add	x0, x0, #0x4f8
10284d2dc:	bl	0x100025010
10284d2e0:	b	0x10284d314
10284d2e4:	ldp	x1, x3, [x1]
10284d2e8:	stp	x3, x1, [sp, #0x30]
10284d2ec:	ldr	x0, [x2]
10284d2f0:	bl	0x102857da0
10284d2f4:	ldr	x1, [sp, #0xb8]
10284d2f8:	ldr	x1, [x1, #0xf0]
10284d2fc:	adrp	x0, 22792 ; 0x108155000
10284d300:	add	x0, x0, #0x4f8
10284d304:	ldp	x3, x2, [sp, #0x30]
10284d308:	bl	0x10000b1f0
10284d30c:	add	x0, sp, #0x40
10284d310:	bl	0x100025080
10284d314:	ldp	x1, x2, [sp, #0x40]
10284d318:	cbnz	x1, 0x10284d2e4
10284d31c:	ldr	x0, [sp, #0xa0]
10284d320:	bl	0x10009c510
10284d324:	ldr	x1, [sp, #0xb8]
10284d328:	ldp	x1, x0, [x1, #0xa8]
10284d32c:	cbz	x1, 0x10284d344
10284d330:	ldr	x1, [x1, #0x18]
10284d334:	blr	x1
10284d338:	ldur	x29, [sp, #-0x8]
10284d33c:	ldr	x30, [sp], #0xb0
10284d340:	ret
10284d344:	mov	x0, xzr
10284d348:	mov	x1, xzr
10284d34c:	ldur	x29, [sp, #-0x8]
10284d350:	ldr	x30, [sp], #0xb0
10284d354:	ret
10284d358:	str	x0, [sp, #0x8]
10284d35c:	mov	x3, x30
10284d360:	bl	0x10008fe50
10284d364:	ldr	x0, [sp, #0x8]
10284d368:	b	0x10284d280
10284d36c:	udf	#0x0

# ====== 0x10284d370  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).Type ======
10284d370:	adrp	x0, 2958 ; 0x1033db000
10284d374:	add	x0, x0, #0xb2b
10284d378:	mov	x1, #0x11
10284d37c:	ret

# ====== 0x10284d380  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).SetSummariesStore ======
10284d380:	ldr	x16, [x28, #0x10]
10284d384:	cmp	sp, x16
10284d388:	b.ls	0x10284d42c
10284d38c:	str	x30, [sp, #-0x40]!
10284d390:	stur	x29, [sp, #-0x8]
10284d394:	sub	x29, sp, #0x8
10284d398:	str	xzr, [sp, #0x30]
10284d39c:	stp	x0, x1, [sp, #0x48]
10284d3a0:	str	x2, [sp, #0x58]
10284d3a4:	strb	wzr, [sp, #0x17]
10284d3a8:	ldrsb	x27, [x0]
10284d3ac:	add	x0, x0, #0xd8
10284d3b0:	str	x0, [sp, #0x18]
10284d3b4:	bl	0x10009c2b0
10284d3b8:	adrp	x1, 14 ; 0x10285b000
10284d3bc:	add	x1, x1, #0x30
10284d3c0:	ldr	x2, [sp, #0x18]
10284d3c4:	stp	x1, x2, [sp, #0x20]
10284d3c8:	add	x1, sp, #0x20
10284d3cc:	str	x1, [sp, #0x30]
10284d3d0:	ldp	x2, x1, [sp, #0x48]
10284d3d4:	str	x1, [x2, #0x108]
10284d3d8:	adrp	x27, 39525 ; 0x10c2b2000
10284d3dc:	ldr	w1, [x27, #0x360]
10284d3e0:	cbnz	w1, 0x10284d3ec
10284d3e4:	ldr	x1, [sp, #0x58]
10284d3e8:	b	0x10284d3fc
10284d3ec:	ldr	x0, [x2, #0x110]
10284d3f0:	bl	0x100091de0
10284d3f4:	ldr	x1, [sp, #0x58]
10284d3f8:	stp	x1, x0, [x25]
10284d3fc:	str	x1, [x2, #0x110]
10284d400:	strb	wzr, [sp, #0x17]
10284d404:	ldr	x26, [sp, #0x30]
10284d408:	ldr	x0, [x26]
10284d40c:	blr	x0
10284d410:	ldur	x29, [sp, #-0x8]
10284d414:	ldr	x30, [sp], #0x40
10284d418:	ret
10284d41c:	bl	0x10004cdc0
10284d420:	ldur	x29, [sp, #-0x8]
10284d424:	ldr	x30, [sp], #0x40
10284d428:	ret
10284d42c:	stp	x0, x1, [sp, #0x8]
10284d430:	str	x2, [sp, #0x18]
10284d434:	mov	x3, x30
10284d438:	bl	0x10008fe50
10284d43c:	ldp	x0, x1, [sp, #0x8]
10284d440:	ldr	x2, [sp, #0x18]
10284d444:	b	0x10284d380
10284d448:	udf	#0x0
10284d44c:	udf	#0x0

# ====== 0x10284d450  google3/third_party/jetski/enterprise/enterprise.taskPrompt ======
10284d450:	nop
10284d454:	cbz	x0, 0x10284d460
10284d458:	ldr	x2, [x0, #0x78]
10284d45c:	b	0x10284d464
10284d460:	mov	x2, xzr
10284d464:	cbz	x2, 0x10284d494
10284d468:	cbz	x0, 0x10284d474
10284d46c:	ldr	x2, [x0, #0x78]
10284d470:	b	0x10284d478
10284d474:	mov	x2, xzr
10284d478:	cbz	x2, 0x10284d484
10284d47c:	ldp	x2, x3, [x2, #0x8]
10284d480:	b	0x10284d48c
10284d484:	mov	x3, xzr
10284d488:	mov	x2, xzr
10284d48c:	mov	x1, xzr
10284d490:	b	0x10284d4a4
10284d494:	mov	x0, xzr
10284d498:	mov	x1, xzr
10284d49c:	ret
10284d4a0:	add	x1, x1, #0x1
10284d4a4:	cmp	x1, x3
10284d4a8:	b.ge	0x10284d50c
10284d4ac:	ldr	x4, [x2, x1, lsl #3]
10284d4b0:	cbz	x4, 0x10284d4d8
10284d4b4:	ldp	x4, x5, [x4, #0x10]
10284d4b8:	adrp	x6, 26371 ; 0x108f50000
10284d4bc:	add	x6, x6, #0x3e8
10284d4c0:	cmp	x4, x6
10284d4c4:	b.eq	0x10284d4cc
10284d4c8:	mov	x5, xzr
10284d4cc:	b.ne	0x10284d4e0
10284d4d0:	ldr	x4, [x5]
10284d4d4:	b	0x10284d4e4
10284d4d8:	adrp	x6, 26371 ; 0x108f50000
10284d4dc:	add	x6, x6, #0x3e8
10284d4e0:	mov	x4, xzr
10284d4e4:	cbz	x4, 0x10284d4a0
10284d4e8:	ldr	x4, [x4, #0x18]
10284d4ec:	cbz	x4, 0x10284d4f8
10284d4f0:	ldp	x4, x5, [x4]
10284d4f4:	b	0x10284d500
10284d4f8:	mov	x5, xzr
10284d4fc:	mov	x4, xzr
10284d500:	mov	x0, x1
10284d504:	mov	x1, xzr
10284d508:	b	0x10284d51c
10284d50c:	mov	x0, xzr
10284d510:	mov	x1, xzr
10284d514:	ret
10284d518:	add	x1, x1, #0x1
10284d51c:	cmp	x1, x5
10284d520:	b.ge	0x10284d5ac
10284d524:	ldr	x7, [x4, x1, lsl #3]
10284d528:	cbz	x7, 0x10284d550
10284d52c:	ldp	x7, x8, [x7, #0x10]
10284d530:	adrp	x9, 26371 ; 0x108f50000
10284d534:	add	x9, x9, #0x408
10284d538:	cmp	x7, x9
10284d53c:	b.eq	0x10284d544
10284d540:	mov	x8, xzr
10284d544:	b.ne	0x10284d558
10284d548:	ldr	x7, [x8]
10284d54c:	b	0x10284d55c
10284d550:	adrp	x9, 26371 ; 0x108f50000
10284d554:	add	x9, x9, #0x408
10284d558:	mov	x7, xzr
10284d55c:	cbz	x7, 0x10284d578
10284d560:	ldr	x8, [x7, #0x10]
10284d564:	cbz	x8, 0x10284d570
10284d568:	ldr	x8, [x8, #0x8]
10284d56c:	b	0x10284d57c
10284d570:	mov	x8, xzr
10284d574:	b	0x10284d57c
10284d578:	mov	x8, xzr
10284d57c:	cbz	x8, 0x10284d518
10284d580:	cbz	x7, 0x10284d5a0
10284d584:	ldr	x2, [x7, #0x10]
10284d588:	cbz	x2, 0x10284d594
10284d58c:	ldp	x0, x1, [x2]
10284d590:	b	0x10284d5a8
10284d594:	mov	x1, xzr
10284d598:	mov	x0, xzr
10284d59c:	b	0x10284d5a8
10284d5a0:	mov	x1, xzr
10284d5a4:	mov	x0, xzr
10284d5a8:	ret
10284d5ac:	mov	x1, x0
10284d5b0:	b	0x10284d4a0
10284d5b4:	udf	#0x0
10284d5b8:	udf	#0x0
10284d5bc:	udf	#0x0

# ====== 0x10284d5c0  google3/third_party/jetski/enterprise/enterprise.TaskToConversationID ======
10284d5c0:	ldr	x16, [x28, #0x10]
10284d5c4:	cmp	sp, x16
10284d5c8:	b.ls	0x10284d670
10284d5cc:	str	x30, [sp, #-0x40]!
10284d5d0:	stur	x29, [sp, #-0x8]
10284d5d4:	sub	x29, sp, #0x8
10284d5d8:	str	x0, [sp, #0x48]
10284d5dc:	cbz	x0, 0x10284d5e8
10284d5e0:	ldp	x2, x1, [x0, #0x18]
10284d5e4:	b	0x10284d5f0
10284d5e8:	mov	x1, xzr
10284d5ec:	mov	x2, xzr
10284d5f0:	stp	x1, x2, [sp, #0x28]
10284d5f4:	mov	x0, x2
10284d5f8:	bl	0x10096aef0
10284d5fc:	cbz	x0, 0x10284d660
10284d600:	ldr	x0, [sp, #0x48]
10284d604:	cbz	x0, 0x10284d610
10284d608:	ldp	x2, x1, [x0, #0x8]
10284d60c:	b	0x10284d618
10284d610:	mov	x1, xzr
10284d614:	mov	x2, xzr
10284d618:	mov	x0, x2
10284d61c:	bl	0x102851e30
10284d620:	cbnz	x8, 0x10284d628
10284d624:	cbnz	x7, 0x10284d64c
10284d628:	ldr	x0, [sp, #0x48]
10284d62c:	cbz	x0, 0x10284d638
10284d630:	ldp	x0, x1, [x0, #0x8]
10284d634:	b	0x10284d640
10284d638:	mov	x1, xzr
10284d63c:	mov	x0, xzr
10284d640:	ldur	x29, [sp, #-0x8]
10284d644:	ldr	x30, [sp], #0x40
10284d648:	ret
10284d64c:	mov	x0, x6
10284d650:	mov	x1, x7
10284d654:	ldur	x29, [sp, #-0x8]
10284d658:	ldr	x30, [sp], #0x40
10284d65c:	ret
10284d660:	ldp	x1, x0, [sp, #0x28]
10284d664:	ldur	x29, [sp, #-0x8]
10284d668:	ldr	x30, [sp], #0x40
10284d66c:	ret
10284d670:	str	x0, [sp, #0x8]
10284d674:	mov	x3, x30
10284d678:	bl	0x10008fe50
10284d67c:	ldr	x0, [sp, #0x8]
10284d680:	b	0x10284d5c0
10284d684:	udf	#0x0
10284d688:	udf	#0x0
10284d68c:	udf	#0x0

# ====== 0x10284d690  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).deriveSummaryTextLocked ======
10284d690:	ldr	x16, [x28, #0x10]
10284d694:	cmp	sp, x16
10284d698:	b.ls	0x10284d890
10284d69c:	str	x30, [sp, #-0x60]!
10284d6a0:	stur	x29, [sp, #-0x8]
10284d6a4:	sub	x29, sp, #0x8
10284d6a8:	str	x2, [sp, #0x78]
10284d6ac:	cbz	x1, 0x10284d6b8
10284d6b0:	ldp	x4, x5, [x1, #0x28]
10284d6b4:	b	0x10284d6c0
10284d6b8:	mov	x5, xzr
10284d6bc:	mov	x4, xzr
10284d6c0:	cbnz	x5, 0x10284d874
10284d6c4:	cbz	x1, 0x10284d6d0
10284d6c8:	ldp	x4, x5, [x1, #0x18]
10284d6cc:	b	0x10284d6d8
10284d6d0:	mov	x5, xzr
10284d6d4:	mov	x4, xzr
10284d6d8:	stp	x0, x1, [sp, #0x68]
10284d6dc:	stp	x2, x3, [sp, #0x78]
10284d6e0:	cbz	x5, 0x10284d704
10284d6e4:	str	x5, [sp, #0x40]
10284d6e8:	str	x4, [sp, #0x50]
10284d6ec:	mov	x0, x4
10284d6f0:	mov	x1, x5
10284d6f4:	bl	0x10096aef0
10284d6f8:	cbnz	x0, 0x10284d860
10284d6fc:	ldp	x0, x1, [sp, #0x68]
10284d700:	ldp	x2, x3, [sp, #0x78]
10284d704:	ldp	x4, x5, [x0, #0x108]
10284d708:	cbz	x4, 0x10284d7a8
10284d70c:	ldr	x4, [x4, #0x20]
10284d710:	mov	x0, x5
10284d714:	mov	x1, x2
10284d718:	mov	x2, x3
10284d71c:	blr	x4
10284d720:	cbz	x0, 0x10284d72c
10284d724:	ldp	x0, x1, [x0, #0x8]
10284d728:	b	0x10284d734
10284d72c:	mov	x1, xzr
10284d730:	mov	x0, xzr
10284d734:	cbnz	x1, 0x10284d740
10284d738:	mov	x2, xzr
10284d73c:	b	0x10284d75c
10284d740:	str	x1, [sp, #0x38]
10284d744:	str	x0, [sp, #0x48]
10284d748:	bl	0x10096aef0
10284d74c:	cmp	x0, #0x0
10284d750:	cset	x2, ne
10284d754:	ldr	x0, [sp, #0x48]
10284d758:	ldr	x1, [sp, #0x38]
10284d75c:	tbz	w2, #0x0, 0x10284d7a4
10284d760:	nop
10284d764:	cmp	x1, #0x5
10284d768:	b.lt	0x10284d798
10284d76c:	ldrsw	x2, [x0]
10284d770:	ldrsb	x3, [x0, #0x4]
10284d774:	ubfx	x3, x3, #0, #8
10284d778:	mov	x4, #0x6843
10284d77c:	movk	x4, #0x7461, lsl #16
10284d780:	cmp	w2, w4
10284d784:	cset	x2, eq
10284d788:	cmp	w3, #0x20
10284d78c:	cset	x3, eq
10284d790:	and	x2, x2, x3
10284d794:	tbnz	w2, #0x0, 0x10284d7a4
10284d798:	ldur	x29, [sp, #-0x8]
10284d79c:	ldr	x30, [sp], #0x60
10284d7a0:	ret
10284d7a4:	ldr	x1, [sp, #0x70]
10284d7a8:	mov	x0, x1
10284d7ac:	bl	0x10284d450
10284d7b0:	cbnz	x1, 0x10284d850
10284d7b4:	ldr	x4, [sp, #0x68]
10284d7b8:	ldr	x1, [x4, #0xf0]
10284d7bc:	adrp	x0, 22792 ; 0x108155000
10284d7c0:	add	x0, x0, #0x4f8
10284d7c4:	ldp	x2, x3, [sp, #0x78]
10284d7c8:	bl	0x10000a840
10284d7cc:	ldr	x0, [x0]
10284d7d0:	cbz	x0, 0x10284d7dc
10284d7d4:	bl	0x1028585d0
10284d7d8:	cbnz	x1, 0x10284d840
10284d7dc:	ldp	x0, x1, [sp, #0x78]
10284d7e0:	bl	0x10096aef0
10284d7e4:	cbnz	x0, 0x10284d81c
10284d7e8:	ldr	x5, [sp, #0x80]
10284d7ec:	cmp	x5, #0x8
10284d7f0:	b.lo	0x10284d888
10284d7f4:	mov	x0, xzr
10284d7f8:	adrp	x1, 2703 ; 0x1032dc000
10284d7fc:	add	x1, x1, #0x73c
10284d800:	mov	x2, #0x5
10284d804:	ldr	x3, [sp, #0x78]
10284d808:	orr	x4, xzr, #0x8
10284d80c:	bl	0x10006bdb0
10284d810:	ldur	x29, [sp, #-0x8]
10284d814:	ldr	x30, [sp], #0x60
10284d818:	ret
10284d81c:	mov	x0, xzr
10284d820:	adrp	x1, 2703 ; 0x1032dc000
10284d824:	add	x1, x1, #0x741
10284d828:	mov	x2, #0x5
10284d82c:	ldp	x3, x4, [sp, #0x78]
10284d830:	bl	0x10006bdb0
10284d834:	ldur	x29, [sp, #-0x8]
10284d838:	ldr	x30, [sp], #0x60
10284d83c:	ret
10284d840:	bl	0x102859a80
10284d844:	ldur	x29, [sp, #-0x8]
10284d848:	ldr	x30, [sp], #0x60
10284d84c:	ret
10284d850:	bl	0x102859a80
10284d854:	ldur	x29, [sp, #-0x8]
10284d858:	ldr	x30, [sp], #0x60
10284d85c:	ret
10284d860:	ldr	x0, [sp, #0x50]
10284d864:	ldr	x1, [sp, #0x40]
10284d868:	ldur	x29, [sp, #-0x8]
10284d86c:	ldr	x30, [sp], #0x60
10284d870:	ret
10284d874:	mov	x0, x4
10284d878:	mov	x1, x5
10284d87c:	ldur	x29, [sp, #-0x8]
10284d880:	ldr	x30, [sp], #0x60
10284d884:	ret
10284d888:	bl	0x1000920b0
10284d88c:	nop
10284d890:	stp	x0, x1, [sp, #0x8]
10284d894:	stp	x2, x3, [sp, #0x18]
10284d898:	mov	x3, x30
10284d89c:	bl	0x10008fe50
10284d8a0:	ldp	x0, x1, [sp, #0x8]
10284d8a4:	ldp	x2, x3, [sp, #0x18]
10284d8a8:	b	0x10284d690
10284d8ac:	udf	#0x0

# ====== 0x10284d8b0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).buildSummaryLocked ======
10284d8b0:	ldr	x16, [x28, #0x10]
10284d8b4:	cmp	sp, x16
10284d8b8:	b.ls	0x10284da38
10284d8bc:	str	x30, [sp, #-0x60]!
10284d8c0:	stur	x29, [sp, #-0x8]
10284d8c4:	sub	x29, sp, #0x8
10284d8c8:	stp	x0, x1, [sp, #0x68]
10284d8cc:	stp	x2, x3, [sp, #0x78]
10284d8d0:	bl	0x10284d690
10284d8d4:	str	x0, [sp, #0x40]
10284d8d8:	str	x1, [sp, #0x28]
10284d8dc:	ldr	x2, [sp, #0x70]
10284d8e0:	cbz	x2, 0x10284d8ec
10284d8e4:	ldr	x2, [x2, #0x98]
10284d8e8:	b	0x10284d8f0
10284d8ec:	mov	x2, xzr
10284d8f0:	str	x2, [sp, #0x38]
10284d8f4:	adrp	x0, 26263 ; 0x108ee4000
10284d8f8:	add	x0, x0, #0xab0
10284d8fc:	bl	0x100021410
10284d900:	ldr	x2, [sp, #0x80]
10284d904:	str	x2, [x0, #0x30]
10284d908:	adrp	x27, 39525 ; 0x10c2b2000
10284d90c:	ldr	w1, [x27, #0x360]
10284d910:	cbnz	w1, 0x10284d920
10284d914:	ldr	x1, [sp, #0x78]
10284d918:	ldp	x4, x3, [sp, #0x38]
10284d91c:	b	0x10284d938
10284d920:	bl	0x100091df0
10284d924:	ldr	x1, [sp, #0x78]
10284d928:	ldr	x3, [sp, #0x40]
10284d92c:	stp	x1, x3, [x25]
10284d930:	ldr	x4, [sp, #0x38]
10284d934:	str	x4, [x25, #0x10]
10284d938:	str	x0, [sp, #0x48]
10284d93c:	ldr	x5, [sp, #0x28]
10284d940:	stp	x3, x5, [x0, #0x8]
10284d944:	stp	x4, x1, [x0, #0x20]
10284d948:	orr	x3, xzr, #0x1
10284d94c:	strb	w3, [x0, #0xe2]
10284d950:	ldr	x3, [sp, #0x68]
10284d954:	ldp	x4, x5, [x3, #0x118]
10284d958:	ldp	x3, x6, [x3, #0x108]
10284d95c:	cbz	x3, 0x10284d9d4
10284d960:	str	x5, [sp, #0x30]
10284d964:	str	x4, [sp, #0x50]
10284d968:	ldr	x3, [x3, #0x20]
10284d96c:	mov	x0, x6
10284d970:	blr	x3
10284d974:	cbz	x0, 0x10284d980
10284d978:	ldr	x1, [x0, #0xa0]
10284d97c:	b	0x10284d984
10284d980:	mov	x1, xzr
10284d984:	cbz	x1, 0x10284d990
10284d988:	ldr	x1, [x1, #0xc0]
10284d98c:	b	0x10284d994
10284d990:	mov	x1, xzr
10284d994:	cbz	x1, 0x10284d9c0
10284d998:	cbz	x0, 0x10284d9a4
10284d99c:	ldr	x1, [x0, #0xa0]
10284d9a0:	b	0x10284d9a8
10284d9a4:	mov	x1, xzr
10284d9a8:	cbz	x1, 0x10284d9b4
10284d9ac:	ldp	x1, x2, [x1, #0xb8]
10284d9b0:	b	0x10284d9c8
10284d9b4:	mov	x2, xzr
10284d9b8:	mov	x1, xzr
10284d9bc:	b	0x10284d9c8
10284d9c0:	ldr	x2, [sp, #0x30]
10284d9c4:	ldr	x1, [sp, #0x50]
10284d9c8:	ldr	x0, [sp, #0x48]
10284d9cc:	mov	x5, x2
10284d9d0:	mov	x4, x1
10284d9d4:	cbz	x5, 0x10284da2c
10284d9d8:	str	x4, [sp, #0x50]
10284d9dc:	str	x5, [sp, #0x30]
10284d9e0:	adrp	x0, 26219 ; 0x108eb8000
10284d9e4:	add	x0, x0, #0x1d0
10284d9e8:	bl	0x100021410
10284d9ec:	ldr	x1, [sp, #0x30]
10284d9f0:	str	x1, [x0, #0xc0]
10284d9f4:	adrp	x27, 39525 ; 0x10c2b2000
10284d9f8:	ldr	w1, [x27, #0x360]
10284d9fc:	cbnz	w1, 0x10284da08
10284da00:	ldp	x1, x3, [sp, #0x48]
10284da04:	b	0x10284da20
10284da08:	ldr	x1, [sp, #0x48]
10284da0c:	ldr	x2, [x1, #0xa0]
10284da10:	bl	0x100091df0
10284da14:	ldr	x3, [sp, #0x50]
10284da18:	stp	x3, x0, [x25]
10284da1c:	str	x2, [x25, #0x10]
10284da20:	str	x3, [x0, #0xb8]
10284da24:	str	x0, [x1, #0xa0]
10284da28:	mov	x0, x1
10284da2c:	ldur	x29, [sp, #-0x8]
10284da30:	ldr	x30, [sp], #0x60
10284da34:	ret
10284da38:	stp	x0, x1, [sp, #0x8]
10284da3c:	stp	x2, x3, [sp, #0x18]
10284da40:	mov	x3, x30
10284da44:	bl	0x10008fe50
10284da48:	ldp	x0, x1, [sp, #0x8]
10284da4c:	ldp	x2, x3, [sp, #0x18]
10284da50:	b	0x10284d8b0
10284da54:	udf	#0x0
10284da58:	udf	#0x0
10284da5c:	udf	#0x0

# ====== 0x10284da60  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).indexTasks ======
10284da60:	ldr	x16, [x28, #0x10]
10284da64:	cmp	sp, x16
10284da68:	b.ls	0x10284dad8
10284da6c:	str	x30, [sp, #-0x50]!
10284da70:	stur	x29, [sp, #-0x8]
10284da74:	sub	x29, sp, #0x8
10284da78:	str	x1, [sp, #0x60]
10284da7c:	str	x3, [sp, #0x70]
10284da80:	str	x0, [sp, #0x58]
10284da84:	bl	0x10284db00
10284da88:	ldr	x6, [sp, #0x58]
10284da8c:	ldr	x7, [x6, #0xd0]
10284da90:	cbz	x7, 0x10284da98
10284da94:	b	0x10284dacc
10284da98:	ldur	x29, [sp, #-0x8]
10284da9c:	ldr	x30, [sp], #0x50
10284daa0:	ret
10284daa4:	stp	x1, x0, [sp, #0x38]
10284daa8:	ldp	x0, x1, [x0]
10284daac:	ldr	x26, [x6, #0xd0]
10284dab0:	ldr	x2, [x26]
10284dab4:	blr	x2
10284dab8:	ldr	x2, [sp, #0x40]
10284dabc:	add	x0, x2, #0x10
10284dac0:	ldr	x2, [sp, #0x38]
10284dac4:	sub	x1, x2, #0x1
10284dac8:	ldr	x6, [sp, #0x58]
10284dacc:	cmp	x1, #0x0
10284dad0:	b.gt	0x10284daa4
10284dad4:	b	0x10284da98
10284dad8:	stp	x0, x1, [sp, #0x8]
10284dadc:	stp	x2, x3, [sp, #0x18]
10284dae0:	stp	x4, x5, [sp, #0x28]
10284dae4:	mov	x3, x30
10284dae8:	bl	0x10008fe50
10284daec:	ldp	x0, x1, [sp, #0x8]
10284daf0:	ldp	x2, x3, [sp, #0x18]
10284daf4:	ldp	x4, x5, [sp, #0x28]
10284daf8:	b	0x10284da60
10284dafc:	udf	#0x0

# ====== 0x10284db00  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).mapTasks ======
10284db00:	ldr	x16, [x28, #0x10]
10284db04:	sub	x17, sp, #0xb0
10284db08:	cmp	x17, x16
10284db0c:	b.ls	0x10284dfd0
10284db10:	sub	x20, sp, #0x130
10284db14:	stp	x29, x30, [x20, #-0x8]
10284db18:	mov	sp, x20
10284db1c:	sub	x29, sp, #0x8
10284db20:	str	xzr, [sp, #0x120]
10284db24:	str	x0, [sp, #0x138]
10284db28:	stp	x3, x4, [sp, #0x150]
10284db2c:	stp	x1, x2, [sp, #0x140]
10284db30:	strb	wzr, [sp, #0x5f]
10284db34:	stp	xzr, xzr, [sp, #0xa8]
10284db38:	str	xzr, [sp, #0xb8]
10284db3c:	ldrsb	x27, [x0]
10284db40:	add	x0, x0, #0xd8
10284db44:	str	x0, [sp, #0xe8]
10284db48:	bl	0x10009c2b0
10284db4c:	adrp	x1, 14 ; 0x10285b000
10284db50:	add	x1, x1, #0x70
10284db54:	ldr	x2, [sp, #0xe8]
10284db58:	stp	x1, x2, [sp, #0x110]
10284db5c:	add	x1, sp, #0x110
10284db60:	str	x1, [sp, #0x120]
10284db64:	orr	x1, xzr, #0x1
10284db68:	strb	w1, [sp, #0x5f]
10284db6c:	ldr	x0, [sp, #0x138]
10284db70:	ldr	x1, [x0, #0x28]
10284db74:	cbnz	x1, 0x10284db84
10284db78:	mov	x1, xzr
10284db7c:	mov	x2, xzr
10284db80:	b	0x10284db8c
10284db84:	bl	0x10284c1d0
10284db88:	mov	x2, x0
10284db8c:	ldr	x3, [sp, #0x148]
10284db90:	cmp	x3, x1
10284db94:	b.ne	0x10284dc38
10284db98:	ldr	x0, [sp, #0x140]
10284db9c:	mov	x3, x1
10284dba0:	mov	x1, x2
10284dba4:	mov	x2, x3
10284dba8:	bl	0x10000c320
10284dbac:	tbz	w0, #0x0, 0x10284dc38
10284dbb0:	ldr	x4, [sp, #0x138]
10284dbb4:	ldr	x5, [x4, #0xf8]
10284dbb8:	cbnz	x5, 0x10284dbe8
10284dbbc:	bl	0x1000876c0
10284dbc0:	adrp	x27, 39525 ; 0x10c2b2000
10284dbc4:	ldr	w1, [x27, #0x360]
10284dbc8:	cbnz	w1, 0x10284dbd4
10284dbcc:	ldr	x4, [sp, #0x138]
10284dbd0:	b	0x10284dbe4
10284dbd4:	ldr	x4, [sp, #0x138]
10284dbd8:	ldr	x5, [x4, #0xf8]
10284dbdc:	bl	0x100091de0
10284dbe0:	stp	x0, x5, [x25]
10284dbe4:	str	x0, [x4, #0xf8]
10284dbe8:	ldr	x5, [x4, #0x100]
10284dbec:	cbnz	x5, 0x10284dc1c
10284dbf0:	bl	0x1000876c0
10284dbf4:	adrp	x27, 39525 ; 0x10c2b2000
10284dbf8:	ldr	w1, [x27, #0x360]
10284dbfc:	cbnz	w1, 0x10284dc08
10284dc00:	ldr	x4, [sp, #0x138]
10284dc04:	b	0x10284dc18
10284dc08:	ldr	x4, [sp, #0x138]
10284dc0c:	ldr	x5, [x4, #0x100]
10284dc10:	bl	0x100091de0
10284dc14:	stp	x0, x5, [x25]
10284dc18:	str	x0, [x4, #0x100]
10284dc1c:	mov	x2, xzr
10284dc20:	mov	x1, xzr
10284dc24:	mov	x5, xzr
10284dc28:	ldp	x7, x6, [sp, #0x150]
10284dc2c:	mov	x0, xzr
10284dc30:	mov	x3, xzr
10284dc34:	b	0x10284dc68
10284dc38:	stp	xzr, xzr, [sp, #0xa8]
10284dc3c:	str	xzr, [sp, #0xb8]
10284dc40:	strb	wzr, [sp, #0x5f]
10284dc44:	ldr	x26, [sp, #0x120]
10284dc48:	ldr	x0, [x26]
10284dc4c:	blr	x0
10284dc50:	ldr	x2, [sp, #0xb8]
10284dc54:	ldp	x0, x1, [sp, #0xa8]
10284dc58:	ldp	x29, x30, [sp, #-0x8]
10284dc5c:	add	sp, sp, #0x130
10284dc60:	ret
10284dc64:	add	x2, x2, #0x1
10284dc68:	cmp	x6, x2
10284dc6c:	b.le	0x10284df54
10284dc70:	ldr	x8, [x7, x2, lsl #3]
10284dc74:	cbz	x8, 0x10284dc80
10284dc78:	ldr	x9, [x8, #0x10]
10284dc7c:	b	0x10284dc84
10284dc80:	mov	x9, xzr
10284dc84:	cbz	x9, 0x10284dc64
10284dc88:	str	x2, [sp, #0x98]
10284dc8c:	str	x8, [sp, #0xc0]
10284dc90:	stp	x3, x0, [sp, #0x70]
10284dc94:	str	x1, [sp, #0xd0]
10284dc98:	strb	w5, [sp, #0x5e]
10284dc9c:	cbz	x8, 0x10284dca8
10284dca0:	ldp	x9, x10, [x8, #0x8]
10284dca4:	b	0x10284dcb0
10284dca8:	mov	x10, xzr
10284dcac:	mov	x9, xzr
10284dcb0:	ldr	x1, [x4, #0x100]
10284dcb4:	adrp	x0, 22809 ; 0x108166000
10284dcb8:	add	x0, x0, #0xad0
10284dcbc:	mov	x2, x9
10284dcc0:	mov	x3, x10
10284dcc4:	bl	0x10000a840
10284dcc8:	ldp	x4, x5, [x0]
10284dccc:	cbnz	x5, 0x10284dce0
10284dcd0:	ldr	x0, [sp, #0xc0]
10284dcd4:	bl	0x10284d5c0
10284dcd8:	mov	x4, x0
10284dcdc:	mov	x5, x1
10284dce0:	str	x5, [sp, #0x80]
10284dce4:	str	x4, [sp, #0xd8]
10284dce8:	ldr	x0, [sp, #0xc0]
10284dcec:	cbz	x0, 0x10284dcf8
10284dcf0:	ldp	x2, x1, [x0, #0x8]
10284dcf4:	b	0x10284dd00
10284dcf8:	mov	x1, xzr
10284dcfc:	mov	x2, xzr
10284dd00:	mov	x0, x2
10284dd04:	bl	0x102851e30
10284dd08:	cbz	x7, 0x10284dd70
10284dd0c:	ldr	x2, [sp, #0x80]
10284dd10:	cmp	x7, x2
10284dd14:	b.ne	0x10284dd48
10284dd18:	str	x7, [sp, #0x68]
10284dd1c:	str	x6, [sp, #0xc8]
10284dd20:	ldr	x0, [sp, #0xd8]
10284dd24:	mov	x1, x6
10284dd28:	bl	0x10000c320
10284dd2c:	tbz	w0, #0x0, 0x10284dd3c
10284dd30:	ldr	x2, [sp, #0x80]
10284dd34:	ldr	x4, [sp, #0x138]
10284dd38:	b	0x10284dd78
10284dd3c:	ldr	x2, [sp, #0x80]
10284dd40:	ldr	x6, [sp, #0xc8]
10284dd44:	ldr	x7, [sp, #0x68]
10284dd48:	ldr	x4, [sp, #0x138]
10284dd4c:	ldp	x5, x0, [x4, #0x108]
10284dd50:	cbz	x5, 0x10284dd78
10284dd54:	ldr	x3, [x5, #0x18]
10284dd58:	mov	x1, x6
10284dd5c:	mov	x2, x7
10284dd60:	blr	x3
10284dd64:	ldr	x2, [sp, #0x80]
10284dd68:	ldr	x4, [sp, #0x138]
10284dd6c:	b	0x10284dd78
10284dd70:	ldr	x2, [sp, #0x80]
10284dd74:	ldr	x4, [sp, #0x138]
10284dd78:	ldr	x0, [sp, #0xc0]
10284dd7c:	cbz	x0, 0x10284dd88
10284dd80:	ldp	x5, x6, [x0, #0x8]
10284dd84:	b	0x10284dd90
10284dd88:	mov	x6, xzr
10284dd8c:	mov	x5, xzr
10284dd90:	str	x6, [sp, #0x60]
10284dd94:	str	x5, [sp, #0xa0]
10284dd98:	ldr	x1, [x4, #0xf8]
10284dd9c:	adrp	x0, 22809 ; 0x108166000
10284dda0:	add	x0, x0, #0xad0
10284dda4:	mov	x3, x2
10284dda8:	ldr	x2, [sp, #0xd8]
10284ddac:	bl	0x10000ad40
10284ddb0:	ldr	x4, [sp, #0x60]
10284ddb4:	str	x4, [x0, #0x8]
10284ddb8:	adrp	x27, 39525 ; 0x10c2b2000
10284ddbc:	ldr	w4, [x27, #0x360]
10284ddc0:	cbnz	w4, 0x10284ddcc
10284ddc4:	ldr	x5, [sp, #0xa0]
10284ddc8:	b	0x10284dddc
10284ddcc:	ldr	x4, [x0]
10284ddd0:	bl	0x100091de0
10284ddd4:	ldr	x5, [sp, #0xa0]
10284ddd8:	stp	x5, x4, [x25]
10284dddc:	str	x5, [x0]
10284dde0:	ldr	x0, [sp, #0xc0]
10284dde4:	cbz	x0, 0x10284ddf0
10284dde8:	ldp	x2, x3, [x0, #0x8]
10284ddec:	b	0x10284ddf8
10284ddf0:	mov	x3, xzr
10284ddf4:	mov	x2, xzr
10284ddf8:	ldr	x4, [sp, #0x138]
10284ddfc:	ldr	x1, [x4, #0x100]
10284de00:	adrp	x0, 22809 ; 0x108166000
10284de04:	add	x0, x0, #0xad0
10284de08:	bl	0x10000ad40
10284de0c:	ldr	x3, [sp, #0x80]
10284de10:	str	x3, [x0, #0x8]
10284de14:	adrp	x27, 39525 ; 0x10c2b2000
10284de18:	ldr	w4, [x27, #0x360]
10284de1c:	cbnz	w4, 0x10284de28
10284de20:	ldr	x2, [sp, #0xd8]
10284de24:	b	0x10284de38
10284de28:	ldr	x5, [x0]
10284de2c:	bl	0x100091de0
10284de30:	ldr	x2, [sp, #0xd8]
10284de34:	stp	x2, x5, [x25]
10284de38:	str	x2, [x0]
10284de3c:	ldr	x5, [sp, #0x70]
10284de40:	add	x1, x5, #0x1
10284de44:	ldr	x6, [sp, #0x78]
10284de48:	cmp	x6, x1
10284de4c:	b.lo	0x10284de5c
10284de50:	ldr	x4, [sp, #0xd0]
10284de54:	ldrb	w0, [sp, #0x5e]
10284de58:	b	0x10284deb4
10284de5c:	cmp	x1, #0x2
10284de60:	b.gt	0x10284de88
10284de64:	ldrb	w0, [sp, #0x5e]
10284de68:	tbnz	w0, #0x0, 0x10284de88
10284de6c:	cbnz	x5, 0x10284de88
10284de70:	add	x4, sp, #0xf0
10284de74:	stp	xzr, xzr, [x4]
10284de78:	stp	xzr, xzr, [x4, #0x10]
10284de7c:	orr	x6, xzr, #0x2
10284de80:	orr	x0, xzr, #0x1
10284de84:	b	0x10284deb4
10284de88:	ldr	x0, [sp, #0xd0]
10284de8c:	mov	x2, x6
10284de90:	orr	x3, xzr, #0x1
10284de94:	adrp	x4, 23471 ; 0x1083fc000
10284de98:	add	x4, x4, #0xdc8
10284de9c:	bl	0x10008c680
10284dea0:	ldr	x3, [sp, #0x80]
10284dea4:	mov	x4, x0
10284dea8:	mov	x6, x2
10284deac:	ldrb	w0, [sp, #0x5e]
10284deb0:	ldr	x2, [sp, #0xd8]
10284deb4:	sub	x5, x1, #0x1
10284deb8:	add	x5, x4, x5, lsl #4
10284debc:	str	x3, [x5, #0x8]
10284dec0:	adrp	x27, 39525 ; 0x10c2b2000
10284dec4:	ldr	w7, [x27, #0x360]
10284dec8:	cbz	w7, 0x10284ded8
10284decc:	ldr	x7, [x5]
10284ded0:	bl	0x100091de0
10284ded4:	stp	x2, x7, [x25]
10284ded8:	str	x2, [x5]
10284dedc:	ldr	x5, [sp, #0x138]
10284dee0:	ldr	x7, [x5, #0x108]
10284dee4:	cbz	x7, 0x10284df30
10284dee8:	str	x4, [sp, #0xe0]
10284deec:	stp	x6, x1, [sp, #0x88]
10284def0:	strb	w0, [sp, #0x5d]
10284def4:	mov	x0, x5
10284def8:	ldr	x1, [sp, #0xc0]
10284defc:	bl	0x10284d8b0
10284df00:	ldr	x4, [sp, #0x138]
10284df04:	ldp	x4, x5, [x4, #0x108]
10284df08:	ldr	x4, [x4, #0x28]
10284df0c:	ldr	x1, [sp, #0xd8]
10284df10:	ldr	x2, [sp, #0x80]
10284df14:	mov	x3, x0
10284df18:	mov	x0, x5
10284df1c:	blr	x4
10284df20:	ldrb	w0, [sp, #0x5d]
10284df24:	ldr	x1, [sp, #0x90]
10284df28:	ldr	x4, [sp, #0xe0]
10284df2c:	ldr	x6, [sp, #0x88]
10284df30:	ldr	x2, [sp, #0x98]
10284df34:	ldr	x7, [sp, #0x150]
10284df38:	mov	x5, x0
10284df3c:	mov	x0, x6
10284df40:	mov	x3, x1
10284df44:	mov	x1, x4
10284df48:	ldr	x4, [sp, #0x138]
10284df4c:	ldr	x6, [sp, #0x158]
10284df50:	b	0x10284dc64
10284df54:	add	x4, sp, #0x130
10284df58:	mov	x5, sp
10284df5c:	sub	x4, x4, x5
10284df60:	mov	x6, x1
10284df64:	sub	x6, x6, x5
10284df68:	cmp	x6, x4
10284df6c:	b.hs	0x10284df8c
10284df70:	adrp	x0, 23471 ; 0x1083fc000
10284df74:	add	x0, x0, #0xdc8
10284df78:	mov	x2, x3
10284df7c:	bl	0x100068870
10284df80:	mov	x3, x1
10284df84:	mov	x1, x0
10284df88:	mov	x0, x2
10284df8c:	stp	x1, x3, [sp, #0xa8]
10284df90:	str	x0, [sp, #0xb8]
10284df94:	strb	wzr, [sp, #0x5f]
10284df98:	ldr	x26, [sp, #0x120]
10284df9c:	ldr	x0, [x26]
10284dfa0:	blr	x0
10284dfa4:	ldr	x2, [sp, #0xb8]
10284dfa8:	ldp	x0, x1, [sp, #0xa8]
10284dfac:	ldp	x29, x30, [sp, #-0x8]
10284dfb0:	add	sp, sp, #0x130
10284dfb4:	ret
10284dfb8:	bl	0x10004cdc0
10284dfbc:	ldp	x0, x1, [sp, #0xa8]
10284dfc0:	ldr	x2, [sp, #0xb8]
10284dfc4:	ldp	x29, x30, [sp, #-0x8]
10284dfc8:	add	sp, sp, #0x130
10284dfcc:	ret
10284dfd0:	stp	x0, x1, [sp, #0x8]
10284dfd4:	stp	x2, x3, [sp, #0x18]
10284dfd8:	stp	x4, x5, [sp, #0x28]
10284dfdc:	mov	x3, x30
10284dfe0:	bl	0x10008fe50
10284dfe4:	ldp	x0, x1, [sp, #0x8]
10284dfe8:	ldp	x2, x3, [sp, #0x18]
10284dfec:	ldp	x4, x5, [sp, #0x28]
10284dff0:	b	0x10284db00
10284dff4:	udf	#0x0
10284dff8:	udf	#0x0
10284dffc:	udf	#0x0

# ====== 0x10284e000  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).refreshTasks ======
10284e000:	ldr	x16, [x28, #0x10]
10284e004:	cmp	sp, x16
10284e008:	b.ls	0x10284e18c
10284e00c:	str	x30, [sp, #-0x80]!
10284e010:	stur	x29, [sp, #-0x8]
10284e014:	sub	x29, sp, #0x8
10284e018:	stp	x1, x2, [sp, #0x90]
10284e01c:	cbnz	x1, 0x10284e030
10284e020:	adrp	x1, 26447 ; 0x108f9d000
10284e024:	add	x1, x1, #0x628
10284e028:	adrp	x2, 39520 ; 0x10c2ae000
10284e02c:	add	x2, x2, #0x780
10284e030:	ldrsb	x27, [x0]
10284e034:	add	x8, x0, #0xe8
10284e038:	adrp	x27, 39520 ; 0x10c2ae000
10284e03c:	ldrb	w9, [x27, #0x78e]
10284e040:	tbz	w9, #0x0, 0x10284e054
10284e044:	orr	x9, xzr, #0x1
10284e04c:	add	x10, x10, x9
10284e050:	b	0x10284e068
10284e054:	orr	x9, xzr, #0x1
10284e058:	ldaxr	w10, [x8]
10284e05c:	add	x10, x10, x9
10284e060:	stlxr	w27, w10, [x8]
10284e064:	cbnz	x27, 0x10284e058
10284e068:	str	x0, [sp, #0x88]
10284e06c:	str	x8, [sp, #0x70]
10284e070:	str	x1, [sp, #0x58]
10284e074:	str	x2, [sp, #0x68]
10284e078:	tbz	w10, #0x1f, 0x10284e098
10284e07c:	add	x0, x0, #0xe4
10284e080:	mov	x1, xzr
10284e084:	mov	x2, xzr
10284e088:	bl	0x10008b640
10284e08c:	ldr	x0, [sp, #0x88]
10284e090:	ldr	x1, [sp, #0x58]
10284e094:	ldp	x2, x8, [sp, #0x68]
10284e098:	ldr	x9, [x0, #0x28]
10284e09c:	cbnz	x9, 0x10284e0ac
10284e0a0:	mov	x3, xzr
10284e0a4:	mov	x4, xzr
10284e0a8:	b	0x10284e0c4
10284e0ac:	bl	0x10284c1d0
10284e0b0:	ldp	x2, x8, [sp, #0x68]
10284e0b4:	mov	x3, x1
10284e0b8:	mov	x4, x0
10284e0bc:	ldr	x0, [sp, #0x88]
10284e0c0:	ldr	x1, [sp, #0x58]
10284e0c4:	adrp	x27, 39520 ; 0x10c2ae000
10284e0c8:	ldrb	w9, [x27, #0x78e]
10284e0cc:	tbz	w9, #0x0, 0x10284e0e0
10284e0d0:	mov	x9, #-0x1
10284e0d8:	add	x10, x10, x9
10284e0dc:	b	0x10284e0f4
10284e0e0:	mov	x9, #-0x1
10284e0e4:	ldaxr	w10, [x8]
10284e0e8:	add	x10, x10, x9
10284e0ec:	stlxr	w27, w10, [x8]
10284e0f0:	cbnz	x27, 0x10284e0e4
10284e0f4:	str	x3, [sp, #0x50]
10284e0f8:	str	x4, [sp, #0x60]
10284e0fc:	tbz	w10, #0x1f, 0x10284e120
10284e100:	add	x0, x0, #0xd8
10284e104:	mov	x1, x10
10284e108:	bl	0x10009c200
10284e10c:	ldr	x0, [sp, #0x88]
10284e110:	ldr	x1, [sp, #0x58]
10284e114:	ldr	x2, [sp, #0x68]
10284e118:	ldr	x3, [sp, #0x50]
10284e11c:	ldr	x4, [sp, #0x60]
10284e120:	cbz	x3, 0x10284e180
10284e124:	ldp	x8, x0, [x0, #0xa8]
10284e128:	ldr	x8, [x8, #0x38]
10284e12c:	mov	x5, #0x64
10284e130:	mov	x6, xzr
10284e134:	mov	x7, xzr
10284e138:	mov	x9, x3
10284e13c:	mov	x3, x4
10284e140:	mov	x4, x9
10284e144:	blr	x8
10284e148:	cbz	x5, 0x10284e158
10284e14c:	ldur	x29, [sp, #-0x8]
10284e150:	ldr	x30, [sp], #0x80
10284e154:	ret
10284e158:	mov	x3, x0
10284e15c:	mov	x4, x1
10284e160:	mov	x5, x2
10284e164:	ldr	x0, [sp, #0x88]
10284e168:	ldr	x1, [sp, #0x60]
10284e16c:	ldr	x2, [sp, #0x50]
10284e170:	bl	0x10284da60
10284e174:	ldur	x29, [sp, #-0x8]
10284e178:	ldr	x30, [sp], #0x80
10284e17c:	ret
10284e180:	ldur	x29, [sp, #-0x8]
10284e184:	ldr	x30, [sp], #0x80
10284e188:	ret
10284e18c:	stp	x0, x1, [sp, #0x8]
10284e190:	str	x2, [sp, #0x18]
10284e194:	mov	x3, x30
10284e198:	bl	0x10008fe50
10284e19c:	ldp	x0, x1, [sp, #0x8]
10284e1a0:	ldr	x2, [sp, #0x18]
10284e1a4:	b	0x10284e000
10284e1a8:	udf	#0x0
10284e1ac:	udf	#0x0

# ====== 0x10284e1b0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).taskForConversation ======
10284e1b0:	ldr	x16, [x28, #0x10]
10284e1b4:	sub	x17, sp, #0x100
10284e1b8:	cmp	x17, x16
10284e1bc:	b.ls	0x10284e554
10284e1c0:	sub	x20, sp, #0x180
10284e1c4:	stp	x29, x30, [x20, #-0x8]
10284e1c8:	mov	sp, x20
10284e1cc:	sub	x29, sp, #0x8
10284e1d0:	stp	x1, x2, [sp, #0x190]
10284e1d4:	str	x3, [sp, #0x1a0]
10284e1d8:	str	xzr, [sp, #0x170]
10284e1dc:	strb	wzr, [sp, #0x3f]
10284e1e0:	stp	xzr, xzr, [sp, #0xe0]
10284e1e4:	ldrsb	x27, [x0]
10284e1e8:	add	x5, x0, #0xe8
10284e1ec:	adrp	x27, 39520 ; 0x10c2ae000
10284e1f0:	ldrb	w6, [x27, #0x78e]
10284e1f4:	tbz	w6, #0x0, 0x10284e208
10284e1f8:	orr	x6, xzr, #0x1
10284e200:	add	x7, x7, x6
10284e204:	b	0x10284e21c
10284e208:	orr	x6, xzr, #0x1
10284e20c:	ldaxr	w7, [x5]
10284e210:	add	x7, x7, x6
10284e214:	stlxr	w27, w7, [x5]
10284e218:	cbnz	x27, 0x10284e20c
10284e21c:	str	x0, [sp, #0x188]
10284e220:	str	x2, [sp, #0x198]
10284e224:	str	x5, [sp, #0x168]
10284e228:	str	x1, [sp, #0x190]
10284e22c:	stp	x3, x4, [sp, #0x1a0]
10284e230:	tbz	w7, #0x1f, 0x10284e24c
10284e234:	add	x0, x0, #0xe4
10284e238:	mov	x1, xzr
10284e23c:	mov	x2, xzr
10284e240:	bl	0x10008b640
10284e244:	ldr	x0, [sp, #0x188]
10284e248:	ldp	x3, x4, [sp, #0x1a0]
10284e24c:	ldr	x1, [x0, #0xf8]
10284e250:	adrp	x0, 22808 ; 0x108166000
10284e254:	add	x0, x0, #0xad0
10284e258:	mov	x2, x3
10284e25c:	mov	x3, x4
10284e260:	bl	0x10000a840
10284e264:	ldp	x0, x1, [x0]
10284e268:	cbnz	x1, 0x10284e324
10284e26c:	ldr	x3, [sp, #0x188]
10284e270:	ldr	x1, [x3, #0x100]
10284e274:	add	x2, sp, #0x108
10284e278:	stp	xzr, xzr, [x2]
10284e27c:	stp	xzr, xzr, [x2, #0x10]
10284e280:	stp	xzr, xzr, [x2, #0x20]
10284e284:	stp	xzr, xzr, [x2, #0x30]
10284e288:	stp	xzr, xzr, [x2, #0x40]
10284e28c:	stp	xzr, xzr, [x2, #0x50]
10284e290:	adrp	x0, 22808 ; 0x108166000
10284e294:	add	x0, x0, #0xad0
10284e298:	bl	0x100025010
10284e29c:	b	0x10284e2a8
10284e2a0:	add	x0, sp, #0x108
10284e2a4:	bl	0x100025080
10284e2a8:	ldr	x5, [sp, #0x108]
10284e2ac:	cbz	x5, 0x10284e31c
10284e2b0:	ldp	x5, x6, [x5]
10284e2b4:	str	x6, [sp, #0xc8]
10284e2b8:	str	x5, [sp, #0xd8]
10284e2bc:	add	x0, sp, #0x80
10284e2c0:	adrp	x1, 2733 ; 0x1032fb000
10284e2c4:	add	x1, x1, #0x5e
10284e2c8:	orr	x2, xzr, #0x7
10284e2cc:	ldp	x3, x4, [sp, #0x1a0]
10284e2d0:	bl	0x10006bdb0
10284e2d4:	nop
10284e2d8:	ldr	x5, [sp, #0xc8]
10284e2dc:	cmp	x1, x5
10284e2e0:	b.gt	0x10284e2a0
10284e2e4:	add	x3, x1, x5
10284e2e8:	sub	x2, x3, x5
10284e2ec:	sub	x3, x5, x3
10284e2f0:	sub	x4, x5, x1
10284e2f4:	and	x3, x4, x3, asr #63
10284e2f8:	ldr	x4, [sp, #0xd8]
10284e2fc:	add	x3, x4, x3
10284e300:	mov	x1, x0
10284e304:	mov	x0, x3
10284e308:	bl	0x10000c320
10284e30c:	tbz	w0, #0x0, 0x10284e2a0
10284e310:	ldr	x1, [sp, #0xc8]
10284e314:	ldr	x0, [sp, #0xd8]
10284e318:	b	0x10284e324
10284e31c:	mov	x1, xzr
10284e320:	mov	x0, xzr
10284e324:	adrp	x27, 39520 ; 0x10c2ae000
10284e328:	ldrb	w3, [x27, #0x78e]
10284e32c:	tbz	w3, #0x0, 0x10284e344
10284e330:	mov	x3, #-0x1
10284e334:	ldr	x4, [sp, #0x168]
10284e33c:	add	x5, x5, x3
10284e340:	b	0x10284e35c
10284e344:	mov	x3, #-0x1
10284e348:	ldr	x4, [sp, #0x168]
10284e34c:	ldaxr	w5, [x4]
10284e350:	add	x5, x5, x3
10284e354:	stlxr	w27, w5, [x4]
10284e358:	cbnz	x27, 0x10284e34c
10284e35c:	ldr	x3, [sp, #0x188]
10284e360:	add	x6, x3, #0xd8
10284e364:	str	x6, [sp, #0xf0]
10284e368:	tbz	w5, #0x1f, 0x10284e38c
10284e36c:	str	x1, [sp, #0xc8]
10284e370:	str	x0, [sp, #0xd8]
10284e374:	mov	x0, x6
10284e378:	mov	x1, x5
10284e37c:	bl	0x10009c200
10284e380:	ldr	x0, [sp, #0xd8]
10284e384:	ldr	x1, [sp, #0xc8]
10284e388:	ldr	x3, [sp, #0x188]
10284e38c:	cbnz	x1, 0x10284e488
10284e390:	ldr	x0, [sp, #0x190]
10284e394:	cbz	x0, 0x10284e3a0
10284e398:	ldr	x1, [sp, #0x198]
10284e39c:	b	0x10284e3b0
10284e3a0:	adrp	x0, 26447 ; 0x108f9d000
10284e3a4:	add	x0, x0, #0x628
10284e3a8:	adrp	x1, 39520 ; 0x10c2ae000
10284e3ac:	add	x1, x1, #0x780
10284e3b0:	mov	x2, x1
10284e3b4:	mov	x1, x0
10284e3b8:	mov	x0, x3
10284e3bc:	bl	0x10284e000
10284e3c0:	nop
10284e3c4:	adrp	x27, 39520 ; 0x10c2ae000
10284e3c8:	ldrb	w3, [x27, #0x78e]
10284e3cc:	tbz	w3, #0x0, 0x10284e3e4
10284e3d0:	orr	x4, xzr, #0x1
10284e3d4:	ldr	x5, [sp, #0x168]
10284e3dc:	add	x6, x6, x4
10284e3e0:	b	0x10284e3fc
10284e3e4:	orr	x4, xzr, #0x1
10284e3e8:	ldr	x5, [sp, #0x168]
10284e3ec:	ldaxr	w6, [x5]
10284e3f0:	add	x6, x6, x4
10284e3f4:	stlxr	w27, w6, [x5]
10284e3f8:	cbnz	x27, 0x10284e3ec
10284e3fc:	tbz	w6, #0x1f, 0x10284e414
10284e400:	ldr	x3, [sp, #0x188]
10284e404:	add	x0, x3, #0xe4
10284e408:	mov	x1, xzr
10284e40c:	mov	x2, xzr
10284e410:	bl	0x10008b640
10284e414:	adrp	x4, 13 ; 0x10285b000
10284e418:	add	x4, x4, #0xb0
10284e41c:	ldr	x5, [sp, #0xf0]
10284e420:	stp	x4, x5, [sp, #0xf8]
10284e424:	add	x4, sp, #0xf8
10284e428:	str	x4, [sp, #0x170]
10284e42c:	orr	x4, xzr, #0x1
10284e430:	strb	w4, [sp, #0x3f]
10284e434:	ldr	x4, [sp, #0x188]
10284e438:	ldr	x1, [x4, #0xf8]
10284e43c:	adrp	x0, 22808 ; 0x108166000
10284e440:	add	x0, x0, #0xad0
10284e444:	ldp	x2, x3, [sp, #0x1a0]
10284e448:	bl	0x10000a840
10284e44c:	ldp	x4, x5, [x0]
10284e450:	cbnz	x5, 0x10284e51c
10284e454:	ldr	x3, [sp, #0x188]
10284e458:	ldr	x1, [x3, #0x100]
10284e45c:	add	x2, sp, #0x108
10284e460:	stp	xzr, xzr, [x2]
10284e464:	stp	xzr, xzr, [x2, #0x10]
10284e468:	stp	xzr, xzr, [x2, #0x20]
10284e46c:	stp	xzr, xzr, [x2, #0x30]
10284e470:	stp	xzr, xzr, [x2, #0x40]
10284e474:	stp	xzr, xzr, [x2, #0x50]
10284e478:	adrp	x0, 22808 ; 0x108166000
10284e47c:	add	x0, x0, #0xad0
10284e480:	bl	0x100025010
10284e484:	b	0x10284e4a0
10284e488:	stp	x0, x1, [sp, #0xe0]
10284e48c:	ldp	x29, x30, [sp, #-0x8]
10284e490:	add	sp, sp, #0x180
10284e494:	ret
10284e498:	add	x0, sp, #0x108
10284e49c:	bl	0x100025080
10284e4a0:	ldr	x5, [sp, #0x108]
10284e4a4:	cbz	x5, 0x10284e514
10284e4a8:	ldp	x5, x6, [x5]
10284e4ac:	str	x6, [sp, #0xc0]
10284e4b0:	str	x5, [sp, #0xd0]
10284e4b4:	add	x0, sp, #0x40
10284e4b8:	adrp	x1, 2733 ; 0x1032fb000
10284e4bc:	add	x1, x1, #0x5e
10284e4c0:	orr	x2, xzr, #0x7
10284e4c4:	ldp	x3, x4, [sp, #0x1a0]
10284e4c8:	bl	0x10006bdb0
10284e4cc:	nop
10284e4d0:	ldr	x5, [sp, #0xc0]
10284e4d4:	cmp	x1, x5
10284e4d8:	b.gt	0x10284e498
10284e4dc:	add	x3, x1, x5
10284e4e0:	sub	x4, x5, x3
10284e4e4:	sub	x2, x3, x5
10284e4e8:	sub	x3, x5, x1
10284e4ec:	and	x3, x3, x4, asr #63
10284e4f0:	ldr	x4, [sp, #0xd0]
10284e4f4:	add	x3, x4, x3
10284e4f8:	mov	x1, x0
10284e4fc:	mov	x0, x3
10284e500:	bl	0x10000c320
10284e504:	tbz	w0, #0x0, 0x10284e498
10284e508:	ldr	x5, [sp, #0xc0]
10284e50c:	ldr	x4, [sp, #0xd0]
10284e510:	b	0x10284e51c
10284e514:	mov	x5, xzr
10284e518:	mov	x4, xzr
10284e51c:	stp	x4, x5, [sp, #0xe0]
10284e520:	strb	wzr, [sp, #0x3f]
10284e524:	ldr	x26, [sp, #0x170]
10284e528:	ldr	x0, [x26]
10284e52c:	blr	x0
10284e530:	ldp	x0, x1, [sp, #0xe0]
10284e534:	ldp	x29, x30, [sp, #-0x8]
10284e538:	add	sp, sp, #0x180
10284e53c:	ret
10284e540:	bl	0x10004cdc0
10284e544:	ldp	x0, x1, [sp, #0xe0]
10284e548:	ldp	x29, x30, [sp, #-0x8]
10284e54c:	add	sp, sp, #0x180
10284e550:	ret
10284e554:	stp	x0, x1, [sp, #0x8]
10284e558:	stp	x2, x3, [sp, #0x18]
10284e55c:	str	x4, [sp, #0x28]
10284e560:	mov	x3, x30
10284e564:	bl	0x10008fe50
10284e568:	ldp	x0, x1, [sp, #0x8]
10284e56c:	ldp	x2, x3, [sp, #0x18]
10284e570:	ldr	x4, [sp, #0x28]
10284e574:	b	0x10284e1b0
10284e578:	udf	#0x0
10284e57c:	udf	#0x0

# ====== 0x10284e580  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ListTasks ======
10284e580:	ldr	x16, [x28, #0x10]
10284e584:	sub	x17, sp, #0x20
10284e588:	cmp	x17, x16
10284e58c:	b.ls	0x10284e698
10284e590:	str	x30, [sp, #-0xa0]!
10284e594:	stur	x29, [sp, #-0x8]
10284e598:	sub	x29, sp, #0x8
10284e59c:	str	x0, [sp, #0xa8]
10284e5a0:	str	w3, [sp, #0xc0]
10284e5a4:	stp	x4, x5, [sp, #0xc8]
10284e5a8:	stp	x1, x2, [sp, #0xb0]
10284e5ac:	bl	0x10284a880
10284e5b0:	cbnz	x0, 0x10284e670
10284e5b4:	ldr	x0, [sp, #0xa8]
10284e5b8:	bl	0x10284b080
10284e5bc:	cbnz	x2, 0x10284e648
10284e5c0:	str	x1, [sp, #0x70]
10284e5c4:	str	x0, [sp, #0x90]
10284e5c8:	ldr	x8, [sp, #0xa8]
10284e5cc:	ldp	x8, x9, [x8, #0xa8]
10284e5d0:	ldr	x8, [x8, #0x38]
10284e5d4:	ldr	x2, [sp, #0xb8]
10284e5d8:	mov	x3, x0
10284e5dc:	mov	x4, x1
10284e5e0:	ldrsw	x5, [sp, #0xc0]
10284e5e4:	ldp	x6, x7, [sp, #0xc8]
10284e5e8:	mov	x0, x9
10284e5ec:	ldr	x1, [sp, #0xb0]
10284e5f0:	blr	x8
10284e5f4:	cbnz	x5, 0x10284e63c
10284e5f8:	stp	x4, x5, [sp, #0x60]
10284e5fc:	str	x3, [sp, #0x80]
10284e600:	stp	x1, x2, [sp, #0x50]
10284e604:	str	x0, [sp, #0x78]
10284e608:	str	x6, [sp, #0x88]
10284e60c:	mov	x3, x0
10284e610:	mov	x4, x1
10284e614:	mov	x5, x2
10284e618:	ldr	x0, [sp, #0xa8]
10284e61c:	ldr	x1, [sp, #0x90]
10284e620:	ldr	x2, [sp, #0x70]
10284e624:	bl	0x10284da60
10284e628:	ldr	x0, [sp, #0x78]
10284e62c:	ldp	x1, x2, [sp, #0x50]
10284e630:	ldr	x3, [sp, #0x80]
10284e634:	ldp	x4, x5, [sp, #0x60]
10284e638:	ldr	x6, [sp, #0x88]
10284e63c:	ldur	x29, [sp, #-0x8]
10284e640:	ldr	x30, [sp], #0xa0
10284e644:	ret
10284e648:	mov	x0, xzr
10284e64c:	mov	x1, xzr
10284e650:	mov	x4, xzr
10284e654:	mov	x5, x2
10284e658:	mov	x6, x3
10284e65c:	mov	x2, xzr
10284e660:	mov	x3, xzr
10284e664:	ldur	x29, [sp, #-0x8]
10284e668:	ldr	x30, [sp], #0xa0
10284e66c:	ret
10284e670:	mov	x2, xzr
10284e674:	mov	x3, xzr
10284e678:	mov	x4, xzr
10284e67c:	mov	x5, x0
10284e680:	mov	x6, x1
10284e684:	mov	x0, xzr
10284e688:	mov	x1, xzr
10284e68c:	ldur	x29, [sp, #-0x8]
10284e690:	ldr	x30, [sp], #0xa0
10284e694:	ret
10284e698:	stp	x0, x1, [sp, #0x8]
10284e69c:	str	x2, [sp, #0x18]
10284e6a0:	str	w3, [sp, #0x20]
10284e6a4:	stp	x4, x5, [sp, #0x28]
10284e6a8:	mov	x3, x30
10284e6ac:	bl	0x10008fe50
10284e6b0:	ldp	x0, x1, [sp, #0x8]
10284e6b4:	ldr	x2, [sp, #0x18]
10284e6b8:	ldrsw	x3, [sp, #0x20]
10284e6bc:	ldp	x4, x5, [sp, #0x28]
10284e6c0:	b	0x10284e580
10284e6c4:	udf	#0x0
10284e6c8:	udf	#0x0
10284e6cc:	udf	#0x0

# ====== 0x10284e6d0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).updateSummaryTitleLocked ======
10284e6d0:	ldr	x16, [x28, #0x10]
10284e6d4:	cmp	sp, x16
10284e6d8:	b.ls	0x10284e858
10284e6dc:	str	x30, [sp, #-0x50]!
10284e6e0:	stur	x29, [sp, #-0x8]
10284e6e4:	sub	x29, sp, #0x8
10284e6e8:	str	x1, [sp, #0x60]
10284e6ec:	str	x3, [sp, #0x70]
10284e6f0:	ldp	x5, x6, [x0, #0x108]
10284e6f4:	cbz	x5, 0x10284e84c
10284e6f8:	cbz	x4, 0x10284e84c
10284e6fc:	str	x0, [sp, #0x58]
10284e700:	stp	x3, x4, [sp, #0x70]
10284e704:	stp	x1, x2, [sp, #0x60]
10284e708:	ldp	x3, x4, [x0, #0x118]
10284e70c:	str	x4, [sp, #0x30]
10284e710:	str	x3, [sp, #0x40]
10284e714:	ldr	x3, [x5, #0x20]
10284e718:	mov	x0, x6
10284e71c:	blr	x3
10284e720:	cbz	x0, 0x10284e72c
10284e724:	ldr	x1, [x0, #0xa0]
10284e728:	b	0x10284e730
10284e72c:	mov	x1, xzr
10284e730:	cbz	x1, 0x10284e73c
10284e734:	ldr	x1, [x1, #0xc0]
10284e738:	b	0x10284e740
10284e73c:	mov	x1, xzr
10284e740:	cbz	x1, 0x10284e76c
10284e744:	cbz	x0, 0x10284e750
10284e748:	ldr	x1, [x0, #0xa0]
10284e74c:	b	0x10284e754
10284e750:	mov	x1, xzr
10284e754:	cbz	x1, 0x10284e760
10284e758:	ldp	x1, x2, [x1, #0xb8]
10284e75c:	b	0x10284e774
10284e760:	mov	x2, xzr
10284e764:	mov	x1, xzr
10284e768:	b	0x10284e774
10284e76c:	ldr	x2, [sp, #0x30]
10284e770:	ldr	x1, [sp, #0x40]
10284e774:	str	x2, [sp, #0x30]
10284e778:	str	x1, [sp, #0x40]
10284e77c:	adrp	x0, 26262 ; 0x108ee4000
10284e780:	add	x0, x0, #0xab0
10284e784:	bl	0x100021410
10284e788:	ldr	x2, [sp, #0x68]
10284e78c:	str	x2, [x0, #0x30]
10284e790:	adrp	x27, 39524 ; 0x10c2b2000
10284e794:	ldr	w1, [x27, #0x360]
10284e798:	cbnz	w1, 0x10284e7a8
10284e79c:	ldr	x1, [sp, #0x60]
10284e7a0:	ldr	x4, [sp, #0x70]
10284e7a4:	b	0x10284e7b8
10284e7a8:	bl	0x100091de0
10284e7ac:	ldr	x1, [sp, #0x60]
10284e7b0:	ldr	x4, [sp, #0x70]
10284e7b4:	stp	x1, x4, [x25]
10284e7b8:	str	x1, [x0, #0x28]
10284e7bc:	ldr	x5, [sp, #0x78]
10284e7c0:	stp	x4, x5, [x0, #0x8]
10284e7c4:	orr	x4, xzr, #0x1
10284e7c8:	strb	w4, [x0, #0xe2]
10284e7cc:	ldr	x3, [sp, #0x30]
10284e7d0:	cbz	x3, 0x10284e828
10284e7d4:	str	x0, [sp, #0x38]
10284e7d8:	adrp	x0, 26218 ; 0x108eb8000
10284e7dc:	add	x0, x0, #0x1d0
10284e7e0:	bl	0x100021410
10284e7e4:	ldr	x1, [sp, #0x30]
10284e7e8:	str	x1, [x0, #0xc0]
10284e7ec:	adrp	x27, 39524 ; 0x10c2b2000
10284e7f0:	ldr	w1, [x27, #0x360]
10284e7f4:	cbnz	w1, 0x10284e800
10284e7f8:	ldp	x3, x5, [sp, #0x38]
10284e7fc:	b	0x10284e818
10284e800:	ldr	x3, [sp, #0x38]
10284e804:	ldr	x4, [x3, #0xa0]
10284e808:	bl	0x100091df0
10284e80c:	ldr	x5, [sp, #0x40]
10284e810:	stp	x5, x0, [x25]
10284e814:	str	x4, [x25, #0x10]
10284e818:	str	x5, [x0, #0xb8]
10284e81c:	str	x0, [x3, #0xa0]
10284e820:	mov	x0, x3
10284e824:	ldp	x1, x2, [sp, #0x60]
10284e828:	ldr	x4, [sp, #0x58]
10284e82c:	ldp	x4, x5, [x4, #0x108]
10284e830:	ldr	x4, [x4, #0x28]
10284e834:	mov	x3, x0
10284e838:	mov	x0, x5
10284e83c:	blr	x4
10284e840:	ldur	x29, [sp, #-0x8]
10284e844:	ldr	x30, [sp], #0x50
10284e848:	ret
10284e84c:	ldur	x29, [sp, #-0x8]
10284e850:	ldr	x30, [sp], #0x50
10284e854:	ret
10284e858:	stp	x0, x1, [sp, #0x8]
10284e85c:	stp	x2, x3, [sp, #0x18]
10284e860:	str	x4, [sp, #0x28]
10284e864:	mov	x3, x30
10284e868:	bl	0x10008fe50
10284e86c:	ldp	x0, x1, [sp, #0x8]
10284e870:	ldp	x2, x3, [sp, #0x18]
10284e874:	ldr	x4, [sp, #0x28]
10284e878:	b	0x10284e6d0
10284e87c:	udf	#0x0

# ====== 0x10284e880  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).updateSummaryTitle ======
10284e880:	ldr	x16, [x28, #0x10]
10284e884:	cmp	sp, x16
10284e888:	b.ls	0x10284e95c
10284e88c:	str	x30, [sp, #-0x60]!
10284e890:	stur	x29, [sp, #-0x8]
10284e894:	sub	x29, sp, #0x8
10284e898:	str	x1, [sp, #0x70]
10284e89c:	str	x3, [sp, #0x80]
10284e8a0:	str	xzr, [sp, #0x50]
10284e8a4:	strb	wzr, [sp, #0x3f]
10284e8a8:	ldrsb	x27, [x0]
10284e8ac:	add	x5, x0, #0xe8
10284e8b0:	adrp	x27, 39520 ; 0x10c2ae000
10284e8b4:	ldrb	w6, [x27, #0x78e]
10284e8b8:	tbz	w6, #0x0, 0x10284e8cc
10284e8bc:	orr	x6, xzr, #0x1
10284e8c4:	add	x7, x7, x6
10284e8c8:	b	0x10284e8e0
10284e8cc:	orr	x6, xzr, #0x1
10284e8d0:	ldaxr	w7, [x5]
10284e8d4:	add	x7, x7, x6
10284e8d8:	stlxr	w27, w7, [x5]
10284e8dc:	cbnz	x27, 0x10284e8d0
10284e8e0:	tbz	w7, #0x1f, 0x10284e90c
10284e8e4:	str	x0, [sp, #0x68]
10284e8e8:	stp	x3, x4, [sp, #0x80]
10284e8ec:	stp	x1, x2, [sp, #0x70]
10284e8f0:	add	x0, x0, #0xe4
10284e8f4:	mov	x1, xzr
10284e8f8:	mov	x2, xzr
10284e8fc:	bl	0x10008b640
10284e900:	ldp	x0, x1, [sp, #0x68]
10284e904:	ldp	x2, x3, [sp, #0x78]
10284e908:	ldr	x4, [sp, #0x88]
10284e90c:	add	x5, x0, #0xd8
10284e910:	adrp	x6, 13 ; 0x10285b000
10284e914:	add	x6, x6, #0x130
10284e918:	stp	x6, x5, [sp, #0x40]
10284e91c:	add	x5, sp, #0x40
10284e920:	str	x5, [sp, #0x50]
10284e924:	orr	x5, xzr, #0x1
10284e928:	strb	w5, [sp, #0x3f]
10284e92c:	bl	0x10284e6d0
10284e930:	strb	wzr, [sp, #0x3f]
10284e934:	ldr	x26, [sp, #0x50]
10284e938:	ldr	x5, [x26]
10284e93c:	blr	x5
10284e940:	ldur	x29, [sp, #-0x8]
10284e944:	ldr	x30, [sp], #0x60
10284e948:	ret
10284e94c:	bl	0x10004cdc0
10284e950:	ldur	x29, [sp, #-0x8]
10284e954:	ldr	x30, [sp], #0x60
10284e958:	ret
10284e95c:	stp	x0, x1, [sp, #0x8]
10284e960:	stp	x2, x3, [sp, #0x18]
10284e964:	str	x4, [sp, #0x28]
10284e968:	mov	x3, x30
10284e96c:	bl	0x10008fe50
10284e970:	ldp	x0, x1, [sp, #0x8]
10284e974:	ldp	x2, x3, [sp, #0x18]
10284e978:	ldr	x4, [sp, #0x28]
10284e97c:	b	0x10284e880

# ====== 0x10284e980  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).AttachTask ======
10284e980:	ldr	x16, [x28, #0x10]
10284e984:	sub	x17, sp, #0x40
10284e988:	cmp	x17, x16
10284e98c:	b.ls	0x10284eda8
10284e990:	str	x30, [sp, #-0xc0]!
10284e994:	stur	x29, [sp, #-0x8]
10284e998:	sub	x29, sp, #0x8
10284e99c:	str	x3, [sp, #0xe0]
10284e9a0:	str	xzr, [sp, #0xb0]
10284e9a4:	str	x0, [sp, #0xc8]
10284e9a8:	stp	x1, x2, [sp, #0xd0]
10284e9ac:	strb	wzr, [sp, #0x3f]
10284e9b0:	stp	xzr, xzr, [sp, #0x68]
10284e9b4:	cbnz	x4, 0x10284e9ec
10284e9b8:	mov	x0, x1
10284e9bc:	mov	x1, x2
10284e9c0:	bl	0x102851e30
10284e9c4:	cmp	x8, #0x0
10284e9c8:	cset	x2, ne
10284e9cc:	eor	x2, x2, #0x1
10284e9d0:	tst	w2, #0x1
10284e9d4:	ldr	x2, [sp, #0xd8]
10284e9d8:	csel	x4, x7, x2, ne
10284e9dc:	ldr	x3, [sp, #0xd0]
10284e9e0:	csel	x5, x6, x3, ne
10284e9e4:	ldr	x0, [sp, #0xc8]
10284e9e8:	mov	x3, x5
10284e9ec:	str	x4, [sp, #0x48]
10284e9f0:	str	x3, [sp, #0x78]
10284e9f4:	ldrsb	x27, [x0]
10284e9f8:	add	x0, x0, #0xd8
10284e9fc:	bl	0x10009c2b0
10284ea00:	adrp	x1, 13 ; 0x10285b000
10284ea04:	add	x1, x1, #0x210
10284ea08:	str	x1, [sp, #0x90]
10284ea0c:	ldr	x1, [sp, #0xc8]
10284ea10:	str	x1, [sp, #0x98]
10284ea14:	ldr	x3, [sp, #0x48]
10284ea18:	str	x3, [sp, #0xa8]
10284ea1c:	ldr	x2, [sp, #0x78]
10284ea20:	str	x2, [sp, #0xa0]
10284ea24:	add	x4, sp, #0x90
10284ea28:	str	x4, [sp, #0xb0]
10284ea2c:	orr	x4, xzr, #0x1
10284ea30:	strb	w4, [sp, #0x3f]
10284ea34:	ldr	x4, [x1, #0xf8]
10284ea38:	cbnz	x4, 0x10284ea74
10284ea3c:	bl	0x1000876c0
10284ea40:	adrp	x27, 39524 ; 0x10c2b2000
10284ea44:	ldr	w1, [x27, #0x360]
10284ea48:	cbnz	w1, 0x10284ea54
10284ea4c:	ldr	x4, [sp, #0xc8]
10284ea50:	b	0x10284ea64
10284ea54:	ldr	x4, [sp, #0xc8]
10284ea58:	ldr	x5, [x4, #0xf8]
10284ea5c:	bl	0x100091de0
10284ea60:	stp	x0, x5, [x25]
10284ea64:	str	x0, [x4, #0xf8]
10284ea68:	mov	x1, x4
10284ea6c:	ldr	x2, [sp, #0x78]
10284ea70:	ldr	x3, [sp, #0x48]
10284ea74:	ldr	x4, [x1, #0x100]
10284ea78:	cbnz	x4, 0x10284eab4
10284ea7c:	bl	0x1000876c0
10284ea80:	adrp	x27, 39524 ; 0x10c2b2000
10284ea84:	ldr	w1, [x27, #0x360]
10284ea88:	cbnz	w1, 0x10284ea94
10284ea8c:	ldr	x4, [sp, #0xc8]
10284ea90:	b	0x10284eaa4
10284ea94:	ldr	x4, [sp, #0xc8]
10284ea98:	ldr	x5, [x4, #0x100]
10284ea9c:	bl	0x100091de0
10284eaa0:	stp	x0, x5, [x25]
10284eaa4:	str	x0, [x4, #0x100]
10284eaa8:	mov	x1, x4
10284eaac:	ldr	x2, [sp, #0x78]
10284eab0:	ldr	x3, [sp, #0x48]
10284eab4:	ldr	x1, [x1, #0xf8]
10284eab8:	adrp	x0, 22808 ; 0x108166000
10284eabc:	add	x0, x0, #0xad0
10284eac0:	bl	0x10000ad40
10284eac4:	ldr	x3, [sp, #0xd8]
10284eac8:	str	x3, [x0, #0x8]
10284eacc:	adrp	x27, 39524 ; 0x10c2b2000
10284ead0:	ldr	w4, [x27, #0x360]
10284ead4:	cbnz	w4, 0x10284eae0
10284ead8:	ldr	x2, [sp, #0xd0]
10284eadc:	b	0x10284eaf0
10284eae0:	ldr	x4, [x0]
10284eae4:	bl	0x100091de0
10284eae8:	ldr	x2, [sp, #0xd0]
10284eaec:	stp	x2, x4, [x25]
10284eaf0:	str	x2, [x0]
10284eaf4:	ldr	x4, [sp, #0xc8]
10284eaf8:	ldr	x1, [x4, #0x100]
10284eafc:	adrp	x0, 22808 ; 0x108166000
10284eb00:	add	x0, x0, #0xad0
10284eb04:	bl	0x10000ad40
10284eb08:	ldr	x3, [sp, #0x48]
10284eb0c:	str	x3, [x0, #0x8]
10284eb10:	adrp	x27, 39524 ; 0x10c2b2000
10284eb14:	ldr	w4, [x27, #0x360]
10284eb18:	cbnz	w4, 0x10284eb24
10284eb1c:	ldr	x2, [sp, #0x78]
10284eb20:	b	0x10284eb34
10284eb24:	ldr	x4, [x0]
10284eb28:	bl	0x100091de0
10284eb2c:	ldr	x2, [sp, #0x78]
10284eb30:	stp	x2, x4, [x25]
10284eb34:	str	x2, [x0]
10284eb38:	ldr	x4, [sp, #0xc8]
10284eb3c:	ldr	x1, [x4, #0xf0]
10284eb40:	adrp	x0, 22791 ; 0x108155000
10284eb44:	add	x0, x0, #0x4f8
10284eb48:	bl	0x10000aaa0
10284eb4c:	tbnz	w1, #0x0, 0x10284ed68
10284eb50:	ldr	x0, [sp, #0xc8]
10284eb54:	ldr	x2, [x0, #0x28]
10284eb58:	cbnz	x2, 0x10284eb68
10284eb5c:	mov	x1, xzr
10284eb60:	mov	x2, xzr
10284eb64:	b	0x10284eb78
10284eb68:	bl	0x10284c1d0
10284eb6c:	mov	x2, x1
10284eb70:	mov	x1, x0
10284eb74:	ldr	x0, [sp, #0xc8]
10284eb78:	str	x2, [sp, #0x40]
10284eb7c:	str	x1, [sp, #0x58]
10284eb80:	ldp	x2, x3, [x0, #0xa8]
10284eb84:	str	x2, [sp, #0x50]
10284eb88:	str	x3, [sp, #0x80]
10284eb8c:	adrp	x0, 22430 ; 0x107fec000
10284eb90:	add	x0, x0, #0x3c8
10284eb94:	mov	x1, xzr
10284eb98:	bl	0x1000179f0
10284eb9c:	str	x0, [sp, #0x88]
10284eba0:	adrp	x0, 26107 ; 0x108e49000
10284eba4:	add	x0, x0, #0xb70
10284eba8:	bl	0x100021410
10284ebac:	ldr	x2, [sp, #0x50]
10284ebb0:	str	x2, [x0]
10284ebb4:	adrp	x27, 39524 ; 0x10c2b2000
10284ebb8:	ldr	w2, [x27, #0x360]
10284ebbc:	cbnz	w2, 0x10284ebd4
10284ebc0:	ldr	x1, [sp, #0x80]
10284ebc4:	ldr	x2, [sp, #0x58]
10284ebc8:	ldr	x3, [sp, #0x78]
10284ebcc:	ldr	x4, [sp, #0x88]
10284ebd0:	b	0x10284ebf0
10284ebd4:	bl	0x100091e00
10284ebd8:	ldr	x1, [sp, #0x80]
10284ebdc:	ldr	x2, [sp, #0x58]
10284ebe0:	stp	x1, x2, [x25]
10284ebe4:	ldr	x3, [sp, #0x78]
10284ebe8:	ldr	x4, [sp, #0x88]
10284ebec:	stp	x3, x4, [x25, #0x10]
10284ebf0:	str	x0, [sp, #0x60]
10284ebf4:	stp	x1, x2, [x0, #0x8]
10284ebf8:	ldr	x1, [sp, #0x40]
10284ebfc:	stp	x1, x3, [x0, #0x18]
10284ec00:	ldr	x1, [sp, #0x48]
10284ec04:	stp	x1, x4, [x0, #0x28]
10284ec08:	stp	x3, x1, [x0, #0xb0]
10284ec0c:	bl	0x1000876c0
10284ec10:	adrp	x27, 39524 ; 0x10c2b2000
10284ec14:	ldr	w1, [x27, #0x360]
10284ec18:	cbnz	w1, 0x10284ec24
10284ec1c:	ldr	x1, [sp, #0x60]
10284ec20:	b	0x10284ec34
10284ec24:	ldr	x1, [sp, #0x60]
10284ec28:	ldr	x2, [x1, #0xd8]
10284ec2c:	bl	0x100091de0
10284ec30:	stp	x0, x2, [x25]
10284ec34:	str	x0, [x1, #0xd8]
10284ec38:	bl	0x1000876c0
10284ec3c:	adrp	x27, 39524 ; 0x10c2b2000
10284ec40:	ldr	w1, [x27, #0x360]
10284ec44:	cbnz	w1, 0x10284ec54
10284ec48:	ldr	x3, [sp, #0x60]
10284ec4c:	ldr	x5, [sp, #0xd0]
10284ec50:	b	0x10284ec70
10284ec54:	ldr	x3, [sp, #0x60]
10284ec58:	ldr	x4, [x3, #0x80]
10284ec5c:	ldr	x5, [x3, #0xe8]
10284ec60:	bl	0x100091e00
10284ec64:	stp	x0, x5, [x25]
10284ec68:	ldr	x5, [sp, #0xd0]
10284ec6c:	stp	x5, x4, [x25, #0x10]
10284ec70:	str	x0, [x3, #0xe8]
10284ec74:	orr	x4, xzr, #0x1
10284ec78:	str	w4, [x3, #0xe0]
10284ec7c:	ldr	x4, [sp, #0xd8]
10284ec80:	stp	x5, x4, [x3, #0x80]
10284ec84:	ldr	x4, [sp, #0xc8]
10284ec88:	ldr	x5, [x4, #0xb8]
10284ec8c:	adrp	x27, 39524 ; 0x10c2b2000
10284ec90:	ldr	w6, [x27, #0x360]
10284ec94:	cbz	w6, 0x10284eca4
10284ec98:	ldr	x6, [x3, #0x38]
10284ec9c:	bl	0x100091de0
10284eca0:	stp	x5, x6, [x25]
10284eca4:	str	x5, [x3, #0x38]
10284eca8:	ldr	x5, [x4, #0x90]
10284ecac:	adrp	x27, 39524 ; 0x10c2b2000
10284ecb0:	ldr	w6, [x27, #0x360]
10284ecb4:	cbz	w6, 0x10284ecc4
10284ecb8:	ldr	x6, [x3, #0x48]
10284ecbc:	bl	0x100091de0
10284ecc0:	stp	x5, x6, [x25]
10284ecc4:	str	x5, [x3, #0x48]
10284ecc8:	orr	x0, xzr, #0x20
10284eccc:	adrp	x1, 24580 ; 0x108852000
10284ecd0:	add	x1, x1, #0x728
10284ecd4:	orr	x2, xzr, #0x1
10284ecd8:	bl	0x100022410
10284ecdc:	adrp	x3, 13 ; 0x10285b000
10284ece0:	add	x3, x3, #0x1b0
10284ece4:	str	x3, [x0]
10284ece8:	adrp	x27, 39524 ; 0x10c2b2000
10284ecec:	ldr	w3, [x27, #0x360]
10284ecf0:	cbnz	w3, 0x10284ed04
10284ecf4:	ldr	x2, [sp, #0x78]
10284ecf8:	ldr	x4, [sp, #0x60]
10284ecfc:	ldr	x6, [sp, #0xc8]
10284ed00:	b	0x10284ed20
10284ed04:	ldr	x4, [sp, #0x60]
10284ed08:	ldr	x5, [x4, #0x40]
10284ed0c:	bl	0x100091e00
10284ed10:	ldr	x6, [sp, #0xc8]
10284ed14:	ldr	x2, [sp, #0x78]
10284ed18:	stp	x6, x2, [x25]
10284ed1c:	stp	x0, x5, [x25, #0x10]
10284ed20:	stp	x6, x2, [x0, #0x8]
10284ed24:	ldr	x3, [sp, #0x48]
10284ed28:	str	x3, [x0, #0x18]
10284ed2c:	str	x0, [x4, #0x40]
10284ed30:	ldr	x1, [x6, #0xf0]
10284ed34:	adrp	x0, 22791 ; 0x108155000
10284ed38:	add	x0, x0, #0x4f8
10284ed3c:	bl	0x10000ad40
10284ed40:	adrp	x27, 39524 ; 0x10c2b2000
10284ed44:	ldr	w4, [x27, #0x360]
10284ed48:	cbnz	w4, 0x10284ed54
10284ed4c:	ldr	x2, [sp, #0x60]
10284ed50:	b	0x10284ed64
10284ed54:	ldr	x1, [x0]
10284ed58:	bl	0x100091de0
10284ed5c:	ldr	x2, [sp, #0x60]
10284ed60:	stp	x2, x1, [x25]
10284ed64:	str	x2, [x0]
10284ed68:	ldr	x0, [sp, #0x78]
10284ed6c:	ldr	x1, [sp, #0x48]
10284ed70:	stp	x0, x1, [sp, #0x68]
10284ed74:	strb	wzr, [sp, #0x3f]
10284ed78:	ldr	x26, [sp, #0xb0]
10284ed7c:	ldr	x0, [x26]
10284ed80:	blr	x0
10284ed84:	ldp	x0, x1, [sp, #0x68]
10284ed88:	ldur	x29, [sp, #-0x8]
10284ed8c:	ldr	x30, [sp], #0xc0
10284ed90:	ret
10284ed94:	bl	0x10004cdc0
10284ed98:	ldp	x0, x1, [sp, #0x68]
10284ed9c:	ldur	x29, [sp, #-0x8]
10284eda0:	ldr	x30, [sp], #0xc0
10284eda4:	ret
10284eda8:	stp	x0, x1, [sp, #0x8]
10284edac:	stp	x2, x3, [sp, #0x18]
10284edb0:	str	x4, [sp, #0x28]
10284edb4:	mov	x3, x30
10284edb8:	bl	0x10008fe50
10284edbc:	ldp	x0, x1, [sp, #0x8]
10284edc0:	ldp	x2, x3, [sp, #0x18]
10284edc4:	ldr	x4, [sp, #0x28]
10284edc8:	b	0x10284e980
10284edcc:	udf	#0x0

# ====== 0x10284edd0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).HasConversation ======
10284edd0:	ldr	x16, [x28, #0x10]
10284edd4:	cmp	sp, x16
10284edd8:	b.ls	0x10284eec4
10284eddc:	str	x30, [sp, #-0x40]!
10284ede0:	stur	x29, [sp, #-0x8]
10284ede4:	sub	x29, sp, #0x8
10284ede8:	stp	x1, x2, [sp, #0x50]
10284edec:	str	x3, [sp, #0x60]
10284edf0:	cbz	x4, 0x10284eeb4
10284edf4:	str	x0, [sp, #0x48]
10284edf8:	stp	x3, x4, [sp, #0x60]
10284edfc:	stp	x1, x2, [sp, #0x50]
10284ee00:	bl	0x10284a880
10284ee04:	cbnz	x0, 0x10284eea4
10284ee08:	ldr	x0, [sp, #0x48]
10284ee0c:	ldp	x1, x2, [sp, #0x60]
10284ee10:	bl	0x10284eef0
10284ee14:	str	x0, [sp, #0x30]
10284ee18:	ldp	x0, x1, [sp, #0x48]
10284ee1c:	ldp	x2, x3, [sp, #0x58]
10284ee20:	ldr	x4, [sp, #0x68]
10284ee24:	bl	0x10284e1b0
10284ee28:	ldr	x2, [sp, #0x30]
10284ee2c:	cbz	x2, 0x10284ee44
10284ee30:	cbnz	x1, 0x10284ee48
10284ee34:	orr	x0, xzr, #0x1
10284ee38:	ldur	x29, [sp, #-0x8]
10284ee3c:	ldr	x30, [sp], #0x40
10284ee40:	ret
10284ee44:	cbz	x1, 0x10284ee94
10284ee48:	ldr	x5, [sp, #0x48]
10284ee4c:	ldp	x5, x6, [x5, #0xa8]
10284ee50:	ldr	x5, [x5, #0x30]
10284ee54:	ldr	x2, [sp, #0x58]
10284ee58:	mov	x3, x0
10284ee5c:	mov	x4, x1
10284ee60:	mov	x0, x6
10284ee64:	ldr	x1, [sp, #0x50]
10284ee68:	blr	x5
10284ee6c:	cbz	x1, 0x10284ee88
10284ee70:	ldr	x1, [sp, #0x30]
10284ee74:	cmp	x1, #0x0
10284ee78:	cset	x0, ne
10284ee7c:	ldur	x29, [sp, #-0x8]
10284ee80:	ldr	x30, [sp], #0x40
10284ee84:	ret
10284ee88:	ldur	x29, [sp, #-0x8]
10284ee8c:	ldr	x30, [sp], #0x40
10284ee90:	ret
10284ee94:	mov	x0, xzr
10284ee98:	ldur	x29, [sp, #-0x8]
10284ee9c:	ldr	x30, [sp], #0x40
10284eea0:	ret
10284eea4:	mov	x0, xzr
10284eea8:	ldur	x29, [sp, #-0x8]
10284eeac:	ldr	x30, [sp], #0x40
10284eeb0:	ret
10284eeb4:	mov	x0, xzr
10284eeb8:	ldur	x29, [sp, #-0x8]
10284eebc:	ldr	x30, [sp], #0x40
10284eec0:	ret
10284eec4:	stp	x0, x1, [sp, #0x8]
10284eec8:	stp	x2, x3, [sp, #0x18]
10284eecc:	str	x4, [sp, #0x28]
10284eed0:	mov	x3, x30
10284eed4:	bl	0x10008fe50
10284eed8:	ldp	x0, x1, [sp, #0x8]
10284eedc:	ldp	x2, x3, [sp, #0x18]
10284eee0:	ldr	x4, [sp, #0x28]
10284eee4:	b	0x10284edd0
10284eee8:	udf	#0x0
10284eeec:	udf	#0x0

# ====== 0x10284eef0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).lookup ======
10284eef0:	ldr	x16, [x28, #0x10]
10284eef4:	cmp	sp, x16
10284eef8:	b.ls	0x10284efec
10284eefc:	str	x30, [sp, #-0x60]!
10284ef00:	stur	x29, [sp, #-0x8]
10284ef04:	sub	x29, sp, #0x8
10284ef08:	str	x1, [sp, #0x70]
10284ef0c:	str	xzr, [sp, #0x50]
10284ef10:	strb	wzr, [sp, #0x37]
10284ef14:	str	xzr, [sp, #0x38]
10284ef18:	ldrsb	x27, [x0]
10284ef1c:	add	x4, x0, #0xe8
10284ef20:	adrp	x27, 39520 ; 0x10c2ae000
10284ef24:	ldrb	w5, [x27, #0x78e]
10284ef28:	tbz	w5, #0x0, 0x10284ef3c
10284ef2c:	orr	x5, xzr, #0x1
10284ef34:	add	x6, x6, x5
10284ef38:	b	0x10284ef50
10284ef3c:	orr	x5, xzr, #0x1
10284ef40:	ldaxr	w6, [x4]
10284ef44:	add	x6, x6, x5
10284ef48:	stlxr	w27, w6, [x4]
10284ef4c:	cbnz	x27, 0x10284ef40
10284ef50:	tbz	w6, #0x1f, 0x10284ef74
10284ef54:	str	x0, [sp, #0x68]
10284ef58:	stp	x1, x2, [sp, #0x70]
10284ef5c:	add	x0, x0, #0xe4
10284ef60:	mov	x1, xzr
10284ef64:	mov	x2, xzr
10284ef68:	bl	0x10008b640
10284ef6c:	ldp	x0, x1, [sp, #0x68]
10284ef70:	ldr	x2, [sp, #0x78]
10284ef74:	add	x4, x0, #0xd8
10284ef78:	adrp	x5, 13 ; 0x10285b000
10284ef7c:	add	x5, x5, #0x2c0
10284ef80:	stp	x5, x4, [sp, #0x40]
10284ef84:	add	x4, sp, #0x40
10284ef88:	str	x4, [sp, #0x50]
10284ef8c:	orr	x4, xzr, #0x1
10284ef90:	strb	w4, [sp, #0x37]
10284ef94:	ldr	x4, [x0, #0xf0]
10284ef98:	adrp	x0, 22791 ; 0x108155000
10284ef9c:	add	x0, x0, #0x4f8
10284efa0:	mov	x3, x2
10284efa4:	mov	x2, x1
10284efa8:	mov	x1, x4
10284efac:	bl	0x10000a840
10284efb0:	ldr	x4, [x0]
10284efb4:	str	x4, [sp, #0x38]
10284efb8:	strb	wzr, [sp, #0x37]
10284efbc:	ldr	x26, [sp, #0x50]
10284efc0:	ldr	x4, [x26]
10284efc4:	blr	x4
10284efc8:	ldr	x0, [sp, #0x38]
10284efcc:	ldur	x29, [sp, #-0x8]
10284efd0:	ldr	x30, [sp], #0x60
10284efd4:	ret
10284efd8:	bl	0x10004cdc0
10284efdc:	ldr	x0, [sp, #0x38]
10284efe0:	ldur	x29, [sp, #-0x8]
10284efe4:	ldr	x30, [sp], #0x60
10284efe8:	ret
10284efec:	stp	x0, x1, [sp, #0x8]
10284eff0:	str	x2, [sp, #0x18]
10284eff4:	mov	x3, x30
10284eff8:	bl	0x10008fe50
10284effc:	ldp	x0, x1, [sp, #0x8]
10284f000:	ldr	x2, [sp, #0x18]
10284f004:	b	0x10284eef0
10284f008:	udf	#0x0
10284f00c:	udf	#0x0

# ====== 0x10284f010  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).session ======
10284f010:	ldr	x16, [x28, #0x10]
10284f014:	sub	x17, sp, #0x90
10284f018:	cmp	x17, x16
10284f01c:	b.ls	0x10284f5e0
10284f020:	sub	x20, sp, #0x110
10284f024:	stp	x29, x30, [x20, #-0x8]
10284f028:	mov	sp, x20
10284f02c:	sub	x29, sp, #0x8
10284f030:	str	xzr, [sp, #0x100]
10284f034:	str	x0, [sp, #0x118]
10284f038:	stp	x3, x4, [sp, #0x130]
10284f03c:	stp	x1, x2, [sp, #0x120]
10284f040:	strb	wzr, [sp, #0x3f]
10284f044:	str	xzr, [sp, #0xa0]
10284f048:	stp	xzr, xzr, [sp, #0x70]
10284f04c:	mov	x1, x3
10284f050:	mov	x2, x4
10284f054:	bl	0x10284eef0
10284f058:	cbnz	x0, 0x10284f5a8
10284f05c:	ldp	x0, x1, [sp, #0x118]
10284f060:	ldp	x2, x3, [sp, #0x128]
10284f064:	ldr	x4, [sp, #0x138]
10284f068:	bl	0x10284f610
10284f06c:	cbz	x1, 0x10284f4f4
10284f070:	ldr	x2, [sp, #0x120]
10284f074:	cbz	x2, 0x10284f080
10284f078:	ldr	x3, [sp, #0x128]
10284f07c:	b	0x10284f090
10284f080:	adrp	x2, 26446 ; 0x108f9d000
10284f084:	add	x2, x2, #0x628
10284f088:	adrp	x3, 39519 ; 0x10c2ae000
10284f08c:	add	x3, x3, #0x780
10284f090:	str	x1, [sp, #0x60]
10284f094:	str	x0, [sp, #0xa8]
10284f098:	ldr	x5, [sp, #0x118]
10284f09c:	ldp	x5, x6, [x5, #0xa8]
10284f0a0:	ldr	x5, [x5, #0x30]
10284f0a4:	mov	x4, x1
10284f0a8:	mov	x1, x2
10284f0ac:	mov	x2, x3
10284f0b0:	mov	x3, x0
10284f0b4:	mov	x0, x6
10284f0b8:	blr	x5
10284f0bc:	tbnz	w0, #0x0, 0x10284f0c4
10284f0c0:	cbz	x1, 0x10284f440
10284f0c4:	ldr	x1, [sp, #0x118]
10284f0c8:	add	x0, x1, #0xd8
10284f0cc:	str	x0, [sp, #0xf8]
10284f0d0:	bl	0x10009c2b0
10284f0d4:	adrp	x1, 12 ; 0x10285b000
10284f0d8:	add	x1, x1, #0x340
10284f0dc:	ldr	x2, [sp, #0xf8]
10284f0e0:	stp	x1, x2, [sp, #0xd0]
10284f0e4:	add	x1, sp, #0xd0
10284f0e8:	str	x1, [sp, #0x100]
10284f0ec:	orr	x1, xzr, #0x1
10284f0f0:	strb	w1, [sp, #0x3f]
10284f0f4:	ldr	x1, [sp, #0x118]
10284f0f8:	ldr	x1, [x1, #0x100]
10284f0fc:	adrp	x0, 22807 ; 0x108166000
10284f100:	add	x0, x0, #0xad0
10284f104:	ldr	x2, [sp, #0xa8]
10284f108:	ldr	x3, [sp, #0x60]
10284f10c:	bl	0x10000aaa0
10284f110:	tbz	w1, #0x0, 0x10284f3a0
10284f114:	ldr	x4, [sp, #0x118]
10284f118:	ldr	x1, [x4, #0xf0]
10284f11c:	adrp	x0, 22790 ; 0x108155000
10284f120:	add	x0, x0, #0x4f8
10284f124:	ldp	x2, x3, [sp, #0x130]
10284f128:	bl	0x10000aaa0
10284f12c:	tbnz	w1, #0x0, 0x10284f370
10284f130:	ldr	x0, [sp, #0x118]
10284f134:	ldr	x2, [x0, #0x28]
10284f138:	cbnz	x2, 0x10284f148
10284f13c:	mov	x1, xzr
10284f140:	mov	x2, xzr
10284f144:	b	0x10284f158
10284f148:	bl	0x10284c1d0
10284f14c:	mov	x2, x1
10284f150:	mov	x1, x0
10284f154:	ldr	x0, [sp, #0x118]
10284f158:	str	x2, [sp, #0x40]
10284f15c:	str	x1, [sp, #0x80]
10284f160:	ldp	x2, x3, [x0, #0xa8]
10284f164:	str	x2, [sp, #0x68]
10284f168:	str	x3, [sp, #0xb8]
10284f16c:	adrp	x0, 22429 ; 0x107fec000
10284f170:	add	x0, x0, #0x3c8
10284f174:	mov	x1, xzr
10284f178:	bl	0x1000179f0
10284f17c:	str	x0, [sp, #0xf0]
10284f180:	adrp	x0, 26106 ; 0x108e49000
10284f184:	add	x0, x0, #0xb70
10284f188:	bl	0x100021410
10284f18c:	ldr	x2, [sp, #0x68]
10284f190:	str	x2, [x0]
10284f194:	adrp	x27, 39523 ; 0x10c2b2000
10284f198:	ldr	w2, [x27, #0x360]
10284f19c:	cbnz	w2, 0x10284f1b4
10284f1a0:	ldr	x1, [sp, #0xb8]
10284f1a4:	ldr	x2, [sp, #0x80]
10284f1a8:	ldr	x3, [sp, #0x130]
10284f1ac:	ldr	x4, [sp, #0xf0]
10284f1b0:	b	0x10284f1d0
10284f1b4:	bl	0x100091e00
10284f1b8:	ldr	x1, [sp, #0xb8]
10284f1bc:	ldr	x2, [sp, #0x80]
10284f1c0:	stp	x1, x2, [x25]
10284f1c4:	ldr	x3, [sp, #0x130]
10284f1c8:	ldr	x4, [sp, #0xf0]
10284f1cc:	stp	x3, x4, [x25, #0x10]
10284f1d0:	str	x0, [sp, #0xb0]
10284f1d4:	stp	x1, x2, [x0, #0x8]
10284f1d8:	ldr	x1, [sp, #0x40]
10284f1dc:	stp	x1, x3, [x0, #0x18]
10284f1e0:	ldr	x1, [sp, #0x138]
10284f1e4:	stp	x1, x4, [x0, #0x28]
10284f1e8:	stp	x3, x1, [x0, #0xb0]
10284f1ec:	bl	0x1000876c0
10284f1f0:	adrp	x27, 39523 ; 0x10c2b2000
10284f1f4:	ldr	w1, [x27, #0x360]
10284f1f8:	cbnz	w1, 0x10284f204
10284f1fc:	ldr	x1, [sp, #0xb0]
10284f200:	b	0x10284f214
10284f204:	ldr	x1, [sp, #0xb0]
10284f208:	ldr	x2, [x1, #0xd8]
10284f20c:	bl	0x100091de0
10284f210:	stp	x0, x2, [x25]
10284f214:	str	x0, [x1, #0xd8]
10284f218:	bl	0x1000876c0
10284f21c:	adrp	x27, 39523 ; 0x10c2b2000
10284f220:	ldr	w1, [x27, #0x360]
10284f224:	cbnz	w1, 0x10284f230
10284f228:	ldp	x5, x3, [sp, #0xa8]
10284f22c:	b	0x10284f24c
10284f230:	ldr	x3, [sp, #0xb0]
10284f234:	ldr	x4, [x3, #0x80]
10284f238:	ldr	x5, [x3, #0xe8]
10284f23c:	bl	0x100091e00
10284f240:	stp	x0, x5, [x25]
10284f244:	ldr	x5, [sp, #0xa8]
10284f248:	stp	x5, x4, [x25, #0x10]
10284f24c:	str	x0, [x3, #0xe8]
10284f250:	orr	x4, xzr, #0x1
10284f254:	str	w4, [x3, #0xe0]
10284f258:	ldr	x4, [sp, #0x60]
10284f25c:	stp	x5, x4, [x3, #0x80]
10284f260:	ldr	x4, [sp, #0x118]
10284f264:	ldr	x5, [x4, #0xb8]
10284f268:	adrp	x27, 39523 ; 0x10c2b2000
10284f26c:	ldr	w6, [x27, #0x360]
10284f270:	cbz	w6, 0x10284f280
10284f274:	ldr	x6, [x3, #0x38]
10284f278:	bl	0x100091de0
10284f27c:	stp	x5, x6, [x25]
10284f280:	str	x5, [x3, #0x38]
10284f284:	ldr	x5, [x4, #0x90]
10284f288:	adrp	x27, 39523 ; 0x10c2b2000
10284f28c:	ldr	w6, [x27, #0x360]
10284f290:	cbz	w6, 0x10284f2a0
10284f294:	ldr	x6, [x3, #0x48]
10284f298:	bl	0x100091de0
10284f29c:	stp	x5, x6, [x25]
10284f2a0:	str	x5, [x3, #0x48]
10284f2a4:	orr	x0, xzr, #0x20
10284f2a8:	adrp	x1, 24579 ; 0x108852000
10284f2ac:	add	x1, x1, #0x728
10284f2b0:	orr	x2, xzr, #0x1
10284f2b4:	bl	0x100022410
10284f2b8:	adrp	x3, 12 ; 0x10285b000
10284f2bc:	add	x3, x3, #0x1b0
10284f2c0:	str	x3, [x0]
10284f2c4:	adrp	x27, 39523 ; 0x10c2b2000
10284f2c8:	ldr	w3, [x27, #0x360]
10284f2cc:	cbnz	w3, 0x10284f2e0
10284f2d0:	ldr	x2, [sp, #0x130]
10284f2d4:	ldr	x4, [sp, #0xb0]
10284f2d8:	ldr	x6, [sp, #0x118]
10284f2dc:	b	0x10284f2fc
10284f2e0:	ldr	x4, [sp, #0xb0]
10284f2e4:	ldr	x5, [x4, #0x40]
10284f2e8:	bl	0x100091e00
10284f2ec:	ldr	x6, [sp, #0x118]
10284f2f0:	ldr	x2, [sp, #0x130]
10284f2f4:	stp	x6, x2, [x25]
10284f2f8:	stp	x0, x5, [x25, #0x10]
10284f2fc:	stp	x6, x2, [x0, #0x8]
10284f300:	ldr	x3, [sp, #0x138]
10284f304:	str	x3, [x0, #0x18]
10284f308:	str	x0, [x4, #0x40]
10284f30c:	ldr	x1, [x6, #0xf0]
10284f310:	adrp	x0, 22790 ; 0x108155000
10284f314:	add	x0, x0, #0x4f8
10284f318:	bl	0x10000ad40
10284f31c:	adrp	x27, 39523 ; 0x10c2b2000
10284f320:	ldr	w4, [x27, #0x360]
10284f324:	cbnz	w4, 0x10284f330
10284f328:	ldr	x2, [sp, #0xb0]
10284f32c:	b	0x10284f340
10284f330:	ldr	x1, [x0]
10284f334:	bl	0x100091de0
10284f338:	ldr	x2, [sp, #0xb0]
10284f33c:	stp	x2, x1, [x25]
10284f340:	str	x2, [x0]
10284f344:	str	x2, [sp, #0xa0]
10284f348:	stp	xzr, xzr, [sp, #0x70]
10284f34c:	strb	wzr, [sp, #0x3f]
10284f350:	ldr	x26, [sp, #0x100]
10284f354:	ldr	x0, [x26]
10284f358:	blr	x0
10284f35c:	ldp	x1, x2, [sp, #0x70]
10284f360:	ldr	x0, [sp, #0xa0]
10284f364:	ldp	x29, x30, [sp, #-0x8]
10284f368:	add	sp, sp, #0x110
10284f36c:	ret
10284f370:	ldr	x0, [x0]
10284f374:	str	x0, [sp, #0xa0]
10284f378:	stp	xzr, xzr, [sp, #0x70]
10284f37c:	strb	wzr, [sp, #0x3f]
10284f380:	ldr	x26, [sp, #0x100]
10284f384:	ldr	x0, [x26]
10284f388:	blr	x0
10284f38c:	ldp	x1, x2, [sp, #0x70]
10284f390:	ldr	x0, [sp, #0xa0]
10284f394:	ldp	x29, x30, [sp, #-0x8]
10284f398:	add	sp, sp, #0x110
10284f39c:	ret
10284f3a0:	nop
10284f3a4:	orr	x0, xzr, #0x1
10284f3a8:	adrp	x1, 3160 ; 0x1034a7000
10284f3ac:	add	x1, x1, #0xf1c
10284f3b0:	orr	x2, xzr, #0x20
10284f3b4:	bl	0x1009658e0
10284f3b8:	str	x0, [sp, #0x50]
10284f3bc:	str	x1, [sp, #0x90]
10284f3c0:	nop
10284f3c4:	orr	x0, xzr, #0x40
10284f3c8:	adrp	x1, 25227 ; 0x108ada000
10284f3cc:	add	x1, x1, #0xac0
10284f3d0:	orr	x2, xzr, #0x1
10284f3d4:	bl	0x100022b20
10284f3d8:	mov	x3, #0xa
10284f3dc:	str	w3, [x0]
10284f3e0:	ldr	x3, [sp, #0x50]
10284f3e4:	str	x3, [x0, #0x8]
10284f3e8:	adrp	x27, 39523 ; 0x10c2b2000
10284f3ec:	ldr	w3, [x27, #0x360]
10284f3f0:	cbnz	w3, 0x10284f3fc
10284f3f4:	ldr	x1, [sp, #0x90]
10284f3f8:	b	0x10284f408
10284f3fc:	bl	0x100091dd0
10284f400:	ldr	x1, [sp, #0x90]
10284f404:	str	x1, [x25]
10284f408:	str	x1, [x0, #0x10]
10284f40c:	str	xzr, [sp, #0xa0]
10284f410:	adrp	x1, 26344 ; 0x108f37000
10284f414:	add	x1, x1, #0x88
10284f418:	stp	x1, x0, [sp, #0x70]
10284f41c:	strb	wzr, [sp, #0x3f]
10284f420:	ldr	x26, [sp, #0x100]
10284f424:	ldr	x0, [x26]
10284f428:	blr	x0
10284f42c:	ldp	x1, x2, [sp, #0x70]
10284f430:	ldr	x0, [sp, #0xa0]
10284f434:	ldp	x29, x30, [sp, #-0x8]
10284f438:	add	sp, sp, #0x110
10284f43c:	ret
10284f440:	stp	xzr, xzr, [sp, #0xc0]
10284f444:	ldp	x0, x1, [sp, #0x130]
10284f448:	bl	0x100086fc0
10284f44c:	adrp	x2, 23469 ; 0x1083fc000
10284f450:	add	x2, x2, #0xdc8
10284f454:	stp	x2, x0, [sp, #0xc0]
10284f458:	orr	x0, xzr, #0x1
10284f45c:	adrp	x1, 3062 ; 0x103445000
10284f460:	add	x1, x1, #0x60d
10284f464:	mov	x2, #0x17
10284f468:	add	x3, sp, #0xc0
10284f46c:	mov	x4, x0
10284f470:	mov	x5, x0
10284f474:	bl	0x100965a20
10284f478:	str	x0, [sp, #0x48]
10284f47c:	str	x1, [sp, #0x88]
10284f480:	orr	x0, xzr, #0x40
10284f484:	adrp	x1, 25227 ; 0x108ada000
10284f488:	add	x1, x1, #0xac0
10284f48c:	orr	x2, xzr, #0x1
10284f490:	bl	0x100022b20
10284f494:	mov	x2, #0x5
10284f498:	str	w2, [x0]
10284f49c:	ldr	x2, [sp, #0x48]
10284f4a0:	str	x2, [x0, #0x8]
10284f4a4:	adrp	x27, 39523 ; 0x10c2b2000
10284f4a8:	ldr	w2, [x27, #0x360]
10284f4ac:	cbnz	w2, 0x10284f4b8
10284f4b0:	ldr	x3, [sp, #0x88]
10284f4b4:	b	0x10284f4c4
10284f4b8:	bl	0x100091dd0
10284f4bc:	ldr	x3, [sp, #0x88]
10284f4c0:	str	x3, [x25]
10284f4c4:	str	x3, [x0, #0x10]
10284f4c8:	str	xzr, [sp, #0xa0]
10284f4cc:	adrp	x3, 26344 ; 0x108f37000
10284f4d0:	add	x3, x3, #0x88
10284f4d4:	stp	x3, x0, [sp, #0x70]
10284f4d8:	ldr	x1, [sp, #0x70]
10284f4dc:	ldr	x3, [sp, #0xa0]
10284f4e0:	mov	x2, x0
10284f4e4:	mov	x0, x3
10284f4e8:	ldp	x29, x30, [sp, #-0x8]
10284f4ec:	add	sp, sp, #0x110
10284f4f0:	ret
10284f4f4:	stp	xzr, xzr, [sp, #0xe0]
10284f4f8:	ldp	x0, x1, [sp, #0x130]
10284f4fc:	bl	0x100086fc0
10284f500:	adrp	x2, 23469 ; 0x1083fc000
10284f504:	add	x2, x2, #0xdc8
10284f508:	stp	x2, x0, [sp, #0xe0]
10284f50c:	orr	x0, xzr, #0x1
10284f510:	adrp	x1, 3062 ; 0x103445000
10284f514:	add	x1, x1, #0x60d
10284f518:	mov	x2, #0x17
10284f51c:	add	x3, sp, #0xe0
10284f520:	mov	x4, x0
10284f524:	mov	x5, x0
10284f528:	bl	0x100965a20
10284f52c:	str	x0, [sp, #0x58]
10284f530:	str	x1, [sp, #0x98]
10284f534:	orr	x0, xzr, #0x40
10284f538:	adrp	x1, 25227 ; 0x108ada000
10284f53c:	add	x1, x1, #0xac0
10284f540:	orr	x2, xzr, #0x1
10284f544:	bl	0x100022b20
10284f548:	mov	x2, #0x5
10284f54c:	str	w2, [x0]
10284f550:	ldr	x2, [sp, #0x58]
10284f554:	str	x2, [x0, #0x8]
10284f558:	adrp	x27, 39523 ; 0x10c2b2000
10284f55c:	ldr	w2, [x27, #0x360]
10284f560:	cbnz	w2, 0x10284f56c
10284f564:	ldr	x3, [sp, #0x98]
10284f568:	b	0x10284f578
10284f56c:	bl	0x100091dd0
10284f570:	ldr	x3, [sp, #0x98]
10284f574:	str	x3, [x25]
10284f578:	str	x3, [x0, #0x10]
10284f57c:	str	xzr, [sp, #0xa0]
10284f580:	adrp	x3, 26344 ; 0x108f37000
10284f584:	add	x3, x3, #0x88
10284f588:	stp	x3, x0, [sp, #0x70]
10284f58c:	ldr	x1, [sp, #0x70]
10284f590:	ldr	x3, [sp, #0xa0]
10284f594:	mov	x2, x0
10284f598:	mov	x0, x3
10284f59c:	ldp	x29, x30, [sp, #-0x8]
10284f5a0:	add	sp, sp, #0x110
10284f5a4:	ret
10284f5a8:	str	x0, [sp, #0xa0]
10284f5ac:	stp	xzr, xzr, [sp, #0x70]
10284f5b0:	ldr	x0, [sp, #0xa0]
10284f5b4:	mov	x1, xzr
10284f5b8:	mov	x2, xzr
10284f5bc:	ldp	x29, x30, [sp, #-0x8]
10284f5c0:	add	sp, sp, #0x110
10284f5c4:	ret
10284f5c8:	bl	0x10004cdc0
10284f5cc:	ldr	x0, [sp, #0xa0]
10284f5d0:	ldp	x1, x2, [sp, #0x70]
10284f5d4:	ldp	x29, x30, [sp, #-0x8]
10284f5d8:	add	sp, sp, #0x110
10284f5dc:	ret
10284f5e0:	stp	x0, x1, [sp, #0x8]
10284f5e4:	stp	x2, x3, [sp, #0x18]
10284f5e8:	str	x4, [sp, #0x28]
10284f5ec:	mov	x3, x30
10284f5f0:	bl	0x10008fe50
10284f5f4:	ldp	x0, x1, [sp, #0x8]
10284f5f8:	ldp	x2, x3, [sp, #0x18]
10284f5fc:	ldr	x4, [sp, #0x28]
10284f600:	b	0x10284f010
10284f604:	udf	#0x0
10284f608:	udf	#0x0
10284f60c:	udf	#0x0

# ====== 0x10284f610  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).resolveTask ======
10284f610:	ldr	x16, [x28, #0x10]
10284f614:	cmp	sp, x16
10284f618:	b.ls	0x10284f674
10284f61c:	str	x30, [sp, #-0x40]!
10284f620:	stur	x29, [sp, #-0x8]
10284f624:	sub	x29, sp, #0x8
10284f628:	str	x4, [sp, #0x68]
10284f62c:	str	x0, [sp, #0x48]
10284f630:	stp	x2, x3, [sp, #0x58]
10284f634:	str	x1, [sp, #0x50]
10284f638:	mov	x1, x3
10284f63c:	mov	x2, x4
10284f640:	bl	0x10284eef0
10284f644:	cbz	x0, 0x10284f658
10284f648:	bl	0x102858080
10284f64c:	ldur	x29, [sp, #-0x8]
10284f650:	ldr	x30, [sp], #0x40
10284f654:	ret
10284f658:	ldp	x0, x1, [sp, #0x48]
10284f65c:	ldp	x2, x3, [sp, #0x58]
10284f660:	ldr	x4, [sp, #0x68]
10284f664:	bl	0x10284e1b0
10284f668:	ldur	x29, [sp, #-0x8]
10284f66c:	ldr	x30, [sp], #0x40
10284f670:	ret
10284f674:	stp	x0, x1, [sp, #0x8]
10284f678:	stp	x2, x3, [sp, #0x18]
10284f67c:	str	x4, [sp, #0x28]
10284f680:	mov	x3, x30
10284f684:	bl	0x10008fe50
10284f688:	ldp	x0, x1, [sp, #0x8]
10284f68c:	ldp	x2, x3, [sp, #0x18]
10284f690:	ldr	x4, [sp, #0x28]
10284f694:	b	0x10284f610
10284f698:	udf	#0x0
10284f69c:	udf	#0x0

# ====== 0x10284f6a0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).StartCascade ======
10284f6a0:	ldr	x16, [x28, #0x10]
10284f6a4:	sub	x17, sp, #0x80
10284f6a8:	cmp	x17, x16
10284f6ac:	b.ls	0x10284fd20
10284f6b0:	sub	x20, sp, #0x100
10284f6b4:	stp	x29, x30, [x20, #-0x8]
10284f6b8:	mov	sp, x20
10284f6bc:	sub	x29, sp, #0x8
10284f6c0:	str	xzr, [sp, #0xf0]
10284f6c4:	str	x0, [sp, #0x108]
10284f6c8:	stp	x2, x3, [sp, #0x118]
10284f6cc:	str	x1, [sp, #0x110]
10284f6d0:	strb	wzr, [sp, #0x3f]
10284f6d4:	str	xzr, [sp, #0xa8]
10284f6d8:	stp	xzr, xzr, [sp, #0x70]
10284f6dc:	bl	0x10284d1b0
10284f6e0:	cbnz	x0, 0x10284fce4
10284f6e4:	ldr	x0, [sp, #0x120]
10284f6e8:	cbz	x0, 0x10284fc54
10284f6ec:	ldr	x5, [x0, #0x8]
10284f6f0:	cbz	x5, 0x10284f6fc
10284f6f4:	ldr	x5, [x5, #0x8]
10284f6f8:	b	0x10284f700
10284f6fc:	mov	x5, xzr
10284f700:	cbnz	x5, 0x10284f70c
10284f704:	ldr	x5, [x0, #0x70]
10284f708:	cbz	x5, 0x10284f750
10284f70c:	adrp	x27, 39184 ; 0x10c15f000
10284f710:	add	x27, x27, #0xc80
10284f714:	ldp	x1, x2, [x27]
10284f718:	orr	x0, xzr, #0x1
10284f71c:	adrp	x3, 3299 ; 0x103532000
10284f720:	add	x3, x3, #0xd33
10284f724:	mov	x4, #0x3a
10284f728:	bl	0x100965df0
10284f72c:	str	xzr, [sp, #0xa8]
10284f730:	stp	x0, x1, [sp, #0x70]
10284f734:	ldr	x5, [sp, #0xa8]
10284f738:	mov	x2, x1
10284f73c:	mov	x1, x0
10284f740:	mov	x0, x5
10284f744:	ldp	x29, x30, [sp, #-0x8]
10284f748:	add	sp, sp, #0x100
10284f74c:	ret
10284f750:	ldp	x0, x1, [sp, #0x108]
10284f754:	ldr	x2, [sp, #0x118]
10284f758:	bl	0x10284a880
10284f75c:	cbnz	x0, 0x10284fc30
10284f760:	ldr	x1, [sp, #0x120]
10284f764:	ldr	x1, [x1, #0x30]
10284f768:	cbz	x1, 0x10284f774
10284f76c:	ldp	x1, x2, [x1]
10284f770:	b	0x10284f77c
10284f774:	mov	x2, xzr
10284f778:	mov	x1, xzr
10284f77c:	cbnz	x2, 0x10284f78c
10284f780:	bl	0x10096bf60
10284f784:	mov	x2, x1
10284f788:	mov	x1, x0
10284f78c:	str	x2, [sp, #0x60]
10284f790:	str	x1, [sp, #0xb0]
10284f794:	ldr	x1, [sp, #0x108]
10284f798:	ldrsb	x27, [x1]
10284f79c:	add	x0, x1, #0xd8
10284f7a0:	str	x0, [sp, #0xe8]
10284f7a4:	bl	0x10009c2b0
10284f7a8:	adrp	x1, 12 ; 0x10285b000
10284f7ac:	add	x1, x1, #0x380
10284f7b0:	ldr	x2, [sp, #0xe8]
10284f7b4:	stp	x1, x2, [sp, #0xd0]
10284f7b8:	add	x1, sp, #0xd0
10284f7bc:	str	x1, [sp, #0xf0]
10284f7c0:	orr	x1, xzr, #0x1
10284f7c4:	strb	w1, [sp, #0x3f]
10284f7c8:	ldr	x0, [sp, #0x108]
10284f7cc:	ldr	x1, [x0, #0x28]
10284f7d0:	cbnz	x1, 0x10284f7e0
10284f7d4:	mov	x1, xzr
10284f7d8:	mov	x2, xzr
10284f7dc:	b	0x10284f7ec
10284f7e0:	bl	0x10284c1d0
10284f7e4:	mov	x2, x0
10284f7e8:	ldr	x0, [sp, #0x108]
10284f7ec:	cbnz	x1, 0x10284f890
10284f7f0:	nop
10284f7f4:	orr	x0, xzr, #0x1
10284f7f8:	adrp	x1, 3160 ; 0x1034a7000
10284f7fc:	add	x1, x1, #0xf1c
10284f800:	orr	x2, xzr, #0x20
10284f804:	bl	0x1009658e0
10284f808:	str	x0, [sp, #0x50]
10284f80c:	str	x1, [sp, #0x90]
10284f810:	nop
10284f814:	orr	x0, xzr, #0x40
10284f818:	adrp	x1, 25227 ; 0x108ada000
10284f81c:	add	x1, x1, #0xac0
10284f820:	orr	x2, xzr, #0x1
10284f824:	bl	0x100022b20
10284f828:	mov	x3, #0xa
10284f82c:	str	w3, [x0]
10284f830:	ldr	x3, [sp, #0x50]
10284f834:	str	x3, [x0, #0x8]
10284f838:	adrp	x27, 39523 ; 0x10c2b2000
10284f83c:	ldr	w3, [x27, #0x360]
10284f840:	cbnz	w3, 0x10284f84c
10284f844:	ldr	x1, [sp, #0x90]
10284f848:	b	0x10284f858
10284f84c:	bl	0x100091dd0
10284f850:	ldr	x1, [sp, #0x90]
10284f854:	str	x1, [x25]
10284f858:	str	x1, [x0, #0x10]
10284f85c:	str	xzr, [sp, #0xa8]
10284f860:	adrp	x1, 26344 ; 0x108f37000
10284f864:	add	x1, x1, #0x88
10284f868:	stp	x1, x0, [sp, #0x70]
10284f86c:	strb	wzr, [sp, #0x3f]
10284f870:	ldr	x26, [sp, #0xf0]
10284f874:	ldr	x0, [x26]
10284f878:	blr	x0
10284f87c:	ldp	x1, x2, [sp, #0x70]
10284f880:	ldr	x0, [sp, #0xa8]
10284f884:	ldp	x29, x30, [sp, #-0x8]
10284f888:	add	sp, sp, #0x100
10284f88c:	ret
10284f890:	str	x1, [sp, #0x40]
10284f894:	str	x2, [sp, #0x80]
10284f898:	ldr	x1, [x0, #0xf0]
10284f89c:	adrp	x0, 22790 ; 0x108155000
10284f8a0:	add	x0, x0, #0x4f8
10284f8a4:	ldr	x2, [sp, #0xb0]
10284f8a8:	ldr	x3, [sp, #0x60]
10284f8ac:	bl	0x10000aaa0
10284f8b0:	tbz	w1, #0x0, 0x10284f974
10284f8b4:	stp	xzr, xzr, [sp, #0xc0]
10284f8b8:	ldr	x0, [sp, #0xb0]
10284f8bc:	ldr	x1, [sp, #0x60]
10284f8c0:	bl	0x100086fc0
10284f8c4:	adrp	x2, 23469 ; 0x1083fc000
10284f8c8:	add	x2, x2, #0xdc8
10284f8cc:	stp	x2, x0, [sp, #0xc0]
10284f8d0:	orr	x0, xzr, #0x1
10284f8d4:	adrp	x1, 3143 ; 0x103496000
10284f8d8:	add	x1, x1, #0x502
10284f8dc:	orr	x2, xzr, #0x1e
10284f8e0:	add	x3, sp, #0xc0
10284f8e4:	mov	x4, x0
10284f8e8:	mov	x5, x0
10284f8ec:	bl	0x100965a20
10284f8f0:	str	x0, [sp, #0x48]
10284f8f4:	str	x1, [sp, #0x88]
10284f8f8:	orr	x0, xzr, #0x40
10284f8fc:	adrp	x1, 25227 ; 0x108ada000
10284f900:	add	x1, x1, #0xac0
10284f904:	orr	x2, xzr, #0x1
10284f908:	bl	0x100022b20
10284f90c:	orr	x2, xzr, #0x6
10284f910:	str	w2, [x0]
10284f914:	ldr	x2, [sp, #0x48]
10284f918:	str	x2, [x0, #0x8]
10284f91c:	adrp	x27, 39523 ; 0x10c2b2000
10284f920:	ldr	w2, [x27, #0x360]
10284f924:	cbnz	w2, 0x10284f930
10284f928:	ldr	x1, [sp, #0x88]
10284f92c:	b	0x10284f93c
10284f930:	bl	0x100091dd0
10284f934:	ldr	x1, [sp, #0x88]
10284f938:	str	x1, [x25]
10284f93c:	str	x1, [x0, #0x10]
10284f940:	str	xzr, [sp, #0xa8]
10284f944:	adrp	x1, 26344 ; 0x108f37000
10284f948:	add	x1, x1, #0x88
10284f94c:	stp	x1, x0, [sp, #0x70]
10284f950:	strb	wzr, [sp, #0x3f]
10284f954:	ldr	x26, [sp, #0xf0]
10284f958:	ldr	x0, [x26]
10284f95c:	blr	x0
10284f960:	ldp	x1, x2, [sp, #0x70]
10284f964:	ldr	x0, [sp, #0xa8]
10284f968:	ldp	x29, x30, [sp, #-0x8]
10284f96c:	add	sp, sp, #0x100
10284f970:	ret
10284f974:	ldr	x2, [sp, #0x108]
10284f978:	ldp	x2, x3, [x2, #0xa8]
10284f97c:	str	x2, [sp, #0x68]
10284f980:	str	x3, [sp, #0xb8]
10284f984:	nop
10284f988:	adrp	x0, 22429 ; 0x107fec000
10284f98c:	add	x0, x0, #0x3c8
10284f990:	mov	x1, xzr
10284f994:	bl	0x1000179f0
10284f998:	str	x0, [sp, #0xe0]
10284f99c:	adrp	x0, 26106 ; 0x108e49000
10284f9a0:	add	x0, x0, #0xb70
10284f9a4:	bl	0x100021410
10284f9a8:	ldr	x2, [sp, #0x68]
10284f9ac:	str	x2, [x0]
10284f9b0:	adrp	x27, 39523 ; 0x10c2b2000
10284f9b4:	ldr	w2, [x27, #0x360]
10284f9b8:	cbnz	w2, 0x10284f9d0
10284f9bc:	ldr	x1, [sp, #0xb8]
10284f9c0:	ldr	x2, [sp, #0x80]
10284f9c4:	ldr	x3, [sp, #0xb0]
10284f9c8:	ldr	x4, [sp, #0xe0]
10284f9cc:	b	0x10284f9ec
10284f9d0:	bl	0x100091e00
10284f9d4:	ldr	x1, [sp, #0xb8]
10284f9d8:	ldr	x2, [sp, #0x80]
10284f9dc:	stp	x1, x2, [x25]
10284f9e0:	ldr	x3, [sp, #0xb0]
10284f9e4:	ldr	x4, [sp, #0xe0]
10284f9e8:	stp	x3, x4, [x25, #0x10]
10284f9ec:	str	x0, [sp, #0xa0]
10284f9f0:	stp	x1, x2, [x0, #0x8]
10284f9f4:	ldr	x1, [sp, #0x40]
10284f9f8:	stp	x1, x3, [x0, #0x18]
10284f9fc:	ldr	x1, [sp, #0x60]
10284fa00:	stp	x1, x4, [x0, #0x28]
10284fa04:	stp	x3, x1, [x0, #0xb0]
10284fa08:	bl	0x1000876c0
10284fa0c:	adrp	x27, 39523 ; 0x10c2b2000
10284fa10:	ldr	w1, [x27, #0x360]
10284fa14:	cbnz	w1, 0x10284fa20
10284fa18:	ldr	x1, [sp, #0xa0]
10284fa1c:	b	0x10284fa30
10284fa20:	ldr	x1, [sp, #0xa0]
10284fa24:	ldr	x2, [x1, #0xd8]
10284fa28:	bl	0x100091de0
10284fa2c:	stp	x0, x2, [x25]
10284fa30:	str	x0, [x1, #0xd8]
10284fa34:	bl	0x1000876c0
10284fa38:	adrp	x27, 39523 ; 0x10c2b2000
10284fa3c:	ldr	w1, [x27, #0x360]
10284fa40:	cbnz	w1, 0x10284fa4c
10284fa44:	ldr	x3, [sp, #0xa0]
10284fa48:	b	0x10284fa64
10284fa4c:	ldr	x3, [sp, #0xa0]
10284fa50:	ldr	x4, [x3, #0x80]
10284fa54:	ldr	x5, [x3, #0xe8]
10284fa58:	bl	0x100091df0
10284fa5c:	stp	x0, x5, [x25]
10284fa60:	str	x4, [x25, #0x10]
10284fa64:	str	x0, [x3, #0xe8]
10284fa68:	orr	x4, xzr, #0x1
10284fa6c:	str	w4, [x3, #0xe0]
10284fa70:	stp	xzr, xzr, [x3, #0x80]
10284fa74:	ldr	x4, [sp, #0x108]
10284fa78:	ldr	x5, [x4, #0xb8]
10284fa7c:	adrp	x27, 39523 ; 0x10c2b2000
10284fa80:	ldr	w6, [x27, #0x360]
10284fa84:	cbz	w6, 0x10284fa94
10284fa88:	ldr	x6, [x3, #0x38]
10284fa8c:	bl	0x100091de0
10284fa90:	stp	x5, x6, [x25]
10284fa94:	str	x5, [x3, #0x38]
10284fa98:	ldr	x5, [x4, #0x90]
10284fa9c:	adrp	x27, 39523 ; 0x10c2b2000
10284faa0:	ldr	w6, [x27, #0x360]
10284faa4:	cbz	w6, 0x10284fab4
10284faa8:	ldr	x6, [x3, #0x48]
10284faac:	bl	0x100091de0
10284fab0:	stp	x5, x6, [x25]
10284fab4:	str	x5, [x3, #0x48]
10284fab8:	orr	x0, xzr, #0x20
10284fabc:	adrp	x1, 24579 ; 0x108852000
10284fac0:	add	x1, x1, #0x728
10284fac4:	orr	x2, xzr, #0x1
10284fac8:	bl	0x100022410
10284facc:	adrp	x3, 12 ; 0x10285b000
10284fad0:	add	x3, x3, #0x1b0
10284fad4:	str	x3, [x0]
10284fad8:	adrp	x27, 39523 ; 0x10c2b2000
10284fadc:	ldr	w3, [x27, #0x360]
10284fae0:	cbnz	w3, 0x10284faf4
10284fae4:	ldr	x2, [sp, #0xb0]
10284fae8:	ldr	x4, [sp, #0xa0]
10284faec:	ldr	x6, [sp, #0x108]
10284faf0:	b	0x10284fb10
10284faf4:	ldr	x4, [sp, #0xa0]
10284faf8:	ldr	x5, [x4, #0x40]
10284fafc:	bl	0x100091e00
10284fb00:	ldr	x6, [sp, #0x108]
10284fb04:	ldr	x2, [sp, #0xb0]
10284fb08:	stp	x6, x2, [x25]
10284fb0c:	stp	x0, x5, [x25, #0x10]
10284fb10:	stp	x6, x2, [x0, #0x8]
10284fb14:	ldr	x3, [sp, #0x60]
10284fb18:	str	x3, [x0, #0x18]
10284fb1c:	str	x0, [x4, #0x40]
10284fb20:	ldr	x1, [x6, #0xf0]
10284fb24:	adrp	x0, 22790 ; 0x108155000
10284fb28:	add	x0, x0, #0x4f8
10284fb2c:	bl	0x10000ad40
10284fb30:	adrp	x27, 39523 ; 0x10c2b2000
10284fb34:	ldr	w4, [x27, #0x360]
10284fb38:	cbnz	w4, 0x10284fb44
10284fb3c:	ldr	x4, [sp, #0xa0]
10284fb40:	b	0x10284fb54
10284fb44:	ldr	x3, [x0]
10284fb48:	bl	0x100091de0
10284fb4c:	ldr	x4, [sp, #0xa0]
10284fb50:	stp	x4, x3, [x25]
10284fb54:	str	x4, [x0]
10284fb58:	ldr	x3, [sp, #0x108]
10284fb5c:	ldr	x4, [x3, #0xf8]
10284fb60:	cbnz	x4, 0x10284fb90
10284fb64:	bl	0x1000876c0
10284fb68:	adrp	x27, 39523 ; 0x10c2b2000
10284fb6c:	ldr	w1, [x27, #0x360]
10284fb70:	cbnz	w1, 0x10284fb7c
10284fb74:	ldr	x3, [sp, #0x108]
10284fb78:	b	0x10284fb8c
10284fb7c:	ldr	x3, [sp, #0x108]
10284fb80:	ldr	x4, [x3, #0xf8]
10284fb84:	bl	0x100091de0
10284fb88:	stp	x0, x4, [x25]
10284fb8c:	str	x0, [x3, #0xf8]
10284fb90:	ldr	x4, [x3, #0x100]
10284fb94:	cbnz	x4, 0x10284fbc4
10284fb98:	bl	0x1000876c0
10284fb9c:	adrp	x27, 39523 ; 0x10c2b2000
10284fba0:	ldr	w1, [x27, #0x360]
10284fba4:	cbnz	w1, 0x10284fbb0
10284fba8:	ldr	x3, [sp, #0x108]
10284fbac:	b	0x10284fbc0
10284fbb0:	ldr	x3, [sp, #0x108]
10284fbb4:	ldr	x4, [x3, #0x100]
10284fbb8:	bl	0x100091de0
10284fbbc:	stp	x0, x4, [x25]
10284fbc0:	str	x0, [x3, #0x100]
10284fbc4:	orr	x0, xzr, #0x30
10284fbc8:	adrp	x1, 25236 ; 0x108ae3000
10284fbcc:	add	x1, x1, #0x5f8
10284fbd0:	orr	x2, xzr, #0x1
10284fbd4:	bl	0x100022750
10284fbd8:	ldr	x3, [sp, #0x60]
10284fbdc:	str	x3, [x0, #0x10]
10284fbe0:	adrp	x27, 39523 ; 0x10c2b2000
10284fbe4:	ldr	w3, [x27, #0x360]
10284fbe8:	cbnz	w3, 0x10284fbf4
10284fbec:	ldr	x1, [sp, #0xb0]
10284fbf0:	b	0x10284fc00
10284fbf4:	bl	0x100091dd0
10284fbf8:	ldr	x1, [sp, #0xb0]
10284fbfc:	str	x1, [x25]
10284fc00:	str	x1, [x0, #0x8]
10284fc04:	str	x0, [sp, #0xa8]
10284fc08:	stp	xzr, xzr, [sp, #0x70]
10284fc0c:	strb	wzr, [sp, #0x3f]
10284fc10:	ldr	x26, [sp, #0xf0]
10284fc14:	ldr	x0, [x26]
10284fc18:	blr	x0
10284fc1c:	ldp	x1, x2, [sp, #0x70]
10284fc20:	ldr	x0, [sp, #0xa8]
10284fc24:	ldp	x29, x30, [sp, #-0x8]
10284fc28:	add	sp, sp, #0x100
10284fc2c:	ret
10284fc30:	str	xzr, [sp, #0xa8]
10284fc34:	stp	x0, x1, [sp, #0x70]
10284fc38:	ldr	x3, [sp, #0xa8]
10284fc3c:	mov	x2, x1
10284fc40:	mov	x1, x0
10284fc44:	mov	x0, x3
10284fc48:	ldp	x29, x30, [sp, #-0x8]
10284fc4c:	add	sp, sp, #0x100
10284fc50:	ret
10284fc54:	orr	x0, xzr, #0x1
10284fc58:	adrp	x1, 3184 ; 0x1034bf000
10284fc5c:	add	x1, x1, #0x64e
10284fc60:	mov	x2, #0x23
10284fc64:	bl	0x1009658e0
10284fc68:	str	x0, [sp, #0x58]
10284fc6c:	str	x1, [sp, #0x98]
10284fc70:	orr	x0, xzr, #0x40
10284fc74:	adrp	x1, 25227 ; 0x108ada000
10284fc78:	add	x1, x1, #0xac0
10284fc7c:	orr	x2, xzr, #0x1
10284fc80:	bl	0x100022b20
10284fc84:	orr	x3, xzr, #0x3
10284fc88:	str	w3, [x0]
10284fc8c:	ldr	x3, [sp, #0x58]
10284fc90:	str	x3, [x0, #0x8]
10284fc94:	adrp	x27, 39523 ; 0x10c2b2000
10284fc98:	ldr	w3, [x27, #0x360]
10284fc9c:	cbnz	w3, 0x10284fca8
10284fca0:	ldr	x3, [sp, #0x98]
10284fca4:	b	0x10284fcb4
10284fca8:	bl	0x100091dd0
10284fcac:	ldr	x3, [sp, #0x98]
10284fcb0:	str	x3, [x25]
10284fcb4:	str	x3, [x0, #0x10]
10284fcb8:	str	xzr, [sp, #0xa8]
10284fcbc:	adrp	x3, 26344 ; 0x108f37000
10284fcc0:	add	x3, x3, #0x88
10284fcc4:	stp	x3, x0, [sp, #0x70]
10284fcc8:	ldr	x1, [sp, #0x70]
10284fccc:	ldr	x3, [sp, #0xa8]
10284fcd0:	mov	x2, x0
10284fcd4:	mov	x0, x3
10284fcd8:	ldp	x29, x30, [sp, #-0x8]
10284fcdc:	add	sp, sp, #0x100
10284fce0:	ret
10284fce4:	str	xzr, [sp, #0xa8]
10284fce8:	stp	x0, x1, [sp, #0x70]
10284fcec:	ldr	x3, [sp, #0xa8]
10284fcf0:	mov	x2, x1
10284fcf4:	mov	x1, x0
10284fcf8:	mov	x0, x3
10284fcfc:	ldp	x29, x30, [sp, #-0x8]
10284fd00:	add	sp, sp, #0x100
10284fd04:	ret
10284fd08:	bl	0x10004cdc0
10284fd0c:	ldr	x0, [sp, #0xa8]
10284fd10:	ldp	x1, x2, [sp, #0x70]
10284fd14:	ldp	x29, x30, [sp, #-0x8]
10284fd18:	add	sp, sp, #0x100
10284fd1c:	ret
10284fd20:	stp	x0, x1, [sp, #0x8]
10284fd24:	stp	x2, x3, [sp, #0x18]
10284fd28:	mov	x3, x30
10284fd2c:	bl	0x10008fe50
10284fd30:	ldp	x0, x1, [sp, #0x8]
10284fd34:	ldp	x2, x3, [sp, #0x18]
10284fd38:	b	0x10284f6a0
10284fd3c:	udf	#0x0

# ====== 0x10284fd40  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).CancelCascadeInvocation ======
10284fd40:	ldr	x16, [x28, #0x10]
10284fd44:	sub	x17, sp, #0xd0
10284fd48:	cmp	x17, x16
10284fd4c:	b.ls	0x10285000c
10284fd50:	sub	x20, sp, #0x150
10284fd54:	stp	x29, x30, [x20, #-0x8]
10284fd58:	mov	sp, x20
10284fd5c:	sub	x29, sp, #0x8
10284fd60:	str	x0, [sp, #0x158]
10284fd64:	str	x3, [sp, #0x170]
10284fd68:	stp	x1, x2, [sp, #0x160]
10284fd6c:	bl	0x10284d1b0
10284fd70:	cbnz	x0, 0x10284fff4
10284fd74:	ldr	x0, [sp, #0x170]
10284fd78:	cbz	x0, 0x10284fd84
10284fd7c:	ldr	x3, [x0, #0x10]
10284fd80:	b	0x10284fd88
10284fd84:	mov	x3, xzr
10284fd88:	cbnz	x3, 0x10284fe08
10284fd8c:	orr	x0, xzr, #0x1
10284fd90:	adrp	x1, 3037 ; 0x10342c000
10284fd94:	add	x1, x1, #0x363
10284fd98:	mov	x2, #0x16
10284fd9c:	bl	0x1009658e0
10284fda0:	stp	x0, x1, [sp, #0x38]
10284fda4:	orr	x0, xzr, #0x40
10284fda8:	adrp	x1, 25227 ; 0x108ada000
10284fdac:	add	x1, x1, #0xac0
10284fdb0:	orr	x2, xzr, #0x1
10284fdb4:	bl	0x100022b20
10284fdb8:	orr	x3, xzr, #0x3
10284fdbc:	str	w3, [x0]
10284fdc0:	ldr	x3, [sp, #0x38]
10284fdc4:	str	x3, [x0, #0x8]
10284fdc8:	adrp	x27, 39523 ; 0x10c2b2000
10284fdcc:	ldr	w3, [x27, #0x360]
10284fdd0:	cbnz	w3, 0x10284fddc
10284fdd4:	ldr	x3, [sp, #0x40]
10284fdd8:	b	0x10284fde8
10284fddc:	bl	0x100091dd0
10284fde0:	ldr	x3, [sp, #0x40]
10284fde4:	str	x3, [x25]
10284fde8:	str	x3, [x0, #0x10]
10284fdec:	adrp	x1, 26344 ; 0x108f37000
10284fdf0:	add	x1, x1, #0x88
10284fdf4:	mov	x2, x0
10284fdf8:	mov	x0, xzr
10284fdfc:	ldp	x29, x30, [sp, #-0x8]
10284fe00:	add	sp, sp, #0x150
10284fe04:	ret
10284fe08:	ldp	x0, x1, [sp, #0x158]
10284fe0c:	ldr	x2, [sp, #0x168]
10284fe10:	bl	0x10284a880
10284fe14:	cbnz	x0, 0x10284ffdc
10284fe18:	ldr	x0, [sp, #0x170]
10284fe1c:	cbz	x0, 0x10284fe28
10284fe20:	ldp	x3, x4, [x0, #0x8]
10284fe24:	b	0x10284fe30
10284fe28:	mov	x4, xzr
10284fe2c:	mov	x3, xzr
10284fe30:	ldp	x0, x1, [sp, #0x158]
10284fe34:	ldr	x2, [sp, #0x168]
10284fe38:	bl	0x10284f610
10284fe3c:	cbz	x1, 0x10284ffb4
10284fe40:	ldr	x5, [sp, #0x158]
10284fe44:	ldp	x5, x6, [x5, #0xa8]
10284fe48:	ldr	x5, [x5, #0x48]
10284fe4c:	ldr	x2, [sp, #0x168]
10284fe50:	mov	x3, x0
10284fe54:	mov	x4, x1
10284fe58:	mov	x0, x6
10284fe5c:	ldr	x1, [sp, #0x160]
10284fe60:	blr	x5
10284fe64:	cbnz	x0, 0x10284ff84
10284fe68:	ldr	x0, [sp, #0x170]
10284fe6c:	cbz	x0, 0x10284fe78
10284fe70:	ldp	x1, x2, [x0, #0x8]
10284fe74:	b	0x10284fe80
10284fe78:	mov	x2, xzr
10284fe7c:	mov	x1, xzr
10284fe80:	ldr	x0, [sp, #0x158]
10284fe84:	bl	0x10284eef0
10284fe88:	cbz	x0, 0x10284ff5c
10284fe8c:	str	x0, [sp, #0x48]
10284fe90:	nop
10284fe94:	orr	x0, xzr, #0x8
10284fe98:	adrp	x1, 24079 ; 0x10865e000
10284fe9c:	add	x1, x1, #0x178
10284fea0:	orr	x2, xzr, #0x1
10284fea4:	bl	0x100021ac0
10284fea8:	str	x0, [sp, #0x50]
10284feac:	mov	x0, #0x28
10284feb0:	adrp	x1, 25289 ; 0x108b18000
10284feb4:	add	x1, x1, #0x440
10284feb8:	orr	x2, xzr, #0x1
10284febc:	bl	0x100022750
10284fec0:	orr	x3, xzr, #0x8
10284fec4:	str	w3, [x0, #0x8]
10284fec8:	adrp	x27, 39523 ; 0x10c2b2000
10284fecc:	ldr	w3, [x27, #0x360]
10284fed0:	cbnz	w3, 0x10284fedc
10284fed4:	ldr	x2, [sp, #0x50]
10284fed8:	b	0x10284feec
10284fedc:	ldr	x2, [sp, #0x50]
10284fee0:	ldr	x3, [x2]
10284fee4:	bl	0x100091de0
10284fee8:	stp	x0, x3, [x25]
10284feec:	str	x0, [x2]
10284fef0:	add	x1, sp, #0xd0
10284fef4:	stp	xzr, xzr, [x1]
10284fef8:	stp	xzr, xzr, [x1, #0x10]
10284fefc:	stp	xzr, xzr, [x1, #0x20]
10284ff00:	stp	xzr, xzr, [x1, #0x30]
10284ff04:	stp	xzr, xzr, [x1, #0x40]
10284ff08:	stp	xzr, xzr, [x1, #0x50]
10284ff0c:	stp	xzr, xzr, [x1, #0x60]
10284ff10:	str	xzr, [x1, #0x70]
10284ff14:	add	x3, sp, #0x58
10284ff18:	stp	xzr, xzr, [x3]
10284ff1c:	stp	xzr, xzr, [x3, #0x10]
10284ff20:	stp	xzr, xzr, [x3, #0x20]
10284ff24:	stp	xzr, xzr, [x3, #0x30]
10284ff28:	stp	xzr, xzr, [x3, #0x40]
10284ff2c:	stp	xzr, xzr, [x3, #0x50]
10284ff30:	stp	xzr, xzr, [x3, #0x60]
10284ff34:	adrp	x4, 26369 ; 0x108f50000
10284ff38:	add	x4, x4, #0x3a8
10284ff3c:	stp	x4, x2, [sp, #0x60]
10284ff40:	str	x3, [sp, #0xc8]
10284ff44:	orr	x2, xzr, #0x1
10284ff48:	str	x2, [sp, #0x108]
10284ff4c:	add	x3, sp, #0xc8
10284ff50:	stp	x3, x2, [sp, #0xf8]
10284ff54:	ldr	x0, [sp, #0x48]
10284ff58:	bl	0x102856c00
10284ff5c:	orr	x0, xzr, #0x18
10284ff60:	adrp	x1, 24753 ; 0x108900000
10284ff64:	add	x1, x1, #0xdb8
10284ff68:	orr	x2, xzr, #0x1
10284ff6c:	bl	0x100022040
10284ff70:	mov	x1, xzr
10284ff74:	mov	x2, xzr
10284ff78:	ldp	x29, x30, [sp, #-0x8]
10284ff7c:	add	sp, sp, #0x150
10284ff80:	ret
10284ff84:	mov	x2, x0
10284ff88:	mov	x3, x1
10284ff8c:	adrp	x0, 3057 ; 0x103440000
10284ff90:	add	x0, x0, #0xe5b
10284ff94:	mov	x1, #0x17
10284ff98:	bl	0x102851af0
10284ff9c:	mov	x2, x1
10284ffa0:	mov	x1, x0
10284ffa4:	mov	x0, xzr
10284ffa8:	ldp	x29, x30, [sp, #-0x8]
10284ffac:	add	sp, sp, #0x150
10284ffb0:	ret
10284ffb4:	orr	x0, xzr, #0x18
10284ffb8:	adrp	x1, 24753 ; 0x108900000
10284ffbc:	add	x1, x1, #0xdb8
10284ffc0:	orr	x2, xzr, #0x1
10284ffc4:	bl	0x100022040
10284ffc8:	mov	x1, xzr
10284ffcc:	mov	x2, xzr
10284ffd0:	ldp	x29, x30, [sp, #-0x8]
10284ffd4:	add	sp, sp, #0x150
10284ffd8:	ret
10284ffdc:	mov	x2, x1
10284ffe0:	mov	x1, x0
10284ffe4:	mov	x0, xzr
10284ffe8:	ldp	x29, x30, [sp, #-0x8]
10284ffec:	add	sp, sp, #0x150
10284fff0:	ret
10284fff4:	mov	x2, x1
10284fff8:	mov	x1, x0
10284fffc:	mov	x0, xzr
102850000:	ldp	x29, x30, [sp, #-0x8]
102850004:	add	sp, sp, #0x150
102850008:	ret
10285000c:	stp	x0, x1, [sp, #0x8]
102850010:	stp	x2, x3, [sp, #0x18]
102850014:	mov	x3, x30
102850018:	bl	0x10008fe50
10285001c:	ldp	x0, x1, [sp, #0x8]
102850020:	ldp	x2, x3, [sp, #0x18]
102850024:	b	0x10284fd40
102850028:	udf	#0x0
10285002c:	udf	#0x0

# ====== 0x102850030  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).DeleteCascadeTrajectory ======
102850030:	ldr	x16, [x28, #0x10]
102850034:	sub	x17, sp, #0x30
102850038:	cmp	x17, x16
10285003c:	b.ls	0x102850354
102850040:	str	x30, [sp, #-0xb0]!
102850044:	stur	x29, [sp, #-0x8]
102850048:	sub	x29, sp, #0x8
10285004c:	str	xzr, [sp, #0xa0]
102850050:	str	x0, [sp, #0xb8]
102850054:	str	x3, [sp, #0xd0]
102850058:	stp	x1, x2, [sp, #0xc0]
10285005c:	strb	wzr, [sp, #0x3f]
102850060:	str	xzr, [sp, #0x78]
102850064:	stp	xzr, xzr, [sp, #0x58]
102850068:	bl	0x10284d1b0
10285006c:	cbnz	x0, 0x102850318
102850070:	ldr	x0, [sp, #0xd0]
102850074:	cbz	x0, 0x102850080
102850078:	ldr	x3, [x0, #0x10]
10285007c:	b	0x102850084
102850080:	mov	x3, xzr
102850084:	cbnz	x3, 0x102850118
102850088:	orr	x0, xzr, #0x1
10285008c:	adrp	x1, 3036 ; 0x10342c000
102850090:	add	x1, x1, #0x363
102850094:	mov	x2, #0x16
102850098:	bl	0x1009658e0
10285009c:	str	x0, [sp, #0x48]
1028500a0:	str	x1, [sp, #0x70]
1028500a4:	orr	x0, xzr, #0x40
1028500a8:	adrp	x1, 25226 ; 0x108ada000
1028500ac:	add	x1, x1, #0xac0
1028500b0:	orr	x2, xzr, #0x1
1028500b4:	bl	0x100022b20
1028500b8:	orr	x3, xzr, #0x3
1028500bc:	str	w3, [x0]
1028500c0:	ldr	x3, [sp, #0x48]
1028500c4:	str	x3, [x0, #0x8]
1028500c8:	adrp	x27, 39522 ; 0x10c2b2000
1028500cc:	ldr	w3, [x27, #0x360]
1028500d0:	cbnz	w3, 0x1028500dc
1028500d4:	ldr	x3, [sp, #0x70]
1028500d8:	b	0x1028500e8
1028500dc:	bl	0x100091dd0
1028500e0:	ldr	x3, [sp, #0x70]
1028500e4:	str	x3, [x25]
1028500e8:	str	x3, [x0, #0x10]
1028500ec:	str	xzr, [sp, #0x78]
1028500f0:	adrp	x3, 26343 ; 0x108f37000
1028500f4:	add	x3, x3, #0x88
1028500f8:	stp	x3, x0, [sp, #0x58]
1028500fc:	ldr	x1, [sp, #0x58]
102850100:	ldr	x3, [sp, #0x78]
102850104:	mov	x2, x0
102850108:	mov	x0, x3
10285010c:	ldur	x29, [sp, #-0x8]
102850110:	ldr	x30, [sp], #0xb0
102850114:	ret
102850118:	ldp	x0, x1, [sp, #0xb8]
10285011c:	ldr	x2, [sp, #0xc8]
102850120:	bl	0x10284a880
102850124:	cbnz	x0, 0x1028502f4
102850128:	ldr	x0, [sp, #0xd0]
10285012c:	cbz	x0, 0x102850138
102850130:	ldp	x3, x4, [x0, #0x8]
102850134:	b	0x102850140
102850138:	mov	x4, xzr
10285013c:	mov	x3, xzr
102850140:	str	x4, [sp, #0x40]
102850144:	str	x3, [sp, #0x68]
102850148:	ldp	x0, x1, [sp, #0xb8]
10285014c:	ldr	x2, [sp, #0xc8]
102850150:	bl	0x10284f610
102850154:	cbz	x1, 0x102850180
102850158:	ldr	x5, [sp, #0xb8]
10285015c:	ldp	x5, x6, [x5, #0xa8]
102850160:	ldr	x5, [x5, #0x20]
102850164:	ldr	x2, [sp, #0xc8]
102850168:	mov	x3, x0
10285016c:	mov	x4, x1
102850170:	mov	x0, x6
102850174:	ldr	x1, [sp, #0xc0]
102850178:	blr	x5
10285017c:	cbnz	x0, 0x1028502b8
102850180:	ldr	x1, [sp, #0xb8]
102850184:	ldrsb	x27, [x1]
102850188:	add	x0, x1, #0xd8
10285018c:	str	x0, [sp, #0x88]
102850190:	bl	0x10009c2b0
102850194:	adrp	x1, 11 ; 0x10285b000
102850198:	add	x1, x1, #0x3c0
10285019c:	ldr	x2, [sp, #0x88]
1028501a0:	stp	x1, x2, [sp, #0x90]
1028501a4:	add	x1, sp, #0x90
1028501a8:	str	x1, [sp, #0xa0]
1028501ac:	orr	x1, xzr, #0x1
1028501b0:	strb	w1, [sp, #0x3f]
1028501b4:	ldr	x1, [sp, #0xb8]
1028501b8:	ldr	x1, [x1, #0xf0]
1028501bc:	adrp	x0, 22789 ; 0x108155000
1028501c0:	add	x0, x0, #0x4f8
1028501c4:	ldr	x2, [sp, #0x68]
1028501c8:	ldr	x3, [sp, #0x40]
1028501cc:	bl	0x10000aaa0
1028501d0:	tbz	w1, #0x0, 0x1028501f8
1028501d4:	ldr	x0, [x0]
1028501d8:	bl	0x102857da0
1028501dc:	ldr	x1, [sp, #0xb8]
1028501e0:	ldr	x1, [x1, #0xf0]
1028501e4:	adrp	x0, 22789 ; 0x108155000
1028501e8:	add	x0, x0, #0x4f8
1028501ec:	ldr	x2, [sp, #0x68]
1028501f0:	ldr	x3, [sp, #0x40]
1028501f4:	bl	0x10000b1f0
1028501f8:	ldr	x4, [sp, #0xb8]
1028501fc:	ldr	x1, [x4, #0xf8]
102850200:	adrp	x0, 22806 ; 0x108166000
102850204:	add	x0, x0, #0xad0
102850208:	ldr	x2, [sp, #0x68]
10285020c:	ldr	x3, [sp, #0x40]
102850210:	bl	0x10000aaa0
102850214:	ldp	x4, x5, [x0]
102850218:	tbz	w1, #0x0, 0x10285025c
10285021c:	str	x5, [sp, #0x50]
102850220:	str	x4, [sp, #0x80]
102850224:	ldr	x4, [sp, #0xb8]
102850228:	ldr	x1, [x4, #0xf8]
10285022c:	adrp	x0, 22806 ; 0x108166000
102850230:	add	x0, x0, #0xad0
102850234:	ldr	x2, [sp, #0x68]
102850238:	ldr	x3, [sp, #0x40]
10285023c:	bl	0x10000b1f0
102850240:	ldr	x4, [sp, #0xb8]
102850244:	ldr	x1, [x4, #0x100]
102850248:	adrp	x0, 22806 ; 0x108166000
10285024c:	add	x0, x0, #0xad0
102850250:	ldr	x2, [sp, #0x80]
102850254:	ldr	x3, [sp, #0x50]
102850258:	bl	0x10000b1f0
10285025c:	ldr	x3, [sp, #0xb8]
102850260:	ldp	x3, x0, [x3, #0x108]
102850264:	cbz	x3, 0x102850278
102850268:	ldr	x3, [x3, #0x18]
10285026c:	ldr	x1, [sp, #0x68]
102850270:	ldr	x2, [sp, #0x40]
102850274:	blr	x3
102850278:	orr	x0, xzr, #0x18
10285027c:	adrp	x1, 24753 ; 0x108901000
102850280:	add	x1, x1, #0x988
102850284:	orr	x2, xzr, #0x1
102850288:	bl	0x100022040
10285028c:	str	x0, [sp, #0x78]
102850290:	stp	xzr, xzr, [sp, #0x58]
102850294:	strb	wzr, [sp, #0x3f]
102850298:	ldr	x26, [sp, #0xa0]
10285029c:	ldr	x3, [x26]
1028502a0:	blr	x3
1028502a4:	ldp	x1, x2, [sp, #0x58]
1028502a8:	ldr	x0, [sp, #0x78]
1028502ac:	ldur	x29, [sp, #-0x8]
1028502b0:	ldr	x30, [sp], #0xb0
1028502b4:	ret
1028502b8:	mov	x2, x0
1028502bc:	mov	x3, x1
1028502c0:	adrp	x0, 3056 ; 0x103440000
1028502c4:	add	x0, x0, #0xe89
1028502c8:	mov	x1, #0x17
1028502cc:	bl	0x102851af0
1028502d0:	str	xzr, [sp, #0x78]
1028502d4:	stp	x0, x1, [sp, #0x58]
1028502d8:	ldr	x4, [sp, #0x78]
1028502dc:	mov	x2, x1
1028502e0:	mov	x1, x0
1028502e4:	mov	x0, x4
1028502e8:	ldur	x29, [sp, #-0x8]
1028502ec:	ldr	x30, [sp], #0xb0
1028502f0:	ret
1028502f4:	str	xzr, [sp, #0x78]
1028502f8:	stp	x0, x1, [sp, #0x58]
1028502fc:	ldr	x3, [sp, #0x78]
102850300:	mov	x2, x1
102850304:	mov	x1, x0
102850308:	mov	x0, x3
10285030c:	ldur	x29, [sp, #-0x8]
102850310:	ldr	x30, [sp], #0xb0
102850314:	ret
102850318:	str	xzr, [sp, #0x78]
10285031c:	stp	x0, x1, [sp, #0x58]
102850320:	ldr	x3, [sp, #0x78]
102850324:	mov	x2, x1
102850328:	mov	x1, x0
10285032c:	mov	x0, x3
102850330:	ldur	x29, [sp, #-0x8]
102850334:	ldr	x30, [sp], #0xb0
102850338:	ret
10285033c:	bl	0x10004cdc0
102850340:	ldr	x0, [sp, #0x78]
102850344:	ldp	x1, x2, [sp, #0x58]
102850348:	ldur	x29, [sp, #-0x8]
10285034c:	ldr	x30, [sp], #0xb0
102850350:	ret
102850354:	stp	x0, x1, [sp, #0x8]
102850358:	stp	x2, x3, [sp, #0x18]
10285035c:	mov	x3, x30
102850360:	bl	0x10008fe50
102850364:	ldp	x0, x1, [sp, #0x8]
102850368:	ldp	x2, x3, [sp, #0x18]
10285036c:	b	0x102850030

# ====== 0x102850370  google3/third_party/jetski/enterprise/enterprise.errUnimplemented ======
102850370:	ldr	x16, [x28, #0x10]
102850374:	cmp	sp, x16
102850378:	b.ls	0x102850424
10285037c:	str	x30, [sp, #-0x60]!
102850380:	stur	x29, [sp, #-0x8]
102850384:	sub	x29, sp, #0x8
102850388:	str	x0, [sp, #0x68]
10285038c:	stp	xzr, xzr, [sp, #0x48]
102850390:	bl	0x100086fc0
102850394:	adrp	x2, 23468 ; 0x1083fc000
102850398:	add	x2, x2, #0xdc8
10285039c:	stp	x2, x0, [sp, #0x48]
1028503a0:	orr	x0, xzr, #0x1
1028503a4:	adrp	x1, 3369 ; 0x103579000
1028503a8:	add	x1, x1, #0x412
1028503ac:	mov	x2, #0x5f
1028503b0:	add	x3, sp, #0x48
1028503b4:	mov	x4, x0
1028503b8:	mov	x5, x0
1028503bc:	bl	0x100965a20
1028503c0:	stp	x0, x1, [sp, #0x38]
1028503c4:	orr	x0, xzr, #0x40
1028503c8:	adrp	x1, 25226 ; 0x108ada000
1028503cc:	add	x1, x1, #0xac0
1028503d0:	orr	x2, xzr, #0x1
1028503d4:	bl	0x100022b20
1028503d8:	orr	x2, xzr, #0xc
1028503dc:	str	w2, [x0]
1028503e0:	ldr	x2, [sp, #0x38]
1028503e4:	str	x2, [x0, #0x8]
1028503e8:	adrp	x27, 39522 ; 0x10c2b2000
1028503ec:	ldr	w2, [x27, #0x360]
1028503f0:	cbnz	w2, 0x1028503fc
1028503f4:	ldr	x2, [sp, #0x40]
1028503f8:	b	0x102850408
1028503fc:	bl	0x100091dd0
102850400:	ldr	x2, [sp, #0x40]
102850404:	str	x2, [x25]
102850408:	str	x2, [x0, #0x10]
10285040c:	mov	x1, x0
102850410:	adrp	x0, 26343 ; 0x108f37000
102850414:	add	x0, x0, #0x88
102850418:	ldur	x29, [sp, #-0x8]
10285041c:	ldr	x30, [sp], #0x60
102850420:	ret
102850424:	stp	x0, x1, [sp, #0x8]
102850428:	mov	x3, x30
10285042c:	bl	0x10008fe50
102850430:	ldp	x0, x1, [sp, #0x8]
102850434:	b	0x102850370
102850438:	udf	#0x0
10285043c:	udf	#0x0

# ====== 0x102850440  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).SendUserCascadeMessage ======
102850440:	ldr	x16, [x28, #0x10]
102850444:	sub	x17, sp, #0x50
102850448:	cmp	x17, x16
10285044c:	b.ls	0x102850938
102850450:	str	x30, [sp, #-0xd0]!
102850454:	stur	x29, [sp, #-0x8]
102850458:	sub	x29, sp, #0x8
10285045c:	str	x0, [sp, #0xd8]
102850460:	str	x3, [sp, #0xf0]
102850464:	stp	x1, x2, [sp, #0xe0]
102850468:	bl	0x10284d1b0
10285046c:	cbnz	x0, 0x1028504a0
102850470:	stp	xzr, xzr, [sp, #0x88]
102850474:	stp	xzr, xzr, [sp, #0x98]
102850478:	ldr	x0, [sp, #0xf0]
10285047c:	cbz	x0, 0x102850488
102850480:	ldp	x5, x6, [x0, #0x20]
102850484:	b	0x102850490
102850488:	mov	x6, xzr
10285048c:	mov	x5, xzr
102850490:	str	x6, [sp, #0x40]
102850494:	str	x5, [sp, #0x78]
102850498:	mov	x1, xzr
10285049c:	b	0x1028504f4
1028504a0:	mov	x2, x1
1028504a4:	mov	x1, x0
1028504a8:	mov	x0, xzr
1028504ac:	ldur	x29, [sp, #-0x8]
1028504b0:	ldr	x30, [sp], #0xd0
1028504b4:	ret
1028504b8:	stp	x11, x2, [sp, #0x58]
1028504bc:	str	x0, [sp, #0xc0]
1028504c0:	add	x0, x0, x8
1028504c4:	mov	x1, x7
1028504c8:	mov	x2, x3
1028504cc:	bl	0x1000922c0
1028504d0:	ldr	x3, [sp, #0x60]
1028504d4:	str	x3, [sp, #0xa0]
1028504d8:	ldr	x3, [sp, #0xc0]
1028504dc:	ldr	x4, [sp, #0x58]
1028504e0:	stp	x3, x4, [sp, #0x90]
1028504e4:	ldr	x3, [sp, #0x68]
1028504e8:	add	x1, x3, #0x1
1028504ec:	ldr	x5, [sp, #0x78]
1028504f0:	ldr	x6, [sp, #0x40]
1028504f4:	cmp	x6, x1
1028504f8:	b.le	0x1028505a8
1028504fc:	ldr	x7, [x5, x1, lsl #3]
102850500:	cbz	x7, 0x102850528
102850504:	ldp	x7, x8, [x7, #0x8]
102850508:	adrp	x9, 26343 ; 0x108f37000
10285050c:	add	x9, x9, #0x568
102850510:	cmp	x7, x9
102850514:	b.eq	0x10285051c
102850518:	mov	x8, xzr
10285051c:	b.ne	0x102850530
102850520:	ldp	x7, x3, [x8]
102850524:	b	0x102850538
102850528:	adrp	x9, 26343 ; 0x108f37000
10285052c:	add	x9, x9, #0x568
102850530:	mov	x3, xzr
102850534:	mov	x7, xzr
102850538:	nop
10285053c:	ldr	x8, [sp, #0x88]
102850540:	cbz	x8, 0x102850554
102850544:	add	x10, sp, #0x88
102850548:	cmp	x8, x10
10285054c:	b.eq	0x102850560
102850550:	b	0x102850920
102850554:	add	x8, sp, #0x88
102850558:	str	x8, [sp, #0x88]
10285055c:	add	x10, sp, #0x88
102850560:	str	x1, [sp, #0x68]
102850564:	ldr	x2, [sp, #0xa0]
102850568:	ldp	x0, x8, [sp, #0x90]
10285056c:	add	x11, x8, x3
102850570:	cmp	x2, x11
102850574:	b.hs	0x1028504b8
102850578:	str	x8, [sp, #0x60]
10285057c:	str	x3, [sp, #0x38]
102850580:	str	x7, [sp, #0x70]
102850584:	mov	x1, x11
102850588:	adrp	x4, 23468 ; 0x1083fc000
10285058c:	add	x4, x4, #0xe48
102850590:	bl	0x10008c680
102850594:	ldr	x3, [sp, #0x38]
102850598:	ldr	x7, [sp, #0x70]
10285059c:	ldr	x8, [sp, #0x60]
1028505a0:	mov	x11, x1
1028505a4:	b	0x1028504b8
1028505a8:	ldr	x3, [sp, #0x98]
1028505ac:	cbnz	x3, 0x102850630
1028505b0:	orr	x0, xzr, #0x1
1028505b4:	adrp	x1, 3061 ; 0x103445000
1028505b8:	add	x1, x1, #0x624
1028505bc:	mov	x2, #0x17
1028505c0:	bl	0x1009658e0
1028505c4:	str	x0, [sp, #0x48]
1028505c8:	str	x1, [sp, #0x80]
1028505cc:	orr	x0, xzr, #0x40
1028505d0:	adrp	x1, 25226 ; 0x108ada000
1028505d4:	add	x1, x1, #0xac0
1028505d8:	orr	x2, xzr, #0x1
1028505dc:	bl	0x100022b20
1028505e0:	orr	x3, xzr, #0x3
1028505e4:	str	w3, [x0]
1028505e8:	ldr	x3, [sp, #0x48]
1028505ec:	str	x3, [x0, #0x8]
1028505f0:	adrp	x27, 39522 ; 0x10c2b2000
1028505f4:	ldr	w3, [x27, #0x360]
1028505f8:	cbnz	w3, 0x102850604
1028505fc:	ldr	x3, [sp, #0x80]
102850600:	b	0x102850610
102850604:	bl	0x100091dd0
102850608:	ldr	x3, [sp, #0x80]
10285060c:	str	x3, [x25]
102850610:	str	x3, [x0, #0x10]
102850614:	adrp	x1, 26343 ; 0x108f37000
102850618:	add	x1, x1, #0x88
10285061c:	mov	x2, x0
102850620:	mov	x0, xzr
102850624:	ldur	x29, [sp, #-0x8]
102850628:	ldr	x30, [sp], #0xd0
10285062c:	ret
102850630:	ldp	x0, x1, [sp, #0xd8]
102850634:	ldr	x2, [sp, #0xe8]
102850638:	bl	0x10284a880
10285063c:	cbnz	x0, 0x1028508e4
102850640:	ldr	x0, [sp, #0xf0]
102850644:	cbz	x0, 0x102850650
102850648:	ldp	x3, x4, [x0, #0x10]
10285064c:	b	0x102850658
102850650:	mov	x4, xzr
102850654:	mov	x3, xzr
102850658:	ldp	x0, x1, [sp, #0xd8]
10285065c:	ldr	x2, [sp, #0xe8]
102850660:	bl	0x10284f010
102850664:	cbnz	x1, 0x1028508d4
102850668:	ldp	x3, x4, [sp, #0x90]
10285066c:	mov	x6, x3
102850670:	neg	x6, x6
102850674:	cmp	x4, x6
102850678:	b.hi	0x102850914
10285067c:	ldr	x1, [sp, #0xf0]
102850680:	cbz	x1, 0x10285068c
102850684:	ldr	x5, [x1, #0xb0]
102850688:	b	0x102850690
10285068c:	mov	x5, xzr
102850690:	str	x0, [sp, #0xb0]
102850694:	ldp	x1, x2, [sp, #0xe0]
102850698:	bl	0x102856510
10285069c:	cbnz	x0, 0x1028508a4
1028506a0:	ldr	x0, [sp, #0xb0]
1028506a4:	bl	0x102858080
1028506a8:	cbnz	x1, 0x1028506e8
1028506ac:	ldp	x0, x1, [sp, #0x90]
1028506b0:	mov	x2, x0
1028506b4:	neg	x2, x2
1028506b8:	cmp	x1, x2
1028506bc:	b.hi	0x102850908
1028506c0:	bl	0x102859a80
1028506c4:	ldr	x2, [sp, #0xb0]
1028506c8:	ldp	x2, x3, [x2, #0x20]
1028506cc:	mov	x4, x1
1028506d0:	mov	x1, x2
1028506d4:	mov	x2, x3
1028506d8:	mov	x3, x0
1028506dc:	ldr	x0, [sp, #0xd8]
1028506e0:	bl	0x10284e880
1028506e4:	b	0x10285087c
1028506e8:	str	x0, [sp, #0xa8]
1028506ec:	str	x1, [sp, #0x50]
1028506f0:	ldr	x1, [sp, #0xd8]
1028506f4:	ldrsb	x27, [x1]
1028506f8:	add	x0, x1, #0xd8
1028506fc:	str	x0, [sp, #0xb8]
102850700:	bl	0x10009c2b0
102850704:	ldr	x1, [sp, #0xd8]
102850708:	ldr	x1, [x1, #0xf0]
10285070c:	ldr	x2, [sp, #0xb0]
102850710:	ldp	x2, x3, [x2, #0x20]
102850714:	adrp	x0, 22789 ; 0x108155000
102850718:	add	x0, x0, #0x4f8
10285071c:	bl	0x10000a840
102850720:	ldr	x1, [x0]
102850724:	ldr	x2, [sp, #0xb0]
102850728:	cmp	x2, x1
10285072c:	b.ne	0x102850874
102850730:	ldr	x4, [sp, #0xd8]
102850734:	ldr	x5, [x4, #0xf8]
102850738:	cbnz	x5, 0x10285076c
10285073c:	bl	0x1000876c0
102850740:	adrp	x27, 39522 ; 0x10c2b2000
102850744:	ldr	w1, [x27, #0x360]
102850748:	cbnz	w1, 0x102850754
10285074c:	ldr	x4, [sp, #0xd8]
102850750:	b	0x102850764
102850754:	ldr	x4, [sp, #0xd8]
102850758:	ldr	x5, [x4, #0xf8]
10285075c:	bl	0x100091de0
102850760:	stp	x0, x5, [x25]
102850764:	str	x0, [x4, #0xf8]
102850768:	ldr	x2, [sp, #0xb0]
10285076c:	ldr	x5, [x4, #0x100]
102850770:	cbnz	x5, 0x1028507a4
102850774:	bl	0x1000876c0
102850778:	adrp	x27, 39522 ; 0x10c2b2000
10285077c:	ldr	w1, [x27, #0x360]
102850780:	cbnz	w1, 0x10285078c
102850784:	ldr	x4, [sp, #0xd8]
102850788:	b	0x10285079c
10285078c:	ldr	x4, [sp, #0xd8]
102850790:	ldr	x5, [x4, #0x100]
102850794:	bl	0x100091de0
102850798:	stp	x0, x5, [x25]
10285079c:	str	x0, [x4, #0x100]
1028507a0:	ldr	x2, [sp, #0xb0]
1028507a4:	ldr	x1, [x4, #0xf8]
1028507a8:	ldp	x2, x3, [x2, #0x20]
1028507ac:	adrp	x0, 22806 ; 0x108166000
1028507b0:	add	x0, x0, #0xad0
1028507b4:	bl	0x10000ad40
1028507b8:	ldr	x3, [sp, #0x50]
1028507bc:	str	x3, [x0, #0x8]
1028507c0:	adrp	x27, 39522 ; 0x10c2b2000
1028507c4:	ldr	w4, [x27, #0x360]
1028507c8:	cbnz	w4, 0x1028507d4
1028507cc:	ldr	x2, [sp, #0xa8]
1028507d0:	b	0x1028507e4
1028507d4:	ldr	x4, [x0]
1028507d8:	bl	0x100091de0
1028507dc:	ldr	x2, [sp, #0xa8]
1028507e0:	stp	x2, x4, [x25]
1028507e4:	str	x2, [x0]
1028507e8:	ldr	x4, [sp, #0xd8]
1028507ec:	ldr	x1, [x4, #0x100]
1028507f0:	ldr	x4, [sp, #0xb0]
1028507f4:	ldp	x4, x5, [x4, #0x20]
1028507f8:	str	x5, [sp, #0x68]
1028507fc:	str	x4, [sp, #0xc0]
102850800:	adrp	x0, 22806 ; 0x108166000
102850804:	add	x0, x0, #0xad0
102850808:	bl	0x10000ad40
10285080c:	ldr	x4, [sp, #0x68]
102850810:	str	x4, [x0, #0x8]
102850814:	adrp	x27, 39522 ; 0x10c2b2000
102850818:	ldr	w4, [x27, #0x360]
10285081c:	cbnz	w4, 0x102850828
102850820:	ldr	x3, [sp, #0xc0]
102850824:	b	0x102850838
102850828:	ldr	x2, [x0]
10285082c:	bl	0x100091de0
102850830:	ldr	x3, [sp, #0xc0]
102850834:	stp	x3, x2, [x25]
102850838:	str	x3, [x0]
10285083c:	ldp	x0, x1, [sp, #0x90]
102850840:	mov	x2, x0
102850844:	neg	x2, x2
102850848:	cmp	x1, x2
10285084c:	b.hi	0x1028508fc
102850850:	bl	0x102859a80
102850854:	ldr	x2, [sp, #0xb0]
102850858:	ldp	x2, x3, [x2, #0x20]
10285085c:	mov	x4, x1
102850860:	mov	x1, x2
102850864:	mov	x2, x3
102850868:	mov	x3, x0
10285086c:	ldr	x0, [sp, #0xd8]
102850870:	bl	0x10284e6d0
102850874:	ldr	x0, [sp, #0xb8]
102850878:	bl	0x10009c510
10285087c:	orr	x0, xzr, #0x18
102850880:	adrp	x1, 24758 ; 0x108906000
102850884:	add	x1, x1, #0x6f8
102850888:	orr	x2, xzr, #0x1
10285088c:	bl	0x100022040
102850890:	mov	x1, xzr
102850894:	mov	x2, xzr
102850898:	ldur	x29, [sp, #-0x8]
10285089c:	ldr	x30, [sp], #0xd0
1028508a0:	ret
1028508a4:	mov	x2, x0
1028508a8:	mov	x3, x1
1028508ac:	adrp	x0, 3036 ; 0x10342c000
1028508b0:	add	x0, x0, #0xe8f
1028508b4:	mov	x1, #0x16
1028508b8:	bl	0x102851af0
1028508bc:	mov	x2, x1
1028508c0:	mov	x1, x0
1028508c4:	mov	x0, xzr
1028508c8:	ldur	x29, [sp, #-0x8]
1028508cc:	ldr	x30, [sp], #0xd0
1028508d0:	ret
1028508d4:	mov	x0, xzr
1028508d8:	ldur	x29, [sp, #-0x8]
1028508dc:	ldr	x30, [sp], #0xd0
1028508e0:	ret
1028508e4:	mov	x2, x1
1028508e8:	mov	x1, x0
1028508ec:	mov	x0, xzr
1028508f0:	ldur	x29, [sp, #-0x8]
1028508f4:	ldr	x30, [sp], #0xd0
1028508f8:	ret
1028508fc:	cbz	x0, 0x102850904
102850900:	bl	0x10007d670
102850904:	bl	0x10007d6b0
102850908:	cbz	x0, 0x102850910
10285090c:	bl	0x10007d670
102850910:	bl	0x10007d6b0
102850914:	cbz	x3, 0x10285091c
102850918:	bl	0x10007d670
10285091c:	bl	0x10007d6b0
102850920:	adrp	x0, 23468 ; 0x1083fc000
102850924:	add	x0, x0, #0xdc8
102850928:	adrp	x1, 20061 ; 0x1076ad000
10285092c:	add	x1, x1, #0x710
102850930:	bl	0x100089790
102850934:	nop
102850938:	stp	x0, x1, [sp, #0x8]
10285093c:	stp	x2, x3, [sp, #0x18]
102850940:	mov	x3, x30
102850944:	bl	0x10008fe50
102850948:	ldp	x0, x1, [sp, #0x8]
10285094c:	ldp	x2, x3, [sp, #0x18]
102850950:	b	0x102850440
102850954:	udf	#0x0
102850958:	udf	#0x0
10285095c:	udf	#0x0

# ====== 0x102850960  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).StreamAgentStateUpdates ======
102850960:	ldr	x16, [x28, #0x10]
102850964:	cmp	sp, x16
102850968:	b.ls	0x102850a2c
10285096c:	str	x30, [sp, #-0x50]!
102850970:	stur	x29, [sp, #-0x8]
102850974:	sub	x29, sp, #0x8
102850978:	str	x0, [sp, #0x58]
10285097c:	str	x3, [sp, #0x70]
102850980:	str	x5, [sp, #0x80]
102850984:	stp	x1, x2, [sp, #0x60]
102850988:	str	x4, [sp, #0x78]
10285098c:	bl	0x10284d1b0
102850990:	cbnz	x0, 0x102850a20
102850994:	ldp	x0, x1, [sp, #0x58]
102850998:	ldr	x2, [sp, #0x68]
10285099c:	bl	0x10284a880
1028509a0:	cbnz	x0, 0x102850a14
1028509a4:	ldr	x0, [sp, #0x70]
1028509a8:	cbz	x0, 0x1028509b4
1028509ac:	ldp	x3, x4, [x0, #0x8]
1028509b0:	b	0x1028509bc
1028509b4:	mov	x4, xzr
1028509b8:	mov	x3, xzr
1028509bc:	ldp	x0, x1, [sp, #0x58]
1028509c0:	ldr	x2, [sp, #0x68]
1028509c4:	bl	0x10284f010
1028509c8:	cbz	x1, 0x1028509e0
1028509cc:	mov	x0, x1
1028509d0:	mov	x1, x2
1028509d4:	ldur	x29, [sp, #-0x8]
1028509d8:	ldr	x30, [sp], #0x50
1028509dc:	ret
1028509e0:	ldr	x4, [sp, #0x78]
1028509e4:	ldrsb	x27, [x4]
1028509e8:	adrp	x5, 12 ; 0x10285c000
1028509ec:	add	x5, x5, #0x670
1028509f0:	stp	x5, x4, [sp, #0x30]
1028509f4:	ldr	x4, [sp, #0x80]
1028509f8:	str	x4, [sp, #0x40]
1028509fc:	ldp	x1, x2, [sp, #0x60]
102850a00:	add	x3, sp, #0x30
102850a04:	bl	0x102858170
102850a08:	ldur	x29, [sp, #-0x8]
102850a0c:	ldr	x30, [sp], #0x50
102850a10:	ret
102850a14:	ldur	x29, [sp, #-0x8]
102850a18:	ldr	x30, [sp], #0x50
102850a1c:	ret
102850a20:	ldur	x29, [sp, #-0x8]
102850a24:	ldr	x30, [sp], #0x50
102850a28:	ret
102850a2c:	stp	x0, x1, [sp, #0x8]
102850a30:	stp	x2, x3, [sp, #0x18]
102850a34:	stp	x4, x5, [sp, #0x28]
102850a38:	mov	x3, x30
102850a3c:	bl	0x10008fe50
102850a40:	ldp	x0, x1, [sp, #0x8]
102850a44:	ldp	x2, x3, [sp, #0x18]
102850a48:	ldp	x4, x5, [sp, #0x28]
102850a4c:	b	0x102850960

# ====== 0x102850a50  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).RequestAgentStatePageUpdate ======
102850a50:	adrp	x27, 39183 ; 0x10c15f000
102850a54:	add	x27, x27, #0xc80
102850a58:	ldp	x0, x1, [x27]
102850a5c:	ret

# ====== 0x102850a60  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).HandleCascadeUserInteraction ======
102850a60:	ldr	x16, [x28, #0x10]
102850a64:	cmp	sp, x16
102850a68:	b.ls	0x102850bb0
102850a6c:	str	x30, [sp, #-0x50]!
102850a70:	stur	x29, [sp, #-0x8]
102850a74:	sub	x29, sp, #0x8
102850a78:	str	x0, [sp, #0x58]
102850a7c:	str	x3, [sp, #0x70]
102850a80:	stp	x1, x2, [sp, #0x60]
102850a84:	bl	0x10284d1b0
102850a88:	cbnz	x0, 0x102850b98
102850a8c:	ldp	x0, x1, [sp, #0x58]
102850a90:	ldr	x2, [sp, #0x68]
102850a94:	bl	0x10284a880
102850a98:	cbnz	x0, 0x102850b80
102850a9c:	ldr	x0, [sp, #0x70]
102850aa0:	cbz	x0, 0x102850aac
102850aa4:	ldp	x3, x4, [x0, #0x8]
102850aa8:	b	0x102850ab4
102850aac:	mov	x4, xzr
102850ab0:	mov	x3, xzr
102850ab4:	ldp	x0, x1, [sp, #0x58]
102850ab8:	ldr	x2, [sp, #0x68]
102850abc:	bl	0x10284f010
102850ac0:	cbnz	x1, 0x102850b70
102850ac4:	ldr	x1, [sp, #0x70]
102850ac8:	cbz	x1, 0x102850ad4
102850acc:	ldr	x1, [x1, #0x18]
102850ad0:	b	0x102850ad8
102850ad4:	mov	x1, xzr
102850ad8:	bl	0x102856f80
102850adc:	cbz	x0, 0x102850b48
102850ae0:	stp	x0, x1, [sp, #0x38]
102850ae4:	orr	x0, xzr, #0x40
102850ae8:	adrp	x1, 25226 ; 0x108ada000
102850aec:	add	x1, x1, #0xac0
102850af0:	orr	x2, xzr, #0x1
102850af4:	bl	0x100022b20
102850af8:	mov	x3, #0x9
102850afc:	str	w3, [x0]
102850b00:	ldr	x3, [sp, #0x38]
102850b04:	str	x3, [x0, #0x8]
102850b08:	adrp	x27, 39522 ; 0x10c2b2000
102850b0c:	ldr	w3, [x27, #0x360]
102850b10:	cbnz	w3, 0x102850b1c
102850b14:	ldr	x3, [sp, #0x40]
102850b18:	b	0x102850b28
102850b1c:	bl	0x100091dd0
102850b20:	ldr	x3, [sp, #0x40]
102850b24:	str	x3, [x25]
102850b28:	str	x3, [x0, #0x10]
102850b2c:	adrp	x1, 26343 ; 0x108f37000
102850b30:	add	x1, x1, #0x88
102850b34:	mov	x2, x0
102850b38:	mov	x0, xzr
102850b3c:	ldur	x29, [sp, #-0x8]
102850b40:	ldr	x30, [sp], #0x50
102850b44:	ret
102850b48:	orr	x0, xzr, #0x18
102850b4c:	adrp	x1, 24755 ; 0x108903000
102850b50:	add	x1, x1, #0xcf8
102850b54:	orr	x2, xzr, #0x1
102850b58:	bl	0x100022040
102850b5c:	mov	x1, xzr
102850b60:	mov	x2, xzr
102850b64:	ldur	x29, [sp, #-0x8]
102850b68:	ldr	x30, [sp], #0x50
102850b6c:	ret
102850b70:	mov	x0, xzr
102850b74:	ldur	x29, [sp, #-0x8]
102850b78:	ldr	x30, [sp], #0x50
102850b7c:	ret
102850b80:	mov	x2, x1
102850b84:	mov	x1, x0
102850b88:	mov	x0, xzr
102850b8c:	ldur	x29, [sp, #-0x8]
102850b90:	ldr	x30, [sp], #0x50
102850b94:	ret
102850b98:	mov	x2, x1
102850b9c:	mov	x1, x0
102850ba0:	mov	x0, xzr
102850ba4:	ldur	x29, [sp, #-0x8]
102850ba8:	ldr	x30, [sp], #0x50
102850bac:	ret
102850bb0:	stp	x0, x1, [sp, #0x8]
102850bb4:	stp	x2, x3, [sp, #0x18]
102850bb8:	mov	x3, x30
102850bbc:	bl	0x10008fe50
102850bc0:	ldp	x0, x1, [sp, #0x8]
102850bc4:	ldp	x2, x3, [sp, #0x18]
102850bc8:	b	0x102850a60
102850bcc:	udf	#0x0

# ====== 0x102850bd0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ForceStopCascadeTree ======
102850bd0:	ldr	x16, [x28, #0x10]
102850bd4:	cmp	sp, x16
102850bd8:	b.ls	0x102850c10
102850bdc:	str	x30, [sp, #-0x20]!
102850be0:	stur	x29, [sp, #-0x8]
102850be4:	sub	x29, sp, #0x8
102850be8:	adrp	x0, 3005 ; 0x10340d000
102850bec:	add	x0, x0, #0x9bb
102850bf0:	mov	x1, #0x14
102850bf4:	bl	0x102850370
102850bf8:	mov	x2, x1
102850bfc:	mov	x1, x0
102850c00:	mov	x0, xzr
102850c04:	ldur	x29, [sp, #-0x8]
102850c08:	ldr	x30, [sp], #0x20
102850c0c:	ret
102850c10:	mov	x3, x30
102850c14:	bl	0x10008fe50
102850c18:	b	0x102850bd0
102850c1c:	udf	#0x0

# ====== 0x102850c20  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).RevertToCascadeStep ======
102850c20:	ldr	x16, [x28, #0x10]
102850c24:	cmp	sp, x16
102850c28:	b.ls	0x102850c60
102850c2c:	str	x30, [sp, #-0x20]!
102850c30:	stur	x29, [sp, #-0x8]
102850c34:	sub	x29, sp, #0x8
102850c38:	adrp	x0, 2989 ; 0x1033fd000
102850c3c:	add	x0, x0, #0x875
102850c40:	mov	x1, #0x13
102850c44:	bl	0x102850370
102850c48:	mov	x2, x1
102850c4c:	mov	x1, x0
102850c50:	mov	x0, xzr
102850c54:	ldur	x29, [sp, #-0x8]
102850c58:	ldr	x30, [sp], #0x20
102850c5c:	ret
102850c60:	mov	x3, x30
102850c64:	bl	0x10008fe50
102850c68:	b	0x102850c20
102850c6c:	udf	#0x0

# ====== 0x102850c70  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).GetRevertPreview ======
102850c70:	ldr	x16, [x28, #0x10]
102850c74:	cmp	sp, x16
102850c78:	b.ls	0x102850cb0
102850c7c:	str	x30, [sp, #-0x20]!
102850c80:	stur	x29, [sp, #-0x8]
102850c84:	sub	x29, sp, #0x8
102850c88:	adrp	x0, 2936 ; 0x1033c8000
102850c8c:	add	x0, x0, #0x4d3
102850c90:	orr	x1, xzr, #0x10
102850c94:	bl	0x102850370
102850c98:	mov	x2, x1
102850c9c:	mov	x1, x0
102850ca0:	mov	x0, xzr
102850ca4:	ldur	x29, [sp, #-0x8]
102850ca8:	ldr	x30, [sp], #0x20
102850cac:	ret
102850cb0:	mov	x3, x30
102850cb4:	bl	0x10008fe50
102850cb8:	b	0x102850c70
102850cbc:	udf	#0x0

# ====== 0x102850cc0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).DeleteAgentMessage ======
102850cc0:	adrp	x27, 39183 ; 0x10c15f000
102850cc4:	add	x27, x27, #0xc80
102850cc8:	ldp	x1, x2, [x27]
102850ccc:	mov	x0, xzr
102850cd0:	ret
102850cd4:	udf	#0x0
102850cd8:	udf	#0x0
102850cdc:	udf	#0x0

# ====== 0x102850ce0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).CancelCascadeSteps ======
102850ce0:	ldr	x16, [x28, #0x10]
102850ce4:	cmp	sp, x16
102850ce8:	b.ls	0x102850d20
102850cec:	str	x30, [sp, #-0x20]!
102850cf0:	stur	x29, [sp, #-0x8]
102850cf4:	sub	x29, sp, #0x8
102850cf8:	adrp	x0, 2972 ; 0x1033ec000
102850cfc:	add	x0, x0, #0x84d
102850d00:	mov	x1, #0x12
102850d04:	bl	0x102850370
102850d08:	mov	x2, x1
102850d0c:	mov	x1, x0
102850d10:	mov	x0, xzr
102850d14:	ldur	x29, [sp, #-0x8]
102850d18:	ldr	x30, [sp], #0x20
102850d1c:	ret
102850d20:	mov	x3, x30
102850d24:	bl	0x10008fe50
102850d28:	b	0x102850ce0
102850d2c:	udf	#0x0

# ====== 0x102850d30  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).GetTrajectoryTurns ======
102850d30:	adrp	x27, 39183 ; 0x10c15f000
102850d34:	add	x27, x27, #0xc80
102850d38:	ldp	x1, x2, [x27]
102850d3c:	mov	x0, xzr
102850d40:	ret
102850d44:	udf	#0x0
102850d48:	udf	#0x0
102850d4c:	udf	#0x0

# ====== 0x102850d50  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).GetChapterTitles ======
102850d50:	adrp	x27, 39183 ; 0x10c15f000
102850d54:	add	x27, x27, #0xc80
102850d58:	ldp	x1, x2, [x27]
102850d5c:	mov	x0, xzr
102850d60:	ret
102850d64:	udf	#0x0
102850d68:	udf	#0x0
102850d6c:	udf	#0x0

# ====== 0x102850d70  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ResolveCommandPlugin ======
102850d70:	adrp	x27, 39183 ; 0x10c15f000
102850d74:	add	x27, x27, #0xc80
102850d78:	ldp	x1, x2, [x27]
102850d7c:	mov	x0, xzr
102850d80:	ret
102850d84:	udf	#0x0
102850d88:	udf	#0x0
102850d8c:	udf	#0x0

# ====== 0x102850d90  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).GetConversation ======
102850d90:	ldr	x16, [x28, #0x10]
102850d94:	cmp	sp, x16
102850d98:	b.ls	0x102850fe0
102850d9c:	str	x30, [sp, #-0x50]!
102850da0:	stur	x29, [sp, #-0x8]
102850da4:	sub	x29, sp, #0x8
102850da8:	str	x0, [sp, #0x58]
102850dac:	str	x3, [sp, #0x70]
102850db0:	stp	x1, x2, [sp, #0x60]
102850db4:	bl	0x10284d1b0
102850db8:	cbnz	x0, 0x102850fc8
102850dbc:	ldr	x0, [sp, #0x70]
102850dc0:	cbz	x0, 0x102850dcc
102850dc4:	ldr	x3, [x0, #0x10]
102850dc8:	b	0x102850dd0
102850dcc:	mov	x3, xzr
102850dd0:	cbnz	x3, 0x102850e50
102850dd4:	orr	x0, xzr, #0x1
102850dd8:	adrp	x1, 3036 ; 0x10342c000
102850ddc:	add	x1, x1, #0x363
102850de0:	mov	x2, #0x16
102850de4:	bl	0x1009658e0
102850de8:	stp	x0, x1, [sp, #0x38]
102850dec:	orr	x0, xzr, #0x40
102850df0:	adrp	x1, 25226 ; 0x108ada000
102850df4:	add	x1, x1, #0xac0
102850df8:	orr	x2, xzr, #0x1
102850dfc:	bl	0x100022b20
102850e00:	orr	x3, xzr, #0x3
102850e04:	str	w3, [x0]
102850e08:	ldr	x3, [sp, #0x38]
102850e0c:	str	x3, [x0, #0x8]
102850e10:	adrp	x27, 39522 ; 0x10c2b2000
102850e14:	ldr	w3, [x27, #0x360]
102850e18:	cbnz	w3, 0x102850e24
102850e1c:	ldr	x3, [sp, #0x40]
102850e20:	b	0x102850e30
102850e24:	bl	0x100091dd0
102850e28:	ldr	x3, [sp, #0x40]
102850e2c:	str	x3, [x25]
102850e30:	str	x3, [x0, #0x10]
102850e34:	adrp	x1, 26343 ; 0x108f37000
102850e38:	add	x1, x1, #0x88
102850e3c:	mov	x2, x0
102850e40:	mov	x0, xzr
102850e44:	ldur	x29, [sp, #-0x8]
102850e48:	ldr	x30, [sp], #0x50
102850e4c:	ret
102850e50:	ldp	x0, x1, [sp, #0x58]
102850e54:	ldr	x2, [sp, #0x68]
102850e58:	bl	0x10284a880
102850e5c:	cbnz	x0, 0x102850fb0
102850e60:	ldr	x0, [sp, #0x70]
102850e64:	cbz	x0, 0x102850e70
102850e68:	ldp	x1, x2, [x0, #0x8]
102850e6c:	b	0x102850e78
102850e70:	mov	x2, xzr
102850e74:	mov	x1, xzr
102850e78:	ldr	x0, [sp, #0x58]
102850e7c:	bl	0x10284eef0
102850e80:	cbnz	x0, 0x102850f78
102850e84:	ldr	x0, [sp, #0x70]
102850e88:	cbz	x0, 0x102850e94
102850e8c:	ldp	x3, x4, [x0, #0x8]
102850e90:	b	0x102850e9c
102850e94:	mov	x4, xzr
102850e98:	mov	x3, xzr
102850e9c:	ldp	x0, x1, [sp, #0x58]
102850ea0:	ldr	x2, [sp, #0x68]
102850ea4:	bl	0x10284f610
102850ea8:	cbnz	x1, 0x102850ed4
102850eac:	ldr	x0, [sp, #0x58]
102850eb0:	bl	0x10284b080
102850eb4:	cbnz	x2, 0x102850f60
102850eb8:	ldr	x2, [sp, #0x70]
102850ebc:	cbz	x2, 0x102850ec8
102850ec0:	ldp	x2, x3, [x2, #0x8]
102850ec4:	b	0x102850ed0
102850ec8:	mov	x3, xzr
102850ecc:	mov	x2, xzr
102850ed0:	bl	0x1028520d0
102850ed4:	ldr	x5, [sp, #0x58]
102850ed8:	ldp	x5, x6, [x5, #0xa8]
102850edc:	ldr	x5, [x5, #0x28]
102850ee0:	ldr	x2, [sp, #0x68]
102850ee4:	mov	x3, x0
102850ee8:	mov	x4, x1
102850eec:	mov	x0, x6
102850ef0:	ldr	x1, [sp, #0x60]
102850ef4:	blr	x5
102850ef8:	cbz	x1, 0x102850f2c
102850efc:	adrp	x0, 2916 ; 0x1033b4000
102850f00:	add	x0, x0, #0xd4d
102850f04:	mov	x3, x2
102850f08:	mov	x2, x1
102850f0c:	orr	x1, xzr, #0xf
102850f10:	bl	0x102851af0
102850f14:	mov	x2, x1
102850f18:	mov	x1, x0
102850f1c:	mov	x0, xzr
102850f20:	ldur	x29, [sp, #-0x8]
102850f24:	ldr	x30, [sp], #0x50
102850f28:	ret
102850f2c:	str	w0, [sp, #0x30]
102850f30:	orr	x0, xzr, #0x30
102850f34:	adrp	x1, 25785 ; 0x108d09000
102850f38:	add	x1, x1, #0xce8
102850f3c:	orr	x2, xzr, #0x1
102850f40:	bl	0x100022750
102850f44:	ldrsw	x3, [sp, #0x30]
102850f48:	str	w3, [x0, #0x10]
102850f4c:	mov	x1, xzr
102850f50:	mov	x2, xzr
102850f54:	ldur	x29, [sp, #-0x8]
102850f58:	ldr	x30, [sp], #0x50
102850f5c:	ret
102850f60:	mov	x0, xzr
102850f64:	mov	x1, x2
102850f68:	mov	x2, x3
102850f6c:	ldur	x29, [sp, #-0x8]
102850f70:	ldr	x30, [sp], #0x50
102850f74:	ret
102850f78:	bl	0x1028586c0
102850f7c:	str	w0, [sp, #0x34]
102850f80:	orr	x0, xzr, #0x30
102850f84:	adrp	x1, 25785 ; 0x108d09000
102850f88:	add	x1, x1, #0xce8
102850f8c:	orr	x2, xzr, #0x1
102850f90:	bl	0x100022750
102850f94:	ldrsw	x1, [sp, #0x34]
102850f98:	str	w1, [x0, #0x10]
102850f9c:	mov	x1, xzr
102850fa0:	mov	x2, xzr
102850fa4:	ldur	x29, [sp, #-0x8]
102850fa8:	ldr	x30, [sp], #0x50
102850fac:	ret
102850fb0:	mov	x2, x1
102850fb4:	mov	x1, x0
102850fb8:	mov	x0, xzr
102850fbc:	ldur	x29, [sp, #-0x8]
102850fc0:	ldr	x30, [sp], #0x50
102850fc4:	ret
102850fc8:	mov	x2, x1
102850fcc:	mov	x1, x0
102850fd0:	mov	x0, xzr
102850fd4:	ldur	x29, [sp, #-0x8]
102850fd8:	ldr	x30, [sp], #0x50
102850fdc:	ret
102850fe0:	stp	x0, x1, [sp, #0x8]
102850fe4:	stp	x2, x3, [sp, #0x18]
102850fe8:	mov	x3, x30
102850fec:	bl	0x10008fe50
102850ff0:	ldp	x0, x1, [sp, #0x8]
102850ff4:	ldp	x2, x3, [sp, #0x18]
102850ff8:	b	0x102850d90
102850ffc:	udf	#0x0

# ====== 0x102851000  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).GetConversationMetadata ======
102851000:	adrp	x27, 39182 ; 0x10c15f000
102851004:	add	x27, x27, #0xc80
102851008:	ldp	x1, x2, [x27]
10285100c:	mov	x0, xzr
102851010:	ret
102851014:	udf	#0x0
102851018:	udf	#0x0
10285101c:	udf	#0x0

# ====== 0x102851020  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).GetSlashCommands ======
102851020:	ldr	x16, [x28, #0x10]
102851024:	cmp	sp, x16
102851028:	b.ls	0x102851060
10285102c:	str	x30, [sp, #-0x40]!
102851030:	stur	x29, [sp, #-0x8]
102851034:	sub	x29, sp, #0x8
102851038:	orr	x0, xzr, #0x30
10285103c:	adrp	x1, 25010 ; 0x108a03000
102851040:	add	x1, x1, #0xf18
102851044:	orr	x2, xzr, #0x1
102851048:	bl	0x100022750
10285104c:	mov	x1, xzr
102851050:	mov	x2, xzr
102851054:	ldur	x29, [sp, #-0x8]
102851058:	ldr	x30, [sp], #0x40
10285105c:	ret
102851060:	mov	x3, x30
102851064:	bl	0x10008fe50
102851068:	b	0x102851020
10285106c:	udf	#0x0

# ====== 0x102851070  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).JetboxSubscribeToSummaries ======
102851070:	ldr	x16, [x28, #0x10]
102851074:	sub	x17, sp, #0x220
102851078:	cmp	x17, x16
10285107c:	b.ls	0x10285163c
102851080:	sub	x20, sp, #0x2a0
102851084:	stp	x29, x30, [x20, #-0x8]
102851088:	mov	sp, x20
10285108c:	sub	x29, sp, #0x8
102851090:	str	x0, [sp, #0x2a8]
102851094:	str	x1, [sp, #0x2b0]
102851098:	str	x4, [sp, #0x2c8]
10285109c:	str	x5, [sp, #0x2d0]
1028510a0:	str	x2, [sp, #0x2b8]
1028510a4:	bl	0x10284d1b0
1028510a8:	cbnz	x0, 0x1028512b8
1028510ac:	ldr	x0, [sp, #0x2a8]
1028510b0:	ldr	x1, [sp, #0x2b0]
1028510b4:	ldr	x2, [sp, #0x2b8]
1028510b8:	bl	0x10284a880
1028510bc:	cbnz	x0, 0x1028512ac
1028510c0:	ldr	x0, [sp, #0x2a8]
1028510c4:	bl	0x10284b080
1028510c8:	cbnz	x2, 0x102851298
1028510cc:	str	x1, [sp, #0x90]
1028510d0:	str	x0, [sp, #0x118]
1028510d4:	ldr	x8, [sp, #0x2a8]
1028510d8:	ldp	x8, x9, [x8, #0xa8]
1028510dc:	ldr	x8, [x8, #0x38]
1028510e0:	ldr	x2, [sp, #0x2b8]
1028510e4:	mov	x3, x0
1028510e8:	mov	x4, x1
1028510ec:	mov	x5, #0x64
1028510f0:	mov	x6, xzr
1028510f4:	mov	x7, xzr
1028510f8:	mov	x0, x9
1028510fc:	ldr	x1, [sp, #0x2b0]
102851100:	blr	x8
102851104:	cbnz	x5, 0x1028511fc
102851108:	str	x1, [sp, #0x58]
10285110c:	str	x0, [sp, #0xa8]
102851110:	mov	x3, x0
102851114:	mov	x4, x1
102851118:	mov	x5, x2
10285111c:	ldr	x0, [sp, #0x2a8]
102851120:	ldr	x1, [sp, #0x118]
102851124:	ldr	x2, [sp, #0x90]
102851128:	bl	0x10284da60
10285112c:	ldr	x0, [sp, #0x2c8]
102851130:	cbz	x0, 0x1028511ec
102851134:	add	x0, sp, #0x1e8
102851138:	stp	xzr, xzr, [x0]
10285113c:	stp	xzr, xzr, [x0, #0x10]
102851140:	stp	xzr, xzr, [x0, #0x20]
102851144:	add	x0, sp, #0x120
102851148:	orr	x1, xzr, #0x3
10285114c:	stp	xzr, xzr, [x0], #0x10
102851150:	stp	xzr, xzr, [x0], #0x10
102851154:	stp	xzr, xzr, [x0], #0x10
102851158:	stp	xzr, xzr, [x0], #0x10
10285115c:	sub	x1, x1, #0x1
102851160:	cbnz	x1, 0x10285114c
102851164:	str	xzr, [x0]
102851168:	mov	x0, #-0x7f7f7f7f7f7f7f80
10285116c:	str	x0, [sp, #0x120]
102851170:	add	x0, sp, #0x120
102851174:	str	x0, [sp, #0x1f8]
102851178:	bl	0x10008a8d0
10285117c:	str	x0, [sp, #0x1f0]
102851180:	nop
102851184:	ldr	x0, [sp, #0x2a8]
102851188:	add	x1, x0, #0xe8
10285118c:	adrp	x27, 39517 ; 0x10c2ae000
102851190:	ldrb	w2, [x27, #0x78e]
102851194:	tbz	w2, #0x0, 0x1028511a8
102851198:	orr	x6, xzr, #0x1
1028511a0:	add	x7, x7, x6
1028511a4:	b	0x1028511bc
1028511a8:	orr	x6, xzr, #0x1
1028511ac:	ldaxr	w7, [x1]
1028511b0:	add	x7, x7, x6
1028511b4:	stlxr	w27, w7, [x1]
1028511b8:	cbnz	x27, 0x1028511ac
1028511bc:	str	x1, [sp, #0x290]
1028511c0:	tbz	w7, #0x1f, 0x1028511dc
1028511c4:	add	x0, x0, #0xe4
1028511c8:	mov	x1, xzr
1028511cc:	mov	x2, xzr
1028511d0:	bl	0x10008b640
1028511d4:	ldr	x0, [sp, #0x2a8]
1028511d8:	ldr	x1, [sp, #0x290]
1028511dc:	mov	x3, xzr
1028511e0:	ldr	x6, [sp, #0x58]
1028511e4:	ldr	x7, [sp, #0xa8]
1028511e8:	b	0x1028513a8
1028511ec:	mov	x1, xzr
1028511f0:	mov	x2, xzr
1028511f4:	mov	x3, xzr
1028511f8:	b	0x1028512c4
1028511fc:	ldr	x0, [sp, #0x2c8]
102851200:	cbz	x0, 0x102851274
102851204:	stp	xzr, xzr, [sp, #0xf8]
102851208:	stp	xzr, xzr, [sp, #0x108]
10285120c:	orr	x0, xzr, #0x38
102851210:	adrp	x1, 25231 ; 0x108ae0000
102851214:	add	x1, x1, #0x940
102851218:	orr	x2, xzr, #0x1
10285121c:	bl	0x100022b20
102851220:	ldr	x3, [sp, #0xf8]
102851224:	adrp	x27, 39521 ; 0x10c2b2000
102851228:	ldr	w4, [x27, #0x360]
10285122c:	cbz	w4, 0x102851238
102851230:	bl	0x100091dd0
102851234:	str	x3, [x25]
102851238:	str	x3, [x0, #0x8]
10285123c:	ldp	x2, x3, [sp, #0x100]
102851240:	ldr	x4, [sp, #0x110]
102851244:	stp	x3, x4, [x0, #0x18]
102851248:	adrp	x27, 39521 ; 0x10c2b2000
10285124c:	ldr	w3, [x27, #0x360]
102851250:	cbz	w3, 0x10285125c
102851254:	bl	0x100091dd0
102851258:	str	x2, [x25]
10285125c:	str	x2, [x0, #0x10]
102851260:	ldr	x2, [sp, #0x2c8]
102851264:	ldr	x2, [x2, #0x18]
102851268:	mov	x1, x0
10285126c:	ldr	x0, [sp, #0x2d0]
102851270:	blr	x2
102851274:	ldr	x0, [sp, #0x2a8]
102851278:	ldr	x1, [sp, #0x2b0]
10285127c:	ldr	x2, [sp, #0x2b8]
102851280:	ldr	x3, [sp, #0x118]
102851284:	ldr	x4, [sp, #0x90]
102851288:	bl	0x10284b240
10285128c:	ldp	x29, x30, [sp, #-0x8]
102851290:	add	sp, sp, #0x2a0
102851294:	ret
102851298:	mov	x0, x2
10285129c:	mov	x1, x3
1028512a0:	ldp	x29, x30, [sp, #-0x8]
1028512a4:	add	sp, sp, #0x2a0
1028512a8:	ret
1028512ac:	ldp	x29, x30, [sp, #-0x8]
1028512b0:	add	sp, sp, #0x2a0
1028512b4:	ret
1028512b8:	ldp	x29, x30, [sp, #-0x8]
1028512bc:	add	sp, sp, #0x2a0
1028512c0:	ret
1028512c4:	str	x3, [sp, #0xb8]
1028512c8:	stp	x1, x2, [sp, #0x60]
1028512cc:	ldr	x0, [sp, #0x2a8]
1028512d0:	ldr	x1, [sp, #0x2b0]
1028512d4:	ldr	x2, [sp, #0x2b8]
1028512d8:	ldr	x3, [sp, #0x118]
1028512dc:	ldr	x4, [sp, #0x90]
1028512e0:	bl	0x10284b240
1028512e4:	str	x0, [sp, #0x80]
1028512e8:	str	x1, [sp, #0xc8]
1028512ec:	ldr	x5, [sp, #0x2b0]
1028512f0:	ldr	x5, [x5, #0x28]
1028512f4:	ldr	x0, [sp, #0x2b8]
1028512f8:	blr	x5
1028512fc:	cbnz	x0, 0x102851384
102851300:	ldr	x0, [sp, #0x60]
102851304:	cbz	x0, 0x102851384
102851308:	ldr	x3, [sp, #0xb8]
10285130c:	stp	xzr, x3, [sp, #0xd8]
102851310:	ldr	x3, [sp, #0x68]
102851314:	stp	x0, x3, [sp, #0xe8]
102851318:	orr	x0, xzr, #0x38
10285131c:	adrp	x1, 25231 ; 0x108ae0000
102851320:	add	x1, x1, #0x940
102851324:	orr	x2, xzr, #0x1
102851328:	bl	0x100022b20
10285132c:	ldr	x3, [sp, #0xd8]
102851330:	adrp	x27, 39521 ; 0x10c2b2000
102851334:	ldr	w4, [x27, #0x360]
102851338:	cbz	w4, 0x102851344
10285133c:	bl	0x100091dd0
102851340:	str	x3, [x25]
102851344:	str	x3, [x0, #0x8]
102851348:	ldp	x2, x3, [sp, #0xe0]
10285134c:	ldr	x4, [sp, #0xf0]
102851350:	stp	x3, x4, [x0, #0x18]
102851354:	adrp	x27, 39521 ; 0x10c2b2000
102851358:	ldr	w3, [x27, #0x360]
10285135c:	cbz	w3, 0x102851368
102851360:	bl	0x100091dd0
102851364:	str	x2, [x25]
102851368:	str	x2, [x0, #0x10]
10285136c:	ldr	x2, [sp, #0x2c8]
102851370:	ldr	x2, [x2, #0x18]
102851374:	mov	x1, x0
102851378:	ldr	x0, [sp, #0x2d0]
10285137c:	blr	x2
102851380:	cbnz	x0, 0x102851398
102851384:	ldr	x0, [sp, #0x80]
102851388:	ldr	x1, [sp, #0xc8]
10285138c:	ldp	x29, x30, [sp, #-0x8]
102851390:	add	sp, sp, #0x2a0
102851394:	ret
102851398:	ldp	x29, x30, [sp, #-0x8]
10285139c:	add	sp, sp, #0x2a0
1028513a0:	ret
1028513a4:	add	x3, x3, #0x1
1028513a8:	cmp	x6, x3
1028513ac:	b.le	0x1028514a0
1028513b0:	ldr	x8, [x7, x3, lsl #3]
1028513b4:	cbz	x8, 0x1028513c0
1028513b8:	ldr	x9, [x8, #0x10]
1028513bc:	b	0x1028513c4
1028513c0:	mov	x9, xzr
1028513c4:	cbz	x9, 0x1028513a4
1028513c8:	str	x3, [sp, #0xa0]
1028513cc:	str	x8, [sp, #0xb0]
1028513d0:	mov	x0, x8
1028513d4:	bl	0x10284d5c0
1028513d8:	str	x0, [sp, #0xd0]
1028513dc:	str	x1, [sp, #0x88]
1028513e0:	ldr	x2, [sp, #0xb0]
1028513e4:	cbz	x2, 0x1028513f0
1028513e8:	ldp	x4, x3, [x2, #0x8]
1028513ec:	b	0x1028513f8
1028513f0:	mov	x3, xzr
1028513f4:	mov	x4, xzr
1028513f8:	ldr	x5, [sp, #0x2a8]
1028513fc:	ldr	x1, [x5, #0x100]
102851400:	adrp	x0, 22805 ; 0x108166000
102851404:	add	x0, x0, #0xad0
102851408:	mov	x2, x4
10285140c:	bl	0x10000aaa0
102851410:	ldp	x2, x3, [x0]
102851414:	tbz	w1, #0x0, 0x102851428
102851418:	cbnz	x3, 0x102851430
10285141c:	ldr	x3, [sp, #0x88]
102851420:	ldr	x2, [sp, #0xd0]
102851424:	b	0x102851430
102851428:	ldr	x3, [sp, #0x88]
10285142c:	ldr	x2, [sp, #0xd0]
102851430:	str	x3, [sp, #0x88]
102851434:	str	x2, [sp, #0xd0]
102851438:	ldr	x0, [sp, #0x2a8]
10285143c:	ldr	x1, [sp, #0xb0]
102851440:	bl	0x10284d8b0
102851444:	str	x0, [sp, #0x288]
102851448:	adrp	x0, 22790 ; 0x108157000
10285144c:	add	x0, x0, #0x340
102851450:	add	x1, sp, #0x1e8
102851454:	ldr	x2, [sp, #0xd0]
102851458:	ldr	x3, [sp, #0x88]
10285145c:	bl	0x10000ad40
102851460:	adrp	x27, 39521 ; 0x10c2b2000
102851464:	ldr	w4, [x27, #0x360]
102851468:	cbnz	w4, 0x102851474
10285146c:	ldr	x7, [sp, #0x288]
102851470:	b	0x102851484
102851474:	ldr	x6, [x0]
102851478:	bl	0x100091de0
10285147c:	ldr	x7, [sp, #0x288]
102851480:	stp	x7, x6, [x25]
102851484:	str	x7, [x0]
102851488:	ldr	x0, [sp, #0x2a8]
10285148c:	ldr	x1, [sp, #0x290]
102851490:	ldr	x3, [sp, #0xa0]
102851494:	ldr	x6, [sp, #0x58]
102851498:	ldr	x7, [sp, #0xa8]
10285149c:	b	0x1028513a4
1028514a0:	adrp	x27, 39517 ; 0x10c2ae000
1028514a4:	ldrb	w6, [x27, #0x78e]
1028514a8:	tbz	w6, #0x0, 0x1028514bc
1028514ac:	mov	x6, #-0x1
1028514b4:	add	x7, x7, x6
1028514b8:	b	0x1028514d0
1028514bc:	mov	x6, #-0x1
1028514c0:	ldaxr	w7, [x1]
1028514c4:	add	x7, x7, x6
1028514c8:	stlxr	w27, w7, [x1]
1028514cc:	cbnz	x27, 0x1028514c0
1028514d0:	tbz	w7, #0x1f, 0x1028514e0
1028514d4:	add	x0, x0, #0xd8
1028514d8:	mov	x1, x7
1028514dc:	bl	0x10009c200
1028514e0:	add	x0, sp, #0x1e8
1028514e4:	mov	x1, xzr
1028514e8:	mov	x2, xzr
1028514ec:	mov	x3, xzr
1028514f0:	mov	x4, #0x64
1028514f4:	orr	x5, xzr, #0x100000
1028514f8:	bl	0x1028160a0
1028514fc:	str	x0, [sp, #0x280]
102851500:	str	x1, [sp, #0xa0]
102851504:	mov	x2, xzr
102851508:	b	0x10285151c
10285150c:	ldr	x3, [sp, #0x98]
102851510:	add	x2, x3, #0x1
102851514:	ldr	x0, [sp, #0x280]
102851518:	ldr	x1, [sp, #0xa0]
10285151c:	cmp	x1, x2
102851520:	b.le	0x10285154c
102851524:	str	x2, [sp, #0x98]
102851528:	ldr	x1, [x0, x2, lsl #3]
10285152c:	ldr	x2, [sp, #0x2c8]
102851530:	ldr	x2, [x2, #0x18]
102851534:	ldr	x0, [sp, #0x2d0]
102851538:	blr	x2
10285153c:	cbz	x0, 0x10285150c
102851540:	ldp	x29, x30, [sp, #-0x8]
102851544:	add	sp, sp, #0x2a0
102851548:	ret
10285154c:	nop
102851550:	nop
102851554:	add	x2, sp, #0x218
102851558:	stp	xzr, xzr, [x2]
10285155c:	stp	xzr, xzr, [x2, #0x10]
102851560:	stp	xzr, xzr, [x2, #0x20]
102851564:	stp	xzr, xzr, [x2, #0x30]
102851568:	stp	xzr, xzr, [x2, #0x40]
10285156c:	stp	xzr, xzr, [x2, #0x50]
102851570:	adrp	x0, 22790 ; 0x108157000
102851574:	add	x0, x0, #0x340
102851578:	add	x1, sp, #0x1e8
10285157c:	bl	0x100025010
102851580:	mov	x0, xzr
102851584:	mov	x1, xzr
102851588:	mov	x2, xzr
10285158c:	b	0x1028515a8
102851590:	str	x5, [x2]
102851594:	add	x0, sp, #0x218
102851598:	bl	0x100025080
10285159c:	ldr	x0, [sp, #0x78]
1028515a0:	ldr	x1, [sp, #0xc0]
1028515a4:	ldr	x2, [sp, #0x70]
1028515a8:	ldr	x5, [sp, #0x218]
1028515ac:	cbz	x5, 0x10285162c
1028515b0:	ldp	x5, x6, [x5]
1028515b4:	add	x7, x2, #0x1
1028515b8:	nop
1028515bc:	cmp	x0, x7
1028515c0:	b.hs	0x1028515fc
1028515c4:	str	x6, [sp, #0xa0]
1028515c8:	str	x5, [sp, #0x278]
1028515cc:	adrp	x4, 23467 ; 0x1083fc000
1028515d0:	add	x4, x4, #0xdc8
1028515d4:	mov	x2, x0
1028515d8:	orr	x3, xzr, #0x1
1028515dc:	mov	x0, x1
1028515e0:	mov	x1, x7
1028515e4:	bl	0x10008c680
1028515e8:	ldr	x5, [sp, #0x278]
1028515ec:	ldr	x6, [sp, #0xa0]
1028515f0:	mov	x7, x1
1028515f4:	mov	x1, x0
1028515f8:	mov	x0, x2
1028515fc:	str	x1, [sp, #0xc0]
102851600:	stp	x7, x0, [sp, #0x70]
102851604:	sub	x2, x7, #0x1
102851608:	add	x2, x1, x2, lsl #4
10285160c:	str	x6, [x2, #0x8]
102851610:	adrp	x27, 39521 ; 0x10c2b2000
102851614:	ldr	w3, [x27, #0x360]
102851618:	cbz	w3, 0x102851590
10285161c:	ldr	x3, [x2]
102851620:	bl	0x100091de0
102851624:	stp	x5, x3, [x25]
102851628:	b	0x102851590
10285162c:	mov	x3, x1
102851630:	mov	x1, x2
102851634:	mov	x2, x0
102851638:	b	0x1028512c4
10285163c:	stp	x0, x1, [sp, #0x8]
102851640:	stp	x2, x3, [sp, #0x18]
102851644:	stp	x4, x5, [sp, #0x28]
102851648:	mov	x3, x30
10285164c:	bl	0x10008fe50
102851650:	ldp	x0, x1, [sp, #0x8]
102851654:	ldp	x2, x3, [sp, #0x18]
102851658:	ldp	x4, x5, [sp, #0x28]
10285165c:	b	0x102851070

# ====== 0x102851660  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).GetTurnDiff ======
102851660:	ldr	x16, [x28, #0x10]
102851664:	cmp	sp, x16
102851668:	b.ls	0x1028516a0
10285166c:	str	x30, [sp, #-0x20]!
102851670:	stur	x29, [sp, #-0x8]
102851674:	sub	x29, sp, #0x8
102851678:	adrp	x0, 2824 ; 0x103359000
10285167c:	add	x0, x0, #0x47d
102851680:	mov	x1, #0xb
102851684:	bl	0x102850370
102851688:	mov	x2, x1
10285168c:	mov	x1, x0
102851690:	mov	x0, xzr
102851694:	ldur	x29, [sp, #-0x8]
102851698:	ldr	x30, [sp], #0x20
10285169c:	ret
1028516a0:	mov	x3, x30
1028516a4:	bl	0x10008fe50
1028516a8:	b	0x102851660
1028516ac:	udf	#0x0

# ====== 0x1028516b0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).GetCodeActionDiff ======
1028516b0:	ldr	x16, [x28, #0x10]
1028516b4:	cmp	sp, x16
1028516b8:	b.ls	0x1028516f0
1028516bc:	str	x30, [sp, #-0x20]!
1028516c0:	stur	x29, [sp, #-0x8]
1028516c4:	sub	x29, sp, #0x8
1028516c8:	adrp	x0, 2954 ; 0x1033db000
1028516cc:	add	x0, x0, #0x212
1028516d0:	mov	x1, #0x11
1028516d4:	bl	0x102850370
1028516d8:	mov	x2, x1
1028516dc:	mov	x1, x0
1028516e0:	mov	x0, xzr
1028516e4:	ldur	x29, [sp, #-0x8]
1028516e8:	ldr	x30, [sp], #0x20
1028516ec:	ret
1028516f0:	mov	x3, x30
1028516f4:	bl	0x10008fe50
1028516f8:	b	0x1028516b0
1028516fc:	udf	#0x0

# ====== 0x102851700  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ReadFile ======
102851700:	ldr	x16, [x28, #0x10]
102851704:	cmp	sp, x16
102851708:	b.ls	0x102851740
10285170c:	str	x30, [sp, #-0x20]!
102851710:	stur	x29, [sp, #-0x8]
102851714:	sub	x29, sp, #0x8
102851718:	adrp	x0, 2751 ; 0x103310000
10285171c:	add	x0, x0, #0xcda
102851720:	orr	x1, xzr, #0x8
102851724:	bl	0x102850370
102851728:	mov	x2, x1
10285172c:	mov	x1, x0
102851730:	mov	x0, xzr
102851734:	ldur	x29, [sp, #-0x8]
102851738:	ldr	x30, [sp], #0x20
10285173c:	ret
102851740:	mov	x3, x30
102851744:	bl	0x10008fe50
102851748:	b	0x102851700
10285174c:	udf	#0x0

# ====== 0x102851750  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ReadDir ======
102851750:	ldr	x16, [x28, #0x10]
102851754:	cmp	sp, x16
102851758:	b.ls	0x102851790
10285175c:	str	x30, [sp, #-0x20]!
102851760:	stur	x29, [sp, #-0x8]
102851764:	sub	x29, sp, #0x8
102851768:	adrp	x0, 2729 ; 0x1032fa000
10285176c:	add	x0, x0, #0xc59
102851770:	orr	x1, xzr, #0x7
102851774:	bl	0x102850370
102851778:	mov	x2, x1
10285177c:	mov	x1, x0
102851780:	mov	x0, xzr
102851784:	ldur	x29, [sp, #-0x8]
102851788:	ldr	x30, [sp], #0x20
10285178c:	ret
102851790:	mov	x3, x30
102851794:	bl	0x10008fe50
102851798:	b	0x102851750
10285179c:	udf	#0x0

# ====== 0x1028517a0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).StatUri ======
1028517a0:	ldr	x16, [x28, #0x10]
1028517a4:	cmp	sp, x16
1028517a8:	b.ls	0x1028517e0
1028517ac:	str	x30, [sp, #-0x20]!
1028517b0:	stur	x29, [sp, #-0x8]
1028517b4:	sub	x29, sp, #0x8
1028517b8:	adrp	x0, 2729 ; 0x1032fa000
1028517bc:	add	x0, x0, #0xc52
1028517c0:	orr	x1, xzr, #0x7
1028517c4:	bl	0x102850370
1028517c8:	mov	x2, x1
1028517cc:	mov	x1, x0
1028517d0:	mov	x0, xzr
1028517d4:	ldur	x29, [sp, #-0x8]
1028517d8:	ldr	x30, [sp], #0x20
1028517dc:	ret
1028517e0:	mov	x3, x30
1028517e4:	bl	0x10008fe50
1028517e8:	b	0x1028517a0
1028517ec:	udf	#0x0

# ====== 0x1028517f0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).WatchDirectory ======
1028517f0:	ldr	x16, [x28, #0x10]
1028517f4:	cmp	sp, x16
1028517f8:	b.ls	0x102851824
1028517fc:	str	x30, [sp, #-0x20]!
102851800:	stur	x29, [sp, #-0x8]
102851804:	sub	x29, sp, #0x8
102851808:	adrp	x0, 2895 ; 0x1033a0000
10285180c:	add	x0, x0, #0x235
102851810:	orr	x1, xzr, #0xe
102851814:	bl	0x102850370
102851818:	ldur	x29, [sp, #-0x8]
10285181c:	ldr	x30, [sp], #0x20
102851820:	ret
102851824:	mov	x3, x30
102851828:	bl	0x10008fe50
10285182c:	b	0x1028517f0

# ====== 0x102851830  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).FetchSandboxPort ======
102851830:	ldr	x16, [x28, #0x10]
102851834:	cmp	sp, x16
102851838:	b.ls	0x102851870
10285183c:	str	x30, [sp, #-0x20]!
102851840:	stur	x29, [sp, #-0x8]
102851844:	sub	x29, sp, #0x8
102851848:	adrp	x0, 2935 ; 0x1033c8000
10285184c:	add	x0, x0, #0x4e3
102851850:	orr	x1, xzr, #0x10
102851854:	bl	0x102850370
102851858:	mov	x2, x1
10285185c:	mov	x1, x0
102851860:	mov	x0, xzr
102851864:	ldur	x29, [sp, #-0x8]
102851868:	ldr	x30, [sp], #0x20
10285186c:	ret
102851870:	mov	x3, x30
102851874:	bl	0x10008fe50
102851878:	b	0x102851830
10285187c:	udf	#0x0

# ====== 0x102851880  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).WatchVersionControlState ======
102851880:	ldr	x16, [x28, #0x10]
102851884:	cmp	sp, x16
102851888:	b.ls	0x1028518b4
10285188c:	str	x30, [sp, #-0x20]!
102851890:	stur	x29, [sp, #-0x8]
102851894:	sub	x29, sp, #0x8
102851898:	adrp	x0, 3072 ; 0x103451000
10285189c:	add	x0, x0, #0xe07
1028518a0:	orr	x1, xzr, #0x18
1028518a4:	bl	0x102850370
1028518a8:	ldur	x29, [sp, #-0x8]
1028518ac:	ldr	x30, [sp], #0x20
1028518b0:	ret
1028518b4:	mov	x3, x30
1028518b8:	bl	0x10008fe50
1028518bc:	b	0x102851880

# ====== 0x1028518c0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).GetVersionControlFileContent ======
1028518c0:	ldr	x16, [x28, #0x10]
1028518c4:	cmp	sp, x16
1028518c8:	b.ls	0x102851900
1028518cc:	str	x30, [sp, #-0x20]!
1028518d0:	stur	x29, [sp, #-0x8]
1028518d4:	sub	x29, sp, #0x8
1028518d8:	adrp	x0, 3120 ; 0x103481000
1028518dc:	add	x0, x0, #0x575
1028518e0:	orr	x1, xzr, #0x1c
1028518e4:	bl	0x102850370
1028518e8:	mov	x2, x1
1028518ec:	mov	x1, x0
1028518f0:	mov	x0, xzr
1028518f4:	ldur	x29, [sp, #-0x8]
1028518f8:	ldr	x30, [sp], #0x20
1028518fc:	ret
102851900:	mov	x3, x30
102851904:	bl	0x10008fe50
102851908:	b	0x1028518c0
10285190c:	udf	#0x0

# ====== 0x102851910  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ListResourceProviders ======
102851910:	adrp	x27, 39182 ; 0x10c15f000
102851914:	add	x27, x27, #0xc80
102851918:	ldp	x1, x2, [x27]
10285191c:	mov	x0, xzr
102851920:	ret
102851924:	udf	#0x0
102851928:	udf	#0x0
10285192c:	udf	#0x0

# ====== 0x102851930  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ListAvailableResources ======
102851930:	adrp	x27, 39182 ; 0x10c15f000
102851934:	add	x27, x27, #0xc80
102851938:	ldp	x1, x2, [x27]
10285193c:	mov	x0, xzr
102851940:	ret
102851944:	udf	#0x0
102851948:	udf	#0x0
10285194c:	udf	#0x0

# ====== 0x102851950  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ListRemotePlugins ======
102851950:	adrp	x27, 39182 ; 0x10c15f000
102851954:	add	x27, x27, #0xc80
102851958:	ldp	x1, x2, [x27]
10285195c:	mov	x0, xzr
102851960:	ret
102851964:	udf	#0x0
102851968:	udf	#0x0
10285196c:	udf	#0x0

# ====== 0x102851970  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).DisconnectRemotePlugin ======
102851970:	adrp	x27, 39182 ; 0x10c15f000
102851974:	add	x27, x27, #0xc80
102851978:	ldp	x1, x2, [x27]
10285197c:	mov	x0, xzr
102851980:	ret
102851984:	udf	#0x0
102851988:	udf	#0x0
10285198c:	udf	#0x0

# ====== 0x102851990  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ListTriggerOptions ======
102851990:	adrp	x27, 39182 ; 0x10c15f000
102851994:	add	x27, x27, #0xc80
102851998:	ldp	x1, x2, [x27]
10285199c:	mov	x0, xzr
1028519a0:	ret
1028519a4:	udf	#0x0
1028519a8:	udf	#0x0
1028519ac:	udf	#0x0

# ====== 0x1028519b0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ListTriggers ======
1028519b0:	adrp	x27, 39182 ; 0x10c15f000
1028519b4:	add	x27, x27, #0xc80
1028519b8:	ldp	x1, x2, [x27]
1028519bc:	mov	x0, xzr
1028519c0:	ret
1028519c4:	udf	#0x0
1028519c8:	udf	#0x0
1028519cc:	udf	#0x0

# ====== 0x1028519d0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).CreateTrigger ======
1028519d0:	adrp	x27, 39182 ; 0x10c15f000
1028519d4:	add	x27, x27, #0xc80
1028519d8:	ldp	x1, x2, [x27]
1028519dc:	mov	x0, xzr
1028519e0:	ret
1028519e4:	udf	#0x0
1028519e8:	udf	#0x0
1028519ec:	udf	#0x0

# ====== 0x1028519f0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).UpdateTrigger ======
1028519f0:	adrp	x27, 39182 ; 0x10c15f000
1028519f4:	add	x27, x27, #0xc80
1028519f8:	ldp	x1, x2, [x27]
1028519fc:	mov	x0, xzr
102851a00:	ret
102851a04:	udf	#0x0
102851a08:	udf	#0x0
102851a0c:	udf	#0x0

# ====== 0x102851a10  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).DeleteTrigger ======
102851a10:	adrp	x27, 39182 ; 0x10c15f000
102851a14:	add	x27, x27, #0xc80
102851a18:	ldp	x1, x2, [x27]
102851a1c:	mov	x0, xzr
102851a20:	ret
102851a24:	udf	#0x0
102851a28:	udf	#0x0
102851a2c:	udf	#0x0

# ====== 0x102851a30  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).RunTrigger ======
102851a30:	adrp	x27, 39182 ; 0x10c15f000
102851a34:	add	x27, x27, #0xc80
102851a38:	ldp	x1, x2, [x27]
102851a3c:	mov	x0, xzr
102851a40:	ret
102851a44:	udf	#0x0
102851a48:	udf	#0x0
102851a4c:	udf	#0x0

# ====== 0x102851a50  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).GetPermissionSettings ======
102851a50:	adrp	x27, 39182 ; 0x10c15f000
102851a54:	add	x27, x27, #0xc80
102851a58:	ldp	x1, x2, [x27]
102851a5c:	mov	x0, xzr
102851a60:	ret
102851a64:	udf	#0x0
102851a68:	udf	#0x0
102851a6c:	udf	#0x0

# ====== 0x102851a70  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).UpdatePermissionSettings ======
102851a70:	adrp	x27, 39182 ; 0x10c15f000
102851a74:	add	x27, x27, #0xc80
102851a78:	ldp	x1, x2, [x27]
102851a7c:	mov	x0, xzr
102851a80:	ret
102851a84:	udf	#0x0
102851a88:	udf	#0x0
102851a8c:	udf	#0x0

# ====== 0x102851a90  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ListEnvironments ======
102851a90:	adrp	x27, 39182 ; 0x10c15f000
102851a94:	add	x27, x27, #0xc80
102851a98:	ldp	x1, x2, [x27]
102851a9c:	mov	x0, xzr
102851aa0:	ret
102851aa4:	udf	#0x0
102851aa8:	udf	#0x0
102851aac:	udf	#0x0

# ====== 0x102851ab0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).DeleteAllUserData ======
102851ab0:	adrp	x27, 39182 ; 0x10c15f000
102851ab4:	add	x27, x27, #0xc80
102851ab8:	ldp	x1, x2, [x27]
102851abc:	mov	x0, xzr
102851ac0:	ret
102851ac4:	udf	#0x0
102851ac8:	udf	#0x0
102851acc:	udf	#0x0

# ====== 0x102851ad0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).GetUserDataDeletionStatus ======
102851ad0:	adrp	x27, 39182 ; 0x10c15f000
102851ad4:	add	x27, x27, #0xc80
102851ad8:	ldp	x1, x2, [x27]
102851adc:	mov	x0, xzr
102851ae0:	ret
102851ae4:	udf	#0x0
102851ae8:	udf	#0x0
102851aec:	udf	#0x0

# ====== 0x102851af0  google3/third_party/jetski/enterprise/enterprise.toConnectError ======
102851af0:	ldr	x16, [x28, #0x10]
102851af4:	sub	x17, sp, #0x40
102851af8:	cmp	x17, x16
102851afc:	b.ls	0x102851d24
102851b00:	str	x30, [sp, #-0xc0]!
102851b04:	stur	x29, [sp, #-0x8]
102851b08:	sub	x29, sp, #0x8
102851b0c:	str	x0, [sp, #0xc8]
102851b10:	stp	x2, x3, [sp, #0xd8]
102851b14:	cbz	x2, 0x102851d10
102851b18:	stp	x2, x3, [sp, #0xd8]
102851b1c:	stp	x0, x1, [sp, #0xc8]
102851b20:	mov	x0, x2
102851b24:	mov	x1, x3
102851b28:	bl	0x1006645a0
102851b2c:	tbz	w1, #0x0, 0x102851c6c
102851b30:	cbz	x0, 0x102851b44
102851b34:	ldr	x2, [x0]
102851b38:	cbz	x2, 0x102851b44
102851b3c:	ldrsw	x2, [x2, #0x8]
102851b40:	b	0x102851b48
102851b44:	mov	x2, xzr
102851b48:	mov	w3, w2
102851b4c:	sub	x3, x3, #0x1
102851b50:	cmp	x3, #0xf
102851b54:	b.hi	0x102851b68
102851b58:	adrp	x2, 5141 ; 0x103c66000
102851b5c:	add	x2, x2, #0xb8
102851b60:	ldr	w2, [x2, x3, lsl #2]
102851b64:	b	0x102851b70
102851b68:	cbz	w2, 0x102851c58
102851b6c:	mov	x2, #0xd
102851b70:	str	w2, [sp, #0x54]
102851b74:	cbz	x0, 0x102851b88
102851b78:	ldr	x3, [x0]
102851b7c:	cbz	x3, 0x102851b88
102851b80:	ldp	x3, x4, [x3, #0x10]
102851b84:	b	0x102851b90
102851b88:	mov	x4, xzr
102851b8c:	mov	x3, xzr
102851b90:	str	x4, [sp, #0x58]
102851b94:	str	x3, [sp, #0x70]
102851b98:	add	x2, sp, #0x88
102851b9c:	stp	xzr, xzr, [x2]
102851ba0:	stp	xzr, xzr, [x2, #0x10]
102851ba4:	ldp	x0, x1, [sp, #0xc8]
102851ba8:	bl	0x100086fc0
102851bac:	adrp	x2, 23467 ; 0x1083fc000
102851bb0:	add	x2, x2, #0xdc8
102851bb4:	stp	x2, x0, [sp, #0x88]
102851bb8:	ldr	x0, [sp, #0x70]
102851bbc:	ldr	x1, [sp, #0x58]
102851bc0:	bl	0x100086fc0
102851bc4:	adrp	x2, 23467 ; 0x1083fc000
102851bc8:	add	x2, x2, #0xdc8
102851bcc:	stp	x2, x0, [sp, #0x98]
102851bd0:	orr	x0, xzr, #0x1
102851bd4:	adrp	x1, 2989 ; 0x1033fe000
102851bd8:	add	x1, x1, #0x41c
102851bdc:	mov	x2, #0x13
102851be0:	add	x3, sp, #0x88
102851be4:	orr	x4, xzr, #0x2
102851be8:	mov	x5, x4
102851bec:	bl	0x100965a20
102851bf0:	str	x0, [sp, #0x60]
102851bf4:	str	x1, [sp, #0x78]
102851bf8:	orr	x0, xzr, #0x40
102851bfc:	adrp	x1, 25225 ; 0x108ada000
102851c00:	add	x1, x1, #0xac0
102851c04:	orr	x2, xzr, #0x1
102851c08:	bl	0x100022b20
102851c0c:	ldr	w2, [sp, #0x54]
102851c10:	str	w2, [x0]
102851c14:	ldr	x2, [sp, #0x60]
102851c18:	str	x2, [x0, #0x8]
102851c1c:	adrp	x27, 39521 ; 0x10c2b2000
102851c20:	ldr	w2, [x27, #0x360]
102851c24:	cbnz	w2, 0x102851c30
102851c28:	ldr	x2, [sp, #0x78]
102851c2c:	b	0x102851c3c
102851c30:	bl	0x100091dd0
102851c34:	ldr	x2, [sp, #0x78]
102851c38:	str	x2, [x25]
102851c3c:	str	x2, [x0, #0x10]
102851c40:	mov	x1, x0
102851c44:	adrp	x0, 26342 ; 0x108f37000
102851c48:	add	x0, x0, #0x88
102851c4c:	ldur	x29, [sp, #-0x8]
102851c50:	ldr	x30, [sp], #0xc0
102851c54:	ret
102851c58:	mov	x0, xzr
102851c5c:	mov	x1, xzr
102851c60:	ldur	x29, [sp, #-0x8]
102851c64:	ldr	x30, [sp], #0xc0
102851c68:	ret
102851c6c:	stp	xzr, xzr, [sp, #0xa8]
102851c70:	ldp	x0, x1, [sp, #0xc8]
102851c74:	bl	0x100086fc0
102851c78:	adrp	x2, 23467 ; 0x1083fc000
102851c7c:	add	x2, x2, #0xdc8
102851c80:	stp	x2, x0, [sp, #0xa8]
102851c84:	orr	x0, xzr, #0x1
102851c88:	ldp	x1, x2, [sp, #0xd8]
102851c8c:	adrp	x3, 2915 ; 0x1033b4000
102851c90:	add	x3, x3, #0xd5c
102851c94:	orr	x4, xzr, #0xf
102851c98:	add	x5, sp, #0xa8
102851c9c:	mov	x6, x0
102851ca0:	mov	x7, x0
102851ca4:	bl	0x100965ef0
102851ca8:	str	x0, [sp, #0x68]
102851cac:	str	x1, [sp, #0x80]
102851cb0:	orr	x0, xzr, #0x40
102851cb4:	adrp	x1, 25225 ; 0x108ada000
102851cb8:	add	x1, x1, #0xac0
102851cbc:	orr	x2, xzr, #0x1
102851cc0:	bl	0x100022b20
102851cc4:	mov	x2, #0xd
102851cc8:	str	w2, [x0]
102851ccc:	ldr	x2, [sp, #0x68]
102851cd0:	str	x2, [x0, #0x8]
102851cd4:	adrp	x27, 39521 ; 0x10c2b2000
102851cd8:	ldr	w2, [x27, #0x360]
102851cdc:	cbnz	w2, 0x102851ce8
102851ce0:	ldr	x2, [sp, #0x80]
102851ce4:	b	0x102851cf4
102851ce8:	bl	0x100091dd0
102851cec:	ldr	x2, [sp, #0x80]
102851cf0:	str	x2, [x25]
102851cf4:	str	x2, [x0, #0x10]
102851cf8:	mov	x1, x0
102851cfc:	adrp	x0, 26342 ; 0x108f37000
102851d00:	add	x0, x0, #0x88
102851d04:	ldur	x29, [sp, #-0x8]
102851d08:	ldr	x30, [sp], #0xc0
102851d0c:	ret
102851d10:	mov	x0, xzr
102851d14:	mov	x1, xzr
102851d18:	ldur	x29, [sp, #-0x8]
102851d1c:	ldr	x30, [sp], #0xc0
102851d20:	ret
102851d24:	stp	x0, x1, [sp, #0x8]
102851d28:	stp	x2, x3, [sp, #0x18]
102851d2c:	mov	x3, x30
102851d30:	bl	0x10008fe50
102851d34:	ldp	x0, x1, [sp, #0x8]
102851d38:	ldp	x2, x3, [sp, #0x18]
102851d3c:	b	0x102851af0

# ====== 0x102851d40  google3/third_party/jetski/enterprise/enterprise.FormatTaskName ======
102851d40:	ldr	x16, [x28, #0x10]
102851d44:	cmp	sp, x16
102851d48:	b.ls	0x102851e08
102851d4c:	str	x30, [sp, #-0x70]!
102851d50:	stur	x29, [sp, #-0x8]
102851d54:	sub	x29, sp, #0x8
102851d58:	str	x0, [sp, #0x78]
102851d5c:	str	x2, [sp, #0x88]
102851d60:	nop
102851d64:	cbz	x1, 0x102851d80
102851d68:	sub	x4, x1, #0x1
102851d6c:	ldrsb	x5, [x0, x4]
102851d70:	ubfx	x5, x5, #0, #8
102851d74:	cmp	w5, #0x2f
102851d78:	b.ne	0x102851d80
102851d7c:	mov	x1, x4
102851d80:	nop
102851d84:	cbz	x3, 0x102851dac
102851d88:	ldrsb	x4, [x2]
102851d8c:	ubfx	x4, x4, #0, #8
102851d90:	cmp	w4, #0x2f
102851d94:	b.ne	0x102851dac
102851d98:	sub	x3, x3, #0x1
102851d9c:	neg	x4, x3
102851da0:	asr	x4, x4, #63
102851da4:	and	x4, x4, #0x1
102851da8:	add	x2, x2, x4
102851dac:	stp	x3, x2, [sp, #0x38]
102851db0:	add	x2, sp, #0x48
102851db4:	stp	xzr, xzr, [x2]
102851db8:	stp	xzr, xzr, [x2, #0x10]
102851dbc:	bl	0x100086fc0
102851dc0:	adrp	x2, 23467 ; 0x1083fc000
102851dc4:	add	x2, x2, #0xdc8
102851dc8:	stp	x2, x0, [sp, #0x48]
102851dcc:	ldp	x1, x0, [sp, #0x38]
102851dd0:	bl	0x100086fc0
102851dd4:	adrp	x2, 23467 ; 0x1083fc000
102851dd8:	add	x2, x2, #0xdc8
102851ddc:	stp	x2, x0, [sp, #0x58]
102851de0:	adrp	x0, 2824 ; 0x103359000
102851de4:	add	x0, x0, #0xa55
102851de8:	mov	x1, #0xb
102851dec:	add	x2, sp, #0x48
102851df0:	orr	x3, xzr, #0x2
102851df4:	mov	x4, x3
102851df8:	bl	0x100112000
102851dfc:	ldur	x29, [sp, #-0x8]
102851e00:	ldr	x30, [sp], #0x70
102851e04:	ret
102851e08:	stp	x0, x1, [sp, #0x8]
102851e0c:	stp	x2, x3, [sp, #0x18]
102851e10:	mov	x3, x30
102851e14:	bl	0x10008fe50
102851e18:	ldp	x0, x1, [sp, #0x8]
102851e1c:	ldp	x2, x3, [sp, #0x18]
102851e20:	b	0x102851d40
102851e24:	udf	#0x0
102851e28:	udf	#0x0
102851e2c:	udf	#0x0

# ====== 0x102851e30  google3/third_party/jetski/enterprise/enterprise.ParseTaskName ======
102851e30:	ldr	x16, [x28, #0x10]
102851e34:	cmp	sp, x16
102851e38:	b.ls	0x1028520b8
102851e3c:	str	x30, [sp, #-0x50]!
102851e40:	stur	x29, [sp, #-0x8]
102851e44:	sub	x29, sp, #0x8
102851e48:	stp	x0, x1, [sp, #0x58]
102851e4c:	adrp	x2, 5127 ; 0x103c58000
102851e50:	add	x2, x2, #0xf88
102851e54:	orr	x3, xzr, #0x1
102851e58:	bl	0x1001320d0
102851e5c:	adrp	x2, 5127 ; 0x103c58000
102851e60:	add	x2, x2, #0xf88
102851e64:	orr	x3, xzr, #0x1
102851e68:	mov	x4, xzr
102851e6c:	mov	x5, #-0x1
102851e70:	bl	0x10012fc00
102851e74:	cmp	x1, #0x8
102851e78:	b.ne	0x102851f5c
102851e7c:	ldp	x10, x11, [x0]
102851e80:	cmp	x11, #0x8
102851e84:	b.ne	0x102851f5c
102851e88:	ldr	x10, [x10]
102851e8c:	mov	x11, #0x7270
102851e90:	movk	x11, #0x6a6f, lsl #16
102851e94:	movk	x11, #0x6365, lsl #32
102851e98:	movk	x11, #0x7374, lsl #48
102851e9c:	cmp	x10, x11
102851ea0:	b.ne	0x102851f5c
102851ea4:	ldp	x10, x11, [x0, #0x20]
102851ea8:	cmp	x11, #0x9
102851eac:	b.ne	0x102851f5c
102851eb0:	ldr	x11, [x10]
102851eb4:	mov	x12, #0x6f6c
102851eb8:	movk	x12, #0x6163, lsl #16
102851ebc:	movk	x12, #0x6974, lsl #32
102851ec0:	movk	x12, #0x6e6f, lsl #48
102851ec4:	cmp	x11, x12
102851ec8:	b.ne	0x102851f5c
102851ecc:	ldrb	w10, [x10, #0x8]
102851ed0:	cmp	w10, #0x73
102851ed4:	b.ne	0x102851f5c
102851ed8:	ldp	x10, x11, [x0, #0x40]
102851edc:	cmp	x11, #0x6
102851ee0:	b.ne	0x102851f5c
102851ee4:	ldr	w11, [x10]
102851ee8:	mov	x12, #0x6761
102851eec:	movk	x12, #0x6e65, lsl #16
102851ef0:	cmp	w11, w12
102851ef4:	b.ne	0x102851f5c
102851ef8:	ldrh	w10, [x10, #0x4]
102851efc:	mov	x11, #0x7374
102851f00:	cmp	w10, w11
102851f04:	b.ne	0x102851f5c
102851f08:	ldp	x10, x11, [x0, #0x60]
102851f0c:	cmp	x11, #0x5
102851f10:	b.ne	0x102851f5c
102851f14:	ldr	w11, [x10]
102851f18:	mov	x12, #0x6174
102851f1c:	movk	x12, #0x6b73, lsl #16
102851f20:	cmp	w11, w12
102851f24:	b.ne	0x102851f5c
102851f28:	ldrb	w10, [x10, #0x4]
102851f2c:	cmp	w10, #0x73
102851f30:	b.ne	0x102851f5c
102851f34:	ldp	x10, x1, [x0, #0x10]
102851f38:	ldp	x2, x3, [x0, #0x30]
102851f3c:	ldp	x4, x5, [x0, #0x50]
102851f40:	ldp	x6, x7, [x0, #0x70]
102851f44:	mov	x0, x10
102851f48:	mov	x8, xzr
102851f4c:	mov	x9, xzr
102851f50:	ldur	x29, [sp, #-0x8]
102851f54:	ldr	x30, [sp], #0x50
102851f58:	ret
102851f5c:	cmp	x1, #0x6
102851f60:	b.ne	0x102852018
102851f64:	ldp	x10, x11, [x0]
102851f68:	cmp	x11, #0x8
102851f6c:	b.ne	0x102852018
102851f70:	ldr	x10, [x10]
102851f74:	mov	x11, #0x7270
102851f78:	movk	x11, #0x6a6f, lsl #16
102851f7c:	movk	x11, #0x6365, lsl #32
102851f80:	movk	x11, #0x7374, lsl #48
102851f84:	cmp	x10, x11
102851f88:	b.ne	0x102852018
102851f8c:	ldp	x10, x11, [x0, #0x20]
102851f90:	cmp	x11, #0x9
102851f94:	b.ne	0x102852018
102851f98:	ldr	x11, [x10]
102851f9c:	mov	x12, #0x6f6c
102851fa0:	movk	x12, #0x6163, lsl #16
102851fa4:	movk	x12, #0x6974, lsl #32
102851fa8:	movk	x12, #0x6e6f, lsl #48
102851fac:	cmp	x11, x12
102851fb0:	b.ne	0x102852018
102851fb4:	ldrb	w10, [x10, #0x8]
102851fb8:	cmp	w10, #0x73
102851fbc:	b.ne	0x102852018
102851fc0:	ldp	x10, x11, [x0, #0x40]
102851fc4:	cmp	x11, #0x5
102851fc8:	b.ne	0x102852018
102851fcc:	ldr	w11, [x10]
102851fd0:	mov	x12, #0x6174
102851fd4:	movk	x12, #0x6b73, lsl #16
102851fd8:	cmp	w11, w12
102851fdc:	b.ne	0x102852018
102851fe0:	ldrb	w10, [x10, #0x4]
102851fe4:	cmp	w10, #0x73
102851fe8:	b.ne	0x102852018
102851fec:	ldp	x10, x1, [x0, #0x10]
102851ff0:	ldp	x2, x3, [x0, #0x30]
102851ff4:	ldp	x6, x7, [x0, #0x50]
102851ff8:	mov	x0, x10
102851ffc:	mov	x4, xzr
102852000:	mov	x5, xzr
102852004:	mov	x8, xzr
102852008:	mov	x9, xzr
10285200c:	ldur	x29, [sp, #-0x8]
102852010:	ldr	x30, [sp], #0x50
102852014:	ret
102852018:	stp	xzr, xzr, [sp, #0x38]
10285201c:	ldp	x0, x1, [sp, #0x58]
102852020:	bl	0x100086fc0
102852024:	adrp	x2, 23466 ; 0x1083fc000
102852028:	add	x2, x2, #0xdc8
10285202c:	stp	x2, x0, [sp, #0x38]
102852030:	adrp	x0, 3181 ; 0x1034bf000
102852034:	add	x0, x0, #0x671
102852038:	mov	x1, #0x23
10285203c:	add	x2, sp, #0x38
102852040:	orr	x3, xzr, #0x1
102852044:	mov	x4, x3
102852048:	bl	0x10010f4d0
10285204c:	cbnz	x0, 0x102852084
102852050:	nop
102852054:	orr	x0, xzr, #0x10
102852058:	adrp	x1, 24022 ; 0x108628000
10285205c:	add	x1, x1, #0xa78
102852060:	orr	x2, xzr, #0x1
102852064:	bl	0x100021d10
102852068:	adrp	x3, 3181 ; 0x1034bf000
10285206c:	add	x3, x3, #0x671
102852070:	mov	x4, #0x23
102852074:	stp	x3, x4, [x0]
102852078:	mov	x1, x0
10285207c:	adrp	x0, 26340 ; 0x108f36000
102852080:	add	x0, x0, #0xfe8
102852084:	mov	x2, xzr
102852088:	mov	x3, xzr
10285208c:	mov	x4, xzr
102852090:	mov	x5, xzr
102852094:	mov	x6, xzr
102852098:	mov	x7, xzr
10285209c:	mov	x8, x0
1028520a0:	mov	x9, x1
1028520a4:	mov	x0, xzr
1028520a8:	mov	x1, xzr
1028520ac:	ldur	x29, [sp, #-0x8]
1028520b0:	ldr	x30, [sp], #0x50
1028520b4:	ret
1028520b8:	stp	x0, x1, [sp, #0x8]
1028520bc:	mov	x3, x30
1028520c0:	bl	0x10008fe50
1028520c4:	ldp	x0, x1, [sp, #0x8]
1028520c8:	b	0x102851e30
1028520cc:	udf	#0x0

# ====== 0x1028520d0  google3/third_party/jetski/enterprise/enterprise.ResolveTaskName ======
1028520d0:	ldr	x16, [x28, #0x10]
1028520d4:	cmp	sp, x16
1028520d8:	b.ls	0x102852154
1028520dc:	str	x30, [sp, #-0x30]!
1028520e0:	stur	x29, [sp, #-0x8]
1028520e4:	sub	x29, sp, #0x8
1028520e8:	str	x0, [sp, #0x38]
1028520ec:	str	x2, [sp, #0x48]
1028520f0:	nop
1028520f4:	cmp	x3, #0x9
1028520f8:	b.lt	0x102852144
1028520fc:	ldr	x4, [x2]
102852100:	ldrsb	x5, [x2, #0x8]
102852104:	ubfx	x5, x5, #0, #8
102852108:	mov	x6, #0x7270
10285210c:	movk	x6, #0x6a6f, lsl #16
102852110:	movk	x6, #0x6365, lsl #32
102852114:	movk	x6, #0x7374, lsl #48
102852118:	cmp	x4, x6
10285211c:	cset	x4, eq
102852120:	cmp	w5, #0x2f
102852124:	cset	x5, eq
102852128:	and	x4, x4, x5
10285212c:	tbz	w4, #0x0, 0x102852144
102852130:	mov	x0, x2
102852134:	mov	x1, x3
102852138:	ldur	x29, [sp, #-0x8]
10285213c:	ldr	x30, [sp], #0x30
102852140:	ret
102852144:	bl	0x102851d40
102852148:	ldur	x29, [sp, #-0x8]
10285214c:	ldr	x30, [sp], #0x30
102852150:	ret
102852154:	stp	x0, x1, [sp, #0x8]
102852158:	stp	x2, x3, [sp, #0x18]
10285215c:	mov	x3, x30
102852160:	bl	0x10008fe50
102852164:	ldp	x0, x1, [sp, #0x8]
102852168:	ldp	x2, x3, [sp, #0x18]
10285216c:	b	0x1028520d0

# ====== 0x102852170  google3/third_party/jetski/enterprise/enterprise.(*opRouter).claim ======
102852170:	ldr	x16, [x28, #0x10]
102852174:	cmp	sp, x16
102852178:	b.ls	0x1028522bc
10285217c:	str	x30, [sp, #-0x50]!
102852180:	stur	x29, [sp, #-0x8]
102852184:	sub	x29, sp, #0x8
102852188:	str	x1, [sp, #0x60]
10285218c:	str	xzr, [sp, #0x40]
102852190:	strb	wzr, [sp, #0x2f]
102852194:	strb	wzr, [sp, #0x2e]
102852198:	ldrsb	x27, [x0]
10285219c:	add	x4, x0, #0x30
1028521a0:	adrp	x27, 39516 ; 0x10c2ae000
1028521a4:	ldrb	w5, [x27, #0x78e]
1028521a8:	tbz	w5, #0x0, 0x1028521c4
1028521ac:	orr	x5, xzr, #0x1
1028521b0:	mov	w27, wzr
1028521b8:	cmp	w27, wzr
1028521bc:	cset	x6, eq
1028521c0:	b	0x1028521e0
1028521c4:	orr	x5, xzr, #0x1
1028521c8:	ldaxr	w27, [x4]
1028521cc:	cmp	w27, wzr
1028521d0:	b.ne	0x1028521dc
1028521d4:	stlxr	w27, w5, [x4]
1028521d8:	cbnz	x27, 0x1028521c8
1028521dc:	cset	x6, eq
1028521e0:	str	x0, [sp, #0x58]
1028521e4:	stp	x1, x2, [sp, #0x60]
1028521e8:	tbnz	w6, #0x0, 0x1028521fc
1028521ec:	add	x0, x0, #0x30
1028521f0:	bl	0x10009a550
1028521f4:	ldp	x0, x1, [sp, #0x58]
1028521f8:	ldr	x2, [sp, #0x68]
1028521fc:	add	x4, x0, #0x30
102852200:	adrp	x5, 9 ; 0x10285b000
102852204:	add	x5, x5, #0x400
102852208:	stp	x5, x4, [sp, #0x30]
10285220c:	add	x4, sp, #0x30
102852210:	str	x4, [sp, #0x40]
102852214:	orr	x4, xzr, #0x1
102852218:	strb	w4, [sp, #0x2f]
10285221c:	ldr	x4, [x0, #0x38]
102852220:	adrp	x0, 22797 ; 0x10815f000
102852224:	add	x0, x0, #0x458
102852228:	mov	x3, x2
10285222c:	mov	x2, x1
102852230:	mov	x1, x4
102852234:	bl	0x10000a840
102852238:	ldrb	w4, [x0]
10285223c:	tbz	w4, #0x0, 0x102852264
102852240:	strb	wzr, [sp, #0x2e]
102852244:	strb	wzr, [sp, #0x2f]
102852248:	ldr	x26, [sp, #0x40]
10285224c:	ldr	x0, [x26]
102852250:	blr	x0
102852254:	ldrb	w0, [sp, #0x2e]
102852258:	ldur	x29, [sp, #-0x8]
10285225c:	ldr	x30, [sp], #0x50
102852260:	ret
102852264:	ldr	x4, [sp, #0x58]
102852268:	ldr	x1, [x4, #0x38]
10285226c:	adrp	x0, 22797 ; 0x10815f000
102852270:	add	x0, x0, #0x458
102852274:	ldp	x2, x3, [sp, #0x60]
102852278:	bl	0x10000ad40
10285227c:	orr	x4, xzr, #0x1
102852280:	strb	w4, [x0]
102852284:	strb	w4, [sp, #0x2e]
102852288:	strb	wzr, [sp, #0x2f]
10285228c:	ldr	x26, [sp, #0x40]
102852290:	ldr	x4, [x26]
102852294:	blr	x4
102852298:	ldrb	w0, [sp, #0x2e]
10285229c:	ldur	x29, [sp, #-0x8]
1028522a0:	ldr	x30, [sp], #0x50
1028522a4:	ret
1028522a8:	bl	0x10004cdc0
1028522ac:	ldrb	w0, [sp, #0x2e]
1028522b0:	ldur	x29, [sp, #-0x8]
1028522b4:	ldr	x30, [sp], #0x50
1028522b8:	ret
1028522bc:	stp	x0, x1, [sp, #0x8]
1028522c0:	str	x2, [sp, #0x18]
1028522c4:	mov	x3, x30
1028522c8:	bl	0x10008fe50
1028522cc:	ldp	x0, x1, [sp, #0x8]
1028522d0:	ldr	x2, [sp, #0x18]
1028522d4:	b	0x102852170
1028522d8:	udf	#0x0
1028522dc:	udf	#0x0

# ====== 0x1028522e0  google3/third_party/jetski/enterprise/enterprise.(*opRouter).handle ======
1028522e0:	ldr	x16, [x28, #0x10]
1028522e4:	sub	x17, sp, #0x70
1028522e8:	cmp	x17, x16
1028522ec:	b.ls	0x1028526ec
1028522f0:	str	x30, [sp, #-0xf0]!
1028522f4:	stur	x29, [sp, #-0x8]
1028522f8:	sub	x29, sp, #0x8
1028522fc:	stp	x1, x2, [sp, #0x100]
102852300:	cbz	x3, 0x10285230c
102852304:	ldp	x3, x5, [x3, #0x28]
102852308:	b	0x102852314
10285230c:	mov	x5, xzr
102852310:	mov	x3, xzr
102852314:	str	x0, [sp, #0xf8]
102852318:	str	x4, [sp, #0x118]
10285231c:	str	x5, [sp, #0x50]
102852320:	str	x3, [sp, #0x88]
102852324:	stp	x1, x2, [sp, #0x100]
102852328:	mov	x6, xzr
10285232c:	b	0x102852334
102852330:	add	x6, x6, #0x1
102852334:	cmp	x5, x6
102852338:	b.le	0x1028525e4
10285233c:	ldr	x7, [x3, x6, lsl #3]
102852340:	cbz	x7, 0x102852368
102852344:	ldp	x8, x9, [x7, #0x8]
102852348:	adrp	x10, 26366 ; 0x108f50000
10285234c:	add	x10, x10, #0x548
102852350:	cmp	x8, x10
102852354:	b.eq	0x10285235c
102852358:	mov	x9, xzr
10285235c:	b.ne	0x102852370
102852360:	ldr	x8, [x9]
102852364:	b	0x102852374
102852368:	adrp	x10, 26366 ; 0x108f50000
10285236c:	add	x10, x10, #0x548
102852370:	mov	x8, xzr
102852374:	cbz	x7, 0x10285239c
102852378:	ldp	x7, x9, [x7, #0x8]
10285237c:	adrp	x11, 26366 ; 0x108f50000
102852380:	add	x11, x11, #0x568
102852384:	cmp	x7, x11
102852388:	b.eq	0x102852390
10285238c:	mov	x9, xzr
102852390:	b.ne	0x1028523a4
102852394:	ldr	x7, [x9]
102852398:	b	0x1028523a8
10285239c:	adrp	x11, 26366 ; 0x108f50000
1028523a0:	add	x11, x11, #0x568
1028523a4:	mov	x7, xzr
1028523a8:	cbz	x7, 0x1028523b4
1028523ac:	nop
1028523b0:	ldr	x8, [x7, #0x10]
1028523b4:	cbz	x8, 0x1028523dc
1028523b8:	ldp	x7, x8, [x8, #0x10]
1028523bc:	adrp	x9, 26366 ; 0x108f50000
1028523c0:	add	x9, x9, #0x4a8
1028523c4:	cmp	x7, x9
1028523c8:	b.eq	0x1028523d0
1028523cc:	mov	x8, xzr
1028523d0:	b.ne	0x1028523e4
1028523d4:	ldr	x7, [x8]
1028523d8:	b	0x1028523e8
1028523dc:	adrp	x9, 26366 ; 0x108f50000
1028523e0:	add	x9, x9, #0x4a8
1028523e4:	mov	x7, xzr
1028523e8:	cbz	x7, 0x102852410
1028523ec:	ldp	x8, x12, [x7, #0x10]
1028523f0:	adrp	x13, 26366 ; 0x108f50000
1028523f4:	add	x13, x13, #0x4c8
1028523f8:	cmp	x8, x13
1028523fc:	b.eq	0x102852404
102852400:	mov	x12, xzr
102852404:	b.ne	0x102852418
102852408:	ldr	x8, [x12]
10285240c:	b	0x10285241c
102852410:	adrp	x13, 26366 ; 0x108f50000
102852414:	add	x13, x13, #0x4c8
102852418:	mov	x8, xzr
10285241c:	str	x6, [sp, #0x68]
102852420:	cbz	x8, 0x102852498
102852424:	ldr	x12, [x8, #0x10]
102852428:	cbz	x12, 0x102852434
10285242c:	ldp	x12, x14, [x12]
102852430:	b	0x10285243c
102852434:	mov	x14, xzr
102852438:	mov	x12, xzr
10285243c:	str	x14, [sp, #0x48]
102852440:	str	x12, [sp, #0x80]
102852444:	stp	x8, x7, [sp, #0x90]
102852448:	adrp	x15, 2774 ; 0x103328000
10285244c:	add	x15, x15, #0x82
102852450:	mov	x16, #0x9
102852454:	stp	x15, x16, [sp, #0xa8]
102852458:	adrp	x15, 2729 ; 0x1032fb000
10285245c:	add	x15, x15, #0x57
102852460:	orr	x17, xzr, #0x7
102852464:	stp	x15, x17, [sp, #0xb8]
102852468:	adrp	x15, 2681 ; 0x1032cb000
10285246c:	add	x15, x15, #0x8a9
102852470:	orr	x19, xzr, #0x3
102852474:	stp	x15, x19, [sp, #0xc8]
102852478:	adrp	x15, 2711 ; 0x1032e9000
10285247c:	add	x15, x15, #0xe70
102852480:	orr	x20, xzr, #0x6
102852484:	stp	x15, x20, [sp, #0xd8]
102852488:	add	x15, sp, #0xa8
10285248c:	nop
102852490:	mov	x21, xzr
102852494:	b	0x1028525f8
102852498:	orr	x12, xzr, #0x1
10285249c:	tbnz	w12, #0x0, 0x102852330
1028524a0:	cbz	x7, 0x1028524c0
1028524a4:	ldr	x7, [x7, #0x20]
1028524a8:	cbz	x7, 0x1028524b4
1028524ac:	ldp	x7, x12, [x7]
1028524b0:	b	0x1028524c8
1028524b4:	mov	x7, xzr
1028524b8:	mov	x12, xzr
1028524bc:	b	0x1028524c8
1028524c0:	mov	x7, xzr
1028524c4:	mov	x12, xzr
1028524c8:	cbz	x8, 0x1028524e8
1028524cc:	ldr	x14, [x8, #0x10]
1028524d0:	cbz	x14, 0x1028524dc
1028524d4:	ldp	x14, x15, [x14]
1028524d8:	b	0x1028524f0
1028524dc:	mov	x14, xzr
1028524e0:	mov	x15, xzr
1028524e4:	b	0x1028524f0
1028524e8:	mov	x14, xzr
1028524ec:	mov	x15, xzr
1028524f0:	str	x15, [sp, #0x38]
1028524f4:	str	x14, [sp, #0x70]
1028524f8:	str	x12, [sp, #0x40]
1028524fc:	str	x7, [sp, #0x78]
102852500:	cbz	x8, 0x10285250c
102852504:	ldr	x8, [x8, #0x18]
102852508:	b	0x102852510
10285250c:	mov	x8, xzr
102852510:	mov	x0, x8
102852514:	bl	0x102855350
102852518:	str	x0, [sp, #0xa0]
10285251c:	mov	x0, #0x50
102852520:	adrp	x1, 25600 ; 0x108c52000
102852524:	add	x1, x1, #0x368
102852528:	orr	x2, xzr, #0x1
10285252c:	bl	0x100022e60
102852530:	adrp	x1, 9 ; 0x10285b000
102852534:	add	x1, x1, #0x470
102852538:	str	x1, [x0]
10285253c:	adrp	x27, 39520 ; 0x10c2b2000
102852540:	ldr	w1, [x27, #0x360]
102852544:	cbnz	w1, 0x102852564
102852548:	ldr	x1, [sp, #0xf8]
10285254c:	ldr	x2, [sp, #0x108]
102852550:	ldr	x3, [sp, #0x70]
102852554:	ldr	x4, [sp, #0xa0]
102852558:	ldr	x5, [sp, #0x78]
10285255c:	ldr	x6, [sp, #0x118]
102852560:	b	0x10285258c
102852564:	bl	0x100091e20
102852568:	ldr	x1, [sp, #0xf8]
10285256c:	ldr	x2, [sp, #0x108]
102852570:	stp	x1, x2, [x25]
102852574:	ldr	x3, [sp, #0x70]
102852578:	ldr	x4, [sp, #0xa0]
10285257c:	stp	x3, x4, [x25, #0x10]
102852580:	ldr	x5, [sp, #0x78]
102852584:	ldr	x6, [sp, #0x118]
102852588:	stp	x5, x6, [x25, #0x20]
10285258c:	ldr	x7, [sp, #0x100]
102852590:	stp	x1, x7, [x0, #0x8]
102852594:	stp	x2, x3, [x0, #0x18]
102852598:	ldr	x1, [sp, #0x38]
10285259c:	stp	x1, x4, [x0, #0x28]
1028525a0:	ldr	x1, [sp, #0x40]
1028525a4:	stp	x5, x1, [x0, #0x38]
1028525a8:	str	x6, [x0, #0x48]
1028525ac:	bl	0x10005a7a0
1028525b0:	ldr	x2, [sp, #0x108]
1028525b4:	ldr	x3, [sp, #0x88]
1028525b8:	ldr	x5, [sp, #0x50]
1028525bc:	ldr	x6, [sp, #0x68]
1028525c0:	adrp	x9, 26366 ; 0x108f50000
1028525c4:	add	x9, x9, #0x4a8
1028525c8:	adrp	x10, 26366 ; 0x108f50000
1028525cc:	add	x10, x10, #0x548
1028525d0:	adrp	x11, 26366 ; 0x108f50000
1028525d4:	add	x11, x11, #0x568
1028525d8:	adrp	x13, 26366 ; 0x108f50000
1028525dc:	add	x13, x13, #0x4c8
1028525e0:	b	0x102852330
1028525e4:	ldur	x29, [sp, #-0x8]
1028525e8:	ldr	x30, [sp], #0xf0
1028525ec:	ret
1028525f0:	add	x15, x22, #0x10
1028525f4:	add	x21, x21, #0x1
1028525f8:	cmp	x21, #0x4
1028525fc:	b.ge	0x1028526e4
102852600:	mov	x22, x15
102852604:	ldp	x15, x23, [x15]
102852608:	cmp	x14, x23
10285260c:	b.lt	0x1028525f0
102852610:	stp	x22, x21, [sp, #0x58]
102852614:	mov	x0, x12
102852618:	mov	x1, x15
10285261c:	mov	x2, x23
102852620:	bl	0x10000c320
102852624:	tbnz	w0, #0x0, 0x102852678
102852628:	ldr	x3, [sp, #0x88]
10285262c:	ldr	x5, [sp, #0x50]
102852630:	ldr	x6, [sp, #0x68]
102852634:	ldp	x8, x7, [sp, #0x90]
102852638:	adrp	x9, 26366 ; 0x108f50000
10285263c:	add	x9, x9, #0x4a8
102852640:	adrp	x10, 26366 ; 0x108f50000
102852644:	add	x10, x10, #0x548
102852648:	adrp	x11, 26366 ; 0x108f50000
10285264c:	add	x11, x11, #0x568
102852650:	ldr	x12, [sp, #0x80]
102852654:	adrp	x13, 26366 ; 0x108f50000
102852658:	add	x13, x13, #0x4c8
10285265c:	ldr	x14, [sp, #0x48]
102852660:	mov	x16, #0x9
102852664:	orr	x17, xzr, #0x7
102852668:	orr	x19, xzr, #0x3
10285266c:	orr	x20, xzr, #0x6
102852670:	ldp	x22, x21, [sp, #0x58]
102852674:	b	0x1028525f0
102852678:	ldr	x0, [sp, #0x98]
10285267c:	cbz	x0, 0x10285269c
102852680:	ldr	x3, [x0, #0x20]
102852684:	cbz	x3, 0x102852690
102852688:	ldp	x1, x2, [x3]
10285268c:	b	0x1028526a4
102852690:	mov	x2, xzr
102852694:	mov	x1, xzr
102852698:	b	0x1028526a4
10285269c:	mov	x2, xzr
1028526a0:	mov	x1, xzr
1028526a4:	ldr	x0, [sp, #0xf8]
1028526a8:	bl	0x102852170
1028526ac:	eor	x12, x0, #0x1
1028526b0:	ldr	x3, [sp, #0x88]
1028526b4:	ldr	x5, [sp, #0x50]
1028526b8:	ldr	x6, [sp, #0x68]
1028526bc:	ldp	x8, x7, [sp, #0x90]
1028526c0:	adrp	x9, 26366 ; 0x108f50000
1028526c4:	add	x9, x9, #0x4a8
1028526c8:	adrp	x10, 26366 ; 0x108f50000
1028526cc:	add	x10, x10, #0x548
1028526d0:	adrp	x11, 26366 ; 0x108f50000
1028526d4:	add	x11, x11, #0x568
1028526d8:	adrp	x13, 26366 ; 0x108f50000
1028526dc:	add	x13, x13, #0x4c8
1028526e0:	b	0x10285249c
1028526e4:	orr	x12, xzr, #0x1
1028526e8:	b	0x10285249c
1028526ec:	stp	x0, x1, [sp, #0x8]
1028526f0:	stp	x2, x3, [sp, #0x18]
1028526f4:	str	x4, [sp, #0x28]
1028526f8:	mov	x3, x30
1028526fc:	bl	0x10008fe50
102852700:	ldp	x0, x1, [sp, #0x8]
102852704:	ldp	x2, x3, [sp, #0x18]
102852708:	ldr	x4, [sp, #0x28]
10285270c:	b	0x1028522e0

# ====== 0x102852710  google3/third_party/jetski/enterprise/enterprise.(*opRouter).run ======
102852710:	ldr	x16, [x28, #0x10]
102852714:	cmp	sp, x16
102852718:	b.ls	0x102852abc
10285271c:	str	x30, [sp, #-0x70]!
102852720:	stur	x29, [sp, #-0x8]
102852724:	sub	x29, sp, #0x8
102852728:	stp	x1, x2, [sp, #0x80]
10285272c:	str	x3, [sp, #0x90]
102852730:	nop
102852734:	cmp	x4, #0x3
102852738:	b.lt	0x102852778
10285273c:	ldrsh	x6, [x3]
102852740:	ldrsb	x7, [x3, #0x2]
102852744:	ubfx	x6, x6, #0, #16
102852748:	ubfx	x7, x7, #0, #8
10285274c:	mov	x8, #0x7366
102852750:	cmp	w6, w8
102852754:	cset	x6, eq
102852758:	cmp	w7, #0x2e
10285275c:	cset	x7, eq
102852760:	and	x6, x6, x7
102852764:	tbz	w6, #0x0, 0x102852778
102852768:	bl	0x102852ae0
10285276c:	ldur	x29, [sp, #-0x8]
102852770:	ldr	x30, [sp], #0x70
102852774:	ret
102852778:	nop
10285277c:	cmp	x4, #0x6
102852780:	b.lt	0x1028527c4
102852784:	ldrsw	x6, [x3]
102852788:	ldrsh	x7, [x3, #0x4]
10285278c:	ubfx	x7, x7, #0, #16
102852790:	mov	x8, #0x2e6c
102852794:	cmp	w7, w8
102852798:	cset	x7, eq
10285279c:	mov	x8, #0x6873
1028527a0:	movk	x8, #0x6c65, lsl #16
1028527a4:	cmp	w6, w8
1028527a8:	cset	x6, eq
1028527ac:	and	x6, x6, x7
1028527b0:	tbz	w6, #0x0, 0x1028527c4
1028527b4:	bl	0x102853ba0
1028527b8:	ldur	x29, [sp, #-0x8]
1028527bc:	ldr	x30, [sp], #0x70
1028527c0:	ret
1028527c4:	cmp	x4, #0x14
1028527c8:	b.ne	0x102852820
1028527cc:	ldp	x0, x1, [x3]
1028527d0:	ldrsw	x2, [x3, #0x10]
1028527d4:	mov	x5, #0x666e
1028527d8:	movk	x5, #0x6769, lsl #16
1028527dc:	cmp	w2, w5
1028527e0:	cset	x2, eq
1028527e4:	mov	x5, #0x6c65
1028527e8:	movk	x5, #0x7669, lsl #16
1028527ec:	movk	x5, #0x7265, lsl #32
1028527f0:	movk	x5, #0x6f43, lsl #48
1028527f4:	cmp	x1, x5
1028527f8:	cset	x1, eq
1028527fc:	mov	x5, #0x6b73
102852800:	movk	x5, #0x6c69, lsl #16
102852804:	movk	x5, #0x736c, lsl #32
102852808:	movk	x5, #0x442e, lsl #48
10285280c:	cmp	x0, x5
102852810:	cset	x0, eq
102852814:	and	x0, x1, x0
102852818:	and	x0, x0, x2
10285281c:	tbnz	w0, #0x0, 0x102852888
102852820:	cmp	x4, #0x15
102852824:	b.ne	0x1028528dc
102852828:	ldp	x0, x1, [x3]
10285282c:	ldur	x2, [x3, #0xd]
102852830:	mov	x5, #0x6469
102852834:	movk	x5, #0x6e65, lsl #16
102852838:	movk	x5, #0x6974, lsl #32
10285283c:	movk	x5, #0x7974, lsl #48
102852840:	cmp	x0, x5
102852844:	cset	x0, eq
102852848:	mov	x5, #0x4c2e
10285284c:	movk	x5, #0x616f, lsl #16
102852850:	movk	x5, #0x4964, lsl #32
102852854:	movk	x5, #0x6564, lsl #48
102852858:	cmp	x1, x5
10285285c:	cset	x1, eq
102852860:	and	x0, x1, x0
102852864:	mov	x1, #0x6449
102852868:	movk	x1, #0x6e65, lsl #16
10285286c:	movk	x1, #0x6974, lsl #32
102852870:	movk	x1, #0x7974, lsl #48
102852874:	cmp	x2, x1
102852878:	cset	x1, eq
10285287c:	and	x0, x0, x1
102852880:	cmp	x4, #0x14
102852884:	tbz	w0, #0x0, 0x1028528e0
102852888:	bl	0x1000876c0
10285288c:	str	x0, [sp, #0x48]
102852890:	orr	x0, xzr, #0x8
102852894:	adrp	x1, 23554 ; 0x108454000
102852898:	add	x1, x1, #0x3a8
10285289c:	orr	x2, xzr, #0x1
1028528a0:	bl	0x100021ac0
1028528a4:	adrp	x27, 39520 ; 0x10c2b2000
1028528a8:	ldr	w1, [x27, #0x360]
1028528ac:	cbnz	w1, 0x1028528b8
1028528b0:	ldr	x3, [sp, #0x48]
1028528b4:	b	0x1028528c4
1028528b8:	bl	0x100091dd0
1028528bc:	ldr	x3, [sp, #0x48]
1028528c0:	str	x3, [x25]
1028528c4:	str	x3, [x0]
1028528c8:	orr	x1, xzr, #0x1
1028528cc:	mov	x2, x1
1028528d0:	ldur	x29, [sp, #-0x8]
1028528d4:	ldr	x30, [sp], #0x70
1028528d8:	ret
1028528dc:	cmp	x4, #0x14
1028528e0:	stp	x3, x4, [sp, #0x90]
1028528e4:	b.ne	0x1028529dc
1028528e8:	ldp	x0, x1, [x3]
1028528ec:	ldrsw	x2, [x3, #0x10]
1028528f0:	mov	x5, #0x522e
1028528f4:	movk	x5, #0x7465, lsl #16
1028528f8:	movk	x5, #0x6972, lsl #32
1028528fc:	movk	x5, #0x7665, lsl #48
102852900:	cmp	x1, x5
102852904:	cset	x1, eq
102852908:	mov	x5, #0x4365
10285290c:	movk	x5, #0x5253, lsl #16
102852910:	cmp	w2, w5
102852914:	cset	x2, eq
102852918:	mov	x5, #0x6469
10285291c:	movk	x5, #0x6e65, lsl #16
102852920:	movk	x5, #0x6974, lsl #32
102852924:	movk	x5, #0x7974, lsl #48
102852928:	cmp	x0, x5
10285292c:	cset	x0, eq
102852930:	and	x0, x1, x0
102852934:	and	x0, x2, x0
102852938:	tbz	w0, #0x0, 0x1028529dc
10285293c:	bl	0x1000876c0
102852940:	str	x0, [sp, #0x40]
102852944:	mov	x1, x0
102852948:	adrp	x2, 2681 ; 0x1032cb000
10285294c:	add	x2, x2, #0x8ac
102852950:	orr	x3, xzr, #0x3
102852954:	adrp	x0, 22800 ; 0x108162000
102852958:	add	x0, x0, #0xe40
10285295c:	bl	0x10000ad40
102852960:	adrp	x1, 23466 ; 0x1083fc000
102852964:	add	x1, x1, #0xdc8
102852968:	str	x1, [x0]
10285296c:	adrp	x27, 39520 ; 0x10c2b2000
102852970:	ldr	w1, [x27, #0x360]
102852974:	cbz	w1, 0x102852984
102852978:	ldr	x3, [x0, #0x8]
10285297c:	bl	0x100091dd0
102852980:	str	x3, [x25]
102852984:	adrp	x3, 20064 ; 0x1076b2000
102852988:	add	x3, x3, #0x490
10285298c:	str	x3, [x0, #0x8]
102852990:	orr	x0, xzr, #0x8
102852994:	adrp	x1, 23554 ; 0x108454000
102852998:	add	x1, x1, #0x3a8
10285299c:	orr	x2, xzr, #0x1
1028529a0:	bl	0x100021ac0
1028529a4:	adrp	x27, 39520 ; 0x10c2b2000
1028529a8:	ldr	w3, [x27, #0x360]
1028529ac:	cbnz	w3, 0x1028529b8
1028529b0:	ldr	x3, [sp, #0x40]
1028529b4:	b	0x1028529c4
1028529b8:	bl	0x100091dd0
1028529bc:	ldr	x3, [sp, #0x40]
1028529c0:	str	x3, [x25]
1028529c4:	str	x3, [x0]
1028529c8:	orr	x1, xzr, #0x1
1028529cc:	mov	x2, x1
1028529d0:	ldur	x29, [sp, #-0x8]
1028529d4:	ldr	x30, [sp], #0x70
1028529d8:	ret
1028529dc:	bl	0x1000876c0
1028529e0:	str	x0, [sp, #0x38]
1028529e4:	stp	xzr, xzr, [sp, #0x58]
1028529e8:	ldp	x0, x1, [sp, #0x90]
1028529ec:	bl	0x100086fc0
1028529f0:	adrp	x1, 23466 ; 0x1083fc000
1028529f4:	add	x1, x1, #0xdc8
1028529f8:	stp	x1, x0, [sp, #0x58]
1028529fc:	adrp	x0, 3072 ; 0x103452000
102852a00:	add	x0, x0, #0xadf
102852a04:	orr	x1, xzr, #0x18
102852a08:	add	x2, sp, #0x58
102852a0c:	orr	x3, xzr, #0x1
102852a10:	mov	x4, x3
102852a14:	bl	0x100112000
102852a18:	bl	0x100086fc0
102852a1c:	str	x0, [sp, #0x50]
102852a20:	adrp	x0, 22800 ; 0x108162000
102852a24:	add	x0, x0, #0xe40
102852a28:	ldr	x1, [sp, #0x38]
102852a2c:	adrp	x2, 2698 ; 0x1032dc000
102852a30:	add	x2, x2, #0x3d6
102852a34:	mov	x3, #0x5
102852a38:	bl	0x10000ad40
102852a3c:	adrp	x1, 23466 ; 0x1083fc000
102852a40:	add	x1, x1, #0xdc8
102852a44:	str	x1, [x0]
102852a48:	adrp	x27, 39520 ; 0x10c2b2000
102852a4c:	ldr	w1, [x27, #0x360]
102852a50:	cbnz	w1, 0x102852a5c
102852a54:	ldr	x4, [sp, #0x50]
102852a58:	b	0x102852a6c
102852a5c:	ldr	x3, [x0, #0x8]
102852a60:	bl	0x100091de0
102852a64:	ldr	x4, [sp, #0x50]
102852a68:	stp	x4, x3, [x25]
102852a6c:	str	x4, [x0, #0x8]
102852a70:	orr	x0, xzr, #0x8
102852a74:	adrp	x1, 23554 ; 0x108454000
102852a78:	add	x1, x1, #0x3a8
102852a7c:	orr	x2, xzr, #0x1
102852a80:	bl	0x100021ac0
102852a84:	adrp	x27, 39520 ; 0x10c2b2000
102852a88:	ldr	w3, [x27, #0x360]
102852a8c:	cbnz	w3, 0x102852a98
102852a90:	ldr	x3, [sp, #0x38]
102852a94:	b	0x102852aa4
102852a98:	bl	0x100091dd0
102852a9c:	ldr	x3, [sp, #0x38]
102852aa0:	str	x3, [x25]
102852aa4:	str	x3, [x0]
102852aa8:	orr	x1, xzr, #0x1
102852aac:	mov	x2, x1
102852ab0:	ldur	x29, [sp, #-0x8]
102852ab4:	ldr	x30, [sp], #0x70
102852ab8:	ret
102852abc:	stp	x0, x1, [sp, #0x8]
102852ac0:	stp	x2, x3, [sp, #0x18]
102852ac4:	stp	x4, x5, [sp, #0x28]
102852ac8:	mov	x3, x30
102852acc:	bl	0x10008fe50
102852ad0:	ldp	x0, x1, [sp, #0x8]
102852ad4:	ldp	x2, x3, [sp, #0x18]
102852ad8:	ldp	x4, x5, [sp, #0x28]
102852adc:	b	0x102852710

# ====== 0x102852ae0  google3/third_party/jetski/enterprise/enterprise.(*opRouter).fileOp ======
102852ae0:	ldr	x16, [x28, #0x10]
102852ae4:	sub	x17, sp, #0x160
102852ae8:	cmp	x17, x16
102852aec:	b.ls	0x102853b74
102852af0:	sub	x20, sp, #0x1e0
102852af4:	stp	x29, x30, [x20, #-0x8]
102852af8:	mov	sp, x20
102852afc:	sub	x29, sp, #0x8
102852b00:	str	x0, [sp, #0x1e8]
102852b04:	str	x5, [sp, #0x210]
102852b08:	str	x4, [sp, #0x208]
102852b0c:	stp	x2, x3, [sp, #0x1f8]
102852b10:	str	x1, [sp, #0x1f0]
102852b14:	adrp	x0, 22800 ; 0x108162000
102852b18:	add	x0, x0, #0xe40
102852b1c:	mov	x1, x5
102852b20:	adrp	x2, 2687 ; 0x1032d1000
102852b24:	add	x2, x2, #0xfd3
102852b28:	orr	x3, xzr, #0x4
102852b2c:	bl	0x10000a840
102852b30:	ldp	x4, x5, [x0]
102852b34:	adrp	x6, 23466 ; 0x1083fc000
102852b38:	add	x6, x6, #0xdc8
102852b3c:	cmp	x4, x6
102852b40:	b.ne	0x102852b4c
102852b44:	ldp	x1, x2, [x5]
102852b48:	b	0x102852b54
102852b4c:	mov	x2, xzr
102852b50:	mov	x1, xzr
102852b54:	ldr	x0, [sp, #0x1e8]
102852b58:	bl	0x102854e70
102852b5c:	ldr	x3, [sp, #0x208]
102852b60:	cmp	x3, #0x7
102852b64:	b.ne	0x102852c78
102852b68:	ldr	x4, [sp, #0x200]
102852b6c:	ldr	w5, [x4]
102852b70:	mov	x6, #0x7366
102852b74:	movk	x6, #0x532e, lsl #16
102852b78:	cmp	w5, w6
102852b7c:	b.ne	0x102852c78
102852b80:	ldrh	w5, [x4, #0x4]
102852b84:	mov	x6, #0x6174
102852b88:	cmp	w5, w6
102852b8c:	b.ne	0x102852c78
102852b90:	ldrb	w5, [x4, #0x6]
102852b94:	cmp	w5, #0x74
102852b98:	b.ne	0x102852c78
102852b9c:	bl	0x100109680
102852ba0:	cbnz	x2, 0x102852c60
102852ba4:	str	x1, [sp, #0x120]
102852ba8:	str	x0, [sp, #0x70]
102852bac:	bl	0x1000876c0
102852bb0:	str	x0, [sp, #0x108]
102852bb4:	ldr	x0, [sp, #0x70]
102852bb8:	ldr	x1, [sp, #0x120]
102852bbc:	bl	0x102854f10
102852bc0:	str	x0, [sp, #0x160]
102852bc4:	adrp	x0, 22800 ; 0x108162000
102852bc8:	add	x0, x0, #0xe40
102852bcc:	ldr	x1, [sp, #0x108]
102852bd0:	adrp	x2, 2688 ; 0x1032d2000
102852bd4:	add	x2, x2, #0x1f7
102852bd8:	orr	x3, xzr, #0x4
102852bdc:	bl	0x10000ad40
102852be0:	adrp	x1, 22800 ; 0x108162000
102852be4:	add	x1, x1, #0xe40
102852be8:	str	x1, [x0]
102852bec:	adrp	x27, 39520 ; 0x10c2b2000
102852bf0:	ldr	w1, [x27, #0x360]
102852bf4:	cbnz	w1, 0x102852c00
102852bf8:	ldr	x4, [sp, #0x160]
102852bfc:	b	0x102852c10
102852c00:	ldr	x3, [x0, #0x8]
102852c04:	bl	0x100091de0
102852c08:	ldr	x4, [sp, #0x160]
102852c0c:	stp	x4, x3, [x25]
102852c10:	str	x4, [x0, #0x8]
102852c14:	orr	x0, xzr, #0x8
102852c18:	adrp	x1, 23554 ; 0x108454000
102852c1c:	add	x1, x1, #0x3a8
102852c20:	orr	x2, xzr, #0x1
102852c24:	bl	0x100021ac0
102852c28:	adrp	x27, 39520 ; 0x10c2b2000
102852c2c:	ldr	w3, [x27, #0x360]
102852c30:	cbnz	w3, 0x102852c3c
102852c34:	ldr	x3, [sp, #0x108]
102852c38:	b	0x102852c48
102852c3c:	bl	0x100091dd0
102852c40:	ldr	x3, [sp, #0x108]
102852c44:	str	x3, [x25]
102852c48:	str	x3, [x0]
102852c4c:	orr	x1, xzr, #0x1
102852c50:	mov	x2, x1
102852c54:	ldp	x29, x30, [sp, #-0x8]
102852c58:	add	sp, sp, #0x1e0
102852c5c:	ret
102852c60:	mov	x0, x2
102852c64:	mov	x1, x3
102852c68:	bl	0x1028551a0
102852c6c:	ldp	x29, x30, [sp, #-0x8]
102852c70:	add	sp, sp, #0x1e0
102852c74:	ret
102852c78:	ldr	x5, [sp, #0x1e8]
102852c7c:	ldr	x6, [x5, #0x10]
102852c80:	cbz	x6, 0x1028537d0
102852c84:	str	x1, [sp, #0x68]
102852c88:	str	x0, [sp, #0x118]
102852c8c:	adrp	x0, 22800 ; 0x108162000
102852c90:	add	x0, x0, #0xe40
102852c94:	ldr	x1, [sp, #0x210]
102852c98:	adrp	x2, 2774 ; 0x103328000
102852c9c:	add	x2, x2, #0x8b
102852ca0:	mov	x3, #0x9
102852ca4:	bl	0x10000a840
102852ca8:	ldp	x4, x5, [x0]
102852cac:	adrp	x6, 23467 ; 0x1083fd000
102852cb0:	add	x6, x6, #0x1c8
102852cb4:	cmp	x4, x6
102852cb8:	b.ne	0x102852cc4
102852cbc:	ldrb	w4, [x5]
102852cc0:	b	0x102852cc8
102852cc4:	mov	x4, xzr
102852cc8:	ldr	x3, [sp, #0x208]
102852ccc:	cmp	x3, #0x9
102852cd0:	b.gt	0x102853100
102852cd4:	cmp	x3, #0x8
102852cd8:	b.ne	0x102852d04
102852cdc:	ldr	x2, [sp, #0x200]
102852ce0:	ldr	x8, [x2]
102852ce4:	mov	x9, #0x7366
102852ce8:	movk	x9, #0x4d2e, lsl #16
102852cec:	movk	x9, #0x646b, lsl #32
102852cf0:	movk	x9, #0x7269, lsl #48
102852cf4:	cmp	x8, x9
102852cf8:	b.ne	0x1028536ec
102852cfc:	cmp	x3, #0x9
102852d00:	b	0x102852d68
102852d04:	cmp	x3, #0x9
102852d08:	b.ne	0x1028536ec
102852d0c:	ldr	x2, [sp, #0x200]
102852d10:	ldr	x8, [x2]
102852d14:	mov	x9, #0x7366
102852d18:	movk	x9, #0x522e, lsl #16
102852d1c:	movk	x9, #0x6d65, lsl #32
102852d20:	movk	x9, #0x766f, lsl #48
102852d24:	cmp	x8, x9
102852d28:	b.ne	0x102852d40
102852d2c:	ldrb	w9, [x2, #0x8]
102852d30:	cmp	w9, #0x65
102852d34:	b.ne	0x102852d40
102852d38:	cmp	x3, #0x9
102852d3c:	b	0x102852d68
102852d40:	mov	x9, #0x7366
102852d44:	movk	x9, #0x522e, lsl #16
102852d48:	movk	x9, #0x6e65, lsl #32
102852d4c:	movk	x9, #0x6d61, lsl #48
102852d50:	cmp	x8, x9
102852d54:	b.ne	0x1028536ec
102852d58:	ldrb	w8, [x2, #0x8]
102852d5c:	cmp	w8, #0x65
102852d60:	b.ne	0x1028536ec
102852d64:	cmp	x3, #0x9
102852d68:	strb	w4, [sp, #0x57]
102852d6c:	ldr	x0, [sp, #0x118]
102852d70:	ldr	x1, [sp, #0x68]
102852d74:	stp	x0, x1, [sp, #0x1b8]
102852d78:	b.ne	0x102852e90
102852d7c:	ldr	x8, [x2]
102852d80:	mov	x9, #0x7366
102852d84:	movk	x9, #0x522e, lsl #16
102852d88:	movk	x9, #0x6e65, lsl #32
102852d8c:	movk	x9, #0x6d61, lsl #48
102852d90:	cmp	x8, x9
102852d94:	b.ne	0x102852e80
102852d98:	ldrb	w8, [x2, #0x8]
102852d9c:	cmp	w8, #0x65
102852da0:	b.eq	0x102852db4
102852da4:	cmp	x3, #0x9
102852da8:	orr	x5, xzr, #0x1
102852dac:	add	x6, sp, #0x1b8
102852db0:	b	0x102852e98
102852db4:	adrp	x0, 22800 ; 0x108162000
102852db8:	add	x0, x0, #0xe40
102852dbc:	ldr	x1, [sp, #0x210]
102852dc0:	adrp	x2, 2751 ; 0x103311000
102852dc4:	add	x2, x2, #0xb2
102852dc8:	orr	x3, xzr, #0x8
102852dcc:	bl	0x10000a840
102852dd0:	ldp	x4, x5, [x0]
102852dd4:	adrp	x6, 23466 ; 0x1083fc000
102852dd8:	add	x6, x6, #0xdc8
102852ddc:	cmp	x4, x6
102852de0:	b.ne	0x102852dec
102852de4:	ldp	x1, x2, [x5]
102852de8:	b	0x102852df4
102852dec:	mov	x2, xzr
102852df0:	mov	x1, xzr
102852df4:	ldr	x0, [sp, #0x1e8]
102852df8:	bl	0x102854e70
102852dfc:	str	x0, [sp, #0x158]
102852e00:	str	x1, [sp, #0xc0]
102852e04:	adrp	x0, 22800 ; 0x108162000
102852e08:	add	x0, x0, #0xe40
102852e0c:	ldr	x1, [sp, #0x210]
102852e10:	adrp	x2, 2751 ; 0x103311000
102852e14:	add	x2, x2, #0xba
102852e18:	orr	x3, xzr, #0x8
102852e1c:	bl	0x10000a840
102852e20:	ldp	x3, x4, [x0]
102852e24:	adrp	x5, 23466 ; 0x1083fc000
102852e28:	add	x5, x5, #0xdc8
102852e2c:	cmp	x3, x5
102852e30:	b.ne	0x102852e3c
102852e34:	ldp	x1, x2, [x4]
102852e38:	b	0x102852e44
102852e3c:	mov	x2, xzr
102852e40:	mov	x1, xzr
102852e44:	ldr	x0, [sp, #0x1e8]
102852e48:	bl	0x102854e70
102852e4c:	ldr	x3, [sp, #0x158]
102852e50:	ldr	x4, [sp, #0xc0]
102852e54:	stp	x3, x4, [sp, #0x198]
102852e58:	stp	x0, x1, [sp, #0x1a8]
102852e5c:	ldr	x3, [sp, #0x208]
102852e60:	cmp	x3, #0x9
102852e64:	ldr	x0, [sp, #0x118]
102852e68:	ldr	x1, [sp, #0x68]
102852e6c:	ldr	x2, [sp, #0x200]
102852e70:	ldrb	w4, [sp, #0x57]
102852e74:	orr	x5, xzr, #0x2
102852e78:	add	x6, sp, #0x198
102852e7c:	b	0x102852e98
102852e80:	cmp	x3, #0x9
102852e84:	orr	x5, xzr, #0x1
102852e88:	add	x6, sp, #0x1b8
102852e8c:	b	0x102852e98
102852e90:	orr	x5, xzr, #0x1
102852e94:	add	x6, sp, #0x1b8
102852e98:	b.ne	0x102852fbc
102852e9c:	ldr	x8, [x2]
102852ea0:	mov	x9, #0x7366
102852ea4:	movk	x9, #0x522e, lsl #16
102852ea8:	movk	x9, #0x6d65, lsl #32
102852eac:	movk	x9, #0x766f, lsl #48
102852eb0:	cmp	x8, x9
102852eb4:	b.ne	0x102852fbc
102852eb8:	ldrb	w8, [x2, #0x8]
102852ebc:	cmp	w8, #0x65
102852ec0:	b.ne	0x102852fbc
102852ec4:	str	x5, [sp, #0x60]
102852ec8:	str	x6, [sp, #0x110]
102852ecc:	bl	0x1000ff3f0
102852ed0:	str	x3, [sp, #0x78]
102852ed4:	str	x4, [sp, #0x128]
102852ed8:	str	x1, [sp, #0x98]
102852edc:	adrp	x27, 39445 ; 0x10c267000
102852ee0:	add	x27, x27, #0x660
102852ee4:	ldp	x2, x5, [x27]
102852ee8:	mov	x0, x3
102852eec:	mov	x1, x4
102852ef0:	mov	x3, x5
102852ef4:	bl	0x100099120
102852ef8:	tbnz	w0, #0x0, 0x102852fa4
102852efc:	ldrb	w0, [sp, #0x57]
102852f00:	tbnz	w0, #0x0, 0x102852f0c
102852f04:	ldr	x1, [sp, #0x98]
102852f08:	cbnz	x1, 0x102852f24
102852f0c:	ldr	x2, [sp, #0x200]
102852f10:	ldr	x3, [sp, #0x208]
102852f14:	mov	x4, x0
102852f18:	ldr	x5, [sp, #0x60]
102852f1c:	ldr	x6, [sp, #0x110]
102852f20:	b	0x102852fbc
102852f24:	stp	xzr, xzr, [sp, #0x188]
102852f28:	ldr	x0, [sp, #0x118]
102852f2c:	ldr	x1, [sp, #0x68]
102852f30:	bl	0x100086fc0
102852f34:	adrp	x2, 23466 ; 0x1083fc000
102852f38:	add	x2, x2, #0xdc8
102852f3c:	stp	x2, x0, [sp, #0x188]
102852f40:	adrp	x0, 3140 ; 0x103496000
102852f44:	add	x0, x0, #0x520
102852f48:	orr	x1, xzr, #0x1e
102852f4c:	add	x2, sp, #0x188
102852f50:	orr	x3, xzr, #0x1
102852f54:	mov	x4, x3
102852f58:	bl	0x10010f4d0
102852f5c:	cbnz	x0, 0x102852f94
102852f60:	nop
102852f64:	orr	x0, xzr, #0x10
102852f68:	adrp	x1, 24022 ; 0x108628000
102852f6c:	add	x1, x1, #0xa78
102852f70:	orr	x2, xzr, #0x1
102852f74:	bl	0x100021d10
102852f78:	adrp	x3, 3140 ; 0x103496000
102852f7c:	add	x3, x3, #0x520
102852f80:	orr	x4, xzr, #0x1e
102852f84:	stp	x3, x4, [x0]
102852f88:	mov	x1, x0
102852f8c:	adrp	x0, 26340 ; 0x108f36000
102852f90:	add	x0, x0, #0xfe8
102852f94:	bl	0x1028551a0
102852f98:	ldp	x29, x30, [sp, #-0x8]
102852f9c:	add	sp, sp, #0x1e0
102852fa0:	ret
102852fa4:	ldr	x0, [sp, #0x78]
102852fa8:	ldr	x1, [sp, #0x128]
102852fac:	bl	0x1028551a0
102852fb0:	ldp	x29, x30, [sp, #-0x8]
102852fb4:	add	sp, sp, #0x1e0
102852fb8:	ret
102852fbc:	adrp	x0, 2711 ; 0x1032e9000
102852fc0:	add	x0, x0, #0x228
102852fc4:	orr	x1, xzr, #0x6
102852fc8:	mov	x7, x5
102852fcc:	mov	x5, x6
102852fd0:	mov	x6, x7
102852fd4:	bl	0x1028545e0
102852fd8:	ldr	x2, [sp, #0x1f8]
102852fdc:	mov	x3, x0
102852fe0:	mov	x4, x1
102852fe4:	ldp	x0, x1, [sp, #0x1e8]
102852fe8:	bl	0x102854ca0
102852fec:	cbnz	x3, 0x102853098
102852ff0:	cbz	x2, 0x102853098
102852ff4:	str	x2, [sp, #0xb8]
102852ff8:	bl	0x100132910
102852ffc:	str	x0, [sp, #0x158]
102853000:	str	x1, [sp, #0xc0]
102853004:	add	x2, sp, #0x168
102853008:	stp	xzr, xzr, [x2]
10285300c:	stp	xzr, xzr, [x2, #0x10]
102853010:	ldr	x0, [sp, #0xb8]
102853014:	bl	0x100086f50
102853018:	adrp	x2, 23466 ; 0x1083fd000
10285301c:	add	x2, x2, #0x8
102853020:	stp	x2, x0, [sp, #0x168]
102853024:	ldr	x0, [sp, #0x158]
102853028:	ldr	x1, [sp, #0xc0]
10285302c:	bl	0x100086fc0
102853030:	adrp	x2, 23465 ; 0x1083fc000
102853034:	add	x2, x2, #0xdc8
102853038:	stp	x2, x0, [sp, #0x178]
10285303c:	adrp	x0, 2822 ; 0x103359000
102853040:	add	x0, x0, #0xa6b
102853044:	mov	x1, #0xb
102853048:	add	x2, sp, #0x168
10285304c:	orr	x3, xzr, #0x2
102853050:	mov	x4, x3
102853054:	bl	0x10010f4d0
102853058:	cbnz	x0, 0x102853090
10285305c:	nop
102853060:	orr	x0, xzr, #0x10
102853064:	adrp	x1, 24021 ; 0x108628000
102853068:	add	x1, x1, #0xa78
10285306c:	orr	x2, xzr, #0x1
102853070:	bl	0x100021d10
102853074:	adrp	x3, 2822 ; 0x103359000
102853078:	add	x3, x3, #0xa6b
10285307c:	mov	x4, #0xb
102853080:	stp	x3, x4, [x0]
102853084:	mov	x1, x0
102853088:	adrp	x0, 26339 ; 0x108f36000
10285308c:	add	x0, x0, #0xfe8
102853090:	mov	x3, x0
102853094:	mov	x4, x1
102853098:	cbz	x3, 0x1028530ac
10285309c:	mov	x0, x3
1028530a0:	mov	x1, x4
1028530a4:	bl	0x1028551a0
1028530a8:	b	0x1028530f4
1028530ac:	bl	0x1000876c0
1028530b0:	str	x0, [sp, #0xe0]
1028530b4:	orr	x0, xzr, #0x8
1028530b8:	adrp	x1, 23553 ; 0x108454000
1028530bc:	add	x1, x1, #0x3a8
1028530c0:	orr	x2, xzr, #0x1
1028530c4:	bl	0x100021ac0
1028530c8:	adrp	x27, 39519 ; 0x10c2b2000
1028530cc:	ldr	w1, [x27, #0x360]
1028530d0:	cbnz	w1, 0x1028530dc
1028530d4:	ldr	x3, [sp, #0xe0]
1028530d8:	b	0x1028530e8
1028530dc:	bl	0x100091dd0
1028530e0:	ldr	x3, [sp, #0xe0]
1028530e4:	str	x3, [x25]
1028530e8:	str	x3, [x0]
1028530ec:	orr	x1, xzr, #0x1
1028530f0:	orr	x2, xzr, #0x1
1028530f4:	ldp	x29, x30, [sp, #-0x8]
1028530f8:	add	sp, sp, #0x1e0
1028530fc:	ret
102853100:	cmp	x3, #0xa
102853104:	b.ne	0x102853260
102853108:	ldr	x2, [sp, #0x200]
10285310c:	ldr	x4, [x2]
102853110:	mov	x5, #0x7366
102853114:	movk	x5, #0x522e, lsl #16
102853118:	movk	x5, #0x6165, lsl #32
10285311c:	movk	x5, #0x4464, lsl #48
102853120:	cmp	x4, x5
102853124:	b.ne	0x1028536ec
102853128:	ldrh	w4, [x2, #0x8]
10285312c:	mov	x5, #0x7269
102853130:	cmp	w4, w5
102853134:	b.ne	0x1028536ec
102853138:	ldr	x0, [sp, #0x118]
10285313c:	ldr	x1, [sp, #0x68]
102853140:	bl	0x100109680
102853144:	cbnz	x2, 0x102853248
102853148:	bl	0x1000876c0
10285314c:	str	x0, [sp, #0x160]
102853150:	ldr	x0, [sp, #0x118]
102853154:	ldr	x1, [sp, #0x68]
102853158:	bl	0x100086fc0
10285315c:	str	x0, [sp, #0x150]
102853160:	adrp	x0, 22799 ; 0x108162000
102853164:	add	x0, x0, #0xe40
102853168:	ldr	x1, [sp, #0x160]
10285316c:	adrp	x2, 2871 ; 0x10338a000
102853170:	add	x2, x2, #0x47d
102853174:	mov	x3, #0xd
102853178:	bl	0x10000ad40
10285317c:	adrp	x1, 23465 ; 0x1083fc000
102853180:	add	x1, x1, #0xdc8
102853184:	str	x1, [x0]
102853188:	adrp	x27, 39519 ; 0x10c2b2000
10285318c:	ldr	w1, [x27, #0x360]
102853190:	cbnz	w1, 0x10285319c
102853194:	ldr	x7, [sp, #0x150]
102853198:	b	0x1028531ac
10285319c:	ldr	x6, [x0, #0x8]
1028531a0:	bl	0x100091de0
1028531a4:	ldr	x7, [sp, #0x150]
1028531a8:	stp	x7, x6, [x25]
1028531ac:	str	x7, [x0, #0x8]
1028531b0:	ldp	x0, x1, [sp, #0x1e8]
1028531b4:	ldr	x2, [sp, #0x1f8]
1028531b8:	adrp	x3, 2750 ; 0x103311000
1028531bc:	add	x3, x3, #0xaa
1028531c0:	orr	x4, xzr, #0x8
1028531c4:	ldr	x5, [sp, #0x160]
1028531c8:	bl	0x1028548d0
1028531cc:	cbnz	x1, 0x102853230
1028531d0:	cbz	x0, 0x1028531f8
1028531d4:	ldp	x0, x1, [x0, #0x58]
1028531d8:	adrp	x2, 26359 ; 0x108f4a000
1028531dc:	add	x2, x2, #0xc08
1028531e0:	cmp	x0, x2
1028531e4:	b.eq	0x1028531ec
1028531e8:	mov	x1, xzr
1028531ec:	b.ne	0x1028531f8
1028531f0:	ldr	x0, [x1]
1028531f4:	b	0x1028531fc
1028531f8:	mov	x0, xzr
1028531fc:	cbz	x0, 0x102853208
102853200:	ldp	x0, x1, [x0, #0x18]
102853204:	b	0x102853210
102853208:	mov	x1, xzr
10285320c:	mov	x0, xzr
102853210:	str	x1, [sp, #0x58]
102853214:	str	x0, [sp, #0xc8]
102853218:	mov	x2, xzr
10285321c:	mov	x3, xzr
102853220:	adrp	x4, 39515 ; 0x10c2ae000
102853224:	add	x4, x4, #0x780
102853228:	mov	x5, xzr
10285322c:	b	0x1028538d8
102853230:	mov	x0, x1
102853234:	mov	x1, x2
102853238:	bl	0x1028551a0
10285323c:	ldp	x29, x30, [sp, #-0x8]
102853240:	add	sp, sp, #0x1e0
102853244:	ret
102853248:	mov	x0, x2
10285324c:	mov	x1, x3
102853250:	bl	0x1028551a0
102853254:	ldp	x29, x30, [sp, #-0x8]
102853258:	add	sp, sp, #0x1e0
10285325c:	ret
102853260:	cmp	x3, #0xb
102853264:	b.ne	0x10285345c
102853268:	ldr	x2, [sp, #0x200]
10285326c:	ldr	x4, [x2]
102853270:	mov	x5, #0x7366
102853274:	movk	x5, #0x522e, lsl #16
102853278:	movk	x5, #0x6165, lsl #32
10285327c:	movk	x5, #0x4664, lsl #48
102853280:	cmp	x4, x5
102853284:	b.ne	0x1028536ec
102853288:	ldrh	w4, [x2, #0x8]
10285328c:	mov	x5, #0x6c69
102853290:	cmp	w4, w5
102853294:	b.ne	0x1028536ec
102853298:	ldrb	w4, [x2, #0xa]
10285329c:	cmp	w4, #0x65
1028532a0:	b.ne	0x1028536ec
1028532a4:	ldr	x0, [sp, #0x118]
1028532a8:	ldr	x1, [sp, #0x68]
1028532ac:	bl	0x100109680
1028532b0:	cbnz	x2, 0x102853444
1028532b4:	bl	0x1000876c0
1028532b8:	str	x0, [sp, #0x160]
1028532bc:	ldr	x0, [sp, #0x118]
1028532c0:	ldr	x1, [sp, #0x68]
1028532c4:	bl	0x100086fc0
1028532c8:	str	x0, [sp, #0x150]
1028532cc:	adrp	x0, 22799 ; 0x108162000
1028532d0:	add	x0, x0, #0xe40
1028532d4:	ldr	x1, [sp, #0x160]
1028532d8:	adrp	x2, 2847 ; 0x103372000
1028532dc:	add	x2, x2, #0xaef
1028532e0:	orr	x3, xzr, #0xc
1028532e4:	bl	0x10000ad40
1028532e8:	adrp	x1, 23465 ; 0x1083fc000
1028532ec:	add	x1, x1, #0xdc8
1028532f0:	str	x1, [x0]
1028532f4:	adrp	x27, 39519 ; 0x10c2b2000
1028532f8:	ldr	w1, [x27, #0x360]
1028532fc:	cbnz	w1, 0x102853308
102853300:	ldr	x7, [sp, #0x150]
102853304:	b	0x102853318
102853308:	ldr	x6, [x0, #0x8]
10285330c:	bl	0x100091de0
102853310:	ldr	x7, [sp, #0x150]
102853314:	stp	x7, x6, [x25]
102853318:	str	x7, [x0, #0x8]
10285331c:	ldp	x0, x1, [sp, #0x1e8]
102853320:	ldr	x2, [sp, #0x1f8]
102853324:	adrp	x3, 2772 ; 0x103327000
102853328:	add	x3, x3, #0x929
10285332c:	mov	x4, #0x9
102853330:	ldr	x5, [sp, #0x160]
102853334:	bl	0x1028548d0
102853338:	cbnz	x1, 0x10285342c
10285333c:	ldr	x0, [sp, #0x118]
102853340:	ldr	x1, [sp, #0x68]
102853344:	bl	0x100103410
102853348:	cbnz	x3, 0x102853414
10285334c:	stp	x1, x2, [sp, #0xa8]
102853350:	str	x0, [sp, #0x148]
102853354:	bl	0x1000876c0
102853358:	str	x0, [sp, #0x100]
10285335c:	adrp	x27, 39437 ; 0x10c260000
102853360:	ldr	x0, [x27, #0x408]
102853364:	ldr	x1, [sp, #0x148]
102853368:	ldp	x2, x3, [sp, #0xa8]
10285336c:	bl	0x1002198b0
102853370:	bl	0x100086fc0
102853374:	str	x0, [sp, #0x150]
102853378:	adrp	x0, 22799 ; 0x108162000
10285337c:	add	x0, x0, #0xe40
102853380:	ldr	x1, [sp, #0x100]
102853384:	adrp	x2, 2728 ; 0x1032fb000
102853388:	add	x2, x2, #0x65
10285338c:	orr	x3, xzr, #0x7
102853390:	bl	0x10000ad40
102853394:	adrp	x1, 23465 ; 0x1083fc000
102853398:	add	x1, x1, #0xdc8
10285339c:	str	x1, [x0]
1028533a0:	adrp	x27, 39519 ; 0x10c2b2000
1028533a4:	ldr	w1, [x27, #0x360]
1028533a8:	cbnz	w1, 0x1028533b4
1028533ac:	ldr	x4, [sp, #0x150]
1028533b0:	b	0x1028533c4
1028533b4:	ldr	x3, [x0, #0x8]
1028533b8:	bl	0x100091de0
1028533bc:	ldr	x4, [sp, #0x150]
1028533c0:	stp	x4, x3, [x25]
1028533c4:	str	x4, [x0, #0x8]
1028533c8:	orr	x0, xzr, #0x8
1028533cc:	adrp	x1, 23553 ; 0x108454000
1028533d0:	add	x1, x1, #0x3a8
1028533d4:	orr	x2, xzr, #0x1
1028533d8:	bl	0x100021ac0
1028533dc:	adrp	x27, 39519 ; 0x10c2b2000
1028533e0:	ldr	w3, [x27, #0x360]
1028533e4:	cbnz	w3, 0x1028533f0
1028533e8:	ldr	x3, [sp, #0x100]
1028533ec:	b	0x1028533fc
1028533f0:	bl	0x100091dd0
1028533f4:	ldr	x3, [sp, #0x100]
1028533f8:	str	x3, [x25]
1028533fc:	str	x3, [x0]
102853400:	orr	x1, xzr, #0x1
102853404:	mov	x2, x1
102853408:	ldp	x29, x30, [sp, #-0x8]
10285340c:	add	sp, sp, #0x1e0
102853410:	ret
102853414:	mov	x0, x3
102853418:	mov	x1, x4
10285341c:	bl	0x1028551a0
102853420:	ldp	x29, x30, [sp, #-0x8]
102853424:	add	sp, sp, #0x1e0
102853428:	ret
10285342c:	mov	x0, x1
102853430:	mov	x1, x2
102853434:	bl	0x1028551a0
102853438:	ldp	x29, x30, [sp, #-0x8]
10285343c:	add	sp, sp, #0x1e0
102853440:	ret
102853444:	mov	x0, x2
102853448:	mov	x1, x3
10285344c:	bl	0x1028551a0
102853450:	ldp	x29, x30, [sp, #-0x8]
102853454:	add	sp, sp, #0x1e0
102853458:	ret
10285345c:	cmp	x3, #0xc
102853460:	b.ne	0x1028536ec
102853464:	ldr	x4, [sp, #0x200]
102853468:	ldr	x5, [x4]
10285346c:	mov	x6, #0x7366
102853470:	movk	x6, #0x572e, lsl #16
102853474:	movk	x6, #0x6972, lsl #32
102853478:	movk	x6, #0x6574, lsl #48
10285347c:	cmp	x5, x6
102853480:	b.ne	0x1028536ec
102853484:	ldr	w5, [x4, #0x8]
102853488:	mov	x6, #0x6946
10285348c:	movk	x6, #0x656c, lsl #16
102853490:	cmp	w5, w6
102853494:	b.ne	0x1028536ec
102853498:	adrp	x0, 22799 ; 0x108162000
10285349c:	add	x0, x0, #0xe40
1028534a0:	ldr	x1, [sp, #0x210]
1028534a4:	adrp	x2, 2728 ; 0x1032fb000
1028534a8:	add	x2, x2, #0x65
1028534ac:	orr	x3, xzr, #0x7
1028534b0:	bl	0x10000a840
1028534b4:	ldp	x4, x5, [x0]
1028534b8:	adrp	x6, 23465 ; 0x1083fc000
1028534bc:	add	x6, x6, #0xdc8
1028534c0:	cmp	x4, x6
1028534c4:	b.ne	0x1028534d0
1028534c8:	ldp	x1, x2, [x5]
1028534cc:	b	0x1028534d8
1028534d0:	mov	x2, xzr
1028534d4:	mov	x1, xzr
1028534d8:	adrp	x27, 39437 ; 0x10c260000
1028534dc:	ldr	x0, [x27, #0x408]
1028534e0:	bl	0x10021a620
1028534e4:	str	x0, [sp, #0x140]
1028534e8:	str	x1, [sp, #0xa0]
1028534ec:	cbnz	x3, 0x102853540
1028534f0:	str	x4, [sp, #0x130]
1028534f4:	str	x3, [sp, #0x80]
1028534f8:	bl	0x1000c0ba0
1028534fc:	tbz	w0, #0x0, 0x10285350c
102853500:	ldr	x3, [sp, #0x80]
102853504:	ldr	x4, [sp, #0x130]
102853508:	b	0x102853540
10285350c:	nop
102853510:	orr	x0, xzr, #0x10
102853514:	adrp	x1, 24021 ; 0x108628000
102853518:	add	x1, x1, #0xa78
10285351c:	orr	x2, xzr, #0x1
102853520:	bl	0x100021d10
102853524:	adrp	x3, 3148 ; 0x10349f000
102853528:	add	x3, x3, #0x2fd
10285352c:	orr	x4, xzr, #0x1f
102853530:	stp	x3, x4, [x0]
102853534:	adrp	x3, 26339 ; 0x108f36000
102853538:	add	x3, x3, #0xfe8
10285353c:	mov	x4, x0
102853540:	cbnz	x3, 0x102853684
102853544:	bl	0x1000876c0
102853548:	str	x0, [sp, #0x160]
10285354c:	ldr	x0, [sp, #0x118]
102853550:	ldr	x1, [sp, #0x68]
102853554:	bl	0x100086fc0
102853558:	str	x0, [sp, #0x150]
10285355c:	adrp	x0, 22799 ; 0x108162000
102853560:	add	x0, x0, #0xe40
102853564:	ldr	x1, [sp, #0x160]
102853568:	adrp	x2, 2797 ; 0x103340000
10285356c:	add	x2, x2, #0x42a
102853570:	mov	x3, #0xa
102853574:	bl	0x10000ad40
102853578:	adrp	x1, 23465 ; 0x1083fc000
10285357c:	add	x1, x1, #0xdc8
102853580:	str	x1, [x0]
102853584:	adrp	x27, 39519 ; 0x10c2b2000
102853588:	ldr	w1, [x27, #0x360]
10285358c:	cbnz	w1, 0x102853598
102853590:	ldr	x4, [sp, #0x150]
102853594:	b	0x1028535a8
102853598:	ldr	x3, [x0, #0x8]
10285359c:	bl	0x100091de0
1028535a0:	ldr	x4, [sp, #0x150]
1028535a4:	stp	x4, x3, [x25]
1028535a8:	str	x4, [x0, #0x8]
1028535ac:	mov	x0, xzr
1028535b0:	ldr	x1, [sp, #0x140]
1028535b4:	ldr	x2, [sp, #0xa0]
1028535b8:	bl	0x10006c2e0
1028535bc:	bl	0x100086fc0
1028535c0:	str	x0, [sp, #0x150]
1028535c4:	adrp	x0, 22799 ; 0x108162000
1028535c8:	add	x0, x0, #0xe40
1028535cc:	ldr	x1, [sp, #0x160]
1028535d0:	adrp	x2, 2822 ; 0x103359000
1028535d4:	add	x2, x2, #0xa60
1028535d8:	mov	x3, #0xb
1028535dc:	bl	0x10000ad40
1028535e0:	adrp	x3, 23465 ; 0x1083fc000
1028535e4:	add	x3, x3, #0xdc8
1028535e8:	str	x3, [x0]
1028535ec:	adrp	x27, 39519 ; 0x10c2b2000
1028535f0:	ldr	w3, [x27, #0x360]
1028535f4:	cbnz	w3, 0x102853600
1028535f8:	ldr	x5, [sp, #0x150]
1028535fc:	b	0x102853610
102853600:	ldr	x4, [x0, #0x8]
102853604:	bl	0x100091de0
102853608:	ldr	x5, [sp, #0x150]
10285360c:	stp	x5, x4, [x25]
102853610:	str	x5, [x0, #0x8]
102853614:	adrp	x0, 22799 ; 0x108162000
102853618:	add	x0, x0, #0xe40
10285361c:	ldr	x1, [sp, #0x160]
102853620:	adrp	x2, 2773 ; 0x103328000
102853624:	add	x2, x2, #0x94
102853628:	mov	x3, #0x9
10285362c:	bl	0x10000ad40
102853630:	adrp	x4, 23466 ; 0x1083fd000
102853634:	add	x4, x4, #0x1c8
102853638:	str	x4, [x0]
10285363c:	adrp	x27, 39519 ; 0x10c2b2000
102853640:	ldr	w4, [x27, #0x360]
102853644:	cbz	w4, 0x102853654
102853648:	ldr	x6, [x0, #0x8]
10285364c:	bl	0x100091dd0
102853650:	str	x6, [x25]
102853654:	adrp	x6, 5262 ; 0x103ce1000
102853658:	add	x6, x6, #0x748
10285365c:	str	x6, [x0, #0x8]
102853660:	ldp	x0, x1, [sp, #0x1e8]
102853664:	ldr	x2, [sp, #0x1f8]
102853668:	adrp	x3, 2871 ; 0x10338a000
10285366c:	add	x3, x3, #0x94
102853670:	mov	x4, #0xd
102853674:	ldr	x5, [sp, #0x160]
102853678:	bl	0x1028548d0
10285367c:	mov	x3, x1
102853680:	mov	x4, x2
102853684:	cbz	x3, 0x102853698
102853688:	mov	x0, x3
10285368c:	mov	x1, x4
102853690:	bl	0x1028551a0
102853694:	b	0x1028536e0
102853698:	bl	0x1000876c0
10285369c:	str	x0, [sp, #0xe8]
1028536a0:	orr	x0, xzr, #0x8
1028536a4:	adrp	x1, 23553 ; 0x108454000
1028536a8:	add	x1, x1, #0x3a8
1028536ac:	orr	x2, xzr, #0x1
1028536b0:	bl	0x100021ac0
1028536b4:	adrp	x27, 39519 ; 0x10c2b2000
1028536b8:	ldr	w1, [x27, #0x360]
1028536bc:	cbnz	w1, 0x1028536c8
1028536c0:	ldr	x3, [sp, #0xe8]
1028536c4:	b	0x1028536d4
1028536c8:	bl	0x100091dd0
1028536cc:	ldr	x3, [sp, #0xe8]
1028536d0:	str	x3, [x25]
1028536d4:	str	x3, [x0]
1028536d8:	orr	x2, xzr, #0x1
1028536dc:	orr	x1, xzr, #0x1
1028536e0:	ldp	x29, x30, [sp, #-0x8]
1028536e4:	add	sp, sp, #0x1e0
1028536e8:	ret
1028536ec:	bl	0x1000876c0
1028536f0:	str	x0, [sp, #0xd8]
1028536f4:	stp	xzr, xzr, [sp, #0x1c8]
1028536f8:	ldr	x0, [sp, #0x200]
1028536fc:	ldr	x1, [sp, #0x208]
102853700:	bl	0x100086fc0
102853704:	adrp	x1, 23465 ; 0x1083fc000
102853708:	add	x1, x1, #0xdc8
10285370c:	stp	x1, x0, [sp, #0x1c8]
102853710:	adrp	x0, 3071 ; 0x103452000
102853714:	add	x0, x0, #0xadf
102853718:	orr	x1, xzr, #0x18
10285371c:	add	x2, sp, #0x1c8
102853720:	orr	x3, xzr, #0x1
102853724:	mov	x4, x3
102853728:	bl	0x100112000
10285372c:	bl	0x100086fc0
102853730:	str	x0, [sp, #0x150]
102853734:	adrp	x0, 22799 ; 0x108162000
102853738:	add	x0, x0, #0xe40
10285373c:	ldr	x1, [sp, #0xd8]
102853740:	adrp	x2, 2697 ; 0x1032dc000
102853744:	add	x2, x2, #0x3d6
102853748:	mov	x3, #0x5
10285374c:	bl	0x10000ad40
102853750:	adrp	x1, 23465 ; 0x1083fc000
102853754:	add	x1, x1, #0xdc8
102853758:	str	x1, [x0]
10285375c:	adrp	x27, 39519 ; 0x10c2b2000
102853760:	ldr	w1, [x27, #0x360]
102853764:	cbnz	w1, 0x102853770
102853768:	ldr	x4, [sp, #0x150]
10285376c:	b	0x102853780
102853770:	ldr	x3, [x0, #0x8]
102853774:	bl	0x100091de0
102853778:	ldr	x4, [sp, #0x150]
10285377c:	stp	x4, x3, [x25]
102853780:	str	x4, [x0, #0x8]
102853784:	orr	x0, xzr, #0x8
102853788:	adrp	x1, 23553 ; 0x108454000
10285378c:	add	x1, x1, #0x3a8
102853790:	orr	x2, xzr, #0x1
102853794:	bl	0x100021ac0
102853798:	adrp	x27, 39519 ; 0x10c2b2000
10285379c:	ldr	w3, [x27, #0x360]
1028537a0:	cbnz	w3, 0x1028537ac
1028537a4:	ldr	x3, [sp, #0xd8]
1028537a8:	b	0x1028537b8
1028537ac:	bl	0x100091dd0
1028537b0:	ldr	x3, [sp, #0xd8]
1028537b4:	str	x3, [x25]
1028537b8:	str	x3, [x0]
1028537bc:	orr	x1, xzr, #0x1
1028537c0:	mov	x2, x1
1028537c4:	ldp	x29, x30, [sp, #-0x8]
1028537c8:	add	sp, sp, #0x1e0
1028537cc:	ret
1028537d0:	bl	0x1000876c0
1028537d4:	str	x0, [sp, #0xf0]
1028537d8:	stp	xzr, xzr, [sp, #0x1c8]
1028537dc:	ldr	x0, [sp, #0x200]
1028537e0:	ldr	x1, [sp, #0x208]
1028537e4:	bl	0x100086fc0
1028537e8:	adrp	x1, 23465 ; 0x1083fc000
1028537ec:	add	x1, x1, #0xdc8
1028537f0:	stp	x1, x0, [sp, #0x1c8]
1028537f4:	adrp	x0, 3273 ; 0x10351c000
1028537f8:	add	x0, x0, #0x36e
1028537fc:	mov	x1, #0x34
102853800:	add	x2, sp, #0x1c8
102853804:	orr	x3, xzr, #0x1
102853808:	mov	x4, x3
10285380c:	bl	0x100112000
102853810:	bl	0x100086fc0
102853814:	str	x0, [sp, #0x150]
102853818:	adrp	x0, 22799 ; 0x108162000
10285381c:	add	x0, x0, #0xe40
102853820:	ldr	x1, [sp, #0xf0]
102853824:	adrp	x2, 2697 ; 0x1032dc000
102853828:	add	x2, x2, #0x3d6
10285382c:	mov	x3, #0x5
102853830:	bl	0x10000ad40
102853834:	adrp	x1, 23465 ; 0x1083fc000
102853838:	add	x1, x1, #0xdc8
10285383c:	str	x1, [x0]
102853840:	adrp	x27, 39519 ; 0x10c2b2000
102853844:	ldr	w1, [x27, #0x360]
102853848:	cbnz	w1, 0x102853854
10285384c:	ldr	x4, [sp, #0x150]
102853850:	b	0x102853864
102853854:	ldr	x3, [x0, #0x8]
102853858:	bl	0x100091de0
10285385c:	ldr	x4, [sp, #0x150]
102853860:	stp	x4, x3, [x25]
102853864:	str	x4, [x0, #0x8]
102853868:	orr	x0, xzr, #0x8
10285386c:	adrp	x1, 23553 ; 0x108454000
102853870:	add	x1, x1, #0x3a8
102853874:	orr	x2, xzr, #0x1
102853878:	bl	0x100021ac0
10285387c:	adrp	x27, 39519 ; 0x10c2b2000
102853880:	ldr	w3, [x27, #0x360]
102853884:	cbnz	w3, 0x102853890
102853888:	ldr	x3, [sp, #0xf0]
10285388c:	b	0x10285389c
102853890:	bl	0x100091dd0
102853894:	ldr	x3, [sp, #0xf0]
102853898:	str	x3, [x25]
10285389c:	str	x3, [x0]
1028538a0:	orr	x1, xzr, #0x1
1028538a4:	mov	x2, x1
1028538a8:	ldp	x29, x30, [sp, #-0x8]
1028538ac:	add	sp, sp, #0x1e0
1028538b0:	ret
1028538b4:	str	x5, [x3, #0x8]
1028538b8:	ldr	x6, [sp, #0xc0]
1028538bc:	add	x6, x6, #0x1
1028538c0:	mov	x3, x2
1028538c4:	mov	x4, x0
1028538c8:	mov	x5, x1
1028538cc:	ldr	x0, [sp, #0xc8]
1028538d0:	ldr	x1, [sp, #0x58]
1028538d4:	mov	x2, x6
1028538d8:	str	x3, [sp, #0x90]
1028538dc:	str	x4, [sp, #0x138]
1028538e0:	str	x5, [sp, #0x88]
1028538e4:	cmp	x2, x1
1028538e8:	b.ge	0x102853ac0
1028538ec:	str	x2, [sp, #0xc0]
1028538f0:	ldr	x0, [x0, x2, lsl #3]
1028538f4:	str	x0, [sp, #0xd0]
1028538f8:	bl	0x1000876c0
1028538fc:	str	x0, [sp, #0x160]
102853900:	ldr	x1, [sp, #0xd0]
102853904:	cbz	x1, 0x102853910
102853908:	ldp	x2, x3, [x1, #0x8]
10285390c:	b	0x102853918
102853910:	mov	x3, xzr
102853914:	mov	x2, xzr
102853918:	mov	x0, x2
10285391c:	mov	x1, x3
102853920:	bl	0x100086fc0
102853924:	str	x0, [sp, #0x150]
102853928:	adrp	x0, 22799 ; 0x108162000
10285392c:	add	x0, x0, #0xe40
102853930:	ldr	x1, [sp, #0x160]
102853934:	adrp	x2, 2687 ; 0x1032d2000
102853938:	add	x2, x2, #0x11f
10285393c:	orr	x3, xzr, #0x4
102853940:	bl	0x10000ad40
102853944:	adrp	x2, 23465 ; 0x1083fc000
102853948:	add	x2, x2, #0xdc8
10285394c:	str	x2, [x0]
102853950:	adrp	x27, 39519 ; 0x10c2b2000
102853954:	ldr	w2, [x27, #0x360]
102853958:	cbnz	w2, 0x102853964
10285395c:	ldr	x2, [sp, #0x150]
102853960:	b	0x102853974
102853964:	ldr	x1, [x0, #0x8]
102853968:	bl	0x100091de0
10285396c:	ldr	x2, [sp, #0x150]
102853970:	stp	x2, x1, [x25]
102853974:	str	x2, [x0, #0x8]
102853978:	ldr	x0, [sp, #0xd0]
10285397c:	cbz	x0, 0x102853988
102853980:	ldr	x1, [x0, #0x20]
102853984:	b	0x10285398c
102853988:	mov	x1, xzr
10285398c:	mov	x0, x1
102853990:	bl	0x100086f50
102853994:	str	x0, [sp, #0x150]
102853998:	adrp	x0, 22799 ; 0x108162000
10285399c:	add	x0, x0, #0xe40
1028539a0:	ldr	x1, [sp, #0x160]
1028539a4:	adrp	x2, 2687 ; 0x1032d2000
1028539a8:	add	x2, x2, #0x1fb
1028539ac:	orr	x3, xzr, #0x4
1028539b0:	bl	0x10000ad40
1028539b4:	adrp	x1, 23465 ; 0x1083fc000
1028539b8:	add	x1, x1, #0xf88
1028539bc:	str	x1, [x0]
1028539c0:	adrp	x27, 39519 ; 0x10c2b2000
1028539c4:	ldr	w1, [x27, #0x360]
1028539c8:	cbnz	w1, 0x1028539d4
1028539cc:	ldr	x5, [sp, #0x150]
1028539d0:	b	0x1028539e4
1028539d4:	ldr	x4, [x0, #0x8]
1028539d8:	bl	0x100091de0
1028539dc:	ldr	x5, [sp, #0x150]
1028539e0:	stp	x5, x4, [x25]
1028539e4:	str	x5, [x0, #0x8]
1028539e8:	ldr	x0, [sp, #0xd0]
1028539ec:	cbz	x0, 0x1028539f8
1028539f0:	ldrb	w4, [x0, #0x18]
1028539f4:	b	0x1028539fc
1028539f8:	mov	x4, xzr
1028539fc:	strb	w4, [sp, #0x56]
102853a00:	adrp	x0, 22799 ; 0x108162000
102853a04:	add	x0, x0, #0xe40
102853a08:	ldr	x1, [sp, #0x160]
102853a0c:	adrp	x2, 2710 ; 0x1032e9000
102853a10:	add	x2, x2, #0xe76
102853a14:	orr	x3, xzr, #0x6
102853a18:	bl	0x10000ad40
102853a1c:	adrp	x4, 23466 ; 0x1083fd000
102853a20:	add	x4, x4, #0x1c8
102853a24:	str	x4, [x0]
102853a28:	adrp	x4, 5262 ; 0x103ce1000
102853a2c:	add	x4, x4, #0x740
102853a30:	ldrb	w5, [sp, #0x56]
102853a34:	add	x4, x4, x5, lsl #3
102853a38:	adrp	x27, 39519 ; 0x10c2b2000
102853a3c:	ldr	w5, [x27, #0x360]
102853a40:	cbz	w5, 0x102853a50
102853a44:	ldr	x5, [x0, #0x8]
102853a48:	bl	0x100091dd0
102853a4c:	str	x5, [x25]
102853a50:	str	x4, [x0, #0x8]
102853a54:	ldr	x5, [sp, #0x88]
102853a58:	add	x1, x5, #0x1
102853a5c:	ldr	x2, [sp, #0x90]
102853a60:	cmp	x2, x1
102853a64:	b.lo	0x102853a70
102853a68:	ldr	x0, [sp, #0x138]
102853a6c:	b	0x102853a84
102853a70:	ldr	x0, [sp, #0x138]
102853a74:	orr	x3, xzr, #0x1
102853a78:	adrp	x4, 23647 ; 0x1084b2000
102853a7c:	add	x4, x4, #0x178
102853a80:	bl	0x10008c680
102853a84:	sub	x3, x1, #0x1
102853a88:	add	x3, x0, x3, lsl #4
102853a8c:	adrp	x4, 22799 ; 0x108162000
102853a90:	add	x4, x4, #0xe40
102853a94:	str	x4, [x3]
102853a98:	adrp	x27, 39519 ; 0x10c2b2000
102853a9c:	ldr	w4, [x27, #0x360]
102853aa0:	cbnz	w4, 0x102853aac
102853aa4:	ldr	x5, [sp, #0x160]
102853aa8:	b	0x1028538b4
102853aac:	ldr	x4, [x3, #0x8]
102853ab0:	bl	0x100091de0
102853ab4:	ldr	x5, [sp, #0x160]
102853ab8:	stp	x5, x4, [x25]
102853abc:	b	0x1028538b4
102853ac0:	bl	0x1000876c0
102853ac4:	str	x0, [sp, #0xf8]
102853ac8:	ldr	x0, [sp, #0x138]
102853acc:	ldp	x1, x2, [sp, #0x88]
102853ad0:	bl	0x100087060
102853ad4:	str	x0, [sp, #0x150]
102853ad8:	adrp	x0, 22799 ; 0x108162000
102853adc:	add	x0, x0, #0xe40
102853ae0:	ldr	x1, [sp, #0xf8]
102853ae4:	adrp	x2, 2728 ; 0x1032fb000
102853ae8:	add	x2, x2, #0x6c
102853aec:	orr	x3, xzr, #0x7
102853af0:	bl	0x10000ad40
102853af4:	adrp	x1, 22407 ; 0x107fda000
102853af8:	add	x1, x1, #0x738
102853afc:	str	x1, [x0]
102853b00:	adrp	x27, 39519 ; 0x10c2b2000
102853b04:	ldr	w1, [x27, #0x360]
102853b08:	cbnz	w1, 0x102853b14
102853b0c:	ldr	x4, [sp, #0x150]
102853b10:	b	0x102853b24
102853b14:	ldr	x3, [x0, #0x8]
102853b18:	bl	0x100091de0
102853b1c:	ldr	x4, [sp, #0x150]
102853b20:	stp	x4, x3, [x25]
102853b24:	str	x4, [x0, #0x8]
102853b28:	orr	x0, xzr, #0x8
102853b2c:	adrp	x1, 23553 ; 0x108454000
102853b30:	add	x1, x1, #0x3a8
102853b34:	orr	x2, xzr, #0x1
102853b38:	bl	0x100021ac0
102853b3c:	adrp	x27, 39519 ; 0x10c2b2000
102853b40:	ldr	w3, [x27, #0x360]
102853b44:	cbnz	w3, 0x102853b50
102853b48:	ldr	x3, [sp, #0xf8]
102853b4c:	b	0x102853b5c
102853b50:	bl	0x100091dd0
102853b54:	ldr	x3, [sp, #0xf8]
102853b58:	str	x3, [x25]
102853b5c:	str	x3, [x0]
102853b60:	orr	x1, xzr, #0x1
102853b64:	mov	x2, x1
102853b68:	ldp	x29, x30, [sp, #-0x8]
102853b6c:	add	sp, sp, #0x1e0
102853b70:	ret
102853b74:	stp	x0, x1, [sp, #0x8]
102853b78:	stp	x2, x3, [sp, #0x18]
102853b7c:	stp	x4, x5, [sp, #0x28]
102853b80:	mov	x3, x30
102853b84:	bl	0x10008fe50
102853b88:	ldp	x0, x1, [sp, #0x8]
102853b8c:	ldp	x2, x3, [sp, #0x18]
102853b90:	ldp	x4, x5, [sp, #0x28]
102853b94:	b	0x102852ae0
102853b98:	udf	#0x0
102853b9c:	udf	#0x0

# ====== 0x102853ba0  google3/third_party/jetski/enterprise/enterprise.(*opRouter).shellOp ======
102853ba0:	ldr	x16, [x28, #0x10]
102853ba4:	sub	x17, sp, #0x50
102853ba8:	cmp	x17, x16
102853bac:	b.ls	0x1028545b8
102853bb0:	str	x30, [sp, #-0xd0]!
102853bb4:	stur	x29, [sp, #-0x8]
102853bb8:	sub	x29, sp, #0x8
102853bbc:	stp	x1, x2, [sp, #0xe0]
102853bc0:	stp	x3, x4, [sp, #0xf0]
102853bc4:	cmp	x4, #0xf
102853bc8:	b.ne	0x102853c64
102853bcc:	ldr	x0, [x3]
102853bd0:	mov	x1, #0x6873
102853bd4:	movk	x1, #0x6c65, lsl #16
102853bd8:	movk	x1, #0x2e6c, lsl #32
102853bdc:	movk	x1, #0x6553, lsl #48
102853be0:	cmp	x0, x1
102853be4:	b.ne	0x102853c18
102853be8:	ldr	w1, [x3, #0x8]
102853bec:	mov	x2, #0x646e
102853bf0:	movk	x2, #0x6e49, lsl #16
102853bf4:	cmp	w1, w2
102853bf8:	b.ne	0x102853c18
102853bfc:	ldrh	w1, [x3, #0xc]
102853c00:	mov	x2, #0x7570
102853c04:	cmp	w1, w2
102853c08:	b.ne	0x102853c18
102853c0c:	ldrb	w1, [x3, #0xe]
102853c10:	cmp	w1, #0x74
102853c14:	b.eq	0x102853ca0
102853c18:	mov	x1, #0x6873
102853c1c:	movk	x1, #0x6c65, lsl #16
102853c20:	movk	x1, #0x2e6c, lsl #32
102853c24:	movk	x1, #0x6554, lsl #48
102853c28:	cmp	x0, x1
102853c2c:	b.ne	0x1028544d8
102853c30:	ldr	w0, [x3, #0x8]
102853c34:	mov	x1, #0x6d72
102853c38:	movk	x1, #0x6e69, lsl #16
102853c3c:	cmp	w0, w1
102853c40:	b.ne	0x1028544d8
102853c44:	ldrh	w0, [x3, #0xc]
102853c48:	mov	x1, #0x7461
102853c4c:	cmp	w0, w1
102853c50:	b.ne	0x1028544d8
102853c54:	ldrb	w0, [x3, #0xe]
102853c58:	cmp	w0, #0x65
102853c5c:	b.eq	0x102853ca0
102853c60:	b	0x1028544d8
102853c64:	cmp	x4, #0x10
102853c68:	b.ne	0x102853d28
102853c6c:	ldp	x6, x7, [x3]
102853c70:	mov	x8, #0x6873
102853c74:	movk	x8, #0x6c65, lsl #16
102853c78:	movk	x8, #0x2e6c, lsl #32
102853c7c:	movk	x8, #0x6c43, lsl #48
102853c80:	cmp	x6, x8
102853c84:	b.ne	0x102853cf4
102853c88:	mov	x8, #0x736f
102853c8c:	movk	x8, #0x4965, lsl #16
102853c90:	movk	x8, #0x706e, lsl #32
102853c94:	movk	x8, #0x7475, lsl #48
102853c98:	cmp	x7, x8
102853c9c:	b.ne	0x102853cf4
102853ca0:	bl	0x1000876c0
102853ca4:	str	x0, [sp, #0x68]
102853ca8:	orr	x0, xzr, #0x8
102853cac:	adrp	x1, 23553 ; 0x108454000
102853cb0:	add	x1, x1, #0x3a8
102853cb4:	orr	x2, xzr, #0x1
102853cb8:	bl	0x100021ac0
102853cbc:	adrp	x27, 39519 ; 0x10c2b2000
102853cc0:	ldr	w1, [x27, #0x360]
102853cc4:	cbnz	w1, 0x102853cd0
102853cc8:	ldr	x3, [sp, #0x68]
102853ccc:	b	0x102853cdc
102853cd0:	bl	0x100091dd0
102853cd4:	ldr	x3, [sp, #0x68]
102853cd8:	str	x3, [x25]
102853cdc:	str	x3, [x0]
102853ce0:	orr	x1, xzr, #0x1
102853ce4:	mov	x2, x1
102853ce8:	ldur	x29, [sp, #-0x8]
102853cec:	ldr	x30, [sp], #0xd0
102853cf0:	ret
102853cf4:	mov	x8, #0x6873
102853cf8:	movk	x8, #0x6c65, lsl #16
102853cfc:	movk	x8, #0x2e6c, lsl #32
102853d00:	movk	x8, #0x7552, lsl #48
102853d04:	cmp	x6, x8
102853d08:	b.ne	0x1028544d8
102853d0c:	mov	x6, #0x436e
102853d10:	movk	x6, #0x6d6f, lsl #16
102853d14:	movk	x6, #0x616d, lsl #32
102853d18:	movk	x6, #0x646e, lsl #48
102853d1c:	cmp	x7, x6
102853d20:	b.eq	0x102853d8c
102853d24:	b	0x1028544d8
102853d28:	cmp	x4, #0x16
102853d2c:	b.ne	0x1028544d8
102853d30:	ldur	x6, [x3, #0xe]
102853d34:	ldp	x7, x8, [x3]
102853d38:	mov	x9, #0x6873
102853d3c:	movk	x9, #0x6c65, lsl #16
102853d40:	movk	x9, #0x2e6c, lsl #32
102853d44:	movk	x9, #0x7552, lsl #48
102853d48:	cmp	x7, x9
102853d4c:	cset	x7, eq
102853d50:	mov	x9, #0x646e
102853d54:	movk	x9, #0x7453, lsl #16
102853d58:	movk	x9, #0x6572, lsl #32
102853d5c:	movk	x9, #0x6d61, lsl #48
102853d60:	cmp	x6, x9
102853d64:	cset	x6, eq
102853d68:	mov	x9, #0x436e
102853d6c:	movk	x9, #0x6d6f, lsl #16
102853d70:	movk	x9, #0x616d, lsl #32
102853d74:	movk	x9, #0x646e, lsl #48
102853d78:	cmp	x8, x9
102853d7c:	cset	x8, eq
102853d80:	and	x7, x7, x8
102853d84:	and	x6, x7, x6
102853d88:	tbz	w6, #0x0, 0x1028544d8
102853d8c:	ldr	x6, [x0, #0x10]
102853d90:	cbz	x6, 0x1028543f8
102853d94:	str	x0, [sp, #0xd8]
102853d98:	str	x5, [sp, #0x100]
102853d9c:	stp	x1, x2, [sp, #0xe0]
102853da0:	adrp	x0, 22799 ; 0x108162000
102853da4:	add	x0, x0, #0xe40
102853da8:	mov	x1, x5
102853dac:	adrp	x2, 2847 ; 0x103372000
102853db0:	add	x2, x2, #0xafb
102853db4:	orr	x3, xzr, #0xc
102853db8:	bl	0x10000a840
102853dbc:	ldp	x4, x5, [x0]
102853dc0:	adrp	x6, 23465 ; 0x1083fc000
102853dc4:	add	x6, x6, #0xdc8
102853dc8:	cmp	x4, x6
102853dcc:	b.ne	0x102853dd8
102853dd0:	ldp	x3, x4, [x5]
102853dd4:	b	0x102853de0
102853dd8:	mov	x4, xzr
102853ddc:	mov	x3, xzr
102853de0:	ldp	x0, x1, [sp, #0xd8]
102853de4:	ldr	x2, [sp, #0xe8]
102853de8:	bl	0x102854ca0
102853dec:	str	x3, [sp, #0x40]
102853df0:	str	x0, [sp, #0x70]
102853df4:	str	x2, [sp, #0x48]
102853df8:	str	x1, [sp, #0x30]
102853dfc:	str	x4, [sp, #0x80]
102853e00:	ldr	x5, [sp, #0xf8]
102853e04:	cmp	x5, #0x10
102853e08:	b.ne	0x102853fbc
102853e0c:	ldr	x5, [sp, #0xf0]
102853e10:	ldp	x5, x6, [x5]
102853e14:	mov	x7, #0x6873
102853e18:	movk	x7, #0x6c65, lsl #16
102853e1c:	movk	x7, #0x2e6c, lsl #32
102853e20:	movk	x7, #0x7552, lsl #48
102853e24:	cmp	x5, x7
102853e28:	b.ne	0x102853fbc
102853e2c:	mov	x5, #0x436e
102853e30:	movk	x5, #0x6d6f, lsl #16
102853e34:	movk	x5, #0x616d, lsl #32
102853e38:	movk	x5, #0x646e, lsl #48
102853e3c:	cmp	x6, x5
102853e40:	b.ne	0x102853fbc
102853e44:	cbnz	x3, 0x102853fa4
102853e48:	bl	0x1000876c0
102853e4c:	str	x0, [sp, #0x60]
102853e50:	ldr	x0, [sp, #0x70]
102853e54:	ldr	x1, [sp, #0x30]
102853e58:	bl	0x100086fc0
102853e5c:	str	x0, [sp, #0xc0]
102853e60:	adrp	x0, 22799 ; 0x108162000
102853e64:	add	x0, x0, #0xe40
102853e68:	ldr	x1, [sp, #0x60]
102853e6c:	adrp	x2, 2710 ; 0x1032e9000
102853e70:	add	x2, x2, #0xe7c
102853e74:	orr	x3, xzr, #0x6
102853e78:	bl	0x10000ad40
102853e7c:	adrp	x1, 23465 ; 0x1083fc000
102853e80:	add	x1, x1, #0xdc8
102853e84:	str	x1, [x0]
102853e88:	adrp	x27, 39519 ; 0x10c2b2000
102853e8c:	ldr	w1, [x27, #0x360]
102853e90:	cbnz	w1, 0x102853e9c
102853e94:	ldr	x5, [sp, #0xc0]
102853e98:	b	0x102853eac
102853e9c:	ldr	x4, [x0, #0x8]
102853ea0:	bl	0x100091de0
102853ea4:	ldr	x5, [sp, #0xc0]
102853ea8:	stp	x5, x4, [x25]
102853eac:	str	x5, [x0, #0x8]
102853eb0:	adrp	x0, 22799 ; 0x108162000
102853eb4:	add	x0, x0, #0xe40
102853eb8:	ldr	x1, [sp, #0x60]
102853ebc:	adrp	x2, 2710 ; 0x1032e9000
102853ec0:	add	x2, x2, #0xe82
102853ec4:	orr	x3, xzr, #0x6
102853ec8:	bl	0x10000ad40
102853ecc:	adrp	x4, 23465 ; 0x1083fc000
102853ed0:	add	x4, x4, #0xdc8
102853ed4:	str	x4, [x0]
102853ed8:	adrp	x27, 39519 ; 0x10c2b2000
102853edc:	ldr	w4, [x27, #0x360]
102853ee0:	cbz	w4, 0x102853ef0
102853ee4:	ldr	x1, [x0, #0x8]
102853ee8:	bl	0x100091dd0
102853eec:	str	x1, [x25]
102853ef0:	adrp	x1, 5138 ; 0x103c65000
102853ef4:	add	x1, x1, #0x560
102853ef8:	str	x1, [x0, #0x8]
102853efc:	ldr	x0, [sp, #0x48]
102853f00:	bl	0x100086f50
102853f04:	str	x0, [sp, #0xc0]
102853f08:	adrp	x0, 22799 ; 0x108162000
102853f0c:	add	x0, x0, #0xe40
102853f10:	ldr	x1, [sp, #0x60]
102853f14:	adrp	x2, 2772 ; 0x103327000
102853f18:	add	x2, x2, #0xa7f
102853f1c:	mov	x3, #0x9
102853f20:	bl	0x10000ad40
102853f24:	adrp	x1, 23466 ; 0x1083fd000
102853f28:	add	x1, x1, #0x8
102853f2c:	str	x1, [x0]
102853f30:	adrp	x27, 39519 ; 0x10c2b2000
102853f34:	ldr	w1, [x27, #0x360]
102853f38:	cbnz	w1, 0x102853f44
102853f3c:	ldr	x4, [sp, #0xc0]
102853f40:	b	0x102853f54
102853f44:	ldr	x3, [x0, #0x8]
102853f48:	bl	0x100091de0
102853f4c:	ldr	x4, [sp, #0xc0]
102853f50:	stp	x4, x3, [x25]
102853f54:	str	x4, [x0, #0x8]
102853f58:	orr	x0, xzr, #0x8
102853f5c:	adrp	x1, 23553 ; 0x108454000
102853f60:	add	x1, x1, #0x3a8
102853f64:	orr	x2, xzr, #0x1
102853f68:	bl	0x100021ac0
102853f6c:	adrp	x27, 39519 ; 0x10c2b2000
102853f70:	ldr	w3, [x27, #0x360]
102853f74:	cbnz	w3, 0x102853f80
102853f78:	ldr	x3, [sp, #0x60]
102853f7c:	b	0x102853f8c
102853f80:	bl	0x100091dd0
102853f84:	ldr	x3, [sp, #0x60]
102853f88:	str	x3, [x25]
102853f8c:	str	x3, [x0]
102853f90:	orr	x1, xzr, #0x1
102853f94:	mov	x2, x1
102853f98:	ldur	x29, [sp, #-0x8]
102853f9c:	ldr	x30, [sp], #0xd0
102853fa0:	ret
102853fa4:	mov	x0, x3
102853fa8:	mov	x1, x4
102853fac:	bl	0x1028551a0
102853fb0:	ldur	x29, [sp, #-0x8]
102853fb4:	ldr	x30, [sp], #0xd0
102853fb8:	ret
102853fbc:	adrp	x0, 22799 ; 0x108162000
102853fc0:	add	x0, x0, #0xe40
102853fc4:	ldr	x1, [sp, #0x100]
102853fc8:	adrp	x2, 2728 ; 0x1032fb000
102853fcc:	add	x2, x2, #0x73
102853fd0:	orr	x3, xzr, #0x7
102853fd4:	bl	0x10000a840
102853fd8:	ldp	x4, x5, [x0]
102853fdc:	str	x5, [sp, #0x78]
102853fe0:	str	x4, [sp, #0x38]
102853fe4:	ldr	x0, [sp, #0x40]
102853fe8:	cbz	x0, 0x102854158
102853fec:	bl	0x1000876c0
102853ff0:	str	x0, [sp, #0xb8]
102853ff4:	mov	x1, x0
102853ff8:	adrp	x2, 2728 ; 0x1032fb000
102853ffc:	add	x2, x2, #0x73
102854000:	orr	x3, xzr, #0x7
102854004:	adrp	x0, 22798 ; 0x108162000
102854008:	add	x0, x0, #0xe40
10285400c:	bl	0x10000ad40
102854010:	ldr	x1, [sp, #0x38]
102854014:	str	x1, [x0]
102854018:	adrp	x27, 39518 ; 0x10c2b2000
10285401c:	ldr	w1, [x27, #0x360]
102854020:	cbnz	w1, 0x10285402c
102854024:	ldr	x5, [sp, #0x78]
102854028:	b	0x10285403c
10285402c:	ldr	x4, [x0, #0x8]
102854030:	bl	0x100091de0
102854034:	ldr	x5, [sp, #0x78]
102854038:	stp	x5, x4, [x25]
10285403c:	str	x5, [x0, #0x8]
102854040:	adrp	x0, 22798 ; 0x108162000
102854044:	add	x0, x0, #0xe40
102854048:	ldr	x1, [sp, #0xb8]
10285404c:	adrp	x2, 2685 ; 0x1032d1000
102854050:	add	x2, x2, #0xfcb
102854054:	orr	x3, xzr, #0x4
102854058:	bl	0x10000ad40
10285405c:	adrp	x4, 23464 ; 0x1083fc000
102854060:	add	x4, x4, #0xdc8
102854064:	str	x4, [x0]
102854068:	adrp	x27, 39518 ; 0x10c2b2000
10285406c:	ldr	w4, [x27, #0x360]
102854070:	cbz	w4, 0x102854080
102854074:	ldr	x1, [x0, #0x8]
102854078:	bl	0x100091dd0
10285407c:	str	x1, [x25]
102854080:	adrp	x1, 20062 ; 0x1076b2000
102854084:	add	x1, x1, #0x4a0
102854088:	str	x1, [x0, #0x8]
10285408c:	ldr	x1, [sp, #0x40]
102854090:	ldr	x1, [x1, #0x18]
102854094:	ldr	x0, [sp, #0x80]
102854098:	blr	x1
10285409c:	bl	0x100086fc0
1028540a0:	str	x0, [sp, #0xc0]
1028540a4:	adrp	x0, 22798 ; 0x108162000
1028540a8:	add	x0, x0, #0xe40
1028540ac:	ldr	x1, [sp, #0xb8]
1028540b0:	adrp	x2, 2696 ; 0x1032dc000
1028540b4:	add	x2, x2, #0x3d6
1028540b8:	mov	x3, #0x5
1028540bc:	bl	0x10000ad40
1028540c0:	adrp	x1, 23464 ; 0x1083fc000
1028540c4:	add	x1, x1, #0xdc8
1028540c8:	str	x1, [x0]
1028540cc:	adrp	x27, 39518 ; 0x10c2b2000
1028540d0:	ldr	w1, [x27, #0x360]
1028540d4:	cbnz	w1, 0x1028540e0
1028540d8:	ldr	x4, [sp, #0xc0]
1028540dc:	b	0x1028540f0
1028540e0:	ldr	x3, [x0, #0x8]
1028540e4:	bl	0x100091de0
1028540e8:	ldr	x4, [sp, #0xc0]
1028540ec:	stp	x4, x3, [x25]
1028540f0:	str	x4, [x0, #0x8]
1028540f4:	orr	x0, xzr, #0x10
1028540f8:	adrp	x1, 23552 ; 0x108454000
1028540fc:	add	x1, x1, #0x438
102854100:	orr	x2, xzr, #0x1
102854104:	bl	0x100021d10
102854108:	str	x0, [sp, #0xb0]
10285410c:	bl	0x1000876c0
102854110:	adrp	x27, 39518 ; 0x10c2b2000
102854114:	ldr	w3, [x27, #0x360]
102854118:	cbnz	w3, 0x102854124
10285411c:	ldp	x3, x4, [sp, #0xb0]
102854120:	b	0x10285413c
102854124:	ldr	x3, [sp, #0xb0]
102854128:	ldp	x4, x5, [x3]
10285412c:	bl	0x100091e00
102854130:	stp	x0, x4, [x25]
102854134:	ldr	x4, [sp, #0xb8]
102854138:	stp	x4, x5, [x25, #0x10]
10285413c:	stp	x0, x4, [x3]
102854140:	mov	x0, x3
102854144:	orr	x1, xzr, #0x2
102854148:	mov	x2, x1
10285414c:	ldur	x29, [sp, #-0x8]
102854150:	ldr	x30, [sp], #0xd0
102854154:	ret
102854158:	bl	0x1000876c0
10285415c:	str	x0, [sp, #0xb8]
102854160:	mov	x1, x0
102854164:	adrp	x2, 2727 ; 0x1032fb000
102854168:	add	x2, x2, #0x73
10285416c:	orr	x3, xzr, #0x7
102854170:	adrp	x0, 22798 ; 0x108162000
102854174:	add	x0, x0, #0xe40
102854178:	bl	0x10000ad40
10285417c:	ldr	x1, [sp, #0x38]
102854180:	str	x1, [x0]
102854184:	ldr	x2, [sp, #0x70]
102854188:	cmp	x2, #0x0
10285418c:	adrp	x3, 39514 ; 0x10c2ae000
102854190:	add	x3, x3, #0x780
102854194:	csel	x2, x2, x3, ne
102854198:	str	x2, [sp, #0xa8]
10285419c:	adrp	x27, 39518 ; 0x10c2b2000
1028541a0:	ldr	w3, [x27, #0x360]
1028541a4:	cbnz	w3, 0x1028541b0
1028541a8:	ldr	x5, [sp, #0x78]
1028541ac:	b	0x1028541c0
1028541b0:	ldr	x4, [x0, #0x8]
1028541b4:	bl	0x100091de0
1028541b8:	ldr	x5, [sp, #0x78]
1028541bc:	stp	x5, x4, [x25]
1028541c0:	str	x5, [x0, #0x8]
1028541c4:	adrp	x0, 22798 ; 0x108162000
1028541c8:	add	x0, x0, #0xe40
1028541cc:	ldr	x1, [sp, #0xb8]
1028541d0:	adrp	x2, 2685 ; 0x1032d1000
1028541d4:	add	x2, x2, #0xfcb
1028541d8:	orr	x3, xzr, #0x4
1028541dc:	bl	0x10000ad40
1028541e0:	adrp	x4, 23464 ; 0x1083fc000
1028541e4:	add	x4, x4, #0xdc8
1028541e8:	str	x4, [x0]
1028541ec:	adrp	x27, 39518 ; 0x10c2b2000
1028541f0:	ldr	w4, [x27, #0x360]
1028541f4:	cbz	w4, 0x102854204
1028541f8:	ldr	x4, [x0, #0x8]
1028541fc:	bl	0x100091dd0
102854200:	str	x4, [x25]
102854204:	adrp	x4, 20062 ; 0x1076b2000
102854208:	add	x4, x4, #0x4b0
10285420c:	str	x4, [x0, #0x8]
102854210:	adrp	x27, 39436 ; 0x10c260000
102854214:	ldr	x0, [x27, #0x408]
102854218:	ldr	x1, [sp, #0xa8]
10285421c:	ldr	x2, [sp, #0x30]
102854220:	mov	x3, x2
102854224:	bl	0x1002198b0
102854228:	bl	0x100086fc0
10285422c:	str	x0, [sp, #0xc0]
102854230:	adrp	x0, 22798 ; 0x108162000
102854234:	add	x0, x0, #0xe40
102854238:	ldr	x1, [sp, #0xb8]
10285423c:	adrp	x2, 2727 ; 0x1032fb000
102854240:	add	x2, x2, #0x65
102854244:	orr	x3, xzr, #0x7
102854248:	bl	0x10000ad40
10285424c:	adrp	x4, 23464 ; 0x1083fc000
102854250:	add	x4, x4, #0xdc8
102854254:	str	x4, [x0]
102854258:	adrp	x27, 39518 ; 0x10c2b2000
10285425c:	ldr	w4, [x27, #0x360]
102854260:	cbnz	w4, 0x10285426c
102854264:	ldr	x2, [sp, #0xc0]
102854268:	b	0x10285427c
10285426c:	ldr	x1, [x0, #0x8]
102854270:	bl	0x100091de0
102854274:	ldr	x2, [sp, #0xc0]
102854278:	stp	x2, x1, [x25]
10285427c:	str	x2, [x0, #0x8]
102854280:	bl	0x1000876c0
102854284:	str	x0, [sp, #0xa0]
102854288:	mov	x1, x0
10285428c:	adrp	x2, 2727 ; 0x1032fb000
102854290:	add	x2, x2, #0x73
102854294:	orr	x3, xzr, #0x7
102854298:	adrp	x0, 22798 ; 0x108162000
10285429c:	add	x0, x0, #0xe40
1028542a0:	bl	0x10000ad40
1028542a4:	ldr	x1, [sp, #0x38]
1028542a8:	str	x1, [x0]
1028542ac:	adrp	x27, 39518 ; 0x10c2b2000
1028542b0:	ldr	w1, [x27, #0x360]
1028542b4:	cbnz	w1, 0x1028542c0
1028542b8:	ldr	x5, [sp, #0x78]
1028542bc:	b	0x1028542d0
1028542c0:	ldr	x4, [x0, #0x8]
1028542c4:	bl	0x100091de0
1028542c8:	ldr	x5, [sp, #0x78]
1028542cc:	stp	x5, x4, [x25]
1028542d0:	str	x5, [x0, #0x8]
1028542d4:	adrp	x0, 22798 ; 0x108162000
1028542d8:	add	x0, x0, #0xe40
1028542dc:	ldr	x1, [sp, #0xa0]
1028542e0:	adrp	x2, 2685 ; 0x1032d1000
1028542e4:	add	x2, x2, #0xfcb
1028542e8:	orr	x3, xzr, #0x4
1028542ec:	bl	0x10000ad40
1028542f0:	adrp	x4, 23464 ; 0x1083fc000
1028542f4:	add	x4, x4, #0xdc8
1028542f8:	str	x4, [x0]
1028542fc:	adrp	x27, 39518 ; 0x10c2b2000
102854300:	ldr	w4, [x27, #0x360]
102854304:	cbz	w4, 0x102854314
102854308:	ldr	x1, [x0, #0x8]
10285430c:	bl	0x100091dd0
102854310:	str	x1, [x25]
102854314:	adrp	x1, 20062 ; 0x1076b2000
102854318:	add	x1, x1, #0x4c0
10285431c:	str	x1, [x0, #0x8]
102854320:	ldr	x0, [sp, #0x48]
102854324:	bl	0x100086f50
102854328:	str	x0, [sp, #0xc0]
10285432c:	adrp	x0, 22798 ; 0x108162000
102854330:	add	x0, x0, #0xe40
102854334:	ldr	x1, [sp, #0xa0]
102854338:	adrp	x2, 2771 ; 0x103327000
10285433c:	add	x2, x2, #0xa7f
102854340:	mov	x3, #0x9
102854344:	bl	0x10000ad40
102854348:	adrp	x1, 23465 ; 0x1083fd000
10285434c:	add	x1, x1, #0x8
102854350:	str	x1, [x0]
102854354:	adrp	x27, 39518 ; 0x10c2b2000
102854358:	ldr	w1, [x27, #0x360]
10285435c:	cbnz	w1, 0x102854368
102854360:	ldr	x4, [sp, #0xc0]
102854364:	b	0x102854378
102854368:	ldr	x3, [x0, #0x8]
10285436c:	bl	0x100091de0
102854370:	ldr	x4, [sp, #0xc0]
102854374:	stp	x4, x3, [x25]
102854378:	str	x4, [x0, #0x8]
10285437c:	orr	x0, xzr, #0x18
102854380:	adrp	x1, 23552 ; 0x108454000
102854384:	add	x1, x1, #0x480
102854388:	orr	x2, xzr, #0x1
10285438c:	bl	0x100022040
102854390:	str	x0, [sp, #0x98]
102854394:	bl	0x1000876c0
102854398:	adrp	x27, 39518 ; 0x10c2b2000
10285439c:	ldr	w3, [x27, #0x360]
1028543a0:	cbnz	w3, 0x1028543b4
1028543a4:	ldr	x3, [sp, #0x98]
1028543a8:	ldr	x5, [sp, #0xb8]
1028543ac:	ldr	x6, [sp, #0xa0]
1028543b0:	b	0x1028543d8
1028543b4:	ldr	x3, [sp, #0x98]
1028543b8:	ldr	x4, [x3, #0x10]
1028543bc:	ldp	x5, x6, [x3]
1028543c0:	bl	0x100091e20
1028543c4:	stp	x0, x5, [x25]
1028543c8:	ldr	x5, [sp, #0xb8]
1028543cc:	stp	x5, x6, [x25, #0x10]
1028543d0:	ldr	x6, [sp, #0xa0]
1028543d4:	stp	x6, x4, [x25, #0x20]
1028543d8:	stp	x0, x5, [x3]
1028543dc:	str	x6, [x3, #0x10]
1028543e0:	mov	x0, x3
1028543e4:	orr	x1, xzr, #0x3
1028543e8:	mov	x2, x1
1028543ec:	ldur	x29, [sp, #-0x8]
1028543f0:	ldr	x30, [sp], #0xd0
1028543f4:	ret
1028543f8:	bl	0x1000876c0
1028543fc:	str	x0, [sp, #0x50]
102854400:	stp	xzr, xzr, [sp, #0x88]
102854404:	ldp	x0, x1, [sp, #0xf0]
102854408:	bl	0x100086fc0
10285440c:	adrp	x1, 23464 ; 0x1083fc000
102854410:	add	x1, x1, #0xdc8
102854414:	stp	x1, x0, [sp, #0x88]
102854418:	adrp	x0, 3272 ; 0x10351c000
10285441c:	add	x0, x0, #0x36e
102854420:	mov	x1, #0x34
102854424:	add	x2, sp, #0x88
102854428:	orr	x3, xzr, #0x1
10285442c:	mov	x4, x3
102854430:	bl	0x100112000
102854434:	bl	0x100086fc0
102854438:	str	x0, [sp, #0xc0]
10285443c:	adrp	x0, 22798 ; 0x108162000
102854440:	add	x0, x0, #0xe40
102854444:	ldr	x1, [sp, #0x50]
102854448:	adrp	x2, 2696 ; 0x1032dc000
10285444c:	add	x2, x2, #0x3d6
102854450:	mov	x3, #0x5
102854454:	bl	0x10000ad40
102854458:	adrp	x1, 23464 ; 0x1083fc000
10285445c:	add	x1, x1, #0xdc8
102854460:	str	x1, [x0]
102854464:	adrp	x27, 39518 ; 0x10c2b2000
102854468:	ldr	w1, [x27, #0x360]
10285446c:	cbnz	w1, 0x102854478
102854470:	ldr	x4, [sp, #0xc0]
102854474:	b	0x102854488
102854478:	ldr	x3, [x0, #0x8]
10285447c:	bl	0x100091de0
102854480:	ldr	x4, [sp, #0xc0]
102854484:	stp	x4, x3, [x25]
102854488:	str	x4, [x0, #0x8]
10285448c:	orr	x0, xzr, #0x8
102854490:	adrp	x1, 23552 ; 0x108454000
102854494:	add	x1, x1, #0x3a8
102854498:	orr	x2, xzr, #0x1
10285449c:	bl	0x100021ac0
1028544a0:	adrp	x27, 39518 ; 0x10c2b2000
1028544a4:	ldr	w3, [x27, #0x360]
1028544a8:	cbnz	w3, 0x1028544b4
1028544ac:	ldr	x3, [sp, #0x50]
1028544b0:	b	0x1028544c0
1028544b4:	bl	0x100091dd0
1028544b8:	ldr	x3, [sp, #0x50]
1028544bc:	str	x3, [x25]
1028544c0:	str	x3, [x0]
1028544c4:	orr	x1, xzr, #0x1
1028544c8:	mov	x2, x1
1028544cc:	ldur	x29, [sp, #-0x8]
1028544d0:	ldr	x30, [sp], #0xd0
1028544d4:	ret
1028544d8:	bl	0x1000876c0
1028544dc:	str	x0, [sp, #0x58]
1028544e0:	stp	xzr, xzr, [sp, #0x88]
1028544e4:	ldp	x0, x1, [sp, #0xf0]
1028544e8:	bl	0x100086fc0
1028544ec:	adrp	x1, 23464 ; 0x1083fc000
1028544f0:	add	x1, x1, #0xdc8
1028544f4:	stp	x1, x0, [sp, #0x88]
1028544f8:	adrp	x0, 3070 ; 0x103452000
1028544fc:	add	x0, x0, #0xadf
102854500:	orr	x1, xzr, #0x18
102854504:	add	x2, sp, #0x88
102854508:	orr	x3, xzr, #0x1
10285450c:	mov	x4, x3
102854510:	bl	0x100112000
102854514:	bl	0x100086fc0
102854518:	str	x0, [sp, #0xc0]
10285451c:	adrp	x0, 22798 ; 0x108162000
102854520:	add	x0, x0, #0xe40
102854524:	ldr	x1, [sp, #0x58]
102854528:	adrp	x2, 2696 ; 0x1032dc000
10285452c:	add	x2, x2, #0x3d6
102854530:	mov	x3, #0x5
102854534:	bl	0x10000ad40
102854538:	adrp	x1, 23464 ; 0x1083fc000
10285453c:	add	x1, x1, #0xdc8
102854540:	str	x1, [x0]
102854544:	adrp	x27, 39518 ; 0x10c2b2000
102854548:	ldr	w1, [x27, #0x360]
10285454c:	cbnz	w1, 0x102854558
102854550:	ldr	x4, [sp, #0xc0]
102854554:	b	0x102854568
102854558:	ldr	x3, [x0, #0x8]
10285455c:	bl	0x100091de0
102854560:	ldr	x4, [sp, #0xc0]
102854564:	stp	x4, x3, [x25]
102854568:	str	x4, [x0, #0x8]
10285456c:	orr	x0, xzr, #0x8
102854570:	adrp	x1, 23552 ; 0x108454000
102854574:	add	x1, x1, #0x3a8
102854578:	orr	x2, xzr, #0x1
10285457c:	bl	0x100021ac0
102854580:	adrp	x27, 39518 ; 0x10c2b2000
102854584:	ldr	w3, [x27, #0x360]
102854588:	cbnz	w3, 0x102854594
10285458c:	ldr	x3, [sp, #0x58]
102854590:	b	0x1028545a0
102854594:	bl	0x100091dd0
102854598:	ldr	x3, [sp, #0x58]
10285459c:	str	x3, [x25]
1028545a0:	str	x3, [x0]
1028545a4:	orr	x1, xzr, #0x1
1028545a8:	mov	x2, x1
1028545ac:	ldur	x29, [sp, #-0x8]
1028545b0:	ldr	x30, [sp], #0xd0
1028545b4:	ret
1028545b8:	stp	x0, x1, [sp, #0x8]
1028545bc:	stp	x2, x3, [sp, #0x18]
1028545c0:	stp	x4, x5, [sp, #0x28]
1028545c4:	mov	x3, x30
1028545c8:	bl	0x10008fe50
1028545cc:	ldp	x0, x1, [sp, #0x8]
1028545d0:	ldp	x2, x3, [sp, #0x18]
1028545d4:	ldp	x4, x5, [sp, #0x28]
1028545d8:	b	0x102853ba0
1028545dc:	udf	#0x0

# ====== 0x1028545e0  google3/third_party/jetski/enterprise/enterprise.fileCommand ======
1028545e0:	ldr	x16, [x28, #0x10]
1028545e4:	sub	x17, sp, #0x50
1028545e8:	cmp	x17, x16
1028545ec:	b.ls	0x10285489c
1028545f0:	str	x30, [sp, #-0xd0]!
1028545f4:	stur	x29, [sp, #-0x8]
1028545f8:	sub	x29, sp, #0x8
1028545fc:	str	x0, [sp, #0xd8]
102854600:	str	x2, [sp, #0xe8]
102854604:	str	x5, [sp, #0x100]
102854608:	cmp	x1, #0x7
10285460c:	b.ne	0x102854644
102854610:	ldr	w7, [x0]
102854614:	mov	x8, #0x6977
102854618:	movk	x8, #0x646e, lsl #16
10285461c:	cmp	w7, w8
102854620:	b.ne	0x102854644
102854624:	ldrh	w7, [x0, #0x4]
102854628:	mov	x8, #0x776f
10285462c:	cmp	w7, w8
102854630:	b.ne	0x102854644
102854634:	ldrb	w7, [x0, #0x6]
102854638:	cmp	w7, #0x73
10285463c:	cset	x7, eq
102854640:	b	0x102854648
102854644:	mov	x7, xzr
102854648:	strb	w4, [sp, #0xf8]
10285464c:	str	x6, [sp, #0x108]
102854650:	str	x3, [sp, #0xf0]
102854654:	strb	w7, [sp, #0x46]
102854658:	str	x2, [sp, #0xe8]
10285465c:	cmp	x6, #0x2
102854660:	b.hi	0x102854678
102854664:	add	x8, sp, #0xa8
102854668:	stp	xzr, xzr, [x8]
10285466c:	stp	xzr, xzr, [x8, #0x10]
102854670:	add	x0, sp, #0xa8
102854674:	b	0x102854698
102854678:	str	x5, [sp, #0x100]
10285467c:	adrp	x0, 23646 ; 0x1084b2000
102854680:	add	x0, x0, #0x178
102854684:	mov	x1, x6
102854688:	mov	x2, x1
10285468c:	bl	0x10008c5b0
102854690:	ldp	x5, x6, [sp, #0x100]
102854694:	ldrb	w7, [sp, #0x46]
102854698:	str	x0, [sp, #0x90]
10285469c:	mov	x1, xzr
1028546a0:	b	0x1028546c0
1028546a4:	ldr	x8, [sp, #0xa0]
1028546a8:	add	x5, x8, #0x10
1028546ac:	ldr	x8, [sp, #0x88]
1028546b0:	add	x1, x8, #0x1
1028546b4:	ldr	x0, [sp, #0x90]
1028546b8:	ldr	x6, [sp, #0x108]
1028546bc:	ldrb	w7, [sp, #0x46]
1028546c0:	cmp	x6, x1
1028546c4:	b.le	0x1028547e8
1028546c8:	str	x1, [sp, #0x88]
1028546cc:	str	x5, [sp, #0xa0]
1028546d0:	ldp	x8, x9, [x5]
1028546d4:	tbz	w7, #0x0, 0x102854760
1028546d8:	add	x7, x0, x1, lsl #4
1028546dc:	str	x7, [sp, #0x98]
1028546e0:	mov	x0, x8
1028546e4:	mov	x1, x9
1028546e8:	adrp	x2, 5125 ; 0x103c59000
1028546ec:	add	x2, x2, #0x28
1028546f0:	orr	x3, xzr, #0x1
1028546f4:	adrp	x4, 2677 ; 0x1032c9000
1028546f8:	add	x4, x4, #0xc8a
1028546fc:	orr	x5, xzr, #0x2
102854700:	mov	x6, #-0x1
102854704:	bl	0x100132b50
102854708:	orr	x2, xzr, #0x1
10285470c:	mov	x3, x0
102854710:	mov	x4, x1
102854714:	adrp	x5, 5125 ; 0x103c59000
102854718:	add	x5, x5, #0x28
10285471c:	mov	x6, x2
102854720:	mov	x0, xzr
102854724:	mov	x1, x5
102854728:	bl	0x10006be20
10285472c:	bl	0x100086fc0
102854730:	adrp	x7, 23464 ; 0x1083fc000
102854734:	add	x7, x7, #0xdc8
102854738:	ldr	x8, [sp, #0x98]
10285473c:	str	x7, [x8]
102854740:	adrp	x27, 39518 ; 0x10c2b2000
102854744:	ldr	w7, [x27, #0x360]
102854748:	cbz	w7, 0x102854758
10285474c:	ldr	x7, [x8, #0x8]
102854750:	bl	0x100091de0
102854754:	stp	x0, x7, [x25]
102854758:	str	x0, [x8, #0x8]
10285475c:	b	0x1028546a4
102854760:	add	x7, x0, x1, lsl #4
102854764:	str	x7, [sp, #0x98]
102854768:	mov	x0, x8
10285476c:	mov	x1, x9
102854770:	adrp	x2, 5125 ; 0x103c59000
102854774:	add	x2, x2, #0x28
102854778:	orr	x3, xzr, #0x1
10285477c:	adrp	x4, 2686 ; 0x1032d2000
102854780:	add	x4, x4, #0x203
102854784:	orr	x5, xzr, #0x4
102854788:	mov	x6, #-0x1
10285478c:	bl	0x100132b50
102854790:	orr	x2, xzr, #0x1
102854794:	mov	x3, x0
102854798:	mov	x4, x1
10285479c:	adrp	x5, 5125 ; 0x103c59000
1028547a0:	add	x5, x5, #0x28
1028547a4:	mov	x6, x2
1028547a8:	mov	x0, xzr
1028547ac:	mov	x1, x5
1028547b0:	bl	0x10006be20
1028547b4:	bl	0x100086fc0
1028547b8:	adrp	x7, 23464 ; 0x1083fc000
1028547bc:	add	x7, x7, #0xdc8
1028547c0:	ldr	x8, [sp, #0x98]
1028547c4:	str	x7, [x8]
1028547c8:	adrp	x27, 39518 ; 0x10c2b2000
1028547cc:	ldr	w7, [x27, #0x360]
1028547d0:	cbz	w7, 0x1028547e0
1028547d4:	ldr	x7, [x8, #0x8]
1028547d8:	bl	0x100091de0
1028547dc:	stp	x0, x7, [x25]
1028547e0:	str	x0, [x8, #0x8]
1028547e4:	b	0x1028546a4
1028547e8:	strb	w7, [sp, #0x87]
1028547ec:	adrp	x27, 39435 ; 0x10c25f000
1028547f0:	ldr	x1, [x27, #0x9c0]
1028547f4:	adrp	x0, 22764 ; 0x108140000
1028547f8:	add	x0, x0, #0xe40
1028547fc:	add	x2, sp, #0x87
102854800:	bl	0x100008760
102854804:	ldr	x1, [x0]
102854808:	adrp	x0, 22792 ; 0x10815c000
10285480c:	add	x0, x0, #0xc80
102854810:	ldp	x2, x3, [sp, #0xe8]
102854814:	bl	0x10000a840
102854818:	ldp	x0, x1, [x0]
10285481c:	ldrb	w2, [sp, #0xf8]
102854820:	tbz	w2, #0x0, 0x10285485c
102854824:	ldrb	w3, [sp, #0x46]
102854828:	strb	w3, [sp, #0x87]
10285482c:	adrp	x27, 39435 ; 0x10c25f000
102854830:	ldr	x1, [x27, #0x9c0]
102854834:	adrp	x0, 22764 ; 0x108140000
102854838:	add	x0, x0, #0xe40
10285483c:	add	x2, sp, #0x87
102854840:	bl	0x100008760
102854844:	ldr	x1, [x0]
102854848:	adrp	x0, 22792 ; 0x10815c000
10285484c:	add	x0, x0, #0xc80
102854850:	ldp	x2, x3, [sp, #0xe8]
102854854:	bl	0x10000a840
102854858:	ldp	x0, x1, [x0, #0x10]
10285485c:	ldrb	w2, [sp, #0x46]
102854860:	tbz	w2, #0x0, 0x102854880
102854864:	mov	x2, #0x21
102854868:	mov	x3, x0
10285486c:	mov	x4, x1
102854870:	add	x0, sp, #0x47
102854874:	adrp	x1, 3164 ; 0x1034b0000
102854878:	add	x1, x1, #0x670
10285487c:	bl	0x10006bdb0
102854880:	ldr	x2, [sp, #0x90]
102854884:	ldr	x3, [sp, #0x108]
102854888:	mov	x4, x3
10285488c:	bl	0x100112000
102854890:	ldur	x29, [sp, #-0x8]
102854894:	ldr	x30, [sp], #0xd0
102854898:	ret
10285489c:	stp	x0, x1, [sp, #0x8]
1028548a0:	stp	x2, x3, [sp, #0x18]
1028548a4:	strb	w4, [sp, #0x28]
1028548a8:	stp	x5, x6, [sp, #0x30]
1028548ac:	str	x7, [sp, #0x40]
1028548b0:	mov	x3, x30
1028548b4:	bl	0x10008fe50
1028548b8:	ldp	x0, x1, [sp, #0x8]
1028548bc:	ldp	x2, x3, [sp, #0x18]
1028548c0:	ldrb	w4, [sp, #0x28]
1028548c4:	ldp	x5, x6, [sp, #0x30]
1028548c8:	ldr	x7, [sp, #0x40]
1028548cc:	b	0x1028545e0

# ====== 0x1028548d0  google3/third_party/jetski/enterprise/enterprise.(*opRouter).call ======
1028548d0:	ldr	x16, [x28, #0x10]
1028548d4:	sub	x17, sp, #0x70
1028548d8:	cmp	x17, x16
1028548dc:	b.ls	0x102854c70
1028548e0:	str	x30, [sp, #-0xf0]!
1028548e4:	stur	x29, [sp, #-0x8]
1028548e8:	sub	x29, sp, #0x8
1028548ec:	str	x0, [sp, #0xf8]
1028548f0:	stp	x2, x3, [sp, #0x108]
1028548f4:	str	x1, [sp, #0x100]
1028548f8:	str	x4, [sp, #0x118]
1028548fc:	nop
102854900:	adrp	x6, 26339 ; 0x108f37000
102854904:	add	x6, x6, #0xd08
102854908:	adrp	x7, 39295 ; 0x10c1d3000
10285490c:	add	x7, x7, #0x7e0
102854910:	stp	x6, x7, [sp, #0xb8]
102854914:	adrp	x0, 22798 ; 0x108162000
102854918:	add	x0, x0, #0xe40
10285491c:	mov	x1, x5
102854920:	add	x2, sp, #0xb8
102854924:	orr	x3, xzr, #0x1
102854928:	mov	x4, x3
10285492c:	bl	0x10021ca70
102854930:	cbnz	x3, 0x102854c58
102854934:	str	x1, [sp, #0x50]
102854938:	str	x0, [sp, #0x70]
10285493c:	ldr	x0, [sp, #0xf8]
102854940:	ldr	x26, [x0, #0x20]
102854944:	ldr	x0, [x26]
102854948:	blr	x0
10285494c:	str	x0, [sp, #0xe0]
102854950:	bl	0x10096bf60
102854954:	str	x1, [sp, #0x60]
102854958:	str	x0, [sp, #0xd8]
10285495c:	ldr	x0, [sp, #0xf8]
102854960:	ldr	x26, [x0, #0x28]
102854964:	ldr	x0, [x26]
102854968:	blr	x0
10285496c:	str	x0, [sp, #0x58]
102854970:	str	x1, [sp, #0xd0]
102854974:	adrp	x0, 26009 ; 0x108ded000
102854978:	add	x0, x0, #0x778
10285497c:	bl	0x100021410
102854980:	ldr	x1, [sp, #0x60]
102854984:	str	x1, [x0, #0x10]
102854988:	adrp	x27, 39518 ; 0x10c2b2000
10285498c:	ldr	w1, [x27, #0x360]
102854990:	cbnz	w1, 0x1028549a0
102854994:	ldr	x3, [sp, #0xd8]
102854998:	ldr	x4, [sp, #0x110]
10285499c:	b	0x1028549b0
1028549a0:	bl	0x100091de0
1028549a4:	ldr	x3, [sp, #0xd8]
1028549a8:	ldr	x4, [sp, #0x110]
1028549ac:	stp	x3, x4, [x25]
1028549b0:	str	x0, [sp, #0xc8]
1028549b4:	str	x3, [x0, #0x8]
1028549b8:	ldr	x3, [sp, #0x118]
1028549bc:	stp	x4, x3, [x0, #0x18]
1028549c0:	mov	x0, xzr
1028549c4:	ldr	x1, [sp, #0x70]
1028549c8:	ldr	x2, [sp, #0x50]
1028549cc:	bl	0x10006c2e0
1028549d0:	ldr	x4, [sp, #0xc8]
1028549d4:	str	x1, [x4, #0x30]
1028549d8:	adrp	x27, 39518 ; 0x10c2b2000
1028549dc:	ldr	w3, [x27, #0x360]
1028549e0:	cbz	w3, 0x1028549f0
1028549e4:	ldr	x7, [x4, #0x28]
1028549e8:	bl	0x100091de0
1028549ec:	stp	x0, x7, [x25]
1028549f0:	str	x0, [x4, #0x28]
1028549f4:	ldr	x7, [sp, #0xf8]
1028549f8:	ldp	x7, x0, [x7, #0x10]
1028549fc:	ldr	x7, [x7, #0x18]
102854a00:	ldp	x1, x2, [sp, #0x100]
102854a04:	ldr	x3, [sp, #0xe0]
102854a08:	ldr	x5, [sp, #0x58]
102854a0c:	ldr	x6, [sp, #0xd0]
102854a10:	blr	x7
102854a14:	cbnz	x1, 0x102854c48
102854a18:	cbz	x0, 0x102854a24
102854a1c:	ldrsw	x3, [x0, #0xc]
102854a20:	b	0x102854a28
102854a24:	mov	x3, xzr
102854a28:	cmp	w3, #0x3
102854a2c:	b.eq	0x102854c34
102854a30:	cbz	x0, 0x102854a3c
102854a34:	ldr	x2, [x0, #0x18]
102854a38:	b	0x102854a40
102854a3c:	mov	x2, xzr
102854a40:	cbz	x2, 0x102854a4c
102854a44:	ldp	x2, x4, [x2, #0x8]
102854a48:	b	0x102854a54
102854a4c:	mov	x4, xzr
102854a50:	mov	x2, xzr
102854a54:	cbz	x4, 0x102854b04
102854a58:	str	x4, [sp, #0x48]
102854a5c:	str	x2, [sp, #0x68]
102854a60:	add	x2, sp, #0x98
102854a64:	stp	xzr, xzr, [x2]
102854a68:	stp	xzr, xzr, [x2, #0x10]
102854a6c:	ldp	x0, x1, [sp, #0x110]
102854a70:	bl	0x100086fc0
102854a74:	adrp	x2, 23464 ; 0x1083fc000
102854a78:	add	x2, x2, #0xdc8
102854a7c:	stp	x2, x0, [sp, #0x98]
102854a80:	ldr	x0, [sp, #0x68]
102854a84:	ldr	x1, [sp, #0x48]
102854a88:	bl	0x100086fc0
102854a8c:	adrp	x2, 23464 ; 0x1083fc000
102854a90:	add	x2, x2, #0xdc8
102854a94:	stp	x2, x0, [sp, #0xa8]
102854a98:	adrp	x0, 2709 ; 0x1032e9000
102854a9c:	add	x0, x0, #0xc90
102854aa0:	orr	x1, xzr, #0x6
102854aa4:	add	x2, sp, #0x98
102854aa8:	orr	x3, xzr, #0x2
102854aac:	mov	x4, x3
102854ab0:	bl	0x10010f4d0
102854ab4:	cbnz	x0, 0x102854aec
102854ab8:	nop
102854abc:	orr	x0, xzr, #0x10
102854ac0:	adrp	x1, 24020 ; 0x108628000
102854ac4:	add	x1, x1, #0xa78
102854ac8:	orr	x2, xzr, #0x1
102854acc:	bl	0x100021d10
102854ad0:	adrp	x3, 2709 ; 0x1032e9000
102854ad4:	add	x3, x3, #0xc90
102854ad8:	orr	x4, xzr, #0x6
102854adc:	stp	x3, x4, [x0]
102854ae0:	mov	x1, x0
102854ae4:	adrp	x0, 26338 ; 0x108f36000
102854ae8:	add	x0, x0, #0xfe8
102854aec:	mov	x2, x1
102854af0:	mov	x1, x0
102854af4:	mov	x0, xzr
102854af8:	ldur	x29, [sp, #-0x8]
102854afc:	ldr	x30, [sp], #0xf0
102854b00:	ret
102854b04:	mov	x0, x3
102854b08:	bl	0x10080e650
102854b0c:	nop
102854b10:	cmp	x1, #0x13
102854b14:	b.lt	0x102854b84
102854b18:	ldp	x2, x3, [x0]
102854b1c:	ldursw	x4, [x0, #0xf]
102854b20:	mov	x5, #0x4f43
102854b24:	movk	x5, #0x5452, lsl #16
102854b28:	movk	x5, #0x5845, lsl #32
102854b2c:	movk	x5, #0x535f, lsl #48
102854b30:	cmp	x2, x5
102854b34:	cset	x2, eq
102854b38:	mov	x5, #0x5554
102854b3c:	movk	x5, #0x5f53, lsl #16
102854b40:	cmp	w4, w5
102854b44:	cset	x4, eq
102854b48:	mov	x5, #0x4554
102854b4c:	movk	x5, #0x5f50, lsl #16
102854b50:	movk	x5, #0x5453, lsl #32
102854b54:	movk	x5, #0x5441, lsl #48
102854b58:	cmp	x3, x5
102854b5c:	cset	x3, eq
102854b60:	and	x2, x2, x3
102854b64:	and	x2, x2, x4
102854b68:	tbz	w2, #0x0, 0x102854b84
102854b6c:	sub	x1, x1, #0x13
102854b70:	neg	x2, x1
102854b74:	asr	x2, x2, #63
102854b78:	mov	x3, #0x13
102854b7c:	and	x2, x2, x3
102854b80:	add	x0, x0, x2
102854b84:	bl	0x100131420
102854b88:	str	x0, [sp, #0xd8]
102854b8c:	str	x1, [sp, #0x60]
102854b90:	add	x2, sp, #0x78
102854b94:	stp	xzr, xzr, [x2]
102854b98:	stp	xzr, xzr, [x2, #0x10]
102854b9c:	ldp	x0, x1, [sp, #0x110]
102854ba0:	bl	0x100086fc0
102854ba4:	adrp	x2, 23464 ; 0x1083fc000
102854ba8:	add	x2, x2, #0xdc8
102854bac:	stp	x2, x0, [sp, #0x78]
102854bb0:	ldr	x0, [sp, #0xd8]
102854bb4:	ldr	x1, [sp, #0x60]
102854bb8:	bl	0x100086fc0
102854bbc:	adrp	x2, 23464 ; 0x1083fc000
102854bc0:	add	x2, x2, #0xdc8
102854bc4:	stp	x2, x0, [sp, #0x88]
102854bc8:	adrp	x0, 2709 ; 0x1032e9000
102854bcc:	add	x0, x0, #0xc90
102854bd0:	orr	x1, xzr, #0x6
102854bd4:	add	x2, sp, #0x78
102854bd8:	orr	x3, xzr, #0x2
102854bdc:	mov	x4, x3
102854be0:	bl	0x10010f4d0
102854be4:	cbnz	x0, 0x102854c1c
102854be8:	nop
102854bec:	orr	x0, xzr, #0x10
102854bf0:	adrp	x1, 24020 ; 0x108628000
102854bf4:	add	x1, x1, #0xa78
102854bf8:	orr	x2, xzr, #0x1
102854bfc:	bl	0x100021d10
102854c00:	adrp	x3, 2709 ; 0x1032e9000
102854c04:	add	x3, x3, #0xc90
102854c08:	orr	x4, xzr, #0x6
102854c0c:	stp	x3, x4, [x0]
102854c10:	mov	x1, x0
102854c14:	adrp	x0, 26338 ; 0x108f36000
102854c18:	add	x0, x0, #0xfe8
102854c1c:	mov	x2, x1
102854c20:	mov	x1, x0
102854c24:	mov	x0, xzr
102854c28:	ldur	x29, [sp, #-0x8]
102854c2c:	ldr	x30, [sp], #0xf0
102854c30:	ret
102854c34:	mov	x1, xzr
102854c38:	mov	x2, xzr
102854c3c:	ldur	x29, [sp, #-0x8]
102854c40:	ldr	x30, [sp], #0xf0
102854c44:	ret
102854c48:	mov	x0, xzr
102854c4c:	ldur	x29, [sp, #-0x8]
102854c50:	ldr	x30, [sp], #0xf0
102854c54:	ret
102854c58:	mov	x0, xzr
102854c5c:	mov	x1, x3
102854c60:	mov	x2, x4
102854c64:	ldur	x29, [sp, #-0x8]
102854c68:	ldr	x30, [sp], #0xf0
102854c6c:	ret
102854c70:	stp	x0, x1, [sp, #0x8]
102854c74:	stp	x2, x3, [sp, #0x18]
102854c78:	stp	x4, x5, [sp, #0x28]
102854c7c:	mov	x3, x30
102854c80:	bl	0x10008fe50
102854c84:	ldp	x0, x1, [sp, #0x8]
102854c88:	ldp	x2, x3, [sp, #0x18]
102854c8c:	ldp	x4, x5, [sp, #0x28]
102854c90:	b	0x1028548d0
102854c94:	udf	#0x0
102854c98:	udf	#0x0
102854c9c:	udf	#0x0

# ====== 0x102854ca0  google3/third_party/jetski/enterprise/enterprise.(*opRouter).command ======
102854ca0:	ldr	x16, [x28, #0x10]
102854ca4:	cmp	sp, x16
102854ca8:	b.ls	0x102854e48
102854cac:	str	x30, [sp, #-0x50]!
102854cb0:	stur	x29, [sp, #-0x8]
102854cb4:	sub	x29, sp, #0x8
102854cb8:	str	x0, [sp, #0x58]
102854cbc:	stp	x1, x2, [sp, #0x60]
102854cc0:	stp	x3, x4, [sp, #0x70]
102854cc4:	bl	0x1000876c0
102854cc8:	str	x0, [sp, #0x40]
102854ccc:	ldp	x0, x1, [sp, #0x70]
102854cd0:	bl	0x100086fc0
102854cd4:	str	x0, [sp, #0x38]
102854cd8:	adrp	x0, 22798 ; 0x108162000
102854cdc:	add	x0, x0, #0xe40
102854ce0:	ldr	x1, [sp, #0x40]
102854ce4:	adrp	x2, 2821 ; 0x103359000
102854ce8:	add	x2, x2, #0xa76
102854cec:	mov	x3, #0xb
102854cf0:	bl	0x10000ad40
102854cf4:	adrp	x1, 23464 ; 0x1083fc000
102854cf8:	add	x1, x1, #0xdc8
102854cfc:	str	x1, [x0]
102854d00:	adrp	x27, 39518 ; 0x10c2b2000
102854d04:	ldr	w1, [x27, #0x360]
102854d08:	cbnz	w1, 0x102854d14
102854d0c:	ldr	x3, [sp, #0x38]
102854d10:	b	0x102854d24
102854d14:	ldr	x2, [x0, #0x8]
102854d18:	bl	0x100091de0
102854d1c:	ldr	x3, [sp, #0x38]
102854d20:	stp	x3, x2, [x25]
102854d24:	str	x3, [x0, #0x8]
102854d28:	ldr	x2, [sp, #0x58]
102854d2c:	ldp	x0, x1, [x2]
102854d30:	bl	0x100086fc0
102854d34:	str	x0, [sp, #0x38]
102854d38:	adrp	x0, 22798 ; 0x108162000
102854d3c:	add	x0, x0, #0xe40
102854d40:	ldr	x1, [sp, #0x40]
102854d44:	adrp	x2, 2679 ; 0x1032cb000
102854d48:	add	x2, x2, #0x8af
102854d4c:	orr	x3, xzr, #0x3
102854d50:	bl	0x10000ad40
102854d54:	adrp	x2, 23464 ; 0x1083fc000
102854d58:	add	x2, x2, #0xdc8
102854d5c:	str	x2, [x0]
102854d60:	adrp	x27, 39518 ; 0x10c2b2000
102854d64:	ldr	w2, [x27, #0x360]
102854d68:	cbnz	w2, 0x102854d74
102854d6c:	ldr	x7, [sp, #0x38]
102854d70:	b	0x102854d84
102854d74:	ldr	x6, [x0, #0x8]
102854d78:	bl	0x100091de0
102854d7c:	ldr	x7, [sp, #0x38]
102854d80:	stp	x7, x6, [x25]
102854d84:	str	x7, [x0, #0x8]
102854d88:	ldp	x0, x1, [sp, #0x58]
102854d8c:	ldr	x2, [sp, #0x68]
102854d90:	adrp	x3, 2821 ; 0x103359000
102854d94:	add	x3, x3, #0x33e
102854d98:	mov	x4, #0xb
102854d9c:	ldr	x5, [sp, #0x40]
102854da0:	bl	0x1028548d0
102854da4:	cbnz	x1, 0x102854e28
102854da8:	cbz	x0, 0x102854dd0
102854dac:	ldp	x5, x6, [x0, #0x58]
102854db0:	adrp	x7, 26358 ; 0x108f4a000
102854db4:	add	x7, x7, #0xb08
102854db8:	cmp	x5, x7
102854dbc:	b.eq	0x102854dc4
102854dc0:	mov	x6, xzr
102854dc4:	b.ne	0x102854dd0
102854dc8:	ldr	x5, [x6]
102854dcc:	b	0x102854dd4
102854dd0:	mov	x5, xzr
102854dd4:	cbz	x5, 0x102854de0
102854dd8:	ldr	x6, [x5, #0xa0]
102854ddc:	b	0x102854de4
102854de0:	mov	x6, xzr
102854de4:	cbz	x6, 0x102854df0
102854de8:	ldp	x0, x1, [x6, #0x8]
102854dec:	b	0x102854df8
102854df0:	mov	x1, xzr
102854df4:	mov	x0, xzr
102854df8:	cbz	x5, 0x102854e0c
102854dfc:	ldr	x5, [x5, #0x80]
102854e00:	cbz	x5, 0x102854e0c
102854e04:	ldrsw	x5, [x5]
102854e08:	b	0x102854e10
102854e0c:	mov	x5, xzr
102854e10:	sxtw	x2, w5
102854e14:	mov	x3, xzr
102854e18:	mov	x4, xzr
102854e1c:	ldur	x29, [sp, #-0x8]
102854e20:	ldr	x30, [sp], #0x50
102854e24:	ret
102854e28:	mov	x0, xzr
102854e2c:	mov	x3, x1
102854e30:	mov	x4, x2
102854e34:	mov	x1, xzr
102854e38:	mov	x2, xzr
102854e3c:	ldur	x29, [sp, #-0x8]
102854e40:	ldr	x30, [sp], #0x50
102854e44:	ret
102854e48:	stp	x0, x1, [sp, #0x8]
102854e4c:	stp	x2, x3, [sp, #0x18]
102854e50:	str	x4, [sp, #0x28]
102854e54:	mov	x3, x30
102854e58:	bl	0x10008fe50
102854e5c:	ldp	x0, x1, [sp, #0x8]
102854e60:	ldp	x2, x3, [sp, #0x18]
102854e64:	ldr	x4, [sp, #0x28]
102854e68:	b	0x102854ca0
102854e6c:	udf	#0x0

# ====== 0x102854e70  google3/third_party/jetski/enterprise/enterprise.(*opRouter).path ======
102854e70:	ldr	x16, [x28, #0x10]
102854e74:	cmp	sp, x16
102854e78:	b.ls	0x102854ef0
102854e7c:	str	x30, [sp, #-0x50]!
102854e80:	stur	x29, [sp, #-0x8]
102854e84:	sub	x29, sp, #0x8
102854e88:	str	x1, [sp, #0x60]
102854e8c:	cbz	x2, 0x102854ea8
102854e90:	ldrsb	x3, [x1]
102854e94:	ubfx	x3, x3, #0, #8
102854e98:	nop
102854e9c:	nop
102854ea0:	cmp	w3, #0x2f
102854ea4:	b.ne	0x102854ebc
102854ea8:	mov	x0, x1
102854eac:	mov	x1, x2
102854eb0:	ldur	x29, [sp, #-0x8]
102854eb4:	ldr	x30, [sp], #0x50
102854eb8:	ret
102854ebc:	add	x3, sp, #0x28
102854ec0:	stp	xzr, xzr, [x3]
102854ec4:	stp	xzr, xzr, [x3, #0x10]
102854ec8:	ldp	x4, x5, [x0]
102854ecc:	stp	x4, x5, [sp, #0x28]
102854ed0:	stp	x1, x2, [sp, #0x38]
102854ed4:	mov	x0, x3
102854ed8:	orr	x1, xzr, #0x2
102854edc:	mov	x2, x1
102854ee0:	bl	0x1001670e0
102854ee4:	ldur	x29, [sp, #-0x8]
102854ee8:	ldr	x30, [sp], #0x50
102854eec:	ret
102854ef0:	stp	x0, x1, [sp, #0x8]
102854ef4:	str	x2, [sp, #0x18]
102854ef8:	mov	x3, x30
102854efc:	bl	0x10008fe50
102854f00:	ldp	x0, x1, [sp, #0x8]
102854f04:	ldr	x2, [sp, #0x18]
102854f08:	b	0x102854e70
102854f0c:	udf	#0x0

# ====== 0x102854f10  google3/third_party/jetski/enterprise/enterprise.info ======
102854f10:	ldr	x16, [x28, #0x10]
102854f14:	cmp	sp, x16
102854f18:	b.ls	0x102855180
102854f1c:	str	x30, [sp, #-0x50]!
102854f20:	stur	x29, [sp, #-0x8]
102854f24:	sub	x29, sp, #0x8
102854f28:	stp	x0, x1, [sp, #0x58]
102854f2c:	bl	0x1000876c0
102854f30:	str	x0, [sp, #0x40]
102854f34:	ldr	x0, [sp, #0x58]
102854f38:	ldr	x0, [x0, #0x30]
102854f3c:	mov	x1, x0
102854f40:	ldr	x0, [sp, #0x60]
102854f44:	blr	x1
102854f48:	bl	0x100086fc0
102854f4c:	str	x0, [sp, #0x38]
102854f50:	adrp	x0, 22798 ; 0x108162000
102854f54:	add	x0, x0, #0xe40
102854f58:	ldr	x1, [sp, #0x40]
102854f5c:	adrp	x2, 2686 ; 0x1032d2000
102854f60:	add	x2, x2, #0x11f
102854f64:	orr	x3, xzr, #0x4
102854f68:	bl	0x10000ad40
102854f6c:	adrp	x1, 23464 ; 0x1083fc000
102854f70:	add	x1, x1, #0xdc8
102854f74:	str	x1, [x0]
102854f78:	adrp	x27, 39518 ; 0x10c2b2000
102854f7c:	ldr	w1, [x27, #0x360]
102854f80:	cbnz	w1, 0x102854f8c
102854f84:	ldr	x2, [sp, #0x38]
102854f88:	b	0x102854f9c
102854f8c:	ldr	x1, [x0, #0x8]
102854f90:	bl	0x100091de0
102854f94:	ldr	x2, [sp, #0x38]
102854f98:	stp	x2, x1, [x25]
102854f9c:	str	x2, [x0, #0x8]
102854fa0:	ldr	x1, [sp, #0x58]
102854fa4:	ldr	x1, [x1, #0x38]
102854fa8:	ldr	x0, [sp, #0x60]
102854fac:	blr	x1
102854fb0:	bl	0x100086f50
102854fb4:	str	x0, [sp, #0x38]
102854fb8:	adrp	x0, 22798 ; 0x108162000
102854fbc:	add	x0, x0, #0xe40
102854fc0:	ldr	x1, [sp, #0x40]
102854fc4:	adrp	x2, 2686 ; 0x1032d2000
102854fc8:	add	x2, x2, #0x1fb
102854fcc:	orr	x3, xzr, #0x4
102854fd0:	bl	0x10000ad40
102854fd4:	adrp	x1, 23464 ; 0x1083fc000
102854fd8:	add	x1, x1, #0xf88
102854fdc:	str	x1, [x0]
102854fe0:	adrp	x27, 39518 ; 0x10c2b2000
102854fe4:	ldr	w1, [x27, #0x360]
102854fe8:	cbnz	w1, 0x102854ff4
102854fec:	ldr	x2, [sp, #0x38]
102854ff0:	b	0x102855004
102854ff4:	ldr	x1, [x0, #0x8]
102854ff8:	bl	0x100091de0
102854ffc:	ldr	x2, [sp, #0x38]
102855000:	stp	x2, x1, [x25]
102855004:	str	x2, [x0, #0x8]
102855008:	ldr	x1, [sp, #0x58]
10285500c:	ldr	x1, [x1, #0x18]
102855010:	ldr	x0, [sp, #0x60]
102855014:	blr	x1
102855018:	strb	w0, [sp, #0x37]
10285501c:	adrp	x0, 22797 ; 0x108162000
102855020:	add	x0, x0, #0xe40
102855024:	ldr	x1, [sp, #0x40]
102855028:	adrp	x2, 2708 ; 0x1032e9000
10285502c:	add	x2, x2, #0xe76
102855030:	orr	x3, xzr, #0x6
102855034:	bl	0x10000ad40
102855038:	adrp	x1, 23464 ; 0x1083fd000
10285503c:	add	x1, x1, #0x1c8
102855040:	str	x1, [x0]
102855044:	ldrb	w1, [sp, #0x37]
102855048:	adrp	x2, 5260 ; 0x103ce1000
10285504c:	add	x2, x2, #0x740
102855050:	add	x1, x2, x1, lsl #3
102855054:	adrp	x27, 39517 ; 0x10c2b2000
102855058:	ldr	w2, [x27, #0x360]
10285505c:	cbz	w2, 0x10285506c
102855060:	ldr	x2, [x0, #0x8]
102855064:	bl	0x100091dd0
102855068:	str	x2, [x25]
10285506c:	str	x1, [x0, #0x8]
102855070:	ldr	x1, [sp, #0x58]
102855074:	ldr	x1, [x1, #0x28]
102855078:	ldr	x0, [sp, #0x60]
10285507c:	blr	x1
102855080:	and	x0, x0, #0x1ff
102855084:	bl	0x10001dac0
102855088:	str	x0, [sp, #0x38]
10285508c:	adrp	x0, 22797 ; 0x108162000
102855090:	add	x0, x0, #0xe40
102855094:	ldr	x1, [sp, #0x40]
102855098:	adrp	x2, 2820 ; 0x103359000
10285509c:	add	x2, x2, #0x5f3
1028550a0:	mov	x3, #0xb
1028550a4:	bl	0x10000ad40
1028550a8:	adrp	x1, 23463 ; 0x1083fc000
1028550ac:	add	x1, x1, #0xf48
1028550b0:	str	x1, [x0]
1028550b4:	adrp	x27, 39517 ; 0x10c2b2000
1028550b8:	ldr	w1, [x27, #0x360]
1028550bc:	cbnz	w1, 0x1028550c8
1028550c0:	ldr	x2, [sp, #0x38]
1028550c4:	b	0x1028550d8
1028550c8:	ldr	x1, [x0, #0x8]
1028550cc:	bl	0x100091de0
1028550d0:	ldr	x2, [sp, #0x38]
1028550d4:	stp	x2, x1, [x25]
1028550d8:	str	x2, [x0, #0x8]
1028550dc:	ldr	x1, [sp, #0x58]
1028550e0:	ldr	x1, [x1, #0x20]
1028550e4:	ldr	x0, [sp, #0x60]
1028550e8:	blr	x1
1028550ec:	nop
1028550f0:	tbz	x0, #0x3f, 0x102855108
1028550f4:	ubfx	x2, x0, #30, #33
1028550f8:	mov	x3, #0x7f80
1028550fc:	movk	x3, #0xd7b1, lsl #16
102855100:	movk	x3, #0xd, lsl #32
102855104:	add	x1, x2, x3
102855108:	mov	x2, #0xf700
10285510c:	movk	x2, #0x7791, lsl #16
102855110:	movk	x2, #0xe, lsl #32
102855114:	sub	x0, x1, x2
102855118:	bl	0x100086f50
10285511c:	str	x0, [sp, #0x38]
102855120:	adrp	x0, 22797 ; 0x108162000
102855124:	add	x0, x0, #0xe40
102855128:	ldr	x1, [sp, #0x40]
10285512c:	adrp	x2, 2869 ; 0x10338a000
102855130:	add	x2, x2, #0x48a
102855134:	mov	x3, #0xd
102855138:	bl	0x10000ad40
10285513c:	adrp	x1, 23463 ; 0x1083fc000
102855140:	add	x1, x1, #0xf88
102855144:	str	x1, [x0]
102855148:	adrp	x27, 39517 ; 0x10c2b2000
10285514c:	ldr	w1, [x27, #0x360]
102855150:	cbnz	w1, 0x10285515c
102855154:	ldr	x2, [sp, #0x38]
102855158:	b	0x10285516c
10285515c:	ldr	x1, [x0, #0x8]
102855160:	bl	0x100091de0
102855164:	ldr	x2, [sp, #0x38]
102855168:	stp	x2, x1, [x25]
10285516c:	str	x2, [x0, #0x8]
102855170:	ldr	x0, [sp, #0x40]
102855174:	ldur	x29, [sp, #-0x8]
102855178:	ldr	x30, [sp], #0x50
10285517c:	ret
102855180:	stp	x0, x1, [sp, #0x8]
102855184:	mov	x3, x30
102855188:	bl	0x10008fe50
10285518c:	ldp	x0, x1, [sp, #0x8]
102855190:	b	0x102854f10
102855194:	udf	#0x0
102855198:	udf	#0x0
10285519c:	udf	#0x0

# ====== 0x1028551a0  google3/third_party/jetski/enterprise/enterprise.fail ======
1028551a0:	ldr	x16, [x28, #0x10]
1028551a4:	cmp	sp, x16
1028551a8:	b.ls	0x102855330
1028551ac:	str	x30, [sp, #-0x50]!
1028551b0:	stur	x29, [sp, #-0x8]
1028551b4:	sub	x29, sp, #0x8
1028551b8:	stp	x0, x1, [sp, #0x58]
1028551bc:	adrp	x27, 39442 ; 0x10c267000
1028551c0:	add	x27, x27, #0x660
1028551c4:	ldp	x2, x3, [x27]
1028551c8:	bl	0x100099120
1028551cc:	tbz	w0, #0x0, 0x102855270
1028551d0:	bl	0x1000876c0
1028551d4:	str	x0, [sp, #0x38]
1028551d8:	mov	x1, x0
1028551dc:	adrp	x2, 2770 ; 0x103327000
1028551e0:	add	x2, x2, #0x542
1028551e4:	mov	x3, #0x9
1028551e8:	adrp	x0, 22797 ; 0x108162000
1028551ec:	add	x0, x0, #0xe40
1028551f0:	bl	0x10000ad40
1028551f4:	adrp	x1, 23464 ; 0x1083fd000
1028551f8:	add	x1, x1, #0x1c8
1028551fc:	str	x1, [x0]
102855200:	adrp	x27, 39517 ; 0x10c2b2000
102855204:	ldr	w1, [x27, #0x360]
102855208:	cbz	w1, 0x102855218
10285520c:	ldr	x3, [x0, #0x8]
102855210:	bl	0x100091dd0
102855214:	str	x3, [x25]
102855218:	adrp	x3, 5260 ; 0x103ce1000
10285521c:	add	x3, x3, #0x748
102855220:	str	x3, [x0, #0x8]
102855224:	orr	x0, xzr, #0x8
102855228:	adrp	x1, 23551 ; 0x108454000
10285522c:	add	x1, x1, #0x3a8
102855230:	orr	x2, xzr, #0x1
102855234:	bl	0x100021ac0
102855238:	adrp	x27, 39517 ; 0x10c2b2000
10285523c:	ldr	w3, [x27, #0x360]
102855240:	cbnz	w3, 0x10285524c
102855244:	ldr	x3, [sp, #0x38]
102855248:	b	0x102855258
10285524c:	bl	0x100091dd0
102855250:	ldr	x3, [sp, #0x38]
102855254:	str	x3, [x25]
102855258:	str	x3, [x0]
10285525c:	orr	x1, xzr, #0x1
102855260:	mov	x2, x1
102855264:	ldur	x29, [sp, #-0x8]
102855268:	ldr	x30, [sp], #0x50
10285526c:	ret
102855270:	bl	0x1000876c0
102855274:	str	x0, [sp, #0x30]
102855278:	ldr	x0, [sp, #0x58]
10285527c:	ldr	x0, [x0, #0x18]
102855280:	mov	x1, x0
102855284:	ldr	x0, [sp, #0x60]
102855288:	blr	x1
10285528c:	bl	0x100086fc0
102855290:	str	x0, [sp, #0x40]
102855294:	adrp	x0, 22797 ; 0x108162000
102855298:	add	x0, x0, #0xe40
10285529c:	ldr	x1, [sp, #0x30]
1028552a0:	adrp	x2, 2695 ; 0x1032dc000
1028552a4:	add	x2, x2, #0x3d6
1028552a8:	mov	x3, #0x5
1028552ac:	bl	0x10000ad40
1028552b0:	adrp	x1, 23463 ; 0x1083fc000
1028552b4:	add	x1, x1, #0xdc8
1028552b8:	str	x1, [x0]
1028552bc:	adrp	x27, 39517 ; 0x10c2b2000
1028552c0:	ldr	w1, [x27, #0x360]
1028552c4:	cbnz	w1, 0x1028552d0
1028552c8:	ldr	x4, [sp, #0x40]
1028552cc:	b	0x1028552e0
1028552d0:	ldr	x3, [x0, #0x8]
1028552d4:	bl	0x100091de0
1028552d8:	ldr	x4, [sp, #0x40]
1028552dc:	stp	x4, x3, [x25]
1028552e0:	str	x4, [x0, #0x8]
1028552e4:	orr	x0, xzr, #0x8
1028552e8:	adrp	x1, 23551 ; 0x108454000
1028552ec:	add	x1, x1, #0x3a8
1028552f0:	orr	x2, xzr, #0x1
1028552f4:	bl	0x100021ac0
1028552f8:	adrp	x27, 39517 ; 0x10c2b2000
1028552fc:	ldr	w3, [x27, #0x360]
102855300:	cbnz	w3, 0x10285530c
102855304:	ldr	x3, [sp, #0x30]
102855308:	b	0x102855318
10285530c:	bl	0x100091dd0
102855310:	ldr	x3, [sp, #0x30]
102855314:	str	x3, [x25]
102855318:	str	x3, [x0]
10285531c:	orr	x1, xzr, #0x1
102855320:	mov	x2, x1
102855324:	ldur	x29, [sp, #-0x8]
102855328:	ldr	x30, [sp], #0x50
10285532c:	ret
102855330:	stp	x0, x1, [sp, #0x8]
102855334:	mov	x3, x30
102855338:	bl	0x10008fe50
10285533c:	ldp	x0, x1, [sp, #0x8]
102855340:	b	0x1028551a0
102855344:	udf	#0x0
102855348:	udf	#0x0
10285534c:	udf	#0x0

# ====== 0x102855350  google3/third_party/jetski/enterprise/enterprise.opArgs ======
102855350:	ldr	x16, [x28, #0x10]
102855354:	sub	x17, sp, #0x40
102855358:	cmp	x17, x16
10285535c:	b.ls	0x102855550
102855360:	str	x30, [sp, #-0xc0]!
102855364:	stur	x29, [sp, #-0x8]
102855368:	sub	x29, sp, #0x8
10285536c:	str	x0, [sp, #0xc8]
102855370:	bl	0x1000876c0
102855374:	ldr	x1, [sp, #0xc8]
102855378:	cbz	x1, 0x10285538c
10285537c:	ldr	x4, [x1, #0x10]
102855380:	cbz	x4, 0x10285538c
102855384:	ldp	x4, x5, [x4]
102855388:	b	0x102855394
10285538c:	mov	x5, xzr
102855390:	mov	x4, xzr
102855394:	str	x0, [sp, #0x90]
102855398:	str	x4, [sp, #0x80]
10285539c:	str	x5, [sp, #0x58]
1028553a0:	mov	x1, xzr
1028553a4:	b	0x1028553bc
1028553a8:	str	x5, [x0, #0x8]
1028553ac:	ldr	x6, [sp, #0x70]
1028553b0:	add	x1, x6, #0x1
1028553b4:	ldr	x4, [sp, #0x80]
1028553b8:	ldr	x5, [sp, #0x58]
1028553bc:	cmp	x5, x1
1028553c0:	b.le	0x10285545c
1028553c4:	ldr	x2, [x4, x1, lsl #3]
1028553c8:	cbz	x2, 0x1028553e8
1028553cc:	ldr	x3, [x2, #0x10]
1028553d0:	cbz	x3, 0x1028553dc
1028553d4:	ldp	x3, x6, [x3]
1028553d8:	b	0x1028553f0
1028553dc:	mov	x6, xzr
1028553e0:	mov	x3, xzr
1028553e4:	b	0x1028553f0
1028553e8:	mov	x6, xzr
1028553ec:	mov	x3, xzr
1028553f0:	stp	x1, x3, [sp, #0x70]
1028553f4:	str	x6, [sp, #0x50]
1028553f8:	cbz	x2, 0x102855404
1028553fc:	ldr	x0, [x2, #0x18]
102855400:	b	0x102855408
102855404:	mov	x0, xzr
102855408:	bl	0x102855570
10285540c:	str	x0, [sp, #0x68]
102855410:	str	x1, [sp, #0x98]
102855414:	adrp	x0, 22797 ; 0x108162000
102855418:	add	x0, x0, #0xe40
10285541c:	ldr	x1, [sp, #0x90]
102855420:	ldr	x2, [sp, #0x78]
102855424:	ldr	x3, [sp, #0x50]
102855428:	bl	0x10000ad40
10285542c:	ldr	x1, [sp, #0x68]
102855430:	str	x1, [x0]
102855434:	adrp	x27, 39517 ; 0x10c2b2000
102855438:	ldr	w1, [x27, #0x360]
10285543c:	cbnz	w1, 0x102855448
102855440:	ldr	x5, [sp, #0x98]
102855444:	b	0x1028553a8
102855448:	ldr	x4, [x0, #0x8]
10285544c:	bl	0x100091de0
102855450:	ldr	x5, [sp, #0x98]
102855454:	stp	x5, x4, [x25]
102855458:	b	0x1028553a8
10285545c:	adrp	x0, 22797 ; 0x108162000
102855460:	add	x0, x0, #0xe40
102855464:	ldr	x1, [sp, #0x90]
102855468:	adrp	x2, 2684 ; 0x1032d1000
10285546c:	add	x2, x2, #0xff7
102855470:	orr	x3, xzr, #0x4
102855474:	bl	0x10000a840
102855478:	ldp	x4, x5, [x0]
10285547c:	adrp	x6, 23463 ; 0x1083fc000
102855480:	add	x6, x6, #0xdc8
102855484:	cmp	x4, x6
102855488:	b.ne	0x102855494
10285548c:	ldp	x3, x4, [x5]
102855490:	b	0x10285549c
102855494:	mov	x4, xzr
102855498:	mov	x3, xzr
10285549c:	b.ne	0x102855540
1028554a0:	ldr	x0, [sp, #0x90]
1028554a4:	cbz	x0, 0x1028554b0
1028554a8:	ldr	x5, [x0]
1028554ac:	b	0x1028554b4
1028554b0:	mov	x5, xzr
1028554b4:	cmp	x5, #0x1
1028554b8:	b.ne	0x102855544
1028554bc:	str	x3, [sp, #0x88]
1028554c0:	str	x4, [sp, #0x60]
1028554c4:	orr	x0, xzr, #0x8
1028554c8:	adrp	x1, 22797 ; 0x108162000
1028554cc:	add	x1, x1, #0xe40
1028554d0:	orr	x2, xzr, #0x1
1028554d4:	bl	0x100021ac0
1028554d8:	str	x0, [sp, #0xb0]
1028554dc:	mov	x0, xzr
1028554e0:	ldr	x1, [sp, #0x88]
1028554e4:	ldr	x2, [sp, #0x60]
1028554e8:	bl	0x10006c490
1028554ec:	adrp	x3, 26338 ; 0x108f37000
1028554f0:	add	x3, x3, #0xd08
1028554f4:	adrp	x4, 39294 ; 0x10c1d3000
1028554f8:	add	x4, x4, #0x7e0
1028554fc:	stp	x3, x4, [sp, #0xa0]
102855500:	adrp	x3, 21874 ; 0x107dc7000
102855504:	add	x3, x3, #0xe0
102855508:	ldr	x4, [sp, #0xb0]
10285550c:	add	x5, sp, #0xa0
102855510:	orr	x6, xzr, #0x1
102855514:	mov	x7, x6
102855518:	bl	0x10021d2d0
10285551c:	cbnz	x0, 0x10285552c
102855520:	ldr	x1, [sp, #0xb0]
102855524:	ldr	x0, [x1]
102855528:	cbnz	x0, 0x102855534
10285552c:	ldr	x0, [sp, #0x90]
102855530:	b	0x102855544
102855534:	ldur	x29, [sp, #-0x8]
102855538:	ldr	x30, [sp], #0xc0
10285553c:	ret
102855540:	ldr	x0, [sp, #0x90]
102855544:	ldur	x29, [sp, #-0x8]
102855548:	ldr	x30, [sp], #0xc0
10285554c:	ret
102855550:	str	x0, [sp, #0x8]
102855554:	mov	x3, x30
102855558:	bl	0x10008fe50
10285555c:	ldr	x0, [sp, #0x8]
102855560:	b	0x102855350
102855564:	udf	#0x0
102855568:	udf	#0x0
10285556c:	udf	#0x0

# ====== 0x102855570  google3/third_party/jetski/enterprise/enterprise.plainValue ======
102855570:	ldr	x16, [x28, #0x10]
102855574:	sub	x17, sp, #0x40
102855578:	cmp	x17, x16
10285557c:	b.ls	0x1028558e0
102855580:	str	x30, [sp, #-0xc0]!
102855584:	stur	x29, [sp, #-0x8]
102855588:	sub	x29, sp, #0x8
10285558c:	nop
102855590:	cbz	x0, 0x1028555c8
102855594:	ldp	x3, x4, [x0, #0x10]
102855598:	adrp	x5, 26363 ; 0x108f50000
10285559c:	add	x5, x5, #0x5e8
1028555a0:	cmp	x3, x5
1028555a4:	b.ne	0x1028555c8
1028555a8:	ldp	x0, x1, [x4]
1028555ac:	bl	0x100086fc0
1028555b0:	mov	x1, x0
1028555b4:	adrp	x0, 23463 ; 0x1083fc000
1028555b8:	add	x0, x0, #0xdc8
1028555bc:	ldur	x29, [sp, #-0x8]
1028555c0:	ldr	x30, [sp], #0xc0
1028555c4:	ret
1028555c8:	nop
1028555cc:	cbz	x0, 0x102855608
1028555d0:	ldp	x3, x4, [x0, #0x10]
1028555d4:	adrp	x5, 26363 ; 0x108f50000
1028555d8:	add	x5, x5, #0x608
1028555dc:	cmp	x3, x5
1028555e0:	b.ne	0x102855608
1028555e4:	ldr	d0, [x4]
1028555e8:	fmov	x0, d0
1028555ec:	bl	0x100086f50
1028555f0:	mov	x1, x0
1028555f4:	adrp	x0, 23464 ; 0x1083fd000
1028555f8:	add	x0, x0, #0x188
1028555fc:	ldur	x29, [sp, #-0x8]
102855600:	ldr	x30, [sp], #0xc0
102855604:	ret
102855608:	nop
10285560c:	cbz	x0, 0x102855648
102855610:	ldp	x3, x4, [x0, #0x10]
102855614:	adrp	x5, 26363 ; 0x108f50000
102855618:	add	x5, x5, #0x628
10285561c:	cmp	x3, x5
102855620:	b.ne	0x102855648
102855624:	ldrb	w2, [x4]
102855628:	adrp	x3, 5260 ; 0x103ce1000
10285562c:	add	x3, x3, #0x740
102855630:	add	x1, x3, x2, lsl #3
102855634:	adrp	x0, 23464 ; 0x1083fd000
102855638:	add	x0, x0, #0x1c8
10285563c:	ldur	x29, [sp, #-0x8]
102855640:	ldr	x30, [sp], #0xc0
102855644:	ret
102855648:	nop
10285564c:	cbz	x0, 0x1028556c4
102855650:	ldr	x3, [x0, #0x10]
102855654:	adrp	x4, 26363 ; 0x108f50000
102855658:	add	x4, x4, #0x648
10285565c:	cmp	x3, x4
102855660:	b.ne	0x1028556c4
102855664:	str	x0, [sp, #0xc8]
102855668:	bl	0x1000876c0
10285566c:	ldr	x1, [sp, #0xc8]
102855670:	ldp	x1, x2, [x1, #0x10]
102855674:	adrp	x3, 26363 ; 0x108f50000
102855678:	add	x3, x3, #0x648
10285567c:	cmp	x1, x3
102855680:	b.eq	0x102855688
102855684:	mov	x2, xzr
102855688:	b.ne	0x102855694
10285568c:	ldr	x2, [x2]
102855690:	b	0x102855698
102855694:	mov	x2, xzr
102855698:	cbz	x2, 0x1028556ac
10285569c:	ldr	x2, [x2, #0x10]
1028556a0:	cbz	x2, 0x1028556ac
1028556a4:	ldp	x2, x3, [x2]
1028556a8:	b	0x1028556b4
1028556ac:	mov	x3, xzr
1028556b0:	mov	x2, xzr
1028556b4:	str	x3, [sp, #0x60]
1028556b8:	stp	x2, x0, [sp, #0x98]
1028556bc:	mov	x1, xzr
1028556c0:	b	0x102855824
1028556c4:	nop
1028556c8:	cbz	x0, 0x10285571c
1028556cc:	ldp	x3, x4, [x0, #0x10]
1028556d0:	adrp	x5, 26363 ; 0x108f50000
1028556d4:	add	x5, x5, #0x668
1028556d8:	cmp	x3, x5
1028556dc:	b.ne	0x10285571c
1028556e0:	ldr	x3, [x4]
1028556e4:	cbz	x3, 0x1028556f8
1028556e8:	ldr	x3, [x3, #0x10]
1028556ec:	cbz	x3, 0x1028556f8
1028556f0:	ldp	x3, x4, [x3]
1028556f4:	b	0x102855700
1028556f8:	mov	x4, xzr
1028556fc:	mov	x3, xzr
102855700:	str	x4, [sp, #0x50]
102855704:	str	x3, [sp, #0x88]
102855708:	mov	x0, xzr
10285570c:	mov	x1, xzr
102855710:	mov	x2, xzr
102855714:	mov	x5, xzr
102855718:	b	0x102855750
10285571c:	mov	x0, xzr
102855720:	mov	x1, xzr
102855724:	ldur	x29, [sp, #-0x8]
102855728:	ldr	x30, [sp], #0xc0
10285572c:	ret
102855730:	str	x1, [x5, #0x8]
102855734:	ldr	x6, [sp, #0x80]
102855738:	add	x0, x6, #0x1
10285573c:	mov	x1, x3
102855740:	mov	x5, x2
102855744:	ldr	x3, [sp, #0x88]
102855748:	mov	x2, x4
10285574c:	ldr	x4, [sp, #0x50]
102855750:	cmp	x0, x4
102855754:	b.ge	0x1028557e8
102855758:	stp	x5, x1, [sp, #0x68]
10285575c:	str	x2, [sp, #0xa8]
102855760:	str	x0, [sp, #0x80]
102855764:	ldr	x0, [x3, x0, lsl #3]
102855768:	bl	0x102855570
10285576c:	ldr	x2, [sp, #0x68]
102855770:	add	x2, x2, #0x1
102855774:	ldr	x3, [sp, #0x70]
102855778:	cmp	x3, x2
10285577c:	b.lo	0x102855788
102855780:	ldr	x4, [sp, #0xa8]
102855784:	b	0x1028557c0
102855788:	str	x1, [sp, #0xb0]
10285578c:	str	x0, [sp, #0x78]
102855790:	ldr	x0, [sp, #0xa8]
102855794:	mov	x1, x2
102855798:	mov	x2, x3
10285579c:	orr	x3, xzr, #0x1
1028557a0:	adrp	x4, 23645 ; 0x1084b2000
1028557a4:	add	x4, x4, #0x178
1028557a8:	bl	0x10008c680
1028557ac:	mov	x4, x0
1028557b0:	mov	x3, x2
1028557b4:	ldr	x0, [sp, #0x78]
1028557b8:	mov	x2, x1
1028557bc:	ldr	x1, [sp, #0xb0]
1028557c0:	sub	x5, x2, #0x1
1028557c4:	add	x5, x4, x5, lsl #4
1028557c8:	str	x0, [x5]
1028557cc:	adrp	x27, 39517 ; 0x10c2b2000
1028557d0:	ldr	w0, [x27, #0x360]
1028557d4:	cbz	w0, 0x102855730
1028557d8:	ldr	x0, [x5, #0x8]
1028557dc:	bl	0x100091de0
1028557e0:	stp	x1, x0, [x25]
1028557e4:	b	0x102855730
1028557e8:	mov	x0, x2
1028557ec:	mov	x2, x1
1028557f0:	mov	x1, x5
1028557f4:	bl	0x100087060
1028557f8:	mov	x1, x0
1028557fc:	adrp	x0, 22405 ; 0x107fda000
102855800:	add	x0, x0, #0x738
102855804:	ldur	x29, [sp, #-0x8]
102855808:	ldr	x30, [sp], #0xc0
10285580c:	ret
102855810:	str	x3, [x0, #0x8]
102855814:	ldr	x4, [sp, #0x80]
102855818:	add	x1, x4, #0x1
10285581c:	ldr	x2, [sp, #0x98]
102855820:	ldr	x3, [sp, #0x60]
102855824:	cmp	x1, x3
102855828:	b.ge	0x1028558c8
10285582c:	ldr	x4, [x2, x1, lsl #3]
102855830:	cbz	x4, 0x102855850
102855834:	ldr	x5, [x4, #0x10]
102855838:	cbz	x5, 0x102855844
10285583c:	ldp	x5, x6, [x5]
102855840:	b	0x102855858
102855844:	mov	x6, xzr
102855848:	mov	x5, xzr
10285584c:	b	0x102855858
102855850:	mov	x6, xzr
102855854:	mov	x5, xzr
102855858:	str	x6, [sp, #0x58]
10285585c:	str	x5, [sp, #0x90]
102855860:	str	x1, [sp, #0x80]
102855864:	cbz	x4, 0x102855870
102855868:	ldr	x0, [x4, #0x18]
10285586c:	b	0x102855874
102855870:	mov	x0, xzr
102855874:	bl	0x102855570
102855878:	str	x0, [sp, #0x78]
10285587c:	str	x1, [sp, #0xb0]
102855880:	adrp	x0, 22797 ; 0x108162000
102855884:	add	x0, x0, #0xe40
102855888:	ldr	x1, [sp, #0xa0]
10285588c:	ldr	x2, [sp, #0x90]
102855890:	ldr	x3, [sp, #0x58]
102855894:	bl	0x10000ad40
102855898:	ldr	x1, [sp, #0x78]
10285589c:	str	x1, [x0]
1028558a0:	adrp	x27, 39517 ; 0x10c2b2000
1028558a4:	ldr	w1, [x27, #0x360]
1028558a8:	cbnz	w1, 0x1028558b4
1028558ac:	ldr	x3, [sp, #0xb0]
1028558b0:	b	0x102855810
1028558b4:	ldr	x2, [x0, #0x8]
1028558b8:	bl	0x100091de0
1028558bc:	ldr	x3, [sp, #0xb0]
1028558c0:	stp	x3, x2, [x25]
1028558c4:	b	0x102855810
1028558c8:	adrp	x0, 22797 ; 0x108162000
1028558cc:	add	x0, x0, #0xe40
1028558d0:	ldr	x1, [sp, #0xa0]
1028558d4:	ldur	x29, [sp, #-0x8]
1028558d8:	ldr	x30, [sp], #0xc0
1028558dc:	ret
1028558e0:	str	x0, [sp, #0x8]
1028558e4:	mov	x3, x30
1028558e8:	bl	0x10008fe50
1028558ec:	ldr	x0, [sp, #0x8]
1028558f0:	b	0x102855570
1028558f4:	udf	#0x0
1028558f8:	udf	#0x0
1028558fc:	udf	#0x0

# ====== 0x102855900  google3/third_party/jetski/enterprise/enterprise.toolResultStep ======
102855900:	ldr	x16, [x28, #0x10]
102855904:	sub	x17, sp, #0x110
102855908:	cmp	x17, x16
10285590c:	b.ls	0x102855bc4
102855910:	sub	x20, sp, #0x190
102855914:	stp	x29, x30, [x20, #-0x8]
102855918:	mov	sp, x20
10285591c:	sub	x29, sp, #0x8
102855920:	stp	x2, x3, [sp, #0x1a8]
102855924:	stp	x0, x1, [sp, #0x198]
102855928:	nop
10285592c:	adrp	x5, 26338 ; 0x108f37000
102855930:	add	x5, x5, #0xd08
102855934:	adrp	x6, 39294 ; 0x10c1d3000
102855938:	add	x6, x6, #0x7e0
10285593c:	stp	x5, x6, [sp, #0x160]
102855940:	adrp	x0, 22797 ; 0x108162000
102855944:	add	x0, x0, #0xe40
102855948:	mov	x1, x4
10285594c:	add	x2, sp, #0x160
102855950:	orr	x3, xzr, #0x1
102855954:	mov	x4, x3
102855958:	bl	0x10021ca70
10285595c:	cbz	x3, 0x102855a0c
102855960:	str	x4, [sp, #0xf0]
102855964:	str	x3, [sp, #0xe0]
102855968:	bl	0x1000876c0
10285596c:	str	x0, [sp, #0x108]
102855970:	ldr	x0, [sp, #0xe0]
102855974:	ldr	x0, [x0, #0x18]
102855978:	mov	x1, x0
10285597c:	ldr	x0, [sp, #0xf0]
102855980:	blr	x1
102855984:	bl	0x100086fc0
102855988:	str	x0, [sp, #0x100]
10285598c:	adrp	x0, 22797 ; 0x108162000
102855990:	add	x0, x0, #0xe40
102855994:	ldr	x1, [sp, #0x108]
102855998:	adrp	x2, 2695 ; 0x1032dc000
10285599c:	add	x2, x2, #0x3d6
1028559a0:	mov	x3, #0x5
1028559a4:	bl	0x10000ad40
1028559a8:	adrp	x1, 23463 ; 0x1083fc000
1028559ac:	add	x1, x1, #0xdc8
1028559b0:	str	x1, [x0]
1028559b4:	adrp	x27, 39517 ; 0x10c2b2000
1028559b8:	ldr	w1, [x27, #0x360]
1028559bc:	cbnz	w1, 0x1028559c8
1028559c0:	ldr	x6, [sp, #0x100]
1028559c4:	b	0x1028559d8
1028559c8:	ldr	x5, [x0, #0x8]
1028559cc:	bl	0x100091de0
1028559d0:	ldr	x6, [sp, #0x100]
1028559d4:	stp	x6, x5, [x25]
1028559d8:	str	x6, [x0, #0x8]
1028559dc:	adrp	x5, 26338 ; 0x108f37000
1028559e0:	add	x5, x5, #0xd08
1028559e4:	adrp	x6, 39294 ; 0x10c1d3000
1028559e8:	add	x6, x6, #0x7e0
1028559ec:	stp	x5, x6, [sp, #0x160]
1028559f0:	adrp	x0, 22797 ; 0x108162000
1028559f4:	add	x0, x0, #0xe40
1028559f8:	ldr	x1, [sp, #0x108]
1028559fc:	add	x2, sp, #0x160
102855a00:	orr	x3, xzr, #0x1
102855a04:	mov	x4, x3
102855a08:	bl	0x10021ca70
102855a0c:	str	x1, [sp, #0xe8]
102855a10:	str	x0, [sp, #0xf8]
102855a14:	orr	x0, xzr, #0x10
102855a18:	adrp	x1, 23463 ; 0x1083fc000
102855a1c:	add	x1, x1, #0xdc8
102855a20:	orr	x2, xzr, #0x1
102855a24:	bl	0x100021d10
102855a28:	ldr	x3, [sp, #0x1a0]
102855a2c:	str	x3, [x0, #0x8]
102855a30:	adrp	x27, 39517 ; 0x10c2b2000
102855a34:	ldr	w3, [x27, #0x360]
102855a38:	cbnz	w3, 0x102855a44
102855a3c:	ldr	x3, [sp, #0x198]
102855a40:	b	0x102855a50
102855a44:	bl	0x100091dd0
102855a48:	ldr	x3, [sp, #0x198]
102855a4c:	str	x3, [x25]
102855a50:	str	x0, [sp, #0x180]
102855a54:	str	x3, [x0]
102855a58:	orr	x0, xzr, #0x10
102855a5c:	adrp	x1, 23463 ; 0x1083fc000
102855a60:	add	x1, x1, #0xdc8
102855a64:	orr	x2, xzr, #0x1
102855a68:	bl	0x100021d10
102855a6c:	ldr	x3, [sp, #0x1b0]
102855a70:	str	x3, [x0, #0x8]
102855a74:	adrp	x27, 39517 ; 0x10c2b2000
102855a78:	ldr	w3, [x27, #0x360]
102855a7c:	cbnz	w3, 0x102855a88
102855a80:	ldr	x3, [sp, #0x1a8]
102855a84:	b	0x102855a94
102855a88:	bl	0x100091dd0
102855a8c:	ldr	x3, [sp, #0x1a8]
102855a90:	str	x3, [x25]
102855a94:	str	x0, [sp, #0x178]
102855a98:	str	x3, [x0]
102855a9c:	orr	x0, xzr, #0x10
102855aa0:	adrp	x1, 23463 ; 0x1083fc000
102855aa4:	add	x1, x1, #0xdc8
102855aa8:	orr	x2, xzr, #0x1
102855aac:	bl	0x100021d10
102855ab0:	str	x0, [sp, #0x170]
102855ab4:	mov	x0, xzr
102855ab8:	ldr	x1, [sp, #0xf8]
102855abc:	ldr	x2, [sp, #0xe8]
102855ac0:	bl	0x10006c2e0
102855ac4:	ldr	x2, [sp, #0x170]
102855ac8:	str	x1, [x2, #0x8]
102855acc:	adrp	x27, 39517 ; 0x10c2b2000
102855ad0:	ldr	w3, [x27, #0x360]
102855ad4:	cbz	w3, 0x102855ae4
102855ad8:	ldr	x10, [x2]
102855adc:	bl	0x100091de0
102855ae0:	stp	x0, x10, [x25]
102855ae4:	str	x0, [x2]
102855ae8:	add	x10, sp, #0x110
102855aec:	stp	xzr, xzr, [x10]
102855af0:	stp	xzr, xzr, [x10, #0x10]
102855af4:	stp	xzr, xzr, [x10, #0x20]
102855af8:	stp	xzr, xzr, [x10, #0x30]
102855afc:	stp	xzr, xzr, [x10, #0x40]
102855b00:	ldp	x0, x1, [sp, #0x110]
102855b04:	ldp	x3, x4, [sp, #0x128]
102855b08:	ldp	x5, x6, [sp, #0x138]
102855b0c:	ldp	x7, x8, [sp, #0x148]
102855b10:	ldr	x9, [sp, #0x158]
102855b14:	str	x2, [sp, #0x120]
102855b18:	bl	0x1005e5000
102855b1c:	add	x10, sp, #0x110
102855b20:	stp	xzr, xzr, [x10]
102855b24:	stp	xzr, xzr, [x10, #0x10]
102855b28:	stp	xzr, xzr, [x10, #0x20]
102855b2c:	ldr	x1, [sp, #0x118]
102855b30:	ldr	x3, [sp, #0x128]
102855b34:	ldr	x10, [sp, #0x178]
102855b38:	str	x10, [sp, #0x110]
102855b3c:	str	x0, [sp, #0x120]
102855b40:	mov	x2, x0
102855b44:	mov	x4, xzr
102855b48:	mov	x5, xzr
102855b4c:	mov	x0, x10
102855b50:	bl	0x100604830
102855b54:	add	x10, sp, #0x8
102855b58:	orr	x11, xzr, #0x3
102855b5c:	stp	xzr, xzr, [x10], #0x10
102855b60:	stp	xzr, xzr, [x10], #0x10
102855b64:	stp	xzr, xzr, [x10], #0x10
102855b68:	stp	xzr, xzr, [x10], #0x10
102855b6c:	sub	x11, x11, #0x1
102855b70:	cbnz	x11, 0x102855b5c
102855b74:	stp	xzr, xzr, [x10]
102855b78:	str	xzr, [x10, #0x10]
102855b7c:	ldr	x10, [sp, #0x180]
102855b80:	str	x10, [sp, #0x8]
102855b84:	str	x0, [sp, #0x40]
102855b88:	bl	0x100602450
102855b8c:	add	x10, sp, #0x8
102855b90:	orr	x11, xzr, #0x3
102855b94:	stp	xzr, xzr, [x10], #0x10
102855b98:	stp	xzr, xzr, [x10], #0x10
102855b9c:	stp	xzr, xzr, [x10], #0x10
102855ba0:	stp	xzr, xzr, [x10], #0x10
102855ba4:	sub	x11, x11, #0x1
102855ba8:	cbnz	x11, 0x102855b94
102855bac:	str	xzr, [x10]
102855bb0:	str	x0, [sp, #0x28]
102855bb4:	bl	0x1005ff810
102855bb8:	ldp	x29, x30, [sp, #-0x8]
102855bbc:	add	sp, sp, #0x190
102855bc0:	ret
102855bc4:	stp	x0, x1, [sp, #0x8]
102855bc8:	stp	x2, x3, [sp, #0x18]
102855bcc:	str	x4, [sp, #0x28]
102855bd0:	mov	x3, x30
102855bd4:	bl	0x10008fe50
102855bd8:	ldp	x0, x1, [sp, #0x8]
102855bdc:	ldp	x2, x3, [sp, #0x18]
102855be0:	ldr	x4, [sp, #0x28]
102855be4:	b	0x102855900
102855be8:	udf	#0x0
102855bec:	udf	#0x0

# ====== 0x102855bf0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).projectID ======
102855bf0:	ldr	x16, [x28, #0x10]
102855bf4:	cmp	sp, x16
102855bf8:	b.ls	0x102855cc4
102855bfc:	str	x30, [sp, #-0x60]!
102855c00:	stur	x29, [sp, #-0x8]
102855c04:	sub	x29, sp, #0x8
102855c08:	str	xzr, [sp, #0x50]
102855c0c:	strb	wzr, [sp, #0x2f]
102855c10:	stp	xzr, xzr, [sp, #0x30]
102855c14:	ldrsb	x27, [x0]
102855c18:	add	x3, x0, #0xe8
102855c1c:	adrp	x27, 39513 ; 0x10c2ae000
102855c20:	ldrb	w4, [x27, #0x78e]
102855c24:	tbz	w4, #0x0, 0x102855c38
102855c28:	orr	x4, xzr, #0x1
102855c30:	add	x5, x5, x4
102855c34:	b	0x102855c4c
102855c38:	orr	x4, xzr, #0x1
102855c3c:	ldaxr	w5, [x3]
102855c40:	add	x5, x5, x4
102855c44:	stlxr	w27, w5, [x3]
102855c48:	cbnz	x27, 0x102855c3c
102855c4c:	tbz	w5, #0x1f, 0x102855c68
102855c50:	str	x0, [sp, #0x68]
102855c54:	add	x0, x0, #0xe4
102855c58:	mov	x1, xzr
102855c5c:	mov	x2, xzr
102855c60:	bl	0x10008b640
102855c64:	ldr	x0, [sp, #0x68]
102855c68:	add	x1, x0, #0xd8
102855c6c:	adrp	x2, 6 ; 0x10285b000
102855c70:	add	x2, x2, #0x840
102855c74:	stp	x2, x1, [sp, #0x40]
102855c78:	add	x1, sp, #0x40
102855c7c:	str	x1, [sp, #0x50]
102855c80:	orr	x1, xzr, #0x1
102855c84:	strb	w1, [sp, #0x2f]
102855c88:	ldp	x0, x1, [x0, #0x118]
102855c8c:	stp	x0, x1, [sp, #0x30]
102855c90:	strb	wzr, [sp, #0x2f]
102855c94:	ldr	x26, [sp, #0x50]
102855c98:	ldr	x0, [x26]
102855c9c:	blr	x0
102855ca0:	ldp	x0, x1, [sp, #0x30]
102855ca4:	ldur	x29, [sp, #-0x8]
102855ca8:	ldr	x30, [sp], #0x60
102855cac:	ret
102855cb0:	bl	0x10004cdc0
102855cb4:	ldp	x0, x1, [sp, #0x30]
102855cb8:	ldur	x29, [sp, #-0x8]
102855cbc:	ldr	x30, [sp], #0x60
102855cc0:	ret
102855cc4:	str	x0, [sp, #0x8]
102855cc8:	mov	x3, x30
102855ccc:	bl	0x10008fe50
102855cd0:	ldr	x0, [sp, #0x8]
102855cd4:	b	0x102855bf0
102855cd8:	udf	#0x0
102855cdc:	udf	#0x0

# ====== 0x102855ce0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ReadProject ======
102855ce0:	ldr	x16, [x28, #0x10]
102855ce4:	sub	x17, sp, #0x20
102855ce8:	cmp	x17, x16
102855cec:	b.ls	0x102855ebc
102855cf0:	str	x30, [sp, #-0xa0]!
102855cf4:	stur	x29, [sp, #-0x8]
102855cf8:	sub	x29, sp, #0x8
102855cfc:	stp	x1, x2, [sp, #0xb0]
102855d00:	str	x0, [sp, #0xa8]
102855d04:	str	x3, [sp, #0xc0]
102855d08:	bl	0x10284d1b0
102855d0c:	cbnz	x0, 0x102855ea4
102855d10:	ldr	x0, [sp, #0xc0]
102855d14:	cbz	x0, 0x102855d20
102855d18:	ldp	x1, x2, [x0, #0x8]
102855d1c:	b	0x102855d28
102855d20:	mov	x2, xzr
102855d24:	mov	x1, xzr
102855d28:	str	x2, [sp, #0x38]
102855d2c:	str	x1, [sp, #0x48]
102855d30:	ldr	x0, [sp, #0xa8]
102855d34:	bl	0x102855bf0
102855d38:	ldr	x2, [sp, #0x38]
102855d3c:	cmp	x1, x2
102855d40:	b.ne	0x102855d54
102855d44:	mov	x1, x0
102855d48:	ldr	x0, [sp, #0x48]
102855d4c:	bl	0x10000c320
102855d50:	tbnz	w0, #0x0, 0x102855dcc
102855d54:	str	xzr, [sp, #0x70]
102855d58:	orr	x2, xzr, #0x1
102855d5c:	strb	w2, [sp, #0x78]
102855d60:	stp	xzr, xzr, [sp, #0x80]
102855d64:	orr	x0, xzr, #0x38
102855d68:	adrp	x1, 25482 ; 0x108bdf000
102855d6c:	add	x1, x1, #0xe0
102855d70:	bl	0x100022b20
102855d74:	ldr	x3, [sp, #0x70]
102855d78:	adrp	x27, 39517 ; 0x10c2b2000
102855d7c:	ldr	w4, [x27, #0x360]
102855d80:	cbz	w4, 0x102855d8c
102855d84:	bl	0x100091dd0
102855d88:	str	x3, [x25]
102855d8c:	str	x3, [x0, #0x8]
102855d90:	ldrb	w3, [sp, #0x78]
102855d94:	strb	w3, [x0, #0x10]
102855d98:	ldp	x3, x4, [sp, #0x80]
102855d9c:	str	x4, [x0, #0x20]
102855da0:	adrp	x27, 39517 ; 0x10c2b2000
102855da4:	ldr	w4, [x27, #0x360]
102855da8:	cbz	w4, 0x102855db4
102855dac:	bl	0x100091dd0
102855db0:	str	x3, [x25]
102855db4:	str	x3, [x0, #0x18]
102855db8:	mov	x1, xzr
102855dbc:	mov	x2, xzr
102855dc0:	ldur	x29, [sp, #-0x8]
102855dc4:	ldr	x30, [sp], #0xa0
102855dc8:	ret
102855dcc:	ldr	x0, [sp, #0xa8]
102855dd0:	bl	0x102855bf0
102855dd4:	str	x1, [sp, #0x40]
102855dd8:	str	x0, [sp, #0x90]
102855ddc:	adrp	x0, 26068 ; 0x108e29000
102855de0:	add	x0, x0, #0x288
102855de4:	bl	0x100021410
102855de8:	ldr	x1, [sp, #0x40]
102855dec:	str	x1, [x0, #0x10]
102855df0:	adrp	x27, 39517 ; 0x10c2b2000
102855df4:	ldr	w1, [x27, #0x360]
102855df8:	cbnz	w1, 0x102855e04
102855dfc:	ldr	x3, [sp, #0x90]
102855e00:	b	0x102855e10
102855e04:	bl	0x100091dd0
102855e08:	ldr	x3, [sp, #0x90]
102855e0c:	str	x3, [x25]
102855e10:	str	x3, [x0, #0x8]
102855e14:	adrp	x3, 2950 ; 0x1033db000
102855e18:	add	x3, x3, #0xb3c
102855e1c:	mov	x4, #0x11
102855e20:	stp	x3, x4, [x0, #0x18]
102855e24:	orr	x3, xzr, #0x3
102855e28:	str	w3, [x0, #0x68]
102855e2c:	str	x0, [sp, #0x50]
102855e30:	strb	wzr, [sp, #0x58]
102855e34:	stp	xzr, xzr, [sp, #0x60]
102855e38:	orr	x0, xzr, #0x38
102855e3c:	adrp	x1, 25482 ; 0x108bdf000
102855e40:	add	x1, x1, #0xe0
102855e44:	orr	x2, xzr, #0x1
102855e48:	bl	0x100022b20
102855e4c:	ldr	x3, [sp, #0x50]
102855e50:	adrp	x27, 39517 ; 0x10c2b2000
102855e54:	ldr	w4, [x27, #0x360]
102855e58:	cbz	w4, 0x102855e64
102855e5c:	bl	0x100091dd0
102855e60:	str	x3, [x25]
102855e64:	str	x3, [x0, #0x8]
102855e68:	ldrb	w3, [sp, #0x58]
102855e6c:	strb	w3, [x0, #0x10]
102855e70:	ldp	x3, x4, [sp, #0x60]
102855e74:	str	x4, [x0, #0x20]
102855e78:	adrp	x27, 39517 ; 0x10c2b2000
102855e7c:	ldr	w4, [x27, #0x360]
102855e80:	cbz	w4, 0x102855e8c
102855e84:	bl	0x100091dd0
102855e88:	str	x3, [x25]
102855e8c:	str	x3, [x0, #0x18]
102855e90:	mov	x1, xzr
102855e94:	mov	x2, xzr
102855e98:	ldur	x29, [sp, #-0x8]
102855e9c:	ldr	x30, [sp], #0xa0
102855ea0:	ret
102855ea4:	mov	x2, x1
102855ea8:	mov	x1, x0
102855eac:	mov	x0, xzr
102855eb0:	ldur	x29, [sp, #-0x8]
102855eb4:	ldr	x30, [sp], #0xa0
102855eb8:	ret
102855ebc:	stp	x0, x1, [sp, #0x8]
102855ec0:	stp	x2, x3, [sp, #0x18]
102855ec4:	mov	x3, x30
102855ec8:	bl	0x10008fe50
102855ecc:	ldp	x0, x1, [sp, #0x8]
102855ed0:	ldp	x2, x3, [sp, #0x18]
102855ed4:	b	0x102855ce0
102855ed8:	udf	#0x0
102855edc:	udf	#0x0

# ====== 0x102855ee0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ReadProjects ======
102855ee0:	ldr	x16, [x28, #0x10]
102855ee4:	sub	x17, sp, #0xf0
102855ee8:	cmp	x17, x16
102855eec:	b.ls	0x10285623c
102855ef0:	sub	x20, sp, #0x170
102855ef4:	stp	x29, x30, [x20, #-0x8]
102855ef8:	mov	sp, x20
102855efc:	sub	x29, sp, #0x8
102855f00:	stp	x1, x2, [sp, #0x180]
102855f04:	str	x0, [sp, #0x178]
102855f08:	str	x3, [sp, #0x190]
102855f0c:	bl	0x10284d1b0
102855f10:	cbnz	x0, 0x102855f5c
102855f14:	ldr	x0, [sp, #0x178]
102855f18:	bl	0x102855bf0
102855f1c:	ldr	x2, [sp, #0x190]
102855f20:	cbz	x2, 0x102855f2c
102855f24:	ldp	x5, x6, [x2, #0x8]
102855f28:	b	0x102855f34
102855f2c:	mov	x5, xzr
102855f30:	mov	x6, xzr
102855f34:	str	x0, [sp, #0xa8]
102855f38:	str	x1, [sp, #0x68]
102855f3c:	mov	x2, xzr
102855f40:	mov	x3, x0
102855f44:	mov	x0, xzr
102855f48:	mov	x7, xzr
102855f4c:	mov	x4, xzr
102855f50:	mov	x8, xzr
102855f54:	mov	x9, xzr
102855f58:	b	0x102855f7c
102855f5c:	mov	x2, x1
102855f60:	mov	x1, x0
102855f64:	mov	x0, xzr
102855f68:	ldp	x29, x30, [sp, #-0x8]
102855f6c:	add	sp, sp, #0x170
102855f70:	ret
102855f74:	add	x5, x5, #0x10
102855f78:	sub	x6, x6, #0x1
102855f7c:	cmp	x6, #0x0
102855f80:	b.le	0x102856154
102855f84:	str	x8, [sp, #0x70]
102855f88:	str	x6, [sp, #0x88]
102855f8c:	str	x2, [sp, #0x78]
102855f90:	str	x7, [sp, #0xb0]
102855f94:	str	x5, [sp, #0x110]
102855f98:	ldp	x10, x11, [x5]
102855f9c:	str	x11, [sp, #0x50]
102855fa0:	str	x10, [sp, #0x98]
102855fa4:	cmp	x1, x11
102855fa8:	b.ne	0x102855ff8
102855fac:	stp	x9, x4, [sp, #0x58]
102855fb0:	str	x0, [sp, #0xa0]
102855fb4:	mov	x0, x10
102855fb8:	mov	x1, x3
102855fbc:	mov	x2, x11
102855fc0:	bl	0x10000c320
102855fc4:	tbnz	w0, #0x0, 0x102856074
102855fc8:	ldr	x0, [sp, #0xa0]
102855fcc:	ldr	x1, [sp, #0x68]
102855fd0:	ldr	x2, [sp, #0x78]
102855fd4:	ldr	x3, [sp, #0xa8]
102855fd8:	ldr	x4, [sp, #0x60]
102855fdc:	ldr	x5, [sp, #0x110]
102855fe0:	ldr	x6, [sp, #0x88]
102855fe4:	ldr	x7, [sp, #0xb0]
102855fe8:	ldr	x8, [sp, #0x70]
102855fec:	ldr	x9, [sp, #0x58]
102855ff0:	ldr	x10, [sp, #0x98]
102855ff4:	ldr	x11, [sp, #0x50]
102855ff8:	add	x9, x9, #0x1
102855ffc:	cmp	x4, x9
102856000:	b.hs	0x102856048
102856004:	mov	x1, x9
102856008:	mov	x2, x4
10285600c:	orr	x3, xzr, #0x1
102856010:	adrp	x4, 23462 ; 0x1083fc000
102856014:	add	x4, x4, #0xdc8
102856018:	bl	0x10008c680
10285601c:	ldr	x3, [sp, #0xa8]
102856020:	ldr	x5, [sp, #0x110]
102856024:	ldr	x6, [sp, #0x88]
102856028:	ldr	x7, [sp, #0xb0]
10285602c:	ldr	x8, [sp, #0x70]
102856030:	ldr	x10, [sp, #0x98]
102856034:	ldr	x11, [sp, #0x50]
102856038:	mov	x9, x1
10285603c:	mov	x4, x2
102856040:	ldr	x1, [sp, #0x68]
102856044:	ldr	x2, [sp, #0x78]
102856048:	sub	x12, x9, #0x1
10285604c:	add	x12, x0, x12, lsl #4
102856050:	str	x11, [x12, #0x8]
102856054:	adrp	x27, 39516 ; 0x10c2b2000
102856058:	ldr	w11, [x27, #0x360]
10285605c:	cbz	w11, 0x10285606c
102856060:	ldr	x11, [x12]
102856064:	bl	0x100091de0
102856068:	stp	x10, x11, [x25]
10285606c:	str	x10, [x12]
102856070:	b	0x102855f74
102856074:	ldr	x0, [sp, #0x178]
102856078:	bl	0x102855bf0
10285607c:	str	x1, [sp, #0x80]
102856080:	str	x0, [sp, #0x108]
102856084:	adrp	x0, 26067 ; 0x108e29000
102856088:	add	x0, x0, #0x288
10285608c:	bl	0x100021410
102856090:	ldr	x1, [sp, #0x80]
102856094:	str	x1, [x0, #0x10]
102856098:	adrp	x27, 39516 ; 0x10c2b2000
10285609c:	ldr	w1, [x27, #0x360]
1028560a0:	cbnz	w1, 0x1028560ac
1028560a4:	ldr	x5, [sp, #0x108]
1028560a8:	b	0x1028560b8
1028560ac:	bl	0x100091dd0
1028560b0:	ldr	x5, [sp, #0x108]
1028560b4:	str	x5, [x25]
1028560b8:	str	x5, [x0, #0x8]
1028560bc:	ldr	x5, [sp, #0x70]
1028560c0:	add	x1, x5, #0x1
1028560c4:	adrp	x5, 2949 ; 0x1033db000
1028560c8:	add	x5, x5, #0xb3c
1028560cc:	mov	x6, #0x11
1028560d0:	stp	x5, x6, [x0, #0x18]
1028560d4:	orr	x5, xzr, #0x3
1028560d8:	str	w5, [x0, #0x68]
1028560dc:	ldr	x2, [sp, #0x78]
1028560e0:	cmp	x2, x1
1028560e4:	b.lo	0x1028560f0
1028560e8:	ldr	x3, [sp, #0xb0]
1028560ec:	b	0x102856110
1028560f0:	str	x0, [sp, #0x90]
1028560f4:	ldr	x0, [sp, #0xb0]
1028560f8:	orr	x3, xzr, #0x1
1028560fc:	adrp	x4, 22007 ; 0x107e4d000
102856100:	add	x4, x4, #0xf90
102856104:	bl	0x10008c680
102856108:	mov	x3, x0
10285610c:	ldr	x0, [sp, #0x90]
102856110:	sub	x5, x1, #0x1
102856114:	adrp	x27, 39516 ; 0x10c2b2000
102856118:	ldr	w6, [x27, #0x360]
10285611c:	cbz	w6, 0x10285612c
102856120:	ldr	x6, [x3, x5, lsl #3]
102856124:	bl	0x100091de0
102856128:	stp	x0, x6, [x25]
10285612c:	str	x0, [x3, x5, lsl #3]
102856130:	ldr	x5, [sp, #0x110]
102856134:	ldr	x6, [sp, #0x88]
102856138:	ldp	x9, x4, [sp, #0x58]
10285613c:	mov	x8, x1
102856140:	mov	x7, x3
102856144:	ldr	x0, [sp, #0xa0]
102856148:	ldr	x1, [sp, #0x68]
10285614c:	ldr	x3, [sp, #0xa8]
102856150:	b	0x102855f74
102856154:	add	x1, sp, #0x118
102856158:	stp	xzr, xzr, [x1]
10285615c:	stp	xzr, xzr, [x1, #0x10]
102856160:	stp	xzr, xzr, [x1, #0x20]
102856164:	stp	xzr, xzr, [x1, #0x30]
102856168:	stp	xzr, xzr, [x1, #0x40]
10285616c:	stp	x7, x8, [sp, #0x118]
102856170:	stp	x2, x0, [sp, #0x128]
102856174:	stp	x9, x4, [sp, #0x138]
102856178:	add	x2, sp, #0xb8
10285617c:	ldp	q16, q17, [x1]
102856180:	stp	q16, q17, [x2]
102856184:	ldp	q16, q17, [x1, #0x20]
102856188:	stp	q16, q17, [x2, #0x20]
10285618c:	ldr	q16, [x1, #0x40]
102856190:	str	q16, [x2, #0x40]
102856194:	adrp	x0, 25639 ; 0x108c7d000
102856198:	add	x0, x0, #0x40
10285619c:	bl	0x100021410
1028561a0:	ldr	x1, [sp, #0xc8]
1028561a4:	ldp	x2, x3, [sp, #0xb8]
1028561a8:	stp	x3, x1, [x0, #0x10]
1028561ac:	adrp	x27, 39516 ; 0x10c2b2000
1028561b0:	ldr	w1, [x27, #0x360]
1028561b4:	cbz	w1, 0x1028561c0
1028561b8:	bl	0x100091dd0
1028561bc:	str	x2, [x25]
1028561c0:	str	x2, [x0, #0x8]
1028561c4:	ldp	x3, x4, [sp, #0xd0]
1028561c8:	ldr	x5, [sp, #0xe0]
1028561cc:	stp	x4, x5, [x0, #0x28]
1028561d0:	adrp	x27, 39516 ; 0x10c2b2000
1028561d4:	ldr	w4, [x27, #0x360]
1028561d8:	cbz	w4, 0x1028561e4
1028561dc:	bl	0x100091dd0
1028561e0:	str	x3, [x25]
1028561e4:	str	x3, [x0, #0x20]
1028561e8:	ldp	x3, x4, [sp, #0xe8]
1028561ec:	ldr	x5, [sp, #0xf8]
1028561f0:	stp	x4, x5, [x0, #0x40]
1028561f4:	adrp	x27, 39516 ; 0x10c2b2000
1028561f8:	ldr	w4, [x27, #0x360]
1028561fc:	cbz	w4, 0x102856208
102856200:	bl	0x100091dd0
102856204:	str	x3, [x25]
102856208:	str	x3, [x0, #0x38]
10285620c:	ldr	x3, [sp, #0x100]
102856210:	adrp	x27, 39516 ; 0x10c2b2000
102856214:	ldr	w4, [x27, #0x360]
102856218:	cbz	w4, 0x102856224
10285621c:	bl	0x100091dd0
102856220:	str	x3, [x25]
102856224:	str	x3, [x0, #0x50]
102856228:	mov	x1, xzr
10285622c:	mov	x2, xzr
102856230:	ldp	x29, x30, [sp, #-0x8]
102856234:	add	sp, sp, #0x170
102856238:	ret
10285623c:	stp	x0, x1, [sp, #0x8]
102856240:	stp	x2, x3, [sp, #0x18]
102856244:	mov	x3, x30
102856248:	bl	0x10008fe50
10285624c:	ldp	x0, x1, [sp, #0x8]
102856250:	ldp	x2, x3, [sp, #0x18]
102856254:	b	0x102855ee0
102856258:	udf	#0x0
10285625c:	udf	#0x0

# ====== 0x102856260  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).SubscribeToProjectUpdates ======
102856260:	ldr	x16, [x28, #0x10]
102856264:	cmp	sp, x16
102856268:	b.ls	0x102856460
10285626c:	str	x30, [sp, #-0x80]!
102856270:	stur	x29, [sp, #-0x8]
102856274:	sub	x29, sp, #0x8
102856278:	str	x0, [sp, #0x88]
10285627c:	stp	x4, x5, [sp, #0xa8]
102856280:	stp	x1, x2, [sp, #0x90]
102856284:	bl	0x10284d1b0
102856288:	cbnz	x0, 0x102856454
10285628c:	ldr	x0, [sp, #0x88]
102856290:	bl	0x102855bf0
102856294:	str	x1, [sp, #0x38]
102856298:	str	x0, [sp, #0x70]
10285629c:	orr	x0, xzr, #0x10
1028562a0:	adrp	x1, 22356 ; 0x107faa000
1028562a4:	add	x1, x1, #0x670
1028562a8:	orr	x2, xzr, #0x1
1028562ac:	bl	0x100021d10
1028562b0:	ldr	x1, [sp, #0x38]
1028562b4:	str	x1, [x0, #0x8]
1028562b8:	adrp	x27, 39516 ; 0x10c2b2000
1028562bc:	ldr	w1, [x27, #0x360]
1028562c0:	cbnz	w1, 0x1028562cc
1028562c4:	ldr	x3, [sp, #0x70]
1028562c8:	b	0x1028562d8
1028562cc:	bl	0x100091dd0
1028562d0:	ldr	x3, [sp, #0x70]
1028562d4:	str	x3, [x25]
1028562d8:	str	x3, [x0]
1028562dc:	orr	x3, xzr, #0x1
1028562e0:	stp	x0, x3, [sp, #0x58]
1028562e4:	str	x3, [sp, #0x68]
1028562e8:	orr	x0, xzr, #0x30
1028562ec:	adrp	x1, 25009 ; 0x108a07000
1028562f0:	add	x1, x1, #0xe18
1028562f4:	orr	x2, xzr, #0x1
1028562f8:	bl	0x100022750
1028562fc:	ldr	x3, [sp, #0x68]
102856300:	ldp	x4, x5, [sp, #0x58]
102856304:	stp	x5, x3, [x0, #0x10]
102856308:	adrp	x27, 39516 ; 0x10c2b2000
10285630c:	ldr	w3, [x27, #0x360]
102856310:	cbz	w3, 0x10285631c
102856314:	bl	0x100091dd0
102856318:	str	x4, [x25]
10285631c:	str	x4, [x0, #0x8]
102856320:	stp	x0, xzr, [sp, #0x48]
102856324:	mov	x0, #0x28
102856328:	adrp	x1, 25009 ; 0x108a07000
10285632c:	add	x1, x1, #0xf98
102856330:	orr	x2, xzr, #0x1
102856334:	bl	0x100022750
102856338:	str	x0, [sp, #0x40]
10285633c:	ldr	x3, [sp, #0x48]
102856340:	cbz	x3, 0x102856398
102856344:	orr	x0, xzr, #0x8
102856348:	adrp	x1, 24020 ; 0x10862a000
10285634c:	add	x1, x1, #0xad0
102856350:	orr	x2, xzr, #0x1
102856354:	bl	0x100021ac0
102856358:	ldr	x3, [sp, #0x48]
10285635c:	adrp	x27, 39516 ; 0x10c2b2000
102856360:	ldr	w4, [x27, #0x360]
102856364:	cbnz	w4, 0x102856370
102856368:	ldr	x1, [sp, #0x40]
10285636c:	b	0x102856384
102856370:	ldr	x1, [sp, #0x40]
102856374:	ldr	x4, [x1, #0x10]
102856378:	bl	0x100091df0
10285637c:	stp	x3, x0, [x25]
102856380:	str	x4, [x25, #0x10]
102856384:	str	x3, [x0]
102856388:	adrp	x3, 26341 ; 0x108f3b000
10285638c:	add	x3, x3, #0x188
102856390:	stp	x3, x0, [x1, #0x8]
102856394:	mov	x0, x1
102856398:	ldr	x3, [sp, #0x50]
10285639c:	cbz	x3, 0x1028563fc
1028563a0:	orr	x0, xzr, #0x10
1028563a4:	adrp	x1, 24020 ; 0x10862a000
1028563a8:	add	x1, x1, #0xb48
1028563ac:	orr	x2, xzr, #0x1
1028563b0:	bl	0x100021d10
1028563b4:	ldr	x3, [sp, #0x50]
1028563b8:	ldp	x3, x4, [x3]
1028563bc:	str	x4, [x0, #0x8]
1028563c0:	adrp	x27, 39516 ; 0x10c2b2000
1028563c4:	ldr	w4, [x27, #0x360]
1028563c8:	cbnz	w4, 0x1028563d4
1028563cc:	ldr	x1, [sp, #0x40]
1028563d0:	b	0x1028563e8
1028563d4:	ldr	x1, [sp, #0x40]
1028563d8:	ldr	x2, [x1, #0x10]
1028563dc:	bl	0x100091df0
1028563e0:	stp	x3, x0, [x25]
1028563e4:	str	x2, [x25, #0x10]
1028563e8:	str	x3, [x0]
1028563ec:	adrp	x2, 26341 ; 0x108f3b000
1028563f0:	add	x2, x2, #0x1a8
1028563f4:	stp	x2, x0, [x1, #0x8]
1028563f8:	mov	x0, x1
1028563fc:	ldr	x2, [sp, #0xa8]
102856400:	ldr	x2, [x2, #0x18]
102856404:	mov	x1, x0
102856408:	ldr	x0, [sp, #0xb0]
10285640c:	blr	x2
102856410:	cbz	x0, 0x102856420
102856414:	ldur	x29, [sp, #-0x8]
102856418:	ldr	x30, [sp], #0x80
10285641c:	ret
102856420:	ldr	x1, [sp, #0x90]
102856424:	ldr	x1, [x1, #0x20]
102856428:	ldr	x0, [sp, #0x98]
10285642c:	blr	x1
102856430:	mov	x1, xzr
102856434:	bl	0x1000189b0
102856438:	ldr	x1, [sp, #0x90]
10285643c:	ldr	x1, [x1, #0x28]
102856440:	ldr	x0, [sp, #0x98]
102856444:	blr	x1
102856448:	ldur	x29, [sp, #-0x8]
10285644c:	ldr	x30, [sp], #0x80
102856450:	ret
102856454:	ldur	x29, [sp, #-0x8]
102856458:	ldr	x30, [sp], #0x80
10285645c:	ret
102856460:	stp	x0, x1, [sp, #0x8]
102856464:	stp	x2, x3, [sp, #0x18]
102856468:	stp	x4, x5, [sp, #0x28]
10285646c:	mov	x3, x30
102856470:	bl	0x10008fe50
102856474:	ldp	x0, x1, [sp, #0x8]
102856478:	ldp	x2, x3, [sp, #0x18]
10285647c:	ldp	x4, x5, [sp, #0x28]
102856480:	b	0x102856260
102856484:	udf	#0x0
102856488:	udf	#0x0
10285648c:	udf	#0x0

# ====== 0x102856490  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).CreateProject ======
102856490:	adrp	x27, 39177 ; 0x10c15f000
102856494:	add	x27, x27, #0xc80
102856498:	ldp	x1, x2, [x27]
10285649c:	mov	x0, xzr
1028564a0:	ret
1028564a4:	udf	#0x0
1028564a8:	udf	#0x0
1028564ac:	udf	#0x0

# ====== 0x1028564b0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).ListProjects ======
1028564b0:	adrp	x27, 39177 ; 0x10c15f000
1028564b4:	add	x27, x27, #0xc80
1028564b8:	ldp	x1, x2, [x27]
1028564bc:	mov	x0, xzr
1028564c0:	ret
1028564c4:	udf	#0x0
1028564c8:	udf	#0x0
1028564cc:	udf	#0x0

# ====== 0x1028564d0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).UpdateProject ======
1028564d0:	adrp	x27, 39177 ; 0x10c15f000
1028564d4:	add	x27, x27, #0xc80
1028564d8:	ldp	x1, x2, [x27]
1028564dc:	mov	x0, xzr
1028564e0:	ret
1028564e4:	udf	#0x0
1028564e8:	udf	#0x0
1028564ec:	udf	#0x0

# ====== 0x1028564f0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).DeleteProject ======
1028564f0:	adrp	x27, 39177 ; 0x10c15f000
1028564f4:	add	x27, x27, #0xc80
1028564f8:	ldp	x1, x2, [x27]
1028564fc:	mov	x0, xzr
102856500:	ret
102856504:	udf	#0x0
102856508:	udf	#0x0
10285650c:	udf	#0x0

# ====== 0x102856510  google3/third_party/jetski/enterprise/enterprise.(*session).send ======
102856510:	ldr	x16, [x28, #0x10]
102856514:	sub	x17, sp, #0x20
102856518:	cmp	x17, x16
10285651c:	b.ls	0x10285688c
102856520:	str	x30, [sp, #-0xa0]!
102856524:	stur	x29, [sp, #-0x8]
102856528:	sub	x29, sp, #0x8
10285652c:	stp	x1, x2, [sp, #0xb0]
102856530:	str	x3, [sp, #0xc0]
102856534:	str	xzr, [sp, #0x90]
102856538:	strb	wzr, [sp, #0x37]
10285653c:	stp	xzr, xzr, [sp, #0x40]
102856540:	ldrsb	x27, [x0]
102856544:	add	x6, x0, #0x60
102856548:	adrp	x27, 39512 ; 0x10c2ae000
10285654c:	ldrb	w7, [x27, #0x78e]
102856550:	tbz	w7, #0x0, 0x10285656c
102856554:	orr	x7, xzr, #0x1
102856558:	mov	w27, wzr
102856560:	cmp	w27, wzr
102856564:	cset	x8, eq
102856568:	b	0x102856588
10285656c:	orr	x7, xzr, #0x1
102856570:	ldaxr	w27, [x6]
102856574:	cmp	w27, wzr
102856578:	b.ne	0x102856584
10285657c:	stlxr	w27, w7, [x6]
102856580:	cbnz	x27, 0x102856570
102856584:	cset	x8, eq
102856588:	str	x0, [sp, #0xa8]
10285658c:	stp	x3, x4, [sp, #0xc0]
102856590:	stp	x1, x2, [sp, #0xb0]
102856594:	tbnz	w8, #0x0, 0x1028565b0
102856598:	str	x5, [sp, #0xd0]
10285659c:	add	x0, x0, #0x60
1028565a0:	bl	0x10009a550
1028565a4:	ldr	x0, [sp, #0xa8]
1028565a8:	ldp	x3, x4, [sp, #0xc0]
1028565ac:	ldr	x5, [sp, #0xd0]
1028565b0:	add	x6, x0, #0x60
1028565b4:	adrp	x7, 5 ; 0x10285b000
1028565b8:	add	x7, x7, #0x8c0
1028565bc:	stp	x7, x6, [sp, #0x80]
1028565c0:	add	x6, sp, #0x80
1028565c4:	str	x6, [sp, #0x90]
1028565c8:	orr	x6, xzr, #0x1
1028565cc:	strb	w6, [sp, #0x37]
1028565d0:	cbz	x5, 0x1028565f0
1028565d4:	adrp	x27, 39516 ; 0x10c2b2000
1028565d8:	ldr	w6, [x27, #0x360]
1028565dc:	cbz	w6, 0x1028565ec
1028565e0:	ldr	x6, [x0, #0xa8]
1028565e4:	bl	0x100091de0
1028565e8:	stp	x5, x6, [x25]
1028565ec:	str	x5, [x0, #0xa8]
1028565f0:	ldr	x5, [x0, #0x88]
1028565f4:	cbz	x5, 0x102856838
1028565f8:	ldr	x5, [x0, #0x68]
1028565fc:	cbnz	x5, 0x1028566e4
102856600:	orr	x0, xzr, #0x8
102856604:	adrp	x1, 24071 ; 0x10865d000
102856608:	add	x1, x1, #0xdb8
10285660c:	orr	x2, xzr, #0x1
102856610:	bl	0x100021ac0
102856614:	str	x0, [sp, #0x78]
102856618:	adrp	x0, 25877 ; 0x108d6b000
10285661c:	add	x0, x0, #0x330
102856620:	bl	0x100021410
102856624:	ldr	x3, [sp, #0xa8]
102856628:	ldp	x4, x5, [x3, #0x80]
10285662c:	str	x5, [x0, #0x10]
102856630:	adrp	x27, 39516 ; 0x10c2b2000
102856634:	ldr	w5, [x27, #0x360]
102856638:	cbz	w5, 0x102856644
10285663c:	bl	0x100091dd0
102856640:	str	x4, [x25]
102856644:	str	x4, [x0, #0x8]
102856648:	ldp	x1, x2, [x3, #0x90]
10285664c:	str	x2, [x0, #0x40]
102856650:	adrp	x27, 39516 ; 0x10c2b2000
102856654:	ldr	w2, [x27, #0x360]
102856658:	cbnz	w2, 0x102856664
10285665c:	ldr	x2, [sp, #0x78]
102856660:	b	0x102856678
102856664:	ldr	x2, [sp, #0x78]
102856668:	ldr	x4, [x2]
10285666c:	bl	0x100091df0
102856670:	stp	x1, x0, [x25]
102856674:	str	x4, [x25, #0x10]
102856678:	str	x1, [x0, #0x38]
10285667c:	str	x0, [x2]
102856680:	adrp	x0, 25877 ; 0x108d6b000
102856684:	add	x0, x0, #0x5a0
102856688:	bl	0x100021410
10285668c:	ldr	x1, [sp, #0xa8]
102856690:	ldp	x2, x3, [x1, #0x10]
102856694:	str	x3, [x0, #0x40]
102856698:	adrp	x27, 39516 ; 0x10c2b2000
10285669c:	ldr	w3, [x27, #0x360]
1028566a0:	cbnz	w3, 0x1028566ac
1028566a4:	ldr	x4, [sp, #0x78]
1028566a8:	b	0x1028566b8
1028566ac:	bl	0x100091de0
1028566b0:	ldr	x4, [sp, #0x78]
1028566b4:	stp	x2, x4, [x25]
1028566b8:	str	x2, [x0, #0x38]
1028566bc:	adrp	x5, 26362 ; 0x108f50000
1028566c0:	add	x5, x5, #0x368
1028566c4:	stp	x5, x4, [x0, #0x8]
1028566c8:	ldr	x2, [sp, #0xb8]
1028566cc:	mov	x3, x0
1028566d0:	mov	x0, x1
1028566d4:	ldr	x1, [sp, #0xb0]
1028566d8:	bl	0x1028568b0
1028566dc:	cbnz	x0, 0x102856814
1028566e0:	ldp	x3, x4, [sp, #0xc0]
1028566e4:	adrp	x0, 2683 ; 0x1032d1000
1028566e8:	add	x0, x0, #0xe77
1028566ec:	orr	x1, xzr, #0x4
1028566f0:	mov	x2, x3
1028566f4:	mov	x3, x4
1028566f8:	bl	0x10285ad10
1028566fc:	str	x0, [sp, #0x70]
102856700:	orr	x0, xzr, #0x8
102856704:	adrp	x1, 24071 ; 0x10865d000
102856708:	add	x1, x1, #0xf20
10285670c:	orr	x2, xzr, #0x1
102856710:	bl	0x100021ac0
102856714:	adrp	x27, 39516 ; 0x10c2b2000
102856718:	ldr	w4, [x27, #0x360]
10285671c:	cbnz	w4, 0x102856728
102856720:	ldr	x1, [sp, #0x70]
102856724:	b	0x102856734
102856728:	bl	0x100091dd0
10285672c:	ldr	x1, [sp, #0x70]
102856730:	str	x1, [x25]
102856734:	str	x0, [sp, #0x68]
102856738:	str	x1, [x0]
10285673c:	bl	0x10096bf60
102856740:	str	x0, [sp, #0x60]
102856744:	str	x1, [sp, #0x38]
102856748:	adrp	x0, 25877 ; 0x108d6b000
10285674c:	add	x0, x0, #0x5a0
102856750:	bl	0x100021410
102856754:	str	x0, [sp, #0x58]
102856758:	orr	x0, xzr, #0x8
10285675c:	adrp	x1, 23550 ; 0x108454000
102856760:	add	x1, x1, #0x288
102856764:	orr	x2, xzr, #0x1
102856768:	bl	0x100021ac0
10285676c:	str	x0, [sp, #0x50]
102856770:	adrp	x0, 25877 ; 0x108d6b000
102856774:	add	x0, x0, #0x468
102856778:	bl	0x100021410
10285677c:	adrp	x1, 26362 ; 0x108f50000
102856780:	add	x1, x1, #0x3c8
102856784:	str	x1, [x0, #0x8]
102856788:	adrp	x27, 39516 ; 0x10c2b2000
10285678c:	ldr	w1, [x27, #0x360]
102856790:	cbnz	w1, 0x1028567a0
102856794:	ldp	x3, x1, [sp, #0x50]
102856798:	ldp	x6, x5, [sp, #0x60]
10285679c:	b	0x1028567c4
1028567a0:	ldr	x1, [sp, #0x58]
1028567a4:	ldr	x2, [x1, #0x48]
1028567a8:	ldr	x3, [sp, #0x50]
1028567ac:	ldr	x4, [x3]
1028567b0:	bl	0x100091e20
1028567b4:	ldp	x6, x5, [sp, #0x60]
1028567b8:	stp	x5, x6, [x25]
1028567bc:	stp	x0, x4, [x25, #0x10]
1028567c0:	stp	x3, x2, [x25, #0x20]
1028567c4:	stp	x5, x6, [x0, #0x10]
1028567c8:	ldr	x2, [sp, #0x38]
1028567cc:	str	x2, [x0, #0x20]
1028567d0:	str	x0, [x3]
1028567d4:	orr	x2, xzr, #0x1
1028567d8:	str	x2, [x1, #0x58]
1028567dc:	stp	x3, x2, [x1, #0x48]
1028567e0:	ldr	x2, [sp, #0xa8]
1028567e4:	ldp	x2, x0, [x2, #0x68]
1028567e8:	ldr	x2, [x2, #0x28]
1028567ec:	blr	x2
1028567f0:	stp	x0, x1, [sp, #0x40]
1028567f4:	strb	wzr, [sp, #0x37]
1028567f8:	ldr	x26, [sp, #0x90]
1028567fc:	ldr	x2, [x26]
102856800:	blr	x2
102856804:	ldp	x0, x1, [sp, #0x40]
102856808:	ldur	x29, [sp, #-0x8]
10285680c:	ldr	x30, [sp], #0xa0
102856810:	ret
102856814:	stp	x0, x1, [sp, #0x40]
102856818:	strb	wzr, [sp, #0x37]
10285681c:	ldr	x26, [sp, #0x90]
102856820:	ldr	x0, [x26]
102856824:	blr	x0
102856828:	ldp	x0, x1, [sp, #0x40]
10285682c:	ldur	x29, [sp, #-0x8]
102856830:	ldr	x30, [sp], #0xa0
102856834:	ret
102856838:	mov	x1, x3
10285683c:	mov	x2, x4
102856840:	bl	0x102859ba0
102856844:	ldp	x1, x2, [sp, #0xb0]
102856848:	mov	x3, x0
10285684c:	ldr	x0, [sp, #0xa8]
102856850:	bl	0x1028568b0
102856854:	stp	x0, x1, [sp, #0x40]
102856858:	strb	wzr, [sp, #0x37]
10285685c:	ldr	x26, [sp, #0x90]
102856860:	ldr	x3, [x26]
102856864:	blr	x3
102856868:	ldp	x0, x1, [sp, #0x40]
10285686c:	ldur	x29, [sp, #-0x8]
102856870:	ldr	x30, [sp], #0xa0
102856874:	ret
102856878:	bl	0x10004cdc0
10285687c:	ldp	x0, x1, [sp, #0x40]
102856880:	ldur	x29, [sp, #-0x8]
102856884:	ldr	x30, [sp], #0xa0
102856888:	ret
10285688c:	stp	x0, x1, [sp, #0x8]
102856890:	stp	x2, x3, [sp, #0x18]
102856894:	stp	x4, x5, [sp, #0x28]
102856898:	mov	x3, x30
10285689c:	bl	0x10008fe50
1028568a0:	ldp	x0, x1, [sp, #0x8]
1028568a4:	ldp	x2, x3, [sp, #0x18]
1028568a8:	ldp	x4, x5, [sp, #0x28]
1028568ac:	b	0x102856510

# ====== 0x1028568b0  google3/third_party/jetski/enterprise/enterprise.(*session).connectLocked ======
1028568b0:	ldr	x16, [x28, #0x10]
1028568b4:	cmp	sp, x16
1028568b8:	b.ls	0x102856b14
1028568bc:	str	x30, [sp, #-0x80]!
1028568c0:	stur	x29, [sp, #-0x8]
1028568c4:	sub	x29, sp, #0x8
1028568c8:	str	x0, [sp, #0x88]
1028568cc:	stp	x2, x3, [sp, #0x98]
1028568d0:	str	x1, [sp, #0x90]
1028568d4:	adrp	x0, 26439 ; 0x108f9d000
1028568d8:	add	x0, x0, #0x628
1028568dc:	adrp	x1, 39512 ; 0x10c2ae000
1028568e0:	add	x1, x1, #0x780
1028568e4:	bl	0x1000bcae0
1028568e8:	str	x2, [sp, #0x58]
1028568ec:	str	x0, [sp, #0x38]
1028568f0:	str	x1, [sp, #0x68]
1028568f4:	ldp	x0, x1, [sp, #0x90]
1028568f8:	bl	0x1000bce20
1028568fc:	str	x0, [sp, #0x50]
102856900:	ldr	x2, [sp, #0x88]
102856904:	ldp	x2, x0, [x2]
102856908:	ldr	x2, [x2, #0x40]
10285690c:	ldr	x1, [sp, #0x38]
102856910:	mov	x3, x2
102856914:	ldr	x2, [sp, #0x68]
102856918:	blr	x3
10285691c:	str	x0, [sp, #0x30]
102856920:	str	x1, [sp, #0x60]
102856924:	cbnz	x2, 0x102856948
102856928:	ldr	x2, [x0, #0x28]
10285692c:	mov	x0, x1
102856930:	ldr	x1, [sp, #0xa0]
102856934:	blr	x2
102856938:	mov	x2, x0
10285693c:	mov	x3, x1
102856940:	ldr	x0, [sp, #0x30]
102856944:	ldr	x1, [sp, #0x60]
102856948:	cbz	x2, 0x102856954
10285694c:	mov	x4, xzr
102856950:	b	0x10285696c
102856954:	ldr	x2, [x0, #0x20]
102856958:	mov	x0, x1
10285695c:	blr	x2
102856960:	mov	x4, x0
102856964:	mov	x3, x2
102856968:	mov	x2, x1
10285696c:	str	x3, [sp, #0x70]
102856970:	stp	x2, x4, [sp, #0x40]
102856974:	ldr	x26, [sp, #0x50]
102856978:	ldr	x0, [x26]
10285697c:	blr	x0
102856980:	tbz	w0, #0x0, 0x102856990
102856984:	ldr	x0, [sp, #0x40]
102856988:	ldr	x1, [sp, #0x70]
10285698c:	b	0x1028569b0
102856990:	ldr	x0, [sp, #0x40]
102856994:	cbz	x0, 0x1028569a0
102856998:	ldr	x1, [sp, #0x70]
10285699c:	b	0x1028569b0
1028569a0:	ldr	x1, [sp, #0x90]
1028569a4:	ldr	x1, [x1, #0x28]
1028569a8:	ldr	x0, [sp, #0x98]
1028569ac:	blr	x1
1028569b0:	cbnz	x0, 0x102856aec
1028569b4:	ldr	x0, [sp, #0x48]
1028569b8:	cbz	x0, 0x1028569e0
1028569bc:	ldp	x2, x3, [x0, #0x8]
1028569c0:	adrp	x4, 26362 ; 0x108f50000
1028569c4:	add	x4, x4, #0x688
1028569c8:	cmp	x2, x4
1028569cc:	b.eq	0x1028569d4
1028569d0:	mov	x3, xzr
1028569d4:	b.ne	0x1028569e0
1028569d8:	ldr	x2, [x3]
1028569dc:	b	0x1028569e4
1028569e0:	mov	x2, xzr
1028569e4:	cbz	x2, 0x1028569f0
1028569e8:	ldp	x2, x3, [x2, #0x8]
1028569ec:	b	0x1028569f8
1028569f0:	mov	x3, xzr
1028569f4:	mov	x2, xzr
1028569f8:	cbz	x3, 0x102856a24
1028569fc:	ldr	x4, [sp, #0x88]
102856a00:	str	x3, [x4, #0x88]
102856a04:	adrp	x27, 39516 ; 0x10c2b2000
102856a08:	ldr	w3, [x27, #0x360]
102856a0c:	cbz	w3, 0x102856a1c
102856a10:	ldr	x3, [x4, #0x80]
102856a14:	bl	0x100091de0
102856a18:	stp	x2, x3, [x25]
102856a1c:	str	x2, [x4, #0x80]
102856a20:	b	0x102856a28
102856a24:	ldr	x4, [sp, #0x88]
102856a28:	mov	x1, x0
102856a2c:	mov	x0, x4
102856a30:	bl	0x102856b30
102856a34:	ldr	x2, [sp, #0x30]
102856a38:	ldr	x3, [sp, #0x88]
102856a3c:	str	x2, [x3, #0x68]
102856a40:	adrp	x27, 39516 ; 0x10c2b2000
102856a44:	ldr	w4, [x27, #0x360]
102856a48:	cbnz	w4, 0x102856a54
102856a4c:	ldp	x4, x6, [sp, #0x58]
102856a50:	b	0x102856a6c
102856a54:	ldp	x4, x5, [x3, #0x70]
102856a58:	bl	0x100091e00
102856a5c:	ldr	x6, [sp, #0x60]
102856a60:	stp	x6, x4, [x25]
102856a64:	ldr	x4, [sp, #0x58]
102856a68:	stp	x4, x5, [x25, #0x10]
102856a6c:	stp	x6, x4, [x3, #0x70]
102856a70:	orr	x0, xzr, #0x30
102856a74:	adrp	x1, 24926 ; 0x1089b4000
102856a78:	add	x1, x1, #0xaa0
102856a7c:	orr	x2, xzr, #0x1
102856a80:	bl	0x100022750
102856a84:	adrp	x3, 5 ; 0x10285b000
102856a88:	add	x3, x3, #0x930
102856a8c:	str	x3, [x0]
102856a90:	adrp	x27, 39516 ; 0x10c2b2000
102856a94:	ldr	w3, [x27, #0x360]
102856a98:	cbnz	w3, 0x102856aa8
102856a9c:	ldr	x1, [sp, #0x88]
102856aa0:	ldp	x3, x2, [sp, #0x60]
102856aa4:	b	0x102856ac0
102856aa8:	bl	0x100091df0
102856aac:	ldr	x1, [sp, #0x88]
102856ab0:	ldr	x2, [sp, #0x68]
102856ab4:	stp	x1, x2, [x25]
102856ab8:	ldr	x3, [sp, #0x60]
102856abc:	str	x3, [x25, #0x10]
102856ac0:	ldr	x4, [sp, #0x38]
102856ac4:	stp	x1, x4, [x0, #0x8]
102856ac8:	ldr	x1, [sp, #0x30]
102856acc:	stp	x2, x1, [x0, #0x18]
102856ad0:	str	x3, [x0, #0x28]
102856ad4:	bl	0x10005a7a0
102856ad8:	mov	x0, xzr
102856adc:	mov	x1, xzr
102856ae0:	ldur	x29, [sp, #-0x8]
102856ae4:	ldr	x30, [sp], #0x80
102856ae8:	ret
102856aec:	str	x1, [sp, #0x70]
102856af0:	str	x0, [sp, #0x40]
102856af4:	ldr	x26, [sp, #0x58]
102856af8:	ldr	x0, [x26]
102856afc:	blr	x0
102856b00:	ldr	x0, [sp, #0x40]
102856b04:	ldr	x1, [sp, #0x70]
102856b08:	ldur	x29, [sp, #-0x8]
102856b0c:	ldr	x30, [sp], #0x80
102856b10:	ret
102856b14:	stp	x0, x1, [sp, #0x8]
102856b18:	stp	x2, x3, [sp, #0x18]
102856b1c:	mov	x3, x30
102856b20:	bl	0x10008fe50
102856b24:	ldp	x0, x1, [sp, #0x8]
102856b28:	ldp	x2, x3, [sp, #0x18]
102856b2c:	b	0x1028568b0

# ====== 0x102856b30  google3/third_party/jetski/enterprise/enterprise.(*session).applyBatchLocked ======
102856b30:	ldr	x16, [x28, #0x10]
102856b34:	cmp	sp, x16
102856b38:	b.ls	0x102856be0
102856b3c:	str	x30, [sp, #-0x40]!
102856b40:	stur	x29, [sp, #-0x8]
102856b44:	sub	x29, sp, #0x8
102856b48:	cbz	x1, 0x102856b54
102856b4c:	ldp	x2, x3, [x1, #0x28]
102856b50:	b	0x102856b5c
102856b54:	mov	x3, xzr
102856b58:	mov	x2, xzr
102856b5c:	mov	x4, xzr
102856b60:	b	0x102856b68
102856b64:	add	x4, x4, #0x1
102856b68:	cmp	x3, x4
102856b6c:	b.le	0x102856bb0
102856b70:	ldr	x5, [x2, x4, lsl #3]
102856b74:	cbz	x5, 0x102856b80
102856b78:	ldp	x5, x6, [x5, #0x48]
102856b7c:	b	0x102856b88
102856b80:	mov	x6, xzr
102856b84:	mov	x5, xzr
102856b88:	cbz	x6, 0x102856b64
102856b8c:	str	x6, [x0, #0x98]
102856b90:	adrp	x27, 39516 ; 0x10c2b2000
102856b94:	ldr	w6, [x27, #0x360]
102856b98:	cbz	w6, 0x102856ba8
102856b9c:	ldr	x6, [x0, #0x90]
102856ba0:	bl	0x100091de0
102856ba4:	stp	x5, x6, [x25]
102856ba8:	str	x5, [x0, #0x90]
102856bac:	b	0x102856b64
102856bb0:	ldrsb	x27, [x0]
102856bb4:	add	x0, x0, #0xb0
102856bb8:	str	x0, [sp, #0x30]
102856bbc:	bl	0x1028588d0
102856bc0:	mov	x3, x2
102856bc4:	mov	x2, x1
102856bc8:	mov	x1, x0
102856bcc:	ldr	x0, [sp, #0x30]
102856bd0:	bl	0x102859750
102856bd4:	ldur	x29, [sp, #-0x8]
102856bd8:	ldr	x30, [sp], #0x40
102856bdc:	ret
102856be0:	stp	x0, x1, [sp, #0x8]
102856be4:	mov	x3, x30
102856be8:	bl	0x10008fe50
102856bec:	ldp	x0, x1, [sp, #0x8]
102856bf0:	b	0x102856b30
102856bf4:	udf	#0x0
102856bf8:	udf	#0x0
102856bfc:	udf	#0x0

# ====== 0x102856c00  google3/third_party/jetski/enterprise/enterprise.(*session).dispatch ======
102856c00:	ldr	x16, [x28, #0x10]
102856c04:	cmp	sp, x16
102856c08:	b.ls	0x102856d08
102856c0c:	str	x30, [sp, #-0x50]!
102856c10:	stur	x29, [sp, #-0x8]
102856c14:	sub	x29, sp, #0x8
102856c18:	ldrsb	x27, [x0]
102856c1c:	add	x2, x0, #0x60
102856c20:	adrp	x27, 39512 ; 0x10c2ae000
102856c24:	ldrb	w3, [x27, #0x78e]
102856c28:	tbz	w3, #0x0, 0x102856c44
102856c2c:	orr	x3, xzr, #0x1
102856c30:	mov	w27, wzr
102856c38:	cmp	w27, wzr
102856c3c:	cset	x4, eq
102856c40:	b	0x102856c60
102856c44:	orr	x3, xzr, #0x1
102856c48:	ldaxr	w27, [x2]
102856c4c:	cmp	w27, wzr
102856c50:	b.ne	0x102856c5c
102856c54:	stlxr	w27, w3, [x2]
102856c58:	cbnz	x27, 0x102856c48
102856c5c:	cset	x4, eq
102856c60:	str	x0, [sp, #0x58]
102856c64:	str	x2, [sp, #0x38]
102856c68:	add	x3, x0, #0x60
102856c6c:	str	x3, [sp, #0x30]
102856c70:	tbnz	w4, #0x0, 0x102856c84
102856c74:	str	x1, [sp, #0x60]
102856c78:	mov	x0, x3
102856c7c:	bl	0x10009a550
102856c80:	ldp	x0, x1, [sp, #0x58]
102856c84:	bl	0x102856b30
102856c88:	ldr	x2, [sp, #0x58]
102856c8c:	ldr	x2, [x2, #0xf0]
102856c90:	nop
102856c94:	nop
102856c98:	adrp	x27, 39512 ; 0x10c2ae000
102856c9c:	ldrb	w3, [x27, #0x78e]
102856ca0:	tbz	w3, #0x0, 0x102856cb8
102856ca4:	mov	x3, #-0x1
102856ca8:	ldr	x4, [sp, #0x38]
102856cb0:	add	x1, x1, x3
102856cb4:	b	0x102856cd0
102856cb8:	mov	x3, #-0x1
102856cbc:	ldr	x4, [sp, #0x38]
102856cc0:	ldaxr	w1, [x4]
102856cc4:	add	x1, x1, x3
102856cc8:	stlxr	w27, w1, [x4]
102856ccc:	cbnz	x27, 0x102856cc0
102856cd0:	cbz	w1, 0x102856ce4
102856cd4:	stp	x2, x0, [sp, #0x20]
102856cd8:	ldr	x0, [sp, #0x30]
102856cdc:	bl	0x10009a8c0
102856ce0:	ldp	x2, x0, [sp, #0x20]
102856ce4:	nop
102856ce8:	cbz	x2, 0x102856cfc
102856cec:	str	x0, [sp, #0x40]
102856cf0:	mov	x0, x2
102856cf4:	add	x1, sp, #0x40
102856cf8:	bl	0x100019290
102856cfc:	ldur	x29, [sp, #-0x8]
102856d00:	ldr	x30, [sp], #0x50
102856d04:	ret
102856d08:	stp	x0, x1, [sp, #0x8]
102856d0c:	mov	x3, x30
102856d10:	bl	0x10008fe50
102856d14:	ldp	x0, x1, [sp, #0x8]
102856d18:	b	0x102856c00
102856d1c:	udf	#0x0

# ====== 0x102856d20  google3/third_party/jetski/enterprise/enterprise.(*session).show ======
102856d20:	ldr	x16, [x28, #0x10]
102856d24:	sub	x17, sp, #0x10
102856d28:	cmp	x17, x16
102856d2c:	b.ls	0x102856f58
102856d30:	str	x30, [sp, #-0x90]!
102856d34:	stur	x29, [sp, #-0x8]
102856d38:	sub	x29, sp, #0x8
102856d3c:	str	x1, [sp, #0xa0]
102856d40:	ldrsb	x27, [x0]
102856d44:	add	x4, x0, #0x60
102856d48:	adrp	x27, 39512 ; 0x10c2ae000
102856d4c:	ldrb	w5, [x27, #0x78e]
102856d50:	tbz	w5, #0x0, 0x102856d6c
102856d54:	orr	x5, xzr, #0x1
102856d58:	mov	w27, wzr
102856d60:	cmp	w27, wzr
102856d64:	cset	x6, eq
102856d68:	b	0x102856d88
102856d6c:	orr	x5, xzr, #0x1
102856d70:	ldaxr	w27, [x4]
102856d74:	cmp	w27, wzr
102856d78:	b.ne	0x102856d84
102856d7c:	stlxr	w27, w5, [x4]
102856d80:	cbnz	x27, 0x102856d70
102856d84:	cset	x6, eq
102856d88:	str	x0, [sp, #0x98]
102856d8c:	str	x3, [sp, #0xb0]
102856d90:	str	x1, [sp, #0xa0]
102856d94:	str	x4, [sp, #0x78]
102856d98:	str	x2, [sp, #0xa8]
102856d9c:	add	x5, x0, #0x60
102856da0:	str	x5, [sp, #0x70]
102856da4:	tbnz	w6, #0x0, 0x102856db8
102856da8:	mov	x0, x5
102856dac:	bl	0x10009a550
102856db0:	ldp	x0, x1, [sp, #0x98]
102856db4:	ldr	x2, [sp, #0xa8]
102856db8:	ldr	x4, [x0, #0xe8]
102856dbc:	adrp	x0, 22796 ; 0x108162000
102856dc0:	add	x0, x0, #0xc20
102856dc4:	mov	x3, x2
102856dc8:	mov	x2, x1
102856dcc:	mov	x1, x4
102856dd0:	bl	0x10000aaa0
102856dd4:	tbz	w1, #0x0, 0x102856e18
102856dd8:	ldr	x4, [x0]
102856ddc:	ldr	x5, [sp, #0x98]
102856de0:	ldp	x6, x7, [x5, #0xc0]
102856de4:	cmp	x7, x4
102856de8:	b.ls	0x102856f50
102856dec:	adrp	x27, 39516 ; 0x10c2b2000
102856df0:	ldr	w7, [x27, #0x360]
102856df4:	cbnz	w7, 0x102856e00
102856df8:	ldr	x8, [sp, #0xb0]
102856dfc:	b	0x102856e10
102856e00:	ldr	x7, [x6, x4, lsl #3]
102856e04:	bl	0x100091de0
102856e08:	ldr	x8, [sp, #0xb0]
102856e0c:	stp	x8, x7, [x25]
102856e10:	str	x8, [x6, x4, lsl #3]
102856e14:	b	0x102856eb8
102856e18:	ldr	x5, [sp, #0x98]
102856e1c:	ldp	x0, x6, [x5, #0xc0]
102856e20:	str	x6, [sp, #0x50]
102856e24:	ldr	x2, [x5, #0xd0]
102856e28:	add	x1, x6, #0x1
102856e2c:	cmp	x2, x1
102856e30:	b.hs	0x102856e68
102856e34:	orr	x3, xzr, #0x1
102856e38:	adrp	x4, 21654 ; 0x107cec000
102856e3c:	add	x4, x4, #0xd0
102856e40:	bl	0x10008c680
102856e44:	ldr	x5, [sp, #0x98]
102856e48:	str	x2, [x5, #0xd0]
102856e4c:	adrp	x27, 39516 ; 0x10c2b2000
102856e50:	ldr	w6, [x27, #0x360]
102856e54:	cbz	w6, 0x102856e64
102856e58:	ldr	x4, [x5, #0xc0]
102856e5c:	bl	0x100091de0
102856e60:	stp	x0, x4, [x25]
102856e64:	str	x0, [x5, #0xc0]
102856e68:	str	x1, [x5, #0xc8]
102856e6c:	sub	x4, x1, #0x1
102856e70:	adrp	x27, 39516 ; 0x10c2b2000
102856e74:	ldr	w7, [x27, #0x360]
102856e78:	cbnz	w7, 0x102856e84
102856e7c:	ldr	x8, [sp, #0xb0]
102856e80:	b	0x102856e94
102856e84:	ldr	x7, [x0, x4, lsl #3]
102856e88:	bl	0x100091de0
102856e8c:	ldr	x8, [sp, #0xb0]
102856e90:	stp	x8, x7, [x25]
102856e94:	str	x8, [x0, x4, lsl #3]
102856e98:	ldr	x1, [x5, #0xe8]
102856e9c:	adrp	x0, 22796 ; 0x108162000
102856ea0:	add	x0, x0, #0xc20
102856ea4:	ldp	x2, x3, [sp, #0xa0]
102856ea8:	bl	0x10000ad40
102856eac:	ldr	x4, [sp, #0x50]
102856eb0:	str	x4, [x0]
102856eb4:	ldr	x5, [sp, #0x98]
102856eb8:	str	x4, [sp, #0x58]
102856ebc:	add	x0, x5, #0xb0
102856ec0:	add	x1, sp, #0x58
102856ec4:	orr	x2, xzr, #0x1
102856ec8:	mov	x3, x2
102856ecc:	bl	0x102859750
102856ed0:	ldr	x4, [sp, #0x98]
102856ed4:	ldr	x4, [x4, #0xf0]
102856ed8:	nop
102856edc:	nop
102856ee0:	adrp	x27, 39512 ; 0x10c2ae000
102856ee4:	ldrb	w5, [x27, #0x78e]
102856ee8:	tbz	w5, #0x0, 0x102856f00
102856eec:	mov	x2, #-0x1
102856ef0:	ldr	x3, [sp, #0x78]
102856ef8:	add	x1, x1, x2
102856efc:	b	0x102856f18
102856f00:	mov	x2, #-0x1
102856f04:	ldr	x3, [sp, #0x78]
102856f08:	ldaxr	w1, [x3]
102856f0c:	add	x1, x1, x2
102856f10:	stlxr	w27, w1, [x3]
102856f14:	cbnz	x27, 0x102856f08
102856f18:	cbz	w1, 0x102856f2c
102856f1c:	stp	x4, x0, [sp, #0x60]
102856f20:	ldr	x0, [sp, #0x70]
102856f24:	bl	0x10009a8c0
102856f28:	ldp	x4, x0, [sp, #0x60]
102856f2c:	nop
102856f30:	cbz	x4, 0x102856f44
102856f34:	str	x0, [sp, #0x80]
102856f38:	mov	x0, x4
102856f3c:	add	x1, sp, #0x80
102856f40:	bl	0x100019290
102856f44:	ldur	x29, [sp, #-0x8]
102856f48:	ldr	x30, [sp], #0x90
102856f4c:	ret
102856f50:	bl	0x1000920b0
102856f54:	nop
102856f58:	stp	x0, x1, [sp, #0x8]
102856f5c:	stp	x2, x3, [sp, #0x18]
102856f60:	mov	x3, x30
102856f64:	bl	0x10008fe50
102856f68:	ldp	x0, x1, [sp, #0x8]
102856f6c:	ldp	x2, x3, [sp, #0x18]
102856f70:	b	0x102856d20
102856f74:	udf	#0x0
102856f78:	udf	#0x0
102856f7c:	udf	#0x0

# ====== 0x102856f80  google3/third_party/jetski/enterprise/enterprise.(*session).answer ======
102856f80:	ldr	x16, [x28, #0x10]
102856f84:	sub	x17, sp, #0x60
102856f88:	cmp	x17, x16
102856f8c:	b.ls	0x1028571ac
102856f90:	str	x30, [sp, #-0xe0]!
102856f94:	stur	x29, [sp, #-0x8]
102856f98:	sub	x29, sp, #0x8
102856f9c:	ldrsb	x27, [x0]
102856fa0:	add	x3, x0, #0x60
102856fa4:	adrp	x27, 39512 ; 0x10c2ae000
102856fa8:	ldrb	w4, [x27, #0x78e]
102856fac:	tbz	w4, #0x0, 0x102856fc8
102856fb0:	orr	x4, xzr, #0x1
102856fb4:	mov	w27, wzr
102856fbc:	cmp	w27, wzr
102856fc0:	cset	x5, eq
102856fc4:	b	0x102856fe4
102856fc8:	orr	x4, xzr, #0x1
102856fcc:	ldaxr	w27, [x3]
102856fd0:	cmp	w27, wzr
102856fd4:	b.ne	0x102856fe0
102856fd8:	stlxr	w27, w4, [x3]
102856fdc:	cbnz	x27, 0x102856fcc
102856fe0:	cset	x5, eq
102856fe4:	stp	x0, x1, [sp, #0xe8]
102856fe8:	str	x3, [sp, #0x50]
102856fec:	add	x4, x0, #0x60
102856ff0:	str	x4, [sp, #0x48]
102856ff4:	tbnz	w5, #0x0, 0x102857004
102856ff8:	mov	x0, x4
102856ffc:	bl	0x10009a550
102857000:	ldp	x0, x1, [sp, #0xe8]
102857004:	cbz	x1, 0x102857010
102857008:	ldr	w5, [x1, #0x18]
10285700c:	b	0x102857014
102857010:	mov	x5, xzr
102857014:	str	w5, [sp, #0x34]
102857018:	ldr	x1, [x0, #0xe8]
10285701c:	add	x2, sp, #0x78
102857020:	stp	xzr, xzr, [x2]
102857024:	stp	xzr, xzr, [x2, #0x10]
102857028:	stp	xzr, xzr, [x2, #0x20]
10285702c:	stp	xzr, xzr, [x2, #0x30]
102857030:	stp	xzr, xzr, [x2, #0x40]
102857034:	stp	xzr, xzr, [x2, #0x50]
102857038:	adrp	x0, 22795 ; 0x108162000
10285703c:	add	x0, x0, #0xc20
102857040:	bl	0x100025010
102857044:	b	0x102857050
102857048:	add	x0, sp, #0x78
10285704c:	bl	0x100025080
102857050:	ldp	x4, x5, [sp, #0x78]
102857054:	cbz	x4, 0x102857070
102857058:	ldp	x1, x2, [x4]
10285705c:	ldr	x4, [x5]
102857060:	ldr	w5, [sp, #0x34]
102857064:	cmp	x5, x4
102857068:	b.ne	0x102857048
10285706c:	b	0x102857078
102857070:	mov	x2, xzr
102857074:	mov	x1, xzr
102857078:	nop
10285707c:	nop
102857080:	adrp	x27, 39511 ; 0x10c2ae000
102857084:	ldrb	w4, [x27, #0x78e]
102857088:	tbz	w4, #0x0, 0x1028570a0
10285708c:	mov	x4, #-0x1
102857090:	ldr	x5, [sp, #0x50]
102857098:	add	x6, x6, x4
10285709c:	b	0x1028570b8
1028570a0:	mov	x4, #-0x1
1028570a4:	ldr	x5, [sp, #0x50]
1028570a8:	ldaxr	w6, [x5]
1028570ac:	add	x6, x6, x4
1028570b0:	stlxr	w27, w6, [x5]
1028570b4:	cbnz	x27, 0x1028570a8
1028570b8:	cbz	w6, 0x1028570d0
1028570bc:	stp	x2, x1, [sp, #0x38]
1028570c0:	ldr	x0, [sp, #0x48]
1028570c4:	mov	x1, x6
1028570c8:	bl	0x10009a8c0
1028570cc:	ldp	x2, x1, [sp, #0x38]
1028570d0:	cbz	x2, 0x1028570e8
1028570d4:	ldr	x4, [sp, #0xe8]
1028570d8:	add	x0, x4, #0x50
1028570dc:	ldr	x3, [sp, #0xf0]
1028570e0:	bl	0x1028575b0
1028570e4:	tbnz	w0, #0x0, 0x102857198
1028570e8:	ldr	x0, [sp, #0xf0]
1028570ec:	cbz	x0, 0x1028570f8
1028570f0:	ldr	w2, [x0, #0x18]
1028570f4:	b	0x1028570fc
1028570f8:	mov	x2, xzr
1028570fc:	str	w2, [sp, #0x30]
102857100:	add	x2, sp, #0x58
102857104:	stp	xzr, xzr, [x2]
102857108:	stp	xzr, xzr, [x2, #0x10]
10285710c:	ldr	x2, [sp, #0xe8]
102857110:	ldp	x0, x1, [x2, #0x20]
102857114:	bl	0x100086fc0
102857118:	adrp	x2, 23461 ; 0x1083fc000
10285711c:	add	x2, x2, #0xdc8
102857120:	stp	x2, x0, [sp, #0x58]
102857124:	ldr	w0, [sp, #0x30]
102857128:	bl	0x10001dac0
10285712c:	adrp	x2, 23461 ; 0x1083fc000
102857130:	add	x2, x2, #0xf48
102857134:	stp	x2, x0, [sp, #0x68]
102857138:	adrp	x0, 3273 ; 0x103520000
10285713c:	add	x0, x0, #0xaa
102857140:	mov	x1, #0x35
102857144:	add	x2, sp, #0x58
102857148:	orr	x3, xzr, #0x2
10285714c:	mov	x4, x3
102857150:	bl	0x10010f4d0
102857154:	cbnz	x0, 0x10285718c
102857158:	nop
10285715c:	orr	x0, xzr, #0x10
102857160:	adrp	x1, 24017 ; 0x108628000
102857164:	add	x1, x1, #0xa78
102857168:	orr	x2, xzr, #0x1
10285716c:	bl	0x100021d10
102857170:	adrp	x3, 3273 ; 0x103520000
102857174:	add	x3, x3, #0xaa
102857178:	mov	x4, #0x35
10285717c:	stp	x3, x4, [x0]
102857180:	mov	x1, x0
102857184:	adrp	x0, 26335 ; 0x108f36000
102857188:	add	x0, x0, #0xfe8
10285718c:	ldur	x29, [sp, #-0x8]
102857190:	ldr	x30, [sp], #0xe0
102857194:	ret
102857198:	mov	x0, xzr
10285719c:	mov	x1, xzr
1028571a0:	ldur	x29, [sp, #-0x8]
1028571a4:	ldr	x30, [sp], #0xe0
1028571a8:	ret
1028571ac:	stp	x0, x1, [sp, #0x8]
1028571b0:	mov	x3, x30
1028571b4:	bl	0x10008fe50
1028571b8:	ldp	x0, x1, [sp, #0x8]
1028571bc:	b	0x102856f80

# ====== 0x1028571c0  google3/third_party/jetski/enterprise/enterprise.(*localStep).Show ======
1028571c0:	ldr	x16, [x28, #0x10]
1028571c4:	cmp	sp, x16
1028571c8:	b.ls	0x102857240
1028571cc:	str	x30, [sp, #-0x30]!
1028571d0:	stur	x29, [sp, #-0x8]
1028571d4:	sub	x29, sp, #0x8
1028571d8:	str	x0, [sp, #0x38]
1028571dc:	adrp	x0, 26336 ; 0x108f37000
1028571e0:	add	x0, x0, #0xb08
1028571e4:	mov	x1, x3
1028571e8:	bl	0x1003f8d20
1028571ec:	adrp	x2, 26336 ; 0x108f37000
1028571f0:	add	x2, x2, #0xb08
1028571f4:	cmp	x0, x2
1028571f8:	b.ne	0x102857228
1028571fc:	ldr	x4, [sp, #0x38]
102857200:	ldp	x0, x5, [x4]
102857204:	ldr	x2, [x4, #0x10]
102857208:	mov	x3, x1
10285720c:	mov	x1, x5
102857210:	bl	0x102856d20
102857214:	mov	x0, xzr
102857218:	mov	x1, xzr
10285721c:	ldur	x29, [sp, #-0x8]
102857220:	ldr	x30, [sp], #0x30
102857224:	ret
102857228:	adrp	x1, 21653 ; 0x107cec000
10285722c:	add	x1, x1, #0xd0
102857230:	adrp	x2, 23844 ; 0x10857b000
102857234:	add	x2, x2, #0x940
102857238:	bl	0x10001d830
10285723c:	nop
102857240:	stp	x0, x1, [sp, #0x8]
102857244:	stp	x2, x3, [sp, #0x18]
102857248:	mov	x3, x30
10285724c:	bl	0x10008fe50
102857250:	ldp	x0, x1, [sp, #0x8]
102857254:	ldp	x2, x3, [sp, #0x18]
102857258:	b	0x1028571c0
10285725c:	udf	#0x0

# ====== 0x102857260  google3/third_party/jetski/enterprise/enterprise.(*localStep).Ask ======
102857260:	ldr	x16, [x28, #0x10]
102857264:	cmp	sp, x16
102857268:	b.ls	0x1028572b8
10285726c:	str	x30, [sp, #-0x70]!
102857270:	stur	x29, [sp, #-0x8]
102857274:	sub	x29, sp, #0x8
102857278:	stp	x1, x2, [sp, #0x80]
10285727c:	adrp	x6, 4 ; 0x10285b000
102857280:	add	x6, x6, #0x970
102857284:	stp	x6, x0, [sp, #0x40]
102857288:	stp	x1, x2, [sp, #0x50]
10285728c:	str	x3, [sp, #0x60]
102857290:	ldp	x6, x3, [x0]
102857294:	ldrsb	x27, [x6]
102857298:	add	x6, x6, #0x50
10285729c:	ldr	x4, [x0, #0x10]
1028572a0:	mov	x0, x6
1028572a4:	add	x5, sp, #0x40
1028572a8:	bl	0x1028572e0
1028572ac:	ldur	x29, [sp, #-0x8]
1028572b0:	ldr	x30, [sp], #0x70
1028572b4:	ret
1028572b8:	stp	x0, x1, [sp, #0x8]
1028572bc:	stp	x2, x3, [sp, #0x18]
1028572c0:	mov	x3, x30
1028572c4:	bl	0x10008fe50
1028572c8:	ldp	x0, x1, [sp, #0x8]
1028572cc:	ldp	x2, x3, [sp, #0x18]
1028572d0:	b	0x102857260
1028572d4:	udf	#0x0
1028572d8:	udf	#0x0
1028572dc:	udf	#0x0

# ====== 0x1028572e0  google3/third_party/jetski/enterprise/enterprise.(*prompts).ask ======
1028572e0:	ldr	x16, [x28, #0x10]
1028572e4:	sub	x17, sp, #0x40
1028572e8:	cmp	x17, x16
1028572ec:	b.ls	0x10285758c
1028572f0:	str	x30, [sp, #-0xc0]!
1028572f4:	stur	x29, [sp, #-0x8]
1028572f8:	sub	x29, sp, #0x8
1028572fc:	str	xzr, [sp, #0xb0]
102857300:	str	x0, [sp, #0xc8]
102857304:	str	x5, [sp, #0xf0]
102857308:	str	x2, [sp, #0xd8]
10285730c:	stp	x3, x4, [sp, #0xe0]
102857310:	str	x1, [sp, #0xd0]
102857314:	strb	wzr, [sp, #0x3f]
102857318:	str	xzr, [sp, #0x58]
10285731c:	stp	xzr, xzr, [sp, #0x48]
102857320:	adrp	x0, 22419 ; 0x107fea000
102857324:	add	x0, x0, #0x588
102857328:	orr	x1, xzr, #0x1
10285732c:	bl	0x1000179f0
102857330:	ldr	x2, [sp, #0xc8]
102857334:	ldrsb	x27, [x2]
102857338:	nop
10285733c:	adrp	x27, 39511 ; 0x10c2ae000
102857340:	ldrb	w3, [x27, #0x78e]
102857344:	tbz	w3, #0x0, 0x102857360
102857348:	orr	x4, xzr, #0x1
10285734c:	mov	w27, wzr
102857354:	cmp	w27, wzr
102857358:	cset	x5, eq
10285735c:	b	0x10285737c
102857360:	orr	x4, xzr, #0x1
102857364:	ldaxr	w27, [x2]
102857368:	cmp	w27, wzr
10285736c:	b.ne	0x102857378
102857370:	stlxr	w27, w4, [x2]
102857374:	cbnz	x27, 0x102857364
102857378:	cset	x5, eq
10285737c:	str	x0, [sp, #0x60]
102857380:	tbnz	w5, #0x0, 0x102857390
102857384:	mov	x0, x2
102857388:	bl	0x10009a550
10285738c:	ldr	x2, [sp, #0xc8]
102857390:	ldr	x4, [x2, #0x8]
102857394:	cbnz	x4, 0x1028573c8
102857398:	bl	0x1000876c0
10285739c:	adrp	x27, 39515 ; 0x10c2b2000
1028573a0:	ldr	w1, [x27, #0x360]
1028573a4:	cbnz	w1, 0x1028573b0
1028573a8:	ldr	x4, [sp, #0xc8]
1028573ac:	b	0x1028573c0
1028573b0:	ldr	x4, [sp, #0xc8]
1028573b4:	ldr	x5, [x4, #0x8]
1028573b8:	bl	0x100091de0
1028573bc:	stp	x0, x5, [x25]
1028573c0:	str	x0, [x4, #0x8]
1028573c4:	mov	x2, x4
1028573c8:	ldr	x1, [x2, #0x8]
1028573cc:	adrp	x0, 22792 ; 0x10815f000
1028573d0:	add	x0, x0, #0x788
1028573d4:	ldp	x2, x3, [sp, #0xe0]
1028573d8:	bl	0x10000ad40
1028573dc:	adrp	x27, 39515 ; 0x10c2b2000
1028573e0:	ldr	w4, [x27, #0x360]
1028573e4:	cbnz	w4, 0x1028573f0
1028573e8:	ldr	x3, [sp, #0x60]
1028573ec:	b	0x102857400
1028573f0:	ldr	x2, [x0]
1028573f4:	bl	0x100091de0
1028573f8:	ldr	x3, [sp, #0x60]
1028573fc:	stp	x3, x2, [x25]
102857400:	str	x3, [x0]
102857404:	nop
102857408:	nop
10285740c:	adrp	x27, 39511 ; 0x10c2ae000
102857410:	ldrb	w2, [x27, #0x78e]
102857414:	tbz	w2, #0x0, 0x10285742c
102857418:	mov	x2, #-0x1
10285741c:	ldr	x0, [sp, #0xc8]
102857424:	add	x1, x1, x2
102857428:	b	0x102857444
10285742c:	mov	x2, #-0x1
102857430:	ldr	x0, [sp, #0xc8]
102857434:	ldaxr	w1, [x0]
102857438:	add	x1, x1, x2
10285743c:	stlxr	w27, w1, [x0]
102857440:	cbnz	x27, 0x102857434
102857444:	cbz	w1, 0x102857450
102857448:	bl	0x10009a8c0
10285744c:	ldr	x0, [sp, #0xc8]
102857450:	adrp	x1, 4 ; 0x10285b000
102857454:	add	x1, x1, #0x9b0
102857458:	stp	x1, x0, [sp, #0x88]
10285745c:	ldr	x0, [sp, #0xe8]
102857460:	str	x0, [sp, #0xa0]
102857464:	ldr	x0, [sp, #0xe0]
102857468:	str	x0, [sp, #0x98]
10285746c:	add	x0, sp, #0x88
102857470:	str	x0, [sp, #0xb0]
102857474:	orr	x0, xzr, #0x1
102857478:	strb	w0, [sp, #0x3f]
10285747c:	ldr	x26, [sp, #0xf0]
102857480:	ldr	x0, [x26]
102857484:	blr	x0
102857488:	cbnz	x0, 0x102857548
10285748c:	str	xzr, [sp, #0xa8]
102857490:	ldr	x1, [sp, #0xd0]
102857494:	ldr	x1, [x1, #0x20]
102857498:	ldr	x0, [sp, #0xd8]
10285749c:	blr	x1
1028574a0:	add	x1, sp, #0x68
1028574a4:	stp	xzr, xzr, [x1]
1028574a8:	stp	xzr, xzr, [x1, #0x10]
1028574ac:	ldr	x1, [sp, #0x60]
1028574b0:	add	x2, sp, #0xa8
1028574b4:	stp	x1, x2, [sp, #0x78]
1028574b8:	str	x0, [sp, #0x68]
1028574bc:	add	x0, sp, #0x68
1028574c0:	add	x1, sp, #0x40
1028574c4:	mov	x2, xzr
1028574c8:	mov	x3, xzr
1028574cc:	orr	x4, xzr, #0x2
1028574d0:	orr	x5, xzr, #0x1
1028574d4:	bl	0x100063570
1028574d8:	cbnz	x0, 0x102857518
1028574dc:	ldr	x1, [sp, #0xd0]
1028574e0:	ldr	x1, [x1, #0x28]
1028574e4:	ldr	x0, [sp, #0xd8]
1028574e8:	blr	x1
1028574ec:	str	xzr, [sp, #0x58]
1028574f0:	stp	x0, x1, [sp, #0x48]
1028574f4:	strb	wzr, [sp, #0x3f]
1028574f8:	ldr	x26, [sp, #0xb0]
1028574fc:	ldr	x1, [x26]
102857500:	blr	x1
102857504:	ldp	x1, x2, [sp, #0x48]
102857508:	ldr	x0, [sp, #0x58]
10285750c:	ldur	x29, [sp, #-0x8]
102857510:	ldr	x30, [sp], #0xc0
102857514:	ret
102857518:	ldr	x0, [sp, #0xa8]
10285751c:	str	x0, [sp, #0x58]
102857520:	stp	xzr, xzr, [sp, #0x48]
102857524:	strb	wzr, [sp, #0x3f]
102857528:	ldr	x26, [sp, #0xb0]
10285752c:	ldr	x0, [x26]
102857530:	blr	x0
102857534:	ldp	x1, x2, [sp, #0x48]
102857538:	ldr	x0, [sp, #0x58]
10285753c:	ldur	x29, [sp, #-0x8]
102857540:	ldr	x30, [sp], #0xc0
102857544:	ret
102857548:	str	xzr, [sp, #0x58]
10285754c:	stp	x0, x1, [sp, #0x48]
102857550:	strb	wzr, [sp, #0x3f]
102857554:	ldr	x26, [sp, #0xb0]
102857558:	ldr	x0, [x26]
10285755c:	blr	x0
102857560:	ldp	x1, x2, [sp, #0x48]
102857564:	ldr	x0, [sp, #0x58]
102857568:	ldur	x29, [sp, #-0x8]
10285756c:	ldr	x30, [sp], #0xc0
102857570:	ret
102857574:	bl	0x10004cdc0
102857578:	ldr	x0, [sp, #0x58]
10285757c:	ldp	x1, x2, [sp, #0x48]
102857580:	ldur	x29, [sp, #-0x8]
102857584:	ldr	x30, [sp], #0xc0
102857588:	ret
10285758c:	stp	x0, x1, [sp, #0x8]
102857590:	stp	x2, x3, [sp, #0x18]
102857594:	stp	x4, x5, [sp, #0x28]
102857598:	mov	x3, x30
10285759c:	bl	0x10008fe50
1028575a0:	ldp	x0, x1, [sp, #0x8]
1028575a4:	ldp	x2, x3, [sp, #0x18]
1028575a8:	ldp	x4, x5, [sp, #0x28]
1028575ac:	b	0x1028572e0

# ====== 0x1028575b0  google3/third_party/jetski/enterprise/enterprise.(*prompts).answer ======
1028575b0:	ldr	x16, [x28, #0x10]
1028575b4:	cmp	sp, x16
1028575b8:	b.ls	0x1028576cc
1028575bc:	str	x30, [sp, #-0x60]!
1028575c0:	stur	x29, [sp, #-0x8]
1028575c4:	sub	x29, sp, #0x8
1028575c8:	str	x1, [sp, #0x70]
1028575cc:	str	xzr, [sp, #0x50]
1028575d0:	strb	wzr, [sp, #0x37]
1028575d4:	strb	wzr, [sp, #0x35]
1028575d8:	ldrsb	x27, [x0]
1028575dc:	nop
1028575e0:	adrp	x27, 39511 ; 0x10c2ae000
1028575e4:	ldrb	w4, [x27, #0x78e]
1028575e8:	tbz	w4, #0x0, 0x102857604
1028575ec:	orr	x4, xzr, #0x1
1028575f0:	mov	w27, wzr
1028575f8:	cmp	w27, wzr
1028575fc:	cset	x5, eq
102857600:	b	0x102857620
102857604:	orr	x4, xzr, #0x1
102857608:	ldaxr	w27, [x0]
10285760c:	cmp	w27, wzr
102857610:	b.ne	0x10285761c
102857614:	stlxr	w27, w4, [x0]
102857618:	cbnz	x27, 0x102857608
10285761c:	cset	x5, eq
102857620:	str	x3, [sp, #0x80]
102857624:	tbnz	w5, #0x0, 0x10285763c
102857628:	str	x0, [sp, #0x68]
10285762c:	stp	x1, x2, [sp, #0x70]
102857630:	bl	0x10009a550
102857634:	ldp	x0, x1, [sp, #0x68]
102857638:	ldr	x2, [sp, #0x78]
10285763c:	adrp	x4, 4 ; 0x10285b000
102857640:	add	x4, x4, #0xab0
102857644:	stp	x4, x0, [sp, #0x38]
102857648:	add	x4, sp, #0x38
10285764c:	str	x4, [sp, #0x50]
102857650:	orr	x4, xzr, #0x1
102857654:	strb	w4, [sp, #0x37]
102857658:	ldr	x4, [x0, #0x8]
10285765c:	adrp	x0, 22792 ; 0x10815f000
102857660:	add	x0, x0, #0x788
102857664:	mov	x3, x2
102857668:	mov	x2, x1
10285766c:	mov	x1, x4
102857670:	bl	0x10000aaa0
102857674:	tbz	w1, #0x0, 0x102857694
102857678:	strb	w1, [sp, #0x36]
10285767c:	ldr	x0, [x0]
102857680:	ldr	x2, [sp, #0x80]
102857684:	str	x2, [sp, #0x48]
102857688:	add	x1, sp, #0x48
10285768c:	bl	0x100019290
102857690:	ldrb	w1, [sp, #0x36]
102857694:	strb	w1, [sp, #0x35]
102857698:	strb	wzr, [sp, #0x37]
10285769c:	ldr	x26, [sp, #0x50]
1028576a0:	ldr	x0, [x26]
1028576a4:	blr	x0
1028576a8:	ldrb	w0, [sp, #0x35]
1028576ac:	ldur	x29, [sp, #-0x8]
1028576b0:	ldr	x30, [sp], #0x60
1028576b4:	ret
1028576b8:	bl	0x10004cdc0
1028576bc:	ldrb	w0, [sp, #0x35]
1028576c0:	ldur	x29, [sp, #-0x8]
1028576c4:	ldr	x30, [sp], #0x60
1028576c8:	ret
1028576cc:	stp	x0, x1, [sp, #0x8]
1028576d0:	stp	x2, x3, [sp, #0x18]
1028576d4:	mov	x3, x30
1028576d8:	bl	0x10008fe50
1028576dc:	ldp	x0, x1, [sp, #0x8]
1028576e0:	ldp	x2, x3, [sp, #0x18]
1028576e4:	b	0x1028575b0
1028576e8:	udf	#0x0
1028576ec:	udf	#0x0

# ====== 0x1028576f0  google3/third_party/jetski/enterprise/enterprise.(*session).read ======
1028576f0:	ldr	x16, [x28, #0x10]
1028576f4:	cmp	sp, x16
1028576f8:	b.ls	0x102857900
1028576fc:	str	x30, [sp, #-0x70]!
102857700:	stur	x29, [sp, #-0x8]
102857704:	sub	x29, sp, #0x8
102857708:	str	xzr, [sp, #0x60]
10285770c:	str	x0, [sp, #0x78]
102857710:	stp	x3, x4, [sp, #0x90]
102857714:	stp	x1, x2, [sp, #0x80]
102857718:	strb	wzr, [sp, #0x3f]
10285771c:	b	0x102857730
102857720:	mov	x1, x0
102857724:	mov	x0, x5
102857728:	bl	0x102856c00
10285772c:	ldr	x3, [sp, #0x90]
102857730:	ldr	x1, [x3, #0x20]
102857734:	ldr	x0, [sp, #0x98]
102857738:	blr	x1
10285773c:	cbnz	x1, 0x102857808
102857740:	ldr	x5, [sp, #0x78]
102857744:	ldr	x6, [x5, #0x38]
102857748:	cbz	x6, 0x102857770
10285774c:	ldp	x6, x7, [x6, #0x8]
102857750:	adrp	x8, 26361 ; 0x108f50000
102857754:	add	x8, x8, #0x308
102857758:	cmp	x6, x8
10285775c:	b.eq	0x102857764
102857760:	mov	x7, xzr
102857764:	b.ne	0x102857770
102857768:	ldr	x6, [x7]
10285776c:	b	0x102857774
102857770:	mov	x6, xzr
102857774:	cbz	x6, 0x102857720
102857778:	str	x0, [sp, #0x40]
10285777c:	ldr	x6, [x6, #0x10]
102857780:	cbz	x6, 0x10285778c
102857784:	ldp	x3, x4, [x6]
102857788:	b	0x102857794
10285778c:	mov	x4, xzr
102857790:	mov	x3, xzr
102857794:	mov	x0, x5
102857798:	ldp	x1, x2, [sp, #0x80]
10285779c:	bl	0x102857930
1028577a0:	str	x0, [sp, #0x48]
1028577a4:	orr	x0, xzr, #0x10
1028577a8:	adrp	x1, 24229 ; 0x1086fc000
1028577ac:	add	x1, x1, #0xcd8
1028577b0:	orr	x2, xzr, #0x1
1028577b4:	bl	0x100021d10
1028577b8:	adrp	x5, 5 ; 0x10285c000
1028577bc:	add	x5, x5, #0x7d0
1028577c0:	str	x5, [x0]
1028577c4:	adrp	x27, 39515 ; 0x10c2b2000
1028577c8:	ldr	w5, [x27, #0x360]
1028577cc:	cbnz	w5, 0x1028577d8
1028577d0:	ldr	x5, [sp, #0x78]
1028577d4:	b	0x1028577e4
1028577d8:	bl	0x100091dd0
1028577dc:	ldr	x5, [sp, #0x78]
1028577e0:	str	x5, [x25]
1028577e4:	str	x5, [x0, #0x8]
1028577e8:	ldp	x1, x2, [sp, #0x80]
1028577ec:	ldr	x3, [sp, #0x40]
1028577f0:	mov	x4, x0
1028577f4:	ldr	x0, [sp, #0x48]
1028577f8:	bl	0x1028522e0
1028577fc:	ldr	x0, [sp, #0x40]
102857800:	ldr	x5, [sp, #0x78]
102857804:	b	0x102857720
102857808:	ldr	x3, [sp, #0x78]
10285780c:	ldrsb	x27, [x3]
102857810:	add	x4, x3, #0x60
102857814:	adrp	x27, 39511 ; 0x10c2ae000
102857818:	ldrb	w5, [x27, #0x78e]
10285781c:	tbz	w5, #0x0, 0x102857838
102857820:	orr	x5, xzr, #0x1
102857824:	mov	w27, wzr
10285782c:	cmp	w27, wzr
102857830:	cset	x6, eq
102857834:	b	0x102857854
102857838:	orr	x5, xzr, #0x1
10285783c:	ldaxr	w27, [x4]
102857840:	cmp	w27, wzr
102857844:	b.ne	0x102857850
102857848:	stlxr	w27, w5, [x4]
10285784c:	cbnz	x27, 0x10285783c
102857850:	cset	x6, eq
102857854:	tbnz	w6, #0x0, 0x102857864
102857858:	add	x0, x3, #0x60
10285785c:	bl	0x10009a550
102857860:	ldr	x3, [sp, #0x78]
102857864:	add	x4, x3, #0x60
102857868:	adrp	x5, 4 ; 0x10285b000
10285786c:	add	x5, x5, #0xb20
102857870:	stp	x5, x4, [sp, #0x50]
102857874:	add	x4, sp, #0x50
102857878:	str	x4, [sp, #0x60]
10285787c:	orr	x4, xzr, #0x1
102857880:	strb	w4, [sp, #0x3f]
102857884:	ldp	x0, x1, [x3, #0x68]
102857888:	ldr	x4, [sp, #0x90]
10285788c:	cmp	x4, x0
102857890:	b.ne	0x1028578d4
102857894:	ldr	x2, [sp, #0x98]
102857898:	bl	0x100014190
10285789c:	tbz	w0, #0x0, 0x1028578d4
1028578a0:	ldr	x0, [sp, #0x78]
1028578a4:	ldr	x26, [x0, #0x78]
1028578a8:	ldr	x0, [x26]
1028578ac:	blr	x0
1028578b0:	ldr	x0, [sp, #0x78]
1028578b4:	str	xzr, [x0, #0x68]
1028578b8:	adrp	x27, 39515 ; 0x10c2b2000
1028578bc:	ldr	w1, [x27, #0x360]
1028578c0:	cbz	w1, 0x1028578d0
1028578c4:	ldr	x1, [x0, #0x70]
1028578c8:	bl	0x100091dd0
1028578cc:	str	x1, [x25]
1028578d0:	str	xzr, [x0, #0x70]
1028578d4:	strb	wzr, [sp, #0x3f]
1028578d8:	ldr	x26, [sp, #0x60]
1028578dc:	ldr	x0, [x26]
1028578e0:	blr	x0
1028578e4:	ldur	x29, [sp, #-0x8]
1028578e8:	ldr	x30, [sp], #0x70
1028578ec:	ret
1028578f0:	bl	0x10004cdc0
1028578f4:	ldur	x29, [sp, #-0x8]
1028578f8:	ldr	x30, [sp], #0x70
1028578fc:	ret
102857900:	stp	x0, x1, [sp, #0x8]
102857904:	stp	x2, x3, [sp, #0x18]
102857908:	str	x4, [sp, #0x28]
10285790c:	mov	x3, x30
102857910:	bl	0x10008fe50
102857914:	ldp	x0, x1, [sp, #0x8]
102857918:	ldp	x2, x3, [sp, #0x18]
10285791c:	ldr	x4, [sp, #0x28]
102857920:	b	0x1028576f0
102857924:	udf	#0x0
102857928:	udf	#0x0
10285792c:	udf	#0x0

# ====== 0x102857930  google3/third_party/jetski/enterprise/enterprise.(*session).localOps ======
102857930:	ldr	x16, [x28, #0x10]
102857934:	sub	x17, sp, #0x40
102857938:	cmp	x17, x16
10285793c:	b.ls	0x102857c88
102857940:	str	x30, [sp, #-0xc0]!
102857944:	stur	x29, [sp, #-0x8]
102857948:	sub	x29, sp, #0x8
10285794c:	stp	x1, x2, [sp, #0xd0]
102857950:	str	x3, [sp, #0xe0]
102857954:	str	xzr, [sp, #0xb0]
102857958:	strb	wzr, [sp, #0x57]
10285795c:	str	xzr, [sp, #0x70]
102857960:	ldrsb	x27, [x0]
102857964:	add	x6, x0, #0x60
102857968:	adrp	x27, 39511 ; 0x10c2ae000
10285796c:	ldrb	w7, [x27, #0x78e]
102857970:	tbz	w7, #0x0, 0x10285798c
102857974:	orr	x7, xzr, #0x1
102857978:	mov	w27, wzr
102857980:	cmp	w27, wzr
102857984:	cset	x8, eq
102857988:	b	0x1028579a8
10285798c:	orr	x7, xzr, #0x1
102857990:	ldaxr	w27, [x6]
102857994:	cmp	w27, wzr
102857998:	b.ne	0x1028579a4
10285799c:	stlxr	w27, w7, [x6]
1028579a0:	cbnz	x27, 0x102857990
1028579a4:	cset	x8, eq
1028579a8:	str	x0, [sp, #0xc8]
1028579ac:	stp	x3, x4, [sp, #0xe0]
1028579b0:	stp	x1, x2, [sp, #0xd0]
1028579b4:	tbnz	w8, #0x0, 0x1028579cc
1028579b8:	add	x0, x0, #0x60
1028579bc:	bl	0x10009a550
1028579c0:	ldp	x0, x1, [sp, #0xc8]
1028579c4:	ldp	x2, x3, [sp, #0xd8]
1028579c8:	ldr	x4, [sp, #0xe8]
1028579cc:	add	x6, x0, #0x60
1028579d0:	adrp	x7, 4 ; 0x10285b000
1028579d4:	add	x7, x7, #0xb90
1028579d8:	stp	x7, x6, [sp, #0xa0]
1028579dc:	add	x6, sp, #0xa0
1028579e0:	str	x6, [sp, #0xb0]
1028579e4:	orr	x6, xzr, #0x1
1028579e8:	strb	w6, [sp, #0x57]
1028579ec:	ldr	x6, [x0, #0xa0]
1028579f0:	cbz	x6, 0x1028579fc
1028579f4:	mov	x1, x0
1028579f8:	b	0x102857c4c
1028579fc:	ldr	x26, [x0, #0x48]
102857a00:	cbnz	x26, 0x102857a10
102857a04:	mov	x1, xzr
102857a08:	mov	x2, xzr
102857a0c:	b	0x102857b10
102857a10:	ldr	x6, [x26]
102857a14:	ldp	x7, x8, [x0, #0x20]
102857a18:	mov	x0, x1
102857a1c:	mov	x1, x2
102857a20:	mov	x2, x7
102857a24:	mov	x5, x4
102857a28:	mov	x4, x3
102857a2c:	mov	x3, x8
102857a30:	blr	x6
102857a34:	cbz	x2, 0x102857b0c
102857a38:	str	x3, [sp, #0x80]
102857a3c:	str	x2, [sp, #0x60]
102857a40:	str	x1, [sp, #0x78]
102857a44:	str	x0, [sp, #0x58]
102857a48:	orr	x0, xzr, #0x20
102857a4c:	adrp	x1, 22356 ; 0x107fab000
102857a50:	add	x1, x1, #0xb88
102857a54:	orr	x2, xzr, #0x1
102857a58:	bl	0x100022410
102857a5c:	str	x0, [sp, #0x98]
102857a60:	ldr	x3, [sp, #0xc8]
102857a64:	ldp	x0, x1, [x3, #0x20]
102857a68:	bl	0x100086fc0
102857a6c:	adrp	x3, 23461 ; 0x1083fc000
102857a70:	add	x3, x3, #0xdc8
102857a74:	ldr	x8, [sp, #0x98]
102857a78:	str	x3, [x8]
102857a7c:	adrp	x27, 39515 ; 0x10c2b2000
102857a80:	ldr	w3, [x27, #0x360]
102857a84:	cbz	w3, 0x102857a94
102857a88:	ldr	x11, [x8, #0x8]
102857a8c:	bl	0x100091de0
102857a90:	stp	x0, x11, [x25]
102857a94:	str	x0, [x8, #0x8]
102857a98:	ldr	x0, [sp, #0x60]
102857a9c:	cbz	x0, 0x102857aa8
102857aa0:	ldr	x2, [x0, #0x8]
102857aa4:	b	0x102857aac
102857aa8:	mov	x2, x0
102857aac:	str	x2, [x8, #0x10]
102857ab0:	adrp	x27, 39515 ; 0x10c2b2000
102857ab4:	ldr	w11, [x27, #0x360]
102857ab8:	cbnz	w11, 0x102857ac4
102857abc:	ldr	x12, [sp, #0x80]
102857ac0:	b	0x102857ad4
102857ac4:	ldr	x11, [x8, #0x18]
102857ac8:	bl	0x100091de0
102857acc:	ldr	x12, [sp, #0x80]
102857ad0:	stp	x12, x11, [x25]
102857ad4:	str	x12, [x8, #0x18]
102857ad8:	ldp	x0, x1, [sp, #0xd0]
102857adc:	orr	x2, xzr, #0x1
102857ae0:	orr	x3, xzr, #0x2
102857ae4:	mov	x4, xzr
102857ae8:	mov	x5, xzr
102857aec:	adrp	x6, 3355 ; 0x103572000
102857af0:	add	x6, x6, #0x871
102857af4:	mov	x7, #0x57
102857af8:	orr	x9, xzr, #0x2
102857afc:	mov	x10, x9
102857b00:	bl	0x10025ade0
102857b04:	ldr	x0, [sp, #0x58]
102857b08:	ldr	x1, [sp, #0x78]
102857b0c:	mov	x2, x0
102857b10:	str	x1, [sp, #0x78]
102857b14:	str	x2, [sp, #0x58]
102857b18:	orr	x0, xzr, #0x10
102857b1c:	adrp	x1, 24229 ; 0x1086fc000
102857b20:	add	x1, x1, #0xcd8
102857b24:	orr	x2, xzr, #0x1
102857b28:	bl	0x100021d10
102857b2c:	adrp	x3, 5 ; 0x10285c000
102857b30:	add	x3, x3, #0x6c0
102857b34:	str	x3, [x0]
102857b38:	adrp	x27, 39515 ; 0x10c2b2000
102857b3c:	ldr	w3, [x27, #0x360]
102857b40:	cbnz	w3, 0x102857b4c
102857b44:	ldr	x3, [sp, #0xc8]
102857b48:	b	0x102857b58
102857b4c:	bl	0x100091dd0
102857b50:	ldr	x3, [sp, #0xc8]
102857b54:	str	x3, [x25]
102857b58:	str	x0, [sp, #0x90]
102857b5c:	str	x3, [x0, #0x8]
102857b60:	orr	x0, xzr, #0x10
102857b64:	adrp	x1, 24229 ; 0x1086fc000
102857b68:	add	x1, x1, #0xcd8
102857b6c:	orr	x2, xzr, #0x1
102857b70:	bl	0x100021d10
102857b74:	adrp	x3, 5 ; 0x10285c000
102857b78:	add	x3, x3, #0x700
102857b7c:	str	x3, [x0]
102857b80:	adrp	x27, 39515 ; 0x10c2b2000
102857b84:	ldr	w3, [x27, #0x360]
102857b88:	cbnz	w3, 0x102857b94
102857b8c:	ldr	x3, [sp, #0xc8]
102857b90:	b	0x102857ba0
102857b94:	bl	0x100091dd0
102857b98:	ldr	x3, [sp, #0xc8]
102857b9c:	str	x3, [x25]
102857ba0:	str	x0, [sp, #0x88]
102857ba4:	str	x3, [x0, #0x8]
102857ba8:	orr	x0, xzr, #0x40
102857bac:	adrp	x1, 25495 ; 0x108bee000
102857bb0:	add	x1, x1, #0x680
102857bb4:	orr	x2, xzr, #0x1
102857bb8:	bl	0x100022b20
102857bbc:	ldr	x3, [sp, #0xe8]
102857bc0:	str	x3, [x0, #0x8]
102857bc4:	adrp	x27, 39515 ; 0x10c2b2000
102857bc8:	ldr	w3, [x27, #0x360]
102857bcc:	cbnz	w3, 0x102857be0
102857bd0:	ldr	x1, [sp, #0xe0]
102857bd4:	ldr	x2, [sp, #0x78]
102857bd8:	ldp	x4, x3, [sp, #0x88]
102857bdc:	b	0x102857bf8
102857be0:	bl	0x100091e00
102857be4:	ldr	x1, [sp, #0xe0]
102857be8:	ldr	x2, [sp, #0x78]
102857bec:	stp	x1, x2, [x25]
102857bf0:	ldp	x4, x3, [sp, #0x88]
102857bf4:	stp	x3, x4, [x25, #0x10]
102857bf8:	str	x0, [sp, #0x68]
102857bfc:	str	x1, [x0]
102857c00:	ldr	x1, [sp, #0x58]
102857c04:	stp	x1, x2, [x0, #0x10]
102857c08:	stp	x3, x4, [x0, #0x20]
102857c0c:	bl	0x1000876c0
102857c10:	adrp	x27, 39515 ; 0x10c2b2000
102857c14:	ldr	w1, [x27, #0x360]
102857c18:	cbnz	w1, 0x102857c28
102857c1c:	ldr	x1, [sp, #0xc8]
102857c20:	ldr	x3, [sp, #0x68]
102857c24:	b	0x102857c44
102857c28:	ldr	x1, [sp, #0xc8]
102857c2c:	ldr	x2, [x1, #0xa0]
102857c30:	ldr	x3, [sp, #0x68]
102857c34:	ldr	x4, [x3, #0x38]
102857c38:	bl	0x100091e00
102857c3c:	stp	x0, x4, [x25]
102857c40:	stp	x3, x2, [x25, #0x10]
102857c44:	str	x0, [x3, #0x38]
102857c48:	str	x3, [x1, #0xa0]
102857c4c:	ldr	x0, [x1, #0xa0]
102857c50:	str	x0, [sp, #0x70]
102857c54:	strb	wzr, [sp, #0x57]
102857c58:	ldr	x26, [sp, #0xb0]
102857c5c:	ldr	x0, [x26]
102857c60:	blr	x0
102857c64:	ldr	x0, [sp, #0x70]
102857c68:	ldur	x29, [sp, #-0x8]
102857c6c:	ldr	x30, [sp], #0xc0
102857c70:	ret
102857c74:	bl	0x10004cdc0
102857c78:	ldr	x0, [sp, #0x70]
102857c7c:	ldur	x29, [sp, #-0x8]
102857c80:	ldr	x30, [sp], #0xc0
102857c84:	ret
102857c88:	stp	x0, x1, [sp, #0x8]
102857c8c:	stp	x2, x3, [sp, #0x18]
102857c90:	str	x4, [sp, #0x28]
102857c94:	mov	x3, x30
102857c98:	bl	0x10008fe50
102857c9c:	ldp	x0, x1, [sp, #0x8]
102857ca0:	ldp	x2, x3, [sp, #0x18]
102857ca4:	ldr	x4, [sp, #0x28]
102857ca8:	b	0x102857930
102857cac:	udf	#0x0

# ====== 0x102857cb0  google3/third_party/jetski/enterprise/enterprise.(*session).cascadeConfig ======
102857cb0:	ldr	x16, [x28, #0x10]
102857cb4:	cmp	sp, x16
102857cb8:	b.ls	0x102857d8c
102857cbc:	str	x30, [sp, #-0x40]!
102857cc0:	stur	x29, [sp, #-0x8]
102857cc4:	sub	x29, sp, #0x8
102857cc8:	str	xzr, [sp, #0x30]
102857ccc:	strb	wzr, [sp, #0x17]
102857cd0:	str	xzr, [sp, #0x18]
102857cd4:	ldrsb	x27, [x0]
102857cd8:	add	x1, x0, #0x60
102857cdc:	adrp	x27, 39511 ; 0x10c2ae000
102857ce0:	ldrb	w2, [x27, #0x78e]
102857ce4:	tbz	w2, #0x0, 0x102857d00
102857ce8:	orr	x2, xzr, #0x1
102857cec:	mov	w27, wzr
102857cf4:	cmp	w27, wzr
102857cf8:	cset	x3, eq
102857cfc:	b	0x102857d1c
102857d00:	orr	x2, xzr, #0x1
102857d04:	ldaxr	w27, [x1]
102857d08:	cmp	w27, wzr
102857d0c:	b.ne	0x102857d18
102857d10:	stlxr	w27, w2, [x1]
102857d14:	cbnz	x27, 0x102857d04
102857d18:	cset	x3, eq
102857d1c:	tbnz	w3, #0x0, 0x102857d30
102857d20:	str	x0, [sp, #0x48]
102857d24:	add	x0, x0, #0x60
102857d28:	bl	0x10009a550
102857d2c:	ldr	x0, [sp, #0x48]
102857d30:	add	x1, x0, #0x60
102857d34:	adrp	x2, 4 ; 0x10285b000
102857d38:	add	x2, x2, #0xc00
102857d3c:	stp	x2, x1, [sp, #0x20]
102857d40:	add	x1, sp, #0x20
102857d44:	str	x1, [sp, #0x30]
102857d48:	orr	x1, xzr, #0x1
102857d4c:	strb	w1, [sp, #0x17]
102857d50:	ldr	x0, [x0, #0xa8]
102857d54:	str	x0, [sp, #0x18]
102857d58:	strb	wzr, [sp, #0x17]
102857d5c:	ldr	x26, [sp, #0x30]
102857d60:	ldr	x0, [x26]
102857d64:	blr	x0
102857d68:	ldr	x0, [sp, #0x18]
102857d6c:	ldur	x29, [sp, #-0x8]
102857d70:	ldr	x30, [sp], #0x40
102857d74:	ret
102857d78:	bl	0x10004cdc0
102857d7c:	ldr	x0, [sp, #0x18]
102857d80:	ldur	x29, [sp, #-0x8]
102857d84:	ldr	x30, [sp], #0x40
102857d88:	ret
102857d8c:	str	x0, [sp, #0x8]
102857d90:	mov	x3, x30
102857d94:	bl	0x10008fe50
102857d98:	ldr	x0, [sp, #0x8]
102857d9c:	b	0x102857cb0

# ====== 0x102857da0  google3/third_party/jetski/enterprise/enterprise.(*session).close ======
102857da0:	ldr	x16, [x28, #0x10]
102857da4:	cmp	sp, x16
102857da8:	b.ls	0x102857ed0
102857dac:	str	x30, [sp, #-0x40]!
102857db0:	stur	x29, [sp, #-0x8]
102857db4:	sub	x29, sp, #0x8
102857db8:	str	xzr, [sp, #0x30]
102857dbc:	strb	wzr, [sp, #0x1f]
102857dc0:	ldrsb	x27, [x0]
102857dc4:	add	x2, x0, #0x60
102857dc8:	adrp	x27, 39511 ; 0x10c2ae000
102857dcc:	ldrb	w3, [x27, #0x78e]
102857dd0:	tbz	w3, #0x0, 0x102857dec
102857dd4:	orr	x3, xzr, #0x1
102857dd8:	mov	w27, wzr
102857de0:	cmp	w27, wzr
102857de4:	cset	x4, eq
102857de8:	b	0x102857e08
102857dec:	orr	x3, xzr, #0x1
102857df0:	ldaxr	w27, [x2]
102857df4:	cmp	w27, wzr
102857df8:	b.ne	0x102857e04
102857dfc:	stlxr	w27, w3, [x2]
102857e00:	cbnz	x27, 0x102857df0
102857e04:	cset	x4, eq
102857e08:	str	x0, [sp, #0x48]
102857e0c:	tbnz	w4, #0x0, 0x102857e1c
102857e10:	add	x0, x0, #0x60
102857e14:	bl	0x10009a550
102857e18:	ldr	x0, [sp, #0x48]
102857e1c:	add	x2, x0, #0x60
102857e20:	adrp	x3, 4 ; 0x10285b000
102857e24:	add	x3, x3, #0xc70
102857e28:	stp	x3, x2, [sp, #0x20]
102857e2c:	add	x2, sp, #0x20
102857e30:	str	x2, [sp, #0x30]
102857e34:	orr	x2, xzr, #0x1
102857e38:	strb	w2, [sp, #0x1f]
102857e3c:	ldp	x2, x3, [x0, #0x68]
102857e40:	cbz	x2, 0x102857e88
102857e44:	ldr	x1, [x2, #0x18]
102857e48:	mov	x0, x3
102857e4c:	blr	x1
102857e50:	ldr	x1, [sp, #0x48]
102857e54:	ldr	x26, [x1, #0x78]
102857e58:	ldr	x1, [x26]
102857e5c:	blr	x1
102857e60:	ldr	x1, [sp, #0x48]
102857e64:	str	xzr, [x1, #0x68]
102857e68:	adrp	x27, 39515 ; 0x10c2b2000
102857e6c:	ldr	w2, [x27, #0x360]
102857e70:	cbz	w2, 0x102857e80
102857e74:	ldr	x2, [x1, #0x70]
102857e78:	bl	0x100091dd0
102857e7c:	str	x2, [x25]
102857e80:	str	xzr, [x1, #0x70]
102857e84:	mov	x0, x1
102857e88:	ldr	x1, [x0, #0x30]
102857e8c:	mov	x0, xzr
102857e90:	bl	0x1000192e0
102857e94:	tbnz	w0, #0x0, 0x102857ea4
102857e98:	ldr	x1, [sp, #0x48]
102857e9c:	ldr	x0, [x1, #0x30]
102857ea0:	bl	0x100018500
102857ea4:	strb	wzr, [sp, #0x1f]
102857ea8:	ldr	x26, [sp, #0x30]
102857eac:	ldr	x0, [x26]
102857eb0:	blr	x0
102857eb4:	ldur	x29, [sp, #-0x8]
102857eb8:	ldr	x30, [sp], #0x40
102857ebc:	ret
102857ec0:	bl	0x10004cdc0
102857ec4:	ldur	x29, [sp, #-0x8]
102857ec8:	ldr	x30, [sp], #0x40
102857ecc:	ret
102857ed0:	str	x0, [sp, #0x8]
102857ed4:	mov	x3, x30
102857ed8:	bl	0x10008fe50
102857edc:	ldr	x0, [sp, #0x8]
102857ee0:	b	0x102857da0
102857ee4:	udf	#0x0
102857ee8:	udf	#0x0
102857eec:	udf	#0x0

# ====== 0x102857ef0  google3/third_party/jetski/enterprise/enterprise.(*session).sendBatch ======
102857ef0:	ldr	x16, [x28, #0x10]
102857ef4:	cmp	sp, x16
102857ef8:	b.ls	0x10285806c
102857efc:	str	x30, [sp, #-0x80]!
102857f00:	stur	x29, [sp, #-0x8]
102857f04:	sub	x29, sp, #0x8
102857f08:	str	xzr, [sp, #0x70]
102857f0c:	strb	wzr, [sp, #0x3f]
102857f10:	stp	xzr, xzr, [sp, #0x40]
102857f14:	ldrsb	x27, [x0]
102857f18:	add	x2, x0, #0x60
102857f1c:	adrp	x27, 39511 ; 0x10c2ae000
102857f20:	ldrb	w3, [x27, #0x78e]
102857f24:	tbz	w3, #0x0, 0x102857f40
102857f28:	orr	x3, xzr, #0x1
102857f2c:	mov	w27, wzr
102857f34:	cmp	w27, wzr
102857f38:	cset	x4, eq
102857f3c:	b	0x102857f5c
102857f40:	orr	x3, xzr, #0x1
102857f44:	ldaxr	w27, [x2]
102857f48:	cmp	w27, wzr
102857f4c:	b.ne	0x102857f58
102857f50:	stlxr	w27, w3, [x2]
102857f54:	cbnz	x27, 0x102857f44
102857f58:	cset	x4, eq
102857f5c:	tbnz	w4, #0x0, 0x102857f70
102857f60:	stp	x0, x1, [sp, #0x88]
102857f64:	add	x0, x0, #0x60
102857f68:	bl	0x10009a550
102857f6c:	ldp	x0, x1, [sp, #0x88]
102857f70:	add	x2, x0, #0x60
102857f74:	adrp	x3, 4 ; 0x10285b000
102857f78:	add	x3, x3, #0xce0
102857f7c:	stp	x3, x2, [sp, #0x60]
102857f80:	add	x2, sp, #0x60
102857f84:	str	x2, [sp, #0x70]
102857f88:	orr	x2, xzr, #0x1
102857f8c:	strb	w2, [sp, #0x3f]
102857f90:	ldp	x2, x3, [x0, #0x68]
102857f94:	cbnz	x2, 0x102858028
102857f98:	stp	xzr, xzr, [sp, #0x50]
102857f9c:	ldp	x0, x1, [x0, #0x20]
102857fa0:	bl	0x100086fc0
102857fa4:	adrp	x2, 23461 ; 0x1083fc000
102857fa8:	add	x2, x2, #0xdc8
102857fac:	stp	x2, x0, [sp, #0x50]
102857fb0:	adrp	x0, 3144 ; 0x10349f000
102857fb4:	add	x0, x0, #0x31c
102857fb8:	orr	x1, xzr, #0x1f
102857fbc:	add	x2, sp, #0x50
102857fc0:	orr	x3, xzr, #0x1
102857fc4:	mov	x4, x3
102857fc8:	bl	0x10010f4d0
102857fcc:	cbnz	x0, 0x102858004
102857fd0:	nop
102857fd4:	orr	x0, xzr, #0x10
102857fd8:	adrp	x1, 24017 ; 0x108628000
102857fdc:	add	x1, x1, #0xa78
102857fe0:	orr	x2, xzr, #0x1
102857fe4:	bl	0x100021d10
102857fe8:	adrp	x3, 3144 ; 0x10349f000
102857fec:	add	x3, x3, #0x31c
102857ff0:	orr	x4, xzr, #0x1f
102857ff4:	stp	x3, x4, [x0]
102857ff8:	mov	x1, x0
102857ffc:	adrp	x0, 26335 ; 0x108f36000
102858000:	add	x0, x0, #0xfe8
102858004:	stp	x0, x1, [sp, #0x40]
102858008:	strb	wzr, [sp, #0x3f]
10285800c:	ldr	x26, [sp, #0x70]
102858010:	ldr	x0, [x26]
102858014:	blr	x0
102858018:	ldp	x0, x1, [sp, #0x40]
10285801c:	ldur	x29, [sp, #-0x8]
102858020:	ldr	x30, [sp], #0x80
102858024:	ret
102858028:	ldr	x2, [x2, #0x28]
10285802c:	mov	x0, x3
102858030:	blr	x2
102858034:	stp	x0, x1, [sp, #0x40]
102858038:	strb	wzr, [sp, #0x3f]
10285803c:	ldr	x26, [sp, #0x70]
102858040:	ldr	x2, [x26]
102858044:	blr	x2
102858048:	ldp	x0, x1, [sp, #0x40]
10285804c:	ldur	x29, [sp, #-0x8]
102858050:	ldr	x30, [sp], #0x80
102858054:	ret
102858058:	bl	0x10004cdc0
10285805c:	ldp	x0, x1, [sp, #0x40]
102858060:	ldur	x29, [sp, #-0x8]
102858064:	ldr	x30, [sp], #0x80
102858068:	ret
10285806c:	stp	x0, x1, [sp, #0x8]
102858070:	mov	x3, x30
102858074:	bl	0x10008fe50
102858078:	ldp	x0, x1, [sp, #0x8]
10285807c:	b	0x102857ef0

# ====== 0x102858080  google3/third_party/jetski/enterprise/enterprise.(*session).taskName ======
102858080:	ldr	x16, [x28, #0x10]
102858084:	cmp	sp, x16
102858088:	b.ls	0x10285815c
10285808c:	str	x30, [sp, #-0x50]!
102858090:	stur	x29, [sp, #-0x8]
102858094:	sub	x29, sp, #0x8
102858098:	str	xzr, [sp, #0x40]
10285809c:	strb	wzr, [sp, #0x1f]
1028580a0:	stp	xzr, xzr, [sp, #0x20]
1028580a4:	ldrsb	x27, [x0]
1028580a8:	add	x1, x0, #0x60
1028580ac:	adrp	x27, 39510 ; 0x10c2ae000
1028580b0:	ldrb	w2, [x27, #0x78e]
1028580b4:	tbz	w2, #0x0, 0x1028580d0
1028580b8:	orr	x2, xzr, #0x1
1028580bc:	mov	w27, wzr
1028580c4:	cmp	w27, wzr
1028580c8:	cset	x3, eq
1028580cc:	b	0x1028580ec
1028580d0:	orr	x2, xzr, #0x1
1028580d4:	ldaxr	w27, [x1]
1028580d8:	cmp	w27, wzr
1028580dc:	b.ne	0x1028580e8
1028580e0:	stlxr	w27, w2, [x1]
1028580e4:	cbnz	x27, 0x1028580d4
1028580e8:	cset	x3, eq
1028580ec:	tbnz	w3, #0x0, 0x102858100
1028580f0:	str	x0, [sp, #0x58]
1028580f4:	add	x0, x0, #0x60
1028580f8:	bl	0x10009a550
1028580fc:	ldr	x0, [sp, #0x58]
102858100:	add	x1, x0, #0x60
102858104:	adrp	x2, 3 ; 0x10285b000
102858108:	add	x2, x2, #0xd50
10285810c:	stp	x2, x1, [sp, #0x30]
102858110:	add	x1, sp, #0x30
102858114:	str	x1, [sp, #0x40]
102858118:	orr	x1, xzr, #0x1
10285811c:	strb	w1, [sp, #0x1f]
102858120:	ldp	x0, x1, [x0, #0x80]
102858124:	stp	x0, x1, [sp, #0x20]
102858128:	strb	wzr, [sp, #0x1f]
10285812c:	ldr	x26, [sp, #0x40]
102858130:	ldr	x0, [x26]
102858134:	blr	x0
102858138:	ldp	x0, x1, [sp, #0x20]
10285813c:	ldur	x29, [sp, #-0x8]
102858140:	ldr	x30, [sp], #0x50
102858144:	ret
102858148:	bl	0x10004cdc0
10285814c:	ldp	x0, x1, [sp, #0x20]
102858150:	ldur	x29, [sp, #-0x8]
102858154:	ldr	x30, [sp], #0x50
102858158:	ret
10285815c:	str	x0, [sp, #0x8]
102858160:	mov	x3, x30
102858164:	bl	0x10008fe50
102858168:	ldr	x0, [sp, #0x8]
10285816c:	b	0x102858080

# ====== 0x102858170  google3/third_party/jetski/enterprise/enterprise.(*session).watch ======
102858170:	ldr	x16, [x28, #0x10]
102858174:	sub	x17, sp, #0xa0
102858178:	cmp	x17, x16
10285817c:	b.ls	0x1028585b4
102858180:	sub	x20, sp, #0x120
102858184:	stp	x29, x30, [x20, #-0x8]
102858188:	mov	sp, x20
10285818c:	sub	x29, sp, #0x8
102858190:	str	xzr, [sp, #0x110]
102858194:	str	x0, [sp, #0x128]
102858198:	stp	x2, x3, [sp, #0x138]
10285819c:	str	x1, [sp, #0x130]
1028581a0:	strb	wzr, [sp, #0x3b]
1028581a4:	stp	xzr, xzr, [sp, #0x78]
1028581a8:	adrp	x0, 22418 ; 0x107fea000
1028581ac:	add	x0, x0, #0x6c8
1028581b0:	mov	x1, #0x64
1028581b4:	bl	0x1000179f0
1028581b8:	ldr	x2, [sp, #0x128]
1028581bc:	ldrsb	x27, [x2]
1028581c0:	add	x3, x2, #0x60
1028581c4:	adrp	x27, 39510 ; 0x10c2ae000
1028581c8:	ldrb	w4, [x27, #0x78e]
1028581cc:	tbz	w4, #0x0, 0x1028581e8
1028581d0:	orr	x4, xzr, #0x1
1028581d4:	mov	w27, wzr
1028581dc:	cmp	w27, wzr
1028581e0:	cset	x5, eq
1028581e4:	b	0x102858204
1028581e8:	orr	x4, xzr, #0x1
1028581ec:	ldaxr	w27, [x3]
1028581f0:	cmp	w27, wzr
1028581f4:	b.ne	0x102858200
1028581f8:	stlxr	w27, w4, [x3]
1028581fc:	cbnz	x27, 0x1028581ec
102858200:	cset	x5, eq
102858204:	str	x0, [sp, #0xa0]
102858208:	str	x3, [sp, #0xb8]
10285820c:	add	x4, x2, #0x60
102858210:	str	x4, [sp, #0x98]
102858214:	tbnz	w5, #0x0, 0x102858224
102858218:	mov	x0, x4
10285821c:	bl	0x10009a550
102858220:	ldr	x2, [sp, #0x128]
102858224:	ldr	x5, [x2, #0x88]
102858228:	cbz	x5, 0x10285831c
10285822c:	ldr	x5, [x2, #0x68]
102858230:	cbnz	x5, 0x10285831c
102858234:	ldr	x5, [x2, #0xc8]
102858238:	cbnz	x5, 0x10285831c
10285823c:	orr	x0, xzr, #0x8
102858240:	adrp	x1, 24069 ; 0x10865d000
102858244:	add	x1, x1, #0xdb8
102858248:	orr	x2, xzr, #0x1
10285824c:	bl	0x100021ac0
102858250:	str	x0, [sp, #0xb0]
102858254:	adrp	x0, 25875 ; 0x108d6b000
102858258:	add	x0, x0, #0x330
10285825c:	bl	0x100021410
102858260:	ldr	x3, [sp, #0x128]
102858264:	ldp	x4, x5, [x3, #0x80]
102858268:	str	x5, [x0, #0x10]
10285826c:	adrp	x27, 39514 ; 0x10c2b2000
102858270:	ldr	w5, [x27, #0x360]
102858274:	cbz	w5, 0x102858280
102858278:	bl	0x100091dd0
10285827c:	str	x4, [x25]
102858280:	str	x4, [x0, #0x8]
102858284:	ldp	x1, x2, [x3, #0x90]
102858288:	str	x2, [x0, #0x40]
10285828c:	adrp	x27, 39514 ; 0x10c2b2000
102858290:	ldr	w2, [x27, #0x360]
102858294:	cbnz	w2, 0x1028582a0
102858298:	ldr	x2, [sp, #0xb0]
10285829c:	b	0x1028582b4
1028582a0:	ldr	x2, [sp, #0xb0]
1028582a4:	ldr	x4, [x2]
1028582a8:	bl	0x100091df0
1028582ac:	stp	x1, x0, [x25]
1028582b0:	str	x4, [x25, #0x10]
1028582b4:	str	x1, [x0, #0x38]
1028582b8:	str	x0, [x2]
1028582bc:	adrp	x0, 25875 ; 0x108d6b000
1028582c0:	add	x0, x0, #0x5a0
1028582c4:	bl	0x100021410
1028582c8:	ldr	x1, [sp, #0x128]
1028582cc:	ldp	x2, x3, [x1, #0x10]
1028582d0:	str	x3, [x0, #0x40]
1028582d4:	adrp	x27, 39514 ; 0x10c2b2000
1028582d8:	ldr	w3, [x27, #0x360]
1028582dc:	cbnz	w3, 0x1028582e8
1028582e0:	ldr	x4, [sp, #0xb0]
1028582e4:	b	0x1028582f4
1028582e8:	bl	0x100091de0
1028582ec:	ldr	x4, [sp, #0xb0]
1028582f0:	stp	x2, x4, [x25]
1028582f4:	str	x2, [x0, #0x38]
1028582f8:	adrp	x5, 26360 ; 0x108f50000
1028582fc:	add	x5, x5, #0x368
102858300:	stp	x5, x4, [x0, #0x8]
102858304:	ldr	x2, [sp, #0x138]
102858308:	mov	x3, x0
10285830c:	mov	x0, x1
102858310:	ldr	x1, [sp, #0x130]
102858314:	bl	0x1028568b0
102858318:	ldr	x2, [sp, #0x128]
10285831c:	ldr	x1, [x2, #0xc8]
102858320:	cmp	x1, #0x4
102858324:	b.hi	0x10285833c
102858328:	add	x5, sp, #0x58
10285832c:	stp	xzr, xzr, [x5]
102858330:	stp	xzr, xzr, [x5, #0x10]
102858334:	add	x5, sp, #0x58
102858338:	b	0x10285835c
10285833c:	str	x1, [sp, #0x50]
102858340:	adrp	x0, 23461 ; 0x1083fd000
102858344:	add	x0, x0, #0x8
102858348:	mov	x2, x1
10285834c:	bl	0x10008c5b0
102858350:	ldr	x1, [sp, #0x50]
102858354:	ldr	x2, [sp, #0x128]
102858358:	mov	x5, x0
10285835c:	mov	x6, xzr
102858360:	b	0x10285836c
102858364:	str	x6, [x5, x6, lsl #3]
102858368:	add	x6, x6, #0x1
10285836c:	cmp	x6, x1
102858370:	b.lt	0x102858364
102858374:	add	x0, x2, #0xb0
102858378:	mov	x2, x1
10285837c:	mov	x3, x2
102858380:	mov	x1, x5
102858384:	bl	0x102859750
102858388:	str	x0, [sp, #0xa8]
10285838c:	str	x0, [sp, #0x108]
102858390:	adrp	x27, 39514 ; 0x10c2b2000
102858394:	ldr	w4, [x27, #0x360]
102858398:	cbnz	w4, 0x1028583a8
10285839c:	ldr	x1, [sp, #0x128]
1028583a0:	ldr	x3, [sp, #0xa0]
1028583a4:	b	0x1028583bc
1028583a8:	ldr	x1, [sp, #0x128]
1028583ac:	ldr	x2, [x1, #0xf0]
1028583b0:	bl	0x100091de0
1028583b4:	ldr	x3, [sp, #0xa0]
1028583b8:	stp	x3, x2, [x25]
1028583bc:	str	x3, [x1, #0xf0]
1028583c0:	mov	x0, x1
1028583c4:	bl	0x1028587e0
1028583c8:	ldr	x2, [sp, #0x128]
1028583cc:	ldr	x3, [x2, #0x40]
1028583d0:	nop
1028583d4:	nop
1028583d8:	adrp	x27, 39510 ; 0x10c2ae000
1028583dc:	ldrb	w4, [x27, #0x78e]
1028583e0:	tbz	w4, #0x0, 0x1028583f8
1028583e4:	mov	x4, #-0x1
1028583e8:	ldr	x5, [sp, #0xb8]
1028583f0:	add	x6, x6, x4
1028583f4:	b	0x102858410
1028583f8:	mov	x4, #-0x1
1028583fc:	ldr	x5, [sp, #0xb8]
102858400:	ldaxr	w6, [x5]
102858404:	add	x6, x6, x4
102858408:	stlxr	w27, w6, [x5]
10285840c:	cbnz	x27, 0x102858400
102858410:	str	x3, [sp, #0x90]
102858414:	cbz	w6, 0x10285843c
102858418:	str	x1, [sp, #0x48]
10285841c:	str	x0, [sp, #0x88]
102858420:	ldr	x0, [sp, #0x98]
102858424:	mov	x1, x6
102858428:	bl	0x10009a8c0
10285842c:	ldr	x0, [sp, #0x88]
102858430:	ldr	x1, [sp, #0x48]
102858434:	ldr	x2, [sp, #0x128]
102858438:	ldr	x3, [sp, #0x90]
10285843c:	cbz	x1, 0x102858458
102858440:	cbz	x3, 0x102858458
102858444:	bl	0x102859a80
102858448:	ldr	x26, [sp, #0x90]
10285844c:	ldr	x2, [x26]
102858450:	blr	x2
102858454:	ldr	x2, [sp, #0x128]
102858458:	adrp	x1, 3 ; 0x10285b000
10285845c:	add	x1, x1, #0xdc0
102858460:	stp	x1, x2, [sp, #0xf0]
102858464:	ldr	x1, [sp, #0xa0]
102858468:	str	x1, [sp, #0x100]
10285846c:	add	x1, sp, #0xf0
102858470:	str	x1, [sp, #0x110]
102858474:	orr	x1, xzr, #0x1
102858478:	strb	w1, [sp, #0x3b]
10285847c:	ldr	x26, [sp, #0x140]
102858480:	ldr	x1, [x26]
102858484:	ldr	x0, [sp, #0xa8]
102858488:	blr	x1
10285848c:	cbnz	x0, 0x102858494
102858490:	b	0x1028584b8
102858494:	stp	x0, x1, [sp, #0x78]
102858498:	strb	wzr, [sp, #0x3b]
10285849c:	ldr	x26, [sp, #0x110]
1028584a0:	ldr	x0, [x26]
1028584a4:	blr	x0
1028584a8:	ldp	x0, x1, [sp, #0x78]
1028584ac:	ldp	x29, x30, [sp, #-0x8]
1028584b0:	add	sp, sp, #0x120
1028584b4:	ret
1028584b8:	ldr	x1, [sp, #0x130]
1028584bc:	ldr	x1, [x1, #0x20]
1028584c0:	ldr	x0, [sp, #0x138]
1028584c4:	blr	x1
1028584c8:	ldr	x1, [sp, #0x128]
1028584cc:	ldr	x1, [x1, #0x30]
1028584d0:	str	xzr, [sp, #0x108]
1028584d4:	add	x2, sp, #0xc0
1028584d8:	stp	xzr, xzr, [x2]
1028584dc:	stp	xzr, xzr, [x2, #0x10]
1028584e0:	stp	xzr, xzr, [x2, #0x20]
1028584e4:	str	x0, [sp, #0xe0]
1028584e8:	str	x1, [sp, #0xd0]
1028584ec:	ldr	x1, [sp, #0xa0]
1028584f0:	add	x2, sp, #0x108
1028584f4:	stp	x1, x2, [sp, #0xc0]
1028584f8:	add	x0, sp, #0xc0
1028584fc:	add	x1, sp, #0x3c
102858500:	mov	x2, xzr
102858504:	mov	x3, xzr
102858508:	orr	x4, xzr, #0x3
10285850c:	orr	x5, xzr, #0x1
102858510:	bl	0x100063570
102858514:	cbnz	x0, 0x102858550
102858518:	ldr	x0, [sp, #0x108]
10285851c:	ldr	x26, [sp, #0x140]
102858520:	ldr	x1, [x26]
102858524:	blr	x1
102858528:	cbz	x0, 0x1028584b8
10285852c:	stp	x0, x1, [sp, #0x78]
102858530:	strb	wzr, [sp, #0x3b]
102858534:	ldr	x26, [sp, #0x110]
102858538:	ldr	x0, [x26]
10285853c:	blr	x0
102858540:	ldp	x0, x1, [sp, #0x78]
102858544:	ldp	x29, x30, [sp, #-0x8]
102858548:	add	sp, sp, #0x120
10285854c:	ret
102858550:	cmp	x0, #0x1
102858554:	b.ne	0x10285857c
102858558:	stp	xzr, xzr, [sp, #0x78]
10285855c:	strb	wzr, [sp, #0x3b]
102858560:	ldr	x26, [sp, #0x110]
102858564:	ldr	x0, [x26]
102858568:	blr	x0
10285856c:	ldp	x0, x1, [sp, #0x78]
102858570:	ldp	x29, x30, [sp, #-0x8]
102858574:	add	sp, sp, #0x120
102858578:	ret
10285857c:	stp	xzr, xzr, [sp, #0x78]
102858580:	strb	wzr, [sp, #0x3b]
102858584:	ldr	x26, [sp, #0x110]
102858588:	ldr	x0, [x26]
10285858c:	blr	x0
102858590:	ldp	x0, x1, [sp, #0x78]
102858594:	ldp	x29, x30, [sp, #-0x8]
102858598:	add	sp, sp, #0x120
10285859c:	ret
1028585a0:	bl	0x10004cdc0
1028585a4:	ldp	x0, x1, [sp, #0x78]
1028585a8:	ldp	x29, x30, [sp, #-0x8]
1028585ac:	add	sp, sp, #0x120
1028585b0:	ret
1028585b4:	stp	x0, x1, [sp, #0x8]
1028585b8:	stp	x2, x3, [sp, #0x18]
1028585bc:	mov	x3, x30
1028585c0:	bl	0x10008fe50
1028585c4:	ldp	x0, x1, [sp, #0x8]
1028585c8:	ldp	x2, x3, [sp, #0x18]
1028585cc:	b	0x102858170

# ====== 0x1028585d0  google3/third_party/jetski/enterprise/enterprise.(*session).firstPrompt ======
1028585d0:	ldr	x16, [x28, #0x10]
1028585d4:	cmp	sp, x16
1028585d8:	b.ls	0x1028586ac
1028585dc:	str	x30, [sp, #-0x50]!
1028585e0:	stur	x29, [sp, #-0x8]
1028585e4:	sub	x29, sp, #0x8
1028585e8:	str	xzr, [sp, #0x40]
1028585ec:	strb	wzr, [sp, #0x1f]
1028585f0:	stp	xzr, xzr, [sp, #0x20]
1028585f4:	ldrsb	x27, [x0]
1028585f8:	add	x1, x0, #0x60
1028585fc:	adrp	x27, 39510 ; 0x10c2ae000
102858600:	ldrb	w2, [x27, #0x78e]
102858604:	tbz	w2, #0x0, 0x102858620
102858608:	orr	x2, xzr, #0x1
10285860c:	mov	w27, wzr
102858614:	cmp	w27, wzr
102858618:	cset	x3, eq
10285861c:	b	0x10285863c
102858620:	orr	x2, xzr, #0x1
102858624:	ldaxr	w27, [x1]
102858628:	cmp	w27, wzr
10285862c:	b.ne	0x102858638
102858630:	stlxr	w27, w2, [x1]
102858634:	cbnz	x27, 0x102858624
102858638:	cset	x3, eq
10285863c:	tbnz	w3, #0x0, 0x102858650
102858640:	str	x0, [sp, #0x58]
102858644:	add	x0, x0, #0x60
102858648:	bl	0x10009a550
10285864c:	ldr	x0, [sp, #0x58]
102858650:	add	x1, x0, #0x60
102858654:	adrp	x2, 3 ; 0x10285b000
102858658:	add	x2, x2, #0xed0
10285865c:	stp	x2, x1, [sp, #0x30]
102858660:	add	x1, sp, #0x30
102858664:	str	x1, [sp, #0x40]
102858668:	orr	x1, xzr, #0x1
10285866c:	strb	w1, [sp, #0x1f]
102858670:	bl	0x1028587e0
102858674:	stp	x0, x1, [sp, #0x20]
102858678:	strb	wzr, [sp, #0x1f]
10285867c:	ldr	x26, [sp, #0x40]
102858680:	ldr	x1, [x26]
102858684:	blr	x1
102858688:	ldp	x0, x1, [sp, #0x20]
10285868c:	ldur	x29, [sp, #-0x8]
102858690:	ldr	x30, [sp], #0x50
102858694:	ret
102858698:	bl	0x10004cdc0
10285869c:	ldp	x0, x1, [sp, #0x20]
1028586a0:	ldur	x29, [sp, #-0x8]
1028586a4:	ldr	x30, [sp], #0x50
1028586a8:	ret
1028586ac:	str	x0, [sp, #0x8]
1028586b0:	mov	x3, x30
1028586b4:	bl	0x10008fe50
1028586b8:	ldr	x0, [sp, #0x8]
1028586bc:	b	0x1028585d0

# ====== 0x1028586c0  google3/third_party/jetski/enterprise/enterprise.(*session).status ======
1028586c0:	ldr	x16, [x28, #0x10]
1028586c4:	cmp	sp, x16
1028586c8:	b.ls	0x1028587cc
1028586cc:	str	x30, [sp, #-0x50]!
1028586d0:	stur	x29, [sp, #-0x8]
1028586d4:	sub	x29, sp, #0x8
1028586d8:	str	xzr, [sp, #0x40]
1028586dc:	strb	wzr, [sp, #0x2b]
1028586e0:	str	wzr, [sp, #0x2c]
1028586e4:	ldrsb	x27, [x0]
1028586e8:	add	x4, x0, #0x60
1028586ec:	adrp	x27, 39510 ; 0x10c2ae000
1028586f0:	ldrb	w5, [x27, #0x78e]
1028586f4:	tbz	w5, #0x0, 0x102858710
1028586f8:	orr	x5, xzr, #0x1
1028586fc:	mov	w27, wzr
102858704:	cmp	w27, wzr
102858708:	cset	x6, eq
10285870c:	b	0x10285872c
102858710:	orr	x5, xzr, #0x1
102858714:	ldaxr	w27, [x4]
102858718:	cmp	w27, wzr
10285871c:	b.ne	0x102858728
102858720:	stlxr	w27, w5, [x4]
102858724:	cbnz	x27, 0x102858714
102858728:	cset	x6, eq
10285872c:	tbnz	w6, #0x0, 0x102858740
102858730:	str	x0, [sp, #0x58]
102858734:	add	x0, x0, #0x60
102858738:	bl	0x10009a550
10285873c:	ldr	x0, [sp, #0x58]
102858740:	add	x4, x0, #0x60
102858744:	adrp	x5, 3 ; 0x10285b000
102858748:	add	x5, x5, #0xf40
10285874c:	stp	x5, x4, [sp, #0x30]
102858750:	add	x4, sp, #0x30
102858754:	str	x4, [sp, #0x40]
102858758:	orr	x4, xzr, #0x1
10285875c:	strb	w4, [sp, #0x2b]
102858760:	add	x0, x0, #0xb0
102858764:	mov	x1, xzr
102858768:	mov	x2, xzr
10285876c:	mov	x3, xzr
102858770:	bl	0x102859750
102858774:	cbz	x0, 0x102858780
102858778:	ldr	x0, [x0, #0x8]
10285877c:	b	0x102858784
102858780:	mov	x0, xzr
102858784:	cbz	x0, 0x102858790
102858788:	ldrsw	x0, [x0, #0x28]
10285878c:	b	0x102858794
102858790:	mov	x0, xzr
102858794:	str	w0, [sp, #0x2c]
102858798:	strb	wzr, [sp, #0x2b]
10285879c:	ldr	x26, [sp, #0x40]
1028587a0:	ldr	x0, [x26]
1028587a4:	blr	x0
1028587a8:	ldrsw	x0, [sp, #0x2c]
1028587ac:	ldur	x29, [sp, #-0x8]
1028587b0:	ldr	x30, [sp], #0x50
1028587b4:	ret
1028587b8:	bl	0x10004cdc0
1028587bc:	ldrsw	x0, [sp, #0x2c]
1028587c0:	ldur	x29, [sp, #-0x8]
1028587c4:	ldr	x30, [sp], #0x50
1028587c8:	ret
1028587cc:	str	x0, [sp, #0x8]
1028587d0:	mov	x3, x30
1028587d4:	bl	0x10008fe50
1028587d8:	ldr	x0, [sp, #0x8]
1028587dc:	b	0x1028586c0

# ====== 0x1028587e0  google3/third_party/jetski/enterprise/enterprise.(*session).firstPromptLocked ======
1028587e0:	ldp	x2, x3, [x0, #0xc0]
1028587e4:	mov	x4, xzr
1028587e8:	b	0x1028587f0
1028587ec:	add	x4, x4, #0x1
1028587f0:	cmp	x4, x3
1028587f4:	b.ge	0x10285884c
1028587f8:	ldr	x5, [x2, x4, lsl #3]
1028587fc:	cbz	x5, 0x102858824
102858800:	ldp	x5, x6, [x5, #0x58]
102858804:	adrp	x7, 26335 ; 0x108f37000
102858808:	add	x7, x7, #0xe28
10285880c:	cmp	x5, x7
102858810:	b.eq	0x102858818
102858814:	mov	x6, xzr
102858818:	b.ne	0x10285882c
10285881c:	ldr	x5, [x6]
102858820:	b	0x102858830
102858824:	adrp	x7, 26335 ; 0x108f37000
102858828:	add	x7, x7, #0xe28
10285882c:	mov	x5, xzr
102858830:	cbz	x5, 0x1028587ec
102858834:	ldp	x0, x1, [x5, #0x20]
102858838:	cbnz	x1, 0x102858848
10285883c:	ldp	x5, x6, [x5, #0x8]
102858840:	mov	x1, xzr
102858844:	b	0x10285885c
102858848:	ret
10285884c:	mov	x0, xzr
102858850:	mov	x1, xzr
102858854:	ret
102858858:	add	x1, x1, #0x1
10285885c:	cmp	x1, x6
102858860:	b.ge	0x1028587ec
102858864:	ldr	x8, [x5, x1, lsl #3]
102858868:	cbz	x8, 0x102858890
10285886c:	ldp	x9, x10, [x8, #0x8]
102858870:	adrp	x11, 26335 ; 0x108f37000
102858874:	add	x11, x11, #0x568
102858878:	cmp	x9, x11
10285887c:	b.eq	0x102858884
102858880:	mov	x10, xzr
102858884:	b.ne	0x102858898
102858888:	ldr	x9, [x10, #0x8]
10285888c:	b	0x10285889c
102858890:	adrp	x11, 26335 ; 0x108f37000
102858894:	add	x11, x11, #0x568
102858898:	mov	x9, xzr
10285889c:	cbz	x9, 0x102858858
1028588a0:	cbz	x8, 0x1028588c0
1028588a4:	ldp	x2, x3, [x8, #0x8]
1028588a8:	cmp	x2, x11
1028588ac:	b.eq	0x1028588b4
1028588b0:	mov	x3, xzr
1028588b4:	b.ne	0x1028588c0
1028588b8:	ldp	x0, x1, [x3]
1028588bc:	b	0x1028588c8
1028588c0:	mov	x1, xzr
1028588c4:	mov	x0, xzr
1028588c8:	ret
1028588cc:	udf	#0x0

# ====== 0x1028588d0  google3/third_party/jetski/enterprise/enterprise.(*view).apply ======
1028588d0:	ldr	x16, [x28, #0x10]
1028588d4:	sub	x17, sp, #0x120
1028588d8:	cmp	x17, x16
1028588dc:	b.ls	0x102859730
1028588e0:	sub	x20, sp, #0x1a0
1028588e4:	stp	x29, x30, [x20, #-0x8]
1028588e8:	mov	sp, x20
1028588ec:	sub	x29, sp, #0x8
1028588f0:	cbz	x1, 0x102858918
1028588f4:	ldp	x3, x4, [x1, #0x8]
1028588f8:	adrp	x5, 26360 ; 0x108f50000
1028588fc:	add	x5, x5, #0x528
102858900:	cmp	x3, x5
102858904:	b.eq	0x10285890c
102858908:	mov	x4, xzr
10285890c:	b.ne	0x102858918
102858910:	ldr	x3, [x4]
102858914:	b	0x10285891c
102858918:	mov	x3, xzr
10285891c:	stp	x0, x1, [sp, #0x1a8]
102858920:	cbz	x3, 0x10285899c
102858924:	ldrsw	x3, [x3, #0x10]
102858928:	cmp	w3, #0x2
10285892c:	b.eq	0x102858940
102858930:	cmp	w3, #0x7
102858934:	b.eq	0x102858940
102858938:	cmp	w3, #0x9
10285893c:	b.ne	0x102858958
102858940:	orr	x3, xzr, #0x2
102858944:	str	w3, [x0, #0x30]
102858948:	mov	x2, xzr
10285894c:	mov	x4, xzr
102858950:	mov	x5, xzr
102858954:	b	0x102859718
102858958:	orr	x3, xzr, #0x1
10285895c:	str	w3, [x0, #0x30]
102858960:	ldr	x1, [x0, #0x28]
102858964:	add	x2, sp, #0x138
102858968:	stp	xzr, xzr, [x2]
10285896c:	stp	xzr, xzr, [x2, #0x10]
102858970:	stp	xzr, xzr, [x2, #0x20]
102858974:	stp	xzr, xzr, [x2, #0x30]
102858978:	stp	xzr, xzr, [x2, #0x40]
10285897c:	stp	xzr, xzr, [x2, #0x50]
102858980:	adrp	x0, 22768 ; 0x108148000
102858984:	add	x0, x0, #0x4b8
102858988:	bl	0x100025010
10285898c:	mov	x0, xzr
102858990:	mov	x1, xzr
102858994:	mov	x2, xzr
102858998:	b	0x102859634
10285899c:	mov	x2, xzr
1028589a0:	mov	x3, xzr
1028589a4:	mov	x4, xzr
1028589a8:	cbz	x1, 0x1028589b4
1028589ac:	ldp	x5, x6, [x1, #0x28]
1028589b0:	b	0x1028589bc
1028589b4:	mov	x6, xzr
1028589b8:	mov	x5, xzr
1028589bc:	str	x6, [sp, #0x60]
1028589c0:	str	x5, [sp, #0xf0]
1028589c4:	mov	x7, xzr
1028589c8:	b	0x1028589d0
1028589cc:	add	x7, x7, #0x1
1028589d0:	str	x2, [sp, #0x70]
1028589d4:	str	x4, [sp, #0x110]
1028589d8:	str	x3, [sp, #0x90]
1028589dc:	cmp	x6, x7
1028589e0:	b.le	0x102859074
1028589e4:	ldr	x8, [x5, x7, lsl #3]
1028589e8:	cbz	x8, 0x102858a10
1028589ec:	ldp	x9, x10, [x8, #0x8]
1028589f0:	adrp	x11, 26360 ; 0x108f50000
1028589f4:	add	x11, x11, #0x3a8
1028589f8:	cmp	x9, x11
1028589fc:	b.eq	0x102858a04
102858a00:	mov	x10, xzr
102858a04:	b.ne	0x102858a18
102858a08:	ldr	x9, [x10]
102858a0c:	b	0x102858a1c
102858a10:	adrp	x11, 26360 ; 0x108f50000
102858a14:	add	x11, x11, #0x3a8
102858a18:	mov	x9, xzr
102858a1c:	str	x7, [sp, #0xe8]
102858a20:	cbz	x9, 0x102858ac0
102858a24:	cbz	x8, 0x102858a44
102858a28:	ldp	x8, x9, [x8, #0x8]
102858a2c:	cmp	x8, x11
102858a30:	b.eq	0x102858a38
102858a34:	mov	x9, xzr
102858a38:	b.ne	0x102858a44
102858a3c:	ldr	x8, [x9]
102858a40:	b	0x102858a48
102858a44:	mov	x8, xzr
102858a48:	cbz	x8, 0x102858a54
102858a4c:	ldrsw	x8, [x8, #0x8]
102858a50:	b	0x102858a58
102858a54:	mov	x8, xzr
102858a58:	cmp	w8, #0x2
102858a5c:	b.eq	0x102858a70
102858a60:	cmp	w8, #0x7
102858a64:	b.eq	0x102858a70
102858a68:	cmp	w8, #0x9
102858a6c:	b.ne	0x102858a7c
102858a70:	orr	x8, xzr, #0x2
102858a74:	str	w8, [x0, #0x30]
102858a78:	b	0x1028595f0
102858a7c:	orr	x3, xzr, #0x1
102858a80:	str	w3, [x0, #0x30]
102858a84:	ldr	x1, [x0, #0x28]
102858a88:	add	x2, sp, #0x138
102858a8c:	stp	xzr, xzr, [x2]
102858a90:	stp	xzr, xzr, [x2, #0x10]
102858a94:	stp	xzr, xzr, [x2, #0x20]
102858a98:	stp	xzr, xzr, [x2, #0x30]
102858a9c:	stp	xzr, xzr, [x2, #0x40]
102858aa0:	stp	xzr, xzr, [x2, #0x50]
102858aa4:	adrp	x0, 22768 ; 0x108148000
102858aa8:	add	x0, x0, #0x4b8
102858aac:	bl	0x100025010
102858ab0:	ldr	x0, [sp, #0x90]
102858ab4:	ldr	x1, [sp, #0x110]
102858ab8:	ldr	x2, [sp, #0x70]
102858abc:	b	0x102859500
102858ac0:	cbz	x8, 0x102858ae8
102858ac4:	ldp	x9, x10, [x8, #0x8]
102858ac8:	adrp	x12, 26360 ; 0x108f50000
102858acc:	add	x12, x12, #0x548
102858ad0:	cmp	x9, x12
102858ad4:	b.eq	0x102858adc
102858ad8:	mov	x10, xzr
102858adc:	b.ne	0x102858af0
102858ae0:	ldr	x9, [x10]
102858ae4:	b	0x102858af4
102858ae8:	adrp	x12, 26360 ; 0x108f50000
102858aec:	add	x12, x12, #0x548
102858af0:	mov	x9, xzr
102858af4:	cbnz	x9, 0x102858f0c
102858af8:	cbz	x8, 0x102858b20
102858afc:	ldp	x9, x10, [x8, #0x8]
102858b00:	adrp	x13, 26360 ; 0x108f50000
102858b04:	add	x13, x13, #0x568
102858b08:	cmp	x9, x13
102858b0c:	b.eq	0x102858b14
102858b10:	mov	x10, xzr
102858b14:	b.ne	0x102858b28
102858b18:	ldr	x9, [x10]
102858b1c:	b	0x102858b2c
102858b20:	adrp	x13, 26360 ; 0x108f50000
102858b24:	add	x13, x13, #0x568
102858b28:	mov	x9, xzr
102858b2c:	str	x8, [sp, #0x128]
102858b30:	cbnz	x9, 0x102858d7c
102858b34:	cbz	x8, 0x102858b5c
102858b38:	ldp	x9, x10, [x8, #0x8]
102858b3c:	adrp	x14, 26360 ; 0x108f50000
102858b40:	add	x14, x14, #0x588
102858b44:	cmp	x9, x14
102858b48:	b.eq	0x102858b50
102858b4c:	mov	x10, xzr
102858b50:	b.ne	0x102858b64
102858b54:	ldr	x9, [x10]
102858b58:	b	0x102858b68
102858b5c:	adrp	x14, 26360 ; 0x108f50000
102858b60:	add	x14, x14, #0x588
102858b64:	mov	x9, xzr
102858b68:	cbnz	x9, 0x102858c94
102858b6c:	cbz	x8, 0x102858b94
102858b70:	ldp	x9, x10, [x8, #0x8]
102858b74:	adrp	x15, 26360 ; 0x108f50000
102858b78:	add	x15, x15, #0x5a8
102858b7c:	cmp	x9, x15
102858b80:	b.eq	0x102858b88
102858b84:	mov	x10, xzr
102858b88:	b.ne	0x102858b9c
102858b8c:	ldr	x9, [x10]
102858b90:	b	0x102858ba0
102858b94:	adrp	x15, 26360 ; 0x108f50000
102858b98:	add	x15, x15, #0x5a8
102858b9c:	mov	x9, xzr
102858ba0:	cbz	x9, 0x1028589cc
102858ba4:	cbz	x8, 0x102858bc4
102858ba8:	ldp	x9, x10, [x8, #0x8]
102858bac:	cmp	x9, x15
102858bb0:	b.eq	0x102858bb8
102858bb4:	mov	x10, xzr
102858bb8:	b.ne	0x102858bc4
102858bbc:	ldr	x9, [x10]
102858bc0:	b	0x102858bc8
102858bc4:	mov	x9, xzr
102858bc8:	cbz	x9, 0x102858bd4
102858bcc:	ldrsw	x9, [x9, #0x20]
102858bd0:	b	0x102858bd8
102858bd4:	mov	x9, xzr
102858bd8:	ldr	x1, [x0, #0x28]
102858bdc:	adrp	x0, 22768 ; 0x108148000
102858be0:	add	x0, x0, #0x4b8
102858be4:	mov	x2, x9
102858be8:	bl	0x1000093f0
102858bec:	tbnz	w1, #0x0, 0x102858c00
102858bf0:	ldr	x1, [sp, #0x70]
102858bf4:	ldr	x2, [sp, #0x90]
102858bf8:	ldr	x5, [sp, #0x110]
102858bfc:	b	0x102859494
102858c00:	ldr	x3, [x0]
102858c04:	ldr	x4, [sp, #0x1a8]
102858c08:	ldp	x5, x6, [x4, #0x10]
102858c0c:	cmp	x6, x3
102858c10:	b.ls	0x1028594e0
102858c14:	ldr	x5, [x5, x3, lsl #3]
102858c18:	orr	x6, xzr, #0x3
102858c1c:	str	w6, [x5, #0xc]
102858c20:	ldr	x0, [sp, #0x128]
102858c24:	cbz	x0, 0x102858c4c
102858c28:	ldp	x5, x6, [x0, #0x8]
102858c2c:	adrp	x7, 26360 ; 0x108f50000
102858c30:	add	x7, x7, #0x5a8
102858c34:	cmp	x5, x7
102858c38:	b.eq	0x102858c40
102858c3c:	mov	x6, xzr
102858c40:	b.ne	0x102858c54
102858c44:	ldr	x5, [x6]
102858c48:	b	0x102858c58
102858c4c:	adrp	x7, 26360 ; 0x108f50000
102858c50:	add	x7, x7, #0x5a8
102858c54:	mov	x5, xzr
102858c58:	str	x3, [sp, #0xc0]
102858c5c:	cbz	x5, 0x102858c68
102858c60:	ldrsw	x2, [x5, #0x20]
102858c64:	b	0x102858c6c
102858c68:	mov	x2, xzr
102858c6c:	ldr	x1, [x4, #0x28]
102858c70:	adrp	x0, 22768 ; 0x108148000
102858c74:	add	x0, x0, #0x4b8
102858c78:	bl	0x100009a80
102858c7c:	nop
102858c80:	mov	x3, xzr
102858c84:	ldr	x4, [sp, #0x70]
102858c88:	ldr	x5, [sp, #0x110]
102858c8c:	ldr	x6, [sp, #0xc0]
102858c90:	b	0x102859434
102858c94:	cbz	x8, 0x102858cb4
102858c98:	ldp	x9, x10, [x8, #0x8]
102858c9c:	cmp	x9, x14
102858ca0:	b.eq	0x102858ca8
102858ca4:	mov	x10, xzr
102858ca8:	b.ne	0x102858cb4
102858cac:	ldr	x9, [x10]
102858cb0:	b	0x102858cb8
102858cb4:	mov	x9, xzr
102858cb8:	cbz	x9, 0x102858cc4
102858cbc:	ldrsw	x9, [x9, #0x20]
102858cc0:	b	0x102858cc8
102858cc4:	mov	x9, xzr
102858cc8:	ldr	x1, [x0, #0x28]
102858ccc:	adrp	x0, 22768 ; 0x108148000
102858cd0:	add	x0, x0, #0x4b8
102858cd4:	mov	x2, x9
102858cd8:	bl	0x1000093f0
102858cdc:	ldr	x3, [x0]
102858ce0:	str	x3, [sp, #0xc8]
102858ce4:	tbnz	w1, #0x0, 0x102858cf0
102858ce8:	mov	x0, xzr
102858cec:	b	0x102858d54
102858cf0:	ldr	x0, [sp, #0x128]
102858cf4:	cbz	x0, 0x102858d1c
102858cf8:	ldp	x2, x4, [x0, #0x8]
102858cfc:	adrp	x5, 26360 ; 0x108f50000
102858d00:	add	x5, x5, #0x588
102858d04:	cmp	x2, x5
102858d08:	b.eq	0x102858d10
102858d0c:	mov	x4, xzr
102858d10:	b.ne	0x102858d24
102858d14:	ldr	x2, [x4]
102858d18:	b	0x102858d28
102858d1c:	adrp	x5, 26360 ; 0x108f50000
102858d20:	add	x5, x5, #0x588
102858d24:	mov	x2, xzr
102858d28:	cbz	x2, 0x102858d34
102858d2c:	ldr	x1, [x2, #0x10]
102858d30:	b	0x102858d38
102858d34:	mov	x1, xzr
102858d38:	ldr	x2, [sp, #0x1a8]
102858d3c:	ldp	x4, x6, [x2, #0x10]
102858d40:	cmp	x6, x3
102858d44:	b.ls	0x10285942c
102858d48:	ldr	x0, [x4, x3, lsl #3]
102858d4c:	bl	0x10285a920
102858d50:	ldr	x3, [sp, #0xc8]
102858d54:	tbz	w0, #0x0, 0x102858d6c
102858d58:	nop
102858d5c:	mov	x5, xzr
102858d60:	ldr	x6, [sp, #0x70]
102858d64:	ldr	x0, [sp, #0x110]
102858d68:	b	0x1028593c4
102858d6c:	ldr	x0, [sp, #0x90]
102858d70:	ldr	x1, [sp, #0x70]
102858d74:	ldr	x2, [sp, #0x110]
102858d78:	b	0x102859374
102858d7c:	cbz	x8, 0x102858d9c
102858d80:	ldp	x9, x10, [x8, #0x8]
102858d84:	cmp	x9, x13
102858d88:	b.eq	0x102858d90
102858d8c:	mov	x10, xzr
102858d90:	b.ne	0x102858d9c
102858d94:	ldr	x9, [x10]
102858d98:	b	0x102858da0
102858d9c:	mov	x9, xzr
102858da0:	cbz	x9, 0x102858dac
102858da4:	ldr	x9, [x9, #0x10]
102858da8:	b	0x102858db0
102858dac:	mov	x9, xzr
102858db0:	mov	x0, x9
102858db4:	bl	0x102859de0
102858db8:	cbz	x0, 0x102858efc
102858dbc:	orr	x5, xzr, #0x8
102858dc0:	str	w5, [x0, #0xc]
102858dc4:	ldr	x1, [sp, #0x128]
102858dc8:	cbz	x1, 0x102858df0
102858dcc:	ldp	x5, x6, [x1, #0x8]
102858dd0:	adrp	x7, 26360 ; 0x108f50000
102858dd4:	add	x7, x7, #0x568
102858dd8:	cmp	x5, x7
102858ddc:	b.eq	0x102858de4
102858de0:	mov	x6, xzr
102858de4:	b.ne	0x102858df8
102858de8:	ldr	x5, [x6]
102858dec:	b	0x102858dfc
102858df0:	adrp	x7, 26360 ; 0x108f50000
102858df4:	add	x7, x7, #0x568
102858df8:	mov	x5, xzr
102858dfc:	cbz	x5, 0x102858e08
102858e00:	ldrsw	x2, [x5, #0x18]
102858e04:	b	0x102858e0c
102858e08:	mov	x2, xzr
102858e0c:	ldp	x5, x6, [x0, #0x58]
102858e10:	adrp	x8, 26335 ; 0x108f37000
102858e14:	add	x8, x8, #0xe28
102858e18:	cmp	x5, x8
102858e1c:	b.eq	0x102858e24
102858e20:	mov	x6, xzr
102858e24:	b.ne	0x102858e30
102858e28:	ldr	x5, [x6]
102858e2c:	b	0x102858e34
102858e30:	mov	x5, xzr
102858e34:	cbz	x5, 0x102858e48
102858e38:	orr	x5, xzr, #0x2
102858e3c:	ldr	x6, [sp, #0x1a8]
102858e40:	str	w5, [x6, #0x30]
102858e44:	b	0x102858e50
102858e48:	orr	x5, xzr, #0x2
102858e4c:	ldr	x6, [sp, #0x1a8]
102858e50:	str	w2, [sp, #0x5c]
102858e54:	ldp	x8, x9, [x6, #0x10]
102858e58:	ldr	x10, [x6, #0x20]
102858e5c:	add	x1, x9, #0x1
102858e60:	cmp	x10, x1
102858e64:	b.hs	0x102858ec4
102858e68:	str	x0, [sp, #0xf8]
102858e6c:	mov	x0, x8
102858e70:	mov	x2, x10
102858e74:	orr	x3, xzr, #0x1
102858e78:	adrp	x4, 21652 ; 0x107cec000
102858e7c:	add	x4, x4, #0xd0
102858e80:	bl	0x10008c680
102858e84:	ldr	x5, [sp, #0x1a8]
102858e88:	str	x2, [x5, #0x20]
102858e8c:	adrp	x27, 39514 ; 0x10c2b2000
102858e90:	ldr	w6, [x27, #0x360]
102858e94:	cbz	w6, 0x102858ea4
102858e98:	ldr	x6, [x5, #0x10]
102858e9c:	bl	0x100091de0
102858ea0:	stp	x0, x6, [x25]
102858ea4:	str	x0, [x5, #0x10]
102858ea8:	ldrsw	x2, [sp, #0x5c]
102858eac:	orr	x5, xzr, #0x2
102858eb0:	ldr	x6, [sp, #0x1a8]
102858eb4:	adrp	x7, 26360 ; 0x108f50000
102858eb8:	add	x7, x7, #0x568
102858ebc:	mov	x8, x0
102858ec0:	ldr	x0, [sp, #0xf8]
102858ec4:	str	x1, [x6, #0x18]
102858ec8:	sub	x9, x1, #0x1
102858ecc:	adrp	x27, 39514 ; 0x10c2b2000
102858ed0:	ldr	w10, [x27, #0x360]
102858ed4:	cbz	w10, 0x102858ee4
102858ed8:	ldr	x10, [x8, x9, lsl #3]
102858edc:	bl	0x100091de0
102858ee0:	stp	x0, x10, [x25]
102858ee4:	str	x0, [x8, x9, lsl #3]
102858ee8:	nop
102858eec:	mov	x8, xzr
102858ef0:	ldr	x10, [sp, #0x70]
102858ef4:	ldr	x0, [sp, #0x110]
102858ef8:	b	0x1028592c4
102858efc:	ldr	x0, [sp, #0x70]
102858f00:	ldr	x1, [sp, #0x90]
102858f04:	ldr	x2, [sp, #0x110]
102858f08:	b	0x102859274
102858f0c:	cbz	x8, 0x102858f2c
102858f10:	ldp	x8, x9, [x8, #0x8]
102858f14:	cmp	x8, x12
102858f18:	b.eq	0x102858f20
102858f1c:	mov	x9, xzr
102858f20:	b.ne	0x102858f2c
102858f24:	ldr	x8, [x9]
102858f28:	b	0x102858f30
102858f2c:	mov	x8, xzr
102858f30:	mov	x0, x8
102858f34:	bl	0x102859de0
102858f38:	cbz	x0, 0x10285901c
102858f3c:	ldp	x5, x6, [x0, #0x58]
102858f40:	nop
102858f44:	adrp	x7, 26335 ; 0x108f37000
102858f48:	add	x7, x7, #0xe28
102858f4c:	cmp	x5, x7
102858f50:	b.eq	0x102858f58
102858f54:	mov	x6, xzr
102858f58:	b.ne	0x102858f64
102858f5c:	ldr	x5, [x6]
102858f60:	b	0x102858f68
102858f64:	mov	x5, xzr
102858f68:	cbz	x5, 0x102858f7c
102858f6c:	orr	x5, xzr, #0x2
102858f70:	ldr	x6, [sp, #0x1a8]
102858f74:	str	w5, [x6, #0x30]
102858f78:	b	0x102858f84
102858f7c:	orr	x5, xzr, #0x2
102858f80:	ldr	x6, [sp, #0x1a8]
102858f84:	ldp	x7, x8, [x6, #0x10]
102858f88:	ldr	x2, [x6, #0x20]
102858f8c:	add	x1, x8, #0x1
102858f90:	cmp	x2, x1
102858f94:	b.hs	0x102858fe4
102858f98:	str	x0, [sp, #0x100]
102858f9c:	mov	x0, x7
102858fa0:	orr	x3, xzr, #0x1
102858fa4:	adrp	x4, 21652 ; 0x107cec000
102858fa8:	add	x4, x4, #0xd0
102858fac:	bl	0x10008c680
102858fb0:	ldr	x5, [sp, #0x1a8]
102858fb4:	str	x2, [x5, #0x20]
102858fb8:	adrp	x27, 39514 ; 0x10c2b2000
102858fbc:	ldr	w6, [x27, #0x360]
102858fc0:	cbz	w6, 0x102858fd0
102858fc4:	ldr	x6, [x5, #0x10]
102858fc8:	bl	0x100091de0
102858fcc:	stp	x0, x6, [x25]
102858fd0:	str	x0, [x5, #0x10]
102858fd4:	orr	x5, xzr, #0x2
102858fd8:	ldr	x6, [sp, #0x1a8]
102858fdc:	mov	x7, x0
102858fe0:	ldr	x0, [sp, #0x100]
102858fe4:	str	x1, [x6, #0x18]
102858fe8:	sub	x8, x1, #0x1
102858fec:	adrp	x27, 39514 ; 0x10c2b2000
102858ff0:	ldr	w9, [x27, #0x360]
102858ff4:	cbz	w9, 0x102859004
102858ff8:	ldr	x9, [x7, x8, lsl #3]
102858ffc:	bl	0x100091de0
102859000:	stp	x0, x9, [x25]
102859004:	str	x0, [x7, x8, lsl #3]
102859008:	nop
10285900c:	mov	x7, xzr
102859010:	ldr	x9, [sp, #0x70]
102859014:	ldr	x0, [sp, #0x110]
102859018:	b	0x102859200
10285901c:	ldr	x0, [sp, #0x70]
102859020:	ldr	x1, [sp, #0x90]
102859024:	ldr	x2, [sp, #0x110]
102859028:	ldr	x5, [sp, #0xf0]
10285902c:	ldr	x6, [sp, #0x60]
102859030:	ldr	x7, [sp, #0xe8]
102859034:	adrp	x11, 26359 ; 0x108f50000
102859038:	add	x11, x11, #0x3a8
10285903c:	adrp	x12, 26359 ; 0x108f50000
102859040:	add	x12, x12, #0x548
102859044:	adrp	x13, 26359 ; 0x108f50000
102859048:	add	x13, x13, #0x568
10285904c:	adrp	x14, 26359 ; 0x108f50000
102859050:	add	x14, x14, #0x588
102859054:	adrp	x15, 26359 ; 0x108f50000
102859058:	add	x15, x15, #0x5a8
10285905c:	mov	x3, x1
102859060:	mov	x4, x2
102859064:	ldr	x1, [sp, #0x1b0]
102859068:	mov	x2, x0
10285906c:	ldr	x0, [sp, #0x1a8]
102859070:	b	0x1028589cc
102859074:	cbz	x1, 0x10285909c
102859078:	ldp	x5, x6, [x1, #0x18]
10285907c:	adrp	x7, 26359 ; 0x108f50000
102859080:	add	x7, x7, #0x5c8
102859084:	cmp	x5, x7
102859088:	b.eq	0x102859090
10285908c:	mov	x6, xzr
102859090:	b.ne	0x10285909c
102859094:	ldr	x5, [x6]
102859098:	b	0x1028590a0
10285909c:	mov	x5, xzr
1028590a0:	cbz	x5, 0x1028590e8
1028590a4:	orr	x3, xzr, #0x1
1028590a8:	str	w3, [x0, #0x30]
1028590ac:	ldr	x1, [x0, #0x28]
1028590b0:	add	x2, sp, #0x138
1028590b4:	stp	xzr, xzr, [x2]
1028590b8:	stp	xzr, xzr, [x2, #0x10]
1028590bc:	stp	xzr, xzr, [x2, #0x20]
1028590c0:	stp	xzr, xzr, [x2, #0x30]
1028590c4:	stp	xzr, xzr, [x2, #0x40]
1028590c8:	stp	xzr, xzr, [x2, #0x50]
1028590cc:	adrp	x0, 22767 ; 0x108148000
1028590d0:	add	x0, x0, #0x4b8
1028590d4:	bl	0x100025010
1028590d8:	ldr	x0, [sp, #0x90]
1028590dc:	ldr	x1, [sp, #0x110]
1028590e0:	ldr	x2, [sp, #0x70]
1028590e4:	b	0x102859120
1028590e8:	mov	x0, x4
1028590ec:	mov	x1, x2
1028590f0:	mov	x2, x3
1028590f4:	ldp	x29, x30, [sp, #-0x8]
1028590f8:	add	sp, sp, #0x1a0
1028590fc:	ret
102859100:	str	x2, [sp, #0xe8]
102859104:	str	x5, [sp, #0x130]
102859108:	str	x1, [sp, #0xe0]
10285910c:	add	x0, sp, #0x138
102859110:	bl	0x100025080
102859114:	ldr	x0, [sp, #0xe8]
102859118:	ldr	x1, [sp, #0x130]
10285911c:	ldr	x2, [sp, #0xe0]
102859120:	ldp	x3, x4, [sp, #0x138]
102859124:	cbz	x3, 0x1028591ec
102859128:	ldr	x4, [x4]
10285912c:	ldr	x5, [sp, #0x1a8]
102859130:	ldp	x6, x7, [x5, #0x10]
102859134:	cmp	x7, x4
102859138:	b.ls	0x1028591f8
10285913c:	str	x1, [sp, #0x108]
102859140:	str	x4, [sp, #0xa8]
102859144:	str	x0, [sp, #0x88]
102859148:	str	x2, [sp, #0x68]
10285914c:	ldrsw	x2, [x3]
102859150:	ldr	x3, [x6, x4, lsl #3]
102859154:	orr	x4, xzr, #0x3
102859158:	str	w4, [x3, #0xc]
10285915c:	ldr	x1, [x5, #0x28]
102859160:	adrp	x0, 22767 ; 0x108148000
102859164:	add	x0, x0, #0x4b8
102859168:	bl	0x100009a80
10285916c:	nop
102859170:	mov	x3, xzr
102859174:	ldr	x4, [sp, #0x68]
102859178:	ldr	x5, [sp, #0x108]
10285917c:	ldr	x6, [sp, #0xa8]
102859180:	b	0x102859188
102859184:	add	x3, x3, #0x1
102859188:	cmp	x3, x4
10285918c:	b.ge	0x1028591a0
102859190:	ldr	x7, [x5, x3, lsl #3]
102859194:	cmp	x7, x6
102859198:	b.ne	0x102859184
10285919c:	b	0x1028591a4
1028591a0:	mov	x3, #-0x1
1028591a4:	tbnz	x3, #0x3f, 0x1028591b4
1028591a8:	ldr	x2, [sp, #0x88]
1028591ac:	mov	x1, x4
1028591b0:	b	0x102859100
1028591b4:	add	x1, x4, #0x1
1028591b8:	ldr	x2, [sp, #0x88]
1028591bc:	cmp	x2, x1
1028591c0:	b.hs	0x1028591e0
1028591c4:	mov	x0, x5
1028591c8:	orr	x3, xzr, #0x1
1028591cc:	adrp	x4, 23460 ; 0x1083fd000
1028591d0:	add	x4, x4, #0x8
1028591d4:	bl	0x10008c680
1028591d8:	ldr	x6, [sp, #0xa8]
1028591dc:	mov	x5, x0
1028591e0:	sub	x3, x1, #0x1
1028591e4:	str	x6, [x5, x3, lsl #3]
1028591e8:	b	0x102859100
1028591ec:	mov	x3, x0
1028591f0:	mov	x4, x1
1028591f4:	b	0x1028590e8
1028591f8:	bl	0x1000920b0
1028591fc:	add	x7, x7, #0x1
102859200:	cmp	x7, x9
102859204:	b.ge	0x102859218
102859208:	ldr	x10, [x0, x7, lsl #3]
10285920c:	cmp	x10, x8
102859210:	b.ne	0x1028591fc
102859214:	b	0x10285921c
102859218:	mov	x7, #-0x1
10285921c:	tbnz	x7, #0x3f, 0x10285922c
102859220:	ldr	x2, [sp, #0x90]
102859224:	mov	x1, x9
102859228:	b	0x102859260
10285922c:	add	x1, x9, #0x1
102859230:	ldr	x2, [sp, #0x90]
102859234:	cmp	x2, x1
102859238:	b.hs	0x102859258
10285923c:	str	x8, [sp, #0xe0]
102859240:	orr	x3, xzr, #0x1
102859244:	adrp	x4, 23460 ; 0x1083fd000
102859248:	add	x4, x4, #0x8
10285924c:	bl	0x10008c680
102859250:	orr	x5, xzr, #0x2
102859254:	ldr	x8, [sp, #0xe0]
102859258:	sub	x7, x1, #0x1
10285925c:	str	x8, [x0, x7, lsl #3]
102859260:	mov	x3, x0
102859264:	mov	x0, x1
102859268:	mov	x1, x2
10285926c:	mov	x2, x3
102859270:	b	0x102859028
102859274:	ldr	x5, [sp, #0xf0]
102859278:	ldr	x6, [sp, #0x60]
10285927c:	ldr	x7, [sp, #0xe8]
102859280:	adrp	x11, 26359 ; 0x108f50000
102859284:	add	x11, x11, #0x3a8
102859288:	adrp	x12, 26359 ; 0x108f50000
10285928c:	add	x12, x12, #0x548
102859290:	adrp	x13, 26359 ; 0x108f50000
102859294:	add	x13, x13, #0x568
102859298:	adrp	x14, 26359 ; 0x108f50000
10285929c:	add	x14, x14, #0x588
1028592a0:	adrp	x15, 26359 ; 0x108f50000
1028592a4:	add	x15, x15, #0x5a8
1028592a8:	mov	x3, x1
1028592ac:	mov	x4, x2
1028592b0:	ldr	x1, [sp, #0x1b0]
1028592b4:	mov	x2, x0
1028592b8:	ldr	x0, [sp, #0x1a8]
1028592bc:	b	0x1028589cc
1028592c0:	add	x8, x8, #0x1
1028592c4:	cmp	x8, x10
1028592c8:	b.ge	0x1028592dc
1028592cc:	ldr	x11, [x0, x8, lsl #3]
1028592d0:	cmp	x11, x9
1028592d4:	b.ne	0x1028592c0
1028592d8:	b	0x1028592e0
1028592dc:	mov	x8, #-0x1
1028592e0:	tbnz	x8, #0x3f, 0x1028592f0
1028592e4:	mov	x1, x10
1028592e8:	ldr	x8, [sp, #0x90]
1028592ec:	b	0x10285933c
1028592f0:	add	x1, x10, #0x1
1028592f4:	ldr	x8, [sp, #0x90]
1028592f8:	cmp	x8, x1
1028592fc:	b.hs	0x102859334
102859300:	str	x9, [sp, #0xe0]
102859304:	mov	x2, x8
102859308:	orr	x3, xzr, #0x1
10285930c:	adrp	x4, 23460 ; 0x1083fd000
102859310:	add	x4, x4, #0x8
102859314:	bl	0x10008c680
102859318:	orr	x5, xzr, #0x2
10285931c:	ldr	x6, [sp, #0x1a8]
102859320:	adrp	x7, 26359 ; 0x108f50000
102859324:	add	x7, x7, #0x568
102859328:	ldr	x9, [sp, #0xe0]
10285932c:	mov	x8, x2
102859330:	ldrsw	x2, [sp, #0x5c]
102859334:	sub	x10, x1, #0x1
102859338:	str	x9, [x0, x10, lsl #3]
10285933c:	str	x0, [sp, #0x130]
102859340:	stp	x8, x1, [sp, #0xd8]
102859344:	ldr	x1, [x6, #0x28]
102859348:	ldr	x3, [x6, #0x18]
10285934c:	str	x3, [sp, #0xd0]
102859350:	adrp	x0, 22767 ; 0x108148000
102859354:	add	x0, x0, #0x4b8
102859358:	bl	0x100009690
10285935c:	ldr	x3, [sp, #0xd0]
102859360:	sub	x3, x3, #0x1
102859364:	str	x3, [x0]
102859368:	ldp	x1, x0, [sp, #0xd8]
10285936c:	ldr	x2, [sp, #0x130]
102859370:	b	0x102859274
102859374:	ldr	x5, [sp, #0xf0]
102859378:	ldr	x6, [sp, #0x60]
10285937c:	ldr	x7, [sp, #0xe8]
102859380:	adrp	x11, 26359 ; 0x108f50000
102859384:	add	x11, x11, #0x3a8
102859388:	adrp	x12, 26359 ; 0x108f50000
10285938c:	add	x12, x12, #0x548
102859390:	adrp	x13, 26359 ; 0x108f50000
102859394:	add	x13, x13, #0x568
102859398:	adrp	x14, 26359 ; 0x108f50000
10285939c:	add	x14, x14, #0x588
1028593a0:	adrp	x15, 26359 ; 0x108f50000
1028593a4:	add	x15, x15, #0x5a8
1028593a8:	mov	x3, x0
1028593ac:	mov	x4, x2
1028593b0:	ldr	x0, [sp, #0x1a8]
1028593b4:	mov	x2, x1
1028593b8:	ldr	x1, [sp, #0x1b0]
1028593bc:	b	0x1028589cc
1028593c0:	add	x5, x5, #0x1
1028593c4:	cmp	x5, x6
1028593c8:	b.ge	0x1028593dc
1028593cc:	ldr	x7, [x0, x5, lsl #3]
1028593d0:	cmp	x7, x3
1028593d4:	b.ne	0x1028593c0
1028593d8:	b	0x1028593e0
1028593dc:	mov	x5, #-0x1
1028593e0:	tbnz	x5, #0x3f, 0x1028593f0
1028593e4:	ldr	x2, [sp, #0x90]
1028593e8:	mov	x1, x6
1028593ec:	b	0x10285941c
1028593f0:	add	x1, x6, #0x1
1028593f4:	ldr	x2, [sp, #0x90]
1028593f8:	cmp	x2, x1
1028593fc:	b.hs	0x102859414
102859400:	orr	x3, xzr, #0x1
102859404:	adrp	x4, 23460 ; 0x1083fd000
102859408:	add	x4, x4, #0x8
10285940c:	bl	0x10008c680
102859410:	ldr	x3, [sp, #0xc8]
102859414:	sub	x5, x1, #0x1
102859418:	str	x3, [x0, x5, lsl #3]
10285941c:	mov	x3, x0
102859420:	mov	x0, x2
102859424:	mov	x2, x3
102859428:	b	0x102859374
10285942c:	bl	0x1000920b0
102859430:	add	x3, x3, #0x1
102859434:	cmp	x3, x4
102859438:	b.ge	0x10285944c
10285943c:	ldr	x7, [x5, x3, lsl #3]
102859440:	cmp	x7, x6
102859444:	b.ne	0x102859430
102859448:	b	0x102859450
10285944c:	mov	x3, #-0x1
102859450:	tbnz	x3, #0x3f, 0x102859460
102859454:	ldr	x2, [sp, #0x90]
102859458:	mov	x1, x4
10285945c:	b	0x102859494
102859460:	add	x1, x4, #0x1
102859464:	ldr	x2, [sp, #0x90]
102859468:	cmp	x2, x1
10285946c:	b.hs	0x10285948c
102859470:	mov	x0, x5
102859474:	orr	x3, xzr, #0x1
102859478:	adrp	x4, 23460 ; 0x1083fd000
10285947c:	add	x4, x4, #0x8
102859480:	bl	0x10008c680
102859484:	ldr	x6, [sp, #0xc0]
102859488:	mov	x5, x0
10285948c:	sub	x7, x1, #0x1
102859490:	str	x6, [x5, x7, lsl #3]
102859494:	ldr	x0, [sp, #0x1a8]
102859498:	ldr	x6, [sp, #0x60]
10285949c:	ldr	x7, [sp, #0xe8]
1028594a0:	adrp	x11, 26359 ; 0x108f50000
1028594a4:	add	x11, x11, #0x3a8
1028594a8:	adrp	x12, 26359 ; 0x108f50000
1028594ac:	add	x12, x12, #0x548
1028594b0:	adrp	x13, 26359 ; 0x108f50000
1028594b4:	add	x13, x13, #0x568
1028594b8:	adrp	x14, 26359 ; 0x108f50000
1028594bc:	add	x14, x14, #0x588
1028594c0:	adrp	x15, 26359 ; 0x108f50000
1028594c4:	add	x15, x15, #0x5a8
1028594c8:	mov	x3, x2
1028594cc:	mov	x4, x5
1028594d0:	ldr	x5, [sp, #0xf0]
1028594d4:	mov	x2, x1
1028594d8:	ldr	x1, [sp, #0x1b0]
1028594dc:	b	0x1028589cc
1028594e0:	bl	0x1000920b0
1028594e4:	stp	x1, x2, [sp, #0xd8]
1028594e8:	str	x5, [sp, #0x130]
1028594ec:	add	x0, sp, #0x138
1028594f0:	bl	0x100025080
1028594f4:	ldr	x0, [sp, #0xe0]
1028594f8:	ldr	x1, [sp, #0x130]
1028594fc:	ldr	x2, [sp, #0xd8]
102859500:	ldp	x3, x4, [sp, #0x138]
102859504:	cbz	x3, 0x1028595cc
102859508:	ldr	x4, [x4]
10285950c:	ldr	x5, [sp, #0x1a8]
102859510:	ldp	x6, x7, [x5, #0x10]
102859514:	cmp	x7, x4
102859518:	b.ls	0x102859614
10285951c:	str	x4, [sp, #0xb0]
102859520:	str	x0, [sp, #0x98]
102859524:	str	x2, [sp, #0x78]
102859528:	str	x1, [sp, #0x118]
10285952c:	ldrsw	x2, [x3]
102859530:	ldr	x3, [x6, x4, lsl #3]
102859534:	orr	x4, xzr, #0x3
102859538:	str	w4, [x3, #0xc]
10285953c:	ldr	x1, [x5, #0x28]
102859540:	adrp	x0, 22767 ; 0x108148000
102859544:	add	x0, x0, #0x4b8
102859548:	bl	0x100009a80
10285954c:	nop
102859550:	mov	x3, xzr
102859554:	ldr	x4, [sp, #0x78]
102859558:	ldr	x5, [sp, #0x118]
10285955c:	ldr	x6, [sp, #0xb0]
102859560:	b	0x102859568
102859564:	add	x3, x3, #0x1
102859568:	cmp	x3, x4
10285956c:	b.ge	0x102859580
102859570:	ldr	x7, [x5, x3, lsl #3]
102859574:	cmp	x7, x6
102859578:	b.ne	0x102859564
10285957c:	b	0x102859584
102859580:	mov	x3, #-0x1
102859584:	tbnz	x3, #0x3f, 0x102859594
102859588:	ldr	x2, [sp, #0x98]
10285958c:	mov	x1, x4
102859590:	b	0x1028594e4
102859594:	add	x1, x4, #0x1
102859598:	ldr	x2, [sp, #0x98]
10285959c:	cmp	x2, x1
1028595a0:	b.hs	0x1028595c0
1028595a4:	mov	x0, x5
1028595a8:	orr	x3, xzr, #0x1
1028595ac:	adrp	x4, 23460 ; 0x1083fd000
1028595b0:	add	x4, x4, #0x8
1028595b4:	bl	0x10008c680
1028595b8:	ldr	x6, [sp, #0xb0]
1028595bc:	mov	x5, x0
1028595c0:	sub	x3, x1, #0x1
1028595c4:	str	x6, [x5, x3, lsl #3]
1028595c8:	b	0x1028594e4
1028595cc:	ldr	x5, [sp, #0xf0]
1028595d0:	ldr	x6, [sp, #0x60]
1028595d4:	ldr	x7, [sp, #0xe8]
1028595d8:	orr	x8, xzr, #0x2
1028595dc:	adrp	x11, 26359 ; 0x108f50000
1028595e0:	add	x11, x11, #0x3a8
1028595e4:	mov	x3, x0
1028595e8:	mov	x4, x1
1028595ec:	ldp	x0, x1, [sp, #0x1a8]
1028595f0:	adrp	x12, 26359 ; 0x108f50000
1028595f4:	add	x12, x12, #0x548
1028595f8:	adrp	x13, 26359 ; 0x108f50000
1028595fc:	add	x13, x13, #0x568
102859600:	adrp	x14, 26359 ; 0x108f50000
102859604:	add	x14, x14, #0x588
102859608:	adrp	x15, 26359 ; 0x108f50000
10285960c:	add	x15, x15, #0x5a8
102859610:	b	0x1028589cc
102859614:	bl	0x1000920b0
102859618:	stp	x1, x2, [sp, #0xe0]
10285961c:	str	x5, [sp, #0x130]
102859620:	add	x0, sp, #0x138
102859624:	bl	0x100025080
102859628:	ldr	x0, [sp, #0xe8]
10285962c:	ldr	x1, [sp, #0x130]
102859630:	ldr	x2, [sp, #0xe0]
102859634:	ldp	x3, x4, [sp, #0x138]
102859638:	cbz	x3, 0x102859700
10285963c:	ldr	x4, [x4]
102859640:	ldr	x5, [sp, #0x1a8]
102859644:	ldp	x6, x7, [x5, #0x10]
102859648:	cmp	x7, x4
10285964c:	b.ls	0x102859728
102859650:	str	x4, [sp, #0xb8]
102859654:	str	x0, [sp, #0xa0]
102859658:	str	x2, [sp, #0x80]
10285965c:	str	x1, [sp, #0x120]
102859660:	ldrsw	x2, [x3]
102859664:	ldr	x3, [x6, x4, lsl #3]
102859668:	orr	x4, xzr, #0x3
10285966c:	str	w4, [x3, #0xc]
102859670:	ldr	x1, [x5, #0x28]
102859674:	adrp	x0, 22767 ; 0x108148000
102859678:	add	x0, x0, #0x4b8
10285967c:	bl	0x100009a80
102859680:	nop
102859684:	mov	x3, xzr
102859688:	ldr	x4, [sp, #0x80]
10285968c:	ldr	x5, [sp, #0x120]
102859690:	ldr	x6, [sp, #0xb8]
102859694:	b	0x10285969c
102859698:	add	x3, x3, #0x1
10285969c:	cmp	x3, x4
1028596a0:	b.ge	0x1028596b4
1028596a4:	ldr	x7, [x5, x3, lsl #3]
1028596a8:	cmp	x7, x6
1028596ac:	b.ne	0x102859698
1028596b0:	b	0x1028596b8
1028596b4:	mov	x3, #-0x1
1028596b8:	tbnz	x3, #0x3f, 0x1028596c8
1028596bc:	ldr	x2, [sp, #0xa0]
1028596c0:	mov	x1, x4
1028596c4:	b	0x102859618
1028596c8:	add	x1, x4, #0x1
1028596cc:	ldr	x2, [sp, #0xa0]
1028596d0:	cmp	x2, x1
1028596d4:	b.hs	0x1028596f4
1028596d8:	mov	x0, x5
1028596dc:	orr	x3, xzr, #0x1
1028596e0:	adrp	x4, 23460 ; 0x1083fd000
1028596e4:	add	x4, x4, #0x8
1028596e8:	bl	0x10008c680
1028596ec:	ldr	x6, [sp, #0xb8]
1028596f0:	mov	x5, x0
1028596f4:	sub	x3, x1, #0x1
1028596f8:	str	x6, [x5, x3, lsl #3]
1028596fc:	b	0x102859618
102859700:	orr	x3, xzr, #0x2
102859704:	mov	x4, x2
102859708:	mov	x5, x1
10285970c:	ldr	x1, [sp, #0x1b0]
102859710:	mov	x2, x0
102859714:	ldr	x0, [sp, #0x1a8]
102859718:	mov	x3, x2
10285971c:	mov	x2, x4
102859720:	mov	x4, x5
102859724:	b	0x1028589a8
102859728:	bl	0x1000920b0
10285972c:	nop
102859730:	stp	x0, x1, [sp, #0x8]
102859734:	mov	x3, x30
102859738:	bl	0x10008fe50
10285973c:	ldp	x0, x1, [sp, #0x8]
102859740:	b	0x1028588d0
102859744:	udf	#0x0
102859748:	udf	#0x0
10285974c:	udf	#0x0

# ====== 0x102859750  google3/third_party/jetski/enterprise/enterprise.(*view).update ======
102859750:	ldr	x16, [x28, #0x10]
102859754:	sub	x17, sp, #0x70
102859758:	cmp	x17, x16
10285975c:	b.ls	0x102859a60
102859760:	str	x30, [sp, #-0xf0]!
102859764:	stur	x29, [sp, #-0x8]
102859768:	sub	x29, sp, #0x8
10285976c:	str	x0, [sp, #0xf8]
102859770:	stp	x1, x2, [sp, #0x100]
102859774:	ldr	x1, [x0, #0x38]
102859778:	ldrsw	x3, [x0, #0x30]
10285977c:	str	w3, [sp, #0x54]
102859780:	add	x2, sp, #0x88
102859784:	stp	xzr, xzr, [x2]
102859788:	stp	xzr, xzr, [x2, #0x10]
10285978c:	stp	xzr, xzr, [x2, #0x20]
102859790:	stp	xzr, xzr, [x2, #0x30]
102859794:	stp	xzr, xzr, [x2, #0x40]
102859798:	stp	xzr, xzr, [x2, #0x50]
10285979c:	adrp	x0, 22793 ; 0x108162000
1028597a0:	add	x0, x0, #0xc20
1028597a4:	bl	0x100025010
1028597a8:	ldrsw	x0, [sp, #0x54]
1028597ac:	b	0x1028597d0
1028597b0:	str	w1, [sp, #0x50]
1028597b4:	add	x0, sp, #0x88
1028597b8:	bl	0x100025080
1028597bc:	ldrsw	x1, [sp, #0x50]
1028597c0:	cmp	w1, #0x9
1028597c4:	orr	x1, xzr, #0x2
1028597c8:	ldrsw	x2, [sp, #0x54]
1028597cc:	csel	x0, x1, x2, eq
1028597d0:	str	w0, [sp, #0x54]
1028597d4:	ldp	x1, x2, [sp, #0x88]
1028597d8:	cbz	x1, 0x102859808
1028597dc:	ldr	x1, [x2]
1028597e0:	ldr	x2, [sp, #0xf8]
1028597e4:	ldp	x3, x4, [x2, #0x10]
1028597e8:	cmp	x4, x1
1028597ec:	b.ls	0x102859a58
1028597f0:	ldr	x1, [x3, x1, lsl #3]
1028597f4:	cbz	x1, 0x102859800
1028597f8:	ldrsw	x1, [x1, #0xc]
1028597fc:	b	0x1028597b0
102859800:	mov	x1, xzr
102859804:	b	0x1028597b0
102859808:	ldr	x1, [sp, #0xf8]
10285980c:	ldr	x1, [x1, #0x18]
102859810:	str	x1, [sp, #0x60]
102859814:	adrp	x0, 25646 ; 0x108c87000
102859818:	add	x0, x0, #0x540
10285981c:	bl	0x100021410
102859820:	str	x0, [sp, #0x68]
102859824:	ldr	x1, [sp, #0x60]
102859828:	str	w1, [x0, #0x38]
10285982c:	mov	x1, xzr
102859830:	b	0x102859844
102859834:	str	x1, [x0, x6, lsl #3]
102859838:	ldr	x6, [sp, #0x60]
10285983c:	add	x1, x6, #0x1
102859840:	mov	x0, x5
102859844:	ldr	x5, [sp, #0x108]
102859848:	cmp	x5, x1
10285984c:	b.le	0x10285997c
102859850:	str	x1, [sp, #0x60]
102859854:	ldp	x6, x7, [x0, #0x8]
102859858:	ldr	x2, [x0, #0x18]
10285985c:	add	x7, x7, #0x1
102859860:	ldr	x8, [sp, #0x100]
102859864:	ldr	x9, [x8, x1, lsl #3]
102859868:	cmp	x2, x7
10285986c:	b.hs	0x1028598c0
102859870:	str	x9, [sp, #0x58]
102859874:	mov	x0, x6
102859878:	mov	x1, x7
10285987c:	orr	x3, xzr, #0x1
102859880:	adrp	x4, 23459 ; 0x1083fc000
102859884:	add	x4, x4, #0xf48
102859888:	bl	0x10008c680
10285988c:	ldr	x5, [sp, #0x68]
102859890:	str	x2, [x5, #0x18]
102859894:	adrp	x27, 39513 ; 0x10c2b2000
102859898:	ldr	w6, [x27, #0x360]
10285989c:	cbz	w6, 0x1028598ac
1028598a0:	ldr	x2, [x5, #0x8]
1028598a4:	bl	0x100091de0
1028598a8:	stp	x0, x2, [x25]
1028598ac:	str	x0, [x5, #0x8]
1028598b0:	ldr	x9, [sp, #0x58]
1028598b4:	mov	x7, x1
1028598b8:	mov	x6, x0
1028598bc:	ldr	x0, [sp, #0x68]
1028598c0:	str	x7, [x0, #0x10]
1028598c4:	sub	x2, x7, #0x1
1028598c8:	str	w9, [x6, x2, lsl #2]
1028598cc:	ldr	x2, [sp, #0xf8]
1028598d0:	ldp	x3, x4, [x2, #0x10]
1028598d4:	cmp	x9, x4
1028598d8:	b.hs	0x102859a54
1028598dc:	ldr	x1, [x3, x9, lsl #3]
1028598e0:	adrp	x0, 26334 ; 0x108f37000
1028598e4:	add	x0, x0, #0xb08
1028598e8:	bl	0x1003f8d20
1028598ec:	adrp	x2, 26334 ; 0x108f37000
1028598f0:	add	x2, x2, #0xb08
1028598f4:	cmp	x0, x2
1028598f8:	b.ne	0x102859a40
1028598fc:	ldr	x5, [sp, #0x68]
102859900:	ldp	x0, x6, [x5, #0x20]
102859904:	ldr	x2, [x5, #0x30]
102859908:	add	x6, x6, #0x1
10285990c:	cmp	x2, x6
102859910:	b.hs	0x102859958
102859914:	str	x1, [sp, #0x80]
102859918:	mov	x1, x6
10285991c:	orr	x3, xzr, #0x1
102859920:	adrp	x4, 21651 ; 0x107cec000
102859924:	add	x4, x4, #0xd0
102859928:	bl	0x10008c680
10285992c:	ldr	x5, [sp, #0x68]
102859930:	str	x2, [x5, #0x30]
102859934:	adrp	x27, 39513 ; 0x10c2b2000
102859938:	ldr	w6, [x27, #0x360]
10285993c:	cbz	w6, 0x10285994c
102859940:	ldr	x6, [x5, #0x20]
102859944:	bl	0x100091de0
102859948:	stp	x0, x6, [x25]
10285994c:	str	x0, [x5, #0x20]
102859950:	mov	x6, x1
102859954:	ldr	x1, [sp, #0x80]
102859958:	str	x6, [x5, #0x28]
10285995c:	sub	x6, x6, #0x1
102859960:	adrp	x27, 39513 ; 0x10c2b2000
102859964:	ldr	w7, [x27, #0x360]
102859968:	cbz	w7, 0x102859834
10285996c:	ldr	x7, [x0, x6, lsl #3]
102859970:	bl	0x100091de0
102859974:	stp	x1, x7, [x25]
102859978:	b	0x102859834
10285997c:	orr	x0, xzr, #0x20
102859980:	adrp	x1, 25023 ; 0x108a18000
102859984:	add	x1, x1, #0xb58
102859988:	orr	x2, xzr, #0x1
10285998c:	bl	0x100022410
102859990:	str	x0, [sp, #0x78]
102859994:	adrp	x0, 26234 ; 0x108ed3000
102859998:	add	x0, x0, #0xab8
10285999c:	bl	0x100021410
1028599a0:	ldr	x3, [sp, #0xf8]
1028599a4:	ldp	x3, x4, [x3]
1028599a8:	str	x4, [x0, #0x10]
1028599ac:	adrp	x27, 39513 ; 0x10c2b2000
1028599b0:	ldr	w4, [x27, #0x360]
1028599b4:	cbz	w4, 0x1028599c0
1028599b8:	bl	0x100091dd0
1028599bc:	str	x3, [x25]
1028599c0:	str	x0, [sp, #0x70]
1028599c4:	str	x3, [x0, #0x8]
1028599c8:	ldrsw	x1, [sp, #0x54]
1028599cc:	str	w1, [x0, #0x28]
1028599d0:	cmp	w1, #0x2
1028599d4:	cset	x1, ne
1028599d8:	strb	w1, [x0, #0x78]
1028599dc:	adrp	x0, 26063 ; 0x108e28000
1028599e0:	add	x0, x0, #0xec8
1028599e4:	bl	0x100021410
1028599e8:	adrp	x27, 39513 ; 0x10c2b2000
1028599ec:	ldr	w1, [x27, #0x360]
1028599f0:	cbnz	w1, 0x102859a00
1028599f4:	ldp	x3, x1, [sp, #0x70]
1028599f8:	ldr	x5, [sp, #0x68]
1028599fc:	b	0x102859a24
102859a00:	ldr	x1, [sp, #0x78]
102859a04:	ldr	x2, [x1, #0x8]
102859a08:	ldr	x3, [sp, #0x70]
102859a0c:	ldr	x4, [x3, #0x40]
102859a10:	bl	0x100091e10
102859a14:	ldr	x5, [sp, #0x68]
102859a18:	stp	x5, x0, [x25]
102859a1c:	stp	x4, x3, [x25, #0x10]
102859a20:	str	x2, [x25, #0x20]
102859a24:	str	x5, [x0, #0x8]
102859a28:	str	x0, [x3, #0x40]
102859a2c:	str	x3, [x1, #0x8]
102859a30:	mov	x0, x1
102859a34:	ldur	x29, [sp, #-0x8]
102859a38:	ldr	x30, [sp], #0xf0
102859a3c:	ret
102859a40:	adrp	x1, 21651 ; 0x107cec000
102859a44:	add	x1, x1, #0xd0
102859a48:	adrp	x2, 23842 ; 0x10857b000
102859a4c:	add	x2, x2, #0x940
102859a50:	bl	0x10001d830
102859a54:	bl	0x1000920b0
102859a58:	bl	0x1000920b0
102859a5c:	nop
102859a60:	stp	x0, x1, [sp, #0x8]
102859a64:	stp	x2, x3, [sp, #0x18]
102859a68:	mov	x3, x30
102859a6c:	bl	0x10008fe50
102859a70:	ldp	x0, x1, [sp, #0x8]
102859a74:	ldp	x2, x3, [sp, #0x18]
102859a78:	b	0x102859750
102859a7c:	udf	#0x0

# ====== 0x102859a80  google3/third_party/jetski/enterprise/enterprise.promptTitle ======
102859a80:	ldr	x16, [x28, #0x10]
102859a84:	sub	x17, sp, #0xa0
102859a88:	cmp	x17, x16
102859a8c:	b.ls	0x102859b80
102859a90:	sub	x20, sp, #0x120
102859a94:	stp	x29, x30, [x20, #-0x8]
102859a98:	mov	sp, x20
102859a9c:	sub	x29, sp, #0x8
102859aa0:	str	x0, [sp, #0x128]
102859aa4:	bl	0x100132910
102859aa8:	str	x0, [sp, #0x108]
102859aac:	str	x1, [sp, #0xf8]
102859ab0:	nop
102859ab4:	mov	x2, #0xa
102859ab8:	bl	0x10000c700
102859abc:	cmn	x0, #0x1
102859ac0:	b.eq	0x102859ae0
102859ac4:	ldr	x2, [sp, #0xf8]
102859ac8:	cmp	x0, x2
102859acc:	b.hi	0x102859b78
102859ad0:	mov	x1, x0
102859ad4:	ldr	x0, [sp, #0x108]
102859ad8:	bl	0x100132910
102859adc:	b	0x102859ae8
102859ae0:	ldr	x1, [sp, #0xf8]
102859ae4:	ldr	x0, [sp, #0x108]
102859ae8:	str	x0, [sp, #0x110]
102859aec:	str	x1, [sp, #0x100]
102859af0:	mov	x2, x1
102859af4:	mov	x1, x0
102859af8:	add	x0, sp, #0x78
102859afc:	bl	0x10006c550
102859b00:	cmp	x1, #0x3c
102859b04:	b.gt	0x102859b3c
102859b08:	ldr	x0, [sp, #0x100]
102859b0c:	cbnz	x0, 0x102859b28
102859b10:	adrp	x0, 2927 ; 0x1033c8000
102859b14:	add	x0, x0, #0xdd3
102859b18:	orr	x1, xzr, #0x10
102859b1c:	ldp	x29, x30, [sp, #-0x8]
102859b20:	add	sp, sp, #0x120
102859b24:	ret
102859b28:	mov	x1, x0
102859b2c:	ldr	x0, [sp, #0x110]
102859b30:	ldp	x29, x30, [sp, #-0x8]
102859b34:	add	sp, sp, #0x120
102859b38:	ret
102859b3c:	mov	x1, x0
102859b40:	mov	x3, x2
102859b44:	add	x0, sp, #0x38
102859b48:	orr	x2, xzr, #0x3c
102859b4c:	bl	0x10006c6d0
102859b50:	mov	x2, x1
102859b54:	adrp	x3, 2674 ; 0x1032cb000
102859b58:	add	x3, x3, #0x69f
102859b5c:	orr	x4, xzr, #0x3
102859b60:	mov	x1, x0
102859b64:	mov	x0, xzr
102859b68:	bl	0x10006bdb0
102859b6c:	ldp	x29, x30, [sp, #-0x8]
102859b70:	add	sp, sp, #0x120
102859b74:	ret
102859b78:	bl	0x1000920b0
102859b7c:	nop
102859b80:	stp	x0, x1, [sp, #0x8]
102859b84:	mov	x3, x30
102859b88:	bl	0x10008fe50
102859b8c:	ldp	x0, x1, [sp, #0x8]
102859b90:	b	0x102859a80
102859b94:	udf	#0x0
102859b98:	udf	#0x0
102859b9c:	udf	#0x0

# ====== 0x102859ba0  google3/third_party/jetski/enterprise/enterprise.(*session).createBatch ======
102859ba0:	ldr	x16, [x28, #0x10]
102859ba4:	cmp	sp, x16
102859ba8:	b.ls	0x102859db8
102859bac:	str	x30, [sp, #-0x60]!
102859bb0:	stur	x29, [sp, #-0x8]
102859bb4:	sub	x29, sp, #0x8
102859bb8:	str	x1, [sp, #0x70]
102859bbc:	str	x0, [sp, #0x68]
102859bc0:	adrp	x0, 2680 ; 0x1032d1000
102859bc4:	add	x0, x0, #0xe77
102859bc8:	mov	x3, x2
102859bcc:	mov	x2, x1
102859bd0:	orr	x1, xzr, #0x4
102859bd4:	bl	0x10285ad10
102859bd8:	str	x0, [sp, #0x50]
102859bdc:	orr	x0, xzr, #0x8
102859be0:	adrp	x1, 24068 ; 0x10865d000
102859be4:	add	x1, x1, #0xbd8
102859be8:	orr	x2, xzr, #0x1
102859bec:	bl	0x100021ac0
102859bf0:	str	x0, [sp, #0x48]
102859bf4:	adrp	x0, 25874 ; 0x108d6b000
102859bf8:	add	x0, x0, #0x1f8
102859bfc:	bl	0x100021410
102859c00:	ldr	x4, [sp, #0x68]
102859c04:	ldp	x5, x6, [x4, #0x10]
102859c08:	str	x6, [x0, #0x10]
102859c0c:	adrp	x27, 39513 ; 0x10c2b2000
102859c10:	ldr	w6, [x27, #0x360]
102859c14:	cbz	w6, 0x102859c20
102859c18:	bl	0x100091dd0
102859c1c:	str	x5, [x25]
102859c20:	str	x5, [x0, #0x8]
102859c24:	ldp	x1, x2, [x4, #0x20]
102859c28:	str	x2, [x0, #0x20]
102859c2c:	adrp	x27, 39513 ; 0x10c2b2000
102859c30:	ldr	w2, [x27, #0x360]
102859c34:	cbz	w2, 0x102859c40
102859c38:	bl	0x100091dd0
102859c3c:	str	x1, [x25]
102859c40:	str	x0, [sp, #0x40]
102859c44:	str	x1, [x0, #0x18]
102859c48:	adrp	x0, 26209 ; 0x108eba000
102859c4c:	add	x0, x0, #0x30
102859c50:	bl	0x100021410
102859c54:	ldr	x1, [sp, #0x68]
102859c58:	ldp	x2, x3, [x1, #0x20]
102859c5c:	str	x3, [x0, #0x20]
102859c60:	adrp	x27, 39513 ; 0x10c2b2000
102859c64:	ldr	w3, [x27, #0x360]
102859c68:	cbz	w3, 0x102859c74
102859c6c:	bl	0x100091dd0
102859c70:	str	x2, [x25]
102859c74:	str	x2, [x0, #0x18]
102859c78:	ldp	x2, x3, [x1, #0x10]
102859c7c:	str	x3, [x0, #0x40]
102859c80:	adrp	x27, 39513 ; 0x10c2b2000
102859c84:	ldr	w3, [x27, #0x360]
102859c88:	cbz	w3, 0x102859c94
102859c8c:	bl	0x100091dd0
102859c90:	str	x2, [x25]
102859c94:	str	x0, [sp, #0x38]
102859c98:	str	x2, [x0, #0x38]
102859c9c:	adrp	x0, 26134 ; 0x108e6f000
102859ca0:	add	x0, x0, #0xd40
102859ca4:	bl	0x100021410
102859ca8:	str	x0, [sp, #0x30]
102859cac:	orr	x2, xzr, #0x1
102859cb0:	strb	w2, [x0, #0x74]
102859cb4:	orr	x0, xzr, #0x8
102859cb8:	adrp	x1, 23547 ; 0x108454000
102859cbc:	add	x1, x1, #0x318
102859cc0:	bl	0x100021ac0
102859cc4:	adrp	x27, 39513 ; 0x10c2b2000
102859cc8:	ldr	w1, [x27, #0x360]
102859ccc:	cbnz	w1, 0x102859cdc
102859cd0:	ldr	x1, [sp, #0x30]
102859cd4:	ldr	x3, [sp, #0x50]
102859cd8:	b	0x102859cf4
102859cdc:	ldr	x1, [sp, #0x30]
102859ce0:	ldr	x2, [x1, #0x8]
102859ce4:	bl	0x100091df0
102859ce8:	ldr	x3, [sp, #0x50]
102859cec:	stp	x3, x0, [x25]
102859cf0:	str	x2, [x25, #0x10]
102859cf4:	str	x3, [x0]
102859cf8:	orr	x2, xzr, #0x1
102859cfc:	str	x2, [x1, #0x18]
102859d00:	stp	x0, x2, [x1, #0x8]
102859d04:	ldr	x2, [sp, #0x68]
102859d08:	ldr	x3, [x2, #0x38]
102859d0c:	adrp	x27, 39513 ; 0x10c2b2000
102859d10:	ldr	w4, [x27, #0x360]
102859d14:	cbnz	w4, 0x102859d24
102859d18:	ldp	x6, x4, [sp, #0x40]
102859d1c:	ldr	x8, [sp, #0x38]
102859d20:	b	0x102859d54
102859d24:	ldr	x4, [sp, #0x48]
102859d28:	ldr	x5, [x4]
102859d2c:	ldr	x6, [sp, #0x40]
102859d30:	ldr	x7, [x6, #0x28]
102859d34:	ldr	x8, [sp, #0x38]
102859d38:	ldr	x9, [x8, #0x78]
102859d3c:	ldr	x10, [x1, #0x50]
102859d40:	bl	0x100091e40
102859d44:	stp	x3, x10, [x25]
102859d48:	stp	x1, x9, [x25, #0x10]
102859d4c:	stp	x8, x7, [x25, #0x20]
102859d50:	stp	x6, x5, [x25, #0x30]
102859d54:	str	x3, [x1, #0x50]
102859d58:	str	x1, [x8, #0x78]
102859d5c:	str	x8, [x6, #0x28]
102859d60:	str	x6, [x4]
102859d64:	adrp	x0, 25874 ; 0x108d6b000
102859d68:	add	x0, x0, #0x5a0
102859d6c:	bl	0x100021410
102859d70:	ldr	x1, [sp, #0x68]
102859d74:	ldp	x1, x2, [x1, #0x10]
102859d78:	str	x2, [x0, #0x40]
102859d7c:	adrp	x27, 39513 ; 0x10c2b2000
102859d80:	ldr	w2, [x27, #0x360]
102859d84:	cbnz	w2, 0x102859d90
102859d88:	ldr	x2, [sp, #0x48]
102859d8c:	b	0x102859d9c
102859d90:	bl	0x100091de0
102859d94:	ldr	x2, [sp, #0x48]
102859d98:	stp	x1, x2, [x25]
102859d9c:	str	x1, [x0, #0x38]
102859da0:	adrp	x1, 26359 ; 0x108f50000
102859da4:	add	x1, x1, #0x388
102859da8:	stp	x1, x2, [x0, #0x8]
102859dac:	ldur	x29, [sp, #-0x8]
102859db0:	ldr	x30, [sp], #0x60
102859db4:	ret
102859db8:	stp	x0, x1, [sp, #0x8]
102859dbc:	str	x2, [sp, #0x18]
102859dc0:	mov	x3, x30
102859dc4:	bl	0x10008fe50
102859dc8:	ldp	x0, x1, [sp, #0x8]
102859dcc:	ldr	x2, [sp, #0x18]
102859dd0:	b	0x102859ba0
102859dd4:	udf	#0x0
102859dd8:	udf	#0x0
102859ddc:	udf	#0x0

# ====== 0x102859de0  google3/third_party/jetski/enterprise/enterprise.convertStep ======
102859de0:	ldr	x16, [x28, #0x10]
102859de4:	sub	x17, sp, #0xa0
102859de8:	cmp	x17, x16
102859dec:	b.ls	0x10285a904
102859df0:	sub	x20, sp, #0x120
102859df4:	stp	x29, x30, [x20, #-0x8]
102859df8:	mov	sp, x20
102859dfc:	sub	x29, sp, #0x8
102859e00:	cbz	x0, 0x102859e28
102859e04:	ldp	x3, x4, [x0, #0x10]
102859e08:	adrp	x5, 26359 ; 0x108f50000
102859e0c:	add	x5, x5, #0x3e8
102859e10:	cmp	x3, x5
102859e14:	b.eq	0x102859e1c
102859e18:	mov	x4, xzr
102859e1c:	b.ne	0x102859e30
102859e20:	ldr	x3, [x4]
102859e24:	b	0x102859e34
102859e28:	adrp	x5, 26359 ; 0x108f50000
102859e2c:	add	x5, x5, #0x3e8
102859e30:	mov	x3, xzr
102859e34:	str	x0, [sp, #0x128]
102859e38:	cbnz	x3, 0x10285a3f0
102859e3c:	cbz	x0, 0x102859e64
102859e40:	ldp	x3, x4, [x0, #0x10]
102859e44:	adrp	x5, 26359 ; 0x108f50000
102859e48:	add	x5, x5, #0x428
102859e4c:	cmp	x3, x5
102859e50:	b.eq	0x102859e58
102859e54:	mov	x4, xzr
102859e58:	b.ne	0x102859e6c
102859e5c:	ldr	x3, [x4]
102859e60:	b	0x102859e70
102859e64:	adrp	x5, 26359 ; 0x108f50000
102859e68:	add	x5, x5, #0x428
102859e6c:	mov	x3, xzr
102859e70:	cbnz	x3, 0x10285a1e8
102859e74:	cbz	x0, 0x102859e9c
102859e78:	ldp	x3, x4, [x0, #0x10]
102859e7c:	adrp	x5, 26359 ; 0x108f50000
102859e80:	add	x5, x5, #0x468
102859e84:	cmp	x3, x5
102859e88:	b.eq	0x102859e90
102859e8c:	mov	x4, xzr
102859e90:	b.ne	0x102859ea4
102859e94:	ldr	x3, [x4]
102859e98:	b	0x102859ea8
102859e9c:	adrp	x5, 26359 ; 0x108f50000
102859ea0:	add	x5, x5, #0x468
102859ea4:	mov	x3, xzr
102859ea8:	cbnz	x3, 0x10285a0d8
102859eac:	cbz	x0, 0x102859ed4
102859eb0:	ldp	x3, x4, [x0, #0x10]
102859eb4:	adrp	x5, 26359 ; 0x108f50000
102859eb8:	add	x5, x5, #0x488
102859ebc:	cmp	x3, x5
102859ec0:	b.eq	0x102859ec8
102859ec4:	mov	x4, xzr
102859ec8:	b.ne	0x102859edc
102859ecc:	ldr	x3, [x4]
102859ed0:	b	0x102859ee0
102859ed4:	adrp	x5, 26359 ; 0x108f50000
102859ed8:	add	x5, x5, #0x488
102859edc:	mov	x3, xzr
102859ee0:	cbnz	x3, 0x102859fcc
102859ee4:	cbz	x0, 0x102859f0c
102859ee8:	ldp	x3, x4, [x0, #0x10]
102859eec:	adrp	x5, 26359 ; 0x108f50000
102859ef0:	add	x5, x5, #0x4a8
102859ef4:	cmp	x3, x5
102859ef8:	b.eq	0x102859f00
102859efc:	mov	x4, xzr
102859f00:	b.ne	0x102859f14
102859f04:	ldr	x3, [x4]
102859f08:	b	0x102859f18
102859f0c:	adrp	x5, 26359 ; 0x108f50000
102859f10:	add	x5, x5, #0x4a8
102859f14:	mov	x3, xzr
102859f18:	cbz	x3, 0x102859f40
102859f1c:	ldp	x3, x4, [x3, #0x10]
102859f20:	adrp	x6, 26359 ; 0x108f50000
102859f24:	add	x6, x6, #0x4c8
102859f28:	cmp	x3, x6
102859f2c:	b.eq	0x102859f34
102859f30:	mov	x4, xzr
102859f34:	b.ne	0x102859f48
102859f38:	ldr	x3, [x4]
102859f3c:	b	0x102859f4c
102859f40:	adrp	x6, 26359 ; 0x108f50000
102859f44:	add	x6, x6, #0x4c8
102859f48:	mov	x3, xzr
102859f4c:	cbz	x3, 0x102859f6c
102859f50:	ldr	x3, [x3, #0x10]
102859f54:	cbz	x3, 0x102859f60
102859f58:	ldp	x3, x4, [x3]
102859f5c:	b	0x102859f74
102859f60:	mov	x4, xzr
102859f64:	mov	x3, xzr
102859f68:	b	0x102859f74
102859f6c:	mov	x4, xzr
102859f70:	mov	x3, xzr
102859f74:	str	x4, [sp, #0x30]
102859f78:	str	x3, [sp, #0x70]
102859f7c:	adrp	x7, 2767 ; 0x103328000
102859f80:	add	x7, x7, #0x82
102859f84:	mov	x8, #0x9
102859f88:	stp	x7, x8, [sp, #0xc8]
102859f8c:	adrp	x7, 2722 ; 0x1032fb000
102859f90:	add	x7, x7, #0x57
102859f94:	orr	x8, xzr, #0x7
102859f98:	stp	x7, x8, [sp, #0xd8]
102859f9c:	adrp	x7, 2674 ; 0x1032cb000
102859fa0:	add	x7, x7, #0x8a9
102859fa4:	orr	x8, xzr, #0x3
102859fa8:	stp	x7, x8, [sp, #0xe8]
102859fac:	adrp	x7, 2704 ; 0x1032e9000
102859fb0:	add	x7, x7, #0xe70
102859fb4:	orr	x8, xzr, #0x6
102859fb8:	stp	x7, x8, [sp, #0xf8]
102859fbc:	add	x7, sp, #0xc8
102859fc0:	nop
102859fc4:	mov	x1, xzr
102859fc8:	b	0x10285a708
102859fcc:	cbz	x0, 0x102859fec
102859fd0:	ldp	x3, x4, [x0, #0x10]
102859fd4:	cmp	x3, x5
102859fd8:	b.eq	0x102859fe0
102859fdc:	mov	x4, xzr
102859fe0:	b.ne	0x102859fec
102859fe4:	ldr	x3, [x4]
102859fe8:	b	0x102859ff0
102859fec:	mov	x3, xzr
102859ff0:	cbz	x3, 0x10285a008
102859ff4:	ldr	x3, [x3, #0x10]
102859ff8:	cbz	x3, 0x10285a008
102859ffc:	ldp	x0, x1, [x3]
10285a000:	ldr	x2, [x3, #0x10]
10285a004:	b	0x10285a014
10285a008:	mov	x2, xzr
10285a00c:	mov	x1, xzr
10285a010:	mov	x0, xzr
10285a014:	bl	0x10285ab60
10285a018:	str	x1, [sp, #0x38]
10285a01c:	str	x0, [sp, #0x78]
10285a020:	orr	x0, xzr, #0x8
10285a024:	adrp	x1, 24033 ; 0x10863b000
10285a028:	add	x1, x1, #0xd80
10285a02c:	orr	x2, xzr, #0x1
10285a030:	bl	0x100021ac0
10285a034:	str	x0, [sp, #0xc0]
10285a038:	adrp	x0, 26190 ; 0x108ea8000
10285a03c:	add	x0, x0, #0xff8
10285a040:	bl	0x100021410
10285a044:	ldr	x3, [sp, #0x38]
10285a048:	str	x3, [x0, #0x30]
10285a04c:	adrp	x27, 39512 ; 0x10c2b2000
10285a050:	ldr	w3, [x27, #0x360]
10285a054:	cbnz	w3, 0x10285a064
10285a058:	ldr	x1, [sp, #0xc0]
10285a05c:	ldr	x3, [sp, #0x78]
10285a060:	b	0x10285a07c
10285a064:	ldr	x1, [sp, #0xc0]
10285a068:	ldr	x2, [x1]
10285a06c:	bl	0x100091df0
10285a070:	ldr	x3, [sp, #0x78]
10285a074:	stp	x3, x0, [x25]
10285a078:	str	x2, [x25, #0x10]
10285a07c:	str	x3, [x0, #0x28]
10285a080:	str	x0, [x1]
10285a084:	adrp	x0, 26095 ; 0x108e49000
10285a088:	add	x0, x0, #0xf60
10285a08c:	bl	0x100021410
10285a090:	mov	x1, #0xf
10285a094:	movk	x1, #0x3, lsl #32
10285a098:	str	x1, [x0, #0x8]
10285a09c:	adrp	x1, 26333 ; 0x108f37000
10285a0a0:	add	x1, x1, #0xe48
10285a0a4:	str	x1, [x0, #0x58]
10285a0a8:	adrp	x27, 39512 ; 0x10c2b2000
10285a0ac:	ldr	w1, [x27, #0x360]
10285a0b0:	cbnz	w1, 0x10285a0bc
10285a0b4:	ldr	x1, [sp, #0xc0]
10285a0b8:	b	0x10285a0c8
10285a0bc:	bl	0x100091dd0
10285a0c0:	ldr	x1, [sp, #0xc0]
10285a0c4:	str	x1, [x25]
10285a0c8:	str	x1, [x0, #0x60]
10285a0cc:	ldp	x29, x30, [sp, #-0x8]
10285a0d0:	add	sp, sp, #0x120
10285a0d4:	ret
10285a0d8:	cbz	x0, 0x10285a0f8
10285a0dc:	ldp	x3, x4, [x0, #0x10]
10285a0e0:	cmp	x3, x5
10285a0e4:	b.eq	0x10285a0ec
10285a0e8:	mov	x4, xzr
10285a0ec:	b.ne	0x10285a0f8
10285a0f0:	ldr	x3, [x4]
10285a0f4:	b	0x10285a0fc
10285a0f8:	mov	x3, xzr
10285a0fc:	cbz	x3, 0x10285a114
10285a100:	ldr	x3, [x3, #0x10]
10285a104:	cbz	x3, 0x10285a114
10285a108:	ldp	x0, x1, [x3]
10285a10c:	ldr	x2, [x3, #0x10]
10285a110:	b	0x10285a120
10285a114:	mov	x2, xzr
10285a118:	mov	x1, xzr
10285a11c:	mov	x0, xzr
10285a120:	bl	0x10285ab60
10285a124:	str	x1, [sp, #0x48]
10285a128:	str	x0, [sp, #0x88]
10285a12c:	orr	x0, xzr, #0x8
10285a130:	adrp	x1, 24033 ; 0x10863b000
10285a134:	add	x1, x1, #0xd80
10285a138:	orr	x2, xzr, #0x1
10285a13c:	bl	0x100021ac0
10285a140:	str	x0, [sp, #0xc0]
10285a144:	adrp	x0, 26190 ; 0x108ea8000
10285a148:	add	x0, x0, #0xff8
10285a14c:	bl	0x100021410
10285a150:	ldr	x3, [sp, #0x48]
10285a154:	str	x3, [x0, #0x10]
10285a158:	adrp	x27, 39512 ; 0x10c2b2000
10285a15c:	ldr	w3, [x27, #0x360]
10285a160:	cbnz	w3, 0x10285a170
10285a164:	ldr	x1, [sp, #0xc0]
10285a168:	ldr	x3, [sp, #0x88]
10285a16c:	b	0x10285a188
10285a170:	ldr	x1, [sp, #0xc0]
10285a174:	ldr	x2, [x1]
10285a178:	bl	0x100091df0
10285a17c:	ldr	x3, [sp, #0x88]
10285a180:	stp	x3, x0, [x25]
10285a184:	str	x2, [x25, #0x10]
10285a188:	str	x3, [x0, #0x8]
10285a18c:	stp	xzr, xzr, [x0, #0x28]
10285a190:	str	x0, [x1]
10285a194:	adrp	x0, 26095 ; 0x108e49000
10285a198:	add	x0, x0, #0xf60
10285a19c:	bl	0x100021410
10285a1a0:	mov	x1, #0xf
10285a1a4:	movk	x1, #0x3, lsl #32
10285a1a8:	str	x1, [x0, #0x8]
10285a1ac:	adrp	x1, 26333 ; 0x108f37000
10285a1b0:	add	x1, x1, #0xe48
10285a1b4:	str	x1, [x0, #0x58]
10285a1b8:	adrp	x27, 39512 ; 0x10c2b2000
10285a1bc:	ldr	w1, [x27, #0x360]
10285a1c0:	cbnz	w1, 0x10285a1cc
10285a1c4:	ldr	x1, [sp, #0xc0]
10285a1c8:	b	0x10285a1d8
10285a1cc:	bl	0x100091dd0
10285a1d0:	ldr	x1, [sp, #0xc0]
10285a1d4:	str	x1, [x25]
10285a1d8:	str	x1, [x0, #0x60]
10285a1dc:	ldp	x29, x30, [sp, #-0x8]
10285a1e0:	add	sp, sp, #0x120
10285a1e4:	ret
10285a1e8:	cbz	x0, 0x10285a208
10285a1ec:	ldp	x3, x4, [x0, #0x10]
10285a1f0:	cmp	x3, x5
10285a1f4:	b.eq	0x10285a1fc
10285a1f8:	mov	x4, xzr
10285a1fc:	b.ne	0x10285a208
10285a200:	ldr	x3, [x4]
10285a204:	b	0x10285a20c
10285a208:	mov	x3, xzr
10285a20c:	cbz	x3, 0x10285a234
10285a210:	ldp	x3, x4, [x3, #0x10]
10285a214:	adrp	x5, 26358 ; 0x108f50000
10285a218:	add	x5, x5, #0x448
10285a21c:	cmp	x3, x5
10285a220:	b.eq	0x10285a228
10285a224:	mov	x4, xzr
10285a228:	b.ne	0x10285a234
10285a22c:	ldr	x3, [x4]
10285a230:	b	0x10285a238
10285a234:	mov	x3, xzr
10285a238:	cbz	x3, 0x10285a250
10285a23c:	ldr	x3, [x3, #0x10]
10285a240:	cbz	x3, 0x10285a250
10285a244:	ldp	x0, x1, [x3]
10285a248:	ldr	x2, [x3, #0x10]
10285a24c:	b	0x10285a25c
10285a250:	mov	x2, xzr
10285a254:	mov	x1, xzr
10285a258:	mov	x0, xzr
10285a25c:	bl	0x10285ab60
10285a260:	str	x1, [sp, #0x50]
10285a264:	str	x0, [sp, #0x90]
10285a268:	orr	x0, xzr, #0x10
10285a26c:	adrp	x1, 24019 ; 0x10862d000
10285a270:	add	x1, x1, #0x938
10285a274:	orr	x2, xzr, #0x1
10285a278:	bl	0x100021d10
10285a27c:	ldr	x3, [sp, #0x50]
10285a280:	str	x3, [x0, #0x8]
10285a284:	adrp	x27, 39512 ; 0x10c2b2000
10285a288:	ldr	w4, [x27, #0x360]
10285a28c:	cbnz	w4, 0x10285a298
10285a290:	ldr	x4, [sp, #0x90]
10285a294:	b	0x10285a2a4
10285a298:	bl	0x100091dd0
10285a29c:	ldr	x4, [sp, #0x90]
10285a2a0:	str	x4, [x25]
10285a2a4:	str	x0, [sp, #0xb8]
10285a2a8:	str	x4, [x0]
10285a2ac:	orr	x0, xzr, #0x8
10285a2b0:	adrp	x1, 24034 ; 0x10863c000
10285a2b4:	add	x1, x1, #0xc08
10285a2b8:	orr	x2, xzr, #0x1
10285a2bc:	bl	0x100021ac0
10285a2c0:	str	x0, [sp, #0xb0]
10285a2c4:	adrp	x0, 26191 ; 0x108ea9000
10285a2c8:	add	x0, x0, #0x250
10285a2cc:	bl	0x100021410
10285a2d0:	ldr	x3, [sp, #0x50]
10285a2d4:	str	x3, [x0, #0x28]
10285a2d8:	adrp	x27, 39512 ; 0x10c2b2000
10285a2dc:	ldr	w3, [x27, #0x360]
10285a2e0:	cbnz	w3, 0x10285a2ec
10285a2e4:	ldr	x3, [sp, #0x90]
10285a2e8:	b	0x10285a2f8
10285a2ec:	bl	0x100091dd0
10285a2f0:	ldr	x3, [sp, #0x90]
10285a2f4:	str	x3, [x25]
10285a2f8:	str	x0, [sp, #0xa8]
10285a2fc:	str	x3, [x0, #0x20]
10285a300:	orr	x0, xzr, #0x8
10285a304:	adrp	x1, 23546 ; 0x108454000
10285a308:	add	x1, x1, #0x360
10285a30c:	orr	x2, xzr, #0x1
10285a310:	bl	0x100021ac0
10285a314:	str	x0, [sp, #0xa0]
10285a318:	mov	x0, #0x28
10285a31c:	adrp	x1, 25010 ; 0x108a0c000
10285a320:	add	x1, x1, #0xf18
10285a324:	orr	x2, xzr, #0x1
10285a328:	bl	0x100022750
10285a32c:	adrp	x3, 26333 ; 0x108f37000
10285a330:	add	x3, x3, #0x568
10285a334:	str	x3, [x0, #0x8]
10285a338:	adrp	x27, 39512 ; 0x10c2b2000
10285a33c:	ldr	w3, [x27, #0x360]
10285a340:	cbnz	w3, 0x10285a354
10285a344:	ldp	x3, x1, [sp, #0xa8]
10285a348:	ldr	x5, [sp, #0xa0]
10285a34c:	ldr	x7, [sp, #0xb8]
10285a350:	b	0x10285a384
10285a354:	ldr	x1, [sp, #0xb0]
10285a358:	ldr	x2, [x1]
10285a35c:	ldr	x3, [sp, #0xa8]
10285a360:	ldr	x4, [x3, #0x8]
10285a364:	ldr	x5, [sp, #0xa0]
10285a368:	ldr	x6, [x5]
10285a36c:	bl	0x100091e30
10285a370:	ldr	x7, [sp, #0xb8]
10285a374:	stp	x7, x0, [x25]
10285a378:	stp	x6, x5, [x25, #0x10]
10285a37c:	stp	x4, x3, [x25, #0x20]
10285a380:	str	x2, [x25, #0x30]
10285a384:	str	x7, [x0, #0x10]
10285a388:	str	x0, [x5]
10285a38c:	orr	x2, xzr, #0x1
10285a390:	str	x2, [x3, #0x18]
10285a394:	stp	x5, x2, [x3, #0x8]
10285a398:	str	x3, [x1]
10285a39c:	adrp	x0, 26095 ; 0x108e49000
10285a3a0:	add	x0, x0, #0xf60
10285a3a4:	bl	0x100021410
10285a3a8:	mov	x1, #0xe
10285a3ac:	movk	x1, #0x3, lsl #32
10285a3b0:	str	x1, [x0, #0x8]
10285a3b4:	adrp	x1, 26333 ; 0x108f37000
10285a3b8:	add	x1, x1, #0xe28
10285a3bc:	str	x1, [x0, #0x58]
10285a3c0:	adrp	x27, 39512 ; 0x10c2b2000
10285a3c4:	ldr	w1, [x27, #0x360]
10285a3c8:	cbnz	w1, 0x10285a3d4
10285a3cc:	ldr	x1, [sp, #0xb0]
10285a3d0:	b	0x10285a3e0
10285a3d4:	bl	0x100091dd0
10285a3d8:	ldr	x1, [sp, #0xb0]
10285a3dc:	str	x1, [x25]
10285a3e0:	str	x1, [x0, #0x60]
10285a3e4:	ldp	x29, x30, [sp, #-0x8]
10285a3e8:	add	sp, sp, #0x120
10285a3ec:	ret
10285a3f0:	cbz	x0, 0x10285a410
10285a3f4:	ldp	x3, x4, [x0, #0x10]
10285a3f8:	cmp	x3, x5
10285a3fc:	b.eq	0x10285a404
10285a400:	mov	x4, xzr
10285a404:	b.ne	0x10285a410
10285a408:	ldr	x3, [x4]
10285a40c:	b	0x10285a414
10285a410:	mov	x3, xzr
10285a414:	cbz	x3, 0x10285a42c
10285a418:	ldr	x3, [x3, #0x18]
10285a41c:	cbz	x3, 0x10285a42c
10285a420:	ldp	x4, x1, [x3]
10285a424:	ldr	x2, [x3, #0x10]
10285a428:	b	0x10285a438
10285a42c:	mov	x2, xzr
10285a430:	mov	x1, xzr
10285a434:	mov	x4, xzr
10285a438:	mov	x0, x4
10285a43c:	bl	0x10285ab60
10285a440:	ldr	x2, [sp, #0x128]
10285a444:	cbz	x2, 0x10285a46c
10285a448:	ldp	x3, x4, [x2, #0x10]
10285a44c:	adrp	x5, 26358 ; 0x108f50000
10285a450:	add	x5, x5, #0x3e8
10285a454:	cmp	x3, x5
10285a458:	b.eq	0x10285a460
10285a45c:	mov	x4, xzr
10285a460:	b.ne	0x10285a46c
10285a464:	ldr	x3, [x4]
10285a468:	b	0x10285a470
10285a46c:	mov	x3, xzr
10285a470:	cbz	x3, 0x10285a490
10285a474:	ldr	x3, [x3, #0x10]
10285a478:	cbz	x3, 0x10285a484
10285a47c:	ldp	x3, x4, [x3]
10285a480:	b	0x10285a498
10285a484:	mov	x4, xzr
10285a488:	mov	x3, xzr
10285a48c:	b	0x10285a498
10285a490:	mov	x4, xzr
10285a494:	mov	x3, xzr
10285a498:	str	x1, [sp, #0x58]
10285a49c:	str	x0, [sp, #0x98]
10285a4a0:	cmp	x4, #0x4
10285a4a4:	b.ne	0x10285a644
10285a4a8:	ldr	w3, [x3]
10285a4ac:	mov	x4, #0x7375
10285a4b0:	movk	x4, #0x7265, lsl #16
10285a4b4:	cmp	w3, w4
10285a4b8:	b.ne	0x10285a644
10285a4bc:	orr	x0, xzr, #0x10
10285a4c0:	adrp	x1, 24019 ; 0x10862d000
10285a4c4:	add	x1, x1, #0x938
10285a4c8:	orr	x2, xzr, #0x1
10285a4cc:	bl	0x100021d10
10285a4d0:	ldr	x3, [sp, #0x58]
10285a4d4:	str	x3, [x0, #0x8]
10285a4d8:	adrp	x27, 39512 ; 0x10c2b2000
10285a4dc:	ldr	w4, [x27, #0x360]
10285a4e0:	cbnz	w4, 0x10285a4ec
10285a4e4:	ldr	x4, [sp, #0x98]
10285a4e8:	b	0x10285a4f8
10285a4ec:	bl	0x100091dd0
10285a4f0:	ldr	x4, [sp, #0x98]
10285a4f4:	str	x4, [x25]
10285a4f8:	str	x0, [sp, #0xb8]
10285a4fc:	str	x4, [x0]
10285a500:	orr	x0, xzr, #0x8
10285a504:	adrp	x1, 24034 ; 0x10863c000
10285a508:	add	x1, x1, #0xc08
10285a50c:	orr	x2, xzr, #0x1
10285a510:	bl	0x100021ac0
10285a514:	str	x0, [sp, #0xb0]
10285a518:	adrp	x0, 26191 ; 0x108ea9000
10285a51c:	add	x0, x0, #0x250
10285a520:	bl	0x100021410
10285a524:	ldr	x3, [sp, #0x58]
10285a528:	str	x3, [x0, #0x28]
10285a52c:	adrp	x27, 39512 ; 0x10c2b2000
10285a530:	ldr	w3, [x27, #0x360]
10285a534:	cbnz	w3, 0x10285a540
10285a538:	ldr	x3, [sp, #0x98]
10285a53c:	b	0x10285a54c
10285a540:	bl	0x100091dd0
10285a544:	ldr	x3, [sp, #0x98]
10285a548:	str	x3, [x25]
10285a54c:	str	x0, [sp, #0xa8]
10285a550:	str	x3, [x0, #0x20]
10285a554:	orr	x0, xzr, #0x8
10285a558:	adrp	x1, 23546 ; 0x108454000
10285a55c:	add	x1, x1, #0x360
10285a560:	orr	x2, xzr, #0x1
10285a564:	bl	0x100021ac0
10285a568:	str	x0, [sp, #0xa0]
10285a56c:	mov	x0, #0x28
10285a570:	adrp	x1, 25010 ; 0x108a0c000
10285a574:	add	x1, x1, #0xf18
10285a578:	orr	x2, xzr, #0x1
10285a57c:	bl	0x100022750
10285a580:	adrp	x3, 26333 ; 0x108f37000
10285a584:	add	x3, x3, #0x568
10285a588:	str	x3, [x0, #0x8]
10285a58c:	adrp	x27, 39512 ; 0x10c2b2000
10285a590:	ldr	w3, [x27, #0x360]
10285a594:	cbnz	w3, 0x10285a5a8
10285a598:	ldp	x3, x1, [sp, #0xa8]
10285a59c:	ldr	x5, [sp, #0xa0]
10285a5a0:	ldr	x7, [sp, #0xb8]
10285a5a4:	b	0x10285a5d8
10285a5a8:	ldr	x1, [sp, #0xb0]
10285a5ac:	ldr	x2, [x1]
10285a5b0:	ldr	x3, [sp, #0xa8]
10285a5b4:	ldr	x4, [x3, #0x8]
10285a5b8:	ldr	x5, [sp, #0xa0]
10285a5bc:	ldr	x6, [x5]
10285a5c0:	bl	0x100091e30
10285a5c4:	ldr	x7, [sp, #0xb8]
10285a5c8:	stp	x7, x0, [x25]
10285a5cc:	stp	x6, x5, [x25, #0x10]
10285a5d0:	stp	x4, x3, [x25, #0x20]
10285a5d4:	str	x2, [x25, #0x30]
10285a5d8:	str	x7, [x0, #0x10]
10285a5dc:	str	x0, [x5]
10285a5e0:	orr	x2, xzr, #0x1
10285a5e4:	str	x2, [x3, #0x18]
10285a5e8:	stp	x5, x2, [x3, #0x8]
10285a5ec:	str	x3, [x1]
10285a5f0:	adrp	x0, 26095 ; 0x108e49000
10285a5f4:	add	x0, x0, #0xf60
10285a5f8:	bl	0x100021410
10285a5fc:	mov	x1, #0xe
10285a600:	movk	x1, #0x3, lsl #32
10285a604:	str	x1, [x0, #0x8]
10285a608:	adrp	x1, 26333 ; 0x108f37000
10285a60c:	add	x1, x1, #0xe28
10285a610:	str	x1, [x0, #0x58]
10285a614:	adrp	x27, 39512 ; 0x10c2b2000
10285a618:	ldr	w1, [x27, #0x360]
10285a61c:	cbnz	w1, 0x10285a628
10285a620:	ldr	x1, [sp, #0xb0]
10285a624:	b	0x10285a634
10285a628:	bl	0x100091dd0
10285a62c:	ldr	x1, [sp, #0xb0]
10285a630:	str	x1, [x25]
10285a634:	str	x1, [x0, #0x60]
10285a638:	ldp	x29, x30, [sp, #-0x8]
10285a63c:	add	sp, sp, #0x120
10285a640:	ret
10285a644:	orr	x0, xzr, #0x8
10285a648:	adrp	x1, 24033 ; 0x10863b000
10285a64c:	add	x1, x1, #0xd80
10285a650:	orr	x2, xzr, #0x1
10285a654:	bl	0x100021ac0
10285a658:	str	x0, [sp, #0xc0]
10285a65c:	adrp	x0, 26190 ; 0x108ea8000
10285a660:	add	x0, x0, #0xff8
10285a664:	bl	0x100021410
10285a668:	ldr	x3, [sp, #0x58]
10285a66c:	str	x3, [x0, #0x10]
10285a670:	adrp	x27, 39512 ; 0x10c2b2000
10285a674:	ldr	w3, [x27, #0x360]
10285a678:	cbnz	w3, 0x10285a688
10285a67c:	ldr	x1, [sp, #0xc0]
10285a680:	ldr	x3, [sp, #0x98]
10285a684:	b	0x10285a6a0
10285a688:	ldr	x1, [sp, #0xc0]
10285a68c:	ldr	x2, [x1]
10285a690:	bl	0x100091df0
10285a694:	ldr	x3, [sp, #0x98]
10285a698:	stp	x3, x0, [x25]
10285a69c:	str	x2, [x25, #0x10]
10285a6a0:	str	x3, [x0, #0x8]
10285a6a4:	stp	xzr, xzr, [x0, #0x28]
10285a6a8:	str	x0, [x1]
10285a6ac:	adrp	x0, 26095 ; 0x108e49000
10285a6b0:	add	x0, x0, #0xf60
10285a6b4:	bl	0x100021410
10285a6b8:	mov	x1, #0xf
10285a6bc:	movk	x1, #0x3, lsl #32
10285a6c0:	str	x1, [x0, #0x8]
10285a6c4:	adrp	x1, 26333 ; 0x108f37000
10285a6c8:	add	x1, x1, #0xe48
10285a6cc:	str	x1, [x0, #0x58]
10285a6d0:	adrp	x27, 39512 ; 0x10c2b2000
10285a6d4:	ldr	w1, [x27, #0x360]
10285a6d8:	cbnz	w1, 0x10285a6e4
10285a6dc:	ldr	x1, [sp, #0xc0]
10285a6e0:	b	0x10285a6f0
10285a6e4:	bl	0x100091dd0
10285a6e8:	ldr	x1, [sp, #0xc0]
10285a6ec:	str	x1, [x25]
10285a6f0:	str	x1, [x0, #0x60]
10285a6f4:	ldp	x29, x30, [sp, #-0x8]
10285a6f8:	add	sp, sp, #0x120
10285a6fc:	ret
10285a700:	add	x7, x8, #0x10
10285a704:	add	x1, x1, #0x1
10285a708:	cmp	x1, #0x4
10285a70c:	b.ge	0x10285a768
10285a710:	mov	x8, x7
10285a714:	ldp	x7, x2, [x7]
10285a718:	cmp	x4, x2
10285a71c:	b.lt	0x10285a700
10285a720:	stp	x8, x1, [sp, #0x60]
10285a724:	mov	x0, x3
10285a728:	mov	x1, x7
10285a72c:	bl	0x10000c320
10285a730:	tbnz	w0, #0x0, 0x10285a758
10285a734:	ldr	x0, [sp, #0x128]
10285a738:	ldp	x1, x3, [sp, #0x68]
10285a73c:	ldr	x4, [sp, #0x30]
10285a740:	adrp	x5, 26358 ; 0x108f50000
10285a744:	add	x5, x5, #0x4a8
10285a748:	adrp	x6, 26358 ; 0x108f50000
10285a74c:	add	x6, x6, #0x4c8
10285a750:	ldr	x8, [sp, #0x60]
10285a754:	b	0x10285a700
10285a758:	mov	x0, xzr
10285a75c:	ldp	x29, x30, [sp, #-0x8]
10285a760:	add	sp, sp, #0x120
10285a764:	ret
10285a768:	cbz	x0, 0x10285a788
10285a76c:	ldp	x2, x3, [x0, #0x10]
10285a770:	cmp	x2, x5
10285a774:	b.eq	0x10285a77c
10285a778:	mov	x3, xzr
10285a77c:	b.ne	0x10285a788
10285a780:	ldr	x2, [x3]
10285a784:	b	0x10285a78c
10285a788:	mov	x2, xzr
10285a78c:	cbz	x2, 0x10285a8f4
10285a790:	cbz	x0, 0x10285a7b0
10285a794:	ldp	x2, x3, [x0, #0x10]
10285a798:	cmp	x2, x5
10285a79c:	b.eq	0x10285a7a4
10285a7a0:	mov	x3, xzr
10285a7a4:	b.ne	0x10285a7b0
10285a7a8:	ldr	x2, [x3]
10285a7ac:	b	0x10285a7b4
10285a7b0:	mov	x2, xzr
10285a7b4:	cbz	x2, 0x10285a7d4
10285a7b8:	ldp	x2, x3, [x2, #0x10]
10285a7bc:	cmp	x2, x6
10285a7c0:	b.eq	0x10285a7c8
10285a7c4:	mov	x3, xzr
10285a7c8:	b.ne	0x10285a7d4
10285a7cc:	ldr	x2, [x3]
10285a7d0:	b	0x10285a7d8
10285a7d4:	mov	x2, xzr
10285a7d8:	cbz	x2, 0x10285a7f8
10285a7dc:	ldr	x2, [x2, #0x10]
10285a7e0:	cbz	x2, 0x10285a7ec
10285a7e4:	ldp	x0, x1, [x2]
10285a7e8:	b	0x10285a800
10285a7ec:	mov	x1, xzr
10285a7f0:	mov	x0, xzr
10285a7f4:	b	0x10285a800
10285a7f8:	mov	x1, xzr
10285a7fc:	mov	x0, xzr
10285a800:	stp	xzr, xzr, [sp, #0x108]
10285a804:	bl	0x100086fc0
10285a808:	adrp	x2, 23458 ; 0x1083fc000
10285a80c:	add	x2, x2, #0xdc8
10285a810:	stp	x2, x0, [sp, #0x108]
10285a814:	adrp	x0, 2864 ; 0x10338a000
10285a818:	add	x0, x0, #0x497
10285a81c:	mov	x1, #0xd
10285a820:	add	x2, sp, #0x108
10285a824:	orr	x3, xzr, #0x1
10285a828:	mov	x4, x3
10285a82c:	bl	0x100112000
10285a830:	str	x1, [sp, #0x40]
10285a834:	str	x0, [sp, #0x80]
10285a838:	orr	x0, xzr, #0x8
10285a83c:	adrp	x1, 24033 ; 0x10863b000
10285a840:	add	x1, x1, #0xd80
10285a844:	orr	x2, xzr, #0x1
10285a848:	bl	0x100021ac0
10285a84c:	str	x0, [sp, #0xc0]
10285a850:	adrp	x0, 26190 ; 0x108ea8000
10285a854:	add	x0, x0, #0xff8
10285a858:	bl	0x100021410
10285a85c:	ldr	x2, [sp, #0x40]
10285a860:	str	x2, [x0, #0x10]
10285a864:	adrp	x27, 39512 ; 0x10c2b2000
10285a868:	ldr	w2, [x27, #0x360]
10285a86c:	cbnz	w2, 0x10285a87c
10285a870:	ldr	x1, [sp, #0xc0]
10285a874:	ldr	x3, [sp, #0x80]
10285a878:	b	0x10285a894
10285a87c:	ldr	x1, [sp, #0xc0]
10285a880:	ldr	x2, [x1]
10285a884:	bl	0x100091df0
10285a888:	ldr	x3, [sp, #0x80]
10285a88c:	stp	x3, x0, [x25]
10285a890:	str	x2, [x25, #0x10]
10285a894:	str	x3, [x0, #0x8]
10285a898:	stp	xzr, xzr, [x0, #0x28]
10285a89c:	str	x0, [x1]
10285a8a0:	adrp	x0, 26095 ; 0x108e49000
10285a8a4:	add	x0, x0, #0xf60
10285a8a8:	bl	0x100021410
10285a8ac:	mov	x1, #0xf
10285a8b0:	movk	x1, #0x3, lsl #32
10285a8b4:	str	x1, [x0, #0x8]
10285a8b8:	adrp	x1, 26333 ; 0x108f37000
10285a8bc:	add	x1, x1, #0xe48
10285a8c0:	str	x1, [x0, #0x58]
10285a8c4:	adrp	x27, 39512 ; 0x10c2b2000
10285a8c8:	ldr	w1, [x27, #0x360]
10285a8cc:	cbnz	w1, 0x10285a8d8
10285a8d0:	ldr	x1, [sp, #0xc0]
10285a8d4:	b	0x10285a8e4
10285a8d8:	bl	0x100091dd0
10285a8dc:	ldr	x1, [sp, #0xc0]
10285a8e0:	str	x1, [x25]
10285a8e4:	str	x1, [x0, #0x60]
10285a8e8:	ldp	x29, x30, [sp, #-0x8]
10285a8ec:	add	sp, sp, #0x120
10285a8f0:	ret
10285a8f4:	mov	x0, xzr
10285a8f8:	ldp	x29, x30, [sp, #-0x8]
10285a8fc:	add	sp, sp, #0x120
10285a900:	ret
10285a904:	str	x0, [sp, #0x8]
10285a908:	mov	x3, x30
10285a90c:	bl	0x10008fe50
10285a910:	ldr	x0, [sp, #0x8]
10285a914:	b	0x102859de0
10285a918:	udf	#0x0
10285a91c:	udf	#0x0

# ====== 0x10285a920  google3/third_party/jetski/enterprise/enterprise.appendDelta ======
10285a920:	ldr	x16, [x28, #0x10]
10285a924:	cmp	sp, x16
10285a928:	b.ls	0x10285ab44
10285a92c:	str	x30, [sp, #-0x40]!
10285a930:	stur	x29, [sp, #-0x8]
10285a934:	sub	x29, sp, #0x8
10285a938:	cbz	x0, 0x10285a960
10285a93c:	ldp	x5, x6, [x0, #0x58]
10285a940:	adrp	x7, 26333 ; 0x108f37000
10285a944:	add	x7, x7, #0xe48
10285a948:	cmp	x5, x7
10285a94c:	b.eq	0x10285a954
10285a950:	mov	x6, xzr
10285a954:	b.ne	0x10285a960
10285a958:	ldr	x5, [x6]
10285a95c:	b	0x10285a964
10285a960:	mov	x5, xzr
10285a964:	cbz	x5, 0x10285ab34
10285a968:	cbz	x1, 0x10285a990
10285a96c:	ldp	x6, x7, [x1, #0x10]
10285a970:	adrp	x8, 26358 ; 0x108f50000
10285a974:	add	x8, x8, #0x4e8
10285a978:	cmp	x6, x8
10285a97c:	b.eq	0x10285a984
10285a980:	mov	x7, xzr
10285a984:	b.ne	0x10285a998
10285a988:	ldr	x6, [x7]
10285a98c:	b	0x10285a99c
10285a990:	adrp	x8, 26358 ; 0x108f50000
10285a994:	add	x8, x8, #0x4e8
10285a998:	mov	x6, xzr
10285a99c:	str	x5, [sp, #0x30]
10285a9a0:	cbz	x6, 0x10285aa24
10285a9a4:	cbz	x1, 0x10285a9c4
10285a9a8:	ldp	x6, x7, [x1, #0x10]
10285a9ac:	cmp	x6, x8
10285a9b0:	b.eq	0x10285a9b8
10285a9b4:	mov	x7, xzr
10285a9b8:	b.ne	0x10285a9c4
10285a9bc:	ldr	x6, [x7]
10285a9c0:	b	0x10285a9c8
10285a9c4:	mov	x6, xzr
10285a9c8:	cbz	x6, 0x10285a9e8
10285a9cc:	ldr	x6, [x6, #0x10]
10285a9d0:	cbz	x6, 0x10285a9dc
10285a9d4:	ldp	x3, x4, [x6]
10285a9d8:	b	0x10285a9f0
10285a9dc:	mov	x4, xzr
10285a9e0:	mov	x3, xzr
10285a9e4:	b	0x10285a9f0
10285a9e8:	mov	x4, xzr
10285a9ec:	mov	x3, xzr
10285a9f0:	ldp	x1, x2, [x5, #0x8]
10285a9f4:	mov	x0, xzr
10285a9f8:	bl	0x10006bdb0
10285a9fc:	ldr	x5, [sp, #0x30]
10285aa00:	str	x1, [x5, #0x10]
10285aa04:	adrp	x27, 39512 ; 0x10c2b2000
10285aa08:	ldr	w6, [x27, #0x360]
10285aa0c:	cbz	w6, 0x10285aa1c
10285aa10:	ldr	x1, [x5, #0x8]
10285aa14:	bl	0x100091de0
10285aa18:	stp	x0, x1, [x25]
10285aa1c:	str	x0, [x5, #0x8]
10285aa20:	b	0x10285ab14
10285aa24:	cbz	x1, 0x10285aa4c
10285aa28:	ldp	x6, x7, [x1, #0x10]
10285aa2c:	adrp	x8, 26358 ; 0x108f50000
10285aa30:	add	x8, x8, #0x508
10285aa34:	cmp	x6, x8
10285aa38:	b.eq	0x10285aa40
10285aa3c:	mov	x7, xzr
10285aa40:	b.ne	0x10285aa54
10285aa44:	ldr	x6, [x7]
10285aa48:	b	0x10285aa58
10285aa4c:	adrp	x8, 26358 ; 0x108f50000
10285aa50:	add	x8, x8, #0x508
10285aa54:	mov	x6, xzr
10285aa58:	cbz	x6, 0x10285ab24
10285aa5c:	cbz	x1, 0x10285aa7c
10285aa60:	ldp	x6, x7, [x1, #0x10]
10285aa64:	cmp	x6, x8
10285aa68:	b.eq	0x10285aa70
10285aa6c:	mov	x7, xzr
10285aa70:	b.ne	0x10285aa7c
10285aa74:	ldr	x6, [x7]
10285aa78:	b	0x10285aa80
10285aa7c:	mov	x6, xzr
10285aa80:	cbz	x6, 0x10285aa8c
10285aa84:	ldr	x6, [x6, #0x10]
10285aa88:	b	0x10285aa90
10285aa8c:	mov	x6, xzr
10285aa90:	cbz	x6, 0x10285aab8
10285aa94:	ldp	x6, x7, [x6, #0x10]
10285aa98:	adrp	x8, 26358 ; 0x108f50000
10285aa9c:	add	x8, x8, #0x408
10285aaa0:	cmp	x6, x8
10285aaa4:	b.eq	0x10285aaac
10285aaa8:	mov	x7, xzr
10285aaac:	b.ne	0x10285aab8
10285aab0:	ldr	x6, [x7]
10285aab4:	b	0x10285aabc
10285aab8:	mov	x6, xzr
10285aabc:	cbz	x6, 0x10285aadc
10285aac0:	ldr	x6, [x6, #0x10]
10285aac4:	cbz	x6, 0x10285aad0
10285aac8:	ldp	x3, x4, [x6]
10285aacc:	b	0x10285aae4
10285aad0:	mov	x4, xzr
10285aad4:	mov	x3, xzr
10285aad8:	b	0x10285aae4
10285aadc:	mov	x4, xzr
10285aae0:	mov	x3, xzr
10285aae4:	ldp	x1, x2, [x5, #0x28]
10285aae8:	mov	x0, xzr
10285aaec:	bl	0x10006bdb0
10285aaf0:	ldr	x5, [sp, #0x30]
10285aaf4:	str	x1, [x5, #0x30]
10285aaf8:	adrp	x27, 39512 ; 0x10c2b2000
10285aafc:	ldr	w6, [x27, #0x360]
10285ab00:	cbz	w6, 0x10285ab10
10285ab04:	ldr	x1, [x5, #0x28]
10285ab08:	bl	0x100091de0
10285ab0c:	stp	x0, x1, [x25]
10285ab10:	str	x0, [x5, #0x28]
10285ab14:	orr	x0, xzr, #0x1
10285ab18:	ldur	x29, [sp, #-0x8]
10285ab1c:	ldr	x30, [sp], #0x40
10285ab20:	ret
10285ab24:	mov	x0, xzr
10285ab28:	ldur	x29, [sp, #-0x8]
10285ab2c:	ldr	x30, [sp], #0x40
10285ab30:	ret
10285ab34:	mov	x0, xzr
10285ab38:	ldur	x29, [sp, #-0x8]
10285ab3c:	ldr	x30, [sp], #0x40
10285ab40:	ret
10285ab44:	stp	x0, x1, [sp, #0x8]
10285ab48:	mov	x3, x30
10285ab4c:	bl	0x10008fe50
10285ab50:	ldp	x0, x1, [sp, #0x8]
10285ab54:	b	0x10285a920
10285ab58:	udf	#0x0
10285ab5c:	udf	#0x0

# ====== 0x10285ab60  google3/third_party/jetski/enterprise/enterprise.contentText ======
10285ab60:	ldr	x16, [x28, #0x10]
10285ab64:	sub	x17, sp, #0x10
10285ab68:	cmp	x17, x16
10285ab6c:	b.ls	0x10285acf4
10285ab70:	str	x30, [sp, #-0x90]!
10285ab74:	stur	x29, [sp, #-0x8]
10285ab78:	sub	x29, sp, #0x8
10285ab7c:	stp	x0, x1, [sp, #0x98]
10285ab80:	stp	xzr, xzr, [sp, #0x60]
10285ab84:	stp	xzr, xzr, [sp, #0x70]
10285ab88:	mov	x2, xzr
10285ab8c:	b	0x10285abc8
10285ab90:	stp	x11, x6, [sp, #0x40]
10285ab94:	str	x9, [sp, #0x80]
10285ab98:	add	x0, x9, x10
10285ab9c:	mov	x1, x5
10285aba0:	mov	x2, x3
10285aba4:	bl	0x1000922c0
10285aba8:	ldr	x3, [sp, #0x48]
10285abac:	str	x3, [sp, #0x78]
10285abb0:	ldr	x3, [sp, #0x80]
10285abb4:	ldr	x4, [sp, #0x40]
10285abb8:	stp	x3, x4, [sp, #0x68]
10285abbc:	ldr	x3, [sp, #0x50]
10285abc0:	add	x2, x3, #0x1
10285abc4:	ldp	x0, x1, [sp, #0x98]
10285abc8:	cmp	x1, x2
10285abcc:	b.le	0x10285acb0
10285abd0:	ldr	x5, [x0, x2, lsl #3]
10285abd4:	cbz	x5, 0x10285abfc
10285abd8:	ldp	x5, x6, [x5, #0x10]
10285abdc:	adrp	x7, 26358 ; 0x108f50000
10285abe0:	add	x7, x7, #0x408
10285abe4:	cmp	x5, x7
10285abe8:	b.eq	0x10285abf0
10285abec:	mov	x6, xzr
10285abf0:	b.ne	0x10285ac04
10285abf4:	ldr	x5, [x6]
10285abf8:	b	0x10285ac08
10285abfc:	adrp	x7, 26358 ; 0x108f50000
10285ac00:	add	x7, x7, #0x408
10285ac04:	mov	x5, xzr
10285ac08:	cbz	x5, 0x10285ac28
10285ac0c:	ldr	x5, [x5, #0x10]
10285ac10:	cbz	x5, 0x10285ac1c
10285ac14:	ldp	x5, x3, [x5]
10285ac18:	b	0x10285ac30
10285ac1c:	mov	x3, xzr
10285ac20:	mov	x5, xzr
10285ac24:	b	0x10285ac30
10285ac28:	mov	x3, xzr
10285ac2c:	mov	x5, xzr
10285ac30:	nop
10285ac34:	ldr	x6, [sp, #0x60]
10285ac38:	cbz	x6, 0x10285ac4c
10285ac3c:	add	x8, sp, #0x60
10285ac40:	cmp	x6, x8
10285ac44:	b.eq	0x10285ac58
10285ac48:	b	0x10285acdc
10285ac4c:	add	x6, sp, #0x60
10285ac50:	str	x6, [sp, #0x60]
10285ac54:	add	x8, sp, #0x60
10285ac58:	str	x2, [sp, #0x50]
10285ac5c:	ldr	x6, [sp, #0x78]
10285ac60:	ldp	x9, x10, [sp, #0x68]
10285ac64:	add	x11, x10, x3
10285ac68:	cmp	x6, x11
10285ac6c:	b.hs	0x10285ab90
10285ac70:	str	x10, [sp, #0x48]
10285ac74:	str	x3, [sp, #0x38]
10285ac78:	str	x5, [sp, #0x58]
10285ac7c:	mov	x0, x9
10285ac80:	mov	x1, x11
10285ac84:	mov	x2, x6
10285ac88:	adrp	x4, 23458 ; 0x1083fc000
10285ac8c:	add	x4, x4, #0xe48
10285ac90:	bl	0x10008c680
10285ac94:	ldr	x3, [sp, #0x38]
10285ac98:	ldr	x5, [sp, #0x58]
10285ac9c:	ldr	x10, [sp, #0x48]
10285aca0:	mov	x9, x0
10285aca4:	mov	x6, x2
10285aca8:	mov	x11, x1
10285acac:	b	0x10285ab90
10285acb0:	ldp	x0, x1, [sp, #0x68]
10285acb4:	mov	x2, x0
10285acb8:	neg	x2, x2
10285acbc:	cmp	x1, x2
10285acc0:	b.hi	0x10285acd0
10285acc4:	ldur	x29, [sp, #-0x8]
10285acc8:	ldr	x30, [sp], #0x90
10285accc:	ret
10285acd0:	cbz	x0, 0x10285acd8
10285acd4:	bl	0x10007d670
10285acd8:	bl	0x10007d6b0
10285acdc:	adrp	x0, 23458 ; 0x1083fc000
10285ace0:	add	x0, x0, #0xdc8
10285ace4:	adrp	x1, 20051 ; 0x1076ad000
10285ace8:	add	x1, x1, #0x710
10285acec:	bl	0x100089790
10285acf0:	nop
10285acf4:	stp	x0, x1, [sp, #0x8]
10285acf8:	str	x2, [sp, #0x18]
10285acfc:	mov	x3, x30
10285ad00:	bl	0x10008fe50
10285ad04:	ldp	x0, x1, [sp, #0x8]
10285ad08:	ldr	x2, [sp, #0x18]
10285ad0c:	b	0x10285ab60

# ====== 0x10285ad10  google3/third_party/jetski/enterprise/enterprise.textStep ======
10285ad10:	ldr	x16, [x28, #0x10]
10285ad14:	sub	x17, sp, #0xc0
10285ad18:	cmp	x17, x16
10285ad1c:	b.ls	0x10285aeb0
10285ad20:	sub	x20, sp, #0x140
10285ad24:	stp	x29, x30, [x20, #-0x8]
10285ad28:	mov	sp, x20
10285ad2c:	sub	x29, sp, #0x8
10285ad30:	stp	x2, x3, [sp, #0x158]
10285ad34:	stp	x0, x1, [sp, #0x148]
10285ad38:	orr	x0, xzr, #0x10
10285ad3c:	adrp	x1, 23458 ; 0x1083fc000
10285ad40:	add	x1, x1, #0xdc8
10285ad44:	orr	x2, xzr, #0x1
10285ad48:	bl	0x100021d10
10285ad4c:	ldr	x3, [sp, #0x150]
10285ad50:	str	x3, [x0, #0x8]
10285ad54:	adrp	x27, 39512 ; 0x10c2b2000
10285ad58:	ldr	w3, [x27, #0x360]
10285ad5c:	cbnz	w3, 0x10285ad68
10285ad60:	ldr	x3, [sp, #0x148]
10285ad64:	b	0x10285ad74
10285ad68:	bl	0x100091dd0
10285ad6c:	ldr	x3, [sp, #0x148]
10285ad70:	str	x3, [x25]
10285ad74:	str	x0, [sp, #0x130]
10285ad78:	str	x3, [x0]
10285ad7c:	orr	x0, xzr, #0x10
10285ad80:	adrp	x1, 23458 ; 0x1083fc000
10285ad84:	add	x1, x1, #0xdc8
10285ad88:	orr	x2, xzr, #0x1
10285ad8c:	bl	0x100021d10
10285ad90:	ldr	x3, [sp, #0x160]
10285ad94:	str	x3, [x0, #0x8]
10285ad98:	adrp	x27, 39512 ; 0x10c2b2000
10285ad9c:	ldr	w3, [x27, #0x360]
10285ada0:	cbnz	w3, 0x10285adac
10285ada4:	ldr	x7, [sp, #0x158]
10285ada8:	b	0x10285adb8
10285adac:	bl	0x100091dd0
10285adb0:	ldr	x7, [sp, #0x158]
10285adb4:	str	x7, [x25]
10285adb8:	str	x7, [x0]
10285adbc:	add	x7, sp, #0xd8
10285adc0:	stp	xzr, xzr, [x7]
10285adc4:	stp	xzr, xzr, [x7, #0x10]
10285adc8:	stp	xzr, xzr, [x7, #0x20]
10285adcc:	str	xzr, [x7, #0x30]
10285add0:	ldr	x1, [sp, #0xe0]
10285add4:	ldr	x4, [sp, #0xf8]
10285add8:	str	x0, [sp, #0xd8]
10285addc:	mov	x2, xzr
10285ade0:	mov	x3, xzr
10285ade4:	mov	x5, xzr
10285ade8:	mov	x6, xzr
10285adec:	bl	0x1005e17f0
10285adf0:	add	x7, sp, #0xd8
10285adf4:	stp	xzr, xzr, [x7]
10285adf8:	stp	xzr, xzr, [x7, #0x10]
10285adfc:	stp	xzr, xzr, [x7, #0x20]
10285ae00:	stp	xzr, xzr, [x7, #0x30]
10285ae04:	stp	xzr, xzr, [x7, #0x40]
10285ae08:	str	xzr, [x7, #0x50]
10285ae0c:	ldp	x1, x2, [sp, #0xe0]
10285ae10:	ldp	x3, x4, [sp, #0xf0]
10285ae14:	ldp	x5, x6, [sp, #0x100]
10285ae18:	ldp	x7, x8, [sp, #0x110]
10285ae1c:	ldp	x9, x10, [sp, #0x120]
10285ae20:	str	x0, [sp, #0xd8]
10285ae24:	bl	0x1005e0ae0
10285ae28:	str	x0, [sp, #0xd0]
10285ae2c:	orr	x0, xzr, #0x8
10285ae30:	adrp	x1, 23546 ; 0x108454000
10285ae34:	add	x1, x1, #0x2d0
10285ae38:	orr	x2, xzr, #0x1
10285ae3c:	bl	0x100021ac0
10285ae40:	adrp	x27, 39512 ; 0x10c2b2000
10285ae44:	ldr	w7, [x27, #0x360]
10285ae48:	cbnz	w7, 0x10285ae54
10285ae4c:	ldr	x4, [sp, #0xd0]
10285ae50:	b	0x10285ae60
10285ae54:	bl	0x100091dd0
10285ae58:	ldr	x4, [sp, #0xd0]
10285ae5c:	str	x4, [x25]
10285ae60:	str	x4, [x0]
10285ae64:	mov	x1, x0
10285ae68:	orr	x2, xzr, #0x1
10285ae6c:	mov	x3, x2
10285ae70:	ldr	x0, [sp, #0x130]
10285ae74:	bl	0x100600270
10285ae78:	add	x4, sp, #0x8
10285ae7c:	orr	x5, xzr, #0x3
10285ae80:	stp	xzr, xzr, [x4], #0x10
10285ae84:	stp	xzr, xzr, [x4], #0x10
10285ae88:	stp	xzr, xzr, [x4], #0x10
10285ae8c:	stp	xzr, xzr, [x4], #0x10
10285ae90:	sub	x5, x5, #0x1
10285ae94:	cbnz	x5, 0x10285ae80
10285ae98:	str	xzr, [x4]
10285ae9c:	str	x0, [sp, #0x10]
10285aea0:	bl	0x1005ff810
10285aea4:	ldp	x29, x30, [sp, #-0x8]
10285aea8:	add	sp, sp, #0x140
10285aeac:	ret
10285aeb0:	stp	x0, x1, [sp, #0x8]
10285aeb4:	stp	x2, x3, [sp, #0x18]
10285aeb8:	mov	x3, x30
10285aebc:	bl	0x10008fe50
10285aec0:	ldp	x0, x1, [sp, #0x8]
10285aec4:	ldp	x2, x3, [sp, #0x18]
10285aec8:	b	0x10285ad10
10285aecc:	udf	#0x0

# ====== 0x10285aed0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).findAgent.deferwrap1 ======
10285aed0:	ldr	x16, [x28, #0x10]
10285aed4:	cmp	sp, x16
10285aed8:	b.ls	0x10285aefc
10285aedc:	str	x30, [sp, #-0x20]!
10285aee0:	stur	x29, [sp, #-0x8]
10285aee4:	sub	x29, sp, #0x8
10285aee8:	ldr	x0, [x26, #0x8]
10285aeec:	bl	0x10009c510
10285aef0:	ldur	x29, [sp, #-0x8]
10285aef4:	ldr	x30, [sp], #0x20
10285aef8:	ret
10285aefc:	mov	x3, x30
10285af00:	bl	0x10008fdd0
10285af04:	b	0x10285aed0
10285af08:	udf	#0x0
10285af0c:	udf	#0x0

# ====== 0x10285af10  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).agent.deferwrap1 ======
10285af10:	ldr	x16, [x28, #0x10]
10285af14:	cmp	sp, x16
10285af18:	b.ls	0x10285af78
10285af1c:	str	x30, [sp, #-0x20]!
10285af20:	stur	x29, [sp, #-0x8]
10285af24:	sub	x29, sp, #0x8
10285af28:	ldr	x0, [x26, #0x8]
10285af2c:	ldrsb	x27, [x0]
10285af30:	add	x2, x0, #0x10
10285af34:	adrp	x27, 39508 ; 0x10c2ae000
10285af38:	ldrb	w3, [x27, #0x78e]
10285af3c:	tbz	w3, #0x0, 0x10285af50
10285af40:	mov	x3, #-0x1
10285af48:	add	x1, x1, x3
10285af4c:	b	0x10285af64
10285af50:	mov	x3, #-0x1
10285af54:	ldaxr	w1, [x2]
10285af58:	add	x1, x1, x3
10285af5c:	stlxr	w27, w1, [x2]
10285af60:	cbnz	x27, 0x10285af54
10285af64:	tbz	w1, #0x1f, 0x10285af6c
10285af68:	bl	0x10009c200
10285af6c:	ldur	x29, [sp, #-0x8]
10285af70:	ldr	x30, [sp], #0x20
10285af74:	ret
10285af78:	mov	x3, x30
10285af7c:	bl	0x10008fdd0
10285af80:	b	0x10285af10
10285af84:	udf	#0x0
10285af88:	udf	#0x0
10285af8c:	udf	#0x0

# ====== 0x10285af90  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).waitForProjectChange.deferwrap1 ======
10285af90:	ldr	x16, [x28, #0x10]
10285af94:	cmp	sp, x16
10285af98:	b.ls	0x10285afc8
10285af9c:	str	x30, [sp, #-0x20]!
10285afa0:	stur	x29, [sp, #-0x8]
10285afa4:	sub	x29, sp, #0x8
10285afa8:	ldr	x0, [x26, #0x8]
10285afac:	ldr	x1, [x0, #0x8]
10285afb0:	cmp	x1, x0
10285afb4:	b.ne	0x10285afbc
10285afb8:	bl	0x10008e550
10285afbc:	ldur	x29, [sp, #-0x8]
10285afc0:	ldr	x30, [sp], #0x20
10285afc4:	ret
10285afc8:	mov	x3, x30
10285afcc:	bl	0x10008fdd0
10285afd0:	b	0x10285af90
10285afd4:	udf	#0x0
10285afd8:	udf	#0x0
10285afdc:	udf	#0x0

# ====== 0x10285afe0  google3/third_party/jetski/enterprise/enterprise.New.func2 ======
10285afe0:	ldr	x16, [x28, #0x10]
10285afe4:	cmp	sp, x16
10285afe8:	b.ls	0x10285b01c
10285afec:	str	x30, [sp, #-0x30]!
10285aff0:	stur	x29, [sp, #-0x8]
10285aff4:	sub	x29, sp, #0x8
10285aff8:	str	x0, [sp, #0x38]
10285affc:	ldp	x26, x3, [x26, #0x8]
10285b000:	ldr	x4, [x26]
10285b004:	adrp	x2, 26481 ; 0x108fcc000
10285b008:	add	x2, x2, #0xc58
10285b00c:	blr	x4
10285b010:	ldur	x29, [sp, #-0x8]
10285b014:	ldr	x30, [sp], #0x30
10285b018:	ret
10285b01c:	stp	x0, x1, [sp, #0x8]
10285b020:	mov	x3, x30
10285b024:	bl	0x10008fdd0
10285b028:	ldp	x0, x1, [sp, #0x8]
10285b02c:	b	0x10285afe0

# ====== 0x10285b030  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).SetSummariesStore.deferwrap1 ======
10285b030:	ldr	x16, [x28, #0x10]
10285b034:	cmp	sp, x16
10285b038:	b.ls	0x10285b05c
10285b03c:	str	x30, [sp, #-0x20]!
10285b040:	stur	x29, [sp, #-0x8]
10285b044:	sub	x29, sp, #0x8
10285b048:	ldr	x0, [x26, #0x8]
10285b04c:	bl	0x10009c510
10285b050:	ldur	x29, [sp, #-0x8]
10285b054:	ldr	x30, [sp], #0x20
10285b058:	ret
10285b05c:	mov	x3, x30
10285b060:	bl	0x10008fdd0
10285b064:	b	0x10285b030
10285b068:	udf	#0x0
10285b06c:	udf	#0x0

# ====== 0x10285b070  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).mapTasks.deferwrap1 ======
10285b070:	ldr	x16, [x28, #0x10]
10285b074:	cmp	sp, x16
10285b078:	b.ls	0x10285b09c
10285b07c:	str	x30, [sp, #-0x20]!
10285b080:	stur	x29, [sp, #-0x8]
10285b084:	sub	x29, sp, #0x8
10285b088:	ldr	x0, [x26, #0x8]
10285b08c:	bl	0x10009c510
10285b090:	ldur	x29, [sp, #-0x8]
10285b094:	ldr	x30, [sp], #0x20
10285b098:	ret
10285b09c:	mov	x3, x30
10285b0a0:	bl	0x10008fdd0
10285b0a4:	b	0x10285b070
10285b0a8:	udf	#0x0
10285b0ac:	udf	#0x0

# ====== 0x10285b0b0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).taskForConversation.deferwrap1 ======
10285b0b0:	ldr	x16, [x28, #0x10]
10285b0b4:	cmp	sp, x16
10285b0b8:	b.ls	0x10285b118
10285b0bc:	str	x30, [sp, #-0x20]!
10285b0c0:	stur	x29, [sp, #-0x8]
10285b0c4:	sub	x29, sp, #0x8
10285b0c8:	ldr	x0, [x26, #0x8]
10285b0cc:	ldrsb	x27, [x0]
10285b0d0:	add	x2, x0, #0x10
10285b0d4:	adrp	x27, 39507 ; 0x10c2ae000
10285b0d8:	ldrb	w3, [x27, #0x78e]
10285b0dc:	tbz	w3, #0x0, 0x10285b0f0
10285b0e0:	mov	x3, #-0x1
10285b0e8:	add	x1, x1, x3
10285b0ec:	b	0x10285b104
10285b0f0:	mov	x3, #-0x1
10285b0f4:	ldaxr	w1, [x2]
10285b0f8:	add	x1, x1, x3
10285b0fc:	stlxr	w27, w1, [x2]
10285b100:	cbnz	x27, 0x10285b0f4
10285b104:	tbz	w1, #0x1f, 0x10285b10c
10285b108:	bl	0x10009c200
10285b10c:	ldur	x29, [sp, #-0x8]
10285b110:	ldr	x30, [sp], #0x20
10285b114:	ret
10285b118:	mov	x3, x30
10285b11c:	bl	0x10008fdd0
10285b120:	b	0x10285b0b0
10285b124:	udf	#0x0
10285b128:	udf	#0x0
10285b12c:	udf	#0x0

# ====== 0x10285b130  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).updateSummaryTitle.deferwrap1 ======
10285b130:	ldr	x16, [x28, #0x10]
10285b134:	cmp	sp, x16
10285b138:	b.ls	0x10285b198
10285b13c:	str	x30, [sp, #-0x20]!
10285b140:	stur	x29, [sp, #-0x8]
10285b144:	sub	x29, sp, #0x8
10285b148:	ldr	x0, [x26, #0x8]
10285b14c:	ldrsb	x27, [x0]
10285b150:	add	x2, x0, #0x10
10285b154:	adrp	x27, 39507 ; 0x10c2ae000
10285b158:	ldrb	w3, [x27, #0x78e]
10285b15c:	tbz	w3, #0x0, 0x10285b170
10285b160:	mov	x3, #-0x1
10285b168:	add	x1, x1, x3
10285b16c:	b	0x10285b184
10285b170:	mov	x3, #-0x1
10285b174:	ldaxr	w1, [x2]
10285b178:	add	x1, x1, x3
10285b17c:	stlxr	w27, w1, [x2]
10285b180:	cbnz	x27, 0x10285b174
10285b184:	tbz	w1, #0x1f, 0x10285b18c
10285b188:	bl	0x10009c200
10285b18c:	ldur	x29, [sp, #-0x8]
10285b190:	ldr	x30, [sp], #0x20
10285b194:	ret
10285b198:	mov	x3, x30
10285b19c:	bl	0x10008fdd0
10285b1a0:	b	0x10285b130
10285b1a4:	udf	#0x0
10285b1a8:	udf	#0x0
10285b1ac:	udf	#0x0

# ====== 0x10285b1b0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).newSession.func1 ======
10285b1b0:	ldr	x16, [x28, #0x10]
10285b1b4:	cmp	sp, x16
10285b1b8:	b.ls	0x10285b1f4
10285b1bc:	str	x30, [sp, #-0x40]!
10285b1c0:	stur	x29, [sp, #-0x8]
10285b1c4:	sub	x29, sp, #0x8
10285b1c8:	str	x0, [sp, #0x48]
10285b1cc:	ldr	x2, [x26, #0x18]
10285b1d0:	ldp	x5, x6, [x26, #0x8]
10285b1d4:	mov	x3, x0
10285b1d8:	mov	x4, x1
10285b1dc:	mov	x0, x5
10285b1e0:	mov	x1, x6
10285b1e4:	bl	0x10284e880
10285b1e8:	ldur	x29, [sp, #-0x8]
10285b1ec:	ldr	x30, [sp], #0x40
10285b1f0:	ret
10285b1f4:	stp	x0, x1, [sp, #0x8]
10285b1f8:	mov	x3, x30
10285b1fc:	bl	0x10008fdd0
10285b200:	ldp	x0, x1, [sp, #0x8]
10285b204:	b	0x10285b1b0
10285b208:	udf	#0x0
10285b20c:	udf	#0x0

# ====== 0x10285b210  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).AttachTask.func1 ======
10285b210:	ldr	x16, [x28, #0x10]
10285b214:	cmp	sp, x16
10285b218:	b.ls	0x10285b2b0
10285b21c:	str	x30, [sp, #-0x60]!
10285b220:	stur	x29, [sp, #-0x8]
10285b224:	sub	x29, sp, #0x8
10285b228:	ldr	x1, [x26, #0x18]
10285b22c:	str	x1, [sp, #0x20]
10285b230:	ldp	x1, x2, [x26, #0x8]
10285b234:	stp	x1, x2, [sp, #0x30]
10285b238:	ldrsb	x27, [x1]
10285b23c:	add	x0, x1, #0xd8
10285b240:	bl	0x10009c510
10285b244:	ldr	x1, [sp, #0x38]
10285b248:	ldr	x2, [sp, #0x20]
10285b24c:	stp	x1, x2, [sp, #0x40]
10285b250:	ldr	x1, [sp, #0x30]
10285b254:	ldr	x2, [x1, #0xd0]
10285b258:	cbz	x2, 0x10285b268
10285b25c:	add	x2, sp, #0x40
10285b260:	mov	x0, xzr
10285b264:	b	0x10285b2a4
10285b268:	ldur	x29, [sp, #-0x8]
10285b26c:	ldr	x30, [sp], #0x60
10285b270:	ret
10285b274:	str	x0, [sp, #0x28]
10285b278:	str	x2, [sp, #0x50]
10285b27c:	ldp	x0, x2, [x2]
10285b280:	ldr	x26, [x1, #0xd0]
10285b284:	ldr	x3, [x26]
10285b288:	mov	x1, x2
10285b28c:	blr	x3
10285b290:	ldr	x2, [sp, #0x50]
10285b294:	add	x2, x2, #0x10
10285b298:	ldr	x3, [sp, #0x28]
10285b29c:	add	x0, x3, #0x1
10285b2a0:	ldr	x1, [sp, #0x30]
10285b2a4:	cmp	x0, #0x0
10285b2a8:	b.le	0x10285b274
10285b2ac:	b	0x10285b268
10285b2b0:	mov	x3, x30
10285b2b4:	bl	0x10008fdd0
10285b2b8:	b	0x10285b210
10285b2bc:	udf	#0x0

# ====== 0x10285b2c0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).lookup.deferwrap1 ======
10285b2c0:	ldr	x16, [x28, #0x10]
10285b2c4:	cmp	sp, x16
10285b2c8:	b.ls	0x10285b328
10285b2cc:	str	x30, [sp, #-0x20]!
10285b2d0:	stur	x29, [sp, #-0x8]
10285b2d4:	sub	x29, sp, #0x8
10285b2d8:	ldr	x0, [x26, #0x8]
10285b2dc:	ldrsb	x27, [x0]
10285b2e0:	add	x2, x0, #0x10
10285b2e4:	adrp	x27, 39507 ; 0x10c2ae000
10285b2e8:	ldrb	w3, [x27, #0x78e]
10285b2ec:	tbz	w3, #0x0, 0x10285b300
10285b2f0:	mov	x3, #-0x1
10285b2f8:	add	x1, x1, x3
10285b2fc:	b	0x10285b314
10285b300:	mov	x3, #-0x1
10285b304:	ldaxr	w1, [x2]
10285b308:	add	x1, x1, x3
10285b30c:	stlxr	w27, w1, [x2]
10285b310:	cbnz	x27, 0x10285b304
10285b314:	tbz	w1, #0x1f, 0x10285b31c
10285b318:	bl	0x10009c200
10285b31c:	ldur	x29, [sp, #-0x8]
10285b320:	ldr	x30, [sp], #0x20
10285b324:	ret
10285b328:	mov	x3, x30
10285b32c:	bl	0x10008fdd0
10285b330:	b	0x10285b2c0
10285b334:	udf	#0x0
10285b338:	udf	#0x0
10285b33c:	udf	#0x0

# ====== 0x10285b340  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).session.deferwrap1 ======
10285b340:	ldr	x16, [x28, #0x10]
10285b344:	cmp	sp, x16
10285b348:	b.ls	0x10285b36c
10285b34c:	str	x30, [sp, #-0x20]!
10285b350:	stur	x29, [sp, #-0x8]
10285b354:	sub	x29, sp, #0x8
10285b358:	ldr	x0, [x26, #0x8]
10285b35c:	bl	0x10009c510
10285b360:	ldur	x29, [sp, #-0x8]
10285b364:	ldr	x30, [sp], #0x20
10285b368:	ret
10285b36c:	mov	x3, x30
10285b370:	bl	0x10008fdd0
10285b374:	b	0x10285b340
10285b378:	udf	#0x0
10285b37c:	udf	#0x0

# ====== 0x10285b380  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).StartCascade.deferwrap1 ======
10285b380:	ldr	x16, [x28, #0x10]
10285b384:	cmp	sp, x16
10285b388:	b.ls	0x10285b3ac
10285b38c:	str	x30, [sp, #-0x20]!
10285b390:	stur	x29, [sp, #-0x8]
10285b394:	sub	x29, sp, #0x8
10285b398:	ldr	x0, [x26, #0x8]
10285b39c:	bl	0x10009c510
10285b3a0:	ldur	x29, [sp, #-0x8]
10285b3a4:	ldr	x30, [sp], #0x20
10285b3a8:	ret
10285b3ac:	mov	x3, x30
10285b3b0:	bl	0x10008fdd0
10285b3b4:	b	0x10285b380
10285b3b8:	udf	#0x0
10285b3bc:	udf	#0x0

# ====== 0x10285b3c0  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).DeleteCascadeTrajectory.deferwrap1 ======
10285b3c0:	ldr	x16, [x28, #0x10]
10285b3c4:	cmp	sp, x16
10285b3c8:	b.ls	0x10285b3ec
10285b3cc:	str	x30, [sp, #-0x20]!
10285b3d0:	stur	x29, [sp, #-0x8]
10285b3d4:	sub	x29, sp, #0x8
10285b3d8:	ldr	x0, [x26, #0x8]
10285b3dc:	bl	0x10009c510
10285b3e0:	ldur	x29, [sp, #-0x8]
10285b3e4:	ldr	x30, [sp], #0x20
10285b3e8:	ret
10285b3ec:	mov	x3, x30
10285b3f0:	bl	0x10008fdd0
10285b3f4:	b	0x10285b3c0
10285b3f8:	udf	#0x0
10285b3fc:	udf	#0x0

# ====== 0x10285b400  google3/third_party/jetski/enterprise/enterprise.(*opRouter).claim.deferwrap1 ======
10285b400:	ldr	x16, [x28, #0x10]
10285b404:	cmp	sp, x16
10285b408:	b.ls	0x10285b464
10285b40c:	str	x30, [sp, #-0x20]!
10285b410:	stur	x29, [sp, #-0x8]
10285b414:	sub	x29, sp, #0x8
10285b418:	ldr	x0, [x26, #0x8]
10285b41c:	ldrsb	x27, [x0]
10285b420:	adrp	x27, 39507 ; 0x10c2ae000
10285b424:	ldrb	w2, [x27, #0x78e]
10285b428:	tbz	w2, #0x0, 0x10285b43c
10285b42c:	mov	x2, #-0x1
10285b434:	add	x1, x1, x2
10285b438:	b	0x10285b450
10285b43c:	mov	x2, #-0x1
10285b440:	ldaxr	w1, [x0]
10285b444:	add	x1, x1, x2
10285b448:	stlxr	w27, w1, [x0]
10285b44c:	cbnz	x27, 0x10285b440
10285b450:	cbz	w1, 0x10285b458
10285b454:	bl	0x10009a8c0
10285b458:	ldur	x29, [sp, #-0x8]
10285b45c:	ldr	x30, [sp], #0x20
10285b460:	ret
10285b464:	mov	x3, x30
10285b468:	bl	0x10008fdd0
10285b46c:	b	0x10285b400

# ====== 0x10285b470  google3/third_party/jetski/enterprise/enterprise.(*opRouter).handle.func1 ======
10285b470:	ldr	x16, [x28, #0x10]
10285b474:	sub	x17, sp, #0x70
10285b478:	cmp	x17, x16
10285b47c:	b.ls	0x10285b82c
10285b480:	str	x30, [sp, #-0xf0]!
10285b484:	stur	x29, [sp, #-0x8]
10285b488:	sub	x29, sp, #0x8
10285b48c:	ldp	x2, x3, [x26, #0x18]
10285b490:	str	x3, [sp, #0x98]
10285b494:	str	x2, [sp, #0xb0]
10285b498:	ldp	x4, x5, [x26, #0x28]
10285b49c:	str	x4, [sp, #0x58]
10285b4a0:	ldp	x6, x7, [x26, #0x38]
10285b4a4:	str	x7, [sp, #0x60]
10285b4a8:	str	x6, [sp, #0xa0]
10285b4ac:	ldp	x0, x1, [x26, #0x8]
10285b4b0:	str	x1, [sp, #0x70]
10285b4b4:	ldr	x6, [x26, #0x48]
10285b4b8:	str	x6, [sp, #0x88]
10285b4bc:	bl	0x102852710
10285b4c0:	str	x0, [sp, #0x90]
10285b4c4:	str	x1, [sp, #0x50]
10285b4c8:	orr	x0, xzr, #0x30
10285b4cc:	adrp	x1, 23535 ; 0x10844a000
10285b4d0:	add	x1, x1, #0xb38
10285b4d4:	orr	x2, xzr, #0x1
10285b4d8:	bl	0x100022750
10285b4dc:	str	x0, [sp, #0xe0]
10285b4e0:	ldr	x0, [sp, #0xa0]
10285b4e4:	ldr	x1, [sp, #0x60]
10285b4e8:	bl	0x100086fc0
10285b4ec:	adrp	x6, 23457 ; 0x1083fc000
10285b4f0:	add	x6, x6, #0xdc8
10285b4f4:	ldr	x7, [sp, #0xe0]
10285b4f8:	str	x6, [x7]
10285b4fc:	adrp	x27, 39511 ; 0x10c2b2000
10285b500:	ldr	w6, [x27, #0x360]
10285b504:	cbz	w6, 0x10285b514
10285b508:	ldr	x2, [x7, #0x8]
10285b50c:	bl	0x100091de0
10285b510:	stp	x0, x2, [x25]
10285b514:	str	x0, [x7, #0x8]
10285b518:	ldr	x0, [sp, #0x98]
10285b51c:	ldr	x1, [sp, #0x58]
10285b520:	bl	0x100086fc0
10285b524:	adrp	x2, 23457 ; 0x1083fc000
10285b528:	add	x2, x2, #0xdc8
10285b52c:	ldr	x3, [sp, #0xe0]
10285b530:	str	x2, [x3, #0x10]
10285b534:	adrp	x27, 39511 ; 0x10c2b2000
10285b538:	ldr	w2, [x27, #0x360]
10285b53c:	cbz	w2, 0x10285b54c
10285b540:	ldr	x1, [x3, #0x18]
10285b544:	bl	0x100091de0
10285b548:	stp	x0, x1, [x25]
10285b54c:	str	x0, [x3, #0x18]
10285b550:	ldr	x0, [sp, #0x50]
10285b554:	bl	0x100086f50
10285b558:	adrp	x1, 23458 ; 0x1083fd000
10285b55c:	add	x1, x1, #0x8
10285b560:	ldr	x8, [sp, #0xe0]
10285b564:	str	x1, [x8, #0x20]
10285b568:	adrp	x27, 39511 ; 0x10c2b2000
10285b56c:	ldr	w1, [x27, #0x360]
10285b570:	cbz	w1, 0x10285b580
10285b574:	ldr	x11, [x8, #0x28]
10285b578:	bl	0x100091de0
10285b57c:	stp	x0, x11, [x25]
10285b580:	str	x0, [x8, #0x28]
10285b584:	ldr	x0, [sp, #0x70]
10285b588:	ldr	x1, [sp, #0xb0]
10285b58c:	orr	x2, xzr, #0x1
10285b590:	mov	x3, xzr
10285b594:	mov	x4, xzr
10285b598:	mov	x5, xzr
10285b59c:	adrp	x6, 3233 ; 0x1034fc000
10285b5a0:	add	x6, x6, #0xb11
10285b5a4:	mov	x7, #0x2d
10285b5a8:	orr	x9, xzr, #0x3
10285b5ac:	mov	x10, x9
10285b5b0:	bl	0x10025ade0
10285b5b4:	adrp	x0, 25872 ; 0x108d6b000
10285b5b8:	add	x0, x0, #0x5a0
10285b5bc:	bl	0x100021410
10285b5c0:	str	x0, [sp, #0xb8]
10285b5c4:	mov	x1, xzr
10285b5c8:	b	0x10285b5d8
10285b5cc:	str	x0, [x6, x7, lsl #3]
10285b5d0:	ldr	x6, [sp, #0x80]
10285b5d4:	add	x1, x6, #0x1
10285b5d8:	ldr	x5, [sp, #0x50]
10285b5dc:	cmp	x5, x1
10285b5e0:	b.le	0x10285b714
10285b5e4:	str	x1, [sp, #0x80]
10285b5e8:	ldr	x5, [sp, #0x90]
10285b5ec:	ldr	x4, [x5, x1, lsl #3]
10285b5f0:	ldr	x0, [sp, #0xa0]
10285b5f4:	ldr	x1, [sp, #0x60]
10285b5f8:	ldr	x2, [sp, #0x98]
10285b5fc:	ldr	x3, [sp, #0x58]
10285b600:	bl	0x102855900
10285b604:	str	x0, [sp, #0xd8]
10285b608:	orr	x0, xzr, #0x8
10285b60c:	adrp	x1, 24066 ; 0x10865d000
10285b610:	add	x1, x1, #0xf20
10285b614:	orr	x2, xzr, #0x1
10285b618:	bl	0x100021ac0
10285b61c:	adrp	x27, 39511 ; 0x10c2b2000
10285b620:	ldr	w5, [x27, #0x360]
10285b624:	cbnz	w5, 0x10285b630
10285b628:	ldr	x1, [sp, #0xd8]
10285b62c:	b	0x10285b63c
10285b630:	bl	0x100091dd0
10285b634:	ldr	x1, [sp, #0xd8]
10285b638:	str	x1, [x25]
10285b63c:	str	x0, [sp, #0xd0]
10285b640:	str	x1, [x0]
10285b644:	bl	0x10096bf60
10285b648:	str	x0, [sp, #0xc8]
10285b64c:	str	x1, [sp, #0x78]
10285b650:	adrp	x0, 25872 ; 0x108d6b000
10285b654:	add	x0, x0, #0x468
10285b658:	bl	0x100021410
10285b65c:	adrp	x1, 26357 ; 0x108f50000
10285b660:	add	x1, x1, #0x3c8
10285b664:	str	x1, [x0, #0x8]
10285b668:	adrp	x27, 39511 ; 0x10c2b2000
10285b66c:	ldr	w1, [x27, #0x360]
10285b670:	cbnz	w1, 0x10285b67c
10285b674:	ldp	x6, x5, [sp, #0xc8]
10285b678:	b	0x10285b688
10285b67c:	bl	0x100091de0
10285b680:	ldp	x6, x5, [sp, #0xc8]
10285b684:	stp	x5, x6, [x25]
10285b688:	stp	x5, x6, [x0, #0x10]
10285b68c:	ldr	x5, [sp, #0x78]
10285b690:	str	x5, [x0, #0x20]
10285b694:	ldr	x5, [sp, #0xb8]
10285b698:	ldp	x6, x7, [x5, #0x48]
10285b69c:	ldr	x2, [x5, #0x58]
10285b6a0:	add	x1, x7, #0x1
10285b6a4:	cmp	x2, x1
10285b6a8:	b.hs	0x10285b6f0
10285b6ac:	str	x0, [sp, #0xc0]
10285b6b0:	mov	x0, x6
10285b6b4:	orr	x3, xzr, #0x1
10285b6b8:	adrp	x4, 22168 ; 0x107ef3000
10285b6bc:	add	x4, x4, #0xc60
10285b6c0:	bl	0x10008c680
10285b6c4:	ldr	x5, [sp, #0xb8]
10285b6c8:	str	x2, [x5, #0x58]
10285b6cc:	adrp	x27, 39511 ; 0x10c2b2000
10285b6d0:	ldr	w6, [x27, #0x360]
10285b6d4:	cbz	w6, 0x10285b6e4
10285b6d8:	ldr	x6, [x5, #0x48]
10285b6dc:	bl	0x100091de0
10285b6e0:	stp	x0, x6, [x25]
10285b6e4:	str	x0, [x5, #0x48]
10285b6e8:	mov	x6, x0
10285b6ec:	ldr	x0, [sp, #0xc0]
10285b6f0:	str	x1, [x5, #0x50]
10285b6f4:	sub	x7, x1, #0x1
10285b6f8:	adrp	x27, 39511 ; 0x10c2b2000
10285b6fc:	ldr	w8, [x27, #0x360]
10285b700:	cbz	w8, 0x10285b5cc
10285b704:	ldr	x8, [x6, x7, lsl #3]
10285b708:	bl	0x100091de0
10285b70c:	stp	x0, x8, [x25]
10285b710:	b	0x10285b5cc
10285b714:	ldr	x26, [sp, #0x88]
10285b718:	ldr	x1, [x26]
10285b71c:	ldr	x0, [sp, #0xb8]
10285b720:	blr	x1
10285b724:	cbz	x0, 0x10285b820
10285b728:	str	x1, [sp, #0xa8]
10285b72c:	str	x0, [sp, #0x68]
10285b730:	orr	x0, xzr, #0x30
10285b734:	adrp	x1, 23535 ; 0x10844a000
10285b738:	add	x1, x1, #0xb38
10285b73c:	orr	x2, xzr, #0x1
10285b740:	bl	0x100022750
10285b744:	str	x0, [sp, #0xe0]
10285b748:	ldr	x0, [sp, #0x98]
10285b74c:	ldr	x1, [sp, #0x58]
10285b750:	bl	0x100086fc0
10285b754:	adrp	x3, 23457 ; 0x1083fc000
10285b758:	add	x3, x3, #0xdc8
10285b75c:	ldr	x4, [sp, #0xe0]
10285b760:	str	x3, [x4]
10285b764:	adrp	x27, 39511 ; 0x10c2b2000
10285b768:	ldr	w3, [x27, #0x360]
10285b76c:	cbz	w3, 0x10285b77c
10285b770:	ldr	x2, [x4, #0x8]
10285b774:	bl	0x100091de0
10285b778:	stp	x0, x2, [x25]
10285b77c:	str	x0, [x4, #0x8]
10285b780:	ldr	x0, [sp, #0xa0]
10285b784:	ldr	x1, [sp, #0x60]
10285b788:	bl	0x100086fc0
10285b78c:	adrp	x2, 23457 ; 0x1083fc000
10285b790:	add	x2, x2, #0xdc8
10285b794:	ldr	x8, [sp, #0xe0]
10285b798:	str	x2, [x8, #0x10]
10285b79c:	adrp	x27, 39511 ; 0x10c2b2000
10285b7a0:	ldr	w2, [x27, #0x360]
10285b7a4:	cbz	w2, 0x10285b7b4
10285b7a8:	ldr	x11, [x8, #0x18]
10285b7ac:	bl	0x100091de0
10285b7b0:	stp	x0, x11, [x25]
10285b7b4:	str	x0, [x8, #0x18]
10285b7b8:	ldr	x0, [sp, #0x68]
10285b7bc:	cbz	x0, 0x10285b7c4
10285b7c0:	ldr	x0, [x0, #0x8]
10285b7c4:	str	x0, [x8, #0x20]
10285b7c8:	adrp	x27, 39511 ; 0x10c2b2000
10285b7cc:	ldr	w11, [x27, #0x360]
10285b7d0:	cbnz	w11, 0x10285b7dc
10285b7d4:	ldr	x12, [sp, #0xa8]
10285b7d8:	b	0x10285b7ec
10285b7dc:	ldr	x11, [x8, #0x28]
10285b7e0:	bl	0x100091de0
10285b7e4:	ldr	x12, [sp, #0xa8]
10285b7e8:	stp	x12, x11, [x25]
10285b7ec:	str	x12, [x8, #0x28]
10285b7f0:	ldr	x0, [sp, #0x70]
10285b7f4:	ldr	x1, [sp, #0xb0]
10285b7f8:	orr	x2, xzr, #0x1
10285b7fc:	orr	x3, xzr, #0x1
10285b800:	mov	x4, xzr
10285b804:	mov	x5, xzr
10285b808:	adrp	x6, 3205 ; 0x1034e0000
10285b80c:	add	x6, x6, #0x41d
10285b810:	mov	x7, #0x28
10285b814:	orr	x9, xzr, #0x3
10285b818:	mov	x10, x9
10285b81c:	bl	0x10025ade0
10285b820:	ldur	x29, [sp, #-0x8]
10285b824:	ldr	x30, [sp], #0xf0
10285b828:	ret
10285b82c:	mov	x3, x30
10285b830:	bl	0x10008fdd0
10285b834:	b	0x10285b470
10285b838:	udf	#0x0
10285b83c:	udf	#0x0

# ====== 0x10285b840  google3/third_party/jetski/enterprise/enterprise.(*SobiHarness).projectID.deferwrap1 ======
10285b840:	ldr	x16, [x28, #0x10]
10285b844:	cmp	sp, x16
10285b848:	b.ls	0x10285b8a8
10285b84c:	str	x30, [sp, #-0x20]!
10285b850:	stur	x29, [sp, #-0x8]
10285b854:	sub	x29, sp, #0x8
10285b858:	ldr	x0, [x26, #0x8]
10285b85c:	ldrsb	x27, [x0]
10285b860:	add	x2, x0, #0x10
10285b864:	adrp	x27, 39507 ; 0x10c2ae000
10285b868:	ldrb	w3, [x27, #0x78e]
10285b86c:	tbz	w3, #0x0, 0x10285b880
10285b870:	mov	x3, #-0x1
10285b878:	add	x1, x1, x3
10285b87c:	b	0x10285b894
10285b880:	mov	x3, #-0x1
10285b884:	ldaxr	w1, [x2]
10285b888:	add	x1, x1, x3
10285b88c:	stlxr	w27, w1, [x2]
10285b890:	cbnz	x27, 0x10285b884
10285b894:	tbz	w1, #0x1f, 0x10285b89c
10285b898:	bl	0x10009c200
10285b89c:	ldur	x29, [sp, #-0x8]
10285b8a0:	ldr	x30, [sp], #0x20
10285b8a4:	ret
10285b8a8:	mov	x3, x30
10285b8ac:	bl	0x10008fdd0
10285b8b0:	b	0x10285b840
10285b8b4:	udf	#0x0
10285b8b8:	udf	#0x0
10285b8bc:	udf	#0x0

# ====== 0x10285b8c0  google3/third_party/jetski/enterprise/enterprise.(*session).send.deferwrap1 ======
10285b8c0:	ldr	x16, [x28, #0x10]
10285b8c4:	cmp	sp, x16
10285b8c8:	b.ls	0x10285b924
10285b8cc:	str	x30, [sp, #-0x20]!
10285b8d0:	stur	x29, [sp, #-0x8]
10285b8d4:	sub	x29, sp, #0x8
10285b8d8:	ldr	x0, [x26, #0x8]
10285b8dc:	ldrsb	x27, [x0]
10285b8e0:	adrp	x27, 39507 ; 0x10c2ae000
10285b8e4:	ldrb	w2, [x27, #0x78e]
10285b8e8:	tbz	w2, #0x0, 0x10285b8fc
10285b8ec:	mov	x2, #-0x1
10285b8f4:	add	x1, x1, x2
10285b8f8:	b	0x10285b910
10285b8fc:	mov	x2, #-0x1
10285b900:	ldaxr	w1, [x0]
10285b904:	add	x1, x1, x2
10285b908:	stlxr	w27, w1, [x0]
10285b90c:	cbnz	x27, 0x10285b900
10285b910:	cbz	w1, 0x10285b918
10285b914:	bl	0x10009a8c0
10285b918:	ldur	x29, [sp, #-0x8]
10285b91c:	ldr	x30, [sp], #0x20
10285b920:	ret
10285b924:	mov	x3, x30
10285b928:	bl	0x10008fdd0
10285b92c:	b	0x10285b8c0

# ====== 0x10285b930  google3/third_party/jetski/enterprise/enterprise.(*session).connectLocked.gowrap1 ======
10285b930:	ldr	x16, [x28, #0x10]
10285b934:	cmp	sp, x16
10285b938:	b.ls	0x10285b964
10285b93c:	str	x30, [sp, #-0x40]!
10285b940:	stur	x29, [sp, #-0x8]
10285b944:	sub	x29, sp, #0x8
10285b948:	ldp	x2, x3, [x26, #0x18]
10285b94c:	ldr	x4, [x26, #0x28]
10285b950:	ldp	x0, x1, [x26, #0x8]
10285b954:	bl	0x1028576f0
10285b958:	ldur	x29, [sp, #-0x8]
10285b95c:	ldr	x30, [sp], #0x40
10285b960:	ret
10285b964:	mov	x3, x30
10285b968:	bl	0x10008fdd0
10285b96c:	b	0x10285b930

# ====== 0x10285b970  google3/third_party/jetski/enterprise/enterprise.(*localStep).Ask.func1 ======
10285b970:	ldr	x16, [x28, #0x10]
10285b974:	cmp	sp, x16
10285b978:	b.ls	0x10285b9a0
10285b97c:	str	x30, [sp, #-0x30]!
10285b980:	stur	x29, [sp, #-0x8]
10285b984:	sub	x29, sp, #0x8
10285b988:	ldp	x2, x3, [x26, #0x18]
10285b98c:	ldp	x0, x1, [x26, #0x8]
10285b990:	bl	0x1028571c0
10285b994:	ldur	x29, [sp, #-0x8]
10285b998:	ldr	x30, [sp], #0x30
10285b99c:	ret
10285b9a0:	mov	x3, x30
10285b9a4:	bl	0x10008fdd0
10285b9a8:	b	0x10285b970
10285b9ac:	udf	#0x0

# ====== 0x10285b9b0  google3/third_party/jetski/enterprise/enterprise.(*prompts).ask.func1 ======
10285b9b0:	ldr	x16, [x28, #0x10]
10285b9b4:	cmp	sp, x16
10285b9b8:	b.ls	0x10285ba98
10285b9bc:	str	x30, [sp, #-0x50]!
10285b9c0:	stur	x29, [sp, #-0x8]
10285b9c4:	sub	x29, sp, #0x8
10285b9c8:	ldp	x0, x2, [x26, #0x8]
10285b9cc:	ldrsb	x27, [x0]
10285b9d0:	ldr	x3, [x26, #0x18]
10285b9d4:	nop
10285b9d8:	adrp	x27, 39507 ; 0x10c2ae000
10285b9dc:	ldrb	w4, [x27, #0x78e]
10285b9e0:	tbz	w4, #0x0, 0x10285b9fc
10285b9e4:	orr	x4, xzr, #0x1
10285b9e8:	mov	w27, wzr
10285b9f0:	cmp	w27, wzr
10285b9f4:	cset	x5, eq
10285b9f8:	b	0x10285ba18
10285b9fc:	orr	x4, xzr, #0x1
10285ba00:	ldaxr	w27, [x0]
10285ba04:	cmp	w27, wzr
10285ba08:	b.ne	0x10285ba14
10285ba0c:	stlxr	w27, w4, [x0]
10285ba10:	cbnz	x27, 0x10285ba00
10285ba14:	cset	x5, eq
10285ba18:	str	x0, [sp, #0x38]
10285ba1c:	tbnz	w5, #0x0, 0x10285ba34
10285ba20:	str	x3, [sp, #0x30]
10285ba24:	str	x2, [sp, #0x40]
10285ba28:	bl	0x10009a550
10285ba2c:	ldp	x0, x2, [sp, #0x38]
10285ba30:	ldr	x3, [sp, #0x30]
10285ba34:	ldr	x1, [x0, #0x8]
10285ba38:	adrp	x0, 22788 ; 0x10815f000
10285ba3c:	add	x0, x0, #0x788
10285ba40:	bl	0x10000b1f0
10285ba44:	nop
10285ba48:	nop
10285ba4c:	adrp	x27, 39507 ; 0x10c2ae000
10285ba50:	ldrb	w4, [x27, #0x78e]
10285ba54:	tbz	w4, #0x0, 0x10285ba6c
10285ba58:	mov	x2, #-0x1
10285ba5c:	ldr	x0, [sp, #0x38]
10285ba64:	add	x1, x1, x2
10285ba68:	b	0x10285ba84
10285ba6c:	mov	x2, #-0x1
10285ba70:	ldr	x0, [sp, #0x38]
10285ba74:	ldaxr	w1, [x0]
10285ba78:	add	x1, x1, x2
10285ba7c:	stlxr	w27, w1, [x0]
10285ba80:	cbnz	x27, 0x10285ba74
10285ba84:	cbz	w1, 0x10285ba8c
10285ba88:	bl	0x10009a8c0
10285ba8c:	ldur	x29, [sp, #-0x8]
10285ba90:	ldr	x30, [sp], #0x50
10285ba94:	ret
10285ba98:	mov	x3, x30
10285ba9c:	bl	0x10008fdd0
10285baa0:	b	0x10285b9b0
10285baa4:	udf	#0x0
10285baa8:	udf	#0x0
10285baac:	udf	#0x0

# ====== 0x10285bab0  google3/third_party/jetski/enterprise/enterprise.(*prompts).answer.deferwrap1 ======
10285bab0:	ldr	x16, [x28, #0x10]
10285bab4:	cmp	sp, x16
10285bab8:	b.ls	0x10285bb14
10285babc:	str	x30, [sp, #-0x20]!
10285bac0:	stur	x29, [sp, #-0x8]
10285bac4:	sub	x29, sp, #0x8
10285bac8:	ldr	x0, [x26, #0x8]
10285bacc:	ldrsb	x27, [x0]
10285bad0:	adrp	x27, 39507 ; 0x10c2ae000
10285bad4:	ldrb	w2, [x27, #0x78e]
10285bad8:	tbz	w2, #0x0, 0x10285baec
10285badc:	mov	x2, #-0x1
10285bae4:	add	x1, x1, x2
10285bae8:	b	0x10285bb00
10285baec:	mov	x2, #-0x1
10285baf0:	ldaxr	w1, [x0]
10285baf4:	add	x1, x1, x2
10285baf8:	stlxr	w27, w1, [x0]
10285bafc:	cbnz	x27, 0x10285baf0
10285bb00:	cbz	w1, 0x10285bb08
10285bb04:	bl	0x10009a8c0
10285bb08:	ldur	x29, [sp, #-0x8]
10285bb0c:	ldr	x30, [sp], #0x20
10285bb10:	ret
10285bb14:	mov	x3, x30
10285bb18:	bl	0x10008fdd0
10285bb1c:	b	0x10285bab0

# ====== 0x10285bb20  google3/third_party/jetski/enterprise/enterprise.(*session).read.deferwrap1 ======
10285bb20:	ldr	x16, [x28, #0x10]
10285bb24:	cmp	sp, x16
10285bb28:	b.ls	0x10285bb84
10285bb2c:	str	x30, [sp, #-0x20]!
10285bb30:	stur	x29, [sp, #-0x8]
10285bb34:	sub	x29, sp, #0x8
10285bb38:	ldr	x0, [x26, #0x8]
10285bb3c:	ldrsb	x27, [x0]
10285bb40:	adrp	x27, 39507 ; 0x10c2ae000
10285bb44:	ldrb	w2, [x27, #0x78e]
10285bb48:	tbz	w2, #0x0, 0x10285bb5c
10285bb4c:	mov	x2, #-0x1
10285bb54:	add	x1, x1, x2
10285bb58:	b	0x10285bb70
10285bb5c:	mov	x2, #-0x1
10285bb60:	ldaxr	w1, [x0]
10285bb64:	add	x1, x1, x2
10285bb68:	stlxr	w27, w1, [x0]
10285bb6c:	cbnz	x27, 0x10285bb60
10285bb70:	cbz	w1, 0x10285bb78
10285bb74:	bl	0x10009a8c0
10285bb78:	ldur	x29, [sp, #-0x8]
10285bb7c:	ldr	x30, [sp], #0x20
10285bb80:	ret
10285bb84:	mov	x3, x30
10285bb88:	bl	0x10008fdd0
10285bb8c:	b	0x10285bb20

# ====== 0x10285bb90  google3/third_party/jetski/enterprise/enterprise.(*session).localOps.deferwrap1 ======
10285bb90:	ldr	x16, [x28, #0x10]
10285bb94:	cmp	sp, x16
10285bb98:	b.ls	0x10285bbf4
10285bb9c:	str	x30, [sp, #-0x20]!
10285bba0:	stur	x29, [sp, #-0x8]
10285bba4:	sub	x29, sp, #0x8
10285bba8:	ldr	x0, [x26, #0x8]
10285bbac:	ldrsb	x27, [x0]
10285bbb0:	adrp	x27, 39507 ; 0x10c2ae000
10285bbb4:	ldrb	w2, [x27, #0x78e]
10285bbb8:	tbz	w2, #0x0, 0x10285bbcc
10285bbbc:	mov	x2, #-0x1
10285bbc4:	add	x1, x1, x2
10285bbc8:	b	0x10285bbe0
10285bbcc:	mov	x2, #-0x1
10285bbd0:	ldaxr	w1, [x0]
10285bbd4:	add	x1, x1, x2
10285bbd8:	stlxr	w27, w1, [x0]
10285bbdc:	cbnz	x27, 0x10285bbd0
10285bbe0:	cbz	w1, 0x10285bbe8
10285bbe4:	bl	0x10009a8c0
10285bbe8:	ldur	x29, [sp, #-0x8]
10285bbec:	ldr	x30, [sp], #0x20
10285bbf0:	ret
10285bbf4:	mov	x3, x30
10285bbf8:	bl	0x10008fdd0
10285bbfc:	b	0x10285bb90

# ====== 0x10285bc00  google3/third_party/jetski/enterprise/enterprise.(*session).cascadeConfig.deferwrap1 ======
10285bc00:	ldr	x16, [x28, #0x10]
10285bc04:	cmp	sp, x16
10285bc08:	b.ls	0x10285bc64
10285bc0c:	str	x30, [sp, #-0x20]!
10285bc10:	stur	x29, [sp, #-0x8]
10285bc14:	sub	x29, sp, #0x8
10285bc18:	ldr	x0, [x26, #0x8]
10285bc1c:	ldrsb	x27, [x0]
10285bc20:	adrp	x27, 39507 ; 0x10c2ae000
10285bc24:	ldrb	w2, [x27, #0x78e]
10285bc28:	tbz	w2, #0x0, 0x10285bc3c
10285bc2c:	mov	x2, #-0x1
10285bc34:	add	x1, x1, x2
10285bc38:	b	0x10285bc50
10285bc3c:	mov	x2, #-0x1
10285bc40:	ldaxr	w1, [x0]
10285bc44:	add	x1, x1, x2
10285bc48:	stlxr	w27, w1, [x0]
10285bc4c:	cbnz	x27, 0x10285bc40
10285bc50:	cbz	w1, 0x10285bc58
10285bc54:	bl	0x10009a8c0
10285bc58:	ldur	x29, [sp, #-0x8]
10285bc5c:	ldr	x30, [sp], #0x20
10285bc60:	ret
10285bc64:	mov	x3, x30
10285bc68:	bl	0x10008fdd0
10285bc6c:	b	0x10285bc00

# ====== 0x10285bc70  google3/third_party/jetski/enterprise/enterprise.(*session).close.deferwrap1 ======
10285bc70:	ldr	x16, [x28, #0x10]
10285bc74:	cmp	sp, x16
10285bc78:	b.ls	0x10285bcd4
10285bc7c:	str	x30, [sp, #-0x20]!
10285bc80:	stur	x29, [sp, #-0x8]
10285bc84:	sub	x29, sp, #0x8
10285bc88:	ldr	x0, [x26, #0x8]
10285bc8c:	ldrsb	x27, [x0]
10285bc90:	adrp	x27, 39507 ; 0x10c2ae000
10285bc94:	ldrb	w2, [x27, #0x78e]
10285bc98:	tbz	w2, #0x0, 0x10285bcac
10285bc9c:	mov	x2, #-0x1
10285bca4:	add	x1, x1, x2
10285bca8:	b	0x10285bcc0
10285bcac:	mov	x2, #-0x1
10285bcb0:	ldaxr	w1, [x0]
10285bcb4:	add	x1, x1, x2
10285bcb8:	stlxr	w27, w1, [x0]
10285bcbc:	cbnz	x27, 0x10285bcb0
10285bcc0:	cbz	w1, 0x10285bcc8
10285bcc4:	bl	0x10009a8c0
10285bcc8:	ldur	x29, [sp, #-0x8]
10285bccc:	ldr	x30, [sp], #0x20
10285bcd0:	ret
10285bcd4:	mov	x3, x30
10285bcd8:	bl	0x10008fdd0
10285bcdc:	b	0x10285bc70

# ====== 0x10285bce0  google3/third_party/jetski/enterprise/enterprise.(*session).sendBatch.deferwrap1 ======
10285bce0:	ldr	x16, [x28, #0x10]
10285bce4:	cmp	sp, x16
10285bce8:	b.ls	0x10285bd44
10285bcec:	str	x30, [sp, #-0x20]!
10285bcf0:	stur	x29, [sp, #-0x8]
10285bcf4:	sub	x29, sp, #0x8
10285bcf8:	ldr	x0, [x26, #0x8]
10285bcfc:	ldrsb	x27, [x0]
10285bd00:	adrp	x27, 39507 ; 0x10c2ae000
10285bd04:	ldrb	w2, [x27, #0x78e]
10285bd08:	tbz	w2, #0x0, 0x10285bd1c
10285bd0c:	mov	x2, #-0x1
10285bd14:	add	x1, x1, x2
10285bd18:	b	0x10285bd30
10285bd1c:	mov	x2, #-0x1
10285bd20:	ldaxr	w1, [x0]
10285bd24:	add	x1, x1, x2
10285bd28:	stlxr	w27, w1, [x0]
10285bd2c:	cbnz	x27, 0x10285bd20
10285bd30:	cbz	w1, 0x10285bd38
10285bd34:	bl	0x10009a8c0
10285bd38:	ldur	x29, [sp, #-0x8]
10285bd3c:	ldr	x30, [sp], #0x20
10285bd40:	ret
10285bd44:	mov	x3, x30
10285bd48:	bl	0x10008fdd0
10285bd4c:	b	0x10285bce0

# ====== 0x10285bd50  google3/third_party/jetski/enterprise/enterprise.(*session).taskName.deferwrap1 ======
10285bd50:	ldr	x16, [x28, #0x10]
10285bd54:	cmp	sp, x16
10285bd58:	b.ls	0x10285bdb4
10285bd5c:	str	x30, [sp, #-0x20]!
10285bd60:	stur	x29, [sp, #-0x8]
10285bd64:	sub	x29, sp, #0x8
10285bd68:	ldr	x0, [x26, #0x8]
10285bd6c:	ldrsb	x27, [x0]
10285bd70:	adrp	x27, 39507 ; 0x10c2ae000
10285bd74:	ldrb	w2, [x27, #0x78e]
10285bd78:	tbz	w2, #0x0, 0x10285bd8c
10285bd7c:	mov	x2, #-0x1
10285bd84:	add	x1, x1, x2
10285bd88:	b	0x10285bda0
10285bd8c:	mov	x2, #-0x1
10285bd90:	ldaxr	w1, [x0]
10285bd94:	add	x1, x1, x2
10285bd98:	stlxr	w27, w1, [x0]
10285bd9c:	cbnz	x27, 0x10285bd90
10285bda0:	cbz	w1, 0x10285bda8
10285bda4:	bl	0x10009a8c0
10285bda8:	ldur	x29, [sp, #-0x8]
10285bdac:	ldr	x30, [sp], #0x20
10285bdb0:	ret
10285bdb4:	mov	x3, x30
10285bdb8:	bl	0x10008fdd0
10285bdbc:	b	0x10285bd50

# ====== 0x10285bdc0  google3/third_party/jetski/enterprise/enterprise.(*session).watch.func1 ======
10285bdc0:	ldr	x16, [x28, #0x10]
10285bdc4:	cmp	sp, x16
10285bdc8:	b.ls	0x10285beb8
10285bdcc:	str	x30, [sp, #-0x40]!
10285bdd0:	stur	x29, [sp, #-0x8]
10285bdd4:	sub	x29, sp, #0x8
10285bdd8:	ldp	x2, x3, [x26, #0x8]
10285bddc:	ldrsb	x27, [x2]
10285bde0:	add	x4, x2, #0x60
10285bde4:	adrp	x27, 39507 ; 0x10c2ae000
10285bde8:	ldrb	w5, [x27, #0x78e]
10285bdec:	tbz	w5, #0x0, 0x10285be08
10285bdf0:	orr	x5, xzr, #0x1
10285bdf4:	mov	w27, wzr
10285bdfc:	cmp	w27, wzr
10285be00:	cset	x6, eq
10285be04:	b	0x10285be24
10285be08:	orr	x5, xzr, #0x1
10285be0c:	ldaxr	w27, [x4]
10285be10:	cmp	w27, wzr
10285be14:	b.ne	0x10285be20
10285be18:	stlxr	w27, w5, [x4]
10285be1c:	cbnz	x27, 0x10285be0c
10285be20:	cset	x6, eq
10285be24:	add	x0, x2, #0x60
10285be28:	tbnz	w6, #0x0, 0x10285be44
10285be2c:	str	x2, [sp, #0x18]
10285be30:	stp	x0, x3, [sp, #0x20]
10285be34:	str	x4, [sp, #0x30]
10285be38:	bl	0x10009a550
10285be3c:	ldp	x2, x0, [sp, #0x18]
10285be40:	ldp	x3, x4, [sp, #0x28]
10285be44:	ldr	x5, [x2, #0xf0]
10285be48:	cmp	x5, x3
10285be4c:	b.ne	0x10285be6c
10285be50:	adrp	x27, 39511 ; 0x10c2b2000
10285be54:	ldr	w3, [x27, #0x360]
10285be58:	cbz	w3, 0x10285be68
10285be5c:	ldr	x3, [x2, #0xf0]
10285be60:	bl	0x100091dd0
10285be64:	str	x3, [x25]
10285be68:	str	xzr, [x2, #0xf0]
10285be6c:	nop
10285be70:	nop
10285be74:	adrp	x27, 39507 ; 0x10c2ae000
10285be78:	ldrb	w2, [x27, #0x78e]
10285be7c:	tbz	w2, #0x0, 0x10285be90
10285be80:	mov	x2, #-0x1
10285be88:	add	x1, x1, x2
10285be8c:	b	0x10285bea4
10285be90:	mov	x2, #-0x1
10285be94:	ldaxr	w1, [x4]
10285be98:	add	x1, x1, x2
10285be9c:	stlxr	w27, w1, [x4]
10285bea0:	cbnz	x27, 0x10285be94
10285bea4:	cbz	w1, 0x10285beac
10285bea8:	bl	0x10009a8c0
10285beac:	ldur	x29, [sp, #-0x8]
10285beb0:	ldr	x30, [sp], #0x40
10285beb4:	ret
10285beb8:	mov	x3, x30
10285bebc:	bl	0x10008fdd0
10285bec0:	b	0x10285bdc0
10285bec4:	udf	#0x0
10285bec8:	udf	#0x0
10285becc:	udf	#0x0

# ====== 0x10285bed0  google3/third_party/jetski/enterprise/enterprise.(*session).firstPrompt.deferwrap1 ======
10285bed0:	ldr	x16, [x28, #0x10]
10285bed4:	cmp	sp, x16
10285bed8:	b.ls	0x10285bf34
10285bedc:	str	x30, [sp, #-0x20]!
10285bee0:	stur	x29, [sp, #-0x8]
10285bee4:	sub	x29, sp, #0x8
10285bee8:	ldr	x0, [x26, #0x8]
10285beec:	ldrsb	x27, [x0]
10285bef0:	adrp	x27, 39507 ; 0x10c2ae000
10285bef4:	ldrb	w2, [x27, #0x78e]
10285bef8:	tbz	w2, #0x0, 0x10285bf0c
10285befc:	mov	x2, #-0x1
10285bf04:	add	x1, x1, x2
10285bf08:	b	0x10285bf20
10285bf0c:	mov	x2, #-0x1
10285bf10:	ldaxr	w1, [x0]
10285bf14:	add	x1, x1, x2
10285bf18:	stlxr	w27, w1, [x0]
10285bf1c:	cbnz	x27, 0x10285bf10
10285bf20:	cbz	w1, 0x10285bf28
10285bf24:	bl	0x10009a8c0
10285bf28:	ldur	x29, [sp, #-0x8]
10285bf2c:	ldr	x30, [sp], #0x20
10285bf30:	ret
10285bf34:	mov	x3, x30
10285bf38:	bl	0x10008fdd0
10285bf3c:	b	0x10285bed0

# ====== 0x10285bf40  google3/third_party/jetski/enterprise/enterprise.(*session).status.deferwrap1 ======
10285bf40:	ldr	x16, [x28, #0x10]
10285bf44:	cmp	sp, x16
10285bf48:	b.ls	0x10285bfa4
10285bf4c:	str	x30, [sp, #-0x20]!
10285bf50:	stur	x29, [sp, #-0x8]
10285bf54:	sub	x29, sp, #0x8
10285bf58:	ldr	x0, [x26, #0x8]
10285bf5c:	ldrsb	x27, [x0]
10285bf60:	adrp	x27, 39507 ; 0x10c2ae000
10285bf64:	ldrb	w2, [x27, #0x78e]
10285bf68:	tbz	w2, #0x0, 0x10285bf7c
10285bf6c:	mov	x2, #-0x1
10285bf74:	add	x1, x1, x2
10285bf78:	b	0x10285bf90
10285bf7c:	mov	x2, #-0x1
10285bf80:	ldaxr	w1, [x0]
10285bf84:	add	x1, x1, x2
10285bf88:	stlxr	w27, w1, [x0]
10285bf8c:	cbnz	x27, 0x10285bf80
10285bf90:	cbz	w1, 0x10285bf98
10285bf94:	bl	0x10009a8c0
10285bf98:	ldur	x29, [sp, #-0x8]
10285bf9c:	ldr	x30, [sp], #0x20
10285bfa0:	ret
10285bfa4:	mov	x3, x30
10285bfa8:	bl	0x10008fdd0
10285bfac:	b	0x10285bf40

# ====== 0x10285bfb0  google3/third_party/jetski/enterprise/enterprise.New.func1 ======
10285bfb0:	mov	x0, xzr
10285bfb4:	ret
10285bfb8:	udf	#0x0
10285bfbc:	udf	#0x0

# ====== 0x10285bfc0  google3/third_party/jetski/enterprise/enterprise.rewriteTaskServiceStreamInterceptor.func1 ======
10285bfc0:	ldr	x16, [x28, #0x10]
10285bfc4:	sub	x17, sp, #0x60
10285bfc8:	cmp	x17, x16
10285bfcc:	b.ls	0x10285c230
10285bfd0:	str	x30, [sp, #-0xe0]!
10285bfd4:	stur	x29, [sp, #-0x8]
10285bfd8:	sub	x29, sp, #0x8
10285bfdc:	stp	x2, x3, [sp, #0xf8]
10285bfe0:	str	x6, [sp, #0x118]
10285bfe4:	str	x4, [sp, #0x108]
10285bfe8:	stp	x8, x9, [sp, #0x128]
10285bfec:	str	x7, [sp, #0x120]
10285bff0:	stp	x0, x1, [sp, #0xe8]
10285bff4:	str	x5, [sp, #0x110]
10285bff8:	ldr	x10, [x6]
10285bffc:	mov	x26, x6
10285c000:	mov	x6, x7
10285c004:	mov	x7, x8
10285c008:	mov	x8, x9
10285c00c:	blr	x10
10285c010:	cbz	x2, 0x10285c154
10285c014:	str	x3, [sp, #0x80]
10285c018:	str	x2, [sp, #0x60]
10285c01c:	mov	x0, x2
10285c020:	mov	x1, x3
10285c024:	bl	0x1006645a0
10285c028:	tbz	w1, #0x0, 0x10285c138
10285c02c:	cbz	x0, 0x10285c040
10285c030:	ldr	x4, [x0]
10285c034:	cbz	x4, 0x10285c040
10285c038:	ldrsw	x4, [x4, #0x8]
10285c03c:	b	0x10285c044
10285c040:	mov	x4, xzr
10285c044:	cmp	w4, #0xc
10285c048:	b.ne	0x10285c138
10285c04c:	nop
10285c050:	ldr	x4, [sp, #0x110]
10285c054:	cmp	x4, #0x2d
10285c058:	b.lt	0x10285c168
10285c05c:	adrp	x0, 3232 ; 0x1034fc000
10285c060:	add	x0, x0, #0xb3e
10285c064:	ldr	x1, [sp, #0x108]
10285c068:	mov	x2, #0x2d
10285c06c:	bl	0x10000c320
10285c070:	tbz	w0, #0x0, 0x10285c168
10285c074:	ldr	x5, [sp, #0x110]
10285c078:	sub	x4, x5, #0x2d
10285c07c:	str	x4, [sp, #0x58]
10285c080:	neg	x5, x4
10285c084:	asr	x5, x5, #63
10285c088:	mov	x6, #0x2d
10285c08c:	and	x5, x5, x6
10285c090:	ldr	x6, [sp, #0x108]
10285c094:	add	x3, x6, x5
10285c098:	str	x3, [sp, #0x78]
10285c09c:	nop
10285c0a0:	add	x5, sp, #0x98
10285c0a4:	stp	xzr, xzr, [x5]
10285c0a8:	stp	xzr, xzr, [x5, #0x10]
10285c0ac:	stp	xzr, xzr, [x5, #0x20]
10285c0b0:	stp	xzr, xzr, [x5, #0x30]
10285c0b4:	mov	x0, xzr
10285c0b8:	adrp	x1, 2994 ; 0x10340e000
10285c0bc:	add	x1, x1, #0x69f
10285c0c0:	mov	x2, #0x14
10285c0c4:	bl	0x10006bdb0
10285c0c8:	stp	x0, x1, [sp, #0x98]
10285c0cc:	mov	x0, xzr
10285c0d0:	adrp	x1, 3264 ; 0x10351c000
10285c0d4:	add	x1, x1, #0x3a2
10285c0d8:	mov	x2, #0x34
10285c0dc:	ldr	x3, [sp, #0x78]
10285c0e0:	ldr	x4, [sp, #0x58]
10285c0e4:	bl	0x10006bdb0
10285c0e8:	stp	x0, x1, [sp, #0xa8]
10285c0ec:	mov	x0, xzr
10285c0f0:	adrp	x1, 3010 ; 0x10341e000
10285c0f4:	add	x1, x1, #0xd7b
10285c0f8:	mov	x2, #0x15
10285c0fc:	ldr	x3, [sp, #0x78]
10285c100:	ldr	x4, [sp, #0x58]
10285c104:	bl	0x10006bdb0
10285c108:	stp	x0, x1, [sp, #0xb8]
10285c10c:	mov	x0, xzr
10285c110:	adrp	x1, 3271 ; 0x103523000
10285c114:	add	x1, x1, #0xfea
10285c118:	mov	x2, #0x36
10285c11c:	ldr	x3, [sp, #0x78]
10285c120:	ldr	x4, [sp, #0x58]
10285c124:	bl	0x10006bdb0
10285c128:	stp	x0, x1, [sp, #0xc8]
10285c12c:	add	x5, sp, #0x98
10285c130:	mov	x0, xzr
10285c134:	b	0x10285c194
10285c138:	mov	x0, xzr
10285c13c:	mov	x1, xzr
10285c140:	ldr	x2, [sp, #0x60]
10285c144:	ldr	x3, [sp, #0x80]
10285c148:	ldur	x29, [sp, #-0x8]
10285c14c:	ldr	x30, [sp], #0xe0
10285c150:	ret
10285c154:	mov	x2, xzr
10285c158:	mov	x3, xzr
10285c15c:	ldur	x29, [sp, #-0x8]
10285c160:	ldr	x30, [sp], #0xe0
10285c164:	ret
10285c168:	mov	x0, xzr
10285c16c:	mov	x1, xzr
10285c170:	ldr	x2, [sp, #0x60]
10285c174:	ldr	x3, [sp, #0x80]
10285c178:	ldur	x29, [sp, #-0x8]
10285c17c:	ldr	x30, [sp], #0xe0
10285c180:	ret
10285c184:	ldr	x9, [sp, #0x90]
10285c188:	add	x5, x9, #0x10
10285c18c:	ldr	x9, [sp, #0x70]
10285c190:	add	x0, x9, #0x1
10285c194:	cmp	x0, #0x4
10285c198:	b.ge	0x10285c168
10285c19c:	str	x0, [sp, #0x70]
10285c1a0:	str	x5, [sp, #0x90]
10285c1a4:	ldp	x4, x5, [x5]
10285c1a8:	ldr	x26, [sp, #0x118]
10285c1ac:	ldr	x9, [x26]
10285c1b0:	ldp	x0, x1, [sp, #0xe8]
10285c1b4:	ldp	x2, x3, [sp, #0xf8]
10285c1b8:	ldp	x6, x7, [sp, #0x120]
10285c1bc:	ldr	x8, [sp, #0x130]
10285c1c0:	blr	x9
10285c1c4:	cbz	x2, 0x10285c21c
10285c1c8:	str	x3, [sp, #0x88]
10285c1cc:	str	x2, [sp, #0x68]
10285c1d0:	mov	x0, x2
10285c1d4:	mov	x1, x3
10285c1d8:	bl	0x1006645a0
10285c1dc:	tbz	w1, #0x0, 0x10285c200
10285c1e0:	cbz	x0, 0x10285c1f4
10285c1e4:	ldr	x9, [x0]
10285c1e8:	cbz	x9, 0x10285c1f4
10285c1ec:	ldrsw	x9, [x9, #0x8]
10285c1f0:	b	0x10285c1f8
10285c1f4:	mov	x9, xzr
10285c1f8:	cmp	w9, #0xc
10285c1fc:	b.eq	0x10285c184
10285c200:	mov	x0, xzr
10285c204:	mov	x1, xzr
10285c208:	ldr	x2, [sp, #0x68]
10285c20c:	ldr	x3, [sp, #0x88]
10285c210:	ldur	x29, [sp, #-0x8]
10285c214:	ldr	x30, [sp], #0xe0
10285c218:	ret
10285c21c:	mov	x2, xzr
10285c220:	mov	x3, xzr
10285c224:	ldur	x29, [sp, #-0x8]
10285c228:	ldr	x30, [sp], #0xe0
10285c22c:	ret
10285c230:	stp	x0, x1, [sp, #0x8]
10285c234:	stp	x2, x3, [sp, #0x18]
10285c238:	stp	x4, x5, [sp, #0x28]
10285c23c:	stp	x6, x7, [sp, #0x38]
10285c240:	stp	x8, x9, [sp, #0x48]
10285c244:	mov	x3, x30
10285c248:	bl	0x10008fe50
10285c24c:	ldp	x0, x1, [sp, #0x8]
10285c250:	ldp	x2, x3, [sp, #0x18]
10285c254:	ldp	x4, x5, [sp, #0x28]
10285c258:	ldp	x6, x7, [sp, #0x38]
10285c25c:	ldp	x8, x9, [sp, #0x48]
10285c260:	b	0x10285bfc0
10285c264:	udf	#0x0
10285c268:	udf	#0x0
10285c26c:	udf	#0x0

# ====== 0x10285c270  google3/third_party/jetski/enterprise/enterprise.rewriteTaskServiceUnaryInterceptor.func1 ======
10285c270:	ldr	x16, [x28, #0x10]
10285c274:	sub	x17, sp, #0x70
10285c278:	cmp	x17, x16
10285c27c:	b.ls	0x10285c4c4
10285c280:	str	x30, [sp, #-0xf0]!
10285c284:	stur	x29, [sp, #-0x8]
10285c288:	sub	x29, sp, #0x8
10285c28c:	stp	x8, x9, [sp, #0x138]
10285c290:	stp	x2, x3, [sp, #0x108]
10285c294:	stp	x11, x12, [sp, #0x150]
10285c298:	str	x10, [sp, #0x148]
10285c29c:	str	x7, [sp, #0x130]
10285c2a0:	stp	x0, x1, [sp, #0xf8]
10285c2a4:	stp	x4, x5, [sp, #0x118]
10285c2a8:	str	x6, [sp, #0x128]
10285c2ac:	ldr	x13, [x9]
10285c2b0:	mov	x26, x9
10285c2b4:	mov	x9, x10
10285c2b8:	mov	x10, x11
10285c2bc:	mov	x11, x12
10285c2c0:	blr	x13
10285c2c4:	cbz	x0, 0x10285c3f8
10285c2c8:	str	x1, [sp, #0x90]
10285c2cc:	str	x0, [sp, #0x70]
10285c2d0:	bl	0x1006645a0
10285c2d4:	tbz	w1, #0x0, 0x10285c3e4
10285c2d8:	cbz	x0, 0x10285c2ec
10285c2dc:	ldr	x3, [x0]
10285c2e0:	cbz	x3, 0x10285c2ec
10285c2e4:	ldrsw	x3, [x3, #0x8]
10285c2e8:	b	0x10285c2f0
10285c2ec:	mov	x3, xzr
10285c2f0:	cmp	w3, #0xc
10285c2f4:	b.ne	0x10285c3e4
10285c2f8:	nop
10285c2fc:	ldr	x3, [sp, #0x110]
10285c300:	cmp	x3, #0x2d
10285c304:	b.lt	0x10285c40c
10285c308:	adrp	x0, 3232 ; 0x1034fc000
10285c30c:	add	x0, x0, #0xb3e
10285c310:	ldr	x1, [sp, #0x108]
10285c314:	mov	x2, #0x2d
10285c318:	bl	0x10000c320
10285c31c:	tbz	w0, #0x0, 0x10285c40c
10285c320:	ldr	x5, [sp, #0x110]
10285c324:	sub	x4, x5, #0x2d
10285c328:	str	x4, [sp, #0x68]
10285c32c:	neg	x5, x4
10285c330:	asr	x5, x5, #63
10285c334:	mov	x6, #0x2d
10285c338:	and	x5, x5, x6
10285c33c:	ldr	x6, [sp, #0x108]
10285c340:	add	x3, x6, x5
10285c344:	str	x3, [sp, #0x88]
10285c348:	nop
10285c34c:	add	x5, sp, #0xa8
10285c350:	stp	xzr, xzr, [x5]
10285c354:	stp	xzr, xzr, [x5, #0x10]
10285c358:	stp	xzr, xzr, [x5, #0x20]
10285c35c:	stp	xzr, xzr, [x5, #0x30]
10285c360:	mov	x0, xzr
10285c364:	adrp	x1, 2994 ; 0x10340e000
10285c368:	add	x1, x1, #0x69f
10285c36c:	mov	x2, #0x14
10285c370:	bl	0x10006bdb0
10285c374:	stp	x0, x1, [sp, #0xa8]
10285c378:	mov	x0, xzr
10285c37c:	adrp	x1, 3264 ; 0x10351c000
10285c380:	add	x1, x1, #0x3a2
10285c384:	mov	x2, #0x34
10285c388:	ldr	x3, [sp, #0x88]
10285c38c:	ldr	x4, [sp, #0x68]
10285c390:	bl	0x10006bdb0
10285c394:	stp	x0, x1, [sp, #0xb8]
10285c398:	mov	x0, xzr
10285c39c:	adrp	x1, 3010 ; 0x10341e000
10285c3a0:	add	x1, x1, #0xd7b
10285c3a4:	mov	x2, #0x15
10285c3a8:	ldr	x3, [sp, #0x88]
10285c3ac:	ldr	x4, [sp, #0x68]
10285c3b0:	bl	0x10006bdb0
10285c3b4:	stp	x0, x1, [sp, #0xc8]
10285c3b8:	mov	x0, xzr
10285c3bc:	adrp	x1, 3271 ; 0x103523000
10285c3c0:	add	x1, x1, #0xfea
10285c3c4:	mov	x2, #0x36
10285c3c8:	ldr	x3, [sp, #0x88]
10285c3cc:	ldr	x4, [sp, #0x68]
10285c3d0:	bl	0x10006bdb0
10285c3d4:	stp	x0, x1, [sp, #0xd8]
10285c3d8:	add	x5, sp, #0xa8
10285c3dc:	mov	x0, xzr
10285c3e0:	b	0x10285c430
10285c3e4:	ldr	x0, [sp, #0x70]
10285c3e8:	ldr	x1, [sp, #0x90]
10285c3ec:	ldur	x29, [sp, #-0x8]
10285c3f0:	ldr	x30, [sp], #0xf0
10285c3f4:	ret
10285c3f8:	mov	x0, xzr
10285c3fc:	mov	x1, xzr
10285c400:	ldur	x29, [sp, #-0x8]
10285c404:	ldr	x30, [sp], #0xf0
10285c408:	ret
10285c40c:	ldr	x0, [sp, #0x70]
10285c410:	ldr	x1, [sp, #0x90]
10285c414:	ldur	x29, [sp, #-0x8]
10285c418:	ldr	x30, [sp], #0xf0
10285c41c:	ret
10285c420:	ldr	x12, [sp, #0xa0]
10285c424:	add	x5, x12, #0x10
10285c428:	ldr	x12, [sp, #0x80]
10285c42c:	add	x0, x12, #0x1
10285c430:	cmp	x0, #0x4
10285c434:	b.ge	0x10285c40c
10285c438:	str	x0, [sp, #0x80]
10285c43c:	str	x5, [sp, #0xa0]
10285c440:	ldp	x2, x3, [x5]
10285c444:	ldr	x26, [sp, #0x140]
10285c448:	ldr	x12, [x26]
10285c44c:	ldp	x0, x1, [sp, #0xf8]
10285c450:	ldp	x4, x5, [sp, #0x118]
10285c454:	ldp	x6, x7, [sp, #0x128]
10285c458:	ldr	x8, [sp, #0x138]
10285c45c:	ldp	x9, x10, [sp, #0x148]
10285c460:	ldr	x11, [sp, #0x158]
10285c464:	blr	x12
10285c468:	cbz	x0, 0x10285c4b0
10285c46c:	str	x1, [sp, #0x98]
10285c470:	str	x0, [sp, #0x78]
10285c474:	bl	0x1006645a0
10285c478:	tbz	w1, #0x0, 0x10285c49c
10285c47c:	cbz	x0, 0x10285c490
10285c480:	ldr	x12, [x0]
10285c484:	cbz	x12, 0x10285c490
10285c488:	ldrsw	x12, [x12, #0x8]
10285c48c:	b	0x10285c494
10285c490:	mov	x12, xzr
10285c494:	cmp	w12, #0xc
10285c498:	b.eq	0x10285c420
10285c49c:	ldr	x0, [sp, #0x78]
10285c4a0:	ldr	x1, [sp, #0x98]
10285c4a4:	ldur	x29, [sp, #-0x8]
10285c4a8:	ldr	x30, [sp], #0xf0
10285c4ac:	ret
10285c4b0:	mov	x0, xzr
10285c4b4:	mov	x1, xzr
10285c4b8:	ldur	x29, [sp, #-0x8]
10285c4bc:	ldr	x30, [sp], #0xf0
10285c4c0:	ret
10285c4c4:	stp	x0, x1, [sp, #0x8]
10285c4c8:	stp	x2, x3, [sp, #0x18]
10285c4cc:	stp	x4, x5, [sp, #0x28]
10285c4d0:	stp	x6, x7, [sp, #0x38]
10285c4d4:	stp	x8, x9, [sp, #0x48]
10285c4d8:	stp	x10, x11, [sp, #0x58]
10285c4dc:	str	x12, [sp, #0x68]
10285c4e0:	mov	x3, x30
10285c4e4:	bl	0x10008fe50
10285c4e8:	ldp	x0, x1, [sp, #0x8]
10285c4ec:	ldp	x2, x3, [sp, #0x18]
10285c4f0:	ldp	x4, x5, [sp, #0x28]
10285c4f4:	ldp	x6, x7, [sp, #0x38]
10285c4f8:	ldp	x8, x9, [sp, #0x48]
10285c4fc:	ldp	x10, x11, [sp, #0x58]
10285c500:	ldr	x12, [sp, #0x68]
10285c504:	b	0x10285c270
10285c508:	udf	#0x0
10285c50c:	udf	#0x0

# ====== 0x10285c510  google3/third_party/jetski/enterprise/enterprise.(*Config).WithDefaults ======
10285c510:	ldr	x16, [x28, #0x10]
10285c514:	sub	x17, sp, #0x30
10285c518:	cmp	x17, x16
10285c51c:	b.ls	0x10285c604
10285c520:	str	x30, [sp, #-0xb0]!
10285c524:	stur	x29, [sp, #-0x8]
10285c528:	sub	x29, sp, #0x8
10285c52c:	add	x1, sp, #0xb8
10285c530:	stp	xzr, xzr, [x1]
10285c534:	stp	xzr, xzr, [x1, #0x10]
10285c538:	stp	xzr, xzr, [x1, #0x20]
10285c53c:	stp	xzr, xzr, [x1, #0x30]
10285c540:	stp	xzr, xzr, [x1, #0x40]
10285c544:	stp	xzr, xzr, [x1, #0x50]
10285c548:	stp	xzr, xzr, [x1, #0x60]
10285c54c:	stp	xzr, xzr, [x1, #0x70]
10285c550:	stp	xzr, xzr, [x1, #0x80]
10285c554:	str	xzr, [x1, #0x90]
10285c558:	cbz	x0, 0x10285c5fc
10285c55c:	ldr	x2, [x0, #0x18]
10285c560:	add	x3, sp, #0x10
10285c564:	ldp	q16, q17, [x0]
10285c568:	stp	q16, q17, [x3]
10285c56c:	ldp	q16, q17, [x0, #0x20]
10285c570:	stp	q16, q17, [x3, #0x20]
10285c574:	ldp	q16, q17, [x0, #0x40]
10285c578:	stp	q16, q17, [x3, #0x40]
10285c57c:	ldp	q16, q17, [x0, #0x60]
10285c580:	stp	q16, q17, [x3, #0x60]
10285c584:	ldr	q16, [x0, #0x80]
10285c588:	str	q16, [x3, #0x80]
10285c58c:	ldr	x25, [x0, #0x90]
10285c590:	str	x25, [x3, #0x90]
10285c594:	cbnz	x2, 0x10285c5a8
10285c598:	adrp	x0, 2701 ; 0x1032e9000
10285c59c:	add	x0, x0, #0x246
10285c5a0:	orr	x2, xzr, #0x6
10285c5a4:	stp	x0, x2, [sp, #0x20]
10285c5a8:	ldr	x0, [sp, #0x58]
10285c5ac:	cbnz	x0, 0x10285c5c0
10285c5b0:	adrp	x0, 2677 ; 0x1032d1000
10285c5b4:	add	x0, x0, #0xec3
10285c5b8:	orr	x2, xzr, #0x4
10285c5bc:	stp	x0, x2, [sp, #0x50]
10285c5c0:	ldp	q16, q17, [x3]
10285c5c4:	stp	q16, q17, [x1]
10285c5c8:	ldp	q16, q17, [x3, #0x20]
10285c5cc:	stp	q16, q17, [x1, #0x20]
10285c5d0:	ldp	q16, q17, [x3, #0x40]
10285c5d4:	stp	q16, q17, [x1, #0x40]
10285c5d8:	ldp	q16, q17, [x3, #0x60]
10285c5dc:	stp	q16, q17, [x1, #0x60]
10285c5e0:	ldr	q16, [x3, #0x80]
10285c5e4:	str	q16, [x1, #0x80]
10285c5e8:	ldr	x25, [x3, #0x90]
10285c5ec:	str	x25, [x1, #0x90]
10285c5f0:	ldur	x29, [sp, #-0x8]
10285c5f4:	ldr	x30, [sp], #0xb0
10285c5f8:	ret
10285c5fc:	bl	0x10001bac0
10285c600:	nop
10285c604:	str	x0, [sp, #0xa0]
10285c608:	mov	x3, x30
10285c60c:	bl	0x10008fe50
10285c610:	ldr	x0, [sp, #0xa0]
10285c614:	b	0x10285c510
10285c618:	udf	#0x0
10285c61c:	udf	#0x0

# ====== 0x10285c620  google3/third_party/jetski/enterprise/enterprise.(*codeAssistTokenSource).Token ======
10285c620:	ldr	x16, [x28, #0x10]
10285c624:	cmp	sp, x16
10285c628:	b.ls	0x10285c658
10285c62c:	str	x30, [sp, #-0x20]!
10285c630:	stur	x29, [sp, #-0x8]
10285c634:	sub	x29, sp, #0x8
10285c638:	cbz	x0, 0x10285c650
10285c63c:	ldr	x0, [x0]
10285c640:	bl	0x10284a7e0
10285c644:	ldur	x29, [sp, #-0x8]
10285c648:	ldr	x30, [sp], #0x20
10285c64c:	ret
10285c650:	bl	0x10001bac0
10285c654:	nop
10285c658:	str	x0, [sp, #0x8]
10285c65c:	mov	x3, x30
10285c660:	bl	0x10008fe50
10285c664:	ldr	x0, [sp, #0x8]
10285c668:	b	0x10285c620
10285c66c:	udf	#0x0

# ====== 0x10285c6c0  google3/third_party/jetski/enterprise/enterprise.(*session).cascadeConfig-fm ======
10285c6c0:	ldr	x16, [x28, #0x10]
10285c6c4:	cmp	sp, x16
10285c6c8:	b.ls	0x10285c6ec
10285c6cc:	str	x30, [sp, #-0x20]!
10285c6d0:	stur	x29, [sp, #-0x8]
10285c6d4:	sub	x29, sp, #0x8
10285c6d8:	ldr	x0, [x26, #0x8]
10285c6dc:	bl	0x102857cb0
10285c6e0:	ldur	x29, [sp, #-0x8]
10285c6e4:	ldr	x30, [sp], #0x20
10285c6e8:	ret
10285c6ec:	mov	x3, x30
10285c6f0:	bl	0x10008fdd0
10285c6f4:	b	0x10285c6c0
10285c6f8:	udf	#0x0
10285c6fc:	udf	#0x0

# ====== 0x10285c700  google3/third_party/jetski/enterprise/enterprise.(*session).newStep-fm ======
10285c700:	ldr	x16, [x28, #0x10]
10285c704:	cmp	sp, x16
10285c708:	b.ls	0x10285c7c0
10285c70c:	str	x30, [sp, #-0x60]!
10285c710:	stur	x29, [sp, #-0x8]
10285c714:	sub	x29, sp, #0x8
10285c718:	ldr	x0, [x26, #0x8]
10285c71c:	str	x0, [sp, #0x40]
10285c720:	bl	0x10096bf60
10285c724:	str	x0, [sp, #0x48]
10285c728:	str	x1, [sp, #0x38]
10285c72c:	orr	x0, xzr, #0x18
10285c730:	adrp	x1, 24398 ; 0x1087aa000
10285c734:	add	x1, x1, #0x70
10285c738:	orr	x2, xzr, #0x1
10285c73c:	bl	0x100022040
10285c740:	adrp	x27, 39510 ; 0x10c2b2000
10285c744:	ldr	w1, [x27, #0x360]
10285c748:	cbnz	w1, 0x10285c754
10285c74c:	ldr	x5, [sp, #0x40]
10285c750:	b	0x10285c760
10285c754:	bl	0x100091dd0
10285c758:	ldr	x5, [sp, #0x40]
10285c75c:	str	x5, [x25]
10285c760:	str	x0, [sp, #0x50]
10285c764:	str	x5, [x0]
10285c768:	mov	x0, xzr
10285c76c:	adrp	x1, 2701 ; 0x1032e9000
10285c770:	add	x1, x1, #0xe88
10285c774:	orr	x2, xzr, #0x6
10285c778:	ldr	x3, [sp, #0x48]
10285c77c:	ldr	x4, [sp, #0x38]
10285c780:	bl	0x10006bdb0
10285c784:	ldr	x5, [sp, #0x50]
10285c788:	str	x1, [x5, #0x10]
10285c78c:	adrp	x27, 39510 ; 0x10c2b2000
10285c790:	ldr	w6, [x27, #0x360]
10285c794:	cbz	w6, 0x10285c7a4
10285c798:	ldr	x2, [x5, #0x8]
10285c79c:	bl	0x100091de0
10285c7a0:	stp	x0, x2, [x25]
10285c7a4:	str	x0, [x5, #0x8]
10285c7a8:	adrp	x0, 26418 ; 0x108f8e000
10285c7ac:	add	x0, x0, #0x2f8
10285c7b0:	mov	x1, x5
10285c7b4:	ldur	x29, [sp, #-0x8]
10285c7b8:	ldr	x30, [sp], #0x60
10285c7bc:	ret
10285c7c0:	mov	x3, x30
10285c7c4:	bl	0x10008fdd0
10285c7c8:	b	0x10285c700
10285c7cc:	udf	#0x0

# ====== 0x10285c7d0  google3/third_party/jetski/enterprise/enterprise.(*session).sendBatch-fm ======
10285c7d0:	ldr	x16, [x28, #0x10]
10285c7d4:	cmp	sp, x16
10285c7d8:	b.ls	0x10285c804
10285c7dc:	str	x30, [sp, #-0x20]!
10285c7e0:	stur	x29, [sp, #-0x8]
10285c7e4:	sub	x29, sp, #0x8
10285c7e8:	ldr	x2, [x26, #0x8]
10285c7ec:	mov	x1, x0
10285c7f0:	mov	x0, x2
10285c7f4:	bl	0x102857ef0
10285c7f8:	ldur	x29, [sp, #-0x8]
10285c7fc:	ldr	x30, [sp], #0x20
10285c800:	ret
10285c804:	str	x0, [sp, #0x8]
10285c808:	mov	x3, x30
10285c80c:	bl	0x10008fdd0
10285c810:	ldr	x0, [sp, #0x8]
10285c814:	b	0x10285c7d0
10285c818:	udf	#0x0
10285c81c:	udf	#0x0
