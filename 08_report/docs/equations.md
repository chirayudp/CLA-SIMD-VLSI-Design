# Key Equations

## CLA Recurrence

```
pᵢ = aᵢ XOR bᵢ          (propagate)
gᵢ = aᵢ AND bᵢ          (generate)
cᵢ₊₁ = gᵢ + pᵢ·cᵢ       (carry recurrence)
Sᵢ = pᵢ XOR cᵢ          (sum)
```

## XOR from AOI21

`AOI21(p, c, NOR(p,c)) = p XOR c`

Proof:
```
Let n = NOT(p OR c)
AOI21(p, c, n) = NOT(p·c + n)
               = NOT(p·c + NOT(p+c))
               = NOT(XNOR(p,c))
               = XOR(p,c)  ✓
```

## MAJ Gate Identity

`maj(gb, tb, cb) = NOT(gb·tb + cb·(gb+tb))`

With gb=NOT(g), tb=NOT(t), cb=NOT(c):
This computes `c_{i+1} = g + t·c` through De Morgan equivalences.

## Sizing (TSMC 180 nm, λ = 0.09 µm)

```
L = 2λ = 0.18 µm   (Ln = Lp)
W = n·λ            (n = integer width multiplier)
AS = AD = 5·W·λ
PS = PD = 10λ + 2W
```

µₙ ≈ 2µₚ → PMOS must be ~2× wider than NMOS for equal drive strength.

## fmax

```
fmax = 1 / (tclk-q + tpd,max + tsetup)
```

thold check (separate): tclk-q + tcd,min > thold
