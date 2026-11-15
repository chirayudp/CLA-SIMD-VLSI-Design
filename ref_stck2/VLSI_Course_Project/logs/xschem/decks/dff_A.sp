* A: Xschem netlist of dff
.include /home/claude/w/01_tech/TSMC_180nm.txt
.param LAMBDA=0.09u
.include /home/claude/w/logs/xschem/decks/dff_xschem.sp
Xdut d clk vdd q dff
.end
