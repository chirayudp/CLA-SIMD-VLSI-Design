# TA clarifications (course-wide, Monsoon 2026 project)

Answers a TA gave to a student's questions on 2 Nov 2026 (WhatsApp), quoted verbatim. If your own TA says something different, the newer answer wins: add it below with the date.

Q1. Should C0 also be registered?
"Preferably registered, cz all the inputs should be synchronized,, but in the second part u shouldn't use the dff for Cin of the second CLA,,, dff is just used for synchronized sequential logic, 4 bit cla is a pure combinational block -> 8 bit cla is also pure combinational,, dff registers are placed back and forth post this block"

Q2. Where does the minimum-inverter load go (adder sum outputs, flip-flop outputs, or both)?
"flip flop op, adder sum ops have the dffs as load in the sequential implementation, but normally while doing it ig it should be fine to take min. inverter as load to model"

Q3. Part I fmax formula: 1/(tpd,max + tsetup + thold) as written, or 1/(tclk-q + tpd,max + tsetup)?
"use textbook one, thold doesn't contribute to fmax"

Q4. Part II: flip-flops around the 8-bit adder or only the adder? Which fmax for the power comparison?
"again, 8 bit cla is also a pure combinational block, once that's done then u can have the 8 bit dff registers back and forth,,, for part 1, the fmax of the 4 bit cla, for part 2 fmax of the 8 bit reconfigurable cla"

TA mail on the mid-evaluation (3 Nov 2026): "Please aim to make significant progress on the course project by 14-16 November, as we will have a mid-evaluation to assess your project progress. Complete the Verilog implementation and post-synthesis analysis. Finalize the architecture. Make progress on SPICE simulations and MAGIC layout. The mid-evaluation will be for 20 marks, covering Verilog, SPICE simulations, MAGIC layout, literature review, and overall project progress."

The TA also keeps a shared doubts document and a Drive folder with papers for the literature review; put the papers in `references/papers/`.

## Newer answers
(add here: date, question, verbatim answer)
