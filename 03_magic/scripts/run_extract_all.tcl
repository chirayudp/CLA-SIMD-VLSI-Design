# =============================================================================
# Batch Magic Parasitic Extraction Script (All 20 Cells)
# Project : Reconfigurable 8-Bit SIMD CLA Adder in 180nm CMOS
# Student : Chirayu D P (2025102013)
# Usage   : cd 03_magic/cells && magic -dnull -noconsole -T ../../01_tech/SCN6M_DEEP.09.tech27 ../scripts/run_extract_all.tcl
# =============================================================================

tech load ../../01_tech/SCN6M_DEEP.09.tech27

set cells {
    inv_5_10 inv_10_20 nand2 nor2 aoi21 oai21 aoi22 maj tg_5_10 tg_10_20
    cgate pg pg0 sum carry4 dff cla4 cla4_reg cla8 simd8
}

set outdir "../extracted"
file mkdir $outdir

foreach cell $cells {
    load $cell
    select top cell
    expand
    extract all
    ext2spice lvs
    ext2spice cthresh 0.01
    ext2spice -o "$outdir/${cell}.spice"
    puts "Extracted $cell -> $outdir/${cell}.spice"
}

quit -noprompt
