## =============================================================================
## File: 06_fpga/constraints/simd8_top.xdc
## Project: Reconfigurable 8-Bit SIMD CLA Adder, EC2.201 VLSI Design, IIIT Hyderabad
## Student: Chirayu D P, 2025102013
## Target: Xilinx Spartan-7 XC7S50-CSGA324-1 (xc7s50csga324-1, RealDigital Boolean)
## Verification: Updated port names to match 05_verilog/rtl/simd8_top.v
##               (a_in, b_in, cin_in, mode_in, s_out, c4_out, c8_out).
##               Vivado synthesis & impl verified; hardware testing BLOCKED.
## =============================================================================
## Pin names follow the Boolean master XDC (clk F14, sw0 V2, led0 G1, btn0 J2).
## Check them once against the lab's master XDC before generating a bitstream.
set_property -dict {PACKAGE_PIN F14 IOSTANDARD LVCMOS33} [get_ports clk]
create_clock -name clk -period 10.000 -waveform {0.000 5.000} [get_ports clk]

## a_in[7:0] = sw7..sw0, b_in[7:0] = sw15..sw8
set_property -dict {PACKAGE_PIN V2 IOSTANDARD LVCMOS33} [get_ports {a_in[0]}]
set_property -dict {PACKAGE_PIN U2 IOSTANDARD LVCMOS33} [get_ports {a_in[1]}]
set_property -dict {PACKAGE_PIN U1 IOSTANDARD LVCMOS33} [get_ports {a_in[2]}]
set_property -dict {PACKAGE_PIN T2 IOSTANDARD LVCMOS33} [get_ports {a_in[3]}]
set_property -dict {PACKAGE_PIN T1 IOSTANDARD LVCMOS33} [get_ports {a_in[4]}]
set_property -dict {PACKAGE_PIN R2 IOSTANDARD LVCMOS33} [get_ports {a_in[5]}]
set_property -dict {PACKAGE_PIN R1 IOSTANDARD LVCMOS33} [get_ports {a_in[6]}]
set_property -dict {PACKAGE_PIN P2 IOSTANDARD LVCMOS33} [get_ports {a_in[7]}]
set_property -dict {PACKAGE_PIN P1 IOSTANDARD LVCMOS33} [get_ports {b_in[0]}]
set_property -dict {PACKAGE_PIN N2 IOSTANDARD LVCMOS33} [get_ports {b_in[1]}]
set_property -dict {PACKAGE_PIN N1 IOSTANDARD LVCMOS33} [get_ports {b_in[2]}]
set_property -dict {PACKAGE_PIN M2 IOSTANDARD LVCMOS33} [get_ports {b_in[3]}]
set_property -dict {PACKAGE_PIN M1 IOSTANDARD LVCMOS33} [get_ports {b_in[4]}]
set_property -dict {PACKAGE_PIN L1 IOSTANDARD LVCMOS33} [get_ports {b_in[5]}]
set_property -dict {PACKAGE_PIN K2 IOSTANDARD LVCMOS33} [get_ports {b_in[6]}]
set_property -dict {PACKAGE_PIN K1 IOSTANDARD LVCMOS33} [get_ports {b_in[7]}]

## cin_in = btn0, mode_in = btn1
set_property -dict {PACKAGE_PIN J2 IOSTANDARD LVCMOS33} [get_ports cin_in]
set_property -dict {PACKAGE_PIN J5 IOSTANDARD LVCMOS33} [get_ports mode_in]

## s_out[7:0] = led7..led0, c4_out = led8, c8_out = led9
set_property -dict {PACKAGE_PIN G1 IOSTANDARD LVCMOS33} [get_ports {s_out[0]}]
set_property -dict {PACKAGE_PIN G2 IOSTANDARD LVCMOS33} [get_ports {s_out[1]}]
set_property -dict {PACKAGE_PIN F1 IOSTANDARD LVCMOS33} [get_ports {s_out[2]}]
set_property -dict {PACKAGE_PIN F2 IOSTANDARD LVCMOS33} [get_ports {s_out[3]}]
set_property -dict {PACKAGE_PIN E1 IOSTANDARD LVCMOS33} [get_ports {s_out[4]}]
set_property -dict {PACKAGE_PIN E2 IOSTANDARD LVCMOS33} [get_ports {s_out[5]}]
set_property -dict {PACKAGE_PIN E3 IOSTANDARD LVCMOS33} [get_ports {s_out[6]}]
set_property -dict {PACKAGE_PIN E5 IOSTANDARD LVCMOS33} [get_ports {s_out[7]}]
set_property -dict {PACKAGE_PIN E6 IOSTANDARD LVCMOS33} [get_ports c4_out]
set_property -dict {PACKAGE_PIN C3 IOSTANDARD LVCMOS33} [get_ports c8_out]

set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
