#!/bin/sh
# Runs every testbench with Icarus Verilog (positive run + negative test).
# Then compares rtl/cla4.v with the transistor netlist 02_spice/lib/cla.sp (check_netlist.py).
# Usage (from 05_verilog):  sh run_sim.sh      Logs: logs/sim_summary.log
cd "$(dirname "$0")" || exit 1
mkdir -p logs build
: > logs/sim_summary.log
run() {  # name, tb file, defines, rtl files...
    name=$1; tb=$2; defs=$3; shift 3
    iverilog -g2001 -Wall $defs -o build/$name.vvp "$tb" "$@" 2> logs/$name.compile.log || { echo "COMPILE FAIL $name" | tee -a logs/sim_summary.log; return; }
    (cd build && vvp -n $name.vvp) > logs/$name.log 2>&1
    grep -h "RESULT" logs/$name.log | sed "s/^/[$name] /" | tee -a logs/sim_summary.log
}
C4="rtl/cla4.v"; C4T="rtl/cla4.v rtl/dff.v rtl/cla4_top.v"
S8="rtl/cla4.v rtl/simd8.v"; S8T="rtl/cla4.v rtl/simd8.v rtl/dff.v rtl/simd8_top.v"
run cla4          tb/tb_cla4.v      ""        $C4
run cla4_top      tb/tb_cla4_top.v  "-DDUMP"  $C4T
run simd8         tb/tb_simd8.v     ""        $S8
run simd8_top     tb/tb_simd8_top.v "-DDUMP"  $S8T
run cla4_neg      tb/tb_cla4.v      "-DNEG"   $C4
run cla4_top_neg  tb/tb_cla4_top.v  "-DNEG"   $C4T
run simd8_neg     tb/tb_simd8.v     "-DNEG"   $S8
run simd8_top_neg tb/tb_simd8_top.v "-DNEG"   $S8T
# structure check against the SPICE netlist (positive + negative test)
python3 check_netlist.py       > logs/netlist_check.log     2>&1; grep -h "RESULT" logs/netlist_check.log     | sed "s/^/[netlist] /"     | tee -a logs/sim_summary.log
python3 check_netlist.py --neg > logs/netlist_check_neg.log 2>&1; grep -h "RESULT" logs/netlist_check_neg.log | sed "s/^/[netlist_neg] /" | tee -a logs/sim_summary.log
