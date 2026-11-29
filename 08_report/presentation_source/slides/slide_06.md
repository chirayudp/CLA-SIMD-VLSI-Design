# Slide 06: CLA Mathematical Foundation & Stack-2 Logic

- **SLIDE NUMBER**: 06
- **SLIDE TITLE**: Carry Look-Ahead Logic Formulation with Series Stack $\le 2$
- **PURPOSE**: Show the Boolean derivations and structural decomposition keeping all transistor stacks $\le 2$.
- **KEY MESSAGE**: Replacing $p_i$ with $t_i = a_i + b_i$ in carry equations and factoring with 2-bit groups restricts all transistor stacks to $\le 2$.

---

### CONTENT TO INCLUDE
- **Bit-Level Functions**:
  - Generate: $g_i = a_i \cdot b_i$, Transmit: $t_i = a_i + b_i$, Propagate: $p_i = a_i \oplus b_i$.
- **The $t_i$ vs. $p_i$ Boolean Proof**:
  $$c_{i+1} = g_i + p_i \cdot c_i \equiv g_i + t_i \cdot c_i$$
  - Computing $t_i = a_i + b_i$ uses a 4T NOR2 + 2T INV rather than a 10T XOR2 gate in carry generation.
- **2-Bit Group Generators & Transmitters**:
  $$G_{21} = g_2 + t_2 \cdot g_1 \quad | \quad T_{21} = t_2 \cdot t_1$$
  $$G_{32} = g_3 + t_3 \cdot g_2 \quad | \quad T_{32} = t_3 \cdot t_2$$
- **Carry & Sum Expressions (Stack $\le 2$)**:
  - $c_1 = \text{INV}(\text{MAJ}(a_0, b_0, c_0))$
  - $c_2 = \text{OAI21}(\overline{G_{21}}, \overline{T_{21}}, \overline{c_0})$
  - $c_3 = \text{INV}(\text{AOI21}(G_{21}, T_{21}, c_0))$
  - $c_4 = \text{OAI21}(\overline{G_{32}}, \overline{T_{32}}, \overline{c_2})$
  - $s_i = \text{AOI22}(\overline{p_i}, \overline{c_i}, p_i, c_i)$

---

### VERIFIED STRUCTURAL DETAILS
- Maximum series stack: **strictly $\le 2$ transistors** (verified statically across `carry4.sp`, `pg.sp`, `pg0.sp`, `sum.sp`).
- Total carry generator transistors: 58T base (96T with D-17 sizing copies).
- Live carry verification results: **[TO BE MEASURED]**.

---

### SOURCE FILES
- `02_spice/cla/carry4.sp`, `02_spice/cla/sum.sp`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### GEMINI SLIDE PROMPT
```text
Create a clean 16:9 widescreen slide titled "Carry Look-Ahead Logic Formulation with Series Stack <= 2".
Header category: "PART I: MATHEMATICAL FOUNDATION".
Background: Deep Navy (#0F172A).
Layout: Left column Boolean derivations (48% width), Right column schematic placeholder (48% width).
Left Content Card:
- gi = ai . bi, ti = ai + bi, pi = ai ^ bi
- Transmit identity: gi + pi.ci = gi + ti.ci
- 2-bit groups: G21 = g2 + t2.g1, T21 = t2.t1; G32 = g3 + t3.g2, T32 = t3.t2
- c1 = INV(MAJ(a0,b0,c0)), c2 = OAI21(~G21,~T21,~c0), c3 = INV(AOI21(G21,T21,c0)), c4 = OAI21(~G32,~T32,~c2)
- si = AOI22(~pi,~ci,pi,ci)
Right Image Frame:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
