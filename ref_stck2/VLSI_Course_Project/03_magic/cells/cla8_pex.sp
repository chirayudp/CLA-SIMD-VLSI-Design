* NGSPICE file created from cla8.ext - technology: scmos

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 y vdd 0.02fF
C1 y a 0.07fF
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
C0 vdd y 0.05fF
C1 vdd a_6_44# 0.23fF
C2 c vdd 0.06fF
C3 vdd b 0.06fF
C4 vdd a 0.06fF
C5 a_6_44# y 0.05fF
C6 c y 0.05fF
C7 y b 0.13fF
C8 a_6_44# b 0.06fF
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
C0 gnd y 0.05fF
C1 b vdd 0.06fF
C2 a vdd 0.06fF
C3 b y 0.16fF
C4 a y 0.09fF
C5 y vdd 0.02fF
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
C0 xt/a_17_44# b 0.01fF
C1 vdd a 0.14fF
C2 xp/a_6_44# a 0.01fF
C3 p vdd 0.18fF
C4 xp/a_6_44# p 0.02fF
C5 tb vdd 0.92fF
C6 tb xp/a_6_44# 0.01fF
C7 pb p 0.01fF
C8 p a 0.01fF
C9 tb a 0.06fF
C10 tb p 0.10fF
C11 vdd b 0.11fF
C12 xp/a_6_44# b 0.25fF
C13 a b 0.12fF
C14 p b 0.12fF
C15 tb b 0.22fF
C16 xt/a_17_44# a 0.02fF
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
C1 b vdd 0.06fF
C2 y a 0.06fF
C3 b y 0.13fF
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
C0 b xp/a_6_44# 0.21fF
C1 p tb 0.10fF
C2 a b 0.53fF
C3 a xt/a_17_44# 0.02fF
C4 gb b 0.47fF
C5 a vdd 0.46fF
C6 vdd gb 1.04fF
C7 p b 0.12fF
C8 a xt_2/a_17_44# 0.02fF
C9 tb b 0.44fF
C10 p vdd 0.19fF
C11 p pb 0.01fF
C12 vdd tb 1.54fF
C13 a xp/a_6_44# 0.01fF
C14 xt/a_17_44# b 0.02fF
C15 a gb 0.26fF
C16 vdd b 0.72fF
C17 p xp/a_6_44# 0.02fF
C18 xt_2/a_17_44# b 0.02fF
C19 p a 0.01fF
C20 tb xp/a_6_44# 0.01fF
C21 a tb 0.12fF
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
C0 vdd y 0.11fF
C1 a vdd 0.06fF
C2 a_17_10# y 0.09fF
C3 a y 0.13fF
C4 a_17_10# a 0.06fF
C5 vdd b 0.06fF
C6 y b 0.12fF
C7 a_17_10# b 0.06fF
C8 c vdd 0.06fF
C9 c y 0.06fF
C10 gnd a_17_10# 0.37fF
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
C0 b a 0.06fF
C1 gnd a_49_10# 0.02fF
C2 a_17_10# a 0.01fF
C3 vdd c 0.06fF
C4 a_49_44# a 0.09fF
C5 a_49_10# a 0.22fF
C6 vdd a 0.13fF
C7 gnd a 0.01fF
C8 c a 0.00fF
C9 b a_17_10# 0.01fF
C10 b a_49_44# 0.09fF
C11 b a_49_10# 0.18fF
C12 vdd y 0.07fF
C13 c y 0.05fF
C14 vdd b 0.13fF
C15 b gnd 0.64fF
C16 c b 0.00fF
C17 y a 0.11fF
C18 vdd a_49_44# 0.10fF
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
C0 c3 vdd 0.45fF
C1 g21 xg21/a_33_44# 0.02fF
C2 t32 tb2 0.12fF
C3 c2 tb2 0.45fF
C4 vdd c4b 0.19fF
C5 xo2_2/a_33_44# tb2 0.01fF
C6 tb3 gb2 0.06fF
C7 c0 vdd 2.77fF
C8 c1 vdd 0.70fF
C9 tb1 vdd 0.58fF
C10 t21 xa3/a_6_44# 0.02fF
C11 t21 xa3_2/a_6_44# 0.01fF
C12 c1 g21 0.25fF
C13 tb1 g21 0.16fF
C14 c2 gb1 0.30fF
C15 c0 c1b 0.37fF
C16 c0 xm/a_49_44# 0.01fF
C17 xa4/a_6_44# c4b 0.03fF
C18 xg21/a_33_44# tb2 0.02fF
C19 c1b c1 0.27fF
C20 tb1 c1b 0.30fF
C21 a0 xm/a_17_44# 0.01fF
C22 c3b t21 0.08fF
C23 a0 c0 0.40fF
C24 g32 t32 0.21fF
C25 c2 g32 0.12fF
C26 c3b xa3/a_6_44# 0.07fF
C27 c3b xa3_2/a_6_44# 0.07fF
C28 c4 c4b 0.01fF
C29 c2 t32 0.37fF
C30 xm_2/a_17_44# a0 0.02fF
C31 gb1 xg21/a_33_44# 0.01fF
C32 tb1 tb2 0.11fF
C33 xo2_2/a_33_44# c2 0.03fF
C34 vdd gb2 0.59fF
C35 tb3 vdd 0.13fF
C36 b0 xm/a_17_44# 0.02fF
C37 g21 gb2 0.07fF
C38 gb2 xg32/a_33_44# 0.01fF
C39 tb3 xg32/a_33_44# 0.02fF
C40 b0 c0 0.11fF
C41 xm_2/a_49_44# a0 0.02fF
C42 tb1 gb1 0.14fF
C43 xt32/a_17_44# tb2 0.01fF
C44 xm_2/a_17_44# b0 0.02fF
C45 t21 c1 0.14fF
C46 tb1 t21 0.06fF
C47 c2 xg21/a_33_44# 0.01fF
C48 g32 c4b 0.05fF
C49 tb1 xt21/a_17_44# 0.01fF
C50 xa3/a_6_44# c1 0.12fF
C51 c3 c3b 0.29fF
C52 t32 c4b 0.06fF
C53 xa3_2/a_6_44# c1 0.29fF
C54 c2 c4b 0.33fF
C55 gb2 tb2 0.06fF
C56 xo2/a_33_44# c1b 0.01fF
C57 xm_2/a_49_44# b0 0.02fF
C58 tb1 c2 0.25fF
C59 tb1 xo2_2/a_33_44# 0.01fF
C60 c3b c1 0.39fF
C61 g21 vdd 2.66fF
C62 xo2/a_33_44# tb2 0.01fF
C63 c2 xt32/a_17_44# 0.01fF
C64 c1b vdd 1.66fF
C65 c1b g21 0.11fF
C66 g32 gb2 0.18fF
C67 g32 tb3 0.17fF
C68 a0 vdd 0.34fF
C69 t32 gb2 0.05fF
C70 c2 c2b 0.01fF
C71 c2 gb2 0.11fF
C72 c2 tb3 0.09fF
C73 vdd tb2 0.34fF
C74 g21 tb2 0.18fF
C75 c0b c0 0.01fF
C76 a0 c1b 0.34fF
C77 a0 xm/a_49_44# 0.02fF
C78 c1b tb2 0.11fF
C79 c2 xo2/a_33_44# 0.04fF
C80 c0 xm_3/a_49_44# 0.01fF
C81 b0 vdd 0.26fF
C82 vdd gb1 1.05fF
C83 g21 gb1 0.49fF
C84 xm_2/a_49_44# c0 0.01fF
C85 a0 xm_3/a_17_44# 0.02fF
C86 t21 vdd 0.24fF
C87 t21 g21 0.06fF
C88 c2b c4b 0.01fF
C89 b0 c1b 0.12fF
C90 c1b gb1 0.05fF
C91 b0 xm/a_49_44# 0.02fF
C92 xa3/a_6_44# g21 0.01fF
C93 xa3_2/a_6_44# g21 0.01fF
C94 g32 vdd 0.58fF
C95 g32 xg32/a_33_44# 0.02fF
C96 t32 vdd 1.51fF
C97 b0 a0 0.42fF
C98 c2 vdd 0.67fF
C99 b0 xm_3/a_17_44# 0.01fF
C100 c2 g21 0.28fF
C101 c2 xg32/a_33_44# 0.01fF
C102 gb1 tb2 0.17fF
C103 c3b vdd 1.81fF
C104 c3b g21 0.41fF
C105 xa4/a_6_44# g32 0.01fF
C106 tb1 xo2/a_33_44# 0.01fF
C107 c2 c1b 0.33fF
C108 xt21/a_17_44# tb2 0.01fF
C109 xa4/a_6_44# t32 0.07fF
C110 xo2_2/a_33_44# c1b 0.01fF
C111 tb3 xt32/a_17_44# 0.01fF
C112 c2 xa4/a_6_44# 0.26fF
C113 c3b c1b 0.11fF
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
C0 y vdd 0.05fF
C1 c vdd 0.06fF
C2 b vdd 0.06fF
C3 a a_6_44# 0.06fF
C4 vdd d 0.06fF
C5 y b 0.07fF
C6 y d 0.12fF
C7 a vdd 0.06fF
C8 vdd a_6_44# 0.09fF
C9 y a_6_44# 0.09fF
C10 c a_6_44# 0.06fF
C11 b a_6_44# 0.06fF
C12 d a_6_44# 0.06fF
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
C0 xc/g32 tb3 0.11fF
C1 b0 c1b 0.05fF
C2 xc/t32 tb3 0.05fF
C3 c2b xc/c4b 0.05fF
C4 c3b tb3 0.05fF
C5 gb1 tb3 0.05fF
C6 pb2 p2 0.21fF
C7 xc/xm/a_17_44# a0 0.00fF
C8 p0 vdd 0.31fF
C9 b0 a0 0.11fF
C10 tb1 c1 0.05fF
C11 gb1 p1 0.11fF
C12 xpg0/tb vdd -0.02fF
C13 gb2 tb3 0.05fF
C14 p0 c0 0.05fF
C15 xs2/xx/a_6_44# p2 0.07fF
C16 c2b p2 0.12fF
C17 c2b p1 0.11fF
C18 s0 c0 0.09fF
C19 pb2 xs2/xx/a_6_44# 0.07fF
C20 c1 xs1/xx/a_6_44# 0.07fF
C21 gb2 p2 0.11fF
C22 tb3 c1b 0.05fF
C23 b0 vdd 0.39fF
C24 gb2 p1 0.11fF
C25 p0 pb0 0.21fF
C26 p3 xpg3/xp/a_6_44# 0.06fF
C27 xc/xg32/a_33_44# tb3 0.00fF
C28 pb2 gb2 0.11fF
C29 xc/g21 c1 0.05fF
C30 c2b gb1 0.68fF
C31 b0 c0 0.05fF
C32 xpg1/xp/a_6_44# p1 0.04fF
C33 pb1 p1 0.21fF
C34 p1 c1b 0.12fF
C35 b0 gb3 0.61fF
C36 b0 p3 0.31fF
C37 gb2 gb1 0.05fF
C38 b1 p1 0.03fF
C39 a0 tb3 0.74fF
C40 xc/xt32/a_17_44# tb2 0.00fF
C41 c2b xs2/xx/a_6_44# 0.07fF
C42 c3b pb3 0.11fF
C43 p0 c0b 0.05fF
C44 b0 c3 1.08fF
C45 c3b c1b 0.72fF
C46 gb1 pb1 0.11fF
C47 c2b gb2 0.11fF
C48 gb1 c1b 0.05fF
C49 s0 c0b 0.01fF
C50 b3 p3 0.02fF
C51 c2 tb3 0.05fF
C52 tb2 tb3 0.05fF
C53 c2b pb1 0.11fF
C54 vdd tb3 0.24fF
C55 c2b c1b 0.05fF
C56 s1 p1 0.01fF
C57 gb2 pb1 0.11fF
C58 b0 c0b 0.05fF
C59 gb2 c1b 0.05fF
C60 c3b a0 0.05fF
C61 c2 p2 0.05fF
C62 tb2 p2 0.41fF
C63 c2 p1 0.11fF
C64 tb2 p1 0.11fF
C65 vdd p2 0.45fF
C66 c0 tb3 0.05fF
C67 xc/xa3/a_6_44# c1 0.02fF
C68 vdd p1 0.27fF
C69 gb3 tb3 1.60fF
C70 xc/g32 vdd -0.00fF
C71 pb2 tb2 0.11fF
C72 c2 xc/t32 -0.00fF
C73 p3 tb3 0.09fF
C74 tb2 xc/t32 0.10fF
C75 pb2 vdd 0.65fF
C76 vdd xc/t32 -0.06fF
C77 c3 tb3 0.05fF
C78 gb1 c2 0.05fF
C79 p0 xpg0/xp/a_6_44# 0.06fF
C80 tb2 gb1 0.94fF
C81 c3b vdd 0.26fF
C82 xc/g32 gb3 0.12fF
C83 gb1 vdd 0.07fF
C84 a0 pb3 0.05fF
C85 c2 xs2/xx/a_6_44# 0.07fF
C86 xc/t32 gb3 0.05fF
C87 a0 c1b 0.13fF
C88 c2b c2 1.12fF
C89 c2b tb2 0.11fF
C90 xs3/xx/a_6_44# c3b 0.07fF
C91 c3b c0 0.05fF
C92 gb2 c2 0.11fF
C93 c2b vdd 0.65fF
C94 c3b gb3 0.05fF
C95 gb2 tb2 1.35fF
C96 gb1 gb3 0.29fF
C97 c3b p3 0.05fF
C98 c0b tb3 0.05fF
C99 gb2 vdd 0.07fF
C100 s1 c1b 0.01fF
C101 c3b c3 1.31fF
C102 c2 pb1 0.11fF
C103 vdd pb3 0.65fF
C104 c2 c1b 0.05fF
C105 xs0/xx/a_6_44# c0 0.07fF
C106 tb2 pb1 0.11fF
C107 tb2 c1b 0.05fF
C108 tb1 tb3 0.35fF
C109 s0 p0 0.01fF
C110 xpg0/xt/a_17_44# b0 0.00fF
C111 p0 xpg0/tb 0.09fF
C112 vdd pb1 0.65fF
C113 vdd c1b 0.26fF
C114 xc/xg32/a_33_44# c2 -0.00fF
C115 gb2 gb3 0.05fF
C116 c1 tb3 0.05fF
C117 xs3/xx/a_6_44# pb3 0.07fF
C118 pb3 p3 0.21fF
C119 s3 c3b 0.01fF
C120 pb0 xs0/xx/a_6_44# 0.07fF
C121 tb1 p1 0.37fF
C122 c0 c1b 0.11fF
C123 p0 b0 0.02fF
C124 gb3 c1b 0.05fF
C125 c3b c0b 0.05fF
C126 c1 p1 0.05fF
C127 c3 pb3 0.11fF
C128 p2 b2 0.02fF
C129 a0 vdd 0.39fF
C130 b0 xpg0/tb 0.02fF
C131 c3 c1b 0.05fF
C132 tb1 gb1 0.05fF
C133 xs0/xx/a_6_44# c0b 0.07fF
C134 xs1/xx/a_6_44# p1 0.07fF
C135 c3b c1 0.10fF
C136 gb1 c1 0.05fF
C137 a0 c0 1.11fF
C138 tb2 c2 0.16fF
C139 a0 gb3 0.05fF
C140 xc/xm/a_17_44# b0 0.00fF
C141 c2 vdd 0.42fF
C142 tb2 vdd 0.24fF
C143 c2b tb1 0.05fF
C144 s2 p2 0.01fF
C145 a0 c3 0.05fF
C146 gb2 tb1 0.05fF
C147 c2b c1 0.05fF
C148 p2 xpg2/xp/a_6_44# 0.06fF
C149 gb2 c1 0.05fF
C150 c2 gb3 0.05fF
C151 tb2 gb3 0.05fF
C152 vdd c0 0.30fF
C153 tb1 pb1 0.11fF
C154 tb1 c1b 0.05fF
C155 vdd gb3 0.42fF
C156 vdd p3 0.45fF
C157 c1 c1b 0.73fF
C158 c3 vdd 0.52fF
C159 a0 c0b 0.05fF
C160 xs3/xx/a_6_44# p3 0.07fF
C161 c0 gb3 0.05fF
C162 pb0 vdd 0.65fF
C163 c2b s2 0.01fF
C164 xs1/xx/a_6_44# pb1 0.07fF
C165 xs1/xx/a_6_44# c1b 0.07fF
C166 xs3/xx/a_6_44# c3 0.07fF
C167 c3 c0 0.05fF
C168 b0 tb3 0.05fF
C169 c3 gb3 0.05fF
C170 c3 p3 0.05fF
C171 vdd c0b 0.65fF
C172 tb1 c2 0.51fF
C173 s1 c1 0.09fF
C174 tb2 tb1 0.05fF
C175 p0 xs0/xx/a_6_44# 0.01fF
C176 c2 c1 0.05fF
C177 tb1 vdd 0.05fF
C178 s3 p3 0.01fF
C179 tb2 c1 0.05fF
C180 c0 c0b 1.09fF
C181 c0b gb3 0.05fF
C182 c1 vdd 0.43fF
C183 s3 c3 0.09fF
C184 c3b b0 0.05fF
C185 c3 c0b 0.05fF
C186 tb1 gb3 0.05fF
C187 c1 gb3 0.05fF
C188 xpg0/xt/a_17_44# a0 0.00fF
C189 s2 c2 0.09fF
C190 xc/g21 vdd -0.02fF
C191 b0 pb3 0.11fF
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
C0 xlo/tb1 c4 0.05fF
C1 xlo/gb2 c4 0.05fF
C2 c4 xlo/c2b 0.05fF
C3 c4 a4 0.18fF
C4 c4 xlo/xc/c4b 0.11fF
C5 xhi/c1b c4 0.49fF
C6 c4 b4 0.18fF
C7 c4 xhi/c3 0.06fF
C8 xlo/c1 c4 0.73fF
C9 xlo/c2 c4 0.05fF
C10 gnd vdd 0.08fF
C11 xlo/c1b c4 0.05fF
C12 xhi/tb3 c4 0.06fF
C13 c4 xhi/c3b 0.06fF
C14 c4 vdd 0.40fF
C15 xhi/gb3 c4 0.06fF
C16 c4 xlo/tb2 0.05fF
C17 gnd c4 0.01fF
C18 xlo/c2 vdd 0.00fF
C19 c4 xlo/gb1 0.05fF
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

