* NGSPICE file created from cla4.ext - technology: scmos

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 y a 0.07fF
C1 y vdd 0.02fF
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
C0 vdd a 0.06fF
C1 vdd b 0.06fF
C2 a_6_44# y 0.05fF
C3 a a_6_44# 0.06fF
C4 a_6_44# b 0.06fF
C5 b y 0.13fF
C6 vdd c 0.06fF
C7 vdd a_6_44# 0.23fF
C8 vdd y 0.05fF
C9 c y 0.05fF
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
C0 vdd a 0.06fF
C1 y b 0.16fF
C2 y vdd 0.02fF
C3 vdd b 0.06fF
C4 y gnd 0.05fF
C5 y a 0.09fF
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
C0 p vdd 0.18fF
C1 xp/a_6_44# a 0.01fF
C2 xp/a_6_44# b 0.25fF
C3 p xp/a_6_44# 0.02fF
C4 xt/a_17_44# a 0.02fF
C5 tb a 0.06fF
C6 xt/a_17_44# b 0.01fF
C7 tb b 0.22fF
C8 p pb 0.01fF
C9 p tb 0.10fF
C10 vdd tb 0.92fF
C11 a b 0.12fF
C12 p a 0.01fF
C13 vdd a 0.14fF
C14 xp/a_6_44# tb 0.01fF
C15 p b 0.12fF
C16 vdd b 0.11fF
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
C0 a y 0.06fF
C1 b vdd 0.06fF
C2 y b 0.13fF
C3 a vdd 0.06fF
C4 y vdd 0.09fF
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
C0 xp/a_6_44# a 0.01fF
C1 gb vdd 1.04fF
C2 gb b 0.47fF
C3 xp/a_6_44# b 0.21fF
C4 tb p 0.10fF
C5 tb a 0.12fF
C6 p pb 0.01fF
C7 a xt_2/a_17_44# 0.02fF
C8 tb vdd 1.54fF
C9 tb b 0.44fF
C10 xt_2/a_17_44# b 0.02fF
C11 a xt/a_17_44# 0.02fF
C12 xt/a_17_44# b 0.02fF
C13 a p 0.01fF
C14 vdd p 0.19fF
C15 p b 0.12fF
C16 a vdd 0.46fF
C17 a b 0.53fF
C18 vdd b 0.72fF
C19 xp/a_6_44# tb 0.01fF
C20 xp/a_6_44# p 0.02fF
C21 a gb 0.26fF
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
C0 y c 0.06fF
C1 y a_17_10# 0.09fF
C2 vdd c 0.06fF
C3 a_17_10# a 0.06fF
C4 gnd a_17_10# 0.37fF
C5 y a 0.13fF
C6 b a_17_10# 0.06fF
C7 b y 0.12fF
C8 y vdd 0.11fF
C9 vdd a 0.06fF
C10 b vdd 0.06fF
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
C0 b a_49_44# 0.09fF
C1 b gnd 0.64fF
C2 a vdd 0.13fF
C3 c a 0.00fF
C4 a_49_10# b 0.18fF
C5 c vdd 0.06fF
C6 b a_17_10# 0.01fF
C7 a a_49_44# 0.09fF
C8 y a 0.11fF
C9 gnd a 0.01fF
C10 a_49_44# vdd 0.10fF
C11 a_49_10# a 0.22fF
C12 y vdd 0.07fF
C13 c y 0.05fF
C14 a_17_10# a 0.01fF
C15 b a 0.06fF
C16 b vdd 0.13fF
C17 b c 0.00fF
C18 a_49_10# gnd 0.02fF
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
C0 b0 c0 0.11fF
C1 c4b c2b 0.01fF
C2 c4b c2 0.33fF
C3 g32 xa4/a_6_44# 0.01fF
C4 c1b c0 0.37fF
C5 t32 c4b 0.06fF
C6 tb2 vdd 0.34fF
C7 xt32/a_17_44# tb2 0.01fF
C8 gb2 tb3 0.06fF
C9 c2 g21 0.28fF
C10 c1b c2 0.33fF
C11 tb1 g21 0.16fF
C12 tb1 c1b 0.30fF
C13 xg32/a_33_44# c2 0.01fF
C14 a0 xm_2/a_49_44# 0.02fF
C15 a0 vdd 0.34fF
C16 tb1 t21 0.06fF
C17 gb1 vdd 1.05fF
C18 xa3/a_6_44# g21 0.01fF
C19 tb3 vdd 0.13fF
C20 xt32/a_17_44# tb3 0.01fF
C21 tb2 xo2_2/a_33_44# 0.01fF
C22 gb2 vdd 0.59fF
C23 c3b vdd 1.81fF
C24 b0 c1b 0.12fF
C25 xa3/a_6_44# t21 0.02fF
C26 b0 xm_3/a_17_44# 0.01fF
C27 c3b c1 0.39fF
C28 c1b g21 0.11fF
C29 c2 xa4/a_6_44# 0.26fF
C30 tb3 g32 0.17fF
C31 g21 xa3_2/a_6_44# 0.01fF
C32 gb2 g32 0.18fF
C33 t32 xa4/a_6_44# 0.07fF
C34 t21 g21 0.06fF
C35 xm/a_49_44# a0 0.02fF
C36 vdd c1 0.70fF
C37 t21 xa3_2/a_6_44# 0.01fF
C38 tb2 xt21/a_17_44# 0.01fF
C39 c4b xa4/a_6_44# 0.03fF
C40 xo2/a_33_44# c2 0.04fF
C41 vdd g32 0.58fF
C42 tb1 xo2/a_33_44# 0.01fF
C43 tb2 c2 0.45fF
C44 xg21/a_33_44# c2 0.01fF
C45 tb1 tb2 0.11fF
C46 a0 c0 0.40fF
C47 t32 tb2 0.12fF
C48 xm/a_17_44# b0 0.02fF
C49 b0 xm_2/a_17_44# 0.02fF
C50 gb1 c2 0.30fF
C51 tb3 c2 0.09fF
C52 gb1 tb1 0.14fF
C53 c0 xm_3/a_49_44# 0.01fF
C54 gb2 c2 0.11fF
C55 c1b xo2/a_33_44# 0.01fF
C56 gb2 t32 0.05fF
C57 tb2 g21 0.18fF
C58 c1b tb2 0.11fF
C59 c0 xm_2/a_49_44# 0.01fF
C60 c0 vdd 2.77fF
C61 xg21/a_33_44# g21 0.02fF
C62 b0 a0 0.42fF
C63 c0b c0 0.01fF
C64 c3b xa3/a_6_44# 0.07fF
C65 vdd c2 0.67fF
C66 xt32/a_17_44# c2 0.01fF
C67 c1b a0 0.34fF
C68 tb1 vdd 0.58fF
C69 c4b c4 0.01fF
C70 t32 vdd 1.51fF
C71 gb1 g21 0.49fF
C72 gb1 c1b 0.05fF
C73 a0 xm_3/a_17_44# 0.02fF
C74 xg32/a_33_44# tb3 0.02fF
C75 gb2 g21 0.07fF
C76 c3b g21 0.41fF
C77 c1b c3b 0.11fF
C78 gb2 xg32/a_33_44# 0.01fF
C79 vdd c4b 0.19fF
C80 g32 c2 0.12fF
C81 b0 xm_2/a_49_44# 0.02fF
C82 c3b xa3_2/a_6_44# 0.07fF
C83 b0 vdd 0.26fF
C84 xo2_2/a_33_44# c2 0.03fF
C85 c3b t21 0.08fF
C86 xa3/a_6_44# c1 0.12fF
C87 t32 g32 0.21fF
C88 tb1 xo2_2/a_33_44# 0.01fF
C89 xm/a_49_44# c0 0.01fF
C90 vdd g21 2.66fF
C91 c1b vdd 1.66fF
C92 vdd t21 0.24fF
C93 c3b c3 0.29fF
C94 c4b g32 0.05fF
C95 c1 g21 0.25fF
C96 c1b c1 0.27fF
C97 tb2 xo2/a_33_44# 0.01fF
C98 c1 xa3_2/a_6_44# 0.29fF
C99 tb2 xg21/a_33_44# 0.02fF
C100 t21 c1 0.14fF
C101 c1b xo2_2/a_33_44# 0.01fF
C102 xg32/a_33_44# g32 0.02fF
C103 c3 vdd 0.45fF
C104 xm/a_17_44# a0 0.01fF
C105 xm_2/a_17_44# a0 0.02fF
C106 tb1 xt21/a_17_44# 0.01fF
C107 xm/a_49_44# b0 0.02fF
C108 c2b c2 0.01fF
C109 gb1 tb2 0.17fF
C110 gb1 xg21/a_33_44# 0.01fF
C111 tb1 c2 0.25fF
C112 t32 c2 0.37fF
C113 gb2 tb2 0.06fF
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
C124 c2 Gnd 0.62fF
C125 c3b Gnd 0.36fF
C126 g21 Gnd 0.15fF
C127 c1 Gnd 0.68fF
C128 t21 Gnd 0.61fF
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
C0 vdd d 0.06fF
C1 vdd b 0.06fF
C2 vdd a 0.06fF
C3 c vdd 0.06fF
C4 a_6_44# y 0.09fF
C5 a_6_44# d 0.06fF
C6 vdd a_6_44# 0.09fF
C7 b a_6_44# 0.06fF
C8 a a_6_44# 0.06fF
C9 c a_6_44# 0.06fF
C10 d y 0.12fF
C11 vdd y 0.05fF
C12 b y 0.07fF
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

.subckt cla4_pex a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd
Xxpg0 a0 b0 xpg0/tb p0 pb0 vdd gnd xpg0/xt/a_17_44# xpg0/xp/a_6_44# pg0
Xxpg1 a1 b1 gb1 tb1 p1 pb1 vdd gnd xpg1/xp/a_6_44# pg
Xxpg2 a2 b2 gb2 tb2 p2 pb2 vdd gnd xpg2/xp/a_6_44# pg
Xxpg3 a3 b3 gb3 tb3 p3 pb3 vdd gnd xpg3/xp/a_6_44# pg
Xxc a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd xc/xa3/a_6_44#
+ xc/c4b xc/g32 xc/t32 xc/xg32/a_33_44# xc/xm/a_17_44# xc/xt32/a_17_44# xc/xa3/c carry4
Xxs0 pb0 c0b p0 c0 s0 vdd gnd xs0/xx/a_6_44# sum
Xxs1 pb1 c1b p1 c1 s1 vdd gnd xs1/xx/a_6_44# sum
Xxs2 pb2 c2b p2 c2 s2 vdd gnd xs2/xx/a_6_44# sum
Xxs3 pb3 c3b p3 c3 s3 vdd gnd xs3/xx/a_6_44# sum
C0 c0 tb3 0.05fF
C1 b0 c1b 0.05fF
C2 c1 xs1/xx/a_6_44# 0.07fF
C3 a0 tb3 0.74fF
C4 s2 p2 0.01fF
C5 b0 c3 1.08fF
C6 c1b tb1 0.05fF
C7 tb2 tb3 0.05fF
C8 tb3 xc/xg32/a_33_44# 0.00fF
C9 tb3 gb3 1.60fF
C10 c1b gb2 0.05fF
C11 p3 pb3 0.21fF
C12 c2b c2 1.12fF
C13 pb0 vdd 0.65fF
C14 c1b c3b 0.72fF
C15 p1 s1 0.01fF
C16 p2 tb2 0.41fF
C17 b0 xpg0/xt/a_17_44# 0.00fF
C18 c2b xc/c4b 0.05fF
C19 c3 c3b 1.31fF
C20 pb2 p2 0.21fF
C21 pb1 c2 0.11fF
C22 c1b xs1/xx/a_6_44# 0.07fF
C23 s2 c2b 0.01fF
C24 c1b c3 0.05fF
C25 c0 c0b 1.09fF
C26 gb1 c2 0.05fF
C27 a0 pb3 0.05fF
C28 a0 c0b 0.05fF
C29 vdd c2 0.42fF
C30 p0 xpg0/xp/a_6_44# 0.06fF
C31 p3 vdd 0.45fF
C32 c0b gb3 0.05fF
C33 p0 pb0 0.21fF
C34 a0 xc/xm/a_17_44# 0.00fF
C35 tb2 c2b 0.11fF
C36 c1 c2 0.05fF
C37 p1 c2b 0.11fF
C38 xc/t32 c2 -0.00fF
C39 c0 s0 0.09fF
C40 c0 vdd 0.30fF
C41 b0 p3 0.31fF
C42 pb1 tb2 0.11fF
C43 p3 xpg3/xp/a_6_44# 0.06fF
C44 a0 vdd 0.39fF
C45 pb1 p1 0.21fF
C46 tb1 c2 0.51fF
C47 gb1 tb2 0.94fF
C48 p1 gb1 0.11fF
C49 tb2 vdd 0.24fF
C50 gb1 gb3 0.29fF
C51 gb2 c2 0.11fF
C52 p1 vdd 0.27fF
C53 vdd gb3 0.42fF
C54 xpg0/tb vdd -0.02fF
C55 pb2 vdd 0.65fF
C56 c0 b0 0.05fF
C57 p3 c3b 0.05fF
C58 c1b c2 0.05fF
C59 tb2 c1 0.05fF
C60 c0b xs0/xx/a_6_44# 0.07fF
C61 b0 a0 0.11fF
C62 p1 c1 0.05fF
C63 c1 gb3 0.05fF
C64 xc/t32 tb2 0.10fF
C65 xc/t32 gb3 0.05fF
C66 c0 p0 0.05fF
C67 p1 b1 0.03fF
C68 b0 gb3 0.61fF
C69 xs2/xx/a_6_44# c2 0.07fF
C70 p3 c3 0.05fF
C71 b0 xpg0/tb 0.02fF
C72 tb2 tb1 0.05fF
C73 c0 c3b 0.05fF
C74 p1 tb1 0.37fF
C75 c0b tb3 0.05fF
C76 tb1 gb3 0.05fF
C77 a0 c3b 0.05fF
C78 tb2 gb2 1.35fF
C79 p1 gb2 0.11fF
C80 c0 c1b 0.11fF
C81 xpg0/tb p0 0.09fF
C82 gb2 gb3 0.05fF
C83 a0 c1b 0.13fF
C84 gb3 c3b 0.05fF
C85 pb2 gb2 0.11fF
C86 xs3/xx/a_6_44# pb3 0.07fF
C87 c0 c3 0.05fF
C88 c1b tb2 0.05fF
C89 p1 c1b 0.12fF
C90 a0 c3 0.05fF
C91 c1b gb3 0.05fF
C92 xc/g32 gb3 0.12fF
C93 p2 c2b 0.12fF
C94 s3 c3b 0.01fF
C95 p1 xs1/xx/a_6_44# 0.07fF
C96 c3 gb3 0.05fF
C97 gb1 tb3 0.05fF
C98 tb3 vdd 0.24fF
C99 xs2/xx/a_6_44# pb2 0.07fF
C100 a0 xpg0/xt/a_17_44# 0.00fF
C101 s3 c3 0.09fF
C102 xs0/xx/a_6_44# p0 0.01fF
C103 tb3 c1 0.05fF
C104 p2 vdd 0.45fF
C105 xc/t32 tb3 0.05fF
C106 p1 xpg1/xp/a_6_44# 0.04fF
C107 b0 tb3 0.05fF
C108 c1 s1 0.09fF
C109 s2 c2 0.09fF
C110 tb3 tb1 0.35fF
C111 s0 c0b 0.01fF
C112 tb3 gb2 0.05fF
C113 vdd pb3 0.65fF
C114 c0b vdd 0.65fF
C115 pb1 c2b 0.11fF
C116 tb3 c3b 0.05fF
C117 gb1 c2b 0.68fF
C118 c2b vdd 0.65fF
C119 tb2 c2 0.16fF
C120 c1b tb3 0.05fF
C121 xc/g32 tb3 0.11fF
C122 p1 c2 0.11fF
C123 c2 xc/xg32/a_33_44# -0.00fF
C124 p2 gb2 0.11fF
C125 gb3 c2 0.05fF
C126 xs3/xx/a_6_44# c3b 0.07fF
C127 tb3 c3 0.05fF
C128 b0 pb3 0.11fF
C129 b0 c0b 0.05fF
C130 pb1 gb1 0.11fF
C131 c1 c2b 0.05fF
C132 c1b s1 0.01fF
C133 xpg2/xp/a_6_44# p2 0.06fF
C134 pb1 vdd 0.65fF
C135 gb1 vdd 0.07fF
C136 c0 a0 1.11fF
C137 p3 s3 0.01fF
C138 c0b p0 0.05fF
C139 xs3/xx/a_6_44# c3 0.07fF
C140 xs0/xx/a_6_44# pb0 0.07fF
C141 b0 xc/xm/a_17_44# 0.00fF
C142 xs2/xx/a_6_44# p2 0.07fF
C143 tb1 c2b 0.05fF
C144 c0 gb3 0.05fF
C145 c3b pb3 0.11fF
C146 c0b c3b 0.05fF
C147 gb1 c1 0.05fF
C148 a0 gb3 0.05fF
C149 c1 vdd 0.43fF
C150 c2b gb2 0.11fF
C151 xc/t32 vdd -0.06fF
C152 p1 tb2 0.11fF
C153 tb2 gb3 0.05fF
C154 b0 vdd 0.39fF
C155 pb1 tb1 0.11fF
C156 pb2 tb2 0.11fF
C157 c3 pb3 0.11fF
C158 c0b c3 0.05fF
C159 s0 p0 0.01fF
C160 c1b c2b 0.05fF
C161 gb1 tb1 0.05fF
C162 pb1 gb2 0.11fF
C163 tb1 vdd 0.05fF
C164 p0 vdd 0.31fF
C165 gb1 gb2 0.05fF
C166 gb2 vdd 0.07fF
C167 xs2/xx/a_6_44# c2b 0.07fF
C168 xc/xa3/c vdd -0.02fF
C169 vdd c3b 0.26fF
C170 c1 xc/xa3/a_6_44# 0.02fF
C171 tb3 c2 0.05fF
C172 c1 tb1 0.05fF
C173 gb1 c1b 0.05fF
C174 pb1 xs1/xx/a_6_44# 0.07fF
C175 xc/g32 vdd -0.00fF
C176 c1b vdd 0.26fF
C177 p3 tb3 0.09fF
C178 c1 gb2 0.05fF
C179 c0 xs0/xx/a_6_44# 0.07fF
C180 b0 p0 0.02fF
C181 p3 b3 0.02fF
C182 c1 xc/xa3/c 0.05fF
C183 tb2 xc/xt32/a_17_44# 0.00fF
C184 c1 c3b 0.10fF
C185 c3 vdd 0.52fF
C186 p2 c2 0.05fF
C187 c1b c1 0.73fF
C188 b0 c3b 0.05fF
C189 p3 xs3/xx/a_6_44# 0.07fF
C190 p2 b2 0.02fF
C191 tb1 gb2 0.05fF
C192 s3 Gnd 0.09fF
C193 pb3 Gnd 2.68fF
C194 s2 Gnd 0.09fF
C195 pb2 Gnd 0.12fF
C196 s1 Gnd 0.01fF
C197 pb1 Gnd 0.32fF
C198 s0 Gnd 0.09fF
C199 c0b Gnd 3.68fF
C200 pb0 Gnd 2.09fF
C201 c0 Gnd 0.53fF
C202 a0 Gnd 0.92fF
C203 b0 Gnd 1.04fF
C204 gb2 Gnd 2.36fF
C205 gb1 Gnd 2.57fF
C206 c2 Gnd 0.12fF
C207 c3b Gnd -1.88fF
C208 c1 Gnd 3.83fF
C209 gnd Gnd -8.81fF
C210 c4 Gnd 0.09fF
C211 vdd Gnd -1.14fF
C212 c3 Gnd 0.24fF
C213 c2b Gnd 2.81fF
C214 c1b Gnd 0.12fF
C215 p3 Gnd 2.40fF
C216 gb3 Gnd 0.44fF
C217 b3 Gnd 0.09fF
C218 a3 Gnd 0.09fF
C219 tb3 Gnd 0.50fF
C220 p2 Gnd 2.20fF
C221 b2 Gnd 0.09fF
C222 a2 Gnd 0.09fF
C223 tb2 Gnd 2.56fF
C224 p1 Gnd 0.12fF
C225 b1 Gnd 0.09fF
C226 a1 Gnd 0.09fF
C227 tb1 Gnd 3.26fF
C228 p0 Gnd 1.81fF
.ends

