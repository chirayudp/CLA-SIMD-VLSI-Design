# Viva Notes

## Q: Why CLA instead of ripple-carry?

Ripple-carry has O(n) carry delay — carry of bit i must wait for bit i-1 to settle.
CLA computes all carries in parallel by expanding them in terms of g, t, c0.
Delay grows as O(log n) for group CLA; for 4-bit it is essentially constant (one MAJ-INV stage per bit).

## Q: Why static CMOS?

- Fully restoring: output is always driven to a valid rail (VDD or GND). No floating outputs.
- Zero static power: no DC path from VDD to GND in steady state.
- Robust to noise: full-swing outputs, high noise margin.
- Alternative: dynamic CMOS (faster but needs precharge, charge sharing issues, harder to lay out).

## Q: What is the max series stack and why limit it to 2?

A series stack of k transistors acts like k resistors in series: total resistance = k × R_unit.
This slows the charging/discharging of the output node. Limiting to 2 halves the delay penalty
compared to a stack of 4 (which a straight-AOI implementation of c4 would need).
Wider transistors can compensate, but at area cost. Stack-2 is a good compromise.

## Q: Why is the carry gate INV+NAND2+INV and not a 2-input AND?

In static CMOS, an AND gate = NAND followed by INV — always 2 stages (CMOS naturally inverts).
So AND and NAND+INV have the same gate count. We use NAND because it has better drive strength
(NMOS in series pull-down = faster pull-down than PMOS equivalent). Max stack stays at 2.

## Q: What does simd_mode=1 mean electrically?

The carry gate forces cin1=0 regardless of c4. CLA1's input carry is 0.
CLA1 operates as a fresh 4-bit adder on a[7:4]+b[7:4] with no carry in.
The two 4-bit additions are independent — each result fits in 5 bits.

## Q: How is p XOR c computed without a dedicated XOR gate?

Using NOR2+AOI21: s = AOI21(p, c, NOR(p,c)).
Derivation: let n=NOR(p,c)=NOT(p+c). AOI21 gives NOT(p·c + n) = NOT(p·c + NOT(p+c)) = XOR(p,c).
Only 2 compound gates, max stack = 2.

## Q: What is tsetup and why does it matter for fmax?

Setup time is the minimum time the DFF input D must be stable BEFORE the clock edge.
If the combinational logic is too slow (tpd > T - tclk-q - tsetup), D changes after the
setup window closes → metastability → Q is undefined for unpredictable time → system failure.
So fmax = 1/(tclk-q + tpd,max + tsetup).

## Q: What is λ?

λ is the half-pitch of the minimum feature: λ = L_min/2.
For 180 nm technology: λ = 90 nm = 0.09 µm.
All dimensions in the design are integer multiples of λ for DRC compliance.
