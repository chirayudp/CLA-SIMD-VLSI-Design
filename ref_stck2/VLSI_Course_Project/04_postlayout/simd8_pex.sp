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
C0 y vdd 0.09fF
C1 b y 0.13fF
C2 b vdd 0.06fF
C3 y a 0.06fF
C4 vdd a 0.06fF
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
C0 c4 mb 0.00fF
C1 mb mode 0.01fF
C2 nb vdd 0.34fF
C3 cin1 nb 0.01fF
C4 mb vdd 0.23fF
C5 mb nb 0.12fF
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
C0 a a_6_44# 0.06fF
C1 vdd y 0.05fF
C2 b a_6_44# 0.06fF
C3 a vdd 0.06fF
C4 vdd b 0.06fF
C5 vdd a_6_44# 0.23fF
C6 vdd c 0.06fF
C7 b y 0.13fF
C8 y a_6_44# 0.05fF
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
C0 b y 0.16fF
C1 b vdd 0.06fF
C2 vdd y 0.02fF
C3 a y 0.09fF
C4 a vdd 0.06fF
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
C0 tb xp/a_6_44# 0.01fF
C1 p xp/a_6_44# 0.02fF
C2 p tb 0.10fF
C3 vdd a 0.14fF
C4 a xp/a_6_44# 0.01fF
C5 a tb 0.06fF
C6 a p 0.01fF
C7 vdd b 0.11fF
C8 b xp/a_6_44# 0.25fF
C9 b tb 0.22fF
C10 a xt/a_17_44# 0.02fF
C11 p b 0.12fF
C12 pb p 0.01fF
C13 a b 0.12fF
C14 vdd tb 0.92fF
C15 xt/a_17_44# b 0.01fF
C16 vdd p 0.18fF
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
C0 xt/a_17_44# b 0.02fF
C1 vdd b 0.72fF
C2 vdd p 0.19fF
C3 xp/a_6_44# b 0.21fF
C4 pb p 0.01fF
C5 vdd tb 1.54fF
C6 xp/a_6_44# p 0.02fF
C7 a b 0.53fF
C8 p a 0.01fF
C9 tb xp/a_6_44# 0.01fF
C10 tb a 0.12fF
C11 xt_2/a_17_44# a 0.02fF
C12 vdd gb 1.04fF
C13 p b 0.12fF
C14 tb b 0.44fF
C15 tb p 0.10fF
C16 a gb 0.26fF
C17 a xt/a_17_44# 0.02fF
C18 vdd a 0.46fF
C19 xt_2/a_17_44# b 0.02fF
C20 xp/a_6_44# a 0.01fF
C21 b gb 0.47fF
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
C0 a a_17_10# 0.06fF
C1 b a_17_10# 0.06fF
C2 gnd a_17_10# 0.37fF
C3 a vdd 0.06fF
C4 b vdd 0.06fF
C5 a y 0.13fF
C6 y b 0.12fF
C7 c vdd 0.06fF
C8 y c 0.06fF
C9 y a_17_10# 0.09fF
C10 y vdd 0.11fF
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
C0 a_49_10# b 0.18fF
C1 vdd b 0.13fF
C2 c b 0.00fF
C3 a gnd 0.01fF
C4 a_49_44# a 0.09fF
C5 a_49_10# gnd 0.02fF
C6 a_17_10# b 0.01fF
C7 a_49_10# a 0.22fF
C8 vdd a 0.13fF
C9 vdd a_49_44# 0.10fF
C10 c a 0.00fF
C11 a y 0.11fF
C12 b gnd 0.64fF
C13 vdd c 0.06fF
C14 b a 0.06fF
C15 a_49_44# b 0.09fF
C16 vdd y 0.07fF
C17 a_17_10# a 0.01fF
C18 c y 0.05fF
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
C0 xm_2/a_17_44# a0 0.02fF
C1 xm_3/a_17_44# a0 0.02fF
C2 b0 xm/a_17_44# 0.02fF
C3 tb1 xo2/a_33_44# 0.01fF
C4 xm/a_49_44# b0 0.02fF
C5 c1 c3b 0.39fF
C6 vdd tb2 0.34fF
C7 t21 c3b 0.08fF
C8 c2 vdd 0.67fF
C9 vdd tb3 0.13fF
C10 vdd a0 0.34fF
C11 c1b vdd 1.66fF
C12 xg21/a_33_44# tb2 0.02fF
C13 c2 xg21/a_33_44# 0.01fF
C14 xa3_2/a_6_44# c3b 0.07fF
C15 g21 c3b 0.41fF
C16 vdd c3 0.45fF
C17 c1b c1 0.27fF
C18 xm/a_49_44# c0 0.01fF
C19 c4b c4 0.01fF
C20 c0 b0 0.11fF
C21 c2 xg32/a_33_44# 0.01fF
C22 tb1 xt21/a_17_44# 0.01fF
C23 xg32/a_33_44# tb3 0.02fF
C24 tb2 t32 0.12fF
C25 gb1 tb2 0.17fF
C26 xa3/a_6_44# c1 0.12fF
C27 c2 t32 0.37fF
C28 xa3/a_6_44# t21 0.02fF
C29 tb2 g21 0.18fF
C30 tb2 gb2 0.06fF
C31 gb1 c2 0.30fF
C32 c2 g21 0.28fF
C33 c2 gb2 0.11fF
C34 tb3 gb2 0.06fF
C35 c1b gb1 0.05fF
C36 c2 c4b 0.33fF
C37 g32 c2 0.12fF
C38 c4b c2b 0.01fF
C39 vdd c1 0.70fF
C40 g32 tb3 0.17fF
C41 c1b g21 0.11fF
C42 vdd t21 0.24fF
C43 xa4/a_6_44# t32 0.07fF
C44 xt32/a_17_44# tb2 0.01fF
C45 tb2 xo2/a_33_44# 0.01fF
C46 xt32/a_17_44# c2 0.01fF
C47 xt32/a_17_44# tb3 0.01fF
C48 c2 xo2/a_33_44# 0.04fF
C49 a0 xm/a_17_44# 0.01fF
C50 xa4/a_6_44# c4b 0.03fF
C51 xa3/a_6_44# g21 0.01fF
C52 g32 xa4/a_6_44# 0.01fF
C53 tb1 xo2_2/a_33_44# 0.01fF
C54 c1b xo2/a_33_44# 0.01fF
C55 c0b c0 0.01fF
C56 xm/a_49_44# a0 0.02fF
C57 c1 t21 0.14fF
C58 vdd t32 1.51fF
C59 tb1 tb2 0.11fF
C60 b0 a0 0.42fF
C61 gb1 vdd 1.05fF
C62 tb1 c2 0.25fF
C63 vdd g21 2.66fF
C64 vdd gb2 0.59fF
C65 c1b b0 0.12fF
C66 xm_3/a_49_44# c0 0.01fF
C67 b0 xm_2/a_49_44# 0.02fF
C68 vdd c4b 0.19fF
C69 g32 vdd 0.58fF
C70 c1b tb1 0.30fF
C71 xm_2/a_17_44# b0 0.02fF
C72 xm_3/a_17_44# b0 0.01fF
C73 gb1 xg21/a_33_44# 0.01fF
C74 xg21/a_33_44# g21 0.02fF
C75 xa3_2/a_6_44# c1 0.29fF
C76 xa3_2/a_6_44# t21 0.01fF
C77 c1 g21 0.25fF
C78 t21 g21 0.06fF
C79 tb2 xt21/a_17_44# 0.01fF
C80 vdd b0 0.26fF
C81 c0 a0 0.40fF
C82 tb1 vdd 0.58fF
C83 xg32/a_33_44# gb2 0.01fF
C84 c1b c0 0.37fF
C85 g32 xg32/a_33_44# 0.02fF
C86 c0 xm_2/a_49_44# 0.01fF
C87 t32 gb2 0.05fF
C88 xa3_2/a_6_44# g21 0.01fF
C89 gb1 g21 0.49fF
C90 t32 c4b 0.06fF
C91 g32 t32 0.21fF
C92 gb2 g21 0.07fF
C93 g32 gb2 0.18fF
C94 c1b c3b 0.11fF
C95 tb1 t21 0.06fF
C96 xo2_2/a_33_44# tb2 0.01fF
C97 g32 c4b 0.05fF
C98 c2 xo2_2/a_33_44# 0.03fF
C99 vdd c0 2.77fF
C100 c2 tb2 0.45fF
C101 xa3/a_6_44# c3b 0.07fF
C102 c1b xo2_2/a_33_44# 0.01fF
C103 c3 c3b 0.29fF
C104 c2 c2b 0.01fF
C105 c2 tb3 0.09fF
C106 c1b tb2 0.11fF
C107 gb1 tb1 0.14fF
C108 c1b c2 0.33fF
C109 vdd c3b 1.81fF
C110 tb1 g21 0.16fF
C111 c1b a0 0.34fF
C112 a0 xm_2/a_49_44# 0.02fF
C113 c2 xa4/a_6_44# 0.26fF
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
C0 vdd a 0.06fF
C1 y a_6_44# 0.09fF
C2 b y 0.07fF
C3 vdd y 0.05fF
C4 b a_6_44# 0.06fF
C5 vdd a_6_44# 0.09fF
C6 y d 0.12fF
C7 c a_6_44# 0.06fF
C8 b vdd 0.06fF
C9 a_6_44# d 0.06fF
C10 c vdd 0.06fF
C11 a a_6_44# 0.06fF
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
C0 gb3 gb1 0.29fF
C1 p3 xpg3/xp/a_6_44# 0.06fF
C2 pb0 xs0/xx/a_6_44# 0.07fF
C3 c2b c1b 0.05fF
C4 c2 c1b 0.05fF
C5 vdd pb2 0.65fF
C6 gb3 tb1 0.05fF
C7 xs1/xx/a_6_44# c1b 0.07fF
C8 p0 xpg0/tb 0.09fF
C9 vdd c2b 0.65fF
C10 c2 xc/xg32/a_33_44# -0.00fF
C11 vdd c2 0.42fF
C12 c0 s0 0.09fF
C13 s3 p3 0.01fF
C14 gb3 tb3 1.60fF
C15 a0 tb3 0.74fF
C16 c0b gb3 0.05fF
C17 c3 tb3 0.05fF
C18 c0b a0 0.05fF
C19 gb3 gb2 0.05fF
C20 p0 xs0/xx/a_6_44# 0.01fF
C21 tb2 pb2 0.11fF
C22 c0b c3 0.05fF
C23 a0 pb3 0.05fF
C24 vdd xc/g21 -0.02fF
C25 pb3 c3 0.11fF
C26 gb3 c1 0.05fF
C27 c2b s2 0.01fF
C28 c2 s2 0.09fF
C29 c2b tb2 0.11fF
C30 gb3 xc/t32 0.05fF
C31 p2 pb2 0.21fF
C32 c2 tb2 0.16fF
C33 c0 b0 0.05fF
C34 a0 xpg0/xt/a_17_44# 0.00fF
C35 s3 c3b 0.01fF
C36 c2b gb1 0.68fF
C37 c2 gb1 0.05fF
C38 b1 p1 0.03fF
C39 p2 c2b 0.12fF
C40 c0b xs0/xx/a_6_44# 0.07fF
C41 c2 p2 0.05fF
C42 p3 b0 0.31fF
C43 c2b tb1 0.05fF
C44 c2 tb1 0.51fF
C45 xc/xt32/a_17_44# tb2 0.00fF
C46 c1b b0 0.05fF
C47 c0 c1b 0.11fF
C48 pb1 vdd 0.65fF
C49 xs2/xx/a_6_44# p2 0.07fF
C50 gb2 pb2 0.11fF
C51 b3 p3 0.02fF
C52 xs3/xx/a_6_44# p3 0.07fF
C53 xc/xm/a_17_44# a0 0.00fF
C54 vdd b0 0.39fF
C55 vdd c0 0.30fF
C56 a0 gb3 0.05fF
C57 c2 tb3 0.05fF
C58 gb3 c3 0.05fF
C59 c3b b0 0.05fF
C60 a0 c3 0.05fF
C61 c0 c3b 0.05fF
C62 c2b gb2 0.11fF
C63 c2 gb2 0.11fF
C64 c2b p1 0.11fF
C65 c2 p1 0.11fF
C66 c2b c1 0.05fF
C67 c2 c1 0.05fF
C68 c1b s1 0.01fF
C69 s0 p0 0.01fF
C70 pb1 tb2 0.11fF
C71 vdd p3 0.45fF
C72 xs1/xx/a_6_44# p1 0.07fF
C73 pb1 gb1 0.11fF
C74 c3b p3 0.05fF
C75 xs1/xx/a_6_44# c1 0.07fF
C76 c2 xc/t32 -0.00fF
C77 vdd c1b 0.26fF
C78 xs3/xx/a_6_44# c3b 0.07fF
C79 c1b c3b 0.72fF
C80 c1 xc/g21 0.05fF
C81 vdd xc/g32 -0.00fF
C82 pb1 tb1 0.11fF
C83 c0 p0 0.05fF
C84 p0 b0 0.02fF
C85 c0b s0 0.01fF
C86 vdd c3b 0.26fF
C87 xpg1/xp/a_6_44# p1 0.04fF
C88 vdd pb0 0.65fF
C89 c1b tb2 0.05fF
C90 gb1 c1b 0.05fF
C91 xc/c4b c2b 0.05fF
C92 c2 gb3 0.05fF
C93 pb1 gb2 0.11fF
C94 pb1 p1 0.21fF
C95 vdd tb2 0.24fF
C96 tb3 b0 0.05fF
C97 c0 tb3 0.05fF
C98 c1b tb1 0.05fF
C99 vdd gb1 0.07fF
C100 c0b b0 0.05fF
C101 c0b c0 1.09fF
C102 pb3 b0 0.11fF
C103 vdd p2 0.45fF
C104 vdd p0 0.31fF
C105 tb3 p3 0.09fF
C106 vdd tb1 0.05fF
C107 p0 pb0 0.21fF
C108 xpg0/xt/a_17_44# b0 0.00fF
C109 pb3 p3 0.21fF
C110 s3 c3 0.09fF
C111 c1b tb3 0.05fF
C112 pb3 xs3/xx/a_6_44# 0.07fF
C113 gb2 c1b 0.05fF
C114 c1b p1 0.12fF
C115 gb1 tb2 0.94fF
C116 p2 s2 0.01fF
C117 tb3 xc/g32 0.11fF
C118 c1b c1 0.73fF
C119 s1 p1 0.01fF
C120 tb3 xc/xg32/a_33_44# 0.00fF
C121 vdd tb3 0.24fF
C122 p2 tb2 0.41fF
C123 s1 c1 0.09fF
C124 c0b vdd 0.65fF
C125 vdd gb2 0.07fF
C126 c3b tb3 0.05fF
C127 vdd pb3 0.65fF
C128 vdd p1 0.27fF
C129 tb2 tb1 0.05fF
C130 c0b c3b 0.05fF
C131 p0 xpg0/xp/a_6_44# 0.06fF
C132 vdd c1 0.43fF
C133 pb3 c3b 0.11fF
C134 gb1 tb1 0.05fF
C135 c2 c2b 1.12fF
C136 xc/xm/a_17_44# b0 0.00fF
C137 c3b c1 0.10fF
C138 xs2/xx/a_6_44# pb2 0.07fF
C139 vdd xc/t32 -0.06fF
C140 c0 gb3 0.05fF
C141 gb3 b0 0.61fF
C142 p2 xpg2/xp/a_6_44# 0.06fF
C143 a0 b0 0.11fF
C144 a0 c0 1.11fF
C145 c0 c3 0.05fF
C146 c3 b0 1.08fF
C147 tb2 tb3 0.05fF
C148 xs2/xx/a_6_44# c2b 0.07fF
C149 xs2/xx/a_6_44# c2 0.07fF
C150 gb1 tb3 0.05fF
C151 gb2 tb2 1.35fF
C152 tb2 p1 0.11fF
C153 xpg0/tb b0 0.02fF
C154 gb1 gb2 0.05fF
C155 gb1 p1 0.11fF
C156 tb2 c1 0.05fF
C157 c3 p3 0.05fF
C158 gb3 c1b 0.05fF
C159 xs3/xx/a_6_44# c3 0.07fF
C160 gb1 c1 0.05fF
C161 c0b p0 0.05fF
C162 a0 c1b 0.13fF
C163 tb3 tb1 0.35fF
C164 p2 gb2 0.11fF
C165 c1b c3 0.05fF
C166 tb2 xc/t32 0.10fF
C167 c0 xs0/xx/a_6_44# 0.07fF
C168 gb2 tb1 0.05fF
C169 tb1 p1 0.37fF
C170 gb3 xc/g32 0.12fF
C171 vdd gb3 0.42fF
C172 c1 tb1 0.05fF
C173 vdd a0 0.39fF
C174 vdd c3 0.52fF
C175 gb3 c3b 0.05fF
C176 a0 c3b 0.05fF
C177 pb1 c2b 0.11fF
C178 c3b c3 1.31fF
C179 pb1 c2 0.11fF
C180 xc/xa3/a_6_44# c1 0.02fF
C181 c0b tb3 0.05fF
C182 gb2 tb3 0.05fF
C183 vdd xpg0/tb -0.02fF
C184 p2 b2 0.02fF
C185 pb1 xs1/xx/a_6_44# 0.07fF
C186 tb3 c1 0.05fF
C187 gb2 p1 0.11fF
C188 gb2 c1 0.05fF
C189 c1 p1 0.05fF
C190 gb3 tb2 0.05fF
C191 xc/t32 tb3 0.05fF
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
C0 xlo/tb1 c4 0.05fF
C1 xlo/gb1 c4 0.05fF
C2 c4 xlo/c1 0.58fF
C3 xg/nb cin1 0.07fF
C4 xg/mb vdd -0.00fF
C5 xhi/tb3 cin1 0.06fF
C6 xlo/xc/c4b c4 0.11fF
C7 a4 cin1 0.18fF
C8 c4 xlo/c2b 0.05fF
C9 cin1 xhi/gb3 0.06fF
C10 vdd cin1 2.76fF
C11 gnd c4 0.02fF
C12 xhi/c3 cin1 0.06fF
C13 xlo/tb2 c4 0.05fF
C14 gnd vdd 0.16fF
C15 xg/nb c4 0.08fF
C16 xlo/gb2 c4 0.05fF
C17 b4 cin1 0.18fF
C18 vdd c4 0.83fF
C19 xhi/c1b cin1 0.45fF
C20 xlo/c1b c4 0.05fF
C21 cin1 xhi/c3b 0.06fF
C22 xlo/c2 c4 0.05fF
C23 gnd cin1 0.00fF
C24 xg/mb c4 0.11fF
C25 xlo/c2 vdd 0.00fF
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

