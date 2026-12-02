* NGSPICE file created from pg0.ext - technology: scmos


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
C0 a_6_44# b 0.06fF
C1 vdd a 0.06fF
C2 a_6_44# a 0.06fF
C3 c y 0.05fF
C4 vdd c 0.06fF
C5 vdd y 0.05fF
C6 a_6_44# y 0.05fF
C7 vdd a_6_44# 0.23fF
C8 b y 0.13fF
C9 vdd b 0.06fF
C10 gnd Gnd 0.08fF
C11 y Gnd 0.12fF
C12 c Gnd 0.26fF
C13 b Gnd 0.26fF
C14 a Gnd 0.23fF
C15 vdd Gnd 2.65fF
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
C1 vdd a 0.06fF
C2 vdd b 0.06fF
C3 y vdd 0.02fF
C4 y gnd 0.05fF
C5 y a 0.09fF
C6 gnd Gnd 0.09fF
C7 y Gnd 0.20fF
C8 b Gnd 0.26fF
C9 a Gnd 0.23fF
C10 vdd Gnd 1.99fF
.ends

.subckt pg0_pex a b tb p pb vdd gnd
Xxi vdd gnd p pb inv_5_10
Xxp vdd gnd a b tb p xp/a_6_44# aoi21
Xxt vdd gnd a b tb xt/a_17_44# nor2
C0 b a 0.12fF
C1 xp/a_6_44# a 0.01fF
C2 p tb 0.10fF
C3 vdd p 0.18fF
C4 a tb 0.06fF
C5 vdd a 0.14fF
C6 xt/a_17_44# a 0.02fF
C7 xp/a_6_44# b 0.25fF
C8 b tb 0.22fF
C9 vdd b 0.11fF
C10 vdd tb 0.92fF
C11 xt/a_17_44# b 0.01fF
C12 p b 0.12fF
C13 xp/a_6_44# p 0.02fF
C14 gnd 0 0.31fF
C15 tb 0 0.61fF
C16 b 0 0.60fF
C17 a 0 0.61fF
C18 vdd 0 0.57fF
C19 p 0 0.12fF
C20 pb 0 0.09fF
.ends

