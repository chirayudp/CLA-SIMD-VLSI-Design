* Regenerated PEX netlist for cla8 from 03_magic/extracted/cla8.spice (Chirayu D P, 2025102013)
* NGSPICE file created from cla8.ext - technology: scmos


.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 vdd a 0.06fF
C1 vdd y 0.02fF
C2 a y 0.07fF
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
C0 a_6_44# b 0.06fF
C1 y c 0.05fF
C2 vdd c 0.06fF
C3 vdd y 0.05fF
C4 a_6_44# y 0.05fF
C5 a_6_44# vdd 0.23fF
C6 a vdd 0.06fF
C7 b y 0.13fF
C8 a_6_44# a 0.06fF
C9 b vdd 0.06fF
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
C0 y b 0.16fF
C1 gnd y 0.05fF
C2 vdd y 0.02fF
C3 vdd a 0.06fF
C4 vdd b 0.06fF
C5 y a 0.09fF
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
C0 b xt/a_17_44# 0.01fF
C1 b a 0.12fF
C2 tb b 0.22fF
C3 tb p 0.10fF
C4 b vdd 0.11fF
C5 b xp/a_6_44# 0.25fF
C6 xt/a_17_44# a 0.02fF
C7 p vdd 0.18fF
C8 p xp/a_6_44# 0.02fF
C9 tb a 0.06fF
C10 vdd a 0.14fF
C11 tb vdd 0.92fF
C12 b p 0.12fF
C13 xp/a_6_44# a 0.01fF
C14 gnd Gnd 0.31fF
C15 tb Gnd 0.61fF
C16 b Gnd 0.60fF
C17 a Gnd 0.61fF
C18 vdd Gnd 0.57fF
C19 pb Gnd 0.09fF
C20 p Gnd 0.12fF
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
C0 vdd b 0.06fF
C1 vdd y 0.09fF
C2 y a 0.06fF
C3 vdd a 0.06fF
C4 y b 0.13fF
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
C0 xt_2/a_17_44# a 0.02fF
C1 b xp/a_6_44# 0.21fF
C2 p tb 0.10fF
C3 a xp/a_6_44# 0.01fF
C4 b gb 0.47fF
C5 b a 0.53fF
C6 a gb 0.26fF
C7 b tb 0.44fF
C8 a tb 0.12fF
C9 vdd p 0.19fF
C10 b xt/a_17_44# 0.02fF
C11 b vdd 0.72fF
C12 vdd gb 1.04fF
C13 a xt/a_17_44# 0.02fF
C14 a vdd 0.46fF
C15 vdd tb 1.54fF
C16 xp/a_6_44# p 0.02fF
C17 b xt_2/a_17_44# 0.02fF
C18 b p 0.12fF
C19 pb Gnd 0.09fF
C20 p Gnd 0.41fF
C21 gnd Gnd 0.33fF
C22 gb Gnd 0.28fF
C23 b Gnd 0.68fF
C24 a Gnd 0.68fF
C25 vdd Gnd 1.14fF
C26 tb Gnd 0.52fF
.ends

.subckt oai21 vdd gnd c a b y a_33_44#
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
C0 vdd y 0.11fF
C1 vdd c 0.06fF
C2 y c 0.06fF
C3 a a_17_10# 0.06fF
C4 b a_17_10# 0.06fF
C5 y a_17_10# 0.09fF
C6 a vdd 0.06fF
C7 gnd a_17_10# 0.37fF
C8 vdd b 0.06fF
C9 a y 0.13fF
C10 b y 0.12fF
C11 gnd Gnd 0.08fF
C12 y Gnd 0.13fF
C13 c Gnd 0.23fF
C14 b Gnd 0.26fF
C15 a Gnd 0.26fF
C16 vdd Gnd 2.65fF
C17 a_17_10# Gnd 0.03fF
.ends

.subckt maj vdd gnd b a c y a_17_44# a_49_44#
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
C0 a_49_10# gnd 0.02fF
C1 a_49_44# a 0.09fF
C2 a_49_44# b 0.09fF
C3 b a 0.06fF
C4 vdd a_49_44# 0.10fF
C5 vdd a 0.13fF
C6 y a 0.11fF
C7 vdd b 0.13fF
C8 b gnd 0.64fF
C9 vdd y 0.07fF
C10 vdd c 0.06fF
C11 c y 0.05fF
C12 a_49_10# a 0.22fF
C13 b a_49_10# 0.18fF
C14 gnd Gnd 0.29fF
C15 y Gnd 0.08fF
C16 c Gnd 0.26fF
C17 a Gnd 0.34fF
C18 b Gnd 0.45fF
C19 vdd Gnd 3.97fF
C20 a_49_10# Gnd 0.10fF
.ends

.subckt carry4 a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd
+ xa3/a_6_44# c4b g32 t32 g21
Xxo2 vdd gnd gb1 tb1 c1b c2 xo2/a_33_44# oai21
Xxi0 vdd gnd c0 c0b inv_5_10
Xxa3_2 vdd gnd t21 c1 g21 c3b xa3_2/a_6_44# aoi21
Xxi1 vdd gnd c1b c1 inv_5_10
Xxm_2 vdd gnd b0 a0 c0 c1b xm_2/a_17_44# xm_2/a_49_44# maj
Xxi2 vdd gnd c2 c2b inv_5_10
Xxm_3 vdd gnd b0 a0 c0 c1b xm_3/a_17_44# xm_3/a_49_44# maj
Xxi3 vdd gnd c3b c3 inv_5_10
Xxi4 vdd gnd c4b c4 inv_5_10
Xxa3 vdd gnd t21 c1 g21 c3b xa3/a_6_44# aoi21
Xxo2_2 vdd gnd gb1 tb1 c1b c2 xo2_2/a_33_44# oai21
Xxa4 vdd gnd t32 c2 g32 c4b xa4/a_6_44# aoi21
Xxt21 vdd gnd tb2 tb1 t21 xt21/a_17_44# nor2
Xxt32 vdd gnd tb3 tb2 t32 xt32/a_17_44# nor2
Xxg21 vdd gnd gb2 tb2 gb1 g21 xg21/a_33_44# oai21
Xxg32 vdd gnd gb3 tb3 gb2 g32 xg32/a_33_44# oai21
Xxm vdd gnd b0 a0 c0 c1b xm/a_17_44# xm/a_49_44# maj
Xxi3_2 vdd gnd c3b c3 inv_5_10
Xxi3_3 vdd gnd c3b c3 inv_5_10
Xxi1_2 vdd gnd c1b c1 inv_5_10
C0 tb1 g21 0.16fF
C1 xm/a_49_44# c0 0.01fF
C2 xa3/a_6_44# c1 0.12fF
C3 xm/a_49_44# b0 0.02fF
C4 c3b g21 0.41fF
C5 c2 tb3 0.09fF
C6 vdd gb1 1.05fF
C7 a0 xm/a_17_44# 0.01fF
C8 g32 xg32/a_33_44# 0.02fF
C9 tb1 xo2/a_33_44# 0.01fF
C10 vdd tb2 0.34fF
C11 vdd g21 2.66fF
C12 c2 t32 0.37fF
C13 a0 xm/a_49_44# 0.02fF
C14 g32 tb3 0.17fF
C15 c2 c1b 0.33fF
C16 gb2 tb2 0.06fF
C17 g21 c1 0.25fF
C18 t32 xa4/a_6_44# 0.07fF
C19 gb2 g21 0.07fF
C20 vdd tb3 0.13fF
C21 g32 t32 0.21fF
C22 c2 xa4/a_6_44# 0.26fF
C23 tb1 c1b 0.30fF
C24 c1b c0 0.37fF
C25 tb2 gb1 0.17fF
C26 c1b b0 0.12fF
C27 c2 tb1 0.25fF
C28 c2 xo2_2/a_33_44# 0.03fF
C29 g21 gb1 0.49fF
C30 c3b c1b 0.11fF
C31 vdd t32 1.51fF
C32 c2 g32 0.12fF
C33 tb3 gb2 0.06fF
C34 c4b c4 0.01fF
C35 tb1 t21 0.06fF
C36 g21 tb2 0.18fF
C37 tb2 xg21/a_33_44# 0.02fF
C38 g21 xg21/a_33_44# 0.02fF
C39 t21 c3b 0.08fF
C40 vdd c1b 1.66fF
C41 t21 xa3_2/a_6_44# 0.01fF
C42 c2 vdd 0.67fF
C43 a0 c1b 0.34fF
C44 t32 gb2 0.05fF
C45 b0 c0 0.11fF
C46 vdd t21 0.24fF
C47 c4b t32 0.06fF
C48 c1b c1 0.27fF
C49 xa3_2/a_6_44# c3b 0.07fF
C50 c3 c3b 0.29fF
C51 c2 gb2 0.11fF
C52 c2 xt32/a_17_44# 0.01fF
C53 vdd tb1 0.58fF
C54 vdd c0 2.77fF
C55 vdd b0 0.26fF
C56 g32 vdd 0.58fF
C57 t21 c1 0.14fF
C58 c2 c4b 0.33fF
C59 vdd c3b 1.81fF
C60 a0 c0 0.40fF
C61 a0 b0 0.42fF
C62 xa3/a_6_44# t21 0.02fF
C63 tb3 xg32/a_33_44# 0.02fF
C64 xm_2/a_49_44# c0 0.01fF
C65 vdd c3 0.45fF
C66 xm_2/a_49_44# b0 0.02fF
C67 t32 tb2 0.12fF
C68 a0 xm_3/a_17_44# 0.02fF
C69 c1b gb1 0.05fF
C70 c2 gb1 0.30fF
C71 c4b xa4/a_6_44# 0.03fF
C72 c3b c1 0.39fF
C73 vdd a0 0.34fF
C74 g32 gb2 0.18fF
C75 c1b tb2 0.11fF
C76 xa3_2/a_6_44# c1 0.29fF
C77 xa3/a_6_44# c3b 0.07fF
C78 g21 c1b 0.11fF
C79 c2 tb2 0.45fF
C80 xm_2/a_17_44# b0 0.02fF
C81 g32 c4b 0.05fF
C82 a0 xm_2/a_49_44# 0.02fF
C83 c2 g21 0.28fF
C84 vdd c1 0.70fF
C85 vdd gb2 0.59fF
C86 t21 g21 0.06fF
C87 xm/a_17_44# b0 0.02fF
C88 tb1 gb1 0.14fF
C89 vdd c4b 0.19fF
C90 c2 xo2/a_33_44# 0.04fF
C91 tb1 tb2 0.11fF
C92 a0 xm_2/a_17_44# 0.02fF
C93 xm_3/a_49_44# c0 0.01fF
C94 c0 Gnd 0.31fF
C95 a0 Gnd -0.16fF
C96 b0 Gnd 0.44fF
C97 g32 Gnd 0.61fF
C98 gb3 Gnd 0.09fF
C99 gb2 Gnd 0.49fF
C100 tb3 Gnd 0.13fF
C101 gb1 Gnd 0.39fF
C102 t32 Gnd 0.35fF
C103 tb2 Gnd 0.60fF
C104 t21 Gnd 0.61fF
C105 c2 Gnd 0.62fF
C106 c3b Gnd 0.36fF
C107 g21 Gnd 0.15fF
C108 c1 Gnd 0.68fF
C109 gnd Gnd 0.32fF
C110 c4 Gnd 0.09fF
C111 c4b Gnd 0.29fF
C112 vdd Gnd 4.14fF
C113 c3 Gnd -0.76fF
C114 c2b Gnd 0.09fF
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
C0 c vdd 0.06fF
C1 a_6_44# c 0.06fF
C2 b y 0.07fF
C3 d vdd 0.06fF
C4 d a_6_44# 0.06fF
C5 vdd a 0.06fF
C6 a_6_44# a 0.06fF
C7 a_6_44# vdd 0.09fF
C8 d y 0.12fF
C9 vdd y 0.05fF
C10 a_6_44# y 0.09fF
C11 b vdd 0.06fF
C12 b a_6_44# 0.06fF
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

.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd c1b c3b c2b tb1 tb2
+ gb1 tb3 c1 gb2 c2 gb3 c3 xc/c4b
Xxpg0 a0 b0 xpg0/tb p0 pb0 vdd gnd xpg0/xp/a_6_44# pg0
Xxpg1 a1 b1 gb1 tb1 p1 pb1 vdd gnd xpg1/xp/a_6_44# pg
Xxpg2 a2 b2 gb2 tb2 p2 pb2 vdd gnd xpg2/xp/a_6_44# pg
Xxpg3 a3 b3 gb3 tb3 p3 pb3 vdd gnd xpg3/xp/a_6_44# pg
Xxc a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd xc/xa3/a_6_44#
+ xc/c4b xc/g32 xc/t32 xc/g21 carry4
Xxs0 pb0 c0b p0 c0 s0 vdd gnd xs0/xx/a_6_44# sum
Xxs1 pb1 c1b p1 c1 s1 vdd gnd xs1/xx/a_6_44# sum
Xxs2 pb2 c2b p2 c2 s2 vdd gnd xs2/xx/a_6_44# sum
Xxs3 pb3 c3b p3 c3 s3 vdd gnd xs3/xx/a_6_44# sum
C0 s0 c0b 0.01fF
C1 tb2 tb3 0.05fF
C2 xc/t32 gb3 0.05fF
C3 gb1 tb1 0.05fF
C4 c0b tb3 0.05fF
C5 b0 c1b 0.05fF
C6 gb2 c1b 0.05fF
C7 c1 c2b 0.05fF
C8 c2 tb2 0.16fF
C9 xs1/xx/a_6_44# pb1 0.07fF
C10 b0 c3 1.08fF
C11 gb2 tb1 0.05fF
C12 p0 c0 0.05fF
C13 b0 p3 0.31fF
C14 b0 c3b 0.05fF
C15 p2 c2 0.05fF
C16 gb1 tb2 0.94fF
C17 vdd tb3 0.24fF
C18 c1 gb3 0.05fF
C19 gb2 tb2 1.35fF
C20 s3 c3 0.09fF
C21 c1b p1 0.12fF
C22 pb1 c2 0.11fF
C23 b0 c0b 0.05fF
C24 s3 c3b 0.01fF
C25 c1 s1 0.09fF
C26 p2 gb2 0.11fF
C27 gb2 pb2 0.11fF
C28 a0 c1b 0.13fF
C29 xc/g32 gb3 0.12fF
C30 vdd c2 0.42fF
C31 p1 tb1 0.37fF
C32 gb1 pb1 0.11fF
C33 gb3 c0 0.05fF
C34 c2b xs2/xx/a_6_44# 0.07fF
C35 a0 c3 0.05fF
C36 vdd gb1 0.07fF
C37 a0 c3b 0.05fF
C38 gb2 pb1 0.11fF
C39 xs0/xx/a_6_44# c0 0.07fF
C40 pb3 xs3/xx/a_6_44# 0.07fF
C41 tb2 p1 0.11fF
C42 vdd b0 0.39fF
C43 vdd gb2 0.07fF
C44 a0 c0b 0.05fF
C45 xc/t32 tb3 0.05fF
C46 c2b c2 1.12fF
C47 vdd xpg0/tb -0.02fF
C48 pb1 p1 0.21fF
C49 gb3 tb3 1.60fF
C50 c1b tb1 0.05fF
C51 b0 p0 0.02fF
C52 c1b c3 0.05fF
C53 gb1 c2b 0.68fF
C54 s2 c2b 0.01fF
C55 c1b c3b 0.72fF
C56 b1 p1 0.03fF
C57 vdd p1 0.27fF
C58 p3 b3 0.02fF
C59 c1 xs1/xx/a_6_44# 0.07fF
C60 p3 c3 0.05fF
C61 vdd a0 0.39fF
C62 c3b c3 1.31fF
C63 c2 gb3 0.05fF
C64 p3 c3b 0.05fF
C65 gb2 c2b 0.11fF
C66 tb2 c1b 0.05fF
C67 c1 tb3 0.05fF
C68 gb1 gb3 0.29fF
C69 xpg0/tb p0 0.09fF
C70 p2 b2 0.02fF
C71 tb2 tb1 0.05fF
C72 s0 c0 0.09fF
C73 c3 c0b 0.05fF
C74 xc/g32 tb3 0.11fF
C75 b0 gb3 0.61fF
C76 c1 c2 0.05fF
C77 gb2 gb3 0.05fF
C78 c3b c0b 0.05fF
C79 c0 tb3 0.05fF
C80 c1 gb1 0.05fF
C81 c2b p1 0.11fF
C82 p3 xpg3/xp/a_6_44# 0.06fF
C83 p2 xpg2/xp/a_6_44# 0.06fF
C84 vdd c1b 0.26fF
C85 pb1 tb1 0.11fF
C86 p2 tb2 0.41fF
C87 tb2 pb2 0.11fF
C88 c1 gb2 0.05fF
C89 p2 pb2 0.21fF
C90 vdd tb1 0.05fF
C91 vdd c3 0.52fF
C92 xpg0/xp/a_6_44# p0 0.06fF
C93 b0 pb3 0.11fF
C94 vdd p3 0.45fF
C95 vdd c3b 0.26fF
C96 b0 c0 0.05fF
C97 a0 gb3 0.05fF
C98 pb1 tb2 0.11fF
C99 c2 xs2/xx/a_6_44# 0.07fF
C100 vdd tb2 0.24fF
C101 vdd c0b 0.65fF
C102 p2 vdd 0.45fF
C103 c1 p1 0.05fF
C104 vdd pb2 0.65fF
C105 c2b c1b 0.05fF
C106 c2 tb3 0.05fF
C107 c2b tb1 0.05fF
C108 xpg1/xp/a_6_44# p1 0.04fF
C109 a0 pb3 0.05fF
C110 vdd pb0 0.65fF
C111 gb1 tb3 0.05fF
C112 vdd pb1 0.65fF
C113 vdd xc/g21 -0.02fF
C114 a0 c0 1.11fF
C115 c0b p0 0.05fF
C116 gb3 c1b 0.05fF
C117 b0 tb3 0.05fF
C118 gb2 tb3 0.05fF
C119 s2 c2 0.09fF
C120 gb1 c2 0.05fF
C121 s1 c1b 0.01fF
C122 c2b tb2 0.11fF
C123 gb3 tb1 0.05fF
C124 gb3 c3 0.05fF
C125 gb3 c3b 0.05fF
C126 p2 c2b 0.12fF
C127 pb0 p0 0.21fF
C128 gb2 c2 0.11fF
C129 xc/t32 tb2 0.10fF
C130 c1 c1b 0.73fF
C131 xs1/xx/a_6_44# p1 0.07fF
C132 gb2 gb1 0.05fF
C133 vdd p0 0.31fF
C134 gb3 tb2 0.05fF
C135 xs3/xx/a_6_44# c3 0.07fF
C136 c1 tb1 0.05fF
C137 xs3/xx/a_6_44# p3 0.07fF
C138 c2b pb1 0.11fF
C139 xs3/xx/a_6_44# c3b 0.07fF
C140 gb3 c0b 0.05fF
C141 c1 c3b 0.10fF
C142 c1b c0 0.11fF
C143 pb3 c3 0.11fF
C144 vdd c2b 0.65fF
C145 pb3 p3 0.21fF
C146 pb3 c3b 0.11fF
C147 a0 tb3 0.74fF
C148 c0b xs0/xx/a_6_44# 0.07fF
C149 c3 c0 0.05fF
C150 c2 p1 0.11fF
C151 c3b c0 0.05fF
C152 vdd xc/t32 -0.06fF
C153 c1 tb2 0.05fF
C154 gb1 p1 0.11fF
C155 b0 xpg0/tb 0.02fF
C156 vdd gb3 0.42fF
C157 pb0 xs0/xx/a_6_44# 0.07fF
C158 c1 xc/xa3/a_6_44# 0.02fF
C159 gb2 p1 0.11fF
C160 xs1/xx/a_6_44# c1b 0.07fF
C161 c0b c0 1.09fF
C162 xc/c4b c2b 0.05fF
C163 b0 a0 0.11fF
C164 c1 xc/g21 0.05fF
C165 c1b tb3 0.05fF
C166 vdd c1 0.43fF
C167 tb1 tb3 0.35fF
C168 c3 tb3 0.05fF
C169 vdd pb3 0.65fF
C170 p3 tb3 0.09fF
C171 c3b tb3 0.05fF
C172 p2 xs2/xx/a_6_44# 0.07fF
C173 c2 c1b 0.05fF
C174 xs2/xx/a_6_44# pb2 0.07fF
C175 vdd c0 0.30fF
C176 c2 tb1 0.51fF
C177 gb1 c1b 0.05fF
C178 s3 Gnd 0.09fF
C179 pb3 Gnd 2.68fF
C180 s2 Gnd 0.09fF
C181 c2b Gnd 2.81fF
C182 pb2 Gnd 0.12fF
C183 pb1 Gnd 0.32fF
C184 s0 Gnd 0.09fF
C185 c0b Gnd 3.68fF
C186 pb0 Gnd 2.09fF
C187 c0 Gnd 0.53fF
C188 a0 Gnd 0.92fF
C189 b0 Gnd 1.04fF
C190 gb1 Gnd 2.57fF
C191 c2 Gnd 0.12fF
C192 c3b Gnd -1.88fF
C193 c1 Gnd 3.83fF
C194 gnd Gnd -8.81fF
C195 c4 Gnd 0.09fF
C196 vdd Gnd -1.14fF
C197 c3 Gnd 0.24fF
C198 c1b Gnd 0.12fF
C199 p3 Gnd 2.40fF
C200 gb3 Gnd 0.44fF
C201 b3 Gnd 0.09fF
C202 a3 Gnd 0.09fF
C203 tb3 Gnd 0.50fF
C204 p2 Gnd 2.20fF
C205 gb2 Gnd 2.36fF
C206 b2 Gnd 0.09fF
C207 a2 Gnd 0.09fF
C208 tb2 Gnd 2.56fF
C209 p1 Gnd 0.12fF
C210 b1 Gnd 0.09fF
C211 a1 Gnd 0.09fF
C212 tb1 Gnd 3.26fF
C213 p0 Gnd 1.81fF
.ends

.subckt cla8_pex a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0 s1 s2 s3 s4 s5
+ s6 s7 c4 c8 vdd gnd
Xxhi a4 a5 a6 a7 b4 b5 b6 b7 c4 s4 s5 s6 s7 c8 vdd gnd xhi/c1b xhi/c3b xhi/c2b xhi/tb1
+ xhi/tb2 xhi/gb1 xhi/tb3 xhi/c1 xhi/gb2 xhi/c2 xhi/gb3 xhi/c3 xhi/xc/c4b cla4
Xxlo a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 c4 vdd gnd xlo/c1b xlo/c3b xlo/c2b xlo/tb1
+ xlo/tb2 xlo/gb1 xlo/tb3 xlo/c1 xlo/gb2 xlo/c2 xlo/gb3 xlo/c3 xlo/xc/c4b cla4
C0 c4 xlo/c1b 0.05fF
C1 xlo/gb1 c4 0.05fF
C2 c4 xlo/c2 0.05fF
C3 xhi/c1b c4 0.49fF
C4 xhi/c3 c4 0.06fF
C5 c4 xhi/gb3 0.06fF
C6 c4 xlo/c2b 0.05fF
C7 xlo/tb1 c4 0.05fF
C8 vdd c4 0.40fF
C9 vdd gnd 0.08fF
C10 xlo/tb2 c4 0.05fF
C11 c4 xlo/gb2 0.05fF
C12 xhi/tb3 c4 0.06fF
C13 c4 xlo/c1 0.73fF
C14 xhi/c3b c4 0.06fF
C15 c4 b4 0.18fF
C16 c4 a4 0.18fF
C17 c4 xlo/xc/c4b 0.11fF
C18 s3 Gnd 0.06fF
C19 s2 Gnd 0.06fF
C20 s1 Gnd -0.05fF
C21 s0 Gnd 0.06fF
C22 cin Gnd 0.09fF
C23 a0 Gnd 0.09fF
C24 b0 Gnd 0.09fF
C25 gnd Gnd 0.36fF
C26 vdd Gnd 8.13fF
C27 b3 Gnd 0.09fF
C28 a3 Gnd 0.09fF
C29 b2 Gnd 0.09fF
C30 a2 Gnd 0.09fF
C31 b1 Gnd 0.09fF
C32 a1 Gnd 0.09fF
C33 s7 Gnd 0.06fF
C34 s6 Gnd 0.06fF
C35 s5 Gnd -0.05fF
C36 s4 Gnd 0.06fF
C37 c4 Gnd 0.42fF
C38 a4 Gnd 0.09fF
C39 b4 Gnd 0.09fF
C40 c8 Gnd 0.09fF
C41 b7 Gnd 0.09fF
C42 a7 Gnd 0.09fF
C43 b6 Gnd 0.09fF
C44 a6 Gnd 0.09fF
C45 b5 Gnd 0.09fF
C46 a5 Gnd 0.09fF
.ends

