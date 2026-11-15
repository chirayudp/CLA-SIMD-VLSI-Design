* post_confirm.sp : POST-LAYOUT (extracted) 120 extra random vectors. Clock period 1256 ps, 120 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): B21 EA1 CC0 D00 081 0A1 771 E70 BB1 670 4A0 BC1 371 6F0 DB1 781 1F1 C80 361 F80 E00 221 FD1 181 A00 6B1 551 640 4B1 381 031 2B0 810 5F0 FE0 250 A10 1C0 021 190 480 FA0 3D1 B91 420 EE0 D21 F30 BA0 E00 EE1 061 181 C20 FB1 D60 391 AB0 2D1 1B0 C81 690 E91 EA0 4F0 0D1 E81 390 5D1 FD0 8A0 CE0 C10 521 D10 E51 040 C01 FE1 3C0 2D1 351 FE0 CA1 6A1 241 A31 F21 0C0 761 930 951 7C1 0C0 B31 250 750 450 220 CB0 D90 B21 310 4A0 AD1 DE1 DF0 6A0 D31 331 D11 5D1 F30 601 A40 920 910 8B0 6B1 461
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include 04_postlayout/cla4_reg_pex.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 578p 1256p)
Va0 a0 0 PWL(0 1.8 1603p 1.8 1653p 0 4115p 0 4165p 1.8 5371p 1.8 5421p 0 7883p 0 7933p 1.8 9139p 1.8 9189p 0 10395p 0 10445p 1.8 11651p 1.8 11701p 0 14163p 0 14213p 1.8 16675p 1.8 16725p 0 17931p 0 17981p 1.8 21699p 1.8 21749p 0 22955p 0 23005p 1.8 25467p 1.8 25517p 0 27979p 0 28029p 1.8 30491p 1.8 30541p 0 33003p 0 33053p 1.8 34259p 1.8 34309p 0 36771p 0 36821p 1.8 38027p 1.8 38077p 0 41795p 0 41845p 1.8 44307p 1.8 44357p 0 46819p 0 46869p 1.8 48075p 1.8 48125p 0 49331p 0 49381p 1.8 50587p 1.8 50637p 0 51843p 0 51893p 1.8 55611p 1.8 55661p 0 58123p 0 58173p 1.8 61891p 1.8 61941p 0 65659p 0 65709p 1.8 66915p 1.8 66965p 0 68171p 0 68221p 1.8 71939p 1.8 71989p 0 74451p 0 74501p 1.8 75707p 1.8 75757p 0 84499p 0 84549p 1.8 88267p 1.8 88317p 0 92035p 0 92085p 1.8 94547p 1.8 94597p 0 98315p 0 98365p 1.8 100827p 1.8 100877p 0 102083p 0 102133p 1.8 104595p 1.8 104645p 0 109619p 0 109669p 1.8 110875p 1.8 110925p 0 112131p 0 112181p 1.8 117155p 1.8 117205p 0 118411p 0 118461p 1.8 119667p 1.8 119717p 0 120923p 0 120973p 1.8 122179p 1.8 122229p 0 125947p 0 125997p 1.8 129715p 1.8 129765p 0 132227p 0 132277p 1.8 134739p 1.8 134789p 0 135995p 0 136045p 1.8 142275p 1.8 142325p 0 144787p 0 144837p 1.8 147299p 1.8 147349p 0)
Va1 a1 0 PWL(0 1.8 2859p 1.8 2909p 0 7883p 0 7933p 1.8 12907p 1.8 12957p 0 14163p 0 14213p 1.8 17931p 1.8 17981p 0 19187p 0 19237p 1.8 20443p 1.8 20493p 0 22955p 0 23005p 1.8 29235p 1.8 29285p 0 30491p 0 30541p 1.8 33003p 1.8 33053p 0 34259p 0 34309p 1.8 35515p 1.8 35565p 0 36771p 0 36821p 1.8 38027p 1.8 38077p 0 39283p 0 39333p 1.8 40539p 1.8 40589p 0 43051p 0 43101p 1.8 46819p 1.8 46869p 0 51843p 0 51893p 1.8 55611p 1.8 55661p 0 56867p 0 56917p 1.8 58123p 1.8 58173p 0 59379p 0 59429p 1.8 64403p 1.8 64453p 0 68171p 0 68221p 1.8 69427p 1.8 69477p 0 70683p 0 70733p 1.8 74451p 1.8 74501p 0 76963p 0 77013p 1.8 80731p 1.8 80781p 0 83243p 0 83293p 1.8 85755p 1.8 85805p 0 87011p 0 87061p 1.8 88267p 1.8 88317p 0 94547p 0 94597p 1.8 95803p 1.8 95853p 0 98315p 0 98365p 1.8 104595p 1.8 104645p 0 105851p 0 105901p 1.8 110875p 1.8 110925p 0 112131p 0 112181p 1.8 113387p 1.8 113437p 0 115899p 0 115949p 1.8 117155p 1.8 117205p 0 118411p 0 118461p 1.8 122179p 1.8 122229p 0 123435p 0 123485p 1.8 124691p 1.8 124741p 0 127203p 0 127253p 1.8 129715p 1.8 129765p 0 130971p 0 131021p 1.8 132227p 1.8 132277p 0 134739p 0 134789p 1.8 135995p 1.8 136045p 0 137251p 0 137301p 1.8 138507p 1.8 138557p 0 141019p 0 141069p 1.8 144787p 1.8 144837p 0 148555p 0 148605p 1.8 149811p 1.8 149861p 0)
Va2 a2 0 PWL(0 0 1603p 0 1653p 1.8 5371p 1.8 5421p 0 7883p 0 7933p 1.8 10395p 1.8 10445p 0 11651p 0 11701p 1.8 14163p 1.8 14213p 0 16675p 0 16725p 1.8 20443p 1.8 20493p 0 21699p 0 21749p 1.8 22955p 1.8 23005p 0 24211p 0 24261p 1.8 26723p 1.8 26773p 0 27979p 0 28029p 1.8 29235p 1.8 29285p 0 31747p 0 31797p 1.8 36771p 1.8 36821p 0 41795p 0 41845p 1.8 44307p 1.8 44357p 0 50587p 0 50637p 1.8 53099p 1.8 53149p 0 55611p 0 55661p 1.8 60635p 1.8 60685p 0 61891p 0 61941p 1.8 64403p 1.8 64453p 0 66915p 0 66965p 1.8 70683p 1.8 70733p 0 75707p 0 75757p 1.8 81987p 1.8 82037p 0 83243p 0 83293p 1.8 84499p 1.8 84549p 0 85755p 0 85805p 1.8 88267p 1.8 88317p 0 89523p 0 89573p 1.8 95803p 1.8 95853p 0 97059p 0 97109p 1.8 99571p 1.8 99621p 0 103339p 0 103389p 1.8 107107p 1.8 107157p 0 109619p 0 109669p 1.8 110875p 1.8 110925p 0 112131p 0 112181p 1.8 113387p 1.8 113437p 0 115899p 0 115949p 1.8 117155p 1.8 117205p 0 120923p 0 120973p 1.8 123435p 1.8 123485p 0 124691p 0 124741p 1.8 127203p 1.8 127253p 0 129715p 0 129765p 1.8 130971p 1.8 131021p 0 132227p 0 132277p 1.8 137251p 1.8 137301p 0 138507p 0 138557p 1.8 143531p 1.8 143581p 0 148555p 0 148605p 1.8)
Va3 a3 0 PWL(0 1.8 5371p 1.8 5421p 0 9139p 0 9189p 1.8 11651p 1.8 11701p 0 14163p 0 14213p 1.8 15419p 1.8 15469p 0 17931p 0 17981p 1.8 19187p 1.8 19237p 0 21699p 0 21749p 1.8 22955p 1.8 23005p 0 24211p 0 24261p 1.8 26723p 1.8 26773p 0 27979p 0 28029p 1.8 29235p 1.8 29285p 0 30491p 0 30541p 1.8 31747p 1.8 31797p 0 40539p 0 40589p 1.8 41795p 1.8 41845p 0 43051p 0 43101p 1.8 44307p 1.8 44357p 0 45563p 0 45613p 1.8 46819p 1.8 46869p 0 51843p 0 51893p 1.8 53099p 1.8 53149p 0 54355p 0 54405p 1.8 55611p 1.8 55661p 0 56867p 0 56917p 1.8 64403p 1.8 64453p 0 66915p 0 66965p 1.8 70683p 1.8 70733p 0 71939p 0 71989p 1.8 73195p 1.8 73245p 0 75707p 0 75757p 1.8 76963p 1.8 77013p 0 78219p 0 78269p 1.8 80731p 1.8 80781p 0 83243p 0 83293p 1.8 84499p 1.8 84549p 0 87011p 0 87061p 1.8 92035p 1.8 92085p 0 93291p 0 93341p 1.8 95803p 1.8 95853p 0 97059p 0 97109p 1.8 99571p 1.8 99621p 0 103339p 0 103389p 1.8 105851p 1.8 105901p 0 108363p 0 108413p 1.8 110875p 1.8 110925p 0 113387p 0 113437p 1.8 115899p 1.8 115949p 0 118411p 0 118461p 1.8 119667p 1.8 119717p 0 124691p 0 124741p 1.8 128459p 1.8 128509p 0 130971p 0 131021p 1.8 134739p 1.8 134789p 0 135995p 0 136045p 1.8 137251p 1.8 137301p 0 138507p 0 138557p 1.8 139763p 1.8 139813p 0 141019p 0 141069p 1.8 142275p 1.8 142325p 0 143531p 0 143581p 1.8 148555p 1.8 148605p 0)
Vb0 b0 0 PWL(0 0 7883p 0 7933p 1.8 12907p 1.8 12957p 0 15419p 0 15469p 1.8 19187p 1.8 19237p 0 20443p 0 20493p 1.8 21699p 1.8 21749p 0 27979p 0 28029p 1.8 29235p 1.8 29285p 0 31747p 0 31797p 1.8 34259p 1.8 34309p 0 35515p 0 35565p 1.8 36771p 1.8 36821p 0 38027p 0 38077p 1.8 43051p 1.8 43101p 0 44307p 0 44357p 1.8 46819p 1.8 46869p 0 49331p 0 49381p 1.8 50587p 1.8 50637p 0 53099p 0 53149p 1.8 55611p 1.8 55661p 0 59379p 0 59429p 1.8 60635p 1.8 60685p 0 68171p 0 68221p 1.8 69427p 1.8 69477p 0 70683p 0 70733p 1.8 75707p 1.8 75757p 0 76963p 0 77013p 1.8 79475p 1.8 79525p 0 80731p 0 80781p 1.8 83243p 1.8 83293p 0 84499p 0 84549p 1.8 88267p 1.8 88317p 0 90779p 0 90829p 1.8 92035p 1.8 92085p 0 93291p 0 93341p 1.8 95803p 1.8 95853p 0 100827p 0 100877p 1.8 103339p 1.8 103389p 0 108363p 0 108413p 1.8 109619p 1.8 109669p 0 113387p 0 113437p 1.8 115899p 1.8 115949p 0 118411p 0 118461p 1.8 123435p 1.8 123485p 0 124691p 0 124741p 1.8 127203p 1.8 127253p 0 128459p 0 128509p 1.8 129715p 1.8 129765p 0 130971p 0 131021p 1.8 132227p 1.8 132277p 0 133483p 0 133533p 1.8 134739p 1.8 134789p 0 135995p 0 136045p 1.8 142275p 1.8 142325p 0 146043p 0 146093p 1.8 149811p 1.8 149861p 0)
Vb1 b1 0 PWL(0 1.8 2859p 1.8 2909p 0 6627p 0 6677p 1.8 14163p 1.8 14213p 0 15419p 0 15469p 1.8 19187p 1.8 19237p 0 20443p 0 20493p 1.8 21699p 1.8 21749p 0 22955p 0 23005p 1.8 24211p 1.8 24261p 0 26723p 0 26773p 1.8 27979p 1.8 28029p 0 31747p 0 31797p 1.8 33003p 1.8 33053p 0 35515p 0 35565p 1.8 36771p 1.8 36821p 0 38027p 0 38077p 1.8 40539p 1.8 40589p 0 41795p 0 41845p 1.8 44307p 1.8 44357p 0 48075p 0 48125p 1.8 49331p 1.8 49381p 0 51843p 0 51893p 1.8 53099p 1.8 53149p 0 55611p 0 55661p 1.8 61891p 1.8 61941p 0 63147p 0 63197p 1.8 65659p 1.8 65709p 0 66915p 0 66965p 1.8 70683p 1.8 70733p 0 71939p 0 71989p 1.8 73195p 1.8 73245p 0 74451p 0 74501p 1.8 75707p 1.8 75757p 0 79475p 0 79525p 1.8 81987p 1.8 82037p 0 88267p 0 88317p 1.8 90779p 1.8 90829p 0 92035p 0 92085p 1.8 93291p 1.8 93341p 0 98315p 0 98365p 1.8 99571p 1.8 99621p 0 103339p 0 103389p 1.8 107107p 1.8 107157p 0 108363p 0 108413p 1.8 110875p 1.8 110925p 0 112131p 0 112181p 1.8 114643p 1.8 114693p 0 118411p 0 118461p 1.8 119667p 1.8 119717p 0 123435p 0 123485p 1.8 125947p 1.8 125997p 0 127203p 0 127253p 1.8 128459p 1.8 128509p 0 129715p 0 129765p 1.8 130971p 1.8 131021p 0 132227p 0 132277p 1.8 138507p 1.8 138557p 0 141019p 0 141069p 1.8 142275p 1.8 142325p 0 144787p 0 144837p 1.8 146043p 1.8 146093p 0 147299p 0 147349p 1.8)
Vb2 b2 0 PWL(0 0 2859p 0 2909p 1.8 4115p 1.8 4165p 0 7883p 0 7933p 1.8 10395p 1.8 10445p 0 11651p 0 11701p 1.8 12907p 1.8 12957p 0 14163p 0 14213p 1.8 17931p 1.8 17981p 0 20443p 0 20493p 1.8 21699p 1.8 21749p 0 22955p 0 23005p 1.8 24211p 1.8 24261p 0 27979p 0 28029p 1.8 29235p 1.8 29285p 0 33003p 0 33053p 1.8 35515p 1.8 35565p 0 41795p 0 41845p 1.8 45563p 1.8 45613p 0 46819p 0 46869p 1.8 48075p 1.8 48125p 0 53099p 0 53149p 1.8 54355p 1.8 54405p 0 56867p 0 56917p 1.8 58123p 1.8 58173p 0 63147p 0 63197p 1.8 65659p 1.8 65709p 0 69427p 0 69477p 1.8 70683p 1.8 70733p 0 73195p 0 73245p 1.8 74451p 1.8 74501p 0 80731p 0 80781p 1.8 83243p 1.8 83293p 0 85755p 0 85805p 1.8 88267p 1.8 88317p 0 89523p 0 89573p 1.8 90779p 1.8 90829p 0 94547p 0 94597p 1.8 97059p 1.8 97109p 0 98315p 0 98365p 1.8 104595p 1.8 104645p 0 107107p 0 107157p 1.8 108363p 1.8 108413p 0 110875p 0 110925p 1.8 113387p 1.8 113437p 0 114643p 0 114693p 1.8 118411p 1.8 118461p 0 119667p 0 119717p 1.8 123435p 1.8 123485p 0 130971p 0 131021p 1.8 134739p 1.8 134789p 0 139763p 0 139813p 1.8 141019p 1.8 141069p 0 143531p 0 143581p 1.8 144787p 1.8 144837p 0 149811p 0 149861p 1.8)
Vb3 b3 0 PWL(0 0 1603p 0 1653p 1.8 4115p 1.8 4165p 0 5371p 0 5421p 1.8 7883p 1.8 7933p 0 10395p 0 10445p 1.8 11651p 1.8 11701p 0 12907p 0 12957p 1.8 15419p 1.8 15469p 0 16675p 0 16725p 1.8 22955p 1.8 23005p 0 24211p 0 24261p 1.8 25467p 1.8 25517p 0 27979p 0 28029p 1.8 30491p 1.8 30541p 0 31747p 0 31797p 1.8 33003p 1.8 33053p 0 35515p 0 35565p 1.8 38027p 1.8 38077p 0 39283p 0 39333p 1.8 40539p 1.8 40589p 0 41795p 0 41845p 1.8 44307p 1.8 44357p 0 46819p 0 46869p 1.8 48075p 1.8 48125p 0 49331p 0 49381p 1.8 55611p 1.8 55661p 0 56867p 0 56917p 1.8 58123p 1.8 58173p 0 60635p 0 60685p 1.8 61891p 1.8 61941p 0 63147p 0 63197p 1.8 64403p 1.8 64453p 0 65659p 0 65709p 1.8 66915p 1.8 66965p 0 68171p 0 68221p 1.8 69427p 1.8 69477p 0 70683p 0 70733p 1.8 90779p 1.8 90829p 0 98315p 0 98365p 1.8 102083p 1.8 102133p 0 103339p 0 103389p 1.8 107107p 1.8 107157p 0 110875p 0 110925p 1.8 112131p 1.8 112181p 0 115899p 0 115949p 1.8 118411p 1.8 118461p 0 124691p 0 124741p 1.8 127203p 1.8 127253p 0 129715p 0 129765p 1.8 135995p 1.8 136045p 0 139763p 0 139813p 1.8 141019p 1.8 141069p 0 147299p 0 147349p 1.8 149811p 1.8 149861p 0)
Vc0 c0 0 PWL(0 1.8 2859p 1.8 2909p 0 5371p 0 5421p 1.8 9139p 1.8 9189p 0 10395p 0 10445p 1.8 11651p 1.8 11701p 0 14163p 0 14213p 1.8 16675p 1.8 16725p 0 17931p 0 17981p 1.8 21699p 1.8 21749p 0 22955p 0 23005p 1.8 24211p 1.8 24261p 0 26723p 0 26773p 1.8 30491p 1.8 30541p 0 31747p 0 31797p 1.8 34259p 1.8 34309p 0 35515p 0 35565p 1.8 39283p 1.8 39333p 0 48075p 0 48125p 1.8 49331p 1.8 49381p 0 53099p 0 53149p 1.8 55611p 1.8 55661p 0 58123p 0 58173p 1.8 59379p 1.8 59429p 0 63147p 0 63197p 1.8 66915p 1.8 66965p 0 68171p 0 68221p 1.8 69427p 1.8 69477p 0 70683p 0 70733p 1.8 71939p 1.8 71989p 0 73195p 0 73245p 1.8 74451p 1.8 74501p 0 75707p 0 75757p 1.8 76963p 1.8 77013p 0 78219p 0 78269p 1.8 79475p 1.8 79525p 0 81987p 0 82037p 1.8 84499p 1.8 84549p 0 85755p 0 85805p 1.8 87011p 1.8 87061p 0 92035p 0 92085p 1.8 93291p 1.8 93341p 0 94547p 0 94597p 1.8 95803p 1.8 95853p 0 97059p 0 97109p 1.8 99571p 1.8 99621p 0 100827p 0 100877p 1.8 103339p 1.8 103389p 0 104595p 0 104645p 1.8 110875p 1.8 110925p 0 112131p 0 112181p 1.8 113387p 1.8 113437p 0 114643p 0 114693p 1.8 117155p 1.8 117205p 0 118411p 0 118461p 1.8 119667p 1.8 119717p 0 127203p 0 127253p 1.8 128459p 1.8 128509p 0 130971p 0 131021p 1.8 133483p 1.8 133533p 0 135995p 0 136045p 1.8 141019p 1.8 141069p 0 142275p 0 142325p 1.8 143531p 1.8 143581p 0 148555p 0 148605p 1.8)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd 0 cla4_reg_pex
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 152976p 0 2p
.meas tran v_qs0_0 find v(qs0) at=3386.4p
.meas tran v_qs1_0 find v(qs1) at=3386.4p
.meas tran v_qs2_0 find v(qs2) at=3386.4p
.meas tran v_qs3_0 find v(qs3) at=3386.4p
.meas tran v_qc4_0 find v(qc4) at=3386.4p
.meas tran v_qs0_1 find v(qs0) at=4642.4p
.meas tran v_qs1_1 find v(qs1) at=4642.4p
.meas tran v_qs2_1 find v(qs2) at=4642.4p
.meas tran v_qs3_1 find v(qs3) at=4642.4p
.meas tran v_qc4_1 find v(qc4) at=4642.4p
.meas tran v_qs0_2 find v(qs0) at=5898.4p
.meas tran v_qs1_2 find v(qs1) at=5898.4p
.meas tran v_qs2_2 find v(qs2) at=5898.4p
.meas tran v_qs3_2 find v(qs3) at=5898.4p
.meas tran v_qc4_2 find v(qc4) at=5898.4p
.meas tran v_qs0_3 find v(qs0) at=7154.4p
.meas tran v_qs1_3 find v(qs1) at=7154.4p
.meas tran v_qs2_3 find v(qs2) at=7154.4p
.meas tran v_qs3_3 find v(qs3) at=7154.4p
.meas tran v_qc4_3 find v(qc4) at=7154.4p
.meas tran v_qs0_4 find v(qs0) at=8410.4p
.meas tran v_qs1_4 find v(qs1) at=8410.4p
.meas tran v_qs2_4 find v(qs2) at=8410.4p
.meas tran v_qs3_4 find v(qs3) at=8410.4p
.meas tran v_qc4_4 find v(qc4) at=8410.4p
.meas tran v_qs0_5 find v(qs0) at=9666.4p
.meas tran v_qs1_5 find v(qs1) at=9666.4p
.meas tran v_qs2_5 find v(qs2) at=9666.4p
.meas tran v_qs3_5 find v(qs3) at=9666.4p
.meas tran v_qc4_5 find v(qc4) at=9666.4p
.meas tran v_qs0_6 find v(qs0) at=10922.4p
.meas tran v_qs1_6 find v(qs1) at=10922.4p
.meas tran v_qs2_6 find v(qs2) at=10922.4p
.meas tran v_qs3_6 find v(qs3) at=10922.4p
.meas tran v_qc4_6 find v(qc4) at=10922.4p
.meas tran v_qs0_7 find v(qs0) at=12178.4p
.meas tran v_qs1_7 find v(qs1) at=12178.4p
.meas tran v_qs2_7 find v(qs2) at=12178.4p
.meas tran v_qs3_7 find v(qs3) at=12178.4p
.meas tran v_qc4_7 find v(qc4) at=12178.4p
.meas tran v_qs0_8 find v(qs0) at=13434.4p
.meas tran v_qs1_8 find v(qs1) at=13434.4p
.meas tran v_qs2_8 find v(qs2) at=13434.4p
.meas tran v_qs3_8 find v(qs3) at=13434.4p
.meas tran v_qc4_8 find v(qc4) at=13434.4p
.meas tran v_qs0_9 find v(qs0) at=14690.4p
.meas tran v_qs1_9 find v(qs1) at=14690.4p
.meas tran v_qs2_9 find v(qs2) at=14690.4p
.meas tran v_qs3_9 find v(qs3) at=14690.4p
.meas tran v_qc4_9 find v(qc4) at=14690.4p
.meas tran v_qs0_10 find v(qs0) at=15946.4p
.meas tran v_qs1_10 find v(qs1) at=15946.4p
.meas tran v_qs2_10 find v(qs2) at=15946.4p
.meas tran v_qs3_10 find v(qs3) at=15946.4p
.meas tran v_qc4_10 find v(qc4) at=15946.4p
.meas tran v_qs0_11 find v(qs0) at=17202.4p
.meas tran v_qs1_11 find v(qs1) at=17202.4p
.meas tran v_qs2_11 find v(qs2) at=17202.4p
.meas tran v_qs3_11 find v(qs3) at=17202.4p
.meas tran v_qc4_11 find v(qc4) at=17202.4p
.meas tran v_qs0_12 find v(qs0) at=18458.4p
.meas tran v_qs1_12 find v(qs1) at=18458.4p
.meas tran v_qs2_12 find v(qs2) at=18458.4p
.meas tran v_qs3_12 find v(qs3) at=18458.4p
.meas tran v_qc4_12 find v(qc4) at=18458.4p
.meas tran v_qs0_13 find v(qs0) at=19714.4p
.meas tran v_qs1_13 find v(qs1) at=19714.4p
.meas tran v_qs2_13 find v(qs2) at=19714.4p
.meas tran v_qs3_13 find v(qs3) at=19714.4p
.meas tran v_qc4_13 find v(qc4) at=19714.4p
.meas tran v_qs0_14 find v(qs0) at=20970.4p
.meas tran v_qs1_14 find v(qs1) at=20970.4p
.meas tran v_qs2_14 find v(qs2) at=20970.4p
.meas tran v_qs3_14 find v(qs3) at=20970.4p
.meas tran v_qc4_14 find v(qc4) at=20970.4p
.meas tran v_qs0_15 find v(qs0) at=22226.4p
.meas tran v_qs1_15 find v(qs1) at=22226.4p
.meas tran v_qs2_15 find v(qs2) at=22226.4p
.meas tran v_qs3_15 find v(qs3) at=22226.4p
.meas tran v_qc4_15 find v(qc4) at=22226.4p
.meas tran v_qs0_16 find v(qs0) at=23482.4p
.meas tran v_qs1_16 find v(qs1) at=23482.4p
.meas tran v_qs2_16 find v(qs2) at=23482.4p
.meas tran v_qs3_16 find v(qs3) at=23482.4p
.meas tran v_qc4_16 find v(qc4) at=23482.4p
.meas tran v_qs0_17 find v(qs0) at=24738.4p
.meas tran v_qs1_17 find v(qs1) at=24738.4p
.meas tran v_qs2_17 find v(qs2) at=24738.4p
.meas tran v_qs3_17 find v(qs3) at=24738.4p
.meas tran v_qc4_17 find v(qc4) at=24738.4p
.meas tran v_qs0_18 find v(qs0) at=25994.4p
.meas tran v_qs1_18 find v(qs1) at=25994.4p
.meas tran v_qs2_18 find v(qs2) at=25994.4p
.meas tran v_qs3_18 find v(qs3) at=25994.4p
.meas tran v_qc4_18 find v(qc4) at=25994.4p
.meas tran v_qs0_19 find v(qs0) at=27250.4p
.meas tran v_qs1_19 find v(qs1) at=27250.4p
.meas tran v_qs2_19 find v(qs2) at=27250.4p
.meas tran v_qs3_19 find v(qs3) at=27250.4p
.meas tran v_qc4_19 find v(qc4) at=27250.4p
.meas tran v_qs0_20 find v(qs0) at=28506.4p
.meas tran v_qs1_20 find v(qs1) at=28506.4p
.meas tran v_qs2_20 find v(qs2) at=28506.4p
.meas tran v_qs3_20 find v(qs3) at=28506.4p
.meas tran v_qc4_20 find v(qc4) at=28506.4p
.meas tran v_qs0_21 find v(qs0) at=29762.4p
.meas tran v_qs1_21 find v(qs1) at=29762.4p
.meas tran v_qs2_21 find v(qs2) at=29762.4p
.meas tran v_qs3_21 find v(qs3) at=29762.4p
.meas tran v_qc4_21 find v(qc4) at=29762.4p
.meas tran v_qs0_22 find v(qs0) at=31018.4p
.meas tran v_qs1_22 find v(qs1) at=31018.4p
.meas tran v_qs2_22 find v(qs2) at=31018.4p
.meas tran v_qs3_22 find v(qs3) at=31018.4p
.meas tran v_qc4_22 find v(qc4) at=31018.4p
.meas tran v_qs0_23 find v(qs0) at=32274.4p
.meas tran v_qs1_23 find v(qs1) at=32274.4p
.meas tran v_qs2_23 find v(qs2) at=32274.4p
.meas tran v_qs3_23 find v(qs3) at=32274.4p
.meas tran v_qc4_23 find v(qc4) at=32274.4p
.meas tran v_qs0_24 find v(qs0) at=33530.4p
.meas tran v_qs1_24 find v(qs1) at=33530.4p
.meas tran v_qs2_24 find v(qs2) at=33530.4p
.meas tran v_qs3_24 find v(qs3) at=33530.4p
.meas tran v_qc4_24 find v(qc4) at=33530.4p
.meas tran v_qs0_25 find v(qs0) at=34786.4p
.meas tran v_qs1_25 find v(qs1) at=34786.4p
.meas tran v_qs2_25 find v(qs2) at=34786.4p
.meas tran v_qs3_25 find v(qs3) at=34786.4p
.meas tran v_qc4_25 find v(qc4) at=34786.4p
.meas tran v_qs0_26 find v(qs0) at=36042.4p
.meas tran v_qs1_26 find v(qs1) at=36042.4p
.meas tran v_qs2_26 find v(qs2) at=36042.4p
.meas tran v_qs3_26 find v(qs3) at=36042.4p
.meas tran v_qc4_26 find v(qc4) at=36042.4p
.meas tran v_qs0_27 find v(qs0) at=37298.4p
.meas tran v_qs1_27 find v(qs1) at=37298.4p
.meas tran v_qs2_27 find v(qs2) at=37298.4p
.meas tran v_qs3_27 find v(qs3) at=37298.4p
.meas tran v_qc4_27 find v(qc4) at=37298.4p
.meas tran v_qs0_28 find v(qs0) at=38554.4p
.meas tran v_qs1_28 find v(qs1) at=38554.4p
.meas tran v_qs2_28 find v(qs2) at=38554.4p
.meas tran v_qs3_28 find v(qs3) at=38554.4p
.meas tran v_qc4_28 find v(qc4) at=38554.4p
.meas tran v_qs0_29 find v(qs0) at=39810.4p
.meas tran v_qs1_29 find v(qs1) at=39810.4p
.meas tran v_qs2_29 find v(qs2) at=39810.4p
.meas tran v_qs3_29 find v(qs3) at=39810.4p
.meas tran v_qc4_29 find v(qc4) at=39810.4p
.meas tran v_qs0_30 find v(qs0) at=41066.4p
.meas tran v_qs1_30 find v(qs1) at=41066.4p
.meas tran v_qs2_30 find v(qs2) at=41066.4p
.meas tran v_qs3_30 find v(qs3) at=41066.4p
.meas tran v_qc4_30 find v(qc4) at=41066.4p
.meas tran v_qs0_31 find v(qs0) at=42322.4p
.meas tran v_qs1_31 find v(qs1) at=42322.4p
.meas tran v_qs2_31 find v(qs2) at=42322.4p
.meas tran v_qs3_31 find v(qs3) at=42322.4p
.meas tran v_qc4_31 find v(qc4) at=42322.4p
.meas tran v_qs0_32 find v(qs0) at=43578.4p
.meas tran v_qs1_32 find v(qs1) at=43578.4p
.meas tran v_qs2_32 find v(qs2) at=43578.4p
.meas tran v_qs3_32 find v(qs3) at=43578.4p
.meas tran v_qc4_32 find v(qc4) at=43578.4p
.meas tran v_qs0_33 find v(qs0) at=44834.4p
.meas tran v_qs1_33 find v(qs1) at=44834.4p
.meas tran v_qs2_33 find v(qs2) at=44834.4p
.meas tran v_qs3_33 find v(qs3) at=44834.4p
.meas tran v_qc4_33 find v(qc4) at=44834.4p
.meas tran v_qs0_34 find v(qs0) at=46090.4p
.meas tran v_qs1_34 find v(qs1) at=46090.4p
.meas tran v_qs2_34 find v(qs2) at=46090.4p
.meas tran v_qs3_34 find v(qs3) at=46090.4p
.meas tran v_qc4_34 find v(qc4) at=46090.4p
.meas tran v_qs0_35 find v(qs0) at=47346.4p
.meas tran v_qs1_35 find v(qs1) at=47346.4p
.meas tran v_qs2_35 find v(qs2) at=47346.4p
.meas tran v_qs3_35 find v(qs3) at=47346.4p
.meas tran v_qc4_35 find v(qc4) at=47346.4p
.meas tran v_qs0_36 find v(qs0) at=48602.4p
.meas tran v_qs1_36 find v(qs1) at=48602.4p
.meas tran v_qs2_36 find v(qs2) at=48602.4p
.meas tran v_qs3_36 find v(qs3) at=48602.4p
.meas tran v_qc4_36 find v(qc4) at=48602.4p
.meas tran v_qs0_37 find v(qs0) at=49858.4p
.meas tran v_qs1_37 find v(qs1) at=49858.4p
.meas tran v_qs2_37 find v(qs2) at=49858.4p
.meas tran v_qs3_37 find v(qs3) at=49858.4p
.meas tran v_qc4_37 find v(qc4) at=49858.4p
.meas tran v_qs0_38 find v(qs0) at=51114.4p
.meas tran v_qs1_38 find v(qs1) at=51114.4p
.meas tran v_qs2_38 find v(qs2) at=51114.4p
.meas tran v_qs3_38 find v(qs3) at=51114.4p
.meas tran v_qc4_38 find v(qc4) at=51114.4p
.meas tran v_qs0_39 find v(qs0) at=52370.4p
.meas tran v_qs1_39 find v(qs1) at=52370.4p
.meas tran v_qs2_39 find v(qs2) at=52370.4p
.meas tran v_qs3_39 find v(qs3) at=52370.4p
.meas tran v_qc4_39 find v(qc4) at=52370.4p
.meas tran v_qs0_40 find v(qs0) at=53626.4p
.meas tran v_qs1_40 find v(qs1) at=53626.4p
.meas tran v_qs2_40 find v(qs2) at=53626.4p
.meas tran v_qs3_40 find v(qs3) at=53626.4p
.meas tran v_qc4_40 find v(qc4) at=53626.4p
.meas tran v_qs0_41 find v(qs0) at=54882.4p
.meas tran v_qs1_41 find v(qs1) at=54882.4p
.meas tran v_qs2_41 find v(qs2) at=54882.4p
.meas tran v_qs3_41 find v(qs3) at=54882.4p
.meas tran v_qc4_41 find v(qc4) at=54882.4p
.meas tran v_qs0_42 find v(qs0) at=56138.4p
.meas tran v_qs1_42 find v(qs1) at=56138.4p
.meas tran v_qs2_42 find v(qs2) at=56138.4p
.meas tran v_qs3_42 find v(qs3) at=56138.4p
.meas tran v_qc4_42 find v(qc4) at=56138.4p
.meas tran v_qs0_43 find v(qs0) at=57394.4p
.meas tran v_qs1_43 find v(qs1) at=57394.4p
.meas tran v_qs2_43 find v(qs2) at=57394.4p
.meas tran v_qs3_43 find v(qs3) at=57394.4p
.meas tran v_qc4_43 find v(qc4) at=57394.4p
.meas tran v_qs0_44 find v(qs0) at=58650.4p
.meas tran v_qs1_44 find v(qs1) at=58650.4p
.meas tran v_qs2_44 find v(qs2) at=58650.4p
.meas tran v_qs3_44 find v(qs3) at=58650.4p
.meas tran v_qc4_44 find v(qc4) at=58650.4p
.meas tran v_qs0_45 find v(qs0) at=59906.4p
.meas tran v_qs1_45 find v(qs1) at=59906.4p
.meas tran v_qs2_45 find v(qs2) at=59906.4p
.meas tran v_qs3_45 find v(qs3) at=59906.4p
.meas tran v_qc4_45 find v(qc4) at=59906.4p
.meas tran v_qs0_46 find v(qs0) at=61162.4p
.meas tran v_qs1_46 find v(qs1) at=61162.4p
.meas tran v_qs2_46 find v(qs2) at=61162.4p
.meas tran v_qs3_46 find v(qs3) at=61162.4p
.meas tran v_qc4_46 find v(qc4) at=61162.4p
.meas tran v_qs0_47 find v(qs0) at=62418.4p
.meas tran v_qs1_47 find v(qs1) at=62418.4p
.meas tran v_qs2_47 find v(qs2) at=62418.4p
.meas tran v_qs3_47 find v(qs3) at=62418.4p
.meas tran v_qc4_47 find v(qc4) at=62418.4p
.meas tran v_qs0_48 find v(qs0) at=63674.4p
.meas tran v_qs1_48 find v(qs1) at=63674.4p
.meas tran v_qs2_48 find v(qs2) at=63674.4p
.meas tran v_qs3_48 find v(qs3) at=63674.4p
.meas tran v_qc4_48 find v(qc4) at=63674.4p
.meas tran v_qs0_49 find v(qs0) at=64930.4p
.meas tran v_qs1_49 find v(qs1) at=64930.4p
.meas tran v_qs2_49 find v(qs2) at=64930.4p
.meas tran v_qs3_49 find v(qs3) at=64930.4p
.meas tran v_qc4_49 find v(qc4) at=64930.4p
.meas tran v_qs0_50 find v(qs0) at=66186.4p
.meas tran v_qs1_50 find v(qs1) at=66186.4p
.meas tran v_qs2_50 find v(qs2) at=66186.4p
.meas tran v_qs3_50 find v(qs3) at=66186.4p
.meas tran v_qc4_50 find v(qc4) at=66186.4p
.meas tran v_qs0_51 find v(qs0) at=67442.4p
.meas tran v_qs1_51 find v(qs1) at=67442.4p
.meas tran v_qs2_51 find v(qs2) at=67442.4p
.meas tran v_qs3_51 find v(qs3) at=67442.4p
.meas tran v_qc4_51 find v(qc4) at=67442.4p
.meas tran v_qs0_52 find v(qs0) at=68698.4p
.meas tran v_qs1_52 find v(qs1) at=68698.4p
.meas tran v_qs2_52 find v(qs2) at=68698.4p
.meas tran v_qs3_52 find v(qs3) at=68698.4p
.meas tran v_qc4_52 find v(qc4) at=68698.4p
.meas tran v_qs0_53 find v(qs0) at=69954.4p
.meas tran v_qs1_53 find v(qs1) at=69954.4p
.meas tran v_qs2_53 find v(qs2) at=69954.4p
.meas tran v_qs3_53 find v(qs3) at=69954.4p
.meas tran v_qc4_53 find v(qc4) at=69954.4p
.meas tran v_qs0_54 find v(qs0) at=71210.4p
.meas tran v_qs1_54 find v(qs1) at=71210.4p
.meas tran v_qs2_54 find v(qs2) at=71210.4p
.meas tran v_qs3_54 find v(qs3) at=71210.4p
.meas tran v_qc4_54 find v(qc4) at=71210.4p
.meas tran v_qs0_55 find v(qs0) at=72466.4p
.meas tran v_qs1_55 find v(qs1) at=72466.4p
.meas tran v_qs2_55 find v(qs2) at=72466.4p
.meas tran v_qs3_55 find v(qs3) at=72466.4p
.meas tran v_qc4_55 find v(qc4) at=72466.4p
.meas tran v_qs0_56 find v(qs0) at=73722.4p
.meas tran v_qs1_56 find v(qs1) at=73722.4p
.meas tran v_qs2_56 find v(qs2) at=73722.4p
.meas tran v_qs3_56 find v(qs3) at=73722.4p
.meas tran v_qc4_56 find v(qc4) at=73722.4p
.meas tran v_qs0_57 find v(qs0) at=74978.4p
.meas tran v_qs1_57 find v(qs1) at=74978.4p
.meas tran v_qs2_57 find v(qs2) at=74978.4p
.meas tran v_qs3_57 find v(qs3) at=74978.4p
.meas tran v_qc4_57 find v(qc4) at=74978.4p
.meas tran v_qs0_58 find v(qs0) at=76234.4p
.meas tran v_qs1_58 find v(qs1) at=76234.4p
.meas tran v_qs2_58 find v(qs2) at=76234.4p
.meas tran v_qs3_58 find v(qs3) at=76234.4p
.meas tran v_qc4_58 find v(qc4) at=76234.4p
.meas tran v_qs0_59 find v(qs0) at=77490.4p
.meas tran v_qs1_59 find v(qs1) at=77490.4p
.meas tran v_qs2_59 find v(qs2) at=77490.4p
.meas tran v_qs3_59 find v(qs3) at=77490.4p
.meas tran v_qc4_59 find v(qc4) at=77490.4p
.meas tran v_qs0_60 find v(qs0) at=78746.4p
.meas tran v_qs1_60 find v(qs1) at=78746.4p
.meas tran v_qs2_60 find v(qs2) at=78746.4p
.meas tran v_qs3_60 find v(qs3) at=78746.4p
.meas tran v_qc4_60 find v(qc4) at=78746.4p
.meas tran v_qs0_61 find v(qs0) at=80002.4p
.meas tran v_qs1_61 find v(qs1) at=80002.4p
.meas tran v_qs2_61 find v(qs2) at=80002.4p
.meas tran v_qs3_61 find v(qs3) at=80002.4p
.meas tran v_qc4_61 find v(qc4) at=80002.4p
.meas tran v_qs0_62 find v(qs0) at=81258.4p
.meas tran v_qs1_62 find v(qs1) at=81258.4p
.meas tran v_qs2_62 find v(qs2) at=81258.4p
.meas tran v_qs3_62 find v(qs3) at=81258.4p
.meas tran v_qc4_62 find v(qc4) at=81258.4p
.meas tran v_qs0_63 find v(qs0) at=82514.4p
.meas tran v_qs1_63 find v(qs1) at=82514.4p
.meas tran v_qs2_63 find v(qs2) at=82514.4p
.meas tran v_qs3_63 find v(qs3) at=82514.4p
.meas tran v_qc4_63 find v(qc4) at=82514.4p
.meas tran v_qs0_64 find v(qs0) at=83770.4p
.meas tran v_qs1_64 find v(qs1) at=83770.4p
.meas tran v_qs2_64 find v(qs2) at=83770.4p
.meas tran v_qs3_64 find v(qs3) at=83770.4p
.meas tran v_qc4_64 find v(qc4) at=83770.4p
.meas tran v_qs0_65 find v(qs0) at=85026.4p
.meas tran v_qs1_65 find v(qs1) at=85026.4p
.meas tran v_qs2_65 find v(qs2) at=85026.4p
.meas tran v_qs3_65 find v(qs3) at=85026.4p
.meas tran v_qc4_65 find v(qc4) at=85026.4p
.meas tran v_qs0_66 find v(qs0) at=86282.4p
.meas tran v_qs1_66 find v(qs1) at=86282.4p
.meas tran v_qs2_66 find v(qs2) at=86282.4p
.meas tran v_qs3_66 find v(qs3) at=86282.4p
.meas tran v_qc4_66 find v(qc4) at=86282.4p
.meas tran v_qs0_67 find v(qs0) at=87538.4p
.meas tran v_qs1_67 find v(qs1) at=87538.4p
.meas tran v_qs2_67 find v(qs2) at=87538.4p
.meas tran v_qs3_67 find v(qs3) at=87538.4p
.meas tran v_qc4_67 find v(qc4) at=87538.4p
.meas tran v_qs0_68 find v(qs0) at=88794.4p
.meas tran v_qs1_68 find v(qs1) at=88794.4p
.meas tran v_qs2_68 find v(qs2) at=88794.4p
.meas tran v_qs3_68 find v(qs3) at=88794.4p
.meas tran v_qc4_68 find v(qc4) at=88794.4p
.meas tran v_qs0_69 find v(qs0) at=90050.4p
.meas tran v_qs1_69 find v(qs1) at=90050.4p
.meas tran v_qs2_69 find v(qs2) at=90050.4p
.meas tran v_qs3_69 find v(qs3) at=90050.4p
.meas tran v_qc4_69 find v(qc4) at=90050.4p
.meas tran v_qs0_70 find v(qs0) at=91306.4p
.meas tran v_qs1_70 find v(qs1) at=91306.4p
.meas tran v_qs2_70 find v(qs2) at=91306.4p
.meas tran v_qs3_70 find v(qs3) at=91306.4p
.meas tran v_qc4_70 find v(qc4) at=91306.4p
.meas tran v_qs0_71 find v(qs0) at=92562.4p
.meas tran v_qs1_71 find v(qs1) at=92562.4p
.meas tran v_qs2_71 find v(qs2) at=92562.4p
.meas tran v_qs3_71 find v(qs3) at=92562.4p
.meas tran v_qc4_71 find v(qc4) at=92562.4p
.meas tran v_qs0_72 find v(qs0) at=93818.4p
.meas tran v_qs1_72 find v(qs1) at=93818.4p
.meas tran v_qs2_72 find v(qs2) at=93818.4p
.meas tran v_qs3_72 find v(qs3) at=93818.4p
.meas tran v_qc4_72 find v(qc4) at=93818.4p
.meas tran v_qs0_73 find v(qs0) at=95074.4p
.meas tran v_qs1_73 find v(qs1) at=95074.4p
.meas tran v_qs2_73 find v(qs2) at=95074.4p
.meas tran v_qs3_73 find v(qs3) at=95074.4p
.meas tran v_qc4_73 find v(qc4) at=95074.4p
.meas tran v_qs0_74 find v(qs0) at=96330.4p
.meas tran v_qs1_74 find v(qs1) at=96330.4p
.meas tran v_qs2_74 find v(qs2) at=96330.4p
.meas tran v_qs3_74 find v(qs3) at=96330.4p
.meas tran v_qc4_74 find v(qc4) at=96330.4p
.meas tran v_qs0_75 find v(qs0) at=97586.4p
.meas tran v_qs1_75 find v(qs1) at=97586.4p
.meas tran v_qs2_75 find v(qs2) at=97586.4p
.meas tran v_qs3_75 find v(qs3) at=97586.4p
.meas tran v_qc4_75 find v(qc4) at=97586.4p
.meas tran v_qs0_76 find v(qs0) at=98842.4p
.meas tran v_qs1_76 find v(qs1) at=98842.4p
.meas tran v_qs2_76 find v(qs2) at=98842.4p
.meas tran v_qs3_76 find v(qs3) at=98842.4p
.meas tran v_qc4_76 find v(qc4) at=98842.4p
.meas tran v_qs0_77 find v(qs0) at=100098p
.meas tran v_qs1_77 find v(qs1) at=100098p
.meas tran v_qs2_77 find v(qs2) at=100098p
.meas tran v_qs3_77 find v(qs3) at=100098p
.meas tran v_qc4_77 find v(qc4) at=100098p
.meas tran v_qs0_78 find v(qs0) at=101354p
.meas tran v_qs1_78 find v(qs1) at=101354p
.meas tran v_qs2_78 find v(qs2) at=101354p
.meas tran v_qs3_78 find v(qs3) at=101354p
.meas tran v_qc4_78 find v(qc4) at=101354p
.meas tran v_qs0_79 find v(qs0) at=102610p
.meas tran v_qs1_79 find v(qs1) at=102610p
.meas tran v_qs2_79 find v(qs2) at=102610p
.meas tran v_qs3_79 find v(qs3) at=102610p
.meas tran v_qc4_79 find v(qc4) at=102610p
.meas tran v_qs0_80 find v(qs0) at=103866p
.meas tran v_qs1_80 find v(qs1) at=103866p
.meas tran v_qs2_80 find v(qs2) at=103866p
.meas tran v_qs3_80 find v(qs3) at=103866p
.meas tran v_qc4_80 find v(qc4) at=103866p
.meas tran v_qs0_81 find v(qs0) at=105122p
.meas tran v_qs1_81 find v(qs1) at=105122p
.meas tran v_qs2_81 find v(qs2) at=105122p
.meas tran v_qs3_81 find v(qs3) at=105122p
.meas tran v_qc4_81 find v(qc4) at=105122p
.meas tran v_qs0_82 find v(qs0) at=106378p
.meas tran v_qs1_82 find v(qs1) at=106378p
.meas tran v_qs2_82 find v(qs2) at=106378p
.meas tran v_qs3_82 find v(qs3) at=106378p
.meas tran v_qc4_82 find v(qc4) at=106378p
.meas tran v_qs0_83 find v(qs0) at=107634p
.meas tran v_qs1_83 find v(qs1) at=107634p
.meas tran v_qs2_83 find v(qs2) at=107634p
.meas tran v_qs3_83 find v(qs3) at=107634p
.meas tran v_qc4_83 find v(qc4) at=107634p
.meas tran v_qs0_84 find v(qs0) at=108890p
.meas tran v_qs1_84 find v(qs1) at=108890p
.meas tran v_qs2_84 find v(qs2) at=108890p
.meas tran v_qs3_84 find v(qs3) at=108890p
.meas tran v_qc4_84 find v(qc4) at=108890p
.meas tran v_qs0_85 find v(qs0) at=110146p
.meas tran v_qs1_85 find v(qs1) at=110146p
.meas tran v_qs2_85 find v(qs2) at=110146p
.meas tran v_qs3_85 find v(qs3) at=110146p
.meas tran v_qc4_85 find v(qc4) at=110146p
.meas tran v_qs0_86 find v(qs0) at=111402p
.meas tran v_qs1_86 find v(qs1) at=111402p
.meas tran v_qs2_86 find v(qs2) at=111402p
.meas tran v_qs3_86 find v(qs3) at=111402p
.meas tran v_qc4_86 find v(qc4) at=111402p
.meas tran v_qs0_87 find v(qs0) at=112658p
.meas tran v_qs1_87 find v(qs1) at=112658p
.meas tran v_qs2_87 find v(qs2) at=112658p
.meas tran v_qs3_87 find v(qs3) at=112658p
.meas tran v_qc4_87 find v(qc4) at=112658p
.meas tran v_qs0_88 find v(qs0) at=113914p
.meas tran v_qs1_88 find v(qs1) at=113914p
.meas tran v_qs2_88 find v(qs2) at=113914p
.meas tran v_qs3_88 find v(qs3) at=113914p
.meas tran v_qc4_88 find v(qc4) at=113914p
.meas tran v_qs0_89 find v(qs0) at=115170p
.meas tran v_qs1_89 find v(qs1) at=115170p
.meas tran v_qs2_89 find v(qs2) at=115170p
.meas tran v_qs3_89 find v(qs3) at=115170p
.meas tran v_qc4_89 find v(qc4) at=115170p
.meas tran v_qs0_90 find v(qs0) at=116426p
.meas tran v_qs1_90 find v(qs1) at=116426p
.meas tran v_qs2_90 find v(qs2) at=116426p
.meas tran v_qs3_90 find v(qs3) at=116426p
.meas tran v_qc4_90 find v(qc4) at=116426p
.meas tran v_qs0_91 find v(qs0) at=117682p
.meas tran v_qs1_91 find v(qs1) at=117682p
.meas tran v_qs2_91 find v(qs2) at=117682p
.meas tran v_qs3_91 find v(qs3) at=117682p
.meas tran v_qc4_91 find v(qc4) at=117682p
.meas tran v_qs0_92 find v(qs0) at=118938p
.meas tran v_qs1_92 find v(qs1) at=118938p
.meas tran v_qs2_92 find v(qs2) at=118938p
.meas tran v_qs3_92 find v(qs3) at=118938p
.meas tran v_qc4_92 find v(qc4) at=118938p
.meas tran v_qs0_93 find v(qs0) at=120194p
.meas tran v_qs1_93 find v(qs1) at=120194p
.meas tran v_qs2_93 find v(qs2) at=120194p
.meas tran v_qs3_93 find v(qs3) at=120194p
.meas tran v_qc4_93 find v(qc4) at=120194p
.meas tran v_qs0_94 find v(qs0) at=121450p
.meas tran v_qs1_94 find v(qs1) at=121450p
.meas tran v_qs2_94 find v(qs2) at=121450p
.meas tran v_qs3_94 find v(qs3) at=121450p
.meas tran v_qc4_94 find v(qc4) at=121450p
.meas tran v_qs0_95 find v(qs0) at=122706p
.meas tran v_qs1_95 find v(qs1) at=122706p
.meas tran v_qs2_95 find v(qs2) at=122706p
.meas tran v_qs3_95 find v(qs3) at=122706p
.meas tran v_qc4_95 find v(qc4) at=122706p
.meas tran v_qs0_96 find v(qs0) at=123962p
.meas tran v_qs1_96 find v(qs1) at=123962p
.meas tran v_qs2_96 find v(qs2) at=123962p
.meas tran v_qs3_96 find v(qs3) at=123962p
.meas tran v_qc4_96 find v(qc4) at=123962p
.meas tran v_qs0_97 find v(qs0) at=125218p
.meas tran v_qs1_97 find v(qs1) at=125218p
.meas tran v_qs2_97 find v(qs2) at=125218p
.meas tran v_qs3_97 find v(qs3) at=125218p
.meas tran v_qc4_97 find v(qc4) at=125218p
.meas tran v_qs0_98 find v(qs0) at=126474p
.meas tran v_qs1_98 find v(qs1) at=126474p
.meas tran v_qs2_98 find v(qs2) at=126474p
.meas tran v_qs3_98 find v(qs3) at=126474p
.meas tran v_qc4_98 find v(qc4) at=126474p
.meas tran v_qs0_99 find v(qs0) at=127730p
.meas tran v_qs1_99 find v(qs1) at=127730p
.meas tran v_qs2_99 find v(qs2) at=127730p
.meas tran v_qs3_99 find v(qs3) at=127730p
.meas tran v_qc4_99 find v(qc4) at=127730p
.meas tran v_qs0_100 find v(qs0) at=128986p
.meas tran v_qs1_100 find v(qs1) at=128986p
.meas tran v_qs2_100 find v(qs2) at=128986p
.meas tran v_qs3_100 find v(qs3) at=128986p
.meas tran v_qc4_100 find v(qc4) at=128986p
.meas tran v_qs0_101 find v(qs0) at=130242p
.meas tran v_qs1_101 find v(qs1) at=130242p
.meas tran v_qs2_101 find v(qs2) at=130242p
.meas tran v_qs3_101 find v(qs3) at=130242p
.meas tran v_qc4_101 find v(qc4) at=130242p
.meas tran v_qs0_102 find v(qs0) at=131498p
.meas tran v_qs1_102 find v(qs1) at=131498p
.meas tran v_qs2_102 find v(qs2) at=131498p
.meas tran v_qs3_102 find v(qs3) at=131498p
.meas tran v_qc4_102 find v(qc4) at=131498p
.meas tran v_qs0_103 find v(qs0) at=132754p
.meas tran v_qs1_103 find v(qs1) at=132754p
.meas tran v_qs2_103 find v(qs2) at=132754p
.meas tran v_qs3_103 find v(qs3) at=132754p
.meas tran v_qc4_103 find v(qc4) at=132754p
.meas tran v_qs0_104 find v(qs0) at=134010p
.meas tran v_qs1_104 find v(qs1) at=134010p
.meas tran v_qs2_104 find v(qs2) at=134010p
.meas tran v_qs3_104 find v(qs3) at=134010p
.meas tran v_qc4_104 find v(qc4) at=134010p
.meas tran v_qs0_105 find v(qs0) at=135266p
.meas tran v_qs1_105 find v(qs1) at=135266p
.meas tran v_qs2_105 find v(qs2) at=135266p
.meas tran v_qs3_105 find v(qs3) at=135266p
.meas tran v_qc4_105 find v(qc4) at=135266p
.meas tran v_qs0_106 find v(qs0) at=136522p
.meas tran v_qs1_106 find v(qs1) at=136522p
.meas tran v_qs2_106 find v(qs2) at=136522p
.meas tran v_qs3_106 find v(qs3) at=136522p
.meas tran v_qc4_106 find v(qc4) at=136522p
.meas tran v_qs0_107 find v(qs0) at=137778p
.meas tran v_qs1_107 find v(qs1) at=137778p
.meas tran v_qs2_107 find v(qs2) at=137778p
.meas tran v_qs3_107 find v(qs3) at=137778p
.meas tran v_qc4_107 find v(qc4) at=137778p
.meas tran v_qs0_108 find v(qs0) at=139034p
.meas tran v_qs1_108 find v(qs1) at=139034p
.meas tran v_qs2_108 find v(qs2) at=139034p
.meas tran v_qs3_108 find v(qs3) at=139034p
.meas tran v_qc4_108 find v(qc4) at=139034p
.meas tran v_qs0_109 find v(qs0) at=140290p
.meas tran v_qs1_109 find v(qs1) at=140290p
.meas tran v_qs2_109 find v(qs2) at=140290p
.meas tran v_qs3_109 find v(qs3) at=140290p
.meas tran v_qc4_109 find v(qc4) at=140290p
.meas tran v_qs0_110 find v(qs0) at=141546p
.meas tran v_qs1_110 find v(qs1) at=141546p
.meas tran v_qs2_110 find v(qs2) at=141546p
.meas tran v_qs3_110 find v(qs3) at=141546p
.meas tran v_qc4_110 find v(qc4) at=141546p
.meas tran v_qs0_111 find v(qs0) at=142802p
.meas tran v_qs1_111 find v(qs1) at=142802p
.meas tran v_qs2_111 find v(qs2) at=142802p
.meas tran v_qs3_111 find v(qs3) at=142802p
.meas tran v_qc4_111 find v(qc4) at=142802p
.meas tran v_qs0_112 find v(qs0) at=144058p
.meas tran v_qs1_112 find v(qs1) at=144058p
.meas tran v_qs2_112 find v(qs2) at=144058p
.meas tran v_qs3_112 find v(qs3) at=144058p
.meas tran v_qc4_112 find v(qc4) at=144058p
.meas tran v_qs0_113 find v(qs0) at=145314p
.meas tran v_qs1_113 find v(qs1) at=145314p
.meas tran v_qs2_113 find v(qs2) at=145314p
.meas tran v_qs3_113 find v(qs3) at=145314p
.meas tran v_qc4_113 find v(qc4) at=145314p
.meas tran v_qs0_114 find v(qs0) at=146570p
.meas tran v_qs1_114 find v(qs1) at=146570p
.meas tran v_qs2_114 find v(qs2) at=146570p
.meas tran v_qs3_114 find v(qs3) at=146570p
.meas tran v_qc4_114 find v(qc4) at=146570p
.meas tran v_qs0_115 find v(qs0) at=147826p
.meas tran v_qs1_115 find v(qs1) at=147826p
.meas tran v_qs2_115 find v(qs2) at=147826p
.meas tran v_qs3_115 find v(qs3) at=147826p
.meas tran v_qc4_115 find v(qc4) at=147826p
.meas tran v_qs0_116 find v(qs0) at=149082p
.meas tran v_qs1_116 find v(qs1) at=149082p
.meas tran v_qs2_116 find v(qs2) at=149082p
.meas tran v_qs3_116 find v(qs3) at=149082p
.meas tran v_qc4_116 find v(qc4) at=149082p
.meas tran v_qs0_117 find v(qs0) at=150338p
.meas tran v_qs1_117 find v(qs1) at=150338p
.meas tran v_qs2_117 find v(qs2) at=150338p
.meas tran v_qs3_117 find v(qs3) at=150338p
.meas tran v_qc4_117 find v(qc4) at=150338p
.meas tran v_qs0_118 find v(qs0) at=151594p
.meas tran v_qs1_118 find v(qs1) at=151594p
.meas tran v_qs2_118 find v(qs2) at=151594p
.meas tran v_qs3_118 find v(qs3) at=151594p
.meas tran v_qc4_118 find v(qc4) at=151594p
.meas tran v_qs0_119 find v(qs0) at=152850p
.meas tran v_qs1_119 find v(qs1) at=152850p
.meas tran v_qs2_119 find v(qs2) at=152850p
.meas tran v_qs3_119 find v(qs3) at=152850p
.meas tran v_qc4_119 find v(qc4) at=152850p
.meas tran tq_ar0_1 when v(xdut.ar0)=0.9 cross=1 from=2256p to=3612p
.meas tran tq_ar2_1 when v(xdut.ar2)=0.9 cross=1 from=2256p to=3612p
.meas tran tq_br3_1 when v(xdut.br3)=0.9 cross=1 from=2256p to=3612p
.meas tran tl_s0_1 when v(xdut.s0)=0.9 cross=last from=2256p to=3612p
.meas tran tf_s0_1 when v(xdut.s0)=0.9 cross=1 from=2256p to=3612p
.meas tran tl_s1_1 when v(xdut.s1)=0.9 cross=last from=2256p to=3612p
.meas tran tf_s1_1 when v(xdut.s1)=0.9 cross=1 from=2256p to=3612p
.meas tran tl_s2_1 when v(xdut.s2)=0.9 cross=last from=2256p to=3612p
.meas tran tf_s2_1 when v(xdut.s2)=0.9 cross=1 from=2256p to=3612p
.meas tran tl_s3_1 when v(xdut.s3)=0.9 cross=last from=2256p to=3612p
.meas tran tf_s3_1 when v(xdut.s3)=0.9 cross=1 from=2256p to=3612p
.meas tran tl_c4_1 when v(xdut.c4)=0.9 cross=last from=2256p to=3612p
.meas tran tf_c4_1 when v(xdut.c4)=0.9 cross=1 from=2256p to=3612p
.meas tran tq_ar1_2 when v(xdut.ar1)=0.9 cross=1 from=3512p to=4868p
.meas tran tq_br1_2 when v(xdut.br1)=0.9 cross=1 from=3512p to=4868p
.meas tran tq_br2_2 when v(xdut.br2)=0.9 cross=1 from=3512p to=4868p
.meas tran tq_cr_2 when v(xdut.cr)=0.9 cross=1 from=3512p to=4868p
.meas tran tl_s0_2 when v(xdut.s0)=0.9 cross=last from=3512p to=4868p
.meas tran tf_s0_2 when v(xdut.s0)=0.9 cross=1 from=3512p to=4868p
.meas tran tl_s1_2 when v(xdut.s1)=0.9 cross=last from=3512p to=4868p
.meas tran tf_s1_2 when v(xdut.s1)=0.9 cross=1 from=3512p to=4868p
.meas tran tl_s2_2 when v(xdut.s2)=0.9 cross=last from=3512p to=4868p
.meas tran tf_s2_2 when v(xdut.s2)=0.9 cross=1 from=3512p to=4868p
.meas tran tl_s3_2 when v(xdut.s3)=0.9 cross=last from=3512p to=4868p
.meas tran tf_s3_2 when v(xdut.s3)=0.9 cross=1 from=3512p to=4868p
.meas tran tl_c4_2 when v(xdut.c4)=0.9 cross=last from=3512p to=4868p
.meas tran tf_c4_2 when v(xdut.c4)=0.9 cross=1 from=3512p to=4868p
.meas tran tq_ar0_3 when v(xdut.ar0)=0.9 cross=1 from=4768p to=6124p
.meas tran tq_br2_3 when v(xdut.br2)=0.9 cross=1 from=4768p to=6124p
.meas tran tq_br3_3 when v(xdut.br3)=0.9 cross=1 from=4768p to=6124p
.meas tran tl_s0_3 when v(xdut.s0)=0.9 cross=last from=4768p to=6124p
.meas tran tf_s0_3 when v(xdut.s0)=0.9 cross=1 from=4768p to=6124p
.meas tran tl_s1_3 when v(xdut.s1)=0.9 cross=last from=4768p to=6124p
.meas tran tf_s1_3 when v(xdut.s1)=0.9 cross=1 from=4768p to=6124p
.meas tran tl_s2_3 when v(xdut.s2)=0.9 cross=last from=4768p to=6124p
.meas tran tf_s2_3 when v(xdut.s2)=0.9 cross=1 from=4768p to=6124p
.meas tran tl_s3_3 when v(xdut.s3)=0.9 cross=last from=4768p to=6124p
.meas tran tf_s3_3 when v(xdut.s3)=0.9 cross=1 from=4768p to=6124p
.meas tran tl_c4_3 when v(xdut.c4)=0.9 cross=last from=4768p to=6124p
.meas tran tf_c4_3 when v(xdut.c4)=0.9 cross=1 from=4768p to=6124p
.meas tran tq_ar0_4 when v(xdut.ar0)=0.9 cross=1 from=6024p to=7380p
.meas tran tq_ar2_4 when v(xdut.ar2)=0.9 cross=1 from=6024p to=7380p
.meas tran tq_ar3_4 when v(xdut.ar3)=0.9 cross=1 from=6024p to=7380p
.meas tran tq_br3_4 when v(xdut.br3)=0.9 cross=1 from=6024p to=7380p
.meas tran tq_cr_4 when v(xdut.cr)=0.9 cross=1 from=6024p to=7380p
.meas tran tl_s0_4 when v(xdut.s0)=0.9 cross=last from=6024p to=7380p
.meas tran tf_s0_4 when v(xdut.s0)=0.9 cross=1 from=6024p to=7380p
.meas tran tl_s1_4 when v(xdut.s1)=0.9 cross=last from=6024p to=7380p
.meas tran tf_s1_4 when v(xdut.s1)=0.9 cross=1 from=6024p to=7380p
.meas tran tl_s2_4 when v(xdut.s2)=0.9 cross=last from=6024p to=7380p
.meas tran tf_s2_4 when v(xdut.s2)=0.9 cross=1 from=6024p to=7380p
.meas tran tl_s3_4 when v(xdut.s3)=0.9 cross=last from=6024p to=7380p
.meas tran tf_s3_4 when v(xdut.s3)=0.9 cross=1 from=6024p to=7380p
.meas tran tl_c4_4 when v(xdut.c4)=0.9 cross=last from=6024p to=7380p
.meas tran tf_c4_4 when v(xdut.c4)=0.9 cross=1 from=6024p to=7380p
.meas tran tq_br1_5 when v(xdut.br1)=0.9 cross=1 from=7280p to=8636p
.meas tran tl_s0_5 when v(xdut.s0)=0.9 cross=last from=7280p to=8636p
.meas tran tf_s0_5 when v(xdut.s0)=0.9 cross=1 from=7280p to=8636p
.meas tran tl_s1_5 when v(xdut.s1)=0.9 cross=last from=7280p to=8636p
.meas tran tf_s1_5 when v(xdut.s1)=0.9 cross=1 from=7280p to=8636p
.meas tran tl_s2_5 when v(xdut.s2)=0.9 cross=last from=7280p to=8636p
.meas tran tf_s2_5 when v(xdut.s2)=0.9 cross=1 from=7280p to=8636p
.meas tran tl_s3_5 when v(xdut.s3)=0.9 cross=last from=7280p to=8636p
.meas tran tf_s3_5 when v(xdut.s3)=0.9 cross=1 from=7280p to=8636p
.meas tran tl_c4_5 when v(xdut.c4)=0.9 cross=last from=7280p to=8636p
.meas tran tf_c4_5 when v(xdut.c4)=0.9 cross=1 from=7280p to=8636p
.meas tran tq_ar0_6 when v(xdut.ar0)=0.9 cross=1 from=8536p to=9892p
.meas tran tq_ar1_6 when v(xdut.ar1)=0.9 cross=1 from=8536p to=9892p
.meas tran tq_ar2_6 when v(xdut.ar2)=0.9 cross=1 from=8536p to=9892p
.meas tran tq_br0_6 when v(xdut.br0)=0.9 cross=1 from=8536p to=9892p
.meas tran tq_br2_6 when v(xdut.br2)=0.9 cross=1 from=8536p to=9892p
.meas tran tq_br3_6 when v(xdut.br3)=0.9 cross=1 from=8536p to=9892p
.meas tran tl_s0_6 when v(xdut.s0)=0.9 cross=last from=8536p to=9892p
.meas tran tf_s0_6 when v(xdut.s0)=0.9 cross=1 from=8536p to=9892p
.meas tran tl_s1_6 when v(xdut.s1)=0.9 cross=last from=8536p to=9892p
.meas tran tf_s1_6 when v(xdut.s1)=0.9 cross=1 from=8536p to=9892p
.meas tran tl_s2_6 when v(xdut.s2)=0.9 cross=last from=8536p to=9892p
.meas tran tf_s2_6 when v(xdut.s2)=0.9 cross=1 from=8536p to=9892p
.meas tran tl_s3_6 when v(xdut.s3)=0.9 cross=last from=8536p to=9892p
.meas tran tf_s3_6 when v(xdut.s3)=0.9 cross=1 from=8536p to=9892p
.meas tran tl_c4_6 when v(xdut.c4)=0.9 cross=last from=8536p to=9892p
.meas tran tf_c4_6 when v(xdut.c4)=0.9 cross=1 from=8536p to=9892p
.meas tran tq_ar0_7 when v(xdut.ar0)=0.9 cross=1 from=9792p to=11148p
.meas tran tq_ar3_7 when v(xdut.ar3)=0.9 cross=1 from=9792p to=11148p
.meas tran tq_cr_7 when v(xdut.cr)=0.9 cross=1 from=9792p to=11148p
.meas tran tl_s0_7 when v(xdut.s0)=0.9 cross=last from=9792p to=11148p
.meas tran tf_s0_7 when v(xdut.s0)=0.9 cross=1 from=9792p to=11148p
.meas tran tl_s1_7 when v(xdut.s1)=0.9 cross=last from=9792p to=11148p
.meas tran tf_s1_7 when v(xdut.s1)=0.9 cross=1 from=9792p to=11148p
.meas tran tl_s2_7 when v(xdut.s2)=0.9 cross=last from=9792p to=11148p
.meas tran tf_s2_7 when v(xdut.s2)=0.9 cross=1 from=9792p to=11148p
.meas tran tl_s3_7 when v(xdut.s3)=0.9 cross=last from=9792p to=11148p
.meas tran tf_s3_7 when v(xdut.s3)=0.9 cross=1 from=9792p to=11148p
.meas tran tl_c4_7 when v(xdut.c4)=0.9 cross=last from=9792p to=11148p
.meas tran tf_c4_7 when v(xdut.c4)=0.9 cross=1 from=9792p to=11148p
.meas tran tq_ar0_8 when v(xdut.ar0)=0.9 cross=1 from=11048p to=12404p
.meas tran tq_ar2_8 when v(xdut.ar2)=0.9 cross=1 from=11048p to=12404p
.meas tran tq_br2_8 when v(xdut.br2)=0.9 cross=1 from=11048p to=12404p
.meas tran tq_br3_8 when v(xdut.br3)=0.9 cross=1 from=11048p to=12404p
.meas tran tq_cr_8 when v(xdut.cr)=0.9 cross=1 from=11048p to=12404p
.meas tran tl_s0_8 when v(xdut.s0)=0.9 cross=last from=11048p to=12404p
.meas tran tf_s0_8 when v(xdut.s0)=0.9 cross=1 from=11048p to=12404p
.meas tran tl_s1_8 when v(xdut.s1)=0.9 cross=last from=11048p to=12404p
.meas tran tf_s1_8 when v(xdut.s1)=0.9 cross=1 from=11048p to=12404p
.meas tran tl_s2_8 when v(xdut.s2)=0.9 cross=last from=11048p to=12404p
.meas tran tf_s2_8 when v(xdut.s2)=0.9 cross=1 from=11048p to=12404p
.meas tran tl_s3_8 when v(xdut.s3)=0.9 cross=last from=11048p to=12404p
.meas tran tf_s3_8 when v(xdut.s3)=0.9 cross=1 from=11048p to=12404p
.meas tran tl_c4_8 when v(xdut.c4)=0.9 cross=last from=11048p to=12404p
.meas tran tf_c4_8 when v(xdut.c4)=0.9 cross=1 from=11048p to=12404p
.meas tran tq_ar0_9 when v(xdut.ar0)=0.9 cross=1 from=12304p to=13660p
.meas tran tq_ar2_9 when v(xdut.ar2)=0.9 cross=1 from=12304p to=13660p
.meas tran tq_ar3_9 when v(xdut.ar3)=0.9 cross=1 from=12304p to=13660p
.meas tran tq_br2_9 when v(xdut.br2)=0.9 cross=1 from=12304p to=13660p
.meas tran tq_br3_9 when v(xdut.br3)=0.9 cross=1 from=12304p to=13660p
.meas tran tq_cr_9 when v(xdut.cr)=0.9 cross=1 from=12304p to=13660p
.meas tran tl_s0_9 when v(xdut.s0)=0.9 cross=last from=12304p to=13660p
.meas tran tf_s0_9 when v(xdut.s0)=0.9 cross=1 from=12304p to=13660p
.meas tran tl_s1_9 when v(xdut.s1)=0.9 cross=last from=12304p to=13660p
.meas tran tf_s1_9 when v(xdut.s1)=0.9 cross=1 from=12304p to=13660p
.meas tran tl_s2_9 when v(xdut.s2)=0.9 cross=last from=12304p to=13660p
.meas tran tf_s2_9 when v(xdut.s2)=0.9 cross=1 from=12304p to=13660p
.meas tran tl_s3_9 when v(xdut.s3)=0.9 cross=last from=12304p to=13660p
.meas tran tf_s3_9 when v(xdut.s3)=0.9 cross=1 from=12304p to=13660p
.meas tran tl_c4_9 when v(xdut.c4)=0.9 cross=last from=12304p to=13660p
.meas tran tf_c4_9 when v(xdut.c4)=0.9 cross=1 from=12304p to=13660p
.meas tran tq_ar1_10 when v(xdut.ar1)=0.9 cross=1 from=13560p to=14916p
.meas tran tq_br0_10 when v(xdut.br0)=0.9 cross=1 from=13560p to=14916p
.meas tran tq_br2_10 when v(xdut.br2)=0.9 cross=1 from=13560p to=14916p
.meas tran tq_br3_10 when v(xdut.br3)=0.9 cross=1 from=13560p to=14916p
.meas tran tl_s0_10 when v(xdut.s0)=0.9 cross=last from=13560p to=14916p
.meas tran tf_s0_10 when v(xdut.s0)=0.9 cross=1 from=13560p to=14916p
.meas tran tl_s1_10 when v(xdut.s1)=0.9 cross=last from=13560p to=14916p
.meas tran tf_s1_10 when v(xdut.s1)=0.9 cross=1 from=13560p to=14916p
.meas tran tl_s2_10 when v(xdut.s2)=0.9 cross=last from=13560p to=14916p
.meas tran tf_s2_10 when v(xdut.s2)=0.9 cross=1 from=13560p to=14916p
.meas tran tl_s3_10 when v(xdut.s3)=0.9 cross=last from=13560p to=14916p
.meas tran tf_s3_10 when v(xdut.s3)=0.9 cross=1 from=13560p to=14916p
.meas tran tl_c4_10 when v(xdut.c4)=0.9 cross=last from=13560p to=14916p
.meas tran tf_c4_10 when v(xdut.c4)=0.9 cross=1 from=13560p to=14916p
.meas tran tq_ar0_11 when v(xdut.ar0)=0.9 cross=1 from=14816p to=16172p
.meas tran tq_ar1_11 when v(xdut.ar1)=0.9 cross=1 from=14816p to=16172p
.meas tran tq_ar2_11 when v(xdut.ar2)=0.9 cross=1 from=14816p to=16172p
.meas tran tq_ar3_11 when v(xdut.ar3)=0.9 cross=1 from=14816p to=16172p
.meas tran tq_br1_11 when v(xdut.br1)=0.9 cross=1 from=14816p to=16172p
.meas tran tq_br2_11 when v(xdut.br2)=0.9 cross=1 from=14816p to=16172p
.meas tran tq_cr_11 when v(xdut.cr)=0.9 cross=1 from=14816p to=16172p
.meas tran tl_s0_11 when v(xdut.s0)=0.9 cross=last from=14816p to=16172p
.meas tran tf_s0_11 when v(xdut.s0)=0.9 cross=1 from=14816p to=16172p
.meas tran tl_s1_11 when v(xdut.s1)=0.9 cross=last from=14816p to=16172p
.meas tran tf_s1_11 when v(xdut.s1)=0.9 cross=1 from=14816p to=16172p
.meas tran tl_s2_11 when v(xdut.s2)=0.9 cross=last from=14816p to=16172p
.meas tran tf_s2_11 when v(xdut.s2)=0.9 cross=1 from=14816p to=16172p
.meas tran tl_s3_11 when v(xdut.s3)=0.9 cross=last from=14816p to=16172p
.meas tran tf_s3_11 when v(xdut.s3)=0.9 cross=1 from=14816p to=16172p
.meas tran tl_c4_11 when v(xdut.c4)=0.9 cross=last from=14816p to=16172p
.meas tran tf_c4_11 when v(xdut.c4)=0.9 cross=1 from=14816p to=16172p
.meas tran tq_ar3_12 when v(xdut.ar3)=0.9 cross=1 from=16072p to=17428p
.meas tran tq_br0_12 when v(xdut.br0)=0.9 cross=1 from=16072p to=17428p
.meas tran tq_br1_12 when v(xdut.br1)=0.9 cross=1 from=16072p to=17428p
.meas tran tq_br3_12 when v(xdut.br3)=0.9 cross=1 from=16072p to=17428p
.meas tran tl_s0_12 when v(xdut.s0)=0.9 cross=last from=16072p to=17428p
.meas tran tf_s0_12 when v(xdut.s0)=0.9 cross=1 from=16072p to=17428p
.meas tran tl_s1_12 when v(xdut.s1)=0.9 cross=last from=16072p to=17428p
.meas tran tf_s1_12 when v(xdut.s1)=0.9 cross=1 from=16072p to=17428p
.meas tran tl_s2_12 when v(xdut.s2)=0.9 cross=last from=16072p to=17428p
.meas tran tf_s2_12 when v(xdut.s2)=0.9 cross=1 from=16072p to=17428p
.meas tran tl_s3_12 when v(xdut.s3)=0.9 cross=last from=16072p to=17428p
.meas tran tf_s3_12 when v(xdut.s3)=0.9 cross=1 from=16072p to=17428p
.meas tran tl_c4_12 when v(xdut.c4)=0.9 cross=last from=16072p to=17428p
.meas tran tf_c4_12 when v(xdut.c4)=0.9 cross=1 from=16072p to=17428p
.meas tran tq_ar0_13 when v(xdut.ar0)=0.9 cross=1 from=17328p to=18684p
.meas tran tq_ar2_13 when v(xdut.ar2)=0.9 cross=1 from=17328p to=18684p
.meas tran tq_br3_13 when v(xdut.br3)=0.9 cross=1 from=17328p to=18684p
.meas tran tq_cr_13 when v(xdut.cr)=0.9 cross=1 from=17328p to=18684p
.meas tran tl_s0_13 when v(xdut.s0)=0.9 cross=last from=17328p to=18684p
.meas tran tf_s0_13 when v(xdut.s0)=0.9 cross=1 from=17328p to=18684p
.meas tran tl_s1_13 when v(xdut.s1)=0.9 cross=last from=17328p to=18684p
.meas tran tf_s1_13 when v(xdut.s1)=0.9 cross=1 from=17328p to=18684p
.meas tran tl_s2_13 when v(xdut.s2)=0.9 cross=last from=17328p to=18684p
.meas tran tf_s2_13 when v(xdut.s2)=0.9 cross=1 from=17328p to=18684p
.meas tran tl_s3_13 when v(xdut.s3)=0.9 cross=last from=17328p to=18684p
.meas tran tf_s3_13 when v(xdut.s3)=0.9 cross=1 from=17328p to=18684p
.meas tran tl_c4_13 when v(xdut.c4)=0.9 cross=last from=17328p to=18684p
.meas tran tf_c4_13 when v(xdut.c4)=0.9 cross=1 from=17328p to=18684p
.meas tran tq_ar0_14 when v(xdut.ar0)=0.9 cross=1 from=18584p to=19940p
.meas tran tq_ar1_14 when v(xdut.ar1)=0.9 cross=1 from=18584p to=19940p
.meas tran tq_ar3_14 when v(xdut.ar3)=0.9 cross=1 from=18584p to=19940p
.meas tran tq_br2_14 when v(xdut.br2)=0.9 cross=1 from=18584p to=19940p
.meas tran tq_cr_14 when v(xdut.cr)=0.9 cross=1 from=18584p to=19940p
.meas tran tl_s0_14 when v(xdut.s0)=0.9 cross=last from=18584p to=19940p
.meas tran tf_s0_14 when v(xdut.s0)=0.9 cross=1 from=18584p to=19940p
.meas tran tl_s1_14 when v(xdut.s1)=0.9 cross=last from=18584p to=19940p
.meas tran tf_s1_14 when v(xdut.s1)=0.9 cross=1 from=18584p to=19940p
.meas tran tl_s2_14 when v(xdut.s2)=0.9 cross=last from=18584p to=19940p
.meas tran tf_s2_14 when v(xdut.s2)=0.9 cross=1 from=18584p to=19940p
.meas tran tl_s3_14 when v(xdut.s3)=0.9 cross=last from=18584p to=19940p
.meas tran tf_s3_14 when v(xdut.s3)=0.9 cross=1 from=18584p to=19940p
.meas tran tl_c4_14 when v(xdut.c4)=0.9 cross=last from=18584p to=19940p
.meas tran tf_c4_14 when v(xdut.c4)=0.9 cross=1 from=18584p to=19940p
.meas tran tq_ar1_15 when v(xdut.ar1)=0.9 cross=1 from=19840p to=21196p
.meas tran tq_ar3_15 when v(xdut.ar3)=0.9 cross=1 from=19840p to=21196p
.meas tran tq_br0_15 when v(xdut.br0)=0.9 cross=1 from=19840p to=21196p
.meas tran tq_br1_15 when v(xdut.br1)=0.9 cross=1 from=19840p to=21196p
.meas tran tl_s0_15 when v(xdut.s0)=0.9 cross=last from=19840p to=21196p
.meas tran tf_s0_15 when v(xdut.s0)=0.9 cross=1 from=19840p to=21196p
.meas tran tl_s1_15 when v(xdut.s1)=0.9 cross=last from=19840p to=21196p
.meas tran tf_s1_15 when v(xdut.s1)=0.9 cross=1 from=19840p to=21196p
.meas tran tl_s2_15 when v(xdut.s2)=0.9 cross=last from=19840p to=21196p
.meas tran tf_s2_15 when v(xdut.s2)=0.9 cross=1 from=19840p to=21196p
.meas tran tl_s3_15 when v(xdut.s3)=0.9 cross=last from=19840p to=21196p
.meas tran tf_s3_15 when v(xdut.s3)=0.9 cross=1 from=19840p to=21196p
.meas tran tl_c4_15 when v(xdut.c4)=0.9 cross=last from=19840p to=21196p
.meas tran tf_c4_15 when v(xdut.c4)=0.9 cross=1 from=19840p to=21196p
.meas tran tq_ar1_16 when v(xdut.ar1)=0.9 cross=1 from=21096p to=22452p
.meas tran tq_ar2_16 when v(xdut.ar2)=0.9 cross=1 from=21096p to=22452p
.meas tran tq_br0_16 when v(xdut.br0)=0.9 cross=1 from=21096p to=22452p
.meas tran tq_br1_16 when v(xdut.br1)=0.9 cross=1 from=21096p to=22452p
.meas tran tq_br2_16 when v(xdut.br2)=0.9 cross=1 from=21096p to=22452p
.meas tran tl_s0_16 when v(xdut.s0)=0.9 cross=last from=21096p to=22452p
.meas tran tf_s0_16 when v(xdut.s0)=0.9 cross=1 from=21096p to=22452p
.meas tran tl_s1_16 when v(xdut.s1)=0.9 cross=last from=21096p to=22452p
.meas tran tf_s1_16 when v(xdut.s1)=0.9 cross=1 from=21096p to=22452p
.meas tran tl_s2_16 when v(xdut.s2)=0.9 cross=last from=21096p to=22452p
.meas tran tf_s2_16 when v(xdut.s2)=0.9 cross=1 from=21096p to=22452p
.meas tran tl_s3_16 when v(xdut.s3)=0.9 cross=last from=21096p to=22452p
.meas tran tf_s3_16 when v(xdut.s3)=0.9 cross=1 from=21096p to=22452p
.meas tran tl_c4_16 when v(xdut.c4)=0.9 cross=last from=21096p to=22452p
.meas tran tf_c4_16 when v(xdut.c4)=0.9 cross=1 from=21096p to=22452p
.meas tran tq_ar0_17 when v(xdut.ar0)=0.9 cross=1 from=22352p to=23708p
.meas tran tq_ar2_17 when v(xdut.ar2)=0.9 cross=1 from=22352p to=23708p
.meas tran tq_ar3_17 when v(xdut.ar3)=0.9 cross=1 from=22352p to=23708p
.meas tran tq_br0_17 when v(xdut.br0)=0.9 cross=1 from=22352p to=23708p
.meas tran tq_br1_17 when v(xdut.br1)=0.9 cross=1 from=22352p to=23708p
.meas tran tq_br2_17 when v(xdut.br2)=0.9 cross=1 from=22352p to=23708p
.meas tran tq_cr_17 when v(xdut.cr)=0.9 cross=1 from=22352p to=23708p
.meas tran tl_s0_17 when v(xdut.s0)=0.9 cross=last from=22352p to=23708p
.meas tran tf_s0_17 when v(xdut.s0)=0.9 cross=1 from=22352p to=23708p
.meas tran tl_s1_17 when v(xdut.s1)=0.9 cross=last from=22352p to=23708p
.meas tran tf_s1_17 when v(xdut.s1)=0.9 cross=1 from=22352p to=23708p
.meas tran tl_s2_17 when v(xdut.s2)=0.9 cross=last from=22352p to=23708p
.meas tran tf_s2_17 when v(xdut.s2)=0.9 cross=1 from=22352p to=23708p
.meas tran tl_s3_17 when v(xdut.s3)=0.9 cross=last from=22352p to=23708p
.meas tran tf_s3_17 when v(xdut.s3)=0.9 cross=1 from=22352p to=23708p
.meas tran tl_c4_17 when v(xdut.c4)=0.9 cross=last from=22352p to=23708p
.meas tran tf_c4_17 when v(xdut.c4)=0.9 cross=1 from=22352p to=23708p
.meas tran tq_ar0_18 when v(xdut.ar0)=0.9 cross=1 from=23608p to=24964p
.meas tran tq_ar1_18 when v(xdut.ar1)=0.9 cross=1 from=23608p to=24964p
.meas tran tq_ar2_18 when v(xdut.ar2)=0.9 cross=1 from=23608p to=24964p
.meas tran tq_ar3_18 when v(xdut.ar3)=0.9 cross=1 from=23608p to=24964p
.meas tran tq_br1_18 when v(xdut.br1)=0.9 cross=1 from=23608p to=24964p
.meas tran tq_br2_18 when v(xdut.br2)=0.9 cross=1 from=23608p to=24964p
.meas tran tq_br3_18 when v(xdut.br3)=0.9 cross=1 from=23608p to=24964p
.meas tran tq_cr_18 when v(xdut.cr)=0.9 cross=1 from=23608p to=24964p
.meas tran tl_s0_18 when v(xdut.s0)=0.9 cross=last from=23608p to=24964p
.meas tran tf_s0_18 when v(xdut.s0)=0.9 cross=1 from=23608p to=24964p
.meas tran tl_s1_18 when v(xdut.s1)=0.9 cross=last from=23608p to=24964p
.meas tran tf_s1_18 when v(xdut.s1)=0.9 cross=1 from=23608p to=24964p
.meas tran tl_s2_18 when v(xdut.s2)=0.9 cross=last from=23608p to=24964p
.meas tran tf_s2_18 when v(xdut.s2)=0.9 cross=1 from=23608p to=24964p
.meas tran tl_s3_18 when v(xdut.s3)=0.9 cross=last from=23608p to=24964p
.meas tran tf_s3_18 when v(xdut.s3)=0.9 cross=1 from=23608p to=24964p
.meas tran tl_c4_18 when v(xdut.c4)=0.9 cross=last from=23608p to=24964p
.meas tran tf_c4_18 when v(xdut.c4)=0.9 cross=1 from=23608p to=24964p
.meas tran tq_ar2_19 when v(xdut.ar2)=0.9 cross=1 from=24864p to=26220p
.meas tran tq_ar3_19 when v(xdut.ar3)=0.9 cross=1 from=24864p to=26220p
.meas tran tq_br1_19 when v(xdut.br1)=0.9 cross=1 from=24864p to=26220p
.meas tran tq_br2_19 when v(xdut.br2)=0.9 cross=1 from=24864p to=26220p
.meas tran tq_br3_19 when v(xdut.br3)=0.9 cross=1 from=24864p to=26220p
.meas tran tq_cr_19 when v(xdut.cr)=0.9 cross=1 from=24864p to=26220p
.meas tran tl_s0_19 when v(xdut.s0)=0.9 cross=last from=24864p to=26220p
.meas tran tf_s0_19 when v(xdut.s0)=0.9 cross=1 from=24864p to=26220p
.meas tran tl_s1_19 when v(xdut.s1)=0.9 cross=last from=24864p to=26220p
.meas tran tf_s1_19 when v(xdut.s1)=0.9 cross=1 from=24864p to=26220p
.meas tran tl_s2_19 when v(xdut.s2)=0.9 cross=last from=24864p to=26220p
.meas tran tf_s2_19 when v(xdut.s2)=0.9 cross=1 from=24864p to=26220p
.meas tran tl_s3_19 when v(xdut.s3)=0.9 cross=last from=24864p to=26220p
.meas tran tf_s3_19 when v(xdut.s3)=0.9 cross=1 from=24864p to=26220p
.meas tran tl_c4_19 when v(xdut.c4)=0.9 cross=last from=24864p to=26220p
.meas tran tf_c4_19 when v(xdut.c4)=0.9 cross=1 from=24864p to=26220p
.meas tran tq_ar0_20 when v(xdut.ar0)=0.9 cross=1 from=26120p to=27476p
.meas tran tq_br3_20 when v(xdut.br3)=0.9 cross=1 from=26120p to=27476p
.meas tran tl_s0_20 when v(xdut.s0)=0.9 cross=last from=26120p to=27476p
.meas tran tf_s0_20 when v(xdut.s0)=0.9 cross=1 from=26120p to=27476p
.meas tran tl_s1_20 when v(xdut.s1)=0.9 cross=last from=26120p to=27476p
.meas tran tf_s1_20 when v(xdut.s1)=0.9 cross=1 from=26120p to=27476p
.meas tran tl_s2_20 when v(xdut.s2)=0.9 cross=last from=26120p to=27476p
.meas tran tf_s2_20 when v(xdut.s2)=0.9 cross=1 from=26120p to=27476p
.meas tran tl_s3_20 when v(xdut.s3)=0.9 cross=last from=26120p to=27476p
.meas tran tf_s3_20 when v(xdut.s3)=0.9 cross=1 from=26120p to=27476p
.meas tran tl_c4_20 when v(xdut.c4)=0.9 cross=last from=26120p to=27476p
.meas tran tf_c4_20 when v(xdut.c4)=0.9 cross=1 from=26120p to=27476p
.meas tran tq_ar2_21 when v(xdut.ar2)=0.9 cross=1 from=27376p to=28732p
.meas tran tq_ar3_21 when v(xdut.ar3)=0.9 cross=1 from=27376p to=28732p
.meas tran tq_br1_21 when v(xdut.br1)=0.9 cross=1 from=27376p to=28732p
.meas tran tq_cr_21 when v(xdut.cr)=0.9 cross=1 from=27376p to=28732p
.meas tran tl_s0_21 when v(xdut.s0)=0.9 cross=last from=27376p to=28732p
.meas tran tf_s0_21 when v(xdut.s0)=0.9 cross=1 from=27376p to=28732p
.meas tran tl_s1_21 when v(xdut.s1)=0.9 cross=last from=27376p to=28732p
.meas tran tf_s1_21 when v(xdut.s1)=0.9 cross=1 from=27376p to=28732p
.meas tran tl_s2_21 when v(xdut.s2)=0.9 cross=last from=27376p to=28732p
.meas tran tf_s2_21 when v(xdut.s2)=0.9 cross=1 from=27376p to=28732p
.meas tran tl_s3_21 when v(xdut.s3)=0.9 cross=last from=27376p to=28732p
.meas tran tf_s3_21 when v(xdut.s3)=0.9 cross=1 from=27376p to=28732p
.meas tran tl_c4_21 when v(xdut.c4)=0.9 cross=last from=27376p to=28732p
.meas tran tf_c4_21 when v(xdut.c4)=0.9 cross=1 from=27376p to=28732p
.meas tran tq_ar0_22 when v(xdut.ar0)=0.9 cross=1 from=28632p to=29988p
.meas tran tq_ar2_22 when v(xdut.ar2)=0.9 cross=1 from=28632p to=29988p
.meas tran tq_ar3_22 when v(xdut.ar3)=0.9 cross=1 from=28632p to=29988p
.meas tran tq_br0_22 when v(xdut.br0)=0.9 cross=1 from=28632p to=29988p
.meas tran tq_br1_22 when v(xdut.br1)=0.9 cross=1 from=28632p to=29988p
.meas tran tq_br2_22 when v(xdut.br2)=0.9 cross=1 from=28632p to=29988p
.meas tran tq_br3_22 when v(xdut.br3)=0.9 cross=1 from=28632p to=29988p
.meas tran tl_s0_22 when v(xdut.s0)=0.9 cross=last from=28632p to=29988p
.meas tran tf_s0_22 when v(xdut.s0)=0.9 cross=1 from=28632p to=29988p
.meas tran tl_s1_22 when v(xdut.s1)=0.9 cross=last from=28632p to=29988p
.meas tran tf_s1_22 when v(xdut.s1)=0.9 cross=1 from=28632p to=29988p
.meas tran tl_s2_22 when v(xdut.s2)=0.9 cross=last from=28632p to=29988p
.meas tran tf_s2_22 when v(xdut.s2)=0.9 cross=1 from=28632p to=29988p
.meas tran tl_s3_22 when v(xdut.s3)=0.9 cross=last from=28632p to=29988p
.meas tran tf_s3_22 when v(xdut.s3)=0.9 cross=1 from=28632p to=29988p
.meas tran tl_c4_22 when v(xdut.c4)=0.9 cross=last from=28632p to=29988p
.meas tran tf_c4_22 when v(xdut.c4)=0.9 cross=1 from=28632p to=29988p
.meas tran tq_ar1_23 when v(xdut.ar1)=0.9 cross=1 from=29888p to=31244p
.meas tran tq_ar2_23 when v(xdut.ar2)=0.9 cross=1 from=29888p to=31244p
.meas tran tq_ar3_23 when v(xdut.ar3)=0.9 cross=1 from=29888p to=31244p
.meas tran tq_br0_23 when v(xdut.br0)=0.9 cross=1 from=29888p to=31244p
.meas tran tq_br2_23 when v(xdut.br2)=0.9 cross=1 from=29888p to=31244p
.meas tran tl_s0_23 when v(xdut.s0)=0.9 cross=last from=29888p to=31244p
.meas tran tf_s0_23 when v(xdut.s0)=0.9 cross=1 from=29888p to=31244p
.meas tran tl_s1_23 when v(xdut.s1)=0.9 cross=last from=29888p to=31244p
.meas tran tf_s1_23 when v(xdut.s1)=0.9 cross=1 from=29888p to=31244p
.meas tran tl_s2_23 when v(xdut.s2)=0.9 cross=last from=29888p to=31244p
.meas tran tf_s2_23 when v(xdut.s2)=0.9 cross=1 from=29888p to=31244p
.meas tran tl_s3_23 when v(xdut.s3)=0.9 cross=last from=29888p to=31244p
.meas tran tf_s3_23 when v(xdut.s3)=0.9 cross=1 from=29888p to=31244p
.meas tran tl_c4_23 when v(xdut.c4)=0.9 cross=last from=29888p to=31244p
.meas tran tf_c4_23 when v(xdut.c4)=0.9 cross=1 from=29888p to=31244p
.meas tran tq_ar0_24 when v(xdut.ar0)=0.9 cross=1 from=31144p to=32500p
.meas tran tq_ar1_24 when v(xdut.ar1)=0.9 cross=1 from=31144p to=32500p
.meas tran tq_ar3_24 when v(xdut.ar3)=0.9 cross=1 from=31144p to=32500p
.meas tran tq_br3_24 when v(xdut.br3)=0.9 cross=1 from=31144p to=32500p
.meas tran tq_cr_24 when v(xdut.cr)=0.9 cross=1 from=31144p to=32500p
.meas tran tl_s0_24 when v(xdut.s0)=0.9 cross=last from=31144p to=32500p
.meas tran tf_s0_24 when v(xdut.s0)=0.9 cross=1 from=31144p to=32500p
.meas tran tl_s1_24 when v(xdut.s1)=0.9 cross=last from=31144p to=32500p
.meas tran tf_s1_24 when v(xdut.s1)=0.9 cross=1 from=31144p to=32500p
.meas tran tl_s2_24 when v(xdut.s2)=0.9 cross=last from=31144p to=32500p
.meas tran tf_s2_24 when v(xdut.s2)=0.9 cross=1 from=31144p to=32500p
.meas tran tl_s3_24 when v(xdut.s3)=0.9 cross=last from=31144p to=32500p
.meas tran tf_s3_24 when v(xdut.s3)=0.9 cross=1 from=31144p to=32500p
.meas tran tl_c4_24 when v(xdut.c4)=0.9 cross=last from=31144p to=32500p
.meas tran tf_c4_24 when v(xdut.c4)=0.9 cross=1 from=31144p to=32500p
.meas tran tq_ar2_25 when v(xdut.ar2)=0.9 cross=1 from=32400p to=33756p
.meas tran tq_ar3_25 when v(xdut.ar3)=0.9 cross=1 from=32400p to=33756p
.meas tran tq_br0_25 when v(xdut.br0)=0.9 cross=1 from=32400p to=33756p
.meas tran tq_br1_25 when v(xdut.br1)=0.9 cross=1 from=32400p to=33756p
.meas tran tq_br3_25 when v(xdut.br3)=0.9 cross=1 from=32400p to=33756p
.meas tran tq_cr_25 when v(xdut.cr)=0.9 cross=1 from=32400p to=33756p
.meas tran tl_s0_25 when v(xdut.s0)=0.9 cross=last from=32400p to=33756p
.meas tran tf_s0_25 when v(xdut.s0)=0.9 cross=1 from=32400p to=33756p
.meas tran tl_s1_25 when v(xdut.s1)=0.9 cross=last from=32400p to=33756p
.meas tran tf_s1_25 when v(xdut.s1)=0.9 cross=1 from=32400p to=33756p
.meas tran tl_s2_25 when v(xdut.s2)=0.9 cross=last from=32400p to=33756p
.meas tran tf_s2_25 when v(xdut.s2)=0.9 cross=1 from=32400p to=33756p
.meas tran tl_s3_25 when v(xdut.s3)=0.9 cross=last from=32400p to=33756p
.meas tran tf_s3_25 when v(xdut.s3)=0.9 cross=1 from=32400p to=33756p
.meas tran tl_c4_25 when v(xdut.c4)=0.9 cross=last from=32400p to=33756p
.meas tran tf_c4_25 when v(xdut.c4)=0.9 cross=1 from=32400p to=33756p
.meas tran tq_ar0_26 when v(xdut.ar0)=0.9 cross=1 from=33656p to=35012p
.meas tran tq_ar1_26 when v(xdut.ar1)=0.9 cross=1 from=33656p to=35012p
.meas tran tq_br1_26 when v(xdut.br1)=0.9 cross=1 from=33656p to=35012p
.meas tran tq_br2_26 when v(xdut.br2)=0.9 cross=1 from=33656p to=35012p
.meas tran tq_br3_26 when v(xdut.br3)=0.9 cross=1 from=33656p to=35012p
.meas tran tl_s0_26 when v(xdut.s0)=0.9 cross=last from=33656p to=35012p
.meas tran tf_s0_26 when v(xdut.s0)=0.9 cross=1 from=33656p to=35012p
.meas tran tl_s1_26 when v(xdut.s1)=0.9 cross=last from=33656p to=35012p
.meas tran tf_s1_26 when v(xdut.s1)=0.9 cross=1 from=33656p to=35012p
.meas tran tl_s2_26 when v(xdut.s2)=0.9 cross=last from=33656p to=35012p
.meas tran tf_s2_26 when v(xdut.s2)=0.9 cross=1 from=33656p to=35012p
.meas tran tl_s3_26 when v(xdut.s3)=0.9 cross=last from=33656p to=35012p
.meas tran tf_s3_26 when v(xdut.s3)=0.9 cross=1 from=33656p to=35012p
.meas tran tl_c4_26 when v(xdut.c4)=0.9 cross=last from=33656p to=35012p
.meas tran tf_c4_26 when v(xdut.c4)=0.9 cross=1 from=33656p to=35012p
.meas tran tq_ar0_27 when v(xdut.ar0)=0.9 cross=1 from=34912p to=36268p
.meas tran tq_ar1_27 when v(xdut.ar1)=0.9 cross=1 from=34912p to=36268p
.meas tran tq_br0_27 when v(xdut.br0)=0.9 cross=1 from=34912p to=36268p
.meas tran tq_cr_27 when v(xdut.cr)=0.9 cross=1 from=34912p to=36268p
.meas tran tl_s0_27 when v(xdut.s0)=0.9 cross=last from=34912p to=36268p
.meas tran tf_s0_27 when v(xdut.s0)=0.9 cross=1 from=34912p to=36268p
.meas tran tl_s1_27 when v(xdut.s1)=0.9 cross=last from=34912p to=36268p
.meas tran tf_s1_27 when v(xdut.s1)=0.9 cross=1 from=34912p to=36268p
.meas tran tl_s2_27 when v(xdut.s2)=0.9 cross=last from=34912p to=36268p
.meas tran tf_s2_27 when v(xdut.s2)=0.9 cross=1 from=34912p to=36268p
.meas tran tl_s3_27 when v(xdut.s3)=0.9 cross=last from=34912p to=36268p
.meas tran tf_s3_27 when v(xdut.s3)=0.9 cross=1 from=34912p to=36268p
.meas tran tl_c4_27 when v(xdut.c4)=0.9 cross=last from=34912p to=36268p
.meas tran tf_c4_27 when v(xdut.c4)=0.9 cross=1 from=34912p to=36268p
.meas tran tq_ar1_28 when v(xdut.ar1)=0.9 cross=1 from=36168p to=37524p
.meas tran tq_br0_28 when v(xdut.br0)=0.9 cross=1 from=36168p to=37524p
.meas tran tq_br1_28 when v(xdut.br1)=0.9 cross=1 from=36168p to=37524p
.meas tran tq_br2_28 when v(xdut.br2)=0.9 cross=1 from=36168p to=37524p
.meas tran tq_br3_28 when v(xdut.br3)=0.9 cross=1 from=36168p to=37524p
.meas tran tq_cr_28 when v(xdut.cr)=0.9 cross=1 from=36168p to=37524p
.meas tran tl_s0_28 when v(xdut.s0)=0.9 cross=last from=36168p to=37524p
.meas tran tf_s0_28 when v(xdut.s0)=0.9 cross=1 from=36168p to=37524p
.meas tran tl_s1_28 when v(xdut.s1)=0.9 cross=last from=36168p to=37524p
.meas tran tf_s1_28 when v(xdut.s1)=0.9 cross=1 from=36168p to=37524p
.meas tran tl_s2_28 when v(xdut.s2)=0.9 cross=last from=36168p to=37524p
.meas tran tf_s2_28 when v(xdut.s2)=0.9 cross=1 from=36168p to=37524p
.meas tran tl_s3_28 when v(xdut.s3)=0.9 cross=last from=36168p to=37524p
.meas tran tf_s3_28 when v(xdut.s3)=0.9 cross=1 from=36168p to=37524p
.meas tran tl_c4_28 when v(xdut.c4)=0.9 cross=last from=36168p to=37524p
.meas tran tf_c4_28 when v(xdut.c4)=0.9 cross=1 from=36168p to=37524p
.meas tran tq_ar0_29 when v(xdut.ar0)=0.9 cross=1 from=37424p to=38780p
.meas tran tq_ar1_29 when v(xdut.ar1)=0.9 cross=1 from=37424p to=38780p
.meas tran tq_ar2_29 when v(xdut.ar2)=0.9 cross=1 from=37424p to=38780p
.meas tran tq_br0_29 when v(xdut.br0)=0.9 cross=1 from=37424p to=38780p
.meas tran tq_br1_29 when v(xdut.br1)=0.9 cross=1 from=37424p to=38780p
.meas tran tl_s0_29 when v(xdut.s0)=0.9 cross=last from=37424p to=38780p
.meas tran tf_s0_29 when v(xdut.s0)=0.9 cross=1 from=37424p to=38780p
.meas tran tl_s1_29 when v(xdut.s1)=0.9 cross=last from=37424p to=38780p
.meas tran tf_s1_29 when v(xdut.s1)=0.9 cross=1 from=37424p to=38780p
.meas tran tl_s2_29 when v(xdut.s2)=0.9 cross=last from=37424p to=38780p
.meas tran tf_s2_29 when v(xdut.s2)=0.9 cross=1 from=37424p to=38780p
.meas tran tl_s3_29 when v(xdut.s3)=0.9 cross=last from=37424p to=38780p
.meas tran tf_s3_29 when v(xdut.s3)=0.9 cross=1 from=37424p to=38780p
.meas tran tl_c4_29 when v(xdut.c4)=0.9 cross=last from=37424p to=38780p
.meas tran tf_c4_29 when v(xdut.c4)=0.9 cross=1 from=37424p to=38780p
.meas tran tq_ar0_30 when v(xdut.ar0)=0.9 cross=1 from=38680p to=40036p
.meas tran tq_ar1_30 when v(xdut.ar1)=0.9 cross=1 from=38680p to=40036p
.meas tran tq_br0_30 when v(xdut.br0)=0.9 cross=1 from=38680p to=40036p
.meas tran tq_br1_30 when v(xdut.br1)=0.9 cross=1 from=38680p to=40036p
.meas tran tq_br3_30 when v(xdut.br3)=0.9 cross=1 from=38680p to=40036p
.meas tran tl_s0_30 when v(xdut.s0)=0.9 cross=last from=38680p to=40036p
.meas tran tf_s0_30 when v(xdut.s0)=0.9 cross=1 from=38680p to=40036p
.meas tran tl_s1_30 when v(xdut.s1)=0.9 cross=last from=38680p to=40036p
.meas tran tf_s1_30 when v(xdut.s1)=0.9 cross=1 from=38680p to=40036p
.meas tran tl_s2_30 when v(xdut.s2)=0.9 cross=last from=38680p to=40036p
.meas tran tf_s2_30 when v(xdut.s2)=0.9 cross=1 from=38680p to=40036p
.meas tran tl_s3_30 when v(xdut.s3)=0.9 cross=last from=38680p to=40036p
.meas tran tf_s3_30 when v(xdut.s3)=0.9 cross=1 from=38680p to=40036p
.meas tran tl_c4_30 when v(xdut.c4)=0.9 cross=last from=38680p to=40036p
.meas tran tf_c4_30 when v(xdut.c4)=0.9 cross=1 from=38680p to=40036p
.meas tran tq_ar1_31 when v(xdut.ar1)=0.9 cross=1 from=39936p to=41292p
.meas tran tq_br3_31 when v(xdut.br3)=0.9 cross=1 from=39936p to=41292p
.meas tran tq_cr_31 when v(xdut.cr)=0.9 cross=1 from=39936p to=41292p
.meas tran tl_s0_31 when v(xdut.s0)=0.9 cross=last from=39936p to=41292p
.meas tran tf_s0_31 when v(xdut.s0)=0.9 cross=1 from=39936p to=41292p
.meas tran tl_s1_31 when v(xdut.s1)=0.9 cross=last from=39936p to=41292p
.meas tran tf_s1_31 when v(xdut.s1)=0.9 cross=1 from=39936p to=41292p
.meas tran tl_s2_31 when v(xdut.s2)=0.9 cross=last from=39936p to=41292p
.meas tran tf_s2_31 when v(xdut.s2)=0.9 cross=1 from=39936p to=41292p
.meas tran tl_s3_31 when v(xdut.s3)=0.9 cross=last from=39936p to=41292p
.meas tran tf_s3_31 when v(xdut.s3)=0.9 cross=1 from=39936p to=41292p
.meas tran tl_c4_31 when v(xdut.c4)=0.9 cross=last from=39936p to=41292p
.meas tran tf_c4_31 when v(xdut.c4)=0.9 cross=1 from=39936p to=41292p
.meas tran tq_ar1_32 when v(xdut.ar1)=0.9 cross=1 from=41192p to=42548p
.meas tran tq_ar3_32 when v(xdut.ar3)=0.9 cross=1 from=41192p to=42548p
.meas tran tq_br1_32 when v(xdut.br1)=0.9 cross=1 from=41192p to=42548p
.meas tran tq_br3_32 when v(xdut.br3)=0.9 cross=1 from=41192p to=42548p
.meas tran tl_s0_32 when v(xdut.s0)=0.9 cross=last from=41192p to=42548p
.meas tran tf_s0_32 when v(xdut.s0)=0.9 cross=1 from=41192p to=42548p
.meas tran tl_s1_32 when v(xdut.s1)=0.9 cross=last from=41192p to=42548p
.meas tran tf_s1_32 when v(xdut.s1)=0.9 cross=1 from=41192p to=42548p
.meas tran tl_s2_32 when v(xdut.s2)=0.9 cross=last from=41192p to=42548p
.meas tran tf_s2_32 when v(xdut.s2)=0.9 cross=1 from=41192p to=42548p
.meas tran tl_s3_32 when v(xdut.s3)=0.9 cross=last from=41192p to=42548p
.meas tran tf_s3_32 when v(xdut.s3)=0.9 cross=1 from=41192p to=42548p
.meas tran tl_c4_32 when v(xdut.c4)=0.9 cross=last from=41192p to=42548p
.meas tran tf_c4_32 when v(xdut.c4)=0.9 cross=1 from=41192p to=42548p
.meas tran tq_ar0_33 when v(xdut.ar0)=0.9 cross=1 from=42448p to=43804p
.meas tran tq_ar2_33 when v(xdut.ar2)=0.9 cross=1 from=42448p to=43804p
.meas tran tq_ar3_33 when v(xdut.ar3)=0.9 cross=1 from=42448p to=43804p
.meas tran tq_br1_33 when v(xdut.br1)=0.9 cross=1 from=42448p to=43804p
.meas tran tq_br2_33 when v(xdut.br2)=0.9 cross=1 from=42448p to=43804p
.meas tran tq_br3_33 when v(xdut.br3)=0.9 cross=1 from=42448p to=43804p
.meas tran tl_s0_33 when v(xdut.s0)=0.9 cross=last from=42448p to=43804p
.meas tran tf_s0_33 when v(xdut.s0)=0.9 cross=1 from=42448p to=43804p
.meas tran tl_s1_33 when v(xdut.s1)=0.9 cross=last from=42448p to=43804p
.meas tran tf_s1_33 when v(xdut.s1)=0.9 cross=1 from=42448p to=43804p
.meas tran tl_s2_33 when v(xdut.s2)=0.9 cross=last from=42448p to=43804p
.meas tran tf_s2_33 when v(xdut.s2)=0.9 cross=1 from=42448p to=43804p
.meas tran tl_s3_33 when v(xdut.s3)=0.9 cross=last from=42448p to=43804p
.meas tran tf_s3_33 when v(xdut.s3)=0.9 cross=1 from=42448p to=43804p
.meas tran tl_c4_33 when v(xdut.c4)=0.9 cross=last from=42448p to=43804p
.meas tran tf_c4_33 when v(xdut.c4)=0.9 cross=1 from=42448p to=43804p
.meas tran tq_ar1_34 when v(xdut.ar1)=0.9 cross=1 from=43704p to=45060p
.meas tran tq_ar3_34 when v(xdut.ar3)=0.9 cross=1 from=43704p to=45060p
.meas tran tq_br0_34 when v(xdut.br0)=0.9 cross=1 from=43704p to=45060p
.meas tran tl_s0_34 when v(xdut.s0)=0.9 cross=last from=43704p to=45060p
.meas tran tf_s0_34 when v(xdut.s0)=0.9 cross=1 from=43704p to=45060p
.meas tran tl_s1_34 when v(xdut.s1)=0.9 cross=last from=43704p to=45060p
.meas tran tf_s1_34 when v(xdut.s1)=0.9 cross=1 from=43704p to=45060p
.meas tran tl_s2_34 when v(xdut.s2)=0.9 cross=last from=43704p to=45060p
.meas tran tf_s2_34 when v(xdut.s2)=0.9 cross=1 from=43704p to=45060p
.meas tran tl_s3_34 when v(xdut.s3)=0.9 cross=last from=43704p to=45060p
.meas tran tf_s3_34 when v(xdut.s3)=0.9 cross=1 from=43704p to=45060p
.meas tran tl_c4_34 when v(xdut.c4)=0.9 cross=last from=43704p to=45060p
.meas tran tf_c4_34 when v(xdut.c4)=0.9 cross=1 from=43704p to=45060p
.meas tran tq_ar0_35 when v(xdut.ar0)=0.9 cross=1 from=44960p to=46316p
.meas tran tq_ar2_35 when v(xdut.ar2)=0.9 cross=1 from=44960p to=46316p
.meas tran tq_ar3_35 when v(xdut.ar3)=0.9 cross=1 from=44960p to=46316p
.meas tran tq_br0_35 when v(xdut.br0)=0.9 cross=1 from=44960p to=46316p
.meas tran tq_br1_35 when v(xdut.br1)=0.9 cross=1 from=44960p to=46316p
.meas tran tq_br3_35 when v(xdut.br3)=0.9 cross=1 from=44960p to=46316p
.meas tran tl_s0_35 when v(xdut.s0)=0.9 cross=last from=44960p to=46316p
.meas tran tf_s0_35 when v(xdut.s0)=0.9 cross=1 from=44960p to=46316p
.meas tran tl_s1_35 when v(xdut.s1)=0.9 cross=last from=44960p to=46316p
.meas tran tf_s1_35 when v(xdut.s1)=0.9 cross=1 from=44960p to=46316p
.meas tran tl_s2_35 when v(xdut.s2)=0.9 cross=last from=44960p to=46316p
.meas tran tf_s2_35 when v(xdut.s2)=0.9 cross=1 from=44960p to=46316p
.meas tran tl_s3_35 when v(xdut.s3)=0.9 cross=last from=44960p to=46316p
.meas tran tf_s3_35 when v(xdut.s3)=0.9 cross=1 from=44960p to=46316p
.meas tran tl_c4_35 when v(xdut.c4)=0.9 cross=last from=44960p to=46316p
.meas tran tf_c4_35 when v(xdut.c4)=0.9 cross=1 from=44960p to=46316p
.meas tran tq_ar3_36 when v(xdut.ar3)=0.9 cross=1 from=46216p to=47572p
.meas tran tq_br2_36 when v(xdut.br2)=0.9 cross=1 from=46216p to=47572p
.meas tran tl_s0_36 when v(xdut.s0)=0.9 cross=last from=46216p to=47572p
.meas tran tf_s0_36 when v(xdut.s0)=0.9 cross=1 from=46216p to=47572p
.meas tran tl_s1_36 when v(xdut.s1)=0.9 cross=last from=46216p to=47572p
.meas tran tf_s1_36 when v(xdut.s1)=0.9 cross=1 from=46216p to=47572p
.meas tran tl_s2_36 when v(xdut.s2)=0.9 cross=last from=46216p to=47572p
.meas tran tf_s2_36 when v(xdut.s2)=0.9 cross=1 from=46216p to=47572p
.meas tran tl_s3_36 when v(xdut.s3)=0.9 cross=last from=46216p to=47572p
.meas tran tf_s3_36 when v(xdut.s3)=0.9 cross=1 from=46216p to=47572p
.meas tran tl_c4_36 when v(xdut.c4)=0.9 cross=last from=46216p to=47572p
.meas tran tf_c4_36 when v(xdut.c4)=0.9 cross=1 from=46216p to=47572p
.meas tran tq_ar0_37 when v(xdut.ar0)=0.9 cross=1 from=47472p to=48828p
.meas tran tq_ar1_37 when v(xdut.ar1)=0.9 cross=1 from=47472p to=48828p
.meas tran tq_ar3_37 when v(xdut.ar3)=0.9 cross=1 from=47472p to=48828p
.meas tran tq_br0_37 when v(xdut.br0)=0.9 cross=1 from=47472p to=48828p
.meas tran tq_br2_37 when v(xdut.br2)=0.9 cross=1 from=47472p to=48828p
.meas tran tq_br3_37 when v(xdut.br3)=0.9 cross=1 from=47472p to=48828p
.meas tran tl_s0_37 when v(xdut.s0)=0.9 cross=last from=47472p to=48828p
.meas tran tf_s0_37 when v(xdut.s0)=0.9 cross=1 from=47472p to=48828p
.meas tran tl_s1_37 when v(xdut.s1)=0.9 cross=last from=47472p to=48828p
.meas tran tf_s1_37 when v(xdut.s1)=0.9 cross=1 from=47472p to=48828p
.meas tran tl_s2_37 when v(xdut.s2)=0.9 cross=last from=47472p to=48828p
.meas tran tf_s2_37 when v(xdut.s2)=0.9 cross=1 from=47472p to=48828p
.meas tran tl_s3_37 when v(xdut.s3)=0.9 cross=last from=47472p to=48828p
.meas tran tf_s3_37 when v(xdut.s3)=0.9 cross=1 from=47472p to=48828p
.meas tran tl_c4_37 when v(xdut.c4)=0.9 cross=last from=47472p to=48828p
.meas tran tf_c4_37 when v(xdut.c4)=0.9 cross=1 from=47472p to=48828p
.meas tran tq_ar0_38 when v(xdut.ar0)=0.9 cross=1 from=48728p to=50084p
.meas tran tq_br1_38 when v(xdut.br1)=0.9 cross=1 from=48728p to=50084p
.meas tran tq_br2_38 when v(xdut.br2)=0.9 cross=1 from=48728p to=50084p
.meas tran tq_br3_38 when v(xdut.br3)=0.9 cross=1 from=48728p to=50084p
.meas tran tq_cr_38 when v(xdut.cr)=0.9 cross=1 from=48728p to=50084p
.meas tran tl_s0_38 when v(xdut.s0)=0.9 cross=last from=48728p to=50084p
.meas tran tf_s0_38 when v(xdut.s0)=0.9 cross=1 from=48728p to=50084p
.meas tran tl_s1_38 when v(xdut.s1)=0.9 cross=last from=48728p to=50084p
.meas tran tf_s1_38 when v(xdut.s1)=0.9 cross=1 from=48728p to=50084p
.meas tran tl_s2_38 when v(xdut.s2)=0.9 cross=last from=48728p to=50084p
.meas tran tf_s2_38 when v(xdut.s2)=0.9 cross=1 from=48728p to=50084p
.meas tran tl_s3_38 when v(xdut.s3)=0.9 cross=last from=48728p to=50084p
.meas tran tf_s3_38 when v(xdut.s3)=0.9 cross=1 from=48728p to=50084p
.meas tran tl_c4_38 when v(xdut.c4)=0.9 cross=last from=48728p to=50084p
.meas tran tf_c4_38 when v(xdut.c4)=0.9 cross=1 from=48728p to=50084p
.meas tran tq_ar0_39 when v(xdut.ar0)=0.9 cross=1 from=49984p to=51340p
.meas tran tq_br0_39 when v(xdut.br0)=0.9 cross=1 from=49984p to=51340p
.meas tran tq_br1_39 when v(xdut.br1)=0.9 cross=1 from=49984p to=51340p
.meas tran tq_br3_39 when v(xdut.br3)=0.9 cross=1 from=49984p to=51340p
.meas tran tq_cr_39 when v(xdut.cr)=0.9 cross=1 from=49984p to=51340p
.meas tran tl_s0_39 when v(xdut.s0)=0.9 cross=last from=49984p to=51340p
.meas tran tf_s0_39 when v(xdut.s0)=0.9 cross=1 from=49984p to=51340p
.meas tran tl_s1_39 when v(xdut.s1)=0.9 cross=last from=49984p to=51340p
.meas tran tf_s1_39 when v(xdut.s1)=0.9 cross=1 from=49984p to=51340p
.meas tran tl_s2_39 when v(xdut.s2)=0.9 cross=last from=49984p to=51340p
.meas tran tf_s2_39 when v(xdut.s2)=0.9 cross=1 from=49984p to=51340p
.meas tran tl_s3_39 when v(xdut.s3)=0.9 cross=last from=49984p to=51340p
.meas tran tf_s3_39 when v(xdut.s3)=0.9 cross=1 from=49984p to=51340p
.meas tran tl_c4_39 when v(xdut.c4)=0.9 cross=last from=49984p to=51340p
.meas tran tf_c4_39 when v(xdut.c4)=0.9 cross=1 from=49984p to=51340p
.meas tran tq_ar0_40 when v(xdut.ar0)=0.9 cross=1 from=51240p to=52596p
.meas tran tq_ar2_40 when v(xdut.ar2)=0.9 cross=1 from=51240p to=52596p
.meas tran tq_br0_40 when v(xdut.br0)=0.9 cross=1 from=51240p to=52596p
.meas tran tl_s0_40 when v(xdut.s0)=0.9 cross=last from=51240p to=52596p
.meas tran tf_s0_40 when v(xdut.s0)=0.9 cross=1 from=51240p to=52596p
.meas tran tl_s1_40 when v(xdut.s1)=0.9 cross=last from=51240p to=52596p
.meas tran tf_s1_40 when v(xdut.s1)=0.9 cross=1 from=51240p to=52596p
.meas tran tl_s2_40 when v(xdut.s2)=0.9 cross=last from=51240p to=52596p
.meas tran tf_s2_40 when v(xdut.s2)=0.9 cross=1 from=51240p to=52596p
.meas tran tl_s3_40 when v(xdut.s3)=0.9 cross=last from=51240p to=52596p
.meas tran tf_s3_40 when v(xdut.s3)=0.9 cross=1 from=51240p to=52596p
.meas tran tl_c4_40 when v(xdut.c4)=0.9 cross=last from=51240p to=52596p
.meas tran tf_c4_40 when v(xdut.c4)=0.9 cross=1 from=51240p to=52596p
.meas tran tq_ar0_41 when v(xdut.ar0)=0.9 cross=1 from=52496p to=53852p
.meas tran tq_ar1_41 when v(xdut.ar1)=0.9 cross=1 from=52496p to=53852p
.meas tran tq_ar3_41 when v(xdut.ar3)=0.9 cross=1 from=52496p to=53852p
.meas tran tq_br1_41 when v(xdut.br1)=0.9 cross=1 from=52496p to=53852p
.meas tran tl_s0_41 when v(xdut.s0)=0.9 cross=last from=52496p to=53852p
.meas tran tf_s0_41 when v(xdut.s0)=0.9 cross=1 from=52496p to=53852p
.meas tran tl_s1_41 when v(xdut.s1)=0.9 cross=last from=52496p to=53852p
.meas tran tf_s1_41 when v(xdut.s1)=0.9 cross=1 from=52496p to=53852p
.meas tran tl_s2_41 when v(xdut.s2)=0.9 cross=last from=52496p to=53852p
.meas tran tf_s2_41 when v(xdut.s2)=0.9 cross=1 from=52496p to=53852p
.meas tran tl_s3_41 when v(xdut.s3)=0.9 cross=last from=52496p to=53852p
.meas tran tf_s3_41 when v(xdut.s3)=0.9 cross=1 from=52496p to=53852p
.meas tran tl_c4_41 when v(xdut.c4)=0.9 cross=last from=52496p to=53852p
.meas tran tf_c4_41 when v(xdut.c4)=0.9 cross=1 from=52496p to=53852p
.meas tran tq_ar2_42 when v(xdut.ar2)=0.9 cross=1 from=53752p to=55108p
.meas tran tq_ar3_42 when v(xdut.ar3)=0.9 cross=1 from=53752p to=55108p
.meas tran tq_br0_42 when v(xdut.br0)=0.9 cross=1 from=53752p to=55108p
.meas tran tq_br1_42 when v(xdut.br1)=0.9 cross=1 from=53752p to=55108p
.meas tran tq_br2_42 when v(xdut.br2)=0.9 cross=1 from=53752p to=55108p
.meas tran tq_cr_42 when v(xdut.cr)=0.9 cross=1 from=53752p to=55108p
.meas tran tl_s0_42 when v(xdut.s0)=0.9 cross=last from=53752p to=55108p
.meas tran tf_s0_42 when v(xdut.s0)=0.9 cross=1 from=53752p to=55108p
.meas tran tl_s1_42 when v(xdut.s1)=0.9 cross=last from=53752p to=55108p
.meas tran tf_s1_42 when v(xdut.s1)=0.9 cross=1 from=53752p to=55108p
.meas tran tl_s2_42 when v(xdut.s2)=0.9 cross=last from=53752p to=55108p
.meas tran tf_s2_42 when v(xdut.s2)=0.9 cross=1 from=53752p to=55108p
.meas tran tl_s3_42 when v(xdut.s3)=0.9 cross=last from=53752p to=55108p
.meas tran tf_s3_42 when v(xdut.s3)=0.9 cross=1 from=53752p to=55108p
.meas tran tl_c4_42 when v(xdut.c4)=0.9 cross=last from=53752p to=55108p
.meas tran tf_c4_42 when v(xdut.c4)=0.9 cross=1 from=53752p to=55108p
.meas tran tq_ar3_43 when v(xdut.ar3)=0.9 cross=1 from=55008p to=56364p
.meas tran tq_br2_43 when v(xdut.br2)=0.9 cross=1 from=55008p to=56364p
.meas tran tl_s0_43 when v(xdut.s0)=0.9 cross=last from=55008p to=56364p
.meas tran tf_s0_43 when v(xdut.s0)=0.9 cross=1 from=55008p to=56364p
.meas tran tl_s1_43 when v(xdut.s1)=0.9 cross=last from=55008p to=56364p
.meas tran tf_s1_43 when v(xdut.s1)=0.9 cross=1 from=55008p to=56364p
.meas tran tl_s2_43 when v(xdut.s2)=0.9 cross=last from=55008p to=56364p
.meas tran tf_s2_43 when v(xdut.s2)=0.9 cross=1 from=55008p to=56364p
.meas tran tl_s3_43 when v(xdut.s3)=0.9 cross=last from=55008p to=56364p
.meas tran tf_s3_43 when v(xdut.s3)=0.9 cross=1 from=55008p to=56364p
.meas tran tl_c4_43 when v(xdut.c4)=0.9 cross=last from=55008p to=56364p
.meas tran tf_c4_43 when v(xdut.c4)=0.9 cross=1 from=55008p to=56364p
.meas tran tq_ar0_44 when v(xdut.ar0)=0.9 cross=1 from=56264p to=57620p
.meas tran tq_ar1_44 when v(xdut.ar1)=0.9 cross=1 from=56264p to=57620p
.meas tran tq_ar2_44 when v(xdut.ar2)=0.9 cross=1 from=56264p to=57620p
.meas tran tq_ar3_44 when v(xdut.ar3)=0.9 cross=1 from=56264p to=57620p
.meas tran tq_br0_44 when v(xdut.br0)=0.9 cross=1 from=56264p to=57620p
.meas tran tq_br1_44 when v(xdut.br1)=0.9 cross=1 from=56264p to=57620p
.meas tran tq_br3_44 when v(xdut.br3)=0.9 cross=1 from=56264p to=57620p
.meas tran tq_cr_44 when v(xdut.cr)=0.9 cross=1 from=56264p to=57620p
.meas tran tl_s0_44 when v(xdut.s0)=0.9 cross=last from=56264p to=57620p
.meas tran tf_s0_44 when v(xdut.s0)=0.9 cross=1 from=56264p to=57620p
.meas tran tl_s1_44 when v(xdut.s1)=0.9 cross=last from=56264p to=57620p
.meas tran tf_s1_44 when v(xdut.s1)=0.9 cross=1 from=56264p to=57620p
.meas tran tl_s2_44 when v(xdut.s2)=0.9 cross=last from=56264p to=57620p
.meas tran tf_s2_44 when v(xdut.s2)=0.9 cross=1 from=56264p to=57620p
.meas tran tl_s3_44 when v(xdut.s3)=0.9 cross=last from=56264p to=57620p
.meas tran tf_s3_44 when v(xdut.s3)=0.9 cross=1 from=56264p to=57620p
.meas tran tl_c4_44 when v(xdut.c4)=0.9 cross=last from=56264p to=57620p
.meas tran tf_c4_44 when v(xdut.c4)=0.9 cross=1 from=56264p to=57620p
.meas tran tq_ar1_45 when v(xdut.ar1)=0.9 cross=1 from=57520p to=58876p
.meas tran tq_ar3_45 when v(xdut.ar3)=0.9 cross=1 from=57520p to=58876p
.meas tran tq_br2_45 when v(xdut.br2)=0.9 cross=1 from=57520p to=58876p
.meas tran tq_br3_45 when v(xdut.br3)=0.9 cross=1 from=57520p to=58876p
.meas tran tl_s0_45 when v(xdut.s0)=0.9 cross=last from=57520p to=58876p
.meas tran tf_s0_45 when v(xdut.s0)=0.9 cross=1 from=57520p to=58876p
.meas tran tl_s1_45 when v(xdut.s1)=0.9 cross=last from=57520p to=58876p
.meas tran tf_s1_45 when v(xdut.s1)=0.9 cross=1 from=57520p to=58876p
.meas tran tl_s2_45 when v(xdut.s2)=0.9 cross=last from=57520p to=58876p
.meas tran tf_s2_45 when v(xdut.s2)=0.9 cross=1 from=57520p to=58876p
.meas tran tl_s3_45 when v(xdut.s3)=0.9 cross=last from=57520p to=58876p
.meas tran tf_s3_45 when v(xdut.s3)=0.9 cross=1 from=57520p to=58876p
.meas tran tl_c4_45 when v(xdut.c4)=0.9 cross=last from=57520p to=58876p
.meas tran tf_c4_45 when v(xdut.c4)=0.9 cross=1 from=57520p to=58876p
.meas tran tq_ar0_46 when v(xdut.ar0)=0.9 cross=1 from=58776p to=60132p
.meas tran tq_ar1_46 when v(xdut.ar1)=0.9 cross=1 from=58776p to=60132p
.meas tran tq_br2_46 when v(xdut.br2)=0.9 cross=1 from=58776p to=60132p
.meas tran tq_br3_46 when v(xdut.br3)=0.9 cross=1 from=58776p to=60132p
.meas tran tq_cr_46 when v(xdut.cr)=0.9 cross=1 from=58776p to=60132p
.meas tran tl_s0_46 when v(xdut.s0)=0.9 cross=last from=58776p to=60132p
.meas tran tf_s0_46 when v(xdut.s0)=0.9 cross=1 from=58776p to=60132p
.meas tran tl_s1_46 when v(xdut.s1)=0.9 cross=last from=58776p to=60132p
.meas tran tf_s1_46 when v(xdut.s1)=0.9 cross=1 from=58776p to=60132p
.meas tran tl_s2_46 when v(xdut.s2)=0.9 cross=last from=58776p to=60132p
.meas tran tf_s2_46 when v(xdut.s2)=0.9 cross=1 from=58776p to=60132p
.meas tran tl_s3_46 when v(xdut.s3)=0.9 cross=last from=58776p to=60132p
.meas tran tf_s3_46 when v(xdut.s3)=0.9 cross=1 from=58776p to=60132p
.meas tran tl_c4_46 when v(xdut.c4)=0.9 cross=last from=58776p to=60132p
.meas tran tf_c4_46 when v(xdut.c4)=0.9 cross=1 from=58776p to=60132p
.meas tran tq_ar1_47 when v(xdut.ar1)=0.9 cross=1 from=60032p to=61388p
.meas tran tq_br0_47 when v(xdut.br0)=0.9 cross=1 from=60032p to=61388p
.meas tran tq_cr_47 when v(xdut.cr)=0.9 cross=1 from=60032p to=61388p
.meas tran tl_s0_47 when v(xdut.s0)=0.9 cross=last from=60032p to=61388p
.meas tran tf_s0_47 when v(xdut.s0)=0.9 cross=1 from=60032p to=61388p
.meas tran tl_s1_47 when v(xdut.s1)=0.9 cross=last from=60032p to=61388p
.meas tran tf_s1_47 when v(xdut.s1)=0.9 cross=1 from=60032p to=61388p
.meas tran tl_s2_47 when v(xdut.s2)=0.9 cross=last from=60032p to=61388p
.meas tran tf_s2_47 when v(xdut.s2)=0.9 cross=1 from=60032p to=61388p
.meas tran tl_s3_47 when v(xdut.s3)=0.9 cross=last from=60032p to=61388p
.meas tran tf_s3_47 when v(xdut.s3)=0.9 cross=1 from=60032p to=61388p
.meas tran tl_c4_47 when v(xdut.c4)=0.9 cross=last from=60032p to=61388p
.meas tran tf_c4_47 when v(xdut.c4)=0.9 cross=1 from=60032p to=61388p
.meas tran tq_ar2_48 when v(xdut.ar2)=0.9 cross=1 from=61288p to=62644p
.meas tran tq_br0_48 when v(xdut.br0)=0.9 cross=1 from=61288p to=62644p
.meas tran tq_br3_48 when v(xdut.br3)=0.9 cross=1 from=61288p to=62644p
.meas tran tl_s0_48 when v(xdut.s0)=0.9 cross=last from=61288p to=62644p
.meas tran tf_s0_48 when v(xdut.s0)=0.9 cross=1 from=61288p to=62644p
.meas tran tl_s1_48 when v(xdut.s1)=0.9 cross=last from=61288p to=62644p
.meas tran tf_s1_48 when v(xdut.s1)=0.9 cross=1 from=61288p to=62644p
.meas tran tl_s2_48 when v(xdut.s2)=0.9 cross=last from=61288p to=62644p
.meas tran tf_s2_48 when v(xdut.s2)=0.9 cross=1 from=61288p to=62644p
.meas tran tl_s3_48 when v(xdut.s3)=0.9 cross=last from=61288p to=62644p
.meas tran tf_s3_48 when v(xdut.s3)=0.9 cross=1 from=61288p to=62644p
.meas tran tl_c4_48 when v(xdut.c4)=0.9 cross=last from=61288p to=62644p
.meas tran tf_c4_48 when v(xdut.c4)=0.9 cross=1 from=61288p to=62644p
.meas tran tq_ar0_49 when v(xdut.ar0)=0.9 cross=1 from=62544p to=63900p
.meas tran tq_ar2_49 when v(xdut.ar2)=0.9 cross=1 from=62544p to=63900p
.meas tran tq_br1_49 when v(xdut.br1)=0.9 cross=1 from=62544p to=63900p
.meas tran tq_br3_49 when v(xdut.br3)=0.9 cross=1 from=62544p to=63900p
.meas tran tl_s0_49 when v(xdut.s0)=0.9 cross=last from=62544p to=63900p
.meas tran tf_s0_49 when v(xdut.s0)=0.9 cross=1 from=62544p to=63900p
.meas tran tl_s1_49 when v(xdut.s1)=0.9 cross=last from=62544p to=63900p
.meas tran tf_s1_49 when v(xdut.s1)=0.9 cross=1 from=62544p to=63900p
.meas tran tl_s2_49 when v(xdut.s2)=0.9 cross=last from=62544p to=63900p
.meas tran tf_s2_49 when v(xdut.s2)=0.9 cross=1 from=62544p to=63900p
.meas tran tl_s3_49 when v(xdut.s3)=0.9 cross=last from=62544p to=63900p
.meas tran tf_s3_49 when v(xdut.s3)=0.9 cross=1 from=62544p to=63900p
.meas tran tl_c4_49 when v(xdut.c4)=0.9 cross=last from=62544p to=63900p
.meas tran tf_c4_49 when v(xdut.c4)=0.9 cross=1 from=62544p to=63900p
.meas tran tq_br1_50 when v(xdut.br1)=0.9 cross=1 from=63800p to=65156p
.meas tran tq_br2_50 when v(xdut.br2)=0.9 cross=1 from=63800p to=65156p
.meas tran tq_br3_50 when v(xdut.br3)=0.9 cross=1 from=63800p to=65156p
.meas tran tq_cr_50 when v(xdut.cr)=0.9 cross=1 from=63800p to=65156p
.meas tran tl_s0_50 when v(xdut.s0)=0.9 cross=last from=63800p to=65156p
.meas tran tf_s0_50 when v(xdut.s0)=0.9 cross=1 from=63800p to=65156p
.meas tran tl_s1_50 when v(xdut.s1)=0.9 cross=last from=63800p to=65156p
.meas tran tf_s1_50 when v(xdut.s1)=0.9 cross=1 from=63800p to=65156p
.meas tran tl_s2_50 when v(xdut.s2)=0.9 cross=last from=63800p to=65156p
.meas tran tf_s2_50 when v(xdut.s2)=0.9 cross=1 from=63800p to=65156p
.meas tran tl_s3_50 when v(xdut.s3)=0.9 cross=last from=63800p to=65156p
.meas tran tf_s3_50 when v(xdut.s3)=0.9 cross=1 from=63800p to=65156p
.meas tran tl_c4_50 when v(xdut.c4)=0.9 cross=last from=63800p to=65156p
.meas tran tf_c4_50 when v(xdut.c4)=0.9 cross=1 from=63800p to=65156p
.meas tran tq_ar1_51 when v(xdut.ar1)=0.9 cross=1 from=65056p to=66412p
.meas tran tq_ar2_51 when v(xdut.ar2)=0.9 cross=1 from=65056p to=66412p
.meas tran tq_ar3_51 when v(xdut.ar3)=0.9 cross=1 from=65056p to=66412p
.meas tran tq_br3_51 when v(xdut.br3)=0.9 cross=1 from=65056p to=66412p
.meas tran tl_s0_51 when v(xdut.s0)=0.9 cross=last from=65056p to=66412p
.meas tran tf_s0_51 when v(xdut.s0)=0.9 cross=1 from=65056p to=66412p
.meas tran tl_s1_51 when v(xdut.s1)=0.9 cross=last from=65056p to=66412p
.meas tran tf_s1_51 when v(xdut.s1)=0.9 cross=1 from=65056p to=66412p
.meas tran tl_s2_51 when v(xdut.s2)=0.9 cross=last from=65056p to=66412p
.meas tran tf_s2_51 when v(xdut.s2)=0.9 cross=1 from=65056p to=66412p
.meas tran tl_s3_51 when v(xdut.s3)=0.9 cross=last from=65056p to=66412p
.meas tran tf_s3_51 when v(xdut.s3)=0.9 cross=1 from=65056p to=66412p
.meas tran tl_c4_51 when v(xdut.c4)=0.9 cross=last from=65056p to=66412p
.meas tran tf_c4_51 when v(xdut.c4)=0.9 cross=1 from=65056p to=66412p
.meas tran tq_ar0_52 when v(xdut.ar0)=0.9 cross=1 from=66312p to=67668p
.meas tran tq_br1_52 when v(xdut.br1)=0.9 cross=1 from=66312p to=67668p
.meas tran tq_br2_52 when v(xdut.br2)=0.9 cross=1 from=66312p to=67668p
.meas tran tq_br3_52 when v(xdut.br3)=0.9 cross=1 from=66312p to=67668p
.meas tran tl_s0_52 when v(xdut.s0)=0.9 cross=last from=66312p to=67668p
.meas tran tf_s0_52 when v(xdut.s0)=0.9 cross=1 from=66312p to=67668p
.meas tran tl_s1_52 when v(xdut.s1)=0.9 cross=last from=66312p to=67668p
.meas tran tf_s1_52 when v(xdut.s1)=0.9 cross=1 from=66312p to=67668p
.meas tran tl_s2_52 when v(xdut.s2)=0.9 cross=last from=66312p to=67668p
.meas tran tf_s2_52 when v(xdut.s2)=0.9 cross=1 from=66312p to=67668p
.meas tran tl_s3_52 when v(xdut.s3)=0.9 cross=last from=66312p to=67668p
.meas tran tf_s3_52 when v(xdut.s3)=0.9 cross=1 from=66312p to=67668p
.meas tran tl_c4_52 when v(xdut.c4)=0.9 cross=last from=66312p to=67668p
.meas tran tf_c4_52 when v(xdut.c4)=0.9 cross=1 from=66312p to=67668p
.meas tran tq_ar0_53 when v(xdut.ar0)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_ar2_53 when v(xdut.ar2)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_ar3_53 when v(xdut.ar3)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_br1_53 when v(xdut.br1)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_br3_53 when v(xdut.br3)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_cr_53 when v(xdut.cr)=0.9 cross=1 from=67568p to=68924p
.meas tran tl_s0_53 when v(xdut.s0)=0.9 cross=last from=67568p to=68924p
.meas tran tf_s0_53 when v(xdut.s0)=0.9 cross=1 from=67568p to=68924p
.meas tran tl_s1_53 when v(xdut.s1)=0.9 cross=last from=67568p to=68924p
.meas tran tf_s1_53 when v(xdut.s1)=0.9 cross=1 from=67568p to=68924p
.meas tran tl_s2_53 when v(xdut.s2)=0.9 cross=last from=67568p to=68924p
.meas tran tf_s2_53 when v(xdut.s2)=0.9 cross=1 from=67568p to=68924p
.meas tran tl_s3_53 when v(xdut.s3)=0.9 cross=last from=67568p to=68924p
.meas tran tf_s3_53 when v(xdut.s3)=0.9 cross=1 from=67568p to=68924p
.meas tran tl_c4_53 when v(xdut.c4)=0.9 cross=last from=67568p to=68924p
.meas tran tf_c4_53 when v(xdut.c4)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_ar0_54 when v(xdut.ar0)=0.9 cross=1 from=68824p to=70180p
.meas tran tq_ar1_54 when v(xdut.ar1)=0.9 cross=1 from=68824p to=70180p
.meas tran tq_br0_54 when v(xdut.br0)=0.9 cross=1 from=68824p to=70180p
.meas tran tq_br3_54 when v(xdut.br3)=0.9 cross=1 from=68824p to=70180p
.meas tran tq_cr_54 when v(xdut.cr)=0.9 cross=1 from=68824p to=70180p
.meas tran tl_s0_54 when v(xdut.s0)=0.9 cross=last from=68824p to=70180p
.meas tran tf_s0_54 when v(xdut.s0)=0.9 cross=1 from=68824p to=70180p
.meas tran tl_s1_54 when v(xdut.s1)=0.9 cross=last from=68824p to=70180p
.meas tran tf_s1_54 when v(xdut.s1)=0.9 cross=1 from=68824p to=70180p
.meas tran tl_s2_54 when v(xdut.s2)=0.9 cross=last from=68824p to=70180p
.meas tran tf_s2_54 when v(xdut.s2)=0.9 cross=1 from=68824p to=70180p
.meas tran tl_s3_54 when v(xdut.s3)=0.9 cross=last from=68824p to=70180p
.meas tran tf_s3_54 when v(xdut.s3)=0.9 cross=1 from=68824p to=70180p
.meas tran tl_c4_54 when v(xdut.c4)=0.9 cross=last from=68824p to=70180p
.meas tran tf_c4_54 when v(xdut.c4)=0.9 cross=1 from=68824p to=70180p
.meas tran tq_ar1_55 when v(xdut.ar1)=0.9 cross=1 from=70080p to=71436p
.meas tran tq_br0_55 when v(xdut.br0)=0.9 cross=1 from=70080p to=71436p
.meas tran tq_br2_55 when v(xdut.br2)=0.9 cross=1 from=70080p to=71436p
.meas tran tq_br3_55 when v(xdut.br3)=0.9 cross=1 from=70080p to=71436p
.meas tran tq_cr_55 when v(xdut.cr)=0.9 cross=1 from=70080p to=71436p
.meas tran tl_s0_55 when v(xdut.s0)=0.9 cross=last from=70080p to=71436p
.meas tran tf_s0_55 when v(xdut.s0)=0.9 cross=1 from=70080p to=71436p
.meas tran tl_s1_55 when v(xdut.s1)=0.9 cross=last from=70080p to=71436p
.meas tran tf_s1_55 when v(xdut.s1)=0.9 cross=1 from=70080p to=71436p
.meas tran tl_s2_55 when v(xdut.s2)=0.9 cross=last from=70080p to=71436p
.meas tran tf_s2_55 when v(xdut.s2)=0.9 cross=1 from=70080p to=71436p
.meas tran tl_s3_55 when v(xdut.s3)=0.9 cross=last from=70080p to=71436p
.meas tran tf_s3_55 when v(xdut.s3)=0.9 cross=1 from=70080p to=71436p
.meas tran tl_c4_55 when v(xdut.c4)=0.9 cross=last from=70080p to=71436p
.meas tran tf_c4_55 when v(xdut.c4)=0.9 cross=1 from=70080p to=71436p
.meas tran tq_ar1_56 when v(xdut.ar1)=0.9 cross=1 from=71336p to=72692p
.meas tran tq_ar2_56 when v(xdut.ar2)=0.9 cross=1 from=71336p to=72692p
.meas tran tq_ar3_56 when v(xdut.ar3)=0.9 cross=1 from=71336p to=72692p
.meas tran tq_br0_56 when v(xdut.br0)=0.9 cross=1 from=71336p to=72692p
.meas tran tq_br1_56 when v(xdut.br1)=0.9 cross=1 from=71336p to=72692p
.meas tran tq_br2_56 when v(xdut.br2)=0.9 cross=1 from=71336p to=72692p
.meas tran tq_br3_56 when v(xdut.br3)=0.9 cross=1 from=71336p to=72692p
.meas tran tq_cr_56 when v(xdut.cr)=0.9 cross=1 from=71336p to=72692p
.meas tran tl_s0_56 when v(xdut.s0)=0.9 cross=last from=71336p to=72692p
.meas tran tf_s0_56 when v(xdut.s0)=0.9 cross=1 from=71336p to=72692p
.meas tran tl_s1_56 when v(xdut.s1)=0.9 cross=last from=71336p to=72692p
.meas tran tf_s1_56 when v(xdut.s1)=0.9 cross=1 from=71336p to=72692p
.meas tran tl_s2_56 when v(xdut.s2)=0.9 cross=last from=71336p to=72692p
.meas tran tf_s2_56 when v(xdut.s2)=0.9 cross=1 from=71336p to=72692p
.meas tran tl_s3_56 when v(xdut.s3)=0.9 cross=last from=71336p to=72692p
.meas tran tf_s3_56 when v(xdut.s3)=0.9 cross=1 from=71336p to=72692p
.meas tran tl_c4_56 when v(xdut.c4)=0.9 cross=last from=71336p to=72692p
.meas tran tf_c4_56 when v(xdut.c4)=0.9 cross=1 from=71336p to=72692p
.meas tran tq_ar0_57 when v(xdut.ar0)=0.9 cross=1 from=72592p to=73948p
.meas tran tq_ar3_57 when v(xdut.ar3)=0.9 cross=1 from=72592p to=73948p
.meas tran tq_br1_57 when v(xdut.br1)=0.9 cross=1 from=72592p to=73948p
.meas tran tq_cr_57 when v(xdut.cr)=0.9 cross=1 from=72592p to=73948p
.meas tran tl_s0_57 when v(xdut.s0)=0.9 cross=last from=72592p to=73948p
.meas tran tf_s0_57 when v(xdut.s0)=0.9 cross=1 from=72592p to=73948p
.meas tran tl_s1_57 when v(xdut.s1)=0.9 cross=last from=72592p to=73948p
.meas tran tf_s1_57 when v(xdut.s1)=0.9 cross=1 from=72592p to=73948p
.meas tran tl_s2_57 when v(xdut.s2)=0.9 cross=last from=72592p to=73948p
.meas tran tf_s2_57 when v(xdut.s2)=0.9 cross=1 from=72592p to=73948p
.meas tran tl_s3_57 when v(xdut.s3)=0.9 cross=last from=72592p to=73948p
.meas tran tf_s3_57 when v(xdut.s3)=0.9 cross=1 from=72592p to=73948p
.meas tran tl_c4_57 when v(xdut.c4)=0.9 cross=last from=72592p to=73948p
.meas tran tf_c4_57 when v(xdut.c4)=0.9 cross=1 from=72592p to=73948p
.meas tran tq_ar3_58 when v(xdut.ar3)=0.9 cross=1 from=73848p to=75204p
.meas tran tq_br1_58 when v(xdut.br1)=0.9 cross=1 from=73848p to=75204p
.meas tran tq_br2_58 when v(xdut.br2)=0.9 cross=1 from=73848p to=75204p
.meas tran tq_cr_58 when v(xdut.cr)=0.9 cross=1 from=73848p to=75204p
.meas tran tl_s0_58 when v(xdut.s0)=0.9 cross=last from=73848p to=75204p
.meas tran tf_s0_58 when v(xdut.s0)=0.9 cross=1 from=73848p to=75204p
.meas tran tl_s1_58 when v(xdut.s1)=0.9 cross=last from=73848p to=75204p
.meas tran tf_s1_58 when v(xdut.s1)=0.9 cross=1 from=73848p to=75204p
.meas tran tl_s2_58 when v(xdut.s2)=0.9 cross=last from=73848p to=75204p
.meas tran tf_s2_58 when v(xdut.s2)=0.9 cross=1 from=73848p to=75204p
.meas tran tl_s3_58 when v(xdut.s3)=0.9 cross=last from=73848p to=75204p
.meas tran tf_s3_58 when v(xdut.s3)=0.9 cross=1 from=73848p to=75204p
.meas tran tl_c4_58 when v(xdut.c4)=0.9 cross=last from=73848p to=75204p
.meas tran tf_c4_58 when v(xdut.c4)=0.9 cross=1 from=73848p to=75204p
.meas tran tq_ar0_59 when v(xdut.ar0)=0.9 cross=1 from=75104p to=76460p
.meas tran tq_ar1_59 when v(xdut.ar1)=0.9 cross=1 from=75104p to=76460p
.meas tran tq_br1_59 when v(xdut.br1)=0.9 cross=1 from=75104p to=76460p
.meas tran tq_br2_59 when v(xdut.br2)=0.9 cross=1 from=75104p to=76460p
.meas tran tq_cr_59 when v(xdut.cr)=0.9 cross=1 from=75104p to=76460p
.meas tran tl_s0_59 when v(xdut.s0)=0.9 cross=last from=75104p to=76460p
.meas tran tf_s0_59 when v(xdut.s0)=0.9 cross=1 from=75104p to=76460p
.meas tran tl_s1_59 when v(xdut.s1)=0.9 cross=last from=75104p to=76460p
.meas tran tf_s1_59 when v(xdut.s1)=0.9 cross=1 from=75104p to=76460p
.meas tran tl_s2_59 when v(xdut.s2)=0.9 cross=last from=75104p to=76460p
.meas tran tf_s2_59 when v(xdut.s2)=0.9 cross=1 from=75104p to=76460p
.meas tran tl_s3_59 when v(xdut.s3)=0.9 cross=last from=75104p to=76460p
.meas tran tf_s3_59 when v(xdut.s3)=0.9 cross=1 from=75104p to=76460p
.meas tran tl_c4_59 when v(xdut.c4)=0.9 cross=last from=75104p to=76460p
.meas tran tf_c4_59 when v(xdut.c4)=0.9 cross=1 from=75104p to=76460p
.meas tran tq_ar0_60 when v(xdut.ar0)=0.9 cross=1 from=76360p to=77716p
.meas tran tq_ar2_60 when v(xdut.ar2)=0.9 cross=1 from=76360p to=77716p
.meas tran tq_ar3_60 when v(xdut.ar3)=0.9 cross=1 from=76360p to=77716p
.meas tran tq_br0_60 when v(xdut.br0)=0.9 cross=1 from=76360p to=77716p
.meas tran tq_br1_60 when v(xdut.br1)=0.9 cross=1 from=76360p to=77716p
.meas tran tq_cr_60 when v(xdut.cr)=0.9 cross=1 from=76360p to=77716p
.meas tran tl_s0_60 when v(xdut.s0)=0.9 cross=last from=76360p to=77716p
.meas tran tf_s0_60 when v(xdut.s0)=0.9 cross=1 from=76360p to=77716p
.meas tran tl_s1_60 when v(xdut.s1)=0.9 cross=last from=76360p to=77716p
.meas tran tf_s1_60 when v(xdut.s1)=0.9 cross=1 from=76360p to=77716p
.meas tran tl_s2_60 when v(xdut.s2)=0.9 cross=last from=76360p to=77716p
.meas tran tf_s2_60 when v(xdut.s2)=0.9 cross=1 from=76360p to=77716p
.meas tran tl_s3_60 when v(xdut.s3)=0.9 cross=last from=76360p to=77716p
.meas tran tf_s3_60 when v(xdut.s3)=0.9 cross=1 from=76360p to=77716p
.meas tran tl_c4_60 when v(xdut.c4)=0.9 cross=last from=76360p to=77716p
.meas tran tf_c4_60 when v(xdut.c4)=0.9 cross=1 from=76360p to=77716p
.meas tran tq_ar1_61 when v(xdut.ar1)=0.9 cross=1 from=77616p to=78972p
.meas tran tq_ar3_61 when v(xdut.ar3)=0.9 cross=1 from=77616p to=78972p
.meas tran tq_br0_61 when v(xdut.br0)=0.9 cross=1 from=77616p to=78972p
.meas tran tq_cr_61 when v(xdut.cr)=0.9 cross=1 from=77616p to=78972p
.meas tran tl_s0_61 when v(xdut.s0)=0.9 cross=last from=77616p to=78972p
.meas tran tf_s0_61 when v(xdut.s0)=0.9 cross=1 from=77616p to=78972p
.meas tran tl_s1_61 when v(xdut.s1)=0.9 cross=last from=77616p to=78972p
.meas tran tf_s1_61 when v(xdut.s1)=0.9 cross=1 from=77616p to=78972p
.meas tran tl_s2_61 when v(xdut.s2)=0.9 cross=last from=77616p to=78972p
.meas tran tf_s2_61 when v(xdut.s2)=0.9 cross=1 from=77616p to=78972p
.meas tran tl_s3_61 when v(xdut.s3)=0.9 cross=last from=77616p to=78972p
.meas tran tf_s3_61 when v(xdut.s3)=0.9 cross=1 from=77616p to=78972p
.meas tran tl_c4_61 when v(xdut.c4)=0.9 cross=last from=77616p to=78972p
.meas tran tf_c4_61 when v(xdut.c4)=0.9 cross=1 from=77616p to=78972p
.meas tran tq_ar3_62 when v(xdut.ar3)=0.9 cross=1 from=78872p to=80228p
.meas tran tq_cr_62 when v(xdut.cr)=0.9 cross=1 from=78872p to=80228p
.meas tran tl_s0_62 when v(xdut.s0)=0.9 cross=last from=78872p to=80228p
.meas tran tf_s0_62 when v(xdut.s0)=0.9 cross=1 from=78872p to=80228p
.meas tran tl_s1_62 when v(xdut.s1)=0.9 cross=last from=78872p to=80228p
.meas tran tf_s1_62 when v(xdut.s1)=0.9 cross=1 from=78872p to=80228p
.meas tran tl_s2_62 when v(xdut.s2)=0.9 cross=last from=78872p to=80228p
.meas tran tf_s2_62 when v(xdut.s2)=0.9 cross=1 from=78872p to=80228p
.meas tran tl_s3_62 when v(xdut.s3)=0.9 cross=last from=78872p to=80228p
.meas tran tf_s3_62 when v(xdut.s3)=0.9 cross=1 from=78872p to=80228p
.meas tran tl_c4_62 when v(xdut.c4)=0.9 cross=last from=78872p to=80228p
.meas tran tf_c4_62 when v(xdut.c4)=0.9 cross=1 from=78872p to=80228p
.meas tran tq_br0_63 when v(xdut.br0)=0.9 cross=1 from=80128p to=81484p
.meas tran tq_br1_63 when v(xdut.br1)=0.9 cross=1 from=80128p to=81484p
.meas tran tq_cr_63 when v(xdut.cr)=0.9 cross=1 from=80128p to=81484p
.meas tran tl_s0_63 when v(xdut.s0)=0.9 cross=last from=80128p to=81484p
.meas tran tf_s0_63 when v(xdut.s0)=0.9 cross=1 from=80128p to=81484p
.meas tran tl_s1_63 when v(xdut.s1)=0.9 cross=last from=80128p to=81484p
.meas tran tf_s1_63 when v(xdut.s1)=0.9 cross=1 from=80128p to=81484p
.meas tran tl_s2_63 when v(xdut.s2)=0.9 cross=last from=80128p to=81484p
.meas tran tf_s2_63 when v(xdut.s2)=0.9 cross=1 from=80128p to=81484p
.meas tran tl_s3_63 when v(xdut.s3)=0.9 cross=last from=80128p to=81484p
.meas tran tf_s3_63 when v(xdut.s3)=0.9 cross=1 from=80128p to=81484p
.meas tran tl_c4_63 when v(xdut.c4)=0.9 cross=last from=80128p to=81484p
.meas tran tf_c4_63 when v(xdut.c4)=0.9 cross=1 from=80128p to=81484p
.meas tran tq_ar1_64 when v(xdut.ar1)=0.9 cross=1 from=81384p to=82740p
.meas tran tq_ar3_64 when v(xdut.ar3)=0.9 cross=1 from=81384p to=82740p
.meas tran tq_br0_64 when v(xdut.br0)=0.9 cross=1 from=81384p to=82740p
.meas tran tq_br2_64 when v(xdut.br2)=0.9 cross=1 from=81384p to=82740p
.meas tran tl_s0_64 when v(xdut.s0)=0.9 cross=last from=81384p to=82740p
.meas tran tf_s0_64 when v(xdut.s0)=0.9 cross=1 from=81384p to=82740p
.meas tran tl_s1_64 when v(xdut.s1)=0.9 cross=last from=81384p to=82740p
.meas tran tf_s1_64 when v(xdut.s1)=0.9 cross=1 from=81384p to=82740p
.meas tran tl_s2_64 when v(xdut.s2)=0.9 cross=last from=81384p to=82740p
.meas tran tf_s2_64 when v(xdut.s2)=0.9 cross=1 from=81384p to=82740p
.meas tran tl_s3_64 when v(xdut.s3)=0.9 cross=last from=81384p to=82740p
.meas tran tf_s3_64 when v(xdut.s3)=0.9 cross=1 from=81384p to=82740p
.meas tran tl_c4_64 when v(xdut.c4)=0.9 cross=last from=81384p to=82740p
.meas tran tf_c4_64 when v(xdut.c4)=0.9 cross=1 from=81384p to=82740p
.meas tran tq_ar2_65 when v(xdut.ar2)=0.9 cross=1 from=82640p to=83996p
.meas tran tq_br1_65 when v(xdut.br1)=0.9 cross=1 from=82640p to=83996p
.meas tran tq_cr_65 when v(xdut.cr)=0.9 cross=1 from=82640p to=83996p
.meas tran tl_s0_65 when v(xdut.s0)=0.9 cross=last from=82640p to=83996p
.meas tran tf_s0_65 when v(xdut.s0)=0.9 cross=1 from=82640p to=83996p
.meas tran tl_s1_65 when v(xdut.s1)=0.9 cross=last from=82640p to=83996p
.meas tran tf_s1_65 when v(xdut.s1)=0.9 cross=1 from=82640p to=83996p
.meas tran tl_s2_65 when v(xdut.s2)=0.9 cross=last from=82640p to=83996p
.meas tran tf_s2_65 when v(xdut.s2)=0.9 cross=1 from=82640p to=83996p
.meas tran tl_s3_65 when v(xdut.s3)=0.9 cross=last from=82640p to=83996p
.meas tran tf_s3_65 when v(xdut.s3)=0.9 cross=1 from=82640p to=83996p
.meas tran tl_c4_65 when v(xdut.c4)=0.9 cross=last from=82640p to=83996p
.meas tran tf_c4_65 when v(xdut.c4)=0.9 cross=1 from=82640p to=83996p
.meas tran tq_ar1_66 when v(xdut.ar1)=0.9 cross=1 from=83896p to=85252p
.meas tran tq_ar2_66 when v(xdut.ar2)=0.9 cross=1 from=83896p to=85252p
.meas tran tq_ar3_66 when v(xdut.ar3)=0.9 cross=1 from=83896p to=85252p
.meas tran tq_br0_66 when v(xdut.br0)=0.9 cross=1 from=83896p to=85252p
.meas tran tq_br2_66 when v(xdut.br2)=0.9 cross=1 from=83896p to=85252p
.meas tran tl_s0_66 when v(xdut.s0)=0.9 cross=last from=83896p to=85252p
.meas tran tf_s0_66 when v(xdut.s0)=0.9 cross=1 from=83896p to=85252p
.meas tran tl_s1_66 when v(xdut.s1)=0.9 cross=last from=83896p to=85252p
.meas tran tf_s1_66 when v(xdut.s1)=0.9 cross=1 from=83896p to=85252p
.meas tran tl_s2_66 when v(xdut.s2)=0.9 cross=last from=83896p to=85252p
.meas tran tf_s2_66 when v(xdut.s2)=0.9 cross=1 from=83896p to=85252p
.meas tran tl_s3_66 when v(xdut.s3)=0.9 cross=last from=83896p to=85252p
.meas tran tf_s3_66 when v(xdut.s3)=0.9 cross=1 from=83896p to=85252p
.meas tran tl_c4_66 when v(xdut.c4)=0.9 cross=last from=83896p to=85252p
.meas tran tf_c4_66 when v(xdut.c4)=0.9 cross=1 from=83896p to=85252p
.meas tran tq_ar0_67 when v(xdut.ar0)=0.9 cross=1 from=85152p to=86508p
.meas tran tq_ar2_67 when v(xdut.ar2)=0.9 cross=1 from=85152p to=86508p
.meas tran tq_ar3_67 when v(xdut.ar3)=0.9 cross=1 from=85152p to=86508p
.meas tran tq_br0_67 when v(xdut.br0)=0.9 cross=1 from=85152p to=86508p
.meas tran tq_cr_67 when v(xdut.cr)=0.9 cross=1 from=85152p to=86508p
.meas tran tl_s0_67 when v(xdut.s0)=0.9 cross=last from=85152p to=86508p
.meas tran tf_s0_67 when v(xdut.s0)=0.9 cross=1 from=85152p to=86508p
.meas tran tl_s1_67 when v(xdut.s1)=0.9 cross=last from=85152p to=86508p
.meas tran tf_s1_67 when v(xdut.s1)=0.9 cross=1 from=85152p to=86508p
.meas tran tl_s2_67 when v(xdut.s2)=0.9 cross=last from=85152p to=86508p
.meas tran tf_s2_67 when v(xdut.s2)=0.9 cross=1 from=85152p to=86508p
.meas tran tl_s3_67 when v(xdut.s3)=0.9 cross=last from=85152p to=86508p
.meas tran tf_s3_67 when v(xdut.s3)=0.9 cross=1 from=85152p to=86508p
.meas tran tl_c4_67 when v(xdut.c4)=0.9 cross=last from=85152p to=86508p
.meas tran tf_c4_67 when v(xdut.c4)=0.9 cross=1 from=85152p to=86508p
.meas tran tq_ar1_68 when v(xdut.ar1)=0.9 cross=1 from=86408p to=87764p
.meas tran tq_ar2_68 when v(xdut.ar2)=0.9 cross=1 from=86408p to=87764p
.meas tran tq_br2_68 when v(xdut.br2)=0.9 cross=1 from=86408p to=87764p
.meas tran tq_cr_68 when v(xdut.cr)=0.9 cross=1 from=86408p to=87764p
.meas tran tl_s0_68 when v(xdut.s0)=0.9 cross=last from=86408p to=87764p
.meas tran tf_s0_68 when v(xdut.s0)=0.9 cross=1 from=86408p to=87764p
.meas tran tl_s1_68 when v(xdut.s1)=0.9 cross=last from=86408p to=87764p
.meas tran tf_s1_68 when v(xdut.s1)=0.9 cross=1 from=86408p to=87764p
.meas tran tl_s2_68 when v(xdut.s2)=0.9 cross=last from=86408p to=87764p
.meas tran tf_s2_68 when v(xdut.s2)=0.9 cross=1 from=86408p to=87764p
.meas tran tl_s3_68 when v(xdut.s3)=0.9 cross=last from=86408p to=87764p
.meas tran tf_s3_68 when v(xdut.s3)=0.9 cross=1 from=86408p to=87764p
.meas tran tl_c4_68 when v(xdut.c4)=0.9 cross=last from=86408p to=87764p
.meas tran tf_c4_68 when v(xdut.c4)=0.9 cross=1 from=86408p to=87764p
.meas tran tq_ar1_69 when v(xdut.ar1)=0.9 cross=1 from=87664p to=89020p
.meas tran tq_ar3_69 when v(xdut.ar3)=0.9 cross=1 from=87664p to=89020p
.meas tran tq_cr_69 when v(xdut.cr)=0.9 cross=1 from=87664p to=89020p
.meas tran tl_s0_69 when v(xdut.s0)=0.9 cross=last from=87664p to=89020p
.meas tran tf_s0_69 when v(xdut.s0)=0.9 cross=1 from=87664p to=89020p
.meas tran tl_s1_69 when v(xdut.s1)=0.9 cross=last from=87664p to=89020p
.meas tran tf_s1_69 when v(xdut.s1)=0.9 cross=1 from=87664p to=89020p
.meas tran tl_s2_69 when v(xdut.s2)=0.9 cross=last from=87664p to=89020p
.meas tran tf_s2_69 when v(xdut.s2)=0.9 cross=1 from=87664p to=89020p
.meas tran tl_s3_69 when v(xdut.s3)=0.9 cross=last from=87664p to=89020p
.meas tran tf_s3_69 when v(xdut.s3)=0.9 cross=1 from=87664p to=89020p
.meas tran tl_c4_69 when v(xdut.c4)=0.9 cross=last from=87664p to=89020p
.meas tran tf_c4_69 when v(xdut.c4)=0.9 cross=1 from=87664p to=89020p
.meas tran tq_ar0_70 when v(xdut.ar0)=0.9 cross=1 from=88920p to=90276p
.meas tran tq_ar1_70 when v(xdut.ar1)=0.9 cross=1 from=88920p to=90276p
.meas tran tq_ar2_70 when v(xdut.ar2)=0.9 cross=1 from=88920p to=90276p
.meas tran tq_br0_70 when v(xdut.br0)=0.9 cross=1 from=88920p to=90276p
.meas tran tq_br1_70 when v(xdut.br1)=0.9 cross=1 from=88920p to=90276p
.meas tran tq_br2_70 when v(xdut.br2)=0.9 cross=1 from=88920p to=90276p
.meas tran tl_s0_70 when v(xdut.s0)=0.9 cross=last from=88920p to=90276p
.meas tran tf_s0_70 when v(xdut.s0)=0.9 cross=1 from=88920p to=90276p
.meas tran tl_s1_70 when v(xdut.s1)=0.9 cross=last from=88920p to=90276p
.meas tran tf_s1_70 when v(xdut.s1)=0.9 cross=1 from=88920p to=90276p
.meas tran tl_s2_70 when v(xdut.s2)=0.9 cross=last from=88920p to=90276p
.meas tran tf_s2_70 when v(xdut.s2)=0.9 cross=1 from=88920p to=90276p
.meas tran tl_s3_70 when v(xdut.s3)=0.9 cross=last from=88920p to=90276p
.meas tran tf_s3_70 when v(xdut.s3)=0.9 cross=1 from=88920p to=90276p
.meas tran tl_c4_70 when v(xdut.c4)=0.9 cross=last from=88920p to=90276p
.meas tran tf_c4_70 when v(xdut.c4)=0.9 cross=1 from=88920p to=90276p
.meas tran tq_ar2_71 when v(xdut.ar2)=0.9 cross=1 from=90176p to=91532p
.meas tran tq_br2_71 when v(xdut.br2)=0.9 cross=1 from=90176p to=91532p
.meas tran tl_s0_71 when v(xdut.s0)=0.9 cross=last from=90176p to=91532p
.meas tran tf_s0_71 when v(xdut.s0)=0.9 cross=1 from=90176p to=91532p
.meas tran tl_s1_71 when v(xdut.s1)=0.9 cross=last from=90176p to=91532p
.meas tran tf_s1_71 when v(xdut.s1)=0.9 cross=1 from=90176p to=91532p
.meas tran tl_s2_71 when v(xdut.s2)=0.9 cross=last from=90176p to=91532p
.meas tran tf_s2_71 when v(xdut.s2)=0.9 cross=1 from=90176p to=91532p
.meas tran tl_s3_71 when v(xdut.s3)=0.9 cross=last from=90176p to=91532p
.meas tran tf_s3_71 when v(xdut.s3)=0.9 cross=1 from=90176p to=91532p
.meas tran tl_c4_71 when v(xdut.c4)=0.9 cross=last from=90176p to=91532p
.meas tran tf_c4_71 when v(xdut.c4)=0.9 cross=1 from=90176p to=91532p
.meas tran tq_br0_72 when v(xdut.br0)=0.9 cross=1 from=91432p to=92788p
.meas tran tq_br1_72 when v(xdut.br1)=0.9 cross=1 from=91432p to=92788p
.meas tran tq_br2_72 when v(xdut.br2)=0.9 cross=1 from=91432p to=92788p
.meas tran tq_br3_72 when v(xdut.br3)=0.9 cross=1 from=91432p to=92788p
.meas tran tl_s0_72 when v(xdut.s0)=0.9 cross=last from=91432p to=92788p
.meas tran tf_s0_72 when v(xdut.s0)=0.9 cross=1 from=91432p to=92788p
.meas tran tl_s1_72 when v(xdut.s1)=0.9 cross=last from=91432p to=92788p
.meas tran tf_s1_72 when v(xdut.s1)=0.9 cross=1 from=91432p to=92788p
.meas tran tl_s2_72 when v(xdut.s2)=0.9 cross=last from=91432p to=92788p
.meas tran tf_s2_72 when v(xdut.s2)=0.9 cross=1 from=91432p to=92788p
.meas tran tl_s3_72 when v(xdut.s3)=0.9 cross=last from=91432p to=92788p
.meas tran tf_s3_72 when v(xdut.s3)=0.9 cross=1 from=91432p to=92788p
.meas tran tl_c4_72 when v(xdut.c4)=0.9 cross=last from=91432p to=92788p
.meas tran tf_c4_72 when v(xdut.c4)=0.9 cross=1 from=91432p to=92788p
.meas tran tq_ar0_73 when v(xdut.ar0)=0.9 cross=1 from=92688p to=94044p
.meas tran tq_ar3_73 when v(xdut.ar3)=0.9 cross=1 from=92688p to=94044p
.meas tran tq_br0_73 when v(xdut.br0)=0.9 cross=1 from=92688p to=94044p
.meas tran tq_br1_73 when v(xdut.br1)=0.9 cross=1 from=92688p to=94044p
.meas tran tq_cr_73 when v(xdut.cr)=0.9 cross=1 from=92688p to=94044p
.meas tran tl_s0_73 when v(xdut.s0)=0.9 cross=last from=92688p to=94044p
.meas tran tf_s0_73 when v(xdut.s0)=0.9 cross=1 from=92688p to=94044p
.meas tran tl_s1_73 when v(xdut.s1)=0.9 cross=last from=92688p to=94044p
.meas tran tf_s1_73 when v(xdut.s1)=0.9 cross=1 from=92688p to=94044p
.meas tran tl_s2_73 when v(xdut.s2)=0.9 cross=last from=92688p to=94044p
.meas tran tf_s2_73 when v(xdut.s2)=0.9 cross=1 from=92688p to=94044p
.meas tran tl_s3_73 when v(xdut.s3)=0.9 cross=last from=92688p to=94044p
.meas tran tf_s3_73 when v(xdut.s3)=0.9 cross=1 from=92688p to=94044p
.meas tran tl_c4_73 when v(xdut.c4)=0.9 cross=last from=92688p to=94044p
.meas tran tf_c4_73 when v(xdut.c4)=0.9 cross=1 from=92688p to=94044p
.meas tran tq_ar3_74 when v(xdut.ar3)=0.9 cross=1 from=93944p to=95300p
.meas tran tq_br0_74 when v(xdut.br0)=0.9 cross=1 from=93944p to=95300p
.meas tran tq_br1_74 when v(xdut.br1)=0.9 cross=1 from=93944p to=95300p
.meas tran tq_cr_74 when v(xdut.cr)=0.9 cross=1 from=93944p to=95300p
.meas tran tl_s0_74 when v(xdut.s0)=0.9 cross=last from=93944p to=95300p
.meas tran tf_s0_74 when v(xdut.s0)=0.9 cross=1 from=93944p to=95300p
.meas tran tl_s1_74 when v(xdut.s1)=0.9 cross=last from=93944p to=95300p
.meas tran tf_s1_74 when v(xdut.s1)=0.9 cross=1 from=93944p to=95300p
.meas tran tl_s2_74 when v(xdut.s2)=0.9 cross=last from=93944p to=95300p
.meas tran tf_s2_74 when v(xdut.s2)=0.9 cross=1 from=93944p to=95300p
.meas tran tl_s3_74 when v(xdut.s3)=0.9 cross=last from=93944p to=95300p
.meas tran tf_s3_74 when v(xdut.s3)=0.9 cross=1 from=93944p to=95300p
.meas tran tl_c4_74 when v(xdut.c4)=0.9 cross=last from=93944p to=95300p
.meas tran tf_c4_74 when v(xdut.c4)=0.9 cross=1 from=93944p to=95300p
.meas tran tq_ar0_75 when v(xdut.ar0)=0.9 cross=1 from=95200p to=96556p
.meas tran tq_ar1_75 when v(xdut.ar1)=0.9 cross=1 from=95200p to=96556p
.meas tran tq_br2_75 when v(xdut.br2)=0.9 cross=1 from=95200p to=96556p
.meas tran tq_cr_75 when v(xdut.cr)=0.9 cross=1 from=95200p to=96556p
.meas tran tl_s0_75 when v(xdut.s0)=0.9 cross=last from=95200p to=96556p
.meas tran tf_s0_75 when v(xdut.s0)=0.9 cross=1 from=95200p to=96556p
.meas tran tl_s1_75 when v(xdut.s1)=0.9 cross=last from=95200p to=96556p
.meas tran tf_s1_75 when v(xdut.s1)=0.9 cross=1 from=95200p to=96556p
.meas tran tl_s2_75 when v(xdut.s2)=0.9 cross=last from=95200p to=96556p
.meas tran tf_s2_75 when v(xdut.s2)=0.9 cross=1 from=95200p to=96556p
.meas tran tl_s3_75 when v(xdut.s3)=0.9 cross=last from=95200p to=96556p
.meas tran tf_s3_75 when v(xdut.s3)=0.9 cross=1 from=95200p to=96556p
.meas tran tl_c4_75 when v(xdut.c4)=0.9 cross=last from=95200p to=96556p
.meas tran tf_c4_75 when v(xdut.c4)=0.9 cross=1 from=95200p to=96556p
.meas tran tq_ar1_76 when v(xdut.ar1)=0.9 cross=1 from=96456p to=97812p
.meas tran tq_ar2_76 when v(xdut.ar2)=0.9 cross=1 from=96456p to=97812p
.meas tran tq_ar3_76 when v(xdut.ar3)=0.9 cross=1 from=96456p to=97812p
.meas tran tq_br0_76 when v(xdut.br0)=0.9 cross=1 from=96456p to=97812p
.meas tran tq_cr_76 when v(xdut.cr)=0.9 cross=1 from=96456p to=97812p
.meas tran tl_s0_76 when v(xdut.s0)=0.9 cross=last from=96456p to=97812p
.meas tran tf_s0_76 when v(xdut.s0)=0.9 cross=1 from=96456p to=97812p
.meas tran tl_s1_76 when v(xdut.s1)=0.9 cross=last from=96456p to=97812p
.meas tran tf_s1_76 when v(xdut.s1)=0.9 cross=1 from=96456p to=97812p
.meas tran tl_s2_76 when v(xdut.s2)=0.9 cross=last from=96456p to=97812p
.meas tran tf_s2_76 when v(xdut.s2)=0.9 cross=1 from=96456p to=97812p
.meas tran tl_s3_76 when v(xdut.s3)=0.9 cross=last from=96456p to=97812p
.meas tran tf_s3_76 when v(xdut.s3)=0.9 cross=1 from=96456p to=97812p
.meas tran tl_c4_76 when v(xdut.c4)=0.9 cross=last from=96456p to=97812p
.meas tran tf_c4_76 when v(xdut.c4)=0.9 cross=1 from=96456p to=97812p
.meas tran tq_ar2_77 when v(xdut.ar2)=0.9 cross=1 from=97712p to=99068p
.meas tran tq_ar3_77 when v(xdut.ar3)=0.9 cross=1 from=97712p to=99068p
.meas tran tq_br2_77 when v(xdut.br2)=0.9 cross=1 from=97712p to=99068p
.meas tran tq_cr_77 when v(xdut.cr)=0.9 cross=1 from=97712p to=99068p
.meas tran tl_s0_77 when v(xdut.s0)=0.9 cross=last from=97712p to=99068p
.meas tran tf_s0_77 when v(xdut.s0)=0.9 cross=1 from=97712p to=99068p
.meas tran tl_s1_77 when v(xdut.s1)=0.9 cross=last from=97712p to=99068p
.meas tran tf_s1_77 when v(xdut.s1)=0.9 cross=1 from=97712p to=99068p
.meas tran tl_s2_77 when v(xdut.s2)=0.9 cross=last from=97712p to=99068p
.meas tran tf_s2_77 when v(xdut.s2)=0.9 cross=1 from=97712p to=99068p
.meas tran tl_s3_77 when v(xdut.s3)=0.9 cross=last from=97712p to=99068p
.meas tran tf_s3_77 when v(xdut.s3)=0.9 cross=1 from=97712p to=99068p
.meas tran tl_c4_77 when v(xdut.c4)=0.9 cross=last from=97712p to=99068p
.meas tran tf_c4_77 when v(xdut.c4)=0.9 cross=1 from=97712p to=99068p
.meas tran tq_ar0_78 when v(xdut.ar0)=0.9 cross=1 from=98968p to=100324p
.meas tran tq_ar1_78 when v(xdut.ar1)=0.9 cross=1 from=98968p to=100324p
.meas tran tq_br1_78 when v(xdut.br1)=0.9 cross=1 from=98968p to=100324p
.meas tran tq_br2_78 when v(xdut.br2)=0.9 cross=1 from=98968p to=100324p
.meas tran tq_br3_78 when v(xdut.br3)=0.9 cross=1 from=98968p to=100324p
.meas tran tl_s0_78 when v(xdut.s0)=0.9 cross=last from=98968p to=100324p
.meas tran tf_s0_78 when v(xdut.s0)=0.9 cross=1 from=98968p to=100324p
.meas tran tl_s1_78 when v(xdut.s1)=0.9 cross=last from=98968p to=100324p
.meas tran tf_s1_78 when v(xdut.s1)=0.9 cross=1 from=98968p to=100324p
.meas tran tl_s2_78 when v(xdut.s2)=0.9 cross=last from=98968p to=100324p
.meas tran tf_s2_78 when v(xdut.s2)=0.9 cross=1 from=98968p to=100324p
.meas tran tl_s3_78 when v(xdut.s3)=0.9 cross=last from=98968p to=100324p
.meas tran tf_s3_78 when v(xdut.s3)=0.9 cross=1 from=98968p to=100324p
.meas tran tl_c4_78 when v(xdut.c4)=0.9 cross=last from=98968p to=100324p
.meas tran tf_c4_78 when v(xdut.c4)=0.9 cross=1 from=98968p to=100324p
.meas tran tq_ar2_79 when v(xdut.ar2)=0.9 cross=1 from=100224p to=101580p
.meas tran tq_ar3_79 when v(xdut.ar3)=0.9 cross=1 from=100224p to=101580p
.meas tran tq_br1_79 when v(xdut.br1)=0.9 cross=1 from=100224p to=101580p
.meas tran tq_cr_79 when v(xdut.cr)=0.9 cross=1 from=100224p to=101580p
.meas tran tl_s0_79 when v(xdut.s0)=0.9 cross=last from=100224p to=101580p
.meas tran tf_s0_79 when v(xdut.s0)=0.9 cross=1 from=100224p to=101580p
.meas tran tl_s1_79 when v(xdut.s1)=0.9 cross=last from=100224p to=101580p
.meas tran tf_s1_79 when v(xdut.s1)=0.9 cross=1 from=100224p to=101580p
.meas tran tl_s2_79 when v(xdut.s2)=0.9 cross=last from=100224p to=101580p
.meas tran tf_s2_79 when v(xdut.s2)=0.9 cross=1 from=100224p to=101580p
.meas tran tl_s3_79 when v(xdut.s3)=0.9 cross=last from=100224p to=101580p
.meas tran tf_s3_79 when v(xdut.s3)=0.9 cross=1 from=100224p to=101580p
.meas tran tl_c4_79 when v(xdut.c4)=0.9 cross=last from=100224p to=101580p
.meas tran tf_c4_79 when v(xdut.c4)=0.9 cross=1 from=100224p to=101580p
.meas tran tq_ar0_80 when v(xdut.ar0)=0.9 cross=1 from=101480p to=102836p
.meas tran tq_br0_80 when v(xdut.br0)=0.9 cross=1 from=101480p to=102836p
.meas tran tq_cr_80 when v(xdut.cr)=0.9 cross=1 from=101480p to=102836p
.meas tran tl_s0_80 when v(xdut.s0)=0.9 cross=last from=101480p to=102836p
.meas tran tf_s0_80 when v(xdut.s0)=0.9 cross=1 from=101480p to=102836p
.meas tran tl_s1_80 when v(xdut.s1)=0.9 cross=last from=101480p to=102836p
.meas tran tf_s1_80 when v(xdut.s1)=0.9 cross=1 from=101480p to=102836p
.meas tran tl_s2_80 when v(xdut.s2)=0.9 cross=last from=101480p to=102836p
.meas tran tf_s2_80 when v(xdut.s2)=0.9 cross=1 from=101480p to=102836p
.meas tran tl_s3_80 when v(xdut.s3)=0.9 cross=last from=101480p to=102836p
.meas tran tf_s3_80 when v(xdut.s3)=0.9 cross=1 from=101480p to=102836p
.meas tran tl_c4_80 when v(xdut.c4)=0.9 cross=last from=101480p to=102836p
.meas tran tf_c4_80 when v(xdut.c4)=0.9 cross=1 from=101480p to=102836p
.meas tran tq_ar0_81 when v(xdut.ar0)=0.9 cross=1 from=102736p to=104092p
.meas tran tq_br3_81 when v(xdut.br3)=0.9 cross=1 from=102736p to=104092p
.meas tran tl_s0_81 when v(xdut.s0)=0.9 cross=last from=102736p to=104092p
.meas tran tf_s0_81 when v(xdut.s0)=0.9 cross=1 from=102736p to=104092p
.meas tran tl_s1_81 when v(xdut.s1)=0.9 cross=last from=102736p to=104092p
.meas tran tf_s1_81 when v(xdut.s1)=0.9 cross=1 from=102736p to=104092p
.meas tran tl_s2_81 when v(xdut.s2)=0.9 cross=last from=102736p to=104092p
.meas tran tf_s2_81 when v(xdut.s2)=0.9 cross=1 from=102736p to=104092p
.meas tran tl_s3_81 when v(xdut.s3)=0.9 cross=last from=102736p to=104092p
.meas tran tf_s3_81 when v(xdut.s3)=0.9 cross=1 from=102736p to=104092p
.meas tran tl_c4_81 when v(xdut.c4)=0.9 cross=last from=102736p to=104092p
.meas tran tf_c4_81 when v(xdut.c4)=0.9 cross=1 from=102736p to=104092p
.meas tran tq_ar2_82 when v(xdut.ar2)=0.9 cross=1 from=103992p to=105348p
.meas tran tq_ar3_82 when v(xdut.ar3)=0.9 cross=1 from=103992p to=105348p
.meas tran tq_br0_82 when v(xdut.br0)=0.9 cross=1 from=103992p to=105348p
.meas tran tq_br1_82 when v(xdut.br1)=0.9 cross=1 from=103992p to=105348p
.meas tran tq_br3_82 when v(xdut.br3)=0.9 cross=1 from=103992p to=105348p
.meas tran tq_cr_82 when v(xdut.cr)=0.9 cross=1 from=103992p to=105348p
.meas tran tl_s0_82 when v(xdut.s0)=0.9 cross=last from=103992p to=105348p
.meas tran tf_s0_82 when v(xdut.s0)=0.9 cross=1 from=103992p to=105348p
.meas tran tl_s1_82 when v(xdut.s1)=0.9 cross=last from=103992p to=105348p
.meas tran tf_s1_82 when v(xdut.s1)=0.9 cross=1 from=103992p to=105348p
.meas tran tl_s2_82 when v(xdut.s2)=0.9 cross=last from=103992p to=105348p
.meas tran tf_s2_82 when v(xdut.s2)=0.9 cross=1 from=103992p to=105348p
.meas tran tl_s3_82 when v(xdut.s3)=0.9 cross=last from=103992p to=105348p
.meas tran tf_s3_82 when v(xdut.s3)=0.9 cross=1 from=103992p to=105348p
.meas tran tl_c4_82 when v(xdut.c4)=0.9 cross=last from=103992p to=105348p
.meas tran tf_c4_82 when v(xdut.c4)=0.9 cross=1 from=103992p to=105348p
.meas tran tq_ar0_83 when v(xdut.ar0)=0.9 cross=1 from=105248p to=106604p
.meas tran tq_ar1_83 when v(xdut.ar1)=0.9 cross=1 from=105248p to=106604p
.meas tran tq_br2_83 when v(xdut.br2)=0.9 cross=1 from=105248p to=106604p
.meas tran tq_cr_83 when v(xdut.cr)=0.9 cross=1 from=105248p to=106604p
.meas tran tl_s0_83 when v(xdut.s0)=0.9 cross=last from=105248p to=106604p
.meas tran tf_s0_83 when v(xdut.s0)=0.9 cross=1 from=105248p to=106604p
.meas tran tl_s1_83 when v(xdut.s1)=0.9 cross=last from=105248p to=106604p
.meas tran tf_s1_83 when v(xdut.s1)=0.9 cross=1 from=105248p to=106604p
.meas tran tl_s2_83 when v(xdut.s2)=0.9 cross=last from=105248p to=106604p
.meas tran tf_s2_83 when v(xdut.s2)=0.9 cross=1 from=105248p to=106604p
.meas tran tl_s3_83 when v(xdut.s3)=0.9 cross=last from=105248p to=106604p
.meas tran tf_s3_83 when v(xdut.s3)=0.9 cross=1 from=105248p to=106604p
.meas tran tl_c4_83 when v(xdut.c4)=0.9 cross=last from=105248p to=106604p
.meas tran tf_c4_83 when v(xdut.c4)=0.9 cross=1 from=105248p to=106604p
.meas tran tq_ar1_84 when v(xdut.ar1)=0.9 cross=1 from=106504p to=107860p
.meas tran tq_ar3_84 when v(xdut.ar3)=0.9 cross=1 from=106504p to=107860p
.meas tran tl_s0_84 when v(xdut.s0)=0.9 cross=last from=106504p to=107860p
.meas tran tf_s0_84 when v(xdut.s0)=0.9 cross=1 from=106504p to=107860p
.meas tran tl_s1_84 when v(xdut.s1)=0.9 cross=last from=106504p to=107860p
.meas tran tf_s1_84 when v(xdut.s1)=0.9 cross=1 from=106504p to=107860p
.meas tran tl_s2_84 when v(xdut.s2)=0.9 cross=last from=106504p to=107860p
.meas tran tf_s2_84 when v(xdut.s2)=0.9 cross=1 from=106504p to=107860p
.meas tran tl_s3_84 when v(xdut.s3)=0.9 cross=last from=106504p to=107860p
.meas tran tf_s3_84 when v(xdut.s3)=0.9 cross=1 from=106504p to=107860p
.meas tran tl_c4_84 when v(xdut.c4)=0.9 cross=last from=106504p to=107860p
.meas tran tf_c4_84 when v(xdut.c4)=0.9 cross=1 from=106504p to=107860p
.meas tran tq_ar2_85 when v(xdut.ar2)=0.9 cross=1 from=107760p to=109116p
.meas tran tq_br1_85 when v(xdut.br1)=0.9 cross=1 from=107760p to=109116p
.meas tran tq_br2_85 when v(xdut.br2)=0.9 cross=1 from=107760p to=109116p
.meas tran tq_br3_85 when v(xdut.br3)=0.9 cross=1 from=107760p to=109116p
.meas tran tl_s0_85 when v(xdut.s0)=0.9 cross=last from=107760p to=109116p
.meas tran tf_s0_85 when v(xdut.s0)=0.9 cross=1 from=107760p to=109116p
.meas tran tl_s1_85 when v(xdut.s1)=0.9 cross=last from=107760p to=109116p
.meas tran tf_s1_85 when v(xdut.s1)=0.9 cross=1 from=107760p to=109116p
.meas tran tl_s2_85 when v(xdut.s2)=0.9 cross=last from=107760p to=109116p
.meas tran tf_s2_85 when v(xdut.s2)=0.9 cross=1 from=107760p to=109116p
.meas tran tl_s3_85 when v(xdut.s3)=0.9 cross=last from=107760p to=109116p
.meas tran tf_s3_85 when v(xdut.s3)=0.9 cross=1 from=107760p to=109116p
.meas tran tl_c4_85 when v(xdut.c4)=0.9 cross=last from=107760p to=109116p
.meas tran tf_c4_85 when v(xdut.c4)=0.9 cross=1 from=107760p to=109116p
.meas tran tq_ar3_86 when v(xdut.ar3)=0.9 cross=1 from=109016p to=110372p
.meas tran tq_br0_86 when v(xdut.br0)=0.9 cross=1 from=109016p to=110372p
.meas tran tq_br1_86 when v(xdut.br1)=0.9 cross=1 from=109016p to=110372p
.meas tran tq_br2_86 when v(xdut.br2)=0.9 cross=1 from=109016p to=110372p
.meas tran tl_s0_86 when v(xdut.s0)=0.9 cross=last from=109016p to=110372p
.meas tran tf_s0_86 when v(xdut.s0)=0.9 cross=1 from=109016p to=110372p
.meas tran tl_s1_86 when v(xdut.s1)=0.9 cross=last from=109016p to=110372p
.meas tran tf_s1_86 when v(xdut.s1)=0.9 cross=1 from=109016p to=110372p
.meas tran tl_s2_86 when v(xdut.s2)=0.9 cross=last from=109016p to=110372p
.meas tran tf_s2_86 when v(xdut.s2)=0.9 cross=1 from=109016p to=110372p
.meas tran tl_s3_86 when v(xdut.s3)=0.9 cross=last from=109016p to=110372p
.meas tran tf_s3_86 when v(xdut.s3)=0.9 cross=1 from=109016p to=110372p
.meas tran tl_c4_86 when v(xdut.c4)=0.9 cross=last from=109016p to=110372p
.meas tran tf_c4_86 when v(xdut.c4)=0.9 cross=1 from=109016p to=110372p
.meas tran tq_ar0_87 when v(xdut.ar0)=0.9 cross=1 from=110272p to=111628p
.meas tran tq_ar2_87 when v(xdut.ar2)=0.9 cross=1 from=110272p to=111628p
.meas tran tq_br0_87 when v(xdut.br0)=0.9 cross=1 from=110272p to=111628p
.meas tran tl_s0_87 when v(xdut.s0)=0.9 cross=last from=110272p to=111628p
.meas tran tf_s0_87 when v(xdut.s0)=0.9 cross=1 from=110272p to=111628p
.meas tran tl_s1_87 when v(xdut.s1)=0.9 cross=last from=110272p to=111628p
.meas tran tf_s1_87 when v(xdut.s1)=0.9 cross=1 from=110272p to=111628p
.meas tran tl_s2_87 when v(xdut.s2)=0.9 cross=last from=110272p to=111628p
.meas tran tf_s2_87 when v(xdut.s2)=0.9 cross=1 from=110272p to=111628p
.meas tran tl_s3_87 when v(xdut.s3)=0.9 cross=last from=110272p to=111628p
.meas tran tf_s3_87 when v(xdut.s3)=0.9 cross=1 from=110272p to=111628p
.meas tran tl_c4_87 when v(xdut.c4)=0.9 cross=last from=110272p to=111628p
.meas tran tf_c4_87 when v(xdut.c4)=0.9 cross=1 from=110272p to=111628p
.meas tran tq_ar0_88 when v(xdut.ar0)=0.9 cross=1 from=111528p to=112884p
.meas tran tq_ar1_88 when v(xdut.ar1)=0.9 cross=1 from=111528p to=112884p
.meas tran tq_ar2_88 when v(xdut.ar2)=0.9 cross=1 from=111528p to=112884p
.meas tran tq_ar3_88 when v(xdut.ar3)=0.9 cross=1 from=111528p to=112884p
.meas tran tq_br1_88 when v(xdut.br1)=0.9 cross=1 from=111528p to=112884p
.meas tran tq_br2_88 when v(xdut.br2)=0.9 cross=1 from=111528p to=112884p
.meas tran tq_br3_88 when v(xdut.br3)=0.9 cross=1 from=111528p to=112884p
.meas tran tq_cr_88 when v(xdut.cr)=0.9 cross=1 from=111528p to=112884p
.meas tran tl_s0_88 when v(xdut.s0)=0.9 cross=last from=111528p to=112884p
.meas tran tf_s0_88 when v(xdut.s0)=0.9 cross=1 from=111528p to=112884p
.meas tran tl_s1_88 when v(xdut.s1)=0.9 cross=last from=111528p to=112884p
.meas tran tf_s1_88 when v(xdut.s1)=0.9 cross=1 from=111528p to=112884p
.meas tran tl_s2_88 when v(xdut.s2)=0.9 cross=last from=111528p to=112884p
.meas tran tf_s2_88 when v(xdut.s2)=0.9 cross=1 from=111528p to=112884p
.meas tran tl_s3_88 when v(xdut.s3)=0.9 cross=last from=111528p to=112884p
.meas tran tf_s3_88 when v(xdut.s3)=0.9 cross=1 from=111528p to=112884p
.meas tran tl_c4_88 when v(xdut.c4)=0.9 cross=last from=111528p to=112884p
.meas tran tf_c4_88 when v(xdut.c4)=0.9 cross=1 from=111528p to=112884p
.meas tran tq_ar0_89 when v(xdut.ar0)=0.9 cross=1 from=112784p to=114140p
.meas tran tq_ar1_89 when v(xdut.ar1)=0.9 cross=1 from=112784p to=114140p
.meas tran tq_ar2_89 when v(xdut.ar2)=0.9 cross=1 from=112784p to=114140p
.meas tran tq_br1_89 when v(xdut.br1)=0.9 cross=1 from=112784p to=114140p
.meas tran tq_br3_89 when v(xdut.br3)=0.9 cross=1 from=112784p to=114140p
.meas tran tq_cr_89 when v(xdut.cr)=0.9 cross=1 from=112784p to=114140p
.meas tran tl_s0_89 when v(xdut.s0)=0.9 cross=last from=112784p to=114140p
.meas tran tf_s0_89 when v(xdut.s0)=0.9 cross=1 from=112784p to=114140p
.meas tran tl_s1_89 when v(xdut.s1)=0.9 cross=last from=112784p to=114140p
.meas tran tf_s1_89 when v(xdut.s1)=0.9 cross=1 from=112784p to=114140p
.meas tran tl_s2_89 when v(xdut.s2)=0.9 cross=last from=112784p to=114140p
.meas tran tf_s2_89 when v(xdut.s2)=0.9 cross=1 from=112784p to=114140p
.meas tran tl_s3_89 when v(xdut.s3)=0.9 cross=last from=112784p to=114140p
.meas tran tf_s3_89 when v(xdut.s3)=0.9 cross=1 from=112784p to=114140p
.meas tran tl_c4_89 when v(xdut.c4)=0.9 cross=last from=112784p to=114140p
.meas tran tf_c4_89 when v(xdut.c4)=0.9 cross=1 from=112784p to=114140p
.meas tran tq_ar1_90 when v(xdut.ar1)=0.9 cross=1 from=114040p to=115396p
.meas tran tq_ar2_90 when v(xdut.ar2)=0.9 cross=1 from=114040p to=115396p
.meas tran tq_ar3_90 when v(xdut.ar3)=0.9 cross=1 from=114040p to=115396p
.meas tran tq_br0_90 when v(xdut.br0)=0.9 cross=1 from=114040p to=115396p
.meas tran tq_br2_90 when v(xdut.br2)=0.9 cross=1 from=114040p to=115396p
.meas tran tq_cr_90 when v(xdut.cr)=0.9 cross=1 from=114040p to=115396p
.meas tran tl_s0_90 when v(xdut.s0)=0.9 cross=last from=114040p to=115396p
.meas tran tf_s0_90 when v(xdut.s0)=0.9 cross=1 from=114040p to=115396p
.meas tran tl_s1_90 when v(xdut.s1)=0.9 cross=last from=114040p to=115396p
.meas tran tf_s1_90 when v(xdut.s1)=0.9 cross=1 from=114040p to=115396p
.meas tran tl_s2_90 when v(xdut.s2)=0.9 cross=last from=114040p to=115396p
.meas tran tf_s2_90 when v(xdut.s2)=0.9 cross=1 from=114040p to=115396p
.meas tran tl_s3_90 when v(xdut.s3)=0.9 cross=last from=114040p to=115396p
.meas tran tf_s3_90 when v(xdut.s3)=0.9 cross=1 from=114040p to=115396p
.meas tran tl_c4_90 when v(xdut.c4)=0.9 cross=last from=114040p to=115396p
.meas tran tf_c4_90 when v(xdut.c4)=0.9 cross=1 from=114040p to=115396p
.meas tran tq_br1_91 when v(xdut.br1)=0.9 cross=1 from=115296p to=116652p
.meas tran tq_br2_91 when v(xdut.br2)=0.9 cross=1 from=115296p to=116652p
.meas tran tq_cr_91 when v(xdut.cr)=0.9 cross=1 from=115296p to=116652p
.meas tran tl_s0_91 when v(xdut.s0)=0.9 cross=last from=115296p to=116652p
.meas tran tf_s0_91 when v(xdut.s0)=0.9 cross=1 from=115296p to=116652p
.meas tran tl_s1_91 when v(xdut.s1)=0.9 cross=last from=115296p to=116652p
.meas tran tf_s1_91 when v(xdut.s1)=0.9 cross=1 from=115296p to=116652p
.meas tran tl_s2_91 when v(xdut.s2)=0.9 cross=last from=115296p to=116652p
.meas tran tf_s2_91 when v(xdut.s2)=0.9 cross=1 from=115296p to=116652p
.meas tran tl_s3_91 when v(xdut.s3)=0.9 cross=last from=115296p to=116652p
.meas tran tf_s3_91 when v(xdut.s3)=0.9 cross=1 from=115296p to=116652p
.meas tran tl_c4_91 when v(xdut.c4)=0.9 cross=last from=115296p to=116652p
.meas tran tf_c4_91 when v(xdut.c4)=0.9 cross=1 from=115296p to=116652p
.meas tran tq_ar1_92 when v(xdut.ar1)=0.9 cross=1 from=116552p to=117908p
.meas tran tq_ar2_92 when v(xdut.ar2)=0.9 cross=1 from=116552p to=117908p
.meas tran tq_ar3_92 when v(xdut.ar3)=0.9 cross=1 from=116552p to=117908p
.meas tran tq_br0_92 when v(xdut.br0)=0.9 cross=1 from=116552p to=117908p
.meas tran tq_br3_92 when v(xdut.br3)=0.9 cross=1 from=116552p to=117908p
.meas tran tl_s0_92 when v(xdut.s0)=0.9 cross=last from=116552p to=117908p
.meas tran tf_s0_92 when v(xdut.s0)=0.9 cross=1 from=116552p to=117908p
.meas tran tl_s1_92 when v(xdut.s1)=0.9 cross=last from=116552p to=117908p
.meas tran tf_s1_92 when v(xdut.s1)=0.9 cross=1 from=116552p to=117908p
.meas tran tl_s2_92 when v(xdut.s2)=0.9 cross=last from=116552p to=117908p
.meas tran tf_s2_92 when v(xdut.s2)=0.9 cross=1 from=116552p to=117908p
.meas tran tl_s3_92 when v(xdut.s3)=0.9 cross=last from=116552p to=117908p
.meas tran tf_s3_92 when v(xdut.s3)=0.9 cross=1 from=116552p to=117908p
.meas tran tl_c4_92 when v(xdut.c4)=0.9 cross=last from=116552p to=117908p
.meas tran tf_c4_92 when v(xdut.c4)=0.9 cross=1 from=116552p to=117908p
.meas tran tq_ar0_93 when v(xdut.ar0)=0.9 cross=1 from=117808p to=119164p
.meas tran tq_ar1_93 when v(xdut.ar1)=0.9 cross=1 from=117808p to=119164p
.meas tran tq_ar2_93 when v(xdut.ar2)=0.9 cross=1 from=117808p to=119164p
.meas tran tq_cr_93 when v(xdut.cr)=0.9 cross=1 from=117808p to=119164p
.meas tran tl_s0_93 when v(xdut.s0)=0.9 cross=last from=117808p to=119164p
.meas tran tf_s0_93 when v(xdut.s0)=0.9 cross=1 from=117808p to=119164p
.meas tran tl_s1_93 when v(xdut.s1)=0.9 cross=last from=117808p to=119164p
.meas tran tf_s1_93 when v(xdut.s1)=0.9 cross=1 from=117808p to=119164p
.meas tran tl_s2_93 when v(xdut.s2)=0.9 cross=last from=117808p to=119164p
.meas tran tf_s2_93 when v(xdut.s2)=0.9 cross=1 from=117808p to=119164p
.meas tran tl_s3_93 when v(xdut.s3)=0.9 cross=last from=117808p to=119164p
.meas tran tf_s3_93 when v(xdut.s3)=0.9 cross=1 from=117808p to=119164p
.meas tran tl_c4_93 when v(xdut.c4)=0.9 cross=last from=117808p to=119164p
.meas tran tf_c4_93 when v(xdut.c4)=0.9 cross=1 from=117808p to=119164p
.meas tran tq_ar0_94 when v(xdut.ar0)=0.9 cross=1 from=119064p to=120420p
.meas tran tq_ar1_94 when v(xdut.ar1)=0.9 cross=1 from=119064p to=120420p
.meas tran tq_ar3_94 when v(xdut.ar3)=0.9 cross=1 from=119064p to=120420p
.meas tran tq_br0_94 when v(xdut.br0)=0.9 cross=1 from=119064p to=120420p
.meas tran tq_br1_94 when v(xdut.br1)=0.9 cross=1 from=119064p to=120420p
.meas tran tq_br2_94 when v(xdut.br2)=0.9 cross=1 from=119064p to=120420p
.meas tran tq_br3_94 when v(xdut.br3)=0.9 cross=1 from=119064p to=120420p
.meas tran tq_cr_94 when v(xdut.cr)=0.9 cross=1 from=119064p to=120420p
.meas tran tl_s0_94 when v(xdut.s0)=0.9 cross=last from=119064p to=120420p
.meas tran tf_s0_94 when v(xdut.s0)=0.9 cross=1 from=119064p to=120420p
.meas tran tl_s1_94 when v(xdut.s1)=0.9 cross=last from=119064p to=120420p
.meas tran tf_s1_94 when v(xdut.s1)=0.9 cross=1 from=119064p to=120420p
.meas tran tl_s2_94 when v(xdut.s2)=0.9 cross=last from=119064p to=120420p
.meas tran tf_s2_94 when v(xdut.s2)=0.9 cross=1 from=119064p to=120420p
.meas tran tl_s3_94 when v(xdut.s3)=0.9 cross=last from=119064p to=120420p
.meas tran tf_s3_94 when v(xdut.s3)=0.9 cross=1 from=119064p to=120420p
.meas tran tl_c4_94 when v(xdut.c4)=0.9 cross=last from=119064p to=120420p
.meas tran tf_c4_94 when v(xdut.c4)=0.9 cross=1 from=119064p to=120420p
.meas tran tq_ar0_95 when v(xdut.ar0)=0.9 cross=1 from=120320p to=121676p
.meas tran tq_ar3_95 when v(xdut.ar3)=0.9 cross=1 from=120320p to=121676p
.meas tran tq_br1_95 when v(xdut.br1)=0.9 cross=1 from=120320p to=121676p
.meas tran tq_br2_95 when v(xdut.br2)=0.9 cross=1 from=120320p to=121676p
.meas tran tq_cr_95 when v(xdut.cr)=0.9 cross=1 from=120320p to=121676p
.meas tran tl_s0_95 when v(xdut.s0)=0.9 cross=last from=120320p to=121676p
.meas tran tf_s0_95 when v(xdut.s0)=0.9 cross=1 from=120320p to=121676p
.meas tran tl_s1_95 when v(xdut.s1)=0.9 cross=last from=120320p to=121676p
.meas tran tf_s1_95 when v(xdut.s1)=0.9 cross=1 from=120320p to=121676p
.meas tran tl_s2_95 when v(xdut.s2)=0.9 cross=last from=120320p to=121676p
.meas tran tf_s2_95 when v(xdut.s2)=0.9 cross=1 from=120320p to=121676p
.meas tran tl_s3_95 when v(xdut.s3)=0.9 cross=last from=120320p to=121676p
.meas tran tf_s3_95 when v(xdut.s3)=0.9 cross=1 from=120320p to=121676p
.meas tran tl_c4_95 when v(xdut.c4)=0.9 cross=last from=120320p to=121676p
.meas tran tf_c4_95 when v(xdut.c4)=0.9 cross=1 from=120320p to=121676p
.meas tran tq_ar0_96 when v(xdut.ar0)=0.9 cross=1 from=121576p to=122932p
.meas tran tq_ar2_96 when v(xdut.ar2)=0.9 cross=1 from=121576p to=122932p
.meas tran tl_s0_96 when v(xdut.s0)=0.9 cross=last from=121576p to=122932p
.meas tran tf_s0_96 when v(xdut.s0)=0.9 cross=1 from=121576p to=122932p
.meas tran tl_s1_96 when v(xdut.s1)=0.9 cross=last from=121576p to=122932p
.meas tran tf_s1_96 when v(xdut.s1)=0.9 cross=1 from=121576p to=122932p
.meas tran tl_s2_96 when v(xdut.s2)=0.9 cross=last from=121576p to=122932p
.meas tran tf_s2_96 when v(xdut.s2)=0.9 cross=1 from=121576p to=122932p
.meas tran tl_s3_96 when v(xdut.s3)=0.9 cross=last from=121576p to=122932p
.meas tran tf_s3_96 when v(xdut.s3)=0.9 cross=1 from=121576p to=122932p
.meas tran tl_c4_96 when v(xdut.c4)=0.9 cross=last from=121576p to=122932p
.meas tran tf_c4_96 when v(xdut.c4)=0.9 cross=1 from=121576p to=122932p
.meas tran tq_ar0_97 when v(xdut.ar0)=0.9 cross=1 from=122832p to=124188p
.meas tran tq_ar1_97 when v(xdut.ar1)=0.9 cross=1 from=122832p to=124188p
.meas tran tl_s0_97 when v(xdut.s0)=0.9 cross=last from=122832p to=124188p
.meas tran tf_s0_97 when v(xdut.s0)=0.9 cross=1 from=122832p to=124188p
.meas tran tl_s1_97 when v(xdut.s1)=0.9 cross=last from=122832p to=124188p
.meas tran tf_s1_97 when v(xdut.s1)=0.9 cross=1 from=122832p to=124188p
.meas tran tl_s2_97 when v(xdut.s2)=0.9 cross=last from=122832p to=124188p
.meas tran tf_s2_97 when v(xdut.s2)=0.9 cross=1 from=122832p to=124188p
.meas tran tl_s3_97 when v(xdut.s3)=0.9 cross=last from=122832p to=124188p
.meas tran tf_s3_97 when v(xdut.s3)=0.9 cross=1 from=122832p to=124188p
.meas tran tl_c4_97 when v(xdut.c4)=0.9 cross=last from=122832p to=124188p
.meas tran tf_c4_97 when v(xdut.c4)=0.9 cross=1 from=122832p to=124188p
.meas tran tq_ar1_98 when v(xdut.ar1)=0.9 cross=1 from=124088p to=125444p
.meas tran tq_ar2_98 when v(xdut.ar2)=0.9 cross=1 from=124088p to=125444p
.meas tran tq_br0_98 when v(xdut.br0)=0.9 cross=1 from=124088p to=125444p
.meas tran tq_br1_98 when v(xdut.br1)=0.9 cross=1 from=124088p to=125444p
.meas tran tq_br2_98 when v(xdut.br2)=0.9 cross=1 from=124088p to=125444p
.meas tran tl_s0_98 when v(xdut.s0)=0.9 cross=last from=124088p to=125444p
.meas tran tf_s0_98 when v(xdut.s0)=0.9 cross=1 from=124088p to=125444p
.meas tran tl_s1_98 when v(xdut.s1)=0.9 cross=last from=124088p to=125444p
.meas tran tf_s1_98 when v(xdut.s1)=0.9 cross=1 from=124088p to=125444p
.meas tran tl_s2_98 when v(xdut.s2)=0.9 cross=last from=124088p to=125444p
.meas tran tf_s2_98 when v(xdut.s2)=0.9 cross=1 from=124088p to=125444p
.meas tran tl_s3_98 when v(xdut.s3)=0.9 cross=last from=124088p to=125444p
.meas tran tf_s3_98 when v(xdut.s3)=0.9 cross=1 from=124088p to=125444p
.meas tran tl_c4_98 when v(xdut.c4)=0.9 cross=last from=124088p to=125444p
.meas tran tf_c4_98 when v(xdut.c4)=0.9 cross=1 from=124088p to=125444p
.meas tran tq_ar1_99 when v(xdut.ar1)=0.9 cross=1 from=125344p to=126700p
.meas tran tq_ar2_99 when v(xdut.ar2)=0.9 cross=1 from=125344p to=126700p
.meas tran tq_ar3_99 when v(xdut.ar3)=0.9 cross=1 from=125344p to=126700p
.meas tran tq_br0_99 when v(xdut.br0)=0.9 cross=1 from=125344p to=126700p
.meas tran tq_br3_99 when v(xdut.br3)=0.9 cross=1 from=125344p to=126700p
.meas tran tl_s0_99 when v(xdut.s0)=0.9 cross=last from=125344p to=126700p
.meas tran tf_s0_99 when v(xdut.s0)=0.9 cross=1 from=125344p to=126700p
.meas tran tl_s1_99 when v(xdut.s1)=0.9 cross=last from=125344p to=126700p
.meas tran tf_s1_99 when v(xdut.s1)=0.9 cross=1 from=125344p to=126700p
.meas tran tl_s2_99 when v(xdut.s2)=0.9 cross=last from=125344p to=126700p
.meas tran tf_s2_99 when v(xdut.s2)=0.9 cross=1 from=125344p to=126700p
.meas tran tl_s3_99 when v(xdut.s3)=0.9 cross=last from=125344p to=126700p
.meas tran tf_s3_99 when v(xdut.s3)=0.9 cross=1 from=125344p to=126700p
.meas tran tl_c4_99 when v(xdut.c4)=0.9 cross=last from=125344p to=126700p
.meas tran tf_c4_99 when v(xdut.c4)=0.9 cross=1 from=125344p to=126700p
.meas tran tq_ar0_100 when v(xdut.ar0)=0.9 cross=1 from=126600p to=127956p
.meas tran tq_br1_100 when v(xdut.br1)=0.9 cross=1 from=126600p to=127956p
.meas tran tl_s0_100 when v(xdut.s0)=0.9 cross=last from=126600p to=127956p
.meas tran tf_s0_100 when v(xdut.s0)=0.9 cross=1 from=126600p to=127956p
.meas tran tl_s1_100 when v(xdut.s1)=0.9 cross=last from=126600p to=127956p
.meas tran tf_s1_100 when v(xdut.s1)=0.9 cross=1 from=126600p to=127956p
.meas tran tl_s2_100 when v(xdut.s2)=0.9 cross=last from=126600p to=127956p
.meas tran tf_s2_100 when v(xdut.s2)=0.9 cross=1 from=126600p to=127956p
.meas tran tl_s3_100 when v(xdut.s3)=0.9 cross=last from=126600p to=127956p
.meas tran tf_s3_100 when v(xdut.s3)=0.9 cross=1 from=126600p to=127956p
.meas tran tl_c4_100 when v(xdut.c4)=0.9 cross=last from=126600p to=127956p
.meas tran tf_c4_100 when v(xdut.c4)=0.9 cross=1 from=126600p to=127956p
.meas tran tq_ar1_101 when v(xdut.ar1)=0.9 cross=1 from=127856p to=129212p
.meas tran tq_ar2_101 when v(xdut.ar2)=0.9 cross=1 from=127856p to=129212p
.meas tran tq_br0_101 when v(xdut.br0)=0.9 cross=1 from=127856p to=129212p
.meas tran tq_br1_101 when v(xdut.br1)=0.9 cross=1 from=127856p to=129212p
.meas tran tq_br3_101 when v(xdut.br3)=0.9 cross=1 from=127856p to=129212p
.meas tran tq_cr_101 when v(xdut.cr)=0.9 cross=1 from=127856p to=129212p
.meas tran tl_s0_101 when v(xdut.s0)=0.9 cross=last from=127856p to=129212p
.meas tran tf_s0_101 when v(xdut.s0)=0.9 cross=1 from=127856p to=129212p
.meas tran tl_s1_101 when v(xdut.s1)=0.9 cross=last from=127856p to=129212p
.meas tran tf_s1_101 when v(xdut.s1)=0.9 cross=1 from=127856p to=129212p
.meas tran tl_s2_101 when v(xdut.s2)=0.9 cross=last from=127856p to=129212p
.meas tran tf_s2_101 when v(xdut.s2)=0.9 cross=1 from=127856p to=129212p
.meas tran tl_s3_101 when v(xdut.s3)=0.9 cross=last from=127856p to=129212p
.meas tran tf_s3_101 when v(xdut.s3)=0.9 cross=1 from=127856p to=129212p
.meas tran tl_c4_101 when v(xdut.c4)=0.9 cross=last from=127856p to=129212p
.meas tran tf_c4_101 when v(xdut.c4)=0.9 cross=1 from=127856p to=129212p
.meas tran tq_ar3_102 when v(xdut.ar3)=0.9 cross=1 from=129112p to=130468p
.meas tran tq_br0_102 when v(xdut.br0)=0.9 cross=1 from=129112p to=130468p
.meas tran tq_br1_102 when v(xdut.br1)=0.9 cross=1 from=129112p to=130468p
.meas tran tq_cr_102 when v(xdut.cr)=0.9 cross=1 from=129112p to=130468p
.meas tran tl_s0_102 when v(xdut.s0)=0.9 cross=last from=129112p to=130468p
.meas tran tf_s0_102 when v(xdut.s0)=0.9 cross=1 from=129112p to=130468p
.meas tran tl_s1_102 when v(xdut.s1)=0.9 cross=last from=129112p to=130468p
.meas tran tf_s1_102 when v(xdut.s1)=0.9 cross=1 from=129112p to=130468p
.meas tran tl_s2_102 when v(xdut.s2)=0.9 cross=last from=129112p to=130468p
.meas tran tf_s2_102 when v(xdut.s2)=0.9 cross=1 from=129112p to=130468p
.meas tran tl_s3_102 when v(xdut.s3)=0.9 cross=last from=129112p to=130468p
.meas tran tf_s3_102 when v(xdut.s3)=0.9 cross=1 from=129112p to=130468p
.meas tran tl_c4_102 when v(xdut.c4)=0.9 cross=last from=129112p to=130468p
.meas tran tf_c4_102 when v(xdut.c4)=0.9 cross=1 from=129112p to=130468p
.meas tran tq_ar0_103 when v(xdut.ar0)=0.9 cross=1 from=130368p to=131724p
.meas tran tq_ar1_103 when v(xdut.ar1)=0.9 cross=1 from=130368p to=131724p
.meas tran tq_ar2_103 when v(xdut.ar2)=0.9 cross=1 from=130368p to=131724p
.meas tran tq_br0_103 when v(xdut.br0)=0.9 cross=1 from=130368p to=131724p
.meas tran tq_br1_103 when v(xdut.br1)=0.9 cross=1 from=130368p to=131724p
.meas tran tq_br3_103 when v(xdut.br3)=0.9 cross=1 from=130368p to=131724p
.meas tran tl_s0_103 when v(xdut.s0)=0.9 cross=last from=130368p to=131724p
.meas tran tf_s0_103 when v(xdut.s0)=0.9 cross=1 from=130368p to=131724p
.meas tran tl_s1_103 when v(xdut.s1)=0.9 cross=last from=130368p to=131724p
.meas tran tf_s1_103 when v(xdut.s1)=0.9 cross=1 from=130368p to=131724p
.meas tran tl_s2_103 when v(xdut.s2)=0.9 cross=last from=130368p to=131724p
.meas tran tf_s2_103 when v(xdut.s2)=0.9 cross=1 from=130368p to=131724p
.meas tran tl_s3_103 when v(xdut.s3)=0.9 cross=last from=130368p to=131724p
.meas tran tf_s3_103 when v(xdut.s3)=0.9 cross=1 from=130368p to=131724p
.meas tran tl_c4_103 when v(xdut.c4)=0.9 cross=last from=130368p to=131724p
.meas tran tf_c4_103 when v(xdut.c4)=0.9 cross=1 from=130368p to=131724p
.meas tran tq_ar1_104 when v(xdut.ar1)=0.9 cross=1 from=131624p to=132980p
.meas tran tq_ar2_104 when v(xdut.ar2)=0.9 cross=1 from=131624p to=132980p
.meas tran tq_ar3_104 when v(xdut.ar3)=0.9 cross=1 from=131624p to=132980p
.meas tran tq_br0_104 when v(xdut.br0)=0.9 cross=1 from=131624p to=132980p
.meas tran tq_br1_104 when v(xdut.br1)=0.9 cross=1 from=131624p to=132980p
.meas tran tq_br2_104 when v(xdut.br2)=0.9 cross=1 from=131624p to=132980p
.meas tran tq_cr_104 when v(xdut.cr)=0.9 cross=1 from=131624p to=132980p
.meas tran tl_s0_104 when v(xdut.s0)=0.9 cross=last from=131624p to=132980p
.meas tran tf_s0_104 when v(xdut.s0)=0.9 cross=1 from=131624p to=132980p
.meas tran tl_s1_104 when v(xdut.s1)=0.9 cross=last from=131624p to=132980p
.meas tran tf_s1_104 when v(xdut.s1)=0.9 cross=1 from=131624p to=132980p
.meas tran tl_s2_104 when v(xdut.s2)=0.9 cross=last from=131624p to=132980p
.meas tran tf_s2_104 when v(xdut.s2)=0.9 cross=1 from=131624p to=132980p
.meas tran tl_s3_104 when v(xdut.s3)=0.9 cross=last from=131624p to=132980p
.meas tran tf_s3_104 when v(xdut.s3)=0.9 cross=1 from=131624p to=132980p
.meas tran tl_c4_104 when v(xdut.c4)=0.9 cross=last from=131624p to=132980p
.meas tran tf_c4_104 when v(xdut.c4)=0.9 cross=1 from=131624p to=132980p
.meas tran tq_ar0_105 when v(xdut.ar0)=0.9 cross=1 from=132880p to=134236p
.meas tran tq_ar1_105 when v(xdut.ar1)=0.9 cross=1 from=132880p to=134236p
.meas tran tq_ar2_105 when v(xdut.ar2)=0.9 cross=1 from=132880p to=134236p
.meas tran tq_br0_105 when v(xdut.br0)=0.9 cross=1 from=132880p to=134236p
.meas tran tq_br1_105 when v(xdut.br1)=0.9 cross=1 from=132880p to=134236p
.meas tran tl_s0_105 when v(xdut.s0)=0.9 cross=last from=132880p to=134236p
.meas tran tf_s0_105 when v(xdut.s0)=0.9 cross=1 from=132880p to=134236p
.meas tran tl_s1_105 when v(xdut.s1)=0.9 cross=last from=132880p to=134236p
.meas tran tf_s1_105 when v(xdut.s1)=0.9 cross=1 from=132880p to=134236p
.meas tran tl_s2_105 when v(xdut.s2)=0.9 cross=last from=132880p to=134236p
.meas tran tf_s2_105 when v(xdut.s2)=0.9 cross=1 from=132880p to=134236p
.meas tran tl_s3_105 when v(xdut.s3)=0.9 cross=last from=132880p to=134236p
.meas tran tf_s3_105 when v(xdut.s3)=0.9 cross=1 from=132880p to=134236p
.meas tran tl_c4_105 when v(xdut.c4)=0.9 cross=last from=132880p to=134236p
.meas tran tf_c4_105 when v(xdut.c4)=0.9 cross=1 from=132880p to=134236p
.meas tran tq_br0_106 when v(xdut.br0)=0.9 cross=1 from=134136p to=135492p
.meas tran tq_cr_106 when v(xdut.cr)=0.9 cross=1 from=134136p to=135492p
.meas tran tl_s0_106 when v(xdut.s0)=0.9 cross=last from=134136p to=135492p
.meas tran tf_s0_106 when v(xdut.s0)=0.9 cross=1 from=134136p to=135492p
.meas tran tl_s1_106 when v(xdut.s1)=0.9 cross=last from=134136p to=135492p
.meas tran tf_s1_106 when v(xdut.s1)=0.9 cross=1 from=134136p to=135492p
.meas tran tl_s2_106 when v(xdut.s2)=0.9 cross=last from=134136p to=135492p
.meas tran tf_s2_106 when v(xdut.s2)=0.9 cross=1 from=134136p to=135492p
.meas tran tl_s3_106 when v(xdut.s3)=0.9 cross=last from=134136p to=135492p
.meas tran tf_s3_106 when v(xdut.s3)=0.9 cross=1 from=134136p to=135492p
.meas tran tl_c4_106 when v(xdut.c4)=0.9 cross=last from=134136p to=135492p
.meas tran tf_c4_106 when v(xdut.c4)=0.9 cross=1 from=134136p to=135492p
.meas tran tq_ar0_107 when v(xdut.ar0)=0.9 cross=1 from=135392p to=136748p
.meas tran tq_ar1_107 when v(xdut.ar1)=0.9 cross=1 from=135392p to=136748p
.meas tran tq_ar3_107 when v(xdut.ar3)=0.9 cross=1 from=135392p to=136748p
.meas tran tq_br0_107 when v(xdut.br0)=0.9 cross=1 from=135392p to=136748p
.meas tran tq_br2_107 when v(xdut.br2)=0.9 cross=1 from=135392p to=136748p
.meas tran tl_s0_107 when v(xdut.s0)=0.9 cross=last from=135392p to=136748p
.meas tran tf_s0_107 when v(xdut.s0)=0.9 cross=1 from=135392p to=136748p
.meas tran tl_s1_107 when v(xdut.s1)=0.9 cross=last from=135392p to=136748p
.meas tran tf_s1_107 when v(xdut.s1)=0.9 cross=1 from=135392p to=136748p
.meas tran tl_s2_107 when v(xdut.s2)=0.9 cross=last from=135392p to=136748p
.meas tran tf_s2_107 when v(xdut.s2)=0.9 cross=1 from=135392p to=136748p
.meas tran tl_s3_107 when v(xdut.s3)=0.9 cross=last from=135392p to=136748p
.meas tran tf_s3_107 when v(xdut.s3)=0.9 cross=1 from=135392p to=136748p
.meas tran tl_c4_107 when v(xdut.c4)=0.9 cross=last from=135392p to=136748p
.meas tran tf_c4_107 when v(xdut.c4)=0.9 cross=1 from=135392p to=136748p
.meas tran tq_ar0_108 when v(xdut.ar0)=0.9 cross=1 from=136648p to=138004p
.meas tran tq_ar1_108 when v(xdut.ar1)=0.9 cross=1 from=136648p to=138004p
.meas tran tq_ar3_108 when v(xdut.ar3)=0.9 cross=1 from=136648p to=138004p
.meas tran tq_br0_108 when v(xdut.br0)=0.9 cross=1 from=136648p to=138004p
.meas tran tq_br3_108 when v(xdut.br3)=0.9 cross=1 from=136648p to=138004p
.meas tran tq_cr_108 when v(xdut.cr)=0.9 cross=1 from=136648p to=138004p
.meas tran tl_s0_108 when v(xdut.s0)=0.9 cross=last from=136648p to=138004p
.meas tran tf_s0_108 when v(xdut.s0)=0.9 cross=1 from=136648p to=138004p
.meas tran tl_s1_108 when v(xdut.s1)=0.9 cross=last from=136648p to=138004p
.meas tran tf_s1_108 when v(xdut.s1)=0.9 cross=1 from=136648p to=138004p
.meas tran tl_s2_108 when v(xdut.s2)=0.9 cross=last from=136648p to=138004p
.meas tran tf_s2_108 when v(xdut.s2)=0.9 cross=1 from=136648p to=138004p
.meas tran tl_s3_108 when v(xdut.s3)=0.9 cross=last from=136648p to=138004p
.meas tran tf_s3_108 when v(xdut.s3)=0.9 cross=1 from=136648p to=138004p
.meas tran tl_c4_108 when v(xdut.c4)=0.9 cross=last from=136648p to=138004p
.meas tran tf_c4_108 when v(xdut.c4)=0.9 cross=1 from=136648p to=138004p
.meas tran tq_ar1_109 when v(xdut.ar1)=0.9 cross=1 from=137904p to=139260p
.meas tran tq_ar2_109 when v(xdut.ar2)=0.9 cross=1 from=137904p to=139260p
.meas tran tq_ar3_109 when v(xdut.ar3)=0.9 cross=1 from=137904p to=139260p
.meas tran tl_s0_109 when v(xdut.s0)=0.9 cross=last from=137904p to=139260p
.meas tran tf_s0_109 when v(xdut.s0)=0.9 cross=1 from=137904p to=139260p
.meas tran tl_s1_109 when v(xdut.s1)=0.9 cross=last from=137904p to=139260p
.meas tran tf_s1_109 when v(xdut.s1)=0.9 cross=1 from=137904p to=139260p
.meas tran tl_s2_109 when v(xdut.s2)=0.9 cross=last from=137904p to=139260p
.meas tran tf_s2_109 when v(xdut.s2)=0.9 cross=1 from=137904p to=139260p
.meas tran tl_s3_109 when v(xdut.s3)=0.9 cross=last from=137904p to=139260p
.meas tran tf_s3_109 when v(xdut.s3)=0.9 cross=1 from=137904p to=139260p
.meas tran tl_c4_109 when v(xdut.c4)=0.9 cross=last from=137904p to=139260p
.meas tran tf_c4_109 when v(xdut.c4)=0.9 cross=1 from=137904p to=139260p
.meas tran tq_ar1_110 when v(xdut.ar1)=0.9 cross=1 from=139160p to=140516p
.meas tran tq_ar2_110 when v(xdut.ar2)=0.9 cross=1 from=139160p to=140516p
.meas tran tq_ar3_110 when v(xdut.ar3)=0.9 cross=1 from=139160p to=140516p
.meas tran tq_br1_110 when v(xdut.br1)=0.9 cross=1 from=139160p to=140516p
.meas tran tl_s0_110 when v(xdut.s0)=0.9 cross=last from=139160p to=140516p
.meas tran tf_s0_110 when v(xdut.s0)=0.9 cross=1 from=139160p to=140516p
.meas tran tl_s1_110 when v(xdut.s1)=0.9 cross=last from=139160p to=140516p
.meas tran tf_s1_110 when v(xdut.s1)=0.9 cross=1 from=139160p to=140516p
.meas tran tl_s2_110 when v(xdut.s2)=0.9 cross=last from=139160p to=140516p
.meas tran tf_s2_110 when v(xdut.s2)=0.9 cross=1 from=139160p to=140516p
.meas tran tl_s3_110 when v(xdut.s3)=0.9 cross=last from=139160p to=140516p
.meas tran tf_s3_110 when v(xdut.s3)=0.9 cross=1 from=139160p to=140516p
.meas tran tl_c4_110 when v(xdut.c4)=0.9 cross=last from=139160p to=140516p
.meas tran tf_c4_110 when v(xdut.c4)=0.9 cross=1 from=139160p to=140516p
.meas tran tq_ar3_111 when v(xdut.ar3)=0.9 cross=1 from=140416p to=141772p
.meas tran tq_br2_111 when v(xdut.br2)=0.9 cross=1 from=140416p to=141772p
.meas tran tq_br3_111 when v(xdut.br3)=0.9 cross=1 from=140416p to=141772p
.meas tran tl_s0_111 when v(xdut.s0)=0.9 cross=last from=140416p to=141772p
.meas tran tf_s0_111 when v(xdut.s0)=0.9 cross=1 from=140416p to=141772p
.meas tran tl_s1_111 when v(xdut.s1)=0.9 cross=last from=140416p to=141772p
.meas tran tf_s1_111 when v(xdut.s1)=0.9 cross=1 from=140416p to=141772p
.meas tran tl_s2_111 when v(xdut.s2)=0.9 cross=last from=140416p to=141772p
.meas tran tf_s2_111 when v(xdut.s2)=0.9 cross=1 from=140416p to=141772p
.meas tran tl_s3_111 when v(xdut.s3)=0.9 cross=last from=140416p to=141772p
.meas tran tf_s3_111 when v(xdut.s3)=0.9 cross=1 from=140416p to=141772p
.meas tran tl_c4_111 when v(xdut.c4)=0.9 cross=last from=140416p to=141772p
.meas tran tf_c4_111 when v(xdut.c4)=0.9 cross=1 from=140416p to=141772p
.meas tran tq_ar1_112 when v(xdut.ar1)=0.9 cross=1 from=141672p to=143028p
.meas tran tq_ar3_112 when v(xdut.ar3)=0.9 cross=1 from=141672p to=143028p
.meas tran tq_br1_112 when v(xdut.br1)=0.9 cross=1 from=141672p to=143028p
.meas tran tq_br2_112 when v(xdut.br2)=0.9 cross=1 from=141672p to=143028p
.meas tran tq_br3_112 when v(xdut.br3)=0.9 cross=1 from=141672p to=143028p
.meas tran tq_cr_112 when v(xdut.cr)=0.9 cross=1 from=141672p to=143028p
.meas tran tl_s0_112 when v(xdut.s0)=0.9 cross=last from=141672p to=143028p
.meas tran tf_s0_112 when v(xdut.s0)=0.9 cross=1 from=141672p to=143028p
.meas tran tl_s1_112 when v(xdut.s1)=0.9 cross=last from=141672p to=143028p
.meas tran tf_s1_112 when v(xdut.s1)=0.9 cross=1 from=141672p to=143028p
.meas tran tl_s2_112 when v(xdut.s2)=0.9 cross=last from=141672p to=143028p
.meas tran tf_s2_112 when v(xdut.s2)=0.9 cross=1 from=141672p to=143028p
.meas tran tl_s3_112 when v(xdut.s3)=0.9 cross=last from=141672p to=143028p
.meas tran tf_s3_112 when v(xdut.s3)=0.9 cross=1 from=141672p to=143028p
.meas tran tl_c4_112 when v(xdut.c4)=0.9 cross=last from=141672p to=143028p
.meas tran tf_c4_112 when v(xdut.c4)=0.9 cross=1 from=141672p to=143028p
.meas tran tq_ar0_113 when v(xdut.ar0)=0.9 cross=1 from=142928p to=144284p
.meas tran tq_ar3_113 when v(xdut.ar3)=0.9 cross=1 from=142928p to=144284p
.meas tran tq_br0_113 when v(xdut.br0)=0.9 cross=1 from=142928p to=144284p
.meas tran tq_br1_113 when v(xdut.br1)=0.9 cross=1 from=142928p to=144284p
.meas tran tq_cr_113 when v(xdut.cr)=0.9 cross=1 from=142928p to=144284p
.meas tran tl_s0_113 when v(xdut.s0)=0.9 cross=last from=142928p to=144284p
.meas tran tf_s0_113 when v(xdut.s0)=0.9 cross=1 from=142928p to=144284p
.meas tran tl_s1_113 when v(xdut.s1)=0.9 cross=last from=142928p to=144284p
.meas tran tf_s1_113 when v(xdut.s1)=0.9 cross=1 from=142928p to=144284p
.meas tran tl_s2_113 when v(xdut.s2)=0.9 cross=last from=142928p to=144284p
.meas tran tf_s2_113 when v(xdut.s2)=0.9 cross=1 from=142928p to=144284p
.meas tran tl_s3_113 when v(xdut.s3)=0.9 cross=last from=142928p to=144284p
.meas tran tf_s3_113 when v(xdut.s3)=0.9 cross=1 from=142928p to=144284p
.meas tran tl_c4_113 when v(xdut.c4)=0.9 cross=last from=142928p to=144284p
.meas tran tf_c4_113 when v(xdut.c4)=0.9 cross=1 from=142928p to=144284p
.meas tran tq_ar2_114 when v(xdut.ar2)=0.9 cross=1 from=144184p to=145540p
.meas tran tq_ar3_114 when v(xdut.ar3)=0.9 cross=1 from=144184p to=145540p
.meas tran tq_br2_114 when v(xdut.br2)=0.9 cross=1 from=144184p to=145540p
.meas tran tq_cr_114 when v(xdut.cr)=0.9 cross=1 from=144184p to=145540p
.meas tran tl_s0_114 when v(xdut.s0)=0.9 cross=last from=144184p to=145540p
.meas tran tf_s0_114 when v(xdut.s0)=0.9 cross=1 from=144184p to=145540p
.meas tran tl_s1_114 when v(xdut.s1)=0.9 cross=last from=144184p to=145540p
.meas tran tf_s1_114 when v(xdut.s1)=0.9 cross=1 from=144184p to=145540p
.meas tran tl_s2_114 when v(xdut.s2)=0.9 cross=last from=144184p to=145540p
.meas tran tf_s2_114 when v(xdut.s2)=0.9 cross=1 from=144184p to=145540p
.meas tran tl_s3_114 when v(xdut.s3)=0.9 cross=last from=144184p to=145540p
.meas tran tf_s3_114 when v(xdut.s3)=0.9 cross=1 from=144184p to=145540p
.meas tran tl_c4_114 when v(xdut.c4)=0.9 cross=last from=144184p to=145540p
.meas tran tf_c4_114 when v(xdut.c4)=0.9 cross=1 from=144184p to=145540p
.meas tran tq_ar0_115 when v(xdut.ar0)=0.9 cross=1 from=145440p to=146796p
.meas tran tq_ar1_115 when v(xdut.ar1)=0.9 cross=1 from=145440p to=146796p
.meas tran tq_br1_115 when v(xdut.br1)=0.9 cross=1 from=145440p to=146796p
.meas tran tq_br2_115 when v(xdut.br2)=0.9 cross=1 from=145440p to=146796p
.meas tran tl_s0_115 when v(xdut.s0)=0.9 cross=last from=145440p to=146796p
.meas tran tf_s0_115 when v(xdut.s0)=0.9 cross=1 from=145440p to=146796p
.meas tran tl_s1_115 when v(xdut.s1)=0.9 cross=last from=145440p to=146796p
.meas tran tf_s1_115 when v(xdut.s1)=0.9 cross=1 from=145440p to=146796p
.meas tran tl_s2_115 when v(xdut.s2)=0.9 cross=last from=145440p to=146796p
.meas tran tf_s2_115 when v(xdut.s2)=0.9 cross=1 from=145440p to=146796p
.meas tran tl_s3_115 when v(xdut.s3)=0.9 cross=last from=145440p to=146796p
.meas tran tf_s3_115 when v(xdut.s3)=0.9 cross=1 from=145440p to=146796p
.meas tran tl_c4_115 when v(xdut.c4)=0.9 cross=last from=145440p to=146796p
.meas tran tf_c4_115 when v(xdut.c4)=0.9 cross=1 from=145440p to=146796p
.meas tran tq_br0_116 when v(xdut.br0)=0.9 cross=1 from=146696p to=148052p
.meas tran tq_br1_116 when v(xdut.br1)=0.9 cross=1 from=146696p to=148052p
.meas tran tl_s0_116 when v(xdut.s0)=0.9 cross=last from=146696p to=148052p
.meas tran tf_s0_116 when v(xdut.s0)=0.9 cross=1 from=146696p to=148052p
.meas tran tl_s1_116 when v(xdut.s1)=0.9 cross=last from=146696p to=148052p
.meas tran tf_s1_116 when v(xdut.s1)=0.9 cross=1 from=146696p to=148052p
.meas tran tl_s2_116 when v(xdut.s2)=0.9 cross=last from=146696p to=148052p
.meas tran tf_s2_116 when v(xdut.s2)=0.9 cross=1 from=146696p to=148052p
.meas tran tl_s3_116 when v(xdut.s3)=0.9 cross=last from=146696p to=148052p
.meas tran tf_s3_116 when v(xdut.s3)=0.9 cross=1 from=146696p to=148052p
.meas tran tl_c4_116 when v(xdut.c4)=0.9 cross=last from=146696p to=148052p
.meas tran tf_c4_116 when v(xdut.c4)=0.9 cross=1 from=146696p to=148052p
.meas tran tq_ar0_117 when v(xdut.ar0)=0.9 cross=1 from=147952p to=149308p
.meas tran tq_br1_117 when v(xdut.br1)=0.9 cross=1 from=147952p to=149308p
.meas tran tq_br3_117 when v(xdut.br3)=0.9 cross=1 from=147952p to=149308p
.meas tran tl_s0_117 when v(xdut.s0)=0.9 cross=last from=147952p to=149308p
.meas tran tf_s0_117 when v(xdut.s0)=0.9 cross=1 from=147952p to=149308p
.meas tran tl_s1_117 when v(xdut.s1)=0.9 cross=last from=147952p to=149308p
.meas tran tf_s1_117 when v(xdut.s1)=0.9 cross=1 from=147952p to=149308p
.meas tran tl_s2_117 when v(xdut.s2)=0.9 cross=last from=147952p to=149308p
.meas tran tf_s2_117 when v(xdut.s2)=0.9 cross=1 from=147952p to=149308p
.meas tran tl_s3_117 when v(xdut.s3)=0.9 cross=last from=147952p to=149308p
.meas tran tf_s3_117 when v(xdut.s3)=0.9 cross=1 from=147952p to=149308p
.meas tran tl_c4_117 when v(xdut.c4)=0.9 cross=last from=147952p to=149308p
.meas tran tf_c4_117 when v(xdut.c4)=0.9 cross=1 from=147952p to=149308p
.meas tran tq_ar1_118 when v(xdut.ar1)=0.9 cross=1 from=149208p to=150564p
.meas tran tq_ar2_118 when v(xdut.ar2)=0.9 cross=1 from=149208p to=150564p
.meas tran tq_ar3_118 when v(xdut.ar3)=0.9 cross=1 from=149208p to=150564p
.meas tran tq_cr_118 when v(xdut.cr)=0.9 cross=1 from=149208p to=150564p
.meas tran tl_s0_118 when v(xdut.s0)=0.9 cross=last from=149208p to=150564p
.meas tran tf_s0_118 when v(xdut.s0)=0.9 cross=1 from=149208p to=150564p
.meas tran tl_s1_118 when v(xdut.s1)=0.9 cross=last from=149208p to=150564p
.meas tran tf_s1_118 when v(xdut.s1)=0.9 cross=1 from=149208p to=150564p
.meas tran tl_s2_118 when v(xdut.s2)=0.9 cross=last from=149208p to=150564p
.meas tran tf_s2_118 when v(xdut.s2)=0.9 cross=1 from=149208p to=150564p
.meas tran tl_s3_118 when v(xdut.s3)=0.9 cross=last from=149208p to=150564p
.meas tran tf_s3_118 when v(xdut.s3)=0.9 cross=1 from=149208p to=150564p
.meas tran tl_c4_118 when v(xdut.c4)=0.9 cross=last from=149208p to=150564p
.meas tran tf_c4_118 when v(xdut.c4)=0.9 cross=1 from=149208p to=150564p
.meas tran tq_ar1_119 when v(xdut.ar1)=0.9 cross=1 from=150464p to=151820p
.meas tran tq_br0_119 when v(xdut.br0)=0.9 cross=1 from=150464p to=151820p
.meas tran tq_br2_119 when v(xdut.br2)=0.9 cross=1 from=150464p to=151820p
.meas tran tq_br3_119 when v(xdut.br3)=0.9 cross=1 from=150464p to=151820p
.meas tran tl_s0_119 when v(xdut.s0)=0.9 cross=last from=150464p to=151820p
.meas tran tf_s0_119 when v(xdut.s0)=0.9 cross=1 from=150464p to=151820p
.meas tran tl_s1_119 when v(xdut.s1)=0.9 cross=last from=150464p to=151820p
.meas tran tf_s1_119 when v(xdut.s1)=0.9 cross=1 from=150464p to=151820p
.meas tran tl_s2_119 when v(xdut.s2)=0.9 cross=last from=150464p to=151820p
.meas tran tf_s2_119 when v(xdut.s2)=0.9 cross=1 from=150464p to=151820p
.meas tran tl_s3_119 when v(xdut.s3)=0.9 cross=last from=150464p to=151820p
.meas tran tf_s3_119 when v(xdut.s3)=0.9 cross=1 from=150464p to=151820p
.meas tran tl_c4_119 when v(xdut.c4)=0.9 cross=last from=150464p to=151820p
.meas tran tf_c4_119 when v(xdut.c4)=0.9 cross=1 from=150464p to=151820p
.end
