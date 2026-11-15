#!/bin/sh
# GTKWave screenshots of the directed vectors (run after run_sim.sh, needs Xvfb + ImageMagick).
cd "$(dirname "$0")/.." || exit 1
Xvfb :98 -screen 0 1500x500x24 >/dev/null 2>&1 &
XP=$!; sleep 2
for n in cla4_top simd8_top; do
  DISPLAY=:98 gtkwave --rcvar 'hide_sst on' --rcvar 'splash_disable on' --rcvar 'fontname_signals Monospace 13' --rcvar 'fontname_waves Monospace 12' -S wave/shot.tcl build/$n.vcd wave/$n.gtkw >/dev/null 2>&1 &
  GP=$!; sleep 6
  DISPLAY=:98 import -window root figures/fig_M3_$n.png
  kill $GP; sleep 1
done
kill $XP
