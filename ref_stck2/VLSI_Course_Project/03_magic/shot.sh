#!/bin/sh
# MAGIC GUI screenshots of the M4 cells (FIGURE_RULES: labels visible, lambda grid, title inside MAGIC).
# Run from the project root: sh 03_magic/shot.sh [cell ...]   -> 07_figures/m4/lay_<cell>.png
set -u
CELLS=${*:-"inv_5_10 inv_10_20 tg_5_10 tg_10_20 nand2 nor2 aoi21 oai21 aoi22 maj dff sum pg pg0 carry4 cla4 cla4_reg"}
ROOT=$(pwd); OUT=$ROOT/07_figures/m4; mkdir -p $OUT /tmp/shot
Xvfb :97 -screen 0 1600x1100x24 >/dev/null 2>&1 & XPID=$!
sleep 2
for c in $CELLS; do
  rm -f /tmp/shot/${c}_flat.mag
  case $c in dff|pg|pg0|cgate) g=5;; simd8|cla8) g=20;; carry4) g=10;; cla4) g=20;; cla4_reg) g=20;; *) g=1;; esac
  case $c in cgate|simd8|cla8) ID=II.2;; *) ID=I.5;; esac
  [ $c = simd8 ] || [ $c = cla8 ] && ID=II.1
  cat > /tmp/shot/show.tcl <<EOF
path search +$ROOT/03_magic/cells
load $c
select top cell
set bb [box values]
flatten ${c}_flat
load ${c}_flat
grid on
grid ${g}l ${g}l
set w [expr {[lindex \$bb 2] - [lindex \$bb 0]}]
set h [expr {[lindex \$bb 3] - [lindex \$bb 1]}]
element add text dummy black -9999 -9999 x
element add text title black [expr {([lindex \$bb 0] + [lindex \$bb 2]) / 2}] [expr {[lindex \$bb 3] + 6}] P.Saidarsan-2025102047-$ID-layout-$c
element add text dims black [expr {([lindex \$bb 0] + [lindex \$bb 2]) / 2}] [expr {[lindex \$bb 1] - 6}] "cell \${w} x \${h} lambda, grid ${g} lambda"
element configure title size large
wm geometry . 1600x1100+0+0
update
after 3000 {
  box [expr {[lindex \$bb 0] - 8}] [expr {[lindex \$bb 1] - 14}] [expr {[lindex \$bb 2] + 8}] [expr {[lindex \$bb 3] + 14}]
  view
  select clear
  box 0 0 0 0
  update
}
EOF
  DISPLAY=:97 magic -d XR -T $ROOT/01_tech/SCN6M_DEEP.09.tech27 -noconsole /tmp/shot/show.tcl >/tmp/shot/$c.log 2>&1 &
  MP=$!
  sleep 9
  DISPLAY=:97 import -window root /tmp/shot/$c.png
  kill $MP 2>/dev/null; sleep 1
  convert /tmp/shot/$c.png -trim +repage $OUT/lay_$c.png
  echo "$c -> 07_figures/m4/lay_$c.png"
done
kill $XPID
