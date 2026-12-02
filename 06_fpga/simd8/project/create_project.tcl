# =============================================================================
# File: 06_fpga/simd8/project/create_project.tcl
# Project: 8-bit SIMD CLA Scope Demo (Collaborative Vivado FPGA Implementation)
# Board: RealDigital Boolean (Spartan-7 xc7s50csga324-1)
# Usage:
#   vivado -mode batch -source create_project.tcl
#   (or in Vivado Tcl Console: source <path>/06_fpga/simd8/project/create_project.tcl)
# =============================================================================

set proj_dir   [file dirname [file normalize [info script]]]
set design_dir [file dirname $proj_dir]

create_project simd_scope $proj_dir -part xc7s50csga324-1 -force
set_property target_language Verilog [current_project]

add_files -norecurse [list \
    [file join $design_dir rtl SIMD.v] \
    [file join $design_dir rtl top_simd_scope.v]]
set_property top top_simd_scope [get_filesets sources_1]

add_files -fileset constrs_1 -norecurse [file join $design_dir constraints top_simd_scope.xdc]
add_files -fileset sim_1 -norecurse [file join $design_dir testbench SIMD_tb.v]
set_property top tb_simd_cla_8bit [get_filesets sim_1]
set_property xsim.simulate.runtime all [get_filesets sim_1]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

puts "Created SIMD8 project at: $proj_dir/simd_scope.xpr"
puts "Part: [get_property PART [current_project]]"
puts "Synthesis top: [get_property top [get_filesets sources_1]]"
puts "Simulation top: [get_property top [get_filesets sim_1]]"
close_project
