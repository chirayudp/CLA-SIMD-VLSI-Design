* B: library netlist of cla4
.include /home/claude/w/01_tech/TSMC_180nm.txt
.param LAMBDA=0.09u
.include /home/claude/w/02_spice/lib/dff.sp
.include /home/claude/w/02_spice/lib/cla.sp
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd cla4 
.end
