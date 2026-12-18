# GHAL design notes

Longer design discussions that the [guide](README.md) refers to but does not need inline. They are for people changing the framework, not for people learning it. The guide's [Control and data planes](README.md#control-and-data-planes) section introduces the vocabulary used here.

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
