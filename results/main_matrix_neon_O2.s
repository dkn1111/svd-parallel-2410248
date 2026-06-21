	.arch armv8-a
	.file	"main.cpp"
	.text
	.align	2
	.p2align 4,,11
	.type	_ZL8fro_normRK6Matrix, %function
_ZL8fro_normRK6Matrix:
.LFB9322:
	.cfi_startproc
	ldr	w7, [x0]
	cmp	w7, 0
	ble	.L9
	ldr	w5, [x0, 4]
	movi	d0, #0
	mov	w3, 0
	mov	w4, 0
	sub	w8, w5, #1
	.p2align 3,,7
.L5:
	cmp	w5, 0
	ble	.L3
	ldr	x1, [x0, 8]
	add	x2, x8, x3, sxtw
	add	x6, x1, 8
	add	x2, x6, x2, lsl 3
	add	x1, x1, x3, sxtw 3
	.p2align 3,,7
.L4:
	ldr	d1, [x1], 8
	fmadd	d0, d1, d1, d0
	cmp	x2, x1
	bne	.L4
.L3:
	add	w4, w4, 1
	add	w3, w3, w5
	cmp	w4, w7
	bne	.L5
	fcmp	d0, #0.0
	bpl	.L2
	b	sqrt
.L9:
	movi	d0, #0
.L2:
	fsqrt	d0, d0
	ret
	.cfi_endproc
.LFE9322:
	.size	_ZL8fro_normRK6Matrix, .-_ZL8fro_normRK6Matrix
	.section	.rodata._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.str1.8,"aMS",@progbits,1
	.align	3
.LC0:
	.string	"basic_string::_M_construct null not valid"
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC5IS3_EEPKcRKS3_,comdat
	.align	2
	.p2align 4,,11
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, %function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_:
.LFB9645:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	add	x22, x0, 16
	str	x22, [x0]
	cbz	x1, .L16
	mov	x20, x0
	mov	x21, x1
	mov	x0, x1
	bl	strlen
	str	x0, [sp, 56]
	mov	x19, x0
	cmp	x0, 15
	bhi	.L28
	cmp	x0, 1
	bne	.L20
	ldrb	w0, [x21]
	str	x19, [x20, 8]
	strb	w0, [x20, 16]
	strb	wzr, [x22, x19]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L20:
	.cfi_restore_state
	cbnz	x0, .L19
	str	x19, [x20, 8]
	strb	wzr, [x22, x19]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L28:
	.cfi_restore_state
	add	x1, sp, 56
	mov	x0, x20
	mov	x2, 0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm
	mov	x22, x0
	str	x0, [x20]
	ldr	x1, [sp, 56]
	str	x1, [x20, 16]
.L19:
	mov	x2, x19
	mov	x1, x21
	mov	x0, x22
	bl	memcpy
	ldr	x22, [x20]
	ldr	x19, [sp, 56]
	str	x19, [x20, 8]
	strb	wzr, [x22, x19]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L16:
	.cfi_restore_state
	adrp	x0, .LC0
	add	x0, x0, :lo12:.LC0
	bl	_ZSt19__throw_logic_errorPKc
	.cfi_endproc
.LFE9645:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
	.set	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.section	.text._ZNSt12_Vector_baseIdSaIdEED2Ev,"axG",@progbits,_ZNSt12_Vector_baseIdSaIdEED5Ev,comdat
	.align	2
	.p2align 4,,11
	.weak	_ZNSt12_Vector_baseIdSaIdEED2Ev
	.type	_ZNSt12_Vector_baseIdSaIdEED2Ev, %function
_ZNSt12_Vector_baseIdSaIdEED2Ev:
.LFB9667:
	.cfi_startproc
	mov	x2, x0
	ldr	x0, [x0]
	cbz	x0, .L29
	ldr	x1, [x2, 16]
	sub	x1, x1, x0
	b	_ZdlPvm
	.p2align 2,,3
.L29:
	ret
	.cfi_endproc
.LFE9667:
	.size	_ZNSt12_Vector_baseIdSaIdEED2Ev, .-_ZNSt12_Vector_baseIdSaIdEED2Ev
	.weak	_ZNSt12_Vector_baseIdSaIdEED1Ev
	.set	_ZNSt12_Vector_baseIdSaIdEED1Ev,_ZNSt12_Vector_baseIdSaIdEED2Ev
	.section	.rodata._ZNK6MatrixmlERKS_.str1.8,"aMS",@progbits,1
	.align	3
.LC1:
	.string	"Matrix multiplication: dimension mismatch"
	.align	3
.LC2:
	.string	"cannot create std::vector larger than max_size()"
	.section	.text._ZNK6MatrixmlERKS_,"axG",@progbits,_ZNK6MatrixmlERKS_,comdat
	.align	2
	.p2align 4,,11
	.weak	_ZNK6MatrixmlERKS_
	.type	_ZNK6MatrixmlERKS_, %function
_ZNK6MatrixmlERKS_:
.LFB8287:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA8287
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	mov	x19, x0
	mov	x20, x1
	ldr	w0, [x1]
	ldr	w1, [x19, 4]
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 24, -8
	cmp	w1, w0
	bne	.L54
	ldr	w0, [x19]
	mov	x21, x8
	ldr	w1, [x20, 4]
	mov	x2, 1152921504606846975
	stp	w0, w1, [x8]
	mul	w0, w0, w1
	sxtw	x0, w0
	cmp	x0, x2
	bhi	.L55
	add	x22, x8, 8
	str	xzr, [x8, 8]
	lsl	x24, x0, 3
	stp	xzr, xzr, [x22, 8]
	cbz	x0, .L34
	mov	x0, x24
.LEHB0:
	bl	_Znwm
	str	x0, [x21, 8]
	add	x23, x0, x24
	str	x23, [x22, 16]
	cmp	x23, x0
	beq	.L35
	mov	x2, x24
	mov	w1, 0
	bl	memset
.L35:
	ldr	w0, [x19]
	ldr	w8, [x20, 4]
	str	x23, [x22, 8]
	cmp	w0, 0
	ble	.L31
	sub	w3, w8, #2
	ldr	w1, [x19, 4]
	and	w3, w3, -2
	mov	w9, 0
	add	w3, w3, 2
	.p2align 3,,7
.L36:
	ldr	w7, [x21, 4]
	add	x11, x19, 8
	ldr	x2, [x22]
	add	x10, x20, 8
	mov	w5, 0
	mul	w7, w9, w7
	add	x7, x2, x7, sxtw 3
	cmp	w1, 0
	ble	.L43
	.p2align 3,,7
.L37:
	madd	w0, w1, w9, w5
	ldr	w4, [x20, 4]
	ldr	x6, [x11]
	ldr	x2, [x10]
	mul	w4, w5, w4
	ldr	d3, [x6, w0, sxtw 3]
	add	x4, x2, x4, sxtw 3
	dup	v2.2d, v3.d[0]
	cmp	w8, 1
	ble	.L56
	mov	x1, x7
	mov	x2, x4
	sxtw	x6, w3
	mov	w0, 0
	.p2align 3,,7
.L42:
	ldr	q1, [x2], 16
	add	w0, w0, 2
	ldr	q0, [x1]
	fmla	v0.2d, v2.2d, v1.2d
	str	q0, [x1], 16
	cmp	w0, w3
	bne	.L42
	ldr	w1, [x19, 4]
.L41:
	cmp	w8, w6
	ble	.L40
	ldr	d1, [x4, x6, lsl 3]
	ldr	d0, [x7, x6, lsl 3]
	fmadd	d0, d3, d1, d0
	str	d0, [x7, x6, lsl 3]
.L40:
	add	w5, w5, 1
	cmp	w1, w5
	bgt	.L37
	ldr	w0, [x19]
.L43:
	add	w9, w9, 1
	cmp	w0, w9
	bgt	.L36
.L31:
	mov	x0, x21
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L56:
	.cfi_restore_state
	mov	x6, 0
	b	.L41
.L49:
.L34:
	str	xzr, [x8, 8]
	mov	x23, 0
	str	xzr, [x22, 16]
	b	.L35
.L55:
	adrp	x0, .LC2
	add	x0, x0, :lo12:.LC2
	bl	_ZSt20__throw_length_errorPKc
.LEHE0:
.L54:
	mov	x0, 16
	bl	__cxa_allocate_exception
	adrp	x1, .LC1
	mov	x19, x0
	add	x1, x1, :lo12:.LC1
.LEHB1:
	bl	_ZNSt16invalid_argumentC1EPKc
.LEHE1:
	adrp	x2, _ZNSt16invalid_argumentD1Ev
	adrp	x1, _ZTISt16invalid_argument
	mov	x0, x19
	add	x2, x2, :lo12:_ZNSt16invalid_argumentD1Ev
	add	x1, x1, :lo12:_ZTISt16invalid_argument
.LEHB2:
	bl	__cxa_throw
.L48:
	mov	x1, x0
	mov	x0, x19
	mov	x19, x1
	bl	__cxa_free_exception
	mov	x0, x19
	bl	_Unwind_Resume
.LEHE2:
	.cfi_endproc
.LFE8287:
	.global	__gxx_personality_v0
	.section	.gcc_except_table._ZNK6MatrixmlERKS_,"aG",@progbits,_ZNK6MatrixmlERKS_,comdat
.LLSDA8287:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE8287-.LLSDACSB8287
.LLSDACSB8287:
	.uleb128 .LEHB0-.LFB8287
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB8287
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L48-.LFB8287
	.uleb128 0
	.uleb128 .LEHB2-.LFB8287
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSE8287:
	.section	.text._ZNK6MatrixmlERKS_,"axG",@progbits,_ZNK6MatrixmlERKS_,comdat
	.size	_ZNK6MatrixmlERKS_, .-_ZNK6MatrixmlERKS_
	.section	.text._ZNSt6vectorIdSaIdEEC2EmRKdRKS0_,"axG",@progbits,_ZNSt6vectorIdSaIdEEC5EmRKdRKS0_,comdat
	.align	2
	.p2align 4,,11
	.weak	_ZNSt6vectorIdSaIdEEC2EmRKdRKS0_
	.type	_ZNSt6vectorIdSaIdEEC2EmRKdRKS0_, %function
_ZNSt6vectorIdSaIdEEC2EmRKdRKS0_:
.LFB9676:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	x20, x0
	mov	x0, 1152921504606846975
	cmp	x1, x0
	bhi	.L66
	stp	xzr, xzr, [x20]
	lsl	x19, x1, 3
	str	xzr, [x20, 16]
	cbz	x1, .L59
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	mov	x21, x2
	mov	x0, x19
	bl	_Znwm
	add	x1, x0, x19
	stp	x0, x0, [x20]
	ldr	d0, [x21]
	str	x1, [x20, 16]
	cmp	x0, x1
	beq	.L65
	.p2align 3,,7
.L61:
	str	d0, [x0], 8
	cmp	x1, x0
	bne	.L61
.L65:
	ldr	x21, [sp, 32]
	.cfi_restore 21
	str	x1, [x20, 8]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L59:
	.cfi_def_cfa_offset 48
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x1, 0
	str	xzr, [x20]
	str	x1, [x20, 8]
	str	xzr, [x20, 16]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L66:
	.cfi_restore_state
	adrp	x0, .LC2
	add	x0, x0, :lo12:.LC2
	str	x21, [sp, 32]
	.cfi_offset 21, -16
	bl	_ZSt20__throw_length_errorPKc
	.cfi_endproc
.LFE9676:
	.size	_ZNSt6vectorIdSaIdEEC2EmRKdRKS0_, .-_ZNSt6vectorIdSaIdEEC2EmRKdRKS0_
	.weak	_ZNSt6vectorIdSaIdEEC1EmRKdRKS0_
	.set	_ZNSt6vectorIdSaIdEEC1EmRKdRKS0_,_ZNSt6vectorIdSaIdEEC2EmRKdRKS0_
	.text
	.align	2
	.p2align 4,,11
	.type	_ZL9transposeRK6Matrix, %function
_ZL9transposeRK6Matrix:
.LFB9321:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	ldp	w4, w1, [x0]
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	mov	x20, x0
	str	x21, [sp, 32]
	.cfi_offset 21, -32
	add	x21, x8, 8
	stp	w1, w4, [x8]
	mul	w1, w1, w4
	mov	x19, x8
	add	x3, sp, 48
	add	x2, sp, 56
	mov	x0, x21
	sxtw	x1, w1
	str	xzr, [sp, 56]
	bl	_ZNSt6vectorIdSaIdEEC1EmRKdRKS0_
	ldr	w8, [x20]
	cmp	w8, 0
	ble	.L67
	ldr	w7, [x20, 4]
	mov	w6, 0
	mov	x5, 0
	sub	w0, w7, #1
	.p2align 3,,7
.L71:
	cmp	w7, 0
	ble	.L69
	ldr	x2, [x21]
	add	x3, x0, x6, sxtw
	ldr	x1, [x20, 8]
	ldrsw	x4, [x19, 4]
	add	x2, x2, x5, lsl 3
	add	x9, x1, 8
	add	x3, x9, x3, lsl 3
	add	x1, x1, x6, sxtw 3
	lsl	x4, x4, 3
	.p2align 3,,7
.L70:
	ldr	d0, [x1], 8
	str	d0, [x2]
	add	x2, x2, x4
	cmp	x1, x3
	bne	.L70
.L69:
	add	x5, x5, 1
	add	w6, w6, w7
	cmp	w8, w5
	bgt	.L71
.L67:
	mov	x0, x19
	ldp	x19, x20, [sp, 16]
	ldr	x21, [sp, 32]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE9321:
	.size	_ZL9transposeRK6Matrix, .-_ZL9transposeRK6Matrix
	.align	2
	.p2align 4,,11
	.type	_ZL10orth_errorRK6Matrix, %function
_ZL10orth_errorRK6Matrix:
.LFB9323:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA9323
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x29, sp
	add	x8, sp, 64
	str	x19, [sp, 16]
	.cfi_offset 19, -80
	mov	x19, x0
	str	d8, [sp, 24]
	.cfi_offset 72, -72
.LEHB3:
	bl	_ZL9transposeRK6Matrix
.LEHE3:
	mov	x1, x19
	add	x0, sp, 64
	add	x8, sp, 32
.LEHB4:
	bl	_ZNK6MatrixmlERKS_
.LEHE4:
	add	x0, sp, 72
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	ldr	w3, [sp, 32]
	cmp	w3, 0
	ble	.L76
	ldrsw	x2, [sp, 36]
	mov	w1, 0
	ldr	x0, [sp, 40]
	add	x2, x2, 1
	fmov	d1, 1.0e+0
	lsl	x2, x2, 3
	.p2align 3,,7
.L77:
	ldr	d0, [x0]
	add	w1, w1, 1
	fsub	d0, d0, d1
	str	d0, [x0]
	add	x0, x0, x2
	cmp	w3, w1
	bne	.L77
.L76:
	add	x0, sp, 32
	bl	_ZL8fro_normRK6Matrix
	fmov	d8, d0
	add	x0, sp, 40
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	fmov	d0, d8
	ldr	x19, [sp, 16]
	ldr	d8, [sp, 24]
	ldp	x29, x30, [sp], 96
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 72
	.cfi_def_cfa_offset 0
	ret
.L79:
	.cfi_restore_state
	mov	x19, x0
	add	x0, sp, 72
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mov	x0, x19
.LEHB5:
	bl	_Unwind_Resume
.LEHE5:
	.cfi_endproc
.LFE9323:
	.section	.gcc_except_table,"a",@progbits
.LLSDA9323:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE9323-.LLSDACSB9323
.LLSDACSB9323:
	.uleb128 .LEHB3-.LFB9323
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB9323
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L79-.LFB9323
	.uleb128 0
	.uleb128 .LEHB5-.LFB9323
	.uleb128 .LEHE5-.LEHB5
	.uleb128 0
	.uleb128 0
.LLSDACSE9323:
	.text
	.size	_ZL10orth_errorRK6Matrix, .-_ZL10orth_errorRK6Matrix
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align	3
.LC3:
	.string	"yes"
	.align	3
.LC4:
	.string	"no"
	.align	3
.LC5:
	.string	"PASS"
	.align	3
.LC6:
	.string	"FAIL"
	.align	3
.LC7:
	.string	"=== "
	.align	3
.LC8:
	.string	" ===\n"
	.align	3
.LC9:
	.string	"  converged                 : "
	.align	3
.LC10:
	.string	"\n"
	.align	3
.LC11:
	.string	"  ||A-U*S*V^T||_F           : "
	.align	3
.LC12:
	.string	"  relative recon error      : "
	.align	3
.LC13:
	.string	"  ||U^T U-I||_F             : "
	.align	3
.LC14:
	.string	"  ||V^T V-I||_F             : "
	.align	3
.LC15:
	.string	"  diagonal structure error  : "
	.align	3
.LC16:
	.string	"  descending order error    : "
	.align	3
.LC17:
	.string	"  nonnegative diagonal      : "
	.align	3
.LC18:
	.string	"  time bidiagonalization(ms): "
	.align	3
.LC19:
	.string	"  time gkh iteration(ms)    : "
	.align	3
.LC20:
	.string	"  \347\273\223\346\236\234: "
	.align	3
.LC21:
	.string	"\n\n"
	.text
	.align	2
	.p2align 4,,11
	.type	_ZL8run_caseRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERK6MatrixRdSA_, %function
_ZL8run_caseRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERK6MatrixRdSA_:
.LFB9328:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA9328
	stp	x29, x30, [sp, -336]!
	.cfi_def_cfa_offset 336
	.cfi_offset 29, -336
	.cfi_offset 30, -328
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -320
	.cfi_offset 20, -312
	mov	x20, x0
	adrp	x19, _ZSt4cout
	add	x19, x19, :lo12:_ZSt4cout
	stp	x21, x22, [sp, 32]
	mov	x0, x19
	.cfi_offset 21, -304
	.cfi_offset 22, -296
	mov	x21, x1
	adrp	x1, .LC7
	add	x1, x1, :lo12:.LC7
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -288
	.cfi_offset 24, -280
	mov	x23, x3
	mov	x24, x2
	stp	x25, x26, [sp, 64]
	stp	d8, d9, [sp, 80]
	stp	d10, d11, [sp, 96]
	stp	d12, d13, [sp, 112]
	stp	d14, d15, [sp, 128]
	.cfi_offset 25, -272
	.cfi_offset 26, -264
	.cfi_offset 72, -256
	.cfi_offset 73, -248
	.cfi_offset 74, -240
	.cfi_offset 75, -232
	.cfi_offset 76, -224
	.cfi_offset 77, -216
	.cfi_offset 78, -208
	.cfi_offset 79, -200
.LEHB6:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	ldp	x1, x2, [x20]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	adrp	x1, .LC8
	add	x1, x1, :lo12:.LC8
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.LEHE6:
	stp	xzr, xzr, [sp, 144]
	stp	xzr, xzr, [sp, 160]
	stp	xzr, xzr, [sp, 176]
	stp	xzr, xzr, [sp, 192]
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	add	x2, sp, 176
	mov	x26, x0
	add	x1, sp, 144
	mov	x0, x21
	add	x8, sp, 208
.LEHB7:
	bl	_Z13to_bidiagonalRK6MatrixRS_S2_
.LEHE7:
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	mov	x22, x0
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	mov	x25, x0
	adrp	x1, .LC22
	add	x2, sp, 176
	add	x0, sp, 144
	mov	w3, 6000
	ldr	d0, [x1, #:lo12:.LC22]
	add	x1, sp, 208
.LEHB8:
	bl	_Z23gkh_svd_from_bidiagonalR6MatrixS0_S0_id
	sub	x22, x22, x26
	and	w20, w0, 255
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	sub	x4, x0, x25
	scvtf	d10, x22
	mov	x1, 145685290680320
	movk	x1, 0x412e, lsl 48
	fmov	d0, x1
	scvtf	d11, x4
	ldr	d1, [x24]
	add	x8, sp, 304
	add	x1, sp, 208
	fdiv	d10, d10, d0
	add	x0, sp, 144
	fdiv	d11, d11, d0
	fadd	d0, d1, d10
	str	d0, [x24]
	ldr	d0, [x23]
	fadd	d0, d0, d11
	str	d0, [x23]
	bl	_ZNK6MatrixmlERKS_
.LEHE8:
	add	x0, sp, 176
	add	x8, sp, 272
.LEHB9:
	bl	_ZL9transposeRK6Matrix
.LEHE9:
	add	x1, sp, 272
	add	x8, sp, 240
	add	x0, sp, 304
.LEHB10:
	bl	_ZNK6MatrixmlERKS_
.LEHE10:
	add	x0, sp, 280
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	add	x0, sp, 312
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	ldr	w7, [x21]
	movi	d0, #0
	cmp	w7, 0
	ble	.L84
	ldr	w3, [x21, 4]
	mov	w1, 0
	ldr	w8, [sp, 244]
	mov	w6, 0
	ldr	x9, [sp, 248]
	mov	w5, 0
	.p2align 3,,7
.L87:
	cmp	w3, 0
	ble	.L85
	ldr	x2, [x21, 8]
	add	x4, x9, x1, sxtw 3
	mov	x0, 0
	add	x2, x2, x6, sxtw 3
	.p2align 3,,7
.L86:
	ldr	d1, [x2, x0, lsl 3]
	ldr	d2, [x4, x0, lsl 3]
	add	x0, x0, 1
	fsub	d1, d1, d2
	fmadd	d0, d1, d1, d0
	cmp	w3, w0
	bgt	.L86
.L85:
	add	w5, w5, 1
	add	w6, w6, w3
	add	w1, w1, w8
	cmp	w5, w7
	bne	.L87
	fcmp	d0, #0.0
	bpl	.L84
	bl	sqrt
	fmov	d8, d0
	b	.L90
	.p2align 2,,3
.L84:
	fsqrt	d8, d0
.L90:
	add	x0, sp, 248
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mov	x0, x21
	bl	_ZL8fro_normRK6Matrix
	fmov	d1, 1.0e+0
	add	x0, sp, 144
	fadd	d12, d0, d1
	fdiv	d12, d8, d12
.LEHB11:
	bl	_ZL10orth_errorRK6Matrix
	fmov	d13, d0
	add	x0, sp, 176
	bl	_ZL10orth_errorRK6Matrix
	ldp	w6, w1, [sp, 208]
	fmov	d14, d0
	movi	d9, #0
	cmp	w6, 0
	ble	.L95
	ldr	x5, [sp, 216]
	mov	w4, 0
	mov	w2, 0
	.p2align 3,,7
.L100:
	cmp	w1, 0
	ble	.L96
	mov	w0, 0
	.p2align 3,,7
.L99:
	cmp	w2, w0
	beq	.L97
	add	w3, w0, w4
	ldr	d1, [x5, w3, sxtw 3]
	fabs	d1, d1
	fcmpe	d9, d1
	bmi	.L119
.L97:
	add	w0, w0, 1
	cmp	w0, w1
	bne	.L99
.L96:
	add	w2, w2, 1
	add	w4, w4, w1
	cmp	w2, w6
	bne	.L100
.L95:
	sub	w5, w1, #1
	cmp	w5, 0
	ble	.L120
	sxtw	x4, w1
	movi	d15, #0
	add	x4, x4, 1
	mov	w3, 0
	ldr	x0, [sp, 216]
	lsl	x4, x4, 3
	add	x2, x0, x4
	.p2align 3,,7
.L102:
	ldr	d1, [x0]
	add	w3, w3, 1
	ldr	d0, [x2]
	fcmpe	d1, d0
	bmi	.L131
.L103:
	add	x0, x0, x4
	add	x2, x2, x4
	cmp	w3, w5
	bne	.L102
.L101:
	cmp	w1, 0
	ble	.L122
	adrp	x0, .LC23
	sxtw	x3, w1
	add	x3, x3, 1
	mov	w2, 0
	ldr	d1, [x0, #:lo12:.LC23]
	ldr	x0, [sp, 216]
	lsl	x3, x3, 3
	.p2align 3,,7
.L107:
	ldr	d0, [x0]
	fcmpe	d0, d1
	bmi	.L123
	add	w2, w2, 1
	add	x0, x0, x3
	cmp	w2, w1
	bne	.L107
.L122:
	mov	w22, 1
.L106:
	adrp	x1, .LC9
	mov	x0, x19
	add	x1, x1, :lo12:.LC9
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	cmp	w20, 0
	adrp	x2, .LC3
	add	x2, x2, :lo12:.LC3
	adrp	x1, .LC4
	add	x1, x1, :lo12:.LC4
	csel	x1, x2, x1, ne
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	adrp	x21, .LC10
	add	x21, x21, :lo12:.LC10
	mov	x1, x21
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	adrp	x1, .LC11
	mov	x0, x19
	add	x1, x1, :lo12:.LC11
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	fmov	d0, d8
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x1, x21
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	adrp	x1, .LC12
	mov	x0, x19
	add	x1, x1, :lo12:.LC12
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	fmov	d0, d12
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x1, x21
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	adrp	x1, .LC13
	mov	x0, x19
	add	x1, x1, :lo12:.LC13
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	fmov	d0, d13
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x1, x21
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	adrp	x1, .LC14
	mov	x0, x19
	add	x1, x1, :lo12:.LC14
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	fmov	d0, d14
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x1, x21
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	adrp	x1, .LC15
	mov	x0, x19
	add	x1, x1, :lo12:.LC15
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	fmov	d0, d9
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x1, x21
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	adrp	x1, .LC16
	mov	x0, x19
	add	x1, x1, :lo12:.LC16
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	fmov	d0, d15
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x1, x21
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	adrp	x1, .LC17
	mov	x0, x19
	add	x1, x1, :lo12:.LC17
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	cmp	w22, 0
	adrp	x2, .LC3
	add	x2, x2, :lo12:.LC3
	adrp	x1, .LC4
	add	x1, x1, :lo12:.LC4
	csel	x1, x2, x1, ne
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	x1, x21
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	adrp	x1, .LC18
	mov	x0, x19
	add	x1, x1, :lo12:.LC18
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	fmov	d0, d10
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x1, x21
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	adrp	x1, .LC19
	mov	x0, x19
	add	x1, x1, :lo12:.LC19
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	fmov	d0, d11
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x1, x21
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	cbz	w20, .L110
	adrp	x0, .LC24
	ldr	d0, [x0, #:lo12:.LC24]
	fcmpe	d12, d0
	bmi	.L132
.L110:
	adrp	x1, .LC20
	mov	x0, x19
	add	x1, x1, :lo12:.LC20
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	adrp	x1, .LC6
	add	x1, x1, :lo12:.LC6
	mov	w22, 0
.L115:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	adrp	x1, .LC21
	add	x1, x1, :lo12:.LC21
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	add	x0, sp, 216
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	add	x0, sp, 184
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	add	x0, sp, 152
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mov	w0, w22
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	d8, d9, [sp, 80]
	ldp	d10, d11, [sp, 96]
	ldp	d12, d13, [sp, 112]
	ldp	d14, d15, [sp, 128]
	ldp	x29, x30, [sp], 336
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 78
	.cfi_restore 79
	.cfi_restore 76
	.cfi_restore 77
	.cfi_restore 74
	.cfi_restore 75
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L119:
	.cfi_restore_state
	fmov	d9, d1
	b	.L97
	.p2align 2,,3
.L131:
	fsub	d0, d0, d1
	fcmpe	d0, d15
	bgt	.L121
	b	.L103
	.p2align 2,,3
.L121:
	fmov	d15, d0
	b	.L103
.L132:
	adrp	x0, .LC25
	ldr	d0, [x0, #:lo12:.LC25]
	fcmpe	d13, d0
	bmi	.L133
	b	.L110
.L123:
	mov	w22, 0
	b	.L106
.L133:
	fcmpe	d14, d0
	bmi	.L134
	b	.L110
.L134:
	adrp	x0, .LC26
	ldr	d0, [x0, #:lo12:.LC26]
	fcmpe	d9, d0
	bmi	.L135
	b	.L110
.L120:
	movi	d15, #0
	b	.L101
.L135:
	adrp	x0, .LC22
	ldr	d0, [x0, #:lo12:.LC22]
	fcmpe	d15, d0
	cset	w0, mi
	ands	w22, w22, w0
	beq	.L110
	adrp	x1, .LC20
	mov	x0, x19
	add	x1, x1, :lo12:.LC20
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.LEHE11:
	adrp	x1, .LC5
	add	x1, x1, :lo12:.LC5
	b	.L115
.L130:
	mov	x19, x0
	add	x0, sp, 280
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L93:
	add	x0, sp, 312
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L94:
	add	x0, sp, 216
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L116:
	add	x0, sp, 184
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	add	x0, sp, 152
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mov	x0, x19
.LEHB12:
	bl	_Unwind_Resume
.LEHE12:
.L127:
	mov	x19, x0
	b	.L116
.L129:
	mov	x19, x0
	b	.L93
.L128:
	mov	x19, x0
	b	.L94
	.cfi_endproc
.LFE9328:
	.section	.gcc_except_table
.LLSDA9328:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE9328-.LLSDACSB9328
.LLSDACSB9328:
	.uleb128 .LEHB6-.LFB9328
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB7-.LFB9328
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L127-.LFB9328
	.uleb128 0
	.uleb128 .LEHB8-.LFB9328
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L128-.LFB9328
	.uleb128 0
	.uleb128 .LEHB9-.LFB9328
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L129-.LFB9328
	.uleb128 0
	.uleb128 .LEHB10-.LFB9328
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L130-.LFB9328
	.uleb128 0
	.uleb128 .LEHB11-.LFB9328
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L128-.LFB9328
	.uleb128 0
	.uleb128 .LEHB12-.LFB9328
	.uleb128 .LEHE12-.LEHB12
	.uleb128 0
	.uleb128 0
.LLSDACSE9328:
	.text
	.size	_ZL8run_caseRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERK6MatrixRdSA_, .-_ZL8run_caseRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERK6MatrixRdSA_
	.section	.text._ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv,"axG",@progbits,_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv,comdat
	.align	2
	.p2align 4,,11
	.weak	_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv
	.type	_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv, %function
_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv:
.LFB10140:
	.cfi_startproc
	mov	x7, 6633
	mov	x1, x0
	movk	x7, 0xa966, lsl 16
	add	x6, x0, 1248
	movk	x7, 0x6f5a, lsl 32
	mov	x3, x0
	movk	x7, 0xb502, lsl 48
	.p2align 3,,7
.L154:
	ldp	x4, x5, [x3]
	ldr	x2, [x3, 1248]
	bfi	x4, x5, 0, 31
	eor	x2, x2, x4, lsr 1
	tst	x4, 1
	eor	x4, x2, x7
	csel	x2, x4, x2, ne
	str	x2, [x3], 8
	cmp	x6, x3
	bne	.L154
	mov	x5, 6633
	add	x6, x0, 1240
	movk	x5, 0xa966, lsl 16
	movk	x5, 0x6f5a, lsl 32
	movk	x5, 0xb502, lsl 48
	.p2align 3,,7
.L156:
	ldr	x3, [x1, 1248]
	add	x1, x1, 8
	ldr	x4, [x1, 1248]
	ldr	x2, [x1, -8]
	bfi	x3, x4, 0, 31
	eor	x2, x2, x3, lsr 1
	tst	x3, 1
	eor	x3, x2, x5
	csel	x2, x3, x2, ne
	str	x2, [x1, 1240]
	cmp	x6, x1
	bne	.L156
	ldr	x4, [x0]
	mov	x3, 6633
	ldr	x2, [x0, 2488]
	movk	x3, 0xa966, lsl 16
	ldr	x1, [x0, 1240]
	movk	x3, 0x6f5a, lsl 32
	bfi	x2, x4, 0, 31
	movk	x3, 0xb502, lsl 48
	str	xzr, [x0, 2496]
	eor	x1, x1, x2, lsr 1
	tst	x2, 1
	eor	x2, x1, x3
	csel	x1, x2, x1, ne
	str	x1, [x0, 2488]
	ret
	.cfi_endproc
.LFE10140:
	.size	_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv, .-_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv
	.section	.rodata._ZN6Matrix6randomEiiddx.str1.8,"aMS",@progbits,1
	.align	3
.LC27:
	.string	"default"
	.section	.text._ZN6Matrix6randomEiiddx,"axG",@progbits,_ZN6Matrix6randomEiiddx,comdat
	.align	2
	.p2align 4,,11
	.weak	_ZN6Matrix6randomEiiddx
	.type	_ZN6Matrix6randomEiiddx, %function
_ZN6Matrix6randomEiiddx:
.LFB8288:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA8288
	mov	x12, 7648
	sub	sp, sp, x12
	.cfi_def_cfa_offset 7648
	mov	x5, 5489
	mov	x4, 1
	mov	x3, x5
	stp	x29, x30, [sp]
	.cfi_offset 29, -7648
	.cfi_offset 30, -7640
	mov	x29, sp
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -7616
	.cfi_offset 22, -7608
	mov	w22, w1
	mov	x1, 32557
	movk	x1, 0x4c95, lsl 16
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -7632
	.cfi_offset 20, -7624
	add	x20, sp, 144
	add	x19, x20, 8
	movk	x1, 0xf42d, lsl 32
	mov	x21, x8
	movk	x1, 0x5851, lsl 48
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -7600
	.cfi_offset 24, -7592
	mov	w23, w0
	mov	x0, x19
	stp	d8, d9, [sp, 80]
	.cfi_offset 72, -7568
	.cfi_offset 73, -7560
	fmov	d9, d0
	fmov	d8, d1
	str	x5, [sp, 144]
	b	.L168
	.p2align 2,,3
.L196:
	add	x0, x0, 8
.L168:
	eor	x3, x3, x3, lsr 62
	madd	x3, x3, x1, x4
	add	x4, x4, 1
	str	x3, [x0]
	cmp	x4, 312
	bne	.L196
	str	x4, [sp, 2640]
	tbnz	x2, #63, .L197
	mov	x1, 32557
	mov	x0, 1
	movk	x1, 0x4c95, lsl 16
	str	x2, [sp, 144]
	movk	x1, 0xf42d, lsl 32
	movk	x1, 0x5851, lsl 48
	b	.L176
	.p2align 2,,3
.L198:
	add	x19, x19, 8
.L176:
	eor	x2, x2, x2, lsr 62
	madd	x2, x2, x1, x0
	add	x0, x0, 1
	str	x2, [x19]
	cmp	x0, 312
	bne	.L198
.L175:
	mul	w0, w23, w22
	stp	w23, w22, [x21]
	str	x25, [sp, 64]
	.cfi_offset 25, -7584
	mov	x1, 1152921504606846975
	sxtw	x0, w0
	cmp	x0, x1
	bhi	.L199
	add	x25, x21, 8
	str	xzr, [x21, 8]
	lsl	x23, x0, 3
	stp	xzr, xzr, [x25, 8]
	cbz	x0, .L178
	mov	x0, x23
	str	d12, [sp, 72]
	.cfi_offset 76, -7576
	stp	d10, d11, [sp, 96]
	.cfi_offset 75, -7544
	.cfi_offset 74, -7552
.LEHB13:
	bl	_Znwm
.LEHE13:
	add	x22, x0, x23
	str	x0, [x21, 8]
	mov	x19, x0
	stp	x0, x22, [x25, 8]
	cmp	x0, x22
	beq	.L195
	fsub	d8, d8, d9
	movi	d12, #0
	mov	x24, 3987079168
	mov	x2, x23
	mov	w1, 0
	movk	x24, 0x7fff, lsl 32
	mov	x23, 262645840084992
	movk	x24, 0x71d6, lsl 48
	bl	memset
	movk	x23, 0xfff7, lsl 48
	mov	x0, 4318952042648305664
	mov	x2, 4607182418800017407
	fmov	d11, x0
	fmov	d10, x2
	str	x22, [x25, 8]
	ldr	x1, [sp, 2640]
	b	.L183
	.p2align 2,,3
.L180:
	ldr	x0, [x20, x1, lsl 3]
	fmov	d2, 1.0e+0
	add	x1, x1, 1
	str	x1, [sp, 2640]
	lsr	x2, x0, 29
	and	x2, x2, 6148914691236517205
	eor	x0, x0, x2
	and	x2, x24, x0, lsl 17
	eor	x0, x0, x2
	and	x2, x23, x0, lsl 37
	eor	x0, x0, x2
	eor	x0, x0, x0, lsr 43
	ucvtf	d1, x0
	fadd	d1, d1, d12
	fmul	d1, d1, d11
	fcmpe	d1, d2
	bge	.L189
.L181:
	fmadd	d1, d8, d1, d9
	str	d1, [x19], 8
	cmp	x22, x19
	beq	.L200
.L183:
	cmp	x1, 311
	bls	.L180
	mov	x0, x20
	bl	_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv
	ldr	x1, [sp, 2640]
	b	.L180
.L200:
	ldp	d10, d11, [sp, 96]
	.cfi_restore 75
	.cfi_restore 74
	ldr	d12, [sp, 72]
	.cfi_restore 76
.L166:
	mov	x0, x21
	mov	x12, 7648
	ldp	x29, x30, [sp]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldr	x25, [sp, 64]
	.cfi_restore 25
	ldp	d8, d9, [sp, 80]
	add	sp, sp, x12
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	ret
.L189:
	.cfi_def_cfa_offset 7648
	.cfi_offset 19, -7632
	.cfi_offset 20, -7624
	.cfi_offset 21, -7616
	.cfi_offset 22, -7608
	.cfi_offset 23, -7600
	.cfi_offset 24, -7592
	.cfi_offset 25, -7584
	.cfi_offset 29, -7648
	.cfi_offset 30, -7640
	.cfi_offset 72, -7568
	.cfi_offset 73, -7560
	.cfi_offset 74, -7552
	.cfi_offset 75, -7544
	.cfi_offset 76, -7576
	fmov	d1, d10
	b	.L181
.L197:
	.cfi_restore 25
	.cfi_restore 74
	.cfi_restore 75
	.cfi_restore 76
	adrp	x2, .LC27
	add	x2, x2, :lo12:.LC27
	add	x3, sp, 128
	strb	wzr, [sp, 135]
	add	x0, sp, 112
	str	x3, [sp, 112]
	ldr	w4, [x2]
	mov	x1, x0
	ldr	w2, [x2, 3]
	add	x0, sp, 2648
	str	w4, [sp, 128]
	mov	x4, 7
	str	w2, [x3, 3]
	str	x4, [sp, 120]
.LEHB14:
	bl	_ZNSt13random_device7_M_initERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE14:
	ldr	x0, [sp, 112]
	add	x1, sp, 128
	cmp	x0, x1
	beq	.L170
	ldr	x1, [sp, 128]
	add	x1, x1, 1
	bl	_ZdlPvm
.L170:
	add	x0, sp, 2648
.LEHB15:
	bl	_ZNSt13random_device9_M_getvalEv
.LEHE15:
	mov	x2, 32557
	uxtw	x0, w0
	movk	x2, 0x4c95, lsl 16
	mov	x1, 1
	movk	x2, 0xf42d, lsl 32
	str	x0, [sp, 144]
	movk	x2, 0x5851, lsl 48
	b	.L174
	.p2align 2,,3
.L201:
	add	x19, x19, 8
.L174:
	eor	x0, x0, x0, lsr 62
	madd	x0, x0, x2, x1
	add	x1, x1, 1
	str	x0, [x19]
	cmp	x1, 312
	bne	.L201
	add	x0, sp, 2648
	str	x1, [sp, 2640]
	bl	_ZNSt13random_device7_M_finiEv
	b	.L175
.L178:
	.cfi_offset 25, -7584
	str	xzr, [x21, 8]
	mov	x22, 0
	str	x22, [x25, 8]
	str	xzr, [x25, 16]
	b	.L166
.L195:
	.cfi_offset 74, -7552
	.cfi_offset 75, -7544
	.cfi_offset 76, -7576
	ldr	d12, [sp, 72]
	.cfi_restore 76
	ldp	d10, d11, [sp, 96]
	.cfi_restore 75
	.cfi_restore 74
	str	x22, [x25, 8]
	b	.L166
.L199:
	adrp	x0, .LC2
	add	x0, x0, :lo12:.LC2
	str	d12, [sp, 72]
	.cfi_offset 76, -7576
	stp	d10, d11, [sp, 96]
	.cfi_offset 75, -7544
	.cfi_offset 74, -7552
.LEHB16:
	bl	_ZSt20__throw_length_errorPKc
.L188:
	.cfi_restore 25
	.cfi_restore 74
	.cfi_restore 75
	.cfi_restore 76
	mov	x19, x0
	add	x0, sp, 112
	str	x25, [sp, 64]
	.cfi_remember_state
	.cfi_offset 25, -7584
	str	d12, [sp, 72]
	.cfi_offset 76, -7576
	stp	d10, d11, [sp, 96]
	.cfi_offset 75, -7544
	.cfi_offset 74, -7552
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	mov	x0, x19
	bl	_Unwind_Resume
.LEHE16:
.L187:
	.cfi_restore_state
	mov	x19, x0
	add	x0, sp, 2648
	str	x25, [sp, 64]
	.cfi_offset 25, -7584
	str	d12, [sp, 72]
	.cfi_offset 76, -7576
	stp	d10, d11, [sp, 96]
	.cfi_offset 75, -7544
	.cfi_offset 74, -7552
	bl	_ZNSt13random_device7_M_finiEv
	mov	x0, x19
.LEHB17:
	bl	_Unwind_Resume
.LEHE17:
	.cfi_endproc
.LFE8288:
	.section	.gcc_except_table
.LLSDA8288:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE8288-.LLSDACSB8288
.LLSDACSB8288:
	.uleb128 .LEHB13-.LFB8288
	.uleb128 .LEHE13-.LEHB13
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB14-.LFB8288
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L188-.LFB8288
	.uleb128 0
	.uleb128 .LEHB15-.LFB8288
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L187-.LFB8288
	.uleb128 0
	.uleb128 .LEHB16-.LFB8288
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB17-.LFB8288
	.uleb128 .LEHE17-.LEHB17
	.uleb128 0
	.uleb128 0
.LLSDACSE8288:
	.section	.text._ZN6Matrix6randomEiiddx,"axG",@progbits,_ZN6Matrix6randomEiiddx,comdat
	.size	_ZN6Matrix6randomEiiddx, .-_ZN6Matrix6randomEiiddx
	.section	.rodata.str1.8
	.align	3
.LC28:
	.string	"stoll"
	.align	3
.LC29:
	.string	"\345\233\272\345\256\232\345\200\274 5x5"
	.align	3
.LC30:
	.string	"\351\232\217\346\234\272 8x8"
	.align	3
.LC31:
	.string	"\350\277\221\347\247\251\344\272\217\346\215\237 10x8"
	.align	3
.LC32:
	.string	"\351\232\217\346\234\272 10x8"
	.align	3
.LC33:
	.string	"\351\232\217\346\234\272 1000x1000"
	.align	3
.LC34:
	.string	"==============================\n"
	.align	3
.LC35:
	.string	"\351\232\217\346\234\272\347\247\215\345\255\220\345\237\272\345\200\274: "
	.align	3
.LC36:
	.string	"\346\200\273\344\270\212\344\272\214\345\257\271\350\247\222\345\214\226\350\200\227\346\227\266(ms): "
	.align	3
.LC37:
	.string	"\346\200\273GKH\350\277\255\344\273\243\350\200\227\346\227\266(ms): "
	.align	3
.LC38:
	.string	"\351\200\232\350\277\207: "
	.align	3
.LC39:
	.string	" / "
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB9338:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA9338
	stp	x29, x30, [sp, -160]!
	.cfi_def_cfa_offset 160
	.cfi_offset 29, -160
	.cfi_offset 30, -152
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	.cfi_offset 19, -144
	.cfi_offset 20, -136
	.cfi_offset 21, -128
	.cfi_offset 22, -120
	.cfi_offset 23, -112
	.cfi_offset 24, -104
	cmp	w0, 1
	bgt	.L253
	mov	x22, 9784
	add	x19, sp, 128
	add	x20, sp, 96
	movk	x22, 0x135, lsl 16
.L203:
	mov	x4, 5
	add	x3, sp, 72
	movk	x4, 0x5, lsl 32
	mov	x2, x19
	add	x0, x20, 8
	mov	x1, 25
	stp	xzr, xzr, [sp, 80]
	str	x4, [sp, 96]
	str	xzr, [sp, 128]
.LEHB18:
	bl	_ZNSt6vectorIdSaIdEEC1EmRKdRKS0_
.LEHE18:
	ldr	w1, [sp, 100]
	fmov	d1, 2.0e+0
	ldr	x3, [sp, 104]
	fmov	d5, 5.0e-1
	sxtw	x6, w1
	fmov	d3, 3.0e+0
	fmov	d0, -1.0e+0
	fmov	d4, 4.0e+0
	sbfiz	x4, x1, 3, 32
	stp	d1, d5, [x3, 16]
	add	x2, x3, x4
	stp	d4, d0, [x3]
	lsl	w0, w1, 1
	fmov	d0, 1.0e+0
	str	d3, [x3, 32]
	fmov	d2, -2.0e+0
	fmov	d6, 5.0e+0
	fmov	d7, -1.5e+0
	str	xzr, [x3, x6, lsl 3]
	add	w9, w0, 1
	add	x5, x3, x0, sxtw 3
	add	w0, w0, w1
	stp	d6, d2, [x2, 8]
	add	x10, x3, x9, sxtw 3
	fmov	d6, -4.0e+0
	stp	d0, d7, [x2, 24]
	add	x8, x2, x4
	add	w7, w0, 1
	str	d0, [x2, x6, lsl 3]
	add	x0, x3, x0, sxtw 3
	str	d5, [x3, w9, sxtw 3]
	add	x9, x3, x7, sxtw 3
	str	d3, [x5, 16]
	lsl	w1, w1, 2
	str	d6, [x10, 16]
	fmov	d5, 6.0e+0
	str	d1, [x5, 32]
	add	x5, x8, x4
	str	d2, [x8, x6, lsl 3]
	add	w8, w1, 1
	str	d0, [x3, w7, sxtw 3]
	add	x4, x3, x1, sxtw 3
	str	xzr, [x9, 8]
	add	x7, x3, x8, sxtw 3
	adrp	x1, .LC29
	add	x2, sp, 72
	str	d5, [x0, 24]
	add	x1, x1, :lo12:.LC29
	str	d0, [x9, 24]
	mov	x0, x19
	str	d3, [x5, x6, lsl 3]
	str	d2, [x3, w8, sxtw 3]
	stp	d0, d1, [x7, 8]
	str	d4, [x4, 32]
.LEHB19:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE19:
	add	x3, sp, 88
	add	x2, sp, 80
	mov	x1, x20
	mov	x0, x19
.LEHB20:
	bl	_ZL8run_caseRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERK6MatrixRdSA_
.LEHE20:
	and	w21, w0, 255
	mov	x0, x19
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	cmp	w21, 0
	add	x0, x20, 8
	cset	w21, ne
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mov	x8, x20
	fmov	d1, 3.0e+0
	fmov	d0, -3.0e+0
	mov	w1, 8
	add	x2, x22, 1
	mov	w0, w1
.LEHB21:
	bl	_ZN6Matrix6randomEiiddx
.LEHE21:
	adrp	x1, .LC30
	add	x2, sp, 72
	mov	x0, x19
	add	x1, x1, :lo12:.LC30
.LEHB22:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE22:
	add	x3, sp, 88
	add	x2, sp, 80
	mov	x1, x20
	mov	x0, x19
.LEHB23:
	bl	_ZL8run_caseRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERK6MatrixRdSA_
.LEHE23:
	and	w23, w0, 255
	mov	x0, x19
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	cmp	w23, 0
	add	x0, x20, 8
	cinc	w21, w21, ne
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	fmov	d1, 2.0e+0
	fmov	d0, -2.0e+0
	mov	x8, x20
	add	x2, x22, 2
	mov	w1, 8
	mov	w0, 10
.LEHB24:
	bl	_ZN6Matrix6randomEiiddx
.LEHE24:
	ldr	w3, [sp, 96]
	cmp	w3, 0
	ble	.L211
	ldrsw	x0, [sp, 100]
	adrp	x4, .LC24
	ldr	x1, [sp, 104]
	mov	w2, 0
	ldr	d2, [x4, #:lo12:.LC24]
	lsl	x0, x0, 3
	.p2align 3,,7
.L212:
	add	w2, w2, 1
	ldr	d0, [x1]
	scvtf	d1, w2
	fmadd	d0, d1, d2, d0
	str	d0, [x1, 16]
	add	x1, x1, x0
	cmp	w2, w3
	bne	.L212
.L211:
	adrp	x1, .LC31
	add	x2, sp, 72
	add	x1, x1, :lo12:.LC31
	mov	x0, x19
.LEHB25:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE25:
	add	x3, sp, 88
	add	x2, sp, 80
	mov	x1, x20
	mov	x0, x19
.LEHB26:
	bl	_ZL8run_caseRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERK6MatrixRdSA_
.LEHE26:
	and	w23, w0, 255
	mov	x0, x19
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	cmp	w23, 0
	add	x0, x20, 8
	cinc	w21, w21, ne
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mov	x8, x20
	fmov	d1, 4.0e+0
	fmov	d0, -4.0e+0
	add	x2, x22, 3
	mov	w1, 8
	mov	w0, 10
.LEHB27:
	bl	_ZN6Matrix6randomEiiddx
.LEHE27:
	adrp	x1, .LC32
	add	x2, sp, 72
	mov	x0, x19
	add	x1, x1, :lo12:.LC32
.LEHB28:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE28:
	add	x3, sp, 88
	add	x2, sp, 80
	mov	x1, x20
	mov	x0, x19
.LEHB29:
	bl	_ZL8run_caseRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERK6MatrixRdSA_
.LEHE29:
	and	w23, w0, 255
	mov	x0, x19
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	cmp	w23, 0
	add	x0, x20, 8
	cinc	w21, w21, ne
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mov	x8, x20
	fmov	d1, 1.0e+0
	fmov	d0, -1.0e+0
	mov	w1, 1000
	add	x2, x22, 4
	mov	w0, w1
.LEHB30:
	bl	_ZN6Matrix6randomEiiddx
.LEHE30:
	adrp	x1, .LC33
	add	x2, sp, 72
	mov	x0, x19
	add	x1, x1, :lo12:.LC33
.LEHB31:
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE31:
	add	x3, sp, 88
	add	x2, sp, 80
	mov	x1, x20
	mov	x0, x19
.LEHB32:
	bl	_ZL8run_caseRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERK6MatrixRdSA_
.LEHE32:
	mov	w1, w0
	mov	x0, x19
	and	w19, w1, 255
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	cmp	w19, 0
	add	x0, x20, 8
	cinc	w21, w21, ne
	adrp	x19, _ZSt4cout
	add	x19, x19, :lo12:_ZSt4cout
	adrp	x20, .LC10
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	add	x20, x20, :lo12:.LC10
	mov	x0, x19
	adrp	x1, .LC34
	add	x1, x1, :lo12:.LC34
.LEHB33:
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	x0, x19
	adrp	x1, .LC35
	add	x1, x1, :lo12:.LC35
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	x1, x22
	bl	_ZNSo9_M_insertIxEERSoT_
	mov	x1, x20
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	x0, x19
	adrp	x1, .LC36
	add	x1, x1, :lo12:.LC36
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	ldr	d0, [sp, 80]
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x1, x20
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	x0, x19
	adrp	x1, .LC37
	add	x1, x1, :lo12:.LC37
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	ldr	d0, [sp, 88]
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x1, x20
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	x0, x19
	adrp	x1, .LC38
	add	x1, x1, :lo12:.LC38
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	w1, w21
	bl	_ZNSolsEi
	adrp	x1, .LC39
	add	x1, x1, :lo12:.LC39
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	mov	w1, 5
	bl	_ZNSolsEi
	mov	x1, x20
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	cmp	w21, 5
	cset	w0, ne
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x29, x30, [sp], 160
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L253:
	.cfi_restore_state
	ldr	x1, [x1, 8]
	add	x19, sp, 128
	add	x2, sp, 88
	mov	x0, x19
	add	x20, sp, 96
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE33:
	bl	__errno_location
	mov	x21, x0
	ldr	x23, [sp, 128]
	mov	x1, x20
	ldr	w24, [x0]
	mov	w2, 10
	str	wzr, [x21]
	mov	x0, x23
	bl	strtoll
	mov	x22, x0
	ldr	x1, [sp, 96]
	cmp	x23, x1
	beq	.L254
	ldr	w0, [x21]
	cmp	w0, 34
	beq	.L255
	cbnz	w0, .L206
	str	w24, [x21]
.L206:
	mov	x0, x19
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	b	.L203
.L254:
	adrp	x0, .LC28
	add	x0, x0, :lo12:.LC28
.LEHB34:
	bl	_ZSt24__throw_invalid_argumentPKc
.L255:
	adrp	x0, .LC28
	add	x0, x0, :lo12:.LC28
	bl	_ZSt20__throw_out_of_rangePKc
.LEHE34:
.L234:
	mov	x19, x0
	b	.L225
.L233:
.L252:
	mov	x1, x0
	mov	x0, x19
	mov	x19, x1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L225:
	add	x0, x20, 8
	bl	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mov	x0, x19
.LEHB35:
	bl	_Unwind_Resume
.L232:
	mov	x19, x0
	b	.L225
.L231:
	b	.L252
.L236:
	mov	x19, x0
	b	.L225
.L235:
	b	.L252
.L237:
	b	.L252
.L228:
	mov	x19, x0
	b	.L225
.L230:
	mov	x19, x0
	b	.L225
.L229:
	b	.L252
.L238:
	ldr	w1, [x21]
	mov	x20, x0
	cbnz	w1, .L208
	str	w24, [x21]
.L208:
	mov	x0, x19
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	mov	x0, x20
	bl	_Unwind_Resume
.LEHE35:
	.cfi_endproc
.LFE9338:
	.section	.gcc_except_table
.LLSDA9338:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE9338-.LLSDACSB9338
.LLSDACSB9338:
	.uleb128 .LEHB18-.LFB9338
	.uleb128 .LEHE18-.LEHB18
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB19-.LFB9338
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L228-.LFB9338
	.uleb128 0
	.uleb128 .LEHB20-.LFB9338
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L229-.LFB9338
	.uleb128 0
	.uleb128 .LEHB21-.LFB9338
	.uleb128 .LEHE21-.LEHB21
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB22-.LFB9338
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L230-.LFB9338
	.uleb128 0
	.uleb128 .LEHB23-.LFB9338
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L231-.LFB9338
	.uleb128 0
	.uleb128 .LEHB24-.LFB9338
	.uleb128 .LEHE24-.LEHB24
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB25-.LFB9338
	.uleb128 .LEHE25-.LEHB25
	.uleb128 .L232-.LFB9338
	.uleb128 0
	.uleb128 .LEHB26-.LFB9338
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L233-.LFB9338
	.uleb128 0
	.uleb128 .LEHB27-.LFB9338
	.uleb128 .LEHE27-.LEHB27
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB28-.LFB9338
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L234-.LFB9338
	.uleb128 0
	.uleb128 .LEHB29-.LFB9338
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L235-.LFB9338
	.uleb128 0
	.uleb128 .LEHB30-.LFB9338
	.uleb128 .LEHE30-.LEHB30
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB31-.LFB9338
	.uleb128 .LEHE31-.LEHB31
	.uleb128 .L236-.LFB9338
	.uleb128 0
	.uleb128 .LEHB32-.LFB9338
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L237-.LFB9338
	.uleb128 0
	.uleb128 .LEHB33-.LFB9338
	.uleb128 .LEHE33-.LEHB33
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB34-.LFB9338
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L238-.LFB9338
	.uleb128 0
	.uleb128 .LEHB35-.LFB9338
	.uleb128 .LEHE35-.LEHB35
	.uleb128 0
	.uleb128 0
.LLSDACSE9338:
	.section	.text.startup
	.size	main, .-main
	.align	2
	.p2align 4,,11
	.type	_GLOBAL__sub_I_main, %function
_GLOBAL__sub_I_main:
.LFB10159:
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
.LFE10159:
	.size	_GLOBAL__sub_I_main, .-_GLOBAL__sub_I_main
	.section	.init_array,"aw"
	.align	3
	.xword	_GLOBAL__sub_I_main
	.section	.rodata.cst8,"aM",@progbits,8
	.align	3
.LC22:
	.word	-2127697391
	.word	1030854553
	.align	3
.LC23:
	.word	-2127697391
	.word	-1116629095
	.align	3
.LC24:
	.word	-500134854
	.word	1044740494
	.align	3
.LC25:
	.word	-1698910392
	.word	1048238066
	.align	3
.LC26:
	.word	-640172613
	.word	1037794527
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
