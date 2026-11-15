* simd_func_sch_simd8_m1.sp : Part II simd8 (sch), vector every 1500 ps, written by run_simd.py
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
.include 02_spice/lib/simd.sp
Vdd vdd 0 {SUPPLY}
Va0 a0 0 PWL(0 1.8 12975p 1.8 13025p 0 15975p 0 16025p 1.8 21975p 1.8 22025p 0 23475p 0 23525p 1.8 30975p 1.8 31025p 0 32475p 0 32525p 1.8 33975p 1.8 34025p 0 35475p 0 35525p 1.8 38475p 1.8 38525p 0 48975p 0 49025p 1.8 50475p 1.8 50525p 0 54975p 0 55025p 1.8 56475p 1.8 56525p 0 59475p 0 59525p 1.8 65475p 1.8 65525p 0 66975p 0 67025p 1.8 69975p 1.8 70025p 0 72975p 0 73025p 1.8 77475p 1.8 77525p 0 78975p 0 79025p 1.8 81975p 1.8 82025p 0 84975p 0 85025p 1.8 90975p 1.8 91025p 0 99975p 0 100025p 1.8 107475p 1.8 107525p 0 108975p 0 109025p 1.8 111975p 1.8 112025p 0 113475p 0 113525p 1.8 114975p 1.8 115025p 0 116475p 0 116525p 1.8 119475p 1.8 119525p 0 120975p 0 121025p 1.8 123975p 1.8 124025p 0 126975p 0 127025p 1.8 131475p 1.8 131525p 0 132975p 0 133025p 1.8)
Va1 a1 0 PWL(0 1.8 12975p 1.8 13025p 0 15975p 0 16025p 1.8 21975p 1.8 22025p 0 23475p 0 23525p 1.8 30975p 1.8 31025p 0 33975p 0 34025p 1.8 39975p 1.8 40025p 0 41475p 0 41525p 1.8 47475p 1.8 47525p 0 48975p 0 49025p 1.8 50475p 1.8 50525p 0 51975p 0 52025p 1.8 53475p 1.8 53525p 0 60975p 0 61025p 1.8 62475p 1.8 62525p 0 63975p 0 64025p 1.8 65475p 1.8 65525p 0 68475p 0 68525p 1.8 69975p 1.8 70025p 0 72975p 0 73025p 1.8 74475p 1.8 74525p 0 86475p 0 86525p 1.8 87975p 1.8 88025p 0 89475p 0 89525p 1.8 90975p 1.8 91025p 0 92475p 0 92525p 1.8 99975p 1.8 100025p 0 101475p 0 101525p 1.8 108975p 1.8 109025p 0 110475p 0 110525p 1.8 113475p 1.8 113525p 0 120975p 0 121025p 1.8 132975p 1.8 133025p 0)
Va2 a2 0 PWL(0 1.8 11475p 1.8 11525p 0 15975p 0 16025p 1.8 17475p 1.8 17525p 0 18975p 0 19025p 1.8 20475p 1.8 20525p 0 23475p 0 23525p 1.8 27975p 1.8 28025p 0 30975p 0 31025p 1.8 32475p 1.8 32525p 0 35475p 0 35525p 1.8 36975p 1.8 37025p 0 44475p 0 44525p 1.8 48975p 1.8 49025p 0 50475p 0 50525p 1.8 51975p 1.8 52025p 0 54975p 0 55025p 1.8 57975p 1.8 58025p 0 59475p 0 59525p 1.8 60975p 1.8 61025p 0 69975p 0 70025p 1.8 77475p 1.8 77525p 0 81975p 0 82025p 1.8 86475p 1.8 86525p 0 90975p 0 91025p 1.8 93975p 1.8 94025p 0 95475p 0 95525p 1.8 96975p 1.8 97025p 0 98475p 0 98525p 1.8 99975p 1.8 100025p 0 101475p 0 101525p 1.8 102975p 1.8 103025p 0 104475p 0 104525p 1.8 105975p 1.8 106025p 0 107475p 0 107525p 1.8 110475p 1.8 110525p 0 114975p 0 115025p 1.8 116475p 1.8 116525p 0 117975p 0 118025p 1.8 119475p 1.8 119525p 0 123975p 0 124025p 1.8 128475p 1.8 128525p 0 129975p 0 130025p 1.8)
Va3 a3 0 PWL(0 1.8 9975p 1.8 10025p 0 11475p 0 11525p 1.8 12975p 1.8 13025p 0 17475p 0 17525p 1.8 18975p 1.8 19025p 0 20475p 0 20525p 1.8 21975p 1.8 22025p 0 23475p 0 23525p 1.8 29475p 1.8 29525p 0 35475p 0 35525p 1.8 41475p 1.8 41525p 0 44475p 0 44525p 1.8 47475p 1.8 47525p 0 48975p 0 49025p 1.8 50475p 1.8 50525p 0 53475p 0 53525p 1.8 56475p 1.8 56525p 0 57975p 0 58025p 1.8 59475p 1.8 59525p 0 62475p 0 62525p 1.8 71475p 1.8 71525p 0 72975p 0 73025p 1.8 81975p 1.8 82025p 0 83475p 0 83525p 1.8 84975p 1.8 85025p 0 86475p 0 86525p 1.8 87975p 1.8 88025p 0 89475p 0 89525p 1.8 92475p 1.8 92525p 0 95475p 0 95525p 1.8 98475p 1.8 98525p 0 101475p 0 101525p 1.8 104475p 1.8 104525p 0 107475p 0 107525p 1.8 108975p 1.8 109025p 0 110475p 0 110525p 1.8 113475p 1.8 113525p 0 116475p 0 116525p 1.8 117975p 1.8 118025p 0 119475p 0 119525p 1.8 122475p 1.8 122525p 0 125475p 0 125525p 1.8 129975p 1.8 130025p 0 132975p 0 133025p 1.8)
Va4 a4 0 PWL(0 1.8 9975p 1.8 10025p 0 11475p 0 11525p 1.8 21975p 1.8 22025p 0 23475p 0 23525p 1.8 24975p 1.8 25025p 0 29475p 0 29525p 1.8 30975p 1.8 31025p 0 32475p 0 32525p 1.8 33975p 1.8 34025p 0 41475p 0 41525p 1.8 44475p 1.8 44525p 0 45975p 0 46025p 1.8 47475p 1.8 47525p 0 50475p 0 50525p 1.8 56475p 1.8 56525p 0 57975p 0 58025p 1.8 62475p 1.8 62525p 0 63975p 0 64025p 1.8 65475p 1.8 65525p 0 69975p 0 70025p 1.8 72975p 1.8 73025p 0 74475p 0 74525p 1.8 80475p 1.8 80525p 0 86475p 0 86525p 1.8 87975p 1.8 88025p 0 89475p 0 89525p 1.8 96975p 1.8 97025p 0 98475p 0 98525p 1.8 99975p 1.8 100025p 0 104475p 0 104525p 1.8 107475p 1.8 107525p 0 110475p 0 110525p 1.8 111975p 1.8 112025p 0 114975p 0 115025p 1.8 116475p 1.8 116525p 0 119475p 0 119525p 1.8 125475p 1.8 125525p 0 126975p 0 127025p 1.8 128475p 1.8 128525p 0 129975p 0 130025p 1.8)
Va5 a5 0 PWL(0 1.8 9975p 1.8 10025p 0 11475p 0 11525p 1.8 21975p 1.8 22025p 0 23475p 0 23525p 1.8 24975p 1.8 25025p 0 27975p 0 28025p 1.8 29475p 1.8 29525p 0 33975p 0 34025p 1.8 38475p 1.8 38525p 0 41475p 0 41525p 1.8 44475p 1.8 44525p 0 45975p 0 46025p 1.8 53475p 1.8 53525p 0 56475p 0 56525p 1.8 57975p 1.8 58025p 0 59475p 0 59525p 1.8 60975p 1.8 61025p 0 62475p 0 62525p 1.8 65475p 1.8 65525p 0 74475p 0 74525p 1.8 80475p 1.8 80525p 0 81975p 0 82025p 1.8 83475p 1.8 83525p 0 84975p 0 85025p 1.8 86475p 1.8 86525p 0 89475p 0 89525p 1.8 95475p 1.8 95525p 0 98475p 0 98525p 1.8 99975p 1.8 100025p 0 102975p 0 103025p 1.8 104475p 1.8 104525p 0 108975p 0 109025p 1.8 111975p 1.8 112025p 0 116475p 0 116525p 1.8 119475p 1.8 119525p 0 120975p 0 121025p 1.8 122475p 1.8 122525p 0 125475p 0 125525p 1.8 128475p 1.8 128525p 0)
Va6 a6 0 PWL(0 1.8 9975p 1.8 10025p 0 11475p 0 11525p 1.8 14475p 1.8 14525p 0 15975p 0 16025p 1.8 20475p 1.8 20525p 0 23475p 0 23525p 1.8 24975p 1.8 25025p 0 29475p 0 29525p 1.8 30975p 1.8 31025p 0 35475p 0 35525p 1.8 36975p 1.8 37025p 0 38475p 0 38525p 1.8 39975p 1.8 40025p 0 44475p 0 44525p 1.8 45975p 1.8 46025p 0 51975p 0 52025p 1.8 53475p 1.8 53525p 0 54975p 0 55025p 1.8 57975p 1.8 58025p 0 60975p 0 61025p 1.8 66975p 1.8 67025p 0 69975p 0 70025p 1.8 74475p 1.8 74525p 0 83475p 0 83525p 1.8 84975p 1.8 85025p 0 86475p 0 86525p 1.8 89475p 1.8 89525p 0 90975p 0 91025p 1.8 92475p 1.8 92525p 0 96975p 0 97025p 1.8 98475p 1.8 98525p 0 107475p 0 107525p 1.8 110475p 1.8 110525p 0 111975p 0 112025p 1.8 114975p 1.8 115025p 0 116475p 0 116525p 1.8 117975p 1.8 118025p 0 123975p 0 124025p 1.8 125475p 1.8 125525p 0 128475p 0 128525p 1.8 129975p 1.8 130025p 0 131475p 0 131525p 1.8 132975p 1.8 133025p 0)
Va7 a7 0 PWL(0 1.8 6975p 1.8 7025p 0 8475p 0 8525p 1.8 9975p 1.8 10025p 0 11475p 0 11525p 1.8 12975p 1.8 13025p 0 14475p 0 14525p 1.8 18975p 1.8 19025p 0 20475p 0 20525p 1.8 21975p 1.8 22025p 0 23475p 0 23525p 1.8 24975p 1.8 25025p 0 29475p 0 29525p 1.8 30975p 1.8 31025p 0 32475p 0 32525p 1.8 33975p 1.8 34025p 0 36975p 0 37025p 1.8 38475p 1.8 38525p 0 39975p 0 40025p 1.8 42975p 1.8 43025p 0 45975p 0 46025p 1.8 47475p 1.8 47525p 0 50475p 0 50525p 1.8 51975p 1.8 52025p 0 56475p 0 56525p 1.8 59475p 1.8 59525p 0 60975p 0 61025p 1.8 62475p 1.8 62525p 0 65475p 0 65525p 1.8 68475p 1.8 68525p 0 69975p 0 70025p 1.8 71475p 1.8 71525p 0 75975p 0 76025p 1.8 78975p 1.8 79025p 0 80475p 0 80525p 1.8 84975p 1.8 85025p 0 90975p 0 91025p 1.8 92475p 1.8 92525p 0 96975p 0 97025p 1.8 98475p 1.8 98525p 0 99975p 0 100025p 1.8 101475p 1.8 101525p 0 102975p 0 103025p 1.8 108975p 1.8 109025p 0 110475p 0 110525p 1.8 113475p 1.8 113525p 0 114975p 0 115025p 1.8 119475p 1.8 119525p 0 120975p 0 121025p 1.8 122475p 1.8 122525p 0 123975p 0 124025p 1.8 125475p 1.8 125525p 0 128475p 0 128525p 1.8 129975p 1.8 130025p 0 131475p 0 131525p 1.8)
Vb0 b0 0 PWL(0 0 8475p 0 8525p 1.8 9975p 1.8 10025p 0 11475p 0 11525p 1.8 12975p 1.8 13025p 0 17475p 0 17525p 1.8 18975p 1.8 19025p 0 20475p 0 20525p 1.8 21975p 1.8 22025p 0 27975p 0 28025p 1.8 30975p 1.8 31025p 0 35475p 0 35525p 1.8 36975p 1.8 37025p 0 38475p 0 38525p 1.8 41475p 1.8 41525p 0 45975p 0 46025p 1.8 48975p 1.8 49025p 0 50475p 0 50525p 1.8 54975p 1.8 55025p 0 56475p 0 56525p 1.8 59475p 1.8 59525p 0 65475p 0 65525p 1.8 66975p 1.8 67025p 0 75975p 0 76025p 1.8 80475p 1.8 80525p 0 84975p 0 85025p 1.8 86475p 1.8 86525p 0 90975p 0 91025p 1.8 95475p 1.8 95525p 0 98475p 0 98525p 1.8 101475p 1.8 101525p 0 107475p 0 107525p 1.8 110475p 1.8 110525p 0 114975p 0 115025p 1.8 116475p 1.8 116525p 0 117975p 0 118025p 1.8 122475p 1.8 122525p 0 123975p 0 124025p 1.8 126975p 1.8 127025p 0 128475p 0 128525p 1.8 129975p 1.8 130025p 0 131475p 0 131525p 1.8 132975p 1.8 133025p 0)
Vb1 b1 0 PWL(0 0 9975p 0 10025p 1.8 12975p 1.8 13025p 0 15975p 0 16025p 1.8 21975p 1.8 22025p 0 27975p 0 28025p 1.8 30975p 1.8 31025p 0 32475p 0 32525p 1.8 35475p 1.8 35525p 0 38475p 0 38525p 1.8 42975p 1.8 43025p 0 50475p 0 50525p 1.8 53475p 1.8 53525p 0 54975p 0 55025p 1.8 56475p 1.8 56525p 0 59475p 0 59525p 1.8 60975p 1.8 61025p 0 63975p 0 64025p 1.8 65475p 1.8 65525p 0 66975p 0 67025p 1.8 68475p 1.8 68525p 0 72975p 0 73025p 1.8 75975p 1.8 76025p 0 77475p 0 77525p 1.8 78975p 1.8 79025p 0 80475p 0 80525p 1.8 81975p 1.8 82025p 0 83475p 0 83525p 1.8 84975p 1.8 85025p 0 86475p 0 86525p 1.8 87975p 1.8 88025p 0 92475p 0 92525p 1.8 96975p 1.8 97025p 0 99975p 0 100025p 1.8 101475p 1.8 101525p 0 102975p 0 103025p 1.8 104475p 1.8 104525p 0 108975p 0 109025p 1.8 110475p 1.8 110525p 0 114975p 0 115025p 1.8 117975p 1.8 118025p 0 123975p 0 124025p 1.8 125475p 1.8 125525p 0 126975p 0 127025p 1.8 128475p 1.8 128525p 0)
Vb2 b2 0 PWL(0 0 29475p 0 29525p 1.8 33975p 1.8 34025p 0 35475p 0 35525p 1.8 36975p 1.8 37025p 0 39975p 0 40025p 1.8 41475p 1.8 41525p 0 42975p 0 43025p 1.8 44475p 1.8 44525p 0 47475p 0 47525p 1.8 48975p 1.8 49025p 0 50475p 0 50525p 1.8 51975p 1.8 52025p 0 53475p 0 53525p 1.8 60975p 1.8 61025p 0 62475p 0 62525p 1.8 63975p 1.8 64025p 0 65475p 0 65525p 1.8 72975p 1.8 73025p 0 74475p 0 74525p 1.8 77475p 1.8 77525p 0 78975p 0 79025p 1.8 83475p 1.8 83525p 0 86475p 0 86525p 1.8 87975p 1.8 88025p 0 90975p 0 91025p 1.8 92475p 1.8 92525p 0 93975p 0 94025p 1.8 95475p 1.8 95525p 0 98475p 0 98525p 1.8 101475p 1.8 101525p 0 108975p 0 109025p 1.8 111975p 1.8 112025p 0 113475p 0 113525p 1.8 123975p 1.8 124025p 0 129975p 0 130025p 1.8 131475p 1.8 131525p 0 132975p 0 133025p 1.8)
Vb3 b3 0 PWL(0 0 9975p 0 10025p 1.8 11475p 1.8 11525p 0 15975p 0 16025p 1.8 17475p 1.8 17525p 0 18975p 0 19025p 1.8 20475p 1.8 20525p 0 27975p 0 28025p 1.8 29475p 1.8 29525p 0 30975p 0 31025p 1.8 33975p 1.8 34025p 0 35475p 0 35525p 1.8 36975p 1.8 37025p 0 39975p 0 40025p 1.8 41475p 1.8 41525p 0 45975p 0 46025p 1.8 47475p 1.8 47525p 0 54975p 0 55025p 1.8 57975p 1.8 58025p 0 60975p 0 61025p 1.8 63975p 1.8 64025p 0 65475p 0 65525p 1.8 66975p 1.8 67025p 0 71475p 0 71525p 1.8 72975p 1.8 73025p 0 75975p 0 76025p 1.8 77475p 1.8 77525p 0 80475p 0 80525p 1.8 81975p 1.8 82025p 0 84975p 0 85025p 1.8 86475p 1.8 86525p 0 87975p 0 88025p 1.8 89475p 1.8 89525p 0 92475p 0 92525p 1.8 95475p 1.8 95525p 0 96975p 0 97025p 1.8 104475p 1.8 104525p 0 107475p 0 107525p 1.8 108975p 1.8 109025p 0 110475p 0 110525p 1.8 111975p 1.8 112025p 0 117975p 0 118025p 1.8 119475p 1.8 119525p 0 120975p 0 121025p 1.8 123975p 1.8 124025p 0 125475p 0 125525p 1.8 126975p 1.8 127025p 0 128475p 0 128525p 1.8 129975p 1.8 130025p 0 131475p 0 131525p 1.8)
Vb4 b4 0 PWL(0 0 14475p 0 14525p 1.8 15975p 1.8 16025p 0 20475p 0 20525p 1.8 21975p 1.8 22025p 0 24975p 0 25025p 1.8 30975p 1.8 31025p 0 35475p 0 35525p 1.8 36975p 1.8 37025p 0 38475p 0 38525p 1.8 39975p 1.8 40025p 0 47475p 0 47525p 1.8 48975p 1.8 49025p 0 54975p 0 55025p 1.8 56475p 1.8 56525p 0 60975p 0 61025p 1.8 63975p 1.8 64025p 0 65475p 0 65525p 1.8 66975p 1.8 67025p 0 68475p 0 68525p 1.8 69975p 1.8 70025p 0 75975p 0 76025p 1.8 77475p 1.8 77525p 0 80475p 0 80525p 1.8 81975p 1.8 82025p 0 84975p 0 85025p 1.8 87975p 1.8 88025p 0 90975p 0 91025p 1.8 93975p 1.8 94025p 0 95475p 0 95525p 1.8 102975p 1.8 103025p 0 104475p 0 104525p 1.8 113475p 1.8 113525p 0 120975p 0 121025p 1.8 122475p 1.8 122525p 0 125475p 0 125525p 1.8 129975p 1.8 130025p 0 132975p 0 133025p 1.8)
Vb5 b5 0 PWL(0 0 12975p 0 13025p 1.8 15975p 1.8 16025p 0 18975p 0 19025p 1.8 21975p 1.8 22025p 0 24975p 0 25025p 1.8 27975p 1.8 28025p 0 32475p 0 32525p 1.8 35475p 1.8 35525p 0 36975p 0 37025p 1.8 38475p 1.8 38525p 0 39975p 0 40025p 1.8 41475p 1.8 41525p 0 42975p 0 43025p 1.8 44475p 1.8 44525p 0 48975p 0 49025p 1.8 53475p 1.8 53525p 0 54975p 0 55025p 1.8 56475p 1.8 56525p 0 57975p 0 58025p 1.8 60975p 1.8 61025p 0 63975p 0 64025p 1.8 68475p 1.8 68525p 0 72975p 0 73025p 1.8 78975p 1.8 79025p 0 92475p 0 92525p 1.8 98475p 1.8 98525p 0 101475p 0 101525p 1.8 102975p 1.8 103025p 0 104475p 0 104525p 1.8 108975p 1.8 109025p 0 110475p 0 110525p 1.8 111975p 1.8 112025p 0 119475p 0 119525p 1.8 120975p 1.8 121025p 0 122475p 0 122525p 1.8 125475p 1.8 125525p 0 126975p 0 127025p 1.8 128475p 1.8 128525p 0)
Vb6 b6 0 PWL(0 0 24975p 0 25025p 1.8 27975p 1.8 28025p 0 29475p 0 29525p 1.8 30975p 1.8 31025p 0 32475p 0 32525p 1.8 35475p 1.8 35525p 0 36975p 0 37025p 1.8 38475p 1.8 38525p 0 42975p 0 43025p 1.8 45975p 1.8 46025p 0 47475p 0 47525p 1.8 48975p 1.8 49025p 0 59475p 0 59525p 1.8 60975p 1.8 61025p 0 62475p 0 62525p 1.8 63975p 1.8 64025p 0 65475p 0 65525p 1.8 68475p 1.8 68525p 0 69975p 0 70025p 1.8 71475p 1.8 71525p 0 72975p 0 73025p 1.8 74475p 1.8 74525p 0 75975p 0 76025p 1.8 77475p 1.8 77525p 0 78975p 0 79025p 1.8 80475p 1.8 80525p 0 81975p 0 82025p 1.8 83475p 1.8 83525p 0 86475p 0 86525p 1.8 87975p 1.8 88025p 0 89475p 0 89525p 1.8 90975p 1.8 91025p 0 92475p 0 92525p 1.8 101475p 1.8 101525p 0 105975p 0 106025p 1.8 107475p 1.8 107525p 0 111975p 0 112025p 1.8 114975p 1.8 115025p 0 116475p 0 116525p 1.8 119475p 1.8 119525p 0 125475p 0 125525p 1.8 128475p 1.8 128525p 0 129975p 0 130025p 1.8)
Vb7 b7 0 PWL(0 0 6975p 0 7025p 1.8 8475p 1.8 8525p 0 12975p 0 13025p 1.8 14475p 1.8 14525p 0 18975p 0 19025p 1.8 20475p 1.8 20525p 0 24975p 0 25025p 1.8 30975p 1.8 31025p 0 32475p 0 32525p 1.8 35475p 1.8 35525p 0 36975p 0 37025p 1.8 42975p 1.8 43025p 0 45975p 0 46025p 1.8 50475p 1.8 50525p 0 54975p 0 55025p 1.8 59475p 1.8 59525p 0 62475p 0 62525p 1.8 65475p 1.8 65525p 0 66975p 0 67025p 1.8 69975p 1.8 70025p 0 74475p 0 74525p 1.8 75975p 1.8 76025p 0 78975p 0 79025p 1.8 80475p 1.8 80525p 0 81975p 0 82025p 1.8 86475p 1.8 86525p 0 89475p 0 89525p 1.8 92475p 1.8 92525p 0 93975p 0 94025p 1.8 96975p 1.8 97025p 0 98475p 0 98525p 1.8 102975p 1.8 103025p 0 104475p 0 104525p 1.8 107475p 1.8 107525p 0 108975p 0 109025p 1.8 110475p 1.8 110525p 0 113475p 0 113525p 1.8 116475p 1.8 116525p 0 125475p 0 125525p 1.8 126975p 1.8 127025p 0)
Vcin cin 0 PWL(0 0 2475p 0 2525p 1.8 5475p 1.8 5525p 0 11475p 0 11525p 1.8 12975p 1.8 13025p 0 17475p 0 17525p 1.8 18975p 1.8 19025p 0 20475p 0 20525p 1.8 21975p 1.8 22025p 0 23475p 0 23525p 1.8 24975p 1.8 25025p 0 26475p 0 26525p 1.8 27975p 1.8 28025p 0 30975p 0 31025p 1.8 35475p 1.8 35525p 0 48975p 0 49025p 1.8 50475p 1.8 50525p 0 57975p 0 58025p 1.8 62475p 1.8 62525p 0 66975p 0 67025p 1.8 69975p 1.8 70025p 0 75975p 0 76025p 1.8 77475p 1.8 77525p 0 83475p 0 83525p 1.8 84975p 1.8 85025p 0 86475p 0 86525p 1.8 89475p 1.8 89525p 0 95475p 0 95525p 1.8 99975p 1.8 100025p 0 102975p 0 103025p 1.8 105975p 1.8 106025p 0 108975p 0 109025p 1.8 110475p 1.8 110525p 0 111975p 0 112025p 1.8 113475p 1.8 113525p 0 116475p 0 116525p 1.8 119475p 1.8 119525p 0 122475p 0 122525p 1.8 123975p 1.8 124025p 0 129975p 0 130025p 1.8 131475p 1.8 131525p 0)
Vmode mode 0 PWL(0 1.8)
Xdut a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd simd8
Xls0 s0 ls0 vdd inv wn=10 wp=20
Xls1 s1 ls1 vdd inv wn=10 wp=20
Xls2 s2 ls2 vdd inv wn=10 wp=20
Xls3 s3 ls3 vdd inv wn=10 wp=20
Xls4 s4 ls4 vdd inv wn=10 wp=20
Xls5 s5 ls5 vdd inv wn=10 wp=20
Xls6 s6 ls6 vdd inv wn=10 wp=20
Xls7 s7 ls7 vdd inv wn=10 wp=20
Xlc4 c4 lc4 vdd inv wn=10 wp=20
Xlc8 c8 lc8 vdd inv wn=10 wp=20
.tran 1p 134833p 0 2p
.meas tran v_s0_0 find v(s0) at=2425p
.meas tran v_s1_0 find v(s1) at=2425p
.meas tran v_s2_0 find v(s2) at=2425p
.meas tran v_s3_0 find v(s3) at=2425p
.meas tran v_s4_0 find v(s4) at=2425p
.meas tran v_s5_0 find v(s5) at=2425p
.meas tran v_s6_0 find v(s6) at=2425p
.meas tran v_s7_0 find v(s7) at=2425p
.meas tran v_c4_0 find v(c4) at=2425p
.meas tran v_c8_0 find v(c8) at=2425p
.meas tran v_s0_1 find v(s0) at=3925p
.meas tran v_s1_1 find v(s1) at=3925p
.meas tran v_s2_1 find v(s2) at=3925p
.meas tran v_s3_1 find v(s3) at=3925p
.meas tran v_s4_1 find v(s4) at=3925p
.meas tran v_s5_1 find v(s5) at=3925p
.meas tran v_s6_1 find v(s6) at=3925p
.meas tran v_s7_1 find v(s7) at=3925p
.meas tran v_c4_1 find v(c4) at=3925p
.meas tran v_c8_1 find v(c8) at=3925p
.meas tran tl_s0_1 when v(s0)=0.9 cross=last from=2500p to=4000p
.meas tran tl_s1_1 when v(s1)=0.9 cross=last from=2500p to=4000p
.meas tran tl_s2_1 when v(s2)=0.9 cross=last from=2500p to=4000p
.meas tran tl_s3_1 when v(s3)=0.9 cross=last from=2500p to=4000p
.meas tran tl_s4_1 when v(s4)=0.9 cross=last from=2500p to=4000p
.meas tran tl_s5_1 when v(s5)=0.9 cross=last from=2500p to=4000p
.meas tran tl_s6_1 when v(s6)=0.9 cross=last from=2500p to=4000p
.meas tran tl_s7_1 when v(s7)=0.9 cross=last from=2500p to=4000p
.meas tran tl_c4_1 when v(c4)=0.9 cross=last from=2500p to=4000p
.meas tran tl_c8_1 when v(c8)=0.9 cross=last from=2500p to=4000p
.meas tran v_s0_2 find v(s0) at=5425p
.meas tran v_s1_2 find v(s1) at=5425p
.meas tran v_s2_2 find v(s2) at=5425p
.meas tran v_s3_2 find v(s3) at=5425p
.meas tran v_s4_2 find v(s4) at=5425p
.meas tran v_s5_2 find v(s5) at=5425p
.meas tran v_s6_2 find v(s6) at=5425p
.meas tran v_s7_2 find v(s7) at=5425p
.meas tran v_c4_2 find v(c4) at=5425p
.meas tran v_c8_2 find v(c8) at=5425p
.meas tran tl_s0_2 when v(s0)=0.9 cross=last from=4000p to=5500p
.meas tran tl_s1_2 when v(s1)=0.9 cross=last from=4000p to=5500p
.meas tran tl_s2_2 when v(s2)=0.9 cross=last from=4000p to=5500p
.meas tran tl_s3_2 when v(s3)=0.9 cross=last from=4000p to=5500p
.meas tran tl_s4_2 when v(s4)=0.9 cross=last from=4000p to=5500p
.meas tran tl_s5_2 when v(s5)=0.9 cross=last from=4000p to=5500p
.meas tran tl_s6_2 when v(s6)=0.9 cross=last from=4000p to=5500p
.meas tran tl_s7_2 when v(s7)=0.9 cross=last from=4000p to=5500p
.meas tran tl_c4_2 when v(c4)=0.9 cross=last from=4000p to=5500p
.meas tran tl_c8_2 when v(c8)=0.9 cross=last from=4000p to=5500p
.meas tran v_s0_3 find v(s0) at=6925p
.meas tran v_s1_3 find v(s1) at=6925p
.meas tran v_s2_3 find v(s2) at=6925p
.meas tran v_s3_3 find v(s3) at=6925p
.meas tran v_s4_3 find v(s4) at=6925p
.meas tran v_s5_3 find v(s5) at=6925p
.meas tran v_s6_3 find v(s6) at=6925p
.meas tran v_s7_3 find v(s7) at=6925p
.meas tran v_c4_3 find v(c4) at=6925p
.meas tran v_c8_3 find v(c8) at=6925p
.meas tran tl_s0_3 when v(s0)=0.9 cross=last from=5500p to=7000p
.meas tran tl_s1_3 when v(s1)=0.9 cross=last from=5500p to=7000p
.meas tran tl_s2_3 when v(s2)=0.9 cross=last from=5500p to=7000p
.meas tran tl_s3_3 when v(s3)=0.9 cross=last from=5500p to=7000p
.meas tran tl_s4_3 when v(s4)=0.9 cross=last from=5500p to=7000p
.meas tran tl_s5_3 when v(s5)=0.9 cross=last from=5500p to=7000p
.meas tran tl_s6_3 when v(s6)=0.9 cross=last from=5500p to=7000p
.meas tran tl_s7_3 when v(s7)=0.9 cross=last from=5500p to=7000p
.meas tran tl_c4_3 when v(c4)=0.9 cross=last from=5500p to=7000p
.meas tran tl_c8_3 when v(c8)=0.9 cross=last from=5500p to=7000p
.meas tran v_s0_4 find v(s0) at=8425p
.meas tran v_s1_4 find v(s1) at=8425p
.meas tran v_s2_4 find v(s2) at=8425p
.meas tran v_s3_4 find v(s3) at=8425p
.meas tran v_s4_4 find v(s4) at=8425p
.meas tran v_s5_4 find v(s5) at=8425p
.meas tran v_s6_4 find v(s6) at=8425p
.meas tran v_s7_4 find v(s7) at=8425p
.meas tran v_c4_4 find v(c4) at=8425p
.meas tran v_c8_4 find v(c8) at=8425p
.meas tran tl_s0_4 when v(s0)=0.9 cross=last from=7000p to=8500p
.meas tran tl_s1_4 when v(s1)=0.9 cross=last from=7000p to=8500p
.meas tran tl_s2_4 when v(s2)=0.9 cross=last from=7000p to=8500p
.meas tran tl_s3_4 when v(s3)=0.9 cross=last from=7000p to=8500p
.meas tran tl_s4_4 when v(s4)=0.9 cross=last from=7000p to=8500p
.meas tran tl_s5_4 when v(s5)=0.9 cross=last from=7000p to=8500p
.meas tran tl_s6_4 when v(s6)=0.9 cross=last from=7000p to=8500p
.meas tran tl_s7_4 when v(s7)=0.9 cross=last from=7000p to=8500p
.meas tran tl_c4_4 when v(c4)=0.9 cross=last from=7000p to=8500p
.meas tran tl_c8_4 when v(c8)=0.9 cross=last from=7000p to=8500p
.meas tran v_s0_5 find v(s0) at=9925p
.meas tran v_s1_5 find v(s1) at=9925p
.meas tran v_s2_5 find v(s2) at=9925p
.meas tran v_s3_5 find v(s3) at=9925p
.meas tran v_s4_5 find v(s4) at=9925p
.meas tran v_s5_5 find v(s5) at=9925p
.meas tran v_s6_5 find v(s6) at=9925p
.meas tran v_s7_5 find v(s7) at=9925p
.meas tran v_c4_5 find v(c4) at=9925p
.meas tran v_c8_5 find v(c8) at=9925p
.meas tran tl_s0_5 when v(s0)=0.9 cross=last from=8500p to=10000p
.meas tran tl_s1_5 when v(s1)=0.9 cross=last from=8500p to=10000p
.meas tran tl_s2_5 when v(s2)=0.9 cross=last from=8500p to=10000p
.meas tran tl_s3_5 when v(s3)=0.9 cross=last from=8500p to=10000p
.meas tran tl_s4_5 when v(s4)=0.9 cross=last from=8500p to=10000p
.meas tran tl_s5_5 when v(s5)=0.9 cross=last from=8500p to=10000p
.meas tran tl_s6_5 when v(s6)=0.9 cross=last from=8500p to=10000p
.meas tran tl_s7_5 when v(s7)=0.9 cross=last from=8500p to=10000p
.meas tran tl_c4_5 when v(c4)=0.9 cross=last from=8500p to=10000p
.meas tran tl_c8_5 when v(c8)=0.9 cross=last from=8500p to=10000p
.meas tran v_s0_6 find v(s0) at=11425p
.meas tran v_s1_6 find v(s1) at=11425p
.meas tran v_s2_6 find v(s2) at=11425p
.meas tran v_s3_6 find v(s3) at=11425p
.meas tran v_s4_6 find v(s4) at=11425p
.meas tran v_s5_6 find v(s5) at=11425p
.meas tran v_s6_6 find v(s6) at=11425p
.meas tran v_s7_6 find v(s7) at=11425p
.meas tran v_c4_6 find v(c4) at=11425p
.meas tran v_c8_6 find v(c8) at=11425p
.meas tran tl_s0_6 when v(s0)=0.9 cross=last from=10000p to=11500p
.meas tran tl_s1_6 when v(s1)=0.9 cross=last from=10000p to=11500p
.meas tran tl_s2_6 when v(s2)=0.9 cross=last from=10000p to=11500p
.meas tran tl_s3_6 when v(s3)=0.9 cross=last from=10000p to=11500p
.meas tran tl_s4_6 when v(s4)=0.9 cross=last from=10000p to=11500p
.meas tran tl_s5_6 when v(s5)=0.9 cross=last from=10000p to=11500p
.meas tran tl_s6_6 when v(s6)=0.9 cross=last from=10000p to=11500p
.meas tran tl_s7_6 when v(s7)=0.9 cross=last from=10000p to=11500p
.meas tran tl_c4_6 when v(c4)=0.9 cross=last from=10000p to=11500p
.meas tran tl_c8_6 when v(c8)=0.9 cross=last from=10000p to=11500p
.meas tran v_s0_7 find v(s0) at=12925p
.meas tran v_s1_7 find v(s1) at=12925p
.meas tran v_s2_7 find v(s2) at=12925p
.meas tran v_s3_7 find v(s3) at=12925p
.meas tran v_s4_7 find v(s4) at=12925p
.meas tran v_s5_7 find v(s5) at=12925p
.meas tran v_s6_7 find v(s6) at=12925p
.meas tran v_s7_7 find v(s7) at=12925p
.meas tran v_c4_7 find v(c4) at=12925p
.meas tran v_c8_7 find v(c8) at=12925p
.meas tran tl_s0_7 when v(s0)=0.9 cross=last from=11500p to=13000p
.meas tran tl_s1_7 when v(s1)=0.9 cross=last from=11500p to=13000p
.meas tran tl_s2_7 when v(s2)=0.9 cross=last from=11500p to=13000p
.meas tran tl_s3_7 when v(s3)=0.9 cross=last from=11500p to=13000p
.meas tran tl_s4_7 when v(s4)=0.9 cross=last from=11500p to=13000p
.meas tran tl_s5_7 when v(s5)=0.9 cross=last from=11500p to=13000p
.meas tran tl_s6_7 when v(s6)=0.9 cross=last from=11500p to=13000p
.meas tran tl_s7_7 when v(s7)=0.9 cross=last from=11500p to=13000p
.meas tran tl_c4_7 when v(c4)=0.9 cross=last from=11500p to=13000p
.meas tran tl_c8_7 when v(c8)=0.9 cross=last from=11500p to=13000p
.meas tran v_s0_8 find v(s0) at=14425p
.meas tran v_s1_8 find v(s1) at=14425p
.meas tran v_s2_8 find v(s2) at=14425p
.meas tran v_s3_8 find v(s3) at=14425p
.meas tran v_s4_8 find v(s4) at=14425p
.meas tran v_s5_8 find v(s5) at=14425p
.meas tran v_s6_8 find v(s6) at=14425p
.meas tran v_s7_8 find v(s7) at=14425p
.meas tran v_c4_8 find v(c4) at=14425p
.meas tran v_c8_8 find v(c8) at=14425p
.meas tran tl_s0_8 when v(s0)=0.9 cross=last from=13000p to=14500p
.meas tran tl_s1_8 when v(s1)=0.9 cross=last from=13000p to=14500p
.meas tran tl_s2_8 when v(s2)=0.9 cross=last from=13000p to=14500p
.meas tran tl_s3_8 when v(s3)=0.9 cross=last from=13000p to=14500p
.meas tran tl_s4_8 when v(s4)=0.9 cross=last from=13000p to=14500p
.meas tran tl_s5_8 when v(s5)=0.9 cross=last from=13000p to=14500p
.meas tran tl_s6_8 when v(s6)=0.9 cross=last from=13000p to=14500p
.meas tran tl_s7_8 when v(s7)=0.9 cross=last from=13000p to=14500p
.meas tran tl_c4_8 when v(c4)=0.9 cross=last from=13000p to=14500p
.meas tran tl_c8_8 when v(c8)=0.9 cross=last from=13000p to=14500p
.meas tran v_s0_9 find v(s0) at=15925p
.meas tran v_s1_9 find v(s1) at=15925p
.meas tran v_s2_9 find v(s2) at=15925p
.meas tran v_s3_9 find v(s3) at=15925p
.meas tran v_s4_9 find v(s4) at=15925p
.meas tran v_s5_9 find v(s5) at=15925p
.meas tran v_s6_9 find v(s6) at=15925p
.meas tran v_s7_9 find v(s7) at=15925p
.meas tran v_c4_9 find v(c4) at=15925p
.meas tran v_c8_9 find v(c8) at=15925p
.meas tran tl_s0_9 when v(s0)=0.9 cross=last from=14500p to=16000p
.meas tran tl_s1_9 when v(s1)=0.9 cross=last from=14500p to=16000p
.meas tran tl_s2_9 when v(s2)=0.9 cross=last from=14500p to=16000p
.meas tran tl_s3_9 when v(s3)=0.9 cross=last from=14500p to=16000p
.meas tran tl_s4_9 when v(s4)=0.9 cross=last from=14500p to=16000p
.meas tran tl_s5_9 when v(s5)=0.9 cross=last from=14500p to=16000p
.meas tran tl_s6_9 when v(s6)=0.9 cross=last from=14500p to=16000p
.meas tran tl_s7_9 when v(s7)=0.9 cross=last from=14500p to=16000p
.meas tran tl_c4_9 when v(c4)=0.9 cross=last from=14500p to=16000p
.meas tran tl_c8_9 when v(c8)=0.9 cross=last from=14500p to=16000p
.meas tran v_s0_10 find v(s0) at=17425p
.meas tran v_s1_10 find v(s1) at=17425p
.meas tran v_s2_10 find v(s2) at=17425p
.meas tran v_s3_10 find v(s3) at=17425p
.meas tran v_s4_10 find v(s4) at=17425p
.meas tran v_s5_10 find v(s5) at=17425p
.meas tran v_s6_10 find v(s6) at=17425p
.meas tran v_s7_10 find v(s7) at=17425p
.meas tran v_c4_10 find v(c4) at=17425p
.meas tran v_c8_10 find v(c8) at=17425p
.meas tran tl_s0_10 when v(s0)=0.9 cross=last from=16000p to=17500p
.meas tran tl_s1_10 when v(s1)=0.9 cross=last from=16000p to=17500p
.meas tran tl_s2_10 when v(s2)=0.9 cross=last from=16000p to=17500p
.meas tran tl_s3_10 when v(s3)=0.9 cross=last from=16000p to=17500p
.meas tran tl_s4_10 when v(s4)=0.9 cross=last from=16000p to=17500p
.meas tran tl_s5_10 when v(s5)=0.9 cross=last from=16000p to=17500p
.meas tran tl_s6_10 when v(s6)=0.9 cross=last from=16000p to=17500p
.meas tran tl_s7_10 when v(s7)=0.9 cross=last from=16000p to=17500p
.meas tran tl_c4_10 when v(c4)=0.9 cross=last from=16000p to=17500p
.meas tran tl_c8_10 when v(c8)=0.9 cross=last from=16000p to=17500p
.meas tran v_s0_11 find v(s0) at=18925p
.meas tran v_s1_11 find v(s1) at=18925p
.meas tran v_s2_11 find v(s2) at=18925p
.meas tran v_s3_11 find v(s3) at=18925p
.meas tran v_s4_11 find v(s4) at=18925p
.meas tran v_s5_11 find v(s5) at=18925p
.meas tran v_s6_11 find v(s6) at=18925p
.meas tran v_s7_11 find v(s7) at=18925p
.meas tran v_c4_11 find v(c4) at=18925p
.meas tran v_c8_11 find v(c8) at=18925p
.meas tran tl_s0_11 when v(s0)=0.9 cross=last from=17500p to=19000p
.meas tran tl_s1_11 when v(s1)=0.9 cross=last from=17500p to=19000p
.meas tran tl_s2_11 when v(s2)=0.9 cross=last from=17500p to=19000p
.meas tran tl_s3_11 when v(s3)=0.9 cross=last from=17500p to=19000p
.meas tran tl_s4_11 when v(s4)=0.9 cross=last from=17500p to=19000p
.meas tran tl_s5_11 when v(s5)=0.9 cross=last from=17500p to=19000p
.meas tran tl_s6_11 when v(s6)=0.9 cross=last from=17500p to=19000p
.meas tran tl_s7_11 when v(s7)=0.9 cross=last from=17500p to=19000p
.meas tran tl_c4_11 when v(c4)=0.9 cross=last from=17500p to=19000p
.meas tran tl_c8_11 when v(c8)=0.9 cross=last from=17500p to=19000p
.meas tran v_s0_12 find v(s0) at=20425p
.meas tran v_s1_12 find v(s1) at=20425p
.meas tran v_s2_12 find v(s2) at=20425p
.meas tran v_s3_12 find v(s3) at=20425p
.meas tran v_s4_12 find v(s4) at=20425p
.meas tran v_s5_12 find v(s5) at=20425p
.meas tran v_s6_12 find v(s6) at=20425p
.meas tran v_s7_12 find v(s7) at=20425p
.meas tran v_c4_12 find v(c4) at=20425p
.meas tran v_c8_12 find v(c8) at=20425p
.meas tran tl_s0_12 when v(s0)=0.9 cross=last from=19000p to=20500p
.meas tran tl_s1_12 when v(s1)=0.9 cross=last from=19000p to=20500p
.meas tran tl_s2_12 when v(s2)=0.9 cross=last from=19000p to=20500p
.meas tran tl_s3_12 when v(s3)=0.9 cross=last from=19000p to=20500p
.meas tran tl_s4_12 when v(s4)=0.9 cross=last from=19000p to=20500p
.meas tran tl_s5_12 when v(s5)=0.9 cross=last from=19000p to=20500p
.meas tran tl_s6_12 when v(s6)=0.9 cross=last from=19000p to=20500p
.meas tran tl_s7_12 when v(s7)=0.9 cross=last from=19000p to=20500p
.meas tran tl_c4_12 when v(c4)=0.9 cross=last from=19000p to=20500p
.meas tran tl_c8_12 when v(c8)=0.9 cross=last from=19000p to=20500p
.meas tran v_s0_13 find v(s0) at=21925p
.meas tran v_s1_13 find v(s1) at=21925p
.meas tran v_s2_13 find v(s2) at=21925p
.meas tran v_s3_13 find v(s3) at=21925p
.meas tran v_s4_13 find v(s4) at=21925p
.meas tran v_s5_13 find v(s5) at=21925p
.meas tran v_s6_13 find v(s6) at=21925p
.meas tran v_s7_13 find v(s7) at=21925p
.meas tran v_c4_13 find v(c4) at=21925p
.meas tran v_c8_13 find v(c8) at=21925p
.meas tran tl_s0_13 when v(s0)=0.9 cross=last from=20500p to=22000p
.meas tran tl_s1_13 when v(s1)=0.9 cross=last from=20500p to=22000p
.meas tran tl_s2_13 when v(s2)=0.9 cross=last from=20500p to=22000p
.meas tran tl_s3_13 when v(s3)=0.9 cross=last from=20500p to=22000p
.meas tran tl_s4_13 when v(s4)=0.9 cross=last from=20500p to=22000p
.meas tran tl_s5_13 when v(s5)=0.9 cross=last from=20500p to=22000p
.meas tran tl_s6_13 when v(s6)=0.9 cross=last from=20500p to=22000p
.meas tran tl_s7_13 when v(s7)=0.9 cross=last from=20500p to=22000p
.meas tran tl_c4_13 when v(c4)=0.9 cross=last from=20500p to=22000p
.meas tran tl_c8_13 when v(c8)=0.9 cross=last from=20500p to=22000p
.meas tran v_s0_14 find v(s0) at=23425p
.meas tran v_s1_14 find v(s1) at=23425p
.meas tran v_s2_14 find v(s2) at=23425p
.meas tran v_s3_14 find v(s3) at=23425p
.meas tran v_s4_14 find v(s4) at=23425p
.meas tran v_s5_14 find v(s5) at=23425p
.meas tran v_s6_14 find v(s6) at=23425p
.meas tran v_s7_14 find v(s7) at=23425p
.meas tran v_c4_14 find v(c4) at=23425p
.meas tran v_c8_14 find v(c8) at=23425p
.meas tran tl_s0_14 when v(s0)=0.9 cross=last from=22000p to=23500p
.meas tran tl_s1_14 when v(s1)=0.9 cross=last from=22000p to=23500p
.meas tran tl_s2_14 when v(s2)=0.9 cross=last from=22000p to=23500p
.meas tran tl_s3_14 when v(s3)=0.9 cross=last from=22000p to=23500p
.meas tran tl_s4_14 when v(s4)=0.9 cross=last from=22000p to=23500p
.meas tran tl_s5_14 when v(s5)=0.9 cross=last from=22000p to=23500p
.meas tran tl_s6_14 when v(s6)=0.9 cross=last from=22000p to=23500p
.meas tran tl_s7_14 when v(s7)=0.9 cross=last from=22000p to=23500p
.meas tran tl_c4_14 when v(c4)=0.9 cross=last from=22000p to=23500p
.meas tran tl_c8_14 when v(c8)=0.9 cross=last from=22000p to=23500p
.meas tran v_s0_15 find v(s0) at=24925p
.meas tran v_s1_15 find v(s1) at=24925p
.meas tran v_s2_15 find v(s2) at=24925p
.meas tran v_s3_15 find v(s3) at=24925p
.meas tran v_s4_15 find v(s4) at=24925p
.meas tran v_s5_15 find v(s5) at=24925p
.meas tran v_s6_15 find v(s6) at=24925p
.meas tran v_s7_15 find v(s7) at=24925p
.meas tran v_c4_15 find v(c4) at=24925p
.meas tran v_c8_15 find v(c8) at=24925p
.meas tran tl_s0_15 when v(s0)=0.9 cross=last from=23500p to=25000p
.meas tran tl_s1_15 when v(s1)=0.9 cross=last from=23500p to=25000p
.meas tran tl_s2_15 when v(s2)=0.9 cross=last from=23500p to=25000p
.meas tran tl_s3_15 when v(s3)=0.9 cross=last from=23500p to=25000p
.meas tran tl_s4_15 when v(s4)=0.9 cross=last from=23500p to=25000p
.meas tran tl_s5_15 when v(s5)=0.9 cross=last from=23500p to=25000p
.meas tran tl_s6_15 when v(s6)=0.9 cross=last from=23500p to=25000p
.meas tran tl_s7_15 when v(s7)=0.9 cross=last from=23500p to=25000p
.meas tran tl_c4_15 when v(c4)=0.9 cross=last from=23500p to=25000p
.meas tran tl_c8_15 when v(c8)=0.9 cross=last from=23500p to=25000p
.meas tran v_s0_16 find v(s0) at=26425p
.meas tran v_s1_16 find v(s1) at=26425p
.meas tran v_s2_16 find v(s2) at=26425p
.meas tran v_s3_16 find v(s3) at=26425p
.meas tran v_s4_16 find v(s4) at=26425p
.meas tran v_s5_16 find v(s5) at=26425p
.meas tran v_s6_16 find v(s6) at=26425p
.meas tran v_s7_16 find v(s7) at=26425p
.meas tran v_c4_16 find v(c4) at=26425p
.meas tran v_c8_16 find v(c8) at=26425p
.meas tran tl_s0_16 when v(s0)=0.9 cross=last from=25000p to=26500p
.meas tran tl_s1_16 when v(s1)=0.9 cross=last from=25000p to=26500p
.meas tran tl_s2_16 when v(s2)=0.9 cross=last from=25000p to=26500p
.meas tran tl_s3_16 when v(s3)=0.9 cross=last from=25000p to=26500p
.meas tran tl_s4_16 when v(s4)=0.9 cross=last from=25000p to=26500p
.meas tran tl_s5_16 when v(s5)=0.9 cross=last from=25000p to=26500p
.meas tran tl_s6_16 when v(s6)=0.9 cross=last from=25000p to=26500p
.meas tran tl_s7_16 when v(s7)=0.9 cross=last from=25000p to=26500p
.meas tran tl_c4_16 when v(c4)=0.9 cross=last from=25000p to=26500p
.meas tran tl_c8_16 when v(c8)=0.9 cross=last from=25000p to=26500p
.meas tran v_s0_17 find v(s0) at=27925p
.meas tran v_s1_17 find v(s1) at=27925p
.meas tran v_s2_17 find v(s2) at=27925p
.meas tran v_s3_17 find v(s3) at=27925p
.meas tran v_s4_17 find v(s4) at=27925p
.meas tran v_s5_17 find v(s5) at=27925p
.meas tran v_s6_17 find v(s6) at=27925p
.meas tran v_s7_17 find v(s7) at=27925p
.meas tran v_c4_17 find v(c4) at=27925p
.meas tran v_c8_17 find v(c8) at=27925p
.meas tran tl_s0_17 when v(s0)=0.9 cross=last from=26500p to=28000p
.meas tran tl_s1_17 when v(s1)=0.9 cross=last from=26500p to=28000p
.meas tran tl_s2_17 when v(s2)=0.9 cross=last from=26500p to=28000p
.meas tran tl_s3_17 when v(s3)=0.9 cross=last from=26500p to=28000p
.meas tran tl_s4_17 when v(s4)=0.9 cross=last from=26500p to=28000p
.meas tran tl_s5_17 when v(s5)=0.9 cross=last from=26500p to=28000p
.meas tran tl_s6_17 when v(s6)=0.9 cross=last from=26500p to=28000p
.meas tran tl_s7_17 when v(s7)=0.9 cross=last from=26500p to=28000p
.meas tran tl_c4_17 when v(c4)=0.9 cross=last from=26500p to=28000p
.meas tran tl_c8_17 when v(c8)=0.9 cross=last from=26500p to=28000p
.meas tran v_s0_18 find v(s0) at=29425p
.meas tran v_s1_18 find v(s1) at=29425p
.meas tran v_s2_18 find v(s2) at=29425p
.meas tran v_s3_18 find v(s3) at=29425p
.meas tran v_s4_18 find v(s4) at=29425p
.meas tran v_s5_18 find v(s5) at=29425p
.meas tran v_s6_18 find v(s6) at=29425p
.meas tran v_s7_18 find v(s7) at=29425p
.meas tran v_c4_18 find v(c4) at=29425p
.meas tran v_c8_18 find v(c8) at=29425p
.meas tran tl_s0_18 when v(s0)=0.9 cross=last from=28000p to=29500p
.meas tran tl_s1_18 when v(s1)=0.9 cross=last from=28000p to=29500p
.meas tran tl_s2_18 when v(s2)=0.9 cross=last from=28000p to=29500p
.meas tran tl_s3_18 when v(s3)=0.9 cross=last from=28000p to=29500p
.meas tran tl_s4_18 when v(s4)=0.9 cross=last from=28000p to=29500p
.meas tran tl_s5_18 when v(s5)=0.9 cross=last from=28000p to=29500p
.meas tran tl_s6_18 when v(s6)=0.9 cross=last from=28000p to=29500p
.meas tran tl_s7_18 when v(s7)=0.9 cross=last from=28000p to=29500p
.meas tran tl_c4_18 when v(c4)=0.9 cross=last from=28000p to=29500p
.meas tran tl_c8_18 when v(c8)=0.9 cross=last from=28000p to=29500p
.meas tran v_s0_19 find v(s0) at=30925p
.meas tran v_s1_19 find v(s1) at=30925p
.meas tran v_s2_19 find v(s2) at=30925p
.meas tran v_s3_19 find v(s3) at=30925p
.meas tran v_s4_19 find v(s4) at=30925p
.meas tran v_s5_19 find v(s5) at=30925p
.meas tran v_s6_19 find v(s6) at=30925p
.meas tran v_s7_19 find v(s7) at=30925p
.meas tran v_c4_19 find v(c4) at=30925p
.meas tran v_c8_19 find v(c8) at=30925p
.meas tran tl_s0_19 when v(s0)=0.9 cross=last from=29500p to=31000p
.meas tran tl_s1_19 when v(s1)=0.9 cross=last from=29500p to=31000p
.meas tran tl_s2_19 when v(s2)=0.9 cross=last from=29500p to=31000p
.meas tran tl_s3_19 when v(s3)=0.9 cross=last from=29500p to=31000p
.meas tran tl_s4_19 when v(s4)=0.9 cross=last from=29500p to=31000p
.meas tran tl_s5_19 when v(s5)=0.9 cross=last from=29500p to=31000p
.meas tran tl_s6_19 when v(s6)=0.9 cross=last from=29500p to=31000p
.meas tran tl_s7_19 when v(s7)=0.9 cross=last from=29500p to=31000p
.meas tran tl_c4_19 when v(c4)=0.9 cross=last from=29500p to=31000p
.meas tran tl_c8_19 when v(c8)=0.9 cross=last from=29500p to=31000p
.meas tran v_s0_20 find v(s0) at=32425p
.meas tran v_s1_20 find v(s1) at=32425p
.meas tran v_s2_20 find v(s2) at=32425p
.meas tran v_s3_20 find v(s3) at=32425p
.meas tran v_s4_20 find v(s4) at=32425p
.meas tran v_s5_20 find v(s5) at=32425p
.meas tran v_s6_20 find v(s6) at=32425p
.meas tran v_s7_20 find v(s7) at=32425p
.meas tran v_c4_20 find v(c4) at=32425p
.meas tran v_c8_20 find v(c8) at=32425p
.meas tran tl_s0_20 when v(s0)=0.9 cross=last from=31000p to=32500p
.meas tran tl_s1_20 when v(s1)=0.9 cross=last from=31000p to=32500p
.meas tran tl_s2_20 when v(s2)=0.9 cross=last from=31000p to=32500p
.meas tran tl_s3_20 when v(s3)=0.9 cross=last from=31000p to=32500p
.meas tran tl_s4_20 when v(s4)=0.9 cross=last from=31000p to=32500p
.meas tran tl_s5_20 when v(s5)=0.9 cross=last from=31000p to=32500p
.meas tran tl_s6_20 when v(s6)=0.9 cross=last from=31000p to=32500p
.meas tran tl_s7_20 when v(s7)=0.9 cross=last from=31000p to=32500p
.meas tran tl_c4_20 when v(c4)=0.9 cross=last from=31000p to=32500p
.meas tran tl_c8_20 when v(c8)=0.9 cross=last from=31000p to=32500p
.meas tran v_s0_21 find v(s0) at=33925p
.meas tran v_s1_21 find v(s1) at=33925p
.meas tran v_s2_21 find v(s2) at=33925p
.meas tran v_s3_21 find v(s3) at=33925p
.meas tran v_s4_21 find v(s4) at=33925p
.meas tran v_s5_21 find v(s5) at=33925p
.meas tran v_s6_21 find v(s6) at=33925p
.meas tran v_s7_21 find v(s7) at=33925p
.meas tran v_c4_21 find v(c4) at=33925p
.meas tran v_c8_21 find v(c8) at=33925p
.meas tran tl_s0_21 when v(s0)=0.9 cross=last from=32500p to=34000p
.meas tran tl_s1_21 when v(s1)=0.9 cross=last from=32500p to=34000p
.meas tran tl_s2_21 when v(s2)=0.9 cross=last from=32500p to=34000p
.meas tran tl_s3_21 when v(s3)=0.9 cross=last from=32500p to=34000p
.meas tran tl_s4_21 when v(s4)=0.9 cross=last from=32500p to=34000p
.meas tran tl_s5_21 when v(s5)=0.9 cross=last from=32500p to=34000p
.meas tran tl_s6_21 when v(s6)=0.9 cross=last from=32500p to=34000p
.meas tran tl_s7_21 when v(s7)=0.9 cross=last from=32500p to=34000p
.meas tran tl_c4_21 when v(c4)=0.9 cross=last from=32500p to=34000p
.meas tran tl_c8_21 when v(c8)=0.9 cross=last from=32500p to=34000p
.meas tran v_s0_22 find v(s0) at=35425p
.meas tran v_s1_22 find v(s1) at=35425p
.meas tran v_s2_22 find v(s2) at=35425p
.meas tran v_s3_22 find v(s3) at=35425p
.meas tran v_s4_22 find v(s4) at=35425p
.meas tran v_s5_22 find v(s5) at=35425p
.meas tran v_s6_22 find v(s6) at=35425p
.meas tran v_s7_22 find v(s7) at=35425p
.meas tran v_c4_22 find v(c4) at=35425p
.meas tran v_c8_22 find v(c8) at=35425p
.meas tran tl_s0_22 when v(s0)=0.9 cross=last from=34000p to=35500p
.meas tran tl_s1_22 when v(s1)=0.9 cross=last from=34000p to=35500p
.meas tran tl_s2_22 when v(s2)=0.9 cross=last from=34000p to=35500p
.meas tran tl_s3_22 when v(s3)=0.9 cross=last from=34000p to=35500p
.meas tran tl_s4_22 when v(s4)=0.9 cross=last from=34000p to=35500p
.meas tran tl_s5_22 when v(s5)=0.9 cross=last from=34000p to=35500p
.meas tran tl_s6_22 when v(s6)=0.9 cross=last from=34000p to=35500p
.meas tran tl_s7_22 when v(s7)=0.9 cross=last from=34000p to=35500p
.meas tran tl_c4_22 when v(c4)=0.9 cross=last from=34000p to=35500p
.meas tran tl_c8_22 when v(c8)=0.9 cross=last from=34000p to=35500p
.meas tran v_s0_23 find v(s0) at=36925p
.meas tran v_s1_23 find v(s1) at=36925p
.meas tran v_s2_23 find v(s2) at=36925p
.meas tran v_s3_23 find v(s3) at=36925p
.meas tran v_s4_23 find v(s4) at=36925p
.meas tran v_s5_23 find v(s5) at=36925p
.meas tran v_s6_23 find v(s6) at=36925p
.meas tran v_s7_23 find v(s7) at=36925p
.meas tran v_c4_23 find v(c4) at=36925p
.meas tran v_c8_23 find v(c8) at=36925p
.meas tran tl_s0_23 when v(s0)=0.9 cross=last from=35500p to=37000p
.meas tran tl_s1_23 when v(s1)=0.9 cross=last from=35500p to=37000p
.meas tran tl_s2_23 when v(s2)=0.9 cross=last from=35500p to=37000p
.meas tran tl_s3_23 when v(s3)=0.9 cross=last from=35500p to=37000p
.meas tran tl_s4_23 when v(s4)=0.9 cross=last from=35500p to=37000p
.meas tran tl_s5_23 when v(s5)=0.9 cross=last from=35500p to=37000p
.meas tran tl_s6_23 when v(s6)=0.9 cross=last from=35500p to=37000p
.meas tran tl_s7_23 when v(s7)=0.9 cross=last from=35500p to=37000p
.meas tran tl_c4_23 when v(c4)=0.9 cross=last from=35500p to=37000p
.meas tran tl_c8_23 when v(c8)=0.9 cross=last from=35500p to=37000p
.meas tran v_s0_24 find v(s0) at=38425p
.meas tran v_s1_24 find v(s1) at=38425p
.meas tran v_s2_24 find v(s2) at=38425p
.meas tran v_s3_24 find v(s3) at=38425p
.meas tran v_s4_24 find v(s4) at=38425p
.meas tran v_s5_24 find v(s5) at=38425p
.meas tran v_s6_24 find v(s6) at=38425p
.meas tran v_s7_24 find v(s7) at=38425p
.meas tran v_c4_24 find v(c4) at=38425p
.meas tran v_c8_24 find v(c8) at=38425p
.meas tran tl_s0_24 when v(s0)=0.9 cross=last from=37000p to=38500p
.meas tran tl_s1_24 when v(s1)=0.9 cross=last from=37000p to=38500p
.meas tran tl_s2_24 when v(s2)=0.9 cross=last from=37000p to=38500p
.meas tran tl_s3_24 when v(s3)=0.9 cross=last from=37000p to=38500p
.meas tran tl_s4_24 when v(s4)=0.9 cross=last from=37000p to=38500p
.meas tran tl_s5_24 when v(s5)=0.9 cross=last from=37000p to=38500p
.meas tran tl_s6_24 when v(s6)=0.9 cross=last from=37000p to=38500p
.meas tran tl_s7_24 when v(s7)=0.9 cross=last from=37000p to=38500p
.meas tran tl_c4_24 when v(c4)=0.9 cross=last from=37000p to=38500p
.meas tran tl_c8_24 when v(c8)=0.9 cross=last from=37000p to=38500p
.meas tran v_s0_25 find v(s0) at=39925p
.meas tran v_s1_25 find v(s1) at=39925p
.meas tran v_s2_25 find v(s2) at=39925p
.meas tran v_s3_25 find v(s3) at=39925p
.meas tran v_s4_25 find v(s4) at=39925p
.meas tran v_s5_25 find v(s5) at=39925p
.meas tran v_s6_25 find v(s6) at=39925p
.meas tran v_s7_25 find v(s7) at=39925p
.meas tran v_c4_25 find v(c4) at=39925p
.meas tran v_c8_25 find v(c8) at=39925p
.meas tran tl_s0_25 when v(s0)=0.9 cross=last from=38500p to=40000p
.meas tran tl_s1_25 when v(s1)=0.9 cross=last from=38500p to=40000p
.meas tran tl_s2_25 when v(s2)=0.9 cross=last from=38500p to=40000p
.meas tran tl_s3_25 when v(s3)=0.9 cross=last from=38500p to=40000p
.meas tran tl_s4_25 when v(s4)=0.9 cross=last from=38500p to=40000p
.meas tran tl_s5_25 when v(s5)=0.9 cross=last from=38500p to=40000p
.meas tran tl_s6_25 when v(s6)=0.9 cross=last from=38500p to=40000p
.meas tran tl_s7_25 when v(s7)=0.9 cross=last from=38500p to=40000p
.meas tran tl_c4_25 when v(c4)=0.9 cross=last from=38500p to=40000p
.meas tran tl_c8_25 when v(c8)=0.9 cross=last from=38500p to=40000p
.meas tran v_s0_26 find v(s0) at=41425p
.meas tran v_s1_26 find v(s1) at=41425p
.meas tran v_s2_26 find v(s2) at=41425p
.meas tran v_s3_26 find v(s3) at=41425p
.meas tran v_s4_26 find v(s4) at=41425p
.meas tran v_s5_26 find v(s5) at=41425p
.meas tran v_s6_26 find v(s6) at=41425p
.meas tran v_s7_26 find v(s7) at=41425p
.meas tran v_c4_26 find v(c4) at=41425p
.meas tran v_c8_26 find v(c8) at=41425p
.meas tran tl_s0_26 when v(s0)=0.9 cross=last from=40000p to=41500p
.meas tran tl_s1_26 when v(s1)=0.9 cross=last from=40000p to=41500p
.meas tran tl_s2_26 when v(s2)=0.9 cross=last from=40000p to=41500p
.meas tran tl_s3_26 when v(s3)=0.9 cross=last from=40000p to=41500p
.meas tran tl_s4_26 when v(s4)=0.9 cross=last from=40000p to=41500p
.meas tran tl_s5_26 when v(s5)=0.9 cross=last from=40000p to=41500p
.meas tran tl_s6_26 when v(s6)=0.9 cross=last from=40000p to=41500p
.meas tran tl_s7_26 when v(s7)=0.9 cross=last from=40000p to=41500p
.meas tran tl_c4_26 when v(c4)=0.9 cross=last from=40000p to=41500p
.meas tran tl_c8_26 when v(c8)=0.9 cross=last from=40000p to=41500p
.meas tran v_s0_27 find v(s0) at=42925p
.meas tran v_s1_27 find v(s1) at=42925p
.meas tran v_s2_27 find v(s2) at=42925p
.meas tran v_s3_27 find v(s3) at=42925p
.meas tran v_s4_27 find v(s4) at=42925p
.meas tran v_s5_27 find v(s5) at=42925p
.meas tran v_s6_27 find v(s6) at=42925p
.meas tran v_s7_27 find v(s7) at=42925p
.meas tran v_c4_27 find v(c4) at=42925p
.meas tran v_c8_27 find v(c8) at=42925p
.meas tran tl_s0_27 when v(s0)=0.9 cross=last from=41500p to=43000p
.meas tran tl_s1_27 when v(s1)=0.9 cross=last from=41500p to=43000p
.meas tran tl_s2_27 when v(s2)=0.9 cross=last from=41500p to=43000p
.meas tran tl_s3_27 when v(s3)=0.9 cross=last from=41500p to=43000p
.meas tran tl_s4_27 when v(s4)=0.9 cross=last from=41500p to=43000p
.meas tran tl_s5_27 when v(s5)=0.9 cross=last from=41500p to=43000p
.meas tran tl_s6_27 when v(s6)=0.9 cross=last from=41500p to=43000p
.meas tran tl_s7_27 when v(s7)=0.9 cross=last from=41500p to=43000p
.meas tran tl_c4_27 when v(c4)=0.9 cross=last from=41500p to=43000p
.meas tran tl_c8_27 when v(c8)=0.9 cross=last from=41500p to=43000p
.meas tran v_s0_28 find v(s0) at=44425p
.meas tran v_s1_28 find v(s1) at=44425p
.meas tran v_s2_28 find v(s2) at=44425p
.meas tran v_s3_28 find v(s3) at=44425p
.meas tran v_s4_28 find v(s4) at=44425p
.meas tran v_s5_28 find v(s5) at=44425p
.meas tran v_s6_28 find v(s6) at=44425p
.meas tran v_s7_28 find v(s7) at=44425p
.meas tran v_c4_28 find v(c4) at=44425p
.meas tran v_c8_28 find v(c8) at=44425p
.meas tran tl_s0_28 when v(s0)=0.9 cross=last from=43000p to=44500p
.meas tran tl_s1_28 when v(s1)=0.9 cross=last from=43000p to=44500p
.meas tran tl_s2_28 when v(s2)=0.9 cross=last from=43000p to=44500p
.meas tran tl_s3_28 when v(s3)=0.9 cross=last from=43000p to=44500p
.meas tran tl_s4_28 when v(s4)=0.9 cross=last from=43000p to=44500p
.meas tran tl_s5_28 when v(s5)=0.9 cross=last from=43000p to=44500p
.meas tran tl_s6_28 when v(s6)=0.9 cross=last from=43000p to=44500p
.meas tran tl_s7_28 when v(s7)=0.9 cross=last from=43000p to=44500p
.meas tran tl_c4_28 when v(c4)=0.9 cross=last from=43000p to=44500p
.meas tran tl_c8_28 when v(c8)=0.9 cross=last from=43000p to=44500p
.meas tran v_s0_29 find v(s0) at=45925p
.meas tran v_s1_29 find v(s1) at=45925p
.meas tran v_s2_29 find v(s2) at=45925p
.meas tran v_s3_29 find v(s3) at=45925p
.meas tran v_s4_29 find v(s4) at=45925p
.meas tran v_s5_29 find v(s5) at=45925p
.meas tran v_s6_29 find v(s6) at=45925p
.meas tran v_s7_29 find v(s7) at=45925p
.meas tran v_c4_29 find v(c4) at=45925p
.meas tran v_c8_29 find v(c8) at=45925p
.meas tran tl_s0_29 when v(s0)=0.9 cross=last from=44500p to=46000p
.meas tran tl_s1_29 when v(s1)=0.9 cross=last from=44500p to=46000p
.meas tran tl_s2_29 when v(s2)=0.9 cross=last from=44500p to=46000p
.meas tran tl_s3_29 when v(s3)=0.9 cross=last from=44500p to=46000p
.meas tran tl_s4_29 when v(s4)=0.9 cross=last from=44500p to=46000p
.meas tran tl_s5_29 when v(s5)=0.9 cross=last from=44500p to=46000p
.meas tran tl_s6_29 when v(s6)=0.9 cross=last from=44500p to=46000p
.meas tran tl_s7_29 when v(s7)=0.9 cross=last from=44500p to=46000p
.meas tran tl_c4_29 when v(c4)=0.9 cross=last from=44500p to=46000p
.meas tran tl_c8_29 when v(c8)=0.9 cross=last from=44500p to=46000p
.meas tran v_s0_30 find v(s0) at=47425p
.meas tran v_s1_30 find v(s1) at=47425p
.meas tran v_s2_30 find v(s2) at=47425p
.meas tran v_s3_30 find v(s3) at=47425p
.meas tran v_s4_30 find v(s4) at=47425p
.meas tran v_s5_30 find v(s5) at=47425p
.meas tran v_s6_30 find v(s6) at=47425p
.meas tran v_s7_30 find v(s7) at=47425p
.meas tran v_c4_30 find v(c4) at=47425p
.meas tran v_c8_30 find v(c8) at=47425p
.meas tran tl_s0_30 when v(s0)=0.9 cross=last from=46000p to=47500p
.meas tran tl_s1_30 when v(s1)=0.9 cross=last from=46000p to=47500p
.meas tran tl_s2_30 when v(s2)=0.9 cross=last from=46000p to=47500p
.meas tran tl_s3_30 when v(s3)=0.9 cross=last from=46000p to=47500p
.meas tran tl_s4_30 when v(s4)=0.9 cross=last from=46000p to=47500p
.meas tran tl_s5_30 when v(s5)=0.9 cross=last from=46000p to=47500p
.meas tran tl_s6_30 when v(s6)=0.9 cross=last from=46000p to=47500p
.meas tran tl_s7_30 when v(s7)=0.9 cross=last from=46000p to=47500p
.meas tran tl_c4_30 when v(c4)=0.9 cross=last from=46000p to=47500p
.meas tran tl_c8_30 when v(c8)=0.9 cross=last from=46000p to=47500p
.meas tran v_s0_31 find v(s0) at=48925p
.meas tran v_s1_31 find v(s1) at=48925p
.meas tran v_s2_31 find v(s2) at=48925p
.meas tran v_s3_31 find v(s3) at=48925p
.meas tran v_s4_31 find v(s4) at=48925p
.meas tran v_s5_31 find v(s5) at=48925p
.meas tran v_s6_31 find v(s6) at=48925p
.meas tran v_s7_31 find v(s7) at=48925p
.meas tran v_c4_31 find v(c4) at=48925p
.meas tran v_c8_31 find v(c8) at=48925p
.meas tran tl_s0_31 when v(s0)=0.9 cross=last from=47500p to=49000p
.meas tran tl_s1_31 when v(s1)=0.9 cross=last from=47500p to=49000p
.meas tran tl_s2_31 when v(s2)=0.9 cross=last from=47500p to=49000p
.meas tran tl_s3_31 when v(s3)=0.9 cross=last from=47500p to=49000p
.meas tran tl_s4_31 when v(s4)=0.9 cross=last from=47500p to=49000p
.meas tran tl_s5_31 when v(s5)=0.9 cross=last from=47500p to=49000p
.meas tran tl_s6_31 when v(s6)=0.9 cross=last from=47500p to=49000p
.meas tran tl_s7_31 when v(s7)=0.9 cross=last from=47500p to=49000p
.meas tran tl_c4_31 when v(c4)=0.9 cross=last from=47500p to=49000p
.meas tran tl_c8_31 when v(c8)=0.9 cross=last from=47500p to=49000p
.meas tran v_s0_32 find v(s0) at=50425p
.meas tran v_s1_32 find v(s1) at=50425p
.meas tran v_s2_32 find v(s2) at=50425p
.meas tran v_s3_32 find v(s3) at=50425p
.meas tran v_s4_32 find v(s4) at=50425p
.meas tran v_s5_32 find v(s5) at=50425p
.meas tran v_s6_32 find v(s6) at=50425p
.meas tran v_s7_32 find v(s7) at=50425p
.meas tran v_c4_32 find v(c4) at=50425p
.meas tran v_c8_32 find v(c8) at=50425p
.meas tran tl_s0_32 when v(s0)=0.9 cross=last from=49000p to=50500p
.meas tran tl_s1_32 when v(s1)=0.9 cross=last from=49000p to=50500p
.meas tran tl_s2_32 when v(s2)=0.9 cross=last from=49000p to=50500p
.meas tran tl_s3_32 when v(s3)=0.9 cross=last from=49000p to=50500p
.meas tran tl_s4_32 when v(s4)=0.9 cross=last from=49000p to=50500p
.meas tran tl_s5_32 when v(s5)=0.9 cross=last from=49000p to=50500p
.meas tran tl_s6_32 when v(s6)=0.9 cross=last from=49000p to=50500p
.meas tran tl_s7_32 when v(s7)=0.9 cross=last from=49000p to=50500p
.meas tran tl_c4_32 when v(c4)=0.9 cross=last from=49000p to=50500p
.meas tran tl_c8_32 when v(c8)=0.9 cross=last from=49000p to=50500p
.meas tran v_s0_33 find v(s0) at=51925p
.meas tran v_s1_33 find v(s1) at=51925p
.meas tran v_s2_33 find v(s2) at=51925p
.meas tran v_s3_33 find v(s3) at=51925p
.meas tran v_s4_33 find v(s4) at=51925p
.meas tran v_s5_33 find v(s5) at=51925p
.meas tran v_s6_33 find v(s6) at=51925p
.meas tran v_s7_33 find v(s7) at=51925p
.meas tran v_c4_33 find v(c4) at=51925p
.meas tran v_c8_33 find v(c8) at=51925p
.meas tran tl_s0_33 when v(s0)=0.9 cross=last from=50500p to=52000p
.meas tran tl_s1_33 when v(s1)=0.9 cross=last from=50500p to=52000p
.meas tran tl_s2_33 when v(s2)=0.9 cross=last from=50500p to=52000p
.meas tran tl_s3_33 when v(s3)=0.9 cross=last from=50500p to=52000p
.meas tran tl_s4_33 when v(s4)=0.9 cross=last from=50500p to=52000p
.meas tran tl_s5_33 when v(s5)=0.9 cross=last from=50500p to=52000p
.meas tran tl_s6_33 when v(s6)=0.9 cross=last from=50500p to=52000p
.meas tran tl_s7_33 when v(s7)=0.9 cross=last from=50500p to=52000p
.meas tran tl_c4_33 when v(c4)=0.9 cross=last from=50500p to=52000p
.meas tran tl_c8_33 when v(c8)=0.9 cross=last from=50500p to=52000p
.meas tran v_s0_34 find v(s0) at=53425p
.meas tran v_s1_34 find v(s1) at=53425p
.meas tran v_s2_34 find v(s2) at=53425p
.meas tran v_s3_34 find v(s3) at=53425p
.meas tran v_s4_34 find v(s4) at=53425p
.meas tran v_s5_34 find v(s5) at=53425p
.meas tran v_s6_34 find v(s6) at=53425p
.meas tran v_s7_34 find v(s7) at=53425p
.meas tran v_c4_34 find v(c4) at=53425p
.meas tran v_c8_34 find v(c8) at=53425p
.meas tran tl_s0_34 when v(s0)=0.9 cross=last from=52000p to=53500p
.meas tran tl_s1_34 when v(s1)=0.9 cross=last from=52000p to=53500p
.meas tran tl_s2_34 when v(s2)=0.9 cross=last from=52000p to=53500p
.meas tran tl_s3_34 when v(s3)=0.9 cross=last from=52000p to=53500p
.meas tran tl_s4_34 when v(s4)=0.9 cross=last from=52000p to=53500p
.meas tran tl_s5_34 when v(s5)=0.9 cross=last from=52000p to=53500p
.meas tran tl_s6_34 when v(s6)=0.9 cross=last from=52000p to=53500p
.meas tran tl_s7_34 when v(s7)=0.9 cross=last from=52000p to=53500p
.meas tran tl_c4_34 when v(c4)=0.9 cross=last from=52000p to=53500p
.meas tran tl_c8_34 when v(c8)=0.9 cross=last from=52000p to=53500p
.meas tran v_s0_35 find v(s0) at=54925p
.meas tran v_s1_35 find v(s1) at=54925p
.meas tran v_s2_35 find v(s2) at=54925p
.meas tran v_s3_35 find v(s3) at=54925p
.meas tran v_s4_35 find v(s4) at=54925p
.meas tran v_s5_35 find v(s5) at=54925p
.meas tran v_s6_35 find v(s6) at=54925p
.meas tran v_s7_35 find v(s7) at=54925p
.meas tran v_c4_35 find v(c4) at=54925p
.meas tran v_c8_35 find v(c8) at=54925p
.meas tran tl_s0_35 when v(s0)=0.9 cross=last from=53500p to=55000p
.meas tran tl_s1_35 when v(s1)=0.9 cross=last from=53500p to=55000p
.meas tran tl_s2_35 when v(s2)=0.9 cross=last from=53500p to=55000p
.meas tran tl_s3_35 when v(s3)=0.9 cross=last from=53500p to=55000p
.meas tran tl_s4_35 when v(s4)=0.9 cross=last from=53500p to=55000p
.meas tran tl_s5_35 when v(s5)=0.9 cross=last from=53500p to=55000p
.meas tran tl_s6_35 when v(s6)=0.9 cross=last from=53500p to=55000p
.meas tran tl_s7_35 when v(s7)=0.9 cross=last from=53500p to=55000p
.meas tran tl_c4_35 when v(c4)=0.9 cross=last from=53500p to=55000p
.meas tran tl_c8_35 when v(c8)=0.9 cross=last from=53500p to=55000p
.meas tran v_s0_36 find v(s0) at=56425p
.meas tran v_s1_36 find v(s1) at=56425p
.meas tran v_s2_36 find v(s2) at=56425p
.meas tran v_s3_36 find v(s3) at=56425p
.meas tran v_s4_36 find v(s4) at=56425p
.meas tran v_s5_36 find v(s5) at=56425p
.meas tran v_s6_36 find v(s6) at=56425p
.meas tran v_s7_36 find v(s7) at=56425p
.meas tran v_c4_36 find v(c4) at=56425p
.meas tran v_c8_36 find v(c8) at=56425p
.meas tran tl_s0_36 when v(s0)=0.9 cross=last from=55000p to=56500p
.meas tran tl_s1_36 when v(s1)=0.9 cross=last from=55000p to=56500p
.meas tran tl_s2_36 when v(s2)=0.9 cross=last from=55000p to=56500p
.meas tran tl_s3_36 when v(s3)=0.9 cross=last from=55000p to=56500p
.meas tran tl_s4_36 when v(s4)=0.9 cross=last from=55000p to=56500p
.meas tran tl_s5_36 when v(s5)=0.9 cross=last from=55000p to=56500p
.meas tran tl_s6_36 when v(s6)=0.9 cross=last from=55000p to=56500p
.meas tran tl_s7_36 when v(s7)=0.9 cross=last from=55000p to=56500p
.meas tran tl_c4_36 when v(c4)=0.9 cross=last from=55000p to=56500p
.meas tran tl_c8_36 when v(c8)=0.9 cross=last from=55000p to=56500p
.meas tran v_s0_37 find v(s0) at=57925p
.meas tran v_s1_37 find v(s1) at=57925p
.meas tran v_s2_37 find v(s2) at=57925p
.meas tran v_s3_37 find v(s3) at=57925p
.meas tran v_s4_37 find v(s4) at=57925p
.meas tran v_s5_37 find v(s5) at=57925p
.meas tran v_s6_37 find v(s6) at=57925p
.meas tran v_s7_37 find v(s7) at=57925p
.meas tran v_c4_37 find v(c4) at=57925p
.meas tran v_c8_37 find v(c8) at=57925p
.meas tran tl_s0_37 when v(s0)=0.9 cross=last from=56500p to=58000p
.meas tran tl_s1_37 when v(s1)=0.9 cross=last from=56500p to=58000p
.meas tran tl_s2_37 when v(s2)=0.9 cross=last from=56500p to=58000p
.meas tran tl_s3_37 when v(s3)=0.9 cross=last from=56500p to=58000p
.meas tran tl_s4_37 when v(s4)=0.9 cross=last from=56500p to=58000p
.meas tran tl_s5_37 when v(s5)=0.9 cross=last from=56500p to=58000p
.meas tran tl_s6_37 when v(s6)=0.9 cross=last from=56500p to=58000p
.meas tran tl_s7_37 when v(s7)=0.9 cross=last from=56500p to=58000p
.meas tran tl_c4_37 when v(c4)=0.9 cross=last from=56500p to=58000p
.meas tran tl_c8_37 when v(c8)=0.9 cross=last from=56500p to=58000p
.meas tran v_s0_38 find v(s0) at=59425p
.meas tran v_s1_38 find v(s1) at=59425p
.meas tran v_s2_38 find v(s2) at=59425p
.meas tran v_s3_38 find v(s3) at=59425p
.meas tran v_s4_38 find v(s4) at=59425p
.meas tran v_s5_38 find v(s5) at=59425p
.meas tran v_s6_38 find v(s6) at=59425p
.meas tran v_s7_38 find v(s7) at=59425p
.meas tran v_c4_38 find v(c4) at=59425p
.meas tran v_c8_38 find v(c8) at=59425p
.meas tran tl_s0_38 when v(s0)=0.9 cross=last from=58000p to=59500p
.meas tran tl_s1_38 when v(s1)=0.9 cross=last from=58000p to=59500p
.meas tran tl_s2_38 when v(s2)=0.9 cross=last from=58000p to=59500p
.meas tran tl_s3_38 when v(s3)=0.9 cross=last from=58000p to=59500p
.meas tran tl_s4_38 when v(s4)=0.9 cross=last from=58000p to=59500p
.meas tran tl_s5_38 when v(s5)=0.9 cross=last from=58000p to=59500p
.meas tran tl_s6_38 when v(s6)=0.9 cross=last from=58000p to=59500p
.meas tran tl_s7_38 when v(s7)=0.9 cross=last from=58000p to=59500p
.meas tran tl_c4_38 when v(c4)=0.9 cross=last from=58000p to=59500p
.meas tran tl_c8_38 when v(c8)=0.9 cross=last from=58000p to=59500p
.meas tran v_s0_39 find v(s0) at=60925p
.meas tran v_s1_39 find v(s1) at=60925p
.meas tran v_s2_39 find v(s2) at=60925p
.meas tran v_s3_39 find v(s3) at=60925p
.meas tran v_s4_39 find v(s4) at=60925p
.meas tran v_s5_39 find v(s5) at=60925p
.meas tran v_s6_39 find v(s6) at=60925p
.meas tran v_s7_39 find v(s7) at=60925p
.meas tran v_c4_39 find v(c4) at=60925p
.meas tran v_c8_39 find v(c8) at=60925p
.meas tran tl_s0_39 when v(s0)=0.9 cross=last from=59500p to=61000p
.meas tran tl_s1_39 when v(s1)=0.9 cross=last from=59500p to=61000p
.meas tran tl_s2_39 when v(s2)=0.9 cross=last from=59500p to=61000p
.meas tran tl_s3_39 when v(s3)=0.9 cross=last from=59500p to=61000p
.meas tran tl_s4_39 when v(s4)=0.9 cross=last from=59500p to=61000p
.meas tran tl_s5_39 when v(s5)=0.9 cross=last from=59500p to=61000p
.meas tran tl_s6_39 when v(s6)=0.9 cross=last from=59500p to=61000p
.meas tran tl_s7_39 when v(s7)=0.9 cross=last from=59500p to=61000p
.meas tran tl_c4_39 when v(c4)=0.9 cross=last from=59500p to=61000p
.meas tran tl_c8_39 when v(c8)=0.9 cross=last from=59500p to=61000p
.meas tran v_s0_40 find v(s0) at=62425p
.meas tran v_s1_40 find v(s1) at=62425p
.meas tran v_s2_40 find v(s2) at=62425p
.meas tran v_s3_40 find v(s3) at=62425p
.meas tran v_s4_40 find v(s4) at=62425p
.meas tran v_s5_40 find v(s5) at=62425p
.meas tran v_s6_40 find v(s6) at=62425p
.meas tran v_s7_40 find v(s7) at=62425p
.meas tran v_c4_40 find v(c4) at=62425p
.meas tran v_c8_40 find v(c8) at=62425p
.meas tran tl_s0_40 when v(s0)=0.9 cross=last from=61000p to=62500p
.meas tran tl_s1_40 when v(s1)=0.9 cross=last from=61000p to=62500p
.meas tran tl_s2_40 when v(s2)=0.9 cross=last from=61000p to=62500p
.meas tran tl_s3_40 when v(s3)=0.9 cross=last from=61000p to=62500p
.meas tran tl_s4_40 when v(s4)=0.9 cross=last from=61000p to=62500p
.meas tran tl_s5_40 when v(s5)=0.9 cross=last from=61000p to=62500p
.meas tran tl_s6_40 when v(s6)=0.9 cross=last from=61000p to=62500p
.meas tran tl_s7_40 when v(s7)=0.9 cross=last from=61000p to=62500p
.meas tran tl_c4_40 when v(c4)=0.9 cross=last from=61000p to=62500p
.meas tran tl_c8_40 when v(c8)=0.9 cross=last from=61000p to=62500p
.meas tran v_s0_41 find v(s0) at=63925p
.meas tran v_s1_41 find v(s1) at=63925p
.meas tran v_s2_41 find v(s2) at=63925p
.meas tran v_s3_41 find v(s3) at=63925p
.meas tran v_s4_41 find v(s4) at=63925p
.meas tran v_s5_41 find v(s5) at=63925p
.meas tran v_s6_41 find v(s6) at=63925p
.meas tran v_s7_41 find v(s7) at=63925p
.meas tran v_c4_41 find v(c4) at=63925p
.meas tran v_c8_41 find v(c8) at=63925p
.meas tran tl_s0_41 when v(s0)=0.9 cross=last from=62500p to=64000p
.meas tran tl_s1_41 when v(s1)=0.9 cross=last from=62500p to=64000p
.meas tran tl_s2_41 when v(s2)=0.9 cross=last from=62500p to=64000p
.meas tran tl_s3_41 when v(s3)=0.9 cross=last from=62500p to=64000p
.meas tran tl_s4_41 when v(s4)=0.9 cross=last from=62500p to=64000p
.meas tran tl_s5_41 when v(s5)=0.9 cross=last from=62500p to=64000p
.meas tran tl_s6_41 when v(s6)=0.9 cross=last from=62500p to=64000p
.meas tran tl_s7_41 when v(s7)=0.9 cross=last from=62500p to=64000p
.meas tran tl_c4_41 when v(c4)=0.9 cross=last from=62500p to=64000p
.meas tran tl_c8_41 when v(c8)=0.9 cross=last from=62500p to=64000p
.meas tran v_s0_42 find v(s0) at=65425p
.meas tran v_s1_42 find v(s1) at=65425p
.meas tran v_s2_42 find v(s2) at=65425p
.meas tran v_s3_42 find v(s3) at=65425p
.meas tran v_s4_42 find v(s4) at=65425p
.meas tran v_s5_42 find v(s5) at=65425p
.meas tran v_s6_42 find v(s6) at=65425p
.meas tran v_s7_42 find v(s7) at=65425p
.meas tran v_c4_42 find v(c4) at=65425p
.meas tran v_c8_42 find v(c8) at=65425p
.meas tran tl_s0_42 when v(s0)=0.9 cross=last from=64000p to=65500p
.meas tran tl_s1_42 when v(s1)=0.9 cross=last from=64000p to=65500p
.meas tran tl_s2_42 when v(s2)=0.9 cross=last from=64000p to=65500p
.meas tran tl_s3_42 when v(s3)=0.9 cross=last from=64000p to=65500p
.meas tran tl_s4_42 when v(s4)=0.9 cross=last from=64000p to=65500p
.meas tran tl_s5_42 when v(s5)=0.9 cross=last from=64000p to=65500p
.meas tran tl_s6_42 when v(s6)=0.9 cross=last from=64000p to=65500p
.meas tran tl_s7_42 when v(s7)=0.9 cross=last from=64000p to=65500p
.meas tran tl_c4_42 when v(c4)=0.9 cross=last from=64000p to=65500p
.meas tran tl_c8_42 when v(c8)=0.9 cross=last from=64000p to=65500p
.meas tran v_s0_43 find v(s0) at=66925p
.meas tran v_s1_43 find v(s1) at=66925p
.meas tran v_s2_43 find v(s2) at=66925p
.meas tran v_s3_43 find v(s3) at=66925p
.meas tran v_s4_43 find v(s4) at=66925p
.meas tran v_s5_43 find v(s5) at=66925p
.meas tran v_s6_43 find v(s6) at=66925p
.meas tran v_s7_43 find v(s7) at=66925p
.meas tran v_c4_43 find v(c4) at=66925p
.meas tran v_c8_43 find v(c8) at=66925p
.meas tran tl_s0_43 when v(s0)=0.9 cross=last from=65500p to=67000p
.meas tran tl_s1_43 when v(s1)=0.9 cross=last from=65500p to=67000p
.meas tran tl_s2_43 when v(s2)=0.9 cross=last from=65500p to=67000p
.meas tran tl_s3_43 when v(s3)=0.9 cross=last from=65500p to=67000p
.meas tran tl_s4_43 when v(s4)=0.9 cross=last from=65500p to=67000p
.meas tran tl_s5_43 when v(s5)=0.9 cross=last from=65500p to=67000p
.meas tran tl_s6_43 when v(s6)=0.9 cross=last from=65500p to=67000p
.meas tran tl_s7_43 when v(s7)=0.9 cross=last from=65500p to=67000p
.meas tran tl_c4_43 when v(c4)=0.9 cross=last from=65500p to=67000p
.meas tran tl_c8_43 when v(c8)=0.9 cross=last from=65500p to=67000p
.meas tran v_s0_44 find v(s0) at=68425p
.meas tran v_s1_44 find v(s1) at=68425p
.meas tran v_s2_44 find v(s2) at=68425p
.meas tran v_s3_44 find v(s3) at=68425p
.meas tran v_s4_44 find v(s4) at=68425p
.meas tran v_s5_44 find v(s5) at=68425p
.meas tran v_s6_44 find v(s6) at=68425p
.meas tran v_s7_44 find v(s7) at=68425p
.meas tran v_c4_44 find v(c4) at=68425p
.meas tran v_c8_44 find v(c8) at=68425p
.meas tran tl_s0_44 when v(s0)=0.9 cross=last from=67000p to=68500p
.meas tran tl_s1_44 when v(s1)=0.9 cross=last from=67000p to=68500p
.meas tran tl_s2_44 when v(s2)=0.9 cross=last from=67000p to=68500p
.meas tran tl_s3_44 when v(s3)=0.9 cross=last from=67000p to=68500p
.meas tran tl_s4_44 when v(s4)=0.9 cross=last from=67000p to=68500p
.meas tran tl_s5_44 when v(s5)=0.9 cross=last from=67000p to=68500p
.meas tran tl_s6_44 when v(s6)=0.9 cross=last from=67000p to=68500p
.meas tran tl_s7_44 when v(s7)=0.9 cross=last from=67000p to=68500p
.meas tran tl_c4_44 when v(c4)=0.9 cross=last from=67000p to=68500p
.meas tran tl_c8_44 when v(c8)=0.9 cross=last from=67000p to=68500p
.meas tran v_s0_45 find v(s0) at=69925p
.meas tran v_s1_45 find v(s1) at=69925p
.meas tran v_s2_45 find v(s2) at=69925p
.meas tran v_s3_45 find v(s3) at=69925p
.meas tran v_s4_45 find v(s4) at=69925p
.meas tran v_s5_45 find v(s5) at=69925p
.meas tran v_s6_45 find v(s6) at=69925p
.meas tran v_s7_45 find v(s7) at=69925p
.meas tran v_c4_45 find v(c4) at=69925p
.meas tran v_c8_45 find v(c8) at=69925p
.meas tran tl_s0_45 when v(s0)=0.9 cross=last from=68500p to=70000p
.meas tran tl_s1_45 when v(s1)=0.9 cross=last from=68500p to=70000p
.meas tran tl_s2_45 when v(s2)=0.9 cross=last from=68500p to=70000p
.meas tran tl_s3_45 when v(s3)=0.9 cross=last from=68500p to=70000p
.meas tran tl_s4_45 when v(s4)=0.9 cross=last from=68500p to=70000p
.meas tran tl_s5_45 when v(s5)=0.9 cross=last from=68500p to=70000p
.meas tran tl_s6_45 when v(s6)=0.9 cross=last from=68500p to=70000p
.meas tran tl_s7_45 when v(s7)=0.9 cross=last from=68500p to=70000p
.meas tran tl_c4_45 when v(c4)=0.9 cross=last from=68500p to=70000p
.meas tran tl_c8_45 when v(c8)=0.9 cross=last from=68500p to=70000p
.meas tran v_s0_46 find v(s0) at=71425p
.meas tran v_s1_46 find v(s1) at=71425p
.meas tran v_s2_46 find v(s2) at=71425p
.meas tran v_s3_46 find v(s3) at=71425p
.meas tran v_s4_46 find v(s4) at=71425p
.meas tran v_s5_46 find v(s5) at=71425p
.meas tran v_s6_46 find v(s6) at=71425p
.meas tran v_s7_46 find v(s7) at=71425p
.meas tran v_c4_46 find v(c4) at=71425p
.meas tran v_c8_46 find v(c8) at=71425p
.meas tran tl_s0_46 when v(s0)=0.9 cross=last from=70000p to=71500p
.meas tran tl_s1_46 when v(s1)=0.9 cross=last from=70000p to=71500p
.meas tran tl_s2_46 when v(s2)=0.9 cross=last from=70000p to=71500p
.meas tran tl_s3_46 when v(s3)=0.9 cross=last from=70000p to=71500p
.meas tran tl_s4_46 when v(s4)=0.9 cross=last from=70000p to=71500p
.meas tran tl_s5_46 when v(s5)=0.9 cross=last from=70000p to=71500p
.meas tran tl_s6_46 when v(s6)=0.9 cross=last from=70000p to=71500p
.meas tran tl_s7_46 when v(s7)=0.9 cross=last from=70000p to=71500p
.meas tran tl_c4_46 when v(c4)=0.9 cross=last from=70000p to=71500p
.meas tran tl_c8_46 when v(c8)=0.9 cross=last from=70000p to=71500p
.meas tran v_s0_47 find v(s0) at=72925p
.meas tran v_s1_47 find v(s1) at=72925p
.meas tran v_s2_47 find v(s2) at=72925p
.meas tran v_s3_47 find v(s3) at=72925p
.meas tran v_s4_47 find v(s4) at=72925p
.meas tran v_s5_47 find v(s5) at=72925p
.meas tran v_s6_47 find v(s6) at=72925p
.meas tran v_s7_47 find v(s7) at=72925p
.meas tran v_c4_47 find v(c4) at=72925p
.meas tran v_c8_47 find v(c8) at=72925p
.meas tran tl_s0_47 when v(s0)=0.9 cross=last from=71500p to=73000p
.meas tran tl_s1_47 when v(s1)=0.9 cross=last from=71500p to=73000p
.meas tran tl_s2_47 when v(s2)=0.9 cross=last from=71500p to=73000p
.meas tran tl_s3_47 when v(s3)=0.9 cross=last from=71500p to=73000p
.meas tran tl_s4_47 when v(s4)=0.9 cross=last from=71500p to=73000p
.meas tran tl_s5_47 when v(s5)=0.9 cross=last from=71500p to=73000p
.meas tran tl_s6_47 when v(s6)=0.9 cross=last from=71500p to=73000p
.meas tran tl_s7_47 when v(s7)=0.9 cross=last from=71500p to=73000p
.meas tran tl_c4_47 when v(c4)=0.9 cross=last from=71500p to=73000p
.meas tran tl_c8_47 when v(c8)=0.9 cross=last from=71500p to=73000p
.meas tran v_s0_48 find v(s0) at=74425p
.meas tran v_s1_48 find v(s1) at=74425p
.meas tran v_s2_48 find v(s2) at=74425p
.meas tran v_s3_48 find v(s3) at=74425p
.meas tran v_s4_48 find v(s4) at=74425p
.meas tran v_s5_48 find v(s5) at=74425p
.meas tran v_s6_48 find v(s6) at=74425p
.meas tran v_s7_48 find v(s7) at=74425p
.meas tran v_c4_48 find v(c4) at=74425p
.meas tran v_c8_48 find v(c8) at=74425p
.meas tran tl_s0_48 when v(s0)=0.9 cross=last from=73000p to=74500p
.meas tran tl_s1_48 when v(s1)=0.9 cross=last from=73000p to=74500p
.meas tran tl_s2_48 when v(s2)=0.9 cross=last from=73000p to=74500p
.meas tran tl_s3_48 when v(s3)=0.9 cross=last from=73000p to=74500p
.meas tran tl_s4_48 when v(s4)=0.9 cross=last from=73000p to=74500p
.meas tran tl_s5_48 when v(s5)=0.9 cross=last from=73000p to=74500p
.meas tran tl_s6_48 when v(s6)=0.9 cross=last from=73000p to=74500p
.meas tran tl_s7_48 when v(s7)=0.9 cross=last from=73000p to=74500p
.meas tran tl_c4_48 when v(c4)=0.9 cross=last from=73000p to=74500p
.meas tran tl_c8_48 when v(c8)=0.9 cross=last from=73000p to=74500p
.meas tran v_s0_49 find v(s0) at=75925p
.meas tran v_s1_49 find v(s1) at=75925p
.meas tran v_s2_49 find v(s2) at=75925p
.meas tran v_s3_49 find v(s3) at=75925p
.meas tran v_s4_49 find v(s4) at=75925p
.meas tran v_s5_49 find v(s5) at=75925p
.meas tran v_s6_49 find v(s6) at=75925p
.meas tran v_s7_49 find v(s7) at=75925p
.meas tran v_c4_49 find v(c4) at=75925p
.meas tran v_c8_49 find v(c8) at=75925p
.meas tran tl_s0_49 when v(s0)=0.9 cross=last from=74500p to=76000p
.meas tran tl_s1_49 when v(s1)=0.9 cross=last from=74500p to=76000p
.meas tran tl_s2_49 when v(s2)=0.9 cross=last from=74500p to=76000p
.meas tran tl_s3_49 when v(s3)=0.9 cross=last from=74500p to=76000p
.meas tran tl_s4_49 when v(s4)=0.9 cross=last from=74500p to=76000p
.meas tran tl_s5_49 when v(s5)=0.9 cross=last from=74500p to=76000p
.meas tran tl_s6_49 when v(s6)=0.9 cross=last from=74500p to=76000p
.meas tran tl_s7_49 when v(s7)=0.9 cross=last from=74500p to=76000p
.meas tran tl_c4_49 when v(c4)=0.9 cross=last from=74500p to=76000p
.meas tran tl_c8_49 when v(c8)=0.9 cross=last from=74500p to=76000p
.meas tran v_s0_50 find v(s0) at=77425p
.meas tran v_s1_50 find v(s1) at=77425p
.meas tran v_s2_50 find v(s2) at=77425p
.meas tran v_s3_50 find v(s3) at=77425p
.meas tran v_s4_50 find v(s4) at=77425p
.meas tran v_s5_50 find v(s5) at=77425p
.meas tran v_s6_50 find v(s6) at=77425p
.meas tran v_s7_50 find v(s7) at=77425p
.meas tran v_c4_50 find v(c4) at=77425p
.meas tran v_c8_50 find v(c8) at=77425p
.meas tran tl_s0_50 when v(s0)=0.9 cross=last from=76000p to=77500p
.meas tran tl_s1_50 when v(s1)=0.9 cross=last from=76000p to=77500p
.meas tran tl_s2_50 when v(s2)=0.9 cross=last from=76000p to=77500p
.meas tran tl_s3_50 when v(s3)=0.9 cross=last from=76000p to=77500p
.meas tran tl_s4_50 when v(s4)=0.9 cross=last from=76000p to=77500p
.meas tran tl_s5_50 when v(s5)=0.9 cross=last from=76000p to=77500p
.meas tran tl_s6_50 when v(s6)=0.9 cross=last from=76000p to=77500p
.meas tran tl_s7_50 when v(s7)=0.9 cross=last from=76000p to=77500p
.meas tran tl_c4_50 when v(c4)=0.9 cross=last from=76000p to=77500p
.meas tran tl_c8_50 when v(c8)=0.9 cross=last from=76000p to=77500p
.meas tran v_s0_51 find v(s0) at=78925p
.meas tran v_s1_51 find v(s1) at=78925p
.meas tran v_s2_51 find v(s2) at=78925p
.meas tran v_s3_51 find v(s3) at=78925p
.meas tran v_s4_51 find v(s4) at=78925p
.meas tran v_s5_51 find v(s5) at=78925p
.meas tran v_s6_51 find v(s6) at=78925p
.meas tran v_s7_51 find v(s7) at=78925p
.meas tran v_c4_51 find v(c4) at=78925p
.meas tran v_c8_51 find v(c8) at=78925p
.meas tran tl_s0_51 when v(s0)=0.9 cross=last from=77500p to=79000p
.meas tran tl_s1_51 when v(s1)=0.9 cross=last from=77500p to=79000p
.meas tran tl_s2_51 when v(s2)=0.9 cross=last from=77500p to=79000p
.meas tran tl_s3_51 when v(s3)=0.9 cross=last from=77500p to=79000p
.meas tran tl_s4_51 when v(s4)=0.9 cross=last from=77500p to=79000p
.meas tran tl_s5_51 when v(s5)=0.9 cross=last from=77500p to=79000p
.meas tran tl_s6_51 when v(s6)=0.9 cross=last from=77500p to=79000p
.meas tran tl_s7_51 when v(s7)=0.9 cross=last from=77500p to=79000p
.meas tran tl_c4_51 when v(c4)=0.9 cross=last from=77500p to=79000p
.meas tran tl_c8_51 when v(c8)=0.9 cross=last from=77500p to=79000p
.meas tran v_s0_52 find v(s0) at=80425p
.meas tran v_s1_52 find v(s1) at=80425p
.meas tran v_s2_52 find v(s2) at=80425p
.meas tran v_s3_52 find v(s3) at=80425p
.meas tran v_s4_52 find v(s4) at=80425p
.meas tran v_s5_52 find v(s5) at=80425p
.meas tran v_s6_52 find v(s6) at=80425p
.meas tran v_s7_52 find v(s7) at=80425p
.meas tran v_c4_52 find v(c4) at=80425p
.meas tran v_c8_52 find v(c8) at=80425p
.meas tran tl_s0_52 when v(s0)=0.9 cross=last from=79000p to=80500p
.meas tran tl_s1_52 when v(s1)=0.9 cross=last from=79000p to=80500p
.meas tran tl_s2_52 when v(s2)=0.9 cross=last from=79000p to=80500p
.meas tran tl_s3_52 when v(s3)=0.9 cross=last from=79000p to=80500p
.meas tran tl_s4_52 when v(s4)=0.9 cross=last from=79000p to=80500p
.meas tran tl_s5_52 when v(s5)=0.9 cross=last from=79000p to=80500p
.meas tran tl_s6_52 when v(s6)=0.9 cross=last from=79000p to=80500p
.meas tran tl_s7_52 when v(s7)=0.9 cross=last from=79000p to=80500p
.meas tran tl_c4_52 when v(c4)=0.9 cross=last from=79000p to=80500p
.meas tran tl_c8_52 when v(c8)=0.9 cross=last from=79000p to=80500p
.meas tran v_s0_53 find v(s0) at=81925p
.meas tran v_s1_53 find v(s1) at=81925p
.meas tran v_s2_53 find v(s2) at=81925p
.meas tran v_s3_53 find v(s3) at=81925p
.meas tran v_s4_53 find v(s4) at=81925p
.meas tran v_s5_53 find v(s5) at=81925p
.meas tran v_s6_53 find v(s6) at=81925p
.meas tran v_s7_53 find v(s7) at=81925p
.meas tran v_c4_53 find v(c4) at=81925p
.meas tran v_c8_53 find v(c8) at=81925p
.meas tran tl_s0_53 when v(s0)=0.9 cross=last from=80500p to=82000p
.meas tran tl_s1_53 when v(s1)=0.9 cross=last from=80500p to=82000p
.meas tran tl_s2_53 when v(s2)=0.9 cross=last from=80500p to=82000p
.meas tran tl_s3_53 when v(s3)=0.9 cross=last from=80500p to=82000p
.meas tran tl_s4_53 when v(s4)=0.9 cross=last from=80500p to=82000p
.meas tran tl_s5_53 when v(s5)=0.9 cross=last from=80500p to=82000p
.meas tran tl_s6_53 when v(s6)=0.9 cross=last from=80500p to=82000p
.meas tran tl_s7_53 when v(s7)=0.9 cross=last from=80500p to=82000p
.meas tran tl_c4_53 when v(c4)=0.9 cross=last from=80500p to=82000p
.meas tran tl_c8_53 when v(c8)=0.9 cross=last from=80500p to=82000p
.meas tran v_s0_54 find v(s0) at=83425p
.meas tran v_s1_54 find v(s1) at=83425p
.meas tran v_s2_54 find v(s2) at=83425p
.meas tran v_s3_54 find v(s3) at=83425p
.meas tran v_s4_54 find v(s4) at=83425p
.meas tran v_s5_54 find v(s5) at=83425p
.meas tran v_s6_54 find v(s6) at=83425p
.meas tran v_s7_54 find v(s7) at=83425p
.meas tran v_c4_54 find v(c4) at=83425p
.meas tran v_c8_54 find v(c8) at=83425p
.meas tran tl_s0_54 when v(s0)=0.9 cross=last from=82000p to=83500p
.meas tran tl_s1_54 when v(s1)=0.9 cross=last from=82000p to=83500p
.meas tran tl_s2_54 when v(s2)=0.9 cross=last from=82000p to=83500p
.meas tran tl_s3_54 when v(s3)=0.9 cross=last from=82000p to=83500p
.meas tran tl_s4_54 when v(s4)=0.9 cross=last from=82000p to=83500p
.meas tran tl_s5_54 when v(s5)=0.9 cross=last from=82000p to=83500p
.meas tran tl_s6_54 when v(s6)=0.9 cross=last from=82000p to=83500p
.meas tran tl_s7_54 when v(s7)=0.9 cross=last from=82000p to=83500p
.meas tran tl_c4_54 when v(c4)=0.9 cross=last from=82000p to=83500p
.meas tran tl_c8_54 when v(c8)=0.9 cross=last from=82000p to=83500p
.meas tran v_s0_55 find v(s0) at=84925p
.meas tran v_s1_55 find v(s1) at=84925p
.meas tran v_s2_55 find v(s2) at=84925p
.meas tran v_s3_55 find v(s3) at=84925p
.meas tran v_s4_55 find v(s4) at=84925p
.meas tran v_s5_55 find v(s5) at=84925p
.meas tran v_s6_55 find v(s6) at=84925p
.meas tran v_s7_55 find v(s7) at=84925p
.meas tran v_c4_55 find v(c4) at=84925p
.meas tran v_c8_55 find v(c8) at=84925p
.meas tran tl_s0_55 when v(s0)=0.9 cross=last from=83500p to=85000p
.meas tran tl_s1_55 when v(s1)=0.9 cross=last from=83500p to=85000p
.meas tran tl_s2_55 when v(s2)=0.9 cross=last from=83500p to=85000p
.meas tran tl_s3_55 when v(s3)=0.9 cross=last from=83500p to=85000p
.meas tran tl_s4_55 when v(s4)=0.9 cross=last from=83500p to=85000p
.meas tran tl_s5_55 when v(s5)=0.9 cross=last from=83500p to=85000p
.meas tran tl_s6_55 when v(s6)=0.9 cross=last from=83500p to=85000p
.meas tran tl_s7_55 when v(s7)=0.9 cross=last from=83500p to=85000p
.meas tran tl_c4_55 when v(c4)=0.9 cross=last from=83500p to=85000p
.meas tran tl_c8_55 when v(c8)=0.9 cross=last from=83500p to=85000p
.meas tran v_s0_56 find v(s0) at=86425p
.meas tran v_s1_56 find v(s1) at=86425p
.meas tran v_s2_56 find v(s2) at=86425p
.meas tran v_s3_56 find v(s3) at=86425p
.meas tran v_s4_56 find v(s4) at=86425p
.meas tran v_s5_56 find v(s5) at=86425p
.meas tran v_s6_56 find v(s6) at=86425p
.meas tran v_s7_56 find v(s7) at=86425p
.meas tran v_c4_56 find v(c4) at=86425p
.meas tran v_c8_56 find v(c8) at=86425p
.meas tran tl_s0_56 when v(s0)=0.9 cross=last from=85000p to=86500p
.meas tran tl_s1_56 when v(s1)=0.9 cross=last from=85000p to=86500p
.meas tran tl_s2_56 when v(s2)=0.9 cross=last from=85000p to=86500p
.meas tran tl_s3_56 when v(s3)=0.9 cross=last from=85000p to=86500p
.meas tran tl_s4_56 when v(s4)=0.9 cross=last from=85000p to=86500p
.meas tran tl_s5_56 when v(s5)=0.9 cross=last from=85000p to=86500p
.meas tran tl_s6_56 when v(s6)=0.9 cross=last from=85000p to=86500p
.meas tran tl_s7_56 when v(s7)=0.9 cross=last from=85000p to=86500p
.meas tran tl_c4_56 when v(c4)=0.9 cross=last from=85000p to=86500p
.meas tran tl_c8_56 when v(c8)=0.9 cross=last from=85000p to=86500p
.meas tran v_s0_57 find v(s0) at=87925p
.meas tran v_s1_57 find v(s1) at=87925p
.meas tran v_s2_57 find v(s2) at=87925p
.meas tran v_s3_57 find v(s3) at=87925p
.meas tran v_s4_57 find v(s4) at=87925p
.meas tran v_s5_57 find v(s5) at=87925p
.meas tran v_s6_57 find v(s6) at=87925p
.meas tran v_s7_57 find v(s7) at=87925p
.meas tran v_c4_57 find v(c4) at=87925p
.meas tran v_c8_57 find v(c8) at=87925p
.meas tran tl_s0_57 when v(s0)=0.9 cross=last from=86500p to=88000p
.meas tran tl_s1_57 when v(s1)=0.9 cross=last from=86500p to=88000p
.meas tran tl_s2_57 when v(s2)=0.9 cross=last from=86500p to=88000p
.meas tran tl_s3_57 when v(s3)=0.9 cross=last from=86500p to=88000p
.meas tran tl_s4_57 when v(s4)=0.9 cross=last from=86500p to=88000p
.meas tran tl_s5_57 when v(s5)=0.9 cross=last from=86500p to=88000p
.meas tran tl_s6_57 when v(s6)=0.9 cross=last from=86500p to=88000p
.meas tran tl_s7_57 when v(s7)=0.9 cross=last from=86500p to=88000p
.meas tran tl_c4_57 when v(c4)=0.9 cross=last from=86500p to=88000p
.meas tran tl_c8_57 when v(c8)=0.9 cross=last from=86500p to=88000p
.meas tran v_s0_58 find v(s0) at=89425p
.meas tran v_s1_58 find v(s1) at=89425p
.meas tran v_s2_58 find v(s2) at=89425p
.meas tran v_s3_58 find v(s3) at=89425p
.meas tran v_s4_58 find v(s4) at=89425p
.meas tran v_s5_58 find v(s5) at=89425p
.meas tran v_s6_58 find v(s6) at=89425p
.meas tran v_s7_58 find v(s7) at=89425p
.meas tran v_c4_58 find v(c4) at=89425p
.meas tran v_c8_58 find v(c8) at=89425p
.meas tran tl_s0_58 when v(s0)=0.9 cross=last from=88000p to=89500p
.meas tran tl_s1_58 when v(s1)=0.9 cross=last from=88000p to=89500p
.meas tran tl_s2_58 when v(s2)=0.9 cross=last from=88000p to=89500p
.meas tran tl_s3_58 when v(s3)=0.9 cross=last from=88000p to=89500p
.meas tran tl_s4_58 when v(s4)=0.9 cross=last from=88000p to=89500p
.meas tran tl_s5_58 when v(s5)=0.9 cross=last from=88000p to=89500p
.meas tran tl_s6_58 when v(s6)=0.9 cross=last from=88000p to=89500p
.meas tran tl_s7_58 when v(s7)=0.9 cross=last from=88000p to=89500p
.meas tran tl_c4_58 when v(c4)=0.9 cross=last from=88000p to=89500p
.meas tran tl_c8_58 when v(c8)=0.9 cross=last from=88000p to=89500p
.meas tran v_s0_59 find v(s0) at=90925p
.meas tran v_s1_59 find v(s1) at=90925p
.meas tran v_s2_59 find v(s2) at=90925p
.meas tran v_s3_59 find v(s3) at=90925p
.meas tran v_s4_59 find v(s4) at=90925p
.meas tran v_s5_59 find v(s5) at=90925p
.meas tran v_s6_59 find v(s6) at=90925p
.meas tran v_s7_59 find v(s7) at=90925p
.meas tran v_c4_59 find v(c4) at=90925p
.meas tran v_c8_59 find v(c8) at=90925p
.meas tran tl_s0_59 when v(s0)=0.9 cross=last from=89500p to=91000p
.meas tran tl_s1_59 when v(s1)=0.9 cross=last from=89500p to=91000p
.meas tran tl_s2_59 when v(s2)=0.9 cross=last from=89500p to=91000p
.meas tran tl_s3_59 when v(s3)=0.9 cross=last from=89500p to=91000p
.meas tran tl_s4_59 when v(s4)=0.9 cross=last from=89500p to=91000p
.meas tran tl_s5_59 when v(s5)=0.9 cross=last from=89500p to=91000p
.meas tran tl_s6_59 when v(s6)=0.9 cross=last from=89500p to=91000p
.meas tran tl_s7_59 when v(s7)=0.9 cross=last from=89500p to=91000p
.meas tran tl_c4_59 when v(c4)=0.9 cross=last from=89500p to=91000p
.meas tran tl_c8_59 when v(c8)=0.9 cross=last from=89500p to=91000p
.meas tran v_s0_60 find v(s0) at=92425p
.meas tran v_s1_60 find v(s1) at=92425p
.meas tran v_s2_60 find v(s2) at=92425p
.meas tran v_s3_60 find v(s3) at=92425p
.meas tran v_s4_60 find v(s4) at=92425p
.meas tran v_s5_60 find v(s5) at=92425p
.meas tran v_s6_60 find v(s6) at=92425p
.meas tran v_s7_60 find v(s7) at=92425p
.meas tran v_c4_60 find v(c4) at=92425p
.meas tran v_c8_60 find v(c8) at=92425p
.meas tran tl_s0_60 when v(s0)=0.9 cross=last from=91000p to=92500p
.meas tran tl_s1_60 when v(s1)=0.9 cross=last from=91000p to=92500p
.meas tran tl_s2_60 when v(s2)=0.9 cross=last from=91000p to=92500p
.meas tran tl_s3_60 when v(s3)=0.9 cross=last from=91000p to=92500p
.meas tran tl_s4_60 when v(s4)=0.9 cross=last from=91000p to=92500p
.meas tran tl_s5_60 when v(s5)=0.9 cross=last from=91000p to=92500p
.meas tran tl_s6_60 when v(s6)=0.9 cross=last from=91000p to=92500p
.meas tran tl_s7_60 when v(s7)=0.9 cross=last from=91000p to=92500p
.meas tran tl_c4_60 when v(c4)=0.9 cross=last from=91000p to=92500p
.meas tran tl_c8_60 when v(c8)=0.9 cross=last from=91000p to=92500p
.meas tran v_s0_61 find v(s0) at=93925p
.meas tran v_s1_61 find v(s1) at=93925p
.meas tran v_s2_61 find v(s2) at=93925p
.meas tran v_s3_61 find v(s3) at=93925p
.meas tran v_s4_61 find v(s4) at=93925p
.meas tran v_s5_61 find v(s5) at=93925p
.meas tran v_s6_61 find v(s6) at=93925p
.meas tran v_s7_61 find v(s7) at=93925p
.meas tran v_c4_61 find v(c4) at=93925p
.meas tran v_c8_61 find v(c8) at=93925p
.meas tran tl_s0_61 when v(s0)=0.9 cross=last from=92500p to=94000p
.meas tran tl_s1_61 when v(s1)=0.9 cross=last from=92500p to=94000p
.meas tran tl_s2_61 when v(s2)=0.9 cross=last from=92500p to=94000p
.meas tran tl_s3_61 when v(s3)=0.9 cross=last from=92500p to=94000p
.meas tran tl_s4_61 when v(s4)=0.9 cross=last from=92500p to=94000p
.meas tran tl_s5_61 when v(s5)=0.9 cross=last from=92500p to=94000p
.meas tran tl_s6_61 when v(s6)=0.9 cross=last from=92500p to=94000p
.meas tran tl_s7_61 when v(s7)=0.9 cross=last from=92500p to=94000p
.meas tran tl_c4_61 when v(c4)=0.9 cross=last from=92500p to=94000p
.meas tran tl_c8_61 when v(c8)=0.9 cross=last from=92500p to=94000p
.meas tran v_s0_62 find v(s0) at=95425p
.meas tran v_s1_62 find v(s1) at=95425p
.meas tran v_s2_62 find v(s2) at=95425p
.meas tran v_s3_62 find v(s3) at=95425p
.meas tran v_s4_62 find v(s4) at=95425p
.meas tran v_s5_62 find v(s5) at=95425p
.meas tran v_s6_62 find v(s6) at=95425p
.meas tran v_s7_62 find v(s7) at=95425p
.meas tran v_c4_62 find v(c4) at=95425p
.meas tran v_c8_62 find v(c8) at=95425p
.meas tran tl_s0_62 when v(s0)=0.9 cross=last from=94000p to=95500p
.meas tran tl_s1_62 when v(s1)=0.9 cross=last from=94000p to=95500p
.meas tran tl_s2_62 when v(s2)=0.9 cross=last from=94000p to=95500p
.meas tran tl_s3_62 when v(s3)=0.9 cross=last from=94000p to=95500p
.meas tran tl_s4_62 when v(s4)=0.9 cross=last from=94000p to=95500p
.meas tran tl_s5_62 when v(s5)=0.9 cross=last from=94000p to=95500p
.meas tran tl_s6_62 when v(s6)=0.9 cross=last from=94000p to=95500p
.meas tran tl_s7_62 when v(s7)=0.9 cross=last from=94000p to=95500p
.meas tran tl_c4_62 when v(c4)=0.9 cross=last from=94000p to=95500p
.meas tran tl_c8_62 when v(c8)=0.9 cross=last from=94000p to=95500p
.meas tran v_s0_63 find v(s0) at=96925p
.meas tran v_s1_63 find v(s1) at=96925p
.meas tran v_s2_63 find v(s2) at=96925p
.meas tran v_s3_63 find v(s3) at=96925p
.meas tran v_s4_63 find v(s4) at=96925p
.meas tran v_s5_63 find v(s5) at=96925p
.meas tran v_s6_63 find v(s6) at=96925p
.meas tran v_s7_63 find v(s7) at=96925p
.meas tran v_c4_63 find v(c4) at=96925p
.meas tran v_c8_63 find v(c8) at=96925p
.meas tran tl_s0_63 when v(s0)=0.9 cross=last from=95500p to=97000p
.meas tran tl_s1_63 when v(s1)=0.9 cross=last from=95500p to=97000p
.meas tran tl_s2_63 when v(s2)=0.9 cross=last from=95500p to=97000p
.meas tran tl_s3_63 when v(s3)=0.9 cross=last from=95500p to=97000p
.meas tran tl_s4_63 when v(s4)=0.9 cross=last from=95500p to=97000p
.meas tran tl_s5_63 when v(s5)=0.9 cross=last from=95500p to=97000p
.meas tran tl_s6_63 when v(s6)=0.9 cross=last from=95500p to=97000p
.meas tran tl_s7_63 when v(s7)=0.9 cross=last from=95500p to=97000p
.meas tran tl_c4_63 when v(c4)=0.9 cross=last from=95500p to=97000p
.meas tran tl_c8_63 when v(c8)=0.9 cross=last from=95500p to=97000p
.meas tran v_s0_64 find v(s0) at=98425p
.meas tran v_s1_64 find v(s1) at=98425p
.meas tran v_s2_64 find v(s2) at=98425p
.meas tran v_s3_64 find v(s3) at=98425p
.meas tran v_s4_64 find v(s4) at=98425p
.meas tran v_s5_64 find v(s5) at=98425p
.meas tran v_s6_64 find v(s6) at=98425p
.meas tran v_s7_64 find v(s7) at=98425p
.meas tran v_c4_64 find v(c4) at=98425p
.meas tran v_c8_64 find v(c8) at=98425p
.meas tran tl_s0_64 when v(s0)=0.9 cross=last from=97000p to=98500p
.meas tran tl_s1_64 when v(s1)=0.9 cross=last from=97000p to=98500p
.meas tran tl_s2_64 when v(s2)=0.9 cross=last from=97000p to=98500p
.meas tran tl_s3_64 when v(s3)=0.9 cross=last from=97000p to=98500p
.meas tran tl_s4_64 when v(s4)=0.9 cross=last from=97000p to=98500p
.meas tran tl_s5_64 when v(s5)=0.9 cross=last from=97000p to=98500p
.meas tran tl_s6_64 when v(s6)=0.9 cross=last from=97000p to=98500p
.meas tran tl_s7_64 when v(s7)=0.9 cross=last from=97000p to=98500p
.meas tran tl_c4_64 when v(c4)=0.9 cross=last from=97000p to=98500p
.meas tran tl_c8_64 when v(c8)=0.9 cross=last from=97000p to=98500p
.meas tran v_s0_65 find v(s0) at=99925p
.meas tran v_s1_65 find v(s1) at=99925p
.meas tran v_s2_65 find v(s2) at=99925p
.meas tran v_s3_65 find v(s3) at=99925p
.meas tran v_s4_65 find v(s4) at=99925p
.meas tran v_s5_65 find v(s5) at=99925p
.meas tran v_s6_65 find v(s6) at=99925p
.meas tran v_s7_65 find v(s7) at=99925p
.meas tran v_c4_65 find v(c4) at=99925p
.meas tran v_c8_65 find v(c8) at=99925p
.meas tran tl_s0_65 when v(s0)=0.9 cross=last from=98500p to=100000p
.meas tran tl_s1_65 when v(s1)=0.9 cross=last from=98500p to=100000p
.meas tran tl_s2_65 when v(s2)=0.9 cross=last from=98500p to=100000p
.meas tran tl_s3_65 when v(s3)=0.9 cross=last from=98500p to=100000p
.meas tran tl_s4_65 when v(s4)=0.9 cross=last from=98500p to=100000p
.meas tran tl_s5_65 when v(s5)=0.9 cross=last from=98500p to=100000p
.meas tran tl_s6_65 when v(s6)=0.9 cross=last from=98500p to=100000p
.meas tran tl_s7_65 when v(s7)=0.9 cross=last from=98500p to=100000p
.meas tran tl_c4_65 when v(c4)=0.9 cross=last from=98500p to=100000p
.meas tran tl_c8_65 when v(c8)=0.9 cross=last from=98500p to=100000p
.meas tran v_s0_66 find v(s0) at=101425p
.meas tran v_s1_66 find v(s1) at=101425p
.meas tran v_s2_66 find v(s2) at=101425p
.meas tran v_s3_66 find v(s3) at=101425p
.meas tran v_s4_66 find v(s4) at=101425p
.meas tran v_s5_66 find v(s5) at=101425p
.meas tran v_s6_66 find v(s6) at=101425p
.meas tran v_s7_66 find v(s7) at=101425p
.meas tran v_c4_66 find v(c4) at=101425p
.meas tran v_c8_66 find v(c8) at=101425p
.meas tran tl_s0_66 when v(s0)=0.9 cross=last from=100000p to=101500p
.meas tran tl_s1_66 when v(s1)=0.9 cross=last from=100000p to=101500p
.meas tran tl_s2_66 when v(s2)=0.9 cross=last from=100000p to=101500p
.meas tran tl_s3_66 when v(s3)=0.9 cross=last from=100000p to=101500p
.meas tran tl_s4_66 when v(s4)=0.9 cross=last from=100000p to=101500p
.meas tran tl_s5_66 when v(s5)=0.9 cross=last from=100000p to=101500p
.meas tran tl_s6_66 when v(s6)=0.9 cross=last from=100000p to=101500p
.meas tran tl_s7_66 when v(s7)=0.9 cross=last from=100000p to=101500p
.meas tran tl_c4_66 when v(c4)=0.9 cross=last from=100000p to=101500p
.meas tran tl_c8_66 when v(c8)=0.9 cross=last from=100000p to=101500p
.meas tran v_s0_67 find v(s0) at=102925p
.meas tran v_s1_67 find v(s1) at=102925p
.meas tran v_s2_67 find v(s2) at=102925p
.meas tran v_s3_67 find v(s3) at=102925p
.meas tran v_s4_67 find v(s4) at=102925p
.meas tran v_s5_67 find v(s5) at=102925p
.meas tran v_s6_67 find v(s6) at=102925p
.meas tran v_s7_67 find v(s7) at=102925p
.meas tran v_c4_67 find v(c4) at=102925p
.meas tran v_c8_67 find v(c8) at=102925p
.meas tran tl_s0_67 when v(s0)=0.9 cross=last from=101500p to=103000p
.meas tran tl_s1_67 when v(s1)=0.9 cross=last from=101500p to=103000p
.meas tran tl_s2_67 when v(s2)=0.9 cross=last from=101500p to=103000p
.meas tran tl_s3_67 when v(s3)=0.9 cross=last from=101500p to=103000p
.meas tran tl_s4_67 when v(s4)=0.9 cross=last from=101500p to=103000p
.meas tran tl_s5_67 when v(s5)=0.9 cross=last from=101500p to=103000p
.meas tran tl_s6_67 when v(s6)=0.9 cross=last from=101500p to=103000p
.meas tran tl_s7_67 when v(s7)=0.9 cross=last from=101500p to=103000p
.meas tran tl_c4_67 when v(c4)=0.9 cross=last from=101500p to=103000p
.meas tran tl_c8_67 when v(c8)=0.9 cross=last from=101500p to=103000p
.meas tran v_s0_68 find v(s0) at=104425p
.meas tran v_s1_68 find v(s1) at=104425p
.meas tran v_s2_68 find v(s2) at=104425p
.meas tran v_s3_68 find v(s3) at=104425p
.meas tran v_s4_68 find v(s4) at=104425p
.meas tran v_s5_68 find v(s5) at=104425p
.meas tran v_s6_68 find v(s6) at=104425p
.meas tran v_s7_68 find v(s7) at=104425p
.meas tran v_c4_68 find v(c4) at=104425p
.meas tran v_c8_68 find v(c8) at=104425p
.meas tran tl_s0_68 when v(s0)=0.9 cross=last from=103000p to=104500p
.meas tran tl_s1_68 when v(s1)=0.9 cross=last from=103000p to=104500p
.meas tran tl_s2_68 when v(s2)=0.9 cross=last from=103000p to=104500p
.meas tran tl_s3_68 when v(s3)=0.9 cross=last from=103000p to=104500p
.meas tran tl_s4_68 when v(s4)=0.9 cross=last from=103000p to=104500p
.meas tran tl_s5_68 when v(s5)=0.9 cross=last from=103000p to=104500p
.meas tran tl_s6_68 when v(s6)=0.9 cross=last from=103000p to=104500p
.meas tran tl_s7_68 when v(s7)=0.9 cross=last from=103000p to=104500p
.meas tran tl_c4_68 when v(c4)=0.9 cross=last from=103000p to=104500p
.meas tran tl_c8_68 when v(c8)=0.9 cross=last from=103000p to=104500p
.meas tran v_s0_69 find v(s0) at=105925p
.meas tran v_s1_69 find v(s1) at=105925p
.meas tran v_s2_69 find v(s2) at=105925p
.meas tran v_s3_69 find v(s3) at=105925p
.meas tran v_s4_69 find v(s4) at=105925p
.meas tran v_s5_69 find v(s5) at=105925p
.meas tran v_s6_69 find v(s6) at=105925p
.meas tran v_s7_69 find v(s7) at=105925p
.meas tran v_c4_69 find v(c4) at=105925p
.meas tran v_c8_69 find v(c8) at=105925p
.meas tran tl_s0_69 when v(s0)=0.9 cross=last from=104500p to=106000p
.meas tran tl_s1_69 when v(s1)=0.9 cross=last from=104500p to=106000p
.meas tran tl_s2_69 when v(s2)=0.9 cross=last from=104500p to=106000p
.meas tran tl_s3_69 when v(s3)=0.9 cross=last from=104500p to=106000p
.meas tran tl_s4_69 when v(s4)=0.9 cross=last from=104500p to=106000p
.meas tran tl_s5_69 when v(s5)=0.9 cross=last from=104500p to=106000p
.meas tran tl_s6_69 when v(s6)=0.9 cross=last from=104500p to=106000p
.meas tran tl_s7_69 when v(s7)=0.9 cross=last from=104500p to=106000p
.meas tran tl_c4_69 when v(c4)=0.9 cross=last from=104500p to=106000p
.meas tran tl_c8_69 when v(c8)=0.9 cross=last from=104500p to=106000p
.meas tran v_s0_70 find v(s0) at=107425p
.meas tran v_s1_70 find v(s1) at=107425p
.meas tran v_s2_70 find v(s2) at=107425p
.meas tran v_s3_70 find v(s3) at=107425p
.meas tran v_s4_70 find v(s4) at=107425p
.meas tran v_s5_70 find v(s5) at=107425p
.meas tran v_s6_70 find v(s6) at=107425p
.meas tran v_s7_70 find v(s7) at=107425p
.meas tran v_c4_70 find v(c4) at=107425p
.meas tran v_c8_70 find v(c8) at=107425p
.meas tran tl_s0_70 when v(s0)=0.9 cross=last from=106000p to=107500p
.meas tran tl_s1_70 when v(s1)=0.9 cross=last from=106000p to=107500p
.meas tran tl_s2_70 when v(s2)=0.9 cross=last from=106000p to=107500p
.meas tran tl_s3_70 when v(s3)=0.9 cross=last from=106000p to=107500p
.meas tran tl_s4_70 when v(s4)=0.9 cross=last from=106000p to=107500p
.meas tran tl_s5_70 when v(s5)=0.9 cross=last from=106000p to=107500p
.meas tran tl_s6_70 when v(s6)=0.9 cross=last from=106000p to=107500p
.meas tran tl_s7_70 when v(s7)=0.9 cross=last from=106000p to=107500p
.meas tran tl_c4_70 when v(c4)=0.9 cross=last from=106000p to=107500p
.meas tran tl_c8_70 when v(c8)=0.9 cross=last from=106000p to=107500p
.meas tran v_s0_71 find v(s0) at=108925p
.meas tran v_s1_71 find v(s1) at=108925p
.meas tran v_s2_71 find v(s2) at=108925p
.meas tran v_s3_71 find v(s3) at=108925p
.meas tran v_s4_71 find v(s4) at=108925p
.meas tran v_s5_71 find v(s5) at=108925p
.meas tran v_s6_71 find v(s6) at=108925p
.meas tran v_s7_71 find v(s7) at=108925p
.meas tran v_c4_71 find v(c4) at=108925p
.meas tran v_c8_71 find v(c8) at=108925p
.meas tran tl_s0_71 when v(s0)=0.9 cross=last from=107500p to=109000p
.meas tran tl_s1_71 when v(s1)=0.9 cross=last from=107500p to=109000p
.meas tran tl_s2_71 when v(s2)=0.9 cross=last from=107500p to=109000p
.meas tran tl_s3_71 when v(s3)=0.9 cross=last from=107500p to=109000p
.meas tran tl_s4_71 when v(s4)=0.9 cross=last from=107500p to=109000p
.meas tran tl_s5_71 when v(s5)=0.9 cross=last from=107500p to=109000p
.meas tran tl_s6_71 when v(s6)=0.9 cross=last from=107500p to=109000p
.meas tran tl_s7_71 when v(s7)=0.9 cross=last from=107500p to=109000p
.meas tran tl_c4_71 when v(c4)=0.9 cross=last from=107500p to=109000p
.meas tran tl_c8_71 when v(c8)=0.9 cross=last from=107500p to=109000p
.meas tran v_s0_72 find v(s0) at=110425p
.meas tran v_s1_72 find v(s1) at=110425p
.meas tran v_s2_72 find v(s2) at=110425p
.meas tran v_s3_72 find v(s3) at=110425p
.meas tran v_s4_72 find v(s4) at=110425p
.meas tran v_s5_72 find v(s5) at=110425p
.meas tran v_s6_72 find v(s6) at=110425p
.meas tran v_s7_72 find v(s7) at=110425p
.meas tran v_c4_72 find v(c4) at=110425p
.meas tran v_c8_72 find v(c8) at=110425p
.meas tran tl_s0_72 when v(s0)=0.9 cross=last from=109000p to=110500p
.meas tran tl_s1_72 when v(s1)=0.9 cross=last from=109000p to=110500p
.meas tran tl_s2_72 when v(s2)=0.9 cross=last from=109000p to=110500p
.meas tran tl_s3_72 when v(s3)=0.9 cross=last from=109000p to=110500p
.meas tran tl_s4_72 when v(s4)=0.9 cross=last from=109000p to=110500p
.meas tran tl_s5_72 when v(s5)=0.9 cross=last from=109000p to=110500p
.meas tran tl_s6_72 when v(s6)=0.9 cross=last from=109000p to=110500p
.meas tran tl_s7_72 when v(s7)=0.9 cross=last from=109000p to=110500p
.meas tran tl_c4_72 when v(c4)=0.9 cross=last from=109000p to=110500p
.meas tran tl_c8_72 when v(c8)=0.9 cross=last from=109000p to=110500p
.meas tran v_s0_73 find v(s0) at=111925p
.meas tran v_s1_73 find v(s1) at=111925p
.meas tran v_s2_73 find v(s2) at=111925p
.meas tran v_s3_73 find v(s3) at=111925p
.meas tran v_s4_73 find v(s4) at=111925p
.meas tran v_s5_73 find v(s5) at=111925p
.meas tran v_s6_73 find v(s6) at=111925p
.meas tran v_s7_73 find v(s7) at=111925p
.meas tran v_c4_73 find v(c4) at=111925p
.meas tran v_c8_73 find v(c8) at=111925p
.meas tran tl_s0_73 when v(s0)=0.9 cross=last from=110500p to=112000p
.meas tran tl_s1_73 when v(s1)=0.9 cross=last from=110500p to=112000p
.meas tran tl_s2_73 when v(s2)=0.9 cross=last from=110500p to=112000p
.meas tran tl_s3_73 when v(s3)=0.9 cross=last from=110500p to=112000p
.meas tran tl_s4_73 when v(s4)=0.9 cross=last from=110500p to=112000p
.meas tran tl_s5_73 when v(s5)=0.9 cross=last from=110500p to=112000p
.meas tran tl_s6_73 when v(s6)=0.9 cross=last from=110500p to=112000p
.meas tran tl_s7_73 when v(s7)=0.9 cross=last from=110500p to=112000p
.meas tran tl_c4_73 when v(c4)=0.9 cross=last from=110500p to=112000p
.meas tran tl_c8_73 when v(c8)=0.9 cross=last from=110500p to=112000p
.meas tran v_s0_74 find v(s0) at=113425p
.meas tran v_s1_74 find v(s1) at=113425p
.meas tran v_s2_74 find v(s2) at=113425p
.meas tran v_s3_74 find v(s3) at=113425p
.meas tran v_s4_74 find v(s4) at=113425p
.meas tran v_s5_74 find v(s5) at=113425p
.meas tran v_s6_74 find v(s6) at=113425p
.meas tran v_s7_74 find v(s7) at=113425p
.meas tran v_c4_74 find v(c4) at=113425p
.meas tran v_c8_74 find v(c8) at=113425p
.meas tran tl_s0_74 when v(s0)=0.9 cross=last from=112000p to=113500p
.meas tran tl_s1_74 when v(s1)=0.9 cross=last from=112000p to=113500p
.meas tran tl_s2_74 when v(s2)=0.9 cross=last from=112000p to=113500p
.meas tran tl_s3_74 when v(s3)=0.9 cross=last from=112000p to=113500p
.meas tran tl_s4_74 when v(s4)=0.9 cross=last from=112000p to=113500p
.meas tran tl_s5_74 when v(s5)=0.9 cross=last from=112000p to=113500p
.meas tran tl_s6_74 when v(s6)=0.9 cross=last from=112000p to=113500p
.meas tran tl_s7_74 when v(s7)=0.9 cross=last from=112000p to=113500p
.meas tran tl_c4_74 when v(c4)=0.9 cross=last from=112000p to=113500p
.meas tran tl_c8_74 when v(c8)=0.9 cross=last from=112000p to=113500p
.meas tran v_s0_75 find v(s0) at=114925p
.meas tran v_s1_75 find v(s1) at=114925p
.meas tran v_s2_75 find v(s2) at=114925p
.meas tran v_s3_75 find v(s3) at=114925p
.meas tran v_s4_75 find v(s4) at=114925p
.meas tran v_s5_75 find v(s5) at=114925p
.meas tran v_s6_75 find v(s6) at=114925p
.meas tran v_s7_75 find v(s7) at=114925p
.meas tran v_c4_75 find v(c4) at=114925p
.meas tran v_c8_75 find v(c8) at=114925p
.meas tran tl_s0_75 when v(s0)=0.9 cross=last from=113500p to=115000p
.meas tran tl_s1_75 when v(s1)=0.9 cross=last from=113500p to=115000p
.meas tran tl_s2_75 when v(s2)=0.9 cross=last from=113500p to=115000p
.meas tran tl_s3_75 when v(s3)=0.9 cross=last from=113500p to=115000p
.meas tran tl_s4_75 when v(s4)=0.9 cross=last from=113500p to=115000p
.meas tran tl_s5_75 when v(s5)=0.9 cross=last from=113500p to=115000p
.meas tran tl_s6_75 when v(s6)=0.9 cross=last from=113500p to=115000p
.meas tran tl_s7_75 when v(s7)=0.9 cross=last from=113500p to=115000p
.meas tran tl_c4_75 when v(c4)=0.9 cross=last from=113500p to=115000p
.meas tran tl_c8_75 when v(c8)=0.9 cross=last from=113500p to=115000p
.meas tran v_s0_76 find v(s0) at=116425p
.meas tran v_s1_76 find v(s1) at=116425p
.meas tran v_s2_76 find v(s2) at=116425p
.meas tran v_s3_76 find v(s3) at=116425p
.meas tran v_s4_76 find v(s4) at=116425p
.meas tran v_s5_76 find v(s5) at=116425p
.meas tran v_s6_76 find v(s6) at=116425p
.meas tran v_s7_76 find v(s7) at=116425p
.meas tran v_c4_76 find v(c4) at=116425p
.meas tran v_c8_76 find v(c8) at=116425p
.meas tran tl_s0_76 when v(s0)=0.9 cross=last from=115000p to=116500p
.meas tran tl_s1_76 when v(s1)=0.9 cross=last from=115000p to=116500p
.meas tran tl_s2_76 when v(s2)=0.9 cross=last from=115000p to=116500p
.meas tran tl_s3_76 when v(s3)=0.9 cross=last from=115000p to=116500p
.meas tran tl_s4_76 when v(s4)=0.9 cross=last from=115000p to=116500p
.meas tran tl_s5_76 when v(s5)=0.9 cross=last from=115000p to=116500p
.meas tran tl_s6_76 when v(s6)=0.9 cross=last from=115000p to=116500p
.meas tran tl_s7_76 when v(s7)=0.9 cross=last from=115000p to=116500p
.meas tran tl_c4_76 when v(c4)=0.9 cross=last from=115000p to=116500p
.meas tran tl_c8_76 when v(c8)=0.9 cross=last from=115000p to=116500p
.meas tran v_s0_77 find v(s0) at=117925p
.meas tran v_s1_77 find v(s1) at=117925p
.meas tran v_s2_77 find v(s2) at=117925p
.meas tran v_s3_77 find v(s3) at=117925p
.meas tran v_s4_77 find v(s4) at=117925p
.meas tran v_s5_77 find v(s5) at=117925p
.meas tran v_s6_77 find v(s6) at=117925p
.meas tran v_s7_77 find v(s7) at=117925p
.meas tran v_c4_77 find v(c4) at=117925p
.meas tran v_c8_77 find v(c8) at=117925p
.meas tran tl_s0_77 when v(s0)=0.9 cross=last from=116500p to=118000p
.meas tran tl_s1_77 when v(s1)=0.9 cross=last from=116500p to=118000p
.meas tran tl_s2_77 when v(s2)=0.9 cross=last from=116500p to=118000p
.meas tran tl_s3_77 when v(s3)=0.9 cross=last from=116500p to=118000p
.meas tran tl_s4_77 when v(s4)=0.9 cross=last from=116500p to=118000p
.meas tran tl_s5_77 when v(s5)=0.9 cross=last from=116500p to=118000p
.meas tran tl_s6_77 when v(s6)=0.9 cross=last from=116500p to=118000p
.meas tran tl_s7_77 when v(s7)=0.9 cross=last from=116500p to=118000p
.meas tran tl_c4_77 when v(c4)=0.9 cross=last from=116500p to=118000p
.meas tran tl_c8_77 when v(c8)=0.9 cross=last from=116500p to=118000p
.meas tran v_s0_78 find v(s0) at=119425p
.meas tran v_s1_78 find v(s1) at=119425p
.meas tran v_s2_78 find v(s2) at=119425p
.meas tran v_s3_78 find v(s3) at=119425p
.meas tran v_s4_78 find v(s4) at=119425p
.meas tran v_s5_78 find v(s5) at=119425p
.meas tran v_s6_78 find v(s6) at=119425p
.meas tran v_s7_78 find v(s7) at=119425p
.meas tran v_c4_78 find v(c4) at=119425p
.meas tran v_c8_78 find v(c8) at=119425p
.meas tran tl_s0_78 when v(s0)=0.9 cross=last from=118000p to=119500p
.meas tran tl_s1_78 when v(s1)=0.9 cross=last from=118000p to=119500p
.meas tran tl_s2_78 when v(s2)=0.9 cross=last from=118000p to=119500p
.meas tran tl_s3_78 when v(s3)=0.9 cross=last from=118000p to=119500p
.meas tran tl_s4_78 when v(s4)=0.9 cross=last from=118000p to=119500p
.meas tran tl_s5_78 when v(s5)=0.9 cross=last from=118000p to=119500p
.meas tran tl_s6_78 when v(s6)=0.9 cross=last from=118000p to=119500p
.meas tran tl_s7_78 when v(s7)=0.9 cross=last from=118000p to=119500p
.meas tran tl_c4_78 when v(c4)=0.9 cross=last from=118000p to=119500p
.meas tran tl_c8_78 when v(c8)=0.9 cross=last from=118000p to=119500p
.meas tran v_s0_79 find v(s0) at=120925p
.meas tran v_s1_79 find v(s1) at=120925p
.meas tran v_s2_79 find v(s2) at=120925p
.meas tran v_s3_79 find v(s3) at=120925p
.meas tran v_s4_79 find v(s4) at=120925p
.meas tran v_s5_79 find v(s5) at=120925p
.meas tran v_s6_79 find v(s6) at=120925p
.meas tran v_s7_79 find v(s7) at=120925p
.meas tran v_c4_79 find v(c4) at=120925p
.meas tran v_c8_79 find v(c8) at=120925p
.meas tran tl_s0_79 when v(s0)=0.9 cross=last from=119500p to=121000p
.meas tran tl_s1_79 when v(s1)=0.9 cross=last from=119500p to=121000p
.meas tran tl_s2_79 when v(s2)=0.9 cross=last from=119500p to=121000p
.meas tran tl_s3_79 when v(s3)=0.9 cross=last from=119500p to=121000p
.meas tran tl_s4_79 when v(s4)=0.9 cross=last from=119500p to=121000p
.meas tran tl_s5_79 when v(s5)=0.9 cross=last from=119500p to=121000p
.meas tran tl_s6_79 when v(s6)=0.9 cross=last from=119500p to=121000p
.meas tran tl_s7_79 when v(s7)=0.9 cross=last from=119500p to=121000p
.meas tran tl_c4_79 when v(c4)=0.9 cross=last from=119500p to=121000p
.meas tran tl_c8_79 when v(c8)=0.9 cross=last from=119500p to=121000p
.meas tran v_s0_80 find v(s0) at=122425p
.meas tran v_s1_80 find v(s1) at=122425p
.meas tran v_s2_80 find v(s2) at=122425p
.meas tran v_s3_80 find v(s3) at=122425p
.meas tran v_s4_80 find v(s4) at=122425p
.meas tran v_s5_80 find v(s5) at=122425p
.meas tran v_s6_80 find v(s6) at=122425p
.meas tran v_s7_80 find v(s7) at=122425p
.meas tran v_c4_80 find v(c4) at=122425p
.meas tran v_c8_80 find v(c8) at=122425p
.meas tran tl_s0_80 when v(s0)=0.9 cross=last from=121000p to=122500p
.meas tran tl_s1_80 when v(s1)=0.9 cross=last from=121000p to=122500p
.meas tran tl_s2_80 when v(s2)=0.9 cross=last from=121000p to=122500p
.meas tran tl_s3_80 when v(s3)=0.9 cross=last from=121000p to=122500p
.meas tran tl_s4_80 when v(s4)=0.9 cross=last from=121000p to=122500p
.meas tran tl_s5_80 when v(s5)=0.9 cross=last from=121000p to=122500p
.meas tran tl_s6_80 when v(s6)=0.9 cross=last from=121000p to=122500p
.meas tran tl_s7_80 when v(s7)=0.9 cross=last from=121000p to=122500p
.meas tran tl_c4_80 when v(c4)=0.9 cross=last from=121000p to=122500p
.meas tran tl_c8_80 when v(c8)=0.9 cross=last from=121000p to=122500p
.meas tran v_s0_81 find v(s0) at=123925p
.meas tran v_s1_81 find v(s1) at=123925p
.meas tran v_s2_81 find v(s2) at=123925p
.meas tran v_s3_81 find v(s3) at=123925p
.meas tran v_s4_81 find v(s4) at=123925p
.meas tran v_s5_81 find v(s5) at=123925p
.meas tran v_s6_81 find v(s6) at=123925p
.meas tran v_s7_81 find v(s7) at=123925p
.meas tran v_c4_81 find v(c4) at=123925p
.meas tran v_c8_81 find v(c8) at=123925p
.meas tran tl_s0_81 when v(s0)=0.9 cross=last from=122500p to=124000p
.meas tran tl_s1_81 when v(s1)=0.9 cross=last from=122500p to=124000p
.meas tran tl_s2_81 when v(s2)=0.9 cross=last from=122500p to=124000p
.meas tran tl_s3_81 when v(s3)=0.9 cross=last from=122500p to=124000p
.meas tran tl_s4_81 when v(s4)=0.9 cross=last from=122500p to=124000p
.meas tran tl_s5_81 when v(s5)=0.9 cross=last from=122500p to=124000p
.meas tran tl_s6_81 when v(s6)=0.9 cross=last from=122500p to=124000p
.meas tran tl_s7_81 when v(s7)=0.9 cross=last from=122500p to=124000p
.meas tran tl_c4_81 when v(c4)=0.9 cross=last from=122500p to=124000p
.meas tran tl_c8_81 when v(c8)=0.9 cross=last from=122500p to=124000p
.meas tran v_s0_82 find v(s0) at=125425p
.meas tran v_s1_82 find v(s1) at=125425p
.meas tran v_s2_82 find v(s2) at=125425p
.meas tran v_s3_82 find v(s3) at=125425p
.meas tran v_s4_82 find v(s4) at=125425p
.meas tran v_s5_82 find v(s5) at=125425p
.meas tran v_s6_82 find v(s6) at=125425p
.meas tran v_s7_82 find v(s7) at=125425p
.meas tran v_c4_82 find v(c4) at=125425p
.meas tran v_c8_82 find v(c8) at=125425p
.meas tran tl_s0_82 when v(s0)=0.9 cross=last from=124000p to=125500p
.meas tran tl_s1_82 when v(s1)=0.9 cross=last from=124000p to=125500p
.meas tran tl_s2_82 when v(s2)=0.9 cross=last from=124000p to=125500p
.meas tran tl_s3_82 when v(s3)=0.9 cross=last from=124000p to=125500p
.meas tran tl_s4_82 when v(s4)=0.9 cross=last from=124000p to=125500p
.meas tran tl_s5_82 when v(s5)=0.9 cross=last from=124000p to=125500p
.meas tran tl_s6_82 when v(s6)=0.9 cross=last from=124000p to=125500p
.meas tran tl_s7_82 when v(s7)=0.9 cross=last from=124000p to=125500p
.meas tran tl_c4_82 when v(c4)=0.9 cross=last from=124000p to=125500p
.meas tran tl_c8_82 when v(c8)=0.9 cross=last from=124000p to=125500p
.meas tran v_s0_83 find v(s0) at=126925p
.meas tran v_s1_83 find v(s1) at=126925p
.meas tran v_s2_83 find v(s2) at=126925p
.meas tran v_s3_83 find v(s3) at=126925p
.meas tran v_s4_83 find v(s4) at=126925p
.meas tran v_s5_83 find v(s5) at=126925p
.meas tran v_s6_83 find v(s6) at=126925p
.meas tran v_s7_83 find v(s7) at=126925p
.meas tran v_c4_83 find v(c4) at=126925p
.meas tran v_c8_83 find v(c8) at=126925p
.meas tran tl_s0_83 when v(s0)=0.9 cross=last from=125500p to=127000p
.meas tran tl_s1_83 when v(s1)=0.9 cross=last from=125500p to=127000p
.meas tran tl_s2_83 when v(s2)=0.9 cross=last from=125500p to=127000p
.meas tran tl_s3_83 when v(s3)=0.9 cross=last from=125500p to=127000p
.meas tran tl_s4_83 when v(s4)=0.9 cross=last from=125500p to=127000p
.meas tran tl_s5_83 when v(s5)=0.9 cross=last from=125500p to=127000p
.meas tran tl_s6_83 when v(s6)=0.9 cross=last from=125500p to=127000p
.meas tran tl_s7_83 when v(s7)=0.9 cross=last from=125500p to=127000p
.meas tran tl_c4_83 when v(c4)=0.9 cross=last from=125500p to=127000p
.meas tran tl_c8_83 when v(c8)=0.9 cross=last from=125500p to=127000p
.meas tran v_s0_84 find v(s0) at=128425p
.meas tran v_s1_84 find v(s1) at=128425p
.meas tran v_s2_84 find v(s2) at=128425p
.meas tran v_s3_84 find v(s3) at=128425p
.meas tran v_s4_84 find v(s4) at=128425p
.meas tran v_s5_84 find v(s5) at=128425p
.meas tran v_s6_84 find v(s6) at=128425p
.meas tran v_s7_84 find v(s7) at=128425p
.meas tran v_c4_84 find v(c4) at=128425p
.meas tran v_c8_84 find v(c8) at=128425p
.meas tran tl_s0_84 when v(s0)=0.9 cross=last from=127000p to=128500p
.meas tran tl_s1_84 when v(s1)=0.9 cross=last from=127000p to=128500p
.meas tran tl_s2_84 when v(s2)=0.9 cross=last from=127000p to=128500p
.meas tran tl_s3_84 when v(s3)=0.9 cross=last from=127000p to=128500p
.meas tran tl_s4_84 when v(s4)=0.9 cross=last from=127000p to=128500p
.meas tran tl_s5_84 when v(s5)=0.9 cross=last from=127000p to=128500p
.meas tran tl_s6_84 when v(s6)=0.9 cross=last from=127000p to=128500p
.meas tran tl_s7_84 when v(s7)=0.9 cross=last from=127000p to=128500p
.meas tran tl_c4_84 when v(c4)=0.9 cross=last from=127000p to=128500p
.meas tran tl_c8_84 when v(c8)=0.9 cross=last from=127000p to=128500p
.meas tran v_s0_85 find v(s0) at=129925p
.meas tran v_s1_85 find v(s1) at=129925p
.meas tran v_s2_85 find v(s2) at=129925p
.meas tran v_s3_85 find v(s3) at=129925p
.meas tran v_s4_85 find v(s4) at=129925p
.meas tran v_s5_85 find v(s5) at=129925p
.meas tran v_s6_85 find v(s6) at=129925p
.meas tran v_s7_85 find v(s7) at=129925p
.meas tran v_c4_85 find v(c4) at=129925p
.meas tran v_c8_85 find v(c8) at=129925p
.meas tran tl_s0_85 when v(s0)=0.9 cross=last from=128500p to=130000p
.meas tran tl_s1_85 when v(s1)=0.9 cross=last from=128500p to=130000p
.meas tran tl_s2_85 when v(s2)=0.9 cross=last from=128500p to=130000p
.meas tran tl_s3_85 when v(s3)=0.9 cross=last from=128500p to=130000p
.meas tran tl_s4_85 when v(s4)=0.9 cross=last from=128500p to=130000p
.meas tran tl_s5_85 when v(s5)=0.9 cross=last from=128500p to=130000p
.meas tran tl_s6_85 when v(s6)=0.9 cross=last from=128500p to=130000p
.meas tran tl_s7_85 when v(s7)=0.9 cross=last from=128500p to=130000p
.meas tran tl_c4_85 when v(c4)=0.9 cross=last from=128500p to=130000p
.meas tran tl_c8_85 when v(c8)=0.9 cross=last from=128500p to=130000p
.meas tran v_s0_86 find v(s0) at=131425p
.meas tran v_s1_86 find v(s1) at=131425p
.meas tran v_s2_86 find v(s2) at=131425p
.meas tran v_s3_86 find v(s3) at=131425p
.meas tran v_s4_86 find v(s4) at=131425p
.meas tran v_s5_86 find v(s5) at=131425p
.meas tran v_s6_86 find v(s6) at=131425p
.meas tran v_s7_86 find v(s7) at=131425p
.meas tran v_c4_86 find v(c4) at=131425p
.meas tran v_c8_86 find v(c8) at=131425p
.meas tran tl_s0_86 when v(s0)=0.9 cross=last from=130000p to=131500p
.meas tran tl_s1_86 when v(s1)=0.9 cross=last from=130000p to=131500p
.meas tran tl_s2_86 when v(s2)=0.9 cross=last from=130000p to=131500p
.meas tran tl_s3_86 when v(s3)=0.9 cross=last from=130000p to=131500p
.meas tran tl_s4_86 when v(s4)=0.9 cross=last from=130000p to=131500p
.meas tran tl_s5_86 when v(s5)=0.9 cross=last from=130000p to=131500p
.meas tran tl_s6_86 when v(s6)=0.9 cross=last from=130000p to=131500p
.meas tran tl_s7_86 when v(s7)=0.9 cross=last from=130000p to=131500p
.meas tran tl_c4_86 when v(c4)=0.9 cross=last from=130000p to=131500p
.meas tran tl_c8_86 when v(c8)=0.9 cross=last from=130000p to=131500p
.meas tran v_s0_87 find v(s0) at=132925p
.meas tran v_s1_87 find v(s1) at=132925p
.meas tran v_s2_87 find v(s2) at=132925p
.meas tran v_s3_87 find v(s3) at=132925p
.meas tran v_s4_87 find v(s4) at=132925p
.meas tran v_s5_87 find v(s5) at=132925p
.meas tran v_s6_87 find v(s6) at=132925p
.meas tran v_s7_87 find v(s7) at=132925p
.meas tran v_c4_87 find v(c4) at=132925p
.meas tran v_c8_87 find v(c8) at=132925p
.meas tran tl_s0_87 when v(s0)=0.9 cross=last from=131500p to=133000p
.meas tran tl_s1_87 when v(s1)=0.9 cross=last from=131500p to=133000p
.meas tran tl_s2_87 when v(s2)=0.9 cross=last from=131500p to=133000p
.meas tran tl_s3_87 when v(s3)=0.9 cross=last from=131500p to=133000p
.meas tran tl_s4_87 when v(s4)=0.9 cross=last from=131500p to=133000p
.meas tran tl_s5_87 when v(s5)=0.9 cross=last from=131500p to=133000p
.meas tran tl_s6_87 when v(s6)=0.9 cross=last from=131500p to=133000p
.meas tran tl_s7_87 when v(s7)=0.9 cross=last from=131500p to=133000p
.meas tran tl_c4_87 when v(c4)=0.9 cross=last from=131500p to=133000p
.meas tran tl_c8_87 when v(c8)=0.9 cross=last from=131500p to=133000p
.meas tran v_s0_88 find v(s0) at=134425p
.meas tran v_s1_88 find v(s1) at=134425p
.meas tran v_s2_88 find v(s2) at=134425p
.meas tran v_s3_88 find v(s3) at=134425p
.meas tran v_s4_88 find v(s4) at=134425p
.meas tran v_s5_88 find v(s5) at=134425p
.meas tran v_s6_88 find v(s6) at=134425p
.meas tran v_s7_88 find v(s7) at=134425p
.meas tran v_c4_88 find v(c4) at=134425p
.meas tran v_c8_88 find v(c8) at=134425p
.meas tran tl_s0_88 when v(s0)=0.9 cross=last from=133000p to=134500p
.meas tran tl_s1_88 when v(s1)=0.9 cross=last from=133000p to=134500p
.meas tran tl_s2_88 when v(s2)=0.9 cross=last from=133000p to=134500p
.meas tran tl_s3_88 when v(s3)=0.9 cross=last from=133000p to=134500p
.meas tran tl_s4_88 when v(s4)=0.9 cross=last from=133000p to=134500p
.meas tran tl_s5_88 when v(s5)=0.9 cross=last from=133000p to=134500p
.meas tran tl_s6_88 when v(s6)=0.9 cross=last from=133000p to=134500p
.meas tran tl_s7_88 when v(s7)=0.9 cross=last from=133000p to=134500p
.meas tran tl_c4_88 when v(c4)=0.9 cross=last from=133000p to=134500p
.meas tran tl_c8_88 when v(c8)=0.9 cross=last from=133000p to=134500p
.end
