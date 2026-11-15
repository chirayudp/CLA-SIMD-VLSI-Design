tech load /home/claude/w/01_tech/SCN6M_DEEP.09.tech27
addpath ../cells
load inv_5_10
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
ext2spice -o inv_5_10.spice
ext2spice lvs
ext2spice scale off
ext2spice -o inv_5_10_lvs.spice
quit -noprompt
