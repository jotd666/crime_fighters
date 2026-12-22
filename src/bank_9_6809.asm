6000: 12 C4 11    LDA    <$11
6003: 24 03       ANDA   #$03
6005: 63 0E       BNE    $6015
6007: 12 C4 B7    LDA    <$B7
600A: 89          INCA
600B: 3A C4 B7    STA    <$B7
600E: 34 03       CMPA   #$03
6010: 63 03       BNE    $6015
6012: 82 C4 B7    CLR    <$B7
6015: AB 01 39    LBSR   $6151
6018: 12 C4 0C    LDA    <$0C
601B: 9C          ASLA
601C: 42 63 05    LDX    #$6305
601F: A8 A8       JMP    [A,X]
6021: 40 54 76    LDD    #$5476
6024: 3A 07 3D 80 STA    $3D80
6028: 3B 07 3F 00 STB    $3F00
602C: AB 9F 9A    LBSR   $FFC9
602F: 40 60 00    LDD    #$6000
6032: 58 07 5A 00 STD    $5A00
6036: 3E 10       EXG    A,B
6038: 58 07 05 57 STD    $0557
603C: 3A 07 3C 80 STA    $3C80
6040: 8B C4 0C    INC    <$0C
6043: 10 0C       LDA    #$0C
6045: 3A 07 05 04 STA    $0504
6049: 8F          RTS
604A: AB 01 2C    LBSR   $6179
604D: AB 01 57    LBSR   $61A7
6050: 40 A2 00    LDD    #$A200
6053: 3A 07 5E E8 STA    $5EE8
6057: 3A C4 3F    STA    <$3F
605A: 3B C4 B9    STB    <$B9
605D: AB 9F 78    LBSR   $FFD8
6060: 8B C4 0C    INC    <$0C
6063: 8F          RTS
6064: 12 C4 B9    LDA    <$B9
6067: 89          INCA
6068: 3A C4 B9    STA    <$B9
606B: 73 19       BEQ    $6086
606D: 42 5F B0    LDX    #$5FB0
6070: 34 40       CMPA   #$40
6072: 7B 01 53    LBEQ   $61C8
6075: 42 5F 68    LDX    #$5F68
6078: 34 80       CMPA   #$80
607A: 7B 01 4B    LBEQ   $61C8
607D: 42 5F 20    LDX    #$5F20
6080: 34 C0       CMPA   #$C0
6082: 7B 01 43    LBEQ   $61C8
6085: 8F          RTS
6086: 8B C4 0C    INC    <$0C
6089: 8F          RTS
608A: 12 07 5E ED LDA    $5EED
608E: 14 02       ADDA   #$02
6090: 34 80       CMPA   #$80
6092: 73 06       BEQ    $609A
6094: 3A 07 5E ED STA    $5EED
6098: 60 06       BRA    $60A0
609A: 10 40       LDA    #$40
609C: 3A 07 5E EA STA    $5EEA
60A0: 12 07 05 55 LDA    $0555
60A4: 14 01       ADDA   #$01
60A6: 3A 07 05 55 STA    $0555
60AA: 12 07 05 58 LDA    $0558
60AE: 1C 03       SUBA   #$03
60B0: 3A 07 05 58 STA    $0558
60B4: 72 05       BCS    $60BB
60B6: 34 A0       CMPA   #$A0
60B8: 73 06       BEQ    $60C0
60BA: 8F          RTS
60BB: 8B 07 05 57 INC    $0557
60BF: 8F          RTS
60C0: 40 00 A1    LDD    #$00A1
60C3: 3A 07 5E EA STA    $5EEA
60C7: 3A C4 B6    STA    <$B6
60CA: 3A C4 B8    STA    <$B8
60CD: 3B 07 5E F0 STB    $5EF0
60D1: 40 FF 04    LDD    #$FF04
60D4: 58 C4 0B    STD    <$0B
60D7: 8F          RTS
60D8: 12 C4 0B    LDA    <$0B
60DB: 8C          DECA
60DC: 3A C4 0B    STA    <$0B
60DF: 34 40       CMPA   #$40
60E1: 73 63       BEQ    $6146
60E3: 34 D0       CMPA   #$D0
60E5: 72 34       BCS    $611B
60E7: 8F          RTS
60E8: 28 03       BITA   #$03
60EA: 63 17       BNE    $6103
60EC: 46 63 0F    LDU    #$630F
60EF: 13 C4 B6    LDB    <$B6
60F2: 35 08       CMPB   #$08
60F4: 73 0E       BEQ    $6104
60F6: 13 D1       LDB    B,U
60F8: 3B 07 5E FE STB    $5EFE
60FC: 8E 07 5E FF DEC    $5EFF
6100: 8B C4 B6    INC    <$B6
6103: 8F          RTS
6104: 42 5F 00    LDX    #$5F00
6107: 12 C4 B8    LDA    <$B8
610A: 34 04       CMPA   #$04
610C: 73 F5       BEQ    $6103
610E: 9C          ASLA
610F: 9C          ASLA
6110: 9C          ASLA
6111: 13 A0       LDB    A,X
6113: 31 80       ORB    #$80
6115: 3B A0       STB    A,X
6117: 8B C4 B8    INC    <$B8
611A: 8F          RTS
611B: 34 C0       CMPA   #$C0
611D: 72 C9       BCS    $60E8
611F: 11 02       LDB    #$02
6121: 3B C4 AA    STB    <$AA
6124: 42 5E E8    LDX    #$5EE8
6127: 12 24 05    LDA    #$05,X
612A: 8C          DECA
612B: 3A 24 05    STA    #$05,X
612E: 41 24 06    LDD    #$06,X
6131: 54 00 01    ADDD   #$0001
6134: 58 24 06    STD    #$06,X
6137: 08 24 08    LEAX   #$08,X
613A: 8E C4 AA    DEC    <$AA
613D: 63 E8       BNE    $6127
613F: 10 A0       LDA    #$A0
6141: 3A 07 5E F8 STA    $5EF8
6145: 8F          RTS
6146: 80          CLRA
6147: 3A C4 3F    STA    <$3F
614A: AB 00 8A    LBSR   $61D7
614D: 8B C4 0C    INC    <$0C
6150: 8F          RTS
6151: 42 5E F0    LDX    #$5EF0
6154: 46 63 17    LDU    #$6317
6157: 12 C4 B7    LDA    <$B7
615A: 12 D0       LDA    A,U
615C: 3A 24 02    STA    #$02,X
615F: 11 05       LDB    #$05
6161: 42 5E F8    LDX    #$5EF8
6164: 46 63 1A    LDU    #$631A
6167: 12 C4 B7    LDA    <$B7
616A: 12 D0       LDA    A,U
616C: 3A 24 02    STA    #$02,X
616F: 08 24 08    LEAX   #$08,X
6172: 0A 54 03    LEAU   #$03,U
6175: 8D          DECB
6176: 63 EF       BNE    $6167
6178: 8F          RTS
6179: 10 10       LDA    #$10
617B: 3A C4 AB    STA    <$AB
617E: 42 52 80    LDX    #$5280
6181: 46 69 73    LDU    #$6973
6184: 44 6A F3    LDY    #$6AF3
6187: 10 0C       LDA    #$0C
6189: 3A C4 AA    STA    <$AA
618C: 41 51       LDD    ,U++
618E: 58 26       STD    ,X
6190: 41 31       LDD    ,Y++
6192: 58 25 E0 00 STD    #$-2000,X
6196: 08 24 02    LEAX   #$02,X
6199: 8E C4 AA    DEC    <$AA
619C: 63 EE       BNE    $618C
619E: 08 24 28    LEAX   #$28,X
61A1: 8E C4 AB    DEC    <$AB
61A4: 63 E1       BNE    $6187
61A6: 8F          RTS
61A7: 10 22       LDA    #$22
61A9: 3A C4 AA    STA    <$AA
61AC: 42 5E E9    LDX    #$5EE9
61AF: 46 63 29    LDU    #$6329
61B2: 41 51       LDD    ,U++
61B4: 58 21       STD    ,X++
61B6: 41 51       LDD    ,U++
61B8: 58 21       STD    ,X++
61BA: 41 51       LDD    ,U++
61BC: 58 21       STD    ,X++
61BE: 12 50       LDA    ,U+
61C0: 3A 21       STA    ,X++
61C2: 8E C4 AA    DEC    <$AA
61C5: 63 EB       BNE    $61B2
61C7: 8F          RTS
61C8: 10 09       LDA    #$09
61CA: 13 26       LDB    ,X
61CC: 31 80       ORB    #$80
61CE: 3B 26       STB    ,X
61D0: 08 24 08    LEAX   #$08,X
61D3: 8C          DECA
61D4: 63 F4       BNE    $61CA
61D6: 8F          RTS
61D7: 42 5E E8    LDX    #$5EE8
61DA: 40 00 00    LDD    #$0000
61DD: 58 21       STD    ,X++
61DF: 4C 5F F8    CMPX   #$5FF8
61E2: 72 F9       BCS    $61DD
61E4: 8F          RTS
61E5: FF          FCB    $FF
61E6: FF          FCB    $FF
61E7: FF          FCB    $FF
61E8: FF          FCB    $FF
61E9: FF          FCB    $FF
61EA: FF          FCB    $FF
61EB: FF          FCB    $FF
61EC: FF          FCB    $FF
61ED: FF          FCB    $FF
61EE: FF          FCB    $FF
61EF: FF          FCB    $FF
61F0: FF          FCB    $FF
61F1: FF          FCB    $FF
61F2: FF          FCB    $FF
61F3: FF          FCB    $FF
61F4: FF          FCB    $FF
61F5: FF          FCB    $FF
61F6: FF          FCB    $FF
61F7: FF          FCB    $FF
61F8: FF          FCB    $FF
61F9: FF          FCB    $FF
61FA: FF          FCB    $FF
61FB: FF          FCB    $FF
61FC: FF          FCB    $FF
61FD: FF          FCB    $FF
61FE: FF          FCB    $FF
61FF: FF          FCB    $FF
6200: FF          FCB    $FF
6201: FF          FCB    $FF
6202: FF          FCB    $FF
6203: FF          FCB    $FF
6204: FF          FCB    $FF
6205: FF          FCB    $FF
6206: FF          FCB    $FF
6207: FF          FCB    $FF
6208: FF          FCB    $FF
6209: FF          FCB    $FF
620A: FF          FCB    $FF
620B: FF          FCB    $FF
620C: FF          FCB    $FF
620D: FF          FCB    $FF
620E: FF          FCB    $FF
620F: FF          FCB    $FF
6210: FF          FCB    $FF
6211: FF          FCB    $FF
6212: FF          FCB    $FF
6213: FF          FCB    $FF
6214: FF          FCB    $FF
6215: FF          FCB    $FF
6216: FF          FCB    $FF
6217: FF          FCB    $FF
6218: FF          FCB    $FF
6219: FF          FCB    $FF
621A: FF          FCB    $FF
621B: FF          FCB    $FF
621C: FF          FCB    $FF
621D: FF          FCB    $FF
621E: FF          FCB    $FF
621F: FF          FCB    $FF
6220: FF          FCB    $FF
6221: FF          FCB    $FF
6222: FF          FCB    $FF
6223: FF          FCB    $FF
6224: FF          FCB    $FF
6225: FF          FCB    $FF
6226: FF          FCB    $FF
6227: FF          FCB    $FF
6228: FF          FCB    $FF
6229: FF          FCB    $FF
622A: FF          FCB    $FF
622B: FF          FCB    $FF
622C: FF          FCB    $FF
622D: FF          FCB    $FF
622E: FF          FCB    $FF
622F: FF          FCB    $FF
6230: FF          FCB    $FF
6231: FF          FCB    $FF
6232: FF          FCB    $FF
6233: FF          FCB    $FF
6234: FF          FCB    $FF
6235: FF          FCB    $FF
6236: FF          FCB    $FF
6237: FF          FCB    $FF
6238: FF          FCB    $FF
6239: FF          FCB    $FF
623A: FF          FCB    $FF
623B: FF          FCB    $FF
623C: FF          FCB    $FF
623D: FF          FCB    $FF
623E: FF          FCB    $FF
623F: FF          FCB    $FF
6240: FF          FCB    $FF
6241: FF          FCB    $FF
6242: FF          FCB    $FF
6243: FF          FCB    $FF
6244: FF          FCB    $FF
6245: FF          FCB    $FF
6246: FF          FCB    $FF
6247: FF          FCB    $FF
6248: FF          FCB    $FF
6249: FF          FCB    $FF
624A: FF          FCB    $FF
624B: FF          FCB    $FF
624C: FF          FCB    $FF
624D: FF          FCB    $FF
624E: FF          FCB    $FF
624F: FF          FCB    $FF
6250: FF          FCB    $FF
6251: FF          FCB    $FF
6252: FF          FCB    $FF
6253: FF          FCB    $FF
6254: FF          FCB    $FF
6255: FF          FCB    $FF
6256: FF          FCB    $FF
6257: FF          FCB    $FF
6258: FF          FCB    $FF
6259: FF          FCB    $FF
625A: FF          FCB    $FF
625B: FF          FCB    $FF
625C: FF          FCB    $FF
625D: FF          FCB    $FF
625E: FF          FCB    $FF
625F: FF          FCB    $FF
6260: FF          FCB    $FF
6261: FF          FCB    $FF
6262: FF          FCB    $FF
6263: FF          FCB    $FF
6264: FF          FCB    $FF
6265: FF          FCB    $FF
6266: FF          FCB    $FF
6267: FF          FCB    $FF
6268: FF          FCB    $FF
6269: FF          FCB    $FF
626A: FF          FCB    $FF
626B: FF          FCB    $FF
626C: FF          FCB    $FF
626D: FF          FCB    $FF
626E: FF          FCB    $FF
626F: FF          FCB    $FF
6270: FF          FCB    $FF
6271: FF          FCB    $FF
6272: FF          FCB    $FF
6273: FF          FCB    $FF
6274: FF          FCB    $FF
6275: FF          FCB    $FF
6276: FF          FCB    $FF
6277: FF          FCB    $FF
6278: FF          FCB    $FF
6279: FF          FCB    $FF
627A: FF          FCB    $FF
627B: FF          FCB    $FF
627C: FF          FCB    $FF
627D: FF          FCB    $FF
627E: FF          FCB    $FF
627F: FF          FCB    $FF
6280: FF          FCB    $FF
6281: FF          FCB    $FF
6282: FF          FCB    $FF
6283: FF          FCB    $FF
6284: FF          FCB    $FF
6285: FF          FCB    $FF
6286: FF          FCB    $FF
6287: FF          FCB    $FF
6288: FF          FCB    $FF
6289: FF          FCB    $FF
628A: FF          FCB    $FF
628B: FF          FCB    $FF
628C: FF          FCB    $FF
628D: FF          FCB    $FF
628E: FF          FCB    $FF
628F: FF          FCB    $FF
6290: FF          FCB    $FF
6291: FF          FCB    $FF
6292: FF          FCB    $FF
6293: FF          FCB    $FF
6294: FF          FCB    $FF
6295: FF          FCB    $FF
6296: FF          FCB    $FF
6297: FF          FCB    $FF
6298: FF          FCB    $FF
6299: FF          FCB    $FF
629A: FF          FCB    $FF
629B: FF          FCB    $FF
629C: FF          FCB    $FF
629D: FF          FCB    $FF
629E: FF          FCB    $FF
629F: FF          FCB    $FF
62A0: FF          FCB    $FF
62A1: FF          FCB    $FF
62A2: FF          FCB    $FF
62A3: FF          FCB    $FF
62A4: FF          FCB    $FF
62A5: FF          FCB    $FF
62A6: FF          FCB    $FF
62A7: FF          FCB    $FF
62A8: FF          FCB    $FF
62A9: FF          FCB    $FF
62AA: FF          FCB    $FF
62AB: FF          FCB    $FF
62AC: FF          FCB    $FF
62AD: FF          FCB    $FF
62AE: FF          FCB    $FF
62AF: FF          FCB    $FF
62B0: FF          FCB    $FF
62B1: FF          FCB    $FF
62B2: FF          FCB    $FF
62B3: FF          FCB    $FF
62B4: FF          FCB    $FF
62B5: FF          FCB    $FF
62B6: FF          FCB    $FF
62B7: FF          FCB    $FF
62B8: FF          FCB    $FF
62B9: FF          FCB    $FF
62BA: FF          FCB    $FF
62BB: FF          FCB    $FF
62BC: FF          FCB    $FF
62BD: FF          FCB    $FF
62BE: FF          FCB    $FF
62BF: FF          FCB    $FF
62C0: FF          FCB    $FF
62C1: FF          FCB    $FF
62C2: FF          FCB    $FF
62C3: FF          FCB    $FF
62C4: FF          FCB    $FF
62C5: FF          FCB    $FF
62C6: FF          FCB    $FF
62C7: FF          FCB    $FF
62C8: FF          FCB    $FF
62C9: FF          FCB    $FF
62CA: FF          FCB    $FF
62CB: FF          FCB    $FF
62CC: FF          FCB    $FF
62CD: FF          FCB    $FF
62CE: FF          FCB    $FF
62CF: FF          FCB    $FF
62D0: FF          FCB    $FF
62D1: FF          FCB    $FF
62D2: FF          FCB    $FF
62D3: FF          FCB    $FF
62D4: FF          FCB    $FF
62D5: FF          FCB    $FF
62D6: FF          FCB    $FF
62D7: FF          FCB    $FF
62D8: FF          FCB    $FF
62D9: FF          FCB    $FF
62DA: FF          FCB    $FF
62DB: FF          FCB    $FF
62DC: FF          FCB    $FF
62DD: FF          FCB    $FF
62DE: FF          FCB    $FF
62DF: FF          FCB    $FF
62E0: FF          FCB    $FF
62E1: FF          FCB    $FF
62E2: FF          FCB    $FF
62E3: FF          FCB    $FF
62E4: FF          FCB    $FF
62E5: FF          FCB    $FF
62E6: FF          FCB    $FF
62E7: FF          FCB    $FF
62E8: FF          FCB    $FF
62E9: FF          FCB    $FF
62EA: FF          FCB    $FF
62EB: FF          FCB    $FF
62EC: FF          FCB    $FF
62ED: FF          FCB    $FF
62EE: FF          FCB    $FF
62EF: FF          FCB    $FF
62F0: FF          FCB    $FF
62F1: FF          FCB    $FF
62F2: FF          FCB    $FF
62F3: FF          FCB    $FF
62F4: FF          FCB    $FF
62F5: FF          FCB    $FF
62F6: FF          FCB    $FF
62F7: FF          FCB    $FF
62F8: FF          FCB    $FF
62F9: FF          FCB    $FF
62FA: FF          FCB    $FF
62FB: FF          FCB    $FF
62FC: FF          FCB    $FF
62FD: FF          FCB    $FF
62FE: FF          FCB    $FF
62FF: FF          FCB    $FF
6300: FF          FCB    $FF
6301: FF          FCB    $FF
6302: FF          FCB    $FF
6303: FF          FCB    $FF
6304: FF          FCB    $FF
6305: 60 21       BRA    $6328
6307: 60 4A       BRA    $6353
6309: 60 64       BRA    $636F
630B: 60 8A       BRA    $6297
630D: 60 D8       BRA    $62E7
630F: F0          FCB    $F0
6310: E0          FCB    $E0
6311: C0 80       ROLDI  #$80
6313: 70 60       BRN    $6375
6315: 40 00 94    LDD    #$0094
6318: 9C          ASLA
6319: A0          ROLA
631A: 80          CLRA
631B: 84          COMB
631C: 90          TSTA
631D: 84          COMB
631E: 90          TSTA
631F: 80          CLRA
6320: 90          TSTA
6321: 84          COMB
6322: 80          CLRA
6323: 80          CLRA
6324: 84          COMB
6325: 90          TSTA
6326: 84          COMB
6327: 90          TSTA
6328: 80          CLRA
6329: F8          FCB    $F8
632A: 00          FCB    $00
632B: 05          FCB    $05
632C: 00          FCB    $00
632D: 10 00       LDA    #$00
632F: E0          FCB    $E0
6330: 78 80 07    LBRN   $E33A
6333: 00          FCB    $00
6334: 7C 00 F8    LBVS   $642F
6337: B8 94       LSRDI  #$94
6339: 06          FCB    $06
633A: 00          FCB    $00
633B: B0          ABX
633C: F0          FCB    $F0
633D: FF          FCB    $FF
633E: B8 94       LSRDI  #$94
6340: 06          FCB    $06
6341: 00          FCB    $00
6342: B4          LMUL
6343: 00          FCB    $00
6344: EB          FCB    $EB
6345: B8 94       LSRDI  #$94
6347: 06          FCB    $06
6348: 00          FCB    $00
6349: B7          MOVE   Y,X,U
634A: 00          FCB    $00
634B: E7          FCB    $E7
634C: B8 94       LSRDI  #$94
634E: 06          FCB    $06
634F: 00          FCB    $00
6350: BF 00       ASLWA  ,?+
6352: F9          FCB    $F9
6353: B8 94       LSRDI  #$94
6355: 06          FCB    $06
6356: 00          FCB    $00
6357: CA          TSTD
6358: 00          FCB    $00
6359: FF          FCB    $FF
635A: 78 A4 48    LBRN   $07A5
635D: 00          FCB    $00
635E: 80          CLRA
635F: 00          FCB    $00
6360: C0 78       ROLDI  #$78
6362: A8 48       JMP    [,?+]
6364: 00          FCB    $00
6365: 80          CLRA
6366: 00          FCB    $00
6367: E0          FCB    $E0
6368: 78 AC 48    LBRN   $0FB3
636B: 00          FCB    $00
636C: 80          CLRA
636D: 01          FCB    $01
636E: 00          FCB    $00
636F: 78 B0 48    LBRN   $13BA
6372: 00          FCB    $00
6373: 60 00       BRA    $6375
6375: C0 78       ROLDI  #$78
6377: B4          LMUL
6378: 48 00 60    LDS    #$0060
637B: 00          FCB    $00
637C: E0          FCB    $E0
637D: 78 B8 48    LBRN   $1BC8
6380: 00          FCB    $00
6381: 60 01       BRA    $6384
6383: 00          FCB    $00
6384: 78 BC 48    LBRN   $1FCF
6387: 00          FCB    $00
6388: 40 00 C0    LDD    #$00C0
638B: 78 C0 48    LBRN   $23D6
638E: 00          FCB    $00
638F: 40 00 E0    LDD    #$00E0
6392: 78 C4 48    LBRN   $27DD
6395: 00          FCB    $00
6396: 40 01 00    LDD    #$0100
6399: 7A 8C 49    LBCS   $EFE5
639C: 00          FCB    $00
639D: 80          CLRA
639E: 00          FCB    $00
639F: F0          FCB    $F0
63A0: 7A 90 49    LBCS   $F3EC
63A3: 00          FCB    $00
63A4: 80          CLRA
63A5: 01          FCB    $01
63A6: 10 7A       LDA    #$7A
63A8: 94          LSRB
63A9: 49 00       LDS    ,?+
63AB: 80          CLRA
63AC: 01          FCB    $01
63AD: 30 7A       ORA    #$7A
63AF: 98 49       ROR    [,?++]
63B1: 00          FCB    $00
63B2: 60 00       BRA    $63B4
63B4: F0          FCB    $F0
63B5: 7A 9C 49    LBCS   $0001
63B8: 00          FCB    $00
63B9: 60 01       BRA    $63BC
63BB: 10 7A       LDA    #$7A
63BD: A0          ROLA
63BE: 49 00       LDS    ,?+
63C0: 60 01       BRA    $63C3
63C2: 30 7A       ORA    #$7A
63C4: A4 49       RORW   [,?++]
63C6: 00          FCB    $00
63C7: 40 00 F0    LDD    #$00F0
63CA: 7A A8 49    LBCS   $0C16
63CD: 00          FCB    $00
63CE: 40 01 10    LDD    #$0110
63D1: 7A AC 49    LBCS   $101D
63D4: 00          FCB    $00
63D5: 40 01 30    LDD    #$0130
63D8: 78 C8 48    LBRN   $2C23
63DB: 00          FCB    $00
63DC: 70 00       BRN    $63DE
63DE: C0 78       ROLDI  #$78
63E0: CC          ABSA
63E1: 48 00 70    LDS    #$0070
63E4: 00          FCB    $00
63E5: E0          FCB    $E0
63E6: 78 D0 48    LBRN   $3431
63E9: 00          FCB    $00
63EA: 70 01       BRN    $63ED
63EC: 00          FCB    $00
63ED: 78 D4 48    LBRN   $3838
63F0: 00          FCB    $00
63F1: 50 00 C0    CMPU   #$00C0
63F4: 78 D8 48    LBRN   $3C3F
63F7: 00          FCB    $00
63F8: 50 00 E0    CMPU   #$00E0
63FB: 78 DC 48    LBRN   $4046
63FE: 00          FCB    $00
63FF: 50 01 00    CMPU   #$0100
6402: 78 E0 48    LBRN   $444D
6405: 00          FCB    $00
6406: 30 00       ORA    #$00
6408: C0 78       ROLDI  #$78
640A: E4          FCB    $E4
640B: 48 00 30    LDS    #$0030
640E: 00          FCB    $00
640F: E0          FCB    $E0
6410: 78 E8 48    LBRN   $4C5B
6413: 00          FCB    $00
6414: 30 01       ORA    #$01
6416: 00          FCB    $00
6417: 01          FCB    $01
6418: 01          FCB    $01
6419: 01          FCB    $01
641A: 01          FCB    $01
641B: 21 22       SBCB   #$22
641D: 23 01       SBCB   ,?++
641F: 01          FCB    $01
6420: 02          FCB    $02
6421: 03          FCB    $03
6422: 24 25       ANDA   #$25
6424: 25 01       ANDB   #$01
6426: 04          FCB    $04
6427: 09 0A       LEAY   [,-?]
6429: 26 27 28 01 ANDA   $2801
642D: 05          FCB    $05
642E: 0B 0C 29    LEAS   [#$29,?]
6431: 2A 2B       BITA   [,--X]
6433: 01          FCB    $01
6434: 06          FCB    $06
6435: 0D 0E       PUSHU  DP,D
6437: 2C 2D       EORA   #$2D
6439: 2E 07 08 0F EORA   $080F
643D: 10 2F       LDA    #$2F
643F: 30 31       ORA    #$31
6441: 11 12       LDB    #$12
6443: 13 14 32    LDB    #$32,?
6446: 33 34 15    ORB    #$15,Y
6449: 16 17 18 35 ADDA   $1835
644D: 36 37 19 1A CMPA   $191A
6451: 1B 1C 38    ADCB   [#$38,?]
6454: 39 3A       SETLN  [,-Y]
6456: 1D 1E       SUBB   #$1E
6458: 1F 20       SUBB   ,X+
645A: 3B 3C 3D    STB    [#$3D,Y]
645D: 00          FCB    $00
645E: 55 55 55 55 ADDD   #$5555,U
6462: 10 10       LDA    #$10
6464: 10 10       LDA    #$10
6466: 10 10       LDA    #$10
6468: 10 10       LDA    #$10
646A: 10 10       LDA    #$10
646C: 10 10       LDA    #$10
646E: 10 10       LDA    #$10
6470: 10 10       LDA    #$10
6472: 13 00       LDB    ,?+
6474: 00          FCB    $00
6475: 00          FCB    $00
6476: 00          FCB    $00
6477: 00          FCB    $00
6478: 00          FCB    $00
6479: 00          FCB    $00
647A: 00          FCB    $00
647B: 00          FCB    $00
647C: 00          FCB    $00
647D: 00          FCB    $00
647E: 00          FCB    $00
647F: 00          FCB    $00
6480: 00          FCB    $00
6481: 00          FCB    $00
6482: 00          FCB    $00
6483: 00          FCB    $00
6484: 00          FCB    $00
6485: 00          FCB    $00
6486: 00          FCB    $00
6487: 13 00       LDB    ,?+
6489: 00          FCB    $00
648A: 00          FCB    $00
648B: 00          FCB    $00
648C: 00          FCB    $00
648D: 00          FCB    $00
648E: 09 11       LEAY   ,?++
6490: 00          FCB    $00
6491: 00          FCB    $00
6492: 0A 12       LEAU   ,-?
6494: 00          FCB    $00
6495: 04          FCB    $04
6496: 0B 13       LEAS   ,--?
6498: 00          FCB    $00
6499: 05          FCB    $05
649A: 0C 14       PUSHS  X,B
649C: 13 00       LDB    ,?+
649E: 01          FCB    $01
649F: 01          FCB    $01
64A0: 01          FCB    $01
64A1: 00          FCB    $00
64A2: 06          FCB    $06
64A3: 0D 15       PUSHU  X,B,CC
64A5: 01          FCB    $01
64A6: 07          FCB    $07
64A7: 0E 16       PULLS  D,X
64A9: 02          FCB    $02
64AA: 08 0F 17 03 LEAX   [$1703]
64AE: E9          FCB    $E9
64AF: 10 18       LDA    #$18
64B1: 13 00       LDB    ,?+
64B3: 00          FCB    $00
64B4: 00          FCB    $00
64B5: 00          FCB    $00
64B6: 00          FCB    $00
64B7: 00          FCB    $00
64B8: 00          FCB    $00
64B9: 00          FCB    $00
64BA: 00          FCB    $00
64BB: 00          FCB    $00
64BC: 00          FCB    $00
64BD: 00          FCB    $00
64BE: 00          FCB    $00
64BF: 00          FCB    $00
64C0: 00          FCB    $00
64C1: 00          FCB    $00
64C2: 00          FCB    $00
64C3: 00          FCB    $00
64C4: 19 1A       ADCB   #$1A
64C6: 13 00       LDB    ,?+
64C8: 00          FCB    $00
64C9: 00          FCB    $00
64CA: 00          FCB    $00
64CB: 00          FCB    $00
64CC: 00          FCB    $00
64CD: 00          FCB    $00
64CE: 00          FCB    $00
64CF: 00          FCB    $00
64D0: 00          FCB    $00
64D1: 1F 22       SUBB   ,-X
64D3: 1B 1D 20 23 ADCB   [#$2023,?]
64D7: 1C 1E       SUBA   #$1E
64D9: 21 24       SBCB   #$24
64DB: 13 00       LDB    ,?+
64DD: 00          FCB    $00
64DE: 00          FCB    $00
64DF: 00          FCB    $00
64E0: 00          FCB    $00
64E1: 28 2C       BITA   #$2C
64E3: 30 25       ORA    #$25
64E5: 29 2D       BITB   #$2D
64E7: 31 26       ORB    #$26
64E9: 2A 2E       BITA   [,X]
64EB: 32 27 2B 2F ORA    $2B2F
64EF: 33 13       ORB    ,--?
64F1: 00          FCB    $00
64F2: 00          FCB    $00
64F3: 00          FCB    $00
64F4: 00          FCB    $00
64F5: 34 36       CMPA   #$36
64F7: 39 3C 35    SETLN  [#$35,Y]
64FA: 37 3A       CMPB   [,-Y]
64FC: 3D 00       ORCC   #$00
64FE: 38 3B       SETLN  #$3B
6500: 3E 00       EXG    A,A
6502: 00          FCB    $00
6503: 00          FCB    $00
6504: 3F 13       TFR    Y,B
6506: 00          FCB    $00
6507: 00          FCB    $00
6508: 00          FCB    $00
6509: 00          FCB    $00
650A: 40 00 00    LDD    #$0000
650D: 00          FCB    $00
650E: 41 44 46    LDD    #$46,?
6511: 00          FCB    $00
6512: 42 45 45    LDX    #$4545
6515: 47 43       LDU    ,--?
6517: 45 45 45 13 LDY    #$4513,?
651B: 00          FCB    $00
651C: 00          FCB    $00
651D: 55 55 50 51 ADDD   #$5051,U
6521: 52 53 60    CMPS   #$5360
6524: 61 62       BHI    $6588
6526: 63 70       BNE    $6598
6528: 71 72       BLS    $659C
652A: 73 80       BEQ    $64AC
652C: 81          CLRB
652D: 82 83       CLR    ?,?
652F: 13 55 55 55 LDB    #$5555,U
6533: 55 54 55    ADDD   #$55,U
6536: 56 57 64    SUBD   #$5764
6539: 65 66       BPL    $65A1
653B: 67 74       BGT    $65B1
653D: 75 76       BMI    $65B5
653F: 77 84       BLE    $64C5
6541: 85 86       COM    ?,?
6543: 87          NEGB
6544: 13 00       LDB    ,?+
6546: 00          FCB    $00
6547: 55 55 48 49 ADDD   #$4849,U
654B: 4A 4B 58    CMPD   #$4B58
654E: 59 5A       STX    [,-U]
6550: 5B 68       STU    [,S+]
6552: 69 6A 6B    LBHI   $CFC0
6555: 78 79 7A    LBRN   $DED2
6558: 7B 13 55    LBEQ   $78B0
655B: 55 55 55 4C ADDD   #$554C,U
655F: 4D 4E       CMPX   [,?]
6561: 4F 5C 5D    CMPY   [#$5D,U]
6564: 5E          FCB    $5E
6565: 5F          FCB    $5F
6566: 6C 6D 6E    LBVC   $D2D7
6569: 6F 7C 7D    LBGT   $E1E9
656C: 7E 7F 13    LBLT   $E482
656F: 00          FCB    $00
6570: 00          FCB    $00
6571: 40 40 90    LDD    #$4090
6574: 91          TSTB
6575: 00          FCB    $00
6576: 00          FCB    $00
6577: A0          ROLA
6578: A1          ROLB
6579: 00          FCB    $00
657A: 00          FCB    $00
657B: B0          ABX
657C: B1          DAA
657D: B2          SEX
657E: B3          MUL
657F: C0 C1       ROLDI  #$C1
6581: C2          CLRD
6582: C3 13       CLRW   ,--?
6584: 40 55 55    LDD    #$5555
6587: 55 94 95    ADDD   <$95
658A: 96          RORA
658B: 97          RORB
658C: A4 A5       RORW   ?,X
658E: A6 A7       ASLW   D,X
6590: B4          LMUL
6591: B5          DIV    X,B
6592: B6          BMOVE  Y,X,U
6593: B7          MOVE   Y,X,U
6594: C4          NEGD
6595: C5 C6       NEGW   ?,?
6597: C7 13       INCW   ,--?
6599: 00          FCB    $00
659A: 00          FCB    $00
659B: 00          FCB    $00
659C: 00          FCB    $00
659D: 88 89       NEG    [B,?]
659F: 8A          INCB
65A0: 8B 00       INC    ,?+
65A2: 00          FCB    $00
65A3: 00          FCB    $00
65A4: 9B A8       ASR    [A,X]
65A6: A9 AA       JSR    [?,X]
65A8: AB B8 B9    LBSR   $1E64
65AB: BA BB       RORDI  #$BB
65AD: 13 00       LDB    ,?+
65AF: 55 55 55 8C ADDD   #$558C,U
65B3: 8D          DECB
65B4: 8E 8F       DEC    [D,?]
65B6: 9C          ASLA
65B7: 9D          ASLB
65B8: 9E 9F       ASL    [D,?]
65BA: AC AD       DBJNZ  $6569
65BC: AE          NOP
65BD: AF          FCB    $AF
65BE: BC BD       ASRDI  #$BD
65C0: BE BF       ASLDI  #$BF
65C2: 14 00       ADDA   #$00
65C4: 00          FCB    $00
65C5: 00          FCB    $00
65C6: 00          FCB    $00
65C7: 00          FCB    $00
65C8: 01          FCB    $01
65C9: 02          FCB    $02
65CA: 03          FCB    $03
65CB: 10 11       LDA    #$11
65CD: 12 13       LDA    ,--?
65CF: 20 21       SBCA   #$21
65D1: 22 23       SBCA   ,--X
65D3: 30 31       ORA    #$31
65D5: 32 33       ORA    ,--Y
65D7: 14 00       ADDA   #$00
65D9: 00          FCB    $00
65DA: 00          FCB    $00
65DB: 00          FCB    $00
65DC: 04          FCB    $04
65DD: 05          FCB    $05
65DE: 06          FCB    $06
65DF: 07          FCB    $07
65E0: 14 15       ADDA   #$15
65E2: 16 17 24 25 ADDA   $2425
65E6: 26 27 34 35 ANDA   $3435
65EA: 36 37 14 00 CMPA   $1400
65EE: 00          FCB    $00
65EF: 00          FCB    $00
65F0: 00          FCB    $00
65F1: 08 09       LEAX   [,?++]
65F3: 0A 0B       LEAU   [,--?]
65F5: 18 19       ADCA   #$19
65F7: 1A 1B       ADCA   [,--?]
65F9: 28 29       BITA   #$29
65FB: 2A 2B       BITA   [,--X]
65FD: 38 39       SETLN  #$39
65FF: 3A 3B       STA    [,--Y]
6601: 14 00       ADDA   #$00
6603: 40 40 42    LDD    #$4042
6606: 0C 0D       PUSHS  DP,B,CC
6608: 0E 0F       PULLS  CC,D,DP
660A: 1C 1D       SUBA   #$1D
660C: 1E 1F 2C 2D SUBA   [$2C2D]
6610: 2E 2F 3C 3D EORA   [$3C3D]
6614: 3E 3F       EXG    PC,Y
6616: 13 00       LDB    ,?+
6618: 00          FCB    $00
6619: 00          FCB    $00
661A: 00          FCB    $00
661B: C9 00       DECW   ,?+
661D: 00          FCB    $00
661E: 00          FCB    $00
661F: CA          TSTD
6620: CD          ABSB
6621: D0          BSETW  D,X,U
6622: D3          FCB    $D3
6623: CB CE       TSTW   [?,?]
6625: D1          FCB    $D1
6626: D4          FCB    $D4
6627: CC          ABSA
6628: CF          BSET   A,X,U
6629: D2          FCB    $D2
662A: CE          ABSD
662B: 14 00       ADDA   #$00
662D: 00          FCB    $00
662E: 00          FCB    $00
662F: 00          FCB    $00
6630: 40 41 42    LDD    #$4142
6633: 43 50       LDX    ,U+
6635: 51 52       CMPU   ,-U
6637: 53 60       CMPS   ,S+
6639: 61 62       BHI    $669D
663B: 63 70       BNE    $66AD
663D: 71 72       BLS    $66B1
663F: 73 14       BEQ    $6655
6641: 00          FCB    $00
6642: 00          FCB    $00
6643: 00          FCB    $00
6644: 00          FCB    $00
6645: 44 45 46    LDY    #$4546
6648: 47 54 55    LDU    #$55,U
664B: 56 57 64    SUBD   #$5764
664E: 65 66       BPL    $66B6
6650: 67 74       BGT    $66C6
6652: 75 76       BMI    $66CA
6654: 77 14       BLE    $666A
6656: 00          FCB    $00
6657: 00          FCB    $00
6658: 00          FCB    $00
6659: A0          ROLA
665A: 48 49 4A    LDS    #$494A
665D: 4B 58       CMPD   [,U+]
665F: 59 5A       STX    [,-U]
6661: 5B 68       STU    [,S+]
6663: 69 6A 6B    LBHI   $D0D1
6666: 78 79 7A    LBRN   $DFE3
6669: 7B 13 00    LBEQ   $796C
666C: 00          FCB    $00
666D: 00          FCB    $00
666E: 00          FCB    $00
666F: 00          FCB    $00
6670: 00          FCB    $00
6671: 00          FCB    $00
6672: 00          FCB    $00
6673: 00          FCB    $00
6674: 00          FCB    $00
6675: 00          FCB    $00
6676: 00          FCB    $00
6677: 98 99       ROR    [B,?]
6679: 9A          ASRB
667A: 00          FCB    $00
667B: 92 93       TST    ?,?
667D: A2 A3       ROL    ?,X
667F: 14 00       ADDA   #$00
6681: 00          FCB    $00
6682: 00          FCB    $00
6683: 00          FCB    $00
6684: 4C 4D 4E    CMPX   #$4D4E
6687: 4F 5C 5D    CMPY   [#$5D,U]
668A: 5E          FCB    $5E
668B: 5F          FCB    $5F
668C: 6C 6D 6E    LBVC   $D3FD
668F: 6F 7C 7D    LBGT   $E30F
6692: 7E 7F 14    LBLT   $E5A9
6695: 00          FCB    $00
6696: 00          FCB    $00
6697: 00          FCB    $00
6698: 00          FCB    $00
6699: 80          CLRA
669A: 81          CLRB
669B: 82 83       CLR    ?,?
669D: 90          TSTA
669E: 91          TSTB
669F: 92 93       TST    ?,?
66A1: A0          ROLA
66A2: A1          ROLB
66A3: A2 A3       ROL    ?,X
66A5: B0          ABX
66A6: B1          DAA
66A7: B2          SEX
66A8: B3          MUL
66A9: 14 00       ADDA   #$00
66AB: 00          FCB    $00
66AC: 00          FCB    $00
66AD: 00          FCB    $00
66AE: 84          COMB
66AF: 85 86       COM    ?,?
66B1: 87          NEGB
66B2: 94          LSRB
66B3: 95 96       LSR    ?,?
66B5: 97          RORB
66B6: A4 A5       RORW   ?,X
66B8: A6 A7       ASLW   D,X
66BA: B4          LMUL
66BB: B5          DIV    X,B
66BC: B6          BMOVE  Y,X,U
66BD: B7          MOVE   Y,X,U
66BE: 13 00       LDB    ,?+
66C0: 00          FCB    $00
66C1: 00          FCB    $00
66C2: 00          FCB    $00
66C3: 00          FCB    $00
66C4: 00          FCB    $00
66C5: 00          FCB    $00
66C6: 00          FCB    $00
66C7: 00          FCB    $00
66C8: 00          FCB    $00
66C9: 00          FCB    $00
66CA: 00          FCB    $00
66CB: 00          FCB    $00
66CC: 00          FCB    $00
66CD: 00          FCB    $00
66CE: 00          FCB    $00
66CF: C8          DECD
66D0: 00          FCB    $00
66D1: 00          FCB    $00
66D2: 00          FCB    $00
66D3: 14 00       ADDA   #$00
66D5: 00          FCB    $00
66D6: 00          FCB    $00
66D7: 00          FCB    $00
66D8: 88 89       NEG    [B,?]
66DA: 8A          INCB
66DB: 8B 98       INC    [A,?]
66DD: 99          ASRA
66DE: 9A          ASRB
66DF: 9B A8       ASR    [A,X]
66E1: A9 AA       JSR    [?,X]
66E3: AB B8 B9    LBSR   $1F9F
66E6: BA BB       RORDI  #$BB
66E8: 13 00       LDB    ,?+
66EA: 00          FCB    $00
66EB: 00          FCB    $00
66EC: 00          FCB    $00
66ED: D5          FCB    $D5
66EE: D9          FCB    $D9
66EF: DD          FCB    $DD
66F0: DF          FCB    $DF
66F1: D6          FCB    $D6
66F2: DA          FCB    $DA
66F3: DE          FCB    $DE
66F4: E0          FCB    $E0
66F5: D7          FCB    $D7
66F6: DB          FCB    $DB
66F7: 00          FCB    $00
66F8: 00          FCB    $00
66F9: D8          FCB    $D8
66FA: DC          FCB    $DC
66FB: 00          FCB    $00
66FC: 00          FCB    $00
66FD: 13 00       LDB    ,?+
66FF: 00          FCB    $00
6700: 00          FCB    $00
6701: 00          FCB    $00
6702: E1          FCB    $E1
6703: E5          FCB    $E5
6704: 00          FCB    $00
6705: 00          FCB    $00
6706: E2          FCB    $E2
6707: E6          FCB    $E6
6708: 00          FCB    $00
6709: 00          FCB    $00
670A: E3          FCB    $E3
670B: E7          FCB    $E7
670C: 00          FCB    $00
670D: 00          FCB    $00
670E: E4          FCB    $E4
670F: E8          FCB    $E8
6710: 00          FCB    $00
6711: 00          FCB    $00
6712: 14 00       ADDA   #$00
6714: 00          FCB    $00
6715: 00          FCB    $00
6716: 00          FCB    $00
6717: 27 27 27 9C ANDB   $279C
671B: 27 27 8D 9D ANDB   $8D9D
671F: 27 27 8E 9E ANDB   $8E9E
6723: 8C          DECA
6724: 8C          DECA
6725: 8F          RTS
6726: 9F          RTI
6727: 14 00       ADDA   #$00
6729: 00          FCB    $00
672A: 00          FCB    $00
672B: 00          FCB    $00
672C: 27 AF       ANDB   [D,X]
672E: BF C3       ASLWA  ?,?
6730: 27 BC C0    ANDB   [<$C0]
6733: C4          NEGD
6734: AC BD       DBJNZ  $66F3
6736: CD          ABSB
6737: C4          NEGD
6738: AD F3       DXJNZ  $672D
673A: C4          NEGD
673B: C4          NEGD
673C: 14 00       ADDA   #$00
673E: 00          FCB    $00
673F: 00          FCB    $00
6740: 00          FCB    $00
6741: C5 C9       NEGW   [B,?]
6743: C4          NEGD
6744: C4          NEGD
6745: C6          INCD
6746: CA          TSTD
6747: C4          NEGD
6748: C4          NEGD
6749: C7 C4 C4    INCW   <$C4
674C: C4          NEGD
674D: C8          DECD
674E: C4          NEGD
674F: C4          NEGD
6750: C4          NEGD
6751: 14 01       ADDA   #$01
6753: 00          FCB    $00
6754: 00          FCB    $00
6755: 00          FCB    $00
6756: CB CE       TSTW   [?,?]
6758: CF          BSET   A,X,U
6759: D1          FCB    $D1
675A: CC          ABSA
675B: C4          NEGD
675C: D0          BSETW  D,X,U
675D: D2          FCB    $D2
675E: CD          ABSB
675F: C4          NEGD
6760: C4          NEGD
6761: C4          NEGD
6762: C4          NEGD
6763: C4          NEGD
6764: C4          NEGD
6765: C4          NEGD
6766: 14 00       ADDA   #$00
6768: 00          FCB    $00
6769: 00          FCB    $00
676A: 00          FCB    $00
676B: C4          NEGD
676C: C4          NEGD
676D: C4          NEGD
676E: C4          NEGD
676F: C4          NEGD
6770: C4          NEGD
6771: C4          NEGD
6772: C4          NEGD
6773: C4          NEGD
6774: C4          NEGD
6775: C4          NEGD
6776: C4          NEGD
6777: C4          NEGD
6778: C4          NEGD
6779: C4          NEGD
677A: C4          NEGD
677B: 14 55       ADDA   #$55
677D: 00          FCB    $00
677E: 00          FCB    $00
677F: 01          FCB    $01
6780: D3          FCB    $D3
6781: D5          FCB    $D5
6782: D6          FCB    $D6
6783: D7          FCB    $D7
6784: D4          FCB    $D4
6785: D4          FCB    $D4
6786: D4          FCB    $D4
6787: D8          FCB    $D8
6788: C4          NEGD
6789: C4          NEGD
678A: C4          NEGD
678B: D9          FCB    $D9
678C: C4          NEGD
678D: C4          NEGD
678E: C4          NEGD
678F: DA          FCB    $DA
6790: 14 01       ADDA   #$01
6792: 01          FCB    $01
6793: 05          FCB    $05
6794: 05          FCB    $05
6795: C4          NEGD
6796: C4          NEGD
6797: DB          FCB    $DB
6798: DF          FCB    $DF
6799: C4          NEGD
679A: C4          NEGD
679B: DC          FCB    $DC
679C: E0          FCB    $E0
679D: C4          NEGD
679E: C4          NEGD
679F: DD          FCB    $DD
67A0: E1          FCB    $E1
67A1: C4          NEGD
67A2: C4          NEGD
67A3: DE          FCB    $DE
67A4: E2          FCB    $E2
67A5: 14 00       ADDA   #$00
67A7: 00          FCB    $00
67A8: 00          FCB    $00
67A9: 00          FCB    $00
67AA: C4          NEGD
67AB: C4          NEGD
67AC: E3          FCB    $E3
67AD: E4          FCB    $E4
67AE: C4          NEGD
67AF: C4          NEGD
67B0: C4          NEGD
67B1: C4          NEGD
67B2: C4          NEGD
67B3: C4          NEGD
67B4: C4          NEGD
67B5: C4          NEGD
67B6: C4          NEGD
67B7: C4          NEGD
67B8: C4          NEGD
67B9: C4          NEGD
67BA: 15 55       ADDB   #$55
67BC: 55 55 55 00 ADDD   #$5500,U
67C0: 01          FCB    $01
67C1: 02          FCB    $02
67C2: 03          FCB    $03
67C3: 10 11       LDA    #$11
67C5: 12 13       LDA    ,--?
67C7: 20 21       SBCA   #$21
67C9: 22 23       SBCA   ,--X
67CB: 30 31       ORA    #$31
67CD: 32 33       ORA    ,--Y
67CF: 15 55       ADDB   #$55
67D1: 55 55 55 04 ADDD   #$5504,U
67D5: 05          FCB    $05
67D6: 06          FCB    $06
67D7: 07          FCB    $07
67D8: 14 15       ADDA   #$15
67DA: 16 17 24 25 ADDA   $2425
67DE: 26 27 34 35 ANDA   $3435
67E2: 36 37 14 05 CMPA   $1405
67E6: 00          FCB    $00
67E7: 00          FCB    $00
67E8: 00          FCB    $00
67E9: E5          FCB    $E5
67EA: E6          FCB    $E6
67EB: E7          FCB    $E7
67EC: E8          FCB    $E8
67ED: C4          NEGD
67EE: C4          NEGD
67EF: C4          NEGD
67F0: C4          NEGD
67F1: C4          NEGD
67F2: C4          NEGD
67F3: C4          NEGD
67F4: C4          NEGD
67F5: C4          NEGD
67F6: C4          NEGD
67F7: C4          NEGD
67F8: C4          NEGD
67F9: 15 55       ADDB   #$55
67FB: 55 55 55 08 ADDD   #$5508,U
67FF: 09 0A       LEAY   [,-?]
6801: 0B 18       LEAS   [,?+]
6803: 19 1A       ADCB   #$1A
6805: 1B 28       ADCB   [,X+]
6807: 29 2A       BITB   #$2A
6809: 2B 38       BITB   [,Y+]
680B: 39 3A       SETLN  [,-Y]
680D: 3B 15 55 55 STB    #$5555,?
6811: 54 54 0C    ADDD   #$540C
6814: 0D 0E       PUSHU  DP,D
6816: 0F 1C       PULLU  B,DP,X
6818: 1D 1E       SUBB   #$1E
681A: 1F 2C 2D    SUBB   [#$2D,X]
681D: 2E 2F 3C 3D EORA   [$3C3D]
6821: 3E 3F       EXG    PC,Y
6823: 14 54       ADDA   #$54
6825: 00          FCB    $00
6826: 00          FCB    $00
6827: 00          FCB    $00
6828: E9          FCB    $E9
6829: EA          FCB    $EA
682A: EB          FCB    $EB
682B: EC          FCB    $EC
682C: C4          NEGD
682D: ED          FCB    $ED
682E: EE          FCB    $EE
682F: C4          NEGD
6830: C4          NEGD
6831: C4          NEGD
6832: C4          NEGD
6833: C4          NEGD
6834: C4          NEGD
6835: C4          NEGD
6836: C4          NEGD
6837: C4          NEGD
6838: 15 55       ADDB   #$55
683A: 55 55 55 40 ADDD   #$5540,U
683E: 41 42       LDD    ,-?
6840: 43 50       LDX    ,U+
6842: 51 52       CMPU   ,-U
6844: 53 60       CMPS   ,S+
6846: 61 62       BHI    $68AA
6848: 63 70       BNE    $68BA
684A: 71 72       BLS    $68BE
684C: 73 15       BEQ    $6863
684E: 55 00       ADDD   ,?+
6850: 00          FCB    $00
6851: 00          FCB    $00
6852: 44 45 46    LDY    #$4546
6855: 47 54 55    LDU    #$55,U
6858: 56 57 64    SUBD   #$5764
685B: 65 66       BPL    $68C3
685D: 67 74       BGT    $68D3
685F: 75 76       BMI    $68D7
6861: 77 14       BLE    $6877
6863: 00          FCB    $00
6864: 00          FCB    $00
6865: 00          FCB    $00
6866: 00          FCB    $00
6867: EF          FCB    $EF
6868: F0          FCB    $F0
6869: F1          FCB    $F1
686A: F2          FCB    $F2
686B: C4          NEGD
686C: C4          NEGD
686D: C4          NEGD
686E: C4          NEGD
686F: C4          NEGD
6870: C4          NEGD
6871: C4          NEGD
6872: C4          NEGD
6873: C4          NEGD
6874: C4          NEGD
6875: C4          NEGD
6876: C4          NEGD
6877: 15 6A       ADDB   #$6A
6879: 6A 5A 5A    LBCC   $C2D6
687C: 48 49 4A    LDS    #$494A
687F: 4B 58       CMPD   [,U+]
6881: 59 5A       STX    [,-U]
6883: 5B 68       STU    [,S+]
6885: 69 6A 6B    LBHI   $D2F3
6888: 78 79 7A    LBRN   $E205
688B: 7B 15 5A    LBEQ   $7DE8
688E: AA AA       BSR    $683A
6890: AA 4C       BSR    $68DE
6892: 4D 4E       CMPX   [,?]
6894: 4F 5C 5D    CMPY   [#$5D,U]
6897: 5E          FCB    $5E
6898: 5F          FCB    $5F
6899: 6C 6D 6E    LBVC   $D60A
689C: 6F 7C 7D    LBGT   $E51C
689F: 7E 7F 15    LBLT   $E7B7
68A2: 00          FCB    $00
68A3: 00          FCB    $00
68A4: 00          FCB    $00
68A5: 00          FCB    $00
68A6: 88 89       NEG    [B,?]
68A8: 8A          INCB
68A9: 8B B7       INC    D,Y
68AB: B7          MOVE   Y,X,U
68AC: B7          MOVE   Y,X,U
68AD: B7          MOVE   Y,X,U
68AE: B7          MOVE   Y,X,U
68AF: B7          MOVE   Y,X,U
68B0: B7          MOVE   Y,X,U
68B1: B7          MOVE   Y,X,U
68B2: B7          MOVE   Y,X,U
68B3: B7          MOVE   Y,X,U
68B4: B7          MOVE   Y,X,U
68B5: B7          MOVE   Y,X,U
68B6: 15 A8       ADDB   #$A8
68B8: A8 A8       JMP    [A,X]
68BA: AA 80       BSR    $683C
68BC: 81          CLRB
68BD: 82 83       CLR    ?,?
68BF: 90          TSTA
68C0: 91          TSTB
68C1: 92 93       TST    ?,?
68C3: A0          ROLA
68C4: A1          ROLB
68C5: A2 A3       ROL    ?,X
68C7: B0          ABX
68C8: B1          DAA
68C9: B2          SEX
68CA: B3          MUL
68CB: 15 AA       ADDB   #$AA
68CD: AA AA       BSR    $6879
68CF: 00          FCB    $00
68D0: 84          COMB
68D1: 85 86       COM    ?,?
68D3: 87          NEGB
68D4: 94          LSRB
68D5: 95 96       LSR    ?,?
68D7: 97          RORB
68D8: A4 A5       RORW   ?,X
68DA: A6 A7       ASLW   D,X
68DC: B4          LMUL
68DD: B5          DIV    X,B
68DE: B6          BMOVE  Y,X,U
68DF: B7          MOVE   Y,X,U
68E0: 15 00       ADDB   #$00
68E2: 00          FCB    $00
68E3: 00          FCB    $00
68E4: 00          FCB    $00
68E5: 8C          DECA
68E6: B7          MOVE   Y,X,U
68E7: B7          MOVE   Y,X,U
68E8: B7          MOVE   Y,X,U
68E9: B7          MOVE   Y,X,U
68EA: B7          MOVE   Y,X,U
68EB: B7          MOVE   Y,X,U
68EC: B7          MOVE   Y,X,U
68ED: B7          MOVE   Y,X,U
68EE: B7          MOVE   Y,X,U
68EF: B7          MOVE   Y,X,U
68F0: B7          MOVE   Y,X,U
68F1: B7          MOVE   Y,X,U
68F2: B7          MOVE   Y,X,U
68F3: B7          MOVE   Y,X,U
68F4: B7          MOVE   Y,X,U
68F5: 15 00       ADDB   #$00
68F7: 00          FCB    $00
68F8: 00          FCB    $00
68F9: 00          FCB    $00
68FA: 8D          DECB
68FB: 8E 8F       DEC    [D,?]
68FD: C3 B7       CLRW   D,Y
68FF: 99          ASRA
6900: 9A          ASRB
6901: 9B B7       ASR    D,Y
6903: B7          MOVE   Y,X,U
6904: B7          MOVE   Y,X,U
6905: B7          MOVE   Y,X,U
6906: B7          MOVE   Y,X,U
6907: B7          MOVE   Y,X,U
6908: B7          MOVE   Y,X,U
6909: B7          MOVE   Y,X,U
690A: 15 00       ADDB   #$00
690C: 00          FCB    $00
690D: 00          FCB    $00
690E: 00          FCB    $00
690F: 9C          ASLA
6910: B7          MOVE   Y,X,U
6911: B7          MOVE   Y,X,U
6912: B7          MOVE   Y,X,U
6913: 9D          ASLB
6914: B7          MOVE   Y,X,U
6915: B7          MOVE   Y,X,U
6916: B7          MOVE   Y,X,U
6917: 9E B7       ASL    D,Y
6919: B7          MOVE   Y,X,U
691A: B7          MOVE   Y,X,U
691B: B7          MOVE   Y,X,U
691C: B7          MOVE   Y,X,U
691D: B7          MOVE   Y,X,U
691E: B7          MOVE   Y,X,U
691F: 15 00       ADDB   #$00
6921: 00          FCB    $00
6922: 00          FCB    $00
6923: 00          FCB    $00
6924: B7          MOVE   Y,X,U
6925: B7          MOVE   Y,X,U
6926: B7          MOVE   Y,X,U
6927: B7          MOVE   Y,X,U
6928: B7          MOVE   Y,X,U
6929: B7          MOVE   Y,X,U
692A: B7          MOVE   Y,X,U
692B: B7          MOVE   Y,X,U
692C: B7          MOVE   Y,X,U
692D: B7          MOVE   Y,X,U
692E: B7          MOVE   Y,X,U
692F: B7          MOVE   Y,X,U
6930: B7          MOVE   Y,X,U
6931: B7          MOVE   Y,X,U
6932: B7          MOVE   Y,X,U
6933: B7          MOVE   Y,X,U
6934: 15 00       ADDB   #$00
6936: 00          FCB    $00
6937: 00          FCB    $00
6938: 00          FCB    $00
6939: C0 C1       ROLDI  #$C1
693B: C2          CLRD
693C: C3 D0       CLRW   A,U
693E: D1          FCB    $D1
693F: D2          FCB    $D2
6940: D3          FCB    $D3
6941: E0          FCB    $E0
6942: E1          FCB    $E1
6943: E2          FCB    $E2
6944: E3          FCB    $E3
6945: F0          FCB    $F0
6946: F1          FCB    $F1
6947: F2          FCB    $F2
6948: F3          FCB    $F3
6949: 15 00       ADDB   #$00
694B: 00          FCB    $00
694C: 00          FCB    $00
694D: 00          FCB    $00
694E: B7          MOVE   Y,X,U
694F: 9F          RTI
6950: A8 A7       JMP    D,X
6952: B7          MOVE   Y,X,U
6953: B7          MOVE   Y,X,U
6954: A9 A7       JSR    D,X
6956: B7          MOVE   Y,X,U
6957: B7          MOVE   Y,X,U
6958: B7          MOVE   Y,X,U
6959: A7 B7       ROLW   D,Y
695B: B7          MOVE   Y,X,U
695C: B7          MOVE   Y,X,U
695D: A7 15 00 00 ROLW   #$0000,?
6961: 00          FCB    $00
6962: 00          FCB    $00
6963: B7          MOVE   Y,X,U
6964: B7          MOVE   Y,X,U
6965: B7          MOVE   Y,X,U
6966: B8 B7       LSRDI  #$B7
6968: B7          MOVE   Y,X,U
6969: B7          MOVE   Y,X,U
696A: B9 B7       LSRWA  D,Y
696C: B7          MOVE   Y,X,U
696D: B7          MOVE   Y,X,U
696E: BA B7       RORDI  #$B7
6970: B7          MOVE   Y,X,U
6971: B7          MOVE   Y,X,U
6972: BB 00       RORWA  ,?+
6974: 00          FCB    $00
6975: 00          FCB    $00
6976: 00          FCB    $00
6977: 00          FCB    $00
6978: 00          FCB    $00
6979: 00          FCB    $00
697A: 0D 40       PUSHU  S
697C: 41 42       LDD    ,-?
697E: 43 00       LDX    ,?+
6980: 00          FCB    $00
6981: 00          FCB    $00
6982: 00          FCB    $00
6983: 10 10       LDA    #$10
6985: 10 10       LDA    #$10
6987: 10 10       LDA    #$10
6989: 10 10       LDA    #$10
698B: 00          FCB    $00
698C: 00          FCB    $00
698D: 00          FCB    $00
698E: 00          FCB    $00
698F: 00          FCB    $00
6990: 00          FCB    $00
6991: 0A 0E       LEAU   [,?]
6993: 50 51 52    CMPU   #$5152
6996: 53 11       CMPS   ,?++
6998: 14 00       ADDA   #$00
699A: 00          FCB    $00
699B: 10 10       LDA    #$10
699D: 10 10       LDA    #$10
699F: 10 10       LDA    #$10
69A1: 10 10       LDA    #$10
69A3: 00          FCB    $00
69A4: 00          FCB    $00
69A5: 00          FCB    $00
69A6: 05          FCB    $05
69A7: 06          FCB    $06
69A8: 08 0B       LEAX   [,--?]
69AA: 0F 60       PULLU  Y,S
69AC: 61 62       BHI    $6A10
69AE: 63 12       BNE    $69C2
69B0: 15 17       ADDB   #$17
69B2: 00          FCB    $00
69B3: 10 10       LDA    #$10
69B5: 10 10       LDA    #$10
69B7: 10 10       LDA    #$10
69B9: 10 10       LDA    #$10
69BB: 01          FCB    $01
69BC: 02          FCB    $02
69BD: 03          FCB    $03
69BE: 04          FCB    $04
69BF: 07          FCB    $07
69C0: 09 0C 10    LEAY   [#$10,?]
69C3: 70 71       BRN    $6A36
69C5: 72 73       BCS    $6A3A
69C7: 13 16       LDB    ,?
69C9: 18 00       ADCA   #$00
69CB: 10 10       LDA    #$10
69CD: 10 10       LDA    #$10
69CF: 10 10       LDA    #$10
69D1: 10 10       LDA    #$10
69D3: 44 45 46    LDY    #$4546
69D6: 47 48       LDU    [,?+]
69D8: 49 4A       LDS    [,-?]
69DA: 4B 4C 4D    CMPD   [#$4D,?]
69DD: 4E 4F 80    CMPY   #$4F80
69E0: 81          CLRB
69E1: 82 83       CLR    ?,?
69E3: 8C          DECA
69E4: 8D          DECB
69E5: 8E 8F       DEC    [D,?]
69E7: C0 C1       ROLDI  #$C1
69E9: C2          CLRD
69EA: C3 54 55    CLRW   #$55,U
69ED: 56 57 58    SUBD   #$5758
69F0: 59 5A       STX    [,-U]
69F2: 5B 5C 5D    STU    [#$5D,U]
69F5: 5E          FCB    $5E
69F6: 5F          FCB    $5F
69F7: 90          TSTA
69F8: 91          TSTB
69F9: 92 93       TST    ?,?
69FB: 9C          ASLA
69FC: 9D          ASLB
69FD: 9E 9F       ASL    [D,?]
69FF: D0          BSETW  D,X,U
6A00: D1          FCB    $D1
6A01: D2          FCB    $D2
6A02: D3          FCB    $D3
6A03: 64 65       BVC    $6A6A
6A05: 66 67       BGE    $6A6E
6A07: 68 69 6A    LBRA   $D374
6A0A: 6B 6C 6D    LBNE   $D67A
6A0D: 6E 6F A0    LBGE   $D9B0
6A10: A1          ROLB
6A11: A2 A3       ROL    ?,X
6A13: AC AD       DBJNZ  $69C2
6A15: AE          NOP
6A16: AF          FCB    $AF
6A17: E0          FCB    $E0
6A18: E1          FCB    $E1
6A19: E2          FCB    $E2
6A1A: E3          FCB    $E3
6A1B: 74 75       BVS    $6A92
6A1D: 76 77       BLT    $6A96
6A1F: 78 79 7A    LBRN   $E39C
6A22: 7B 7C 7D    LBEQ   $E6A2
6A25: 7E 7F B0    LBLT   $E9D8
6A28: B1          DAA
6A29: B2          SEX
6A2A: B3          MUL
6A2B: BC BD       ASRDI  #$BD
6A2D: BE BF       ASLDI  #$BF
6A2F: F0          FCB    $F0
6A30: F1          FCB    $F1
6A31: F2          FCB    $F2
6A32: F3          FCB    $F3
6A33: 19 1A       ADCB   #$1A
6A35: 1B 1C 21    ADCB   [#$21,?]
6A38: 22 23       SBCA   ,--X
6A3A: 24 84       ANDA   #$84
6A3C: 85 86       COM    ?,?
6A3E: 87          NEGB
6A3F: 88 89       NEG    [B,?]
6A41: 8A          INCB
6A42: 8B C4 C5    INC    <$C5
6A45: C6          INCD
6A46: C7 C8       INCW   [A,?]
6A48: C9 CA       DECW   [?,?]
6A4A: CB 1D 1E 1F TSTW   [#$1E1F,?]
6A4E: 20 25       SBCA   #$25
6A50: 26 27 28 94 ANDA   $2894
6A54: 95 96       LSR    ?,?
6A56: 97          RORB
6A57: 98 99       ROR    [B,?]
6A59: 9A          ASRB
6A5A: 9B D4 D5    ASR    <$D5
6A5D: D6          FCB    $D6
6A5E: D7          FCB    $D7
6A5F: D8          FCB    $D8
6A60: D9          FCB    $D9
6A61: DA          FCB    $DA
6A62: DB          FCB    $DB
6A63: 00          FCB    $00
6A64: 00          FCB    $00
6A65: 00          FCB    $00
6A66: 00          FCB    $00
6A67: 00          FCB    $00
6A68: 00          FCB    $00
6A69: 29 2A       BITB   #$2A
6A6B: A4 A5       RORW   ?,X
6A6D: A6 A7       ASLW   D,X
6A6F: A8 A9       JMP    [B,X]
6A71: AA AB       BSR    $6A1E
6A73: E4          FCB    $E4
6A74: E5          FCB    $E5
6A75: E6          FCB    $E6
6A76: E7          FCB    $E7
6A77: E8          FCB    $E8
6A78: E9          FCB    $E9
6A79: EA          FCB    $EA
6A7A: EB          FCB    $EB
6A7B: 00          FCB    $00
6A7C: 00          FCB    $00
6A7D: 00          FCB    $00
6A7E: 00          FCB    $00
6A7F: 00          FCB    $00
6A80: 00          FCB    $00
6A81: 00          FCB    $00
6A82: 00          FCB    $00
6A83: B4          LMUL
6A84: B5          DIV    X,B
6A85: B6          BMOVE  Y,X,U
6A86: B7          MOVE   Y,X,U
6A87: B8 B9       LSRDI  #$B9
6A89: BA BB       RORDI  #$BB
6A8B: F4          FCB    $F4
6A8C: F5          FCB    $F5
6A8D: F6          FCB    $F6
6A8E: F7          FCB    $F7
6A8F: F8          FCB    $F8
6A90: F9          FCB    $F9
6A91: FA          FCB    $FA
6A92: FB          FCB    $FB
6A93: 10 10       LDA    #$10
6A95: 10 10       LDA    #$10
6A97: 10 10       LDA    #$10
6A99: 10 10       LDA    #$10
6A9B: 00          FCB    $00
6A9C: 2B 2C 2D    BITB   [#$2D,X]
6A9F: 2E 2F 30 31 EORA   [$3031]
6AA3: CC          ABSA
6AA4: CD          ABSB
6AA5: CE          ABSD
6AA6: CF          BSET   A,X,U
6AA7: 37 3B       CMPB   [,--Y]
6AA9: 00          FCB    $00
6AAA: 00          FCB    $00
6AAB: 10 10       LDA    #$10
6AAD: 10 10       LDA    #$10
6AAF: 10 10       LDA    #$10
6AB1: 10 10       LDA    #$10
6AB3: 00          FCB    $00
6AB4: 00          FCB    $00
6AB5: 00          FCB    $00
6AB6: 00          FCB    $00
6AB7: 32 33       ORA    ,--Y
6AB9: 34 35       CMPA   #$35
6ABB: DC          FCB    $DC
6ABC: DD          FCB    $DD
6ABD: DE          FCB    $DE
6ABE: DF          FCB    $DF
6ABF: 38 3C       SETLN  #$3C
6AC1: 00          FCB    $00
6AC2: 00          FCB    $00
6AC3: 10 10       LDA    #$10
6AC5: 10 10       LDA    #$10
6AC7: 10 10       LDA    #$10
6AC9: 10 10       LDA    #$10
6ACB: 00          FCB    $00
6ACC: 00          FCB    $00
6ACD: 00          FCB    $00
6ACE: 00          FCB    $00
6ACF: 00          FCB    $00
6AD0: 00          FCB    $00
6AD1: 00          FCB    $00
6AD2: 36 EC ED    CMPA   [<$ED]
6AD5: EE          FCB    $EE
6AD6: EF          FCB    $EF
6AD7: 39 3D 00 00 SETLN  [#$0000,Y]
6ADB: 10 10       LDA    #$10
6ADD: 10 10       LDA    #$10
6ADF: 10 10       LDA    #$10
6AE1: 10 10       LDA    #$10
6AE3: 00          FCB    $00
6AE4: 00          FCB    $00
6AE5: 00          FCB    $00
6AE6: 00          FCB    $00
6AE7: 00          FCB    $00
6AE8: 00          FCB    $00
6AE9: 00          FCB    $00
6AEA: 00          FCB    $00
6AEB: FC          FCB    $FC
6AEC: FD          FCB    $FD
6AED: FE          FCB    $FE
6AEE: FF          FCB    $FF
6AEF: 3A 00       STA    ,?+
6AF1: 00          FCB    $00
6AF2: 00          FCB    $00
6AF3: 16 16       ADDA   ,?
6AF5: 16 16       ADDA   ,?
6AF7: 16 16       ADDA   ,?
6AF9: 16 16       ADDA   ,?
6AFB: 16 16       ADDA   ,?
6AFD: 16 16       ADDA   ,?
6AFF: 16 16       ADDA   ,?
6B01: 16 16       ADDA   ,?
6B03: 00          FCB    $00
6B04: 00          FCB    $00
6B05: 00          FCB    $00
6B06: 00          FCB    $00
6B07: 00          FCB    $00
6B08: 00          FCB    $00
6B09: 00          FCB    $00
6B0A: 00          FCB    $00
6B0B: 16 16       ADDA   ,?
6B0D: 16 16       ADDA   ,?
6B0F: 16 16       ADDA   ,?
6B11: 16 16       ADDA   ,?
6B13: 16 16       ADDA   ,?
6B15: 16 16       ADDA   ,?
6B17: 16 16       ADDA   ,?
6B19: 16 16       ADDA   ,?
6B1B: 00          FCB    $00
6B1C: 00          FCB    $00
6B1D: 00          FCB    $00
6B1E: 00          FCB    $00
6B1F: 00          FCB    $00
6B20: 00          FCB    $00
6B21: 00          FCB    $00
6B22: 00          FCB    $00
6B23: 16 16       ADDA   ,?
6B25: 16 16       ADDA   ,?
6B27: 16 16       ADDA   ,?
6B29: 16 16       ADDA   ,?
6B2B: 16 16       ADDA   ,?
6B2D: 16 16       ADDA   ,?
6B2F: 16 16       ADDA   ,?
6B31: 16 16       ADDA   ,?
6B33: 00          FCB    $00
6B34: 00          FCB    $00
6B35: 00          FCB    $00
6B36: 00          FCB    $00
6B37: 00          FCB    $00
6B38: 00          FCB    $00
6B39: 00          FCB    $00
6B3A: 00          FCB    $00
6B3B: 16 16       ADDA   ,?
6B3D: 16 16       ADDA   ,?
6B3F: 16 16       ADDA   ,?
6B41: 16 16       ADDA   ,?
6B43: 16 16       ADDA   ,?
6B45: 16 16       ADDA   ,?
6B47: 16 16       ADDA   ,?
6B49: 16 16       ADDA   ,?
6B4B: 00          FCB    $00
6B4C: 00          FCB    $00
6B4D: 00          FCB    $00
6B4E: 00          FCB    $00
6B4F: 00          FCB    $00
6B50: 00          FCB    $00
6B51: 00          FCB    $00
6B52: 00          FCB    $00
6B53: 16 16       ADDA   ,?
6B55: 16 16       ADDA   ,?
6B57: 16 16       ADDA   ,?
6B59: 16 16       ADDA   ,?
6B5B: 16 16       ADDA   ,?
6B5D: 16 16       ADDA   ,?
6B5F: 56 56 56    SUBD   #$5656
6B62: 96          RORA
6B63: 96          RORA
6B64: 96          RORA
6B65: 96          RORA
6B66: 96          RORA
6B67: 96          RORA
6B68: 96          RORA
6B69: 96          RORA
6B6A: 96          RORA
6B6B: 16 16       ADDA   ,?
6B6D: 16 16       ADDA   ,?
6B6F: 16 16       ADDA   ,?
6B71: 16 16       ADDA   ,?
6B73: 16 16       ADDA   ,?
6B75: 16 16       ADDA   ,?
6B77: 16 16       ADDA   ,?
6B79: 56 96 96    SUBD   #$9696
6B7C: 96          RORA
6B7D: 96          RORA
6B7E: 96          RORA
6B7F: 96          RORA
6B80: 96          RORA
6B81: 96          RORA
6B82: 96          RORA
6B83: 16 16       ADDA   ,?
6B85: 16 16       ADDA   ,?
6B87: 16 16       ADDA   ,?
6B89: 16 16       ADDA   ,?
6B8B: 16 16       ADDA   ,?
6B8D: 16 56       ADDA   ,U
6B8F: 56 56 56    SUBD   #$5656
6B92: 96          RORA
6B93: 96          RORA
6B94: 96          RORA
6B95: 96          RORA
6B96: 96          RORA
6B97: 96          RORA
6B98: 96          RORA
6B99: 96          RORA
6B9A: 96          RORA
6B9B: 16 16       ADDA   ,?
6B9D: 16 16       ADDA   ,?
6B9F: 16 16       ADDA   ,?
6BA1: 16 16       ADDA   ,?
6BA3: 16 16       ADDA   ,?
6BA5: 16 56       ADDA   ,U
6BA7: 96          RORA
6BA8: 96          RORA
6BA9: 96          RORA
6BAA: 96          RORA
6BAB: 96          RORA
6BAC: 96          RORA
6BAD: 96          RORA
6BAE: 96          RORA
6BAF: 96          RORA
6BB0: 96          RORA
6BB1: 96          RORA
6BB2: 96          RORA
6BB3: 16 16       ADDA   ,?
6BB5: 16 16       ADDA   ,?
6BB7: 16 16       ADDA   ,?
6BB9: 16 16       ADDA   ,?
6BBB: 16 16       ADDA   ,?
6BBD: 56 96 96    SUBD   #$9696
6BC0: 96          RORA
6BC1: 96          RORA
6BC2: 96          RORA
6BC3: 96          RORA
6BC4: 96          RORA
6BC5: 96          RORA
6BC6: 96          RORA
6BC7: 96          RORA
6BC8: 96          RORA
6BC9: 96          RORA
6BCA: 96          RORA
6BCB: 16 16       ADDA   ,?
6BCD: 16 16       ADDA   ,?
6BCF: 16 16       ADDA   ,?
6BD1: 16 16       ADDA   ,?
6BD3: 16 16       ADDA   ,?
6BD5: 96          RORA
6BD6: 96          RORA
6BD7: 96          RORA
6BD8: 96          RORA
6BD9: 96          RORA
6BDA: 96          RORA
6BDB: 96          RORA
6BDC: 96          RORA
6BDD: 96          RORA
6BDE: 96          RORA
6BDF: 96          RORA
6BE0: 96          RORA
6BE1: 96          RORA
6BE2: 96          RORA
6BE3: 16 16       ADDA   ,?
6BE5: 16 16       ADDA   ,?
6BE7: 16 16       ADDA   ,?
6BE9: 16 16       ADDA   ,?
6BEB: 16 16       ADDA   ,?
6BED: 96          RORA
6BEE: 96          RORA
6BEF: 96          RORA
6BF0: 96          RORA
6BF1: 96          RORA
6BF2: 96          RORA
6BF3: 96          RORA
6BF4: 96          RORA
6BF5: 96          RORA
6BF6: 96          RORA
6BF7: 96          RORA
6BF8: 96          RORA
6BF9: 96          RORA
6BFA: 96          RORA
6BFB: 16 16       ADDA   ,?
6BFD: 16 16       ADDA   ,?
6BFF: 16 16       ADDA   ,?
6C01: 16 16       ADDA   ,?
6C03: 16 16       ADDA   ,?
6C05: 96          RORA
6C06: 96          RORA
6C07: 96          RORA
6C08: 96          RORA
6C09: 96          RORA
6C0A: 96          RORA
6C0B: 96          RORA
6C0C: 96          RORA
6C0D: 96          RORA
6C0E: 96          RORA
6C0F: 96          RORA
6C10: 96          RORA
6C11: 96          RORA
6C12: 96          RORA
6C13: 00          FCB    $00
6C14: 00          FCB    $00
6C15: 00          FCB    $00
6C16: 00          FCB    $00
6C17: 00          FCB    $00
6C18: 00          FCB    $00
6C19: 00          FCB    $00
6C1A: 00          FCB    $00
6C1B: 96          RORA
6C1C: 96          RORA
6C1D: 96          RORA
6C1E: 96          RORA
6C1F: 96          RORA
6C20: 96          RORA
6C21: 96          RORA
6C22: 96          RORA
6C23: 96          RORA
6C24: 96          RORA
6C25: 96          RORA
6C26: 96          RORA
6C27: 96          RORA
6C28: 96          RORA
6C29: 96          RORA
6C2A: 96          RORA
6C2B: 00          FCB    $00
6C2C: 00          FCB    $00
6C2D: 00          FCB    $00
6C2E: 00          FCB    $00
6C2F: 00          FCB    $00
6C30: 00          FCB    $00
6C31: 00          FCB    $00
6C32: 00          FCB    $00
6C33: 96          RORA
6C34: 96          RORA
6C35: 96          RORA
6C36: 96          RORA
6C37: 96          RORA
6C38: 96          RORA
6C39: 96          RORA
6C3A: 96          RORA
6C3B: 96          RORA
6C3C: 96          RORA
6C3D: 96          RORA
6C3E: 96          RORA
6C3F: 96          RORA
6C40: 96          RORA
6C41: 96          RORA
6C42: 96          RORA
6C43: 00          FCB    $00
6C44: 00          FCB    $00
6C45: 00          FCB    $00
6C46: 00          FCB    $00
6C47: 00          FCB    $00
6C48: 00          FCB    $00
6C49: 00          FCB    $00
6C4A: 00          FCB    $00
6C4B: 96          RORA
6C4C: 96          RORA
6C4D: 96          RORA
6C4E: 96          RORA
6C4F: 96          RORA
6C50: 96          RORA
6C51: 96          RORA
6C52: 96          RORA
6C53: 96          RORA
6C54: 96          RORA
6C55: 96          RORA
6C56: 96          RORA
6C57: 96          RORA
6C58: 96          RORA
6C59: 96          RORA
6C5A: 96          RORA
6C5B: 00          FCB    $00
6C5C: 00          FCB    $00
6C5D: 00          FCB    $00
6C5E: 00          FCB    $00
6C5F: 00          FCB    $00
6C60: 00          FCB    $00
6C61: 00          FCB    $00
6C62: 00          FCB    $00
6C63: 96          RORA
6C64: 96          RORA
6C65: 96          RORA
6C66: 96          RORA
6C67: 96          RORA
6C68: 96          RORA
6C69: 96          RORA
6C6A: 96          RORA
6C6B: 96          RORA
6C6C: 96          RORA
6C6D: 96          RORA
6C6E: 96          RORA
6C6F: 96          RORA
6C70: 96          RORA
6C71: 96          RORA
6C72: 96          RORA
6C73: 33 33       ORB    ,--Y
6C75: 33 34 50    ORB    #$50,Y
6C78: 33 33       ORB    ,--Y
6C7A: 33 35 36 37 ORB    #$3637,Y
6C7E: 51 52       CMPU   ,-U
6C80: 53 38       CMPS   [,Y+]
6C82: 39 3A       SETLN  [,-Y]
6C84: 3B 54 55    STB    #$55,U
6C87: 56 33 3C    SUBD   #$333C
6C8A: 3D 3E       ORCC   #$3E
6C8C: 57 58       SUBD   [,U+]
6C8E: 59 33       STX    ,--Y
6C90: 3F 40       TFR    A,DP
6C92: 41 5A       LDD    [,-U]
6C94: 5B 5C 33    STU    [#$33,U]
6C97: 42 43 44    LDX    #$4344
6C9A: 5D          FCB    $5D
6C9B: 5E          FCB    $5E
6C9C: 5F          FCB    $5F
6C9D: 45 46       LDY    ,?
6C9F: 47 48       LDU    [,?+]
6CA1: 60 61       BRA    $6D04
6CA3: 62 33       BCC    $6CD8
6CA5: 49 4A       LDS    [,-?]
6CA7: 4B 63       CMPD   ,--S
6CA9: 64 65       BVC    $6D10
6CAB: 33 4C 4D    ORB    [#$4D,?]
6CAE: 4E 66 67    CMPY   #$6667
6CB1: 68 33 33    LBRA   $9FE7
6CB4: 33 4F 69 6A ORB    [$696A]
6CB8: 33 83       ORB    ?,?
6CBA: 83          COMA
6CBB: 83          COMA
6CBC: 6B 6C 6D    LBNE   $D92C
6CBF: 6E 83 83    LBGE   $F045
6CC2: 83          COMA
6CC3: 6F 70 71    LBGT   $DD37
6CC6: 72 83       BCS    $6C4B
6CC8: 83          COMA
6CC9: 83          COMA
6CCA: 73 74       BEQ    $6D40
6CCC: 75 76       BMI    $6D44
6CCE: 83          COMA
6CCF: 83          COMA
6CD0: 83          COMA
6CD1: 77 78       BLE    $6D4B
6CD3: 79 7A 83    LBLS   $E759
6CD6: 83          COMA
6CD7: 83          COMA
6CD8: 7B 7C 7D    LBEQ   $E958
6CDB: 7E 83 83    LBLT   $F061
6CDE: 83          COMA
6CDF: 7F 80 81    LBLE   $ED63
6CE2: 82 83       CLR    ?,?
6CE4: 83          COMA
6CE5: 83          COMA
6CE6: 83          COMA
6CE7: 84          COMB
6CE8: 85 86       COM    ?,?
6CEA: 83          COMA
6CEB: 83          COMA
6CEC: 83          COMA
6CED: 87          NEGB
6CEE: 88 89       NEG    [B,?]
6CF0: 8A          INCB
6CF1: 83          COMA
6CF2: 83          COMA
6CF3: 83          COMA
6CF4: 8B 8C 8D    INC    [<$8D]
6CF7: 8E 83       DEC    ?,?
6CF9: 83          COMA
6CFA: 83          COMA
6CFB: 8F          RTS
6CFC: 90          TSTA
6CFD: 91          TSTB
6CFE: 92 01       TST    ,?++
6D00: 02          FCB    $02
6D01: 03          FCB    $03
6D02: 04          FCB    $04
6D03: 05          FCB    $05
6D04: 06          FCB    $06
6D05: 07          FCB    $07
6D06: 01          FCB    $01
6D07: 02          FCB    $02
6D08: 03          FCB    $03
6D09: 08 09       LEAX   [,?++]
6D0B: 0A 0B       LEAU   [,--?]
6D0D: 01          FCB    $01
6D0E: 02          FCB    $02
6D0F: 03          FCB    $03
6D10: 0C 0D       PUSHS  DP,B,CC
6D12: 0E 0F       PULLS  CC,D,DP
6D14: 01          FCB    $01
6D15: 02          FCB    $02
6D16: 03          FCB    $03
6D17: 10 11       LDA    #$11
6D19: 12 13       LDA    ,--?
6D1B: 01          FCB    $01
6D1C: 14 15       ADDA   #$15
6D1E: 16 17 18 19 ADDA   $1819
6D22: 1A 1B       ADCA   [,--?]
6D24: 1C 1D       SUBA   #$1D
6D26: 1E 1F 20 21 SUBA   [$2021]
6D2A: 22 23       SBCA   ,--X
6D2C: 24 25       ANDA   #$25
6D2E: 26 27 01 28 ANDA   $0128
6D32: 29 2A       BITB   #$2A
6D34: 2B 2C 2D    BITB   [#$2D,X]
6D37: 01          FCB    $01
6D38: 02          FCB    $02
6D39: 03          FCB    $03
6D3A: 04          FCB    $04
6D3B: 2E 2F 30 01 EORA   [$3001]
6D3F: 02          FCB    $02
6D40: 03          FCB    $03
6D41: 04          FCB    $04
6D42: 2E 31       EORA   ,Y++
6D44: 32 00       ORA    ,?+
6D46: 55 55 55 55 ADDD   #$5555,U
6D4A: 10 10       LDA    #$10
6D4C: 10 10       LDA    #$10
6D4E: 10 10       LDA    #$10
6D50: 10 10       LDA    #$10
6D52: 10 10       LDA    #$10
6D54: 10 10       LDA    #$10
6D56: 10 10       LDA    #$10
6D58: 10 10       LDA    #$10
6D5A: 17 00       ADDB   ,?+
6D5C: 00          FCB    $00
6D5D: 00          FCB    $00
6D5E: 00          FCB    $00
6D5F: 00          FCB    $00
6D60: 00          FCB    $00
6D61: 00          FCB    $00
6D62: 00          FCB    $00
6D63: 10 10       LDA    #$10
6D65: 10 10       LDA    #$10
6D67: 20 20       SBCA   #$20
6D69: 20 20       SBCA   #$20
6D6B: 30 30       ORA    #$30
6D6D: 30 30       ORA    #$30
6D6F: 17 00       ADDB   ,?+
6D71: 00          FCB    $00
6D72: 00          FCB    $00
6D73: 00          FCB    $00
6D74: 01          FCB    $01
6D75: 01          FCB    $01
6D76: 01          FCB    $01
6D77: 01          FCB    $01
6D78: 11 11       LDB    #$11
6D7A: 11 11       LDB    #$11
6D7C: 21 21       SBCB   #$21
6D7E: 21 21       SBCB   #$21
6D80: 31 31       ORB    #$31
6D82: 31 31       ORB    #$31
6D84: 17 00       ADDB   ,?+
6D86: 00          FCB    $00
6D87: 00          FCB    $00
6D88: 00          FCB    $00
6D89: 02          FCB    $02
6D8A: 02          FCB    $02
6D8B: 02          FCB    $02
6D8C: 02          FCB    $02
6D8D: 12 12       LDA    ,-?
6D8F: 12 12       LDA    ,-?
6D91: 22 22       SBCA   ,-X
6D93: 22 22       SBCA   ,-X
6D95: 32 32       ORA    ,-Y
6D97: 32 32       ORA    ,-Y
6D99: 17 00       ADDB   ,?+
6D9B: 00          FCB    $00
6D9C: 00          FCB    $00
6D9D: 00          FCB    $00
6D9E: 03          FCB    $03
6D9F: 03          FCB    $03
6DA0: 03          FCB    $03
6DA1: 03          FCB    $03
6DA2: 13 13       LDB    ,--?
6DA4: 13 13       LDB    ,--?
6DA6: 23 23       SBCB   ,--X
6DA8: 23 23       SBCB   ,--X
6DAA: 33 33       ORB    ,--Y
6DAC: 33 33       ORB    ,--Y
6DAE: 17 AA       ADDB   [?,X]
6DB0: AA AA       BSR    $6D5C
6DB2: AA 23       BSR    $6DD7
6DB4: 23 23       SBCB   ,--X
6DB6: 23 23       SBCB   ,--X
6DB8: 23 23       SBCB   ,--X
6DBA: 06          FCB    $06
6DBB: 23 23       SBCB   ,--X
6DBD: 15 16       ADDB   #$16
6DBF: 23 23       SBCB   ,--X
6DC1: 25 26       ANDB   #$26
6DC3: 17 AA       ADDB   [?,X]
6DC5: AA AA       BSR    $6D71
6DC7: AA 23       BSR    $6DEC
6DC9: 23 07 38 23 SBCB   $3823
6DCD: 34 17       CMPA   #$17
6DCF: 38 23       SETLN  #$23
6DD1: 35 27       CMPB   #$27
6DD3: 38 23       SETLN  #$23
6DD5: 36 37 38 17 CMPA   $3817
6DD9: AA AA       BSR    $6D85
6DDB: AA AA       BSR    $6D87
6DDD: 23 09       SBCB   [,?++]
6DDF: 18 18       ADCA   #$18
6DE1: 23 19       SBCB   [,?++]
6DE3: 18 18       ADCA   #$18
6DE5: 23 29       SBCB   [,X++]
6DE7: 18 18       ADCA   #$18
6DE9: 23 39       SBCB   [,Y++]
6DEB: 18 18       ADCA   #$18
6DED: 17 00       ADDB   ,?+
6DEF: 00          FCB    $00
6DF0: 00          FCB    $00
6DF1: 0A 03       LEAU   ,--?
6DF3: 03          FCB    $03
6DF4: 03          FCB    $03
6DF5: 03          FCB    $03
6DF6: 13 13       LDB    ,--?
6DF8: 13 13       LDB    ,--?
6DFA: 23 23       SBCB   ,--X
6DFC: 23 23       SBCB   ,--X
6DFE: 33 33       ORB    ,--Y
6E00: 0E 0F       PULLS  CC,D,DP
6E02: 17 AA       ADDB   [?,X]
6E04: AA AA       BSR    $6DB0
6E06: AA 0A       BSR    $6E12
6E08: 0B 0C 0D    LEAS   [#$0D,?]
6E0B: 1A 1B       ADCA   [,--?]
6E0D: 1C 1D       SUBA   #$1D
6E0F: 2A 2B       BITA   [,--X]
6E11: 2C 2D       EORA   #$2D
6E13: 3A 3B       STA    [,--Y]
6E15: 3C 3D       ANDCC  #$3D
6E17: 17 AA       ADDB   [?,X]
6E19: AA A8       BSR    $6DC3
6E1B: A8 40       JMP    ,?+
6E1D: 41 42       LDD    ,-?
6E1F: 43 18       LDX    [,?+]
6E21: 51 52       CMPU   ,-U
6E23: 53 18       CMPS   [,?+]
6E25: 61 62       BHI    $6E89
6E27: 63 18       BNE    $6E41
6E29: 71 72       BLS    $6E9D
6E2B: 73 17       BEQ    $6E44
6E2D: A8 A0       JMP    A,X
6E2F: A0          ROLA
6E30: A8 44 45    JMP    #$45,?
6E33: 46 47 54    LDU    #$4754
6E36: 55 56       ADDD   ,U
6E38: 57 64 65    SUBD   #$65,S
6E3B: 66 67       BGE    $6EA4
6E3D: 74 75       BVS    $6EB4
6E3F: 76 77       BLT    $6EB8
6E41: 17 00       ADDB   ,?+
6E43: 00          FCB    $00
6E44: 00          FCB    $00
6E45: AA 03       BSR    $6E4A
6E47: 03          FCB    $03
6E48: 03          FCB    $03
6E49: 03          FCB    $03
6E4A: 13 13       LDB    ,--?
6E4C: 13 13       LDB    ,--?
6E4E: 23 23       SBCB   ,--X
6E50: 23 23       SBCB   ,--X
6E52: 1E 1F 2E 2F SUBA   [$2E2F]
6E56: 17 AA       ADDB   [?,X]
6E58: AA AA       BSR    $6E04
6E5A: A0          ROLA
6E5B: 48 49 4A    LDS    #$494A
6E5E: 4B 58       CMPD   [,U+]
6E60: 59 5A       STX    [,-U]
6E62: 5B 68       STU    [,S+]
6E64: 69 6A 6B    LBHI   $D8D2
6E67: 78 79 7A    LBRN   $E7E4
6E6A: 7B 17 80    LBEQ   $85ED
6E6D: 00          FCB    $00
6E6E: 00          FCB    $00
6E6F: 00          FCB    $00
6E70: 4C 4D 4E    CMPX   #$4D4E
6E73: 4F 5C 5D    CMPY   [#$5D,U]
6E76: 5E          FCB    $5E
6E77: 5F          FCB    $5F
6E78: 6C 6D 6E    LBVC   $DBE9
6E7B: 6F 7C 7D    LBGT   $EAFB
6E7E: 7E 7F 17    LBLT   $ED98
6E81: 00          FCB    $00
6E82: 00          FCB    $00
6E83: 00          FCB    $00
6E84: 00          FCB    $00
6E85: 80          CLRA
6E86: 81          CLRB
6E87: 82 83       CLR    ?,?
6E89: 90          TSTA
6E8A: 91          TSTB
6E8B: 92 93       TST    ?,?
6E8D: A0          ROLA
6E8E: A1          ROLB
6E8F: A2 A3       ROL    ?,X
6E91: B0          ABX
6E92: B1          DAA
6E93: B2          SEX
6E94: B3          MUL
6E95: 17 00       ADDB   ,?+
6E97: 00          FCB    $00
6E98: 00          FCB    $00
6E99: AA 03       BSR    $6E9E
6E9B: 03          FCB    $03
6E9C: 03          FCB    $03
6E9D: 03          FCB    $03
6E9E: 13 13       LDB    ,--?
6EA0: 13 13       LDB    ,--?
6EA2: 23 23       SBCB   ,--X
6EA4: 23 0E       SBCB   [,?]
6EA6: 2F 2F 70 3F EORB   [$703F]
6EAA: 17 AA       ADDB   [?,X]
6EAC: AA AA       BSR    $6E58
6EAE: 02          FCB    $02
6EAF: 84          COMB
6EB0: 85 86       COM    ?,?
6EB2: 87          NEGB
6EB3: 94          LSRB
6EB4: 95 96       LSR    ?,?
6EB6: 97          RORB
6EB7: A4 A5       RORW   ?,X
6EB9: A6 A7       ASLW   D,X
6EBB: B4          LMUL
6EBC: B5          DIV    X,B
6EBD: B6          BMOVE  Y,X,U
6EBE: B7          MOVE   Y,X,U
6EBF: 17 02       ADDB   ,-?
6EC1: 00          FCB    $00
6EC2: 00          FCB    $00
6EC3: 00          FCB    $00
6EC4: 88 89       NEG    [B,?]
6EC6: 8A          INCB
6EC7: 8B 98       INC    [A,?]
6EC9: 99          ASRA
6ECA: 9A          ASRB
6ECB: 9B A8       ASR    [A,X]
6ECD: A9 AA       JSR    [?,X]
6ECF: AB B8 B9    LBSR   $278B
6ED2: BA BB       RORDI  #$BB
6ED4: 17 00       ADDB   ,?+
6ED6: 00          FCB    $00
6ED7: 00          FCB    $00
6ED8: AA 8C       BSR    $6E66
6EDA: 8D          DECB
6EDB: 8E 8F       DEC    [D,?]
6EDD: 9C          ASLA
6EDE: 9D          ASLB
6EDF: 9E 9F       ASL    [D,?]
6EE1: AC AD       DBJNZ  $6E90
6EE3: AE          NOP
6EE4: AF          FCB    $AF
6EE5: BC BD       ASRDI  #$BD
6EE7: BE BF       ASLDI  #$BF
6EE9: 17 00       ADDB   ,?+
6EEB: 00          FCB    $00
6EEC: 00          FCB    $00
6EED: 00          FCB    $00
6EEE: 01          FCB    $01
6EEF: 01          FCB    $01
6EF0: 01          FCB    $01
6EF1: 01          FCB    $01
6EF2: 11 11       LDB    #$11
6EF4: 11 11       LDB    #$11
6EF6: 21 21       SBCB   #$21
6EF8: 21 C1       SBCB   #$C1
6EFA: 31 31       ORB    #$31
6EFC: C0 C2       ROLDI  #$C2
6EFE: 17 00       ADDB   ,?+
6F00: 00          FCB    $00
6F01: 00          FCB    $00
6F02: 00          FCB    $00
6F03: 02          FCB    $02
6F04: 02          FCB    $02
6F05: E0          FCB    $E0
6F06: C3 12       CLRW   ,-?
6F08: D1          FCB    $D1
6F09: D2          FCB    $D2
6F0A: D3          FCB    $D3
6F0B: 22 E1       SBCA   B,S
6F0D: E2          FCB    $E2
6F0E: E3          FCB    $E3
6F0F: F0          FCB    $F0
6F10: F1          FCB    $F1
6F11: F2          FCB    $F2
6F12: F3          FCB    $F3
6F13: 17 00       ADDB   ,?+
6F15: 00          FCB    $00
6F16: 00          FCB    $00
6F17: 00          FCB    $00
6F18: C4          NEGD
6F19: C5 C6       NEGW   ?,?
6F1B: C7 D4 D5    INCW   <$D5
6F1E: D6          FCB    $D6
6F1F: D7          FCB    $D7
6F20: E4          FCB    $E4
6F21: E5          FCB    $E5
6F22: E6          FCB    $E6
6F23: E7          FCB    $E7
6F24: F4          FCB    $F4
6F25: F5          FCB    $F5
6F26: F6          FCB    $F6
6F27: F7          FCB    $F7
6F28: 17 00       ADDB   ,?+
6F2A: 00          FCB    $00
6F2B: 80          CLRA
6F2C: 80          CLRA
6F2D: C8          DECD
6F2E: C9 CA       DECW   [?,?]
6F30: CB D8       TSTW   [A,U]
6F32: D9          FCB    $D9
6F33: DA          FCB    $DA
6F34: DB          FCB    $DB
6F35: E8          FCB    $E8
6F36: E9          FCB    $E9
6F37: EA          FCB    $EA
6F38: EB          FCB    $EB
6F39: F8          FCB    $F8
6F3A: F9          FCB    $F9
6F3B: FA          FCB    $FA
6F3C: FB          FCB    $FB
6F3D: 17 80       ADDB   A,?
6F3F: A0          ROLA
6F40: A0          ROLA
6F41: A0          ROLA
6F42: CC          ABSA
6F43: CD          ABSB
6F44: CE          ABSD
6F45: CF          BSET   A,X,U
6F46: DC          FCB    $DC
6F47: DD          FCB    $DD
6F48: DE          FCB    $DE
6F49: DF          FCB    $DF
6F4A: EC          FCB    $EC
6F4B: ED          FCB    $ED
6F4C: EE          FCB    $EE
6F4D: EF          FCB    $EF
6F4E: FC          FCB    $FC
6F4F: FD          FCB    $FD
6F50: FE          FCB    $FE
6F51: FF          FCB    $FF
6F52: 18 00       ADCA   #$00
6F54: 00          FCB    $00
6F55: 18 A8       ADCA   #$A8
6F57: 00          FCB    $00
6F58: 01          FCB    $01
6F59: 02          FCB    $02
6F5A: 03          FCB    $03
6F5B: 10 11       LDA    #$11
6F5D: 12 13       LDA    ,--?
6F5F: 20 21       SBCA   #$21
6F61: 22 23       SBCA   ,--X
6F63: 30 31       ORA    #$31
6F65: 32 33       ORA    ,--Y
6F67: 18 00       ADCA   #$00
6F69: 00          FCB    $00
6F6A: 00          FCB    $00
6F6B: 00          FCB    $00
6F6C: 04          FCB    $04
6F6D: 04          FCB    $04
6F6E: 04          FCB    $04
6F6F: 04          FCB    $04
6F70: 14 14       ADDA   #$14
6F72: 14 14       ADDA   #$14
6F74: 24 24       ANDA   #$24
6F76: 24 24       ANDA   #$24
6F78: 34 34       CMPA   #$34
6F7A: 05          FCB    $05
6F7B: 06          FCB    $06
6F7C: 18 00       ADCA   #$00
6F7E: 00          FCB    $00
6F7F: 00          FCB    $00
6F80: 00          FCB    $00
6F81: 08 09       LEAX   [,?++]
6F83: 0A 0B       LEAU   [,--?]
6F85: 18 19       ADCA   #$19
6F87: 1A 1B       ADCA   [,--?]
6F89: 28 29       BITA   #$29
6F8B: 2A 2B       BITA   [,--X]
6F8D: 38 39       SETLN  #$39
6F8F: 3A 3B       STA    [,--Y]
6F91: 18 00       ADCA   #$00
6F93: 00          FCB    $00
6F94: 00          FCB    $00
6F95: 00          FCB    $00
6F96: 0C 0D       PUSHS  DP,B,CC
6F98: 0E 0F       PULLS  CC,D,DP
6F9A: 1C 1D       SUBA   #$1D
6F9C: 1E 1F 2C 2D SUBA   [$2C2D]
6FA0: 2E 2F 3C 3D EORA   [$3C3D]
6FA4: 3E 3F       EXG    PC,Y
6FA6: 18 00       ADCA   #$00
6FA8: 00          FCB    $00
6FA9: 00          FCB    $00
6FAA: 00          FCB    $00
6FAB: 40 41 42    LDD    #$4142
6FAE: 43 50       LDX    ,U+
6FB0: 51 52       CMPU   ,-U
6FB2: 53 60       CMPS   ,S+
6FB4: 61 62       BHI    $7018
6FB6: 63 70       BNE    $7028
6FB8: 71 72       BLS    $702C
6FBA: 73 18       BEQ    $6FD4
6FBC: 00          FCB    $00
6FBD: 00          FCB    $00
6FBE: 00          FCB    $00
6FBF: 00          FCB    $00
6FC0: 44 45 46    LDY    #$4546
6FC3: 47 54 55    LDU    #$55,U
6FC6: 56 57 64    SUBD   #$5764
6FC9: 65 66       BPL    $7031
6FCB: 67 74       BGT    $7041
6FCD: 75 76       BMI    $7045
6FCF: 77 18       BLE    $6FE9
6FD1: 00          FCB    $00
6FD2: 00          FCB    $00
6FD3: 00          FCB    $00
6FD4: 00          FCB    $00
6FD5: 48 49 4A    LDS    #$494A
6FD8: 4B 58       CMPD   [,U+]
6FDA: 59 5A       STX    [,-U]
6FDC: 5B 68       STU    [,S+]
6FDE: 69 6A 6B    LBHI   $DA4C
6FE1: 78 79 7A    LBRN   $E95E
6FE4: 7B 18 00    LBEQ   $87E7
6FE7: 00          FCB    $00
6FE8: 00          FCB    $00
6FE9: 00          FCB    $00
6FEA: 4C 4D 4E    CMPX   #$4D4E
6FED: 4F 5C 5D    CMPY   [#$5D,U]
6FF0: 5E          FCB    $5E
6FF1: 5F          FCB    $5F
6FF2: 6C 6D 6E    LBVC   $DD63
6FF5: 6F 7C 7D    LBGT   $EC75
6FF8: 7E 7F 18    LBLT   $EF13
6FFB: 00          FCB    $00
6FFC: 00          FCB    $00
6FFD: 00          FCB    $00
6FFE: 00          FCB    $00
6FFF: 04          FCB    $04
7000: 04          FCB    $04
7001: 04          FCB    $04
7002: 04          FCB    $04
7003: 14 14       ADDA   #$14
7005: 14 14       ADDA   #$14
7007: 24 24       ANDA   #$24
7009: 24 24       ANDA   #$24
700B: 07          FCB    $07
700C: 17 27 37 18 ADDB   $3718
7010: 00          FCB    $00
7011: 00          FCB    $00
7012: 00          FCB    $00
7013: 00          FCB    $00
7014: 80          CLRA
7015: 81          CLRB
7016: 82 83       CLR    ?,?
7018: 90          TSTA
7019: 91          TSTB
701A: 92 93       TST    ?,?
701C: A0          ROLA
701D: A1          ROLB
701E: A2 A3       ROL    ?,X
7020: B0          ABX
7021: B1          DAA
7022: B2          SEX
7023: B3          MUL
7024: 18 00       ADCA   #$00
7026: 00          FCB    $00
7027: 00          FCB    $00
7028: 00          FCB    $00
7029: 84          COMB
702A: 85 86       COM    ?,?
702C: 87          NEGB
702D: 94          LSRB
702E: 95 96       LSR    ?,?
7030: 97          RORB
7031: A4 A5       RORW   ?,X
7033: A6 A7       ASLW   D,X
7035: B4          LMUL
7036: B5          DIV    X,B
7037: B6          BMOVE  Y,X,U
7038: B7          MOVE   Y,X,U
7039: 18 00       ADCA   #$00
703B: 00          FCB    $00
703C: 00          FCB    $00
703D: 00          FCB    $00
703E: 88 89       NEG    [B,?]
7040: 8A          INCB
7041: 8B 98       INC    [A,?]
7043: 99          ASRA
7044: 9A          ASRB
7045: 9B A8       ASR    [A,X]
7047: A9 AA       JSR    [?,X]
7049: AB B8 B9    LBSR   $2905
704C: BA BB       RORDI  #$BB
704E: 18 00       ADCA   #$00
7050: 00          FCB    $00
7051: 00          FCB    $00
7052: 00          FCB    $00
7053: 8C          DECA
7054: 8D          DECB
7055: 8E 8F       DEC    [D,?]
7057: 9C          ASLA
7058: 9D          ASLB
7059: 9E 9F       ASL    [D,?]
705B: AC AD       DBJNZ  $700A
705D: AE          NOP
705E: AF          FCB    $AF
705F: BC BD       ASRDI  #$BD
7061: BE BF       ASLDI  #$BF
7063: 18 00       ADCA   #$00
7065: 00          FCB    $00
7066: 00          FCB    $00
7067: 00          FCB    $00
7068: C0 C1       ROLDI  #$C1
706A: C2          CLRD
706B: C3 D0       CLRW   A,U
706D: D1          FCB    $D1
706E: D2          FCB    $D2
706F: D3          FCB    $D3
7070: E0          FCB    $E0
7071: E1          FCB    $E1
7072: E2          FCB    $E2
7073: E3          FCB    $E3
7074: F0          FCB    $F0
7075: F1          FCB    $F1
7076: F2          FCB    $F2
7077: F3          FCB    $F3
7078: 18 00       ADCA   #$00
707A: 00          FCB    $00
707B: 00          FCB    $00
707C: 00          FCB    $00
707D: C4          NEGD
707E: C5 C6       NEGW   ?,?
7080: C7 D4 D5    INCW   <$D5
7083: D6          FCB    $D6
7084: D7          FCB    $D7
7085: E4          FCB    $E4
7086: E5          FCB    $E5
7087: E6          FCB    $E6
7088: E7          FCB    $E7
7089: F4          FCB    $F4
708A: F5          FCB    $F5
708B: F6          FCB    $F6
708C: F7          FCB    $F7
708D: 18 00       ADCA   #$00
708F: 00          FCB    $00
7090: 00          FCB    $00
7091: 00          FCB    $00
7092: C8          DECD
7093: C9 CA       DECW   [?,?]
7095: CB D8       TSTW   [A,U]
7097: D9          FCB    $D9
7098: DA          FCB    $DA
7099: DB          FCB    $DB
709A: E8          FCB    $E8
709B: E9          FCB    $E9
709C: EA          FCB    $EA
709D: EB          FCB    $EB
709E: F8          FCB    $F8
709F: F9          FCB    $F9
70A0: FA          FCB    $FA
70A1: FB          FCB    $FB
70A2: 18 00       ADCA   #$00
70A4: 00          FCB    $00
70A5: 00          FCB    $00
70A6: 00          FCB    $00
70A7: CC          ABSA
70A8: CD          ABSB
70A9: CE          ABSD
70AA: CF          BSET   A,X,U
70AB: DC          FCB    $DC
70AC: DD          FCB    $DD
70AD: DE          FCB    $DE
70AE: DF          FCB    $DF
70AF: EC          FCB    $EC
70B0: ED          FCB    $ED
70B1: EE          FCB    $EE
70B2: EF          FCB    $EF
70B3: FC          FCB    $FC
70B4: FD          FCB    $FD
70B5: FE          FCB    $FE
70B6: FF          FCB    $FF
70B7: 19 00       ADCB   #$00
70B9: 00          FCB    $00
70BA: 00          FCB    $00
70BB: 00          FCB    $00
70BC: 00          FCB    $00
70BD: 01          FCB    $01
70BE: 02          FCB    $02
70BF: 03          FCB    $03
70C0: 10 11       LDA    #$11
70C2: 12 13       LDA    ,--?
70C4: 20 21       SBCA   #$21
70C6: 22 23       SBCA   ,--X
70C8: 30 31       ORA    #$31
70CA: 32 33       ORA    ,--Y
70CC: 19 05       ADCB   #$05
70CE: 00          FCB    $00
70CF: 15 15       ADDB   #$15
70D1: 04          FCB    $04
70D2: 05          FCB    $05
70D3: 06          FCB    $06
70D4: 07          FCB    $07
70D5: 14 15       ADDA   #$15
70D7: 16 17 24 25 ADDA   $2425
70DB: 26 27 34 35 ANDA   $3435
70DF: 36 37 19 05 CMPA   $1905
70E3: 01          FCB    $01
70E4: 01          FCB    $01
70E5: 01          FCB    $01
70E6: 08 09       LEAX   [,?++]
70E8: 0A 0B       LEAU   [,--?]
70EA: 18 19       ADCA   #$19
70EC: 1A 1B       ADCA   [,--?]
70EE: 28 29       BITA   #$29
70F0: 2A 2B       BITA   [,--X]
70F2: 38 39       SETLN  #$39
70F4: 3A 3B       STA    [,--Y]
70F6: 19 00       ADCB   #$00
70F8: 00          FCB    $00
70F9: 00          FCB    $00
70FA: 00          FCB    $00
70FB: 0C 0D       PUSHS  DP,B,CC
70FD: 0E 0F       PULLS  CC,D,DP
70FF: 1C 1D       SUBA   #$1D
7101: 1E 1F 2C 2D SUBA   [$2C2D]
7105: 2E 2F 3C 3D EORA   [$3C3D]
7109: 3E 3F       EXG    PC,Y
710B: 19 00       ADCB   #$00
710D: 00          FCB    $00
710E: 00          FCB    $00
710F: 00          FCB    $00
7110: 07          FCB    $07
7111: 07          FCB    $07
7112: 07          FCB    $07
7113: 07          FCB    $07
7114: 07          FCB    $07
7115: 07          FCB    $07
7116: 07          FCB    $07
7117: 07          FCB    $07
7118: 07          FCB    $07
7119: 07          FCB    $07
711A: 07          FCB    $07
711B: 07          FCB    $07
711C: 07          FCB    $07
711D: 07          FCB    $07
711E: 07          FCB    $07
711F: 07          FCB    $07
7120: 19 55       ADCB   #$55
7122: 55 55 55 40 ADDD   #$5540,U
7126: 41 42       LDD    ,-?
7128: 43 50       LDX    ,U+
712A: 51 52       CMPU   ,-U
712C: 53 60       CMPS   ,S+
712E: 61 62       BHI    $7192
7130: 63 70       BNE    $71A2
7132: 71 72       BLS    $71A6
7134: 73 19       BEQ    $714F
7136: 55 15 15 05 ADDD   #$1505,?
713A: 44 45 46    LDY    #$4546
713D: 47 54 55    LDU    #$55,U
7140: 56 57 64    SUBD   #$5764
7143: 65 66       BPL    $71AB
7145: 67 74       BGT    $71BB
7147: 75 76       BMI    $71BF
7149: 77 19       BLE    $7164
714B: 55 55 55 55 ADDD   #$5555,U
714F: 48 49 4A    LDS    #$494A
7152: 4B 58       CMPD   [,U+]
7154: 59 5A       STX    [,-U]
7156: 5B 68       STU    [,S+]
7158: 69 6A 6B    LBHI   $DBC6
715B: 78 79 7A    LBRN   $EAD8
715E: 7B 19 55    LBEQ   $8AB6
7161: 55 55 55 4C ADDD   #$554C,U
7165: 4D 4E       CMPX   [,?]
7167: 4F 5C 5D    CMPY   [#$5D,U]
716A: 5E          FCB    $5E
716B: 5F          FCB    $5F
716C: 6C 6D 6E    LBVC   $DEDD
716F: 6F 7C 7D    LBGT   $EDEF
7172: 7E 7F 1A    LBLT   $F08F
7175: 00          FCB    $00
7176: 00          FCB    $00
7177: 00          FCB    $00
7178: 00          FCB    $00
7179: 02          FCB    $02
717A: 02          FCB    $02
717B: 02          FCB    $02
717C: 02          FCB    $02
717D: 02          FCB    $02
717E: 02          FCB    $02
717F: 02          FCB    $02
7180: 02          FCB    $02
7181: 02          FCB    $02
7182: 02          FCB    $02
7183: 02          FCB    $02
7184: 02          FCB    $02
7185: 02          FCB    $02
7186: 02          FCB    $02
7187: 02          FCB    $02
7188: 02          FCB    $02
7189: 1A 00       ADCA   ,?+
718B: 00          FCB    $00
718C: 00          FCB    $00
718D: 00          FCB    $00
718E: 02          FCB    $02
718F: 02          FCB    $02
7190: 02          FCB    $02
7191: 00          FCB    $00
7192: 02          FCB    $02
7193: 02          FCB    $02
7194: 02          FCB    $02
7195: 10 02       LDA    #$02
7197: 02          FCB    $02
7198: 02          FCB    $02
7199: 20 02       SBCA   #$02
719B: 02          FCB    $02
719C: 02          FCB    $02
719D: 30 1A       ORA    #$1A
719F: 00          FCB    $00
71A0: 00          FCB    $00
71A1: 00          FCB    $00
71A2: 00          FCB    $00
71A3: 02          FCB    $02
71A4: 02          FCB    $02
71A5: 02          FCB    $02
71A6: 03          FCB    $03
71A7: 02          FCB    $02
71A8: 02          FCB    $02
71A9: 12 13       LDA    ,--?
71AB: 02          FCB    $02
71AC: 02          FCB    $02
71AD: 22 23       SBCA   ,--X
71AF: 02          FCB    $02
71B0: 31 32       ORB    #$32
71B2: 33 1A       ORB    [,-?]
71B4: 00          FCB    $00
71B5: 00          FCB    $00
71B6: 00          FCB    $00
71B7: 00          FCB    $00
71B8: 02          FCB    $02
71B9: 04          FCB    $04
71BA: 05          FCB    $05
71BB: 06          FCB    $06
71BC: 01          FCB    $01
71BD: 14 15       ADDA   #$15
71BF: 16 11       ADDA   ,?++
71C1: 24 25       ANDA   #$25
71C3: 26 21       ANDA   ,X++
71C5: 34 35       CMPA   #$35
71C7: 36 1A       CMPA   [,-?]
71C9: 00          FCB    $00
71CA: 00          FCB    $00
71CB: 00          FCB    $00
71CC: 00          FCB    $00
71CD: 07          FCB    $07
71CE: 08 09       LEAX   [,?++]
71D0: 0A 17 18 19 LEAU   $1819
71D4: 1A 27 28 29 ADCA   $2829
71D8: 2A 37 38 39 BITA   $3839
71DC: 3A 1A       STA    [,-?]
71DE: 00          FCB    $00
71DF: 00          FCB    $00
71E0: 00          FCB    $00
71E1: 00          FCB    $00
71E2: 02          FCB    $02
71E3: 02          FCB    $02
71E4: 02          FCB    $02
71E5: 02          FCB    $02
71E6: 02          FCB    $02
71E7: 02          FCB    $02
71E8: 02          FCB    $02
71E9: 02          FCB    $02
71EA: 02          FCB    $02
71EB: 02          FCB    $02
71EC: 02          FCB    $02
71ED: 02          FCB    $02
71EE: 02          FCB    $02
71EF: 0B 02       LEAS   ,-?
71F1: 02          FCB    $02
71F2: 1A 00       ADCA   ,?+
71F4: 00          FCB    $00
71F5: 00          FCB    $00
71F6: 00          FCB    $00
71F7: 0C 0D       PUSHS  DP,B,CC
71F9: 0E 0F       PULLS  CC,D,DP
71FB: 1C 1D       SUBA   #$1D
71FD: 1E 1F 2C 2D SUBA   [$2C2D]
7201: 2E 2F 3C 3D EORA   [$3C3D]
7205: 3E 3F       EXG    PC,Y
7207: 1A 00       ADCA   ,?+
7209: 00          FCB    $00
720A: 00          FCB    $00
720B: 00          FCB    $00
720C: 40 41 42    LDD    #$4142
720F: 43 50       LDX    ,U+
7211: 51 52       CMPU   ,-U
7213: 53 60       CMPS   ,S+
7215: 61 62       BHI    $7279
7217: 63 70       BNE    $7289
7219: 71 72       BLS    $728D
721B: 73 1A       BEQ    $7237
721D: 00          FCB    $00
721E: 00          FCB    $00
721F: 00          FCB    $00
7220: 00          FCB    $00
7221: 44 45 46    LDY    #$4546
7224: 47 54 55    LDU    #$55,U
7227: 56 57 64    SUBD   #$5764
722A: 65 66       BPL    $7292
722C: 67 74       BGT    $72A2
722E: 75 76       BMI    $72A6
7230: 77 1A       BLE    $724C
7232: 00          FCB    $00
7233: 00          FCB    $00
7234: 00          FCB    $00
7235: 00          FCB    $00
7236: 02          FCB    $02
7237: 48 49 4A    LDS    #$494A
723A: 02          FCB    $02
723B: 58 59       STD    [,U++]
723D: 5A 0F 68 69 STY    [$6869]
7241: 6A 1F 78    LBCC   $91BC
7244: 79 7A 1A    LBLS   $EC61
7247: 00          FCB    $00
7248: 00          FCB    $00
7249: 00          FCB    $00
724A: 00          FCB    $00
724B: 02          FCB    $02
724C: 4B 4C 4D    CMPD   [#$4D,?]
724F: 1B 5B       ADCB   [,--U]
7251: 5C 5D 2B 6B STS    [#$2B6B,U]
7255: 6C 6D 3B    LBVC   $DF93
7258: 7B 7C 7D    LBEQ   $EED8
725B: 1A 00       ADCA   ,?+
725D: 00          FCB    $00
725E: 00          FCB    $00
725F: 00          FCB    $00
7260: 80          CLRA
7261: 81          CLRB
7262: 82 83       CLR    ?,?
7264: 90          TSTA
7265: 91          TSTB
7266: 92 93       TST    ?,?
7268: A0          ROLA
7269: A1          ROLB
726A: A2 A3       ROL    ?,X
726C: B0          ABX
726D: B1          DAA
726E: B2          SEX
726F: B3          MUL
7270: 1A 00       ADCA   ,?+
7272: 00          FCB    $00
7273: 00          FCB    $00
7274: 00          FCB    $00
7275: 02          FCB    $02
7276: 02          FCB    $02
7277: 02          FCB    $02
7278: 02          FCB    $02
7279: 4E 02 02    CMPY   #$0202
727C: 02          FCB    $02
727D: 5E          FCB    $5E
727E: 02          FCB    $02
727F: 02          FCB    $02
7280: 02          FCB    $02
7281: 6E 02 02    LBGE   $7486
7284: 02          FCB    $02
7285: 1A 00       ADCA   ,?+
7287: 00          FCB    $00
7288: 00          FCB    $00
7289: 00          FCB    $00
728A: 4F 02       CMPY   ,-?
728C: 02          FCB    $02
728D: 02          FCB    $02
728E: 5F          FCB    $5F
728F: 94          LSRB
7290: 02          FCB    $02
7291: 96          RORA
7292: 6F A4 A5    LBGT   $173A
7295: A6 7F B4 B5 ASLW   [$B4B5]
7299: B6          BMOVE  Y,X,U
729A: 1A 00       ADCA   ,?+
729C: 00          FCB    $00
729D: 00          FCB    $00
729E: 00          FCB    $00
729F: 87          NEGB
72A0: 88 85       NEG    ?,?
72A2: 89          INCA
72A3: 97          RORB
72A4: 98 95       ROR    ?,?
72A6: 99          ASRA
72A7: A7 A8       ROLW   [A,X]
72A9: 02          FCB    $02
72AA: A9 B7       JSR    D,Y
72AC: B8 02       LSRDI  #$02
72AE: B9 1A       LSRWA  [,-?]
72B0: 00          FCB    $00
72B1: 00          FCB    $00
72B2: 00          FCB    $00
72B3: 00          FCB    $00
72B4: 8A          INCB
72B5: 8B 8C 02    INC    [<$02]
72B8: 9A          ASRB
72B9: 9B 9C 9D    ASR    [<$9D]
72BC: AA AB       BSR    $7269
72BE: AC AD       DBJNZ  $726D
72C0: BA BB       RORDI  #$BB
72C2: BC BD       ASRDI  #$BD
72C4: 1A 00       ADCA   ,?+
72C6: 00          FCB    $00
72C7: 00          FCB    $00
72C8: 00          FCB    $00
72C9: C0 C1       ROLDI  #$C1
72CB: C2          CLRD
72CC: C3 D0       CLRW   A,U
72CE: D1          FCB    $D1
72CF: D2          FCB    $D2
72D0: D3          FCB    $D3
72D1: E0          FCB    $E0
72D2: E1          FCB    $E1
72D3: E2          FCB    $E2
72D4: E3          FCB    $E3
72D5: F0          FCB    $F0
72D6: F1          FCB    $F1
72D7: F2          FCB    $F2
72D8: F3          FCB    $F3
72D9: 1A 00       ADCA   ,?+
72DB: 00          FCB    $00
72DC: 00          FCB    $00
72DD: 00          FCB    $00
72DE: C4          NEGD
72DF: C5 C6       NEGW   ?,?
72E1: C7 D4 D5    INCW   <$D5
72E4: D6          FCB    $D6
72E5: D7          FCB    $D7
72E6: E4          FCB    $E4
72E7: E5          FCB    $E5
72E8: E6          FCB    $E6
72E9: E7          FCB    $E7
72EA: F4          FCB    $F4
72EB: F5          FCB    $F5
72EC: F6          FCB    $F6
72ED: F7          FCB    $F7
72EE: 1A 00       ADCA   ,?+
72F0: 00          FCB    $00
72F1: 00          FCB    $00
72F2: 00          FCB    $00
72F3: 02          FCB    $02
72F4: 02          FCB    $02
72F5: 02          FCB    $02
72F6: 02          FCB    $02
72F7: 02          FCB    $02
72F8: 02          FCB    $02
72F9: 02          FCB    $02
72FA: 02          FCB    $02
72FB: 02          FCB    $02
72FC: 8F          RTS
72FD: AE          NOP
72FE: AF          FCB    $AF
72FF: 9E 9F       ASL    [D,?]
7301: BE BF       ASLDI  #$BF
7303: 1A 00       ADCA   ,?+
7305: 00          FCB    $00
7306: 00          FCB    $00
7307: 00          FCB    $00
7308: C8          DECD
7309: C9 CA       DECW   [?,?]
730B: CB D8       TSTW   [A,U]
730D: D9          FCB    $D9
730E: DA          FCB    $DA
730F: DB          FCB    $DB
7310: E8          FCB    $E8
7311: E9          FCB    $E9
7312: EA          FCB    $EA
7313: EB          FCB    $EB
7314: F8          FCB    $F8
7315: F9          FCB    $F9
7316: FA          FCB    $FA
7317: FB          FCB    $FB
7318: 1A 00       ADCA   ,?+
731A: 00          FCB    $00
731B: 00          FCB    $00
731C: 00          FCB    $00
731D: CC          ABSA
731E: CD          ABSB
731F: CE          ABSD
7320: CF          BSET   A,X,U
7321: DC          FCB    $DC
7322: DD          FCB    $DD
7323: DE          FCB    $DE
7324: DF          FCB    $DF
7325: EC          FCB    $EC
7326: ED          FCB    $ED
7327: EE          FCB    $EE
7328: EF          FCB    $EF
7329: FC          FCB    $FC
732A: FD          FCB    $FD
732B: FE          FCB    $FE
732C: FF          FCB    $FF
732D: 1B 00       ADCB   ,?+
732F: 00          FCB    $00
7330: 00          FCB    $00
7331: 00          FCB    $00
7332: 00          FCB    $00
7333: 01          FCB    $01
7334: 02          FCB    $02
7335: 03          FCB    $03
7336: 10 11       LDA    #$11
7338: 12 13       LDA    ,--?
733A: 20 21       SBCA   #$21
733C: 22 23       SBCA   ,--X
733E: 30 31       ORA    #$31
7340: 32 33       ORA    ,--Y
7342: 1B 00       ADCB   ,?+
7344: 00          FCB    $00
7345: 00          FCB    $00
7346: 00          FCB    $00
7347: 04          FCB    $04
7348: 05          FCB    $05
7349: 06          FCB    $06
734A: 07          FCB    $07
734B: 14 15       ADDA   #$15
734D: 16 17 24 25 ADDA   $2425
7351: 26 27 34 35 ANDA   $3435
7355: 36 37 1B 00 CMPA   $1B00
7359: 00          FCB    $00
735A: 00          FCB    $00
735B: 00          FCB    $00
735C: 08 09       LEAX   [,?++]
735E: 0A 0B       LEAU   [,--?]
7360: 18 19       ADCA   #$19
7362: 1A 1B       ADCA   [,--?]
7364: 28 29       BITA   #$29
7366: 2A 2B       BITA   [,--X]
7368: 38 39       SETLN  #$39
736A: 3A 3B       STA    [,--Y]
736C: 1B 05 05 00 ADCB   #$0500,?
7370: 00          FCB    $00
7371: 0C 0D       PUSHS  DP,B,CC
7373: 0E 0F       PULLS  CC,D,DP
7375: 1C 1D       SUBA   #$1D
7377: 1E 1F 2C 2D SUBA   [$2C2D]
737B: 2E 2F 3C 3D EORA   [$3C3D]
737F: 3E 3F       EXG    PC,Y
7381: 1B 00       ADCB   ,?+
7383: 00          FCB    $00
7384: 00          FCB    $00
7385: 00          FCB    $00
7386: 07          FCB    $07
7387: 07          FCB    $07
7388: 07          FCB    $07
7389: 07          FCB    $07
738A: 07          FCB    $07
738B: 07          FCB    $07
738C: 07          FCB    $07
738D: 07          FCB    $07
738E: 07          FCB    $07
738F: 07          FCB    $07
7390: 07          FCB    $07
7391: 07          FCB    $07
7392: 40 50 07    LDD    #$5007
7395: 07          FCB    $07
7396: 1B 00       ADCB   ,?+
7398: 00          FCB    $00
7399: 00          FCB    $00
739A: 00          FCB    $00
739B: 41 42       LDD    ,-?
739D: 43 07 51 52 LDX    $5152
73A1: 53 07 61 62 CMPS   $6162
73A5: 63 07       BNE    $73AE
73A7: 71 72       BLS    $741B
73A9: 73 07       BEQ    $73B2
73AB: 1B 15 55 54 ADCB   #$5554,?
73AF: 55 44 45    ADDD   #$45,?
73B2: 46 47 54    LDU    #$4754
73B5: 55 56       ADDD   ,U
73B7: 57 64 65    SUBD   #$65,S
73BA: 66 67       BGE    $7423
73BC: 74 75       BVS    $7433
73BE: 76 77       BLT    $7437
73C0: 1B 00       ADCB   ,?+
73C2: 00          FCB    $00
73C3: 00          FCB    $00
73C4: 00          FCB    $00
73C5: 07          FCB    $07
73C6: 07          FCB    $07
73C7: 07          FCB    $07
73C8: 07          FCB    $07
73C9: 58 07 07 07 STD    $0707
73CD: 68 60 07    LBRA   $D3D7
73D0: 07          FCB    $07
73D1: 78 70 07    LBRN   $E3DB
73D4: 07          FCB    $07
73D5: 1B 00       ADCB   ,?+
73D7: 00          FCB    $00
73D8: 00          FCB    $00
73D9: 00          FCB    $00
73DA: 07          FCB    $07
73DB: 07          FCB    $07
73DC: 49 4A       LDS    [,-?]
73DE: 07          FCB    $07
73DF: 07          FCB    $07
73E0: 59 5A       STX    [,-U]
73E2: 07          FCB    $07
73E3: 07          FCB    $07
73E4: 69 6A 07    LBHI   $DDEE
73E7: 07          FCB    $07
73E8: 07          FCB    $07
73E9: 07          FCB    $07
73EA: 1B 00       ADCB   ,?+
73EC: 0A 00       LEAU   ,?+
73EE: 00          FCB    $00
73EF: 4C 4D 4E    CMPX   #$4D4E
73F2: 4F 5C 5D    CMPY   [#$5D,U]
73F5: 5E          FCB    $5E
73F6: 5F          FCB    $5F
73F7: 6C 6D 6E    LBVC   $E168
73FA: 6F 7C 7D    LBGT   $F07A
73FD: 7E 7F 1B    LBLT   $F31B
7400: 50 50 05    CMPU   #$5005
7403: 05          FCB    $05
7404: 4B 81       CMPD   B,?
7406: 82 83       CLR    ?,?
7408: 5B 58       STU    [,U+]
740A: 92 93       TST    ?,?
740C: 6B 68 A2    LBNE   $DCB1
740F: A3 7B       LSRW   [,--PC]
7411: 78 48 B3    LBRN   $BCC7
7414: 1B 00       ADCB   ,?+
7416: 00          FCB    $00
7417: 00          FCB    $00
7418: 00          FCB    $00
7419: 80          CLRA
741A: 48 48 91    LDS    #$4891
741D: 90          TSTA
741E: 48 48 A1    LDS    #$48A1
7421: A0          ROLA
7422: 48 48 B1    LDS    #$48B1
7425: B0          ABX
7426: 48 48 B2    LDS    #$48B2
7429: 17 00       ADDB   ,?+
742B: 00          FCB    $00
742C: 00          FCB    $00
742D: 00          FCB    $00
742E: 84          COMB
742F: 85 86       COM    ?,?
7431: 87          NEGB
7432: 94          LSRB
7433: 85 86       COM    ?,?
7435: 87          NEGB
7436: A4 85       RORW   ?,?
7438: E8          FCB    $E8
7439: 87          NEGB
743A: B4          LMUL
743B: 85 86       COM    ?,?
743D: 87          NEGB
743E: 1B 00       ADCB   ,?+
7440: 00          FCB    $00
7441: 00          FCB    $00
7442: 00          FCB    $00
7443: 88 89       NEG    [B,?]
7445: 8A          INCB
7446: 8B 98       INC    [A,?]
7448: 99          ASRA
7449: 9A          ASRB
744A: 9B A8       ASR    [A,X]
744C: A9 AA       JSR    [?,X]
744E: AB B8 B9    LBSR   $2D0A
7451: BA BB       RORDI  #$BB
7453: 1B 00       ADCB   ,?+
7455: 00          FCB    $00
7456: 00          FCB    $00
7457: 00          FCB    $00
7458: 83          COMA
7459: 8C          DECA
745A: 8D          DECB
745B: 8E 83       DEC    ?,?
745D: 9C          ASLA
745E: 9D          ASLB
745F: 9E 83       ASL    ?,?
7461: AC AD       DBJNZ  $7410
7463: AE          NOP
7464: 83          COMA
7465: BC BD       ASRDI  #$BD
7467: BE 1B       ASLDI  #$1B
7469: 00          FCB    $00
746A: 00          FCB    $00
746B: 00          FCB    $00
746C: 00          FCB    $00
746D: C0 C1       ROLDI  #$C1
746F: C2          CLRD
7470: C3 D0       CLRW   A,U
7472: D1          FCB    $D1
7473: D2          FCB    $D2
7474: D3          FCB    $D3
7475: E0          FCB    $E0
7476: E1          FCB    $E1
7477: E2          FCB    $E2
7478: E3          FCB    $E3
7479: F0          FCB    $F0
747A: F1          FCB    $F1
747B: F2          FCB    $F2
747C: F3          FCB    $F3
747D: 1B 00       ADCB   ,?+
747F: 00          FCB    $00
7480: 00          FCB    $00
7481: 00          FCB    $00
7482: C4          NEGD
7483: C4          NEGD
7484: C6          INCD
7485: C6          INCD
7486: D4          FCB    $D4
7487: D4          FCB    $D4
7488: C6          INCD
7489: C6          INCD
748A: E4          FCB    $E4
748B: E4          FCB    $E4
748C: C6          INCD
748D: C6          INCD
748E: F4          FCB    $F4
748F: F4          FCB    $F4
7490: C6          INCD
7491: C6          INCD
7492: 1B 00       ADCB   ,?+
7494: 00          FCB    $00
7495: 00          FCB    $00
7496: 00          FCB    $00
7497: C8          DECD
7498: C9 C6       DECW   ?,?
749A: CB D8       TSTW   [A,U]
749C: D9          FCB    $D9
749D: C6          INCD
749E: DB          FCB    $DB
749F: E8          FCB    $E8
74A0: E9          FCB    $E9
74A1: EA          FCB    $EA
74A2: EB          FCB    $EB
74A3: F8          FCB    $F8
74A4: F9          FCB    $F9
74A5: FA          FCB    $FA
74A6: FB          FCB    $FB
74A7: 1B 00       ADCB   ,?+
74A9: 00          FCB    $00
74AA: 00          FCB    $00
74AB: 00          FCB    $00
74AC: CC          ABSA
74AD: CD          ABSB
74AE: 07          FCB    $07
74AF: 07          FCB    $07
74B0: DC          FCB    $DC
74B1: DD          FCB    $DD
74B2: 07          FCB    $07
74B3: 07          FCB    $07
74B4: EC          FCB    $EC
74B5: ED          FCB    $ED
74B6: 07          FCB    $07
74B7: 79 FC FD    LBLS   $71B7
74BA: 07          FCB    $07
74BB: 7A 1B 00    LBCS   $8FBE
74BE: 0A 00       LEAU   ,?+
74C0: 00          FCB    $00
74C1: C6          INCD
74C2: CF          BSET   A,X,U
74C3: 07          FCB    $07
74C4: AF          FCB    $AF
74C5: C6          INCD
74C6: DF          FCB    $DF
74C7: 07          FCB    $07
74C8: BF C6       ASLWA  ?,?
74CA: E1          FCB    $E1
74CB: 07          FCB    $07
74CC: 07          FCB    $07
74CD: FE          FCB    $FE
74CE: FF          FCB    $FF
74CF: 07          FCB    $07
74D0: 07          FCB    $07
74D1: 1B 0A       ADCB   [,-?]
74D3: 0A 0A       LEAU   [,-?]
74D5: 0A 8F       LEAU   [D,?]
74D7: C7 07 07 D6 INCW   $07D6
74DB: D7          FCB    $D7
74DC: 07          FCB    $07
74DD: 07          FCB    $07
74DE: E6          FCB    $E6
74DF: E7          FCB    $E7
74E0: 07          FCB    $07
74E1: 07          FCB    $07
74E2: F6          FCB    $F6
74E3: F7          FCB    $F7
74E4: 07          FCB    $07
74E5: 07          FCB    $07
74E6: 1C 00       SUBA   #$00
74E8: 00          FCB    $00
74E9: 00          FCB    $00
74EA: 00          FCB    $00
74EB: 00          FCB    $00
74EC: 01          FCB    $01
74ED: 02          FCB    $02
74EE: 03          FCB    $03
74EF: 10 11       LDA    #$11
74F1: 12 13       LDA    ,--?
74F3: 20 21       SBCA   #$21
74F5: 22 23       SBCA   ,--X
74F7: 30 31       ORA    #$31
74F9: 32 33       ORA    ,--Y
74FB: 1C 80       SUBA   #$80
74FD: AA AA       BSR    $74A9
74FF: AA 04       BSR    $7505
7501: 05          FCB    $05
7502: 06          FCB    $06
7503: 07          FCB    $07
7504: 14 15       ADDA   #$15
7506: 16 17 24 25 ADDA   $2425
750A: 26 27 34 35 ANDA   $3435
750E: 36 37 1C AA CMPA   $1CAA
7512: AA AA       BSR    $74BE
7514: AA 08       BSR    $751E
7516: 09 0A       LEAY   [,-?]
7518: 0B 18       LEAS   [,?+]
751A: 19 1A       ADCB   #$1A
751C: 1B 28       ADCB   [,X+]
751E: 29 2A       BITB   #$2A
7520: 2B 38       BITB   [,Y+]
7522: 39 3A       SETLN  [,-Y]
7524: 3B 1C 00    STB    [#$00,?]
7527: 00          FCB    $00
7528: 00          FCB    $00
7529: 00          FCB    $00
752A: 0C 0D       PUSHS  DP,B,CC
752C: 0E 0F       PULLS  CC,D,DP
752E: 1C 1D       SUBA   #$1D
7530: 1E 1F 2C 2D SUBA   [$2C2D]
7534: 2E 2F 3C 3D EORA   [$3C3D]
7538: 3E 3F       EXG    PC,Y
753A: 1C 00       SUBA   #$00
753C: A0          ROLA
753D: A0          ROLA
753E: A0          ROLA
753F: 40 41 42    LDD    #$4142
7542: 43 50       LDX    ,U+
7544: 51 52       CMPU   ,-U
7546: 53 60       CMPS   ,S+
7548: 61 62       BHI    $75AC
754A: 63 70       BNE    $75BC
754C: 71 72       BLS    $75C0
754E: 73 1C       BEQ    $756C
7550: A1          ROLB
7551: A1          ROLB
7552: A0          ROLA
7553: A0          ROLA
7554: 44 45 46    LDY    #$4546
7557: 47 54 55    LDU    #$55,U
755A: 56 57 64    SUBD   #$5764
755D: 65 66       BPL    $75C5
755F: 67 74       BGT    $75D5
7561: 75 76       BMI    $75D9
7563: 77 1C       BLE    $7581
7565: 05          FCB    $05
7566: 05          FCB    $05
7567: 05          FCB    $05
7568: 05          FCB    $05
7569: 48 49 4A    LDS    #$494A
756C: 4B 58       CMPD   [,U+]
756E: 59 5A       STX    [,-U]
7570: 5B 68       STU    [,S+]
7572: 69 6A 6B    LBHI   $DFE0
7575: 78 79 7A    LBRN   $EEF2
7578: 7B 1C 05    LBEQ   $9180
757B: 05          FCB    $05
757C: 55 55 4C 4D ADDD   #$4C4D,U
7580: 4E 4F 5C    CMPY   #$4F5C
7583: 5D          FCB    $5D
7584: 5E          FCB    $5E
7585: 5F          FCB    $5F
7586: 6C 6D 6E    LBVC   $E2F7
7589: 6F 7C 7D    LBGT   $F209
758C: 7E 7F 1C    LBLT   $F4AB
758F: 55 55 05 05 ADDD   #$0505,U
7593: 80          CLRA
7594: 81          CLRB
7595: 82 83       CLR    ?,?
7597: 90          TSTA
7598: 91          TSTB
7599: 92 93       TST    ?,?
759B: A0          ROLA
759C: A1          ROLB
759D: A2 A3       ROL    ?,X
759F: B0          ABX
75A0: B1          DAA
75A1: B2          SEX
75A2: B3          MUL
75A3: 1C 55       SUBA   #$55
75A5: 55 54 55    ADDD   #$55,U
75A8: 84          COMB
75A9: 85 86       COM    ?,?
75AB: 87          NEGB
75AC: 94          LSRB
75AD: 95 96       LSR    ?,?
75AF: 97          RORB
75B0: A4 A5       RORW   ?,X
75B2: A6 A7       ASLW   D,X
75B4: B4          LMUL
75B5: B5          DIV    X,B
75B6: B6          BMOVE  Y,X,U
75B7: B7          MOVE   Y,X,U
75B8: 1C 50       SUBA   #$50
75BA: 55 55 55 88 ADDD   #$5588,U
75BE: 89          INCA
75BF: 8A          INCB
75C0: 8B 98       INC    [A,?]
75C2: 99          ASRA
75C3: 9A          ASRB
75C4: 9B A8       ASR    [A,X]
75C6: A9 AA       JSR    [?,X]
75C8: AB B8 B9    LBSR   $2E84
75CB: BA BB       RORDI  #$BB
75CD: 1C 55       SUBA   #$55
75CF: 55 55 55 8C ADDD   #$558C,U
75D3: 8D          DECB
75D4: 8E 3A       DEC    [,-Y]
75D6: 9C          ASLA
75D7: 9D          ASLB
75D8: 9E 3A       ASL    [,-Y]
75DA: AC AD       DBJNZ  $7589
75DC: 3A 3A       STA    [,-Y]
75DE: BC BD       ASRDI  #$BD
75E0: 3A 3A       STA    [,-Y]
75E2: 1C 00       SUBA   #$00
75E4: 00          FCB    $00
75E5: 00          FCB    $00
75E6: 00          FCB    $00
75E7: 8F          RTS
75E8: C0 C1       ROLDI  #$C1
75EA: 3A 9F       STA    [D,?]
75EC: D0          BSETW  D,X,U
75ED: D1          FCB    $D1
75EE: 3A AF       STA    [D,X]
75F0: E0          FCB    $E0
75F1: E1          FCB    $E1
75F2: 3A BF       STA    [D,Y]
75F4: F0          FCB    $F0
75F5: 3A 3A       STA    [,-Y]
75F7: 1C 00       SUBA   #$00
75F9: 00          FCB    $00
75FA: 00          FCB    $00
75FB: 00          FCB    $00
75FC: AE          NOP
75FD: 3A 3A       STA    [,-Y]
75FF: 3A 3A       STA    [,-Y]
7601: 3A 3A       STA    [,-Y]
7603: 3A 3A       STA    [,-Y]
7605: 3A 3A       STA    [,-Y]
7607: 3A 3A       STA    [,-Y]
7609: 3A 3A       STA    [,-Y]
760B: 3A 1C 00    STA    [#$00,?]
760E: 00          FCB    $00
760F: 00          FCB    $00
7610: 00          FCB    $00
7611: 07          FCB    $07
7612: 07          FCB    $07
7613: 07          FCB    $07
7614: 07          FCB    $07
7615: 07          FCB    $07
7616: 07          FCB    $07
7617: 07          FCB    $07
7618: C2          CLRD
7619: 07          FCB    $07
761A: 07          FCB    $07
761B: 07          FCB    $07
761C: D2          FCB    $D2
761D: 07          FCB    $07
761E: 07          FCB    $07
761F: 07          FCB    $07
7620: E2          FCB    $E2
7621: 1C 00       SUBA   #$00
7623: 00          FCB    $00
7624: 00          FCB    $00
7625: 00          FCB    $00
7626: 07          FCB    $07
7627: 07          FCB    $07
7628: 07          FCB    $07
7629: C3 07 07 07 CLRW   $0707
762D: D3          FCB    $D3
762E: 07          FCB    $07
762F: 07          FCB    $07
7630: BE E3       ASLDI  #$E3
7632: 07          FCB    $07
7633: F1          FCB    $F1
7634: F2          FCB    $F2
7635: F3          FCB    $F3
7636: 1C 00       SUBA   #$00
7638: 00          FCB    $00
7639: 00          FCB    $00
763A: 00          FCB    $00
763B: 07          FCB    $07
763C: C5 C6       NEGW   ?,?
763E: C7 07 D5 D6 INCW   $D5D6
7642: D7          FCB    $D7
7643: E4          FCB    $E4
7644: E5          FCB    $E5
7645: E6          FCB    $E6
7646: E7          FCB    $E7
7647: F4          FCB    $F4
7648: F5          FCB    $F5
7649: F6          FCB    $F6
764A: F7          FCB    $F7
764B: 1C 00       SUBA   #$00
764D: 00          FCB    $00
764E: 00          FCB    $00
764F: 00          FCB    $00
7650: C8          DECD
7651: C9 CA       DECW   [?,?]
7653: CB D8       TSTW   [A,U]
7655: D9          FCB    $D9
7656: DA          FCB    $DA
7657: DB          FCB    $DB
7658: E8          FCB    $E8
7659: E9          FCB    $E9
765A: EA          FCB    $EA
765B: EB          FCB    $EB
765C: 07          FCB    $07
765D: 07          FCB    $07
765E: FA          FCB    $FA
765F: FB          FCB    $FB
7660: 1C 00       SUBA   #$00
7662: 00          FCB    $00
7663: 00          FCB    $00
7664: 00          FCB    $00
7665: 07          FCB    $07
7666: 07          FCB    $07
7667: 07          FCB    $07
7668: 07          FCB    $07
7669: CC          ABSA
766A: CD          ABSB
766B: CE          ABSD
766C: CF          BSET   A,X,U
766D: DC          FCB    $DC
766E: DD          FCB    $DD
766F: DE          FCB    $DE
7670: DF          FCB    $DF
7671: EC          FCB    $EC
7672: ED          FCB    $ED
7673: EE          FCB    $EE
7674: EF          FCB    $EF
7675: 1D 00       SUBB   #$00
7677: 00          FCB    $00
7678: 00          FCB    $00
7679: 00          FCB    $00
767A: 00          FCB    $00
767B: 01          FCB    $01
767C: 02          FCB    $02
767D: 03          FCB    $03
767E: 10 11       LDA    #$11
7680: 12 13       LDA    ,--?
7682: 20 21       SBCA   #$21
7684: 22 23       SBCA   ,--X
7686: 30 31       ORA    #$31
7688: 32 33       ORA    ,--Y
768A: 1D 01       SUBB   #$01
768C: 15 15       ADDB   #$15
768E: 15 04       ADDB   #$04
7690: 05          FCB    $05
7691: 06          FCB    $06
7692: 07          FCB    $07
7693: 14 15       ADDA   #$15
7695: 16 17 24 25 ADDA   $2425
7699: 26 27 34 35 ANDA   $3435
769D: 36 37 1D 15 CMPA   $1D15
76A1: 15 55       ADDB   #$55
76A3: 55 08       ADDD   [,?+]
76A5: 09 0A       LEAY   [,-?]
76A7: 0B 18       LEAS   [,?+]
76A9: 19 1A       ADCB   #$1A
76AB: 1B 28       ADCB   [,X+]
76AD: 29 2A       BITB   #$2A
76AF: 2B 38       BITB   [,Y+]
76B1: 39 3A       SETLN  [,-Y]
76B3: 3B 1D 00 00 STB    [#$0000,?]
76B7: 00          FCB    $00
76B8: 54 2D 2D    ADDD   #$2D2D
76BB: 2D 2D       EORB   #$2D
76BD: 2D 2D       EORB   #$2D
76BF: 2D 2D       EORB   #$2D
76C1: 2C 2D       EORA   #$2D
76C3: 2D 2D       EORB   #$2D
76C5: 3C 3D       ANDCC  #$3D
76C7: 3E 3F       EXG    PC,Y
76C9: 1D 55       SUBB   #$55
76CB: 55 55 55 40 ADDD   #$5540,U
76CF: 41 42       LDD    ,-?
76D1: 43 50       LDX    ,U+
76D3: 51 52       CMPU   ,-U
76D5: 53 60       CMPS   ,S+
76D7: 61 62       BHI    $773B
76D9: 63 70       BNE    $774B
76DB: 71 72       BLS    $774F
76DD: 73 1D       BEQ    $76FC
76DF: 55 55 55 55 ADDD   #$5555,U
76E3: 44 45 46    LDY    #$4546
76E6: 47 54 55    LDU    #$55,U
76E9: 56 57 64    SUBD   #$5764
76EC: 65 66       BPL    $7754
76EE: 67 74       BGT    $7764
76F0: 75 76       BMI    $7768
76F2: 77 1D       BLE    $7711
76F4: 55 55 55 55 ADDD   #$5555,U
76F8: 48 49 4A    LDS    #$494A
76FB: 4B 58       CMPD   [,U+]
76FD: 59 5A       STX    [,-U]
76FF: 5B 68       STU    [,S+]
7701: 69 6A 6B    LBHI   $E16F
7704: 78 79 7A    LBRN   $F081
7707: 7B 1D 00    LBEQ   $940A
770A: 00          FCB    $00
770B: 00          FCB    $00
770C: 00          FCB    $00
770D: 2D 2D       EORB   #$2D
770F: 2D 2D       EORB   #$2D
7711: 2D 2D       EORB   #$2D
7713: 2D 2D       EORB   #$2D
7715: 2D 2D       EORB   #$2D
7717: 2D 2D       EORB   #$2D
7719: 2D 0C       EORB   #$0C
771B: 0D 0E       PUSHU  DP,D
771D: 1D 00       SUBB   #$00
771F: 00          FCB    $00
7720: 00          FCB    $00
7721: 00          FCB    $00
7722: 4C 4D 4E    CMPX   #$4D4E
7725: 4F 5C 5D    CMPY   [#$5D,U]
7728: 5E          FCB    $5E
7729: 5F          FCB    $5F
772A: 6C 6D 6E    LBVC   $E49B
772D: 6F 7C 7D    LBGT   $F3AD
7730: 7E 7F 1D    LBLT   $F650
7733: 00          FCB    $00
7734: 80          CLRA
7735: 80          CLRA
7736: 50 2D 81    CMPU   #$2D81
7739: 82 83       CLR    ?,?
773B: 90          TSTA
773C: 91          TSTB
773D: 92 93       TST    ?,?
773F: A0          ROLA
7740: A1          ROLB
7741: A2 A3       ROL    ?,X
7743: B0          ABX
7744: B1          DAA
7745: B2          SEX
7746: B3          MUL
7747: 1D 40       SUBB   #$40
7749: 40 50 50    LDD    #$5050
774C: 84          COMB
774D: 85 86       COM    ?,?
774F: 87          NEGB
7750: 94          LSRB
7751: 95 96       LSR    ?,?
7753: 97          RORB
7754: A4 A5       RORW   ?,X
7756: A6 A7       ASLW   D,X
7758: B4          LMUL
7759: B5          DIV    X,B
775A: B6          BMOVE  Y,X,U
775B: B7          MOVE   Y,X,U
775C: 1D 00       SUBB   #$00
775E: 00          FCB    $00
775F: 00          FCB    $00
7760: 00          FCB    $00
7761: 2D 2D       EORB   #$2D
7763: 2D 2D       EORB   #$2D
7765: 2D 2D       EORB   #$2D
7767: 2D 2D       EORB   #$2D
7769: 2D 2D       EORB   #$2D
776B: 2D 2D       EORB   #$2D
776D: 0F 2D       PULLU  CC,B,DP,Y
776F: 2D 2D       EORB   #$2D
7771: 1D 00       SUBB   #$00
7773: 00          FCB    $00
7774: 00          FCB    $00
7775: 00          FCB    $00
7776: 88 2D 2D 2D NEG    [#$2D2D,X]
777A: 98 99       ROR    [B,?]
777C: 2D 2D       EORB   #$2D
777E: A8 A9       JMP    [B,X]
7780: 2D 2D       EORB   #$2D
7782: B8 B9       LSRDI  #$B9
7784: 2D 2D       EORB   #$2D
7786: 1D 00       SUBB   #$00
7788: 00          FCB    $00
7789: 00          FCB    $00
778A: 00          FCB    $00
778B: 8C          DECA
778C: 8D          DECB
778D: 2D 2D       EORB   #$2D
778F: 9C          ASLA
7790: 9D          ASLB
7791: 9E 9F       ASL    [D,?]
7793: AC AD       DBJNZ  $7742
7795: AE          NOP
7796: AF          FCB    $AF
7797: BC BD       ASRDI  #$BD
7799: BE BF       ASLDI  #$BF
779B: 1D 00       SUBB   #$00
779D: 00          FCB    $00
779E: 00          FCB    $00
779F: 00          FCB    $00
77A0: C0 C1       ROLDI  #$C1
77A2: C2          CLRD
77A3: C3 D0       CLRW   A,U
77A5: D1          FCB    $D1
77A6: D2          FCB    $D2
77A7: D3          FCB    $D3
77A8: E0          FCB    $E0
77A9: E1          FCB    $E1
77AA: E2          FCB    $E2
77AB: E3          FCB    $E3
77AC: F0          FCB    $F0
77AD: F1          FCB    $F1
77AE: F2          FCB    $F2
77AF: F3          FCB    $F3
77B0: 1D 00       SUBB   #$00
77B2: 00          FCB    $00
77B3: 00          FCB    $00
77B4: 00          FCB    $00
77B5: 2D 2D       EORB   #$2D
77B7: 2D 2D       EORB   #$2D
77B9: 2D 2D       EORB   #$2D
77BB: 2D 2D       EORB   #$2D
77BD: 2D 2D       EORB   #$2D
77BF: 2D 2D       EORB   #$2D
77C1: 2D 2D       EORB   #$2D
77C3: 8E 8F       DEC    [D,?]
77C5: 1D 00       SUBB   #$00
77C7: 00          FCB    $00
77C8: 00          FCB    $00
77C9: 00          FCB    $00
77CA: 2D 1C       EORB   #$1C
77CC: 8A          INCB
77CD: 8B 2D 1D 9A INC    [#$1D9A,X]
77D1: 9B 2D 1E AA ASR    [#$1EAA,X]
77D5: AB 2D 1F    LBSR   $A4F7
77D8: BA BB       RORDI  #$BB
77DA: 1D 00       SUBB   #$00
77DC: 00          FCB    $00
77DD: 00          FCB    $00
77DE: 00          FCB    $00
77DF: C4          NEGD
77E0: C5 C6       NEGW   ?,?
77E2: C7 D4 D5    INCW   <$D5
77E5: D6          FCB    $D6
77E6: D7          FCB    $D7
77E7: E4          FCB    $E4
77E8: E5          FCB    $E5
77E9: E6          FCB    $E6
77EA: E7          FCB    $E7
77EB: F4          FCB    $F4
77EC: F5          FCB    $F5
77ED: F6          FCB    $F6
77EE: F7          FCB    $F7
77EF: 1D 00       SUBB   #$00
77F1: 00          FCB    $00
77F2: 00          FCB    $00
77F3: 00          FCB    $00
77F4: C8          DECD
77F5: C9 CA       DECW   [?,?]
77F7: CB D8       TSTW   [A,U]
77F9: D9          FCB    $D9
77FA: DA          FCB    $DA
77FB: DB          FCB    $DB
77FC: E8          FCB    $E8
77FD: E9          FCB    $E9
77FE: EA          FCB    $EA
77FF: EB          FCB    $EB
7800: F8          FCB    $F8
7801: F9          FCB    $F9
7802: FA          FCB    $FA
7803: FB          FCB    $FB
7804: 1D 00       SUBB   #$00
7806: 00          FCB    $00
7807: 00          FCB    $00
7808: 00          FCB    $00
7809: 2D 2D       EORB   #$2D
780B: 2D 2D       EORB   #$2D
780D: 2D 2D       EORB   #$2D
780F: 2D 2D       EORB   #$2D
7811: 2D 2D       EORB   #$2D
7813: 2D 2D       EORB   #$2D
7815: 2D 2D       EORB   #$2D
7817: 2D 2D       EORB   #$2D
7819: 1D 00       SUBB   #$00
781B: 00          FCB    $00
781C: 00          FCB    $00
781D: 00          FCB    $00
781E: CC          ABSA
781F: 2D 2D       EORB   #$2D
7821: 2D DC       EORB   #$DC
7823: 2D 2D       EORB   #$2D
7825: 2D EC       EORB   #$EC
7827: 2D 2D       EORB   #$2D
7829: 2D FC       EORB   #$FC
782B: 2D 2D       EORB   #$2D
782D: 2D 1D       EORB   #$1D
782F: 00          FCB    $00
7830: 00          FCB    $00
7831: 00          FCB    $00
7832: 00          FCB    $00
7833: CD          ABSB
7834: CE          ABSD
7835: 2D 2D       EORB   #$2D
7837: DD          FCB    $DD
7838: DE          FCB    $DE
7839: 2D 2D       EORB   #$2D
783B: ED          FCB    $ED
783C: EE          FCB    $EE
783D: 2D 2D       EORB   #$2D
783F: FD          FCB    $FD
7840: FE          FCB    $FE
7841: 2D 2D       EORB   #$2D
7843: 19 00       ADCB   #$00
7845: 00          FCB    $00
7846: 00          FCB    $00
7847: 00          FCB    $00
7848: 80          CLRA
7849: 81          CLRB
784A: 82 82       CLR    ?,?
784C: 90          TSTA
784D: 91          TSTB
784E: 92 82       TST    ?,?
7850: A0          ROLA
7851: A1          ROLB
7852: A2 82       ROL    ?,?
7854: B0          ABX
7855: B1          DAA
7856: B2          SEX
7857: 82 19       CLR    [,?++]
7859: AA AA       BSR    $7805
785B: AA AA       BSR    $7807
785D: 82 82       CLR    ?,?
785F: 82 82       CLR    ?,?
7861: 82 82       CLR    ?,?
7863: 93          LSRA
7864: 94          LSRB
7865: 82 82       CLR    ?,?
7867: A3 A4 82    LSRW   <$82
786A: 82 B3       CLR    ?,Y
786C: B4          LMUL
786D: 19 AA       ADCB   #$AA
786F: AA AA       BSR    $781B
7871: AA 82       BSR    $77F5
7873: 82 85       CLR    ?,?
7875: 86          NEGA
7876: 82 82       CLR    ?,?
7878: 95 96       LSR    ?,?
787A: 82 82       CLR    ?,?
787C: A5 A6       ASRW   ?,X
787E: 82 82       CLR    ?,?
7880: B5          DIV    X,B
7881: B6          BMOVE  Y,X,U
7882: 19 AA       ADCB   #$AA
7884: AA AA       BSR    $7830
7886: AA 82       BSR    $780A
7888: 87          NEGB
7889: 88 89       NEG    [B,?]
788B: 82 97       CLR    D,?
788D: 98 99       ROR    [B,?]
788F: 82 A7       CLR    D,X
7891: A8 A9       JMP    [B,X]
7893: 82 B7       CLR    D,Y
7895: B8 B9       LSRDI  #$B9
7897: 19 AA       ADCB   #$AA
7899: AA AA       BSR    $7845
789B: AA 82       BSR    $781F
789D: 8A          INCB
789E: 8B 8C 82    INC    [<$82]
78A1: 9A          ASRB
78A2: 9B 9C 82    ASR    [<$82]
78A5: AA AB       BSR    $7852
78A7: AC 83       DBJNZ  $782C
78A9: BA BB       RORDI  #$BB
78AB: BC 19       ASRDI  #$19
78AD: AA AA       BSR    $7859
78AF: AA AA       BSR    $785B
78B1: 82 82       CLR    ?,?
78B3: 82 82       CLR    ?,?
78B5: 8D          DECB
78B6: 8E 8F       DEC    [D,?]
78B8: BD 9D       ASRWA  [?,?]
78BA: 9E 9F       ASL    [D,?]
78BC: BE AD       ASLDI  #$AD
78BE: AE          NOP
78BF: AF          FCB    $AF
78C0: BF 19       ASLWA  [,?++]
78C2: AA AA       BSR    $786E
78C4: AA AA       BSR    $7870
78C6: C0 C1       ROLDI  #$C1
78C8: C2          CLRD
78C9: C3 D0       CLRW   A,U
78CB: D1          FCB    $D1
78CC: D2          FCB    $D2
78CD: D3          FCB    $D3
78CE: E0          FCB    $E0
78CF: E1          FCB    $E1
78D0: E2          FCB    $E2
78D1: E3          FCB    $E3
78D2: F0          FCB    $F0
78D3: F1          FCB    $F1
78D4: F2          FCB    $F2
78D5: F3          FCB    $F3
78D6: 19 AA       ADCB   #$AA
78D8: AA AA       BSR    $7884
78DA: AA C4       BSR    $78A0
78DC: C5 C6       NEGW   ?,?
78DE: C7 D4 D5    INCW   <$D5
78E1: D6          FCB    $D6
78E2: D7          FCB    $D7
78E3: E4          FCB    $E4
78E4: E5          FCB    $E5
78E5: E6          FCB    $E6
78E6: E7          FCB    $E7
78E7: F4          FCB    $F4
78E8: F5          FCB    $F5
78E9: F6          FCB    $F6
78EA: F7          FCB    $F7
78EB: 19 AA       ADCB   #$AA
78ED: AA AA       BSR    $7899
78EF: AA C8       BSR    $78B9
78F1: C9 CA       DECW   [?,?]
78F3: CB D8       TSTW   [A,U]
78F5: D9          FCB    $D9
78F6: DA          FCB    $DA
78F7: DB          FCB    $DB
78F8: E8          FCB    $E8
78F9: E9          FCB    $E9
78FA: EA          FCB    $EA
78FB: EB          FCB    $EB
78FC: F8          FCB    $F8
78FD: F9          FCB    $F9
78FE: FA          FCB    $FA
78FF: FB          FCB    $FB
7900: 19 AA       ADCB   #$AA
7902: AA AA       BSR    $78AE
7904: AA 82       BSR    $7888
7906: 82 82       CLR    ?,?
7908: 82 82       CLR    ?,?
790A: 82 82       CLR    ?,?
790C: 82 CC CD    CLR    [<$CD]
790F: 82 82       CLR    ?,?
7911: DC          FCB    $DC
7912: DD          FCB    $DD
7913: 82 82       CLR    ?,?
7915: 19 AA       ADCB   #$AA
7917: AA AA       BSR    $78C3
7919: AA EC       BSR    $7907
791B: ED          FCB    $ED
791C: EE          FCB    $EE
791D: 82 FC FD    CLR    [<$FD]
7920: FE          FCB    $FE
7921: 82 CE       CLR    [?,?]
7923: CF          BSET   A,X,U
7924: 82 82       CLR    ?,?
7926: DE          FCB    $DE
7927: DF          FCB    $DF
7928: FF          FCB    $FF
7929: 82 0B       CLR    [,--?]
792B: AA AA       BSR    $78D7
792D: AA AA       BSR    $78D9
792F: C0 C1       ROLDI  #$C1
7931: C2          CLRD
7932: C3 D0       CLRW   A,U
7934: D1          FCB    $D1
7935: D2          FCB    $D2
7936: D3          FCB    $D3
7937: E0          FCB    $E0
7938: E1          FCB    $E1
7939: E2          FCB    $E2
793A: E3          FCB    $E3
793B: F0          FCB    $F0
793C: F1          FCB    $F1
793D: F2          FCB    $F2
793E: F3          FCB    $F3
793F: 0B AA       LEAS   [?,X]
7941: AA AA       BSR    $78ED
7943: AA C4       BSR    $7909
7945: C5 C6       NEGW   ?,?
7947: C7 D4 D5    INCW   <$D5
794A: D6          FCB    $D6
794B: D7          FCB    $D7
794C: E4          FCB    $E4
794D: E5          FCB    $E5
794E: E6          FCB    $E6
794F: E7          FCB    $E7
7950: F4          FCB    $F4
7951: F5          FCB    $F5
7952: BF F7       ASLWA  D,PC
7954: 15 00       ADDB   #$00
7956: 00          FCB    $00
7957: 00          FCB    $00
7958: 00          FCB    $00
7959: C4          NEGD
795A: C5 C6       NEGW   ?,?
795C: C7 D4 D5    INCW   <$D5
795F: D6          FCB    $D6
7960: D7          FCB    $D7
7961: E4          FCB    $E4
7962: E5          FCB    $E5
7963: E6          FCB    $E6
7964: E7          FCB    $E7
7965: F4          FCB    $F4
7966: F5          FCB    $F5
7967: F6          FCB    $F6
7968: F7          FCB    $F7
7969: 0C 00       PUSHS  
796B: 00          FCB    $00
796C: 00          FCB    $00
796D: 00          FCB    $00
796E: 40 41 42    LDD    #$4142
7971: 43 50       LDX    ,U+
7973: 51 52       CMPU   ,-U
7975: 53 60       CMPS   ,S+
7977: 61 62       BHI    $79DB
7979: 63 70       BNE    $79EB
797B: 71 72       BLS    $79EF
797D: 73 0C       BEQ    $798B
797F: 00          FCB    $00
7980: 00          FCB    $00
7981: 00          FCB    $00
7982: 00          FCB    $00
7983: 44 45 46    LDY    #$4546
7986: 47 54 55    LDU    #$55,U
7989: 56 57 64    SUBD   #$5764
798C: 65 66       BPL    $79F4
798E: 67 74       BGT    $7A04
7990: 75 76       BMI    $7A08
7992: 77 0C       BLE    $79A0
7994: AA AA       BSR    $7940
7996: AA AA       BSR    $7942
7998: 48 49 4A    LDS    #$494A
799B: 4B 58       CMPD   [,U+]
799D: 59 5A       STX    [,-U]
799F: 5B 68       STU    [,S+]
79A1: 69 6A 6B    LBHI   $E40F
79A4: 78 79 7A    LBRN   $F321
79A7: 7B 0B AA    LBEQ   $8554
79AA: AA AA       BSR    $7956
79AC: AA C8       BSR    $7976
79AE: C9 CA       DECW   [?,?]
79B0: CB D8       TSTW   [A,U]
79B2: D9          FCB    $D9
79B3: DA          FCB    $DA
79B4: DB          FCB    $DB
79B5: E8          FCB    $E8
79B6: E9          FCB    $E9
79B7: EA          FCB    $EA
79B8: EB          FCB    $EB
79B9: F8          FCB    $F8
79BA: F9          FCB    $F9
79BB: FA          FCB    $FA
79BC: FB          FCB    $FB
79BD: 0B AA       LEAS   [?,X]
79BF: AA AA       BSR    $796B
79C1: AA CC       BSR    $798F
79C3: CD          ABSB
79C4: CE          ABSD
79C5: CF          BSET   A,X,U
79C6: DC          FCB    $DC
79C7: DD          FCB    $DD
79C8: DE          FCB    $DE
79C9: DF          FCB    $DF
79CA: EC          FCB    $EC
79CB: ED          FCB    $ED
79CC: EE          FCB    $EE
79CD: EF          FCB    $EF
79CE: FC          FCB    $FC
79CF: FD          FCB    $FD
79D0: FE          FCB    $FE
79D1: FF          FCB    $FF
79D2: 1F 00       SUBB   ,?+
79D4: 4B 02       CMPD   ,-?
79D6: 06          FCB    $06
79D7: 32 10       ORA    ,?+
79D9: 02          FCB    $02
79DA: 1C 00       SUBA   #$00
79DC: 1F 02       SUBB   ,-?
79DE: 01          FCB    $01
79DF: 12 05 10 1F LDA    #$101F,?
79E3: 00          FCB    $00
79E4: 25 02       ANDB   #$02
79E6: 05          FCB    $05
79E7: 00          FCB    $00
79E8: 06          FCB    $06
79E9: 20 06       SBCA   #$06
79EB: 00          FCB    $00
79EC: 06          FCB    $06
79ED: 20 05       SBCA   #$05
79EF: 00          FCB    $00
79F0: 05          FCB    $05
79F1: 20 04       SBCA   #$04
79F3: 00          FCB    $00
79F4: 05          FCB    $05
79F5: 20 05       SBCA   #$05
79F7: 00          FCB    $00
79F8: 04          FCB    $04
79F9: 20 06       SBCA   #$06
79FB: 00          FCB    $00
79FC: 04          FCB    $04
79FD: 20 06       SBCA   #$06
79FF: 00          FCB    $00
7A00: 01          FCB    $01
7A01: 20 04       SBCA   #$04
7A03: 00          FCB    $00
7A04: 05          FCB    $05
7A05: 10 06       LDA    #$06
7A07: 00          FCB    $00
7A08: 05          FCB    $05
7A09: 10 05       LDA    #$05
7A0B: 00          FCB    $00
7A0C: 06          FCB    $06
7A0D: 10 05       LDA    #$05
7A0F: 00          FCB    $00
7A10: 05          FCB    $05
7A11: 10 05       LDA    #$05
7A13: 00          FCB    $00
7A14: 05          FCB    $05
7A15: 10 05       LDA    #$05
7A17: 00          FCB    $00
7A18: 05          FCB    $05
7A19: 10 11       LDA    #$11
7A1B: 00          FCB    $00
7A1C: 03          FCB    $03
7A1D: 01          FCB    $01
7A1E: 0E 05       PULLS  CC,B
7A20: 1B 01       ADCB   ,?++
7A22: 0F 09       PULLU  CC,DP
7A24: 09 08       LEAY   [,?+]
7A26: 01          FCB    $01
7A27: 00          FCB    $00
7A28: 04          FCB    $04
7A29: 02          FCB    $02
7A2A: 06          FCB    $06
7A2B: 12 02       LDA    ,-?
7A2D: 02          FCB    $02
7A2E: 15 00       ADDB   #$00
7A30: 05          FCB    $05
7A31: 01          FCB    $01
7A32: 07          FCB    $07
7A33: 05          FCB    $05
7A34: 0C 01       PUSHS  CC
7A36: 03          FCB    $03
7A37: 09 01       LEAY   ,?++
7A39: 08 01       LEAX   ,?++
7A3B: 00          FCB    $00
7A3C: 06          FCB    $06
7A3D: 02          FCB    $02
7A3E: 05          FCB    $05
7A3F: 12 02       LDA    ,-?
7A41: 16 04 00    ADDA   #$00,?
7A44: 05          FCB    $05
7A45: 10 05       LDA    #$05
7A47: 00          FCB    $00
7A48: 05          FCB    $05
7A49: 10 04       LDA    #$04
7A4B: 00          FCB    $00
7A4C: 06          FCB    $06
7A4D: 10 04       LDA    #$04
7A4F: 00          FCB    $00
7A50: 06          FCB    $06
7A51: 10 04       LDA    #$04
7A53: 00          FCB    $00
7A54: 06          FCB    $06
7A55: 10 12       LDA    #$12
7A57: 00          FCB    $00
7A58: 04          FCB    $04
7A59: 02          FCB    $02
7A5A: 06          FCB    $06
7A5B: 12 01       LDA    ,?++
7A5D: 02          FCB    $02
7A5E: 04          FCB    $04
7A5F: 00          FCB    $00
7A60: 05          FCB    $05
7A61: 10 07       LDA    #$07
7A63: 00          FCB    $00
7A64: 02          FCB    $02
7A65: 10 05       LDA    #$05
7A67: 12 05 02 07 LDA    #$0207,?
7A6B: 12 05 02 06 LDA    #$0206,?
7A6F: 12 05 02 06 LDA    #$0206,?
7A73: 12 05 02 05 LDA    #$0205,?
7A77: 12 05 02 06 LDA    #$0206,?
7A7B: 12 02       LDA    ,-?
7A7D: 02          FCB    $02
7A7E: 04          FCB    $04
7A7F: 00          FCB    $00
7A80: 06          FCB    $06
7A81: 10 05       LDA    #$05
7A83: 00          FCB    $00
7A84: 06          FCB    $06
7A85: 10 05       LDA    #$05
7A87: 00          FCB    $00
7A88: 06          FCB    $06
7A89: 10 04       LDA    #$04
7A8B: 00          FCB    $00
7A8C: 07          FCB    $07
7A8D: 10 14       LDA    #$14
7A8F: 00          FCB    $00
7A90: 0C 02       PUSHS  A
7A92: 02          FCB    $02
7A93: 00          FCB    $00
7A94: 09 01       LEAY   ,?++
7A96: 02          FCB    $02
7A97: 21 03       SBCB   #$03
7A99: 20 04       SBCA   #$04
7A9B: 00          FCB    $00
7A9C: 05          FCB    $05
7A9D: 10 05       LDA    #$05
7A9F: 00          FCB    $00
7AA0: 06          FCB    $06
7AA1: 10 05       LDA    #$05
7AA3: 00          FCB    $00
7AA4: 06          FCB    $06
7AA5: 10 04       LDA    #$04
7AA7: 00          FCB    $00
7AA8: 06          FCB    $06
7AA9: 10 05       LDA    #$05
7AAB: 00          FCB    $00
7AAC: 06          FCB    $06
7AAD: 10 05       LDA    #$05
7AAF: 00          FCB    $00
7AB0: 06          FCB    $06
7AB1: 10 05       LDA    #$05
7AB3: 00          FCB    $00
7AB4: 06          FCB    $06
7AB5: 10 05       LDA    #$05
7AB7: 00          FCB    $00
7AB8: 06          FCB    $06
7AB9: 10 05       LDA    #$05
7ABB: 00          FCB    $00
7ABC: 03          FCB    $03
7ABD: 10 17       LDA    #$17
7ABF: 00          FCB    $00
7AC0: 19 02       ADCB   #$02
7AC2: 01          FCB    $01
7AC3: 00          FCB    $00
7AC4: 09 01       LEAY   ,?++
7AC6: 01          FCB    $01
7AC7: 11 05       LDB    #$05
7AC9: 10 05       LDA    #$05
7ACB: 00          FCB    $00
7ACC: 06          FCB    $06
7ACD: 10 05       LDA    #$05
7ACF: 00          FCB    $00
7AD0: 06          FCB    $06
7AD1: 10 04       LDA    #$04
7AD3: 00          FCB    $00
7AD4: 06          FCB    $06
7AD5: 10 05       LDA    #$05
7AD7: 00          FCB    $00
7AD8: 06          FCB    $06
7AD9: 10 05       LDA    #$05
7ADB: 00          FCB    $00
7ADC: 06          FCB    $06
7ADD: 10 12       LDA    #$12
7ADF: 00          FCB    $00
7AE0: 26 02       ANDA   ,-?
7AE2: 07          FCB    $07
7AE3: 12 03       LDA    ,--?
7AE5: 10 12       LDA    #$12
7AE7: 00          FCB    $00
7AE8: 0D 02       PUSHU  A
7AEA: 0A 06       LEAU   ,?
7AEC: 08 04 07    LEAX   #$07,?
7AEF: 06          FCB    $06
7AF0: 09 02       LEAY   ,-?
7AF2: 06          FCB    $06
7AF3: 0A 06       LEAU   ,?
7AF5: 08 02       LEAX   ,-?
7AF7: 09 04 01    LEAY   #$01,?
7AFA: 06          FCB    $06
7AFB: 11 03       LDB    #$03
7AFD: 10 31       LDA    #$31
7AFF: 00          FCB    $00
7B00: 3D 02       ORCC   #$02
7B02: 0D 0A       PUSHU  DP,A
7B04: 04          FCB    $04
7B05: 02          FCB    $02
7B06: 1F 00       SUBB   ,?+
7B08: 0F 02       PULLU  A
7B0A: 0F 32       PULLU  A,X,Y
7B0C: 01          FCB    $01
7B0D: 22 12       SBCA   ,-?
7B0F: 02          FCB    $02
7B10: 14 00       ADDA   #$00
7B12: 2E 02       EORA   ,-?
7B14: 06          FCB    $06
7B15: 22 06       SBCA   ,?
7B17: 02          FCB    $02
7B18: 05          FCB    $05
7B19: 20 06       SBCA   #$06
7B1B: 00          FCB    $00
7B1C: 01          FCB    $01
7B1D: 20 09       SBCA   #$09
7B1F: 00          FCB    $00
7B20: 0F 02       PULLU  A
7B22: 04          FCB    $04
7B23: 22 02       SBCA   ,-?
7B25: 20 05       SBCA   #$05
7B27: 00          FCB    $00
7B28: 04          FCB    $04
7B29: 20 09       SBCA   #$09
7B2B: 00          FCB    $00
7B2C: 06          FCB    $06
7B2D: 10 05       LDA    #$05
7B2F: 00          FCB    $00
7B30: 08 10       LEAX   ,?+
7B32: 0F 00       PULLU  
7B34: 05          FCB    $05
7B35: 20 05       SBCA   #$05
7B37: 00          FCB    $00
7B38: 05          FCB    $05
7B39: 20 06       SBCA   #$06
7B3B: 00          FCB    $00
7B3C: 04          FCB    $04
7B3D: 20 03       SBCA   #$03
7B3F: 00          FCB    $00
7B40: 05          FCB    $05
7B41: 10 05       LDA    #$05
7B43: 00          FCB    $00
7B44: 04          FCB    $04
7B45: 10 05       LDA    #$05
7B47: 00          FCB    $00
7B48: 06          FCB    $06
7B49: 10 05       LDA    #$05
7B4B: 00          FCB    $00
7B4C: 05          FCB    $05
7B4D: 10 04       LDA    #$04
7B4F: 00          FCB    $00
7B50: 07          FCB    $07
7B51: 10 04       LDA    #$04
7B53: 00          FCB    $00
7B54: 07          FCB    $07
7B55: 10 04       LDA    #$04
7B57: 00          FCB    $00
7B58: 05          FCB    $05
7B59: 10 05       LDA    #$05
7B5B: 00          FCB    $00
7B5C: 06          FCB    $06
7B5D: 10 05       LDA    #$05
7B5F: 00          FCB    $00
7B60: 07          FCB    $07
7B61: 10 18       LDA    #$18
7B63: 00          FCB    $00
7B64: 15 02       ADDB   #$02
7B66: 03          FCB    $03
7B67: 12 03       LDA    ,--?
7B69: 10 05       LDA    #$05
7B6B: 00          FCB    $00
7B6C: 05          FCB    $05
7B6D: 10 05       LDA    #$05
7B6F: 00          FCB    $00
7B70: 06          FCB    $06
7B71: 10 05       LDA    #$05
7B73: 00          FCB    $00
7B74: 05          FCB    $05
7B75: 10 05       LDA    #$05
7B77: 00          FCB    $00
7B78: 07          FCB    $07
7B79: 10 04       LDA    #$04
7B7B: 00          FCB    $00
7B7C: 08 10       LEAX   ,?+
7B7E: 15 00       ADDB   #$00
7B80: 03          FCB    $03
7B81: 02          FCB    $02
7B82: 05          FCB    $05
7B83: 22 04 02    SBCA   #$02,?
7B86: 03          FCB    $03
7B87: 00          FCB    $00
7B88: 05          FCB    $05
7B89: 20 06       SBCA   #$06
7B8B: 00          FCB    $00
7B8C: 05          FCB    $05
7B8D: 20 06       SBCA   #$06
7B8F: 00          FCB    $00
7B90: 06          FCB    $06
7B91: 20 05       SBCA   #$05
7B93: 00          FCB    $00
7B94: 06          FCB    $06
7B95: 20 06       SBCA   #$06
7B97: 00          FCB    $00
7B98: 05          FCB    $05
7B99: 20 06       SBCA   #$06
7B9B: 00          FCB    $00
7B9C: 02          FCB    $02
7B9D: 20 24       SBCA   #$24
7B9F: 00          FCB    $00
7BA0: 07          FCB    $07
7BA1: 10 19       LDA    #$19
7BA3: 00          FCB    $00
7BA4: 0B 02       LEAS   ,-?
7BA6: 0B 00       LEAS   ,?+
7BA8: 07          FCB    $07
7BA9: 10 2A       LDA    #$2A
7BAB: 00          FCB    $00
7BAC: 08 02       LEAX   ,-?
7BAE: 06          FCB    $06
7BAF: 12 05 00 05 LDA    #$0005,?
7BB3: 10 05       LDA    #$05
7BB5: 00          FCB    $00
7BB6: 06          FCB    $06
7BB7: 10 05       LDA    #$05
7BB9: 00          FCB    $00
7BBA: 06          FCB    $06
7BBB: 10 05       LDA    #$05
7BBD: 00          FCB    $00
7BBE: 06          FCB    $06
7BBF: 10 04       LDA    #$04
7BC1: 00          FCB    $00
7BC2: 08 10       LEAX   ,?+
7BC4: 0D 00       PUSHU  
7BC6: 22 02       SBCA   ,-?
7BC8: 22 0A       SBCA   [,-?]
7BCA: 06          FCB    $06
7BCB: 2A 03       BITA   ,--?
7BCD: 0A 02       LEAU   ,-?
7BCF: 02          FCB    $02
7BD0: 05          FCB    $05
7BD1: 2A 04 02    BITA   #$02,?
7BD4: 04          FCB    $04
7BD5: 22 06       SBCA   ,?
7BD7: 02          FCB    $02
7BD8: 05          FCB    $05
7BD9: 22 05 02 05 SBCA   #$0205,?
7BDD: 22 07 02 03 SBCA   $0203
7BE1: 22 04 02    SBCA   #$02,?
7BE4: 05          FCB    $05
7BE5: 12 06       LDA    ,?
7BE7: 02          FCB    $02
7BE8: 06          FCB    $06
7BE9: 12 05 02 06 LDA    #$0206,?
7BED: 12 01       LDA    ,?++
7BEF: 10 05       LDA    #$05
7BF1: 00          FCB    $00
7BF2: 07          FCB    $07
7BF3: 10 14       LDA    #$14
7BF5: 00          FCB    $00
7BF6: 14 02       ADDA   #$02
7BF8: 01          FCB    $01
7BF9: 22 04 32    SBCA   #$32,?
7BFC: 06          FCB    $06
7BFD: 02          FCB    $02
7BFE: 04          FCB    $04
7BFF: 32 01       ORA    ,?++
7C01: 12 05 02 01 LDA    #$0201,?
7C05: 22 08       SBCA   [,?+]
7C07: 32 02       ORA    ,-?
7C09: 12 1E       LDA    [,?]
7C0B: 02          FCB    $02
7C0C: 0E 00       PULLS  
7C0E: 0A 02       LEAU   ,-?
7C10: 13 0A       LDB    [,-?]
7C12: 0E 08       PULLS  DP
7C14: 0A 0A       LEAU   [,-?]
7C16: 05          FCB    $05
7C17: 3A 05 0A 01 STA    #$0A01,?
7C1B: 2A 05 3A 0D BITA   #$3A0D,?
7C1F: 0A 32       LEAU   ,-Y
7C21: 08 0F 09 1B LEAX   [$091B]
7C25: 01          FCB    $01
7C26: 04          FCB    $04
7C27: 00          FCB    $00
7C28: 02          FCB    $02
7C29: 02          FCB    $02
7C2A: 0F 06       PULLU  D
7C2C: 01          FCB    $01
7C2D: 16 03       ADDA   ,--?
7C2F: 36 04 32    CMPA   #$32,?
7C32: 24 02       ANDA   #$02
7C34: 0B 00       LEAS   ,?+
7C36: 09 02       LEAY   ,-?
7C38: 02          FCB    $02
7C39: 10 04       LDA    #$04
7C3B: 11 05       LDB    #$05
7C3D: 01          FCB    $01
7C3E: 04          FCB    $04
7C3F: 11 02       LDB    #$02
7C41: 10 05       LDA    #$05
7C43: 00          FCB    $00
7C44: 06          FCB    $06
7C45: 10 11       LDA    #$11
7C47: 00          FCB    $00
7C48: 01          FCB    $01
7C49: 01          FCB    $01
7C4A: 1D 05       SUBB   #$05
7C4C: 06          FCB    $06
7C4D: 00          FCB    $00
7C4E: 04          FCB    $04
7C4F: 02          FCB    $02
7C50: 03          FCB    $03
7C51: 22 05 20 03 SBCA   #$2003,?
7C55: 00          FCB    $00
7C56: 06          FCB    $06
7C57: 20 08       SBCA   #$08
7C59: 00          FCB    $00
7C5A: 02          FCB    $02
7C5B: 20 0C       SBCA   #$0C
7C5D: 00          FCB    $00
7C5E: 1B 01       ADCB   ,?++
7C60: 33 05 1D 01 ORB    #$1D01,?
7C64: 0F 05       PULLU  CC,B
7C66: 09 01       LEAY   ,?++
7C68: 10 09       LDA    #$09
7C6A: 03          FCB    $03
7C6B: 08 0C 02    LEAX   [#$02,?]
7C6E: 07          FCB    $07
7C6F: 32 01       ORA    ,?++
7C71: 22 0B       SBCA   [,--?]
7C73: 02          FCB    $02
7C74: 2A 00       BITA   ,?+
7C76: 11 02       LDB    #$02
7C78: 03          FCB    $03
7C79: 00          FCB    $00
7C7A: 32 01       ORA    ,?++
7C7C: 01          FCB    $01
7C7D: 00          FCB    $00
7C7E: 04          FCB    $04
7C7F: 02          FCB    $02
7C80: 07          FCB    $07
7C81: 32 0A       ORA    [,-?]
7C83: 02          FCB    $02
7C84: 1E 00       SUBA   ,?+
7C86: 40 02 03    LDD    #$0203
7C89: 22 03       SBCA   ,--?
7C8B: 02          FCB    $02
7C8C: 03          FCB    $03
7C8D: 00          FCB    $00
7C8E: 04          FCB    $04
7C8F: 20 05       SBCA   #$05
7C91: 00          FCB    $00
7C92: 04          FCB    $04
7C93: 20 04       SBCA   #$04
7C95: 00          FCB    $00
7C96: 04          FCB    $04
7C97: 20 06       SBCA   #$06
7C99: 00          FCB    $00
7C9A: 03          FCB    $03
7C9B: 20 06       SBCA   #$06
7C9D: 00          FCB    $00
7C9E: 04          FCB    $04
7C9F: 20 05       SBCA   #$05
7CA1: 00          FCB    $00
7CA2: 04          FCB    $04
7CA3: 20 05       SBCA   #$05
7CA5: 00          FCB    $00
7CA6: 04          FCB    $04
7CA7: 20 06       SBCA   #$06
7CA9: 00          FCB    $00
7CAA: 04          FCB    $04
7CAB: 20 05       SBCA   #$05
7CAD: 00          FCB    $00
7CAE: 04          FCB    $04
7CAF: 20 06       SBCA   #$06
7CB1: 00          FCB    $00
7CB2: 03          FCB    $03
7CB3: 20 05       SBCA   #$05
7CB5: 00          FCB    $00
7CB6: 05          FCB    $05
7CB7: 20 0E       SBCA   #$0E
7CB9: 00          FCB    $00
7CBA: 15 01       ADDB   #$01
7CBC: 04          FCB    $04
7CBD: 00          FCB    $00
7CBE: 05          FCB    $05
7CBF: 02          FCB    $02
7CC0: 05          FCB    $05
7CC1: 32 01       ORA    ,?++
7CC3: 12 19       LDA    [,?++]
7CC5: 02          FCB    $02
7CC6: 18 00       ADCA   #$00
7CC8: 06          FCB    $06
7CC9: 01          FCB    $01
7CCA: 05          FCB    $05
7CCB: 31 01       ORB    #$01
7CCD: 21 01       SBCB   #$01
7CCF: 01          FCB    $01
7CD0: FE          FCB    $FE
7CD1: 00          FCB    $00
7CD2: FF          FCB    $FF
7CD3: 00          FCB    $00
7CD4: FF          FCB    $FF
7CD5: 00          FCB    $00
7CD6: FF          FCB    $FF
7CD7: 00          FCB    $00
7CD8: FF          FCB    $FF
7CD9: 00          FCB    $00
7CDA: FF          FCB    $FF
7CDB: 00          FCB    $00
7CDC: FF          FCB    $FF
7CDD: 00          FCB    $00
7CDE: FF          FCB    $FF
7CDF: 00          FCB    $00
7CE0: FF          FCB    $FF
7CE1: 00          FCB    $00
7CE2: FF          FCB    $FF
7CE3: 00          FCB    $00
7CE4: FF          FCB    $FF
7CE5: 00          FCB    $00
7CE6: FF          FCB    $FF
7CE7: 00          FCB    $00
7CE8: FF          FCB    $FF
7CE9: 00          FCB    $00
7CEA: 40 00 67    LDD    #$0067
7CED: 02          FCB    $02
7CEE: 7F 00 02    LBLE   $7CF3
7CF1: 01          FCB    $01
7CF2: 04          FCB    $04
7CF3: 09 04 01    LEAY   #$01,?
7CF6: 2B 00       BITB   ,?+
7CF8: 05          FCB    $05
7CF9: 02          FCB    $02
7CFA: 35 00       CMPB   #$00
7CFC: 15 01       ADDB   #$01
7CFE: 1C 00       SUBA   #$00
7D00: 0A 01       LEAU   ,?++
7D02: 12 00       LDA    ,?+
7D04: 12 02       LDA    ,-?
7D06: 01          FCB    $01
7D07: 00          FCB    $00
7D08: 04          FCB    $04
7D09: 10 04       LDA    #$04
7D0B: 00          FCB    $00
7D0C: 04          FCB    $04
7D0D: 10 03       LDA    #$03
7D0F: 00          FCB    $00
7D10: 05          FCB    $05
7D11: 10 04       LDA    #$04
7D13: 00          FCB    $00
7D14: 05          FCB    $05
7D15: 10 02       LDA    #$02
7D17: 00          FCB    $00
7D18: 06          FCB    $06
7D19: 10 04       LDA    #$04
7D1B: 00          FCB    $00
7D1C: 05          FCB    $05
7D1D: 10 03       LDA    #$03
7D1F: 00          FCB    $00
7D20: 05          FCB    $05
7D21: 10 05       LDA    #$05
7D23: 00          FCB    $00
7D24: 04          FCB    $04
7D25: 10 04       LDA    #$04
7D27: 00          FCB    $00
7D28: 05          FCB    $05
7D29: 10 05       LDA    #$05
7D2B: 00          FCB    $00
7D2C: 03          FCB    $03
7D2D: 10 05       LDA    #$05
7D2F: 00          FCB    $00
7D30: 04          FCB    $04
7D31: 10 04       LDA    #$04
7D33: 00          FCB    $00
7D34: 04          FCB    $04
7D35: 10 06       LDA    #$06
7D37: 00          FCB    $00
7D38: 04          FCB    $04
7D39: 10 05       LDA    #$05
7D3B: 00          FCB    $00
7D3C: 04          FCB    $04
7D3D: 10 05       LDA    #$05
7D3F: 00          FCB    $00
7D40: 04          FCB    $04
7D41: 10 05       LDA    #$05
7D43: 00          FCB    $00
7D44: 05          FCB    $05
7D45: 10 05       LDA    #$05
7D47: 00          FCB    $00
7D48: 05          FCB    $05
7D49: 10 05       LDA    #$05
7D4B: 00          FCB    $00
7D4C: 05          FCB    $05
7D4D: 10 05       LDA    #$05
7D4F: 00          FCB    $00
7D50: 04          FCB    $04
7D51: 10 06       LDA    #$06
7D53: 00          FCB    $00
7D54: 04          FCB    $04
7D55: 10 05       LDA    #$05
7D57: 00          FCB    $00
7D58: 05          FCB    $05
7D59: 10 03       LDA    #$03
7D5B: 00          FCB    $00
7D5C: 03          FCB    $03
7D5D: 02          FCB    $02
7D5E: 05          FCB    $05
7D5F: 12 04 02    LDA    #$02,?
7D62: 06          FCB    $06
7D63: 12 04 02    LDA    #$02,?
7D66: 01          FCB    $01
7D67: 12 04 10    LDA    #$10,?
7D6A: 05          FCB    $05
7D6B: 00          FCB    $00
7D6C: 05          FCB    $05
7D6D: 10 05       LDA    #$05
7D6F: 00          FCB    $00
7D70: 05          FCB    $05
7D71: 10 05       LDA    #$05
7D73: 00          FCB    $00
7D74: 04          FCB    $04
7D75: 10 05       LDA    #$05
7D77: 00          FCB    $00
7D78: 05          FCB    $05
7D79: 10 05       LDA    #$05
7D7B: 00          FCB    $00
7D7C: 05          FCB    $05
7D7D: 10 05       LDA    #$05
7D7F: 00          FCB    $00
7D80: 03          FCB    $03
7D81: 10 03       LDA    #$03
7D83: 12 04 02    LDA    #$02,?
7D86: 06          FCB    $06
7D87: 12 05 00 05 LDA    #$0005,?
7D8B: 10 05       LDA    #$05
7D8D: 00          FCB    $00
7D8E: 01          FCB    $01
7D8F: 10 04       LDA    #$04
7D91: 12 05 02 04 LDA    #$0204,?
7D95: 12 01       LDA    ,?++
7D97: 10 05       LDA    #$05
7D99: 00          FCB    $00
7D9A: 05          FCB    $05
7D9B: 10 06       LDA    #$06
7D9D: 00          FCB    $00
7D9E: 05          FCB    $05
7D9F: 10 03       LDA    #$03
7DA1: 00          FCB    $00
7DA2: 02          FCB    $02
7DA3: 02          FCB    $02
7DA4: 05          FCB    $05
7DA5: 12 05 02 06 LDA    #$0206,?
7DA9: 12 03       LDA    ,--?
7DAB: 02          FCB    $02
7DAC: 02          FCB    $02
7DAD: 00          FCB    $00
7DAE: 05          FCB    $05
7DAF: 10 05       LDA    #$05
7DB1: 00          FCB    $00
7DB2: 05          FCB    $05
7DB3: 10 05       LDA    #$05
7DB5: 00          FCB    $00
7DB6: 05          FCB    $05
7DB7: 10 05       LDA    #$05
7DB9: 00          FCB    $00
7DBA: 05          FCB    $05
7DBB: 10 04       LDA    #$04
7DBD: 00          FCB    $00
7DBE: 06          FCB    $06
7DBF: 10 05       LDA    #$05
7DC1: 00          FCB    $00
7DC2: 04          FCB    $04
7DC3: 10 05       LDA    #$05
7DC5: 00          FCB    $00
7DC6: 06          FCB    $06
7DC7: 10 08       LDA    #$08
7DC9: 00          FCB    $00
7DCA: 0D 09       PUSHU  DP,CC
7DCC: 0D 08       PUSHU  DP
7DCE: 24 09       ANDA   #$09
7DD0: 09 01       LEAY   ,?++
7DD2: 02          FCB    $02
7DD3: 00          FCB    $00
7DD4: 04          FCB    $04
7DD5: 06          FCB    $06
7DD6: 0B 02       LEAS   ,-?
7DD8: 04          FCB    $04
7DD9: 12 02       LDA    ,-?
7DDB: 02          FCB    $02
7DDC: 01          FCB    $01
7DDD: 00          FCB    $00
7DDE: 05          FCB    $05
7DDF: 10 04       LDA    #$04
7DE1: 00          FCB    $00
7DE2: 05          FCB    $05
7DE3: 10 04       LDA    #$04
7DE5: 00          FCB    $00
7DE6: 05          FCB    $05
7DE7: 10 04       LDA    #$04
7DE9: 00          FCB    $00
7DEA: 05          FCB    $05
7DEB: 10 05       LDA    #$05
7DED: 00          FCB    $00
7DEE: 04          FCB    $04
7DEF: 10 05       LDA    #$05
7DF1: 00          FCB    $00
7DF2: 05          FCB    $05
7DF3: 10 05       LDA    #$05
7DF5: 00          FCB    $00
7DF6: 05          FCB    $05
7DF7: 10 05       LDA    #$05
7DF9: 00          FCB    $00
7DFA: 05          FCB    $05
7DFB: 10 04       LDA    #$04
7DFD: 00          FCB    $00
7DFE: 06          FCB    $06
7DFF: 10 04       LDA    #$04
7E01: 00          FCB    $00
7E02: 06          FCB    $06
7E03: 10 03       LDA    #$03
7E05: 00          FCB    $00
7E06: 2A 04 06    BITA   #$06,?
7E09: 05          FCB    $05
7E0A: 12 01       LDA    ,?++
7E0C: 10 05       LDA    #$05
7E0E: 0C 01       PUSHS  CC
7E10: 0E 09       PULLS  CC,DP
7E12: 17 08       ADDB   [,?+]
7E14: 17 0A       ADDB   [,-?]
7E16: 01          FCB    $01
7E17: 1A 02       ADCA   ,-?
7E19: 12 01       LDA    ,?++
7E1B: 10 04       LDA    #$04
7E1D: 00          FCB    $00
7E1E: 04          FCB    $04
7E1F: 10 05       LDA    #$05
7E21: 00          FCB    $00
7E22: 04          FCB    $04
7E23: 10 04       LDA    #$04
7E25: 00          FCB    $00
7E26: 05          FCB    $05
7E27: 10 03       LDA    #$03
7E29: 00          FCB    $00
7E2A: 05          FCB    $05
7E2B: 10 04       LDA    #$04
7E2D: 00          FCB    $00
7E2E: 05          FCB    $05
7E2F: 10 05       LDA    #$05
7E31: 00          FCB    $00
7E32: 05          FCB    $05
7E33: 10 03       LDA    #$03
7E35: 00          FCB    $00
7E36: 29 04       BITB   #$04
7E38: 2C 06       EORA   #$06
7E3A: 05          FCB    $05
7E3B: 02          FCB    $02
7E3C: 61 0A       BHI    $7E48
7E3E: 05          FCB    $05
7E3F: 02          FCB    $02
7E40: 27 06       ANDB   ,?
7E42: 0F 04       PULLU  B
7E44: 09 06       LEAY   ,?
7E46: 04          FCB    $04
7E47: 02          FCB    $02
7E48: 01          FCB    $01
7E49: 00          FCB    $00
7E4A: 02          FCB    $02
7E4B: 08 04 09    LEAX   #$09,?
7E4E: 16 01       ADDA   ,?++
7E50: 05          FCB    $05
7E51: 11 03       LDB    #$03
7E53: 00          FCB    $00
7E54: 04          FCB    $04
7E55: 10 04       LDA    #$04
7E57: 00          FCB    $00
7E58: 04          FCB    $04
7E59: 10 04       LDA    #$04
7E5B: 00          FCB    $00
7E5C: 05          FCB    $05
7E5D: 10 04       LDA    #$04
7E5F: 00          FCB    $00
7E60: 05          FCB    $05
7E61: 10 05       LDA    #$05
7E63: 00          FCB    $00
7E64: 04          FCB    $04
7E65: 10 05       LDA    #$05
7E67: 00          FCB    $00
7E68: 05          FCB    $05
7E69: 10 05       LDA    #$05
7E6B: 00          FCB    $00
7E6C: 05          FCB    $05
7E6D: 10 05       LDA    #$05
7E6F: 00          FCB    $00
7E70: 04          FCB    $04
7E71: 10 05       LDA    #$05
7E73: 00          FCB    $00
7E74: 04          FCB    $04
7E75: 10 05       LDA    #$05
7E77: 00          FCB    $00
7E78: 05          FCB    $05
7E79: 10 05       LDA    #$05
7E7B: 00          FCB    $00
7E7C: 04          FCB    $04
7E7D: 10 05       LDA    #$05
7E7F: 00          FCB    $00
7E80: 04          FCB    $04
7E81: 10 05       LDA    #$05
7E83: 00          FCB    $00
7E84: 05          FCB    $05
7E85: 10 05       LDA    #$05
7E87: 00          FCB    $00
7E88: 04          FCB    $04
7E89: 10 06       LDA    #$06
7E8B: 00          FCB    $00
7E8C: 04          FCB    $04
7E8D: 10 06       LDA    #$06
7E8F: 00          FCB    $00
7E90: 05          FCB    $05
7E91: 10 05       LDA    #$05
7E93: 00          FCB    $00
7E94: 04          FCB    $04
7E95: 10 05       LDA    #$05
7E97: 00          FCB    $00
7E98: 05          FCB    $05
7E99: 10 05       LDA    #$05
7E9B: 00          FCB    $00
7E9C: 05          FCB    $05
7E9D: 10 05       LDA    #$05
7E9F: 00          FCB    $00
7EA0: 05          FCB    $05
7EA1: 10 05       LDA    #$05
7EA3: 00          FCB    $00
7EA4: 05          FCB    $05
7EA5: 10 06       LDA    #$06
7EA7: 00          FCB    $00
7EA8: 04          FCB    $04
7EA9: 10 06       LDA    #$06
7EAB: 00          FCB    $00
7EAC: 05          FCB    $05
7EAD: 10 05       LDA    #$05
7EAF: 00          FCB    $00
7EB0: 05          FCB    $05
7EB1: 10 06       LDA    #$06
7EB3: 00          FCB    $00
7EB4: 04          FCB    $04
7EB5: 10 06       LDA    #$06
7EB7: 00          FCB    $00
7EB8: 04          FCB    $04
7EB9: 10 06       LDA    #$06
7EBB: 00          FCB    $00
7EBC: 04          FCB    $04
7EBD: 10 06       LDA    #$06
7EBF: 00          FCB    $00
7EC0: 04          FCB    $04
7EC1: 10 05       LDA    #$05
7EC3: 00          FCB    $00
7EC4: 05          FCB    $05
7EC5: 10 05       LDA    #$05
7EC7: 00          FCB    $00
7EC8: 04          FCB    $04
7EC9: 10 05       LDA    #$05
7ECB: 00          FCB    $00
7ECC: 05          FCB    $05
7ECD: 10 15       LDA    #$15
7ECF: 00          FCB    $00
7ED0: 0B 08       LEAS   [,?+]
7ED2: 2D 0A       EORB   #$0A
7ED4: 05          FCB    $05
7ED5: 02          FCB    $02
7ED6: 19 06       ADCB   #$06
7ED8: 08 04 0F    LEAX   #$0F,?
7EDB: 06          FCB    $06
7EDC: 03          FCB    $03
7EDD: 04          FCB    $04
7EDE: 01          FCB    $01
7EDF: 00          FCB    $00
7EE0: 0A 01       LEAU   ,?++
7EE2: 02          FCB    $02
7EE3: 05          FCB    $05
7EE4: 05          FCB    $05
7EE5: 04          FCB    $04
7EE6: 04          FCB    $04
7EE7: 06          FCB    $06
7EE8: 07          FCB    $07
7EE9: 02          FCB    $02
7EEA: 0B 0A       LEAS   [,-?]
7EEC: 08 08       LEAX   [,?+]
7EEE: 0E 09       PULLS  CC,DP
7EF0: 0C 08       PUSHS  DP
7EF2: 06          FCB    $06
7EF3: 09 09       LEAY   [,?++]
7EF5: 01          FCB    $01
7EF6: 03          FCB    $03
7EF7: 00          FCB    $00
7EF8: 02          FCB    $02
7EF9: 04          FCB    $04
7EFA: 11 06       LDB    #$06
7EFC: 05          FCB    $05
7EFD: 02          FCB    $02
7EFE: 02          FCB    $02
7EFF: B2          SEX
7F00: 0A 32       LEAU   ,-Y
7F02: 01          FCB    $01
7F03: 22 07 02 1B SBCA   $021B
7F07: 00          FCB    $00
7F08: 01          FCB    $01
7F09: 04          FCB    $04
7F0A: 07          FCB    $07
7F0B: 06          FCB    $06
7F0C: 02          FCB    $02
7F0D: 04          FCB    $04
7F0E: 03          FCB    $03
7F0F: 01          FCB    $01
7F10: 01          FCB    $01
7F11: 09 04 19    LEAY   #$19,?
7F14: 04          FCB    $04
7F15: 09 03       LEAY   ,--?
7F17: 01          FCB    $01
7F18: 01          FCB    $01
7F19: 05          FCB    $05
7F1A: 03          FCB    $03
7F1B: 04          FCB    $04
7F1C: 09 06       LEAY   ,?
7F1E: 05          FCB    $05
7F1F: 04          FCB    $04
7F20: 0D 05       PUSHU  B,CC
7F22: 01          FCB    $01
7F23: 01          FCB    $01
7F24: 02          FCB    $02
7F25: 00          FCB    $00
7F26: 04          FCB    $04
7F27: 10 06       LDA    #$06
7F29: 00          FCB    $00
7F2A: 05          FCB    $05
7F2B: 10 06       LDA    #$06
7F2D: 00          FCB    $00
7F2E: 09 01       LEAY   ,?++
7F30: 03          FCB    $03
7F31: 00          FCB    $00
7F32: 01          FCB    $01
7F33: 02          FCB    $02
7F34: 0D 06       PUSHU  D
7F36: 06          FCB    $06
7F37: 02          FCB    $02
7F38: 05          FCB    $05
7F39: 42 03 02    LDX    #$0302
7F3C: 02          FCB    $02
7F3D: 42 02 40    LDX    #$0240
7F40: 05          FCB    $05
7F41: 00          FCB    $00
7F42: 05          FCB    $05
7F43: 40 05 00    LDD    #$0500
7F46: 05          FCB    $05
7F47: 40 05 00    LDD    #$0500
7F4A: 04          FCB    $04
7F4B: 40 05 00    LDD    #$0500
7F4E: 06          FCB    $06
7F4F: 40 05 00    LDD    #$0500
7F52: 05          FCB    $05
7F53: 40 04 00    LDD    #$0400
7F56: 07          FCB    $07
7F57: 40 05 00    LDD    #$0500
7F5A: 06          FCB    $06
7F5B: 40 04 00    LDD    #$0400
7F5E: 05          FCB    $05
7F5F: 40 05 00    LDD    #$0500
7F62: 06          FCB    $06
7F63: 40 07 00    LDD    #$0700
7F66: 05          FCB    $05
7F67: 10 04       LDA    #$04
7F69: 00          FCB    $00
7F6A: 01          FCB    $01
7F6B: 01          FCB    $01
7F6C: 05          FCB    $05
7F6D: 11 01       LDB    #$01
7F6F: 01          FCB    $01
7F70: 04          FCB    $04
7F71: 09 04 19    LEAY   #$19,?
7F74: 05          FCB    $05
7F75: 09 04 19    LEAY   #$19,?
7F78: 06          FCB    $06
7F79: 09 04 19    LEAY   #$19,?
7F7C: 05          FCB    $05
7F7D: 09 04 19    LEAY   #$19,?
7F80: 05          FCB    $05
7F81: 09 05 19 02 LEAY   #$1902,?
7F85: 09 02       LEAY   ,-?
7F87: 01          FCB    $01
7F88: 01          FCB    $01
7F89: 00          FCB    $00
7F8A: 05          FCB    $05
7F8B: 10 06       LDA    #$06
7F8D: 00          FCB    $00
7F8E: 05          FCB    $05
7F8F: 10 09       LDA    #$09
7F91: 00          FCB    $00
7F92: 05          FCB    $05
7F93: 01          FCB    $01
7F94: 03          FCB    $03
7F95: 09 03       LEAY   ,--?
7F97: 19 13       ADCB   #$13
7F99: 09 01       LEAY   ,?++
7F9B: 19 02       ADCB   #$02
7F9D: 11 05       LDB    #$05
7F9F: 01          FCB    $01
7FA0: 04          FCB    $04
7FA1: 11 05       LDB    #$05
7FA3: 01          FCB    $01
7FA4: 03          FCB    $03
7FA5: 11 03       LDB    #$03
7FA7: 10 06       LDA    #$06
7FA9: 00          FCB    $00
7FAA: 04          FCB    $04
7FAB: 10 06       LDA    #$06
7FAD: 00          FCB    $00
7FAE: 04          FCB    $04
7FAF: 10 06       LDA    #$06
7FB1: 01          FCB    $01
7FB2: 04          FCB    $04
7FB3: 11 07       LDB    #$07
7FB5: 01          FCB    $01
7FB6: 06          FCB    $06
7FB7: 00          FCB    $00
7FB8: 0E 08       PULLS  DP
7FBA: 25 09       ANDB   #$09
7FBC: 04          FCB    $04
7FBD: 01          FCB    $01
7FBE: 14 05       ADDA   #$05
7FC0: 19 04       ADCB   #$04
7FC2: 17 05 03 04 ADDB   #$0304,?
7FC6: 09 06       LEAY   ,?
7FC8: 06          FCB    $06
7FC9: 02          FCB    $02
7FCA: 06          FCB    $06
7FCB: 0A 19       LEAU   [,?++]
7FCD: 02          FCB    $02
7FCE: 03          FCB    $03
7FCF: 00          FCB    $00
7FD0: 04          FCB    $04
7FD1: 10 04       LDA    #$04
7FD3: 00          FCB    $00
7FD4: 04          FCB    $04
7FD5: 10 04       LDA    #$04
7FD7: 00          FCB    $00
7FD8: 05          FCB    $05
7FD9: 10 04       LDA    #$04
7FDB: 00          FCB    $00
7FDC: 04          FCB    $04
7FDD: 10 05       LDA    #$05
7FDF: 00          FCB    $00
7FE0: 04          FCB    $04
7FE1: 10 05       LDA    #$05
7FE3: 00          FCB    $00
7FE4: 04          FCB    $04
7FE5: 10 05       LDA    #$05
7FE7: 00          FCB    $00
7FE8: 01          FCB    $01
7FE9: 10 FE       LDA    #$FE
7FEB: 00          FCB    $00
7FEC: FF          FCB    $FF
7FED: 00          FCB    $00
7FEE: FF          FCB    $FF
7FEF: 00          FCB    $00
7FF0: FF          FCB    $FF
7FF1: 00          FCB    $00
7FF2: FF          FCB    $FF
7FF3: 00          FCB    $00
7FF4: FF          FCB    $FF
7FF5: 00          FCB    $00
7FF6: FF          FCB    $FF
7FF7: 00          FCB    $00
7FF8: FF          FCB    $FF
7FF9: 00          FCB    $00
7FFA: FF          FCB    $FF
7FFB: 00          FCB    $00
7FFC: FF          FCB    $FF
7FFD: 00          FCB    $00
7FFE: F9          FCB    $F9
7FFF: 00          FCB    $00
