tech load /home/claude/w/01_tech/SCN6M_DEEP.09.tech27
snap lambda
load dff -force
edit
box 0 0 0 0
getcell inv_10_20 child 0 0
identify xck1
select clear
box 32 0 32 0
getcell inv_10_20 child 0 0
identify xck2
select clear
box 64 0 64 0
getcell tg_10_20 child 0 0
identify xt1
select clear
box 112 0 112 0
getcell inv_10_20 child 0 0
identify xi1
select clear
box 144 0 144 0
getcell inv_5_10 child 0 0
identify xi2
select clear
box 176 0 176 0
getcell tg_5_10 child 0 0
identify xt2
select clear
box 224 0 224 0
getcell tg_10_20 child 0 0
identify xt3
select clear
box 272 0 272 0
getcell inv_10_20 child 0 0
identify xi3
select clear
box 304 0 304 0
getcell inv_5_10 child 0 0
identify xi4
select clear
box 336 0 336 0
getcell tg_5_10 child 0 0
identify xt4
select clear
box 22 50 343 53
paint metal3
box 23 20 26 54
paint metal2
box 22 49 27 54
paint m3contact
box 47 30 50 54
paint metal2
box 46 49 51 54
paint m3contact
box 67 21 70 54
paint metal2
box 66 49 71 54
paint m3contact
box 215 36 218 54
paint metal2
box 214 49 219 54
paint m3contact
box 263 36 266 54
paint metal2
box 262 49 267 54
paint m3contact
box 339 21 342 54
paint metal2
box 338 49 343 54
paint m3contact
box 54 59 379 62
paint metal3
box 55 20 58 63
paint metal2
box 54 58 59 63
paint m3contact
box 103 36 106 63
paint metal2
box 102 58 107 63
paint m3contact
box 179 21 182 63
paint metal2
box 178 58 183 63
paint m3contact
box 227 21 230 63
paint metal2
box 226 58 231 63
paint m3contact
box 375 36 378 63
paint metal2
box 374 58 379 63
paint m3contact
box 92 68 209 71
paint metal3
box 93 9 96 72
paint metal2
box 92 67 97 72
paint m3contact
box 127 30 130 72
paint metal2
box 126 67 131 72
paint m3contact
box 205 9 208 72
paint metal2
box 204 67 209 72
paint m3contact
box 134 77 242 80
paint metal3
box 135 20 138 81
paint metal2
box 134 76 139 81
paint m3contact
box 159 30 162 81
paint metal2
box 158 76 163 81
paint m3contact
box 238 9 241 81
paint metal2
box 237 76 242 81
paint m3contact
box 166 86 194 89
paint metal3
box 167 20 170 90
paint metal2
box 166 85 171 90
paint m3contact
box 190 9 193 90
paint metal2
box 189 85 194 90
paint m3contact
box 252 68 369 71
paint metal3
box 253 9 256 72
paint metal2
box 252 67 257 72
paint m3contact
box 287 30 290 72
paint metal2
box 286 67 291 72
paint m3contact
box 365 9 368 72
paint metal2
box 364 67 369 72
paint m3contact
box 294 77 323 80
paint metal3
box 295 20 298 81
paint metal2
box 294 76 299 81
paint m3contact
box 319 30 322 81
paint metal2
box 318 76 323 81
paint m3contact
box 326 86 354 89
paint metal3
box 327 20 330 90
paint metal2
box 326 85 331 90
paint m3contact
box 350 9 353 90
paint metal2
box 349 85 354 90
paint m3contact
box 0 0 384 6
paint metal1
box 0 70 384 76
paint metal1
box 78 9 81 14
paint metal2
box 15 30 18 35
paint metal2
box 295 20 298 25
paint metal2
box 79 11 79 11
label d c metal2
port make 1
box 16 32 16 32
label clk c metal2
port make 2
box 296 22 296 22
label q c metal2
port make 3
box 192 73 192 73
label vdd c metal1
port make 4
box 192 3 192 3
label gnd c metal1
port make 5
box 24 51 24 51
label cb c metal3
box 56 60 56 60
label ci c metal3
box 94 69 94 69
label m1 c metal3
box 136 78 136 78
label m2 c metal3
box 168 87 168 87
label m1f c metal3
box 254 69 254 69
label s1 c metal3
box 328 87 328 87
label s1f c metal3
select top cell
save dff
quit -noprompt
