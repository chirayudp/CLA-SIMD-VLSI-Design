# Gate-Level Schematic & Structural Netlist Architecture (`cla4`, `cla4_reg`, `simd8`)

**Project:** Reconfigurable 8-Bit SIMD Carry-Lookahead Adder in 180 nm CMOS (`VDD = 1.8 V`)  
**Student:** Chirayu D P (`2025102013`), EC2.201 VLSI Design, IIIT Hyderabad  
**Source Truth:** Verified 1-to-1 against [`02_spice/cla/cla4.sp`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-6-report-4e07d47e/02_spice/cla/cla4.sp), [`02_spice/cla/carry4.sp`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-6-report-4e07d47e/02_spice/cla/carry4.sp), [`02_spice/cla/pg0.sp`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-6-report-4e07d47e/02_spice/cla/pg0.sp), [`02_spice/cla/pg.sp`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-6-report-4e07d47e/02_spice/cla/pg.sp), [`02_spice/cla/sum.sp`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-6-report-4e07d47e/02_spice/cla/sum.sp), [`02_spice/integration/simd8.sp`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-6-report-4e07d47e/02_spice/integration/simd8.sp), and [`05_verilog/rtl/cla4.v`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-6-report-4e07d47e/05_verilog/rtl/cla4.v).

---

## 1. Selected 212T 4-Bit CLA (`cla4`) — Mermaid Gate-Level Schematic

Every gate node below shows the **SPICE instance name**, **gate cell**, **Boolean equation**, and **D-17 parallel copy multiplicity** (`base -> D-17` transistor count). All gates satisfy **maximum series transistor stack $\le 2$**.

```mermaid
flowchart LR
    %% Primary Inputs
    A0["a0"]
    B0["b0"]
    A1["a1"]
    B1["b1"]
    A2["a2"]
    B2["b2"]
    A3["a3"]
    B3["b3"]
    C0["c0"]

    %% Stage 1: Bit-0 PG (pg0 = 12T)
    subgraph Xpg0["Xpg0 : pg0 (12T)"]
        pg0_Xt["Xt: nor2 (4T) tb0 = ~(a0|b0)"]
        pg0_Xp["Xp: aoi21 (6T) p0 = a0^b0"]
        pg0_Xi["Xi: inv 5/10 (2T) pb0 = ~p0"]
    end

    %% Stage 1: Bits 1..3 PG (3x pg = 72T)
    subgraph Xpg1["Xpg1 : pg (24T = 16T base + D-17)"]
        pg1_Xg["Xg, Xg_2: 2x nand2 (8T) gb1 = ~(a1&b1)"]
        pg1_Xt["Xt, Xt_2: 2x nor2 (8T) tb1 = ~(a1|b1)"]
        pg1_Xp["Xp: aoi21 (6T) p1 = a1^b1"]
        pg1_Xi["Xi: inv 5/10 (2T) pb1 = ~p1"]
    end

    subgraph Xpg2["Xpg2 : pg (24T = 16T base + D-17)"]
        pg2_Xg["Xg, Xg_2: 2x nand2 (8T) gb2 = ~(a2&b2)"]
        pg2_Xt["Xt, Xt_2: 2x nor2 (8T) tb2 = ~(a2|b2)"]
        pg2_Xp["Xp: aoi21 (6T) p2 = a2^b2"]
        pg2_Xi["Xi: inv 5/10 (2T) pb2 = ~p2"]
    end

    subgraph Xpg3["Xpg3 : pg (24T = 16T base + D-17)"]
        pg3_Xg["Xg, Xg_2: 2x nand2 (8T) gb3 = ~(a3&b3)"]
        pg3_Xt["Xt, Xt_2: 2x nor2 (8T) tb3 = ~(a3|b3)"]
        pg3_Xp["Xp: aoi21 (6T) p3 = a3^b3"]
        pg3_Xi["Xi: inv 5/10 (2T) pb3 = ~p3"]
    end

    %% Stage 2: Two-Level Carry Look-Ahead Generator (carry4 = 96T)
    subgraph Xc["Xc / Xcarry : carry4 (96T = 58T base + D-17)"]
        c_Xi0["Xi0: inv 5/10 (2T) c0b = ~c0"]
        c_Xm["Xm, Xm_2, Xm_3: 3x maj (30T) c1b = ~MAJ(a0,b0,c0)"]
        c_Xi1["Xi1, Xi1_2: 2x inv 5/10 (4T) c1 = ~c1b"]
        c_Xo2["Xo2, Xo2_2: 2x oai21 (12T) c2 = ~((tb1|c1b)&gb1)"]
        c_Xi2["Xi2: inv 5/10 (2T) c2b = ~c2"]

        c_Xg21["Xg21: oai21 (6T) g21 = ~((tb2|gb1)&gb2)"]
        c_Xt21["Xt21: nor2 (4T) t21 = ~(tb2|tb1)"]
        c_Xg32["Xg32: oai21 (6T) g32 = ~((tb3|gb2)&gb3)"]
        c_Xt32["Xt32: nor2 (4T) t32 = ~(tb3|tb2)"]

        c_Xa3["Xa3, Xa3_2: 2x aoi21 (12T) c3b = ~(t21&c1 | g21)"]
        c_Xi3["Xi3, Xi3_2, Xi3_3: 3x inv 5/10 (6T) c3 = ~c3b"]
        c_Xa4["Xa4: aoi21 (6T) c4b = ~(t32&c2 | g32)"]
        c_Xi4["Xi4: inv 5/10 (2T) c4 = ~c4b"]
    end

    %% Stage 3: Single-Stage AOI22 Sum Block (4x sum = 32T)
    subgraph Xsum["Xs0..Xs3 / Xsum : 4x sum (32T)"]
        s_Xs0["Xs0.Xx: aoi22 (8T) s0 = ~(pb0&c0b | p0&c0)"]
        s_Xs1["Xs1.Xx: aoi22 (8T) s1 = ~(pb1&c1b | p1&c1)"]
        s_Xs2["Xs2.Xx: aoi22 (8T) s2 = ~(pb2&c2b | p2&c2)"]
        s_Xs3["Xs3.Xx: aoi22 (8T) s3 = ~(pb3&c3b | p3&c3)"]
    end

    %% Primary Outputs
    S0(["s0"])
    S1(["s1"])
    S2(["s2"])
    S3(["s3"])
    C4(["c4"])

    %% PG0 internal + input wiring
    A0 --> pg0_Xt & pg0_Xp & c_Xm
    B0 --> pg0_Xt & pg0_Xp & c_Xm
    pg0_Xt -- "tb0" --> pg0_Xp
    pg0_Xp -- "p0" --> pg0_Xi & s_Xs0
    pg0_Xi -- "pb0" --> s_Xs0

    %% PG1 wiring
    A1 --> pg1_Xg & pg1_Xt & pg1_Xp
    B1 --> pg1_Xg & pg1_Xt & pg1_Xp
    pg1_Xt -- "tb1" --> pg1_Xp & c_Xo2 & c_Xt21
    pg1_Xg -- "gb1" --> c_Xo2 & c_Xg21
    pg1_Xp -- "p1" --> pg1_Xi & s_Xs1
    pg1_Xi -- "pb1" --> s_Xs1

    %% PG2 wiring
    A2 --> pg2_Xg & pg2_Xt & pg2_Xp
    B2 --> pg2_Xg & pg2_Xt & pg2_Xp
    pg2_Xt -- "tb2" --> pg2_Xp & c_Xg21 & c_Xt21 & c_Xt32
    pg2_Xg -- "gb2" --> c_Xg21 & c_Xg32
    pg2_Xp -- "p2" --> pg2_Xi & s_Xs2
    pg2_Xi -- "pb2" --> s_Xs2

    %% PG3 wiring
    A3 --> pg3_Xg & pg3_Xt & pg3_Xp
    B3 --> pg3_Xg & pg3_Xt & pg3_Xp
    pg3_Xt -- "tb3" --> pg3_Xp & c_Xg32 & c_Xt32
    pg3_Xg -- "gb3" --> c_Xg32
    pg3_Xp -- "p3" --> pg3_Xi & s_Xs3
    pg3_Xi -- "pb3" --> s_Xs3

    %% Carry4 internal & output wiring
    C0 --> c_Xi0 & c_Xm & s_Xs0
    c_Xi0 -- "c0b" --> s_Xs0
    c_Xm -- "c1b" --> c_Xi1 & c_Xo2 & s_Xs1
    c_Xi1 -- "c1" --> c_Xa3 & s_Xs1
    c_Xo2 -- "c2" --> c_Xi2 & c_Xa4 & s_Xs2
    c_Xi2 -- "c2b" --> s_Xs2
    c_Xg21 -- "g21" --> c_Xa3
    c_Xt21 -- "t21" --> c_Xa3
    c_Xg32 -- "g32" --> c_Xa4
    c_Xt32 -- "t32" --> c_Xa4
    c_Xa3 -- "c3b" --> c_Xi3 & s_Xs3
    c_Xi3 -- "c3" --> s_Xs3
    c_Xa4 -- "c4b" --> c_Xi4
    c_Xi4 -- "c4" --> C4

    %% Sum outputs
    s_Xs0 --> S0
    s_Xs1 --> S1
    s_Xs2 --> S2
    s_Xs3 --> S3
```

---

## 2. ASCII Structural Netlist Map (`cla4.sp` / `cla4.v`, 212T Total)

```text
====================================================================================================
                  4-BIT TWO-LEVEL CLA ADDER (cla4.sp / cla4.v) — 212T (150T Base)
====================================================================================================

  [STAGE 1: BIT-SLICE PG]             [STAGE 2: TWO-LEVEL CARRY4]              [STAGE 3: SUM]
  -----------------------             ---------------------------              --------------

  c0 ──┬───────────────────────► [Xi0: inv 5/10] ────────────────────── c0b ──┐
       │                                                                      ▼
  a0 ──┼──► [Xpg0: pg0 (12T)] ──► tb0 ─► [Xp: aoi21] ─► p0 ──► [Xi: inv] ──► [Xs0: aoi22] ──► s0
  b0 ──┤      Xt: nor2(a0,b0)             ▲              └──────────────────►  (8T)
       │                                  │
       └──► [Xm,Xm_2,Xm_3: 3x maj] ◄──────┘ (uses a0, b0, c0 directly)
              (30T) │
                    c1b ──┬──► [Xi1,Xi1_2: 2x inv] ──► c1 ──┬────────────────► [Xs1: aoi22] ──► s1
                          │                                 │                  ▲  ▲  ▲ (8T)
                          └──────┐                          │      pb1,p1 ─────┘  │  │
                                 ▼                          │  c1b ───────────────┘  │
  a1,b1 ──► [Xpg1: pg (24T)] ─┬─ tb1 ─► [Xo2,Xo2_2: 2x oai21] ─► c2 ─► [Xi2: inv] ─► c2b
              2x nand2 -> gb1 ┘  │       ▲ (12T)                   │                 │
              2x nor2  -> tb1    │       │                         ├─────────────────┼─► [Xs2] ─► s2
              aoi21    -> p1     │       │                         ▼                 │   (8T)
              inv      -> pb1    │       │               [Xa4: aoi21] (6T)           │
                                 │       │                 ▲   ▲                     │
  a2,b2 ──► [Xpg2: pg (24T)] ────┼─ tb2 ─┼─► [Xt21: nor2] ─┼───┼──► t21 ─┐           │
              gb2, tb2, p2, pb2  │  gb2 ─┼─► [Xg21: oai21]─┼───┼──► g21 ─┼─► [Xa3,Xa3_2: 2x aoi21]
                                 │       │     ▲ (tb2,gb1,gb2) │         │     ▲ (c1)   │ (12T)
                                 │       │                     │         │     └────────┴── c3b
                                 │       │                     │         │                   │
  a3,b3 ──► [Xpg3: pg (24T)] ────┴─ tb3 ─┴─► [Xt32: nor2] ─────┴──► t32 ─┘                   ▼
              gb3, tb3, p3, pb3     gb3 ───► [Xg32: oai21] ──────► g32 ─► [Xa4]       [Xi3 x3: inv]
                                               ▲ (tb3,gb2,gb3)              │                │
                                                                           c4b               c3
                                                                            │                │
                                                                            ▼                ▼
                                                                      [Xi4: inv]       [Xs3: aoi22]
                                                                            │                │
                                                                            ▼                ▼
                                                                           c4               s3

  Note on Pin Order in carry4.sp:
    Xo2  (a=tb1, b=c1b, c=gb1) -> y=c2   = ~((tb1 | c1b) & gb1) = g1 + t1*c1
    Xg21 (a=tb2, b=gb1, c=gb2) -> y=g21  = ~((tb2 | gb1) & gb2) = g2 + t2*g1
    Xt21 (a=tb2, b=tb1)        -> y=t21  = ~(tb2 | tb1)         = t2 * t1
    Xg32 (a=tb3, b=gb2, c=gb3) -> y=g32  = ~((tb3 | gb2) & gb3) = g3 + t3*g2
    Xt32 (a=tb3, b=tb2)        -> y=t32  = ~(tb3 | tb2)         = t3 * t2
    Xa3  (a=t21, b=c1,  c=g21) -> y=c3b  = ~(t21 & c1  | g21)   = ~(g21 + t21*c1)
    Xa4  (a=t32, b=c2,  c=g32) -> y=c4b  = ~(t32 & c2  | g32)   = ~(g32 + t32*c2)
====================================================================================================
```

---

## 3. SPICE-to-Verilog 1-to-1 Structural Cross-Reference

| Block | SPICE File & Subcircuit | Verilog File & Module | Base T | D-17 T | Exact Gate / Submodule Breakdown |
|---|---|---|---:|---:|---|
| Bit-0 PG | `02_spice/cla/pg0.sp` (`pg0`) | `05_verilog/rtl/pg.v` (`pg0`) | 12 | 12 | `Xt` (`nor2`), `Xp` (`aoi21`), `Xi` (`inv 5/10`) |
| Bit 1..3 PG | `02_spice/cla/pg.sp` (`pg`) | `05_verilog/rtl/pg.v` (`pg`) | 16 | 24 | `Xg, Xg_2` (`nand2`), `Xt, Xt_2` (`nor2`), `Xp` (`aoi21`), `Xi` (`inv 5/10`) |
| Carry Gen | `02_spice/cla/carry4.sp` (`carry4`) | `05_verilog/rtl/carry4.v` (`carry4`) | 58 | 96 | `Xi0` (`inv`), `Xm`×3 (`maj`), `Xi1`×2 (`inv`), `Xo2`×2 (`oai21`), `Xi2` (`inv`), `Xg21` (`oai21`), `Xt21` (`nor2`), `Xg32` (`oai21`), `Xt32` (`nor2`), `Xa3`×2 (`aoi21`), `Xi3`×3 (`inv`), `Xa4` (`aoi21`), `Xi4` (`inv`) |
| Sum Bit | `02_spice/cla/sum.sp` (`sum`) | `05_verilog/rtl/sum.v` (`sum1`, `sum4`) | 8 | 8 | `Xx` (`aoi22`: `pb, cb, p, c -> s`) |
| **4-Bit CLA** | **`02_spice/cla/cla4.sp` (`cla4`)** | **`05_verilog/rtl/cla4.v` (`cla4`)** | **150** | **212** | `Xpg0` (`12T`) + `Xpg1..3` (`3×24T`) + `Xc`/`Xcarry` (`96T`) + `Xs0..3`/`Xsum` (`4×8T`) |
| Carry Gate | `02_spice/gates/cgate.sp` (`cgate`) | `05_verilog/rtl/gates.v` (`cgate`) | 8 | 8 | `Xim` (`inv 5/10`), `Xn` (`nand2`), `Xio` (`inv 10/20`) |
| D Flip-Flop | `02_spice/flipflop/dff.sp` (`dff`) | `05_verilog/rtl/dff.v` (`dff`, `dff_n`) | 20 | 30 | `Xck1`×3, `Xck2`, `Xt1`, `Xi1`×2, `Xi2`, `Xt2`, `Xt3`×2, `Xi3`×2, `Xi4`, `Xt4` |
| **Part I Reg CLA4** | **`02_spice/integration/cla4_reg.sp` (`cla4_reg`)** | **`05_verilog/rtl/cla4_top.v` (`cla4_top`)** | **430** | **632** | 9 input DFFs (`Xfa0..3, Xfb0..3, Xfc0`) + `Xadd`/`u_cla4` + 5 output DFFs (`Xfs0..3, Xfc4`) |
| **Part II Baseline** | **`02_spice/integration/cla8.sp` (`cla8`)** | *(baseline reference)* | **300** | **424** | `Xlo` (`cla4`) + direct `c4 -> cin` wire + `Xhi` (`cla4`) |
| **Part II SIMD8** | **`02_spice/integration/simd8.sp` (`simd8`)** | **`05_verilog/rtl/simd8.v` (`simd8`)** | **308** | **432** | `Xlo`/`u_cla0` (`cla4`) + `Xg`/`u_cgate` (`cgate`, 8T) + `Xhi`/`u_cla1` (`cla4`) |

---

## 4. Part I Registered Wrapper (`cla4_reg` / `cla4_top`, 632T)

```mermaid
flowchart LR
    CLK["clk"]
    AIN["a[3:0]"]
    BIN["b[3:0]"]
    CIN["c0"]

    subgraph INREG["Input Registers: 9x dff (270T)"]
        FA["Xfa0..3 : 4x dff -> ar[3:0]"]
        FB["Xfb0..3 : 4x dff -> br[3:0]"]
        FC["Xfc0 : 1x dff -> cr"]
    end

    CORE["Xadd / u_cla4 : cla4 (212T)"]

    subgraph OUTREG["Output Registers: 5x dff (150T)"]
        FS["Xfs0..3 : 4x dff -> qs[3:0]"]
        FC4["Xfc4 : 1x dff -> qc4"]
    end

    LOAD["Xl0..Xl4 : 5x inv 20L/10L (Standard Loads)"]

    AIN --> FA
    BIN --> FB
    CIN --> FC
    CLK --> FA & FB & FC & FS & FC4
    FA -- "ar[3:0]" --> CORE
    FB -- "br[3:0]" --> CORE
    FC -- "cr" --> CORE
    CORE -- "s[3:0]" --> FS
    CORE -- "c4" --> FC4
    FS -- "qs[3:0]" --> LOAD
    FC4 -- "qc4" --> LOAD
```

---

## 5. Part II 8-Bit SIMD Reconfigurable Wrapper (`simd8` / `simd8_top`, 432T)

### Mermaid Diagram (`simd8.sp` / `simd8.v`)

```mermaid
flowchart LR
    A_LO["a[3:0]"]
    B_LO["b[3:0]"]
    CIN["cin"]
    MODE["mode (SIMD_MODE)"]
    A_HI["a[7:4]"]
    B_HI["b[7:4]"]

    CLA0["Xlo / u_cla0 : cla4 (212T)"]

    subgraph CG["Xg / u_cgate : cgate (8T)"]
        CG_XIM["Xim: inv 5/10 (2T) mb = ~mode"]
        CG_XN["Xn: nand2 (4T) nb = ~(c4 & mb)"]
        CG_XIO["Xio: inv 10/20 (2T) cin1 = ~nb"]
    end

    CLA1["Xhi / u_cla1 : cla4 (212T)"]

    S_LO(["s[3:0]"])
    C4(["c4"])
    S_HI(["s[7:4]"])
    C8(["c8"])

    A_LO --> CLA0
    B_LO --> CLA0
    CIN --> CLA0
    CLA0 -- "s[3:0]" --> S_LO
    CLA0 -- "c4" --> C4
    CLA0 -- "c4" --> CG_XN
    MODE --> CG_XIM
    CG_XIM -- "mb" --> CG_XN
    CG_XN -- "nb" --> CG_XIO
    CG_XIO -- "cin1 = c4 & ~mode" --> CLA1
    A_HI --> CLA1
    B_HI --> CLA1
    CLA1 -- "s[7:4]" --> S_HI
    CLA1 -- "c8" --> C8
```

### ASCII Comparison: Baseline `cla8` (424T) vs Reconfigurable `simd8` (432T)

```text
Baseline Direct cla8 (424T):
  a[3:0], b[3:0], cin ──► [ Xlo: cla4 (212T) ] ── c4 ──────────────────────► [ Xhi: cla4 (212T) ] ──► c8, s[7:4]
                                   │                                                  ▲
                                   └──► s[3:0], c4                                    └── a[7:4], b[7:4]

Reconfigurable simd8 (432T):
  a[3:0], b[3:0], cin ──► [ Xlo: cla4 (212T) ] ── c4 ──► [ Xg: cgate (8T) ] ── cin1 ─► [ Xhi: cla4 (212T) ] ──► c8, s[7:4]
                                   │                       ▲        (cin1 = c4 & ~mode)       ▲
                                   └──► s[3:0], c4         │                                  └── a[7:4], b[7:4]
                                                         mode (0: 8-bit, 1: dual 4-bit)
```
