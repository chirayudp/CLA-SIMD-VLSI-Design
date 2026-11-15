* NGSPICE file created from cla4_reg.ext - technology: scmos

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 a y 0.07fF
C1 vdd a 0.06fF
C2 vdd y 0.02fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
.ends

.subckt aoi21 vdd gnd a b c y a_6_44#
M1000 a_17_10# a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=1.0935p ps=5.94u
M1001 gnd c y Gnd CMOSN w=0.45u l=0.18u
+  ad=0p pd=0u as=0.9315p ps=4.32u
M1002 vdd c a_6_44# vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=3.726p ps=11.34u
M1003 a_6_44# b y vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=2.268p ps=6.12u
M1004 y a a_6_44# vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1005 y b a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
C0 vdd a 0.06fF
C1 a a_6_44# 0.06fF
C2 vdd y 0.05fF
C3 y a_6_44# 0.05fF
C4 vdd b 0.06fF
C5 b a_6_44# 0.06fF
C6 c y 0.05fF
C7 vdd a_6_44# 0.23fF
C8 vdd c 0.06fF
C9 b y 0.13fF
C10 gnd Gnd 0.08fF
C11 y Gnd 0.12fF
C12 c Gnd 0.26fF
C13 b Gnd 0.26fF
C14 a Gnd 0.23fF
C15 vdd Gnd 2.65fF
C16 a_6_44# Gnd 0.00fF
.ends

.subckt nor2 vdd gnd a b y a_17_44#
M1000 y b gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.729p pd=5.04u as=0.567p ps=3.42u
M1001 y b a_17_44# vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=2.268p ps=6.12u
M1002 gnd a y Gnd CMOSN w=0.45u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1003 a_17_44# a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=1.458p ps=5.22u
C0 y gnd 0.05fF
C1 y a 0.09fF
C2 vdd a 0.06fF
C3 y b 0.16fF
C4 y vdd 0.02fF
C5 vdd b 0.06fF
C6 gnd Gnd 0.09fF
C7 y Gnd 0.20fF
C8 b Gnd 0.26fF
C9 a Gnd 0.23fF
C10 vdd Gnd 1.99fF
.ends

.subckt pg0 a b tb p pb vdd gnd xt/a_17_44# xp/a_6_44#
Xxi vdd gnd p pb inv_5_10
Xxp vdd gnd a b tb p xp/a_6_44# aoi21
Xxt vdd gnd a b tb xt/a_17_44# nor2
C0 vdd a 0.14fF
C1 b xt/a_17_44# 0.01fF
C2 a p 0.01fF
C3 xp/a_6_44# a 0.01fF
C4 p pb 0.01fF
C5 tb b 0.22fF
C6 vdd b 0.11fF
C7 b p 0.12fF
C8 tb vdd 0.92fF
C9 tb p 0.10fF
C10 a xt/a_17_44# 0.02fF
C11 xp/a_6_44# b 0.25fF
C12 vdd p 0.18fF
C13 xp/a_6_44# tb 0.01fF
C14 xp/a_6_44# p 0.02fF
C15 a b 0.12fF
C16 tb a 0.06fF
C17 gnd Gnd 0.31fF
C18 tb Gnd 0.61fF
C19 b Gnd 0.60fF
C20 a Gnd 0.61fF
C21 vdd Gnd 0.57fF
C22 p Gnd 0.12fF
C23 pb Gnd 0.09fF
.ends

.subckt nand2 vdd gnd a b y
M1000 a_17_10# a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=0.729p ps=3.42u
M1001 y b vdd vdd CMOSP w=0.9u l=0.18u
+  ad=1.458p pd=6.84u as=1.134p ps=4.32u
M1002 vdd a y vdd CMOSP w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1003 y b a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0p ps=0u
C0 b y 0.13fF
C1 a y 0.06fF
C2 b vdd 0.06fF
C3 vdd y 0.09fF
C4 a vdd 0.06fF
C5 gnd Gnd 0.06fF
C6 y Gnd 0.14fF
C7 b Gnd 0.26fF
C8 a Gnd 0.23fF
C9 vdd Gnd 1.99fF
.ends

.subckt pg a b gb tb p pb vdd gnd xp/a_6_44#
Xxt_2 vdd gnd a b tb xt_2/a_17_44# nor2
Xxg_2 vdd gnd a b gb nand2
Xxg vdd gnd a b gb nand2
Xxi vdd gnd p pb inv_5_10
Xxp vdd gnd a b tb p xp/a_6_44# aoi21
Xxt vdd gnd a b tb xt/a_17_44# nor2
C0 a b 0.53fF
C1 b tb 0.44fF
C2 xt/a_17_44# b 0.02fF
C3 gb b 0.47fF
C4 a vdd 0.46fF
C5 vdd tb 1.54fF
C6 a p 0.01fF
C7 gb vdd 1.04fF
C8 tb p 0.10fF
C9 b vdd 0.72fF
C10 b p 0.12fF
C11 a xt_2/a_17_44# 0.02fF
C12 xp/a_6_44# a 0.01fF
C13 xp/a_6_44# tb 0.01fF
C14 vdd p 0.19fF
C15 b xt_2/a_17_44# 0.02fF
C16 xp/a_6_44# b 0.21fF
C17 pb p 0.01fF
C18 xp/a_6_44# p 0.02fF
C19 a tb 0.12fF
C20 xt/a_17_44# a 0.02fF
C21 a gb 0.26fF
C22 tb Gnd 0.52fF
C23 pb Gnd 0.09fF
C24 p Gnd 0.41fF
C25 gnd Gnd 0.33fF
C26 gb Gnd 0.28fF
C27 b Gnd 0.68fF
C28 a Gnd 0.68fF
C29 vdd Gnd 1.14fF
.ends

.subckt inv_10_20 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
M1001 y a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.458p ps=5.22u
C0 vdd a 0.06fF
C1 vdd y 0.02fF
C2 y a 0.07fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
.ends

.subckt tg_10_20 vdd gnd a b cn cp
M1000 b cn a Gnd CMOSN w=0.9u l=0.18u
+  ad=0.648p pd=3.24u as=0.648p ps=3.24u
M1001 b cp a vdd CMOSP w=1.8u l=0.18u
+  ad=1.296p pd=5.04u as=1.296p ps=5.04u
C0 vdd b 0.02fF
C1 gnd a 0.07fF
C2 cp b 0.11fF
C3 cn a 0.11fF
C4 vdd cp 0.20fF
C5 gnd b 0.07fF
C6 vdd a 0.02fF
C7 gnd Gnd 0.09fF
C8 cn Gnd 0.27fF
C9 b Gnd 0.14fF
C10 a Gnd 0.14fF
C11 cp Gnd 0.12fF
C12 vdd Gnd 1.99fF
.ends

.subckt tg_5_10 vdd gnd a b cn cp
M1000 b cn a Gnd CMOSN w=0.45u l=0.18u
+  ad=0.324p pd=2.34u as=0.324p ps=2.34u
M1001 b cp a vdd CMOSP w=0.9u l=0.18u
+  ad=0.648p pd=3.24u as=0.648p ps=3.24u
C0 cp vdd 0.20fF
C1 gnd a 0.07fF
C2 cn a 0.11fF
C3 vdd a 0.02fF
C4 b gnd 0.07fF
C5 b cp 0.11fF
C6 b vdd 0.02fF
C7 gnd Gnd 0.09fF
C8 cn Gnd 0.27fF
C9 b Gnd 0.17fF
C10 a Gnd 0.17fF
C11 cp Gnd 0.12fF
C12 vdd Gnd 1.99fF
.ends

.subckt dff d clk q vdd gnd ci s1 cb m1f m2 m1 s1f
Xxck1_2 vdd gnd clk cb inv_10_20
Xxck1_3 vdd gnd clk cb inv_10_20
Xxi1 vdd gnd m1 m2 inv_10_20
Xxi2 vdd gnd m2 m1f inv_5_10
Xxi3 vdd gnd s1 q inv_10_20
Xxi4 vdd gnd q s1f inv_5_10
Xxck1 vdd gnd clk cb inv_10_20
Xxck2 vdd gnd cb ci inv_10_20
Xxt3_2 vdd gnd m2 s1 ci cb tg_10_20
Xxi3_2 vdd gnd s1 q inv_10_20
Xxt1 vdd gnd d m1 cb ci tg_10_20
Xxt2 vdd gnd m1f m1 ci cb tg_5_10
Xxt3 vdd gnd m2 s1 ci cb tg_10_20
Xxt4 vdd gnd s1f s1 cb ci tg_5_10
Xxi1_2 vdd gnd m1 m2 inv_10_20
C0 q vdd 0.31fF
C1 cb m1 0.52fF
C2 cb vdd 2.32fF
C3 m1 m2 0.32fF
C4 cb m1f 0.11fF
C5 gnd s1 0.00fF
C6 cb ci 0.89fF
C7 s1 vdd 2.55fF
C8 m2 vdd 1.69fF
C9 vdd clk 0.24fF
C10 m1f m2 0.20fF
C11 ci s1 0.20fF
C12 ci m2 0.35fF
C13 ci d 0.01fF
C14 s1f vdd 0.52fF
C15 q s1 0.24fF
C16 s1f ci 0.11fF
C17 cb s1 0.33fF
C18 cb m2 0.29fF
C19 cb clk 0.42fF
C20 cb d 0.01fF
C21 q s1f 0.14fF
C22 m2 s1 0.05fF
C23 m1 vdd 2.01fF
C24 cb s1f 0.02fF
C25 m1f m1 0.21fF
C26 ci m1 0.26fF
C27 s1f s1 0.16fF
C28 m1f vdd 0.85fF
C29 ci vdd 1.22fF
C30 m1f ci 0.13fF
C31 m1f Gnd 0.33fF
C32 m1 Gnd 0.17fF
C33 d Gnd 0.09fF
C34 ci Gnd 0.74fF
C35 s1 Gnd 0.51fF
C36 gnd Gnd 0.34fF
C37 clk Gnd 0.86fF
C38 vdd Gnd 2.20fF
C39 s1f Gnd 0.48fF
C40 q Gnd 0.29fF
C41 m2 Gnd 0.79fF
C42 cb Gnd 0.59fF
.ends

.subckt oai21 vdd gnd c a b y a_33_44# a_17_10#
M1000 a_17_10# c gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.863p pd=7.74u as=0.729p ps=3.42u
M1001 y b a_33_44# vdd CMOSP w=1.8u l=0.18u
+  ad=2.187p pd=8.64u as=2.268p ps=6.12u
M1002 a_33_44# a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=1.863p ps=6.12u
M1003 vdd c y vdd CMOSP w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1004 a_17_10# b y Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=1.134p ps=4.32u
M1005 y a a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
C0 b y 0.12fF
C1 vdd b 0.06fF
C2 a a_17_10# 0.06fF
C3 y a_17_10# 0.09fF
C4 a y 0.13fF
C5 vdd a 0.06fF
C6 b a_17_10# 0.06fF
C7 c y 0.06fF
C8 vdd c 0.06fF
C9 vdd y 0.11fF
C10 gnd a_17_10# 0.37fF
C11 gnd Gnd 0.08fF
C12 y Gnd 0.13fF
C13 c Gnd 0.23fF
C14 b Gnd 0.26fF
C15 a Gnd 0.26fF
C16 vdd Gnd 2.65fF
C17 a_17_10# Gnd 0.03fF
.ends

.subckt maj vdd gnd b a c y a_17_44# a_49_10# a_49_44#
M1000 a_17_10# b gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=1.863p ps=7.74u
M1001 a_49_44# c y vdd CMOSP w=1.8u l=0.18u
+  ad=3.726p pd=11.34u as=2.268p ps=6.12u
M1002 a_49_10# b gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.863p pd=7.74u as=0p ps=0u
M1003 y a a_17_44# vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=2.268p ps=6.12u
M1004 gnd a a_49_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1005 a_17_44# b vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=3.726p ps=11.34u
M1006 a_49_10# c y Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=1.134p ps=4.32u
M1007 a_49_44# b vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1008 y a a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1009 vdd a a_49_44# vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
C0 vdd b 0.13fF
C1 a vdd 0.13fF
C2 y vdd 0.07fF
C3 a_49_44# vdd 0.10fF
C4 a_17_10# b 0.01fF
C5 a a_17_10# 0.01fF
C6 gnd b 0.64fF
C7 a gnd 0.01fF
C8 c vdd 0.06fF
C9 a_49_10# gnd 0.02fF
C10 a b 0.06fF
C11 y a 0.11fF
C12 a_49_44# b 0.09fF
C13 a_49_44# a 0.09fF
C14 a_49_10# b 0.18fF
C15 a_49_10# a 0.22fF
C16 c b 0.00fF
C17 c a 0.00fF
C18 y c 0.05fF
C19 gnd Gnd 0.29fF
C20 y Gnd 0.08fF
C21 c Gnd 0.26fF
C22 a Gnd 0.34fF
C23 b Gnd 0.45fF
C24 vdd Gnd 3.97fF
C25 a_49_10# Gnd 0.10fF
C26 a_49_44# Gnd 0.00fF
.ends

.subckt carry4 a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd
+ xa4/a_6_44# xm/a_49_44# xa3/a_6_44# c4b xo2_2/a_17_10# g32 t32 xg32/a_33_44# xm/a_17_44#
+ xt32/a_17_44# xm/a_49_10# g21
Xxo2 vdd gnd gb1 tb1 c1b c2 xo2/a_33_44# xo2/a_17_10# oai21
Xxi0 vdd gnd c0 c0b inv_5_10
Xxa3_2 vdd gnd t21 c1 g21 c3b xa3_2/a_6_44# aoi21
Xxi1 vdd gnd c1b c1 inv_5_10
Xxm_2 vdd gnd b0 a0 c0 c1b xm_2/a_17_44# xm_2/a_49_10# xm_2/a_49_44# maj
Xxi2 vdd gnd c2 c2b inv_5_10
Xxm_3 vdd gnd b0 a0 c0 c1b xm_3/a_17_44# xm_3/a_49_10# xm_3/a_49_44# maj
Xxi3 vdd gnd c3b c3 inv_5_10
Xxi4 vdd gnd c4b c4 inv_5_10
Xxa3 vdd gnd t21 c1 g21 c3b xa3/a_6_44# aoi21
Xxo2_2 vdd gnd gb1 tb1 c1b c2 xo2_2/a_33_44# xo2_2/a_17_10# oai21
Xxa4 vdd gnd t32 c2 g32 c4b xa4/a_6_44# aoi21
Xxt21 vdd gnd tb2 tb1 t21 xt21/a_17_44# nor2
Xxt32 vdd gnd tb3 tb2 t32 xt32/a_17_44# nor2
Xxg21 vdd gnd gb2 tb2 gb1 g21 xg21/a_33_44# xg21/a_17_10# oai21
Xxg32 vdd gnd gb3 tb3 gb2 g32 xg32/a_33_44# xg32/a_17_10# oai21
Xxm vdd gnd b0 a0 c0 c1b xm/a_17_44# xm/a_49_10# xm/a_49_44# maj
Xxi3_2 vdd gnd c3b c3 inv_5_10
Xxi3_3 vdd gnd c3b c3 inv_5_10
Xxi1_2 vdd gnd c1b c1 inv_5_10
C0 tb1 c1b 0.30fF
C1 xo2_2/a_33_44# c1b 0.01fF
C2 c2 tb3 0.09fF
C3 tb2 g21 0.18fF
C4 b0 a0 0.42fF
C5 gb1 c1b 0.05fF
C6 c2 tb1 0.25fF
C7 c2 xo2_2/a_33_44# 0.03fF
C8 a0 xm_2/a_17_44# 0.02fF
C9 c2 gb1 0.30fF
C10 c3b c3 0.29fF
C11 g21 gb2 0.07fF
C12 c3b vdd 1.81fF
C13 t32 vdd 1.51fF
C14 a0 xm_2/a_49_44# 0.02fF
C15 b0 xm/a_17_44# 0.02fF
C16 a0 vdd 0.34fF
C17 t21 vdd 0.24fF
C18 xa3/a_6_44# c3b 0.07fF
C19 c3b xa3_2/a_6_44# 0.07fF
C20 g21 vdd 2.66fF
C21 tb2 tb1 0.11fF
C22 tb2 xo2_2/a_33_44# 0.01fF
C23 g32 tb3 0.17fF
C24 tb2 gb1 0.17fF
C25 xa3/a_6_44# t21 0.02fF
C26 tb3 gb2 0.06fF
C27 c2 c2b 0.01fF
C28 t21 xa3_2/a_6_44# 0.01fF
C29 xa3/a_6_44# g21 0.01fF
C30 a0 xm/a_49_44# 0.02fF
C31 xo2/a_33_44# tb1 0.01fF
C32 c1 vdd 0.70fF
C33 g21 xa3_2/a_6_44# 0.01fF
C34 tb3 xt32/a_17_44# 0.01fF
C35 c2 xg21/a_33_44# 0.01fF
C36 t32 c4b 0.06fF
C37 tb3 vdd 0.13fF
C38 tb1 vdd 0.58fF
C39 c0 xm_3/a_49_44# 0.01fF
C40 xa3/a_6_44# c1 0.12fF
C41 c2 c1b 0.33fF
C42 c2 xa4/a_6_44# 0.26fF
C43 c1 xa3_2/a_6_44# 0.29fF
C44 gb1 vdd 1.05fF
C45 c0 c1b 0.37fF
C46 tb2 xt21/a_17_44# 0.01fF
C47 xg32/a_33_44# tb3 0.02fF
C48 tb2 xg21/a_33_44# 0.02fF
C49 a0 xm_3/a_17_44# 0.02fF
C50 tb2 c1b 0.11fF
C51 tb2 c2 0.45fF
C52 t21 c3b 0.08fF
C53 xa4/a_6_44# g32 0.01fF
C54 b0 c1b 0.12fF
C55 c2 g32 0.12fF
C56 g21 c3b 0.41fF
C57 xo2/a_33_44# c1b 0.01fF
C58 c2 gb2 0.11fF
C59 b0 c0 0.11fF
C60 xo2/a_33_44# c2 0.04fF
C61 t21 g21 0.06fF
C62 c2 xt32/a_17_44# 0.01fF
C63 c0 xm_2/a_49_44# 0.01fF
C64 c1 c3b 0.39fF
C65 vdd c1b 1.66fF
C66 c2 vdd 0.67fF
C67 a0 xm/a_17_44# 0.01fF
C68 c0 vdd 2.77fF
C69 t21 c1 0.14fF
C70 c4b c2b 0.01fF
C71 tb2 gb2 0.06fF
C72 g21 c1 0.25fF
C73 tb2 xo2/a_33_44# 0.01fF
C74 g32 gb2 0.18fF
C75 t21 tb1 0.06fF
C76 tb2 xt32/a_17_44# 0.01fF
C77 b0 xm_2/a_17_44# 0.02fF
C78 c2 xg32/a_33_44# 0.01fF
C79 c0 xm/a_49_44# 0.01fF
C80 g21 tb1 0.16fF
C81 tb2 vdd 0.34fF
C82 b0 xm_2/a_49_44# 0.02fF
C83 gb1 g21 0.49fF
C84 c4b xa4/a_6_44# 0.03fF
C85 g32 vdd 0.58fF
C86 b0 vdd 0.26fF
C87 c2 c4b 0.33fF
C88 gb2 vdd 0.59fF
C89 c3 vdd 0.45fF
C90 xg32/a_33_44# g32 0.02fF
C91 b0 xm/a_49_44# 0.02fF
C92 tb1 xo2_2/a_33_44# 0.01fF
C93 xg32/a_33_44# gb2 0.01fF
C94 c4b c4 0.01fF
C95 gb1 tb1 0.14fF
C96 c3b c1b 0.11fF
C97 c0b c0 0.01fF
C98 c4b g32 0.05fF
C99 t32 xa4/a_6_44# 0.07fF
C100 xg21/a_33_44# g21 0.02fF
C101 t32 c2 0.37fF
C102 a0 c1b 0.34fF
C103 a0 c0 0.40fF
C104 g21 c1b 0.11fF
C105 c2 g21 0.28fF
C106 c4b vdd 0.19fF
C107 xt21/a_17_44# tb1 0.01fF
C108 b0 xm_3/a_17_44# 0.01fF
C109 c1 c1b 0.27fF
C110 tb2 t32 0.12fF
C111 xg21/a_33_44# gb1 0.01fF
C112 t32 g32 0.21fF
C113 t32 gb2 0.05fF
C114 c0 Gnd 0.31fF
C115 a0 Gnd -0.16fF
C116 b0 Gnd 0.44fF
C117 g32 Gnd 0.61fF
C118 gb3 Gnd 0.09fF
C119 gb2 Gnd 0.49fF
C120 tb3 Gnd 0.13fF
C121 g21 Gnd 0.15fF
C122 gb1 Gnd 0.39fF
C123 t32 Gnd 0.35fF
C124 tb2 Gnd 0.60fF
C125 c4b Gnd 0.29fF
C126 c3b Gnd 0.36fF
C127 c1 Gnd 0.68fF
C128 t21 Gnd 0.61fF
C129 gnd Gnd 0.32fF
C130 c4 Gnd 0.09fF
C131 vdd Gnd 4.14fF
C132 c3 Gnd -0.76fF
C133 c2b Gnd 0.09fF
C134 c2 Gnd 0.62fF
C135 c0b Gnd 0.09fF
C136 c1b Gnd 0.45fF
C137 tb1 Gnd 0.88fF
.ends

.subckt aoi22 vdd gnd a b d c y a_6_44# a_17_10# a_49_10#
M1000 a_17_10# a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=1.458p ps=6.84u
M1001 y d a_6_44# vdd CMOSP w=1.8u l=0.18u
+  ad=2.268p pd=6.12u as=5.184p ps=16.56u
M1002 a_6_44# b vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=2.268p ps=6.12u
M1003 gnd c a_49_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=1.134p ps=4.32u
M1004 vdd a a_6_44# vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1005 a_49_10# d y Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=1.134p ps=4.32u
M1006 y b a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1007 a_6_44# c y vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
C0 a a_6_44# 0.06fF
C1 y a_6_44# 0.09fF
C2 a vdd 0.06fF
C3 a_6_44# c 0.06fF
C4 y vdd 0.05fF
C5 c vdd 0.06fF
C6 a_6_44# vdd 0.09fF
C7 y d 0.12fF
C8 a_6_44# d 0.06fF
C9 y b 0.07fF
C10 a_6_44# b 0.06fF
C11 vdd d 0.06fF
C12 b vdd 0.06fF
C13 gnd Gnd 0.12fF
C14 y Gnd 0.12fF
C15 c Gnd 0.26fF
C16 d Gnd 0.26fF
C17 b Gnd 0.26fF
C18 a Gnd 0.23fF
C19 vdd Gnd 3.31fF
C20 a_6_44# Gnd 0.00fF
.ends

.subckt sum pb cb p c s vdd gnd xx/a_17_10# xx/a_49_10# xx/a_6_44#
Xxx vdd gnd pb cb c p s xx/a_6_44# xx/a_17_10# xx/a_49_10# aoi22
C0 gnd Gnd 0.26fF
C1 s Gnd 0.09fF
C2 p Gnd 0.09fF
C3 c Gnd 0.09fF
C4 cb Gnd 0.09fF
C5 pb Gnd 0.09fF
C6 vdd Gnd 0.32fF
.ends

.subckt cla4_reg_pex a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd gnd
Xxpg0 ar0 br0 xpg0/tb p0 pb0 vdd gnd xpg0/xt/a_17_44# xpg0/xp/a_6_44# pg0
Xxpg1 ar1 br1 gb1 tb1 p1 pb1 vdd gnd xpg1/xp/a_6_44# pg
Xxpg2 ar2 br2 gb2 tb2 p2 pb2 vdd gnd xpg2/xp/a_6_44# pg
Xxpg3 ar3 br3 gb3 tb3 p3 pb3 vdd gnd xpg3/xp/a_6_44# pg
Xxfs0 s0 clk qs0 vdd gnd xfs0/ci xfs0/s1 xfs0/cb xfs0/m1f xfs0/m2 xfs0/m1 xfs0/s1f
+ dff
Xxc ar0 br0 cr gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd xc/xa4/a_6_44#
+ xc/xm/a_49_44# xc/xa3/a_6_44# xc/c4b xc/xo2_2/a_17_10# xc/g32 xc/t32 xc/xg32/a_33_44#
+ xc/xm/a_17_44# xc/xt32/a_17_44# xc/xm/a_49_10# xc/g21 carry4
Xxfs1 s1 clk qs1 vdd gnd xfs1/ci xfs1/s1 xfs1/cb xfs1/m1f xfs1/m2 xfs1/m1 xfs1/s1f
+ dff
Xxfs3 s3 clk qs3 vdd gnd xfs3/ci xfs3/s1 xfs3/cb xfs3/m1f xfs3/m2 xfs3/m1 xfs3/s1f
+ dff
Xxfs2 s2 clk qs2 vdd gnd xfs2/ci xfs2/s1 xfs2/cb xfs2/m1f xfs2/m2 xfs2/m1 xfs2/s1f
+ dff
Xxs0 pb0 c0b p0 cr s0 vdd gnd xs0/xx/a_17_10# xs0/xx/a_49_10# xs0/xx/a_6_44# sum
Xxfc0 c0 clk cr vdd gnd xfc0/ci xfc0/s1 xfc0/cb xfc0/m1f xfc0/m2 xfc0/m1 xfc0/s1f
+ dff
Xxs1 pb1 c1b p1 c1 s1 vdd gnd xs1/xx/a_17_10# xs1/xx/a_49_10# xs1/xx/a_6_44# sum
Xxfb0 b0 clk br0 vdd gnd xfb0/ci xfb0/s1 xfb0/cb xfb0/m1f xfb0/m2 xfb0/m1 xfb0/s1f
+ dff
Xxfb1 b1 clk br1 vdd gnd xfb1/ci xfb1/s1 xfb1/cb xfb1/m1f xfb1/m2 xfb1/m1 xfb1/s1f
+ dff
Xxfa0 a0 clk ar0 vdd gnd xfa0/ci xfa0/s1 xfa0/cb xfa0/m1f xfa0/m2 xfa0/m1 xfa0/s1f
+ dff
Xxs2 pb2 c2b p2 c2 s2 vdd gnd xs2/xx/a_17_10# xs2/xx/a_49_10# xs2/xx/a_6_44# sum
Xxs3 pb3 c3b p3 c3 s3 vdd gnd xs3/xx/a_17_10# xs3/xx/a_49_10# xs3/xx/a_6_44# sum
Xxfa1 a1 clk ar1 vdd gnd xfa1/ci xfa1/s1 xfa1/cb xfa1/m1f xfa1/m2 xfa1/m1 xfa1/s1f
+ dff
Xxfb2 b2 clk br2 vdd gnd xfb2/ci xfb2/s1 xfb2/cb xfb2/m1f xfb2/m2 xfb2/m1 xfb2/s1f
+ dff
Xxfb3 b3 clk br3 vdd gnd xfb3/ci xfb3/s1 xfb3/cb xfb3/m1f xfb3/m2 xfb3/m1 xfb3/s1f
+ dff
Xxfa3 a3 clk ar3 vdd gnd xfa3/ci xfa3/s1 xfa3/cb xfa3/m1f xfa3/m2 xfa3/m1 xfa3/s1f
+ dff
Xxfa2 a2 clk ar2 vdd gnd xfa2/ci xfa2/s1 xfa2/cb xfa2/m1f xfa2/m2 xfa2/m1 xfa2/s1f
+ dff
Xxfc4 c4 clk qc4 vdd gnd xfc4/ci xfc4/s1 xfc4/cb xfc4/m1f xfc4/m2 xfc4/m1 xfc4/s1f
+ dff
C0 c2b xs2/xx/a_6_44# 0.07fF
C1 br2 s2 0.12fF
C2 vdd br3 0.59fF
C3 vdd cr 0.62fF
C4 c3b ar0 0.05fF
C5 c2 gb3 0.05fF
C6 cr br1 0.12fF
C7 xfa2/s1f ar2 0.41fF
C8 xfa0/s1 ar0 0.12fF
C9 tb3 ar1 0.05fF
C10 pb3 p3 0.16fF
C11 c4 c1 0.06fF
C12 br2 ar2 0.82fF
C13 p1 gb2 0.20fF
C14 tb2 vdd 0.24fF
C15 tb2 br1 0.05fF
C16 c2b gb2 0.11fF
C17 s1 c1b 1.02fF
C18 ar3 xfa0/m1 0.01fF
C19 gb2 ar1 0.05fF
C20 xfs2/cb clk 0.03fF
C21 tb2 tb1 0.05fF
C22 tb2 xc/t32 0.10fF
C23 tb3 p3 0.09fF
C24 s1 c1 1.41fF
C25 ar1 gb3 0.06fF
C26 c3 ar0 0.05fF
C27 clk xfb2/cb 0.03fF
C28 s2 ar2 0.12fF
C29 c2 gb1 0.66fF
C30 ar0 clk 0.16fF
C31 vdd xc/g32 -0.00fF
C32 ar3 ar0 0.06fF
C33 vdd c1b 0.22fF
C34 c1b br1 0.11fF
C35 xc/xt32/a_17_44# tb2 0.00fF
C36 c3b ar1 0.06fF
C37 xs0/xx/a_6_44# pb0 0.07fF
C38 xfb0/s1 vdd -0.02fF
C39 c2 clk 0.07fF
C40 xc/xm/a_49_10# ar1 0.02fF
C41 br0 xs3/xx/a_6_44# 0.01fF
C42 xfc0/s1f vdd -0.00fF
C43 xfa0/m1 br3 0.06fF
C44 s0 gnd 0.01fF
C45 s3 xs3/xx/a_6_44# 0.09fF
C46 xs0/xx/a_6_44# c0b 0.07fF
C47 pb1 c2 0.11fF
C48 c1 vdd 0.43fF
C49 c1b tb1 0.05fF
C50 c1 br1 0.11fF
C51 c2 xc/xg32/a_33_44# -0.00fF
C52 c1 xc/g21 0.05fF
C53 xfb0/s1f br0 0.08fF
C54 xfb1/m2 clk 0.21fF
C55 gb1 c2b 0.05fF
C56 xfa2/cb clk 0.03fF
C57 vdd pb2 0.65fF
C58 tb3 gb2 0.05fF
C59 gb1 ar1 0.11fF
C60 vdd br0 0.74fF
C61 c3b pb3 0.11fF
C62 c3b p3 0.21fF
C63 c1 tb1 0.05fF
C64 s1 xfs1/ci 0.05fF
C65 vdd xpg0/tb -0.02fF
C66 vdd s3 0.58fF
C67 tb2 p2 0.41fF
C68 ar0 br3 0.05fF
C69 ar0 cr 1.23fF
C70 c3 ar1 0.06fF
C71 clk ar1 0.12fF
C72 pb1 p1 0.16fF
C73 pb0 vdd 0.65fF
C74 ar3 xfa3/s1f 0.08fF
C75 vdd xfa2/s1f -0.00fF
C76 gnd clk 0.07fF
C77 pb1 c2b 0.11fF
C78 tb3 gb3 0.05fF
C79 ar3 gnd 0.02fF
C80 xfs3/m2 clk 0.21fF
C81 ar3 xfa0/ci 0.07fF
C82 br2 vdd 0.56fF
C83 br2 br1 0.12fF
C84 pb1 ar1 0.11fF
C85 c0b vdd 0.65fF
C86 tb3 c3b 0.05fF
C87 xfb1/s1f vdd -0.00fF
C88 c2 tb2 0.16fF
C89 xfb1/s1f br1 0.41fF
C90 gb2 gb3 0.12fF
C91 vdd xfb2/s1f -0.00fF
C92 br2 tb1 0.01fF
C93 xfs3/cb clk 0.03fF
C94 pb3 c3 0.11fF
C95 c3 p3 0.23fF
C96 s0 p0 0.10fF
C97 xfb0/cb clk 0.03fF
C98 xfc0/cb clk 0.03fF
C99 c4 xfc4/cb 0.13fF
C100 vdd s2 0.59fF
C101 ar0 xpg0/xt/a_17_44# 0.00fF
C102 xfc0/s1 vdd -0.02fF
C103 c1b ar0 0.13fF
C104 xc/xm/a_49_44# ar1 0.02fF
C105 gnd br3 0.03fF
C106 cr ar1 0.12fF
C107 xfa0/ci br3 0.17fF
C108 tb3 gb1 0.05fF
C109 vdd xfb3/s1f -0.00fF
C110 gnd cr 0.01fF
C111 xs1/xx/a_6_44# pb1 0.07fF
C112 vdd ar2 0.62fF
C113 c3b gb3 1.03fF
C114 ar2 br1 0.12fF
C115 tb2 c2b 0.11fF
C116 c2 c1b 0.05fF
C117 p2 pb2 0.21fF
C118 tb3 c3 0.05fF
C119 s1 c4 0.06fF
C120 tb3 clk 0.06fF
C121 tb2 ar1 0.98fF
C122 ar3 xfa3/s1 0.05fF
C123 gb1 gb2 0.05fF
C124 tb3 ar3 0.09fF
C125 c2 c1 0.05fF
C126 tb3 xc/xg32/a_33_44# 0.00fF
C127 xc/c4b c2b 0.05fF
C128 p3 br3 0.02fF
C129 s1 xs0/xx/a_6_44# 0.01fF
C130 br0 xc/xm/a_17_44# 0.00fF
C131 br0 ar0 0.11fF
C132 xfs0/cb s0 0.14fF
C133 cr p3 0.06fF
C134 xc/xo2_2/a_17_10# clk 0.01fF
C135 clk xfs2/m2 0.21fF
C136 br2 p2 0.13fF
C137 gb1 gb3 0.05fF
C138 p1 c1b 0.05fF
C139 pb1 gb2 0.11fF
C140 c4 vdd 0.73fF
C141 c1b c2b 0.05fF
C142 c4 br1 0.06fF
C143 xfa0/s1f vdd -0.00fF
C144 c3 gb3 0.75fF
C145 c1b ar1 0.17fF
C146 clk gb3 0.06fF
C147 ar3 gb3 0.05fF
C148 c1 p1 0.05fF
C149 c0b ar0 0.05fF
C150 tb3 br3 0.05fF
C151 c4 tb1 0.08fF
C152 c3b c3 0.17fF
C153 c1 c2b 0.05fF
C154 tb3 cr 0.05fF
C155 s1 xfs1/cb 0.07fF
C156 c2 br2 0.05fF
C157 p0 cr 0.05fF
C158 c1 ar1 0.11fF
C159 ar3 c3b 0.05fF
C160 s2 p2 0.15fF
C161 xfs0/cb clk 0.03fF
C162 xfs2/cb s2 0.07fF
C163 s1 vdd 0.58fF
C164 s1 br1 0.12fF
C165 tb3 tb2 0.05fF
C166 p2 ar2 0.11fF
C167 br0 ar1 0.25fF
C168 gnd br0 0.03fF
C169 ar1 s3 0.08fF
C170 xfc4/m2 clk 0.21fF
C171 gnd s3 0.01fF
C172 s1 tb1 0.05fF
C173 xs1/xx/a_6_44# c1b 0.01fF
C174 tb2 gb2 1.35fF
C175 vdd xfb0/s1f -0.00fF
C176 gb3 br3 0.17fF
C177 p2 xpg2/xp/a_6_44# 0.06fF
C178 cr gb3 0.05fF
C179 c2 s2 0.33fF
C180 br2 c2b 0.05fF
C181 clk xfb2/m2 0.21fF
C182 pb1 gb1 0.16fF
C183 vdd br1 0.51fF
C184 br2 ar1 0.12fF
C185 vdd xc/g21 -0.02fF
C186 br2 gnd 0.03fF
C187 tb3 xc/g32 0.11fF
C188 c3b br3 0.05fF
C189 ar3 c3 0.05fF
C190 xs1/xx/a_6_44# c1 0.07fF
C191 ar3 clk 1.22fF
C192 c3b cr 0.05fF
C193 c2 ar2 0.12fF
C194 tb3 c1b 0.05fF
C195 tb2 gb3 0.05fF
C196 pb3 br0 0.11fF
C197 xfs3/cb s3 0.07fF
C198 br0 p3 0.06fF
C199 s0 cr 0.31fF
C200 p3 s3 0.12fF
C201 vdd tb1 0.05fF
C202 xc/t32 vdd -0.06fF
C203 c1b gb2 0.05fF
C204 tb3 c1 0.05fF
C205 vdd xfb1/s1 -0.02fF
C206 xfb1/s1 br1 0.12fF
C207 s2 c2b 1.12fF
C208 pb2 xs2/xx/a_6_44# 0.07fF
C209 xfa0/s1f ar0 0.14fF
C210 c0b pb3 0.16fF
C211 s2 gnd 0.01fF
C212 xc/g32 gb3 0.12fF
C213 c2b ar2 0.12fF
C214 tb3 br0 0.05fF
C215 c1 gb2 0.05fF
C216 c4 c2 0.06fF
C217 c1b gb3 0.05fF
C218 clk xfa1/m2 0.21fF
C219 c3 br3 0.05fF
C220 ar1 ar2 0.12fF
C221 p0 br0 0.02fF
C222 clk br3 1.16fF
C223 c3 cr 0.05fF
C224 br2 xfs2/s1 0.06fF
C225 p0 xpg0/tb 0.11fF
C226 gnd ar2 0.01fF
C227 cr clk 0.05fF
C228 tb2 gb1 0.05fF
C229 ar3 cr 0.06fF
C230 c3b c1b 0.72fF
C231 gb2 pb2 0.11fF
C232 p0 pb0 0.21fF
C233 s1 ar0 0.06fF
C234 c1 gb3 0.05fF
C235 tb2 clk 0.06fF
C236 tb3 c0b 0.05fF
C237 vdd p2 0.45fF
C238 p0 c0b 0.05fF
C239 s1 c2 0.05fF
C240 c1 c3b 0.10fF
C241 pb1 tb2 0.11fF
C242 c4 c2b 0.06fF
C243 br0 gb3 0.05fF
C244 br2 gb2 0.87fF
C245 c4 ar1 0.06fF
C246 xfb3/s1 br3 0.05fF
C247 c4 gnd 0.01fF
C248 gb1 c1b 0.60fF
C249 xfs2/s1f br2 0.06fF
C250 s2 xs2/xx/a_6_44# 0.09fF
C251 vdd ar0 0.72fF
C252 c3b br0 0.05fF
C253 ar0 br1 0.12fF
C254 vdd xfa1/s1f -0.00fF
C255 c3b s3 0.16fF
C256 cr br3 0.08fF
C257 xs2/xx/a_17_10# s2 0.00fF
C258 cr xs3/xx/a_49_10# 0.01fF
C259 xfb1/cb clk 0.03fF
C260 c3 c1b 0.05fF
C261 clk xfa0/cb 0.03fF
C262 c1b clk 0.06fF
C263 s1 p1 0.06fF
C264 c2 vdd 0.42fF
C265 ar3 xfa0/cb 0.07fF
C266 c0b gb3 0.05fF
C267 c1 gb1 0.05fF
C268 c2 br1 0.05fF
C269 s1 c2b 0.05fF
C270 ar3 a0 0.01fF
C271 s1 ar1 0.05fF
C272 xpg3/xp/a_6_44# p3 0.06fF
C273 s2 gb2 0.12fF
C274 xfa2/s1 ar2 0.12fF
C275 s1 gnd 0.01fF
C276 c0b c3b 0.05fF
C277 c1 clk 0.06fF
C278 c2 tb1 0.05fF
C279 s0 c0b 0.18fF
C280 c2 xc/t32 -0.00fF
C281 gb2 ar2 0.12fF
C282 c3 br0 1.15fF
C283 vdd p1 0.45fF
C284 br0 clk 0.06fF
C285 p1 br1 0.02fF
C286 c4 xfc4/m1 0.06fF
C287 c3 s3 1.05fF
C288 s2 xfs2/ci 0.05fF
C289 vdd c2b 0.65fF
C290 clk s3 2.45fF
C291 c2b br1 0.69fF
C292 ar3 br0 0.05fF
C293 vdd xfa3/s1f -0.00fF
C294 br2 gb1 0.05fF
C295 vdd ar1 0.61fF
C296 vdd xfa1/s1 -0.02fF
C297 xfa0/cb br3 0.06fF
C298 ar1 br1 1.96fF
C299 vdd gnd 0.41fF
C300 gnd br1 0.01fF
C301 c1b cr 0.11fF
C302 p1 tb1 0.41fF
C303 pb3 xs3/xx/a_6_44# 0.07fF
C304 p3 xs3/xx/a_6_44# 0.07fF
C305 tb1 c2b 0.05fF
C306 br2 clk 0.14fF
C307 xs1/xx/a_6_44# s1 0.09fF
C308 clk xfa2/m2 0.21fF
C309 c0b c3 0.05fF
C310 xfc0/s1f cr 0.08fF
C311 tb2 c1b 0.05fF
C312 c4 gb2 0.09fF
C313 c0b ar3 0.08fF
C314 xs0/xx/a_6_44# p0 0.07fF
C315 br2 xfb2/s1 0.05fF
C316 vdd pb3 0.65fF
C317 vdd p3 0.45fF
C318 c2 p2 0.05fF
C319 xfs3/ci s3 0.05fF
C320 br0 br3 0.05fF
C321 tb2 c1 0.05fF
C322 s1 p0 0.06fF
C323 ar0 xc/xm/a_17_44# 0.00fF
C324 br0 cr 0.12fF
C325 s3 xs3/xx/a_49_10# 0.01fF
C326 s0 xfs0/m1 0.01fF
C327 cr s3 0.41fF
C328 gb1 ar2 0.12fF
C329 s2 clk 0.35fF
C330 xfa3/m2 clk 0.21fF
C331 s1 gb2 0.05fF
C332 clk xfb3/cb 0.03fF
C333 tb2 pb2 0.11fF
C334 vdd xfa3/s1 -0.02fF
C335 clk ar2 0.14fF
C336 tb3 vdd 0.24fF
C337 c0b br3 0.05fF
C338 tb3 br1 1.26fF
C339 c0b cr 0.15fF
C340 p0 vdd 0.45fF
C341 xfa2/s1 vdd -0.02fF
C342 c2b p2 0.05fF
C343 c1 c1b 0.11fF
C344 s0 xs0/xx/a_6_44# 0.09fF
C345 br2 tb2 0.05fF
C346 xfc4/ci c4 0.12fF
C347 clk xfa3/cb 0.03fF
C348 vdd gb2 0.07fF
C349 tb3 tb1 0.05fF
C350 gb2 br1 0.05fF
C351 c4 gb1 0.06fF
C352 tb3 xc/t32 0.05fF
C353 br0 xpg0/xt/a_17_44# 0.00fF
C354 c3b xs3/xx/a_6_44# 0.07fF
C355 xfc4/m1f c4 0.17fF
C356 s1 s0 0.64fF
C357 clk xfa1/cb 0.03fF
C358 c1b br0 0.05fF
C359 xfc0/m2 clk 0.21fF
C360 ar0 ar1 0.12fF
C361 xfb0/s1 br0 0.05fF
C362 c4 clk 0.20fF
C363 gnd ar0 0.01fF
C364 xfc0/s1 cr 0.05fF
C365 ar1 xfa1/s1f 0.08fF
C366 tb1 gb2 0.05fF
C367 vdd gb3 0.42fF
C368 xfb3/s1f br3 0.08fF
C369 c2 c2b 1.17fF
C370 xfc0/s1f br0 0.06fF
C371 xc/xa3/a_6_44# c1 0.02fF
C372 xfc4/cb clk 0.03fF
C373 c2 ar1 0.05fF
C374 tb2 s2 0.12fF
C375 vdd c3b 0.26fF
C376 xfb3/m2 clk 0.21fF
C377 s1 gb1 0.05fF
C378 vdd xfa0/s1 -0.02fF
C379 tb1 gb3 0.37fF
C380 s0 vdd 0.59fF
C381 clk xfa0/m2 0.21fF
C382 tb2 ar2 0.12fF
C383 xc/t32 gb3 0.05fF
C384 br0 xpg0/tb 0.02fF
C385 xfs0/ci s0 0.13fF
C386 s1 clk 0.06fF
C387 br0 s3 1.00fF
C388 c3 xs3/xx/a_6_44# 0.07fF
C389 s1 ar3 0.06fF
C390 p2 xs2/xx/a_6_44# 0.07fF
C391 p1 xpg1/xp/a_6_44# 0.06fF
C392 xc/xa4/a_6_44# xc/t32 0.00fF
C393 c2b ar1 0.05fF
C394 vdd gb1 0.07fF
C395 br2 pb2 0.11fF
C396 gb1 br1 0.30fF
C397 xfs1/cb clk 0.03fF
C398 ar1 xfa1/s1 0.05fF
C399 gnd ar1 0.01fF
C400 c0b br0 0.72fF
C401 vdd c3 0.52fF
C402 c0b s3 0.14fF
C403 gb2 p2 0.11fF
C404 tb3 ar0 0.74fF
C405 vdd clk 2.96fF
C406 clk br1 0.20fF
C407 c4 tb2 0.06fF
C408 xc/g21 clk 0.06fF
C409 xs0/xx/a_6_44# cr 0.07fF
C410 gb1 tb1 0.05fF
C411 vdd ar3 0.65fF
C412 c2 xs2/xx/a_6_44# 0.07fF
C413 pb1 vdd 0.65fF
C414 pb1 br1 0.11fF
C415 tb3 c2 0.05fF
C416 s1 br3 0.09fF
C417 vdd xfb2/s1 -0.02fF
C418 tb1 clk 0.06fF
C419 s1 cr 0.06fF
C420 xs1/xx/a_6_44# p1 0.07fF
C421 c4 xc/c4b 0.11fF
C422 xfc0/s1 br0 0.06fF
C423 cr xs3/xx/a_6_44# 0.01fF
C424 xpg0/xp/a_6_44# p0 0.06fF
C425 pb1 tb1 0.11fF
C426 c2 gb2 0.11fF
C427 br2 xfb2/s1f 0.08fF
C428 s1 tb2 0.05fF
C429 ar2 pb2 0.11fF
C430 ar0 gb3 0.05fF
C431 vdd xfb3/s1 -0.02fF
C432 c4 c1b 0.06fF
C433 c4 Gnd 1.56fF
C434 qc4 Gnd 0.09fF
C435 a2 Gnd 0.09fF
C436 a3 Gnd 0.09fF
C437 b3 Gnd 0.09fF
C438 b2 Gnd 0.09fF
C439 gnd Gnd 68.50fF
C440 clk Gnd 1.17fF
C441 a1 Gnd 0.09fF
C442 s3 Gnd 0.43fF
C443 s2 Gnd 0.40fF
C444 pb2 Gnd 2.11fF
C445 a0 Gnd 0.09fF
C446 b1 Gnd 0.09fF
C447 b0 Gnd 0.09fF
C448 s1 Gnd -3.24fF
C449 pb1 Gnd 2.90fF
C450 c0 Gnd 0.09fF
C451 p0 Gnd 0.26fF
C452 c0b Gnd 0.76fF
C453 pb0 Gnd 0.87fF
C454 qs2 Gnd 0.09fF
C455 vdd Gnd -90.92fF
C456 qs3 Gnd 0.09fF
C457 qs1 Gnd 0.09fF
C458 cr Gnd 0.21fF
C459 ar0 Gnd 3.42fF
C460 br0 Gnd 2.58fF
C461 gb2 Gnd 0.37fF
C462 gb1 Gnd 0.44fF
C463 tb2 Gnd 0.65fF
C464 c3b Gnd 0.32fF
C465 c1 Gnd 0.35fF
C466 c3 Gnd 0.55fF
C467 c2b Gnd 2.64fF
C468 c2 Gnd 0.23fF
C469 c1b Gnd 3.14fF
C470 s0 Gnd 0.38fF
C471 qs0 Gnd 0.09fF
C472 tb3 Gnd 3.08fF
C473 pb3 Gnd 2.11fF
C474 p3 Gnd 0.36fF
C475 gb3 Gnd 0.43fF
C476 br3 Gnd 3.19fF
C477 ar3 Gnd 0.14fF
C478 p2 Gnd 0.68fF
C479 br2 Gnd 0.50fF
C480 ar2 Gnd 0.42fF
C481 tb1 Gnd 0.38fF
C482 p1 Gnd 0.42fF
C483 br1 Gnd 2.53fF
C484 ar1 Gnd 2.51fF
.ends

