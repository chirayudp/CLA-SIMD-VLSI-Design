* NGSPICE file created from dff.ext - technology: scmos

.subckt inv_10_20 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
M1001 y a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.458p ps=5.22u
C0 y a 0.07fF
C1 vdd y 0.02fF
C2 vdd a 0.06fF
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
C0 y a 0.07fF
C1 vdd y 0.02fF
C2 vdd a 0.06fF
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
C0 cn a 0.11fF
C1 b cp 0.11fF
C2 gnd a 0.07fF
C3 b gnd 0.07fF
C4 vdd a 0.02fF
C5 vdd b 0.02fF
C6 vdd cp 0.20fF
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
C1 b cp 0.11fF
C2 a vdd 0.02fF
C3 a cn 0.11fF
C4 b vdd 0.02fF
C5 a gnd 0.07fF
C6 b gnd 0.07fF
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
C0 q s1 0.24fF
C1 ci d 0.01fF
C2 cb d 0.01fF
C3 s1f q 0.14fF
C4 ci cb 0.89fF
C5 vdd m2 1.69fF
C6 vdd clk 0.24fF
C7 s1f s1 0.16fF
C8 s1 gnd 0.00fF
C9 ci m2 0.35fF
C10 vdd m1 2.01fF
C11 vdd q 0.31fF
C12 cb m2 0.29fF
C13 cb clk 0.42fF
C14 vdd m1f 0.85fF
C15 ci m1 0.26fF
C16 vdd s1 2.55fF
C17 cb m1 0.52fF
C18 ci m1f 0.13fF
C19 vdd s1f 0.52fF
C20 cb m1f 0.11fF
C21 ci s1 0.20fF
C22 cb s1 0.33fF
C23 s1f ci 0.11fF
C24 m1 m2 0.32fF
C25 s1f cb 0.02fF
C26 m2 m1f 0.20fF
C27 s1 m2 0.05fF
C28 m1 m1f 0.21fF
C29 vdd ci 1.22fF
C30 vdd cb 2.32fF
C31 m1 0 0.17fF
C32 d 0 0.09fF
C33 ci 0 0.74fF
C34 s1 0 0.51fF
C35 gnd 0 0.34fF
C36 clk 0 0.86fF
C37 vdd 0 2.20fF
C38 s1f 0 0.48fF
C39 q 0 0.29fF
C40 m1f 0 0.33fF
C41 m2 0 0.79fF
C42 cb 0 0.59fF
.ends

