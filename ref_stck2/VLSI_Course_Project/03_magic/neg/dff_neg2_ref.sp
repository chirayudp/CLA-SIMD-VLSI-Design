* reference for LVS: dff  from 02_spice/lib, flattened, real units
.subckt dff d clk q vdd gnd
Mxck1_MP cb clk vdd vdd CMOSP w=1.8u l=0.18u
Mxck1_MN cb clk gnd gnd CMOSN w=0.9u l=0.18u
Mxck1_2_MP cb clk vdd vdd CMOSP w=1.8u l=0.18u
Mxck1_2_MN cb clk gnd gnd CMOSN w=0.9u l=0.18u
Mxck1_3_MP cb clk vdd vdd CMOSP w=1.8u l=0.18u
Mxck1_3_MN cb clk gnd gnd CMOSN w=0.9u l=0.18u
Mxck2_MP ci cb vdd vdd CMOSP w=1.8u l=0.18u
Mxck2_MN ci cb gnd gnd CMOSN w=0.9u l=0.18u
Mxt1_MP d cb m1 vdd CMOSP w=1.8u l=0.18u
Mxt1_MN d ci m1 gnd CMOSN w=0.9u l=0.18u
Mxi1_MP m2 m1 vdd vdd CMOSP w=1.8u l=0.18u
Mxi1_MN m2 m1 gnd gnd CMOSN w=0.9u l=0.18u
Mxi1_2_MP m2 m1 vdd vdd CMOSP w=1.8u l=0.18u
Mxi1_2_MN m2 m1 gnd gnd CMOSN w=0.9u l=0.18u
Mxi2_MP m1f m2 vdd vdd CMOSP w=0.9u l=0.18u
Mxi2_MN m1f m2 gnd gnd CMOSN w=0.45u l=0.18u
Mxt2_MP m1f cb m1 vdd CMOSP w=0.9u l=0.18u
Mxt2_MN m1f ci m1 gnd CMOSN w=0.45u l=0.18u
Mxt3_MP m2 cb s1 vdd CMOSP w=1.8u l=0.18u
Mxt3_MN m2 ci s1 gnd CMOSN w=0.9u l=0.18u
Mxt3_2_MP m2 cb s1 vdd CMOSP w=1.8u l=0.18u
Mxt3_2_MN m2 ci s1 gnd CMOSN w=0.9u l=0.18u
Mxi3_MP q s1 vdd vdd CMOSP w=1.8u l=0.18u
Mxi3_MN q s1 gnd gnd CMOSN w=0.9u l=0.18u
Mxi3_2_MP q s1 vdd vdd CMOSP w=1.8u l=0.18u
Mxi3_2_MN q s1 gnd gnd CMOSN w=0.9u l=0.18u
Mxi4_MP s1f q vdd vdd CMOSP w=0.9u l=0.18u
Mxi4_MN s1f q gnd gnd CMOSN w=0.45u l=0.18u
Mxt4_MP s1f ci s1 vdd CMOSP w=0.9u l=0.18u
Mxt4_MN s1f cb s1 gnd CMOSN w=0.45u l=0.18u
.ends
