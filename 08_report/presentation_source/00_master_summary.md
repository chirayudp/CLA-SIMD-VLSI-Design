# Master Project Summary: EC2.201 VLSI Design

**Project Title**: High-Performance Registered 4-Bit Carry Look-Ahead Adder (CLA) and Reconfigurable 8-Bit SIMD Adder in 180nm CMOS  
**Course**: EC2.201 VLSI Design — Monsoon 2026  
**Institution**: International Institute of Information Technology, Hyderabad (IIIT-H)  
**Student**: Chirayu D P  
**Roll Number**: `2025102013`  
**Instructor**: Prof. Abhishek Srivastava (CVEST)  
**Final Submission**: 1 December 2026, 18:00 hrs | Final Viva: 3–4 December 2026  

---

## 1. Executive Summary

This project spans CMOS transistor netlists, physical VLSI standard-cell layouts, structural/behavioral Verilog RTL, and FPGA target scripts for a TSMC 180nm CMOS process ($V_{DD} = 1.8\,\text{V}, \lambda = 0.09\,\mu\text{m}$).

The implementation addresses the three course modules:
1. **Part I: Registered 4-Bit CLA Adder (40 Marks)**:
   - **Logic Family**: Pure Static CMOS.
   - **Stack Height Restriction**: Tallest series stack $\le 2$ transistors across all pull-up and pull-down networks (`inv`, `nand2`, `nor2`, `aoi21`, `oai21`, `aoi22`, `maj`, `cgate`).
   - **Registration**: Master-slave transmission-gate D flip-flops: 9 input registers ($A[3:0], B[3:0], C_0$) and 5 output registers ($S[3:0], C_4$) adhering to Handout Figure 1(i) (632T in active D-17 netlist).
   - **Performance**: Schematic $f_{\max}$ and $T_{\min}$: **[TO BE MEASURED]**; Post-Layout $f_{\max}$ and $T_{\min}$: **[TO BE MEASURED]**.
   - **Verification**: 512-vector exhaustive SPICE testbench (`02_spice/cla/run_cla.py`): **[TO BE MEASURED]**.

2. **Part II: 8-Bit SIMD-Reconfigurable Adder (30 Marks)**:
   - **Architecture**: Two 4-bit CLA instances (`CLA0` and `CLA1`) connected via an 8-transistor carry-gating cell (`cgate`, 432T total vs. 424T direct CLA8 = $+1.89\%$ transistor count).
   - **Carry Gating Equation**:
     $$\mathbf{Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)}$$
   - **Modes of Operation**:
     - **Mode 0 ($\text{SIMD\_MODE} = 0$)**: Unified 8-bit addition ($Cin1 = C4$). Delay penalty and power penalty vs. direct 8-bit baseline: **[TO BE MEASURED]**.
     - **Mode 1 ($\text{SIMD\_MODE} = 1$)**: Dual independent 4-bit parallel additions ($Cin1 = 0$). Delay and dynamic power savings: **[TO BE MEASURED]**.

3. **Part III: Structural & Behavioral Verilog + FPGA Implementation (30 Marks)**:
   - **RTL**: Structural gate-level Verilog code (`05_verilog/rtl/`) matching SPICE subcircuits 1-to-1, plus behavioral models (`05_verilog/behavioral/`).
   - **Verification**: Exhaustive simulation in Icarus Verilog (`cla4`, `cla4_top`, `simd8`, `simd8_top`): **[TO BE MEASURED]**.
   - **FPGA Status**: Synthesis script (`06_fpga/scripts/build.tcl`) and pin constraints (`06_fpga/constraints/*.xdc`) targeting Xilinx Spartan-7 (`xc7s50csga324-1`) are updated and port-matched; Vivado synthesis and physical FPGA hardware testing are **BLOCKED** pending Vivado and lab hardware access.

4. **Physical Design (MAGIC)**:
   - **Technology**: SCMOS Deep Submicron (`SCN6M_DEEP.09.tech27`).
   - **Pitch & Floorplan**: Uniform leaf standard-cell height of $79\lambda = 7.11\,\mu\text{m}$ with continuous $V_{DD}$ (top) and $GND$ (bottom) rails.
   - **Design Rules & LVS**: Live DRC, fresh extraction, and NetGen LVS across all 20 cells: **[TO BE MEASURED]**.

---

## 2. Key Architecture Decisions

1. **Transmit ($t_i = a_i + b_i$) vs. Propagate ($p_i = a_i \oplus b_i$) in Carries**:
   $g_i + p_i \cdot c_i \equiv g_i + t_i \cdot c_i$. Computing $t_i$ uses a 4T NOR2 + 2T INV rather than a 10T XOR2 gate in the carry-lookahead path.
2. **2-Bit Prefix Grouping for Stack $\le 2$**:
   Carries $c_2, c_3, c_4$ are factored using 2-bit group terms ($G_{21}, T_{21}, G_{32}, T_{32}$), avoiding 3-input and 4-input series stacks and decomposing into standard AOI21, OAI21, and MAJ gates.
3. **Static CMOS vs. Transmission-Gate XOR**:
   Static CMOS XOR (`xor2.sp`, $\text{NOR2} + \text{AOI21}$, 10T) vs. Transmission-Gate XOR (`xor2_tg.sp`, 8T) are compared in `02_spice/testbenches/tb_xor_comp.sp`; measured delay/power comparison: **[TO BE MEASURED]**.
4. **NOR2 Input Arc Asymmetry**:
   Input B (adjacent to output) vs. Input A (VDD-side PMOS) asymmetry due to intermediate node precharging; measured delay difference: **[TO BE MEASURED]**.
