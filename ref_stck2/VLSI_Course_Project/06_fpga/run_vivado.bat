@echo off
rem Runs the whole Vivado flow. Double-click, or run from a terminal where "vivado" is on PATH.
cd /d "%~dp0"
if not exist vivado_out mkdir vivado_out
call vivado -mode batch -source scripts\build.tcl -log vivado_out\vivado.log -journal vivado_out\vivado.jou
echo.
type vivado_out\SUMMARY.txt
pause
