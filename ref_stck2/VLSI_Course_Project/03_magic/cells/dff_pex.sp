* NGSPICE file created from dff.ext - technology: scmos

.subckt inv_10_20 vdd gnd a y
M1000 y a gnd Gnd CMOSN w=0.9u l=0.18u
+  ad=0.729p pd=3.42u as=0.729p ps=3.42u
M1001 y a vdd vdd CMOSP w=1.8u l=0.18u
+  ad=1.458p pd=5.22u as=1.458p ps=5.22u
C0 vdd y 0.02fF
C1 vdd a 0.06fF
C2 a y 0.07fF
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
C0 vdd y 0.02fF
C1 vdd a 0.06fF
C2 a y 0.07fF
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
C0 gnd b 0.07fF
C1 b cp 0.11fF
C2 vdd a 0.02fF
C3 b vdd 0.02fF
C4 cn a 0.11fF
C5 vdd cp 0.20fF
C6 gnd a 0.07fF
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
C0 cn a 0.11fF
C1 vdd b 0.02fF
C2 a vdd 0.02fF
C3 b gnd 0.07fF
C4 a gnd 0.07fF
C5 b cp 0.11fF
C6 vdd cp 0.20fF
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
C1 ci cb 0.89fF
C2 s1 m2 0.05fF
C3 cb m1 0.52fF
C4 ci vdd 1.22fF
C5 vdd m1 2.01fF
C6 ci d 0.01fF
C7 ci s1 0.20fF
C8 cb m1f 0.11fF
C9 m1f vdd 0.85fF
C10 cb s1f 0.02fF
C11 s1f vdd 0.52fF
C12 gnd s1 0.00fF
C13 ci m2 0.35fF
C14 s1f q 0.14fF
C15 m2 m1 0.32fF
C16 s1 s1f 0.16fF
C17 ci m1 0.26fF
C18 m1f m2 0.20fF
C19 ci m1f 0.13fF
C20 m1f m1 0.21fF
C21 ci s1f 0.11fF
C22 cb vdd 2.32fF
C23 cb clk 0.42fF
C24 clk vdd 0.24fF
C25 vdd q 0.31fF
C26 cb d 0.01fF
C27 cb s1 0.33fF
C28 s1 vdd 2.55fF
C29 s1 q 0.24fF
C30 cb m2 0.29fF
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

