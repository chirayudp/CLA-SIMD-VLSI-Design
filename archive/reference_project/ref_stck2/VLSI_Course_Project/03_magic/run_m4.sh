#!/bin/sh
# M4: build, DRC, extract, body check and LVS for every layout cell; one negative LVS test per cell.
# Run from the project root: sh 03_magic/run_m4.sh [cell ...]
# Log: logs/m4/cells.log (one block per cell), per-cell reports in 03_magic/cells/*_flow_report.txt
set -u
CELLS=${*:-"inv_5_10 inv_10_20 tg_5_10 tg_10_20 nand2 nor2 aoi21 oai21 aoi22 maj dff sum pg pg0 carry4 cla4 cla4_reg cgate simd8 cla8"}
mkdir -p logs/m4 03_magic/neg
LOG=logs/m4/cells.log
python3 03_magic/sizes.py; python3 03_magic/make_ref.py > /dev/null
: > $LOG
for c in $CELLS; do
  [ -f 03_magic/cells/$c.mag ] && [ "${KEEP:-0}" = 1 ] || { case "$c" in dff|sum|pg|pg0|carry4|cla4|cgate) python3 03_magic/gen_block.py $c;; cla4_reg|simd8|cla8) python3 03_magic/gen_floor.py $c;; *) python3 03_magic/gen_cells.py $c;; esac; } > /dev/null
  echo "== $c" >> $LOG
  python3 tools/magic_flow.py 03_magic/cells $c | grep -E "DRC|BULK|SIZE|Units|Devices|RESULT" >> $LOG
  python3 tools/lvs.py 03_magic/cells/${c}_lvs.spice 03_magic/ref/${c}_ref.sp $c > /tmp/lvs_$c.txt; head -1 /tmp/lvs_$c.txt >> $LOG
  # negative test: first device of the reference 1.5x wider -> must be MISMATCH
  python3 - "$c" <<'EOF'
import re, sys
c = sys.argv[1]
t = open(f"03_magic/ref/{c}_ref.sp").read()
m = re.search(r"w=([\d.]+)u", t)
t = t[:m.start()] + f"w={float(m.group(1)) * 1.5:.4g}u" + t[m.end():]
open(f"03_magic/neg/{c}_neg_ref.sp", "w").write(t)
EOF
  printf "negative test (one W x1.5): " >> $LOG
  cp 03_magic/cells/${c}_lvs.spice 03_magic/neg/${c}_neg_lvs.spice
  python3 tools/lvs.py 03_magic/neg/${c}_neg_lvs.spice 03_magic/neg/${c}_neg_ref.sp $c > /tmp/lvsn_$c.txt; head -1 /tmp/lvsn_$c.txt >> $LOG
done
# second negative test for the dff: clock pins of the first TG swapped in the reference
python3 - <<'EOF'
t = open("03_magic/ref/dff_ref.sp").read().splitlines()
sw = {"ci": "cb", "cb": "ci"}
for i, l in enumerate(t):
    if l.startswith("Mxt1_"):
        f = l.split(); f[2] = sw[f[2]]; t[i] = " ".join(f)
open("03_magic/neg/dff_neg2_ref.sp", "w").write("\n".join(t) + "\n")
EOF
cp 03_magic/cells/dff_lvs.spice 03_magic/neg/dff_neg2_lvs.spice
printf "negative test dff (TG xt1 clock pins swapped): " >> $LOG
python3 tools/lvs.py 03_magic/neg/dff_neg2_lvs.spice 03_magic/neg/dff_neg2_ref.sp dff > /tmp/lvsn2.txt; head -1 /tmp/lvsn2.txt >> $LOG
grep -cE "RESULT: PASS" $LOG | sed 's/^/flow PASS: /'
grep -c "^LVS: MATCH" $LOG | sed 's/^/LVS MATCH: /'
grep -c "negative test.*MISMATCH" $LOG | sed 's/^/negative MISMATCH: /'
