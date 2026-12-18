	.cpu cortex-m4
	.arch armv7e-m
	.fpu softvfp
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 2
	.eabi_attribute 34, 1
	.file	"gpio.ads"
	.text
	.align	2
	.global	gpio__configure
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__configure, %function
gpio__configure:
	.fnstart
.LFB7:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	stm32g431_gpio__driver_configure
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
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	stm32g431_gpio__driver_set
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
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	stm32g431_gpio__driver_clr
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
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	stm32g431_gpio__driver_toggle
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
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	stm32g431_gpio__driver_read
	.fnend
	.size	gpio__read, .-gpio__read
	.global	gpio_E
	.data
	.align	1
	.type	gpio_E, %object
	.size	gpio_E, 2
gpio_E:
	.space	2
	.ident	"GCC: (Debian 14.2.0-19) 14.2.0"
	.section	.note.GNU-stack,"",%progbits
