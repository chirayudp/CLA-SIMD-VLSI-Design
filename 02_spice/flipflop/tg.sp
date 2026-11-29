* =============================================================================
* File    : 02_spice/flipflop/tg.sp
* Module  : tg (CMOS Transmission Gate Subcircuit)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 2T (1 PMOS, 1 NMOS in parallel),
*           max stack = 1, conducts when cn=1 and cp=0, L = 2*LAMBDA.
* =============================================================================

* On when cn = 1 and cp = 0
.subckt tg a b cn cp vdd wn=10 wp=20
MP a cp b vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AS={5*wp*LAMBDA*LAMBDA} AD={5*wp*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wp*LAMBDA} PD={10*LAMBDA+2*wp*LAMBDA}
MN a cn b 0 CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AS={5*wn*LAMBDA*LAMBDA} AD={5*wn*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wn*LAMBDA} PD={10*LAMBDA+2*wn*LAMBDA}
.ends tg
