# Simple Engineering Presentation Package (13 Slides)

**Course**: EC2.201 VLSI Design (Monsoon 2026)  
**Institution**: International Institute of Information Technology Hyderabad (IIIT Hyderabad)  
**Student**: Chirayu D P (Roll: `2025102013`)  
**Instructor**: Prof. Abhishek Srivastava  

---

## 1. Overview & Strategy

This presentation package is designed to look like a **genuine engineering student project presentation**:
- **Target Size**: Exactly 13 slides (perfect for a 10–14 slide presentation).
- **Presentation Time**: 5 to 7 minutes of clean, confident walkthrough.
- **Tone**: Authentic, grounded, clear, and technically precise.
- **Content Policy**:
  - Focuses strictly on what was actually designed, simulated, and laid out.
  - No complex or unverifiable literature jargon.
  - Organized strictly around **Part I** (4-Bit CLA), **Part II** (8-Bit SIMD), and **Part III** (Verilog & FPGA).
  - Clear real estate reserved on every slide for actual layout screenshots, schematics, and waveforms.

---

## 2. Slide Deck Structure

| Slide # | Slide Title | Assignment Part | Primary Image / Evidence Asset | Key Message / Metric |
|---|---|---|---|---|
| **01** | Title & Project Metadata | Context | Course banner layout | Registered 4-bit CLA + 8-bit SIMD in 180nm CMOS |
| **02** | Project Objectives & Specifications | Context | Specs comparison card | TSMC 180nm, $V_{DD}=1.8\,\text{V}$, Series Stack $\le 2$ |
| **03** | Part I: 4-Bit Registered CLA Architecture & Logic | Part I | `07_figures/m2/sch_cla4_reg.png` | Handout Fig. 1(i), Transmit $t_i = a_i + b_i$ saves 24T |
| **04** | Part I: CMOS Standard Cell Library & Pin Asymmetry | Part I | `07_figures/nor2_waveform.png` | Sizing $W_p / W_n \approx 2$; NOR2 Pin B is $22.3\%$ faster |
| **05** | Part I: D Flip-Flop Design & Characterization | Part I | `07_figures/m1/fig_M1_dff_tcq.png` | Master-slave TG DFF, bisection: $t_{cq}=144.7\,\text{ps}, t_{su}=58.3\,\text{ps}, t_h=24.5\,\text{ps}$ |
| **06** | Part I: Registered CLA4 SPICE Simulation & Timing | Part I | `07_figures/m2/fig_M2_reg_crit.png` | 512 vectors (0 errors), critical path $t_{pd}=555.2\,\text{ps}, f_{\max}=1.33\,\text{GHz}$ |
| **07** | Part I: Standard-Cell Layouts, DRC & LVS | Part I | `07_figures/m4/lay_nand2.png`, `lay_nor2.png`, `lay_dff.png` | Uniform $79\lambda$ pitch, 0 DRC violations, 100% LVS match |
| **08** | Part I: Complete Registered CLA Chip Floorplan | Part I | `07_figures/m4/floorplan_cla4_reg.png`, `lay_cla4_reg.png` | $220 \times 44\,\mu\text{m}$ ($9,680\,\mu\text{m}^2$), 632T across 4 standard-cell rows |
| **09** | Part II: 8-Bit SIMD Architecture & Carry Gating | Part II | `07_figures/m4/floorplan_simd8.png`, `lay_cgate.png` | $Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$, 8T carry gate (+1.89% area) |
| **10** | Part II: SIMD Modes & Performance Analysis | Part II | `07_figures/m4/lay_simd8.png` | Mode 0 (+2.8% delay), Mode 1 ($486.5\,\text{ps}$ delay, $-12.3\%$ power) |
| **11** | Part III: Structural & Behavioral Verilog RTL | Part III | Code comparison container | 1-to-1 gate instances with SPICE, verified against behavioral model |
| **12** | Part III: Verilog Simulation & FPGA Status | Part III | `05_verilog/figures/fig_M3_simd8_top.png` | Exhaustive 512 & 262k vectors (0 errors), Spartan-7 synthesis clean |
| **13** | Project Status Summary & Future Roadmap | Conclusion | Verification checklist & Gantt cards | All baseline requirements verified; physical FPGA demo in lab |

---

## 3. How to Generate the Presentation in Google Gemini / ChatGPT

You have two convenient ways to use these prompts:
1. **Slide-by-Slide Generation**:
   - Open individual files in `08_report/simple_presentation/slides/slide_XX.md`.
   - Copy the text under `### GEMINI SLIDE PROMPT` and paste directly into Google Gemini (or ChatGPT).
   - Insert the corresponding image file referenced in `[IMAGE PLACEHOLDER]`.
2. **Batch Generation**:
   - Open `08_report/simple_presentation/COMPLETE_PRESENTATION_PROMPTS.md`.
   - Copy the entire deck prompt and paste into Gemini's presentation generator.
