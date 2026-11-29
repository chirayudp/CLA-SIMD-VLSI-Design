* Regenerated PEX netlist for simd8 from 03_magic/extracted/simd8.spice (Chirayu D P, 2025102013)
* NGSPICE file created from simd8.ext - technology: scmos


.subckt nand2 vdd gnd a b y
M1000 a_17_10# a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=0.729p ps=3.42u
M1001 y b vdd vdd CMOSP w=0.9u l=0.18u
+  ad=1.458p pd=6.84u as=1.134p ps=4.32u
M1002 vdd a y vdd CMOSP w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1003 y b a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0p ps=0u
C0 y a 0.06fF
C1 b y 0.13fF
C2 vdd a 0.06fF
C3 b vdd 0.06fF
C4 y vdd 0.09fF
C5 gnd Gnd 0.06fF
C6 y Gnd 0.14fF
C7 b Gnd 0.26fF
C8 a Gnd 0.23fF
C9 vdd Gnd 1.99fF
.ends

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 vdd a 0.06fF
C1 y vdd 0.02fF
C2 y a 0.07fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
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

.subckt cgate c4 mode cin1 vdd gnd nb mb
Xxn vdd gnd c4 mb nb nand2
Xxim vdd gnd mode mb inv_5_10
Xxio vdd gnd nb cin1 inv_10_20
C0 nb vdd 0.34fF
C1 nb mb 0.12fF
C2 mb vdd 0.23fF
C3 nb cin1 0.01fF
C4 mb mode 0.01fF
C5 cin1 Gnd -0.02fF
C6 nb Gnd 0.43fF
C7 gnd Gnd 0.34fF
C8 mb Gnd 0.54fF
C9 mode Gnd 0.09fF
C10 vdd Gnd 0.45fF
C11 c4 Gnd 0.09fF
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
C0 y b 0.13fF
C1 vdd a_6_44# 0.23fF
C2 c y 0.05fF
C3 vdd b 0.06fF
C4 a_6_44# b 0.06fF
C5 vdd c 0.06fF
C6 vdd a 0.06fF
C7 vdd y 0.05fF
C8 a_6_44# a 0.06fF
C9 a_6_44# y 0.05fF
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
C0 vdd b 0.06fF
C1 y vdd 0.02fF
C2 gnd y 0.05fF
C3 y a 0.09fF
C4 y b 0.16fF
C5 vdd a 0.06fF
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
C0 p tb 0.10fF
C1 b vdd 0.11fF
C2 b a 0.12fF
C3 xt/a_17_44# a 0.02fF
C4 vdd a 0.14fF
C5 b p 0.12fF
C6 b xp/a_6_44# 0.25fF
C7 vdd p 0.18fF
C8 b tb 0.22fF
C9 a xp/a_6_44# 0.01fF
C10 vdd tb 0.92fF
C11 a tb 0.06fF
C12 xp/a_6_44# p 0.02fF
C13 b xt/a_17_44# 0.01fF
C14 gnd Gnd 0.31fF
C15 tb Gnd 0.61fF
C16 b Gnd 0.60fF
C17 a Gnd 0.61fF
C18 vdd Gnd 0.57fF
C19 pb Gnd 0.09fF
C20 p Gnd 0.12fF
.ends

.subckt pg a b gb tb p pb vdd gnd xp/a_6_44#
Xxt_2 vdd gnd a b tb xt_2/a_17_44# nor2
Xxg_2 vdd gnd a b gb nand2
Xxg vdd gnd a b gb nand2
Xxi vdd gnd p pb inv_5_10
Xxp vdd gnd a b tb p xp/a_6_44# aoi21
Xxt vdd gnd a b tb xt/a_17_44# nor2
C0 b xp/a_6_44# 0.21fF
C1 a xt_2/a_17_44# 0.02fF
C2 tb a 0.12fF
C3 b xt/a_17_44# 0.02fF
C4 p xp/a_6_44# 0.02fF
C5 b a 0.53fF
C6 b xt_2/a_17_44# 0.02fF
C7 b tb 0.44fF
C8 vdd a 0.46fF
C9 gb a 0.26fF
C10 vdd tb 1.54fF
C11 p tb 0.10fF
C12 b vdd 0.72fF
C13 p b 0.12fF
C14 b gb 0.47fF
C15 xp/a_6_44# a 0.01fF
C16 p vdd 0.19fF
C17 a xt/a_17_44# 0.02fF
C18 gb vdd 1.04fF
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
C0 a_17_10# gnd 0.37fF
C1 a_17_10# b 0.06fF
C2 c y 0.06fF
C3 b y 0.12fF
C4 a_17_10# a 0.06fF
C5 y a 0.13fF
C6 vdd c 0.06fF
C7 vdd b 0.06fF
C8 vdd a 0.06fF
C9 a_17_10# y 0.09fF
C10 vdd y 0.11fF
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
C0 a_49_10# a 0.22fF
C1 a_49_44# vdd 0.10fF
C2 vdd b 0.13fF
C3 a_49_10# gnd 0.02fF
C4 y a 0.11fF
C5 vdd a 0.13fF
C6 a_49_44# b 0.09fF
C7 a_49_44# a 0.09fF
C8 b a 0.06fF
C9 vdd y 0.07fF
C10 c y 0.05fF
C11 b gnd 0.64fF
C12 vdd c 0.06fF
C13 a_49_10# b 0.18fF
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
C0 xm_3/a_49_44# c0 0.01fF
C1 c2 xo2/a_33_44# 0.04fF
C2 xa3/a_6_44# t21 0.02fF
C3 c3 vdd 0.45fF
C4 tb3 xg32/a_33_44# 0.02fF
C5 c0 a0 0.40fF
C6 b0 xm/a_17_44# 0.02fF
C7 xm/a_49_44# b0 0.02fF
C8 t32 gb2 0.05fF
C9 xm_2/a_49_44# a0 0.02fF
C10 c2 xt32/a_17_44# 0.01fF
C11 xa3_2/a_6_44# c1 0.29fF
C12 xm_2/a_49_44# c0 0.01fF
C13 xm_3/a_17_44# a0 0.02fF
C14 xa4/a_6_44# t32 0.07fF
C15 c2 gb2 0.11fF
C16 tb3 gb2 0.06fF
C17 c4b xa4/a_6_44# 0.03fF
C18 a0 vdd 0.34fF
C19 g21 gb2 0.07fF
C20 c1b c1 0.27fF
C21 tb1 c1b 0.30fF
C22 c2 xa4/a_6_44# 0.26fF
C23 tb2 vdd 0.34fF
C24 c0 vdd 2.77fF
C25 c4b t32 0.06fF
C26 c1 c3b 0.39fF
C27 xa3_2/a_6_44# c3b 0.07fF
C28 tb1 gb1 0.14fF
C29 c2 tb1 0.25fF
C30 g21 c1 0.25fF
C31 g32 vdd 0.58fF
C32 c1b gb1 0.05fF
C33 c2 t32 0.37fF
C34 c2 c1b 0.33fF
C35 c1b c3b 0.11fF
C36 tb1 g21 0.16fF
C37 c1b b0 0.12fF
C38 xo2_2/a_33_44# c2 0.03fF
C39 c4b c2 0.33fF
C40 c1b g21 0.11fF
C41 xa3/a_6_44# c1 0.12fF
C42 c2 gb1 0.30fF
C43 c2 tb3 0.09fF
C44 g21 gb1 0.49fF
C45 c2 g21 0.28fF
C46 t21 vdd 0.24fF
C47 g21 c3b 0.41fF
C48 xm/a_17_44# a0 0.01fF
C49 xm/a_49_44# a0 0.02fF
C50 xg32/a_33_44# g32 0.02fF
C51 xa3/a_6_44# c3b 0.07fF
C52 c3 c3b 0.29fF
C53 xm/a_49_44# c0 0.01fF
C54 b0 xm_2/a_17_44# 0.02fF
C55 tb2 gb2 0.06fF
C56 xg21/a_33_44# g21 0.02fF
C57 c4b c4 0.01fF
C58 g32 gb2 0.18fF
C59 c1b a0 0.34fF
C60 tb2 tb1 0.11fF
C61 tb2 t32 0.12fF
C62 tb2 c1b 0.11fF
C63 c1b c0 0.37fF
C64 b0 a0 0.42fF
C65 gb2 vdd 0.59fF
C66 tb2 gb1 0.17fF
C67 tb2 c2 0.45fF
C68 t32 g32 0.21fF
C69 b0 c0 0.11fF
C70 c4b g32 0.05fF
C71 tb2 g21 0.18fF
C72 c2 g32 0.12fF
C73 t21 c1 0.14fF
C74 xa3_2/a_6_44# t21 0.01fF
C75 tb3 g32 0.17fF
C76 c1 vdd 0.70fF
C77 tb1 t21 0.06fF
C78 tb1 vdd 0.58fF
C79 xm_2/a_17_44# a0 0.02fF
C80 t32 vdd 1.51fF
C81 c1b vdd 1.66fF
C82 xm_2/a_49_44# b0 0.02fF
C83 c4b vdd 0.19fF
C84 tb1 xo2/a_33_44# 0.01fF
C85 gb1 vdd 1.05fF
C86 t21 c3b 0.08fF
C87 c2 vdd 0.67fF
C88 c3b vdd 1.81fF
C89 tb3 vdd 0.13fF
C90 b0 vdd 0.26fF
C91 g21 t21 0.06fF
C92 g21 vdd 2.66fF
C93 tb2 xg21/a_33_44# 0.02fF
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
C0 d y 0.12fF
C1 c vdd 0.06fF
C2 a_6_44# c 0.06fF
C3 b vdd 0.06fF
C4 a_6_44# vdd 0.09fF
C5 a_6_44# b 0.06fF
C6 vdd a 0.06fF
C7 a_6_44# a 0.06fF
C8 vdd d 0.06fF
C9 a_6_44# d 0.06fF
C10 vdd y 0.05fF
C11 b y 0.07fF
C12 a_6_44# y 0.09fF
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
C0 a0 pb3 0.05fF
C1 c2 vdd 0.42fF
C2 gb3 xc/g32 0.12fF
C3 vdd tb1 0.05fF
C4 c2 p2 0.05fF
C5 gb3 c3 0.05fF
C6 c0 p0 0.05fF
C7 xs1/xx/a_6_44# c1 0.07fF
C8 gb2 pb1 0.11fF
C9 c2 c1 0.05fF
C10 tb2 c2 0.16fF
C11 b0 tb3 0.05fF
C12 c1 tb1 0.05fF
C13 tb2 tb1 0.05fF
C14 vdd tb3 0.24fF
C15 c1 xc/xa3/a_6_44# 0.02fF
C16 c1b c2b 0.05fF
C17 b3 p3 0.02fF
C18 vdd xc/g21 -0.02fF
C19 b1 p1 0.03fF
C20 s1 c1b 0.01fF
C21 b0 c0 0.05fF
C22 c1b gb1 0.05fF
C23 c2 gb3 0.05fF
C24 vdd pb2 0.65fF
C25 p2 b2 0.02fF
C26 vdd c0 0.30fF
C27 b0 a0 0.11fF
C28 gb3 tb1 0.05fF
C29 c1 tb3 0.05fF
C30 p2 pb2 0.21fF
C31 vdd p1 0.27fF
C32 a0 vdd 0.39fF
C33 tb2 tb3 0.05fF
C34 gb1 c2b 0.68fF
C35 c1 xc/g21 0.05fF
C36 xs2/xx/a_6_44# p2 0.07fF
C37 c3b c1b 0.72fF
C38 xs0/xx/a_6_44# c0b 0.07fF
C39 xc/g32 tb3 0.11fF
C40 tb2 pb2 0.11fF
C41 tb3 c3 0.05fF
C42 c1 p1 0.05fF
C43 c3b c0b 0.05fF
C44 pb1 c2b 0.11fF
C45 gb3 tb3 1.60fF
C46 tb2 p1 0.11fF
C47 gb1 pb1 0.11fF
C48 c2 tb1 0.51fF
C49 c3b p3 0.05fF
C50 xs3/xx/a_6_44# p3 0.07fF
C51 vdd gb2 0.07fF
C52 c0 c3 0.05fF
C53 gb3 c0 0.05fF
C54 gb2 p2 0.11fF
C55 c2 s2 0.09fF
C56 a0 c3 0.05fF
C57 a0 gb3 0.05fF
C58 pb3 p3 0.21fF
C59 xpg3/xp/a_6_44# p3 0.06fF
C60 p0 c0b 0.05fF
C61 c1 gb2 0.05fF
C62 xs3/xx/a_6_44# c3b 0.07fF
C63 c2 tb3 0.05fF
C64 tb2 gb2 1.35fF
C65 tb1 tb3 0.35fF
C66 pb3 c3b 0.11fF
C67 xs3/xx/a_6_44# pb3 0.07fF
C68 xs1/xx/a_6_44# p1 0.07fF
C69 b0 c1b 0.05fF
C70 xpg0/tb p0 0.09fF
C71 gb3 gb2 0.05fF
C72 c2 p1 0.11fF
C73 vdd c1b 0.26fF
C74 xs2/xx/a_6_44# c2 0.07fF
C75 b0 c0b 0.05fF
C76 tb1 p1 0.37fF
C77 vdd c0b 0.65fF
C78 xc/t32 vdd -0.06fF
C79 vdd c2b 0.65fF
C80 b0 p3 0.31fF
C81 c1 c1b 0.73fF
C82 vdd p3 0.45fF
C83 vdd gb1 0.07fF
C84 p2 c2b 0.12fF
C85 tb3 c0 0.05fF
C86 tb2 c1b 0.05fF
C87 b0 xpg0/tb 0.02fF
C88 p1 xpg1/xp/a_6_44# 0.04fF
C89 a0 tb3 0.74fF
C90 xpg0/tb vdd -0.02fF
C91 c2 gb2 0.11fF
C92 c1 c2b 0.05fF
C93 b0 c3b 0.05fF
C94 tb2 xc/t32 0.10fF
C95 tb1 gb2 0.05fF
C96 vdd pb1 0.65fF
C97 tb2 c2b 0.11fF
C98 c1 s1 0.09fF
C99 c1b c3 0.05fF
C100 c1 gb1 0.05fF
C101 vdd c3b 0.26fF
C102 gb3 c1b 0.05fF
C103 xs2/xx/a_6_44# pb2 0.07fF
C104 tb2 gb1 0.94fF
C105 a0 c0 1.11fF
C106 b0 pb3 0.11fF
C107 c0b c3 0.05fF
C108 gb3 c0b 0.05fF
C109 vdd pb3 0.65fF
C110 xc/t32 gb3 0.05fF
C111 gb2 tb3 0.05fF
C112 tb2 pb1 0.11fF
C113 p3 c3 0.05fF
C114 s3 c3b 0.01fF
C115 c1 c3b 0.10fF
C116 gb3 gb1 0.29fF
C117 b0 p0 0.02fF
C118 xs1/xx/a_6_44# c1b 0.07fF
C119 vdd p0 0.31fF
C120 gb2 pb2 0.11fF
C121 c2 c1b 0.05fF
C122 xs0/xx/a_6_44# pb0 0.07fF
C123 gb2 p1 0.11fF
C124 tb1 c1b 0.05fF
C125 c3b c3 1.31fF
C126 xs3/xx/a_6_44# c3 0.07fF
C127 gb3 c3b 0.05fF
C128 s0 c0 0.09fF
C129 c2 c2b 1.12fF
C130 pb3 c3 0.11fF
C131 tb1 c2b 0.05fF
C132 c2 gb1 0.05fF
C133 b0 vdd 0.39fF
C134 tb1 gb1 0.05fF
C135 xs1/xx/a_6_44# pb1 0.07fF
C136 c1b tb3 0.05fF
C137 s2 c2b 0.01fF
C138 c2 pb1 0.11fF
C139 tb3 c0b 0.05fF
C140 vdd p2 0.45fF
C141 pb0 p0 0.21fF
C142 xc/t32 tb3 0.05fF
C143 tb1 pb1 0.11fF
C144 c1b c0 0.11fF
C145 tb3 p3 0.09fF
C146 tb3 gb1 0.05fF
C147 c1b p1 0.12fF
C148 xpg2/xp/a_6_44# p2 0.06fF
C149 c1 vdd 0.43fF
C150 a0 c1b 0.13fF
C151 c0 c0b 1.09fF
C152 tb2 vdd 0.24fF
C153 a0 c0b 0.05fF
C154 tb2 p2 0.41fF
C155 p1 c2b 0.11fF
C156 b0 c3 1.08fF
C157 xs2/xx/a_6_44# c2b 0.07fF
C158 b0 gb3 0.61fF
C159 c3b tb3 0.05fF
C160 p1 gb1 0.11fF
C161 vdd c3 0.52fF
C162 vdd gb3 0.42fF
C163 tb2 c1 0.05fF
C164 vdd pb0 0.65fF
C165 xs0/xx/a_6_44# c0 0.07fF
C166 c1b gb2 0.05fF
C167 c3b c0 0.05fF
C168 xc/c4b c2b 0.05fF
C169 p1 pb1 0.21fF
C170 s3 c3 0.09fF
C171 a0 c3b 0.05fF
C172 xpg0/xp/a_6_44# p0 0.06fF
C173 c1 gb3 0.05fF
C174 gb2 c2b 0.11fF
C175 tb2 gb3 0.05fF
C176 gb2 gb1 0.05fF
C177 s0 c0b 0.01fF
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

.subckt simd8_pex a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode s0 s1 s2 s3
+ s4 s5 s6 s7 c4 c8 vdd gnd
Xxg c4 mode cin1 vdd gnd xg/nb xg/mb cgate
Xxhi a4 a5 a6 a7 b4 b5 b6 b7 cin1 s4 s5 s6 s7 c8 vdd gnd xhi/c1b xhi/c3b xhi/c2b xhi/tb1
+ xhi/tb2 xhi/gb1 xhi/tb3 xhi/c1 xhi/gb2 xhi/c2 xhi/gb3 xhi/c3 xhi/xc/c4b cla4
Xxlo a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 c4 vdd gnd xlo/c1b xlo/c3b xlo/c2b xlo/tb1
+ xlo/tb2 xlo/gb1 xlo/tb3 xlo/c1 xlo/gb2 xlo/c2 xlo/gb3 xlo/c3 xlo/xc/c4b cla4
C0 vdd c4 0.83fF
C1 xhi/c3 cin1 0.06fF
C2 c4 xlo/c2 0.05fF
C3 xg/nb cin1 0.07fF
C4 b4 cin1 0.18fF
C5 xhi/tb3 cin1 0.06fF
C6 xhi/c1b cin1 0.45fF
C7 xhi/gb3 cin1 0.06fF
C8 xlo/c1b c4 0.05fF
C9 c4 xlo/gb2 0.05fF
C10 vdd gnd 0.16fF
C11 xlo/xc/c4b c4 0.11fF
C12 c4 xlo/tb2 0.05fF
C13 vdd cin1 2.76fF
C14 xg/nb c4 0.08fF
C15 c4 gnd 0.02fF
C16 c4 xg/mb 0.11fF
C17 c4 xlo/tb1 0.05fF
C18 xlo/gb1 c4 0.05fF
C19 c4 xlo/c2b 0.05fF
C20 a4 cin1 0.18fF
C21 xhi/c3b cin1 0.06fF
C22 c4 xlo/c1 0.58fF
C23 s3 Gnd 0.06fF
C24 s2 Gnd 0.06fF
C25 s1 Gnd -0.05fF
C26 s0 Gnd 0.06fF
C27 cin Gnd 0.09fF
C28 a0 Gnd 0.09fF
C29 b0 Gnd 0.09fF
C30 gnd Gnd 0.36fF
C31 c4 Gnd 0.42fF
C32 vdd Gnd 108.01fF
C33 b3 Gnd 0.09fF
C34 a3 Gnd 0.09fF
C35 b2 Gnd 0.09fF
C36 a2 Gnd 0.09fF
C37 b1 Gnd 0.09fF
C38 a1 Gnd 0.09fF
C39 s7 Gnd 0.06fF
C40 s6 Gnd 0.06fF
C41 s5 Gnd -0.05fF
C42 s4 Gnd 0.06fF
C43 cin1 Gnd 0.19fF
C44 a4 Gnd 0.09fF
C45 b4 Gnd 0.09fF
C46 c8 Gnd 0.09fF
C47 b7 Gnd 0.09fF
C48 a7 Gnd 0.09fF
C49 b6 Gnd 0.09fF
C50 a6 Gnd 0.09fF
C51 b5 Gnd 0.09fF
C52 a5 Gnd 0.09fF
C53 mode Gnd 0.09fF
.ends

