# CLA SIMD Project

**Course:** EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
**Student:** P. Saidarsan, 2025102047

## Project Overview

This project implements:
1. A **4-bit Carry Look-Ahead Adder (CLA4)** at transistor, gate, and RTL level.
2. An **8-bit SIMD-Reconfigurable Adder** using two CLA4 blocks.

## Folder Structure

```
cla_simd_project/
├── tasks/              ← To-do list and design decision log
├── docs/               ← Architecture notes, equations, viva prep
├── verilog/            ← RTL source files
│   └── testbenches/    ← Simulation testbenches
├── synthesis/          ← FPGA synthesis scripts and reports (Vivado)
├── spice/              ← NGSPICE netlists and simulation results
│   ├── gates/          ← Primitive gate subcircuits
│   ├── flipflop/       ← DFF schematic and testbench
│   ├── cla/            ← CLA4 netlist and simulations
│   ├── simd/           ← SIMD 8-bit adder netlist
│   └── results/        ← .meas log files
├── magic/              ← MAGIC layout files
│   ├── cells/          ← .mag cell files
│   ├── extracted/      ← Post-extraction SPICE netlists
│   └── results/        ← DRC/LVS reports, screenshots
└── reports/            ← Measurement data and plots
    ├── plots/
    └── measurements/
```

## Technology

| Parameter | Value |
|---|---|
| Technology | 180 nm TSMC (BSIM3v3.2) |
| VDD | 1.8 V |
| λ | 0.09 µm |
| L (gate) | 2λ = 0.18 µm (Ln = Lp) |
| MAGIC tech file | SCN6M_DEEP.09.tech27 |

## Quick Start

```bash
# Run CLA4 exhaustive testbench (512 combinations)
cd 05_verilog
iverilog -o sim/tb_cla4.vvp tb/tb_cla4.v rtl/gates.v rtl/pg.v rtl/carry4.v rtl/sum.v rtl/cla4.v
vvp sim/tb_cla4.vvp

# Run SIMD8 testbench (262144 combinations)
iverilog -o sim/tb_simd8.vvp tb/tb_simd8.v rtl/gates.v rtl/pg.v rtl/carry4.v rtl/sum.v rtl/cla4.v rtl/simd8.v
vvp sim/tb_simd8.vvp
```
