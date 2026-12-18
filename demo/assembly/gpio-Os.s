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
	.file	"gpio.ads"
	.text
	.section	.text.gpio__configure,"ax",%progbits
	.align	2
	.global	gpio__configure
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__configure, %function
gpio__configure:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	stm32g431_gpio__driver_configure
	.size	gpio__configure, .-gpio__configure
	.section	.text.gpio__set,"ax",%progbits
	.align	2
	.global	gpio__set
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__set, %function
gpio__set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	stm32g431_gpio__driver_set
	.size	gpio__set, .-gpio__set
	.section	.text.gpio__clr,"ax",%progbits
	.align	2
	.global	gpio__clr
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__clr, %function
gpio__clr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	stm32g431_gpio__driver_clr
	.size	gpio__clr, .-gpio__clr
	.section	.text.gpio__toggle,"ax",%progbits
	.align	2
	.global	gpio__toggle
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__toggle, %function
gpio__toggle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	stm32g431_gpio__driver_toggle
	.size	gpio__toggle, .-gpio__toggle
	.section	.text.gpio__read,"ax",%progbits
	.align	2
	.global	gpio__read
	.syntax unified
	.thumb
	.thumb_func
	.type	gpio__read, %function
gpio__read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	stm32g431_gpio__driver_read
	.size	gpio__read, .-gpio__read
	.global	gpio_E
	.section	.data.gpio_E,"aw"
	.align	1
	.type	gpio_E, %object
	.size	gpio_E, 2
gpio_E:
	.space	2
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
