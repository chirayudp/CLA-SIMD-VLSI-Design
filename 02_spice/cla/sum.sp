* =============================================================================
* File    : 02_spice/cla/sum.sp
* Module  : sum (Bit-Slice Sum Generator (s = p XOR c = AOI22))
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 8T (single aoi22), max stack = 2,
*           s = ~(pb*cb + p*c) = p ^ c.
* =============================================================================

* s = AOI22(pb, cb, p, c) = p XOR c
.include 02_spice/gates/aoi22.sp

.subckt sum pb cb p c s vdd
Xx pb cb p c s vdd aoi22
.ends sum
