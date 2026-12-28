lb3_6000:  ; [global]
6000: 12 07 05 04 LDA    $0504
6004: 73 5C       BEQ    $6062
6006: 13 C4 11    LDB    <$11
6009: 25 03       ANDB   #$03
600B: 63 55       BNE    $6062
600D: 46 74 29    LDU    #$7429
6010: 9C          ASLA
6011: 47 D0       LDU    A,U
6013: 12 54 FF    LDA    #$-01,U
6016: 3A 07 05 07 STA    $0507
601A: 43 07 05 02 LDX    $0502
601E: 41 07 05 00 LDD    $0500
6022: 63 09       BNE    $602D
6024: 43 D7       LDX    D,U
6026: 54 00 02    ADDD   #$0002
6029: 58 07 05 00 STD    $0500
602D: 13 D7       LDB    D,U
602F: 35 3F       CMPB   #$3F
6031: 73 30       BEQ    $6063
6033: 35 2F       CMPB   #$2F
6035: 63 09       BNE    $6040
6037: 41 07 05 00 LDD    $0500
603B: 54 00 01    ADDD   #$0001
603E: 60 E4       BRA    $6024
6040: 1D A0       SUBB   #$A0
6042: 12 07 05 07 LDA    $0507
6046: 3A 25 E0 00 STA    #$-2000,X
604A: 3B 20       STB    ,X+
604C: 59 07 05 02 STX    $0502
6050: 35 A0       CMPB   #$A0
6052: 73 03       BEQ    $6057
6054: AB 9F 84    LBSR   $FFDB
6057: 41 07 05 00 LDD    $0500
605B: 54 00 01    ADDD   #$0001
605E: 58 07 05 00 STD    $0500
6062: 8F          RTS
6063: 82 07 05 04 CLR    $0504
6067: 82 07 05 00 CLR    $0500
606B: 82 07 05 01 CLR    $0501
606F: 8F          RTS
lb3_6070:    	; [global]
6070: 41 07 05 27 LDD    $0527
6074: 56 00 01    SUBD   #$0001
6077: 58 07 05 27 STD    $0527
607B: 63 15       BNE    $6092
607D: 82 C4 1B    CLR    <$1B
6080: 46 5C 00    LDU    #$5C00
6083: 11 03       LDB    #$03
6085: 12 56       LDA    ,U
6087: 24 7F       ANDA   #$7F
6089: 3A 56       STA    ,U
608B: 0A 54 08    LEAU   #$08,U
608E: 8D          DECB
608F: 63 F4       BNE    $6085
6091: 8F          RTS
6092: 93          LSRA
6093: 97          RORB
6094: 93          LSRA
6095: 97          RORB
6096: 93          LSRA
6097: 97          RORB
6098: 93          LSRA
6099: 97          RORB
609A: 93          LSRA
609B: 97          RORB
609C: 93          LSRA
609D: 97          RORB
609E: 44 5C 00    LDY    #$5C00
60A1: 15 40       ADDB   #$40
60A3: 10 02       LDA    #$02
60A5: 58 34 01    STD    #$01,Y
60A8: 12 36       LDA    ,Y
60AA: 30 80       ORA    #$80
60AC: 3A 36       STA    ,Y
60AE: 10 83       LDA    #$83
60B0: 3A 34 03    STA    #$03,Y
60B3: 40 00 78    LDD    #$0078
60B6: 58 34 04    STD    #$04,Y
60B9: 40 00 F8    LDD    #$00F8
60BC: 58 34 06    STD    #$06,Y
60BF: 09 34 08    LEAY   #$08,Y
60C2: 12 36       LDA    ,Y
60C4: 30 80       ORA    #$80
60C6: 3A 36       STA    ,Y
60C8: 12 34 08    LDA    #$08,Y
60CB: 30 80       ORA    #$80
60CD: 3A 34 08    STA    #$08,Y
60D0: 10 84       LDA    #$84
60D2: 3A 34 03    STA    #$03,Y
60D5: 3A 34 0B    STA    #$0B,Y
60D8: 40 22 7C    LDD    #$227C
60DB: 58 34 01    STD    #$01,Y
60DE: 40 22 7E    LDD    #$227E
60E1: 58 34 09    STD    #$09,Y
60E4: 40 00 90    LDD    #$0090
60E7: 58 34 04    STD    #$04,Y
60EA: 58 34 0C    STD    #$0C,Y
60ED: 40 00 E0    LDD    #$00E0
60F0: 58 34 06    STD    #$06,Y
60F3: 54 00 20    ADDD   #$0020
60F6: 58 34 0E    STD    #$0E,Y
60F9: 8F          RTS
lb3_60fa:   	; [global]
60FA: 12 07 05 62 LDA    $0562
60FE: 16 07 05 64 ADDA   $0564
6102: 73 F5       BEQ    $60F9
6104: 41 07 05 27 LDD    $0527
6108: 8D          DECB
6109: 3B 07 05 28 STB    $0528
610D: 63 EA       BNE    $60F9
610F: 24 0F       ANDA   #$0F
6111: 8C          DECA
6112: 65 12       BPL    $6126
6114: 12 07 05 27 LDA    $0527
6118: 1C 07       SUBA   #$07
611A: 34 F0       CMPA   #$F0
611C: 72 02       BCS    $6120
611E: 10 99       LDA    #$99
6120: 3A 07 05 27 STA    $0527
6124: 60 19       BRA    $613F
6126: 12 07 05 27 LDA    $0527
612A: 8C          DECA
612B: 3A 07 05 27 STA    $0527
612F: 63 0E       BNE    $613F
6131: 82 07 05 62 CLR    $0562
6135: 82 07 05 64 CLR    $0564
6139: 11 01       LDB    #$01
613B: 3B 07 05 28 STB    $0528
613F: 3F 90       TFR    A,B
6141: 94          LSRB
6142: 94          LSRB
6143: 94          LSRB
6144: 94          LSRB
6145: 24 0F       ANDA   #$0F
6147: 3A C4 AB    STA    <$AB
614A: 46 00 00    LDU    #$0000
614D: 5B C4 AC    STU    <$AC
6150: 44 5C B8    LDY    #$5CB8
6153: 15 40       ADDB   #$40
6155: 10 02       LDA    #$02
6157: 58 34 01    STD    #$01,Y
615A: 12 36       LDA    ,Y
615C: 30 80       ORA    #$80
615E: 3A 36       STA    ,Y
6160: 10 80       LDA    #$80
6162: 3A 34 03    STA    #$03,Y
6165: 40 00 C8    LDD    #$00C8
6168: 58 34 04    STD    #$04,Y
616B: 40 00 F0    LDD    #$00F0
616E: 55 C4 AC    ADDD   <$AC
6171: 58 34 06    STD    #$06,Y
6174: 09 34 08    LEAY   #$08,Y
6177: 4E 5C C8    CMPY   #$5CC8
617A: 6A FF 7C    LBCC   $60F9
617D: 11 10       LDB    #$10
617F: 3B C4 AD    STB    <$AD
6182: 13 C4 AB    LDB    <$AB
6185: 60 CC       BRA    $6153
lb3_6187:  ; [global]
6187: 44 5C 00    LDY    #$5C00
618A: 11 03       LDB    #$03
618C: 12 36       LDA    ,Y
618E: 24 7F       ANDA   #$7F
6190: 3A 36       STA    ,Y
6192: 09 34 08    LEAY   #$08,Y
6195: 8D          DECB
6196: 63 F4       BNE    $618C
6198: 8F          RTS
lb3_6199:   ; [global]
6199: 40 00 00    LDD    #$0000
619C: 58 24 39    STD    #$39,X
619F: 0C 40       PUSHS  U
61A1: 46 0A 00    LDU    #$0A00
61A4: 12 54 00    LDA    #$00,U
61A7: 73 4A       BEQ    $61F3
61A9: 12 54 0E    LDA    #$0E,U
61AC: 1C 0A       SUBA   #$0A
61AE: 36 24 0E    CMPA   #$0E,X
61B1: 62 40       BCC    $61F3
61B3: 14 14       ADDA   #$14
61B5: 36 24 0E    CMPA   #$0E,X
61B8: 72 39       BCS    $61F3
61BA: 12 54 18    LDA    #$18,U
61BD: 34 02       CMPA   #$02
61BF: 73 15       BEQ    $61D6
61C1: 41 24 08    LDD    #$08,X
61C4: 56 00 0A    SUBD   #$000A
61C7: 4B 54 08    CMPD   #$08,U
61CA: 62 27       BCC    $61F3
61CC: 54 00 14    ADDD   #$0014
61CF: 4B 54 08    CMPD   #$08,U
61D2: 72 1F       BCS    $61F3
61D4: 60 13       BRA    $61E9
61D6: 41 24 08    LDD    #$08,X
61D9: 56 00 14    SUBD   #$0014
61DC: 4B 54 08    CMPD   #$08,U
61DF: 62 12       BCC    $61F3
61E1: 54 00 1E    ADDD   #$001E
61E4: 4B 54 08    CMPD   #$08,U
61E7: 72 0A       BCS    $61F3
61E9: 41 54 12    LDD    #$12,U
61EC: 63 05       BNE    $61F3
61EE: 5B 24 39    STU    #$39,X
61F1: 60 08       BRA    $61FB
61F3: 0A 54 40    LEAU   #$40,U
61F6: 50 0B A0    CMPU   #$0BA0
61F9: 72 A9       BCS    $61A4
61FB: 0E C0       PULLS  U,PC
61FD: 10 12       LDA    #$12
61FF: 3A 07 3C 80 STA    $3C80
6203: 8F          RTS
6204: 10 0A       LDA    #$0A
6206: 3A 07 05 04 STA    $0504
620A: 40 01 13    LDD    #$0113
620D: 68 9D BC    LBRA   $FFCC
lb3_6210: 	; [global]
6210: 13 07 18 B2 LDB    $18B2
6214: 9D          ASLB
6215: 46 7F 39    LDU    #jump_table_7f39
6218: A8 D9       JMP    [B,U]	; [indirect_jump] [nb_entries=14]
621A: 82 07 18 75 CLR    $1875
621E: 12 C4 06    LDA    <$06
6221: 8C          DECA
6222: 73 12       BEQ    $6236
6224: 40 70 70    LDD    #$7070
6227: 42 05 A2    LDX    #$05A2
622A: 4B 21       CMPD   ,X++
622C: 63 08       BNE    $6236
622E: 4B 26       CMPD   ,X
6230: 63 04       BNE    $6236
6232: 8B 07 18 75 INC    $1875
6236: 40 60 00    LDD    #$6000
6239: 58 C4 E0    STD    <$E0
623C: 58 C4 E2    STD    <$E2
623F: 58 C4 E4    STD    <$E4
6242: 58 C4 E6    STD    <$E6
6245: 10 06       LDA    #$06
6247: 3A 07 18 8B STA    $188B
624B: 8B 07 18 B2 INC    $18B2
624F: 80          CLRA
6250: 81          CLRB
6251: 3A 07 18 92 STA    $1892
6255: 3A 07 18 93 STA    $1893
6259: 3A 07 18 80 STA    $1880
625D: 58 07 18 76 STD    $1876
6261: 58 07 18 78 STD    $1878
6265: 58 07 18 7A STD    $187A
6269: 58 07 18 7C STD    $187C
626D: AB 00 A8    LBSR   $6318
6270: AB 9D 62    LBSR   $FFD5
6273: AB 9D 4A    LBSR   $FFC0
6276: AB 9D 4D    LBSR   $FFC6
6279: AB 9D 47    LBSR   $FFC3
627C: AB 9D 4A    LBSR   $FFC9
627F: AB FF 7B    LBSR   $61FD
6282: AB FF 7F    LBSR   $6204
6285: 46 05 A2    LDU    #$05A2
6288: 11 04       LDB    #$04
628A: 12 56       LDA    ,U
628C: 34 0A       CMPA   #$0A
628E: 72 04       BCS    $6294
6290: 10 70       LDA    #$70
6292: 3A 56       STA    ,U
6294: 0A 54 01    LEAU   #$01,U
6297: 8D          DECB
6298: 63 F0       BNE    $628A
629A: 8F          RTS
629B: 41 56       LDD    ,U
629D: 3E 10       EXG    A,B
629F: 58 C4 B2    STD    <$B2
62A2: 13 C4 B9    LDB    <$B9
62A5: B2          SEX
62A6: 55 C4 B2    ADDD   <$B2
62A9: 3E 10       EXG    A,B
62AB: 58 56       STD    ,U
62AD: 8F          RTS
62AE: 12 07 18 7E LDA    $187E
62B2: 63 2D       BNE    $62E1
62B4: 46 18 76    LDU    #$1876
62B7: 80          CLRA
62B8: 3A C4 B0    STA    <$B0
62BB: 9C          ASLA
62BC: 43 D0       LDX    A,U
62BE: 73 12       BEQ    $62D2
62C0: 10 0C       LDA    #$0C
62C2: 3A C4 B1    STA    <$B1
62C5: 12 26       LDA    ,X
62C7: 14 40       ADDA   #$40
62C9: 3F 90       TFR    A,B
62CB: 58 21       STD    ,X++
62CD: 8E C4 B1    DEC    <$B1
62D0: 63 F9       BNE    $62CB
62D2: 12 C4 B0    LDA    <$B0
62D5: 89          INCA
62D6: 34 04       CMPA   #$04
62D8: 63 DE       BNE    $62B8
62DA: 10 06       LDA    #$06
62DC: 3A 07 18 7E STA    $187E
62E0: 8F          RTS
62E1: 8E 07 18 7E DEC    $187E
62E5: 8F          RTS
62E6: AB FF C5    LBSR   $62AE
62E9: 12 07 18 92 LDA    $1892
62ED: 34 0A       CMPA   #$0A
62EF: 62 68       BCC    $6359
62F1: 13 07 18 95 LDB    $1895
62F5: 37 07 18 92 CMPB   $1892
62F9: 63 13       BNE    $630E
62FB: 44 7F 55    LDY    #$7F55
62FE: 13 B1       LDB    B,Y
6300: 3B 07 18 96 STB    $1896
6304: 8B 07 18 B2 INC    $18B2
6308: 82 07 18 80 CLR    $1880
630C: 60 09       BRA    $6317
630E: 13 07 18 93 LDB    $1893
6312: 73 4C       BEQ    $6360
6314: 68 00 8A    LBRA   $63A1
6317: 8F          RTS
6318: 10 60       LDA    #$60
631A: 3A 07 18 95 STA    $1895
631E: 42 05 A2    LDX    #$05A2
6321: 81          CLRB
6322: 10 60       LDA    #$60
6324: 3A C4 B3    STA    <$B3
6327: 12 26       LDA    ,X
6329: 36 C4 B3    CMPA   <$B3
632C: 62 09       BCC    $6337
632E: 3A C4 B3    STA    <$B3
6331: 59 C4 AD    STX    <$AD
6334: 3B C4 AB    STB    <$AB
6337: 08 24 01    LEAX   #$01,X
633A: 8A          INCB
633B: 35 04       CMPB   #$04
633D: 63 E8       BNE    $6327
633F: 12 C4 B3    LDA    <$B3
6342: 34 60       CMPA   #$60
6344: 73 12       BEQ    $6358
6346: 3A 07 18 95 STA    $1895
634A: 43 C4 AD    LDX    <$AD
634D: 10 70       LDA    #$70
634F: 3A 26       STA    ,X
6351: 13 C4 AB    LDB    <$AB
6354: 3B 07 18 87 STB    $1887
6358: 8F          RTS
6359: 10 03       LDA    #$03
635B: 3A 07 18 B2 STA    $18B2
635F: 8F          RTS
6360: 9C          ASLA
6361: 9C          ASLA
6362: 46 7E 76    LDU    #$7E76
6365: 43 D0       LDX    A,U
6367: 14 02       ADDA   #$02
6369: 47 D0       LDU    A,U
636B: 59 07 18 8C STX    $188C
636F: 5B 07 18 8E STU    $188E
6373: 46 7E 9E    LDU    #$7E9E
6376: 12 07 18 92 LDA    $1892
637A: 9C          ASLA
637B: 47 D0       LDU    A,U
637D: 5B 07 18 90 STU    $1890
6381: 82 C4 AE    CLR    <$AE
6384: AB 00 51    LBSR   $63D8
6387: 8B 07 18 93 INC    $1893
638B: 12 07 18 92 LDA    $1892
638F: 24 01       ANDA   #$01
6391: 73 07       BEQ    $639A
6393: 10 15       LDA    #$15
6395: 3A 07 18 94 STA    $1894
6399: 8F          RTS
639A: 10 16       LDA    #$16
639C: 3A 07 18 94 STA    $1894
63A0: 8F          RTS
63A1: 12 07 18 94 LDA    $1894
63A5: 73 1F       BEQ    $63C6
63A7: 8E 07 18 94 DEC    $1894
63AB: 47 07 18 90 LDU    $1890
63AF: 12 07 18 92 LDA    $1892
63B3: 24 01       ANDA   #$01
63B5: 73 07       BEQ    $63BE
63B7: 10 F4       LDA    #$F4
63B9: 3A C4 B9    STA    <$B9
63BC: 60 05       BRA    $63C3
63BE: 10 0C       LDA    #$0C
63C0: 3A C4 B9    STA    <$B9
63C3: 68 FE D5    LBRA   $629B
63C6: 43 07 18 90 LDX    $1890
63CA: 40 08 01    LDD    #$0801
63CD: 58 26       STD    ,X
63CF: 8B 07 18 92 INC    $1892
63D3: 82 07 18 93 CLR    $1893
63D7: 8F          RTS
63D8: 12 07 18 92 LDA    $1892
63DC: 3F 90       TFR    A,B
63DE: 44 7E 6C    LDY    #$7E6C
63E1: 12 B0       LDA    A,Y
63E3: 3A C4 AA    STA    <$AA
63E6: 44 1A 40    LDY    #$1A40
63E9: 10 07       LDA    #$07
63EB: B3          MUL
63EC: 09 B1       LEAY   B,Y
63EE: AB 00 69    LBSR   $645A
63F1: 43 07 18 8C LDX    $188C
63F5: 08 24 06    LEAX   #$06,X
63F8: 59 07 18 8C STX    $188C
63FC: 43 07 18 8E LDX    $188E
6400: 08 24 06    LEAX   #$06,X
6403: 59 07 18 8E STX    $188E
6407: AB 00 73    LBSR   $647D
640A: 12 C4 AE    LDA    <$AE
640D: 73 18       BEQ    $6427
640F: 43 07 18 8C LDX    $188C
6413: 08 24 08    LEAX   #$08,X
6416: 59 07 18 8C STX    $188C
641A: 43 07 18 8E LDX    $188E
641E: 08 24 08    LEAX   #$08,X
6421: 59 07 18 8E STX    $188E
6425: 60 16       BRA    $643D
6427: 43 07 18 8C LDX    $188C
642B: 08 24 C8    LEAX   #$-38,X
642E: 59 07 18 8C STX    $188C
6432: 43 07 18 8E LDX    $188E
6436: 08 24 C8    LEAX   #$-38,X
6439: 59 07 18 8E STX    $188E
643D: AB 00 90    LBSR   $64D0
6440: 43 07 18 8C LDX    $188C
6444: 08 24 06    LEAX   #$06,X
6447: 59 07 18 8C STX    $188C
644B: 43 07 18 8E LDX    $188E
644F: 08 24 06    LEAX   #$06,X
6452: 59 07 18 8E STX    $188E
6456: AB 00 A3    LBSR   $64FC
6459: 8F          RTS
645A: 43 07 18 8C LDX    $188C
645E: 47 07 18 8E LDU    $188E
6462: 12 C4 AA    LDA    <$AA
6465: 13 C4 AA    LDB    <$AA
6468: 58 26       STD    ,X
646A: 13 30       LDB    ,Y+
646C: 35 09       CMPB   #$09
646E: 73 06       BEQ    $6476
6470: 8A          INCB
6471: 10 10       LDA    #$10
6473: 58 56       STD    ,U
6475: 8F          RTS
6476: 10 01       LDA    #$01
6478: 11 00       LDB    #$00
647A: 58 56       STD    ,U
647C: 8F          RTS
647D: 43 07 18 8C LDX    $188C
6481: 47 07 18 8E LDU    $188E
6485: 12 C4 AA    LDA    <$AA
6488: 13 C4 AA    LDB    <$AA
648B: 58 21       STD    ,X++
648D: 58 26       STD    ,X
648F: 10 02       LDA    #$02
6491: 3A C4 AC    STA    <$AC
6494: 82 C4 B2    CLR    <$B2
6497: 12 30       LDA    ,Y+
6499: 3F 90       TFR    A,B
649B: 25 0F       ANDB   #$0F
649D: 93          LSRA
649E: 93          LSRA
649F: 93          LSRA
64A0: 93          LSRA
64A1: 3A C4 B0    STA    <$B0
64A4: 63 09       BNE    $64AF
64A6: 12 C4 B2    LDA    <$B2
64A9: 63 04       BNE    $64AF
64AB: 10 10       LDA    #$10
64AD: 60 06       BRA    $64B5
64AF: 8B C4 B2    INC    <$B2
64B2: 12 C4 B0    LDA    <$B0
64B5: 3A 50       STA    ,U+
64B7: 3B C4 B0    STB    <$B0
64BA: 63 09       BNE    $64C5
64BC: 12 C4 B2    LDA    <$B2
64BF: 63 04       BNE    $64C5
64C1: 11 10       LDB    #$10
64C3: 60 03       BRA    $64C8
64C5: 8B C4 B2    INC    <$B2
64C8: 3B 50       STB    ,U+
64CA: 8E C4 AC    DEC    <$AC
64CD: 63 C8       BNE    $6497
64CF: 8F          RTS
64D0: 43 07 18 8C LDX    $188C
64D4: 47 07 18 8E LDU    $188E
64D8: 12 C4 AA    LDA    <$AA
64DB: 13 C4 AA    LDB    <$AA
64DE: 58 21       STD    ,X++
64E0: 3A 26       STA    ,X
64E2: 12 30       LDA    ,Y+
64E4: 34 09       CMPA   #$09
64E6: 73 09       BEQ    $64F1
64E8: 11 10       LDB    #$10
64EA: 3B 50       STB    ,U+
64EC: 3A 50       STA    ,U+
64EE: 3B 56       STB    ,U
64F0: 8F          RTS
64F1: 10 15       LDA    #$15
64F3: 11 1E       LDB    #$1E
64F5: 58 51       STD    ,U++
64F7: 10 14       LDA    #$14
64F9: 3A 56       STA    ,U
64FB: 8F          RTS
64FC: 43 07 18 8C LDX    $188C
6500: 47 07 18 8E LDU    $188E
6504: 12 C4 AA    LDA    <$AA
6507: 13 C4 AA    LDB    <$AA
650A: 58 21       STD    ,X++
650C: 3A 26       STA    ,X
650E: 41 31       LDD    ,Y++
6510: 58 51       STD    ,U++
6512: 12 30       LDA    ,Y+
6514: 3A 56       STA    ,U
6516: 8F          RTS
6517: 12 07 18 80 LDA    $1880
651B: 34 09       CMPA   #$09
651D: 72 05       BCS    $6524
651F: 82 07 18 80 CLR    $1880
6523: 80          CLRA
6524: 9C          ASLA
6525: 42 7F 45    LDX    #jump_table_7f45
6528: A9 A8       JSR    [A,X]        ; [indirect_jump] [nb_entries=8]
652A: 68 FD 81    LBRA   $62AE
652D: 42 09 00    LDX    #$0900
6530: 12 07 18 87 LDA    $1887
6534: 73 02       BEQ    $6538
6536: 10 03       LDA    #$03
6538: 3A 24 34    STA    #$34,X
653B: 10 00       LDA    #$00
653D: 3A 24 33    STA    #$33,X
6540: 46 7F 71    LDU    #$7F71
6543: 60 2E       BRA    $6573
6545: 42 0E 40    LDX    #$0E40
6548: 12 C4 AB    LDA    <$AB
654B: 11 40       LDB    #$40
654D: B3          MUL
654E: 08 A7       LEAX   D,X
6550: 46 7F 5F    LDU    #$7F5F
6553: 10 05       LDA    #$05
6555: 3A 24 33    STA    #$33,X
6558: 12 07 18 8B LDA    $188B
655C: 2C 03       EORA   #$03
655E: 3A 07 18 8B STA    $188B
6562: 3A 24 34    STA    #$34,X
6565: 82 24 20    CLR    #$20,X
6568: 44 7F 83    LDY    #$7F83
656B: 12 C4 AB    LDA    <$AB
656E: 12 B0       LDA    A,Y
6570: 3A 24 21    STA    #$21,X
6573: 10 09       LDA    #$09
6575: 3A C4 AA    STA    <$AA
6578: 41 51       LDD    ,U++
657A: 58 21       STD    ,X++
657C: 8E C4 AA    DEC    <$AA
657F: 63 F7       BNE    $6578
6581: 8F          RTS
6582: AB FF A8    LBSR   $652D
6585: 82 C4 AB    CLR    <$AB
6588: AB FF BA    LBSR   $6545
658B: 12 C4 AB    LDA    <$AB
658E: 89          INCA
658F: 3A C4 AB    STA    <$AB
6592: 34 04       CMPA   #$04
6594: 63 F2       BNE    $6588
6596: 8B 07 18 80 INC    $1880
659A: 10 04       LDA    #$04
659C: 3A 07 18 82 STA    $1882
65A0: 10 9C       LDA    #$9C
65A2: 3A 07 18 81 STA    $1881
65A6: 8F          RTS
65A7: 42 0E 40    LDX    #$0E40
65AA: 82 C4 AD    CLR    <$AD
65AD: 46 7F 2D    LDU    #jump_table_7f2d
65B0: 12 24 20    LDA    #$20,X
65B3: 9C          ASLA
65B4: A9 D8       JSR    [A,U]        ; [indirect_jump] [nb_entries=20]
65B6: 08 24 40    LEAX   #$40,X
65B9: 8B C4 AD    INC    <$AD
65BC: 12 C4 AD    LDA    <$AD
65BF: 34 04       CMPA   #$04
65C1: 63 EA       BNE    $65AD
65C3: 8F          RTS
65C4: 8E 24 21    DEC    #$21,X
65C7: 63 0E       BNE    $65D7
65C9: 40 FE 80    LDD    #$FE80
65CC: 58 24 0B    STD    #$0B,X
65CF: 10 A7       LDA    #$A7
65D1: 3A 24 21    STA    #$21,X
65D4: 8B 24 20    INC    #$20,X
65D7: 8F          RTS
65D8: 8E 24 21    DEC    #$21,X
65DB: 63 33       BNE    $6610
65DD: 4C 0E C0    CMPX   #$0EC0
65E0: 62 05       BCC    $65E7
65E2: AB 99 ED    LBSR   $FFD2
65E5: 60 03       BRA    $65EA
65E7: AB 99 E5    LBSR   $FFCF
65EA: 10 04       LDA    #$04
65EC: 3A 24 02    STA    #$02,X
65EF: 10 FF       LDA    #$FF
65F1: 3A 24 03    STA    #$03,X
65F4: 12 C4 AD    LDA    <$AD
65F7: 9C          ASLA
65F8: 9C          ASLA
65F9: 46 7F 87    LDU    #$7F87
65FC: 0A D0       LEAU   A,U
65FE: 41 51       LDD    ,U++
6600: 58 24 0B    STD    #$0B,X
6603: 41 56       LDD    ,U
6605: 58 24 14    STD    #$14,X
6608: 10 FF       LDA    #$FF
660A: 3A 24 35    STA    #$35,X
660D: 8B 24 20    INC    #$20,X
6610: 8F          RTS
6611: 8E 07 18 81 DEC    $1881
6615: 63 29       BNE    $6640
6617: 42 09 00    LDX    #$0900
661A: 12 07 18 82 LDA    $1882
661E: 34 03       CMPA   #$03
6620: 62 04       BCC    $6626
6622: 10 15       LDA    #$15
6624: 60 02       BRA    $6628
6626: 10 13       LDA    #$13
6628: 3A 24 02    STA    #$02,X
662B: 10 FF       LDA    #$FF
662D: 3A 24 03    STA    #$03,X
6630: 10 28       LDA    #$28
6632: 3A 07 18 81 STA    $1881
6636: 8E 07 18 82 DEC    $1882
663A: 63 04       BNE    $6640
663C: 8B 07 18 80 INC    $1880
6640: 8F          RTS
6641: 12 24 35    LDA    #$35,X
6644: 75 03       BMI    $6649
6646: 8B 24 20    INC    #$20,X
6649: 8F          RTS
664A: 59 C4 D5    STX    <$D5
664D: 10 10       LDA    #$10
664F: 3A C4 AC    STA    <$AC
6652: 80          CLRA
6653: 81          CLRB
6654: 58 21       STD    ,X++
6656: 8E C4 AC    DEC    <$AC
6659: 63 F9       BNE    $6654
665B: 43 C4 D5    LDX    <$D5
665E: 12 C4 AD    LDA    <$AD
6661: 46 7F 97    LDU    #jump_table_7f97
6664: 9C          ASLA
6665: A9 D8       JSR    [A,U]        ; [indirect_jump] [nb_entries=4]
6667: 43 C4 D5    LDX    <$D5
666A: 8F          RTS
666B: AB FF DC    LBSR   $664A
666E: 8F          RTS
666F: 41 24 12    LDD    #$12,X
6672: 63 06       BNE    $667A
6674: AB FF F4    LBSR   $666B
6677: 8B 24 20    INC    #$20,X
667A: 8F          RTS
667B: 12 26       LDA    ,X
667D: 30 80       ORA    #$80
667F: 3A 26       STA    ,X
6681: 8F          RTS
6682: 81          CLRB
6683: 58 24 03    STD    #$03,X
6686: 10 04       LDA    #$04
6688: 3A 24 01    STA    #$01,X
668B: 10 21       LDA    #$21
668D: 58 24 05    STD    #$05,X
6690: 8F          RTS
6691: 81          CLRB
6692: 58 24 03    STD    #$03,X
6695: 10 04       LDA    #$04
6697: 3A 24 01    STA    #$01,X
669A: 40 21 01    LDD    #$2101
669D: 58 24 05    STD    #$05,X
66A0: 8F          RTS
66A1: 42 5C 28    LDX    #$5C28
66A4: 12 07 18 92 LDA    $1892
66A8: 11 07       LDB    #$07
66AA: B3          MUL
66AB: 15 03       ADDB   #$03
66AD: 46 1A 40    LDU    #$1A40
66B0: 0A D1       LEAU   B,U
66B2: 12 56       LDA    ,U
66B4: 34 09       CMPA   #$09
66B6: 63 11       BNE    $66C9
66B8: 40 4E 57    LDD    #$4E57
66BB: 3A C4 B5    STA    <$B5
66BE: 3B C4 B4    STB    <$B4
66C1: 10 4D       LDA    #$4D
66C3: 3A C4 B3    STA    <$B3
66C6: 68 00 10    LBRA   $66D9
66C9: 24 0F       ANDA   #$0F
66CB: 14 40       ADDA   #$40
66CD: 3A C4 B4    STA    <$B4
66D0: 40 74 74    LDD    #$7474
66D3: 3A C4 B3    STA    <$B3
66D6: 3B C4 B5    STB    <$B5
66D9: AB FF 9F    LBSR   $667B
66DC: 10 09       LDA    #$09
66DE: AB FF B0    LBSR   $6691
66E1: 10 18       LDA    #$18
66E3: 3A 24 07    STA    #$07,X
66E6: 12 C4 B5    LDA    <$B5
66E9: 3A 24 02    STA    #$02,X
66EC: 08 24 08    LEAX   #$08,X
66EF: AB FF 89    LBSR   $667B
66F2: 10 09       LDA    #$09
66F4: AB FF 9A    LBSR   $6691
66F7: 10 28       LDA    #$28
66F9: 3A 24 07    STA    #$07,X
66FC: 12 C4 B4    LDA    <$B4
66FF: 3A 24 02    STA    #$02,X
6702: 08 24 08    LEAX   #$08,X
6705: AB FF 73    LBSR   $667B
6708: 10 09       LDA    #$09
670A: AB FF 84    LBSR   $6691
670D: 10 38       LDA    #$38
670F: 3A 24 07    STA    #$07,X
6712: 12 C4 B3    LDA    <$B3
6715: 3A 24 02    STA    #$02,X
6718: 8F          RTS
6719: 10 01       LDA    #$01
671B: 3A C4 B7    STA    <$B7
671E: 42 5C 40    LDX    #$5C40
6721: 12 07 18 92 LDA    $1892
6725: 11 07       LDB    #$07
6727: B3          MUL
6728: 46 1A 40    LDU    #$1A40
672B: 15 01       ADDB   #$01
672D: 0A D1       LEAU   B,U
672F: 12 56       LDA    ,U
6731: 24 0F       ANDA   #$0F
6733: 14 40       ADDA   #$40
6735: 3A C4 B3    STA    <$B3
6738: 12 50       LDA    ,U+
673A: 93          LSRA
673B: 93          LSRA
673C: 93          LSRA
673D: 93          LSRA
673E: 14 40       ADDA   #$40
6740: 3A C4 B4    STA    <$B4
6743: 12 56       LDA    ,U
6745: 24 0F       ANDA   #$0F
6747: 14 40       ADDA   #$40
6749: 3A C4 B5    STA    <$B5
674C: 12 56       LDA    ,U
674E: 93          LSRA
674F: 93          LSRA
6750: 93          LSRA
6751: 93          LSRA
6752: 14 40       ADDA   #$40
6754: 3A C4 B6    STA    <$B6
6757: AB 00 56    LBSR   $67B0
675A: AB FF 1E    LBSR   $667B
675D: 10 08       LDA    #$08
675F: AB FF 20    LBSR   $6682
6762: 10 C8       LDA    #$C8
6764: 3A 24 07    STA    #$07,X
6767: 12 C4 B4    LDA    <$B4
676A: 3A 24 02    STA    #$02,X
676D: 08 24 08    LEAX   #$08,X
6770: AB FF 08    LBSR   $667B
6773: 10 08       LDA    #$08
6775: AB FF 0A    LBSR   $6682
6778: 10 D8       LDA    #$D8
677A: 3A 24 07    STA    #$07,X
677D: 12 C4 B3    LDA    <$B3
6780: 3A 24 02    STA    #$02,X
6783: 08 24 08    LEAX   #$08,X
6786: AB FE F2    LBSR   $667B
6789: 10 08       LDA    #$08
678B: AB FE F4    LBSR   $6682
678E: 10 E8       LDA    #$E8
6790: 3A 24 07    STA    #$07,X
6793: 12 C4 B6    LDA    <$B6
6796: 3A 24 02    STA    #$02,X
6799: 08 24 08    LEAX   #$08,X
679C: AB FE DC    LBSR   $667B
679F: 10 08       LDA    #$08
67A1: AB FE DE    LBSR   $6682
67A4: 10 F8       LDA    #$F8
67A6: 3A 24 07    STA    #$07,X
67A9: 12 C4 B5    LDA    <$B5
67AC: 3A 24 02    STA    #$02,X
67AF: 8F          RTS
67B0: 12 C4 B4    LDA    <$B4
67B3: 34 40       CMPA   #$40
67B5: 63 1D       BNE    $67D4
67B7: 10 74       LDA    #$74
67B9: 3A C4 B4    STA    <$B4
67BC: 12 C4 B3    LDA    <$B3
67BF: 34 40       CMPA   #$40
67C1: 63 11       BNE    $67D4
67C3: 10 74       LDA    #$74
67C5: 3A C4 B3    STA    <$B3
67C8: 12 C4 B6    LDA    <$B6
67CB: 34 40       CMPA   #$40
67CD: 63 05       BNE    $67D4
67CF: 10 74       LDA    #$74
67D1: 3A C4 B6    STA    <$B6
67D4: 8F          RTS
67D5: 44 7E F2    LDY    #$7EF2
67D8: 42 5C 10    LDX    #$5C10
67DB: 12 07 18 92 LDA    $1892
67DF: 11 07       LDB    #$07
67E1: B3          MUL
67E2: 15 04       ADDB   #$04
67E4: 46 1A 40    LDU    #$1A40
67E7: 0A D1       LEAU   B,U
67E9: AB FE 8F    LBSR   $667B
67EC: 10 0A       LDA    #$0A
67EE: AB FE A0    LBSR   $6691
67F1: 10 58       LDA    #$58
67F3: 3A 24 07    STA    #$07,X
67F6: 12 50       LDA    ,U+
67F8: 12 B0       LDA    A,Y
67FA: 14 40       ADDA   #$40
67FC: 3A 24 02    STA    #$02,X
67FF: 08 24 08    LEAX   #$08,X
6802: AB FE 76    LBSR   $667B
6805: 10 0A       LDA    #$0A
6807: AB FE 87    LBSR   $6691
680A: 10 68       LDA    #$68
680C: 3A 24 07    STA    #$07,X
680F: 12 50       LDA    ,U+
6811: 12 B0       LDA    A,Y
6813: 14 40       ADDA   #$40
6815: 3A 24 02    STA    #$02,X
6818: 08 24 08    LEAX   #$08,X
681B: AB FE 5D    LBSR   $667B
681E: 10 0A       LDA    #$0A
6820: AB FE 6E    LBSR   $6691
6823: 10 78       LDA    #$78
6825: 3A 24 07    STA    #$07,X
6828: 12 50       LDA    ,U+
682A: 12 B0       LDA    A,Y
682C: 14 40       ADDA   #$40
682E: 3A 24 02    STA    #$02,X
6831: 8F          RTS
6832: 42 5C 60    LDX    #$5C60
6835: 12 07 18 92 LDA    $1892
6839: 34 09       CMPA   #$09
683B: 63 0B       BNE    $6848
683D: 10 40       LDA    #$40
683F: 3A C4 B3    STA    <$B3
6842: 89          INCA
6843: 3A C4 B4    STA    <$B4
6846: 60 0A       BRA    $6852
6848: 14 41       ADDA   #$41
684A: 3A C4 B3    STA    <$B3
684D: 10 74       LDA    #$74
684F: 3A C4 B4    STA    <$B4
6852: AB FE 26    LBSR   $667B
6855: 10 07       LDA    #$07
6857: AB FE 28    LBSR   $6682
685A: 10 98       LDA    #$98
685C: 3A 24 07    STA    #$07,X
685F: 12 C4 B4    LDA    <$B4
6862: 3A 24 02    STA    #$02,X
6865: 08 24 08    LEAX   #$08,X
6868: AB FE 10    LBSR   $667B
686B: 10 07       LDA    #$07
686D: AB FE 12    LBSR   $6682
6870: 10 A8       LDA    #$A8
6872: 3A 24 07    STA    #$07,X
6875: 12 C4 B3    LDA    <$B3
6878: 3A 24 02    STA    #$02,X
687B: 8F          RTS
687C: 8E 07 18 81 DEC    $1881
6880: 63 18       BNE    $689A
6882: 42 09 00    LDX    #$0900
6885: 10 01       LDA    #$01
6887: 3A 24 07    STA    #$07,X
688A: 40 38 FF    LDD    #$38FF
688D: 58 24 02    STD    #$02,X
6890: 40 FF 00    LDD    #$FF00
6893: 58 24 0B    STD    #$0B,X
6896: 8B 07 18 80 INC    $1880
689A: 8F          RTS
689B: 42 09 00    LDX    #$0900
689E: 41 24 08    LDD    #$08,X
68A1: 4A 00 70    CMPD   #$0070
68A4: 62 12       BCC    $68B8
68A6: 10 10       LDA    #$10
68A8: 3A C4 AF    STA    <$AF
68AB: 80          CLRA
68AC: 81          CLRB
68AD: 58 21       STD    ,X++
68AF: 8E C4 AF    DEC    <$AF
68B2: 63 F9       BNE    $68AD
68B4: 8B 07 18 80 INC    $1880
68B8: 8F          RTS
68B9: 12 C4 AD    LDA    <$AD
68BC: 9C          ASLA
68BD: 46 7F 25    LDU    #jump_table_7f25
68C0: A8 D8       JMP    [A,U]        ; [indirect_jump] [nb_entries=24]
68C2: 46 5C 10    LDU    #$5C10
68C5: 10 03       LDA    #$03
68C7: 3A C4 AF    STA    <$AF
68CA: 60 1C       BRA    $68E8
68CC: 46 5C 28    LDU    #$5C28
68CF: 10 03       LDA    #$03
68D1: 3A C4 AF    STA    <$AF
68D4: 60 12       BRA    $68E8
68D6: 46 5C 40    LDU    #$5C40
68D9: 10 04       LDA    #$04
68DB: 3A C4 AF    STA    <$AF
68DE: 60 08       BRA    $68E8
68E0: 46 5C 60    LDU    #$5C60
68E3: 10 02       LDA    #$02
68E5: 3A C4 AF    STA    <$AF
68E8: 12 54 05    LDA    #$05,U
68EB: 36 07 18 96 CMPA   $1896
68EF: 72 05       BCS    $68F6
68F1: 8B 24 20    INC    #$20,X
68F4: 60 0D       BRA    $6903
68F6: 14 04       ADDA   #$04
68F8: 3A 54 05    STA    #$05,U
68FB: 0A 54 08    LEAU   #$08,U
68FE: 8E C4 AF    DEC    <$AF
6901: 63 E5       BNE    $68E8
6903: 8F          RTS
6904: 12 C4 AD    LDA    <$AD
6907: 34 03       CMPA   #$03
6909: 63 1E       BNE    $6929
690B: 8B 07 18 80 INC    $1880
690F: 82 07 18 81 CLR    $1881
6913: 10 09       LDA    #$09
6915: 3A 07 18 82 STA    $1882
6919: 82 07 18 83 CLR    $1883
691D: 82 07 18 84 CLR    $1884
6921: 82 07 18 85 CLR    $1885
6925: 82 07 18 86 CLR    $1886
6929: 8F          RTS
692A: AB FC E4    LBSR   $6611
692D: 68 FC 77    LBRA   $65A7
6930: AB FF 49    LBSR   $687C
6933: 68 FC 71    LBRA   $65A7
6936: AB FF 62    LBSR   $689B
6939: 68 FC 6B    LBRA   $65A7
693C: 68 FC 68    LBRA   $65A7
693F: 46 5C 10    LDU    #$5C10
6942: 10 0C       LDA    #$0C
6944: 3A C4 AA    STA    <$AA
6947: 12 07 18 81 LDA    $1881
694B: 34 40       CMPA   #$40
694D: 73 50       BEQ    $699F
694F: 89          INCA
6950: 89          INCA
6951: 3A 07 18 81 STA    $1881
6955: 12 07 18 81 LDA    $1881
6959: 44 7E B2    LDY    #$7EB2
695C: 12 B0       LDA    A,Y
695E: 9C          ASLA
695F: 9C          ASLA
6960: 32 54 04    ORA    #$04,U
6963: 3A 54 04    STA    #$04,U
6966: 12 07 18 81 LDA    $1881
696A: 9C          ASLA
696B: 9C          ASLA
696C: 32 54 06    ORA    #$06,U
696F: 3A 54 06    STA    #$06,U
6972: 0A 54 08    LEAU   #$08,U
6975: 8E C4 AA    DEC    <$AA
6978: 63 DB       BNE    $6955
697A: AB 00 27    LBSR   $69A4
697D: AB 00 3C    LBSR   $69BC
6980: AB 00 51    LBSR   $69D4
6983: AB 00 66    LBSR   $69EC
6986: 8E 07 18 82 DEC    $1882
698A: 63 12       BNE    $699E
698C: AB 00 8A    LBSR   $6A19
698F: AB 00 AE    LBSR   $6A40
6992: AB 00 BB    LBSR   $6A50
6995: AB 00 C8    LBSR   $6A60
6998: 10 03       LDA    #$03
699A: 3A 07 18 82 STA    $1882
699E: 8F          RTS
699F: 8B 07 18 80 INC    $1880
69A3: 8F          RTS
69A4: 12 07 18 83 LDA    $1883
69A8: 14 D0       ADDA   #$D0
69AA: 3A 07 18 83 STA    $1883
69AE: 6A 00 67    LBCC   $6A18
69B1: 42 5C 10    LDX    #$5C10
69B4: 10 03       LDA    #$03
69B6: 3A C4 AA    STA    <$AA
69B9: 68 00 51    LBRA   $6A0D
69BC: 12 07 18 84 LDA    $1884
69C0: 14 53       ADDA   #$53
69C2: 3A 07 18 84 STA    $1884
69C6: 6A 00 4F    LBCC   $6A18
69C9: 42 5C 28    LDX    #$5C28
69CC: 10 03       LDA    #$03
69CE: 3A C4 AA    STA    <$AA
69D1: 68 00 39    LBRA   $6A0D
69D4: 12 07 18 85 LDA    $1885
69D8: 14 35       ADDA   #$35
69DA: 3A 07 18 85 STA    $1885
69DE: 6A 00 37    LBCC   $6A18
69E1: 42 5C 40    LDX    #$5C40
69E4: 10 04       LDA    #$04
69E6: 3A C4 AA    STA    <$AA
69E9: 68 00 15    LBRA   $6A01
69EC: 12 07 18 86 LDA    $1886
69F0: 14 2E       ADDA   #$2E
69F2: 3A 07 18 86 STA    $1886
69F6: 6A 00 1F    LBCC   $6A18
69F9: 42 5C 60    LDX    #$5C60
69FC: 10 02       LDA    #$02
69FE: 3A C4 AA    STA    <$AA
6A01: 8B 24 07    INC    #$07,X
6A04: 08 24 08    LEAX   #$08,X
6A07: 8E C4 AA    DEC    <$AA
6A0A: 63 F5       BNE    $6A01
6A0C: 8F          RTS
6A0D: 8E 24 07    DEC    #$07,X
6A10: 08 24 08    LEAX   #$08,X
6A13: 8E C4 AA    DEC    <$AA
6A16: 63 F5       BNE    $6A0D
6A18: 8F          RTS
6A19: 42 5C 18    LDX    #$5C18
6A1C: 10 02       LDA    #$02
6A1E: 3A C4 AA    STA    <$AA
6A21: 10 01       LDA    #$01
6A23: 3A C4 AD    STA    <$AD
6A26: 12 24 07    LDA    #$07,X
6A29: 1E C4 AD    SUBA   <$AD
6A2C: 3A 24 07    STA    #$07,X
6A2F: 10 01       LDA    #$01
6A31: 16 C4 AD    ADDA   <$AD
6A34: 3A C4 AD    STA    <$AD
6A37: 08 24 08    LEAX   #$08,X
6A3A: 8E C4 AA    DEC    <$AA
6A3D: 63 E7       BNE    $6A26
6A3F: 8F          RTS
6A40: 42 5C 30    LDX    #$5C30
6A43: 10 02       LDA    #$02
6A45: 3A C4 AA    STA    <$AA
6A48: 10 01       LDA    #$01
6A4A: 3A C4 AD    STA    <$AD
6A4D: 68 FF D6    LBRA   $6A26
6A50: 42 5C 48    LDX    #$5C48
6A53: 10 03       LDA    #$03
6A55: 3A C4 AA    STA    <$AA
6A58: 10 01       LDA    #$01
6A5A: 3A C4 AD    STA    <$AD
6A5D: 68 FF C6    LBRA   $6A26
6A60: 42 5C 68    LDX    #$5C68
6A63: 10 01       LDA    #$01
6A65: 3A C4 AD    STA    <$AD
6A68: 12 24 07    LDA    #$07,X
6A6B: 1E C4 AD    SUBA   <$AD
6A6E: 3A 24 07    STA    #$07,X
6A71: 8F          RTS
6A72: 12 07 18 92 LDA    $1892
6A76: 9C          ASLA
6A77: 9C          ASLA
6A78: 46 7E 76    LDU    #$7E76
6A7B: 43 D0       LDX    A,U
6A7D: 14 02       ADDA   #$02
6A7F: 47 D0       LDU    A,U
6A81: 0A 54 DF    LEAU   #$-21,U
6A84: 08 24 DF    LEAX   #$-21,X
6A87: 59 07 18 8C STX    $188C
6A8B: 5B 07 18 8E STU    $188E
6A8F: 10 01       LDA    #$01
6A91: 3A C4 AE    STA    <$AE
6A94: AB F9 41    LBSR   $63D8
6A97: 10 10       LDA    #$10
6A99: 42 5C 10    LDX    #$5C10
6A9C: 13 26       LDB    ,X
6A9E: 25 7F       ANDB   #$7F
6AA0: 3B 26       STB    ,X
6AA2: 08 24 08    LEAX   #$08,X
6AA5: 8C          DECA
6AA6: 63 F4       BNE    $6A9C
6AA8: 12 07 18 92 LDA    $1892
6AAC: 46 7E 76    LDU    #$7E76
6AAF: 9C          ASLA
6AB0: 9C          ASLA
6AB1: 47 D0       LDU    A,U
6AB3: 0A 54 DF    LEAU   #$-21,U
6AB6: 5B 07 18 76 STU    $1876
6ABA: 8E 07 18 B2 DEC    $18B2
6ABE: 8B 07 18 92 INC    $1892
6AC2: 82 07 18 80 CLR    $1880
6AC6: 68 F8 4F    LBRA   $6318
6AC9: 82 07 18 92 CLR    $1892
6ACD: 8B 07 18 B2 INC    $18B2
6AD1: 68 F7 DA    LBRA   $62AE
6AD4: 12 07 18 75 LDA    $1875
6AD8: 63 0D       BNE    $6AE7
6ADA: 8E 07 18 92 DEC    $1892
6ADE: 63 04       BNE    $6AE4
6AE0: 8B 07 18 B2 INC    $18B2
6AE4: 68 F7 C7    LBRA   $62AE
6AE7: 12 07 18 92 LDA    $1892
6AEB: 9C          ASLA
6AEC: 42 7E 5E    LDX    #jump_table_7e5e
6AEF: A8 A8       JMP    [A,X]        ; [indirect_jump] [nb_entries=7]
6AF1: 8B 07 18 92 INC    $1892
6AF5: 10 60       LDA    #$60
6AF7: 3A 07 18 93 STA    $1893
6AFB: 46 07 00    LDU    #$0700
6AFE: 82 C4 AA    CLR    <$AA
6B01: 12 C4 AA    LDA    <$AA
6B04: 13 C4 AA    LDB    <$AA
6B07: 54 12 05    ADDD   #$1205
6B0A: 58 54 33    STD    #$33,U
6B0D: 42 01 B0    LDX    #$01B0
6B10: 40 10 FF    LDD    #$10FF
6B13: 3A 54 0E    STA    #$0E,U
6B16: 58 54 02    STD    #$02,U
6B19: 59 54 08    STX    #$08,U
6B1C: 42 FF 00    LDX    #$FF00
6B1F: 59 54 0B    STX    #$0B,U
6B22: 10 01       LDA    #$01
6B24: 3A 54 07    STA    #$07,U
6B27: 0A 54 40    LEAU   #$40,U
6B2A: 12 C4 AA    LDA    <$AA
6B2D: 89          INCA
6B2E: 3A C4 AA    STA    <$AA
6B31: 34 08       CMPA   #$08
6B33: 63 CC       BNE    $6B01
6B35: 42 07 00    LDX    #$0700
6B38: 59 07 18 73 STX    $1873
6B3C: 68 94 9F    LBRA   $FFDE
6B3F: 8E 07 18 93 DEC    $1893
6B43: 63 23       BNE    $6B68
6B45: 10 1F       LDA    #$1F
6B47: 3A 07 18 93 STA    $1893
6B4B: 47 07 18 73 LDU    $1873
6B4F: 8B 54 00    INC    #$00,U
6B52: 0A 54 40    LEAU   #$40,U
6B55: 5B 07 18 73 STU    $1873
6B59: 50 09 00    CMPU   #$0900
6B5C: 63 0A       BNE    $6B68
6B5E: 8B 07 18 92 INC    $1892
6B62: 10 3E       LDA    #$3E
6B64: 3A 07 18 93 STA    $1893
6B68: 8F          RTS
6B69: 8E 07 18 93 DEC    $1893
6B6D: 63 F9       BNE    $6B68
6B6F: 8B 07 18 92 INC    $1892
6B73: 80          CLRA
6B74: 81          CLRB
6B75: 46 07 00    LDU    #$0700
6B78: 58 54 0B    STD    #$0B,U
6B7B: 0A 54 40    LEAU   #$40,U
6B7E: 50 09 00    CMPU   #$0900
6B81: 63 F5       BNE    $6B78
6B83: 8F          RTS
6B84: 8B 07 18 92 INC    $1892
6B88: 10 4C       LDA    #$4C
6B8A: 3A 07 18 93 STA    $1893
6B8E: 82 07 18 94 CLR    $1894
6B92: 40 03 00    LDD    #$0300
6B95: 58 07 18 71 STD    $1871
6B99: 82 C4 AA    CLR    <$AA
6B9C: 60 05       BRA    $6BA3
6B9E: 10 08       LDA    #$08
6BA0: 3A C4 AA    STA    <$AA
6BA3: 46 07 00    LDU    #$0700
6BA6: 40 1B FF    LDD    #$1BFF
6BA9: 3A 54 33    STA    #$33,U
6BAC: 12 C4 AA    LDA    <$AA
6BAF: 58 54 02    STD    #$02,U
6BB2: 8B C4 AA    INC    <$AA
6BB5: 0A 54 40    LEAU   #$40,U
6BB8: 50 09 00    CMPU   #$0900
6BBB: 63 E9       BNE    $6BA6
6BBD: 8F          RTS
6BBE: 43 07 18 71 LDX    $1871
6BC2: 08 24 FF    LEAX   #$-01,X
6BC5: 59 07 18 71 STX    $1871
6BC9: 63 04       BNE    $6BCF
6BCB: 8B 07 18 92 INC    $1892
6BCF: 8E 07 18 93 DEC    $1893
6BD3: 63 E8       BNE    $6BBD
6BD5: 8B 07 18 94 INC    $1894
6BD9: 12 07 18 94 LDA    $1894
6BDD: 42 7F 9F    LDX    #jump_table_7f9f		; [breakpoint]
6BE0: 9C          ASLA
6BE1: 16 07 18 94 ADDA   $1894
6BE5: 13 A0       LDB    A,X
6BE7: 63 06       BNE    $6BEF
6BE9: 82 07 18 94 CLR    $1894
6BED: 60 EA       BRA    $6BD9
6BEF: 3B 07 18 93 STB    $1893
6BF3: 89          INCA
6BF4: A8 A8       JMP    [A,X]	; [indirect_jump] [nb_entries=0]
6BF6: 8B 07 18 92 INC    $1892
6BFA: 46 07 00    LDU    #$0700
6BFD: 10 01       LDA    #$01
6BFF: 3A 54 07    STA    #$07,U
6C02: 0A 54 40    LEAU   #$40,U
6C05: 50 09 00    CMPU   #$0900
6C08: 63 F3       BNE    $6BFD
6C0A: AB 00 4C    LBSR   $6C59
6C0D: 68 00 70    LBRA   $6C80
6C10: 46 08 C0    LDU    #$08C0
6C13: 12 56       LDA    ,U
6C15: 63 05       BNE    $6C1C
6C17: 8B 07 18 B2 INC    $18B2
6C1B: 8F          RTS
6C1C: 46 07 00    LDU    #$0700
6C1F: 12 56       LDA    ,U
6C21: 73 0A       BEQ    $6C2D
6C23: 41 54 08    LDD    #$08,U
6C26: 4A 00 60    CMPD   #$0060
6C29: 62 02       BCC    $6C2D
6C2B: 82 56       CLR    ,U
6C2D: 0A 54 40    LEAU   #$40,U
6C30: 50 09 00    CMPU   #$0900
6C33: 63 EA       BNE    $6C1F
6C35: 8F          RTS
6C36: 46 07 00    LDU    #$0700
6C39: 12 54 07    LDA    #$07,U
6C3C: 2C 01       EORA   #$01
6C3E: 3A 54 07    STA    #$07,U
6C41: 0A 54 40    LEAU   #$40,U
6C44: 50 09 00    CMPU   #$0900
6C47: 63 F0       BNE    $6C39
6C49: 8F          RTS
6C4A: 46 07 00    LDU    #$0700
6C4D: 82 54 06    CLR    #$06,U
6C50: 0A 54 40    LEAU   #$40,U
6C53: 50 09 00    CMPU   #$0900
6C56: 63 F5       BNE    $6C4D
6C58: 8F          RTS
6C59: 46 07 00    LDU    #$0700
6C5C: 82 C4 AA    CLR    <$AA
6C5F: 12 C4 AA    LDA    <$AA
6C62: 13 C4 AA    LDB    <$AA
6C65: 54 12 05    ADDD   #$1205
6C68: 58 54 33    STD    #$33,U
6C6B: 40 10 FF    LDD    #$10FF
6C6E: 58 54 02    STD    #$02,U
6C71: 0A 54 40    LEAU   #$40,U
6C74: 12 C4 AA    LDA    <$AA
6C77: 89          INCA
6C78: 3A C4 AA    STA    <$AA
6C7B: 34 08       CMPA   #$08
6C7D: 63 E0       BNE    $6C5F
6C7F: 8F          RTS
6C80: 40 01 00    LDD    #$0100
6C83: 58 C4 AA    STD    <$AA
6C86: 60 0E       BRA    $6C96
6C88: 40 00 A0    LDD    #$00A0
6C8B: 58 C4 AA    STD    <$AA
6C8E: 60 06       BRA    $6C96
6C90: 40 FF 60    LDD    #$FF60
6C93: 58 C4 AA    STD    <$AA
6C96: 46 07 00    LDU    #$0700
6C99: 92 54 07    TST    #$07,U
6C9C: 73 05       BEQ    $6CA3
6C9E: 83          COMA
6C9F: 84          COMB
6CA0: 54 00 01    ADDD   #$0001
6CA3: 58 54 0B    STD    #$0B,U
6CA6: 0A 54 40    LEAU   #$40,U
6CA9: 50 09 00    CMPU   #$0900
6CAC: 63 F5       BNE    $6CA3
6CAE: 8F          RTS
6CAF: AB FF D6    LBSR   $6C88
6CB2: 68 FF A4    LBRA   $6C59
6CB5: AB FF D8    LBSR   $6C90
6CB8: 68 FF 9E    LBRA   $6C59
6CBB: AB FF 8C    LBSR   $6C4A
6CBE: AB FE B2    LBSR   $6B73
6CC1: 68 FF 72    LBRA   $6C36
jump_table_7f39:
	dc.w	$621a	; $7f39
	dc.w	$62e6	; $7f3b
	dc.w	$6517	; $7f3d
	dc.w	$6ac9	; $7f3f
	dc.w	$6ad4	; $7f41
	dc.w	$6317	; $7f43
	dc.w	$6582	; $7f45
	dc.w	$692a	; $7f47
	dc.w	$6930	; $7f49
	dc.w	$6936	; $7f4b
	dc.w	$6936	; $7f4d
	dc.w	$693c	; $7f4f
	dc.w	$693f	; $7f51
	dc.w	$6a72	; $7f53
jump_table_7f45:
	dc.w	$6582	; $7f45
	dc.w	$692a	; $7f47
	dc.w	$6930	; $7f49
	dc.w	$6936	; $7f4b
	dc.w	$6936	; $7f4d
	dc.w	$693c	; $7f4f
	dc.w	$693f	; $7f51
	dc.w	$6a72	; $7f53
jump_table_7f2d:
	dc.w	$65c4	; $7f2d
	dc.w	$65d8	; $7f2f
	dc.w	$6641	; $7f31
	dc.w	$666f	; $7f33
	dc.w	$68b9	; $7f35
	dc.w	$6904	; $7f37
	dc.w	$621a	; $7f39
	dc.w	$62e6	; $7f3b
	dc.w	$6517	; $7f3d
	dc.w	$6ac9	; $7f3f
	dc.w	$6ad4	; $7f41
	dc.w	$6317	; $7f43
	dc.w	$6582	; $7f45
	dc.w	$692a	; $7f47
	dc.w	$6930	; $7f49
	dc.w	$6936	; $7f4b
	dc.w	$6936	; $7f4d
	dc.w	$693c	; $7f4f
	dc.w	$693f	; $7f51
	dc.w	$6a72	; $7f53
jump_table_7f97:
	dc.w	$67d5	; $7f97
	dc.w	$66a1	; $7f99
	dc.w	$6719	; $7f9b
	dc.w	$6832	; $7f9d
jump_table_7f25:
	dc.w	$68c2	; $7f25
	dc.w	$68cc	; $7f27
	dc.w	$68d6	; $7f29
	dc.w	$68e0	; $7f2b
	dc.w	$65c4	; $7f2d
	dc.w	$65d8	; $7f2f
	dc.w	$6641	; $7f31
	dc.w	$666f	; $7f33
	dc.w	$68b9	; $7f35
	dc.w	$6904	; $7f37
	dc.w	$621a	; $7f39
	dc.w	$62e6	; $7f3b
	dc.w	$6517	; $7f3d
	dc.w	$6ac9	; $7f3f
	dc.w	$6ad4	; $7f41
	dc.w	$6317	; $7f43
	dc.w	$6582	; $7f45
	dc.w	$692a	; $7f47
	dc.w	$6930	; $7f49
	dc.w	$6936	; $7f4b
	dc.w	$6936	; $7f4d
	dc.w	$693c	; $7f4f
	dc.w	$693f	; $7f51
	dc.w	$6a72	; $7f53
jump_table_7e5e:
	dc.w	$6af1	; $7e5e
	dc.w	$6b3f	; $7e60
	dc.w	$6b69	; $7e62
	dc.w	$6b84	; $7e64
	dc.w	$6bbe	; $7e66
	dc.w	$6bf6	; $7e68
	dc.w	$6c10	; $7e6a
jump_table_7f9f:
