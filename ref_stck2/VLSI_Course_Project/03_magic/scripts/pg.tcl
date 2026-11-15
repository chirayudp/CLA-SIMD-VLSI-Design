tech load /home/claude/w/01_tech/SCN6M_DEEP.09.tech27
snap lambda
load pg -force
edit
box 0 0 0 0
getcell nand2 child 0 0
identify xg
select clear
box 48 0 48 0
getcell nand2 child 0 0
identify xg_2
select clear
box 96 0 96 0
getcell nor2 child 0 0
identify xt
select clear
box 144 0 144 0
getcell nor2 child 0 0
identify xt_2
select clear
box 192 0 192 0
getcell aoi21 child 0 0
identify xp
select clear
box 256 0 256 0
getcell inv_5_10 child 0 0
identify xi
select clear
box 14 50 211 53
paint metal3
box 15 24 18 54
paint metal2
box 14 49 19 54
paint m3contact
box 63 24 66 54
paint metal2
box 62 49 67 54
paint m3contact
box 111 32 114 54
paint metal2
box 110 49 115 54
paint m3contact
box 159 32 162 54
paint metal2
box 158 49 163 54
paint m3contact
box 207 24 210 54
paint metal2
box 206 49 211 54
paint m3contact
box 30 59 227 62
paint metal3
box 31 24 34 63
paint metal2
box 30 58 35 63
paint m3contact
box 79 24 82 63
paint metal2
box 78 58 83 63
paint m3contact
box 127 32 130 63
paint metal2
box 126 58 131 63
paint m3contact
box 175 32 178 63
paint metal2
box 174 58 179 63
paint m3contact
box 223 24 226 63
paint metal2
box 222 58 227 63
paint m3contact
box 38 68 91 71
paint metal3
box 39 34 42 72
paint metal2
box 38 67 43 72
paint m3contact
box 87 34 90 72
paint metal2
box 86 67 91 72
paint m3contact
box 134 68 243 71
paint metal3
box 135 22 138 72
paint metal2
box 134 67 139 72
paint m3contact
box 183 22 186 72
paint metal2
box 182 67 187 72
paint m3contact
box 239 24 242 72
paint metal2
box 238 67 243 72
paint m3contact
box 230 50 275 53
paint metal3
box 231 34 234 54
paint metal2
box 230 49 235 54
paint m3contact
box 271 30 274 54
paint metal2
box 270 49 275 54
paint m3contact
box 0 0 288 6
paint metal1
box 0 70 288 76
paint metal1
box 15 24 18 29
paint metal2
box 31 24 34 29
paint metal2
box 39 34 42 39
paint metal2
box 135 22 138 27
paint metal2
box 231 34 234 39
paint metal2
box 279 20 282 25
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
box 136 24 136 24
label tb c metal2
port make 4
box 232 36 232 36
label p c metal2
port make 5
box 280 22 280 22
label pb c metal2
port make 6
box 144 73 144 73
label vdd c metal1
port make 7
box 144 3 144 3
label gnd c metal1
port make 8
select top cell
save pg
quit -noprompt
