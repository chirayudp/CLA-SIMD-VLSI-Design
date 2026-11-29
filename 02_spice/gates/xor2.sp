* =============================================================================
* File    : 02_spice/gates/xor2.sp
* Module  : xor2 (2-Input Static XOR Gate (NOR2 + AOI21))
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 10T (nor2 4T + aoi21 6T),
*           max stack = 2, p = ~(a*b + ~(a + b)) = a ^ b.
* =============================================================================

* Design Decision D-8: p = a XOR b = AOI21(a, b, NOR2(a, b))
* 10 transistors total, max stack = 2.
.include 02_spice/gates/nor2.sp
.include 02_spice/gates/aoi21.sp

.subckt xor2 a b p vdd
Xnor a b tb vdd nor2
Xaoi a b tb p vdd aoi21
.ends xor2
