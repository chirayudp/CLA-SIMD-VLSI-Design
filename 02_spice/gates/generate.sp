* =============================================================================
* File    : 02_spice/gates/generate.sp
* Module  : generate (Generate Gate (g = a AND b = INV(NAND2)))
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* =============================================================================

* True polarity generate gate: g = a AND b
* 6 transistors, max stack = 2.
.include 02_spice/gates/nand2.sp
.include 02_spice/gates/inv.sp

.subckt generate a b g vdd
Xn a b gb vdd nand2
Xi gb g vdd inv wn=10 wp=20
.ends generate
