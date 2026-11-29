# Simple Engineering Presentation Package (13 Slides)

**Course**: EC2.201 VLSI Design (Monsoon 2026)  
**Institution**: International Institute of Information Technology Hyderabad (IIIT Hyderabad)  
**Student**: Chirayu D P (Roll: `2025102013`)  
**Instructor**: Prof. Abhishek Srivastava  

---

## 1. Overview & Strategy

This presentation package is structured as a **13-slide engineering student project presentation**:
- **Target Size**: Exactly 13 slides.
- **Presentation Time**: 5 to 7 minutes of clean walkthrough.
- **Tone**: Authentic, grounded, clear, and honest about verification status.
- **Content Policy**:
  - Focuses strictly on verified circuit architecture, structural RTL, and physical layout design.
  - Unverified reference measurements are marked `[TO BE MEASURED]` until live tool outputs are logged.
  - Organized around **Part I** (4-Bit CLA), **Part II** (8-Bit SIMD), and **Part III** (Verilog & FPGA).
  - Quarantined reference figures have been replaced by `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`.

---

## 2. Slide Deck Structure

| Slide # | Slide Title | Assignment Part | Primary Image / Evidence Asset | Key Message / Metric |
|---|---|---|---|---|
| **01** | Title & Project Metadata | Context | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Registered 4-bit CLA + 8-bit SIMD in 180nm CMOS |
| **02** | Project Objectives & Specifications | Context | Specs comparison card | TSMC 180nm, $V_{DD}=1.8\,\text{V}$, Series Stack $\le 2$ |
| **03** | Part I: 4-Bit Registered CLA Architecture & Logic | Part I | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Handout Fig. 1(i), Transmit $t_i = a_i + b_i$ |
| **04** | Part I: CMOS Standard Cell Library & Pin Asymmetry | Part I | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Sizing $W_p / W_n \approx 2$; NOR2 Pin B vs Pin A delay: `[TO BE MEASURED]` |
| **05** | Part I: D Flip-Flop Design & Characterization | Part I | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Master-slave TG DFF (30T); $t_{cq}, t_{su}, t_h$: `[TO BE MEASURED]` |
| **06** | Part I: Registered CLA4 SPICE Simulation & Timing | Part I | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | 512-vector testbench; $t_{pd}, f_{\max}$: `[TO BE MEASURED]` |
| **07** | Part I: Standard-Cell Layouts, DRC & LVS | Part I | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Uniform $79\lambda$ pitch; DRC / LVS: `[TO BE MEASURED]` |
| **08** | Part I: Complete Registered CLA Chip Floorplan | Part I | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | 632T across 4 standard-cell rows; area & DRC/LVS: `[TO BE MEASURED]` |
| **09** | Part II: 8-Bit SIMD Architecture & Carry Gating | Part II | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | $Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$, 8T carry gate (+1.89% T count) |
| **10** | Part II: SIMD Modes & Performance Analysis | Part II | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Mode 0 vs Mode 1 delay, power, EDP: `[TO BE MEASURED]` |
| **11** | Part III: Structural & Behavioral Verilog RTL | Part III | Code comparison container | 1-to-1 gate instances with SPICE, golden behavioral check |
| **12** | Part III: Verilog Simulation & FPGA Status | Part III | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Exhaustive 512 & 262k vector testbenches (`[TO BE MEASURED]`); Spartan-7 blocked on Vivado/HW |
| **13** | Project Status Summary & Future Roadmap | Conclusion | Verification checklist & roadmap | Honest split of verified, pending, and blocked items |

---

## 3. How to Generate the Presentation in Google Gemini / ChatGPT

1. **Slide-by-Slide Generation**:
   - Open individual files in `08_report/simple_presentation/slides/slide_XX.md`.
   - Copy the text under `### GEMINI SLIDE PROMPT` and paste directly into Google Gemini (or ChatGPT).
   - Replace every `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` with Chirayu's newly captured screenshot/plot.
2. **Batch Generation**:
   - Open `08_report/simple_presentation/COMPLETE_PRESENTATION_PROMPTS.md`.
   - Populate `[TO BE MEASURED]` fields from actual simulation logs before final deck export.
