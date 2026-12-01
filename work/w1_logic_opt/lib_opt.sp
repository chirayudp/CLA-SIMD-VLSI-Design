* =============================================================================
* File    : work/w1_logic_opt/lib_opt.sp
* Purpose : Alternative Subcircuits for Task T1 Logic & Architecture Comparisons 2-5
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Notes   : Include AFTER 02_spice/lib/common.sp, 02_spice/lib/dff.sp,
*           02_spice/lib/cla.sp, and 02_spice/lib/simd.sp.
* =============================================================================

* -----------------------------------------------------------------------------
* Comparison 2: Carry-Generation Alternatives (c1 = a0*b0 + c0*(a0+b0))
*   - Mirror maj (10T) + inv (2T) = 12T (already in cla.sp + dff.sp)
*   - Decomposed oai21 carry: nor2 + nand2 + inv + oai21 = 16T, max stack = 2
*   - NAND2-only carry: 6 * nand2 = 24T, max stack = 2
* -----------------------------------------------------------------------------
.subckt carry_oai21 a0 b0 c0 c1 vdd
Xt a0 b0 tb0 vdd nor2
Xg a0 b0 gb0 vdd nand2
Xic c0 c0b vdd inv wn=5 wp=10
Xo tb0 c0b gb0 c1 vdd oai21
.ends carry_oai21

.subckt carry_nand2 a0 b0 c0 c1 vdd
Xia a0 a0 a0b vdd nand2
Xib b0 b0 b0b vdd nand2
Xor a0b b0b t0 vdd nand2
Xg a0 b0 g0b vdd nand2
Xtc c0 t0 tc0b vdd nand2
Xc g0b tc0b c1 vdd nand2
.ends carry_nand2

* -----------------------------------------------------------------------------
* Comparison 3: Propagate (P = A^B) vs Carry-Transfer (T = A+B)
*   - Single-bit cell check: y_p = g + p*c, y_t = g + t*c
*   - pg_p (22T): 2*nand2 (8T) + 1*nor2 (4T) + aoi21 (6T) + 2*inv (4T)
*   - carry4_p (96T): carry4 using pb1..pb3 instead of tb1..tb3
*   - cla4_p (206T): 4-bit CLA using P instead of T in carry4
* -----------------------------------------------------------------------------
.subckt carry1_t a b c y vdd
Xg a b gb vdd nand2
Xt a b tb vdd nor2
Xic c cb vdd inv wn=5 wp=10
Xo tb cb gb y vdd oai21
.ends carry1_t

.subckt carry1_p a b c y vdd
Xg a b gb vdd nand2
Xt a b tb vdd nor2
Xp a b tb p vdd aoi21
Xip p pb vdd inv wn=5 wp=10
Xic c cb vdd inv wn=5 wp=10
Xo pb cb gb y vdd oai21
.ends carry1_p

.subckt pg_p a b gb tb p pb vdd
Xg a b gb vdd nand2
Xg_2 a b gb vdd nand2
Xt a b tb vdd nor2
Xp a b tb p vdd aoi21
Xi p pb vdd inv wn=5 wp=10
Xi_2 p pb vdd inv wn=5 wp=10
.ends pg_p

.subckt carry4_p a0 b0 c0 gb1 gb2 gb3 pb1 pb2 pb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd
Xi0 c0 c0b vdd inv wn=5 wp=10
Xm a0 b0 c0 c1b vdd maj
Xm_2 a0 b0 c0 c1b vdd maj
Xm_3 a0 b0 c0 c1b vdd maj
Xi1 c1b c1 vdd inv wn=5 wp=10
Xi1_2 c1b c1 vdd inv wn=5 wp=10
Xo2 pb1 c1b gb1 c2 vdd oai21
Xo2_2 pb1 c1b gb1 c2 vdd oai21
Xi2 c2 c2b vdd inv wn=5 wp=10
Xg21 pb2 gb1 gb2 g21 vdd oai21
Xt21 pb2 pb1 p21 vdd nor2
Xg32 pb3 gb2 gb3 g32 vdd oai21
Xt32 pb3 pb2 p32 vdd nor2
Xa3 p21 c1 g21 c3b vdd aoi21
Xa3_2 p21 c1 g21 c3b vdd aoi21
Xi3 c3b c3 vdd inv wn=5 wp=10
Xi3_2 c3b c3 vdd inv wn=5 wp=10
Xi3_3 c3b c3 vdd inv wn=5 wp=10
Xa4 p32 c2 g32 c4b vdd aoi21
Xi4 c4b c4 vdd inv wn=5 wp=10
.ends carry4_p

.subckt cla4_p a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd
Xpg0 a0 b0 tb0 p0 pb0 vdd pg0
Xpg1 a1 b1 gb1 tb1 p1 pb1 vdd pg_p
Xpg2 a2 b2 gb2 tb2 p2 pb2 vdd pg_p
Xpg3 a3 b3 gb3 tb3 p3 pb3 vdd pg_p
Xc a0 b0 c0 gb1 gb2 gb3 pb1 pb2 pb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd carry4_p
Xs0 pb0 c0b p0 c0 s0 vdd sum
Xs1 pb1 c1b p1 c1 s1 vdd sum
Xs2 pb2 c2b p2 c2 s2 vdd sum
Xs3 pb3 c3b p3 c3 s3 vdd sum
.ends cla4_p

* -----------------------------------------------------------------------------
* Comparison 4: 4-Bit Adder Architectures
*   - rca4 (130T, max stack = 2): pg0 + maj + inv + sum per bit
*   - cla4_exp (152T, max stack = 5): direct flat OAI carry tree
*   - cla4 (212T D-17 / 150T 1x, max stack = 2): in 02_spice/lib/cla.sp
* -----------------------------------------------------------------------------
.subckt rca4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd
Xic0 c0 c0b vdd inv wn=5 wp=10
Xpg0 a0 b0 tb0 p0 pb0 vdd pg0
Xm0 a0 b0 c0 c1b vdd maj
Xi1 c1b c1 vdd inv wn=5 wp=10
Xs0 pb0 c0b p0 c0 s0 vdd sum
Xpg1 a1 b1 tb1 p1 pb1 vdd pg0
Xm1 a1 b1 c1 c2b vdd maj
Xi2 c2b c2 vdd inv wn=5 wp=10
Xs1 pb1 c1b p1 c1 s1 vdd sum
Xpg2 a2 b2 tb2 p2 pb2 vdd pg0
Xm2 a2 b2 c2 c3b vdd maj
Xi3 c3b c3 vdd inv wn=5 wp=10
Xs2 pb2 c2b p2 c2 s2 vdd sum
Xpg3 a3 b3 tb3 p3 pb3 vdd pg0
Xm3 a3 b3 c3 c4b vdd maj
Xi4 c4b c4 vdd inv wn=5 wp=10
Xs3 pb3 c3b p3 c3 s3 vdd sum
.ends rca4

* Direct flat OAI carry gates for expanded 4-bit CLA (active-low gb, tb, c0b)
* oai_d3: y = ~(gb1 * (tb1 + gb0 * (tb0 + c0b))), 10T, max stack = 3
.subckt oai_d3 gb1 tb1 gb0 tb0 c0b y vdd
MP1 y gb1 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP2 y tb1 p1 vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP3 p1 gb0 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP4 p1 tb0 p2 vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP5 p2 c0b vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MN1 y gb1 n1 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN2 n1 tb1 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN3 n1 gb0 n2 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN4 n2 tb0 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN5 n2 c0b 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends oai_d3

* oai_d4: y = ~(gb2 * (tb2 + gb1 * (tb1 + gb0 * (tb0 + c0b)))), 14T, max stack = 4
.subckt oai_d4 gb2 tb2 gb1 tb1 gb0 tb0 c0b y vdd
MP1 y gb2 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP2 y tb2 p1 vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP3 p1 gb1 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP4 p1 tb1 p2 vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP5 p2 gb0 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP6 p2 tb0 p3 vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP7 p3 c0b vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MN1 y gb2 n1 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN2 n1 tb2 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN3 n1 gb1 n2 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN4 n2 tb1 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN5 n2 gb0 n3 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN6 n3 tb0 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN7 n3 c0b 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends oai_d4

* oai_d5: y = ~(gb3 * (tb3 + gb2 * (tb2 + gb1 * (tb1 + gb0 * (tb0 + c0b))))), 18T, max stack = 5
.subckt oai_d5 gb3 tb3 gb2 tb2 gb1 tb1 gb0 tb0 c0b y vdd
MP1 y gb3 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP2 y tb3 p1 vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP3 p1 gb2 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP4 p1 tb2 p2 vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP5 p2 gb1 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP6 p2 tb1 p3 vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP7 p3 gb0 vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP8 p3 tb0 p4 vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MP9 p4 c0b vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}
MN1 y gb3 n1 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN2 n1 tb3 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN3 n1 gb2 n2 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN4 n2 tb2 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN5 n2 gb1 n3 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN6 n3 tb1 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN7 n3 gb0 n4 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN8 n4 tb0 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
MN9 n4 c0b 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends oai_d5

.subckt pg_exp a b gb tb p pb vdd
Xg a b gb vdd nand2
Xt a b tb vdd nor2
Xp a b tb p vdd aoi21
Xi p pb vdd inv wn=5 wp=10
.ends pg_exp

.subckt cla4_exp a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd
Xpg0 a0 b0 gb0 tb0 p0 pb0 vdd pg_exp
Xpg1 a1 b1 gb1 tb1 p1 pb1 vdd pg_exp
Xpg2 a2 b2 gb2 tb2 p2 pb2 vdd pg_exp
Xpg3 a3 b3 gb3 tb3 p3 pb3 vdd pg_exp
Xic0 c0 c0b vdd inv wn=5 wp=10
Xc1 tb0 c0b gb0 c1 vdd oai21
Xic1 c1 c1b vdd inv wn=5 wp=10
Xc2 gb1 tb1 gb0 tb0 c0b c2 vdd oai_d3
Xic2 c2 c2b vdd inv wn=5 wp=10
Xc3 gb2 tb2 gb1 tb1 gb0 tb0 c0b c3 vdd oai_d4
Xic3 c3 c3b vdd inv wn=5 wp=10
Xc4 gb3 tb3 gb2 tb2 gb1 tb1 gb0 tb0 c0b c4 vdd oai_d5
Xs0 pb0 c0b p0 c0 s0 vdd sum
Xs1 pb1 c1b p1 c1 s1 vdd sum
Xs2 pb2 c2b p2 c2 s2 vdd sum
Xs3 pb3 c3b p3 c3 s3 vdd sum
.ends cla4_exp

* -----------------------------------------------------------------------------
* Comparison 5: SIMD Carry-Gating Alternatives
*   - cgate (8T, inv + nand2 + inv, max stack = 2): in 02_spice/lib/simd.sp
*   - cgate_nor2 (4T, nor2(c4b, mode), max stack = 2)
*   - cgate_tg (5T, inv + tg + NMOS pulldown, max stack = 1)
* -----------------------------------------------------------------------------
.subckt cgate_nor2 c4b mode cin1 vdd
Xn c4b mode cin1 vdd nor2
.ends cgate_nor2

.subckt cgate_tg c4 mode cin1 vdd
Xim mode mb vdd inv wn=5 wp=10
Xtg c4 cin1 mb mode vdd tg wn=10 wp=20
MNpd cin1 mode 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}
.ends cgate_tg

* Helper carry4/cla4 exposing c4b directly (exact copy of cla.sp with c4b port)
.subckt carry4_c4b a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 c4b vdd
Xi0 c0 c0b vdd inv wn=5 wp=10
Xm a0 b0 c0 c1b vdd maj
Xm_2 a0 b0 c0 c1b vdd maj
Xm_3 a0 b0 c0 c1b vdd maj
Xi1 c1b c1 vdd inv wn=5 wp=10
Xi1_2 c1b c1 vdd inv wn=5 wp=10
Xo2 tb1 c1b gb1 c2 vdd oai21
Xo2_2 tb1 c1b gb1 c2 vdd oai21
Xi2 c2 c2b vdd inv wn=5 wp=10
Xg21 tb2 gb1 gb2 g21 vdd oai21
Xt21 tb2 tb1 t21 vdd nor2
Xg32 tb3 gb2 gb3 g32 vdd oai21
Xt32 tb3 tb2 t32 vdd nor2
Xa3 t21 c1 g21 c3b vdd aoi21
Xa3_2 t21 c1 g21 c3b vdd aoi21
Xi3 c3b c3 vdd inv wn=5 wp=10
Xi3_2 c3b c3 vdd inv wn=5 wp=10
Xi3_3 c3b c3 vdd inv wn=5 wp=10
Xa4 t32 c2 g32 c4b vdd aoi21
Xi4 c4b c4 vdd inv wn=5 wp=10
.ends carry4_c4b

.subckt cla4_c4b a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 c4b vdd
Xpg0 a0 b0 tb0 p0 pb0 vdd pg0
Xpg1 a1 b1 gb1 tb1 p1 pb1 vdd pg
Xpg2 a2 b2 gb2 tb2 p2 pb2 vdd pg
Xpg3 a3 b3 gb3 tb3 p3 pb3 vdd pg
Xc a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 c4b vdd carry4_c4b
Xs0 pb0 c0b p0 c0 s0 vdd sum
Xs1 pb1 c1b p1 c1 s1 vdd sum
Xs2 pb2 c2b p2 c2 s2 vdd sum
Xs3 pb3 c3b p3 c3 s3 vdd sum
.ends cla4_c4b

.subckt simd8_nor2 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd
Xlo a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 c4 c4b vdd cla4_c4b
Xg c4b mode cin1 vdd cgate_nor2
Xhi a4 a5 a6 a7 b4 b5 b6 b7 cin1 s4 s5 s6 s7 c8 vdd cla4
.ends simd8_nor2

.subckt simd8_tg a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd
Xlo a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 c4 vdd cla4
Xg c4 mode cin1 vdd cgate_tg
Xhi a4 a5 a6 a7 b4 b5 b6 b7 cin1 s4 s5 s6 s7 c8 vdd cla4
.ends simd8_tg
