#!/bin/sh
# run_xschem.sh : netlists the Xschem drawings, compares them with the hand-written library (tools/flat_lvs.py,
# plus one negative test) and exports the PDFs. Run from the project root: sh 02_spice/xschem/run_xschem.sh
set -e
ROOT=$(pwd); X=$ROOT/02_spice/xschem; W=$ROOT/logs/xschem/decks; mkdir -p $W $X/netlist $ROOT/07_figures/m2
rm -f $X/cg[1-4].sch $X/cg[1-4].sym $ROOT/07_figures/m2/sch_cg[1-4].pdf
python3 $X/gen_sch.py
lib="$ROOT/02_spice/lib"
# same content as lib/common.sp, with an absolute model path because flat_lvs.py runs ngspice in the deck folder
COMMON=".include $ROOT/01_tech/TSMC_180nm.txt
.param LAMBDA=0.09u"
lvs() { # cell, ports in Xschem order, ports in library order, library parameters
  cell=$1
  (cd $X && xschem -n -s -q -x -r -o netlist $cell.sch >/dev/null 2>&1)
  # Xschem writes the top-level .subckt/.ends as comments and continues long lines with "*+": restore both
  sed -e 's/^\*\*\.subckt/.subckt/' -e 's/^\*\*\.ends/.ends/' -e 's/^\*+/+/' -e '/^\.end$/d' $X/netlist/$cell.spice > $W/${cell}_xschem.sp
  printf '* A: Xschem netlist of %s\n%s\n.include %s\nXdut %s %s\n.end\n' $cell "$COMMON" $W/${cell}_xschem.sp "$2" $cell > $W/${cell}_A.sp
  printf '* B: library netlist of %s\n%s\n.include %s/dff.sp\n.include %s/cla.sp\nXdut %s %s %s\n.end\n' $cell "$COMMON" $lib $lib "$3" $cell "$4" > $W/${cell}_B.sp
  echo "== $cell"; python3 tools/flat_lvs.py $W/${cell}_A.sp $W/${cell}_B.sp $cell $5 2>&1 | grep -E "MOSFETs|LVS:"
}
AB="a0 a1 a2 a3 b0 b1 b2 b3"; S="s0 s1 s2 s3"; Q="qs0 qs1 qs2 qs3 qc4"
lvs dff "d clk vdd q" "d clk q vdd" "" "d clk q vdd gnd"
lvs cla4 "$AB c0 vdd $S c4" "$AB c0 $S c4 vdd" "" "$AB c0 $S c4 vdd gnd"
lvs cla4_reg "$AB c0 clk vdd $Q" "$AB c0 clk $Q vdd" "" "$AB c0 clk $Q vdd gnd"
# negative test: the width of the pMOS on input a of the NOR2, OAI21 and AOI22 cells changed from 20 to 30 lambda in a copy of the Xschem netlist must give a mismatch
sed "s/^MP1 m a vdd vdd CMOSP w='LAMBDA\*20 '/MP1 m a vdd vdd CMOSP w='LAMBDA*30 '/" $W/cla4_xschem.sp > $W/cla4neg_xschem.sp
cmp -s $W/cla4_xschem.sp $W/cla4neg_xschem.sp && { echo "negative test not applied"; exit 1; }
sed "s#cla4_xschem.sp#cla4neg_xschem.sp#" $W/cla4_A.sp > $W/cla4neg_A.sp
echo "== negative test (must be MISMATCH)"; python3 tools/flat_lvs.py $W/cla4neg_A.sp $W/cla4_B.sp cla4neg $AB c0 $S c4 vdd gnd 2>&1 | grep -E "LVS:" || true
# drawings
if [ "$1" != "nopdf" ]; then
  for c in inv tg nand2 nor2 aoi21 oai21 aoi22 maj dff pg pg0 sum carry4 cla4 cla4_reg; do
    (cd $X && xvfb-run -a xschem -q --pdf --plotfile $ROOT/07_figures/m2/sch_$c.pdf $c.sch >/dev/null 2>&1) || echo "pdf failed: $c"
  done
  ls $ROOT/07_figures/m2 | grep -c "^sch_"
fi
