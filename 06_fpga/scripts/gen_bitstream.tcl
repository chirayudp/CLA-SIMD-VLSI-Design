# =============================================================================
# File: work/w5_fpga/gen_bitstream.tcl
# Project: Reconfigurable 8-Bit SIMD CLA Adder, EC2.201 VLSI Design, IIIT Hyderabad
# Student: Chirayu D P, 2025102013
# Target: Xilinx Spartan-7 XC7S50-CSGA324-1 (xc7s50csga324-1, RealDigital Boolean)
# Usage:
#   vivado -mode batch -source gen_bitstream.tcl
#   (Auto-detects project root whether invoked from work/w5_fpga/, 06_fpga/,
#    or 06_fpga/scripts/.)
#
# Purpose:
#   Opens existing Vivado projects in 06_fpga/build/{cla4_top,simd8_top}/ (or
#   creates and builds them if absent), ensures synth_1 and impl_1 are complete,
#   runs pre-bitstream timing, pin-lock, IOSTANDARD, CFGBVS, and DRC assertions,
#   and writes .bit files into 06_fpga/vivado_out/.
#
# Status:
#   Script prepared and statically audited; physical bitstream generation and
#   board programming remain BLOCKED until run on lab host with target hardware.
# =============================================================================

# --- Locate project root containing 05_verilog/ and 06_fpga/ ---
set script_dir [file dirname [file normalize [info script]]]
set search_dir $script_dir
set root ""
for {set i 0} {$i < 6} {incr i} {
    if {[file isdirectory [file join $search_dir 06_fpga]] && [file isdirectory [file join $search_dir 05_verilog]]} {
        set root $search_dir
        break
    }
    set search_dir [file dirname $search_dir]
}
if {$root eq ""} {
    error "FATAL: Could not locate project root containing 05_verilog/ and 06_fpga/ from $script_dir"
}

set rtl_dir   [file join $root 05_verilog rtl]
set fpga_dir  [file join $root 06_fpga]
set xdc_dir   [file join $fpga_dir constraints]
set build_dir [file join $fpga_dir build]
set out_dir   [file join $fpga_dir vivado_out]
set part      xc7s50csga324-1
set jobs      4

file mkdir $out_dir
set summary_file [file join $out_dir BITSTREAM_SUMMARY.txt]
set sfh [open $summary_file w]
puts $sfh "Vivado [version -short] Bitstream Generation Log | part $part | [clock format [clock seconds]]"
puts $sfh "Root: $root"
close $sfh

proc bs_note {msg} {
    global summary_file
    set fh [open $summary_file a]
    puts $fh $msg
    close $fh
    puts "### $msg"
}

# --- Pre-bitstream assertions on an open routed impl_1 design ---
proc verify_pre_bitstream {top expected_port_count} {
    global out_dir

    # 1. Verify target part matches Boolean board
    set cur_part [get_property PART [current_project]]
    if {$cur_part ne "xc7s50csga324-1"} {
        error "Part mismatch for $top: expected xc7s50csga324-1, got $cur_part"
    }

    # 2. Verify CFGBVS and CONFIG_VOLTAGE properties for 3.3V Bank 0
    set cfgbvs [get_property CFGBVS [current_design]]
    set cfgv   [get_property CONFIG_VOLTAGE [current_design]]
    if {$cfgbvs ne "VCCO" || $cfgv ne "3.3"} {
        error "Configuration voltage mismatch on $top: CFGBVS='$cfgbvs' (expected VCCO), CONFIG_VOLTAGE='$cfgv' (expected 3.3)"
    }
    bs_note "  Config check: CFGBVS=$cfgbvs, CONFIG_VOLTAGE=$cfgv (OK)"

    # 3. Verify all top-level ports are constrained with PACKAGE_PIN and LVCMOS33
    set ports [get_ports *]
    if {[llength $ports] != $expected_port_count} {
        error "Port count mismatch for $top: expected $expected_port_count, got [llength $ports]"
    }
    set missing_pins {}
    set bad_iostd {}
    foreach p $ports {
        set pname [get_property NAME $p]
        set pin   [get_property PACKAGE_PIN $p]
        set iostd [get_property IOSTANDARD $p]
        if {$pin eq ""} {
            lappend missing_pins $pname
        }
        if {$iostd ne "LVCMOS33"} {
            lappend bad_iostd "${pname}:${iostd}"
        }
    }
    if {[llength $missing_pins] > 0} {
        error "Unconstrained PACKAGE_PIN on $top ports: $missing_pins"
    }
    if {[llength $bad_iostd] > 0} {
        error "Non-LVCMOS33 IOSTANDARD on $top ports: $bad_iostd"
    }
    set clk_pin [get_property PACKAGE_PIN [get_ports clk]]
    if {$clk_pin ne "F14"} {
        error "Clock pin mismatch on $top: expected F14, got $clk_pin"
    }
    bs_note "  Pin check: all [llength $ports] ports locked (clk=F14) with LVCMOS33 (OK)"

    # 4. Verify timing closure (WNS >= 0, WHS >= 0)
    set pmax [get_timing_paths -delay_type max -max_paths 1 -nworst 1]
    set pmin [get_timing_paths -delay_type min -max_paths 1 -nworst 1]
    if {[llength $pmax] == 0 || [llength $pmin] == 0} {
        error "No constrained timing paths found on $top; refusing to generate bitstream."
    }
    set wns [get_property SLACK $pmax]
    set whs [get_property SLACK $pmin]
    if {$wns < 0.0 || $whs < 0.0} {
        error "Timing closure failed on $top: WNS=$wns ns, WHS=$whs ns"
    }
    bs_note [format "  Timing check: WNS = %.3f ns, WHS = %.3f ns (MET)" $wns $whs]

    # 5. Run pre-bitstream DRC and assert zero Error / Critical Warning violations
    set drc_rpt [file join $out_dir ${top}_prebit_drc.rpt]
    report_drc -file $drc_rpt
    set dfh [open $drc_rpt r]
    set drc_txt [read $dfh]
    close $dfh
    if {[regexp -line {^\S+\s+\|\s+(?:Error|Critical Warning)\s+\|.*$} $drc_txt drc_err] ||
        [regexp -line {^(?:ERROR|CRITICAL WARNING):.*$} $drc_txt drc_err]} {
        error "Pre-bitstream DRC reported blocking issue in $drc_rpt: $drc_err"
    }
    bs_note "  DRC check: 0 Error / Critical Warning (see [file tail $drc_rpt])"
}

# --- Open or create project, ensure routed impl_1, assert checks, write .bit ---
proc build_bitstream {top rtl_files expected_port_count} {
    global rtl_dir xdc_dir build_dir out_dir part jobs

    bs_note ""
    bs_note "== $top =="
    set proj_dir [file join $build_dir $top]
    set xpr_file [file join $proj_dir ${top}.xpr]
    set xdc_file [file join $xdc_dir ${top}.xdc]

    if {![file exists $xdc_file]} {
        error "Missing constraint file: $xdc_file"
    }

    if {[file exists $xpr_file]} {
        bs_note "  Opening existing project: $xpr_file"
        open_project $xpr_file
    } else {
        bs_note "  Project not found; creating new project in $proj_dir"
        create_project -force $top $proj_dir -part $part
        set_property target_language Verilog [current_project]
        foreach f $rtl_files {
            add_files -norecurse [file join $rtl_dir $f]
        }
        add_files -fileset constrs_1 -norecurse $xdc_file
        set_property top $top [current_fileset]
        update_compile_order -fileset sources_1
    }

    # Ensure synthesis is up to date
    set synth_run [get_runs synth_1]
    if {[get_property PROGRESS $synth_run] ne "100%" || [get_property NEEDS_REFRESH $synth_run]} {
        bs_note "  Running synth_1..."
        reset_run synth_1
        launch_runs synth_1 -jobs $jobs
        wait_on_run synth_1
        if {[get_property PROGRESS $synth_run] ne "100%"} {
            error "synth_1 failed for $top: [get_property STATUS $synth_run]"
        }
    } else {
        bs_note "  synth_1 already complete: [get_property STATUS $synth_run]"
    }

    # Ensure implementation is up to date
    set impl_run [get_runs impl_1]
    if {[get_property PROGRESS $impl_run] ne "100%" || [get_property NEEDS_REFRESH $impl_run]} {
        bs_note "  Running impl_1..."
        reset_run impl_1
        launch_runs impl_1 -jobs $jobs
        wait_on_run impl_1
        if {[get_property PROGRESS $impl_run] ne "100%"} {
            error "impl_1 failed for $top: [get_property STATUS $impl_run]"
        }
    } else {
        bs_note "  impl_1 already complete: [get_property STATUS $impl_run]"
    }

    open_run impl_1 -name impl_1
    verify_pre_bitstream $top $expected_port_count

    # Enable bitstream compression for faster JTAG/QSPI programming on XC7S50
    set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]

    set bit_file [file join $out_dir ${top}.bit]
    write_bitstream -force $bit_file
    if {![file exists $bit_file]} {
        error "write_bitstream finished without creating $bit_file"
    }
    set bit_bytes [file size $bit_file]
    bs_note "  BITSTREAM WRITTEN: $bit_file ($bit_bytes bytes)"

    close_design
    close_project
}

set failures 0

if {[catch {
    build_bitstream cla4_top  {gates.v pg.v carry4.v sum.v cla4.v dff.v cla4_top.v} 15
} err]} {
    bs_note "  cla4_top FAILED: $err"
    catch { close_design }
    catch { close_project }
    incr failures
}

if {[catch {
    build_bitstream simd8_top {gates.v pg.v carry4.v sum.v cla4.v simd8.v dff.v simd8_top.v} 29
} err]} {
    bs_note "  simd8_top FAILED: $err"
    catch { close_design }
    catch { close_project }
    incr failures
}

bs_note ""
if {$failures == 0} {
    bs_note "DONE: Both bitstreams generated in $out_dir"
} else {
    bs_note "DONE WITH $failures FAILURE(S). See messages above."
    exit 1
}
