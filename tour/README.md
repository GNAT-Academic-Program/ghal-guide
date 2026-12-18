# GHAL temperature monitor

Install [Alire](https://alire.ada.dev/) and open a terminal in this folder. Allow Alire to set up its toolchain on first use.

```bash
cd pc
alr run blink
```

Stop with Ctrl+C. Run the next program from the same folder. The PC build substitutes peripherals and runs the actual I²C, Debug and BMP390 implementations. The SENSOR examples use POSIX shell syntax.

| Command | Expected PC result |
| --- | --- |
| `alr run blink` | Alternating LED on/off |
| `alr run console` | One tick per toggle |
| `alr run probe` | ACK at 0x77 |
| `alr run chip_id` | Chip ID 0x60 |
| `alr run temperature` | ` 25 C` |
| `alr run shared_bus` | `Inlet  25 C` and `Outlet 26 C` |
| `SENSOR=absent alr run probe` | No ACK |
| `SENSOR=other alr run chip_id` | Chip ID 0x42 |
| `SENSOR=other alr run temperature` | Device rejected before configuration |

## Nucleo-G431KB

```bash
cd ../nucleo
alr build
alr with --tree
```

Each executable is in bin/. Flash with a probe, for example `probe-rs run --chip STM32G431KBTx bin/blink`. This replaces the current firmware. Serial is 115200 8N1. Use a BMP390 at 0x77 on PA8 (SDA) and PA9 (SCL) for probe, chip_id and temperature. Add 0x76 for shared_bus. Verify module supply, pull-ups and SCL timing. The bundled G431 driver selects HSI16 for I2C2; SCL has not been measured on a board.

Both builds share src/ and device/. See SOURCES.md for the application-level Alire pins and upstream revisions. The upstream proof dependency is fetched automatically. The PC programs were run and the firmware was linked. No hardware measurements were taken.
