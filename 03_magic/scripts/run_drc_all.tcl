# =============================================================================
# Batch Magic DRC Verification Script (All 20 Standard & Hierarchical Cells)
# Project : Reconfigurable 8-Bit SIMD CLA Adder in 180nm CMOS
# Student : Chirayu D P (2025102013)
# Usage   : cd 03_magic/cells && magic -dnull -noconsole -T ../../01_tech/SCN6M_DEEP.09.tech27 ../scripts/run_drc_all.tcl
# =============================================================================

tech load ../../01_tech/SCN6M_DEEP.09.tech27
drc on
drc euclidean on

set cells {
    inv_5_10 inv_10_20 nand2 nor2 aoi21 oai21 aoi22 maj tg_5_10 tg_10_20
    cgate pg pg0 sum carry4 dff cla4 cla4_reg cla8 simd8
}

set outdir "../results"
file mkdir $outdir

set summary_fh [open "$outdir/drc_summary_regenerated.txt" "w"]
puts $summary_fh "Magic Batch DRC Verification Report (SCN6M_DEEP.09.tech27)"
puts $summary_fh "============================================================"

foreach cell $cells {
    load $cell
    select top cell
    expand
    drc check
    drc catchup

    set rpt_fh [open "$outdir/${cell}_drc.txt" "w"]
    puts $rpt_fh "Cell: $cell"
    puts $rpt_fh "Tech: SCN6M_DEEP.09.tech27"
    set why_out [drc listall why]
    set err_groups [expr {[llength $why_out] / 2}]
    puts $rpt_fh "DRC listall why: $why_out"
    puts $rpt_fh "Total DRC error groups: $err_groups"
    close $rpt_fh

    puts $summary_fh [format "%-12s : %d DRC error groups" $cell $err_groups]
    puts "$cell : $err_groups DRC error groups"
}

close $summary_fh
quit -noprompt
