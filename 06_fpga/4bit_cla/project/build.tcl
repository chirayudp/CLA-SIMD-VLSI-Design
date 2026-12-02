# =============================================================================
# File: 06_fpga/4bit_cla/project/build.tcl
# Project: 4-bit CLA Scope Demo (top_cla4_scope_direct)
# Board: RealDigital Boolean (Spartan-7 xc7s50csga324-1)
# Usage:
#   vivado -mode batch -source build.tcl -log ../reports/build.log -journal ../reports/build.jou
# Description:
#   Recreates cla4_scope.xpr, runs behavioral xsim simulation, synthesis,
#   place-and-route implementation, DRC/timing checks, exports reports to
#   ../reports/, and writes bitstream to ../bitstream/top_cla4_scope_direct.bit.
# =============================================================================

set proj_dir   [file dirname [file normalize [info script]]]
set design_dir [file dirname $proj_dir]
set rpt_dir    [file join $design_dir reports]
set bit_dir    [file join $design_dir bitstream]
set top        top_cla4_scope_direct
set sim_top    tb_cla_4bit_sync
set part       xc7s50csga324-1

file mkdir $rpt_dir
file mkdir $bit_dir

# Create fresh portable project
create_project cla4_scope $proj_dir -part $part -force
set_property target_language Verilog [current_project]

add_files -norecurse [list \
    [file join $design_dir rtl 4-BitCLA.v] \
    [file join $design_dir rtl top_cla4_scope.v]]
set_property top $top [get_filesets sources_1]

add_files -fileset constrs_1 -norecurse [file join $design_dir constraints top_cla4_scope.xdc]
add_files -fileset sim_1 -norecurse [file join $design_dir testbench 4-BitCLA_tb.v]
set_property top $sim_top [get_filesets sim_1]
set_property xsim.simulate.runtime all [get_filesets sim_1]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

# 1. Behavioral simulation
launch_simulation -mode behavioral
set sim_log [file join $proj_dir cla4_scope.sim sim_1 behav xsim simulate.log]
if {[file exists $sim_log]} {
    file copy -force $sim_log [file join $rpt_dir sim_behavioral.log]
}
catch { close_sim -force }

# 2. Synthesis
launch_runs synth_1 -jobs 4
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} {
    error "synth_1 failed: [get_property STATUS [get_runs synth_1]]"
}
open_run synth_1 -name synth_1
report_utilization -file [file join $rpt_dir synth_utilization.rpt]
report_utilization -hierarchical -file [file join $rpt_dir synth_utilization_hier.rpt]
report_timing_summary -delay_type min_max -max_paths 10 -report_unconstrained -file [file join $rpt_dir synth_timing_summary.rpt]
report_power -file [file join $rpt_dir synth_power.rpt]
close_design

# 3. Implementation
launch_runs impl_1 -jobs 4
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} {
    error "impl_1 failed: [get_property STATUS [get_runs impl_1]]"
}
open_run impl_1 -name impl_1
report_utilization -file [file join $rpt_dir impl_utilization.rpt]
report_utilization -hierarchical -file [file join $rpt_dir impl_utilization_hier.rpt]
report_timing_summary -delay_type min_max -max_paths 10 -report_unconstrained -file [file join $rpt_dir impl_timing_summary.rpt]
report_power -file [file join $rpt_dir impl_power.rpt]
report_drc -file [file join $rpt_dir impl_drc.rpt]
report_methodology -file [file join $rpt_dir impl_methodology.rpt]

# Verify timing & all ports constrained before bitstream
set pmax [get_timing_paths -delay_type max -max_paths 1 -nworst 1]
set pmin [get_timing_paths -delay_type min -max_paths 1 -nworst 1]
set wns [get_property SLACK $pmax]
set whs [get_property SLACK $pmin]
if {$wns < 0.0 || $whs < 0.0} {
    error "Timing violated: WNS=$wns ns, WHS=$whs ns"
}
foreach p [get_ports *] {
    if {[get_property PACKAGE_PIN $p] eq ""} {
        error "Unconstrained port: [get_property NAME $p]"
    }
}

# 4. Write bitstream
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
write_bitstream -force [file join $bit_dir ${top}.bit]

close_design
close_project
puts "DONE: $top simulation, synthesis, implementation, reports, and bitstream complete."
