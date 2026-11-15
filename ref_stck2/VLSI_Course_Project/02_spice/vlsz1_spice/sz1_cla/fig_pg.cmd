source 02_spice/cla/pg_func.sp
run
set hcopypscolor=1
set color0=white
set color1=black
set xbrushwidth=3
set curplottitle="P.Saidarsan-2025102047-Q3-PG-functional"
hardcopy 07_figures/m2/fig_M2_pg.eps v(a)+6 v(b)+4 v(gb)+2 v(p) xlabel time ylabel voltage xlimit 0 13.5n
quit
