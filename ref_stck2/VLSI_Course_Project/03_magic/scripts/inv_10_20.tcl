tech load /home/claude/w/01_tech/SCN6M_DEEP.09.tech27
snap lambda
load inv_10_20 -force
edit
box 0 0 32 6
paint metal1
box 3 1 29 5
paint psc
box 0 70 32 76
paint metal1
box 3 71 29 75
paint nsc
box 0 38 32 79
paint nwell
box 6 10 26 20
paint ndiffusion
box 6 44 26 64
paint pdiffusion
box 15 7 17 67
paint polysilicon
box 6 10 10 14
paint ndcontact
box 6 0 10 14
paint metal1
box 6 60 10 64
paint pdcontact
box 6 60 10 76
paint metal1
box 22 16 26 20
paint ndcontact
box 22 44 26 48
paint pdcontact
box 22 16 26 48
paint metal1
box 14 30 19 35
paint pm12contact
box 22 20 27 25
paint m2contact
box 16 73 16 73
label vdd c metal1
port make 1
box 16 3 16 3
label gnd c metal1
port make 2
box 16 32 16 32
label a c metal2
port make 3
box 24 22 24 22
label y c metal2
port make 4
select top cell
save inv_10_20
quit -noprompt
