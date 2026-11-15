#!/bin/sh
# I.7 floor-plan figures from MAGIC itself (FIGURE_RULES: no Python-drawn images): the top cell is shown with its
# subcells UNEXPANDED, so MAGIC draws each placed block as a box with its cell name and instance name; the routing
# (metal2/3/4, rails) of the top cell stays visible. Run from the project root: sh 03_magic/shot_floor.sh [cell ...]
#   -> 07_figures/m4/floorplan_<cell>.png
set -u
CELLS=${*:-"cla4_reg simd8"}
ROOT=$(pwd); OUT=$ROOT/07_figures/m4; mkdir -p $OUT /tmp/shotf
Xvfb :96 -screen 0 1600x1100x24 >/dev/null 2>&1 & XPID=$!
sleep 2
for c in $CELLS; do
  case $c in cla4_reg) id="I.7-floorplan";; *) id="II.1-floorplan";; esac
  cat > /tmp/shotf/show.tcl <<EOT
path search +$ROOT/03_magic/cells
load $c
select top cell
set bb [box values]
expand toggle
unexpand
grid on
grid 20l 20l
set w [expr {[lindex \$bb 2] - [lindex \$bb 0]}]
set h [expr {[lindex \$bb 3] - [lindex \$bb 1]}]
element add text title black [expr {([lindex \$bb 0] + [lindex \$bb 2]) / 2}] [expr {[lindex \$bb 3] + 10}] P.Saidarsan-2025102047-$id-$c
element add text dims black [expr {([lindex \$bb 0] + [lindex \$bb 2]) / 2}] [expr {[lindex \$bb 1] - 10}] "\${w} x \${h} lambda (lambda = 0.09 um), blocks unexpanded, grid 20 lambda"
element configure title size large
wm geometry . 1600x1100+0+0
update
after 3000 {
  box [expr {[lindex \$bb 0] - 10}] [expr {[lindex \$bb 1] - 20}] [expr {[lindex \$bb 2] + 10}] [expr {[lindex \$bb 3] + 20}]
  view
  select clear
  box 0 0 0 0
  update
}
EOT
  DISPLAY=:96 magic -d XR -T $ROOT/01_tech/SCN6M_DEEP.09.tech27 -noconsole /tmp/shotf/show.tcl >/tmp/shotf/$c.log 2>&1 &
  MP=$!
  sleep 9
  DISPLAY=:96 import -window root /tmp/shotf/$c.png
  kill $MP 2>/dev/null; sleep 1
  convert /tmp/shotf/$c.png -trim +repage $OUT/floorplan_$c.png
  echo "$c -> 07_figures/m4/floorplan_$c.png"
done
kill $XPID
