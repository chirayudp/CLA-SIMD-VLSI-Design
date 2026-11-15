** sch_path: /home/claude/w/02_spice/xschem/dff.sch
.subckt dff d clk vdd q
*.ipin d
*.ipin clk
*.ipin vdd
*.opin q
xck1 clk vdd cb inv wn=10 wp=20
xck1_2 clk vdd cb inv wn=10 wp=20
xck1_3 clk vdd cb inv wn=10 wp=20
xck2 cb vdd ci inv wn=10 wp=20
xt1 d cb ci vdd m1 tg wn=10 wp=20
xi1 m1 vdd m2 inv wn=10 wp=20
xi1_2 m1 vdd m2 inv wn=10 wp=20
xi2 m2 vdd m1f inv wn=5 wp=10
xt2 m1f ci cb vdd m1 tg wn=5 wp=10
xt3 m2 ci cb vdd s1 tg wn=10 wp=20
xt3_2 m2 ci cb vdd s1 tg wn=10 wp=20
xi3 s1 vdd q inv wn=10 wp=20
xi3_2 s1 vdd q inv wn=10 wp=20
xi4 q vdd s1f inv wn=5 wp=10
xt4 s1f cb ci vdd s1 tg wn=5 wp=10
.ends

* expanding   symbol:  inv.sym # of pins=3
** sym_path: /home/claude/w/02_spice/xschem/inv.sym
** sch_path: /home/claude/w/02_spice/xschem/inv.sch
.subckt inv a vdd y  wn=10 wp=20
*.ipin a
*.ipin vdd
*.opin y
MP y a vdd vdd CMOSP w='LAMBDA*wp ' l='LAMBDA*2 '
MN y a 0 0 CMOSN w='LAMBDA*wn ' l='LAMBDA*2 '
.ends


* expanding   symbol:  tg.sym # of pins=5
** sym_path: /home/claude/w/02_spice/xschem/tg.sym
** sch_path: /home/claude/w/02_spice/xschem/tg.sch
.subckt tg a cn cp vdd b  wn=10 wp=20
*.ipin a
*.ipin cn
*.ipin cp
*.ipin vdd
*.opin b
MP b cp a vdd CMOSP w='LAMBDA*wp ' l='LAMBDA*2 '
MN a cn b 0 CMOSN w='LAMBDA*wn ' l='LAMBDA*2 '
.ends

