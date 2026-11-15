* post_confirm.sp : POST-LAYOUT (extracted) 120 extra random vectors (seed 47). Clock period 1000 ps, 120 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): B21 EA1 CC0 D00 081 0A1 771 E70 BB1 670 4A0 BC1 371 6F0 DB1 781 1F1 C80 361 F80 E00 221 FD1 181 A00 6B1 551 640 4B1 381 031 2B0 810 5F0 FE0 250 A10 1C0 021 190 480 FA0 3D1 B91 420 EE0 D21 F30 BA0 E00 EE1 061 181 C20 FB1 D60 391 AB0 2D1 1B0 C81 690 E91 EA0 4F0 0D1 E81 390 5D1 FD0 8A0 CE0 C10 521 D10 E51 040 C01 FE1 3C0 2D1 351 FE0 CA1 6A1 241 A31 F21 0C0 761 930 951 7C1 0C0 B31 250 750 450 220 CB0 D90 B21 310 4A0 AD1 DE1 DF0 6A0 D31 331 D11 5D1 F30 601 A40 920 910 8B0 6B1 461
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include 04_postlayout/cla4_reg_pex.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 450p 1000p)
Va0 a0 0 PWL(0 1.8 1475p 1.8 1525p 0 3475p 0 3525p 1.8 4475p 1.8 4525p 0 6475p 0 6525p 1.8 7475p 1.8 7525p 0 8475p 0 8525p 1.8 9475p 1.8 9525p 0 11475p 0 11525p 1.8 13475p 1.8 13525p 0 14475p 0 14525p 1.8 17475p 1.8 17525p 0 18475p 0 18525p 1.8 20475p 1.8 20525p 0 22475p 0 22525p 1.8 24475p 1.8 24525p 0 26475p 0 26525p 1.8 27475p 1.8 27525p 0 29475p 0 29525p 1.8 30475p 1.8 30525p 0 33475p 0 33525p 1.8 35475p 1.8 35525p 0 37475p 0 37525p 1.8 38475p 1.8 38525p 0 39475p 0 39525p 1.8 40475p 1.8 40525p 0 41475p 0 41525p 1.8 44475p 1.8 44525p 0 46475p 0 46525p 1.8 49475p 1.8 49525p 0 52475p 0 52525p 1.8 53475p 1.8 53525p 0 54475p 0 54525p 1.8 57475p 1.8 57525p 0 59475p 0 59525p 1.8 60475p 1.8 60525p 0 67475p 0 67525p 1.8 70475p 1.8 70525p 0 73475p 0 73525p 1.8 75475p 1.8 75525p 0 78475p 0 78525p 1.8 80475p 1.8 80525p 0 81475p 0 81525p 1.8 83475p 1.8 83525p 0 87475p 0 87525p 1.8 88475p 1.8 88525p 0 89475p 0 89525p 1.8 93475p 1.8 93525p 0 94475p 0 94525p 1.8 95475p 1.8 95525p 0 96475p 0 96525p 1.8 97475p 1.8 97525p 0 100475p 0 100525p 1.8 103475p 1.8 103525p 0 105475p 0 105525p 1.8 107475p 1.8 107525p 0 108475p 0 108525p 1.8 113475p 1.8 113525p 0 115475p 0 115525p 1.8 117475p 1.8 117525p 0)
Va1 a1 0 PWL(0 1.8 2475p 1.8 2525p 0 6475p 0 6525p 1.8 10475p 1.8 10525p 0 11475p 0 11525p 1.8 14475p 1.8 14525p 0 15475p 0 15525p 1.8 16475p 1.8 16525p 0 18475p 0 18525p 1.8 23475p 1.8 23525p 0 24475p 0 24525p 1.8 26475p 1.8 26525p 0 27475p 0 27525p 1.8 28475p 1.8 28525p 0 29475p 0 29525p 1.8 30475p 1.8 30525p 0 31475p 0 31525p 1.8 32475p 1.8 32525p 0 34475p 0 34525p 1.8 37475p 1.8 37525p 0 41475p 0 41525p 1.8 44475p 1.8 44525p 0 45475p 0 45525p 1.8 46475p 1.8 46525p 0 47475p 0 47525p 1.8 51475p 1.8 51525p 0 54475p 0 54525p 1.8 55475p 1.8 55525p 0 56475p 0 56525p 1.8 59475p 1.8 59525p 0 61475p 0 61525p 1.8 64475p 1.8 64525p 0 66475p 0 66525p 1.8 68475p 1.8 68525p 0 69475p 0 69525p 1.8 70475p 1.8 70525p 0 75475p 0 75525p 1.8 76475p 1.8 76525p 0 78475p 0 78525p 1.8 83475p 1.8 83525p 0 84475p 0 84525p 1.8 88475p 1.8 88525p 0 89475p 0 89525p 1.8 90475p 1.8 90525p 0 92475p 0 92525p 1.8 93475p 1.8 93525p 0 94475p 0 94525p 1.8 97475p 1.8 97525p 0 98475p 0 98525p 1.8 99475p 1.8 99525p 0 101475p 0 101525p 1.8 103475p 1.8 103525p 0 104475p 0 104525p 1.8 105475p 1.8 105525p 0 107475p 0 107525p 1.8 108475p 1.8 108525p 0 109475p 0 109525p 1.8 110475p 1.8 110525p 0 112475p 0 112525p 1.8 115475p 1.8 115525p 0 118475p 0 118525p 1.8 119475p 1.8 119525p 0)
Va2 a2 0 PWL(0 0 1475p 0 1525p 1.8 4475p 1.8 4525p 0 6475p 0 6525p 1.8 8475p 1.8 8525p 0 9475p 0 9525p 1.8 11475p 1.8 11525p 0 13475p 0 13525p 1.8 16475p 1.8 16525p 0 17475p 0 17525p 1.8 18475p 1.8 18525p 0 19475p 0 19525p 1.8 21475p 1.8 21525p 0 22475p 0 22525p 1.8 23475p 1.8 23525p 0 25475p 0 25525p 1.8 29475p 1.8 29525p 0 33475p 0 33525p 1.8 35475p 1.8 35525p 0 40475p 0 40525p 1.8 42475p 1.8 42525p 0 44475p 0 44525p 1.8 48475p 1.8 48525p 0 49475p 0 49525p 1.8 51475p 1.8 51525p 0 53475p 0 53525p 1.8 56475p 1.8 56525p 0 60475p 0 60525p 1.8 65475p 1.8 65525p 0 66475p 0 66525p 1.8 67475p 1.8 67525p 0 68475p 0 68525p 1.8 70475p 1.8 70525p 0 71475p 0 71525p 1.8 76475p 1.8 76525p 0 77475p 0 77525p 1.8 79475p 1.8 79525p 0 82475p 0 82525p 1.8 85475p 1.8 85525p 0 87475p 0 87525p 1.8 88475p 1.8 88525p 0 89475p 0 89525p 1.8 90475p 1.8 90525p 0 92475p 0 92525p 1.8 93475p 1.8 93525p 0 96475p 0 96525p 1.8 98475p 1.8 98525p 0 99475p 0 99525p 1.8 101475p 1.8 101525p 0 103475p 0 103525p 1.8 104475p 1.8 104525p 0 105475p 0 105525p 1.8 109475p 1.8 109525p 0 110475p 0 110525p 1.8 114475p 1.8 114525p 0 118475p 0 118525p 1.8)
Va3 a3 0 PWL(0 1.8 4475p 1.8 4525p 0 7475p 0 7525p 1.8 9475p 1.8 9525p 0 11475p 0 11525p 1.8 12475p 1.8 12525p 0 14475p 0 14525p 1.8 15475p 1.8 15525p 0 17475p 0 17525p 1.8 18475p 1.8 18525p 0 19475p 0 19525p 1.8 21475p 1.8 21525p 0 22475p 0 22525p 1.8 23475p 1.8 23525p 0 24475p 0 24525p 1.8 25475p 1.8 25525p 0 32475p 0 32525p 1.8 33475p 1.8 33525p 0 34475p 0 34525p 1.8 35475p 1.8 35525p 0 36475p 0 36525p 1.8 37475p 1.8 37525p 0 41475p 0 41525p 1.8 42475p 1.8 42525p 0 43475p 0 43525p 1.8 44475p 1.8 44525p 0 45475p 0 45525p 1.8 51475p 1.8 51525p 0 53475p 0 53525p 1.8 56475p 1.8 56525p 0 57475p 0 57525p 1.8 58475p 1.8 58525p 0 60475p 0 60525p 1.8 61475p 1.8 61525p 0 62475p 0 62525p 1.8 64475p 1.8 64525p 0 66475p 0 66525p 1.8 67475p 1.8 67525p 0 69475p 0 69525p 1.8 73475p 1.8 73525p 0 74475p 0 74525p 1.8 76475p 1.8 76525p 0 77475p 0 77525p 1.8 79475p 1.8 79525p 0 82475p 0 82525p 1.8 84475p 1.8 84525p 0 86475p 0 86525p 1.8 88475p 1.8 88525p 0 90475p 0 90525p 1.8 92475p 1.8 92525p 0 94475p 0 94525p 1.8 95475p 1.8 95525p 0 99475p 0 99525p 1.8 102475p 1.8 102525p 0 104475p 0 104525p 1.8 107475p 1.8 107525p 0 108475p 0 108525p 1.8 109475p 1.8 109525p 0 110475p 0 110525p 1.8 111475p 1.8 111525p 0 112475p 0 112525p 1.8 113475p 1.8 113525p 0 114475p 0 114525p 1.8 118475p 1.8 118525p 0)
Vb0 b0 0 PWL(0 0 6475p 0 6525p 1.8 10475p 1.8 10525p 0 12475p 0 12525p 1.8 15475p 1.8 15525p 0 16475p 0 16525p 1.8 17475p 1.8 17525p 0 22475p 0 22525p 1.8 23475p 1.8 23525p 0 25475p 0 25525p 1.8 27475p 1.8 27525p 0 28475p 0 28525p 1.8 29475p 1.8 29525p 0 30475p 0 30525p 1.8 34475p 1.8 34525p 0 35475p 0 35525p 1.8 37475p 1.8 37525p 0 39475p 0 39525p 1.8 40475p 1.8 40525p 0 42475p 0 42525p 1.8 44475p 1.8 44525p 0 47475p 0 47525p 1.8 48475p 1.8 48525p 0 54475p 0 54525p 1.8 55475p 1.8 55525p 0 56475p 0 56525p 1.8 60475p 1.8 60525p 0 61475p 0 61525p 1.8 63475p 1.8 63525p 0 64475p 0 64525p 1.8 66475p 1.8 66525p 0 67475p 0 67525p 1.8 70475p 1.8 70525p 0 72475p 0 72525p 1.8 73475p 1.8 73525p 0 74475p 0 74525p 1.8 76475p 1.8 76525p 0 80475p 0 80525p 1.8 82475p 1.8 82525p 0 86475p 0 86525p 1.8 87475p 1.8 87525p 0 90475p 0 90525p 1.8 92475p 1.8 92525p 0 94475p 0 94525p 1.8 98475p 1.8 98525p 0 99475p 0 99525p 1.8 101475p 1.8 101525p 0 102475p 0 102525p 1.8 103475p 1.8 103525p 0 104475p 0 104525p 1.8 105475p 1.8 105525p 0 106475p 0 106525p 1.8 107475p 1.8 107525p 0 108475p 0 108525p 1.8 113475p 1.8 113525p 0 116475p 0 116525p 1.8 119475p 1.8 119525p 0)
Vb1 b1 0 PWL(0 1.8 2475p 1.8 2525p 0 5475p 0 5525p 1.8 11475p 1.8 11525p 0 12475p 0 12525p 1.8 15475p 1.8 15525p 0 16475p 0 16525p 1.8 17475p 1.8 17525p 0 18475p 0 18525p 1.8 19475p 1.8 19525p 0 21475p 0 21525p 1.8 22475p 1.8 22525p 0 25475p 0 25525p 1.8 26475p 1.8 26525p 0 28475p 0 28525p 1.8 29475p 1.8 29525p 0 30475p 0 30525p 1.8 32475p 1.8 32525p 0 33475p 0 33525p 1.8 35475p 1.8 35525p 0 38475p 0 38525p 1.8 39475p 1.8 39525p 0 41475p 0 41525p 1.8 42475p 1.8 42525p 0 44475p 0 44525p 1.8 49475p 1.8 49525p 0 50475p 0 50525p 1.8 52475p 1.8 52525p 0 53475p 0 53525p 1.8 56475p 1.8 56525p 0 57475p 0 57525p 1.8 58475p 1.8 58525p 0 59475p 0 59525p 1.8 60475p 1.8 60525p 0 63475p 0 63525p 1.8 65475p 1.8 65525p 0 70475p 0 70525p 1.8 72475p 1.8 72525p 0 73475p 0 73525p 1.8 74475p 1.8 74525p 0 78475p 0 78525p 1.8 79475p 1.8 79525p 0 82475p 0 82525p 1.8 85475p 1.8 85525p 0 86475p 0 86525p 1.8 88475p 1.8 88525p 0 89475p 0 89525p 1.8 91475p 1.8 91525p 0 94475p 0 94525p 1.8 95475p 1.8 95525p 0 98475p 0 98525p 1.8 100475p 1.8 100525p 0 101475p 0 101525p 1.8 102475p 1.8 102525p 0 103475p 0 103525p 1.8 104475p 1.8 104525p 0 105475p 0 105525p 1.8 110475p 1.8 110525p 0 112475p 0 112525p 1.8 113475p 1.8 113525p 0 115475p 0 115525p 1.8 116475p 1.8 116525p 0 117475p 0 117525p 1.8)
Vb2 b2 0 PWL(0 0 2475p 0 2525p 1.8 3475p 1.8 3525p 0 6475p 0 6525p 1.8 8475p 1.8 8525p 0 9475p 0 9525p 1.8 10475p 1.8 10525p 0 11475p 0 11525p 1.8 14475p 1.8 14525p 0 16475p 0 16525p 1.8 17475p 1.8 17525p 0 18475p 0 18525p 1.8 19475p 1.8 19525p 0 22475p 0 22525p 1.8 23475p 1.8 23525p 0 26475p 0 26525p 1.8 28475p 1.8 28525p 0 33475p 0 33525p 1.8 36475p 1.8 36525p 0 37475p 0 37525p 1.8 38475p 1.8 38525p 0 42475p 0 42525p 1.8 43475p 1.8 43525p 0 45475p 0 45525p 1.8 46475p 1.8 46525p 0 50475p 0 50525p 1.8 52475p 1.8 52525p 0 55475p 0 55525p 1.8 56475p 1.8 56525p 0 58475p 0 58525p 1.8 59475p 1.8 59525p 0 64475p 0 64525p 1.8 66475p 1.8 66525p 0 68475p 0 68525p 1.8 70475p 1.8 70525p 0 71475p 0 71525p 1.8 72475p 1.8 72525p 0 75475p 0 75525p 1.8 77475p 1.8 77525p 0 78475p 0 78525p 1.8 83475p 1.8 83525p 0 85475p 0 85525p 1.8 86475p 1.8 86525p 0 88475p 0 88525p 1.8 90475p 1.8 90525p 0 91475p 0 91525p 1.8 94475p 1.8 94525p 0 95475p 0 95525p 1.8 98475p 1.8 98525p 0 104475p 0 104525p 1.8 107475p 1.8 107525p 0 111475p 0 111525p 1.8 112475p 1.8 112525p 0 114475p 0 114525p 1.8 115475p 1.8 115525p 0 119475p 0 119525p 1.8)
Vb3 b3 0 PWL(0 0 1475p 0 1525p 1.8 3475p 1.8 3525p 0 4475p 0 4525p 1.8 6475p 1.8 6525p 0 8475p 0 8525p 1.8 9475p 1.8 9525p 0 10475p 0 10525p 1.8 12475p 1.8 12525p 0 13475p 0 13525p 1.8 18475p 1.8 18525p 0 19475p 0 19525p 1.8 20475p 1.8 20525p 0 22475p 0 22525p 1.8 24475p 1.8 24525p 0 25475p 0 25525p 1.8 26475p 1.8 26525p 0 28475p 0 28525p 1.8 30475p 1.8 30525p 0 31475p 0 31525p 1.8 32475p 1.8 32525p 0 33475p 0 33525p 1.8 35475p 1.8 35525p 0 37475p 0 37525p 1.8 38475p 1.8 38525p 0 39475p 0 39525p 1.8 44475p 1.8 44525p 0 45475p 0 45525p 1.8 46475p 1.8 46525p 0 48475p 0 48525p 1.8 49475p 1.8 49525p 0 50475p 0 50525p 1.8 51475p 1.8 51525p 0 52475p 0 52525p 1.8 53475p 1.8 53525p 0 54475p 0 54525p 1.8 55475p 1.8 55525p 0 56475p 0 56525p 1.8 72475p 1.8 72525p 0 78475p 0 78525p 1.8 81475p 1.8 81525p 0 82475p 0 82525p 1.8 85475p 1.8 85525p 0 88475p 0 88525p 1.8 89475p 1.8 89525p 0 92475p 0 92525p 1.8 94475p 1.8 94525p 0 99475p 0 99525p 1.8 101475p 1.8 101525p 0 103475p 0 103525p 1.8 108475p 1.8 108525p 0 111475p 0 111525p 1.8 112475p 1.8 112525p 0 117475p 0 117525p 1.8 119475p 1.8 119525p 0)
Vc0 c0 0 PWL(0 1.8 2475p 1.8 2525p 0 4475p 0 4525p 1.8 7475p 1.8 7525p 0 8475p 0 8525p 1.8 9475p 1.8 9525p 0 11475p 0 11525p 1.8 13475p 1.8 13525p 0 14475p 0 14525p 1.8 17475p 1.8 17525p 0 18475p 0 18525p 1.8 19475p 1.8 19525p 0 21475p 0 21525p 1.8 24475p 1.8 24525p 0 25475p 0 25525p 1.8 27475p 1.8 27525p 0 28475p 0 28525p 1.8 31475p 1.8 31525p 0 38475p 0 38525p 1.8 39475p 1.8 39525p 0 42475p 0 42525p 1.8 44475p 1.8 44525p 0 46475p 0 46525p 1.8 47475p 1.8 47525p 0 50475p 0 50525p 1.8 53475p 1.8 53525p 0 54475p 0 54525p 1.8 55475p 1.8 55525p 0 56475p 0 56525p 1.8 57475p 1.8 57525p 0 58475p 0 58525p 1.8 59475p 1.8 59525p 0 60475p 0 60525p 1.8 61475p 1.8 61525p 0 62475p 0 62525p 1.8 63475p 1.8 63525p 0 65475p 0 65525p 1.8 67475p 1.8 67525p 0 68475p 0 68525p 1.8 69475p 1.8 69525p 0 73475p 0 73525p 1.8 74475p 1.8 74525p 0 75475p 0 75525p 1.8 76475p 1.8 76525p 0 77475p 0 77525p 1.8 79475p 1.8 79525p 0 80475p 0 80525p 1.8 82475p 1.8 82525p 0 83475p 0 83525p 1.8 88475p 1.8 88525p 0 89475p 0 89525p 1.8 90475p 1.8 90525p 0 91475p 0 91525p 1.8 93475p 1.8 93525p 0 94475p 0 94525p 1.8 95475p 1.8 95525p 0 101475p 0 101525p 1.8 102475p 1.8 102525p 0 104475p 0 104525p 1.8 106475p 1.8 106525p 0 108475p 0 108525p 1.8 112475p 1.8 112525p 0 113475p 0 113525p 1.8 114475p 1.8 114525p 0 118475p 0 118525p 1.8)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd 0 cla4_reg_pex
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 122000p 0 2p
.meas tran v_qs0_0 find v(qs0) at=2900p
.meas tran v_qs1_0 find v(qs1) at=2900p
.meas tran v_qs2_0 find v(qs2) at=2900p
.meas tran v_qs3_0 find v(qs3) at=2900p
.meas tran v_qc4_0 find v(qc4) at=2900p
.meas tran v_qs0_1 find v(qs0) at=3900p
.meas tran v_qs1_1 find v(qs1) at=3900p
.meas tran v_qs2_1 find v(qs2) at=3900p
.meas tran v_qs3_1 find v(qs3) at=3900p
.meas tran v_qc4_1 find v(qc4) at=3900p
.meas tran v_qs0_2 find v(qs0) at=4900p
.meas tran v_qs1_2 find v(qs1) at=4900p
.meas tran v_qs2_2 find v(qs2) at=4900p
.meas tran v_qs3_2 find v(qs3) at=4900p
.meas tran v_qc4_2 find v(qc4) at=4900p
.meas tran v_qs0_3 find v(qs0) at=5900p
.meas tran v_qs1_3 find v(qs1) at=5900p
.meas tran v_qs2_3 find v(qs2) at=5900p
.meas tran v_qs3_3 find v(qs3) at=5900p
.meas tran v_qc4_3 find v(qc4) at=5900p
.meas tran v_qs0_4 find v(qs0) at=6900p
.meas tran v_qs1_4 find v(qs1) at=6900p
.meas tran v_qs2_4 find v(qs2) at=6900p
.meas tran v_qs3_4 find v(qs3) at=6900p
.meas tran v_qc4_4 find v(qc4) at=6900p
.meas tran v_qs0_5 find v(qs0) at=7900p
.meas tran v_qs1_5 find v(qs1) at=7900p
.meas tran v_qs2_5 find v(qs2) at=7900p
.meas tran v_qs3_5 find v(qs3) at=7900p
.meas tran v_qc4_5 find v(qc4) at=7900p
.meas tran v_qs0_6 find v(qs0) at=8900p
.meas tran v_qs1_6 find v(qs1) at=8900p
.meas tran v_qs2_6 find v(qs2) at=8900p
.meas tran v_qs3_6 find v(qs3) at=8900p
.meas tran v_qc4_6 find v(qc4) at=8900p
.meas tran v_qs0_7 find v(qs0) at=9900p
.meas tran v_qs1_7 find v(qs1) at=9900p
.meas tran v_qs2_7 find v(qs2) at=9900p
.meas tran v_qs3_7 find v(qs3) at=9900p
.meas tran v_qc4_7 find v(qc4) at=9900p
.meas tran v_qs0_8 find v(qs0) at=10900p
.meas tran v_qs1_8 find v(qs1) at=10900p
.meas tran v_qs2_8 find v(qs2) at=10900p
.meas tran v_qs3_8 find v(qs3) at=10900p
.meas tran v_qc4_8 find v(qc4) at=10900p
.meas tran v_qs0_9 find v(qs0) at=11900p
.meas tran v_qs1_9 find v(qs1) at=11900p
.meas tran v_qs2_9 find v(qs2) at=11900p
.meas tran v_qs3_9 find v(qs3) at=11900p
.meas tran v_qc4_9 find v(qc4) at=11900p
.meas tran v_qs0_10 find v(qs0) at=12900p
.meas tran v_qs1_10 find v(qs1) at=12900p
.meas tran v_qs2_10 find v(qs2) at=12900p
.meas tran v_qs3_10 find v(qs3) at=12900p
.meas tran v_qc4_10 find v(qc4) at=12900p
.meas tran v_qs0_11 find v(qs0) at=13900p
.meas tran v_qs1_11 find v(qs1) at=13900p
.meas tran v_qs2_11 find v(qs2) at=13900p
.meas tran v_qs3_11 find v(qs3) at=13900p
.meas tran v_qc4_11 find v(qc4) at=13900p
.meas tran v_qs0_12 find v(qs0) at=14900p
.meas tran v_qs1_12 find v(qs1) at=14900p
.meas tran v_qs2_12 find v(qs2) at=14900p
.meas tran v_qs3_12 find v(qs3) at=14900p
.meas tran v_qc4_12 find v(qc4) at=14900p
.meas tran v_qs0_13 find v(qs0) at=15900p
.meas tran v_qs1_13 find v(qs1) at=15900p
.meas tran v_qs2_13 find v(qs2) at=15900p
.meas tran v_qs3_13 find v(qs3) at=15900p
.meas tran v_qc4_13 find v(qc4) at=15900p
.meas tran v_qs0_14 find v(qs0) at=16900p
.meas tran v_qs1_14 find v(qs1) at=16900p
.meas tran v_qs2_14 find v(qs2) at=16900p
.meas tran v_qs3_14 find v(qs3) at=16900p
.meas tran v_qc4_14 find v(qc4) at=16900p
.meas tran v_qs0_15 find v(qs0) at=17900p
.meas tran v_qs1_15 find v(qs1) at=17900p
.meas tran v_qs2_15 find v(qs2) at=17900p
.meas tran v_qs3_15 find v(qs3) at=17900p
.meas tran v_qc4_15 find v(qc4) at=17900p
.meas tran v_qs0_16 find v(qs0) at=18900p
.meas tran v_qs1_16 find v(qs1) at=18900p
.meas tran v_qs2_16 find v(qs2) at=18900p
.meas tran v_qs3_16 find v(qs3) at=18900p
.meas tran v_qc4_16 find v(qc4) at=18900p
.meas tran v_qs0_17 find v(qs0) at=19900p
.meas tran v_qs1_17 find v(qs1) at=19900p
.meas tran v_qs2_17 find v(qs2) at=19900p
.meas tran v_qs3_17 find v(qs3) at=19900p
.meas tran v_qc4_17 find v(qc4) at=19900p
.meas tran v_qs0_18 find v(qs0) at=20900p
.meas tran v_qs1_18 find v(qs1) at=20900p
.meas tran v_qs2_18 find v(qs2) at=20900p
.meas tran v_qs3_18 find v(qs3) at=20900p
.meas tran v_qc4_18 find v(qc4) at=20900p
.meas tran v_qs0_19 find v(qs0) at=21900p
.meas tran v_qs1_19 find v(qs1) at=21900p
.meas tran v_qs2_19 find v(qs2) at=21900p
.meas tran v_qs3_19 find v(qs3) at=21900p
.meas tran v_qc4_19 find v(qc4) at=21900p
.meas tran v_qs0_20 find v(qs0) at=22900p
.meas tran v_qs1_20 find v(qs1) at=22900p
.meas tran v_qs2_20 find v(qs2) at=22900p
.meas tran v_qs3_20 find v(qs3) at=22900p
.meas tran v_qc4_20 find v(qc4) at=22900p
.meas tran v_qs0_21 find v(qs0) at=23900p
.meas tran v_qs1_21 find v(qs1) at=23900p
.meas tran v_qs2_21 find v(qs2) at=23900p
.meas tran v_qs3_21 find v(qs3) at=23900p
.meas tran v_qc4_21 find v(qc4) at=23900p
.meas tran v_qs0_22 find v(qs0) at=24900p
.meas tran v_qs1_22 find v(qs1) at=24900p
.meas tran v_qs2_22 find v(qs2) at=24900p
.meas tran v_qs3_22 find v(qs3) at=24900p
.meas tran v_qc4_22 find v(qc4) at=24900p
.meas tran v_qs0_23 find v(qs0) at=25900p
.meas tran v_qs1_23 find v(qs1) at=25900p
.meas tran v_qs2_23 find v(qs2) at=25900p
.meas tran v_qs3_23 find v(qs3) at=25900p
.meas tran v_qc4_23 find v(qc4) at=25900p
.meas tran v_qs0_24 find v(qs0) at=26900p
.meas tran v_qs1_24 find v(qs1) at=26900p
.meas tran v_qs2_24 find v(qs2) at=26900p
.meas tran v_qs3_24 find v(qs3) at=26900p
.meas tran v_qc4_24 find v(qc4) at=26900p
.meas tran v_qs0_25 find v(qs0) at=27900p
.meas tran v_qs1_25 find v(qs1) at=27900p
.meas tran v_qs2_25 find v(qs2) at=27900p
.meas tran v_qs3_25 find v(qs3) at=27900p
.meas tran v_qc4_25 find v(qc4) at=27900p
.meas tran v_qs0_26 find v(qs0) at=28900p
.meas tran v_qs1_26 find v(qs1) at=28900p
.meas tran v_qs2_26 find v(qs2) at=28900p
.meas tran v_qs3_26 find v(qs3) at=28900p
.meas tran v_qc4_26 find v(qc4) at=28900p
.meas tran v_qs0_27 find v(qs0) at=29900p
.meas tran v_qs1_27 find v(qs1) at=29900p
.meas tran v_qs2_27 find v(qs2) at=29900p
.meas tran v_qs3_27 find v(qs3) at=29900p
.meas tran v_qc4_27 find v(qc4) at=29900p
.meas tran v_qs0_28 find v(qs0) at=30900p
.meas tran v_qs1_28 find v(qs1) at=30900p
.meas tran v_qs2_28 find v(qs2) at=30900p
.meas tran v_qs3_28 find v(qs3) at=30900p
.meas tran v_qc4_28 find v(qc4) at=30900p
.meas tran v_qs0_29 find v(qs0) at=31900p
.meas tran v_qs1_29 find v(qs1) at=31900p
.meas tran v_qs2_29 find v(qs2) at=31900p
.meas tran v_qs3_29 find v(qs3) at=31900p
.meas tran v_qc4_29 find v(qc4) at=31900p
.meas tran v_qs0_30 find v(qs0) at=32900p
.meas tran v_qs1_30 find v(qs1) at=32900p
.meas tran v_qs2_30 find v(qs2) at=32900p
.meas tran v_qs3_30 find v(qs3) at=32900p
.meas tran v_qc4_30 find v(qc4) at=32900p
.meas tran v_qs0_31 find v(qs0) at=33900p
.meas tran v_qs1_31 find v(qs1) at=33900p
.meas tran v_qs2_31 find v(qs2) at=33900p
.meas tran v_qs3_31 find v(qs3) at=33900p
.meas tran v_qc4_31 find v(qc4) at=33900p
.meas tran v_qs0_32 find v(qs0) at=34900p
.meas tran v_qs1_32 find v(qs1) at=34900p
.meas tran v_qs2_32 find v(qs2) at=34900p
.meas tran v_qs3_32 find v(qs3) at=34900p
.meas tran v_qc4_32 find v(qc4) at=34900p
.meas tran v_qs0_33 find v(qs0) at=35900p
.meas tran v_qs1_33 find v(qs1) at=35900p
.meas tran v_qs2_33 find v(qs2) at=35900p
.meas tran v_qs3_33 find v(qs3) at=35900p
.meas tran v_qc4_33 find v(qc4) at=35900p
.meas tran v_qs0_34 find v(qs0) at=36900p
.meas tran v_qs1_34 find v(qs1) at=36900p
.meas tran v_qs2_34 find v(qs2) at=36900p
.meas tran v_qs3_34 find v(qs3) at=36900p
.meas tran v_qc4_34 find v(qc4) at=36900p
.meas tran v_qs0_35 find v(qs0) at=37900p
.meas tran v_qs1_35 find v(qs1) at=37900p
.meas tran v_qs2_35 find v(qs2) at=37900p
.meas tran v_qs3_35 find v(qs3) at=37900p
.meas tran v_qc4_35 find v(qc4) at=37900p
.meas tran v_qs0_36 find v(qs0) at=38900p
.meas tran v_qs1_36 find v(qs1) at=38900p
.meas tran v_qs2_36 find v(qs2) at=38900p
.meas tran v_qs3_36 find v(qs3) at=38900p
.meas tran v_qc4_36 find v(qc4) at=38900p
.meas tran v_qs0_37 find v(qs0) at=39900p
.meas tran v_qs1_37 find v(qs1) at=39900p
.meas tran v_qs2_37 find v(qs2) at=39900p
.meas tran v_qs3_37 find v(qs3) at=39900p
.meas tran v_qc4_37 find v(qc4) at=39900p
.meas tran v_qs0_38 find v(qs0) at=40900p
.meas tran v_qs1_38 find v(qs1) at=40900p
.meas tran v_qs2_38 find v(qs2) at=40900p
.meas tran v_qs3_38 find v(qs3) at=40900p
.meas tran v_qc4_38 find v(qc4) at=40900p
.meas tran v_qs0_39 find v(qs0) at=41900p
.meas tran v_qs1_39 find v(qs1) at=41900p
.meas tran v_qs2_39 find v(qs2) at=41900p
.meas tran v_qs3_39 find v(qs3) at=41900p
.meas tran v_qc4_39 find v(qc4) at=41900p
.meas tran v_qs0_40 find v(qs0) at=42900p
.meas tran v_qs1_40 find v(qs1) at=42900p
.meas tran v_qs2_40 find v(qs2) at=42900p
.meas tran v_qs3_40 find v(qs3) at=42900p
.meas tran v_qc4_40 find v(qc4) at=42900p
.meas tran v_qs0_41 find v(qs0) at=43900p
.meas tran v_qs1_41 find v(qs1) at=43900p
.meas tran v_qs2_41 find v(qs2) at=43900p
.meas tran v_qs3_41 find v(qs3) at=43900p
.meas tran v_qc4_41 find v(qc4) at=43900p
.meas tran v_qs0_42 find v(qs0) at=44900p
.meas tran v_qs1_42 find v(qs1) at=44900p
.meas tran v_qs2_42 find v(qs2) at=44900p
.meas tran v_qs3_42 find v(qs3) at=44900p
.meas tran v_qc4_42 find v(qc4) at=44900p
.meas tran v_qs0_43 find v(qs0) at=45900p
.meas tran v_qs1_43 find v(qs1) at=45900p
.meas tran v_qs2_43 find v(qs2) at=45900p
.meas tran v_qs3_43 find v(qs3) at=45900p
.meas tran v_qc4_43 find v(qc4) at=45900p
.meas tran v_qs0_44 find v(qs0) at=46900p
.meas tran v_qs1_44 find v(qs1) at=46900p
.meas tran v_qs2_44 find v(qs2) at=46900p
.meas tran v_qs3_44 find v(qs3) at=46900p
.meas tran v_qc4_44 find v(qc4) at=46900p
.meas tran v_qs0_45 find v(qs0) at=47900p
.meas tran v_qs1_45 find v(qs1) at=47900p
.meas tran v_qs2_45 find v(qs2) at=47900p
.meas tran v_qs3_45 find v(qs3) at=47900p
.meas tran v_qc4_45 find v(qc4) at=47900p
.meas tran v_qs0_46 find v(qs0) at=48900p
.meas tran v_qs1_46 find v(qs1) at=48900p
.meas tran v_qs2_46 find v(qs2) at=48900p
.meas tran v_qs3_46 find v(qs3) at=48900p
.meas tran v_qc4_46 find v(qc4) at=48900p
.meas tran v_qs0_47 find v(qs0) at=49900p
.meas tran v_qs1_47 find v(qs1) at=49900p
.meas tran v_qs2_47 find v(qs2) at=49900p
.meas tran v_qs3_47 find v(qs3) at=49900p
.meas tran v_qc4_47 find v(qc4) at=49900p
.meas tran v_qs0_48 find v(qs0) at=50900p
.meas tran v_qs1_48 find v(qs1) at=50900p
.meas tran v_qs2_48 find v(qs2) at=50900p
.meas tran v_qs3_48 find v(qs3) at=50900p
.meas tran v_qc4_48 find v(qc4) at=50900p
.meas tran v_qs0_49 find v(qs0) at=51900p
.meas tran v_qs1_49 find v(qs1) at=51900p
.meas tran v_qs2_49 find v(qs2) at=51900p
.meas tran v_qs3_49 find v(qs3) at=51900p
.meas tran v_qc4_49 find v(qc4) at=51900p
.meas tran v_qs0_50 find v(qs0) at=52900p
.meas tran v_qs1_50 find v(qs1) at=52900p
.meas tran v_qs2_50 find v(qs2) at=52900p
.meas tran v_qs3_50 find v(qs3) at=52900p
.meas tran v_qc4_50 find v(qc4) at=52900p
.meas tran v_qs0_51 find v(qs0) at=53900p
.meas tran v_qs1_51 find v(qs1) at=53900p
.meas tran v_qs2_51 find v(qs2) at=53900p
.meas tran v_qs3_51 find v(qs3) at=53900p
.meas tran v_qc4_51 find v(qc4) at=53900p
.meas tran v_qs0_52 find v(qs0) at=54900p
.meas tran v_qs1_52 find v(qs1) at=54900p
.meas tran v_qs2_52 find v(qs2) at=54900p
.meas tran v_qs3_52 find v(qs3) at=54900p
.meas tran v_qc4_52 find v(qc4) at=54900p
.meas tran v_qs0_53 find v(qs0) at=55900p
.meas tran v_qs1_53 find v(qs1) at=55900p
.meas tran v_qs2_53 find v(qs2) at=55900p
.meas tran v_qs3_53 find v(qs3) at=55900p
.meas tran v_qc4_53 find v(qc4) at=55900p
.meas tran v_qs0_54 find v(qs0) at=56900p
.meas tran v_qs1_54 find v(qs1) at=56900p
.meas tran v_qs2_54 find v(qs2) at=56900p
.meas tran v_qs3_54 find v(qs3) at=56900p
.meas tran v_qc4_54 find v(qc4) at=56900p
.meas tran v_qs0_55 find v(qs0) at=57900p
.meas tran v_qs1_55 find v(qs1) at=57900p
.meas tran v_qs2_55 find v(qs2) at=57900p
.meas tran v_qs3_55 find v(qs3) at=57900p
.meas tran v_qc4_55 find v(qc4) at=57900p
.meas tran v_qs0_56 find v(qs0) at=58900p
.meas tran v_qs1_56 find v(qs1) at=58900p
.meas tran v_qs2_56 find v(qs2) at=58900p
.meas tran v_qs3_56 find v(qs3) at=58900p
.meas tran v_qc4_56 find v(qc4) at=58900p
.meas tran v_qs0_57 find v(qs0) at=59900p
.meas tran v_qs1_57 find v(qs1) at=59900p
.meas tran v_qs2_57 find v(qs2) at=59900p
.meas tran v_qs3_57 find v(qs3) at=59900p
.meas tran v_qc4_57 find v(qc4) at=59900p
.meas tran v_qs0_58 find v(qs0) at=60900p
.meas tran v_qs1_58 find v(qs1) at=60900p
.meas tran v_qs2_58 find v(qs2) at=60900p
.meas tran v_qs3_58 find v(qs3) at=60900p
.meas tran v_qc4_58 find v(qc4) at=60900p
.meas tran v_qs0_59 find v(qs0) at=61900p
.meas tran v_qs1_59 find v(qs1) at=61900p
.meas tran v_qs2_59 find v(qs2) at=61900p
.meas tran v_qs3_59 find v(qs3) at=61900p
.meas tran v_qc4_59 find v(qc4) at=61900p
.meas tran v_qs0_60 find v(qs0) at=62900p
.meas tran v_qs1_60 find v(qs1) at=62900p
.meas tran v_qs2_60 find v(qs2) at=62900p
.meas tran v_qs3_60 find v(qs3) at=62900p
.meas tran v_qc4_60 find v(qc4) at=62900p
.meas tran v_qs0_61 find v(qs0) at=63900p
.meas tran v_qs1_61 find v(qs1) at=63900p
.meas tran v_qs2_61 find v(qs2) at=63900p
.meas tran v_qs3_61 find v(qs3) at=63900p
.meas tran v_qc4_61 find v(qc4) at=63900p
.meas tran v_qs0_62 find v(qs0) at=64900p
.meas tran v_qs1_62 find v(qs1) at=64900p
.meas tran v_qs2_62 find v(qs2) at=64900p
.meas tran v_qs3_62 find v(qs3) at=64900p
.meas tran v_qc4_62 find v(qc4) at=64900p
.meas tran v_qs0_63 find v(qs0) at=65900p
.meas tran v_qs1_63 find v(qs1) at=65900p
.meas tran v_qs2_63 find v(qs2) at=65900p
.meas tran v_qs3_63 find v(qs3) at=65900p
.meas tran v_qc4_63 find v(qc4) at=65900p
.meas tran v_qs0_64 find v(qs0) at=66900p
.meas tran v_qs1_64 find v(qs1) at=66900p
.meas tran v_qs2_64 find v(qs2) at=66900p
.meas tran v_qs3_64 find v(qs3) at=66900p
.meas tran v_qc4_64 find v(qc4) at=66900p
.meas tran v_qs0_65 find v(qs0) at=67900p
.meas tran v_qs1_65 find v(qs1) at=67900p
.meas tran v_qs2_65 find v(qs2) at=67900p
.meas tran v_qs3_65 find v(qs3) at=67900p
.meas tran v_qc4_65 find v(qc4) at=67900p
.meas tran v_qs0_66 find v(qs0) at=68900p
.meas tran v_qs1_66 find v(qs1) at=68900p
.meas tran v_qs2_66 find v(qs2) at=68900p
.meas tran v_qs3_66 find v(qs3) at=68900p
.meas tran v_qc4_66 find v(qc4) at=68900p
.meas tran v_qs0_67 find v(qs0) at=69900p
.meas tran v_qs1_67 find v(qs1) at=69900p
.meas tran v_qs2_67 find v(qs2) at=69900p
.meas tran v_qs3_67 find v(qs3) at=69900p
.meas tran v_qc4_67 find v(qc4) at=69900p
.meas tran v_qs0_68 find v(qs0) at=70900p
.meas tran v_qs1_68 find v(qs1) at=70900p
.meas tran v_qs2_68 find v(qs2) at=70900p
.meas tran v_qs3_68 find v(qs3) at=70900p
.meas tran v_qc4_68 find v(qc4) at=70900p
.meas tran v_qs0_69 find v(qs0) at=71900p
.meas tran v_qs1_69 find v(qs1) at=71900p
.meas tran v_qs2_69 find v(qs2) at=71900p
.meas tran v_qs3_69 find v(qs3) at=71900p
.meas tran v_qc4_69 find v(qc4) at=71900p
.meas tran v_qs0_70 find v(qs0) at=72900p
.meas tran v_qs1_70 find v(qs1) at=72900p
.meas tran v_qs2_70 find v(qs2) at=72900p
.meas tran v_qs3_70 find v(qs3) at=72900p
.meas tran v_qc4_70 find v(qc4) at=72900p
.meas tran v_qs0_71 find v(qs0) at=73900p
.meas tran v_qs1_71 find v(qs1) at=73900p
.meas tran v_qs2_71 find v(qs2) at=73900p
.meas tran v_qs3_71 find v(qs3) at=73900p
.meas tran v_qc4_71 find v(qc4) at=73900p
.meas tran v_qs0_72 find v(qs0) at=74900p
.meas tran v_qs1_72 find v(qs1) at=74900p
.meas tran v_qs2_72 find v(qs2) at=74900p
.meas tran v_qs3_72 find v(qs3) at=74900p
.meas tran v_qc4_72 find v(qc4) at=74900p
.meas tran v_qs0_73 find v(qs0) at=75900p
.meas tran v_qs1_73 find v(qs1) at=75900p
.meas tran v_qs2_73 find v(qs2) at=75900p
.meas tran v_qs3_73 find v(qs3) at=75900p
.meas tran v_qc4_73 find v(qc4) at=75900p
.meas tran v_qs0_74 find v(qs0) at=76900p
.meas tran v_qs1_74 find v(qs1) at=76900p
.meas tran v_qs2_74 find v(qs2) at=76900p
.meas tran v_qs3_74 find v(qs3) at=76900p
.meas tran v_qc4_74 find v(qc4) at=76900p
.meas tran v_qs0_75 find v(qs0) at=77900p
.meas tran v_qs1_75 find v(qs1) at=77900p
.meas tran v_qs2_75 find v(qs2) at=77900p
.meas tran v_qs3_75 find v(qs3) at=77900p
.meas tran v_qc4_75 find v(qc4) at=77900p
.meas tran v_qs0_76 find v(qs0) at=78900p
.meas tran v_qs1_76 find v(qs1) at=78900p
.meas tran v_qs2_76 find v(qs2) at=78900p
.meas tran v_qs3_76 find v(qs3) at=78900p
.meas tran v_qc4_76 find v(qc4) at=78900p
.meas tran v_qs0_77 find v(qs0) at=79900p
.meas tran v_qs1_77 find v(qs1) at=79900p
.meas tran v_qs2_77 find v(qs2) at=79900p
.meas tran v_qs3_77 find v(qs3) at=79900p
.meas tran v_qc4_77 find v(qc4) at=79900p
.meas tran v_qs0_78 find v(qs0) at=80900p
.meas tran v_qs1_78 find v(qs1) at=80900p
.meas tran v_qs2_78 find v(qs2) at=80900p
.meas tran v_qs3_78 find v(qs3) at=80900p
.meas tran v_qc4_78 find v(qc4) at=80900p
.meas tran v_qs0_79 find v(qs0) at=81900p
.meas tran v_qs1_79 find v(qs1) at=81900p
.meas tran v_qs2_79 find v(qs2) at=81900p
.meas tran v_qs3_79 find v(qs3) at=81900p
.meas tran v_qc4_79 find v(qc4) at=81900p
.meas tran v_qs0_80 find v(qs0) at=82900p
.meas tran v_qs1_80 find v(qs1) at=82900p
.meas tran v_qs2_80 find v(qs2) at=82900p
.meas tran v_qs3_80 find v(qs3) at=82900p
.meas tran v_qc4_80 find v(qc4) at=82900p
.meas tran v_qs0_81 find v(qs0) at=83900p
.meas tran v_qs1_81 find v(qs1) at=83900p
.meas tran v_qs2_81 find v(qs2) at=83900p
.meas tran v_qs3_81 find v(qs3) at=83900p
.meas tran v_qc4_81 find v(qc4) at=83900p
.meas tran v_qs0_82 find v(qs0) at=84900p
.meas tran v_qs1_82 find v(qs1) at=84900p
.meas tran v_qs2_82 find v(qs2) at=84900p
.meas tran v_qs3_82 find v(qs3) at=84900p
.meas tran v_qc4_82 find v(qc4) at=84900p
.meas tran v_qs0_83 find v(qs0) at=85900p
.meas tran v_qs1_83 find v(qs1) at=85900p
.meas tran v_qs2_83 find v(qs2) at=85900p
.meas tran v_qs3_83 find v(qs3) at=85900p
.meas tran v_qc4_83 find v(qc4) at=85900p
.meas tran v_qs0_84 find v(qs0) at=86900p
.meas tran v_qs1_84 find v(qs1) at=86900p
.meas tran v_qs2_84 find v(qs2) at=86900p
.meas tran v_qs3_84 find v(qs3) at=86900p
.meas tran v_qc4_84 find v(qc4) at=86900p
.meas tran v_qs0_85 find v(qs0) at=87900p
.meas tran v_qs1_85 find v(qs1) at=87900p
.meas tran v_qs2_85 find v(qs2) at=87900p
.meas tran v_qs3_85 find v(qs3) at=87900p
.meas tran v_qc4_85 find v(qc4) at=87900p
.meas tran v_qs0_86 find v(qs0) at=88900p
.meas tran v_qs1_86 find v(qs1) at=88900p
.meas tran v_qs2_86 find v(qs2) at=88900p
.meas tran v_qs3_86 find v(qs3) at=88900p
.meas tran v_qc4_86 find v(qc4) at=88900p
.meas tran v_qs0_87 find v(qs0) at=89900p
.meas tran v_qs1_87 find v(qs1) at=89900p
.meas tran v_qs2_87 find v(qs2) at=89900p
.meas tran v_qs3_87 find v(qs3) at=89900p
.meas tran v_qc4_87 find v(qc4) at=89900p
.meas tran v_qs0_88 find v(qs0) at=90900p
.meas tran v_qs1_88 find v(qs1) at=90900p
.meas tran v_qs2_88 find v(qs2) at=90900p
.meas tran v_qs3_88 find v(qs3) at=90900p
.meas tran v_qc4_88 find v(qc4) at=90900p
.meas tran v_qs0_89 find v(qs0) at=91900p
.meas tran v_qs1_89 find v(qs1) at=91900p
.meas tran v_qs2_89 find v(qs2) at=91900p
.meas tran v_qs3_89 find v(qs3) at=91900p
.meas tran v_qc4_89 find v(qc4) at=91900p
.meas tran v_qs0_90 find v(qs0) at=92900p
.meas tran v_qs1_90 find v(qs1) at=92900p
.meas tran v_qs2_90 find v(qs2) at=92900p
.meas tran v_qs3_90 find v(qs3) at=92900p
.meas tran v_qc4_90 find v(qc4) at=92900p
.meas tran v_qs0_91 find v(qs0) at=93900p
.meas tran v_qs1_91 find v(qs1) at=93900p
.meas tran v_qs2_91 find v(qs2) at=93900p
.meas tran v_qs3_91 find v(qs3) at=93900p
.meas tran v_qc4_91 find v(qc4) at=93900p
.meas tran v_qs0_92 find v(qs0) at=94900p
.meas tran v_qs1_92 find v(qs1) at=94900p
.meas tran v_qs2_92 find v(qs2) at=94900p
.meas tran v_qs3_92 find v(qs3) at=94900p
.meas tran v_qc4_92 find v(qc4) at=94900p
.meas tran v_qs0_93 find v(qs0) at=95900p
.meas tran v_qs1_93 find v(qs1) at=95900p
.meas tran v_qs2_93 find v(qs2) at=95900p
.meas tran v_qs3_93 find v(qs3) at=95900p
.meas tran v_qc4_93 find v(qc4) at=95900p
.meas tran v_qs0_94 find v(qs0) at=96900p
.meas tran v_qs1_94 find v(qs1) at=96900p
.meas tran v_qs2_94 find v(qs2) at=96900p
.meas tran v_qs3_94 find v(qs3) at=96900p
.meas tran v_qc4_94 find v(qc4) at=96900p
.meas tran v_qs0_95 find v(qs0) at=97900p
.meas tran v_qs1_95 find v(qs1) at=97900p
.meas tran v_qs2_95 find v(qs2) at=97900p
.meas tran v_qs3_95 find v(qs3) at=97900p
.meas tran v_qc4_95 find v(qc4) at=97900p
.meas tran v_qs0_96 find v(qs0) at=98900p
.meas tran v_qs1_96 find v(qs1) at=98900p
.meas tran v_qs2_96 find v(qs2) at=98900p
.meas tran v_qs3_96 find v(qs3) at=98900p
.meas tran v_qc4_96 find v(qc4) at=98900p
.meas tran v_qs0_97 find v(qs0) at=99900p
.meas tran v_qs1_97 find v(qs1) at=99900p
.meas tran v_qs2_97 find v(qs2) at=99900p
.meas tran v_qs3_97 find v(qs3) at=99900p
.meas tran v_qc4_97 find v(qc4) at=99900p
.meas tran v_qs0_98 find v(qs0) at=100900p
.meas tran v_qs1_98 find v(qs1) at=100900p
.meas tran v_qs2_98 find v(qs2) at=100900p
.meas tran v_qs3_98 find v(qs3) at=100900p
.meas tran v_qc4_98 find v(qc4) at=100900p
.meas tran v_qs0_99 find v(qs0) at=101900p
.meas tran v_qs1_99 find v(qs1) at=101900p
.meas tran v_qs2_99 find v(qs2) at=101900p
.meas tran v_qs3_99 find v(qs3) at=101900p
.meas tran v_qc4_99 find v(qc4) at=101900p
.meas tran v_qs0_100 find v(qs0) at=102900p
.meas tran v_qs1_100 find v(qs1) at=102900p
.meas tran v_qs2_100 find v(qs2) at=102900p
.meas tran v_qs3_100 find v(qs3) at=102900p
.meas tran v_qc4_100 find v(qc4) at=102900p
.meas tran v_qs0_101 find v(qs0) at=103900p
.meas tran v_qs1_101 find v(qs1) at=103900p
.meas tran v_qs2_101 find v(qs2) at=103900p
.meas tran v_qs3_101 find v(qs3) at=103900p
.meas tran v_qc4_101 find v(qc4) at=103900p
.meas tran v_qs0_102 find v(qs0) at=104900p
.meas tran v_qs1_102 find v(qs1) at=104900p
.meas tran v_qs2_102 find v(qs2) at=104900p
.meas tran v_qs3_102 find v(qs3) at=104900p
.meas tran v_qc4_102 find v(qc4) at=104900p
.meas tran v_qs0_103 find v(qs0) at=105900p
.meas tran v_qs1_103 find v(qs1) at=105900p
.meas tran v_qs2_103 find v(qs2) at=105900p
.meas tran v_qs3_103 find v(qs3) at=105900p
.meas tran v_qc4_103 find v(qc4) at=105900p
.meas tran v_qs0_104 find v(qs0) at=106900p
.meas tran v_qs1_104 find v(qs1) at=106900p
.meas tran v_qs2_104 find v(qs2) at=106900p
.meas tran v_qs3_104 find v(qs3) at=106900p
.meas tran v_qc4_104 find v(qc4) at=106900p
.meas tran v_qs0_105 find v(qs0) at=107900p
.meas tran v_qs1_105 find v(qs1) at=107900p
.meas tran v_qs2_105 find v(qs2) at=107900p
.meas tran v_qs3_105 find v(qs3) at=107900p
.meas tran v_qc4_105 find v(qc4) at=107900p
.meas tran v_qs0_106 find v(qs0) at=108900p
.meas tran v_qs1_106 find v(qs1) at=108900p
.meas tran v_qs2_106 find v(qs2) at=108900p
.meas tran v_qs3_106 find v(qs3) at=108900p
.meas tran v_qc4_106 find v(qc4) at=108900p
.meas tran v_qs0_107 find v(qs0) at=109900p
.meas tran v_qs1_107 find v(qs1) at=109900p
.meas tran v_qs2_107 find v(qs2) at=109900p
.meas tran v_qs3_107 find v(qs3) at=109900p
.meas tran v_qc4_107 find v(qc4) at=109900p
.meas tran v_qs0_108 find v(qs0) at=110900p
.meas tran v_qs1_108 find v(qs1) at=110900p
.meas tran v_qs2_108 find v(qs2) at=110900p
.meas tran v_qs3_108 find v(qs3) at=110900p
.meas tran v_qc4_108 find v(qc4) at=110900p
.meas tran v_qs0_109 find v(qs0) at=111900p
.meas tran v_qs1_109 find v(qs1) at=111900p
.meas tran v_qs2_109 find v(qs2) at=111900p
.meas tran v_qs3_109 find v(qs3) at=111900p
.meas tran v_qc4_109 find v(qc4) at=111900p
.meas tran v_qs0_110 find v(qs0) at=112900p
.meas tran v_qs1_110 find v(qs1) at=112900p
.meas tran v_qs2_110 find v(qs2) at=112900p
.meas tran v_qs3_110 find v(qs3) at=112900p
.meas tran v_qc4_110 find v(qc4) at=112900p
.meas tran v_qs0_111 find v(qs0) at=113900p
.meas tran v_qs1_111 find v(qs1) at=113900p
.meas tran v_qs2_111 find v(qs2) at=113900p
.meas tran v_qs3_111 find v(qs3) at=113900p
.meas tran v_qc4_111 find v(qc4) at=113900p
.meas tran v_qs0_112 find v(qs0) at=114900p
.meas tran v_qs1_112 find v(qs1) at=114900p
.meas tran v_qs2_112 find v(qs2) at=114900p
.meas tran v_qs3_112 find v(qs3) at=114900p
.meas tran v_qc4_112 find v(qc4) at=114900p
.meas tran v_qs0_113 find v(qs0) at=115900p
.meas tran v_qs1_113 find v(qs1) at=115900p
.meas tran v_qs2_113 find v(qs2) at=115900p
.meas tran v_qs3_113 find v(qs3) at=115900p
.meas tran v_qc4_113 find v(qc4) at=115900p
.meas tran v_qs0_114 find v(qs0) at=116900p
.meas tran v_qs1_114 find v(qs1) at=116900p
.meas tran v_qs2_114 find v(qs2) at=116900p
.meas tran v_qs3_114 find v(qs3) at=116900p
.meas tran v_qc4_114 find v(qc4) at=116900p
.meas tran v_qs0_115 find v(qs0) at=117900p
.meas tran v_qs1_115 find v(qs1) at=117900p
.meas tran v_qs2_115 find v(qs2) at=117900p
.meas tran v_qs3_115 find v(qs3) at=117900p
.meas tran v_qc4_115 find v(qc4) at=117900p
.meas tran v_qs0_116 find v(qs0) at=118900p
.meas tran v_qs1_116 find v(qs1) at=118900p
.meas tran v_qs2_116 find v(qs2) at=118900p
.meas tran v_qs3_116 find v(qs3) at=118900p
.meas tran v_qc4_116 find v(qc4) at=118900p
.meas tran v_qs0_117 find v(qs0) at=119900p
.meas tran v_qs1_117 find v(qs1) at=119900p
.meas tran v_qs2_117 find v(qs2) at=119900p
.meas tran v_qs3_117 find v(qs3) at=119900p
.meas tran v_qc4_117 find v(qc4) at=119900p
.meas tran v_qs0_118 find v(qs0) at=120900p
.meas tran v_qs1_118 find v(qs1) at=120900p
.meas tran v_qs2_118 find v(qs2) at=120900p
.meas tran v_qs3_118 find v(qs3) at=120900p
.meas tran v_qc4_118 find v(qc4) at=120900p
.meas tran v_qs0_119 find v(qs0) at=121900p
.meas tran v_qs1_119 find v(qs1) at=121900p
.meas tran v_qs2_119 find v(qs2) at=121900p
.meas tran v_qs3_119 find v(qs3) at=121900p
.meas tran v_qc4_119 find v(qc4) at=121900p
.meas tran tq_ar0_1 when v(xdut.ar0)=0.9 cross=1 from=2000p to=3100p
.meas tran tq_ar2_1 when v(xdut.ar2)=0.9 cross=1 from=2000p to=3100p
.meas tran tq_br3_1 when v(xdut.br3)=0.9 cross=1 from=2000p to=3100p
.meas tran tl_s0_1 when v(xdut.s0)=0.9 cross=last from=2000p to=3100p
.meas tran tf_s0_1 when v(xdut.s0)=0.9 cross=1 from=2000p to=3100p
.meas tran tl_s1_1 when v(xdut.s1)=0.9 cross=last from=2000p to=3100p
.meas tran tf_s1_1 when v(xdut.s1)=0.9 cross=1 from=2000p to=3100p
.meas tran tl_s2_1 when v(xdut.s2)=0.9 cross=last from=2000p to=3100p
.meas tran tf_s2_1 when v(xdut.s2)=0.9 cross=1 from=2000p to=3100p
.meas tran tl_s3_1 when v(xdut.s3)=0.9 cross=last from=2000p to=3100p
.meas tran tf_s3_1 when v(xdut.s3)=0.9 cross=1 from=2000p to=3100p
.meas tran tl_c4_1 when v(xdut.c4)=0.9 cross=last from=2000p to=3100p
.meas tran tf_c4_1 when v(xdut.c4)=0.9 cross=1 from=2000p to=3100p
.meas tran tq_ar1_2 when v(xdut.ar1)=0.9 cross=1 from=3000p to=4100p
.meas tran tq_br1_2 when v(xdut.br1)=0.9 cross=1 from=3000p to=4100p
.meas tran tq_br2_2 when v(xdut.br2)=0.9 cross=1 from=3000p to=4100p
.meas tran tq_cr_2 when v(xdut.cr)=0.9 cross=1 from=3000p to=4100p
.meas tran tl_s0_2 when v(xdut.s0)=0.9 cross=last from=3000p to=4100p
.meas tran tf_s0_2 when v(xdut.s0)=0.9 cross=1 from=3000p to=4100p
.meas tran tl_s1_2 when v(xdut.s1)=0.9 cross=last from=3000p to=4100p
.meas tran tf_s1_2 when v(xdut.s1)=0.9 cross=1 from=3000p to=4100p
.meas tran tl_s2_2 when v(xdut.s2)=0.9 cross=last from=3000p to=4100p
.meas tran tf_s2_2 when v(xdut.s2)=0.9 cross=1 from=3000p to=4100p
.meas tran tl_s3_2 when v(xdut.s3)=0.9 cross=last from=3000p to=4100p
.meas tran tf_s3_2 when v(xdut.s3)=0.9 cross=1 from=3000p to=4100p
.meas tran tl_c4_2 when v(xdut.c4)=0.9 cross=last from=3000p to=4100p
.meas tran tf_c4_2 when v(xdut.c4)=0.9 cross=1 from=3000p to=4100p
.meas tran tq_ar0_3 when v(xdut.ar0)=0.9 cross=1 from=4000p to=5100p
.meas tran tq_br2_3 when v(xdut.br2)=0.9 cross=1 from=4000p to=5100p
.meas tran tq_br3_3 when v(xdut.br3)=0.9 cross=1 from=4000p to=5100p
.meas tran tl_s0_3 when v(xdut.s0)=0.9 cross=last from=4000p to=5100p
.meas tran tf_s0_3 when v(xdut.s0)=0.9 cross=1 from=4000p to=5100p
.meas tran tl_s1_3 when v(xdut.s1)=0.9 cross=last from=4000p to=5100p
.meas tran tf_s1_3 when v(xdut.s1)=0.9 cross=1 from=4000p to=5100p
.meas tran tl_s2_3 when v(xdut.s2)=0.9 cross=last from=4000p to=5100p
.meas tran tf_s2_3 when v(xdut.s2)=0.9 cross=1 from=4000p to=5100p
.meas tran tl_s3_3 when v(xdut.s3)=0.9 cross=last from=4000p to=5100p
.meas tran tf_s3_3 when v(xdut.s3)=0.9 cross=1 from=4000p to=5100p
.meas tran tl_c4_3 when v(xdut.c4)=0.9 cross=last from=4000p to=5100p
.meas tran tf_c4_3 when v(xdut.c4)=0.9 cross=1 from=4000p to=5100p
.meas tran tq_ar0_4 when v(xdut.ar0)=0.9 cross=1 from=5000p to=6100p
.meas tran tq_ar2_4 when v(xdut.ar2)=0.9 cross=1 from=5000p to=6100p
.meas tran tq_ar3_4 when v(xdut.ar3)=0.9 cross=1 from=5000p to=6100p
.meas tran tq_br3_4 when v(xdut.br3)=0.9 cross=1 from=5000p to=6100p
.meas tran tq_cr_4 when v(xdut.cr)=0.9 cross=1 from=5000p to=6100p
.meas tran tl_s0_4 when v(xdut.s0)=0.9 cross=last from=5000p to=6100p
.meas tran tf_s0_4 when v(xdut.s0)=0.9 cross=1 from=5000p to=6100p
.meas tran tl_s1_4 when v(xdut.s1)=0.9 cross=last from=5000p to=6100p
.meas tran tf_s1_4 when v(xdut.s1)=0.9 cross=1 from=5000p to=6100p
.meas tran tl_s2_4 when v(xdut.s2)=0.9 cross=last from=5000p to=6100p
.meas tran tf_s2_4 when v(xdut.s2)=0.9 cross=1 from=5000p to=6100p
.meas tran tl_s3_4 when v(xdut.s3)=0.9 cross=last from=5000p to=6100p
.meas tran tf_s3_4 when v(xdut.s3)=0.9 cross=1 from=5000p to=6100p
.meas tran tl_c4_4 when v(xdut.c4)=0.9 cross=last from=5000p to=6100p
.meas tran tf_c4_4 when v(xdut.c4)=0.9 cross=1 from=5000p to=6100p
.meas tran tq_br1_5 when v(xdut.br1)=0.9 cross=1 from=6000p to=7100p
.meas tran tl_s0_5 when v(xdut.s0)=0.9 cross=last from=6000p to=7100p
.meas tran tf_s0_5 when v(xdut.s0)=0.9 cross=1 from=6000p to=7100p
.meas tran tl_s1_5 when v(xdut.s1)=0.9 cross=last from=6000p to=7100p
.meas tran tf_s1_5 when v(xdut.s1)=0.9 cross=1 from=6000p to=7100p
.meas tran tl_s2_5 when v(xdut.s2)=0.9 cross=last from=6000p to=7100p
.meas tran tf_s2_5 when v(xdut.s2)=0.9 cross=1 from=6000p to=7100p
.meas tran tl_s3_5 when v(xdut.s3)=0.9 cross=last from=6000p to=7100p
.meas tran tf_s3_5 when v(xdut.s3)=0.9 cross=1 from=6000p to=7100p
.meas tran tl_c4_5 when v(xdut.c4)=0.9 cross=last from=6000p to=7100p
.meas tran tf_c4_5 when v(xdut.c4)=0.9 cross=1 from=6000p to=7100p
.meas tran tq_ar0_6 when v(xdut.ar0)=0.9 cross=1 from=7000p to=8100p
.meas tran tq_ar1_6 when v(xdut.ar1)=0.9 cross=1 from=7000p to=8100p
.meas tran tq_ar2_6 when v(xdut.ar2)=0.9 cross=1 from=7000p to=8100p
.meas tran tq_br0_6 when v(xdut.br0)=0.9 cross=1 from=7000p to=8100p
.meas tran tq_br2_6 when v(xdut.br2)=0.9 cross=1 from=7000p to=8100p
.meas tran tq_br3_6 when v(xdut.br3)=0.9 cross=1 from=7000p to=8100p
.meas tran tl_s0_6 when v(xdut.s0)=0.9 cross=last from=7000p to=8100p
.meas tran tf_s0_6 when v(xdut.s0)=0.9 cross=1 from=7000p to=8100p
.meas tran tl_s1_6 when v(xdut.s1)=0.9 cross=last from=7000p to=8100p
.meas tran tf_s1_6 when v(xdut.s1)=0.9 cross=1 from=7000p to=8100p
.meas tran tl_s2_6 when v(xdut.s2)=0.9 cross=last from=7000p to=8100p
.meas tran tf_s2_6 when v(xdut.s2)=0.9 cross=1 from=7000p to=8100p
.meas tran tl_s3_6 when v(xdut.s3)=0.9 cross=last from=7000p to=8100p
.meas tran tf_s3_6 when v(xdut.s3)=0.9 cross=1 from=7000p to=8100p
.meas tran tl_c4_6 when v(xdut.c4)=0.9 cross=last from=7000p to=8100p
.meas tran tf_c4_6 when v(xdut.c4)=0.9 cross=1 from=7000p to=8100p
.meas tran tq_ar0_7 when v(xdut.ar0)=0.9 cross=1 from=8000p to=9100p
.meas tran tq_ar3_7 when v(xdut.ar3)=0.9 cross=1 from=8000p to=9100p
.meas tran tq_cr_7 when v(xdut.cr)=0.9 cross=1 from=8000p to=9100p
.meas tran tl_s0_7 when v(xdut.s0)=0.9 cross=last from=8000p to=9100p
.meas tran tf_s0_7 when v(xdut.s0)=0.9 cross=1 from=8000p to=9100p
.meas tran tl_s1_7 when v(xdut.s1)=0.9 cross=last from=8000p to=9100p
.meas tran tf_s1_7 when v(xdut.s1)=0.9 cross=1 from=8000p to=9100p
.meas tran tl_s2_7 when v(xdut.s2)=0.9 cross=last from=8000p to=9100p
.meas tran tf_s2_7 when v(xdut.s2)=0.9 cross=1 from=8000p to=9100p
.meas tran tl_s3_7 when v(xdut.s3)=0.9 cross=last from=8000p to=9100p
.meas tran tf_s3_7 when v(xdut.s3)=0.9 cross=1 from=8000p to=9100p
.meas tran tl_c4_7 when v(xdut.c4)=0.9 cross=last from=8000p to=9100p
.meas tran tf_c4_7 when v(xdut.c4)=0.9 cross=1 from=8000p to=9100p
.meas tran tq_ar0_8 when v(xdut.ar0)=0.9 cross=1 from=9000p to=10100p
.meas tran tq_ar2_8 when v(xdut.ar2)=0.9 cross=1 from=9000p to=10100p
.meas tran tq_br2_8 when v(xdut.br2)=0.9 cross=1 from=9000p to=10100p
.meas tran tq_br3_8 when v(xdut.br3)=0.9 cross=1 from=9000p to=10100p
.meas tran tq_cr_8 when v(xdut.cr)=0.9 cross=1 from=9000p to=10100p
.meas tran tl_s0_8 when v(xdut.s0)=0.9 cross=last from=9000p to=10100p
.meas tran tf_s0_8 when v(xdut.s0)=0.9 cross=1 from=9000p to=10100p
.meas tran tl_s1_8 when v(xdut.s1)=0.9 cross=last from=9000p to=10100p
.meas tran tf_s1_8 when v(xdut.s1)=0.9 cross=1 from=9000p to=10100p
.meas tran tl_s2_8 when v(xdut.s2)=0.9 cross=last from=9000p to=10100p
.meas tran tf_s2_8 when v(xdut.s2)=0.9 cross=1 from=9000p to=10100p
.meas tran tl_s3_8 when v(xdut.s3)=0.9 cross=last from=9000p to=10100p
.meas tran tf_s3_8 when v(xdut.s3)=0.9 cross=1 from=9000p to=10100p
.meas tran tl_c4_8 when v(xdut.c4)=0.9 cross=last from=9000p to=10100p
.meas tran tf_c4_8 when v(xdut.c4)=0.9 cross=1 from=9000p to=10100p
.meas tran tq_ar0_9 when v(xdut.ar0)=0.9 cross=1 from=10000p to=11100p
.meas tran tq_ar2_9 when v(xdut.ar2)=0.9 cross=1 from=10000p to=11100p
.meas tran tq_ar3_9 when v(xdut.ar3)=0.9 cross=1 from=10000p to=11100p
.meas tran tq_br2_9 when v(xdut.br2)=0.9 cross=1 from=10000p to=11100p
.meas tran tq_br3_9 when v(xdut.br3)=0.9 cross=1 from=10000p to=11100p
.meas tran tq_cr_9 when v(xdut.cr)=0.9 cross=1 from=10000p to=11100p
.meas tran tl_s0_9 when v(xdut.s0)=0.9 cross=last from=10000p to=11100p
.meas tran tf_s0_9 when v(xdut.s0)=0.9 cross=1 from=10000p to=11100p
.meas tran tl_s1_9 when v(xdut.s1)=0.9 cross=last from=10000p to=11100p
.meas tran tf_s1_9 when v(xdut.s1)=0.9 cross=1 from=10000p to=11100p
.meas tran tl_s2_9 when v(xdut.s2)=0.9 cross=last from=10000p to=11100p
.meas tran tf_s2_9 when v(xdut.s2)=0.9 cross=1 from=10000p to=11100p
.meas tran tl_s3_9 when v(xdut.s3)=0.9 cross=last from=10000p to=11100p
.meas tran tf_s3_9 when v(xdut.s3)=0.9 cross=1 from=10000p to=11100p
.meas tran tl_c4_9 when v(xdut.c4)=0.9 cross=last from=10000p to=11100p
.meas tran tf_c4_9 when v(xdut.c4)=0.9 cross=1 from=10000p to=11100p
.meas tran tq_ar1_10 when v(xdut.ar1)=0.9 cross=1 from=11000p to=12100p
.meas tran tq_br0_10 when v(xdut.br0)=0.9 cross=1 from=11000p to=12100p
.meas tran tq_br2_10 when v(xdut.br2)=0.9 cross=1 from=11000p to=12100p
.meas tran tq_br3_10 when v(xdut.br3)=0.9 cross=1 from=11000p to=12100p
.meas tran tl_s0_10 when v(xdut.s0)=0.9 cross=last from=11000p to=12100p
.meas tran tf_s0_10 when v(xdut.s0)=0.9 cross=1 from=11000p to=12100p
.meas tran tl_s1_10 when v(xdut.s1)=0.9 cross=last from=11000p to=12100p
.meas tran tf_s1_10 when v(xdut.s1)=0.9 cross=1 from=11000p to=12100p
.meas tran tl_s2_10 when v(xdut.s2)=0.9 cross=last from=11000p to=12100p
.meas tran tf_s2_10 when v(xdut.s2)=0.9 cross=1 from=11000p to=12100p
.meas tran tl_s3_10 when v(xdut.s3)=0.9 cross=last from=11000p to=12100p
.meas tran tf_s3_10 when v(xdut.s3)=0.9 cross=1 from=11000p to=12100p
.meas tran tl_c4_10 when v(xdut.c4)=0.9 cross=last from=11000p to=12100p
.meas tran tf_c4_10 when v(xdut.c4)=0.9 cross=1 from=11000p to=12100p
.meas tran tq_ar0_11 when v(xdut.ar0)=0.9 cross=1 from=12000p to=13100p
.meas tran tq_ar1_11 when v(xdut.ar1)=0.9 cross=1 from=12000p to=13100p
.meas tran tq_ar2_11 when v(xdut.ar2)=0.9 cross=1 from=12000p to=13100p
.meas tran tq_ar3_11 when v(xdut.ar3)=0.9 cross=1 from=12000p to=13100p
.meas tran tq_br1_11 when v(xdut.br1)=0.9 cross=1 from=12000p to=13100p
.meas tran tq_br2_11 when v(xdut.br2)=0.9 cross=1 from=12000p to=13100p
.meas tran tq_cr_11 when v(xdut.cr)=0.9 cross=1 from=12000p to=13100p
.meas tran tl_s0_11 when v(xdut.s0)=0.9 cross=last from=12000p to=13100p
.meas tran tf_s0_11 when v(xdut.s0)=0.9 cross=1 from=12000p to=13100p
.meas tran tl_s1_11 when v(xdut.s1)=0.9 cross=last from=12000p to=13100p
.meas tran tf_s1_11 when v(xdut.s1)=0.9 cross=1 from=12000p to=13100p
.meas tran tl_s2_11 when v(xdut.s2)=0.9 cross=last from=12000p to=13100p
.meas tran tf_s2_11 when v(xdut.s2)=0.9 cross=1 from=12000p to=13100p
.meas tran tl_s3_11 when v(xdut.s3)=0.9 cross=last from=12000p to=13100p
.meas tran tf_s3_11 when v(xdut.s3)=0.9 cross=1 from=12000p to=13100p
.meas tran tl_c4_11 when v(xdut.c4)=0.9 cross=last from=12000p to=13100p
.meas tran tf_c4_11 when v(xdut.c4)=0.9 cross=1 from=12000p to=13100p
.meas tran tq_ar3_12 when v(xdut.ar3)=0.9 cross=1 from=13000p to=14100p
.meas tran tq_br0_12 when v(xdut.br0)=0.9 cross=1 from=13000p to=14100p
.meas tran tq_br1_12 when v(xdut.br1)=0.9 cross=1 from=13000p to=14100p
.meas tran tq_br3_12 when v(xdut.br3)=0.9 cross=1 from=13000p to=14100p
.meas tran tl_s0_12 when v(xdut.s0)=0.9 cross=last from=13000p to=14100p
.meas tran tf_s0_12 when v(xdut.s0)=0.9 cross=1 from=13000p to=14100p
.meas tran tl_s1_12 when v(xdut.s1)=0.9 cross=last from=13000p to=14100p
.meas tran tf_s1_12 when v(xdut.s1)=0.9 cross=1 from=13000p to=14100p
.meas tran tl_s2_12 when v(xdut.s2)=0.9 cross=last from=13000p to=14100p
.meas tran tf_s2_12 when v(xdut.s2)=0.9 cross=1 from=13000p to=14100p
.meas tran tl_s3_12 when v(xdut.s3)=0.9 cross=last from=13000p to=14100p
.meas tran tf_s3_12 when v(xdut.s3)=0.9 cross=1 from=13000p to=14100p
.meas tran tl_c4_12 when v(xdut.c4)=0.9 cross=last from=13000p to=14100p
.meas tran tf_c4_12 when v(xdut.c4)=0.9 cross=1 from=13000p to=14100p
.meas tran tq_ar0_13 when v(xdut.ar0)=0.9 cross=1 from=14000p to=15100p
.meas tran tq_ar2_13 when v(xdut.ar2)=0.9 cross=1 from=14000p to=15100p
.meas tran tq_br3_13 when v(xdut.br3)=0.9 cross=1 from=14000p to=15100p
.meas tran tq_cr_13 when v(xdut.cr)=0.9 cross=1 from=14000p to=15100p
.meas tran tl_s0_13 when v(xdut.s0)=0.9 cross=last from=14000p to=15100p
.meas tran tf_s0_13 when v(xdut.s0)=0.9 cross=1 from=14000p to=15100p
.meas tran tl_s1_13 when v(xdut.s1)=0.9 cross=last from=14000p to=15100p
.meas tran tf_s1_13 when v(xdut.s1)=0.9 cross=1 from=14000p to=15100p
.meas tran tl_s2_13 when v(xdut.s2)=0.9 cross=last from=14000p to=15100p
.meas tran tf_s2_13 when v(xdut.s2)=0.9 cross=1 from=14000p to=15100p
.meas tran tl_s3_13 when v(xdut.s3)=0.9 cross=last from=14000p to=15100p
.meas tran tf_s3_13 when v(xdut.s3)=0.9 cross=1 from=14000p to=15100p
.meas tran tl_c4_13 when v(xdut.c4)=0.9 cross=last from=14000p to=15100p
.meas tran tf_c4_13 when v(xdut.c4)=0.9 cross=1 from=14000p to=15100p
.meas tran tq_ar0_14 when v(xdut.ar0)=0.9 cross=1 from=15000p to=16100p
.meas tran tq_ar1_14 when v(xdut.ar1)=0.9 cross=1 from=15000p to=16100p
.meas tran tq_ar3_14 when v(xdut.ar3)=0.9 cross=1 from=15000p to=16100p
.meas tran tq_br2_14 when v(xdut.br2)=0.9 cross=1 from=15000p to=16100p
.meas tran tq_cr_14 when v(xdut.cr)=0.9 cross=1 from=15000p to=16100p
.meas tran tl_s0_14 when v(xdut.s0)=0.9 cross=last from=15000p to=16100p
.meas tran tf_s0_14 when v(xdut.s0)=0.9 cross=1 from=15000p to=16100p
.meas tran tl_s1_14 when v(xdut.s1)=0.9 cross=last from=15000p to=16100p
.meas tran tf_s1_14 when v(xdut.s1)=0.9 cross=1 from=15000p to=16100p
.meas tran tl_s2_14 when v(xdut.s2)=0.9 cross=last from=15000p to=16100p
.meas tran tf_s2_14 when v(xdut.s2)=0.9 cross=1 from=15000p to=16100p
.meas tran tl_s3_14 when v(xdut.s3)=0.9 cross=last from=15000p to=16100p
.meas tran tf_s3_14 when v(xdut.s3)=0.9 cross=1 from=15000p to=16100p
.meas tran tl_c4_14 when v(xdut.c4)=0.9 cross=last from=15000p to=16100p
.meas tran tf_c4_14 when v(xdut.c4)=0.9 cross=1 from=15000p to=16100p
.meas tran tq_ar1_15 when v(xdut.ar1)=0.9 cross=1 from=16000p to=17100p
.meas tran tq_ar3_15 when v(xdut.ar3)=0.9 cross=1 from=16000p to=17100p
.meas tran tq_br0_15 when v(xdut.br0)=0.9 cross=1 from=16000p to=17100p
.meas tran tq_br1_15 when v(xdut.br1)=0.9 cross=1 from=16000p to=17100p
.meas tran tl_s0_15 when v(xdut.s0)=0.9 cross=last from=16000p to=17100p
.meas tran tf_s0_15 when v(xdut.s0)=0.9 cross=1 from=16000p to=17100p
.meas tran tl_s1_15 when v(xdut.s1)=0.9 cross=last from=16000p to=17100p
.meas tran tf_s1_15 when v(xdut.s1)=0.9 cross=1 from=16000p to=17100p
.meas tran tl_s2_15 when v(xdut.s2)=0.9 cross=last from=16000p to=17100p
.meas tran tf_s2_15 when v(xdut.s2)=0.9 cross=1 from=16000p to=17100p
.meas tran tl_s3_15 when v(xdut.s3)=0.9 cross=last from=16000p to=17100p
.meas tran tf_s3_15 when v(xdut.s3)=0.9 cross=1 from=16000p to=17100p
.meas tran tl_c4_15 when v(xdut.c4)=0.9 cross=last from=16000p to=17100p
.meas tran tf_c4_15 when v(xdut.c4)=0.9 cross=1 from=16000p to=17100p
.meas tran tq_ar1_16 when v(xdut.ar1)=0.9 cross=1 from=17000p to=18100p
.meas tran tq_ar2_16 when v(xdut.ar2)=0.9 cross=1 from=17000p to=18100p
.meas tran tq_br0_16 when v(xdut.br0)=0.9 cross=1 from=17000p to=18100p
.meas tran tq_br1_16 when v(xdut.br1)=0.9 cross=1 from=17000p to=18100p
.meas tran tq_br2_16 when v(xdut.br2)=0.9 cross=1 from=17000p to=18100p
.meas tran tl_s0_16 when v(xdut.s0)=0.9 cross=last from=17000p to=18100p
.meas tran tf_s0_16 when v(xdut.s0)=0.9 cross=1 from=17000p to=18100p
.meas tran tl_s1_16 when v(xdut.s1)=0.9 cross=last from=17000p to=18100p
.meas tran tf_s1_16 when v(xdut.s1)=0.9 cross=1 from=17000p to=18100p
.meas tran tl_s2_16 when v(xdut.s2)=0.9 cross=last from=17000p to=18100p
.meas tran tf_s2_16 when v(xdut.s2)=0.9 cross=1 from=17000p to=18100p
.meas tran tl_s3_16 when v(xdut.s3)=0.9 cross=last from=17000p to=18100p
.meas tran tf_s3_16 when v(xdut.s3)=0.9 cross=1 from=17000p to=18100p
.meas tran tl_c4_16 when v(xdut.c4)=0.9 cross=last from=17000p to=18100p
.meas tran tf_c4_16 when v(xdut.c4)=0.9 cross=1 from=17000p to=18100p
.meas tran tq_ar0_17 when v(xdut.ar0)=0.9 cross=1 from=18000p to=19100p
.meas tran tq_ar2_17 when v(xdut.ar2)=0.9 cross=1 from=18000p to=19100p
.meas tran tq_ar3_17 when v(xdut.ar3)=0.9 cross=1 from=18000p to=19100p
.meas tran tq_br0_17 when v(xdut.br0)=0.9 cross=1 from=18000p to=19100p
.meas tran tq_br1_17 when v(xdut.br1)=0.9 cross=1 from=18000p to=19100p
.meas tran tq_br2_17 when v(xdut.br2)=0.9 cross=1 from=18000p to=19100p
.meas tran tq_cr_17 when v(xdut.cr)=0.9 cross=1 from=18000p to=19100p
.meas tran tl_s0_17 when v(xdut.s0)=0.9 cross=last from=18000p to=19100p
.meas tran tf_s0_17 when v(xdut.s0)=0.9 cross=1 from=18000p to=19100p
.meas tran tl_s1_17 when v(xdut.s1)=0.9 cross=last from=18000p to=19100p
.meas tran tf_s1_17 when v(xdut.s1)=0.9 cross=1 from=18000p to=19100p
.meas tran tl_s2_17 when v(xdut.s2)=0.9 cross=last from=18000p to=19100p
.meas tran tf_s2_17 when v(xdut.s2)=0.9 cross=1 from=18000p to=19100p
.meas tran tl_s3_17 when v(xdut.s3)=0.9 cross=last from=18000p to=19100p
.meas tran tf_s3_17 when v(xdut.s3)=0.9 cross=1 from=18000p to=19100p
.meas tran tl_c4_17 when v(xdut.c4)=0.9 cross=last from=18000p to=19100p
.meas tran tf_c4_17 when v(xdut.c4)=0.9 cross=1 from=18000p to=19100p
.meas tran tq_ar0_18 when v(xdut.ar0)=0.9 cross=1 from=19000p to=20100p
.meas tran tq_ar1_18 when v(xdut.ar1)=0.9 cross=1 from=19000p to=20100p
.meas tran tq_ar2_18 when v(xdut.ar2)=0.9 cross=1 from=19000p to=20100p
.meas tran tq_ar3_18 when v(xdut.ar3)=0.9 cross=1 from=19000p to=20100p
.meas tran tq_br1_18 when v(xdut.br1)=0.9 cross=1 from=19000p to=20100p
.meas tran tq_br2_18 when v(xdut.br2)=0.9 cross=1 from=19000p to=20100p
.meas tran tq_br3_18 when v(xdut.br3)=0.9 cross=1 from=19000p to=20100p
.meas tran tq_cr_18 when v(xdut.cr)=0.9 cross=1 from=19000p to=20100p
.meas tran tl_s0_18 when v(xdut.s0)=0.9 cross=last from=19000p to=20100p
.meas tran tf_s0_18 when v(xdut.s0)=0.9 cross=1 from=19000p to=20100p
.meas tran tl_s1_18 when v(xdut.s1)=0.9 cross=last from=19000p to=20100p
.meas tran tf_s1_18 when v(xdut.s1)=0.9 cross=1 from=19000p to=20100p
.meas tran tl_s2_18 when v(xdut.s2)=0.9 cross=last from=19000p to=20100p
.meas tran tf_s2_18 when v(xdut.s2)=0.9 cross=1 from=19000p to=20100p
.meas tran tl_s3_18 when v(xdut.s3)=0.9 cross=last from=19000p to=20100p
.meas tran tf_s3_18 when v(xdut.s3)=0.9 cross=1 from=19000p to=20100p
.meas tran tl_c4_18 when v(xdut.c4)=0.9 cross=last from=19000p to=20100p
.meas tran tf_c4_18 when v(xdut.c4)=0.9 cross=1 from=19000p to=20100p
.meas tran tq_ar2_19 when v(xdut.ar2)=0.9 cross=1 from=20000p to=21100p
.meas tran tq_ar3_19 when v(xdut.ar3)=0.9 cross=1 from=20000p to=21100p
.meas tran tq_br1_19 when v(xdut.br1)=0.9 cross=1 from=20000p to=21100p
.meas tran tq_br2_19 when v(xdut.br2)=0.9 cross=1 from=20000p to=21100p
.meas tran tq_br3_19 when v(xdut.br3)=0.9 cross=1 from=20000p to=21100p
.meas tran tq_cr_19 when v(xdut.cr)=0.9 cross=1 from=20000p to=21100p
.meas tran tl_s0_19 when v(xdut.s0)=0.9 cross=last from=20000p to=21100p
.meas tran tf_s0_19 when v(xdut.s0)=0.9 cross=1 from=20000p to=21100p
.meas tran tl_s1_19 when v(xdut.s1)=0.9 cross=last from=20000p to=21100p
.meas tran tf_s1_19 when v(xdut.s1)=0.9 cross=1 from=20000p to=21100p
.meas tran tl_s2_19 when v(xdut.s2)=0.9 cross=last from=20000p to=21100p
.meas tran tf_s2_19 when v(xdut.s2)=0.9 cross=1 from=20000p to=21100p
.meas tran tl_s3_19 when v(xdut.s3)=0.9 cross=last from=20000p to=21100p
.meas tran tf_s3_19 when v(xdut.s3)=0.9 cross=1 from=20000p to=21100p
.meas tran tl_c4_19 when v(xdut.c4)=0.9 cross=last from=20000p to=21100p
.meas tran tf_c4_19 when v(xdut.c4)=0.9 cross=1 from=20000p to=21100p
.meas tran tq_ar0_20 when v(xdut.ar0)=0.9 cross=1 from=21000p to=22100p
.meas tran tq_br3_20 when v(xdut.br3)=0.9 cross=1 from=21000p to=22100p
.meas tran tl_s0_20 when v(xdut.s0)=0.9 cross=last from=21000p to=22100p
.meas tran tf_s0_20 when v(xdut.s0)=0.9 cross=1 from=21000p to=22100p
.meas tran tl_s1_20 when v(xdut.s1)=0.9 cross=last from=21000p to=22100p
.meas tran tf_s1_20 when v(xdut.s1)=0.9 cross=1 from=21000p to=22100p
.meas tran tl_s2_20 when v(xdut.s2)=0.9 cross=last from=21000p to=22100p
.meas tran tf_s2_20 when v(xdut.s2)=0.9 cross=1 from=21000p to=22100p
.meas tran tl_s3_20 when v(xdut.s3)=0.9 cross=last from=21000p to=22100p
.meas tran tf_s3_20 when v(xdut.s3)=0.9 cross=1 from=21000p to=22100p
.meas tran tl_c4_20 when v(xdut.c4)=0.9 cross=last from=21000p to=22100p
.meas tran tf_c4_20 when v(xdut.c4)=0.9 cross=1 from=21000p to=22100p
.meas tran tq_ar2_21 when v(xdut.ar2)=0.9 cross=1 from=22000p to=23100p
.meas tran tq_ar3_21 when v(xdut.ar3)=0.9 cross=1 from=22000p to=23100p
.meas tran tq_br1_21 when v(xdut.br1)=0.9 cross=1 from=22000p to=23100p
.meas tran tq_cr_21 when v(xdut.cr)=0.9 cross=1 from=22000p to=23100p
.meas tran tl_s0_21 when v(xdut.s0)=0.9 cross=last from=22000p to=23100p
.meas tran tf_s0_21 when v(xdut.s0)=0.9 cross=1 from=22000p to=23100p
.meas tran tl_s1_21 when v(xdut.s1)=0.9 cross=last from=22000p to=23100p
.meas tran tf_s1_21 when v(xdut.s1)=0.9 cross=1 from=22000p to=23100p
.meas tran tl_s2_21 when v(xdut.s2)=0.9 cross=last from=22000p to=23100p
.meas tran tf_s2_21 when v(xdut.s2)=0.9 cross=1 from=22000p to=23100p
.meas tran tl_s3_21 when v(xdut.s3)=0.9 cross=last from=22000p to=23100p
.meas tran tf_s3_21 when v(xdut.s3)=0.9 cross=1 from=22000p to=23100p
.meas tran tl_c4_21 when v(xdut.c4)=0.9 cross=last from=22000p to=23100p
.meas tran tf_c4_21 when v(xdut.c4)=0.9 cross=1 from=22000p to=23100p
.meas tran tq_ar0_22 when v(xdut.ar0)=0.9 cross=1 from=23000p to=24100p
.meas tran tq_ar2_22 when v(xdut.ar2)=0.9 cross=1 from=23000p to=24100p
.meas tran tq_ar3_22 when v(xdut.ar3)=0.9 cross=1 from=23000p to=24100p
.meas tran tq_br0_22 when v(xdut.br0)=0.9 cross=1 from=23000p to=24100p
.meas tran tq_br1_22 when v(xdut.br1)=0.9 cross=1 from=23000p to=24100p
.meas tran tq_br2_22 when v(xdut.br2)=0.9 cross=1 from=23000p to=24100p
.meas tran tq_br3_22 when v(xdut.br3)=0.9 cross=1 from=23000p to=24100p
.meas tran tl_s0_22 when v(xdut.s0)=0.9 cross=last from=23000p to=24100p
.meas tran tf_s0_22 when v(xdut.s0)=0.9 cross=1 from=23000p to=24100p
.meas tran tl_s1_22 when v(xdut.s1)=0.9 cross=last from=23000p to=24100p
.meas tran tf_s1_22 when v(xdut.s1)=0.9 cross=1 from=23000p to=24100p
.meas tran tl_s2_22 when v(xdut.s2)=0.9 cross=last from=23000p to=24100p
.meas tran tf_s2_22 when v(xdut.s2)=0.9 cross=1 from=23000p to=24100p
.meas tran tl_s3_22 when v(xdut.s3)=0.9 cross=last from=23000p to=24100p
.meas tran tf_s3_22 when v(xdut.s3)=0.9 cross=1 from=23000p to=24100p
.meas tran tl_c4_22 when v(xdut.c4)=0.9 cross=last from=23000p to=24100p
.meas tran tf_c4_22 when v(xdut.c4)=0.9 cross=1 from=23000p to=24100p
.meas tran tq_ar1_23 when v(xdut.ar1)=0.9 cross=1 from=24000p to=25100p
.meas tran tq_ar2_23 when v(xdut.ar2)=0.9 cross=1 from=24000p to=25100p
.meas tran tq_ar3_23 when v(xdut.ar3)=0.9 cross=1 from=24000p to=25100p
.meas tran tq_br0_23 when v(xdut.br0)=0.9 cross=1 from=24000p to=25100p
.meas tran tq_br2_23 when v(xdut.br2)=0.9 cross=1 from=24000p to=25100p
.meas tran tl_s0_23 when v(xdut.s0)=0.9 cross=last from=24000p to=25100p
.meas tran tf_s0_23 when v(xdut.s0)=0.9 cross=1 from=24000p to=25100p
.meas tran tl_s1_23 when v(xdut.s1)=0.9 cross=last from=24000p to=25100p
.meas tran tf_s1_23 when v(xdut.s1)=0.9 cross=1 from=24000p to=25100p
.meas tran tl_s2_23 when v(xdut.s2)=0.9 cross=last from=24000p to=25100p
.meas tran tf_s2_23 when v(xdut.s2)=0.9 cross=1 from=24000p to=25100p
.meas tran tl_s3_23 when v(xdut.s3)=0.9 cross=last from=24000p to=25100p
.meas tran tf_s3_23 when v(xdut.s3)=0.9 cross=1 from=24000p to=25100p
.meas tran tl_c4_23 when v(xdut.c4)=0.9 cross=last from=24000p to=25100p
.meas tran tf_c4_23 when v(xdut.c4)=0.9 cross=1 from=24000p to=25100p
.meas tran tq_ar0_24 when v(xdut.ar0)=0.9 cross=1 from=25000p to=26100p
.meas tran tq_ar1_24 when v(xdut.ar1)=0.9 cross=1 from=25000p to=26100p
.meas tran tq_ar3_24 when v(xdut.ar3)=0.9 cross=1 from=25000p to=26100p
.meas tran tq_br3_24 when v(xdut.br3)=0.9 cross=1 from=25000p to=26100p
.meas tran tq_cr_24 when v(xdut.cr)=0.9 cross=1 from=25000p to=26100p
.meas tran tl_s0_24 when v(xdut.s0)=0.9 cross=last from=25000p to=26100p
.meas tran tf_s0_24 when v(xdut.s0)=0.9 cross=1 from=25000p to=26100p
.meas tran tl_s1_24 when v(xdut.s1)=0.9 cross=last from=25000p to=26100p
.meas tran tf_s1_24 when v(xdut.s1)=0.9 cross=1 from=25000p to=26100p
.meas tran tl_s2_24 when v(xdut.s2)=0.9 cross=last from=25000p to=26100p
.meas tran tf_s2_24 when v(xdut.s2)=0.9 cross=1 from=25000p to=26100p
.meas tran tl_s3_24 when v(xdut.s3)=0.9 cross=last from=25000p to=26100p
.meas tran tf_s3_24 when v(xdut.s3)=0.9 cross=1 from=25000p to=26100p
.meas tran tl_c4_24 when v(xdut.c4)=0.9 cross=last from=25000p to=26100p
.meas tran tf_c4_24 when v(xdut.c4)=0.9 cross=1 from=25000p to=26100p
.meas tran tq_ar2_25 when v(xdut.ar2)=0.9 cross=1 from=26000p to=27100p
.meas tran tq_ar3_25 when v(xdut.ar3)=0.9 cross=1 from=26000p to=27100p
.meas tran tq_br0_25 when v(xdut.br0)=0.9 cross=1 from=26000p to=27100p
.meas tran tq_br1_25 when v(xdut.br1)=0.9 cross=1 from=26000p to=27100p
.meas tran tq_br3_25 when v(xdut.br3)=0.9 cross=1 from=26000p to=27100p
.meas tran tq_cr_25 when v(xdut.cr)=0.9 cross=1 from=26000p to=27100p
.meas tran tl_s0_25 when v(xdut.s0)=0.9 cross=last from=26000p to=27100p
.meas tran tf_s0_25 when v(xdut.s0)=0.9 cross=1 from=26000p to=27100p
.meas tran tl_s1_25 when v(xdut.s1)=0.9 cross=last from=26000p to=27100p
.meas tran tf_s1_25 when v(xdut.s1)=0.9 cross=1 from=26000p to=27100p
.meas tran tl_s2_25 when v(xdut.s2)=0.9 cross=last from=26000p to=27100p
.meas tran tf_s2_25 when v(xdut.s2)=0.9 cross=1 from=26000p to=27100p
.meas tran tl_s3_25 when v(xdut.s3)=0.9 cross=last from=26000p to=27100p
.meas tran tf_s3_25 when v(xdut.s3)=0.9 cross=1 from=26000p to=27100p
.meas tran tl_c4_25 when v(xdut.c4)=0.9 cross=last from=26000p to=27100p
.meas tran tf_c4_25 when v(xdut.c4)=0.9 cross=1 from=26000p to=27100p
.meas tran tq_ar0_26 when v(xdut.ar0)=0.9 cross=1 from=27000p to=28100p
.meas tran tq_ar1_26 when v(xdut.ar1)=0.9 cross=1 from=27000p to=28100p
.meas tran tq_br1_26 when v(xdut.br1)=0.9 cross=1 from=27000p to=28100p
.meas tran tq_br2_26 when v(xdut.br2)=0.9 cross=1 from=27000p to=28100p
.meas tran tq_br3_26 when v(xdut.br3)=0.9 cross=1 from=27000p to=28100p
.meas tran tl_s0_26 when v(xdut.s0)=0.9 cross=last from=27000p to=28100p
.meas tran tf_s0_26 when v(xdut.s0)=0.9 cross=1 from=27000p to=28100p
.meas tran tl_s1_26 when v(xdut.s1)=0.9 cross=last from=27000p to=28100p
.meas tran tf_s1_26 when v(xdut.s1)=0.9 cross=1 from=27000p to=28100p
.meas tran tl_s2_26 when v(xdut.s2)=0.9 cross=last from=27000p to=28100p
.meas tran tf_s2_26 when v(xdut.s2)=0.9 cross=1 from=27000p to=28100p
.meas tran tl_s3_26 when v(xdut.s3)=0.9 cross=last from=27000p to=28100p
.meas tran tf_s3_26 when v(xdut.s3)=0.9 cross=1 from=27000p to=28100p
.meas tran tl_c4_26 when v(xdut.c4)=0.9 cross=last from=27000p to=28100p
.meas tran tf_c4_26 when v(xdut.c4)=0.9 cross=1 from=27000p to=28100p
.meas tran tq_ar0_27 when v(xdut.ar0)=0.9 cross=1 from=28000p to=29100p
.meas tran tq_ar1_27 when v(xdut.ar1)=0.9 cross=1 from=28000p to=29100p
.meas tran tq_br0_27 when v(xdut.br0)=0.9 cross=1 from=28000p to=29100p
.meas tran tq_cr_27 when v(xdut.cr)=0.9 cross=1 from=28000p to=29100p
.meas tran tl_s0_27 when v(xdut.s0)=0.9 cross=last from=28000p to=29100p
.meas tran tf_s0_27 when v(xdut.s0)=0.9 cross=1 from=28000p to=29100p
.meas tran tl_s1_27 when v(xdut.s1)=0.9 cross=last from=28000p to=29100p
.meas tran tf_s1_27 when v(xdut.s1)=0.9 cross=1 from=28000p to=29100p
.meas tran tl_s2_27 when v(xdut.s2)=0.9 cross=last from=28000p to=29100p
.meas tran tf_s2_27 when v(xdut.s2)=0.9 cross=1 from=28000p to=29100p
.meas tran tl_s3_27 when v(xdut.s3)=0.9 cross=last from=28000p to=29100p
.meas tran tf_s3_27 when v(xdut.s3)=0.9 cross=1 from=28000p to=29100p
.meas tran tl_c4_27 when v(xdut.c4)=0.9 cross=last from=28000p to=29100p
.meas tran tf_c4_27 when v(xdut.c4)=0.9 cross=1 from=28000p to=29100p
.meas tran tq_ar1_28 when v(xdut.ar1)=0.9 cross=1 from=29000p to=30100p
.meas tran tq_br0_28 when v(xdut.br0)=0.9 cross=1 from=29000p to=30100p
.meas tran tq_br1_28 when v(xdut.br1)=0.9 cross=1 from=29000p to=30100p
.meas tran tq_br2_28 when v(xdut.br2)=0.9 cross=1 from=29000p to=30100p
.meas tran tq_br3_28 when v(xdut.br3)=0.9 cross=1 from=29000p to=30100p
.meas tran tq_cr_28 when v(xdut.cr)=0.9 cross=1 from=29000p to=30100p
.meas tran tl_s0_28 when v(xdut.s0)=0.9 cross=last from=29000p to=30100p
.meas tran tf_s0_28 when v(xdut.s0)=0.9 cross=1 from=29000p to=30100p
.meas tran tl_s1_28 when v(xdut.s1)=0.9 cross=last from=29000p to=30100p
.meas tran tf_s1_28 when v(xdut.s1)=0.9 cross=1 from=29000p to=30100p
.meas tran tl_s2_28 when v(xdut.s2)=0.9 cross=last from=29000p to=30100p
.meas tran tf_s2_28 when v(xdut.s2)=0.9 cross=1 from=29000p to=30100p
.meas tran tl_s3_28 when v(xdut.s3)=0.9 cross=last from=29000p to=30100p
.meas tran tf_s3_28 when v(xdut.s3)=0.9 cross=1 from=29000p to=30100p
.meas tran tl_c4_28 when v(xdut.c4)=0.9 cross=last from=29000p to=30100p
.meas tran tf_c4_28 when v(xdut.c4)=0.9 cross=1 from=29000p to=30100p
.meas tran tq_ar0_29 when v(xdut.ar0)=0.9 cross=1 from=30000p to=31100p
.meas tran tq_ar1_29 when v(xdut.ar1)=0.9 cross=1 from=30000p to=31100p
.meas tran tq_ar2_29 when v(xdut.ar2)=0.9 cross=1 from=30000p to=31100p
.meas tran tq_br0_29 when v(xdut.br0)=0.9 cross=1 from=30000p to=31100p
.meas tran tq_br1_29 when v(xdut.br1)=0.9 cross=1 from=30000p to=31100p
.meas tran tl_s0_29 when v(xdut.s0)=0.9 cross=last from=30000p to=31100p
.meas tran tf_s0_29 when v(xdut.s0)=0.9 cross=1 from=30000p to=31100p
.meas tran tl_s1_29 when v(xdut.s1)=0.9 cross=last from=30000p to=31100p
.meas tran tf_s1_29 when v(xdut.s1)=0.9 cross=1 from=30000p to=31100p
.meas tran tl_s2_29 when v(xdut.s2)=0.9 cross=last from=30000p to=31100p
.meas tran tf_s2_29 when v(xdut.s2)=0.9 cross=1 from=30000p to=31100p
.meas tran tl_s3_29 when v(xdut.s3)=0.9 cross=last from=30000p to=31100p
.meas tran tf_s3_29 when v(xdut.s3)=0.9 cross=1 from=30000p to=31100p
.meas tran tl_c4_29 when v(xdut.c4)=0.9 cross=last from=30000p to=31100p
.meas tran tf_c4_29 when v(xdut.c4)=0.9 cross=1 from=30000p to=31100p
.meas tran tq_ar0_30 when v(xdut.ar0)=0.9 cross=1 from=31000p to=32100p
.meas tran tq_ar1_30 when v(xdut.ar1)=0.9 cross=1 from=31000p to=32100p
.meas tran tq_br0_30 when v(xdut.br0)=0.9 cross=1 from=31000p to=32100p
.meas tran tq_br1_30 when v(xdut.br1)=0.9 cross=1 from=31000p to=32100p
.meas tran tq_br3_30 when v(xdut.br3)=0.9 cross=1 from=31000p to=32100p
.meas tran tl_s0_30 when v(xdut.s0)=0.9 cross=last from=31000p to=32100p
.meas tran tf_s0_30 when v(xdut.s0)=0.9 cross=1 from=31000p to=32100p
.meas tran tl_s1_30 when v(xdut.s1)=0.9 cross=last from=31000p to=32100p
.meas tran tf_s1_30 when v(xdut.s1)=0.9 cross=1 from=31000p to=32100p
.meas tran tl_s2_30 when v(xdut.s2)=0.9 cross=last from=31000p to=32100p
.meas tran tf_s2_30 when v(xdut.s2)=0.9 cross=1 from=31000p to=32100p
.meas tran tl_s3_30 when v(xdut.s3)=0.9 cross=last from=31000p to=32100p
.meas tran tf_s3_30 when v(xdut.s3)=0.9 cross=1 from=31000p to=32100p
.meas tran tl_c4_30 when v(xdut.c4)=0.9 cross=last from=31000p to=32100p
.meas tran tf_c4_30 when v(xdut.c4)=0.9 cross=1 from=31000p to=32100p
.meas tran tq_ar1_31 when v(xdut.ar1)=0.9 cross=1 from=32000p to=33100p
.meas tran tq_br3_31 when v(xdut.br3)=0.9 cross=1 from=32000p to=33100p
.meas tran tq_cr_31 when v(xdut.cr)=0.9 cross=1 from=32000p to=33100p
.meas tran tl_s0_31 when v(xdut.s0)=0.9 cross=last from=32000p to=33100p
.meas tran tf_s0_31 when v(xdut.s0)=0.9 cross=1 from=32000p to=33100p
.meas tran tl_s1_31 when v(xdut.s1)=0.9 cross=last from=32000p to=33100p
.meas tran tf_s1_31 when v(xdut.s1)=0.9 cross=1 from=32000p to=33100p
.meas tran tl_s2_31 when v(xdut.s2)=0.9 cross=last from=32000p to=33100p
.meas tran tf_s2_31 when v(xdut.s2)=0.9 cross=1 from=32000p to=33100p
.meas tran tl_s3_31 when v(xdut.s3)=0.9 cross=last from=32000p to=33100p
.meas tran tf_s3_31 when v(xdut.s3)=0.9 cross=1 from=32000p to=33100p
.meas tran tl_c4_31 when v(xdut.c4)=0.9 cross=last from=32000p to=33100p
.meas tran tf_c4_31 when v(xdut.c4)=0.9 cross=1 from=32000p to=33100p
.meas tran tq_ar1_32 when v(xdut.ar1)=0.9 cross=1 from=33000p to=34100p
.meas tran tq_ar3_32 when v(xdut.ar3)=0.9 cross=1 from=33000p to=34100p
.meas tran tq_br1_32 when v(xdut.br1)=0.9 cross=1 from=33000p to=34100p
.meas tran tq_br3_32 when v(xdut.br3)=0.9 cross=1 from=33000p to=34100p
.meas tran tl_s0_32 when v(xdut.s0)=0.9 cross=last from=33000p to=34100p
.meas tran tf_s0_32 when v(xdut.s0)=0.9 cross=1 from=33000p to=34100p
.meas tran tl_s1_32 when v(xdut.s1)=0.9 cross=last from=33000p to=34100p
.meas tran tf_s1_32 when v(xdut.s1)=0.9 cross=1 from=33000p to=34100p
.meas tran tl_s2_32 when v(xdut.s2)=0.9 cross=last from=33000p to=34100p
.meas tran tf_s2_32 when v(xdut.s2)=0.9 cross=1 from=33000p to=34100p
.meas tran tl_s3_32 when v(xdut.s3)=0.9 cross=last from=33000p to=34100p
.meas tran tf_s3_32 when v(xdut.s3)=0.9 cross=1 from=33000p to=34100p
.meas tran tl_c4_32 when v(xdut.c4)=0.9 cross=last from=33000p to=34100p
.meas tran tf_c4_32 when v(xdut.c4)=0.9 cross=1 from=33000p to=34100p
.meas tran tq_ar0_33 when v(xdut.ar0)=0.9 cross=1 from=34000p to=35100p
.meas tran tq_ar2_33 when v(xdut.ar2)=0.9 cross=1 from=34000p to=35100p
.meas tran tq_ar3_33 when v(xdut.ar3)=0.9 cross=1 from=34000p to=35100p
.meas tran tq_br1_33 when v(xdut.br1)=0.9 cross=1 from=34000p to=35100p
.meas tran tq_br2_33 when v(xdut.br2)=0.9 cross=1 from=34000p to=35100p
.meas tran tq_br3_33 when v(xdut.br3)=0.9 cross=1 from=34000p to=35100p
.meas tran tl_s0_33 when v(xdut.s0)=0.9 cross=last from=34000p to=35100p
.meas tran tf_s0_33 when v(xdut.s0)=0.9 cross=1 from=34000p to=35100p
.meas tran tl_s1_33 when v(xdut.s1)=0.9 cross=last from=34000p to=35100p
.meas tran tf_s1_33 when v(xdut.s1)=0.9 cross=1 from=34000p to=35100p
.meas tran tl_s2_33 when v(xdut.s2)=0.9 cross=last from=34000p to=35100p
.meas tran tf_s2_33 when v(xdut.s2)=0.9 cross=1 from=34000p to=35100p
.meas tran tl_s3_33 when v(xdut.s3)=0.9 cross=last from=34000p to=35100p
.meas tran tf_s3_33 when v(xdut.s3)=0.9 cross=1 from=34000p to=35100p
.meas tran tl_c4_33 when v(xdut.c4)=0.9 cross=last from=34000p to=35100p
.meas tran tf_c4_33 when v(xdut.c4)=0.9 cross=1 from=34000p to=35100p
.meas tran tq_ar1_34 when v(xdut.ar1)=0.9 cross=1 from=35000p to=36100p
.meas tran tq_ar3_34 when v(xdut.ar3)=0.9 cross=1 from=35000p to=36100p
.meas tran tq_br0_34 when v(xdut.br0)=0.9 cross=1 from=35000p to=36100p
.meas tran tl_s0_34 when v(xdut.s0)=0.9 cross=last from=35000p to=36100p
.meas tran tf_s0_34 when v(xdut.s0)=0.9 cross=1 from=35000p to=36100p
.meas tran tl_s1_34 when v(xdut.s1)=0.9 cross=last from=35000p to=36100p
.meas tran tf_s1_34 when v(xdut.s1)=0.9 cross=1 from=35000p to=36100p
.meas tran tl_s2_34 when v(xdut.s2)=0.9 cross=last from=35000p to=36100p
.meas tran tf_s2_34 when v(xdut.s2)=0.9 cross=1 from=35000p to=36100p
.meas tran tl_s3_34 when v(xdut.s3)=0.9 cross=last from=35000p to=36100p
.meas tran tf_s3_34 when v(xdut.s3)=0.9 cross=1 from=35000p to=36100p
.meas tran tl_c4_34 when v(xdut.c4)=0.9 cross=last from=35000p to=36100p
.meas tran tf_c4_34 when v(xdut.c4)=0.9 cross=1 from=35000p to=36100p
.meas tran tq_ar0_35 when v(xdut.ar0)=0.9 cross=1 from=36000p to=37100p
.meas tran tq_ar2_35 when v(xdut.ar2)=0.9 cross=1 from=36000p to=37100p
.meas tran tq_ar3_35 when v(xdut.ar3)=0.9 cross=1 from=36000p to=37100p
.meas tran tq_br0_35 when v(xdut.br0)=0.9 cross=1 from=36000p to=37100p
.meas tran tq_br1_35 when v(xdut.br1)=0.9 cross=1 from=36000p to=37100p
.meas tran tq_br3_35 when v(xdut.br3)=0.9 cross=1 from=36000p to=37100p
.meas tran tl_s0_35 when v(xdut.s0)=0.9 cross=last from=36000p to=37100p
.meas tran tf_s0_35 when v(xdut.s0)=0.9 cross=1 from=36000p to=37100p
.meas tran tl_s1_35 when v(xdut.s1)=0.9 cross=last from=36000p to=37100p
.meas tran tf_s1_35 when v(xdut.s1)=0.9 cross=1 from=36000p to=37100p
.meas tran tl_s2_35 when v(xdut.s2)=0.9 cross=last from=36000p to=37100p
.meas tran tf_s2_35 when v(xdut.s2)=0.9 cross=1 from=36000p to=37100p
.meas tran tl_s3_35 when v(xdut.s3)=0.9 cross=last from=36000p to=37100p
.meas tran tf_s3_35 when v(xdut.s3)=0.9 cross=1 from=36000p to=37100p
.meas tran tl_c4_35 when v(xdut.c4)=0.9 cross=last from=36000p to=37100p
.meas tran tf_c4_35 when v(xdut.c4)=0.9 cross=1 from=36000p to=37100p
.meas tran tq_ar3_36 when v(xdut.ar3)=0.9 cross=1 from=37000p to=38100p
.meas tran tq_br2_36 when v(xdut.br2)=0.9 cross=1 from=37000p to=38100p
.meas tran tl_s0_36 when v(xdut.s0)=0.9 cross=last from=37000p to=38100p
.meas tran tf_s0_36 when v(xdut.s0)=0.9 cross=1 from=37000p to=38100p
.meas tran tl_s1_36 when v(xdut.s1)=0.9 cross=last from=37000p to=38100p
.meas tran tf_s1_36 when v(xdut.s1)=0.9 cross=1 from=37000p to=38100p
.meas tran tl_s2_36 when v(xdut.s2)=0.9 cross=last from=37000p to=38100p
.meas tran tf_s2_36 when v(xdut.s2)=0.9 cross=1 from=37000p to=38100p
.meas tran tl_s3_36 when v(xdut.s3)=0.9 cross=last from=37000p to=38100p
.meas tran tf_s3_36 when v(xdut.s3)=0.9 cross=1 from=37000p to=38100p
.meas tran tl_c4_36 when v(xdut.c4)=0.9 cross=last from=37000p to=38100p
.meas tran tf_c4_36 when v(xdut.c4)=0.9 cross=1 from=37000p to=38100p
.meas tran tq_ar0_37 when v(xdut.ar0)=0.9 cross=1 from=38000p to=39100p
.meas tran tq_ar1_37 when v(xdut.ar1)=0.9 cross=1 from=38000p to=39100p
.meas tran tq_ar3_37 when v(xdut.ar3)=0.9 cross=1 from=38000p to=39100p
.meas tran tq_br0_37 when v(xdut.br0)=0.9 cross=1 from=38000p to=39100p
.meas tran tq_br2_37 when v(xdut.br2)=0.9 cross=1 from=38000p to=39100p
.meas tran tq_br3_37 when v(xdut.br3)=0.9 cross=1 from=38000p to=39100p
.meas tran tl_s0_37 when v(xdut.s0)=0.9 cross=last from=38000p to=39100p
.meas tran tf_s0_37 when v(xdut.s0)=0.9 cross=1 from=38000p to=39100p
.meas tran tl_s1_37 when v(xdut.s1)=0.9 cross=last from=38000p to=39100p
.meas tran tf_s1_37 when v(xdut.s1)=0.9 cross=1 from=38000p to=39100p
.meas tran tl_s2_37 when v(xdut.s2)=0.9 cross=last from=38000p to=39100p
.meas tran tf_s2_37 when v(xdut.s2)=0.9 cross=1 from=38000p to=39100p
.meas tran tl_s3_37 when v(xdut.s3)=0.9 cross=last from=38000p to=39100p
.meas tran tf_s3_37 when v(xdut.s3)=0.9 cross=1 from=38000p to=39100p
.meas tran tl_c4_37 when v(xdut.c4)=0.9 cross=last from=38000p to=39100p
.meas tran tf_c4_37 when v(xdut.c4)=0.9 cross=1 from=38000p to=39100p
.meas tran tq_ar0_38 when v(xdut.ar0)=0.9 cross=1 from=39000p to=40100p
.meas tran tq_br1_38 when v(xdut.br1)=0.9 cross=1 from=39000p to=40100p
.meas tran tq_br2_38 when v(xdut.br2)=0.9 cross=1 from=39000p to=40100p
.meas tran tq_br3_38 when v(xdut.br3)=0.9 cross=1 from=39000p to=40100p
.meas tran tq_cr_38 when v(xdut.cr)=0.9 cross=1 from=39000p to=40100p
.meas tran tl_s0_38 when v(xdut.s0)=0.9 cross=last from=39000p to=40100p
.meas tran tf_s0_38 when v(xdut.s0)=0.9 cross=1 from=39000p to=40100p
.meas tran tl_s1_38 when v(xdut.s1)=0.9 cross=last from=39000p to=40100p
.meas tran tf_s1_38 when v(xdut.s1)=0.9 cross=1 from=39000p to=40100p
.meas tran tl_s2_38 when v(xdut.s2)=0.9 cross=last from=39000p to=40100p
.meas tran tf_s2_38 when v(xdut.s2)=0.9 cross=1 from=39000p to=40100p
.meas tran tl_s3_38 when v(xdut.s3)=0.9 cross=last from=39000p to=40100p
.meas tran tf_s3_38 when v(xdut.s3)=0.9 cross=1 from=39000p to=40100p
.meas tran tl_c4_38 when v(xdut.c4)=0.9 cross=last from=39000p to=40100p
.meas tran tf_c4_38 when v(xdut.c4)=0.9 cross=1 from=39000p to=40100p
.meas tran tq_ar0_39 when v(xdut.ar0)=0.9 cross=1 from=40000p to=41100p
.meas tran tq_br0_39 when v(xdut.br0)=0.9 cross=1 from=40000p to=41100p
.meas tran tq_br1_39 when v(xdut.br1)=0.9 cross=1 from=40000p to=41100p
.meas tran tq_br3_39 when v(xdut.br3)=0.9 cross=1 from=40000p to=41100p
.meas tran tq_cr_39 when v(xdut.cr)=0.9 cross=1 from=40000p to=41100p
.meas tran tl_s0_39 when v(xdut.s0)=0.9 cross=last from=40000p to=41100p
.meas tran tf_s0_39 when v(xdut.s0)=0.9 cross=1 from=40000p to=41100p
.meas tran tl_s1_39 when v(xdut.s1)=0.9 cross=last from=40000p to=41100p
.meas tran tf_s1_39 when v(xdut.s1)=0.9 cross=1 from=40000p to=41100p
.meas tran tl_s2_39 when v(xdut.s2)=0.9 cross=last from=40000p to=41100p
.meas tran tf_s2_39 when v(xdut.s2)=0.9 cross=1 from=40000p to=41100p
.meas tran tl_s3_39 when v(xdut.s3)=0.9 cross=last from=40000p to=41100p
.meas tran tf_s3_39 when v(xdut.s3)=0.9 cross=1 from=40000p to=41100p
.meas tran tl_c4_39 when v(xdut.c4)=0.9 cross=last from=40000p to=41100p
.meas tran tf_c4_39 when v(xdut.c4)=0.9 cross=1 from=40000p to=41100p
.meas tran tq_ar0_40 when v(xdut.ar0)=0.9 cross=1 from=41000p to=42100p
.meas tran tq_ar2_40 when v(xdut.ar2)=0.9 cross=1 from=41000p to=42100p
.meas tran tq_br0_40 when v(xdut.br0)=0.9 cross=1 from=41000p to=42100p
.meas tran tl_s0_40 when v(xdut.s0)=0.9 cross=last from=41000p to=42100p
.meas tran tf_s0_40 when v(xdut.s0)=0.9 cross=1 from=41000p to=42100p
.meas tran tl_s1_40 when v(xdut.s1)=0.9 cross=last from=41000p to=42100p
.meas tran tf_s1_40 when v(xdut.s1)=0.9 cross=1 from=41000p to=42100p
.meas tran tl_s2_40 when v(xdut.s2)=0.9 cross=last from=41000p to=42100p
.meas tran tf_s2_40 when v(xdut.s2)=0.9 cross=1 from=41000p to=42100p
.meas tran tl_s3_40 when v(xdut.s3)=0.9 cross=last from=41000p to=42100p
.meas tran tf_s3_40 when v(xdut.s3)=0.9 cross=1 from=41000p to=42100p
.meas tran tl_c4_40 when v(xdut.c4)=0.9 cross=last from=41000p to=42100p
.meas tran tf_c4_40 when v(xdut.c4)=0.9 cross=1 from=41000p to=42100p
.meas tran tq_ar0_41 when v(xdut.ar0)=0.9 cross=1 from=42000p to=43100p
.meas tran tq_ar1_41 when v(xdut.ar1)=0.9 cross=1 from=42000p to=43100p
.meas tran tq_ar3_41 when v(xdut.ar3)=0.9 cross=1 from=42000p to=43100p
.meas tran tq_br1_41 when v(xdut.br1)=0.9 cross=1 from=42000p to=43100p
.meas tran tl_s0_41 when v(xdut.s0)=0.9 cross=last from=42000p to=43100p
.meas tran tf_s0_41 when v(xdut.s0)=0.9 cross=1 from=42000p to=43100p
.meas tran tl_s1_41 when v(xdut.s1)=0.9 cross=last from=42000p to=43100p
.meas tran tf_s1_41 when v(xdut.s1)=0.9 cross=1 from=42000p to=43100p
.meas tran tl_s2_41 when v(xdut.s2)=0.9 cross=last from=42000p to=43100p
.meas tran tf_s2_41 when v(xdut.s2)=0.9 cross=1 from=42000p to=43100p
.meas tran tl_s3_41 when v(xdut.s3)=0.9 cross=last from=42000p to=43100p
.meas tran tf_s3_41 when v(xdut.s3)=0.9 cross=1 from=42000p to=43100p
.meas tran tl_c4_41 when v(xdut.c4)=0.9 cross=last from=42000p to=43100p
.meas tran tf_c4_41 when v(xdut.c4)=0.9 cross=1 from=42000p to=43100p
.meas tran tq_ar2_42 when v(xdut.ar2)=0.9 cross=1 from=43000p to=44100p
.meas tran tq_ar3_42 when v(xdut.ar3)=0.9 cross=1 from=43000p to=44100p
.meas tran tq_br0_42 when v(xdut.br0)=0.9 cross=1 from=43000p to=44100p
.meas tran tq_br1_42 when v(xdut.br1)=0.9 cross=1 from=43000p to=44100p
.meas tran tq_br2_42 when v(xdut.br2)=0.9 cross=1 from=43000p to=44100p
.meas tran tq_cr_42 when v(xdut.cr)=0.9 cross=1 from=43000p to=44100p
.meas tran tl_s0_42 when v(xdut.s0)=0.9 cross=last from=43000p to=44100p
.meas tran tf_s0_42 when v(xdut.s0)=0.9 cross=1 from=43000p to=44100p
.meas tran tl_s1_42 when v(xdut.s1)=0.9 cross=last from=43000p to=44100p
.meas tran tf_s1_42 when v(xdut.s1)=0.9 cross=1 from=43000p to=44100p
.meas tran tl_s2_42 when v(xdut.s2)=0.9 cross=last from=43000p to=44100p
.meas tran tf_s2_42 when v(xdut.s2)=0.9 cross=1 from=43000p to=44100p
.meas tran tl_s3_42 when v(xdut.s3)=0.9 cross=last from=43000p to=44100p
.meas tran tf_s3_42 when v(xdut.s3)=0.9 cross=1 from=43000p to=44100p
.meas tran tl_c4_42 when v(xdut.c4)=0.9 cross=last from=43000p to=44100p
.meas tran tf_c4_42 when v(xdut.c4)=0.9 cross=1 from=43000p to=44100p
.meas tran tq_ar3_43 when v(xdut.ar3)=0.9 cross=1 from=44000p to=45100p
.meas tran tq_br2_43 when v(xdut.br2)=0.9 cross=1 from=44000p to=45100p
.meas tran tl_s0_43 when v(xdut.s0)=0.9 cross=last from=44000p to=45100p
.meas tran tf_s0_43 when v(xdut.s0)=0.9 cross=1 from=44000p to=45100p
.meas tran tl_s1_43 when v(xdut.s1)=0.9 cross=last from=44000p to=45100p
.meas tran tf_s1_43 when v(xdut.s1)=0.9 cross=1 from=44000p to=45100p
.meas tran tl_s2_43 when v(xdut.s2)=0.9 cross=last from=44000p to=45100p
.meas tran tf_s2_43 when v(xdut.s2)=0.9 cross=1 from=44000p to=45100p
.meas tran tl_s3_43 when v(xdut.s3)=0.9 cross=last from=44000p to=45100p
.meas tran tf_s3_43 when v(xdut.s3)=0.9 cross=1 from=44000p to=45100p
.meas tran tl_c4_43 when v(xdut.c4)=0.9 cross=last from=44000p to=45100p
.meas tran tf_c4_43 when v(xdut.c4)=0.9 cross=1 from=44000p to=45100p
.meas tran tq_ar0_44 when v(xdut.ar0)=0.9 cross=1 from=45000p to=46100p
.meas tran tq_ar1_44 when v(xdut.ar1)=0.9 cross=1 from=45000p to=46100p
.meas tran tq_ar2_44 when v(xdut.ar2)=0.9 cross=1 from=45000p to=46100p
.meas tran tq_ar3_44 when v(xdut.ar3)=0.9 cross=1 from=45000p to=46100p
.meas tran tq_br0_44 when v(xdut.br0)=0.9 cross=1 from=45000p to=46100p
.meas tran tq_br1_44 when v(xdut.br1)=0.9 cross=1 from=45000p to=46100p
.meas tran tq_br3_44 when v(xdut.br3)=0.9 cross=1 from=45000p to=46100p
.meas tran tq_cr_44 when v(xdut.cr)=0.9 cross=1 from=45000p to=46100p
.meas tran tl_s0_44 when v(xdut.s0)=0.9 cross=last from=45000p to=46100p
.meas tran tf_s0_44 when v(xdut.s0)=0.9 cross=1 from=45000p to=46100p
.meas tran tl_s1_44 when v(xdut.s1)=0.9 cross=last from=45000p to=46100p
.meas tran tf_s1_44 when v(xdut.s1)=0.9 cross=1 from=45000p to=46100p
.meas tran tl_s2_44 when v(xdut.s2)=0.9 cross=last from=45000p to=46100p
.meas tran tf_s2_44 when v(xdut.s2)=0.9 cross=1 from=45000p to=46100p
.meas tran tl_s3_44 when v(xdut.s3)=0.9 cross=last from=45000p to=46100p
.meas tran tf_s3_44 when v(xdut.s3)=0.9 cross=1 from=45000p to=46100p
.meas tran tl_c4_44 when v(xdut.c4)=0.9 cross=last from=45000p to=46100p
.meas tran tf_c4_44 when v(xdut.c4)=0.9 cross=1 from=45000p to=46100p
.meas tran tq_ar1_45 when v(xdut.ar1)=0.9 cross=1 from=46000p to=47100p
.meas tran tq_ar3_45 when v(xdut.ar3)=0.9 cross=1 from=46000p to=47100p
.meas tran tq_br2_45 when v(xdut.br2)=0.9 cross=1 from=46000p to=47100p
.meas tran tq_br3_45 when v(xdut.br3)=0.9 cross=1 from=46000p to=47100p
.meas tran tl_s0_45 when v(xdut.s0)=0.9 cross=last from=46000p to=47100p
.meas tran tf_s0_45 when v(xdut.s0)=0.9 cross=1 from=46000p to=47100p
.meas tran tl_s1_45 when v(xdut.s1)=0.9 cross=last from=46000p to=47100p
.meas tran tf_s1_45 when v(xdut.s1)=0.9 cross=1 from=46000p to=47100p
.meas tran tl_s2_45 when v(xdut.s2)=0.9 cross=last from=46000p to=47100p
.meas tran tf_s2_45 when v(xdut.s2)=0.9 cross=1 from=46000p to=47100p
.meas tran tl_s3_45 when v(xdut.s3)=0.9 cross=last from=46000p to=47100p
.meas tran tf_s3_45 when v(xdut.s3)=0.9 cross=1 from=46000p to=47100p
.meas tran tl_c4_45 when v(xdut.c4)=0.9 cross=last from=46000p to=47100p
.meas tran tf_c4_45 when v(xdut.c4)=0.9 cross=1 from=46000p to=47100p
.meas tran tq_ar0_46 when v(xdut.ar0)=0.9 cross=1 from=47000p to=48100p
.meas tran tq_ar1_46 when v(xdut.ar1)=0.9 cross=1 from=47000p to=48100p
.meas tran tq_br2_46 when v(xdut.br2)=0.9 cross=1 from=47000p to=48100p
.meas tran tq_br3_46 when v(xdut.br3)=0.9 cross=1 from=47000p to=48100p
.meas tran tq_cr_46 when v(xdut.cr)=0.9 cross=1 from=47000p to=48100p
.meas tran tl_s0_46 when v(xdut.s0)=0.9 cross=last from=47000p to=48100p
.meas tran tf_s0_46 when v(xdut.s0)=0.9 cross=1 from=47000p to=48100p
.meas tran tl_s1_46 when v(xdut.s1)=0.9 cross=last from=47000p to=48100p
.meas tran tf_s1_46 when v(xdut.s1)=0.9 cross=1 from=47000p to=48100p
.meas tran tl_s2_46 when v(xdut.s2)=0.9 cross=last from=47000p to=48100p
.meas tran tf_s2_46 when v(xdut.s2)=0.9 cross=1 from=47000p to=48100p
.meas tran tl_s3_46 when v(xdut.s3)=0.9 cross=last from=47000p to=48100p
.meas tran tf_s3_46 when v(xdut.s3)=0.9 cross=1 from=47000p to=48100p
.meas tran tl_c4_46 when v(xdut.c4)=0.9 cross=last from=47000p to=48100p
.meas tran tf_c4_46 when v(xdut.c4)=0.9 cross=1 from=47000p to=48100p
.meas tran tq_ar1_47 when v(xdut.ar1)=0.9 cross=1 from=48000p to=49100p
.meas tran tq_br0_47 when v(xdut.br0)=0.9 cross=1 from=48000p to=49100p
.meas tran tq_cr_47 when v(xdut.cr)=0.9 cross=1 from=48000p to=49100p
.meas tran tl_s0_47 when v(xdut.s0)=0.9 cross=last from=48000p to=49100p
.meas tran tf_s0_47 when v(xdut.s0)=0.9 cross=1 from=48000p to=49100p
.meas tran tl_s1_47 when v(xdut.s1)=0.9 cross=last from=48000p to=49100p
.meas tran tf_s1_47 when v(xdut.s1)=0.9 cross=1 from=48000p to=49100p
.meas tran tl_s2_47 when v(xdut.s2)=0.9 cross=last from=48000p to=49100p
.meas tran tf_s2_47 when v(xdut.s2)=0.9 cross=1 from=48000p to=49100p
.meas tran tl_s3_47 when v(xdut.s3)=0.9 cross=last from=48000p to=49100p
.meas tran tf_s3_47 when v(xdut.s3)=0.9 cross=1 from=48000p to=49100p
.meas tran tl_c4_47 when v(xdut.c4)=0.9 cross=last from=48000p to=49100p
.meas tran tf_c4_47 when v(xdut.c4)=0.9 cross=1 from=48000p to=49100p
.meas tran tq_ar2_48 when v(xdut.ar2)=0.9 cross=1 from=49000p to=50100p
.meas tran tq_br0_48 when v(xdut.br0)=0.9 cross=1 from=49000p to=50100p
.meas tran tq_br3_48 when v(xdut.br3)=0.9 cross=1 from=49000p to=50100p
.meas tran tl_s0_48 when v(xdut.s0)=0.9 cross=last from=49000p to=50100p
.meas tran tf_s0_48 when v(xdut.s0)=0.9 cross=1 from=49000p to=50100p
.meas tran tl_s1_48 when v(xdut.s1)=0.9 cross=last from=49000p to=50100p
.meas tran tf_s1_48 when v(xdut.s1)=0.9 cross=1 from=49000p to=50100p
.meas tran tl_s2_48 when v(xdut.s2)=0.9 cross=last from=49000p to=50100p
.meas tran tf_s2_48 when v(xdut.s2)=0.9 cross=1 from=49000p to=50100p
.meas tran tl_s3_48 when v(xdut.s3)=0.9 cross=last from=49000p to=50100p
.meas tran tf_s3_48 when v(xdut.s3)=0.9 cross=1 from=49000p to=50100p
.meas tran tl_c4_48 when v(xdut.c4)=0.9 cross=last from=49000p to=50100p
.meas tran tf_c4_48 when v(xdut.c4)=0.9 cross=1 from=49000p to=50100p
.meas tran tq_ar0_49 when v(xdut.ar0)=0.9 cross=1 from=50000p to=51100p
.meas tran tq_ar2_49 when v(xdut.ar2)=0.9 cross=1 from=50000p to=51100p
.meas tran tq_br1_49 when v(xdut.br1)=0.9 cross=1 from=50000p to=51100p
.meas tran tq_br3_49 when v(xdut.br3)=0.9 cross=1 from=50000p to=51100p
.meas tran tl_s0_49 when v(xdut.s0)=0.9 cross=last from=50000p to=51100p
.meas tran tf_s0_49 when v(xdut.s0)=0.9 cross=1 from=50000p to=51100p
.meas tran tl_s1_49 when v(xdut.s1)=0.9 cross=last from=50000p to=51100p
.meas tran tf_s1_49 when v(xdut.s1)=0.9 cross=1 from=50000p to=51100p
.meas tran tl_s2_49 when v(xdut.s2)=0.9 cross=last from=50000p to=51100p
.meas tran tf_s2_49 when v(xdut.s2)=0.9 cross=1 from=50000p to=51100p
.meas tran tl_s3_49 when v(xdut.s3)=0.9 cross=last from=50000p to=51100p
.meas tran tf_s3_49 when v(xdut.s3)=0.9 cross=1 from=50000p to=51100p
.meas tran tl_c4_49 when v(xdut.c4)=0.9 cross=last from=50000p to=51100p
.meas tran tf_c4_49 when v(xdut.c4)=0.9 cross=1 from=50000p to=51100p
.meas tran tq_br1_50 when v(xdut.br1)=0.9 cross=1 from=51000p to=52100p
.meas tran tq_br2_50 when v(xdut.br2)=0.9 cross=1 from=51000p to=52100p
.meas tran tq_br3_50 when v(xdut.br3)=0.9 cross=1 from=51000p to=52100p
.meas tran tq_cr_50 when v(xdut.cr)=0.9 cross=1 from=51000p to=52100p
.meas tran tl_s0_50 when v(xdut.s0)=0.9 cross=last from=51000p to=52100p
.meas tran tf_s0_50 when v(xdut.s0)=0.9 cross=1 from=51000p to=52100p
.meas tran tl_s1_50 when v(xdut.s1)=0.9 cross=last from=51000p to=52100p
.meas tran tf_s1_50 when v(xdut.s1)=0.9 cross=1 from=51000p to=52100p
.meas tran tl_s2_50 when v(xdut.s2)=0.9 cross=last from=51000p to=52100p
.meas tran tf_s2_50 when v(xdut.s2)=0.9 cross=1 from=51000p to=52100p
.meas tran tl_s3_50 when v(xdut.s3)=0.9 cross=last from=51000p to=52100p
.meas tran tf_s3_50 when v(xdut.s3)=0.9 cross=1 from=51000p to=52100p
.meas tran tl_c4_50 when v(xdut.c4)=0.9 cross=last from=51000p to=52100p
.meas tran tf_c4_50 when v(xdut.c4)=0.9 cross=1 from=51000p to=52100p
.meas tran tq_ar1_51 when v(xdut.ar1)=0.9 cross=1 from=52000p to=53100p
.meas tran tq_ar2_51 when v(xdut.ar2)=0.9 cross=1 from=52000p to=53100p
.meas tran tq_ar3_51 when v(xdut.ar3)=0.9 cross=1 from=52000p to=53100p
.meas tran tq_br3_51 when v(xdut.br3)=0.9 cross=1 from=52000p to=53100p
.meas tran tl_s0_51 when v(xdut.s0)=0.9 cross=last from=52000p to=53100p
.meas tran tf_s0_51 when v(xdut.s0)=0.9 cross=1 from=52000p to=53100p
.meas tran tl_s1_51 when v(xdut.s1)=0.9 cross=last from=52000p to=53100p
.meas tran tf_s1_51 when v(xdut.s1)=0.9 cross=1 from=52000p to=53100p
.meas tran tl_s2_51 when v(xdut.s2)=0.9 cross=last from=52000p to=53100p
.meas tran tf_s2_51 when v(xdut.s2)=0.9 cross=1 from=52000p to=53100p
.meas tran tl_s3_51 when v(xdut.s3)=0.9 cross=last from=52000p to=53100p
.meas tran tf_s3_51 when v(xdut.s3)=0.9 cross=1 from=52000p to=53100p
.meas tran tl_c4_51 when v(xdut.c4)=0.9 cross=last from=52000p to=53100p
.meas tran tf_c4_51 when v(xdut.c4)=0.9 cross=1 from=52000p to=53100p
.meas tran tq_ar0_52 when v(xdut.ar0)=0.9 cross=1 from=53000p to=54100p
.meas tran tq_br1_52 when v(xdut.br1)=0.9 cross=1 from=53000p to=54100p
.meas tran tq_br2_52 when v(xdut.br2)=0.9 cross=1 from=53000p to=54100p
.meas tran tq_br3_52 when v(xdut.br3)=0.9 cross=1 from=53000p to=54100p
.meas tran tl_s0_52 when v(xdut.s0)=0.9 cross=last from=53000p to=54100p
.meas tran tf_s0_52 when v(xdut.s0)=0.9 cross=1 from=53000p to=54100p
.meas tran tl_s1_52 when v(xdut.s1)=0.9 cross=last from=53000p to=54100p
.meas tran tf_s1_52 when v(xdut.s1)=0.9 cross=1 from=53000p to=54100p
.meas tran tl_s2_52 when v(xdut.s2)=0.9 cross=last from=53000p to=54100p
.meas tran tf_s2_52 when v(xdut.s2)=0.9 cross=1 from=53000p to=54100p
.meas tran tl_s3_52 when v(xdut.s3)=0.9 cross=last from=53000p to=54100p
.meas tran tf_s3_52 when v(xdut.s3)=0.9 cross=1 from=53000p to=54100p
.meas tran tl_c4_52 when v(xdut.c4)=0.9 cross=last from=53000p to=54100p
.meas tran tf_c4_52 when v(xdut.c4)=0.9 cross=1 from=53000p to=54100p
.meas tran tq_ar0_53 when v(xdut.ar0)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_ar2_53 when v(xdut.ar2)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_ar3_53 when v(xdut.ar3)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_br1_53 when v(xdut.br1)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_br3_53 when v(xdut.br3)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_cr_53 when v(xdut.cr)=0.9 cross=1 from=54000p to=55100p
.meas tran tl_s0_53 when v(xdut.s0)=0.9 cross=last from=54000p to=55100p
.meas tran tf_s0_53 when v(xdut.s0)=0.9 cross=1 from=54000p to=55100p
.meas tran tl_s1_53 when v(xdut.s1)=0.9 cross=last from=54000p to=55100p
.meas tran tf_s1_53 when v(xdut.s1)=0.9 cross=1 from=54000p to=55100p
.meas tran tl_s2_53 when v(xdut.s2)=0.9 cross=last from=54000p to=55100p
.meas tran tf_s2_53 when v(xdut.s2)=0.9 cross=1 from=54000p to=55100p
.meas tran tl_s3_53 when v(xdut.s3)=0.9 cross=last from=54000p to=55100p
.meas tran tf_s3_53 when v(xdut.s3)=0.9 cross=1 from=54000p to=55100p
.meas tran tl_c4_53 when v(xdut.c4)=0.9 cross=last from=54000p to=55100p
.meas tran tf_c4_53 when v(xdut.c4)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_ar0_54 when v(xdut.ar0)=0.9 cross=1 from=55000p to=56100p
.meas tran tq_ar1_54 when v(xdut.ar1)=0.9 cross=1 from=55000p to=56100p
.meas tran tq_br0_54 when v(xdut.br0)=0.9 cross=1 from=55000p to=56100p
.meas tran tq_br3_54 when v(xdut.br3)=0.9 cross=1 from=55000p to=56100p
.meas tran tq_cr_54 when v(xdut.cr)=0.9 cross=1 from=55000p to=56100p
.meas tran tl_s0_54 when v(xdut.s0)=0.9 cross=last from=55000p to=56100p
.meas tran tf_s0_54 when v(xdut.s0)=0.9 cross=1 from=55000p to=56100p
.meas tran tl_s1_54 when v(xdut.s1)=0.9 cross=last from=55000p to=56100p
.meas tran tf_s1_54 when v(xdut.s1)=0.9 cross=1 from=55000p to=56100p
.meas tran tl_s2_54 when v(xdut.s2)=0.9 cross=last from=55000p to=56100p
.meas tran tf_s2_54 when v(xdut.s2)=0.9 cross=1 from=55000p to=56100p
.meas tran tl_s3_54 when v(xdut.s3)=0.9 cross=last from=55000p to=56100p
.meas tran tf_s3_54 when v(xdut.s3)=0.9 cross=1 from=55000p to=56100p
.meas tran tl_c4_54 when v(xdut.c4)=0.9 cross=last from=55000p to=56100p
.meas tran tf_c4_54 when v(xdut.c4)=0.9 cross=1 from=55000p to=56100p
.meas tran tq_ar1_55 when v(xdut.ar1)=0.9 cross=1 from=56000p to=57100p
.meas tran tq_br0_55 when v(xdut.br0)=0.9 cross=1 from=56000p to=57100p
.meas tran tq_br2_55 when v(xdut.br2)=0.9 cross=1 from=56000p to=57100p
.meas tran tq_br3_55 when v(xdut.br3)=0.9 cross=1 from=56000p to=57100p
.meas tran tq_cr_55 when v(xdut.cr)=0.9 cross=1 from=56000p to=57100p
.meas tran tl_s0_55 when v(xdut.s0)=0.9 cross=last from=56000p to=57100p
.meas tran tf_s0_55 when v(xdut.s0)=0.9 cross=1 from=56000p to=57100p
.meas tran tl_s1_55 when v(xdut.s1)=0.9 cross=last from=56000p to=57100p
.meas tran tf_s1_55 when v(xdut.s1)=0.9 cross=1 from=56000p to=57100p
.meas tran tl_s2_55 when v(xdut.s2)=0.9 cross=last from=56000p to=57100p
.meas tran tf_s2_55 when v(xdut.s2)=0.9 cross=1 from=56000p to=57100p
.meas tran tl_s3_55 when v(xdut.s3)=0.9 cross=last from=56000p to=57100p
.meas tran tf_s3_55 when v(xdut.s3)=0.9 cross=1 from=56000p to=57100p
.meas tran tl_c4_55 when v(xdut.c4)=0.9 cross=last from=56000p to=57100p
.meas tran tf_c4_55 when v(xdut.c4)=0.9 cross=1 from=56000p to=57100p
.meas tran tq_ar1_56 when v(xdut.ar1)=0.9 cross=1 from=57000p to=58100p
.meas tran tq_ar2_56 when v(xdut.ar2)=0.9 cross=1 from=57000p to=58100p
.meas tran tq_ar3_56 when v(xdut.ar3)=0.9 cross=1 from=57000p to=58100p
.meas tran tq_br0_56 when v(xdut.br0)=0.9 cross=1 from=57000p to=58100p
.meas tran tq_br1_56 when v(xdut.br1)=0.9 cross=1 from=57000p to=58100p
.meas tran tq_br2_56 when v(xdut.br2)=0.9 cross=1 from=57000p to=58100p
.meas tran tq_br3_56 when v(xdut.br3)=0.9 cross=1 from=57000p to=58100p
.meas tran tq_cr_56 when v(xdut.cr)=0.9 cross=1 from=57000p to=58100p
.meas tran tl_s0_56 when v(xdut.s0)=0.9 cross=last from=57000p to=58100p
.meas tran tf_s0_56 when v(xdut.s0)=0.9 cross=1 from=57000p to=58100p
.meas tran tl_s1_56 when v(xdut.s1)=0.9 cross=last from=57000p to=58100p
.meas tran tf_s1_56 when v(xdut.s1)=0.9 cross=1 from=57000p to=58100p
.meas tran tl_s2_56 when v(xdut.s2)=0.9 cross=last from=57000p to=58100p
.meas tran tf_s2_56 when v(xdut.s2)=0.9 cross=1 from=57000p to=58100p
.meas tran tl_s3_56 when v(xdut.s3)=0.9 cross=last from=57000p to=58100p
.meas tran tf_s3_56 when v(xdut.s3)=0.9 cross=1 from=57000p to=58100p
.meas tran tl_c4_56 when v(xdut.c4)=0.9 cross=last from=57000p to=58100p
.meas tran tf_c4_56 when v(xdut.c4)=0.9 cross=1 from=57000p to=58100p
.meas tran tq_ar0_57 when v(xdut.ar0)=0.9 cross=1 from=58000p to=59100p
.meas tran tq_ar3_57 when v(xdut.ar3)=0.9 cross=1 from=58000p to=59100p
.meas tran tq_br1_57 when v(xdut.br1)=0.9 cross=1 from=58000p to=59100p
.meas tran tq_cr_57 when v(xdut.cr)=0.9 cross=1 from=58000p to=59100p
.meas tran tl_s0_57 when v(xdut.s0)=0.9 cross=last from=58000p to=59100p
.meas tran tf_s0_57 when v(xdut.s0)=0.9 cross=1 from=58000p to=59100p
.meas tran tl_s1_57 when v(xdut.s1)=0.9 cross=last from=58000p to=59100p
.meas tran tf_s1_57 when v(xdut.s1)=0.9 cross=1 from=58000p to=59100p
.meas tran tl_s2_57 when v(xdut.s2)=0.9 cross=last from=58000p to=59100p
.meas tran tf_s2_57 when v(xdut.s2)=0.9 cross=1 from=58000p to=59100p
.meas tran tl_s3_57 when v(xdut.s3)=0.9 cross=last from=58000p to=59100p
.meas tran tf_s3_57 when v(xdut.s3)=0.9 cross=1 from=58000p to=59100p
.meas tran tl_c4_57 when v(xdut.c4)=0.9 cross=last from=58000p to=59100p
.meas tran tf_c4_57 when v(xdut.c4)=0.9 cross=1 from=58000p to=59100p
.meas tran tq_ar3_58 when v(xdut.ar3)=0.9 cross=1 from=59000p to=60100p
.meas tran tq_br1_58 when v(xdut.br1)=0.9 cross=1 from=59000p to=60100p
.meas tran tq_br2_58 when v(xdut.br2)=0.9 cross=1 from=59000p to=60100p
.meas tran tq_cr_58 when v(xdut.cr)=0.9 cross=1 from=59000p to=60100p
.meas tran tl_s0_58 when v(xdut.s0)=0.9 cross=last from=59000p to=60100p
.meas tran tf_s0_58 when v(xdut.s0)=0.9 cross=1 from=59000p to=60100p
.meas tran tl_s1_58 when v(xdut.s1)=0.9 cross=last from=59000p to=60100p
.meas tran tf_s1_58 when v(xdut.s1)=0.9 cross=1 from=59000p to=60100p
.meas tran tl_s2_58 when v(xdut.s2)=0.9 cross=last from=59000p to=60100p
.meas tran tf_s2_58 when v(xdut.s2)=0.9 cross=1 from=59000p to=60100p
.meas tran tl_s3_58 when v(xdut.s3)=0.9 cross=last from=59000p to=60100p
.meas tran tf_s3_58 when v(xdut.s3)=0.9 cross=1 from=59000p to=60100p
.meas tran tl_c4_58 when v(xdut.c4)=0.9 cross=last from=59000p to=60100p
.meas tran tf_c4_58 when v(xdut.c4)=0.9 cross=1 from=59000p to=60100p
.meas tran tq_ar0_59 when v(xdut.ar0)=0.9 cross=1 from=60000p to=61100p
.meas tran tq_ar1_59 when v(xdut.ar1)=0.9 cross=1 from=60000p to=61100p
.meas tran tq_br1_59 when v(xdut.br1)=0.9 cross=1 from=60000p to=61100p
.meas tran tq_br2_59 when v(xdut.br2)=0.9 cross=1 from=60000p to=61100p
.meas tran tq_cr_59 when v(xdut.cr)=0.9 cross=1 from=60000p to=61100p
.meas tran tl_s0_59 when v(xdut.s0)=0.9 cross=last from=60000p to=61100p
.meas tran tf_s0_59 when v(xdut.s0)=0.9 cross=1 from=60000p to=61100p
.meas tran tl_s1_59 when v(xdut.s1)=0.9 cross=last from=60000p to=61100p
.meas tran tf_s1_59 when v(xdut.s1)=0.9 cross=1 from=60000p to=61100p
.meas tran tl_s2_59 when v(xdut.s2)=0.9 cross=last from=60000p to=61100p
.meas tran tf_s2_59 when v(xdut.s2)=0.9 cross=1 from=60000p to=61100p
.meas tran tl_s3_59 when v(xdut.s3)=0.9 cross=last from=60000p to=61100p
.meas tran tf_s3_59 when v(xdut.s3)=0.9 cross=1 from=60000p to=61100p
.meas tran tl_c4_59 when v(xdut.c4)=0.9 cross=last from=60000p to=61100p
.meas tran tf_c4_59 when v(xdut.c4)=0.9 cross=1 from=60000p to=61100p
.meas tran tq_ar0_60 when v(xdut.ar0)=0.9 cross=1 from=61000p to=62100p
.meas tran tq_ar2_60 when v(xdut.ar2)=0.9 cross=1 from=61000p to=62100p
.meas tran tq_ar3_60 when v(xdut.ar3)=0.9 cross=1 from=61000p to=62100p
.meas tran tq_br0_60 when v(xdut.br0)=0.9 cross=1 from=61000p to=62100p
.meas tran tq_br1_60 when v(xdut.br1)=0.9 cross=1 from=61000p to=62100p
.meas tran tq_cr_60 when v(xdut.cr)=0.9 cross=1 from=61000p to=62100p
.meas tran tl_s0_60 when v(xdut.s0)=0.9 cross=last from=61000p to=62100p
.meas tran tf_s0_60 when v(xdut.s0)=0.9 cross=1 from=61000p to=62100p
.meas tran tl_s1_60 when v(xdut.s1)=0.9 cross=last from=61000p to=62100p
.meas tran tf_s1_60 when v(xdut.s1)=0.9 cross=1 from=61000p to=62100p
.meas tran tl_s2_60 when v(xdut.s2)=0.9 cross=last from=61000p to=62100p
.meas tran tf_s2_60 when v(xdut.s2)=0.9 cross=1 from=61000p to=62100p
.meas tran tl_s3_60 when v(xdut.s3)=0.9 cross=last from=61000p to=62100p
.meas tran tf_s3_60 when v(xdut.s3)=0.9 cross=1 from=61000p to=62100p
.meas tran tl_c4_60 when v(xdut.c4)=0.9 cross=last from=61000p to=62100p
.meas tran tf_c4_60 when v(xdut.c4)=0.9 cross=1 from=61000p to=62100p
.meas tran tq_ar1_61 when v(xdut.ar1)=0.9 cross=1 from=62000p to=63100p
.meas tran tq_ar3_61 when v(xdut.ar3)=0.9 cross=1 from=62000p to=63100p
.meas tran tq_br0_61 when v(xdut.br0)=0.9 cross=1 from=62000p to=63100p
.meas tran tq_cr_61 when v(xdut.cr)=0.9 cross=1 from=62000p to=63100p
.meas tran tl_s0_61 when v(xdut.s0)=0.9 cross=last from=62000p to=63100p
.meas tran tf_s0_61 when v(xdut.s0)=0.9 cross=1 from=62000p to=63100p
.meas tran tl_s1_61 when v(xdut.s1)=0.9 cross=last from=62000p to=63100p
.meas tran tf_s1_61 when v(xdut.s1)=0.9 cross=1 from=62000p to=63100p
.meas tran tl_s2_61 when v(xdut.s2)=0.9 cross=last from=62000p to=63100p
.meas tran tf_s2_61 when v(xdut.s2)=0.9 cross=1 from=62000p to=63100p
.meas tran tl_s3_61 when v(xdut.s3)=0.9 cross=last from=62000p to=63100p
.meas tran tf_s3_61 when v(xdut.s3)=0.9 cross=1 from=62000p to=63100p
.meas tran tl_c4_61 when v(xdut.c4)=0.9 cross=last from=62000p to=63100p
.meas tran tf_c4_61 when v(xdut.c4)=0.9 cross=1 from=62000p to=63100p
.meas tran tq_ar3_62 when v(xdut.ar3)=0.9 cross=1 from=63000p to=64100p
.meas tran tq_cr_62 when v(xdut.cr)=0.9 cross=1 from=63000p to=64100p
.meas tran tl_s0_62 when v(xdut.s0)=0.9 cross=last from=63000p to=64100p
.meas tran tf_s0_62 when v(xdut.s0)=0.9 cross=1 from=63000p to=64100p
.meas tran tl_s1_62 when v(xdut.s1)=0.9 cross=last from=63000p to=64100p
.meas tran tf_s1_62 when v(xdut.s1)=0.9 cross=1 from=63000p to=64100p
.meas tran tl_s2_62 when v(xdut.s2)=0.9 cross=last from=63000p to=64100p
.meas tran tf_s2_62 when v(xdut.s2)=0.9 cross=1 from=63000p to=64100p
.meas tran tl_s3_62 when v(xdut.s3)=0.9 cross=last from=63000p to=64100p
.meas tran tf_s3_62 when v(xdut.s3)=0.9 cross=1 from=63000p to=64100p
.meas tran tl_c4_62 when v(xdut.c4)=0.9 cross=last from=63000p to=64100p
.meas tran tf_c4_62 when v(xdut.c4)=0.9 cross=1 from=63000p to=64100p
.meas tran tq_br0_63 when v(xdut.br0)=0.9 cross=1 from=64000p to=65100p
.meas tran tq_br1_63 when v(xdut.br1)=0.9 cross=1 from=64000p to=65100p
.meas tran tq_cr_63 when v(xdut.cr)=0.9 cross=1 from=64000p to=65100p
.meas tran tl_s0_63 when v(xdut.s0)=0.9 cross=last from=64000p to=65100p
.meas tran tf_s0_63 when v(xdut.s0)=0.9 cross=1 from=64000p to=65100p
.meas tran tl_s1_63 when v(xdut.s1)=0.9 cross=last from=64000p to=65100p
.meas tran tf_s1_63 when v(xdut.s1)=0.9 cross=1 from=64000p to=65100p
.meas tran tl_s2_63 when v(xdut.s2)=0.9 cross=last from=64000p to=65100p
.meas tran tf_s2_63 when v(xdut.s2)=0.9 cross=1 from=64000p to=65100p
.meas tran tl_s3_63 when v(xdut.s3)=0.9 cross=last from=64000p to=65100p
.meas tran tf_s3_63 when v(xdut.s3)=0.9 cross=1 from=64000p to=65100p
.meas tran tl_c4_63 when v(xdut.c4)=0.9 cross=last from=64000p to=65100p
.meas tran tf_c4_63 when v(xdut.c4)=0.9 cross=1 from=64000p to=65100p
.meas tran tq_ar1_64 when v(xdut.ar1)=0.9 cross=1 from=65000p to=66100p
.meas tran tq_ar3_64 when v(xdut.ar3)=0.9 cross=1 from=65000p to=66100p
.meas tran tq_br0_64 when v(xdut.br0)=0.9 cross=1 from=65000p to=66100p
.meas tran tq_br2_64 when v(xdut.br2)=0.9 cross=1 from=65000p to=66100p
.meas tran tl_s0_64 when v(xdut.s0)=0.9 cross=last from=65000p to=66100p
.meas tran tf_s0_64 when v(xdut.s0)=0.9 cross=1 from=65000p to=66100p
.meas tran tl_s1_64 when v(xdut.s1)=0.9 cross=last from=65000p to=66100p
.meas tran tf_s1_64 when v(xdut.s1)=0.9 cross=1 from=65000p to=66100p
.meas tran tl_s2_64 when v(xdut.s2)=0.9 cross=last from=65000p to=66100p
.meas tran tf_s2_64 when v(xdut.s2)=0.9 cross=1 from=65000p to=66100p
.meas tran tl_s3_64 when v(xdut.s3)=0.9 cross=last from=65000p to=66100p
.meas tran tf_s3_64 when v(xdut.s3)=0.9 cross=1 from=65000p to=66100p
.meas tran tl_c4_64 when v(xdut.c4)=0.9 cross=last from=65000p to=66100p
.meas tran tf_c4_64 when v(xdut.c4)=0.9 cross=1 from=65000p to=66100p
.meas tran tq_ar2_65 when v(xdut.ar2)=0.9 cross=1 from=66000p to=67100p
.meas tran tq_br1_65 when v(xdut.br1)=0.9 cross=1 from=66000p to=67100p
.meas tran tq_cr_65 when v(xdut.cr)=0.9 cross=1 from=66000p to=67100p
.meas tran tl_s0_65 when v(xdut.s0)=0.9 cross=last from=66000p to=67100p
.meas tran tf_s0_65 when v(xdut.s0)=0.9 cross=1 from=66000p to=67100p
.meas tran tl_s1_65 when v(xdut.s1)=0.9 cross=last from=66000p to=67100p
.meas tran tf_s1_65 when v(xdut.s1)=0.9 cross=1 from=66000p to=67100p
.meas tran tl_s2_65 when v(xdut.s2)=0.9 cross=last from=66000p to=67100p
.meas tran tf_s2_65 when v(xdut.s2)=0.9 cross=1 from=66000p to=67100p
.meas tran tl_s3_65 when v(xdut.s3)=0.9 cross=last from=66000p to=67100p
.meas tran tf_s3_65 when v(xdut.s3)=0.9 cross=1 from=66000p to=67100p
.meas tran tl_c4_65 when v(xdut.c4)=0.9 cross=last from=66000p to=67100p
.meas tran tf_c4_65 when v(xdut.c4)=0.9 cross=1 from=66000p to=67100p
.meas tran tq_ar1_66 when v(xdut.ar1)=0.9 cross=1 from=67000p to=68100p
.meas tran tq_ar2_66 when v(xdut.ar2)=0.9 cross=1 from=67000p to=68100p
.meas tran tq_ar3_66 when v(xdut.ar3)=0.9 cross=1 from=67000p to=68100p
.meas tran tq_br0_66 when v(xdut.br0)=0.9 cross=1 from=67000p to=68100p
.meas tran tq_br2_66 when v(xdut.br2)=0.9 cross=1 from=67000p to=68100p
.meas tran tl_s0_66 when v(xdut.s0)=0.9 cross=last from=67000p to=68100p
.meas tran tf_s0_66 when v(xdut.s0)=0.9 cross=1 from=67000p to=68100p
.meas tran tl_s1_66 when v(xdut.s1)=0.9 cross=last from=67000p to=68100p
.meas tran tf_s1_66 when v(xdut.s1)=0.9 cross=1 from=67000p to=68100p
.meas tran tl_s2_66 when v(xdut.s2)=0.9 cross=last from=67000p to=68100p
.meas tran tf_s2_66 when v(xdut.s2)=0.9 cross=1 from=67000p to=68100p
.meas tran tl_s3_66 when v(xdut.s3)=0.9 cross=last from=67000p to=68100p
.meas tran tf_s3_66 when v(xdut.s3)=0.9 cross=1 from=67000p to=68100p
.meas tran tl_c4_66 when v(xdut.c4)=0.9 cross=last from=67000p to=68100p
.meas tran tf_c4_66 when v(xdut.c4)=0.9 cross=1 from=67000p to=68100p
.meas tran tq_ar0_67 when v(xdut.ar0)=0.9 cross=1 from=68000p to=69100p
.meas tran tq_ar2_67 when v(xdut.ar2)=0.9 cross=1 from=68000p to=69100p
.meas tran tq_ar3_67 when v(xdut.ar3)=0.9 cross=1 from=68000p to=69100p
.meas tran tq_br0_67 when v(xdut.br0)=0.9 cross=1 from=68000p to=69100p
.meas tran tq_cr_67 when v(xdut.cr)=0.9 cross=1 from=68000p to=69100p
.meas tran tl_s0_67 when v(xdut.s0)=0.9 cross=last from=68000p to=69100p
.meas tran tf_s0_67 when v(xdut.s0)=0.9 cross=1 from=68000p to=69100p
.meas tran tl_s1_67 when v(xdut.s1)=0.9 cross=last from=68000p to=69100p
.meas tran tf_s1_67 when v(xdut.s1)=0.9 cross=1 from=68000p to=69100p
.meas tran tl_s2_67 when v(xdut.s2)=0.9 cross=last from=68000p to=69100p
.meas tran tf_s2_67 when v(xdut.s2)=0.9 cross=1 from=68000p to=69100p
.meas tran tl_s3_67 when v(xdut.s3)=0.9 cross=last from=68000p to=69100p
.meas tran tf_s3_67 when v(xdut.s3)=0.9 cross=1 from=68000p to=69100p
.meas tran tl_c4_67 when v(xdut.c4)=0.9 cross=last from=68000p to=69100p
.meas tran tf_c4_67 when v(xdut.c4)=0.9 cross=1 from=68000p to=69100p
.meas tran tq_ar1_68 when v(xdut.ar1)=0.9 cross=1 from=69000p to=70100p
.meas tran tq_ar2_68 when v(xdut.ar2)=0.9 cross=1 from=69000p to=70100p
.meas tran tq_br2_68 when v(xdut.br2)=0.9 cross=1 from=69000p to=70100p
.meas tran tq_cr_68 when v(xdut.cr)=0.9 cross=1 from=69000p to=70100p
.meas tran tl_s0_68 when v(xdut.s0)=0.9 cross=last from=69000p to=70100p
.meas tran tf_s0_68 when v(xdut.s0)=0.9 cross=1 from=69000p to=70100p
.meas tran tl_s1_68 when v(xdut.s1)=0.9 cross=last from=69000p to=70100p
.meas tran tf_s1_68 when v(xdut.s1)=0.9 cross=1 from=69000p to=70100p
.meas tran tl_s2_68 when v(xdut.s2)=0.9 cross=last from=69000p to=70100p
.meas tran tf_s2_68 when v(xdut.s2)=0.9 cross=1 from=69000p to=70100p
.meas tran tl_s3_68 when v(xdut.s3)=0.9 cross=last from=69000p to=70100p
.meas tran tf_s3_68 when v(xdut.s3)=0.9 cross=1 from=69000p to=70100p
.meas tran tl_c4_68 when v(xdut.c4)=0.9 cross=last from=69000p to=70100p
.meas tran tf_c4_68 when v(xdut.c4)=0.9 cross=1 from=69000p to=70100p
.meas tran tq_ar1_69 when v(xdut.ar1)=0.9 cross=1 from=70000p to=71100p
.meas tran tq_ar3_69 when v(xdut.ar3)=0.9 cross=1 from=70000p to=71100p
.meas tran tq_cr_69 when v(xdut.cr)=0.9 cross=1 from=70000p to=71100p
.meas tran tl_s0_69 when v(xdut.s0)=0.9 cross=last from=70000p to=71100p
.meas tran tf_s0_69 when v(xdut.s0)=0.9 cross=1 from=70000p to=71100p
.meas tran tl_s1_69 when v(xdut.s1)=0.9 cross=last from=70000p to=71100p
.meas tran tf_s1_69 when v(xdut.s1)=0.9 cross=1 from=70000p to=71100p
.meas tran tl_s2_69 when v(xdut.s2)=0.9 cross=last from=70000p to=71100p
.meas tran tf_s2_69 when v(xdut.s2)=0.9 cross=1 from=70000p to=71100p
.meas tran tl_s3_69 when v(xdut.s3)=0.9 cross=last from=70000p to=71100p
.meas tran tf_s3_69 when v(xdut.s3)=0.9 cross=1 from=70000p to=71100p
.meas tran tl_c4_69 when v(xdut.c4)=0.9 cross=last from=70000p to=71100p
.meas tran tf_c4_69 when v(xdut.c4)=0.9 cross=1 from=70000p to=71100p
.meas tran tq_ar0_70 when v(xdut.ar0)=0.9 cross=1 from=71000p to=72100p
.meas tran tq_ar1_70 when v(xdut.ar1)=0.9 cross=1 from=71000p to=72100p
.meas tran tq_ar2_70 when v(xdut.ar2)=0.9 cross=1 from=71000p to=72100p
.meas tran tq_br0_70 when v(xdut.br0)=0.9 cross=1 from=71000p to=72100p
.meas tran tq_br1_70 when v(xdut.br1)=0.9 cross=1 from=71000p to=72100p
.meas tran tq_br2_70 when v(xdut.br2)=0.9 cross=1 from=71000p to=72100p
.meas tran tl_s0_70 when v(xdut.s0)=0.9 cross=last from=71000p to=72100p
.meas tran tf_s0_70 when v(xdut.s0)=0.9 cross=1 from=71000p to=72100p
.meas tran tl_s1_70 when v(xdut.s1)=0.9 cross=last from=71000p to=72100p
.meas tran tf_s1_70 when v(xdut.s1)=0.9 cross=1 from=71000p to=72100p
.meas tran tl_s2_70 when v(xdut.s2)=0.9 cross=last from=71000p to=72100p
.meas tran tf_s2_70 when v(xdut.s2)=0.9 cross=1 from=71000p to=72100p
.meas tran tl_s3_70 when v(xdut.s3)=0.9 cross=last from=71000p to=72100p
.meas tran tf_s3_70 when v(xdut.s3)=0.9 cross=1 from=71000p to=72100p
.meas tran tl_c4_70 when v(xdut.c4)=0.9 cross=last from=71000p to=72100p
.meas tran tf_c4_70 when v(xdut.c4)=0.9 cross=1 from=71000p to=72100p
.meas tran tq_ar2_71 when v(xdut.ar2)=0.9 cross=1 from=72000p to=73100p
.meas tran tq_br2_71 when v(xdut.br2)=0.9 cross=1 from=72000p to=73100p
.meas tran tl_s0_71 when v(xdut.s0)=0.9 cross=last from=72000p to=73100p
.meas tran tf_s0_71 when v(xdut.s0)=0.9 cross=1 from=72000p to=73100p
.meas tran tl_s1_71 when v(xdut.s1)=0.9 cross=last from=72000p to=73100p
.meas tran tf_s1_71 when v(xdut.s1)=0.9 cross=1 from=72000p to=73100p
.meas tran tl_s2_71 when v(xdut.s2)=0.9 cross=last from=72000p to=73100p
.meas tran tf_s2_71 when v(xdut.s2)=0.9 cross=1 from=72000p to=73100p
.meas tran tl_s3_71 when v(xdut.s3)=0.9 cross=last from=72000p to=73100p
.meas tran tf_s3_71 when v(xdut.s3)=0.9 cross=1 from=72000p to=73100p
.meas tran tl_c4_71 when v(xdut.c4)=0.9 cross=last from=72000p to=73100p
.meas tran tf_c4_71 when v(xdut.c4)=0.9 cross=1 from=72000p to=73100p
.meas tran tq_br0_72 when v(xdut.br0)=0.9 cross=1 from=73000p to=74100p
.meas tran tq_br1_72 when v(xdut.br1)=0.9 cross=1 from=73000p to=74100p
.meas tran tq_br2_72 when v(xdut.br2)=0.9 cross=1 from=73000p to=74100p
.meas tran tq_br3_72 when v(xdut.br3)=0.9 cross=1 from=73000p to=74100p
.meas tran tl_s0_72 when v(xdut.s0)=0.9 cross=last from=73000p to=74100p
.meas tran tf_s0_72 when v(xdut.s0)=0.9 cross=1 from=73000p to=74100p
.meas tran tl_s1_72 when v(xdut.s1)=0.9 cross=last from=73000p to=74100p
.meas tran tf_s1_72 when v(xdut.s1)=0.9 cross=1 from=73000p to=74100p
.meas tran tl_s2_72 when v(xdut.s2)=0.9 cross=last from=73000p to=74100p
.meas tran tf_s2_72 when v(xdut.s2)=0.9 cross=1 from=73000p to=74100p
.meas tran tl_s3_72 when v(xdut.s3)=0.9 cross=last from=73000p to=74100p
.meas tran tf_s3_72 when v(xdut.s3)=0.9 cross=1 from=73000p to=74100p
.meas tran tl_c4_72 when v(xdut.c4)=0.9 cross=last from=73000p to=74100p
.meas tran tf_c4_72 when v(xdut.c4)=0.9 cross=1 from=73000p to=74100p
.meas tran tq_ar0_73 when v(xdut.ar0)=0.9 cross=1 from=74000p to=75100p
.meas tran tq_ar3_73 when v(xdut.ar3)=0.9 cross=1 from=74000p to=75100p
.meas tran tq_br0_73 when v(xdut.br0)=0.9 cross=1 from=74000p to=75100p
.meas tran tq_br1_73 when v(xdut.br1)=0.9 cross=1 from=74000p to=75100p
.meas tran tq_cr_73 when v(xdut.cr)=0.9 cross=1 from=74000p to=75100p
.meas tran tl_s0_73 when v(xdut.s0)=0.9 cross=last from=74000p to=75100p
.meas tran tf_s0_73 when v(xdut.s0)=0.9 cross=1 from=74000p to=75100p
.meas tran tl_s1_73 when v(xdut.s1)=0.9 cross=last from=74000p to=75100p
.meas tran tf_s1_73 when v(xdut.s1)=0.9 cross=1 from=74000p to=75100p
.meas tran tl_s2_73 when v(xdut.s2)=0.9 cross=last from=74000p to=75100p
.meas tran tf_s2_73 when v(xdut.s2)=0.9 cross=1 from=74000p to=75100p
.meas tran tl_s3_73 when v(xdut.s3)=0.9 cross=last from=74000p to=75100p
.meas tran tf_s3_73 when v(xdut.s3)=0.9 cross=1 from=74000p to=75100p
.meas tran tl_c4_73 when v(xdut.c4)=0.9 cross=last from=74000p to=75100p
.meas tran tf_c4_73 when v(xdut.c4)=0.9 cross=1 from=74000p to=75100p
.meas tran tq_ar3_74 when v(xdut.ar3)=0.9 cross=1 from=75000p to=76100p
.meas tran tq_br0_74 when v(xdut.br0)=0.9 cross=1 from=75000p to=76100p
.meas tran tq_br1_74 when v(xdut.br1)=0.9 cross=1 from=75000p to=76100p
.meas tran tq_cr_74 when v(xdut.cr)=0.9 cross=1 from=75000p to=76100p
.meas tran tl_s0_74 when v(xdut.s0)=0.9 cross=last from=75000p to=76100p
.meas tran tf_s0_74 when v(xdut.s0)=0.9 cross=1 from=75000p to=76100p
.meas tran tl_s1_74 when v(xdut.s1)=0.9 cross=last from=75000p to=76100p
.meas tran tf_s1_74 when v(xdut.s1)=0.9 cross=1 from=75000p to=76100p
.meas tran tl_s2_74 when v(xdut.s2)=0.9 cross=last from=75000p to=76100p
.meas tran tf_s2_74 when v(xdut.s2)=0.9 cross=1 from=75000p to=76100p
.meas tran tl_s3_74 when v(xdut.s3)=0.9 cross=last from=75000p to=76100p
.meas tran tf_s3_74 when v(xdut.s3)=0.9 cross=1 from=75000p to=76100p
.meas tran tl_c4_74 when v(xdut.c4)=0.9 cross=last from=75000p to=76100p
.meas tran tf_c4_74 when v(xdut.c4)=0.9 cross=1 from=75000p to=76100p
.meas tran tq_ar0_75 when v(xdut.ar0)=0.9 cross=1 from=76000p to=77100p
.meas tran tq_ar1_75 when v(xdut.ar1)=0.9 cross=1 from=76000p to=77100p
.meas tran tq_br2_75 when v(xdut.br2)=0.9 cross=1 from=76000p to=77100p
.meas tran tq_cr_75 when v(xdut.cr)=0.9 cross=1 from=76000p to=77100p
.meas tran tl_s0_75 when v(xdut.s0)=0.9 cross=last from=76000p to=77100p
.meas tran tf_s0_75 when v(xdut.s0)=0.9 cross=1 from=76000p to=77100p
.meas tran tl_s1_75 when v(xdut.s1)=0.9 cross=last from=76000p to=77100p
.meas tran tf_s1_75 when v(xdut.s1)=0.9 cross=1 from=76000p to=77100p
.meas tran tl_s2_75 when v(xdut.s2)=0.9 cross=last from=76000p to=77100p
.meas tran tf_s2_75 when v(xdut.s2)=0.9 cross=1 from=76000p to=77100p
.meas tran tl_s3_75 when v(xdut.s3)=0.9 cross=last from=76000p to=77100p
.meas tran tf_s3_75 when v(xdut.s3)=0.9 cross=1 from=76000p to=77100p
.meas tran tl_c4_75 when v(xdut.c4)=0.9 cross=last from=76000p to=77100p
.meas tran tf_c4_75 when v(xdut.c4)=0.9 cross=1 from=76000p to=77100p
.meas tran tq_ar1_76 when v(xdut.ar1)=0.9 cross=1 from=77000p to=78100p
.meas tran tq_ar2_76 when v(xdut.ar2)=0.9 cross=1 from=77000p to=78100p
.meas tran tq_ar3_76 when v(xdut.ar3)=0.9 cross=1 from=77000p to=78100p
.meas tran tq_br0_76 when v(xdut.br0)=0.9 cross=1 from=77000p to=78100p
.meas tran tq_cr_76 when v(xdut.cr)=0.9 cross=1 from=77000p to=78100p
.meas tran tl_s0_76 when v(xdut.s0)=0.9 cross=last from=77000p to=78100p
.meas tran tf_s0_76 when v(xdut.s0)=0.9 cross=1 from=77000p to=78100p
.meas tran tl_s1_76 when v(xdut.s1)=0.9 cross=last from=77000p to=78100p
.meas tran tf_s1_76 when v(xdut.s1)=0.9 cross=1 from=77000p to=78100p
.meas tran tl_s2_76 when v(xdut.s2)=0.9 cross=last from=77000p to=78100p
.meas tran tf_s2_76 when v(xdut.s2)=0.9 cross=1 from=77000p to=78100p
.meas tran tl_s3_76 when v(xdut.s3)=0.9 cross=last from=77000p to=78100p
.meas tran tf_s3_76 when v(xdut.s3)=0.9 cross=1 from=77000p to=78100p
.meas tran tl_c4_76 when v(xdut.c4)=0.9 cross=last from=77000p to=78100p
.meas tran tf_c4_76 when v(xdut.c4)=0.9 cross=1 from=77000p to=78100p
.meas tran tq_ar2_77 when v(xdut.ar2)=0.9 cross=1 from=78000p to=79100p
.meas tran tq_ar3_77 when v(xdut.ar3)=0.9 cross=1 from=78000p to=79100p
.meas tran tq_br2_77 when v(xdut.br2)=0.9 cross=1 from=78000p to=79100p
.meas tran tq_cr_77 when v(xdut.cr)=0.9 cross=1 from=78000p to=79100p
.meas tran tl_s0_77 when v(xdut.s0)=0.9 cross=last from=78000p to=79100p
.meas tran tf_s0_77 when v(xdut.s0)=0.9 cross=1 from=78000p to=79100p
.meas tran tl_s1_77 when v(xdut.s1)=0.9 cross=last from=78000p to=79100p
.meas tran tf_s1_77 when v(xdut.s1)=0.9 cross=1 from=78000p to=79100p
.meas tran tl_s2_77 when v(xdut.s2)=0.9 cross=last from=78000p to=79100p
.meas tran tf_s2_77 when v(xdut.s2)=0.9 cross=1 from=78000p to=79100p
.meas tran tl_s3_77 when v(xdut.s3)=0.9 cross=last from=78000p to=79100p
.meas tran tf_s3_77 when v(xdut.s3)=0.9 cross=1 from=78000p to=79100p
.meas tran tl_c4_77 when v(xdut.c4)=0.9 cross=last from=78000p to=79100p
.meas tran tf_c4_77 when v(xdut.c4)=0.9 cross=1 from=78000p to=79100p
.meas tran tq_ar0_78 when v(xdut.ar0)=0.9 cross=1 from=79000p to=80100p
.meas tran tq_ar1_78 when v(xdut.ar1)=0.9 cross=1 from=79000p to=80100p
.meas tran tq_br1_78 when v(xdut.br1)=0.9 cross=1 from=79000p to=80100p
.meas tran tq_br2_78 when v(xdut.br2)=0.9 cross=1 from=79000p to=80100p
.meas tran tq_br3_78 when v(xdut.br3)=0.9 cross=1 from=79000p to=80100p
.meas tran tl_s0_78 when v(xdut.s0)=0.9 cross=last from=79000p to=80100p
.meas tran tf_s0_78 when v(xdut.s0)=0.9 cross=1 from=79000p to=80100p
.meas tran tl_s1_78 when v(xdut.s1)=0.9 cross=last from=79000p to=80100p
.meas tran tf_s1_78 when v(xdut.s1)=0.9 cross=1 from=79000p to=80100p
.meas tran tl_s2_78 when v(xdut.s2)=0.9 cross=last from=79000p to=80100p
.meas tran tf_s2_78 when v(xdut.s2)=0.9 cross=1 from=79000p to=80100p
.meas tran tl_s3_78 when v(xdut.s3)=0.9 cross=last from=79000p to=80100p
.meas tran tf_s3_78 when v(xdut.s3)=0.9 cross=1 from=79000p to=80100p
.meas tran tl_c4_78 when v(xdut.c4)=0.9 cross=last from=79000p to=80100p
.meas tran tf_c4_78 when v(xdut.c4)=0.9 cross=1 from=79000p to=80100p
.meas tran tq_ar2_79 when v(xdut.ar2)=0.9 cross=1 from=80000p to=81100p
.meas tran tq_ar3_79 when v(xdut.ar3)=0.9 cross=1 from=80000p to=81100p
.meas tran tq_br1_79 when v(xdut.br1)=0.9 cross=1 from=80000p to=81100p
.meas tran tq_cr_79 when v(xdut.cr)=0.9 cross=1 from=80000p to=81100p
.meas tran tl_s0_79 when v(xdut.s0)=0.9 cross=last from=80000p to=81100p
.meas tran tf_s0_79 when v(xdut.s0)=0.9 cross=1 from=80000p to=81100p
.meas tran tl_s1_79 when v(xdut.s1)=0.9 cross=last from=80000p to=81100p
.meas tran tf_s1_79 when v(xdut.s1)=0.9 cross=1 from=80000p to=81100p
.meas tran tl_s2_79 when v(xdut.s2)=0.9 cross=last from=80000p to=81100p
.meas tran tf_s2_79 when v(xdut.s2)=0.9 cross=1 from=80000p to=81100p
.meas tran tl_s3_79 when v(xdut.s3)=0.9 cross=last from=80000p to=81100p
.meas tran tf_s3_79 when v(xdut.s3)=0.9 cross=1 from=80000p to=81100p
.meas tran tl_c4_79 when v(xdut.c4)=0.9 cross=last from=80000p to=81100p
.meas tran tf_c4_79 when v(xdut.c4)=0.9 cross=1 from=80000p to=81100p
.meas tran tq_ar0_80 when v(xdut.ar0)=0.9 cross=1 from=81000p to=82100p
.meas tran tq_br0_80 when v(xdut.br0)=0.9 cross=1 from=81000p to=82100p
.meas tran tq_cr_80 when v(xdut.cr)=0.9 cross=1 from=81000p to=82100p
.meas tran tl_s0_80 when v(xdut.s0)=0.9 cross=last from=81000p to=82100p
.meas tran tf_s0_80 when v(xdut.s0)=0.9 cross=1 from=81000p to=82100p
.meas tran tl_s1_80 when v(xdut.s1)=0.9 cross=last from=81000p to=82100p
.meas tran tf_s1_80 when v(xdut.s1)=0.9 cross=1 from=81000p to=82100p
.meas tran tl_s2_80 when v(xdut.s2)=0.9 cross=last from=81000p to=82100p
.meas tran tf_s2_80 when v(xdut.s2)=0.9 cross=1 from=81000p to=82100p
.meas tran tl_s3_80 when v(xdut.s3)=0.9 cross=last from=81000p to=82100p
.meas tran tf_s3_80 when v(xdut.s3)=0.9 cross=1 from=81000p to=82100p
.meas tran tl_c4_80 when v(xdut.c4)=0.9 cross=last from=81000p to=82100p
.meas tran tf_c4_80 when v(xdut.c4)=0.9 cross=1 from=81000p to=82100p
.meas tran tq_ar0_81 when v(xdut.ar0)=0.9 cross=1 from=82000p to=83100p
.meas tran tq_br3_81 when v(xdut.br3)=0.9 cross=1 from=82000p to=83100p
.meas tran tl_s0_81 when v(xdut.s0)=0.9 cross=last from=82000p to=83100p
.meas tran tf_s0_81 when v(xdut.s0)=0.9 cross=1 from=82000p to=83100p
.meas tran tl_s1_81 when v(xdut.s1)=0.9 cross=last from=82000p to=83100p
.meas tran tf_s1_81 when v(xdut.s1)=0.9 cross=1 from=82000p to=83100p
.meas tran tl_s2_81 when v(xdut.s2)=0.9 cross=last from=82000p to=83100p
.meas tran tf_s2_81 when v(xdut.s2)=0.9 cross=1 from=82000p to=83100p
.meas tran tl_s3_81 when v(xdut.s3)=0.9 cross=last from=82000p to=83100p
.meas tran tf_s3_81 when v(xdut.s3)=0.9 cross=1 from=82000p to=83100p
.meas tran tl_c4_81 when v(xdut.c4)=0.9 cross=last from=82000p to=83100p
.meas tran tf_c4_81 when v(xdut.c4)=0.9 cross=1 from=82000p to=83100p
.meas tran tq_ar2_82 when v(xdut.ar2)=0.9 cross=1 from=83000p to=84100p
.meas tran tq_ar3_82 when v(xdut.ar3)=0.9 cross=1 from=83000p to=84100p
.meas tran tq_br0_82 when v(xdut.br0)=0.9 cross=1 from=83000p to=84100p
.meas tran tq_br1_82 when v(xdut.br1)=0.9 cross=1 from=83000p to=84100p
.meas tran tq_br3_82 when v(xdut.br3)=0.9 cross=1 from=83000p to=84100p
.meas tran tq_cr_82 when v(xdut.cr)=0.9 cross=1 from=83000p to=84100p
.meas tran tl_s0_82 when v(xdut.s0)=0.9 cross=last from=83000p to=84100p
.meas tran tf_s0_82 when v(xdut.s0)=0.9 cross=1 from=83000p to=84100p
.meas tran tl_s1_82 when v(xdut.s1)=0.9 cross=last from=83000p to=84100p
.meas tran tf_s1_82 when v(xdut.s1)=0.9 cross=1 from=83000p to=84100p
.meas tran tl_s2_82 when v(xdut.s2)=0.9 cross=last from=83000p to=84100p
.meas tran tf_s2_82 when v(xdut.s2)=0.9 cross=1 from=83000p to=84100p
.meas tran tl_s3_82 when v(xdut.s3)=0.9 cross=last from=83000p to=84100p
.meas tran tf_s3_82 when v(xdut.s3)=0.9 cross=1 from=83000p to=84100p
.meas tran tl_c4_82 when v(xdut.c4)=0.9 cross=last from=83000p to=84100p
.meas tran tf_c4_82 when v(xdut.c4)=0.9 cross=1 from=83000p to=84100p
.meas tran tq_ar0_83 when v(xdut.ar0)=0.9 cross=1 from=84000p to=85100p
.meas tran tq_ar1_83 when v(xdut.ar1)=0.9 cross=1 from=84000p to=85100p
.meas tran tq_br2_83 when v(xdut.br2)=0.9 cross=1 from=84000p to=85100p
.meas tran tq_cr_83 when v(xdut.cr)=0.9 cross=1 from=84000p to=85100p
.meas tran tl_s0_83 when v(xdut.s0)=0.9 cross=last from=84000p to=85100p
.meas tran tf_s0_83 when v(xdut.s0)=0.9 cross=1 from=84000p to=85100p
.meas tran tl_s1_83 when v(xdut.s1)=0.9 cross=last from=84000p to=85100p
.meas tran tf_s1_83 when v(xdut.s1)=0.9 cross=1 from=84000p to=85100p
.meas tran tl_s2_83 when v(xdut.s2)=0.9 cross=last from=84000p to=85100p
.meas tran tf_s2_83 when v(xdut.s2)=0.9 cross=1 from=84000p to=85100p
.meas tran tl_s3_83 when v(xdut.s3)=0.9 cross=last from=84000p to=85100p
.meas tran tf_s3_83 when v(xdut.s3)=0.9 cross=1 from=84000p to=85100p
.meas tran tl_c4_83 when v(xdut.c4)=0.9 cross=last from=84000p to=85100p
.meas tran tf_c4_83 when v(xdut.c4)=0.9 cross=1 from=84000p to=85100p
.meas tran tq_ar1_84 when v(xdut.ar1)=0.9 cross=1 from=85000p to=86100p
.meas tran tq_ar3_84 when v(xdut.ar3)=0.9 cross=1 from=85000p to=86100p
.meas tran tl_s0_84 when v(xdut.s0)=0.9 cross=last from=85000p to=86100p
.meas tran tf_s0_84 when v(xdut.s0)=0.9 cross=1 from=85000p to=86100p
.meas tran tl_s1_84 when v(xdut.s1)=0.9 cross=last from=85000p to=86100p
.meas tran tf_s1_84 when v(xdut.s1)=0.9 cross=1 from=85000p to=86100p
.meas tran tl_s2_84 when v(xdut.s2)=0.9 cross=last from=85000p to=86100p
.meas tran tf_s2_84 when v(xdut.s2)=0.9 cross=1 from=85000p to=86100p
.meas tran tl_s3_84 when v(xdut.s3)=0.9 cross=last from=85000p to=86100p
.meas tran tf_s3_84 when v(xdut.s3)=0.9 cross=1 from=85000p to=86100p
.meas tran tl_c4_84 when v(xdut.c4)=0.9 cross=last from=85000p to=86100p
.meas tran tf_c4_84 when v(xdut.c4)=0.9 cross=1 from=85000p to=86100p
.meas tran tq_ar2_85 when v(xdut.ar2)=0.9 cross=1 from=86000p to=87100p
.meas tran tq_br1_85 when v(xdut.br1)=0.9 cross=1 from=86000p to=87100p
.meas tran tq_br2_85 when v(xdut.br2)=0.9 cross=1 from=86000p to=87100p
.meas tran tq_br3_85 when v(xdut.br3)=0.9 cross=1 from=86000p to=87100p
.meas tran tl_s0_85 when v(xdut.s0)=0.9 cross=last from=86000p to=87100p
.meas tran tf_s0_85 when v(xdut.s0)=0.9 cross=1 from=86000p to=87100p
.meas tran tl_s1_85 when v(xdut.s1)=0.9 cross=last from=86000p to=87100p
.meas tran tf_s1_85 when v(xdut.s1)=0.9 cross=1 from=86000p to=87100p
.meas tran tl_s2_85 when v(xdut.s2)=0.9 cross=last from=86000p to=87100p
.meas tran tf_s2_85 when v(xdut.s2)=0.9 cross=1 from=86000p to=87100p
.meas tran tl_s3_85 when v(xdut.s3)=0.9 cross=last from=86000p to=87100p
.meas tran tf_s3_85 when v(xdut.s3)=0.9 cross=1 from=86000p to=87100p
.meas tran tl_c4_85 when v(xdut.c4)=0.9 cross=last from=86000p to=87100p
.meas tran tf_c4_85 when v(xdut.c4)=0.9 cross=1 from=86000p to=87100p
.meas tran tq_ar3_86 when v(xdut.ar3)=0.9 cross=1 from=87000p to=88100p
.meas tran tq_br0_86 when v(xdut.br0)=0.9 cross=1 from=87000p to=88100p
.meas tran tq_br1_86 when v(xdut.br1)=0.9 cross=1 from=87000p to=88100p
.meas tran tq_br2_86 when v(xdut.br2)=0.9 cross=1 from=87000p to=88100p
.meas tran tl_s0_86 when v(xdut.s0)=0.9 cross=last from=87000p to=88100p
.meas tran tf_s0_86 when v(xdut.s0)=0.9 cross=1 from=87000p to=88100p
.meas tran tl_s1_86 when v(xdut.s1)=0.9 cross=last from=87000p to=88100p
.meas tran tf_s1_86 when v(xdut.s1)=0.9 cross=1 from=87000p to=88100p
.meas tran tl_s2_86 when v(xdut.s2)=0.9 cross=last from=87000p to=88100p
.meas tran tf_s2_86 when v(xdut.s2)=0.9 cross=1 from=87000p to=88100p
.meas tran tl_s3_86 when v(xdut.s3)=0.9 cross=last from=87000p to=88100p
.meas tran tf_s3_86 when v(xdut.s3)=0.9 cross=1 from=87000p to=88100p
.meas tran tl_c4_86 when v(xdut.c4)=0.9 cross=last from=87000p to=88100p
.meas tran tf_c4_86 when v(xdut.c4)=0.9 cross=1 from=87000p to=88100p
.meas tran tq_ar0_87 when v(xdut.ar0)=0.9 cross=1 from=88000p to=89100p
.meas tran tq_ar2_87 when v(xdut.ar2)=0.9 cross=1 from=88000p to=89100p
.meas tran tq_br0_87 when v(xdut.br0)=0.9 cross=1 from=88000p to=89100p
.meas tran tl_s0_87 when v(xdut.s0)=0.9 cross=last from=88000p to=89100p
.meas tran tf_s0_87 when v(xdut.s0)=0.9 cross=1 from=88000p to=89100p
.meas tran tl_s1_87 when v(xdut.s1)=0.9 cross=last from=88000p to=89100p
.meas tran tf_s1_87 when v(xdut.s1)=0.9 cross=1 from=88000p to=89100p
.meas tran tl_s2_87 when v(xdut.s2)=0.9 cross=last from=88000p to=89100p
.meas tran tf_s2_87 when v(xdut.s2)=0.9 cross=1 from=88000p to=89100p
.meas tran tl_s3_87 when v(xdut.s3)=0.9 cross=last from=88000p to=89100p
.meas tran tf_s3_87 when v(xdut.s3)=0.9 cross=1 from=88000p to=89100p
.meas tran tl_c4_87 when v(xdut.c4)=0.9 cross=last from=88000p to=89100p
.meas tran tf_c4_87 when v(xdut.c4)=0.9 cross=1 from=88000p to=89100p
.meas tran tq_ar0_88 when v(xdut.ar0)=0.9 cross=1 from=89000p to=90100p
.meas tran tq_ar1_88 when v(xdut.ar1)=0.9 cross=1 from=89000p to=90100p
.meas tran tq_ar2_88 when v(xdut.ar2)=0.9 cross=1 from=89000p to=90100p
.meas tran tq_ar3_88 when v(xdut.ar3)=0.9 cross=1 from=89000p to=90100p
.meas tran tq_br1_88 when v(xdut.br1)=0.9 cross=1 from=89000p to=90100p
.meas tran tq_br2_88 when v(xdut.br2)=0.9 cross=1 from=89000p to=90100p
.meas tran tq_br3_88 when v(xdut.br3)=0.9 cross=1 from=89000p to=90100p
.meas tran tq_cr_88 when v(xdut.cr)=0.9 cross=1 from=89000p to=90100p
.meas tran tl_s0_88 when v(xdut.s0)=0.9 cross=last from=89000p to=90100p
.meas tran tf_s0_88 when v(xdut.s0)=0.9 cross=1 from=89000p to=90100p
.meas tran tl_s1_88 when v(xdut.s1)=0.9 cross=last from=89000p to=90100p
.meas tran tf_s1_88 when v(xdut.s1)=0.9 cross=1 from=89000p to=90100p
.meas tran tl_s2_88 when v(xdut.s2)=0.9 cross=last from=89000p to=90100p
.meas tran tf_s2_88 when v(xdut.s2)=0.9 cross=1 from=89000p to=90100p
.meas tran tl_s3_88 when v(xdut.s3)=0.9 cross=last from=89000p to=90100p
.meas tran tf_s3_88 when v(xdut.s3)=0.9 cross=1 from=89000p to=90100p
.meas tran tl_c4_88 when v(xdut.c4)=0.9 cross=last from=89000p to=90100p
.meas tran tf_c4_88 when v(xdut.c4)=0.9 cross=1 from=89000p to=90100p
.meas tran tq_ar0_89 when v(xdut.ar0)=0.9 cross=1 from=90000p to=91100p
.meas tran tq_ar1_89 when v(xdut.ar1)=0.9 cross=1 from=90000p to=91100p
.meas tran tq_ar2_89 when v(xdut.ar2)=0.9 cross=1 from=90000p to=91100p
.meas tran tq_br1_89 when v(xdut.br1)=0.9 cross=1 from=90000p to=91100p
.meas tran tq_br3_89 when v(xdut.br3)=0.9 cross=1 from=90000p to=91100p
.meas tran tq_cr_89 when v(xdut.cr)=0.9 cross=1 from=90000p to=91100p
.meas tran tl_s0_89 when v(xdut.s0)=0.9 cross=last from=90000p to=91100p
.meas tran tf_s0_89 when v(xdut.s0)=0.9 cross=1 from=90000p to=91100p
.meas tran tl_s1_89 when v(xdut.s1)=0.9 cross=last from=90000p to=91100p
.meas tran tf_s1_89 when v(xdut.s1)=0.9 cross=1 from=90000p to=91100p
.meas tran tl_s2_89 when v(xdut.s2)=0.9 cross=last from=90000p to=91100p
.meas tran tf_s2_89 when v(xdut.s2)=0.9 cross=1 from=90000p to=91100p
.meas tran tl_s3_89 when v(xdut.s3)=0.9 cross=last from=90000p to=91100p
.meas tran tf_s3_89 when v(xdut.s3)=0.9 cross=1 from=90000p to=91100p
.meas tran tl_c4_89 when v(xdut.c4)=0.9 cross=last from=90000p to=91100p
.meas tran tf_c4_89 when v(xdut.c4)=0.9 cross=1 from=90000p to=91100p
.meas tran tq_ar1_90 when v(xdut.ar1)=0.9 cross=1 from=91000p to=92100p
.meas tran tq_ar2_90 when v(xdut.ar2)=0.9 cross=1 from=91000p to=92100p
.meas tran tq_ar3_90 when v(xdut.ar3)=0.9 cross=1 from=91000p to=92100p
.meas tran tq_br0_90 when v(xdut.br0)=0.9 cross=1 from=91000p to=92100p
.meas tran tq_br2_90 when v(xdut.br2)=0.9 cross=1 from=91000p to=92100p
.meas tran tq_cr_90 when v(xdut.cr)=0.9 cross=1 from=91000p to=92100p
.meas tran tl_s0_90 when v(xdut.s0)=0.9 cross=last from=91000p to=92100p
.meas tran tf_s0_90 when v(xdut.s0)=0.9 cross=1 from=91000p to=92100p
.meas tran tl_s1_90 when v(xdut.s1)=0.9 cross=last from=91000p to=92100p
.meas tran tf_s1_90 when v(xdut.s1)=0.9 cross=1 from=91000p to=92100p
.meas tran tl_s2_90 when v(xdut.s2)=0.9 cross=last from=91000p to=92100p
.meas tran tf_s2_90 when v(xdut.s2)=0.9 cross=1 from=91000p to=92100p
.meas tran tl_s3_90 when v(xdut.s3)=0.9 cross=last from=91000p to=92100p
.meas tran tf_s3_90 when v(xdut.s3)=0.9 cross=1 from=91000p to=92100p
.meas tran tl_c4_90 when v(xdut.c4)=0.9 cross=last from=91000p to=92100p
.meas tran tf_c4_90 when v(xdut.c4)=0.9 cross=1 from=91000p to=92100p
.meas tran tq_br1_91 when v(xdut.br1)=0.9 cross=1 from=92000p to=93100p
.meas tran tq_br2_91 when v(xdut.br2)=0.9 cross=1 from=92000p to=93100p
.meas tran tq_cr_91 when v(xdut.cr)=0.9 cross=1 from=92000p to=93100p
.meas tran tl_s0_91 when v(xdut.s0)=0.9 cross=last from=92000p to=93100p
.meas tran tf_s0_91 when v(xdut.s0)=0.9 cross=1 from=92000p to=93100p
.meas tran tl_s1_91 when v(xdut.s1)=0.9 cross=last from=92000p to=93100p
.meas tran tf_s1_91 when v(xdut.s1)=0.9 cross=1 from=92000p to=93100p
.meas tran tl_s2_91 when v(xdut.s2)=0.9 cross=last from=92000p to=93100p
.meas tran tf_s2_91 when v(xdut.s2)=0.9 cross=1 from=92000p to=93100p
.meas tran tl_s3_91 when v(xdut.s3)=0.9 cross=last from=92000p to=93100p
.meas tran tf_s3_91 when v(xdut.s3)=0.9 cross=1 from=92000p to=93100p
.meas tran tl_c4_91 when v(xdut.c4)=0.9 cross=last from=92000p to=93100p
.meas tran tf_c4_91 when v(xdut.c4)=0.9 cross=1 from=92000p to=93100p
.meas tran tq_ar1_92 when v(xdut.ar1)=0.9 cross=1 from=93000p to=94100p
.meas tran tq_ar2_92 when v(xdut.ar2)=0.9 cross=1 from=93000p to=94100p
.meas tran tq_ar3_92 when v(xdut.ar3)=0.9 cross=1 from=93000p to=94100p
.meas tran tq_br0_92 when v(xdut.br0)=0.9 cross=1 from=93000p to=94100p
.meas tran tq_br3_92 when v(xdut.br3)=0.9 cross=1 from=93000p to=94100p
.meas tran tl_s0_92 when v(xdut.s0)=0.9 cross=last from=93000p to=94100p
.meas tran tf_s0_92 when v(xdut.s0)=0.9 cross=1 from=93000p to=94100p
.meas tran tl_s1_92 when v(xdut.s1)=0.9 cross=last from=93000p to=94100p
.meas tran tf_s1_92 when v(xdut.s1)=0.9 cross=1 from=93000p to=94100p
.meas tran tl_s2_92 when v(xdut.s2)=0.9 cross=last from=93000p to=94100p
.meas tran tf_s2_92 when v(xdut.s2)=0.9 cross=1 from=93000p to=94100p
.meas tran tl_s3_92 when v(xdut.s3)=0.9 cross=last from=93000p to=94100p
.meas tran tf_s3_92 when v(xdut.s3)=0.9 cross=1 from=93000p to=94100p
.meas tran tl_c4_92 when v(xdut.c4)=0.9 cross=last from=93000p to=94100p
.meas tran tf_c4_92 when v(xdut.c4)=0.9 cross=1 from=93000p to=94100p
.meas tran tq_ar0_93 when v(xdut.ar0)=0.9 cross=1 from=94000p to=95100p
.meas tran tq_ar1_93 when v(xdut.ar1)=0.9 cross=1 from=94000p to=95100p
.meas tran tq_ar2_93 when v(xdut.ar2)=0.9 cross=1 from=94000p to=95100p
.meas tran tq_cr_93 when v(xdut.cr)=0.9 cross=1 from=94000p to=95100p
.meas tran tl_s0_93 when v(xdut.s0)=0.9 cross=last from=94000p to=95100p
.meas tran tf_s0_93 when v(xdut.s0)=0.9 cross=1 from=94000p to=95100p
.meas tran tl_s1_93 when v(xdut.s1)=0.9 cross=last from=94000p to=95100p
.meas tran tf_s1_93 when v(xdut.s1)=0.9 cross=1 from=94000p to=95100p
.meas tran tl_s2_93 when v(xdut.s2)=0.9 cross=last from=94000p to=95100p
.meas tran tf_s2_93 when v(xdut.s2)=0.9 cross=1 from=94000p to=95100p
.meas tran tl_s3_93 when v(xdut.s3)=0.9 cross=last from=94000p to=95100p
.meas tran tf_s3_93 when v(xdut.s3)=0.9 cross=1 from=94000p to=95100p
.meas tran tl_c4_93 when v(xdut.c4)=0.9 cross=last from=94000p to=95100p
.meas tran tf_c4_93 when v(xdut.c4)=0.9 cross=1 from=94000p to=95100p
.meas tran tq_ar0_94 when v(xdut.ar0)=0.9 cross=1 from=95000p to=96100p
.meas tran tq_ar1_94 when v(xdut.ar1)=0.9 cross=1 from=95000p to=96100p
.meas tran tq_ar3_94 when v(xdut.ar3)=0.9 cross=1 from=95000p to=96100p
.meas tran tq_br0_94 when v(xdut.br0)=0.9 cross=1 from=95000p to=96100p
.meas tran tq_br1_94 when v(xdut.br1)=0.9 cross=1 from=95000p to=96100p
.meas tran tq_br2_94 when v(xdut.br2)=0.9 cross=1 from=95000p to=96100p
.meas tran tq_br3_94 when v(xdut.br3)=0.9 cross=1 from=95000p to=96100p
.meas tran tq_cr_94 when v(xdut.cr)=0.9 cross=1 from=95000p to=96100p
.meas tran tl_s0_94 when v(xdut.s0)=0.9 cross=last from=95000p to=96100p
.meas tran tf_s0_94 when v(xdut.s0)=0.9 cross=1 from=95000p to=96100p
.meas tran tl_s1_94 when v(xdut.s1)=0.9 cross=last from=95000p to=96100p
.meas tran tf_s1_94 when v(xdut.s1)=0.9 cross=1 from=95000p to=96100p
.meas tran tl_s2_94 when v(xdut.s2)=0.9 cross=last from=95000p to=96100p
.meas tran tf_s2_94 when v(xdut.s2)=0.9 cross=1 from=95000p to=96100p
.meas tran tl_s3_94 when v(xdut.s3)=0.9 cross=last from=95000p to=96100p
.meas tran tf_s3_94 when v(xdut.s3)=0.9 cross=1 from=95000p to=96100p
.meas tran tl_c4_94 when v(xdut.c4)=0.9 cross=last from=95000p to=96100p
.meas tran tf_c4_94 when v(xdut.c4)=0.9 cross=1 from=95000p to=96100p
.meas tran tq_ar0_95 when v(xdut.ar0)=0.9 cross=1 from=96000p to=97100p
.meas tran tq_ar3_95 when v(xdut.ar3)=0.9 cross=1 from=96000p to=97100p
.meas tran tq_br1_95 when v(xdut.br1)=0.9 cross=1 from=96000p to=97100p
.meas tran tq_br2_95 when v(xdut.br2)=0.9 cross=1 from=96000p to=97100p
.meas tran tq_cr_95 when v(xdut.cr)=0.9 cross=1 from=96000p to=97100p
.meas tran tl_s0_95 when v(xdut.s0)=0.9 cross=last from=96000p to=97100p
.meas tran tf_s0_95 when v(xdut.s0)=0.9 cross=1 from=96000p to=97100p
.meas tran tl_s1_95 when v(xdut.s1)=0.9 cross=last from=96000p to=97100p
.meas tran tf_s1_95 when v(xdut.s1)=0.9 cross=1 from=96000p to=97100p
.meas tran tl_s2_95 when v(xdut.s2)=0.9 cross=last from=96000p to=97100p
.meas tran tf_s2_95 when v(xdut.s2)=0.9 cross=1 from=96000p to=97100p
.meas tran tl_s3_95 when v(xdut.s3)=0.9 cross=last from=96000p to=97100p
.meas tran tf_s3_95 when v(xdut.s3)=0.9 cross=1 from=96000p to=97100p
.meas tran tl_c4_95 when v(xdut.c4)=0.9 cross=last from=96000p to=97100p
.meas tran tf_c4_95 when v(xdut.c4)=0.9 cross=1 from=96000p to=97100p
.meas tran tq_ar0_96 when v(xdut.ar0)=0.9 cross=1 from=97000p to=98100p
.meas tran tq_ar2_96 when v(xdut.ar2)=0.9 cross=1 from=97000p to=98100p
.meas tran tl_s0_96 when v(xdut.s0)=0.9 cross=last from=97000p to=98100p
.meas tran tf_s0_96 when v(xdut.s0)=0.9 cross=1 from=97000p to=98100p
.meas tran tl_s1_96 when v(xdut.s1)=0.9 cross=last from=97000p to=98100p
.meas tran tf_s1_96 when v(xdut.s1)=0.9 cross=1 from=97000p to=98100p
.meas tran tl_s2_96 when v(xdut.s2)=0.9 cross=last from=97000p to=98100p
.meas tran tf_s2_96 when v(xdut.s2)=0.9 cross=1 from=97000p to=98100p
.meas tran tl_s3_96 when v(xdut.s3)=0.9 cross=last from=97000p to=98100p
.meas tran tf_s3_96 when v(xdut.s3)=0.9 cross=1 from=97000p to=98100p
.meas tran tl_c4_96 when v(xdut.c4)=0.9 cross=last from=97000p to=98100p
.meas tran tf_c4_96 when v(xdut.c4)=0.9 cross=1 from=97000p to=98100p
.meas tran tq_ar0_97 when v(xdut.ar0)=0.9 cross=1 from=98000p to=99100p
.meas tran tq_ar1_97 when v(xdut.ar1)=0.9 cross=1 from=98000p to=99100p
.meas tran tl_s0_97 when v(xdut.s0)=0.9 cross=last from=98000p to=99100p
.meas tran tf_s0_97 when v(xdut.s0)=0.9 cross=1 from=98000p to=99100p
.meas tran tl_s1_97 when v(xdut.s1)=0.9 cross=last from=98000p to=99100p
.meas tran tf_s1_97 when v(xdut.s1)=0.9 cross=1 from=98000p to=99100p
.meas tran tl_s2_97 when v(xdut.s2)=0.9 cross=last from=98000p to=99100p
.meas tran tf_s2_97 when v(xdut.s2)=0.9 cross=1 from=98000p to=99100p
.meas tran tl_s3_97 when v(xdut.s3)=0.9 cross=last from=98000p to=99100p
.meas tran tf_s3_97 when v(xdut.s3)=0.9 cross=1 from=98000p to=99100p
.meas tran tl_c4_97 when v(xdut.c4)=0.9 cross=last from=98000p to=99100p
.meas tran tf_c4_97 when v(xdut.c4)=0.9 cross=1 from=98000p to=99100p
.meas tran tq_ar1_98 when v(xdut.ar1)=0.9 cross=1 from=99000p to=100100p
.meas tran tq_ar2_98 when v(xdut.ar2)=0.9 cross=1 from=99000p to=100100p
.meas tran tq_br0_98 when v(xdut.br0)=0.9 cross=1 from=99000p to=100100p
.meas tran tq_br1_98 when v(xdut.br1)=0.9 cross=1 from=99000p to=100100p
.meas tran tq_br2_98 when v(xdut.br2)=0.9 cross=1 from=99000p to=100100p
.meas tran tl_s0_98 when v(xdut.s0)=0.9 cross=last from=99000p to=100100p
.meas tran tf_s0_98 when v(xdut.s0)=0.9 cross=1 from=99000p to=100100p
.meas tran tl_s1_98 when v(xdut.s1)=0.9 cross=last from=99000p to=100100p
.meas tran tf_s1_98 when v(xdut.s1)=0.9 cross=1 from=99000p to=100100p
.meas tran tl_s2_98 when v(xdut.s2)=0.9 cross=last from=99000p to=100100p
.meas tran tf_s2_98 when v(xdut.s2)=0.9 cross=1 from=99000p to=100100p
.meas tran tl_s3_98 when v(xdut.s3)=0.9 cross=last from=99000p to=100100p
.meas tran tf_s3_98 when v(xdut.s3)=0.9 cross=1 from=99000p to=100100p
.meas tran tl_c4_98 when v(xdut.c4)=0.9 cross=last from=99000p to=100100p
.meas tran tf_c4_98 when v(xdut.c4)=0.9 cross=1 from=99000p to=100100p
.meas tran tq_ar1_99 when v(xdut.ar1)=0.9 cross=1 from=100000p to=101100p
.meas tran tq_ar2_99 when v(xdut.ar2)=0.9 cross=1 from=100000p to=101100p
.meas tran tq_ar3_99 when v(xdut.ar3)=0.9 cross=1 from=100000p to=101100p
.meas tran tq_br0_99 when v(xdut.br0)=0.9 cross=1 from=100000p to=101100p
.meas tran tq_br3_99 when v(xdut.br3)=0.9 cross=1 from=100000p to=101100p
.meas tran tl_s0_99 when v(xdut.s0)=0.9 cross=last from=100000p to=101100p
.meas tran tf_s0_99 when v(xdut.s0)=0.9 cross=1 from=100000p to=101100p
.meas tran tl_s1_99 when v(xdut.s1)=0.9 cross=last from=100000p to=101100p
.meas tran tf_s1_99 when v(xdut.s1)=0.9 cross=1 from=100000p to=101100p
.meas tran tl_s2_99 when v(xdut.s2)=0.9 cross=last from=100000p to=101100p
.meas tran tf_s2_99 when v(xdut.s2)=0.9 cross=1 from=100000p to=101100p
.meas tran tl_s3_99 when v(xdut.s3)=0.9 cross=last from=100000p to=101100p
.meas tran tf_s3_99 when v(xdut.s3)=0.9 cross=1 from=100000p to=101100p
.meas tran tl_c4_99 when v(xdut.c4)=0.9 cross=last from=100000p to=101100p
.meas tran tf_c4_99 when v(xdut.c4)=0.9 cross=1 from=100000p to=101100p
.meas tran tq_ar0_100 when v(xdut.ar0)=0.9 cross=1 from=101000p to=102100p
.meas tran tq_br1_100 when v(xdut.br1)=0.9 cross=1 from=101000p to=102100p
.meas tran tl_s0_100 when v(xdut.s0)=0.9 cross=last from=101000p to=102100p
.meas tran tf_s0_100 when v(xdut.s0)=0.9 cross=1 from=101000p to=102100p
.meas tran tl_s1_100 when v(xdut.s1)=0.9 cross=last from=101000p to=102100p
.meas tran tf_s1_100 when v(xdut.s1)=0.9 cross=1 from=101000p to=102100p
.meas tran tl_s2_100 when v(xdut.s2)=0.9 cross=last from=101000p to=102100p
.meas tran tf_s2_100 when v(xdut.s2)=0.9 cross=1 from=101000p to=102100p
.meas tran tl_s3_100 when v(xdut.s3)=0.9 cross=last from=101000p to=102100p
.meas tran tf_s3_100 when v(xdut.s3)=0.9 cross=1 from=101000p to=102100p
.meas tran tl_c4_100 when v(xdut.c4)=0.9 cross=last from=101000p to=102100p
.meas tran tf_c4_100 when v(xdut.c4)=0.9 cross=1 from=101000p to=102100p
.meas tran tq_ar1_101 when v(xdut.ar1)=0.9 cross=1 from=102000p to=103100p
.meas tran tq_ar2_101 when v(xdut.ar2)=0.9 cross=1 from=102000p to=103100p
.meas tran tq_br0_101 when v(xdut.br0)=0.9 cross=1 from=102000p to=103100p
.meas tran tq_br1_101 when v(xdut.br1)=0.9 cross=1 from=102000p to=103100p
.meas tran tq_br3_101 when v(xdut.br3)=0.9 cross=1 from=102000p to=103100p
.meas tran tq_cr_101 when v(xdut.cr)=0.9 cross=1 from=102000p to=103100p
.meas tran tl_s0_101 when v(xdut.s0)=0.9 cross=last from=102000p to=103100p
.meas tran tf_s0_101 when v(xdut.s0)=0.9 cross=1 from=102000p to=103100p
.meas tran tl_s1_101 when v(xdut.s1)=0.9 cross=last from=102000p to=103100p
.meas tran tf_s1_101 when v(xdut.s1)=0.9 cross=1 from=102000p to=103100p
.meas tran tl_s2_101 when v(xdut.s2)=0.9 cross=last from=102000p to=103100p
.meas tran tf_s2_101 when v(xdut.s2)=0.9 cross=1 from=102000p to=103100p
.meas tran tl_s3_101 when v(xdut.s3)=0.9 cross=last from=102000p to=103100p
.meas tran tf_s3_101 when v(xdut.s3)=0.9 cross=1 from=102000p to=103100p
.meas tran tl_c4_101 when v(xdut.c4)=0.9 cross=last from=102000p to=103100p
.meas tran tf_c4_101 when v(xdut.c4)=0.9 cross=1 from=102000p to=103100p
.meas tran tq_ar3_102 when v(xdut.ar3)=0.9 cross=1 from=103000p to=104100p
.meas tran tq_br0_102 when v(xdut.br0)=0.9 cross=1 from=103000p to=104100p
.meas tran tq_br1_102 when v(xdut.br1)=0.9 cross=1 from=103000p to=104100p
.meas tran tq_cr_102 when v(xdut.cr)=0.9 cross=1 from=103000p to=104100p
.meas tran tl_s0_102 when v(xdut.s0)=0.9 cross=last from=103000p to=104100p
.meas tran tf_s0_102 when v(xdut.s0)=0.9 cross=1 from=103000p to=104100p
.meas tran tl_s1_102 when v(xdut.s1)=0.9 cross=last from=103000p to=104100p
.meas tran tf_s1_102 when v(xdut.s1)=0.9 cross=1 from=103000p to=104100p
.meas tran tl_s2_102 when v(xdut.s2)=0.9 cross=last from=103000p to=104100p
.meas tran tf_s2_102 when v(xdut.s2)=0.9 cross=1 from=103000p to=104100p
.meas tran tl_s3_102 when v(xdut.s3)=0.9 cross=last from=103000p to=104100p
.meas tran tf_s3_102 when v(xdut.s3)=0.9 cross=1 from=103000p to=104100p
.meas tran tl_c4_102 when v(xdut.c4)=0.9 cross=last from=103000p to=104100p
.meas tran tf_c4_102 when v(xdut.c4)=0.9 cross=1 from=103000p to=104100p
.meas tran tq_ar0_103 when v(xdut.ar0)=0.9 cross=1 from=104000p to=105100p
.meas tran tq_ar1_103 when v(xdut.ar1)=0.9 cross=1 from=104000p to=105100p
.meas tran tq_ar2_103 when v(xdut.ar2)=0.9 cross=1 from=104000p to=105100p
.meas tran tq_br0_103 when v(xdut.br0)=0.9 cross=1 from=104000p to=105100p
.meas tran tq_br1_103 when v(xdut.br1)=0.9 cross=1 from=104000p to=105100p
.meas tran tq_br3_103 when v(xdut.br3)=0.9 cross=1 from=104000p to=105100p
.meas tran tl_s0_103 when v(xdut.s0)=0.9 cross=last from=104000p to=105100p
.meas tran tf_s0_103 when v(xdut.s0)=0.9 cross=1 from=104000p to=105100p
.meas tran tl_s1_103 when v(xdut.s1)=0.9 cross=last from=104000p to=105100p
.meas tran tf_s1_103 when v(xdut.s1)=0.9 cross=1 from=104000p to=105100p
.meas tran tl_s2_103 when v(xdut.s2)=0.9 cross=last from=104000p to=105100p
.meas tran tf_s2_103 when v(xdut.s2)=0.9 cross=1 from=104000p to=105100p
.meas tran tl_s3_103 when v(xdut.s3)=0.9 cross=last from=104000p to=105100p
.meas tran tf_s3_103 when v(xdut.s3)=0.9 cross=1 from=104000p to=105100p
.meas tran tl_c4_103 when v(xdut.c4)=0.9 cross=last from=104000p to=105100p
.meas tran tf_c4_103 when v(xdut.c4)=0.9 cross=1 from=104000p to=105100p
.meas tran tq_ar1_104 when v(xdut.ar1)=0.9 cross=1 from=105000p to=106100p
.meas tran tq_ar2_104 when v(xdut.ar2)=0.9 cross=1 from=105000p to=106100p
.meas tran tq_ar3_104 when v(xdut.ar3)=0.9 cross=1 from=105000p to=106100p
.meas tran tq_br0_104 when v(xdut.br0)=0.9 cross=1 from=105000p to=106100p
.meas tran tq_br1_104 when v(xdut.br1)=0.9 cross=1 from=105000p to=106100p
.meas tran tq_br2_104 when v(xdut.br2)=0.9 cross=1 from=105000p to=106100p
.meas tran tq_cr_104 when v(xdut.cr)=0.9 cross=1 from=105000p to=106100p
.meas tran tl_s0_104 when v(xdut.s0)=0.9 cross=last from=105000p to=106100p
.meas tran tf_s0_104 when v(xdut.s0)=0.9 cross=1 from=105000p to=106100p
.meas tran tl_s1_104 when v(xdut.s1)=0.9 cross=last from=105000p to=106100p
.meas tran tf_s1_104 when v(xdut.s1)=0.9 cross=1 from=105000p to=106100p
.meas tran tl_s2_104 when v(xdut.s2)=0.9 cross=last from=105000p to=106100p
.meas tran tf_s2_104 when v(xdut.s2)=0.9 cross=1 from=105000p to=106100p
.meas tran tl_s3_104 when v(xdut.s3)=0.9 cross=last from=105000p to=106100p
.meas tran tf_s3_104 when v(xdut.s3)=0.9 cross=1 from=105000p to=106100p
.meas tran tl_c4_104 when v(xdut.c4)=0.9 cross=last from=105000p to=106100p
.meas tran tf_c4_104 when v(xdut.c4)=0.9 cross=1 from=105000p to=106100p
.meas tran tq_ar0_105 when v(xdut.ar0)=0.9 cross=1 from=106000p to=107100p
.meas tran tq_ar1_105 when v(xdut.ar1)=0.9 cross=1 from=106000p to=107100p
.meas tran tq_ar2_105 when v(xdut.ar2)=0.9 cross=1 from=106000p to=107100p
.meas tran tq_br0_105 when v(xdut.br0)=0.9 cross=1 from=106000p to=107100p
.meas tran tq_br1_105 when v(xdut.br1)=0.9 cross=1 from=106000p to=107100p
.meas tran tl_s0_105 when v(xdut.s0)=0.9 cross=last from=106000p to=107100p
.meas tran tf_s0_105 when v(xdut.s0)=0.9 cross=1 from=106000p to=107100p
.meas tran tl_s1_105 when v(xdut.s1)=0.9 cross=last from=106000p to=107100p
.meas tran tf_s1_105 when v(xdut.s1)=0.9 cross=1 from=106000p to=107100p
.meas tran tl_s2_105 when v(xdut.s2)=0.9 cross=last from=106000p to=107100p
.meas tran tf_s2_105 when v(xdut.s2)=0.9 cross=1 from=106000p to=107100p
.meas tran tl_s3_105 when v(xdut.s3)=0.9 cross=last from=106000p to=107100p
.meas tran tf_s3_105 when v(xdut.s3)=0.9 cross=1 from=106000p to=107100p
.meas tran tl_c4_105 when v(xdut.c4)=0.9 cross=last from=106000p to=107100p
.meas tran tf_c4_105 when v(xdut.c4)=0.9 cross=1 from=106000p to=107100p
.meas tran tq_br0_106 when v(xdut.br0)=0.9 cross=1 from=107000p to=108100p
.meas tran tq_cr_106 when v(xdut.cr)=0.9 cross=1 from=107000p to=108100p
.meas tran tl_s0_106 when v(xdut.s0)=0.9 cross=last from=107000p to=108100p
.meas tran tf_s0_106 when v(xdut.s0)=0.9 cross=1 from=107000p to=108100p
.meas tran tl_s1_106 when v(xdut.s1)=0.9 cross=last from=107000p to=108100p
.meas tran tf_s1_106 when v(xdut.s1)=0.9 cross=1 from=107000p to=108100p
.meas tran tl_s2_106 when v(xdut.s2)=0.9 cross=last from=107000p to=108100p
.meas tran tf_s2_106 when v(xdut.s2)=0.9 cross=1 from=107000p to=108100p
.meas tran tl_s3_106 when v(xdut.s3)=0.9 cross=last from=107000p to=108100p
.meas tran tf_s3_106 when v(xdut.s3)=0.9 cross=1 from=107000p to=108100p
.meas tran tl_c4_106 when v(xdut.c4)=0.9 cross=last from=107000p to=108100p
.meas tran tf_c4_106 when v(xdut.c4)=0.9 cross=1 from=107000p to=108100p
.meas tran tq_ar0_107 when v(xdut.ar0)=0.9 cross=1 from=108000p to=109100p
.meas tran tq_ar1_107 when v(xdut.ar1)=0.9 cross=1 from=108000p to=109100p
.meas tran tq_ar3_107 when v(xdut.ar3)=0.9 cross=1 from=108000p to=109100p
.meas tran tq_br0_107 when v(xdut.br0)=0.9 cross=1 from=108000p to=109100p
.meas tran tq_br2_107 when v(xdut.br2)=0.9 cross=1 from=108000p to=109100p
.meas tran tl_s0_107 when v(xdut.s0)=0.9 cross=last from=108000p to=109100p
.meas tran tf_s0_107 when v(xdut.s0)=0.9 cross=1 from=108000p to=109100p
.meas tran tl_s1_107 when v(xdut.s1)=0.9 cross=last from=108000p to=109100p
.meas tran tf_s1_107 when v(xdut.s1)=0.9 cross=1 from=108000p to=109100p
.meas tran tl_s2_107 when v(xdut.s2)=0.9 cross=last from=108000p to=109100p
.meas tran tf_s2_107 when v(xdut.s2)=0.9 cross=1 from=108000p to=109100p
.meas tran tl_s3_107 when v(xdut.s3)=0.9 cross=last from=108000p to=109100p
.meas tran tf_s3_107 when v(xdut.s3)=0.9 cross=1 from=108000p to=109100p
.meas tran tl_c4_107 when v(xdut.c4)=0.9 cross=last from=108000p to=109100p
.meas tran tf_c4_107 when v(xdut.c4)=0.9 cross=1 from=108000p to=109100p
.meas tran tq_ar0_108 when v(xdut.ar0)=0.9 cross=1 from=109000p to=110100p
.meas tran tq_ar1_108 when v(xdut.ar1)=0.9 cross=1 from=109000p to=110100p
.meas tran tq_ar3_108 when v(xdut.ar3)=0.9 cross=1 from=109000p to=110100p
.meas tran tq_br0_108 when v(xdut.br0)=0.9 cross=1 from=109000p to=110100p
.meas tran tq_br3_108 when v(xdut.br3)=0.9 cross=1 from=109000p to=110100p
.meas tran tq_cr_108 when v(xdut.cr)=0.9 cross=1 from=109000p to=110100p
.meas tran tl_s0_108 when v(xdut.s0)=0.9 cross=last from=109000p to=110100p
.meas tran tf_s0_108 when v(xdut.s0)=0.9 cross=1 from=109000p to=110100p
.meas tran tl_s1_108 when v(xdut.s1)=0.9 cross=last from=109000p to=110100p
.meas tran tf_s1_108 when v(xdut.s1)=0.9 cross=1 from=109000p to=110100p
.meas tran tl_s2_108 when v(xdut.s2)=0.9 cross=last from=109000p to=110100p
.meas tran tf_s2_108 when v(xdut.s2)=0.9 cross=1 from=109000p to=110100p
.meas tran tl_s3_108 when v(xdut.s3)=0.9 cross=last from=109000p to=110100p
.meas tran tf_s3_108 when v(xdut.s3)=0.9 cross=1 from=109000p to=110100p
.meas tran tl_c4_108 when v(xdut.c4)=0.9 cross=last from=109000p to=110100p
.meas tran tf_c4_108 when v(xdut.c4)=0.9 cross=1 from=109000p to=110100p
.meas tran tq_ar1_109 when v(xdut.ar1)=0.9 cross=1 from=110000p to=111100p
.meas tran tq_ar2_109 when v(xdut.ar2)=0.9 cross=1 from=110000p to=111100p
.meas tran tq_ar3_109 when v(xdut.ar3)=0.9 cross=1 from=110000p to=111100p
.meas tran tl_s0_109 when v(xdut.s0)=0.9 cross=last from=110000p to=111100p
.meas tran tf_s0_109 when v(xdut.s0)=0.9 cross=1 from=110000p to=111100p
.meas tran tl_s1_109 when v(xdut.s1)=0.9 cross=last from=110000p to=111100p
.meas tran tf_s1_109 when v(xdut.s1)=0.9 cross=1 from=110000p to=111100p
.meas tran tl_s2_109 when v(xdut.s2)=0.9 cross=last from=110000p to=111100p
.meas tran tf_s2_109 when v(xdut.s2)=0.9 cross=1 from=110000p to=111100p
.meas tran tl_s3_109 when v(xdut.s3)=0.9 cross=last from=110000p to=111100p
.meas tran tf_s3_109 when v(xdut.s3)=0.9 cross=1 from=110000p to=111100p
.meas tran tl_c4_109 when v(xdut.c4)=0.9 cross=last from=110000p to=111100p
.meas tran tf_c4_109 when v(xdut.c4)=0.9 cross=1 from=110000p to=111100p
.meas tran tq_ar1_110 when v(xdut.ar1)=0.9 cross=1 from=111000p to=112100p
.meas tran tq_ar2_110 when v(xdut.ar2)=0.9 cross=1 from=111000p to=112100p
.meas tran tq_ar3_110 when v(xdut.ar3)=0.9 cross=1 from=111000p to=112100p
.meas tran tq_br1_110 when v(xdut.br1)=0.9 cross=1 from=111000p to=112100p
.meas tran tl_s0_110 when v(xdut.s0)=0.9 cross=last from=111000p to=112100p
.meas tran tf_s0_110 when v(xdut.s0)=0.9 cross=1 from=111000p to=112100p
.meas tran tl_s1_110 when v(xdut.s1)=0.9 cross=last from=111000p to=112100p
.meas tran tf_s1_110 when v(xdut.s1)=0.9 cross=1 from=111000p to=112100p
.meas tran tl_s2_110 when v(xdut.s2)=0.9 cross=last from=111000p to=112100p
.meas tran tf_s2_110 when v(xdut.s2)=0.9 cross=1 from=111000p to=112100p
.meas tran tl_s3_110 when v(xdut.s3)=0.9 cross=last from=111000p to=112100p
.meas tran tf_s3_110 when v(xdut.s3)=0.9 cross=1 from=111000p to=112100p
.meas tran tl_c4_110 when v(xdut.c4)=0.9 cross=last from=111000p to=112100p
.meas tran tf_c4_110 when v(xdut.c4)=0.9 cross=1 from=111000p to=112100p
.meas tran tq_ar3_111 when v(xdut.ar3)=0.9 cross=1 from=112000p to=113100p
.meas tran tq_br2_111 when v(xdut.br2)=0.9 cross=1 from=112000p to=113100p
.meas tran tq_br3_111 when v(xdut.br3)=0.9 cross=1 from=112000p to=113100p
.meas tran tl_s0_111 when v(xdut.s0)=0.9 cross=last from=112000p to=113100p
.meas tran tf_s0_111 when v(xdut.s0)=0.9 cross=1 from=112000p to=113100p
.meas tran tl_s1_111 when v(xdut.s1)=0.9 cross=last from=112000p to=113100p
.meas tran tf_s1_111 when v(xdut.s1)=0.9 cross=1 from=112000p to=113100p
.meas tran tl_s2_111 when v(xdut.s2)=0.9 cross=last from=112000p to=113100p
.meas tran tf_s2_111 when v(xdut.s2)=0.9 cross=1 from=112000p to=113100p
.meas tran tl_s3_111 when v(xdut.s3)=0.9 cross=last from=112000p to=113100p
.meas tran tf_s3_111 when v(xdut.s3)=0.9 cross=1 from=112000p to=113100p
.meas tran tl_c4_111 when v(xdut.c4)=0.9 cross=last from=112000p to=113100p
.meas tran tf_c4_111 when v(xdut.c4)=0.9 cross=1 from=112000p to=113100p
.meas tran tq_ar1_112 when v(xdut.ar1)=0.9 cross=1 from=113000p to=114100p
.meas tran tq_ar3_112 when v(xdut.ar3)=0.9 cross=1 from=113000p to=114100p
.meas tran tq_br1_112 when v(xdut.br1)=0.9 cross=1 from=113000p to=114100p
.meas tran tq_br2_112 when v(xdut.br2)=0.9 cross=1 from=113000p to=114100p
.meas tran tq_br3_112 when v(xdut.br3)=0.9 cross=1 from=113000p to=114100p
.meas tran tq_cr_112 when v(xdut.cr)=0.9 cross=1 from=113000p to=114100p
.meas tran tl_s0_112 when v(xdut.s0)=0.9 cross=last from=113000p to=114100p
.meas tran tf_s0_112 when v(xdut.s0)=0.9 cross=1 from=113000p to=114100p
.meas tran tl_s1_112 when v(xdut.s1)=0.9 cross=last from=113000p to=114100p
.meas tran tf_s1_112 when v(xdut.s1)=0.9 cross=1 from=113000p to=114100p
.meas tran tl_s2_112 when v(xdut.s2)=0.9 cross=last from=113000p to=114100p
.meas tran tf_s2_112 when v(xdut.s2)=0.9 cross=1 from=113000p to=114100p
.meas tran tl_s3_112 when v(xdut.s3)=0.9 cross=last from=113000p to=114100p
.meas tran tf_s3_112 when v(xdut.s3)=0.9 cross=1 from=113000p to=114100p
.meas tran tl_c4_112 when v(xdut.c4)=0.9 cross=last from=113000p to=114100p
.meas tran tf_c4_112 when v(xdut.c4)=0.9 cross=1 from=113000p to=114100p
.meas tran tq_ar0_113 when v(xdut.ar0)=0.9 cross=1 from=114000p to=115100p
.meas tran tq_ar3_113 when v(xdut.ar3)=0.9 cross=1 from=114000p to=115100p
.meas tran tq_br0_113 when v(xdut.br0)=0.9 cross=1 from=114000p to=115100p
.meas tran tq_br1_113 when v(xdut.br1)=0.9 cross=1 from=114000p to=115100p
.meas tran tq_cr_113 when v(xdut.cr)=0.9 cross=1 from=114000p to=115100p
.meas tran tl_s0_113 when v(xdut.s0)=0.9 cross=last from=114000p to=115100p
.meas tran tf_s0_113 when v(xdut.s0)=0.9 cross=1 from=114000p to=115100p
.meas tran tl_s1_113 when v(xdut.s1)=0.9 cross=last from=114000p to=115100p
.meas tran tf_s1_113 when v(xdut.s1)=0.9 cross=1 from=114000p to=115100p
.meas tran tl_s2_113 when v(xdut.s2)=0.9 cross=last from=114000p to=115100p
.meas tran tf_s2_113 when v(xdut.s2)=0.9 cross=1 from=114000p to=115100p
.meas tran tl_s3_113 when v(xdut.s3)=0.9 cross=last from=114000p to=115100p
.meas tran tf_s3_113 when v(xdut.s3)=0.9 cross=1 from=114000p to=115100p
.meas tran tl_c4_113 when v(xdut.c4)=0.9 cross=last from=114000p to=115100p
.meas tran tf_c4_113 when v(xdut.c4)=0.9 cross=1 from=114000p to=115100p
.meas tran tq_ar2_114 when v(xdut.ar2)=0.9 cross=1 from=115000p to=116100p
.meas tran tq_ar3_114 when v(xdut.ar3)=0.9 cross=1 from=115000p to=116100p
.meas tran tq_br2_114 when v(xdut.br2)=0.9 cross=1 from=115000p to=116100p
.meas tran tq_cr_114 when v(xdut.cr)=0.9 cross=1 from=115000p to=116100p
.meas tran tl_s0_114 when v(xdut.s0)=0.9 cross=last from=115000p to=116100p
.meas tran tf_s0_114 when v(xdut.s0)=0.9 cross=1 from=115000p to=116100p
.meas tran tl_s1_114 when v(xdut.s1)=0.9 cross=last from=115000p to=116100p
.meas tran tf_s1_114 when v(xdut.s1)=0.9 cross=1 from=115000p to=116100p
.meas tran tl_s2_114 when v(xdut.s2)=0.9 cross=last from=115000p to=116100p
.meas tran tf_s2_114 when v(xdut.s2)=0.9 cross=1 from=115000p to=116100p
.meas tran tl_s3_114 when v(xdut.s3)=0.9 cross=last from=115000p to=116100p
.meas tran tf_s3_114 when v(xdut.s3)=0.9 cross=1 from=115000p to=116100p
.meas tran tl_c4_114 when v(xdut.c4)=0.9 cross=last from=115000p to=116100p
.meas tran tf_c4_114 when v(xdut.c4)=0.9 cross=1 from=115000p to=116100p
.meas tran tq_ar0_115 when v(xdut.ar0)=0.9 cross=1 from=116000p to=117100p
.meas tran tq_ar1_115 when v(xdut.ar1)=0.9 cross=1 from=116000p to=117100p
.meas tran tq_br1_115 when v(xdut.br1)=0.9 cross=1 from=116000p to=117100p
.meas tran tq_br2_115 when v(xdut.br2)=0.9 cross=1 from=116000p to=117100p
.meas tran tl_s0_115 when v(xdut.s0)=0.9 cross=last from=116000p to=117100p
.meas tran tf_s0_115 when v(xdut.s0)=0.9 cross=1 from=116000p to=117100p
.meas tran tl_s1_115 when v(xdut.s1)=0.9 cross=last from=116000p to=117100p
.meas tran tf_s1_115 when v(xdut.s1)=0.9 cross=1 from=116000p to=117100p
.meas tran tl_s2_115 when v(xdut.s2)=0.9 cross=last from=116000p to=117100p
.meas tran tf_s2_115 when v(xdut.s2)=0.9 cross=1 from=116000p to=117100p
.meas tran tl_s3_115 when v(xdut.s3)=0.9 cross=last from=116000p to=117100p
.meas tran tf_s3_115 when v(xdut.s3)=0.9 cross=1 from=116000p to=117100p
.meas tran tl_c4_115 when v(xdut.c4)=0.9 cross=last from=116000p to=117100p
.meas tran tf_c4_115 when v(xdut.c4)=0.9 cross=1 from=116000p to=117100p
.meas tran tq_br0_116 when v(xdut.br0)=0.9 cross=1 from=117000p to=118100p
.meas tran tq_br1_116 when v(xdut.br1)=0.9 cross=1 from=117000p to=118100p
.meas tran tl_s0_116 when v(xdut.s0)=0.9 cross=last from=117000p to=118100p
.meas tran tf_s0_116 when v(xdut.s0)=0.9 cross=1 from=117000p to=118100p
.meas tran tl_s1_116 when v(xdut.s1)=0.9 cross=last from=117000p to=118100p
.meas tran tf_s1_116 when v(xdut.s1)=0.9 cross=1 from=117000p to=118100p
.meas tran tl_s2_116 when v(xdut.s2)=0.9 cross=last from=117000p to=118100p
.meas tran tf_s2_116 when v(xdut.s2)=0.9 cross=1 from=117000p to=118100p
.meas tran tl_s3_116 when v(xdut.s3)=0.9 cross=last from=117000p to=118100p
.meas tran tf_s3_116 when v(xdut.s3)=0.9 cross=1 from=117000p to=118100p
.meas tran tl_c4_116 when v(xdut.c4)=0.9 cross=last from=117000p to=118100p
.meas tran tf_c4_116 when v(xdut.c4)=0.9 cross=1 from=117000p to=118100p
.meas tran tq_ar0_117 when v(xdut.ar0)=0.9 cross=1 from=118000p to=119100p
.meas tran tq_br1_117 when v(xdut.br1)=0.9 cross=1 from=118000p to=119100p
.meas tran tq_br3_117 when v(xdut.br3)=0.9 cross=1 from=118000p to=119100p
.meas tran tl_s0_117 when v(xdut.s0)=0.9 cross=last from=118000p to=119100p
.meas tran tf_s0_117 when v(xdut.s0)=0.9 cross=1 from=118000p to=119100p
.meas tran tl_s1_117 when v(xdut.s1)=0.9 cross=last from=118000p to=119100p
.meas tran tf_s1_117 when v(xdut.s1)=0.9 cross=1 from=118000p to=119100p
.meas tran tl_s2_117 when v(xdut.s2)=0.9 cross=last from=118000p to=119100p
.meas tran tf_s2_117 when v(xdut.s2)=0.9 cross=1 from=118000p to=119100p
.meas tran tl_s3_117 when v(xdut.s3)=0.9 cross=last from=118000p to=119100p
.meas tran tf_s3_117 when v(xdut.s3)=0.9 cross=1 from=118000p to=119100p
.meas tran tl_c4_117 when v(xdut.c4)=0.9 cross=last from=118000p to=119100p
.meas tran tf_c4_117 when v(xdut.c4)=0.9 cross=1 from=118000p to=119100p
.meas tran tq_ar1_118 when v(xdut.ar1)=0.9 cross=1 from=119000p to=120100p
.meas tran tq_ar2_118 when v(xdut.ar2)=0.9 cross=1 from=119000p to=120100p
.meas tran tq_ar3_118 when v(xdut.ar3)=0.9 cross=1 from=119000p to=120100p
.meas tran tq_cr_118 when v(xdut.cr)=0.9 cross=1 from=119000p to=120100p
.meas tran tl_s0_118 when v(xdut.s0)=0.9 cross=last from=119000p to=120100p
.meas tran tf_s0_118 when v(xdut.s0)=0.9 cross=1 from=119000p to=120100p
.meas tran tl_s1_118 when v(xdut.s1)=0.9 cross=last from=119000p to=120100p
.meas tran tf_s1_118 when v(xdut.s1)=0.9 cross=1 from=119000p to=120100p
.meas tran tl_s2_118 when v(xdut.s2)=0.9 cross=last from=119000p to=120100p
.meas tran tf_s2_118 when v(xdut.s2)=0.9 cross=1 from=119000p to=120100p
.meas tran tl_s3_118 when v(xdut.s3)=0.9 cross=last from=119000p to=120100p
.meas tran tf_s3_118 when v(xdut.s3)=0.9 cross=1 from=119000p to=120100p
.meas tran tl_c4_118 when v(xdut.c4)=0.9 cross=last from=119000p to=120100p
.meas tran tf_c4_118 when v(xdut.c4)=0.9 cross=1 from=119000p to=120100p
.meas tran tq_ar1_119 when v(xdut.ar1)=0.9 cross=1 from=120000p to=121100p
.meas tran tq_br0_119 when v(xdut.br0)=0.9 cross=1 from=120000p to=121100p
.meas tran tq_br2_119 when v(xdut.br2)=0.9 cross=1 from=120000p to=121100p
.meas tran tq_br3_119 when v(xdut.br3)=0.9 cross=1 from=120000p to=121100p
.meas tran tl_s0_119 when v(xdut.s0)=0.9 cross=last from=120000p to=121100p
.meas tran tf_s0_119 when v(xdut.s0)=0.9 cross=1 from=120000p to=121100p
.meas tran tl_s1_119 when v(xdut.s1)=0.9 cross=last from=120000p to=121100p
.meas tran tf_s1_119 when v(xdut.s1)=0.9 cross=1 from=120000p to=121100p
.meas tran tl_s2_119 when v(xdut.s2)=0.9 cross=last from=120000p to=121100p
.meas tran tf_s2_119 when v(xdut.s2)=0.9 cross=1 from=120000p to=121100p
.meas tran tl_s3_119 when v(xdut.s3)=0.9 cross=last from=120000p to=121100p
.meas tran tf_s3_119 when v(xdut.s3)=0.9 cross=1 from=120000p to=121100p
.meas tran tl_c4_119 when v(xdut.c4)=0.9 cross=last from=120000p to=121100p
.meas tran tf_c4_119 when v(xdut.c4)=0.9 cross=1 from=120000p to=121100p
.end
