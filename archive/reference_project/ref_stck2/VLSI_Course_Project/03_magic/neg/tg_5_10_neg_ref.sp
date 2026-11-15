* reference for LVS: tg {'wn': 5, 'wp': 10} from 02_spice/lib, flattened, real units
.subckt tg_5_10 a b cn cp vdd gnd
MMP a cp b vdd CMOSP w=1.35u l=0.18u
MMN a cn b gnd CMOSN w=0.45u l=0.18u
.ends
