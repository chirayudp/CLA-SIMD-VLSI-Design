* NGSPICE file created from sum.ext - technology: scmos


.subckt aoi22 vdd gnd a b d c y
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
C0 y d 0.12fF
C1 vdd b 0.06fF
C2 y vdd 0.05fF
C3 c a_6_44# 0.06fF
C4 a a_6_44# 0.06fF
C5 d a_6_44# 0.06fF
C6 y b 0.07fF
C7 vdd a_6_44# 0.09fF
C8 b a_6_44# 0.06fF
C9 y a_6_44# 0.09fF
C10 vdd c 0.06fF
C11 vdd a 0.06fF
C12 vdd d 0.06fF
C13 gnd Gnd 0.12fF
C14 y Gnd 0.12fF
C15 c Gnd 0.26fF
C16 d Gnd 0.26fF
C17 b Gnd 0.26fF
C18 a Gnd 0.23fF
C19 vdd Gnd 3.31fF
.ends

.subckt sum_pex pb cb p c s vdd gnd
Xxx vdd gnd pb cb c p s aoi22
C0 gnd 0 0.26fF
C1 s 0 0.09fF
C2 p 0 0.09fF
C3 c 0 0.09fF
C4 cb 0 0.09fF
C5 pb 0 0.09fF
C6 vdd 0 0.32fF
.ends

