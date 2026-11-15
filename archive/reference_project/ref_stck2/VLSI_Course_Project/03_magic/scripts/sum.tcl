tech load /home/claude/w/01_tech/SCN6M_DEEP.09.tech27
snap lambda
load sum -force
edit
box 0 0 0 0
getcell aoi22 child 0 0
identify xx
select clear
box 0 0 80 6
paint metal1
box 0 70 80 76
paint metal1
box 15 24 18 29
paint metal2
box 31 24 34 29
paint metal2
box 63 24 66 29
paint metal2
box 47 24 50 29
paint metal2
box 39 34 42 39
paint metal2
box 16 26 16 26
label pb c metal2
port make 1
box 32 26 32 26
label cb c metal2
port make 2
box 64 26 64 26
label p c metal2
port make 3
box 48 26 48 26
label c c metal2
port make 4
box 40 36 40 36
label s c metal2
port make 5
box 40 73 40 73
label vdd c metal1
port make 6
box 40 3 40 3
label gnd c metal1
port make 7
select top cell
save sum
quit -noprompt
