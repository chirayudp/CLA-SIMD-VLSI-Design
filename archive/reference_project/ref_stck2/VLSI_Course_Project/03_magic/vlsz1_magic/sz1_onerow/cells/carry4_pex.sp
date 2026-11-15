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
C0 y a 0.13fF
C1 a_17_10# a 0.06fF
C2 y vdd 0.11fF
C3 c vdd 0.06fF
C4 c y 0.06fF
C5 vdd b 0.06fF
C6 y a_17_10# 0.09fF
C7 y b 0.12fF
C8 gnd a_17_10# 0.37fF
C9 vdd a 0.06fF
C10 a_17_10# b 0.06fF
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
C1 y vdd 0.02fF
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
C1 b vdd 0.06fF
C2 a a_6_44# 0.06fF
C3 vdd y 0.05fF
C4 vdd c 0.06fF
C5 b y 0.13fF
C6 vdd a_6_44# 0.23fF
C7 b a_6_44# 0.06fF
C8 c y 0.05fF
C9 y a_6_44# 0.05fF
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
C1 vdd b 0.06fF
C2 a y 0.09fF
C3 vdd y 0.02fF
C4 b y 0.16fF
C5 vdd a 0.06fF
C6 gnd Gnd 0.09fF
C7 y Gnd 0.20fF
C8 b Gnd 0.26fF
C9 a Gnd 0.23fF
C10 vdd Gnd 1.99fF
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
C0 b vdd 0.13fF
C1 a_17_10# a 0.01fF
C2 c vdd 0.06fF
C3 gnd a 0.01fF
C4 a y 0.11fF
C5 a a_49_44# 0.09fF
C6 vdd y 0.07fF
C7 b a_49_10# 0.18fF
C8 a_49_44# vdd 0.10fF
C9 a vdd 0.13fF
C10 b c 0.00fF
C11 a_49_10# gnd 0.02fF
C12 b a_17_10# 0.01fF
C13 b gnd 0.64fF
C14 a_49_10# a 0.22fF
C15 c y 0.05fF
C16 b a_49_44# 0.09fF
C17 b a 0.06fF
C18 c a 0.00fF
C19 a_49_10# Gnd 0.10fF
C20 gnd Gnd 0.29fF
C21 y Gnd 0.08fF
C22 c Gnd 0.26fF
C23 a Gnd 0.34fF
C24 b Gnd 0.45fF
C25 vdd Gnd 3.97fF
C26 a_49_44# Gnd 0.00fF
.ends

.subckt carry4_pex a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd
Xxo2 vdd gnd gb1 tb1 c1b c2 xo2/a_33_44# oai21
Xxi0 vdd gnd c0 c0b inv_5_10
Xxi1 vdd gnd c1b c1 inv_5_10
Xxi2 vdd gnd c2 c2b inv_5_10
Xxi3 vdd gnd c3b c3 inv_5_10
Xxi4 vdd gnd c4b c4 inv_5_10
Xxa3 vdd gnd t21 c1 g21 c3b xa3/a_6_44# aoi21
Xxa4 vdd gnd t32 c2 g32 c4b xa4/a_6_44# aoi21
Xxt32 vdd gnd tb3 tb2 t32 xt32/a_17_44# nor2
Xxt21 vdd gnd tb2 tb1 t21 xt21/a_17_44# nor2
Xxg32 vdd gnd gb3 tb3 gb2 g32 xg32/a_33_44# oai21
Xxg21 vdd gnd gb2 tb2 gb1 g21 xg21/a_33_44# oai21
Xxm vdd gnd b0 a0 c0 c1b xm/a_17_44# xm/a_49_44# maj
C0 g32 xg32/a_33_44# 0.02fF
C1 c1b c0 0.14fF
C2 tb3 vdd 0.41fF
C3 c0 vdd 0.16fF
C4 t32 c1 0.13fF
C5 gb1 gb2 0.12fF
C6 xt21/a_17_44# c1 0.01fF
C7 xo2/a_33_44# c1 0.01fF
C8 xg21/a_33_44# gb2 0.01fF
C9 c2b c2 0.01fF
C10 tb2 g21 0.54fF
C11 t32 vdd 0.33fF
C12 c1b xo2/a_33_44# 0.01fF
C13 c2 g21 0.11fF
C14 c3 c3b 0.01fF
C15 tb1 gb2 0.06fF
C16 g32 gb2 0.20fF
C17 tb2 t21 0.05fF
C18 gb1 c1 0.11fF
C19 c1 gb3 0.00fF
C20 tb2 xt32/a_17_44# 0.01fF
C21 c1 xg21/a_33_44# 0.01fF
C22 xa4/a_6_44# g32 0.01fF
C23 c1b gb1 0.12fF
C24 xg32/a_33_44# gb2 0.02fF
C25 gb1 vdd 1.34fF
C26 xa3/a_6_44# c3b 0.07fF
C27 tb2 c2 0.46fF
C28 tb1 c1 0.11fF
C29 c1 g32 0.07fF
C30 c1b b0 0.00fF
C31 c1b tb1 0.06fF
C32 tb3 t21 0.20fF
C33 c4b c2 0.12fF
C34 t32 g21 0.06fF
C35 tb1 vdd 0.61fF
C36 tb3 xt32/a_17_44# 0.01fF
C37 g32 vdd 0.51fF
C38 c1 xg32/a_33_44# 0.01fF
C39 c1 c3b 0.12fF
C40 t32 t21 0.10fF
C41 c3b vdd 0.83fF
C42 tb3 c2 0.09fF
C43 gb1 g21 0.21fF
C44 tb2 t32 0.08fF
C45 g21 xg21/a_33_44# 0.02fF
C46 c1 gb2 0.35fF
C47 tb2 xt21/a_17_44# 0.01fF
C48 c4b t32 0.01fF
C49 xo2/a_33_44# c2 0.02fF
C50 a0 c0 0.00fF
C51 xa3/a_6_44# c1 0.02fF
C52 tb1 g21 0.05fF
C53 g21 g32 0.26fF
C54 vdd gb2 0.40fF
C55 c1b xm/a_49_44# 0.02fF
C56 tb2 gb1 0.05fF
C57 c4b c4 0.01fF
C58 g21 c3b 0.14fF
C59 tb1 t21 0.10fF
C60 t21 g32 0.05fF
C61 gb1 c2 0.18fF
C62 tb2 xg21/a_33_44# 0.01fF
C63 c1b c1 0.22fF
C64 xm/a_17_44# c0 0.01fF
C65 c1 vdd 0.39fF
C66 t21 c3b 0.01fF
C67 tb2 tb1 0.11fF
C68 tb2 g32 0.05fF
C69 c1b vdd 0.43fF
C70 c2 tb1 0.53fF
C71 c2 g32 0.05fF
C72 c4b g32 0.10fF
C73 g21 gb2 0.13fF
C74 xa3/a_6_44# g21 0.01fF
C75 c0 b0 0.00fF
C76 t21 gb2 0.16fF
C77 c0 c0b 0.01fF
C78 tb3 g32 0.10fF
C79 c2b c1 0.01fF
C80 xa3/a_6_44# t21 0.07fF
C81 c1 g21 0.07fF
C82 tb2 gb2 0.11fF
C83 tb3 xg32/a_33_44# 0.01fF
C84 tb1 xt21/a_17_44# 0.01fF
C85 g21 vdd 0.51fF
C86 xo2/a_33_44# tb1 0.01fF
C87 c1 t21 0.11fF
C88 c1 xt32/a_17_44# 0.01fF
C89 gb1 xg21/a_33_44# 0.01fF
C90 c2 xa4/a_6_44# 0.07fF
C91 t32 c3b 0.19fF
C92 c4b xa4/a_6_44# 0.02fF
C93 t21 vdd 1.41fF
C94 tb2 c1 0.17fF
C95 gb1 tb1 0.24fF
C96 c2 c1 0.12fF
C97 tb3 gb2 0.05fF
C98 c1b c2 0.20fF
C99 c0 xm/a_49_44# 0.01fF
C100 tb2 vdd 0.76fF
C101 c2 vdd 0.68fF
C102 c4b vdd 0.19fF
C103 xt21/a_17_44# gb2 0.01fF
C104 xa3/a_6_44# t32 0.16fF
C105 tb3 c1 0.11fF
C106 t32 xa4/a_6_44# 0.14fF
C107 c1b a0 0.00fF
C108 c1b 0 0.08fF
C109 a0 0 0.09fF
C110 b0 0 0.09fF
C111 gb2 0 0.34fF
C112 tb2 0 0.45fF
C113 gb3 0 0.09fF
C114 tb3 0 -0.23fF
C115 g32 0 2.07fF
C116 t32 0 0.26fF
C117 c3b 0 0.40fF
C118 g21 0 1.88fF
C119 t21 0 0.26fF
C120 c4 0 0.09fF
C121 c4b 0 0.41fF
C122 c3 0 0.09fF
C123 c2b 0 0.09fF
C124 c1 0 0.20fF
C125 gnd 0 0.32fF
C126 c0b 0 0.09fF
C127 c0 0 0.59fF
C128 vdd 0 2.63fF
C129 c2 0 -1.27fF
C130 gb1 0 0.34fF
C131 tb1 0 -1.03fF
.ends

