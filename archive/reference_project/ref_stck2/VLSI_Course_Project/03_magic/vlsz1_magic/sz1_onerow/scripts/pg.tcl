tech load /home/claude/w/01_tech/SCN6M_DEEP.09.tech27
snap lambda
load pg -force
edit
box 0 0 0 0
getcell nand2 child 0 0
identify xg
select clear
box 48 0 48 0
getcell nor2 child 0 0
identify xt
select clear
box 96 0 96 0
getcell aoi21 child 0 0
identify xp
select clear
box 160 0 160 0
getcell inv_5_10 child 0 0
identify xi
select clear
box 14 50 115 53
paint metal3
box 15 24 18 54
paint metal2
box 14 49 19 54
paint m3contact
box 63 32 66 54
paint metal2
box 62 49 67 54
paint m3contact
box 111 24 114 54
paint metal2
box 110 49 115 54
paint m3contact
box 30 59 131 62
paint metal3
box 31 24 34 63
paint metal2
box 30 58 35 63
paint m3contact
box 79 32 82 63
paint metal2
box 78 58 83 63
paint m3contact
box 127 24 130 63
paint metal2
box 126 58 131 63
paint m3contact
box 86 68 147 71
paint metal3
box 87 22 90 72
paint metal2
box 86 67 91 72
paint m3contact
box 143 24 146 72
paint metal2
box 142 67 147 72
paint m3contact
box 134 50 179 53
paint metal3
box 135 34 138 54
paint metal2
box 134 49 139 54
paint m3contact
box 175 30 178 54
paint metal2
box 174 49 179 54
paint m3contact
box 0 0 192 6
paint metal1
box 0 70 192 76
paint metal1
box 15 24 18 29
paint metal2
box 31 24 34 29
paint metal2
box 39 34 42 39
paint metal2
box 87 22 90 27
paint metal2
box 135 34 138 39
paint metal2
box 183 20 186 25
paint metal2
box 16 26 16 26
label a c metal2
port make 1
box 32 26 32 26
label b c metal2
port make 2
box 40 36 40 36
label gb c metal2
port make 3
box 88 24 88 24
label tb c metal2
port make 4
box 136 36 136 36
label p c metal2
port make 5
box 184 22 184 22
label pb c metal2
port make 6
box 96 73 96 73
label vdd c metal1
port make 7
box 96 3 96 3
label gnd c metal1
port make 8
select top cell
save pg
quit -noprompt
