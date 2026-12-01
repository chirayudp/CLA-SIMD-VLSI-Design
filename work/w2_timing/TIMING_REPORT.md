# Task T2 — Part I.9–I.11 Critical-Path & Timing Audit Report

**Project:** Reconfigurable 8-Bit SIMD Carry-Lookahead Adder (180 nm CMOS, $V_{DD} = 1.8\,\text{V}$, $T = 27^\circ\text{C}$)  
**Student:** Chirayu D P (`2025102013`), EC2.201 VLSI Design — IIIT Hyderabad  
**Author:** `worker-2-timing` (Critical-Path & Timing Engineer)  
**Verification Script:** [run_timing_audit.py](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-2-timing-47a8ce50/work/w2_timing/run_timing_audit.py)  
**Raw Data & Logs:** [timing_audit_results.json](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-2-timing-47a8ce50/work/w2_timing/timing_audit_results.json), [audit_stdout.log](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-2-timing-47a8ce50/work/w2_timing/audit_stdout.log), and `work/w2_timing/logs/*.log`

---

## 1. Executive Summary & Measurement Methodology

All schematic (`cla4`, `dff`, `cla4_reg`) and freshly extracted post-layout (`cla4_pex`, `dff_pex`, `cla4_reg_pex`) simulations were executed in `ngspice-42` under identical operating conditions (`02_spice/lib/common.sp`: TSMC 180 nm BSIM3v3.2, $V_{DD} = 1.8\,\text{V}$, $\text{temp} = 27^\circ\text{C}$, $\lambda = 0.09\,\mu\text{m}$, $50\,\text{ps}$ input ramps, and $20\lambda/10\lambda$ inverter loads on every output `s0..s3, c4` / `qs0..qs3, qc4`). Propagation delays ($t_{pLH}$ and $t_{pHL}$) are measured from the $50\%\,V_{DD}$ ($0.9\,\text{V}$) input crossing to the **last** $50\%\,V_{DD}$ ($0.9\,\text{V}$) output crossing (`cross=last`), while `cross=1` is simultaneously recorded to detect dynamic glitches.

Key findings:
1. **The handout example vector (`A=1111, B=0000, C0: 0->1`) is NOT the worst-case path**:
   - In combinational `cla4`, `F,0,0 -> F,0,1` yields $321.97\,\text{ps}$ (`s3` $t_{pHL}$) schematic / $409.51\,\text{ps}$ post-layout, whereas the true worst-case transition (`7,C,0 -> B,3,1`) reaches **$487.20\,\text{ps}$** (`s3` $t_{pLH}$) schematic (**$+51.3\%$**) and **$603.80\,\text{ps}$** post-layout (**$+47.4\%$**).
   - In registered `cla4_reg`, `F,0,0 -> F,0,1` has $217.1\,\text{ps}$ (sch) / $273.5\,\text{ps}$ (post) of unused setup margin at $T_{\min,\text{sim}}$, whereas `7,A,0 -> B,3,1` (`s3` $t_{pLH}$) sets the hard ceiling at **$T_{\min,\text{sim}} = 751\,\text{ps}$ ($1331.56\,\text{MHz}$)** schematic and **$983\,\text{ps}$ ($1017.29\,\text{MHz}$)** post-layout.
2. **Literal handout formula vs. $T_{\min,\text{sim}}$**:
   - The literal handout formula $f_{\max} = \frac{1}{t_{pd,\max} + t_{su} + t_h}$ predicts $637.94\,\text{ps}$ ($1567.55\,\text{MHz}$) schematic and $845.74\,\text{ps}$ ($1182.40\,\text{MHz}$) post-layout—optimistic by $17.7\%$ and $16.2\%$ respectively—because it **omits launching $t_{cq}$** ($141\text{--}191\,\text{ps}$) and **erroneously includes $t_h$** ($24.5\text{--}32.3\,\text{ps}$).
   - Standard STA ($t_{cq} + t_{pd,\max} + t_{su}$) reconciles with $T_{\min,\text{sim}}$ once three real circuit effects measured in SPICE are included: (i) actual combinational slew rate ($>250\,\text{ps}$ vs. $50\,\text{ps}$ DFF testbench ramp), (ii) master-latch `Xt1` keeper contention on `s3` when $T/2 < t_{\text{arrival}}(s_3)$, and (iii) setup-induced $t_{cq}$ pushout ($318.69\,\text{ps}$ sch / $440.87\,\text{ps}$ post at $T_{\min,\text{sim}}$).

---

## 2. Why the Handout Example (`A=1111, B=0000, C0: 0->1`) Misses the True Worst Case

### 2.1 Gate-by-Gate Boolean & Transistor-Stack Analysis (`02_spice/lib/cla.sp`)

Inspecting `02_spice/lib/cla.sp`, the 212T 2-level grouped CLA core (`cla4`) implements:
- **`pg0` (bit 0, 12T) & `pg` (bits 1..3, 24T each)**:
  $$tb_i = \overline{a_i + b_i}\;(\text{NOR2}), \quad gb_i = \overline{a_i b_i}\;(\text{NAND2}, i\ge 1), \quad p_i = \overline{a_i b_i + tb_i} = a_i \oplus b_i\;(\text{AOI21}), \quad pb_i = \overline{p_i}\;(\text{INV})$$
- **`carry4` (96T)**:
  $$c_{1b} = \overline{\text{MAJ}(a_0,b_0,c_0)}, \quad c_1 = \overline{c_{1b}}, \quad c_2 = \overline{(tb_1 + c_{1b})\,gb_1}, \quad c_{2b} = \overline{c_2}$$
  $$G_{21} = \overline{(tb_2 + gb_1)\,gb_2}, \quad T_{21} = \overline{tb_2 + tb_1}, \quad G_{32} = \overline{(tb_3 + gb_2)\,gb_3}, \quad T_{32} = \overline{tb_3 + tb_2}$$
  $$c_{3b} = \overline{G_{21} + T_{21} c_1}, \quad c_3 = \overline{c_{3b}}, \quad c_{4b} = \overline{G_{32} + T_{32} c_2}, \quad c_4 = \overline{c_{4b}}$$
- **`sum` (8T each)**:
  $$s_i = \overline{pb_i c_{ib} + p_i c_i} = p_i \oplus c_i\;(\text{AOI22})$$

Why **`A=1111, B=0000, C0: 0->1` (`F,0,0 -> F,0,1`)** under-exercises `cla4`:
1. Since $a_i = 1, b_i = 0$ on all bits $i \in \{0..3\}$ both before and after the transition, $tb_i = 0$, $gb_i = 1$, $p_i = 1$, and $pb_i = 0$ remain **completely static**.
2. Consequently, `T21 = 1`, `T32 = 1`, `G21 = 0`, and `G32 = 0` are **also static**—neither `pg0`/`pg` nor the group-PG gates switch!
3. Only `c0` switches (`0 -> 1`), propagating through:
   - `s3` ($t_{pHL}$): `c0 -> c1b(maj fall) -> c1(inv rise) -> c3b(aoi21 fall) -> c3(inv rise) -> s3(aoi22 fall)` — **5 stages**, ending on a fast NMOS pull-down (`aoi22` fall).
   - `c4` ($t_{pLH}$): `c0 -> c1b(maj fall) -> c2(oai21 rise) -> c4b(aoi21 fall) -> c4(inv rise)` — only **4 stages** (`c2` taps `c1b` directly without waiting for `c1`).

### 2.2 Deriving the True Worst-Case Critical Path (`7,C,0 -> B,3,1` / `7,A,0 -> B,3,1` / `6,A,0 -> 3,B,1`)

To maximize delay in `cla4`, a transition must:
1. **Sensitize a slow `nor2` rising edge on `tb2`** ($(a_2, b_2) \to (0,0)$ from $(1,0)$ or $(1,1)$): `nor2` has 2 series PMOS devices ($W_p = 20\lambda$), making its $0 \to 1$ transition much slower than `c0 -> c1b` (a 3× parallel `maj` gate).
2. **Force `G21` ($1 \to 0$) and `T21` ($1 \to 0$) through `oai21` / `nor2`**, while `gb1 = 0` ($a_1=b_1=1$) and `gb2 = 1`: when `tb2` rises $0 \to 1$, $(tb_2 + gb_1) \cdot gb_2$ transitions $0 \to 1$, pulling `G21` down through 2 series NMOS devices in `oai21` (`Xg21`, 1× sized).
3. **Trigger a slow PMOS-stack rising edge on `c3b` (`aoi21` rise, 2 series PMOS)** once both `G21` and `T21` fall, followed by `c3` falling (`inv` x3) and a **slow PMOS-stack rising edge on `s3` (`aoi22` rise, 2 series PMOS)**.

This **6-stage path** (`a2/b2 -> tb2[LH] -> G21/T21[HL] -> c3b[LH] -> c3[HL] -> s3[LH]`) contains **three slow 2-series-PMOS pull-up stages** (`nor2` rise, `aoi21` rise, `aoi22` rise) and is sensitized by transitions ending in `B,3,1` (`A=1011, B=0011, C0=1`) or `3,B,1` (`A=0011, B=1011, C0=1`) from initial states with $a_2+b_2=1$ and $g_1=1$ (`7,C,0`, `7,A,0`, `6,A,0`).

### 2.3 SPICE-Verified Internal Stage-by-Stage Node Timestamps (`cla4` & `cla4_pex`)

Measured $50\%\,V_{DD}$ ($0.9\,\text{V}$) crossing times (ps after input 50% crossing) from `internal_trace_{sch,post}.log`:

| Transition | Mode | `tb2` | `c1b` | `c1` | `g21` | `t21` | `c3b` | `c3` | `s3` ($t_{pd}$) | `s3` Slew (10–90%) | `c4` ($t_{pd}$) |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **`F,0,0 -> F,0,1`** (Handout) | Sch | static | 59.71 | 143.49 | static | static | 215.51 | 260.09 | **321.97** (HL) | 100.47 | 287.61 (LH) |
| **`0,0,0 -> F,0,1`** (All-PG) | Sch | 81.66 | 63.10 | 133.78 | static | 190.88 | 272.12 | 314.00 | static (`1`) | — | 318.92 (LH) |
| **`7,A,0 -> B,3,1`** (True Crit) | Sch | **92.60** | 36.50 | 86.70 | **191.50** | **211.20** | **355.30** | **396.70** | **484.40** (LH) | **167.10** | 312.60 (HL) |
| **`6,A,0 -> 3,B,1`** (All-5 Out) | Sch | 92.60 | 42.50 | 93.00 | 191.60 | 211.40 | 356.10 | 398.00 | 481.70 (LH) | 166.70 | 312.70 (HL) |
| **`F,0,0 -> F,0,1`** (Handout) | Post | static | 68.23 | 185.66 | — | — | 276.38 | 340.79 | **409.51** (HL) | 106.27 | 347.58 (LH) |
| **`0,0,0 -> F,0,1`** (All-PG) | Post | 108.97 | 72.64 | 175.04 | — | — | 341.92 | 402.56 | static (`1`) | — | 400.81 (LH) |
| **`7,A,0 -> B,3,1`** (True Crit) | Post | **127.10** | 40.50 | 118.10 | — | — | **445.60** | **505.80** | **601.00** (LH) | **172.30** | 403.00 (HL) |
| **`6,A,0 -> 3,B,1`** (All-5 Out) | Post | 127.20 | 47.30 | 125.40 | — | — | 446.60 | 507.30 | 600.50 (LH) | 172.40 | 403.10 (HL) |

*(Note: `s3` in `comb_cla4` for `7,A,0->B,3,1` is `480.70 ps` sch / `599.30 ps` post due to prior vector steady-state settling; `7,C,0->B,3,1` reaches `487.20 ps` sch / `603.80 ps` post because both `a2` and `b2` fall $1\to 0$ simultaneously in `nor2`.)*

---

## 3. Part I.9 Combinational Timing Audit (`cla4` vs `cla4_pex`)

Tested across 97 vectors (`485/485` functional samples PASS, `0` errors in both `cla4` and `cla4_pex`), covering the handout vector (both polarities), zero-to-propagate transitions, all 12 `screen_worst.json` pairs in both forward and reverse directions, `CRIT`, and 16 `RAND` vectors.

### 3.1 Handout Vector (`F,0,0 <-> F,0,1`) Across All Outputs

| Output | Polarity in `F,0,0 -> F,0,1` | `cla4` Sch (ps) | `cla4_pex` Post (ps) | Polarity in `F,0,1 -> F,0,0` | `cla4` Sch (ps) | `cla4_pex` Post (ps) |
|---|---:|---:|---:|---:|---:|---:|
| **`s0`** | $t_{pHL}$ (`1->0`) | 57.60 | 60.88 | $t_{pLH}$ (`0->1`) | 60.18 | 62.73 |
| **`s1`** | $t_{pHL}$ (`1->0`) | 218.55 | 270.27 | $t_{pLH}$ (`0->1`) | 278.39 | 337.87 |
| **`s2`** | $t_{pHL}$ (`1->0`) | 242.00 | 290.92 | $t_{pLH}$ (`0->1`) | 259.92 | 307.10 |
| **`s3`** | $t_{pHL}$ (`1->0`) | **321.97** | **409.51** | $t_{pLH}$ (`0->1`) | **395.26** | **495.16** |
| **`c4`** | $t_{pLH}$ (`0->1`) | 287.61 | 347.58 | $t_{pHL}$ (`1->0`) | 316.67 | 378.04 |

### 3.2 True Worst-Case $t_{pLH}$ and $t_{pHL}$ Per Output (`s0..s3, c4`)

| Output | `cla4` Sch Max $t_{pLH}$ (ps) | Triggering Vector (`Sch`) | `cla4` Sch Max $t_{pHL}$ (ps) | Triggering Vector (`Sch`) | `cla4_pex` Post Max $t_{pLH}$ (ps) | Triggering Vector (`Post`) | `cla4_pex` Post Max $t_{pHL}$ (ps) | Triggering Vector (`Post`) | Hazards (Sch/Post) |
|---|---:|---|---:|---|---:|---|---:|---|---:|
| **`s0`** | 351.70 | `6,A,0 -> 7,C,0` | 377.76 | `F,0,0 -> 0,0,0` | 426.80 | `6,A,0 -> 7,C,0` | 459.16 | `F,0,0 -> 0,0,0` | 18 / 15 |
| **`s1`** | 376.00 | `4,4,0 -> B,8,0` | 410.95 | `F,0,0 -> 0,0,0` | 458.10 | `0,0,1 -> F,0,0` | 506.59 | `F,0,0 -> 0,0,0` | 10 / 11 |
| **`s2`** | 372.90 | `0,0,1 -> F,0,0` | 413.47 | `F,0,0 -> 0,0,0` | 465.00 | `B,8,0 -> 2,D,0` | 518.87 | `F,0,0 -> 0,0,0` | 6 / 6 |
| **`s3`** | **487.20** | **`7,C,0 -> B,3,1`** | **455.80** | **`3,B,1 -> 6,A,0`** | **603.80** | **`7,C,0 -> B,3,1`** | **578.40** | **`3,B,1 -> 6,A,0`** | 2 / 2 |
| **`c4`** | 332.90 | `0,0,0 -> F,1,0` | 335.00 | `F,1,0 -> F,0,0` | 410.00 | `0,0,0 -> F,1,0` | 415.70 | `7,C,0 -> B,3,1` | 0 / 0 |

**Top-5 Slowest Combinational Transitions (`s3` dominates):**
1. `7,C,0 -> B,3,1` (`s3` LH): **487.20 ps** (Sch) / **603.80 ps** (Post)
2. `6,A,0 -> 3,B,1` (`s3` LH, all 5 outputs switch): **481.50 ps** (Sch) / **600.30 ps** (Post)
3. `7,A,0 -> B,3,1` (`s3` LH): **480.70 ps** (Sch) / **599.30 ps** (Post)
4. `E,3,1 -> 3,A,1` (`s3` LH): **479.40 ps** (Sch) / **596.80 ps** (Post)
5. `6,D,0 -> B,3,1` (`s3` LH): **472.60 ps** (Sch) / **589.80 ps** (Post)
*(Slowest falling transition: `3,B,1 -> 6,A,0` `s3` HL = **455.80 ps** Sch / **578.40 ps** Post.)*

---

## 4. DFF Characterization & Polarity Asymmetry (`dff` vs `dff_pex`)

Measured with `wo=1, nl=1` ($20\lambda/10\lambda$ load inverter) at $V_{DD} = 1.8\,\text{V}, 27^\circ\text{C}$:

| Metric | `dff` Schematic (ps) | `dff_pex` Post-Layout (ps) | Notes |
|---|---:|---:|---|
| $t_{cq,r}$ (Q rising, settled `tdc=800p`) | **144.69** | **191.42** | $+32.3\%$ post-layout parasitic C |
| $t_{cq,f}$ (Q falling, settled `tdc=800p`) | **124.66** | **157.98** | $+26.7\%$ post-layout parasitic C |
| $t_{su,r}$ (D rising, 10% $t_{cq}$ criterion, $50\,\text{ps}$ slew) | **14.88** ($t_{cq}=159.10$) | **22.49** ($t_{cq}=210.56$) | Functional cliff: $-4.69$ (Sch) / $-6.65$ (Post) |
| $t_{su,f}$ (D falling, 10% $t_{cq}$ criterion, $50\,\text{ps}$ slew) | **58.29** ($t_{cq}=137.10$) | **79.14** ($t_{cq}=173.73$) | Functional cliff: $24.79$ (Sch) / $32.06$ (Post) |
| $t_{su,r}$ at **$200\,\text{ps}$ D slew** (10% $t_{cq}$) | **42.09** | **46.78** | **$+27.21\,\text{ps}$** (Sch) / **$+24.29\,\text{ps}$** (Post) vs. $50\,\text{ps}$ slew |
| $t_{su,f}$ at **$200\,\text{ps}$ D slew** (10% $t_{cq}$) | **86.82** | **104.79** | **$+28.53\,\text{ps}$** (Sch) / **$+25.65\,\text{ps}$** (Post) vs. $50\,\text{ps}$ slew |
| $t_{h,r}$ (1 captured, D falls after CLK, 10% $t_{cq}$) | **-7.03** | **-8.64** | Negative hold margin |
| $t_{h,f}$ (0 captured, D rises after CLK, 10% $t_{cq}$) | **24.46** | **32.30** | Positive hold requirement |

**Physical Reason for $t_{su,f} \gg t_{su,r}$ and $t_{h,r} < 0 < t_{h,f}$ (`02_spice/lib/dff.sp`)**:  
In `dff`, local clock buffers `Xck1` (`clk -> cb`) and `Xck2` (`cb -> ci`) introduce one inverter delay ($\sim 35\,\text{ps}$) between `cb` falling and `ci` rising at the rising clock edge. Therefore, the input transmission gate `Xt1(d, m1, cb, ci)` turns **off its NMOS (`cn=cb`) first** while its **PMOS (`cp=ci`) remains ON for one extra inverter delay**.
- When `D` rises (`pol=1`), `Xt1`'s PMOS strongly charges `m1` toward $V_{DD}$ throughout that extra window, giving a small $t_{su,r}$ ($14.88\,\text{ps}$) and negative $t_{h,r}$ ($-7.03\,\text{ps}$).
- When `D` falls (`pol=0`), `Xt1`'s NMOS turns off first and the remaining PMOS cannot pull `m1` below $|V_{tp}| \approx 0.39\,\text{V}$, requiring `D` to arrive earlier ($t_{su,f} = 58.29\,\text{ps}$) and stay low longer ($t_{h,f} = 24.46\,\text{ps}$).

---

## 5. Part I.10 Registered `cla4_reg` vs `cla4_reg_pex` & Full $T_{\min,\text{sim}}$ Reconciliation

### 5.1 Registered Simulation Results (`78` vectors = `390` samples; verified with `+rev(SW)` & `120` random vectors)

| Metric | `cla4_reg` Schematic | `cla4_reg_pex` Post-Layout | Notes |
|---|---:|---:|---|
| Minimum passing period $T_{\min,\text{sim}}$ | **751 ps** (`0/390` err) | **983 ps** (`0/390` err) | Also `0` err on `+rev(SW)` & `0/600` on 120 rand |
| Maximum simulated frequency $f_{\max,\text{sim}} = 1/T_{\min,\text{sim}}$ | **1331.56 MHz** | **1017.29 MHz** | — |
| Failing period $T_{\min,\text{sim}} - 1\,\text{ps}$ | **750 ps** (`1/390` err) | **982 ps** (`1/390` err) | Fails **`qs3`** on **`7,A,0 -> B,3,1`** (`0.0049 V` sch, `0.0038 V` post vs `1`) |
| `7,A,0 -> B,3,1` at $T=1500\,\text{ps}$: `tcq_launch` / `tpd` / `clk-to-out` | `141.19` / `489.90` / `631.09 ps` | `187.11` / `769.84` / `956.95 ps` | Output `Xfs3` `tcq_capture`: `144.49 ps` (sch) / `191.07 ps` (post) |
| `7,A,0 -> B,3,1` at $T_{\min,\text{sim}}$: `tcq_launch` / `tpd` / `clk-to-out` | `141.23` / `555.19` / **`696.42 ps`** | `187.13` / `734.30` / **`921.43 ps`** | `tcq_max` (other bits): `187.94 ps` (sch) / `252.33 ps` (post) |
| Setup margin before capturing clock edge ($T_{\min} - \text{clk-to-out}$) | **54.58 ps** | **61.57 ps** | At $T_{\min}-1$: `53.60 ps` (sch) / `60.60 ps` (post) |
| Output FF `Xfs3` `tcq_capture` at $T_{\min,\text{sim}}$ | **318.69 ps** (`2.20×` nominal) | **440.87 ps** (`2.30×` nominal) | At $T_{\min}-1$: `Xfs3` fails to cross $0.9\,\text{V}$ |
| Handout `F,0,0 -> F,0,1` at $T_{\min,\text{sim}}$ (`c4` LH) | `167.4` / `366.5` / `533.9 ps` | `225.9` / `483.6` / `709.5 ps` | Spare setup margin: **`217.1 ps`** (sch) / **`273.5 ps`** (post) |

### 5.2 Quantitative Reconciliation: $T_{\min,\text{sim}}$ vs. STA vs. Literal Handout Formula

| Formula / Model | Schematic $T$ (ps) / $f_{\max}$ (MHz) | Delta vs. `751 ps` | Post-Layout $T$ (ps) / $f_{\max}$ (MHz) | Delta vs. `983 ps` |
|---|---:|---:|---:|---:|
| **1. True Simulated $T_{\min,\text{sim}}$** | **751.00 ps** / **1331.56 MHz** | — | **983.00 ps** / **1017.29 MHz** | — |
| **2. Literal Handout Formula** $\frac{1}{t_{pd,\max,\text{reg}} + t_{su,f} + t_{h,f}}$ | 637.94 ps / 1567.55 MHz | **-113.06 ps** (+17.7%) | 845.74 ps / 1182.40 MHz | **-137.26 ps** (+16.2%) |
| **3. Literal Handout Formula (Comb $t_{pd,\max}$)** | 569.95 ps / 1754.54 MHz | **-181.05 ps** (+31.8%) | 715.24 ps / 1398.13 MHz | **-267.76 ps** (+37.4%) |
| **4. STA (50 ps ramp matched $t_{su,r}$)**: $\text{clk2out} + t_{su,r}$ | 711.30 ps / 1405.88 MHz | **-39.70 ps** | 943.92 ps / 1059.41 MHz | **-39.08 ps** |
| **5. STA (200 ps slew $t_{su,r}$)**: $\text{clk2out} + t_{su,r,200}$ | **738.51 ps** / **1354.08 MHz** | **-12.49 ps** | **968.21 ps** / **1032.83 MHz** | **-14.79 ps** |
| **6. STA (worst $t_{su,f}$)**: $\text{clk2out} + t_{su,f}$ | 754.71 ps / 1325.01 MHz | **+3.71 ps** | 1000.57 ps / 999.43 MHz | **+17.57 ps** |

**Four Physical Reasons Explaining Every Picosecond of Difference:**
1. **Why the literal handout formula ($1/(t_{pd,\max}+t_{su}+t_h)$) fails by 16–18%**: In synchronous STA, the clock period constraint is $T \ge t_{cq} + t_{pd,\text{comb}} + t_{su}$; hold time $t_h$ constrains the *minimum* short-path delay ($t_{cq,\min} + t_{cd,\min} \ge t_h$), not $T_{\min}$. Omitting $t_{cq}$ ($141.2\text{--}187.1\,\text{ps}$) and substituting $t_h$ ($24.5\text{--}32.3\,\text{ps}$) underestimates $T_{\min}$ by $t_{cq} - t_h \approx 113\text{--}137\,\text{ps}$.
2. **Input slew degradation on `Xfs3` ($+24\text{--}27\,\text{ps}$)**: Standalone `dff_setup.sp` uses a fast $50\,\text{ps}$ ramp, giving $t_{su,r} = 14.88\,\text{ps}$ (sch) / $22.49\,\text{ps}$ (post). Inside `cla4_reg`, `s3` is driven by a 1× `aoi22` gate with a $>250\,\text{ps}$ 10–90% transition (`256.97 ps` at $T=751\,\text{ps}$). Increasing DFF input slew from $50\,\text{ps}$ to $200\,\text{ps}$ alone raises $t_{su,r}$ to $42.09\,\text{ps}$ (sch) / $46.78\,\text{ps}$ (post), closing nearly two-thirds of the $39\,\text{ps}$ gap between Row 4 and Row 1!
3. **Transparent master-latch `Xt1` loading when $T/2 < t_{\text{arrival}}(s_3)$**: In `cla4_reg` schematic, `clk-to-out` on `7,A,0 -> B,3,1` is $631.09\,\text{ps}$ at $T=1500\,\text{ps}$ ($T/2 = 750\,\text{ps}$, so `Xfs3`'s `Xt1` opens *after* `s3` crosses $0.9\,\text{V}$), but increases by **$+65.33\,\text{ps}$** to $696.42\,\text{ps}$ at $T=751\,\text{ps}$ ($T/2 = 375.5\,\text{ps}$, so `Xt1` is already ON and `s3` must charge `m1` against the master-latch feedback keeper `Xi2/Xt2`).
4. **10% $t_{cq}$ setup criterion vs. functional capture cliff**: At $T_{\min,\text{sim}}$ ($751\,\text{ps}$ sch / $983\,\text{ps}$ post), `Xfs3` operates well past its 10% $t_{cq}$ degradation threshold—its capture `tcq` is pushed out to $318.69\,\text{ps}$ (`2.20×` nominal) schematic and $440.87\,\text{ps}$ (`2.30×` nominal) post-layout, still comfortably settling before the check at $t_{n+1} + 0.9T$ ($675.9\,\text{ps}$ / $884.7\,\text{ps}$). Reducing $T$ by just $1\,\text{ps}$ ($53.60\,\text{ps}$ sch / $60.60\,\text{ps}$ post margin) prevents `m1` from regenerating before `Xt1` closes, causing complete capture failure (`qs3 = 0.0049 V` / `0.0038 V`).

---

## 6. Artifact Index

- [run_timing_audit.py](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-2-timing-47a8ce50/work/w2_timing/run_timing_audit.py) — Self-contained Part I.9–I.11 verification & reconciliation script
- [timing_audit_results.json](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-2-timing-47a8ce50/work/w2_timing/timing_audit_results.json) — Complete structured JSON dataset
- [audit_stdout.log](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-2-timing-47a8ce50/work/w2_timing/audit_stdout.log) — Full execution summary log
- `work/w2_timing/decks/*.sp` & `work/w2_timing/logs/*.log` — All generated NGSPICE decks and raw simulation logs
