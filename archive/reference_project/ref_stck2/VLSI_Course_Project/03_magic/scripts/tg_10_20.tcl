tech load /home/claude/w/01_tech/SCN6M_DEEP.09.tech27
snap lambda
load tg_10_20 -force
edit
box 0 0 48 6
paint metal1
box 3 1 45 5
paint psc
box 0 70 48 76
paint metal1
box 3 71 45 75
paint nsc
box 0 38 48 79
paint nwell
box 14 10 32 20
paint ndiffusion
box 14 44 32 64
paint pdiffusion
box 14 16 18 20
paint ndcontact
box 14 44 18 48
paint pdcontact
box 14 9 18 48
paint metal1
box 28 16 32 20
paint ndcontact
box 28 44 32 48
paint pdcontact
box 28 9 32 48
paint metal1
box 22 7 24 24
paint polysilicon
box 2 22 24 24
paint polysilicon
box 2 21 7 26
paint pm12contact
box 22 38 24 67
paint polysilicon
box 22 38 43 40
paint polysilicon
box 38 36 43 41
paint pm12contact
box 13 9 18 14
paint m2contact
box 28 9 33 14
paint m2contact
box 24 73 24 73
label vdd c metal1
port make 1
box 24 3 24 3
label gnd c metal1
port make 2
box 15 11 15 11
label a c metal2
port make 3
box 30 11 30 11
label b c metal2
port make 4
box 4 23 4 23
label cn c metal2
port make 5
box 40 38 40 38
label cp c metal2
port make 6
select top cell
save tg_10_20
quit -noprompt
