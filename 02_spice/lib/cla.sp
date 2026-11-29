* Verified: Independently verified — defines nand2 (4T), nor2 (4T), aoi21 (6T), oai21 (6T), aoi22 (8T), maj (10T),
*           pg (24T), pg0 (12T), carry4 (96T), sum (8T), cla4 (212T), cla4_reg (632T); max stack = 2 throughout.
* cla.sp : static CMOS 4-bit carry look-ahead adder, tallest series stack 2 (STATE.md D-13, D-14). 150 transistors.
* Needs common.sp and dff.sp (inv, dff). Widths in lambda, L = 2*LAMBDA, ground is node 0.
* FINAL SIZING (STATE.md D-17): critical gates as parallel copies, see the D-17 comments. Written by 02_spice/cla/gen_cla_lib.py with k = 0.5 (base widths of D-14 times k).
* Transistor counts in the comments below are per single gate (sizing v1); with the D-17 copies: pg 24, pg0 12,
* carry4 96, sum 8, cla4 212, cla4_reg 632 (dff 30, see dff.sp).
* Signals: g = a b, t = a + b, p = a xor b; gb, tb, pb, cb are their complements.
* The carries use t in place of p: g + p c = g + t c (they differ only for a = b = 1, where g = 1 already).

* NAND2: y = not(a b). b is next to the output. 4 transistors.
.subckt nand2 a b y vdd
MP1 y a vdd vdd CMOSP W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MP2 y b vdd vdd CMOSP W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN1 y b n1 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN2 n1 a 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends nand2

* NOR2: y = not(a + b). b is next to the output. 4 transistors.
.subckt nor2 a b y vdd
MP1 m a vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP2 y b m vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MN1 y a 0 0 CMOSN W={5*LAMBDA} L={2*LAMBDA}
+ AS={5*5*LAMBDA*LAMBDA} AD={5*5*LAMBDA*LAMBDA} PS={10*LAMBDA+2*5*LAMBDA} PD={10*LAMBDA+2*5*LAMBDA}
MN2 y b 0 0 CMOSN W={5*LAMBDA} L={2*LAMBDA}
+ AS={5*5*LAMBDA*LAMBDA} AD={5*5*LAMBDA*LAMBDA} PS={10*LAMBDA+2*5*LAMBDA} PD={10*LAMBDA+2*5*LAMBDA}
.ends nor2

* AOI21: y = not(a b + c). Pull-up: c in series with (a parallel b), the pair is next to the output. 6 transistors.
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

* OAI21: y = not((a + b) c). Pull-down: c in series with (a parallel b), the pair is next to the output. 6 transistors.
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

* AOI22: y = not(a b + c d). b and d are next to the output in the pull-down. 8 transistors.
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

* MAJ: mirror carry gate: y = not(a b + c (a + b)) = not(majority). Same network up and down. c is next to the output. 10 transistors.
.subckt maj a b c y vdd
MP1 m1 a vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP2 m1 b vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP3 y c m1 vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP4 m2 b vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP5 y a m2 vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MN1 n1 a 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN2 n1 b 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN3 y c n1 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN4 n2 b 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN5 y a n2 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends maj

* P/G block, bits 1 to 3: gb = NAND2(a,b), tb = NOR2(a,b), p = AOI21(a,b,tb) = a xor b, pb = INV(p). 16 transistors.
.subckt pg a b gb tb p pb vdd
* D-17: Xg drawn 2 times in parallel (k x width)
Xg a b gb vdd nand2
Xg_2 a b gb vdd nand2
* D-17: Xt drawn 2 times in parallel (k x width)
Xt a b tb vdd nor2
Xt_2 a b tb vdd nor2
Xp a b tb p vdd aoi21
Xi p pb vdd inv wn=5 wp=10
.ends pg

* P/G block of bit 0: no gb (c1 comes from the mirror carry gate on a0, b0, c0). 12 transistors.
.subckt pg0 a b tb p pb vdd
Xt a b tb vdd nor2
Xp a b tb p vdd aoi21
Xi p pb vdd inv wn=5 wp=10
.ends pg0

* Carry block, two-level look-ahead with 2-bit group signals. 58 transistors.
*   c1b = not maj(a0, b0, c0)                      c1 = INV(c1b)
*   c2  = OAI21(tb1, c1b; gb1) = g1 + t1 c1        c2b = INV(c2)
*   G21 = OAI21(tb2, gb1; gb2) = g2 + t2 g1        T21 = NOR2(tb2, tb1) = t2 t1
*   G32 = OAI21(tb3, gb2; gb3) = g3 + t3 g2        T32 = NOR2(tb3, tb2) = t3 t2
*   c3b = AOI21(T21, c1; G21) = not(G21 + T21 c1)  c3 = INV(c3b)
*   c4b = AOI21(T32, c2; G32) = not(G32 + T32 c2)  c4 = INV(c4b)
.subckt carry4 a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd
Xi0 c0 c0b vdd inv wn=5 wp=10
* D-17: Xm drawn 3 times in parallel (k x width)
Xm a0 b0 c0 c1b vdd maj
Xm_2 a0 b0 c0 c1b vdd maj
Xm_3 a0 b0 c0 c1b vdd maj
* D-17: Xi1 drawn 2 times in parallel (k x width)
Xi1 c1b c1 vdd inv wn=5 wp=10
Xi1_2 c1b c1 vdd inv wn=5 wp=10
* D-17: Xo2 drawn 2 times in parallel (k x width)
Xo2 tb1 c1b gb1 c2 vdd oai21
Xo2_2 tb1 c1b gb1 c2 vdd oai21
Xi2 c2 c2b vdd inv wn=5 wp=10
Xg21 tb2 gb1 gb2 g21 vdd oai21
Xt21 tb2 tb1 t21 vdd nor2
Xg32 tb3 gb2 gb3 g32 vdd oai21
Xt32 tb3 tb2 t32 vdd nor2
* D-17: Xa3 drawn 2 times in parallel (k x width)
Xa3 t21 c1 g21 c3b vdd aoi21
Xa3_2 t21 c1 g21 c3b vdd aoi21
* D-17: Xi3 drawn 3 times in parallel (k x width)
Xi3 c3b c3 vdd inv wn=5 wp=10
Xi3_2 c3b c3 vdd inv wn=5 wp=10
Xi3_3 c3b c3 vdd inv wn=5 wp=10
Xa4 t32 c2 g32 c4b vdd aoi21
Xi4 c4b c4 vdd inv wn=5 wp=10
.ends carry4

* Sum block of one bit: s = AOI22(pb, cb; p, c) = p xor c. 8 transistors.
.subckt sum pb cb p c s vdd
Xx pb cb p c s vdd aoi22
.ends sum

* 4-bit CLA: pg0, 3 pg, carry4, 4 sum. 12 + 48 + 58 + 32 = 150 transistors.
.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd
Xpg0 a0 b0 tb0 p0 pb0 vdd pg0
Xpg1 a1 b1 gb1 tb1 p1 pb1 vdd pg
Xpg2 a2 b2 gb2 tb2 p2 pb2 vdd pg
Xpg3 a3 b3 gb3 tb3 p3 pb3 vdd pg
Xc a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd carry4
Xs0 pb0 c0b p0 c0 s0 vdd sum
Xs1 pb1 c1b p1 c1 s1 vdd sum
Xs2 pb2 c2b p2 c2 s2 vdd sum
Xs3 pb3 c3b p3 c3 s3 vdd sum
.ends cla4

* Fig. 1(i): 9 input flip-flops, the adder, 5 output flip-flops. ar/br/cr = registered inputs, s/c4 = adder outputs.
* 14 x 20 + 150 = 430 transistors.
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
