# Included GHAL sources

These snapshots include the upstream Ada sources, Alire manifests and GPR files. Nested pins were removed from the bundled dependency manifests and centralized in the application manifests. The Ada sources carry the local patches listed below; everything else is unchanged. The table links to the exact upstream revisions. The application uses local Alire pins so the first build needs no sibling checkouts.

Local patches, pending upstream:

- `i2c_generic`, `machine_types`: GNATprove removed from `[[depends-on]]`.
- `nucleo_g431kb/src/board.ads`: I²C pin comment corrected to I2C2 on PA8/PA9.
- `nucleo_g431kb/src/instances.ads`: passes `Clock_Tree.Select_I2C2_HSI16`.
- `stm32g431/src/i2c/stm32g431_i2c.ads|adb`: new `RCC_Select_HSI16` formal replaces the hard-coded `I2C1SEL` write.
- `stm32g431/src/clock_tree.ads|adb`: `Select_I2C1_HSI16`, `Select_I2C2_HSI16`, `Select_I2C3_HSI16`.
- `debug_generic/src/debug_generic.adb`: `Hex` prints whole bytes without leading zero bytes.
- `device/bmp390.ads`: type `Mode` renamed `Power_Mode`; field `Modee` renamed `Mode`.

| Crate or source | Repository and revision | License |
| --- | --- | --- |
| i2c_generic | [i2c_generic df81e6684](https://github.com/GNAT-Academic-Program/i2c_generic/tree/df81e668483e554ffe42d1386befdb53ac09966b) | MIT OR Apache-2.0 WITH LLVM-exception |
| debug_generic | [debug_generic 004456d10](https://github.com/GNAT-Academic-Program/debug_generic/tree/004456d104a18ce7cac45872ac6f54f66ee10b4c) | MIT OR Apache-2.0 WITH LLVM-exception |
| machine_types | [machine_types da5f574a1](https://github.com/GNAT-Academic-Program/machine_types/tree/da5f574a1b0919a4a4685e47c8839fecfc588a9c) | MIT OR Apache-2.0 WITH LLVM-exception |
| gpio_generic | [gpio_generic c254654b8](https://github.com/GNAT-Academic-Program/gpio_generic/tree/c254654b8fab0eff575e863aa3499523e6cb084a) | MIT OR Apache-2.0 WITH LLVM-exception |
| spi_generic | [spi_generic 4644f66d5](https://github.com/GNAT-Academic-Program/spi_generic/tree/4644f66d5de5db216fc264abbc36ae53ad56244e) | MIT OR Apache-2.0 WITH LLVM-exception |
| usart_generic | [usart_generic 460806a10](https://github.com/GNAT-Academic-Program/usart_generic/tree/460806a100addba9f04d5c9e32ab286b9e98d451) | MIT OR Apache-2.0 WITH LLVM-exception |
| stm32g431 | [stm32g431_ghal 10f288f0c](https://github.com/GNAT-Academic-Program/stm32g431_ghal/tree/10f288f0c429c4dca72784cb63b4aeae454db691) | MIT OR Apache-2.0 WITH LLVM-exception |
| nucleo_g431kb | [nucleo_g431kb 3e9ff5eda](https://github.com/GNAT-Academic-Program/nucleo_g431kb/tree/3e9ff5edaed95c2dde3ce325e4d1441424efc3b7) | MIT OR Apache-2.0 WITH LLVM-exception |
| BMP390 driver and binding | [ghal_examples eb725e3a0](https://github.com/GNAT-Academic-Program/ghal_examples/tree/eb725e3a049348749787ed47ff56abf56458370e) | Apache-2.0 |

Original authors and maintainers are identified in the manifests. The BMP390 example and binding come from Olivier Henley’s ghal_examples project at the GNAT Academic Program. See LICENSE-Apache-2.0.txt and LLVM-exception.txt for the applicable terms.
