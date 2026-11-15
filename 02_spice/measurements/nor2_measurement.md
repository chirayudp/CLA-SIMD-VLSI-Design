# NOR2 Gate Simulation and Measurement Report

**Technology**: TSMC 180nm CMOS (BSIM3v3.2, Level 8)  
**Layout Cell**: `03_magic/cells/nor2.mag`  
**Power Supply**: $V_{DD} = 1.8\,\text{V}$, Temperature = $27^\circ\text{C}$  
**Load**: Fan-Out 1 (FO1) standard CMOS inverter ($W_n = 10\lambda, W_p = 20\lambda$)  
**Input Slew Rate**: $50\,\text{ps}$ rise/fall time ($10\%\dots90\%$)  

---

## 1. Boolean Truth Table Verification

| Time ($t$) | State $(a, b)$ | Expected $y = \overline{a + b}$ | Schematic Voltage $V(y)$ | Extracted Voltage $V(y)$ | Status |
|:---:|:---:|:---:|:---:|:---:|:---:|
| $1.0\,\text{ns}$ | $(0, 0)$ | Logic HIGH ($1.8\,\text{V}$) | $1.8000\,\text{V}$ | $1.8000\,\text{V}$ | **PASS** |
| $3.0\,\text{ns}$ | $(0, 1)$ | Logic LOW ($0.0\,\text{V}$) | $0.0000\,\text{V}$ ($12.6\,\text{nV}$) | $0.0000\,\text{V}$ ($14.6\,\text{nV}$) | **PASS** |
| $7.0\,\text{ns}$ | $(1, 0)$ | Logic LOW ($0.0\,\text{V}$) | $0.0003\,\text{V}$ ($0.27\,\text{mV}$) | $0.0003\,\text{V}$ ($0.26\,\text{mV}$) | **PASS** |
| $11.0\,\text{ns}$ | $(1, 1)$ | Logic LOW ($0.0\,\text{V}$) | $0.0001\,\text{V}$ ($0.12\,\text{mV}$) | $0.0001\,\text{V}$ ($0.11\,\text{mV}$) | **PASS** |

---

## 2. Dynamic Performance & Timing Arc Measurements (at 50% $V_{DD} = 0.9\,\text{V}$)

| Timing Arc | Parameter | Symbol | Schematic (nor2) | Post-Layout (nor2_pex) | Unit | Delta ($\Delta_{\text{pex}}$) |
|---|---|---|:---:|:---:|:---:|:---:|
| **Arc $B \to Y$** ($a=0$) | High-to-Low Delay | $t_{phl, b}$ | $53.13$ | $60.07$ | $\text{ps}$ | $+6.94\,\text{ps}$ |
| | Low-to-High Delay | $t_{plh, b}$ | $59.57$ | $67.72$ | $\text{ps}$ | $+8.15\,\text{ps}$ |
| | **Arc Average Delay** | $t_{pd, b}$ | **$56.35$** | **$63.90$** | $\text{ps}$ | **$+7.55\,\text{ps}$ ($+13.4\%$)** |
| **Arc $A \to Y$** ($b=0$) | High-to-Low Delay | $t_{phl, a}$ | $71.31$ | $77.60$ | $\text{ps}$ | $+6.29\,\text{ps}$ |
| | Low-to-High Delay | $t_{plh, a}$ | $73.81$ | $80.94$ | $\text{ps}$ | $+7.13\,\text{ps}$ |
| | **Arc Average Delay** | $t_{pd, a}$ | **$72.56$** | **$79.27$** | $\text{ps}$ | **$+6.71\,\text{ps}$ ($+9.2\%$)** |
| **Gate Average** | **Overall Delay** | $t_{pd, \text{avg}}$ | **$64.46$** | **$71.58$** | $\text{ps}$ | **$+7.12\,\text{ps}$ ($+11.0\%$)** |

### Output Slew Rate Measurements ($10\%\dots90\%$)
- **Arc $B$ Transition**: Rise time $t_{r, b} = 113.58\,\text{ps}$ (sch) / $127.25\,\text{ps}$ (pex); Fall time $t_{f, b} = 75.01\,\text{ps}$ (sch) / $84.92\,\text{ps}$ (pex).
- **Arc $A$ Transition**: Rise time $t_{r, a} = 114.90\,\text{ps}$ (sch) / $128.08\,\text{ps}$ (pex); Fall time $t_{f, a} = 101.02\,\text{ps}$ (sch) / $110.07\,\text{ps}$ (pex).

---

## 3. Power Consumption Measurements ($T = 4.0\,\text{ns}$, $f = 250\,\text{MHz}$)

| Parameter | Symbol | Schematic (nor2) | Post-Layout (nor2_pex) | Unit |
|---|---|:---:|:---:|:---:|
| Switching Power on Input B | $P_{\text{avg}, b}$ | $15.69$ | $17.40$ | $\mu\text{W}$ |
| Switching Power on Input A | $P_{\text{avg}, a}$ | $18.83$ | $20.30$ | $\mu\text{W}$ |
| **Global Average Power** | $P_{\text{avg}}$ | **$17.26$** | **$18.85$** | $\mu\text{W}$ |
| Global Average Current | $I_{\text{avg}}$ | $9.59$ | $10.47$ | $\mu\text{A}$ |

---

## 4. Engineering Analysis: Timing Asymmetry between Arcs
- **Arc $B \to Y$ is $16.2\,\text{ps}$ faster ($22.3\%$ lower delay) than Arc $A \to Y$**:
  - In the series PMOS pull-up stack, $\text{MP2}$ (connected to gate $b$) is located immediately adjacent to the output node $Y$.
  - When $B$ switches while $A=0$, the intermediate diffusion node $m$ is already fully precharged to $V_{DD}$. $\text{MP2}$ only charges the external output capacitance.
  - When $A$ switches while $B=0$, $\text{MP1}$ must charge both the internal node diffusion capacitance $C_m$ and the output load through the combined on-resistance of $\text{MP1} + \text{MP2}$.
  - This timing asymmetry directly informs critical path pin-assignment: the late-arriving signal must always be mapped to Input B.
