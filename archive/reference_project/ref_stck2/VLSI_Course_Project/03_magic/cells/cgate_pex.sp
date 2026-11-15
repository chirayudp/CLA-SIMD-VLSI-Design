* NGSPICE file created from cgate.ext - technology: scmos

.subckt nand2 vdd gnd a b y
M1000 a_17_10# a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=1.134p pd=4.32u as=0.729p ps=3.42u
M1001 y b vdd vdd CMOSP w=0.9u l=0.18u
+  ad=1.458p pd=6.84u as=1.134p ps=4.32u
M1002 vdd a y vdd CMOSP w=0.9u l=0.18u
+  ad=0p pd=0u as=0p ps=0u
M1003 y b a_17_10# Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0p ps=0u
C0 y a 0.06fF
C1 y b 0.13fF
C2 vdd a 0.06fF
C3 vdd b 0.06fF
C4 y vdd 0.09fF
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
C0 y vdd 0.02fF
C1 y a 0.07fF
C2 vdd a 0.06fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
.ends

.subckt inv_10_20 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
M1001 y a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.458p ps=5.22u
C0 y vdd 0.02fF
C1 y a 0.07fF
C2 vdd a 0.06fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
.ends

.subckt cgate_pex c4 mode cin1 vdd gnd
Xxn vdd gnd c4 mb nb nand2
Xxim vdd gnd mode mb inv_5_10
Xxio vdd gnd nb cin1 inv_10_20
C0 mb c4 0.00fF
C1 nb cin1 0.01fF
C2 mb mode 0.01fF
C3 mb nb 0.12fF
C4 nb vdd 0.34fF
C5 mb vdd 0.23fF
C6 cin1 0 -0.02fF
C7 nb 0 0.43fF
C8 gnd 0 0.34fF
C9 mode 0 0.09fF
C10 vdd 0 0.45fF
C11 mb 0 0.54fF
C12 c4 0 0.09fF
.ends

