* =============================================================================
* File    : 02_spice/cla/pg.sp
* Module  : pg (Bit-Slice Propagate/Generate Module (Bits 1..3))
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 24T with D-17 parallel copies (16T base):
*           2*nand2 (8T) + 2*nor2 (8T) + aoi21 (6T) + inv (2T), max stack = 2.
* =============================================================================

* gb = NAND2(a, b), tb = NOR2(a, b), p = AOI21(a, b, tb) = a XOR b, pb = INV(p)
.include 02_spice/gates/nand2.sp
.include 02_spice/gates/nor2.sp
.include 02_spice/gates/aoi21.sp
.include 02_spice/gates/inv.sp

.subckt pg a b gb tb p pb vdd
Xg a b gb vdd nand2
Xg_2 a b gb vdd nand2
Xt a b tb vdd nor2
Xt_2 a b tb vdd nor2
Xp a b tb p vdd aoi21
Xi p pb vdd inv wn=5 wp=10
.ends pg
