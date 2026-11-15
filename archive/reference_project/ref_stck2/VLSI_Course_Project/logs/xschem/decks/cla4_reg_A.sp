* A: Xschem netlist of cla4_reg
.include /home/claude/w/01_tech/TSMC_180nm.txt
.param LAMBDA=0.09u
.include /home/claude/w/logs/xschem/decks/cla4_reg_xschem.sp
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk vdd qs0 qs1 qs2 qs3 qc4 cla4_reg
.end
