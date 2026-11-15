# Slide 01: Project Title & Metadata

- **SLIDE NUMBER**: 01
- **SLIDE TITLE**: High-Performance Registered 4-Bit CLA & Reconfigurable 8-Bit SIMD Adder in 180nm CMOS
- **PURPOSE**: Introduce the project, student identity, course context, and overall achievement.
- **KEY MESSAGE**: Complete silicon-level design, layout, and RTL implementation satisfying strict series stack $\le 2$ constraints and operating above 1 GHz.

---

### CONTENT TO INCLUDE
- **Course**: EC2.201 VLSI Design — Monsoon 2026
- **Institution**: International Institute of Information Technology, Hyderabad (IIIT-H)
- **Student Name**: Chirayu D P
- **Roll Number**: `2025102013`
- **Instructor**: Prof. Abhishek Srivastava (Center for VLSI and Embedded Systems Technologies — CVEST)
- **Key Milestones Achieved**:
  - Part I: Registered 4-bit CLA in 180nm CMOS, stack $\le 2$, $f_{\max} = 1332\,\text{MHz}$ (sch) / $1017\,\text{MHz}$ (post-layout).
  - Part II: 8-bit SIMD adder with low-overhead carry gating ($Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$).
  - Part III: Structural gate-level Verilog 100% matched to SPICE; exhaustive simulation 0 errors.

---

### MATHEMATICAL EQUATIONS
None (Title Slide).

---

### ACTUAL PROJECT RESULTS
- Core transistor count: 150T (212T sized).
- Registered chip count: 632T.
- Verification status: 100% DRC clean (0 errors), 100% LVS match.

---

### SOURCE FILES
- `00_admin/STATE.md`
- `README.md`

---

### EVIDENCE TO ATTACH
- [IMAGE PLACEHOLDER: IIIT Hyderabad / CVEST Academic Logo, top-right, 15% slide area]

---

### SPEAKER NOTES
"Good morning, Professor and evaluators. I am Chirayu D P, roll number 2025102013. Today, I am presenting the mid-evaluation progress for the EC2.201 VLSI Design course project. This project encompasses the complete design of a high-performance registered 4-bit carry look-ahead adder and a reconfigurable 8-bit SIMD adder in TSMC 180nm CMOS technology. Every circuit adheres strictly to a maximum series transistor stack of 2, and our verified post-layout clock frequency exceeds 1 GHz."

---

### POSSIBLE VIVA QUESTIONS
- **Q**: What are the primary objectives of this mid-evaluation milestone?  
  **A**: To demonstrate verified SPICE transistor-level netlists of all 14 circuit blocks, complete DFF dynamic characterization, full 4-bit registered CLA integration operating above 1 GHz, DRC/LVS-clean physical layouts, and verified structural Verilog RTL.

---

### IMPORTANT DESIGN NOTES
- Keep the title slide professional, elegant, and devoid of distracting stock clip-art.

---

### GEMINI SLIDE PROMPT
```text
Create a clean, highly professional academic title slide for a university VLSI design presentation.
Layout: 16:9 widescreen. Background: Deep navy (#101A2C).
Visual accents: Subtle slate-blue border accents (#1E3A8A).
Header Tag: "EC2.201 VLSI DESIGN • MID-EVALUATION PRESENTATION" (Uppercase, bold, accent blue #38BDF8, font size 14pt).
Title: "High-Performance Registered 4-Bit CLA and Reconfigurable 8-Bit SIMD Adder in 180nm CMOS" (Bold, white, font size 32pt).
Subtitle: "Transistor-Level SPICE Netlists, SCMOS Layouts, Structural Verilog, and FPGA Implementation" (Font size 16pt, light slate #94A3B8).
Metadata Block (Bottom-left):
- Student: Chirayu D P (Roll: 2025102013)
- Instructor: Prof. Abhishek Srivastava | CVEST
- Institution: International Institute of Information Technology, Hyderabad (IIIT-H)
- Date: Monsoon 2026
Key Achievements Card (Bottom-right, card background #1E293B, border #334155, 40% slide width):
- Part I Registered CLA: 632T, fmax = 1332 MHz (sch) / 1017 MHz (pex), Stack <= 2
- Part II SIMD8 Adder: Dual-mode reconfigurability, Cin1 = C4 AND NOT(SIMD_MODE)
- Part III Verilog: Structural RTL matching SPICE 1-to-1, 262k vectors 0 errors
- Physical Design: SCN6M_DEEP rules, 79 lambda pitch, DRC = 0 errors, LVS Match
No generic AI illustrations. Maintain strict engineering aesthetics.
```
