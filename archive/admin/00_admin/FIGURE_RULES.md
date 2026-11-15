# Figure rules

Every figure, schematic, layout image, waveform, netlist and HDL file comes from the course's EDA tools or closely related ones: ngspice (or LTspice), MAGIC, Xschem, Netgen, Icarus Verilog, GTKWave, Vivado, the lab oscilloscope. No matplotlib or Python-drawn images. Python is allowed only as an invisible helper (running tools, parsing logs, checkers, LVS wrappers).

Every plot title carries the student's name, roll number and a figure id, e.g. `<Name>-<Roll>-M1-tcq` (check the handout for its exact rule and follow it if it says more).

## Simulation plots: ngspice hardcopy (the course tutorial's method)
The plotted deck has no .control block; commands are piped so the title keeps its capitals:
```
printf 'source tb.sp\nrun\nset hcopypscolor=1\nset color0=white\nset color1=black\nset xbrushwidth=3\nset curplottitle="<Name>-<Roll>-M1-tcq"\nhardcopy fig_M1_tcq.eps v(clk) v(d) v(q) xlabel time ylabel voltage xlimit 1n 3n\nquit\n' | ngspice -p
ps2pdf -dEPSCrop fig_M1_tcq.eps fig_M1_tcq.pdf
```
- At most four traces per plot. Axis labels single words. ngspice prefixes the title with `tran1:`; keep it.
- Sweeps (tcq vs data-to-clock offset, delay vs period): run the sweep in ngspice (loop with `alterparam`, `meas`, `compose`), then `setscale` and `hardcopy`.
- Stacked digital signals: offset them in the expression (`v(s0)+8 v(s1)+6 ...`).

## Layouts: MAGIC GUI screenshots (TOOLCHAIN_NOTES "MAGIC")
Labels visible, λ grid on, cropped to the MAGIC window. Dimension marks and block names drawn inside MAGIC (labels, `element add line/text`).

## Schematics and block diagrams: Xschem
Drawn with the same W/L as the netlists; included only after `tools/flat_lvs.py` reports a match.

## Verilog waveforms: GTKWave screenshots. FPGA: Vivado reports and screenshots (taken by the student).

## Annotations
Use the tool's own features first. Otherwise LaTeX/TikZ overlays on top of the unmodified image. Never edit a tool image's pixels (cropping is fine).
