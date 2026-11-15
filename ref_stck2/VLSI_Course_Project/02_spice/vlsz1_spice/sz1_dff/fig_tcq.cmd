source 02_spice/dff/dff_setup.sp
run
set hcopypscolor=1
set color0=white
set color1=black
set xbrushwidth=3
set curplottitle="P.Saidarsan-2025102047-Q4-DFF-tcq"
hardcopy 07_figures/m1/fig_M1_dff_tcq.eps v(clk) v(d) v(q) xlabel time ylabel voltage xlimit 2n 3.6n
quit
