* Verified: Independently verified — defines cgate (8T), simd8 (432T D-17), cla8 (424T D-17); max stack = 2.
* simd.sp : Part II, SIMD 8-bit adder (STATE.md D-11, M3's simd8.v) and the baseline direct 8-bit CLA (II.4).
* Needs common.sp, dff.sp (inv) and cla.sp (nand2, cla4). Widths in lambda, L = 2*LAMBDA, ground is node 0.
* Bits: a0..a3 / b0..b3 / s0..s3 = CLA0 (low half), a4..a7 / b4..b7 / s4..s7 = CLA1 (high half).

* Carry-gating cell (II.2): cin1 = c4 AND (NOT mode) = INV(NAND2(c4, INV(mode))). 8 transistors, tallest stack 2.
* mode = 0: cin1 = c4 (one 8-bit adder); mode = 1: cin1 = 0 (two independent 4-bit adders).
* The output inverter is 10/20 because cin1 drives the carry input of CLA1 (mirror carry gates and c0 inverter).
.subckt cgate c4 mode cin1 vdd
Xim mode mb vdd inv wn=5 wp=10
Xn c4 mb nb vdd nand2
Xio nb cin1 vdd inv wn=10 wp=20
.ends cgate

* SIMD 8-bit adder (II.1): CLA0, gating cell, CLA1. Outputs s0..s7, c4 (carry of the low half) and c8. 212 + 8 + 212 = 432 transistors.
.subckt simd8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd
Xlo a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 c4 vdd cla4
Xg c4 mode cin1 vdd cgate
Xhi a4 a5 a6 a7 b4 b5 b6 b7 cin1 s4 s5 s6 s7 c8 vdd cla4
.ends simd8

* Baseline direct 8-bit CLA (II.4): the same two CLA4 with Cout0 wired straight to Cin1 (no gating cell, no mode). 424 transistors.
.subckt cla8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd
Xlo a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 c4 vdd cla4
Xhi a4 a5 a6 a7 b4 b5 b6 b7 c4 s4 s5 s6 s7 c8 vdd cla4
.ends cla8
