#!/bin/sh
# Post-layout DFF tcq (M4) against the schematic: final DFF (02_spice/lib/dff.sp, D-17, the netlist the layout
# matches) and, for comparison, sizing v1 (02_spice/vlsz1_spice/sz1_lib/dff.sp). Run from the project root.
mkdir -p logs/m4
for pol in 1 0; do
  t=$([ $pol = 1 ] && echo r || echo f)
  sed "s/^\.param pol=.*/.param pol=$pol/" 04_postlayout/dff_tcq_post.sp > /tmp/post_$t.sp
  OMP_NUM_THREADS=1 ngspice -b /tmp/post_$t.sp > logs/m4/dff_tcq_post_$t.log 2>&1
  sed "s/^\.param pol=.*/.param pol=$pol/" 02_spice/dff/dff_setup.sp > /tmp/sch_$t.sp
  OMP_NUM_THREADS=1 ngspice -b /tmp/sch_$t.sp > logs/m4/dff_tcq_sch_$t.log 2>&1
  sed "s/^\.param pol=.*/.param pol=$pol/; s#02_spice/lib/dff.sp#02_spice/vlsz1_spice/sz1_lib/dff.sp#" 02_spice/dff/dff_setup.sp > /tmp/schs_$t.sp
  OMP_NUM_THREADS=1 ngspice -b /tmp/schs_$t.sp > logs/m4/dff_tcq_schv1_$t.log 2>&1
  echo "pol=$pol post (sized layout): $(grep -E '^(tcq|qend)' logs/m4/dff_tcq_post_$t.log | tr -s ' ' | tr '\n' ' ')"
  echo "pol=$pol sch final (D-17):    $(grep -E '^(tcq|qend)' logs/m4/dff_tcq_sch_$t.log | tr -s ' ' | tr '\n' ' ')"
  echo "pol=$pol sch sizing v1 (R-2): $(grep -E '^(tcq|qend)' logs/m4/dff_tcq_schv1_$t.log | tr -s ' ' | tr '\n' ' ')"
done
