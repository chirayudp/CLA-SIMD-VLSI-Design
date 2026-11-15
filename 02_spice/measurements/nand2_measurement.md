# NAND2 Gate Simulation and Measurement Report

**Technology**: TSMC 180nm CMOS (BSIM3v3.2, Level 8)  
**Layout Cell**: `03_magic/cells/nand2.mag`  
**Power Supply**: $V_{DD} = 1.8\,\text{V}$, Temperature = $27^\circ\text{C}$  
**Load**: Fan-Out 1 (FO1) standard CMOS inverter ($W_n = 10\lambda, W_p = 20\lambda$)  
**Input Slew Rate**: $50\,\text{ps}$ rise/fall time ($10\%\dots90\%$)  

---

## 1. Functional Truth Table Verification

| Time ($t$) | State $(a, b)$ | Expected $y = \overline{a \cdot b}$ | Schematic Voltage $V(y)$ | Extracted Voltage $V(y)$ | Status |
|:---:|:---:|:---:|:---:|:---:|:---:|
| $1.0\,\text{ns}$ | $(0, 0)$ | Logic HIGH ($1.8\,\text{V}$) | $1.8000\,\text{V}$ | $1.8000\,\text{V}$ | **PASS** |
| $3.0\,\text{ns}$ | $(0, 1)$ | Logic HIGH ($1.8\,\text{V}$) | $1.7997\,\text{V}$ | $1.7998\,\text{V}$ | **PASS** |
| $5.0\,\text{ns}$ | $(1, 0)$ | Logic HIGH ($1.8\,\text{V}$) | $1.8000\,\text{V}$ | $1.8000\,\text{V}$ | **PASS** |
| $7.0\,\text{ns}$ | $(1, 1)$ | Logic LOW ($0.0\,\text{V}$) | $0.0000\,\text{V}$ ($21.3\,\text{nV}$) | $0.0000\,\text{V}$ ($30.6\,\text{nV}$) | **PASS** |

---

## 2. Dynamic Performance & Timing Measurements (at 50% $V_{DD} = 0.9\,\text{V}$)

| Parameter | Symbol | Schematic (nand2) | Post-Layout (nand2_pex) | Unit | Delta ($\Delta_{\text{pex}}$) |
|---|---|:---:|:---:|:---:|:---:|
| High-to-Low Propagation Delay | $t_{phl}$ | $43.39$ | $48.47$ | $\text{ps}$ | $+5.08\,\text{ps}$ ($+11.7\%$) |
| Low-to-High Propagation Delay | $t_{plh}$ | $61.43$ | $68.35$ | $\text{ps}$ | $+6.92\,\text{ps}$ ($+11.3\%$) |
| **Average Propagation Delay** | $t_{pd}$ | **$52.41$** | **$58.41$** | $\text{ps}$ | **$+6.00\,\text{ps}$ ($+11.4\%$)** |
| Output Rise Time ($10\%\dots90\%$) | $t_r$ | $104.92$ | $116.63$ | $\text{ps}$ | $+11.71\,\text{ps}$ |
| Output Fall Time ($90\%\dots10\%$) | $t_f$ | $74.94$ | $82.02$ | $\text{ps}$ | $+7.08\,\text{ps}$ |

---

## 3. Power Consumption Measurements ($T = 4.0\,\text{ns}$, $f = 250\,\text{MHz}$)

| Parameter | Symbol | Schematic (nand2) | Post-Layout (nand2_pex) | Unit |
|---|---|:---:|:---:|:---:|
| Average Dynamic Current | $I_{\text{avg}}$ | $8.66$ | $9.46$ | $\mu\text{A}$ |
| **Average Power Consumption** | $P_{\text{avg}}$ | **$15.59$** | **$17.03$** | $\mu\text{W}$ |

---

## 4. Verification Summary
- **DRC**: 0 errors
- **LVS**: 100% MATCH against `spice/gates/nand2.sp`
- **Functional**: All 4 combinations verified
- **Waveform**: Generated in `spice/gates/nand2_waveform.png`
