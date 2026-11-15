# Slide 02: Project Objectives & Engineering Requirements

- **SLIDE NUMBER**: 02
- **SLIDE TITLE**: Design Objectives, Constraints, & Specification Envelope
- **PURPOSE**: Outline the foundational goals, technology parameters, and mandatory engineering constraints.
- **KEY MESSAGE**: High-speed, robust static CMOS adder achieving $>1\,\text{GHz}$ under strict submicron electrical constraints.

---

### CONTENT TO INCLUDE
- **Technology Node**: TSMC 180nm CMOS (BSIM3v3.2 Level 8 parameters).
- **Supply Voltage**: Nominal $V_{DD} = 1.8\,\text{V}$, Ground $= 0.0\,\text{V}$.
- **Grid & Sizing Rules**: $\lambda = 0.09\,\mu\text{m}$, minimum channel length $L_n = L_p = 2\lambda = 0.18\,\mu\text{m}$.
- **Design Constraints**:
  - Pure complementary static CMOS logic (zero dynamic precharge clocks, zero floating internal nodes).
  - Maximum series stack height $\le 2$ transistors in any pull-up or pull-down branch.
  - Fully synchronous registered architecture (Handout Fig. 1(i)): input data launched by rising clock edge, captured on next rising edge.
  - Every output sum bit must drive an external FO1 inverter load ($W_n = 10\lambda, W_p = 20\lambda$).
  - Target Frequency: $>1.0\,\text{GHz}$ ($T_{\text{clk}} < 1.0\,\text{ns}$) post-layout.

---

### MATHEMATICAL EQUATIONS
- Scale Factor: $\lambda = 0.09\,\mu\text{m}$
- Minimum Gate Length: $L = 2\lambda = 0.18\,\mu\text{m}$
- Stack Constraint: $K_{\text{stack}} \le 2$

---

### ACTUAL PROJECT RESULTS
- Schematic operating period: $T_{\min} = 751\,\text{ps} \implies f_{\max} = 1332\,\text{MHz}$.
- Post-layout operating period: $T_{\min} = 983\,\text{ps} \implies f_{\max} = 1017\,\text{MHz}$.
- Output loading: standard FO1 load ($C_{\text{load}} \approx 3.5\,\text{fF}$).

---

### SOURCE FILES
- `01_tech/TSMC_180nm.txt`
- `02_spice/lib/common.sp`
- `Course_project_vlsid2026_Due1Dec2026.pdf`

---

### EVIDENCE TO ATTACH
- [CODE PLACEHOLDER: 6 lines from common.sp showing .param LAMBDA=0.09u, SUPPLY=1.8V, temp=27]

---

### SPEAKER NOTES
"The core challenge of this project is achieving gigahertz operating frequencies in a standard 180nm CMOS process without resorting to power-hungry dynamic logic. The instructor imposed a strict topological rule: no transistor stack can exceed 2 series devices. This restriction eliminates body-effect degradation and ensures maximum saturation drive current, but requires innovative logic factoring for our carry and sum generators."

---

### POSSIBLE VIVA QUESTIONS
- **Q**: Why was the series stack limited to 2?  
  **A**: Series transistor stacks exhibit quadratic delay scaling ($RC$ chain) and reduced drive current ($I_D \propto 1/K_{\text{stack}}$) due to body effect and source-degeneration. In a 1.8V supply with $V_{th} \approx 0.45\text{V}$, stacks of 3 or 4 severely pinch overdrive voltage.

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "Design Objectives, Constraints, & Specification Envelope".
Header category: "PART I: ARCHITECTURAL SPECIFICATIONS".
Layout: Two-column technical card layout on deep charcoal background (#111827).
Left Column (Card 1, width 48%): "Technology & Operating Conditions"
- Process Node: TSMC 180nm CMOS (BSIM3v3.2 Level 8 Model)
- Supply Voltage: VDD = 1.8 V (Nominal), Ground = 0.0 V
- Layout Resolution: lambda = 0.09 um (SCMOS Deep Rules)
- Physical Channel Length: Ln = Lp = 2*lambda = 0.18 um
- Standard Cell Pitch: Uniform 79 lambda (7.11 um) cell height
- Operating Temperature: Nominal 27 deg C (with 0-85 deg C sweeps planned)
Right Column (Card 2, width 48%): "Mandatory Architectural Constraints"
- Logic Family: Pure Static CMOS (Robust noise margins, 0 static power)
- Stack Constraint: Tallest series stack <= 2 transistors across all gates
- Registration: Synchronous Handout Fig. 1(i) with 9 input & 5 output DFFs
- Output Loading: Standard FO1 inverter load (Wp/Wn = 20/10 lambda)
- Operating Speed Target: > 1.0 GHz (Tclk < 1000 ps) in post-layout PEX
Bottom Highlight Banner (Full width):
"Result Achieved: Schematic fmax = 1332 MHz (751 ps) | Post-Layout fmax = 1017 MHz (983 ps)" (Accent Green #22C55E).
Code Box (embedded in Left Card):
```spice
.include 01_tech/TSMC_180nm.txt
.param LAMBDA=0.09u
.param SUPPLY=1.8
.option temp=27
```
```
