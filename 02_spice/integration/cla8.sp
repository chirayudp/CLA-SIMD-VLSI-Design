* =============================================================================
* File    : 02_spice/integration/cla8.sp
* Module  : cla8 (Baseline Direct 8-Bit CLA (No Gating Cell))
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 424T with D-17 sizing (300T base):
*           2*cla4 (2*212T), c4 wired directly to hi cin, max stack = 2.
* =============================================================================

* Baseline direct 8-bit CLA for delay/power penalty comparison
.include 02_spice/cla/cla4.sp

.subckt cla8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd
Xlo a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 c4 vdd cla4
Xhi a4 a5 a6 a7 b4 b5 b6 b7 c4 s4 s5 s6 s7 c8 vdd cla4
.ends cla8
