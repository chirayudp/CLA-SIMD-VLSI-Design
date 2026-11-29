* =============================================================================
* File    : 02_spice/flipflop/dff.sp
* Module  : dff (Positive-Edge Master-Slave TG D Flip-Flop)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 30T with D-17 parallel copies (20T base):
*           15 subcircuits (10 inv + 5 tg), max stack = 1, non-inverting.
* =============================================================================

* Master latch transparent when clk = 0, slave transparent when clk = 1.
* Fully static with back-to-back feedback inverters.
.include 02_spice/gates/inv.sp
.include 02_spice/flipflop/tg.sp

.subckt dff d clk q vdd wo=1
* Local clock inverters (cb = ~clk, ci = clk)
Xck1 clk cb vdd inv wn=10 wp=20
Xck1_2 clk cb vdd inv wn=10 wp=20
Xck1_3 clk cb vdd inv wn=10 wp=20
Xck2 cb ci vdd inv wn=10 wp=20

* Master latch
Xt1 d m1 cb ci vdd tg wn=10 wp=20
Xi1 m1 m2 vdd inv wn=10 wp=20
Xi1_2 m1 m2 vdd inv wn=10 wp=20
Xi2 m2 m1f vdd inv wn=5 wp=10
Xt2 m1f m1 ci cb vdd tg wn=5 wp=10

* Slave latch
Xt3 m2 s1 ci cb vdd tg wn=10 wp=20
Xt3_2 m2 s1 ci cb vdd tg wn=10 wp=20
Xi3 s1 q vdd inv wn={10*wo} wp={20*wo}
Xi3_2 s1 q vdd inv wn={10*wo} wp={20*wo}
Xi4 q s1f vdd inv wn=5 wp=10
Xt4 s1f s1 cb ci vdd tg wn=5 wp=10
.ends dff
