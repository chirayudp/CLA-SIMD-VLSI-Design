* Regenerated PEX netlist for dff from 03_magic/extracted/dff.spice (Chirayu D P, 2025102013)
* NGSPICE file created from dff.ext - technology: scmos


.subckt inv_10_20 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
M1001 y a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.458p ps=5.22u
C0 y vdd 0.02fF
C1 vdd a 0.06fF
C2 y a 0.07fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
.ends

.subckt inv_5_10 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.45u l=0.18u
+  ad=0.3645p pd=2.52u as=0.3645p ps=2.52u
M1001 y a vdd vdd CMOSP w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
C0 a vdd 0.06fF
C1 y vdd 0.02fF
C2 y a 0.07fF
C3 gnd Gnd 0.02fF
C4 y Gnd 0.13fF
C5 a Gnd 0.23fF
C6 vdd Gnd 1.33fF
.ends

.subckt tg_10_20 vdd gnd a b cn cp
M1000 b cn a Gnd CMOSN w=0.9u l=0.18u
+  ad=0.648p pd=3.24u as=0.648p ps=3.24u
M1001 b cp a vdd CMOSP w=1.8u l=0.18u
+  ad=1.296p pd=5.04u as=1.296p ps=5.04u
C0 cp vdd 0.20fF
C1 b gnd 0.07fF
C2 b vdd 0.02fF
C3 a gnd 0.07fF
C4 a cn 0.11fF
C5 b cp 0.11fF
C6 a vdd 0.02fF
C7 gnd Gnd 0.09fF
C8 cn Gnd 0.27fF
C9 b Gnd 0.14fF
C10 a Gnd 0.14fF
C11 cp Gnd 0.12fF
C12 vdd Gnd 1.99fF
.ends

.subckt tg_5_10 vdd gnd a b cn cp
M1000 b cn a Gnd CMOSN w=0.45u l=0.18u
+  ad=0.324p pd=2.34u as=0.324p ps=2.34u
M1001 b cp a vdd CMOSP w=0.9u l=0.18u
+  ad=0.648p pd=3.24u as=0.648p ps=3.24u
C0 cp vdd 0.20fF
C1 b gnd 0.07fF
C2 vdd b 0.02fF
C3 a gnd 0.07fF
C4 a cn 0.11fF
C5 cp b 0.11fF
C6 vdd a 0.02fF
C7 gnd Gnd 0.09fF
C8 cn Gnd 0.27fF
C9 b Gnd 0.17fF
C10 a Gnd 0.17fF
C11 cp Gnd 0.12fF
C12 vdd Gnd 1.99fF
.ends

.subckt dff_pex d clk q vdd gnd
Xxck1_2 vdd gnd clk cb inv_10_20
Xxck1_3 vdd gnd clk cb inv_10_20
Xxi1 vdd gnd m1 m2 inv_10_20
Xxi2 vdd gnd m2 m1f inv_5_10
Xxi3 vdd gnd s1 q inv_10_20
Xxi4 vdd gnd q s1f inv_5_10
Xxck1 vdd gnd clk cb inv_10_20
Xxck2 vdd gnd cb ci inv_10_20
Xxt3_2 vdd gnd m2 s1 ci cb tg_10_20
Xxi3_2 vdd gnd s1 q inv_10_20
Xxt1 vdd gnd d m1 cb ci tg_10_20
Xxt2 vdd gnd m1f m1 ci cb tg_5_10
Xxt3 vdd gnd m2 s1 ci cb tg_10_20
Xxt4 vdd gnd s1f s1 cb ci tg_5_10
Xxi1_2 vdd gnd m1 m2 inv_10_20
C0 vdd m2 1.69fF
C1 m1 ci 0.26fF
C2 cb clk 0.42fF
C3 m1 m1f 0.21fF
C4 vdd s1f 0.52fF
C5 m1f ci 0.13fF
C6 s1 ci 0.20fF
C7 vdd cb 2.32fF
C8 vdd q 0.31fF
C9 cb m2 0.29fF
C10 cb s1f 0.02fF
C11 s1f q 0.14fF
C12 m1 vdd 2.01fF
C13 vdd ci 1.22fF
C14 vdd m1f 0.85fF
C15 vdd s1 2.55fF
C16 m1 m2 0.32fF
C17 m2 ci 0.35fF
C18 m2 m1f 0.20fF
C19 s1 m2 0.05fF
C20 s1f ci 0.11fF
C21 s1 s1f 0.16fF
C22 m1 cb 0.52fF
C23 vdd clk 0.24fF
C24 cb ci 0.89fF
C25 cb m1f 0.11fF
C26 cb s1 0.33fF
C27 s1 q 0.24fF
C28 m1 0 0.17fF
C29 d 0 0.09fF
C30 ci 0 0.74fF
C31 s1 0 0.51fF
C32 gnd 0 0.34fF
C33 clk 0 0.86fF
C34 vdd 0 2.20fF
C35 s1f 0 0.48fF
C36 q 0 0.29fF
C37 m1f 0 0.33fF
C38 m2 0 0.79fF
C39 cb 0 0.59fF
.ends

