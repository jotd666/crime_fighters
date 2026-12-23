6000: 12 07 05 04 LDA    $0504	; [global]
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
6187: 44 5C 00    LDY    #$5C00
618A: 11 03       LDB    #$03
618C: 12 36       LDA    ,Y
618E: 24 7F       ANDA   #$7F
6190: 3A 36       STA    ,Y
6192: 09 34 08    LEAY   #$08,Y
6195: 8D          DECB
6196: 63 F4       BNE    $618C
6198: 8F          RTS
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
6210: 13 07 18 B2 LDB    $18B2	; [global]
6214: 9D          ASLB
6215: 46 7F 39    LDU    #jump_table_7f39
6218: A8 D9       JMP    [B,U]	; [indirect_jump] [nb_entries=256]		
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
6525: 42 7F 45    LDX    #$7F45
6528: A9 A8       JSR    [A,X]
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
65AD: 46 7F 2D    LDU    #$7F2D
65B0: 12 24 20    LDA    #$20,X
65B3: 9C          ASLA
65B4: A9 D8       JSR    [A,U]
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
6661: 46 7F 97    LDU    #$7F97
6664: 9C          ASLA
6665: A9 D8       JSR    [A,U]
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
68BD: 46 7F 25    LDU    #$7F25
68C0: A8 D8       JMP    [A,U]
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
6AEC: 42 7E 5E    LDX    #$7E5E
6AEF: A8 A8       JMP    [A,X]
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
6BDD: 42 7F 9F    LDX    #$7F9F
6BE0: 9C          ASLA
6BE1: 16 07 18 94 ADDA   $1894
6BE5: 13 A0       LDB    A,X
6BE7: 63 06       BNE    $6BEF
6BE9: 82 07 18 94 CLR    $1894
6BED: 60 EA       BRA    $6BD9
6BEF: 3B 07 18 93 STB    $1893
6BF3: 89          INCA
6BF4: A8 A8       JMP    [A,X]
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
6CC4: FF          FCB    $FF
6CC5: FF          FCB    $FF
6CC6: FF          FCB    $FF
6CC7: FF          FCB    $FF
6CC8: FF          FCB    $FF
6CC9: FF          FCB    $FF
6CCA: FF          FCB    $FF
6CCB: FF          FCB    $FF
6CCC: FF          FCB    $FF
6CCD: FF          FCB    $FF
6CCE: FF          FCB    $FF
6CCF: FF          FCB    $FF
6CD0: FF          FCB    $FF
6CD1: FF          FCB    $FF
6CD2: FF          FCB    $FF
6CD3: FF          FCB    $FF
6CD4: FF          FCB    $FF
6CD5: FF          FCB    $FF
6CD6: FF          FCB    $FF
6CD7: FF          FCB    $FF
6CD8: FF          FCB    $FF
6CD9: FF          FCB    $FF
6CDA: FF          FCB    $FF
6CDB: FF          FCB    $FF
6CDC: FF          FCB    $FF
6CDD: FF          FCB    $FF
6CDE: FF          FCB    $FF
6CDF: FF          FCB    $FF
6CE0: FF          FCB    $FF
6CE1: FF          FCB    $FF
6CE2: FF          FCB    $FF
6CE3: FF          FCB    $FF
6CE4: FF          FCB    $FF
6CE5: FF          FCB    $FF
6CE6: FF          FCB    $FF
6CE7: FF          FCB    $FF
6CE8: FF          FCB    $FF
6CE9: FF          FCB    $FF
6CEA: FF          FCB    $FF
6CEB: FF          FCB    $FF
6CEC: FF          FCB    $FF
6CED: FF          FCB    $FF
6CEE: FF          FCB    $FF
6CEF: FF          FCB    $FF
6CF0: FF          FCB    $FF
6CF1: FF          FCB    $FF
6CF2: FF          FCB    $FF
6CF3: FF          FCB    $FF
6CF4: FF          FCB    $FF
6CF5: FF          FCB    $FF
6CF6: FF          FCB    $FF
6CF7: FF          FCB    $FF
6CF8: FF          FCB    $FF
6CF9: FF          FCB    $FF
6CFA: FF          FCB    $FF
6CFB: FF          FCB    $FF
6CFC: FF          FCB    $FF
6CFD: FF          FCB    $FF
6CFE: FF          FCB    $FF
6CFF: FF          FCB    $FF
6D00: FF          FCB    $FF
6D01: FF          FCB    $FF
6D02: FF          FCB    $FF
6D03: FF          FCB    $FF
6D04: FF          FCB    $FF
6D05: FF          FCB    $FF
6D06: FF          FCB    $FF
6D07: FF          FCB    $FF
6D08: FF          FCB    $FF
6D09: FF          FCB    $FF
6D0A: FF          FCB    $FF
6D0B: FF          FCB    $FF
6D0C: FF          FCB    $FF
6D0D: FF          FCB    $FF
6D0E: FF          FCB    $FF
6D0F: FF          FCB    $FF
6D10: FF          FCB    $FF
6D11: FF          FCB    $FF
6D12: FF          FCB    $FF
6D13: FF          FCB    $FF
6D14: FF          FCB    $FF
6D15: FF          FCB    $FF
6D16: FF          FCB    $FF
6D17: FF          FCB    $FF
6D18: FF          FCB    $FF
6D19: FF          FCB    $FF
6D1A: FF          FCB    $FF
6D1B: FF          FCB    $FF
6D1C: FF          FCB    $FF
6D1D: FF          FCB    $FF
6D1E: FF          FCB    $FF
6D1F: FF          FCB    $FF
6D20: FF          FCB    $FF
6D21: FF          FCB    $FF
6D22: FF          FCB    $FF
6D23: FF          FCB    $FF
6D24: FF          FCB    $FF
6D25: FF          FCB    $FF
6D26: FF          FCB    $FF
6D27: FF          FCB    $FF
6D28: FF          FCB    $FF
6D29: FF          FCB    $FF
6D2A: FF          FCB    $FF
6D2B: FF          FCB    $FF
6D2C: FF          FCB    $FF
6D2D: FF          FCB    $FF
6D2E: FF          FCB    $FF
6D2F: FF          FCB    $FF
6D30: FF          FCB    $FF
6D31: FF          FCB    $FF
6D32: FF          FCB    $FF
6D33: FF          FCB    $FF
6D34: FF          FCB    $FF
6D35: FF          FCB    $FF
6D36: FF          FCB    $FF
6D37: FF          FCB    $FF
6D38: FF          FCB    $FF
6D39: FF          FCB    $FF
6D3A: FF          FCB    $FF
6D3B: FF          FCB    $FF
6D3C: FF          FCB    $FF
6D3D: FF          FCB    $FF
6D3E: FF          FCB    $FF
6D3F: FF          FCB    $FF
6D40: FF          FCB    $FF
6D41: FF          FCB    $FF
6D42: FF          FCB    $FF
6D43: FF          FCB    $FF
6D44: FF          FCB    $FF
6D45: FF          FCB    $FF
6D46: FF          FCB    $FF
6D47: FF          FCB    $FF
6D48: FF          FCB    $FF
6D49: FF          FCB    $FF
6D4A: FF          FCB    $FF
6D4B: FF          FCB    $FF
6D4C: FF          FCB    $FF
6D4D: FF          FCB    $FF
6D4E: FF          FCB    $FF
6D4F: FF          FCB    $FF
6D50: FF          FCB    $FF
6D51: FF          FCB    $FF
6D52: FF          FCB    $FF
6D53: FF          FCB    $FF
6D54: FF          FCB    $FF
6D55: FF          FCB    $FF
6D56: FF          FCB    $FF
6D57: FF          FCB    $FF
6D58: FF          FCB    $FF
6D59: FF          FCB    $FF
6D5A: FF          FCB    $FF
6D5B: FF          FCB    $FF
6D5C: FF          FCB    $FF
6D5D: FF          FCB    $FF
6D5E: FF          FCB    $FF
6D5F: FF          FCB    $FF
6D60: FF          FCB    $FF
6D61: FF          FCB    $FF
6D62: FF          FCB    $FF
6D63: FF          FCB    $FF
6D64: FF          FCB    $FF
6D65: FF          FCB    $FF
6D66: FF          FCB    $FF
6D67: FF          FCB    $FF
6D68: FF          FCB    $FF
6D69: FF          FCB    $FF
6D6A: FF          FCB    $FF
6D6B: FF          FCB    $FF
6D6C: FF          FCB    $FF
6D6D: FF          FCB    $FF
6D6E: FF          FCB    $FF
6D6F: FF          FCB    $FF
6D70: FF          FCB    $FF
6D71: FF          FCB    $FF
6D72: FF          FCB    $FF
6D73: FF          FCB    $FF
6D74: FF          FCB    $FF
6D75: FF          FCB    $FF
6D76: FF          FCB    $FF
6D77: FF          FCB    $FF
6D78: FF          FCB    $FF
6D79: FF          FCB    $FF
6D7A: FF          FCB    $FF
6D7B: FF          FCB    $FF
6D7C: FF          FCB    $FF
6D7D: FF          FCB    $FF
6D7E: FF          FCB    $FF
6D7F: FF          FCB    $FF
6D80: FF          FCB    $FF
6D81: FF          FCB    $FF
6D82: FF          FCB    $FF
6D83: FF          FCB    $FF
6D84: FF          FCB    $FF
6D85: FF          FCB    $FF
6D86: FF          FCB    $FF
6D87: FF          FCB    $FF
6D88: FF          FCB    $FF
6D89: FF          FCB    $FF
6D8A: FF          FCB    $FF
6D8B: FF          FCB    $FF
6D8C: FF          FCB    $FF
6D8D: FF          FCB    $FF
6D8E: FF          FCB    $FF
6D8F: FF          FCB    $FF
6D90: FF          FCB    $FF
6D91: FF          FCB    $FF
6D92: FF          FCB    $FF
6D93: FF          FCB    $FF
6D94: FF          FCB    $FF
6D95: FF          FCB    $FF
6D96: FF          FCB    $FF
6D97: FF          FCB    $FF
6D98: FF          FCB    $FF
6D99: FF          FCB    $FF
6D9A: FF          FCB    $FF
6D9B: FF          FCB    $FF
6D9C: FF          FCB    $FF
6D9D: FF          FCB    $FF
6D9E: FF          FCB    $FF
6D9F: FF          FCB    $FF
6DA0: FF          FCB    $FF
6DA1: FF          FCB    $FF
6DA2: FF          FCB    $FF
6DA3: FF          FCB    $FF
6DA4: FF          FCB    $FF
6DA5: FF          FCB    $FF
6DA6: FF          FCB    $FF
6DA7: FF          FCB    $FF
6DA8: FF          FCB    $FF
6DA9: FF          FCB    $FF
6DAA: FF          FCB    $FF
6DAB: FF          FCB    $FF
6DAC: FF          FCB    $FF
6DAD: FF          FCB    $FF
6DAE: FF          FCB    $FF
6DAF: FF          FCB    $FF
6DB0: FF          FCB    $FF
6DB1: FF          FCB    $FF
6DB2: FF          FCB    $FF
6DB3: FF          FCB    $FF
6DB4: FF          FCB    $FF
6DB5: FF          FCB    $FF
6DB6: FF          FCB    $FF
6DB7: FF          FCB    $FF
6DB8: FF          FCB    $FF
6DB9: FF          FCB    $FF
6DBA: FF          FCB    $FF
6DBB: FF          FCB    $FF
6DBC: FF          FCB    $FF
6DBD: FF          FCB    $FF
6DBE: FF          FCB    $FF
6DBF: FF          FCB    $FF
6DC0: FF          FCB    $FF
6DC1: FF          FCB    $FF
6DC2: FF          FCB    $FF
6DC3: FF          FCB    $FF
6DC4: FF          FCB    $FF
6DC5: FF          FCB    $FF
6DC6: FF          FCB    $FF
6DC7: FF          FCB    $FF
6DC8: FF          FCB    $FF
6DC9: FF          FCB    $FF
6DCA: FF          FCB    $FF
6DCB: FF          FCB    $FF
6DCC: FF          FCB    $FF
6DCD: FF          FCB    $FF
6DCE: FF          FCB    $FF
6DCF: FF          FCB    $FF
6DD0: FF          FCB    $FF
6DD1: FF          FCB    $FF
6DD2: FF          FCB    $FF
6DD3: FF          FCB    $FF
6DD4: FF          FCB    $FF
6DD5: FF          FCB    $FF
6DD6: FF          FCB    $FF
6DD7: FF          FCB    $FF
6DD8: FF          FCB    $FF
6DD9: FF          FCB    $FF
6DDA: FF          FCB    $FF
6DDB: FF          FCB    $FF
6DDC: FF          FCB    $FF
6DDD: FF          FCB    $FF
6DDE: FF          FCB    $FF
6DDF: FF          FCB    $FF
6DE0: FF          FCB    $FF
6DE1: FF          FCB    $FF
6DE2: FF          FCB    $FF
6DE3: FF          FCB    $FF
6DE4: FF          FCB    $FF
6DE5: FF          FCB    $FF
6DE6: FF          FCB    $FF
6DE7: FF          FCB    $FF
6DE8: FF          FCB    $FF
6DE9: FF          FCB    $FF
6DEA: FF          FCB    $FF
6DEB: FF          FCB    $FF
6DEC: FF          FCB    $FF
6DED: FF          FCB    $FF
6DEE: FF          FCB    $FF
6DEF: FF          FCB    $FF
6DF0: FF          FCB    $FF
6DF1: FF          FCB    $FF
6DF2: FF          FCB    $FF
6DF3: FF          FCB    $FF
6DF4: FF          FCB    $FF
6DF5: FF          FCB    $FF
6DF6: FF          FCB    $FF
6DF7: FF          FCB    $FF
6DF8: FF          FCB    $FF
6DF9: FF          FCB    $FF
6DFA: FF          FCB    $FF
6DFB: FF          FCB    $FF
6DFC: FF          FCB    $FF
6DFD: FF          FCB    $FF
6DFE: FF          FCB    $FF
6DFF: FF          FCB    $FF
6E00: FF          FCB    $FF
6E01: FF          FCB    $FF
6E02: FF          FCB    $FF
6E03: FF          FCB    $FF
6E04: FF          FCB    $FF
6E05: FF          FCB    $FF
6E06: FF          FCB    $FF
6E07: FF          FCB    $FF
6E08: FF          FCB    $FF
6E09: FF          FCB    $FF
6E0A: FF          FCB    $FF
6E0B: FF          FCB    $FF
6E0C: FF          FCB    $FF
6E0D: FF          FCB    $FF
6E0E: FF          FCB    $FF
6E0F: FF          FCB    $FF
6E10: FF          FCB    $FF
6E11: FF          FCB    $FF
6E12: FF          FCB    $FF
6E13: FF          FCB    $FF
6E14: FF          FCB    $FF
6E15: FF          FCB    $FF
6E16: FF          FCB    $FF
6E17: FF          FCB    $FF
6E18: FF          FCB    $FF
6E19: FF          FCB    $FF
6E1A: FF          FCB    $FF
6E1B: FF          FCB    $FF
6E1C: FF          FCB    $FF
6E1D: FF          FCB    $FF
6E1E: FF          FCB    $FF
6E1F: FF          FCB    $FF
6E20: FF          FCB    $FF
6E21: FF          FCB    $FF
6E22: FF          FCB    $FF
6E23: FF          FCB    $FF
6E24: FF          FCB    $FF
6E25: FF          FCB    $FF
6E26: FF          FCB    $FF
6E27: FF          FCB    $FF
6E28: FF          FCB    $FF
6E29: FF          FCB    $FF
6E2A: FF          FCB    $FF
6E2B: FF          FCB    $FF
6E2C: FF          FCB    $FF
6E2D: FF          FCB    $FF
6E2E: FF          FCB    $FF
6E2F: FF          FCB    $FF
6E30: FF          FCB    $FF
6E31: FF          FCB    $FF
6E32: FF          FCB    $FF
6E33: FF          FCB    $FF
6E34: FF          FCB    $FF
6E35: FF          FCB    $FF
6E36: FF          FCB    $FF
6E37: FF          FCB    $FF
6E38: FF          FCB    $FF
6E39: FF          FCB    $FF
6E3A: FF          FCB    $FF
6E3B: FF          FCB    $FF
6E3C: FF          FCB    $FF
6E3D: FF          FCB    $FF
6E3E: FF          FCB    $FF
6E3F: FF          FCB    $FF
6E40: FF          FCB    $FF
6E41: FF          FCB    $FF
6E42: FF          FCB    $FF
6E43: FF          FCB    $FF
6E44: FF          FCB    $FF
6E45: FF          FCB    $FF
6E46: FF          FCB    $FF
6E47: FF          FCB    $FF
6E48: FF          FCB    $FF
6E49: FF          FCB    $FF
6E4A: FF          FCB    $FF
6E4B: FF          FCB    $FF
6E4C: FF          FCB    $FF
6E4D: FF          FCB    $FF
6E4E: FF          FCB    $FF
6E4F: FF          FCB    $FF
6E50: FF          FCB    $FF
6E51: FF          FCB    $FF
6E52: FF          FCB    $FF
6E53: FF          FCB    $FF
6E54: FF          FCB    $FF
6E55: FF          FCB    $FF
6E56: FF          FCB    $FF
6E57: FF          FCB    $FF
6E58: FF          FCB    $FF
6E59: FF          FCB    $FF
6E5A: FF          FCB    $FF
6E5B: FF          FCB    $FF
6E5C: FF          FCB    $FF
6E5D: FF          FCB    $FF
6E5E: FF          FCB    $FF
6E5F: FF          FCB    $FF
6E60: FF          FCB    $FF
6E61: FF          FCB    $FF
6E62: FF          FCB    $FF
6E63: FF          FCB    $FF
6E64: FF          FCB    $FF
6E65: FF          FCB    $FF
6E66: FF          FCB    $FF
6E67: FF          FCB    $FF
6E68: FF          FCB    $FF
6E69: FF          FCB    $FF
6E6A: FF          FCB    $FF
6E6B: FF          FCB    $FF
6E6C: FF          FCB    $FF
6E6D: FF          FCB    $FF
6E6E: FF          FCB    $FF
6E6F: FF          FCB    $FF
6E70: FF          FCB    $FF
6E71: FF          FCB    $FF
6E72: FF          FCB    $FF
6E73: FF          FCB    $FF
6E74: FF          FCB    $FF
6E75: FF          FCB    $FF
6E76: FF          FCB    $FF
6E77: FF          FCB    $FF
6E78: FF          FCB    $FF
6E79: FF          FCB    $FF
6E7A: FF          FCB    $FF
6E7B: FF          FCB    $FF
6E7C: FF          FCB    $FF
6E7D: FF          FCB    $FF
6E7E: FF          FCB    $FF
6E7F: FF          FCB    $FF
6E80: FF          FCB    $FF
6E81: FF          FCB    $FF
6E82: FF          FCB    $FF
6E83: FF          FCB    $FF
6E84: FF          FCB    $FF
6E85: FF          FCB    $FF
6E86: FF          FCB    $FF
6E87: FF          FCB    $FF
6E88: FF          FCB    $FF
6E89: FF          FCB    $FF
6E8A: FF          FCB    $FF
6E8B: FF          FCB    $FF
6E8C: FF          FCB    $FF
6E8D: FF          FCB    $FF
6E8E: FF          FCB    $FF
6E8F: FF          FCB    $FF
6E90: FF          FCB    $FF
6E91: FF          FCB    $FF
6E92: FF          FCB    $FF
6E93: FF          FCB    $FF
6E94: FF          FCB    $FF
6E95: FF          FCB    $FF
6E96: FF          FCB    $FF
6E97: FF          FCB    $FF
6E98: FF          FCB    $FF
6E99: FF          FCB    $FF
6E9A: FF          FCB    $FF
6E9B: FF          FCB    $FF
6E9C: FF          FCB    $FF
6E9D: FF          FCB    $FF
6E9E: FF          FCB    $FF
6E9F: FF          FCB    $FF
6EA0: FF          FCB    $FF
6EA1: FF          FCB    $FF
6EA2: FF          FCB    $FF
6EA3: FF          FCB    $FF
6EA4: FF          FCB    $FF
6EA5: FF          FCB    $FF
6EA6: FF          FCB    $FF
6EA7: FF          FCB    $FF
6EA8: FF          FCB    $FF
6EA9: FF          FCB    $FF
6EAA: FF          FCB    $FF
6EAB: FF          FCB    $FF
6EAC: FF          FCB    $FF
6EAD: FF          FCB    $FF
6EAE: FF          FCB    $FF
6EAF: FF          FCB    $FF
6EB0: FF          FCB    $FF
6EB1: FF          FCB    $FF
6EB2: FF          FCB    $FF
6EB3: FF          FCB    $FF
6EB4: FF          FCB    $FF
6EB5: FF          FCB    $FF
6EB6: FF          FCB    $FF
6EB7: FF          FCB    $FF
6EB8: FF          FCB    $FF
6EB9: FF          FCB    $FF
6EBA: FF          FCB    $FF
6EBB: FF          FCB    $FF
6EBC: FF          FCB    $FF
6EBD: FF          FCB    $FF
6EBE: FF          FCB    $FF
6EBF: FF          FCB    $FF
6EC0: FF          FCB    $FF
6EC1: FF          FCB    $FF
6EC2: FF          FCB    $FF
6EC3: FF          FCB    $FF
6EC4: FF          FCB    $FF
6EC5: FF          FCB    $FF
6EC6: FF          FCB    $FF
6EC7: FF          FCB    $FF
6EC8: FF          FCB    $FF
6EC9: FF          FCB    $FF
6ECA: FF          FCB    $FF
6ECB: FF          FCB    $FF
6ECC: FF          FCB    $FF
6ECD: FF          FCB    $FF
6ECE: FF          FCB    $FF
6ECF: FF          FCB    $FF
6ED0: FF          FCB    $FF
6ED1: FF          FCB    $FF
6ED2: FF          FCB    $FF
6ED3: FF          FCB    $FF
6ED4: FF          FCB    $FF
6ED5: FF          FCB    $FF
6ED6: FF          FCB    $FF
6ED7: FF          FCB    $FF
6ED8: FF          FCB    $FF
6ED9: FF          FCB    $FF
6EDA: FF          FCB    $FF
6EDB: FF          FCB    $FF
6EDC: FF          FCB    $FF
6EDD: FF          FCB    $FF
6EDE: FF          FCB    $FF
6EDF: FF          FCB    $FF
6EE0: FF          FCB    $FF
6EE1: FF          FCB    $FF
6EE2: FF          FCB    $FF
6EE3: FF          FCB    $FF
6EE4: FF          FCB    $FF
6EE5: FF          FCB    $FF
6EE6: FF          FCB    $FF
6EE7: FF          FCB    $FF
6EE8: FF          FCB    $FF
6EE9: FF          FCB    $FF
6EEA: FF          FCB    $FF
6EEB: FF          FCB    $FF
6EEC: FF          FCB    $FF
6EED: FF          FCB    $FF
6EEE: FF          FCB    $FF
6EEF: FF          FCB    $FF
6EF0: FF          FCB    $FF
6EF1: FF          FCB    $FF
6EF2: FF          FCB    $FF
6EF3: FF          FCB    $FF
6EF4: FF          FCB    $FF
6EF5: FF          FCB    $FF
6EF6: FF          FCB    $FF
6EF7: FF          FCB    $FF
6EF8: FF          FCB    $FF
6EF9: FF          FCB    $FF
6EFA: FF          FCB    $FF
6EFB: FF          FCB    $FF
6EFC: FF          FCB    $FF
6EFD: FF          FCB    $FF
6EFE: FF          FCB    $FF
6EFF: FF          FCB    $FF
6F00: FF          FCB    $FF
6F01: FF          FCB    $FF
6F02: FF          FCB    $FF
6F03: FF          FCB    $FF
6F04: FF          FCB    $FF
6F05: FF          FCB    $FF
6F06: FF          FCB    $FF
6F07: FF          FCB    $FF
6F08: FF          FCB    $FF
6F09: FF          FCB    $FF
6F0A: FF          FCB    $FF
6F0B: FF          FCB    $FF
6F0C: FF          FCB    $FF
6F0D: FF          FCB    $FF
6F0E: FF          FCB    $FF
6F0F: FF          FCB    $FF
6F10: FF          FCB    $FF
6F11: FF          FCB    $FF
6F12: FF          FCB    $FF
6F13: FF          FCB    $FF
6F14: FF          FCB    $FF
6F15: FF          FCB    $FF
6F16: FF          FCB    $FF
6F17: FF          FCB    $FF
6F18: FF          FCB    $FF
6F19: FF          FCB    $FF
6F1A: FF          FCB    $FF
6F1B: FF          FCB    $FF
6F1C: FF          FCB    $FF
6F1D: FF          FCB    $FF
6F1E: FF          FCB    $FF
6F1F: FF          FCB    $FF
6F20: FF          FCB    $FF
6F21: FF          FCB    $FF
6F22: FF          FCB    $FF
6F23: FF          FCB    $FF
6F24: FF          FCB    $FF
6F25: FF          FCB    $FF
6F26: FF          FCB    $FF
6F27: FF          FCB    $FF
6F28: FF          FCB    $FF
6F29: FF          FCB    $FF
6F2A: FF          FCB    $FF
6F2B: FF          FCB    $FF
6F2C: FF          FCB    $FF
6F2D: FF          FCB    $FF
6F2E: FF          FCB    $FF
6F2F: FF          FCB    $FF
6F30: FF          FCB    $FF
6F31: FF          FCB    $FF
6F32: FF          FCB    $FF
6F33: FF          FCB    $FF
6F34: FF          FCB    $FF
6F35: FF          FCB    $FF
6F36: FF          FCB    $FF
6F37: FF          FCB    $FF
6F38: FF          FCB    $FF
6F39: FF          FCB    $FF
6F3A: FF          FCB    $FF
6F3B: FF          FCB    $FF
6F3C: FF          FCB    $FF
6F3D: FF          FCB    $FF
6F3E: FF          FCB    $FF
6F3F: FF          FCB    $FF
6F40: FF          FCB    $FF
6F41: FF          FCB    $FF
6F42: FF          FCB    $FF
6F43: FF          FCB    $FF
6F44: FF          FCB    $FF
6F45: FF          FCB    $FF
6F46: FF          FCB    $FF
6F47: FF          FCB    $FF
6F48: FF          FCB    $FF
6F49: FF          FCB    $FF
6F4A: FF          FCB    $FF
6F4B: FF          FCB    $FF
6F4C: FF          FCB    $FF
6F4D: FF          FCB    $FF
6F4E: FF          FCB    $FF
6F4F: FF          FCB    $FF
6F50: FF          FCB    $FF
6F51: FF          FCB    $FF
6F52: FF          FCB    $FF
6F53: FF          FCB    $FF
6F54: FF          FCB    $FF
6F55: FF          FCB    $FF
6F56: FF          FCB    $FF
6F57: FF          FCB    $FF
6F58: FF          FCB    $FF
6F59: FF          FCB    $FF
6F5A: FF          FCB    $FF
6F5B: FF          FCB    $FF
6F5C: FF          FCB    $FF
6F5D: FF          FCB    $FF
6F5E: FF          FCB    $FF
6F5F: FF          FCB    $FF
6F60: FF          FCB    $FF
6F61: FF          FCB    $FF
6F62: FF          FCB    $FF
6F63: FF          FCB    $FF
6F64: FF          FCB    $FF
6F65: FF          FCB    $FF
6F66: FF          FCB    $FF
6F67: FF          FCB    $FF
6F68: FF          FCB    $FF
6F69: FF          FCB    $FF
6F6A: FF          FCB    $FF
6F6B: FF          FCB    $FF
6F6C: FF          FCB    $FF
6F6D: FF          FCB    $FF
6F6E: FF          FCB    $FF
6F6F: FF          FCB    $FF
6F70: FF          FCB    $FF
6F71: FF          FCB    $FF
6F72: FF          FCB    $FF
6F73: FF          FCB    $FF
6F74: FF          FCB    $FF
6F75: FF          FCB    $FF
6F76: FF          FCB    $FF
6F77: FF          FCB    $FF
6F78: FF          FCB    $FF
6F79: FF          FCB    $FF
6F7A: FF          FCB    $FF
6F7B: FF          FCB    $FF
6F7C: FF          FCB    $FF
6F7D: FF          FCB    $FF
6F7E: FF          FCB    $FF
6F7F: FF          FCB    $FF
6F80: FF          FCB    $FF
6F81: FF          FCB    $FF
6F82: FF          FCB    $FF
6F83: FF          FCB    $FF
6F84: FF          FCB    $FF
6F85: FF          FCB    $FF
6F86: FF          FCB    $FF
6F87: FF          FCB    $FF
6F88: FF          FCB    $FF
6F89: FF          FCB    $FF
6F8A: FF          FCB    $FF
6F8B: FF          FCB    $FF
6F8C: FF          FCB    $FF
6F8D: FF          FCB    $FF
6F8E: FF          FCB    $FF
6F8F: FF          FCB    $FF
6F90: FF          FCB    $FF
6F91: FF          FCB    $FF
6F92: FF          FCB    $FF
6F93: FF          FCB    $FF
6F94: FF          FCB    $FF
6F95: FF          FCB    $FF
6F96: FF          FCB    $FF
6F97: FF          FCB    $FF
6F98: FF          FCB    $FF
6F99: FF          FCB    $FF
6F9A: FF          FCB    $FF
6F9B: FF          FCB    $FF
6F9C: FF          FCB    $FF
6F9D: FF          FCB    $FF
6F9E: FF          FCB    $FF
6F9F: FF          FCB    $FF
6FA0: FF          FCB    $FF
6FA1: FF          FCB    $FF
6FA2: FF          FCB    $FF
6FA3: FF          FCB    $FF
6FA4: FF          FCB    $FF
6FA5: FF          FCB    $FF
6FA6: FF          FCB    $FF
6FA7: FF          FCB    $FF
6FA8: FF          FCB    $FF
6FA9: FF          FCB    $FF
6FAA: FF          FCB    $FF
6FAB: FF          FCB    $FF
6FAC: FF          FCB    $FF
6FAD: FF          FCB    $FF
6FAE: FF          FCB    $FF
6FAF: FF          FCB    $FF
6FB0: FF          FCB    $FF
6FB1: FF          FCB    $FF
6FB2: FF          FCB    $FF
6FB3: FF          FCB    $FF
6FB4: FF          FCB    $FF
6FB5: FF          FCB    $FF
6FB6: FF          FCB    $FF
6FB7: FF          FCB    $FF
6FB8: FF          FCB    $FF
6FB9: FF          FCB    $FF
6FBA: FF          FCB    $FF
6FBB: FF          FCB    $FF
6FBC: FF          FCB    $FF
6FBD: FF          FCB    $FF
6FBE: FF          FCB    $FF
6FBF: FF          FCB    $FF
6FC0: FF          FCB    $FF
6FC1: FF          FCB    $FF
6FC2: FF          FCB    $FF
6FC3: FF          FCB    $FF
6FC4: FF          FCB    $FF
6FC5: FF          FCB    $FF
6FC6: FF          FCB    $FF
6FC7: FF          FCB    $FF
6FC8: FF          FCB    $FF
6FC9: FF          FCB    $FF
6FCA: FF          FCB    $FF
6FCB: FF          FCB    $FF
6FCC: FF          FCB    $FF
6FCD: FF          FCB    $FF
6FCE: FF          FCB    $FF
6FCF: FF          FCB    $FF
6FD0: FF          FCB    $FF
6FD1: FF          FCB    $FF
6FD2: FF          FCB    $FF
6FD3: FF          FCB    $FF
6FD4: FF          FCB    $FF
6FD5: FF          FCB    $FF
6FD6: FF          FCB    $FF
6FD7: FF          FCB    $FF
6FD8: FF          FCB    $FF
6FD9: FF          FCB    $FF
6FDA: FF          FCB    $FF
6FDB: FF          FCB    $FF
6FDC: FF          FCB    $FF
6FDD: FF          FCB    $FF
6FDE: FF          FCB    $FF
6FDF: FF          FCB    $FF
6FE0: FF          FCB    $FF
6FE1: FF          FCB    $FF
6FE2: FF          FCB    $FF
6FE3: FF          FCB    $FF
6FE4: FF          FCB    $FF
6FE5: FF          FCB    $FF
6FE6: FF          FCB    $FF
6FE7: FF          FCB    $FF
6FE8: FF          FCB    $FF
6FE9: FF          FCB    $FF
6FEA: FF          FCB    $FF
6FEB: FF          FCB    $FF
6FEC: FF          FCB    $FF
6FED: FF          FCB    $FF
6FEE: FF          FCB    $FF
6FEF: FF          FCB    $FF
6FF0: FF          FCB    $FF
6FF1: FF          FCB    $FF
6FF2: FF          FCB    $FF
6FF3: FF          FCB    $FF
6FF4: FF          FCB    $FF
6FF5: FF          FCB    $FF
6FF6: FF          FCB    $FF
6FF7: FF          FCB    $FF
6FF8: FF          FCB    $FF
6FF9: FF          FCB    $FF
6FFA: FF          FCB    $FF
6FFB: FF          FCB    $FF
6FFC: FF          FCB    $FF
6FFD: FF          FCB    $FF
6FFE: FF          FCB    $FF
6FFF: FF          FCB    $FF
7000: FF          FCB    $FF
7001: FF          FCB    $FF
7002: FF          FCB    $FF
7003: FF          FCB    $FF
7004: FF          FCB    $FF
7005: FF          FCB    $FF
7006: FF          FCB    $FF
7007: FF          FCB    $FF
7008: FF          FCB    $FF
7009: FF          FCB    $FF
700A: FF          FCB    $FF
700B: FF          FCB    $FF
700C: FF          FCB    $FF
700D: FF          FCB    $FF
700E: FF          FCB    $FF
700F: FF          FCB    $FF
7010: FF          FCB    $FF
7011: FF          FCB    $FF
7012: FF          FCB    $FF
7013: FF          FCB    $FF
7014: FF          FCB    $FF
7015: FF          FCB    $FF
7016: FF          FCB    $FF
7017: FF          FCB    $FF
7018: FF          FCB    $FF
7019: FF          FCB    $FF
701A: FF          FCB    $FF
701B: FF          FCB    $FF
701C: FF          FCB    $FF
701D: FF          FCB    $FF
701E: FF          FCB    $FF
701F: FF          FCB    $FF
7020: FF          FCB    $FF
7021: FF          FCB    $FF
7022: FF          FCB    $FF
7023: FF          FCB    $FF
7024: FF          FCB    $FF
7025: FF          FCB    $FF
7026: FF          FCB    $FF
7027: FF          FCB    $FF
7028: FF          FCB    $FF
7029: FF          FCB    $FF
702A: FF          FCB    $FF
702B: FF          FCB    $FF
702C: FF          FCB    $FF
702D: FF          FCB    $FF
702E: FF          FCB    $FF
702F: FF          FCB    $FF
7030: FF          FCB    $FF
7031: FF          FCB    $FF
7032: FF          FCB    $FF
7033: FF          FCB    $FF
7034: FF          FCB    $FF
7035: FF          FCB    $FF
7036: FF          FCB    $FF
7037: FF          FCB    $FF
7038: FF          FCB    $FF
7039: FF          FCB    $FF
703A: FF          FCB    $FF
703B: FF          FCB    $FF
703C: FF          FCB    $FF
703D: FF          FCB    $FF
703E: FF          FCB    $FF
703F: FF          FCB    $FF
7040: FF          FCB    $FF
7041: FF          FCB    $FF
7042: FF          FCB    $FF
7043: FF          FCB    $FF
7044: FF          FCB    $FF
7045: FF          FCB    $FF
7046: FF          FCB    $FF
7047: FF          FCB    $FF
7048: FF          FCB    $FF
7049: FF          FCB    $FF
704A: FF          FCB    $FF
704B: FF          FCB    $FF
704C: FF          FCB    $FF
704D: FF          FCB    $FF
704E: FF          FCB    $FF
704F: FF          FCB    $FF
7050: FF          FCB    $FF
7051: FF          FCB    $FF
7052: FF          FCB    $FF
7053: FF          FCB    $FF
7054: FF          FCB    $FF
7055: FF          FCB    $FF
7056: FF          FCB    $FF
7057: FF          FCB    $FF
7058: FF          FCB    $FF
7059: FF          FCB    $FF
705A: FF          FCB    $FF
705B: FF          FCB    $FF
705C: FF          FCB    $FF
705D: FF          FCB    $FF
705E: FF          FCB    $FF
705F: FF          FCB    $FF
7060: FF          FCB    $FF
7061: FF          FCB    $FF
7062: FF          FCB    $FF
7063: FF          FCB    $FF
7064: FF          FCB    $FF
7065: FF          FCB    $FF
7066: FF          FCB    $FF
7067: FF          FCB    $FF
7068: FF          FCB    $FF
7069: FF          FCB    $FF
706A: FF          FCB    $FF
706B: FF          FCB    $FF
706C: FF          FCB    $FF
706D: FF          FCB    $FF
706E: FF          FCB    $FF
706F: FF          FCB    $FF
7070: FF          FCB    $FF
7071: FF          FCB    $FF
7072: FF          FCB    $FF
7073: FF          FCB    $FF
7074: FF          FCB    $FF
7075: FF          FCB    $FF
7076: FF          FCB    $FF
7077: FF          FCB    $FF
7078: FF          FCB    $FF
7079: FF          FCB    $FF
707A: FF          FCB    $FF
707B: FF          FCB    $FF
707C: FF          FCB    $FF
707D: FF          FCB    $FF
707E: FF          FCB    $FF
707F: FF          FCB    $FF
7080: FF          FCB    $FF
7081: FF          FCB    $FF
7082: FF          FCB    $FF
7083: FF          FCB    $FF
7084: FF          FCB    $FF
7085: FF          FCB    $FF
7086: FF          FCB    $FF
7087: FF          FCB    $FF
7088: FF          FCB    $FF
7089: FF          FCB    $FF
708A: FF          FCB    $FF
708B: FF          FCB    $FF
708C: FF          FCB    $FF
708D: FF          FCB    $FF
708E: FF          FCB    $FF
708F: FF          FCB    $FF
7090: FF          FCB    $FF
7091: FF          FCB    $FF
7092: FF          FCB    $FF
7093: FF          FCB    $FF
7094: FF          FCB    $FF
7095: FF          FCB    $FF
7096: FF          FCB    $FF
7097: FF          FCB    $FF
7098: FF          FCB    $FF
7099: FF          FCB    $FF
709A: FF          FCB    $FF
709B: FF          FCB    $FF
709C: FF          FCB    $FF
709D: FF          FCB    $FF
709E: FF          FCB    $FF
709F: FF          FCB    $FF
70A0: FF          FCB    $FF
70A1: FF          FCB    $FF
70A2: FF          FCB    $FF
70A3: FF          FCB    $FF
70A4: FF          FCB    $FF
70A5: FF          FCB    $FF
70A6: FF          FCB    $FF
70A7: FF          FCB    $FF
70A8: FF          FCB    $FF
70A9: FF          FCB    $FF
70AA: FF          FCB    $FF
70AB: FF          FCB    $FF
70AC: FF          FCB    $FF
70AD: FF          FCB    $FF
70AE: FF          FCB    $FF
70AF: FF          FCB    $FF
70B0: FF          FCB    $FF
70B1: FF          FCB    $FF
70B2: FF          FCB    $FF
70B3: FF          FCB    $FF
70B4: FF          FCB    $FF
70B5: FF          FCB    $FF
70B6: FF          FCB    $FF
70B7: FF          FCB    $FF
70B8: FF          FCB    $FF
70B9: FF          FCB    $FF
70BA: FF          FCB    $FF
70BB: FF          FCB    $FF
70BC: FF          FCB    $FF
70BD: FF          FCB    $FF
70BE: FF          FCB    $FF
70BF: FF          FCB    $FF
70C0: FF          FCB    $FF
70C1: FF          FCB    $FF
70C2: FF          FCB    $FF
70C3: FF          FCB    $FF
70C4: FF          FCB    $FF
70C5: FF          FCB    $FF
70C6: FF          FCB    $FF
70C7: FF          FCB    $FF
70C8: FF          FCB    $FF
70C9: FF          FCB    $FF
70CA: FF          FCB    $FF
70CB: FF          FCB    $FF
70CC: FF          FCB    $FF
70CD: FF          FCB    $FF
70CE: FF          FCB    $FF
70CF: FF          FCB    $FF
70D0: FF          FCB    $FF
70D1: FF          FCB    $FF
70D2: FF          FCB    $FF
70D3: FF          FCB    $FF
70D4: FF          FCB    $FF
70D5: FF          FCB    $FF
70D6: FF          FCB    $FF
70D7: FF          FCB    $FF
70D8: FF          FCB    $FF
70D9: FF          FCB    $FF
70DA: FF          FCB    $FF
70DB: FF          FCB    $FF
70DC: FF          FCB    $FF
70DD: FF          FCB    $FF
70DE: FF          FCB    $FF
70DF: FF          FCB    $FF
70E0: FF          FCB    $FF
70E1: FF          FCB    $FF
70E2: FF          FCB    $FF
70E3: FF          FCB    $FF
70E4: FF          FCB    $FF
70E5: FF          FCB    $FF
70E6: FF          FCB    $FF
70E7: FF          FCB    $FF
70E8: FF          FCB    $FF
70E9: FF          FCB    $FF
70EA: FF          FCB    $FF
70EB: FF          FCB    $FF
70EC: FF          FCB    $FF
70ED: FF          FCB    $FF
70EE: FF          FCB    $FF
70EF: FF          FCB    $FF
70F0: FF          FCB    $FF
70F1: FF          FCB    $FF
70F2: FF          FCB    $FF
70F3: FF          FCB    $FF
70F4: FF          FCB    $FF
70F5: FF          FCB    $FF
70F6: FF          FCB    $FF
70F7: FF          FCB    $FF
70F8: FF          FCB    $FF
70F9: FF          FCB    $FF
70FA: FF          FCB    $FF
70FB: FF          FCB    $FF
70FC: FF          FCB    $FF
70FD: FF          FCB    $FF
70FE: FF          FCB    $FF
70FF: FF          FCB    $FF
7100: FF          FCB    $FF
7101: FF          FCB    $FF
7102: FF          FCB    $FF
7103: FF          FCB    $FF
7104: FF          FCB    $FF
7105: FF          FCB    $FF
7106: FF          FCB    $FF
7107: FF          FCB    $FF
7108: FF          FCB    $FF
7109: FF          FCB    $FF
710A: FF          FCB    $FF
710B: FF          FCB    $FF
710C: FF          FCB    $FF
710D: FF          FCB    $FF
710E: FF          FCB    $FF
710F: FF          FCB    $FF
7110: FF          FCB    $FF
7111: FF          FCB    $FF
7112: FF          FCB    $FF
7113: FF          FCB    $FF
7114: FF          FCB    $FF
7115: FF          FCB    $FF
7116: FF          FCB    $FF
7117: FF          FCB    $FF
7118: FF          FCB    $FF
7119: FF          FCB    $FF
711A: FF          FCB    $FF
711B: FF          FCB    $FF
711C: FF          FCB    $FF
711D: FF          FCB    $FF
711E: FF          FCB    $FF
711F: FF          FCB    $FF
7120: FF          FCB    $FF
7121: FF          FCB    $FF
7122: FF          FCB    $FF
7123: FF          FCB    $FF
7124: FF          FCB    $FF
7125: FF          FCB    $FF
7126: FF          FCB    $FF
7127: FF          FCB    $FF
7128: FF          FCB    $FF
7129: FF          FCB    $FF
712A: FF          FCB    $FF
712B: FF          FCB    $FF
712C: FF          FCB    $FF
712D: FF          FCB    $FF
712E: FF          FCB    $FF
712F: FF          FCB    $FF
7130: FF          FCB    $FF
7131: FF          FCB    $FF
7132: FF          FCB    $FF
7133: FF          FCB    $FF
7134: FF          FCB    $FF
7135: FF          FCB    $FF
7136: FF          FCB    $FF
7137: FF          FCB    $FF
7138: FF          FCB    $FF
7139: FF          FCB    $FF
713A: FF          FCB    $FF
713B: FF          FCB    $FF
713C: FF          FCB    $FF
713D: FF          FCB    $FF
713E: FF          FCB    $FF
713F: FF          FCB    $FF
7140: FF          FCB    $FF
7141: FF          FCB    $FF
7142: FF          FCB    $FF
7143: FF          FCB    $FF
7144: FF          FCB    $FF
7145: FF          FCB    $FF
7146: FF          FCB    $FF
7147: FF          FCB    $FF
7148: FF          FCB    $FF
7149: FF          FCB    $FF
714A: FF          FCB    $FF
714B: FF          FCB    $FF
714C: FF          FCB    $FF
714D: FF          FCB    $FF
714E: FF          FCB    $FF
714F: FF          FCB    $FF
7150: FF          FCB    $FF
7151: FF          FCB    $FF
7152: FF          FCB    $FF
7153: FF          FCB    $FF
7154: FF          FCB    $FF
7155: FF          FCB    $FF
7156: FF          FCB    $FF
7157: FF          FCB    $FF
7158: FF          FCB    $FF
7159: FF          FCB    $FF
715A: FF          FCB    $FF
715B: FF          FCB    $FF
715C: FF          FCB    $FF
715D: FF          FCB    $FF
715E: FF          FCB    $FF
715F: FF          FCB    $FF
7160: FF          FCB    $FF
7161: FF          FCB    $FF
7162: FF          FCB    $FF
7163: FF          FCB    $FF
7164: FF          FCB    $FF
7165: FF          FCB    $FF
7166: FF          FCB    $FF
7167: FF          FCB    $FF
7168: FF          FCB    $FF
7169: FF          FCB    $FF
716A: FF          FCB    $FF
716B: FF          FCB    $FF
716C: FF          FCB    $FF
716D: FF          FCB    $FF
716E: FF          FCB    $FF
716F: FF          FCB    $FF
7170: FF          FCB    $FF
7171: FF          FCB    $FF
7172: FF          FCB    $FF
7173: FF          FCB    $FF
7174: FF          FCB    $FF
7175: FF          FCB    $FF
7176: FF          FCB    $FF
7177: FF          FCB    $FF
7178: FF          FCB    $FF
7179: FF          FCB    $FF
717A: FF          FCB    $FF
717B: FF          FCB    $FF
717C: FF          FCB    $FF
717D: FF          FCB    $FF
717E: FF          FCB    $FF
717F: FF          FCB    $FF
7180: FF          FCB    $FF
7181: FF          FCB    $FF
7182: FF          FCB    $FF
7183: FF          FCB    $FF
7184: FF          FCB    $FF
7185: FF          FCB    $FF
7186: FF          FCB    $FF
7187: FF          FCB    $FF
7188: FF          FCB    $FF
7189: FF          FCB    $FF
718A: FF          FCB    $FF
718B: FF          FCB    $FF
718C: FF          FCB    $FF
718D: FF          FCB    $FF
718E: FF          FCB    $FF
718F: FF          FCB    $FF
7190: FF          FCB    $FF
7191: FF          FCB    $FF
7192: FF          FCB    $FF
7193: FF          FCB    $FF
7194: FF          FCB    $FF
7195: FF          FCB    $FF
7196: FF          FCB    $FF
7197: FF          FCB    $FF
7198: FF          FCB    $FF
7199: FF          FCB    $FF
719A: FF          FCB    $FF
719B: FF          FCB    $FF
719C: FF          FCB    $FF
719D: FF          FCB    $FF
719E: FF          FCB    $FF
719F: FF          FCB    $FF
71A0: FF          FCB    $FF
71A1: FF          FCB    $FF
71A2: FF          FCB    $FF
71A3: FF          FCB    $FF
71A4: FF          FCB    $FF
71A5: FF          FCB    $FF
71A6: FF          FCB    $FF
71A7: FF          FCB    $FF
71A8: FF          FCB    $FF
71A9: FF          FCB    $FF
71AA: FF          FCB    $FF
71AB: FF          FCB    $FF
71AC: FF          FCB    $FF
71AD: FF          FCB    $FF
71AE: FF          FCB    $FF
71AF: FF          FCB    $FF
71B0: FF          FCB    $FF
71B1: FF          FCB    $FF
71B2: FF          FCB    $FF
71B3: FF          FCB    $FF
71B4: FF          FCB    $FF
71B5: FF          FCB    $FF
71B6: FF          FCB    $FF
71B7: FF          FCB    $FF
71B8: FF          FCB    $FF
71B9: FF          FCB    $FF
71BA: FF          FCB    $FF
71BB: FF          FCB    $FF
71BC: FF          FCB    $FF
71BD: FF          FCB    $FF
71BE: FF          FCB    $FF
71BF: FF          FCB    $FF
71C0: FF          FCB    $FF
71C1: FF          FCB    $FF
71C2: FF          FCB    $FF
71C3: FF          FCB    $FF
71C4: FF          FCB    $FF
71C5: FF          FCB    $FF
71C6: FF          FCB    $FF
71C7: FF          FCB    $FF
71C8: FF          FCB    $FF
71C9: FF          FCB    $FF
71CA: FF          FCB    $FF
71CB: FF          FCB    $FF
71CC: FF          FCB    $FF
71CD: FF          FCB    $FF
71CE: FF          FCB    $FF
71CF: FF          FCB    $FF
71D0: FF          FCB    $FF
71D1: FF          FCB    $FF
71D2: FF          FCB    $FF
71D3: FF          FCB    $FF
71D4: FF          FCB    $FF
71D5: FF          FCB    $FF
71D6: FF          FCB    $FF
71D7: FF          FCB    $FF
71D8: FF          FCB    $FF
71D9: FF          FCB    $FF
71DA: FF          FCB    $FF
71DB: FF          FCB    $FF
71DC: FF          FCB    $FF
71DD: FF          FCB    $FF
71DE: FF          FCB    $FF
71DF: FF          FCB    $FF
71E0: FF          FCB    $FF
71E1: FF          FCB    $FF
71E2: FF          FCB    $FF
71E3: FF          FCB    $FF
71E4: FF          FCB    $FF
71E5: FF          FCB    $FF
71E6: FF          FCB    $FF
71E7: FF          FCB    $FF
71E8: FF          FCB    $FF
71E9: FF          FCB    $FF
71EA: FF          FCB    $FF
71EB: FF          FCB    $FF
71EC: FF          FCB    $FF
71ED: FF          FCB    $FF
71EE: FF          FCB    $FF
71EF: FF          FCB    $FF
71F0: FF          FCB    $FF
71F1: FF          FCB    $FF
71F2: FF          FCB    $FF
71F3: FF          FCB    $FF
71F4: FF          FCB    $FF
71F5: FF          FCB    $FF
71F6: FF          FCB    $FF
71F7: FF          FCB    $FF
71F8: FF          FCB    $FF
71F9: FF          FCB    $FF
71FA: FF          FCB    $FF
71FB: FF          FCB    $FF
71FC: FF          FCB    $FF
71FD: FF          FCB    $FF
71FE: FF          FCB    $FF
71FF: FF          FCB    $FF
7200: FF          FCB    $FF
7201: FF          FCB    $FF
7202: FF          FCB    $FF
7203: FF          FCB    $FF
7204: FF          FCB    $FF
7205: FF          FCB    $FF
7206: FF          FCB    $FF
7207: FF          FCB    $FF
7208: FF          FCB    $FF
7209: FF          FCB    $FF
720A: FF          FCB    $FF
720B: FF          FCB    $FF
720C: FF          FCB    $FF
720D: FF          FCB    $FF
720E: FF          FCB    $FF
720F: FF          FCB    $FF
7210: FF          FCB    $FF
7211: FF          FCB    $FF
7212: FF          FCB    $FF
7213: FF          FCB    $FF
7214: FF          FCB    $FF
7215: FF          FCB    $FF
7216: FF          FCB    $FF
7217: FF          FCB    $FF
7218: FF          FCB    $FF
7219: FF          FCB    $FF
721A: FF          FCB    $FF
721B: FF          FCB    $FF
721C: FF          FCB    $FF
721D: FF          FCB    $FF
721E: FF          FCB    $FF
721F: FF          FCB    $FF
7220: FF          FCB    $FF
7221: FF          FCB    $FF
7222: FF          FCB    $FF
7223: FF          FCB    $FF
7224: FF          FCB    $FF
7225: FF          FCB    $FF
7226: FF          FCB    $FF
7227: FF          FCB    $FF
7228: FF          FCB    $FF
7229: FF          FCB    $FF
722A: FF          FCB    $FF
722B: FF          FCB    $FF
722C: FF          FCB    $FF
722D: FF          FCB    $FF
722E: FF          FCB    $FF
722F: FF          FCB    $FF
7230: FF          FCB    $FF
7231: FF          FCB    $FF
7232: FF          FCB    $FF
7233: FF          FCB    $FF
7234: FF          FCB    $FF
7235: FF          FCB    $FF
7236: FF          FCB    $FF
7237: FF          FCB    $FF
7238: FF          FCB    $FF
7239: FF          FCB    $FF
723A: FF          FCB    $FF
723B: FF          FCB    $FF
723C: FF          FCB    $FF
723D: FF          FCB    $FF
723E: FF          FCB    $FF
723F: FF          FCB    $FF
7240: FF          FCB    $FF
7241: FF          FCB    $FF
7242: FF          FCB    $FF
7243: FF          FCB    $FF
7244: FF          FCB    $FF
7245: FF          FCB    $FF
7246: FF          FCB    $FF
7247: FF          FCB    $FF
7248: FF          FCB    $FF
7249: FF          FCB    $FF
724A: FF          FCB    $FF
724B: FF          FCB    $FF
724C: FF          FCB    $FF
724D: FF          FCB    $FF
724E: FF          FCB    $FF
724F: FF          FCB    $FF
7250: FF          FCB    $FF
7251: FF          FCB    $FF
7252: FF          FCB    $FF
7253: FF          FCB    $FF
7254: FF          FCB    $FF
7255: FF          FCB    $FF
7256: FF          FCB    $FF
7257: FF          FCB    $FF
7258: FF          FCB    $FF
7259: FF          FCB    $FF
725A: FF          FCB    $FF
725B: FF          FCB    $FF
725C: FF          FCB    $FF
725D: FF          FCB    $FF
725E: FF          FCB    $FF
725F: FF          FCB    $FF
7260: FF          FCB    $FF
7261: FF          FCB    $FF
7262: FF          FCB    $FF
7263: FF          FCB    $FF
7264: FF          FCB    $FF
7265: FF          FCB    $FF
7266: FF          FCB    $FF
7267: FF          FCB    $FF
7268: FF          FCB    $FF
7269: FF          FCB    $FF
726A: FF          FCB    $FF
726B: FF          FCB    $FF
726C: FF          FCB    $FF
726D: FF          FCB    $FF
726E: FF          FCB    $FF
726F: FF          FCB    $FF
7270: FF          FCB    $FF
7271: FF          FCB    $FF
7272: FF          FCB    $FF
7273: FF          FCB    $FF
7274: FF          FCB    $FF
7275: FF          FCB    $FF
7276: FF          FCB    $FF
7277: FF          FCB    $FF
7278: FF          FCB    $FF
7279: FF          FCB    $FF
727A: FF          FCB    $FF
727B: FF          FCB    $FF
727C: FF          FCB    $FF
727D: FF          FCB    $FF
727E: FF          FCB    $FF
727F: FF          FCB    $FF
7280: FF          FCB    $FF
7281: FF          FCB    $FF
7282: FF          FCB    $FF
7283: FF          FCB    $FF
7284: FF          FCB    $FF
7285: FF          FCB    $FF
7286: FF          FCB    $FF
7287: FF          FCB    $FF
7288: FF          FCB    $FF
7289: FF          FCB    $FF
728A: FF          FCB    $FF
728B: FF          FCB    $FF
728C: FF          FCB    $FF
728D: FF          FCB    $FF
728E: FF          FCB    $FF
728F: FF          FCB    $FF
7290: FF          FCB    $FF
7291: FF          FCB    $FF
7292: FF          FCB    $FF
7293: FF          FCB    $FF
7294: FF          FCB    $FF
7295: FF          FCB    $FF
7296: FF          FCB    $FF
7297: FF          FCB    $FF
7298: FF          FCB    $FF
7299: FF          FCB    $FF
729A: FF          FCB    $FF
729B: FF          FCB    $FF
729C: FF          FCB    $FF
729D: FF          FCB    $FF
729E: FF          FCB    $FF
729F: FF          FCB    $FF
72A0: FF          FCB    $FF
72A1: FF          FCB    $FF
72A2: FF          FCB    $FF
72A3: FF          FCB    $FF
72A4: FF          FCB    $FF
72A5: FF          FCB    $FF
72A6: FF          FCB    $FF
72A7: FF          FCB    $FF
72A8: FF          FCB    $FF
72A9: FF          FCB    $FF
72AA: FF          FCB    $FF
72AB: FF          FCB    $FF
72AC: FF          FCB    $FF
72AD: FF          FCB    $FF
72AE: FF          FCB    $FF
72AF: FF          FCB    $FF
72B0: FF          FCB    $FF
72B1: FF          FCB    $FF
72B2: FF          FCB    $FF
72B3: FF          FCB    $FF
72B4: FF          FCB    $FF
72B5: FF          FCB    $FF
72B6: FF          FCB    $FF
72B7: FF          FCB    $FF
72B8: FF          FCB    $FF
72B9: FF          FCB    $FF
72BA: FF          FCB    $FF
72BB: FF          FCB    $FF
72BC: FF          FCB    $FF
72BD: FF          FCB    $FF
72BE: FF          FCB    $FF
72BF: FF          FCB    $FF
72C0: FF          FCB    $FF
72C1: FF          FCB    $FF
72C2: FF          FCB    $FF
72C3: FF          FCB    $FF
72C4: FF          FCB    $FF
72C5: FF          FCB    $FF
72C6: FF          FCB    $FF
72C7: FF          FCB    $FF
72C8: FF          FCB    $FF
72C9: FF          FCB    $FF
72CA: FF          FCB    $FF
72CB: FF          FCB    $FF
72CC: FF          FCB    $FF
72CD: FF          FCB    $FF
72CE: FF          FCB    $FF
72CF: FF          FCB    $FF
72D0: FF          FCB    $FF
72D1: FF          FCB    $FF
72D2: FF          FCB    $FF
72D3: FF          FCB    $FF
72D4: FF          FCB    $FF
72D5: FF          FCB    $FF
72D6: FF          FCB    $FF
72D7: FF          FCB    $FF
72D8: FF          FCB    $FF
72D9: FF          FCB    $FF
72DA: FF          FCB    $FF
72DB: FF          FCB    $FF
72DC: FF          FCB    $FF
72DD: FF          FCB    $FF
72DE: FF          FCB    $FF
72DF: FF          FCB    $FF
72E0: FF          FCB    $FF
72E1: FF          FCB    $FF
72E2: FF          FCB    $FF
72E3: FF          FCB    $FF
72E4: FF          FCB    $FF
72E5: FF          FCB    $FF
72E6: FF          FCB    $FF
72E7: FF          FCB    $FF
72E8: FF          FCB    $FF
72E9: FF          FCB    $FF
72EA: FF          FCB    $FF
72EB: FF          FCB    $FF
72EC: FF          FCB    $FF
72ED: FF          FCB    $FF
72EE: FF          FCB    $FF
72EF: FF          FCB    $FF
72F0: FF          FCB    $FF
72F1: FF          FCB    $FF
72F2: FF          FCB    $FF
72F3: FF          FCB    $FF
72F4: FF          FCB    $FF
72F5: FF          FCB    $FF
72F6: FF          FCB    $FF
72F7: FF          FCB    $FF
72F8: FF          FCB    $FF
72F9: FF          FCB    $FF
72FA: FF          FCB    $FF
72FB: FF          FCB    $FF
72FC: FF          FCB    $FF
72FD: FF          FCB    $FF
72FE: FF          FCB    $FF
72FF: FF          FCB    $FF
7300: FF          FCB    $FF
7301: FF          FCB    $FF
7302: FF          FCB    $FF
7303: FF          FCB    $FF
7304: FF          FCB    $FF
7305: FF          FCB    $FF
7306: FF          FCB    $FF
7307: FF          FCB    $FF
7308: FF          FCB    $FF
7309: FF          FCB    $FF
730A: FF          FCB    $FF
730B: FF          FCB    $FF
730C: FF          FCB    $FF
730D: FF          FCB    $FF
730E: FF          FCB    $FF
730F: FF          FCB    $FF
7310: FF          FCB    $FF
7311: FF          FCB    $FF
7312: FF          FCB    $FF
7313: FF          FCB    $FF
7314: FF          FCB    $FF
7315: FF          FCB    $FF
7316: FF          FCB    $FF
7317: FF          FCB    $FF
7318: FF          FCB    $FF
7319: FF          FCB    $FF
731A: FF          FCB    $FF
731B: FF          FCB    $FF
731C: FF          FCB    $FF
731D: FF          FCB    $FF
731E: FF          FCB    $FF
731F: FF          FCB    $FF
7320: FF          FCB    $FF
7321: FF          FCB    $FF
7322: FF          FCB    $FF
7323: FF          FCB    $FF
7324: FF          FCB    $FF
7325: FF          FCB    $FF
7326: FF          FCB    $FF
7327: FF          FCB    $FF
7328: FF          FCB    $FF
7329: FF          FCB    $FF
732A: FF          FCB    $FF
732B: FF          FCB    $FF
732C: FF          FCB    $FF
732D: FF          FCB    $FF
732E: FF          FCB    $FF
732F: FF          FCB    $FF
7330: FF          FCB    $FF
7331: FF          FCB    $FF
7332: FF          FCB    $FF
7333: FF          FCB    $FF
7334: FF          FCB    $FF
7335: FF          FCB    $FF
7336: FF          FCB    $FF
7337: FF          FCB    $FF
7338: FF          FCB    $FF
7339: FF          FCB    $FF
733A: FF          FCB    $FF
733B: FF          FCB    $FF
733C: FF          FCB    $FF
733D: FF          FCB    $FF
733E: FF          FCB    $FF
733F: FF          FCB    $FF
7340: FF          FCB    $FF
7341: FF          FCB    $FF
7342: FF          FCB    $FF
7343: FF          FCB    $FF
7344: FF          FCB    $FF
7345: FF          FCB    $FF
7346: FF          FCB    $FF
7347: FF          FCB    $FF
7348: FF          FCB    $FF
7349: FF          FCB    $FF
734A: FF          FCB    $FF
734B: FF          FCB    $FF
734C: FF          FCB    $FF
734D: FF          FCB    $FF
734E: FF          FCB    $FF
734F: FF          FCB    $FF
7350: FF          FCB    $FF
7351: FF          FCB    $FF
7352: FF          FCB    $FF
7353: FF          FCB    $FF
7354: FF          FCB    $FF
7355: FF          FCB    $FF
7356: FF          FCB    $FF
7357: FF          FCB    $FF
7358: FF          FCB    $FF
7359: FF          FCB    $FF
735A: FF          FCB    $FF
735B: FF          FCB    $FF
735C: FF          FCB    $FF
735D: FF          FCB    $FF
735E: FF          FCB    $FF
735F: FF          FCB    $FF
7360: FF          FCB    $FF
7361: FF          FCB    $FF
7362: FF          FCB    $FF
7363: FF          FCB    $FF
7364: FF          FCB    $FF
7365: FF          FCB    $FF
7366: FF          FCB    $FF
7367: FF          FCB    $FF
7368: FF          FCB    $FF
7369: FF          FCB    $FF
736A: FF          FCB    $FF
736B: FF          FCB    $FF
736C: FF          FCB    $FF
736D: FF          FCB    $FF
736E: FF          FCB    $FF
736F: FF          FCB    $FF
7370: FF          FCB    $FF
7371: FF          FCB    $FF
7372: FF          FCB    $FF
7373: FF          FCB    $FF
7374: FF          FCB    $FF
7375: FF          FCB    $FF
7376: FF          FCB    $FF
7377: FF          FCB    $FF
7378: FF          FCB    $FF
7379: FF          FCB    $FF
737A: FF          FCB    $FF
737B: FF          FCB    $FF
737C: FF          FCB    $FF
737D: FF          FCB    $FF
737E: FF          FCB    $FF
737F: FF          FCB    $FF
7380: FF          FCB    $FF
7381: FF          FCB    $FF
7382: FF          FCB    $FF
7383: FF          FCB    $FF
7384: FF          FCB    $FF
7385: FF          FCB    $FF
7386: FF          FCB    $FF
7387: FF          FCB    $FF
7388: FF          FCB    $FF
7389: FF          FCB    $FF
738A: FF          FCB    $FF
738B: FF          FCB    $FF
738C: FF          FCB    $FF
738D: FF          FCB    $FF
738E: FF          FCB    $FF
738F: FF          FCB    $FF
7390: FF          FCB    $FF
7391: FF          FCB    $FF
7392: FF          FCB    $FF
7393: FF          FCB    $FF
7394: FF          FCB    $FF
7395: FF          FCB    $FF
7396: FF          FCB    $FF
7397: FF          FCB    $FF
7398: FF          FCB    $FF
7399: FF          FCB    $FF
739A: FF          FCB    $FF
739B: FF          FCB    $FF
739C: FF          FCB    $FF
739D: FF          FCB    $FF
739E: FF          FCB    $FF
739F: FF          FCB    $FF
73A0: FF          FCB    $FF
73A1: FF          FCB    $FF
73A2: FF          FCB    $FF
73A3: FF          FCB    $FF
73A4: FF          FCB    $FF
73A5: FF          FCB    $FF
73A6: FF          FCB    $FF
73A7: FF          FCB    $FF
73A8: FF          FCB    $FF
73A9: FF          FCB    $FF
73AA: FF          FCB    $FF
73AB: FF          FCB    $FF
73AC: FF          FCB    $FF
73AD: FF          FCB    $FF
73AE: FF          FCB    $FF
73AF: FF          FCB    $FF
73B0: FF          FCB    $FF
73B1: FF          FCB    $FF
73B2: FF          FCB    $FF
73B3: FF          FCB    $FF
73B4: FF          FCB    $FF
73B5: FF          FCB    $FF
73B6: FF          FCB    $FF
73B7: FF          FCB    $FF
73B8: FF          FCB    $FF
73B9: FF          FCB    $FF
73BA: FF          FCB    $FF
73BB: FF          FCB    $FF
73BC: FF          FCB    $FF
73BD: FF          FCB    $FF
73BE: FF          FCB    $FF
73BF: FF          FCB    $FF
73C0: FF          FCB    $FF
73C1: FF          FCB    $FF
73C2: FF          FCB    $FF
73C3: FF          FCB    $FF
73C4: FF          FCB    $FF
73C5: FF          FCB    $FF
73C6: FF          FCB    $FF
73C7: FF          FCB    $FF
73C8: FF          FCB    $FF
73C9: FF          FCB    $FF
73CA: FF          FCB    $FF
73CB: FF          FCB    $FF
73CC: FF          FCB    $FF
73CD: FF          FCB    $FF
73CE: FF          FCB    $FF
73CF: FF          FCB    $FF
73D0: FF          FCB    $FF
73D1: FF          FCB    $FF
73D2: FF          FCB    $FF
73D3: FF          FCB    $FF
73D4: FF          FCB    $FF
73D5: FF          FCB    $FF
73D6: FF          FCB    $FF
73D7: FF          FCB    $FF
73D8: FF          FCB    $FF
73D9: FF          FCB    $FF
73DA: FF          FCB    $FF
73DB: FF          FCB    $FF
73DC: FF          FCB    $FF
73DD: FF          FCB    $FF
73DE: FF          FCB    $FF
73DF: FF          FCB    $FF
73E0: FF          FCB    $FF
73E1: FF          FCB    $FF
73E2: FF          FCB    $FF
73E3: FF          FCB    $FF
73E4: FF          FCB    $FF
73E5: FF          FCB    $FF
73E6: FF          FCB    $FF
73E7: FF          FCB    $FF
73E8: FF          FCB    $FF
73E9: FF          FCB    $FF
73EA: FF          FCB    $FF
73EB: FF          FCB    $FF
73EC: FF          FCB    $FF
73ED: FF          FCB    $FF
73EE: FF          FCB    $FF
73EF: FF          FCB    $FF
73F0: FF          FCB    $FF
73F1: FF          FCB    $FF
73F2: FF          FCB    $FF
73F3: FF          FCB    $FF
73F4: FF          FCB    $FF
73F5: FF          FCB    $FF
73F6: FF          FCB    $FF
73F7: FF          FCB    $FF
73F8: FF          FCB    $FF
73F9: FF          FCB    $FF
73FA: FF          FCB    $FF
73FB: FF          FCB    $FF
73FC: FF          FCB    $FF
73FD: FF          FCB    $FF
73FE: FF          FCB    $FF
73FF: FF          FCB    $FF
7400: FF          FCB    $FF
7401: FF          FCB    $FF
7402: FF          FCB    $FF
7403: FF          FCB    $FF
7404: FF          FCB    $FF
7405: FF          FCB    $FF
7406: FF          FCB    $FF
7407: FF          FCB    $FF
7408: FF          FCB    $FF
7409: FF          FCB    $FF
740A: FF          FCB    $FF
740B: FF          FCB    $FF
740C: FF          FCB    $FF
740D: FF          FCB    $FF
740E: FF          FCB    $FF
740F: FF          FCB    $FF
7410: FF          FCB    $FF
7411: FF          FCB    $FF
7412: FF          FCB    $FF
7413: FF          FCB    $FF
7414: FF          FCB    $FF
7415: FF          FCB    $FF
7416: FF          FCB    $FF
7417: FF          FCB    $FF
7418: FF          FCB    $FF
7419: FF          FCB    $FF
741A: FF          FCB    $FF
741B: FF          FCB    $FF
741C: FF          FCB    $FF
741D: FF          FCB    $FF
741E: FF          FCB    $FF
741F: FF          FCB    $FF
7420: FF          FCB    $FF
7421: FF          FCB    $FF
7422: FF          FCB    $FF
7423: FF          FCB    $FF
7424: FF          FCB    $FF
7425: FF          FCB    $FF
7426: FF          FCB    $FF
7427: FF          FCB    $FF
7428: FF          FCB    $FF
7429: 60 62       BRA    $748D
742B: 74 4E       BVS    $747B
742D: 74 59       BVS    $7488
742F: 74 64       BVS    $7495
7431: 74 6F       BVS    $74A2
7433: 74 7A       BVS    $74AF
7435: 74 85       BVS    $73BC
7437: 74 90       BVS    $73C9
7439: 74 9B       BVS    $73D6
743B: 74 A6       BVS    $73E3
743D: 75 3D       BMI    $747C
743F: 75 69       BMI    $74AA
7441: 76 A8       BLT    $73EB
7443: 77 33       BLE    $7478
7445: 77 6E       BLE    $74B5
7447: 7A 10 7A    LBCS   $84C4
744A: 31 7A       ORB    #$7A
744C: 4D 00       CMPX   ,?+
744E: 43 DD       LDX    [?,U]
7450: 53 54 41    CMPS   #$41,U
7453: 47 45 40 31 LDU    #$4031,?
7457: 3F 00       TFR    A,A
7459: 43 DD       LDX    [?,U]
745B: 53 54 41    CMPS   #$41,U
745E: 47 45 40 32 LDU    #$4032,?
7462: 3F 00       TFR    A,A
7464: 43 DD       LDX    [?,U]
7466: 53 54 41    CMPS   #$41,U
7469: 47 45 40 33 LDU    #$4033,?
746D: 3F 00       TFR    A,A
746F: 43 DD       LDX    [?,U]
7471: 53 54 41    CMPS   #$41,U
7474: 47 45 40 34 LDU    #$4034,?
7478: 3F 00       TFR    A,A
747A: 43 DD       LDX    [?,U]
747C: 53 54 41    CMPS   #$41,U
747F: 47 45 40 35 LDU    #$4035,?
7483: 3F 00       TFR    A,A
7485: 43 DD       LDX    [?,U]
7487: 53 54 41    CMPS   #$41,U
748A: 47 45 40 36 LDU    #$4036,?
748E: 3F 00       TFR    A,A
7490: 43 DD       LDX    [?,U]
7492: 53 54 41    CMPS   #$41,U
7495: 47 45 40 37 LDU    #$4037,?
7499: 3F 00       TFR    A,A
749B: 43 DD       LDX    [?,U]
749D: 53 54 41    CMPS   #$41,U
74A0: 47 45 40 38 LDU    #$4038,?
74A4: 3F 00       TFR    A,A
74A6: 41 1D 57 41 LDD    [#$5741,?]
74AA: 52 4E 49    CMPS   #$4E49
74AD: 4E 47 2F    CMPY   #$472F
74B0: 42 13 44    LDX    #$1344
74B3: 49 53       LDS    ,--U
74B5: 54 52 49    ADDD   #$5249
74B8: 42 55 54    LDX    #$5554
74BB: 49 4F 4E 40 LDS    [$4E40]
74BF: 4F 52       CMPY   ,-U
74C1: 40 45 58    LDD    #$4558
74C4: 50 4F 52    CMPU   #$4F52
74C7: 54 40 4F    ADDD   #$404F
74CA: 46 40 2F    LDU    #$402F
74CD: 42 D3 54    LDX    #$D354
74D0: 48 49 53    LDS    #$4953
74D3: 40 56 49    LDD    #$5649
74D6: 44 45 4F    LDY    #$454F
74D9: 40 47 41    LDD    #$4741
74DC: 4D 45 40 4F CMPX   #$404F,?
74E0: 55 54 53    ADDD   #$53,U
74E3: 49 44 45    LDS    #$45,?
74E6: 40 4F 46    LDD    #$4F46
74E9: 40 2F 43    LDD    #$2F43
74EC: 93          LSRA
74ED: 4A 41 50    CMPD   #$4150
74F0: 41 4E       LDD    [,?]
74F2: 40 4D 41    LDD    #$4D41
74F5: 59 40       STX    ,?+
74F7: 56 49 4F    SUBD   #$494F
74FA: 4C 41 54    CMPX   #$4154
74FD: 45 40       LDY    ,?+
74FF: 2F 44 53    EORB   #$53,?
7502: 54 52 41    ADDD   #$5241
7505: 44 45 4D    LDY    #$454D
7508: 41 52       LDD    ,-U
750A: 4B 40       CMPD   ,?+
750C: 4F 52       CMPY   ,-U
750E: 40 43 4F    LDD    #$434F
7511: 50 59 52    CMPU   #$5952
7514: 49 47 48 54 LDS    $4854
7518: 40 4C 41    LDD    #$4C41
751B: 57 53       SUBD   ,--U
751D: 2F 45 13 41 EORB   #$1341,?
7521: 4E 44 40    CMPY   #$4440
7524: 4D 41       CMPX   ,?++
7526: 59 40       STX    ,?+
7528: 43 4F 4E 53 LDX    [$4E53]
752C: 54 49 54    ADDD   #$4954
752F: 55 54 45    ADDD   #$45,U
7532: 40 41 40    LDD    #$4140
7535: 43 52       LDX    ,-U
7537: 49 4D 45 3C LDS    [#$453C,?]
753B: 3F 00       TFR    A,A
753D: 40 9A 52    LDD    #$9A52
7540: 40 41 40    LDD    #$4140
7543: 4E 40 4B    CMPY   #$404B
7546: 40 49 40    LDD    #$4940
7549: 4E 40 47    CMPY   #$4047
754C: 2F 41       EORB   ,?++
754E: 13 52       LDB    ,-U
7550: 41 4E       LDD    [,?]
7552: 4B 40       CMPD   ,?+
7554: 40 40 53    LDD    #$4053
7557: 43 4F 52 45 LDX    [$5245]
755B: 40 40 53    LDD    #$4053
755E: 54 41 47    ADDD   #$4147
7561: 45 40       LDY    ,?+
7563: 4E 41 4D    CMPY   #$414D
7566: 45 3F 40 42 LDY    [$4042]
756A: D3          FCB    $D3
756B: 40 41 53    LDD    #$4153
756E: 40 59 4F    LDD    #$594F
7571: 55 40       ADDD   ,?+
7573: 48 41 56    LDS    #$4156
7576: 45 40       LDY    ,?+
7578: 52 55 42    CMPS   #$5542
757B: 42 45 44    LDX    #$4544
757E: 40 4F 55    LDD    #$4F55
7581: 54 40 41    ADDD   #$4041
7584: 4C 4C 2F    CMPX   #$4C2F
7587: 43 53       LDX    ,--U
7589: 54 48 45    ADDD   #$4845
758C: 40 50 55    LDD    #$5055
758F: 4E 4B 53    CMPY   #$4B53
7592: 3B 59       STB    [,U++]
7594: 4F 55 40 43 CMPY   #$4043,U
7598: 41 4E       LDD    [,?]
759A: 40 46 49    LDD    #$4649
759D: 47 48       LDU    [,?+]
759F: 54 40 45    ADDD   #$4045
75A2: 41 43       LDD    ,--?
75A4: 48 2F 43    LDS    #$2F43
75A7: D3          FCB    $D3
75A8: 4F 54 48    CMPY   #$48,U
75AB: 45 52       LDY    ,-U
75AD: 40 44 55    LDD    #$4455
75B0: 52 49 4E    CMPS   #$494E
75B3: 47 40       LDU    ,?+
75B5: 54 48 45    ADDD   #$4845
75B8: 40 54 49    LDD    #$5449
75BB: 4D 45 40 41 CMPX   #$4041,?
75BF: 4C 4C 4F    CMPX   #$4C4F
75C2: 57 45 44 3C SUBD   #$443C,?
75C6: 2F 44 53    EORB   #$53,?
75C9: 40 57 49    LDD    #$5749
75CC: 54 48 40    ADDD   #$4840
75CF: 45 41       LDY    ,?++
75D1: 43 48       LDX    [,?+]
75D3: 40 48 49    LDD    #$4849
75D6: 54 3B 59    ADDD   #$3B59
75D9: 4F 55 40 47 CMPY   #$4047,U
75DD: 45 54 40    LDY    #$40,U
75E0: 45 58       LDY    [,U+]
75E2: 54 52 41    ADDD   #$5241
75E5: 2F 44 D3    EORB   #$-2D,?
75E8: 54 49 4D    ADDD   #$494D
75EB: 45 40       LDY    ,?+
75ED: 54 4F 40    ADDD   #$4F40
75F0: 46 49 47    LDU    #$4947
75F3: 48 54 40    LDS    #$5440
75F6: 45 41       LDY    ,?++
75F8: 43 48       LDX    [,?+]
75FA: 40 4F 54    LDD    #$4F54
75FD: 48 45 52    LDS    #$4552
7600: 3C 2F       ANDCC  #$2F
7602: 42 1D 40    LDX    #$1D40
7605: 40 40 40    LDD    #$4040
7608: 40 40 40    LDD    #$4040
760B: 40 40 2F    LDD    #$402F
760E: 42 D3 40    LDX    #$D340
7611: 40 40 40    LDD    #$4040
7614: 40 40 40    LDD    #$4040
7617: 40 40 40    LDD    #$4040
761A: 40 40 40    LDD    #$4040
761D: 40 40 40    LDD    #$4040
7620: 40 40 40    LDD    #$4040
7623: 40 40 40    LDD    #$4040
7626: 40 40 40    LDD    #$4040
7629: 40 40 2F    LDD    #$402F
762C: 43 53       LDX    ,--U
762E: 40 40 40    LDD    #$4040
7631: 40 40 40    LDD    #$4040
7634: 40 40 40    LDD    #$4040
7637: 40 40 40    LDD    #$4040
763A: 40 40 40    LDD    #$4040
763D: 40 40 40    LDD    #$4040
7640: 40 40 40    LDD    #$4040
7643: 40 40 40    LDD    #$4040
7646: 40 40 40    LDD    #$4040
7649: 40 2F 43    LDD    #$2F43
764C: D3          FCB    $D3
764D: 40 40 40    LDD    #$4040
7650: 40 40 40    LDD    #$4040
7653: 40 40 40    LDD    #$4040
7656: 40 40 40    LDD    #$4040
7659: 40 40 40    LDD    #$4040
765C: 40 40 40    LDD    #$4040
765F: 40 40 40    LDD    #$4040
7662: 40 40 40    LDD    #$4040
7665: 40 40 40    LDD    #$4040
7668: 40 40 40    LDD    #$4040
766B: 2F 44 53    EORB   #$53,?
766E: 40 40 40    LDD    #$4040
7671: 40 40 40    LDD    #$4040
7674: 40 40 40    LDD    #$4040
7677: 40 40 40    LDD    #$4040
767A: 40 40 40    LDD    #$4040
767D: 40 40 40    LDD    #$4040
7680: 40 40 40    LDD    #$4040
7683: 40 40 40    LDD    #$4040
7686: 40 40 40    LDD    #$4040
7689: 40 2F 44    LDD    #$2F44
768C: D3          FCB    $D3
768D: 40 40 40    LDD    #$4040
7690: 40 40 40    LDD    #$4040
7693: 40 40 40    LDD    #$4040
7696: 40 40 40    LDD    #$4040
7699: 40 40 40    LDD    #$4040
769C: 40 40 40    LDD    #$4040
769F: 40 40 40    LDD    #$4040
76A2: 40 40 40    LDD    #$4040
76A5: 40 3F 40    LDD    #$3F40
76A8: 42 1D 4D    LDX    #$1D4D
76AB: 49 53       LDS    ,--U
76AD: 53 49       CMPS   [,?++]
76AF: 4F 4E       CMPY   [,?]
76B1: 2F 42       EORB   ,-?
76B3: D3          FCB    $D3
76B4: 40 54 48    LDD    #$5448
76B7: 45 53       LDY    ,--U
76B9: 45 40       LDY    ,?+
76BB: 47 49       LDU    [,?++]
76BD: 52 4C 53    CMPS   #$4C53
76C0: 40 48 41    LDD    #$4841
76C3: 56 45 40    SUBD   #$4540
76C6: 41 4C 4C    LDD    [#$4C,?]
76C9: 40 42 45    LDD    #$4245
76CC: 45 4E       LDY    [,?]
76CE: 2F 43       EORB   ,--?
76D0: 53 4B       CMPS   [,--?]
76D2: 49 44 4E    LDS    #$4E,?
76D5: 41 50       LDD    ,U+
76D7: 50 45 44    CMPU   #$4544
76DA: 40 42 59    LDD    #$4259
76DD: 40 54 48    LDD    #$5448
76E0: 49 53       LDS    ,--U
76E2: 40 46 41    LDD    #$4641
76E5: 54 40 54    ADDD   #$4054
76E8: 4F 41       CMPY   ,?++
76EA: 44 3D 2F    LDY    #$3D2F
76ED: 43 D3       LDX    ?,U
76EF: 40 47 4F    LDD    #$474F
76F2: 40 47 45    LDD    #$4745
76F5: 54 40 54    ADDD   #$4054
76F8: 48 45 4D    LDS    #$454D
76FB: 40 42 41    LDD    #$4241
76FE: 43 4B       LDX    [,--?]
7700: 40 41 4E    LDD    #$414E
7703: 44 40 43    LDY    #$4043
7706: 4C 45 41    CMPX   #$4541
7709: 4E 2F 44    CMPY   #$2F44
770C: 53 55 50 40 CMPS   #$5040,U
7710: 54 48 45    ADDD   #$4845
7713: 40 53 54    LDD    #$5354
7716: 52 45 45    CMPS   #$4545
7719: 54 53 40    ADDD   #$5340
771C: 57 48       SUBD   [,?+]
771E: 49 4C 45    LDS    [#$45,?]
7721: 40 59 4F    LDD    #$594F
7724: 55 3A       ADDD   [,-Y]
7726: 52 45 2F    CMPS   #$452F
7729: 44 D3 41    LDY    #$D341
772C: 54 40 49    ADDD   #$4049
772F: 54 3C 3F    ADDD   #$3C3F
7732: 40 45 D6    LDD    #$45D6
7735: 54 52 59    ADDD   #$5259
7738: 40 41 47    LDD    #$4147
773B: 41 49       LDD    [,?++]
773D: 4E 40 57    CMPY   #$4057
7740: 49 4D 50 53 LDS    [#$5053,?]
7744: 40 41 4E    LDD    #$414E
7747: 44 2F 46    LDY    #$2F46
774A: 50 4D 41    CMPU   #$4D41
774D: 4B 45 40 4D CMPD   #$404D,?
7751: 59 40       STX    ,?+
7753: 44 41 59    LDY    #$4159
7756: 40 3C 3C    LDD    #$3C3C
7759: 3C 40       ANDCC  #$40
775B: 41 47 41 49 LDD    $4149
775F: 4E 3C 40    CMPY   #$3C40
7762: 48 41 40    LDS    #$4140
7765: 48 41 41    LDS    #$4141
7768: 41 41       LDD    ,?++
776A: 3D 3D       ORCC   #$3D
776C: 3F 40       TFR    A,DP
776E: 42 D2 40    LDX    #$D240
7771: 53 4F 52 52 CMPS   [$5252]
7775: 59 40       STX    ,?+
7777: 46 4F 52    LDU    #$4F52
777A: 40 4B 45    LDD    #$4B45
777D: 45 50       LDY    ,U+
777F: 49 4E       LDS    [,?]
7781: 47 40       LDU    ,?+
7783: 59 4F 55 40 STX    [$5540]
7787: 57 41       SUBD   ,?++
7789: 49 54 49    LDS    #$49,U
778C: 4E 47 3B    CMPY   #$473B
778F: 2F 43       EORB   ,--?
7791: 52 47 49    CMPS   #$4749
7794: 52 4C 53    CMPS   #$4C53
7797: 3C 40       ANDCC  #$40
7799: 44 4F 40    LDY    #$4F40
779C: 59 4F 55 40 STX    [$5540]
77A0: 4D 49       CMPX   [,?++]
77A2: 4E 44 40    CMPY   #$4440
77A5: 42 45 49    LDX    #$4549
77A8: 4E 47 2F    CMPY   #$472F
77AB: 43 D2       LDX    ?,U
77AD: 4B 49       CMPD   [,?++]
77AF: 44 4E 41    LDY    #$4E41
77B2: 50 50 45    CMPU   #$5045
77B5: 44 40 41    LDY    #$4041
77B8: 47 41       LDU    ,?++
77BA: 49 4E       LDS    [,?]
77BC: 40 3C 3C    LDD    #$3C3C
77BF: 3C 40       ANDCC  #$40
77C1: 42 59 40    LDX    #$5940
77C4: 4D 45 3D 3E CMPX   #$3D3E,?
77C8: 2F 42       EORB   ,-?
77CA: D2          FCB    $D2
77CB: 40 40 40    LDD    #$4040
77CE: 40 40 40    LDD    #$4040
77D1: 40 40 40    LDD    #$4040
77D4: 40 40 40    LDD    #$4040
77D7: 40 40 40    LDD    #$4040
77DA: 40 40 40    LDD    #$4040
77DD: 40 40 40    LDD    #$4040
77E0: 40 40 40    LDD    #$4040
77E3: 40 40 40    LDD    #$4040
77E6: 40 40 40    LDD    #$4040
77E9: 40 2F 43    LDD    #$2F43
77EC: 52 40 40    CMPS   #$4040
77EF: 40 40 40    LDD    #$4040
77F2: 40 40 40    LDD    #$4040
77F5: 40 40 40    LDD    #$4040
77F8: 40 40 40    LDD    #$4040
77FB: 40 40 40    LDD    #$4040
77FE: 40 40 40    LDD    #$4040
7801: 40 40 40    LDD    #$4040
7804: 40 2F 43    LDD    #$2F43
7807: D2          FCB    $D2
7808: 40 40 40    LDD    #$4040
780B: 40 40 40    LDD    #$4040
780E: 40 40 40    LDD    #$4040
7811: 40 40 40    LDD    #$4040
7814: 40 40 40    LDD    #$4040
7817: 40 40 40    LDD    #$4040
781A: 40 40 40    LDD    #$4040
781D: 40 40 40    LDD    #$4040
7820: 40 40 40    LDD    #$4040
7823: 2F 42       EORB   ,-?
7825: DB          FCB    $DB
7826: 40 53 54    LDD    #$5354
7829: 41 46       LDD    ,?
782B: 46 40 40    LDU    #$4040
782E: 40 40 40    LDD    #$4040
7831: 40 40 2F    LDD    #$402F
7834: 42 DB 40    LDX    #$DB40
7837: 40 40 40    LDD    #$4040
783A: 40 40 2F    LDD    #$402F
783D: 42 D9 40    LDX    #$D940
7840: 53 4F 46 54 CMPS   [$4654]
7844: 57 41       SUBD   ,?++
7846: 52 45 40    CMPS   #$4540
7849: 44 45 53    LDY    #$4553
784C: 49 47 4E 45 LDS    $4E45
7850: 52 40 40    CMPS   #$4040
7853: 40 2F 43    LDD    #$2F43
7856: 5C 4D 3C 4F STS    [#$3C4F,?]
785A: 48 53 41    LDS    #$5341
785D: 57 41       SUBD   ,?++
785F: 40 40 2F    LDD    #$402F
7862: 43 DC 4D    LDX    [<$4D]
7865: 3C 49       ANDCC  #$49
7867: 4E 4F 55    CMPY   #$4F55
786A: 45 40       LDY    ,?+
786C: 2F 44 5C    EORB   #$5C,?
786F: 43 3C 4C    LDX    [#$4C,Y]
7872: 45 45 40 2F LDY    #$402F,?
7876: 44 DC 40    LDY    #$DC40
7879: 40 40 40    LDD    #$4040
787C: 40 40 40    LDD    #$4040
787F: 40 40 40    LDD    #$4040
7882: 40 40 40    LDD    #$4040
7885: 40 40 40    LDD    #$4040
7888: 40 40 40    LDD    #$4040
788B: 40 40 2F    LDD    #$402F
788E: 42 D9 40    LDX    #$D940
7891: 40 40 40    LDD    #$4040
7894: 40 40 40    LDD    #$4040
7897: 40 40 40    LDD    #$4040
789A: 40 40 40    LDD    #$4040
789D: 40 40 40    LDD    #$4040
78A0: 40 40 40    LDD    #$4040
78A3: 40 40 2F    LDD    #$402F
78A6: 43 5C 40    LDX    [#$40,U]
78A9: 40 40 40    LDD    #$4040
78AC: 40 40 40    LDD    #$4040
78AF: 40 2F 43    LDD    #$2F43
78B2: DC          FCB    $DC
78B3: 40 40 40    LDD    #$4040
78B6: 40 40 40    LDD    #$4040
78B9: 40 2F 44    LDD    #$2F44
78BC: 5C 40       STS    ,?+
78BE: 40 40 40    LDD    #$4040
78C1: 40 2F 42    LDD    #$2F42
78C4: D9          FCB    $D9
78C5: 40 47 52    LDD    #$4752
78C8: 41 50       LDD    ,U+
78CA: 48 49 43    LDS    #$4943
78CD: 40 44 45    LDD    #$4445
78D0: 53 49       CMPS   [,?++]
78D2: 47 4E       LDU    [,?]
78D4: 45 52       LDY    ,-U
78D6: 40 40 40    LDD    #$4040
78D9: 2F 43       EORB   ,--?
78DB: 5C 4D 3C 4B STS    [#$3C4B,?]
78DF: 55 4B       ADDD   [,--?]
78E1: 49 4E       LDS    [,?]
78E3: 4F 40       CMPY   ,?+
78E5: 2F 43       EORB   ,--?
78E7: DC          FCB    $DC
78E8: 43 3C 48    LDX    [#$48,Y]
78EB: 41 4E       LDD    [,?]
78ED: 41 4E       LDD    [,?]
78EF: 4F 40       CMPY   ,?+
78F1: 2F 44 5C    EORB   #$5C,?
78F4: 4F 4F 42 4F CMPY   [$424F]
78F8: 4B 45 40 48 CMPD   #$4048,?
78FC: 41 4D 41 4B LDD    [#$414B,?]
7900: 41 57 41 40 LDD    $4140
7904: 2F 42       EORB   ,-?
7906: D9          FCB    $D9
7907: 40 40 40    LDD    #$4040
790A: 40 40 40    LDD    #$4040
790D: 40 40 40    LDD    #$4040
7910: 40 40 40    LDD    #$4040
7913: 40 40 40    LDD    #$4040
7916: 40 40 40    LDD    #$4040
7919: 40 2F 43    LDD    #$2F43
791C: 5C 40       STS    ,?+
791E: 40 40 40    LDD    #$4040
7921: 40 40 40    LDD    #$4040
7924: 40 2F 43    LDD    #$2F43
7927: DC          FCB    $DC
7928: 40 40 40    LDD    #$4040
792B: 40 40 40    LDD    #$4040
792E: 40 40 2F    LDD    #$402F
7931: 44 5C 40    LDY    #$5C40
7934: 40 40 40    LDD    #$4040
7937: 40 40 40    LDD    #$4040
793A: 40 40 40    LDD    #$4040
793D: 40 40 40    LDD    #$4040
7940: 40 40 2F    LDD    #$402F
7943: 42 D9 40    LDX    #$D940
7946: 53 4F 55 4E CMPS   [$554E]
794A: 44 40 44    LDY    #$4044
794D: 45 53       LDY    ,--U
794F: 49 47 4E 45 LDS    $4E45
7953: 52 40 40    CMPS   #$4040
7956: 40 40 40    LDD    #$4040
7959: 2F 43       EORB   ,--?
795B: 5C 4B       STS    [,--?]
795D: 3C 4D       ANDCC  #$4D
795F: 41 54 53    LDD    #$53,U
7962: 55 42       ADDD   ,-?
7964: 41 52       LDD    ,-U
7966: 41 40       LDD    ,?+
7968: 2F 43       EORB   ,--?
796A: DC          FCB    $DC
796B: 4D 3C 49    CMPX   [#$49,Y]
796E: 5A 55 4D 49 STY    #$4D49,U
7972: 40 2F 42    LDD    #$2F42
7975: D9          FCB    $D9
7976: 40 40 40    LDD    #$4040
7979: 40 40 40    LDD    #$4040
797C: 40 40 40    LDD    #$4040
797F: 40 40 40    LDD    #$4040
7982: 40 40 40    LDD    #$4040
7985: 40 40 2F    LDD    #$402F
7988: 43 5C 40    LDX    [#$40,U]
798B: 40 40 40    LDD    #$4040
798E: 40 40 40    LDD    #$4040
7991: 40 40 40    LDD    #$4040
7994: 40 2F 43    LDD    #$2F43
7997: DC          FCB    $DC
7998: 40 40 40    LDD    #$4040
799B: 40 40 40    LDD    #$4040
799E: 40 2F 42    LDD    #$2F42
79A1: D9          FCB    $D9
79A2: 40 48 41    LDD    #$4841
79A5: 52 44 57    CMPS   #$4457
79A8: 41 52       LDD    ,-U
79AA: 45 40       LDY    ,?+
79AC: 44 45 53    LDY    #$4553
79AF: 49 47 4E 45 LDS    $4E45
79B3: 52 40 40    CMPS   #$4040
79B6: 2F 43       EORB   ,--?
79B8: 5C 53       STS    ,--U
79BA: 3C 59       ANDCC  #$59
79BC: 41 53       LDD    ,--U
79BE: 55 44 41    ADDD   #$41,?
79C1: 40 2F 42    LDD    #$2F42
79C4: D9          FCB    $D9
79C5: 40 40 40    LDD    #$4040
79C8: 40 40 40    LDD    #$4040
79CB: 40 40 40    LDD    #$4040
79CE: 40 40 40    LDD    #$4040
79D1: 40 40 40    LDD    #$4040
79D4: 40 40 40    LDD    #$4040
79D7: 40 2F 43    LDD    #$2F43
79DA: 5C 40       STS    ,?+
79DC: 40 40 40    LDD    #$4040
79DF: 40 40 40    LDD    #$4040
79E2: 40 2F 42    LDD    #$2F42
79E5: D9          FCB    $D9
79E6: 54 48 41    ADDD   #$4841
79E9: 4E 4B 53    CMPY   #$4B53
79EC: 40 41 40    LDD    #$4140
79EF: 4C 4F 54    CMPX   #$4F54
79F2: 2F 43       EORB   ,--?
79F4: 52 41 4E    CMPS   #$414E
79F7: 44 40 42    LDY    #$4042
79FA: 45 40       LDY    ,?+
79FC: 43 41       LDX    ,?++
79FE: 52 45 46    CMPS   #$4546
7A01: 55 4C 40    ADDD   [#$40,?]
7A04: 4F 55 54 40 CMPY   #$5440,U
7A08: 54 48 45    ADDD   #$4845
7A0B: 52 45 3D    CMPS   #$453D
7A0E: 3F 00       TFR    A,A
7A10: 43 D2       LDX    ?,U
7A12: 50 52 45    CMPU   #$5245
7A15: 53 53       CMPS   ,--U
7A17: 40 53 54    LDD    #$5354
7A1A: 41 52       LDD    ,-U
7A1C: 54 40 42    ADDD   #$4042
7A1F: 55 54 54    ADDD   #$54,U
7A22: 4F 4E       CMPY   [,?]
7A24: 40 4F 4E    LDD    #$4F4E
7A27: 45 40       LDY    ,?+
7A29: 4F 52       CMPY   ,-U
7A2B: 40 54 57    LDD    #$5457
7A2E: 4F 3F 00 43 CMPY   [$0043]
7A32: D6          FCB    $D6
7A33: 54 48 45    ADDD   #$4845
7A36: 40 42 4F    LDD    #$424F
7A39: 53 53       CMPS   ,--U
7A3B: 45 53       LDY    ,--U
7A3D: 40 53 54    LDD    #$5354
7A40: 52 49 4B    CMPS   #$494B
7A43: 45 40       LDY    ,?+
7A45: 42 41 43    LDX    #$4143
7A48: 4B 3D 3D 3F CMPD   [#$3D3F,Y]
7A4C: 40 43 54    LDD    #$4354
7A4F: 54 48 45    ADDD   #$4845
7A52: 40 47 41    LDD    #$4741
7A55: 4D 45 40 49 CMPX   #$4049,?
7A59: 53 40       CMPS   ,?+
7A5B: 4E 4F 54    CMPY   #$4F54
7A5E: 40 4F 56    LDD    #$4F56
7A61: 45 52       LDY    ,-U
7A63: 40 59 45    LDD    #$5945
7A66: 54 3D 3D    ADDD   #$3D3D
7A69: 2F 43       EORB   ,--?
7A6B: D1          FCB    $D1
7A6C: 41 40       LDD    ,?+
7A6E: 53 50       CMPS   ,U+
7A70: 45 43       LDY    ,--?
7A72: 49 41       LDS    ,?++
7A74: 4C 40 53    CMPX   #$4053
7A77: 54 41 47    ADDD   #$4147
7A7A: 45 40       LDY    ,?+
7A7C: 57 49       SUBD   [,?++]
7A7E: 4C 4C 40    CMPX   #$4C40
7A81: 43 4F 4D 45 LDX    [$4D45]
7A85: 40 52 49    LDD    #$5249
7A88: 47 48       LDU    [,?+]
7A8A: 54 40 2F    ADDD   #$402F
7A8D: 44 54 41    LDY    #$5441
7A90: 46 54 45    LDU    #$5445
7A93: 52 40 59    CMPS   #$4059
7A96: 4F 55 40 53 CMPY   #$4053,U
7A9A: 45 45 40 54 LDY    #$4054,?
7A9E: 48 45 40    LDS    #$4540
7AA1: 44 45 4D    LDY    #$454D
7AA4: 4F 3C 2F    CMPY   [#$2F,Y]
7AA7: 44 D9 50    LDY    #$D950
7AAA: 4C 45 41    CMPX   #$4541
7AAD: 53 45 40 57 CMPS   #$4057,?
7AB1: 41 49       LDD    [,?++]
7AB3: 54 3D 3D    ADDD   #$3D3D
7AB6: 3F 00       TFR    A,A
7AB8: 01          FCB    $01
7AB9: 02          FCB    $02
7ABA: 02          FCB    $02
7ABB: 02          FCB    $02
7ABC: 02          FCB    $02
7ABD: 02          FCB    $02
7ABE: 02          FCB    $02
7ABF: 02          FCB    $02
7AC0: 03          FCB    $03
7AC1: 03          FCB    $03
7AC2: 0F C0       PULLU  S,PC
7AC4: 10 00       LDA    #$00
7AC6: 10 40       LDA    #$40
7AC8: 10 80       LDA    #$80
7ACA: 7A DC 7A    LBCS   $5747
7ACD: EC          FCB    $EC
7ACE: 7A FC 7B    LBCS   $774C
7AD1: 0C 7B       PUSHS  U,Y,X,DP,A,CC
7AD3: 1C 7B       SUBA   #$7B
7AD5: 2C 7B       EORA   #$7B
7AD7: 3C 7B       ANDCC  #$7B
7AD9: 4C 7B 2C    CMPX   #$7B2C
7ADC: 00          FCB    $00
7ADD: B0          ABX
7ADE: 00          FCB    $00
7ADF: 13 00       LDB    ,?+
7AE1: E0          FCB    $E0
7AE2: 00          FCB    $00
7AE3: 13 01       LDB    ,?++
7AE5: 10 00       LDA    #$00
7AE7: 13 01       LDB    ,?++
7AE9: 28 00       BITA   #$00
7AEB: 13 00       LDB    ,?+
7AED: B0          ABX
7AEE: 00          FCB    $00
7AEF: 52 00 E0    CMPS   #$00E0
7AF2: 00          FCB    $00
7AF3: 38 01       SETLN  #$01
7AF5: 10 00       LDA    #$00
7AF7: 52 01 28    CMPS   #$0128
7AFA: 00          FCB    $00
7AFB: 38 00       SETLN  #$00
7AFD: B0          ABX
7AFE: 00          FCB    $00
7AFF: 2D 00       EORB   #$00
7B01: E0          FCB    $E0
7B02: 00          FCB    $00
7B03: 2D 01       EORB   #$01
7B05: 10 00       LDA    #$00
7B07: 2D 01       EORB   #$01
7B09: 28 00       BITA   #$00
7B0B: 2D 00       EORB   #$00
7B0D: F0          FCB    $F0
7B0E: 00          FCB    $00
7B0F: 2A 00       BITA   ,?+
7B11: F0          FCB    $F0
7B12: 00          FCB    $00
7B13: 18 01       ADCA   #$01
7B15: 10 00       LDA    #$00
7B17: 2A 01       BITA   ,?++
7B19: 28 00       BITA   #$00
7B1B: 18 00       ADCA   #$00
7B1D: B0          ABX
7B1E: 00          FCB    $00
7B1F: 1E 00       SUBA   ,?+
7B21: E0          FCB    $E0
7B22: 00          FCB    $00
7B23: 1E 01       SUBA   ,?++
7B25: 10 00       LDA    #$00
7B27: 1E 01       SUBA   ,?++
7B29: 28 00       BITA   #$00
7B2B: 1E 00       SUBA   ,?+
7B2D: B0          ABX
7B2E: 00          FCB    $00
7B2F: 4B 00       CMPD   ,?+
7B31: E0          FCB    $E0
7B32: 00          FCB    $00
7B33: 2D 01       EORB   #$01
7B35: 10 00       LDA    #$00
7B37: 4B 01       CMPD   ,?++
7B39: 28 00       BITA   #$00
7B3B: 2D 00       EORB   #$00
7B3D: B0          ABX
7B3E: 00          FCB    $00
7B3F: 60 00       BRA    $7B41
7B41: E0          FCB    $E0
7B42: 00          FCB    $00
7B43: 60 01       BRA    $7B46
7B45: 10 00       LDA    #$00
7B47: 60 01       BRA    $7B4A
7B49: 28 00       BITA   #$00
7B4B: 60 00       BRA    $7B4D
7B4D: B0          ABX
7B4E: 00          FCB    $00
7B4F: 18 00       ADCA   #$00
7B51: E0          FCB    $E0
7B52: 00          FCB    $00
7B53: 2D 01       EORB   #$01
7B55: 10 00       LDA    #$00
7B57: 18 01       ADCA   #$01
7B59: 28 00       BITA   #$00
7B5B: 2D 00       EORB   #$00
7B5D: CB 00       TSTW   ,?+
7B5F: 83          COMA
7B60: 01          FCB    $01
7B61: 6E 00 83    LBGE   $7BE7
7B64: 00          FCB    $00
7B65: D8          FCB    $D8
7B66: 00          FCB    $00
7B67: 83          COMA
7B68: 01          FCB    $01
7B69: 7D 00 83    LBMI   $7BEF
7B6C: 01          FCB    $01
7B6D: 00          FCB    $00
7B6E: 00          FCB    $00
7B6F: 50 00 D0    CMPU   #$00D0
7B72: 00          FCB    $00
7B73: 30 00       ORA    #$00
7B75: C0 00       ROLDI  #$00
7B77: 40 00 F0    LDD    #$00F0
7B7A: 00          FCB    $00
7B7B: 60 04       BRA    $7B81
7B7D: 2B 04 2F    BITB   #$2F,?
7B80: 04          FCB    $04
7B81: 33 04 37    ORB    #$37,?
7B84: 01          FCB    $01
7B85: 02          FCB    $02
7B86: 04          FCB    $04
7B87: 08 7B       LEAX   [,--PC]
7B89: 90          TSTA
7B8A: 7B B0 7B    LBEQ   $2C08
7B8D: D0          BSETW  D,X,U
7B8E: 7B F0 01    LBEQ   $6B92
7B91: 80          CLRA
7B92: 00          FCB    $00
7B93: FF          FCB    $FF
7B94: 00          FCB    $00
7B95: 00          FCB    $00
7B96: 00          FCB    $00
7B97: 00          FCB    $00
7B98: 00          FCB    $00
7B99: 00          FCB    $00
7B9A: 00          FCB    $00
7B9B: 00          FCB    $00
7B9C: 00          FCB    $00
7B9D: 00          FCB    $00
7B9E: 00          FCB    $00
7B9F: 00          FCB    $00
7BA0: 00          FCB    $00
7BA1: 00          FCB    $00
7BA2: 00          FCB    $00
7BA3: 00          FCB    $00
7BA4: 00          FCB    $00
7BA5: 00          FCB    $00
7BA6: 00          FCB    $00
7BA7: 00          FCB    $00
7BA8: 00          FCB    $00
7BA9: 00          FCB    $00
7BAA: 00          FCB    $00
7BAB: 00          FCB    $00
7BAC: 00          FCB    $00
7BAD: 00          FCB    $00
7BAE: FF          FCB    $FF
7BAF: 03          FCB    $03
7BB0: 01          FCB    $01
7BB1: 80          CLRA
7BB2: 00          FCB    $00
7BB3: FF          FCB    $FF
7BB4: 00          FCB    $00
7BB5: 00          FCB    $00
7BB6: 00          FCB    $00
7BB7: 00          FCB    $00
7BB8: 00          FCB    $00
7BB9: 00          FCB    $00
7BBA: 00          FCB    $00
7BBB: 00          FCB    $00
7BBC: 00          FCB    $00
7BBD: 00          FCB    $00
7BBE: 00          FCB    $00
7BBF: 00          FCB    $00
7BC0: 00          FCB    $00
7BC1: 00          FCB    $00
7BC2: 00          FCB    $00
7BC3: 00          FCB    $00
7BC4: 00          FCB    $00
7BC5: 00          FCB    $00
7BC6: 01          FCB    $01
7BC7: 00          FCB    $00
7BC8: 00          FCB    $00
7BC9: 00          FCB    $00
7BCA: 00          FCB    $00
7BCB: 00          FCB    $00
7BCC: 00          FCB    $00
7BCD: 00          FCB    $00
7BCE: FF          FCB    $FF
7BCF: 03          FCB    $03
7BD0: 01          FCB    $01
7BD1: 80          CLRA
7BD2: 00          FCB    $00
7BD3: FF          FCB    $FF
7BD4: 00          FCB    $00
7BD5: 00          FCB    $00
7BD6: 00          FCB    $00
7BD7: 00          FCB    $00
7BD8: 00          FCB    $00
7BD9: 00          FCB    $00
7BDA: 00          FCB    $00
7BDB: 00          FCB    $00
7BDC: 00          FCB    $00
7BDD: 00          FCB    $00
7BDE: 00          FCB    $00
7BDF: 00          FCB    $00
7BE0: 00          FCB    $00
7BE1: 00          FCB    $00
7BE2: 00          FCB    $00
7BE3: 00          FCB    $00
7BE4: 00          FCB    $00
7BE5: 00          FCB    $00
7BE6: 02          FCB    $02
7BE7: 00          FCB    $00
7BE8: 00          FCB    $00
7BE9: 00          FCB    $00
7BEA: 00          FCB    $00
7BEB: 00          FCB    $00
7BEC: 00          FCB    $00
7BED: 00          FCB    $00
7BEE: FF          FCB    $FF
7BEF: 03          FCB    $03
7BF0: 01          FCB    $01
7BF1: 80          CLRA
7BF2: 00          FCB    $00
7BF3: FF          FCB    $FF
7BF4: 00          FCB    $00
7BF5: 00          FCB    $00
7BF6: 00          FCB    $00
7BF7: 00          FCB    $00
7BF8: 00          FCB    $00
7BF9: 00          FCB    $00
7BFA: 00          FCB    $00
7BFB: 00          FCB    $00
7BFC: 00          FCB    $00
7BFD: 00          FCB    $00
7BFE: 00          FCB    $00
7BFF: 00          FCB    $00
7C00: 00          FCB    $00
7C01: 00          FCB    $00
7C02: 00          FCB    $00
7C03: 00          FCB    $00
7C04: 00          FCB    $00
7C05: 00          FCB    $00
7C06: 03          FCB    $03
7C07: 00          FCB    $00
7C08: 00          FCB    $00
7C09: 00          FCB    $00
7C0A: 00          FCB    $00
7C0B: 00          FCB    $00
7C0C: 00          FCB    $00
7C0D: 00          FCB    $00
7C0E: FF          FCB    $FF
7C0F: 03          FCB    $03
7C10: 7C 22 7C    LBVS   $9E8F
7C13: 22 7C 26    SBCA   [#$26,PC]
7C16: 7C 26 7C    LBVS   $A295
7C19: 22 7C 22    SBCA   [#$22,PC]
7C1C: 7C 22 7C    LBVS   $9E9B
7C1F: 26 7C 22    ANDA   [#$22,PC]
7C22: 00          FCB    $00
7C23: 03          FCB    $03
7C24: 02          FCB    $02
7C25: 03          FCB    $03
7C26: 40 43 42    LDD    #$4342
7C29: 43 7C 3C    LDX    [#$3C,PC]
7C2C: 7C 3F 7C    LBVS   $BBAB
7C2F: 42 7C 45    LDX    #$7C45
7C32: 7C 48 7C    LBVS   $C4B1
7C35: 4B 7C 4E    CMPD   [#$4E,PC]
7C38: 7C 51 7C    LBVS   $CDB7
7C3B: 54 00 06    ADDD   #$0006
7C3E: 0D 00       PUSHU  
7C40: 07          FCB    $07
7C41: 0A 40       LEAU   ,?+
7C43: 47 4B       LDU    [,--?]
7C45: 40 46 4A    LDD    #$464A
7C48: 00          FCB    $00
7C49: 09 08       LEAY   [,?+]
7C4B: 00          FCB    $00
7C4C: 06          FCB    $06
7C4D: 0A 00       LEAU   ,?+
7C4F: 07          FCB    $07
7C50: 0A 40       LEAU   ,?+
7C52: 46 49 00    LDU    #$4900
7C55: 05          FCB    $05
7C56: 0D 01       PUSHU  CC
7C58: 02          FCB    $02
7C59: 02          FCB    $02
7C5A: 02          FCB    $02
7C5B: 8F          RTS
7C5C: 0F 04       PULLU  B
7C5E: 05          FCB    $05
7C5F: 01          FCB    $01
7C60: 00          FCB    $00
7C61: 02          FCB    $02
7C62: 00          FCB    $00
7C63: FF          FCB    $FF
7C64: 00          FCB    $00
7C65: 02          FCB    $02
7C66: 00          FCB    $00
7C67: 8F          RTS
7C68: 0F 06       PULLU  D
7C6A: 05          FCB    $05
7C6B: 01          FCB    $01
7C6C: 00          FCB    $00
7C6D: 02          FCB    $02
7C6E: 00          FCB    $00
7C6F: FF          FCB    $FF
7C70: 00          FCB    $00
7C71: 02          FCB    $02
7C72: 00          FCB    $00
7C73: 00          FCB    $00
7C74: 08 02       LEAX   ,-?
7C76: 01          FCB    $01
7C77: 00          FCB    $00
7C78: 00          FCB    $00
7C79: 00          FCB    $00
7C7A: 00          FCB    $00
7C7B: 00          FCB    $00
7C7C: 00          FCB    $00
7C7D: 00          FCB    $00
7C7E: 00          FCB    $00
7C7F: 00          FCB    $00
7C80: 08 01       LEAX   ,?++
7C82: 02          FCB    $02
7C83: 00          FCB    $00
7C84: 00          FCB    $00
7C85: 00          FCB    $00
7C86: 00          FCB    $00
7C87: 00          FCB    $00
7C88: 00          FCB    $00
7C89: 00          FCB    $00
7C8A: 00          FCB    $00
7C8B: 8F          RTS
7C8C: 08 04 05    LEAX   #$05,?
7C8F: 01          FCB    $01
7C90: 00          FCB    $00
7C91: 02          FCB    $02
7C92: 00          FCB    $00
7C93: FF          FCB    $FF
7C94: 00          FCB    $00
7C95: 02          FCB    $02
7C96: 00          FCB    $00
7C97: 00          FCB    $00
7C98: 07          FCB    $07
7C99: 02          FCB    $02
7C9A: 03          FCB    $03
7C9B: 00          FCB    $00
7C9C: 00          FCB    $00
7C9D: 00          FCB    $00
7C9E: 00          FCB    $00
7C9F: 00          FCB    $00
7CA0: 00          FCB    $00
7CA1: 00          FCB    $00
7CA2: 00          FCB    $00
7CA3: 00          FCB    $00
7CA4: 07          FCB    $07
7CA5: 01          FCB    $01
7CA6: 03          FCB    $03
7CA7: 00          FCB    $00
7CA8: 00          FCB    $00
7CA9: 00          FCB    $00
7CAA: 00          FCB    $00
7CAB: 00          FCB    $00
7CAC: 00          FCB    $00
7CAD: 00          FCB    $00
7CAE: 00          FCB    $00
7CAF: 8F          RTS
7CB0: 0B 04 05    LEAS   #$05,?
7CB3: 01          FCB    $01
7CB4: 00          FCB    $00
7CB5: 03          FCB    $03
7CB6: 00          FCB    $00
7CB7: FF          FCB    $FF
7CB8: 00          FCB    $00
7CB9: 02          FCB    $02
7CBA: 00          FCB    $00
7CBB: 8F          RTS
7CBC: 07          FCB    $07
7CBD: 05          FCB    $05
7CBE: 05          FCB    $05
7CBF: 00          FCB    $00
7CC0: 00          FCB    $00
7CC1: 00          FCB    $00
7CC2: 00          FCB    $00
7CC3: 00          FCB    $00
7CC4: 00          FCB    $00
7CC5: 00          FCB    $00
7CC6: 00          FCB    $00
7CC7: 00          FCB    $00
7CC8: 07          FCB    $07
7CC9: 03          FCB    $03
7CCA: 01          FCB    $01
7CCB: 00          FCB    $00
7CCC: 00          FCB    $00
7CCD: 00          FCB    $00
7CCE: 00          FCB    $00
7CCF: 00          FCB    $00
7CD0: 00          FCB    $00
7CD1: 00          FCB    $00
7CD2: 00          FCB    $00
7CD3: 00          FCB    $00
7CD4: 07          FCB    $07
7CD5: 03          FCB    $03
7CD6: 01          FCB    $01
7CD7: 00          FCB    $00
7CD8: 00          FCB    $00
7CD9: 00          FCB    $00
7CDA: 00          FCB    $00
7CDB: 00          FCB    $00
7CDC: 00          FCB    $00
7CDD: 00          FCB    $00
7CDE: 00          FCB    $00
7CDF: 8F          RTS
7CE0: 07          FCB    $07
7CE1: 05          FCB    $05
7CE2: 05          FCB    $05
7CE3: 00          FCB    $00
7CE4: 00          FCB    $00
7CE5: 00          FCB    $00
7CE6: 00          FCB    $00
7CE7: 00          FCB    $00
7CE8: 00          FCB    $00
7CE9: 00          FCB    $00
7CEA: 00          FCB    $00
7CEB: 8F          RTS
7CEC: 00          FCB    $00
7CED: 09 0A       LEAY   [,-?]
7CEF: FE          FCB    $FE
7CF0: 00          FCB    $00
7CF1: 03          FCB    $03
7CF2: 00          FCB    $00
7CF3: 02          FCB    $02
7CF4: 00          FCB    $00
7CF5: 03          FCB    $03
7CF6: 00          FCB    $00
7CF7: 8F          RTS
7CF8: 10 04       LDA    #$04
7CFA: 05          FCB    $05
7CFB: 00          FCB    $00
7CFC: 00          FCB    $00
7CFD: 00          FCB    $00
7CFE: 00          FCB    $00
7CFF: 00          FCB    $00
7D00: 00          FCB    $00
7D01: 00          FCB    $00
7D02: 00          FCB    $00
7D03: 8F          RTS
7D04: 10 04       LDA    #$04
7D06: 05          FCB    $05
7D07: 02          FCB    $02
7D08: 00          FCB    $00
7D09: 03          FCB    $03
7D0A: 00          FCB    $00
7D0B: FE          FCB    $FE
7D0C: 00          FCB    $00
7D0D: 03          FCB    $03
7D0E: 00          FCB    $00
7D0F: 00          FCB    $00
7D10: 10 01       LDA    #$01
7D12: 03          FCB    $03
7D13: 00          FCB    $00
7D14: 00          FCB    $00
7D15: 00          FCB    $00
7D16: 00          FCB    $00
7D17: 00          FCB    $00
7D18: 00          FCB    $00
7D19: 00          FCB    $00
7D1A: 00          FCB    $00
7D1B: 8F          RTS
7D1C: 10 0D       LDA    #$0D
7D1E: 0D 00       PUSHU  
7D20: 00          FCB    $00
7D21: 00          FCB    $00
7D22: 00          FCB    $00
7D23: 00          FCB    $00
7D24: 00          FCB    $00
7D25: 00          FCB    $00
7D26: 00          FCB    $00
7D27: 00          FCB    $00
7D28: 14 03       ADDA   #$03
7D2A: 01          FCB    $01
7D2B: 00          FCB    $00
7D2C: 00          FCB    $00
7D2D: 00          FCB    $00
7D2E: 00          FCB    $00
7D2F: 00          FCB    $00
7D30: 00          FCB    $00
7D31: 00          FCB    $00
7D32: 00          FCB    $00
7D33: 8F          RTS
7D34: 10 06       LDA    #$06
7D36: 0D 00       PUSHU  
7D38: 00          FCB    $00
7D39: 00          FCB    $00
7D3A: 00          FCB    $00
7D3B: 00          FCB    $00
7D3C: 00          FCB    $00
7D3D: 00          FCB    $00
7D3E: 00          FCB    $00
7D3F: 8F          RTS
7D40: 10 0E       LDA    #$0E
7D42: 0F 02       PULLU  A
7D44: 80          CLRA
7D45: 02          FCB    $02
7D46: 80          CLRA
7D47: FE          FCB    $FE
7D48: 80          CLRA
7D49: 02          FCB    $02
7D4A: 80          CLRA
7D4B: 00          FCB    $00
7D4C: 00          FCB    $00
7D4D: 07          FCB    $07
7D4E: 07          FCB    $07
7D4F: 00          FCB    $00
7D50: 00          FCB    $00
7D51: 00          FCB    $00
7D52: 00          FCB    $00
7D53: 00          FCB    $00
7D54: 00          FCB    $00
7D55: 00          FCB    $00
7D56: 00          FCB    $00
7D57: 8F          RTS
7D58: 18 04       ADCA   #$04
7D5A: 04          FCB    $04
7D5B: 00          FCB    $00
7D5C: E0          FCB    $E0
7D5D: 02          FCB    $02
7D5E: 80          CLRA
7D5F: 00          FCB    $00
7D60: 00          FCB    $00
7D61: 00          FCB    $00
7D62: 00          FCB    $00
7D63: 00          FCB    $00
7D64: 08 08       LEAX   [,?+]
7D66: 08 00       LEAX   ,?+
7D68: E0          FCB    $E0
7D69: 02          FCB    $02
7D6A: 00          FCB    $00
7D6B: 00          FCB    $00
7D6C: 00          FCB    $00
7D6D: 00          FCB    $00
7D6E: 00          FCB    $00
7D6F: 8F          RTS
7D70: 0B 06       LEAS   ,?
7D72: 0D 00       PUSHU  
7D74: 00          FCB    $00
7D75: 00          FCB    $00
7D76: 00          FCB    $00
7D77: 00          FCB    $00
7D78: 00          FCB    $00
7D79: 00          FCB    $00
7D7A: 00          FCB    $00
7D7B: 04          FCB    $04
7D7C: 06          FCB    $06
7D7D: 0B 0C 00    LEAS   [#$00,?]
7D80: 00          FCB    $00
7D81: 00          FCB    $00
7D82: 00          FCB    $00
7D83: 00          FCB    $00
7D84: 00          FCB    $00
7D85: 00          FCB    $00
7D86: 00          FCB    $00
7D87: 04          FCB    $04
7D88: 0A 0B       LEAU   [,--?]
7D8A: 0C 00       PUSHS  
7D8C: 00          FCB    $00
7D8D: 00          FCB    $00
7D8E: 00          FCB    $00
7D8F: 00          FCB    $00
7D90: 00          FCB    $00
7D91: 00          FCB    $00
7D92: 00          FCB    $00
7D93: 09 40       LEAY   ,?+
7D95: 09 80       LEAY   A,?
7D97: 09 C0       LEAY   A,?
7D99: FF          FCB    $FF
7D9A: FF          FCB    $FF
7D9B: 09 80       LEAY   A,?
7D9D: 09 C0       LEAY   A,?
7D9F: 09 00       LEAY   ,?+
7DA1: FF          FCB    $FF
7DA2: FF          FCB    $FF
7DA3: 09 C0       LEAY   A,?
7DA5: 09 00       LEAY   ,?+
7DA7: 09 40       LEAY   ,?+
7DA9: FF          FCB    $FF
7DAA: FF          FCB    $FF
7DAB: 09 00       LEAY   ,?+
7DAD: 09 40       LEAY   ,?+
7DAF: 09 80       LEAY   A,?
7DB1: FF          FCB    $FF
7DB2: FF          FCB    $FF
7DB3: 09 00       LEAY   ,?+
7DB5: 09 40       LEAY   ,?+
7DB7: 09 80       LEAY   A,?
7DB9: 09 C0       LEAY   A,?
7DBB: 01          FCB    $01
7DBC: 40 01 30    LDD    #$0130
7DBF: 01          FCB    $01
7DC0: 20 01       SBCA   #$01
7DC2: 10 01       LDA    #$01
7DC4: 00          FCB    $00
7DC5: 01          FCB    $01
7DC6: 00          FCB    $00
7DC7: 01          FCB    $01
7DC8: 00          FCB    $00
7DC9: 00          FCB    $00
7DCA: F0          FCB    $F0
7DCB: 00          FCB    $00
7DCC: E0          FCB    $E0
7DCD: 00          FCB    $00
7DCE: D0          BSETW  D,X,U
7DCF: 00          FCB    $00
7DD0: C0 01       ROLDI  #$01
7DD2: 00          FCB    $00
7DD3: 01          FCB    $01
7DD4: 00          FCB    $00
7DD5: 00          FCB    $00
7DD6: C0 00       ROLDI  #$00
7DD8: F0          FCB    $F0
7DD9: 00          FCB    $00
7DDA: B0          ABX
7DDB: 00          FCB    $00
7DDC: E0          FCB    $E0
7DDD: 00          FCB    $00
7DDE: A0          ROLA
7DDF: 00          FCB    $00
7DE0: D0          BSETW  D,X,U
7DE1: 00          FCB    $00
7DE2: 90          TSTA
7DE3: 00          FCB    $00
7DE4: C0 00       ROLDI  #$00
7DE6: 80          CLRA
7DE7: 01          FCB    $01
7DE8: 00          FCB    $00
7DE9: 00          FCB    $00
7DEA: C0 00       ROLDI  #$00
7DEC: 01          FCB    $01
7DED: 02          FCB    $02
7DEE: 03          FCB    $03
7DEF: 00          FCB    $00
7DF0: 11 12       LDB    #$12
7DF2: 13 70       LDB    ,PC+
7DF4: 14 21       ADDA   #$21
7DF6: 22 20       SBCA   ,X+
7DF8: 30 31       ORA    #$31
7DFA: 32 33       ORA    ,--Y
7DFC: 34 70       CMPA   #$70
7DFE: 71 72       BLS    $7E72
7E00: 73 74       BEQ    $7E76
7E02: 75 76       BMI    $7E7A
7E04: 77 23       BLE    $7E29
7E06: 06          FCB    $06
7E07: 20 06       SBCA   #$06
7E09: 30 06       ORA    #$06
7E0B: 40 06 50    LDD    #$0650
7E0E: 00          FCB    $00
7E0F: C0 00       ROLDI  #$00
7E11: 68 00 B8    LBRA   $7ECC
7E14: 00          FCB    $00
7E15: 68 00 B3    LBRA   $7ECB
7E18: 00          FCB    $00
7E19: 68 00 BC    LBRA   $7ED8
7E1C: 00          FCB    $00
7E1D: 68 00 A0    LBRA   $7EC0
7E20: 00          FCB    $00
7E21: 85 00       COM    ,?+
7E23: BF 00       ASLWA  ,?+
7E25: 85 00       COM    ,?+
7E27: E0          FCB    $E0
7E28: 00          FCB    $00
7E29: 85 00       COM    ,?+
7E2B: FF          FCB    $FF
7E2C: 00          FCB    $00
7E2D: 85 00       COM    ,?+
7E2F: 01          FCB    $01
7E30: 02          FCB    $02
7E31: 03          FCB    $03
7E32: 04          FCB    $04
7E33: 05          FCB    $05
7E34: 06          FCB    $06
7E35: 07          FCB    $07
7E36: 08 09       LEAX   [,?++]
7E38: 11 12       LDB    #$12
7E3A: 13 14 15    LDB    #$15,?
7E3D: 16 17 18 19 ADDA   $1819
7E41: 1A 1B       ADCA   [,--?]
7E43: 1C 1D       SUBA   #$1D
7E45: 1E 1F 20 21 SUBA   [$2021]
7E49: 22 23       SBCA   ,--X
7E4B: 24 25       ANDA   #$25
7E4D: 26 27 28 29 ANDA   $2829
7E51: 2A 31       BITA   ,Y++
7E53: 32 0F 0B 0D ORA    [$0B0D]
7E57: 2B 0C 2C    BITB   [#$2C,?]
7E5A: 2D 2E       EORB   #$2E
7E5C: 2F 30       EORB   ,Y+
7E5E: 6A F1 6B    LBCC   $6FCC
7E61: 3F 6B       TFR    Y,S
7E63: 69 6B 84    LBHI   $E9EA
7E66: 6B BE 6B    LBNE   $3CD4
7E69: F6          FCB    $F6
7E6A: 6C 10 00    LBVC   $8E6D
7E6D: 40 80 C0    LDD    #$80C0
7E70: 00          FCB    $00
7E71: 40 80 C0    LDD    #$80C0
7E74: 00          FCB    $00
7E75: 40 29 B4    LDD    #$29B4
7E78: 49 B4 2A    LDS    <$2A
7E7B: 34 4A       CMPA   #$4A
7E7D: 34 2A       CMPA   #$2A
7E7F: B4          LMUL
7E80: 4A B4 2B    CMPD   #$B42B
7E83: 34 4B       CMPA   #$4B
7E85: 34 33       CMPA   #$33
7E87: B4          LMUL
7E88: 53 B4 34    CMPS   <$34
7E8B: 34 54       CMPA   #$54
7E8D: 34 34       CMPA   #$34
7E8F: B4          LMUL
7E90: 54 B4 35    ADDD   #$B435
7E93: 34 55       CMPA   #$55
7E95: 34 2D       CMPA   #$2D
7E97: B4          LMUL
7E98: 4D B4 2E    CMPX   <$2E
7E9B: 34 4E       CMPA   #$4E
7E9D: 34 3A       CMPA   #$3A
7E9F: 60 3A       BRA    $7EDB
7EA1: 80          CLRA
7EA2: 3A A0       STA    A,X
7EA4: 3A C0       STA    A,?
7EA6: 5A E0       STY    A,S
7EA8: 5B 00       STU    ,?+
7EAA: 5B 20       STU    ,X+
7EAC: 5B 40       STU    ,?+
7EAE: 3B 60       STB    ,S+
7EB0: 3B 80       STB    A,?
7EB2: 00          FCB    $00
7EB3: 00          FCB    $00
7EB4: 01          FCB    $01
7EB5: 01          FCB    $01
7EB6: 02          FCB    $02
7EB7: 02          FCB    $02
7EB8: 03          FCB    $03
7EB9: 03          FCB    $03
7EBA: 04          FCB    $04
7EBB: 04          FCB    $04
7EBC: 05          FCB    $05
7EBD: 06          FCB    $06
7EBE: 06          FCB    $06
7EBF: 07          FCB    $07
7EC0: 07          FCB    $07
7EC1: 08 09       LEAX   [,?++]
7EC3: 09 0A       LEAY   [,-?]
7EC5: 0B 0B       LEAS   [,--?]
7EC7: 0C 0D       PUSHS  DP,B,CC
7EC9: 0E 0E       PULLS  D,DP
7ECB: 0F 10       PULLU  X
7ECD: 11 11       LDB    #$11
7ECF: 12 13       LDA    ,--?
7ED1: 14 15       ADDA   #$15
7ED3: 16 17 18 19 ADDA   $1819
7ED7: 1A 1B       ADCA   [,--?]
7ED9: 1C 1D       SUBA   #$1D
7EDB: 1E 1F 20 21 SUBA   [$2021]
7EDF: 22 23       SBCA   ,--X
7EE1: 25 26       ANDB   #$26
7EE3: 27 29       ANDB   [,X++]
7EE5: 2A 2B       BITA   [,--X]
7EE7: 2D 2E       EORB   #$2E
7EE9: 30 31       ORA    #$31
7EEB: 33 35 36 38 ORB    #$3638,Y
7EEF: 3A 3C 3F    STA    [#$3F,Y]
7EF2: 00          FCB    $00
7EF3: 01          FCB    $01
7EF4: 02          FCB    $02
7EF5: 03          FCB    $03
7EF6: 04          FCB    $04
7EF7: 05          FCB    $05
7EF8: 06          FCB    $06
7EF9: 07          FCB    $07
7EFA: 08 09       LEAX   [,?++]
7EFC: 00          FCB    $00
7EFD: 27 2A       ANDB   [,-X]
7EFF: 28 34       BITA   #$34
7F01: 26 34 0A    ANDA   #$0A,Y
7F04: 0B 0C 0D    LEAS   [#$0D,?]
7F07: 0E 0F       PULLS  CC,D,DP
7F09: 10 11       LDA    #$11
7F0B: 12 13       LDA    ,--?
7F0D: 14 15       ADDA   #$15
7F0F: 16 17 18 19 ADDA   $1819
7F13: 1A 1B       ADCA   [,--?]
7F15: 1C 1D       SUBA   #$1D
7F17: 1E 1F 20 21 SUBA   [$2021]
7F1B: 22 23       SBCA   ,--X
7F1D: 29 2B       BITB   #$2B
7F1F: 2C 2D       EORA   #$2D
7F21: 2E 2F 24 25 EORA   [$2425]
7F25: 68 C2 68    LBRA   $4190
7F28: CC          ABSA
7F29: 68 D6 68    LBRA   $5594
7F2C: E0          FCB    $E0
7F2D: 65 C4       BPL    $7EF3
7F2F: 65 D8       BPL    $7F09
7F31: 66 41       BGE    $7F74
7F33: 66 6F       BGE    $7FA4
7F35: 68 B9 69    LBRA   $38A1
7F38: 04          FCB    $04
7F39: 62 1A       BCC    $7F55
7F3B: 62 E6       BCC    $7F23
7F3D: 65 17       BPL    $7F56
7F3F: 6A C9 6A    LBCC   $48AC
7F42: D4          FCB    $D4
7F43: 63 17       BNE    $7F5C
7F45: 65 82       BPL    $7EC9
7F47: 69 2A 69    LBHI   $A9B3
7F4A: 30 69       ORA    #$69
7F4C: 36 69       CMPA   [,S++]
7F4E: 36 69       CMPA   [,S++]
7F50: 3C 69       ANDCC  #$69
7F52: 3F 6A       TFR    X,S
7F54: 72 D1       BCS    $7F27
7F56: C1 B1       ROLWA  B,Y
7F58: A1          ROLB
7F59: 91          TSTB
7F5A: 81          CLRB
7F5B: 71 61       BLS    $7FBE
7F5D: 51 41       CMPU   ,?++
7F5F: 01          FCB    $01
7F60: 00          FCB    $00
7F61: 10 FF       LDA    #$FF
7F63: 00          FCB    $00
7F64: 00          FCB    $00
7F65: 00          FCB    $00
7F66: 01          FCB    $01
7F67: 01          FCB    $01
7F68: A0          ROLA
7F69: 00          FCB    $00
7F6A: 00          FCB    $00
7F6B: 00          FCB    $00
7F6C: 00          FCB    $00
7F6D: 10 00       LDA    #$00
7F6F: 00          FCB    $00
7F70: 00          FCB    $00
7F71: 01          FCB    $01
7F72: 00          FCB    $00
7F73: 00          FCB    $00
7F74: FF          FCB    $FF
7F75: 00          FCB    $00
7F76: 00          FCB    $00
7F77: 00          FCB    $00
7F78: 00          FCB    $00
7F79: 00          FCB    $00
7F7A: 90          TSTA
7F7B: 00          FCB    $00
7F7C: 00          FCB    $00
7F7D: 00          FCB    $00
7F7E: 00          FCB    $00
7F7F: 10 00       LDA    #$00
7F81: 00          FCB    $00
7F82: 00          FCB    $00
7F83: 01          FCB    $01
7F84: 28 50       BITA   #$50
7F86: 78 03 80    LBRN   $8309
7F89: 05          FCB    $05
7F8A: 00          FCB    $00
7F8B: 02          FCB    $02
7F8C: 40 05 00    LDD    #$0500
7F8F: 01          FCB    $01
7F90: 20 05       SBCA   #$05
7F92: 00          FCB    $00
7F93: FF          FCB    $FF
7F94: E0          FCB    $E0
7F95: 05          FCB    $05
7F96: 00          FCB    $00
7F97: 67 D5       BGT    $7F6E
7F99: 66 A1       BGE    $7F3C
7F9B: 67 19       BGT    $7FB6
7F9D: 68 32 4C    LBRA   $B1EC
7FA0: 6B 99 0D    LBNE   $18B0
7FA3: 6C B5 0D    LBVC   $34B3
7FA6: 6C 88 11    LBVC   $07BA
7FA9: 6C BB 4C    LBVC   $3AF8
7FAC: 6B 99 0D    LBNE   $18BC
7FAF: 6C B5 0D    LBVC   $34BF
7FB2: 6C 88 11    LBVC   $07C6
7FB5: 6C BB 4C    LBVC   $3B04
7FB8: 6B 99 0D    LBNE   $18C8
7FBB: 6C B5 0D    LBVC   $34CB
7FBE: 6C 88 11    LBVC   $07D2
7FC1: 6C BB 4C    LBVC   $3B10
7FC4: 6B 99 0D    LBNE   $18D4
7FC7: 6C B5 0D    LBVC   $34D7
7FCA: 6C 88 11    LBVC   $07DE
7FCD: 6C BB 0C    LBVC   $3ADC
7FD0: 6B 9E 10    LBNE   $1DE3
7FD3: 6C 36 10    LBVC   $B5E6
7FD6: 6C 36 10    LBVC   $B5E9
7FD9: 6C 36 10    LBVC   $B5EC
7FDC: 6C 36 0D    LBVC   $B5EC
7FDF: 6C B5 0D    LBVC   $34EF
7FE2: 6C 88 11    LBVC   $07F6
7FE5: 6C BB 0C    LBVC   $3AF4
7FE8: 6B 9E 10    LBNE   $1DFB
7FEB: 6C 36 10    LBVC   $B5FE
7FEE: 6C 36 10    LBVC   $B601
7FF1: 6C 36 10    LBVC   $B604
7FF4: 6C 36 0D    LBVC   $B604
7FF7: 6C B5 0D    LBVC   $3507
7FFA: 6C 88 11    LBVC   $080E
7FFD: 6C BB 00    LBVC   $3B00
