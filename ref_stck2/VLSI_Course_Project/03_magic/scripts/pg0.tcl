tech load /home/claude/w/01_tech/SCN6M_DEEP.09.tech27
snap lambda
load pg0 -force
edit
box 0 0 0 0
getcell nor2 child 0 0
identify xt
select clear
box 48 0 48 0
getcell aoi21 child 0 0
identify xp
select clear
box 112 0 112 0
getcell inv_5_10 child 0 0
identify xi
select clear
box 14 50 67 53
paint metal3
box 15 32 18 54
paint metal2
box 14 49 19 54
paint m3contact
box 63 24 66 54
paint metal2
box 62 49 67 54
paint m3contact
box 30 59 83 62
paint metal3
box 31 32 34 63
paint metal2
box 30 58 35 63
paint m3contact
box 79 24 82 63
paint metal2
box 78 58 83 63
paint m3contact
box 38 68 99 71
paint metal3
box 39 22 42 72
paint metal2
box 38 67 43 72
paint m3contact
box 95 24 98 72
paint metal2
box 94 67 99 72
paint m3contact
box 86 50 131 53
paint metal3
box 87 34 90 54
paint metal2
box 86 49 91 54
paint m3contact
box 127 30 130 54
paint metal2
box 126 49 131 54
paint m3contact
box 0 0 144 6
paint metal1
box 0 70 144 76
paint metal1
box 15 32 18 37
paint metal2
box 31 32 34 37
paint metal2
box 39 22 42 27
paint metal2
box 87 34 90 39
paint metal2
box 135 20 138 25
paint metal2
box 16 34 16 34
label a c metal2
port make 1
box 32 34 32 34
label b c metal2
port make 2
box 40 24 40 24
label tb c metal2
port make 3
box 88 36 88 36
label p c metal2
port make 4
box 136 22 136 22
label pb c metal2
port make 5
box 72 73 72 73
label vdd c metal1
port make 6
box 72 3 72 3
label gnd c metal1
port make 7
select top cell
save pg0
quit -noprompt
