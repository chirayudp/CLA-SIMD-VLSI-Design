* B: library netlist of dff
.include /home/claude/w/01_tech/TSMC_180nm.txt
.param LAMBDA=0.09u
.include /home/claude/w/02_spice/lib/dff.sp
.include /home/claude/w/02_spice/lib/cla.sp
Xdut d clk q vdd dff 
.end
