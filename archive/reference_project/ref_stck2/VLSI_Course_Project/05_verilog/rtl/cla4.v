// 4-bit carry look-ahead adder, structural gate level. It follows the
// transistor netlist 02_spice/lib/cla.sp (STATE.md D-13, D-14) gate by gate:
// same cells (INV, NAND2, NOR2, AOI21, OAI21, AOI22, mirror carry gate MAJ),
// same blocks (pg0, pg, carry4, sum, cla4), same instance and signal names,
// same pin order (without vdd). Tallest series stack in every cell is 2.
// 05_verilog/check_netlist.py compares this file with cla.sp line by line.
//   g = a b, t = a + b, p = a xor b; gb, tb, pb, cb are their complements.
//   The carries use t in place of p: g + p c = g + t c.
`timescale 1ns/1ps

// ---------------- gate cells (one module per CMOS gate) ----------------
module inv (input wire a, output wire y);                    // y = not a
    not (y, a);
endmodule

module nand2 (input wire a, input wire b, output wire y);    // y = not(a b)
    nand (y, a, b);
endmodule

module nor2 (input wire a, input wire b, output wire y);     // y = not(a + b)
    nor (y, a, b);
endmodule

module aoi21 (input wire a, input wire b, input wire c, output wire y);   // y = not(a b + c)
    wire ab;
    and (ab, a, b);
    nor (y, ab, c);
endmodule

module oai21 (input wire a, input wire b, input wire c, output wire y);   // y = not((a + b) c)
    wire aob;
    or   (aob, a, b);
    nand (y, aob, c);
endmodule

module aoi22 (input wire a, input wire b, input wire c, input wire d, output wire y);  // y = not(a b + c d)
    wire ab, cd;
    and (ab, a, b);
    and (cd, c, d);
    nor (y, ab, cd);
endmodule

// Mirror carry gate: y = not(a b + c (a + b)) = not majority(a, b, c)
module maj (input wire a, input wire b, input wire c, output wire y);
    wire ab, aob, cab;
    and (ab, a, b);
    or  (aob, a, b);
    and (cab, c, aob);
    nor (y, ab, cab);
endmodule

// ---------------- P/G block, bits 1 to 3 ----------------
// gb = NAND2(a,b), tb = NOR2(a,b), p = AOI21(a,b,tb) = a xor b, pb = INV(p)
module pg (input wire a, input wire b,
           output wire gb, output wire tb, output wire p, output wire pb);
    nand2 Xg (a, b, gb);
    nor2  Xt (a, b, tb);
    aoi21 Xp (a, b, tb, p);
    inv   Xi (p, pb);
endmodule

// ---------------- P/G block of bit 0 (no gb: c1 comes from the mirror carry gate) ----------------
module pg0 (input wire a, input wire b,
            output wire tb, output wire p, output wire pb);
    nor2  Xt (a, b, tb);
    aoi21 Xp (a, b, tb, p);
    inv   Xi (p, pb);
endmodule

// ---------------- Carry block: two-level look-ahead with 2-bit group signals ----------------
//   c1b = not maj(a0, b0, c0)                      c1  = INV(c1b)
//   c2  = OAI21(tb1, c1b; gb1) = g1 + t1 c1        c2b = INV(c2)
//   g21 = OAI21(tb2, gb1; gb2) = g2 + t2 g1        t21 = NOR2(tb2, tb1) = t2 t1
//   g32 = OAI21(tb3, gb2; gb3) = g3 + t3 g2        t32 = NOR2(tb3, tb2) = t3 t2
//   c3b = AOI21(t21, c1; g21) = not(g21 + t21 c1)  c3  = INV(c3b)
//   c4b = AOI21(t32, c2; g32) = not(g32 + t32 c2)  c4  = INV(c4b)
module carry4 (input wire a0, input wire b0, input wire c0,
               input wire gb1, input wire gb2, input wire gb3,
               input wire tb1, input wire tb2, input wire tb3,
               output wire c0b, output wire c1b, output wire c1,
               output wire c2b, output wire c2,
               output wire c3b, output wire c3, output wire c4);
    wire g21, t21, g32, t32, c4b;
    inv   Xi0  (c0, c0b);
    maj   Xm   (a0, b0, c0, c1b);
    inv   Xi1  (c1b, c1);
    oai21 Xo2  (tb1, c1b, gb1, c2);
    inv   Xi2  (c2, c2b);
    oai21 Xg21 (tb2, gb1, gb2, g21);
    nor2  Xt21 (tb2, tb1, t21);
    oai21 Xg32 (tb3, gb2, gb3, g32);
    nor2  Xt32 (tb3, tb2, t32);
    aoi21 Xa3  (t21, c1, g21, c3b);
    inv   Xi3  (c3b, c3);
    aoi21 Xa4  (t32, c2, g32, c4b);
    inv   Xi4  (c4b, c4);
endmodule

// ---------------- Sum block of one bit: s = AOI22(pb, cb; p, c) = p xor c ----------------
module sum (input wire pb, input wire cb, input wire p, input wire c, output wire s);
    aoi22 Xx (pb, cb, p, c, s);
endmodule

// ---------------- 4-bit CLA: pg0, 3 pg, carry4, 4 sum ----------------
module cla4 (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       c0,
    output wire [3:0] s,
    output wire       c4
);
    wire tb0, p0, pb0;
    wire gb1, tb1, p1, pb1;
    wire gb2, tb2, p2, pb2;
    wire gb3, tb3, p3, pb3;
    wire c0b, c1b, c1, c2b, c2, c3b, c3;

    pg0    Xpg0 (a[0], b[0], tb0, p0, pb0);
    pg     Xpg1 (a[1], b[1], gb1, tb1, p1, pb1);
    pg     Xpg2 (a[2], b[2], gb2, tb2, p2, pb2);
    pg     Xpg3 (a[3], b[3], gb3, tb3, p3, pb3);
    carry4 Xc   (a[0], b[0], c0, gb1, gb2, gb3, tb1, tb2, tb3,
                 c0b, c1b, c1, c2b, c2, c3b, c3, c4);
    sum    Xs0  (pb0, c0b, p0, c0, s[0]);
    sum    Xs1  (pb1, c1b, p1, c1, s[1]);
    sum    Xs2  (pb2, c2b, p2, c2, s[2]);
    sum    Xs3  (pb3, c3b, p3, c3, s[3]);
endmodule
