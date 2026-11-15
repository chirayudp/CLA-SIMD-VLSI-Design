tech load /home/claude/w/01_tech/SCN6M_DEEP.09.tech27
snap lambda
load cgate -force
edit
box 0 0 0 0
getcell inv_5_10 child 0 0
identify xim
select clear
box 32 0 32 0
getcell nand2 child 0 0
identify xn
select clear
box 80 0 80 0
getcell inv_10_20 child 0 0
identify xio
select clear
box 22 50 67 53
paint metal3
box 23 20 26 54
paint metal2
box 22 49 27 54
paint m3contact
box 63 24 66 54
paint metal2
box 62 49 67 54
paint m3contact
box 70 59 99 62
paint metal3
box 71 34 74 63
paint metal2
box 70 58 75 63
paint m3contact
box 95 30 98 63
paint metal2
box 94 58 99 63
paint m3contact
box 0 0 112 6
paint metal1
box 0 70 112 76
paint metal1
box 47 24 50 29
paint metal2
box 15 30 18 35
paint metal2
box 103 20 106 25
paint metal2
box 48 26 48 26
label c4 c metal2
port make 1
box 16 32 16 32
label mode c metal2
port make 2
box 104 22 104 22
label cin1 c metal2
port make 3
box 56 73 56 73
label vdd c metal1
port make 4
box 56 3 56 3
label gnd c metal1
port make 5
box 24 51 24 51
label mb c metal3
box 72 60 72 60
label nb c metal3
select top cell
save cgate
quit -noprompt
