* NGSPICE file created from cla4_reg.ext - technology: scmos

.subckt inv_10_20 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
M1001 y a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.458p ps=5.22u
C0 a y 0.07fF
C1 vdd a 0.06fF
C2 vdd y 0.02fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
.ends

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 a y 0.07fF
C1 vdd a 0.06fF
C2 vdd y 0.02fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
.ends

.subckt tg_10_20 vdd gnd a b cn cp
M1000 b cn a Gnd CMOSN w=0.9u l=0.18u
+  ad=0.648p pd=3.24u as=0.648p ps=3.24u
M1001 b cp a vdd CMOSP w=1.8u l=0.18u
+  ad=1.296p pd=5.04u as=1.296p ps=5.04u
C0 gnd b 0.07fF
C1 vdd b 0.02fF
C2 vdd cp 0.20fF
C3 a cn 0.11fF
C4 cp b 0.11fF
C5 gnd a 0.07fF
C6 vdd a 0.02fF
C7 gnd Gnd 0.09fF
C8 cn Gnd 0.27fF
C9 b Gnd 0.14fF
C10 a Gnd 0.14fF
C11 cp Gnd 0.12fF
C12 vdd Gnd 1.99fF
.ends

.subckt tg_5_10 vdd gnd a b cn cp
M1000 b cn a Gnd CMOSN w=0.45u l=0.18u
+  ad=0.324p pd=2.34u as=0.324p ps=2.34u
M1001 b cp a vdd CMOSP w=0.9u l=0.18u
+  ad=0.648p pd=3.24u as=0.648p ps=3.24u
C0 gnd b 0.07fF
C1 vdd b 0.02fF
C2 cn a 0.11fF
C3 vdd cp 0.20fF
C4 gnd a 0.07fF
C5 cp b 0.11fF
C6 vdd a 0.02fF
C7 gnd Gnd 0.09fF
C8 cn Gnd 0.27fF
C9 b Gnd 0.17fF
C10 a Gnd 0.17fF
C11 cp Gnd 0.12fF
C12 vdd Gnd 1.99fF
.ends

.subckt dff d clk q vdd gnd cb ci
Xxi1 vdd gnd m1 m2 inv_10_20
Xxi2 vdd gnd m2 m1f inv_5_10
Xxi3 vdd gnd s1 q inv_10_20
Xxi4 vdd gnd q s1f inv_5_10
Xxck1 vdd gnd clk cb inv_10_20
Xxck2 vdd gnd cb ci inv_10_20
Xxt1 vdd gnd d m1 cb ci tg_10_20
Xxt2 vdd gnd m1f m1 ci cb tg_5_10
Xxt3 vdd gnd m2 s1 ci cb tg_10_20
Xxt4 vdd gnd s1f s1 cb ci tg_5_10
C0 m1f ci 0.15fF
C1 m2 m1f 0.27fF
C2 s1 vdd 1.56fF
C3 vdd ci 1.61fF
C4 m2 vdd 1.14fF
C5 s1 ci 0.40fF
C6 cb clk 0.01fF
C7 m1 m1f 0.11fF
C8 m2 ci 0.19fF
C9 m1f cb 0.12fF
C10 m1 vdd 1.56fF
C11 vdd cb 1.11fF
C12 s1f vdd 0.77fF
C13 s1 cb 0.14fF
C14 s1f s1 0.11fF
C15 m1 ci 0.41fF
C16 d ci 0.01fF
C17 m2 m1 0.34fF
C18 ci cb 0.79fF
C19 s1f ci 0.11fF
C20 q vdd 0.76fF
C21 m2 cb 0.17fF
C22 s1 q 0.26fF
C23 q ci 0.11fF
C24 m1 cb 0.20fF
C25 d cb 0.01fF
C26 s1f cb 0.10fF
C27 q cb 0.11fF
C28 s1f q 0.12fF
C29 vdd m1f 0.77fF
C30 s1f Gnd 0.76fF
C31 m1f Gnd 0.76fF
C32 d Gnd 0.09fF
C33 ci Gnd 0.20fF
C34 cb Gnd 0.91fF
C35 gnd Gnd -0.90fF
C36 clk Gnd 0.09fF
C37 vdd Gnd 1.51fF
C38 q Gnd -0.65fF
C39 s1 Gnd 0.55fF
C40 m2 Gnd 0.60fF
C41 m1 Gnd -1.52fF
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
C1 a_6_44# vdd 0.23fF
C2 c y 0.05fF
C3 vdd c 0.06fF
C4 b y 0.13fF
C5 a_6_44# y 0.05fF
C6 a_6_44# b 0.06fF
C7 vdd y 0.05fF
C8 vdd b 0.06fF
C9 a_6_44# a 0.06fF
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
C0 vdd b 0.06fF
C1 b y 0.16fF
C2 gnd y 0.05fF
C3 vdd y 0.02fF
C4 a vdd 0.06fF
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
C0 xp/a_6_44# p 0.02fF
C1 tb b 0.22fF
C2 p vdd 0.18fF
C3 a p 0.01fF
C4 xt/a_17_44# a 0.02fF
C5 tb p 0.10fF
C6 pb p 0.01fF
C7 xp/a_6_44# a 0.01fF
C8 a vdd 0.14fF
C9 tb xp/a_6_44# 0.01fF
C10 tb vdd 0.92fF
C11 b p 0.12fF
C12 b xt/a_17_44# 0.01fF
C13 tb a 0.06fF
C14 b xp/a_6_44# 0.25fF
C15 b vdd 0.11fF
C16 b a 0.12fF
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
C1 y b 0.13fF
C2 y a 0.06fF
C3 y vdd 0.09fF
C4 vdd b 0.06fF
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
C0 p vdd 0.19fF
C1 a xp/a_6_44# 0.01fF
C2 tb p 0.10fF
C3 xt/a_17_44# a 0.02fF
C4 p b 0.12fF
C5 b gb 0.08fF
C6 tb vdd 0.92fF
C7 p xp/a_6_44# 0.02fF
C8 vdd b 0.35fF
C9 tb b 0.22fF
C10 p pb 0.01fF
C11 tb xp/a_6_44# 0.01fF
C12 p a 0.01fF
C13 a gb 0.08fF
C14 b xp/a_6_44# 0.25fF
C15 xt/a_17_44# b 0.02fF
C16 vdd a 0.26fF
C17 tb a 0.06fF
C18 b a 0.26fF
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
C0 a_17_10# y 0.09fF
C1 gnd a_17_10# 0.37fF
C2 a vdd 0.06fF
C3 a y 0.13fF
C4 vdd b 0.06fF
C5 b y 0.12fF
C6 c vdd 0.06fF
C7 c y 0.06fF
C8 a a_17_10# 0.06fF
C9 a_17_10# b 0.06fF
C10 vdd y 0.11fF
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
C0 gnd b 0.64fF
C1 gnd a 0.01fF
C2 a b 0.06fF
C3 vdd b 0.13fF
C4 vdd a 0.13fF
C5 y a 0.11fF
C6 vdd y 0.07fF
C7 c b 0.00fF
C8 c a 0.00fF
C9 a_49_44# b 0.09fF
C10 a_49_44# a 0.09fF
C11 c vdd 0.06fF
C12 c y 0.05fF
C13 a_49_44# vdd 0.10fF
C14 gnd a_49_10# 0.02fF
C15 a_17_10# b 0.01fF
C16 a_17_10# a 0.01fF
C17 a_49_10# b 0.18fF
C18 a_49_10# a 0.22fF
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
+ c4b g32 xm/a_17_44# g21 t21 t32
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
C0 c2 tb2 0.46fF
C1 gb2 gb1 0.12fF
C2 c3b vdd 0.83fF
C3 t32 c3b 0.19fF
C4 gb2 g21 0.13fF
C5 c1 tb1 0.11fF
C6 c2 xa4/a_6_44# 0.07fF
C7 c1b xo2/a_33_44# 0.01fF
C8 g32 g21 0.26fF
C9 t21 vdd 1.41fF
C10 gb2 tb2 0.11fF
C11 c1b a0 0.00fF
C12 c0 c0b 0.01fF
C13 t32 t21 0.10fF
C14 g32 tb2 0.05fF
C15 gb2 xt21/a_17_44# 0.01fF
C16 c1 vdd 0.39fF
C17 c4b xa4/a_6_44# 0.02fF
C18 gb1 tb1 0.24fF
C19 tb3 xg32/a_33_44# 0.01fF
C20 c1 t32 0.13fF
C21 g32 xa4/a_6_44# 0.01fF
C22 c2 c4b 0.12fF
C23 tb1 g21 0.05fF
C24 c1b c1 0.22fF
C25 c2 g32 0.05fF
C26 tb1 tb2 0.11fF
C27 c0 vdd 0.16fF
C28 gb1 vdd 1.34fF
C29 tb1 xt21/a_17_44# 0.01fF
C30 c1b c0 0.14fF
C31 vdd g21 0.51fF
C32 c1b gb1 0.12fF
C33 c4b g32 0.10fF
C34 tb3 t21 0.20fF
C35 gb2 g32 0.20fF
C36 t32 g21 0.06fF
C37 tb2 vdd 0.76fF
C38 c2 tb1 0.53fF
C39 c1 xg32/a_33_44# 0.01fF
C40 t32 tb2 0.08fF
C41 gb3 c1 0.00fF
C42 t21 c3b 0.01fF
C43 tb3 c1 0.11fF
C44 c1b xm/a_49_44# 0.02fF
C45 c0 xm/a_17_44# 0.01fF
C46 c1 c2b 0.01fF
C47 t32 xa4/a_6_44# 0.14fF
C48 c2 vdd 0.68fF
C49 gb2 tb1 0.06fF
C50 c1 c3b 0.12fF
C51 c1 xo2/a_33_44# 0.01fF
C52 t32 xa3/a_6_44# 0.16fF
C53 c1 xg21/a_33_44# 0.01fF
C54 c1b c2 0.20fF
C55 c1 t21 0.11fF
C56 c4b vdd 0.19fF
C57 gb2 vdd 0.40fF
C58 c0 a0 0.00fF
C59 c4b t32 0.01fF
C60 g32 vdd 0.51fF
C61 c1b b0 0.00fF
C62 gb1 xg21/a_33_44# 0.01fF
C63 c3b g21 0.14fF
C64 c4b c4 0.01fF
C65 xg21/a_33_44# g21 0.02fF
C66 tb3 xt32/a_17_44# 0.01fF
C67 xg21/a_33_44# tb2 0.01fF
C68 tb3 c2 0.09fF
C69 c1 gb1 0.11fF
C70 t21 tb2 0.05fF
C71 tb1 vdd 0.61fF
C72 c2 c2b 0.01fF
C73 c1 g21 0.07fF
C74 xa3/a_6_44# c3b 0.07fF
C75 c3 c3b 0.01fF
C76 c1b tb1 0.06fF
C77 gb2 xg32/a_33_44# 0.02fF
C78 c2 xo2/a_33_44# 0.02fF
C79 c1 tb2 0.17fF
C80 g32 xg32/a_33_44# 0.02fF
C81 tb3 gb2 0.05fF
C82 xa3/a_6_44# t21 0.07fF
C83 c1 xt21/a_17_44# 0.01fF
C84 tb3 g32 0.10fF
C85 t32 vdd 0.33fF
C86 gb1 g21 0.21fF
C87 c1b vdd 0.43fF
C88 xt32/a_17_44# c1 0.01fF
C89 c1 xa3/a_6_44# 0.02fF
C90 gb1 tb2 0.05fF
C91 c0 xm/a_49_44# 0.01fF
C92 c1 c2 0.12fF
C93 gb2 xg21/a_33_44# 0.01fF
C94 gb2 t21 0.16fF
C95 tb2 g21 0.54fF
C96 g32 t21 0.05fF
C97 gb2 c1 0.35fF
C98 c2 gb1 0.18fF
C99 tb2 xt21/a_17_44# 0.01fF
C100 tb1 xo2/a_33_44# 0.01fF
C101 c1 g32 0.07fF
C102 xa3/a_6_44# g21 0.01fF
C103 c2 g21 0.11fF
C104 xt32/a_17_44# tb2 0.01fF
C105 tb3 vdd 0.41fF
C106 c0 b0 0.00fF
C107 tb1 t21 0.10fF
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
C118 c4b Gnd 0.41fF
C119 c3b Gnd 0.40fF
C120 g21 Gnd 1.88fF
C121 c4 Gnd 0.09fF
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
C0 a_6_44# y 0.09fF
C1 d vdd 0.06fF
C2 a_6_44# vdd 0.09fF
C3 vdd y 0.05fF
C4 a_6_44# c 0.06fF
C5 a_6_44# a 0.06fF
C6 a_6_44# b 0.06fF
C7 vdd c 0.06fF
C8 b y 0.07fF
C9 a vdd 0.06fF
C10 d a_6_44# 0.06fF
C11 b vdd 0.06fF
C12 d y 0.12fF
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

.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd gnd c1 c2b gb3 p0 p1 p2
+ p3 c0b c3b c2 gb1 c1b tb1 tb2 gb2 pb0 c3 xs3/xx/a_6_44# pb1 pb2 pb3 xs2/xx/a_6_44#
+ xs1/xx/a_6_44# xc/c4b xs0/xx/a_6_44#
Xxpg0 a0 b0 xpg0/tb p0 pb0 vdd gnd xpg0/xt/a_17_44# xpg0/xp/a_6_44# pg0
Xxpg1 a1 b1 gb1 tb1 p1 pb1 vdd gnd xpg1/xp/a_6_44# pg
Xxpg2 a2 b2 gb2 tb2 p2 pb2 vdd gnd xpg2/xp/a_6_44# pg
Xxpg3 a3 b3 gb3 tb3 p3 pb3 vdd gnd xpg3/xp/a_6_44# pg
Xxc a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd gnd xc/c4b xc/g32
+ xc/xm/a_17_44# xc/g21 xc/t21 xc/t32 carry4
Xxs0 pb0 c0b p0 c0 s0 vdd gnd xs0/xx/a_6_44# sum
Xxs1 pb1 c1b p1 c1 s1 vdd gnd xs1/xx/a_6_44# sum
Xxs2 pb2 c2b p2 c2 s2 vdd gnd xs2/xx/a_6_44# sum
Xxs3 pb3 c3b p3 c3 s3 vdd gnd xs3/xx/a_6_44# sum
C0 a0 pb1 0.05fF
C1 c0b tb2 0.05fF
C2 c0 p3 0.11fF
C3 vdd p1 0.45fF
C4 gb2 c1b 0.05fF
C5 tb3 pb3 0.05fF
C6 pb0 pb3 0.05fF
C7 c3b pb3 0.05fF
C8 vdd c2b 0.65fF
C9 vdd pb2 0.65fF
C10 c1 gb2 0.05fF
C11 gb1 c0b 0.05fF
C12 xs0/xx/a_6_44# pb0 0.07fF
C13 a0 p1 0.05fF
C14 c0 tb3 0.05fF
C15 c3b c0 0.05fF
C16 tb1 c1b 0.05fF
C17 c0 pb0 0.05fF
C18 gb2 p2 0.05fF
C19 b0 pb3 0.05fF
C20 a3 gb3 0.05fF
C21 c2 pb1 0.05fF
C22 xc/g21 tb3 0.05fF
C23 p0 p3 0.05fF
C24 pb2 a0 0.05fF
C25 c1 tb1 0.05fF
C26 xc/g21 c3b 0.13fF
C27 c0 b0 0.11fF
C28 tb1 p2 0.05fF
C29 vdd gb2 0.57fF
C30 c3 c0b 0.05fF
C31 s1 p1 0.01fF
C32 c3 xc/t32 0.05fF
C33 c0b gb3 0.05fF
C34 tb3 p0 0.11fF
C35 gb1 tb2 0.05fF
C36 c2 p1 0.05fF
C37 c3b p0 0.05fF
C38 p0 pb0 2.20fF
C39 c2 c2b 1.28fF
C40 c2 pb2 0.05fF
C41 gb2 a0 0.05fF
C42 vdd tb1 0.04fF
C43 pb1 p1 2.02fF
C44 p0 b0 1.17fF
C45 c0 c1b 0.05fF
C46 c2b pb1 0.05fF
C47 pb3 p2 0.05fF
C48 pb2 pb1 0.05fF
C49 c1 c0 0.05fF
C50 gb1 a1 0.05fF
C51 a0 tb1 0.05fF
C52 tb2 gb3 0.11fF
C53 p3 c0b 0.11fF
C54 c0 p2 0.11fF
C55 c2 gb2 0.11fF
C56 c2b p1 0.97fF
C57 pb2 p1 0.05fF
C58 vdd pb3 0.65fF
C59 p0 c1b 1.12fF
C60 gb1 gb3 0.05fF
C61 pb2 c2b 0.05fF
C62 tb3 c0b 0.05fF
C63 c3b c0b 0.05fF
C64 gb2 pb1 1.10fF
C65 c1 p0 0.05fF
C66 pb0 c0b 0.05fF
C67 c2 tb1 0.18fF
C68 vdd c0 0.53fF
C69 a0 pb3 0.05fF
C70 p3 tb2 0.05fF
C71 p0 p2 0.05fF
C72 b0 c0b 0.05fF
C73 tb1 pb1 0.05fF
C74 c0 a0 0.11fF
C75 gb2 p1 0.11fF
C76 gb1 p3 0.05fF
C77 gb2 c2b 0.05fF
C78 tb3 tb2 0.11fF
C79 pb0 tb2 0.11fF
C80 gb2 pb2 0.05fF
C81 vdd p0 0.45fF
C82 b2 p2 0.02fF
C83 tb1 p1 1.17fF
C84 vdd b1 -0.00fF
C85 tb1 c2b 0.05fF
C86 c0b c1b 0.05fF
C87 pb2 tb1 0.05fF
C88 b0 tb2 0.05fF
C89 tb3 gb1 0.05fF
C90 p0 a0 0.05fF
C91 c2 c0 0.05fF
C92 pb3 pb1 0.05fF
C93 gb1 pb0 1.25fF
C94 xs3/xx/a_6_44# c3 0.07fF
C95 xs1/xx/a_6_44# c1b 0.07fF
C96 c1 c0b 0.05fF
C97 vdd b2 -0.00fF
C98 p3 gb3 0.05fF
C99 c1 xs1/xx/a_6_44# 0.07fF
C100 c0 pb1 0.11fF
C101 c0b p2 0.11fF
C102 xpg0/tb b0 0.02fF
C103 gb1 b0 0.05fF
C104 pb3 p1 0.05fF
C105 c3 xc/g32 0.05fF
C106 xc/g32 gb3 0.07fF
C107 tb2 c1b 0.05fF
C108 c3 pb0 0.05fF
C109 c2 p0 0.05fF
C110 c3b c3 0.76fF
C111 tb3 gb3 0.84fF
C112 pb2 pb3 0.05fF
C113 pb0 gb3 0.11fF
C114 gb2 tb1 0.11fF
C115 c0 p1 0.11fF
C116 c1 tb2 0.05fF
C117 vdd c0b 0.65fF
C118 vdd xc/t32 -0.00fF
C119 xs3/xx/a_6_44# p3 0.07fF
C120 c0 c2b 0.05fF
C121 p0 pb1 0.05fF
C122 c0 pb2 0.11fF
C123 tb2 p2 1.01fF
C124 p2 xpg2/xp/a_6_44# 0.06fF
C125 gb1 c1b 0.05fF
C126 b0 gb3 0.05fF
C127 b0 xc/xm/a_17_44# 0.01fF
C128 a0 c0b 0.05fF
C129 c1 gb1 0.05fF
C130 c3b xs3/xx/a_6_44# 0.07fF
C131 tb3 p3 0.89fF
C132 gb2 pb3 0.05fF
C133 b3 gb3 0.11fF
C134 p0 p1 0.05fF
C135 gb1 p2 0.05fF
C136 p3 pb0 0.05fF
C137 vdd tb2 0.05fF
C138 p0 c2b 0.05fF
C139 pb2 p0 0.05fF
C140 b1 p1 0.02fF
C141 c3 c1b 0.05fF
C142 c0 gb2 0.05fF
C143 c1b gb3 0.05fF
C144 tb3 xc/g32 0.08fF
C145 tb1 pb3 0.05fF
C146 c3b xc/g32 0.05fF
C147 b0 p3 0.05fF
C148 c2 c0b 0.05fF
C149 c1 c3 0.05fF
C150 a0 tb2 0.05fF
C151 tb3 pb0 0.11fF
C152 c1 gb3 0.11fF
C153 vdd xpg0/tb -0.02fF
C154 vdd gb1 0.41fF
C155 c3b pb0 0.05fF
C156 c3 p2 0.59fF
C157 c0 tb1 0.05fF
C158 gb3 p2 0.11fF
C159 c0b pb1 0.11fF
C160 b3 p3 0.02fF
C161 tb3 b0 0.05fF
C162 xs1/xx/a_6_44# pb1 0.07fF
C163 gb1 a0 0.05fF
C164 b0 pb0 0.05fF
C165 gb2 p0 0.11fF
C166 c2 tb2 0.05fF
C167 vdd c3 0.62fF
C168 vdd gb3 0.73fF
C169 c0b p1 0.11fF
C170 p0 tb1 0.11fF
C171 c0b c2b 0.05fF
C172 xs1/xx/a_6_44# p1 0.07fF
C173 c0 pb3 1.24fF
C174 tb2 pb1 0.11fF
C175 pb2 c0b 0.11fF
C176 p3 p2 0.05fF
C177 gb2 b2 0.11fF
C178 tb3 c1b 0.05fF
C179 a0 gb3 0.05fF
C180 c3b c1b 0.05fF
C181 pb0 c1b 0.05fF
C182 c1 xc/g32 0.30fF
C183 a0 xc/xm/a_17_44# 0.01fF
C184 xs0/xx/a_6_44# c0 0.07fF
C185 c1 tb3 0.05fF
C186 c1 c3b 0.05fF
C187 c1 pb0 0.05fF
C188 gb1 pb1 0.05fF
C189 s0 c0 0.09fF
C190 tb3 p2 0.11fF
C191 tb2 p1 0.11fF
C192 c3b p2 0.05fF
C193 pb0 p2 0.05fF
C194 vdd p3 0.45fF
C195 p0 pb3 0.05fF
C196 c2b tb2 0.05fF
C197 s2 p2 0.01fF
C198 pb2 tb2 0.05fF
C199 xpg0/xp/a_6_44# p0 0.06fF
C200 gb2 c0b 0.05fF
C201 c2 c3 0.11fF
C202 c2 gb3 0.11fF
C203 xs0/xx/a_6_44# p0 0.07fF
C204 a0 p3 0.05fF
C205 b0 p2 0.05fF
C206 gb1 p1 0.05fF
C207 c0 p0 0.11fF
C208 vdd tb3 0.05fF
C209 vdd pb0 0.65fF
C210 c3b vdd 0.33fF
C211 c3 pb1 0.05fF
C212 gb1 c2b 0.05fF
C213 tb1 c0b 0.05fF
C214 gb3 pb1 0.11fF
C215 s0 p0 0.01fF
C216 gb1 pb2 0.05fF
C217 xc/t21 gb3 0.05fF
C218 b0 xpg0/xt/a_17_44# 0.00fF
C219 tb3 a0 0.05fF
C220 c1 c1b 1.15fF
C221 gb2 tb2 0.97fF
C222 a0 pb0 0.05fF
C223 vdd b0 0.46fF
C224 c3 p1 0.05fF
C225 xs2/xx/a_6_44# p2 0.07fF
C226 gb3 p1 0.11fF
C227 c3 c2b 0.05fF
C228 c2b gb3 0.05fF
C229 c3 pb2 0.05fF
C230 vdd b3 -0.00fF
C231 gb2 a2 0.05fF
C232 a0 b0 1.29fF
C233 tb1 tb2 0.05fF
C234 pb2 gb3 0.97fF
C235 c0b pb3 0.11fF
C236 gb2 gb1 0.11fF
C237 p3 pb1 0.05fF
C238 c2 tb3 0.11fF
C239 c2 pb0 0.84fF
C240 c3b c2 0.11fF
C241 xs0/xx/a_6_44# c0b 0.07fF
C242 s3 c3 0.09fF
C243 vdd c1b 0.46fF
C244 c0 c0b 1.76fF
C245 s2 c2 0.01fF
C246 gb1 tb1 1.12fF
C247 c1 vdd 0.52fF
C248 s0 c0b 0.01fF
C249 tb3 pb1 0.11fF
C250 p3 p1 0.05fF
C251 c3b pb1 0.46fF
C252 pb0 pb1 0.05fF
C253 a0 c1b 0.21fF
C254 vdd p2 0.45fF
C255 gb2 gb3 0.11fF
C256 tb2 pb3 0.05fF
C257 xpg3/xp/a_6_44# p3 0.06fF
C258 pb2 p3 0.05fF
C259 b0 pb1 0.05fF
C260 p0 c0b 0.11fF
C261 tb3 p1 0.11fF
C262 c0 tb2 0.05fF
C263 a0 p2 0.05fF
C264 c3b p1 0.05fF
C265 pb0 p1 0.05fF
C266 s3 p3 0.01fF
C267 tb1 gb3 0.05fF
C268 tb3 c2b 0.05fF
C269 gb1 pb3 0.05fF
C270 c3b c2b 0.05fF
C271 tb3 pb2 0.11fF
C272 pb0 c2b 0.05fF
C273 xc/g21 tb2 0.02fF
C274 s1 c1b 0.01fF
C275 c3b pb2 0.05fF
C276 xs2/xx/a_6_44# c2 0.05fF
C277 pb2 pb0 0.05fF
C278 c2 c1b 0.05fF
C279 s2 c2b 0.01fF
C280 a0 xpg0/xt/a_17_44# 0.00fF
C281 s1 c1 0.09fF
C282 b0 p1 0.05fF
C283 c0 gb1 0.05fF
C284 c1 c2 0.05fF
C285 gb2 p3 0.05fF
C286 vdd a0 0.45fF
C287 s3 c3b 0.01fF
C288 c1b pb1 0.05fF
C289 pb2 b0 0.05fF
C290 p0 tb2 0.11fF
C291 c3 pb3 0.05fF
C292 c1 pb1 0.05fF
C293 pb3 gb3 0.05fF
C294 p3 tb1 0.05fF
C295 tb3 gb2 0.05fF
C296 gb2 pb0 0.11fF
C297 pb1 p2 0.05fF
C298 c0 c3 0.05fF
C299 p0 xpg0/tb 0.09fF
C300 gb1 p0 0.11fF
C301 c0 gb3 0.05fF
C302 vdd c2 0.09fF
C303 c0 xc/xm/a_17_44# -0.00fF
C304 xs2/xx/a_6_44# c2b 0.07fF
C305 c2b c1b 0.05fF
C306 xs2/xx/a_6_44# pb2 0.07fF
C307 tb3 tb1 0.05fF
C308 gb1 b1 0.11fF
C309 xc/g21 gb3 0.05fF
C310 gb2 b0 0.05fF
C311 tb1 pb0 0.11fF
C312 c1 c2b 0.11fF
C313 p2 p1 0.05fF
C314 xs3/xx/a_6_44# pb3 0.07fF
C315 vdd pb1 0.65fF
C316 p3 pb3 1.66fF
C317 vdd xc/t21 -0.02fF
C318 pb2 p2 1.84fF
C319 c3 p0 0.05fF
C320 b0 tb1 0.05fF
C321 xpg1/xp/a_6_44# p1 0.06fF
C322 p0 gb3 0.11fF
C323 s3 Gnd 0.09fF
C324 c3 Gnd 4.33fF
C325 s2 Gnd -0.01fF
C326 c2b Gnd 0.81fF
C327 s1 Gnd 0.09fF
C328 s0 Gnd 0.09fF
C329 c0b Gnd 0.21fF
C330 c1b Gnd 2.80fF
C331 tb2 Gnd 4.45fF
C332 gb2 Gnd 0.12fF
C333 tb3 Gnd 5.18fF
C334 c3b Gnd 1.12fF
C335 c4 Gnd 0.09fF
C336 c1 Gnd 2.74fF
C337 c0 Gnd 0.73fF
C338 c2 Gnd 0.78fF
C339 b3 Gnd 0.09fF
C340 pb3 Gnd 5.93fF
C341 p3 Gnd 0.12fF
C342 gb3 Gnd 0.12fF
C343 a3 Gnd 0.09fF
C344 b2 Gnd 0.09fF
C345 pb2 Gnd 5.22fF
C346 p2 Gnd 0.12fF
C347 a2 Gnd 0.09fF
C348 tb1 Gnd 3.73fF
C349 b1 Gnd 0.09fF
C350 pb1 Gnd 4.50fF
C351 p1 Gnd 0.12fF
C352 gnd Gnd 0.33fF
C353 gb1 Gnd 0.12fF
C354 a1 Gnd 0.09fF
C355 vdd Gnd 4.13fF
C356 b0 Gnd 0.71fF
C357 a0 Gnd 0.73fF
C358 pb0 Gnd 3.79fF
C359 p0 Gnd 3.51fF
.ends

.subckt cla4_reg_pex a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd gnd
Xxfs0 s0 clk qs0 vdd gnd xfs0/cb xfs0/ci dff
Xxfs1 s1 clk qs1 vdd gnd xfs1/cb xfs1/ci dff
Xxfs2 s2 clk qs2 vdd gnd xfs2/cb xfs2/ci dff
Xxfs3 s3 clk qs3 vdd gnd xfs3/cb xfs3/ci dff
Xxfc0 c0 clk cr vdd gnd xfc0/cb xfc0/ci dff
Xxfb0 b0 clk br0 vdd gnd xfb0/cb xfb0/ci dff
Xxfb1 b1 clk br1 vdd gnd xfb1/cb xfb1/ci dff
Xxfa0 a0 clk ar0 vdd gnd xfa0/cb xfa0/ci dff
Xxfb2 b2 clk br2 vdd gnd xfb2/cb xfb2/ci dff
Xxfa1 a1 clk ar1 vdd gnd xfa1/cb xfa1/ci dff
Xxfc4 c4 clk qc4 vdd gnd xfc4/cb xfc4/ci dff
Xxadd ar0 ar1 ar2 ar3 br0 br1 br2 br3 cr s0 s1 s2 s3 c4 vdd gnd xadd/c1 xadd/c2b xadd/gb3
+ xadd/p0 xadd/p1 xadd/p2 xadd/p3 xadd/c0b xadd/c3b xadd/c2 xadd/gb1 xadd/c1b xadd/tb1
+ xadd/tb2 xadd/gb2 xadd/pb0 xadd/c3 xadd/xs3/xx/a_6_44# xadd/pb1 xadd/pb2 xadd/pb3
+ xadd/xs2/xx/a_6_44# xadd/xs1/xx/a_6_44# xadd/xc/c4b xadd/xs0/xx/a_6_44# cla4
Xxfb3 b3 clk br3 vdd gnd xfb3/cb xfb3/ci dff
Xxfa3 a3 clk ar3 vdd gnd xfa3/cb xfa3/ci dff
Xxfa2 a2 clk ar2 vdd gnd xfa2/cb xfa2/ci dff
C0 xadd/c0b cr 0.03fF
C1 br2 xadd/gb2 0.29fF
C2 xadd/p1 br2 0.05fF
C3 ar3 ar1 0.05fF
C4 xfa3/cb clk 0.05fF
C5 xadd/p0 ar1 0.05fF
C6 s3 vdd 0.43fF
C7 br3 br0 0.11fF
C8 xadd/pb3 s1 0.05fF
C9 clk br0 0.11fF
C10 br1 ar3 0.11fF
C11 s3 xfs3/cb 0.01fF
C12 br1 xadd/p0 0.05fF
C13 xadd/tb1 br3 0.05fF
C14 br3 xadd/gb3 0.36fF
C15 xadd/c2b s0 0.05fF
C16 s3 s0 0.05fF
C17 xfc4/cb clk 0.05fF
C18 br2 xadd/pb1 0.05fF
C19 c4 xfc4/ci 0.05fF
C20 br3 clk 0.11fF
C21 br2 ar3 0.11fF
C22 br2 xadd/p0 0.05fF
C23 br1 ar1 0.05fF
C24 xadd/p3 s0 0.05fF
C25 c4 xadd/c2b 0.05fF
C26 c4 s3 0.11fF
C27 xadd/pb0 br3 0.05fF
C28 s2 clk 0.11fF
C29 xadd/c0b clk 0.94fF
C30 xfs1/cb s1 0.07fF
C31 s0 xadd/c3 0.05fF
C32 clk xfa2/cb 0.05fF
C33 br2 ar1 0.05fF
C34 xfc0/cb clk 0.05fF
C35 ar2 vdd 0.30fF
C36 xadd/xs0/xx/a_6_44# s0 0.09fF
C37 xfs0/cb clk 0.05fF
C38 xfs0/ci s0 0.05fF
C39 c4 xadd/p3 0.05fF
C40 br1 br2 1.71fF
C41 s1 vdd 0.57fF
C42 xadd/pb2 s1 0.05fF
C43 c4 xadd/c3 0.05fF
C44 vdd ar0 -0.00fF
C45 xadd/pb3 s2 0.05fF
C46 xadd/c3b s0 0.05fF
C47 vdd cr -0.00fF
C48 ar2 xadd/p1 0.05fF
C49 s1 xadd/c1b 0.21fF
C50 xfb0/cb clk 0.05fF
C51 s1 s0 0.51fF
C52 s1 xadd/c2 0.05fF
C53 xadd/tb2 br3 0.05fF
C54 xadd/p1 s1 0.05fF
C55 cr s0 0.54fF
C56 xadd/c1 s0 0.05fF
C57 c4 xadd/c3b 0.05fF
C58 xfb3/cb clk 0.05fF
C59 vdd br0 -0.00fF
C60 ar2 xadd/pb1 0.05fF
C61 c4 s1 0.11fF
C62 xfs1/cb clk 0.05fF
C63 ar2 ar3 3.82fF
C64 ar2 xadd/p0 0.05fF
C65 c4 cr 0.05fF
C66 c4 xadd/c1 0.05fF
C67 vdd br3 0.19fF
C68 vdd clk 3.54fF
C69 xadd/pb2 br3 0.05fF
C70 ar3 ar0 0.06fF
C71 cr ar3 0.05fF
C72 xadd/p2 s1 0.05fF
C73 clk xfs3/cb 0.05fF
C74 xadd/gb1 ar3 0.00fF
C75 ar2 ar1 4.12fF
C76 clk s0 0.11fF
C77 s2 vdd 0.57fF
C78 xfa1/cb clk 0.06fF
C79 br1 ar2 0.11fF
C80 br3 xadd/gb2 0.05fF
C81 xadd/p1 br3 0.05fF
C82 s2 s0 0.05fF
C83 ar0 ar1 4.56fF
C84 s2 xadd/c2 0.32fF
C85 cr ar1 0.05fF
C86 ar3 br0 2.76fF
C87 xadd/c0b s0 0.51fF
C88 c4 xfc4/cb 0.07fF
C89 xadd/tb1 ar3 0.00fF
C90 s3 xadd/p3 0.05fF
C91 br1 ar0 0.11fF
C92 s3 xfs3/ci 0.00fF
C93 br1 cr 0.05fF
C94 c4 clk 3.06fF
C95 ar2 br2 0.05fF
C96 xadd/gb1 br1 0.21fF
C97 s3 xadd/c3 0.41fF
C98 xfs0/cb s0 0.07fF
C99 xadd/pb3 s0 0.05fF
C100 br3 xadd/pb1 0.05fF
C101 c4 xadd/pb0 0.05fF
C102 c4 s2 0.11fF
C103 c4 xadd/c0b 0.05fF
C104 ar1 br0 0.16fF
C105 br3 ar3 0.05fF
C106 ar3 clk 0.11fF
C107 br3 xadd/p0 0.05fF
C108 br2 ar0 0.11fF
C109 br2 cr 0.05fF
C110 br1 br0 2.14fF
C111 xadd/p2 br3 0.05fF
C112 xadd/gb1 br2 0.05fF
C113 xadd/pb0 ar3 0.00fF
C114 xfs2/cb clk 0.05fF
C115 c4 xadd/pb3 0.05fF
C116 s3 xadd/c3b 0.34fF
C117 s2 xadd/p2 0.05fF
C118 s1 xadd/c2b 0.05fF
C119 s3 s1 0.05fF
C120 br3 ar1 0.05fF
C121 clk ar1 0.11fF
C122 xfs2/cb s2 0.07fF
C123 br2 br0 0.11fF
C124 xfa0/cb clk 0.05fF
C125 br1 br3 0.05fF
C126 br1 clk 0.11fF
C127 xadd/tb1 br2 0.05fF
C128 xadd/pb0 ar1 0.05fF
C129 br1 xadd/pb0 0.05fF
C130 s1 xadd/p3 0.05fF
C131 xfb2/cb clk 0.05fF
C132 xfs1/ci s1 0.05fF
C133 s1 xadd/c3 0.05fF
C134 br2 br3 1.40fF
C135 br2 clk 0.11fF
C136 s1 xadd/xs1/xx/a_6_44# 0.09fF
C137 xadd/tb2 ar3 0.00fF
C138 vdd s0 0.57fF
C139 xadd/pb2 s0 0.05fF
C140 xfs2/ci s2 0.05fF
C141 xadd/c1b s0 0.05fF
C142 xadd/pb0 br2 0.05fF
C143 xadd/c2 s0 0.05fF
C144 xadd/p1 s0 0.05fF
C145 c4 vdd 0.72fF
C146 c4 xadd/pb2 0.05fF
C147 s3 clk 0.11fF
C148 xadd/c3b s1 0.05fF
C149 ar2 ar0 0.11fF
C150 ar2 cr 0.05fF
C151 xadd/gb1 ar2 0.05fF
C152 c4 xadd/c1b 0.05fF
C153 c4 xadd/c2 0.05fF
C154 c4 s0 0.69fF
C155 s2 xadd/c2b 0.28fF
C156 s3 s2 1.48fF
C157 vdd ar3 0.16fF
C158 xadd/pb2 ar3 0.00fF
C159 c4 xadd/p1 0.05fF
C160 xfb1/cb clk 0.05fF
C161 cr ar0 0.05fF
C162 s1 xadd/c1 0.24fF
C163 xadd/pb1 s0 0.05fF
C164 ar2 br0 0.16fF
C165 xadd/p0 s0 0.05fF
C166 ar3 xadd/gb2 0.00fF
C167 xadd/tb1 ar2 0.05fF
C168 s2 xadd/p3 0.05fF
C169 xadd/p1 ar3 0.00fF
C170 xadd/p2 s0 0.05fF
C171 s2 xadd/xs2/xx/a_6_44# 0.09fF
C172 vdd ar1 0.30fF
C173 c4 xadd/xc/c4b 0.06fF
C174 s2 xadd/c3 0.05fF
C175 c4 xadd/pb1 0.05fF
C176 ar0 br0 0.05fF
C177 cr br0 0.05fF
C178 br1 vdd 0.19fF
C179 c4 xadd/p0 0.05fF
C180 ar2 br3 0.05fF
C181 ar2 clk 0.11fF
C182 s3 xadd/xs3/xx/a_6_44# 0.09fF
C183 c4 xadd/p2 0.05fF
C184 ar3 xadd/pb1 0.00fF
C185 s1 clk 0.11fF
C186 ar2 xadd/pb0 0.05fF
C187 ar3 xadd/p0 0.00fF
C188 br2 vdd 0.25fF
C189 br3 ar0 0.11fF
C190 ar0 clk 5.18fF
C191 xadd/c3b s2 0.05fF
C192 br3 cr 1.10fF
C193 cr clk 0.11fF
C194 xadd/p2 ar3 0.00fF
C195 s2 s1 0.99fF
C196 xadd/gb1 br3 0.05fF
C197 a2 Gnd 0.09fF
C198 a3 Gnd 0.09fF
C199 b3 Gnd 0.09fF
C200 s3 Gnd 7.80fF
C201 s2 Gnd 7.37fF
C202 s1 Gnd 6.93fF
C203 s0 Gnd 6.50fF
C204 c4 Gnd 1.12fF
C205 cr Gnd 8.16fF
C206 br3 Gnd 8.19fF
C207 ar3 Gnd 8.57fF
C208 br2 Gnd 8.14fF
C209 ar2 Gnd 8.53fF
C210 br1 Gnd 8.09fF
C211 ar1 Gnd 8.48fF
C212 br0 Gnd 8.00fF
C213 ar0 Gnd 8.38fF
C214 qc4 Gnd 0.09fF
C215 a1 Gnd 0.09fF
C216 b2 Gnd 0.09fF
C217 a0 Gnd 0.09fF
C218 gnd Gnd 0.34fF
C219 clk Gnd 0.52fF
C220 vdd Gnd 4.14fF
C221 b1 Gnd 0.09fF
C222 b0 Gnd 0.09fF
C223 c0 Gnd 0.09fF
C224 qs3 Gnd 0.09fF
C225 qs2 Gnd 0.09fF
C226 qs1 Gnd 0.09fF
C227 qs0 Gnd 0.09fF
.ends

