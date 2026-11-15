# Quick Presentation & Live Demo Cheat Sheet
**Student**: Chirayu D P  
**Roll Number**: 2025102013  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  
**Slide Deck**: `08_report/mid_evaluation_presentation.pptx`

---

## 1. 10-Minute Presentation Timeline

```
+-----------------------------------------------------------------------------------------------+
| TIME        | SLIDE IN PPTX       | LIVE TERMINAL COMMAND            | WHAT TO SAY / HIGHLIGHT|
+-------------+---------------------+----------------------------------+------------------------+
| 0:00 - 1:30 | Slide 1: Overview   | None (keep slides full screen)   | "Registered 4-bit CLA  |
|             | Status Table        |                                  | in 180nm CMOS, stack<=2|
|             |                     |                                  | and 8-bit SIMD adder"  |
+-------------+---------------------+----------------------------------+------------------------+
| 1:30 - 3:00 | Slide 2 & 3:        | None                             | "ti saves 6T vs pi.    |
|             | Equations & SIMD    |                                  | Cin1 = C4 AND NOT(SIMD_MODE)      |
|             | Carry Gating        |                                  | isolates upper half"   |
+-------------+---------------------+----------------------------------+------------------------+
| 3:00 - 4:30 | Slide 8:            | python3 02_spice/dff/run_dff.py  | "0 errors, glitch free.|
|             | DFF Bisection       | func                             | 0.1 ps bisection:      |
|             | Timing              | python3 02_spice/dff/run_dff.py  | setup 58ps, hold 24ps, |
|             |                     | char                             | tcq 141ps"             |
+-------------+---------------------+----------------------------------+------------------------+
| 4:30 - 6:00 | Slide 11:           | python3 02_spice/cla/run_cla.py  | "Simulating at 751 ps  |
|             | Critical Path &     | func 751                         | (1.332 GHz).           |
|             | Max Frequency       | python3 02_spice/cla/run_cla.py  | 390 transitions tested |
|             |                     | crit 751                         | Worst clk-out: 696 ps" |
+-------------+---------------------+----------------------------------+------------------------+
| 6:00 - 7:30 | Slide 10:           | cd 03_magic/cells &&             | In Magic console:      |
|             | MAGIC Layout &      | magic -T ../../01_tech/          | expand                 |
|             | Standard Cell Pitch | SCN6M_DEEP.09.tech27 cla4_reg    | drc count total        |
|             |                     |                                  | Returns 0 errors!      |
+-------------+---------------------+----------------------------------+------------------------+
| 7:30 - 8:45 | Slide 13:           | cd ../.. &&                      | "Mode 0 delay penalty: |
|             | PPA & SIMD Mode 0/1 | python3 04_postlayout/           | +2.6%, power +1.3%.    |
|             | Overhead            | run_simd.py func sch             | Mode 1 saves -12.3%    |
|             |                     |                                  | power"                 |
+-------------+---------------------+----------------------------------+------------------------+
| 8:45 - 10:00| Slide 14:           | None                             | "FPGA lab synthesis,   |
|             | Roadmap to Final    |                                  | PVT corner checks,     |
|             | Submission          |                                  | final report on Dec 1" |
+-----------------------------------------------------------------------------------------------+
```

---

## 2. Terminal Commands Quick Copy-Paste

Open a terminal in `/home/chirayudp/designs/cla_simd_project`:

```bash
# Set OpenMP threads
export OMP_NUM_THREADS=1

# Step 1: DFF Live Test
python3 02_spice/dff/run_dff.py func
python3 02_spice/dff/run_dff.py char

# Step 2: CLA4 Registered Test at 751 ps (1.332 GHz)
python3 02_spice/cla/run_cla.py func 751
python3 02_spice/cla/run_cla.py crit 751

# Step 3: SIMD8 Mode 0 & Mode 1 Test
python3 04_postlayout/run_simd.py func sch

# Step 4: Open Magic Layout (Show DRC = 0)
cd 03_magic/cells
magic -T ../../01_tech/SCN6M_DEEP.09.tech27 cla4_reg
# In Magic console, type:
#   expand
#   drc check
#   drc count total
```

---

## 3. High-Priority Numbers to Quote

- **Schematic $f_{\max}$**: $1332\,\text{MHz}$ ($T_{\min} = 751\,\text{ps}$)
- **Post-Layout $f_{\max}$**: $1017\,\text{MHz}$ ($T_{\min} = 983\,\text{ps}$)
- **Combinational Path Delay ($t_{pd}$)**: $555.2\,\text{ps}$ (vector $A=15, B=0, C_0: 0\to 1$)
- **Clock-to-Q ($t_{cq}$)**: $141.2\,\text{ps}$ (rise) / $124.7\,\text{ps}$ (fall)
- **Setup Time ($t_{\text{setup}}$)**: $58.3\,\text{ps}$
- **Hold Time ($t_{\text{hold}}$)**: $24.5\,\text{ps}$
- **Earliest Output Change**: $212.0\,\text{ps}$ ($> t_{\text{hold}}$, zero hold race)
- **SIMD Mode 0 Delay Penalty**: $+2.8\%$ schematic / $+2.6\%$ layout
- **SIMD Mode 1 Power Savings**: $-12.3\%$
- **Cell Pitch**: $79\lambda = 7.11\,\mu\text{m}$, uniform across all cells
- **Registered CLA4 Chip Area**: $220\,\mu\text{m} \times 44\,\mu\text{m}$ ($9,680\,\mu\text{m}^2$)
