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
C0 a a_6_44# 0.06fF
C1 a_6_44# b 0.06fF
C2 b y 0.13fF
C3 vdd c 0.06fF
C4 vdd a_6_44# 0.23fF
C5 vdd y 0.05fF
C6 c y 0.05fF
C7 vdd a 0.06fF
C8 vdd b 0.06fF
C9 a_6_44# y 0.05fF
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
C1 a b 0.12fF
C2 xp/a_6_44# a 0.01fF
C3 p b 0.12fF
C4 vdd b 0.11fF
C5 p xp/a_6_44# 0.02fF
C6 xt/a_17_44# a 0.02fF
C7 tb a 0.06fF
C8 xp/a_6_44# b 0.25fF
C9 p pb 0.01fF
C10 p tb 0.10fF
C11 vdd tb 0.92fF
C12 p a 0.01fF
C13 vdd a 0.14fF
C14 xt/a_17_44# b 0.01fF
C15 tb b 0.22fF
C16 xp/a_6_44# tb 0.01fF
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
C0 y b 0.13fF
C1 a vdd 0.06fF
C2 y vdd 0.09fF
C3 a y 0.06fF
C4 b vdd 0.06fF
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
C0 a xt/a_17_44# 0.02fF
C1 vdd gb 1.04fF
C2 b xt/a_17_44# 0.02fF
C3 tb p 0.10fF
C4 xp/a_6_44# a 0.01fF
C5 b a 0.53fF
C6 b xp/a_6_44# 0.21fF
C7 a gb 0.26fF
C8 xt_2/a_17_44# a 0.02fF
C9 tb vdd 1.54fF
C10 b gb 0.47fF
C11 b xt_2/a_17_44# 0.02fF
C12 vdd p 0.19fF
C13 tb a 0.12fF
C14 xp/a_6_44# tb 0.01fF
C15 b tb 0.44fF
C16 a p 0.01fF
C17 xp/a_6_44# p 0.02fF
C18 b p 0.12fF
C19 p pb 0.01fF
C20 a vdd 0.46fF
C21 b vdd 0.72fF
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
C0 b vdd 0.06fF
C1 gnd a_17_10# 0.37fF
C2 y vdd 0.11fF
C3 a a_17_10# 0.06fF
C4 b a_17_10# 0.06fF
C5 y c 0.06fF
C6 y a_17_10# 0.09fF
C7 vdd c 0.06fF
C8 y a 0.13fF
C9 y b 0.12fF
C10 vdd a 0.06fF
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
C1 vdd b 0.13fF
C2 c a 0.00fF
C3 a_49_10# b 0.18fF
C4 b c 0.00fF
C5 a_49_44# a 0.09fF
C6 vdd c 0.06fF
C7 b a_49_44# 0.09fF
C8 y a 0.11fF
C9 gnd a 0.01fF
C10 a_17_10# a 0.01fF
C11 vdd a_49_44# 0.10fF
C12 b gnd 0.64fF
C13 a_17_10# b 0.01fF
C14 b a 0.06fF
C15 vdd y 0.07fF
C16 c y 0.05fF
C17 vdd a 0.13fF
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
C0 t32 c4b 0.06fF
C1 tb2 vdd 0.34fF
C2 xt32/a_17_44# tb2 0.01fF
C3 gb2 tb3 0.06fF
C4 g21 vdd 2.66fF
C5 vdd c1 0.70fF
C6 c3b c1b 0.11fF
C7 xa3_2/a_6_44# g21 0.01fF
C8 a0 vdd 0.34fF
C9 c3b c3 0.29fF
C10 vdd t21 0.24fF
C11 xa3_2/a_6_44# c1 0.29fF
C12 gb1 vdd 1.05fF
C13 c0 c1b 0.37fF
C14 tb1 vdd 0.58fF
C15 tb3 vdd 0.13fF
C16 xt32/a_17_44# tb3 0.01fF
C17 t32 xa4/a_6_44# 0.07fF
C18 xa3_2/a_6_44# t21 0.01fF
C19 tb2 xo2_2/a_33_44# 0.01fF
C20 gb2 vdd 0.59fF
C21 a0 xm_2/a_49_44# 0.02fF
C22 c2b c2 0.01fF
C23 b0 xm_3/a_17_44# 0.01fF
C24 c4b xa4/a_6_44# 0.03fF
C25 c0b c0 0.01fF
C26 tb3 g32 0.17fF
C27 tb1 xo2_2/a_33_44# 0.01fF
C28 t32 c2 0.37fF
C29 gb2 g32 0.18fF
C30 xm/a_49_44# a0 0.02fF
C31 b0 c1b 0.12fF
C32 g21 c3b 0.41fF
C33 c3b c1 0.39fF
C34 tb2 xt21/a_17_44# 0.01fF
C35 c4b c2 0.33fF
C36 vdd g32 0.58fF
C37 c3b t21 0.08fF
C38 b0 xm_2/a_17_44# 0.02fF
C39 a0 c0 0.40fF
C40 t32 tb2 0.12fF
C41 xg32/a_33_44# c2 0.01fF
C42 tb1 xt21/a_17_44# 0.01fF
C43 c2 xa4/a_6_44# 0.26fF
C44 xm/a_17_44# b0 0.02fF
C45 g21 xa3/a_6_44# 0.01fF
C46 c1b xo2/a_33_44# 0.01fF
C47 xa3/a_6_44# c1 0.12fF
C48 c3b vdd 1.81fF
C49 c0 xm_3/a_49_44# 0.01fF
C50 c1b c2 0.33fF
C51 gb2 t32 0.05fF
C52 xa3/a_6_44# t21 0.02fF
C53 xa3_2/a_6_44# c3b 0.07fF
C54 c0 vdd 2.77fF
C55 xo2/a_33_44# c2 0.04fF
C56 b0 a0 0.42fF
C57 c4b c4 0.01fF
C58 t32 vdd 1.51fF
C59 c0 xm_2/a_49_44# 0.01fF
C60 a0 xm_3/a_17_44# 0.02fF
C61 tb2 c1b 0.11fF
C62 xg32/a_33_44# tb3 0.02fF
C63 gb2 xg32/a_33_44# 0.01fF
C64 tb2 xo2/a_33_44# 0.01fF
C65 g21 c1b 0.11fF
C66 vdd c4b 0.19fF
C67 c1b c1 0.27fF
C68 b0 vdd 0.26fF
C69 tb2 c2 0.45fF
C70 xg21/a_33_44# c2 0.01fF
C71 a0 c1b 0.34fF
C72 t32 g32 0.21fF
C73 g21 c2 0.28fF
C74 xm/a_49_44# c0 0.01fF
C75 gb1 c1b 0.05fF
C76 tb1 c1b 0.30fF
C77 a0 xm_2/a_17_44# 0.02fF
C78 tb1 xo2/a_33_44# 0.01fF
C79 c4b g32 0.05fF
C80 b0 xm_2/a_49_44# 0.02fF
C81 gb1 c2 0.30fF
C82 tb1 c2 0.25fF
C83 tb3 c2 0.09fF
C84 gb2 c2 0.11fF
C85 tb2 xg21/a_33_44# 0.02fF
C86 tb2 g21 0.18fF
C87 vdd c1b 1.66fF
C88 g21 xg21/a_33_44# 0.02fF
C89 xg32/a_33_44# g32 0.02fF
C90 c3 vdd 0.45fF
C91 xm/a_17_44# a0 0.01fF
C92 xm/a_49_44# b0 0.02fF
C93 g21 c1 0.25fF
C94 c3b xa3/a_6_44# 0.07fF
C95 g32 xa4/a_6_44# 0.01fF
C96 vdd c2 0.67fF
C97 xt32/a_17_44# c2 0.01fF
C98 gb1 tb2 0.17fF
C99 g21 t21 0.06fF
C100 gb1 xg21/a_33_44# 0.01fF
C101 tb1 tb2 0.11fF
C102 gb1 g21 0.49fF
C103 gb2 tb2 0.06fF
C104 t21 c1 0.14fF
C105 tb1 g21 0.16fF
C106 gb2 g21 0.07fF
C107 xo2_2/a_33_44# c1b 0.01fF
C108 b0 c0 0.11fF
C109 c4b c2b 0.01fF
C110 tb1 t21 0.06fF
C111 g32 c2 0.12fF
C112 xo2_2/a_33_44# c2 0.03fF
C113 tb1 gb1 0.14fF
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
C0 vdd b 0.06fF
C1 c vdd 0.06fF
C2 a_6_44# a 0.06fF
C3 a_6_44# y 0.09fF
C4 a_6_44# d 0.06fF
C5 vdd a_6_44# 0.09fF
C6 b a_6_44# 0.06fF
C7 c a_6_44# 0.06fF
C8 d y 0.12fF
C9 vdd a 0.06fF
C10 vdd y 0.05fF
C11 b y 0.07fF
C12 vdd d 0.06fF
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
C0 c1b p1 0.12fF
C1 gb2 p2 0.11fF
C2 p1 xpg1/xp/a_6_44# 0.04fF
C3 pb2 tb2 0.11fF
C4 c0 s0 0.09fF
C5 tb3 xc/g32 0.11fF
C6 tb3 p3 0.09fF
C7 gb3 c0b 0.05fF
C8 c1 xc/xa3/a_6_44# 0.02fF
C9 c3b c0b 0.05fF
C10 p0 pb0 0.21fF
C11 tb1 vdd 0.05fF
C12 p1 c2 0.11fF
C13 c0 c0b 1.09fF
C14 p3 pb3 0.21fF
C15 gb1 gb3 0.29fF
C16 b0 p3 0.31fF
C17 tb2 c2b 0.11fF
C18 a0 xpg0/xt/a_17_44# 0.00fF
C19 p2 c2 0.05fF
C20 gb3 c1 0.05fF
C21 c1 c3b 0.10fF
C22 c0 p0 0.05fF
C23 tb2 pb1 0.11fF
C24 b0 xpg0/xt/a_17_44# 0.00fF
C25 tb3 gb3 1.60fF
C26 tb3 c3b 0.05fF
C27 c1b xs1/xx/a_6_44# 0.07fF
C28 a0 gb3 0.05fF
C29 a0 c3b 0.05fF
C30 c0 tb3 0.05fF
C31 c3b pb3 0.11fF
C32 b0 gb3 0.61fF
C33 a0 c0 1.11fF
C34 s3 c3 0.09fF
C35 b0 c3b 0.05fF
C36 c0 b0 0.05fF
C37 vdd c0b 0.65fF
C38 pb1 c2b 0.11fF
C39 gb1 vdd 0.07fF
C40 p0 vdd 0.31fF
C41 c1 vdd 0.43fF
C42 vdd xc/xa3/c -0.02fF
C43 tb3 vdd 0.24fF
C44 a0 vdd 0.39fF
C45 vdd pb3 0.65fF
C46 b0 vdd 0.39fF
C47 tb3 xc/xg32/a_33_44# 0.00fF
C48 gb2 c1b 0.05fF
C49 c0b c3 0.05fF
C50 tb2 tb1 0.05fF
C51 xc/t32 tb3 0.05fF
C52 gb2 c2 0.11fF
C53 xs2/xx/a_6_44# p2 0.07fF
C54 tb3 c3 0.05fF
C55 p1 vdd 0.27fF
C56 xs0/xx/a_6_44# c0b 0.07fF
C57 a0 c3 0.05fF
C58 c1b c2 0.05fF
C59 tb1 c2b 0.05fF
C60 c3 pb3 0.11fF
C61 b0 c3 1.08fF
C62 p2 vdd 0.45fF
C63 p3 xs3/xx/a_6_44# 0.07fF
C64 p0 xpg0/tb 0.09fF
C65 xs0/xx/a_6_44# p0 0.01fF
C66 tb1 pb1 0.11fF
C67 gb1 tb2 0.94fF
C68 b0 xpg0/tb 0.02fF
C69 xs3/xx/a_6_44# c3b 0.07fF
C70 c1 tb2 0.05fF
C71 xc/c4b c2b 0.05fF
C72 tb3 tb2 0.05fF
C73 gb2 gb3 0.05fF
C74 p3 xpg3/xp/a_6_44# 0.06fF
C75 gb1 c2b 0.68fF
C76 c1b gb3 0.05fF
C77 c1b c3b 0.72fF
C78 s2 c2b 0.01fF
C79 c0 c1b 0.11fF
C80 c1 c2b 0.05fF
C81 gb1 pb1 0.11fF
C82 gb3 c2 0.05fF
C83 p1 tb2 0.11fF
C84 p2 tb2 0.41fF
C85 s1 c1 0.09fF
C86 gb2 vdd 0.07fF
C87 pb2 p2 0.21fF
C88 gb3 xc/g32 0.12fF
C89 c1b vdd 0.26fF
C90 p1 c2b 0.11fF
C91 p3 c3b 0.05fF
C92 xs2/xx/a_6_44# c2 0.07fF
C93 xs3/xx/a_6_44# c3 0.07fF
C94 p2 c2b 0.12fF
C95 p1 pb1 0.21fF
C96 p3 b3 0.02fF
C97 vdd c2 0.42fF
C98 xc/xt32/a_17_44# tb2 0.00fF
C99 gb3 c3b 0.05fF
C100 gb1 tb1 0.05fF
C101 s1 p1 0.01fF
C102 c0 gb3 0.05fF
C103 c2 xc/xg32/a_33_44# -0.00fF
C104 c0 c3b 0.05fF
C105 c1 tb1 0.05fF
C106 c1b c3 0.05fF
C107 tb3 tb1 0.35fF
C108 xc/t32 c2 -0.00fF
C109 xc/g32 vdd -0.00fF
C110 s0 c0b 0.01fF
C111 p3 vdd 0.45fF
C112 pb1 xs1/xx/a_6_44# 0.07fF
C113 s0 p0 0.01fF
C114 vdd pb0 0.65fF
C115 p0 xpg0/xp/a_6_44# 0.06fF
C116 gb2 tb2 1.35fF
C117 gb3 vdd 0.42fF
C118 p0 c0b 0.05fF
C119 vdd c3b 0.26fF
C120 gb2 pb2 0.11fF
C121 p1 tb1 0.37fF
C122 c0 vdd 0.30fF
C123 c1b tb2 0.05fF
C124 tb3 c0b 0.05fF
C125 p3 c3 0.05fF
C126 a0 c0b 0.05fF
C127 gb1 c1 0.05fF
C128 gb1 tb3 0.05fF
C129 b0 c0b 0.05fF
C130 xc/t32 gb3 0.05fF
C131 gb2 c2b 0.11fF
C132 c1 xc/xa3/c 0.05fF
C133 p2 b2 0.02fF
C134 tb2 c2 0.16fF
C135 tb3 c1 0.05fF
C136 b0 p0 0.02fF
C137 c1b c2b 0.05fF
C138 a0 tb3 0.74fF
C139 gb3 c3 0.05fF
C140 gb2 pb1 0.11fF
C141 c3b c3 1.31fF
C142 b0 tb3 0.05fF
C143 a0 pb3 0.05fF
C144 c0 c3 0.05fF
C145 a0 b0 0.11fF
C146 b0 pb3 0.11fF
C147 xs0/xx/a_6_44# pb0 0.07fF
C148 c2 c2b 1.12fF
C149 gb1 p1 0.11fF
C150 s1 c1b 0.01fF
C151 c2 pb1 0.11fF
C152 p1 c1 0.05fF
C153 c0 xs0/xx/a_6_44# 0.07fF
C154 xc/t32 vdd -0.06fF
C155 s2 p2 0.01fF
C156 gb3 tb2 0.05fF
C157 vdd c3 0.52fF
C158 gb2 tb1 0.05fF
C159 c1 xs1/xx/a_6_44# 0.07fF
C160 xpg0/tb vdd -0.02fF
C161 c1b tb1 0.05fF
C162 pb2 xs2/xx/a_6_44# 0.07fF
C163 tb2 vdd 0.24fF
C164 tb1 c2 0.51fF
C165 pb2 vdd 0.65fF
C166 xs2/xx/a_6_44# c2b 0.07fF
C167 p1 xs1/xx/a_6_44# 0.07fF
C168 a0 xc/xm/a_17_44# 0.00fF
C169 xc/t32 tb2 0.10fF
C170 s3 p3 0.01fF
C171 gb2 gb1 0.05fF
C172 vdd c2b 0.65fF
C173 p2 xpg2/xp/a_6_44# 0.06fF
C174 b0 xc/xm/a_17_44# 0.00fF
C175 xs3/xx/a_6_44# pb3 0.07fF
C176 c1b gb1 0.05fF
C177 gb2 c1 0.05fF
C178 gb2 tb3 0.05fF
C179 vdd pb1 0.65fF
C180 c1b c1 0.73fF
C181 s3 c3b 0.01fF
C182 c1b tb3 0.05fF
C183 p1 b1 0.03fF
C184 a0 c1b 0.13fF
C185 gb1 c2 0.05fF
C186 gb3 tb1 0.05fF
C187 b0 c1b 0.05fF
C188 s2 c2 0.09fF
C189 c1 c2 0.05fF
C190 tb3 c2 0.05fF
C191 gb2 p1 0.11fF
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

