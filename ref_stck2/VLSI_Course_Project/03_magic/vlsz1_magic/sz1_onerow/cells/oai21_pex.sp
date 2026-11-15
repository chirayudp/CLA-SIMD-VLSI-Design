* NGSPICE file created from oai21.ext - technology: scmos

.subckt oai21_pex vdd gnd c a b y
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
C0 vdd c 0.06fF
C1 a a_17_10# 0.06fF
C2 vdd y 0.11fF
C3 vdd a 0.06fF
C4 a_17_10# gnd 0.37fF
C5 b y 0.12fF
C6 c y 0.06fF
C7 b a_17_10# 0.06fF
C8 b vdd 0.06fF
C9 a y 0.13fF
C10 y a_17_10# 0.09fF
C11 a_17_10# Gnd 0.03fF
C12 gnd Gnd 0.08fF
C13 y Gnd 0.13fF
C14 c Gnd 0.23fF
C15 b Gnd 0.26fF
C16 a Gnd 0.26fF
C17 vdd Gnd 2.65fF
.ends

