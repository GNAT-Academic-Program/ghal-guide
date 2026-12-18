# Maintaining the GHAL tour

Deploy index.html alone or publish the folder with GitHub Pages. The HTML includes the SVG figures, scripts, styles and two ZIP downloads. The Markdown version uses relative paths for the figures and downloads. Keep those files alongside README.md.

## Rebuild

Use Python 3.10 or later, Pygments and the Pandoc executable. Run `python3 build.py` in this folder. The build reads README.md, the SVG figures, template.html, style.css and page.js. It recreates the two downloads from the listed sources in tour/ and demo/, then renders index.html. No checkouts or network access are needed to render.

Keep each complete monitor program in README.md identical to its tour/src/ source. Update both if you change an example. Section order drives the sidebar labels in build.py. The interactive Ada panel reuses the snippets for the two I2C instances, board alias and BMP binding. Update their selectors if renaming the packages. Source links use fixed commits. Update the bundled dependency sources, SOURCES.md and Alire pins together. Add new files to the bundle lists in build.py.

## Checks

Use Alire. In tour/pc run each program listed by `alr run --list` and check the failure cases in tour/README.md. In demo run `alr run`. In tour/nucleo run `alr build` and `alr build --release`. Inspect the image with `alr exec -- arm-eabi-objdump -d bin/blink`. Record compiler, runtime and optimization settings alongside any measured values.

All six host programs, including missing and incorrect sensor scenarios, and the three regression checks ran on Linux with Alire 2.1.1, gnat_native 16.1.0 and GPRbuild 26.0.1. The six firmware images linked with gnat_arm_elf 16.1.0 and light_tasking_stm32g4xx 16.1.0. No board flash, electrical measurements or proof runs were performed.

Before publishing measurements, check the G431 I2C selector and fixed timing fields, the conflicting pin comment in board.ads and the F746 header bus setup. The tutorial links to each source.
