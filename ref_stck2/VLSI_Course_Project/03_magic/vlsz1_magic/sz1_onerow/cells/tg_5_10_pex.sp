* NGSPICE file created from tg_5_10.ext - technology: scmos

.subckt tg_5_10_pex vdd gnd a b cn cp
M1000 b cn a Gnd CMOSN w=0.45u l=0.18u
+  ad=0.324p pd=2.34u as=0.324p ps=2.34u
M1001 b cp a vdd CMOSP w=0.9u l=0.18u
+  ad=0.648p pd=3.24u as=0.648p ps=3.24u
C0 cn a 0.11fF
C1 vdd cp 0.20fF
C2 gnd a 0.07fF
C3 gnd b 0.07fF
C4 vdd a 0.02fF
C5 vdd b 0.02fF
C6 b cp 0.11fF
C7 gnd Gnd 0.09fF
C8 cn Gnd 0.27fF
C9 b Gnd 0.17fF
C10 a Gnd 0.17fF
C11 cp Gnd 0.12fF
C12 vdd Gnd 1.99fF
.ends

