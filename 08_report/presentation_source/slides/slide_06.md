# Slide 06: CLA Mathematical Foundation & Stack-2 Logic

- **SLIDE NUMBER**: 06
- **SLIDE TITLE**: Carry Look-Ahead Logic Formulation with Series Stack $\le 2$
- **PURPOSE**: Show the Boolean derivations and structural decomposition keeping all transistor stacks $\le 2$.
- **KEY MESSAGE**: Replacing $p_i$ with $t_i = a_i + b_i$ in carries and factoring with 2-bit groups eliminates tall stacks and saves 24 transistors.

---

### CONTENT TO INCLUDE
- **Bit-Level Functions**:
  - Generate: $g_i = a_i \cdot b_i$
  - Transmit (Kill-bar): $t_i = a_i + b_i$
  - Propagate: $p_i = a_i \oplus b_i$
- **The $t_i$ vs. $p_i$ Boolean Proof**:
  $$c_{i+1} = g_i + p_i \cdot c_i \equiv g_i + t_i \cdot c_i$$
  - When $a_i = b_i = 1$, $p_i = 0$ while $t_i = 1$. However, $g_i = a_i \cdot b_i = 1$, so $g_i + t_i \cdot c_i = 1 + c_i = 1$.
  - Computing $t_i = a_i + b_i$ requires only a single 4T NOR2 gate (plus inverter), saving 6 transistors per bit vs 10T XOR2!
- **2-Bit Group Generators & Transmitters**:
  $$G_{21} = g_2 + t_2 \cdot g_1 \quad | \quad T_{21} = t_2 \cdot t_1$$
  $$G_{32} = g_3 + t_3 \cdot g_2 \quad | \quad T_{32} = t_3 \cdot t_2$$
- **Carry Expressions Factored for Stack $\le 2$**:
  - $c_1 = \overline{\overline{a_0 \cdot b_0 + c_0 \cdot (a_0 + b_0)}} = \text{INV}(\text{MAJ}(a_0, b_0, c_0))$ [10T MAJ + 2T INV]
  - $c_2 = \overline{\overline{G_{21}} \cdot \overline{T_{21}} + c_0 \cdot (\dots)} = \text{OAI21}(\overline{G_{21}}, \overline{T_{21}}, \overline{c_0})$ [6T OAI21]
  - $c_3 = \text{INV}(\text{AOI21}(G_{21}, T_{21}, c_0))$ [6T AOI21 + 2T INV]
  - $c_4 = \text{OAI21}(\overline{G_{32}}, \overline{T_{32}}, \overline{c_2})$ [6T OAI21]
- **Sum Generation**:
  - $s_i = p_i \oplus c_i = \text{AOI22}(\overline{p_i}, \overline{c_i}, p_i, c_i)$ [8T AOI22]

---

### MATHEMATICAL EQUATIONS
$$\begin{aligned}
c_1 &= \text{INV}(\text{MAJ}(a_0, b_0, c_0)) \\
c_2 &= \text{OAI21}(\overline{G_{21}}, \overline{T_{21}}, \overline{c_0}) \\
c_3 &= \text{INV}(\text{AOI21}(G_{21}, T_{21}, c_0)) \\
c_4 &= \text{OAI21}(\overline{G_{32}}, \overline{T_{32}}, \overline{c_2}) \\
s_i &= \text{AOI22}(\overline{p_i}, \overline{c_i}, p_i, c_i)
\end{aligned}$$

---

### ACTUAL PROJECT RESULTS
- Maximum series stack: **strictly 2 transistors**.
- Total carry generator transistors: 58T (96T with parallel copies).
- Carry generator verification: 6,656 points tested $\implies$ 0 errors (`logs/m2/carry_func.log`).

---

### SOURCE FILES
- `02_spice/cla/carry4.sp`
- `02_spice/cla/sum.sp`
- `08_report/equations.md`

---

### EVIDENCE TO ATTACH
- [IMAGE PLACEHOLDER: 2-level carry generator schematic, right side, 50% width, path: `07_figures/m2/sch_carry4.png`]

---

### SPEAKER NOTES
"Slide 6 illustrates our mathematical decomposition. Conventional CLA carry formulas require up to 5-input AND-OR trees, resulting in series stacks of 4 or 5 NMOS transistors, which is unacceptable in 180nm. We solved this with two techniques: First, we used transmit t_i instead of propagate p_i, saving 6 transistors per bit. Second, we grouped carries into 2-bit slices: G21, T21, G32, T32. This allows c2 and c4 to be implemented as single 6T OAI21 gates, c3 as a 6T AOI21 plus inverter, and c1 using a 10T mirror carry gate. Every series stack in the adder is strictly 2 transistors."

---

### GEMINI SLIDE PROMPT
```text
Create a clean 16:9 widescreen slide titled "Carry Look-Ahead Logic Formulation with Series Stack <= 2".
Header category: "PART I: MATHEMATICAL FOUNDATION".
Background: Deep Navy (#0F172A).
Layout: Left column Boolean derivations & proofs (48% width), Right column circuit schematic (48% width).
Left Content Card:
- Fundamental Signal Definitions:
  * Generate: gi = ai . bi
  * Transmit: ti = ai + bi  (1 NOR2 = 4T)
  * Propagate: pi = ai ^ bi (1 XOR2 = 10T)
- The Transmit Identity Proof:
  * gi + pi.ci = gi + ti.ci (differs only when ai=bi=1 where gi=1 dominates)
  * Benefit: Saves 6T per bit (24T total) and cuts input capacitance by 50%!
- 2-Bit Group Prefix Factoring (Stack <= 2):
  * G21 = g2 + t2.g1  |  T21 = t2.t1
  * G32 = g3 + t3.g2  |  T32 = t3.t2
- Stack-2 Gate Implementations:
  * c1 = INV(MAJ(a0, b0, c0))        [10T MAJ + 2T INV]
  * c2 = OAI21(~G21, ~T21, ~c0)      [6T OAI21]
  * c3 = INV(AOI21(G21, T21, c0))    [6T AOI21 + 2T INV]
  * c4 = OAI21(~G32, ~T32, ~c2)      [6T OAI21]
  * si = AOI22(~pi, ~ci, pi, ci)     [8T single-stage AOI22]
Right Image Frame:
[IMAGE PLACEHOLDER: Circuit schematic of the 2-level carry generator, file: 07_figures/m2/sch_carry4.png, aspect ratio 16:10]
Caption: "Xschem schematic of carry generator (c1..c4) using 2-bit group logic (Stack <= 2)."
```
