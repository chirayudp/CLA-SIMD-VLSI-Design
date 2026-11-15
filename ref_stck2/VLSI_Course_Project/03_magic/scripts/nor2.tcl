tech load /home/claude/w/01_tech/SCN6M_DEEP.09.tech27
snap lambda
load nor2 -force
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
box 6 15 26 20
paint ndiffusion
box 6 44 26 64
paint pdiffusion
box 15 12 17 67
paint polysilicon
box 22 15 42 20
paint ndiffusion
box 22 44 42 64
paint pdiffusion
box 31 12 33 67
paint polysilicon
box 6 16 10 20
paint ndcontact
box 6 60 10 64
paint pdcontact
box 6 60 10 76
paint metal1
box 22 15 26 19
paint ndcontact
box 22 0 26 19
paint metal1
box 38 16 42 20
paint ndcontact
box 38 44 42 48
paint pdcontact
box 38 16 42 48
paint metal1
box 6 16 10 25
paint metal1
box 6 22 42 25
paint metal1
box 14 32 19 37
paint pm12contact
box 30 32 35 37
paint pm12contact
box 38 22 43 27
paint m2contact
box 24 73 24 73
label vdd c metal1
port make 1
box 24 3 24 3
label gnd c metal1
port make 2
box 16 34 16 34
label a c metal2
port make 3
box 32 34 32 34
label b c metal2
port make 4
box 40 24 40 24
label y c metal2
port make 5
select top cell
save nor2
quit -noprompt
