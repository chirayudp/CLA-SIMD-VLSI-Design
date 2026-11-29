# File-by-File Technical Architecture & Defense Guide

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

---

## 1. SPICE Subcircuits & Testbenches (`02_spice/`)

### 1. `02_spice/gates/inv.sp`
- **Purpose**: Reference CMOS Inverter subcircuit (2T, stack 1).
- **Boolean Equation**: $Y = \overline{A}$.
- **Key Parameters**: $W_n = 10\lambda = 0.9\,\mu\text{m}, W_p = 20\lambda = 1.8\,\mu\text{m}, L = 2\lambda = 0.18\,\mu\text{m}$.
- **Direct Execution**: `ngspice -b 02_spice/testbenches/tb_inv.sp`.
- **Measured Output**: **[TO BE MEASURED]**.
- **Viva Defense Point**: $2:1$ sizing ratio compensates for lower hole mobility relative to electron mobility, balancing rise and fall transitions.

### 2. `02_spice/gates/nand2.sp`
- **Purpose**: 2-Input Static CMOS NAND Gate with series stack $\le 2$ (4T).
- **Boolean Equation**: $Y = \overline{A \cdot B}$.
- **Key Parameters**: 2 parallel PMOS, 2 series NMOS.
- **Direct Execution**: `ngspice -b 02_spice/testbenches/tb_nand2.sp`.
- **Measured Output**: **[TO BE MEASURED]**.

### 3. `02_spice/gates/nor2.sp`
- **Purpose**: 2-Input Static CMOS NOR Gate with series stack $\le 2$ (4T).
- **Boolean Equation**: $Y = \overline{A + B}$.
- **Key Parameters**: 2 series PMOS, 2 parallel NMOS.
- **Direct Execution**: `ngspice -b 02_spice/testbenches/tb_nor2.sp`.
- **Measured Output**: **[TO BE MEASURED]** (Arc B vs. Arc A delay asymmetry).
- **Viva Defense Point**: Input B controls the output-side PMOS while Input A controls the VDD-side PMOS; when A is already high, the internal diffusion node is precharged to $V_{DD}$.

### 4. `02_spice/gates/aoi21.sp` & `oai21.sp`
- **Purpose**: 3-Input Complex AND-OR-Invert and OR-AND-Invert gates (6T each, stack 2).
- **Boolean Equations**: AOI21: $Y = \overline{A\cdot B + C}$ | OAI21: $Y = \overline{(A+B)\cdot C}$.
- **Direct Execution**: `ngspice -b 02_spice/testbenches/tb_complex_gates.sp`.
- **Measured Output**: **[TO BE MEASURED]**.
- **Viva Defense Point**: Replaces 3-input series stacks while strictly preserving maximum series stack $\le 2$.

### 5. `02_spice/gates/aoi22.sp`
- **Purpose**: 4-Input Complex AND-OR-Invert gate (8T, stack 2).
- **Boolean Equation**: $Y = \overline{A\cdot B + C\cdot D}$.
- **Direct Execution**: `ngspice -b 02_spice/testbenches/tb_complex_gates.sp`.
- **Measured Output**: **[TO BE MEASURED]**.
- **Viva Defense Point**: Implements the sum generator $s_i = \text{AOI22}(\overline{p_i}, \overline{c_i}, p_i, c_i)$ in a single complex stage.

### 6. `02_spice/gates/maj.sp`
- **Purpose**: Inverted Mirror Carry Majority gate (10T, stack 2).
- **Boolean Equation**: $Y = \overline{\text{MAJ}(A, B, C)} = \overline{A\cdot B + C\cdot(A+B)}$.
- **Direct Execution**: `ngspice -b 02_spice/testbenches/tb_complex_gates.sp`.
- **Measured Output**: **[TO BE MEASURED]**.

### 7. `02_spice/gates/cgate.sp`
- **Purpose**: Part II carry-gating logic cell for SIMD reconfigurability (8T, stack 2).
- **Boolean Equation**: $Cin1 = C4 \text{ AND NOT}(SIMD\_MODE) = \text{INV}(\text{NAND2}(C4, \text{INV}(SIMD\_MODE)))$.
- **Dependent Files**: `02_spice/integration/simd8.sp`.
- **Measured Delay**: **[TO BE MEASURED]**.

### 8. `02_spice/flipflop/dff.sp`
- **Purpose**: Positive-edge Master-Slave Transmission-Gate D Flip-Flop (30T in active D-17 netlist; 20T base).
- **Direct Execution**: `python3 02_spice/flipflop/run_dff.py func`, `tcq`, `setup`, `hold`.
- **Measured Output**: $t_{cq}, t_{\text{setup}}, t_{\text{hold}}$: **[TO BE MEASURED]**.

### 9. `02_spice/cla/carry4.sp`
- **Purpose**: 2-level Carry Look-Ahead Generator for $c_1, c_2, c_3, c_4$ (96T D-17 / 58T base, stack $\le 2$).
- **Key Equations**: Uses 2-bit groups $G_{21}, T_{21}, G_{32}, T_{32}$ to restrict all series stacks to $\le 2$.

### 10. `02_spice/integration/cla4_reg.sp`
- **Purpose**: Full Registered 4-bit CLA top-level circuit (Handout Fig. 1(i)).
- **Transistor Count**: 632 Transistors (active D-17 netlist) / 430T baseline.
- **Direct Execution**: `python3 02_spice/cla/run_cla.py func 1000`.
- **Measured Output**: **[TO BE MEASURED]**.

---

## 2. MAGIC Physical Layout Files (`03_magic/`)

- **Leaf Cells** (`inv_5_10`, `inv_10_20`, `nand2`, `nor2`, `aoi21`, `oai21`, `aoi22`, `maj`, `tg_5_10`, `tg_10_20`): Verified at uniform $79\lambda$ pitch (`tech scmos`).
- **Hierarchical Cells** (`cgate`, `pg`, `pg0`, `sum`, `carry4`, `dff`, `cla4`, `cla4_reg`, `cla8`, `simd8`): Present in `03_magic/cells/*.mag`.
- **DRC, Extraction & NetGen LVS**: **[TO BE MEASURED]** (batch scripts prepared in `03_magic/scripts/run_drc_all.tcl` and `03_magic/scripts/run_extract_all.tcl`).

---

## 3. Verilog RTL & Simulation Files (`05_verilog/`)

### 1. `05_verilog/rtl/cla4.v`
- **Purpose**: Structural gate-level Verilog model of the 4-bit CLA adder matching `02_spice/cla/cla4.sp` instance-for-instance (`pg0`, `3x pg`, `carry4`, `sum4`).
- **Execution**: `iverilog -o 05_verilog/sim/tb_cla4.vvp 05_verilog/rtl/gates.v 05_verilog/rtl/pg.v 05_verilog/rtl/carry4.v 05_verilog/rtl/sum.v 05_verilog/rtl/cla4.v 05_verilog/tb/tb_cla4.v && vvp 05_verilog/sim/tb_cla4.vvp`.
- **Measured Output**: **[TO BE MEASURED]**.

### 2. `05_verilog/rtl/simd8.v`
- **Purpose**: Structural Verilog model of the 8-bit reconfigurable SIMD adder (`2x cla4` + `cgate` matching `02_spice/integration/simd8.sp`).
- **Execution**: `iverilog -o 05_verilog/sim/tb_simd8.vvp ... && vvp 05_verilog/sim/tb_simd8.vvp`.
- **Measured Output**: **[TO BE MEASURED]**.

---

## 4. Inventory of Technology, Scripts, and Constraints

| File Path | Type / Category | Purpose |
|---|---|---|
| `01_tech/TSMC_180nm.txt` | Technology Model | BSIM3v3.2 Level 8 SPICE model cards for TSMC 180nm |
| `01_tech/SCN6M_DEEP.09.tech27` | Technology Rules | SCMOS deep submicron design rule deck for MAGIC |
| `03_magic/scripts/*.tcl` | TCL Scripts | Batch scripts for DRC and extraction (`run_drc_all.tcl`, `run_extract_all.tcl`) |
| `06_fpga/scripts/build.tcl` | Vivado TCL Script | Batch synthesis script for Spartan-7 `xc7s50csga324-1` (blocked without Vivado) |
| `06_fpga/constraints/*.xdc` | Physical Constraints | Port-matched XDC constraints for `cla4_top` and `simd8_top` |
