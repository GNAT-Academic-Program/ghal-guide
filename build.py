from pathlib import Path as P
from html import escape,unescape
import re, subprocess as sp,base64,shutil
from pygments import highlight
from pygments.lexers import AdaLexer,BashLexer,get_lexer_by_name
from pygments.formatters import HtmlFormatter
import zipfile
# Only include reviewed sources in the downloads, even after local builds.
with zipfile.ZipFile('ghal-tour.zip', 'w', zipfile.ZIP_DEFLATED) as archive:
    for path in [
        "tour/LICENSE-Apache-2.0.txt",
        "tour/LLVM-exception.txt",
        "tour/README.md",
        "tour/SOURCES.md",
        "tour/device/bmp.ads",
        "tour/device/bmp390.adb",
        "tour/device/bmp390.ads",
        "tour/nucleo/alire.toml",
        "tour/nucleo/monitor_nucleo.gpr",
        "tour/pc/alire.toml",
        "tour/pc/host/board.adb",
        "tour/pc/host/board.ads",
        "tour/pc/host/debug.ads",
        "tour/pc/host/gpio.adb",
        "tour/pc/host/gpio.ads",
        "tour/pc/host/terminal.adb",
        "tour/pc/host/terminal.ads",
        "tour/pc/monitor_pc.gpr",
        "tour/src/blink.adb",
        "tour/src/chip_id.adb",
        "tour/src/console.adb",
        "tour/src/probe.adb",
        "tour/src/shared_bus.adb",
        "tour/src/temperature.adb",
        "tour/vendor/debug_generic/alire.toml",
        "tour/vendor/debug_generic/debug_generic.gpr",
        "tour/vendor/debug_generic/src/debug_generic.adb",
        "tour/vendor/debug_generic/src/debug_generic.ads",
        "tour/vendor/gpio_generic/alire.toml",
        "tour/vendor/gpio_generic/gpio_generic.gpr",
        "tour/vendor/gpio_generic/src/gpio_control.adb",
        "tour/vendor/gpio_generic/src/gpio_control.ads",
        "tour/vendor/gpio_generic/src/gpio_data.adb",
        "tour/vendor/gpio_generic/src/gpio_data.ads",
        "tour/vendor/gpio_generic/src/gpio_interface.adb",
        "tour/vendor/gpio_generic/src/gpio_interface.ads",
        "tour/vendor/gpio_generic/src/gpio_types.ads",
        "tour/vendor/i2c_generic/alire.toml",
        "tour/vendor/i2c_generic/i2c_generic.gpr",
        "tour/vendor/i2c_generic/src/i2c_control.adb",
        "tour/vendor/i2c_generic/src/i2c_control.ads",
        "tour/vendor/i2c_generic/src/i2c_data.adb",
        "tour/vendor/i2c_generic/src/i2c_data.ads",
        "tour/vendor/i2c_generic/src/i2c_interface.adb",
        "tour/vendor/i2c_generic/src/i2c_interface.ads",
        "tour/vendor/i2c_generic/src/i2c_proof_harness.adb",
        "tour/vendor/i2c_generic/src/i2c_proof_harness.ads",
        "tour/vendor/i2c_generic/src/i2c_types.ads",
        "tour/vendor/machine_types/alire.toml",
        "tour/vendor/machine_types/machine_types.gpr",
        "tour/vendor/machine_types/src/mt.ads",
        "tour/vendor/nucleo_g431kb/alire.toml",
        "tour/vendor/nucleo_g431kb/nucleo_g431kb.gpr",
        "tour/vendor/nucleo_g431kb/src/board.adb",
        "tour/vendor/nucleo_g431kb/src/board.ads",
        "tour/vendor/nucleo_g431kb/src/board_gpio.ads",
        "tour/vendor/nucleo_g431kb/src/debug/board_log.adb",
        "tour/vendor/nucleo_g431kb/src/debug/board_log.ads",
        "tour/vendor/nucleo_g431kb/src/debug/debug.ads",
        "tour/vendor/nucleo_g431kb/src/debug/last_chance_handler.adb",
        "tour/vendor/nucleo_g431kb/src/debug/last_chance_handler.ads",
        "tour/vendor/nucleo_g431kb/src/i2c/i2c_1_gpio.adb",
        "tour/vendor/nucleo_g431kb/src/i2c/i2c_1_gpio.ads",
        "tour/vendor/nucleo_g431kb/src/instances.ads",
        "tour/vendor/nucleo_g431kb/src/spi/spi_1_gpio.adb",
        "tour/vendor/nucleo_g431kb/src/spi/spi_1_gpio.ads",
        "tour/vendor/nucleo_g431kb/src/usart/console_gpio.adb",
        "tour/vendor/nucleo_g431kb/src/usart/console_gpio.ads",
        "tour/vendor/spi_generic/alire.toml",
        "tour/vendor/spi_generic/spi_generic.gpr",
        "tour/vendor/spi_generic/src/spi_control.adb",
        "tour/vendor/spi_generic/src/spi_control.ads",
        "tour/vendor/spi_generic/src/spi_data.adb",
        "tour/vendor/spi_generic/src/spi_data.ads",
        "tour/vendor/spi_generic/src/spi_interface.adb",
        "tour/vendor/spi_generic/src/spi_interface.ads",
        "tour/vendor/spi_generic/src/spi_types.ads",
        "tour/vendor/stm32g431/alire.toml",
        "tour/vendor/stm32g431/src/clock_tree.adb",
        "tour/vendor/stm32g431/src/clock_tree.ads",
        "tour/vendor/stm32g431/src/gpio/gpio.ads",
        "tour/vendor/stm32g431/src/gpio/stm32g431_gpio.adb",
        "tour/vendor/stm32g431/src/gpio/stm32g431_gpio.ads",
        "tour/vendor/stm32g431/src/i2c/stm32g431_i2c.adb",
        "tour/vendor/stm32g431/src/i2c/stm32g431_i2c.ads",
        "tour/vendor/stm32g431/src/spi/stm32g431_spi.adb",
        "tour/vendor/stm32g431/src/spi/stm32g431_spi.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-adc.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-aes.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-comp.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-cordic.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-crc.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-crs.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-dac.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-dbgmcu.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-dma.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-dmamux.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-exti.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-fdcan.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-flash.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-fmac.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-fpu.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-gpio.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-i2c.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-iwdg.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-lptim.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-mpu.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-nvic.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-opamp.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-pwr.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-rcc.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-rng.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-rtc.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-sai.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-scb.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-spi.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-stk.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-syscfg.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-tamp.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-tim.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-ucpd.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-usart.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-usb.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-vrefbuf.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx-wwdg.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx.ads",
        "tour/vendor/stm32g431/src/svd/stm32g431kbxx/stm32g431xx.svd",
        "tour/vendor/stm32g431/src/usart/stm32g431_usart.adb",
        "tour/vendor/stm32g431/src/usart/stm32g431_usart.ads",
        "tour/vendor/stm32g431/stm32g431.gpr",
        "tour/vendor/usart_generic/alire.toml",
        "tour/vendor/usart_generic/src/usart_control.adb",
        "tour/vendor/usart_generic/src/usart_control.ads",
        "tour/vendor/usart_generic/src/usart_data.adb",
        "tour/vendor/usart_generic/src/usart_data.ads",
        "tour/vendor/usart_generic/src/usart_interface.adb",
        "tour/vendor/usart_generic/src/usart_interface.ads",
        "tour/vendor/usart_generic/src/usart_types.ads",
        "tour/vendor/usart_generic/usart_generic.gpr"
    ]:
        archive.write(path)
with zipfile.ZipFile('ghal-host-test.zip', 'w', zipfile.ZIP_DEFLATED) as archive:
    for path in [
        "demo/LICENSE-Apache-2.0.txt",
        "demo/LLVM-exception.txt",
        "demo/README.md",
        "demo/SOURCES.md",
        "demo/alire.toml",
        "demo/assembly/gpio-O0.s",
        "demo/assembly/gpio-O2.s",
        "demo/assembly/gpio-Os.s",
        "demo/assembly/instances-Os.s",
        "demo/device/bmp.ads",
        "demo/device/bmp390.adb",
        "demo/device/bmp390.ads",
        "demo/ghal_checks.gpr",
        "demo/src/board.adb",
        "demo/src/board.ads",
        "demo/src/check_fb.adb",
        "demo/src/check_id.adb",
        "demo/src/check_spi.adb",
        "demo/src/checks.adb",
        "demo/vendor/bitmap/alire.toml",
        "demo/vendor/bitmap/bitmap.gpr",
        "demo/vendor/bitmap/src/bitmap.ads",
        "demo/vendor/dc_generic/alire.toml",
        "demo/vendor/dc_generic/dc_generic.gpr",
        "demo/vendor/dc_generic/src/dc_control.adb",
        "demo/vendor/dc_generic/src/dc_control.ads",
        "demo/vendor/dc_generic/src/dc_data.adb",
        "demo/vendor/dc_generic/src/dc_data.ads",
        "demo/vendor/dc_generic/src/dc_interface.adb",
        "demo/vendor/dc_generic/src/dc_interface.ads",
        "demo/vendor/dc_generic/src/dc_types.ads",
        "demo/vendor/fb_generic/alire.toml",
        "demo/vendor/fb_generic/fb_generic.gpr",
        "demo/vendor/fb_generic/src/fb_control.adb",
        "demo/vendor/fb_generic/src/fb_control.ads",
        "demo/vendor/fb_generic/src/fb_data.adb",
        "demo/vendor/fb_generic/src/fb_data.ads",
        "demo/vendor/fb_generic/src/fb_interface.adb",
        "demo/vendor/fb_generic/src/fb_interface.ads",
        "demo/vendor/fb_generic/src/fb_types.ads",
        "demo/vendor/i2c_generic/alire.toml",
        "demo/vendor/i2c_generic/i2c_generic.gpr",
        "demo/vendor/i2c_generic/src/i2c_control.adb",
        "demo/vendor/i2c_generic/src/i2c_control.ads",
        "demo/vendor/i2c_generic/src/i2c_data.adb",
        "demo/vendor/i2c_generic/src/i2c_data.ads",
        "demo/vendor/i2c_generic/src/i2c_interface.adb",
        "demo/vendor/i2c_generic/src/i2c_interface.ads",
        "demo/vendor/i2c_generic/src/i2c_proof_harness.adb",
        "demo/vendor/i2c_generic/src/i2c_proof_harness.ads",
        "demo/vendor/i2c_generic/src/i2c_types.ads",
        "demo/vendor/machine_types/alire.toml",
        "demo/vendor/machine_types/machine_types.gpr",
        "demo/vendor/machine_types/src/mt.ads",
        "demo/vendor/spi_generic/alire.toml",
        "demo/vendor/spi_generic/spi_generic.gpr",
        "demo/vendor/spi_generic/src/spi_control.adb",
        "demo/vendor/spi_generic/src/spi_control.ads",
        "demo/vendor/spi_generic/src/spi_data.adb",
        "demo/vendor/spi_generic/src/spi_data.ads",
        "demo/vendor/spi_generic/src/spi_interface.adb",
        "demo/vendor/spi_generic/src/spi_interface.ads",
        "demo/vendor/spi_generic/src/spi_types.ads"
    ]:
        archive.write(path)
md=P("README.md").read_text()
for path in P("tour/src").glob("*.adb"):
    assert path.read_text().strip() in md, f"Update README.md for {path}"
if shutil.which('pandoc'):
    s=sp.check_output(['pandoc','-f','gfm','-t','html5','--wrap=none','--no-highlight'],input=md.encode()).decode()
else:
    # Fallback renderer. Produces the same heading ids and code block shape the
    # steps below expect. Install Pandoc for the reference rendering.
    import markdown
    s=markdown.markdown(md,extensions=['fenced_code','tables','toc'],extension_configs={'toc':{'anchorlink':False,'permalink':False}})
    s=re.sub(r'<pre><code class="language-(\w+)">',r'<pre class="\1"><code>',s)
    s=s.replace(' />','>')
s=s[s.index('<h2'):]
blocks=[]
def block(code,lang='ada',label=None):
 label=label or {'ada':'Ada','bash':'Shell','text':'Output','toml':'alire.toml'}[lang]
 raw=highlight(code,AdaLexer() if lang=='ada' else get_lexer_by_name("toml") if lang=='toml' else BashLexer(),HtmlFormatter(nowrap=True)).rstrip() if lang!='text' else escape(code)
 return f'<div class="listing"><div class="cap"><span>{label}</span><button class="copy" aria-label="Copy code">copy</button></div><pre><code>{raw}</code></pre></div>'
def rep(m):
 val=unescape(m[2]);lang=m[1];blocks.append(val)
 return block(val,lang)
s=re.sub(r'<pre class="(\w+)"><code>([\s\S]*?)</code></pre>',rep,s)
def uri(f,typ):
 return 'data:'+typ+';base64,'+base64.b64encode(P(f).read_bytes()).decode()
s=s.replace('href="ghal-host-test.zip"','download="ghal-host-test.zip" href="'+uri('ghal-host-test.zip','application/zip')+'"')
s=s.replace('href="ghal-tour.zip"','download="ghal-tour.zip" href="'+uri('ghal-tour.zip','application/zip')+'"')
s=s.replace('href="DESIGN-NOTES.md"','href="https://github.com/GNAT-Academic-Program"')
def svg(key):return P('ghal-'+key+'.svg').read_text()
def src(text):
 return next(v for v in blocks if v.startswith(text))
ada=block(src('package I2C_2_HW')+'\n\n'+src('package I2C_1 is new'),'ada','nucleo_g431kb / instances.ads')+block(src('package I2C_1 renames'),'ada','nucleo_g431kb / board.ads')+block(src('with BMP390;'),'ada','ghal_examples / bmp.ads')
small='''<div class="narrow">
<strong>MCU · stm32g431</strong>
<div><b>STM32G431_I2C</b><span>Register bindings and Clock_Tree</span></div>
<strong>BOARD · nucleo_g431kb</strong>
<div><b>instances.ads</b><span>I2C2_Periph + Clock_Tree hooks</span><code>→ I2C_2_HW</code></div>
<div><b>i2c_generic · I2C_Interface</b><span>Driver_Send =&gt; I2C_2_HW.Send</span><code>→ I2C_1</code></div>
<p><code>board.ads</code> exports <code>Board.I2C_1</code>. The manifest configures the runtime and MCU clocks. Board.Initialize configures PA8 and PA9 and opens the bus.</p>
<strong>APPLICATION · ghal_examples</strong>
<div><b>BMP390</b><span>Bus =&gt; Board.I2C_1</span><code>→ BMP</code></div></div>'''
clocksmall='''<div class="narrow"><strong>Board · alire.toml</strong><div><b>HSI16 ÷ 4 × 40 ÷ 2</b><code>→ 80 MHz SYSCLK</code></div>
<strong>Runtime · light_tasking_stm32g4xx</strong><div>Programs PLL, prescalers and SysTick.</div><strong>MCU · stm32g431</strong><div><b>Clock_Tree</b><span>Stm32g431_Config + live RCC fields</span><code>→ Get_I2C2_Clock</code></div>
<strong>Board · instances.ads</strong><div>I2C_2_HW.Init selects HSI16 and loads the 16 MHz table.<code>PRESC 3 · SCLH 15 · SCLL 19 → 100 kHz</code></div></div>'''
i2csmall='''<div class="narrow"><strong>01 · instances.ads</strong><div><b>STM32G431_I2C</b><span>Periph =&gt; I2C2_Periph'Access</span><code>→ I2C_2_HW</code></div><strong>02 · instances.ads</strong><div><b>I2C_Interface</b><span>Driver_Send =&gt; I2C_2_HW.Send</span><code>→ I2C_1</code></div><p>Board.I2C_1 renames Instances.I2C_1</p><strong>03 · bmp.ads</strong><div><b>BMP390</b><span>Bus =&gt; Board.I2C_1</span><code>→ BMP</code></div></div>'''
views=[('map' ,'Board',svg('architecture'),small),('clockview','Clocks',svg('clocks'),clocksmall),('inst','I²C',svg('i2c'),i2csmall),('source','Ada',ada,'')]
toggle=''.join(f'<button type="button" data-mode="{k}" aria-controls="{k}" aria-pressed="{str(k=="map").lower()}">{label}</button>' for k,label,_,_ in views)
panels=''.join(f'<div id="{k}"'+(' hidden' if k!='map' else '')+'>'+('<div class="wide">'+body+'</div>'+mobile if mobile else body)+'</div>' for k,_,body,mobile in views)
diagram='<figure class="architecture"><div class="figtop"><span>NUCLEO-G431KB</span><div class="switch">'+toggle+'</div></div>'+panels+'</figure>'
s=re.sub('<p><img [^>]*src="ghal-architecture.svg".*?</p>',lambda _:diagram,s)
s=re.sub('<p><img [^>]*src="ghal-clocks.svg".*?</p>',lambda _:'<div class="wide">'+svg('clocks').replace('clk','timingpic')+'</div>',s)
s=s.replace('<table>','<div class="table"><table>').replace('</table>','</table></div>')
s=re.sub('<p><img [^>]*src="ghal-disco.svg".*?</p>',lambda _:'<div class="wide">'+svg('disco')+'</div>',s)
# Sidebar labels are the section headings. Groups start at the named ids.
# The six tour programs get a step number.
groups={'what-is-ghal':'Guided tour','what-survives-compilation':'Inside GHAL','write-a-device-driver':'Contribute'}
steps=['blink-an-led','add-a-console','probe-the-bus','read-the-chip-id','read-the-temperature','share-one-bus']
sections=re.findall('<h2 id="([^"]+)">(.*?)</h2>',s)
assert set(groups)|set(steps)<=set(k for k,_ in sections), sections
navigation=''
for key,heading in sections:
 name=re.sub('<[^>]+>','',heading)
 if key in groups:navigation+='<div class="group">'+groups[key]+'</div>'
 if key in steps:
  i=steps.index(key)+1
  name=f'<span class="num">0{i}</span>'+name
  lead=f'<span class="step">Step 0{i} / 0{len(steps)}</span>'
  s=s.replace(f'<h2 id="{key}">',f'<h2 id="{key}">'+lead)
 navigation+=f'<a href="#{key}">{name}</a>\n'
s=s.replace('<h2 id="what-is-ghal">What is GHAL?</h2>', '<h1 id="what-is-ghal">What is GHAL?</h1>')
s=s.replace('<p><a href="#blink-an-led">','<p class="go"><a href="#blink-an-led">')
s=s.replace('<h2 id="blink-an-led">','<h2 class="first" id="blink-an-led">')
s=s.replace('<p><a download="ghal-tour.zip"', '<p><a class="download" download="ghal-tour.zip"')
s=s.replace('<div class="cap"><span>Ada</span>', '<div class="cap"><span>../src/blink.adb</span>',1)
for k,v in {'BODY':s,'TOC':navigation,'JS':P('page.js').read_text(),'CSS':P('style.css').read_text()}.items():
 if k=='BODY':page=P('template.html').read_text()
 page=page.replace('@@'+k+'@@',v)
ids=re.findall(' id="([^"]+)"',page)
assert len(ids)==len(set(ids)), [i for i in ids if ids.count(i)>1]
assert set(re.findall('href="#([^"]+)"',page))<=set(ids), set(re.findall('href="#([^"]+)"',page))-set(ids)
P('index.html').write_text(page)
