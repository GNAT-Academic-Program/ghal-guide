# GHAL design notes

Longer design discussions that the [guide](README.md) refers to but does not need inline. They are for people changing the framework, not for people learning it.

## Where the control/data split earns its keep

| Driver | Control plane | Data plane | Coordination |
| --- | --- | --- | --- |
| [GPIO](https://github.com/GNAT-Academic-Program/gpio_generic/blob/c254654b8fab0eff575e863aa3499523e6cb084a/src/gpio_interface.adb) | Configure a pin | Set, clear, toggle, read | The MCU defines the pin type. Each call identifies the pin. |
| [SPI](https://github.com/GNAT-Academic-Program/spi_generic/blob/4644f66d5de5db216fc264abbc36ae53ad56244e/src/spi_interface.adb) | Initialize and enable the controller | Transfer bytes | Each write discards RX. Each read transmits 0xFF. The device driver frames the command with chip select. |
| [USART](https://github.com/GNAT-Academic-Program/usart_generic/blob/460806a100addba9f04d5c9e32ab286b9e98d451/src/usart_interface.adb) | Reset, initialize, enable | Push or pop until the driver stops accepting or supplying bytes | The return count reports progress. The caller decides whether to retry. |
| [I²C](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_interface.adb) | Configure, probe, recover | Begin, send, receive | A combined write/read keeps the bus active across a direction change. |
| [SDRAM](https://github.com/GNAT-Academic-Program/sdram_generic/blob/3ee7d3bb5a2da9089008a5780df44ac2b9f547ff/src/sdram_interface.adb) | Configure the controller and issue the initialization sequence | Reserve ranges from the memory region | `Reserve` calls the idempotent control initialization before advancing the allocation pointer. |
| [FT5336](https://github.com/GNAT-Academic-Program/ft5336/blob/df528f5c13189ed5930d5fcf3af0b801c1bf0984/src/ft5336_interface.adb) | Store display bounds, orientation and interrupt settings | Read and transform contact coordinates | The data instance receives three getters from the control instance. |
| [Framebuffer](https://github.com/GNAT-Academic-Program/fb_generic/blob/3d00db68eaa1d5dbe40ad01b08e39b7085bedbdf/src/fb_interface.adb) | Maintain layer state and coordinate presentation | Allocate buffers, set up layers and expose the draw buffer | The interface passes `Ctrl.Get_Layers` and `Ctrl.Set_Layer` to the data instance. |

The split is a convention for the public interface families. A utility such as [Debug_Generic](https://github.com/GNAT-Academic-Program/debug_generic/blob/004456d104a18ce7cac45872ac6f54f66ee10b4c/src/debug_generic.ads) can take a single byte sink. A device driver such as [BMP390](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.ads) can keep its state in a sensor object.

## USART transfer counts

[Board_Log.Write](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/debug/board_log.adb) adapts the console to the single sink required by [Debug_Generic](https://github.com/GNAT-Academic-Program/debug_generic/blob/004456d104a18ce7cac45872ac6f54f66ee10b4c/src/debug_generic.ads). It discards the count returned by `Console.Write`. For a binary protocol, call the console directly and inspect the count. [Usart_Data.Write](https://github.com/GNAT-Academic-Program/usart_generic/blob/460806a100addba9f04d5c9e32ab286b9e98d451/src/usart_data.adb) returns as soon as the driver declines a byte. After a short write, resume at `Buf'First + Written`. Define a deadline for zero progress.

## Two layers, one display reload

The [framebuffer interface](https://github.com/GNAT-Academic-Program/fb_generic/blob/3d00db68eaa1d5dbe40ad01b08e39b7085bedbdf/src/fb_interface.adb#L6-L30) wires two internal generic instances together. The following associations are the state-sharing part of the `FB_Data` instantiation.

```ada
Get_Layers => Ctrl.Get_Layers,
Set_Layer  => Ctrl.Set_Layer
```

1. [FB_Data.Initialize_Layer](https://github.com/GNAT-Academic-Program/fb_generic/blob/3d00db68eaa1d5dbe40ad01b08e39b7085bedbdf/src/fb_data.adb#L7-L51) reserves two buffers, clears them, installs buffer 0 for display and records buffer 1 as hidden. One 480 × 272 RGB565 layer consumes 522,240 bytes for its two pixel buffers before alignment.
2. The application renders into the buffer returned by `Get_Hidden_Buffer`. After a swap, it must obtain the current hidden buffer again before drawing.
3. [FB_Control.Update_Layers](https://github.com/GNAT-Academic-Program/fb_generic/blob/3d00db68eaa1d5dbe40ad01b08e39b7085bedbdf/src/fb_control.adb#L55-L83) programs the new address of every initialized layer and flips each hidden index. It requests one reload after the loop. A reload inside the loop could expose a new game frame with the previous status layer.
4. Polling mode requests an immediate reload. Interrupt mode requests an asynchronous reload and then waits for completion. The [F746 LTDC implementation](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/ltdc/stm32f746_ltdc.adb#L305-L318) ties the latter to vertical sync. The [DISCO startup code](https://github.com/GNAT-Academic-Program/stm32f746g_disco/blob/b6fac4068ff71e25556fc1f6ebc19cd98f0dc7bc/src/board.adb#L82-L103) selects polling.

The distinction between staging and committing a group of updates is the reason to keep this policy above the register driver. A single reload groups the changes. An immediate reload alone makes no guarantee about tearing.

## The G431 clock tree in detail

[Clock_Tree](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/clock_tree.adb#L24-L161) computes `SYSCLK_Freq` from the Alire-generated `Stm32g431_Config`. It reads the active AHB and APB dividers from RCC and consults the peripheral clock selectors. The package also supplies the per-controller enable and reset procedures. For example, `Get_I2C2_Clock` reads `CCIPR1.I2C2SEL` and returns PCLK1, SYSCLK or HSI16 according to the selected source. The board passes that function, `Enable_I2C2` and `Reset_I2C2` to the same driver instance as `I2C2_Periph`. Ada checks the subprogram profiles. Matching each hook to the correct peripheral remains the board author's responsibility.

`To_BR` in the [SPI driver](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/spi/stm32g431_spi.adb#L15-L61) selects the smallest supported divisor that keeps SCK at or below the requested rate and writes 6 to `CR1.BR` for the 80 MHz, 1 MHz case. The [USART driver](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/usart/stm32g431_usart.adb#L75-L106) computes `BRR` the same way.

## The same clock contract on the F746

The [DISCO manifest](https://github.com/GNAT-Academic-Program/stm32f746g_disco/blob/b6fac4068ff71e25556fc1f6ebc19cd98f0dc7bc/alire.toml) selects HSI at 16 MHz, PLL M = 16, N = 432 and P = 2 for SYSCLK = 216 MHz. APB1 divides by four. The [F746 clock tree](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/clock_tree.adb#L120-L126) supplies 54 MHz to both I2C1 and I2C3. [Timing_For](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c.adb#L42-L83) supports exactly that kernel frequency in this revision. An apparently valid change to APB1 can therefore invalidate I²C initialization. Follow the clock through to every consumer before changing the board manifest.

The [runtime PLL setup](https://github.com/GNAT-Academic-Program/light-tasking-stm32f746/blob/cac35a99762620f78dffa81400286064a9651d4a/gnat/setup_pll.adb) is a separate compilation unit in a separate crate. It consumes its own generated configuration. The board sets PLL Q for the runtime’s 48 MHz domain while the MCU configuration exposes only the factors needed by its clock calculations.

## How the F746 isolates register access

The G431 driver accepts a typed access value designating an SVD peripheral. The [F746 driver](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c.ads) takes a `System.Address` and instantiates a private register port for each bus. The two drivers satisfy the same portable I²C interface.

The [port specification](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c_port.ads) describes three abstract states. Control writes have externally visible effects. Status can change independently of the program, so status reads are volatile functions. Reading the receive register consumes data, so `Get` is a procedure with `In_Out` access to `Rx_State`.

The [port body](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c_port.adb) overlays the SVD register block at `Base` and is outside SPARK analysis. The [driver body](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c.adb) keeps the timing selection, polling loops and conversions on the SPARK side. Review the port contracts and their implementation together. A proof of the caller depends on that boundary.

## Two distinct proof targets

The [portable harness](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_proof_harness.ads) instantiates `I2C_Data` with stand-in operations. The [data specification](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_data.ads) constrains each buffer length to 1 through 255. A combined transfer must satisfy the bound independently for TX and RX. The public [I2C_Interface specification](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_interface.ads) does not repeat those preconditions. A contributor changing this boundary should decide where an invalid length is rejected and how callers establish the bound.

The [F746 proof instance](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/i2c_proof_instance.ads) supplies 54 MHz, null RCC hooks and a null base address. It exists for analysis only. Never run it as a board driver.

## How the pattern extends to Ethernet

This is a design example for a future driver. The repositories covered here do not include a GHAL Ethernet implementation.

A MAC with DMA has at least two kinds of work. **Control** brings up the PHY, negotiates link parameters, configures the MAC, starts and stops queues, and handles recovery. **Data** posts receive buffers, submits transmit descriptors, retrieves frames and reclaims completed buffers.

The hard part is the contract between them. Consider a link reset while DMA owns a transmit descriptor.

| Phase | Control | Data and ownership |
| --- | --- | --- |
| Running | Maintain link state | Submission transfers ownership to DMA. Reuse requires completion. |
| Quiescing | Block new submissions and request a stop | Drain completions. Retain outstanding buffers until DMA access has ended. |
| Stopped | Confirm the hardware is quiescent or take the documented timeout path | Account for each outstanding descriptor once. Distinguish completed and aborted frames. |
| Restart | Rebuild queues and restore the negotiated mode | Publish valid RX buffers before allowing new traffic. Reject stale completions. |

The interface has to define when submission becomes unavailable, how callers observe backpressure and who can release each buffer. A timeout by itself does not establish that DMA has stopped. The MCU driver supplies the controller-specific evidence, memory ordering and cache maintenance. A portable queue policy can then be tested with completion, timeout and reset events in different orders.

This is also where the byte-oriented SPI example stops being a useful template. Descriptor submission and completion are better candidate primitives for a DMA MAC than `Send_Byte` and `Recv_Byte`.
