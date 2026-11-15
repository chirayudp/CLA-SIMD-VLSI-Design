# Slide-by-Slide Presentation Blueprint

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

---

## 1. Visual & Architectural Design Philosophy for Gemini

When generating slides in Google Gemini or PowerPoint, adhere strictly to these engineering standards:
1. **Background**: Professional deep slate navy (`#101A2C`) or clean academic light silver-white (`#F8F9FA`).
2. **Typography**: Clean sans-serif headers (Arial, Inter, or Roboto), clean high-legibility body, and strict monospace (`Courier New`, `Consolas`) for all code, signals, and SPICE parameters.
3. **Information Density**: High technical density with structured cards, comparison tables, and dedicated image frames. Avoid generic bullet points or filler text.
4. **Placeholders**: Every slide reserves explicit real estate for screenshots, circuit schematics, simulation waveforms, or code snippets. No text overrunning images.
5. **No AI Hallucinations**: Every single numerical delay, power, and frequency metric MUST match the exact project values in `08_report/presentation_source/02_experimental_results.md`.

---

## 2. Narrative Arc (25 Slides)

- **Section 1: Context & Scope (Slides 1–3)**: Title, motivation, official assignment marks breakdown.
- **Section 2: Architecture & Literature (Slides 4–6)**: Handout Figure 1(i) architecture, literature review, CLA Boolean foundations.
- **Section 3: Transistor-Level Library & Sizing (Slides 7–10)**: Stack $\le 2$ gates, SPICE methodology, primitive gate results, NOR2 asymmetry, Static vs TG XOR.
- **Section 4: Sequential Logic & Integration (Slides 11–13)**: DFF characterization via bisection, registered CLA4 integration, critical path & $f_{\max}$.
- **Section 5: Physical Layout & Verification (Slides 14–17)**: SCN6M_DEEP rules, pitch & rails, standard cell DRC/LVS, complete chip floorplan.
- **Section 6: SIMD Reconfigurability (Slides 18–20)**: Architecture, carry gating ($Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$), Mode 0 vs Mode 1 benchmarks.
- **Section 7: Verilog & FPGA Synthesis (Slides 21–23)**: Structural RTL, exhaustive testbenches, GTKWave, Spartan-7 status.
- **Section 8: Integrity & Final Roadmap (Slides 24–25)**: Error register, limitations, future work schedule to Dec 1.
