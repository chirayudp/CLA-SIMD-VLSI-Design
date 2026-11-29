* =============================================================================
* File    : 02_spice/integration/cla4_reg.sp
* Module  : cla4_reg (Registered 4-Bit CLA Circuit (Part I Top))
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 632T with D-17 sizing (430T base):
*           14 dff (420T) + cla4 (212T), max stack = 2, matches Fig. 1(i).
* =============================================================================

* Fig 1(i): 9 input DFFs (ar0..3, br0..3, cr), CLA4 adder, 5 output DFFs (qs0..3, qc4)
.include 02_spice/flipflop/dff.sp
.include 02_spice/cla/cla4.sp

.subckt cla4_reg a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd
Xfa0 a0 clk ar0 vdd dff
Xfa1 a1 clk ar1 vdd dff
Xfa2 a2 clk ar2 vdd dff
Xfa3 a3 clk ar3 vdd dff
Xfb0 b0 clk br0 vdd dff
Xfb1 b1 clk br1 vdd dff
Xfb2 b2 clk br2 vdd dff
Xfb3 b3 clk br3 vdd dff
Xfc0 c0 clk cr vdd dff
Xadd ar0 ar1 ar2 ar3 br0 br1 br2 br3 cr s0 s1 s2 s3 c4 vdd cla4
Xfs0 s0 clk qs0 vdd dff
Xfs1 s1 clk qs1 vdd dff
Xfs2 s2 clk qs2 vdd dff
Xfs3 s3 clk qs3 vdd dff
Xfc4 c4 clk qc4 vdd dff
.ends cla4_reg
