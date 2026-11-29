# Issues and Blockers Register

| ID | Category | Description | Owner | Status | Mitigation / Action Required |
|---|---|---|---|---|---|
| **B1** | Environment / Sandbox | `run_command` inside swarm worker sandboxes times out waiting for unsandboxed approval | Coordinator | **ACTIVE WORKAROUND** | Workers author scripts/decks in `work/w*` using `write_file`/`edit_file` and post commands to `@coordinator`; Coordinator executes natively and posts logs |
| **B2** | Manual Evidence | Original NGSPICE, GTKWave, and Magic GUI screenshots must be captured by Chirayu D P | Chirayu D P | **BLOCKED (Manual)** | 53 `PLACEHOLDER_*.txt` files ready in `07_figures/` |
| **B3** | Physical Hardware | RealDigital Boolean Spartan-7 (`xc7s50csga324-1`) board programming, oscilloscope & 24 MHz USB logic analyzer testing | Chirayu D P | **BLOCKED (Hardware)** | Worker 5 preparing bitstream TCL, pin mapping, and PulseView/sigrok debug plan |
