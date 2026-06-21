	.arch armv8-a
	.file	"bidiagonalization.cpp"
	.text
	.align	2
	.p2align 4,,11
	.type	_ZL26subtract_scaled_contiguousPdPKddi, %function
_ZL26subtract_scaled_contiguousPdPKddi:
.LFB8293:
	.cfi_startproc
	dup	v3.2d, v0.d[0]
	cmp	w2, 1
	ble	.L8
	sub	w6, w2, #2
	add	x5, x0, 16
	mov	x3, x0
	mov	x4, x1
	lsr	w6, w6, 1
	add	x5, x5, x6, uxtw 4
	.p2align 3,,7
.L4:
	ldr	q2, [x4], 16
	ldr	q1, [x3]
	fmls	v1.2d, v3.2d, v2.2d
	str	q1, [x3], 16
	cmp	x3, x5
	bne	.L4
	add	w6, w6, 1
	lsl	w6, w6, 1
.L5:
	cmp	w6, w2
	bge	.L1
	sxtw	x6, w6
	ldr	d2, [x1, x6, lsl 3]
	ldr	d1, [x0, x6, lsl 3]
	fmsub	d0, d0, d2, d1
	str	d0, [x0, x6, lsl 3]
.L1:
	ret
	.p2align 2,,3
.L8:
	mov	w6, 0
	b	.L5
	.cfi_endproc
.LFE8293:
	.size	_ZL26subtract_scaled_contiguousPdPKddi, .-_ZL26subtract_scaled_contiguousPdPKddi
	.align	2
	.p2align 4,,11
	.type	_ZL22dot_product_contiguousPKdS0_i, %function
_ZL22dot_product_contiguousPKdS0_i:
.LFB8291:
	.cfi_startproc
	cmp	w2, 1
	ble	.L14
	sub	w3, w2, #2
	add	x6, x0, 16
	movi	v1.2d, 0
	mov	x4, x0
	lsr	w3, w3, 1
	mov	x5, x1
	add	x6, x6, x3, uxtw 4
	.p2align 3,,7
.L11:
	ldr	q0, [x4], 16
	ldr	q2, [x5], 16
	fmla	v1.2d, v2.2d, v0.2d
	cmp	x4, x6
	bne	.L11
	dup	d0, v1.d[1]
	add	w3, w3, 1
	lsl	w3, w3, 1
.L10:
	fadd	d0, d0, d1
	cmp	w2, w3
	ble	.L9
	sxtw	x3, w3
	.p2align 3,,7
.L13:
	ldr	d2, [x0, x3, lsl 3]
	ldr	d1, [x1, x3, lsl 3]
	add	x3, x3, 1
	fmadd	d0, d2, d1, d0
	cmp	w2, w3
	bgt	.L13
.L9:
	ret
	.p2align 2,,3
.L14:
	movi	d1, #0
	mov	w3, 0
	fmov	d0, d1
	b	.L10
	.cfi_endproc
.LFE8291:
	.size	_ZL22dot_product_contiguousPKdS0_i, .-_ZL22dot_product_contiguousPKdS0_i
	.section	.text._ZNSt12_Vector_baseIdSaIdEED2Ev,"axG",@progbits,_ZNSt12_Vector_baseIdSaIdEED5Ev,comdat
	.align	2
	.p2align 4,,11
	.weak	_ZNSt12_Vector_baseIdSaIdEED2Ev
	.type	_ZNSt12_Vector_baseIdSaIdEED2Ev, %function
_ZNSt12_Vector_baseIdSaIdEED2Ev:
.LFB8630:
	.cfi_startproc
	mov	x2, x0
	ldr	x0, [x0]
	cbz	x0, .L17
	ldr	x1, [x2, 16]
	sub	x1, x1, x0
	b	_ZdlPvm
	.p2align 2,,3
.L17:
	ret
	.cfi_endproc
.LFE8630:
	.size	_ZNSt12_Vector_baseIdSaIdEED2Ev, .-_ZNSt12_Vector_baseIdSaIdEED2Ev
	.weak	_ZNSt12_Vector_baseIdSaIdEED1Ev
	.set	_ZNSt12_Vector_baseIdSaIdEED1Ev,_ZNSt12_Vector_baseIdSaIdEED2Ev
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align	3
.LC0:
	.string	"to_bidiagonal: requires m >= n"
	.align	3
.LC1:
	.string	"cannot create std::vector larger than max_size()"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z13to_bidiagonalRK6MatrixRS_S2_
	.type	_Z13to_bidiagonalRK6MatrixRS_S2_, %function
_Z13to_bidiagonalRK6MatrixRS_S2_:
.LFB8294:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA8294
	stp	x29, x30, [sp, -320]!
	.cfi_def_cfa_offset 320
	.cfi_offset 29, -320
	.cfi_offset 30, -312
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x27, x28, [sp, 80]
	.cfi_offset 19, -304
	.cfi_offset 20, -296
	.cfi_offset 27, -240
	.cfi_offset 28, -232
	ldp	w19, w28, [x0]
	stp	d8, d9, [sp, 96]
	str	d10, [sp, 112]
	stp	x2, x1, [sp, 152]
	cmp	w28, w19
	.cfi_offset 72, -224
	.cfi_offset 73, -216
	.cfi_offset 74, -208
	bgt	.L197
	mov	x20, x0
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -280
	.cfi_offset 21, -288
	ldp	x0, x21, [x0, 8]
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -248
	.cfi_offset 25, -256
	add	x25, x8, 8
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -264
	.cfi_offset 23, -272
	mov	x24, x8
	stp	w19, w28, [x8]
	str	xzr, [x8, 8]
	subs	x21, x21, x0
	stp	xzr, xzr, [x25, 8]
	beq	.L134
	mov	x0, 9223372036854775800
	cmp	x21, x0
	bhi	.L198
	mov	x0, x21
.LEHB0:
	bl	_Znwm
.LEHE0:
	mov	x3, x0
.L21:
	str	x3, [x24, 8]
	add	x21, x3, x21
	stp	x3, x21, [x25, 8]
	ldp	x1, x0, [x20, 8]
	sub	x20, x0, x1
	cmp	x1, x0
	beq	.L24
	mov	x0, x3
	mov	x2, x20
	bl	memmove
	mov	x3, x0
.L24:
	mul	w0, w19, w19
	add	x3, x3, x20
	str	x3, [x25, 8]
	cbz	w0, .L135
	sbfiz	x20, x0, 3, 32
	mov	x0, x20
.LEHB1:
	bl	_Znwm
	mov	x2, x20
	mov	x21, x0
	add	x20, x0, x20
	mov	w1, 0
	bl	memset
.L25:
	ldr	x2, [sp, 160]
	add	x1, x2, 8
	mov	x3, x1
	str	x3, [sp, 216]
	ldr	x0, [x2, 8]
	ldr	x1, [x1, 16]
	stp	w19, w19, [x2]
	str	x21, [x2, 8]
	stp	x20, x20, [x3, 8]
	cbz	x0, .L26
	sub	x1, x1, x0
	bl	_ZdlPvm
.L26:
	cmp	w19, 0
	ble	.L30
	ldr	x0, [sp, 160]
	mov	w1, 0
	fmov	d0, 1.0e+0
	ldrsw	x2, [x0, 4]
	ldr	x0, [x0, 8]
	add	x2, x2, 1
	lsl	x2, x2, 3
	.p2align 3,,7
.L31:
	add	w1, w1, 1
	str	d0, [x0]
	add	x0, x0, x2
	cmp	w1, w19
	bne	.L31
.L30:
	mul	w0, w28, w28
	mov	x21, 0
	mov	x20, 0
	cbz	w0, .L29
	sbfiz	x20, x0, 3, 32
	mov	x0, x20
	bl	_Znwm
	mov	x2, x20
	mov	x21, x0
	add	x20, x0, x20
	mov	w1, 0
	bl	memset
.L29:
	ldr	x2, [sp, 152]
	add	x1, x2, 8
	mov	x3, x1
	str	x3, [sp, 192]
	ldr	x0, [x2, 8]
	ldr	x1, [x1, 16]
	stp	w28, w28, [x2]
	str	x21, [x2, 8]
	stp	x20, x20, [x3, 8]
	cbz	x0, .L32
	sub	x1, x1, x0
	bl	_ZdlPvm
.L32:
	cmp	w28, 0
	ble	.L19
	ldr	x0, [sp, 152]
	mov	w1, 0
	fmov	d0, 1.0e+0
	ldrsw	x2, [x0, 4]
	ldr	x0, [x0, 8]
	add	x2, x2, 1
	lsl	x2, x2, 3
	.p2align 3,,7
.L35:
	add	w1, w1, 1
	str	d0, [x0]
	add	x0, x0, x2
	cmp	w1, w28
	bne	.L35
	sxtw	x0, w19
	mov	x1, x0
	str	x1, [sp, 168]
	mov	x0, 1152921504606846975
	cmp	x1, x0
	bhi	.L127
	ldr	x27, [sp, 168]
	mov	w20, w19
	mov	x22, 0
	mov	w23, 0
	lsl	x0, x27, 3
	str	x0, [sp, 208]
	sbfiz	x0, x28, 3, 32
	str	x0, [sp, 200]
	adrp	x0, .LC2
	ldr	d9, [x0, #:lo12:.LC2]
	sub	w0, w19, #1
	str	w0, [sp, 148]
	adrp	x0, .LC3
	ldr	d10, [x0, #:lo12:.LC3]
	sub	w0, w28, #2
	str	w0, [sp, 144]
	.p2align 3,,7
.L36:
	lsl	x26, x27, 3
	str	x26, [sp, 136]
	stp	xzr, xzr, [sp, 224]
	str	xzr, [sp, 240]
	cbz	x27, .L37
	mov	x0, x26
	bl	_Znwm
.LEHE1:
	mov	x2, x26
	add	x26, x0, x26
	str	x0, [sp, 224]
	mov	x21, x0
	str	x26, [sp, 240]
	cmp	x26, x0
	beq	.L38
	mov	w1, 0
	bl	memset
	str	x26, [sp, 232]
	cmp	w20, 0
	ble	.L39
.L40:
	ldr	w1, [x24, 4]
	mov	x0, 0
	ldr	x3, [x25]
	sbfiz	x2, x1, 3, 32
	mul	w1, w1, w23
	add	x1, x22, x1, sxtw
	add	x1, x3, x1, lsl 3
	.p2align 3,,7
.L43:
	ldr	d0, [x1]
	add	x1, x1, x2
	str	d0, [x21, x0, lsl 3]
	add	x0, x0, 1
	cmp	w20, w0
	bgt	.L43
	cmp	x26, x21
	beq	.L142
.L39:
	movi	d8, #0
	mov	x0, x21
	.p2align 3,,7
.L44:
	ldr	d1, [x0], 8
	fmadd	d8, d1, d1, d8
	cmp	x26, x0
	bne	.L44
	fcmp	d8, #0.0
	bpl	.L41
	fmov	d0, d8
	bl	sqrt
	fmov	d8, d0
	b	.L47
	.p2align 2,,3
.L37:
	mov	x21, 0
	mov	x26, 0
	str	xzr, [sp, 224]
	str	xzr, [sp, 240]
.L38:
	str	x26, [sp, 232]
	cmp	w20, 0
	bgt	.L40
.L142:
	movi	d8, #0
	.p2align 3,,7
.L41:
	fsqrt	d8, d8
.L47:
	fcmpe	d8, d9
	bgt	.L151
.L48:
	add	w21, w23, 1
	cmp	w21, w19
	bge	.L79
	ldr	w0, [x24, 4]
	mov	w1, w21
	ldr	x3, [x25]
	sbfiz	x2, x0, 3, 32
	mul	w0, w21, w0
	add	x0, x22, x0, sxtw
	add	x0, x3, x0, lsl 3
	.p2align 3,,7
.L80:
	add	w1, w1, 1
	str	xzr, [x0]
	add	x0, x0, x2
	cmp	w1, w19
	bne	.L80
.L79:
	ldr	w0, [sp, 144]
	cmp	w0, w23
	bgt	.L199
.L78:
	ldr	x0, [sp, 224]
	cbz	x0, .L118
	ldr	x1, [sp, 240]
	sub	x1, x1, x0
	bl	_ZdlPvm
.L118:
	cmp	w21, w28
	beq	.L19
	sub	x27, x27, #1
	add	x22, x22, 1
	sub	w20, w20, #1
	mov	x0, 1152921504606846975
	cmp	x27, x0
	bhi	.L127
	mov	w23, w21
	b	.L36
	.p2align 2,,3
.L151:
	ldr	w0, [sp, 148]
	cmp	w0, w23
	ble	.L48
	ldp	x1, x0, [sp, 224]
	fneg	d0, d8
	ldr	d1, [x1]
	sub	x21, x0, x1
	stp	xzr, xzr, [sp, 272]
	mov	x26, x21
	fcmpe	d1, #0.0
	str	xzr, [sp, 288]
	fcsel	d8, d8, d0, ge
	cbz	x21, .L51
	mov	x0, 9223372036854775800
	cmp	x21, x0
	bhi	.L200
	mov	x0, x21
.LEHB2:
	bl	_Znwm
	mov	x3, x0
	add	x21, x0, x21
	ldp	x1, x0, [sp, 224]
	stp	x3, x3, [sp, 272]
	str	x21, [sp, 288]
	sub	x2, x0, x1
	cmp	x0, x1
	bne	.L131
.L53:
	ldr	d0, [x3]
	add	x2, x3, x2
	str	x2, [sp, 280]
	fadd	d0, d8, d0
	str	d0, [x3]
	cmp	x3, x2
	beq	.L54
	movi	d1, #0
	add	x1, x3, 8
	b	.L56
	.p2align 2,,3
.L201:
	ldr	d0, [x1], 8
.L56:
	fmadd	d1, d0, d0, d1
	cmp	x2, x1
	bne	.L201
	fcmpe	d1, d10
	bgt	.L152
.L54:
	mov	x1, x26
	mov	x0, x3
	bl	_ZdlPvm
	b	.L48
.L51:
	stp	xzr, xzr, [sp, 272]
	mov	x2, 0
	mov	x3, 0
	str	xzr, [sp, 288]
	cmp	x1, x0
	beq	.L202
.L131:
	mov	x0, x3
	str	x2, [sp, 176]
	bl	memmove
	mov	x3, x0
	ldr	x2, [sp, 176]
	b	.L53
	.p2align 2,,3
.L199:
	sub	w26, w28, w21
	mov	x1, 1152921504606846975
	sxtw	x0, w26
	cmp	x0, x1
	bhi	.L203
	stp	xzr, xzr, [sp, 248]
	lsl	x2, x0, 3
	str	xzr, [sp, 264]
	cbz	x0, .L82
	mov	x0, x2
	str	x2, [sp, 176]
	bl	_Znwm
.LEHE2:
	ldr	x2, [sp, 176]
	str	x0, [sp, 248]
	mov	x4, x0
	add	x3, x0, x2
	str	x3, [sp, 264]
	cmp	x3, x0
	beq	.L83
	mov	w1, 0
	stp	x3, x0, [sp, 176]
	bl	memset
	ldp	x3, x4, [sp, 176]
	str	x3, [sp, 256]
	cmp	w26, 0
	ble	.L84
.L85:
	ldr	w0, [x24, 4]
	mov	x1, 0
	ldr	x2, [x25]
	mul	w0, w23, w0
	add	x0, x22, x0, sxtw
	add	x0, x0, 1
	add	x0, x2, x0, lsl 3
	.p2align 3,,7
.L88:
	ldr	d0, [x0, x1, lsl 3]
	str	d0, [x4, x1, lsl 3]
	add	x1, x1, 1
	cmp	w26, w1
	bgt	.L88
	cmp	x3, x4
	beq	.L140
.L84:
	movi	d0, #0
	mov	x0, x4
	.p2align 3,,7
.L89:
	ldr	d1, [x0], 8
	fmadd	d0, d1, d1, d0
	cmp	x0, x3
	bne	.L89
	fcmp	d0, #0.0
	bpl	.L86
	bl	sqrt
	fmov	d8, d0
	b	.L92
	.p2align 2,,3
.L82:
	movi	d0, #0
	stp	xzr, xzr, [sp, 248]
	str	xzr, [sp, 264]
.L86:
	fsqrt	d8, d0
.L92:
	fcmpe	d8, d9
	bgt	.L153
.L93:
	add	w0, w23, 2
	cmp	w28, w0
	ble	.L117
	ldr	w3, [x24, 4]
	sxtw	x0, w0
	ldr	w1, [sp, 144]
	ldr	x4, [x25]
	sub	w2, w1, w21
	mul	w3, w23, w3
	add	x2, x2, 1
	mov	w1, 0
	lsl	x2, x2, 3
	add	x0, x0, x3, sxtw
	add	x0, x4, x0, lsl 3
	bl	memset
.L117:
	ldr	x0, [sp, 248]
	cbz	x0, .L78
	ldr	x1, [sp, 264]
	sub	x1, x1, x0
	bl	_ZdlPvm
	b	.L78
	.p2align 2,,3
.L19:
	mov	x0, x24
	ldr	d10, [sp, 112]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	.cfi_remember_state
	.cfi_restore 22
	.cfi_restore 21
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	ldp	x27, x28, [sp, 80]
	ldp	d8, d9, [sp, 96]
	ldp	x29, x30, [sp], 320
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 74
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	ret
.L153:
	.cfi_restore_state
	ldp	x1, x0, [sp, 248]
	fneg	d0, d8
	ldr	d1, [x1]
	sub	x2, x0, x1
	stp	x2, x2, [sp, 176]
	fcmpe	d1, #0.0
	stp	xzr, xzr, [sp, 272]
	str	xzr, [sp, 288]
	fcsel	d8, d8, d0, ge
	cbz	x2, .L96
	mov	x0, 9223372036854775800
	cmp	x2, x0
	bhi	.L204
	ldr	x0, [sp, 176]
.LEHB3:
	bl	_Znwm
.LEHE3:
	mov	x3, x0
	stp	x3, x3, [sp, 272]
	ldp	x1, x0, [sp, 248]
	ldr	x2, [sp, 176]
	add	x4, x3, x2
	str	x4, [sp, 288]
	sub	x2, x0, x1
	cmp	x1, x0
	bne	.L129
.L98:
	ldr	d0, [x3]
	add	x2, x3, x2
	str	x2, [sp, 280]
	fadd	d0, d8, d0
	str	d0, [x3]
	cmp	x3, x2
	beq	.L99
	movi	d1, #0
	add	x1, x3, 8
	b	.L101
	.p2align 2,,3
.L205:
	ldr	d0, [x1], 8
.L101:
	fmadd	d1, d0, d0, d1
	cmp	x1, x2
	bne	.L205
	fcmpe	d1, d10
	bgt	.L154
.L99:
	ldr	x1, [sp, 184]
	mov	x0, x3
	bl	_ZdlPvm
	b	.L93
.L96:
	stp	xzr, xzr, [sp, 272]
	mov	x2, 0
	mov	x3, 0
	str	xzr, [sp, 288]
	cmp	x0, x1
	beq	.L206
.L129:
	mov	x0, x3
	str	x2, [sp, 176]
	bl	memmove
	mov	x3, x0
	ldr	x2, [sp, 176]
	b	.L98
.L134:
	mov	x3, 0
	b	.L21
.L135:
	mov	x21, 0
	mov	x20, 0
	b	.L25
.L154:
	fmov	d8, 2.0e+0
	stp	xzr, xzr, [sp, 296]
	fdiv	d8, d8, d1
	str	xzr, [sp, 312]
	cbz	x27, .L103
	ldr	x0, [sp, 136]
.LEHB4:
	bl	_Znwm
.LEHE4:
	ldr	x2, [sp, 136]
	str	x0, [sp, 296]
	add	x3, x0, x2
	str	x3, [sp, 312]
	cmp	x3, x0
	beq	.L104
	mov	w1, 0
	str	x3, [sp, 136]
	bl	memset
	ldr	x3, [sp, 136]
.L104:
	str	x3, [sp, 304]
	cmp	w20, 0
	ble	.L105
	add	x9, x22, 1
	mov	w7, w22
	add	w10, w20, w22
	mov	w8, w22
	mov	w2, w26
	mov	x11, 0
	.p2align 3,,7
.L106:
	ldr	w0, [x24, 4]
	ldr	x3, [x25]
	ldr	x1, [sp, 272]
	mul	w0, w8, w0
	add	w8, w8, 1
	add	x0, x9, x0, sxtw
	add	x0, x3, x0, lsl 3
	bl	_ZL22dot_product_contiguousPKdS0_i
	ldr	x1, [sp, 296]
	str	d0, [x1, x11]
	add	x11, x11, 8
	cmp	w8, w10
	bne	.L106
	mov	x8, 0
	b	.L107
	.p2align 2,,3
.L207:
	ldr	x1, [sp, 296]
.L107:
	ldr	w0, [x24, 4]
	ldr	d0, [x1, x8]
	add	x8, x8, 8
	ldr	x3, [x25]
	mul	w0, w7, w0
	fmul	d0, d8, d0
	ldr	x1, [sp, 272]
	add	w7, w7, 1
	add	x0, x9, x0, sxtw
	add	x0, x3, x0, lsl 3
	bl	_ZL26subtract_scaled_contiguousPdPKddi
	cmp	w10, w7
	bne	.L207
	mov	w26, w2
.L105:
	ldr	x0, [sp, 200]
.LEHB5:
	bl	_Znwm
.LEHE5:
	ldr	x2, [sp, 200]
	mov	w1, 0
	str	x0, [sp, 136]
	add	x4, x0, x2
	str	x4, [sp, 176]
	bl	memset
	ldr	x9, [sp, 136]
	add	x8, x22, 1
	ldr	x10, [sp, 152]
	mov	w2, w26
	ldr	x11, [sp, 192]
	mov	x7, 0
	.p2align 3,,7
.L110:
	ldr	w0, [x10, 4]
	ldr	x3, [x11]
	ldr	x1, [sp, 272]
	mul	w0, w0, w7
	add	x0, x8, x0, sxtw
	add	x0, x3, x0, lsl 3
	bl	_ZL22dot_product_contiguousPKdS0_i
	str	d0, [x9, x7, lsl 3]
	add	x7, x7, 1
	cmp	w28, w7
	bgt	.L110
	ldr	x9, [sp, 136]
	mov	x7, 0
	ldr	x10, [sp, 152]
	ldr	x11, [sp, 192]
	.p2align 3,,7
.L111:
	ldr	w0, [x10, 4]
	ldr	d0, [x9, x7, lsl 3]
	ldr	x3, [x11]
	mul	w0, w0, w7
	fmul	d0, d8, d0
	ldr	x1, [sp, 272]
	add	x7, x7, 1
	add	x0, x8, x0, sxtw
	add	x0, x3, x0, lsl 3
	bl	_ZL26subtract_scaled_contiguousPdPKddi
	cmp	w28, w7
	bgt	.L111
	ldr	x0, [sp, 136]
	ldr	x1, [sp, 176]
	sub	x1, x1, x0
	bl	_ZdlPvm
	ldr	x0, [sp, 296]
	cbz	x0, .L112
	ldr	x1, [sp, 312]
	sub	x1, x1, x0
	bl	_ZdlPvm
.L112:
	ldr	x3, [sp, 272]
	cbz	x3, .L93
	ldr	x0, [sp, 288]
	sub	x0, x0, x3
	str	x0, [sp, 184]
	b	.L99
	.p2align 2,,3
.L152:
	sub	w21, w28, w23
	fmov	d8, 2.0e+0
	mov	w26, w23
	mov	x1, 1152921504606846975
	fdiv	d8, d8, d1
	sxtw	x0, w21
	cmp	x0, x1
	bhi	.L208
	stp	xzr, xzr, [sp, 296]
	lsl	x2, x0, 3
	str	xzr, [sp, 312]
	cbz	x0, .L59
	mov	x0, x2
	str	x2, [sp, 176]
.LEHB6:
	bl	_Znwm
.LEHE6:
	ldr	x2, [sp, 176]
	str	x0, [sp, 296]
	add	x3, x0, x2
	str	x3, [sp, 312]
	cmp	x3, x0
	beq	.L60
	mov	w1, 0
	str	x3, [sp, 176]
	bl	memset
	ldr	x3, [sp, 176]
.L60:
	str	x3, [sp, 304]
	cmp	w20, 0
	ble	.L61
	ldr	w0, [sp, 144]
	add	w7, w23, w20
	ldr	w6, [x24, 4]
	mov	w8, w23
	sub	w4, w0, w23
	mov	x10, 0
	and	w4, w4, -2
	ldr	x0, [x25]
	add	w4, w4, 2
	ldr	x9, [sp, 272]
	ldr	x11, [sp, 296]
	.p2align 3,,7
.L66:
	mul	w5, w8, w6
	ldr	d3, [x9, x10]
	mov	x1, x11
	mov	w2, 0
	add	x5, x22, x5, sxtw
	dup	v2.2d, v3.d[0]
	add	x5, x0, x5, lsl 3
	mov	x3, x5
	cmp	w21, 1
	ble	.L65
	.p2align 3,,7
.L64:
	ldr	q1, [x3], 16
	add	w2, w2, 2
	ldr	q0, [x1]
	fmla	v0.2d, v2.2d, v1.2d
	str	q0, [x1], 16
	cmp	w2, w4
	bne	.L64
	ldr	w6, [x24, 4]
	ldr	x0, [x25]
	ldr	x9, [sp, 272]
	ldr	x1, [sp, 296]
.L65:
	cmp	w2, w21
	bge	.L63
	sxtw	x2, w2
	ldr	d1, [x5, x2, lsl 3]
	ldr	d0, [x11, x2, lsl 3]
	fmadd	d0, d3, d1, d0
	str	d0, [x11, x2, lsl 3]
.L63:
	add	w8, w8, 1
	add	x10, x10, 8
	cmp	w7, w8
	beq	.L209
	mov	x11, x1
	b	.L66
.L103:
	mov	x3, 0
	str	xzr, [sp, 296]
	str	xzr, [sp, 312]
	b	.L104
.L59:
	mov	x3, 0
	str	xzr, [sp, 296]
	str	xzr, [sp, 312]
	b	.L60
.L202:
	ldr	d0, [x21]
	str	xzr, [sp, 280]
	fadd	d0, d0, d8
	str	d0, [x21]
	b	.L54
.L209:
	mov	w2, w21
	mov	w3, w6
	mov	x8, 0
	b	.L67
	.p2align 2,,3
.L210:
	ldr	w3, [x24, 4]
	ldr	x0, [x25]
	ldr	x9, [sp, 272]
	ldr	x1, [sp, 296]
.L67:
	mul	w3, w26, w3
	ldr	d0, [x9, x8]
	add	w26, w26, 1
	add	x8, x8, 8
	add	x3, x22, x3, sxtw
	fmul	d0, d8, d0
	add	x0, x0, x3, lsl 3
	bl	_ZL26subtract_scaled_contiguousPdPKddi
	cmp	w7, w26
	bne	.L210
.L61:
	ldr	x0, [sp, 168]
	cbz	x0, .L68
	ldr	x26, [sp, 208]
	mov	x0, x26
.LEHB7:
	bl	_Znwm
.LEHE7:
	add	x1, x0, x26
	mov	x21, x0
	cmp	x0, x1
	beq	.L72
	ldr	x2, [sp, 208]
	mov	w1, 0
	bl	memset
.L72:
	cmp	w19, 0
	ble	.L70
	ldr	x8, [sp, 160]
	mov	w2, w20
	ldr	x9, [sp, 216]
	mov	x7, 0
	.p2align 3,,7
.L71:
	ldr	w0, [x8, 4]
	ldr	x3, [x9]
	ldr	x1, [sp, 272]
	mul	w0, w0, w7
	add	x0, x22, x0, sxtw
	add	x0, x3, x0, lsl 3
	bl	_ZL22dot_product_contiguousPKdS0_i
	str	d0, [x21, x7, lsl 3]
	add	x7, x7, 1
	cmp	w19, w7
	bgt	.L71
	ldr	x8, [sp, 160]
	mov	x7, 0
	ldr	x9, [sp, 216]
	.p2align 3,,7
.L73:
	ldr	w0, [x8, 4]
	ldr	d0, [x21, x7, lsl 3]
	ldr	x3, [x9]
	mul	w0, w0, w7
	fmul	d0, d8, d0
	ldr	x1, [sp, 272]
	add	x7, x7, 1
	add	x0, x22, x0, sxtw
	add	x0, x3, x0, lsl 3
	bl	_ZL26subtract_scaled_contiguousPdPKddi
	cmp	w19, w7
	bgt	.L73
	mov	w20, w2
.L70:
	ldr	x1, [sp, 208]
	mov	x0, x21
	bl	_ZdlPvm
.L68:
	ldr	x0, [sp, 296]
	cbz	x0, .L74
	ldr	x1, [sp, 312]
	sub	x1, x1, x0
	bl	_ZdlPvm
.L74:
	ldr	x3, [sp, 272]
	cbz	x3, .L48
	ldr	x26, [sp, 288]
	sub	x26, x26, x3
	b	.L54
	.p2align 2,,3
.L83:
	str	x3, [sp, 256]
	cmp	w26, 0
	bgt	.L85
.L140:
	movi	d0, #0
	b	.L86
	.p2align 2,,3
.L206:
	ldr	x0, [sp, 176]
	ldr	d0, [x0]
	str	xzr, [sp, 280]
	fadd	d0, d0, d8
	str	d0, [x0]
	b	.L99
.L200:
.LEHB8:
	bl	_ZSt17__throw_bad_allocv
.LEHE8:
.L208:
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
.LEHB9:
	bl	_ZSt20__throw_length_errorPKc
.LEHE9:
.L203:
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
.LEHB10:
	bl	_ZSt20__throw_length_errorPKc
.LEHE10:
.L198:
.LEHB11:
	bl	_ZSt17__throw_bad_allocv
.LEHE11:
	.p2align 2,,3
.L127:
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
.LEHB12:
	bl	_ZSt20__throw_length_errorPKc
.LEHE12:
.L204:
.LEHB13:
	bl	_ZSt17__throw_bad_allocv
.LEHE13:
.L145:
	mov	x19, x0
	b	.L123
.L146:
	mov	x19, x0
	add	x0, sp, 296
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L123:
	add	x0, sp, 272
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L124:
	add	x0, sp, 224
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L126:
	mov	x0, x25
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mov	x0, x19
.LEHB14:
	bl	_Unwind_Resume
.LEHE14:
.L150:
	mov	x19, x0
	add	x0, sp, 296
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L109:
	add	x0, sp, 272
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L125:
	add	x0, sp, 248
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	b	.L124
.L149:
	mov	x19, x0
	b	.L109
.L144:
	mov	x19, x0
	b	.L126
.L148:
	mov	x19, x0
	b	.L125
.L147:
	mov	x19, x0
	b	.L124
.L197:
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 25
	.cfi_restore 26
	mov	x0, 16
	bl	__cxa_allocate_exception
	adrp	x1, .LC0
	mov	x19, x0
	add	x1, x1, :lo12:.LC0
.LEHB15:
	bl	_ZNSt16invalid_argumentC1EPKc
.LEHE15:
	adrp	x2, _ZNSt16invalid_argumentD1Ev
	adrp	x1, _ZTISt16invalid_argument
	mov	x0, x19
	add	x2, x2, :lo12:_ZNSt16invalid_argumentD1Ev
	add	x1, x1, :lo12:_ZTISt16invalid_argument
	stp	x21, x22, [sp, 32]
	.cfi_remember_state
	.cfi_offset 22, -280
	.cfi_offset 21, -288
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -264
	.cfi_offset 23, -272
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -248
	.cfi_offset 25, -256
.LEHB16:
	bl	__cxa_throw
.L143:
	.cfi_restore_state
	mov	x1, x0
	mov	x0, x19
	mov	x19, x1
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -280
	.cfi_offset 21, -288
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -264
	.cfi_offset 23, -272
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -248
	.cfi_offset 25, -256
	bl	__cxa_free_exception
	mov	x0, x19
	bl	_Unwind_Resume
.LEHE16:
	.cfi_endproc
.LFE8294:
	.global	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA8294:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE8294-.LLSDACSB8294
.LLSDACSB8294:
	.uleb128 .LEHB0-.LFB8294
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB8294
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L144-.LFB8294
	.uleb128 0
	.uleb128 .LEHB2-.LFB8294
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L147-.LFB8294
	.uleb128 0
	.uleb128 .LEHB3-.LFB8294
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L148-.LFB8294
	.uleb128 0
	.uleb128 .LEHB4-.LFB8294
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L149-.LFB8294
	.uleb128 0
	.uleb128 .LEHB5-.LFB8294
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L150-.LFB8294
	.uleb128 0
	.uleb128 .LEHB6-.LFB8294
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L145-.LFB8294
	.uleb128 0
	.uleb128 .LEHB7-.LFB8294
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L146-.LFB8294
	.uleb128 0
	.uleb128 .LEHB8-.LFB8294
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L147-.LFB8294
	.uleb128 0
	.uleb128 .LEHB9-.LFB8294
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L145-.LFB8294
	.uleb128 0
	.uleb128 .LEHB10-.LFB8294
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L147-.LFB8294
	.uleb128 0
	.uleb128 .LEHB11-.LFB8294
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LFB8294
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L144-.LFB8294
	.uleb128 0
	.uleb128 .LEHB13-.LFB8294
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L148-.LFB8294
	.uleb128 0
	.uleb128 .LEHB14-.LFB8294
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB15-.LFB8294
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L143-.LFB8294
	.uleb128 0
	.uleb128 .LEHB16-.LFB8294
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
.LLSDACSE8294:
	.text
	.size	_Z13to_bidiagonalRK6MatrixRS_S2_, .-_Z13to_bidiagonalRK6MatrixRS_S2_
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.type	_GLOBAL__sub_I__Z13to_bidiagonalRK6MatrixRS_S2_, %function
_GLOBAL__sub_I__Z13to_bidiagonalRK6MatrixRS_S2_:
.LFB9122:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	adrp	x19, .LANCHOR0
	add	x19, x19, :lo12:.LANCHOR0
	mov	x0, x19
	bl	_ZNSt8ios_base4InitC1Ev
	mov	x1, x19
	adrp	x2, __dso_handle
	ldr	x19, [sp, 16]
	add	x2, x2, :lo12:__dso_handle
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	adrp	x0, _ZNSt8ios_base4InitD1Ev
	add	x0, x0, :lo12:_ZNSt8ios_base4InitD1Ev
	b	__cxa_atexit
	.cfi_endproc
.LFE9122:
	.size	_GLOBAL__sub_I__Z13to_bidiagonalRK6MatrixRS_S2_, .-_GLOBAL__sub_I__Z13to_bidiagonalRK6MatrixRS_S2_
	.section	.init_array,"aw"
	.align	3
	.xword	_GLOBAL__sub_I__Z13to_bidiagonalRK6MatrixRS_S2_
	.section	.rodata.cst8,"aM",@progbits,8
	.align	3
.LC2:
	.word	-2036257893
	.word	1023837339
	.align	3
.LC3:
	.word	-1102028775
	.word	975155446
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	_ZStL8__ioinit, %object
	.size	_ZStL8__ioinit, 1
_ZStL8__ioinit:
	.zero	1
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align	3
	.type	DW.ref.__gxx_personality_v0, %object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.xword	__gxx_personality_v0
	.hidden	__dso_handle
	.ident	"GCC: (GNU) 10.3.1"
	.section	.note.GNU-stack,"",@progbits
