source 02_spice/cla/reg_func.sp
run
set hcopypscolor=1
set color0=white
set color1=black
set xbrushwidth=3
set curplottitle="P.Saidarsan-2025102047-Q6-CLA4-registered-functional"
hardcopy 07_figures/m2/fig_M2_reg_func.eps v(clk)+6 v(c0)+4 v(qs3)+2 v(qc4) xlabel time ylabel voltage xlimit 0.5n 5.5n
quit
