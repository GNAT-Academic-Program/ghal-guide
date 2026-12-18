# GHAL

## What is GHAL?

**GHAL (Generic Hardware Abstraction Layer)** is a set of Ada components for building bare-metal firmware that you can move between boards. A sensor driver written against GHAL does not know which microcontroller it runs on. The board says which hardware controller is behind each name, and the compiler connects the two.

If you have written C for a microcontroller, you know the two usual ways to get portability. A struct of function pointers costs an indirect call on every operation. A pile of `#ifdef`s does not compose. GHAL uses Ada generics instead: a driver declares the operations it needs, and a board supplies them. The connection is made at compile time, so the public call `Gpio.Toggle` compiles to [one branch instruction](#what-survives-compilation) into the MCU driver. The complete temperature monitor you will build here, runtime included, links to about 22 KB of code on a Cortex-M4.

You do not need a board to start. The tour runs the real I²C and sensor code on your PC against a simulated bus. One command builds everything and shows the output in seconds. The same six source files then build for a Nucleo-G431KB without change.

**Where the project stands.** GHAL comes from the GNAT Academic Program at AdaCore. Today it supports two STM32 boards, the Nucleo-G431KB and the STM32F746G-DISCO, with a RISC-V port in progress. The drivers are blocking and polled. There are no interrupt-driven or DMA transfers yet. The toolchain is the free FSF GNAT compiler, installed by [Alire](https://alire.ada.dev/), the Ada package manager. Everything is open source.

**Who this guide is for.** You have programmed in C, Java, C#, Python or something similar. You know what a register and a bus are, or are willing to find out. No Ada is assumed. The guide has three parts.

| Part | Read it if | Length |
| --- | --- | --- |
| **Guided tour** | You want to see GHAL work. Six programs, from a blinking LED to two sensors sharing one bus. | About an hour |
| **Inside GHAL** | You want to know what the compiler did, how a board binds a controller to a name, and where the clocks come from. | Reference manual territory |
| **Contribute** | You want to write a driver, port a board or change the framework. | For Ada developers |

[Start the tour](#blink-an-led) · [See what the compiler produced](#what-survives-compilation) · [Contribute](#working-on-ghal)

## Ada for people who know C

The tour explains each Ada construct when it first appears. This table is the cheat sheet. Come back to it when a line looks strange.

| You will see | Closest thing in C | What is different |
| --- | --- | --- |
| `with Board;` | `#include "board.h"` | Imports a compiled package, not text. There is no preprocessor. |
| `package` spec and body | `.h` and `.c` pair | The spec is checked against the body. A client sees only the spec. |
| `generic ... package X` | A template, or a macro-generated module | Parameters can be types, values, procedures or whole packages. Expanded at compile time. |
| `package BMP is new BMP390 (Bus => Board.I2C_1);` | Instantiating a template | Produces a new package named `BMP`. Read it right to left. |
| `16#77#` | `0x77` | Base, then digits between `#`. |
| `Storage_Array`, `Storage_Element` | `uint8_t[]`, `uint8_t` | Ada's name for raw bytes. Arrays know their own bounds. |
| `[1 => 16#00#]` | `{0x00}` | An array literal with explicit index. Ada 2022 uses square brackets. |
| `Id (1)` | `id[0]` | Parentheses index arrays. Bounds are whatever you declared. |
| `X'Image`, `X'Access` | `printf("%d", x)`, `&x` | Attributes hang off a name with a tick. |
| `(Temp_En => 1, others => <>)` | A designated initializer | `others => <>` means "leave the rest at their defaults". |
| `type Sensor is limited private;` | An opaque struct you cannot copy | Clients cannot see inside or assign it. |
| `delay 0.5;` | `sleep`, `HAL_Delay` | Provided by the runtime, timed by SysTick on the board. |
| the runtime | crt0, `SystemInit`, the vector table and a libc subset in one library | Chosen as a crate. See [Clocks, startup and the runtime](#clocks-startup-and-the-runtime). |
| `pragma Assert`, exceptions | `assert`, no equivalent | On a bare-metal runtime an unhandled exception stops the program. |

Casing is a convention. Ada is case-insensitive, and `Board.I2C_1` is the same name as `board.i2c_1`. Statements end with a semicolon. Blocks end with `end` and the name they close.

## Blink an LED

The monitor will eventually take a sample every half second. For now, toggle the board’s LED each time through the loop so you can see the sampling interval.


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


The two `with` clauses import the `Board` and `Gpio` packages. A `procedure` with no parameters is the program. `Board.Initialize` prepares the hardware once. The loop then calls `Gpio.Toggle` with the pin that the board names `Board.Led`. The `delay` is in seconds. On the board, the runtime implements it with the SysTick timer.

On the Nucleo-G431KB, the [pin map](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board_gpio.ads#L9-L12) assigns the green LED to PB8. Move the LED to another pin on a custom board and only that assignment needs to change, provided the new pin supports the same output configuration.

### Run the program

Install [Alire](https://alire.ada.dev/) and extract [ghal-tour.zip](ghal-tour.zip). The archive contains two Alire projects that share the same Ada sources. Start in the PC project so you can run the monitor without a board.

```bash
cd tour/pc
alr run blink
```

On the first run, accept Alire’s offer to set up the native toolchain. Alire reads `alire.toml`, resolves the dependencies, builds the programs and launches `blink`. Expect a long first download. Besides the compiler, two upstream crates still list the GNATprove prover as a dependency, so Alire fetches it even for this example. That is a [known issue](#known-issues), not something you need.

The simulated board prints `LED on` and `LED off`. Stop with **Ctrl+C**. Stay in `tour/pc` for the next five steps. Run `alr run --list` to see the six executables.

Each step shows the change from the previous program. You can edit the files in `tour/src` or run the supplied versions directly. With a Nucleo-G431KB you can also [build these same programs for the board](#run-on-the-nucleo).

**Try it.** In `../src/blink.adb`, change `delay 0.5;` to `delay 0.1;` and rerun the command. Five full cycles per second take ten toggles. The delay is in seconds, and the loop also takes time to execute.

## Add a console

A blinking LED tells us the program is running. We’ll need a way to see what the sensor returns. First, print a known string on every toggle.

Add `with Debug;` at the top and one line inside the loop.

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

On the PC, each LED message is now followed by `tick`. On the Nucleo you see the LED itself and read `tick` on the ST-LINK serial port at **115200 baud, 8N1**. If the LED toggles but the terminal stays blank, check the port and its settings before changing the loop.

The same [Debug_Generic body](https://github.com/GNAT-Academic-Program/debug_generic/blob/004456d104a18ce7cac45872ac6f54f66ee10b4c/src/debug_generic.adb) converts the string to bytes in both builds. On the PC those bytes go to the terminal. On the Nucleo [Board_Log](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/debug/board_log.adb) sends them to USART2. We changed where the bytes go without changing the call that produces them.

## Probe the bus

I²C is a two-wire bus. Several chips share one data line and one clock line, like a tiny network where every chip has a seven-bit address. The controller begins every transaction by sending an address. A chip that recognizes its address pulls the data line low for one clock. That is the acknowledgement, or ACK. Let’s look for it before trying to read anything.

The BMP390 in this example uses the seven-bit address `0x77`. Ada writes hexadecimal literals as `16#77#`. Pass the address as is. The controller handles the read/write bit.

Declare `Found : Boolean;` between `procedure Probe is` and `begin`. Local variables go in that slot, before the body. Replace the line that prints `tick` with this test.

```ada
Board.I2C_1.Probe (16#77#, Found);
if Found then
   Debug.Put_Line ("ACK at 0x77");
else
   Debug.Put_Line ("No ACK at 0x77");
end if;
```

`Board.I2C_1` is a package, not an object. It stands for one physical bus on this board. `Probe` writes its answer into `Found`, which is why the variable is passed as an argument rather than returned.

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

Expect `ACK at 0x77`. Stop the program and run it again with the simulated sensors disconnected. In a POSIX shell, set the environment variable for this run only.

```bash
SENSOR=absent alr run probe
```

The LED still toggles. The console now reports `No ACK at 0x77`. On the G431, [Probe](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/i2c/stm32g431_i2c.adb#L124-L170) can also return false on a busy bus or a timeout. An unsuccessful probe narrows the search to the bus, wiring or device. A successful probe still leaves one question open. **Which chip answered?**

## Read the chip ID

The BMP390 has a read-only identifier at register `0x00`. The expected byte is `0x60`. There are now three numbers in play.

| Value | Meaning | Who uses it |
| --- | --- | --- |
| `0x77` | Address on the bus | The controller selects a chip. |
| `0x00` | Register inside that chip | The chip selects a register. |
| `0x60` | Register contents | The application checks the identity. |

Bytes on the bus are `Storage_Element`s and a buffer of them is a `Storage_Array`, Ada’s `uint8_t[]`. Add `with System.Storage_Elements; use System.Storage_Elements;` to bring those names into scope. Declare `Id : Storage_Array (1 .. 1);` alongside `Found`. That is a one-byte array whose only index is 1. In the successful branch of the probe, replace the ACK message with two lines.

```ada
Board.I2C_1.Write_Read (16#77#, [1 => 16#00#], Id);
Debug.Put_Line ("Chip ID " & Debug.Hex (Natural (Id (1))));
```

The second argument is an array literal with one element, the register number, at index 1. The last argument is the receive buffer. Its length tells the bus how many bytes to read. `&` concatenates strings.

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

Look for `Chip ID 0x00000060`. The formatter always prints eight hex digits.

**Try a different chip at the same address.** In a POSIX shell, run these separately, stopping each with Ctrl+C.

```bash
SENSOR=other alr run probe
SENSOR=other alr run chip_id
```

The probe still succeeds. The second program reports `0x00000042`. We can now detect a wrong module that a simple address scan would miss. We’ll check identity before writing any configuration registers.

## Read the temperature

Reading a temperature takes more than selecting a different register. The BMP390 returns a 24-bit sample. Each chip also stores calibration coefficients that the driver must apply to that sample. We could put those register addresses and the compensation formula in the loop, but every application using this part would have to do the same work.

The [BMP390 driver](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.adb) already implements those operations. To use it, we have to tell it which bus to use. The example does that in a separate file, [bmp.ads](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp.ads).

```ada
with BMP390;
with Board;

package BMP is new BMP390 (Bus => Board.I2C_1);
```

Read the declaration from right to left. `Board.I2C_1` supplies the bus required by `BMP390`. The resulting package is called `BMP`. Ada calls this **generic instantiation**. If you know C++ templates, `BMP390` is a template whose parameter is a whole module rather than a type. The instantiation gives the application a package with operations such as `BMP.Open` and `BMP.Read_Temperature`, compiled for this bus and no other.

Add `with BMP;` to the main program. We need a sensor object to retain the calibration, a variable for the result and a configuration that enables temperature measurements.

```ada
Sensor : BMP.Sensor;
Temp_C : BMP.Temperature;
Settings : constant BMP.Pwr_Control :=
  (Temp_En => 1, Modee => BMP.Normal, others => <>);
```

`Pwr_Control` is a record that mirrors the chip’s power-control register bit for bit. `Modee` is the field name in this [version of the driver](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.ads). The other fields take their default values. Step 5 moves the probe and ID check into a function called `Identify`. Its argument uses the seven-bit address type from `I2C_Types`, so add `with I2C_Types;` as well. Once the ID matches, open the sensor once and sample it in the loop.

```ada
BMP.Open (Sensor, 16#77#, Settings);
loop
   Gpio.Toggle (Board.Led);
   BMP.Read_Temperature (Sensor, Temp_C);
   Debug.Put_Line (Debug.Img (Integer (Temp_C)) & " C");
   delay 0.5;
end loop;
```

The driver returns a `Float`. We print whole degrees. `Integer (Temp_C)` is an explicit conversion. Ada does not convert between numeric types on its own.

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
     (Temp_En => 1, Modee => BMP.Normal, others => <>);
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

On the PC, look for ` 25 C`. The simulated board supplied **bytes**. The actual driver read five calibration bytes in `Open`, assembled the sample from three bytes and computed the temperature. The PC simulation models only the transfers used here. It makes no predictions about conversion latency or electrical behavior.

**Try it.** Start with `SENSOR=other alr run temperature`. You should see the unexpected ID and a diagnostic instead of a temperature. The application has enough information to leave the unknown chip alone.

## Share one bus

Add a second BMP390 at `0x76`. Should we instantiate the driver again?

Look at the two choices we made in step 5. The package declaration selected **a bus**. The call to `Open` selected **a chip on that bus**. Both sensors use the same bus, so keep `bmp.ads` exactly as it is. Replace `Sensor` with two objects.

```ada
Inlet, Outlet : BMP.Sensor;
```

After identifying both chips, open them with separate addresses. Use the same operation to read each one.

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
     (Temp_En => 1, Modee => BMP.Normal, others => <>);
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

**Both simulated devices returned the same raw sample.** The second chip differs by one calibration byte in `pc/host/board.adb`. If the driver had put the coefficients in a package variable, opening the outlet would have overwritten the inlet calibration. Both readings would be 26 °C.

Inspect the private part of [BMP390.Sensor](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.ads). Each record has an address and a calibration record. Now reverse the order of the two `Open` calls. Each result should stay with its sensor.

What if the two chips have the same fixed address? Two software objects can’t make them separately addressable on the same wires. Put them on different buses, with one driver instance per bus, or select them through a hardware multiplexer.

That is the end of the tour on the PC. If you have the board, the next section flashes the same six programs. Otherwise, [see what the compiler made of them](#what-survives-compilation).

## Run on the Nucleo

Use the same six source files from [ghal-tour.zip](ghal-tour.zip). Start with the Nucleo-G431KB alone. The first two steps need only the board and its USB connection. They establish that you can load firmware and read diagnostics before you add external wiring.

> **Status of this section.** All six firmware images were built and linked while writing this guide. They were not flashed to a board, and no bus timing was measured. The expected behavior below follows from the sources. If what you see differs, [report it](https://github.com/GNAT-Academic-Program).

### Build and flash

From `tour/pc`, switch to the board project and build.

```bash
cd ../nucleo
alr build
```

Alire resolves `nucleo_g431kb`, its STM32G431 support crate and the bare-metal runtime. The dependency graph brings in the ARM cross compiler. Accept the download when prompted. You can switch back to the PC project without changing your default compiler.

The board project builds one firmware image per step in `bin/`. To flash the first image through ST-LINK with probe-rs, connect the board and run the following command. Flashing replaces the current firmware.

```bash
probe-rs run --chip STM32G431KBTx bin/blink
```

Look for a one-second blink cycle. Stop the probe session and repeat with `bin/console`. Open the ST-LINK virtual serial port at 115200 baud, eight data bits, no parity and one stop bit. Expect roughly two lines per second.

### Connect the BMP390

Disconnect power before wiring. Use a 3.3 V-compatible breakout set to I²C mode. Check its address straps and the pull-ups on SDA and SCL. Use the [pin definitions](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board_gpio.ads#L30-L34) and the board schematic to locate the signals.

| Breakout | Nucleo-G431KB |
| --- | --- |
| Supply and ground | 3V3 and GND for a compatible module |
| SDA | PA8 |
| SCL | PA9 |
| Address | Select 0x77 for the first sensor and 0x76 for the optional second sensor |

Flash `bin/probe`, `bin/chip_id` and `bin/temperature` in that order. Look for an ACK, ID 0x60 and then a plausible reading. The PC’s 25 °C is a test value. Allow time for the first conversion on hardware. The final image, `bin/shared_bus`, requires two sensors.

If the probe fails with correct wiring, the G431 I²C driver has two [known issues](#known-issues) around clock selection and bus timing. Standard mode at 100 kHz on a short cable is the configuration most likely to work.

### What changed between the two builds?

Open `pc/alire.toml` and `nucleo/alire.toml` side by side. In Alire, a *crate* is a unit of distribution with its own manifest, like a Cargo or npm package. The PC crate depends directly on the portable interfaces used by its simulated board. The Nucleo crate starts with one dependency.

```toml
[[depends-on]]
nucleo_g431kb = "*"
```

From `tour/nucleo`, ask Alire to display the dependency tree.

```bash
alr with --tree
```

Find `i2c_generic` beneath `stm32g431`. On the PC the simulated board provides the low-level I²C operations. On the Nucleo the MCU driver provides them. Both projects compile the same `src/` and `device/` files. Only the PC project includes `pc/host/`.

The tour includes the GHAL crates under `vendor/`. Each application’s `[[pins]]` points Alire at the included revisions. See `SOURCES.md` for the upstream commits. The original [ghal_examples](https://github.com/GNAT-Academic-Program/ghal_examples) project selects the F746 game by default. The tour uses its BMP390 sources directly so the PC build stays independent of that board.

## What survives compilation

Return to the first program. Its `Gpio.Toggle (Board.Led)` call passes through a public interface and a data package before reaching the MCU. In C, three layers of wrappers would be three calls, unless you trusted the optimizer to inline across files. Does the CPU call all three here?

Inspect the actual firmware. From `tour/nucleo`, build the release profile and ask Alire to run the matching ARM tools.

```bash
alr build --release
alr exec -- arm-eabi-objdump -d bin/blink > blink.dis
alr exec -- arm-eabi-size bin/temperature bin/shared_bus
```

Search `blink.dis` for `<gpio__toggle>:`. With Alire 2.1.1, `gnat_arm_elf` 16.1.0 and `light_tasking_stm32g4xx` 16.1.0, the linked Nucleo image contains this entry point.

```text
08000fe0 <gpio__toggle>:
 8000fe0:  f000 b9b4  b.w  800134c <stm32g431_gpio__driver_toggle>
```

The public entry point branches straight to the MCU procedure. The intermediate forwarding call disappeared. The branch remains. The reason is that the generic instantiation gave the compiler a statically known target. A struct of function pointers could not have been resolved this way, because the target would only be known at run time. Inlining and link-time optimization can change this result, so check the specific binary you intend to ship.

### How the optimization level changes the result

The source call path for [Gpio.Set](https://github.com/GNAT-Academic-Program/gpio_generic/blob/c254654b8fab0eff575e863aa3499523e6cb084a/src/gpio_interface.adb) is `Gpio.Set`, [Gpio_Data.Set](https://github.com/GNAT-Academic-Program/gpio_generic/blob/c254654b8fab0eff575e863aa3499523e6cb084a/src/gpio_data.adb), then `STM32G431_GPIO.Driver_Set`. The middle procedure simply forwards its argument.

The following reference listings come from compiling the [actual G431 GPIO instance](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/gpio/gpio.ads) to Cortex-M4 Thumb assembly with Debian GNAT 14.2, `arm-linux-gnueabihf-gcc-14`, soft-float, no PIC or PIE. This is a compilation experiment on one unit, before linking.

| Optimization | Body of the public `Gpio.Set` | Intermediate `Data.Set` |
| --- | --- | --- |
| `-O0` | Stack frame and a call to `gpio__data__setX` | Separate procedure calling the MCU driver |
| `-Os` | One direct branch to the MCU driver | Eliminated |
| `-O2` | One direct branch to the MCU driver | Eliminated |

At `-Os`, the executable instructions at the public entry point reduce to the following.

```text
gpio__set:
    b    stm32g431_gpio__driver_set
```

All five GPIO entry points showed the same pattern in this build. Whether a caller can also eliminate that final branch depends on visibility and optimization across units.

The three GPIO listings and the board listing are under `demo/assembly/` in the [host-test archive](ghal-host-test.zip). These are separate compiler experiments. Use the linked image above to assess the Alire release build.

### A call that still has work to do

Compare that forwarding procedure to the monitor’s register read. In the G431 board assembly at `-Os`, `instances__i2c_1__write_read` calls the I2C2 driver’s `Begin_Write`, `Send`, `Begin_Read` and `Recv` directly. The loops and checks still do useful work. Knowing which procedure to call at compile time does not eliminate the transaction itself.

### Per-instance cost

Start with the two programs from steps 5 and 6. In the release build above, `arm-eabi-size` reports 22,180 and 22,192 bytes of text respectively. Both have 580 bytes of data and 8,456 bytes of BSS. The second program adds another sensor record and changes the application logic. It still uses one driver instance. These totals omit live stack usage and cannot tell you the size of a sensor record.

A second instance can introduce both code and state. Two framebuffers need distinct layer state. Two identical buffer-copy loops may be shareable. Measure these separately.

Build the same application with one and two **used** instances. Keep the target, checks, optimization, linker garbage collection and LTO settings fixed. Compare the link maps for text, read-only data, initialized state and zero-initialized state. If large identical bodies survive, move the common algorithm to a non-generic package and keep only the parameter-dependent work in the generic.

## Inside the board

In step 4, `Board.I2C_1.Write_Read` selected a register and read a byte. Which STM32 peripheral generated the signals? The name suggests I2C1. On the Nucleo-G431KB the answer is **I2C2**.

Follow the name backwards. [board.ads](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board.ads#L23) exports a package declared in [instances.ads](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/instances.ads). That package implements the I²C transaction using operations supplied by the G431 driver. The board chooses which controller those operations access.

![The board binds a physical I2C2 controller, instantiates the generic I²C interface and exports Board.I2C_1. The application supplies that package to BMP390.](ghal-architecture.svg)

**Abstraction and hardware meet at the board.** The generic interface knows how to conduct a transaction. The MCU knows how its controllers work. The board knows which one reaches the connector. With an external module, the application makes one more decision about what’s connected there.

## Peripheral instances

The Nucleo [Instances package](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/instances.ads) declares three pairs of packages. Each row below represents two instantiations and a public renaming.

| STM32G431 peripheral | MCU driver instance | Interface instance | Public name |
| --- | --- | --- | --- |
| USART2 | `USART_2` | `Console` | `Board.Console` |
| SPI1 | `SPI_1_HW` | `Spi_1` | `Board.Spi_1` |
| I2C2 | `I2C_2_HW` | `I2C_1` | `Board.I2C_1` |

In Ada terminology, a *formal* is a parameter in a generic declaration. An *actual* is what the instantiation supplies. In `Driver_Send => I2C_2_HW.Send`, the name on the left is the formal. The procedure on the right is the actual.

The two generic packages vary independently. `STM32G431_I2C` can target any supported I²C controller on the G431. `I2C_Interface` can use any implementation of its ten formal procedures. The board selects both sets of actual parameters.

### 1. Select a controller

The same [MCU driver](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/i2c/stm32g431_i2c.ads) serves several I²C controllers. The Nucleo board crate selects I2C2 by supplying its register block and clock operations.

```ada
package I2C_2_HW is new STM32G431_I2C
  (Periph     => STM32G431xx.I2C.I2C2_Periph'Access,
   Get_Clock  => Clock_Tree.Get_I2C2_Clock,
   RCC_Enable => Clock_Tree.Enable_I2C2,
   RCC_Reset  => Clock_Tree.Reset_I2C2);
```

This declaration binds `I2C_2_HW` to I2C2 at compile time. At startup, `Board.Initialize` configures [PA8 for SDA and PA9 for SCL](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board_gpio.ads#L30-L34) and opens the bus.

**Where `I2C2_Periph` comes from.** Every STM32 ships with an SVD file, an XML description of every peripheral register, field and reset value, published by the vendor as part of CMSIS. The `stm32g431` crate contains Ada generated from that file by svd2ada. In C you would include `stm32g431xx.h` and get `I2C2->CR1 |= I2C_CR1_PE`. In Ada you get a record type whose layout matches the register block bit for bit, marked volatile, and one object `I2C2_Periph` overlaid at the controller’s base address. `I2C2_Periph.CR1.PE := 1` is a single read-modify-write of the same word. `'Access` takes its address, so the driver instance works on that block and no other. The register block is checked for type, the bit positions come from the vendor, and no cast appears anywhere in the driver.

### 2. Instantiate the portable interface

The [I²C interface](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_interface.ads) takes ten procedures as generic parameters. Six cover control and address probing. The other four are sufficient to implement `Write`, `Read` and `Write_Read` on any controller that provides them.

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

Inside [I2C_Interface](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_interface.adb#L1-L24), the six control procedures instantiate `I2C_Control`. The four data procedures instantiate `I2C_Data`. Its `Write_Read` body calls `Driver_Send`, which the board bound to `I2C_2_HW.Send`. The transaction algorithm has no dependency on a specific controller.

Both instantiations live in [instances.ads](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/instances.ads#L43-L60). A package renaming in [board.ads](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board.ads#L23) exposes the existing instance to applications.

```ada
package I2C_1 renames Instances.I2C_1;
```

The instance identifies the physical bus. An application calls `Board.I2C_1.Write_Read (Target, Tx, Rx)` directly. No bus handle travels through that call.

### Application binding for an external device

The [BMP390 specification](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.ads#L14-L16) declares a formal package.

```ada
generic
   with package Bus is new I2C_Interface (<>);
package BMP390 is
```

The actual parameter must be an instance of `I2C_Interface`. The `(<>)` leaves that instance’s own parameters unconstrained. A package with identically named procedures and matching profiles still has to be an instance of that generic.

The [application](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp.ads) supplies the instance exported by the board.

```ada
with BMP390;
with Board;

package BMP is new BMP390 (Bus => Board.I2C_1);
```

The binding fixes the bus at compile time. Each `BMP.Sensor` stores its own address and calibration data at run time. Two BMP390s at different addresses on the same bus share one driver instance.

## Trace a transaction

We wrote a register read by hand in step 4. Look for the same operation in the device driver. The only change in the call is where it gets the bus, the address and the register number.

The [BMP390 driver](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.adb#L146-L152) reads register `16#00#` with a combined write/read transaction.

```ada
function Read_Chip_Id (Dev : Sensor) return Chip_Id is
   Tx : constant Storage_Array (1 .. 1) := [1 => Chip_Id_Reg];
   Rx : Storage_Array (1 .. 1) := [1 => 0];
begin
   Bus.Write_Read (Dev.Addr, Tx, Rx);
   return Chip_Id (Rx (1));
end Read_Chip_Id;
```

[I2C_Data.Write_Read](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_data.adb#L29-L46) implements the sequence once. For a one-byte read at address `16#77#`, it issues four calls.

| Operation | What happens for this read |
| --- | --- |
| `Begin_Write` | Address 0x77 for writing. Leave the bus active after one byte. |
| `Send` | Send 0x00, the chip ID register. |
| `Begin_Read` | Issue a repeated START for the same address and request one byte. |
| `Recv` | Receive 0x60, NACK the last byte and finish with STOP. |

You can observe the same calls without a logic analyzer. The [host tests](#host-tests) replace the four primitives with Ada procedures that check the address, length and flags. Compare the printed trace to the table.

The critical detail is `Stop => False` on the write. It keeps the transaction open for the repeated START, a second START condition without a STOP in between. Most register-based chips require it, because a STOP would reset their register pointer. The [G431 implementation](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/i2c/stm32g431_i2c.adb#L175-L246) maps `Stop` to the controller’s `AUTOEND` bit. A port to another MCU can implement that decision differently without changing the transaction or the sensor driver.

## Change boards

Move the monitor’s sensor code from the Nucleo to the STM32F746G-DISCO. Both boards export `Board.I2C_1`. The BMP390 driver and its instantiation in `bmp.ads` therefore carry over unchanged. The physical controller, pin assignments and startup sequence differ.

| | [Nucleo-G431KB](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/instances.ads) | [STM32F746G-DISCO](https://github.com/GNAT-Academic-Program/stm32f746g_disco/blob/b6fac4068ff71e25556fc1f6ebc19cd98f0dc7bc/src/instances.ads) |
| --- | --- | --- |
| Public bus | `Board.I2C_1` | `Board.I2C_1` |
| Controller | I2C2 | I2C1 |
| SDA / SCL | PA8 / PA9 | PB9 / PB8 |
| Opened by `Board.Initialize` | Yes | Only I2C3 for touch |

Change the board dependency and runtime, then wire the sensor to the new pins. For this [DISCO revision](https://github.com/GNAT-Academic-Program/stm32f746g_disco/blob/b6fac4068ff71e25556fc1f6ebc19cd98f0dc7bc/src/board.adb#L52-L108), add the header bus to board initialization using [I2C_1_GPIO](https://github.com/GNAT-Academic-Program/stm32f746g_disco/blob/b6fac4068ff71e25556fc1f6ebc19cd98f0dc7bc/src/i2c/i2c_1_gpio.ads) and open it before talking to the sensor.

```ada
I2C_1_GPIO.Configure;
I2C_1.Open ((Speed => I2C_Types.Standard_Mode,
             Role  => I2C_Types.Master_Only));
```

Add `with I2C_1_GPIO;` to the board body. Leave the touch controller on I2C3. If another board exports a different bus name, change the actual parameter in `bmp.ads`.

## Run 2048 on the DISCO

The default target of [ghal_examples](https://github.com/GNAT-Academic-Program/ghal_examples) is the STM32F746G-DISCO. Its [board package](https://github.com/GNAT-Academic-Program/stm32f746g_disco/blob/b6fac4068ff71e25556fc1f6ebc19cd98f0dc7bc/src/instances.ads#L94-L136) illustrates two ways to compose a subsystem.

![The F746 board composes the framebuffer over DC and SDRAM, and touch over FT5336 on I2C3.](ghal-disco.svg)

**Display.** The board instantiates `FB_Interface` with operations from several packages. The display controller supplies layer configuration, buffer selection and reload. The SDRAM interface supplies memory allocation. The game draws into a hidden buffer and calls `Board.FB_1.Update_Layers` to present the result.

**Touch.** The board passes `I2C_3.Write` and `I2C_3.Write_Read` to the FT5336 driver. The board then binds the driver’s operations to `Touch_Interface`. The [game loop](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/demo_2048/demo_2048.adb#L77-L90) passes touch samples to the gesture recognizer. Replacing the touch controller leaves that loop intact as long as the new driver satisfies the same interface.

The board selects the FT5336 because the part is soldered to the PCB. The Nucleo leaves the choice of external sensor to the application. That distinction determines where each driver is instantiated.

To build the upstream demo with Alire, clone the repository and build its default project.

```bash
git clone https://github.com/GNAT-Academic-Program/ghal_examples
cd ghal_examples
alr build
```

Connect the board through ST-LINK. To replace its current firmware with the demo, use OpenOCD.

```bash
openocd -f board/stm32f746g-disco.cfg \
  -c "program bin/demo_2048 verify reset exit"
```

The [application entry point](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/demo_2048/demo_2048.adb) configures the display layers and handles gesture input after board initialization.

## Crates and composition

An Alire manifest answers which crates a build requires. An Ada instantiation answers which implementation satisfies a given interface. The distinction matters when reading the source. The MCU crate depends on `i2c_generic` for its types, yet the board instantiates `I2C_Interface` and supplies the MCU procedures.

| Source | Responsibility |
| --- | --- |
| [machine_types](https://github.com/GNAT-Academic-Program/machine_types) | Shared numeric types, including `MT.UInt8`, `MT.UInt16` and bit fields. |
| [i2c_generic](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_interface.adb) | Bus types, control, transaction algorithms and the public interface. No STM32 dependency. |
| [stm32g431](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/alire.toml) | SVD register bindings, `Clock_Tree`, generic peripheral drivers and the dependency on the bare-metal runtime. |
| `light_tasking_stm32g4xx` | Target runtime. Its startup code programs the system clocks and configures SysTick. |
| [nucleo_g431kb](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/instances.ads) | Clock settings for both crates, pin assignments, concrete peripheral instances, public names and initialization. |
| [ghal_examples](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp.ads) | The external BMP390 driver and its instantiation on the chosen board bus. |

Look at the `[[depends-on]]` entries first. The Nucleo [manifest](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/alire.toml) declares two direct dependencies, `stm32g431` and `light_tasking_stm32g4xx`. The [MCU manifest](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/alire.toml) in turn declares the runtime, `machine_types`, the GPIO, USART, I²C, SPI and debug generics, and the ARM compiler. The MCU crate has no dependency on the Nucleo.

The same structure scales beyond a single peripheral. The [F746 board](https://github.com/GNAT-Academic-Program/stm32f746g_disco/blob/b6fac4068ff71e25556fc1f6ebc19cd98f0dc7bc/src/instances.ads#L108-L136) combines operations from the display controller and SDRAM into a double-buffered framebuffer. It also instantiates the FT5336 driver over I2C3 and uses that instance to implement the touch interface.

## Clocks, startup and the runtime

### What the runtime is

A C program on a bare microcontroller still needs code you did not write: the vector table, the reset handler that copies `.data` and zeroes `.bss`, `SystemInit` for the PLL, and whatever part of libc you link. In Ada that bundle is called the **runtime**, and it also implements the language features that need support at run time, such as `delay` and tasking. GNAT ships several runtime profiles per chip. `light` has no tasking, no heap and no exception propagation. `light-tasking`, used here, adds a restricted tasking model in which tasks are static and cannot terminate. The `light_tasking_stm32g4xx` crate is that profile built for the STM32G4 family. It is selected by the board manifest like any other dependency.

This matters for the tour in two places. `delay 0.5` is a runtime service timed by SysTick. And the runtime, not the board, programs the system clock before your first line runs.

### Following one clock

Suppose you connect a logic analyzer to SPI1. The [board requests](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board.adb) a 1 MHz clock. How could a trace at **625 kHz** be correct?

To answer, follow the requested rate and the peripheral input frequency separately. They meet when the driver selects a divider.

A clock setting has two consumers. The runtime programs the hardware. The MCU driver needs the resulting peripheral frequency to compute a baud rate, prescaler or timing register. The board describes the same clock plan to both.

![The Nucleo supplies clock configuration to the runtime and MCU. Clock_Tree combines those settings with live RCC fields and exposes Get_SPI1_Clock to the board instance.](ghal-clocks.svg)

### Build configuration

The [MCU crate](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/alire.toml) declares the allowed sources, PLL parameters and prescalers under `[configuration.variables]`. The [board manifest](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/alire.toml) sets the corresponding values for the MCU and runtime. This excerpt selects the PLL R output.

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

With HSI16 as the source, the configured SYSCLK is 16 MHz ÷ 4 × 40 ÷ 2 = **80 MHz**. The board sets AHB, APB1 and APB2 prescalers to unity. The duplicated settings are a maintenance constraint. A mismatch can leave the peripheral driver calculating divisors from the wrong frequency even when both crates compile.

### The MCU clock tree

[Clock_Tree](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/clock_tree.adb#L24-L161) computes `SYSCLK_Freq` from the Alire-generated `Stm32g431_Config`. It reads the active AHB and APB dividers from RCC, the reset and clock control block, and consults the peripheral clock selectors. The package also supplies the per-controller enable and reset procedures.

For example, `Get_I2C2_Clock` reads `CCIPR1.I2C2SEL` and returns PCLK1, SYSCLK or HSI16 according to the selected source. The board passes that function, `Enable_I2C2` and `Reset_I2C2` to the same driver instance as `I2C2_Periph`. Ada checks the subprogram profiles. Matching each hook to the correct peripheral remains the board author's responsibility.

### From a generic formal to a clock divisor

The [SPI1 declaration](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/instances.ads#L30-L41) binds `Get_Clock` to `Clock_Tree.Get_SPI1_Clock`. That choice is static. The [SPI driver](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/spi/stm32g431_spi.adb#L15-L61) evaluates the function when [Board.Initialize](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board.adb) opens the bus.

```ada
Pclk : constant Natural := Get_Clock;
```

`To_BR` selects the smallest supported divisor that keeps SCK at or below the requested rate. With an 80 MHz input and `F_1M`, dividing by 64 gives 1.25 MHz. Dividing by 128 gives **625 kHz**, so the driver writes 6 to `CR1.BR`. The trace is correct. The request was a ceiling, not a target.

The [USART driver](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/usart/stm32g431_usart.adb#L75-L106) uses the same mechanism to compute `BRR` for the console. The G431 I²C driver does not yet. See [known issues](#known-issues).

### Board initialization

The runtime establishes the system clock before the application starts. [Board.Initialize](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board.adb) configures the LED, then configures the pins and opens USART2, I2C2 and SPI1 in that order. The generic instances already exist when these operations execute.

The F746 follows the same contract with different numbers. Its [manifest](https://github.com/GNAT-Academic-Program/stm32f746g_disco/blob/b6fac4068ff71e25556fc1f6ebc19cd98f0dc7bc/alire.toml) selects 216 MHz SYSCLK with APB1 divided by four, so the [clock tree](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/clock_tree.adb#L120-L126) supplies 54 MHz to I2C1 and I2C3, and [Timing_For](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c.adb#L42-L83) supports exactly that frequency. Change APB1 and I²C initialization fails. Follow a clock through to every consumer before changing a board manifest.

## Control and data planes

Why keep a separate `Gpio_Control` package when its only procedure forwards a call to `Driver_Configure`?

GPIO alone does not justify it. The reason is consistency across drivers. Every peripheral needs a place to define how it enters a usable state and a place to define what happens on each transfer. On a GPIO pin the distinction costs a few declarations. On a display controller, presenting a frame involves several independently configured layers, a shared reload operation and a synchronization policy.

### The four packages

The recurring organization of a GHAL interface is visible in [spi_generic](https://github.com/GNAT-Academic-Program/spi_generic/tree/4644f66d5de5db216fc264abbc36ae53ad56244e/src).

| Package | Responsibility | SPI example |
| --- | --- | --- |
| `X_Types` | Vocabulary shared by the interface, driver and caller | Mode, clock frequency, data size, errors |
| `X_Control` | Configuration, lifecycle and operations that change the operating state | Init, enable, disable, reset |
| `X_Data` | Operations on the payload and the policy for one transfer | Buffer iteration and dummy transmit bytes |
| `X_Interface` | Public API, internal instantiations and sequencing across the two planes | Open initializes then enables. Reset disables then resets. |

The separation is functional. It implies neither two tasks nor two independent hardware resources. The same hardware register may be involved in both planes.

### Where the split earns its keep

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

The framebuffer is the case where the policy layer does real work. [FB_Control.Update_Layers](https://github.com/GNAT-Academic-Program/fb_generic/blob/3d00db68eaa1d5dbe40ad01b08e39b7085bedbdf/src/fb_control.adb#L55-L83) programs the new address of every initialized layer and flips each hidden index, then requests **one** reload after the loop. A reload inside the loop could expose a new game frame with the previous status layer. Staging a group of changes and committing them once is the reason to keep that policy above the register driver. The longer walkthrough of the display path, and a design sketch for a future DMA Ethernet driver, are in [DESIGN-NOTES.md](DESIGN-NOTES.md).

## Write a device driver

Return to step 4. Suppose three sensors need that same single-register read. Extract it and decide how much of the bus a caller has to supply.

Keep the register map, command encoding, calibration and device state in the device driver. Express its hardware dependencies as generic parameters. The choice between a formal package and individual formal procedures determines which implementations a caller can supply.

### I²C

The BMP390 driver requires an instance of `I2C_Interface`. A register reader that requires only `Write_Read` can accept any procedure with a conforming profile. The following generic handles one-byte register addresses and one-byte results.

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

With `Board` and `Read_Register` in scope, instantiate the function for the board bus.

```ada
function Read_Byte is new Read_Register (Board.I2C_1.Write_Read);
```

Call `Read_Byte (16#77#, 16#00#)` to read the BMP390 ID. The profile constrains the types and parameter modes. The supplied procedure must also preserve the repeated START required by the device.

### SPI

SPI is full duplex. Each hardware exchange transmits a byte and receives one. The G431 driver [waits for TXE, writes DR, waits for RXNE and reads DR](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/spi/stm32g431_spi.adb#L147-L189). The portable [Spi_Data](https://github.com/GNAT-Academic-Program/spi_generic/blob/4644f66d5de5db216fc264abbc36ae53ad56244e/src/spi_data.adb) decides what to do with the unused direction: it discards the received bytes during a write and sends `16#FF#` during a read.

For a flash device that accepts the JEDEC ID command, hold chip select low across both operations. This excerpt uses `Board`, `Gpio` and `System.Storage_Elements` after board initialization.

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

| JEDEC ID read | Bytes clocked out | Bytes clocked in |
| --- | --- | --- |
| `Write (Cmd)` | 9F | Discard one byte |
| `Read (Id)` | FF FF FF | Store three ID bytes |

A driver that deasserts CS after every `Write` would break this command. A device that requires a different dummy byte exposes a separate design question. If that choice varies per device on a shared bus, fixing it in the MCU driver would make the decision at the wrong level.

The cleanup handler assumes the target can propagate the exception to this scope. With a restricted runtime, put recoverable cleanup on an explicit status path. For a reusable flash driver, pass the bus and chip-select operations as generic parameters. The board assigns the pin. The driver decides when to assert it.

## Port GHAL

### A new board with a supported MCU

Start with [nucleo_g431kb](https://github.com/GNAT-Academic-Program/nucleo_g431kb). Define the pins in `board_gpio.ads`. Configure their alternate functions in the GPIO packages. Bind each controller in `instances.ads` and publish its name in `board.ads`. Then configure and open the buses the board promises to initialize in `board.adb`.

Keep the runtime and MCU [clock settings](#clocks-startup-and-the-runtime) consistent. Check every peripheral instance against the schematic and reference manual, including its register block, kernel clock, enable and reset bits, pin assignments and alternate functions.

### A new MCU

Start with [stm32g431_ghal](https://github.com/GNAT-Academic-Program/stm32g431_ghal). Provide a runtime, the register definitions, clock control and the operations each peripheral interface requires. Test two instances of the same peripheral kind. This catches code that accidentally hardcodes the first controller.

GPIO uses a different binding. The MCU defines the pin type and instantiates [Gpio](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/gpio/gpio.ads) once. The board supplies a pin such as `Board.Led` to each call.

### A different architecture

The [NEORV32 UART](https://github.com/GNAT-Academic-Program/neorv32_ghal/blob/0c9dbb829263eeabbab33783096ab90c42b3a542/src/uart/neorv32_uart.ads) makes the distinction concrete. On this RISC-V softcore, the driver takes a UART port and a clock function that defaults to [NEORV32_System.Clock_Hz](https://github.com/GNAT-Academic-Program/neorv32_ghal/blob/0c9dbb829263eeabbab33783096ab90c42b3a542/src/system/neorv32_system.ads). The FPGA design supplies the system frequency through SYSINFO. There is no STM32 reset or clock gate to bind.

The portable USART configuration can express more than this hardware implements. The [driver](https://github.com/GNAT-Academic-Program/neorv32_ghal/blob/0c9dbb829263eeabbab33783096ab90c42b3a542/src/uart/neorv32_uart.adb) rejects unsupported frame formats. An 8N1 console carries over. A protocol that requires parity needs an explicit decision from the engineer porting it.

### Runtime selection

Changing the runtime changes the dependency graph. Changing the PLL factors for a given runtime normally changes only the configuration values. A component that requires a runtime service can express that dependency as a generic formal. Instantiation then requires a matching actual. Any additional scheduling or timing guarantees still have to be established separately.

The [2048 tasks](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/demo_2048/tasking.ads) directly use Ada tasking. Their runtime requirement comes from those language features.

## Host tests

Extract [ghal-host-test.zip](ghal-host-test.zip). The three checks share one Alire project. Its default executable runs all three with assertions enabled.

```bash
cd demo
alr run
```

| Test | Production packages exercised | Hardware substitute |
| --- | --- | --- |
| `check_id.adb` | The original `bmp.ads`, BMP390 driver and I²C interface | A scripted board checks startup, calibration, bus address, STOP and ACK flags, then returns a simulated ID. |
| `check_spi.adb` | `Spi_Interface`, `Spi_Control`, `Spi_Data` | A recording transfer primitive checks the state sequence, the command byte and the dummy bytes. The receive buffer starts at index 7. |
| `check_fb.adb` | `FB_Interface`, `FB_Control`, `FB_Data`, display and bitmap types | Address tokens replace physical buffers. The test checks allocation sizes, initial visibility, both swaps, one reload per update and the interrupt wait. |

```text
Begin_Write  target 0x77   length 1   stop FALSE
Send         0x00
Begin_Read   target 0x77   length 1   stop TRUE
Recv         0x60                     ack FALSE
PASS  BMP390 chip ID = 0x60 (simulated)
PASS  SPI lifecycle, command and three dummy transfers
PASS  framebuffer swaps, one reload per update, async wait
```

To exercise a modified crate, use an Alire pin to select a [local checkout](#working-on-ghal). The tests check observable behavior at the generic interface. Target validation covers the clock tree, memory-mapped I/O, signal timing and interrupt delivery.

## Working on GHAL

### Choose the scope of the change

A feature belongs at the lowest level that knows enough to implement it correctly. A useful way to check this is to ask which other implementation should inherit the change.

| Change | Starting point | Regression test |
| --- | --- | --- |
| Support a different PCB with the same MCU | [Nucleo pin map](https://github.com/GNAT-Academic-Program/nucleo_g431kb/blob/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7/src/board_gpio.ads), GPIO configuration, instances and manifest | Check pin mux, clock, startup order and the public board names. |
| Add a new register-based sensor | [BMP390](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.ads) and its [binding](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp.ads) | Run two addresses on one fake bus. Verify calibration and state stay separate. |
| Change how the controller handles a NACK | MCU driver and register port | Inject NACK, arbitration loss and timeout separately. Verify the next transaction still works. |
| Change the sequencing of every combined I²C transfer | [I2C_Data](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_data.adb) and its [proof harness](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_proof_harness.ads) | Record address, lengths, STOP and ACK flags across both phases. |
| Support a new display controller | [DC_Interface](https://github.com/GNAT-Academic-Program/dc_generic/blob/ef15c9bac357b7a1aa0cd1fce33f03297aec0cfa/src/dc_interface.ads), MCU implementation and board binding | Stage two layer addresses and verify one reload. Check the completion event on hardware. |
| Add a new SPI flash part | Compare the [device primitives](https://github.com/GNAT-Academic-Program/w25q128/blob/c570f7e73d1c24ef055e793402da28d1f6078534/src/w25q128_spi.ads) with [NOR flash policy](https://github.com/GNAT-Academic-Program/nor_flash_generic/blob/b223c7fb9949008120b8e5ccb70a492b30b9832a/src/nor_flash_data.adb) | Check page size, addressing, dummy cycles, erase granularity and busy timeout. |

### Develop against a local checkout

Start in the extracted `demo/` directory. Run `alr run` to establish a passing baseline. Inspect the existing source selections.

```bash
alr pin
```

For the SPI exercise, make a working copy of `vendor/spi_generic` in the directory alongside `demo`, or use an existing checkout. In `demo/alire.toml` replace just the `spi_generic` entry in the existing `[[pins]]` section.

```toml
spi_generic = { path = "../spi_generic" }
```

Run `alr pin` to confirm the path and `alr run` to rebuild against your edits. Change the transmitted dummy byte in `src/spi_data.adb` from `16#FF#` to `16#00#`. The SPI check should fail. Restore the byte, rerun the checks and return the pin to `vendor/spi_generic` when you finish.

When changing a generic formal, enumerate its instantiations in board crates, nested generic bodies, examples and proof harnesses. Adding a mandatory formal affects every instance, even if only one board needs the new capability.

### A first contribution with a measurable result

The current [SPI read loop](https://github.com/GNAT-Academic-Program/spi_generic/blob/4644f66d5de5db216fc264abbc36ae53ad56244e/src/spi_data.adb) clocks in each byte by sending 0xFF. Suppose a second device on the same bus requires 0x00. Keep the existing call compatible and add an overload accepting a fill byte per read. That keeps the policy local to the device and avoids a second hardware instance.

1. Extend `check_spi.adb` with a second read expecting 0x00 on every transmitted byte. Keep the original 0xFF test.
2. Add the overload to `Spi_Data` and expose it through `Spi_Interface`. Have the original operation delegate with 0xFF. The existing `Driver_Transfer` signature already supports this.
3. Check empty, single-byte and non-one-based buffers. Confirm the number of hardware transfers equals the buffer length and that the original operation still transmits 0xFF.
4. On the board, capture SCK, MOSI, MISO and CS for both cases. Include the trace and a code-size comparison in the change description.

This is a proposed extension. The current API exposes `Read (Buf)`. The supplied test exercises that API.

### What to include with a change

Identify the affected crates and instances, the operation whose behavior changes and the callers that depend on it. Include a repeatable test, the compiler and build profile, and the target clock configuration for timing-sensitive changes. For SPARK changes, report the exact instance analyzed, the checks proved, the assumptions and any remaining obligations. For a performance claim, include the relevant map or assembly difference.

## Known issues

These were found while writing this guide. Each is a good first contribution. The guide works around them rather than hiding them.

- **G431 I²C clock selection.** The [driver](https://github.com/GNAT-Academic-Program/stm32g431_ghal/blob/10f288f0c429c4dca72784cb63b4aeae454db691/src/i2c/stm32g431_i2c.adb#L51-L97) writes `I2C1SEL` even for the I2C2 instance, and uses fixed timing fields instead of computing them from `Get_Clock`. Replace this with a per-instance design and verify two controllers with independently chosen clocks. The [F746 timing table](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c.adb#L42-L83) shows explicit handling of unsupported frequencies.
- **Nucleo pin comment.** An older comment in `board.ads` lists PB6/PB7 for I²C. The active binding is I2C2 on PA8/PA9.
- **GNATprove as a hard dependency.** `i2c_generic` and `machine_types` list the prover under `[[depends-on]]`, so every application downloads it. Move it to a proof-only profile or a separate crate.
- **BMP390 field name.** `Pwr_Control.Modee` is a typo for `Mode`, kept because `Mode` is already the type name. Rename the type or the field.
- **Debug.Hex width.** `Debug.Hex` prints eight digits regardless of the value. A width parameter or a byte variant would make the tour output read `0x60`.
- **NOR flash completion.** [Poll_WIP](https://github.com/GNAT-Academic-Program/nor_flash_generic/blob/b223c7fb9949008120b8e5ccb70a492b30b9832a/src/nor_flash_data.adb#L28-L45) declares a counter, but the loop has no timeout exit. Define the failure result and a bound appropriate to each operation. Test a permanently busy chip and a chip that becomes ready on the last allowed poll.
- **Framebuffer semantics.** [Update_Layer](https://github.com/GNAT-Academic-Program/fb_generic/blob/3d00db68eaa1d5dbe40ad01b08e39b7085bedbdf/src/fb_control.adb#L29-L54) currently marks `Copy_Back` unreferenced. Specify which buffer should contain which pixels after a swap, then test both parameter values before implementing the copy.
- **Example compatibility.** [spi_0.adb](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/spi_0.adb) passes a bus device object. The [current interface](https://github.com/GNAT-Academic-Program/spi_generic/blob/4644f66d5de5db216fc264abbc36ae53ad56244e/src/spi_interface.ads) takes only the buffer. Migrate the example, remove duplicate bus initialization and give it an explicit build target. The older [W25Q128 adapter](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/nor_flash/w25q128_dev.ads) needs a separate review because its generic also takes a device type.
- **Hardware validation of this guide.** The six Nucleo images were linked but not flashed. The expected board behavior in [Run on the Nucleo](#run-on-the-nucleo) needs confirming on a board, including a scope trace of SCL.

## Contracts and verification

### Types, behavior and hardware

A successful instantiation checks Ada compatibility. It cannot establish that two matching clock hooks refer to the same controller, that a pin has the correct alternate function or that a device accepts a repeated START. Capture those obligations at the level that can test them.

| Evidence | What it establishes | What remains |
| --- | --- | --- |
| Compile a real board instance | Required types, profiles and formal package relationships are compatible | Physical identity and startup order |
| Run a host test with a recording driver | Operation order and values for the scenarios exercised | Register behavior, scheduling and electrical timing |
| Prove a generic or driver in SPARK | The properties discharged for the chosen model, assumptions and instance | Accuracy of external contracts and unproved bodies |
| Capture activity on the target | Observed signals and timing under the tested configuration | Other clock plans, parts and failure modes |

SPARK is the subset of Ada that the GNATprove tool can analyze. A proof establishes that a body meets its contract for every input, not only the ones a test happened to use. Some GHAL crates carry SPARK contracts, and the proof harnesses below exist for that purpose.

### How the F746 isolates register access

The G431 driver accepts a typed access value designating an SVD peripheral. The [F746 driver](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c.ads) takes a `System.Address` and instantiates a private register port for each bus. The two drivers satisfy the same portable I²C interface.

The [port specification](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c_port.ads) describes three abstract states. Control writes have externally visible effects. Status can change independently of the program, so status reads are volatile functions. Reading the receive register consumes data, so `Get` is a procedure with `In_Out` access to `Rx_State`.

The [port body](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c_port.adb) overlays the SVD register block at `Base` and is outside SPARK analysis. The [driver body](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/stm32f746_i2c.adb) keeps the timing selection, polling loops and conversions on the SPARK side. Review the port contracts and their implementation together. A proof of the caller depends on that boundary.

### Two distinct proof targets

The [portable harness](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_proof_harness.ads) instantiates `I2C_Data` with stand-in operations. The [data specification](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_data.ads) constrains each buffer length to 1 through 255. A combined transfer must satisfy the bound independently for TX and RX. The public [I2C_Interface specification](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_interface.ads) does not repeat those preconditions. A contributor changing this boundary should decide where an invalid length is rejected and how callers establish the bound.

The [F746 proof instance](https://github.com/GNAT-Academic-Program/stm32f746_ghal/blob/a626d28e0727a6fdcb77ac51340f9f82d3ac0c44/src/i2c/i2c_proof_instance.ads) supplies 54 MHz, null RCC hooks and a null base address. It exists for analysis only. Never run it as a board driver.

### Failure and concurrency

The [F746 runtime](https://github.com/GNAT-Academic-Program/light-tasking-stm32f746/blob/cac35a99762620f78dffa81400286064a9651d4a/gnat/system.ads#L35-L52) restricts exception propagation. The I²C driver's `Fault` procedure is marked `No_Return`. A proof can establish properties on the normal return path while a fault still terminates execution. If a caller must retry, the API needs a recoverable result or a recovery policy inside the driver.

A package instance gives a peripheral an identity. It does not serialize callers. Two tasks sharing a bus must coordinate the entire logical transaction. Protecting individual bytes would still permit a second transaction between the two phases of `Write_Read`, or between an SPI command and its response. For a blocking driver, an owning task can service requests from a bounded queue. Keep interrupt handlers short and define the timeout, cancellation and buffer lifetime rules explicitly.

The [2048 application](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/demo_2048/tasking.adb#L100-L150) provides a concrete example of coordination above the HAL. The drawing task waits for DMA2D before presenting a buffer. The controller task waits for drawing to finish before changing the status layer. Those ordering requirements belong to the application’s use of the display.

## Find a crate

GHAL separates responsibilities into Alire crates. The manifest records which implementations are available to the build. Ada generic instantiations specify how those implementations compose for a particular target.

| Responsibility | Source |
| --- | --- |
| Shared numeric types | [machine_types](https://github.com/GNAT-Academic-Program/machine_types) |
| Peripheral interfaces | [i2c_generic](https://github.com/GNAT-Academic-Program/i2c_generic) · [spi_generic](https://github.com/GNAT-Academic-Program/spi_generic) · [usart_generic](https://github.com/GNAT-Academic-Program/usart_generic) · [gpio_generic](https://github.com/GNAT-Academic-Program/gpio_generic) |
| Display and input | [dc_generic](https://github.com/GNAT-Academic-Program/dc_generic) · [fb_generic](https://github.com/GNAT-Academic-Program/fb_generic) · [touch_generic](https://github.com/GNAT-Academic-Program/touch_generic) · [gesture](https://github.com/GNAT-Academic-Program/gesture) |
| Memory | [sdram_generic](https://github.com/GNAT-Academic-Program/sdram_generic) · [nor_flash_generic](https://github.com/GNAT-Academic-Program/nor_flash_generic) |
| Console output | [debug_generic](https://github.com/GNAT-Academic-Program/debug_generic) |
| MCU drivers | [stm32g431](https://github.com/GNAT-Academic-Program/stm32g431_ghal) · [stm32f746](https://github.com/GNAT-Academic-Program/stm32f746_ghal) · [neorv32](https://github.com/GNAT-Academic-Program/neorv32_ghal) |
| Board support | [nucleo_g431kb](https://github.com/GNAT-Academic-Program/nucleo_g431kb) · [stm32f746g_disco](https://github.com/GNAT-Academic-Program/stm32f746g_disco) |
| Sensors and memory | [BMP390 example](https://github.com/GNAT-Academic-Program/ghal_examples/blob/eb725e3a049348749787ed47ff56abf56458370e/src/i2c/bmp390.ads) · [ft5336](https://github.com/GNAT-Academic-Program/ft5336) · [is42s32400f](https://github.com/GNAT-Academic-Program/is42s32400f) · [w25q128](https://github.com/GNAT-Academic-Program/w25q128) |
| Applications | [ghal_examples](https://github.com/GNAT-Academic-Program/ghal_examples) |

Older G431 examples pass explicit bus objects such as `Board.I2C_1_Dev` and `Board.Spi_1_Dev`. The current [I²C](https://github.com/GNAT-Academic-Program/i2c_generic/blob/df81e668483e554ffe42d1386befdb53ac09966b/src/i2c_interface.ads) and [SPI](https://github.com/GNAT-Academic-Program/spi_generic/blob/4644f66d5de5db216fc264abbc36ae53ad56244e/src/spi_interface.ads) interfaces represent each bus with a package instance.
