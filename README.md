# GHAL

## What is GHAL?

**GHAL (Generic Hardware Abstraction Layer)** is a set of Ada components for bare-metal firmware you can move between boards. A sensor driver written against GHAL does not know which microcontroller it runs on. The board says which hardware controller sits behind each name, and the compiler connects the two.

In C, portability usually means a struct of function pointers, which costs an indirect call per operation, or a pile of `#ifdef`s, which does not compose. GHAL uses Ada generics. A driver declares the operations it needs and a board supplies them. The connection is made at compile time, so the public call `Gpio.Toggle` compiles to [one branch instruction](#what-survives-compilation) into the MCU driver. The complete temperature monitor built here, runtime included, links to about 22 KB on a Cortex-M4.

The tour builds a temperature monitor around a **BMP390**, a Bosch pressure and temperature sensor sold on breakout boards for a few dollars. It talks I²C and sits at address 0x77 or 0x76 depending on a solder jumper. We use only its thermometer. Six programs take the monitor from a blinking LED to two sensors sharing one bus.

You do not need a board to start. The tour runs the real I²C and sensor code on your PC against a simulated bus. One command builds everything and prints output in seconds. The same six source files then build for a Nucleo-G431KB unchanged.

**Status.** GHAL comes from the GNAT Academic Program at AdaCore. It supports two STM32 boards, the Nucleo-G431KB and the STM32F746G-DISCO, with a RISC-V port in progress. Drivers are blocking and polled. There are no interrupt-driven or DMA transfers yet. The toolchain is the free FSF GNAT compiler, installed by [Alire](https://alire.ada.dev/), the Ada package manager. Underneath sits GNAT’s Jorvik runtime, the Ada 2022 successor to the Ravenscar profile, a restricted tasking model defined in the Ada standard and used in certified avionics and space software. It is not a hobby library.

**Who this is for.** You have programmed in C, Java, C#, Python or similar. No Ada is assumed.

| Part | Read it if |
| --- | --- |
| **Guided tour** | You want to see GHAL work. Six programs, from a blinking LED to two sensors on one bus. |
| **Inside GHAL** | You want to know what the compiler did, how a board binds a controller to a name, and where clocks come from. |
| **Contribute** | You want to write a driver, port a board or change the framework. |

[Start the tour](#blink-an-led) · [See what the compiler produced](#what-survives-compilation) · [Contribute](#working-on-ghal)

## Ada for people who know C

The tour explains each construct when it first appears. This is the cheat sheet.

| You will see | Closest thing in C | What is different |
| --- | --- | --- |
| `with Board;` | `#include "board.h"` | Imports a compiled package. No preprocessor. |
| `package` spec and body | `.h` and `.c` | The body is checked against the spec. Clients see only the spec. |
| `generic ... package X` | A template | Parameters can be types, values, procedures or whole packages. Expanded at compile time. |
| `package BMP is new BMP390 (Bus => Board.I2C_1);` | Instantiating a template | Makes a new package named `BMP`. Read it right to left. |
| `16#77#` | `0x77` | Base, then digits between `#`. |
| `Storage_Array`, `Storage_Element` | `uint8_t[]`, `uint8_t` | Raw bytes. Arrays know their own bounds. |
| `[1 => 16#00#]` | `{0x00}` | Array literal with an explicit index. Ada 2022 uses square brackets. |
| `X'Image`, `X'Access` | `printf("%d", x)`, `&x` | Attributes hang off a name with a tick. |
| `for T use record F at 0 range 8 .. 11; end record;` | Masks and shifts, or a bitfield struct with no guaranteed layout | A representation clause. Pins each field to a byte offset and bit range; the compiler checks the layout. |
| `(Temp_En => 1, others => <>)` | Designated initializer | `others => <>` means "defaults for the rest". |
| `type Sensor is limited private;` | Opaque struct you cannot copy | Clients cannot see inside or assign it. |
| `delay 0.5;` | `HAL_Delay` | A language feature. The Jorvik runtime owns SysTick to serve it. |
| the runtime | crt0, `SystemInit`, vector table and a libc subset in one library | Here, GNAT’s implementation of the Jorvik profile from Annex D of the Ada standard, Ravenscar’s successor. Chosen as a crate. See [Clocks, startup and the runtime](#clocks-startup-and-the-runtime). |

Ada is case-insensitive. Arrays index with parentheses. Blocks end with `end` and the name they close.

## Blink an LED

The monitor will eventually sample the BMP390 temperature sensor every half second. For now, toggle the board’s LED each time through the loop so you can see the interval.


```ada
with Board;
with Gpio;

procedure Blink is
begin
   Board.Initialize;
   loop
      Gpio.Toggle (Board.Led);
      delay 0.5;
   end loop;
end Blink;
```


The two `with` clauses import the `Board` and `Gpio` packages. A parameterless `procedure` is the program. `Board.Initialize` prepares the hardware once. The loop calls `Gpio.Toggle` with the pin the board names `Board.Led`. The delay is in seconds.

If you are wondering who implements that delay on a bare chip: the runtime does, and it takes SysTick for the purpose. That runtime is not a convenience library someone pushed to GitHub. It is GNAT’s implementation of the Jorvik profile, the Ada 2022 successor to Ravenscar: a restricted tasking model, where a **task** is Ada’s thread, part of the language rather than an OS call, written into the Ada standard and used in certified avionics and space software because it is small enough to review line by line. [More on what it owns and why](#clocks-startup-and-the-runtime).

On the Nucleo-G431KB, the [pin map](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board_gpio.ads#L9-L12) assigns the green LED to PB8. Move the LED on a custom board and only that assignment changes.

### Run the program

Install [Alire](https://alire.ada.dev/) and extract [ghal-tour.zip](ghal-tour.zip). It holds two Alire projects sharing the same Ada sources. Start with the PC project.

```bash
cd tour/pc
alr run blink
```

Accept Alire’s offer to set up the native toolchain. The first run downloads the compiler, so expect a wait.

The PC project has no hardware. One small package in `pc/host` stands in for the board. It prints `LED on` and `LED off` instead of toggling a pin, and, from step 3 on, it answers bus requests from a script. Everything above that package is the same code the Nucleo runs. Stop with **Ctrl+C**. Stay in `tour/pc` for the next five steps. `alr run --list` shows the six executables. Edit the files in `tour/src` or run the supplied versions. With a Nucleo-G431KB you can also [build the same programs for the board](#run-on-the-nucleo).

**Try it.** In `../src/blink.adb`, change `delay 0.5;` to `delay 0.1;` and rerun.

## Add a console

We need a way to see what the sensor returns. Add `with Debug;` at the top and one line inside the loop.

```ada
loop
   Gpio.Toggle (Board.Led);
   Debug.Put_Line ("tick");
   delay 0.5;
end loop;
```

<details>
<summary>Full program · ../src/console.adb</summary>

```ada
with Board;
with Gpio;
with Debug;

procedure Console is
begin
   Board.Initialize;
   loop
      Gpio.Toggle (Board.Led);
      Debug.Put_Line ("tick");
      delay 0.5;
   end loop;
end Console;
```

</details>


```bash
alr run console
```

On the PC, each LED message is followed by `tick`. The Nucleo has no screen. There, `tick` leaves the chip through a serial port and reaches your PC over the same USB cable; [Run on the Nucleo](#run-on-the-nucleo) shows how to open it.

The same [Debug_Generic body](https://github.com/GNAT-Academic-Program/debug_generic/blob/004456d104a18ce7cac45872ac6f54f66ee10b4c/src/debug_generic.adb) converts the string to bytes in both builds. On the PC the bytes go to the terminal. On the Nucleo [Board_Log](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/debug/board_log.adb) sends them to USART2. We changed where the bytes go without changing the call that produces them.

## Probe the bus

I²C is a two-wire bus. Several chips share one data line and one clock line, and each has a seven-bit address. The controller starts every transaction by sending an address. A chip that recognizes its address pulls the data line low for one clock: the acknowledgement, or ACK. Let’s look for it before reading anything.

Our BMP390 is strapped to `0x77`, written `16#77#` in Ada. The controller handles the read/write bit.

Declare `Found : Boolean;` between `procedure Probe is` and `begin`. Local variables go there. Replace the `tick` line with this test.

```ada
Board.I2C_1.Probe (16#77#, Found);
if Found then
   Debug.Put_Line ("ACK at 0x77");
else
   Debug.Put_Line ("No ACK at 0x77");
end if;
```

`Board.I2C_1` is a package, not an object. It stands for one physical bus. `Probe` writes its answer into `Found`, so the variable is passed in rather than returned.

<details>
<summary>Full program · ../src/probe.adb</summary>

```ada
with Board;
with Gpio;
with Debug;

procedure Probe is
   Found : Boolean;
begin
   Board.Initialize;
   loop
      Gpio.Toggle (Board.Led);
      Board.I2C_1.Probe (16#77#, Found);
      if Found then
         Debug.Put_Line ("ACK at 0x77");
      else
         Debug.Put_Line ("No ACK at 0x77");
      end if;
      delay 0.5;
   end loop;
end Probe;
```

</details>


```bash
alr run probe
```

Expect `ACK at 0x77`. There is no chip on your PC. The stand-in board package in `pc/host/board.adb` answers the bus calls itself, and by default it pretends to be a BMP390 at 0x77.

Now make it pretend nothing is connected. The stand-in reads an environment variable called `SENSOR` when the program starts. Setting it to `absent` for one run, in a POSIX shell:

```bash
SENSOR=absent alr run probe
```

The LED still toggles. The console reports `No ACK at 0x77`. On real hardware, [Probe](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/i2c/stm32g431_i2c.adb#L124-L170) can also return false on a busy bus or a timeout. Either way, a failed probe points at the wiring or the device.

A successful probe is weaker than it looks. An ACK means a device exists at 0x77. It does not say which one. Several common sensors use that same address, the BMP280 and BME280 among them, and all of them acknowledge identically. On a real bus, a wrong module or a mislabeled breakout passes this test. To know we are talking to a BMP390, we have to ask the chip who it is. That is the next step.

## Read the chip ID

The BMP390 has a read-only identifier at register `0x00`. The expected byte is `0x60`. Three numbers are now in play.

| Value | Meaning | Who uses it |
| --- | --- | --- |
| `0x77` | Address on the bus | The controller selects a chip. |
| `0x00` | Register inside that chip | The chip selects a register. |
| `0x60` | Register contents | The application checks the identity. |

Bytes on the bus are `Storage_Element`s and a buffer of them is a `Storage_Array`, Ada’s `uint8_t[]`. Add `with System.Storage_Elements; use System.Storage_Elements;` to bring those names into scope. Declare `Id : Storage_Array (1 .. 1);` alongside `Found`: a one-byte array whose only index is 1. In the successful branch, replace the ACK message with two lines.

```ada
Board.I2C_1.Write_Read (16#77#, [1 => 16#00#], Id);
Debug.Put_Line ("Chip ID " & Debug.Hex (Natural (Id (1))));
```

The second argument is a one-element array literal holding the register number. The last argument is the receive buffer. Its length tells the bus how many bytes to read. `&` concatenates strings.

<details>
<summary>Full program · ../src/chip_id.adb</summary>

```ada
with Board;
with Gpio;
with Debug;
with System.Storage_Elements; use System.Storage_Elements;

procedure Chip_Id is
   Found : Boolean;
   Id : Storage_Array (1 .. 1);
begin
   Board.Initialize;
   loop
      Gpio.Toggle (Board.Led);
      Board.I2C_1.Probe (16#77#, Found);
      if Found then
         Board.I2C_1.Write_Read (16#77#, [1 => 16#00#], Id);
         Debug.Put_Line ("Chip ID " & Debug.Hex (Natural (Id (1))));
      else
         Debug.Put_Line ("No ACK at 0x77");
      end if;
      delay 0.5;
   end loop;
end Chip_Id;
```

</details>


```bash
alr run chip_id
```

Look for `Chip ID 0x60`.

**Try a different chip at the same address.** The stand-in has a second scenario, `SENSOR=other`, in which some other part sits at 0x77 and acknowledges like a BMP390 would.

```bash
SENSOR=other alr run chip_id
```

The probe succeeds but the ID is `0x42`. We can now detect a wrong module that an address scan would miss, and we will check identity before writing any configuration register.

## Read the temperature

The BMP390 returns a 24-bit sample, and each chip stores calibration coefficients the driver must apply. Putting those registers and the compensation formula in the loop would make every application repeat the work.

The [BMP390 driver](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.adb) already does it. We have to tell it which bus to use. The example does that in a separate file, [bmp.ads](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp.ads). That file is application code, not part of the driver: the driver never names a board, and this binding is the one line that does.

```ada
with BMP390;
with Board;

package BMP is new BMP390 (Bus => Board.I2C_1);
```

Read it right to left. `Board.I2C_1` supplies the bus required by `BMP390`. The result is a package called `BMP`. Ada calls this **generic instantiation**. If you know C++ templates, `BMP390` is a template whose parameter is a whole module rather than a type. `BMP` has operations such as `BMP.Open` and `BMP.Read_Temperature`, compiled for this bus and no other.

Add `with BMP;` to the main program. We need a sensor object to hold the calibration, a variable for the result and a configuration that enables temperature measurement.

```ada
Sensor : BMP.Sensor;
Temp_C : BMP.Temperature;
Settings : constant BMP.Pwr_Control :=
  (Temp_En => 1, Mode => BMP.Normal, others => <>);
```

`Pwr_Control` mirrors the chip’s power-control register bit for bit. The other fields keep their defaults. This step also moves the probe and ID check into a function, `Identify`, whose argument uses the address type from `I2C_Types`, so add `with I2C_Types;`. Once the ID matches, open the sensor once and sample in the loop.

```ada
BMP.Open (Sensor, 16#77#, Settings);
loop
   Gpio.Toggle (Board.Led);
   BMP.Read_Temperature (Sensor, Temp_C);
   Debug.Put_Line (Debug.Img (Integer (Temp_C)) & " C");
   delay 0.5;
end loop;
```

The driver returns a `Float`. `Integer (Temp_C)` is an explicit conversion; Ada never converts between numeric types silently.

<details>
<summary>Full program · ../src/temperature.adb</summary>

```ada
with Board;
with Gpio;
with Debug;
with System.Storage_Elements; use System.Storage_Elements;
with BMP;
with I2C_Types;

procedure Temperature is
   Sensor : BMP.Sensor;
   Temp_C : BMP.Temperature;

   function Identify (Addr : I2C_Types.I2C_Address) return Boolean is
      Found : Boolean;
      Id : Storage_Array (1 .. 1);
   begin
      Board.I2C_1.Probe (Addr, Found);
      if not Found then
         Debug.Put_Line ("No ACK at " & Debug.Hex (Natural (Addr)));
         return False;
      end if;
      Board.I2C_1.Write_Read (Addr, [1 => 16#00#], Id);
      Debug.Put_Line ("Chip ID " & Debug.Hex (Natural (Id (1))));
      return Id (1) = 16#60#;
   end Identify;

   Settings : constant BMP.Pwr_Control :=
     (Temp_En => 1, Mode => BMP.Normal, others => <>);
begin
   Board.Initialize;
   if Identify (16#77#) then
      BMP.Open (Sensor, 16#77#, Settings);
      loop
         Gpio.Toggle (Board.Led);
         BMP.Read_Temperature (Sensor, Temp_C);
         Debug.Put_Line (Debug.Img (Integer (Temp_C)) & " C");
         delay 0.5;
      end loop;
   else
      Debug.Put_Line ("Check the sensor before sampling");
      loop
         delay 1.0;
      end loop;
   end if;
end Temperature;
```

</details>


```bash
alr run temperature
```

Look for ` 25 C`. The simulated board supplied only **bytes**. The real driver read five calibration bytes in `Open`, assembled the sample from three bytes and computed the temperature. The simulation says nothing about conversion latency or electrical behavior.

**Try it.** `SENSOR=other alr run temperature` shows the unexpected ID and a diagnostic instead of a temperature.

## Share one bus

Add a second BMP390 at `0x76`. Should we instantiate the driver again?

In step 5, the package declaration selected **a bus** and the call to `Open` selected **a chip on that bus**. Both sensors use the same bus, so `bmp.ads` stays as it is. Replace `Sensor` with two objects, open them with separate addresses, and read each one with the same operation.

```ada
Inlet, Outlet : BMP.Sensor;
```

```ada
BMP.Open (Inlet,  16#77#, Settings);
BMP.Open (Outlet, 16#76#, Settings);
```

```ada
BMP.Read_Temperature (Inlet, Temp_C);
Debug.Put_Line ("Inlet " & Debug.Img (Integer (Temp_C)) & " C");
BMP.Read_Temperature (Outlet, Temp_C);
Debug.Put_Line ("Outlet" & Debug.Img (Integer (Temp_C)) & " C");
```

<details>
<summary>Full program · ../src/shared_bus.adb</summary>

```ada
with Board;
with Gpio;
with Debug;
with System.Storage_Elements; use System.Storage_Elements;
with BMP;
with I2C_Types;

procedure Shared_Bus is
   Inlet, Outlet : BMP.Sensor;
   Temp_C : BMP.Temperature;

   function Identify (Addr : I2C_Types.I2C_Address) return Boolean is
      Found : Boolean;
      Id : Storage_Array (1 .. 1);
   begin
      Board.I2C_1.Probe (Addr, Found);
      if not Found then
         Debug.Put_Line ("No ACK at " & Debug.Hex (Natural (Addr)));
         return False;
      end if;
      Board.I2C_1.Write_Read (Addr, [1 => 16#00#], Id);
      Debug.Put_Line ("Chip ID " & Debug.Hex (Natural (Id (1))));
      return Id (1) = 16#60#;
   end Identify;

   Settings : constant BMP.Pwr_Control :=
     (Temp_En => 1, Mode => BMP.Normal, others => <>);
begin
   Board.Initialize;
   if Identify (16#77#) and then Identify (16#76#) then
      BMP.Open (Inlet,  16#77#, Settings);
      BMP.Open (Outlet, 16#76#, Settings);
      loop
         Gpio.Toggle (Board.Led);
         BMP.Read_Temperature (Inlet, Temp_C);
         Debug.Put_Line ("Inlet " & Debug.Img (Integer (Temp_C)) & " C");
         BMP.Read_Temperature (Outlet, Temp_C);
         Debug.Put_Line ("Outlet" & Debug.Img (Integer (Temp_C)) & " C");
         delay 0.5;
      end loop;
   else
      Debug.Put_Line ("Check the sensor before sampling");
      loop
         delay 1.0;
      end loop;
   end if;
end Shared_Bus;
```

</details>


```bash
alr run shared_bus
```

```text
Inlet  25 C
Outlet 26 C
```

For this step the stand-in board plays a second BMP390 at 0x76. **Both return the same raw sample.** The second differs by one calibration byte in `pc/host/board.adb`. Had the driver kept the coefficients in a package variable, opening the outlet would have overwritten the inlet calibration and both would read 26 °C. Look at the private part of [BMP390.Sensor](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.ads): each record carries its own address and calibration.

Two chips with the same fixed address cannot be told apart by software on the same wires. Use different buses, with one driver instance per bus, or a hardware multiplexer.

That ends the tour on the PC. With a board, the next section flashes the same programs. Otherwise, [see what the compiler made of them](#what-survives-compilation).

## Run on the Nucleo

**What you need.** The [Nucleo-G431KB](https://www.st.com/en/evaluation-tools/nucleo-g431kb.html) is a development board from STMicroelectronics, sold by ST, Mouser, DigiKey and Farnell for about ten dollars. It is the size of an Arduino Nano. The chip on it, an STM32G431KB, is a 32-bit Arm Cortex-M4 microcontroller with 128 KB of flash and 32 KB of RAM. If your reference point is a Raspberry Pi, this is a different kind of machine: no operating system, no Linux, no shell. Your program is the only thing running. It starts at reset and keeps the whole chip to itself.

The board carries two chips. The STM32G431KB is the target. The other is a second STM32 running ST’s **ST-LINK** firmware, which makes it a programmer and debugger. It talks to your PC over USB and to the G431 over SWD, a two-wire debug port, and it also forwards the G431’s serial port to your PC as a virtual COM port. One USB cable therefore powers the board, flashes it and gives you a console. [OpenOCD](https://openocd.org/) is the PC-side program that drives the ST-LINK: it halts the G431, writes your firmware into its flash and resets it. It is in every Linux distribution and Homebrew. For the sensor steps you also need a BMP390 breakout, about ten dollars from Adafruit or similar, and jumper wires.

Use the same six source files from [ghal-tour.zip](ghal-tour.zip).

> **Status.** The six firmware images were built and linked while writing this guide, but not flashed, and no bus timing was measured. The expected behavior below follows from the sources. If what you see differs, [report it](https://github.com/GNAT-Academic-Program).

### Build and flash

```bash
cd ../nucleo
alr build
```

The manifest names one crate, the board. Alire pulls in the rest of the stack behind it. Accept the download.

| Layer | Crate | What it holds |
| --- | --- | --- |
| Board | `nucleo_g431kb` | Pin assignments, peripheral instances, `Board.Initialize` |
| MCU | `stm32g431` (repository `stm32g431_ghal`) | Register definitions, clock tree, peripheral drivers |
| Runtime | `light_tasking_stm32g4xx` | Startup code, clocks, `delay`, tasking (Jorvik profile) |
| Compiler | `gnat_arm_elf` | Ada cross compiler for Arm Cortex-M, named GNAT |

The build puts one image per step in `bin/`. Flash the first one. This replaces whatever firmware the G431 holds.

```bash
openocd -f board/st_nucleo_g4.cfg -c "program bin/blink verify reset exit"
```

Look for a one-second blink cycle. Repeat with `bin/console`. Its `tick` lines leave the G431 on USART2, a serial port. The ST-LINK chip forwards them over the USB cable, and your PC sees a serial device: `/dev/ttyACM0` on Linux, `/dev/cu.usbmodem*` on macOS. Open it with `screen`, which is on most systems, or any other serial terminal.

```bash
screen /dev/ttyACM0 115200
```

115200 is the speed in bits per second, matching what `Board_Log` configured. The other settings, 8 data bits, no parity, one stop bit, are every terminal’s defaults. Expect two `tick` lines per second.

### Connect the BMP390

Disconnect power before wiring. Use a 3.3 V breakout set to I²C mode, and check its address straps and the pull-ups on SDA and SCL. The [pin definitions](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board_gpio.ads#L30-L34) and the schematic locate the signals.

| Breakout | Nucleo-G431KB |
| --- | --- |
| Supply and ground | 3V3 and GND |
| SDA | PA8 |
| SCL | PA9 |
| Address | 0x77 for the first sensor, 0x76 for the optional second |

Flash `bin/probe`, `bin/chip_id` and `bin/temperature` in that order. Look for an ACK, ID 0x60 and a plausible reading. `bin/shared_bus` needs two sensors. The bundled G431 I²C driver’s bus timing has not been measured on a board; see [known issues](#known-issues).

### What changed between the two builds?

Compare `pc/alire.toml` and `nucleo/alire.toml`. A *crate* is an Alire package. The PC crate depends directly on the portable interfaces its simulated board uses. The Nucleo crate has one dependency.

```toml
[[depends-on]]
nucleo_g431kb = "*"
```

```bash
alr with --tree
```

Find `i2c_generic` beneath `stm32g431`. On the PC the simulated board provides the low-level I²C operations. On the Nucleo the MCU driver does. Both projects compile the same `src/` and `device/` files. Only the PC project includes `pc/host/`. The GHAL crates are vendored under `vendor/` and pinned by each manifest; `SOURCES.md` lists the upstream commits.

## What survives compilation

The call `Gpio.Toggle (Board.Led)` passes through a public interface and a data package before reaching the MCU. In C, three layers of wrappers would be three calls unless the optimizer inlined across files. What did the CPU get here?

From `tour/nucleo`, build the release profile and disassemble.

```bash
alr build --release
alr exec -- arm-eabi-objdump -d bin/blink > blink.dis
alr exec -- arm-eabi-size bin/temperature bin/shared_bus
```

Search `blink.dis` for `<gpio__toggle>:`. With Alire 2.1.1, `gnat_arm_elf` 16.1.0 and `light_tasking_stm32g4xx` 16.1.0, the image contains this.

```text
08000fe0 <gpio__toggle>:
 8000fe0:  f000 b9b4  b.w  800134c <stm32g431_gpio__driver_toggle>
```

The public entry point branches straight to the MCU procedure. The forwarding layer is gone. The compiler could do this because the instantiation gave it a statically known target; a function pointer would only be known at run time. Inlining and link-time optimization can change the result, so check the binary you ship.

### Optimization level

Compiling the [G431 GPIO instance](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/gpio/gpio.ads) on its own, with the same toolchain and flags as the Nucleo build, gives the same picture at every optimization level for all five GPIO entry points.

| Optimization | Public `Gpio.Set` | Intermediate `Data.Set` |
| --- | --- | --- |
| `-O0` | Stack frame and a call | Separate procedure calling the MCU driver |
| `-Os`, `-O2` | One branch to the MCU driver | Eliminated |

The listings are under `demo/assembly/` in the [host-test archive](ghal-host-test.zip).

### What the generics did not remove

`instances__i2c_1__write_read` still calls the I2C2 driver’s `Begin_Write`, `Send`, `Begin_Read` and `Recv`. Knowing the target at compile time removes the indirection, not the transaction.

The release images for steps 5 and 6 are 22,180 and 22,192 bytes of text, with 580 bytes of data and 8,456 of BSS. The second program adds a sensor record, not a driver instance. A second **instance** can add both code and state. Measure it by building with one and two used instances under identical settings and comparing the link maps. If large identical bodies survive, move the shared algorithm into a non-generic package.

## Inside the board

In step 4, `Board.I2C_1.Write_Read` selected a register and read a byte. Which STM32 peripheral generated the signals? The name suggests I2C1. On the Nucleo-G431KB it is **I2C2**.

[board.ads](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board.ads#L23) exports a package declared in [instances.ads](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/instances.ads). That package implements the I²C transaction with operations supplied by the G431 driver. The board chooses which controller those operations touch.

![The board binds a physical I2C2 controller, instantiates the generic I²C interface and exports Board.I2C_1. The application supplies that package to BMP390.](ghal-architecture.svg)

**Abstraction and hardware meet at the board.** The generic interface knows how to run a transaction. The MCU knows its controllers. The board knows which one reaches the connector. The application decides what is plugged into it.

## Peripheral instances

The Nucleo [Instances package](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/instances.ads) declares three pairs of packages. Each row is two instantiations and a public renaming.

| STM32G431 peripheral | MCU driver instance | Interface instance | Public name |
| --- | --- | --- | --- |
| USART2 | `USART_2` | `Console` | `Board.Console` |
| SPI1 | `SPI_1_HW` | `Spi_1` | `Board.Spi_1` |
| I2C2 | `I2C_2_HW` | `I2C_1` | `Board.I2C_1` |

A *formal* is a parameter in a generic declaration. An *actual* is what the instantiation supplies. In `Driver_Send => I2C_2_HW.Send`, the left side is the formal and the right side the actual.

### 1. Select a controller

One [MCU driver](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/i2c/stm32g431_i2c.ads) serves every I²C controller on the G431. The board selects I2C2 by supplying its register block and clock operations.

```ada
package I2C_2_HW is new STM32G431_I2C
  (Periph     => STM32G431xx.I2C.I2C2_Periph'Access,
   Get_Clock  => Clock_Tree.Get_I2C2_Clock,
   RCC_Enable => Clock_Tree.Enable_I2C2,
   RCC_Reset  => Clock_Tree.Reset_I2C2,
   RCC_Select_HSI16 => Clock_Tree.Select_I2C2_HSI16);
```

**Where `I2C2_Periph` comes from.** Every STM32 ships with an **SVD** file, a System View Description: the vendor’s XML listing of every peripheral, its registers, their bit fields and their addresses. The `stm32g431` crate contains Ada generated from that file by a tool, [svd2ada](https://github.com/AdaCore/svd2ada). Those are the register bindings in the MCU box of the diagram above. Where C has `stm32g431xx.h` and `I2C2->CR1 |= I2C_CR1_PE`, Ada has a volatile record type laid out bit for bit like the register block and one object, `I2C2_Periph`, overlaid at the controller’s base address. `I2C2_Periph.CR1.PE := 1` is the same read-modify-write, with no cast and no shift constant. `'Access` yields an **access value**, Ada’s typed pointer: it is `&I2C2_Periph` in C, except that the compiler checks it points at a register block of the right type and the formal `Periph` can accept nothing else. So the instance works on that block and no other.

Here is the I²C control register as svd2ada wrote it, abridged from [stm32g431xx-i2c.ads](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/svd/stm32g431kbxx/stm32g431xx-i2c.ads).

```ada
type CR1_Register is record
   PE     : CR1_PE_Field  := 16#0#;   --  Peripheral enable
   --  ...
   DNF    : CR1_DNF_Field := 16#0#;   --  Digital noise filter
   ANFOFF : CR1_ANFOFF_Field := 16#0#;
   --  ...
end record
  with Volatile_Full_Access, Object_Size => 32;

for CR1_Register use record
   PE     at 0 range 0 .. 0;
   --  ...
   DNF    at 0 range 8 .. 11;
   ANFOFF at 0 range 12 .. 12;
   --  ...
end record;

I2C2_Periph : aliased I2C_Peripheral
  with Import, Address => I2C2_Base;
```

The `for ... use record` block is a **representation clause**. It pins each field to a bit range, `DNF at 0 range 8 .. 11`, as the reference manual draws it, and the compiler rejects a layout where fields overlap or do not fit. `Volatile_Full_Access` makes every touch of a field a whole 32-bit access to the register. `Import, Address => I2C2_Base` lays the record over the controller at its base address. The datasheet table has become a type.

### 2. Instantiate the portable interface

The [I²C interface](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_interface.ads) takes ten procedures. Six cover control and probing. Four are enough to implement `Write`, `Read` and `Write_Read` on any controller.

```ada
package I2C_1 is new I2C_Interface
  (Driver_Init        => I2C_2_HW.Init,
   Driver_Enable      => I2C_2_HW.Enable,
   Driver_Disable     => I2C_2_HW.Disable,
   Driver_Reset       => I2C_2_HW.Reset,
   Driver_Recover     => I2C_2_HW.Recover,
   Driver_Probe       => I2C_2_HW.Probe,
   Driver_Begin_Write => I2C_2_HW.Begin_Write,
   Driver_Begin_Read  => I2C_2_HW.Begin_Read,
   Driver_Send        => I2C_2_HW.Send,
   Driver_Recv        => I2C_2_HW.Recv);
```

Inside [I2C_Interface](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_interface.adb#L1-L24), the control procedures instantiate `I2C_Control` and the data procedures instantiate `I2C_Data`, whose `Write_Read` calls `Driver_Send`, now bound to `I2C_2_HW.Send`. The transaction algorithm never names a controller. A renaming in [board.ads](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board.ads#L23) publishes the instance.

```ada
package I2C_1 renames Instances.I2C_1;
```

### 3. Bind an external device

The [BMP390 specification](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.ads#L14-L16) declares a formal package.

```ada
generic
   with package Bus is new I2C_Interface (<>);
package BMP390 is
```

The actual must be an instance of `I2C_Interface`; the `(<>)` leaves that instance’s own parameters unconstrained. A package that merely has the same procedure names does not qualify. The application supplies the board’s instance.

```ada
with BMP390;
with Board;

package BMP is new BMP390 (Bus => Board.I2C_1);
```

The bus is fixed at compile time. Each `BMP.Sensor` holds its own address and calibration at run time.

## Trace a transaction

The [BMP390 driver](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.adb#L146-L152) reads register `16#00#` exactly as we did by hand in step 4.

```ada
function Read_Chip_Id (Dev : Sensor) return Chip_Id is
   Tx : constant Storage_Array (1 .. 1) := [1 => Chip_Id_Reg];
   Rx : Storage_Array (1 .. 1) := [1 => 0];
begin
   Bus.Write_Read (Dev.Addr, Tx, Rx);
   return Chip_Id (Rx (1));
end Read_Chip_Id;
```

[I2C_Data.Write_Read](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_data.adb#L29-L46) turns that into four driver calls.

| Operation | What happens |
| --- | --- |
| `Begin_Write` | Address 0x77 for writing. Leave the bus active after one byte. |
| `Send` | Send 0x00, the register number. |
| `Begin_Read` | Repeated START, same address, request one byte. |
| `Recv` | Receive 0x60, NACK the last byte, STOP. |

The [host tests](#host-tests) replace the four primitives with procedures that print and check each call, so you can see this trace without a logic analyzer.

The critical detail is `Stop => False` on the write. It keeps the transaction open for the repeated START, a second START with no STOP between. Most register-based chips need it, because a STOP resets their register pointer. The [G431 driver](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/i2c/stm32g431_i2c.adb#L175-L246) maps `Stop` to the controller’s `AUTOEND` bit. Another MCU can implement it differently without touching the transaction or the sensor driver.

## Change boards

Both the Nucleo and the STM32F746G-DISCO export `Board.I2C_1`, so the BMP390 driver and `bmp.ads` carry over unchanged. The hardware behind the name differs.

| | [Nucleo-G431KB](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/instances.ads) | [STM32F746G-DISCO](https://github.com/GNAT-Academic-Program/stm32f746g_disco/blob/b6fac4068ff71e25556fc1f6ebc19cd98f0dc7bc/src/instances.ads) |
| --- | --- | --- |
| Controller | I2C2 | I2C1 |
| SDA / SCL | PA8 / PA9 | PB9 / PB8 |
| Opened by `Board.Initialize` | Yes | Only I2C3, for touch |

Change the board dependency and runtime and rewire the sensor. For this [DISCO revision](https://github.com/GNAT-Academic-Program/stm32f746g_disco/blob/b6fac4068ff71e25556fc1f6ebc19cd98f0dc7bc/src/board.adb#L52-L108), also open the header bus in board initialization with [I2C_1_GPIO](https://github.com/GNAT-Academic-Program/stm32f746g_disco/blob/b6fac4068ff71e25556fc1f6ebc19cd98f0dc7bc/src/i2c/i2c_1_gpio.ads).

```ada
I2C_1_GPIO.Configure;
I2C_1.Open ((Speed => I2C_Types.Standard_Mode,
             Role  => I2C_Types.Master_Only));
```

If a board exports a different bus name, change the actual in `bmp.ads`.

## Run 2048 on the DISCO

The default target of [ghal_examples](https://github.com/GNAT-Academic-Program/ghal_examples) is the DISCO. Its [board package](https://github.com/GNAT-Academic-Program/stm32f746g_disco/blob/b6fac4068ff71e25556fc1f6ebc19cd98f0dc7bc/src/instances.ads#L94-L136) shows composition at a larger scale.

![The F746 board composes the framebuffer over DC and SDRAM, and touch over FT5336 on I2C3.](ghal-disco.svg)

**Display.** `FB_Interface` is instantiated with operations from the display controller (layers, buffer selection, reload) and the SDRAM interface (allocation). The game draws into a hidden buffer and calls `Board.FB_1.Update_Layers`.

**Touch.** The board passes `I2C_3.Write` and `I2C_3.Write_Read` to the FT5336 driver, then binds that driver to `Touch_Interface`. The board instantiates the touch driver because the part is soldered on; the Nucleo leaves the sensor choice to the application.

```bash
git clone https://github.com/GNAT-Academic-Program/ghal_examples
cd ghal_examples
alr build
openocd -f board/stm32f746g-disco.cfg \
  -c "program bin/demo_2048 verify reset exit"
```

## Clocks, startup and the runtime

### What the runtime is

A C program on a bare microcontroller still needs code you did not write: the vector table, the reset handler that copies `.data` and zeroes `.bss`, `SystemInit` for the PLL, and whatever libc you link. In Ada that bundle is the **runtime**, and it also implements language features that need support at run time, such as `delay` and tasking. GNAT ships several profiles per chip. `light` has no tasking, heap or exception propagation. `light-tasking`, used here, adds the **Jorvik profile**: a restricted tasking model defined in the Ada standard itself, in Annex D, not by GNAT or by this project. Jorvik is the Ada 2022 successor to Ravenscar, the profile used in certified avionics and space software, where the runtime has to be small enough to be reviewed line by line. It keeps what makes that possible: tasks are static and never terminate, there is no abort and no task hierarchy, and protected objects use ceiling locking, so schedulability analysis stays tractable. It relaxes three Ravenscar rules: a protected object may have several entries, entry queues may hold more than one task, and relative delays such as `delay 0.5` are allowed. Both runtimes used in this guide, for the G4 and the F746, declare `pragma Profile (Jorvik)` in their `system.ads`. `light_tasking_stm32g4xx` is that profile built for the STM32G4 family, selected in the board manifest like any other crate.

So `delay 0.5` is a standard language feature served by a standard profile, timed by SysTick. And the runtime, not the board, programs the system clock before your first line runs.

### Following one clock

[`Board.Initialize`](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board.adb) opens I2C2 in `Standard_Mode`, which means 100 kHz, on a chip whose system clock is 80 MHz. Where does the I²C timing come from?

A clock setting has two consumers. The runtime programs the hardware. The MCU driver needs to know the resulting frequency. The board gives the same plan to both through Alire configuration.

![The Nucleo supplies clock configuration to the runtime and MCU. Clock_Tree combines those settings with live RCC fields and exposes Get_I2C2_Clock to the board instance.](ghal-clocks.svg)

```toml
[configuration.values]
light_tasking_stm32g4xx.SYSCLK_Src = "PLLRCLK"
stm32g431.SYSCLK_Src               = "PLLRCLK"

light_tasking_stm32g4xx.PLL_M_Div = 4
light_tasking_stm32g4xx.PLL_N_Mul = 40
light_tasking_stm32g4xx.PLL_R_Div = "DIV2"
stm32g431.PLL_M_Div               = 4
stm32g431.PLL_N_Mul               = 40
stm32g431.PLL_R_Div               = "DIV2"
```

From HSI16: 16 MHz ÷ 4 × 40 ÷ 2 = **80 MHz**, with AHB and APB prescalers at one. The duplication is a maintenance hazard: a mismatch compiles fine and computes wrong divisors.

[Clock_Tree](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/clock_tree.adb#L24-L161) derives peripheral frequencies from that configuration plus the live RCC registers. The I2C2 instance from the [previous section](#peripheral-instances) binds `Get_Clock` to `Clock_Tree.Get_I2C2_Clock`, which reads the `I2C2SEL` selector in `CCIPR1` and answers PCLK1, SYSCLK or HSI16 accordingly. When `Board.Initialize` opens the bus, the bundled [I²C driver](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/i2c/stm32g431_i2c.adb#L51-L97) first calls `RCC_Select_HSI16`, so the controller runs from the 16 MHz oscillator whatever the system clock is. It then loads `TIMINGR` from the reference manual’s table for a 16 MHz kernel: PRESC 3, SCLH 15, SCLL 19. Each tick is 250 ns, the high and low phases add up to 9 µs, and with the synchronisation delays SCL lands near 100 kHz. Ask `Get_I2C2_Clock` now and it reports 16 MHz.

The driver never asks. Its timings are a table, not a computation, which is why `Get_Clock` sits unused in this instance; see [known issues](#known-issues). The SPI and USART drivers on the same chip do read `Get_Clock` and divide the 80 MHz it returns down to the requested rate, and the F746 I²C driver derives its timings from it. `Board.Initialize` then configures the LED and pins and opens USART2, I2C2 and SPI1, in that order, with every instance already in existence.

## Control and data planes

Why keep a separate `Gpio_Control` package when its only procedure forwards to `Driver_Configure`?

GPIO alone does not justify it. Every GHAL interface follows the same four-package shape, so that a reader who knows one knows them all, and so that the peripherals where the split matters have a place for the policy.

| Package | Responsibility | SPI example |
| --- | --- | --- |
| `X_Types` | Vocabulary shared by interface, driver and caller | Mode, clock, data size, errors |
| `X_Control` | Lifecycle and operating state | Init, enable, disable, reset |
| `X_Data` | Payload and per-transfer policy | Buffer iteration, dummy transmit bytes |
| `X_Interface` | Public API and sequencing across the two | Open initializes then enables |

The split is functional, not concurrent. It implies neither two tasks nor two hardware resources. What it buys is a home for decisions that are not register work.

The 2048 demo draws into two layers, the board and the status line, each with a visible and a hidden buffer. The F746 display controller driver offers two operations for this: point a layer at a buffer, and reload. Nothing in it knows that the two layers make one picture. [FB_Control.Update_Layers](https://github.com/GNAT-Academic-Program/fb_generic/blob/3d00db68eaa1d5dbe40ad01b08e39b7085bedbdf/src/fb_control.adb#L55-L83) does.

```ada
procedure Update_Layers is
begin
   for Layer in LCD_Layer loop
      if Layers (Layer).Is_Initialized then
         declare
            S : Layer_State renames Layers (Layer);
         begin
            DC_Set_Frame_Buffer
              (Layer, (if S.Hidden = 0 then S.Buffer_0 else S.Buffer_1));
            S.Hidden := 1 - S.Hidden;
         end;
      end if;
   end loop;

   --  Single reload for all layers
   DC_Reload (Immediate);
end Update_Layers;
```

The loop stages a new address for every layer. The one reload after it commits them together, so the screen never shows a new board over the old score. Move the reload inside the loop and it can. That is a rule about when the picture may change, not about which bit starts the controller, so it lives in the Control package, above the register driver, and any display controller that supplies the two operations inherits it. The per-driver breakdown, the display walkthrough and a design sketch for a DMA Ethernet driver are in [DESIGN-NOTES.md](DESIGN-NOTES.md).

## Write a device driver

Keep the register map, command encoding, calibration and device state in the device driver. Express hardware dependencies as generic parameters. A formal package demands a full GHAL instance; a formal procedure accepts anything with the right profile.

### I²C

A register reader that needs only `Write_Read` can take it as a formal procedure.

```ada
with I2C_Types;
with System.Storage_Elements; use System.Storage_Elements;

generic
   with procedure Write_Read
     (Target : I2C_Types.I2C_Address;
      Tx_Buf : Storage_Array;
      Rx_Buf : out Storage_Array);
function Read_Register
  (Addr : I2C_Types.I2C_Address; Reg : Storage_Element)
   return Storage_Element;
```

```ada
function Read_Register
  (Addr : I2C_Types.I2C_Address; Reg : Storage_Element)
   return Storage_Element
is
   Rx : Storage_Array (1 .. 1);
begin
   Write_Read (Addr, [1 => Reg], Rx);
   return Rx (1);
end Read_Register;
```

```ada
function Read_Byte is new Read_Register (Board.I2C_1.Write_Read);
```

`Read_Byte (16#77#, 16#00#)` reads the BMP390 ID. The profile constrains types and modes. The supplied procedure must still preserve the repeated START.

### SPI

SPI is full duplex: every exchange sends a byte and receives one. The G431 driver [does one exchange](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/spi/stm32g431_spi.adb#L147-L189). The portable [Spi_Data](https://github.com/GNAT-Academic-Program/spi_generic/blob/4644f66d5de5db216fc264abbc36ae53ad56244e/src/spi_data.adb) decides the policy: discard received bytes during a write, send `16#FF#` during a read. A JEDEC ID read holds chip select low across both.

```ada
declare
   Cmd : constant Storage_Array := [1 => 16#9F#];
   Id  : Storage_Array (1 .. 3);
begin
   Gpio.Clr (Board.Spi_1_Cs);
   Board.Spi_1.Write (Cmd);
   Board.Spi_1.Read (Id);
   Gpio.Set (Board.Spi_1_Cs);
exception
   when others =>
      Gpio.Set (Board.Spi_1_Cs);
      raise;
end;
```

A driver that released CS after every `Write` would break this command. A device that needs a different dummy byte is a per-device policy, which is why it does not live in the MCU driver. The handler assumes exceptions propagate; on a restricted runtime, use an explicit status path. For a reusable flash driver, pass the bus and the chip-select pin as generic parameters.

## Port GHAL

**A new board, same MCU.** Start from [nucleo_g431kb](https://github.com/GNAT-Academic-Program/nucleo_g431kb). Define pins in `board_gpio.ads`, bind controllers in `instances.ads`, publish names in `board.ads`, open the promised buses in `board.adb`. Keep runtime and MCU clock settings consistent and check every instance against the schematic and reference manual.

**A new MCU.** Start from [stm32g431_ghal](https://github.com/GNAT-Academic-Program/stm32g431_ghal). Provide a runtime, register definitions, clock control and the operations each interface requires. Test two instances of the same peripheral kind to catch code that hardcodes the first controller. GPIO binds differently: the MCU defines the pin type and instantiates [Gpio](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/gpio/gpio.ads) once; the board supplies pins such as `Board.Led`.

**A different architecture.** The [NEORV32 UART](https://github.com/GNAT-Academic-Program/neorv32_ghal/blob/0c9dbb829263eeabbab33783096ab90c42b3a542/src/uart/neorv32_uart.ads) on a RISC-V softcore takes a port and a clock function defaulting to the FPGA’s SYSINFO frequency. There is no RCC gate to bind. The driver rejects frame formats the hardware lacks, so an 8N1 console ports and a parity protocol needs a decision.

**Runtime.** Changing the runtime changes the dependency graph; changing PLL factors changes only configuration values. A component that needs a runtime service can ask for it as a generic formal. Tasking code, like the [2048 tasks](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/demo_2048/tasking.ads), needs a tasking runtime by construction.

## Host tests

Extract [ghal-host-test.zip](ghal-host-test.zip). One Alire project runs three checks with assertions on.

```bash
cd demo
alr run
```

| Test | Production code exercised | Hardware substitute |
| --- | --- | --- |
| `check_id.adb` | `bmp.ads`, BMP390 driver, I²C interface | A scripted board checks address, STOP and ACK flags and returns a simulated ID. |
| `check_spi.adb` | `Spi_Interface`, `Spi_Control`, `Spi_Data` | A recording transfer primitive checks state sequence, command byte and dummy bytes. |
| `check_fb.adb` | `FB_Interface`, `FB_Control`, `FB_Data` | Address tokens replace buffers. Checks sizes, visibility, both swaps, one reload per update. |

```text
Begin_Write  target 0x77   length 1   stop FALSE
Send         0x00
Begin_Read   target 0x77   length 1   stop TRUE
Recv         0x60                     ack FALSE
PASS  BMP390 chip ID = 0x60 (simulated)
PASS  SPI lifecycle, command and three dummy transfers
PASS  framebuffer swaps, one reload per update, async wait
```

The tests check behavior at the generic interface. Clocks, register behavior, timing and interrupts need the target.

## Working on GHAL

A feature belongs at the lowest level that knows enough to implement it. Ask which other implementation should inherit the change.

| Change | Starting point | Regression test |
| --- | --- | --- |
| New PCB, same MCU | [Nucleo pin map](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board_gpio.ads), instances, manifest | Pin mux, clocks, startup order, public names. |
| New register-based sensor | [BMP390](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.ads) and its [binding](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp.ads) | Two addresses on one fake bus; state stays separate. |
| NACK handling | MCU driver | Inject NACK, arbitration loss, timeout; next transaction still works. |
| Sequencing of every combined I²C transfer | [I2C_Data](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_data.adb) and its [proof harness](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_proof_harness.ads) | Record address, lengths, STOP and ACK across both phases. |
| New display controller | [DC_Interface](https://github.com/GNAT-Academic-Program/dc_generic/blob/ef15c9bac357b7a1aa0cd1fce33f03297aec0cfa/src/dc_interface.ads), MCU implementation, board binding | Two layer addresses, one reload. |
| New SPI flash part | [device primitives](https://github.com/GNAT-Academic-Program/w25q128/blob/c570f7e73d1c24ef055e793402da28d1f6078534/src/w25q128_spi.ads) versus [NOR flash policy](https://github.com/GNAT-Academic-Program/nor_flash_generic/blob/b223c7fb9949008120b8e5ccb70a492b30b9832a/src/nor_flash_data.adb) | Page size, addressing, dummy cycles, erase, busy timeout. |

### Develop against a local checkout

In `demo/`, run `alr run` for a passing baseline and `alr pin` to see the vendored sources. To work on `spi_generic`, point its pin at your checkout in `demo/alire.toml`.

```toml
spi_generic = { path = "../spi_generic" }
```

Change the dummy byte in `src/spi_data.adb` from `16#FF#` to `16#00#` and `alr run` again. The SPI check fails. Restore it and the pin when done. When changing a generic formal, enumerate every instantiation: board crates, nested generic bodies, examples and proof harnesses. A new mandatory formal breaks all of them.

### Debug on the board

The ST-LINK is also a debugger. Leave `openocd -f board/st_nucleo_g4.cfg` running in one terminal as a GDB server. In another, start GNAT’s GDB, which understands Ada, on the image you flashed.

```bash
alr exec -- arm-eabi-gdb bin/probe
(gdb) target extended-remote :3333
(gdb) monitor reset halt
(gdb) break probe.adb:11
(gdb) continue
(gdb) next
(gdb) print found
```

### A first contribution

The [SPI read loop](https://github.com/GNAT-Academic-Program/spi_generic/blob/4644f66d5de5db216fc264abbc36ae53ad56244e/src/spi_data.adb) always sends 0xFF. Add an overload taking a fill byte, with the original delegating 0xFF. Extend `check_spi.adb` first with a read expecting 0x00. Check empty, single-byte and non-one-based buffers. On the board, capture SCK, MOSI, MISO and CS for both cases and include the trace and a code-size comparison in the change.

With any change, name the affected crates and instances, include a repeatable test, the compiler and profile, and the clock configuration for timing-sensitive work. For SPARK changes, report the instance analyzed, what was proved and what remains.

## Known issues

Found while writing this guide. Each is a good first contribution.

- **G431 I²C timing.** The upstream [driver](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/i2c/stm32g431_i2c.adb#L51-L97) writes `I2C1SEL` for every instance, so on the Nucleo’s I2C2 the 16 MHz timings run against an unselected 80 MHz PCLK. The bundled copy adds an `RCC_Select_HSI16` formal and `Clock_Tree.Select_I2Cx_HSI16` hooks. That compiles and links; SCL has not been measured. The timings are still fixed for HSI16 rather than derived from `Get_Clock`, as the [F746 driver](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c.adb#L42-L83) does.
- **NOR flash completion.** [Poll_WIP](https://github.com/GNAT-Academic-Program/nor_flash_generic/blob/b223c7fb9949008120b8e5ccb70a492b30b9832a/src/nor_flash_data.adb#L28-L45) has a counter but no timeout exit.
- **Framebuffer semantics.** [Update_Layer](https://github.com/GNAT-Academic-Program/fb_generic/blob/3d00db68eaa1d5dbe40ad01b08e39b7085bedbdf/src/fb_control.adb#L29-L54) ignores `Copy_Back`. Specify which buffer holds which pixels after a swap.
- **Stale example.** [spi_0.adb](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/spi_0.adb) passes a bus object the [current interface](https://github.com/GNAT-Academic-Program/spi_generic/blob/4644f66d5de5db216fc264abbc36ae53ad56244e/src/spi_interface.ads) no longer takes.
- **This guide on hardware.** The Nucleo images were linked, not flashed. [Run on the Nucleo](#run-on-the-nucleo) needs confirming on a board.

Fixed in the bundled copies under `vendor/` and `device/`, still open upstream: GNATprove listed as a build dependency of `i2c_generic` and `machine_types`; the stale PB6/PB7 comment in the Nucleo `board.ads`; the `Modee` field in `BMP390.Pwr_Control`, now `Mode` of type `Power_Mode`; and `Debug.Hex` printing eight digits for a byte. `SOURCES.md` in each archive lists the patches.

## Contracts and verification

A successful instantiation checks Ada compatibility. It cannot establish that two clock hooks refer to the same controller, that a pin has the right alternate function or that a device accepts a repeated START. Capture each obligation at the level that can test it.

| Evidence | Establishes | Leaves open |
| --- | --- | --- |
| Compile a board instance | Types, profiles and formal package relationships match | Physical identity, startup order |
| Host test with a recording driver | Operation order and values for the scenarios run | Register behavior, scheduling, timing |
| SPARK proof of a generic or driver | The properties discharged for that model and instance | External contracts, unproved bodies |
| Capture on the target | Observed signals under the tested configuration | Other clock plans, parts, failure modes |

SPARK is the subset of Ada that GNATprove can analyze. A proof shows a body meets its contract for every input, not only the inputs a test used. Some GHAL crates carry SPARK contracts. The portable [I²C proof harness](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_proof_harness.ads) instantiates `I2C_Data` with stand-in operations, and the F746 driver splits register access into a [non-SPARK port](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c_port.ads) and a [SPARK body](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c.adb). Details are in [DESIGN-NOTES.md](DESIGN-NOTES.md).

**Failure and concurrency.** The bare-metal runtimes restrict exception propagation; the F746 driver’s `Fault` is `No_Return`, so a proof covers the normal path while a fault halts. A caller that must retry needs a recoverable result. A package instance gives a peripheral an identity but does not serialize callers. Two tasks sharing a bus must coordinate whole transactions, not bytes, or a second transaction can slip between the two phases of `Write_Read`. The [2048 tasks](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/demo_2048/tasking.adb#L100-L150) show that coordination done above the HAL.

## Find a crate

An Alire manifest says which crates a build requires. An Ada instantiation says which implementation satisfies an interface. The MCU crate depends on `i2c_generic` for its types; the board instantiates `I2C_Interface` with the MCU’s procedures.

| Responsibility | Source |
| --- | --- |
| Shared numeric types | [machine_types](https://github.com/GNAT-Academic-Program/machine_types) |
| Peripheral interfaces | [i2c_generic](https://github.com/GNAT-Academic-Program/i2c_generic) · [spi_generic](https://github.com/GNAT-Academic-Program/spi_generic) · [usart_generic](https://github.com/GNAT-Academic-Program/usart_generic) · [gpio_generic](https://github.com/GNAT-Academic-Program/gpio_generic) |
| Display and input | [dc_generic](https://github.com/GNAT-Academic-Program/dc_generic) · [fb_generic](https://github.com/GNAT-Academic-Program/fb_generic) · [touch_generic](https://github.com/GNAT-Academic-Program/touch_generic) · [gesture](https://github.com/GNAT-Academic-Program/gesture) |
| Memory | [sdram_generic](https://github.com/GNAT-Academic-Program/sdram_generic) · [nor_flash_generic](https://github.com/GNAT-Academic-Program/nor_flash_generic) |
| Console output | [debug_generic](https://github.com/GNAT-Academic-Program/debug_generic) |
| Runtimes | `light_tasking_stm32g4xx` · [light-tasking-stm32f746](https://github.com/GNAT-Academic-Program/light-tasking-stm32f746) |
| MCU drivers | [stm32g431](https://github.com/GNAT-Academic-Program/stm32g431_ghal) · [stm32f746](https://github.com/GNAT-Academic-Program/stm32f746_ghal) · [neorv32](https://github.com/GNAT-Academic-Program/neorv32_ghal) |
| Board support | [nucleo_g431kb](https://github.com/GNAT-Academic-Program/nucleo_g431kb) · [stm32f746g_disco](https://github.com/GNAT-Academic-Program/stm32f746g_disco) |
| Devices | [BMP390 example](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.ads) · [ft5336](https://github.com/GNAT-Academic-Program/ft5336) · [is42s32400f](https://github.com/GNAT-Academic-Program/is42s32400f) · [w25q128](https://github.com/GNAT-Academic-Program/w25q128) |
| Applications | [ghal_examples](https://github.com/GNAT-Academic-Program/ghal_examples) |

Older G431 examples pass bus objects such as `Board.I2C_1_Dev`. The current interfaces represent each bus as a package instance.
