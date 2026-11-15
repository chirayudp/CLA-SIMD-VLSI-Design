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
C0 b vdd 0.06fF
C1 y a 0.06fF
C2 vdd a 0.06fF
C3 y vdd 0.09fF
C4 b y 0.13fF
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
C0 y a 0.07fF
C1 vdd a 0.06fF
C2 y vdd 0.02fF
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
C0 y a 0.07fF
C1 vdd a 0.06fF
C2 y vdd 0.02fF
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
C1 mb mode 0.01fF
C2 mb nb 0.12fF
C3 c4 mb 0.00fF
C4 mb vdd 0.23fF
C5 cin1 nb 0.01fF
C6 cin1 Gnd -0.02fF
C7 nb Gnd 0.43fF
C8 gnd Gnd 0.34fF
C9 mb Gnd 0.54fF
C10 mode Gnd 0.09fF
C11 vdd Gnd 0.45fF
C12 c4 Gnd 0.09fF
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
C0 vdd a_6_44# 0.23fF
C1 c y 0.05fF
C2 vdd c 0.06fF
C3 a vdd 0.06fF
C4 b y 0.13fF
C5 vdd y 0.05fF
C6 vdd b 0.06fF
C7 a a_6_44# 0.06fF
C8 a_6_44# y 0.05fF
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
C2 y vdd 0.02fF
C3 y b 0.16fF
C4 b vdd 0.06fF
C5 gnd y 0.05fF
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
C3 p tb 0.10fF
C4 tb vdd 0.92fF
C5 p a 0.01fF
C6 xt/a_17_44# b 0.01fF
C7 vdd a 0.14fF
C8 tb a 0.06fF
C9 xp/a_6_44# b 0.25fF
C10 pb p 0.01fF
C11 p b 0.12fF
C12 vdd b 0.11fF
C13 p xp/a_6_44# 0.02fF
C14 tb b 0.22fF
C15 xt/a_17_44# a 0.02fF
C16 tb xp/a_6_44# 0.01fF
C17 gnd Gnd 0.31fF
C18 tb Gnd 0.61fF
C19 b Gnd 0.60fF
C20 a Gnd 0.61fF
C21 vdd Gnd 0.57fF
C22 pb Gnd 0.09fF
C23 p Gnd 0.12fF
.ends

.subckt pg a b gb tb p pb vdd gnd xp/a_6_44#
Xxt_2 vdd gnd a b tb xt_2/a_17_44# nor2
Xxg_2 vdd gnd a b gb nand2
Xxg vdd gnd a b gb nand2
Xxi vdd gnd p pb inv_5_10
Xxp vdd gnd a b tb p xp/a_6_44# aoi21
Xxt vdd gnd a b tb xt/a_17_44# nor2
C0 tb a 0.12fF
C1 vdd a 0.46fF
C2 tb xp/a_6_44# 0.01fF
C3 tb p 0.10fF
C4 tb b 0.44fF
C5 vdd gb 1.04fF
C6 a xt_2/a_17_44# 0.02fF
C7 vdd p 0.19fF
C8 a gb 0.26fF
C9 a xp/a_6_44# 0.01fF
C10 vdd b 0.72fF
C11 pb p 0.01fF
C12 p a 0.01fF
C13 a xt/a_17_44# 0.02fF
C14 a b 0.53fF
C15 b xt_2/a_17_44# 0.02fF
C16 p xp/a_6_44# 0.02fF
C17 gb b 0.47fF
C18 xp/a_6_44# b 0.21fF
C19 vdd tb 1.54fF
C20 p b 0.12fF
C21 b xt/a_17_44# 0.02fF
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
C0 c vdd 0.06fF
C1 gnd a_17_10# 0.37fF
C2 y a 0.13fF
C3 y b 0.12fF
C4 y c 0.06fF
C5 y a_17_10# 0.09fF
C6 a_17_10# a 0.06fF
C7 b a_17_10# 0.06fF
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
C0 gnd a 0.01fF
C1 a c 0.00fF
C2 y a 0.11fF
C3 vdd c 0.06fF
C4 a_49_44# a 0.09fF
C5 vdd y 0.07fF
C6 gnd b 0.64fF
C7 vdd a_49_44# 0.10fF
C8 c b 0.00fF
C9 a_49_44# b 0.09fF
C10 a_49_10# a 0.22fF
C11 y c 0.05fF
C12 a_49_10# b 0.18fF
C13 vdd a 0.13fF
C14 a_17_10# a 0.01fF
C15 a b 0.06fF
C16 gnd a_49_10# 0.02fF
C17 vdd b 0.13fF
C18 a_17_10# b 0.01fF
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
C0 vdd tb2 0.34fF
C1 c1b c0 0.37fF
C2 vdd tb1 0.58fF
C3 xt32/a_17_44# c2 0.01fF
C4 xg21/a_33_44# c2 0.01fF
C5 tb2 xo2/a_33_44# 0.01fF
C6 b0 c0 0.11fF
C7 xa3_2/a_6_44# c3b 0.07fF
C8 c2 xg32/a_33_44# 0.01fF
C9 xo2/a_33_44# tb1 0.01fF
C10 vdd c2 0.67fF
C11 t21 c3b 0.08fF
C12 b0 xm_2/a_49_44# 0.02fF
C13 g21 gb2 0.07fF
C14 c1 xa3/a_6_44# 0.12fF
C15 t21 vdd 0.24fF
C16 c2 xo2/a_33_44# 0.04fF
C17 c1b tb2 0.11fF
C18 xm/a_49_44# a0 0.02fF
C19 c4b c4 0.01fF
C20 c1b tb1 0.30fF
C21 c1b c2 0.33fF
C22 c1 c3b 0.39fF
C23 xa3/a_6_44# c3b 0.07fF
C24 t32 gb2 0.05fF
C25 vdd c1 0.70fF
C26 tb2 gb1 0.17fF
C27 g21 tb2 0.18fF
C28 tb3 gb2 0.06fF
C29 gb1 tb1 0.14fF
C30 g21 tb1 0.16fF
C31 gb1 c2 0.30fF
C32 c0 xm_2/a_49_44# 0.01fF
C33 g21 c2 0.28fF
C34 xm/a_49_44# b0 0.02fF
C35 xa3_2/a_6_44# g21 0.01fF
C36 xo2_2/a_33_44# tb2 0.01fF
C37 g32 gb2 0.18fF
C38 t21 g21 0.06fF
C39 c4b t32 0.06fF
C40 xo2_2/a_33_44# tb1 0.01fF
C41 g32 t32 0.21fF
C42 vdd c3b 1.81fF
C43 xa4/a_6_44# t32 0.07fF
C44 c1b c1 0.27fF
C45 g32 tb3 0.17fF
C46 tb2 gb2 0.06fF
C47 tb2 t32 0.12fF
C48 xo2_2/a_33_44# c2 0.03fF
C49 vdd a0 0.34fF
C50 a0 xm_2/a_17_44# 0.02fF
C51 c2 gb2 0.11fF
C52 c2 t32 0.37fF
C53 g32 c4b 0.05fF
C54 xa4/a_6_44# c4b 0.03fF
C55 g32 xa4/a_6_44# 0.01fF
C56 c1 g21 0.25fF
C57 tb3 c2 0.09fF
C58 g21 xa3/a_6_44# 0.01fF
C59 c1b c3b 0.11fF
C60 xm_3/a_49_44# c0 0.01fF
C61 c1b vdd 1.66fF
C62 c0b c0 0.01fF
C63 c1b a0 0.34fF
C64 xm_3/a_17_44# a0 0.02fF
C65 xm/a_49_44# c0 0.01fF
C66 tb2 tb1 0.11fF
C67 vdd b0 0.26fF
C68 c4b c2 0.33fF
C69 c1b xo2/a_33_44# 0.01fF
C70 g32 c2 0.12fF
C71 xa4/a_6_44# c2 0.26fF
C72 b0 a0 0.42fF
C73 b0 xm_2/a_17_44# 0.02fF
C74 xg21/a_33_44# gb1 0.01fF
C75 g21 c3b 0.41fF
C76 xg21/a_33_44# g21 0.02fF
C77 tb2 c2 0.45fF
C78 c2 tb1 0.25fF
C79 vdd gb1 1.05fF
C80 vdd g21 2.66fF
C81 t21 tb1 0.06fF
C82 xm/a_17_44# a0 0.01fF
C83 c1b b0 0.12fF
C84 xm_3/a_17_44# b0 0.01fF
C85 xa3_2/a_6_44# t21 0.01fF
C86 c2b c4b 0.01fF
C87 xg32/a_33_44# gb2 0.01fF
C88 tb3 xt32/a_17_44# 0.01fF
C89 c1b gb1 0.05fF
C90 vdd gb2 0.59fF
C91 c3b c3 0.29fF
C92 c1b g21 0.11fF
C93 vdd t32 1.51fF
C94 tb2 xt21/a_17_44# 0.01fF
C95 tb3 xg32/a_33_44# 0.02fF
C96 vdd c3 0.45fF
C97 tb3 vdd 0.13fF
C98 vdd c0 2.77fF
C99 tb1 xt21/a_17_44# 0.01fF
C100 a0 c0 0.40fF
C101 a0 xm_2/a_49_44# 0.02fF
C102 xm/a_17_44# b0 0.02fF
C103 c2b c2 0.01fF
C104 xa3_2/a_6_44# c1 0.29fF
C105 c1b xo2_2/a_33_44# 0.01fF
C106 t21 c1 0.14fF
C107 g21 gb1 0.49fF
C108 t21 xa3/a_6_44# 0.02fF
C109 g32 xg32/a_33_44# 0.02fF
C110 vdd c4b 0.19fF
C111 g32 vdd 0.58fF
C112 tb2 xt32/a_17_44# 0.01fF
C113 xg21/a_33_44# tb2 0.02fF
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
C0 d a_6_44# 0.06fF
C1 a_6_44# vdd 0.09fF
C2 a_6_44# b 0.06fF
C3 a a_6_44# 0.06fF
C4 d vdd 0.06fF
C5 vdd b 0.06fF
C6 a vdd 0.06fF
C7 a_6_44# y 0.09fF
C8 c a_6_44# 0.06fF
C9 d y 0.12fF
C10 y vdd 0.05fF
C11 c vdd 0.06fF
C12 y b 0.07fF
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
C0 tb2 xc/t32 0.10fF
C1 pb2 tb2 0.11fF
C2 p0 pb0 0.21fF
C3 gb2 pb2 0.11fF
C4 xc/c4b c2b 0.05fF
C5 p1 b1 0.03fF
C6 a0 c1b 0.13fF
C7 c3 c1b 0.05fF
C8 c0 tb3 0.05fF
C9 tb3 b0 0.05fF
C10 vdd gb1 0.07fF
C11 c0b b0 0.05fF
C12 c0b c0 1.09fF
C13 vdd xpg0/tb -0.02fF
C14 vdd p2 0.45fF
C15 tb1 tb3 0.35fF
C16 p1 c1 0.05fF
C17 p0 xpg0/tb 0.09fF
C18 xpg0/xt/a_17_44# a0 0.00fF
C19 tb1 c1 0.05fF
C20 gb3 c1b 0.05fF
C21 p3 tb3 0.09fF
C22 c2 gb3 0.05fF
C23 s2 p2 0.01fF
C24 xc/g32 tb3 0.11fF
C25 xc/xg32/a_33_44# tb3 0.00fF
C26 vdd tb3 0.24fF
C27 s1 c1 0.09fF
C28 c0b vdd 0.65fF
C29 a0 pb3 0.05fF
C30 c3b tb3 0.05fF
C31 pb3 c3 0.11fF
C32 c0b c3b 0.05fF
C33 vdd c1 0.43fF
C34 c2b c1b 0.05fF
C35 c2 c1b 0.05fF
C36 c0b p0 0.05fF
C37 c2 c2b 1.12fF
C38 xc/xm/a_17_44# b0 0.00fF
C39 tb2 gb3 0.05fF
C40 c3b c1 0.10fF
C41 s3 c3 0.09fF
C42 gb2 gb3 0.05fF
C43 vdd xc/t32 -0.06fF
C44 vdd pb2 0.65fF
C45 xs1/xx/a_6_44# c1b 0.07fF
C46 a0 b0 0.11fF
C47 a0 c0 1.11fF
C48 p3 b3 0.02fF
C49 c3 b0 1.08fF
C50 c0 c3 0.05fF
C51 xs2/xx/a_6_44# c2b 0.07fF
C52 xs2/xx/a_6_44# c2 0.07fF
C53 gb1 tb3 0.05fF
C54 b2 p2 0.02fF
C55 xs3/xx/a_6_44# c3 0.07fF
C56 p3 c3 0.05fF
C57 gb1 c1 0.05fF
C58 tb2 c1b 0.05fF
C59 tb2 c2b 0.11fF
C60 c2 tb2 0.16fF
C61 gb2 c1b 0.05fF
C62 gb2 c2b 0.11fF
C63 c2 gb2 0.11fF
C64 c0 gb3 0.05fF
C65 gb3 b0 0.61fF
C66 c0 xs0/xx/a_6_44# 0.07fF
C67 xpg0/xp/a_6_44# p0 0.06fF
C68 pb2 p2 0.21fF
C69 tb1 gb3 0.05fF
C70 vdd a0 0.39fF
C71 vdd c3 0.52fF
C72 a0 c3b 0.05fF
C73 pb1 c2b 0.11fF
C74 c3b c3 1.31fF
C75 pb1 c2 0.11fF
C76 tb2 xc/xt32/a_17_44# 0.00fF
C77 xc/xa3/a_6_44# c1 0.02fF
C78 c0b tb3 0.05fF
C79 pb1 xs1/xx/a_6_44# 0.07fF
C80 p1 c1b 0.12fF
C81 c1b b0 0.05fF
C82 c0 c1b 0.11fF
C83 p1 c2b 0.11fF
C84 c1 tb3 0.05fF
C85 c2 p1 0.11fF
C86 gb2 tb2 1.35fF
C87 gb3 xc/g32 0.12fF
C88 tb1 c1b 0.05fF
C89 tb1 c2b 0.05fF
C90 c2 tb1 0.51fF
C91 xs1/xx/a_6_44# p1 0.07fF
C92 vdd gb3 0.42fF
C93 xpg1/xp/a_6_44# p1 0.04fF
C94 xc/t32 tb3 0.05fF
C95 gb3 c3b 0.05fF
C96 pb0 xs0/xx/a_6_44# 0.07fF
C97 pb1 tb2 0.11fF
C98 p0 xs0/xx/a_6_44# 0.01fF
C99 xpg0/xt/a_17_44# b0 0.00fF
C100 pb1 gb2 0.11fF
C101 s1 c1b 0.01fF
C102 tb2 p1 0.11fF
C103 gb2 p1 0.11fF
C104 vdd c1b 0.26fF
C105 vdd c2b 0.65fF
C106 c2 xc/xg32/a_33_44# -0.00fF
C107 vdd c2 0.42fF
C108 c0 s0 0.09fF
C109 tb1 tb2 0.05fF
C110 p3 xpg3/xp/a_6_44# 0.06fF
C111 gb3 gb1 0.29fF
C112 gb2 tb1 0.05fF
C113 c3b c1b 0.72fF
C114 a0 tb3 0.74fF
C115 pb3 b0 0.11fF
C116 c0b a0 0.05fF
C117 c3 tb3 0.05fF
C118 c0b c3 0.05fF
C119 pb1 p1 0.21fF
C120 vdd xc/g21 -0.02fF
C121 c2b s2 0.01fF
C122 c2 s2 0.09fF
C123 pb1 tb1 0.11fF
C124 c0 b0 0.05fF
C125 pb3 xs3/xx/a_6_44# 0.07fF
C126 gb1 c1b 0.05fF
C127 p3 pb3 0.21fF
C128 vdd tb2 0.24fF
C129 c2b gb1 0.68fF
C130 c2 gb1 0.05fF
C131 tb1 p1 0.37fF
C132 vdd gb2 0.07fF
C133 c2b p2 0.12fF
C134 c2 p2 0.05fF
C135 gb3 tb3 1.60fF
C136 c0b gb3 0.05fF
C137 p3 s3 0.01fF
C138 c0b xs0/xx/a_6_44# 0.07fF
C139 p3 b0 0.31fF
C140 vdd pb3 0.65fF
C141 gb3 c1 0.05fF
C142 s0 p0 0.01fF
C143 pb1 vdd 0.65fF
C144 xs2/xx/a_6_44# p2 0.07fF
C145 pb3 c3b 0.11fF
C146 p1 s1 0.01fF
C147 gb3 xc/t32 0.05fF
C148 xpg2/xp/a_6_44# p2 0.06fF
C149 xc/xm/a_17_44# a0 0.00fF
C150 tb2 gb1 0.94fF
C151 s3 c3b 0.01fF
C152 vdd p1 0.27fF
C153 vdd b0 0.39fF
C154 vdd c0 0.30fF
C155 tb3 c1b 0.05fF
C156 gb2 gb1 0.05fF
C157 p3 xs3/xx/a_6_44# 0.07fF
C158 tb2 p2 0.41fF
C159 c2 tb3 0.05fF
C160 c3b b0 0.05fF
C161 gb2 p2 0.11fF
C162 c0 c3b 0.05fF
C163 a0 c3 0.05fF
C164 vdd tb1 0.05fF
C165 c1 c1b 0.73fF
C166 c0 p0 0.05fF
C167 p0 b0 0.02fF
C168 c2b c1 0.05fF
C169 c2 c1 0.05fF
C170 pb1 gb1 0.11fF
C171 vdd p3 0.45fF
C172 xs1/xx/a_6_44# c1 0.07fF
C173 c2 xc/t32 -0.00fF
C174 xs3/xx/a_6_44# c3b 0.07fF
C175 p3 c3b 0.05fF
C176 c1 xc/g21 0.05fF
C177 a0 gb3 0.05fF
C178 p1 gb1 0.11fF
C179 vdd xc/g32 -0.00fF
C180 xpg0/tb b0 0.02fF
C181 gb3 c3 0.05fF
C182 tb2 tb3 0.05fF
C183 gb2 tb3 0.05fF
C184 xs2/xx/a_6_44# pb2 0.07fF
C185 tb1 gb1 0.05fF
C186 c0b s0 0.01fF
C187 vdd c3b 0.26fF
C188 vdd pb0 0.65fF
C189 tb2 c1 0.05fF
C190 gb2 c1 0.05fF
C191 vdd p0 0.31fF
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

.subckt simd8_pex a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode s0 s1 s2 s3
+ s4 s5 s6 s7 c4 c8 vdd gnd
Xxg c4 mode cin1 vdd gnd xg/nb xg/mb cgate
Xxhi a4 a5 a6 a7 b4 b5 b6 b7 cin1 s4 s5 s6 s7 c8 vdd gnd xhi/c1b xhi/c3b xhi/c2b xhi/tb1
+ xhi/tb2 xhi/gb1 xhi/tb3 xhi/c1 xhi/gb2 xhi/c2 xhi/gb3 xhi/c3 xhi/xc/c4b cla4
Xxlo a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 c4 vdd gnd xlo/c1b xlo/c3b xlo/c2b xlo/tb1
+ xlo/tb2 xlo/gb1 xlo/tb3 xlo/c1 xlo/gb2 xlo/c2 xlo/gb3 xlo/c3 xlo/xc/c4b cla4
C0 c4 xlo/tb2 0.05fF
C1 cin1 xhi/c3 0.06fF
C2 xg/nb c4 0.08fF
C3 vdd c4 0.83fF
C4 cin1 xhi/c3b 0.06fF
C5 cin1 gnd 0.00fF
C6 cin1 xhi/tb3 0.06fF
C7 xlo/c2 c4 0.05fF
C8 cin1 b4 0.18fF
C9 xlo/c2 vdd 0.00fF
C10 xlo/gb1 c4 0.05fF
C11 c4 xlo/c1 0.58fF
C12 xlo/tb1 c4 0.05fF
C13 xhi/gb3 cin1 0.06fF
C14 xg/nb cin1 0.07fF
C15 xlo/xc/c4b c4 0.11fF
C16 cin1 vdd 2.76fF
C17 cin1 xhi/c1b 0.45fF
C18 c4 xlo/c2b 0.05fF
C19 xlo/c1b c4 0.05fF
C20 c4 xg/mb 0.11fF
C21 gnd c4 0.02fF
C22 cin1 a4 0.18fF
C23 vdd xg/mb -0.00fF
C24 gnd vdd 0.16fF
C25 xlo/gb2 c4 0.05fF
C26 s3 Gnd 0.06fF
C27 s2 Gnd 0.06fF
C28 s1 Gnd -0.05fF
C29 s0 Gnd 0.06fF
C30 cin Gnd 0.09fF
C31 a0 Gnd 0.09fF
C32 b0 Gnd 0.09fF
C33 gnd Gnd 0.36fF
C34 c4 Gnd 0.42fF
C35 vdd Gnd 108.01fF
C36 b3 Gnd 0.09fF
C37 a3 Gnd 0.09fF
C38 b2 Gnd 0.09fF
C39 a2 Gnd 0.09fF
C40 b1 Gnd 0.09fF
C41 a1 Gnd 0.09fF
C42 s7 Gnd 0.06fF
C43 s6 Gnd 0.06fF
C44 s5 Gnd -0.05fF
C45 s4 Gnd 0.06fF
C46 cin1 Gnd 0.19fF
C47 a4 Gnd 0.09fF
C48 b4 Gnd 0.09fF
C49 c8 Gnd 0.09fF
C50 b7 Gnd 0.09fF
C51 a7 Gnd 0.09fF
C52 b6 Gnd 0.09fF
C53 a6 Gnd 0.09fF
C54 b5 Gnd 0.09fF
C55 a5 Gnd 0.09fF
C56 mode Gnd 0.09fF
.ends

