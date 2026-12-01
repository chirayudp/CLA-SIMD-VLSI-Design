* =============================================================================
* File    : work/w1_logic_opt/lib_xor.sp
* Purpose : 12T Complementary Static CMOS XOR Alternative for Comparison 1
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Notes   : Include AFTER 02_spice/gates/xor2.sp and 02_spice/alternatives/xor2_tg.sp
*           (which already provide inv, tg, nor2, aoi21). Defines aoi22_x and xor2_12t.
* =============================================================================

* AOI22 (8T, max stack = 2): y = ~(a*b + c*d)
.subckt aoi22_x a b c d y vdd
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
.ends aoi22_x

* 12T Complementary Static CMOS XOR (2*inv 4T + aoi22_x 8T = 12T, max stack = 2)
* p = ~(a*b + ~a*~b) = a ^ b
.subckt xor2_12t a b p vdd
Xia a ab vdd inv wn=5 wp=10
Xib b bb vdd inv wn=5 wp=10
Xx a b ab bb p vdd aoi22_x
.ends xor2_12t
