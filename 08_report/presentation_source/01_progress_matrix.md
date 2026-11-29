# Complete Project Progress & Verification Matrix

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

---

## 1. Classification Categories

- **STATIC VERIFIED**: Inspected and verified at netlist/code/script level in this recovery session; live execution pending or blocked.
- **PENDING EXECUTION**: Scripts/testbenches prepared and ready; waiting on local shell execution (`ngspice`, `iverilog`, `magic`, `netgen`).
- **BLOCKED**: Requires external hardware or interactive GUI (manual screenshots in `07_figures/`, Vivado & physical Spartan-7 FPGA board).

---

## 2. Comprehensive Requirements Matrix

### Part I: 4-Bit Carry Look-Ahead Adder (40 Marks)

| Item # | Official Requirement | Current Status | Exact Source File | Execution / Verification Command | Result / Log File | Measured Values | Figure / Evidence Placeholder |
|---|---|---|---|---|---|---|---|
| I.1 | Proposed adder architecture & selection | **STATIC VERIFIED** | `02_spice/cla/cla4.sp` | Topology & stack $\le 2$ audit | Static SPICE audit | 150T base (212T D-17), 632T top, stack $\le 2$ | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| I.2 | Topology and sizing of individual blocks | **STATIC VERIFIED** | `02_spice/gates/*.sp`<br>`02_spice/cla/*.sp` | Static CMOS decomposition audit | `02_spice/lib/cla.sp` | $W_n/W_p$ ratios verified; stack $\le 2$ confirmed | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| I.3 | Independent SPICE simulations of blocks | **PENDING EXECUTION** | `02_spice/testbenches/tb_*.sp` | `ngspice -b 02_spice/testbenches/tb_inv.sp` (and `nand2`, `nor2`, `complex_gates`, `xor_comp`) | `logs/` (`[TO BE MEASURED]`) | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| I.4 | DFF characterization ($t_{cq}, t_{\text{setup}}, t_{\text{hold}}$) | **PENDING EXECUTION** | `02_spice/flipflop/dff.sp`<br>`02_spice/flipflop/run_dff.py` | `python3 02_spice/flipflop/run_dff.py {func,tcq,setup,hold}` | `logs/` (`[TO BE MEASURED]`) | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| I.5 | MAGIC layouts of individual blocks | **STATIC VERIFIED / PENDING DRC** | `03_magic/cells/*.mag` | `magic -dnull -noconsole 03_magic/scripts/run_drc_all.tcl` | `03_magic/results/VERIFICATION_STATUS.md` | 10 leaf cells at $79\lambda$ pitch; DRC/LVS: `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| I.6 | Complete registered CLA circuit netlist | **STATIC VERIFIED / PENDING SIM** | `02_spice/integration/cla4_reg.sp` | `python3 02_spice/cla/run_cla.py func 1000` | `logs/` (`[TO BE MEASURED]`) | 632T top (D-17) / 430T base; sim: `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| I.7 | Floorplan, horizontal/vertical pitches | **STATIC VERIFIED** | `03_magic/cells/cla4_reg.mag` | Layout hierarchy inspection | `03_magic/cells/cla4_reg.mag` | Cell pitch $79\lambda = 7.11\,\mu\text{m}$; dimensions: `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| I.8 | Complete layout & extracted SPICE netlist | **PENDING EXTRACTION** | `03_magic/cells/cla4_reg.mag` | `magic -dnull -noconsole 03_magic/scripts/run_extract_all.tcl` | `03_magic/extracted/` (`[TO BE MEASURED]`) | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| I.9 | Critical path identification ($t_{pd,\max}$) | **PENDING EXECUTION** | `02_spice/cla/reg_crit_T751.sp`<br>`02_spice/cla/run_cla.py` | `python3 02_spice/cla/run_cla.py ...` | `logs/` (`[TO BE MEASURED]`) | Critical vector $A=15, B=0, C_0: 0\to 1$; $t_{pd,\max}$: `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| I.10 | Maximum clock frequency ($f_{\max}$) | **PENDING EXECUTION** | `02_spice/cla/run_cla.py` | Timing calculation from measured $t_{pd}, t_{su}, t_h, t_{cq}$ | `logs/` (`[TO BE MEASURED]`) | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| I.11 | Power analysis & PDP at $f_{\max}$ | **PENDING EXECUTION** | `02_spice/cla/reg_power_T751.sp` | `ngspice -b ...` | `logs/` (`[TO BE MEASURED]`) | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |

---

### Part II: 8-Bit SIMD-Reconfigurable Adder (30 Marks)

| Item # | Official Requirement | Current Status | Exact Source File | Execution / Verification Command | Result / Log File | Measured Values | Figure / Evidence Placeholder |
|---|---|---|---|---|---|---|---|
| II.1 | 2x CLA4 SIMD Architecture | **STATIC VERIFIED** | `02_spice/integration/simd8.sp`<br>`02_spice/lib/simd.sp` | SPICE hierarchy & transistor count check | `02_spice/lib/simd.sp` | CLA0 + `cgate` + CLA1; 432T (D-17) / 308T (base) | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| II.2 | Carry-Gating Cell Implementation | **STATIC VERIFIED** | `02_spice/gates/cgate.sp` | Netlist & logic audit | `02_spice/gates/cgate.sp` | $Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$, 8T ($\text{INV}+\text{NAND2}+\text{INV}$), stack $\le 2$ | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| II.3 | Simulation of Mode 0 and Mode 1 | **PENDING EXECUTION** | `04_postlayout/run_simd.py` | `python3 04_postlayout/run_simd.py func sch` | `logs/` (`[TO BE MEASURED]`) | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| II.4a | Delay penalty vs. direct CLA8 ($\Delta t_{pd}$) | **PENDING EXECUTION** | `04_postlayout/run_simd.py` | `python3 04_postlayout/run_simd.py tpd sch` | `logs/` (`[TO BE MEASURED]`) | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| II.4b | Power penalty over 10 clock cycles | **PENDING EXECUTION** | `04_postlayout/run_simd.py` | `python3 04_postlayout/run_simd.py power sch ...` | `logs/` (`[TO BE MEASURED]`) | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| II.4c | Energy-Delay Product (EDP) | **PENDING EXECUTION** | `04_postlayout/run_simd.py` | EDP formula: $P_{\text{avg}} \times t_{pd}^2$ | `logs/` (`[TO BE MEASURED]`) | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |

---

### Part III: Verilog & FPGA Implementation (30 Marks)

| Item # | Official Requirement | Current Status | Exact Source File | Execution / Verification Command | Result / Log File | Measured Values | Figure / Evidence Placeholder |
|---|---|---|---|---|---|---|---|
| III.1 | Behavioural & Structural Verilog HDL | **STATIC VERIFIED** | `05_verilog/rtl/*.v`<br>`05_verilog/behavioral/*.v` | Static 1-to-1 RTL-to-SPICE audit | `05_verilog/VERILOG_VERIFICATION.md` | `carry4.v`, `sum.v`, `pg.v`, `gates.v`, `cla4.v`, `simd8.v` aligned 1-to-1 with SPICE | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| III.2 | Exhaustive testbench verification | **PENDING EXECUTION** | `05_verilog/tb/tb_cla4.v`<br>`05_verilog/tb/tb_simd8.v` | `iverilog` + `vvp` | `05_verilog/sim/` (`[TO BE MEASURED]`) | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| III.3 | FPGA synthesis & timing closure | **BLOCKED (Vivado)** | `06_fpga/scripts/build.tcl`<br>`06_fpga/constraints/*.xdc` | `vivado -mode batch -source 06_fpga/scripts/build.tcl` | `06_fpga/FPGA_STATUS.md` | Constraints & `build.tcl` fixed for `xc7s50csga324-1`; Vivado execution blocked | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
| III.4 | Bitstream & hardware oscilloscope validation | **BLOCKED (Hardware)** | Digilent Boolean Board (`XC7S50`) | Vivado Hardware Manager | — | Requires physical Spartan-7 FPGA hardware | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` |
