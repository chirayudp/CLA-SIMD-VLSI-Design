# Slide 02: Project Objectives & Engineering Requirements

- **SLIDE NUMBER**: 02
- **SLIDE TITLE**: Design Objectives, Constraints, & Specification Envelope
- **PURPOSE**: Outline the foundational goals, technology parameters, and mandatory engineering constraints.
- **KEY MESSAGE**: Static CMOS adder design satisfying strict series stack $\le 2$ under 180nm CMOS rules.

---

### CONTENT TO INCLUDE
- **Technology Node**: TSMC 180nm CMOS (`01_tech/TSMC_180nm.txt`, BSIM3v3.2 `LEVEL=8`).
- **Supply Voltage**: Nominal $V_{DD} = 1.8\,\text{V}$, Ground $= 0.0\,\text{V}$.
- **Grid & Sizing Rules**: $\lambda = 0.09\,\mu\text{m}$, minimum channel length $L_n = L_p = 2\lambda = 0.18\,\mu\text{m}$.
- **Design Constraints**:
  - Pure complementary static CMOS logic.
  - Maximum series stack height $\le 2$ transistors in any pull-up or pull-down branch.
  - Fully synchronous registered architecture (Handout Fig. 1(i)).
  - Output sum bits drive FO1 inverter loads ($W_p/W_n = 20\lambda/10\lambda, L = 2\lambda$).

---

### MATHEMATICAL EQUATIONS
- Scale Factor: $\lambda = 0.09\,\mu\text{m}$
- Minimum Gate Length: $L = 2\lambda = 0.18\,\mu\text{m}$
- Stack Constraint: $K_{\text{stack}} \le 2$

---

### MEASURED RESULTS
- Schematic operating period / $f_{\max}$: **[TO BE MEASURED]**.
- Post-layout operating period / $f_{\max}$: **[TO BE MEASURED]**.

---

### SOURCE FILES
- `01_tech/TSMC_180nm.txt`
- `02_spice/lib/common.sp`
- `Course_project_vlsid2026_Due1Dec2026.pdf`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### SPEAKER NOTES
"The core constraint of this project is maintaining a maximum series transistor stack of 2 across all pull-up and pull-down networks in a 180nm CMOS process at 1.8V. Limiting stack depth eliminates body-effect threshold degradation and quadratic delay scaling, while requiring 2-bit group factoring in the carry lookahead network."

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "Design Objectives, Constraints, & Specification Envelope".
Header category: "PART I: ARCHITECTURAL SPECIFICATIONS".
Background: Deep charcoal (#111827).
Left Column: "Technology & Operating Conditions"
- Process Node: TSMC 180nm CMOS (BSIM3v3.2 Level 8 Model)
- Supply Voltage: VDD = 1.8 V (Nominal), Ground = 0.0 V
- Layout Resolution: lambda = 0.09 um (SCMOS Deep Rules)
- Physical Channel Length: Ln = Lp = 2*lambda = 0.18 um
- Standard Cell Pitch: Uniform 79 lambda (7.11 um) leaf cell height
- Operating Temperature: Nominal 27 deg C
Right Column: "Mandatory Architectural Constraints"
- Logic Family: Pure Static CMOS
- Stack Constraint: Tallest series stack <= 2 transistors across all gates
- Registration: Synchronous Handout Fig. 1(i) with 9 input & 5 output DFFs
- Output Loading: Standard FO1 inverter load (Wp/Wn = 20/10 lambda, L = 2 lambda)
Bottom Highlight Banner:
"Measured Performance: Schematic fmax = [TO BE MEASURED] | Post-Layout fmax = [TO BE MEASURED]"
```
