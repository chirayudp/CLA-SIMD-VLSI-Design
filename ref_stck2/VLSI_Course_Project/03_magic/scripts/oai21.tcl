tech load /home/claude/w/01_tech/SCN6M_DEEP.09.tech27
snap lambda
load oai21 -force
edit
box 0 0 64 6
paint metal1
box 3 1 61 5
paint psc
box 0 70 64 76
paint metal1
box 3 71 61 75
paint nsc
box 0 38 64 79
paint nwell
box 6 10 26 20
paint ndiffusion
box 6 44 26 54
paint pdiffusion
box 15 7 17 57
paint polysilicon
box 22 10 42 20
paint ndiffusion
box 22 44 42 64
paint pdiffusion
box 31 7 33 67
paint polysilicon
box 38 10 58 20
paint ndiffusion
box 38 44 58 64
paint pdiffusion
box 47 7 49 67
paint polysilicon
box 6 10 10 14
paint ndcontact
box 6 0 10 14
paint metal1
box 6 44 10 48
paint pdcontact
box 22 10 26 14
paint ndcontact
box 22 50 26 54
paint pdcontact
box 22 50 26 76
paint metal1
box 38 16 42 20
paint ndcontact
box 54 10 58 14
paint ndcontact
box 54 44 58 48
paint pdcontact
box 22 10 58 13
paint metal1
box 6 37 10 48
paint metal1
box 54 37 58 48
paint metal1
box 38 16 42 40
paint metal1
box 6 37 58 40
paint metal1
box 14 24 19 29
paint pm12contact
box 30 24 35 29
paint pm12contact
box 46 24 51 29
paint pm12contact
box 38 34 43 39
paint m2contact
box 32 73 32 73
label vdd c metal1
port make 1
box 32 3 32 3
label gnd c metal1
port make 2
box 16 26 16 26
label c c metal2
port make 3
box 32 26 32 26
label a c metal2
port make 4
box 48 26 48 26
label b c metal2
port make 5
box 40 36 40 36
label y c metal2
port make 6
select top cell
save oai21
quit -noprompt
