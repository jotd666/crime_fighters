6000: 12 07 16 5A LDA    $165A		; [global]
6004: 42 7F 87    LDX    #$7F87
6007: 60 04       BRA    $600D
6009: 12 07 16 5B LDA    $165B
600D: 9C          ASLA
600E: A8 A8       JMP    [A,X]
6010: 8B 07 16 5A INC    $165A
6014: 8B C4 3F    INC    <$3F
6017: AB 9F C4    LBSR   $FFDE
601A: 82 07 16 5B CLR    $165B
601E: AB 9F A5    LBSR   $FFC6
6021: 68 9F A5    LBRA   $FFC9
6024: 42 7F 9B    LDX    #$7F9B
6027: 60 E0       BRA    $6009
6029: 42 7F A7    LDX    #$7FA7
602C: 60 DB       BRA    $6009
602E: 42 7F B3    LDX    #$7FB3
6031: 60 D6       BRA    $6009
6033: 42 7F BB    LDX    #$7FBB
6036: 60 D1       BRA    $6009
6038: 42 7F C5    LDX    #$7FC5
603B: 60 CC       BRA    $6009
603D: 42 7F CD    LDX    #$7FCD
6040: 60 C7       BRA    $6009
6042: 42 7F D9    LDX    #$7FD9
6045: 60 C2       BRA    $6009
6047: 42 7F E5    LDX    #$7FE5
604A: 60 BD       BRA    $6009
604C: 8B 07 16 5B INC    $165B
6050: 42 00 00    LDX    #$0000
6053: 10 A1       LDA    #$A1
6055: 3A C4 BA    STA    <$BA
6058: 39 C4 BA    SETLN  <$BA
605B: 80          CLRA
605C: 81          CLRB
605D: 58 21       STD    ,X++
605F: 4C 01 80    CMPX   #$0180
6062: 72 F9       BCS    $605D
6064: 10 81       LDA    #$81
6066: 3A C4 BA    STA    <$BA
6069: 39 C4 BA    SETLN  <$BA
606C: 8F          RTS
606D: AB 9F 56    LBSR   $FFC6
6070: 82 07 16 44 CLR    $1644
6074: 8B 07 16 5B INC    $165B
6078: AB 9F 48    LBSR   $FFC3
607B: 68 9F 42    LBRA   $FFC0
607E: 0C 40       PUSHS  U
6080: 42 7F 39    LDX    #$7F39
6083: 9C          ASLA
6084: 43 A0       LDX    A,X
6086: 46 43 A2    LDU    #$43A2
6089: 12 C4 AA    LDA    <$AA
608C: 73 04       BEQ    $6092
608E: 0A 55 00 80 LEAU   #$0080,U
6092: 41 21       LDD    ,X++
6094: 58 51       STD    ,U++
6096: 41 21       LDD    ,X++
6098: 58 51       STD    ,U++
609A: 0E C0       PULLS  U,PC
609C: AB 03 96    LBSR   $6435
609F: 12 07 3F 81 LDA    $3F81
60A3: 83          COMA
60A4: 24 80       ANDA   #$80
60A6: 63 58       BNE    $6100
60A8: 82 07 16 5B CLR    $165B
60AC: 8B 07 16 5A INC    $165A
60B0: 8F          RTS
60B1: 12 07 3F 82 LDA    $3F82
60B5: 83          COMA
60B6: 24 80       ANDA   #$80
60B8: 6B 04 FB    LBNE   $65B6
60BB: 8E 07 16 5B DEC    $165B
60BF: 40 00 01    LDD    #$0001
60C2: 58 07 16 44 STD    $1644
60C6: 8F          RTS
60C7: 12 07 3F 82 LDA    $3F82
60CB: 83          COMA
60CC: 24 10       ANDA   #$10
60CE: 6B 04 E5    LBNE   $65B6
60D1: 8E 07 16 5B DEC    $165B
60D5: 8E 07 16 5B DEC    $165B
60D9: 40 00 01    LDD    #$0001
60DC: 58 07 16 44 STD    $1644
60E0: 43 07 16 2E LDX    $162E
60E4: 08 24 FF    LEAX   #$-01,X
60E7: 59 07 16 2E STX    $162E
60EB: 8E 07 18 80 DEC    $1880
60EF: 8F          RTS
60F0: AB 03 42    LBSR   $6435
60F3: 12 07 3F 81 LDA    $3F81
60F7: 83          COMA
60F8: 24 80       ANDA   #$80
60FA: 73 04       BEQ    $6100
60FC: 8B 07 16 5B INC    $165B
6100: 8F          RTS
6101: 80          CLRA
6102: 81          CLRB
6103: 58 07 16 5A STD    $165A
6107: 8F          RTS
6108: 41 21       LDD    ,X++
610A: 58 51       STD    ,U++
610C: 8E C4 AA    DEC    <$AA
610F: 63 F7       BNE    $6108
6111: 8F          RTS
6112: 8B 07 16 5B INC    $165B
6116: 46 5C 00    LDU    #$5C00
6119: 10 2D       LDA    #$2D
611B: 3A C4 AA    STA    <$AA
611E: 40 91 02    LDD    #$9102
6121: 3A 54 03    STA    #$03,U
6124: 3B 54 01    STB    #$01,U
6127: 0A 54 08    LEAU   #$08,U
612A: 8E C4 AA    DEC    <$AA
612D: 63 F2       BNE    $6121
612F: AB 00 7B    LBSR   $61AD
6132: AB 00 0A    LBSR   $613F
6135: 92 07 3F 88 TST    $3F88
6139: AB 00 29    LBSR   $6165
613C: 68 00 AE    LBRA   $61ED
613F: 46 5C C8    LDU    #$5CC8
6142: 42 00 9C    LDX    #$009C
6145: 40 00 10    LDD    #$0010
6148: 58 C4 AB    STD    <$AB
614B: 3A C4 AD    STA    <$AD
614E: 44 7F 51    LDY    #$7F51
6151: 10 06       LDA    #$06
6153: 3A C4 AA    STA    <$AA
6156: 40 00 A0    LDD    #$00A0
6159: AB 00 68    LBSR   $61C4
615C: 08 24 EA    LEAX   #$-16,X
615F: 85 C4 AD    COM    <$AD
6162: 63 ED       BNE    $6151
6164: 8F          RTS
6165: 46 5D 28    LDU    #$5D28
6168: 42 00 9C    LDX    #$009C
616B: 40 00 10    LDD    #$0010
616E: 58 C4 AB    STD    <$AB
6171: 3A C4 AD    STA    <$AD
6174: 10 04       LDA    #$04
6176: 3A C4 AA    STA    <$AA
6179: 40 01 10    LDD    #$0110
617C: 44 7E CC    LDY    #$7ECC
617F: AB 00 42    LBSR   $61C4
6182: 08 24 EA    LEAX   #$-16,X
6185: 85 C4 AD    COM    <$AD
6188: 63 EA       BNE    $6174
618A: 8F          RTS
618B: 42 7F 45    LDX    #$7F45
618E: 9C          ASLA
618F: 43 A0       LDX    A,X
6191: 46 5D 28    LDU    #$5D28
6194: 12 C4 AA    LDA    <$AA
6197: 73 03       BEQ    $619C
6199: 0A 54 20    LEAU   #$20,U
619C: 41 21       LDD    ,X++
619E: 3A 54 02    STA    #$02,U
61A1: 3B 54 0A    STB    #$0A,U
61A4: 41 21       LDD    ,X++
61A6: 3A 54 12    STA    #$12,U
61A9: 3B 54 1A    STB    #$1A,U
61AC: 8F          RTS
61AD: 44 7E EE    LDY    #$7EEE
61B0: 46 5C 00    LDU    #$5C00
61B3: 10 19       LDA    #$19
61B5: 3A C4 AA    STA    <$AA
61B8: 40 00 08    LDD    #$0008
61BB: 58 C4 AB    STD    <$AB
61BE: 42 FC E0    LDX    #$FCE0
61C1: 40 FC 94    LDD    #$FC94
61C4: 59 54 04    STX    #$04,U
61C7: 58 54 06    STD    #$06,U
61CA: 55 C4 AB    ADDD   <$AB
61CD: 0C 06       PUSHS  D
61CF: 12 30       LDA    ,Y+
61D1: 3A 54 02    STA    #$02,U
61D4: 50 5C C8    CMPU   #$5CC8
61D7: 62 09       BCC    $61E2
61D9: 40 04 10    LDD    #$0410
61DC: 3A 54 01    STA    #$01,U
61DF: 3B 54 03    STB    #$03,U
61E2: 0E 06       PULLS  D
61E4: 0A 54 08    LEAU   #$08,U
61E7: 8E C4 AA    DEC    <$AA
61EA: 63 D8       BNE    $61C4
61EC: 8F          RTS
61ED: 11 2D       LDB    #$2D
61EF: 46 5C 00    LDU    #$5C00
61F2: 12 56       LDA    ,U
61F4: 30 80       ORA    #$80
61F6: 3A 56       STA    ,U
61F8: 0A 54 08    LEAU   #$08,U
61FB: 8D          DECB
61FC: 63 F4       BNE    $61F2
61FE: 8F          RTS
61FF: 82 C4 AA    CLR    <$AA
6202: 10 FF       LDA    #$FF
6204: 3A C4 AB    STA    <$AB
6207: 44 7F 7B    LDY    #$7F7B
620A: 80          CLRA
620B: 46 00 00    LDU    #$0000
620E: 11 81       LDB    #$81
6210: 3B C4 BA    STB    <$BA
6213: 39 C4 BA    SETLN  <$BA
6216: 3A C4 AC    STA    <$AC
6219: 13 C4 AB    LDB    <$AB
621C: 63 05       BNE    $6223
621E: 40 10 32    LDD    #$1032
6221: 60 03       BRA    $6226
6223: 40 54 76    LDD    #$5476
6226: 3A 07 3D 80 STA    $3D80
622A: 3B 07 3F 00 STB    $3F00
622E: 12 C4 AC    LDA    <$AC
6231: 11 1F       LDB    #$1F
6233: 3B C4 AC    STB    <$AC
6236: 11 81       LDB    #$81
6238: 3B C4 BA    STB    <$BA
623B: 39 C4 BA    SETLN  <$BA
623E: 13 C4 AC    LDB    <$AC
6241: 3B 07 3E 00 STB    $3E00
6245: 11 C1       LDB    #$C1
6247: 3B C4 BA    STB    <$BA
624A: 39 C4 BA    SETLN  <$BA
624D: 42 40 00    LDX    #$4000
6250: 13 C4 AA    LDB    <$AA
6253: 73 03       BEQ    $6258
6255: 08 24 02    LEAX   #$02,X
6258: 13 26       LDB    ,X
625A: 16 26       ADDA   ,X
625C: 62 03       BCC    $6261
625E: 0A 54 01    LEAU   #$01,U
6261: 13 24 01    LDB    #$01,X
6264: 16 24 01    ADDA   #$01,X
6267: 62 03       BCC    $626C
6269: 0A 54 01    LEAU   #$01,U
626C: 08 24 04    LEAX   #$04,X
626F: 4C 60 00    CMPX   #$6000
6272: 72 E4       BCS    $6258
6274: 92 07 3F 88 TST    $3F88
6278: 8E C4 AC    DEC    <$AC
627B: 65 B9       BPL    $6236
627D: 85 C4 AB    COM    <$AB
6280: 73 8C       BEQ    $620E
6282: 11 81       LDB    #$81
6284: 3B C4 BA    STB    <$BA
6287: 39 C4 BA    SETLN  <$BA
628A: 51 36       CMPU   ,Y
628C: 63 08       BNE    $6296
628E: 1E 34 02    SUBA   #$02,Y
6291: 63 03       BNE    $6296
6293: 89          INCA
6294: 60 01       BRA    $6297
6296: 80          CLRA
6297: AB FE F1    LBSR   $618B
629A: 09 34 03    LEAY   #$03,Y
629D: 85 C4 AA    COM    <$AA
62A0: 6B FF 67    LBNE   $620A
62A3: 8B 07 16 5B INC    $165B
62A7: 8F          RTS
62A8: 8B 07 16 5B INC    $165B
62AC: 10 0D       LDA    #$0D
62AE: 3A C4 AA    STA    <$AA
62B1: 42 7F 13    LDX    #$7F13
62B4: 46 41 53    LDU    #$4153
62B7: AB FE 4E    LBSR   $6108
62BA: 82 C4 AB    CLR    <$AB
62BD: 46 43 9A    LDU    #$439A
62C0: 10 03       LDA    #$03
62C2: 3A C4 AA    STA    <$AA
62C5: AB FE 40    LBSR   $6108
62C8: 0A 54 7A    LEAU   #$7A,U
62CB: 85 C4 AB    COM    <$AB
62CE: 63 F0       BNE    $62C0
62D0: 8F          RTS
62D1: 10 20       LDA    #$20
62D3: 3A 07 58 00 STA    $5800
62D7: 82 C4 AA    CLR    <$AA
62DA: 44 58 04    LDY    #$5804
62DD: 46 7F 81    LDU    #$7F81
62E0: 5B C4 AB    STU    <$AB
62E3: 42 00 00    LDX    #$0000
62E6: 40 00 03    LDD    #$0003
62E9: 58 C4 AD    STD    <$AD
62EC: 3A 07 58 02 STA    $5802
62F0: 3B 07 58 03 STB    $5803
62F4: 46 5C 00    LDU    #$5C00
62F7: 81          CLRB
62F8: 92 56       TST    ,U
62FA: 16 36       ADDA   ,Y
62FC: 62 03       BCC    $6301
62FE: 08 24 01    LEAX   #$01,X
6301: 92 54 01    TST    #$01,U
6304: 16 34 01    ADDA   #$01,Y
6307: 62 03       BCC    $630C
6309: 08 24 01    LEAX   #$01,X
630C: 0A 54 04    LEAU   #$04,U
630F: 8A          INCB
6310: 63 E6       BNE    $62F8
6312: 92 07 3F 88 TST    $3F88
6316: 8B C4 AD    INC    <$AD
6319: 13 C4 AD    LDB    <$AD
631C: 3B 07 58 02 STB    $5802
6320: 63 D2       BNE    $62F4
6322: 8E C4 AE    DEC    <$AE
6325: 13 C4 AE    LDB    <$AE
6328: 65 C6       BPL    $62F0
632A: 47 C4 AB    LDU    <$AB
632D: 4D 56       CMPX   ,U
632F: 63 08       BNE    $6339
6331: 1E 54 02    SUBA   #$02,U
6334: 63 03       BNE    $6339
6336: 89          INCA
6337: 60 01       BRA    $633A
6339: 80          CLRA
633A: AB FD 41    LBSR   $607E
633D: 0A 54 03    LEAU   #$03,U
6340: 09 34 02    LEAY   #$02,Y
6343: 85 C4 AA    COM    <$AA
6346: 63 98       BNE    $62E0
6348: 8B 07 16 5B INC    $165B
634C: 8F          RTS
634D: 42 FF F0    LDX    #$FFF0
6350: 59 07 05 52 STX    $0552
6354: 42 28 8C    LDX    #$288C
6357: 44 40 40    LDY    #$4040
635A: 11 0E       LDB    #$0E
635C: 10 12       LDA    #$12
635E: 46 84 85    LDU    #$8485
6361: AB 00 16    LBSR   $637A
6364: 08 24 1C    LEAX   #$1C,X
6367: 10 12       LDA    #$12
6369: 46 86 87    LDU    #$8687
636C: AB 00 0B    LBSR   $637A
636F: 08 24 1C    LEAX   #$1C,X
6372: 8D          DECB
6373: 63 E7       BNE    $635C
6375: 8B 07 16 5B INC    $165B
6379: 8F          RTS
637A: 5B 25 20 00 STU    #$2000,X
637E: 5A 21       STY    ,X++
6380: 8C          DECA
6381: 63 F7       BNE    $637A
6383: 8F          RTS
6384: 80          CLRA
6385: 81          CLRB
6386: 58 07 05 52 STD    $0552
638A: 8B 07 16 5B INC    $165B
638E: 10 06       LDA    #$06
6390: 3A C4 AA    STA    <$AA
6393: 42 7F 07    LDX    #$7F07
6396: 46 41 5B    LDU    #$415B
6399: 68 FD 6C    LBRA   $6108
639C: 8B 07 16 5B INC    $165B
63A0: 82 C4 AA    CLR    <$AA
63A3: 42 7F 5D    LDX    #$7F5D
63A6: 46 2A 4F    LDU    #$2A4F
63A9: 44 4A 4F    LDY    #$4A4F
63AC: AB 00 2E    LBSR   $63DD
63AF: 10 80       LDA    #$80
63B1: 3A C4 AA    STA    <$AA
63B4: 42 7F 5D    LDX    #$7F5D
63B7: 46 2B 4F    LDU    #$2B4F
63BA: 44 4B 4F    LDY    #$4B4F
63BD: AB 00 1D    LBSR   $63DD
63C0: 82 C4 AA    CLR    <$AA
63C3: 42 7F 5D    LDX    #$7F5D
63C6: 46 34 4F    LDU    #$344F
63C9: 44 54 4F    LDY    #$544F
63CC: AB 00 0E    LBSR   $63DD
63CF: 10 80       LDA    #$80
63D1: 3A C4 AA    STA    <$AA
63D4: 42 7F 5D    LDX    #$7F5D
63D7: 46 35 4F    LDU    #$354F
63DA: 44 55 4F    LDY    #$554F
63DD: 0C 10       PUSHS  X
63DF: 10 0F       LDA    #$0F
63E1: 3A C4 AB    STA    <$AB
63E4: AB 00 0F    LBSR   $63F6
63E7: 0E 10       PULLS  X
63E9: 10 0F       LDA    #$0F
63EB: 3A C4 AB    STA    <$AB
63EE: 10 40       LDA    #$40
63F0: 32 C4 AA    ORA    <$AA
63F3: 3A C4 AA    STA    <$AA
63F6: 41 21       LDD    ,X++
63F8: 32 C4 AA    ORA    <$AA
63FB: 3A 54 40    STA    #$40,U
63FE: 3B 34 40    STB    #$40,Y
6401: 3A 50       STA    ,U+
6403: 3B 30       STB    ,Y+
6405: 8E C4 AB    DEC    <$AB
6408: 63 EC       BNE    $63F6
640A: 8F          RTS
640B: 82 C4 B9    CLR    <$B9
640E: 8B 07 16 5B INC    $165B
6412: 42 7B AA    LDX    #$7BAA
6415: 80          CLRA
6416: 13 C4 B9    LDB    <$B9
6419: 9D          ASLB
641A: A0          ROLA
641B: 43 A7       LDX    D,X
641D: 47 21       LDU    ,X++
641F: 43 26       LDX    ,X
6421: 12 20       LDA    ,X+
6423: 13 20       LDB    ,X+
6425: 3B 50       STB    ,U+
6427: 8C          DECA
6428: 63 F9       BNE    $6423
642A: 8B C4 B9    INC    <$B9
642D: 12 C4 B9    LDA    <$B9
6430: 34 1B       CMPA   #$1B
6432: 63 DE       BNE    $6412
6434: 8F          RTS
6435: 42 7C EE    LDX    #$7CEE
6438: 10 02       LDA    #$02
643A: 44 3F 80    LDY    #$3F80
643D: AB 00 3B    LBSR   $647B
6440: 10 02       LDA    #$02
6442: 44 3F 80    LDY    #$3F80
6445: AB 00 27    LBSR   $646F
6448: 10 08       LDA    #$08
644A: 44 3F 81    LDY    #$3F81
644D: AB 00 2B    LBSR   $647B
6450: 10 08       LDA    #$08
6452: 44 3F 82    LDY    #$3F82
6455: AB 00 23    LBSR   $647B
6458: 10 08       LDA    #$08
645A: 44 3F 87    LDY    #$3F87
645D: AB 00 1B    LBSR   $647B
6460: 10 04       LDA    #$04
6462: 44 3F 84    LDY    #$3F84
6465: AB 00 13    LBSR   $647B
6468: 10 08       LDA    #$08
646A: 44 3F 83    LDY    #$3F83
646D: 60 0C       BRA    $647B
646F: 3A C4 AA    STA    <$AA
6472: 13 36       LDB    ,Y
6474: 84          COMB
6475: 94          LSRB
6476: 94          LSRB
6477: 94          LSRB
6478: 94          LSRB
6479: 60 06       BRA    $6481
647B: 3A C4 AA    STA    <$AA
647E: 13 36       LDB    ,Y
6480: 84          COMB
6481: 47 21       LDU    ,X++
6483: 80          CLRA
6484: 94          LSRB
6485: A0          ROLA
6486: 3A 56       STA    ,U
6488: 8E C4 AA    DEC    <$AA
648B: 63 F4       BNE    $6481
648D: 8F          RTS
648E: 82 07 16 45 CLR    $1645
6492: 8B 07 16 44 INC    $1644
6496: 8B 07 16 5B INC    $165B
649A: 42 7E D0    LDX    #$7ED0
649D: 46 41 53    LDU    #$4153
64A0: 10 09       LDA    #$09
64A2: 3A C4 AA    STA    <$AA
64A5: 68 FC 60    LBRA   $6108
64A8: 8E 07 16 44 DEC    $1644
64AC: 63 15       BNE    $64C3
64AE: 10 06       LDA    #$06
64B0: 3A 07 16 44 STA    $1644
64B4: 12 07 16 45 LDA    $1645
64B8: 2C 03       EORA   #$03
64BA: 3A 07 3F 88 STA    $3F88
64BE: 3A 07 16 45 STA    $1645
64C2: 8F          RTS
64C3: 10 01       LDA    #$01
64C5: 8F          RTS
64C6: AB 00 4B    LBSR   $6514
64C9: 90          TSTA
64CA: 73 0B       BEQ    $64D7
64CC: 10 02       LDA    #$02
64CE: 13 07 16 45 LDB    $1645
64D2: 73 14       BEQ    $64E8
64D4: 89          INCA
64D5: 60 11       BRA    $64E8
64D7: AB FF CE    LBSR   $64A8
64DA: 90          TSTA
64DB: 63 0A       BNE    $64E7
64DD: 8B 07 16 5B INC    $165B
64E1: 10 20       LDA    #$20
64E3: 3A 07 16 44 STA    $1644
64E7: 8F          RTS
64E8: 3A 07 16 44 STA    $1644
64EC: 10 04       LDA    #$04
64EE: 3A 07 16 5B STA    $165B
64F2: 8F          RTS
64F3: AB 00 1E    LBSR   $6514
64F6: 90          TSTA
64F7: 73 0A       BEQ    $6503
64F9: 80          CLRA
64FA: 13 07 16 45 LDB    $1645
64FE: 73 E8       BEQ    $64E8
6500: 89          INCA
6501: 60 E5       BRA    $64E8
6503: AB FF A2    LBSR   $64A8
6506: 90          TSTA
6507: 63 DE       BNE    $64E7
6509: 8E 07 16 5B DEC    $165B
650D: 10 20       LDA    #$20
650F: 3A 07 16 44 STA    $1644
6513: 8F          RTS
6514: 12 07 3F 81 LDA    $3F81
6518: 83          COMA
6519: 24 80       ANDA   #$80
651B: 8F          RTS
651C: 12 07 16 44 LDA    $1644
6520: 73 13       BEQ    $6535
6522: 8E 07 16 44 DEC    $1644
6526: 12 07 16 45 LDA    $1645
652A: 2C 03       EORA   #$03
652C: 3A 07 16 45 STA    $1645
6530: 3A 07 3F 88 STA    $3F88
6534: 8F          RTS
6535: 8B 07 16 5B INC    $165B
6539: 80          CLRA
653A: 3A 07 3F 88 STA    $3F88
653E: 8F          RTS
653F: 80          CLRA
6540: 3A 07 18 80 STA    $1880
6544: 11 01       LDB    #$01
6546: 58 07 16 44 STD    $1644
654A: 8B 07 16 5B INC    $165B
654E: 42 7E 85    LDX    #$7E85
6551: 59 07 16 2E STX    $162E
6555: 42 7E E2    LDX    #$7EE2
6558: 46 41 53    LDU    #$4153
655B: 10 06       LDA    #$06
655D: 3A C4 AA    STA    <$AA
6560: 68 FB A5    LBRA   $6108
6563: 43 07 16 44 LDX    $1644
6567: 08 24 FF    LEAX   #$-01,X
656A: 59 07 16 44 STX    $1644
656E: 63 29       BNE    $6599
6570: 40 01 40    LDD    #$0140
6573: 58 07 16 44 STD    $1644
6577: 8B 07 18 80 INC    $1880
657B: 43 07 16 2E LDX    $162E
657F: 12 20       LDA    ,X+
6581: 63 0B       BNE    $658E
6583: 10 01       LDA    #$01
6585: 3A 07 18 80 STA    $1880
6589: 42 7E 85    LDX    #$7E85
658C: 12 20       LDA    ,X+
658E: 59 07 16 2E STX    $162E
6592: 3A 07 3F 8C STA    $3F8C
6596: AB 00 2E    LBSR   $65C7
6599: 12 07 3F 82 LDA    $3F82
659D: 83          COMA
659E: 3F 90       TFR    A,B
65A0: 24 80       ANDA   #$80
65A2: 73 05       BEQ    $65A9
65A4: 8B 07 16 5B INC    $165B
65A8: 8F          RTS
65A9: 25 10       ANDB   #$10
65AB: 73 09       BEQ    $65B6
65AD: 8B 07 16 5B INC    $165B
65B1: 8B 07 16 5B INC    $165B
65B5: 8F          RTS
65B6: AB FF 5B    LBSR   $6514
65B9: 90          TSTA
65BA: 73 EC       BEQ    $65A8
65BC: 10 05       LDA    #$05
65BE: 3A 07 16 5B STA    $165B
65C2: 82 07 3F 8C CLR    $3F8C
65C6: 8F          RTS
65C7: 12 07 18 80 LDA    $1880
65CB: 3F 90       TFR    A,B
65CD: 93          LSRA
65CE: 93          LSRA
65CF: 93          LSRA
65D0: 93          LSRA
65D1: 25 0F       ANDB   #$0F
65D3: 34 0A       CMPA   #$0A
65D5: 72 02       BCS    $65D9
65D7: 14 07       ADDA   #$07
65D9: 35 0A       CMPB   #$0A
65DB: 72 02       BCS    $65DF
65DD: 15 07       ADDB   #$07
65DF: 46 41 60    LDU    #$4160
65E2: 58 56       STD    ,U
65E4: 8F          RTS
65E5: 8B 07 16 5B INC    $165B
65E9: 44 7D D6    LDY    #$7DD6
65EC: 47 31       LDU    ,Y++
65EE: 43 31       LDX    ,Y++
65F0: 12 30       LDA    ,Y+
65F2: 3A C4 AA    STA    <$AA
65F5: 73 ED       BEQ    $65E4
65F7: AB FB 0E    LBSR   $6108
65FA: 60 F0       BRA    $65EC
65FC: AB 00 12    LBSR   $6611
65FF: AB 00 76    LBSR   $6678
6602: AB 00 81    LBSR   $6686
6605: AB 00 9B    LBSR   $66A3
6608: AB 00 B5    LBSR   $66C0
660B: AB 00 CF    LBSR   $66DD
660E: 68 FA E2    LBRA   $60F3
6611: 13 07 3F 87 LDB    $3F87
6615: 84          COMB
6616: 3F 81       TFR    B,A
6618: 44 7D B6    LDY    #$7DB6
661B: 93          LSRA
661C: 93          LSRA
661D: 93          LSRA
661E: 93          LSRA
661F: 25 0F       ANDB   #$0F
6621: 9C          ASLA
6622: 9D          ASLB
6623: 43 B0       LDX    A,Y
6625: 59 C4 AD    STX    <$AD
6628: 43 B1       LDX    B,Y
662A: 59 C4 AB    STX    <$AB
662D: 44 04 AB    LDY    #$04AB
6630: 46 41 E0    LDU    #$41E0
6633: 12 30       LDA    ,Y+
6635: 75 29       BMI    $6660
6637: 11 10       LDB    #$10
6639: 58 51       STD    ,U++
663B: 42 7D 8E    LDX    #$7D8E
663E: 10 03       LDA    #$03
6640: 3A C4 AA    STA    <$AA
6643: AB FA C2    LBSR   $6108
6646: 12 30       LDA    ,Y+
6648: 11 10       LDB    #$10
664A: 58 51       STD    ,U++
664C: 42 7D 94    LDX    #$7D94
664F: 10 03       LDA    #$03
6651: 3A C4 AA    STA    <$AA
6654: AB FA B1    LBSR   $6108
6657: 46 42 E0    LDU    #$42E0
665A: 4E 04 AF    CMPY   #$04AF
665D: 72 D4       BCS    $6633
665F: 8F          RTS
6660: 09 34 01    LEAY   #$01,Y
6663: 42 7D A8    LDX    #$7DA8
6666: 4E 04 AF    CMPY   #$04AF
6669: 72 03       BCS    $666E
666B: 42 7D 9A    LDX    #$7D9A
666E: 10 07       LDA    #$07
6670: 3A C4 AA    STA    <$AA
6673: AB FA 92    LBSR   $6108
6676: 60 DF       BRA    $6657
6678: 12 07 3F 83 LDA    $3F83
667C: 83          COMA
667D: 24 03       ANDA   #$03
667F: 89          INCA
6680: 46 43 A9    LDU    #$43A9
6683: 3A 56       STA    ,U
6685: 8F          RTS
6686: 12 07 3F 83 LDA    $3F83
668A: 83          COMA
668B: 93          LSRA
668C: 93          LSRA
668D: 93          LSRA
668E: 93          LSRA
668F: 93          LSRA
6690: 24 03       ANDA   #$03
6692: 42 7D 3E    LDX    #$7D3E
6695: 9C          ASLA
6696: 43 A0       LDX    A,X
6698: 46 44 64    LDU    #$4464
669B: 10 05       LDA    #$05
669D: 3A C4 AA    STA    <$AA
66A0: 68 FA 65    LBRA   $6108
66A3: 10 02       LDA    #$02
66A5: 3A C4 AA    STA    <$AA
66A8: 46 45 28    LDU    #$4528
66AB: 12 07 3F 83 LDA    $3F83
66AF: 83          COMA
66B0: 28 80       BITA   #$80
66B2: 73 06       BEQ    $66BA
66B4: 42 7D 6E    LDX    #$7D6E
66B7: 68 FA 4E    LBRA   $6108
66BA: 42 7D 72    LDX    #$7D72
66BD: 68 FA 48    LBRA   $6108
66C0: 10 04       LDA    #$04
66C2: 3A C4 AA    STA    <$AA
66C5: 46 45 E6    LDU    #$45E6
66C8: 12 07 3F 84 LDA    $3F84
66CC: 83          COMA
66CD: 28 01       BITA   #$01
66CF: 73 06       BEQ    $66D7
66D1: 42 7D 7E    LDX    #$7D7E
66D4: 68 FA 31    LBRA   $6108
66D7: 42 7D 76    LDX    #$7D76
66DA: 68 FA 2B    LBRA   $6108
66DD: 10 02       LDA    #$02
66DF: 3A C4 AA    STA    <$AA
66E2: 46 46 A7    LDU    #$46A7
66E5: 12 07 3F 84 LDA    $3F84
66E9: 83          COMA
66EA: 28 04       BITA   #$04
66EC: 73 06       BEQ    $66F4
66EE: 42 7D 8A    LDX    #$7D8A
66F1: 68 FA 14    LBRA   $6108
66F4: 42 7D 86    LDX    #$7D86
66F7: 68 FA 0E    LBRA   $6108
66FA: 0C 70       PUSHS  U,Y,X
66FC: 92 C4 1C    TST    <$1C
66FF: 42 05 62    LDX    #$0562
6702: 46 5C 30    LDU    #$5C30
6705: 34 00       CMPA   #$00
6707: 73 06       BEQ    $670F
6709: 42 05 64    LDX    #$0564
670C: 46 5C 50    LDU    #$5C50
670F: 44 7F ED    LDY    #$7FED
6712: 12 B1       LDA    B,Y
6714: 3A C4 FB    STA    <$FB
6717: 12 26       LDA    ,X
6719: 36 C4 FB    CMPA   <$FB
671C: 61 05       BHI    $6723
671E: 80          CLRA
671F: 3A 26       STA    ,X
6721: 60 05       BRA    $6728
6723: 1E C4 FB    SUBA   <$FB
6726: 3A 26       STA    ,X
6728: 81          CLRB
6729: 12 26       LDA    ,X
672B: 34 25       CMPA   #$25
672D: 61 1C       BHI    $674B
672F: 8A          INCB
6730: 34 1A       CMPA   #$1A
6732: 61 0B       BHI    $673F
6734: 8A          INCB
6735: 34 0F       CMPA   #$0F
6737: 61 06       BHI    $673F
6739: 8A          INCB
673A: 34 04       CMPA   #$04
673C: 61 01       BHI    $673F
673E: 8A          INCB
673F: 12 56       LDA    ,U
6741: 24 7F       ANDA   #$7F
6743: 3A 56       STA    ,U
6745: 0A 54 F8    LEAU   #$-08,U
6748: 8D          DECB
6749: 63 F4       BNE    $673F
674B: 0E 70       PULLS  X,Y,U
674D: 8F          RTS
674E: FF          FCB    $FF
674F: FF          FCB    $FF
6750: FF          FCB    $FF
6751: FF          FCB    $FF
6752: FF          FCB    $FF
6753: FF          FCB    $FF
6754: FF          FCB    $FF
6755: FF          FCB    $FF
6756: FF          FCB    $FF
6757: FF          FCB    $FF
6758: FF          FCB    $FF
6759: FF          FCB    $FF
675A: FF          FCB    $FF
675B: FF          FCB    $FF
675C: FF          FCB    $FF
675D: FF          FCB    $FF
675E: FF          FCB    $FF
675F: FF          FCB    $FF
6760: FF          FCB    $FF
6761: FF          FCB    $FF
6762: FF          FCB    $FF
6763: FF          FCB    $FF
6764: FF          FCB    $FF
6765: FF          FCB    $FF
6766: FF          FCB    $FF
6767: FF          FCB    $FF
6768: FF          FCB    $FF
6769: FF          FCB    $FF
676A: FF          FCB    $FF
676B: FF          FCB    $FF
676C: FF          FCB    $FF
676D: FF          FCB    $FF
676E: FF          FCB    $FF
676F: FF          FCB    $FF
6770: FF          FCB    $FF
6771: FF          FCB    $FF
6772: FF          FCB    $FF
6773: FF          FCB    $FF
6774: FF          FCB    $FF
6775: FF          FCB    $FF
6776: FF          FCB    $FF
6777: FF          FCB    $FF
6778: FF          FCB    $FF
6779: FF          FCB    $FF
677A: FF          FCB    $FF
677B: FF          FCB    $FF
677C: FF          FCB    $FF
677D: FF          FCB    $FF
677E: FF          FCB    $FF
677F: FF          FCB    $FF
6780: FF          FCB    $FF
6781: FF          FCB    $FF
6782: FF          FCB    $FF
6783: FF          FCB    $FF
6784: FF          FCB    $FF
6785: FF          FCB    $FF
6786: FF          FCB    $FF
6787: FF          FCB    $FF
6788: FF          FCB    $FF
6789: FF          FCB    $FF
678A: FF          FCB    $FF
678B: FF          FCB    $FF
678C: FF          FCB    $FF
678D: FF          FCB    $FF
678E: FF          FCB    $FF
678F: FF          FCB    $FF
6790: FF          FCB    $FF
6791: FF          FCB    $FF
6792: FF          FCB    $FF
6793: FF          FCB    $FF
6794: FF          FCB    $FF
6795: FF          FCB    $FF
6796: FF          FCB    $FF
6797: FF          FCB    $FF
6798: FF          FCB    $FF
6799: FF          FCB    $FF
679A: FF          FCB    $FF
679B: FF          FCB    $FF
679C: FF          FCB    $FF
679D: FF          FCB    $FF
679E: FF          FCB    $FF
679F: FF          FCB    $FF
67A0: FF          FCB    $FF
67A1: FF          FCB    $FF
67A2: FF          FCB    $FF
67A3: FF          FCB    $FF
67A4: FF          FCB    $FF
67A5: FF          FCB    $FF
67A6: FF          FCB    $FF
67A7: FF          FCB    $FF
67A8: FF          FCB    $FF
67A9: FF          FCB    $FF
67AA: FF          FCB    $FF
67AB: FF          FCB    $FF
67AC: FF          FCB    $FF
67AD: FF          FCB    $FF
67AE: FF          FCB    $FF
67AF: FF          FCB    $FF
67B0: FF          FCB    $FF
67B1: FF          FCB    $FF
67B2: FF          FCB    $FF
67B3: FF          FCB    $FF
67B4: FF          FCB    $FF
67B5: FF          FCB    $FF
67B6: FF          FCB    $FF
67B7: FF          FCB    $FF
67B8: FF          FCB    $FF
67B9: FF          FCB    $FF
67BA: FF          FCB    $FF
67BB: FF          FCB    $FF
67BC: FF          FCB    $FF
67BD: FF          FCB    $FF
67BE: FF          FCB    $FF
67BF: FF          FCB    $FF
67C0: FF          FCB    $FF
67C1: FF          FCB    $FF
67C2: FF          FCB    $FF
67C3: FF          FCB    $FF
67C4: FF          FCB    $FF
67C5: FF          FCB    $FF
67C6: FF          FCB    $FF
67C7: FF          FCB    $FF
67C8: FF          FCB    $FF
67C9: FF          FCB    $FF
67CA: FF          FCB    $FF
67CB: FF          FCB    $FF
67CC: FF          FCB    $FF
67CD: FF          FCB    $FF
67CE: FF          FCB    $FF
67CF: FF          FCB    $FF
67D0: FF          FCB    $FF
67D1: FF          FCB    $FF
67D2: FF          FCB    $FF
67D3: FF          FCB    $FF
67D4: FF          FCB    $FF
67D5: FF          FCB    $FF
67D6: FF          FCB    $FF
67D7: FF          FCB    $FF
67D8: FF          FCB    $FF
67D9: FF          FCB    $FF
67DA: FF          FCB    $FF
67DB: FF          FCB    $FF
67DC: FF          FCB    $FF
67DD: FF          FCB    $FF
67DE: FF          FCB    $FF
67DF: FF          FCB    $FF
67E0: FF          FCB    $FF
67E1: FF          FCB    $FF
67E2: FF          FCB    $FF
67E3: FF          FCB    $FF
67E4: FF          FCB    $FF
67E5: FF          FCB    $FF
67E6: FF          FCB    $FF
67E7: FF          FCB    $FF
67E8: FF          FCB    $FF
67E9: FF          FCB    $FF
67EA: FF          FCB    $FF
67EB: FF          FCB    $FF
67EC: FF          FCB    $FF
67ED: FF          FCB    $FF
67EE: FF          FCB    $FF
67EF: FF          FCB    $FF
67F0: FF          FCB    $FF
67F1: FF          FCB    $FF
67F2: FF          FCB    $FF
67F3: FF          FCB    $FF
67F4: FF          FCB    $FF
67F5: FF          FCB    $FF
67F6: FF          FCB    $FF
67F7: FF          FCB    $FF
67F8: FF          FCB    $FF
67F9: FF          FCB    $FF
67FA: FF          FCB    $FF
67FB: FF          FCB    $FF
67FC: FF          FCB    $FF
67FD: FF          FCB    $FF
67FE: FF          FCB    $FF
67FF: FF          FCB    $FF
6800: FF          FCB    $FF
6801: FF          FCB    $FF
6802: FF          FCB    $FF
6803: FF          FCB    $FF
6804: FF          FCB    $FF
6805: FF          FCB    $FF
6806: FF          FCB    $FF
6807: FF          FCB    $FF
6808: FF          FCB    $FF
6809: FF          FCB    $FF
680A: FF          FCB    $FF
680B: FF          FCB    $FF
680C: FF          FCB    $FF
680D: FF          FCB    $FF
680E: FF          FCB    $FF
680F: FF          FCB    $FF
6810: FF          FCB    $FF
6811: FF          FCB    $FF
6812: FF          FCB    $FF
6813: FF          FCB    $FF
6814: FF          FCB    $FF
6815: FF          FCB    $FF
6816: FF          FCB    $FF
6817: FF          FCB    $FF
6818: FF          FCB    $FF
6819: FF          FCB    $FF
681A: FF          FCB    $FF
681B: FF          FCB    $FF
681C: FF          FCB    $FF
681D: FF          FCB    $FF
681E: FF          FCB    $FF
681F: FF          FCB    $FF
6820: FF          FCB    $FF
6821: FF          FCB    $FF
6822: FF          FCB    $FF
6823: FF          FCB    $FF
6824: FF          FCB    $FF
6825: FF          FCB    $FF
6826: FF          FCB    $FF
6827: FF          FCB    $FF
6828: FF          FCB    $FF
6829: FF          FCB    $FF
682A: FF          FCB    $FF
682B: FF          FCB    $FF
682C: FF          FCB    $FF
682D: FF          FCB    $FF
682E: FF          FCB    $FF
682F: FF          FCB    $FF
6830: FF          FCB    $FF
6831: FF          FCB    $FF
6832: FF          FCB    $FF
6833: FF          FCB    $FF
6834: FF          FCB    $FF
6835: FF          FCB    $FF
6836: FF          FCB    $FF
6837: FF          FCB    $FF
6838: FF          FCB    $FF
6839: FF          FCB    $FF
683A: FF          FCB    $FF
683B: FF          FCB    $FF
683C: FF          FCB    $FF
683D: FF          FCB    $FF
683E: FF          FCB    $FF
683F: FF          FCB    $FF
6840: FF          FCB    $FF
6841: FF          FCB    $FF
6842: FF          FCB    $FF
6843: FF          FCB    $FF
6844: FF          FCB    $FF
6845: FF          FCB    $FF
6846: FF          FCB    $FF
6847: FF          FCB    $FF
6848: FF          FCB    $FF
6849: FF          FCB    $FF
684A: FF          FCB    $FF
684B: FF          FCB    $FF
684C: FF          FCB    $FF
684D: FF          FCB    $FF
684E: FF          FCB    $FF
684F: FF          FCB    $FF
6850: FF          FCB    $FF
6851: FF          FCB    $FF
6852: FF          FCB    $FF
6853: FF          FCB    $FF
6854: FF          FCB    $FF
6855: FF          FCB    $FF
6856: FF          FCB    $FF
6857: FF          FCB    $FF
6858: FF          FCB    $FF
6859: FF          FCB    $FF
685A: FF          FCB    $FF
685B: FF          FCB    $FF
685C: FF          FCB    $FF
685D: FF          FCB    $FF
685E: FF          FCB    $FF
685F: FF          FCB    $FF
6860: FF          FCB    $FF
6861: FF          FCB    $FF
6862: FF          FCB    $FF
6863: FF          FCB    $FF
6864: FF          FCB    $FF
6865: FF          FCB    $FF
6866: FF          FCB    $FF
6867: FF          FCB    $FF
6868: FF          FCB    $FF
6869: FF          FCB    $FF
686A: FF          FCB    $FF
686B: FF          FCB    $FF
686C: FF          FCB    $FF
686D: FF          FCB    $FF
686E: FF          FCB    $FF
686F: FF          FCB    $FF
6870: FF          FCB    $FF
6871: FF          FCB    $FF
6872: FF          FCB    $FF
6873: FF          FCB    $FF
6874: FF          FCB    $FF
6875: FF          FCB    $FF
6876: FF          FCB    $FF
6877: FF          FCB    $FF
6878: FF          FCB    $FF
6879: FF          FCB    $FF
687A: FF          FCB    $FF
687B: FF          FCB    $FF
687C: FF          FCB    $FF
687D: FF          FCB    $FF
687E: FF          FCB    $FF
687F: FF          FCB    $FF
6880: FF          FCB    $FF
6881: FF          FCB    $FF
6882: FF          FCB    $FF
6883: FF          FCB    $FF
6884: FF          FCB    $FF
6885: FF          FCB    $FF
6886: FF          FCB    $FF
6887: FF          FCB    $FF
6888: FF          FCB    $FF
6889: FF          FCB    $FF
688A: FF          FCB    $FF
688B: FF          FCB    $FF
688C: FF          FCB    $FF
688D: FF          FCB    $FF
688E: FF          FCB    $FF
688F: FF          FCB    $FF
6890: FF          FCB    $FF
6891: FF          FCB    $FF
6892: FF          FCB    $FF
6893: FF          FCB    $FF
6894: FF          FCB    $FF
6895: FF          FCB    $FF
6896: FF          FCB    $FF
6897: FF          FCB    $FF
6898: FF          FCB    $FF
6899: FF          FCB    $FF
689A: FF          FCB    $FF
689B: FF          FCB    $FF
689C: FF          FCB    $FF
689D: FF          FCB    $FF
689E: FF          FCB    $FF
689F: FF          FCB    $FF
68A0: FF          FCB    $FF
68A1: FF          FCB    $FF
68A2: FF          FCB    $FF
68A3: FF          FCB    $FF
68A4: FF          FCB    $FF
68A5: FF          FCB    $FF
68A6: FF          FCB    $FF
68A7: FF          FCB    $FF
68A8: FF          FCB    $FF
68A9: FF          FCB    $FF
68AA: FF          FCB    $FF
68AB: FF          FCB    $FF
68AC: FF          FCB    $FF
68AD: FF          FCB    $FF
68AE: FF          FCB    $FF
68AF: FF          FCB    $FF
68B0: FF          FCB    $FF
68B1: FF          FCB    $FF
68B2: FF          FCB    $FF
68B3: FF          FCB    $FF
68B4: FF          FCB    $FF
68B5: FF          FCB    $FF
68B6: FF          FCB    $FF
68B7: FF          FCB    $FF
68B8: FF          FCB    $FF
68B9: FF          FCB    $FF
68BA: FF          FCB    $FF
68BB: FF          FCB    $FF
68BC: FF          FCB    $FF
68BD: FF          FCB    $FF
68BE: FF          FCB    $FF
68BF: FF          FCB    $FF
68C0: FF          FCB    $FF
68C1: FF          FCB    $FF
68C2: FF          FCB    $FF
68C3: FF          FCB    $FF
68C4: FF          FCB    $FF
68C5: FF          FCB    $FF
68C6: FF          FCB    $FF
68C7: FF          FCB    $FF
68C8: FF          FCB    $FF
68C9: FF          FCB    $FF
68CA: FF          FCB    $FF
68CB: FF          FCB    $FF
68CC: FF          FCB    $FF
68CD: FF          FCB    $FF
68CE: FF          FCB    $FF
68CF: FF          FCB    $FF
68D0: FF          FCB    $FF
68D1: FF          FCB    $FF
68D2: FF          FCB    $FF
68D3: FF          FCB    $FF
68D4: FF          FCB    $FF
68D5: FF          FCB    $FF
68D6: FF          FCB    $FF
68D7: FF          FCB    $FF
68D8: FF          FCB    $FF
68D9: FF          FCB    $FF
68DA: FF          FCB    $FF
68DB: FF          FCB    $FF
68DC: FF          FCB    $FF
68DD: FF          FCB    $FF
68DE: FF          FCB    $FF
68DF: FF          FCB    $FF
68E0: FF          FCB    $FF
68E1: FF          FCB    $FF
68E2: FF          FCB    $FF
68E3: FF          FCB    $FF
68E4: FF          FCB    $FF
68E5: FF          FCB    $FF
68E6: FF          FCB    $FF
68E7: FF          FCB    $FF
68E8: FF          FCB    $FF
68E9: FF          FCB    $FF
68EA: FF          FCB    $FF
68EB: FF          FCB    $FF
68EC: FF          FCB    $FF
68ED: FF          FCB    $FF
68EE: FF          FCB    $FF
68EF: FF          FCB    $FF
68F0: FF          FCB    $FF
68F1: FF          FCB    $FF
68F2: FF          FCB    $FF
68F3: FF          FCB    $FF
68F4: FF          FCB    $FF
68F5: FF          FCB    $FF
68F6: FF          FCB    $FF
68F7: FF          FCB    $FF
68F8: FF          FCB    $FF
68F9: FF          FCB    $FF
68FA: FF          FCB    $FF
68FB: FF          FCB    $FF
68FC: FF          FCB    $FF
68FD: FF          FCB    $FF
68FE: FF          FCB    $FF
68FF: FF          FCB    $FF
6900: FF          FCB    $FF
6901: FF          FCB    $FF
6902: FF          FCB    $FF
6903: FF          FCB    $FF
6904: FF          FCB    $FF
6905: FF          FCB    $FF
6906: FF          FCB    $FF
6907: FF          FCB    $FF
6908: FF          FCB    $FF
6909: FF          FCB    $FF
690A: FF          FCB    $FF
690B: FF          FCB    $FF
690C: FF          FCB    $FF
690D: FF          FCB    $FF
690E: FF          FCB    $FF
690F: FF          FCB    $FF
6910: FF          FCB    $FF
6911: FF          FCB    $FF
6912: FF          FCB    $FF
6913: FF          FCB    $FF
6914: FF          FCB    $FF
6915: FF          FCB    $FF
6916: FF          FCB    $FF
6917: FF          FCB    $FF
6918: FF          FCB    $FF
6919: FF          FCB    $FF
691A: FF          FCB    $FF
691B: FF          FCB    $FF
691C: FF          FCB    $FF
691D: FF          FCB    $FF
691E: FF          FCB    $FF
691F: FF          FCB    $FF
6920: FF          FCB    $FF
6921: FF          FCB    $FF
6922: FF          FCB    $FF
6923: FF          FCB    $FF
6924: FF          FCB    $FF
6925: FF          FCB    $FF
6926: FF          FCB    $FF
6927: FF          FCB    $FF
6928: FF          FCB    $FF
6929: FF          FCB    $FF
692A: FF          FCB    $FF
692B: FF          FCB    $FF
692C: FF          FCB    $FF
692D: FF          FCB    $FF
692E: FF          FCB    $FF
692F: FF          FCB    $FF
6930: FF          FCB    $FF
6931: FF          FCB    $FF
6932: FF          FCB    $FF
6933: FF          FCB    $FF
6934: FF          FCB    $FF
6935: FF          FCB    $FF
6936: FF          FCB    $FF
6937: FF          FCB    $FF
6938: FF          FCB    $FF
6939: FF          FCB    $FF
693A: FF          FCB    $FF
693B: FF          FCB    $FF
693C: FF          FCB    $FF
693D: FF          FCB    $FF
693E: FF          FCB    $FF
693F: FF          FCB    $FF
6940: FF          FCB    $FF
6941: FF          FCB    $FF
6942: FF          FCB    $FF
6943: FF          FCB    $FF
6944: FF          FCB    $FF
6945: FF          FCB    $FF
6946: FF          FCB    $FF
6947: FF          FCB    $FF
6948: FF          FCB    $FF
6949: FF          FCB    $FF
694A: FF          FCB    $FF
694B: FF          FCB    $FF
694C: FF          FCB    $FF
694D: FF          FCB    $FF
694E: FF          FCB    $FF
694F: FF          FCB    $FF
6950: FF          FCB    $FF
6951: FF          FCB    $FF
6952: FF          FCB    $FF
6953: FF          FCB    $FF
6954: FF          FCB    $FF
6955: FF          FCB    $FF
6956: FF          FCB    $FF
6957: FF          FCB    $FF
6958: FF          FCB    $FF
6959: FF          FCB    $FF
695A: FF          FCB    $FF
695B: FF          FCB    $FF
695C: FF          FCB    $FF
695D: FF          FCB    $FF
695E: FF          FCB    $FF
695F: FF          FCB    $FF
6960: FF          FCB    $FF
6961: FF          FCB    $FF
6962: FF          FCB    $FF
6963: FF          FCB    $FF
6964: FF          FCB    $FF
6965: FF          FCB    $FF
6966: FF          FCB    $FF
6967: FF          FCB    $FF
6968: FF          FCB    $FF
6969: FF          FCB    $FF
696A: FF          FCB    $FF
696B: FF          FCB    $FF
696C: FF          FCB    $FF
696D: FF          FCB    $FF
696E: FF          FCB    $FF
696F: FF          FCB    $FF
6970: FF          FCB    $FF
6971: FF          FCB    $FF
6972: FF          FCB    $FF
6973: FF          FCB    $FF
6974: FF          FCB    $FF
6975: FF          FCB    $FF
6976: FF          FCB    $FF
6977: FF          FCB    $FF
6978: FF          FCB    $FF
6979: FF          FCB    $FF
697A: FF          FCB    $FF
697B: FF          FCB    $FF
697C: FF          FCB    $FF
697D: FF          FCB    $FF
697E: FF          FCB    $FF
697F: FF          FCB    $FF
6980: FF          FCB    $FF
6981: FF          FCB    $FF
6982: FF          FCB    $FF
6983: FF          FCB    $FF
6984: FF          FCB    $FF
6985: FF          FCB    $FF
6986: FF          FCB    $FF
6987: FF          FCB    $FF
6988: FF          FCB    $FF
6989: FF          FCB    $FF
698A: FF          FCB    $FF
698B: FF          FCB    $FF
698C: FF          FCB    $FF
698D: FF          FCB    $FF
698E: FF          FCB    $FF
698F: FF          FCB    $FF
6990: FF          FCB    $FF
6991: FF          FCB    $FF
6992: FF          FCB    $FF
6993: FF          FCB    $FF
6994: FF          FCB    $FF
6995: FF          FCB    $FF
6996: FF          FCB    $FF
6997: FF          FCB    $FF
6998: FF          FCB    $FF
6999: FF          FCB    $FF
699A: FF          FCB    $FF
699B: FF          FCB    $FF
699C: FF          FCB    $FF
699D: FF          FCB    $FF
699E: FF          FCB    $FF
699F: FF          FCB    $FF
69A0: FF          FCB    $FF
69A1: FF          FCB    $FF
69A2: FF          FCB    $FF
69A3: FF          FCB    $FF
69A4: FF          FCB    $FF
69A5: FF          FCB    $FF
69A6: FF          FCB    $FF
69A7: FF          FCB    $FF
69A8: FF          FCB    $FF
69A9: FF          FCB    $FF
69AA: FF          FCB    $FF
69AB: FF          FCB    $FF
69AC: FF          FCB    $FF
69AD: FF          FCB    $FF
69AE: FF          FCB    $FF
69AF: FF          FCB    $FF
69B0: FF          FCB    $FF
69B1: FF          FCB    $FF
69B2: FF          FCB    $FF
69B3: FF          FCB    $FF
69B4: FF          FCB    $FF
69B5: FF          FCB    $FF
69B6: FF          FCB    $FF
69B7: FF          FCB    $FF
69B8: FF          FCB    $FF
69B9: FF          FCB    $FF
69BA: FF          FCB    $FF
69BB: FF          FCB    $FF
69BC: FF          FCB    $FF
69BD: FF          FCB    $FF
69BE: FF          FCB    $FF
69BF: FF          FCB    $FF
69C0: FF          FCB    $FF
69C1: FF          FCB    $FF
69C2: FF          FCB    $FF
69C3: FF          FCB    $FF
69C4: FF          FCB    $FF
69C5: FF          FCB    $FF
69C6: FF          FCB    $FF
69C7: FF          FCB    $FF
69C8: FF          FCB    $FF
69C9: FF          FCB    $FF
69CA: FF          FCB    $FF
69CB: FF          FCB    $FF
69CC: FF          FCB    $FF
69CD: FF          FCB    $FF
69CE: FF          FCB    $FF
69CF: FF          FCB    $FF
69D0: FF          FCB    $FF
69D1: FF          FCB    $FF
69D2: FF          FCB    $FF
69D3: FF          FCB    $FF
69D4: FF          FCB    $FF
69D5: FF          FCB    $FF
69D6: FF          FCB    $FF
69D7: FF          FCB    $FF
69D8: FF          FCB    $FF
69D9: FF          FCB    $FF
69DA: FF          FCB    $FF
69DB: FF          FCB    $FF
69DC: FF          FCB    $FF
69DD: FF          FCB    $FF
69DE: FF          FCB    $FF
69DF: FF          FCB    $FF
69E0: FF          FCB    $FF
69E1: FF          FCB    $FF
69E2: FF          FCB    $FF
69E3: FF          FCB    $FF
69E4: FF          FCB    $FF
69E5: FF          FCB    $FF
69E6: FF          FCB    $FF
69E7: FF          FCB    $FF
69E8: FF          FCB    $FF
69E9: FF          FCB    $FF
69EA: FF          FCB    $FF
69EB: FF          FCB    $FF
69EC: FF          FCB    $FF
69ED: FF          FCB    $FF
69EE: FF          FCB    $FF
69EF: FF          FCB    $FF
69F0: FF          FCB    $FF
69F1: FF          FCB    $FF
69F2: FF          FCB    $FF
69F3: FF          FCB    $FF
69F4: FF          FCB    $FF
69F5: FF          FCB    $FF
69F6: FF          FCB    $FF
69F7: FF          FCB    $FF
69F8: FF          FCB    $FF
69F9: FF          FCB    $FF
69FA: FF          FCB    $FF
69FB: FF          FCB    $FF
69FC: FF          FCB    $FF
69FD: FF          FCB    $FF
69FE: FF          FCB    $FF
69FF: FF          FCB    $FF
6A00: FF          FCB    $FF
6A01: FF          FCB    $FF
6A02: FF          FCB    $FF
6A03: FF          FCB    $FF
6A04: FF          FCB    $FF
6A05: FF          FCB    $FF
6A06: FF          FCB    $FF
6A07: FF          FCB    $FF
6A08: FF          FCB    $FF
6A09: FF          FCB    $FF
6A0A: FF          FCB    $FF
6A0B: FF          FCB    $FF
6A0C: FF          FCB    $FF
6A0D: FF          FCB    $FF
6A0E: FF          FCB    $FF
6A0F: FF          FCB    $FF
6A10: FF          FCB    $FF
6A11: FF          FCB    $FF
6A12: FF          FCB    $FF
6A13: FF          FCB    $FF
6A14: FF          FCB    $FF
6A15: FF          FCB    $FF
6A16: FF          FCB    $FF
6A17: FF          FCB    $FF
6A18: FF          FCB    $FF
6A19: FF          FCB    $FF
6A1A: FF          FCB    $FF
6A1B: FF          FCB    $FF
6A1C: FF          FCB    $FF
6A1D: FF          FCB    $FF
6A1E: FF          FCB    $FF
6A1F: FF          FCB    $FF
6A20: FF          FCB    $FF
6A21: FF          FCB    $FF
6A22: FF          FCB    $FF
6A23: FF          FCB    $FF
6A24: FF          FCB    $FF
6A25: FF          FCB    $FF
6A26: FF          FCB    $FF
6A27: FF          FCB    $FF
6A28: FF          FCB    $FF
6A29: FF          FCB    $FF
6A2A: FF          FCB    $FF
6A2B: FF          FCB    $FF
6A2C: FF          FCB    $FF
6A2D: FF          FCB    $FF
6A2E: FF          FCB    $FF
6A2F: FF          FCB    $FF
6A30: FF          FCB    $FF
6A31: FF          FCB    $FF
6A32: FF          FCB    $FF
6A33: FF          FCB    $FF
6A34: FF          FCB    $FF
6A35: FF          FCB    $FF
6A36: FF          FCB    $FF
6A37: FF          FCB    $FF
6A38: FF          FCB    $FF
6A39: FF          FCB    $FF
6A3A: FF          FCB    $FF
6A3B: FF          FCB    $FF
6A3C: FF          FCB    $FF
6A3D: FF          FCB    $FF
6A3E: FF          FCB    $FF
6A3F: FF          FCB    $FF
6A40: FF          FCB    $FF
6A41: FF          FCB    $FF
6A42: FF          FCB    $FF
6A43: FF          FCB    $FF
6A44: FF          FCB    $FF
6A45: FF          FCB    $FF
6A46: FF          FCB    $FF
6A47: FF          FCB    $FF
6A48: FF          FCB    $FF
6A49: FF          FCB    $FF
6A4A: FF          FCB    $FF
6A4B: FF          FCB    $FF
6A4C: FF          FCB    $FF
6A4D: FF          FCB    $FF
6A4E: FF          FCB    $FF
6A4F: FF          FCB    $FF
6A50: FF          FCB    $FF
6A51: FF          FCB    $FF
6A52: FF          FCB    $FF
6A53: FF          FCB    $FF
6A54: FF          FCB    $FF
6A55: FF          FCB    $FF
6A56: FF          FCB    $FF
6A57: FF          FCB    $FF
6A58: FF          FCB    $FF
6A59: FF          FCB    $FF
6A5A: FF          FCB    $FF
6A5B: FF          FCB    $FF
6A5C: FF          FCB    $FF
6A5D: FF          FCB    $FF
6A5E: FF          FCB    $FF
6A5F: FF          FCB    $FF
6A60: FF          FCB    $FF
6A61: FF          FCB    $FF
6A62: FF          FCB    $FF
6A63: FF          FCB    $FF
6A64: FF          FCB    $FF
6A65: FF          FCB    $FF
6A66: FF          FCB    $FF
6A67: FF          FCB    $FF
6A68: FF          FCB    $FF
6A69: FF          FCB    $FF
6A6A: FF          FCB    $FF
6A6B: FF          FCB    $FF
6A6C: FF          FCB    $FF
6A6D: FF          FCB    $FF
6A6E: FF          FCB    $FF
6A6F: FF          FCB    $FF
6A70: FF          FCB    $FF
6A71: FF          FCB    $FF
6A72: FF          FCB    $FF
6A73: FF          FCB    $FF
6A74: FF          FCB    $FF
6A75: FF          FCB    $FF
6A76: FF          FCB    $FF
6A77: FF          FCB    $FF
6A78: FF          FCB    $FF
6A79: FF          FCB    $FF
6A7A: FF          FCB    $FF
6A7B: FF          FCB    $FF
6A7C: FF          FCB    $FF
6A7D: FF          FCB    $FF
6A7E: FF          FCB    $FF
6A7F: FF          FCB    $FF
6A80: FF          FCB    $FF
6A81: FF          FCB    $FF
6A82: FF          FCB    $FF
6A83: FF          FCB    $FF
6A84: FF          FCB    $FF
6A85: FF          FCB    $FF
6A86: FF          FCB    $FF
6A87: FF          FCB    $FF
6A88: FF          FCB    $FF
6A89: FF          FCB    $FF
6A8A: FF          FCB    $FF
6A8B: FF          FCB    $FF
6A8C: FF          FCB    $FF
6A8D: FF          FCB    $FF
6A8E: FF          FCB    $FF
6A8F: FF          FCB    $FF
6A90: FF          FCB    $FF
6A91: FF          FCB    $FF
6A92: FF          FCB    $FF
6A93: FF          FCB    $FF
6A94: FF          FCB    $FF
6A95: FF          FCB    $FF
6A96: FF          FCB    $FF
6A97: FF          FCB    $FF
6A98: FF          FCB    $FF
6A99: FF          FCB    $FF
6A9A: FF          FCB    $FF
6A9B: FF          FCB    $FF
6A9C: FF          FCB    $FF
6A9D: FF          FCB    $FF
6A9E: FF          FCB    $FF
6A9F: FF          FCB    $FF
6AA0: FF          FCB    $FF
6AA1: FF          FCB    $FF
6AA2: FF          FCB    $FF
6AA3: FF          FCB    $FF
6AA4: FF          FCB    $FF
6AA5: FF          FCB    $FF
6AA6: FF          FCB    $FF
6AA7: FF          FCB    $FF
6AA8: FF          FCB    $FF
6AA9: FF          FCB    $FF
6AAA: FF          FCB    $FF
6AAB: FF          FCB    $FF
6AAC: FF          FCB    $FF
6AAD: FF          FCB    $FF
6AAE: FF          FCB    $FF
6AAF: FF          FCB    $FF
6AB0: FF          FCB    $FF
6AB1: FF          FCB    $FF
6AB2: FF          FCB    $FF
6AB3: FF          FCB    $FF
6AB4: FF          FCB    $FF
6AB5: FF          FCB    $FF
6AB6: FF          FCB    $FF
6AB7: FF          FCB    $FF
6AB8: FF          FCB    $FF
6AB9: FF          FCB    $FF
6ABA: FF          FCB    $FF
6ABB: FF          FCB    $FF
6ABC: FF          FCB    $FF
6ABD: FF          FCB    $FF
6ABE: FF          FCB    $FF
6ABF: FF          FCB    $FF
6AC0: FF          FCB    $FF
6AC1: FF          FCB    $FF
6AC2: FF          FCB    $FF
6AC3: FF          FCB    $FF
6AC4: FF          FCB    $FF
6AC5: FF          FCB    $FF
6AC6: FF          FCB    $FF
6AC7: FF          FCB    $FF
6AC8: FF          FCB    $FF
6AC9: FF          FCB    $FF
6ACA: FF          FCB    $FF
6ACB: FF          FCB    $FF
6ACC: FF          FCB    $FF
6ACD: FF          FCB    $FF
6ACE: FF          FCB    $FF
6ACF: FF          FCB    $FF
6AD0: FF          FCB    $FF
6AD1: FF          FCB    $FF
6AD2: FF          FCB    $FF
6AD3: FF          FCB    $FF
6AD4: FF          FCB    $FF
6AD5: FF          FCB    $FF
6AD6: FF          FCB    $FF
6AD7: FF          FCB    $FF
6AD8: FF          FCB    $FF
6AD9: FF          FCB    $FF
6ADA: FF          FCB    $FF
6ADB: FF          FCB    $FF
6ADC: FF          FCB    $FF
6ADD: FF          FCB    $FF
6ADE: FF          FCB    $FF
6ADF: FF          FCB    $FF
6AE0: FF          FCB    $FF
6AE1: FF          FCB    $FF
6AE2: FF          FCB    $FF
6AE3: FF          FCB    $FF
6AE4: FF          FCB    $FF
6AE5: FF          FCB    $FF
6AE6: FF          FCB    $FF
6AE7: FF          FCB    $FF
6AE8: FF          FCB    $FF
6AE9: FF          FCB    $FF
6AEA: FF          FCB    $FF
6AEB: FF          FCB    $FF
6AEC: FF          FCB    $FF
6AED: FF          FCB    $FF
6AEE: FF          FCB    $FF
6AEF: FF          FCB    $FF
6AF0: FF          FCB    $FF
6AF1: FF          FCB    $FF
6AF2: FF          FCB    $FF
6AF3: FF          FCB    $FF
6AF4: FF          FCB    $FF
6AF5: FF          FCB    $FF
6AF6: FF          FCB    $FF
6AF7: FF          FCB    $FF
6AF8: FF          FCB    $FF
6AF9: FF          FCB    $FF
6AFA: FF          FCB    $FF
6AFB: FF          FCB    $FF
6AFC: FF          FCB    $FF
6AFD: FF          FCB    $FF
6AFE: FF          FCB    $FF
6AFF: FF          FCB    $FF
6B00: FF          FCB    $FF
6B01: FF          FCB    $FF
6B02: FF          FCB    $FF
6B03: FF          FCB    $FF
6B04: FF          FCB    $FF
6B05: FF          FCB    $FF
6B06: FF          FCB    $FF
6B07: FF          FCB    $FF
6B08: FF          FCB    $FF
6B09: FF          FCB    $FF
6B0A: FF          FCB    $FF
6B0B: FF          FCB    $FF
6B0C: FF          FCB    $FF
6B0D: FF          FCB    $FF
6B0E: FF          FCB    $FF
6B0F: FF          FCB    $FF
6B10: FF          FCB    $FF
6B11: FF          FCB    $FF
6B12: FF          FCB    $FF
6B13: FF          FCB    $FF
6B14: FF          FCB    $FF
6B15: FF          FCB    $FF
6B16: FF          FCB    $FF
6B17: FF          FCB    $FF
6B18: FF          FCB    $FF
6B19: FF          FCB    $FF
6B1A: FF          FCB    $FF
6B1B: FF          FCB    $FF
6B1C: FF          FCB    $FF
6B1D: FF          FCB    $FF
6B1E: FF          FCB    $FF
6B1F: FF          FCB    $FF
6B20: FF          FCB    $FF
6B21: FF          FCB    $FF
6B22: FF          FCB    $FF
6B23: FF          FCB    $FF
6B24: FF          FCB    $FF
6B25: FF          FCB    $FF
6B26: FF          FCB    $FF
6B27: FF          FCB    $FF
6B28: FF          FCB    $FF
6B29: FF          FCB    $FF
6B2A: FF          FCB    $FF
6B2B: FF          FCB    $FF
6B2C: FF          FCB    $FF
6B2D: FF          FCB    $FF
6B2E: FF          FCB    $FF
6B2F: FF          FCB    $FF
6B30: FF          FCB    $FF
6B31: FF          FCB    $FF
6B32: FF          FCB    $FF
6B33: FF          FCB    $FF
6B34: FF          FCB    $FF
6B35: FF          FCB    $FF
6B36: FF          FCB    $FF
6B37: FF          FCB    $FF
6B38: FF          FCB    $FF
6B39: FF          FCB    $FF
6B3A: FF          FCB    $FF
6B3B: FF          FCB    $FF
6B3C: FF          FCB    $FF
6B3D: FF          FCB    $FF
6B3E: FF          FCB    $FF
6B3F: FF          FCB    $FF
6B40: FF          FCB    $FF
6B41: FF          FCB    $FF
6B42: FF          FCB    $FF
6B43: FF          FCB    $FF
6B44: FF          FCB    $FF
6B45: FF          FCB    $FF
6B46: FF          FCB    $FF
6B47: FF          FCB    $FF
6B48: FF          FCB    $FF
6B49: FF          FCB    $FF
6B4A: FF          FCB    $FF
6B4B: FF          FCB    $FF
6B4C: FF          FCB    $FF
6B4D: FF          FCB    $FF
6B4E: FF          FCB    $FF
6B4F: FF          FCB    $FF
6B50: FF          FCB    $FF
6B51: FF          FCB    $FF
6B52: FF          FCB    $FF
6B53: FF          FCB    $FF
6B54: FF          FCB    $FF
6B55: FF          FCB    $FF
6B56: FF          FCB    $FF
6B57: FF          FCB    $FF
6B58: FF          FCB    $FF
6B59: FF          FCB    $FF
6B5A: FF          FCB    $FF
6B5B: FF          FCB    $FF
6B5C: FF          FCB    $FF
6B5D: FF          FCB    $FF
6B5E: FF          FCB    $FF
6B5F: FF          FCB    $FF
6B60: FF          FCB    $FF
6B61: FF          FCB    $FF
6B62: FF          FCB    $FF
6B63: FF          FCB    $FF
6B64: FF          FCB    $FF
6B65: FF          FCB    $FF
6B66: FF          FCB    $FF
6B67: FF          FCB    $FF
6B68: FF          FCB    $FF
6B69: FF          FCB    $FF
6B6A: FF          FCB    $FF
6B6B: FF          FCB    $FF
6B6C: FF          FCB    $FF
6B6D: FF          FCB    $FF
6B6E: FF          FCB    $FF
6B6F: FF          FCB    $FF
6B70: FF          FCB    $FF
6B71: FF          FCB    $FF
6B72: FF          FCB    $FF
6B73: FF          FCB    $FF
6B74: FF          FCB    $FF
6B75: FF          FCB    $FF
6B76: FF          FCB    $FF
6B77: FF          FCB    $FF
6B78: FF          FCB    $FF
6B79: FF          FCB    $FF
6B7A: FF          FCB    $FF
6B7B: FF          FCB    $FF
6B7C: FF          FCB    $FF
6B7D: FF          FCB    $FF
6B7E: FF          FCB    $FF
6B7F: FF          FCB    $FF
6B80: FF          FCB    $FF
6B81: FF          FCB    $FF
6B82: FF          FCB    $FF
6B83: FF          FCB    $FF
6B84: FF          FCB    $FF
6B85: FF          FCB    $FF
6B86: FF          FCB    $FF
6B87: FF          FCB    $FF
6B88: FF          FCB    $FF
6B89: FF          FCB    $FF
6B8A: FF          FCB    $FF
6B8B: FF          FCB    $FF
6B8C: FF          FCB    $FF
6B8D: FF          FCB    $FF
6B8E: FF          FCB    $FF
6B8F: FF          FCB    $FF
6B90: FF          FCB    $FF
6B91: FF          FCB    $FF
6B92: FF          FCB    $FF
6B93: FF          FCB    $FF
6B94: FF          FCB    $FF
6B95: FF          FCB    $FF
6B96: FF          FCB    $FF
6B97: FF          FCB    $FF
6B98: FF          FCB    $FF
6B99: FF          FCB    $FF
6B9A: FF          FCB    $FF
6B9B: FF          FCB    $FF
6B9C: FF          FCB    $FF
6B9D: FF          FCB    $FF
6B9E: FF          FCB    $FF
6B9F: FF          FCB    $FF
6BA0: FF          FCB    $FF
6BA1: FF          FCB    $FF
6BA2: FF          FCB    $FF
6BA3: FF          FCB    $FF
6BA4: FF          FCB    $FF
6BA5: FF          FCB    $FF
6BA6: FF          FCB    $FF
6BA7: FF          FCB    $FF
6BA8: FF          FCB    $FF
6BA9: FF          FCB    $FF
6BAA: FF          FCB    $FF
6BAB: FF          FCB    $FF
6BAC: FF          FCB    $FF
6BAD: FF          FCB    $FF
6BAE: FF          FCB    $FF
6BAF: FF          FCB    $FF
6BB0: FF          FCB    $FF
6BB1: FF          FCB    $FF
6BB2: FF          FCB    $FF
6BB3: FF          FCB    $FF
6BB4: FF          FCB    $FF
6BB5: FF          FCB    $FF
6BB6: FF          FCB    $FF
6BB7: FF          FCB    $FF
6BB8: FF          FCB    $FF
6BB9: FF          FCB    $FF
6BBA: FF          FCB    $FF
6BBB: FF          FCB    $FF
6BBC: FF          FCB    $FF
6BBD: FF          FCB    $FF
6BBE: FF          FCB    $FF
6BBF: FF          FCB    $FF
6BC0: FF          FCB    $FF
6BC1: FF          FCB    $FF
6BC2: FF          FCB    $FF
6BC3: FF          FCB    $FF
6BC4: FF          FCB    $FF
6BC5: FF          FCB    $FF
6BC6: FF          FCB    $FF
6BC7: FF          FCB    $FF
6BC8: FF          FCB    $FF
6BC9: FF          FCB    $FF
6BCA: FF          FCB    $FF
6BCB: FF          FCB    $FF
6BCC: FF          FCB    $FF
6BCD: FF          FCB    $FF
6BCE: FF          FCB    $FF
6BCF: FF          FCB    $FF
6BD0: FF          FCB    $FF
6BD1: FF          FCB    $FF
6BD2: FF          FCB    $FF
6BD3: FF          FCB    $FF
6BD4: FF          FCB    $FF
6BD5: FF          FCB    $FF
6BD6: FF          FCB    $FF
6BD7: FF          FCB    $FF
6BD8: FF          FCB    $FF
6BD9: FF          FCB    $FF
6BDA: FF          FCB    $FF
6BDB: FF          FCB    $FF
6BDC: FF          FCB    $FF
6BDD: FF          FCB    $FF
6BDE: FF          FCB    $FF
6BDF: FF          FCB    $FF
6BE0: FF          FCB    $FF
6BE1: FF          FCB    $FF
6BE2: FF          FCB    $FF
6BE3: FF          FCB    $FF
6BE4: FF          FCB    $FF
6BE5: FF          FCB    $FF
6BE6: FF          FCB    $FF
6BE7: FF          FCB    $FF
6BE8: FF          FCB    $FF
6BE9: FF          FCB    $FF
6BEA: FF          FCB    $FF
6BEB: FF          FCB    $FF
6BEC: FF          FCB    $FF
6BED: FF          FCB    $FF
6BEE: FF          FCB    $FF
6BEF: FF          FCB    $FF
6BF0: FF          FCB    $FF
6BF1: FF          FCB    $FF
6BF2: FF          FCB    $FF
6BF3: FF          FCB    $FF
6BF4: FF          FCB    $FF
6BF5: FF          FCB    $FF
6BF6: FF          FCB    $FF
6BF7: FF          FCB    $FF
6BF8: FF          FCB    $FF
6BF9: FF          FCB    $FF
6BFA: FF          FCB    $FF
6BFB: FF          FCB    $FF
6BFC: FF          FCB    $FF
6BFD: FF          FCB    $FF
6BFE: FF          FCB    $FF
6BFF: FF          FCB    $FF
6C00: FF          FCB    $FF
6C01: FF          FCB    $FF
6C02: FF          FCB    $FF
6C03: FF          FCB    $FF
6C04: FF          FCB    $FF
6C05: FF          FCB    $FF
6C06: FF          FCB    $FF
6C07: FF          FCB    $FF
6C08: FF          FCB    $FF
6C09: FF          FCB    $FF
6C0A: FF          FCB    $FF
6C0B: FF          FCB    $FF
6C0C: FF          FCB    $FF
6C0D: FF          FCB    $FF
6C0E: FF          FCB    $FF
6C0F: FF          FCB    $FF
6C10: FF          FCB    $FF
6C11: FF          FCB    $FF
6C12: FF          FCB    $FF
6C13: FF          FCB    $FF
6C14: FF          FCB    $FF
6C15: FF          FCB    $FF
6C16: FF          FCB    $FF
6C17: FF          FCB    $FF
6C18: FF          FCB    $FF
6C19: FF          FCB    $FF
6C1A: FF          FCB    $FF
6C1B: FF          FCB    $FF
6C1C: FF          FCB    $FF
6C1D: FF          FCB    $FF
6C1E: FF          FCB    $FF
6C1F: FF          FCB    $FF
6C20: FF          FCB    $FF
6C21: FF          FCB    $FF
6C22: FF          FCB    $FF
6C23: FF          FCB    $FF
6C24: FF          FCB    $FF
6C25: FF          FCB    $FF
6C26: FF          FCB    $FF
6C27: FF          FCB    $FF
6C28: FF          FCB    $FF
6C29: FF          FCB    $FF
6C2A: FF          FCB    $FF
6C2B: FF          FCB    $FF
6C2C: FF          FCB    $FF
6C2D: FF          FCB    $FF
6C2E: FF          FCB    $FF
6C2F: FF          FCB    $FF
6C30: FF          FCB    $FF
6C31: FF          FCB    $FF
6C32: FF          FCB    $FF
6C33: FF          FCB    $FF
6C34: FF          FCB    $FF
6C35: FF          FCB    $FF
6C36: FF          FCB    $FF
6C37: FF          FCB    $FF
6C38: FF          FCB    $FF
6C39: FF          FCB    $FF
6C3A: FF          FCB    $FF
6C3B: FF          FCB    $FF
6C3C: FF          FCB    $FF
6C3D: FF          FCB    $FF
6C3E: FF          FCB    $FF
6C3F: FF          FCB    $FF
6C40: FF          FCB    $FF
6C41: FF          FCB    $FF
6C42: FF          FCB    $FF
6C43: FF          FCB    $FF
6C44: FF          FCB    $FF
6C45: FF          FCB    $FF
6C46: FF          FCB    $FF
6C47: FF          FCB    $FF
6C48: FF          FCB    $FF
6C49: FF          FCB    $FF
6C4A: FF          FCB    $FF
6C4B: FF          FCB    $FF
6C4C: FF          FCB    $FF
6C4D: FF          FCB    $FF
6C4E: FF          FCB    $FF
6C4F: FF          FCB    $FF
6C50: FF          FCB    $FF
6C51: FF          FCB    $FF
6C52: FF          FCB    $FF
6C53: FF          FCB    $FF
6C54: FF          FCB    $FF
6C55: FF          FCB    $FF
6C56: FF          FCB    $FF
6C57: FF          FCB    $FF
6C58: FF          FCB    $FF
6C59: FF          FCB    $FF
6C5A: FF          FCB    $FF
6C5B: FF          FCB    $FF
6C5C: FF          FCB    $FF
6C5D: FF          FCB    $FF
6C5E: FF          FCB    $FF
6C5F: FF          FCB    $FF
6C60: FF          FCB    $FF
6C61: FF          FCB    $FF
6C62: FF          FCB    $FF
6C63: FF          FCB    $FF
6C64: FF          FCB    $FF
6C65: FF          FCB    $FF
6C66: FF          FCB    $FF
6C67: FF          FCB    $FF
6C68: FF          FCB    $FF
6C69: FF          FCB    $FF
6C6A: FF          FCB    $FF
6C6B: FF          FCB    $FF
6C6C: FF          FCB    $FF
6C6D: FF          FCB    $FF
6C6E: FF          FCB    $FF
6C6F: FF          FCB    $FF
6C70: FF          FCB    $FF
6C71: FF          FCB    $FF
6C72: FF          FCB    $FF
6C73: FF          FCB    $FF
6C74: FF          FCB    $FF
6C75: FF          FCB    $FF
6C76: FF          FCB    $FF
6C77: FF          FCB    $FF
6C78: FF          FCB    $FF
6C79: FF          FCB    $FF
6C7A: FF          FCB    $FF
6C7B: FF          FCB    $FF
6C7C: FF          FCB    $FF
6C7D: FF          FCB    $FF
6C7E: FF          FCB    $FF
6C7F: FF          FCB    $FF
6C80: FF          FCB    $FF
6C81: FF          FCB    $FF
6C82: FF          FCB    $FF
6C83: FF          FCB    $FF
6C84: FF          FCB    $FF
6C85: FF          FCB    $FF
6C86: FF          FCB    $FF
6C87: FF          FCB    $FF
6C88: FF          FCB    $FF
6C89: FF          FCB    $FF
6C8A: FF          FCB    $FF
6C8B: FF          FCB    $FF
6C8C: FF          FCB    $FF
6C8D: FF          FCB    $FF
6C8E: FF          FCB    $FF
6C8F: FF          FCB    $FF
6C90: FF          FCB    $FF
6C91: FF          FCB    $FF
6C92: FF          FCB    $FF
6C93: FF          FCB    $FF
6C94: FF          FCB    $FF
6C95: FF          FCB    $FF
6C96: FF          FCB    $FF
6C97: FF          FCB    $FF
6C98: FF          FCB    $FF
6C99: FF          FCB    $FF
6C9A: FF          FCB    $FF
6C9B: FF          FCB    $FF
6C9C: FF          FCB    $FF
6C9D: FF          FCB    $FF
6C9E: FF          FCB    $FF
6C9F: FF          FCB    $FF
6CA0: FF          FCB    $FF
6CA1: FF          FCB    $FF
6CA2: FF          FCB    $FF
6CA3: FF          FCB    $FF
6CA4: FF          FCB    $FF
6CA5: FF          FCB    $FF
6CA6: FF          FCB    $FF
6CA7: FF          FCB    $FF
6CA8: FF          FCB    $FF
6CA9: FF          FCB    $FF
6CAA: FF          FCB    $FF
6CAB: FF          FCB    $FF
6CAC: FF          FCB    $FF
6CAD: FF          FCB    $FF
6CAE: FF          FCB    $FF
6CAF: FF          FCB    $FF
6CB0: FF          FCB    $FF
6CB1: FF          FCB    $FF
6CB2: FF          FCB    $FF
6CB3: FF          FCB    $FF
6CB4: FF          FCB    $FF
6CB5: FF          FCB    $FF
6CB6: FF          FCB    $FF
6CB7: FF          FCB    $FF
6CB8: FF          FCB    $FF
6CB9: FF          FCB    $FF
6CBA: FF          FCB    $FF
6CBB: FF          FCB    $FF
6CBC: FF          FCB    $FF
6CBD: FF          FCB    $FF
6CBE: FF          FCB    $FF
6CBF: FF          FCB    $FF
6CC0: FF          FCB    $FF
6CC1: FF          FCB    $FF
6CC2: FF          FCB    $FF
6CC3: FF          FCB    $FF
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
7429: FF          FCB    $FF
742A: FF          FCB    $FF
742B: FF          FCB    $FF
742C: FF          FCB    $FF
742D: FF          FCB    $FF
742E: FF          FCB    $FF
742F: FF          FCB    $FF
7430: FF          FCB    $FF
7431: FF          FCB    $FF
7432: FF          FCB    $FF
7433: FF          FCB    $FF
7434: FF          FCB    $FF
7435: FF          FCB    $FF
7436: FF          FCB    $FF
7437: FF          FCB    $FF
7438: FF          FCB    $FF
7439: FF          FCB    $FF
743A: FF          FCB    $FF
743B: FF          FCB    $FF
743C: FF          FCB    $FF
743D: FF          FCB    $FF
743E: FF          FCB    $FF
743F: FF          FCB    $FF
7440: FF          FCB    $FF
7441: FF          FCB    $FF
7442: FF          FCB    $FF
7443: FF          FCB    $FF
7444: FF          FCB    $FF
7445: FF          FCB    $FF
7446: FF          FCB    $FF
7447: FF          FCB    $FF
7448: FF          FCB    $FF
7449: FF          FCB    $FF
744A: FF          FCB    $FF
744B: FF          FCB    $FF
744C: FF          FCB    $FF
744D: FF          FCB    $FF
744E: FF          FCB    $FF
744F: FF          FCB    $FF
7450: FF          FCB    $FF
7451: FF          FCB    $FF
7452: FF          FCB    $FF
7453: FF          FCB    $FF
7454: FF          FCB    $FF
7455: FF          FCB    $FF
7456: FF          FCB    $FF
7457: FF          FCB    $FF
7458: FF          FCB    $FF
7459: FF          FCB    $FF
745A: FF          FCB    $FF
745B: FF          FCB    $FF
745C: FF          FCB    $FF
745D: FF          FCB    $FF
745E: FF          FCB    $FF
745F: FF          FCB    $FF
7460: FF          FCB    $FF
7461: FF          FCB    $FF
7462: FF          FCB    $FF
7463: FF          FCB    $FF
7464: FF          FCB    $FF
7465: FF          FCB    $FF
7466: FF          FCB    $FF
7467: FF          FCB    $FF
7468: FF          FCB    $FF
7469: FF          FCB    $FF
746A: FF          FCB    $FF
746B: FF          FCB    $FF
746C: FF          FCB    $FF
746D: FF          FCB    $FF
746E: FF          FCB    $FF
746F: FF          FCB    $FF
7470: FF          FCB    $FF
7471: FF          FCB    $FF
7472: FF          FCB    $FF
7473: FF          FCB    $FF
7474: FF          FCB    $FF
7475: FF          FCB    $FF
7476: FF          FCB    $FF
7477: FF          FCB    $FF
7478: FF          FCB    $FF
7479: FF          FCB    $FF
747A: FF          FCB    $FF
747B: FF          FCB    $FF
747C: FF          FCB    $FF
747D: FF          FCB    $FF
747E: FF          FCB    $FF
747F: FF          FCB    $FF
7480: FF          FCB    $FF
7481: FF          FCB    $FF
7482: FF          FCB    $FF
7483: FF          FCB    $FF
7484: FF          FCB    $FF
7485: FF          FCB    $FF
7486: FF          FCB    $FF
7487: FF          FCB    $FF
7488: FF          FCB    $FF
7489: FF          FCB    $FF
748A: FF          FCB    $FF
748B: FF          FCB    $FF
748C: FF          FCB    $FF
748D: FF          FCB    $FF
748E: FF          FCB    $FF
748F: FF          FCB    $FF
7490: FF          FCB    $FF
7491: FF          FCB    $FF
7492: FF          FCB    $FF
7493: FF          FCB    $FF
7494: FF          FCB    $FF
7495: FF          FCB    $FF
7496: FF          FCB    $FF
7497: FF          FCB    $FF
7498: FF          FCB    $FF
7499: FF          FCB    $FF
749A: FF          FCB    $FF
749B: FF          FCB    $FF
749C: FF          FCB    $FF
749D: FF          FCB    $FF
749E: FF          FCB    $FF
749F: FF          FCB    $FF
74A0: FF          FCB    $FF
74A1: FF          FCB    $FF
74A2: FF          FCB    $FF
74A3: FF          FCB    $FF
74A4: FF          FCB    $FF
74A5: FF          FCB    $FF
74A6: FF          FCB    $FF
74A7: FF          FCB    $FF
74A8: FF          FCB    $FF
74A9: FF          FCB    $FF
74AA: FF          FCB    $FF
74AB: FF          FCB    $FF
74AC: FF          FCB    $FF
74AD: FF          FCB    $FF
74AE: FF          FCB    $FF
74AF: FF          FCB    $FF
74B0: FF          FCB    $FF
74B1: FF          FCB    $FF
74B2: FF          FCB    $FF
74B3: FF          FCB    $FF
74B4: FF          FCB    $FF
74B5: FF          FCB    $FF
74B6: FF          FCB    $FF
74B7: FF          FCB    $FF
74B8: FF          FCB    $FF
74B9: FF          FCB    $FF
74BA: FF          FCB    $FF
74BB: FF          FCB    $FF
74BC: FF          FCB    $FF
74BD: FF          FCB    $FF
74BE: FF          FCB    $FF
74BF: FF          FCB    $FF
74C0: FF          FCB    $FF
74C1: FF          FCB    $FF
74C2: FF          FCB    $FF
74C3: FF          FCB    $FF
74C4: FF          FCB    $FF
74C5: FF          FCB    $FF
74C6: FF          FCB    $FF
74C7: FF          FCB    $FF
74C8: FF          FCB    $FF
74C9: FF          FCB    $FF
74CA: FF          FCB    $FF
74CB: FF          FCB    $FF
74CC: FF          FCB    $FF
74CD: FF          FCB    $FF
74CE: FF          FCB    $FF
74CF: FF          FCB    $FF
74D0: FF          FCB    $FF
74D1: FF          FCB    $FF
74D2: FF          FCB    $FF
74D3: FF          FCB    $FF
74D4: FF          FCB    $FF
74D5: FF          FCB    $FF
74D6: FF          FCB    $FF
74D7: FF          FCB    $FF
74D8: FF          FCB    $FF
74D9: FF          FCB    $FF
74DA: FF          FCB    $FF
74DB: FF          FCB    $FF
74DC: FF          FCB    $FF
74DD: FF          FCB    $FF
74DE: FF          FCB    $FF
74DF: FF          FCB    $FF
74E0: FF          FCB    $FF
74E1: FF          FCB    $FF
74E2: FF          FCB    $FF
74E3: FF          FCB    $FF
74E4: FF          FCB    $FF
74E5: FF          FCB    $FF
74E6: FF          FCB    $FF
74E7: FF          FCB    $FF
74E8: FF          FCB    $FF
74E9: FF          FCB    $FF
74EA: FF          FCB    $FF
74EB: FF          FCB    $FF
74EC: FF          FCB    $FF
74ED: FF          FCB    $FF
74EE: FF          FCB    $FF
74EF: FF          FCB    $FF
74F0: FF          FCB    $FF
74F1: FF          FCB    $FF
74F2: FF          FCB    $FF
74F3: FF          FCB    $FF
74F4: FF          FCB    $FF
74F5: FF          FCB    $FF
74F6: FF          FCB    $FF
74F7: FF          FCB    $FF
74F8: FF          FCB    $FF
74F9: FF          FCB    $FF
74FA: FF          FCB    $FF
74FB: FF          FCB    $FF
74FC: FF          FCB    $FF
74FD: FF          FCB    $FF
74FE: FF          FCB    $FF
74FF: FF          FCB    $FF
7500: FF          FCB    $FF
7501: FF          FCB    $FF
7502: FF          FCB    $FF
7503: FF          FCB    $FF
7504: FF          FCB    $FF
7505: FF          FCB    $FF
7506: FF          FCB    $FF
7507: FF          FCB    $FF
7508: FF          FCB    $FF
7509: FF          FCB    $FF
750A: FF          FCB    $FF
750B: FF          FCB    $FF
750C: FF          FCB    $FF
750D: FF          FCB    $FF
750E: FF          FCB    $FF
750F: FF          FCB    $FF
7510: FF          FCB    $FF
7511: FF          FCB    $FF
7512: FF          FCB    $FF
7513: FF          FCB    $FF
7514: FF          FCB    $FF
7515: FF          FCB    $FF
7516: FF          FCB    $FF
7517: FF          FCB    $FF
7518: FF          FCB    $FF
7519: FF          FCB    $FF
751A: FF          FCB    $FF
751B: FF          FCB    $FF
751C: FF          FCB    $FF
751D: FF          FCB    $FF
751E: FF          FCB    $FF
751F: FF          FCB    $FF
7520: FF          FCB    $FF
7521: FF          FCB    $FF
7522: FF          FCB    $FF
7523: FF          FCB    $FF
7524: FF          FCB    $FF
7525: FF          FCB    $FF
7526: FF          FCB    $FF
7527: FF          FCB    $FF
7528: FF          FCB    $FF
7529: FF          FCB    $FF
752A: FF          FCB    $FF
752B: FF          FCB    $FF
752C: FF          FCB    $FF
752D: FF          FCB    $FF
752E: FF          FCB    $FF
752F: FF          FCB    $FF
7530: FF          FCB    $FF
7531: FF          FCB    $FF
7532: FF          FCB    $FF
7533: FF          FCB    $FF
7534: FF          FCB    $FF
7535: FF          FCB    $FF
7536: FF          FCB    $FF
7537: FF          FCB    $FF
7538: FF          FCB    $FF
7539: FF          FCB    $FF
753A: FF          FCB    $FF
753B: FF          FCB    $FF
753C: FF          FCB    $FF
753D: FF          FCB    $FF
753E: FF          FCB    $FF
753F: FF          FCB    $FF
7540: FF          FCB    $FF
7541: FF          FCB    $FF
7542: FF          FCB    $FF
7543: FF          FCB    $FF
7544: FF          FCB    $FF
7545: FF          FCB    $FF
7546: FF          FCB    $FF
7547: FF          FCB    $FF
7548: FF          FCB    $FF
7549: FF          FCB    $FF
754A: FF          FCB    $FF
754B: FF          FCB    $FF
754C: FF          FCB    $FF
754D: FF          FCB    $FF
754E: FF          FCB    $FF
754F: FF          FCB    $FF
7550: FF          FCB    $FF
7551: FF          FCB    $FF
7552: FF          FCB    $FF
7553: FF          FCB    $FF
7554: FF          FCB    $FF
7555: FF          FCB    $FF
7556: FF          FCB    $FF
7557: FF          FCB    $FF
7558: FF          FCB    $FF
7559: FF          FCB    $FF
755A: FF          FCB    $FF
755B: FF          FCB    $FF
755C: FF          FCB    $FF
755D: FF          FCB    $FF
755E: FF          FCB    $FF
755F: FF          FCB    $FF
7560: FF          FCB    $FF
7561: FF          FCB    $FF
7562: FF          FCB    $FF
7563: FF          FCB    $FF
7564: FF          FCB    $FF
7565: FF          FCB    $FF
7566: FF          FCB    $FF
7567: FF          FCB    $FF
7568: FF          FCB    $FF
7569: FF          FCB    $FF
756A: FF          FCB    $FF
756B: FF          FCB    $FF
756C: FF          FCB    $FF
756D: FF          FCB    $FF
756E: FF          FCB    $FF
756F: FF          FCB    $FF
7570: FF          FCB    $FF
7571: FF          FCB    $FF
7572: FF          FCB    $FF
7573: FF          FCB    $FF
7574: FF          FCB    $FF
7575: FF          FCB    $FF
7576: FF          FCB    $FF
7577: FF          FCB    $FF
7578: FF          FCB    $FF
7579: FF          FCB    $FF
757A: FF          FCB    $FF
757B: FF          FCB    $FF
757C: FF          FCB    $FF
757D: FF          FCB    $FF
757E: FF          FCB    $FF
757F: FF          FCB    $FF
7580: FF          FCB    $FF
7581: FF          FCB    $FF
7582: FF          FCB    $FF
7583: FF          FCB    $FF
7584: FF          FCB    $FF
7585: FF          FCB    $FF
7586: FF          FCB    $FF
7587: FF          FCB    $FF
7588: FF          FCB    $FF
7589: FF          FCB    $FF
758A: FF          FCB    $FF
758B: FF          FCB    $FF
758C: FF          FCB    $FF
758D: FF          FCB    $FF
758E: FF          FCB    $FF
758F: FF          FCB    $FF
7590: FF          FCB    $FF
7591: FF          FCB    $FF
7592: FF          FCB    $FF
7593: FF          FCB    $FF
7594: FF          FCB    $FF
7595: FF          FCB    $FF
7596: FF          FCB    $FF
7597: FF          FCB    $FF
7598: FF          FCB    $FF
7599: FF          FCB    $FF
759A: FF          FCB    $FF
759B: FF          FCB    $FF
759C: FF          FCB    $FF
759D: FF          FCB    $FF
759E: FF          FCB    $FF
759F: FF          FCB    $FF
75A0: FF          FCB    $FF
75A1: FF          FCB    $FF
75A2: FF          FCB    $FF
75A3: FF          FCB    $FF
75A4: FF          FCB    $FF
75A5: FF          FCB    $FF
75A6: FF          FCB    $FF
75A7: FF          FCB    $FF
75A8: FF          FCB    $FF
75A9: FF          FCB    $FF
75AA: FF          FCB    $FF
75AB: FF          FCB    $FF
75AC: FF          FCB    $FF
75AD: FF          FCB    $FF
75AE: FF          FCB    $FF
75AF: FF          FCB    $FF
75B0: FF          FCB    $FF
75B1: FF          FCB    $FF
75B2: FF          FCB    $FF
75B3: FF          FCB    $FF
75B4: FF          FCB    $FF
75B5: FF          FCB    $FF
75B6: FF          FCB    $FF
75B7: FF          FCB    $FF
75B8: FF          FCB    $FF
75B9: FF          FCB    $FF
75BA: FF          FCB    $FF
75BB: FF          FCB    $FF
75BC: FF          FCB    $FF
75BD: FF          FCB    $FF
75BE: FF          FCB    $FF
75BF: FF          FCB    $FF
75C0: FF          FCB    $FF
75C1: FF          FCB    $FF
75C2: FF          FCB    $FF
75C3: FF          FCB    $FF
75C4: FF          FCB    $FF
75C5: FF          FCB    $FF
75C6: FF          FCB    $FF
75C7: FF          FCB    $FF
75C8: FF          FCB    $FF
75C9: FF          FCB    $FF
75CA: FF          FCB    $FF
75CB: FF          FCB    $FF
75CC: FF          FCB    $FF
75CD: FF          FCB    $FF
75CE: FF          FCB    $FF
75CF: FF          FCB    $FF
75D0: FF          FCB    $FF
75D1: FF          FCB    $FF
75D2: FF          FCB    $FF
75D3: FF          FCB    $FF
75D4: FF          FCB    $FF
75D5: FF          FCB    $FF
75D6: FF          FCB    $FF
75D7: FF          FCB    $FF
75D8: FF          FCB    $FF
75D9: FF          FCB    $FF
75DA: FF          FCB    $FF
75DB: FF          FCB    $FF
75DC: FF          FCB    $FF
75DD: FF          FCB    $FF
75DE: FF          FCB    $FF
75DF: FF          FCB    $FF
75E0: FF          FCB    $FF
75E1: FF          FCB    $FF
75E2: FF          FCB    $FF
75E3: FF          FCB    $FF
75E4: FF          FCB    $FF
75E5: FF          FCB    $FF
75E6: FF          FCB    $FF
75E7: FF          FCB    $FF
75E8: FF          FCB    $FF
75E9: FF          FCB    $FF
75EA: FF          FCB    $FF
75EB: FF          FCB    $FF
75EC: FF          FCB    $FF
75ED: FF          FCB    $FF
75EE: FF          FCB    $FF
75EF: FF          FCB    $FF
75F0: FF          FCB    $FF
75F1: FF          FCB    $FF
75F2: FF          FCB    $FF
75F3: FF          FCB    $FF
75F4: FF          FCB    $FF
75F5: FF          FCB    $FF
75F6: FF          FCB    $FF
75F7: FF          FCB    $FF
75F8: FF          FCB    $FF
75F9: FF          FCB    $FF
75FA: FF          FCB    $FF
75FB: FF          FCB    $FF
75FC: FF          FCB    $FF
75FD: FF          FCB    $FF
75FE: FF          FCB    $FF
75FF: FF          FCB    $FF
7600: FF          FCB    $FF
7601: FF          FCB    $FF
7602: FF          FCB    $FF
7603: FF          FCB    $FF
7604: FF          FCB    $FF
7605: FF          FCB    $FF
7606: FF          FCB    $FF
7607: FF          FCB    $FF
7608: FF          FCB    $FF
7609: FF          FCB    $FF
760A: FF          FCB    $FF
760B: FF          FCB    $FF
760C: FF          FCB    $FF
760D: FF          FCB    $FF
760E: FF          FCB    $FF
760F: FF          FCB    $FF
7610: FF          FCB    $FF
7611: FF          FCB    $FF
7612: FF          FCB    $FF
7613: FF          FCB    $FF
7614: FF          FCB    $FF
7615: FF          FCB    $FF
7616: FF          FCB    $FF
7617: FF          FCB    $FF
7618: FF          FCB    $FF
7619: FF          FCB    $FF
761A: FF          FCB    $FF
761B: FF          FCB    $FF
761C: FF          FCB    $FF
761D: FF          FCB    $FF
761E: FF          FCB    $FF
761F: FF          FCB    $FF
7620: FF          FCB    $FF
7621: FF          FCB    $FF
7622: FF          FCB    $FF
7623: FF          FCB    $FF
7624: FF          FCB    $FF
7625: FF          FCB    $FF
7626: FF          FCB    $FF
7627: FF          FCB    $FF
7628: FF          FCB    $FF
7629: FF          FCB    $FF
762A: FF          FCB    $FF
762B: FF          FCB    $FF
762C: FF          FCB    $FF
762D: FF          FCB    $FF
762E: FF          FCB    $FF
762F: FF          FCB    $FF
7630: FF          FCB    $FF
7631: FF          FCB    $FF
7632: FF          FCB    $FF
7633: FF          FCB    $FF
7634: FF          FCB    $FF
7635: FF          FCB    $FF
7636: FF          FCB    $FF
7637: FF          FCB    $FF
7638: FF          FCB    $FF
7639: FF          FCB    $FF
763A: FF          FCB    $FF
763B: FF          FCB    $FF
763C: FF          FCB    $FF
763D: FF          FCB    $FF
763E: FF          FCB    $FF
763F: FF          FCB    $FF
7640: FF          FCB    $FF
7641: FF          FCB    $FF
7642: FF          FCB    $FF
7643: FF          FCB    $FF
7644: FF          FCB    $FF
7645: FF          FCB    $FF
7646: FF          FCB    $FF
7647: FF          FCB    $FF
7648: FF          FCB    $FF
7649: FF          FCB    $FF
764A: FF          FCB    $FF
764B: FF          FCB    $FF
764C: FF          FCB    $FF
764D: FF          FCB    $FF
764E: FF          FCB    $FF
764F: FF          FCB    $FF
7650: FF          FCB    $FF
7651: FF          FCB    $FF
7652: FF          FCB    $FF
7653: FF          FCB    $FF
7654: FF          FCB    $FF
7655: FF          FCB    $FF
7656: FF          FCB    $FF
7657: FF          FCB    $FF
7658: FF          FCB    $FF
7659: FF          FCB    $FF
765A: FF          FCB    $FF
765B: FF          FCB    $FF
765C: FF          FCB    $FF
765D: FF          FCB    $FF
765E: FF          FCB    $FF
765F: FF          FCB    $FF
7660: FF          FCB    $FF
7661: FF          FCB    $FF
7662: FF          FCB    $FF
7663: FF          FCB    $FF
7664: FF          FCB    $FF
7665: FF          FCB    $FF
7666: FF          FCB    $FF
7667: FF          FCB    $FF
7668: FF          FCB    $FF
7669: FF          FCB    $FF
766A: FF          FCB    $FF
766B: FF          FCB    $FF
766C: FF          FCB    $FF
766D: FF          FCB    $FF
766E: FF          FCB    $FF
766F: FF          FCB    $FF
7670: FF          FCB    $FF
7671: FF          FCB    $FF
7672: FF          FCB    $FF
7673: FF          FCB    $FF
7674: FF          FCB    $FF
7675: FF          FCB    $FF
7676: FF          FCB    $FF
7677: FF          FCB    $FF
7678: FF          FCB    $FF
7679: FF          FCB    $FF
767A: FF          FCB    $FF
767B: FF          FCB    $FF
767C: FF          FCB    $FF
767D: FF          FCB    $FF
767E: FF          FCB    $FF
767F: FF          FCB    $FF
7680: FF          FCB    $FF
7681: FF          FCB    $FF
7682: FF          FCB    $FF
7683: FF          FCB    $FF
7684: FF          FCB    $FF
7685: FF          FCB    $FF
7686: FF          FCB    $FF
7687: FF          FCB    $FF
7688: FF          FCB    $FF
7689: FF          FCB    $FF
768A: FF          FCB    $FF
768B: FF          FCB    $FF
768C: FF          FCB    $FF
768D: FF          FCB    $FF
768E: FF          FCB    $FF
768F: FF          FCB    $FF
7690: FF          FCB    $FF
7691: FF          FCB    $FF
7692: FF          FCB    $FF
7693: FF          FCB    $FF
7694: FF          FCB    $FF
7695: FF          FCB    $FF
7696: FF          FCB    $FF
7697: FF          FCB    $FF
7698: FF          FCB    $FF
7699: FF          FCB    $FF
769A: FF          FCB    $FF
769B: FF          FCB    $FF
769C: FF          FCB    $FF
769D: FF          FCB    $FF
769E: FF          FCB    $FF
769F: FF          FCB    $FF
76A0: FF          FCB    $FF
76A1: FF          FCB    $FF
76A2: FF          FCB    $FF
76A3: FF          FCB    $FF
76A4: FF          FCB    $FF
76A5: FF          FCB    $FF
76A6: FF          FCB    $FF
76A7: FF          FCB    $FF
76A8: FF          FCB    $FF
76A9: FF          FCB    $FF
76AA: FF          FCB    $FF
76AB: FF          FCB    $FF
76AC: FF          FCB    $FF
76AD: FF          FCB    $FF
76AE: FF          FCB    $FF
76AF: FF          FCB    $FF
76B0: FF          FCB    $FF
76B1: FF          FCB    $FF
76B2: FF          FCB    $FF
76B3: FF          FCB    $FF
76B4: FF          FCB    $FF
76B5: FF          FCB    $FF
76B6: FF          FCB    $FF
76B7: FF          FCB    $FF
76B8: FF          FCB    $FF
76B9: FF          FCB    $FF
76BA: FF          FCB    $FF
76BB: FF          FCB    $FF
76BC: FF          FCB    $FF
76BD: FF          FCB    $FF
76BE: FF          FCB    $FF
76BF: FF          FCB    $FF
76C0: FF          FCB    $FF
76C1: FF          FCB    $FF
76C2: FF          FCB    $FF
76C3: FF          FCB    $FF
76C4: FF          FCB    $FF
76C5: FF          FCB    $FF
76C6: FF          FCB    $FF
76C7: FF          FCB    $FF
76C8: FF          FCB    $FF
76C9: FF          FCB    $FF
76CA: FF          FCB    $FF
76CB: FF          FCB    $FF
76CC: FF          FCB    $FF
76CD: FF          FCB    $FF
76CE: FF          FCB    $FF
76CF: FF          FCB    $FF
76D0: FF          FCB    $FF
76D1: FF          FCB    $FF
76D2: FF          FCB    $FF
76D3: FF          FCB    $FF
76D4: FF          FCB    $FF
76D5: FF          FCB    $FF
76D6: FF          FCB    $FF
76D7: FF          FCB    $FF
76D8: FF          FCB    $FF
76D9: FF          FCB    $FF
76DA: FF          FCB    $FF
76DB: FF          FCB    $FF
76DC: FF          FCB    $FF
76DD: FF          FCB    $FF
76DE: FF          FCB    $FF
76DF: FF          FCB    $FF
76E0: FF          FCB    $FF
76E1: FF          FCB    $FF
76E2: FF          FCB    $FF
76E3: FF          FCB    $FF
76E4: FF          FCB    $FF
76E5: FF          FCB    $FF
76E6: FF          FCB    $FF
76E7: FF          FCB    $FF
76E8: FF          FCB    $FF
76E9: FF          FCB    $FF
76EA: FF          FCB    $FF
76EB: FF          FCB    $FF
76EC: FF          FCB    $FF
76ED: FF          FCB    $FF
76EE: FF          FCB    $FF
76EF: FF          FCB    $FF
76F0: FF          FCB    $FF
76F1: FF          FCB    $FF
76F2: FF          FCB    $FF
76F3: FF          FCB    $FF
76F4: FF          FCB    $FF
76F5: FF          FCB    $FF
76F6: FF          FCB    $FF
76F7: FF          FCB    $FF
76F8: FF          FCB    $FF
76F9: FF          FCB    $FF
76FA: FF          FCB    $FF
76FB: FF          FCB    $FF
76FC: FF          FCB    $FF
76FD: FF          FCB    $FF
76FE: FF          FCB    $FF
76FF: FF          FCB    $FF
7700: FF          FCB    $FF
7701: FF          FCB    $FF
7702: FF          FCB    $FF
7703: FF          FCB    $FF
7704: FF          FCB    $FF
7705: FF          FCB    $FF
7706: FF          FCB    $FF
7707: FF          FCB    $FF
7708: FF          FCB    $FF
7709: FF          FCB    $FF
770A: FF          FCB    $FF
770B: FF          FCB    $FF
770C: FF          FCB    $FF
770D: FF          FCB    $FF
770E: FF          FCB    $FF
770F: FF          FCB    $FF
7710: FF          FCB    $FF
7711: FF          FCB    $FF
7712: FF          FCB    $FF
7713: FF          FCB    $FF
7714: FF          FCB    $FF
7715: FF          FCB    $FF
7716: FF          FCB    $FF
7717: FF          FCB    $FF
7718: FF          FCB    $FF
7719: FF          FCB    $FF
771A: FF          FCB    $FF
771B: FF          FCB    $FF
771C: FF          FCB    $FF
771D: FF          FCB    $FF
771E: FF          FCB    $FF
771F: FF          FCB    $FF
7720: FF          FCB    $FF
7721: FF          FCB    $FF
7722: FF          FCB    $FF
7723: FF          FCB    $FF
7724: FF          FCB    $FF
7725: FF          FCB    $FF
7726: FF          FCB    $FF
7727: FF          FCB    $FF
7728: FF          FCB    $FF
7729: FF          FCB    $FF
772A: FF          FCB    $FF
772B: FF          FCB    $FF
772C: FF          FCB    $FF
772D: FF          FCB    $FF
772E: FF          FCB    $FF
772F: FF          FCB    $FF
7730: FF          FCB    $FF
7731: FF          FCB    $FF
7732: FF          FCB    $FF
7733: FF          FCB    $FF
7734: FF          FCB    $FF
7735: FF          FCB    $FF
7736: FF          FCB    $FF
7737: FF          FCB    $FF
7738: FF          FCB    $FF
7739: FF          FCB    $FF
773A: FF          FCB    $FF
773B: FF          FCB    $FF
773C: FF          FCB    $FF
773D: FF          FCB    $FF
773E: FF          FCB    $FF
773F: FF          FCB    $FF
7740: FF          FCB    $FF
7741: FF          FCB    $FF
7742: FF          FCB    $FF
7743: FF          FCB    $FF
7744: FF          FCB    $FF
7745: FF          FCB    $FF
7746: FF          FCB    $FF
7747: FF          FCB    $FF
7748: FF          FCB    $FF
7749: FF          FCB    $FF
774A: FF          FCB    $FF
774B: FF          FCB    $FF
774C: FF          FCB    $FF
774D: FF          FCB    $FF
774E: FF          FCB    $FF
774F: FF          FCB    $FF
7750: FF          FCB    $FF
7751: FF          FCB    $FF
7752: FF          FCB    $FF
7753: FF          FCB    $FF
7754: FF          FCB    $FF
7755: FF          FCB    $FF
7756: FF          FCB    $FF
7757: FF          FCB    $FF
7758: FF          FCB    $FF
7759: FF          FCB    $FF
775A: FF          FCB    $FF
775B: FF          FCB    $FF
775C: FF          FCB    $FF
775D: FF          FCB    $FF
775E: FF          FCB    $FF
775F: FF          FCB    $FF
7760: FF          FCB    $FF
7761: FF          FCB    $FF
7762: FF          FCB    $FF
7763: FF          FCB    $FF
7764: FF          FCB    $FF
7765: FF          FCB    $FF
7766: FF          FCB    $FF
7767: FF          FCB    $FF
7768: FF          FCB    $FF
7769: FF          FCB    $FF
776A: FF          FCB    $FF
776B: FF          FCB    $FF
776C: FF          FCB    $FF
776D: FF          FCB    $FF
776E: FF          FCB    $FF
776F: FF          FCB    $FF
7770: FF          FCB    $FF
7771: FF          FCB    $FF
7772: FF          FCB    $FF
7773: FF          FCB    $FF
7774: FF          FCB    $FF
7775: FF          FCB    $FF
7776: FF          FCB    $FF
7777: FF          FCB    $FF
7778: FF          FCB    $FF
7779: FF          FCB    $FF
777A: FF          FCB    $FF
777B: FF          FCB    $FF
777C: FF          FCB    $FF
777D: FF          FCB    $FF
777E: FF          FCB    $FF
777F: FF          FCB    $FF
7780: FF          FCB    $FF
7781: FF          FCB    $FF
7782: FF          FCB    $FF
7783: FF          FCB    $FF
7784: FF          FCB    $FF
7785: FF          FCB    $FF
7786: FF          FCB    $FF
7787: FF          FCB    $FF
7788: FF          FCB    $FF
7789: FF          FCB    $FF
778A: FF          FCB    $FF
778B: FF          FCB    $FF
778C: FF          FCB    $FF
778D: FF          FCB    $FF
778E: FF          FCB    $FF
778F: FF          FCB    $FF
7790: FF          FCB    $FF
7791: FF          FCB    $FF
7792: FF          FCB    $FF
7793: FF          FCB    $FF
7794: FF          FCB    $FF
7795: FF          FCB    $FF
7796: FF          FCB    $FF
7797: FF          FCB    $FF
7798: FF          FCB    $FF
7799: FF          FCB    $FF
779A: FF          FCB    $FF
779B: FF          FCB    $FF
779C: FF          FCB    $FF
779D: FF          FCB    $FF
779E: FF          FCB    $FF
779F: FF          FCB    $FF
77A0: FF          FCB    $FF
77A1: FF          FCB    $FF
77A2: FF          FCB    $FF
77A3: FF          FCB    $FF
77A4: FF          FCB    $FF
77A5: FF          FCB    $FF
77A6: FF          FCB    $FF
77A7: FF          FCB    $FF
77A8: FF          FCB    $FF
77A9: FF          FCB    $FF
77AA: FF          FCB    $FF
77AB: FF          FCB    $FF
77AC: FF          FCB    $FF
77AD: FF          FCB    $FF
77AE: FF          FCB    $FF
77AF: FF          FCB    $FF
77B0: FF          FCB    $FF
77B1: FF          FCB    $FF
77B2: FF          FCB    $FF
77B3: FF          FCB    $FF
77B4: FF          FCB    $FF
77B5: FF          FCB    $FF
77B6: FF          FCB    $FF
77B7: FF          FCB    $FF
77B8: FF          FCB    $FF
77B9: FF          FCB    $FF
77BA: FF          FCB    $FF
77BB: FF          FCB    $FF
77BC: FF          FCB    $FF
77BD: FF          FCB    $FF
77BE: FF          FCB    $FF
77BF: FF          FCB    $FF
77C0: FF          FCB    $FF
77C1: FF          FCB    $FF
77C2: FF          FCB    $FF
77C3: FF          FCB    $FF
77C4: FF          FCB    $FF
77C5: FF          FCB    $FF
77C6: FF          FCB    $FF
77C7: FF          FCB    $FF
77C8: FF          FCB    $FF
77C9: FF          FCB    $FF
77CA: FF          FCB    $FF
77CB: FF          FCB    $FF
77CC: FF          FCB    $FF
77CD: FF          FCB    $FF
77CE: FF          FCB    $FF
77CF: FF          FCB    $FF
77D0: FF          FCB    $FF
77D1: FF          FCB    $FF
77D2: FF          FCB    $FF
77D3: FF          FCB    $FF
77D4: FF          FCB    $FF
77D5: FF          FCB    $FF
77D6: FF          FCB    $FF
77D7: FF          FCB    $FF
77D8: FF          FCB    $FF
77D9: FF          FCB    $FF
77DA: FF          FCB    $FF
77DB: FF          FCB    $FF
77DC: FF          FCB    $FF
77DD: FF          FCB    $FF
77DE: FF          FCB    $FF
77DF: FF          FCB    $FF
77E0: FF          FCB    $FF
77E1: FF          FCB    $FF
77E2: FF          FCB    $FF
77E3: FF          FCB    $FF
77E4: FF          FCB    $FF
77E5: FF          FCB    $FF
77E6: FF          FCB    $FF
77E7: FF          FCB    $FF
77E8: FF          FCB    $FF
77E9: FF          FCB    $FF
77EA: FF          FCB    $FF
77EB: FF          FCB    $FF
77EC: FF          FCB    $FF
77ED: FF          FCB    $FF
77EE: FF          FCB    $FF
77EF: FF          FCB    $FF
77F0: FF          FCB    $FF
77F1: FF          FCB    $FF
77F2: FF          FCB    $FF
77F3: FF          FCB    $FF
77F4: FF          FCB    $FF
77F5: FF          FCB    $FF
77F6: FF          FCB    $FF
77F7: FF          FCB    $FF
77F8: FF          FCB    $FF
77F9: FF          FCB    $FF
77FA: FF          FCB    $FF
77FB: FF          FCB    $FF
77FC: FF          FCB    $FF
77FD: FF          FCB    $FF
77FE: FF          FCB    $FF
77FF: FF          FCB    $FF
7800: FF          FCB    $FF
7801: FF          FCB    $FF
7802: FF          FCB    $FF
7803: FF          FCB    $FF
7804: FF          FCB    $FF
7805: FF          FCB    $FF
7806: FF          FCB    $FF
7807: FF          FCB    $FF
7808: FF          FCB    $FF
7809: FF          FCB    $FF
780A: FF          FCB    $FF
780B: FF          FCB    $FF
780C: FF          FCB    $FF
780D: FF          FCB    $FF
780E: FF          FCB    $FF
780F: FF          FCB    $FF
7810: FF          FCB    $FF
7811: FF          FCB    $FF
7812: FF          FCB    $FF
7813: FF          FCB    $FF
7814: FF          FCB    $FF
7815: FF          FCB    $FF
7816: FF          FCB    $FF
7817: FF          FCB    $FF
7818: FF          FCB    $FF
7819: FF          FCB    $FF
781A: FF          FCB    $FF
781B: FF          FCB    $FF
781C: FF          FCB    $FF
781D: FF          FCB    $FF
781E: FF          FCB    $FF
781F: FF          FCB    $FF
7820: FF          FCB    $FF
7821: FF          FCB    $FF
7822: FF          FCB    $FF
7823: FF          FCB    $FF
7824: FF          FCB    $FF
7825: FF          FCB    $FF
7826: FF          FCB    $FF
7827: FF          FCB    $FF
7828: FF          FCB    $FF
7829: FF          FCB    $FF
782A: FF          FCB    $FF
782B: FF          FCB    $FF
782C: FF          FCB    $FF
782D: FF          FCB    $FF
782E: FF          FCB    $FF
782F: FF          FCB    $FF
7830: FF          FCB    $FF
7831: FF          FCB    $FF
7832: FF          FCB    $FF
7833: FF          FCB    $FF
7834: FF          FCB    $FF
7835: FF          FCB    $FF
7836: FF          FCB    $FF
7837: FF          FCB    $FF
7838: FF          FCB    $FF
7839: FF          FCB    $FF
783A: FF          FCB    $FF
783B: FF          FCB    $FF
783C: FF          FCB    $FF
783D: FF          FCB    $FF
783E: FF          FCB    $FF
783F: FF          FCB    $FF
7840: FF          FCB    $FF
7841: FF          FCB    $FF
7842: FF          FCB    $FF
7843: FF          FCB    $FF
7844: FF          FCB    $FF
7845: FF          FCB    $FF
7846: FF          FCB    $FF
7847: FF          FCB    $FF
7848: FF          FCB    $FF
7849: FF          FCB    $FF
784A: FF          FCB    $FF
784B: FF          FCB    $FF
784C: FF          FCB    $FF
784D: FF          FCB    $FF
784E: FF          FCB    $FF
784F: FF          FCB    $FF
7850: FF          FCB    $FF
7851: FF          FCB    $FF
7852: FF          FCB    $FF
7853: FF          FCB    $FF
7854: FF          FCB    $FF
7855: FF          FCB    $FF
7856: FF          FCB    $FF
7857: FF          FCB    $FF
7858: FF          FCB    $FF
7859: FF          FCB    $FF
785A: FF          FCB    $FF
785B: FF          FCB    $FF
785C: FF          FCB    $FF
785D: FF          FCB    $FF
785E: FF          FCB    $FF
785F: FF          FCB    $FF
7860: FF          FCB    $FF
7861: FF          FCB    $FF
7862: FF          FCB    $FF
7863: FF          FCB    $FF
7864: FF          FCB    $FF
7865: FF          FCB    $FF
7866: FF          FCB    $FF
7867: FF          FCB    $FF
7868: FF          FCB    $FF
7869: FF          FCB    $FF
786A: FF          FCB    $FF
786B: FF          FCB    $FF
786C: FF          FCB    $FF
786D: FF          FCB    $FF
786E: FF          FCB    $FF
786F: FF          FCB    $FF
7870: FF          FCB    $FF
7871: FF          FCB    $FF
7872: FF          FCB    $FF
7873: FF          FCB    $FF
7874: FF          FCB    $FF
7875: FF          FCB    $FF
7876: FF          FCB    $FF
7877: FF          FCB    $FF
7878: FF          FCB    $FF
7879: FF          FCB    $FF
787A: FF          FCB    $FF
787B: FF          FCB    $FF
787C: FF          FCB    $FF
787D: FF          FCB    $FF
787E: FF          FCB    $FF
787F: FF          FCB    $FF
7880: FF          FCB    $FF
7881: FF          FCB    $FF
7882: FF          FCB    $FF
7883: FF          FCB    $FF
7884: FF          FCB    $FF
7885: FF          FCB    $FF
7886: FF          FCB    $FF
7887: FF          FCB    $FF
7888: FF          FCB    $FF
7889: FF          FCB    $FF
788A: FF          FCB    $FF
788B: FF          FCB    $FF
788C: FF          FCB    $FF
788D: FF          FCB    $FF
788E: FF          FCB    $FF
788F: FF          FCB    $FF
7890: FF          FCB    $FF
7891: FF          FCB    $FF
7892: FF          FCB    $FF
7893: FF          FCB    $FF
7894: FF          FCB    $FF
7895: FF          FCB    $FF
7896: FF          FCB    $FF
7897: FF          FCB    $FF
7898: FF          FCB    $FF
7899: FF          FCB    $FF
789A: FF          FCB    $FF
789B: FF          FCB    $FF
789C: FF          FCB    $FF
789D: FF          FCB    $FF
789E: FF          FCB    $FF
789F: FF          FCB    $FF
78A0: FF          FCB    $FF
78A1: FF          FCB    $FF
78A2: FF          FCB    $FF
78A3: FF          FCB    $FF
78A4: FF          FCB    $FF
78A5: FF          FCB    $FF
78A6: FF          FCB    $FF
78A7: FF          FCB    $FF
78A8: FF          FCB    $FF
78A9: FF          FCB    $FF
78AA: FF          FCB    $FF
78AB: FF          FCB    $FF
78AC: FF          FCB    $FF
78AD: FF          FCB    $FF
78AE: FF          FCB    $FF
78AF: FF          FCB    $FF
78B0: FF          FCB    $FF
78B1: FF          FCB    $FF
78B2: FF          FCB    $FF
78B3: FF          FCB    $FF
78B4: FF          FCB    $FF
78B5: FF          FCB    $FF
78B6: FF          FCB    $FF
78B7: FF          FCB    $FF
78B8: FF          FCB    $FF
78B9: FF          FCB    $FF
78BA: FF          FCB    $FF
78BB: FF          FCB    $FF
78BC: FF          FCB    $FF
78BD: FF          FCB    $FF
78BE: FF          FCB    $FF
78BF: FF          FCB    $FF
78C0: FF          FCB    $FF
78C1: FF          FCB    $FF
78C2: FF          FCB    $FF
78C3: FF          FCB    $FF
78C4: FF          FCB    $FF
78C5: FF          FCB    $FF
78C6: FF          FCB    $FF
78C7: FF          FCB    $FF
78C8: FF          FCB    $FF
78C9: FF          FCB    $FF
78CA: FF          FCB    $FF
78CB: FF          FCB    $FF
78CC: FF          FCB    $FF
78CD: FF          FCB    $FF
78CE: FF          FCB    $FF
78CF: FF          FCB    $FF
78D0: FF          FCB    $FF
78D1: FF          FCB    $FF
78D2: FF          FCB    $FF
78D3: FF          FCB    $FF
78D4: FF          FCB    $FF
78D5: FF          FCB    $FF
78D6: FF          FCB    $FF
78D7: FF          FCB    $FF
78D8: FF          FCB    $FF
78D9: FF          FCB    $FF
78DA: FF          FCB    $FF
78DB: FF          FCB    $FF
78DC: FF          FCB    $FF
78DD: FF          FCB    $FF
78DE: FF          FCB    $FF
78DF: FF          FCB    $FF
78E0: FF          FCB    $FF
78E1: FF          FCB    $FF
78E2: FF          FCB    $FF
78E3: FF          FCB    $FF
78E4: FF          FCB    $FF
78E5: FF          FCB    $FF
78E6: FF          FCB    $FF
78E7: FF          FCB    $FF
78E8: FF          FCB    $FF
78E9: FF          FCB    $FF
78EA: FF          FCB    $FF
78EB: FF          FCB    $FF
78EC: FF          FCB    $FF
78ED: FF          FCB    $FF
78EE: FF          FCB    $FF
78EF: FF          FCB    $FF
78F0: FF          FCB    $FF
78F1: FF          FCB    $FF
78F2: FF          FCB    $FF
78F3: FF          FCB    $FF
78F4: FF          FCB    $FF
78F5: FF          FCB    $FF
78F6: FF          FCB    $FF
78F7: FF          FCB    $FF
78F8: FF          FCB    $FF
78F9: FF          FCB    $FF
78FA: FF          FCB    $FF
78FB: FF          FCB    $FF
78FC: FF          FCB    $FF
78FD: FF          FCB    $FF
78FE: FF          FCB    $FF
78FF: FF          FCB    $FF
7900: FF          FCB    $FF
7901: FF          FCB    $FF
7902: FF          FCB    $FF
7903: FF          FCB    $FF
7904: FF          FCB    $FF
7905: FF          FCB    $FF
7906: FF          FCB    $FF
7907: FF          FCB    $FF
7908: FF          FCB    $FF
7909: FF          FCB    $FF
790A: FF          FCB    $FF
790B: FF          FCB    $FF
790C: FF          FCB    $FF
790D: FF          FCB    $FF
790E: FF          FCB    $FF
790F: FF          FCB    $FF
7910: FF          FCB    $FF
7911: FF          FCB    $FF
7912: FF          FCB    $FF
7913: FF          FCB    $FF
7914: FF          FCB    $FF
7915: FF          FCB    $FF
7916: FF          FCB    $FF
7917: FF          FCB    $FF
7918: FF          FCB    $FF
7919: FF          FCB    $FF
791A: FF          FCB    $FF
791B: FF          FCB    $FF
791C: FF          FCB    $FF
791D: FF          FCB    $FF
791E: FF          FCB    $FF
791F: FF          FCB    $FF
7920: FF          FCB    $FF
7921: FF          FCB    $FF
7922: FF          FCB    $FF
7923: FF          FCB    $FF
7924: FF          FCB    $FF
7925: FF          FCB    $FF
7926: FF          FCB    $FF
7927: FF          FCB    $FF
7928: FF          FCB    $FF
7929: FF          FCB    $FF
792A: FF          FCB    $FF
792B: FF          FCB    $FF
792C: FF          FCB    $FF
792D: FF          FCB    $FF
792E: FF          FCB    $FF
792F: FF          FCB    $FF
7930: FF          FCB    $FF
7931: FF          FCB    $FF
7932: FF          FCB    $FF
7933: FF          FCB    $FF
7934: FF          FCB    $FF
7935: FF          FCB    $FF
7936: FF          FCB    $FF
7937: FF          FCB    $FF
7938: FF          FCB    $FF
7939: FF          FCB    $FF
793A: FF          FCB    $FF
793B: FF          FCB    $FF
793C: FF          FCB    $FF
793D: FF          FCB    $FF
793E: FF          FCB    $FF
793F: FF          FCB    $FF
7940: FF          FCB    $FF
7941: FF          FCB    $FF
7942: FF          FCB    $FF
7943: FF          FCB    $FF
7944: FF          FCB    $FF
7945: FF          FCB    $FF
7946: FF          FCB    $FF
7947: FF          FCB    $FF
7948: FF          FCB    $FF
7949: FF          FCB    $FF
794A: FF          FCB    $FF
794B: FF          FCB    $FF
794C: FF          FCB    $FF
794D: FF          FCB    $FF
794E: FF          FCB    $FF
794F: FF          FCB    $FF
7950: FF          FCB    $FF
7951: FF          FCB    $FF
7952: FF          FCB    $FF
7953: FF          FCB    $FF
7954: FF          FCB    $FF
7955: FF          FCB    $FF
7956: FF          FCB    $FF
7957: FF          FCB    $FF
7958: FF          FCB    $FF
7959: FF          FCB    $FF
795A: FF          FCB    $FF
795B: FF          FCB    $FF
795C: FF          FCB    $FF
795D: FF          FCB    $FF
795E: FF          FCB    $FF
795F: FF          FCB    $FF
7960: FF          FCB    $FF
7961: FF          FCB    $FF
7962: FF          FCB    $FF
7963: FF          FCB    $FF
7964: FF          FCB    $FF
7965: FF          FCB    $FF
7966: FF          FCB    $FF
7967: FF          FCB    $FF
7968: FF          FCB    $FF
7969: FF          FCB    $FF
796A: FF          FCB    $FF
796B: FF          FCB    $FF
796C: FF          FCB    $FF
796D: FF          FCB    $FF
796E: FF          FCB    $FF
796F: FF          FCB    $FF
7970: FF          FCB    $FF
7971: FF          FCB    $FF
7972: FF          FCB    $FF
7973: FF          FCB    $FF
7974: FF          FCB    $FF
7975: FF          FCB    $FF
7976: FF          FCB    $FF
7977: FF          FCB    $FF
7978: FF          FCB    $FF
7979: FF          FCB    $FF
797A: FF          FCB    $FF
797B: FF          FCB    $FF
797C: FF          FCB    $FF
797D: FF          FCB    $FF
797E: FF          FCB    $FF
797F: FF          FCB    $FF
7980: FF          FCB    $FF
7981: FF          FCB    $FF
7982: FF          FCB    $FF
7983: FF          FCB    $FF
7984: FF          FCB    $FF
7985: FF          FCB    $FF
7986: FF          FCB    $FF
7987: FF          FCB    $FF
7988: FF          FCB    $FF
7989: FF          FCB    $FF
798A: FF          FCB    $FF
798B: FF          FCB    $FF
798C: FF          FCB    $FF
798D: FF          FCB    $FF
798E: FF          FCB    $FF
798F: FF          FCB    $FF
7990: FF          FCB    $FF
7991: FF          FCB    $FF
7992: FF          FCB    $FF
7993: FF          FCB    $FF
7994: FF          FCB    $FF
7995: FF          FCB    $FF
7996: FF          FCB    $FF
7997: FF          FCB    $FF
7998: FF          FCB    $FF
7999: FF          FCB    $FF
799A: FF          FCB    $FF
799B: FF          FCB    $FF
799C: FF          FCB    $FF
799D: FF          FCB    $FF
799E: FF          FCB    $FF
799F: FF          FCB    $FF
79A0: FF          FCB    $FF
79A1: FF          FCB    $FF
79A2: FF          FCB    $FF
79A3: FF          FCB    $FF
79A4: FF          FCB    $FF
79A5: FF          FCB    $FF
79A6: FF          FCB    $FF
79A7: FF          FCB    $FF
79A8: FF          FCB    $FF
79A9: FF          FCB    $FF
79AA: FF          FCB    $FF
79AB: FF          FCB    $FF
79AC: FF          FCB    $FF
79AD: FF          FCB    $FF
79AE: FF          FCB    $FF
79AF: FF          FCB    $FF
79B0: FF          FCB    $FF
79B1: FF          FCB    $FF
79B2: FF          FCB    $FF
79B3: FF          FCB    $FF
79B4: FF          FCB    $FF
79B5: FF          FCB    $FF
79B6: FF          FCB    $FF
79B7: FF          FCB    $FF
79B8: FF          FCB    $FF
79B9: FF          FCB    $FF
79BA: FF          FCB    $FF
79BB: FF          FCB    $FF
79BC: FF          FCB    $FF
79BD: FF          FCB    $FF
79BE: FF          FCB    $FF
79BF: FF          FCB    $FF
79C0: FF          FCB    $FF
79C1: FF          FCB    $FF
79C2: FF          FCB    $FF
79C3: FF          FCB    $FF
79C4: FF          FCB    $FF
79C5: FF          FCB    $FF
79C6: FF          FCB    $FF
79C7: FF          FCB    $FF
79C8: FF          FCB    $FF
79C9: FF          FCB    $FF
79CA: FF          FCB    $FF
79CB: FF          FCB    $FF
79CC: FF          FCB    $FF
79CD: FF          FCB    $FF
79CE: FF          FCB    $FF
79CF: FF          FCB    $FF
79D0: FF          FCB    $FF
79D1: FF          FCB    $FF
79D2: FF          FCB    $FF
79D3: FF          FCB    $FF
79D4: FF          FCB    $FF
79D5: FF          FCB    $FF
79D6: FF          FCB    $FF
79D7: FF          FCB    $FF
79D8: FF          FCB    $FF
79D9: FF          FCB    $FF
79DA: FF          FCB    $FF
79DB: FF          FCB    $FF
79DC: FF          FCB    $FF
79DD: FF          FCB    $FF
79DE: FF          FCB    $FF
79DF: FF          FCB    $FF
79E0: FF          FCB    $FF
79E1: FF          FCB    $FF
79E2: FF          FCB    $FF
79E3: FF          FCB    $FF
79E4: FF          FCB    $FF
79E5: FF          FCB    $FF
79E6: FF          FCB    $FF
79E7: FF          FCB    $FF
79E8: FF          FCB    $FF
79E9: FF          FCB    $FF
79EA: FF          FCB    $FF
79EB: FF          FCB    $FF
79EC: FF          FCB    $FF
79ED: FF          FCB    $FF
79EE: FF          FCB    $FF
79EF: FF          FCB    $FF
79F0: FF          FCB    $FF
79F1: FF          FCB    $FF
79F2: FF          FCB    $FF
79F3: FF          FCB    $FF
79F4: FF          FCB    $FF
79F5: FF          FCB    $FF
79F6: FF          FCB    $FF
79F7: FF          FCB    $FF
79F8: FF          FCB    $FF
79F9: FF          FCB    $FF
79FA: FF          FCB    $FF
79FB: FF          FCB    $FF
79FC: FF          FCB    $FF
79FD: FF          FCB    $FF
79FE: FF          FCB    $FF
79FF: FF          FCB    $FF
7A00: FF          FCB    $FF
7A01: FF          FCB    $FF
7A02: FF          FCB    $FF
7A03: FF          FCB    $FF
7A04: FF          FCB    $FF
7A05: FF          FCB    $FF
7A06: 7A 2B 7A    LBCS   $A583
7A09: 5D          FCB    $5D
7A0A: 7A 8B 7A    LBCS   $0587
7A0D: B9 7A       LSRWA  [,-PC]
7A0F: EF          FCB    $EF
7A10: 7B 15 7B    LBEQ   $8F8E
7A13: 4B 7B       CMPD   [,--PC]
7A15: 7D 7A 26    LBMI   $F43E
7A18: 7A 58 7A    LBCS   $D295
7A1B: 86          NEGA
7A1C: 7A B4 7A    LBCS   $2E99
7A1F: EA          FCB    $EA
7A20: 7B 10 7B    LBEQ   $8A9E
7A23: 46 7B 78    LDU    #$7B78
7A26: 02          FCB    $02
7A27: 7A 34 7A    LBCS   $AEA4
7A2A: 3E 04       EXG    DP,A
7A2C: 7A 34 7A    LBCS   $AEA9
7A2F: 3E 7A       EXG    X,PC
7A31: 48 7A 52    LDS    #$7A52
7A34: 04          FCB    $04
7A35: 50 F0 2C    CMPU   #$F02C
7A38: 00          FCB    $00
7A39: 40 F0 AC    LDD    #$F0AC
7A3C: 40 09 04    LDD    #$0904
7A3F: 50 F0 2C    CMPU   #$F02C
7A42: 12 40       LDA    ,?+
7A44: F0          FCB    $F0
7A45: AC 84       DBJNZ  $79CB
7A47: 09 04 50    LEAY   #$50,?
7A4A: F0          FCB    $F0
7A4B: 2C 00       EORA   #$00
7A4D: 40 F0 AC    LDD    #$F0AC
7A50: 40 09 02    LDD    #$0902
7A53: 40 F0 AC    LDD    #$F0AC
7A56: 90          TSTA
7A57: 09 02       LEAY   ,-?
7A59: 7A 66 7A    LBCS   $E0D6
7A5C: 70 04       BRN    $7A62
7A5E: 7A 66 7A    LBCS   $E0DB
7A61: 70 7A       BRN    $7ADD
7A63: 76 7A       BLT    $7ADF
7A65: 80          CLRA
7A66: 04          FCB    $04
7A67: 50 F0 2D    CMPU   #$F02D
7A6A: 80          CLRA
7A6B: 40 F0 AD    LDD    #$F0AD
7A6E: 10 09       LDA    #$09
7A70: 02          FCB    $02
7A71: 40 F0 AD    LDD    #$F0AD
7A74: 54 09 04    ADDD   #$0904
7A77: 50 F0 2D    CMPU   #$F02D
7A7A: 80          CLRA
7A7B: 40 F0 AD    LDD    #$F0AD
7A7E: 10 09       LDA    #$09
7A80: 02          FCB    $02
7A81: 40 F0 AD    LDD    #$F0AD
7A84: 60 09       BRA    $7A8F
7A86: 02          FCB    $02
7A87: 7A 94 7A    LBCS   $0F04
7A8A: 9E 04 7A    ASL    #$7A,?
7A8D: 94          LSRB
7A8E: 7A 9E 7A    LBCS   $190B
7A91: A4 7A       RORW   [,-PC]
7A93: AE          NOP
7A94: 04          FCB    $04
7A95: 50 F0 2E    CMPU   #$F02E
7A98: 70 40       BRN    $7ADA
7A9A: F0          FCB    $F0
7A9B: AE          NOP
7A9C: 24 09       ANDA   #$09
7A9E: 02          FCB    $02
7A9F: 40 F0 AE    LDD    #$F0AE
7AA2: C0 09       ROLDI  #$09
7AA4: 04          FCB    $04
7AA5: 50 F0 2E    CMPU   #$F02E
7AA8: 70 40       BRN    $7AEA
7AAA: F0          FCB    $F0
7AAB: AE          NOP
7AAC: 24 09       ANDA   #$09
7AAE: 02          FCB    $02
7AAF: 40 F0 AE    LDD    #$F0AE
7AB2: C4          NEGD
7AB3: 09 02       LEAY   ,-?
7AB5: 7A C2 7A    LBCS   $3D32
7AB8: CC          ABSA
7AB9: 04          FCB    $04
7ABA: 7A C2 7A    LBCS   $3D37
7ABD: CC          ABSA
7ABE: 7A D6 7A    LBCS   $513B
7AC1: E0          FCB    $E0
7AC2: 04          FCB    $04
7AC3: 50 F0 30    CMPU   #$F030
7AC6: 02          FCB    $02
7AC7: 40 F0 B0    LDD    #$F0B0
7ACA: 44 09 04    LDY    #$0904
7ACD: 50 F0 30    CMPU   #$F030
7AD0: 14 40       ADDA   #$40
7AD2: F0          FCB    $F0
7AD3: B0          ABX
7AD4: 90          TSTA
7AD5: 09 04 50    LEAY   #$50,?
7AD8: F0          FCB    $F0
7AD9: 30 02       ORA    #$02
7ADB: 40 F0 B0    LDD    #$F0B0
7ADE: 44 09 04    LDY    #$0904
7AE1: 28 D0       BITA   #$D0
7AE3: 30 16       ORA    #$16
7AE5: 40 F0 B0    LDD    #$F0B0
7AE8: 94          LSRB
7AE9: 09 02       LEAY   ,-?
7AEB: 7A F8 7A    LBCS   $7368
7AEE: FE          FCB    $FE
7AEF: 04          FCB    $04
7AF0: 7A F8 7A    LBCS   $736D
7AF3: FE          FCB    $FE
7AF4: 7B 04 7B    LBEQ   $7F72
7AF7: 0A 02       LEAU   ,-?
7AF9: 40 F0 B1    LDD    #$F0B1
7AFC: 00          FCB    $00
7AFD: 09 02       LEAY   ,-?
7AFF: 40 F0 B1    LDD    #$F0B1
7B02: 60 09       BRA    $7B0D
7B04: 02          FCB    $02
7B05: 40 F0 B1    LDD    #$F0B1
7B08: 00          FCB    $00
7B09: 09 02       LEAY   ,-?
7B0B: 40 F0 B1    LDD    #$F0B1
7B0E: 64 09       BVC    $7B19
7B10: 02          FCB    $02
7B11: 7B 1E 7B    LBEQ   $998F
7B14: 28 04       BITA   #$04
7B16: 7B 1E 7B    LBEQ   $9994
7B19: 28 7B       BITA   #$7B
7B1B: 36 7B       CMPA   [,--PC]
7B1D: 40 04 50    LDD    #$0450
7B20: F0          FCB    $F0
7B21: 32 00       ORA    ,?+
7B23: 40 F0 B2    LDD    #$F0B2
7B26: 40 09 06    LDD    #$0906
7B29: 40 10 52    LDD    #$1052
7B2C: 1C 50       SUBA   #$50
7B2E: F0          FCB    $F0
7B2F: 32 16       ORA    ,?
7B31: 40 F0 B2    LDD    #$F0B2
7B34: B4          LMUL
7B35: 09 04 50    LEAY   #$50,?
7B38: F0          FCB    $F0
7B39: 32 00       ORA    ,?+
7B3B: 40 F0 B2    LDD    #$F0B2
7B3E: 40 09 02    LDD    #$0902
7B41: 40 F0 B2    LDD    #$F0B2
7B44: 90          TSTA
7B45: 09 02       LEAY   ,-?
7B47: 7B 54 7B    LBEQ   $CFC5
7B4A: 5E          FCB    $5E
7B4B: 04          FCB    $04
7B4C: 7B 54 7B    LBEQ   $CFCA
7B4F: 5E          FCB    $5E
7B50: 7B 68 7B    LBEQ   $E3CE
7B53: 72 04       BCS    $7B59
7B55: 50 F0 30    CMPU   #$F030
7B58: 18 40       ADCA   #$40
7B5A: F0          FCB    $F0
7B5B: B3          MUL
7B5C: 00          FCB    $00
7B5D: 09 04 50    LEAY   #$50,?
7B60: F0          FCB    $F0
7B61: 30 30       ORA    #$30
7B63: 40 F0 B3    LDD    #$F0B3
7B66: 44 09 04    LDY    #$0904
7B69: 50 F0 30    CMPU   #$F030
7B6C: 18 40       ADCA   #$40
7B6E: F0          FCB    $F0
7B6F: B3          MUL
7B70: 00          FCB    $00
7B71: 09 02       LEAY   ,-?
7B73: 40 F0 B3    LDD    #$F0B3
7B76: 50 09 02    CMPU   #$0902
7B79: 7B 86 7B    LBEQ   $01F7
7B7C: 90          TSTA
7B7D: 04          FCB    $04
7B7E: 7B 86 7B    LBEQ   $01FC
7B81: 90          TSTA
7B82: 7B 9A 7B    LBEQ   $1600
7B85: A4 04 50    RORW   #$50,?
7B88: F0          FCB    $F0
7B89: 34 00       CMPA   #$00
7B8B: 40 F0 B4    LDD    #$F0B4
7B8E: 40 09 04    LDD    #$0904
7B91: 50 F0 34    CMPU   #$F034
7B94: 0A 40       LEAU   ,?+
7B96: F0          FCB    $F0
7B97: B4          LMUL
7B98: 84          COMB
7B99: 09 04 50    LEAY   #$50,?
7B9C: F0          FCB    $F0
7B9D: 34 00       CMPA   #$00
7B9F: 40 F0 B4    LDD    #$F0B4
7BA2: 40 09 02    LDD    #$0902
7BA5: 40 F0 B4    LDD    #$F0B4
7BA8: 90          TSTA
7BA9: 09 7C 82    LEAY   [#$-7E,PC]
7BAC: 7C 86 7C    LBVS   $022B
7BAF: 8A          INCB
7BB0: 7C 8E 7C    LBVS   $0A2F
7BB3: 92 7C 96    TST    [#$-6A,PC]
7BB6: 7C 9A 7C    LBVS   $1635
7BB9: 9E 7C A2    ASL    [#$-5E,PC]
7BBC: 7C A6 7C    LBVS   $223B
7BBF: AA 7C       BSR    $7C3D
7BC1: AE          NOP
7BC2: 7C B2 7C    LBVS   $2E41
7BC5: B6          BMOVE  Y,X,U
7BC6: 7C BA 7C    LBVS   $3645
7BC9: BE 7C       ASLDI  #$7C
7BCB: C2          CLRD
7BCC: 7C C6 7C    LBVS   $424B
7BCF: CA          TSTD
7BD0: 7C CE 7C    LBVS   $4A4F
7BD3: D2          FCB    $D2
7BD4: 7C D6 7C    LBVS   $5253
7BD7: DA          FCB    $DA
7BD8: 7C DE 7C    LBVS   $5A57
7BDB: E2          FCB    $E2
7BDC: 7C E6 7C    LBVS   $625B
7BDF: EA          FCB    $EA
7BE0: 05          FCB    $05
7BE1: 23 24 11    SBCB   #$11,X
7BE4: 22 24 09    SBCA   #$09,X
7BE7: 12 11       LDA    ,?++
7BE9: 13 1B       LDB    [,--?]
7BEB: 10 1B       LDA    #$1B
7BED: 19 13       ADCB   #$13
7BEF: 1B 03       ADCB   ,--?
7BF1: 01          FCB    $01
7BF2: 25 20       ANDB   #$20
7BF4: 03          FCB    $03
7BF5: 02          FCB    $02
7BF6: 25 20       ANDB   #$20
7BF8: 03          FCB    $03
7BF9: 03          FCB    $03
7BFA: 25 20       ANDB   #$20
7BFC: 03          FCB    $03
7BFD: 04          FCB    $04
7BFE: 25 20       ANDB   #$20
7C00: 04          FCB    $04
7C01: 1C 15       SUBA   #$15
7C03: 16 24 05    ADDA   #$05,X
7C06: 22 19       SBCA   [,?++]
7C08: 17 18       ADDB   [,?+]
7C0A: 24 02       ANDA   #$02
7C0C: 25 20       ANDB   #$20
7C0E: 04          FCB    $04
7C0F: 14 1F       ADDA   #$1F
7C11: 27 1E       ANDB   [,?]
7C13: 05          FCB    $05
7C14: 20 25       SBCA   #$25
7C16: 1E 13       SUBA   ,--?
7C18: 18 04       ADCA   #$04
7C1A: 1B 19       ADCB   [,?++]
7C1C: 13 1B       LDB    [,--?]
7C1E: 05          FCB    $05
7C1F: 13 1F 19 1E LDB    [$191E]
7C23: 01          FCB    $01
7C24: 05          FCB    $05
7C25: 13 1F 19 1E LDB    [$191E]
7C29: 02          FCB    $02
7C2A: 05          FCB    $05
7C2B: 13 1F 19 1E LDB    [$191E]
7C2F: 03          FCB    $03
7C30: 05          FCB    $05
7C31: 13 1F 19 1E LDB    [$191E]
7C35: 04          FCB    $04
7C36: 07          FCB    $07
7C37: 1E 1F 24 10 SUBA   [$2410]
7C3B: 25 23       ANDB   #$23
7C3D: 15 08       ADDB   #$08
7C3F: 23 15 22 26 SBCB   #$2226,?
7C43: 19 13       ADCB   #$13
7C45: 15 01       ADDB   #$01
7C47: 08 23       LEAX   ,--X
7C49: 15 22       ADDB   #$22
7C4B: 26 19       ANDA   [,?++]
7C4D: 13 15 02 08 LDB    #$0208,?
7C51: 23 15 22 26 SBCB   #$2226,?
7C55: 19 13       ADCB   #$13
7C57: 15 03       ADDB   #$03
7C59: 08 23       LEAX   ,--X
7C5B: 15 22       ADDB   #$22
7C5D: 26 19       ANDA   [,?++]
7C5F: 13 15 04 04 LDB    #$0404,?
7C63: 14 19       ADDA   #$19
7C65: 20 01       SBCA   #$01
7C67: 04          FCB    $04
7C68: 14 19       ADDA   #$19
7C6A: 20 02       SBCA   #$02
7C6C: 04          FCB    $04
7C6D: 14 19       ADDA   #$19
7C6F: 20 03       SBCA   #$03
7C71: 07          FCB    $07
7C72: 19 1F       ADCB   #$1F
7C74: 10 24       LDA    #$24
7C76: 15 23       ADDB   #$23
7C78: 24 08       ANDA   #$08
7C7A: 01          FCB    $01
7C7B: 02          FCB    $02
7C7C: 03          FCB    $03
7C7D: 04          FCB    $04
7C7E: 05          FCB    $05
7C7F: 06          FCB    $06
7C80: 07          FCB    $07
7C81: 08 42       LEAX   ,-?
7C83: 10 7B       LDA    #$7B
7C85: F0          FCB    $F0
7C86: 42 20 7B    LDX    #$207B
7C89: F4          FCB    $F4
7C8A: 42 14 7C    LDX    #$147C
7C8D: 00          FCB    $00
7C8E: 42 24 7C    LDX    #$247C
7C91: 00          FCB    $00
7C92: 42 54 7C    LDX    #$547C
7C95: 05          FCB    $05
7C96: 42 64 7C    LDX    #$647C
7C99: 05          FCB    $05
7C9A: 42 94 7C    LDX    #$947C
7C9D: 0B 42       LEAS   ,-?
7C9F: A4 7C 0B    RORW   [#$0B,PC]
7CA2: 42 D4 7C    LDX    #$D47C
7CA5: 0E 42       PULLS  A,U
7CA7: E4          FCB    $E4
7CA8: 7C 0E 43    LBVS   $8AEE
7CAB: 14 7C       ADDA   #$7C
7CAD: 13 43       LDB    ,--?
7CAF: 24 7C       ANDA   #$7C
7CB1: 13 43       LDB    ,--?
7CB3: 54 7C 19    ADDD   #$7C19
7CB6: 43 94 7B    LDX    <$7B
7CB9: E6          FCB    $E6
7CBA: 43 64 7C    LDX    #$7C,S
7CBD: 19 43       ADCB   #$43
7CBF: A4 7B       RORW   [,--PC]
7CC1: E6          FCB    $E6
7CC2: 45 10       LDY    ,?+
7CC4: 7C 1E 45    LBVS   $9B0C
7CC7: 90          TSTA
7CC8: 7C 24 43    LBVS   $A10E
7CCB: D4          FCB    $D4
7CCC: 7B E0 43    LBEQ   $5D12
7CCF: E4          FCB    $E4
7CD0: 7B E0 46    LBEQ   $5D19
7CD3: 10 7C       LDA    #$7C
7CD5: 3E 46       EXG    S,DP
7CD7: 90          TSTA
7CD8: 7C 47 45    LBVS   $C420
7CDB: E2          FCB    $E2
7CDC: 7C 62 46    LBVS   $DF25
7CDF: 22 7C 67    SBCA   [#$67,PC]
7CE2: 46 62 7C    LDU    #$627C
7CE5: 6C 40 D0    LBVC   $BDB8
7CE8: 7C 71 45    LBVS   $EE30
7CEB: A7 7C 79    ROLW   [#$79,PC]
7CEE: 45 19       LDY    [,?++]
7CF0: 45 99       LDY    [B,?]
7CF2: 46 19 46    LDU    #$1946
7CF5: 99          ASRA
7CF6: 42 1E 42    LDX    #$1E42
7CF9: 5E          FCB    $5E
7CFA: 42 9E 42    LDX    #$9E42
7CFD: DE          FCB    $DE
7CFE: 43 1E       LDX    [,?]
7D00: 43 5E       LDX    [,U]
7D02: 43 9E       LDX    [?,?]
7D04: 43 DE       LDX    [?,U]
7D06: 42 2E 42    LDX    #$2E42
7D09: 6E 42 AE    LBGE   $BFBA
7D0C: 42 EE 43    LDX    #$EE43
7D0F: 2E 43       EORA   ,--?
7D11: 6E 43 AE    LBGE   $C0C2
7D14: 43 EE       LDX    [?,S]
7D16: 45 E7       LDY    D,S
7D18: 45 E8       LDY    [A,S]
7D1A: 45 E9       LDY    [B,S]
7D1C: 45 EA       LDY    [?,S]
7D1E: 45 EB       LDY    [?,S]
7D20: 45 EC 45    LDY    [<$45]
7D23: ED          FCB    $ED
7D24: 45 EE       LDY    [?,S]
7D26: 46 67 46    LDU    #$6746
7D29: 68 46 69    LBRA   $C395
7D2C: 46 6A 46    LDU    #$6A46
7D2F: 27 46       ANDB   ,?
7D31: 28 46       BITA   #$46
7D33: 29 46       BITB   #$46
7D35: 2A 46       BITA   ,?
7D37: 2B 46       BITB   ,?
7D39: 2C 46       EORA   #$46
7D3B: 2D 46       EORB   #$46
7D3D: 2E 7D 64 7D EORA   [#$647D,PC]
7D41: 5A 7D 50 7D STY    [#$507D,PC]
7D45: 46 26 15    LDU    #$2615
7D48: 22 29       SBCA   [,X++]
7D4A: 10 18       LDA    #$18
7D4C: 11 22       LDB    #$22
7D4E: 14 10       ADDA   #$10
7D50: 10 10       LDA    #$10
7D52: 10 18       LDA    #$18
7D54: 11 22       LDB    #$22
7D56: 14 10       ADDA   #$10
7D58: 10 10       LDA    #$10
7D5A: 10 10       LDA    #$10
7D5C: 1E 1F 22 1D SUBA   [$221D]
7D60: 11 1C       LDB    #$1C
7D62: 10 10       LDA    #$10
7D64: 10 10       LDA    #$10
7D66: 10 15       LDA    #$15
7D68: 11 23       LDB    #$23
7D6A: 29 10       BITB   #$10
7D6C: 10 10       LDA    #$10
7D6E: 1F 1E       SUBB   [,?]
7D70: 10 10       LDA    #$10
7D72: 1F 16       SUBB   ,?
7D74: 16 10       ADDA   ,?+
7D76: 1E 1F 22 1D SUBA   [$221D]
7D7A: 11 1C       LDB    #$1C
7D7C: 10 10       LDA    #$10
7D7E: 16 1C 19    ADDA   [#$19,?]
7D81: 20 20       SBCA   #$20
7D83: 15 14       ADDB   #$14
7D85: 10 17       LDA    #$17
7D87: 11 1D       LDB    #$1D
7D89: 15 24       ADDB   #$24
7D8B: 15 23       ADDB   #$23
7D8D: 24 13       ANDA   #$13
7D8F: 1F 19       SUBB   [,?++]
7D91: 1E 10       SUBA   ,?+
7D93: 10 20       LDA    #$20
7D95: 1C 11       SUBA   #$11
7D97: 29 10       BITB   #$10
7D99: 10 1E       LDA    #$1E
7D9B: 1F 24 10    SUBB   #$10,X
7D9E: 25 23       ANDB   #$23
7DA0: 15 10       ADDB   #$10
7DA2: 10 10       LDA    #$10
7DA4: 10 10       LDA    #$10
7DA6: 10 10       LDA    #$10
7DA8: 16 22       ADDA   ,-X
7DAA: 15 15       ADDB   #$15
7DAC: 10 20       LDA    #$20
7DAE: 1C 11       SUBA   #$11
7DB0: 29 10       BITB   #$10
7DB2: 10 10       LDA    #$10
7DB4: 10 10       LDA    #$10
7DB6: 01          FCB    $01
7DB7: 01          FCB    $01
7DB8: 01          FCB    $01
7DB9: 02          FCB    $02
7DBA: 01          FCB    $01
7DBB: 03          FCB    $03
7DBC: 01          FCB    $01
7DBD: 04          FCB    $04
7DBE: 01          FCB    $01
7DBF: 05          FCB    $05
7DC0: 01          FCB    $01
7DC1: 06          FCB    $06
7DC2: 01          FCB    $01
7DC3: 07          FCB    $07
7DC4: 02          FCB    $02
7DC5: 01          FCB    $01
7DC6: 02          FCB    $02
7DC7: 03          FCB    $03
7DC8: 02          FCB    $02
7DC9: 05          FCB    $05
7DCA: 03          FCB    $03
7DCB: 01          FCB    $01
7DCC: 03          FCB    $03
7DCD: 02          FCB    $02
7DCE: 03          FCB    $03
7DCF: 04          FCB    $04
7DD0: 04          FCB    $04
7DD1: 01          FCB    $01
7DD2: 04          FCB    $04
7DD3: 03          FCB    $03
7DD4: FF          FCB    $FF
7DD5: FF          FCB    $FF
7DD6: 40 D2 7E    LDD    #$D27E
7DD9: 03          FCB    $03
7DDA: 06          FCB    $06
7DDB: 41 52       LDD    ,-U
7DDD: 7E 21 0C    LBLT   $9EEC
7DE0: 42 52 7E    LDX    #$527E
7DE3: 39 0C 43    SETLN  [#$43,?]
7DE6: 92 7E       TST    [,PC]
7DE8: 0F 09       PULLU  CC,DP
7DEA: 44 52 7E    LDY    #$527E
7DED: 51 08       CMPU   [,?+]
7DEF: 45 12       LDY    ,-?
7DF1: 7E 61 07    LBLT   $DEFB
7DF4: 45 D2       LDY    ?,U
7DF6: 7E 6F 09    LBLT   $ED02
7DF9: 46 92 7E    LDU    #$927E
7DFC: 81          CLRB
7DFD: 02          FCB    $02
7DFE: 00          FCB    $00
7DFF: 00          FCB    $00
7E00: 00          FCB    $00
7E01: 00          FCB    $00
7E02: 00          FCB    $00
7E03: 14 19       ADDA   #$19
7E05: 20 10       SBCA   #$10
7E07: 23 15 24 24 SBCB   #$2424,?
7E0B: 19 1E       ADCB   #$1E
7E0D: 17 10       ADDB   ,?+
7E0F: 1E 25 1D 12 SUBA   #$1D12,X
7E13: 15 22       ADDB   #$22
7E15: 10 1F       LDA    #$1F
7E17: 16 10       ADDA   ,?+
7E19: 20 1C       SBCA   #$1C
7E1B: 11 29       LDB    #$29
7E1D: 15 22       ADDB   #$22
7E1F: 23 10       SBCB   ,?+
7E21: 13 1F 19 1E LDB    [$191E]
7E25: 10 23       LDA    #$23
7E27: 27 19       ANDB   [,?++]
7E29: 24 13       ANDA   #$13
7E2B: 18 10       ADCA   #$10
7E2D: 23 15 24 24 SBCB   #$2424,?
7E31: 19 1E       ADCB   #$1E
7E33: 17 10       ADDB   ,?+
7E35: 1E 1F 0D 01 SUBA   [$0D01]
7E39: 13 1F 19 1E LDB    [$191E]
7E3D: 10 23       LDA    #$23
7E3F: 27 19       ANDB   [,?++]
7E41: 24 13       ANDA   #$13
7E43: 18 10       ADCA   #$10
7E45: 23 15 24 24 SBCB   #$2424,?
7E49: 19 1E       ADCB   #$1E
7E4B: 17 10       ADDB   ,?+
7E4D: 1E 1F 0D 02 SUBA   [$0D02]
7E51: 17 11       ADDB   ,?++
7E53: 1D 15       SUBB   #$15
7E55: 10 14       LDA    #$14
7E57: 19 16       ADCB   #$16
7E59: 16 19       ADDA   [,?++]
7E5B: 13 25 1C 24 LDB    #$1C24,X
7E5F: 29 10       BITB   #$10
7E61: 23 1F 25 1E SBCB   [$251E]
7E65: 14 10       ADDA   #$10
7E67: 19 1E       ADCB   #$1E
7E69: 10 14       LDA    #$14
7E6B: 15 1D       ADDB   #$1D
7E6D: 1F 10       SUBB   ,?+
7E6F: 26 19       ANDA   [,?++]
7E71: 14 15       ADDA   #$15
7E73: 1F 10       SUBB   ,?+
7E75: 23 13       SBCB   ,--?
7E77: 22 15 15 1E SBCA   #$151E,?
7E7B: 10 16       LDA    #$16
7E7D: 1C 19       SUBA   #$19
7E7F: 20 10       SBCA   #$10
7E81: 1D 1F       SUBB   #$1F
7E83: 14 15       ADDA   #$15
7E85: 04          FCB    $04
7E86: 05          FCB    $05
7E87: 06          FCB    $06
7E88: 07          FCB    $07
7E89: 08 0A       LEAX   [,-?]
7E8B: 0C 50       PUSHS  U,X
7E8D: 51 52       CMPU   ,-U
7E8F: 53 54 55    CMPS   #$55,U
7E92: 56 57 58    SUBD   #$5758
7E95: 5A 5B       STY    [,--U]
7E97: 5C 5D 5E 5F STS    [#$5E5F,U]
7E9B: 60 61       BRA    $7EFE
7E9D: 62 63       BCC    $7F02
7E9F: 64 65       BVC    $7F06
7EA1: 66 67       BGE    $7F0A
7EA3: 68 69 6A    LBRA   $E810
7EA6: 6B 6C 6D    LBNE   $EB16
7EA9: 6F 70 71    LBGT   $EF1D
7EAC: 72 73       BCS    $7F21
7EAE: 74 75       BVS    $7F25
7EB0: 76 77       BLT    $7F29
7EB2: 78 79 7B    LBRN   $F830
7EB5: 7C 7D 7E    LBVS   $FC36
7EB8: 80          CLRA
7EB9: 81          CLRB
7EBA: 82 83       CLR    ?,?
7EBC: 84          COMB
7EBD: 85 86       COM    ?,?
7EBF: 87          NEGB
7EC0: 88 8A       NEG    [?,?]
7EC2: 8B 8C 8D    INC    [<$8D]
7EC5: 8E 8F       DEC    [D,?]
7EC7: 90          TSTA
7EC8: 91          TSTB
7EC9: 92 FF       TST    [D,PC]
7ECB: 00          FCB    $00
7ECC: 6F 6F 6F    LBGT   $EE3E
7ECF: 6F 13 1F    LBGT   $91F1
7ED2: 19 1E       ADCB   #$1E
7ED4: 10 13       LDA    #$13
7ED6: 1F 25 1E 24 SUBB   #$1E24,X
7EDA: 15 22       ADDB   #$22
7EDC: 10 13       LDA    #$13
7EDE: 18 15       ADCA   #$15
7EE0: 13 1B       LDB    [,--?]
7EE2: 23 1F 25 1E SBCB   [$251E]
7EE6: 14 10       ADDA   #$10
7EE8: 13 18       LDB    [,?+]
7EEA: 15 13       ADDB   #$13
7EEC: 1B 10       ADCB   ,?+
7EEE: 5F          FCB    $5F
7EEF: 52 4D 4E    CMPS   #$4D4E
7EF2: 58 6F 4C 51 STD    [$4C51]
7EF6: 4A 5B 4A    CMPD   #$5B4A
7EF9: 4C 5D 4E    CMPX   #$5D4E
7EFC: 5B 6F 5B 58 STU    [$5B58]
7F00: 56 6F 4C    SUBD   #$6F4C
7F03: 51 4E       CMPU   [,?]
7F05: 4C 54 13    CMPX   #$5413
7F08: 1F 1C 1F    SUBB   [#$1F,?]
7F0B: 22 10       SBCA   ,?+
7F0D: 13 18       LDB    [,?+]
7F0F: 15 13       ADDB   #$13
7F11: 1B 10       ADCB   ,?+
7F13: 1F 12       SUBB   ,-?
7F15: 1A 15 13 24 ADCA   #$1324,?
7F19: 10 13       LDA    #$13
7F1B: 18 11       ADCA   #$11
7F1D: 22 11       SBCA   ,?++
7F1F: 13 24 15    LDB    #$15,X
7F22: 22 10       SBCA   ,?+
7F24: 22 1F 1D 10 SBCA   [$1D10]
7F28: 13 18       LDB    [,?+]
7F2A: 15 13       ADDB   #$13
7F2C: 1B 08       ADCB   [,?+]
7F2E: 02          FCB    $02
7F2F: 01          FCB    $01
7F30: 1B 00       ADCB   ,?+
7F32: 04          FCB    $04
7F33: 08 02       LEAX   ,-?
7F35: 01          FCB    $01
7F36: 1B 00       ADCB   ,?+
7F38: 05          FCB    $05
7F39: 7F 3D 7F    LBLE   $BCBB
7F3C: 41 12       LDD    ,-?
7F3E: 11 14       LDB    #$14
7F40: 10 1F       LDA    #$1F
7F42: 0D 1B       PUSHU  X,DP,A,CC
7F44: 0D 7F       PUSHU  S,Y,X,DP,D,CC
7F46: 49 7F 4D 4B LDS    [$4D4B]
7F4A: 4A 4D 6F    CMPD   #$4D6F
7F4D: 58 68       STD    [,S+]
7F4F: 54 68 48    ADDD   #$6848
7F52: 42 41 54    LDX    #$4154
7F55: 40 46 48    LDD    #$4648
7F58: 42 41 54    LDX    #$4154
7F5B: 40 47 14    LDD    #$4714
7F5E: B2          SEX
7F5F: 01          FCB    $01
7F60: AE          NOP
7F61: 01          FCB    $01
7F62: 4F 03       CMPY   ,--?
7F64: 6E 02 4F    LBGE   $81B6
7F67: 02          FCB    $02
7F68: 35 0B       CMPB   #$0B
7F6A: F4          FCB    $F4
7F6B: 1D 25       SUBB   #$25
7F6D: 02          FCB    $02
7F6E: A0          ROLA
7F6F: 08 DB       LEAX   [?,U]
7F71: 11 88       LDB    #$88
7F73: 19 C6       ADCB   #$C6
7F75: 1F 0B       SUBB   [,--?]
7F77: 1D D7       SUBB   #$D7
7F79: 12 A0       LDA    A,X
7F7B: F3          FCB    $F3
7F7C: 3B 2E       STB    [,X]
7F7E: AD A8       DXJNZ  $7F28
7F80: 25 12       ANDB   #$12
7F82: 3D 42       ORCC   #$42
7F84: F7          FCB    $F7
7F85: 45 98       LDY    [A,?]
7F87: 60 10       BRA    $7F99
7F89: 60 24       BRA    $7FAF
7F8B: 60 29       BRA    $7FB6
7F8D: 60 2E       BRA    $7FBD
7F8F: 60 33       BRA    $7FC4
7F91: 60 38       BRA    $7FCB
7F93: 60 3D       BRA    $7FD2
7F95: 60 42       BRA    $7FD9
7F97: 60 47       BRA    $7FE0
7F99: 61 01       BHI    $7F9C
7F9B: 60 70       BRA    $800D
7F9D: 60 4C       BRA    $7FEB
7F9F: 61 12       BHI    $7FB3
7FA1: 61 FF       BHI    $7FA2
7FA3: 60 F3       BRA    $7F98
7FA5: 60 9F       BRA    $7F46
7FA7: 60 6D       BRA    $8016
7FA9: FF          FCB    $FF
7FAA: DE          FCB    $DE
7FAB: 62 A8       BCC    $7F55
7FAD: 62 D1       BCC    $7F80
7FAF: 60 F3       BRA    $7FA4
7FB1: 60 9F       BRA    $7F52
7FB3: 60 70       BRA    $8025
7FB5: 63 4D       BNE    $8004
7FB7: 60 F3       BRA    $7FAC
7FB9: 60 9F       BRA    $7F5A
7FBB: 60 6D       BRA    $802A
7FBD: 63 84       BNE    $7F43
7FBF: 63 9C       BNE    $7F5D
7FC1: 60 F3       BRA    $7FB6
7FC3: 60 9F       BRA    $7F64
7FC5: 60 70       BRA    $8037
7FC7: 64 0B       BVC    $7FD4
7FC9: 60 F0       BRA    $7FBB
7FCB: 60 9C       BRA    $7F69
7FCD: 60 70       BRA    $803F
7FCF: 64 8E       BVC    $7F5F
7FD1: 64 C6       BVC    $7F99
7FD3: 64 F3       BVC    $7FC8
7FD5: 65 1C       BPL    $7FF3
7FD7: 60 9F       BRA    $7F78
7FD9: 60 70       BRA    $804B
7FDB: 65 3F       BPL    $801C
7FDD: 65 63       BPL    $8042
7FDF: 60 B1       BRA    $7F92
7FE1: 60 C7       BRA    $7FAA
7FE3: 60 9F       BRA    $7F84
7FE5: 60 70       BRA    $8057
7FE7: 65 E5       BPL    $7FCE
7FE9: 65 FC       BPL    $7FE7
7FEB: 60 9F       BRA    $7F8C
7FED: 00          FCB    $00
7FEE: 01          FCB    $01
7FEF: 02          FCB    $02
7FF0: 03          FCB    $03
7FF1: 04          FCB    $04
7FF2: 05          FCB    $05
7FF3: 06          FCB    $06
7FF4: 07          FCB    $07
7FF5: 08 09       LEAX   [,?++]
7FF7: 0A 0F 14 19 LEAU   [$1419]
7FFB: 1E 23       SUBA   ,--X
7FFD: 28 2D       BITA   #$2D
7FFF: 32 10       ORA    ,?+
