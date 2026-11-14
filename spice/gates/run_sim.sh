#!/bin/bash
# =============================================================================
# Script : spice/gates/run_sim.sh
# Purpose: Execute NGSPICE simulation for CMOS inverter, extract .meas data,
#          and generate high-quality waveform plots (EPS, PDF, PNG).
# =============================================================================

set -e
PROJECT_ROOT="/home/chirayudp/designs/cla_simd_project"
cd "${PROJECT_ROOT}"

echo "=== Running NGSPICE Transient Simulation for CMOS Inverter ==="
OMP_NUM_THREADS=1 ngspice -b spice/gates/tb_inv.sp > spice/gates/tb_inv.log 2>&1

echo "=== Simulation Log Extracted Measurements ==="
grep -E "tphl|tplh|tpd|tr|tf|p_avg|i_avg" spice/gates/tb_inv.log

echo "=== Generating NGSPICE Hardcopy Plot ==="
printf 'source spice/gates/tb_inv.sp\nrun\nset hcopypscolor=1\nset color0=white\nset color1=black\nset xbrushwidth=3\nset curplottitle="Chirayu-2025102013-inv"\nhardcopy spice/gates/inv_waveform.eps v(in) v(out) xlabel time ylabel voltage xlimit 0.8n 5.2n\nquit\n' | OMP_NUM_THREADS=1 ngspice -p > /dev/null 2>&1

echo "=== Converting Plot to PDF and PNG ==="
ps2pdf -dEPSCrop spice/gates/inv_waveform.eps spice/gates/inv_waveform.pdf
pdftoppm -png -r 150 spice/gates/inv_waveform.pdf spice/gates/inv_waveform_page
mv spice/gates/inv_waveform_page-1.png spice/gates/inv_waveform.png

echo "=== Generated Files in spice/gates/ ==="
ls -lh spice/gates/inv* spice/gates/tb_inv*
echo "=== Done ==="
