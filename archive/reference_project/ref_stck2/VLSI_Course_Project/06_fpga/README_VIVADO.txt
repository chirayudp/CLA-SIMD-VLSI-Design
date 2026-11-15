Vivado run (about 10 to 20 minutes, no board needed)

1. Open a terminal in 06_fpga where "vivado" works (Start menu > "Vivado 20xx.x Tcl Shell",
   or run <Vivado install>\settings64.bat first), then:
       vivado -mode batch -source scripts/build.tcl
   On Windows you can instead double-click run_vivado.bat (same command, plus a log in vivado_out).
2. Wait for the line "DONE. Reports are in ...". Do not open the GUI on the build folder meanwhile.
3. Open vivado_out/SUMMARY.txt. For each top (cla4_top, simd8_top) you should see: behavioural
   simulation PASS, synthesis Complete, post-synthesis functional simulation PASS, implementation
   Complete, and timing MET.
4. Leave vivado_out/ where it is (the folder is connected to the chat) and write "Vivado done".
   If a line says FAILED, write that too; the message is in SUMMARY.txt.
5. Optional, for the slides: open build/cla4_top/cla4_top.xpr in the Vivado GUI, "Open Synthesized
   Design" > Schematic, and save a screenshot into vivado_out/ (same for simd8_top).
