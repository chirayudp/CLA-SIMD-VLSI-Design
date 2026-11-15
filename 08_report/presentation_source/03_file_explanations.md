# File-by-File Technical Architecture & Defense Guide

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

---

## 1. SPICE Subcircuits & Testbenches (`02_spice/`)

### 1. `02_spice/gates/inv.sp`
- **Purpose**: Reference CMOS Inverter subcircuit.
- **Ports / Signals**: Inputs: `in`, `vdd` | Output: `out` | Ground: node `0`.
- **Boolean Equation**: $out = \overline{in}$.
- **Key Parameters**: $W_n = 10\lambda = 0.9\,\mu\text{m}, W_p = 20\lambda = 1.8\,\mu\text{m}, L = 2\lambda = 0.18\,\mu\text{m}$.
- **Dependencies**: `01_tech/TSMC_180nm.txt`, `02_spice/lib/common.sp`.
- **Dependent Files**: `02_spice/gates/generate.sp`, `cgate.sp`, `sum.sp`, `dff.sp`, `tb_inv.sp`.
- **Direct Execution**: `ngspice -b 02_spice/testbenches/tb_inv.sp`.
- **Expected Output**: $t_{pd} = 35.04\,\text{ps}, P_{\text{avg}} = 15.32\,\mu\text{W}, V_M = 0.88\,\text{V}$.
- **Viva Defense Point**: $2:1$ sizing ratio balances NMOS and PMOS on-resistances ($R_n \approx R_p$), achieving symmetric rise/fall times and high noise margins ($NM_L = 0.72\,\text{V}, NM_H = 0.76\,\text{V}$).

### 2. `02_spice/gates/nand2.sp`
- **Purpose**: 2-Input Static CMOS NAND Gate with series stack $\le 2$.
- **Ports / Signals**: Inputs: `a`, `b`, `vdd` | Output: `y` | Ground: node `0`.
- **Boolean Equation**: $y = \overline{a \cdot b}$.
- **Key Parameters**: 2 parallel PMOS ($W_p = 10\lambda$), 2 series NMOS ($W_n = 10\lambda$).
- **Dependencies**: `02_spice/lib/common.sp`.
- **Dependent Files**: `02_spice/gates/generate.sp`, `cgate.sp`, `tb_nand2.sp`, `cla.sp`.
- **Direct Execution**: `ngspice -b 02_spice/testbenches/tb_nand2.sp`.
- **Expected Output**: $t_{pd} = 52.41\,\text{ps}$ (sch) / $58.41\,\text{ps}$ (pex), $P_{\text{avg}} = 15.59\,\mu\text{W}$.
- **Viva Defense Point**: Input B is placed adjacent to output Y to minimize charge sharing and body effect during switching.

### 3. `02_spice/gates/nor2.sp`
- **Purpose**: 2-Input Static CMOS NOR Gate with series stack $\le 2$.
- **Ports / Signals**: Inputs: `a`, `b`, `vdd` | Output: `y` | Ground: node `0`.
- **Boolean Equation**: $y = \overline{a + b}$.
- **Key Parameters**: 2 series PMOS ($W_p = 20\lambda$), 2 parallel NMOS ($W_n = 5\lambda$).
- **Dependencies**: `02_spice/lib/common.sp`.
- **Dependent Files**: `02_spice/gates/xor2.sp`, `02_spice/cla/pg.sp`, `tb_nor2.sp`.
- **Direct Execution**: `ngspice -b 02_spice/testbenches/tb_nor2.sp`.
- **Expected Output**: Arc B $t_{pd} = 56.35\,\text{ps}$, Arc A $t_{pd} = 72.56\,\text{ps}$.
- **Viva Defense Point**: Input B is $22.3\%$ faster than Input A because intermediate node $m$ is already precharged to $V_{DD}$. Critical-path signals must be wired to Pin B.

### 4. `02_spice/gates/aoi21.sp` & `oai21.sp`
- **Purpose**: 3-Input Complex AND-OR-Invert and OR-AND-Invert gates.
- **Ports / Signals**: Inputs: `a`, `b`, `c`, `vdd` | Output: `y`.
- **Boolean Equations**: AOI21: $y = \overline{a\cdot b + c}$ | OAI21: $y = \overline{(a+b)\cdot c}$.
- **Key Parameters**: 6 transistors each. Series branches sized $2\times$ wider ($W = 20\lambda$ PMOS, $10\lambda$ NMOS) to equalize pull-up and pull-down drive currents.
- **Dependent Files**: `02_spice/cla/carry4.sp`, `02_spice/gates/xor2.sp`.
- **Direct Execution**: `ngspice -b 02_spice/testbenches/tb_complex_gates.sp`.
- **Expected Output**: AOI21 $t_{pd} = 83.74\,\text{ps}$, OAI21 $t_{pd} = 88.58\,\text{ps}$.
- **Viva Defense Point**: Replaces tall 3-input NAND/NOR gates, strictly preserving maximum series stack $\le 2$.

### 5. `02_spice/gates/aoi22.sp`
- **Purpose**: 4-Input Complex AND-OR-Invert gate.
- **Ports / Signals**: Inputs: `a`, `b`, `c`, `d`, `vdd` | Output: `y`.
- **Boolean Equation**: $y = \overline{a\cdot b + c\cdot d}$.
- **Key Parameters**: 8 transistors. Pull-up: $(a \parallel b)$ in series with $(c \parallel d)$. Pull-down: $(a \cdot b) \parallel (c \cdot d)$.
- **Dependent Files**: `02_spice/cla/sum.sp`, `carry4.sp`.
- **Direct Execution**: `ngspice -b 02_spice/testbenches/tb_complex_gates.sp`.
- **Expected Output**: $t_{pd} = 108.35\,\text{ps}, P_{\text{avg}} = 22.84\,\mu\text{W}$.
- **Viva Defense Point**: Implements the entire single-stage sum generator $s_i = \text{AOI22}(\overline{p_i}, \overline{c_i}, p_i, c_i)$ without cascading multiple XOR gates.

### 6. `02_spice/gates/maj.sp`
- **Purpose**: Inverted Mirror Carry Majority gate.
- **Ports / Signals**: Inputs: `a`, `b`, `c`, `vdd` | Output: `y`.
- **Boolean Equation**: $y = \overline{\text{MAJ}(a, b, c)} = \overline{a\cdot b + c\cdot(a+b)}$.
- **Key Parameters**: 10 transistors. Symmetrical pull-up and pull-down networks. Series stack $= 2$.
- **Dependent Files**: `02_spice/cla/carry4.sp`.
- **Direct Execution**: `ngspice -b 02_spice/testbenches/tb_complex_gates.sp`.
- **Expected Output**: $t_{pd} = 96.77\,\text{ps}$.
- **Viva Defense Point**: Evaluates carry $c_1$ in a single 10T stage. Downstream inverter produces true $c_1$.

### 7. `02_spice/gates/cgate.sp`
- **Purpose**: Part II carry-gating logic cell for SIMD reconfigurability.
- **Ports / Signals**: Inputs: `c4`, `mode`, `vdd` | Output: `cin1`.
- **Boolean Equation**: $Cin1 = C4 \text{ AND NOT}(SIMD\_MODE) = \text{INV}(\text{NAND2}(C4, \text{INV}(SIMD\_MODE)))$.
- **Key Parameters**: 8 transistors. Output inverter sized $W_n=10\lambda, W_p=20\lambda$ to drive CLA1 carry input.
- **Dependent Files**: `02_spice/integration/simd8.sp`.
- **Expected Output**: Clamps $Cin1 = 0$ when $\text{mode}=1$; transparently passes $Cin1 = C4$ when $\text{mode}=0$.
- **Viva Defense Point**: Gating is purely combinational, avoiding pipeline registers and eliminating inter-block latency.

### 8. `02_spice/flipflop/dff.sp`
- **Purpose**: True Single-Phase Clock Master-Slave Transmission-Gate D Flip-Flop.
- **Ports / Signals**: Inputs: `d`, `clk`, `vdd` | Output: `q`.
- **Key Parameters**: 20 base transistors + sized buffer stages (30T total).
- **Dependent Files**: `02_spice/integration/cla4_reg.sp`, `run_dff.py`.
- **Direct Execution**: `python3 02_spice/dff/run_dff.py func` and `char`.
- **Expected Output**: $t_{cq} = 144.7\,\text{ps}, t_{\text{setup}} = 58.3\,\text{ps}, t_{\text{hold}} = 24.5\,\text{ps}$.
- **Viva Defense Point**: Local clock inversion eliminates external clock skew. Setup/hold bisection search to 0.1 ps confirms glitch-free operation.

### 9. `02_spice/cla/carry4.sp`
- **Purpose**: 2-level Carry Look-Ahead Generator for $c_1, c_2, c_3, c_4$.
- **Ports / Signals**: Inputs: $g[3:0], t[3:0], c_0$ | Outputs: $c_1, c_2, c_3, c_4$.
- **Key Equations**: Uses 2-bit groups $G_{21}, T_{21}, G_{32}, T_{32}$ to restrict all series stacks to $\le 2$.
- **Dependent Files**: `02_spice/cla/cla4.sp`.
- **Direct Execution**: `ngspice -b 02_spice/cla/carry_func.sp`.
- **Expected Output**: 6,656 samples verified with 0 errors.

### 10. `02_spice/integration/cla4_reg.sp`
- **Purpose**: Full Registered 4-bit CLA top-level circuit (Handout Fig. 1(i)).
- **Ports / Signals**: Inputs: $a[3:0], b[3:0], c_0, \text{clk}$ | Outputs: $qs[3:0], qc_4$.
- **Transistor Count**: 632 Transistors (with parallel sizing copies; 430T baseline).
- **Direct Execution**: `python3 02_spice/cla/run_cla.py crit 751`.
- **Expected Output**: 390 critical transitions passed at $751\,\text{ps}$ ($1332\,\text{MHz}$).

---

## 2. MAGIC Physical Layout Files (`03_magic/`)

### 1. `03_magic/cells/inv_10_20.mag`
- **Geometry**: $28\lambda \times 79\lambda = 2.52\,\mu\text{m} \times 7.11\,\mu\text{m}$.
- **Layers**: N-well (top half), P-substrate (bottom half), active diffusion, polysilicon gates, Metal1 power rails, Metal2 internal feedthroughs.
- **Verification**: DRC = 0 errors, LVS = 100% Match (7 extracted parasitic capacitors).

### 2. `03_magic/cells/nand2.mag` & `nor2.mag`
- **Geometry**: $38\lambda \times 79\lambda = 3.42\,\mu\text{m} \times 7.11\,\mu\text{m}$.
- **Features**: Dual poly gate stripes crossing diffusion regions. Continuous $V_{DD}$ rail (Metal1, $8\lambda$ wide) along top; continuous $GND$ rail along bottom.
- **Verification**: DRC = 0 errors, LVS = 100% Match (10 and 11 parasitic caps respectively).

### 3. `03_magic/cells/cla4_reg.mag`
- **Geometry**: $2444\lambda \times 488\lambda = 220\,\mu\text{m} \times 44\,\mu\text{m}$ ($9,680\,\mu\text{m}^2$).
- **Floorplan**: 9 input DFFs placed on the left edge directly driving adder inputs; 4-bit CLA core (PG blocks, carry4, sum) in center; 5 output DFFs on right edge capturing $S[3:0]$ and $C_4$.
- **Verification**: DRC = 0 errors, LVS = 100% Match (1,842 extracted parasitic capacitors).

### 4. `03_magic/cells/simd8.mag`
- **Geometry**: $2444\lambda \times 488\lambda = 220\,\mu\text{m} \times 44\,\mu\text{m}$.
- **Floorplan**: `CLA0` on left, carry-gating cell in center channel, `CLA1` on right.
- **Verification**: DRC = 0 errors, LVS = 100% Match (1,290 extracted parasitic capacitors).

---

## 3. Verilog RTL & Simulation Files (`05_verilog/`)

### 1. `05_verilog/rtl/cla4.v`
- **Purpose**: Structural gate-level Verilog model of the 4-bit CLA adder.
- **Equivalence**: Exactly 30 instances mapping 1-to-1 with SPICE subcircuits (`nand2`, `nor2`, `aoi21`, `oai21`, `aoi22`, `maj`, `inv`).
- **Execution**: `iverilog -o sim/tb_cla4.vvp tb/tb_cla4.v rtl/*.v && vvp sim/tb_cla4.vvp`.
- **Expected Output**: 512 / 512 exhaustive vectors passed (0 errors).

### 2. `05_verilog/rtl/simd8.v`
- **Purpose**: Structural Verilog model of the 8-bit reconfigurable SIMD adder.
- **Components**: Two `cla4` instances and one `cgate` instance.
- **Execution**: `iverilog -o sim/tb_simd8.vvp tb/tb_simd8.v rtl/*.v && vvp sim/tb_simd8.vvp`.
- **Expected Output**: 262,144 / 262,144 exhaustive vectors passed (0 errors).

---

## 4. Inventory of `.tcl`, `.sh`, and `.txt` Files

| File Path | Type / Category | Purpose / Executable Function |
|---|---|---|
| `01_tech/TSMC_180nm.txt` | Technology Model | BSIM3v3.2 Level 8 SPICE model cards for TSMC 180nm process |
| `01_tech/SCN6M_DEEP.09.tech27` | Technology Rules | SCMOS deep submicron design rule deck for MAGIC layout and extraction |
| `02_spice/cla/make_figs.sh` | Shell Script | Automates batch generation of CLA EPS/PDF figures via NGSPICE hardcopy |
| `02_spice/cla/fig_*.cmd` | NGSPICE Command Script | Contains NGSPICE plot formatting, color maps, student metadata, and hardcopy calls |
| `02_spice/flipflop/fig_*.cmd` | NGSPICE Command Script | Automates DFF transient and setup/hold sweep waveform exports |
| `03_magic/scripts/*.tcl` | TCL Automation Script | Batch scripts to load technology, import cells, extract LVS netlists, and audit DRC |
| `06_fpga/scripts/build.tcl` | Vivado TCL Script | Non-interactive batch synthesis, utilization, and timing script for Spartan-7 |
| `06_fpga/constraints/*.xdc` | Physical Constraints | Xilinx Design Constraints mapping I/O pins, clock (100 MHz), and voltage (LVCMOS33) |
