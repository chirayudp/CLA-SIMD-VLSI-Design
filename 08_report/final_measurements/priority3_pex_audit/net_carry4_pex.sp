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
C0 y c 0.06fF
C1 vdd b 0.06fF
C2 vdd a 0.06fF
C3 y vdd 0.11fF
C4 a_17_10# b 0.06fF
C5 a_17_10# a 0.06fF
C6 y a_17_10# 0.09fF
C7 a_17_10# gnd 0.37fF
C8 c vdd 0.06fF
C9 y b 0.12fF
C10 y a 0.13fF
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
C0 a vdd 0.06fF
C1 y a 0.07fF
C2 y vdd 0.02fF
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
C0 vdd a_6_44# 0.23fF
C1 c y 0.05fF
C2 a vdd 0.06fF
C3 vdd b 0.06fF
C4 y a_6_44# 0.05fF
C5 y b 0.13fF
C6 vdd y 0.05fF
C7 c vdd 0.06fF
C8 a a_6_44# 0.06fF
C9 b a_6_44# 0.06fF
C10 gnd Gnd 0.08fF
C11 y Gnd 0.12fF
C12 c Gnd 0.26fF
C13 b Gnd 0.26fF
C14 a Gnd 0.23fF
C15 vdd Gnd 2.65fF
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
C0 a vdd 0.13fF
C1 a_49_44# a 0.09fF
C2 a_49_44# vdd 0.10fF
C3 vdd c 0.06fF
C4 a_49_10# a 0.22fF
C5 a b 0.06fF
C6 a y 0.11fF
C7 vdd b 0.13fF
C8 a_49_44# b 0.09fF
C9 vdd y 0.07fF
C10 y c 0.05fF
C11 a_49_10# b 0.18fF
C12 a_49_10# gnd 0.02fF
C13 gnd b 0.64fF
C14 a_49_10# Gnd 0.10fF
C15 gnd Gnd 0.29fF
C16 y Gnd 0.08fF
C17 c Gnd 0.26fF
C18 a Gnd 0.34fF
C19 b Gnd 0.45fF
C20 vdd Gnd 3.97fF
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
C0 y b 0.16fF
C1 y vdd 0.02fF
C2 a y 0.09fF
C3 gnd y 0.05fF
C4 vdd b 0.06fF
C5 a vdd 0.06fF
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
C0 xa3_2/a_6_44# c1 0.29fF
C1 c2 xt32/a_17_44# 0.01fF
C2 c2 tb3 0.09fF
C3 c4b c4 0.01fF
C4 xm_3/a_17_44# a0 0.02fF
C5 c1b a0 0.34fF
C6 xa4/a_6_44# c2 0.26fF
C7 c1b gb1 0.05fF
C8 vdd tb2 0.34fF
C9 gb2 tb3 0.06fF
C10 c2 xo2_2/a_33_44# 0.03fF
C11 xm_2/a_49_44# a0 0.02fF
C12 xg32/a_33_44# g32 0.02fF
C13 vdd g21 2.66fF
C14 xg21/a_33_44# tb2 0.02fF
C15 c4b c2 0.33fF
C16 g21 tb2 0.18fF
C17 c2 t32 0.37fF
C18 c2 g32 0.12fF
C19 xg21/a_33_44# g21 0.02fF
C20 tb1 vdd 0.58fF
C21 c3b c3 0.29fF
C22 b0 xm_2/a_17_44# 0.02fF
C23 tb1 tb2 0.11fF
C24 c0 xm_3/a_49_44# 0.01fF
C25 gb2 t32 0.05fF
C26 c0 vdd 2.77fF
C27 tb1 g21 0.16fF
C28 c3b vdd 1.81fF
C29 gb2 g32 0.18fF
C30 vdd b0 0.26fF
C31 g32 tb3 0.17fF
C32 vdd c2 0.67fF
C33 tb1 xo2/a_33_44# 0.01fF
C34 vdd t21 0.24fF
C35 c4b xa4/a_6_44# 0.03fF
C36 c2 tb2 0.45fF
C37 vdd c1 0.70fF
C38 c3b g21 0.41fF
C39 a0 xm_2/a_17_44# 0.02fF
C40 xa4/a_6_44# t32 0.07fF
C41 c2 g21 0.28fF
C42 t21 g21 0.06fF
C43 vdd c1b 1.66fF
C44 g21 c1 0.25fF
C45 gb2 vdd 0.59fF
C46 vdd a0 0.34fF
C47 c1b tb2 0.11fF
C48 c3b xa3/a_6_44# 0.07fF
C49 vdd gb1 1.05fF
C50 gb2 tb2 0.06fF
C51 c0 xm/a_49_44# 0.01fF
C52 xo2/a_33_44# c2 0.04fF
C53 c4b t32 0.06fF
C54 c4b g32 0.05fF
C55 tb2 gb1 0.17fF
C56 vdd tb3 0.13fF
C57 xm/a_49_44# b0 0.02fF
C58 tb1 c2 0.25fF
C59 tb1 t21 0.06fF
C60 c1b g21 0.11fF
C61 t21 xa3/a_6_44# 0.02fF
C62 g32 t32 0.21fF
C63 gb2 g21 0.07fF
C64 xa3/a_6_44# c1 0.12fF
C65 g21 gb1 0.49fF
C66 c0 b0 0.11fF
C67 b0 xm/a_17_44# 0.02fF
C68 c3b t21 0.08fF
C69 tb1 c1b 0.30fF
C70 c3b c1 0.39fF
C71 tb1 gb1 0.14fF
C72 a0 xm/a_49_44# 0.02fF
C73 vdd c4b 0.19fF
C74 t21 c1 0.14fF
C75 vdd t32 1.51fF
C76 c0 c1b 0.37fF
C77 c3b c1b 0.11fF
C78 vdd g32 0.58fF
C79 c0 a0 0.40fF
C80 c1b b0 0.12fF
C81 tb2 t32 0.12fF
C82 c3b xa3_2/a_6_44# 0.07fF
C83 a0 b0 0.42fF
C84 xg32/a_33_44# tb3 0.02fF
C85 c1b c2 0.33fF
C86 a0 xm/a_17_44# 0.01fF
C87 gb2 c2 0.11fF
C88 c0 xm_2/a_49_44# 0.01fF
C89 c1b c1 0.27fF
C90 vdd c3 0.45fF
C91 xa3_2/a_6_44# t21 0.01fF
C92 c2 gb1 0.30fF
C93 xm_2/a_49_44# b0 0.02fF
C94 c0 0 0.31fF
C95 a0 0 -0.16fF
C96 b0 0 0.44fF
C97 g32 0 0.61fF
C98 gb3 0 0.09fF
C99 gb2 0 0.49fF
C100 tb3 0 0.13fF
C101 gb1 0 0.39fF
C102 t32 0 0.35fF
C103 tb2 0 0.60fF
C104 c4b 0 0.29fF
C105 c3b 0 0.36fF
C106 g21 0 0.15fF
C107 c1 0 0.68fF
C108 t21 0 0.61fF
C109 gnd 0 0.32fF
C110 c4 0 0.09fF
C111 vdd 0 4.14fF
C112 c3 0 -0.76fF
C113 c2b 0 0.09fF
C114 c2 0 0.62fF
C115 c0b 0 0.09fF
C116 c1b 0 0.45fF
C117 tb1 0 0.88fF
.ends

