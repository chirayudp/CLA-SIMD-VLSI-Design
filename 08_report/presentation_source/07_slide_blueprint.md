# Slide-by-Slide Presentation Blueprint

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

---

## 1. Visual & Architectural Design Philosophy

1. **Background**: Deep slate navy (`#101A2C`) or clean academic light silver-white (`#F8F9FA`).
2. **Typography**: Clean sans-serif headers (Arial, Inter, or Roboto) and monospace (`Courier New`, `Consolas`) for code, signals, and SPICE parameters.
3. **Information Density**: Structured cards, comparison tables, and dedicated placeholder frames for original captures.
4. **Placeholders**: Every figure slot uses `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` until Chirayu adds original NGSPICE, GTKWave, and MAGIC captures.
5. **Accuracy Policy**: Every reported delay, power, frequency, DRC, and LVS number must come directly from `08_report/presentation_source/02_experimental_results.md` (currently `[TO BE MEASURED]` until live runs are logged).

---

## 2. Narrative Arc (18 Slide Files in `slides/`)

- **Section 1: Context & Scope (Slides 1–3)**: Title, objectives, official assignment marks breakdown.
- **Section 2: Architecture & Literature (Slides 4–6)**: Handout Figure 1(i) architecture, literature review, CLA Boolean foundations & stack $\le 2$.
- **Section 3: Transistor-Level Library & Sizing (Slides 7–10)**: Stack $\le 2$ gates, SPICE methodology, primitive gate characterization, NOR2 asymmetry, Static vs TG XOR.
- **Section 4: Sequential Logic & Integration (Slides 11–13)**: DFF characterization via bisection, registered CLA4 integration, critical path & $f_{\max}$.
- **Section 5: Physical Layout & Verification (Slides 14–17)**: SCN6M_DEEP rules, pitch & rails, standard cell DRC/LVS, complete chip floorplan.
- **Section 6: SIMD & Verilog/FPGA/Roadmap (Slide 18+)**: SIMD reconfigurability ($Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$), Verilog/FPGA status, error register, and honest verification roadmap.
