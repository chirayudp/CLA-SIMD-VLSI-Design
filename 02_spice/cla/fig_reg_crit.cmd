source 02_spice/cla/reg_crit_T751.sp
run
set hcopypscolor=1
set color0=white
set color1=black
set xbrushwidth=3
set curplottitle="Chirayu.D.P-2025102013-Q6-CLA4-critical-path"
hardcopy 07_figures/m2/fig_M2_reg_crit.eps v(clk) v(xdut.ar2) v(xdut.xadd.c3) v(xdut.s3) xlabel time ylabel voltage xlimit 1.65n 2.55n
quit
