source 02_spice/cla/sum_func.sp
run
set hcopypscolor=1
set color0=white
set color1=black
set xbrushwidth=3
set curplottitle="P.Saidarsan-2025102047-Q3-Sum-functional"
hardcopy 07_figures/m2/fig_M2_sum.eps v(p)+4 v(c)+2 v(s) xlabel time ylabel voltage xlimit 0 13.5n
quit
