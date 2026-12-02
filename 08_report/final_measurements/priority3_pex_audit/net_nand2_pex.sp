* NGSPICE file created from nand2.ext - technology: scmos


.subckt nand2_pex vdd gnd a b y
M1000 a_17_10# a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=0.729p ps=3.42u
M1001 y b vdd vdd CMOSP w=0.9u l=0.18u
+  ad=1.458p pd=6.84u as=1.134p ps=4.32u
M1002 vdd a y vdd CMOSP w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1003 y b a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0p ps=0u
C0 a y 0.06fF
C1 vdd y 0.09fF
C2 vdd b 0.06fF
C3 b y 0.13fF
C4 vdd a 0.06fF
C5 gnd Gnd 0.06fF
C6 y Gnd 0.14fF
C7 b Gnd 0.26fF
C8 a Gnd 0.23fF
C9 vdd Gnd 1.99fF
.ends

