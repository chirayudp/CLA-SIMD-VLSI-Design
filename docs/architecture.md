# Architecture

## Part I: 4-bit Carry Look-Ahead Adder (CLA4)

### Block Diagram

```
 a[3:0] ──┬──> PG[0] ──┐
 b[3:0] ──┘    PG[1] ──┼──> CARRY4 ──> {c1, c2, c3, c4}
               PG[2] ──┤                    │
               PG[3] ──┘                    │
                   │                        │
                   └──────────> SUM4 <──────┘
                       {p[3:0]}      {c[3:0]}
                                       │
                                    s[3:0]
```

### Signal Definitions

| Signal | Formula | Computed by |
|---|---|---|
| gᵢ = NOT(gbᵢ) | aᵢ · bᵢ | NAND2 in pg |
| tᵢ = NOT(tbᵢ) | aᵢ + bᵢ | NOR2 in pg |
| pᵢ | aᵢ ⊕ bᵢ | AOI21(a,b,tb) in pg |
| cᵢ₊₁ | gᵢ + tᵢ·cᵢ | MAJ chain in carry4 |
| Sᵢ | pᵢ ⊕ cᵢ | NOR2+AOI21 in sum |

### Carry Equations (expanded, all in terms of original inputs)

```
c1 = g0 + t0·c0
c2 = g1 + t1·g0 + t1·t0·c0
c3 = g2 + t2·g1 + t2·t1·g0 + t2·t1·t0·c0
c4 = g3 + t3·g2 + t3·t2·g1 + t3·t2·t1·g0 + t3·t2·t1·t0·c0
```

All carries computed in PARALLEL — no ripple.

## Part II: 8-bit SIMD-Reconfigurable Adder

```
 cin ───────────────────────┐
 a[3:0] ──> CLA0 ──> c4 ──> CARRY GATE ──> cin1
 b[3:0]       └──> s[3:0]        │
                                 │  simd_mode=0: cin1=c4
                                 │  simd_mode=1: cin1=0
 a[7:4] ──> CLA1 (cin=cin1) ──> c8
 b[7:4]       └──> s[7:4]
```

### Carry Gate

`cin1 = c4 AND NOT(simd_mode)`

Built as: INV → NAND2 → INV (3 gates, max stack = 2)

## Registered Top (Fig. 1(i) from handout)

```
Input DFFs → CLA4/SIMD8 (combinational) → Output DFFs
```

fmax = 1 / (tclk-q + tpd,max + tsetup)
