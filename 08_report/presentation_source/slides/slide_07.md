# Slide 07: Transistor-Level Gate Library (Stack <= 2)

- **SLIDE NUMBER**: 07
- **SLIDE TITLE**: Modular CMOS Standard-Cell Library Architecture
- **PURPOSE**: Detail the transistor topology, sizing, and schematic implementations of the standard-cell library.
- **KEY MESSAGE**: Unified $79\lambda$ leaf standard-cell library satisfying stack $\le 2$.

---

### CONTENT TO INCLUDE
- **Library Transistor Sizing Strategy**:
  - Inverter (`inv.sp`, 2T, stack 1): $W_n = 10\lambda, W_p = 20\lambda$.
  - NAND2 (`nand2.sp`, 4T, stack 2): 2 series NMOS, 2 parallel PMOS.
  - NOR2 (`nor2.sp`, 4T, stack 2): 2 parallel NMOS, 2 series PMOS.
  - Complex gates (`aoi21.sp` 6T, `oai21.sp` 6T, `aoi22.sp` 8T, `maj.sp` 10T, `cgate.sp` 8T): all stack $\le 2$.

---

### VERIFICATION STATUS
- Static topology, sizing, connectivity, and stack $\le 2$ compliance verified across all gates (`02_spice/gates/*.sp`).
- Live NGSPICE propagation delays, DRC, and LVS results: **[TO BE MEASURED]**.

---

### SOURCE FILES
- `02_spice/gates/*.sp`, `02_spice/lib/cla.sp`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen technical slide titled "Modular CMOS Standard-Cell Library Architecture".
Header category: "PART I: TRANSISTOR TOPOLOGY & SIZING".
Background: Deep Slate Navy (#0F172A).
Left Content Table:
Columns: "Cell Name", "Logic Function", "Transistors", "Max Stack", "Measured tpd"
Row 1: inv   | out = ~in          | 2T  | 1 | [TO BE MEASURED]
Row 2: nand2 | y = ~(a.b)         | 4T  | 2 | [TO BE MEASURED]
Row 3: nor2  | y = ~(a+b)         | 4T  | 2 | [TO BE MEASURED]
Row 4: aoi21 | y = ~(a.b + c)     | 6T  | 2 | [TO BE MEASURED]
Row 5: oai21 | y = ~((a+b).c)     | 6T  | 2 | [TO BE MEASURED]
Row 6: aoi22 | y = ~(a.b + c.d)   | 8T  | 2 | [TO BE MEASURED]
Row 7: maj   | y = ~(a.b + c(a+b))| 10T | 2 | [TO BE MEASURED]
Row 8: cgate | Cin1 = C4.~mode    | 8T  | 2 | [TO BE MEASURED]
Right Image Box:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
