source 02_spice/dff/dff_func.sp
run
set hcopypscolor=1
set color0=white
set color1=black
set xbrushwidth=3
set curplottitle="Chirayu.D.P-2025102013-Q3-DFF-functional"
hardcopy 07_figures/m1/fig_M1_dff_func.eps v(clk)+4 v(d)+2 v(q) xlabel time ylabel voltage
quit
