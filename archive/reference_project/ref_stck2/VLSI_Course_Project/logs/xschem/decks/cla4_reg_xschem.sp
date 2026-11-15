** sch_path: /home/claude/w/02_spice/xschem/cla4_reg.sch
.subckt cla4_reg a0 a1 a2 a3 b0 b1 b2 b3 c0 clk vdd qs0 qs1 qs2 qs3 qc4
*.ipin a0
*.ipin a1
*.ipin a2
*.ipin a3
*.ipin b0
*.ipin b1
*.ipin b2
*.ipin b3
*.ipin c0
*.ipin clk
*.ipin vdd
*.opin qs0
*.opin qs1
*.opin qs2
*.opin qs3
*.opin qc4
xadd ar0 ar1 ar2 ar3 br0 br1 br2 br3 cr vdd s0 s1 s2 s3 c4 cla4
xfa0 a0 clk vdd ar0 dff
xfa1 a1 clk vdd ar1 dff
xfa2 a2 clk vdd ar2 dff
xfa3 a3 clk vdd ar3 dff
xfb0 b0 clk vdd br0 dff
xfb1 b1 clk vdd br1 dff
xfb2 b2 clk vdd br2 dff
xfb3 b3 clk vdd br3 dff
xfc0 c0 clk vdd cr dff
xfs0 s0 clk vdd qs0 dff
xfs1 s1 clk vdd qs1 dff
xfs2 s2 clk vdd qs2 dff
xfs3 s3 clk vdd qs3 dff
xfc4 c4 clk vdd qc4 dff
.ends

* expanding   symbol:  cla4.sym # of pins=15
** sym_path: /home/claude/w/02_spice/xschem/cla4.sym
** sch_path: /home/claude/w/02_spice/xschem/cla4.sch
.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 vdd s0 s1 s2 s3 c4
*.ipin a0
*.ipin a1
*.ipin a2
*.ipin a3
*.ipin b0
*.ipin b1
*.ipin b2
*.ipin b3
*.ipin c0
*.ipin vdd
*.opin s0
*.opin s1
*.opin s2
*.opin s3
*.opin c4
xpg0 a0 b0 vdd tb0 p0 pb0 pg0
xpg1 a1 b1 vdd gb1 tb1 p1 pb1 pg
xpg2 a2 b2 vdd gb2 tb2 p2 pb2 pg
xpg3 a3 b3 vdd gb3 tb3 p3 pb3 pg
xc a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 vdd c0b c1b c1 c2b c2 c3b c3 c4 carry4
xs0 pb0 c0b p0 c0 vdd s0 sum
xs1 pb1 c1b p1 c1 vdd s1 sum
xs2 pb2 c2b p2 c2 vdd s2 sum
xs3 pb3 c3b p3 c3 vdd s3 sum
.ends


* expanding   symbol:  dff.sym # of pins=4
** sym_path: /home/claude/w/02_spice/xschem/dff.sym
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


* expanding   symbol:  pg0.sym # of pins=6
** sym_path: /home/claude/w/02_spice/xschem/pg0.sym
** sch_path: /home/claude/w/02_spice/xschem/pg0.sch
.subckt pg0 a b vdd tb p pb
*.ipin a
*.ipin b
*.ipin vdd
*.opin tb
*.opin p
*.opin pb
xt a b vdd tb nor2
xp a b tb vdd p aoi21
xi p vdd pb inv wn=5 wp=10
.ends


* expanding   symbol:  pg.sym # of pins=7
** sym_path: /home/claude/w/02_spice/xschem/pg.sym
** sch_path: /home/claude/w/02_spice/xschem/pg.sch
.subckt pg a b vdd gb tb p pb
*.ipin a
*.ipin b
*.ipin vdd
*.opin gb
*.opin tb
*.opin p
*.opin pb
xg a b vdd gb nand2
xg_2 a b vdd gb nand2
xt a b vdd tb nor2
xt_2 a b vdd tb nor2
xp a b tb vdd p aoi21
xi p vdd pb inv wn=5 wp=10
.ends


* expanding   symbol:  carry4.sym # of pins=18
** sym_path: /home/claude/w/02_spice/xschem/carry4.sym
** sch_path: /home/claude/w/02_spice/xschem/carry4.sch
.subckt carry4 a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 vdd c0b c1b c1 c2b c2 c3b c3 c4
*.ipin a0
*.ipin b0
*.ipin c0
*.ipin gb1
*.ipin gb2
*.ipin gb3
*.ipin tb1
*.ipin tb2
*.ipin tb3
*.ipin vdd
*.opin c0b
*.opin c1b
*.opin c1
*.opin c2b
*.opin c2
*.opin c3b
*.opin c3
*.opin c4
xi0 c0 vdd c0b inv wn=5 wp=10
xm a0 b0 c0 vdd c1b maj
xm_2 a0 b0 c0 vdd c1b maj
xm_3 a0 b0 c0 vdd c1b maj
xi1 c1b vdd c1 inv wn=5 wp=10
xi1_2 c1b vdd c1 inv wn=5 wp=10
xo2 tb1 c1b gb1 vdd c2 oai21
xo2_2 tb1 c1b gb1 vdd c2 oai21
xi2 c2 vdd c2b inv wn=5 wp=10
xg21 tb2 gb1 gb2 vdd g21 oai21
xt21 tb2 tb1 vdd t21 nor2
xg32 tb3 gb2 gb3 vdd g32 oai21
xt32 tb3 tb2 vdd t32 nor2
xa3 t21 c1 g21 vdd c3b aoi21
xa3_2 t21 c1 g21 vdd c3b aoi21
xi3 c3b vdd c3 inv wn=5 wp=10
xi3_2 c3b vdd c3 inv wn=5 wp=10
xi3_3 c3b vdd c3 inv wn=5 wp=10
xa4 t32 c2 g32 vdd c4b aoi21
xi4 c4b vdd c4 inv wn=5 wp=10
.ends


* expanding   symbol:  sum.sym # of pins=6
** sym_path: /home/claude/w/02_spice/xschem/sum.sym
** sch_path: /home/claude/w/02_spice/xschem/sum.sch
.subckt sum pb cb p c vdd s
*.ipin pb
*.ipin cb
*.ipin p
*.ipin c
*.ipin vdd
*.opin s
xx pb cb p c vdd s aoi22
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


* expanding   symbol:  nor2.sym # of pins=4
** sym_path: /home/claude/w/02_spice/xschem/nor2.sym
** sch_path: /home/claude/w/02_spice/xschem/nor2.sch
.subckt nor2 a b vdd y
*.ipin a
*.ipin b
*.ipin vdd
*.opin y
MP1 m a vdd vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MP2 y b m vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MN1 y a 0 0 CMOSN w='LAMBDA*5 ' l='LAMBDA*2 '
MN2 y b 0 0 CMOSN w='LAMBDA*5 ' l='LAMBDA*2 '
.ends


* expanding   symbol:  aoi21.sym # of pins=5
** sym_path: /home/claude/w/02_spice/xschem/aoi21.sym
** sch_path: /home/claude/w/02_spice/xschem/aoi21.sch
.subckt aoi21 a b c vdd y
*.ipin a
*.ipin b
*.ipin c
*.ipin vdd
*.opin y
MP1 m c vdd vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MP2 y a m vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MP3 y b m vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MN1 y b n1 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
MN2 n1 a 0 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
MN3 y c 0 0 CMOSN w='LAMBDA*5 ' l='LAMBDA*2 '
.ends


* expanding   symbol:  nand2.sym # of pins=4
** sym_path: /home/claude/w/02_spice/xschem/nand2.sym
** sch_path: /home/claude/w/02_spice/xschem/nand2.sch
.subckt nand2 a b vdd y
*.ipin a
*.ipin b
*.ipin vdd
*.opin y
MP1 y a vdd vdd CMOSP w='LAMBDA*10 ' l='LAMBDA*2 '
MP2 y b vdd vdd CMOSP w='LAMBDA*10 ' l='LAMBDA*2 '
MN1 y b n1 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
MN2 n1 a 0 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
.ends


* expanding   symbol:  maj.sym # of pins=5
** sym_path: /home/claude/w/02_spice/xschem/maj.sym
** sch_path: /home/claude/w/02_spice/xschem/maj.sch
.subckt maj a b c vdd y
*.ipin a
*.ipin b
*.ipin c
*.ipin vdd
*.opin y
MP1 m1 a vdd vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MP2 m1 b vdd vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MP3 y c m1 vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MP4 m2 b vdd vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MP5 y a m2 vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MN3 y c n1 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
MN1 n1 a 0 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
MN2 n1 b 0 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
MN5 y a n2 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
MN4 n2 b 0 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
.ends


* expanding   symbol:  oai21.sym # of pins=5
** sym_path: /home/claude/w/02_spice/xschem/oai21.sym
** sch_path: /home/claude/w/02_spice/xschem/oai21.sch
.subckt oai21 a b c vdd y
*.ipin a
*.ipin b
*.ipin c
*.ipin vdd
*.opin y
MP1 m a vdd vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MP2 y b m vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MP3 y c vdd vdd CMOSP w='LAMBDA*10 ' l='LAMBDA*2 '
MN1 y a n1 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
MN2 y b n1 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
MN3 n1 c 0 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
.ends


* expanding   symbol:  aoi22.sym # of pins=6
** sym_path: /home/claude/w/02_spice/xschem/aoi22.sym
** sch_path: /home/claude/w/02_spice/xschem/aoi22.sch
.subckt aoi22 a b c d vdd y
*.ipin a
*.ipin b
*.ipin c
*.ipin d
*.ipin vdd
*.opin y
MP1 m a vdd vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MP2 m b vdd vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MP3 y c m vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MP4 y d m vdd CMOSP w='LAMBDA*20 ' l='LAMBDA*2 '
MN1 y b n1 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
MN2 n1 a 0 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
MN3 y d n2 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
MN4 n2 c 0 0 CMOSN w='LAMBDA*10 ' l='LAMBDA*2 '
.ends

