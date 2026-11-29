* =============================================================================
* File    : 02_spice/gates/oai21.sp
* Module  : oai21 (OAI21 Compound Gate Subcircuit)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 6T (2 series P W=20L + 1 P W=10L, 3N W=10L),
*           max stack = 2, y = ~((a + b)*c), L = 2*LAMBDA.
* =============================================================================

* Output Function: y = ~((a + b)*c)
* Pull-down: series c with parallel (a, b) (max stack = 2)
* Pull-up: single c in parallel with series (a, b) (max stack = 2)
.subckt oai21 a b c y vdd
MP1 m a vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP2 y b m vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP3 y c vdd vdd CMOSP W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN1 y a n1 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN2 y b n1 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN3 n1 c 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends oai21
