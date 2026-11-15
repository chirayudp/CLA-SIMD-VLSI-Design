# EC2.201 VLSI Design — Quick Viva Cheat Sheet
**Student**: Chirayu D P (Roll: 2025102013)  
**Topic**: Registered 4-bit CLA & 8-bit SIMD Adder (180nm CMOS)  

---

### 1. Key Performance Numbers (Memorize These!)

| Metric | Schematic | Post-Layout (PEX) | Notes |
|---|---|---|---|
| **Max Frequency ($f_{\max}$)** | **$1332\,\text{MHz}$** ($T_{\min} = 751\,\text{ps}$) | **$1017\,\text{MHz}$** ($T_{\min} = 983\,\text{ps}$) | Exceeds 1 GHz target in 180nm CMOS |
| **Comb. Path Delay ($t_{pd}$)** | $555.2\,\text{ps}$ | $732.1\,\text{ps}$ | Critical vector: $A=15, B=0, C_0: 0\to 1$ |
| **Clk-to-Q Delay ($t_{cq}$)** | $141.2\,\text{ps}$ (rise) / $124.7\,\text{ps}$ (fall) | $191.5\,\text{ps}$ / $158.0\,\text{ps}$ | Output DFF delay |
| **Setup Time ($t_{\text{setup}}$)** | $58.3\,\text{ps}$ | $79.1\,\text{ps}$ | Measured via 0.1 ps bisection |
| **Hold Time ($t_{\text{hold}}$)** | $24.5\,\text{ps}$ | $32.3\,\text{ps}$ | Margin: earliest out $212\,\text{ps} \gg 24.5\,\text{ps}$ |
| **Average Power ($P_{\text{avg}}$ @ 1GHz)** | $4.38\,\text{mW}$ | $6.08\,\text{mW}$ | Registered CLA4 |
| **PDP @ $f_{\max}$** | $3.25\,\text{pJ}$ | $4.55\,\text{pJ}$ | Energy per cycle |
| **SIMD Mode 0 Delay Penalty** | $+2.8\%$ | $+2.6\%$ | Compared to direct baseline CLA8 |
| **SIMD Mode 0 Power Penalty** | $+1.3\%$ | $+1.3\%$ | Low carry-gating overhead |
| **SIMD Mode 1 Power Reduction** | **$-11.9\%$** | **$-12.3\%$** | Carry propagation severed |
| **Chip Area (Registered CLA4)** | — | $220\,\mu\text{m} \times 44\,\mu\text{m}$ | $9,680\,\mu\text{m}^2$, pitch = $79\lambda$ |
| **Chip Area (SIMD8)** | — | $220\,\mu\text{m} \times 44\,\mu\text{m}$ | DRC 0, LVS Match |

---

### 2. Transistor Counts

- Inverter (`inv`): **2T** ($W_n = 10\lambda, W_p = 20\lambda$)
- NAND2 (`nand2`): **4T** ($W_n = 10\lambda, W_p = 10\lambda$)
- NOR2 (`nor2`): **4T** ($W_n = 5\lambda, W_p = 20\lambda$)
- AOI21 (`aoi21`): **6T**
- OAI21 (`oai21`): **6T**
- AOI22 (`aoi22`): **8T**
- Mirror Carry Gate (`maj`): **10T**
- XOR2 (Static CMOS): **10T** (NOR2 + AOI21) vs **8T** (TG alternative)
- Transmission Gate (`tg`): **2T**
- D Flip-Flop (`dff`): **20T base / 30T sized** (TG Master-Slave)
- Carry-Gating Cell (`cgate`): **8T**
- 4-Bit CLA Core (`cla4`): **150T base / 212T sized**
- Registered 4-Bit CLA (`cla4_reg`): **430T base / 632T sized** (9 input DFFs, 5 output DFFs)
- SIMD 8-Bit Adder (`simd8`): **432T** (212T + 8T + 212T)
- Direct 8-Bit CLA Baseline (`cla8`): **424T** (212T + 212T)

---

### 3. Quick Defense Cheat Sheet

1. **"Why max series stack $\le 2$?"**  
   Stack height $\ge 3$ severely degrades drive current ($I_D \propto 1/K_{\text{stack}}$), increases body effect, and blows up dynamic delay, especially in 180nm at 1.8V. By decomposing equations into AOI21, OAI21, and AOI22, we restrict all series stacks to at most 2 transistors while maintaining single/two-stage logic depth.

2. **"Why Static CMOS XOR over Transmission Gate XOR?"**  
   Static XOR provides full rail-to-rail voltage swing ($0\text{V} \leftrightarrow 1.8\text{V}$), zero static leakage, robust noise margins ($NM_L = 0.72\text{V}, NM_H = 0.76\text{V}$), and inherent buffering. TG XOR (8T) suffers from $V_{th}$ threshold loss, floating nodes during switching, and cannot drive load capacitance without external inverters.

3. **"What is the input pin asymmetry in NOR2?"**  
   Input B (adjacent to output) is $22.3\%$ faster than Input A ($56.35\,\text{ps}$ vs $72.56\,\text{ps}$) because the intermediate diffusion node is precharged. Critical paths are mapped to Input B.

4. **"How did you verify SPICE netlists?"**  
   We performed exhaustive functional simulation:
   - 7 primitive gates: all 16 input vectors (112 samples) $\to$ 0 errors.
   - Carry generator: all 512 input vectors (6,656 samples) $\to$ 0 errors.
   - CLA4 core: all 512 input vectors (10,240 samples) $\to$ 0 errors.
   - Every checker was also run with inverted expected values (negative testing), flagging 100% of errors to prove true assertion enforcement.

5. **"What is the carry gating topology?"**  
   $c_{in1} = c_4 \cdot \overline{\text{mode}} = \text{INV}(\text{NAND2}(c_4, \text{INV}(\text{mode})))$ ($8\text{T}$). In Mode 1, $c_{in1}$ is clamped to $0\text{V}$, stopping ripple carry and saving $12.3\%$ power in the upper half.
