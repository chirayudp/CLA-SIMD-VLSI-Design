# Demo and viva script (mid-evaluation 14-16 Nov, also usable for the final viva 3-4 Dec)

P. Saidarsan, 2025102047. Every number below is in `00_admin/STATE.md` (id in brackets). Run everything from the project root in WSL/Linux with ngspice, MAGIC and Icarus Verilog installed (`00_admin/TOOLCHAIN_NOTES.md`, "Setup"), and `export OMP_NUM_THREADS=1`.

Before the demo: extract `M4_final_12Nov.zip` and then `M5_12Nov.zip` into the project root (the M4 logs, layouts and figures used here are only in the first zip until you extract it).

Note: the three SPICE commands below rewrite their own log in `logs/` with the same result. If you want the logs untouched, copy the project first and demo from the copy.

## 1. Order of the 10-minute demo

| Min | Show | How |
|---|---|---|
| 0-1 | Slides 1-2: status table, architecture | `08_report/mideval_slides.pdf` |
| 1-3 | DFF and adder SPICE checks run live | section 2, commands A and B |
| 3-5 | Worst case and fmax | slide 4, then figure `07_figures/m2/fig_M2_reg_crit.pdf` |
| 5-7 | MAGIC: open the full circuit and the DFF, DRC count | section 3 |
| 7-8 | Post-layout run live | section 2, command C |
| 8-9 | Verilog exhaustive tests, GTKWave figure | section 4 |
| 9-10 | Literature (slide 8), plan (slide 9) | slides |

## 2. Live SPICE runs (each prints one PASS line)

A. DFF functional test, 8 clock edges with glitches (under 1 s):
```
python3 02_spice/dff/run_dff.py func
```
Expected: `FUNC errors=0/16 (must be 0)  negative_test_errors=16/16 (must be 16)  glitch_free=True` and `FUNC PASS` (R-1).

B. Full Fig. 1(i) circuit, 632 transistors, handout vector + 16 random vectors at the schematic clock limit (about 10 s):
```
python3 02_spice/cla/run_cla.py func 751
```
Expected: `FUNC T=751 ps errors=0/100 (must be 0) negative_test_errors=100/100 (must be 100) PASS` (R-22).

C. Same circuit from the extracted layout at the post-layout limit (about 15 s):
```
python3 04_postlayout/run_post.py func 983
```
Expected: `POST FUNC T=983 ps errors=0/100 negative_test_errors=100/100 PASS` (R-40).

Explain the negative test in one line: "The checker is run a second time with every expected bit inverted; it must then report every sample as wrong, which shows it is not passing everything."

All three were re-run in a scratch copy on 12 Nov and gave exactly these lines (`logs/m5/demo_check.log`).

To show a waveform from a deck: `ngspice -p < 02_spice/dff/fig_tcq.cmd` (opens and writes the tcq figure).

## 3. MAGIC layouts

```
cd 03_magic/cells
magic -T ../../01_tech/SCN6M_DEEP.09.tech27 cla4_reg
```
In the MAGIC console:
```
expand              ;# show all transistors (unexpanded = floor plan view)
drc check
drc count total     ;# expect 0
box values          ;# 2824 x 832 lambda after "select top cell"
```
Other cells to open the same way: `dff`, `cla4`, `carry4`, `simd8`, `cla8`, `cgate`, `nand2`. Point at: shared rails, n-well tap under VDD and substrate tap under GND in every cell (D-M4-1); the DFFs placed next to the adder pins they drive (D-M4-4).

LVS and DRC of all 20 cells, with negative tests (about 15 s): `sh 03_magic/run_m4.sh`, result lines in `logs/m4/cells.log` (`RESULT: PASS` x20, `LVS: MATCH` x20).

## 4. Verilog

```
sh 05_verilog/run_sim.sh
```
Expected (`05_verilog/logs/sim_summary.log`): cla4 512, cla4_top 520, simd8 262144, simd8_top 262152 vectors with errors=0 PASS; the four `_neg` runs FAIL with every vector flagged; `check_netlist` 30 instances MATCH, negative MISMATCH. Figures: `05_verilog/figures/fig_M3_cla4_top.png`, `fig_M3_simd8_top.png`.

Vivado: `cd 06_fpga` then `vivado -mode batch -source scripts/build.tcl` (or double-click `run_vivado.bat`). Results in `06_fpga/vivado_out/SUMMARY.txt`. If the run is not done by the mid-eval, say: "The script is written and checked for syntax; the run on my machine is pending, the post-synthesis analysis follows from its reports."

## 5. Viva: one-line answers

Architecture and logic
- Why static CMOS, stack of 2? "No path has more than two series transistors, so every gate has a small, similar delay and fits one cell template; the look-ahead is done in two levels with 2-bit group signals." (D-13, D-14)
- Why t = a + b in the carries? "g + p c equals g + t c because they differ only when a = b = 1, where g = 1 anyway; NOR is one gate, XOR is two, and it takes load off the XOR." (D-9)
- What is the mirror carry gate? "It computes the inverted majority of a0, b0, c0 with a symmetric network, c1b in one gate with at most two series transistors per branch."
- Why is C0 registered? "All inputs are synchronised so every path that sets the clock is register to register (TA)." (D-M3-2)
- Part II gating? "cin1 = Cout0 AND not SIMD_MODE as INV, NAND2, INV; mode 1 forces the upper carry to 0 and both halves use the identical, once-verified CLA4." (D-11, D-M4-8)

Flip-flop
- Why TG master-slave? "Static, fully restoring, no ratioed fight because the feedback is cut by a TG while the latch is written, and only inverters and TGs to lay out." (D-1)
- Why local clock inverters? "One clock pin per cell, the clock sees one inverter gate per flip-flop, and the clk/clkb overlap is fixed inside the cell." (D-2)
- How are setup and hold defined? "Smallest data-to-clock (or clock-to-data) offset at which Q is still right and tcq is at most 10 % above its value with stable data; bisection to 0.1 ps, worst polarity." (D-6) Values: setup 58.3 ps, hold 24.5 ps, tcq 144.7 ps schematic; 79.1, 32.3, 191.5 ps post-layout (R-2 to R-4, R-45).
- Why is setup larger than in sizing v1 (27.6 ps)? "The doubled master inverter loads the master node." (R-3, D-17)

Sizing
- How did you size? "Base widths for equal pull-up and pull-down with series devices doubled, the whole set scaled by 0.5 because it was faster in the circuit (756 vs 813 ps), then only the critical gates widened by parallel copies." (D-16, D-17, R-21)
- Why parallel copies? "I kept the logic and the 2-stack gates and only widened the critical-path gates by putting identical cells in parallel, so layout and schematic match one to one and LVS checks it." (D-17)
- What did it buy? "Schematic 805 to 751 ps, post-layout 1256 to 983 ps together with the compact floor plan." (D-17, R-44)

Timing
- Critical path? "Slowest found: 7,A,0 to B,3,1, s3 rising: a2 and b2 fall, tb2 rises through the two series pMOS of the NOR2 while driving four gates, then T21, c3b, c3 and the sum gate." (D-15, R-24)
- Why not the handout's C0 ripple? "It is shorter: 473.1 ps against 555.2 ps tpd at schematic level." (R-28)
- How do you know it is the worst? "I don't claim a proof: all 261632 transitions were ranked by a gate-level model, the 300 slowest simulated, plus random and post-layout sets; it is the slowest of everything simulated." (D-15, O-8)
- How is tpd measured? "From the 50 % point of the launching flip-flop's Q to the last 50 % crossing of the slowest output, so a late glitch counts." (D-12)
- fmax? "Textbook 1/(tcq + tpd,max + tsetup) = 1/754.7 ps = 1325 MHz schematic, simulated limit 751 ps = 1332 MHz; post-layout 983 ps = 1017 MHz." (R-25, R-26, R-42)
- Why not the handout formula? "It leaves out tcq, so the circuit does not run at 1567 MHz; the TA said hold does not limit fmax." (D-5)
- Hold check? "Earliest output change 212.0 ps after the clock against 24.5 ps hold: 187.5 ps margin; the 2 ns run, where only hold could fail, has 0 errors." (R-27)

Layout
- Cell template? "79 lambda high, GND rail with substrate taps at the bottom, VDD rail with n-well taps at the top, so cells abut and no body floats." (D-M4-1)
- Floor plan, pitches? "Adder in the middle row in the order of least wire, DFFs above and below next to their pins, rows at 0, 123, 255, 477, 600, 723 lambda, 2824 x 832 lambda = 254 x 75 um." (D-M4-4)
- Why is post-layout 32 % slower? "Wiring capacitance: input nets 4 to 9 fF, clock 13.7 fF,; tpd 555.2 to 734.8 ps." (R-41, R-44)
- How do you know layout equals schematic? "Netgen LVS on every cell against the SPICE library, and a deliberate width error in each cell is reported as a mismatch." (R-38)

Power and Part II
- Power? "VDD times the average supply current over 19 cycles of the handout vector + 16 random vectors: 6.188 mW post-layout at 983 ps, PDP 4.55 pJ." (D-M4-7, R-46)
- SIMD delay penalty? "Handout transition: 2.8 % schematic, 2.6 % post-layout, from the NAND2 + INV on the inter-block carry; 7.4 % on the overall worst transition." (R-48)
- Mode 1 power lower? "No carry ripples into the upper half: -11.9 % / -12.3 %." (R-49)

Verilog
- How does the Verilog match the transistors? "Each module is one cell of the netlist with the same pins and instance names, and a script compares the two instance by instance." (D-M3-1)
- How tested? "Exhaustive: 2^18 = 262144 vectors for the SIMD adder, 0 errors, and a negative run that must flag every vector." (R-M3-3)

Literature (one line each, `08_report/lit_review.pdf`)
- Closest paper? "Li and Huang gate the block P/G with a partition signal: 2.7 % delay for 64 bits; mine gates one carry: 2.6 % post-layout."
- Why not domino like Wang et al.? "Domino reaches GHz in 0.6 um but needs precharge clocks and is noise sensitive; Zimmermann and Fichtner show static CMOS gives the better power-delay product and robustness."
