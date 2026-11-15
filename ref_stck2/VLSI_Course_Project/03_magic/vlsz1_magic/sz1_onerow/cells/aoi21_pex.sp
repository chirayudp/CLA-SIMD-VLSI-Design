* NGSPICE file created from aoi21.ext - technology: scmos

.subckt aoi21_pex vdd gnd a b c y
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
C0 b a_6_44# 0.06fF
C1 vdd y 0.05fF
C2 vdd a 0.06fF
C3 y a_6_44# 0.05fF
C4 a a_6_44# 0.06fF
C5 vdd a_6_44# 0.23fF
C6 b y 0.13fF
C7 c y 0.05fF
C8 b vdd 0.06fF
C9 vdd c 0.06fF
C10 a_6_44# Gnd 0.00fF
C11 gnd Gnd 0.08fF
C12 y Gnd 0.12fF
C13 c Gnd 0.26fF
C14 b Gnd 0.26fF
C15 a Gnd 0.23fF
C16 vdd Gnd 2.65fF
.ends

