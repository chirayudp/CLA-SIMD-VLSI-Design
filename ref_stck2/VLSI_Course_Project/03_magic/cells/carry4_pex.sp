* NGSPICE file created from carry4.ext - technology: scmos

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
C0 c y 0.06fF
C1 a_17_10# b 0.06fF
C2 vdd a 0.06fF
C3 vdd b 0.06fF
C4 a y 0.13fF
C5 b y 0.12fF
C6 a_17_10# y 0.09fF
C7 a_17_10# gnd 0.37fF
C8 vdd y 0.11fF
C9 c vdd 0.06fF
C10 a_17_10# a 0.06fF
C11 a_17_10# Gnd 0.03fF
C12 gnd Gnd 0.08fF
C13 y Gnd 0.13fF
C14 c Gnd 0.23fF
C15 b Gnd 0.26fF
C16 a Gnd 0.26fF
C17 vdd Gnd 2.65fF
.ends

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 a y 0.07fF
C1 vdd y 0.02fF
C2 a vdd 0.06fF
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
C2 y a_6_44# 0.05fF
C3 vdd c 0.06fF
C4 a_6_44# a 0.06fF
C5 a_6_44# b 0.06fF
C6 y b 0.13fF
C7 c y 0.05fF
C8 vdd a_6_44# 0.23fF
C9 vdd y 0.05fF
C10 gnd Gnd 0.08fF
C11 y Gnd 0.12fF
C12 c Gnd 0.26fF
C13 b Gnd 0.26fF
C14 a Gnd 0.23fF
C15 vdd Gnd 2.65fF
C16 a_6_44# Gnd 0.00fF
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
C1 c b 0.00fF
C2 c a 0.00fF
C3 gnd b 0.64fF
C4 a_49_44# b 0.09fF
C5 a gnd 0.01fF
C6 c vdd 0.06fF
C7 a_49_44# a 0.09fF
C8 a_49_10# gnd 0.02fF
C9 a_49_44# vdd 0.10fF
C10 a_17_10# b 0.01fF
C11 a y 0.11fF
C12 a_17_10# a 0.01fF
C13 a b 0.06fF
C14 vdd y 0.07fF
C15 vdd b 0.13fF
C16 c y 0.05fF
C17 a_49_10# b 0.18fF
C18 vdd a 0.13fF
C19 a_49_10# Gnd 0.10fF
C20 gnd Gnd 0.29fF
C21 y Gnd 0.08fF
C22 c Gnd 0.26fF
C23 a Gnd 0.34fF
C24 b Gnd 0.45fF
C25 vdd Gnd 3.97fF
C26 a_49_44# Gnd 0.00fF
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
C1 y a 0.09fF
C2 y vdd 0.02fF
C3 b vdd 0.06fF
C4 y b 0.16fF
C5 y gnd 0.05fF
C6 gnd Gnd 0.09fF
C7 y Gnd 0.20fF
C8 b Gnd 0.26fF
C9 a Gnd 0.23fF
C10 vdd Gnd 1.99fF
.ends

.subckt carry4_pex a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd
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
C0 xo2/a_33_44# tb1 0.01fF
C1 xg21/a_33_44# g21 0.02fF
C2 vdd c2 0.67fF
C3 tb3 gb2 0.06fF
C4 c2 c1b 0.33fF
C5 a0 xm/a_49_44# 0.02fF
C6 xt32/a_17_44# tb2 0.01fF
C7 c2 tb2 0.45fF
C8 vdd g32 0.58fF
C9 xm/a_49_44# c0 0.01fF
C10 c2 t32 0.37fF
C11 xt21/a_17_44# tb1 0.01fF
C12 c2 c2b 0.01fF
C13 g32 t32 0.21fF
C14 xg21/a_33_44# tb2 0.02fF
C15 tb1 xo2_2/a_33_44# 0.01fF
C16 c1 xa3/a_6_44# 0.12fF
C17 xm_2/a_17_44# a0 0.02fF
C18 g21 tb1 0.16fF
C19 a0 xm_2/a_49_44# 0.02fF
C20 xm_2/a_49_44# c0 0.01fF
C21 c1 xa3_2/a_6_44# 0.29fF
C22 g21 gb2 0.07fF
C23 c3b xa3/a_6_44# 0.07fF
C24 vdd tb1 0.58fF
C25 a0 xm_3/a_17_44# 0.02fF
C26 xa4/a_6_44# t32 0.07fF
C27 tb1 c1b 0.30fF
C28 xt32/a_17_44# c2 0.01fF
C29 tb1 tb2 0.11fF
C30 g21 xa3/a_6_44# 0.01fF
C31 g21 gb1 0.49fF
C32 xg32/a_33_44# c2 0.01fF
C33 c3b c1 0.39fF
C34 c3b xa3_2/a_6_44# 0.07fF
C35 c3b c3 0.29fF
C36 vdd gb2 0.59fF
C37 c2 g32 0.12fF
C38 xg32/a_33_44# g32 0.02fF
C39 gb2 tb2 0.06fF
C40 g21 c1 0.25fF
C41 g21 xa3_2/a_6_44# 0.01fF
C42 gb2 t32 0.05fF
C43 vdd tb3 0.13fF
C44 xg21/a_33_44# c2 0.01fF
C45 gb1 vdd 1.05fF
C46 vdd b0 0.26fF
C47 gb1 c1b 0.05fF
C48 c1b b0 0.12fF
C49 gb1 tb2 0.17fF
C50 vdd c4b 0.19fF
C51 vdd c1 0.70fF
C52 xo2/a_33_44# c1b 0.01fF
C53 vdd c3 0.45fF
C54 c3b g21 0.41fF
C55 c1 c1b 0.27fF
C56 tb1 t21 0.06fF
C57 xo2/a_33_44# tb2 0.01fF
C58 c4b t32 0.06fF
C59 c2 xa4/a_6_44# 0.26fF
C60 xm/a_17_44# b0 0.02fF
C61 a0 b0 0.42fF
C62 c2b c4b 0.01fF
C63 xa4/a_6_44# g32 0.01fF
C64 c0 b0 0.11fF
C65 tb1 c2 0.25fF
C66 c3b vdd 1.81fF
C67 xt21/a_17_44# tb2 0.01fF
C68 c3b c1b 0.11fF
C69 c1b xo2_2/a_33_44# 0.01fF
C70 xa3/a_6_44# t21 0.02fF
C71 g21 vdd 2.66fF
C72 xm/a_49_44# b0 0.02fF
C73 c2 gb2 0.11fF
C74 tb2 xo2_2/a_33_44# 0.01fF
C75 g21 c1b 0.11fF
C76 xg32/a_33_44# gb2 0.01fF
C77 g21 tb2 0.18fF
C78 xt32/a_17_44# tb3 0.01fF
C79 gb2 g32 0.18fF
C80 c1 t21 0.14fF
C81 tb3 c2 0.09fF
C82 xa3_2/a_6_44# t21 0.01fF
C83 tb3 xg32/a_33_44# 0.02fF
C84 gb1 c2 0.30fF
C85 vdd c1b 1.66fF
C86 tb3 g32 0.17fF
C87 c2 c4b 0.33fF
C88 vdd tb2 0.34fF
C89 xo2/a_33_44# c2 0.04fF
C90 xm_2/a_17_44# b0 0.02fF
C91 c1b tb2 0.11fF
C92 vdd t32 1.51fF
C93 xm_2/a_49_44# b0 0.02fF
C94 g32 c4b 0.05fF
C95 xg21/a_33_44# gb1 0.01fF
C96 c3b t21 0.08fF
C97 tb2 t32 0.12fF
C98 vdd a0 0.34fF
C99 c4 c4b 0.01fF
C100 a0 c1b 0.34fF
C101 c0b c0 0.01fF
C102 g21 t21 0.06fF
C103 vdd c0 2.77fF
C104 xm_3/a_17_44# b0 0.01fF
C105 c1b c0 0.37fF
C106 c2 xo2_2/a_33_44# 0.03fF
C107 xm_3/a_49_44# c0 0.01fF
C108 xm/a_17_44# a0 0.01fF
C109 g21 c2 0.28fF
C110 vdd t21 0.24fF
C111 xa4/a_6_44# c4b 0.03fF
C112 a0 c0 0.40fF
C113 gb1 tb1 0.14fF
C114 c0 0 0.31fF
C115 a0 0 -0.16fF
C116 b0 0 0.44fF
C117 g32 0 0.61fF
C118 gb3 0 0.09fF
C119 gb2 0 0.49fF
C120 tb3 0 0.13fF
C121 gb1 0 0.39fF
C122 t32 0 0.35fF
C123 tb2 0 0.60fF
C124 c4b 0 0.29fF
C125 c3b 0 0.36fF
C126 g21 0 0.15fF
C127 c1 0 0.68fF
C128 t21 0 0.61fF
C129 gnd 0 0.32fF
C130 c4 0 0.09fF
C131 vdd 0 4.14fF
C132 c3 0 -0.76fF
C133 c2b 0 0.09fF
C134 c2 0 0.62fF
C135 c0b 0 0.09fF
C136 c1b 0 0.45fF
C137 tb1 0 0.88fF
.ends

