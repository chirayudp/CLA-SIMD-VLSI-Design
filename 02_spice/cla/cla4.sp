* =============================================================================
* File    : 02_spice/cla/cla4.sp
* Module  : cla4 (4-Bit Carry Look-Ahead Adder Top Level)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 212T with D-17 sizing (150T base):
*           pg0 (12T) + 3*pg (72T) + carry4 (96T) + 4*sum (32T), max stack = 2.
* =============================================================================

* 4-bit CLA: 1 pg0, 3 pg, 1 carry4, 4 sum
.include 02_spice/cla/pg0.sp
.include 02_spice/cla/pg.sp
.include 02_spice/cla/carry4.sp
.include 02_spice/cla/sum.sp

.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd
Xpg0 a0 b0 tb0 p0 pb0 vdd pg0
Xpg1 a1 b1 gb1 tb1 p1 pb1 vdd pg
Xpg2 a2 b2 gb2 tb2 p2 pb2 vdd pg
Xpg3 a3 b3 gb3 tb3 p3 pb3 vdd pg
Xc a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd carry4
Xs0 pb0 c0b p0 c0 s0 vdd sum
Xs1 pb1 c1b p1 c1 s1 vdd sum
Xs2 pb2 c2b p2 c2 s2 vdd sum
Xs3 pb3 c3b p3 c3 s3 vdd sum
.ends cla4
