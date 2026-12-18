	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.file	"instances.ads"
	.text
	.section	.text.instances__spi_1_hw__is_enabled,"ax",%progbits
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__is_enabled, %function
instances__spi_1_hw__is_enabled:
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
	.size	instances__spi_1_hw__is_enabled, .-instances__spi_1_hw__is_enabled
	.section	.text.instances__i2c_2_hw__clear_status_flags,"ax",%progbits
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__clear_status_flags, %function
instances__i2c_2_hw__clear_status_flags:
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
	.size	instances__i2c_2_hw__clear_status_flags, .-instances__i2c_2_hw__clear_status_flags
	.section	.text.instances__i2c_2_hw__recover_controller,"ax",%progbits
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__recover_controller, %function
instances__i2c_2_hw__recover_controller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L8
	ldr	r2, [r3, #2048]
	bic	r2, r2, #1
	str	r2, [r3, #2048]
	ldr	r2, [r3, #2048]
	orr	r2, r2, #1
	str	r2, [r3, #2048]
	b	instances__i2c_2_hw__clear_status_flags
.L9:
	.align	2
.L8:
	.word	1073762304
	.size	instances__i2c_2_hw__recover_controller, .-instances__i2c_2_hw__recover_controller
	.section	.rodata.instances__i2c_2_hw__check_errors.constprop.0.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	": NACK\000"
.LC12:
	.ascii	": bus error\000"
.LC13:
	.ascii	": arbitration lost\000"
.LC14:
	.ascii	": overrun\000"
	.section	.text.instances__i2c_2_hw__check_errors.constprop.0,"ax",%progbits
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__check_errors.constprop.0, %function
instances__i2c_2_hw__check_errors.constprop.0:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r3, .L18
	sub	sp, sp, #36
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
	add	r0, sp, #8
	mov	r1, sp
	str	r3, [sp, #4]
	bl	ada__exceptions__call_last_chance_handler_with_message
.L11:
	ldr	r2, [r3, #2072]
	lsls	r1, r2, #23
	bpl	.L12
	ldr	r2, .L18+8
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
	ldr	r3, .L18+12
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
	ldr	r2, .L18+16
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
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.size	instances__i2c_2_hw__check_errors.constprop.0, .-instances__i2c_2_hw__check_errors.constprop.0
	.section	.text.instances__usart_2__is_enabled,"ax",%progbits
	.align	2
	.global	instances__usart_2__is_enabled
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__is_enabled, %function
instances__usart_2__is_enabled:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1073758208
	ldr	r0, [r3, #1024]
	and	r0, r0, #1
	bx	lr
	.size	instances__usart_2__is_enabled, .-instances__usart_2__is_enabled
	.section	.rodata.instances__usart_2__init.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"Init: HSI16 clock not ready\000"
	.section	.text.instances__usart_2__init,"ax",%progbits
	.align	2
	.global	instances__usart_2__init
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__init, %function
instances__usart_2__init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #12
	mov	r5, r0
	bls	.L22
	movs	r1, #47
.L46:
	ldr	r0, .L47
	bl	__gnat_last_chance_handler
.L22:
	itet	ne
	ldrne	r2, .L47+4
	ldreq	r4, .L47+8
	ldrne	r4, [r2, r3, lsl #2]
	ldr	r3, .L47+12
	ldr	r2, [r3]
	orr	r2, r2, #256
	str	r2, [r3]
	ldr	r2, [r3]
	orr	r2, r2, #512
	str	r2, [r3]
	ldr	r2, .L47+16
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
	ldr	r0, .L47+20
	ldr	r1, .L47+24
	bl	ada__exceptions__call_last_chance_handler_with_message
.L26:
	bl	clock_tree__enable_usart2
	bl	clock_tree__get_usart2_clock
	mov	r3, #1073758208
	ldr	r2, [r3, #1024]
	bic	r2, r2, #1
	str	r2, [r3, #1024]
	ldr	r2, [r3, #1024]
	bic	r2, r2, #32768
	str	r2, [r3, #1024]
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
	mov	r3, #0
	blt	.L28
	movw	r1, #4095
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
	ldrb	r2, [r5, #2]	@ zero_extendqisi2
	subs	r2, r2, #0
	it	ne
	movne	r2, #1
	ldr	r1, [r3, #1024]
	bfi	r1, r2, #10, #1
	str	r1, [r3, #1024]
	ldrb	r2, [r5, #2]	@ zero_extendqisi2
	subs	r4, r2, #2
	rsbs	r2, r4, #0
	adcs	r2, r2, r4
	ldr	r1, [r3, #1024]
	bfi	r1, r2, #9, #1
	str	r1, [r3, #1024]
	ldrb	r2, [r5, #1]	@ zero_extendqisi2
	cmp	r2, #2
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
	b	.L46
.L31:
	uxth	r1, r2
.L30:
	cmp	r3, #15
	bgt	.L41
	bls	.L29
	movs	r1, #42
	b	.L46
.L40:
	movw	r1, #4095
	b	.L30
.L41:
	movs	r2, #15
	b	.L32
.L33:
	cbz	r2, .L34
	cmp	r2, #1
	beq	.L35
	ldr	r2, [r3, #1024]
	orr	r2, r2, #4096
	b	.L45
.L34:
	ldr	r1, [r3, #1024]
	bfi	r1, r2, #12, #1
	str	r1, [r3, #1024]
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
	ldrb	r2, [r5, #4]	@ zero_extendqisi2
	subs	r1, r2, #1
	rsbs	r2, r1, #0
	adcs	r2, r2, r1
	ldr	r1, [r3, #1032]
	bfi	r1, r2, #8, #1
	str	r1, [r3, #1032]
	ldrb	r2, [r5, #4]	@ zero_extendqisi2
	subs	r0, r2, #1
	rsbs	r2, r0, #0
	adcs	r2, r2, r0
	ldr	r1, [r3, #1032]
	bfi	r1, r2, #9, #1
	str	r1, [r3, #1032]
	pop	{r3, r4, r5, pc}
.L35:
	ldr	r2, [r3, #1024]
	bic	r2, r2, #4096
.L45:
	str	r2, [r3, #1024]
	ldr	r2, [r3, #1024]
	bic	r2, r2, #268435456
	b	.L44
.L48:
	.align	2
.L47:
	.word	.LANCHOR0
	.word	CSWTCH.242
	.word	2000000
	.word	1073876992
	.word	1000001
	.word	.LC16
	.word	.LANCHOR0+20
	.size	instances__usart_2__init, .-instances__usart_2__init
	.section	.rodata.instances__usart_2__enable.str1.1,"aMS",%progbits,1
.LC17:
	.ascii	"Enable: peripheral not initialized\000"
	.section	.text.instances__usart_2__enable,"ax",%progbits
	.align	2
	.global	instances__usart_2__enable
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__enable, %function
instances__usart_2__enable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, #1073758208
	ldr	r2, [r3, #1036]
	uxth	r2, r2
	cmp	r2, #15
	bhi	.L50
	ldr	r0, .L51
	ldr	r1, .L51+4
	bl	ada__exceptions__call_last_chance_handler_with_message
.L50:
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
.L52:
	.align	2
.L51:
	.word	.LC17
	.word	.LANCHOR0+28
	.size	instances__usart_2__enable, .-instances__usart_2__enable
	.section	.text.instances__usart_2__disable,"ax",%progbits
	.align	2
	.global	instances__usart_2__disable
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__disable, %function
instances__usart_2__disable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, #1073758208
	ldr	r3, [r2, #1024]
	bic	r3, r3, #1
	str	r3, [r2, #1024]
	bx	lr
	.size	instances__usart_2__disable, .-instances__usart_2__disable
	.section	.text.instances__usart_2__reset,"ax",%progbits
	.align	2
	.global	instances__usart_2__reset
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__reset, %function
instances__usart_2__reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	clock_tree__reset_usart2
	.size	instances__usart_2__reset, .-instances__usart_2__reset
	.section	.text.instances__usart_2__tx_push,"ax",%progbits
	.align	2
	.global	instances__usart_2__tx_push
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__tx_push, %function
instances__usart_2__tx_push:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r1, r0
	bl	instances__usart_2__is_enabled
	cbz	r0, .L57
	ldr	r3, .L63
	ldr	r4, .L63+4
	mov	r2, #1073758208
.L56:
	ldr	r5, [r4]
	lsls	r5, r5, #24
	bmi	.L58
	subs	r3, r3, #1
	bne	.L56
	mov	r0, r3
	b	.L57
.L58:
	ldr	r3, [r2, #1064]
	bfi	r3, r1, #0, #9
	str	r3, [r2, #1064]
.L57:
	pop	{r3, r4, r5, pc}
.L64:
	.align	2
.L63:
	.word	1000000
	.word	1073759260
	.size	instances__usart_2__tx_push, .-instances__usart_2__tx_push
	.section	.text.instances__usart_2__rx_pop,"ax",%progbits
	.align	2
	.global	instances__usart_2__rx_pop
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__usart_2__rx_pop, %function
instances__usart_2__rx_pop:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	bl	instances__usart_2__is_enabled
	movs	r2, #0
	mov	r3, r0
	cbz	r0, .L66
	mov	r1, #1073758208
	ldr	r0, [r1, #1052]
	lsls	r0, r0, #26
	bpl	.L68
	ldr	r2, [r1, #1060]
	ubfx	r2, r2, #0, #9
	cmp	r2, #255
	bls	.L67
	ldr	r0, .L72
	movs	r1, #191
	bl	__gnat_last_chance_handler
.L67:
	uxtb	r2, r2
.L66:
	movs	r0, #0
	bfi	r0, r2, #0, #8
	bfi	r0, r3, #8, #8
	add	sp, sp, #20
	@ sp needed
	pop	{pc}
.L68:
	mov	r3, r2
	b	.L66
.L73:
	.align	2
.L72:
	.word	.LANCHOR0
	.size	instances__usart_2__rx_pop, .-instances__usart_2__rx_pop
	.section	.text.instances__console__open,"ax",%progbits
	.align	2
	.global	instances__console__open
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__console__open, %function
instances__console__open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	clock_tree__reset_usart2
	mov	r0, r4
	bl	instances__usart_2__init
	pop	{r4, lr}
	b	instances__usart_2__enable
	.size	instances__console__open, .-instances__console__open
	.section	.text.instances__console__close,"ax",%progbits
	.align	2
	.global	instances__console__close
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__console__close, %function
instances__console__close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	instances__usart_2__disable
	.size	instances__console__close, .-instances__console__close
	.section	.text.instances__console__write,"ax",%progbits
	.align	2
	.global	instances__console__write
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__console__write, %function
instances__console__write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldrd	r6, r7, [r1]
	cmp	r7, r6
	mov	r9, r0
	blt	.L80
	subs	r5, r6, #1
	movs	r4, #0
	mvn	r8, #-2147483648
.L79:
	adds	r5, r5, #1
	subs	r3, r5, r6
	ldrb	r0, [r9, r3]	@ zero_extendqisi2
	bl	instances__usart_2__tx_push
	cbz	r0, .L76
	cmp	r4, r8
	bne	.L78
	ldr	r0, .L85
	movs	r1, #17
	bl	__gnat_last_chance_handler
.L78:
	cmp	r5, r7
	add	r4, r4, #1
	bne	.L79
.L76:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L80:
	movs	r4, #0
	b	.L76
.L86:
	.align	2
.L85:
	.word	.LANCHOR0+36
	.size	instances__console__write, .-instances__console__write
	.section	.rodata.instances__console__read.str1.1,"aMS",%progbits,1
.LC19:
	.ascii	"Read: zero-length buffer\000"
	.section	.text.instances__console__read,"ax",%progbits
	.align	2
	.global	instances__console__read
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__console__read, %function
instances__console__read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldrd	r6, r7, [r1]
	cmp	r7, r6
	mov	r9, r0
	bge	.L88
	ldr	r0, .L96
	ldr	r1, .L96+4
	bl	ada__exceptions__call_last_chance_handler_with_message
.L88:
	subs	r5, r6, #1
	movs	r4, #0
	mvn	r8, #-2147483648
.L91:
	bl	instances__usart_2__rx_pop
	tst	r0, #65280
	beq	.L87
	adds	r5, r5, #1
	subs	r3, r5, r6
	cmp	r4, r8
	strb	r0, [r9, r3]
	bne	.L90
	ldr	r0, .L96+8
	movs	r1, #37
	bl	__gnat_last_chance_handler
.L90:
	cmp	r5, r7
	add	r4, r4, #1
	bne	.L91
.L87:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L97:
	.align	2
.L96:
	.word	.LC19
	.word	.LANCHOR0+52
	.word	.LANCHOR0+36
	.size	instances__console__read, .-instances__console__read
	.section	.rodata.instances__spi_1_hw__init.str1.1,"aMS",%progbits,1
.LC21:
	.ascii	"stm32g431_spi.adb:39 instantiated at instances.ads:"
	.ascii	"30\000"
	.section	.text.instances__spi_1_hw__init,"ax",%progbits
	.align	2
	.global	instances__spi_1_hw__init
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__init, %function
instances__spi_1_hw__init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	clock_tree__get_spi1_clock
	mov	r5, r0
	bl	clock_tree__enable_spi1
	ldr	r3, .L112
	ldr	r2, [r3]
	bic	r2, r2, #64
	str	r2, [r3]
	ldrb	r2, [r4]	@ zero_extendqisi2
	subs	r0, r2, #1
	rsbs	r2, r0, #0
	adcs	r2, r2, r0
	ldr	r1, [r3]
	bfi	r1, r2, #1, #1
	str	r1, [r3]
	ldrb	r2, [r4, #1]	@ zero_extendqisi2
	add	ip, r2, #-1
	rsbs	r2, ip, #0
	adc	r2, r2, ip
	ldr	r1, [r3]
	bfi	r1, r2, #0, #1
	str	r1, [r3]
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #8
	bls	.L99
	movs	r1, #21
.L111:
	ldr	r0, .L112+4
	bl	__gnat_last_chance_handler
.L99:
	itet	ne
	ldrne	r2, .L112+8
	ldreq	r1, .L112+12
	ldrne	r1, [r2, r3, lsl #2]
	movs	r2, #0
	movs	r3, #2
.L105:
	sdiv	r0, r5, r3
	cmp	r0, r1
	bgt	.L101
	ldr	r3, .L112
	ldr	r1, [r3]
	bfi	r1, r2, #3, #3
	str	r1, [r3]
	ldrb	r2, [r4, #3]	@ zero_extendqisi2
	subs	r1, r2, #1
	rsbs	r2, r1, #0
	adcs	r2, r2, r1
	ldr	r1, [r3]
	bfi	r1, r2, #7, #1
	str	r1, [r3]
	ldrb	r2, [r4, #2]	@ zero_extendqisi2
	cmp	r2, #1
	bls	.L110
	movs	r1, #65
	b	.L111
.L101:
	cmn	r3, #1073741824
	bpl	.L104
	movs	r1, #37
	b	.L111
.L104:
	adds	r2, r2, #1
	cmp	r2, #8
	lsl	r3, r3, #1
	bne	.L105
	ldr	r0, .L112+16
	ldr	r1, .L112+20
	bl	ada__exceptions__call_last_chance_handler_with_message
.L110:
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
.L113:
	.align	2
.L112:
	.word	1073819648
	.word	.LANCHOR0+60
	.word	CSWTCH.248
	.word	40000000
	.word	.LC21
	.word	.LANCHOR0+80
	.size	instances__spi_1_hw__init, .-instances__spi_1_hw__init
	.section	.text.instances__spi_1_hw__enable,"ax",%progbits
	.align	2
	.global	instances__spi_1_hw__enable
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__enable, %function
instances__spi_1_hw__enable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L115
	ldr	r3, [r2]
	orr	r3, r3, #64
	str	r3, [r2]
	bx	lr
.L116:
	.align	2
.L115:
	.word	1073819648
	.size	instances__spi_1_hw__enable, .-instances__spi_1_hw__enable
	.section	.text.instances__spi_1_hw__disable,"ax",%progbits
	.align	2
	.global	instances__spi_1_hw__disable
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__disable, %function
instances__spi_1_hw__disable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L120
	ldr	r1, .L120+4
.L118:
	ldr	r3, [r1]
	lsls	r3, r3, #24
	bmi	.L118
	ldr	r3, [r2]
	bic	r3, r3, #64
	str	r3, [r2]
	bx	lr
.L121:
	.align	2
.L120:
	.word	1073819648
	.word	1073819656
	.size	instances__spi_1_hw__disable, .-instances__spi_1_hw__disable
	.section	.text.instances__spi_1_hw__reset,"ax",%progbits
	.align	2
	.global	instances__spi_1_hw__reset
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__reset, %function
instances__spi_1_hw__reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	clock_tree__reset_spi1
	.size	instances__spi_1_hw__reset, .-instances__spi_1_hw__reset
	.section	.text.instances__spi_1_hw__tx_push,"ax",%progbits
	.align	2
	.global	instances__spi_1_hw__tx_push
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__tx_push, %function
instances__spi_1_hw__tx_push:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r2, r0
	bl	instances__spi_1_hw__is_enabled
	cbz	r0, .L125
	ldr	r3, .L131
	ldr	r1, .L131+4
.L124:
	ldr	r4, [r1]
	lsls	r4, r4, #30
	bmi	.L126
	subs	r3, r3, #1
	bne	.L124
	mov	r0, r3
	b	.L125
.L126:
	ldr	r3, .L131+8
	strb	r2, [r3, #12]
.L125:
	pop	{r4, pc}
.L132:
	.align	2
.L131:
	.word	1000000
	.word	1073819656
	.word	1073819648
	.size	instances__spi_1_hw__tx_push, .-instances__spi_1_hw__tx_push
	.section	.text.instances__spi_1_hw__rx_pop,"ax",%progbits
	.align	2
	.global	instances__spi_1_hw__rx_pop
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__rx_pop, %function
instances__spi_1_hw__rx_pop:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	bl	instances__spi_1_hw__is_enabled
	mov	r2, r0
	cbz	r0, .L135
	ldr	r1, .L137
	ldr	r3, [r1, #8]
	ands	r3, r3, #1
	beq	.L136
	ldrb	r3, [r1, #12]	@ zero_extendqisi2
.L134:
	movs	r0, #0
	bfi	r0, r3, #0, #8
	bfi	r0, r2, #8, #8
	add	sp, sp, #12
	@ sp needed
	pop	{pc}
.L135:
	mov	r3, r0
	b	.L134
.L136:
	mov	r2, r3
	b	.L134
.L138:
	.align	2
.L137:
	.word	1073819648
	.size	instances__spi_1_hw__rx_pop, .-instances__spi_1_hw__rx_pop
	.section	.rodata.instances__spi_1_hw__transfer.str1.1,"aMS",%progbits,1
.LC22:
	.ascii	"Transfer: peripheral not enabled\000"
.LC23:
	.ascii	"Transfer: TXE timeout\000"
.LC24:
	.ascii	"Transfer: RXNE timeout\000"
	.section	.text.instances__spi_1_hw__transfer,"ax",%progbits
	.align	2
	.global	instances__spi_1_hw__transfer
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1_hw__transfer, %function
instances__spi_1_hw__transfer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r1, r0
	bl	instances__spi_1_hw__is_enabled
	cbnz	r0, .L144
	ldr	r0, .L148
	ldr	r1, .L148+4
.L147:
	bl	ada__exceptions__call_last_chance_handler_with_message
.L144:
	ldr	r3, .L148+8
	ldr	r2, .L148+12
.L140:
	ldr	r0, [r2]
	lsls	r0, r0, #30
	bmi	.L141
	subs	r3, r3, #1
	bne	.L140
	ldr	r0, .L148+16
	ldr	r1, .L148+20
	b	.L147
.L141:
	ldr	r3, .L148+24
	strb	r1, [r3, #12]
	ldr	r3, .L148+8
.L143:
	ldr	r1, [r2]
	lsls	r1, r1, #31
	bmi	.L142
	subs	r3, r3, #1
	bne	.L143
	ldr	r0, .L148+28
	ldr	r1, .L148+32
	b	.L147
.L142:
	ldr	r3, .L148+24
	ldrb	r0, [r3, #12]	@ zero_extendqisi2
	pop	{r3, pc}
.L149:
	.align	2
.L148:
	.word	.LC22
	.word	.LANCHOR0+88
	.word	1000000
	.word	1073819656
	.word	.LC23
	.word	.LANCHOR0+96
	.word	1073819648
	.word	.LC24
	.word	.LANCHOR0+104
	.size	instances__spi_1_hw__transfer, .-instances__spi_1_hw__transfer
	.section	.text.instances__spi_1__open,"ax",%progbits
	.align	2
	.global	instances__spi_1__open
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1__open, %function
instances__spi_1__open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	instances__spi_1_hw__init
	pop	{r3, lr}
	b	instances__spi_1_hw__enable
	.size	instances__spi_1__open, .-instances__spi_1__open
	.section	.text.instances__spi_1__close,"ax",%progbits
	.align	2
	.global	instances__spi_1__close
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1__close, %function
instances__spi_1__close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	instances__spi_1_hw__disable
	.size	instances__spi_1__close, .-instances__spi_1__close
	.section	.text.instances__spi_1__reset,"ax",%progbits
	.align	2
	.global	instances__spi_1__reset
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1__reset, %function
instances__spi_1__reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	instances__spi_1_hw__disable
	pop	{r3, lr}
	b	clock_tree__reset_spi1
	.size	instances__spi_1__reset, .-instances__spi_1__reset
	.section	.text.instances__spi_1__write,"ax",%progbits
	.align	2
	.global	instances__spi_1__write
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1__write, %function
instances__spi_1__write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrd	r6, r2, [r1]
	cmp	r6, r2
	mov	r5, r1
	bgt	.L153
	subs	r4, r6, #1
	subs	r6, r0, r6
.L155:
	adds	r4, r4, #1
	ldrb	r0, [r6, r4]	@ zero_extendqisi2
	bl	instances__spi_1_hw__transfer
	ldr	r3, [r5, #4]
	cmp	r4, r3
	bne	.L155
.L153:
	pop	{r4, r5, r6, pc}
	.size	instances__spi_1__write, .-instances__spi_1__write
	.section	.text.instances__spi_1__read,"ax",%progbits
	.align	2
	.global	instances__spi_1__read
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__spi_1__read, %function
instances__spi_1__read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrd	r5, r6, [r1]
	cmp	r5, r6
	bgt	.L157
	subs	r4, r5, #1
	subs	r5, r0, r5
.L159:
	movs	r0, #255
	bl	instances__spi_1_hw__transfer
	adds	r4, r4, #1
	cmp	r4, r6
	strb	r0, [r5, r4]
	bne	.L159
.L157:
	pop	{r4, r5, r6, pc}
	.size	instances__spi_1__read, .-instances__spi_1__read
	.section	.text.instances__i2c_2_hw__init,"ax",%progbits
	.align	2
	.global	instances__i2c_2_hw__init
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__init, %function
instances__i2c_2_hw__init:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, .L173
	strh	r0, [sp, #4]	@ movhi
	uxtb	r4, r0
	ldr	r2, [r3]
	orr	r2, r2, #256
	str	r2, [r3]
	ldr	r2, [r3]
	orr	r2, r2, #512
	str	r2, [r3]
	ldr	r2, .L173+4
.L163:
	ldr	r1, [r3]
	lsls	r1, r1, #21
	bmi	.L162
	subs	r2, r2, #1
	bne	.L163
.L162:
	ldr	r3, [r3]
	lsls	r3, r3, #21
	bmi	.L164
	ldr	r0, .L173+8
	ldr	r1, .L173+12
	bl	ada__exceptions__call_last_chance_handler_with_message
.L164:
	bl	clock_tree__enable_i2c2
	bl	clock_tree__reset_i2c2
	bl	clock_tree__select_i2c2_hsi16
	ldr	r3, .L173+16
	ldr	r2, [r3, #2048]
	bic	r2, r2, #1
	str	r2, [r3, #2048]
	cmp	r4, #2
	bls	.L165
	ldr	r0, .L173+20
	movs	r1, #73
	bl	__gnat_last_chance_handler
.L165:
	cbz	r4, .L166
	cmp	r4, #1
	beq	.L167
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
	b	.L172
.L166:
	ldr	r2, [r3, #2064]
	movs	r1, #3
	bfi	r2, r1, #28, #4
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r1, #4
	bfi	r2, r1, #20, #4
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r1, #2
	bfi	r2, r1, #16, #4
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r1, #15
	bfi	r2, r1, #8, #8
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r1, #19
.L172:
	bfi	r2, r1, #0, #8
	str	r2, [r3, #2064]
	ldr	r1, .L173+16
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
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L167:
	ldr	r2, [r3, #2064]
	bfi	r2, r4, #28, #4
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r1, #3
	bfi	r2, r1, #20, #4
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r0, #2
	bfi	r2, r0, #16, #4
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	bfi	r2, r1, #8, #8
	str	r2, [r3, #2064]
	ldr	r2, [r3, #2064]
	movs	r1, #9
	b	.L172
.L174:
	.align	2
.L173:
	.word	1073876992
	.word	1000001
	.word	.LC16
	.word	.LANCHOR0+20
	.word	1073762304
	.word	.LANCHOR0+112
	.size	instances__i2c_2_hw__init, .-instances__i2c_2_hw__init
	.section	.text.instances__i2c_2_hw__enable,"ax",%progbits
	.align	2
	.global	instances__i2c_2_hw__enable
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__enable, %function
instances__i2c_2_hw__enable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L176
	ldr	r3, [r2, #2048]
	orr	r3, r3, #1
	str	r3, [r2, #2048]
	bx	lr
.L177:
	.align	2
.L176:
	.word	1073762304
	.size	instances__i2c_2_hw__enable, .-instances__i2c_2_hw__enable
	.section	.text.instances__i2c_2_hw__disable,"ax",%progbits
	.align	2
	.global	instances__i2c_2_hw__disable
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__disable, %function
instances__i2c_2_hw__disable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L179
	ldr	r3, [r2, #2048]
	bic	r3, r3, #1
	str	r3, [r2, #2048]
	bx	lr
.L180:
	.align	2
.L179:
	.word	1073762304
	.size	instances__i2c_2_hw__disable, .-instances__i2c_2_hw__disable
	.section	.text.instances__i2c_2_hw__reset,"ax",%progbits
	.align	2
	.global	instances__i2c_2_hw__reset
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__reset, %function
instances__i2c_2_hw__reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	clock_tree__reset_i2c2
	.size	instances__i2c_2_hw__reset, .-instances__i2c_2_hw__reset
	.section	.text.instances__i2c_2_hw__recover,"ax",%progbits
	.align	2
	.global	instances__i2c_2_hw__recover
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__recover, %function
instances__i2c_2_hw__recover:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	instances__i2c_2_hw__disable
	bl	clock_tree__reset_i2c2
	pop	{r3, lr}
	b	instances__i2c_2_hw__enable
	.size	instances__i2c_2_hw__recover, .-instances__i2c_2_hw__recover
	.section	.text.instances__i2c_2_hw__probe,"ax",%progbits
	.align	2
	.global	instances__i2c_2_hw__probe
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__probe, %function
instances__i2c_2_hw__probe:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldr	r4, .L196
	ldr	r3, [r4, #2048]
	lsls	r3, r3, #31
	bmi	.L184
	bl	instances__i2c_2_hw__recover_controller
.L184:
	ldr	r1, [r4, #2048]
	ands	r1, r1, #1
	beq	.L185
	ldr	r3, [r4, #2072]
	lsls	r4, r3, #16
	bpl	.L186
	bl	instances__i2c_2_hw__recover_controller
.L186:
	ldr	r4, .L196
	ldr	r3, [r4, #2072]
	tst	r3, #32768
	mov	r1, #0
	bne	.L185
	bl	instances__i2c_2_hw__clear_status_flags
	str	r1, [sp]
	ldr	r3, [sp]
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	lsls	r0, r0, #1
	bfi	r3, r0, #0, #10
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	bfi	r3, r1, #10, #1
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	bfi	r3, r1, #11, #1
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	bfi	r3, r1, #12, #1
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	orr	r3, r3, #8192
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	bfi	r3, r1, #14, #1
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	bfi	r3, r1, #15, #1
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	bfi	r3, r1, #16, #8
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	bfi	r3, r1, #24, #1
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	orr	r3, r3, #33554432
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	bfi	r3, r1, #26, #1
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	bfi	r3, r1, #27, #5
	str	r3, [sp, #12]
	ldr	r3, [sp, #12]
	str	r3, [r4, #2052]
	ldr	r3, .L196+4
	ldr	r2, .L196+8
.L188:
	ldr	r1, [r2]
	lsls	r0, r1, #26
	bmi	.L187
	ldr	r1, [r2]
	lsls	r1, r1, #27
	bmi	.L187
	subs	r3, r3, #1
	bne	.L188
.L187:
	ldr	r3, .L196
	ldr	r2, [r3, #2072]
	lsls	r2, r2, #27
	bmi	.L191
	ldr	r1, [r3, #2072]
	ubfx	r1, r1, #5, #1
.L189:
	bl	instances__i2c_2_hw__clear_status_flags
.L185:
	mov	r0, r1
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L191:
	movs	r1, #0
	b	.L189
.L197:
	.align	2
.L196:
	.word	1073762304
	.word	1000001
	.word	1073764376
	.size	instances__i2c_2_hw__probe, .-instances__i2c_2_hw__probe
	.section	.rodata.instances__i2c_2_hw__begin_write.str1.1,"aMS",%progbits,1
.LC26:
	.ascii	"Begin_Write: invalid length\000"
.LC27:
	.ascii	"Begin_Write: peripheral not enabled\000"
.LC28:
	.ascii	"Begin_Write: bus busy\000"
	.section	.text.instances__i2c_2_hw__begin_write,"ax",%progbits
	.align	2
	.global	instances__i2c_2_hw__begin_write
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__begin_write, %function
instances__i2c_2_hw__begin_write:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r2
	sub	sp, sp, #20
	cbz	r1, .L199
	cmp	r1, #255
	ble	.L200
.L199:
	ldr	r0, .L210
	ldr	r1, .L210+4
.L209:
	bl	ada__exceptions__call_last_chance_handler_with_message
.L200:
	bls	.L201
	ldr	r0, .L210+8
	movs	r1, #184
	bl	__gnat_last_chance_handler
.L201:
	ldr	r4, .L210+12
	ldr	r3, [r4, #2048]
	lsls	r2, r3, #31
	bmi	.L202
	bl	instances__i2c_2_hw__recover_controller
.L202:
	ldr	r3, [r4, #2048]
	lsls	r3, r3, #31
	bmi	.L203
	ldr	r0, .L210+16
	ldr	r1, .L210+20
	b	.L209
.L203:
	ldr	r3, [r4, #2072]
	lsls	r2, r3, #16
	bpl	.L204
	bl	instances__i2c_2_hw__recover_controller
.L204:
	ldr	r4, .L210+12
	ldr	r3, [r4, #2072]
	lsls	r3, r3, #16
	bpl	.L205
	ldr	r0, .L210+24
	ldr	r1, .L210+28
	b	.L209
.L205:
	bl	instances__i2c_2_hw__clear_status_flags
	movs	r3, #0
	str	r3, [sp]
	ldr	r2, [sp]
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	lsls	r0, r0, #1
	bfi	r2, r0, #0, #10
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #10, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #11, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #12, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	orr	r2, r2, #8192
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #14, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #15, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r1, #16, #8
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #24, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r5, #25, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #26, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #27, #5
	str	r2, [sp, #12]
	ldr	r3, [sp, #12]
	str	r3, [r4, #2052]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L211:
	.align	2
.L210:
	.word	.LC26
	.word	.LANCHOR0+20
	.word	.LANCHOR0+112
	.word	1073762304
	.word	.LC27
	.word	.LANCHOR0+132
	.word	.LC28
	.word	.LANCHOR0+96
	.size	instances__i2c_2_hw__begin_write, .-instances__i2c_2_hw__begin_write
	.section	.rodata.instances__i2c_2_hw__begin_read.str1.1,"aMS",%progbits,1
.LC29:
	.ascii	"Begin_Read: invalid length\000"
.LC30:
	.ascii	"Begin_Read: peripheral not enabled\000"
	.section	.text.instances__i2c_2_hw__begin_read,"ax",%progbits
	.align	2
	.global	instances__i2c_2_hw__begin_read
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__begin_read, %function
instances__i2c_2_hw__begin_read:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r2
	sub	sp, sp, #20
	cbz	r1, .L213
	cmp	r1, #255
	ble	.L214
.L213:
	ldr	r0, .L222
	ldr	r1, .L222+4
.L221:
	bl	ada__exceptions__call_last_chance_handler_with_message
.L214:
	bls	.L215
	ldr	r0, .L222+8
	movs	r1, #222
	bl	__gnat_last_chance_handler
.L215:
	ldr	r4, .L222+12
	ldr	r3, [r4, #2048]
	lsls	r2, r3, #31
	bmi	.L216
	bl	instances__i2c_2_hw__recover_controller
.L216:
	ldr	r3, [r4, #2048]
	lsls	r3, r3, #31
	bmi	.L217
	ldr	r0, .L222+16
	ldr	r1, .L222+20
	b	.L221
.L217:
	bl	instances__i2c_2_hw__clear_status_flags
	movs	r3, #0
	str	r3, [sp]
	ldr	r2, [sp]
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	lsls	r0, r0, #1
	bfi	r2, r0, #0, #10
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	orr	r2, r2, #1024
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #11, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #12, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	orr	r2, r2, #8192
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #14, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #15, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r1, #16, #8
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #24, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r5, #25, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #26, #1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	bfi	r2, r3, #27, #5
	str	r2, [sp, #12]
	ldr	r3, [sp, #12]
	str	r3, [r4, #2052]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L223:
	.align	2
.L222:
	.word	.LC29
	.word	.LANCHOR0+140
	.word	.LANCHOR0+112
	.word	1073762304
	.word	.LC30
	.word	.LANCHOR0+28
	.size	instances__i2c_2_hw__begin_read, .-instances__i2c_2_hw__begin_read
	.section	.rodata.instances__i2c_2_hw__send.str1.1,"aMS",%progbits,1
.LC31:
	.ascii	"Send\000"
.LC32:
	.ascii	"Send: timeout waiting for TXIS\000"
	.section	.text.instances__i2c_2_hw__send,"ax",%progbits
	.align	2
	.global	instances__i2c_2_hw__send
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__send, %function
instances__i2c_2_hw__send:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L234
	ldr	r3, .L234+4
	push	{r4, lr}
	mov	r4, r0
.L226:
	ldr	r1, [r3]
	lsls	r1, r1, #30
	bmi	.L225
	subs	r2, r2, #1
	beq	.L225
	ldr	r1, [r3]
	lsls	r0, r1, #27
	bmi	.L225
	ldr	r1, [r3]
	lsls	r1, r1, #23
	bmi	.L225
	ldr	r1, [r3]
	lsls	r0, r1, #22
	bmi	.L225
	ldr	r1, [r3]
	lsls	r1, r1, #21
	bpl	.L226
.L225:
	ldr	r0, .L234+8
	ldr	r1, .L234+12
	bl	instances__i2c_2_hw__check_errors.constprop.0
	ldr	r3, .L234+16
	ldr	r2, [r3, #2072]
	lsls	r2, r2, #30
	bmi	.L227
	ldr	r0, .L234+20
	ldr	r1, .L234+24
	bl	ada__exceptions__call_last_chance_handler_with_message
.L227:
	ldr	r2, [r3, #2088]
	bfi	r2, r4, #0, #8
	str	r2, [r3, #2088]
	pop	{r4, pc}
.L235:
	.align	2
.L234:
	.word	1000001
	.word	1073764376
	.word	.LC31
	.word	.LANCHOR0+148
	.word	1073762304
	.word	.LC32
	.word	.LANCHOR0+156
	.size	instances__i2c_2_hw__send, .-instances__i2c_2_hw__send
	.section	.rodata.instances__i2c_2_hw__recv.str1.1,"aMS",%progbits,1
.LC33:
	.ascii	"Recv\000"
.LC34:
	.ascii	"Recv: timeout waiting for RXNE\000"
	.section	.text.instances__i2c_2_hw__recv,"ax",%progbits
	.align	2
	.global	instances__i2c_2_hw__recv
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_2_hw__recv, %function
instances__i2c_2_hw__recv:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r2, .L246
	ldr	r3, .L246+4
.L238:
	ldr	r1, [r3]
	lsls	r1, r1, #29
	bmi	.L237
	subs	r2, r2, #1
	beq	.L237
	ldr	r1, [r3]
	lsls	r0, r1, #27
	bmi	.L237
	ldr	r1, [r3]
	lsls	r1, r1, #23
	bmi	.L237
	ldr	r1, [r3]
	lsls	r0, r1, #22
	bmi	.L237
	ldr	r1, [r3]
	lsls	r1, r1, #21
	bpl	.L238
.L237:
	ldr	r0, .L246+8
	ldr	r1, .L246+12
	bl	instances__i2c_2_hw__check_errors.constprop.0
	ldr	r3, .L246+16
	ldr	r2, [r3, #2072]
	lsls	r2, r2, #29
	bmi	.L239
	ldr	r0, .L246+20
	ldr	r1, .L246+24
	bl	ada__exceptions__call_last_chance_handler_with_message
.L239:
	ldr	r0, [r3, #2084]
	uxtb	r0, r0
	pop	{r3, pc}
.L247:
	.align	2
.L246:
	.word	1000001
	.word	1073764376
	.word	.LC33
	.word	.LANCHOR0+148
	.word	1073762304
	.word	.LC34
	.word	.LANCHOR0+156
	.size	instances__i2c_2_hw__recv, .-instances__i2c_2_hw__recv
	.section	.text.instances__i2c_1__open,"ax",%progbits
	.align	2
	.global	instances__i2c_1__open
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__open, %function
instances__i2c_1__open:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	strh	r0, [sp, #4]	@ movhi
	ldr	r0, [sp, #4]
	bl	instances__i2c_2_hw__init
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	b	instances__i2c_2_hw__enable
	.size	instances__i2c_1__open, .-instances__i2c_1__open
	.section	.text.instances__i2c_1__close,"ax",%progbits
	.align	2
	.global	instances__i2c_1__close
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__close, %function
instances__i2c_1__close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	instances__i2c_2_hw__disable
	.size	instances__i2c_1__close, .-instances__i2c_1__close
	.section	.text.instances__i2c_1__reset,"ax",%progbits
	.align	2
	.global	instances__i2c_1__reset
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__reset, %function
instances__i2c_1__reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	clock_tree__reset_i2c2
	.size	instances__i2c_1__reset, .-instances__i2c_1__reset
	.section	.text.instances__i2c_1__recover,"ax",%progbits
	.align	2
	.global	instances__i2c_1__recover
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__recover, %function
instances__i2c_1__recover:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	instances__i2c_2_hw__recover
	.size	instances__i2c_1__recover, .-instances__i2c_1__recover
	.section	.text.instances__i2c_1__probe,"ax",%progbits
	.align	2
	.global	instances__i2c_1__probe
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__probe, %function
instances__i2c_1__probe:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	instances__i2c_2_hw__probe
	.size	instances__i2c_1__probe, .-instances__i2c_1__probe
	.section	.text.instances__i2c_1__write,"ax",%progbits
	.align	2
	.global	instances__i2c_1__write
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__write, %function
instances__i2c_1__write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	ldrd	r6, r1, [r2]
	cmp	r6, r1
	mov	r7, r2
	bgt	.L257
	asrs	r3, r1, #31
	subs	r1, r1, r6
	sbc	r3, r3, r6, asr #31
	adds	r1, r1, #1
	adc	r3, r3, #0
	cmp	r1, #-2147483648
	sbcs	r3, r3, #0
	blt	.L254
	ldr	r0, .L259
	movs	r1, #10
	bl	__gnat_last_chance_handler
.L257:
	movs	r1, #0
.L254:
	movs	r2, #1
	bl	instances__i2c_2_hw__begin_write
	ldrd	r4, r7, [r7]
	cmp	r4, r7
	bgt	.L253
	subs	r4, r4, #1
.L256:
	adds	r4, r4, #1
	subs	r3, r4, r6
	ldrb	r0, [r5, r3]	@ zero_extendqisi2
	bl	instances__i2c_2_hw__send
	cmp	r4, r7
	bne	.L256
.L253:
	pop	{r3, r4, r5, r6, r7, pc}
.L260:
	.align	2
.L259:
	.word	.LANCHOR0+164
	.size	instances__i2c_1__write, .-instances__i2c_1__write
	.section	.text.instances__i2c_1__read,"ax",%progbits
	.align	2
	.global	instances__i2c_1__read
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__read, %function
instances__i2c_1__read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	ldrd	r5, r1, [r2]
	cmp	r5, r1
	mov	r7, r2
	bgt	.L265
	asrs	r3, r1, #31
	subs	r1, r1, r5
	sbc	r3, r3, r5, asr #31
	adds	r1, r1, #1
	adc	r3, r3, #0
	cmp	r1, #-2147483648
	sbcs	r3, r3, #0
	blt	.L262
	ldr	r0, .L267
	movs	r1, #22
	bl	__gnat_last_chance_handler
.L265:
	movs	r1, #0
.L262:
	movs	r2, #1
	bl	instances__i2c_2_hw__begin_read
	ldrd	r4, r8, [r7]
	cmp	r4, r8
	bgt	.L261
	subs	r4, r4, #1
.L264:
	ldr	r0, [r7, #4]
	adds	r4, r4, #1
	subs	r0, r0, r4
	it	ne
	movne	r0, #1
	bl	instances__i2c_2_hw__recv
	subs	r3, r4, r5
	cmp	r4, r8
	strb	r0, [r6, r3]
	bne	.L264
.L261:
	pop	{r4, r5, r6, r7, r8, pc}
.L268:
	.align	2
.L267:
	.word	.LANCHOR0+164
	.size	instances__i2c_1__read, .-instances__i2c_1__read
	.section	.text.instances__i2c_1__write_read,"ax",%progbits
	.align	2
	.global	instances__i2c_1__write_read
	.syntax unified
	.thumb
	.thumb_func
	.type	instances__i2c_1__write_read, %function
instances__i2c_1__write_read:
	@ args = 12, pretend = 8, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	sub	sp, sp, #8
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r1
	ldrd	r10, r1, [r2]
	cmp	r10, r1
	ldr	r4, [sp, #48]
	str	r3, [sp, #44]
	mov	r5, r0
	mov	r8, r2
	mov	r6, r3
	bgt	.L276
	asrs	r3, r1, #31
	subs	r1, r1, r10
	sbc	r3, r3, r10, asr #31
	adds	r1, r1, #1
	adc	r3, r3, #0
	cmp	r1, #-2147483648
	sbcs	r3, r3, #0
	blt	.L270
	movs	r1, #36
.L280:
	ldr	r0, .L281
	bl	__gnat_last_chance_handler
.L276:
	movs	r1, #0
.L270:
	movs	r2, #0
	mov	r0, r5
	ldr	r7, [r4]
	bl	instances__i2c_2_hw__begin_write
	ldrd	r3, fp, [r8]
	cmp	r3, fp
	bgt	.L271
	add	r8, r3, #-1
.L272:
	add	r8, r8, #1
	sub	r3, r8, r10
	ldrb	r0, [r9, r3]	@ zero_extendqisi2
	bl	instances__i2c_2_hw__send
	cmp	r8, fp
	bne	.L272
.L271:
	ldrd	r2, r1, [r4]
	cmp	r1, r2
	blt	.L277
	asrs	r3, r1, #31
	subs	r1, r1, r2
	sbc	r3, r3, r2, asr #31
	adds	r1, r1, #1
	adc	r3, r3, #0
	cmp	r1, #-2147483648
	sbcs	r3, r3, #0
	blt	.L273
	movs	r1, #41
	b	.L280
.L277:
	movs	r1, #0
.L273:
	mov	r0, r5
	movs	r2, #1
	bl	instances__i2c_2_hw__begin_read
	ldrd	r5, r8, [r4]
	cmp	r5, r8
	bgt	.L269
	subs	r5, r5, #1
.L275:
	ldr	r0, [r4, #4]
	adds	r5, r5, #1
	subs	r0, r0, r5
	it	ne
	movne	r0, #1
	bl	instances__i2c_2_hw__recv
	subs	r3, r5, r7
	cmp	r5, r8
	strb	r0, [r6, r3]
	bne	.L275
.L269:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	sp, sp, #8
	bx	lr
.L282:
	.align	2
.L281:
	.word	.LANCHOR0+164
	.size	instances__i2c_1__write_read, .-instances__i2c_1__write_read
	.section	.rodata.CSWTCH.248,"a"
	.align	2
	.type	CSWTCH.248, %object
	.size	CSWTCH.248, 32
CSWTCH.248:
	.word	100000
	.word	400000
	.word	1000000
	.word	2000000
	.word	4000000
	.word	8000000
	.word	10000000
	.word	20000000
	.section	.rodata.CSWTCH.242,"a"
	.align	2
	.type	CSWTCH.242, %object
	.size	CSWTCH.242, 48
CSWTCH.242:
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
	.global	instances__i2c_2_hw__periph
	.section	.rodata.instances__i2c_2_hw__periph,"a"
	.align	2
	.type	instances__i2c_2_hw__periph, %object
	.size	instances__i2c_2_hw__periph, 4
instances__i2c_2_hw__periph:
	.word	1073764352
	.global	instances__spi_1_hw__periph
	.section	.rodata.instances__spi_1_hw__periph,"a"
	.align	2
	.type	instances__spi_1_hw__periph, %object
	.size	instances__spi_1_hw__periph, 4
instances__spi_1_hw__periph:
	.word	1073819648
	.global	instances__usart_2__periph
	.section	.rodata.instances__usart_2__periph,"a"
	.align	2
	.type	instances__usart_2__periph, %object
	.size	instances__usart_2__periph, 4
instances__usart_2__periph:
	.word	1073759232
	.global	instances_E
	.section	.data.instances_E,"aw"
	.align	1
	.type	instances_E, %object
	.size	instances_E, 2
instances_E:
	.space	2
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC15:
	.ascii	"stm32g431_usart.adb"
	.space	1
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
.LC3:
	.word	1
	.word	54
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
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
