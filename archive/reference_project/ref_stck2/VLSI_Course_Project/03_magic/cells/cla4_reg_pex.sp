* NGSPICE file created from cla4_reg.ext - technology: scmos

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 vdd y 0.02fF
C1 a y 0.07fF
C2 vdd a 0.06fF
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
C0 c y 0.05fF
C1 vdd a_6_44# 0.23fF
C2 vdd c 0.06fF
C3 b y 0.13fF
C4 vdd a 0.06fF
C5 a a_6_44# 0.06fF
C6 vdd y 0.05fF
C7 y a_6_44# 0.05fF
C8 vdd b 0.06fF
C9 b a_6_44# 0.06fF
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
C0 y a 0.09fF
C1 vdd a 0.06fF
C2 y b 0.16fF
C3 y vdd 0.02fF
C4 vdd b 0.06fF
C5 y gnd 0.05fF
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
C0 a tb 0.06fF
C1 pb p 0.01fF
C2 vdd p 0.18fF
C3 b vdd 0.11fF
C4 xp/a_6_44# tb 0.01fF
C5 a xt/a_17_44# 0.02fF
C6 tb p 0.10fF
C7 xp/a_6_44# a 0.01fF
C8 b tb 0.22fF
C9 a p 0.01fF
C10 a b 0.12fF
C11 tb vdd 0.92fF
C12 xp/a_6_44# p 0.02fF
C13 a vdd 0.14fF
C14 b xt/a_17_44# 0.01fF
C15 xp/a_6_44# b 0.25fF
C16 b p 0.12fF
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
C0 b vdd 0.06fF
C1 b y 0.13fF
C2 vdd y 0.09fF
C3 a vdd 0.06fF
C4 a y 0.06fF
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
C0 xt_2/a_17_44# b 0.02fF
C1 vdd gb 1.04fF
C2 vdd a 0.46fF
C3 b tb 0.44fF
C4 xp/a_6_44# tb 0.01fF
C5 p b 0.12fF
C6 p xp/a_6_44# 0.02fF
C7 xt/a_17_44# b 0.02fF
C8 p pb 0.01fF
C9 gb b 0.47fF
C10 a b 0.53fF
C11 xp/a_6_44# a 0.01fF
C12 vdd b 0.72fF
C13 p tb 0.10fF
C14 xt_2/a_17_44# a 0.02fF
C15 a tb 0.12fF
C16 p a 0.01fF
C17 xt/a_17_44# a 0.02fF
C18 vdd tb 1.54fF
C19 p vdd 0.19fF
C20 xp/a_6_44# b 0.21fF
C21 gb a 0.26fF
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
C0 a y 0.07fF
C1 vdd y 0.02fF
C2 vdd a 0.06fF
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
C1 gnd b 0.07fF
C2 vdd a 0.02fF
C3 vdd cp 0.20fF
C4 gnd a 0.07fF
C5 cn a 0.11fF
C6 cp b 0.11fF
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
C0 a cn 0.11fF
C1 b vdd 0.02fF
C2 b cp 0.11fF
C3 gnd a 0.07fF
C4 gnd b 0.07fF
C5 a vdd 0.02fF
C6 vdd cp 0.20fF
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
C0 vdd m1 2.01fF
C1 vdd s1 2.55fF
C2 vdd ci 1.22fF
C3 vdd cb 2.32fF
C4 m2 m1f 0.20fF
C5 vdd s1f 0.52fF
C6 ci m1 0.26fF
C7 vdd clk 0.24fF
C8 ci s1 0.20fF
C9 cb m1 0.52fF
C10 cb s1 0.33fF
C11 q vdd 0.31fF
C12 s1f s1 0.16fF
C13 cb ci 0.89fF
C14 vdd m1f 0.85fF
C15 s1f ci 0.11fF
C16 q s1 0.24fF
C17 s1f cb 0.02fF
C18 vdd m2 1.69fF
C19 clk cb 0.42fF
C20 m1 m1f 0.21fF
C21 m2 m1 0.32fF
C22 m2 s1 0.05fF
C23 q s1f 0.14fF
C24 s1 gnd 0.00fF
C25 ci m1f 0.13fF
C26 cb m1f 0.11fF
C27 ci d 0.01fF
C28 m2 ci 0.35fF
C29 cb d 0.01fF
C30 cb m2 0.29fF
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
C0 y a 0.13fF
C1 a_17_10# b 0.06fF
C2 a vdd 0.06fF
C3 a_17_10# y 0.09fF
C4 y c 0.06fF
C5 a_17_10# gnd 0.37fF
C6 c vdd 0.06fF
C7 a_17_10# a 0.06fF
C8 y b 0.12fF
C9 b vdd 0.06fF
C10 y vdd 0.11fF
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
C0 a_17_10# a 0.01fF
C1 a a_49_44# 0.09fF
C2 gnd a_49_10# 0.02fF
C3 y vdd 0.07fF
C4 y c 0.05fF
C5 vdd b 0.13fF
C6 a a_49_10# 0.22fF
C7 gnd b 0.64fF
C8 b c 0.00fF
C9 vdd c 0.06fF
C10 a_17_10# b 0.01fF
C11 y a 0.11fF
C12 a_49_44# b 0.09fF
C13 a b 0.06fF
C14 a_49_44# vdd 0.10fF
C15 a vdd 0.13fF
C16 gnd a 0.01fF
C17 a c 0.00fF
C18 a_49_10# b 0.18fF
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
C0 c1b tb1 0.30fF
C1 c2 xt32/a_17_44# 0.01fF
C2 c3 vdd 0.45fF
C3 c1b xo2_2/a_33_44# 0.01fF
C4 t21 c3b 0.08fF
C5 g32 c4b 0.05fF
C6 b0 xm_2/a_49_44# 0.02fF
C7 c2 xg21/a_33_44# 0.01fF
C8 tb3 xt32/a_17_44# 0.01fF
C9 c1 c3b 0.39fF
C10 xa4/a_6_44# c4b 0.03fF
C11 c4b c4 0.01fF
C12 a0 xm_3/a_17_44# 0.02fF
C13 xg21/a_33_44# g21 0.02fF
C14 c2 xg32/a_33_44# 0.01fF
C15 c0 xm_2/a_49_44# 0.01fF
C16 xa4/a_6_44# g32 0.01fF
C17 xg21/a_33_44# gb1 0.01fF
C18 t21 c1 0.14fF
C19 tb2 xt21/a_17_44# 0.01fF
C20 xg32/a_33_44# tb3 0.02fF
C21 c0 b0 0.11fF
C22 gb2 g32 0.18fF
C23 t21 tb1 0.06fF
C24 c2 xo2/a_33_44# 0.04fF
C25 c3b c3 0.29fF
C26 xt21/a_17_44# tb1 0.01fF
C27 t32 c2 0.37fF
C28 b0 xm/a_49_44# 0.02fF
C29 c2 c2b 0.01fF
C30 tb2 gb2 0.06fF
C31 c0 c0b 0.01fF
C32 t32 vdd 1.51fF
C33 tb2 tb1 0.11fF
C34 tb2 xo2_2/a_33_44# 0.01fF
C35 c0 xm/a_49_44# 0.01fF
C36 a0 vdd 0.34fF
C37 c1b xo2/a_33_44# 0.01fF
C38 g21 xa3_2/a_6_44# 0.01fF
C39 a0 xm/a_17_44# 0.01fF
C40 xo2_2/a_33_44# tb1 0.01fF
C41 c1b a0 0.34fF
C42 c2 g21 0.28fF
C43 c2 tb3 0.09fF
C44 xm_2/a_17_44# b0 0.02fF
C45 c2 vdd 0.67fF
C46 c2 gb1 0.30fF
C47 tb2 xt32/a_17_44# 0.01fF
C48 xa3/a_6_44# g21 0.01fF
C49 xg32/a_33_44# g32 0.02fF
C50 c1b c2 0.33fF
C51 g21 vdd 2.66fF
C52 vdd tb3 0.13fF
C53 gb1 g21 0.49fF
C54 tb2 xg21/a_33_44# 0.02fF
C55 gb1 vdd 1.05fF
C56 c1b g21 0.11fF
C57 t32 c4b 0.06fF
C58 c1b vdd 1.66fF
C59 xm_3/a_17_44# b0 0.01fF
C60 c1b gb1 0.05fF
C61 a0 xm_2/a_49_44# 0.02fF
C62 t32 g32 0.21fF
C63 c3b xa3_2/a_6_44# 0.07fF
C64 c2b c4b 0.01fF
C65 xg32/a_33_44# gb2 0.01fF
C66 a0 b0 0.42fF
C67 t21 xa3_2/a_6_44# 0.01fF
C68 c2 c4b 0.33fF
C69 t32 xa4/a_6_44# 0.07fF
C70 tb2 xo2/a_33_44# 0.01fF
C71 tb2 t32 0.12fF
C72 c2 g32 0.12fF
C73 g21 c3b 0.41fF
C74 xa3/a_6_44# c3b 0.07fF
C75 a0 c0 0.40fF
C76 t32 gb2 0.05fF
C77 xo2/a_33_44# tb1 0.01fF
C78 c3b vdd 1.81fF
C79 c1 xa3_2/a_6_44# 0.29fF
C80 vdd c4b 0.19fF
C81 t21 g21 0.06fF
C82 xa3/a_6_44# t21 0.02fF
C83 tb3 g32 0.17fF
C84 c2 xa4/a_6_44# 0.26fF
C85 t21 vdd 0.24fF
C86 vdd g32 0.58fF
C87 c1b c3b 0.11fF
C88 tb2 c2 0.45fF
C89 a0 xm/a_49_44# 0.02fF
C90 vdd b0 0.26fF
C91 c2 gb2 0.11fF
C92 b0 xm/a_17_44# 0.02fF
C93 g21 c1 0.25fF
C94 xa3/a_6_44# c1 0.12fF
C95 c2 tb1 0.25fF
C96 c2 xo2_2/a_33_44# 0.03fF
C97 c1b b0 0.12fF
C98 tb2 g21 0.18fF
C99 c1 vdd 0.70fF
C100 tb2 vdd 0.34fF
C101 c0 vdd 2.77fF
C102 tb2 gb1 0.17fF
C103 g21 gb2 0.07fF
C104 tb3 gb2 0.06fF
C105 xm_3/a_49_44# c0 0.01fF
C106 g21 tb1 0.16fF
C107 vdd gb2 0.59fF
C108 c1b c1 0.27fF
C109 c1b tb2 0.11fF
C110 c1b c0 0.37fF
C111 a0 xm_2/a_17_44# 0.02fF
C112 vdd tb1 0.58fF
C113 gb1 tb1 0.14fF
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
C0 y a_6_44# 0.09fF
C1 y b 0.07fF
C2 y d 0.12fF
C3 a_6_44# vdd 0.09fF
C4 b vdd 0.06fF
C5 vdd d 0.06fF
C6 b a_6_44# 0.06fF
C7 a_6_44# d 0.06fF
C8 c vdd 0.06fF
C9 a vdd 0.06fF
C10 c a_6_44# 0.06fF
C11 a a_6_44# 0.06fF
C12 y vdd 0.05fF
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
C0 tb2 br1 0.05fF
C1 c1 c2b 0.05fF
C2 br0 xc/xm/a_17_44# 0.00fF
C3 c0b ar0 0.05fF
C4 c1b cr 0.11fF
C5 ar0 br1 0.12fF
C6 xfa0/s1f vdd -0.00fF
C7 br2 gnd 0.03fF
C8 c1b gb2 0.05fF
C9 tb2 xc/t32 0.10fF
C10 ar0 br3 0.05fF
C11 ar3 gnd 0.02fF
C12 br0 gnd 0.03fF
C13 gb1 gb3 0.05fF
C14 vdd xc/g32 -0.00fF
C15 s0 vdd 0.59fF
C16 c2b s1 0.05fF
C17 c0b pb3 0.16fF
C18 c2 c1b 0.05fF
C19 xs3/xx/a_6_44# cr 0.01fF
C20 c3b p3 0.21fF
C21 tb2 gb2 1.35fF
C22 s3 xs3/xx/a_49_10# 0.01fF
C23 c1 gb1 0.05fF
C24 xfa0/cb clk 0.03fF
C25 c4 clk 0.20fF
C26 s2 clk 0.35fF
C27 ar0 cr 1.23fF
C28 xfs2/m2 clk 0.21fF
C29 ar2 gnd 0.01fF
C30 tb2 c2 0.16fF
C31 s3 ar1 0.08fF
C32 gb1 s1 0.05fF
C33 vdd xfb3/s1 -0.02fF
C34 c2 xs2/xx/a_6_44# 0.07fF
C35 c4 c1 0.06fF
C36 p2 xpg2/xp/a_6_44# 0.06fF
C37 xfc0/cb clk 0.03fF
C38 c1b c2b 0.05fF
C39 c4 s1 0.06fF
C40 xfs3/m2 clk 0.21fF
C41 s3 vdd 0.58fF
C42 vdd xfb1/s1 -0.02fF
C43 ar1 c3b 0.06fF
C44 s0 xs0/xx/a_6_44# 0.09fF
C45 br2 p2 0.13fF
C46 tb2 c2b 0.11fF
C47 ar1 clk 0.12fF
C48 ar1 gb3 0.06fF
C49 vdd xfc0/s1 -0.02fF
C50 c0b c3 0.05fF
C51 xfb2/s1 vdd -0.02fF
C52 c1b gb1 0.60fF
C53 c3 br3 0.05fF
C54 xfa2/s1f ar2 0.41fF
C55 c2b xs2/xx/a_6_44# 0.07fF
C56 ar1 c1 0.11fF
C57 xfb0/s1 vdd -0.02fF
C58 clk xfb3/cb 0.03fF
C59 tb2 gb1 0.05fF
C60 xs1/xx/a_6_44# pb1 0.07fF
C61 c3b vdd 0.26fF
C62 p2 ar2 0.11fF
C63 br2 br1 0.12fF
C64 pb1 tb1 0.11fF
C65 c4 c1b 0.06fF
C66 vdd clk 2.96fF
C67 c0b br0 0.72fF
C68 c0b ar3 0.08fF
C69 ar1 s1 0.05fF
C70 vdd gb3 0.42fF
C71 br0 br3 0.05fF
C72 xfc0/m2 clk 0.21fF
C73 xs2/xx/a_17_10# s2 0.00fF
C74 xpg0/xt/a_17_44# ar0 0.00fF
C75 c3 cr 0.05fF
C76 xs3/xx/a_6_44# p3 0.07fF
C77 tb2 c4 0.06fF
C78 xfa2/cb clk 0.03fF
C79 c1 vdd 0.43fF
C80 tb2 s2 0.12fF
C81 xfa3/cb clk 0.03fF
C82 xpg0/tb br0 0.02fF
C83 xc/g32 gb3 0.12fF
C84 c4 xfc4/m1f 0.17fF
C85 br1 ar2 0.12fF
C86 cr br0 0.12fF
C87 cr ar3 0.06fF
C88 s2 xs2/xx/a_6_44# 0.09fF
C89 vdd s1 0.58fF
C90 br2 gb2 0.87fF
C91 tb3 c0b 0.05fF
C92 c4 xfc4/m1 0.06fF
C93 tb3 br1 1.26fF
C94 tb3 br3 0.05fF
C95 pb3 p3 0.16fF
C96 p0 c0b 0.05fF
C97 br2 c2 0.05fF
C98 gb2 tb1 0.05fF
C99 ar1 c1b 0.17fF
C100 xc/t32 tb3 0.05fF
C101 s0 s1 0.64fF
C102 xfb1/s1f br1 0.41fF
C103 p1 vdd 0.45fF
C104 c2 tb1 0.05fF
C105 xfc4/m2 clk 0.21fF
C106 gb2 ar2 0.12fF
C107 tb2 ar1 0.98fF
C108 xpg0/tb p0 0.11fF
C109 tb3 cr 0.05fF
C110 tb3 gb2 0.05fF
C111 p0 cr 0.05fF
C112 br1 gnd 0.01fF
C113 br3 gnd 0.03fF
C114 c2 ar2 0.12fF
C115 s3 c3b 0.16fF
C116 c1b vdd 0.22fF
C117 s3 clk 2.45fF
C118 ar1 ar0 0.12fF
C119 tb3 c2 0.05fF
C120 tb2 pb2 0.11fF
C121 xfs2/ci s2 0.05fF
C122 xfb0/s1f vdd -0.00fF
C123 br2 c2b 0.05fF
C124 xfa3/s1f ar3 0.08fF
C125 pb2 xs2/xx/a_6_44# 0.07fF
C126 tb2 vdd 0.24fF
C127 xs0/xx/a_6_44# s1 0.01fF
C128 a0 ar3 0.01fF
C129 cr gnd 0.01fF
C130 c2b tb1 0.05fF
C131 c3 p3 0.23fF
C132 xfc0/s1f br0 0.06fF
C133 vdd ar0 0.72fF
C134 xpg0/xt/a_17_44# br0 0.00fF
C135 br2 gb1 0.05fF
C136 ar3 xfa0/ci 0.07fF
C137 s0 xfs0/cb 0.14fF
C138 c2b ar2 0.12fF
C139 c3b gb3 1.03fF
C140 vdd pb3 0.65fF
C141 gb3 clk 0.06fF
C142 xfa0/s1f ar0 0.14fF
C143 gb1 tb1 0.05fF
C144 br0 p3 0.06fF
C145 c1 c3b 0.10fF
C146 xfc4/ci c4 0.12fF
C147 xfa0/cb ar3 0.07fF
C148 br2 xfs2/s1 0.06fF
C149 c1 clk 0.06fF
C150 br2 s2 0.12fF
C151 c1 gb3 0.05fF
C152 xfb1/m2 clk 0.21fF
C153 gb1 ar2 0.12fF
C154 ar1 xfa1/s1 0.05fF
C155 tb3 gb1 0.05fF
C156 c4 tb1 0.08fF
C157 s1 clk 0.06fF
C158 ar1 c3 0.06fF
C159 pb1 br1 0.11fF
C160 tb3 p3 0.09fF
C161 ar2 s2 0.12fF
C162 c1 s1 1.41fF
C163 vdd xfa1/s1 -0.02fF
C164 c0b br3 0.05fF
C165 s3 xs3/xx/a_6_44# 0.09fF
C166 p2 gb2 0.11fF
C167 br2 xfb2/s1f 0.08fF
C168 tb3 xc/xg32/a_33_44# 0.00fF
C169 br2 ar1 0.12fF
C170 ar1 br0 0.25fF
C171 xfa2/s1 ar2 0.12fF
C172 p0 pb0 0.21fF
C173 vdd c3 0.52fF
C174 c2 p2 0.05fF
C175 pb1 gb2 0.11fF
C176 c3b c1b 0.72fF
C177 c1 p1 0.05fF
C178 c1b clk 0.06fF
C179 br2 pb2 0.11fF
C180 c1b gb3 0.05fF
C181 c0b cr 0.15fF
C182 cr br1 0.12fF
C183 pb1 c2 0.11fF
C184 vdd xfa3/s1 -0.02fF
C185 xfa0/m2 clk 0.21fF
C186 gb2 br1 0.05fF
C187 c4 gnd 0.01fF
C188 cr br3 0.08fF
C189 p1 s1 0.06fF
C190 s2 gnd 0.01fF
C191 br2 vdd 0.56fF
C192 xfs0/cb clk 0.03fF
C193 ar1 ar2 0.12fF
C194 tb2 clk 0.06fF
C195 c3b xs3/xx/a_6_44# 0.07fF
C196 vdd br0 0.74fF
C197 vdd ar3 0.65fF
C198 c1 c1b 0.11fF
C199 tb2 gb3 0.05fF
C200 tb3 ar1 0.05fF
C201 c2 br1 0.05fF
C202 c3b ar0 0.05fF
C203 xfb2/m2 clk 0.21fF
C204 ar0 clk 0.16fF
C205 vdd tb1 0.05fF
C206 c1b s1 1.02fF
C207 ar2 pb2 0.11fF
C208 ar0 gb3 0.05fF
C209 tb2 c1 0.05fF
C210 p2 c2b 0.05fF
C211 xfs2/cb s2 0.07fF
C212 xc/t32 c2 -0.00fF
C213 s0 xfs0/m1 0.01fF
C214 c3b pb3 0.11fF
C215 vdd ar2 0.62fF
C216 tb2 s1 0.05fF
C217 pb1 c2b 0.11fF
C218 tb3 vdd 0.24fF
C219 p0 vdd 0.45fF
C220 c2 gb2 0.11fF
C221 c1b p1 0.05fF
C222 ar1 gnd 0.01fF
C223 ar0 s1 0.06fF
C224 xfb0/cb clk 0.03fF
C225 c2b br1 0.69fF
C226 s3 c3 1.05fF
C227 xfb1/s1f vdd -0.00fF
C228 tb3 xc/g32 0.11fF
C229 pb1 gb1 0.16fF
C230 s0 p0 0.10fF
C231 p2 s2 0.15fF
C232 s3 xfs3/ci 0.05fF
C233 vdd gnd 0.41fF
C234 ar1 xc/xm/a_49_10# 0.02fF
C235 gb1 br1 0.30fF
C236 br3 xfa0/ci 0.17fF
C237 tb2 c1b 0.05fF
C238 s3 br0 1.00fF
C239 c2b gb2 0.11fF
C240 xfa1/m2 clk 0.21fF
C241 xfb1/cb clk 0.03fF
C242 br2 xfs2/s1f 0.06fF
C243 c1b ar0 0.13fF
C244 c3b c3 0.17fF
C245 p3 br3 0.02fF
C246 br2 xfb2/s1 0.05fF
C247 br0 xfc0/s1 0.06fF
C248 c2 c2b 1.17fF
C249 c4 br1 0.06fF
C250 s0 gnd 0.01fF
C251 xfc0/s1f cr 0.08fF
C252 vdd xfa0/s1 -0.02fF
C253 xfb3/s1f br3 0.08fF
C254 c3 gb3 0.75fF
C255 xfa0/cb br3 0.06fF
C256 xfs1/ci s1 0.05fF
C257 xs0/xx/a_6_44# p0 0.07fF
C258 gb1 gb2 0.05fF
C259 xfs1/cb clk 0.03fF
C260 xfb0/s1 br0 0.05fF
C261 clk xfa1/cb 0.03fF
C262 xc/xa3/a_6_44# c1 0.02fF
C263 c3b br0 0.05fF
C264 c3b ar3 0.05fF
C265 br2 clk 0.14fF
C266 br0 clk 0.06fF
C267 c2 gb1 0.66fF
C268 ar3 clk 1.22fF
C269 cr p3 0.06fF
C270 xfb3/m2 clk 0.21fF
C271 br0 gb3 0.05fF
C272 ar3 gb3 0.05fF
C273 xfa2/s1f vdd -0.00fF
C274 pb3 xs3/xx/a_6_44# 0.07fF
C275 xfs0/ci s0 0.13fF
C276 c4 gb2 0.09fF
C277 pb1 ar1 0.11fF
C278 p2 pb2 0.21fF
C279 gb2 s2 0.12fF
C280 tb1 clk 0.06fF
C281 tb1 gb3 0.37fF
C282 s1 xfs1/cb 0.07fF
C283 c4 c2 0.06fF
C284 vdd p2 0.45fF
C285 ar1 br1 1.96fF
C286 c2 s2 0.33fF
C287 xs1/xx/a_6_44# c1 0.07fF
C288 xfc4/cb c4 0.13fF
C289 ar2 clk 0.14fF
C290 s3 gnd 0.01fF
C291 tb3 c3b 0.05fF
C292 c1 tb1 0.05fF
C293 ar3 s1 0.06fF
C294 tb3 clk 0.06fF
C295 c2 xc/xg32/a_33_44# -0.00fF
C296 xfb2/cb clk 0.03fF
C297 tb3 gb3 0.05fF
C298 pb1 vdd 0.65fF
C299 xs3/xx/a_49_10# cr 0.01fF
C300 xs1/xx/a_6_44# s1 0.09fF
C301 gb1 c2b 0.05fF
C302 tb1 s1 0.05fF
C303 tb3 c1 0.05fF
C304 c1b c3 0.05fF
C305 c0b vdd 0.65fF
C306 vdd br1 0.51fF
C307 ar1 cr 0.12fF
C308 vdd br3 0.59fF
C309 ar1 gb2 0.05fF
C310 xc/xo2_2/a_17_10# clk 0.01fF
C311 c4 c2b 0.06fF
C312 xc/g21 vdd -0.02fF
C313 xs1/xx/a_6_44# p1 0.07fF
C314 c2b s2 1.12fF
C315 c2 ar1 0.05fF
C316 xc/t32 vdd -0.06fF
C317 gnd clk 0.07fF
C318 p0 s1 0.06fF
C319 p1 tb1 0.41fF
C320 c3 xs3/xx/a_6_44# 0.07fF
C321 gb2 pb2 0.11fF
C322 xfa0/m1 ar3 0.01fF
C323 s0 c0b 0.18fF
C324 c1b br0 0.05fF
C325 xpg0/tb vdd -0.02fF
C326 c3 ar0 0.05fF
C327 vdd cr 0.62fF
C328 xs1/xx/a_6_44# c1b 0.01fF
C329 vdd gb2 0.07fF
C330 xfb0/s1f br0 0.08fF
C331 c4 gb1 0.06fF
C332 c1b tb1 0.05fF
C333 xfs2/cb clk 0.03fF
C334 br2 tb2 0.05fF
C335 xs3/xx/a_6_44# br0 0.01fF
C336 c3 pb3 0.11fF
C337 c2 vdd 0.42fF
C338 s1 gnd 0.01fF
C339 tb2 tb1 0.05fF
C340 s0 cr 0.31fF
C341 ar0 br0 0.11fF
C342 ar0 ar3 0.06fF
C343 br3 xfb3/s1 0.05fF
C344 tb3 c1b 0.05fF
C345 ar1 c2b 0.05fF
C346 xpg1/xp/a_6_44# p1 0.06fF
C347 xs0/xx/a_6_44# c0b 0.07fF
C348 pb3 br0 0.11fF
C349 tb2 ar2 0.12fF
C350 xc/c4b c2b 0.05fF
C351 tb2 tb3 0.05fF
C352 xpg0/xp/a_6_44# p0 0.06fF
C353 s3 c0b 0.14fF
C354 xfb1/s1 br1 0.12fF
C355 ar1 gb1 0.11fF
C356 vdd c2b 0.65fF
C357 tb3 ar0 0.74fF
C358 xfa3/s1f vdd -0.00fF
C359 xs0/xx/a_6_44# cr 0.07fF
C360 ar1 xfa1/s1f 0.08fF
C361 c4 ar1 0.06fF
C362 xfc0/s1f vdd -0.00fF
C363 s3 cr 0.41fF
C364 gb1 vdd 0.07fF
C365 c0b c3b 0.05fF
C366 br1 clk 0.20fF
C367 c3b br3 0.05fF
C368 ar0 xc/xm/a_17_44# 0.00fF
C369 c4 xc/c4b 0.11fF
C370 c0b gb3 0.05fF
C371 br3 clk 1.16fF
C372 xc/t32 xc/xa4/a_6_44# 0.00fF
C373 cr xfc0/s1 0.05fF
C374 gb3 br3 0.17fF
C375 ar0 gnd 0.01fF
C376 vdd xfa1/s1f -0.00fF
C377 vdd p3 0.45fF
C378 xc/g21 clk 0.06fF
C379 xfb3/s1f vdd -0.00fF
C380 c4 vdd 0.73fF
C381 c3 br0 1.15fF
C382 c3 ar3 0.05fF
C383 c1 br1 0.11fF
C384 vdd s2 0.59fF
C385 xc/t32 gb3 0.05fF
C386 xfa2/m2 clk 0.21fF
C387 c3b cr 0.05fF
C388 pb0 vdd 0.65fF
C389 cr clk 0.05fF
C390 c1 xc/g21 0.05fF
C391 xfa0/s1 ar0 0.12fF
C392 br1 s1 0.12fF
C393 xfa3/s1 ar3 0.05fF
C394 cr gb3 0.05fF
C395 br3 s1 0.09fF
C396 gb2 gb3 0.12fF
C397 xfa2/s1 vdd -0.02fF
C398 br0 ar3 0.05fF
C399 xpg3/xp/a_6_44# p3 0.06fF
C400 s3 xfs3/cb 0.07fF
C401 pb1 p1 0.16fF
C402 c2 clk 0.07fF
C403 c2 gb3 0.05fF
C404 tb3 c3 0.05fF
C405 c1 gb2 0.05fF
C406 xfc4/cb clk 0.03fF
C407 ar1 xc/xm/a_49_44# 0.02fF
C408 br2 tb1 0.01fF
C409 p1 br1 0.02fF
C410 vdd xfb2/s1f -0.00fF
C411 cr s1 0.06fF
C412 c2 c1 0.05fF
C413 tb2 p2 0.41fF
C414 ar1 vdd 0.61fF
C415 gb2 s1 0.05fF
C416 br2 ar2 0.82fF
C417 tb2 xc/xt32/a_17_44# 0.00fF
C418 tb3 br0 0.05fF
C419 tb3 ar3 0.09fF
C420 xfa3/m2 clk 0.21fF
C421 p2 xs2/xx/a_6_44# 0.07fF
C422 c1b br1 0.11fF
C423 c2 s1 0.05fF
C424 xfa0/m1 br3 0.06fF
C425 pb1 tb2 0.11fF
C426 p0 br0 0.02fF
C427 vdd pb2 0.65fF
C428 xfs3/cb clk 0.03fF
C429 tb3 tb1 0.05fF
C430 s3 p3 0.12fF
C431 p1 gb2 0.20fF
C432 xs0/xx/a_6_44# pb0 0.07fF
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

