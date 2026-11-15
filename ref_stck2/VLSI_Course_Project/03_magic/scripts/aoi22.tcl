tech load /home/claude/w/01_tech/SCN6M_DEEP.09.tech27
snap lambda
load aoi22 -force
edit
box 0 0 80 6
paint metal1
box 3 1 77 5
paint psc
box 0 70 80 76
paint metal1
box 3 71 77 75
paint nsc
box 0 38 80 79
paint nwell
box 6 10 26 20
paint ndiffusion
box 6 44 26 64
paint pdiffusion
box 15 7 17 67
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
box 54 10 74 20
paint ndiffusion
box 54 44 74 64
paint pdiffusion
box 63 7 65 67
paint polysilicon
box 6 10 10 14
paint ndcontact
box 6 0 10 14
paint metal1
box 6 52 10 56
paint pdcontact
box 22 60 26 64
paint pdcontact
box 22 60 26 76
paint metal1
box 38 16 42 20
paint ndcontact
box 38 52 42 56
paint pdcontact
box 54 44 58 48
paint pdcontact
box 70 10 74 14
paint ndcontact
box 70 0 74 14
paint metal1
box 70 52 74 56
paint pdcontact
box 6 52 74 55
paint metal1
box 54 37 58 48
paint metal1
box 38 16 42 40
paint metal1
box 38 37 58 40
paint metal1
box 14 24 19 29
paint pm12contact
box 30 24 35 29
paint pm12contact
box 46 24 51 29
paint pm12contact
box 62 24 67 29
paint pm12contact
box 38 34 43 39
paint m2contact
box 40 73 40 73
label vdd c metal1
port make 1
box 40 3 40 3
label gnd c metal1
port make 2
box 16 26 16 26
label a c metal2
port make 3
box 32 26 32 26
label b c metal2
port make 4
box 48 26 48 26
label d c metal2
port make 5
box 64 26 64 26
label c c metal2
port make 6
box 40 36 40 36
label y c metal2
port make 7
select top cell
save aoi22
quit -noprompt
