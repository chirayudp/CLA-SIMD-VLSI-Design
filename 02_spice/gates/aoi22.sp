* =============================================================================
* File    : 02_spice/gates/aoi22.sp
* Module  : aoi22 (AOI22 Compound Gate Subcircuit)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 8T (4P W=20L, 4N W=10L),
*           max stack = 2, y = ~(a*b + c*d), L = 2*LAMBDA.
* =============================================================================

* Output Function: y = ~(a*b + c*d)
* Pull-down: series (a, b) in parallel with series (c, d) (max stack = 2)
* Pull-up: parallel (a, b) in series with parallel (c, d) (max stack = 2)
.subckt aoi22 a b c d y vdd
MP1 m a vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP2 m b vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP3 y c m vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP4 y d m vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MN1 y b n1 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN2 n1 a 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN3 y d n2 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN4 n2 c 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends aoi22
