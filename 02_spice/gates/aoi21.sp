* =============================================================================
* File    : 02_spice/gates/aoi21.sp
* Module  : aoi21 (AOI21 Compound Gate Subcircuit)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 6T (3P W=20L, 2 series N W=10L + 1 N W=5L),
*           max stack = 2, y = ~(a*b + c), L = 2*LAMBDA.
* =============================================================================

* Output Function: y = ~(a*b + c)
* Pull-down: series (a, b) in parallel with c (max stack = 2)
* Pull-up: series c with parallel (a, b) (max stack = 2)
.subckt aoi21 a b c y vdd
MP1 m c vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP2 y a m vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP3 y b m vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MN1 y b n1 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN2 n1 a 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN3 y c 0 0 CMOSN W={5*LAMBDA} L={2*LAMBDA}
+ AS={5*5*LAMBDA*LAMBDA} AD={5*5*LAMBDA*LAMBDA} PS={10*LAMBDA+2*5*LAMBDA} PD={10*LAMBDA+2*5*LAMBDA}
.ends aoi21
