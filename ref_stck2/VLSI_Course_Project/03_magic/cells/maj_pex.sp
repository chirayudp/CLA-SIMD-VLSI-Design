* NGSPICE file created from maj.ext - technology: scmos

.subckt maj_pex vdd gnd b a c y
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
C0 vdd y 0.07fF
C1 c b 0.00fF
C2 a a_49_44# 0.09fF
C3 b a 0.06fF
C4 a_49_10# a 0.22fF
C5 a gnd 0.01fF
C6 a a_17_10# 0.01fF
C7 c a 0.00fF
C8 vdd a_49_44# 0.10fF
C9 vdd b 0.13fF
C10 c y 0.05fF
C11 vdd c 0.06fF
C12 a y 0.11fF
C13 b a_49_44# 0.09fF
C14 vdd a 0.13fF
C15 a_49_10# b 0.18fF
C16 b gnd 0.64fF
C17 a_49_10# gnd 0.02fF
C18 b a_17_10# 0.01fF
C19 a_49_10# Gnd 0.10fF
C20 a_49_44# Gnd 0.00fF
C21 gnd Gnd 0.29fF
C22 y Gnd 0.08fF
C23 c Gnd 0.26fF
C24 a Gnd 0.34fF
C25 b Gnd 0.45fF
C26 vdd Gnd 3.97fF
.ends

