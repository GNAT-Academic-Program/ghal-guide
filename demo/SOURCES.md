# Included GHAL sources

These snapshots include the upstream Ada sources, Alire manifests and GPR files. Nested pins were removed from the bundled dependency manifests and centralized in the application manifests. The Ada sources carry the local patches listed below; everything else is unchanged. The table links to the exact upstream revisions. The application uses local Alire pins so the first build needs no sibling checkouts.

Local patches, pending upstream:

- `i2c_generic`, `machine_types`: GNATprove removed from `[[depends-on]]`.
- `device/bmp390.ads`: type `Mode` renamed `Power_Mode`; field `Modee` renamed `Mode`.

| Crate or source | Repository and revision | License |
| --- | --- | --- |
| i2c_generic | [i2c_generic df81e6684](https://github.com/GNAT-Academic-Program/i2c_generic/tree/df81e668483e554ffe42d1386befdb53ac09966b) | MIT OR Apache-2.0 WITH LLVM-exception |
| machine_types | [machine_types da5f574a1](https://github.com/GNAT-Academic-Program/machine_types/tree/da5f574a1b0919a4a4685e47c8839fecfc588a9c) | MIT OR Apache-2.0 WITH LLVM-exception |
| spi_generic | [spi_generic 4644f66d5](https://github.com/GNAT-Academic-Program/spi_generic/tree/4644f66d5de5db216fc264abbc36ae53ad56244e) | MIT OR Apache-2.0 WITH LLVM-exception |
| bitmap | [bitmap 0126e1c0b](https://github.com/GNAT-Academic-Program/bitmap/tree/0126e1c0b95e73ef5c04c95bf4f64d3e7b869582) | MIT OR Apache-2.0 WITH LLVM-exception |
| dc_generic | [dc_generic ef15c9bac](https://github.com/GNAT-Academic-Program/dc_generic/tree/ef15c9bac357b7a1aa0cd1fce33f03297aec0cfa) | MIT OR Apache-2.0 WITH LLVM-exception |
| fb_generic | [fb_generic 3d00db68e](https://github.com/GNAT-Academic-Program/fb_generic/tree/3d00db68eaa1d5dbe40ad01b08e39b7085bedbdf) | Apache-2.0 |
| BMP390 driver and binding | [ghal_examples eb725e3a0](https://github.com/GNAT-Academic-Program/ghal_examples/tree/eb725e3a049348749787ed47ff56abf56458370e) | Apache-2.0 |

Original authors and maintainers are identified in the manifests. The BMP390 example and binding come from Olivier Henley’s ghal_examples project at the GNAT Academic Program. See LICENSE-Apache-2.0.txt and LLVM-exception.txt for the applicable terms.
