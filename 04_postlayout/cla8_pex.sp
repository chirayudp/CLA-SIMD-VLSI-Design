* NGSPICE file created from cla8.ext - technology: scmos

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 a y 0.07fF
C1 vdd y 0.02fF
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
C0 a vdd 0.06fF
C1 y a_6_44# 0.05fF
C2 c y 0.05fF
C3 b a_6_44# 0.06fF
C4 a_6_44# vdd 0.23fF
C5 c vdd 0.06fF
C6 y b 0.13fF
C7 y vdd 0.05fF
C8 b vdd 0.06fF
C9 a a_6_44# 0.06fF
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
C0 b y 0.16fF
C1 y gnd 0.05fF
C2 vdd y 0.02fF
C3 a vdd 0.06fF
C4 b vdd 0.06fF
C5 a y 0.09fF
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
C0 p pb 0.01fF
C1 xp/a_6_44# a 0.01fF
C2 tb xp/a_6_44# 0.01fF
C3 p xp/a_6_44# 0.02fF
C4 tb a 0.06fF
C5 vdd a 0.14fF
C6 tb vdd 0.92fF
C7 p a 0.01fF
C8 tb p 0.10fF
C9 p vdd 0.18fF
C10 xt/a_17_44# b 0.01fF
C11 xp/a_6_44# b 0.25fF
C12 a b 0.12fF
C13 tb b 0.22fF
C14 vdd b 0.11fF
C15 xt/a_17_44# a 0.02fF
C16 p b 0.12fF
C17 gnd Gnd 0.31fF
C18 tb Gnd 0.61fF
C19 b Gnd 0.60fF
C20 a Gnd 0.61fF
C21 vdd Gnd 0.57fF
C22 pb Gnd 0.09fF
C23 p Gnd 0.12fF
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
C0 vdd y 0.09fF
C1 b y 0.13fF
C2 y a 0.06fF
C3 b vdd 0.06fF
C4 vdd a 0.06fF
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
C0 xt/a_17_44# b 0.02fF
C1 xt_2/a_17_44# a 0.02fF
C2 a b 0.53fF
C3 vdd gb 1.04fF
C4 tb a 0.12fF
C5 xt_2/a_17_44# b 0.02fF
C6 a xp/a_6_44# 0.01fF
C7 vdd a 0.46fF
C8 tb b 0.44fF
C9 xp/a_6_44# b 0.21fF
C10 vdd b 0.72fF
C11 p a 0.01fF
C12 tb xp/a_6_44# 0.01fF
C13 p pb 0.01fF
C14 vdd tb 1.54fF
C15 gb a 0.26fF
C16 p b 0.12fF
C17 p tb 0.10fF
C18 xt/a_17_44# a 0.02fF
C19 gb b 0.47fF
C20 p xp/a_6_44# 0.02fF
C21 p vdd 0.19fF
C22 pb Gnd 0.09fF
C23 p Gnd 0.41fF
C24 gnd Gnd 0.33fF
C25 gb Gnd 0.28fF
C26 b Gnd 0.68fF
C27 a Gnd 0.68fF
C28 vdd Gnd 1.14fF
C29 tb Gnd 0.52fF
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
C0 y a 0.13fF
C1 a_17_10# b 0.06fF
C2 vdd y 0.11fF
C3 vdd a 0.06fF
C4 y b 0.12fF
C5 c y 0.06fF
C6 vdd b 0.06fF
C7 a_17_10# y 0.09fF
C8 a_17_10# gnd 0.37fF
C9 vdd c 0.06fF
C10 a_17_10# a 0.06fF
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
C0 y c 0.05fF
C1 a a_49_44# 0.09fF
C2 b a_49_10# 0.18fF
C3 a b 0.06fF
C4 gnd a_49_10# 0.02fF
C5 b c 0.00fF
C6 a vdd 0.13fF
C7 a gnd 0.01fF
C8 vdd c 0.06fF
C9 a_17_10# b 0.01fF
C10 y vdd 0.07fF
C11 b a_49_44# 0.09fF
C12 a_49_44# vdd 0.10fF
C13 a a_49_10# 0.22fF
C14 a c 0.00fF
C15 b vdd 0.13fF
C16 b gnd 0.64fF
C17 a y 0.11fF
C18 a_17_10# a 0.01fF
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
+ xa3/a_6_44# c4b g32 t32 xg32/a_33_44# xm/a_17_44# xt32/a_17_44# g21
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
C0 c2 tb2 0.45fF
C1 xo2/a_33_44# c2 0.04fF
C2 tb1 xo2_2/a_33_44# 0.01fF
C3 gb1 tb2 0.17fF
C4 g21 c2 0.28fF
C5 xm/a_17_44# b0 0.02fF
C6 tb2 xt32/a_17_44# 0.01fF
C7 g21 gb1 0.49fF
C8 tb1 vdd 0.58fF
C9 vdd gb2 0.59fF
C10 g21 t21 0.06fF
C11 gb2 tb3 0.06fF
C12 xa3_2/a_6_44# c3b 0.07fF
C13 xg32/a_33_44# tb3 0.02fF
C14 xa3_2/a_6_44# c1 0.29fF
C15 xa3/a_6_44# t21 0.02fF
C16 c1b xo2_2/a_33_44# 0.01fF
C17 xo2/a_33_44# tb2 0.01fF
C18 c3b vdd 1.81fF
C19 c1 vdd 0.70fF
C20 g21 tb2 0.18fF
C21 c1b vdd 1.66fF
C22 c1b a0 0.34fF
C23 c2 xg21/a_33_44# 0.01fF
C24 vdd t32 1.51fF
C25 gb2 xg32/a_33_44# 0.01fF
C26 g21 xa3/a_6_44# 0.01fF
C27 gb1 xg21/a_33_44# 0.01fF
C28 xm/a_49_44# a0 0.02fF
C29 vdd g32 0.58fF
C30 b0 xm_2/a_49_44# 0.02fF
C31 g32 tb3 0.17fF
C32 b0 vdd 0.26fF
C33 c0b c0 0.01fF
C34 b0 a0 0.42fF
C35 c1b tb1 0.30fF
C36 tb1 xt21/a_17_44# 0.01fF
C37 xo2_2/a_33_44# c2 0.03fF
C38 c2 c2b 0.01fF
C39 c3b c1 0.39fF
C40 xg21/a_33_44# tb2 0.02fF
C41 c0 xm_2/a_49_44# 0.01fF
C42 gb2 t32 0.05fF
C43 c0 vdd 2.77fF
C44 c1b c3b 0.11fF
C45 c2 vdd 0.67fF
C46 c1b c1 0.27fF
C47 xa3_2/a_6_44# t21 0.01fF
C48 c2 tb3 0.09fF
C49 a0 c0 0.40fF
C50 g21 xg21/a_33_44# 0.02fF
C51 xa4/a_6_44# t32 0.07fF
C52 c4b c2b 0.01fF
C53 vdd gb1 1.05fF
C54 gb2 g32 0.18fF
C55 vdd t21 0.24fF
C56 xg32/a_33_44# g32 0.02fF
C57 xa4/a_6_44# g32 0.01fF
C58 xm_3/a_49_44# c0 0.01fF
C59 xo2_2/a_33_44# tb2 0.01fF
C60 vdd c4b 0.19fF
C61 tb3 xt32/a_17_44# 0.01fF
C62 xm_3/a_17_44# a0 0.02fF
C63 a0 xm_2/a_17_44# 0.02fF
C64 vdd tb2 0.34fF
C65 tb1 c2 0.25fF
C66 c2 gb2 0.11fF
C67 xa3_2/a_6_44# g21 0.01fF
C68 c1b b0 0.12fF
C69 c2 xg32/a_33_44# 0.01fF
C70 tb1 gb1 0.14fF
C71 xa4/a_6_44# c2 0.26fF
C72 g21 vdd 2.66fF
C73 g32 t32 0.21fF
C74 tb1 t21 0.06fF
C75 c4b c4 0.01fF
C76 xm/a_49_44# b0 0.02fF
C77 c1b c0 0.37fF
C78 c1b c2 0.33fF
C79 c3b t21 0.08fF
C80 c1 t21 0.14fF
C81 xa4/a_6_44# c4b 0.03fF
C82 tb1 tb2 0.11fF
C83 c1b gb1 0.05fF
C84 xo2/a_33_44# tb1 0.01fF
C85 gb2 tb2 0.06fF
C86 c2 t32 0.37fF
C87 xm/a_49_44# c0 0.01fF
C88 xm/a_17_44# a0 0.01fF
C89 tb1 g21 0.16fF
C90 g21 gb2 0.07fF
C91 c2 g32 0.12fF
C92 vdd c3 0.45fF
C93 b0 c0 0.11fF
C94 c4b t32 0.06fF
C95 c1b tb2 0.11fF
C96 xt21/a_17_44# tb2 0.01fF
C97 c1b xo2/a_33_44# 0.01fF
C98 c3b g21 0.41fF
C99 c1 g21 0.25fF
C100 c3b xa3/a_6_44# 0.07fF
C101 c4b g32 0.05fF
C102 c1 xa3/a_6_44# 0.12fF
C103 c1b g21 0.11fF
C104 tb2 t32 0.12fF
C105 xm_3/a_17_44# b0 0.01fF
C106 b0 xm_2/a_17_44# 0.02fF
C107 c2 gb1 0.30fF
C108 c2 xt32/a_17_44# 0.01fF
C109 c2 c4b 0.33fF
C110 vdd tb3 0.13fF
C111 a0 xm_2/a_49_44# 0.02fF
C112 c3b c3 0.29fF
C113 a0 vdd 0.34fF
C114 c0 Gnd 0.31fF
C115 a0 Gnd -0.16fF
C116 b0 Gnd 0.44fF
C117 g32 Gnd 0.61fF
C118 gb3 Gnd 0.09fF
C119 gb2 Gnd 0.49fF
C120 tb3 Gnd 0.13fF
C121 gb1 Gnd 0.39fF
C122 t32 Gnd 0.35fF
C123 tb2 Gnd 0.60fF
C124 t21 Gnd 0.61fF
C125 c2 Gnd 0.62fF
C126 c3b Gnd 0.36fF
C127 g21 Gnd 0.15fF
C128 c1 Gnd 0.68fF
C129 gnd Gnd 0.32fF
C130 c4 Gnd 0.09fF
C131 c4b Gnd 0.29fF
C132 vdd Gnd 4.14fF
C133 c3 Gnd -0.76fF
C134 c2b Gnd 0.09fF
C135 c0b Gnd 0.09fF
C136 c1b Gnd 0.45fF
C137 tb1 Gnd 0.88fF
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
C1 a_6_44# a 0.06fF
C2 a_6_44# vdd 0.09fF
C3 a vdd 0.06fF
C4 a_6_44# b 0.06fF
C5 y a_6_44# 0.09fF
C6 a_6_44# d 0.06fF
C7 b vdd 0.06fF
C8 y vdd 0.05fF
C9 y b 0.07fF
C10 vdd d 0.06fF
C11 c a_6_44# 0.06fF
C12 y d 0.12fF
C13 gnd Gnd 0.12fF
C14 y Gnd 0.12fF
C15 c Gnd 0.26fF
C16 d Gnd 0.26fF
C17 b Gnd 0.26fF
C18 a Gnd 0.23fF
C19 vdd Gnd 3.31fF
C20 a_6_44# Gnd 0.00fF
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
Xxpg0 a0 b0 xpg0/tb p0 pb0 vdd gnd xpg0/xt/a_17_44# xpg0/xp/a_6_44# pg0
Xxpg1 a1 b1 gb1 tb1 p1 pb1 vdd gnd xpg1/xp/a_6_44# pg
Xxpg2 a2 b2 gb2 tb2 p2 pb2 vdd gnd xpg2/xp/a_6_44# pg
Xxpg3 a3 b3 gb3 tb3 p3 pb3 vdd gnd xpg3/xp/a_6_44# pg
Xxc a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd xc/xa3/a_6_44#
+ xc/c4b xc/g32 xc/t32 xc/xg32/a_33_44# xc/xm/a_17_44# xc/xt32/a_17_44# xc/g21 carry4
Xxs0 pb0 c0b p0 c0 s0 vdd gnd xs0/xx/a_6_44# sum
Xxs1 pb1 c1b p1 c1 s1 vdd gnd xs1/xx/a_6_44# sum
Xxs2 pb2 c2b p2 c2 s2 vdd gnd xs2/xx/a_6_44# sum
Xxs3 pb3 c3b p3 c3 s3 vdd gnd xs3/xx/a_6_44# sum
C0 c2 p2 0.05fF
C1 vdd tb3 0.24fF
C2 c1b p1 0.12fF
C3 c3b tb3 0.05fF
C4 s2 c2b 0.01fF
C5 c2 gb3 0.05fF
C6 xs0/xx/a_6_44# c0 0.07fF
C7 vdd pb1 0.65fF
C8 pb1 c2b 0.11fF
C9 p1 s1 0.01fF
C10 tb1 tb2 0.05fF
C11 p2 pb2 0.21fF
C12 c0b tb3 0.05fF
C13 gb1 c2 0.05fF
C14 c1 tb1 0.05fF
C15 c0 c3 0.05fF
C16 tb2 tb3 0.05fF
C17 c1 tb3 0.05fF
C18 p3 vdd 0.45fF
C19 tb2 pb1 0.11fF
C20 p3 c3b 0.05fF
C21 xc/t32 vdd -0.06fF
C22 pb3 a0 0.05fF
C23 c1b c3 0.05fF
C24 gb1 p1 0.11fF
C25 vdd c2b 0.65fF
C26 vdd c3b 0.26fF
C27 xs2/xx/a_6_44# c2b 0.07fF
C28 xc/t32 tb2 0.10fF
C29 gb2 c1b 0.05fF
C30 c3 b0 1.08fF
C31 c0b vdd 0.65fF
C32 xc/g32 tb3 0.11fF
C33 c0b c3b 0.05fF
C34 vdd tb2 0.24fF
C35 tb2 c2b 0.11fF
C36 gb3 c3 0.05fF
C37 c1 vdd 0.43fF
C38 c1 c2b 0.05fF
C39 gb2 p2 0.11fF
C40 c1 c3b 0.10fF
C41 xpg0/xt/a_17_44# b0 0.00fF
C42 c0 a0 1.11fF
C43 xpg0/tb p0 0.09fF
C44 gb2 gb3 0.05fF
C45 p3 b3 0.02fF
C46 c2 p1 0.11fF
C47 c2 xc/xg32/a_33_44# -0.00fF
C48 c1 tb2 0.05fF
C49 gb2 gb1 0.05fF
C50 xs1/xx/a_6_44# pb1 0.07fF
C51 xs3/xx/a_6_44# c3 0.07fF
C52 c1b a0 0.13fF
C53 p3 pb3 0.21fF
C54 xc/g32 vdd -0.00fF
C55 p3 xpg3/xp/a_6_44# 0.06fF
C56 b0 a0 0.11fF
C57 xs0/xx/a_6_44# pb0 0.07fF
C58 c0 tb3 0.05fF
C59 vdd pb3 0.65fF
C60 gb3 a0 0.05fF
C61 c3b pb3 0.11fF
C62 c1b tb1 0.05fF
C63 gb2 c2 0.11fF
C64 xpg0/tb b0 0.02fF
C65 c1b tb3 0.05fF
C66 b0 xc/xm/a_17_44# 0.00fF
C67 c1 xc/xa3/a_6_44# 0.02fF
C68 vdd p0 0.31fF
C69 gb2 pb2 0.11fF
C70 b0 tb3 0.05fF
C71 c1 xs1/xx/a_6_44# 0.07fF
C72 gb2 p1 0.11fF
C73 tb1 gb3 0.05fF
C74 c0b p0 0.05fF
C75 vdd c0 0.30fF
C76 s2 p2 0.01fF
C77 c3b c0 0.05fF
C78 gb3 tb3 1.60fF
C79 gb1 tb1 0.05fF
C80 gb1 tb3 0.05fF
C81 c0b c0 1.09fF
C82 c1b vdd 0.26fF
C83 c1b c2b 0.05fF
C84 p3 b0 0.31fF
C85 c1b c3b 0.72fF
C86 gb1 pb1 0.11fF
C87 p1 xpg1/xp/a_6_44# 0.04fF
C88 xc/xt32/a_17_44# tb2 0.00fF
C89 xc/t32 gb3 0.05fF
C90 vdd b0 0.39fF
C91 c1b tb2 0.05fF
C92 c3b b0 0.05fF
C93 vdd p2 0.45fF
C94 p2 c2b 0.12fF
C95 c1b c1 0.73fF
C96 c2 tb1 0.51fF
C97 xs2/xx/a_6_44# p2 0.07fF
C98 vdd gb3 0.42fF
C99 c3b gb3 0.05fF
C100 c0b b0 0.05fF
C101 c1 s1 0.09fF
C102 c2 tb3 0.05fF
C103 c2 s2 0.09fF
C104 p3 xs3/xx/a_6_44# 0.07fF
C105 gb1 vdd 0.07fF
C106 gb1 c2b 0.68fF
C107 tb2 p2 0.41fF
C108 c2 pb1 0.11fF
C109 c0b gb3 0.05fF
C110 tb2 gb3 0.05fF
C111 tb1 p1 0.37fF
C112 c1 gb3 0.05fF
C113 c3 a0 0.05fF
C114 xs3/xx/a_6_44# c3b 0.07fF
C115 gb1 tb2 0.94fF
C116 xc/xg32/a_33_44# tb3 0.00fF
C117 gb1 c1 0.05fF
C118 xc/t32 c2 -0.00fF
C119 p1 pb1 0.21fF
C120 xpg0/xt/a_17_44# a0 0.00fF
C121 s3 c3 0.09fF
C122 c2 vdd 0.42fF
C123 c0 p0 0.05fF
C124 c2 c2b 1.12fF
C125 c1b xs1/xx/a_6_44# 0.07fF
C126 c2 xs2/xx/a_6_44# 0.07fF
C127 vdd pb0 0.65fF
C128 xc/g32 gb3 0.12fF
C129 c0b s0 0.01fF
C130 pb3 b0 0.11fF
C131 vdd pb2 0.65fF
C132 c3 tb3 0.05fF
C133 c2 tb2 0.16fF
C134 xs2/xx/a_6_44# pb2 0.07fF
C135 gb2 tb1 0.05fF
C136 vdd p1 0.27fF
C137 p1 c2b 0.11fF
C138 vdd xc/g21 -0.02fF
C139 c2 c1 0.05fF
C140 p2 xpg2/xp/a_6_44# 0.06fF
C141 gb2 tb3 0.05fF
C142 tb2 pb2 0.11fF
C143 c1b c0 0.11fF
C144 b0 p0 0.02fF
C145 gb2 pb1 0.11fF
C146 p3 c3 0.05fF
C147 tb2 p1 0.11fF
C148 b1 p1 0.03fF
C149 c1 p1 0.05fF
C150 c1 xc/g21 0.05fF
C151 xs3/xx/a_6_44# pb3 0.07fF
C152 c0 b0 0.05fF
C153 vdd c3 0.52fF
C154 a0 xc/xm/a_17_44# 0.00fF
C155 c3b c3 1.31fF
C156 c1b s1 0.01fF
C157 c0b xs0/xx/a_6_44# 0.07fF
C158 gb3 c0 0.05fF
C159 a0 tb3 0.74fF
C160 gb2 vdd 0.07fF
C161 c1b b0 0.05fF
C162 gb2 c2b 0.11fF
C163 xc/c4b c2b 0.05fF
C164 c0b c3 0.05fF
C165 c1b gb3 0.05fF
C166 gb2 tb2 1.35fF
C167 c1b gb1 0.05fF
C168 s0 p0 0.01fF
C169 gb2 c1 0.05fF
C170 gb3 b0 0.61fF
C171 b2 p2 0.02fF
C172 tb1 tb3 0.35fF
C173 pb0 p0 0.21fF
C174 p1 xs1/xx/a_6_44# 0.07fF
C175 s0 c0 0.09fF
C176 tb1 pb1 0.11fF
C177 vdd a0 0.39fF
C178 c3b a0 0.05fF
C179 p3 s3 0.01fF
C180 gb1 gb3 0.29fF
C181 c0b a0 0.05fF
C182 c1b c2 0.05fF
C183 pb3 c3 0.11fF
C184 xpg0/tb vdd -0.02fF
C185 p3 tb3 0.09fF
C186 c3b s3 0.01fF
C187 xc/t32 tb3 0.05fF
C188 xpg0/xp/a_6_44# p0 0.06fF
C189 xs0/xx/a_6_44# p0 0.01fF
C190 vdd tb1 0.05fF
C191 tb1 c2b 0.05fF
C192 s3 Gnd 0.09fF
C193 pb3 Gnd 2.68fF
C194 s2 Gnd 0.09fF
C195 c2b Gnd 2.81fF
C196 pb2 Gnd 0.12fF
C197 s1 Gnd 0.01fF
C198 pb1 Gnd 0.32fF
C199 s0 Gnd 0.09fF
C200 c0b Gnd 3.68fF
C201 pb0 Gnd 2.09fF
C202 c0 Gnd 0.53fF
C203 a0 Gnd 0.92fF
C204 b0 Gnd 1.04fF
C205 gb1 Gnd 2.57fF
C206 c2 Gnd 0.12fF
C207 c3b Gnd -1.88fF
C208 c1 Gnd 3.83fF
C209 gnd Gnd -8.81fF
C210 c4 Gnd 0.09fF
C211 vdd Gnd -1.14fF
C212 c3 Gnd 0.24fF
C213 c1b Gnd 0.12fF
C214 p3 Gnd 2.40fF
C215 gb3 Gnd 0.44fF
C216 b3 Gnd 0.09fF
C217 a3 Gnd 0.09fF
C218 tb3 Gnd 0.50fF
C219 p2 Gnd 2.20fF
C220 gb2 Gnd 2.36fF
C221 b2 Gnd 0.09fF
C222 a2 Gnd 0.09fF
C223 tb2 Gnd 2.56fF
C224 p1 Gnd 0.12fF
C225 b1 Gnd 0.09fF
C226 a1 Gnd 0.09fF
C227 tb1 Gnd 3.26fF
C228 p0 Gnd 1.81fF
.ends

.subckt cla8_pex a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0 s1 s2 s3 s4 s5
+ s6 s7 c4 c8 vdd gnd
Xxhi a4 a5 a6 a7 b4 b5 b6 b7 c4 s4 s5 s6 s7 c8 vdd gnd xhi/c1b xhi/c3b xhi/c2b xhi/tb1
+ xhi/tb2 xhi/gb1 xhi/tb3 xhi/c1 xhi/gb2 xhi/c2 xhi/gb3 xhi/c3 xhi/xc/c4b cla4
Xxlo a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 c4 vdd gnd xlo/c1b xlo/c3b xlo/c2b xlo/tb1
+ xlo/tb2 xlo/gb1 xlo/tb3 xlo/c1 xlo/gb2 xlo/c2 xlo/gb3 xlo/c3 xlo/xc/c4b cla4
C0 xhi/c3b c4 0.06fF
C1 gnd vdd 0.08fF
C2 c4 xlo/gb1 0.05fF
C3 xhi/gb3 c4 0.06fF
C4 xlo/c1b c4 0.05fF
C5 c4 xlo/c2b 0.05fF
C6 c4 vdd 0.40fF
C7 xlo/c2 c4 0.05fF
C8 xlo/tb2 c4 0.05fF
C9 c4 xlo/tb1 0.05fF
C10 c4 xhi/c3 0.06fF
C11 c4 xhi/c1b 0.49fF
C12 xlo/c2 vdd 0.00fF
C13 c4 a4 0.18fF
C14 c4 b4 0.18fF
C15 xhi/tb3 c4 0.06fF
C16 c4 xlo/gb2 0.05fF
C17 c4 xlo/xc/c4b 0.11fF
C18 xlo/c1 c4 0.73fF
C19 gnd c4 0.01fF
C20 s3 Gnd 0.06fF
C21 s2 Gnd 0.06fF
C22 s1 Gnd -0.05fF
C23 s0 Gnd 0.06fF
C24 cin Gnd 0.09fF
C25 a0 Gnd 0.09fF
C26 b0 Gnd 0.09fF
C27 gnd Gnd 0.36fF
C28 vdd Gnd 8.13fF
C29 b3 Gnd 0.09fF
C30 a3 Gnd 0.09fF
C31 b2 Gnd 0.09fF
C32 a2 Gnd 0.09fF
C33 b1 Gnd 0.09fF
C34 a1 Gnd 0.09fF
C35 s7 Gnd 0.06fF
C36 s6 Gnd 0.06fF
C37 s5 Gnd -0.05fF
C38 s4 Gnd 0.06fF
C39 c4 Gnd 0.42fF
C40 a4 Gnd 0.09fF
C41 b4 Gnd 0.09fF
C42 c8 Gnd 0.09fF
C43 b7 Gnd 0.09fF
C44 a7 Gnd 0.09fF
C45 b6 Gnd 0.09fF
C46 a6 Gnd 0.09fF
C47 b5 Gnd 0.09fF
C48 a5 Gnd 0.09fF
.ends

