* =============================================================================
* File    : 02_spice/cla/carry4.sp
* Module  : carry4 (4-Bit Two-Level Look-Ahead Carry Generator)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 96T with D-17 parallel copies (58T base),
*           max stack = 2, 2-bit group lookahead (G21/T21, G32/T32).
* =============================================================================

* Two-level look-ahead carry generator:
*   c1b = ~MAJ(a0, b0, c0), c1 = INV(c1b)
*   c2  = OAI21(tb1, c1b, gb1) = g1 + t1*c1, c2b = INV(c2)
*   G21 = OAI21(tb2, gb1, gb2), T21 = NOR2(tb2, tb1)
*   G32 = OAI21(tb3, gb2, gb3), T32 = NOR2(tb3, tb2)
*   c3b = AOI21(T21, c1, G21), c3 = INV(c3b)
*   c4b = AOI21(T32, c2, G32), c4 = INV(c4b)
.include 02_spice/gates/inv.sp
.include 02_spice/gates/maj.sp
.include 02_spice/gates/oai21.sp
.include 02_spice/gates/aoi21.sp
.include 02_spice/gates/nor2.sp

.subckt carry4 a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd
Xi0 c0 c0b vdd inv wn=5 wp=10
Xm a0 b0 c0 c1b vdd maj
Xm_2 a0 b0 c0 c1b vdd maj
Xm_3 a0 b0 c0 c1b vdd maj
Xi1 c1b c1 vdd inv wn=5 wp=10
Xi1_2 c1b c1 vdd inv wn=5 wp=10
Xo2 tb1 c1b gb1 c2 vdd oai21
Xo2_2 tb1 c1b gb1 c2 vdd oai21
Xi2 c2 c2b vdd inv wn=5 wp=10
Xg21 tb2 gb1 gb2 g21 vdd oai21
Xt21 tb2 tb1 t21 vdd nor2
Xg32 tb3 gb2 gb3 g32 vdd oai21
Xt32 tb3 tb2 t32 vdd nor2
Xa3 t21 c1 g21 c3b vdd aoi21
Xa3_2 t21 c1 g21 c3b vdd aoi21
Xi3 c3b c3 vdd inv wn=5 wp=10
Xi3_2 c3b c3 vdd inv wn=5 wp=10
Xi3_3 c3b c3 vdd inv wn=5 wp=10
Xa4 t32 c2 g32 c4b vdd aoi21
Xi4 c4b c4 vdd inv wn=5 wp=10
.ends carry4
