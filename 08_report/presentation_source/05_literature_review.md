# Literature Review & Architectural Trade-Off Analysis

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

---

## 1. Comparative Analysis of Adder Architectures

| Adder Architecture | Latency Scaling | Area Scaling | Power / Switching Activity | Why It Was or Was Not Chosen |
|---|---|---|---|---|
| **Ripple Carry Adder (RCA)** | $O(n)$ — linear delay through carry chain | $O(n)$ — minimal hardware ($28\text{T}$ per full adder) | Lowest static & dynamic power | **Rejected for Core**: Propagation delay scales linearly ($n \times t_{carry}$); cannot achieve $>1\,\text{GHz}$ operating frequency for 4-bit/8-bit operations. |
| **Carry Look-Ahead Adder (CLA)** | $O(\log n)$ — logarithmic delay with multi-level look-ahead | $O(n \log n)$ — moderate hardware overhead | Moderate power, low glitching when sized well | **SELECTED**: Provides optimal balance of high operating frequency ($1.33\,\text{GHz}$ schematic, $1.02\,\text{GHz}$ post-layout) with manageable area and low wiring congestion. |
| **Carry Select Adder (CSLA)** | $O(\sqrt{n})$ — duplicates adder blocks for $C_{in}=0$ and $C_{in}=1$ | $O(2n)$ — nearly $2\times$ transistor count | High power due to duplicate switching paths | **Rejected**: Duplicated adder blocks violate area and power constraints without offering significant speedup for small 4-bit sub-words. |
| **Parallel Prefix Adder (PPA)** (Brent-Kung / Kogge-Stone) | $O(\log_2 n)$ — minimal logic levels | $O(n \log_2 n)$ to $O(n^2)$ — high wiring congestion | High dynamic power due to dense tree switching | **Selectively Adopted**: We adopt the first level of a Brent-Kung prefix tree (2-bit group terms $G_{21}, T_{21}, G_{32}, T_{32}$) to keep series stack height $\le 2$ without routing explosion. |

---

## 2. Review of Primary Literature Sources

The following 10 papers from the course reference archive (`references/ta_drive/Reference_Papers/`) directly informed the architectural and circuit decisions of this project:

### 1. Brent & Kung (1982)
- **Title**: *A Regular Layout for Parallel Adders*
- **Authors**: R. P. Brent and H. T. Kung
- **Publication**: *IEEE Transactions on Computers*, Vol. C-31, No. 3, pp. 260–264, March 1982.
- **Key Contribution**: Formulated carry generation as an associative prefix operator, proving that an $n$-bit adder can be realized with $O(\log n)$ computation time in a highly regular VLSI layout with $O(n)$ area.
- **Direct Relation to Project**: Sourced the 2-bit prefix grouping strategy ($G_{21}, T_{21}, G_{32}, T_{32}$). Grouping carries into 2-bit slices reduces the look-ahead logic depth and prevents series transistor stacks from exceeding 2 devices.

### 2. Nagendra, Owens & Irwin (1994)
- **Title**: *Power-Delay Characteristics of CMOS Adders*
- **Authors**: C. Nagendra, R. M. Owens, and M. J. Irwin
- **Publication**: *IEEE Transactions on VLSI Systems*, Vol. 2, No. 3, pp. 377–381, September 1994.
- **Key Contribution**: Investigated the power-delay characteristics of static CMOS adders, demonstrating that sizing transistors exclusively along the true critical path yields massive delay reductions with negligible power penalties.
- **Direct Relation to Project**: Informed our selective transistor sizing strategy (Design Decision D-17). We avoided uniform upsizing and instead placed parallel copies ($k=2, k=3$) *only* on the critical MAJ, AOI21, and OAI21 gates, improving schematic delay from $805\,\text{ps} \to 751\,\text{ps}$.

### 3. Nagendra, Irwin & Owens (1996)
- **Title**: *Area-Time-Power Tradeoffs in Parallel Adders*
- **Authors**: C. Nagendra, M. J. Irwin, and R. M. Owens
- **Publication**: *IEEE Transactions on Circuits and Systems II*, Vol. 43, No. 10, pp. 689–702, October 1996.
- **Key Contribution**: Comprehensive benchmarking of RCA, Carry-Skip, Carry-Select, and CLA structures across identical layout design rules, proving CLA provides the best energy-delay product (EDP) for bitwidths $\le 16$.
- **Direct Relation to Project**: Validated the choice of CLA as the fundamental building block for both Part I (4-bit CLA) and Part II (SIMD 8-bit adder).

### 4. Zimmermann & Fichtner (1997)
- **Title**: *Low-Power Logic Styles: CMOS Versus Pass-Transistor Logic*
- **Authors**: R. Zimmermann and W. Fichtner
- **Publication**: *IEEE Journal of Solid-State Circuits*, Vol. 32, No. 7, pp. 1079–1090, July 1997.
- **Key Contribution**: Showed that complementary static CMOS outperforms pass-transistor logic (PTL) and transmission-gate logic in speed, power, area, and power-delay product across wide-word adders. Demonstrated that standard CMOS is substantially more robust against supply voltage scaling and threshold drops.
- **Direct Relation to Project**: Dictated the selection of Static CMOS for the entire gate library and confirmed our decision to use Static XOR (NOR2 + AOI21, 10T) over Transmission-Gate XOR (8T), preventing internal $V_{th}$ drops and floating-node glitches.

### 5. Wang, Huang & Tsai (2000)
- **Title**: *A 1.0-GHz 0.6-$\mu$m 8-Bit Carry Lookahead Adder Using PLA-Styled All-N-Transistor Logic*
- **Authors**: C.-C. Wang, C.-J. Huang, and K.-C. Tsai
- **Publication**: *IEEE Transactions on Circuits and Systems II*, Vol. 47, No. 2, pp. 133–135, February 2000.
- **Key Contribution**: Demonstrated an 8-bit CLA running at 1.0 GHz in a legacy $0.6\,\mu\text{m}$ process using all-N-transistor dynamic logic, requiring 2 clock cycles of latency.
- **Direct Relation to Project**: Provided a historical high-frequency benchmark. In contrast to their dynamic logic and multi-cycle latency, our static CMOS CLA achieves $>1\,\text{GHz}$ ($1017\,\text{MHz}$ post-layout) in a single clock cycle with zero precharge overhead and full static noise immunity.

### 6. Wang, Huang, Lee & Cheng (2008)
- **Title**: *A Low Power High-Speed 8-Bit Pipelining CLA Design Using Dual-Threshold Voltage Domino Logic*
- **Authors**: C.-C. Wang, C.-C. Huang, C.-L. Lee, and T.-W. Cheng
- **Publication**: *IEEE Transactions on VLSI Systems*, Vol. 16, No. 5, pp. 594–598, May 2008.
- **Key Contribution**: Introduced pipelining and dual-threshold voltage assignments to domino logic CLAs to suppress subthreshold leakage while maintaining multi-gigahertz throughput.
- **Direct Relation to Project**: Reinforced the need to register all inputs and outputs (Handout Fig. 1(i)) to establish clean single-cycle timing boundaries.

### 7. Zlatanovici, Kao & Nikolić (2009)
- **Title**: *Energy-Delay Optimization of 64-Bit Carry-Lookahead Adders With a 240 ps 90 nm CMOS Design Example*
- **Authors**: R. Zlatanovici, S. Kao, and B. Nikolić
- **Publication**: *IEEE Journal of Solid-State Circuits*, Vol. 44, No. 2, pp. 569–583, February 2009.
- **Key Contribution**: Developed an automated optimizer linking static timing analysis directly to SPICE inside an iterative sizing loop, achieving minimum energy-delay product.
- **Direct Relation to Project**: Guided our iterative sizing search script (`04_postlayout/size_search.py`), which automated critical-path transistor scaling based directly on post-layout SPICE `.meas` feedback.

### 8. Li & Huang (2004)
- **Title**: *A Design Methodology for Carry-Lookahead Adders with Reconfigurability*
- **Authors**: J.-F. Li and Y.-J. Huang
- **Publication**: Technical Report, Dept. of Electrical Engineering, National Central University, Taiwan, 2004.
- **Key Contribution**: Pioneered reconfigurable CLAs by embedding gating logic into block generate and propagate signals, demonstrating a 64-bit partitionable adder with only $4.7\%$ area and $2.7\%$ delay penalty.
- **Direct Relation to Project**: Directly inspired Part II's carry-gating implementation. Our measured delay penalty for the SIMD gating cell is **$+2.6\%$** (post-layout) and **$+2.8\%$** (schematic), perfectly matching Li & Huang's $2.7\%$ benchmark.

### 9. Kumar et al. (2011)
- **Title**: *A Prefix Based Reconfigurable Adder*
- **Authors**: C. Kumar V, S. Phaneendra P, S. E. Ahmed, S. Veeramachaneni, N. M. Muthukrishnan, and M. B. Srinivas
- **Publication**: *Proc. IEEE Computer Society Annual Symposium on VLSI (ISVLSI)*, 2011, pp. 347–349.
- **Key Contribution**: Implemented a reconfigurable adder in TSMC 180nm CMOS using prefix sub-blocks, demonstrating a $27\%$ reduction in power-delay product when operating in narrower sub-word modes.
- **Direct Relation to Project**: Validated the TSMC 180nm process implementation and corroborated our measured dynamic power savings of **$-12.3\%$** when switching our 8-bit adder into dual 4-bit mode (Mode 1).

### 10. Allwin & Chen (2021)
- **Title**: *A Low-Area, Low-Power Dynamically Reconfigurable 64-Bit Media Signal Processing Adder*
- **Authors**: P. S. Allwin and C.-I. H. Chen
- **Publication**: *Journal of Computer and Communications*, Vol. 9, pp. 54–69, 2021.
- **Key Contribution**: Proposed power-gating unused carry propagation segments in SIMD media processors, proving that cutting off carry propagation into upper sub-words eliminates redundant switching activity.
- **Direct Relation to Project**: Directly explains the physical mechanism behind our Mode 1 power savings: clamping $Cin1 = 0$ prevents switching across the upper CLA1 carry generator, slashing total dynamic power dissipation.
