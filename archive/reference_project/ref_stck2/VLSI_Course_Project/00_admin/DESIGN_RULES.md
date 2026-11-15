# Design rules cheat sheet (SCN6M_DEEP.09.tech27, λ = 0.09 µm)

Extracted on 2 Nov 2026 from the drc section of the course tech file (01_tech/SCN6M_DEEP.09.tech27, md5 7c314c9f758c6456838b679d985b8a90). All values in λ. The MOSIS rule number is the one MAGIC prints. When in doubt, MAGIC's `drc listall why` is the authority, not this sheet.

MAGIC note: contacts (ndc, pdc, pc, psc, nsc) are drawn as a single "contact" layer whose drawn size already includes the surrounding diffusion/poly/metal1, so the minimum drawn contact is 4 x 4.

## Active (diffusion)
| Rule | Value | MOSIS |
|---|---|---|
| Diffusion width | ≥ 3 | 2.1 |
| Diffusion spacing (same type) | ≥ 3 | 2.2 |
| N-diffusion to P-diffusion spacing | ≥ 12 | 2.3+2.3 |
| Diffusion overhang (extension) beyond the gate | ≥ 4 | 3.4 |
| N-diffusion to N-ohmic (well tap) | ≥ 9 | 2.3+2.4 |
| P-diffusion to P-ohmic (substrate tap) | ≥ 9 | 2.3+2.4 |
| N-diffusion to P-ohmic | ≥ 4 | 2.5 |
| Ohmic (tap) diffusion area | ≥ 16 λ² | +++ |

## Well
| Rule | Value | MOSIS |
|---|---|---|
| N-well width | ≥ 12 | 1.1 |
| N-well spacing (same potential) | ≥ 6 | 1.3 |
| N-well overlap of P-diffusion | ≥ 6 | 2.4 |
| N-well spacing to N-diffusion | ≥ 6 | 2.3 |
| N-well overlap of N-ohmic (well tap) | ≥ 3 | 2.4 |
| N-well spacing to P-ohmic (substrate tap) | ≥ 3 | 2.4 |

## Poly
| Rule | Value | MOSIS |
|---|---|---|
| Poly width (= minimum L) | ≥ 2 | 3.1 |
| Poly spacing | ≥ 3 (≥ 4 in some contexts, 3.2.a) | 3.2 |
| Poly overhang beyond active (gate end cap) | ≥ 3 | 3.3 (not the textbook 2) |
| Poly (field) spacing to diffusion | ≥ 1 | 3.5 |
| Transistors cannot bend | | |

## Contacts (drawn MAGIC contact size)
| Rule | Value | MOSIS |
|---|---|---|
| Diffusion contact (ndc/pdc) width | ≥ 4 | 6.1 |
| Diffusion contact spacing | ≥ 2 | 6.3 |
| Diffusion contact to gate (transistor) | ≥ 1 | 6.4 |
| Diffusion contact to other diffusion | ≥ 4 | 6.5.b |
| Poly contact (pc) width | ≥ 4 | 5.1 |
| Poly contact spacing | ≥ 2 | 6.3 |
| Poly contact to poly (other) | ≥ 4 | 5.5.b |
| Poly contact to diffusion | ≥ 1 | 6.5.b |

## Metal
| Rule | Value | MOSIS |
|---|---|---|
| Metal1 width | ≥ 3 | 7.1 |
| Metal1 spacing | ≥ 3 | 7.2 |
| Metal1 overlap of contact | ≥ 1 (built into MAGIC contact) | 7.3 |
| Via1 (m2c) drawn width | ≥ 5 (cut 3 + surround 1) | 8.1 |
| Via1 cut spacing | ≥ 3 | 8.2 |
| Metal2 width | ≥ 3 | 9.1 |
| Metal2 spacing | ≥ 4 | 9.2 |
| Metal3 contact (m3c) drawn width | ≥ 5 | 14.1 |

## Select (implants)
MAGIC generates select automatically from ndiff/pdiff; you never draw it. (Select rules: width ≥ 4, overlap of diffusion ≥ 2.)

## Practical cell-template consequences
- The N-diffusion and P-diffusion inside one cell must be ≥ 12 λ apart vertically (well edge 6 + 6).
- Taps: a 4 x 4 nsc under the VDD rail needs N-well around it by 3 and must be ≥ 9 from any N-diffusion; a 4 x 4 psc under the GND rail must be ≥ 3 from the N-well and ≥ 9 from any P-diffusion.
- Gate pitch with a diffusion contact between two gates: 2 (gate) + 1 + 4 (contact) + 1 = 8 λ minimum; without a contact (shared diffusion in a series stack): 2 + 3 (poly spacing) = 5 λ.
- Transistor S/D extension: ≥ 4 beyond the gate (contacted S/D: 1 + 4 = 5 is typical).
