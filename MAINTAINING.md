# Maintaining the GHAL tour

Deploy index.html alone or publish the folder with GitHub Pages. The HTML includes the SVG figures, scripts, styles and two ZIP downloads. The Markdown version uses relative paths for the figures and downloads. Keep those files alongside README.md.

## Rebuild

Use Python 3.10 or later and Pygments. Pandoc gives the reference rendering; without it the build falls back to the Python-Markdown package, which produces the same structure. Run `python3 build.py` in this folder. The build reads README.md, the SVG figures, template.html, style.css and page.js. Colors are CSS variables at the top of style.css; the dark theme overrides them in the `[data-theme=dark]` block at the bottom and inverts the SVG figures with a filter. The toggle in the header stores the choice in localStorage and follows the system setting until the reader picks one. It recreates the two downloads from the listed sources in tour/ and demo/, then renders index.html. No checkouts or network access are needed to render.

Keep each complete monitor program in README.md identical to its tour/src/ source. Update both if you change an example. Sidebar labels are the `##` headings. The three sidebar groups and the six numbered steps are keyed by heading id in build.py, so renaming one of those headings means updating that list. DESIGN-NOTES.md holds the longer design discussions and is not rendered into the page. The interactive Ada panel reuses the snippets for the two I2C instances, board alias and BMP binding. Update their selectors if renaming the packages. Source links use fixed commits. Update the bundled dependency sources, SOURCES.md and Alire pins together. SOURCES.md lists local patches to the bundled sources; reapply or drop each one deliberately when refreshing from upstream. Add new files to the bundle lists in build.py.

## Checks

Use Alire. In tour/pc run each program listed by `alr run --list` and check the failure cases in tour/README.md. In demo run `alr run`. In tour/nucleo run `alr build` and `alr build --release`. Inspect the image with `alr exec -- arm-eabi-objdump -d bin/blink`. Record compiler, runtime and optimization settings alongside any measured values. The listings in demo/assembly come from `arm-eabi-gcc -S` of the Alire toolchain, gnat_arm_elf 16.1.0, with the Nucleo project's compiler flags at -O0, -Os and -O2 on gpio.ads, and at -Os on instances.ads. Regenerate them when the toolchain or those sources change.

The guide's audience is a student or developer who knows C, Java, C# or Python and no Ada. Gloss every Ada construct at first use and keep the glossary table in step with the tour. Keep the Known issues section honest and current; move an item out when it is fixed upstream.

All six host programs, including missing and incorrect sensor scenarios, and the three regression checks ran on Linux with Alire 2.1.1, gnat_native 16.1.0 and GPRbuild 26.0.1. The six firmware images linked with gnat_arm_elf 16.1.0 and light_tasking_stm32g4xx 16.1.0. No board flash, electrical measurements or proof runs were performed.

Before publishing measurements, check the G431 I2C selector and fixed timing fields, the conflicting pin comment in board.ads and the F746 header bus setup. The tutorial links to each source.
