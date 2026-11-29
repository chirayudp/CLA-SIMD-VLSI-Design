# Slide 10: Alternative Topology Comparison (Static vs TG XOR)

- **SLIDE NUMBER**: 10
- **SLIDE TITLE**: XOR2 Topology Selection: Static CMOS vs. Transmission Gate
- **PURPOSE**: Compare the 10-transistor Static CMOS XOR against the 8-transistor Transmission-Gate alternative.
- **KEY MESSAGE**: Static CMOS XOR (`xor2.sp`, 10T, stack 2) provides full rail-to-rail driving capability vs. unbuffered TG XOR (`xor2_tg.sp`, 8T, stack 1); measured delay and power are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **Circuit Topologies Compared**:
  - **Static CMOS XOR (`xor2.sp`, 10T)**: Implemented as $\text{NOR2}(a, b) + \text{AOI21}(a, b, \text{NOR2})$. Full complementary pull-up and pull-down networks.
  - **Transmission Gate XOR (`xor2_tg.sp`, 8T)**: Implemented using 2 inverters and 2 CMOS transmission gates.
- **Head-to-Head Simulation Results (`02_spice/testbenches/tb_xor_comp.sp`, FO1 load)**:
  - **Static CMOS XOR (10T)**: $t_{plh}, t_{phl}, t_{pd}, P_{\text{avg}}$: **[TO BE MEASURED]**. Voltage swing: full rail-to-rail ($0.0\,\text{V} \to 1.8\,\text{V}$).
  - **Transmission Gate XOR (8T)**: $t_{plh}, t_{phl}, t_{pd}, P_{\text{avg}}$: **[TO BE MEASURED]**.
- **Why Static CMOS was Selected**:
  - Static CMOS provides full rail-to-rail active drive to downstream gates without threshold voltage degradation or unbuffered pass-transistor loading.

---

### MATHEMATICAL EQUATIONS
$$\text{Static XOR}: p = \text{AOI21}(a, b, \text{NOR2}(a, b)) = \overline{a\cdot b + \overline{a+b}} = a \oplus b$$

---

### MEASURED RESULTS
- Static XOR (`xor2.sp`): **[TO BE MEASURED]**
- TG XOR (`xor2_tg.sp`): **[TO BE MEASURED]**

---

### SOURCE FILES
- `02_spice/gates/xor2.sp`, `02_spice/alternatives/xor2_tg.sp`, `02_spice/testbenches/tb_xor_comp.sp`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "XOR2 Topology Selection: Static CMOS vs. Transmission Gate".
Header category: "PART I: ARCHITECTURAL TRADE-OFF STUDY".
Background: Deep Navy (#0F172A).
Left Content Card:
- Static CMOS XOR (10T): NOR2 + AOI21 | tpd = [TO BE MEASURED], Pavg = [TO BE MEASURED], Full Rail Drive
- Transmission Gate XOR (8T): 2 INVs + 2 TGs | tpd = [TO BE MEASURED], Pavg = [TO BE MEASURED], Pass-Through
Right Image Frame:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
