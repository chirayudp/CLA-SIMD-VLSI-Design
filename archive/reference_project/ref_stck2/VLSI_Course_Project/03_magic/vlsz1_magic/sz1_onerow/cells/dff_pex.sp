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
C0 vdd a 0.02fF
C1 b gnd 0.07fF
C2 a cn 0.11fF
C3 b cp 0.11fF
C4 vdd cp 0.20fF
C5 b vdd 0.02fF
C6 a gnd 0.07fF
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
C1 b vdd 0.02fF
C2 a cn 0.11fF
C3 b gnd 0.07fF
C4 cp b 0.11fF
C5 a vdd 0.02fF
C6 a gnd 0.07fF
C7 gnd Gnd 0.09fF
C8 cn Gnd 0.27fF
C9 b Gnd 0.17fF
C10 a Gnd 0.17fF
C11 cp Gnd 0.12fF
C12 vdd Gnd 1.99fF
.ends

.subckt dff_pex d clk q vdd gnd
Xxi1 vdd gnd m1 m2 inv_10_20
Xxi2 vdd gnd m2 m1f inv_5_10
Xxi3 vdd gnd s1 q inv_10_20
Xxi4 vdd gnd q s1f inv_5_10
Xxck1 vdd gnd clk cb inv_10_20
Xxck2 vdd gnd cb ci inv_10_20
Xxt1 vdd gnd d m1 cb ci tg_10_20
Xxt2 vdd gnd m1f m1 ci cb tg_5_10
Xxt3 vdd gnd m2 s1 ci cb tg_10_20
Xxt4 vdd gnd s1f s1 cb ci tg_5_10
C0 q s1f 0.12fF
C1 m1 ci 0.41fF
C2 ci m2 0.19fF
C3 q cb 0.11fF
C4 q s1 0.26fF
C5 ci vdd 1.61fF
C6 cb s1f 0.10fF
C7 s1 s1f 0.11fF
C8 s1 cb 0.14fF
C9 q vdd 0.76fF
C10 m1f cb 0.12fF
C11 d cb 0.01fF
C12 vdd s1f 0.77fF
C13 m1 cb 0.20fF
C14 m2 cb 0.17fF
C15 m1 m1f 0.11fF
C16 m1f m2 0.27fF
C17 vdd cb 1.11fF
C18 clk cb 0.01fF
C19 s1 vdd 1.56fF
C20 m1f vdd 0.77fF
C21 ci q 0.11fF
C22 m1 m2 0.34fF
C23 m1 vdd 1.56fF
C24 m2 vdd 1.14fF
C25 ci s1f 0.11fF
C26 ci cb 0.79fF
C27 ci s1 0.40fF
C28 ci m1f 0.15fF
C29 d ci 0.01fF
C30 s1f 0 0.76fF
C31 m1f 0 0.76fF
C32 d 0 0.09fF
C33 ci 0 0.20fF
C34 cb 0 0.91fF
C35 gnd 0 -0.90fF
C36 clk 0 0.09fF
C37 vdd 0 1.51fF
C38 q 0 -0.65fF
C39 s1 0 0.55fF
C40 m2 0 0.60fF
C41 m1 0 -1.52fF
.ends

