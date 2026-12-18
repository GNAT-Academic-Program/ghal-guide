	.cpu cortex-m4
	.arch armv7e-m
	.fpu softvfp
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.file	"instances.ads"
	.text
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__is_enabled, %function
instances__spi_1_hw__is_enabled:
	.fnstart
.LFB22:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
	ldr	r0, [r3]
	ubfx	r0, r0, #6, #1
	bx	lr
.L3:
	.align	2
.L2:
	.word	1073819648
	.fnend
	.size	instances__spi_1_hw__is_enabled, .-instances__spi_1_hw__is_enabled
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__clear_status_flags, %function
instances__i2c_2_hw__clear_status_flags:
	.fnstart
.LFB41:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L5
	ldr	r2, [r3, #2076]
	orr	r2, r2, #16
	str	r2, [r3, #2076]
	ldr	r2, [r3, #2076]
	orr	r2, r2, #32
	str	r2, [r3, #2076]
	ldr	r2, [r3, #2076]
	orr	r2, r2, #256
	str	r2, [r3, #2076]
	ldr	r2, [r3, #2076]
	orr	r2, r2, #512
	str	r2, [r3, #2076]
	ldr	r2, [r3, #2076]
	orr	r2, r2, #1024
	str	r2, [r3, #2076]
	bx	lr
.L6:
	.align	2
.L5:
	.word	1073762304
	.fnend
	.size	instances__i2c_2_hw__clear_status_flags, .-instances__i2c_2_hw__clear_status_flags
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__recover_controller, %function
instances__i2c_2_hw__recover_controller:
	.fnstart
.LFB42:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L8
	ldr	r3, [r2, #2048]
	bic	r3, r3, #1
	str	r3, [r2, #2048]
	ldr	r3, [r2, #2048]
	orr	r3, r3, #1
	str	r3, [r2, #2048]
	b	instances__i2c_2_hw__clear_status_flags
.L9:
	.align	2
.L8:
	.word	1073762304
	.fnend
	.size	instances__i2c_2_hw__recover_controller, .-instances__i2c_2_hw__recover_controller
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	": NACK\000"
.LC12:
	.ascii	": bus error\000"
.LC13:
	.ascii	": arbitration lost\000"
.LC14:
	.ascii	": overrun\000"
	.text
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__check_errors.constprop.0, %function
instances__i2c_2_hw__check_errors.constprop.0:
	.fnstart
.LFB94:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	.save {r4, r5, lr}
	.pad #36
	sub	sp, sp, #36
	ldr	r3, .L18
	ldr	r2, [r3, #2072]
	lsls	r4, r2, #27
	bpl	.L11
	ldr	r3, [r0]	@ unaligned
	str	r3, [sp, #8]
	ldr	r3, .L18+4
	ldr	r0, [r3]	@ unaligned
	ldrh	r3, [r3, #4]	@ unaligned
	strh	r3, [sp, #16]	@ unaligned
	movs	r3, #1
	str	r3, [sp]
	str	r0, [sp, #12]
	movs	r3, #10
.L17:
	ldr	r0, .L18+8
	str	r3, [sp, #4]
	add	r1, sp, #8
	mov	r2, sp
	bl	__gnat_raise_exception
.L11:
	ldr	r2, [r3, #2072]
	lsls	r1, r2, #23
	bpl	.L12
	ldr	r2, .L18+12
	ldr	r3, [r0]	@ unaligned
	ldr	r1, [r2, #4]	@ unaligned
	ldr	r0, [r2]	@ unaligned
	str	r3, [sp, #8]
	add	r3, sp, #12
	stmia	r3!, {r0, r1}
	ldrh	r1, [r2, #8]	@ unaligned
	ldrb	r2, [r2, #10]	@ zero_extendqisi2
	strh	r1, [r3]	@ unaligned
	strb	r2, [r3, #2]
	movs	r3, #1
	str	r3, [sp]
	movs	r3, #15
	b	.L17
.L12:
	ldr	r2, [r3, #2072]
	lsls	r2, r2, #22
	bpl	.L13
	ldr	r3, [r0]	@ unaligned
	str	r3, [sp, #8]
	ldr	r3, .L18+16
	add	r2, sp, #12
	add	r5, r3, #16
.L14:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r4, r2
	stmia	r4!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, r5
	mov	r2, r4
	bne	.L14
	ldrh	r3, [r3]	@ unaligned
	strh	r3, [r4]	@ unaligned
	movs	r3, #1
	str	r3, [sp]
	movs	r3, #22
	b	.L17
.L13:
	ldr	r3, [r3, #2072]
	lsls	r3, r3, #21
	bpl	.L10
	ldr	r2, .L18+20
	ldr	r3, [r0]	@ unaligned
	ldr	r1, [r2, #4]	@ unaligned
	ldr	r0, [r2]	@ unaligned
	str	r3, [sp, #8]
	add	r3, sp, #12
	stmia	r3!, {r0, r1}
	ldrb	r2, [r2, #8]	@ zero_extendqisi2
	strb	r2, [r3]
	movs	r3, #1
	str	r3, [sp]
	movs	r3, #13
	b	.L17
.L10:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L19:
	.align	2
.L18:
	.word	1073762304
	.word	.LC11
	.word	i2c_types__bus_fault
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.fnend
	.size	instances__i2c_2_hw__check_errors.constprop.0, .-instances__i2c_2_hw__check_errors.constprop.0
	.align	2
	.global	instances__usart_2__is_enabled
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__is_enabled, %function
instances__usart_2__is_enabled:
	.fnstart
.LFB3:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1073758208
	ldr	r0, [r3, #1024]
	and	r0, r0, #1
	bx	lr
	.fnend
	.size	instances__usart_2__is_enabled, .-instances__usart_2__is_enabled
	.section	.rodata.str1.1
.LC16:
	.ascii	"Init: HSI16 clock not ready\000"
	.text
	.align	2
	.global	instances__usart_2__init
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__init, %function
instances__usart_2__init:
	.fnstart
.LFB5:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	ldrb	r2, [r0]	@ zero_extendqisi2
	cmp	r2, #12
	mov	r5, r0
	bls	.L22
	movs	r1, #47
.L46:
	ldr	r0, .L48
	bl	__gnat_rcheck_CE_Invalid_Data
.L22:
	itett	ne
	ldrne	r3, .L48
	ldreq	r4, .L48+4
	addne	r3, r3, r2, lsl #2
	ldrne	r4, [r3, #20]
	ldr	r3, .L48+8
	ldr	r2, [r3]
	orr	r2, r2, #256
	str	r2, [r3]
	ldr	r2, [r3]
	orr	r2, r2, #512
	str	r2, [r3]
	ldr	r2, .L48+12
.L25:
	ldr	r1, [r3]
	lsls	r1, r1, #21
	bmi	.L24
	subs	r2, r2, #1
	bne	.L25
.L24:
	ldr	r3, [r3]
	lsls	r3, r3, #21
	bmi	.L26
	ldr	r1, .L48+16
	ldr	r2, .L48+20
	ldr	r0, .L48+24
	bl	__gnat_raise_exception
.L26:
	bl	clock_tree__enable_usart2
	bl	clock_tree__get_usart2_clock
	mov	r2, #1073758208
	ldr	r3, [r2, #1024]
	bic	r3, r3, #1
	str	r3, [r2, #1024]
	ldr	r3, [r2, #1024]
	bic	r3, r3, #32768
	str	r3, [r2, #1024]
	lsls	r1, r4, #4
	lsls	r3, r4, #3
	sdiv	r2, r0, r1
	mls	r0, r1, r2, r0
	add	r3, r3, r0, lsl #4
	sdiv	r3, r3, r1
	cmp	r3, #16
	bne	.L27
	adds	r2, r2, #1
	cmp	r2, #4096
	blt	.L39
	movw	r1, #4095
	movs	r3, #0
.L29:
	uxtb	r2, r3
.L32:
	mov	r3, #1073758208
	ldr	r0, [r3, #1036]
	bfi	r0, r1, #4, #12
	str	r0, [r3, #1036]
	ldr	r1, [r3, #1036]
	bfi	r1, r2, #0, #4
	str	r1, [r3, #1036]
	ldrb	r1, [r5, #2]	@ zero_extendqisi2
	subs	r1, r1, #0
	it	ne
	movne	r1, #1
	ldr	r2, [r3, #1024]
	bfi	r2, r1, #10, #1
	str	r2, [r3, #1024]
	ldrb	r1, [r5, #2]	@ zero_extendqisi2
	subs	r4, r1, #2
	rsbs	r1, r4, #0
	adcs	r1, r1, r4
	ldr	r2, [r3, #1024]
	bfi	r2, r1, #9, #1
	str	r2, [r3, #1024]
	ldrb	r1, [r5, #1]	@ zero_extendqisi2
	cmp	r1, #2
	bls	.L33
	movs	r1, #113
	b	.L46
.L27:
	cmp	r2, #4096
	bge	.L40
.L28:
	cmp	r2, #4096
	bcc	.L31
	movs	r1, #37
.L47:
	ldr	r0, .L48
	bl	__gnat_rcheck_CE_Range_Check
.L39:
	movs	r3, #0
	b	.L28
.L31:
	uxth	r1, r2
.L30:
	cmp	r3, #15
	bgt	.L41
	bls	.L29
	movs	r1, #42
	b	.L47
.L40:
	movw	r1, #4095
	b	.L30
.L41:
	movs	r2, #15
	b	.L32
.L33:
	cbz	r1, .L34
	cmp	r1, #1
	beq	.L35
	ldr	r2, [r3, #1024]
	orr	r2, r2, #4096
	b	.L45
.L34:
	ldr	r2, [r3, #1024]
	bfi	r2, r1, #12, #1
	str	r2, [r3, #1024]
	ldr	r2, [r3, #1024]
	orr	r2, r2, #268435456
.L44:
	str	r2, [r3, #1024]
	ldrb	r2, [r5, #3]	@ zero_extendqisi2
	subs	r3, r2, #1
	rsbs	r2, r3, #0
	adcs	r2, r2, r3
	lsls	r2, r2, #1
	mov	r3, #1073758208
	ldr	r1, [r3, #1028]
	bfi	r1, r2, #12, #2
	str	r1, [r3, #1028]
	ldrb	r1, [r5, #4]	@ zero_extendqisi2
	subs	r2, r1, #1
	rsbs	r1, r2, #0
	adcs	r1, r1, r2
	ldr	r2, [r3, #1032]
	bfi	r2, r1, #8, #1
	str	r2, [r3, #1032]
	ldrb	r1, [r5, #4]	@ zero_extendqisi2
	subs	r0, r1, #1
	rsbs	r1, r0, #0
	adcs	r1, r1, r0
	ldr	r2, [r3, #1032]
	bfi	r2, r1, #9, #1
	str	r2, [r3, #1032]
	pop	{r3, r4, r5, pc}
.L35:
	ldr	r2, [r3, #1024]
	bic	r2, r2, #4096
.L45:
	str	r2, [r3, #1024]
	ldr	r2, [r3, #1024]
	bic	r2, r2, #268435456
	b	.L44
.L49:
	.align	2
.L48:
	.word	.LANCHOR0
	.word	2000000
	.word	1073876992
	.word	1000001
	.word	.LC16
	.word	.LANCHOR0+68
	.word	usart_types__usart_error
	.fnend
	.size	instances__usart_2__init, .-instances__usart_2__init
	.section	.rodata.str1.1
.LC17:
	.ascii	"Enable: peripheral not initialized\000"
	.text
	.align	2
	.global	instances__usart_2__enable
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__enable, %function
instances__usart_2__enable:
	.fnstart
.LFB6:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	mov	r3, #1073758208
	ldr	r2, [r3, #1036]
	uxth	r2, r2
	cmp	r2, #15
	bhi	.L51
	ldr	r1, .L52
	ldr	r2, .L52+4
	ldr	r0, .L52+8
	bl	__gnat_raise_exception
.L51:
	ldr	r2, [r3, #1024]
	orr	r2, r2, #8
	str	r2, [r3, #1024]
	ldr	r2, [r3, #1024]
	orr	r2, r2, #4
	str	r2, [r3, #1024]
	ldr	r2, [r3, #1024]
	orr	r2, r2, #1
	str	r2, [r3, #1024]
	pop	{r3, pc}
.L53:
	.align	2
.L52:
	.word	.LC17
	.word	.LANCHOR0+76
	.word	usart_types__usart_error
	.fnend
	.size	instances__usart_2__enable, .-instances__usart_2__enable
	.align	2
	.global	instances__usart_2__disable
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__disable, %function
instances__usart_2__disable:
	.fnstart
.LFB7:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, #1073758208
	ldr	r3, [r2, #1024]
	bic	r3, r3, #1
	str	r3, [r2, #1024]
	bx	lr
	.fnend
	.size	instances__usart_2__disable, .-instances__usart_2__disable
	.align	2
	.global	instances__usart_2__reset
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__reset, %function
instances__usart_2__reset:
	.fnstart
.LFB8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	clock_tree__reset_usart2
	.fnend
	.size	instances__usart_2__reset, .-instances__usart_2__reset
	.align	2
	.global	instances__usart_2__tx_push
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__tx_push, %function
instances__usart_2__tx_push:
	.fnstart
.LFB9:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	mov	r2, r0
	bl	instances__usart_2__is_enabled
	cbnz	r0, .L61
.L60:
	movs	r0, #0
.L58:
	pop	{r3, r4, r5, pc}
.L61:
	ldr	r3, .L66
	ldr	r4, .L66+4
	mov	r1, #1073758208
.L57:
	ldr	r5, [r4]
	lsls	r5, r5, #24
	bmi	.L59
	subs	r3, r3, #1
	bne	.L57
	b	.L60
.L59:
	ldr	r3, [r1, #1064]
	bfi	r3, r2, #0, #9
	str	r3, [r1, #1064]
	b	.L58
.L67:
	.align	2
.L66:
	.word	1000000
	.word	1073759260
	.fnend
	.size	instances__usart_2__tx_push, .-instances__usart_2__tx_push
	.align	2
	.global	instances__usart_2__rx_pop
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__rx_pop, %function
instances__usart_2__rx_pop:
	.fnstart
.LFB10:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	.save {lr}
	.pad #12
	bl	instances__usart_2__is_enabled
	movs	r2, #0
	mov	r3, r0
	cbnz	r0, .L69
.L71:
	movs	r3, #0
.L70:
	movs	r0, #0
	bfi	r0, r2, #0, #8
	bfi	r0, r3, #8, #8
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L69:
	mov	r1, #1073758208
	ldr	r0, [r1, #1052]
	lsls	r0, r0, #26
	bpl	.L71
	ldr	r2, [r1, #1060]
	ubfx	r2, r2, #0, #9
	cmp	r2, #255
	bls	.L72
	ldr	r0, .L76
	movs	r1, #191
	bl	__gnat_rcheck_CE_Range_Check
.L72:
	uxtb	r2, r2
	b	.L70
.L77:
	.align	2
.L76:
	.word	.LANCHOR0
	.fnend
	.size	instances__usart_2__rx_pop, .-instances__usart_2__rx_pop
	.align	2
	.global	instances__console__open
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__console__open, %function
instances__console__open:
	.fnstart
.LFB17:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r4, r0
	bl	clock_tree__reset_usart2
	mov	r0, r4
	bl	instances__usart_2__init
	pop	{r4, lr}
	b	instances__usart_2__enable
	.fnend
	.size	instances__console__open, .-instances__console__open
	.align	2
	.global	instances__console__close
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__console__close, %function
instances__console__close:
	.fnstart
.LFB18:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	instances__usart_2__disable
	.fnend
	.size	instances__console__close, .-instances__console__close
	.align	2
	.global	instances__console__write
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__console__write, %function
instances__console__write:
	.fnstart
.LFB19:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	.save {r3, r4, r5, r6, r7, r8, r9, lr}
	ldrd	r6, r8, [r1]
	cmp	r8, r6
	mov	r7, r0
	blt	.L84
	subs	r5, r6, #1
	movs	r4, #0
	mvn	r9, #-2147483648
.L83:
	adds	r5, r5, #1
	subs	r3, r5, r6
	ldrb	r0, [r7, r3]	@ zero_extendqisi2
	bl	instances__usart_2__tx_push
	cbz	r0, .L80
	cmp	r4, r9
	bne	.L82
	ldr	r0, .L89
	movs	r1, #17
	bl	__gnat_rcheck_CE_Overflow_Check
.L82:
	cmp	r5, r8
	add	r4, r4, #1
	bne	.L83
.L80:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L84:
	movs	r4, #0
	b	.L80
.L90:
	.align	2
.L89:
	.word	.LANCHOR0+84
	.fnend
	.size	instances__console__write, .-instances__console__write
	.section	.rodata.str1.1
.LC19:
	.ascii	"Read: zero-length buffer\000"
	.text
	.align	2
	.global	instances__console__read
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__console__read, %function
instances__console__read:
	.fnstart
.LFB20:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	.save {r3, r4, r5, r6, r7, r8, r9, lr}
	ldrd	r6, r8, [r1]
	cmp	r8, r6
	mov	r7, r0
	bge	.L92
	ldr	r1, .L100
	ldr	r2, .L100+4
	ldr	r0, .L100+8
	bl	__gnat_raise_exception
.L92:
	subs	r5, r6, #1
	movs	r4, #0
	mvn	r9, #-2147483648
.L95:
	bl	instances__usart_2__rx_pop
	tst	r0, #65280
	add	r5, r5, #1
	uxtb	r2, r0
	beq	.L91
	subs	r3, r5, r6
	cmp	r4, r9
	strb	r2, [r7, r3]
	bne	.L94
	ldr	r0, .L100+12
	movs	r1, #37
	bl	__gnat_rcheck_CE_Overflow_Check
.L94:
	cmp	r5, r8
	add	r4, r4, #1
	bne	.L95
.L91:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L101:
	.align	2
.L100:
	.word	.LC19
	.word	.LANCHOR0+100
	.word	usart_types__usart_error
	.word	.LANCHOR0+84
	.fnend
	.size	instances__console__read, .-instances__console__read
	.section	.rodata.str1.1
.LC21:
	.ascii	"stm32g431_spi.adb:39 instantiated at instances.ads:"
	.ascii	"30\000"
	.text
	.align	2
	.global	instances__spi_1_hw__init
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__init, %function
instances__spi_1_hw__init:
	.fnstart
.LFB23:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	.save {r3, r4, r5, lr}
	mov	r4, r0
	bl	clock_tree__get_spi1_clock
	mov	r5, r0
	bl	clock_tree__enable_spi1
	ldr	r3, .L116
	ldr	r2, [r3]
	bic	r2, r2, #64
	str	r2, [r3]
	ldrb	r1, [r4]	@ zero_extendqisi2
	subs	r0, r1, #1
	rsbs	r1, r0, #0
	adcs	r1, r1, r0
	ldr	r2, [r3]
	bfi	r2, r1, #1, #1
	str	r2, [r3]
	ldrb	r1, [r4, #1]	@ zero_extendqisi2
	add	ip, r1, #-1
	rsbs	r1, ip, #0
	adc	r1, r1, ip
	ldr	r2, [r3]
	bfi	r2, r1, #0, #1
	str	r2, [r3]
	ldrb	r2, [r4, #4]	@ zero_extendqisi2
	cmp	r2, #8
	bls	.L103
	movs	r1, #21
.L115:
	ldr	r0, .L116+4
	bl	__gnat_rcheck_CE_Invalid_Data
.L103:
	itet	ne
	ldrne	r3, .L116+8
	ldreq	r1, .L116+12
	addne	r3, r3, r2, lsl #2
	mov	r2, #0
	it	ne
	ldrne	r1, [r3, #128]
	movs	r3, #2
.L109:
	sdiv	r0, r5, r3
	cmp	r0, r1
	bgt	.L105
	ldr	r3, .L116
	ldr	r1, [r3]
	bfi	r1, r2, #3, #3
	str	r1, [r3]
	ldrb	r1, [r4, #3]	@ zero_extendqisi2
	subs	r2, r1, #1
	rsbs	r1, r2, #0
	adcs	r1, r1, r2
	ldr	r2, [r3]
	bfi	r2, r1, #7, #1
	str	r2, [r3]
	ldrb	r2, [r4, #2]	@ zero_extendqisi2
	cmp	r2, #1
	bls	.L114
	movs	r1, #65
	b	.L115
.L105:
	cmn	r3, #1073741824
	bpl	.L108
	ldr	r0, .L116+4
	movs	r1, #37
	bl	__gnat_rcheck_CE_Overflow_Check
.L108:
	adds	r2, r2, #1
	cmp	r2, #8
	lsl	r3, r3, #1
	bne	.L109
	ldr	r1, .L116+16
	ldr	r2, .L116+20
	ldr	r0, .L116+24
	bl	__gnat_raise_exception
.L114:
	cmp	r2, #0
	ite	ne
	movne	r1, #15
	moveq	r1, #7
	ldr	r2, [r3, #4]
	bfi	r2, r1, #8, #4
	str	r2, [r3, #4]
	ldrb	r2, [r4, #2]	@ zero_extendqisi2
	clz	r2, r2
	lsrs	r2, r2, #5
	ldr	r1, [r3, #4]
	bfi	r1, r2, #12, #1
	str	r1, [r3, #4]
	ldr	r2, [r3]
	orr	r2, r2, #4
	str	r2, [r3]
	ldr	r2, [r3]
	orr	r2, r2, #512
	str	r2, [r3]
	ldr	r2, [r3]
	orr	r2, r2, #256
	str	r2, [r3]
	pop	{r3, r4, r5, pc}
.L117:
	.align	2
.L116:
	.word	1073819648
	.word	.LANCHOR0+108
	.word	.LANCHOR0
	.word	40000000
	.word	.LC21
	.word	.LANCHOR0+160
	.word	spi_types__spi_unsupported
	.fnend
	.size	instances__spi_1_hw__init, .-instances__spi_1_hw__init
	.align	2
	.global	instances__spi_1_hw__enable
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__enable, %function
instances__spi_1_hw__enable:
	.fnstart
.LFB24:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L119
	ldr	r3, [r2]
	orr	r3, r3, #64
	str	r3, [r2]
	bx	lr
.L120:
	.align	2
.L119:
	.word	1073819648
	.fnend
	.size	instances__spi_1_hw__enable, .-instances__spi_1_hw__enable
	.align	2
	.global	instances__spi_1_hw__disable
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__disable, %function
instances__spi_1_hw__disable:
	.fnstart
.LFB25:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L124
	ldr	r1, .L124+4
.L122:
	ldr	r3, [r1]
	lsls	r3, r3, #24
	bmi	.L122
	ldr	r3, [r2]
	bic	r3, r3, #64
	str	r3, [r2]
	bx	lr
.L125:
	.align	2
.L124:
	.word	1073819648
	.word	1073819656
	.fnend
	.size	instances__spi_1_hw__disable, .-instances__spi_1_hw__disable
	.align	2
	.global	instances__spi_1_hw__reset
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__reset, %function
instances__spi_1_hw__reset:
	.fnstart
.LFB26:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	clock_tree__reset_spi1
	.fnend
	.size	instances__spi_1_hw__reset, .-instances__spi_1_hw__reset
	.align	2
	.global	instances__spi_1_hw__tx_push
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__tx_push, %function
instances__spi_1_hw__tx_push:
	.fnstart
.LFB27:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r2, r0
	bl	instances__spi_1_hw__is_enabled
	cbnz	r0, .L132
.L131:
	movs	r0, #0
.L129:
	pop	{r4, pc}
.L132:
	ldr	r3, .L137
	ldr	r1, .L137+4
.L128:
	ldr	r4, [r1]
	lsls	r4, r4, #30
	bmi	.L130
	subs	r3, r3, #1
	bne	.L128
	b	.L131
.L130:
	ldr	r3, .L137+8
	strb	r2, [r3, #12]
	b	.L129
.L138:
	.align	2
.L137:
	.word	1000000
	.word	1073819656
	.word	1073819648
	.fnend
	.size	instances__spi_1_hw__tx_push, .-instances__spi_1_hw__tx_push
	.align	2
	.global	instances__spi_1_hw__rx_pop
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__rx_pop, %function
instances__spi_1_hw__rx_pop:
	.fnstart
.LFB28:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	bl	instances__spi_1_hw__is_enabled
	mov	r3, r0
	cbnz	r0, .L140
.L142:
	movs	r3, #0
	mov	r2, r3
.L141:
	movs	r0, #0
	bfi	r0, r2, #0, #8
	bfi	r0, r3, #8, #8
	pop	{r3, pc}
.L140:
	ldr	r2, .L146
	ldr	r1, [r2, #8]
	lsls	r1, r1, #31
	bpl	.L142
	ldrb	r2, [r2, #12]	@ zero_extendqisi2
	uxtb	r2, r2
	b	.L141
.L147:
	.align	2
.L146:
	.word	1073819648
	.fnend
	.size	instances__spi_1_hw__rx_pop, .-instances__spi_1_hw__rx_pop
	.section	.rodata.str1.1
.LC22:
	.ascii	"Transfer: peripheral not enabled\000"
.LC23:
	.ascii	"Transfer: TXE timeout\000"
.LC24:
	.ascii	"Transfer: RXNE timeout\000"
	.text
	.align	2
	.global	instances__spi_1_hw__transfer
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__transfer, %function
instances__spi_1_hw__transfer:
	.fnstart
.LFB29:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	mov	r2, r0
	bl	instances__spi_1_hw__is_enabled
	cbnz	r0, .L153
	ldr	r1, .L157
	ldr	r2, .L157+4
.L156:
	ldr	r0, .L157+8
	bl	__gnat_raise_exception
.L153:
	ldr	r3, .L157+12
	ldr	r1, .L157+16
.L149:
	ldr	r0, [r1]
	lsls	r0, r0, #30
	bmi	.L150
	subs	r3, r3, #1
	bne	.L149
	ldr	r1, .L157+20
	ldr	r2, .L157+24
	b	.L156
.L150:
	ldr	r3, .L157+28
	strb	r2, [r3, #12]
	ldr	r3, .L157+12
.L152:
	ldr	r2, [r1]
	lsls	r2, r2, #31
	bmi	.L151
	subs	r3, r3, #1
	bne	.L152
	ldr	r1, .L157+32
	ldr	r2, .L157+36
	b	.L156
.L151:
	ldr	r3, .L157+28
	ldrb	r0, [r3, #12]	@ zero_extendqisi2
	pop	{r3, pc}
.L158:
	.align	2
.L157:
	.word	.LC22
	.word	.LANCHOR0+168
	.word	spi_types__spi_error
	.word	1000000
	.word	1073819656
	.word	.LC23
	.word	.LANCHOR0+176
	.word	1073819648
	.word	.LC24
	.word	.LANCHOR0+184
	.fnend
	.size	instances__spi_1_hw__transfer, .-instances__spi_1_hw__transfer
	.align	2
	.global	instances__spi_1__open
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1__open, %function
instances__spi_1__open:
	.fnstart
.LFB36:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	bl	instances__spi_1_hw__init
	pop	{r3, lr}
	b	instances__spi_1_hw__enable
	.fnend
	.size	instances__spi_1__open, .-instances__spi_1__open
	.align	2
	.global	instances__spi_1__close
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1__close, %function
instances__spi_1__close:
	.fnstart
.LFB37:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	instances__spi_1_hw__disable
	.fnend
	.size	instances__spi_1__close, .-instances__spi_1__close
	.align	2
	.global	instances__spi_1__reset
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1__reset, %function
instances__spi_1__reset:
	.fnstart
.LFB38:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	bl	instances__spi_1_hw__disable
	pop	{r3, lr}
	b	clock_tree__reset_spi1
	.fnend
	.size	instances__spi_1__reset, .-instances__spi_1__reset
	.align	2
	.global	instances__spi_1__write
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1__write, %function
instances__spi_1__write:
	.fnstart
.LFB39:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	ldrd	r5, r2, [r1]
	cmp	r5, r2
	mov	r4, r1
	bgt	.L162
	subs	r6, r5, #1
	subs	r5, r0, r5
.L164:
	adds	r6, r6, #1
	ldrb	r0, [r5, r6]	@ zero_extendqisi2
	bl	instances__spi_1_hw__transfer
	ldr	r3, [r4, #4]
	cmp	r6, r3
	bne	.L164
.L162:
	pop	{r4, r5, r6, pc}
	.fnend
	.size	instances__spi_1__write, .-instances__spi_1__write
	.align	2
	.global	instances__spi_1__read
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1__read, %function
instances__spi_1__read:
	.fnstart
.LFB40:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	ldrd	r4, r6, [r1]
	cmp	r4, r6
	bgt	.L166
	subs	r5, r4, #1
	subs	r4, r0, r4
.L168:
	movs	r0, #255
	bl	instances__spi_1_hw__transfer
	adds	r5, r5, #1
	cmp	r5, r6
	strb	r0, [r4, r5]
	bne	.L168
.L166:
	pop	{r4, r5, r6, pc}
	.fnend
	.size	instances__spi_1__read, .-instances__spi_1__read
	.align	2
	.global	instances__i2c_2_hw__init
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__init, %function
instances__i2c_2_hw__init:
	.fnstart
.LFB44:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	.save {r4, r5, lr}
	.pad #12
	strh	r0, [sp, #4]	@ movhi
	ldr	r4, .L182
	uxtb	r5, r0
	ldr	r3, [r4]
	orr	r3, r3, #256
	str	r3, [r4]
	ldr	r3, [r4]
	orr	r3, r3, #512
	str	r3, [r4]
	ldr	r3, .L182+4
.L172:
	ldr	r2, [r4]
	lsls	r2, r2, #21
	bmi	.L171
	subs	r3, r3, #1
	bne	.L172
.L171:
	ldr	r3, [r4]
	lsls	r3, r3, #21
	bmi	.L173
	ldr	r1, .L182+8
	ldr	r2, .L182+12
	ldr	r0, .L182+16
	bl	__gnat_raise_exception
.L173:
	bl	clock_tree__enable_i2c2
	bl	clock_tree__reset_i2c2
	ldr	r3, [r4, #136]
	movs	r1, #2
	bfi	r3, r1, #12, #2
	str	r3, [r4, #136]
	ldr	r3, .L182+20
	ldr	r2, [r3, #2048]
	bic	r2, r2, #1
	str	r2, [r3, #2048]
	cmp	r5, r1
	bls	.L174
	ldr	r0, .L182+24
	movs	r1, #73
	bl	__gnat_rcheck_CE_Invalid_Data
.L174:
	cbz	r5, .L175
	cmp	r5, #1
	beq	.L176
	ldr	r2, [r3, #2064]
	bic	r2, r2, #-268435456
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r1, #1
	bfi	r2, r1, #20, #4
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	bic	r2, r2, #983040
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r1, #3
	bfi	r2, r1, #8, #8
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r1, #5
	b	.L181
.L175:
	ldr	r2, [r3, #2064]
	movs	r0, #3
	bfi	r2, r0, #28, #4
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r0, #4
	bfi	r2, r0, #20, #4
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	bfi	r2, r1, #16, #4
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r1, #15
	bfi	r2, r1, #8, #8
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r1, #19
.L181:
	bfi	r2, r1, #0, #8
	str	r2, [r3, #2064]
	ldr	r1, .L182+20
	ldr	r3, [r1, #2048]
	bic	r3, r3, #4096
	str	r3, [r1, #2048]
	ldr	r3, [r1, #2048]
	bic	r3, r3, #3840
	str	r3, [r1, #2048]
	bl	instances__i2c_2_hw__clear_status_flags
	ldr	r3, [r1, #2048]
	orr	r3, r3, #1
	str	r3, [r1, #2048]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L176:
	ldr	r2, [r3, #2064]
	bfi	r2, r5, #28, #4
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r0, #3
	bfi	r2, r0, #20, #4
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	bfi	r2, r1, #16, #4
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	bfi	r2, r0, #8, #8
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r1, #9
	b	.L181
.L183:
	.align	2
.L182:
	.word	1073876992
	.word	1000001
	.word	.LC16
	.word	.LANCHOR0+68
	.word	i2c_types__bus_fault
	.word	1073762304
	.word	.LANCHOR0+192
	.fnend
	.size	instances__i2c_2_hw__init, .-instances__i2c_2_hw__init
	.align	2
	.global	instances__i2c_2_hw__enable
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__enable, %function
instances__i2c_2_hw__enable:
	.fnstart
.LFB45:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L185
	ldr	r3, [r2, #2048]
	orr	r3, r3, #1
	str	r3, [r2, #2048]
	bx	lr
.L186:
	.align	2
.L185:
	.word	1073762304
	.fnend
	.size	instances__i2c_2_hw__enable, .-instances__i2c_2_hw__enable
	.align	2
	.global	instances__i2c_2_hw__disable
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__disable, %function
instances__i2c_2_hw__disable:
	.fnstart
.LFB46:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L188
	ldr	r3, [r2, #2048]
	bic	r3, r3, #1
	str	r3, [r2, #2048]
	bx	lr
.L189:
	.align	2
.L188:
	.word	1073762304
	.fnend
	.size	instances__i2c_2_hw__disable, .-instances__i2c_2_hw__disable
	.align	2
	.global	instances__i2c_2_hw__reset
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__reset, %function
instances__i2c_2_hw__reset:
	.fnstart
.LFB47:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	clock_tree__reset_i2c2
	.fnend
	.size	instances__i2c_2_hw__reset, .-instances__i2c_2_hw__reset
	.align	2
	.global	instances__i2c_2_hw__recover
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__recover, %function
instances__i2c_2_hw__recover:
	.fnstart
.LFB48:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	bl	instances__i2c_2_hw__disable
	bl	clock_tree__reset_i2c2
	pop	{r3, lr}
	b	instances__i2c_2_hw__enable
	.fnend
	.size	instances__i2c_2_hw__recover, .-instances__i2c_2_hw__recover
	.align	2
	.global	instances__i2c_2_hw__probe
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__probe, %function
instances__i2c_2_hw__probe:
	.fnstart
.LFB49:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	.save {lr}
	.pad #12
	ldr	r1, .L203
	ldr	r3, [r1, #2048]
	lsls	r2, r3, #31
	bmi	.L193
	bl	instances__i2c_2_hw__recover_controller
.L193:
	ldr	r3, [r1, #2048]
	lsls	r3, r3, #31
	bmi	.L194
.L197:
	movs	r0, #0
.L195:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L194:
	ldr	r3, [r1, #2072]
	lsls	r2, r3, #16
	bpl	.L196
	bl	instances__i2c_2_hw__recover_controller
.L196:
	ldr	r1, .L203
	ldr	r3, [r1, #2072]
	lsls	r3, r3, #16
	bmi	.L197
	bl	instances__i2c_2_hw__clear_status_flags
	ldr	r3, [sp, #4]
	lsls	r0, r0, #1
	bfi	r3, r0, #0, #10
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #1024
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #2048
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #4096
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	orr	r3, r3, #8192
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #16384
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #32768
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #16711680
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #16777216
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	orr	r3, r3, #33554432
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #67108864
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #-134217728
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	str	r3, [r1, #2052]
	ldr	r3, .L203+4
	ldr	r2, .L203+8
.L199:
	ldr	r1, [r2]
	lsls	r0, r1, #26
	bmi	.L198
	ldr	r1, [r2]
	lsls	r1, r1, #27
	bmi	.L198
	subs	r3, r3, #1
	bne	.L199
.L198:
	ldr	r3, .L203
	ldr	r2, [r3, #2072]
	lsls	r2, r2, #27
	bmi	.L201
	ldr	r0, [r3, #2072]
	ubfx	r0, r0, #5, #1
.L200:
	bl	instances__i2c_2_hw__clear_status_flags
	b	.L195
.L201:
	movs	r0, #0
	b	.L200
.L204:
	.align	2
.L203:
	.word	1073762304
	.word	1000001
	.word	1073764376
	.fnend
	.size	instances__i2c_2_hw__probe, .-instances__i2c_2_hw__probe
	.section	.rodata.str1.1
.LC26:
	.ascii	"Begin_Write: invalid length\000"
.LC27:
	.ascii	"Begin_Write: peripheral not enabled\000"
.LC28:
	.ascii	"Begin_Write: bus busy\000"
	.text
	.align	2
	.global	instances__i2c_2_hw__begin_write
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__begin_write, %function
instances__i2c_2_hw__begin_write:
	.fnstart
.LFB50:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	.save {r4, r5, lr}
	.pad #12
	mov	r5, r2
	cbz	r1, .L206
	cmp	r1, #255
	ble	.L207
.L206:
	ldr	r1, .L217
	ldr	r2, .L217+4
.L216:
	ldr	r0, .L217+8
	bl	__gnat_raise_exception
.L207:
	bls	.L208
	ldr	r0, .L217+12
	movs	r1, #184
	bl	__gnat_rcheck_CE_Range_Check
.L208:
	ldr	r4, .L217+16
	uxtb	r1, r1
	ldr	r3, [r4, #2048]
	lsls	r2, r3, #31
	bmi	.L209
	bl	instances__i2c_2_hw__recover_controller
.L209:
	ldr	r3, [r4, #2048]
	lsls	r3, r3, #31
	bmi	.L210
	ldr	r1, .L217+20
	ldr	r2, .L217+24
	b	.L216
.L210:
	ldr	r3, [r4, #2072]
	lsls	r2, r3, #16
	bpl	.L211
	bl	instances__i2c_2_hw__recover_controller
.L211:
	ldr	r4, .L217+16
	ldr	r3, [r4, #2072]
	lsls	r3, r3, #16
	bpl	.L212
	ldr	r1, .L217+28
	ldr	r2, .L217+32
	b	.L216
.L212:
	bl	instances__i2c_2_hw__clear_status_flags
	ldr	r3, [sp, #4]
	lsls	r0, r0, #1
	bfi	r3, r0, #0, #10
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #1024
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #2048
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #4096
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	orr	r3, r3, #8192
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #16384
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #32768
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bfi	r3, r1, #16, #8
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #16777216
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bfi	r3, r5, #25, #1
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #67108864
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #-134217728
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	str	r3, [r4, #2052]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L218:
	.align	2
.L217:
	.word	.LC26
	.word	.LANCHOR0+68
	.word	i2c_types__bus_fault
	.word	.LANCHOR0+192
	.word	1073762304
	.word	.LC27
	.word	.LANCHOR0+212
	.word	.LC28
	.word	.LANCHOR0+176
	.fnend
	.size	instances__i2c_2_hw__begin_write, .-instances__i2c_2_hw__begin_write
	.section	.rodata.str1.1
.LC29:
	.ascii	"Begin_Read: invalid length\000"
.LC30:
	.ascii	"Begin_Read: peripheral not enabled\000"
	.text
	.align	2
	.global	instances__i2c_2_hw__begin_read
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__begin_read, %function
instances__i2c_2_hw__begin_read:
	.fnstart
.LFB51:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	.save {r4, r5, lr}
	.pad #12
	mov	r5, r2
	cbz	r1, .L220
	cmp	r1, #255
	ble	.L221
.L220:
	ldr	r1, .L229
	ldr	r2, .L229+4
.L228:
	ldr	r0, .L229+8
	bl	__gnat_raise_exception
.L221:
	bls	.L222
	ldr	r0, .L229+12
	movs	r1, #222
	bl	__gnat_rcheck_CE_Range_Check
.L222:
	ldr	r4, .L229+16
	uxtb	r1, r1
	ldr	r3, [r4, #2048]
	lsls	r2, r3, #31
	bmi	.L223
	bl	instances__i2c_2_hw__recover_controller
.L223:
	ldr	r3, [r4, #2048]
	lsls	r3, r3, #31
	bmi	.L224
	ldr	r1, .L229+20
	ldr	r2, .L229+24
	b	.L228
.L224:
	bl	instances__i2c_2_hw__clear_status_flags
	ldr	r3, [sp, #4]
	lsls	r0, r0, #1
	bfi	r3, r0, #0, #10
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	orr	r3, r3, #1024
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #2048
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #4096
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	orr	r3, r3, #8192
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #16384
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #32768
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bfi	r3, r1, #16, #8
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #16777216
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bfi	r3, r5, #25, #1
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #67108864
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	bic	r3, r3, #-134217728
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	str	r3, [r4, #2052]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L230:
	.align	2
.L229:
	.word	.LC29
	.word	.LANCHOR0+220
	.word	i2c_types__bus_fault
	.word	.LANCHOR0+192
	.word	1073762304
	.word	.LC30
	.word	.LANCHOR0+76
	.fnend
	.size	instances__i2c_2_hw__begin_read, .-instances__i2c_2_hw__begin_read
	.section	.rodata.str1.1
.LC31:
	.ascii	"Send\000"
.LC32:
	.ascii	"Send: timeout waiting for TXIS\000"
	.text
	.align	2
	.global	instances__i2c_2_hw__send
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__send, %function
instances__i2c_2_hw__send:
	.fnstart
.LFB52:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	ldr	r2, .L241
	ldr	r3, .L241+4
	mov	r4, r0
.L233:
	ldr	r1, [r3]
	lsls	r1, r1, #30
	bmi	.L232
	subs	r2, r2, #1
	beq	.L232
	ldr	r1, [r3]
	lsls	r0, r1, #27
	bmi	.L232
	ldr	r1, [r3]
	lsls	r1, r1, #23
	bmi	.L232
	ldr	r1, [r3]
	lsls	r0, r1, #22
	bmi	.L232
	ldr	r1, [r3]
	lsls	r1, r1, #21
	bpl	.L233
.L232:
	ldr	r0, .L241+8
	ldr	r1, .L241+12
	bl	instances__i2c_2_hw__check_errors.constprop.0
	ldr	r2, .L241+16
	ldr	r3, [r2, #2072]
	lsls	r3, r3, #30
	bmi	.L234
	ldr	r1, .L241+20
	ldr	r2, .L241+24
	ldr	r0, .L241+28
	bl	__gnat_raise_exception
.L234:
	ldr	r3, [r2, #2088]
	bfi	r3, r4, #0, #8
	str	r3, [r2, #2088]
	pop	{r4, pc}
.L242:
	.align	2
.L241:
	.word	1000001
	.word	1073764376
	.word	.LC31
	.word	.LANCHOR0+228
	.word	1073762304
	.word	.LC32
	.word	.LANCHOR0+236
	.word	i2c_types__bus_fault
	.fnend
	.size	instances__i2c_2_hw__send, .-instances__i2c_2_hw__send
	.section	.rodata.str1.1
.LC33:
	.ascii	"Recv\000"
.LC34:
	.ascii	"Recv: timeout waiting for RXNE\000"
	.text
	.align	2
	.global	instances__i2c_2_hw__recv
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__recv, %function
instances__i2c_2_hw__recv:
	.fnstart
.LFB53:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	ldr	r2, .L253
	ldr	r3, .L253+4
.L245:
	ldr	r1, [r3]
	lsls	r1, r1, #29
	bmi	.L244
	subs	r2, r2, #1
	beq	.L244
	ldr	r1, [r3]
	lsls	r0, r1, #27
	bmi	.L244
	ldr	r1, [r3]
	lsls	r1, r1, #23
	bmi	.L244
	ldr	r1, [r3]
	lsls	r0, r1, #22
	bmi	.L244
	ldr	r1, [r3]
	lsls	r1, r1, #21
	bpl	.L245
.L244:
	ldr	r0, .L253+8
	ldr	r1, .L253+12
	bl	instances__i2c_2_hw__check_errors.constprop.0
	ldr	r3, .L253+16
	ldr	r2, [r3, #2072]
	lsls	r2, r2, #29
	bmi	.L246
	ldr	r1, .L253+20
	ldr	r2, .L253+24
	ldr	r0, .L253+28
	bl	__gnat_raise_exception
.L246:
	ldr	r0, [r3, #2084]
	uxtb	r0, r0
	pop	{r3, pc}
.L254:
	.align	2
.L253:
	.word	1000001
	.word	1073764376
	.word	.LC33
	.word	.LANCHOR0+228
	.word	1073762304
	.word	.LC34
	.word	.LANCHOR0+236
	.word	i2c_types__bus_fault
	.fnend
	.size	instances__i2c_2_hw__recv, .-instances__i2c_2_hw__recv
	.align	2
	.global	instances__i2c_1__open
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__open, %function
instances__i2c_1__open:
	.fnstart
.LFB63:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	.save {lr}
	.pad #12
	strh	r0, [sp, #4]	@ movhi
	ldr	r0, [sp, #4]
	bl	instances__i2c_2_hw__init
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	b	instances__i2c_2_hw__enable
	.fnend
	.size	instances__i2c_1__open, .-instances__i2c_1__open
	.align	2
	.global	instances__i2c_1__close
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__close, %function
instances__i2c_1__close:
	.fnstart
.LFB64:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	instances__i2c_2_hw__disable
	.fnend
	.size	instances__i2c_1__close, .-instances__i2c_1__close
	.align	2
	.global	instances__i2c_1__reset
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__reset, %function
instances__i2c_1__reset:
	.fnstart
.LFB93:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	clock_tree__reset_i2c2
	.fnend
	.size	instances__i2c_1__reset, .-instances__i2c_1__reset
	.align	2
	.global	instances__i2c_1__recover
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__recover, %function
instances__i2c_1__recover:
	.fnstart
.LFB66:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	instances__i2c_2_hw__recover
	.fnend
	.size	instances__i2c_1__recover, .-instances__i2c_1__recover
	.align	2
	.global	instances__i2c_1__probe
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__probe, %function
instances__i2c_1__probe:
	.fnstart
.LFB67:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	instances__i2c_2_hw__probe
	.fnend
	.size	instances__i2c_1__probe, .-instances__i2c_1__probe
	.align	2
	.global	instances__i2c_1__write
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__write, %function
instances__i2c_1__write:
	.fnstart
.LFB68:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	.save {r3, r4, r5, r6, r7, lr}
	ldrd	r7, r3, [r2]
	cmp	r7, r3
	mov	r6, r1
	mov	r5, r2
	bgt	.L264
	asrs	r2, r3, #31
	subs	r3, r3, r7
	sbc	r2, r2, r7, asr #31
	adds	r1, r3, #1
	adc	r3, r2, #0
	cmp	r1, #-2147483648
	sbcs	r3, r3, #0
	blt	.L261
	ldr	r0, .L266
	movs	r1, #10
	bl	__gnat_rcheck_CE_Range_Check
.L264:
	movs	r1, #0
.L261:
	movs	r2, #1
	bl	instances__i2c_2_hw__begin_write
	ldrd	r4, r5, [r5]
	cmp	r4, r5
	bgt	.L260
	subs	r4, r4, #1
.L263:
	adds	r4, r4, #1
	subs	r3, r4, r7
	ldrb	r0, [r6, r3]	@ zero_extendqisi2
	bl	instances__i2c_2_hw__send
	cmp	r4, r5
	bne	.L263
.L260:
	pop	{r3, r4, r5, r6, r7, pc}
.L267:
	.align	2
.L266:
	.word	.LANCHOR0+244
	.fnend
	.size	instances__i2c_1__write, .-instances__i2c_1__write
	.align	2
	.global	instances__i2c_1__read
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__read, %function
instances__i2c_1__read:
	.fnstart
.LFB69:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	ldrd	r7, r3, [r2]
	cmp	r7, r3
	mov	r6, r1
	mov	r5, r2
	bgt	.L272
	asrs	r2, r3, #31
	subs	r3, r3, r7
	sbc	r2, r2, r7, asr #31
	adds	r1, r3, #1
	adc	r3, r2, #0
	cmp	r1, #-2147483648
	sbcs	r3, r3, #0
	blt	.L269
	ldr	r0, .L274
	movs	r1, #22
	bl	__gnat_rcheck_CE_Range_Check
.L272:
	movs	r1, #0
.L269:
	movs	r2, #1
	bl	instances__i2c_2_hw__begin_read
	ldrd	r4, r8, [r5]
	cmp	r4, r8
	bgt	.L268
	subs	r4, r4, #1
.L271:
	ldr	r0, [r5, #4]
	adds	r4, r4, #1
	subs	r0, r0, r4
	it	ne
	movne	r0, #1
	bl	instances__i2c_2_hw__recv
	subs	r3, r4, r7
	cmp	r4, r8
	strb	r0, [r6, r3]
	bne	.L271
.L268:
	pop	{r4, r5, r6, r7, r8, pc}
.L275:
	.align	2
.L274:
	.word	.LANCHOR0+244
	.fnend
	.size	instances__i2c_1__read, .-instances__i2c_1__read
	.align	2
	.global	instances__i2c_1__write_read
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__write_read, %function
instances__i2c_1__write_read:
	.fnstart
.LFB70:
	@ args = 12, pretend = 8, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.pad #8
	sub	sp, sp, #8
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r1
	ldrd	fp, r1, [r2]
	ldr	r8, [sp, #48]
	str	r3, [sp, #44]
	cmp	fp, r1
	ldr	r7, [r8]
	mov	r5, r0
	mov	r9, r2
	mov	r6, r3
	bgt	.L283
	asrs	r3, r1, #31
	subs	r1, r1, fp
	sbc	r3, r3, fp, asr #31
	adds	r1, r1, #1
	adc	r3, r3, #0
	cmp	r1, #-2147483648
	sbcs	r3, r3, #0
	blt	.L277
	movs	r1, #36
.L287:
	ldr	r0, .L288
	bl	__gnat_rcheck_CE_Range_Check
.L283:
	movs	r1, #0
.L277:
	movs	r2, #0
	mov	r0, r5
	bl	instances__i2c_2_hw__begin_write
	ldrd	r4, r9, [r9]
	cmp	r4, r9
	bgt	.L278
	subs	r4, r4, #1
.L279:
	adds	r4, r4, #1
	sub	r3, r4, fp
	ldrb	r0, [r10, r3]	@ zero_extendqisi2
	bl	instances__i2c_2_hw__send
	cmp	r4, r9
	bne	.L279
.L278:
	ldrd	r2, r1, [r8]
	cmp	r1, r2
	blt	.L284
	asrs	r3, r1, #31
	subs	r1, r1, r2
	sbc	r3, r3, r2, asr #31
	adds	r1, r1, #1
	adc	r3, r3, #0
	cmp	r1, #-2147483648
	sbcs	r3, r3, #0
	blt	.L280
	movs	r1, #41
	b	.L287
.L284:
	movs	r1, #0
.L280:
	mov	r0, r5
	movs	r2, #1
	bl	instances__i2c_2_hw__begin_read
	ldrd	r4, r5, [r8]
	cmp	r4, r5
	bgt	.L276
	subs	r4, r4, #1
.L282:
	ldr	r0, [r8, #4]
	adds	r4, r4, #1
	subs	r0, r0, r4
	it	ne
	movne	r0, #1
	bl	instances__i2c_2_hw__recv
	subs	r3, r4, r7
	cmp	r4, r5
	strb	r0, [r6, r3]
	bne	.L282
.L276:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	sp, sp, #8
	bx	lr
.L289:
	.align	2
.L288:
	.word	.LANCHOR0+244
	.fnend
	.size	instances__i2c_1__write_read, .-instances__i2c_1__write_read
	.global	instances__i2c_2_hw__periph
	.global	instances__spi_1_hw__periph
	.global	instances__usart_2__periph
	.global	instances_E
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC15:
	.ascii	"stm32g431_usart.adb"
	.space	1
	.type	CSWTCH.295, %object
	.size	CSWTCH.295, 48
CSWTCH.295:
	.word	1200
	.word	2400
	.word	4800
	.word	9600
	.word	19200
	.word	38400
	.word	57600
	.word	115200
	.word	230400
	.word	460800
	.word	921600
	.word	1000000
.LC0:
	.word	1
	.word	27
.LC1:
	.word	1
	.word	34
.LC18:
	.ascii	"usart_data.adb"
	.space	1
	.space	1
.LC2:
	.word	1
	.word	24
.LC20:
	.ascii	"stm32g431_spi.adb"
	.space	1
	.space	2
	.type	CSWTCH.298, %object
	.size	CSWTCH.298, 32
CSWTCH.298:
	.word	100000
	.word	400000
	.word	1000000
	.word	2000000
	.word	4000000
	.word	8000000
	.word	10000000
	.word	20000000
.LC3:
	.word	1
	.word	53
.LC4:
	.word	1
	.word	32
.LC5:
	.word	1
	.word	21
.LC6:
	.word	1
	.word	22
.LC25:
	.ascii	"stm32g431_i2c.adb"
	.space	1
	.space	2
.LC7:
	.word	1
	.word	35
.LC8:
	.word	1
	.word	26
.LC9:
	.word	1
	.word	4
.LC10:
	.word	1
	.word	30
.LC35:
	.ascii	"i2c_data.adb"
	.space	1
	.space	3
	.type	instances__i2c_2_hw__periph, %object
	.size	instances__i2c_2_hw__periph, 4
instances__i2c_2_hw__periph:
	.word	1073764352
	.type	instances__spi_1_hw__periph, %object
	.size	instances__spi_1_hw__periph, 4
instances__spi_1_hw__periph:
	.word	1073819648
	.type	instances__usart_2__periph, %object
	.size	instances__usart_2__periph, 4
instances__usart_2__periph:
	.word	1073759232
	.data
	.align	1
	.type	instances_E, %object
	.size	instances_E, 2
instances_E:
	.space	2
	.ident	"GCC: (Debian 14.2.0-19) 14.2.0"
	.section	.note.GNU-stack,"",%progbits
