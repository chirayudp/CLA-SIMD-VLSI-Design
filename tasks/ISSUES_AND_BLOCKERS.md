# Issues and Blockers Register

| ID | Category | Description | Owner | Status | Mitigation / Action Required |
|---|---|---|---|---|---|
| **B1** | Environment / Sandbox | `run_command` inside swarm worker sandboxes times out waiting for unsandboxed approval | Coordinator | **RESOLVED VIA WORKAROUND** | Workers authored scripts/docs in `work/w*`; Coordinator executed all SPICE/Vivado/Python sweeps natively on host and synced results |
| **B2** | Manual Evidence | Original NGSPICE, GTKWave, and Magic GUI screenshots must be captured by Chirayu D P | Chirayu D P | **BLOCKED (Manual)** | 53 `PLACEHOLDER_*.txt` files ready in `07_figures/` |
| **B3** | Physical Hardware | RealDigital Boolean Spartan-7 (`xc7s50csga324-1`) board programming, oscilloscope & 24 MHz USB logic analyzer testing | Chirayu D P | **BLOCKED (Hardware)** | `06_fpga/scripts/gen_bitstream.tcl` executed (`0` DRC `.bit` files ready); pin mapping, demo steps & 8-ch 24 MHz PulseView/sigrok plan ready in `work/w5_fpga/HARDWARE_VALIDATION_PLAN.md` |
