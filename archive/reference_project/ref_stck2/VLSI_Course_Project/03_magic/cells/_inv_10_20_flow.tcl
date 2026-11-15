tech load /home/claude/w/01_tech/SCN6M_DEEP.09.tech27
addpath ../cells
load inv_10_20
select top cell
expand
drc check
drc catchup
select top cell
puts "FLOW_DRCCOUNT [drc listall count total]"
puts "FLOW_DRCWHY [drc listall why]"
extract all
ext2spice hierarchy on
ext2spice scale off
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice format ngspice
ext2spice -o inv_10_20.spice
ext2spice lvs
ext2spice scale off
ext2spice -o inv_10_20_lvs.spice
quit -noprompt
