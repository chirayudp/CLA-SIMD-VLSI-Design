# Master Project Summary: EC2.201 VLSI Design Mid-Evaluation

**Project Title**: High-Performance Registered 4-Bit Carry Look-Ahead Adder (CLA) and Reconfigurable 8-Bit SIMD Adder in 180nm CMOS  
**Course**: EC2.201 VLSI Design — Monsoon 2026  
**Institution**: International Institute of Information Technology, Hyderabad (IIIT-H)  
**Student**: Chirayu D P  
**Roll Number**: `2025102013`  
**Instructor**: Prof. Abhishek Srivastava (CVEST)  
**Evaluation Milestone**: Mid-Evaluation (14–16 November 2026)  
**Final Submission**: 1 December 2026, 18:00 hrs | Final Viva: 3–4 December 2026  

---

## 1. Executive Summary

This project delivers an end-to-end silicon implementation and verification journey spanning CMOS transistor netlists, physical VLSI standard-cell layouts, structural Verilog RTL, and FPGA synthesis targeting a TSMC 180nm CMOS process ($V_{DD} = 1.8\,\text{V}, \lambda = 0.09\,\mu\text{m}$).

The implementation strictly satisfies the course constraints:
1. **Part I: Registered 4-Bit CLA Adder (40 Marks)**:
   - **Logic Family**: Pure Static CMOS.
   - **Stack Height Restriction**: Tallest series stack $\le 2$ transistors across all pull-up and pull-down networks (INV, NAND2, NOR2, AOI21, OAI21, AOI22, Mirror Carry Gate).
   - **Registration**: True Single-Phase Clock (TSPC) Master-Slave Transmission-Gate D flip-flops: 9 input registers ($A[3:0], B[3:0], C_0$) and 5 output registers ($S[3:0], C_4$) adhering to Handout Figure 1(i).
   - **Sizing & Optimization**: Critical path gates sized via parallel copies ($k=2, k=3$), pushing schematic operating frequency to **$1332\,\text{MHz}$** ($T_{\min} = 751\,\text{ps}$) and post-layout operating frequency to **$1017\,\text{MHz}$** ($T_{\min} = 983\,\text{ps}$), exceeding the 1 GHz target.
   - **Verification**: Exhaustive SPICE simulation across all 512 input combinations (10,240 sampled points) with 0 errors, corroborated by negative testing (inverted-expected bit assertions).

2. **Part II: 8-Bit SIMD-Reconfigurable Adder (30 Marks)**:
   - **Architecture**: Two 4-bit CLA instances (`CLA0` and `CLA1`) connected via an 8-transistor carry-gating cell.
   - **Carry Gating Equation**: 
     $$\mathbf{Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)}$$
   - **Modes of Operation**:
     - **Mode 0 ($\text{SIMD\_MODE} = 0$)**: Unified 8-bit addition ($Cin1 = C4$). Propagation delay overhead vs. direct 8-bit baseline adder is only **$+2.8\%$** (schematic, $808.7\,\text{ps}$ vs $786.4\,\text{ps}$) and **$+2.6\%$** (post-layout, $1029.3\,\text{ps}$ vs $1003.0\,\text{ps}$). Power penalty is **$+1.3\%$**.
     - **Mode 1 ($\text{SIMD\_MODE} = 1$)**: Dual independent 4-bit parallel additions ($Cin1 = 0$). Worst-case delay drops to **$486.5\,\text{ps}$**, and dynamic power drops by **$-12.3\%$** due to severed carry propagation into the upper half.

3. **Part III: Structural Verilog & FPGA Implementation (30 Marks)**:
   - **RTL**: Structural gate-level Verilog code matching SPICE subcircuits 1-to-1 in instance and net naming.
   - **Verification**: Exhaustive simulation in Icarus Verilog (`cla4`: 512 vectors, `cla4_top`: 520 vectors, `simd8`: 262,144 vectors, `simd8_top`: 262,152 vectors) with 0 errors.
   - **FPGA Status**: Synthesis scripts and constraints targeting Xilinx Spartan-7 (`XC7S50-1CSGA324C`) prepared; Vivado bitstream generation and lab oscilloscope verification scheduled for the post-mid-evaluation phase.

4. **Physical Design (MAGIC)**:
   - **Technology**: SCMOS Deep Submicron (`SCN6M_DEEP.09.tech27`).
   - **Pitch & Floorplan**: Uniform standard-cell height of $79\lambda = 7.11\,\mu\text{m}$ with continuous $V_{DD}$ (top) and $GND$ (bottom) rails allowing direct abutment.
   - **Design Rules & LVS**: **0 DRC errors** across all 11 library cells and 3 integrated chip layouts (`cla4_reg`, `simd8`, `cla8`). 100% LVS match confirmed.

---

## 2. Key Architecture Decisions

1. **Transmit ($t_i = a_i + b_i$) vs. Propagate ($p_i = a_i \oplus b_i$) in Carries**:
   $g_i + p_i \cdot c_i \equiv g_i + t_i \cdot c_i$. Because $t_i$ requires a single 4T NOR2 gate whereas $p_i$ requires a 10T XOR2 gate, using $t_i$ saves 6 transistors per bit, eliminates internal XOR delay, and cuts gate input capacitance by $50\%$.
2. **2-Bit Prefix Grouping for Stack $\le 2$**:
   Carries $c_2, c_3, c_4$ are factored using 2-bit group terms ($G_{21}, T_{21}, G_{32}, T_{32}$), avoiding 3-input and 4-input series stacks and enabling decomposition into standard AOI21, OAI21, and AOI22 gates.
3. **Static CMOS vs. Transmission-Gate XOR**:
   Static CMOS XOR ($\text{NOR2} + \text{AOI21}$, 10T) was selected over Transmission-Gate XOR (8T) because it provides full rail-to-rail swing ($0\,\text{V} \leftrightarrow 1.8\,\text{V}$), zero static leakage, robust noise margins ($NM_L = 0.72\,\text{V}, NM_H = 0.76\,\text{V}$), and inherent buffering.
4. **NOR2 Input Arc Asymmetry**:
   Input B (adjacent to output) is $22.3\%$ faster than Input A ($56.35\,\text{ps}$ vs $72.56\,\text{ps}$) because the intermediate diffusion node is precharged. Critical-path signals are strictly mapped to Pin B.
