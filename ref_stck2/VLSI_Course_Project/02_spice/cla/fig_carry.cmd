source 02_spice/cla/carry_func.sp
run
set hcopypscolor=1
set color0=white
set color1=black
set xbrushwidth=3
set curplottitle="P.Saidarsan-2025102047-Q3-Carry-functional"
hardcopy 07_figures/m2/fig_M2_carry.eps v(c0)+6 v(c1)+4 v(c3)+2 v(c4) xlabel time ylabel voltage xlimit 43.5n 49.5n
quit
