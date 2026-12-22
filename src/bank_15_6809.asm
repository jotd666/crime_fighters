6000: 14 04       ADDA   #$04
6002: 24 07       ANDA   #$07
6004: 3A 34 23    STA    #$23,Y
6007: 68 01 20    LBRA   $612A
600A: 42 09 C0    LDX    #$09C0
600D: 12 25 FF 40 LDA    #$-00C0,X
6011: 32 24 80    ORA    #$-80,X
6014: 32 24 C0    ORA    #$-40,X
6017: 32 24 00    ORA    #$00,X
601A: 63 13       BNE    $602F
601C: 3A 34 21    STA    #$21,Y
601F: 3A 34 36    STA    #$36,Y
6022: 81          CLRB
6023: 58 34 0B    STD    #$0B,Y
6026: 58 34 10    STD    #$10,Y
6029: 58 34 14    STD    #$14,Y
602C: 0E 10       PULLS  X
602E: 8F          RTS
602F: 40 03 FF    LDD    #$03FF
6032: 58 C4 AB    STD    <$AB
6035: 3A C4 AD    STA    <$AD
6038: 12 24 00    LDA    #$00,X
603B: 73 3E       BEQ    $607B
603D: 41 34 0D    LDD    #$0D,Y
6040: 57 24 0D    SUBD   #$0D,X
6043: 65 05       BPL    $604A
6045: 83          COMA
6046: 84          COMB
6047: 54 00 01    ADDD   #$0001
604A: 9D          ASLB
604B: A0          ROLA
604C: 58 C4 AE    STD    <$AE
604F: 41 34 08    LDD    #$08,Y
6052: 57 24 08    SUBD   #$08,X
6055: 65 05       BPL    $605C
6057: 83          COMA
6058: 84          COMB
6059: 54 00 01    ADDD   #$0001
605C: 55 C4 AE    ADDD   <$AE
605F: 4B C4 AC    CMPD   <$AC
6062: 62 17       BCC    $607B
6064: 58 C4 AC    STD    <$AC
6067: 57 C4 AE    SUBD   <$AE
606A: 58 C4 B6    STD    <$B6
606D: 41 C4 AE    LDD    <$AE
6070: 99          ASRA
6071: 97          RORB
6072: 58 C4 B8    STD    <$B8
6075: 13 C4 AB    LDB    <$AB
6078: 3B C4 AA    STB    <$AA
607B: 08 24 C0    LEAX   #$-40,X
607E: 8E C4 AB    DEC    <$AB
6081: 65 B5       BPL    $6038
6083: 08 24 40    LEAX   #$40,X
6086: 13 C4 AA    LDB    <$AA
6089: 80          CLRA
608A: 97          RORB
608B: 97          RORB
608C: 97          RORB
608D: B0          ABX
608E: 8F          RTS
608F: 41 C4 B8    LDD    <$B8
6092: 4A 00 04    CMPD   #$0004
6095: 61 0C       BHI    $60A3
6097: 41 34 08    LDD    #$08,Y
609A: 56 00 80    SUBD   #$0080
609D: 4A 01 00    CMPD   #$0100
60A0: 79 01 11    LBLS   $61B4
60A3: 41 C4 B6    LDD    <$B6
60A6: 4A 00 17    CMPD   #$0017
60A9: 71 1B       BLS    $60C6
60AB: 41 C4 B8    LDD    <$B8
60AE: 4A 00 04    CMPD   #$0004
60B1: 71 13       BLS    $60C6
60B3: 12 34 24    LDA    #$24,Y
60B6: 75 0E       BMI    $60C6
60B8: AB 03 72    LBSR   $642D
60BB: 13 34 3B    LDB    #$3B,Y
60BE: 65 75       BPL    $6135
60C0: 3B 34 24    STB    #$24,Y
60C3: 68 00 80    LBRA   $6146
60C6: 40 00 03    LDD    #$0003
60C9: 58 C4 AA    STD    <$AA
60CC: 41 24 0D    LDD    #$0D,X
60CF: 57 34 0D    SUBD   #$0D,Y
60D2: 65 08       BPL    $60DC
60D4: 8B C4 AA    INC    <$AA
60D7: 83          COMA
60D8: 84          COMB
60D9: 54 00 01    ADDD   #$0001
60DC: 4A 00 14    CMPD   #$0014
60DF: 61 11       BHI    $60F2
60E1: 8E C4 AB    DEC    <$AB
60E4: 35 0C       CMPB   #$0C
60E6: 61 0A       BHI    $60F2
60E8: 8E C4 AB    DEC    <$AB
60EB: 35 04       CMPB   #$04
60ED: 61 03       BHI    $60F2
60EF: 8E C4 AB    DEC    <$AB
60F2: 12 34 07    LDA    #$07,Y
60F5: 95 C4 AA    LSR    <$AA
60F8: A0          ROLA
60F9: 9C          ASLA
60FA: 9C          ASLA
60FB: 32 C4 AB    ORA    <$AB
60FE: 46 FC CD    LDU    #$FCCD
6101: 12 D0       LDA    A,U
6103: 95 C4 AB    LSR    <$AB
6106: 62 22       BCC    $612A
6108: 3A C4 AA    STA    <$AA
610B: 41 C4 B6    LDD    <$B6
610E: 95 C4 AB    LSR    <$AB
6111: 72 07       BCS    $611A
6113: 4A 00 17    CMPD   #$0017
6116: 71 07       BLS    $611F
6118: 60 0D       BRA    $6127
611A: 4A 00 40    CMPD   #$0040
611D: 71 08       BLS    $6127
611F: 12 C4 AA    LDA    <$AA
6122: 89          INCA
6123: 24 04       ANDA   #$04
6125: 60 03       BRA    $612A
6127: 12 C4 AA    LDA    <$AA
612A: AB 03 00    LBSR   $642D
612D: 3A 34 24    STA    #$24,Y
6130: 13 34 3B    LDB    #$3B,Y
6133: 75 11       BMI    $6146
6135: AB 03 1B    LBSR   $6453
6138: AB 02 F2    LBSR   $642D
613B: 13 34 3B    LDB    #$3B,Y
613E: 75 06       BMI    $6146
6140: 3A 34 24    STA    #$24,Y
6143: AB 03 0D    LBSR   $6453
6146: 13 34 33    LDB    #$33,Y
6149: 35 0E       CMPB   #$0E
614B: 73 47       BEQ    $6194
614D: 82 C4 AA    CLR    <$AA
6150: 09 34 10    LEAY   #$10,Y
6153: 9C          ASLA
6154: 46 FC DD    LDU    #$FCDD
6157: 41 D0       LDD    A,U
6159: 3A C4 AC    STA    <$AC
615C: 12 07 05 26 LDA    $0526
6160: 9C          ASLA
6161: 9C          ASLA
6162: 14 34       ADDA   #$34
6164: 3A C4 AB    STA    <$AB
6167: 82 C4 AD    CLR    <$AD
616A: 91          TSTB
616B: 65 04       BPL    $6171
616D: 3B C4 AD    STB    <$AD
6170: 87          NEGB
6171: B3          MUL
6172: 99          ASRA
6173: 97          RORB
6174: 99          ASRA
6175: 97          RORB
6176: 99          ASRA
6177: 97          RORB
6178: 99          ASRA
6179: 97          RORB
617A: 92 C4 AD    TST    <$AD
617D: 73 05       BEQ    $6184
617F: 83          COMA
6180: 84          COMB
6181: 54 00 01    ADDD   #$0001
6184: 58 36       STD    ,Y
6186: 09 34 FB    LEAY   #$-05,Y
6189: 41 C4 AB    LDD    <$AB
618C: 85 C4 AA    COM    <$AA
618F: 63 D6       BNE    $6167
6191: 09 34 FA    LEAY   #$-06,Y
6194: 12 34 02    LDA    #$02,Y
6197: 34 11       CMPA   #$11
6199: 73 09       BEQ    $61A4
619B: 34 10       CMPA   #$10
619D: 73 05       BEQ    $61A4
619F: 10 FF       LDA    #$FF
61A1: 3A 34 03    STA    #$03,Y
61A4: 41 34 0D    LDD    #$0D,Y
61A7: 4B 24 0D    CMPD   #$0D,X
61AA: 10 10       LDA    #$10
61AC: 62 02       BCC    $61B0
61AE: 10 11       LDA    #$11
61B0: 3A 34 02    STA    #$02,Y
61B3: 8F          RTS
61B4: 12 34 20    LDA    #$20,Y
61B7: 8C          DECA
61B8: 63 0D       BNE    $61C7
61BA: 81          CLRB
61BB: 58 34 0B    STD    #$0B,Y
61BE: 58 34 10    STD    #$10,Y
61C1: 10 02       LDA    #$02
61C3: 3A 34 22    STA    #$22,Y
61C6: 8F          RTS
61C7: 12 34 33    LDA    #$33,Y
61CA: 34 0E       CMPA   #$0E
61CC: 63 05       BNE    $61D3
61CE: 40 00 30    LDD    #$0030
61D1: 60 0A       BRA    $61DD
61D3: 1C 12       SUBA   #$12
61D5: 32 34 18    ORA    #$18,Y
61D8: 63 09       BNE    $61E3
61DA: 40 00 50    LDD    #$0050
61DD: 4B C4 B6    CMPD   <$B6
61E0: 7A FE C0    LBCS   $60A3
61E3: 46 6B C1    LDU    #$6BC1
61E6: 13 34 33    LDB    #$33,Y
61E9: 9D          ASLB
61EA: 9D          ASLB
61EB: 17 34 33    ADDB   #$33,Y
61EE: 80          CLRA
61EF: 9D          ASLB
61F0: A0          ROLA
61F1: 0A D7       LEAU   D,U
61F3: 41 C4 B6    LDD    <$B6
61F6: 4A 00 17    CMPD   #$0017
61F9: 71 49       BLS    $6244
61FB: 12 34 33    LDA    #$33,Y
61FE: 34 19       CMPA   #$19
6200: 73 24       BEQ    $6226
6202: 34 0A       CMPA   #$0A
6204: 63 3A       BNE    $6240
6206: 12 34 27    LDA    #$27,Y
6209: 63 14       BNE    $621F
620B: 12 24 3C    LDA    #$3C,X
620E: 34 01       CMPA   #$01
6210: 69 FE 90    LBHI   $60A3
6213: 12 34 34    LDA    #$34,Y
6216: 24 0F       ANDA   #$0F
6218: 34 03       CMPA   #$03
621A: 73 24       BEQ    $6240
621C: 68 FE 84    LBRA   $60A3
621F: 10 02       LDA    #$02
6221: 3A 34 27    STA    #$27,Y
6224: 60 1A       BRA    $6240
6226: 10 08       LDA    #$08
6228: 1E C4 C5    SUBA   <$C5
622B: 3A C4 AA    STA    <$AA
622E: 12 C4 11    LDA    <$11
6231: A0          ROLA
6232: A0          ROLA
6233: A0          ROLA
6234: A0          ROLA
6235: 16 34 34    ADDA   #$34,Y
6238: 24 07       ANDA   #$07
623A: 36 C4 AA    CMPA   <$AA
623D: 7A FE 63    LBCS   $60A3
6240: 10 08       LDA    #$08
6242: 60 1E       BRA    $6262
6244: 4A 00 14    CMPD   #$0014
6247: 71 04       BLS    $624D
6249: 10 06       LDA    #$06
624B: 60 15       BRA    $6262
624D: 4A 00 04    CMPD   #$0004
6250: 71 04       BLS    $6256
6252: 10 04       LDA    #$04
6254: 60 0C       BRA    $6262
6256: 82 34 27    CLR    #$27,Y
6259: 12 24 3C    LDA    #$3C,X
625C: 1C 02       SUBA   #$02
625E: 73 02       BEQ    $6262
6260: 10 02       LDA    #$02
6262: 13 34 27    LDB    #$27,Y
6265: 8D          DECB
6266: 65 2E       BPL    $6296
6268: 82 34 27    CLR    #$27,Y
626B: 0A D0       LEAU   A,U
626D: 13 56       LDB    ,U
626F: 65 12       BPL    $6283
6271: 12 54 01    LDA    #$01,U
6274: 7B FE 2C    LBEQ   $60A3
6277: 58 34 22    STD    #$22,Y
627A: 80          CLRA
627B: 81          CLRB
627C: 58 34 0B    STD    #$0B,Y
627F: 58 34 10    STD    #$10,Y
6282: 8F          RTS
6283: 8B 34 2C    INC    #$2C,Y
6286: 17 34 2C    ADDB   #$2C,Y
6289: 37 54 01    CMPB   #$01,U
628C: 71 05       BLS    $6293
628E: 82 34 2C    CLR    #$2C,Y
6291: 13 56       LDB    ,U
6293: 3B 34 25    STB    #$25,Y
6296: 80          CLRA
6297: 81          CLRB
6298: 58 34 10    STD    #$10,Y
629B: 58 34 0B    STD    #$0B,Y
629E: 58 34 14    STD    #$14,Y
62A1: 58 34 12    STD    #$12,Y
62A4: 3E 32       EXG    X,Y
62A6: AB E6 9F    LBSR   $4948
62A9: 3E 32       EXG    X,Y
62AB: 12 34 3B    LDA    #$3B,Y
62AE: 75 03       BMI    $62B3
62B0: 68 FD F0    LBRA   $60A3
62B3: 46 6C C5    LDU    #$6CC5
62B6: 12 34 33    LDA    #$33,Y
62B9: 9C          ASLA
62BA: 47 D0       LDU    A,U
62BC: 41 51       LDD    ,U++
62BE: 58 C4 AA    STD    <$AA
62C1: 12 34 25    LDA    #$25,Y
62C4: 9C          ASLA
62C5: 16 34 25    ADDA   #$25,Y
62C8: 9C          ASLA
62C9: 16 34 27    ADDA   #$27,Y
62CC: 16 34 27    ADDA   #$27,Y
62CF: 0A D0       LEAU   A,U
62D1: 41 51       LDD    ,U++
62D3: 65 05       BPL    $62DA
62D5: 3A 34 27    STA    #$27,Y
62D8: 60 F7       BRA    $62D1
62DA: 3B 34 38    STB    #$38,Y
62DD: 11 FF       LDB    #$FF
62DF: 58 34 02    STD    #$02,Y
62E2: 87          NEGB
62E3: 3B 34 35    STB    #$35,Y
62E6: 12 34 33    LDA    #$33,Y
62E9: 34 10       CMPA   #$10
62EB: 79 00 7D    LBLS   $636B
62EE: 11 7F       LDB    #$7F
62F0: 3B 34 30    STB    #$30,Y
62F3: 82 34 31    CLR    #$31,Y
62F6: 13 34 02    LDB    #$02,Y
62F9: 34 1A       CMPA   #$1A
62FB: 63 10       BNE    $630D
62FD: 13 C4 D4    LDB    <$D4
6300: 35 02       CMPB   #$02
6302: 69 01 0C    LBHI   $6411
6305: 10 30       LDA    #$30
6307: 3A 34 22    STA    #$22,Y
630A: 68 01 0E    LBRA   $641B
630D: 34 19       CMPA   #$19
630F: 63 0E       BNE    $631F
6311: 35 15       CMPB   #$15
6313: 6B 00 FB    LBNE   $6411
6316: 40 FF FF    LDD    #$FFFF
6319: 58 34 30    STD    #$30,Y
631C: 68 00 F2    LBRA   $6411
631F: 34 17       CMPA   #$17
6321: 63 13       BNE    $6336
6323: 41 C4 10    LDD    <$10
6326: 93          LSRA
6327: 97          RORB
6328: 93          LSRA
6329: 97          RORB
632A: 37 34 20    CMPB   #$20,Y
632D: 11 04       LDB    #$04
632F: 6A 00 E6    LBCC   $6418
6332: 81          CLRB
6333: 68 00 E2    LBRA   $6418
6336: 34 16       CMPA   #$16
6338: 63 12       BNE    $634C
633A: 35 13       CMPB   #$13
633C: 6B 00 0D    LBNE   $634C
633F: 46 03 98    LDU    #$0398
6342: 81          CLRB
6343: 12 34 07    LDA    #$07,Y
6346: 9C          ASLA
6347: 8C          DECA
6348: 86          NEGA
6349: 68 00 96    LBRA   $63E2
634C: 34 14       CMPA   #$14
634E: 63 08       BNE    $6358
6350: 10 28       LDA    #$28
6352: 3A 34 30    STA    #$30,Y
6355: 68 00 B9    LBRA   $6411
6358: 81          CLRB
6359: 34 12       CMPA   #$12
635B: 7B 00 BA    LBEQ   $6418
635E: 34 11       CMPA   #$11
6360: 6B 00 AE    LBNE   $6411
6363: 12 34 38    LDA    #$38,Y
6366: 73 3B       BEQ    $63A3
6368: 68 00 AD    LBRA   $6418
636B: 13 34 02    LDB    #$02,Y
636E: 4A 0E 14    CMPD   #$0E14
6371: 63 0B       BNE    $637E
6373: 82 34 3C    CLR    #$3C,Y
6376: 40 03 98    LDD    #$0398
6379: 58 34 14    STD    #$14,Y
637C: 60 2E       BRA    $63AC
637E: 34 0C       CMPA   #$0C
6380: 63 10       BNE    $6392
6382: 35 19       CMPB   #$19
6384: 73 30       BEQ    $63B6
6386: 35 1A       CMPB   #$1A
6388: 73 4C       BEQ    $63D6
638A: 1D 17       SUBB   #$17
638C: 73 40       BEQ    $63CE
638E: 81          CLRB
638F: 68 00 86    LBRA   $6418
6392: 4A 0A 17    CMPD   #$0A17
6395: 73 15       BEQ    $63AC
6397: 13 34 38    LDB    #$38,Y
639A: 73 07       BEQ    $63A3
639C: 56 0A 06    SUBD   #$0A06
639F: 63 70       BNE    $6411
63A1: 60 75       BRA    $6418
63A3: 12 24 07    LDA    #$07,X
63A6: 3A 34 07    STA    #$07,Y
63A9: 68 00 6C    LBRA   $6418
63AC: 10 FE       LDA    #$FE
63AE: 13 34 07    LDB    #$07,Y
63B1: 63 35       BNE    $63E8
63B3: 86          NEGA
63B4: 60 32       BRA    $63E8
63B6: 46 03 98    LDU    #$0398
63B9: 81          CLRB
63BA: 12 34 07    LDA    #$07,Y
63BD: 2E 24 07    EORA   #$07,X
63C0: 2C 01       EORA   #$01
63C2: 73 1E       BEQ    $63E2
63C4: 11 20       LDB    #$20
63C6: 92 34 07    TST    #$07,Y
63C9: 73 17       BEQ    $63E2
63CB: 83          COMA
63CC: 60 13       BRA    $63E1
63CE: 46 02 56    LDU    #$0256
63D1: 5B 34 14    STU    #$14,Y
63D4: 60 42       BRA    $6418
63D6: 46 04 50    LDU    #$0450
63D9: 11 EB       LDB    #$EB
63DB: 12 34 07    LDA    #$07,Y
63DE: 73 02       BEQ    $63E2
63E0: 86          NEGA
63E1: 87          NEGB
63E2: 5B 34 14    STU    #$14,Y
63E5: 3B 34 0C    STB    #$0C,Y
63E8: 3A 34 0B    STA    #$0B,Y
63EB: 0C 10       PUSHS  X
63ED: 08 36       LEAX   ,Y
63EF: AB E5 56    LBSR   $4948
63F2: 09 26       LEAY   ,X
63F4: 0E 10       PULLS  X
63F6: 11 FF       LDB    #$FF
63F8: 1F 34 3B    SUBB   #$3B,Y
63FB: 73 1B       BEQ    $6418
63FD: 3B 34 2B    STB    #$2B,Y
6400: 3B 34 2A    STB    #$2A,Y
6403: 80          CLRA
6404: 81          CLRB
6405: 3A 34 35    STA    #$35,Y
6408: 58 34 14    STD    #$14,Y
640B: AB FB FC    LBSR   $600A
640E: 68 FC 92    LBRA   $60A3
6411: 11 09       LDB    #$09
6413: 1F 07 05 26 SUBB   $0526
6417: 9D          ASLB
6418: 3B 34 21    STB    #$21,Y
641B: 10 30       LDA    #$30
641D: 3A 34 26    STA    #$26,Y
6420: 47 C4 AA    LDU    <$AA
6423: 12 34 38    LDA    #$38,Y
6426: 9C          ASLA
6427: 41 D0       LDD    A,U
6429: 58 34 2A    STD    #$2A,Y
642C: 8F          RTS
642D: 0C 12       PUSHS  X,A
642F: 08 36       LEAX   ,Y
6431: 46 FC DD    LDU    #$FCDD
6434: 9C          ASLA
6435: 0A D0       LEAU   A,U
6437: 13 56       LDB    ,U
6439: B2          SEX
643A: 9D          ASLB
643B: 9D          ASLB
643C: A0          ROLA
643D: 9D          ASLB
643E: A0          ROLA
643F: 58 24 0B    STD    #$0B,X
6442: 13 54 01    LDB    #$01,U
6445: B2          SEX
6446: 9D          ASLB
6447: 9D          ASLB
6448: A0          ROLA
6449: 9D          ASLB
644A: A0          ROLA
644B: 58 24 10    STD    #$10,X
644E: AB E4 3F    LBSR   $4890
6451: 0E 92       PULLS  A,X,PC
6453: 25 03       ANDB   #$03
6455: 63 30       BNE    $6487
6457: 12 34 07    LDA    #$07,Y
645A: 13 34 22    LDB    #$22,Y
645D: 63 21       BNE    $6480
645F: 13 C4 B6    LDB    <$B6
6462: 63 1E       BNE    $6482
6464: 13 C4 B7    LDB    <$B7
6467: 35 17       CMPB   #$17
6469: 61 17       BHI    $6482
646B: 46 FC EB    LDU    #$FCEB
646E: 13 C4 D4    LDB    <$D4
6471: 9D          ASLB
6472: 0A D1       LEAU   B,U
6474: 13 34 0E    LDB    #$0E,Y
6477: 37 56       CMPB   ,U
6479: 72 07       BCS    $6482
647B: 37 54 01    CMPB   #$01,U
647E: 61 02       BHI    $6482
6480: 2C 01       EORA   #$01
6482: 9C          ASLA
6483: 9C          ASLA
6484: 14 02       ADDA   #$02
6486: 8F          RTS
6487: 46 FC FE    LDU    #$FCFE
648A: 13 C4 D4    LDB    <$D4
648D: 13 D1       LDB    B,U
648F: 80          CLRA
6490: 4B 34 0D    CMPD   #$0D,Y
6493: 62 02       BCC    $6497
6495: 10 04       LDA    #$04
6497: 13 34 22    LDB    #$22,Y
649A: 63 16       BNE    $64B2
649C: 13 34 24    LDB    #$24,Y
649F: 25 04       ANDB   #$04
64A1: 9A          ASRB
64A2: 9A          ASRB
64A3: 2F 34 07    EORB   #$07,Y
64A6: 73 0A       BEQ    $64B2
64A8: 41 24 0D    LDD    #$0D,X
64AB: 57 34 0D    SUBD   #$0D,Y
64AE: 65 02       BPL    $64B2
64B0: 10 04       LDA    #$04
64B2: 8F          RTS
64B3: 43 34 1D    LDX    #$1D,Y
64B6: 41 24 48    LDD    #$48,X
64B9: 54 FF FA    ADDD   #$FFFA
64BC: 58 34 08    STD    #$08,Y
64BF: 12 34 02    LDA    #$02,Y
64C2: 34 10       CMPA   #$10
64C4: 73 01       BEQ    $64C7
64C6: 8F          RTS
64C7: 12 34 08    LDA    #$08,Y
64CA: 63 FA       BNE    $64C6
64CC: 40 12 10    LDD    #$1210
64CF: 3A 34 02    STA    #$02,Y
64D2: 3B 34 04    STB    #$04,Y
64D5: 47 34 1D    LDU    #$1D,Y
64D8: 40 3F FF    LDD    #$3FFF
64DB: 58 54 02    STD    #$02,U
64DE: 10 20       LDA    #$20
64E0: 3A 54 12    STA    #$12,U
64E3: 40 03 6A    LDD    #$036A
64E6: 58 54 14    STD    #$14,U
64E9: AB FB 1E    LBSR   $600A
64EC: 41 24 0E    LDD    #$0E,X
64EF: 57 34 0E    SUBD   #$0E,Y
64F2: 0C 01       PUSHS  CC
64F4: 62 05       BCC    $64FB
64F6: 83          COMA
64F7: 84          COMB
64F8: 54 00 01    ADDD   #$0001
64FB: 58 C4 AC    STD    <$AC
64FE: 41 34 09    LDD    #$09,Y
6501: 93          LSRA
6502: 97          RORB
6503: 3A C4 AE    STA    <$AE
6506: 12 34 08    LDA    #$08,Y
6509: 93          LSRA
650A: 96          RORA
650B: 16 C4 AE    ADDA   <$AE
650E: 58 C4 AA    STD    <$AA
6511: 41 24 09    LDD    #$09,X
6514: 93          LSRA
6515: 97          RORB
6516: 3A C4 AE    STA    <$AE
6519: 12 24 08    LDA    #$08,X
651C: 93          LSRA
651D: 96          RORA
651E: 16 C4 AE    ADDA   <$AE
6521: 57 C4 AA    SUBD   <$AA
6524: 0C 01       PUSHS  CC
6526: 62 05       BCC    $652D
6528: 83          COMA
6529: 84          COMB
652A: 54 00 01    ADDD   #$0001
652D: 58 C4 AA    STD    <$AA
6530: 43 C4 AA    LDX    <$AA
6533: 11 17       LDB    #$17
6535: B5          DIV    X,B
6536: 59 C4 AA    STX    <$AA
6539: 43 C4 AC    LDX    <$AC
653C: 11 2E       LDB    #$2E
653E: B5          DIV    X,B
653F: 59 C4 AC    STX    <$AC
6542: 41 C4 AA    LDD    <$AA
6545: 0E 01       PULLS  CC
6547: 62 05       BCC    $654E
6549: 83          COMA
654A: 84          COMB
654B: 54 00 01    ADDD   #$0001
654E: 58 54 0B    STD    #$0B,U
6551: 41 C4 AC    LDD    <$AC
6554: 0E 01       PULLS  CC
6556: 62 05       BCC    $655D
6558: 83          COMA
6559: 84          COMB
655A: 54 00 01    ADDD   #$0001
655D: 58 54 10    STD    #$10,U
6560: 8F          RTS
6561: 12 C4 D4    LDA    <$D4
6564: 34 03       CMPA   #$03
6566: 73 04       BEQ    $656C
6568: 34 07       CMPA   #$07
656A: 63 3C       BNE    $65A8
656C: 44 0E 40    LDY    #$0E40
656F: 10 0A       LDA    #$0A
6571: 3A C4 AA    STA    <$AA
6574: 12 34 33    LDA    #$33,Y
6577: 34 04       CMPA   #$04
6579: 63 25       BNE    $65A0
657B: 12 34 02    LDA    #$02,Y
657E: 1C 3E       SUBA   #$3E
6580: 34 03       CMPA   #$03
6582: 61 1C       BHI    $65A0
6584: 3A C4 AB    STA    <$AB
6587: 41 34 08    LDD    #$08,Y
658A: 56 00 10    SUBD   #$0010
658D: 4A 01 E0    CMPD   #$01E0
6590: 71 05       BLS    $6597
6592: 82 34 00    CLR    #$00,Y
6595: 60 09       BRA    $65A0
6597: 42 FD 08    LDX    #$FD08
659A: 12 C4 AB    LDA    <$AB
659D: 9C          ASLA
659E: A9 A8       JSR    [A,X]
65A0: 09 34 40    LEAY   #$40,Y
65A3: 8E C4 AA    DEC    <$AA
65A6: 63 CC       BNE    $6574
65A8: 8F          RTS
65A9: 41 34 12    LDD    #$12,Y
65AC: 63 FA       BNE    $65A8
65AE: 58 34 0B    STD    #$0B,Y
65B1: 58 34 10    STD    #$10,Y
65B4: 58 34 14    STD    #$14,Y
65B7: 40 40 FF    LDD    #$40FF
65BA: 58 34 02    STD    #$02,Y
65BD: AB 05 27    LBSR   $6AE7
65C0: AB 04 89    LBSR   $6A4C
65C3: 46 09 00    LDU    #$0900
65C6: 10 04       LDA    #$04
65C8: 3A C4 AB    STA    <$AB
65CB: 12 54 00    LDA    #$00,U
65CE: 7B 00 82    LBEQ   $6653
65D1: 12 54 01    LDA    #$01,U
65D4: 63 7D       BNE    $6653
65D6: 12 54 35    LDA    #$35,U
65D9: 75 78       BMI    $6653
65DB: 12 54 3C    LDA    #$3C,U
65DE: 34 03       CMPA   #$03
65E0: 73 71       BEQ    $6653
65E2: 41 54 12    LDD    #$12,U
65E5: 63 6C       BNE    $6653
65E7: 12 54 0E    LDA    #$0E,U
65EA: 1E 34 0E    SUBA   #$0E,Y
65ED: 14 08       ADDA   #$08
65EF: 34 10       CMPA   #$10
65F1: 61 60       BHI    $6653
65F3: 41 54 08    LDD    #$08,U
65F6: 57 34 08    SUBD   #$08,Y
65F9: 3A C4 AC    STA    <$AC
65FC: 54 00 18    ADDD   #$0018
65FF: 4A 00 30    CMPD   #$0030
6602: 61 4F       BHI    $6653
6604: 11 70       LDB    #$70
6606: 17 54 36    ADDB   #$36,U
6609: 3B 54 36    STB    #$36,U
660C: 12 54 33    LDA    #$33,U
660F: 11 0A       LDB    #$0A
6611: AB 03 5B    LBSR   $696F
6614: 12 54 3C    LDA    #$3C,U
6617: 34 02       CMPA   #$02
6619: 63 0E       BNE    $6629
661B: 40 0B FF    LDD    #$0BFF
661E: 16 54 32    ADDA   #$32,U
6621: 58 54 02    STD    #$02,U
6624: 3B 54 35    STB    #$35,U
6627: 60 2A       BRA    $6653
6629: 12 C4 AC    LDA    <$AC
662C: 24 01       ANDA   #$01
662E: 2E 54 07    EORA   #$07,U
6631: 14 09       ADDA   #$09
6633: 11 FF       LDB    #$FF
6635: 58 54 02    STD    #$02,U
6638: 3B 54 35    STB    #$35,U
663B: 10 03       LDA    #$03
663D: 3A 54 3C    STA    #$3C,U
6640: 40 02 E0    LDD    #$02E0
6643: 58 54 14    STD    #$14,U
6646: 80          CLRA
6647: 81          CLRB
6648: 58 54 10    STD    #$10,U
664B: 12 C4 AC    LDA    <$AC
664E: 9C          ASLA
664F: 89          INCA
6650: AB F8 16    LBSR   $5E69
6653: 0A 54 40    LEAU   #$40,U
6656: 8E C4 AB    DEC    <$AB
6659: 6B FF 6F    LBNE   $65CB
665C: 8F          RTS
665D: 41 34 05    LDD    #$05,Y
6660: 56 03 01    SUBD   #$0301
6663: 63 03       BNE    $6668
6665: 3A 34 00    STA    #$00,Y
6668: 8F          RTS
6669: 46 09 00    LDU    #$0900
666C: 10 04       LDA    #$04
666E: 3A C4 AB    STA    <$AB
6671: 12 54 00    LDA    #$00,U
6674: 73 73       BEQ    $66E9
6676: 12 54 01    LDA    #$01,U
6679: 63 6E       BNE    $66E9
667B: 12 54 35    LDA    #$35,U
667E: 75 69       BMI    $66E9
6680: 12 54 3C    LDA    #$3C,U
6683: 34 03       CMPA   #$03
6685: 73 62       BEQ    $66E9
6687: 41 54 12    LDD    #$12,U
668A: 63 5D       BNE    $66E9
668C: 12 54 0E    LDA    #$0E,U
668F: 1E 34 0E    SUBA   #$0E,Y
6692: 14 04       ADDA   #$04
6694: 34 08       CMPA   #$08
6696: 61 51       BHI    $66E9
6698: 41 54 08    LDD    #$08,U
669B: 57 34 08    SUBD   #$08,Y
669E: 54 00 30    ADDD   #$0030
66A1: 4A 00 48    CMPD   #$0048
66A4: 61 43       BHI    $66E9
66A6: 11 70       LDB    #$70
66A8: 17 54 36    ADDB   #$36,U
66AB: 3B 54 36    STB    #$36,U
66AE: 12 54 33    LDA    #$33,U
66B1: 11 0A       LDB    #$0A
66B3: AB 02 B9    LBSR   $696F
66B6: 11 FF       LDB    #$FF
66B8: 3B 54 35    STB    #$35,U
66BB: 12 54 3C    LDA    #$3C,U
66BE: 34 02       CMPA   #$02
66C0: 63 0A       BNE    $66CC
66C2: 10 0B       LDA    #$0B
66C4: 16 54 32    ADDA   #$32,U
66C7: 58 54 02    STD    #$02,U
66CA: 60 1D       BRA    $66E9
66CC: 10 09       LDA    #$09
66CE: 16 54 07    ADDA   #$07,U
66D1: 58 54 02    STD    #$02,U
66D4: 10 03       LDA    #$03
66D6: 3A 54 3C    STA    #$3C,U
66D9: 40 02 E0    LDD    #$02E0
66DC: 58 54 14    STD    #$14,U
66DF: 80          CLRA
66E0: 81          CLRB
66E1: 58 54 10    STD    #$10,U
66E4: 10 FF       LDA    #$FF
66E6: AB F7 80    LBSR   $5E69
66E9: 0A 54 40    LEAU   #$40,U
66EC: 8E C4 AB    DEC    <$AB
66EF: 63 80       BNE    $6671
66F1: 8F          RTS
66F2: 12 24 32    LDA    #$32,X
66F5: 65 45       BPL    $673C
66F7: 12 24 02    LDA    #$02,X
66FA: 34 0B       CMPA   #$0B
66FC: 72 3E       BCS    $673C
66FE: 34 0D       CMPA   #$0D
6700: 6A 00 83    LBCC   $6786
6703: 41 24 12    LDD    #$12,X
6706: 4A 03 00    CMPD   #$0300
6709: 61 31       BHI    $673C
670B: 12 24 02    LDA    #$02,X
670E: 1C 0B       SUBA   #$0B
6710: 3A 24 32    STA    #$32,X
6713: 40 FF 02    LDD    #$FF02
6716: 3A 24 03    STA    #$03,X
6719: 3B 24 3C    STB    #$3C,X
671C: 80          CLRA
671D: 81          CLRB
671E: 58 24 0B    STD    #$0B,X
6721: 58 24 10    STD    #$10,X
6724: AB 02 E9    LBSR   $6A10
6727: 12 24 33    LDA    #$33,X
672A: 34 04       CMPA   #$04
672C: 72 0E       BCS    $673C
672E: 12 24 20    LDA    #$20,X
6731: 63 0A       BNE    $673D
6733: 40 30 03    LDD    #$3003
6736: 3A 24 01    STA    #$01,X
6739: 3B 24 3C    STB    #$3C,X
673C: 8F          RTS
673D: 13 07 05 05 LDB    $0505
6741: 73 42       BEQ    $6785
6743: 12 C4 D4    LDA    <$D4
6746: 8C          DECA
6747: 63 3C       BNE    $6785
6749: 8D          DECB
674A: 3B 07 05 05 STB    $0505
674E: 35 04       CMPB   #$04
6750: 72 05       BCS    $6757
6752: 42 0F 40    LDX    #$0F40
6755: 60 08       BRA    $675F
6757: 42 0E 40    LDX    #$0E40
675A: 80          CLRA
675B: 94          LSRB
675C: 97          RORB
675D: 97          RORB
675E: B0          ABX
675F: 8B 24 00    INC    #$00,X
6762: 40 44 FF    LDD    #$44FF
6765: 58 24 02    STD    #$02,X
6768: 40 04 8F    LDD    #$048F
676B: 58 24 33    STD    #$33,X
676E: 41 34 0D    LDD    #$0D,Y
6771: 58 24 0D    STD    #$0D,X
6774: 41 34 08    LDD    #$08,Y
6777: 54 00 10    ADDD   #$0010
677A: 92 34 07    TST    #$07,Y
677D: 73 03       BEQ    $6782
677F: 56 00 20    SUBD   #$0020
6782: 58 24 08    STD    #$08,X
6785: 8F          RTS
6786: 13 24 33    LDB    #$33,X
6789: 35 04       CMPB   #$04
678B: 62 10       BCC    $679D
678D: 34 27       CMPA   #$27
678F: 72 0C       BCS    $679D
6791: 34 29       CMPA   #$29
6793: 62 08       BCC    $679D
6795: 1C 1C       SUBA   #$1C
6797: 3A 24 02    STA    #$02,X
679A: 68 FF 66    LBRA   $6703
679D: 8F          RTS
679E: 0C 66       PUSHS  U,Y,D
67A0: 59 07 18 FA STX    $18FA
67A4: 10 01       LDA    #$01
67A6: 3A 07 16 31 STA    $1631
67AA: AA 07       BSR    $67B3
67AC: 43 07 18 FA LDX    $18FA
67B0: 0E 66       PULLS  D,Y,U
67B2: 8F          RTS
67B3: AB 00 59    LBSR   $680F
67B6: 12 24 38    LDA    #$38,X
67B9: 34 0E       CMPA   #$0E
67BB: 63 0E       BNE    $67CB
67BD: 47 24 39    LDU    #$39,X
67C0: 73 0E       BEQ    $67D0
67C2: AB 01 06    LBSR   $68CB
67C5: 12 07 16 31 LDA    $1631
67C9: 73 3E       BEQ    $6809
67CB: 80          CLRA
67CC: 81          CLRB
67CD: 58 24 39    STD    #$39,X
67D0: 12 24 33    LDA    #$33,X
67D3: 34 04       CMPA   #$04
67D5: 62 16       BCC    $67ED
67D7: 46 07 00    LDU    #$0700
67DA: AB 00 EE    LBSR   $68CB
67DD: 12 07 16 31 LDA    $1631
67E1: 73 26       BEQ    $6809
67E3: 0A 54 40    LEAU   #$40,U
67E6: 50 08 FF    CMPU   #$08FF
67E9: 62 02       BCC    $67ED
67EB: 60 ED       BRA    $67DA
67ED: 46 09 00    LDU    #$0900
67F0: 51 07 18 FA CMPU   $18FA
67F4: 73 09       BEQ    $67FF
67F6: AB 00 D2    LBSR   $68CB
67F9: 12 07 16 31 LDA    $1631
67FD: 73 0A       BEQ    $6809
67FF: 0A 54 40    LEAU   #$40,U
6802: 50 09 7F    CMPU   #$097F
6805: 62 02       BCC    $6809
6807: 60 E7       BRA    $67F0
6809: 8F          RTS
680A: 09 24 30    LEAY   #$30,X
680D: 60 13       BRA    $6822
680F: 12 24 33    LDA    #$33,X
6812: 34 11       CMPA   #$11
6814: 62 F4       BCC    $680A
6816: 9C          ASLA
6817: 44 FD 10    LDY    #$FD10
681A: 45 B0       LDY    A,Y
681C: 12 24 38    LDA    #$38,X
681F: 9C          ASLA
6820: 09 B0       LEAY   A,Y
6822: 41 36       LDD    ,Y
6824: 56 FF FF    SUBD   #$FFFF
6827: 73 25       BEQ    $684E
6829: 13 30       LDB    ,Y+
682B: 17 24 12    ADDB   #$12,X
682E: 3B 07 16 06 STB    $1606
6832: 13 36       LDB    ,Y
6834: B2          SEX
6835: 58 07 16 57 STD    $1657
6839: 12 24 07    LDA    #$07,X
683C: 63 09       BNE    $6847
683E: 41 24 08    LDD    #$08,X
6841: 55 07 16 57 ADDD   $1657
6845: 60 07       BRA    $684E
6847: 41 24 08    LDD    #$08,X
684A: 57 07 16 57 SUBD   $1657
684E: 58 07 16 04 STD    $1604
6852: 8F          RTS
6853: 12 54 33    LDA    #$33,U
6856: 34 04       CMPA   #$04
6858: 72 10       BCS    $686A
685A: 1C 04       SUBA   #$04
685C: 9C          ASLA
685D: 44 FD 3A    LDY    #$FD3A
6860: 45 B0       LDY    A,Y
6862: 12 54 3C    LDA    #$3C,U
6865: 9C          ASLA
6866: 09 B0       LEAY   A,Y
6868: 60 0D       BRA    $6877
686A: 9C          ASLA
686B: 44 FD 32    LDY    #$FD32
686E: 45 B0       LDY    A,Y
6870: 12 54 3C    LDA    #$3C,U
6873: 9C          ASLA
6874: 9C          ASLA
6875: 09 B0       LEAY   A,Y
6877: 13 30       LDB    ,Y+
6879: 17 54 12    ADDB   #$12,U
687C: 3B 07 16 5C STB    $165C
6880: 13 30       LDB    ,Y+
6882: 17 54 12    ADDB   #$12,U
6885: 3B 07 16 5E STB    $165E
6889: 12 54 3C    LDA    #$3C,U
688C: 34 02       CMPA   #$02
688E: 73 15       BEQ    $68A5
6890: 13 30       LDB    ,Y+
6892: B2          SEX
6893: 55 54 08    ADDD   #$08,U
6896: 58 07 16 60 STD    $1660
689A: 13 30       LDB    ,Y+
689C: B2          SEX
689D: 55 54 08    ADDD   #$08,U
68A0: 58 07 16 62 STD    $1662
68A4: 8F          RTS
68A5: 12 54 07    LDA    #$07,U
68A8: 73 E6       BEQ    $6890
68AA: 13 30       LDB    ,Y+
68AC: B2          SEX
68AD: 58 C4 AD    STD    <$AD
68B0: 41 54 08    LDD    #$08,U
68B3: 57 C4 AD    SUBD   <$AD
68B6: 58 07 16 62 STD    $1662
68BA: 13 30       LDB    ,Y+
68BC: B2          SEX
68BD: 58 C4 AD    STD    <$AD
68C0: 41 54 08    LDD    #$08,U
68C3: 57 C4 AD    SUBD   <$AD
68C6: 58 07 16 60 STD    $1660
68CA: 8F          RTS
68CB: 12 54 00    LDA    #$00,U
68CE: 73 5F       BEQ    $692F
68D0: 12 24 38    LDA    #$38,X
68D3: 73 09       BEQ    $68DE
68D5: 12 54 3C    LDA    #$3C,U
68D8: 34 02       CMPA   #$02
68DA: 62 53       BCC    $692F
68DC: 60 15       BRA    $68F3
68DE: 12 54 3C    LDA    #$3C,U
68E1: 34 02       CMPA   #$02
68E3: 63 4A       BNE    $692F
68E5: 13 54 0E    LDB    #$0E,U
68E8: 1F 24 0E    SUBB   #$0E,X
68EB: 15 06       ADDB   #$06
68ED: 35 0C       CMPB   #$0C
68EF: 61 3E       BHI    $692F
68F1: 60 12       BRA    $6905
68F3: 13 54 0E    LDB    #$0E,U
68F6: 1F 24 0E    SUBB   #$0E,X
68F9: 15 04       ADDB   #$04
68FB: 35 08       CMPB   #$08
68FD: 61 30       BHI    $692F
68FF: 41 07 16 04 LDD    $1604
6903: 73 2B       BEQ    $6930
6905: AB FF 4B    LBSR   $6853
6908: 12 07 16 06 LDA    $1606
690C: 36 07 16 5C CMPA   $165C
6910: 61 1D       BHI    $692F
6912: 36 07 16 5E CMPA   $165E
6916: 72 17       BCS    $692F
6918: 41 07 16 04 LDD    $1604
691C: 4B 07 16 60 CMPD   $1660
6920: 72 0D       BCS    $692F
6922: 4B 07 16 62 CMPD   $1662
6926: 61 07       BHI    $692F
6928: 5B 24 39    STU    #$39,X
692B: 82 07 16 31 CLR    $1631
692F: 8F          RTS
6930: 12 24 07    LDA    #$07,X
6933: 63 1D       BNE    $6952
6935: 41 24 08    LDD    #$08,X
6938: 54 00 0C    ADDD   #$000C
693B: 4B 54 08    CMPD   #$08,U
693E: 62 EF       BCC    $692F
6940: 45 24 39    LDY    #$39,X
6943: 73 08       BEQ    $694D
6945: 45 34 08    LDY    #$08,Y
6948: 4F 54 08    CMPY   #$08,U
694B: 72 E2       BCS    $692F
694D: 5B 24 39    STU    #$39,X
6950: 60 DD       BRA    $692F
6952: 41 24 08    LDD    #$08,X
6955: 56 00 0C    SUBD   #$000C
6958: 4B 54 08    CMPD   #$08,U
695B: 72 D2       BCS    $692F
695D: 45 24 39    LDY    #$39,X
6960: 73 08       BEQ    $696A
6962: 45 34 08    LDY    #$08,Y
6965: 4F 54 08    CMPY   #$08,U
6968: 62 C5       BCC    $692F
696A: 5B 24 39    STU    #$39,X
696D: 60 C0       BRA    $692F
696F: 38 81       SETLN  #$81
6971: AB 7D 86    LBSR   $E6FA
6974: 39 C4 BA    SETLN  <$BA
6977: 8F          RTS
6978: 0C 70       PUSHS  U,Y,X
697A: 42 05 5C    LDX    #$055C
697D: 46 FE 4E    LDU    #$FE4E
6980: 9C          ASLA
6981: 08 A0       LEAX   A,X
6983: 47 D0       LDU    A,U
6985: 91          TSTB
6986: 63 05       BNE    $698D
6988: 08 24 FE    LEAX   #$-02,X
698B: 60 0E       BRA    $699B
698D: 12 22       LDA    ,-X
698F: 18 01       ADCA   #$01
6991: B1          DAA
6992: 3A 26       STA    ,X
6994: 12 22       LDA    ,-X
6996: 18 00       ADCA   #$00
6998: B1          DAA
6999: 3A 26       STA    ,X
699B: AA 03       BSR    $69A0
699D: 0E 70       PULLS  X,Y,U
699F: 8F          RTS
69A0: 12 26       LDA    ,X
69A2: 63 08       BNE    $69AC
69A4: 10 10       LDA    #$10
69A6: AA 2A       BSR    $69D2
69A8: AA 28       BSR    $69D2
69AA: 60 10       BRA    $69BC
69AC: 93          LSRA
69AD: 93          LSRA
69AE: 93          LSRA
69AF: 93          LSRA
69B0: 63 02       BNE    $69B4
69B2: 10 10       LDA    #$10
69B4: AA 1C       BSR    $69D2
69B6: 12 26       LDA    ,X
69B8: 24 0F       ANDA   #$0F
69BA: AA 16       BSR    $69D2
69BC: 12 24 01    LDA    #$01,X
69BF: 93          LSRA
69C0: 93          LSRA
69C1: 93          LSRA
69C2: 93          LSRA
69C3: 63 06       BNE    $69CB
69C5: 92 26       TST    ,X
69C7: 63 02       BNE    $69CB
69C9: 10 10       LDA    #$10
69CB: AA 05       BSR    $69D2
69CD: 12 24 01    LDA    #$01,X
69D0: 24 0F       ANDA   #$0F
69D2: 3A 50       STA    ,U+
69D4: 8F          RTS
69D5: 92 C4 1C    TST    <$1C
69D8: 73 07       BEQ    $69E1
69DA: 13 C4 A1    LDB    <$A1
69DD: 29 80       BITB   #$80
69DF: 73 1A       BEQ    $69FB
69E1: 0C 20       PUSHS  Y
69E3: 45 C4 16    LDY    <$16
69E6: 3A 30       STA    ,Y+
69E8: 4E 04 9F    CMPY   #$049F
69EB: 71 03       BLS    $69F0
69ED: 44 04 80    LDY    #$0480
69F0: 5A C4 16    STY    <$16
69F3: 0E 20       PULLS  Y
69F5: 8F          RTS
69F6: 92 C4 1C    TST    <$1C
69F9: 73 E6       BEQ    $69E1
69FB: 8F          RTS
69FC: 10 00       LDA    #$00
69FE: 68 FF E0    LBRA   $69E1
6A01: 10 FF       LDA    #$FF
6A03: 68 FF CF    LBRA   $69D5
6A06: 10 50       LDA    #$50
6A08: 68 FF CA    LBRA   $69D5
6A0B: 10 52       LDA    #$52
6A0D: 68 FF C5    LBRA   $69D5
6A10: 10 5B       LDA    #$5B
6A12: 68 FF C0    LBRA   $69D5
6A15: 10 62       LDA    #$62
6A17: 68 FF DC    LBRA   $69F6
6A1A: 10 54       LDA    #$54
6A1C: 68 FF B6    LBRA   $69D5
6A1F: 10 6B       LDA    #$6B
6A21: 68 FF B1    LBRA   $69D5
6A24: 10 55       LDA    #$55
6A26: 68 FF AC    LBRA   $69D5
6A29: 10 56       LDA    #$56
6A2B: 68 FF A7    LBRA   $69D5
6A2E: 10 56       LDA    #$56
6A30: 68 FF A2    LBRA   $69D5
6A33: 10 56       LDA    #$56
6A35: 68 FF 9D    LBRA   $69D5
6A38: 10 56       LDA    #$56
6A3A: 68 FF 98    LBRA   $69D5
6A3D: 10 04       LDA    #$04
6A3F: 68 FF 93    LBRA   $69D5
6A42: 10 05       LDA    #$05
6A44: 68 FF 8E    LBRA   $69D5
6A47: 10 0C       LDA    #$0C
6A49: 68 FF 89    LBRA   $69D5
6A4C: 10 07       LDA    #$07
6A4E: 68 FF 84    LBRA   $69D5
6A51: 10 64       LDA    #$64
6A53: 68 FF 8B    LBRA   $69E1
6A56: 10 0A       LDA    #$0A
6A58: 68 FF 7A    LBRA   $69D5
6A5B: 10 5F       LDA    #$5F
6A5D: 68 FF 75    LBRA   $69D5
6A60: 10 51       LDA    #$51
6A62: 68 FF 70    LBRA   $69D5
6A65: 10 68       LDA    #$68
6A67: 68 FF 6B    LBRA   $69D5
6A6A: 10 53       LDA    #$53
6A6C: 68 FF 66    LBRA   $69D5
6A6F: 10 5D       LDA    #$5D
6A71: 68 FF 61    LBRA   $69D5
6A74: 10 5C       LDA    #$5C
6A76: 68 FF 5C    LBRA   $69D5
6A79: 10 5E       LDA    #$5E
6A7B: 68 FF 57    LBRA   $69D5
6A7E: 10 60       LDA    #$60
6A80: 68 FF 52    LBRA   $69D5
6A83: 10 61       LDA    #$61
6A85: 68 FF 4D    LBRA   $69D5
6A88: 10 63       LDA    #$63
6A8A: 68 FF 48    LBRA   $69D5
6A8D: 10 65       LDA    #$65
6A8F: 68 FF 43    LBRA   $69D5
6A92: 10 67       LDA    #$67
6A94: 68 FF 3E    LBRA   $69D5
6A97: 10 6C       LDA    #$6C
6A99: 68 FF 39    LBRA   $69D5
6A9C: 10 6F       LDA    #$6F
6A9E: 68 FF 34    LBRA   $69D5
6AA1: 10 66       LDA    #$66
6AA3: 68 FF 2F    LBRA   $69D5
6AA6: 10 69       LDA    #$69
6AA8: 68 FF 2A    LBRA   $69D5
6AAB: 10 6A       LDA    #$6A
6AAD: 68 FF 25    LBRA   $69D5
6AB0: 10 6D       LDA    #$6D
6AB2: 68 FF 20    LBRA   $69D5
6AB5: 10 70       LDA    #$70
6AB7: 68 FF 1B    LBRA   $69D5
6ABA: 10 71       LDA    #$71
6ABC: 68 FF 16    LBRA   $69D5
6ABF: 10 72       LDA    #$72
6AC1: 68 FF 11    LBRA   $69D5
6AC4: 10 76       LDA    #$76
6AC6: 68 FF 0C    LBRA   $69D5
6AC9: 10 73       LDA    #$73
6ACB: 68 FF 07    LBRA   $69D5
6ACE: 10 74       LDA    #$74
6AD0: 68 FF 02    LBRA   $69D5
6AD3: 10 06       LDA    #$06
6AD5: 68 FE FD    LBRA   $69D5
6AD8: 10 08       LDA    #$08
6ADA: 68 FE F8    LBRA   $69D5
6ADD: 10 75       LDA    #$75
6ADF: 68 FE F3    LBRA   $69D5
6AE2: 10 5A       LDA    #$5A
6AE4: 68 FE EE    LBRA   $69D5
6AE7: 10 77       LDA    #$77
6AE9: 68 FE E9    LBRA   $69D5
6AEC: 10 78       LDA    #$78
6AEE: 68 FE E4    LBRA   $69D5
6AF1: 10 79       LDA    #$79
6AF3: 68 FE DF    LBRA   $69D5
6AF6: 10 7B       LDA    #$7B
6AF8: 68 FE DA    LBRA   $69D5
6AFB: 10 7C       LDA    #$7C
6AFD: 68 FE D5    LBRA   $69D5
6B00: 10 7D       LDA    #$7D
6B02: 68 FE D0    LBRA   $69D5
6B05: 10 7E       LDA    #$7E
6B07: 68 FE CB    LBRA   $69D5
6B0A: 10 7A       LDA    #$7A
6B0C: 68 FE C6    LBRA   $69D5
6B0F: 10 58       LDA    #$58
6B11: 68 FE C1    LBRA   $69D5
6B14: 10 57       LDA    #$57
6B16: 68 FE BC    LBRA   $69D5
6B19: 10 0D       LDA    #$0D
6B1B: 68 FE B7    LBRA   $69D5
6B1E: 10 80       LDA    #$80
6B20: 68 FE D3    LBRA   $69F6
6B23: 10 81       LDA    #$81
6B25: 68 FE CE    LBRA   $69F6
6B28: 10 82       LDA    #$82
6B2A: 68 FE C9    LBRA   $69F6
6B2D: 10 83       LDA    #$83
6B2F: 68 FE C4    LBRA   $69F6
6B32: 10 84       LDA    #$84
6B34: 68 FE BF    LBRA   $69F6
6B37: 10 85       LDA    #$85
6B39: 68 FE BA    LBRA   $69F6
6B3C: 10 86       LDA    #$86
6B3E: 68 FE B5    LBRA   $69F6
6B41: 10 87       LDA    #$87
6B43: 68 FE B0    LBRA   $69F6
6B46: 10 88       LDA    #$88
6B48: 68 FE AB    LBRA   $69F6
6B4B: 10 8A       LDA    #$8A
6B4D: 68 FE A6    LBRA   $69F6
6B50: 10 8B       LDA    #$8B
6B52: 68 FE A1    LBRA   $69F6
6B55: 10 8C       LDA    #$8C
6B57: 68 FE 9C    LBRA   $69F6
6B5A: 10 8D       LDA    #$8D
6B5C: 68 FE 97    LBRA   $69F6
6B5F: 10 8E       LDA    #$8E
6B61: 68 FE 71    LBRA   $69D5
6B64: 10 8F       LDA    #$8F
6B66: 68 FE 8D    LBRA   $69F6
6B69: 10 90       LDA    #$90
6B6B: 68 FE 88    LBRA   $69F6
6B6E: 10 91       LDA    #$91
6B70: 68 FE 83    LBRA   $69F6
6B73: 10 92       LDA    #$92
6B75: 68 FE 7E    LBRA   $69F6
6B78: 42 FE 52    LDX    #$FE52
6B7B: 12 C4 0C    LDA    <$0C
6B7E: 9C          ASLA
6B7F: A8 A8       JMP    [A,X]
6B81: 80          CLRA
6B82: 3A 07 05 3C STA    $053C
6B86: 8B 07 05 24 INC    $0524
6B8A: AB 9D 1B    LBSR   $08A8
6B8D: 42 60 D4    LDX    #$60D4
6B90: AB C1 D8    LBSR   $2D6B
6B93: 10 89       LDA    #$89
6B95: 3A C4 BA    STA    <$BA
6B98: 39 C4 BA    SETLN  <$BA
6B9B: AB AC 9C    LBSR   $183A
6B9E: AB 9C B2    LBSR   $0853
6BA1: AB 9C C1    LBSR   $0865
6BA4: AB 9D 40    LBSR   $08E7
6BA7: 40 09 80    LDD    #$0980
6BAA: 58 C4 0A    STD    <$0A
6BAD: 8B C4 0C    INC    <$0C
6BB0: 10 04       LDA    #$04
6BB2: 3A C4 AA    STA    <$AA
6BB5: 46 5D 08    LDU    #$5D08
6BB8: 42 FE 56    LDX    #$FE56
6BBB: 41 21       LDD    ,X++
6BBD: 58 54 01    STD    #$01,U
6BC0: 12 20       LDA    ,X+
6BC2: 3A 54 03    STA    #$03,U
6BC5: 0A 54 08    LEAU   #$08,U
6BC8: 8E C4 AA    DEC    <$AA
6BCB: 63 EE       BNE    $6BBB
6BCD: 10 04       LDA    #$04
6BCF: 3A C4 AA    STA    <$AA
6BD2: 42 FE 62    LDX    #$FE62
6BD5: 46 5D 08    LDU    #$5D08
6BD8: 12 C4 C5    LDA    <$C5
6BDB: 8C          DECA
6BDC: 9C          ASLA
6BDD: 43 A0       LDX    A,X
6BDF: 11 01       LDB    #$01
6BE1: 2B 07 05 3D BITB   $053D
6BE5: 73 10       BEQ    $6BF7
6BE7: 0C 04       PUSHS  B
6BE9: 41 21       LDD    ,X++
6BEB: 3A 56       STA    ,U
6BED: 3B 54 05    STB    #$05,U
6BF0: 41 21       LDD    ,X++
6BF2: 58 54 06    STD    #$06,U
6BF5: 0E 04       PULLS  B
6BF7: 0A 54 08    LEAU   #$08,U
6BFA: 9D          ASLB
6BFB: 8E C4 AA    DEC    <$AA
6BFE: 63 E1       BNE    $6BE1
6C00: 8F          RTS
6C01: 41 C4 0A    LDD    <$0A
6C04: 56 00 01    SUBD   #$0001
6C07: 58 C4 0A    STD    <$0A
6C0A: 63 1B       BNE    $6C27
6C0C: 80          CLRA
6C0D: 3A 07 05 3E STA    $053E
6C11: 3A 07 05 4D STA    $054D
6C15: 3A 07 05 42 STA    $0542
6C19: 3A 07 05 31 STA    $0531
6C1D: 8B C4 0C    INC    <$0C
6C20: 3B 07 05 24 STB    $0524
6C24: 3B C4 3F    STB    <$3F
6C27: 4A 00 C0    CMPD   #$00C0
6C2A: 73 1F       BEQ    $6C4B
6C2C: 4A 08 C0    CMPD   #$08C0
6C2F: 73 06       BEQ    $6C37
6C31: 4A 06 E0    CMPD   #$06E0
6C34: 73 08       BEQ    $6C3E
6C36: 8F          RTS
6C37: 10 0E       LDA    #$0E
6C39: 3A 07 05 04 STA    $0504
6C3D: 8F          RTS
6C3E: 10 30       LDA    #$30
6C40: 3A 07 05 4D STA    $054D
6C44: 10 06       LDA    #$06
6C46: 3A 07 05 31 STA    $0531
6C4A: 8F          RTS
6C4B: 10 FF       LDA    #$FF
6C4D: 3A 07 05 4D STA    $054D
6C51: 10 0A       LDA    #$0A
6C53: 3A 07 05 31 STA    $0531
6C57: 8F          RTS
6C58: 12 C4 11    LDA    <$11
6C5B: 24 07       ANDA   #$07
6C5D: 63 11       BNE    $6C70
6C5F: 12 07 05 25 LDA    $0525
6C63: 89          INCA
6C64: 3A 07 05 25 STA    $0525
6C68: 34 03       CMPA   #$03
6C6A: 63 04       BNE    $6C70
6C6C: 82 07 05 25 CLR    $0525
6C70: 11 02       LDB    #$02
6C72: 42 5D 08    LDX    #$5D08
6C75: 46 FE 92    LDU    #$FE92
6C78: 12 07 05 25 LDA    $0525
6C7C: 9C          ASLA
6C7D: 41 D0       LDD    A,U
6C7F: 3A 24 02    STA    #$02,X
6C82: 3B 24 0A    STB    #$0A,X
6C85: 12 C4 0C    LDA    <$0C
6C88: 9C          ASLA
6C89: 42 FE A8    LDX    #$FEA8
6C8C: A8 A8       JMP    [A,X]
6C8E: 82 07 05 3C CLR    $053C
6C92: 82 07 05 25 CLR    $0525
6C96: AB 9C 0F    LBSR   $08A8
6C99: 42 60 C2    LDX    #$60C2
6C9C: AB C0 CC    LBSR   $2D6B
6C9F: 10 89       LDA    #$89
6CA1: 3A C4 BA    STA    <$BA
6CA4: 39 C4 BA    SETLN  <$BA
6CA7: AB AB FA    LBSR   $18A4
6CAA: AB 9B 95    LBSR   $0842
6CAD: AB 9B B5    LBSR   $0865
6CB0: AB 9C 34    LBSR   $08E7
6CB3: 10 0D       LDA    #$0D
6CB5: 3A 07 05 04 STA    $0504
6CB9: 40 01 FF    LDD    #$01FF
6CBC: 58 C4 0A    STD    <$0A
6CBF: 3A C4 0C    STA    <$0C
6CC2: 10 08       LDA    #$08
6CC4: 3A C4 AA    STA    <$AA
6CC7: 42 5D 08    LDX    #$5D08
6CCA: 46 FE 98    LDU    #$FE98
6CCD: 41 51       LDD    ,U++
6CCF: 58 21       STD    ,X++
6CD1: 8E C4 AA    DEC    <$AA
6CD4: 63 F7       BNE    $6CCD
6CD6: 68 FE 68    LBRA   $6B41
6CD9: 41 C4 0A    LDD    <$0A
6CDC: 73 0C       BEQ    $6CEA
6CDE: 56 00 01    SUBD   #$0001
6CE1: 58 C4 0A    STD    <$0A
6CE4: 4A 01 00    CMPD   #$0100
6CE7: 73 05       BEQ    $6CEE
6CE9: 8F          RTS
6CEA: 8B C4 0C    INC    <$0C
6CED: 8F          RTS
6CEE: 68 FD EC    LBRA   $6ADD
6CF1: 8F          RTS
6CF2: 8F          RTS
6CF3: 42 09 00    LDX    #$0900
6CF6: 12 24 00    LDA    #$00,X
6CF9: 73 4A       BEQ    $6D45
6CFB: 12 24 35    LDA    #$35,X
6CFE: 65 45       BPL    $6D45
6D00: 41 24 0B    LDD    #$0B,X
6D03: 63 07       BNE    $6D0C
6D05: 41 24 10    LDD    #$10,X
6D08: 63 02       BNE    $6D0C
6D0A: 60 39       BRA    $6D45
6D0C: AB DB 81    LBSR   $4890
6D0F: 12 24 3B    LDA    #$3B,X
6D12: 65 1B       BPL    $6D2F
6D14: 41 24 0B    LDD    #$0B,X
6D17: 73 2C       BEQ    $6D45
6D19: 75 0B       BMI    $6D26
6D1B: 41 07 16 2A LDD    $162A
6D1F: 4A 01 72    CMPD   #$0172
6D22: 72 21       BCS    $6D45
6D24: 60 09       BRA    $6D2F
6D26: 41 07 16 2A LDD    $162A
6D2A: 4A 00 88    CMPD   #$0088
6D2D: 62 16       BCC    $6D45
6D2F: 80          CLRA
6D30: 81          CLRB
6D31: 58 24 0B    STD    #$0B,X
6D34: 58 24 10    STD    #$10,X
6D37: 12 24 02    LDA    #$02,X
6D3A: 1C 2D       SUBA   #$2D
6D3C: 63 07       BNE    $6D45
6D3E: 89          INCA
6D3F: 3A 24 06    STA    #$06,X
6D42: AB FD 16    LBSR   $6A5B
6D45: 08 24 40    LEAX   #$40,X
6D48: 4C 09 60    CMPX   #$0960
6D4B: 72 A9       BCS    $6CF6
6D4D: 8F          RTS
6D4E: 12 07 05 35 LDA    $0535
6D52: 42 FF A8    LDX    #$FFA8
6D55: 12 A0       LDA    A,X
6D57: 3A C4 BA    STA    <$BA
6D5A: 39 C4 BA    SETLN  <$BA
6D5D: 8F          RTS
6D5E: 82 07 18 F9 CLR    $18F9
6D62: 82 07 16 4C CLR    $164C
6D66: 10 03       LDA    #$03
6D68: 3A 07 05 26 STA    $0526
6D6C: 12 07 05 35 LDA    $0535
6D70: 42 FF AD    LDX    #$FFAD
6D73: 12 A0       LDA    A,X
6D75: 3A C4 D4    STA    <$D4
6D78: 40 03 FF    LDD    #$03FF
6D7B: 3A 07 05 2B STA    $052B
6D7F: 10 01       LDA    #$01
6D81: 3A C4 3B    STA    <$3B
6D84: 3A C4 1C    STA    <$1C
6D87: 3A C4 C5    STA    <$C5
6D8A: 12 07 05 35 LDA    $0535
6D8E: 34 04       CMPA   #$04
6D90: 63 02       BNE    $6D94
6D92: 11 FD       LDB    #$FD
6D94: 3B 07 05 08 STB    $0508
6D98: 3B 07 05 09 STB    $0509
6D9C: 10 30       LDA    #$30
6D9E: 3A 07 05 62 STA    $0562
6DA2: 40 FF FE    LDD    #$FFFE
6DA5: 58 C4 10    STD    <$10
6DA8: AB FF A3    LBSR   $6D4E
6DAB: 12 07 05 35 LDA    $0535
6DAF: 42 FF B2    LDX    #$FFB2
6DB2: 9C          ASLA
6DB3: 41 A0       LDD    A,X
6DB5: 58 C4 E8    STD    <$E8
6DB8: 10 02       LDA    #$02
6DBA: 3A C4 AA    STA    <$AA
6DBD: 44 1B 00    LDY    #$1B00
6DC0: 42 FF 94    LDX    #$FF94
6DC3: 12 07 05 35 LDA    $0535
6DC7: 9C          ASLA
6DC8: 9C          ASLA
6DC9: 08 A0       LEAX   A,X
6DCB: 59 C4 AB    STX    <$AB
6DCE: 43 26       LDX    ,X
6DD0: 59 36       STX    ,Y
6DD2: 41 26       LDD    ,X
6DD4: 58 34 08    STD    #$08,Y
6DD7: 09 34 02    LEAY   #$02,Y
6DDA: 43 C4 AB    LDX    <$AB
6DDD: 08 24 02    LEAX   #$02,X
6DE0: 59 C4 AB    STX    <$AB
6DE3: 43 26       LDX    ,X
6DE5: 8E C4 AA    DEC    <$AA
6DE8: 63 E6       BNE    $6DD0
6DEA: 68 A3 3C    LBRA   $1129
6DED: 42 09 00    LDX    #$0900
6DF0: 46 05 62    LDU    #$0562
6DF3: AB 00 3D    LBSR   $6E33
6DF6: 42 09 40    LDX    #$0940
6DF9: 46 05 64    LDU    #$0564
6DFC: AB 00 34    LBSR   $6E33
6DFF: AB FF 4C    LBSR   $6D4E
6E02: 42 05 08    LDX    #$0508
6E05: 46 1B 00    LDU    #$1B00
6E08: 44 1B 08    LDY    #$1B08
6E0B: 41 36       LDD    ,Y
6E0D: 8C          DECA
6E0E: 3A 36       STA    ,Y
6E10: 63 0F       BNE    $6E21
6E12: 0C 14       PUSHS  X,B
6E14: 43 56       LDX    ,U
6E16: 08 24 02    LEAX   #$02,X
6E19: 59 56       STX    ,U
6E1B: 41 26       LDD    ,X
6E1D: 58 36       STD    ,Y
6E1F: 0E 14       PULLS  B,X
6E21: 84          COMB
6E22: 3B 26       STB    ,X
6E24: 08 24 01    LEAX   #$01,X
6E27: 0A 54 02    LEAU   #$02,U
6E2A: 09 34 02    LEAY   #$02,Y
6E2D: 4C 05 0A    CMPX   #$050A
6E30: 72 D9       BCS    $6E0B
6E32: 8F          RTS
6E33: 12 24 00    LDA    #$00,X
6E36: 73 0A       BEQ    $6E42
6E38: 12 56       LDA    ,U
6E3A: 63 06       BNE    $6E42
6E3C: 40 00 01    LDD    #$0001
6E3F: 58 C4 E8    STD    <$E8
6E42: 8F          RTS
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
6F26: 3A 2E       STA    [,X]
6F28: C5 D1       NEGW   B,U
6F2A: 00          FCB    $00
6F2B: 00          FCB    $00
6F2C: 7F FF 7F    LBLE   $6EAE
6F2F: FF          FCB    $FF
6F30: 7F FF 7F    LBLE   $6EB2
6F33: FF          FCB    $FF
6F34: 7F FF 7F    LBLE   $6EB6
6F37: FF          FCB    $FF
6F38: 7F FF 7F    LBLE   $6EBA
6F3B: FF          FCB    $FF
6F3C: 02          FCB    $02
6F3D: 1F 7F FF 56 SUBB   [$FF56]
6F41: B5          DIV    X,B
6F42: 00          FCB    $00
6F43: 00          FCB    $00
6F44: 00          FCB    $00
6F45: 1F 00       SUBB   ,?+
6F47: 00          FCB    $00
6F48: 00          FCB    $00
6F49: 00          FCB    $00
6F4A: 84          COMB
6F4B: 67 84       BGT    $6ED1
6F4D: 78 84 A7    LBRN   $F3F7
6F50: 84          COMB
6F51: AC 84       DBJNZ  $6ED7
6F53: B1          DAA
6F54: 84          COMB
6F55: B2          SEX
6F56: 84          COMB
6F57: B3          MUL
6F58: 84          COMB
6F59: B4          LMUL
6F5A: 84          COMB
6F5B: B4          LMUL
6F5C: 84          COMB
6F5D: B4          LMUL
6F5E: 84          COMB
6F5F: B4          LMUL
6F60: 84          COMB
6F61: B4          LMUL
6F62: 84          COMB
6F63: B4          LMUL
6F64: 84          COMB
6F65: B4          LMUL
6F66: 00          FCB    $00
6F67: 00          FCB    $00
6F68: 10 01       LDA    #$01
6F6A: 13 18       LDB    [,?+]
6F6C: 19 01       ADCB   #$01
6F6E: 00          FCB    $00
6F6F: 09 01       LEAY   ,?++
6F71: 1D 0D       SUBB   #$0D
6F73: 1F 02       SUBB   ,-?
6F75: 00          FCB    $00
6F76: 08 01       LEAX   ,?++
6F78: 2E 1B       EORA   [,--?]
6F7A: 2F 03       EORB   ,--?
6F7C: 00          FCB    $00
6F7D: 07          FCB    $07
6F7E: 01          FCB    $01
6F7F: 1D 0D       SUBB   #$0D
6F81: 19 04       ADCB   #$04
6F83: 00          FCB    $00
6F84: 06          FCB    $06
6F85: 01          FCB    $01
6F86: 1B 0D 1B 05 ADCB   [#$1B05,?]
6F8A: 00          FCB    $00
6F8B: 05          FCB    $05
6F8C: 01          FCB    $01
6F8D: 23 18       SBCB   [,?+]
6F8F: 25 06       ANDB   #$06
6F91: 00          FCB    $00
6F92: 04          FCB    $04
6F93: 01          FCB    $01
6F94: 19 23       ADCB   #$23
6F96: 19 07       ADCB   #$07
6F98: 00          FCB    $00
6F99: 03          FCB    $03
6F9A: 01          FCB    $01
6F9B: 13 18       LDB    [,?+]
6F9D: 25 08       ANDB   #$08
6F9F: 00          FCB    $00
6FA0: 02          FCB    $02
6FA1: 01          FCB    $01
6FA2: 18 0B       ADCA   #$0B
6FA4: 11 09       LDB    #$09
6FA6: 00          FCB    $00
6FA7: 01          FCB    $01
6FA8: 01          FCB    $01
6FA9: 19 23       ADCB   #$23
6FAB: 19 11       ADCB   #$11
6FAD: 12 13       LDA    ,--?
6FAF: 14 15       ADDA   #$15
6FB1: 16 17 21 23 ADDA   $2123
6FB5: 25 31       ANDB   #$31
6FB7: 32 34 41    ORA    #$41,Y
6FBA: 43 10       LDX    ,?+
6FBC: 11 12       LDB    #$12
6FBE: 13 14 15    LDB    #$15,?
6FC1: 16 17 21 23 ADDA   $2123
6FC5: 25 31       ANDB   #$31
6FC7: 32 34 41    ORA    #$41,Y
6FCA: 43 00       LDX    ,?+
6FCC: 48 99 40    LDS    #$9940
6FCF: 40 52 4F    LDD    #$524F
6FD2: 4D 40       CMPX   ,?+
6FD4: 52 41 4D    CMPS   #$414D
6FD7: 40 40 43    LDD    #$4043
6FDA: 48 45 43    LDS    #$4543
6FDD: 4B 40       CMPD   ,?+
6FDF: 40 40 40    LDD    #$4040
6FE2: 40 40 3F    LDD    #$403F
6FE5: 4B 1A       CMPD   [,-?]
6FE7: 40 52 41    LDD    #$5241
6FEA: 4D 40       CMPX   ,?+
6FEC: 40 40 40    LDD    #$4040
6FEF: 40 40 4F    LDD    #$404F
6FF2: 4B 40       CMPD   ,?+
6FF4: 40 40 40    LDD    #$4040
6FF7: 40 3F 49    LDD    #$3F49
6FFA: 11 40       LDB    #$40
6FFC: 52 41 4D    CMPS   #$414D
6FFF: 40 40 40    LDD    #$4040
7002: 40 42 41    LDD    #$4241
7005: 44 40 48    LDY    #$4048
7008: 32 31       ORA    ,Y++
700A: 40 40 3F    LDD    #$403F
700D: 49 91       LDS    B,?
700F: 40 52 41    LDD    #$5241
7012: 4D 40       CMPX   ,?+
7014: 40 40 40    LDD    #$4040
7017: 42 41 44    LDX    #$4144
701A: 40 46 31    LDD    #$4631
701D: 35 40       CMPB   #$40
701F: 40 3F 4A    LDD    #$3F4A
7022: 11 40       LDB    #$40
7024: 52 41 4D    CMPS   #$414D
7027: 40 40 40    LDD    #$4040
702A: 40 42 41    LDD    #$4241
702D: 44 40 46    LDY    #$4046
7030: 31 34       ORB    #$34
7032: 40 40 3F    LDD    #$403F
7035: 4A 91 40    CMPD   #$9140
7038: 52 41 4D    CMPS   #$414D
703B: 40 40 40    LDD    #$4040
703E: 40 42 41    LDD    #$4241
7041: 44 40 49    LDY    #$4049
7044: 32 33       ORA    ,--Y
7046: 40 40 3F    LDD    #$403F
7049: 4B 11       CMPD   ,?++
704B: 40 52 41    LDD    #$5241
704E: 4D 40       CMPX   ,?+
7050: 40 40 40    LDD    #$4040
7053: 42 41 44    LDX    #$4144
7056: 40 48 32    LDD    #$4832
7059: 33 40       ORB    ,?+
705B: 40 3F 49    LDD    #$3F49
705E: 21 40       SBCB   #$40
7060: 52 41 4D    CMPS   #$414D
7063: 40 40 40    LDD    #$4040
7066: 40 42 41    LDD    #$4241
7069: 44 40 4A    LDY    #$404A
706C: 30 33       ORA    #$33
706E: 40 40 3F    LDD    #$403F
7071: 49 A1       LDS    B,X
7073: 40 52 41    LDD    #$5241
7076: 4D 40       CMPX   ,?+
7078: 40 40 40    LDD    #$4040
707B: 42 41 44    LDX    #$4144
707E: 40 46 35    LDD    #$4635
7081: 40 40 40    LDD    #$4040
7084: 3F 4C       TFR    DP,DP
7086: DA          FCB    $DA
7087: 40 52 4F    LDD    #$524F
708A: 4D 40       CMPX   ,?+
708C: 40 40 40    LDD    #$4040
708F: 40 40 4F    LDD    #$404F
7092: 4B 40       CMPD   ,?+
7094: 40 40 40    LDD    #$4040
7097: 40 3F 4C    LDD    #$3F4C
709A: 1A 40       ADCA   ,?+
709C: 52 4F 4D    CMPS   #$4F4D
709F: 40 40 40    LDD    #$4040
70A2: 40 42 41    LDD    #$4241
70A5: 44 40 46    LDY    #$4046
70A8: 32 34 40    ORA    #$40,Y
70AB: 40 3F F0    LDD    #$3FF0
70AE: F5          FCB    $F5
70AF: F0          FCB    $F0
70B0: F5          FCB    $F5
70B1: F0          FCB    $F0
70B2: F5          FCB    $F5
70B3: F0          FCB    $F0
70B4: F5          FCB    $F5
70B5: F0          FCB    $F0
70B6: F5          FCB    $F5
70B7: F0          FCB    $F0
70B8: F5          FCB    $F5
70B9: F0          FCB    $F0
70BA: F5          FCB    $F5
70BB: F0          FCB    $F0
70BC: F5          FCB    $F5
70BD: F0          FCB    $F0
70BE: F5          FCB    $F5
70BF: F0          FCB    $F0
70C0: F5          FCB    $F5
70C1: F0          FCB    $F0
70C2: F5          FCB    $F5
70C3: F1          FCB    $F1
70C4: 13 F1       LDB    B,PC
70C6: 39 F1       SETLN  B,PC
70C8: 42 F1 67    LDX    #$F167
70CB: F1          FCB    $F1
70CC: 74 F1       BVS    $70BF
70CE: 74 F1       BVS    $70C1
70D0: 74 F1       BVS    $70C3
70D2: C7 F1       INCW   B,PC
70D4: FC          FCB    $FC
70D5: F2          FCB    $F2
70D6: 31 F2       ORB    #$F2
70D8: 31 F2       ORB    #$F2
70DA: 31 F2       ORB    #$F2
70DC: 31 F2       ORB    #$F2
70DE: 31 F2       ORB    #$F2
70E0: 31 F2       ORB    #$F2
70E2: 31 F2       ORB    #$F2
70E4: 31 F2       ORB    #$F2
70E6: 31 F2       ORB    #$F2
70E8: 31 F2       ORB    #$F2
70EA: 3B F2       STB    ?,PC
70EC: 3B F2       STB    ?,PC
70EE: C7 F3       INCW   ?,PC
70F0: 49 F3       LDS    ?,PC
70F2: 49 F3       LDS    ?,PC
70F4: 49 47 1A 3A LDS    $1A3A
70F8: 40 4B 4F    LDD    #$4B4F
70FB: 4E 41 4D    CMPY   #$414D
70FE: 49 40       LDS    ,?+
7100: 31 39       ORB    #$39
7102: 38 39       SETLN  #$39
7104: 3F 64       TFR    DP,S
7106: 40 65 66    LDD    #$6566
7109: 67 68       BGT    $7173
710B: 69 6A 40    LBHI   $DB4E
710E: 6B 6C 6D    LBNE   $DD7E
7111: 6D 3F 40    LBPL   $B054
7114: 8F          RTS
7115: 31 55       ORB    #$55
7117: 50 40 40    CMPU   #$4040
711A: 40 40 30    LDD    #$4030
711D: 40 32 55    LDD    #$3255
7120: 50 40 40    CMPU   #$4040
7123: 40 40 30    LDD    #$4030
7126: 40 33 55    LDD    #$3355
7129: 50 40 40    CMPU   #$4040
712C: 40 40 30    LDD    #$4030
712F: 40 34 55    LDD    #$3455
7132: 50 40 40    CMPU   #$4040
7135: 40 40 30    LDD    #$4030
7138: 3F 40       TFR    A,DP
713A: 9D          ASLB
713B: 43 52       LDX    ,-U
713D: 45 44 49    LDY    #$49,?
7140: 54 3F 40    ADDD   #$3F40
7143: 8F          RTS
7144: 40 31 55    LDD    #$3155
7147: 50 40 40    CMPU   #$4040
714A: 40 40 30    LDD    #$4030
714D: 40 40 40    LDD    #$4040
7150: 40 40 40    LDD    #$4040
7153: 40 40 40    LDD    #$4040
7156: 40 40 40    LDD    #$4040
7159: 40 40 40    LDD    #$4040
715C: 40 40 32    LDD    #$4032
715F: 55 50       ADDD   ,U+
7161: 40 40 40    LDD    #$4040
7164: 40 30 3F    LDD    #$303F
7167: 40 9D 46    LDD    #$9D46
716A: 52 45 45    CMPS   #$4545
716D: 40 50 4C    LDD    #$504C
7170: 41 59       LDD    [,U++]
7172: 40 3F 46    LDD    #$3F46
7175: 5A 72       STY    ,-PC
7177: 73 74       BEQ    $71ED
7179: 2F 46       EORB   ,?
717B: 98 80       ROR    A,?
717D: 81          CLRB
717E: 82 83       CLR    ?,?
7180: 84          COMB
7181: 85 86       COM    ?,?
7183: 87          NEGB
7184: 88 89       NEG    [B,?]
7186: 8A          INCB
7187: 8B 8C 8D    INC    [<$8D]
718A: 8E 8F       DEC    [D,?]
718C: 2F 46       EORB   ,?
718E: D8          FCB    $D8
718F: 90          TSTA
7190: 91          TSTB
7191: 92 93       TST    ?,?
7193: 94          LSRB
7194: 95 96       LSR    ?,?
7196: 97          RORB
7197: 98 99       ROR    [B,?]
7199: 9A          ASRB
719A: 9B 9C 9D    ASR    [<$9D]
719D: 9E 9F       ASL    [D,?]
719F: 69 2F 47    LBHI   $A0E9
71A2: 18 A0       ADCA   #$A0
71A4: A1          ROLB
71A5: A2 A3       ROL    ?,X
71A7: A4 2F 47 5A RORW   [$475A]
71AB: 3A 40       STA    ,?+
71AD: 4B 4F 4E 41 CMPD   [$4E41]
71B1: 4D 49       CMPX   [,?++]
71B3: 40 31 39    LDD    #$3139
71B6: 38 39       SETLN  #$39
71B8: 3F 64       TFR    DP,S
71BA: 40 65 66    LDD    #$6566
71BD: 67 68       BGT    $7227
71BF: 69 6A 40    LBHI   $DC02
71C2: 6B 6C 6D    LBNE   $DE32
71C5: 6D 3F 46    LBPL   $B10E
71C8: 1A 72       ADCA   ,-PC
71CA: 73 74       BEQ    $7240
71CC: 2F 46       EORB   ,?
71CE: 58 80       STD    A,?
71D0: 81          CLRB
71D1: 82 83       CLR    ?,?
71D3: 84          COMB
71D4: 85 86       COM    ?,?
71D6: 87          NEGB
71D7: 88 89       NEG    [B,?]
71D9: 8A          INCB
71DA: 8B 8C 8D    INC    [<$8D]
71DD: 8E 8F       DEC    [D,?]
71DF: 2F 46       EORB   ,?
71E1: 98 90       ROR    A,?
71E3: 91          TSTB
71E4: 92 93       TST    ?,?
71E6: 94          LSRB
71E7: 95 96       LSR    ?,?
71E9: 97          RORB
71EA: 98 99       ROR    [B,?]
71EC: 9A          ASRB
71ED: 9B 9C 9D    ASR    [<$9D]
71F0: 9E 9F       ASL    [D,?]
71F2: 69 2F 46    LBHI   $A13B
71F5: D8          FCB    $D8
71F6: A0          ROLA
71F7: A1          ROLB
71F8: A2 A3       ROL    ?,X
71FA: A4 3F 46 9A RORW   [$469A]
71FE: 72 73       BCS    $7273
7200: 74 2F       BVS    $7231
7202: 46 D8 80    LDU    #$D880
7205: 81          CLRB
7206: 82 83       CLR    ?,?
7208: 84          COMB
7209: 85 86       COM    ?,?
720B: 87          NEGB
720C: 88 89       NEG    [B,?]
720E: 8A          INCB
720F: 8B 8C 8D    INC    [<$8D]
7212: 8E 8F       DEC    [D,?]
7214: 2F 47 18 90 EORB   $1890
7218: 91          TSTB
7219: 92 93       TST    ?,?
721B: 94          LSRB
721C: 95 96       LSR    ?,?
721E: 97          RORB
721F: 98 99       ROR    [B,?]
7221: 9A          ASRB
7222: 9B 9C 9D    ASR    [<$9D]
7225: 9E 9F       ASL    [D,?]
7227: 69 2F 47    LBHI   $A171
722A: 58 A0       STD    A,X
722C: A1          ROLB
722D: A2 A3       ROL    ?,X
722F: A4 3F 41 1D RORW   [$411D]
7233: 57 41       SUBD   ,?++
7235: 52 4E 49    CMPS   #$4E49
7238: 4E 47 3F    CMPY   #$473F
723B: 42 13 44    LDX    #$1344
723E: 49 53       LDS    ,--U
7240: 54 52 49    ADDD   #$5249
7243: 42 55 54    LDX    #$5554
7246: 49 4F 4E 40 LDS    [$4E40]
724A: 4F 52       CMPY   ,-U
724C: 40 45 58    LDD    #$4558
724F: 50 4F 52    CMPU   #$4F52
7252: 54 40 4F    ADDD   #$404F
7255: 46 40 2F    LDU    #$402F
7258: 42 D3 54    LDX    #$D354
725B: 48 49 53    LDS    #$4953
725E: 40 56 49    LDD    #$5649
7261: 44 45 4F    LDY    #$454F
7264: 40 47 41    LDD    #$4741
7267: 4D 45 40 4F CMPX   #$404F,?
726B: 55 54 53    ADDD   #$53,U
726E: 49 44 45    LDS    #$45,?
7271: 40 4F 46    LDD    #$4F46
7274: 40 2F 43    LDD    #$2F43
7277: 93          LSRA
7278: 4A 41 50    CMPD   #$4150
727B: 41 4E       LDD    [,?]
727D: 40 4D 41    LDD    #$4D41
7280: 59 40       STX    ,?+
7282: 56 49 4F    SUBD   #$494F
7285: 4C 41 54    CMPX   #$4154
7288: 45 40       LDY    ,?+
728A: 2F 44 53    EORB   #$53,?
728D: 54 52 41    ADDD   #$5241
7290: 44 45 4D    LDY    #$454D
7293: 41 52       LDD    ,-U
7295: 4B 40       CMPD   ,?+
7297: 4F 52       CMPY   ,-U
7299: 40 43 4F    LDD    #$434F
729C: 50 59 52    CMPU   #$5952
729F: 49 47 48 54 LDS    $4854
72A3: 40 4C 41    LDD    #$4C41
72A6: 57 53       SUBD   ,--U
72A8: 2F 45 13 41 EORB   #$1341,?
72AC: 4E 44 40    CMPY   #$4440
72AF: 4D 41       CMPX   ,?++
72B1: 59 40       STX    ,?+
72B3: 43 4F 4E 53 LDX    [$4E53]
72B7: 54 49 54    ADDD   #$4954
72BA: 55 54 45    ADDD   #$45,U
72BD: 40 41 40    LDD    #$4140
72C0: 43 52       LDX    ,-U
72C2: 49 4D 45 3D LDS    [#$453D,?]
72C6: 3F 42       TFR    X,DP
72C8: 15 4F       ADDB   #$4F
72CA: 4F 4F 4F 40 CMPY   [$4F40]
72CE: 4F 40       CMPY   ,?+
72D0: 4F 40       CMPY   ,?+
72D2: 40 40 40    LDD    #$4040
72D5: 4F 4F 4F 40 CMPY   [$4F40]
72D9: 4F 4F 4F 40 CMPY   [$4F40]
72DD: 4F 4F 40 2F CMPY   [$402F]
72E1: 42 55 4F    LDX    #$554F
72E4: 40 40 40    LDD    #$4040
72E7: 40 4F 40    LDD    #$4F40
72EA: 4F 40       CMPY   ,?+
72EC: 40 40 40    LDD    #$4040
72EF: 4F 40       CMPY   ,?+
72F1: 4F 40       CMPY   ,?+
72F3: 40 40 4F    LDD    #$404F
72F6: 40 40 4F    LDD    #$404F
72F9: 40 2F 42    LDD    #$2F42
72FC: 95 4F 40 4F LSR    [$404F]
7300: 4F 40       CMPY   ,?+
7302: 40 4F 40    LDD    #$4F40
7305: 40 4F 4F    LDD    #$4F4F
7308: 40 4F 4F    LDD    #$4F4F
730B: 4F 40       CMPY   ,?+
730D: 4F 4F 4F 40 CMPY   [$4F40]
7311: 40 4F 40    LDD    #$4F40
7314: 2F 42       EORB   ,-?
7316: D5          FCB    $D5
7317: 4F 40       CMPY   ,?+
7319: 40 4F 40    LDD    #$4F40
731C: 4F 40       CMPY   ,?+
731E: 4F 40       CMPY   ,?+
7320: 40 40 40    LDD    #$4040
7323: 4F 40       CMPY   ,?+
7325: 4F 40       CMPY   ,?+
7327: 4F 40       CMPY   ,?+
7329: 40 40 40    LDD    #$4040
732C: 4F 40       CMPY   ,?+
732E: 2F 43       EORB   ,--?
7330: 15 4F       ADDB   #$4F
7332: 4F 4F 4F 40 CMPY   [$4F40]
7336: 4F 40       CMPY   ,?+
7338: 4F 40       CMPY   ,?+
733A: 40 40 40    LDD    #$4040
733D: 4F 4F 4F 40 CMPY   [$4F40]
7341: 4F 4F 4F 40 CMPY   [$4F40]
7345: 4F 4F 4F 3F CMPY   [$4F3F]
7349: 89          INCA
734A: 24 89       ANDA   #$89
734C: 9D          ASLB
734D: 8B 45 8C 7F INC    #$-7381,?
7351: 91          TSTB
7352: FD          FCB    $FD
7353: 89          INCA
7354: 2D 89       EORB   #$89
7356: 4C 89 58    CMPX   #$8958
7359: 89          INCA
735A: EB          FCB    $EB
735B: 8A          INCB
735C: 01          FCB    $01
735D: 8A          INCB
735E: 32 8A       ORA    [?,?]
7360: 69 8A 90    LBHI   $FDF3
7363: 8A          INCB
7364: 9A          ASRB
7365: 8A          INCB
7366: BF 8B       ASLWA  [?,?]
7368: 34 8B       CMPA   #$8B
736A: 3A 8B       STA    [?,?]
736C: 68 8C 32    LBRA   $FFA1
736F: 8C          DECA
7370: 6F 8C 75    LBGT   $FFE8
7373: 8C          DECA
7374: 8E 8C B3    DEC    [<$B3]
7377: 8C          DECA
7378: C5 8D       NEGW   [?,?]
737A: 02          FCB    $02
737B: 8D          DECB
737C: 73 8D       BEQ    $730B
737E: C9 8D       DECW   [?,?]
7380: EA          FCB    $EA
7381: 8E 2F 8E 7C DEC    [$8E7C]
7385: 8E 85       DEC    ?,?
7387: 8E A9       DEC    [B,X]
7389: 8E C1       DEC    B,?
738B: EB          FCB    $EB
738C: 28 EB       BITA   #$EB
738E: 37 EB       CMPB   [?,S]
7390: 50 EB 6E    CMPU   #$EB6E
7393: EB          FCB    $EB
7394: 28 EB       BITA   #$EB
7396: 37 EB       CMPB   [?,S]
7398: 50 EB 6E    CMPU   #$EB6E
739B: EB          FCB    $EB
739C: 73 60       BEQ    $73FE
739E: FE          FCB    $FE
739F: 61 4C       BHI    $73ED
73A1: 61 9E       BHI    $7341
73A3: 61 F0       BHI    $7395
73A5: 62 3E       BCC    $73E5
73A7: 62 8C       BCC    $7335
73A9: 62 DE       BCC    $7389
73AB: 63 30       BNE    $73DD
73AD: 64 06       BVC    $73B5
73AF: 92 06       TST    ,?
73B1: 92 74 92    TST    #$-6E,PC
73B4: F1          FCB    $F1
73B5: 93          LSRA
73B6: 62 93       BCC    $734B
73B8: B3          MUL
73B9: 93          LSRA
73BA: CA          TSTD
73BB: 94          LSRB
73BC: 1A 94 66    ADCA   <$66
73BF: 94          LSRB
73C0: 90          TSTA
73C1: 94          LSRB
73C2: D0          BSETW  D,X,U
73C3: 95 00       LSR    ,?+
73C5: 95 3E       LSR    [,Y]
73C7: 95 4A       LSR    [,-?]
73C9: E4          FCB    $E4
73CA: FF          FCB    $FF
73CB: 80          CLRA
73CC: 14 00       ADDA   #$00
73CE: F0          FCB    $F0
73CF: 01          FCB    $01
73D0: A0          ROLA
73D1: E3          FCB    $E3
73D2: FF          FCB    $FF
73D3: 80          CLRA
73D4: 14 00       ADDA   #$00
73D6: 70 01       BRN    $73D9
73D8: A0          ROLA
73D9: E2          FCB    $E2
73DA: FF          FCB    $FF
73DB: 80          CLRA
73DC: 14 00       ADDA   #$00
73DE: F0          FCB    $F0
73DF: 01          FCB    $01
73E0: A0          ROLA
73E1: E1          FCB    $E1
73E2: FF          FCB    $FF
73E3: 80          CLRA
73E4: 14 00       ADDA   #$00
73E6: 70 01       BRN    $73E9
73E8: A0          ROLA
73E9: E0          FCB    $E0
73EA: FF          FCB    $FF
73EB: 80          CLRA
73EC: 14 00       ADDA   #$00
73EE: F0          FCB    $F0
73EF: 01          FCB    $01
73F0: A0          ROLA
73F1: DF          FCB    $DF
73F2: FF          FCB    $FF
73F3: 80          CLRA
73F4: 14 00       ADDA   #$00
73F6: 70 01       BRN    $73F9
73F8: A0          ROLA
73F9: 9F          RTI
73FA: 58 9F       STD    [D,?]
73FC: 81          CLRB
73FD: A0          ROLA
73FE: 03          FCB    $03
73FF: A0          ROLA
7400: BE A0       ASLDI  #$A0
7402: E0          FCB    $E0
7403: A0          ROLA
7404: F8          FCB    $F8
7405: A1          ROLB
7406: 42 A1 56    LDX    #$A156
7409: A1          ROLB
740A: A5 A1       ASRW   B,X
740C: AE          NOP
740D: A2 15 01 00 ROL    #$0100,?
7411: 30 FF       ORA    #$FF
7413: 00          FCB    $00
7414: 00          FCB    $00
7415: 00          FCB    $00
7416: 00          FCB    $00
7417: 01          FCB    $01
7418: 50 00 FD    CMPU   #$00FD
741B: 00          FCB    $00
741C: 00          FCB    $00
741D: 50 00 FF    CMPU   #$00FF
7420: 00          FCB    $00
7421: 38 00       SETLN  #$00
7423: 04          FCB    $04
7424: 00          FCB    $00
7425: 00          FCB    $00
7426: 00          FCB    $00
7427: 00          FCB    $00
7428: 00          FCB    $00
7429: 01          FCB    $01
742A: 00          FCB    $00
742B: 31 FF       ORB    #$FF
742D: 00          FCB    $00
742E: 00          FCB    $00
742F: 00          FCB    $00
7430: 00          FCB    $00
7431: 01          FCB    $01
7432: 50 00 02    CMPU   #$0002
7435: 00          FCB    $00
7436: 00          FCB    $00
7437: 50 00 00    CMPU   #$0000
743A: 00          FCB    $00
743B: 38 00       SETLN  #$00
743D: 03          FCB    $03
743E: 00          FCB    $00
743F: 00          FCB    $00
7440: 00          FCB    $00
7441: 00          FCB    $00
7442: 00          FCB    $00
7443: 01          FCB    $01
7444: 00          FCB    $00
7445: 10 FF       LDA    #$FF
7447: 00          FCB    $00
7448: 00          FCB    $00
7449: 00          FCB    $00
744A: 01          FCB    $01
744B: 01          FCB    $01
744C: 47 00       LDU    ,?+
744E: 00          FCB    $00
744F: 00          FCB    $00
7450: 00          FCB    $00
7451: 53 00       CMPS   ,?+
7453: 00          FCB    $00
7454: 00          FCB    $00
7455: 00          FCB    $00
7456: 00          FCB    $00
7457: 00          FCB    $00
7458: 00          FCB    $00
7459: 01          FCB    $01
745A: 00          FCB    $00
745B: 33 FF       ORB    [D,PC]
745D: 00          FCB    $00
745E: 00          FCB    $00
745F: 00          FCB    $00
7460: 00          FCB    $00
7461: 01          FCB    $01
7462: 10 00       LDA    #$00
7464: 00          FCB    $00
7465: 00          FCB    $00
7466: 00          FCB    $00
7467: 5F          FCB    $5F
7468: 00          FCB    $00
7469: 00          FCB    $00
746A: 00          FCB    $00
746B: 00          FCB    $00
746C: 00          FCB    $00
746D: 00          FCB    $00
746E: 00          FCB    $00
746F: 00          FCB    $00
7470: 0C 1D       PUSHS  X,DP,B,CC
7472: 2A 31       BITA   ,Y++
7474: 33 3B       ORB    [,--Y]
7476: 43 33       LDX    ,--Y
7478: A4 83       RORW   ?,?
747A: 99          ASRA
747B: F0          FCB    $F0
747C: 9A          ASRB
747D: 00          FCB    $00
747E: AB F2 9A    LBSR   $671B
7481: B8 9C       LSRDI  #$9C
7483: BE 9D       ASLDI  #$9D
7485: 87          NEGB
7486: 9D          ASLB
7487: DB          FCB    $DB
7488: 9D          ASLB
7489: F5          FCB    $F5
748A: 9E 0F 9D F5 ASL    [$9DF5]
748E: 9E 29       ASL    [,X++]
7490: 9E 0F A2 95 ASL    [$A295]
7494: A2 A8       ROL    [A,X]
7496: A2 D7       ROL    D,U
7498: A3 3E       LSRW   [,Y]
749A: A3 7F A3 AE LSRW   [$A3AE]
749E: A3 CA       LSRW   [?,?]
74A0: F4          FCB    $F4
74A1: C2          CLRD
74A2: F4          FCB    $F4
74A3: D0          BSETW  D,X,U
74A4: F4          FCB    $F4
74A5: DE          FCB    $DE
74A6: F4          FCB    $F4
74A7: EC          FCB    $EC
74A8: F4          FCB    $F4
74A9: FA          FCB    $FA
74AA: F5          FCB    $F5
74AB: 08 F5       LEAX   ?,PC
74AD: 16 F5       ADDA   ?,PC
74AF: 24 F5       ANDA   #$F5
74B1: 08 F4 B4    LEAX   <$B4
74B4: 61 E3       BHI    $7499
74B6: 61 E3       BHI    $749B
74B8: 60 00       BRA    $74BA
74BA: 60 00       BRA    $74BC
74BC: 60 00       BRA    $74BE
74BE: 61 EA       BHI    $74AA
74C0: FE          FCB    $FE
74C1: B0          ABX
74C2: 61 11       BHI    $74D5
74C4: 62 29       BCC    $74EF
74C6: 60 00       BRA    $74C8
74C8: 61 18       BHI    $74E2
74CA: 62 30       BCC    $74FC
74CC: 63 48       BNE    $7516
74CE: FE          FCB    $FE
74CF: B0          ABX
74D0: 6F 11 6E    LBGT   $8641
74D3: 54 6E 5B    ADDD   #$6E5B
74D6: 6D 43 6F    LBPL   $B848
74D9: 18 70       ADCA   #$70
74DB: 30 FE       ORA    #$FE
74DD: B0          ABX
74DE: 61 11       BHI    $74F1
74E0: 61 18       BHI    $74FA
74E2: 60 00       BRA    $74E4
74E4: 60 00       BRA    $74E6
74E6: 61 18       BHI    $7500
74E8: 62 30       BCC    $751A
74EA: FE          FCB    $FE
74EB: B0          ABX
74EC: 6F 8F 70    LBGT   $045F
74EF: ED          FCB    $ED
74F0: 6E 7E 6F    LBGE   $F362
74F3: 96          RORA
74F4: 70 F4       BRN    $74EA
74F6: 72 0C       BCS    $7504
74F8: FE          FCB    $FE
74F9: B0          ABX
74FA: 61 11       BHI    $750D
74FC: 62 29       BCC    $7527
74FE: 60 00       BRA    $7500
7500: 61 18       BHI    $751A
7502: 62 30       BCC    $7534
7504: 63 48       BNE    $754E
7506: FE          FCB    $FE
7507: B0          ABX
7508: 61 11       BHI    $751B
750A: 61 18       BHI    $7524
750C: 60 00       BRA    $750E
750E: 61 18       BHI    $7528
7510: 61 18       BHI    $752A
7512: 62 30       BCC    $7544
7514: FE          FCB    $FE
7515: B0          ABX
7516: 72 98       BCS    $74B0
7518: 73 B0       BEQ    $74CA
751A: 71 8E       BLS    $74AA
751C: 72 9F       BCS    $74BD
751E: 73 B7       BEQ    $74D7
7520: 74 CF       BVS    $74F1
7522: FE          FCB    $FE
7523: B0          ABX
7524: 66 BF       BGE    $74E5
7526: 68 8D 65    LBRA   $028E
7529: B5          DIV    X,B
752A: 66 F0       BGE    $751C
752C: 68 94 69    LBRA   $0998
752F: CF          BSET   A,X,U
7530: FE          FCB    $FE
7531: B0          ABX
7532: 9A          ASRB
7533: D6          FCB    $D6
7534: 9A          ASRB
7535: FE          FCB    $FE
7536: 9B 69       ASR    [,S++]
7538: 9B 69       ASR    [,S++]
753A: 9B E5       ASR    ?,S
753C: 9B 1A       ASR    [,-?]
753E: 9B 4C 9B    ASR    [#$-65,?]
7541: 5C 9A       STS    [?,?]
7543: A9 9A       JSR    [?,?]
7545: FE          FCB    $FE
7546: 9B 69       ASR    [,S++]
7548: 9B 69       ASR    [,S++]
754A: 9B E5       ASR    ?,S
754C: 9C          ASLA
754D: 19 9B       ADCB   #$9B
754F: 1A 9C 34    ADCA   [<$34]
7552: 9B 4C 9D    ASR    [#$-63,?]
7555: 4F 9D       CMPY   [?,?]
7557: 6A 9D 5B    LBCC   $12B5
755A: 9D          ASLB
755B: 74 9A       BVS    $74F7
755D: A9 9C 3B    JSR    [<$3B]
7560: 9D          ASLB
7561: F4          FCB    $F4
7562: 9E 41       ASL    ,?++
7564: 9E 64 9E    ASL    #$-62,S
7567: 74 9E       BVS    $7507
7569: 8F          RTS
756A: 9E AA       ASL    [?,X]
756C: 9E 4C 9E    ASL    [#$-62,?]
756F: CB 9E       TSTW   [?,?]
7571: DD          FCB    $DD
7572: 9F          RTI
7573: 0A 9F       LEAU   [D,?]
7575: 47 9E       LDU    [?,?]
7577: 41 9C A1    LDD    [<$A1]
757A: 9C          ASLA
757B: 85 9C 18    COM    [<$18]
757E: 9C          ASLA
757F: 18 9C       ADCA   #$9C
7581: 63 9C       BNE    $751F
7583: 18 9C       ADCA   #$9C
7585: 18 9C       ADCA   #$9C
7587: 41 00       LDD    ,?+
7589: 01          FCB    $01
758A: 00          FCB    $00
758B: 00          FCB    $00
758C: 01          FCB    $01
758D: 00          FCB    $00
758E: 01          FCB    $01
758F: 00          FCB    $00
7590: 00          FCB    $00
7591: 01          FCB    $01
7592: 9C          ASLA
7593: D6          FCB    $D6
7594: 9C          ASLA
7595: EA          FCB    $EA
7596: 9D          ASLB
7597: 01          FCB    $01
7598: 9D          ASLB
7599: 21 9D       SBCB   #$9D
759B: 32 06       ORA    ,?
759D: 07          FCB    $07
759E: 47 46       LDU    ,?
75A0: 09 06       LEAY   ,?
75A2: 07          FCB    $07
75A3: 46 06 E5    LDU    #$06E5
75A6: 36 14 84    CMPA   #$-7C,?
75A9: 00          FCB    $00
75AA: E0          FCB    $E0
75AB: 00          FCB    $00
75AC: E8          FCB    $E8
75AD: E6          FCB    $E6
75AE: 16 16       ADDA   ,?
75B0: 84          COMB
75B1: 00          FCB    $00
75B2: E0          FCB    $E0
75B3: 01          FCB    $01
75B4: 08 00       LEAX   ,?+
75B6: 00          FCB    $00
75B7: 00          FCB    $00
75B8: 01          FCB    $01
75B9: 00          FCB    $00
75BA: 01          FCB    $01
75BB: 01          FCB    $01
75BC: 01          FCB    $01
75BD: 00          FCB    $00
75BE: 01          FCB    $01
75BF: 01          FCB    $01
75C0: 01          FCB    $01
75C1: 01          FCB    $01
75C2: 01          FCB    $01
75C3: 01          FCB    $01
75C4: 01          FCB    $01
75C5: 04          FCB    $04
75C6: 03          FCB    $03
75C7: 02          FCB    $02
75C8: 01          FCB    $01
75C9: 00          FCB    $00
75CA: 01          FCB    $01
75CB: 02          FCB    $02
75CC: 03          FCB    $03
75CD: 04          FCB    $04
75CE: 05          FCB    $05
75CF: 06          FCB    $06
75D0: 07          FCB    $07
75D1: 08 07 06 05 LEAX   $0605
75D5: 82 88       CLR    [A,?]
75D7: 88 80       NEG    A,?
75D9: 86          NEGA
75DA: 80          CLRA
75DB: 82 8A       CLR    [?,?]
75DD: 80          CLRA
75DE: 8B 07 00 07 INC    $0007
75E2: 00          FCB    $00
75E3: 07          FCB    $07
75E4: 00          FCB    $00
75E5: 07          FCB    $07
75E6: 00          FCB    $00
75E7: 07          FCB    $07
75E8: 04          FCB    $04
75E9: 07          FCB    $07
75EA: 00          FCB    $00
75EB: 07          FCB    $07
75EC: 03          FCB    $03
75ED: 07          FCB    $07
75EE: 00          FCB    $00
75EF: 07          FCB    $07
75F0: 00          FCB    $00
75F1: 07          FCB    $07
75F2: 00          FCB    $00
75F3: 07          FCB    $07
75F4: 04          FCB    $04
75F5: 07          FCB    $07
75F6: 00          FCB    $00
75F7: 00          FCB    $00
75F8: 00          FCB    $00
75F9: 07          FCB    $07
75FA: 00          FCB    $00
75FB: 07          FCB    $07
75FC: 00          FCB    $00
75FD: 01          FCB    $01
75FE: 00          FCB    $00
75FF: 07          FCB    $07
7600: 00          FCB    $00
7601: 01          FCB    $01
7602: 00          FCB    $00
7603: 01          FCB    $01
7604: 00          FCB    $00
7605: 07          FCB    $07
7606: 06          FCB    $06
7607: 00          FCB    $00
7608: 01          FCB    $01
7609: 01          FCB    $01
760A: 01          FCB    $01
760B: 01          FCB    $01
760C: 01          FCB    $01
760D: 01          FCB    $01
760E: 01          FCB    $01
760F: 01          FCB    $01
7610: 01          FCB    $01
7611: 01          FCB    $01
7612: 00          FCB    $00
7613: 01          FCB    $01
7614: 01          FCB    $01
7615: 01          FCB    $01
7616: 01          FCB    $01
7617: 01          FCB    $01
7618: 01          FCB    $01
7619: 01          FCB    $01
761A: 01          FCB    $01
761B: 01          FCB    $01
761C: 01          FCB    $01
761D: 01          FCB    $01
761E: 01          FCB    $01
761F: 01          FCB    $01
7620: 01          FCB    $01
7621: 03          FCB    $03
7622: 03          FCB    $03
7623: 03          FCB    $03
7624: 03          FCB    $03
7625: 01          FCB    $01
7626: 01          FCB    $01
7627: 01          FCB    $01
7628: 01          FCB    $01
7629: 01          FCB    $01
762A: 01          FCB    $01
762B: 02          FCB    $02
762C: 02          FCB    $02
762D: 02          FCB    $02
762E: 02          FCB    $02
762F: 16 78       ADDA   [,PC+]
7631: 16 78       ADDA   [,PC+]
7633: 16 78       ADDA   [,PC+]
7635: 16 78       ADDA   [,PC+]
7637: 16 78       ADDA   [,PC+]
7639: 16 7C 16    ADDA   [#$16,PC]
763C: 7C 16 7C    LBVS   $8CBB
763F: 16 7C 16    ADDA   [#$16,PC]
7642: 66 16       BGE    $765A
7644: 72 16       BCS    $765C
7646: 72 16       BCS    $765E
7648: 72 16       BCS    $7660
764A: 72 16       BCS    $7662
764C: 72 16       BCS    $7664
764E: 64 16       BVC    $7666
7650: 64 16       BVC    $7668
7652: 64 16       BVC    $766A
7654: 64 16       BVC    $766C
7656: 64 A9       BVC    $7601
7658: 7B A9 6F    LBEQ   $1FCA
765B: A9 7B       JSR    [,--PC]
765D: A9 7B       JSR    [,--PC]
765F: A9 7B       JSR    [,--PC]
7661: A9 7B       JSR    [,--PC]
7663: A9 63       JSR    ,--S
7665: A9 7B       JSR    [,--PC]
7667: A9 7B       JSR    [,--PC]
7669: A9 7B       JSR    [,--PC]
766B: 04          FCB    $04
766C: 80          CLRA
766D: 01          FCB    $01
766E: 00          FCB    $00
766F: 01          FCB    $01
7670: 40 01 40    LDD    #$0140
7673: 01          FCB    $01
7674: 00          FCB    $00
7675: 01          FCB    $01
7676: 00          FCB    $00
7677: 01          FCB    $01
7678: 00          FCB    $00
7679: 01          FCB    $01
767A: 40 01 00    LDD    #$0100
767D: 00          FCB    $00
767E: 00          FCB    $00
767F: 01          FCB    $01
7680: 00          FCB    $00
7681: 00          FCB    $00
7682: 00          FCB    $00
7683: 01          FCB    $01
7684: 00          FCB    $00
7685: 01          FCB    $01
7686: 00          FCB    $00
7687: 00          FCB    $00
7688: 80          CLRA
7689: 01          FCB    $01
768A: 00          FCB    $00
768B: 00          FCB    $00
768C: 80          CLRA
768D: 01          FCB    $01
768E: 00          FCB    $00
768F: 01          FCB    $01
7690: 00          FCB    $00
7691: 10 00       LDA    #$00
7693: AE          NOP
7694: 6A AE 6A    LBCC   $2501
7697: AE          NOP
7698: CB AE       TSTW   [?,X]
769A: 6B AE 8A    LBNE   $2527
769D: AE          NOP
769E: 6A AF 0C    LBCC   $25AD
76A1: AE          NOP
76A2: 6A AE 6B    LBCC   $2510
76A5: 00          FCB    $00
76A6: 80          CLRA
76A7: 01          FCB    $01
76A8: 00          FCB    $00
76A9: 00          FCB    $00
76AA: A0          ROLA
76AB: 00          FCB    $00
76AC: C0 01       ROLDI  #$01
76AE: 20 01       SBCA   #$01
76B0: 40 02 A0    LDD    #$02A0
76B3: 02          FCB    $02
76B4: C0 02       ROLDI  #$02
76B6: E0          FCB    $E0
76B7: 03          FCB    $03
76B8: 00          FCB    $00
76B9: BD 3C BD    ASRWA  [#$-43,Y]
76BC: 41 BD       LDD    [?,Y]
76BE: 46 BD 41    LDU    #$BD41
76C1: C0 CD       ROLDI  #$CD
76C3: C0 F0       ROLDI  #$F0
76C5: C1 2B       ROLWA  [,--X]
76C7: B1          DAA
76C8: 97          RORB
76C9: B1          DAA
76CA: AE          NOP
76CB: B2          SEX
76CC: 1A B2       ADCA   ?,Y
76CE: 38 B2       SETLN  #$B2
76D0: 46 B2 4C    LDU    #$B24C
76D3: B2          SEX
76D4: 81          CLRB
76D5: B3          MUL
76D6: 1B B2       ADCB   ?,Y
76D8: A9 B2       JSR    ?,Y
76DA: D6          FCB    $D6
76DB: B3          MUL
76DC: 1C B3       SUBA   #$B3
76DE: 8B B3       INC    ?,Y
76E0: 29 B3       BITB   #$B3
76E2: 37 B3       CMPB   ?,Y
76E4: 43 B3       LDX    ?,Y
76E6: 4F B3       CMPY   ?,Y
76E8: 68 B1 8A    LBRA   $2875
76EB: B3          MUL
76EC: 1B B3       ADCB   ?,Y
76EE: 1B B3       ADCB   ?,Y
76F0: 1B B3       ADCB   ?,Y
76F2: 1B B3       ADCB   ?,Y
76F4: 1B B3       ADCB   ?,Y
76F6: 1B B2       ADCB   ?,Y
76F8: 8D          DECB
76F9: B3          MUL
76FA: 1B B3       ADCB   ?,Y
76FC: AA B3       BSR    $76B1
76FE: E0          FCB    $E0
76FF: B4          LMUL
7700: C3 B4 D0    CLRW   <$D0
7703: B5          DIV    X,B
7704: 66 B3       BGE    $76B9
7706: FE          FCB    $FE
7707: B4          LMUL
7708: 15 B4       ADDB   #$B4
770A: 2C B4       EORA   #$B4
770C: 35 BE       CMPB   #$BE
770E: BD BF       ASRWA  [D,Y]
7710: 16 BF       ADDA   [D,Y]
7712: 67 C2       BGT    $76D6
7714: CE          ABSD
7715: C2          CLRD
7716: CE          ABSD
7717: C2          CLRD
7718: CE          ABSD
7719: C2          CLRD
771A: CE          ABSD
771B: C1 53       ROLWA  ,--U
771D: C1 91       ROLWA  B,?
771F: C1 A8       ROLWA  [A,X]
7721: 00          FCB    $00
7722: 00          FCB    $00
7723: F7          FCB    $F7
7724: 33 F7       ORB    D,PC
7726: 3B F7       STB    D,PC
7728: 43 F7       LDX    D,PC
772A: 4B F7       CMPD   D,PC
772C: 53 F7       CMPS   D,PC
772E: 5B F7       STU    D,PC
7730: 63 F7       BNE    $7729
7732: 6B C1 BF    LBNE   $38F4
7735: C1 E2       ROLWA  ?,S
7737: C2          CLRD
7738: 10 00       LDA    #$00
773A: 00          FCB    $00
773B: C0 AA       ROLDI  #$AA
773D: C1 F9       ROLWA  [B,PC]
773F: C2          CLRD
7740: 10 00       LDA    #$00
7742: 00          FCB    $00
7743: C1 BF       ROLWA  [D,Y]
7745: C1 E2       ROLWA  ?,S
7747: C2          CLRD
7748: 27 00       ANDB   ,?+
774A: 00          FCB    $00
774B: C0 AA       ROLDI  #$AA
774D: C1 F9       ROLWA  [B,PC]
774F: C2          CLRD
7750: 27 00       ANDB   ,?+
7752: 00          FCB    $00
7753: C0 AA       ROLDI  #$AA
7755: C1 F9       ROLWA  [B,PC]
7757: C2          CLRD
7758: 55 00       ADDD   ,?+
775A: 00          FCB    $00
775B: C1 BF       ROLWA  [D,Y]
775D: C1 E2       ROLWA  ?,S
775F: C2          CLRD
7760: 55 00       ADDD   ,?+
7762: 00          FCB    $00
7763: C0 AA       ROLDI  #$AA
7765: C1 F9       ROLWA  [B,PC]
7767: C2          CLRD
7768: 3E 00       EXG    A,A
776A: 00          FCB    $00
776B: C1 BF       ROLWA  [D,Y]
776D: C1 E2       ROLWA  ?,S
776F: C2          CLRD
7770: 3E 00       EXG    A,A
7772: 00          FCB    $00
7773: F7          FCB    $F7
7774: 8B F7       INC    D,PC
7776: 93          LSRA
7777: F7          FCB    $F7
7778: 9B F7       ASR    D,PC
777A: A3 F7       LSRW   D,PC
777C: 8B F7       INC    D,PC
777E: 93          LSRA
777F: F7          FCB    $F7
7780: 9B F7       ASR    D,PC
7782: AB C2 F6    LBSR   $3A7B
7785: C2          CLRD
7786: F6          FCB    $F6
7787: C3 26       CLRW   ,X
7789: 00          FCB    $00
778A: 00          FCB    $00
778B: C3 D5       CLRW   ?,U
778D: C3 D5       CLRW   ?,U
778F: C4          NEGD
7790: 6A 00 00    LBCC   $7793
7793: C3 56       CLRW   ,U
7795: C3 56       CLRW   ,U
7797: C3 A7       CLRW   D,X
7799: 00          FCB    $00
779A: 00          FCB    $00
779B: C3 56       CLRW   ,U
779D: C3 56       CLRW   ,U
779F: C3 BE       CLRW   [?,Y]
77A1: 00          FCB    $00
77A2: 00          FCB    $00
77A3: C3 D5       CLRW   ?,U
77A5: C3 D5       CLRW   ?,U
77A7: C4          NEGD
77A8: A4 00       RORW   ,?+
77AA: 00          FCB    $00
77AB: C3 56       CLRW   ,U
77AD: C3 56       CLRW   ,U
77AF: C4          NEGD
77B0: BB 00       RORWA  ,?+
77B2: 00          FCB    $00
77B3: BF 91       ASLWA  B,?
77B5: BF ED       ASLWA  [?,S]
77B7: BF ED       ASLWA  [?,S]
77B9: BF 91       ASLWA  B,?
77BB: BA 8A       RORDI  #$8A
77BD: BD C7       ASRWA  D,?
77BF: BC FF       ASRDI  #$FF
77C1: B7          MOVE   Y,X,U
77C2: BD B9       ASRWA  [B,Y]
77C4: EF          FCB    $EF
77C5: BA 17       RORDI  #$17
77C7: BA 17       RORDI  #$17
77C9: B8 C9       LSRDI  #$C9
77CB: B9 F8       LSRWA  [A,PC]
77CD: B9 E9       LSRWA  [B,S]
77CF: BF A9       ASLWA  [B,X]
77D1: C0 39       ROLDI  #$39
77D3: C0 05       ROLDI  #$05
77D5: C0 39       ROLDI  #$39
77D7: BE BC       ASLDI  #$BC
77D9: BE D7       ASLDI  #$D7
77DB: BF 67 BF 67 ASLWA  $BF67
77DF: BE BC       ASLDI  #$BC
77E1: BF 67 BF 2D ASLWA  $BF2D
77E5: BF 67 BE 8D ASLWA  $BE8D
77E9: C5 6B       NEGW   [,--S]
77EB: C4          NEGD
77EC: D2          FCB    $D2
77ED: CA          TSTD
77EE: 5A C6       STY    ?,?
77F0: 27 C8       ANDB   [A,?]
77F2: 17 C7       ADDB   D,?
77F4: B4          LMUL
77F5: CA          TSTD
77F6: 5A C6       STY    ?,?
77F8: 6B C7 38    LBNE   $3F33
77FB: C6          INCD
77FC: C2          CLRD
77FD: CA          TSTD
77FE: 5A FF       STY    [D,PC]
7800: 06          FCB    $06
7801: 02          FCB    $02
7802: FF          FCB    $FF
7803: 04          FCB    $04
7804: 05          FCB    $05
7805: 03          FCB    $03
7806: FF          FCB    $FF
7807: 00          FCB    $00
7808: 07          FCB    $07
7809: 01          FCB    $01
780A: FF          FCB    $FF
780B: FF          FCB    $FF
780C: FF          FCB    $FF
780D: FF          FCB    $FF
780E: FF          FCB    $FF
780F: BE 5A       ASLDI  #$5A
7811: BE 61       ASLDI  #$61
7813: BE 53       ASLDI  #$53
7815: BE 61       ASLDI  #$61
7817: BE 5A       ASLDI  #$5A
7819: BE 61       ASLDI  #$61
781B: BE 53       ASLDI  #$53
781D: BE 61       ASLDI  #$61
781F: 60 00       BRA    $7821
7821: 60 84       BRA    $77A7
7823: 61 02       BHI    $7827
7825: 61 80       BHI    $77A7
7827: EA          FCB    $EA
7828: 38 EA       SETLN  #$EA
782A: 33 EA       ORB    [?,S]
782C: 2E EA       EORA   [?,S]
782E: 29 EA       BITB   #$EA
7830: 0B EA       LEAS   [?,S]
7832: 0B EA       LEAS   [?,S]
7834: 0B EA       LEAS   [?,S]
7836: 0B EA       LEAS   [?,S]
7838: 06          FCB    $06
7839: EA          FCB    $EA
783A: 06          FCB    $06
783B: EA          FCB    $EA
783C: 6A EA 6A    LBCC   $62A9
783F: EA          FCB    $EA
7840: 06          FCB    $06
7841: EA          FCB    $EA
7842: 06          FCB    $06
7843: EA          FCB    $EA
7844: 6A EA 0B    LBCC   $6252
7847: EA          FCB    $EA
7848: 0B EA       LEAS   [?,S]
784A: 0B EA       LEAS   [?,S]
784C: 0B EA       LEAS   [?,S]
784E: E2          FCB    $E2
784F: EA          FCB    $EA
7850: 0B B7       LEAS   D,Y
7852: AC EA       DBJNZ  $783E
7854: 24 EA       ANDA   #$EA
7856: A1          ROLB
7857: B7          MOVE   Y,X,U
7858: AC EA       DBJNZ  $7844
785A: A1          ROLB
785B: EA          FCB    $EA
785C: 0B 04 E0    LEAS   #$-20,?
785F: 85 04 E2    COM    #$-1E,?
7862: 85 04 E4    COM    #$-1C,?
7865: 85 04 E6    COM    #$-1A,?
7868: 85 F8       COM    [A,PC]
786A: B1          DAA
786B: 85 F8       COM    [A,PC]
786D: B3          MUL
786E: 87          NEGB
786F: F8          FCB    $F8
7870: B5          DIV    X,B
7871: 87          NEGB
7872: F8          FCB    $F8
7873: B7          MOVE   Y,X,U
7874: 87          NEGB
7875: F8          FCB    $F8
7876: B9 88       LSRWA  [A,?]
7878: F8          FCB    $F8
7879: BB 82       RORWA  ?,?
787B: F8          FCB    $F8
787C: BD 86       ASRWA  ?,?
787E: F8          FCB    $F8
787F: BF 86       ASLWA  ?,?
7881: F8          FCB    $F8
7882: C1 86       ROLWA  ?,?
7884: F8          FCB    $F8
7885: C3 87       CLRW   D,?
7887: F8          FCB    $F8
7888: C5 87       NEGW   D,?
788A: F8          FCB    $F8
788B: C7 87       INCW   D,?
788D: F8          FCB    $F8
788E: C9 87       DECW   D,?
7890: F8          FCB    $F8
7891: CB 87       TSTW   D,?
7893: F8          FCB    $F8
7894: CD          ABSB
7895: 86          NEGA
7896: F8          FCB    $F8
7897: CF          BSET   A,X,U
7898: 87          NEGB
7899: F8          FCB    $F8
789A: D1          FCB    $D1
789B: 86          NEGA
789C: F8          FCB    $F8
789D: D3          FCB    $D3
789E: 86          NEGA
789F: F8          FCB    $F8
78A0: D5          FCB    $D5
78A1: 86          NEGA
78A2: F8          FCB    $F8
78A3: D7          FCB    $D7
78A4: 86          NEGA
78A5: F8          FCB    $F8
78A6: D9          FCB    $D9
78A7: 86          NEGA
78A8: F8          FCB    $F8
78A9: DB          FCB    $DB
78AA: 87          NEGB
78AB: F8          FCB    $F8
78AC: DD          FCB    $DD
78AD: 87          NEGB
78AE: F8          FCB    $F8
78AF: DF          FCB    $DF
78B0: 81          CLRB
78B1: 70 95       BRN    $7848
78B3: 6F AB 71    LBGT   $2427
78B6: F3          FCB    $F3
78B7: 74 39       BVS    $78F2
78B9: 7D B9 7C    LBMI   $3238
78BC: 07          FCB    $07
78BD: 70 E6       BRN    $78A5
78BF: 72 9B       BCS    $785C
78C1: 74 58       BVS    $791B
78C3: 76 72       BLT    $7937
78C5: 77 01       BLE    $78C8
78C7: 77 CB       BLE    $7894
78C9: 78 5F 79    LBRN   $D845
78CC: 66 76       BGE    $7944
78CE: DC          FCB    $DC
78CF: 7A 7B 78    LBCS   $F44A
78D2: 76 79       BLT    $794D
78D4: BF 7B       ASLWA  [,--PC]
78D6: 52 7C 80    CMPS   #$7C80
78D9: 7E 31 7B    LBLT   $AA57
78DC: D7          FCB    $D7
78DD: 7D 6B 7A    LBMI   $E45A
78E0: 06          FCB    $06
78E1: F9          FCB    $F9
78E2: 19 F9       ADCB   #$F9
78E4: 19 F9       ADCB   #$F9
78E6: 19 F9       ADCB   #$F9
78E8: 19 F9       ADCB   #$F9
78EA: 59 F9       STX    [B,PC]
78EC: 9E F9       ASL    [B,PC]
78EE: B6          BMOVE  Y,X,U
78EF: F9          FCB    $F9
78F0: CF          BSET   A,X,U
78F1: F9          FCB    $F9
78F2: E9          FCB    $E9
78F3: FA          FCB    $FA
78F4: 01          FCB    $01
78F5: FA          FCB    $FA
78F6: 15 FA       ADDB   #$FA
78F8: 2E FA       EORA   [?,PC]
78FA: 47 FA       LDU    [?,PC]
78FC: 62 FA       BCC    $78F8
78FE: 75 FA       BMI    $78FA
7900: 8A          INCB
7901: FA          FCB    $FA
7902: 8A          INCB
7903: FA          FCB    $FA
7904: 8A          INCB
7905: FA          FCB    $FA
7906: 9D          ASLB
7907: FA          FCB    $FA
7908: B9 FA       LSRWA  [?,PC]
790A: CE          ABSD
790B: FA          FCB    $FA
790C: E4          FCB    $E4
790D: FA          FCB    $FA
790E: FC          FCB    $FC
790F: FB          FCB    $FB
7910: 12 FB       LDA    [?,PC]
7912: 2A FB       BITA   [?,PC]
7914: 3F FB       TFR    Y,PC
7916: 56 FB 69    SUBD   #$FB69
7919: 00          FCB    $00
791A: 00          FCB    $00
791B: 00          FCB    $00
791C: 00          FCB    $00
791D: 0B 0C 0C    LEAS   [#$0C,?]
7920: 00          FCB    $00
7921: 00          FCB    $00
7922: 0B 0C 27    LEAS   [#$27,?]
7925: 28 0C       BITA   #$0C
7927: 0B 0C 22    LEAS   [#$22,?]
792A: 24 00       ANDA   #$00
792C: 00          FCB    $00
792D: 00          FCB    $00
792E: 00          FCB    $00
792F: 00          FCB    $00
7930: 00          FCB    $00
7931: 00          FCB    $00
7932: 00          FCB    $00
7933: 00          FCB    $00
7934: 00          FCB    $00
7935: 00          FCB    $00
7936: 00          FCB    $00
7937: 00          FCB    $00
7938: 00          FCB    $00
7939: 00          FCB    $00
793A: 00          FCB    $00
793B: 23 00       SBCB   ,?+
793D: 25 00       ANDB   #$00
793F: 00          FCB    $00
7940: 00          FCB    $00
7941: 00          FCB    $00
7942: 23 0B       SBCB   [,--?]
7944: 0C 00       PUSHS  
7946: 0C 00       PUSHS  
7948: 0B 0B       LEAS   [,--?]
794A: 33 33       ORB    ,--Y
794C: 33 00       ORB    ,?+
794E: 00          FCB    $00
794F: 00          FCB    $00
7950: 00          FCB    $00
7951: 38 39       SETLN  #$39
7953: 3A 3B       STA    [,--Y]
7955: 0B 00       LEAS   ,?+
7957: 0B 3F 00 01 LEAS   [$0001]
795B: 02          FCB    $02
795C: 03          FCB    $03
795D: 03          FCB    $03
795E: 03          FCB    $03
795F: 06          FCB    $06
7960: 07          FCB    $07
7961: 08 09       LEAX   [,?++]
7963: 0A 0B       LEAU   [,--?]
7965: 0C 0D       PUSHS  DP,B,CC
7967: 0E 0F       PULLS  CC,D,DP
7969: 10 11       LDA    #$11
796B: 12 13       LDA    ,--?
796D: 14 15       ADDA   #$15
796F: 16 17 18 19 ADDA   $1819
7973: 1A 1B       ADCA   [,--?]
7975: 26 1D 1E 1F ANDA   [#$1E1F,?]
7979: 20 21       SBCA   #$21
797B: 22 23       SBCA   ,--X
797D: 24 25       ANDA   #$25
797F: 1C 27       SUBA   #$27
7981: 36 37 38 2B CMPA   $382B
7985: 2C 2D       EORA   #$2D
7987: 2E 2F 32 31 EORA   [$3231]
798B: 32 33       ORA    ,--Y
798D: 34 35       CMPA   #$35
798F: 36 37 38 39 CMPA   $3839
7993: 3A 3B       STA    [,--Y]
7995: 3C 3D       ANDCC  #$3D
7997: 3E 3F       EXG    PC,Y
7999: 40 41 42    LDD    #$4142
799C: 43 44 00    LDX    #$00,?
799F: 00          FCB    $00
79A0: 00          FCB    $00
79A1: 00          FCB    $00
79A2: 0B 0C 0C    LEAS   [#$0C,?]
79A5: 00          FCB    $00
79A6: 00          FCB    $00
79A7: 0B 0C 00    LEAS   [#$00,?]
79AA: 00          FCB    $00
79AB: 0B 0B       LEAS   [,--?]
79AD: 0C 10       PUSHS  X
79AF: 11 00       LDB    #$00
79B1: 00          FCB    $00
79B2: 00          FCB    $00
79B3: 00          FCB    $00
79B4: 00          FCB    $00
79B5: 00          FCB    $00
79B6: 00          FCB    $00
79B7: 00          FCB    $00
79B8: 00          FCB    $00
79B9: 00          FCB    $00
79BA: 0B 0C 0C    LEAS   [#$0C,?]
79BD: 00          FCB    $00
79BE: 00          FCB    $00
79BF: 0B 0C 00    LEAS   [#$00,?]
79C2: 00          FCB    $00
79C3: 0B 0B       LEAS   [,--?]
79C5: 0C 10       PUSHS  X
79C7: 11 00       LDB    #$00
79C9: 00          FCB    $00
79CA: 14 00       ADDA   #$00
79CC: 18 00       ADCA   #$00
79CE: 00          FCB    $00
79CF: 00          FCB    $00
79D0: 00          FCB    $00
79D1: 00          FCB    $00
79D2: 00          FCB    $00
79D3: 0B 0C 0C    LEAS   [#$0C,?]
79D6: 00          FCB    $00
79D7: 00          FCB    $00
79D8: 0B 0C 00    LEAS   [#$00,?]
79DB: 00          FCB    $00
79DC: 0B 0B       LEAS   [,--?]
79DE: 0C 10       PUSHS  X
79E0: 11 00       LDB    #$00
79E2: 15 00       ADDB   #$00
79E4: 00          FCB    $00
79E5: 00          FCB    $00
79E6: 00          FCB    $00
79E7: 00          FCB    $00
79E8: 00          FCB    $00
79E9: 00          FCB    $00
79EA: 13 13       LDB    ,--?
79EC: 13 13       LDB    ,--?
79EE: 13 13       LDB    ,--?
79F0: 13 13       LDB    ,--?
79F2: 13 13       LDB    ,--?
79F4: 16 16       ADDA   ,?
79F6: 13 13       LDB    ,--?
79F8: 13 11       LDB    ,?++
79FA: 12 12       LDA    ,-?
79FC: 13 00       LDB    ,?+
79FE: 00          FCB    $00
79FF: 16 16       ADDA   ,?
7A01: 00          FCB    $00
7A02: 00          FCB    $00
7A03: 00          FCB    $00
7A04: 00          FCB    $00
7A05: 0B 0C 0C    LEAS   [#$0C,?]
7A08: 00          FCB    $00
7A09: 00          FCB    $00
7A0A: 0B 0C 00    LEAS   [#$00,?]
7A0D: 00          FCB    $00
7A0E: 0B 0B       LEAS   [,--?]
7A10: 0C 10       PUSHS  X
7A12: 11 00       LDB    #$00
7A14: 00          FCB    $00
7A15: 00          FCB    $00
7A16: 00          FCB    $00
7A17: 00          FCB    $00
7A18: 00          FCB    $00
7A19: 0B 0C 0C    LEAS   [#$0C,?]
7A1C: 00          FCB    $00
7A1D: 00          FCB    $00
7A1E: 00          FCB    $00
7A1F: 00          FCB    $00
7A20: 00          FCB    $00
7A21: 00          FCB    $00
7A22: 0C 0B       PUSHS  DP,A,CC
7A24: 0C 10       PUSHS  X
7A26: 11 00       LDB    #$00
7A28: 00          FCB    $00
7A29: 00          FCB    $00
7A2A: 00          FCB    $00
7A2B: 00          FCB    $00
7A2C: 17 17 00 00 ADDB   $0000
7A30: 00          FCB    $00
7A31: 00          FCB    $00
7A32: 0B 0C 0C    LEAS   [#$0C,?]
7A35: 00          FCB    $00
7A36: 00          FCB    $00
7A37: 00          FCB    $00
7A38: 00          FCB    $00
7A39: 00          FCB    $00
7A3A: 00          FCB    $00
7A3B: 0C 0B       PUSHS  DP,A,CC
7A3D: 0C 10       PUSHS  X
7A3F: 11 00       LDB    #$00
7A41: 00          FCB    $00
7A42: 00          FCB    $00
7A43: 00          FCB    $00
7A44: 00          FCB    $00
7A45: 00          FCB    $00
7A46: 18 00       ADCA   #$00
7A48: 00          FCB    $00
7A49: 00          FCB    $00
7A4A: 00          FCB    $00
7A4B: 0B 0C 0C    LEAS   [#$0C,?]
7A4E: 00          FCB    $00
7A4F: 00          FCB    $00
7A50: 0B 0C 00    LEAS   [#$00,?]
7A53: 00          FCB    $00
7A54: 0B 0B       LEAS   [,--?]
7A56: 0C 10       PUSHS  X
7A58: 11 00       LDB    #$00
7A5A: 00          FCB    $00
7A5B: 00          FCB    $00
7A5C: 00          FCB    $00
7A5D: 00          FCB    $00
7A5E: 00          FCB    $00
7A5F: 19 00       ADCB   #$00
7A61: 00          FCB    $00
7A62: 00          FCB    $00
7A63: 0B 0B       LEAS   [,--?]
7A65: 0B 0B       LEAS   [,--?]
7A67: 0B 0B       LEAS   [,--?]
7A69: 0B 0B       LEAS   [,--?]
7A6B: 0B 0B       LEAS   [,--?]
7A6D: 0B 0B       LEAS   [,--?]
7A6F: 0B 0B       LEAS   [,--?]
7A71: 0B 10       LEAS   ,?+
7A73: 11 00       LDB    #$00
7A75: 00          FCB    $00
7A76: 00          FCB    $00
7A77: 00          FCB    $00
7A78: 00          FCB    $00
7A79: 0B 0C 0C    LEAS   [#$0C,?]
7A7C: 00          FCB    $00
7A7D: 00          FCB    $00
7A7E: 0B 0C 00    LEAS   [#$00,?]
7A81: 00          FCB    $00
7A82: 0B 0B       LEAS   [,--?]
7A84: 0C 10       PUSHS  X
7A86: 11 12       LDB    #$12
7A88: 00          FCB    $00
7A89: 00          FCB    $00
7A8A: 00          FCB    $00
7A8B: 00          FCB    $00
7A8C: 00          FCB    $00
7A8D: 00          FCB    $00
7A8E: 0B 0C 0C    LEAS   [#$0C,?]
7A91: 00          FCB    $00
7A92: 00          FCB    $00
7A93: 0B 0C 00    LEAS   [#$00,?]
7A96: 00          FCB    $00
7A97: 0B 0B       LEAS   [,--?]
7A99: 0C 10       PUSHS  X
7A9B: 11 12       LDB    #$12
7A9D: 00          FCB    $00
7A9E: 00          FCB    $00
7A9F: 00          FCB    $00
7AA0: 00          FCB    $00
7AA1: 00          FCB    $00
7AA2: 00          FCB    $00
7AA3: 00          FCB    $00
7AA4: 00          FCB    $00
7AA5: 00          FCB    $00
7AA6: 00          FCB    $00
7AA7: 00          FCB    $00
7AA8: 00          FCB    $00
7AA9: 00          FCB    $00
7AAA: 00          FCB    $00
7AAB: 00          FCB    $00
7AAC: 00          FCB    $00
7AAD: 10 11       LDA    #$11
7AAF: 0B 13       LEAS   ,--?
7AB1: 15 16       ADDB   #$16
7AB3: 17 18       ADDB   [,?+]
7AB5: 19 1A       ADCB   #$1A
7AB7: 1B 14 00    ADCB   #$00,?
7ABA: 00          FCB    $00
7ABB: 00          FCB    $00
7ABC: 00          FCB    $00
7ABD: 00          FCB    $00
7ABE: 00          FCB    $00
7ABF: 00          FCB    $00
7AC0: 00          FCB    $00
7AC1: 00          FCB    $00
7AC2: 00          FCB    $00
7AC3: 00          FCB    $00
7AC4: 00          FCB    $00
7AC5: 00          FCB    $00
7AC6: 00          FCB    $00
7AC7: 00          FCB    $00
7AC8: 00          FCB    $00
7AC9: 10 11       LDA    #$11
7ACB: 0B 00       LEAS   ,?+
7ACD: 00          FCB    $00
7ACE: 00          FCB    $00
7ACF: 00          FCB    $00
7AD0: 00          FCB    $00
7AD1: 00          FCB    $00
7AD2: 00          FCB    $00
7AD3: 00          FCB    $00
7AD4: 00          FCB    $00
7AD5: 00          FCB    $00
7AD6: 00          FCB    $00
7AD7: 00          FCB    $00
7AD8: 00          FCB    $00
7AD9: 00          FCB    $00
7ADA: 00          FCB    $00
7ADB: 00          FCB    $00
7ADC: 00          FCB    $00
7ADD: 00          FCB    $00
7ADE: 10 11       LDA    #$11
7AE0: 0B 13       LEAS   ,--?
7AE2: 00          FCB    $00
7AE3: 00          FCB    $00
7AE4: 00          FCB    $00
7AE5: 00          FCB    $00
7AE6: 00          FCB    $00
7AE7: 00          FCB    $00
7AE8: 00          FCB    $00
7AE9: 00          FCB    $00
7AEA: 00          FCB    $00
7AEB: 00          FCB    $00
7AEC: 00          FCB    $00
7AED: 00          FCB    $00
7AEE: 00          FCB    $00
7AEF: 00          FCB    $00
7AF0: 00          FCB    $00
7AF1: 00          FCB    $00
7AF2: 00          FCB    $00
7AF3: 00          FCB    $00
7AF4: 10 11       LDA    #$11
7AF6: 0B 13       LEAS   ,--?
7AF8: 00          FCB    $00
7AF9: 00          FCB    $00
7AFA: 00          FCB    $00
7AFB: 00          FCB    $00
7AFC: 00          FCB    $00
7AFD: 00          FCB    $00
7AFE: 00          FCB    $00
7AFF: 00          FCB    $00
7B00: 00          FCB    $00
7B01: 00          FCB    $00
7B02: 00          FCB    $00
7B03: 00          FCB    $00
7B04: 00          FCB    $00
7B05: 00          FCB    $00
7B06: 00          FCB    $00
7B07: 00          FCB    $00
7B08: 00          FCB    $00
7B09: 00          FCB    $00
7B0A: 00          FCB    $00
7B0B: 00          FCB    $00
7B0C: 10 11       LDA    #$11
7B0E: 0B 00       LEAS   ,?+
7B10: 00          FCB    $00
7B11: 00          FCB    $00
7B12: 00          FCB    $00
7B13: 00          FCB    $00
7B14: 00          FCB    $00
7B15: 00          FCB    $00
7B16: 00          FCB    $00
7B17: 00          FCB    $00
7B18: 00          FCB    $00
7B19: 00          FCB    $00
7B1A: 00          FCB    $00
7B1B: 00          FCB    $00
7B1C: 00          FCB    $00
7B1D: 00          FCB    $00
7B1E: 00          FCB    $00
7B1F: 00          FCB    $00
7B20: 00          FCB    $00
7B21: 00          FCB    $00
7B22: 10 11       LDA    #$11
7B24: 0B 00       LEAS   ,?+
7B26: 00          FCB    $00
7B27: 00          FCB    $00
7B28: 00          FCB    $00
7B29: 10 00       LDA    #$00
7B2B: 00          FCB    $00
7B2C: 00          FCB    $00
7B2D: 00          FCB    $00
7B2E: 00          FCB    $00
7B2F: 00          FCB    $00
7B30: 00          FCB    $00
7B31: 00          FCB    $00
7B32: 00          FCB    $00
7B33: 00          FCB    $00
7B34: 00          FCB    $00
7B35: 00          FCB    $00
7B36: 00          FCB    $00
7B37: 00          FCB    $00
7B38: 00          FCB    $00
7B39: 00          FCB    $00
7B3A: 10 11       LDA    #$11
7B3C: 0B 00       LEAS   ,?+
7B3E: 00          FCB    $00
7B3F: 00          FCB    $00
7B40: 00          FCB    $00
7B41: 00          FCB    $00
7B42: 00          FCB    $00
7B43: 00          FCB    $00
7B44: 00          FCB    $00
7B45: 00          FCB    $00
7B46: 00          FCB    $00
7B47: 00          FCB    $00
7B48: 00          FCB    $00
7B49: 00          FCB    $00
7B4A: 00          FCB    $00
7B4B: 00          FCB    $00
7B4C: 00          FCB    $00
7B4D: 00          FCB    $00
7B4E: 00          FCB    $00
7B4F: 10 11       LDA    #$11
7B51: 0B 00       LEAS   ,?+
7B53: 00          FCB    $00
7B54: 00          FCB    $00
7B55: 10 00       LDA    #$00
7B57: 00          FCB    $00
7B58: 00          FCB    $00
7B59: 00          FCB    $00
7B5A: 0B 0C 0C    LEAS   [#$0C,?]
7B5D: 00          FCB    $00
7B5E: 00          FCB    $00
7B5F: 00          FCB    $00
7B60: 00          FCB    $00
7B61: 00          FCB    $00
7B62: 00          FCB    $00
7B63: 0B 0B       LEAS   [,--?]
7B65: 0C 10       PUSHS  X
7B67: 11 00       LDB    #$00
7B69: 00          FCB    $00
7B6A: 01          FCB    $01
7B6B: 02          FCB    $02
7B6C: 03          FCB    $03
7B6D: 04          FCB    $04
7B6E: 05          FCB    $05
7B6F: 06          FCB    $06
7B70: 07          FCB    $07
7B71: 08 09       LEAX   [,?++]
7B73: 0A 0B       LEAU   [,--?]
7B75: 0C 0D       PUSHS  DP,B,CC
7B77: 0E 0F       PULLS  CC,D,DP
7B79: CB 89       TSTW   [B,?]
7B7B: D2          FCB    $D2
7B7C: 7E CD BB    LBLT   $493A
7B7F: D0          BSETW  D,X,U
7B80: 31 D2       ORB    #$D2
7B82: 07          FCB    $07
7B83: D2          FCB    $D2
7B84: A9 D3       JSR    ?,U
7B86: 44 CB 93    LDY    #$CB93
7B89: D0          BSETW  D,X,U
7B8A: 3B D0       STB    A,U
7B8C: 7A D0 91    LBCS   $4C20
7B8F: D0          BSETW  D,X,U
7B90: A5 D1       ASRW   B,U
7B92: B4          LMUL
7B93: D1          FCB    $D1
7B94: D3          FCB    $D3
7B95: D1          FCB    $D1
7B96: DA          FCB    $DA
7B97: D1          FCB    $D1
7B98: FC          FCB    $FC
7B99: D1          FCB    $D1
7B9A: D2          FCB    $D2
7B9B: D2          FCB    $D2
7B9C: 88 D2       NEG    ?,U
7B9E: 91          TSTB
7B9F: D2          FCB    $D2
7BA0: A8 CD       JMP    [?,?]
7BA2: C5 CE       NEGW   [?,?]
7BA4: C3 CE       CLRW   [?,?]
7BA6: DC          FCB    $DC
7BA7: CE          ABSD
7BA8: FA          FCB    $FA
7BA9: CF          BSET   A,X,U
7BAA: 1D CF       SUBB   #$CF
7BAC: 2A D2       BITA   ?,U
7BAE: B7          MOVE   Y,X,U
7BAF: D2          FCB    $D2
7BB0: F1          FCB    $F1
7BB1: D3          FCB    $D3
7BB2: 10 D3       LDA    #$D3
7BB4: 45 D3       LDY    ?,U
7BB6: 7F D3 44    LBLE   $4EFD
7BB9: CC          ABSA
7BBA: 1C CC       SUBA   #$CC
7BBC: 99          ASRA
7BBD: CC          ABSA
7BBE: BA CC       RORDI  #$CC
7BC0: 98 CB       ROR    [?,?]
7BC2: FF          FCB    $FF
7BC3: CB E9       TSTW   [B,S]
7BC5: CB 9D       TSTW   [?,?]
7BC7: CB AD       TSTW   [?,X]
7BC9: CB B8       TSTW   [A,Y]
7BCB: CC          ABSA
7BCC: 98 01       ROR    ,?++
7BCE: B1          DAA
7BCF: 0B C0       LEAS   A,?
7BD1: 03          FCB    $03
7BD2: 3F 0D       TFR    U,A
7BD4: C0 03       ROLDI  #$03
7BD6: 40 0D 80    LDD    #$0D80
7BD9: 03          FCB    $03
7BDA: D0          BSETW  D,X,U
7BDB: 03          FCB    $03
7BDC: F8          FCB    $F8
7BDD: 04          FCB    $04
7BDE: 00          FCB    $00
7BDF: 04          FCB    $04
7BE0: 08 03       LEAX   ,--?
7BE2: B0          ABX
7BE3: 04          FCB    $04
7BE4: 40 04 60    LDD    #$0460
7BE7: 01          FCB    $01
7BE8: 00          FCB    $00
7BE9: 00          FCB    $00
7BEA: FF          FCB    $FF
7BEB: 00          FCB    $00
7BEC: 00          FCB    $00
7BED: 00          FCB    $00
7BEE: 01          FCB    $01
7BEF: 00          FCB    $00
7BF0: 00          FCB    $00
7BF1: 00          FCB    $00
7BF2: 00          FCB    $00
7BF3: 00          FCB    $00
7BF4: 00          FCB    $00
7BF5: 00          FCB    $00
7BF6: 00          FCB    $00
7BF7: 00          FCB    $00
7BF8: 00          FCB    $00
7BF9: 00          FCB    $00
7BFA: 00          FCB    $00
7BFB: 00          FCB    $00
7BFC: 00          FCB    $00
7BFD: 16 17 18 19 ADDA   $1819
7C01: 1A 1B       ADCA   [,--?]
7C03: 1C 1D       SUBA   #$1D
7C05: 1E 1F FF 00 SUBA   [$FF00]
7C09: 00          FCB    $00
7C0A: FF          FCB    $FF
7C0B: FF          FCB    $FF
7C0C: 00          FCB    $00
7C0D: FF          FCB    $FF
7C0E: 00          FCB    $00
7C0F: 00          FCB    $00
7C10: 00          FCB    $00
7C11: FF          FCB    $FF
7C12: FF          FCB    $FF
7C13: 00          FCB    $00
7C14: 00          FCB    $00
7C15: 2E 2F 7F 00 EORA   [$7F00]
7C19: FF          FCB    $FF
7C1A: 00          FCB    $00
7C1B: 00          FCB    $00
7C1C: 00          FCB    $00
7C1D: 00          FCB    $00
7C1E: 00          FCB    $00
7C1F: 00          FCB    $00
7C20: 00          FCB    $00
7C21: 00          FCB    $00
7C22: FF          FCB    $FF
7C23: 00          FCB    $00
7C24: 00          FCB    $00
7C25: 00          FCB    $00
7C26: 00          FCB    $00
7C27: 05          FCB    $05
7C28: 70 05       BRN    $7C2F
7C2A: 40 05 70    LDD    #$0570
7C2D: 05          FCB    $05
7C2E: 70 05       BRN    $7C35
7C30: 40 05 70    LDD    #$0570
7C33: 05          FCB    $05
7C34: 70 05       BRN    $7C3B
7C36: 93          LSRA
7C37: 05          FCB    $05
7C38: 70 13       BRN    $7C4D
7C3A: 05          FCB    $05
7C3B: 3C 07       ANDCC  #$07
7C3D: 13 07 13 05 LDB    $1305
7C41: 22 06       SBCA   ,?
7C43: 13 05 60 07 LDB    #$6007,?
7C47: 13 05 13 19 LDB    #$1319,?
7C4B: 05          FCB    $05
7C4C: 52 05 57    CMPS   #$0557
7C4F: 05          FCB    $05
7C50: 52 05 52    CMPS   #$0552
7C53: 05          FCB    $05
7C54: 57 05 52 05 SUBD   #$5205,?
7C58: 57 05 52 05 SUBD   #$5205,?
7C5C: 52 06 16    CMPS   #$0616
7C5F: EA          FCB    $EA
7C60: B5          DIV    X,B
7C61: 06          FCB    $06
7C62: 17 EA       ADDB   [?,S]
7C64: B5          DIV    X,B
7C65: 07          FCB    $07
7C66: 18 EA       ADCA   #$EA
7C68: B5          DIV    X,B
7C69: 09 13       LEAY   ,--?
7C6B: EA          FCB    $EA
7C6C: 79 0C 13    LBLS   $8882
7C6F: EA          FCB    $EA
7C70: FB          FCB    $FB
7C71: 0C 15       PUSHS  X,B,CC
7C73: EA          FCB    $EA
7C74: FB          FCB    $FB
7C75: 0C 16       PUSHS  X,D
7C77: EA          FCB    $EA
7C78: FB          FCB    $FB
7C79: 0C 17       PUSHS  X,D,CC
7C7B: EB          FCB    $EB
7C7C: 0F 0C       PULLU  B,DP
7C7E: 18 EB       ADCA   #$EB
7C80: 0F 11       PULLU  CC,X
7C82: 12 EA       LDA    [?,S]
7C84: B0          ABX
7C85: 12 14 EA    LDA    #$-16,?
7C88: 97          RORB
7C89: 13 13       LDB    ,--?
7C8B: EA          FCB    $EA
7C8C: 97          RORB
7C8D: 13 14 EA    LDB    #$-16,?
7C90: 97          RORB
7C91: 14 15       ADDA   #$15
7C93: EA          FCB    $EA
7C94: B0          ABX
7C95: 17 13       ADDB   ,--?
7C97: EA          FCB    $EA
7C98: B0          ABX
7C99: 17 14 EA    ADDB   #$-16,?
7C9C: B0          ABX
7C9D: 17 15 EA B0 ADDB   #$-1550,?
7CA1: 17 16       ADDB   ,?
7CA3: EA          FCB    $EA
7CA4: B0          ABX
7CA5: 18 13       ADCA   #$13
7CA7: EA          FCB    $EA
7CA8: B5          DIV    X,B
7CA9: 18 14       ADCA   #$14
7CAB: EA          FCB    $EA
7CAC: B5          DIV    X,B
7CAD: 19 15       ADCB   #$15
7CAF: EA          FCB    $EA
7CB0: 79 1A 12    LBLS   $96C5
7CB3: EA          FCB    $EA
7CB4: 97          RORB
7CB5: 08 06       LEAX   ,?
7CB7: 0C 08       PUSHS  DP
7CB9: 14 10       ADDA   #$10
7CBB: 0C 08       PUSHS  DP
7CBD: 05          FCB    $05
7CBE: 07          FCB    $07
7CBF: 05          FCB    $05
7CC0: 07          FCB    $07
7CC1: 05          FCB    $05
7CC2: 07          FCB    $07
7CC3: 00          FCB    $00
7CC4: 01          FCB    $01
7CC5: 02          FCB    $02
7CC6: 03          FCB    $03
7CC7: 04          FCB    $04
7CC8: 00          FCB    $00
7CC9: 01          FCB    $01
7CCA: 02          FCB    $02
7CCB: 03          FCB    $03
7CCC: 04          FCB    $04
7CCD: 02          FCB    $02
7CCE: 01          FCB    $01
7CCF: 00          FCB    $00
7CD0: 07          FCB    $07
7CD1: 02          FCB    $02
7CD2: 03          FCB    $03
7CD3: 04          FCB    $04
7CD4: 05          FCB    $05
7CD5: 06          FCB    $06
7CD6: 07          FCB    $07
7CD7: 00          FCB    $00
7CD8: 01          FCB    $01
7CD9: 06          FCB    $06
7CDA: 05          FCB    $05
7CDB: 04          FCB    $04
7CDC: 03          FCB    $03
7CDD: 00          FCB    $00
7CDE: 20 2D       SBCA   #$2D
7CE0: 17 40       ADDB   ,?+
7CE2: 00          FCB    $00
7CE3: 2D E9       EORB   #$E9
7CE5: 00          FCB    $00
7CE6: E0          FCB    $E0
7CE7: D3          FCB    $D3
7CE8: E9          FCB    $E9
7CE9: C0 00       ROLDI  #$00
7CEB: D3          FCB    $D3
7CEC: 17 14 45    ADDB   #$45,?
7CEF: 3A 55 14 75 STA    #$1475,U
7CF3: 14 2D       ADDA   #$2D
7CF5: 1A 25 14 6D ADCA   #$146D,X
7CF9: 5A 65 14 2D STY    #$142D,S
7CFD: 14 6D       ADDA   #$6D
7CFF: 00          FCB    $00
7D00: 3C 00       ANDCC  #$00
7D02: 00          FCB    $00
7D03: 22 00       SBCA   ,?+
7D05: 60 00       BRA    $7D07
7D07: 00          FCB    $00
7D08: E5          FCB    $E5
7D09: A8 E5       JMP    ?,S
7D0B: A9 E6       JSR    ?,S
7D0D: 5D          FCB    $5D
7D0E: E6          FCB    $E6
7D0F: 69 FD 68    LBHI   $7A7A
7D12: FD          FCB    $FD
7D13: 68 FD 68    LBRA   $7A7E
7D16: FD          FCB    $FD
7D17: 68 FD A8    LBRA   $7AC2
7D1A: FD          FCB    $FD
7D1B: A8 FD       JMP    [?,PC]
7D1D: C6          INCD
7D1E: FD          FCB    $FD
7D1F: D4          FCB    $D4
7D20: FD          FCB    $FD
7D21: 68 FD E0    LBRA   $7B04
7D24: FD          FCB    $FD
7D25: E2          FCB    $E2
7D26: FD          FCB    $FD
7D27: EE          FCB    $EE
7D28: FE          FCB    $FE
7D29: 0C FE       PUSHS  PC,U,Y,X,DP,D
7D2B: 1A FE       ADCA   [?,PC]
7D2D: 1C FE       SUBA   #$FE
7D2F: 1E FE       SUBA   [?,PC]
7D31: 20 FD       SBCA   #$FD
7D33: 96          RORA
7D34: FD          FCB    $FD
7D35: 96          RORA
7D36: FD          FCB    $FD
7D37: 96          RORA
7D38: FD          FCB    $FD
7D39: 96          RORA
7D3A: FE          FCB    $FE
7D3B: 3E FE       EXG    S,PC
7D3D: 3E FE       EXG    S,PC
7D3F: 3E FE       EXG    S,PC
7D41: 3E FD       EXG    U,PC
7D43: A2 FE       ROL    [?,PC]
7D45: 3E FE       EXG    S,PC
7D47: 3E FE       EXG    S,PC
7D49: 3E FE       EXG    S,PC
7D4B: 3E FE       EXG    S,PC
7D4D: 3E FE       EXG    S,PC
7D4F: 46 FE 46    LDU    #$FE46
7D52: FE          FCB    $FE
7D53: 3E FE       EXG    S,PC
7D55: 3E FE       EXG    S,PC
7D57: 3E FE       EXG    S,PC
7D59: 3E FE       EXG    S,PC
7D5B: 3E FE       EXG    S,PC
7D5D: 3E FE       EXG    S,PC
7D5F: 3E FE       EXG    S,PC
7D61: 3E FE       EXG    S,PC
7D63: 3E FE       EXG    S,PC
7D65: 3E FE       EXG    S,PC
7D67: 3E 00       EXG    A,A
7D69: 10 10       LDA    #$10
7D6B: 0C 10       PUSHS  X
7D6D: 13 20       LDB    ,X+
7D6F: EC          FCB    $EC
7D70: 30 10       ORA    #$10
7D72: 30 10       ORA    #$10
7D74: 30 10       ORA    #$10
7D76: 30 10       ORA    #$10
7D78: 30 10       ORA    #$10
7D7A: 30 10       ORA    #$10
7D7C: 30 10       ORA    #$10
7D7E: 20 16       SBCA   #$16
7D80: 20 16       SBCA   #$16
7D82: 20 16       SBCA   #$16
7D84: 20 08       SBCA   #$08
7D86: 20 08       SBCA   #$08
7D88: 04          FCB    $04
7D89: 18 30       ADCA   #$30
7D8B: 10 2A       LDA    #$2A
7D8D: 12 20       LDA    ,X+
7D8F: 1A FF       ADCA   [D,PC]
7D91: FF          FCB    $FF
7D92: 30 10       ORA    #$10
7D94: 20 14       SBCA   #$14
7D96: 38 00       SETLN  #$00
7D98: F8          FCB    $F8
7D99: 08 18       LEAX   [,?+]
7D9B: 00          FCB    $00
7D9C: F8          FCB    $F8
7D9D: 08 18       LEAX   [,?+]
7D9F: 00          FCB    $00
7DA0: 00          FCB    $00
7DA1: 2A 38       BITA   [,Y+]
7DA3: 00          FCB    $00
7DA4: F5          FCB    $F5
7DA5: 0B 18       LEAS   [,?+]
7DA7: 00          FCB    $00
7DA8: E4          FCB    $E4
7DA9: 1C 30       SUBA   #$30
7DAB: 10 30       LDA    #$30
7DAD: 10 30       LDA    #$30
7DAF: 10 20       LDA    #$20
7DB1: 10 FF       LDA    #$FF
7DB3: FF          FCB    $FF
7DB4: FF          FCB    $FF
7DB5: FF          FCB    $FF
7DB6: FF          FCB    $FF
7DB7: FF          FCB    $FF
7DB8: FF          FCB    $FF
7DB9: FF          FCB    $FF
7DBA: FF          FCB    $FF
7DBB: FF          FCB    $FF
7DBC: FF          FCB    $FF
7DBD: FF          FCB    $FF
7DBE: FF          FCB    $FF
7DBF: FF          FCB    $FF
7DC0: FF          FCB    $FF
7DC1: FF          FCB    $FF
7DC2: FF          FCB    $FF
7DC3: FF          FCB    $FF
7DC4: 30 08       ORA    #$08
7DC6: 00          FCB    $00
7DC7: 10 30       LDA    #$30
7DC9: 10 30       LDA    #$30
7DCB: 10 20       LDA    #$20
7DCD: 16 20       ADDA   ,X+
7DCF: 16 20       ADDA   ,X+
7DD1: 16 20       ADDA   ,X+
7DD3: 16 00       ADDA   ,?+
7DD5: 10 30       LDA    #$30
7DD7: 10 30       LDA    #$30
7DD9: 10 30       LDA    #$30
7DDB: 10 30       LDA    #$30
7DDD: 10 30       LDA    #$30
7DDF: 10 30       LDA    #$30
7DE1: 10 FF       LDA    #$FF
7DE3: FF          FCB    $FF
7DE4: 20 16       SBCA   #$16
7DE6: 20 16       SBCA   #$16
7DE8: 20 16       SBCA   #$16
7DEA: 28 16       BITA   #$16
7DEC: 0C 0C       PUSHS  DP,B
7DEE: FF          FCB    $FF
7DEF: FF          FCB    $FF
7DF0: 20 16       SBCA   #$16
7DF2: 20 16       SBCA   #$16
7DF4: 20 16       SBCA   #$16
7DF6: 28 16       BITA   #$16
7DF8: 20 16       SBCA   #$16
7DFA: FF          FCB    $FF
7DFB: FF          FCB    $FF
7DFC: FF          FCB    $FF
7DFD: FF          FCB    $FF
7DFE: FF          FCB    $FF
7DFF: FF          FCB    $FF
7E00: FF          FCB    $FF
7E01: FF          FCB    $FF
7E02: FF          FCB    $FF
7E03: FF          FCB    $FF
7E04: FF          FCB    $FF
7E05: FF          FCB    $FF
7E06: FF          FCB    $FF
7E07: FF          FCB    $FF
7E08: FF          FCB    $FF
7E09: FF          FCB    $FF
7E0A: 20 16       SBCA   #$16
7E0C: 00          FCB    $00
7E0D: 10 20       LDA    #$20
7E0F: 16 20       ADDA   ,X+
7E11: 16 20       ADDA   ,X+
7E13: 16 20       ADDA   ,X+
7E15: 16 10       ADDA   ,?+
7E17: 16 10       ADDA   ,?+
7E19: 16 7F 00 7F ADDA   [$007F]
7E1D: 00          FCB    $00
7E1E: 10 10       LDA    #$10
7E20: FF          FCB    $FF
7E21: FF          FCB    $FF
7E22: FF          FCB    $FF
7E23: FF          FCB    $FF
7E24: FF          FCB    $FF
7E25: FF          FCB    $FF
7E26: FF          FCB    $FF
7E27: FF          FCB    $FF
7E28: FF          FCB    $FF
7E29: FF          FCB    $FF
7E2A: FF          FCB    $FF
7E2B: FF          FCB    $FF
7E2C: FF          FCB    $FF
7E2D: FF          FCB    $FF
7E2E: FF          FCB    $FF
7E2F: FF          FCB    $FF
7E30: FF          FCB    $FF
7E31: FF          FCB    $FF
7E32: FF          FCB    $FF
7E33: FF          FCB    $FF
7E34: FF          FCB    $FF
7E35: FF          FCB    $FF
7E36: FF          FCB    $FF
7E37: FF          FCB    $FF
7E38: 30 08       ORA    #$08
7E3A: 10 02       LDA    #$02
7E3C: 10 02       LDA    #$02
7E3E: 38 00       SETLN  #$00
7E40: F8          FCB    $F8
7E41: 08 18       LEAX   [,?+]
7E43: 00          FCB    $00
7E44: 00          FCB    $00
7E45: 2A 18       BITA   [,?+]
7E47: 00          FCB    $00
7E48: E8          FCB    $E8
7E49: 18 18       ADCA   #$18
7E4B: 00          FCB    $00
7E4C: E8          FCB    $E8
7E4D: 18 40       ADCA   #$40
7E4F: 94          LSRB
7E50: 40 AD EB    LDD    #$ADEB
7E53: 81          CLRB
7E54: EC          FCB    $EC
7E55: 01          FCB    $01
7E56: FB          FCB    $FB
7E57: 00          FCB    $00
7E58: 45 FB       LDY    [?,PC]
7E5A: C0 48       ROLDI  #$48
7E5C: FB          FCB    $FB
7E5D: 40 46 FB    LDD    #$46FB
7E60: 80          CLRA
7E61: 47 FE       LDU    [?,PC]
7E63: 8E FE       DEC    [?,PC]
7E65: 86          NEGA
7E66: FE          FCB    $FE
7E67: 7A FE 6A    LBCS   $7CD4
7E6A: D3          FCB    $D3
7E6B: B0          ABX
7E6C: 00          FCB    $00
7E6D: C0 D2       ROLDI  #$D2
7E6F: C0 01       ROLDI  #$01
7E71: 00          FCB    $00
7E72: D1          FCB    $D1
7E73: B8 00       LSRDI  #$00
7E75: 88 D4 90    NEG    <$90
7E78: 01          FCB    $01
7E79: 08 D2       LEAX   ?,U
7E7B: C0 00       ROLDI  #$00
7E7D: D8          FCB    $D8
7E7E: D3          FCB    $D3
7E7F: B0          ABX
7E80: 01          FCB    $01
7E81: 10 D4       LDA    #$D4
7E83: B0          ABX
7E84: 00          FCB    $00
7E85: 90          TSTA
7E86: D3          FCB    $D3
7E87: C0 00       ROLDI  #$00
7E89: FF          FCB    $FF
7E8A: D4          FCB    $D4
7E8B: A8 00       JMP    ,?+
7E8D: A8 D4 B8    JMP    <$B8
7E90: 00          FCB    $00
7E91: CE          ABSD
7E92: C0 C4       ROLDI  #$C4
7E94: D0          BSETW  D,X,U
7E95: D4          FCB    $D4
7E96: E0          FCB    $E0
7E97: E4          FCB    $E4
7E98: C4          NEGD
7E99: BA C0       RORDI  #$C0
7E9B: 05          FCB    $05
7E9C: 00          FCB    $00
7E9D: D8          FCB    $D8
7E9E: 00          FCB    $00
7E9F: 76 C3       BLT    $7E64
7EA1: BA C4       RORDI  #$C4
7EA3: 05          FCB    $05
7EA4: 00          FCB    $00
7EA5: 98 00       ROR    ,?+
7EA7: 76 EC       BLT    $7E95
7EA9: 8E EC D9    DEC    [<$D9]
7EAC: EC          FCB    $EC
7EAD: F1          FCB    $F1
7EAE: EC          FCB    $EC
7EAF: F2          FCB    $F2
7EB0: 00          FCB    $00
7EB1: 00          FCB    $00
7EB2: 00          FCB    $00
7EB3: 00          FCB    $00
7EB4: 0F 0F       PULLU  CC,D,DP
7EB6: 0F 0F       PULLU  CC,D,DP
7EB8: 0C 0C       PUSHS  DP,B
7EBA: 0C 0C       PUSHS  DP,B
7EBC: 0F 00       PULLU  
7EBE: 00          FCB    $00
7EBF: 00          FCB    $00
7EC0: 00          FCB    $00
7EC1: 00          FCB    $00
7EC2: 0F 0F       PULLU  CC,D,DP
7EC4: 03          FCB    $03
7EC5: 03          FCB    $03
7EC6: 03          FCB    $03
7EC7: 03          FCB    $03
7EC8: 00          FCB    $00
7EC9: 00          FCB    $00
7ECA: 0C 0C       PUSHS  DP,B
7ECC: 0C 00       PUSHS  
7ECE: 00          FCB    $00
7ECF: 00          FCB    $00
7ED0: 08 00       LEAX   ,?+
7ED2: 00          FCB    $00
7ED3: 00          FCB    $00
7ED4: 0F 0F       PULLU  CC,D,DP
7ED6: 00          FCB    $00
7ED7: 00          FCB    $00
7ED8: 0F 0F       PULLU  CC,D,DP
7EDA: 0F 00       PULLU  
7EDC: 0F 0F       PULLU  CC,D,DP
7EDE: 01          FCB    $01
7EDF: 01          FCB    $01
7EE0: 0F 0F       PULLU  CC,D,DP
7EE2: 0C 0C       PUSHS  DP,B
7EE4: 0F 0F       PULLU  CC,D,DP
7EE6: 03          FCB    $03
7EE7: 03          FCB    $03
7EE8: 03          FCB    $03
7EE9: 03          FCB    $03
7EEA: 00          FCB    $00
7EEB: 00          FCB    $00
7EEC: 0F 0F       PULLU  CC,D,DP
7EEE: 0F 0C       PULLU  B,DP
7EF0: 0C 0C       PUSHS  DP,B
7EF2: 0C 00       PUSHS  
7EF4: 03          FCB    $03
7EF5: 03          FCB    $03
7EF6: 0F 0F       PULLU  CC,D,DP
7EF8: 01          FCB    $01
7EF9: 01          FCB    $01
7EFA: 01          FCB    $01
7EFB: 00          FCB    $00
7EFC: 08 08       LEAX   [,?+]
7EFE: 00          FCB    $00
7EFF: 00          FCB    $00
7F00: 0C 0C       PUSHS  DP,B
7F02: 00          FCB    $00
7F03: 00          FCB    $00
7F04: 03          FCB    $03
7F05: 03          FCB    $03
7F06: 00          FCB    $00
7F07: 00          FCB    $00
7F08: 03          FCB    $03
7F09: 00          FCB    $00
7F0A: 00          FCB    $00
7F0B: 00          FCB    $00
7F0C: 00          FCB    $00
7F0D: 00          FCB    $00
7F0E: 00          FCB    $00
7F0F: 01          FCB    $01
7F10: 0F 00       PULLU  
7F12: 00          FCB    $00
7F13: 08 0E       LEAX   [,?]
7F15: 00          FCB    $00
7F16: 00          FCB    $00
7F17: 00          FCB    $00
7F18: 0F 00       PULLU  
7F1A: 00          FCB    $00
7F1B: 06          FCB    $06
7F1C: 0C 00       PUSHS  
7F1E: 00          FCB    $00
7F1F: 06          FCB    $06
7F20: 03          FCB    $03
7F21: 00          FCB    $00
7F22: 0C 0C       PUSHS  DP,B
7F24: 0C 0C       PUSHS  DP,B
7F26: 00          FCB    $00
7F27: 01          FCB    $01
7F28: 08 00       LEAX   ,?+
7F2A: 00          FCB    $00
7F2B: 06          FCB    $06
7F2C: 00          FCB    $00
7F2D: 00          FCB    $00
7F2E: 00          FCB    $00
7F2F: 0F 00       PULLU  
7F31: 0F 0F       PULLU  CC,D,DP
7F33: 0F 00       PULLU  
7F35: 0C 0C       PUSHS  DP,B
7F37: 0F 00       PULLU  
7F39: 00          FCB    $00
7F3A: 00          FCB    $00
7F3B: 08 0F 0F 0E LEAX   [$0F0E]
7F3F: 0E 03       PULLS  CC,A
7F41: 03          FCB    $03
7F42: 03          FCB    $03
7F43: 01          FCB    $01
7F44: 0F 07       PULLU  CC,D
7F46: 03          FCB    $03
7F47: 03          FCB    $03
7F48: 08 08       LEAX   [,?+]
7F4A: 08 08       LEAX   [,?+]
7F4C: 0F 08       PULLU  DP
7F4E: 08 08       LEAX   [,?+]
7F50: 0C 0C       PUSHS  DP,B
7F52: 08 08       LEAX   [,?+]
7F54: 0C 0C       PUSHS  DP,B
7F56: 08 00       LEAX   ,?+
7F58: 0F 0C       PULLU  B,DP
7F5A: 00          FCB    $00
7F5B: 00          FCB    $00
7F5C: 00          FCB    $00
7F5D: 0F 0F       PULLU  CC,D,DP
7F5F: 00          FCB    $00
7F60: 01          FCB    $01
7F61: 01          FCB    $01
7F62: 00          FCB    $00
7F63: 00          FCB    $00
7F64: 07          FCB    $07
7F65: 07          FCB    $07
7F66: 07          FCB    $07
7F67: 07          FCB    $07
7F68: 0E 0E       PULLS  D,DP
7F6A: 0E 0E       PULLS  D,DP
7F6C: 00          FCB    $00
7F6D: 0F 00       PULLU  
7F6F: 00          FCB    $00
7F70: 0F 00       PULLU  
7F72: 00          FCB    $00
7F73: 0F 00       PULLU  
7F75: 0F 00       PULLU  
7F77: 00          FCB    $00
7F78: 0E 00       PULLS  
7F7A: 00          FCB    $00
7F7B: 0C 00       PUSHS  
7F7D: 00          FCB    $00
7F7E: 01          FCB    $01
7F7F: 01          FCB    $01
7F80: 00          FCB    $00
7F81: 00          FCB    $00
7F82: 08 08       LEAX   [,?+]
7F84: 01          FCB    $01
7F85: 00          FCB    $00
7F86: 00          FCB    $00
7F87: 01          FCB    $01
7F88: 00          FCB    $00
7F89: 00          FCB    $00
7F8A: 0E 0E       PULLS  D,DP
7F8C: 00          FCB    $00
7F8D: 00          FCB    $00
7F8E: 00          FCB    $00
7F8F: 07          FCB    $07
7F90: 07          FCB    $07
7F91: 07          FCB    $07
7F92: 00          FCB    $00
7F93: 00          FCB    $00
7F94: 70 30       BRN    $7FC6
7F96: 73 2E       BEQ    $7FC6
7F98: 77 40       BLE    $7FDA
7F9A: 7A 3E 7A    LBCS   $BE17
7F9D: 5A 7D 02 79 STY    [#$0279,PC]
7FA1: D2          FCB    $D2
7FA2: 7C D0 7C    LBVS   $5021
7FA5: EC          FCB    $EC
7FA6: 7F EA 8B    LBLE   $6A34
7FA9: 8A          INCB
7FAA: 8A          INCB
7FAB: 89          INCA
7FAC: 89          INCA
7FAD: 02          FCB    $02
7FAE: 03          FCB    $03
7FAF: 05          FCB    $05
7FB0: 07          FCB    $07
7FB1: 09 0D AE 0D LEAY   [#$-51F3,?]
7FB5: 7E 0E 29    LBLT   $8DE1
7FB8: 0D 34       PUSHU  Y,X,B
7FBA: 0A F0       LEAU   A,PC
7FBC: FF          FCB    $FF
7FBD: FF          FCB    $FF
7FBE: FF          FCB    $FF
7FBF: FF          FCB    $FF
7FC0: 68 88 6E    LBRA   $0831
7FC3: 68 88 9F    LBRA   $0865
7FC6: 68 89 1E    LBRA   $08E7
7FC9: 68 88 DC    LBRA   $08A8
7FCC: 68 83 22    LBRA   $02F1
7FCF: 68 EA 39    LBRA   $6A0B
7FD2: 68 EA 31    LBRA   $6A06
7FD5: 68 AD 90    LBRA   $2D68
7FD8: 68 98 39    LBRA   $1814
7FDB: 68 EA 41    LBRA   $6A1F
7FDE: 68 98 18    LBRA   $17F9
7FE1: FF          FCB    $FF
7FE2: FF          FCB    $FF
7FE3: FF          FCB    $FF
7FE4: FF          FCB    $FF
7FE5: FF          FCB    $FF
7FE6: FF          FCB    $FF
7FE7: FF          FCB    $FF
7FE8: FF          FCB    $FF
7FE9: FF          FCB    $FF
7FEA: FF          FCB    $FF
7FEB: FF          FCB    $FF
7FEC: FF          FCB    $FF
7FED: FF          FCB    $FF
7FEE: FF          FCB    $FF
7FEF: FF          FCB    $FF
7FF0: 84          COMB
7FF1: B5          DIV    X,B
7FF2: 84          COMB
7FF3: B5          DIV    X,B
7FF4: 84          COMB
7FF5: B5          DIV    X,B
7FF6: 84          COMB
7FF7: B5          DIV    X,B
7FF8: 84          COMB
7FF9: B5          DIV    X,B
7FFA: 84          COMB
7FFB: B5          DIV    X,B
7FFC: 84          COMB
7FFD: B5          DIV    X,B
7FFE: 80          CLRA
7FFF: 00          FCB    $00
