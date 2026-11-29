# Literature Review & Architectural Trade-Off Analysis

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

---

## 1. Comparative Analysis of Adder Architectures

| Adder Architecture | Latency Scaling | Area Scaling | Power / Switching Activity | Why It Was or Was Not Chosen |
|---|---|---|---|---|
| **Ripple Carry Adder (RCA)** | $O(n)$ — linear delay through carry chain | $O(n)$ — minimal hardware | Lowest static & dynamic power | **Rejected for Core**: Propagation delay scales linearly ($n \times t_{carry}$). |
| **Carry Look-Ahead Adder (CLA)** | $O(\log n)$ — logarithmic delay with multi-level look-ahead | $O(n \log n)$ — moderate hardware overhead | Moderate power | **SELECTED**: Balances high-speed carry lookahead with manageable area and routing complexity. |
| **Carry Select Adder (CSLA)** | $O(\sqrt{n})$ — duplicates adder blocks for $C_{in}=0$ and $C_{in}=1$ | $O(2n)$ — nearly $2\times$ transistor count | High power due to duplicate paths | **Rejected**: Duplicated adder blocks incur high area/power overhead for 4-bit sub-words. |
| **Parallel Prefix Adder (PPA)** (Brent-Kung / Kogge-Stone) | $O(\log_2 n)$ — minimal logic levels | $O(n \log_2 n)$ to $O(n^2)$ | High dynamic power in dense trees | **Selectively Adopted**: Uses 2-bit group terms ($G_{21}, T_{21}, G_{32}, T_{32}$) to enforce series stack $\le 2$ without routing explosion. |

---

## 2. Review of Primary Literature Sources

The following architectural concepts from classic VLSI adder literature inform our design choices (note: all project-specific delay/power/area measurements are marked `[TO BE MEASURED]` until locally verified):

1. **Brent & Kung (1982)** — *A Regular Layout for Parallel Adders* (*IEEE Trans. Computers*): Motivates 2-bit prefix grouping ($G_{21}, T_{21}, G_{32}, T_{32}$) so series transistor stacks never exceed 2 devices.
2. **Nagendra, Owens & Irwin (1994)** — *Power-Delay Characteristics of CMOS Adders* (*IEEE Trans. VLSI Systems*): Motivates selective parallel-copy sizing along critical carry paths (`maj`, `aoi21`, `oai21`) rather than uniform upsizing.
3. **Nagendra, Irwin & Owens (1996)** — *Area-Time-Power Tradeoffs in Parallel Adders* (*IEEE TCAS-II*): Motivates CLA as a strong energy-delay architecture for 4-bit and 8-bit adders.
4. **Zimmermann & Fichtner (1997)** — *Low-Power Logic Styles: CMOS Versus Pass-Transistor Logic* (*IEEE JSSC*): Motivates pure static CMOS for the standard-cell library and full-swing static CMOS `xor2` (`NOR2 + AOI21`, 10T) over pass-transistor XOR (`xor2_tg`, 8T), with comparison benchmarked in `tb_xor_comp.sp` (`[TO BE MEASURED]`).
5. **Wang, Huang & Tsai (2000)** & **Wang et al. (2008)** — High-speed dynamic/domino CLA benchmarks vs. our single-cycle static CMOS registered CLA (Handout Fig. 1(i)).
6. **Zlatanovici, Kao & Nikolić (2009)** — *Energy-Delay Optimization of 64-Bit Carry-Lookahead Adders* (*IEEE JSSC*): Motivates iterative SPICE-driven sizing optimization.
7. **Li & Huang (2004)** — *A Design Methodology for Carry-Lookahead Adders with Reconfigurability*: Motivates Part II carry-gating between 4-bit CLA sub-blocks; Mode 0 delay penalty is `[TO BE MEASURED]`.
8. **Kumar et al. (2011)** — *A Prefix Based Reconfigurable Adder* (*ISVLSI*): Demonstrates sub-word reconfigurable operation in 180nm CMOS; Mode 1 power savings in our circuit are `[TO BE MEASURED]`.
9. **Allwin & Chen (2021)** — *Dynamically Reconfigurable Media Signal Processing Adder*: Explains why clamping $Cin1 = 0$ in Mode 1 suppresses redundant upper carry switching; measured savings in our design are `[TO BE MEASURED]`.
