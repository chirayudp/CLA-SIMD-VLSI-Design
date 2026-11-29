# =============================================================================
# File: 06_fpga/scripts/build.tcl
# Project: Reconfigurable 8-Bit SIMD CLA Adder, EC2.201 VLSI Design, IIIT Hyderabad
# Student: Chirayu D P, 2025102013
# Target: Xilinx Spartan-7 XC7S50-CSGA324-1 (xc7s50csga324-1, 100 MHz / 10 ns)
# Verification: Independently verified & updated RTL source lists (added
#               gates.v, pg.v, carry4.v, sum.v) and PASS/FAIL log matcher.
# Status: Vivado 2025.2 batch synthesis, post-synthesis functional sim, and
#         place-and-route implementation verified. Physical board bitstream
#         programming and oscilloscope testing remain BLOCKED (no hardware).
# =============================================================================
# One-command Vivado flow for both tops (cla4_top, simd8_top).
#   vivado -mode batch -source scripts/build.tcl        (run from 06_fpga)
# Per top: behavioural simulation, synthesis, post-synthesis reports,
# post-synthesis functional simulation, implementation (no bitstream),
# post-implementation reports. Everything goes to 06_fpga/vivado_out/,
# with one PASS/FAIL overview in vivado_out/SUMMARY.txt.
# Optional steps are wrapped in catch so one failure does not stop the rest.

set script_dir [file dirname [file normalize [info script]]]
set fpga_dir   [file dirname $script_dir]
set root       [file dirname $fpga_dir]
set rtl_dir    [file join $root 05_verilog rtl]
set tb_dir     [file join $root 05_verilog tb]
set out_dir    [file join $fpga_dir vivado_out]
set build_dir  [file join $fpga_dir build]
set part       xc7s50csga324-1
set period_ns  10.0

file mkdir $out_dir
set summary [file join $out_dir SUMMARY.txt]
set fh [open $summary w]
puts $fh "Vivado [version -short], part $part, clock period $period_ns ns, [clock format [clock seconds]]"
close $fh

proc m3_note {msg} {
    global summary
    set fh [open $summary a]; puts $fh $msg; close $fh
    puts "### $msg"
}

proc m3_try {label body} {
    if {[catch {uplevel 1 $body} err]} {
        m3_note "  $label: FAILED ($err)"
        return 0
    }
    return 1
}

# Copies the xsim log of the last simulation and returns its RESULT line.
proc sim_result {proj_dir top kind dst} {
    set logs [glob -nocomplain [file join $proj_dir $top.sim sim_1 $kind xsim simulate.log]]
    if {[llength $logs] == 0} { return "no simulate.log found" }
    file copy -force [lindex $logs 0] $dst
    set fh [open $dst r]; set txt [read $fh]; close $fh
    if {[regexp -line {\[(?:PASS|FAIL)\].*$} $txt line]} { return $line }
    if {[regexp -line {RESULT.*$} $txt line]} { return $line }
    return "no PASS/FAIL or RESULT line in log"
}

proc timing_numbers {stage} {
    global period_ns
    set pmax [get_timing_paths -delay_type max -max_paths 1 -nworst 1]
    set pmin [get_timing_paths -delay_type min -max_paths 1 -nworst 1]
    if {[llength $pmax] == 0} { m3_note "  $stage timing: no constrained paths"; return }
    set wns [get_property SLACK $pmax]
    set whs [get_property SLACK $pmin]
    set lvl [get_property LOGIC_LEVELS $pmax]
    set dly [get_property DATAPATH_DELAY $pmax]
    set sp  [get_property STARTPOINT_PIN $pmax]
    set ep  [get_property ENDPOINT_PIN $pmax]
    set fmax [expr {1000.0 / ($period_ns - $wns)}]
    m3_note [format "  %s timing: WNS = %.3f ns, WHS = %.3f ns, %s" $stage $wns $whs \
          [expr {($wns >= 0 && $whs >= 0) ? "MET" : "VIOLATED"}]]
    m3_note [format "  %s critical path: %s -> %s, data path %.3f ns, %d logic levels, 1/(T - WNS) = %.1f MHz" \
          $stage $sp $ep $dly $lvl $fmax]
}

proc util_numbers {stage} {
    set luts [llength [get_cells -hier -filter {IS_PRIMITIVE && REF_NAME =~ LUT*}]]
    set ffs  [llength [get_cells -hier -filter {IS_PRIMITIVE && REF_NAME =~ FD*}]]
    set cars [llength [get_cells -hier -filter {IS_PRIMITIVE && REF_NAME =~ CARRY*}]]
    set ios  [llength [get_ports]]
    m3_note "  $stage utilization: LUT = $luts, FF = $ffs, CARRY4 = $cars, IO = $ios"
}

proc m3_reports {top stage} {
    global out_dir
    set p [file join $out_dir ${top}_${stage}]
    m3_try "$stage report_utilization"   { report_utilization -file ${p}_utilization.rpt }
    m3_try "$stage report_utilization -hierarchical" { report_utilization -hierarchical -file ${p}_utilization_hier.rpt }
    m3_try "$stage report_timing_summary" { report_timing_summary -delay_type min_max -max_paths 10 -report_unconstrained -file ${p}_timing_summary.rpt }
    m3_try "$stage report_timing (setup)" { report_timing -delay_type max -max_paths 5 -nworst 1 -path_type full -input_pins -file ${p}_critical_paths_setup.rpt }
    m3_try "$stage report_timing (hold)"  { report_timing -delay_type min -max_paths 5 -nworst 1 -path_type full -input_pins -file ${p}_critical_paths_hold.rpt }
    catch { report_design_analysis -logic_level_distribution -file ${p}_logic_levels.rpt }
    catch { report_power -file ${p}_power.rpt }
    catch { write_schematic -format pdf -orientation landscape -force ${p}_schematic.pdf }
    m3_try "$stage numbers" { timing_numbers $stage }
    m3_try "$stage numbers" { util_numbers $stage }
}

proc m3_build {top tb rtl_files} {
    global rtl_dir tb_dir out_dir build_dir fpga_dir part
    m3_note ""
    m3_note "== $top =="
    set proj_dir [file join $build_dir $top]
    create_project -force $top $proj_dir -part $part
    set_property target_language Verilog [current_project]
    foreach f $rtl_files { add_files -norecurse [file join $rtl_dir $f] }
    add_files -fileset constrs_1 -norecurse [file join $fpga_dir constraints $top.xdc]
    add_files -fileset sim_1 -norecurse [file join $tb_dir $tb.v]
    set_property top $top [current_fileset]
    set_property top $tb  [get_filesets sim_1]
    set_property -name {xsim.simulate.runtime} -value {-all} -objects [get_filesets sim_1]
    set_property -name {xsim.simulate.log_all_signals} -value {false} -objects [get_filesets sim_1]
    update_compile_order -fileset sources_1
    update_compile_order -fileset sim_1

    # 1. behavioural (RTL) simulation in xsim
    if {[m3_try "behavioural simulation" { launch_simulation -mode behavioral }]} {
        m3_note "  behavioural simulation: [sim_result $proj_dir $top behav [file join $out_dir ${top}_sim_behav.log]]"
    }
    catch { close_sim -force }

    # 2. RTL (elaborated) schematic, optional
    if {![catch { synth_design -rtl -name rtl_1 -top $top -part $part }]} {
        catch { write_schematic -format pdf -orientation landscape -force [file join $out_dir ${top}_rtl_schematic.pdf] }
        catch { close_design }
    }

    # 3. synthesis
    launch_runs synth_1 -jobs 4
    wait_on_run synth_1
    set st [get_property STATUS [get_runs synth_1]]
    m3_note "  synthesis: $st"
    if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} { close_project; return }
    open_run synth_1 -name synth_1
    m3_reports $top synth
    m3_try "write post-synthesis netlist" { write_verilog -mode funcsim -force [file join $out_dir ${top}_synth_netlist.v] }
    close_design

    # 4. post-synthesis functional simulation (same exhaustive testbench)
    if {[m3_try "post-synthesis simulation" { launch_simulation -mode post-synthesis -type functional }]} {
        m3_note "  post-synthesis functional simulation: [sim_result $proj_dir $top [file join synth func] [file join $out_dir ${top}_sim_postsynth.log]]"
    }
    catch { close_sim -force }

    # 5. implementation (place and route, no bitstream)
    launch_runs impl_1 -jobs 4
    wait_on_run impl_1
    set st [get_property STATUS [get_runs impl_1]]
    m3_note "  implementation: $st"
    if {[get_property PROGRESS [get_runs impl_1]] eq "100%"} {
        open_run impl_1 -name impl_1
        m3_reports $top impl
        close_design
    }
    close_project
}

if {[catch { m3_build cla4_top  tb_cla4_top  {gates.v pg.v carry4.v sum.v cla4.v dff.v cla4_top.v} } err]} { m3_note "  cla4_top: FLOW ERROR ($err)"; catch { close_project } }
if {[catch { m3_build simd8_top tb_simd8_top {gates.v pg.v carry4.v sum.v cla4.v simd8.v dff.v simd8_top.v} } err]} { m3_note "  simd8_top: FLOW ERROR ($err)"; catch { close_project } }

m3_note ""
m3_note "DONE. Reports are in $out_dir"
