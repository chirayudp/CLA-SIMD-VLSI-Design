* load_inv.sp : the 20/10 load inverter (subckt inv of 02_spice/lib/dff.sp, copied unchanged) for post-layout decks,
* which cannot include dff.sp because the extracted netlist has its own subckt named dff.
.subckt inv a y vdd wn=10 wp=20
MP y a vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AS={5*wp*LAMBDA*LAMBDA} AD={5*wp*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wp*LAMBDA} PD={10*LAMBDA+2*wp*LAMBDA}
MN y a 0 0 CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AS={5*wn*LAMBDA*LAMBDA} AD={5*wn*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wn*LAMBDA} PD={10*LAMBDA+2*wn*LAMBDA}
.ends inv
