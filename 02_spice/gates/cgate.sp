* =============================================================================
* File    : 02_spice/gates/cgate.sp
* Module  : cgate (Carry-Gating Cell for SIMD8 Adder)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 8T (inv 5/10 + nand2 + inv 10/20),
*           max stack = 2, cin1 = c4 & ~mode.
* =============================================================================

* cin1 = c4 AND (NOT mode) = INV(NAND2(c4, INV(mode)))
* 8 transistors, max stack = 2.
.include 02_spice/gates/inv.sp
.include 02_spice/gates/nand2.sp

.subckt cgate c4 mode cin1 vdd
Xim mode mb vdd inv wn=5 wp=10
Xn c4 mb nb vdd nand2
Xio nb cin1 vdd inv wn=10 wp=20
.ends cgate
