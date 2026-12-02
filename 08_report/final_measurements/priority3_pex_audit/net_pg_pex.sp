* NGSPICE file created from pg.ext - technology: scmos


.subckt nor2 vdd gnd a b y a_17_44#
M1000 y b gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.729p pd=5.04u as=0.567p ps=3.42u
M1001 y b a_17_44# vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=2.268p ps=6.12u
M1002 gnd a y Gnd CMOSN w=0.45u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1003 a_17_44# a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=0p pd=0u as=1.458p ps=5.22u
C0 y gnd 0.05fF
C1 b y 0.16fF
C2 b vdd 0.06fF
C3 vdd y 0.02fF
C4 a y 0.09fF
C5 vdd a 0.06fF
C6 gnd Gnd 0.09fF
C7 y Gnd 0.20fF
C8 b Gnd 0.26fF
C9 a Gnd 0.23fF
C10 vdd Gnd 1.99fF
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
C0 b y 0.13fF
C1 b vdd 0.06fF
C2 vdd y 0.09fF
C3 a y 0.06fF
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
C0 a y 0.07fF
C1 a vdd 0.06fF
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
C0 vdd b 0.06fF
C1 vdd c 0.06fF
C2 a_6_44# y 0.05fF
C3 vdd a 0.06fF
C4 a_6_44# b 0.06fF
C5 vdd a_6_44# 0.23fF
C6 a_6_44# a 0.06fF
C7 b y 0.13fF
C8 vdd y 0.05fF
C9 y c 0.05fF
C10 gnd Gnd 0.08fF
C11 y Gnd 0.12fF
C12 c Gnd 0.26fF
C13 b Gnd 0.26fF
C14 a Gnd 0.23fF
C15 vdd Gnd 2.65fF
.ends

.subckt pg_pex a b gb tb p pb vdd gnd
Xxt_2 vdd gnd a b tb xt_2/a_17_44# nor2
Xxg_2 vdd gnd a b gb nand2
Xxg vdd gnd a b gb nand2
Xxi vdd gnd p pb inv_5_10
Xxp vdd gnd a b tb p xp/a_6_44# aoi21
Xxt vdd gnd a b tb xt/a_17_44# nor2
C0 vdd b 0.72fF
C1 tb b 0.44fF
C2 a vdd 0.46fF
C3 tb a 0.12fF
C4 gb vdd 1.04fF
C5 p vdd 0.19fF
C6 tb p 0.10fF
C7 tb vdd 1.54fF
C8 a b 0.53fF
C9 xp/a_6_44# b 0.21fF
C10 gb b 0.47fF
C11 xt_2/a_17_44# b 0.02fF
C12 a xp/a_6_44# 0.01fF
C13 p b 0.12fF
C14 xt/a_17_44# b 0.02fF
C15 gb a 0.26fF
C16 xt_2/a_17_44# a 0.02fF
C17 xt/a_17_44# a 0.02fF
C18 p xp/a_6_44# 0.02fF
C19 tb 0 0.52fF
C20 p 0 0.41fF
C21 pb 0 0.09fF
C22 gnd 0 0.33fF
C23 gb 0 0.28fF
C24 b 0 0.68fF
C25 a 0 0.68fF
C26 vdd 0 1.14fF
.ends

