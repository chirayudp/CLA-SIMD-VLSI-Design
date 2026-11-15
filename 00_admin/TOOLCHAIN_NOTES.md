# Toolchain notes (verified in a Claude cloud workspace, Oct-Nov 2026)

These were found the hard way on an earlier run of this project. Use them; don't rediscover them.

## Course files (check md5 once, in M1)
- `01_tech/TSMC_180nm.txt`: md5 b67f9cb324395399500c2eaee7bc7d2e. BSIM3v3.2 (LEVEL 8), models `CMOSN`, `CMOSP`.
- `01_tech/SCN6M_DEEP.09.tech27`: md5 7c314c9f758c6456838b679d985b8a90. Technology name `scmos`, λ = 0.09 µm. Seniors' copies differ: always use the course copy.
- Handout PDF (Monsoon 2026): md5 dff9dd88a3a768fe97696bfccd9f4463.
- If an md5 differs, tell the student before using the file.

## Setup (each new chat; packages don't persist)
```
sudo apt-get update -qq && sudo apt-get install -y -qq ngspice magic netgen-lvs iverilog gtkwave xschem xvfb ghostscript imagemagick
```
Run it in the background at the start. Netgen's binary is `netgen-lvs`. LaTeX (pdflatex, latexmk) is usually preinstalled. Set `OMP_NUM_THREADS=1` for every ngspice run.

## ngspice
- `gnd` = node 0 and names are case-insensitive. Never add a source between gnd and 0 ("shorted VSRC").
- Plot titles: commands inside a `.control` block are lowercased. Pipe commands on stdin instead: `printf 'source deck.sp\nrun\n...\nquit\n' | ngspice -p` keeps the case (FIGURE_RULES).
- Use `.meas tran` for every number; parse the log. A `.meas` that fails (signal never crosses) prints "failed": treat it as missing data, not zero.
- Supply current through a voltage source that delivers power is negative. State the sign handling.
- `.tran 1p T 0 2p` is about 10x faster than tstep 0.5p with tmax 1p and gives the same DFF timing to 0.02 ps.
- BSIM3v3.2 bug in ngspice (VERSION 3.2): when several transistors share the same W/L, a few temperature-adjusted parameters (vth0, vfb, u0) are taken from the size added last. Effect is a few ps. Keep instance order fixed between runs you compare, and say so if asked. (Cross-check method if it matters: give each device a unique width differing by 1e-12 m.)
- Control-language traps (each one cost hours):
  - `let x = a > b` is a shell redirect (writes a file named b). Use `gt lt ge le eq ne and or not`. A checker written with `>` reported 0 errors on wrong data: ALWAYS run a negative test (inverted expected values) on any checker.
  - Put spaces around operators: `$h1-$l1` reads a variable called `h1-`.
  - `compose x values ...` silently drops negative numbers, and with a single value gives a non-indexable vector (pad to two).
  - `source` inside a loop loads a new circuit; there are no subroutines.
  - `reset` wipes variables named like circuit options (e.g. `tnom`). `alterparam name=value` then `reset` then `run` works for global .params; parameter names are lowercased.
  - `$name.eps` reads a variable called `name.eps`, even inside quotes. Pass a whole file path in its own variable.
  - `if $x eq A` doesn't compare strings; use numeric codes. `if $?x` tests a `set` variable, not a `let` vector.
  - Comment lines inside while/foreach loops print "no such command" noise; keep comments outside loops.
  - Extracted hierarchical node names contain "/": quote them, `v("xa.cg/ci1")`.
- Timing traps in the registered circuit: (1) the adder delay depends on the clock phase of the capturing TG flip-flop (transparent master = bigger load), so measure tpd at the real clock period or report the worse case; (2) in a vector sequence a transition's delay depends on the previous cycle, so put the critical transition first when sweeping the clock period; (3) the handout's example vector is not necessarily the slowest transition: reason out the critical path and test transitions that exercise it.

## MAGIC
- Headless: `magic -dnull -noconsole -T 01_tech/SCN6M_DEEP.09.tech27 script.tcl`; `snap lambda` first, coordinates in λ. Layouts are written as MAGIC Tcl scripts (`tools/layoutlib.py` generates paint/label commands if you prefer to compute coordinates in Python; the .mag is MAGIC's).
- DRC: `drc check; drc catchup; drc listall count total` must be 0. Rules: DESIGN_RULES.md. Poly overhang past active is 3λ (not 2), poly contact to other poly 4λ.
- Extraction: ALWAYS real units (`ext2spice scale off`). The default `.option scale` is GLOBAL in ngspice and shrinks every schematic device in the same deck. `tools/magic_flow.py` does this, renames nfet/pfet to CMOSN/CMOSP, strips MAGIC's `.global Vdd Gnd` (it would merge separate supplies), renames the subckt to `<cell>_pex`, and checks DRC, units, L = 2λ and every body. Don't include a `*_pex.sp` and a schematic library with the same subckt names in one deck.
- Taps: an untapped n-well gives floating pMOS bodies (`w_n6_20#`) in the extracted netlist; both seniors' submissions have this bug. Every cell gets an n-well tap under VDD and a substrate tap under GND; tap strips stop 2λ short of the cell edge (contacts may not abut across subcells).
- `erase *` doesn't remove labels: rebuilding a cell over its old .mag duplicates labels and can crash MAGIC on `port make`. Delete the old .mag before rebuilding.
- `getcell` places the lower-left of the cell's FIXED_BBOX at the box, not the origin. `upsidedown` flips in place about the bounding box.
- Via stacking across hierarchy: a via in the parent exactly on a subcell's via is refused; keep upper vias 4λ clear of a block's vias.
- Contact sizes (drawn MAGIC contact includes surround): ndc/pdc/pc/psc/nsc min 4x4, m2contact and pm12contact min 5x5; a 3-high metal1 track meeting a 5-high via leaves a notch error, so make such tracks 5 high.
- GUI screenshots headless: `Xvfb :97 -screen 0 1600x1100x24 &`, `DISPLAY=:97 magic -d XR -T <tech> -noconsole show.tcl &`, wait, `DISPLAY=:97 import -window root shot.png`, crop to the MAGIC window. After `load`, MAGIC re-fits the view when idle: run `view`/zoom in `after 3000 {...; update}`. Call Tk `update` after `wm geometry`. Subcells of the edit cell draw pale: flatten into an unsaved copy for the screenshot. Rendered-font labels (`label "text" FreeSans 12 0 0 0 c space`) can't contain spaces; for text with spaces use `element add text` (the first element is drawn twice, so add a dummy off-screen first).

## LVS (netgen)
- `tools/lvs.py <layout_lvs.spice> <schematic.sp> <cell>` with `tools/netgen_setup.tcl`: compares type, W, L, connectivity, S/D permutable. Two netgen holes are already fixed there: permutation needs pin names (`drain source`, "1 3" is silently ignored) and netgen says "match uniquely" even with two top-level pins swapped (the script fails on any `**Mismatch**`). Run one negative test per new cell type (wrong W or swapped pin) to show the check bites.
- Xschem drawings: `tools/flat_lvs.py` lets ngspice flatten both decks (`listing expand`, evaluates .params) and compares them; it also refuses a declared port that connects to nothing (netgen alone accepts a dangling label).

## Xschem
- Netlister writes the top `.subckt` commented (`**.subckt`) and continues long lines with `*+`; restore both before LVS. Pins must sit exactly on wire ends; split wires at every junction. `--tcl "set color_ps 0"` gives black on white. Export: `xschem -q --pdf --plotfile cell.pdf cell.sch` under Xvfb.

## Verilog / Vivado
- iverilog + vvp for simulation, VCD to GTKWave (screenshot under Xvfb with a saved .gtkw).
- Vivado runs only on the student's machine: give him one command, `vivado -mode batch -source scripts/build.tcl`, which writes every report (utilization, timing summary, RTL/synthesized schematic PDFs if possible, post-synthesis functional simulation via `launch_simulation -mode post-synthesis -type functional` in project mode) into `vivado_out/`, plus a PASS/FAIL summary file. Wrap optional steps in `catch` so one failure doesn't stop the rest.

## Process traps
- `pkill -f <pattern>` matches the calling shell and kills it: kill by PID.
- A job started with `&` can survive an interrupted turn and run twice later: use the tool's background mode and check `ps` before restarting.
- Never `open(path,"w").write(f(old))`: if f fails, the file is already empty. Write a temp file, then `os.replace`. Re-add the execute bit after replacing a .sh.
- Cloud CPU is shared and its speed varies 5-10x; run one simulation process at a time.
- Large logs and MAGIC .pnm images don't go into the folder or the zip; keep the .meas-relevant logs only.
