* =============================================================================
* File    : 02_spice/cla/sum.sp
* Module  : sum (Bit-Slice Sum Generator (s = p XOR c = AOI22))
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* =============================================================================

* s = AOI22(pb, cb, p, c) = p XOR c
.include 02_spice/gates/aoi22.sp

.subckt sum pb cb p c s vdd
Xx pb cb p c s vdd aoi22
.ends sum
