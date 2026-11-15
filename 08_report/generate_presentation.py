#!/usr/bin/env python3
"""
Generate the Complete 14-Slide Mid-Evaluation Presentation for EC2.201 VLSI Design.
Student: Chirayu D P (Roll: 2025102013)
Course: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad
Instructor: Prof. Abhishek Srivastava
Uses python-pptx to generate a professional, high-density, academic slide deck.
"""
import os
import sys
from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN
from pptx.enum.shapes import MSO_SHAPE

def build_presentation(out_path="08_report/mid_evaluation_presentation.pptx"):
    prs = Presentation()
    prs.slide_width = Inches(13.333)
    prs.slide_height = Inches(7.5)
    blank_layout = prs.slide_layouts[6]
    
    # Color scheme
    NAVY = RGBColor(20, 38, 68)
    SLATE = RGBColor(80, 90, 105)
    LIGHT_BG = RGBColor(248, 249, 251)
    CARD_BG = RGBColor(255, 255, 255)
    CARD_BORDER = RGBColor(215, 222, 232)
    BLUE_ACCENT = RGBColor(0, 102, 204)
    GREEN_ACCENT = RGBColor(40, 140, 60)
    DARK_TEXT = RGBColor(35, 35, 35)
    SUB_TEXT = RGBColor(90, 95, 105)
    
    def add_slide_header(slide, title, category="EC2.201 VLSI DESIGN • MID-EVALUATION"):
        header_box = slide.shapes.add_textbox(Inches(0.8), Inches(0.4), Inches(11.733), Inches(0.85))
        tf = header_box.text_frame
        tf.word_wrap = True
        tf.margin_left = tf.margin_top = tf.margin_right = tf.margin_bottom = 0
        p0 = tf.paragraphs[0]
        p0.text = category.upper()
        p0.font.size = Pt(9.5)
        p0.font.bold = True
        p0.font.color.rgb = BLUE_ACCENT
        
        p1 = tf.add_paragraph()
        p1.text = title
        p1.font.size = Pt(20)
        p1.font.bold = True
        p1.font.color.rgb = NAVY

    def add_slide_footer(slide, current_idx, total_slides=14):
        footer_box = slide.shapes.add_textbox(Inches(0.8), Inches(7.05), Inches(11.733), Inches(0.35))
        tf = footer_box.text_frame
        tf.margin_left = tf.margin_top = tf.margin_right = tf.margin_bottom = 0
        p = tf.paragraphs[0]
        p.text = f"Chirayu D P (Roll: 2025102013)  |  IIIT Hyderabad  |  Monsoon 2026                 Slide {current_idx} of {total_slides}"
        p.font.size = Pt(8.5)
        p.font.color.rgb = SLATE

    def add_card(slide, left, top, width, height, title="", title_color=NAVY):
        card = slide.shapes.add_shape(MSO_SHAPE.ROUNDED_RECTANGLE, Inches(left), Inches(top), Inches(width), Inches(height))
        card.fill.solid()
        card.fill.fore_color.rgb = CARD_BG
        card.line.color.rgb = CARD_BORDER
        card.line.width = Pt(1)
        
        tf = card.text_frame
        tf.word_wrap = True
        tf.margin_left = Inches(0.25)
        tf.margin_right = Inches(0.25)
        tf.margin_top = Inches(0.2)
        tf.margin_bottom = Inches(0.2)
        
        if title:
            p = tf.paragraphs[0]
            p.text = title
            p.font.size = Pt(12)
            p.font.bold = True
            p.font.color.rgb = title_color
            p.space_after = Pt(6)
        return card, tf

    def safe_add_image(slide, img_path, left, top, width=None, height=None):
        if os.path.exists(img_path):
            if width and height:
                return slide.shapes.add_picture(img_path, Inches(left), Inches(top), width=Inches(width), height=Inches(height))
            elif width:
                return slide.shapes.add_picture(img_path, Inches(left), Inches(top), width=Inches(width))
            elif height:
                return slide.shapes.add_picture(img_path, Inches(left), Inches(top), height=Inches(height))
            else:
                return slide.shapes.add_picture(img_path, Inches(left), Inches(top))
        return None

    # =========================================================================
    # SLIDE 1: Title & Project Overview
    # =========================================================================
    s1 = prs.slides.add_slide(blank_layout)
    bg1 = s1.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(0), Inches(0), Inches(13.333), Inches(7.5))
    bg1.fill.solid(); bg1.fill.fore_color.rgb = LIGHT_BG; bg1.line.color.rgb = LIGHT_BG
    
    tbox = s1.shapes.add_textbox(Inches(0.8), Inches(1.1), Inches(11.733), Inches(2.3))
    tf = tbox.text_frame
    tf.word_wrap = True
    p = tf.paragraphs[0]; p.text = "EC2.201 VLSI DESIGN — MID-EVALUATION PROJECT REPORT"
    p.font.size = Pt(12); p.font.bold = True; p.font.color.rgb = BLUE_ACCENT
    p = tf.add_paragraph(); p.text = "High-Speed Registered 4-Bit CLA and Reconfigurable 8-Bit SIMD Adder in 180nm CMOS"
    p.font.size = Pt(26); p.font.bold = True; p.font.color.rgb = NAVY; p.space_after = Pt(8)
    p = tf.add_paragraph(); p.text = "Student: Chirayu D P  |  Roll: 2025102013  |  Instructor: Prof. Abhishek Srivastava  |  Monsoon 2026"
    p.font.size = Pt(12); p.font.color.rgb = SLATE

    card1, tf1 = add_card(s1, 0.8, 3.6, 11.733, 3.2, "EXECUTIVE SUMMARY & PROGRESS CHECKLIST")
    checklist = [
        ("Part I: Registered 4-bit CLA (SPICE & MAGIC)", "Static CMOS only, strict series stack <= 2. 150T core, 632T registered top. Verified schematic fmax = 1332 MHz (751 ps), post-layout fmax = 1017 MHz (983 ps). DRC = 0, LVS = 100% Match."),
        ("Part II: 8-bit SIMD Adder (Carry Gating)", "Reconfigurable: Mode 0 (1x 8-bit add), Mode 1 (2x 4-bit independent adds). Low-overhead carry-gating cell (Cin1 = C4 AND NOT(SIMD_MODE)). Penalty vs baseline CLA8: delay +2.6%, power +1.3%."),
        ("Part III: Structural Verilog & FPGA Synthesis", "1-to-1 gate-level Verilog hierarchy matching SPICE. 512 exhaustive vectors + 262k SIMD vectors passed with 0 errors. Synthesis and timing closure targeted for Spartan-7 (XC7S50)."),
        ("Physical Design & Verification Methodology", "TSMC 180nm SCN6M_DEEP rules (lambda = 0.09 um), uniform 79 lambda pitch, continuous VDD/GND power routing, 100% DRC clean, LVS matched across all 17 subcircuits.")
    ]
    for title, desc in checklist:
        p = tf1.add_paragraph()
        p.text = f"•  {title}: {desc}"
        p.font.size = Pt(10.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)
    add_slide_footer(s1, 1)

    # =========================================================================
    # SLIDE 2: 4-bit CLA Equations & Verilog Implementation
    # =========================================================================
    s2 = prs.slides.add_slide(blank_layout)
    add_slide_header(s2, "4-Bit Carry Look-Ahead Equations & Gate-Level RTL Architecture")
    
    c_eq, tf_eq = add_card(s2, 0.8, 1.4, 5.7, 5.4, "Look-Ahead Logic & Max-Stack <= 2 Decompositions")
    eq_text = [
        ("Bit P/G Equations:", "Generate: gi = ai . bi | Propagate: pi = ai ^ bi | Transmit: ti = ai + bi"),
        ("Why ti instead of pi in carries?", "gi + pi.c = gi + ti.c because ti and pi differ only when ai=bi=1 (where gi=1 dominates). ti requires 1 NOR2 (4T) instead of 10T XOR2!"),
        ("2-Bit Group Generators & Transmitters:", "G21 = g2 + t2.g1  |  T21 = t2.t1\nG32 = g3 + t3.g2  |  T32 = t3.t2"),
        ("Carry Decompositions (Stack <= 2):", "c1 = INV(MAJ(a0, b0, c0))   [10T maj + 2T inv]\nc2 = OAI21(~G21, ~T21, ~c0)  [6T OAI21]\nc3 = INV(AOI21(G21, T21, c0)) [6T AOI21 + 2T inv]\nc4 = OAI21(~G32, ~T32, ~c2)  [6T OAI21]"),
        ("Sum Generation:", "si = pi ^ ci = AOI22(~pi, ~ci, pi, ci)  [8T single-stage AOI22]")
    ]
    for h, b in eq_text:
        p = tf_eq.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = BLUE_ACCENT
        p = tf_eq.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)
        
    c_v, tf_v = add_card(s2, 6.7, 1.4, 5.8, 5.4, "Structural Verilog Implementation & Verification")
    v_text = [
        ("Hierarchy Matching SPICE:", "Every Verilog module corresponds 1-to-1 with a SPICE subcircuit: cla4.v, carry4.v, pg.v, sum.v, dff.v, simd8.v. Instance and net names match exactly."),
        ("Verification Methodology (Icarus Verilog):", "• cla4_tb: All 2^9 = 512 input combinations exhaustively simulated: 0 errors.\n• simd8_tb: 262,144 vectors tested across Mode 0 and Mode 1: 0 errors.\n• Inverted-expected checker: Confirms 100% negative test coverage."),
        ("Physical Sizing Annotations:", "Verilog RTL reflects the exact pin ordering of SPICE cells, ensuring that input asymmetry (e.g. Arc B faster than Arc A) is preserved in physical placement.")
    ]
    for h, b in v_text:
        p = tf_v.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = GREEN_ACCENT
        p = tf_v.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)
    safe_add_image(s2, "07_figures/m2/sch_carry4.png", 6.9, 4.4, width=5.4)
    add_slide_footer(s2, 2)

    # =========================================================================
    # SLIDE 3: 8-Bit SIMD Architecture & Carry Gating
    # =========================================================================
    s3 = prs.slides.add_slide(blank_layout)
    add_slide_header(s3, "8-Bit SIMD Architecture & Carry-Gating Implementation")
    
    c_simd, tf_s = add_card(s3, 0.8, 1.4, 6.0, 5.4, "Reconfigurable Dual-Mode Operation")
    s_points = [
        ("Operating Modes:", "• Mode 0 (SIMD = 0): Single 8-bit adder: C_out0 propagates into CLA1 as cin1.\n• Mode 1 (SIMD = 1): Dual independent 4-bit adders: cin1 forced to 0."),
        ("Carry-Gating Cell Topology:", "Cin1 = C4 AND NOT(SIMD_MODE) = INV(NAND2(C_out0, INV(MODE)))\n8 transistors total. Low parasitic input capacitance on C_out0 node."),
        ("Glitch Prevention & Power Isolation:", "Pure combinational gating boundary without pipeline registers between stages. In Mode 1, upper 4 bits switch independently with zero ripple carry propagation."),
        ("Overhead vs Baseline CLA8 (Layout PEX):", "• Critical Path Delay Penalty: +2.6% (1029.3 ps vs 1003.0 ps)\n• Average Power Penalty (Mode 0): +1.3% (1.372 mW vs 1.353 mW)\n• Power Savings in Mode 1: -12.3% due to prevented switching in CLA1 carries.")
    ]
    for h, b in s_points:
        p = tf_s.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = NAVY
        p = tf_s.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)

    c_fp, tf_fp = add_card(s3, 7.0, 1.4, 5.5, 5.4, "Physical Layout & Floorplan (MAGIC)")
    safe_add_image(s3, "07_figures/m4/floorplan_simd8.png", 7.2, 1.9, width=5.1)
    p = tf_fp.add_paragraph(); p.space_before = Pt(220)
    p.text = "SIMD8 Layout Floorplan: Left CLA0 (4-bit), Center Carry Gating Cell, Right CLA1 (4-bit). Total bounding box: 220 um x 44 um. DRC = 0 errors, LVS = 100% Match."
    p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT
    add_slide_footer(s3, 3)

    # =========================================================================
    # SLIDE 4: Inverter Transistor-Level Implementation
    # =========================================================================
    s4 = prs.slides.add_slide(blank_layout)
    add_slide_header(s4, "Primitive Cell: Reference Inverter (inv_10_20)")
    
    c_inv_t, tf_it = add_card(s4, 0.8, 1.4, 5.6, 5.4, "Transistor Sizing & Characterization")
    inv_data = [
        ("Design Parameters:", "VDD = 1.8 V  |  L = 2*lambda = 0.18 um  |  Wn = 10*lambda = 0.9 um  |  Wp = 20*lambda = 1.8 um (2:1 Wp/Wn ratio for symmetric drive)."),
        ("DC Transfer & Noise Margins:", "Switching Threshold: VM = 0.88 V (~VDD/2)\nVOL = 0.00 V, VOH = 1.80 V, VIL = 0.72 V, VIH = 1.04 V\nNoise Margins: NML = 0.72 V, NMH = 0.76 V (High noise immunity)."),
        ("Transient Measurements (FO1 Load, 50 ps slew):", "• Fall Delay (tpHL): 33.08 ps\n• Rise Delay (tpLH): 37.01 ps\n• Average Propagation Delay (tpd): 35.04 ps\n• Average Power (Pavg): 15.32 uW"),
        ("Physical Layout Verification:", "2 Transistors, 7 Extracted Capacitors, Area = 79 lambda pitch. DRC = 0 errors, LVS = 100% Match.")
    ]
    for h, b in inv_data:
        p = tf_it.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = BLUE_ACCENT
        p = tf_it.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)

    c_inv_w, tf_iw = add_card(s4, 6.6, 1.4, 5.9, 5.4, "Layout & Transient Waveforms")
    safe_add_image(s4, "07_figures/m4/lay_inv_10_20.png", 6.8, 1.9, width=2.6)
    safe_add_image(s4, "07_figures/inv_waveform.png", 9.6, 1.9, width=2.8)
    p = tf_iw.add_paragraph(); p.space_before = Pt(210)
    p.text = "Left: Inverter cell layout in SCN6M_DEEP. Right: Native NGSPICE transient simulation showing 50 ps input transitions and symmetric output response."
    p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT
    add_slide_footer(s4, 4)

    # =========================================================================
    # SLIDE 5: NAND2 Transistor-Level Implementation
    # =========================================================================
    s5 = prs.slides.add_slide(blank_layout)
    add_slide_header(s5, "Primitive Cell: 2-Input NAND Gate (nand2)")
    
    c_nand_t, tf_nt = add_card(s5, 0.8, 1.4, 5.6, 5.4, "Topology & Sizing Strategy")
    nand_data = [
        ("Transistor Sizing:", "2 parallel PMOS: Wp = 10*lambda = 0.9 um\n2 series NMOS: Wn = 10*lambda = 0.9 um\nMaintains series stack = 2. Total 4 transistors."),
        ("Pin Order & Input Asymmetry:", "Pin B is placed adjacent to output net Y; Pin A is at ground rail.\nDischarging internal parasitic node n1 creates slight arc asymmetry."),
        ("Transient Measurements (Schematic vs Extracted PEX):", "• Fall Delay (tpHL): 43.39 ps (sch) -> 48.91 ps (pex)\n• Rise Delay (tpLH): 61.43 ps (sch) -> 67.91 ps (pex)\n• Average Propagation Delay: 52.41 ps (sch) -> 58.41 ps (pex)\n• Average Power: 15.59 uW (sch) -> 17.03 uW (pex)"),
        ("Verification:", "10 Extracted Capacitors. DRC = 0 errors, LVS = 100% Match.")
    ]
    for h, b in nand_data:
        p = tf_nt.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = BLUE_ACCENT
        p = tf_nt.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)

    c_nand_w, tf_nw = add_card(s5, 6.6, 1.4, 5.9, 5.4, "Layout & Transient Waveforms")
    safe_add_image(s5, "07_figures/m4/lay_nand2.png", 6.8, 1.9, width=2.6)
    safe_add_image(s5, "07_figures/nand2_waveform.png", 9.6, 1.9, width=2.8)
    p = tf_nw.add_paragraph(); p.space_before = Pt(210)
    p.text = "Left: NAND2 cell layout in MAGIC. Right: 4-vector truth-table transient verification in NGSPICE showing full rail-to-rail swing."
    p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT
    add_slide_footer(s5, 5)

    # =========================================================================
    # SLIDE 6: Remaining Primitive Gates (NOR2, AOI21, OAI21, AOI22, MAJ)
    # =========================================================================
    s6 = prs.slides.add_slide(blank_layout)
    add_slide_header(s6, "Remaining Primitive CMOS Gates (Max Series Stack <= 2)")
    
    c_nor, tf_nor = add_card(s6, 0.8, 1.4, 5.7, 5.4, "NOR2 & Critical Input Arc Asymmetry")
    nor_data = [
        ("NOR2 Topology & Sizing:", "2 series PMOS: Wp = 20*lambda = 1.8 um | 2 parallel NMOS: Wn = 5*lambda = 0.45 um. 4T total."),
        ("Key Discovery — 22.3% Input Arc Asymmetry:", "• Arc B -> Y: tpd = 56.35 ps (sch) / 63.90 ps (pex)\n• Arc A -> Y: tpd = 72.56 ps (sch) / 79.27 ps (pex)\nExplanation: Input B gate is directly adjacent to output Y. When B switches, internal node m is already precharged to VDD. When A switches, node m must be charged through MP1!"),
        ("Design Rule Implication:", "Critical path signals MUST connect to Pin B to save 16.2 ps per gate!"),
        ("DRC/LVS Status:", "11 parasitic caps. DRC = 0, LVS = MATCH.")
    ]
    for h, b in nor_data:
        p = tf_nor.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = NAVY
        p = tf_nor.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(3)

    c_complex, tf_c = add_card(s6, 6.7, 1.4, 5.8, 5.4, "Complex Gates: AOI21, OAI21, AOI22, MAJ")
    comp_data = [
        ("AOI21 (y = ~(a.b + c)):", "6T. Pull-up: c series with (a || b). Pull-down: (a series b) || c. Wp=20, Wn=10/5 lambda. DRC 0, LVS Match."),
        ("OAI21 (y = ~((a + b).c)):", "6T. Pull-up: (a series b) || c. Pull-down: (a || b) series c. Wp=20/10, Wn=10 lambda. DRC 0, LVS Match."),
        ("AOI22 (y = ~(a.b + c.d)):", "8T. Pull-up: (a || b) series (c || d). Pull-down: (a.b) || (c.d). Wp=20, Wn=10 lambda. DRC 0, LVS Match."),
        ("MAJ (Inverted Mirror Carry Gate):", "10T. y = ~(a.b + c.(a + b)). Symmetrical pull-up and pull-down networks. Series stack strictly = 2. DRC 0, LVS Match.")
    ]
    for h, b in comp_data:
        p = tf_c.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = BLUE_ACCENT
        p = tf_c.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(3)
    add_slide_footer(s6, 6)

    # =========================================================================
    # SLIDE 7: XOR, P/G, Carry, and Sum Circuit Topologies
    # =========================================================================
    s7 = prs.slides.add_slide(blank_layout)
    add_slide_header(s7, "Higher-Level Building Blocks: XOR2, P/G, Carry, & Sum Modules")
    
    c_xor, tf_x = add_card(s7, 0.8, 1.4, 5.7, 5.4, "XOR2: Static CMOS vs Transmission Gate")
    xor_data = [
        ("Static CMOS XOR2 (Selected Topology):", "Implements p = ~(~a.~b + a.b) using NOR2 (4T) + AOI21 (6T) = 10 Transistors total."),
        ("Why Static Wins over Transmission Gate (TG):", "• Full Rail-to-Rail Swing: Zero threshold degradation.\n• Zero Static Leakage & Robust Noise Margin: No floating internal nodes.\n• Driving Strength: Drives subsequent sum logic without extra buffer.\n• TG alternative (8T) suffers from Vth drop and weak drive when chained."),
        ("P/G Generator Modules (pg.sp & pg0.sp):", "Generates g, ~g, t, ~t, p, ~p with balanced capacitive loading."),
        ("Sum Generator (sum.sp):", "Computes si = pi ^ ci in a single stage using AOI22(~pi, ~ci, pi, ci) (8T).")
    ]
    for h, b in xor_data:
        p = tf_x.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = NAVY
        p = tf_x.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)

    c_carry, tf_cr = add_card(s7, 6.7, 1.4, 5.8, 5.4, "2-Level Look-Ahead Carry Generator")
    safe_add_image(s7, "07_figures/m2/fig_M2_carry.png", 6.9, 1.9, width=5.4)
    p = tf_cr.add_paragraph(); p.space_before = Pt(210)
    p.text = "Carry Generator Functional Verification: Native NGSPICE simulation verifying all 512 input combinations (6,656 measurement points, 0 errors)."
    p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT
    add_slide_footer(s7, 7)

    # =========================================================================
    # SLIDE 8: D Flip-Flop Implementation & Dynamic Characterization
    # =========================================================================
    s8 = prs.slides.add_slide(blank_layout)
    add_slide_header(s8, "D Flip-Flop Implementation & Bisection Timing Measurements")
    
    c_dff_t, tf_dt = add_card(s8, 0.8, 1.4, 5.8, 5.4, "Master-Slave TG Topology & Bisection Method")
    dff_data = [
        ("Circuit Architecture:", "True Single-Phase Clock input with local clock inverters. 20 base transistors + sized buffer copies (30T total). Eliminates clock skew."),
        ("Bisection Search Methodology:", "Setup and Hold times measured via binary bisection down to 0.1 ps precision, using the industry standard +10% clk-to-Q delay degradation criterion."),
        ("Measured Timing Parameters (Schematic vs Post-Layout):", "• clk-to-Q Delay (Q rise): 144.7 ps (sch) -> 191.5 ps (pex)\n• clk-to-Q Delay (Q fall): 124.7 ps (sch) -> 158.0 ps (pex)\n• Setup Time (D fall): 58.3 ps (sch) -> 79.1 ps (pex)\n• Hold Time (D hold): 24.5 ps (sch) -> 32.3 ps (pex)"),
        ("Exhaustive Robustness:", "Tested across 16 clock edges and asynchronous glitch injection: 0 errors, 100% glitch-free.")
    ]
    for h, b in dff_data:
        p = tf_dt.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = NAVY
        p = tf_dt.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)

    c_dff_p, tf_dp = add_card(s8, 6.8, 1.4, 5.7, 5.4, "Setup Time Curve & Timing Diagrams")
    safe_add_image(s8, "07_figures/m1/fig_M1_dff_setup.png", 7.0, 1.9, width=5.3)
    p = tf_dp.add_paragraph(); p.space_before = Pt(210)
    p.text = "Clk-to-Q delay vs Data-to-Clock offset (tdc) in NGSPICE. Demonstrates the sharp metastability knee at tsetup = 58.3 ps."
    p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT
    add_slide_footer(s8, 8)

    # =========================================================================
    # SLIDE 9: Complete CLA SPICE Integration
    # =========================================================================
    s9 = prs.slides.add_slide(blank_layout)
    add_slide_header(s9, "Full Registered 4-Bit CLA SPICE Integration (Part I)")
    
    c_int, tf_int = add_card(s9, 0.8, 1.4, 5.7, 5.4, "System Composition (Handout Fig. 1(i))")
    int_data = [
        ("Circuit Composition:", "• 9 Input DFFs: A[3:0], B[3:0], C0 registered on rising clock edge.\n• 4-Bit Combinational CLA Core: PG blocks, Carry Look-Ahead Generator, Sum Gates.\n• 5 Output DFFs: S[3:0], C4 captured on subsequent rising clock edge.\n• Total Transistor Count: 632T (with parallel sizing copies; 430T baseline)."),
        ("Exhaustive SPICE Functional Verification:", "All 512 input combinations exhaustively simulated: 10,240 sampled points, 0 errors."),
        ("Negative Testing Rigor:", "Every output checker also run with inverted expected values: 10,240 / 10,240 errors detected. Proves that assertions are live and strictly enforced."),
        ("LVS Netlist Equivalence:", "Netlist extracted from MAGIC matches schematic pin-by-pin and device-by-device.")
    ]
    for h, b in int_data:
        p = tf_int.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = BLUE_ACCENT
        p = tf_int.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)

    c_sch_p, tf_sp = add_card(s9, 6.7, 1.4, 5.8, 5.4, "Registered CLA Circuit Schematic")
    safe_add_image(s9, "07_figures/m2/sch_cla4_reg.png", 6.9, 1.9, width=5.4)
    p = tf_sp.add_paragraph(); p.space_before = Pt(210)
    p.text = "Complete Registered 4-bit CLA circuit schematic (632 transistors): 9 input registers, 4-bit CLA core, 5 output registers."
    p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT
    add_slide_footer(s9, 9)

    # =========================================================================
    # SLIDE 10: MAGIC Layouts, DRC, and LVS
    # =========================================================================
    s10 = prs.slides.add_slide(blank_layout)
    add_slide_header(s10, "Physical Layout Implementation: MAGIC DRC & LVS")
    
    c_lay, tf_l = add_card(s10, 0.8, 1.4, 5.8, 5.4, "Standard-Cell Architecture & DRC/LVS Audit")
    lay_data = [
        ("Standard-Cell Methodology:", "• Cell Pitch: 79 lambda = 7.11 um height across all library cells.\n• Abutment: Continuous VDD (top) and GND (bottom) rails allow seamless side-by-side cell placement without routing overhead.\n• Technology File: SCN6M_DEEP.09.tech27 (SCMOS Deep Submicron 180nm rules)."),
        ("100% Verification Results:", "• Primitive Gates: inv_10_20, nand2, nor2, aoi21, oai21, aoi22, maj -> DRC 0, LVS MATCH.\n• Building Blocks: pg, pg0, carry4, sum, dff, cgate -> DRC 0, LVS MATCH.\n• Top Modules: cla4_reg (220 x 44 um), simd8 (220 x 44 um), cla8 (220 x 36 um) -> DRC 0, LVS MATCH."),
        ("No Fabrication Hacks:", "Clean poly gates, well-tapped N-well/P-sub, metal-1 internal routes, metal-2 inter-block buses.")
    ]
    for h, b in lay_data:
        p = tf_l.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = NAVY
        p = tf_l.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)

    c_fp_p, tf_fpp = add_card(s10, 6.8, 1.4, 5.7, 5.4, "Floorplan of Registered CLA Chip")
    safe_add_image(s10, "07_figures/m4/floorplan_cla4_reg.png", 7.0, 1.9, width=5.3)
    p = tf_fpp.add_paragraph(); p.space_before = Pt(210)
    p.text = "Complete registered 4-bit CLA chip layout in MAGIC: 9 input DFFs (left), CLA core (center), 5 output DFFs (right). DRC = 0 errors."
    p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT
    add_slide_footer(s10, 10)

    # =========================================================================
    # SLIDE 11: Simulation Waveforms and Critical Path Measurements
    # =========================================================================
    s11 = prs.slides.add_slide(blank_layout)
    add_slide_header(s11, "Simulation Waveforms & Critical Path Analysis")
    
    c_crit_t, tf_ct = add_card(s11, 0.8, 1.4, 5.7, 5.4, "Critical Path Identification & fmax")
    crit_data = [
        ("Critical Path Vector Sequence:", "Worst-case transition occurs when propagating carry across all bits:\nA = 15 (1111), B = 0 (0000), C0: 0 -> 1.\nTriggers ripple: C0 -> C1 -> C2 -> C3 -> C4 -> S3."),
        ("Timing Analysis Across 390 Transitions:", "• Input clk-to-Q delay: tcq = 141.2 ps\n• Combinational path delay: tpd = 555.2 ps\n• Total clock-to-output: 696.4 ps\n• Output DFF setup time: tsetup = 54.8 ps\n• Minimum Clock Period: Tmin = 696.4 + 54.8 = 751.2 ps (~751 ps)"),
        ("Maximum Operating Frequency (fmax):", "• Schematic fmax: 1332 MHz (T = 751 ps)\n• Post-Layout fmax: 1017 MHz (T = 983 ps)\nExceeds the 1 GHz target in 180nm CMOS!"),
        ("Early Arrival Immunity:", "Earliest output change is 212 ps after clk, well above thold (24.5 ps). Zero hold race conditions.")
    ]
    for h, b in crit_data:
        p = tf_ct.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = BLUE_ACCENT
        p = tf_ct.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)

    c_crit_w, tf_cw = add_card(s11, 6.7, 1.4, 5.8, 5.4, "NGSPICE Transient Waveforms")
    safe_add_image(s11, "07_figures/m2/fig_M2_reg_crit.png", 6.9, 1.9, width=5.4)
    p = tf_cw.add_paragraph(); p.space_before = Pt(210)
    p.text = "Registered CLA critical path simulation at T = 751 ps (1.332 GHz) in NGSPICE. Output captures clean valid data with zero timing violations."
    p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT
    add_slide_footer(s11, 11)

    # =========================================================================
    # SLIDE 12: Topology and Transistor-Sizing Comparisons
    # =========================================================================
    s12 = prs.slides.add_slide(blank_layout)
    add_slide_header(s12, "Topology Trade-Offs & Transistor Sizing Optimization")
    
    c_opt, tf_o = add_card(s12, 0.8, 1.4, 5.7, 5.4, "Iterative Sizing Evolution")
    opt_data = [
        ("Base Sizing vs Sizing Scaling (k = 0.5):", "Scaling the base gate widths by 0.5x reduced parasitic self-loading, improving total clock-to-output delay from 813 ps down to 756 ps (57 ps speedup)."),
        ("Selective Critical-Path Parallel Copies:", "Rather than upsizing everything, parallel copies were placed ONLY along the true critical path:\n• MAJ gate: x3 parallel copies\n• c3 Inverter: x3 parallel copies\n• c1 Inverter: x2 parallel copies\n• OAI21 (c2): x2 parallel copies\n• AOI21 (~c3): x2 parallel copies\nReduced schematic clock-to-output from 805 ps -> 751 ps!"),
        ("Physical Floorplan Optimization:", "• One-row baseline floorplan: 1256 ps post-layout delay.\n• Compact folded floorplan: 983 ps post-layout delay (21.7% delay reduction due to shorter metal interconnects).")
    ]
    for h, b in opt_data:
        p = tf_o.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = NAVY
        p = tf_o.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)

    c_tbl, tf_tb = add_card(s12, 6.7, 1.4, 5.8, 5.4, "Summary Sizing Comparison Table")
    tbl_rows = [
        ("Configuration", "Transistors", "Delay (ps)", "fmax (MHz)"),
        ("Baseline (k=1.0)", "430 T", "813.0 ps", "1230 MHz"),
        ("Scaled (k=0.5)", "430 T", "756.0 ps", "1322 MHz"),
        ("Final Sized (Parallel Copies)", "632 T", "696.4 ps (tpd 555)", "1332 MHz"),
        ("Post-Layout (One-Row)", "632 T", "1256.0 ps", "796 MHz"),
        ("Post-Layout (Compact Folded)", "632 T", "983.0 ps", "1017 MHz")
    ]
    for row in tbl_rows:
        p = tf_tb.add_paragraph()
        p.text = f"{row[0]:<28} | {row[1]:<10} | {row[2]:<12} | {row[3]}"
        p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)
    p = tf_tb.add_paragraph(); p.space_before = Pt(16)
    p.text = "Key Takeaway: Selective parallel sizing along the critical path provides a 13.8% delay improvement without the massive power and area penalty of uniform upsizing."
    p.font.size = Pt(9.5); p.font.color.rgb = GREEN_ACCENT; p.font.bold = True
    add_slide_footer(s12, 12)

    # =========================================================================
    # SLIDE 13: Speed, Power, and Area Analysis
    # =========================================================================
    s13 = prs.slides.add_slide(blank_layout)
    add_slide_header(s13, "Speed, Power, Area (PPA) & Energy-Delay Product Analysis")
    
    c_ppa, tf_p = add_card(s13, 0.8, 1.4, 5.7, 5.4, "Power & Energy Metric Breakdown")
    ppa_data = [
        ("Part I — Registered 4-Bit CLA PPA Metrics:", "• Max Frequency (fmax): 1332 MHz (sch)  |  1017 MHz (post-layout)\n• Average Power (Pavg @ 1 GHz): 4.378 mW (sch)  |  6.081 mW (pex)\n• Power-Delay Product (PDP @ fmax): 3.25 pJ (sch)  |  4.55 pJ (pex)\n• Total Silicon Area: 220 um x 44 um = 9,680 um2"),
        ("Part II — 8-Bit SIMD vs Direct CLA8 Comparison:", "• Critical Path Delay: 1029.3 ps (SIMD) vs 1003.0 ps (CLA8) -> Penalty: +2.6%\n• Average Power (Mode 0): 1.372 mW vs 1.353 mW -> Penalty: +1.3%\n• Energy-Delay Product (EDP): 1450 fJ.ns vs 1361 fJ.ns -> Penalty: +6.6%\n• Mode 1 Savings: Power drops by -12.3% due to zero ripple into upper 4 bits!"),
        ("Literature Benchmark:", "Matches Li & Huang (2004) reconfigurable CLA benchmark (2.7% delay overhead).")
    ]
    for h, b in ppa_data:
        p = tf_p.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = NAVY
        p = tf_p.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)

    c_g, tf_g = add_card(s13, 6.7, 1.4, 5.8, 5.4, "Waveform & Power Plots")
    safe_add_image(s13, "07_figures/m2/fig_M2_reg_func.png", 6.9, 1.9, width=5.4)
    p = tf_g.add_paragraph(); p.space_before = Pt(210)
    p.text = "Registered CLA functional simulation at 1 GHz across 100 clock cycles. Average current: 2.43 mA -> Pavg = 4.38 mW."
    p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT
    add_slide_footer(s13, 13)

    # =========================================================================
    # SLIDE 14: Remaining Work & Final Integration Plan
    # =========================================================================
    s14 = prs.slides.add_slide(blank_layout)
    add_slide_header(s14, "Milestone Status & Roadmap to Final Evaluation")
    
    c_stat, tf_st = add_card(s14, 0.8, 1.4, 5.7, 5.4, "Mid-Evaluation Completed Deliverables")
    stat_data = [
        ("Part I (Registered 4-Bit CLA): 100% Complete", "• SPICE netlists & characterization of all 14 blocks: Done.\n• Exhaustive SPICE simulation (512 vectors, 0 errors): Done.\n• MAGIC layout, DRC=0, LVS Match: Done.\n• Post-layout parasitic extraction & 1 GHz verification: Done."),
        ("Part II (8-Bit SIMD Adder): 100% Complete", "• Carry-gating logic designed, sized, and simulated: Done.\n• Reconfigurable Mode 0 and Mode 1 verified in SPICE: Done.\n• SIMD8 physical layout, DRC=0, LVS Match: Done.\n• Overhead analysis vs baseline CLA8 quantified: Done."),
        ("Part III (Structural Verilog RTL): 100% Complete", "• Gate-level structural Verilog matching SPICE: Done.\n• Exhaustive simulation (262k vectors, 0 errors): Done.")
    ]
    for h, b in stat_data:
        p = tf_st.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = GREEN_ACCENT
        p = tf_st.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)

    c_plan, tf_pl = add_card(s14, 6.7, 1.4, 5.8, 5.4, "Action Plan to Final Submission (Due Dec 1, 2026)")
    plan_data = [
        ("17 - 22 Nov: FPGA Implementation & Lab Measurement", "• Execute Vivado batch flow on Spartan-7 XC7S50 board.\n• Verify physical bitstream on Boolean board.\n• Capture oscilloscope waveforms of critical carry transitions."),
        ("22 - 25 Nov: PVT Corner & Temperature Analysis", "• Simulate Fast-Fast (FF) and Slow-Slow (SS) process corners.\n• Characterize performance variation across 0 deg C to 85 deg C."),
        ("25 - 28 Nov: Comprehensive Final Report Authoring", "• Compile all experimental data, DRC/LVS logs, and layout plots into the final IEEE-style course report."),
        ("1 Dec 2026: Final Project Submission & Viva Preparation", "• Submit Name_RollNo.png (ChirayuDP_2025102013.png).\n• Viva preparation and live design defense (Dec 3-4, 2026).")
    ]
    for h, b in plan_data:
        p = tf_pl.add_paragraph(); p.text = h; p.font.size = Pt(10); p.font.bold = True; p.font.color.rgb = BLUE_ACCENT
        p = tf_pl.add_paragraph(); p.text = b; p.font.size = Pt(9.5); p.font.color.rgb = DARK_TEXT; p.space_after = Pt(4)
    add_slide_footer(s14, 14)

    prs.save(out_path)
    print(f"Successfully generated 14-slide presentation at {out_path}")

if __name__ == "__main__":
    out = "08_report/mid_evaluation_presentation.pptx"
    if len(sys.argv) > 1:
        out = sys.argv[1]
    build_presentation(out)
