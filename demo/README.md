# GHAL regression checks

Run `alr run` here. Alire builds and runs the I²C, SPI and framebuffer checks with assertions enabled. Run `alr pin` to see the bundled source selections. Edit a pin in alire.toml to test a different checkout. See SOURCES.md for the revisions.

The assembly/ directory contains the GNAT 14 compiler comparison used in the guide. Those files are reference material and are excluded from the native build.
