# Slide 14: MAGIC Technology & Layout Methodology

- **SLIDE NUMBER**: 14
- **SLIDE TITLE**: Physical Design Methodology: SCMOS Deep Rules & Standard-Cell Pitch
- **PURPOSE**: Detail the technology rules, cell height, power rail routing, and substrate tapping.
- **KEY MESSAGE**: Standard-cell height of $79\lambda = 7.11\,\mu\text{m}$ with continuous $V_{DD}/GND$ rails enables seamless side-by-side cell abutment with zero DRC errors.

---

### CONTENT TO INCLUDE
- **Technology & Grid Rules**:
  - Technology: `SCN6M_DEEP.09.tech27` (MOSIS Scalable CMOS Deep Submicron, 6 Metal layers).
  - Lambda: $\lambda = 0.09\,\mu\text{m}$ ($180\,\text{nm}$ feature size).
- **Standard-Cell Architecture**:
  - Cell Pitch: Fixed height of $\mathbf{79\lambda = 7.11\,\mu\text{m}}$ across all library cells.
  - Power Grid: Continuous Metal1 $V_{DD}$ rail ($8\lambda$ wide) along top boundary; continuous Metal1 $GND$ rail ($8\lambda$ wide) along bottom boundary.
  - Abutment: Placing cells side-by-side automatically connects power and ground without inter-cell routing wires.
- **Substrate & Well Tapping**:
  - Every cell contains continuous N-well taps tied to $V_{DD}$ and P-substrate taps tied to $GND$.
  - Guarantees compliance with latch-up prevention rules across the entire array.
- **Interconnect Hierarchy**:
  - Polysilicon: Transistor gates and short internal connections.
  - Metal1: Intra-cell routing, power rails, cell I/O pins.
  - Metal2: Inter-block carry, sum, and operand routing buses.

---

### MATHEMATICAL EQUATIONS
$$\text{Cell Height} = 79\lambda = 79 \times 0.09\,\mu\text{m} = 7.11\,\mu\text{m}$$
$$\text{Power Rail Width} = 8\lambda = 8 \times 0.09\,\mu\text{m} = 0.72\,\mu\text{m}$$

---

### ACTUAL PROJECT RESULTS
- Cell pitch: $79\lambda$ maintained across all 11 library cells.
- Verified DRC = 0 errors on every single cell.

---

### SOURCE FILES
- `01_tech/SCN6M_DEEP.09.tech27`
- `03_magic/results/inv_10_20_flow_report.txt`

---

### EVIDENCE TO ATTACH
- [IMAGE PLACEHOLDER: MAGIC layout of inverter cell showing layers, rails, and taps, path: `07_figures/m4/lay_inv_10_20.png`]

---

### SPEAKER NOTES
"Slide 14 explains our physical design methodology. Using the MOSIS SCN6M_DEEP technology rules with lambda equal to 0.09 microns, we standardized all standard cells to a uniform height of 79 lambda, or 7.11 microns. Continuous 8-lambda Metal1 power and ground rails run along the top and bottom of every cell, meaning that adjacent cells abut directly with continuous power routing. Every cell includes internal N-well and P-substrate taps, completely eliminating latch-up vulnerabilities."

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen technical slide titled "Physical Design Methodology: SCMOS Deep Rules & Standard-Cell Pitch".
Header category: "PART I: VLSI PHYSICAL DESIGN".
Background: Deep Navy (#0F172A).
Layout: Left 48% design rules & standard-cell methodology card, Right 48% layout graphic frame.
Left Content Card:
- Process & Design Rule Deck:
  * Technology: SCN6M_DEEP.09.tech27 (SCMOS Deep Submicron 180nm)
  * Grid: lambda = 0.09 um (scale = 9 in Magic, 1 internal unit = 0.01 um)
- Standard-Cell Library Architecture:
  * Uniform Cell Height: Fixed at 79 lambda = 7.11 um across ALL library cells
  * Abutment: Continuous VDD rail (top) and GND rail (bottom) in Metal1 (8 lambda wide)
  * Seamless cell abutment forms continuous low-impedance power distribution grid
- Well Taps & Latch-up Prevention:
  * N-well tap under VDD rail and P-substrate tap over GND rail in EVERY cell
  * Maximum distance to tap < 20 um, strictly preventing CMOS latch-up
- Metal Routing Hierarchy:
  * Poly: Transistor gates and local intra-cell contacts
  * Metal 1: Power distribution, local connections, cell I/O pins
  * Metal 2: Inter-block buses (carries, operands, sum lines)
Right Image Frame:
[IMAGE PLACEHOLDER: Annotated MAGIC layout screenshot of reference inverter cell showing N-well, Poly, Diffusion, and Metal1 rails, file: 07_figures/m4/lay_inv_10_20.png, aspect ratio 1:1]
Caption: "Inverter cell layout in MAGIC: 79 lambda height, continuous rails, DRC = 0 errors."
```
