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
C0 y c 0.05fF
C1 a_49_44# vdd 0.10fF
C2 b a_49_10# 0.18fF
C3 a a_49_10# 0.22fF
C4 vdd c 0.06fF
C5 b gnd 0.64fF
C6 y a 0.11fF
C7 b a_49_44# 0.09fF
C8 a a_49_44# 0.09fF
C9 b vdd 0.13fF
C10 a vdd 0.13fF
C11 gnd a_49_10# 0.02fF
C12 a b 0.06fF
C13 y vdd 0.07fF
C14 a_49_10# Gnd 0.10fF
C15 gnd Gnd 0.29fF
C16 y Gnd 0.08fF
C17 c Gnd 0.26fF
C18 a Gnd 0.34fF
C19 b Gnd 0.45fF
C20 vdd Gnd 3.97fF
.ends

