* A: Xschem netlist of cla4
.include /home/claude/w/01_tech/TSMC_180nm.txt
.param LAMBDA=0.09u
.include /home/claude/w/logs/xschem/decks/cla4neg_xschem.sp
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 vdd s0 s1 s2 s3 c4 cla4
.end
