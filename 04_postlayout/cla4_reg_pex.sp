* Regenerated PEX netlist for cla4_reg from 03_magic/extracted/cla4_reg.spice (Chirayu D P, 2025102013)
* NGSPICE file created from cla4_reg.ext - technology: scmos


.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 y a 0.07fF
C1 vdd a 0.06fF
C2 y vdd 0.02fF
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
C0 vdd b 0.06fF
C1 a_6_44# y 0.05fF
C2 a a_6_44# 0.06fF
C3 b y 0.13fF
C4 vdd c 0.06fF
C5 b a_6_44# 0.06fF
C6 vdd y 0.05fF
C7 vdd a 0.06fF
C8 vdd a_6_44# 0.23fF
C9 c y 0.05fF
C10 gnd Gnd 0.08fF
C11 y Gnd 0.12fF
C12 c Gnd 0.26fF
C13 b Gnd 0.26fF
C14 a Gnd 0.23fF
C15 vdd Gnd 2.65fF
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
C0 a y 0.09fF
C1 vdd a 0.06fF
C2 b y 0.16fF
C3 vdd b 0.06fF
C4 vdd y 0.02fF
C5 y gnd 0.05fF
C6 gnd Gnd 0.09fF
C7 y Gnd 0.20fF
C8 b Gnd 0.26fF
C9 a Gnd 0.23fF
C10 vdd Gnd 1.99fF
.ends

.subckt pg0 a b tb p pb vdd gnd xp/a_6_44#
Xxi vdd gnd p pb inv_5_10
Xxp vdd gnd a b tb p xp/a_6_44# aoi21
Xxt vdd gnd a b tb xt/a_17_44# nor2
C0 b tb 0.22fF
C1 xt/a_17_44# a 0.02fF
C2 tb p 0.10fF
C3 tb vdd 0.92fF
C4 b a 0.12fF
C5 vdd a 0.14fF
C6 b xp/a_6_44# 0.25fF
C7 xp/a_6_44# p 0.02fF
C8 tb a 0.06fF
C9 xt/a_17_44# b 0.01fF
C10 b p 0.12fF
C11 b vdd 0.11fF
C12 vdd p 0.18fF
C13 a xp/a_6_44# 0.01fF
C14 gnd Gnd 0.31fF
C15 tb Gnd 0.61fF
C16 b Gnd 0.60fF
C17 a Gnd 0.61fF
C18 vdd Gnd 0.57fF
C19 p Gnd 0.12fF
C20 pb Gnd 0.09fF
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
C0 a vdd 0.06fF
C1 b y 0.13fF
C2 vdd y 0.09fF
C3 vdd b 0.06fF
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
C0 b vdd 0.72fF
C1 vdd tb 1.54fF
C2 vdd gb 1.04fF
C3 b p 0.12fF
C4 p tb 0.10fF
C5 a xt/a_17_44# 0.02fF
C6 p xp/a_6_44# 0.02fF
C7 xt_2/a_17_44# a 0.02fF
C8 b a 0.53fF
C9 a tb 0.12fF
C10 a xp/a_6_44# 0.01fF
C11 b xt/a_17_44# 0.02fF
C12 vdd p 0.19fF
C13 b xt_2/a_17_44# 0.02fF
C14 a gb 0.26fF
C15 b tb 0.44fF
C16 b xp/a_6_44# 0.21fF
C17 vdd a 0.46fF
C18 b gb 0.47fF
C19 tb Gnd 0.52fF
C20 pb Gnd 0.09fF
C21 p Gnd 0.41fF
C22 gnd Gnd 0.33fF
C23 gb Gnd 0.28fF
C24 b Gnd 0.68fF
C25 a Gnd 0.68fF
C26 vdd Gnd 1.14fF
.ends

.subckt inv_10_20 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
M1001 y a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.458p ps=5.22u
C0 vdd a 0.06fF
C1 y vdd 0.02fF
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
C0 a cn 0.11fF
C1 vdd b 0.02fF
C2 vdd cp 0.20fF
C3 b cp 0.11fF
C4 a gnd 0.07fF
C5 a vdd 0.02fF
C6 gnd b 0.07fF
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
C0 b cp 0.11fF
C1 gnd b 0.07fF
C2 vdd b 0.02fF
C3 a cn 0.11fF
C4 gnd a 0.07fF
C5 a vdd 0.02fF
C6 vdd cp 0.20fF
C7 gnd Gnd 0.09fF
C8 cn Gnd 0.27fF
C9 b Gnd 0.17fF
C10 a Gnd 0.17fF
C11 cp Gnd 0.12fF
C12 vdd Gnd 1.99fF
.ends

.subckt dff d clk q vdd gnd s1 cb m1f ci m2 m1 s1f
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
C0 ci cb 0.89fF
C1 m2 vdd 1.69fF
C2 ci m1f 0.13fF
C3 cb s1f 0.02fF
C4 cb clk 0.42fF
C5 cb vdd 2.32fF
C6 m1f vdd 0.85fF
C7 cb m2 0.29fF
C8 m2 m1f 0.20fF
C9 s1 q 0.24fF
C10 cb m1f 0.11fF
C11 ci m1 0.26fF
C12 ci s1 0.20fF
C13 s1f s1 0.16fF
C14 m1 vdd 2.01fF
C15 m2 m1 0.32fF
C16 s1 vdd 2.55fF
C17 m2 s1 0.05fF
C18 s1f q 0.14fF
C19 cb m1 0.52fF
C20 m1f m1 0.21fF
C21 cb s1 0.33fF
C22 q vdd 0.31fF
C23 ci s1f 0.11fF
C24 ci vdd 1.22fF
C25 ci m2 0.35fF
C26 s1f vdd 0.52fF
C27 vdd clk 0.24fF
C28 m1f Gnd 0.33fF
C29 m1 Gnd 0.17fF
C30 d Gnd 0.09fF
C31 ci Gnd 0.74fF
C32 s1 Gnd 0.51fF
C33 gnd Gnd 0.34fF
C34 clk Gnd 0.86fF
C35 vdd Gnd 2.20fF
C36 s1f Gnd 0.48fF
C37 q Gnd 0.29fF
C38 m2 Gnd 0.79fF
C39 cb Gnd 0.59fF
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
C0 y a_17_10# 0.09fF
C1 a_17_10# gnd 0.37fF
C2 y vdd 0.11fF
C3 a_17_10# a 0.06fF
C4 vdd c 0.06fF
C5 y c 0.06fF
C6 vdd a 0.06fF
C7 y a 0.13fF
C8 a_17_10# b 0.06fF
C9 vdd b 0.06fF
C10 y b 0.12fF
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
C0 y vdd 0.07fF
C1 vdd a_49_44# 0.10fF
C2 y c 0.05fF
C3 b a 0.06fF
C4 gnd a_49_10# 0.02fF
C5 y a 0.11fF
C6 a a_49_44# 0.09fF
C7 vdd c 0.06fF
C8 b a_49_44# 0.09fF
C9 a a_49_10# 0.22fF
C10 b a_49_10# 0.18fF
C11 vdd a 0.13fF
C12 gnd b 0.64fF
C13 vdd b 0.13fF
C14 gnd Gnd 0.29fF
C15 y Gnd 0.08fF
C16 c Gnd 0.26fF
C17 a Gnd 0.34fF
C18 b Gnd 0.45fF
C19 vdd Gnd 3.97fF
C20 a_49_10# Gnd 0.10fF
.ends

.subckt carry4 a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd
+ xm/a_49_44# xa3/a_6_44# c4b xo2_2/a_17_10# g32 xm/a_49_10# t32 g21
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
C0 t32 tb2 0.12fF
C1 xg32/a_33_44# tb3 0.02fF
C2 t32 gb2 0.05fF
C3 a0 xm/a_49_44# 0.02fF
C4 c2 t32 0.37fF
C5 c4 c4b 0.01fF
C6 b0 xm/a_17_44# 0.02fF
C7 c3b g21 0.41fF
C8 xo2_2/a_33_44# c2 0.03fF
C9 xo2/a_33_44# c2 0.04fF
C10 c1b c1 0.27fF
C11 c1b tb2 0.11fF
C12 vdd tb3 0.13fF
C13 t21 c1 0.14fF
C14 c1b c2 0.33fF
C15 xa4/a_6_44# t32 0.07fF
C16 c3b vdd 1.81fF
C17 a0 c0 0.40fF
C18 c3b xa3_2/a_6_44# 0.07fF
C19 c2 xt32/a_17_44# 0.01fF
C20 a0 xm_3/a_17_44# 0.02fF
C21 a0 xm_2/a_49_44# 0.02fF
C22 t32 c4b 0.06fF
C23 b0 a0 0.42fF
C24 vdd t32 1.51fF
C25 c0 c1b 0.37fF
C26 xg21/a_33_44# tb2 0.02fF
C27 c1b g21 0.11fF
C28 g32 gb2 0.18fF
C29 b0 c1b 0.12fF
C30 tb1 xo2/a_33_44# 0.01fF
C31 c1b gb1 0.05fF
C32 c2 g32 0.12fF
C33 t21 g21 0.06fF
C34 a0 vdd 0.34fF
C35 tb2 gb2 0.06fF
C36 b0 xm_2/a_17_44# 0.02fF
C37 c0 xm_3/a_49_44# 0.01fF
C38 g32 xg32/a_33_44# 0.02fF
C39 c2 tb2 0.45fF
C40 c0 xm/a_49_44# 0.01fF
C41 tb1 c1b 0.30fF
C42 c2 gb2 0.11fF
C43 xg21/a_33_44# g21 0.02fF
C44 b0 xm/a_49_44# 0.02fF
C45 c1b vdd 1.66fF
C46 c1 g21 0.25fF
C47 c3b xa3/a_6_44# 0.07fF
C48 tb1 t21 0.06fF
C49 tb2 g21 0.18fF
C50 t21 vdd 0.24fF
C51 xa3_2/a_6_44# t21 0.01fF
C52 g21 gb2 0.07fF
C53 tb2 gb1 0.17fF
C54 c2 g21 0.28fF
C55 a0 xm/a_17_44# 0.01fF
C56 c4b g32 0.05fF
C57 c3 vdd 0.45fF
C58 vdd g32 0.58fF
C59 c2 gb1 0.30fF
C60 vdd c1 0.70fF
C61 xa3_2/a_6_44# c1 0.29fF
C62 tb1 tb2 0.11fF
C63 c0 xm_2/a_49_44# 0.01fF
C64 xa4/a_6_44# c2 0.26fF
C65 vdd tb2 0.34fF
C66 b0 c0 0.11fF
C67 vdd gb2 0.59fF
C68 c1b c3b 0.11fF
C69 b0 xm_2/a_49_44# 0.02fF
C70 tb1 c2 0.25fF
C71 c2 c4b 0.33fF
C72 gb1 g21 0.49fF
C73 c2 vdd 0.67fF
C74 c3b t21 0.08fF
C75 g32 tb3 0.17fF
C76 tb1 g21 0.16fF
C77 xa3/a_6_44# t21 0.02fF
C78 c0 vdd 2.77fF
C79 vdd g21 2.66fF
C80 c3 c3b 0.29fF
C81 tb1 gb1 0.14fF
C82 b0 vdd 0.26fF
C83 a0 c1b 0.34fF
C84 vdd gb1 1.05fF
C85 c3b c1 0.39fF
C86 tb3 gb2 0.06fF
C87 t32 g32 0.21fF
C88 xa3/a_6_44# c1 0.12fF
C89 xa4/a_6_44# c4b 0.03fF
C90 c2 tb3 0.09fF
C91 a0 xm_2/a_17_44# 0.02fF
C92 tb1 vdd 0.58fF
C93 vdd c4b 0.19fF
C94 c0 Gnd 0.31fF
C95 a0 Gnd -0.16fF
C96 b0 Gnd 0.44fF
C97 g32 Gnd 0.61fF
C98 gb3 Gnd 0.09fF
C99 gb2 Gnd 0.49fF
C100 tb3 Gnd 0.13fF
C101 g21 Gnd 0.15fF
C102 gb1 Gnd 0.39fF
C103 tb2 Gnd 0.60fF
C104 c4b Gnd 0.29fF
C105 t32 Gnd 0.35fF
C106 c3b Gnd 0.36fF
C107 c1 Gnd 0.68fF
C108 t21 Gnd 0.61fF
C109 gnd Gnd 0.32fF
C110 c4 Gnd 0.09fF
C111 vdd Gnd 4.14fF
C112 c3 Gnd -0.76fF
C113 c2b Gnd 0.09fF
C114 c2 Gnd 0.62fF
C115 c0b Gnd 0.09fF
C116 c1b Gnd 0.45fF
C117 tb1 Gnd 0.88fF
.ends

.subckt aoi22 vdd gnd a b d c y a_6_44#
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
C0 vdd a_6_44# 0.09fF
C1 c vdd 0.06fF
C2 a_6_44# d 0.06fF
C3 a vdd 0.06fF
C4 b y 0.07fF
C5 vdd d 0.06fF
C6 y a_6_44# 0.09fF
C7 b a_6_44# 0.06fF
C8 y vdd 0.05fF
C9 c a_6_44# 0.06fF
C10 b vdd 0.06fF
C11 y d 0.12fF
C12 a a_6_44# 0.06fF
C13 gnd Gnd 0.12fF
C14 y Gnd 0.12fF
C15 c Gnd 0.26fF
C16 d Gnd 0.26fF
C17 b Gnd 0.26fF
C18 a Gnd 0.23fF
C19 vdd Gnd 3.31fF
.ends

.subckt sum pb cb p c s vdd gnd xx/a_6_44#
Xxx vdd gnd pb cb c p s xx/a_6_44# aoi22
C0 gnd Gnd 0.26fF
C1 s Gnd 0.09fF
C2 p Gnd 0.09fF
C3 c Gnd 0.09fF
C4 cb Gnd 0.09fF
C5 pb Gnd 0.09fF
C6 vdd Gnd 0.32fF
.ends

.subckt cla4_reg_pex a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd gnd
Xxpg0 ar0 br0 xpg0/tb p0 pb0 vdd gnd xpg0/xp/a_6_44# pg0
Xxpg1 ar1 br1 gb1 tb1 p1 pb1 vdd gnd xpg1/xp/a_6_44# pg
Xxpg2 ar2 br2 gb2 tb2 p2 pb2 vdd gnd xpg2/xp/a_6_44# pg
Xxpg3 ar3 br3 gb3 tb3 p3 pb3 vdd gnd xpg3/xp/a_6_44# pg
Xxfs0 s0 clk qs0 vdd gnd xfs0/s1 xfs0/cb xfs0/m1f xfs0/ci xfs0/m2 xfs0/m1 xfs0/s1f
+ dff
Xxc ar0 br0 cr gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd xc/xm/a_49_44#
+ xc/xa3/a_6_44# xc/c4b xc/xo2_2/a_17_10# xc/g32 xc/xm/a_49_10# xc/t32 xc/g21 carry4
Xxfs1 s1 clk qs1 vdd gnd xfs1/s1 xfs1/cb xfs1/m1f xfs1/ci xfs1/m2 xfs1/m1 xfs1/s1f
+ dff
Xxfs3 s3 clk qs3 vdd gnd xfs3/s1 xfs3/cb xfs3/m1f xfs3/ci xfs3/m2 xfs3/m1 xfs3/s1f
+ dff
Xxfs2 s2 clk qs2 vdd gnd xfs2/s1 xfs2/cb xfs2/m1f xfs2/ci xfs2/m2 xfs2/m1 xfs2/s1f
+ dff
Xxs0 pb0 c0b p0 cr s0 vdd gnd xs0/xx/a_6_44# sum
Xxfc0 c0 clk cr vdd gnd xfc0/s1 xfc0/cb xfc0/m1f xfc0/ci xfc0/m2 xfc0/m1 xfc0/s1f
+ dff
Xxs1 pb1 c1b p1 c1 s1 vdd gnd xs1/xx/a_6_44# sum
Xxfb0 b0 clk br0 vdd gnd xfb0/s1 xfb0/cb xfb0/m1f xfb0/ci xfb0/m2 xfb0/m1 xfb0/s1f
+ dff
Xxfb1 b1 clk br1 vdd gnd xfb1/s1 xfb1/cb xfb1/m1f xfb1/ci xfb1/m2 xfb1/m1 xfb1/s1f
+ dff
Xxfa0 a0 clk ar0 vdd gnd xfa0/s1 xfa0/cb xfa0/m1f xfa0/ci xfa0/m2 xfa0/m1 xfa0/s1f
+ dff
Xxs2 pb2 c2b p2 c2 s2 vdd gnd xs2/xx/a_6_44# sum
Xxs3 pb3 c3b p3 c3 s3 vdd gnd xs3/xx/a_6_44# sum
Xxfa1 a1 clk ar1 vdd gnd xfa1/s1 xfa1/cb xfa1/m1f xfa1/ci xfa1/m2 xfa1/m1 xfa1/s1f
+ dff
Xxfb2 b2 clk br2 vdd gnd xfb2/s1 xfb2/cb xfb2/m1f xfb2/ci xfb2/m2 xfb2/m1 xfb2/s1f
+ dff
Xxfb3 b3 clk br3 vdd gnd xfb3/s1 xfb3/cb xfb3/m1f xfb3/ci xfb3/m2 xfb3/m1 xfb3/s1f
+ dff
Xxfa3 a3 clk ar3 vdd gnd xfa3/s1 xfa3/cb xfa3/m1f xfa3/ci xfa3/m2 xfa3/m1 xfa3/s1f
+ dff
Xxfa2 a2 clk ar2 vdd gnd xfa2/s1 xfa2/cb xfa2/m1f xfa2/ci xfa2/m2 xfa2/m1 xfa2/s1f
+ dff
Xxfc4 c4 clk qc4 vdd gnd xfc4/s1 xfc4/cb xfc4/m1f xfc4/ci xfc4/m2 xfc4/m1 xfc4/s1f
+ dff
C0 c2b br2 0.05fF
C1 pb3 c3 0.11fF
C2 br1 ar1 1.96fF
C3 ar3 clk 1.22fF
C4 s1 xfs1/ci 0.05fF
C5 gb1 c2 0.66fF
C6 xc/xo2_2/a_17_10# clk 0.01fF
C7 c2b ar1 0.05fF
C8 xpg1/xp/a_6_44# p1 0.06fF
C9 gb3 xc/t32 0.05fF
C10 xfc4/m1f c4 0.17fF
C11 xc/g21 vdd -0.02fF
C12 s1 ar3 0.06fF
C13 xfb2/s1f br2 0.08fF
C14 br3 c3 0.05fF
C15 br2 p2 0.13fF
C16 gb2 c1b 0.05fF
C17 c0b vdd 0.65fF
C18 c4 xfc4/m1 0.06fF
C19 br0 gb3 0.05fF
C20 tb3 c3b 0.05fF
C21 gb1 vdd 0.07fF
C22 gb3 clk 0.06fF
C23 tb3 br1 1.26fF
C24 vdd c2 0.42fF
C25 ar0 br3 0.05fF
C26 ar3 c3 0.05fF
C27 br2 pb2 0.11fF
C28 br0 p0 0.02fF
C29 br3 xfa0/m1 0.06fF
C30 c1 xs1/xx/a_6_44# 0.07fF
C31 c0b s3 0.14fF
C32 tb2 gb3 0.05fF
C33 xs0/xx/a_6_44# c0b 0.07fF
C34 xs3/xx/a_6_44# br0 0.01fF
C35 c1b c4 0.06fF
C36 s2 xs2/xx/a_6_44# 0.09fF
C37 ar0 ar3 0.06fF
C38 p3 vdd 0.45fF
C39 c0b c3b 0.05fF
C40 s1 p0 0.06fF
C41 xfc0/cb clk 0.03fF
C42 ar3 xfa0/m1 0.01fF
C43 gb3 c3 0.75fF
C44 gb3 tb1 0.37fF
C45 gb2 c1 0.05fF
C46 br1 gb1 0.30fF
C47 br1 c2 0.05fF
C48 s3 p3 0.12fF
C49 clk xfb0/cb 0.03fF
C50 gb1 c2b 0.05fF
C51 xfb2/s1 br2 0.05fF
C52 c2b c2 1.17fF
C53 s3 vdd 0.58fF
C54 ar0 gb3 0.05fF
C55 c3b p3 0.21fF
C56 xs3/xx/a_6_44# c3 0.07fF
C57 gb2 s2 0.12fF
C58 cr xfc0/s1f 0.08fF
C59 s1 xs1/xx/a_6_44# 0.09fF
C60 xfa3/s1f ar3 0.08fF
C61 cr ar1 0.12fF
C62 c3b vdd 0.26fF
C63 xs1/xx/a_6_44# p1 0.07fF
C64 c1 c4 0.06fF
C65 ar1 xfa1/s1 0.05fF
C66 c1b ar1 0.17fF
C67 p2 c2 0.05fF
C68 xfa2/m2 clk 0.21fF
C69 br1 vdd 0.51fF
C70 gnd vdd 0.41fF
C71 ar2 s2 0.12fF
C72 c2b vdd 0.65fF
C73 gb3 br3 0.17fF
C74 xfc4/ci c4 0.12fF
C75 xfs2/m2 clk 0.21fF
C76 xfa2/s1 vdd -0.02fF
C77 xfb0/s1 vdd -0.02fF
C78 xs3/xx/a_6_44# pb3 0.07fF
C79 s3 xfs3/cb 0.07fF
C80 s3 c3b 0.16fF
C81 xfb1/m2 clk 0.21fF
C82 gb2 tb2 1.35fF
C83 s1 gb2 0.05fF
C84 gb2 p1 0.20fF
C85 ar2 clk 0.14fF
C86 p2 vdd 0.45fF
C87 tb3 cr 0.05fF
C88 ar3 gb3 0.05fF
C89 tb3 c1b 0.05fF
C90 xfa1/cb clk 0.03fF
C91 pb0 vdd 0.65fF
C92 xfc0/s1 vdd -0.02fF
C93 ar2 tb2 0.12fF
C94 clk c4 0.20fF
C95 xc/xm/a_49_44# ar1 0.02fF
C96 xc/c4b c4 0.11fF
C97 gb2 tb1 0.05fF
C98 pb2 vdd 0.65fF
C99 ar1 c1 0.11fF
C100 br1 c2b 0.69fF
C101 tb2 c4 0.06fF
C102 xfc4/cb c4 0.13fF
C103 s1 c4 0.06fF
C104 tb2 pb1 0.11fF
C105 pb0 xs0/xx/a_6_44# 0.07fF
C106 cr c0b 0.15fF
C107 pb1 p1 0.16fF
C108 br2 s2 0.12fF
C109 xfb3/s1 br3 0.05fF
C110 gb1 c1b 0.60fF
C111 clk xfs3/m2 0.21fF
C112 c1b c2 0.05fF
C113 c2b p2 0.05fF
C114 c4 tb1 0.08fF
C115 br0 xfc0/s1f 0.06fF
C116 pb1 tb1 0.11fF
C117 c0b s0 0.18fF
C118 br2 clk 0.14fF
C119 tb3 c1 0.05fF
C120 br0 ar1 0.25fF
C121 xfb2/s1 vdd -0.02fF
C122 xpg0/tb vdd -0.02fF
C123 xfa0/s1 ar0 0.12fF
C124 ar1 clk 0.12fF
C125 cr p3 0.06fF
C126 tb2 br2 0.05fF
C127 cr vdd 0.62fF
C128 tb2 ar1 0.98fF
C129 xfa1/s1 vdd -0.02fF
C130 tb3 xc/t32 0.05fF
C131 c1b vdd 0.22fF
C132 xc/g21 c1 0.05fF
C133 s1 ar1 0.05fF
C134 xfs2/s1f br2 0.06fF
C135 p2 pb2 0.21fF
C136 tb3 br0 0.05fF
C137 xfs2/ci s2 0.05fF
C138 cr s3 0.41fF
C139 gb1 c1 0.05fF
C140 cr xs0/xx/a_6_44# 0.07fF
C141 vdd s0 0.59fF
C142 xc/g32 gb3 0.12fF
C143 c1 c2 0.05fF
C144 tb3 clk 0.06fF
C145 ar1 c3 0.06fF
C146 ar1 xfa1/s1f 0.08fF
C147 cr c3b 0.05fF
C148 br0 xfb0/s1f 0.08fF
C149 br1 xfb1/s1f 0.41fF
C150 tb3 tb2 0.05fF
C151 c1b c3b 0.72fF
C152 cr br1 0.12fF
C153 gb2 gb3 0.12fF
C154 xfs2/cb s2 0.07fF
C155 br1 c1b 0.11fF
C156 xc/g21 clk 0.06fF
C157 xs0/xx/a_6_44# s0 0.09fF
C158 ar1 ar0 0.12fF
C159 br0 c0b 0.72fF
C160 s2 c2 0.33fF
C161 c1b c2b 0.05fF
C162 xfb3/cb clk 0.03fF
C163 xfb3/m2 clk 0.21fF
C164 c1 vdd 0.43fF
C165 tb3 c3 0.05fF
C166 tb3 tb1 0.05fF
C167 xfs2/cb clk 0.03fF
C168 xc/xm/a_49_10# ar1 0.02fF
C169 clk c2 0.07fF
C170 xc/t32 vdd -0.06fF
C171 gb1 tb2 0.05fF
C172 cr xfc0/s1 0.05fF
C173 s2 vdd 0.59fF
C174 s1 gb1 0.05fF
C175 tb2 c2 0.16fF
C176 s1 c2 0.05fF
C177 br0 p3 0.06fF
C178 tb3 ar0 0.74fF
C179 xfa3/cb clk 0.03fF
C180 c1 c3b 0.10fF
C181 br0 vdd 0.74fF
C182 xfa3/s1 vdd -0.02fF
C183 xfa2/cb clk 0.03fF
C184 c0b c3 0.05fF
C185 br1 c1 0.11fF
C186 clk vdd 2.96fF
C187 xfb3/s1f br3 0.08fF
C188 c2b c1 0.05fF
C189 gb1 tb1 0.05fF
C190 s0 xfs0/ci 0.13fF
C191 c2 tb1 0.05fF
C192 tb2 vdd 0.24fF
C193 tb3 br3 0.05fF
C194 s1 vdd 0.58fF
C195 br0 s3 1.00fF
C196 ar0 xfa0/s1f 0.14fF
C197 c0b ar0 0.05fF
C198 p1 vdd 0.45fF
C199 s3 clk 2.45fF
C200 c0b pb3 0.16fF
C201 br0 c3b 0.05fF
C202 ar1 gb3 0.06fF
C203 c2b s2 1.12fF
C204 p3 c3 0.23fF
C205 tb3 ar3 0.09fF
C206 xfa0/m2 clk 0.21fF
C207 pb1 xs1/xx/a_6_44# 0.07fF
C208 br0 gnd 0.03fF
C209 clk xfs3/cb 0.03fF
C210 s1 xs0/xx/a_6_44# 0.01fF
C211 vdd c3 0.52fF
C212 vdd tb1 0.05fF
C213 c0b br3 0.05fF
C214 br1 clk 0.20fF
C215 gnd clk 0.07fF
C216 ar2 gb2 0.12fF
C217 br0 xfb0/s1 0.05fF
C218 cr c1b 0.11fF
C219 p2 s2 0.15fF
C220 br1 tb2 0.05fF
C221 clk xfa0/cb 0.03fF
C222 ar2 xfa2/s1f 0.41fF
C223 br1 s1 0.12fF
C224 xc/c4b c2b 0.05fF
C225 p3 pb3 0.16fF
C226 ar0 vdd 0.72fF
C227 br1 p1 0.02fF
C228 s3 c3 1.05fF
C229 gb2 c4 0.09fF
C230 tb2 c2b 0.11fF
C231 s1 c2b 0.05fF
C232 c0b ar3 0.08fF
C233 pb3 vdd 0.65fF
C234 tb3 gb3 0.05fF
C235 gb2 pb1 0.11fF
C236 cr s0 0.31fF
C237 br0 xfc0/s1 0.06fF
C238 c3b c3 0.17fF
C239 xc/xa3/a_6_44# c1 0.02fF
C240 br3 p3 0.02fF
C241 tb2 p2 0.41fF
C242 br3 vdd 0.59fF
C243 c2b tb1 0.05fF
C244 xfb2/cb clk 0.03fF
C245 ar0 c3b 0.05fF
C246 c0b gb3 0.05fF
C247 p3 xpg3/xp/a_6_44# 0.06fF
C248 c3b pb3 0.11fF
C249 br1 ar0 0.12fF
C250 tb2 pb2 0.11fF
C251 xfb1/cb clk 0.03fF
C252 gb1 gb3 0.05fF
C253 c1b c1 0.11fF
C254 ar3 vdd 0.65fF
C255 gb2 br2 0.87fF
C256 c0b p0 0.05fF
C257 gb3 c2 0.05fF
C258 gb2 ar1 0.05fF
C259 c3b br3 0.05fF
C260 ar2 br2 0.82fF
C261 p2 xpg2/xp/a_6_44# 0.06fF
C262 br0 xpg0/tb 0.02fF
C263 gnd br3 0.03fF
C264 ar2 ar1 0.12fF
C265 tb3 xc/g32 0.11fF
C266 br0 cr 0.12fF
C267 gb3 vdd 0.42fF
C268 br3 xfa0/cb 0.06fF
C269 ar3 c3b 0.05fF
C270 br0 c1b 0.05fF
C271 ar1 c4 0.06fF
C272 cr clk 0.05fF
C273 gnd ar3 0.02fF
C274 c1b clk 0.06fF
C275 ar1 pb1 0.11fF
C276 tb3 gb2 0.05fF
C277 xs2/xx/a_6_44# c2 0.07fF
C278 p0 vdd 0.45fF
C279 xs3/xx/a_6_44# p3 0.07fF
C280 cr s1 0.06fF
C281 ar3 xfa0/cb 0.07fF
C282 s0 xfs0/m1 0.01fF
C283 tb2 c1b 0.05fF
C284 xfa3/m2 clk 0.21fF
C285 s1 c1b 1.02fF
C286 c1b p1 0.05fF
C287 c3b gb3 1.03fF
C288 xs0/xx/a_6_44# p0 0.07fF
C289 xs3/xx/a_6_44# s3 0.09fF
C290 cr c3 0.05fF
C291 s1 s0 0.64fF
C292 xfb2/m2 clk 0.21fF
C293 c1b c3 0.05fF
C294 xfb1/s1 vdd -0.02fF
C295 c1b tb1 0.05fF
C296 gb2 gb1 0.05fF
C297 ar1 br2 0.12fF
C298 xfc4/m2 clk 0.21fF
C299 gb2 c2 0.11fF
C300 xs3/xx/a_6_44# c3b 0.07fF
C301 xfb3/s1 vdd -0.02fF
C302 c1 clk 0.06fF
C303 cr ar0 1.23fF
C304 ar2 gb1 0.12fF
C305 c1b ar0 0.13fF
C306 ar2 c2 0.12fF
C307 tb2 c1 0.05fF
C308 s1 c1 1.41fF
C309 xfs2/s1 br2 0.06fF
C310 c1 p1 0.05fF
C311 gb1 c4 0.06fF
C312 gb2 vdd 0.07fF
C313 c4 c2 0.06fF
C314 clk s2 0.35fF
C315 gb1 pb1 0.16fF
C316 c2b xs2/xx/a_6_44# 0.07fF
C317 pb0 p0 0.21fF
C318 cr br3 0.08fF
C319 pb1 c2 0.11fF
C320 br1 xfb1/s1 0.12fF
C321 xfs0/cb s0 0.14fF
C322 tb2 xc/t32 0.10fF
C323 tb3 ar1 0.05fF
C324 tb2 s2 0.12fF
C325 br0 clk 0.06fF
C326 ar2 vdd 0.62fF
C327 c1 tb1 0.05fF
C328 xfa0/ci br3 0.17fF
C329 xfa0/s1 vdd -0.02fF
C330 cr ar3 0.06fF
C331 p2 xs2/xx/a_6_44# 0.07fF
C332 c4 vdd 0.73fF
C333 tb2 clk 0.06fF
C334 s1 clk 0.06fF
C335 pb1 vdd 0.65fF
C336 xfc4/cb clk 0.03fF
C337 xfs1/cb clk 0.03fF
C338 xfa0/ci ar3 0.07fF
C339 gb1 br2 0.05fF
C340 xfc0/m2 clk 0.21fF
C341 p0 xpg0/xp/a_6_44# 0.06fF
C342 br1 gb2 0.05fF
C343 br2 c2 0.05fF
C344 s1 tb2 0.05fF
C345 pb2 xs2/xx/a_6_44# 0.07fF
C346 gb2 c2b 0.11fF
C347 xfs3/ci s3 0.05fF
C348 gb1 ar1 0.11fF
C349 s1 xfs1/cb 0.07fF
C350 s1 p1 0.06fF
C351 br0 c3 1.15fF
C352 ar1 c2 0.05fF
C353 ar2 br1 0.12fF
C354 cr gb3 0.05fF
C355 clk tb1 0.06fF
C356 xpg0/tb p0 0.11fF
C357 c1b gb3 0.05fF
C358 ar2 c2b 0.12fF
C359 ar2 xfa2/s1 0.12fF
C360 gb2 p2 0.11fF
C361 cr p0 0.05fF
C362 tb2 tb1 0.05fF
C363 br0 ar0 0.11fF
C364 br1 c4 0.06fF
C365 s1 tb1 0.05fF
C366 br2 vdd 0.56fF
C367 p1 tb1 0.41fF
C368 tb3 c0b 0.05fF
C369 br1 pb1 0.11fF
C370 c2b c4 0.06fF
C371 br0 pb3 0.11fF
C372 ar0 clk 0.16fF
C373 xfs0/cb clk 0.03fF
C374 ar1 vdd 0.61fF
C375 c2b pb1 0.11fF
C376 ar2 p2 0.11fF
C377 tb3 gb1 0.05fF
C378 gb2 pb2 0.11fF
C379 tb3 c2 0.05fF
C380 s1 ar0 0.06fF
C381 xfa1/m2 clk 0.21fF
C382 p0 s0 0.10fF
C383 br0 br3 0.05fF
C384 ar1 s3 0.08fF
C385 ar2 pb2 0.11fF
C386 clk br3 1.16fF
C387 tb3 p3 0.09fF
C388 c1 gb3 0.05fF
C389 br1 br2 0.12fF
C390 br2 gnd 0.03fF
C391 ar0 c3 0.05fF
C392 ar1 c3b 0.06fF
C393 br0 ar3 0.05fF
C394 s1 br3 0.09fF
C395 tb3 vdd 0.24fF
C396 xfa3/s1 ar3 0.05fF
C397 c4 Gnd 1.56fF
C398 qc4 Gnd 0.09fF
C399 a2 Gnd 0.09fF
C400 a3 Gnd 0.09fF
C401 b3 Gnd 0.09fF
C402 b2 Gnd 0.09fF
C403 gnd Gnd 68.50fF
C404 clk Gnd 1.17fF
C405 a1 Gnd 0.09fF
C406 pb2 Gnd 2.11fF
C407 a0 Gnd 0.09fF
C408 b1 Gnd 0.09fF
C409 b0 Gnd 0.09fF
C410 pb1 Gnd 2.90fF
C411 c0 Gnd 0.09fF
C412 p0 Gnd 0.26fF
C413 c0b Gnd 0.76fF
C414 pb0 Gnd 0.87fF
C415 s2 Gnd 0.40fF
C416 qs2 Gnd 0.09fF
C417 s3 Gnd 0.43fF
C418 vdd Gnd -90.92fF
C419 qs3 Gnd 0.09fF
C420 s1 Gnd -3.24fF
C421 qs1 Gnd 0.09fF
C422 cr Gnd 0.21fF
C423 br0 Gnd 2.58fF
C424 gb2 Gnd 0.37fF
C425 gb1 Gnd 0.44fF
C426 tb2 Gnd 0.65fF
C427 c3b Gnd 0.32fF
C428 c1 Gnd 0.35fF
C429 c3 Gnd 0.55fF
C430 c2b Gnd 2.64fF
C431 c2 Gnd 0.23fF
C432 c1b Gnd 3.14fF
C433 tb1 Gnd 0.38fF
C434 s0 Gnd 0.38fF
C435 qs0 Gnd 0.09fF
C436 tb3 Gnd 3.08fF
C437 pb3 Gnd 2.11fF
C438 p3 Gnd 0.36fF
C439 gb3 Gnd 0.43fF
C440 br3 Gnd 3.19fF
C441 ar3 Gnd 0.14fF
C442 p2 Gnd 0.68fF
C443 br2 Gnd 0.50fF
C444 ar2 Gnd 0.42fF
C445 p1 Gnd 0.42fF
C446 br1 Gnd 2.53fF
C447 ar1 Gnd 2.51fF
C448 ar0 Gnd 3.42fF
.ends

