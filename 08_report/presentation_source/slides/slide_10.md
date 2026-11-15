# Slide 10: Alternative Topology Comparison (Static vs TG XOR)

- **SLIDE NUMBER**: 10
- **SLIDE TITLE**: XOR2 Topology Selection: Static CMOS vs. Transmission Gate
- **PURPOSE**: Justify the choice of the 10-transistor Static CMOS XOR over the 8-transistor Transmission-Gate alternative.
- **KEY MESSAGE**: While TG XOR is faster in isolation, Static CMOS provides full rail-to-rail swing, robust noise margins, and superior drive under cascading loads.

---

### CONTENT TO INCLUDE
- **Circuit Topologies Compared**:
  - **Static CMOS XOR (`xor2.sp`, 10T)**: Implemented as $\text{NOR2}(a, b) + \text{AOI21}(a, b, \text{NOR2})$. Full complementary pull-up and pull-down networks.
  - **Transmission Gate XOR (`xor2_tg.sp`, 8T)**: Implemented using 2 inverters and 2 CMOS transmission gates.
- **Head-to-Head Simulation Results (TSMC 180nm, 50 ps slew, FO1 load)**:
  - **Static CMOS XOR (10T)**:
    - $t_{plh} = 101.37\,\text{ps}$, $t_{phl} = 175.10\,\text{ps}$, $t_{pd} = 138.24\,\text{ps}$.
    - Average Power: $43.91\,\mu\text{W}$.
    - Voltage Swing: Full rail-to-rail ($0.0\,\text{V} \to 1.8\,\text{V}$).
    - Noise Margins: $NM_L = 0.72\,\text{V}, NM_H = 0.76\,\text{V}$.
  - **Transmission Gate XOR (8T)**:
    - $t_{plh} = 53.82\,\text{ps}$, $t_{phl} = 103.42\,\text{ps}$, $t_{pd} = 78.62\,\text{ps}$.
    - Average Power: $28.96\,\mu\text{W}$.
    - Degradation: Suffers from dynamic feedthrough glitches and threshold drop when unbuffered.
- **Why Static CMOS was Selected**:
  - In a CLA, the XOR outputs drive the heavy capacitive gates of the sum generators ($s_i = p_i \oplus c_i$).
  - An unbuffered TG XOR cannot drive subsequent logic without severe signal attenuation and slope degradation. Adding an output inverter buffer to TG XOR raises its transistor count to 10T and delay to $\approx 125\,\text{ps}$, neutralizing its advantage while introducing dynamic glitches.
  - Static CMOS guarantees high static noise immunity across all PVT corners.

---

### MATHEMATICAL EQUATIONS
$$\text{Static XOR}: p = \text{AOI21}(a, b, \text{NOR2}(a, b)) = \overline{a\cdot b + \overline{a+b}} = a \oplus b$$

---

### ACTUAL PROJECT RESULTS
- Static XOR: $t_{pd} = 138.24\,\text{ps}, P_{\text{avg}} = 43.91\,\mu\text{W}$ (`02_spice/results/tb_xor_comp.log`).
- TG XOR: $t_{pd} = 78.62\,\text{ps}, P_{\text{avg}} = 28.96\,\mu\text{W}$ (`02_spice/results/tb_xor_comp.log`).

---

### SOURCE FILES
- `02_spice/gates/xor2.sp`
- `02_spice/alternatives/xor2_tg.sp`
- `02_spice/testbenches/tb_xor_comp.sp`

---

### EVIDENCE TO ATTACH
- [IMAGE PLACEHOLDER: Side-by-side NGSPICE comparison waveform of Static vs TG XOR, path: `07_figures/xor_comp_waveform.png`]

---

### SPEAKER NOTES
"Slide 10 details our trade-off analysis between Static CMOS and Transmission Gate XOR. While transmission-gate logic uses 2 fewer transistors and exhibits a faster delay in isolation, it is fundamentally a pass-through network with no active driving capability. When driving the downstream AOI22 sum gates, the series channel resistance causes slope degradation. Static CMOS XOR provides full 1.8V rail-to-rail swing, robust static noise margins, and zero threshold loss, which is essential for our 1.3 GHz target."

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "XOR2 Topology Selection: Static CMOS vs. Transmission Gate".
Header category: "PART I: ARCHITECTURAL TRADE-OFF STUDY".
Background: Deep Navy (#0F172A).
Layout: Left 48% technical comparison card and decision matrix, Right 48% comparative waveform.
Left Content Card:
- Topologies Compared:
  * Static CMOS XOR (10T): NOR2 + AOI21 (p = ~((a.b) + ~(a+b)))
  * Transmission Gate XOR (8T): 2 Inverters + 2 TGs
- Empirical Benchmark Table (TSMC 180nm, FO1 Load, 50 ps edges):
  Metric              | Static CMOS (10T) | TG XOR (8T)
  Propagation Delay   | 138.2 ps          | 78.6 ps (unbuffered)
  Average Power       | 43.9 uW           | 29.0 uW
  Voltage Swing       | Full Rail (1.8 V) | Vth degraded / slope loss
  Noise Immunity      | NML/NMH = 0.72V   | Susceptible to crosstalk
  Drive Strength      | High (Buffered)   | Weak (Pass-through)
- Architectural Decision & Justification:
  * Static CMOS was SELECTED for the CLA core.
  * TG XOR cannot drive subsequent sum gates without adding buffers (which raises count to 10T and adds 45 ps).
  * Static CMOS ensures rail-to-rail reliability and zero static leakage across PVT corners.
Right Image Frame:
[IMAGE PLACEHOLDER: Native NGSPICE comparison waveform showing Static vs TG XOR outputs, file: 07_figures/xor_comp_waveform.png, aspect ratio 16:10]
Caption: "Comparative NGSPICE simulation: Static XOR maintains crisp rail-to-rail output swing."
```
