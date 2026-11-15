* NGSPICE file created from cla4.ext - technology: scmos

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 vdd a 0.06fF
C1 a y 0.07fF
C2 vdd y 0.02fF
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
C1 a_6_44# a 0.06fF
C2 vdd a 0.06fF
C3 c y 0.05fF
C4 vdd c 0.06fF
C5 a_6_44# b 0.06fF
C6 y b 0.13fF
C7 vdd b 0.06fF
C8 a_6_44# y 0.05fF
C9 a_6_44# vdd 0.23fF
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
C0 y vdd 0.02fF
C1 y gnd 0.05fF
C2 a vdd 0.06fF
C3 y b 0.16fF
C4 y a 0.09fF
C5 b vdd 0.06fF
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
C0 tb vdd 0.92fF
C1 b vdd 0.11fF
C2 tb b 0.22fF
C3 tb xp/a_6_44# 0.01fF
C4 a p 0.01fF
C5 b xp/a_6_44# 0.25fF
C6 a xt/a_17_44# 0.02fF
C7 pb p 0.01fF
C8 vdd p 0.18fF
C9 tb p 0.10fF
C10 b p 0.12fF
C11 xp/a_6_44# p 0.02fF
C12 b xt/a_17_44# 0.01fF
C13 a vdd 0.14fF
C14 tb a 0.06fF
C15 a b 0.12fF
C16 a xp/a_6_44# 0.01fF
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
C0 a vdd 0.06fF
C1 b y 0.13fF
C2 b vdd 0.06fF
C3 y vdd 0.09fF
C4 a y 0.06fF
C5 gnd Gnd 0.06fF
C6 y Gnd 0.14fF
C7 b Gnd 0.26fF
C8 a Gnd 0.23fF
C9 vdd Gnd 1.99fF
.ends

.subckt pg a b gb tb p pb vdd gnd xp/a_6_44#
Xxg vdd gnd a b gb nand2
Xxi vdd gnd p pb inv_5_10
Xxp vdd gnd a b tb p xp/a_6_44# aoi21
Xxt vdd gnd a b tb xt/a_17_44# nor2
C0 b tb 0.22fF
C1 gb a 0.08fF
C2 b p 0.12fF
C3 xp/a_6_44# a 0.01fF
C4 xp/a_6_44# tb 0.01fF
C5 a vdd 0.26fF
C6 xp/a_6_44# p 0.02fF
C7 pb p 0.01fF
C8 vdd tb 0.92fF
C9 vdd p 0.19fF
C10 a tb 0.06fF
C11 xt/a_17_44# b 0.02fF
C12 a p 0.01fF
C13 gb b 0.08fF
C14 tb p 0.10fF
C15 xp/a_6_44# b 0.25fF
C16 b vdd 0.35fF
C17 b a 0.26fF
C18 xt/a_17_44# a 0.02fF
C19 tb Gnd 0.26fF
C20 b Gnd 0.60fF
C21 pb Gnd 0.09fF
C22 p Gnd 0.41fF
C23 gnd Gnd -0.12fF
C24 gb Gnd 0.09fF
C25 a Gnd 0.60fF
C26 vdd Gnd 0.76fF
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
C1 vdd c 0.06fF
C2 b a_17_10# 0.06fF
C3 gnd a_17_10# 0.37fF
C4 vdd b 0.06fF
C5 c y 0.06fF
C6 y a_17_10# 0.09fF
C7 vdd y 0.11fF
C8 a a_17_10# 0.06fF
C9 b y 0.12fF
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
C0 y vdd 0.07fF
C1 b a 0.06fF
C2 gnd a 0.01fF
C3 y a 0.11fF
C4 b c 0.00fF
C5 a vdd 0.13fF
C6 y c 0.05fF
C7 c vdd 0.06fF
C8 b a_49_10# 0.18fF
C9 b a_17_10# 0.01fF
C10 gnd a_49_10# 0.02fF
C11 a c 0.00fF
C12 b a_49_44# 0.09fF
C13 a_49_10# a 0.22fF
C14 a a_17_10# 0.01fF
C15 a_49_44# vdd 0.10fF
C16 gnd b 0.64fF
C17 a_49_44# a 0.09fF
C18 b vdd 0.13fF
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
+ g32 xm/a_17_44# g21 t21 t32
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
C0 tb1 t21 0.10fF
C1 tb3 g32 0.10fF
C2 xa4/a_6_44# t32 0.14fF
C3 vdd gb1 1.34fF
C4 gb2 t21 0.16fF
C5 c1 gb3 0.00fF
C6 tb1 gb1 0.24fF
C7 gb1 c2 0.18fF
C8 g21 xg21/a_33_44# 0.02fF
C9 c1 xt32/a_17_44# 0.01fF
C10 c0 a0 0.00fF
C11 g32 t21 0.05fF
C12 gb2 gb1 0.12fF
C13 g21 t32 0.06fF
C14 xt21/a_17_44# tb2 0.01fF
C15 c0 c0b 0.01fF
C16 c3b t21 0.01fF
C17 c0 c1b 0.14fF
C18 c1 g21 0.07fF
C19 xa4/a_6_44# c2 0.07fF
C20 c1 c2b 0.01fF
C21 c0 vdd 0.16fF
C22 c1 xg21/a_33_44# 0.01fF
C23 xa3/a_6_44# t21 0.07fF
C24 g21 vdd 0.51fF
C25 c1 t32 0.13fF
C26 tb2 t21 0.05fF
C27 c0 xm/a_17_44# 0.01fF
C28 a0 c1b 0.00fF
C29 tb1 g21 0.05fF
C30 g32 xa4/a_6_44# 0.01fF
C31 g21 c2 0.11fF
C32 c2b c2 0.01fF
C33 vdd t32 0.33fF
C34 tb2 gb1 0.05fF
C35 g21 gb2 0.13fF
C36 tb3 t21 0.20fF
C37 c4b xa4/a_6_44# 0.02fF
C38 c1 c1b 0.22fF
C39 gb2 xg21/a_33_44# 0.01fF
C40 c0 xm/a_49_44# 0.01fF
C41 g21 g32 0.26fF
C42 c1 vdd 0.39fF
C43 vdd c1b 0.43fF
C44 c1 tb1 0.11fF
C45 tb2 xt32/a_17_44# 0.01fF
C46 c1 c2 0.12fF
C47 tb1 c1b 0.06fF
C48 g21 c3b 0.14fF
C49 c1b c2 0.20fF
C50 c1 gb2 0.35fF
C51 tb1 vdd 0.61fF
C52 c4b t32 0.01fF
C53 c4b c4 0.01fF
C54 vdd c2 0.68fF
C55 c1 xg32/a_33_44# 0.01fF
C56 tb3 xt32/a_17_44# 0.01fF
C57 c3b t32 0.19fF
C58 xa3/a_6_44# g21 0.01fF
C59 gb2 vdd 0.40fF
C60 tb1 c2 0.53fF
C61 c1 g32 0.07fF
C62 tb2 g21 0.54fF
C63 c1b xm/a_49_44# 0.02fF
C64 tb1 gb2 0.06fF
C65 xa3/a_6_44# t32 0.16fF
C66 tb2 xg21/a_33_44# 0.01fF
C67 g32 vdd 0.51fF
C68 c1 c3b 0.12fF
C69 tb2 t32 0.08fF
C70 c1 xo2/a_33_44# 0.01fF
C71 g32 c2 0.05fF
C72 c4b vdd 0.19fF
C73 xg32/a_33_44# gb2 0.02fF
C74 xo2/a_33_44# c1b 0.01fF
C75 c3b vdd 0.83fF
C76 gb2 g32 0.20fF
C77 xa3/a_6_44# c1 0.02fF
C78 c4b c2 0.12fF
C79 xg32/a_33_44# g32 0.02fF
C80 c1 tb2 0.17fF
C81 tb1 xo2/a_33_44# 0.01fF
C82 xo2/a_33_44# c2 0.02fF
C83 c1 xt21/a_17_44# 0.01fF
C84 c0 b0 0.00fF
C85 c3 c3b 0.01fF
C86 tb2 vdd 0.76fF
C87 c1 tb3 0.11fF
C88 t32 t21 0.10fF
C89 c4b g32 0.10fF
C90 g21 gb1 0.21fF
C91 tb1 tb2 0.11fF
C92 tb2 c2 0.46fF
C93 gb1 xg21/a_33_44# 0.01fF
C94 tb1 xt21/a_17_44# 0.01fF
C95 tb3 vdd 0.41fF
C96 tb2 gb2 0.11fF
C97 xt21/a_17_44# gb2 0.01fF
C98 c1 t21 0.11fF
C99 tb3 c2 0.09fF
C100 tb2 g32 0.05fF
C101 tb3 gb2 0.05fF
C102 vdd t21 1.41fF
C103 c1b b0 0.00fF
C104 c1 gb1 0.11fF
C105 xg32/a_33_44# tb3 0.01fF
C106 xa3/a_6_44# c3b 0.07fF
C107 c1b gb1 0.12fF
C108 c1b Gnd 0.08fF
C109 a0 Gnd 0.09fF
C110 b0 Gnd 0.09fF
C111 tb2 Gnd 0.45fF
C112 g32 Gnd 2.07fF
C113 gb3 Gnd 0.09fF
C114 gb2 Gnd 0.34fF
C115 tb3 Gnd -0.23fF
C116 t21 Gnd 0.26fF
C117 t32 Gnd 0.26fF
C118 c3b Gnd 0.40fF
C119 g21 Gnd 1.88fF
C120 c4 Gnd 0.09fF
C121 c4b Gnd 0.41fF
C122 c3 Gnd 0.09fF
C123 c2b Gnd 0.09fF
C124 c1 Gnd 0.20fF
C125 gnd Gnd 0.32fF
C126 c0b Gnd 0.09fF
C127 c0 Gnd 0.59fF
C128 vdd Gnd 2.63fF
C129 c2 Gnd -1.27fF
C130 gb1 Gnd 0.34fF
C131 tb1 Gnd -1.03fF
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
C0 a_6_44# a 0.06fF
C1 c vdd 0.06fF
C2 a_6_44# c 0.06fF
C3 vdd d 0.06fF
C4 y d 0.12fF
C5 a_6_44# d 0.06fF
C6 vdd y 0.05fF
C7 a_6_44# vdd 0.09fF
C8 b vdd 0.06fF
C9 a_6_44# y 0.09fF
C10 b y 0.07fF
C11 a_6_44# b 0.06fF
C12 a vdd 0.06fF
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
Xxc a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd xc/g32 xc/xm/a_17_44#
+ xc/g21 xc/t21 xc/t32 carry4
Xxs0 pb0 c0b p0 c0 s0 vdd gnd xs0/xx/a_6_44# sum
Xxs1 pb1 c1b p1 c1 s1 vdd gnd xs1/xx/a_6_44# sum
Xxs2 pb2 c2b p2 c2 s2 vdd gnd xs2/xx/a_6_44# sum
Xxs3 pb3 c3b p3 c3 s3 vdd gnd xs3/xx/a_6_44# sum
C0 xs0/xx/a_6_44# pb0 0.07fF
C1 p0 vdd 0.45fF
C2 s2 c2 0.01fF
C3 c0b c2b 0.05fF
C4 c3 c3b 0.76fF
C5 tb3 p0 0.11fF
C6 c1b gb1 0.05fF
C7 xc/t21 gb3 0.05fF
C8 pb3 gb1 0.05fF
C9 p1 tb1 1.17fF
C10 p0 c0b 0.11fF
C11 c0 c2b 0.05fF
C12 p0 p3 0.05fF
C13 pb1 c1b 0.05fF
C14 b1 gb1 0.11fF
C15 gb3 p2 0.11fF
C16 pb0 tb1 0.11fF
C17 xpg0/xt/a_17_44# b0 0.00fF
C18 gb2 c1b 0.05fF
C19 tb2 p2 1.01fF
C20 pb3 pb1 0.05fF
C21 pb1 gb1 0.05fF
C22 p0 c0 0.11fF
C23 pb3 gb2 0.05fF
C24 gb2 gb1 0.11fF
C25 xs3/xx/a_6_44# c3b 0.07fF
C26 p1 vdd 0.45fF
C27 s2 p2 0.01fF
C28 tb3 p1 0.11fF
C29 pb0 vdd 0.65fF
C30 b0 pb3 0.05fF
C31 pb1 gb2 1.10fF
C32 b0 gb1 0.05fF
C33 p1 c0b 0.11fF
C34 tb3 pb0 0.11fF
C35 p1 p3 0.05fF
C36 pb2 pb3 0.05fF
C37 pb2 gb1 0.05fF
C38 b2 vdd -0.00fF
C39 pb0 c0b 0.05fF
C40 pb0 p3 0.05fF
C41 c3 c2b 0.05fF
C42 b0 pb1 0.05fF
C43 c0 p1 0.11fF
C44 b0 gb2 0.05fF
C45 pb2 pb1 0.05fF
C46 c2 c3b 0.11fF
C47 pb0 c0 0.05fF
C48 c3 p0 0.05fF
C49 pb2 gb2 0.05fF
C50 a0 p0 0.05fF
C51 pb2 b0 0.05fF
C52 xs1/xx/a_6_44# p1 0.07fF
C53 c1b c1 1.15fF
C54 gb1 c1 0.05fF
C55 c3b p2 0.05fF
C56 c3 p1 0.05fF
C57 gb3 c2b 0.05fF
C58 pb1 c1 0.05fF
C59 tb2 c2b 0.05fF
C60 c3 pb0 0.05fF
C61 gb2 c1 0.05fF
C62 a0 p1 0.05fF
C63 s2 c2b 0.01fF
C64 p0 gb3 0.11fF
C65 tb2 p0 0.11fF
C66 c2 c2b 1.28fF
C67 b3 vdd -0.00fF
C68 a0 pb0 0.05fF
C69 c1b tb1 0.05fF
C70 pb3 tb1 0.05fF
C71 gb1 tb1 1.12fF
C72 p0 c2 0.05fF
C73 s0 p0 0.01fF
C74 b3 p3 0.02fF
C75 s3 p3 0.01fF
C76 pb1 tb1 0.05fF
C77 c1b vdd 0.46fF
C78 xpg0/tb p0 0.09fF
C79 gb2 tb1 0.11fF
C80 tb3 c1b 0.05fF
C81 pb3 vdd 0.65fF
C82 p1 gb3 0.11fF
C83 gb1 vdd 0.41fF
C84 tb2 p1 0.11fF
C85 tb3 pb3 0.05fF
C86 tb3 gb1 0.05fF
C87 c1b c0b 0.05fF
C88 b1 vdd -0.00fF
C89 pb0 gb3 0.11fF
C90 b0 tb1 0.05fF
C91 pb3 c0b 0.11fF
C92 tb2 pb0 0.11fF
C93 c0b gb1 0.05fF
C94 pb3 p3 1.66fF
C95 gb1 p3 0.05fF
C96 pb1 vdd 0.65fF
C97 p1 c2 0.05fF
C98 p0 p2 0.05fF
C99 tb3 pb1 0.11fF
C100 pb2 tb1 0.05fF
C101 gb2 vdd 0.57fF
C102 c0 c1b 0.05fF
C103 tb3 gb2 0.05fF
C104 pb3 c0 1.24fF
C105 pb0 c2 0.84fF
C106 c0 gb1 0.05fF
C107 pb1 c0b 0.11fF
C108 pb1 p3 0.05fF
C109 gb2 c0b 0.05fF
C110 gb2 p3 0.05fF
C111 b0 vdd 0.46fF
C112 c3b c2b 0.05fF
C113 tb3 b0 0.05fF
C114 xpg1/xp/a_6_44# p1 0.06fF
C115 pb2 vdd 0.65fF
C116 pb1 c0 0.11fF
C117 s3 c3 0.09fF
C118 tb3 pb2 0.11fF
C119 xs2/xx/a_6_44# c2 0.05fF
C120 c0 gb2 0.05fF
C121 b0 c0b 0.05fF
C122 p0 c3b 0.05fF
C123 b0 p3 0.05fF
C124 xs1/xx/a_6_44# c1b 0.07fF
C125 p1 p2 0.05fF
C126 pb2 c0b 0.11fF
C127 pb2 p3 0.05fF
C128 pb0 p2 0.05fF
C129 c1 xc/g32 0.30fF
C130 xpg0/xt/a_17_44# a0 0.00fF
C131 b0 c0 0.11fF
C132 c1 tb1 0.05fF
C133 c3 c1b 0.05fF
C134 s1 p1 0.01fF
C135 pb2 c0 0.11fF
C136 c3 pb3 0.05fF
C137 xs1/xx/a_6_44# pb1 0.07fF
C138 b2 p2 0.02fF
C139 a0 c1b 0.21fF
C140 xs2/xx/a_6_44# p2 0.07fF
C141 p1 c3b 0.05fF
C142 a0 pb3 0.05fF
C143 a0 gb1 0.05fF
C144 vdd c1 0.52fF
C145 c3 pb1 0.05fF
C146 tb3 c1 0.05fF
C147 pb0 c3b 0.05fF
C148 gb3 b3 0.11fF
C149 a0 pb1 0.05fF
C150 c0b c1 0.05fF
C151 pb3 xs3/xx/a_6_44# 0.07fF
C152 a0 gb2 0.05fF
C153 p0 c2b 0.05fF
C154 tb3 xc/g21 0.05fF
C155 pb2 c3 0.05fF
C156 c0 c1 0.05fF
C157 xs0/xx/a_6_44# c0b 0.07fF
C158 gb3 c1b 0.05fF
C159 b0 a0 1.29fF
C160 tb2 c1b 0.05fF
C161 pb3 gb3 0.05fF
C162 gb3 gb1 0.05fF
C163 vdd tb1 0.04fF
C164 tb3 xc/g32 0.08fF
C165 tb2 pb3 0.05fF
C166 pb2 a0 0.05fF
C167 tb2 gb1 0.05fF
C168 tb3 tb1 0.05fF
C169 xs0/xx/a_6_44# c0 0.07fF
C170 xc/xm/a_17_44# b0 0.01fF
C171 c2 c1b 0.05fF
C172 c0b tb1 0.05fF
C173 p3 tb1 0.05fF
C174 pb1 gb3 0.11fF
C175 p1 c2b 0.97fF
C176 tb2 pb1 0.11fF
C177 gb2 gb3 0.11fF
C178 xs1/xx/a_6_44# c1 0.07fF
C179 tb2 gb2 0.97fF
C180 pb0 c2b 0.05fF
C181 tb3 vdd 0.05fF
C182 c0 tb1 0.05fF
C183 p0 p1 0.05fF
C184 pb1 c2 0.05fF
C185 b0 gb3 0.05fF
C186 p3 xpg3/xp/a_6_44# 0.06fF
C187 c3 c1 0.05fF
C188 c0b vdd 0.65fF
C189 vdd p3 0.45fF
C190 c2 gb2 0.11fF
C191 xc/t32 vdd -0.00fF
C192 b0 tb2 0.05fF
C193 pb0 p0 2.20fF
C194 tb3 c0b 0.05fF
C195 pb2 gb3 0.97fF
C196 tb3 p3 0.89fF
C197 pb2 tb2 0.05fF
C198 xs2/xx/a_6_44# c2b 0.07fF
C199 c0 vdd 0.53fF
C200 pb3 p2 0.05fF
C201 c0b p3 0.11fF
C202 gb1 p2 0.05fF
C203 s3 c3b 0.01fF
C204 tb3 c0 0.05fF
C205 pb2 c2 0.05fF
C206 s1 c1b 0.01fF
C207 c0 c0b 1.76fF
C208 c0 p3 0.11fF
C209 b0 xpg0/tb 0.02fF
C210 pb1 p2 0.05fF
C211 c3 xc/g32 0.05fF
C212 gb2 p2 0.05fF
C213 pb0 p1 0.05fF
C214 c3b c1b 0.05fF
C215 pb3 c3b 0.05fF
C216 a0 tb1 0.05fF
C217 b0 p2 0.05fF
C218 gb3 c1 0.11fF
C219 tb2 c1 0.05fF
C220 pb2 p2 1.84fF
C221 c3 vdd 0.62fF
C222 pb1 c3b 0.46fF
C223 gb3 xc/g21 0.05fF
C224 c2 c1 0.05fF
C225 a0 vdd 0.45fF
C226 tb2 xc/g21 0.02fF
C227 c3 c0b 0.05fF
C228 c3 xc/t32 0.05fF
C229 tb3 a0 0.05fF
C230 gb3 xc/g32 0.07fF
C231 a0 c0b 0.05fF
C232 a0 p3 0.05fF
C233 c3 c0 0.05fF
C234 gb3 tb1 0.05fF
C235 pb2 c3b 0.05fF
C236 tb2 tb1 0.05fF
C237 a1 gb1 0.05fF
C238 c1b c2b 0.05fF
C239 a0 c0 0.11fF
C240 c2b gb1 0.05fF
C241 xs3/xx/a_6_44# p3 0.07fF
C242 c2 tb1 0.18fF
C243 gb3 vdd 0.73fF
C244 xpg2/xp/a_6_44# p2 0.06fF
C245 p0 c1b 1.12fF
C246 xc/xm/a_17_44# c0 -0.00fF
C247 tb2 vdd 0.05fF
C248 tb3 gb3 0.84fF
C249 pb3 p0 0.05fF
C250 p0 gb1 0.11fF
C251 pb1 c2b 0.05fF
C252 tb3 tb2 0.11fF
C253 s1 c1 0.09fF
C254 gb2 c2b 0.05fF
C255 gb3 c0b 0.05fF
C256 gb3 p3 0.05fF
C257 c2 vdd 0.09fF
C258 tb2 c0b 0.05fF
C259 tb2 p3 0.05fF
C260 p0 pb1 0.05fF
C261 tb3 c2 0.11fF
C262 c3b c1 0.05fF
C263 p0 gb2 0.11fF
C264 c0 gb3 0.05fF
C265 p2 tb1 0.05fF
C266 xpg0/tb vdd -0.02fF
C267 tb2 c0 0.05fF
C268 s0 c0b 0.01fF
C269 c2 c0b 0.05fF
C270 pb2 c2b 0.05fF
C271 xc/t21 vdd -0.02fF
C272 pb3 p1 0.05fF
C273 p1 gb1 0.05fF
C274 xc/g21 c3b 0.13fF
C275 b0 p0 1.17fF
C276 pb0 c1b 0.05fF
C277 s0 c0 0.09fF
C278 c0 c2 0.05fF
C279 p0 xpg0/xp/a_6_44# 0.06fF
C280 gb2 a2 0.05fF
C281 pb2 p0 0.05fF
C282 p1 b1 0.02fF
C283 pb0 pb3 0.05fF
C284 c3 xs3/xx/a_6_44# 0.07fF
C285 vdd p2 0.45fF
C286 pb0 gb1 1.25fF
C287 tb3 p2 0.11fF
C288 pb1 p1 2.02fF
C289 c3b xc/g32 0.05fF
C290 xc/xm/a_17_44# a0 0.01fF
C291 p1 gb2 0.11fF
C292 c0b p2 0.11fF
C293 pb0 pb1 0.05fF
C294 p3 p2 0.05fF
C295 pb0 gb2 0.11fF
C296 b0 p1 0.05fF
C297 c0 p2 0.11fF
C298 c2b c1 0.11fF
C299 pb2 p1 0.05fF
C300 c3b vdd 0.33fF
C301 a0 gb3 0.05fF
C302 b2 gb2 0.11fF
C303 b0 pb0 0.05fF
C304 a0 tb2 0.05fF
C305 c3 c2 0.11fF
C306 pb2 pb0 0.05fF
C307 p0 c1 0.05fF
C308 c3b c0b 0.05fF
C309 xs0/xx/a_6_44# p0 0.07fF
C310 c0 c3b 0.05fF
C311 pb2 xs2/xx/a_6_44# 0.07fF
C312 a3 gb3 0.05fF
C313 c2b tb1 0.05fF
C314 c3 p2 0.59fF
C315 tb2 gb3 0.11fF
C316 p0 tb1 0.11fF
C317 a0 p2 0.05fF
C318 pb0 c1 0.05fF
C319 c2b vdd 0.65fF
C320 c2 gb3 0.11fF
C321 tb3 c2b 0.05fF
C322 tb2 c2 0.05fF
C323 s3 Gnd 0.09fF
C324 c3 Gnd 4.33fF
C325 pb3 Gnd 5.93fF
C326 s2 Gnd -0.01fF
C327 c2b Gnd 0.81fF
C328 pb2 Gnd 5.22fF
C329 s1 Gnd 0.09fF
C330 pb1 Gnd 4.50fF
C331 s0 Gnd 0.09fF
C332 c0b Gnd 0.21fF
C333 pb0 Gnd 3.79fF
C334 c1b Gnd 2.80fF
C335 tb2 Gnd 4.45fF
C336 gb3 Gnd 0.12fF
C337 gb2 Gnd 0.12fF
C338 tb3 Gnd 5.18fF
C339 c3b Gnd 1.12fF
C340 c4 Gnd 0.09fF
C341 c1 Gnd 2.74fF
C342 c0 Gnd 0.73fF
C343 c2 Gnd 0.78fF
C344 gb1 Gnd 0.12fF
C345 tb1 Gnd 3.73fF
C346 b3 Gnd 0.09fF
C347 p3 Gnd 0.12fF
C348 a3 Gnd 0.09fF
C349 b2 Gnd 0.09fF
C350 p2 Gnd 0.12fF
C351 a2 Gnd 0.09fF
C352 b1 Gnd 0.09fF
C353 p1 Gnd 0.12fF
C354 gnd Gnd 0.33fF
C355 a1 Gnd 0.09fF
C356 vdd Gnd 4.13fF
C357 b0 Gnd 0.71fF
C358 a0 Gnd 0.73fF
C359 p0 Gnd 3.51fF
.ends

