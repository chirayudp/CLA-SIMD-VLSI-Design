# Slide 16: Layout vs. Schematic (LVS) & Parasitic Extraction

- **SLIDE NUMBER**: 16
- **SLIDE TITLE**: Layout vs. Schematic (LVS) & Parasitic Extraction
- **PURPOSE**: Explain the fresh MAGIC extraction and NetGen LVS verification flow and PEX delay impact.
- **KEY MESSAGE**: Pre-existing reference extraction/LVS outputs were quarantined; fresh `ext2spice` extraction, NetGen LVS, and post-layout PEX timing comparisons are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **LVS & Extraction Methodology**:
  - Fresh extraction via `03_magic/scripts/run_extract_all.tcl` (`extract all`, `ext2spice lvs`, `ext2spice`) using `01_tech/SCN6M_DEEP.09.tech27`.
  - NetGen LVS comparison against schematic SPICE netlists (`02_spice/`).
- **PEX Delay Impact Audit Table**:
  - `inv_10_20`, `nand2`, `nor2`, `dff`, `cla4_reg`, `cla8`, `simd8`: schematic vs. freshly extracted post-layout timing and parasitic capacitor counts are **[TO BE MEASURED]**.

---

### MATHEMATICAL EQUATIONS
$$\Delta t_{pd} = \frac{t_{pd,\text{pex}} - t_{pd,\text{sch}}}{t_{pd,\text{sch}}} \times 100\%$$

---

### SOURCE FILES
- `03_magic/cells/*.mag`, `03_magic/scripts/run_extract_all.tcl`, `03_magic/results/VERIFICATION_STATUS.md`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen presentation slide titled "Layout vs. Schematic (LVS) & Parasitic Extraction".
Header Category: "PART I: PHYSICAL DESIGN & VERIFICATION".
Background: Deep Slate Navy (#0F172A).
Left Column: NetGen LVS verification flow (`ext2spice lvs`) — LVS status: [TO BE MEASURED].
Right Column: PEX characterization table (inv_10_20, nand2, nor2, dff, cla4_reg) — Extracted Caps, PEX tpd, Delta (%): [TO BE MEASURED].
Bottom Layout Frame:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
