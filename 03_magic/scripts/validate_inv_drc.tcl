# 03_magic/scripts/validate_inv_drc.tcl
# Automation script for Stage B: Validate reference inverter layout and DRC

puts "======================================================================"
puts "Stage B: Reference Inverter DRC and Geometry Validation"
puts "Cell: 03_magic/cells/inv_10_20.mag"
puts "Technology: 01_tech/SCN6M_DEEP.09.tech27"
puts "======================================================================"

# 1. Load technology
tech load 01_tech/SCN6M_DEEP.09.tech27

# 2. Load cell
load 03_magic/cells/inv_10_20.mag
select top cell

# 2. Technology & Cell Info
puts "\n(1) Technology and Cell Information:"
puts "    Technology file : [tech filename]"
puts "    Technology name : [tech name]"
puts "    Cell name       : [cellname list self]"

# 3. Cell Dimensions and Bounding Box
puts "\n(2) Cell Bounding Box and Dimensions:"
box
puts "    Lambda coordinates (llx lly urx ury): [box values]"

# 4. DRC Validation
puts "\n(3) Design Rule Check (DRC):"
drc check
drc catchup
puts "    DRC count output : [drc count]"
puts "    DRC why output   : [drc why]"
puts "    DRC listall why  : [drc listall why]"

# 5. Formal Port Definitions & Label Inspection
puts "\n(4) Formal Port Definitions & Labels:"
set ports [list \
    [list 16 73 16 73 "vdd"] \
    [list 16 3  16 3  "gnd"] \
    [list 16 32 16 32 "a"] \
    [list 24 22 24 22 "y"] \
]

foreach p $ports {
    set llx [lindex $p 0]
    set lly [lindex $p 1]
    set urx [lindex $p 2]
    set ury [lindex $p 3]
    set name [lindex $p 4]
    box values $llx $lly $urx $ury
    puts "    Port '$name' at ($llx, $lly):"
    puts "        Index       : [port index]"
    puts "        Name        : [port name]"
    puts "        Class       : [port class]"
    puts "        Use         : [port use]"
    puts "        Connections : [port connections]"
}

puts "\n======================================================================"
puts "Validation complete. Exiting."
puts "======================================================================"
quit -noprompt
