	.cpu cortex-m4
	.arch armv7e-m
	.fpu softvfp
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 6
	.eabi_attribute 34, 1
	.file	"gpio.ads"
	.text
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__control__configureX, %function
gpio__control__configureX:
	.fnstart
.LFB2:
	@ args = 0, pretend = 0, frame = 184
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r7, r8, r9, r10, fp, lr}
	.pad #184
	sub	sp, sp, #184
	.setfp r7, sp, #0
	add	r7, sp, #0
	str	r0, [r7, #180]
	str	r1, [r7, #176]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	mov	r4, r3
	mov	r5, r2
	mov	r2, #0
	mov	r3, #0
	lsls	r3, r5, #3
	orr	r3, r3, r4, lsr #29
	lsls	r2, r4, #3
	adds	r8, r2, #31
	adc	r9, r3, #0
	bic	r10, r8, #31
	mov	fp, r9
	subs	r3, r10, #32
	str	r3, [r7, #48]
	adc	r3, fp, #-1
	str	r3, [r7, #52]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	str	r3, [r7, #168]
	str	r2, [r7, #172]
	mov	r2, #0
	mov	r3, #0
	ldrd	r4, [r7, #168]
	mov	r1, r5
	lsls	r3, r1, #3
	mov	r0, r4
	mov	r1, r5
	mov	r4, r0
	orr	r3, r3, r4, lsr #29
	mov	r1, r0
	lsls	r2, r1, #3
	adds	r1, r2, #31
	str	r1, [r7, #160]
	adc	r3, r3, #0
	str	r3, [r7, #164]
	ldrd	r3, [r7, #160]
	mov	r2, r3
	bic	r2, r2, #31
	str	r2, [r7, #152]
	mov	r3, r4
	str	r3, [r7, #156]
	ldrd	r3, [r7, #152]
	mov	r2, r3
	subs	r2, r2, #32
	str	r2, [r7, #40]
	mov	r3, r4
	adc	r3, r3, #-1
	str	r3, [r7, #44]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	str	r3, [r7, #144]
	str	r2, [r7, #148]
	mov	r2, #0
	mov	r3, #0
	ldrd	r4, [r7, #144]
	mov	r1, r5
	lsls	r3, r1, #3
	mov	r0, r4
	mov	r1, r5
	mov	r4, r0
	orr	r3, r3, r4, lsr #29
	mov	r1, r0
	lsls	r2, r1, #3
	adds	r1, r2, #31
	str	r1, [r7, #136]
	adc	r3, r3, #0
	str	r3, [r7, #140]
	ldrd	r3, [r7, #136]
	mov	r2, r3
	bic	r2, r2, #31
	str	r2, [r7, #32]
	mov	r3, r4
	str	r3, [r7, #36]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	str	r3, [r7, #128]
	str	r2, [r7, #132]
	mov	r2, #0
	mov	r3, #0
	ldrd	r4, [r7, #128]
	mov	r1, r5
	lsls	r3, r1, #3
	mov	r0, r4
	mov	r1, r5
	mov	r4, r0
	orr	r3, r3, r4, lsr #29
	mov	r1, r0
	lsls	r2, r1, #3
	adds	r1, r2, #31
	str	r1, [r7, #120]
	adc	r3, r3, #0
	str	r3, [r7, #124]
	ldrd	r3, [r7, #120]
	mov	r2, r3
	bic	r2, r2, #31
	str	r2, [r7, #24]
	mov	r3, r4
	str	r3, [r7, #28]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ31_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	str	r3, [r7, #112]
	str	r2, [r7, #116]
	mov	r2, #0
	mov	r3, #0
	ldrd	r4, [r7, #112]
	mov	r1, r5
	lsls	r3, r1, #3
	mov	r0, r4
	mov	r1, r5
	mov	r4, r0
	orr	r3, r3, r4, lsr #29
	mov	r1, r0
	lsls	r2, r1, #3
	adds	r1, r2, #31
	str	r1, [r7, #104]
	adc	r3, r3, #0
	str	r3, [r7, #108]
	ldrd	r3, [r7, #104]
	mov	r2, r3
	bic	r2, r2, #31
	str	r2, [r7, #96]
	mov	r3, r4
	str	r3, [r7, #100]
	ldrd	r3, [r7, #96]
	mov	r2, r3
	subs	r2, r2, #32
	str	r2, [r7, #16]
	mov	r3, r4
	adc	r3, r3, #-1
	str	r3, [r7, #20]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ31_gpio
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ31_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	str	r3, [r7, #88]
	str	r2, [r7, #92]
	mov	r2, #0
	mov	r3, #0
	ldrd	r4, [r7, #88]
	mov	r1, r5
	lsls	r3, r1, #3
	mov	r0, r4
	mov	r1, r5
	mov	r4, r0
	orr	r3, r3, r4, lsr #29
	mov	r1, r0
	lsls	r2, r1, #3
	adds	r1, r2, #31
	str	r1, [r7, #80]
	adc	r3, r3, #0
	str	r3, [r7, #84]
	ldrd	r3, [r7, #80]
	mov	r2, r3
	bic	r2, r2, #31
	str	r2, [r7, #72]
	mov	r3, r4
	str	r3, [r7, #76]
	ldrd	r3, [r7, #72]
	mov	r2, r3
	subs	r2, r2, #32
	str	r2, [r7, #8]
	mov	r3, r4
	adc	r3, r3, #-1
	str	r3, [r7, #12]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ31_gpio
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ31_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	str	r3, [r7, #64]
	str	r2, [r7, #68]
	mov	r2, #0
	mov	r3, #0
	ldrd	r4, [r7, #64]
	mov	r1, r5
	lsls	r3, r1, #3
	mov	r0, r4
	mov	r1, r5
	mov	r4, r0
	orr	r3, r3, r4, lsr #29
	mov	r1, r0
	lsls	r2, r1, #3
	adds	r1, r2, #31
	str	r1, [r7, #56]
	adc	r3, r3, #0
	str	r3, [r7, #60]
	ldrd	r3, [r7, #56]
	mov	r2, r3
	bic	r2, r2, #31
	str	r2, [r7]
	mov	r3, r4
	str	r3, [r7, #4]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ31_gpio
	ldr	r1, [r7, #176]
	ldr	r0, [r7, #180]
	bl	stm32g431_gpio__driver_configure
	nop
	adds	r7, r7, #184
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r7, r8, r9, r10, fp, pc}
	.fnend
	.size	gpio__control__configureX, .-gpio__control__configureX
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__data__setX, %function
gpio__data__setX:
	.fnstart
.LFB3:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	.save {r7, lr}
	.pad #8
	sub	sp, sp, #8
	.setfp r7, sp, #0
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r0, [r7, #4]
	bl	stm32g431_gpio__driver_set
	nop
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
	.fnend
	.size	gpio__data__setX, .-gpio__data__setX
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__data__clrX, %function
gpio__data__clrX:
	.fnstart
.LFB4:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	.save {r7, lr}
	.pad #8
	sub	sp, sp, #8
	.setfp r7, sp, #0
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r0, [r7, #4]
	bl	stm32g431_gpio__driver_clr
	nop
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
	.fnend
	.size	gpio__data__clrX, .-gpio__data__clrX
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__data__toggleX, %function
gpio__data__toggleX:
	.fnstart
.LFB5:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	.save {r7, lr}
	.pad #8
	sub	sp, sp, #8
	.setfp r7, sp, #0
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r0, [r7, #4]
	bl	stm32g431_gpio__driver_toggle
	nop
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
	.fnend
	.size	gpio__data__toggleX, .-gpio__data__toggleX
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__data__readX, %function
gpio__data__readX:
	.fnstart
.LFB6:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	.save {r7, lr}
	.pad #8
	sub	sp, sp, #8
	.setfp r7, sp, #0
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r0, [r7, #4]
	bl	stm32g431_gpio__driver_read
	mov	r3, r0
	mov	r0, r3
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
	.fnend
	.size	gpio__data__readX, .-gpio__data__readX
	.align	2
	.global	gpio__configure
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__configure, %function
gpio__configure:
	.fnstart
.LFB7:
	@ args = 0, pretend = 0, frame = 184
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r7, r8, r9, r10, fp, lr}
	.pad #184
	sub	sp, sp, #184
	.setfp r7, sp, #0
	add	r7, sp, #0
	str	r0, [r7, #180]
	str	r1, [r7, #176]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	mov	r4, r3
	mov	r5, r2
	mov	r2, #0
	mov	r3, #0
	lsls	r3, r5, #3
	orr	r3, r3, r4, lsr #29
	lsls	r2, r4, #3
	adds	r8, r2, #31
	adc	r9, r3, #0
	bic	r10, r8, #31
	mov	fp, r9
	subs	r3, r10, #32
	str	r3, [r7, #48]
	adc	r3, fp, #-1
	str	r3, [r7, #52]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	str	r3, [r7, #168]
	str	r2, [r7, #172]
	mov	r2, #0
	mov	r3, #0
	ldrd	r4, [r7, #168]
	mov	r1, r5
	lsls	r3, r1, #3
	mov	r0, r4
	mov	r1, r5
	mov	r4, r0
	orr	r3, r3, r4, lsr #29
	mov	r1, r0
	lsls	r2, r1, #3
	adds	r1, r2, #31
	str	r1, [r7, #160]
	adc	r3, r3, #0
	str	r3, [r7, #164]
	ldrd	r3, [r7, #160]
	mov	r2, r3
	bic	r2, r2, #31
	str	r2, [r7, #152]
	mov	r3, r4
	str	r3, [r7, #156]
	ldrd	r3, [r7, #152]
	mov	r2, r3
	subs	r2, r2, #32
	str	r2, [r7, #40]
	mov	r3, r4
	adc	r3, r3, #-1
	str	r3, [r7, #44]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	str	r3, [r7, #144]
	str	r2, [r7, #148]
	mov	r2, #0
	mov	r3, #0
	ldrd	r4, [r7, #144]
	mov	r1, r5
	lsls	r3, r1, #3
	mov	r0, r4
	mov	r1, r5
	mov	r4, r0
	orr	r3, r3, r4, lsr #29
	mov	r1, r0
	lsls	r2, r1, #3
	adds	r1, r2, #31
	str	r1, [r7, #136]
	adc	r3, r3, #0
	str	r3, [r7, #140]
	ldrd	r3, [r7, #136]
	mov	r2, r3
	bic	r2, r2, #31
	str	r2, [r7, #32]
	mov	r3, r4
	str	r3, [r7, #36]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	str	r3, [r7, #128]
	str	r2, [r7, #132]
	mov	r2, #0
	mov	r3, #0
	ldrd	r4, [r7, #128]
	mov	r1, r5
	lsls	r3, r1, #3
	mov	r0, r4
	mov	r1, r5
	mov	r4, r0
	orr	r3, r3, r4, lsr #29
	mov	r1, r0
	lsls	r2, r1, #3
	adds	r1, r2, #31
	str	r1, [r7, #120]
	adc	r3, r3, #0
	str	r3, [r7, #124]
	ldrd	r3, [r7, #120]
	mov	r2, r3
	bic	r2, r2, #31
	str	r2, [r7, #24]
	mov	r3, r4
	str	r3, [r7, #28]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ31_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	str	r3, [r7, #112]
	str	r2, [r7, #116]
	mov	r2, #0
	mov	r3, #0
	ldrd	r4, [r7, #112]
	mov	r1, r5
	lsls	r3, r1, #3
	mov	r0, r4
	mov	r1, r5
	mov	r4, r0
	orr	r3, r3, r4, lsr #29
	mov	r1, r0
	lsls	r2, r1, #3
	adds	r1, r2, #31
	str	r1, [r7, #104]
	adc	r3, r3, #0
	str	r3, [r7, #108]
	ldrd	r3, [r7, #104]
	mov	r2, r3
	bic	r2, r2, #31
	str	r2, [r7, #96]
	mov	r3, r4
	str	r3, [r7, #100]
	ldrd	r3, [r7, #96]
	mov	r2, r3
	subs	r2, r2, #32
	str	r2, [r7, #16]
	mov	r3, r4
	adc	r3, r3, #-1
	str	r3, [r7, #20]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ31_gpio
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ31_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	str	r3, [r7, #88]
	str	r2, [r7, #92]
	mov	r2, #0
	mov	r3, #0
	ldrd	r4, [r7, #88]
	mov	r1, r5
	lsls	r3, r1, #3
	mov	r0, r4
	mov	r1, r5
	mov	r4, r0
	orr	r3, r3, r4, lsr #29
	mov	r1, r0
	lsls	r2, r1, #3
	adds	r1, r2, #31
	str	r1, [r7, #80]
	adc	r3, r3, #0
	str	r3, [r7, #84]
	ldrd	r3, [r7, #80]
	mov	r2, r3
	bic	r2, r2, #31
	str	r2, [r7, #72]
	mov	r3, r4
	str	r3, [r7, #76]
	ldrd	r3, [r7, #72]
	mov	r2, r3
	subs	r2, r2, #32
	str	r2, [r7, #8]
	mov	r3, r4
	adc	r3, r3, #-1
	str	r3, [r7, #12]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ31_gpio
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ31_gpio
	mov	r3, r0
	adds	r3, r3, #4
	movs	r2, #0
	str	r3, [r7, #64]
	str	r2, [r7, #68]
	mov	r2, #0
	mov	r3, #0
	ldrd	r4, [r7, #64]
	mov	r1, r5
	lsls	r3, r1, #3
	mov	r0, r4
	mov	r1, r5
	mov	r4, r0
	orr	r3, r3, r4, lsr #29
	mov	r1, r0
	lsls	r2, r1, #3
	adds	r1, r2, #31
	str	r1, [r7, #56]
	adc	r3, r3, #0
	str	r3, [r7, #60]
	ldrd	r3, [r7, #56]
	mov	r2, r3
	bic	r2, r2, #31
	str	r2, [r7]
	mov	r3, r4
	str	r3, [r7, #4]
	ldr	r3, [r7, #176]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ31_gpio
	ldr	r1, [r7, #176]
	ldr	r0, [r7, #180]
	bl	gpio__control__configureX
	nop
	adds	r7, r7, #184
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r7, r8, r9, r10, fp, pc}
	.fnend
	.size	gpio__configure, .-gpio__configure
	.align	2
	.global	gpio__set
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__set, %function
gpio__set:
	.fnstart
.LFB8:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	.save {r7, lr}
	.pad #8
	sub	sp, sp, #8
	.setfp r7, sp, #0
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r0, [r7, #4]
	bl	gpio__data__setX
	nop
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
	.fnend
	.size	gpio__set, .-gpio__set
	.align	2
	.global	gpio__clr
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__clr, %function
gpio__clr:
	.fnstart
.LFB9:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	.save {r7, lr}
	.pad #8
	sub	sp, sp, #8
	.setfp r7, sp, #0
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r0, [r7, #4]
	bl	gpio__data__clrX
	nop
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
	.fnend
	.size	gpio__clr, .-gpio__clr
	.align	2
	.global	gpio__toggle
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__toggle, %function
gpio__toggle:
	.fnstart
.LFB10:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	.save {r7, lr}
	.pad #8
	sub	sp, sp, #8
	.setfp r7, sp, #0
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r0, [r7, #4]
	bl	gpio__data__toggleX
	nop
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
	.fnend
	.size	gpio__toggle, .-gpio__toggle
	.align	2
	.global	gpio__read
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__read, %function
gpio__read:
	.fnstart
.LFB11:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}
	.save {r7, lr}
	.pad #8
	sub	sp, sp, #8
	.setfp r7, sp, #0
	add	r7, sp, #0
	str	r0, [r7, #4]
	ldr	r0, [r7, #4]
	bl	gpio__data__readX
	mov	r3, r0
	mov	r0, r3
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r7, pc}
	.fnend
	.size	gpio__read, .-gpio__read
	.global	gpio_E
	.data
	.align	1
	.type	gpio_E, %object
	.size	gpio_E, 2
gpio_E:
	.space	2
	.text
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	_GLOBAL__SZ29_gpio, %function
_GLOBAL__SZ29_gpio:
	.fnstart
.LFB41:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r7}
	sub	sp, sp, #8
	add	r7, sp, #0
	mov	r3, r0
	strb	r3, [r7, #7]
	ldrb	r3, [r7, #7]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L22
	movs	r3, #4
	b	.L24
.L22:
	movs	r3, #0
.L24:
	mov	r4, r3
	mov	r0, r4
	adds	r7, r7, #8
	mov	sp, r7
	@ sp needed
	pop	{r4, r7}
	bx	lr
	.cantunwind
	.fnend
	.size	_GLOBAL__SZ29_gpio, .-_GLOBAL__SZ29_gpio
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	_GLOBAL__SZ31_gpio, %function
_GLOBAL__SZ31_gpio:
	.fnstart
.LFB43:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r7, lr}
	sub	sp, sp, #12
	add	r7, sp, #0
	mov	r3, r0
	strb	r3, [r7, #7]
	ldrb	r3, [r7, #7]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L26
	ldrb	r3, [r7, #7]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L27
.L26:
	ldrb	r3, [r7, #7]	@ zero_extendqisi2
	mov	r0, r3
	bl	_GLOBAL__SZ29_gpio
	mov	r3, r0
	adds	r3, r3, #7
	bic	r3, r3, #3
	adds	r3, r3, #3
	bic	r3, r3, #3
	b	.L29
.L27:
	movs	r3, #0
.L29:
	mov	r4, r3
	mov	r0, r4
	adds	r7, r7, #12
	mov	sp, r7
	@ sp needed
	pop	{r4, r7, pc}
	.cantunwind
	.fnend
	.size	_GLOBAL__SZ31_gpio, .-_GLOBAL__SZ31_gpio
	.ident	"GCC: (Debian 14.2.0-19) 14.2.0"
	.section	.note.GNU-stack,"",%progbits
