# Experimental Results Database

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

All reference-derived measurement values have been removed and marked `[TO BE MEASURED]` pending live execution of NGSPICE, MAGIC, NetGen, and Icarus Verilog in the clean project workspace.

---

## 1. Primitive Gate Dynamic Characterization

- **Simulation Conditions**: TSMC 180nm CMOS model (`01_tech/TSMC_180nm.txt`, BSIM3v3.2 Level 8), $V_{DD} = 1.8\,\text{V}$, $T = 27^\circ\text{C}$, FO1 load.

| Gate Name | Subcircuit File | Transistor Count | Stack Depth | $t_{phl}$ (ps) | $t_{plh}$ (ps) | $t_{pd,\text{avg}}$ (ps) | $P_{\text{avg}}$ ($\mu\text{W}$) | Log Reference |
|---|---|---|---|---|---|---|---|---|
| **`inv`** (Schematic) | `02_spice/gates/inv.sp` | 2T | 1 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) |
| **`nand2`** (Schematic) | `02_spice/gates/nand2.sp` | 4T | 2 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) |
| **`nor2`** (Arc B & Arc A) | `02_spice/gates/nor2.sp` | 4T | 2 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) |
| **`aoi21`** | `02_spice/gates/aoi21.sp` | 6T | 2 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) |
| **`oai21`** | `02_spice/gates/oai21.sp` | 6T | 2 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) |
| **`aoi22`** | `02_spice/gates/aoi22.sp` | 8T | 2 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) |
| **`maj`** | `02_spice/gates/maj.sp` | 10T | 2 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) |
| **`cgate`** | `02_spice/gates/cgate.sp` | 8T | 2 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) |
| **`xor2`** (Static) | `02_spice/gates/xor2.sp` | 10T | 2 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) |
| **`xor2_tg`** (TG) | `02_spice/alternatives/xor2_tg.sp` | 8T | 1 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) |

---

## 2. D Flip-Flop Characterization (`dff.sp`)

- **Topology**: Master-Slave CMOS Transmission-Gate DFF (30T in active D-17 netlist; 20T in base v1).
- **Search Method**: Automated binary bisection search (`02_spice/flipflop/run_dff.py`) at $+10\%~t_{cq}$ degradation threshold.

| Parameter | Symbol | Schematic Value | Post-Layout Value | Log Reference | Notes |
|---|---|---|---|---|---|
| **Clock-to-Q Delay (Rising Q)** | $t_{cq,r}$ | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) | 50% $V_{DD}$ rising clk to rising Q |
| **Clock-to-Q Delay (Falling Q)** | $t_{cq,f}$ | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) | 50% $V_{DD}$ rising clk to falling Q |
| **Setup Time** | $t_{\text{setup}}$ | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) | $+10\%~t_{cq}$ threshold |
| **Hold Time** | $t_{\text{hold}}$ | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `logs/` (`[TO BE MEASURED]`) | $+10\%~t_{cq}$ threshold |
| **Functional Verification** | — | `[TO BE MEASURED]` | — | `logs/` (`[TO BE MEASURED]`) | Glitch-free state verification |

---

## 3. Registered 4-Bit CLA Adder Performance (`cla4_reg.sp`, Handout Fig. 1(i))

- **Composition**: 9 input DFFs, 4-bit CLA combinational core, 5 output DFFs (632T in active D-17 netlist / 430T base).

| Metric | Symbol | Schematic Value | Post-Layout (PEX) | Verification Standard |
|---|---|---|---|---|
| **Critical Combinational Delay** | $t_{pd,\max}$ | `[TO BE MEASURED]` | `[TO BE MEASURED]` | Transition $A=15, B=0, C_0: 0\to 1$ ($C_0 \to S_3$) |
| **Total Clock-to-Output Delay** | $t_{cq} + t_{pd}$ | `[TO BE MEASURED]` | `[TO BE MEASURED]` | Register-to-combinational output |
| **Earliest Output Change** | $t_{\text{earliest}}$ | `[TO BE MEASURED]` | `[TO BE MEASURED]` | Hold-race safety vs $t_{\text{hold}}$ |
| **Minimum Clock Period** | $T_{\min}$ | `[TO BE MEASURED]` | `[TO BE MEASURED]` | Synchronous register-to-register limit |
| **Maximum Frequency ($f_{\max,\text{sync}}$)** | $1/T_{\min}$ | `[TO BE MEASURED]` | `[TO BE MEASURED]` | Synchronous frequency |
| **Max Frequency (Handout Eq. 10)** | $\frac{1}{t_{pd}+t_{su}+t_h}$ | `[TO BE MEASURED]` | `[TO BE MEASURED]` | Handout Question 10 formula |
| **Average Power @ $f_{\max}$** | $P_{\text{avg}}$ | `[TO BE MEASURED]` | `[TO BE MEASURED]` | Steady-state cycle average |
| **Power-Delay Product @ $f_{\max}$** | PDP | `[TO BE MEASURED]` | `[TO BE MEASURED]` | $\text{PDP} = P_{\text{avg}} \times t_{pd,\max}$ |

---

## 4. Part II: 8-Bit SIMD-Reconfigurable vs. Baseline Direct 8-Bit CLA

| Performance Metric | Baseline Direct CLA8 (`cla8`) | Reconfigurable SIMD8 (`simd8`) Mode 0 | Reconfigurable SIMD8 (`simd8`) Mode 1 | Overhead / Penalty |
|---|---|---|---|---|
| **Transistor Count (active D-17)** | 424 Transistors | 432 Transistors | 432 Transistors | **$+8\text{T}$ ($+1.89\%$)** |
| **Worst-Case Propagation Delay (sch)** | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| **Handout Arc II.4a Delay ($C_{in0}\to S_7$, sch)** | `[TO BE MEASURED]` | `[TO BE MEASURED]` | — (halves isolated) | `[TO BE MEASURED]` |
| **Handout Arc II.4a Delay (pex)** | `[TO BE MEASURED]` | `[TO BE MEASURED]` | — (halves isolated) | `[TO BE MEASURED]` |
| **Average Dynamic Power ($P_{\text{avg}}$, sch)** | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| **Energy-Delay Product (EDP)** | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| **DRC / LVS Status** | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |

---

## 5. Physical Layout Device & Extraction Summary (`03_magic/cells/`)

| Layout Cell Name | Total Devices (SPICE Ref) | Cell Height ($\lambda$) | Extracted Parasitic Caps | DRC Violations | LVS Verdict |
|---|---|---|---|---|---|
| `inv_10_20` | 2T | 79 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| `nand2` | 4T | 79 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| `nor2` | 4T | 79 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| `aoi21` | 6T | 79 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| `oai21` | 6T | 79 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| `aoi22` | 8T | 79 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| `maj` | 10T | 79 | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| `cgate` | 8T | — | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| `dff` | 30T (D-17) | — | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| `carry4` | 96T (D-17) | — | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| `cla4_reg` | 632T (D-17) | — | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| `simd8` | 432T (D-17) | — | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
| `cla8` | 424T (D-17) | — | `[TO BE MEASURED]` | `[TO BE MEASURED]` | `[TO BE MEASURED]` |
