# Comprehensive Viva Q&A Bank (28 Technical Questions)

**Project:** Reconfigurable 8-Bit SIMD Carry-Lookahead Adder in 180 nm CMOS (`VDD = 1.8 V`)  
**Student:** Chirayu D P (`2025102013`), EC2.201 VLSI Design, IIIT Hyderabad  
**Scope:** Synchronized 100% with verified Tasks T1–T5 (`ngspice-42`, `Magic 8.3.105`, `Netgen 1.5.324`, `iverilog 12.0`, `Vivado 2025.2`).

---

## Category A: Technology, Sizing & Stack $\le 2$ Constraint

### Q1. Why did you size your standard inverter at $W_p/W_n = 20\lambda/10\lambda$ ($1.8\,\mu\text{m}/0.9\,\mu\text{m}$) with $L_n = L_p = 2\lambda$?
**Answer:**  
In `01_tech/TSMC_180nm.txt` (BSIM3v3.2 `LEVEL=8`), low-field electron mobility is $\mu_n = 280.63\,\text{cm}^2/(\text{V}\cdot\text{s})$ and hole mobility is $\mu_p = 115.69\,\text{cm}^2/(\text{V}\cdot\text{s})$, giving $\mu_n/\mu_p \approx 2.43$. Choosing $W_p/W_n = 2:1$ ($20\lambda/10\lambda$ at $\lambda = 0.09\,\mu\text{m}$, $L=2\lambda=0.18\,\mu\text{m}$) approximately equalizes pull-up and pull-down drive currents, centers the inverter switching threshold $V_M \approx V_{DD}/2 = 0.9\,\text{V}$, and yields balanced schematic delays in `logs/spice/tb_inv.log` ($t_{pHL}=33.08\,\text{ps}$, $t_{pLH}=37.01\,\text{ps}$, $t_{pd}=35.04\,\text{ps}$).

### Q2. Why does `nand2.sp` use $W_p=10\lambda, W_n=10\lambda$ whereas `nor2.sp` uses $W_p=20\lambda, W_n=5\lambda$?
**Answer:**  
We match worst-case pull-up and pull-down effective resistance to a unit $5\lambda/10\lambda$ ($W_n/W_p$) reference strength:
- In **`nand2`**, 2 PMOS are in parallel ($W_p=10\lambda$ each) and 2 NMOS are in series ($W_n=10\lambda$ each $\Rightarrow 5\lambda$ effective).
- In **`nor2`**, 2 PMOS are in series ($W_p=20\lambda$ each $\Rightarrow 10\lambda$ effective) and 2 NMOS are in parallel ($W_n=5\lambda$ each).  
This equalizes effective resistance while keeping gate capacitance compact.

### Q3. Why is the maximum series transistor stack strictly capped at $\le 2$, and what happens if you violate it with a flat expanded CLA?
**Answer:**  
A stack of $N$ series MOSFETs incurs $O(N^2)$ Elmore RC delay and body-effect $|V_{th}|$ elevation (`K1 = 0.581 V^{1/2}` NMOS, `0.548 V^{1/2}` PMOS). In our Task T1 benchmark (`comp4`), a **flat expanded CLA4 (`cla4_exp`, 152T, stack up to 5)** takes **`698.81 ps`** on `F,0,0 -> F,0,1` (`c4`) and has the **worst PDP (`177.02 fJ`)**—whereas our **2-bit grouped stack-$\le 2$ `cla4` (`212T`)** runs `c4` in **`287.61 ps`** and worst-case `s3` in **`483.90 ps`** (**30.8% faster** with **21.0% lower PDP** of `139.77 fJ`), while also enabling reliable undervoltage scaling down to `0.60 V`.

### Q4. How did you enforce Design Decision D-17 sizing without modifying the $79\lambda$-pitch `.mag` leaf cells?
**Answer:**  
Rather than widening transistors inside leaf cells (which would break standard-cell height/rail alignment), D-17 instantiates **parallel identical unit cells** wired pin-for-pin:
- `dff`: `Xck1`×3, `Xi1`×2, `Xt3`×2, `Xi3`×2 (`20T -> 30T`).
- `pg`: `Xg`×2 (`nand2`), `Xt`×2 (`nor2`) (`16T -> 24T`).
- `carry4`: `Xm`×3 (`maj`), `Xi1`×2 (`inv`), `Xo2`×2 (`oai21`), `Xa3`×2 (`aoi21`), `Xi3`×3 (`inv`) (`58T -> 96T`).
This multiplies drive strength on high-fanout critical nodes while keeping 20/20 cells DRC/LVS-clean at $79\lambda$ pitch.

### Q5. How are source/drain diffusion area (`AS`, `AD`) and perimeter (`PS`, `PD`) calculated in your schematic SPICE netlists?
**Answer:**  
Contacted S/D diffusion extension is $5\lambda$: $\text{AS} = \text{AD} = 5 W \lambda$, $\text{PS} = \text{PD} = 10\lambda + 2W$ (`LAMBDA = 0.09u`, `.option scale=1`). In `04_postlayout/*_pex.sp`, Magic extracts actual layout diffusion geometry and wire/coupling capacitances.

### Q6. Why do `aoi21.sp` and `oai21.sp` have asymmetric transistor widths across inputs (`c` vs `a, b`)?
**Answer:**  
In `aoi21` ($y = \overline{ab + c}$), series NMOS `a, b` are $W_n=10\lambda$ ($\Rightarrow 5\lambda$ effective) while single NMOS `c` is $W_n=5\lambda$; all 3 PMOS are $W_p=20\lambda$ ($\Rightarrow 10\lambda$ effective). Dually, in `oai21` ($y = \overline{(a+b)c}$), series PMOS `a, b` are $W_p=20\lambda$ ($\Rightarrow 10\lambda$) while single PMOS `c` is $W_p=10\lambda$; all 3 NMOS are $W_n=10\lambda$ ($\Rightarrow 5\lambda$). Every pull-up/pull-down branch matches $10\lambda/5\lambda$ effective strength.

---

## Category B: Gate-Level Topology & Logic Alternatives

### Q7. In `tb_nor2.sp`, why is Pin `b` faster than Pin `a`? How are critical signals wired in `carry4.sp`?
**Answer:**  
In `nor2.sp`, `MP1` (gate `a`) connects `vdd -> m` and `MP2` (gate `b`) connects `m -> y`. When `a=0` is steady and `b` falls, internal node `m` is already pre-charged to `vdd`, so `MP2` only charges `y` (without charging `C_m`). Hence, the **latest-arriving signal should connect closest to output `y`** (Pin `b`). In `carry4.sp`, `Xo2` puts `c1b` on Pin `b` (`tb1, c1b, gb1`) and `Xa3`/`Xa4` put `c1`/`c2` on Pin `b` (`t21, c1, g21` and `t32, c2, g32`)—closest to output in `oai21`/`aoi21`.

### Q8. Why did you use the 10T mirror majority gate (`maj`) at bit 0 instead of `oai21` or `nand2`-only carry logic?
**Answer:**  
`maj(a0, b0, c0)` computes $c_{1b} = \overline{a_0 b_0 + c_0(a_0 + b_0)}$ directly from `(a0, b0, c0)` in **one 10T stage** (`118.73 ps` worst arc to `c1b`, `162.57 ps` with `inv` to `c1`, `23.41 uW` in T1 `comp2`), outperforming decomposed `oai21` (`16T`, `172.72 ps`, `26.19 uW`) and `nand2`-only (`24T`, `238.73 ps`, `29.07 uW`). Even better, `Xo2` (`c2`) taps `c1b` directly, saving an inverter on the bit-0-to-bit-2 path and eliminating `gb0` in `pg0` (`12T` vs `24T`).

### Q9. Why does `carry4` use Transfer $T_i = a_i + b_i$ (`tb_i`) instead of XOR Propagate $P_i = a_i \oplus b_i$?
**Answer:**  
Because $g_i \subseteq t_i$, $g_i + p_i c_i = g_i + t_i c_i$ identically (verified **2560/2560** in T1 `comp3`). Computing `tb_i = ~(a_i | b_i)` takes **1 `nor2` stage**, whereas `pb_i` requires **3 stages** (`nor2 -> aoi21 -> inv`). Using $T$ cuts 4-bit `cla4` worst-case delay by **`26.9%`** (`483.80 ps` vs `661.40 ps` in `comp3`) at identical power (`328.02` vs `327.98 uW`).

### Q10. Why does `sum.sp` use a single 8T `aoi22` gate instead of `xor2` (10T) or `xor2_tg` (8T)?
**Answer:**  
Because `pg`/`pg0` already outputs `(p_i, pb_i)` and `carry4` outputs `(c_i, cb_i)`, `sum.sp` computes $s_i = \overline{pb_i \cdot cb_i + p_i \cdot c_i} = p_i \oplus c_i$ in **a single static `aoi22` stage** (`108.35 ps` standalone) with full rail restoration into the `20λ/10λ` load/DFF.

### Q11. In `comp1` (`tb_xor_comp.log`), `xor2_tg` (8T) and `xor2_12t` (12T) are faster standalone than `xor2` (10T). Why did you still use `nor2 + aoi21` in `pg`?
**Answer:**  
1. `xor2_tg` (`127.50 ps` worst arc in T1 `comp1`, `21.04 uW`) only looks ultra-fast on `(0,0)->(0,1)` (`21.80 ps`) when an **ideal voltage source** drives its non-restoring pass gate; under chained loading and low $V_{DD}$, TG paths suffer impedance coupling and poor noise margin.
2. Between restoring gates, `xor2_12t` (`133.96 ps`, `12T`) beats standalone `xor2` (`185.30 ps`, `10T`). **However, inside `pg`, `tb_i = nor2(a_i, b_i)` is already computed for `carry4`**, so adding `p_i = aoi21(a_i, b_i, tb_i)` costs only **6 marginal transistors** per bit (saving `24T` across 4 bits).

### Q12. Why does `cgate` use `inv(5/10) + nand2 + inv(10/20)` (8T) instead of a `tg` mux (`5T`) or `nor2(c4b, mode)` (`4T`)?
**Answer:**  
Task T1 (`comp5_simd8`) proved that standalone gate delays invert under full `simd8` loading:
- **`cgate_tg` (5T)** looks `38.70 ps` standalone, **but slows `simd8` `Cin0 -> S7` down by `+85.98 ps` (`+10.6%`)** (`894.69 ps` vs `808.71 ps`) because `carry4`'s `5/10` `Xi4` must drive `CLA1` through the series TG resistance!
- **`cgate_nor2` (4T)** saves `11.29 ps` (`797.42 ps`) and `4T`, **but breaks `cla4` black-box modularity** by requiring an internal `c4b` tap inside `carry4`.
- **`cgate` (8T)** preserves identical `cla4` macro reuse (`Xlo` and `Xhi`) and actively buffers `cin1` with a `10/20` static inverter (`+26.3 ps / +2.6%` post-layout vs `cla8`).

---

## Category C: Two-Level CLA & Critical-Path Timing

### Q13. How does `carry4.sp` implement 4-bit carry lookahead with stack $\le 2$?
**Answer:**  
It factors adjacent bits `(2,1)` and `(3,2)` into 2-bit group lookahead terms:
$$G_{21} = \text{OAI21}(tb_2, gb_1, gb_2), \quad T_{21} = \text{NOR2}(tb_2, tb_1), \quad G_{32} = \text{OAI21}(tb_3, gb_2, gb_3), \quad T_{32} = \text{NOR2}(tb_3, tb_2)$$
and computes $c_2 = \text{OAI21}(tb_1, c_{1b}, gb_1)$, $c_{3b} = \text{AOI21}(T_{21}, c_1, G_{21})$, $c_{4b} = \text{AOI21}(T_{32}, c_2, G_{32})$. Every gate has stack $\le 2$.

### Q14. Why is the handout example vector `A=1111, B=0000, C0: 0->1` (`F,0,0 -> F,0,1`) NOT the worst-case path in your circuit?
**Answer:**  
In `F,0,0 -> F,0,1`, `A` and `B` stay constant, so `pg` (`tb, gb, p, pb`) and `G21/T21/G32/T32` are **completely static**. Only `c0` ripples through 4 stages to `c4` (`287.61 ps` comb / `366.5 ps` reg sch; `347.58 ps` comb / `483.6 ps` reg post) or 5 stages to `s3` HL (`321.97 ps` comb sch / `409.51 ps` post).  
In our 2-level CLA, the **true worst-case path is `a2/b2 -> tb2[LH] -> G21/T21[HL] -> c3b[LH] -> c3[HL] -> s3[LH]`**, a **6-stage path with three slow 2-series-PMOS pull-up stages** (`nor2`, `aoi21`, `aoi22`) triggered by `7,C,0 -> B,3,1` (`487.20 ps` comb sch / `603.80 ps` post — `+51.3%` / `+47.4%` slower than `F,0,0->F,0,1`!) and `7,A,0 -> B,3,1` (`555.2 ps` reg sch / `734.3 ps` reg post, setting the hard ceiling $T_{\min,\text{sim}} = 751\,\text{ps}$ sch / $983\,\text{ps}$ post).

### Q15. How do you define and measure DFF $t_{su}$ and $t_h$, and why is $t_{su,f} \gg t_{su,r}$ and $t_{h,r} < 0 < t_{h,f}$?
**Answer:**  
We use binary bisection (`0.1 ps` resolution) under the **10% $t_{cq}$ degradation criterion** ($t_{cq} \le 1.10\,t_{cq,0}$ with valid rail $>1.62\,\text{V}$ or $<0.18\,\text{V}$).
- Schematic (`dff`): $t_{cq} = 144.69 / 124.66\,\text{ps}$, $t_{su} = 14.88 / 58.29\,\text{ps}$ (R/F), $t_h = -7.03 / +24.46\,\text{ps}$ (1/0).
- Post-Layout (`dff_pex`): $t_{cq} = 191.42 / 157.98\,\text{ps}$, $t_{su} = 22.49 / 79.14\,\text{ps}$ (R/F), $t_h = -8.64 / +32.30\,\text{ps}$ (1/0).  
**Physical reason:** Local clock inverters `Xck1` (`clk -> cb`) and `Xck2` (`cb -> ci`) delay `ci` rising by one inverter (~`35 ps`) after `cb` falls. Thus `Xt1`'s NMOS (`cn=cb`) turns OFF first while its PMOS (`cp=ci`) stays ON for one extra inverter delay—helping pull `m1` HIGH for rising `D` (small $t_{su,r}$, negative $t_{h,r}$) but unable to pull `m1` below $|V_{tp}|$ for falling `D` (larger $t_{su,f}$, positive $t_{h,f}$).

### Q16. How do you reconcile $T_{\min,\text{sim}}$ (`751 ps` sch / `983 ps` post) with the handout formula $f_{\max} = \frac{1}{t_{pd,\max}+t_{su}+t_h}$ (`1567.5 MHz` / `1182.4 MHz`)?
**Answer:**  
Task T2 (`work/w2_timing/TIMING_REPORT.md`) reconciled every picosecond:
1. The handout formula omits launching $t_{cq}$ (`141.2 ps` sch / `187.1 ps` post) and substitutes $t_h$ (`24.5–32.3 ps`), underestimating $T_{\min}$ by $t_{cq} - t_h \approx 113\text{--}137\,\text{ps}$ (`16–18%`).
2. Standard STA ($t_{cq} + t_{pd,\text{comb}} + t_{su}$) with $50\,\text{ps}$ DFF ramp $t_{su,r}$ gives `711.30 ps` (sch) / `943.92 ps` (post), still `~39 ps` short of `751` / `983 ps`.
3. Accounting for **realistic `s3` slew** ($>250\,\text{ps}$ vs `50 ps`: raising $t_{su,r}$ at `200 ps` slew to `42.09 ps` sch / `46.78 ps` post $\Rightarrow$ STA `738.51` / `968.21 ps`), **transparent master-latch `Xt1` keeper loading** when $T/2 < t_{\text{arrival}}(s_3)$ (`+65.33 ps` pushout at $T=751\,\text{ps}$ vs $1500\,\text{ps}$), and **setup-induced `Xfs3` $t_{cq}$ pushout** (`2.20×` / `2.30×` nominal before the `0.9T` capture cliff at `750` / `982 ps`) reconciles STA with $T_{\min,\text{sim}}$ within a few picoseconds.

### Q17. Why do `clk-to-out` ($696.4\,\text{ps}$ sch / $921.4\,\text{ps}$ post) and $t_{pd,\max}$ ($555.2\,\text{ps}$ / $734.3\,\text{ps}$) differ by `141.2` / `187.1 ps`?
**Answer:**  
`clk-to-out` is measured from the 50% rising `clk` edge to the 50% crossing of the slowest `cla4` output (`s3`), which equals launching DFF `tcq_launch` (`141.23 ps` sch / `187.13 ps` post) plus combinational `cla4` $t_{pd,\max}$ (`555.19 ps` sch / `734.30 ps` post).

### Q18. What physical layout parasitics cause the `~31–32%` delay increase from schematic (`Tmin = 751 ps`) to post-layout (`Tmin = 983 ps`)?
**Answer:**  
Task T4's recursive PEX audit (`work/w4_magic/audit_magic.py`) shows three primary causes in `cla4_reg_pex`:
1. **`clk` routing & fanout (`50.14 fF` total, `9925 lambda = 893.25 um` `M3/M4`):** Drives 42 `inv_10_20` clock inverters, increasing DFF $t_{cq}$ from `144.7 ps` to `191.4 ps` (`+32.3%`) and coupling `2.45 fF` directly onto `s3`.
2. **Over-cell DFF bus congestion:** `br0/br1/ar0/ar1/s1/s3` cross `cla4`'s `M3` channel, inflating `c1b` (`10.18 -> 14.36 fF`, `+41%`) and `tb3` (`9.85 -> 12.09 fF`, `+23%`).
3. **Adjacent `M3` anti-phase Miller coupling:** Complementary pairs `c1/c1b` (`1.14 fF`), `c2/c2b` (`1.24 fF`), `c3/c3b` (`1.81 fF`), and `tb3/gb3` (`1.60 fF`) double effective switching capacitance during opposite transitions.

---

## Category D: Part II SIMD, Power, EDP & Undervoltage Scaling

### Q19. Why does `simd8` Mode 1 save `12.3%` post-layout power and `74.4%` worst-case EDP compared to `cla8`?
**Answer:**  
Forcing `cin1 = 0` blocks carry transitions from `CLA0` (`c4`) from rippling into `CLA1`'s carry tree and sum XORs (`-12.3%` power at $T=1400\,\text{ps}$: `1.352 -> 1.186 mW`), while cutting worst-case combinational delay in half (`1116.2 -> 602.5 ps`), reducing $\text{EDP} = P_{\text{avg}} \cdot t_{pd}^2$ by **`74.4%`** (`1.685 -> 0.431 × 10^{-21} J·s`).

### Q20. Why is `simd8` Mode 0 worst-case `tpd` (`1198.5 ps` post) larger than `Cin0 -> S7` (`1029.0 ps` post)?
**Answer:**  
`A=FF, B=00, Cin0: 0->1 -> S7` keeps `A` and `B` static (`pg` pre-settled). On the worst-case screened multi-input transition (`07,0A,0 -> FB,03,1` at `s7`), `CLA0`'s `pg` + `carry4` (`c4`) + `cgate` (`cin1`) + `CLA1`'s `carry4` + `sum` (`s7`) all evaluate dynamically, reaching `1198.5 ps` post-layout (`935.0 ps` / `929.1 ps` sch).

### Q21. What did T4 uncover about the `+26.3 ps` (`+2.6%`) post-layout `cgate` delay penalty on `Cin0 -> S7`?
**Answer:**  
In `simd8.mag`, `cin1`'s horizontal `M3` wire (`rect 1205 274 1541 277`, `30.24 um`) runs **directly on top of `xhi`'s `metal1` $V_{DD}$ rail** (`y=275..281`), creating `5.95 um^2` of overlap (`10×` larger than `c4` in `cla8.mag` at `0.58 um^2`) and adding `2.76 fF` of `vdd-cin1` capacitance (`cin1 = 13.93 fF` vs `c4 = 13.16 fF`). Shifting `cin1` `13 lambda` north into the routing gap or onto `M4` would eliminate `~2.3 fF` (`-17%` of `cin1` cap).

### Q22. Why is registered `cla4_reg` power (`6.130 mW` at $T=983\,\text{ps}$) higher than combinational `simd8` power (`1.369 mW` at $T=1400\,\text{ps}$)?
**Answer:**  
`cla4_reg` contains **14 DFFs** (`420T`, 42 clock inverters) whose internal clock nodes switch every cycle ($\alpha_{\text{clk}}=1$) at `1017.3 MHz` (`983 ps`), whereas `simd8` measures the pure combinational 8-bit core + 10 loads at `714.3 MHz` (`1400 ps`) without register clock power.

### Q23. What is the minimum reliable $V_{DD}$, the EDP-optimal $V_{DD}$, and the failure mechanism under voltage scaling ($1.8\,\text{V} \to 0.5\,\text{V}$)?
**Answer:**  
From Task T3's 58-point multi-vector sweep (`325/325` `cla4_reg` and `420/420` `simd8` + negative tests, `work/w3_undervoltage/UNDERVOLTAGE_REPORT.md`):
1. **Minimum Reliable $V_{DD}$ (`50 ns` / `20 MHz` cap):** **$0.60\,\text{V}$** ($\approx 1.55\,|V_{th}|$, since $V_{TH0,n}=0.3823\,\text{V}, |V_{TH0,p}|=0.3939\,\text{V}$) for both `cla4_reg_sch` ($T_{\min}=28.44\,\text{ns}$, $35.16\,\text{MHz}$, $P=0.0164\,\text{mW}$) and `cla4_reg_post` ($T_{\min}=38.67\,\text{ns}$, $25.86\,\text{MHz}$, $P=0.0170\,\text{mW}$, **$-89.1\%$ cycle energy** vs `1.80 V`). Both **fail at $0.55\,\text{V}$** (`33/325` err sch, `114/325` err post) within `50 ns` as gate overdrive $V_{DD}-|V_{th}|$ shrinks to `~0.16 V` and delay explodes past `50 ns`.
2. **Recommended Strong-Inversion Floor ($>2|V_{th}| \approx 0.78\,\text{V}$):** **$0.80\,\text{V}$** meets `100 MHz` even post-layout (`151.1 MHz` `cla4_reg_post`) while cutting $P@f_{\max}$ by **`97.1%`** (`6.150 -> 0.179 mW`) and $P@100\,\text{MHz}$ by **`80.4%`**.
3. **Minimum EDP ($P_{\text{avg}} \cdot t_{pd}^2$) Optimum:** Occurs at **$V_{DD} = 1.20\,\text{V}$**—reducing $\text{EDP}@f_{\max}$ by **`31.8%`** (`cla4_reg_sch`: $1.213\times 10^{-21}\,\text{J}\cdot\text{s}$, $591.4\,\text{MHz}$) and **`21.2%`** (`cla4_reg_post`: $2.595\times 10^{-21}\,\text{J}\cdot\text{s}$, $513.6\,\text{MHz}$, `-77.8%` power), because $V_{DD}^2$ drops `2.25×` while $t_{pd}$ rises only `1.89×`.

---

## Category E: Physical Design (Magic/Netgen) & Verilog/FPGA Validation

### Q24. What are the exact dimensions and pitch of your Magic layouts, and how are rails/body ties arranged?
**Answer:**  
From Task T4 (`work/w4_magic/PHYSICAL_DESIGN_REPORT.md`), all 10 leaf cells and 4 row cells share a **$79\lambda = 7.11\,\mu\text{m}$** vertical pitch (`SCN6M_DEEP.09.tech27`, $\lambda = 0.09\,\mu\text{m}$), with continuous `M1` $V_{DD}$ (`y=70..76L`, `nsc` body ties inside `nwell y=38..79L`) and `M1` $GND$ (`y=0..6L`, `psc` ties in p-sub). Macro full footprints are: `cla4` = $217.44 \times 16.29\,\mu\text{m}$ ($3{,}542.10\,\mu\text{m}^2$), `cla4_reg` = $254.16 \times 74.88\,\mu\text{m}$ ($19{,}031.50\,\mu\text{m}^2$), `cla8` = $219.60 \times 35.64\,\mu\text{m}$ ($7{,}826.54\,\mu\text{m}^2$), and `simd8` = $219.60 \times 44.01\,\mu\text{m}$ ($9{,}674.38\,\mu\text{m}^2$, `+24.1%` core area vs `cla8` due to `cgate` + inter-row channel).

### Q25. What do Magic DRC and Netgen LVS verify, what is your PEX limitation, and how would you improve the layout?
**Answer:**  
- **Magic 8.3.105 DRC:** **0 error groups** across 20/20 cells.
- **Netgen 1.5.324 LVS:** **20/20 cells MATCH uniquely** (`cla4`=212, `cla4_reg`=632, `cla8`=424, `simd8`=432 devs).
- **PEX Limitation:** `ext2spice cthresh 0.01` extracts node/coupling **capacitances (`C`)** and real diffusion `AS/AD/PS/PD`, without distributed wire resistance (`R`).
- **Top Layout Improvements (T4):** (1) Shift `simd8` `cin1` `M3` off the `M1` $V_{DD}$ rail (`-2.3 fF`, `-17%`); (2) Place `pg3/s3` adjacent to `carry4` (`-700L` on `tb3/gb3`, `-25%` cap); (3) Compact `cla4_reg`'s 5 sparse DFF rows into 3 dense rows (`-33%` area, `-2250L` `clk` wire).

### Q26. How did you verify 1-to-1 structural equivalence between `05_verilog/rtl/` and `02_spice/`?
**Answer:**  
We rewrote `carry4.v` (2-level `G21/T21/G32/T32` CLA) and `sum.v` (single `aoi22`) and added `pg0` (`pg.v`) and `cgate` (`gates.v`) so every Verilog module matches its SPICE `.subckt` gate-for-gate. Exhaustive `iverilog 12.0` testbenches pass **512/512** (`tb_cla4`) and **262,144/262,144** (`tb_simd8` Mode 0 + Mode 1) with 0 errors.

### Q27. Why did Vivado post-synthesis `xsim` fail before your fix, why is `CARRY4 = 0`, and how do Slice LUTs differ from LUT primitives?
**Answer:**  
1. **`glbl.GSR` 100 ns Reset:** Xilinx post-synthesis `xsim` pulses `GSR` high for `100 ns`; adding `#120;` before the first vector resolved it cleanly.
2. **`CARRY4 = 0` & LUT counts:** Structural gate-level RTL maps directly into 6-input LUTs rather than `CARRY4` carry chains. In routed `impl_1`, `cla4_top` uses **`4` Slice LUTs** (`6` raw LUT primitives packed into O5+O6 pairs), `14` FDRE, `15` IOB (`WNS=7.664 ns`, `428.1 MHz`, `0.081 W`); `simd8_top` uses **`14` Slice LUTs** (`19` raw LUT primitives), `28` FDRE, `29` IOB (`WNS=5.419 ns`, `218.3 MHz`, `0.090 W`). Compressed bitstreams **`cla4_top.bit` (239,874 B)** and **`simd8_top.bit` (256,183 B)** are generated with **0 DRC errors**.

### Q28. How will you validate the designs on the physical RealDigital Boolean (`xc7s50csga324-1`) board using an 8-channel, 24 MHz USB logic analyzer?
**Answer:**  
1. **Board Switch/LED Demo:** Using `cla4_top.bit` / `simd8_top.bit` (`06_fpga/vivado_out/`), run the 5-step `cla4_top` and 6-step `simd8_top` switch/button sequences (including `0xFF+0x00+1`, `0xAB+0xCD` Mode 0 vs Mode 1, and `0x0F+0x01` `c4` isolation).
2. **24 MHz LA Sampling Limit:** At `24 MS/s` (`41.67 ns` sample period), reliable $\ge 4\text{--}6\times$ oversampling bounds the debug clock to $\le 4\text{--}6\,\text{MHz}$. Using an optional `1 MHz` divided-clock (`BUFG`) debug wrapper (`work/w5_fpga/dbg_wrapper_note.md`), `D0 = clk_dbg` (`24` samples/cycle) acts as the PulseView/`sigrok-cli` rising-edge trigger to observe the exact 2-cycle pipeline latency.
3. **8-Channel Pin-Budget Multiplexing:** `cla4_top` fits in 1 pass (`D0=clk_dbg, D1=c0_in, D2..D5=s_out[3:0], D6=c4_out, D7=a_in[0]`); `simd8_top` uses either `btn2`-controlled nibble muxing (`D4..D7` = `s_out[3:0]` or `s_out[7:4]`) or a 2-pass capture anchored on `clk_dbg, mode_in, c4_out`. *(Physical board programming, oscilloscope & LA captures remain BLOCKED until lab hardware access.)*
