#!/bin/sh
# Post-layout DFF tcq (M4) against the schematic (R-2). Run from the project root.
mkdir -p logs/m4
for pol in 1 0; do
  t=$([ $pol = 1 ] && echo r || echo f)
  sed "s/^\.param pol=.*/.param pol=$pol/" 04_postlayout/dff_tcq_post.sp > /tmp/post_$t.sp
  OMP_NUM_THREADS=1 ngspice -b /tmp/post_$t.sp > logs/m4/dff_tcq_post_$t.log 2>&1
  sed "s/^\.param pol=.*/.param pol=$pol/" 02_spice/dff/dff_setup.sp > /tmp/sch_$t.sp
  OMP_NUM_THREADS=1 ngspice -b /tmp/sch_$t.sp > logs/m4/dff_tcq_sch_$t.log 2>&1
  echo "pol=$pol post: $(grep -E '^(tcq|qend)' logs/m4/dff_tcq_post_$t.log | tr -s ' ' | tr '\n' ' ')"
  echo "pol=$pol sch:  $(grep -E '^(tcq|qend)' logs/m4/dff_tcq_sch_$t.log | tr -s ' ' | tr '\n' ' ')"
done
