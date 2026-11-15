# Report guidelines (supplements MASTER_PROMPT section 8)

Source: "Guidelines for Writing a Scientific Report" (T. M. Cornu, FUELMAT group, EPFL, 2014), shared by a TA of another course on 8 Nov 2026. Only the parts that fit this project are kept here. Order of authority: handout > TA_CLARIFICATIONS.md > MASTER_PROMPT > this file. For the mid-evaluation only sections 3 and 4 (wording, figures) apply; the rest is for the final report. The report still follows the handout question numbering (as numbered in the handout); the method / result / discussion pattern below is applied inside each answer, not as top-level chapters.

## 1. Overall layout of the PDF
1. Title page: title (at most 12 words, subtitle if needed), <student name>, <roll number>, course EC2.201 VLSI Design, Monsoon 2026, instructor Prof. Abhishek Srivastava, IIIT Hyderabad, date.
2. Abstract (one paragraph, about 150 words). Says what was built, how (tools, process, method), and the headline numbers with units: DFF tcq / setup / hold, worst-case adder delay and max clock before and after layout, the Part II penalty, the FPGA result. No citations, no background. It summarizes the report; the introduction introduces the problem. Do not mix the two.
3. Table of contents, three heading levels at most (section, subsection, subsubsection). No list of figures or tables.
4. Nomenclature: one table of symbols with meaning and unit (VDD, λ, W, L, Wn, Wp, CL, tcq, tsetup, thold, tpd, tpd,max, Tclk, fmax, Pavg, Gi, Pi, Ci, Si, FO4, ...) and the acronyms (CLA, DFF, TG, PEX, DRC, LVS, SIMD, FPGA, ...). Each acronym and symbol is also spelled out at its first use in the text.
5. Introduction (half a page): the context (why a registered CLA, what the three parts ask), the objectives, the main design choices with one line of reason each (static CMOS, TG master-slave DFF, C0 registered, output loads, fmax definition), what is our own contribution (for example the exhaustive worst-case search, tapped wells with an automatic bulk check, LVS of every block), and one sentence on how the report is organized. Literature review follows or sits inside it.
6. Part I, Part II, Part III answers in handout order.
7. Conclusions (half a page to one page): answer each objective with its number, state the limits of the results, and give two or three concrete improvements (not generic "future work").
8. References.
9. Appendices A, B, C, ... (upper-case letters): netlists, HDL, testbenches, full sweep tables. Only what helps a grader; long raw output stays out.
Page numbers: front matter (abstract, contents, nomenclature) in lower-case roman, the introduction starts at arabic page 1 (`\pagenumbering{roman}` / `\pagenumbering{arabic}`).

## 2. Inside each answer
- Method: the principle, the testbench setup (inputs, slews, loads, corner, temperature), the assumptions and simplifications, the judging criterion (for example how setup time is defined and its pass/fail threshold), the measurement method and step size, and the range of validity (TT corner, 27 C, extracted C without wire R where that applies). Classical methods (logical effort, Elmore) are cited, not re-derived.
- Result: the representative figure or table in the body, full sweeps in an appendix. Results ordered logically. At most about four traces per plot; split a crowded plot rather than overload it.
- Evidence of accuracy: say why the number can be trusted (sweep resolution, exhaustive coverage, LVS match, checker 0 errors, Mac and cloud runs agreeing, cross-check against a hand estimate).
- Discussion: never just quote a number. Say why it came out that way (which path, which gate, which parasitic), whether it agrees with theory or a hand estimate and by how much, how schematic and post-layout differ and why, and what the consequence is (what limits fmax, what would change it). Compare with a cited paper only when the comparison is fair (same node or clearly scaled).
- Problems: a problem that changed the method (the ngspice BSIM size-cache bug, floating well bulks in extracted netlists) is stated once, factually, with its fix. No complaining, no story of effort.

## 3. Wording
- Quantify instead of using hollow words: "13 % slower (716 ps against 634 ps)", not "much slower" or "very large".
- No "probably", "maybe", "it could be", "seems". If a statement is uncertain, measure it, or state the bound that is known.
- Short sentences, one idea each; every paragraph leads to the next (the thread from objective to conclusion must be visible).
- Voice: this is an individual report. Most sentences have the circuit or the measurement as subject ("The carry chain sets the critical path"). A sparing first-person "I" for choices made is fine; never "we" or "our".
- All MASTER_PROMPT style rules still apply (no em dashes, no AI-sounding words, no bullet walls, units and sensible significant figures everywhere).

## 4. Figures, tables, equations
- Every figure and table has a numbered caption: kind, number, short description that says what to look at ("Figure 7: Clock-to-Q delay against data-to-clock time; setup time is where tcq rises 10 % above its flat value"). Figure captions go below the figure, table captions above the table.
- Every figure and table is referred to in the text by number (`\ref`), before or near where it appears. No orphan figures.
- With this many figures, number them per section (`\counterwithin{figure}{section}`, same for tables).
- Text in tool images must be readable at 100 % zoom on A4; if not, crop or split (FIGURE_TOOLS.md rules on tool provenance still govern how images are made).
- Equations numbered only if referred to; symbols as in the nomenclature, consistent across all parts (same name for tpd,max everywhere).

## 5. References
- Complete entries (authors, title, venue, volume, pages, year); numbered in order of first citation (`IEEEtran` style, or `unsrt` if IEEEtran is not installed).
- Textbook claims cite the page or section (Rabaey, Weste and Harris, Sutherland logical effort).
- Tool manuals that a method relies on are cited with version (ngspice manual, MAGIC, Vivado user guide).
- Avoid web pages; if one is unavoidable give title, author or organisation, URL and access date.
- Only works actually used and opened are cited (unchanged PL rule).

## 6. Final read (final report only)
Proofread in separate passes, each with one aim, ideally a day after the last edit: (1) every number against RESULTS.md, (2) clarity and flow as a first-time reader, (3) spelling and grammar (a spell checker, not trusted blindly), (4) numbering, cross-references, captions, citations (latexmk log has no undefined references or citations, no "??" in the PDF).
A TA should get the whole picture from the abstract, introduction, tables and conclusions in about 15 minutes; those parts get the most polish.

Checklist (the reader's view):
- Title informative and short?
- Abstract concise, complete, with the headline numbers?
- Introduction sets context and objectives clearly; own contribution visible?
- Every handout question answered where a grader expects it?
- Conclusions precise and matching the numbers in the body?
- Structure logical, transitions between paragraphs smooth?
- Figures clear, complete, legible; every one captioned and referenced?
- Numbering of sections, figures, tables, equations, citations up to date?
- Nomenclature complete, units SI and consistent?
- References complete and correctly formatted?
- Appendices hold the details, nothing superfluous?

## Not adopted (and why)
- Generic Methods / Results / Discussion chapters: the handout question numbering wins (graders look answers up by question).
- Strictly passive voice: forced passive reads stiff and AI-like; see the voice rule above.
- List of figures / tables, foreword: not needed for a report of this size.
- Acknowledgements: optional, at most one line, only if the student wants it.
