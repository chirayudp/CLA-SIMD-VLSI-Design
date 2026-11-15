#!/bin/sh
# make_figs.sh : the five M2 figures by ngspice hardcopy (FIGURE_RULES). Run from the project root after run_cla.py.
mkdir -p 07_figures/m2
for f in pg sum carry reg_func reg_crit; do
  OMP_NUM_THREADS=1 ngspice -p < 02_spice/cla/fig_$f.cmd > logs/m2/fig_$f.log 2>&1
  ps2pdf -dEPSCrop 07_figures/m2/fig_M2_$f.eps 07_figures/m2/fig_M2_$f.pdf
  grep -v "^ *$" logs/m2/fig_$f.log | grep -iv "reference value" | head -30 > logs/m2/fig_$f.tmp; mv logs/m2/fig_$f.tmp logs/m2/fig_$f.log
done
ls 07_figures/m2
