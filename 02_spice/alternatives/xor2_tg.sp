* =============================================================================
* File    : 02_spice/alternatives/xor2_tg.sp
* Module  : xor2_tg (2-Input Transmission Gate XOR Alternative)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 8T (2 inv 5/10 + 2 tg 10/20), max stack = 1,
*           p = (~a & b) | (a & ~b) = a ^ b.
* =============================================================================

* Alternative Topology: Transmission Gate (TG) based XOR
* 8 transistors (2 inverters + 2 TGs)
.include 02_spice/gates/inv.sp
.include 02_spice/flipflop/tg.sp

.subckt xor2_tg a b p vdd
Xia a ab vdd inv wn=5 wp=10
Xib b bb vdd inv wn=5 wp=10
Xt1 b p ab a vdd tg wn=10 wp=20
Xt2 bb p a ab vdd tg wn=10 wp=20
.ends xor2_tg
