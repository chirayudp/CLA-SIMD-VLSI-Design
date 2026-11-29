* Regenerated PEX netlist for cla4 from 03_magic/extracted/cla4.spice (Chirayu D P, 2025102013)
* NGSPICE file created from cla4.ext - technology: scmos


.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 y vdd 0.02fF
C1 a vdd 0.06fF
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
C0 y a_6_44# 0.05fF
C1 a a_6_44# 0.06fF
C2 vdd y 0.05fF
C3 vdd a 0.06fF
C4 b y 0.13fF
C5 vdd c 0.06fF
C6 vdd a_6_44# 0.23fF
C7 b a_6_44# 0.06fF
C8 vdd b 0.06fF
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
C0 b y 0.16fF
C1 vdd b 0.06fF
C2 a y 0.09fF
C3 vdd a 0.06fF
C4 vdd y 0.02fF
C5 gnd y 0.05fF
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
C0 xt/a_17_44# a 0.02fF
C1 vdd tb 0.92fF
C2 a tb 0.06fF
C3 a vdd 0.14fF
C4 p b 0.12fF
C5 a xp/a_6_44# 0.01fF
C6 xt/a_17_44# b 0.01fF
C7 b tb 0.22fF
C8 b vdd 0.11fF
C9 a b 0.12fF
C10 p tb 0.10fF
C11 p vdd 0.18fF
C12 b xp/a_6_44# 0.25fF
C13 p xp/a_6_44# 0.02fF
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
C0 vdd a 0.06fF
C1 vdd b 0.06fF
C2 vdd y 0.09fF
C3 y a 0.06fF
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
C0 vdd b 0.72fF
C1 vdd gb 1.04fF
C2 vdd a 0.46fF
C3 vdd p 0.19fF
C4 tb vdd 1.54fF
C5 b gb 0.47fF
C6 b a 0.53fF
C7 b xt_2/a_17_44# 0.02fF
C8 b p 0.12fF
C9 tb b 0.44fF
C10 gb a 0.26fF
C11 xt_2/a_17_44# a 0.02fF
C12 xt/a_17_44# b 0.02fF
C13 tb a 0.12fF
C14 xp/a_6_44# b 0.21fF
C15 tb p 0.10fF
C16 xt/a_17_44# a 0.02fF
C17 xp/a_6_44# a 0.01fF
C18 xp/a_6_44# p 0.02fF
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
C0 a vdd 0.06fF
C1 a_17_10# gnd 0.37fF
C2 a y 0.13fF
C3 c vdd 0.06fF
C4 c y 0.06fF
C5 a_17_10# y 0.09fF
C6 vdd y 0.11fF
C7 a_17_10# b 0.06fF
C8 vdd b 0.06fF
C9 b y 0.12fF
C10 a a_17_10# 0.06fF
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
C0 vdd c 0.06fF
C1 vdd a 0.13fF
C2 b a_49_10# 0.18fF
C3 b gnd 0.64fF
C4 y c 0.05fF
C5 a_49_10# a 0.22fF
C6 y a 0.11fF
C7 y vdd 0.07fF
C8 b a_49_44# 0.09fF
C9 a_49_44# a 0.09fF
C10 a_49_10# gnd 0.02fF
C11 vdd a_49_44# 0.10fF
C12 b a 0.06fF
C13 b vdd 0.13fF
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
C0 t21 g21 0.06fF
C1 c4b xa4/a_6_44# 0.03fF
C2 c3 c3b 0.29fF
C3 xm_3/a_17_44# a0 0.02fF
C4 xa3/a_6_44# c1 0.12fF
C5 c2 vdd 0.67fF
C6 c2 tb1 0.25fF
C7 t32 g32 0.21fF
C8 tb2 gb1 0.17fF
C9 g21 c3b 0.41fF
C10 c3b c1b 0.11fF
C11 c0 c1b 0.37fF
C12 tb1 vdd 0.58fF
C13 t32 gb2 0.05fF
C14 gb1 g21 0.49fF
C15 gb1 c1b 0.05fF
C16 vdd a0 0.34fF
C17 t32 c4b 0.06fF
C18 vdd t21 0.24fF
C19 t32 xa4/a_6_44# 0.07fF
C20 tb1 t21 0.06fF
C21 xa3_2/a_6_44# t21 0.01fF
C22 gb2 tb2 0.06fF
C23 c2 gb1 0.30fF
C24 xg21/a_33_44# tb2 0.02fF
C25 gb2 g21 0.07fF
C26 a0 xm_2/a_49_44# 0.02fF
C27 a0 xm/a_49_44# 0.02fF
C28 xg21/a_33_44# g21 0.02fF
C29 vdd c3b 1.81fF
C30 vdd c0 2.77fF
C31 c2 g32 0.12fF
C32 c2 xo2/a_33_44# 0.04fF
C33 vdd gb1 1.05fF
C34 xg32/a_33_44# g32 0.02fF
C35 xa3_2/a_6_44# c3b 0.07fF
C36 tb1 gb1 0.14fF
C37 a0 c0 0.40fF
C38 c2 tb3 0.09fF
C39 c2 gb2 0.11fF
C40 t21 c3b 0.08fF
C41 c1 g21 0.25fF
C42 xg32/a_33_44# tb3 0.02fF
C43 c1 c1b 0.27fF
C44 b0 xm_2/a_17_44# 0.02fF
C45 g32 vdd 0.58fF
C46 b0 xm/a_17_44# 0.02fF
C47 tb1 xo2/a_33_44# 0.01fF
C48 xm_2/a_49_44# c0 0.01fF
C49 c2 c4b 0.33fF
C50 xt32/a_17_44# c2 0.01fF
C51 xm/a_49_44# c0 0.01fF
C52 tb3 vdd 0.13fF
C53 c2 xa4/a_6_44# 0.26fF
C54 gb2 vdd 0.59fF
C55 t32 tb2 0.12fF
C56 b0 c1b 0.12fF
C57 vdd c4b 0.19fF
C58 xa3/a_6_44# t21 0.02fF
C59 xm_3/a_49_44# c0 0.01fF
C60 vdd c1 0.70fF
C61 xa3_2/a_6_44# c1 0.29fF
C62 tb2 g21 0.18fF
C63 tb2 c1b 0.11fF
C64 t32 c2 0.37fF
C65 g21 c1b 0.11fF
C66 t21 c1 0.14fF
C67 vdd b0 0.26fF
C68 xa3/a_6_44# c3b 0.07fF
C69 t32 vdd 1.51fF
C70 b0 a0 0.42fF
C71 tb3 g32 0.17fF
C72 c3 vdd 0.45fF
C73 c2 tb2 0.45fF
C74 gb2 g32 0.18fF
C75 c4 c4b 0.01fF
C76 c2 g21 0.28fF
C77 c2 c1b 0.33fF
C78 c1 c3b 0.39fF
C79 a0 xm_2/a_17_44# 0.02fF
C80 b0 xm_2/a_49_44# 0.02fF
C81 g32 c4b 0.05fF
C82 tb3 gb2 0.06fF
C83 a0 xm/a_17_44# 0.01fF
C84 b0 xm/a_49_44# 0.02fF
C85 tb2 vdd 0.34fF
C86 tb1 tb2 0.11fF
C87 vdd g21 2.66fF
C88 vdd c1b 1.66fF
C89 c2 xo2_2/a_33_44# 0.03fF
C90 tb1 g21 0.16fF
C91 tb1 c1b 0.30fF
C92 b0 c0 0.11fF
C93 a0 c1b 0.34fF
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
C104 c2 Gnd 0.62fF
C105 c3b Gnd 0.36fF
C106 g21 Gnd 0.15fF
C107 c1 Gnd 0.68fF
C108 t21 Gnd 0.61fF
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
C0 a_6_44# d 0.06fF
C1 y vdd 0.05fF
C2 a_6_44# y 0.09fF
C3 b y 0.07fF
C4 a vdd 0.06fF
C5 a_6_44# a 0.06fF
C6 a_6_44# vdd 0.09fF
C7 c vdd 0.06fF
C8 a_6_44# c 0.06fF
C9 b vdd 0.06fF
C10 a_6_44# b 0.06fF
C11 y d 0.12fF
C12 vdd d 0.06fF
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

.subckt cla4_pex a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd
Xxpg0 a0 b0 xpg0/tb p0 pb0 vdd gnd xpg0/xp/a_6_44# pg0
Xxpg1 a1 b1 gb1 tb1 p1 pb1 vdd gnd xpg1/xp/a_6_44# pg
Xxpg2 a2 b2 gb2 tb2 p2 pb2 vdd gnd xpg2/xp/a_6_44# pg
Xxpg3 a3 b3 gb3 tb3 p3 pb3 vdd gnd xpg3/xp/a_6_44# pg
Xxc a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd xc/xa3/a_6_44#
+ xc/c4b xc/g32 xc/t32 xc/xa3/c carry4
Xxs0 pb0 c0b p0 c0 s0 vdd gnd xs0/xx/a_6_44# sum
Xxs1 pb1 c1b p1 c1 s1 vdd gnd xs1/xx/a_6_44# sum
Xxs2 pb2 c2b p2 c2 s2 vdd gnd xs2/xx/a_6_44# sum
Xxs3 pb3 c3b p3 c3 s3 vdd gnd xs3/xx/a_6_44# sum
C0 gb1 vdd 0.07fF
C1 tb3 c3b 0.05fF
C2 p2 xpg2/xp/a_6_44# 0.06fF
C3 xc/t32 vdd -0.06fF
C4 tb3 c3 0.05fF
C5 a0 c3b 0.05fF
C6 pb1 vdd 0.65fF
C7 gb3 vdd 0.42fF
C8 s1 c1 0.09fF
C9 c2b xc/c4b 0.05fF
C10 a0 c3 0.05fF
C11 gb2 vdd 0.07fF
C12 xs2/xx/a_6_44# pb2 0.07fF
C13 c2 c2b 1.12fF
C14 p1 b1 0.03fF
C15 c3b p3 0.05fF
C16 p1 c2b 0.11fF
C17 pb3 c3b 0.11fF
C18 tb1 vdd 0.05fF
C19 tb3 c1b 0.05fF
C20 tb2 tb3 0.05fF
C21 c2b gb1 0.68fF
C22 c3 p3 0.05fF
C23 tb3 c0 0.05fF
C24 tb3 xc/g32 0.11fF
C25 pb3 c3 0.11fF
C26 xs2/xx/a_6_44# c2 0.07fF
C27 c1b a0 0.13fF
C28 c2 c1 0.05fF
C29 vdd c3b 0.26fF
C30 c0b xs0/xx/a_6_44# 0.07fF
C31 a0 c0 1.11fF
C32 p1 c1 0.05fF
C33 p1 xpg1/xp/a_6_44# 0.04fF
C34 gb1 c1 0.05fF
C35 c3 vdd 0.52fF
C36 c2b pb1 0.11fF
C37 p2 pb2 0.21fF
C38 gb2 c2b 0.11fF
C39 p0 c0b 0.05fF
C40 tb1 c2b 0.05fF
C41 gb3 c1 0.05fF
C42 c1b vdd 0.26fF
C43 tb2 vdd 0.24fF
C44 p2 c2 0.05fF
C45 xpg0/tb vdd -0.02fF
C46 c0 vdd 0.30fF
C47 gb2 c1 0.05fF
C48 tb3 a0 0.74fF
C49 p0 b0 0.02fF
C50 tb1 c1 0.05fF
C51 pb0 vdd 0.65fF
C52 tb3 p3 0.09fF
C53 xs3/xx/a_6_44# c3b 0.07fF
C54 c3b c1 0.10fF
C55 xs3/xx/a_6_44# c3 0.07fF
C56 xs1/xx/a_6_44# c1 0.07fF
C57 a0 pb3 0.05fF
C58 p2 gb2 0.11fF
C59 c1b c2b 0.05fF
C60 tb2 c2b 0.11fF
C61 b0 c0b 0.05fF
C62 tb3 vdd 0.24fF
C63 pb3 p3 0.21fF
C64 a0 vdd 0.39fF
C65 p1 c2 0.11fF
C66 tb2 c1 0.05fF
C67 c1b c1 0.73fF
C68 c2 gb1 0.05fF
C69 p1 gb1 0.11fF
C70 gb3 c0b 0.05fF
C71 vdd p3 0.45fF
C72 s0 c0b 0.01fF
C73 pb3 vdd 0.65fF
C74 gb2 pb2 0.11fF
C75 c0 xs0/xx/a_6_44# 0.07fF
C76 c2 pb1 0.11fF
C77 gb3 c2 0.05fF
C78 p1 pb1 0.21fF
C79 gb3 b0 0.61fF
C80 gb2 c2 0.11fF
C81 gb1 pb1 0.11fF
C82 gb3 gb1 0.29fF
C83 p1 gb2 0.11fF
C84 p2 tb2 0.41fF
C85 c0b c3b 0.05fF
C86 s2 c2b 0.01fF
C87 tb1 c2 0.51fF
C88 gb2 gb1 0.05fF
C89 p0 c0 0.05fF
C90 xpg0/tb p0 0.09fF
C91 p1 tb1 0.37fF
C92 pb0 xs0/xx/a_6_44# 0.07fF
C93 tb3 c1 0.05fF
C94 s3 c3b 0.01fF
C95 c3 c0b 0.05fF
C96 gb3 xc/t32 0.05fF
C97 tb1 gb1 0.05fF
C98 s3 c3 0.09fF
C99 c1b s1 0.01fF
C100 xc/xa3/a_6_44# c1 0.02fF
C101 gb2 pb1 0.11fF
C102 gb3 gb2 0.05fF
C103 b0 c3b 0.05fF
C104 p0 pb0 0.21fF
C105 p1 xs1/xx/a_6_44# 0.07fF
C106 xs3/xx/a_6_44# p3 0.07fF
C107 tb2 pb2 0.11fF
C108 xs3/xx/a_6_44# pb3 0.07fF
C109 c2b vdd 0.65fF
C110 b3 p3 0.02fF
C111 tb1 pb1 0.11fF
C112 gb3 tb1 0.05fF
C113 b0 c3 1.08fF
C114 c0 c0b 1.09fF
C115 tb1 gb2 0.05fF
C116 c1b c2 0.05fF
C117 gb3 c3b 0.05fF
C118 tb2 c2 0.16fF
C119 vdd c1 0.43fF
C120 p2 b2 0.02fF
C121 p1 c1b 0.12fF
C122 p1 tb2 0.11fF
C123 pb1 xs1/xx/a_6_44# 0.07fF
C124 c1b b0 0.05fF
C125 gb3 c3 0.05fF
C126 c1b gb1 0.05fF
C127 tb2 gb1 0.94fF
C128 vdd xc/xa3/c -0.02fF
C129 b0 c0 0.05fF
C130 xpg0/tb b0 0.02fF
C131 xpg0/xp/a_6_44# p0 0.06fF
C132 xpg3/xp/a_6_44# p3 0.06fF
C133 tb2 xc/t32 0.10fF
C134 tb3 c0b 0.05fF
C135 tb2 pb1 0.11fF
C136 gb3 c1b 0.05fF
C137 tb2 gb3 0.05fF
C138 gb3 c0 0.05fF
C139 gb3 xc/g32 0.12fF
C140 c0 s0 0.09fF
C141 p2 vdd 0.45fF
C142 c1b gb2 0.05fF
C143 a0 c0b 0.05fF
C144 tb2 gb2 1.35fF
C145 p0 vdd 0.31fF
C146 c3 c3b 1.31fF
C147 xs2/xx/a_6_44# c2b 0.07fF
C148 c2b c1 0.05fF
C149 tb3 c2 0.05fF
C150 c1b tb1 0.05fF
C151 tb2 tb1 0.05fF
C152 tb3 b0 0.05fF
C153 tb3 gb1 0.05fF
C154 s2 c2 0.09fF
C155 b0 a0 0.11fF
C156 c1b c3b 0.72fF
C157 c0 c3b 0.05fF
C158 c1b xs1/xx/a_6_44# 0.07fF
C159 tb3 xc/t32 0.05fF
C160 pb2 vdd 0.65fF
C161 xc/xa3/c c1 0.05fF
C162 c1b c3 0.05fF
C163 vdd c0b 0.65fF
C164 c0 c3 0.05fF
C165 tb3 gb3 1.60fF
C166 b0 p3 0.31fF
C167 p2 c2b 0.12fF
C168 b0 pb3 0.11fF
C169 tb3 gb2 0.05fF
C170 gb3 a0 0.05fF
C171 c2 vdd 0.42fF
C172 tb3 tb1 0.35fF
C173 p1 vdd 0.27fF
C174 tb2 c1b 0.05fF
C175 xs2/xx/a_6_44# p2 0.07fF
C176 b0 vdd 0.39fF
C177 c1b c0 0.11fF
C178 s3 Gnd 0.09fF
C179 pb3 Gnd 2.68fF
C180 s2 Gnd 0.09fF
C181 pb2 Gnd 0.12fF
C182 pb1 Gnd 0.32fF
C183 s0 Gnd 0.09fF
C184 c0b Gnd 3.68fF
C185 pb0 Gnd 2.09fF
C186 c0 Gnd 0.53fF
C187 a0 Gnd 0.92fF
C188 b0 Gnd 1.04fF
C189 gb2 Gnd 2.36fF
C190 gb1 Gnd 2.57fF
C191 c2 Gnd 0.12fF
C192 c3b Gnd -1.88fF
C193 c1 Gnd 3.83fF
C194 gnd Gnd -8.81fF
C195 c4 Gnd 0.09fF
C196 vdd Gnd -1.14fF
C197 c3 Gnd 0.24fF
C198 c2b Gnd 2.81fF
C199 c1b Gnd 0.12fF
C200 p3 Gnd 2.40fF
C201 gb3 Gnd 0.44fF
C202 b3 Gnd 0.09fF
C203 a3 Gnd 0.09fF
C204 tb3 Gnd 0.50fF
C205 p2 Gnd 2.20fF
C206 b2 Gnd 0.09fF
C207 a2 Gnd 0.09fF
C208 tb2 Gnd 2.56fF
C209 p1 Gnd 0.12fF
C210 b1 Gnd 0.09fF
C211 a1 Gnd 0.09fF
C212 tb1 Gnd 3.26fF
C213 p0 Gnd 1.81fF
.ends

