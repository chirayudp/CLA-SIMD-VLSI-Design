* =============================================================================
* File    : 02_spice/integration/simd8.sp
* Module  : simd8 (8-Bit SIMD-Reconfigurable Adder Top Level)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 432T with D-17 sizing (308T base):
*           2*cla4 (424T) + cgate (8T), max stack = 2, cin1 = c4 & ~mode.
* =============================================================================

* Part II: CLA0 (low 4 bits), carry gating cell (cgate), CLA1 (high 4 bits)
.include 02_spice/cla/cla4.sp
.include 02_spice/gates/cgate.sp

.subckt simd8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd
Xlo a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 c4 vdd cla4
Xg c4 mode cin1 vdd cgate
Xhi a4 a5 a6 a7 b4 b5 b6 b7 cin1 s4 s5 s6 s7 c8 vdd cla4
.ends simd8
