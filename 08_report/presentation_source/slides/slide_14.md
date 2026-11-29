# Slide 14: MAGIC Technology & Layout Methodology

- **SLIDE NUMBER**: 14
- **SLIDE TITLE**: Physical Design Methodology: SCMOS Deep Rules & Standard-Cell Pitch
- **PURPOSE**: Detail the technology rules, cell height, power rail routing, and substrate tapping.
- **KEY MESSAGE**: Leaf standard-cell height of $79\lambda = 7.11\,\mu\text{m}$ with continuous $V_{DD}/GND$ rails enables side-by-side abutment (`tech scmos`).

---

### CONTENT TO INCLUDE
- **Technology & Grid Rules**:
  - Technology: `SCN6M_DEEP.09.tech27` (MOSIS Scalable CMOS Deep Submicron).
  - Lambda: $\lambda = 0.09\,\mu\text{m}$ ($L_{\min} = 2\lambda = 0.18\,\mu\text{m}$).
- **Standard-Cell Architecture**:
  - Uniform leaf cell height of $\mathbf{79\lambda = 7.11\,\mu\text{m}}$ across all 10 leaf standard cells (`inv_5_10`, `inv_10_20`, `nand2`, `nor2`, `aoi21`, `oai21`, `aoi22`, `maj`, `tg_5_10`, `tg_10_20`).
  - Continuous Metal 1 $V_{DD}$ (top) and $GND$ (bottom) rails with N-well and P-substrate taps.
- **DRC Verification**: **[TO BE MEASURED]** (`03_magic/scripts/run_drc_all.tcl`).

---

### MATHEMATICAL EQUATIONS
$$\text{Cell Height} = 79\lambda = 79 \times 0.09\,\mu\text{m} = 7.11\,\mu\text{m}$$

---

### SOURCE FILES
- `01_tech/SCN6M_DEEP.09.tech27`, `03_magic/cells/*.mag`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen technical slide titled "Physical Design Methodology: SCMOS Deep Rules & Standard-Cell Pitch".
Header category: "PART I: VLSI PHYSICAL DESIGN".
Background: Deep Navy (#0F172A).
Left Content Card:
- Technology: SCN6M_DEEP.09.tech27 (lambda = 0.09 um, Lmin = 0.18 um)
- Leaf Standard-Cell Pitch: Uniform 79 lambda = 7.11 um with abutting M1 VDD/GND rails
- Well/Substrate Taps & Routing Hierarchy (Poly, M1, M2, M3)
- DRC Status: [TO BE MEASURED]
Right Image Frame:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
