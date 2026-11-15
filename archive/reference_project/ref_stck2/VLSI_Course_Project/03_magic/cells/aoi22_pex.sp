* NGSPICE file created from aoi22.ext - technology: scmos

.subckt aoi22_pex vdd gnd a b d c y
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
C1 a_6_44# c 0.06fF
C2 b y 0.07fF
C3 a_6_44# b 0.06fF
C4 vdd d 0.06fF
C5 vdd a 0.06fF
C6 d y 0.12fF
C7 a_6_44# d 0.06fF
C8 a_6_44# a 0.06fF
C9 vdd y 0.05fF
C10 vdd a_6_44# 0.09fF
C11 vdd c 0.06fF
C12 vdd b 0.06fF
C13 a_6_44# Gnd 0.00fF
C14 gnd Gnd 0.12fF
C15 y Gnd 0.12fF
C16 c Gnd 0.26fF
C17 d Gnd 0.26fF
C18 b Gnd 0.26fF
C19 a Gnd 0.23fF
C20 vdd Gnd 3.31fF
.ends

