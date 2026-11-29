* =============================================================================
* File    : 02_spice/cla/pg0.sp
* Module  : pg0 (Bit-0 Propagate Module (No gb needed))
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 12T: nor2 (4T) + aoi21 (6T) + inv (2T),
*           max stack = 2, p = a ^ b, tb = ~(a | b).
* =============================================================================

* tb = NOR2(a, b), p = AOI21(a, b, tb), pb = INV(p)
.include 02_spice/gates/nor2.sp
.include 02_spice/gates/aoi21.sp
.include 02_spice/gates/inv.sp

.subckt pg0 a b tb p pb vdd
Xt a b tb vdd nor2
Xp a b tb p vdd aoi21
Xi p pb vdd inv wn=5 wp=10
.ends pg0
