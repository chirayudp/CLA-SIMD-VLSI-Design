# Design Decisions

Each decision is logged here with a rationale and a one-line viva answer.

| ID | Decision | Rationale | Viva Answer | Date |
|---|---|---|---|---|
| D-1 | Static CMOS, max series stack = 2 | Fully restoring, zero static power, robust, easy to defend | "Static CMOS has zero static power and is fully restoring; stack-of-2 keeps series resistance low without over-sizing." | 11 Nov 2026 |
| D-2 | Gates: INV, NAND2, NOR2, AOI21, OAI21, AOI22, MAJ | Minimum gate count for CLA4 with stack-2 constraint | "Each gate was chosen because it directly implements one sub-expression of the CLA carry equation in one stage." | 11 Nov 2026 |
| D-3 | Ln = Lp = 2λ = 0.18 µm | Course requirement: Ln = Lp | "Equal gate lengths for NMOS and PMOS as required by the course spec." | Course spec |
| D-4 | VDD = 1.8 V | Course requirement | "1.8 V is the nominal supply for TSMC 180 nm." | Course spec |
| D-5 | fmax = 1/(tclk-q + tpd,max + tsetup) | TA clarification: thold does not limit fmax | "thold constrains minimum clock period for hold safety but does not set the maximum frequency." | 2 Nov 2026 |
| D-6 | No FF on carry between CLA0 and CLA1 in Part II | 8-bit block is purely combinational; FFs go around it | "The 8-bit adder is a combinational block; registers sit before its inputs and after its outputs." | TA clarification |
| D-7 | Carry gate: INV + NAND2 + INV | cin1 = c4 AND NOT(simd_mode); 3 gates, stack-2 | "NAND is the natural CMOS output; two INVs restore polarity. Max stack stays at 2." | 11 Nov 2026 |
| D-8 | Sum XOR = NOR2 + AOI21 | AOI21(p,c,NOR(p,c)) = p XOR c — verified by truth table; 2 gates only | "NOR(p,c) feeds AOI21 as the third input; this computes XOR in exactly 2 compound gates." | 13 Nov 2026 |
| D-9 | Positive-edge master-slave DFF (behavioural Verilog; TG-based in CMOS) | Standard synchronous design; transmission-gate DFF has low clock load | "Transmission-gate DFF has lower clock input capacitance than SR-latch based designs." | 13 Nov 2026 |
| D-10 | p_i = a_i XOR b_i (true propagate); t_i = a_i OR b_i (transfer) used in carry | g+p·c = g+t·c since g⊂t; AOI21/MAJ chain uses t (complemented as tb) | "Generate is a subset of transfer, so we can substitute OR for XOR in the carry recurrence without error." | 13 Nov 2026 |
