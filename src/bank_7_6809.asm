6000: 11 01       LDB    #$01
6002: 3B 07 05 2F STB    $052F
6006: 34 12       CMPA   #$12
6008: 63 0F       BNE    $6019
600A: 40 00 FF    LDD    #$00FF
600D: 3A 24 D8    STA    #$-28,X
6010: 3B 24 DA    STB    #$-26,X
6013: 81          CLRB
6014: 58 24 DB    STD    #$-25,X
6017: 10 12       LDA    #$12
6019: 13 C4 D4    LDB    <$D4
601C: 35 09       CMPB   #$09
601E: 73 60       BEQ    $6080
6020: 46 7E EC    LDU    #$7EEC
6023: 9C          ASLA
6024: A8 D8       JMP    [A,U]
6026: 40 1C 90    LDD    #$1C90
6029: 3A 24 C2    STA    #$-3E,X
602C: 3B 24 CE    STB    #$-32,X
602F: 10 78       LDA    #$78
6031: 60 45       BRA    $6078
6033: 40 13 00    LDD    #$1300
6036: 3A 24 C2    STA    #$-3E,X
6039: 3B 24 C7    STB    #$-39,X
603C: 10 4D       LDA    #$4D
603E: 60 38       BRA    $6078
6040: 82 24 C7    CLR    #$-39,X
6043: 10 13       LDA    #$13
6045: 3A 24 C2    STA    #$-3E,X
6048: 10 25       LDA    #$25
604A: 60 2C       BRA    $6078
604C: 8E 24 CB    DEC    #$-35,X
604F: 40 48 10    LDD    #$4810
6052: 3B 24 C2    STB    #$-3E,X
6055: 60 21       BRA    $6078
6057: 40 16 00    LDD    #$1600
605A: 58 24 C2    STD    #$-3E,X
605D: 10 03       LDA    #$03
605F: 58 24 C4    STD    #$-3C,X
6062: 3B 24 C7    STB    #$-39,X
6065: 10 57       LDA    #$57
6067: 13 24 F4    LDB    #$-0C,X
606A: 35 4F       CMPB   #$4F
606C: 73 05       BEQ    $6073
606E: 8E 24 C9    DEC    #$-37,X
6071: 14 16       ADDA   #$16
6073: 3A 24 C6    STA    #$-3A,X
6076: 14 17       ADDA   #$17
6078: 3A 24 ED    STA    #$-13,X
607B: 10 03       LDA    #$03
607D: 3A 24 FC    STA    #$-04,X
6080: 8F          RTS
6081: 42 7F 14    LDX    #$7F14
6084: 12 34 33    LDA    #$33,Y
6087: 9C          ASLA
6088: A8 A8       JMP    [A,X]
608A: 12 34 2D    LDA    #$2D,Y
608D: 34 74       CMPA   #$74
608F: 71 13       BLS    $60A4
6091: 40 08 F0    LDD    #$08F0
6094: 57 07 05 57 SUBD   $0557
6098: 34 02       CMPA   #$02
609A: 62 07       BCC    $60A3
609C: 58 34 08    STD    #$08,Y
609F: 35 68       CMPB   #$68
60A1: 73 01       BEQ    $60A4
60A3: 8F          RTS
60A4: 8E 34 2D    DEC    #$2D,Y
60A7: 12 34 2D    LDA    #$2D,Y
60AA: 63 03       BNE    $60AF
60AC: 3A 34 3C    STA    #$3C,Y
60AF: 34 14       CMPA   #$14
60B1: 63 F0       BNE    $60A3
60B3: 40 10 FF    LDD    #$10FF
60B6: 58 34 02    STD    #$02,Y
60B9: 40 FF 80    LDD    #$FF80
60BC: 58 34 10    STD    #$10,Y
60BF: 8F          RTS
60C0: 12 07 16 37 LDA    $1637
60C4: 63 1F       BNE    $60E5
60C6: 12 34 2D    LDA    #$2D,Y
60C9: 34 4D       CMPA   #$4D
60CB: 63 0F       BNE    $60DC
60CD: 8B 34 07    INC    #$07,Y
60D0: 40 10 FF    LDD    #$10FF
60D3: 58 34 02    STD    #$02,Y
60D6: 40 FF 80    LDD    #$FF80
60D9: 58 34 10    STD    #$10,Y
60DC: 8E 34 2D    DEC    #$2D,Y
60DF: 63 03       BNE    $60E4
60E1: 82 34 3C    CLR    #$3C,Y
60E4: 8F          RTS
60E5: 41 07 05 52 LDD    $0552
60E9: 4A 03 81    CMPD   #$0381
60EC: 61 F6       BHI    $60E4
60EE: 40 01 B0    LDD    #$01B0
60F1: 58 34 08    STD    #$08,Y
60F4: 8F          RTS
60F5: 12 34 2D    LDA    #$2D,Y
60F8: 34 25       CMPA   #$25
60FA: 63 15       BNE    $6111
60FC: 40 00 B8    LDD    #$00B8
60FF: 58 34 08    STD    #$08,Y
6102: 10 2E       LDA    #$2E
6104: 3A 34 15    STA    #$15,Y
6107: 12 07 0B D2 LDA    $0BD2
610B: 3A 34 12    STA    #$12,Y
610E: 73 01       BEQ    $6111
6110: 8F          RTS
6111: 8E 34 2D    DEC    #$2D,Y
6114: 12 34 2D    LDA    #$2D,Y
6117: 63 03       BNE    $611C
6119: 3A 34 3C    STA    #$3C,Y
611C: 34 24       CMPA   #$24
611E: 73 93       BEQ    $60B3
6120: 8F          RTS
6121: 8E 34 2D    DEC    #$2D,Y
6124: 12 34 2D    LDA    #$2D,Y
6127: 34 18       CMPA   #$18
6129: 61 12       BHI    $613D
612B: 8B 34 2D    INC    #$2D,Y
612E: 13 34 02    LDB    #$02,Y
6131: 35 13       CMPB   #$13
6133: 62 08       BCC    $613D
6135: 3A 34 2D    STA    #$2D,Y
6138: 63 04       BNE    $613E
613A: 3A 34 3C    STA    #$3C,Y
613D: 8F          RTS
613E: 42 7F 1F    LDX    #$7F1F
6141: 12 A0       LDA    A,X
6143: 11 FF       LDB    #$FF
6145: 58 34 02    STD    #$02,Y
6148: 82 34 0B    CLR    #$0B,Y
614B: 8F          RTS
614C: 8E 34 2D    DEC    #$2D,Y
614F: 12 34 2D    LDA    #$2D,Y
6152: 63 03       BNE    $6157
6154: 3A 34 3C    STA    #$3C,Y
6157: 34 16       CMPA   #$16
6159: 63 06       BNE    $6161
615B: 11 18       LDB    #$18
615D: 3B 07 0B C6 STB    $0BC6
6161: 34 07       CMPA   #$07
6163: 63 0F       BNE    $6174
6165: 8B 34 07    INC    #$07,Y
6168: 40 FF 4B    LDD    #$FF4B
616B: 58 34 0B    STD    #$0B,Y
616E: 40 FF A6    LDD    #$FFA6
6171: 58 34 10    STD    #$10,Y
6174: 8F          RTS
6175: 42 7F 26    LDX    #$7F26
6178: 9C          ASLA
6179: A8 A8       JMP    [A,X]
617B: 13 34 02    LDB    #$02,Y
617E: 35 12       CMPB   #$12
6180: 63 6E       BNE    $61F0
6182: 42 7F 5C    LDX    #$7F5C
6185: 13 34 05    LDB    #$05,Y
6188: 9D          ASLB
6189: B0          ABX
618A: 68 00 B7    LBRA   $6244
618D: 12 34 18    LDA    #$18,Y
6190: 63 06       BNE    $6198
6192: 40 08 00    LDD    #$0800
6195: 58 34 18    STD    #$18,Y
6198: 8E 34 19    DEC    #$19,Y
619B: 13 34 19    LDB    #$19,Y
619E: 25 3F       ANDB   #$3F
61A0: 63 0D       BNE    $61AF
61A2: 8E 34 1A    DEC    #$1A,Y
61A5: 8E 34 18    DEC    #$18,Y
61A8: 34 02       CMPA   #$02
61AA: 61 03       BHI    $61AF
61AC: 3A 34 18    STA    #$18,Y
61AF: 36 34 06    CMPA   #$06,Y
61B2: 62 03       BCC    $61B7
61B4: 3A 34 06    STA    #$06,Y
61B7: 34 02       CMPA   #$02
61B9: 61 20       BHI    $61DB
61BB: 12 C4 11    LDA    <$11
61BE: 2E 34 3D    EORA   #$3D,Y
61C1: 24 7F       ANDA   #$7F
61C3: 73 2C       BEQ    $61F1
61C5: 12 34 1A    LDA    #$1A,Y
61C8: 13 34 20    LDB    #$20,Y
61CB: B3          MUL
61CC: 36 C4 B9    CMPA   <$B9
61CF: 71 20       BLS    $61F1
61D1: 3F 90       TFR    A,B
61D3: 80          CLRA
61D4: 9D          ASLB
61D5: A0          ROLA
61D6: 4B C4 B6    CMPD   <$B6
61D9: 71 16       BLS    $61F1
61DB: 12 34 02    LDA    #$02,Y
61DE: 34 14       CMPA   #$14
61E0: 61 05       BHI    $61E7
61E2: 40 7F 00    LDD    #$7F00
61E5: 60 06       BRA    $61ED
61E7: 42 7F 3C    LDX    #$7F3C
61EA: 9C          ASLA
61EB: 41 A0       LDD    A,X
61ED: 58 34 30    STD    #$30,Y
61F0: 8F          RTS
61F1: 40 13 FF    LDD    #$13FF
61F4: 58 34 02    STD    #$02,Y
61F7: 80          CLRA
61F8: 3A 34 35    STA    #$35,Y
61FB: 3A 34 18    STA    #$18,Y
61FE: 3A 34 19    STA    #$19,Y
6201: 11 50       LDB    #$50
6203: 1F 34 20    SUBB   #$20,Y
6206: 9D          ASLB
6207: 9D          ASLB
6208: A0          ROLA
6209: 9D          ASLB
620A: A0          ROLA
620B: 58 34 1B    STD    #$1B,Y
620E: 10 10       LDA    #$10
6210: 3A 34 22    STA    #$22,Y
6213: 8F          RTS
6214: 12 34 02    LDA    #$02,Y
6217: 34 14       CMPA   #$14
6219: 63 19       BNE    $6234
621B: 41 34 05    LDD    #$05,Y
621E: 4A 05 01    CMPD   #$0501
6221: 63 11       BNE    $6234
6223: 12 C4 11    LDA    <$11
6226: 24 7F       ANDA   #$7F
6228: 36 34 20    CMPA   #$20,Y
622B: 71 38       BLS    $6265
622D: 40 04 10    LDD    #$0410
6230: 58 34 05    STD    #$05,Y
6233: 8F          RTS
6234: 42 7F 4E    LDX    #$7F4E
6237: 12 34 02    LDA    #$02,Y
623A: 73 29       BEQ    $6265
623C: 9C          ASLA
623D: 43 A0       LDX    A,X
623F: 13 34 05    LDB    #$05,Y
6242: 9D          ASLB
6243: B0          ABX
6244: 12 26       LDA    ,X
6246: 3A 34 30    STA    #$30,Y
6249: 13 34 31    LDB    #$31,Y
624C: 12 24 01    LDA    #$01,X
624F: 65 09       BPL    $625A
6251: 1D 08       SUBB   #$08
6253: 37 24 01    CMPB   #$01,X
6256: 66 0A       BGE    $6262
6258: 60 07       BRA    $6261
625A: 15 08       ADDB   #$08
625C: 37 24 01    CMPB   #$01,X
625F: 71 01       BLS    $6262
6261: 81          CLRB
6262: 3B 34 31    STB    #$31,Y
6265: 8F          RTS
6266: 12 34 2A    LDA    #$2A,Y
6269: 65 0B       BPL    $6276
626B: 12 34 38    LDA    #$38,Y
626E: 2C 03       EORA   #$03
6270: 16 34 31    ADDA   #$31,Y
6273: 3A 34 31    STA    #$31,Y
6276: 8F          RTS
6277: 42 7F 68    LDX    #$7F68
627A: 12 34 02    LDA    #$02,Y
627D: 73 18       BEQ    $6297
627F: 9C          ASLA
6280: 43 A0       LDX    A,X
6282: 13 34 05    LDB    #$05,Y
6285: 9D          ASLB
6286: B0          ABX
6287: 12 26       LDA    ,X
6289: 13 34 31    LDB    #$31,Y
628C: 15 08       ADDB   #$08
628E: 37 24 01    CMPB   #$01,X
6291: 71 01       BLS    $6294
6293: 81          CLRB
6294: 58 34 30    STD    #$30,Y
6297: 8F          RTS
6298: 12 34 2A    LDA    #$2A,Y
629B: 65 FA       BPL    $6297
629D: 42 7F 98    LDX    #$7F98
62A0: 60 D8       BRA    $627A
62A2: 42 7F AE    LDX    #$7FAE
62A5: 13 34 2A    LDB    #$2A,Y
62A8: 2F 34 2B    EORB   #$2B,Y
62AB: 65 EA       BPL    $6297
62AD: 13 34 02    LDB    #$02,Y
62B0: 73 E5       BEQ    $6297
62B2: 9D          ASLB
62B3: B0          ABX
62B4: 60 D1       BRA    $6287
62B6: 42 7F B6    LDX    #$7FB6
62B9: AA EA       BSR    $62A5
62BB: 12 34 02    LDA    #$02,Y
62BE: 73 0F       BEQ    $62CF
62C0: 1C 13       SUBA   #$13
62C2: 9C          ASLA
62C3: 9C          ASLA
62C4: 9C          ASLA
62C5: 14 08       ADDA   #$08
62C7: 36 34 31    CMPA   #$31,Y
62CA: 71 03       BLS    $62CF
62CC: 3A 34 31    STA    #$31,Y
62CF: 8F          RTS
62D0: 12 34 02    LDA    #$02,Y
62D3: 34 15       CMPA   #$15
62D5: 73 F8       BEQ    $62CF
62D7: 12 34 2A    LDA    #$2A,Y
62DA: 2E 34 2B    EORA   #$2B,Y
62DD: 65 F0       BPL    $62CF
62DF: 42 7F BA    LDX    #$7FBA
62E2: 60 96       BRA    $627A
62E4: 12 34 02    LDA    #$02,Y
62E7: 73 E6       BEQ    $62CF
62E9: 42 7F F0    LDX    #$7FF0
62EC: 68 FF 50    LBRA   $623F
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
6305: FF          FCB    $FF
6306: FF          FCB    $FF
6307: FF          FCB    $FF
6308: FF          FCB    $FF
6309: FF          FCB    $FF
630A: FF          FCB    $FF
630B: FF          FCB    $FF
630C: FF          FCB    $FF
630D: FF          FCB    $FF
630E: FF          FCB    $FF
630F: FF          FCB    $FF
6310: FF          FCB    $FF
6311: FF          FCB    $FF
6312: FF          FCB    $FF
6313: FF          FCB    $FF
6314: FF          FCB    $FF
6315: FF          FCB    $FF
6316: FF          FCB    $FF
6317: FF          FCB    $FF
6318: FF          FCB    $FF
6319: FF          FCB    $FF
631A: FF          FCB    $FF
631B: FF          FCB    $FF
631C: FF          FCB    $FF
631D: FF          FCB    $FF
631E: FF          FCB    $FF
631F: FF          FCB    $FF
6320: FF          FCB    $FF
6321: FF          FCB    $FF
6322: FF          FCB    $FF
6323: FF          FCB    $FF
6324: FF          FCB    $FF
6325: FF          FCB    $FF
6326: FF          FCB    $FF
6327: FF          FCB    $FF
6328: FF          FCB    $FF
6329: FF          FCB    $FF
632A: FF          FCB    $FF
632B: FF          FCB    $FF
632C: FF          FCB    $FF
632D: FF          FCB    $FF
632E: FF          FCB    $FF
632F: FF          FCB    $FF
6330: FF          FCB    $FF
6331: FF          FCB    $FF
6332: FF          FCB    $FF
6333: FF          FCB    $FF
6334: FF          FCB    $FF
6335: FF          FCB    $FF
6336: FF          FCB    $FF
6337: FF          FCB    $FF
6338: FF          FCB    $FF
6339: FF          FCB    $FF
633A: FF          FCB    $FF
633B: FF          FCB    $FF
633C: FF          FCB    $FF
633D: FF          FCB    $FF
633E: FF          FCB    $FF
633F: FF          FCB    $FF
6340: FF          FCB    $FF
6341: FF          FCB    $FF
6342: FF          FCB    $FF
6343: FF          FCB    $FF
6344: FF          FCB    $FF
6345: FF          FCB    $FF
6346: FF          FCB    $FF
6347: FF          FCB    $FF
6348: FF          FCB    $FF
6349: FF          FCB    $FF
634A: FF          FCB    $FF
634B: FF          FCB    $FF
634C: FF          FCB    $FF
634D: FF          FCB    $FF
634E: FF          FCB    $FF
634F: FF          FCB    $FF
6350: FF          FCB    $FF
6351: FF          FCB    $FF
6352: FF          FCB    $FF
6353: FF          FCB    $FF
6354: FF          FCB    $FF
6355: FF          FCB    $FF
6356: FF          FCB    $FF
6357: FF          FCB    $FF
6358: FF          FCB    $FF
6359: FF          FCB    $FF
635A: FF          FCB    $FF
635B: FF          FCB    $FF
635C: FF          FCB    $FF
635D: FF          FCB    $FF
635E: FF          FCB    $FF
635F: FF          FCB    $FF
6360: FF          FCB    $FF
6361: FF          FCB    $FF
6362: FF          FCB    $FF
6363: FF          FCB    $FF
6364: FF          FCB    $FF
6365: FF          FCB    $FF
6366: FF          FCB    $FF
6367: FF          FCB    $FF
6368: FF          FCB    $FF
6369: FF          FCB    $FF
636A: FF          FCB    $FF
636B: FF          FCB    $FF
636C: FF          FCB    $FF
636D: FF          FCB    $FF
636E: FF          FCB    $FF
636F: FF          FCB    $FF
6370: FF          FCB    $FF
6371: FF          FCB    $FF
6372: FF          FCB    $FF
6373: FF          FCB    $FF
6374: FF          FCB    $FF
6375: FF          FCB    $FF
6376: FF          FCB    $FF
6377: FF          FCB    $FF
6378: FF          FCB    $FF
6379: FF          FCB    $FF
637A: FF          FCB    $FF
637B: FF          FCB    $FF
637C: FF          FCB    $FF
637D: FF          FCB    $FF
637E: FF          FCB    $FF
637F: FF          FCB    $FF
6380: FF          FCB    $FF
6381: FF          FCB    $FF
6382: FF          FCB    $FF
6383: FF          FCB    $FF
6384: FF          FCB    $FF
6385: FF          FCB    $FF
6386: FF          FCB    $FF
6387: FF          FCB    $FF
6388: FF          FCB    $FF
6389: FF          FCB    $FF
638A: FF          FCB    $FF
638B: FF          FCB    $FF
638C: FF          FCB    $FF
638D: FF          FCB    $FF
638E: FF          FCB    $FF
638F: FF          FCB    $FF
6390: FF          FCB    $FF
6391: FF          FCB    $FF
6392: FF          FCB    $FF
6393: FF          FCB    $FF
6394: FF          FCB    $FF
6395: FF          FCB    $FF
6396: FF          FCB    $FF
6397: FF          FCB    $FF
6398: FF          FCB    $FF
6399: FF          FCB    $FF
639A: FF          FCB    $FF
639B: FF          FCB    $FF
639C: FF          FCB    $FF
639D: FF          FCB    $FF
639E: FF          FCB    $FF
639F: FF          FCB    $FF
63A0: FF          FCB    $FF
63A1: FF          FCB    $FF
63A2: FF          FCB    $FF
63A3: FF          FCB    $FF
63A4: FF          FCB    $FF
63A5: FF          FCB    $FF
63A6: FF          FCB    $FF
63A7: FF          FCB    $FF
63A8: FF          FCB    $FF
63A9: FF          FCB    $FF
63AA: FF          FCB    $FF
63AB: FF          FCB    $FF
63AC: FF          FCB    $FF
63AD: FF          FCB    $FF
63AE: FF          FCB    $FF
63AF: FF          FCB    $FF
63B0: FF          FCB    $FF
63B1: FF          FCB    $FF
63B2: FF          FCB    $FF
63B3: FF          FCB    $FF
63B4: FF          FCB    $FF
63B5: FF          FCB    $FF
63B6: FF          FCB    $FF
63B7: FF          FCB    $FF
63B8: FF          FCB    $FF
63B9: FF          FCB    $FF
63BA: FF          FCB    $FF
63BB: FF          FCB    $FF
63BC: FF          FCB    $FF
63BD: FF          FCB    $FF
63BE: FF          FCB    $FF
63BF: FF          FCB    $FF
63C0: FF          FCB    $FF
63C1: FF          FCB    $FF
63C2: FF          FCB    $FF
63C3: FF          FCB    $FF
63C4: FF          FCB    $FF
63C5: FF          FCB    $FF
63C6: FF          FCB    $FF
63C7: FF          FCB    $FF
63C8: FF          FCB    $FF
63C9: FF          FCB    $FF
63CA: FF          FCB    $FF
63CB: FF          FCB    $FF
63CC: FF          FCB    $FF
63CD: FF          FCB    $FF
63CE: FF          FCB    $FF
63CF: FF          FCB    $FF
63D0: FF          FCB    $FF
63D1: FF          FCB    $FF
63D2: FF          FCB    $FF
63D3: FF          FCB    $FF
63D4: FF          FCB    $FF
63D5: FF          FCB    $FF
63D6: FF          FCB    $FF
63D7: FF          FCB    $FF
63D8: FF          FCB    $FF
63D9: FF          FCB    $FF
63DA: FF          FCB    $FF
63DB: FF          FCB    $FF
63DC: FF          FCB    $FF
63DD: FF          FCB    $FF
63DE: FF          FCB    $FF
63DF: FF          FCB    $FF
63E0: FF          FCB    $FF
63E1: FF          FCB    $FF
63E2: FF          FCB    $FF
63E3: FF          FCB    $FF
63E4: FF          FCB    $FF
63E5: FF          FCB    $FF
63E6: FF          FCB    $FF
63E7: FF          FCB    $FF
63E8: FF          FCB    $FF
63E9: FF          FCB    $FF
63EA: FF          FCB    $FF
63EB: FF          FCB    $FF
63EC: FF          FCB    $FF
63ED: FF          FCB    $FF
63EE: FF          FCB    $FF
63EF: FF          FCB    $FF
63F0: FF          FCB    $FF
63F1: FF          FCB    $FF
63F2: FF          FCB    $FF
63F3: FF          FCB    $FF
63F4: FF          FCB    $FF
63F5: FF          FCB    $FF
63F6: FF          FCB    $FF
63F7: FF          FCB    $FF
63F8: FF          FCB    $FF
63F9: FF          FCB    $FF
63FA: FF          FCB    $FF
63FB: FF          FCB    $FF
63FC: FF          FCB    $FF
63FD: FF          FCB    $FF
63FE: FF          FCB    $FF
63FF: FF          FCB    $FF
6400: FF          FCB    $FF
6401: FF          FCB    $FF
6402: FF          FCB    $FF
6403: FF          FCB    $FF
6404: FF          FCB    $FF
6405: FF          FCB    $FF
6406: FF          FCB    $FF
6407: FF          FCB    $FF
6408: FF          FCB    $FF
6409: FF          FCB    $FF
640A: FF          FCB    $FF
640B: FF          FCB    $FF
640C: FF          FCB    $FF
640D: FF          FCB    $FF
640E: FF          FCB    $FF
640F: FF          FCB    $FF
6410: FF          FCB    $FF
6411: FF          FCB    $FF
6412: FF          FCB    $FF
6413: FF          FCB    $FF
6414: FF          FCB    $FF
6415: FF          FCB    $FF
6416: FF          FCB    $FF
6417: FF          FCB    $FF
6418: FF          FCB    $FF
6419: FF          FCB    $FF
641A: FF          FCB    $FF
641B: FF          FCB    $FF
641C: FF          FCB    $FF
641D: FF          FCB    $FF
641E: FF          FCB    $FF
641F: FF          FCB    $FF
6420: FF          FCB    $FF
6421: FF          FCB    $FF
6422: FF          FCB    $FF
6423: FF          FCB    $FF
6424: FF          FCB    $FF
6425: FF          FCB    $FF
6426: FF          FCB    $FF
6427: FF          FCB    $FF
6428: FF          FCB    $FF
6429: FF          FCB    $FF
642A: FF          FCB    $FF
642B: FF          FCB    $FF
642C: FF          FCB    $FF
642D: FF          FCB    $FF
642E: FF          FCB    $FF
642F: FF          FCB    $FF
6430: FF          FCB    $FF
6431: FF          FCB    $FF
6432: FF          FCB    $FF
6433: FF          FCB    $FF
6434: FF          FCB    $FF
6435: FF          FCB    $FF
6436: FF          FCB    $FF
6437: FF          FCB    $FF
6438: FF          FCB    $FF
6439: FF          FCB    $FF
643A: FF          FCB    $FF
643B: FF          FCB    $FF
643C: FF          FCB    $FF
643D: FF          FCB    $FF
643E: FF          FCB    $FF
643F: FF          FCB    $FF
6440: FF          FCB    $FF
6441: FF          FCB    $FF
6442: FF          FCB    $FF
6443: FF          FCB    $FF
6444: FF          FCB    $FF
6445: FF          FCB    $FF
6446: FF          FCB    $FF
6447: FF          FCB    $FF
6448: FF          FCB    $FF
6449: FF          FCB    $FF
644A: FF          FCB    $FF
644B: FF          FCB    $FF
644C: FF          FCB    $FF
644D: FF          FCB    $FF
644E: FF          FCB    $FF
644F: FF          FCB    $FF
6450: FF          FCB    $FF
6451: FF          FCB    $FF
6452: FF          FCB    $FF
6453: FF          FCB    $FF
6454: FF          FCB    $FF
6455: FF          FCB    $FF
6456: FF          FCB    $FF
6457: FF          FCB    $FF
6458: FF          FCB    $FF
6459: FF          FCB    $FF
645A: FF          FCB    $FF
645B: FF          FCB    $FF
645C: FF          FCB    $FF
645D: FF          FCB    $FF
645E: FF          FCB    $FF
645F: FF          FCB    $FF
6460: FF          FCB    $FF
6461: FF          FCB    $FF
6462: FF          FCB    $FF
6463: FF          FCB    $FF
6464: FF          FCB    $FF
6465: FF          FCB    $FF
6466: FF          FCB    $FF
6467: FF          FCB    $FF
6468: FF          FCB    $FF
6469: FF          FCB    $FF
646A: FF          FCB    $FF
646B: FF          FCB    $FF
646C: FF          FCB    $FF
646D: FF          FCB    $FF
646E: FF          FCB    $FF
646F: FF          FCB    $FF
6470: FF          FCB    $FF
6471: FF          FCB    $FF
6472: FF          FCB    $FF
6473: FF          FCB    $FF
6474: FF          FCB    $FF
6475: FF          FCB    $FF
6476: FF          FCB    $FF
6477: FF          FCB    $FF
6478: FF          FCB    $FF
6479: FF          FCB    $FF
647A: FF          FCB    $FF
647B: FF          FCB    $FF
647C: FF          FCB    $FF
647D: FF          FCB    $FF
647E: FF          FCB    $FF
647F: FF          FCB    $FF
6480: FF          FCB    $FF
6481: FF          FCB    $FF
6482: FF          FCB    $FF
6483: FF          FCB    $FF
6484: FF          FCB    $FF
6485: FF          FCB    $FF
6486: FF          FCB    $FF
6487: FF          FCB    $FF
6488: FF          FCB    $FF
6489: FF          FCB    $FF
648A: FF          FCB    $FF
648B: FF          FCB    $FF
648C: FF          FCB    $FF
648D: FF          FCB    $FF
648E: FF          FCB    $FF
648F: FF          FCB    $FF
6490: FF          FCB    $FF
6491: FF          FCB    $FF
6492: FF          FCB    $FF
6493: FF          FCB    $FF
6494: FF          FCB    $FF
6495: FF          FCB    $FF
6496: FF          FCB    $FF
6497: FF          FCB    $FF
6498: FF          FCB    $FF
6499: FF          FCB    $FF
649A: FF          FCB    $FF
649B: FF          FCB    $FF
649C: FF          FCB    $FF
649D: FF          FCB    $FF
649E: FF          FCB    $FF
649F: FF          FCB    $FF
64A0: FF          FCB    $FF
64A1: FF          FCB    $FF
64A2: FF          FCB    $FF
64A3: FF          FCB    $FF
64A4: FF          FCB    $FF
64A5: FF          FCB    $FF
64A6: FF          FCB    $FF
64A7: FF          FCB    $FF
64A8: FF          FCB    $FF
64A9: FF          FCB    $FF
64AA: FF          FCB    $FF
64AB: FF          FCB    $FF
64AC: FF          FCB    $FF
64AD: FF          FCB    $FF
64AE: FF          FCB    $FF
64AF: FF          FCB    $FF
64B0: FF          FCB    $FF
64B1: FF          FCB    $FF
64B2: FF          FCB    $FF
64B3: FF          FCB    $FF
64B4: FF          FCB    $FF
64B5: FF          FCB    $FF
64B6: FF          FCB    $FF
64B7: FF          FCB    $FF
64B8: FF          FCB    $FF
64B9: FF          FCB    $FF
64BA: FF          FCB    $FF
64BB: FF          FCB    $FF
64BC: 01          FCB    $01
64BD: 01          FCB    $01
64BE: A1          ROLB
64BF: 30 05       ORA    #$05
64C1: 06          FCB    $06
64C2: 03          FCB    $03
64C3: 01          FCB    $01
64C4: A1          ROLB
64C5: 30 05       ORA    #$05
64C7: 06          FCB    $06
64C8: 03          FCB    $03
64C9: 01          FCB    $01
64CA: F0          FCB    $F0
64CB: 30 1A       ORA    #$1A
64CD: 06          FCB    $06
64CE: 02          FCB    $02
64CF: 02          FCB    $02
64D0: 10 30       LDA    #$30
64D2: 06          FCB    $06
64D3: 08 01       LEAX   ,?++
64D5: 02          FCB    $02
64D6: F0          FCB    $F0
64D7: 30 06       ORA    #$06
64D9: 08 01       LEAX   ,?++
64DB: 03          FCB    $03
64DC: 50 30 05    CMPU   #$3005
64DF: 06          FCB    $06
64E0: 02          FCB    $02
64E1: 03          FCB    $03
64E2: 51 30       CMPU   ,Y+
64E4: 05          FCB    $05
64E5: 06          FCB    $06
64E6: 01          FCB    $01
64E7: 03          FCB    $03
64E8: 80          CLRA
64E9: 30 0A       ORA    #$0A
64EB: 09 03       LEAY   ,--?
64ED: 03          FCB    $03
64EE: 80          CLRA
64EF: 30 06       ORA    #$06
64F1: 08 01       LEAX   ,?++
64F3: 04          FCB    $04
64F4: 10 30       LDA    #$30
64F6: 1A 06       ADCA   ,?
64F8: 02          FCB    $02
64F9: 04          FCB    $04
64FA: 11 30       LDB    #$30
64FC: 06          FCB    $06
64FD: 08 03       LEAX   ,--?
64FF: 04          FCB    $04
6500: 10 30       LDA    #$30
6502: 05          FCB    $05
6503: 06          FCB    $06
6504: 04          FCB    $04
6505: 04          FCB    $04
6506: 60 30       BRA    $6538
6508: 0A 09       LEAU   [,?++]
650A: 05          FCB    $05
650B: 04          FCB    $04
650C: 70 30       BRN    $653E
650E: 0A 03       LEAU   ,--?
6510: 01          FCB    $01
6511: 04          FCB    $04
6512: B1          DAA
6513: 30 07       ORA    #$07
6515: 07          FCB    $07
6516: 02          FCB    $02
6517: 05          FCB    $05
6518: 10 30       LDA    #$30
651A: 05          FCB    $05
651B: 06          FCB    $06
651C: 03          FCB    $03
651D: 05          FCB    $05
651E: 11 30       LDB    #$30
6520: 1A 06       ADCA   ,?
6522: 01          FCB    $01
6523: 05          FCB    $05
6524: 11 30       LDB    #$30
6526: 06          FCB    $06
6527: 08 01       LEAX   ,?++
6529: 05          FCB    $05
652A: 50 30 0A    CMPU   #$300A
652D: 09 03       LEAY   ,--?
652F: 05          FCB    $05
6530: 50 30 06    CMPU   #$3006
6533: 08 04 05    LEAX   #$05,?
6536: 50 30 0A    CMPU   #$300A
6539: 09 00       LEAY   ,?+
653B: 01          FCB    $01
653C: 01          FCB    $01
653D: B8 3C       LSRDI  #$3C
653F: 0A 09       LEAU   [,?++]
6541: 03          FCB    $03
6542: 01          FCB    $01
6543: C0 3C       ROLDI  #$3C
6545: 05          FCB    $05
6546: 07          FCB    $07
6547: 01          FCB    $01
6548: 01          FCB    $01
6549: D0          BSETW  D,X,U
654A: 3C 07       ANDCC  #$07
654C: 06          FCB    $06
654D: 01          FCB    $01
654E: 01          FCB    $01
654F: F0          FCB    $F0
6550: 3C 1A       ANDCC  #$1A
6552: 07          FCB    $07
6553: 01          FCB    $01
6554: 02          FCB    $02
6555: 60 3C       BRA    $6593
6557: 05          FCB    $05
6558: 07          FCB    $07
6559: 01          FCB    $01
655A: 02          FCB    $02
655B: 70 30       BRN    $658D
655D: 0A 09       LEAU   [,?++]
655F: 02          FCB    $02
6560: 02          FCB    $02
6561: 90          TSTA
6562: 3C 05       ANDCC  #$05
6564: 07          FCB    $07
6565: 02          FCB    $02
6566: 02          FCB    $02
6567: B0          ABX
6568: 3C 07       ANDCC  #$07
656A: 06          FCB    $06
656B: 01          FCB    $01
656C: 02          FCB    $02
656D: F0          FCB    $F0
656E: 3C 0B       ANDCC  #$0B
6570: 0B 01       LEAS   ,?++
6572: 02          FCB    $02
6573: F2          FCB    $F2
6574: 3C 07       ANDCC  #$07
6576: 06          FCB    $06
6577: 03          FCB    $03
6578: 03          FCB    $03
6579: 70 3C       BRN    $65B7
657B: 07          FCB    $07
657C: 06          FCB    $06
657D: 01          FCB    $01
657E: 03          FCB    $03
657F: 71 3C       BLS    $65BD
6581: 05          FCB    $05
6582: 07          FCB    $07
6583: 01          FCB    $01
6584: 03          FCB    $03
6585: F0          FCB    $F0
6586: 3C 0B       ANDCC  #$0B
6588: 0B 03       LEAS   ,--?
658A: 03          FCB    $03
658B: F2          FCB    $F2
658C: 3C 0A       ANDCC  #$0A
658E: 09 01       LEAY   ,?++
6590: 03          FCB    $03
6591: F0          FCB    $F0
6592: 3C 07       ANDCC  #$07
6594: 06          FCB    $06
6595: 04          FCB    $04
6596: 04          FCB    $04
6597: 00          FCB    $00
6598: 3C 0B       ANDCC  #$0B
659A: 0B 05 04 20 LEAS   #$0420,?
659E: 3C 09       ANDCC  #$09
65A0: 0A 02       LEAU   ,-?
65A2: 04          FCB    $04
65A3: 30 3C       ORA    #$3C
65A5: 07          FCB    $07
65A6: 06          FCB    $06
65A7: 03          FCB    $03
65A8: 04          FCB    $04
65A9: 30 3C       ORA    #$3C
65AB: 07          FCB    $07
65AC: 06          FCB    $06
65AD: 01          FCB    $01
65AE: 04          FCB    $04
65AF: 30 3C       ORA    #$3C
65B1: 09 0A       LEAY   [,-?]
65B3: 01          FCB    $01
65B4: 04          FCB    $04
65B5: 32 3C 05    ORA    [#$05,Y]
65B8: 07          FCB    $07
65B9: 02          FCB    $02
65BA: 04          FCB    $04
65BB: 90          TSTA
65BC: 3C 05       ANDCC  #$05
65BE: 07          FCB    $07
65BF: 01          FCB    $01
65C0: 04          FCB    $04
65C1: 90          TSTA
65C2: 3C 0A       ANDCC  #$0A
65C4: 09 02       LEAY   ,-?
65C6: 04          FCB    $04
65C7: A0          ROLA
65C8: 3C 07       ANDCC  #$07
65CA: 06          FCB    $06
65CB: 01          FCB    $01
65CC: 04          FCB    $04
65CD: F0          FCB    $F0
65CE: 3C 05       ANDCC  #$05
65D0: 07          FCB    $07
65D1: 04          FCB    $04
65D2: 05          FCB    $05
65D3: 20 3C       SBCA   #$3C
65D5: 0A 09       LEAU   [,?++]
65D7: 01          FCB    $01
65D8: 05          FCB    $05
65D9: 70 3C       BRN    $6617
65DB: 05          FCB    $05
65DC: 07          FCB    $07
65DD: 01          FCB    $01
65DE: 05          FCB    $05
65DF: 70 3C       BRN    $661D
65E1: 1A 07 03 05 ADCA   $0305
65E5: 70 3C       BRN    $6623
65E7: 07          FCB    $07
65E8: 06          FCB    $06
65E9: 03          FCB    $03
65EA: 05          FCB    $05
65EB: 70 3C       BRN    $6629
65ED: 0B 0B       LEAS   [,--?]
65EF: 00          FCB    $00
65F0: 01          FCB    $01
65F1: 01          FCB    $01
65F2: B0          ABX
65F3: 13 07 46 01 LDB    $4601
65F7: 01          FCB    $01
65F8: B0          ABX
65F9: 13 05 47 01 LDB    #$4701,?
65FD: 01          FCB    $01
65FE: B1          DAA
65FF: 87          NEGB
6600: 05          FCB    $05
6601: 47 03       LDU    ,--?
6603: 01          FCB    $01
6604: F0          FCB    $F0
6605: 13 07 46 02 LDB    $4602
6609: 02          FCB    $02
660A: 30 13       ORA    #$13
660C: 1A 47 01 02 ADCA   $0102
6610: 90          TSTA
6611: 13 09       LDB    [,?++]
6613: 4B 03       CMPD   ,--?
6615: 02          FCB    $02
6616: D0          BSETW  D,X,U
6617: 13 05 47 01 LDB    #$4701,?
661B: 02          FCB    $02
661C: D0          BSETW  D,X,U
661D: 13 07 46 01 LDB    $4601
6621: 02          FCB    $02
6622: F0          FCB    $F0
6623: 13 0A       LDB    [,-?]
6625: 43 01       LDX    ,?++
6627: 02          FCB    $02
6628: F2          FCB    $F2
6629: 13 07 46 01 LDB    $4601
662D: 03          FCB    $03
662E: 10 13       LDA    #$13
6630: 1A 47 01 03 ADCA   $0103
6634: 3F 77       TFR    PC,PC
6636: 05          FCB    $05
6637: 47 01       LDU    ,?++
6639: 03          FCB    $03
663A: 40 77 05    LDD    #$7705
663D: 47 01       LDU    ,?++
663F: 03          FCB    $03
6640: 70 13       BRN    $6655
6642: 09 4B       LEAY   [,--?]
6644: 03          FCB    $03
6645: 03          FCB    $03
6646: 90          TSTA
6647: 13 09       LDB    [,?++]
6649: 4B 01       CMPD   ,?++
664B: 03          FCB    $03
664C: D0          BSETW  D,X,U
664D: 18 0D       ADCA   #$0D
664F: 4F 01       CMPY   ,?++
6651: 03          FCB    $03
6652: F0          FCB    $F0
6653: 13 0B       LDB    [,--?]
6655: 4A 01 03    CMPD   #$0103
6658: F8          FCB    $F8
6659: 20 0D       SBCA   #$0D
665B: 4F 01       CMPY   ,?++
665D: 04          FCB    $04
665E: 00          FCB    $00
665F: 30 0D       ORA    #$0D
6661: 4F 01       CMPY   ,?++
6663: 04          FCB    $04
6664: 08 14 0D    LEAX   #$0D,?
6667: 4F 02       CMPY   ,-?
6669: 04          FCB    $04
666A: 30 13       ORA    #$13
666C: 05          FCB    $05
666D: 47 01       LDU    ,?++
666F: 04          FCB    $04
6670: 32 13       ORA    ,--?
6672: 05          FCB    $05
6673: 47 01       LDU    ,?++
6675: 04          FCB    $04
6676: B0          ABX
6677: 13 07 46 01 LDB    $4601
667B: 04          FCB    $04
667C: D0          BSETW  D,X,U
667D: 13 0B       LDB    [,--?]
667F: 4A 02 05    CMPD   #$0205
6682: 50 13 05    CMPU   #$1305
6685: 47 04 05    LDU    #$05,?
6688: 60 13       BRA    $669D
668A: 0A 03       LEAU   ,--?
668C: 05          FCB    $05
668D: 05          FCB    $05
668E: 62 13       BCC    $66A3
6690: 1A 47 02 05 ADCA   $0205
6694: 70 23       BRN    $66B9
6696: 07          FCB    $07
6697: 46 01 05    LDU    #$0105
669A: 70 13       BRN    $66AF
669C: 05          FCB    $05
669D: 47 03       LDU    ,--?
669F: 05          FCB    $05
66A0: 70 23       BRN    $66C5
66A2: 07          FCB    $07
66A3: 46 00 02    LDU    #$0002
66A6: 01          FCB    $01
66A7: B0          ABX
66A8: 20 05       SBCA   #$05
66AA: 46 01 01    LDU    #$0101
66AD: D0          BSETW  D,X,U
66AE: 20 0A       SBCA   #$0A
66B0: 4B 01       CMPD   ,?++
66B2: 01          FCB    $01
66B3: F0          FCB    $F0
66B4: 20 1A       SBCA   #$1A
66B6: 46 01 02    LDU    #$0102
66B9: 40 20 06    LDD    #$2006
66BC: 47 03       LDU    ,--?
66BE: 02          FCB    $02
66BF: 50 20 06    CMPU   #$2006
66C2: 47 01       LDU    ,?++
66C4: 02          FCB    $02
66C5: 60 20       BRA    $66E7
66C7: 05          FCB    $05
66C8: 45 02       LDY    ,-?
66CA: 02          FCB    $02
66CB: 60 20       BRA    $66ED
66CD: 05          FCB    $05
66CE: 46 01 02    LDU    #$0102
66D1: A0          ROLA
66D2: 20 1A       SBCA   #$1A
66D4: 46 01 02    LDU    #$0102
66D7: F1          FCB    $F1
66D8: 20 06       SBCA   #$06
66DA: 47 01       LDU    ,?++
66DC: 03          FCB    $03
66DD: 50 20 0B    CMPU   #$200B
66E0: 49 04 03    LDS    #$03,?
66E3: 60 20       BRA    $6705
66E5: 0A 4B       LEAU   [,--?]
66E7: 01          FCB    $01
66E8: 03          FCB    $03
66E9: 70 20       BRN    $670B
66EB: 06          FCB    $06
66EC: 47 03       LDU    ,--?
66EE: 03          FCB    $03
66EF: 70 20       BRN    $6711
66F1: 06          FCB    $06
66F2: 47 01       LDU    ,?++
66F4: 03          FCB    $03
66F5: D0          BSETW  D,X,U
66F6: 20 06       SBCA   #$06
66F8: 47 01       LDU    ,?++
66FA: 04          FCB    $04
66FB: 30 20       ORA    #$20
66FD: 05          FCB    $05
66FE: 46 03 04    LDU    #$0304
6701: B0          ABX
6702: 20 06       SBCA   #$06
6704: 47 02       LDU    ,-?
6706: 04          FCB    $04
6707: B0          ABX
6708: 20 06       SBCA   #$06
670A: 47 01       LDU    ,?++
670C: 04          FCB    $04
670D: F0          FCB    $F0
670E: 20 0A       SBCA   #$0A
6710: 43 01       LDX    ,?++
6712: 04          FCB    $04
6713: F0          FCB    $F0
6714: 20 0A       SBCA   #$0A
6716: 4B 03       CMPD   ,--?
6718: 04          FCB    $04
6719: F2          FCB    $F2
671A: 20 0A       SBCA   #$0A
671C: 4B 01       CMPD   ,?++
671E: 05          FCB    $05
671F: 30 20       ORA    #$20
6721: 06          FCB    $06
6722: 47 04 05    LDU    #$05,?
6725: 60 20       BRA    $6747
6727: 0A 43       LEAU   ,--?
6729: 01          FCB    $01
672A: 05          FCB    $05
672B: 6E 20 1A    LBGE   $8748
672E: 46 03 05    LDU    #$0305
6731: 70 20       BRN    $6753
6733: 05          FCB    $05
6734: 46 02 05    LDU    #$0205
6737: 70 20       BRN    $6759
6739: 06          FCB    $06
673A: 47 00       LDU    ,?+
673C: 02          FCB    $02
673D: 01          FCB    $01
673E: B0          ABX
673F: 22 06       SBCA   ,?
6741: 06          FCB    $06
6742: 01          FCB    $01
6743: 01          FCB    $01
6744: B0          ABX
6745: 22 05 09 01 SBCA   #$0901,?
6749: 02          FCB    $02
674A: 90          TSTA
674B: 22 07 0A 04 SBCA   $0A04
674F: 02          FCB    $02
6750: B0          ABX
6751: 22 0C 07    SBCA   [#$07,?]
6754: 01          FCB    $01
6755: 02          FCB    $02
6756: D0          BSETW  D,X,U
6757: 22 0C 07    SBCA   [#$07,?]
675A: 01          FCB    $01
675B: 02          FCB    $02
675C: D8          FCB    $D8
675D: 22 0B       SBCA   [,--?]
675F: 0C 03       PUSHS  A,CC
6761: 02          FCB    $02
6762: DF          FCB    $DF
6763: 22 0B       SBCA   [,--?]
6765: 0C 03       PUSHS  A,CC
6767: 02          FCB    $02
6768: E0          FCB    $E0
6769: 22 06       SBCA   ,?
676B: 06          FCB    $06
676C: 01          FCB    $01
676D: 02          FCB    $02
676E: F2          FCB    $F2
676F: 22 06       SBCA   ,?
6771: 06          FCB    $06
6772: 02          FCB    $02
6773: 03          FCB    $03
6774: 70 22       BRN    $6798
6776: 07          FCB    $07
6777: 0A 01       LEAU   ,?++
6779: 03          FCB    $03
677A: D0          BSETW  D,X,U
677B: 22 0C 07    SBCA   [#$07,?]
677E: 01          FCB    $01
677F: 04          FCB    $04
6780: 30 22       ORA    #$22
6782: 11 08       LDB    #$08
6784: 04          FCB    $04
6785: 04          FCB    $04
6786: 50 22 0A    CMPU   #$220A
6789: 03          FCB    $03
678A: 01          FCB    $01
678B: 04          FCB    $04
678C: 80          CLRA
678D: 22 0B       SBCA   [,--?]
678F: 0C 03       PUSHS  A,CC
6791: 04          FCB    $04
6792: 90          TSTA
6793: 22 0C 07    SBCA   [#$07,?]
6796: 01          FCB    $01
6797: 04          FCB    $04
6798: 92 22       TST    ,-X
679A: 07          FCB    $07
679B: 0A 01       LEAU   ,?++
679D: 04          FCB    $04
679E: F0          FCB    $F0
679F: 22 06       SBCA   ,?
67A1: 06          FCB    $06
67A2: 01          FCB    $01
67A3: 05          FCB    $05
67A4: 30 22       ORA    #$22
67A6: 0B 0C 02    LEAS   [#$02,?]
67A9: 05          FCB    $05
67AA: 50 22 07    CMPU   #$2207
67AD: 0A 05 05 60 LEAU   #$0560,?
67B1: 22 0B       SBCA   [,--?]
67B3: 0C 01       PUSHS  CC
67B5: 05          FCB    $05
67B6: 70 30       BRN    $67E8
67B8: 0C 07       PUSHS  D,CC
67BA: 03          FCB    $03
67BB: 05          FCB    $05
67BC: 70 22       BRN    $67E0
67BE: 06          FCB    $06
67BF: 06          FCB    $06
67C0: 03          FCB    $03
67C1: 05          FCB    $05
67C2: 70 30       BRN    $67F4
67C4: 0C 07       PUSHS  D,CC
67C6: 05          FCB    $05
67C7: 05          FCB    $05
67C8: 60 22       BRA    $67EC
67CA: 0B 0C 00    LEAS   [#$00,?]
67CD: 01          FCB    $01
67CE: 01          FCB    $01
67CF: B0          ABX
67D0: 30 06       ORA    #$06
67D2: 08 02       LEAX   ,-?
67D4: 01          FCB    $01
67D5: B0          ABX
67D6: 30 06       ORA    #$06
67D8: 08 01       LEAX   ,?++
67DA: 01          FCB    $01
67DB: D0          BSETW  D,X,U
67DC: 30 06       ORA    #$06
67DE: 08 01       LEAX   ,?++
67E0: 01          FCB    $01
67E1: F0          FCB    $F0
67E2: 30 06       ORA    #$06
67E4: 08 01       LEAX   ,?++
67E6: 02          FCB    $02
67E7: 10 30       LDA    #$30
67E9: 09 0A       LEAY   [,-?]
67EB: 02          FCB    $02
67EC: 02          FCB    $02
67ED: 30 30       ORA    #$30
67EF: 06          FCB    $06
67F0: 08 01       LEAX   ,?++
67F2: 02          FCB    $02
67F3: 40 30 05    LDD    #$3005
67F6: 06          FCB    $06
67F7: 01          FCB    $01
67F8: 02          FCB    $02
67F9: 40 30 0C    LDD    #$300C
67FC: 0C 03       PUSHS  A,CC
67FE: 02          FCB    $02
67FF: 40 30 0A    LDD    #$300A
6802: 09 01       LEAY   ,?++
6804: 02          FCB    $02
6805: C0 30       ROLDI  #$30
6807: 1A 06       ADCA   ,?
6809: 01          FCB    $01
680A: 02          FCB    $02
680B: C2          CLRD
680C: 30 06       ORA    #$06
680E: 08 02       LEAX   ,-?
6810: 02          FCB    $02
6811: C3 30       CLRW   ,Y+
6813: 06          FCB    $06
6814: 08 01       LEAX   ,?++
6816: 02          FCB    $02
6817: F0          FCB    $F0
6818: 30 0C       ORA    #$0C
681A: 0C 01       PUSHS  CC
681C: 02          FCB    $02
681D: FF          FCB    $FF
681E: 30 05       ORA    #$05
6820: 06          FCB    $06
6821: 01          FCB    $01
6822: 03          FCB    $03
6823: 60 30       BRA    $6855
6825: 0A 09       LEAU   [,?++]
6827: 01          FCB    $01
6828: 03          FCB    $03
6829: 70 30       BRN    $685B
682B: 1A 06       ADCA   ,?
682D: 01          FCB    $01
682E: 03          FCB    $03
682F: 72 30       BCS    $6861
6831: 09 0A       LEAY   [,-?]
6833: 02          FCB    $02
6834: 03          FCB    $03
6835: 73 30       BEQ    $6867
6837: 06          FCB    $06
6838: 08 03       LEAX   ,--?
683A: 03          FCB    $03
683B: B0          ABX
683C: 30 09       ORA    #$09
683E: 0A 01       LEAU   ,?++
6840: 04          FCB    $04
6841: 10 30       LDA    #$30
6843: 06          FCB    $06
6844: 08 01       LEAX   ,?++
6846: 04          FCB    $04
6847: 70 30       BRN    $6879
6849: 0A 03       LEAU   ,--?
684B: 01          FCB    $01
684C: 04          FCB    $04
684D: A0          ROLA
684E: 30 0A       ORA    #$0A
6850: 09 03       LEAY   ,--?
6852: 04          FCB    $04
6853: B0          ABX
6854: 30 0C       ORA    #$0C
6856: 0C 01       PUSHS  CC
6858: 04          FCB    $04
6859: B2          SEX
685A: 30 06       ORA    #$06
685C: 08 04 04    LEAX   #$04,?
685F: B8 30       LSRDI  #$30
6861: 0A 03       LEAU   ,--?
6863: 05          FCB    $05
6864: 04          FCB    $04
6865: BF 30       ASLWA  ,Y+
6867: 0A 03       LEAU   ,--?
6869: 03          FCB    $03
686A: 05          FCB    $05
686B: 10 30       LDA    #$30
686D: 0C 0C       PUSHS  DP,B
686F: 02          FCB    $02
6870: 05          FCB    $05
6871: 70 30       BRN    $68A3
6873: 06          FCB    $06
6874: 08 03       LEAX   ,--?
6876: 05          FCB    $05
6877: 70 30       BRN    $68A9
6879: 1A 06       ADCA   ,?
687B: 01          FCB    $01
687C: 05          FCB    $05
687D: 70 30       BRN    $68AF
687F: 0A 09       LEAU   [,?++]
6881: 00          FCB    $00
6882: 01          FCB    $01
6883: 01          FCB    $01
6884: B0          ABX
6885: 60 07       BRA    $688E
6887: 06          FCB    $06
6888: 01          FCB    $01
6889: 01          FCB    $01
688A: B0          ABX
688B: 60 07       BRA    $6894
688D: 06          FCB    $06
688E: 01          FCB    $01
688F: 02          FCB    $02
6890: 30 60       ORA    #$60
6892: 05          FCB    $05
6893: 07          FCB    $07
6894: 02          FCB    $02
6895: 02          FCB    $02
6896: 90          TSTA
6897: 60 05       BRA    $689E
6899: 07          FCB    $07
689A: 01          FCB    $01
689B: 02          FCB    $02
689C: D0          BSETW  D,X,U
689D: 60 0C       BRA    $68AB
689F: 0D 01       PUSHU  CC
68A1: 02          FCB    $02
68A2: E0          FCB    $E0
68A3: 60 0E       BRA    $68B3
68A5: 0C 03       PUSHS  A,CC
68A7: 02          FCB    $02
68A8: F0          FCB    $F0
68A9: 60 0E       BRA    $68B9
68AB: 0C 01       PUSHS  CC
68AD: 02          FCB    $02
68AE: F2          FCB    $F2
68AF: 60 06       BRA    $68B7
68B1: 08 01       LEAX   ,?++
68B3: 03          FCB    $03
68B4: 50 60 0E    CMPU   #$600E
68B7: 0C 02       PUSHS  A
68B9: 03          FCB    $03
68BA: 78 60 0E    LBRN   $C8CB
68BD: 0C 03       PUSHS  A,CC
68BF: 03          FCB    $03
68C0: 80          CLRA
68C1: 60 0C       BRA    $68CF
68C3: 0D 01       PUSHU  CC
68C5: 03          FCB    $03
68C6: 80          CLRA
68C7: 60 07       BRA    $68D0
68C9: 06          FCB    $06
68CA: 02          FCB    $02
68CB: 03          FCB    $03
68CC: A0          ROLA
68CD: 60 07       BRA    $68D6
68CF: 06          FCB    $06
68D0: 01          FCB    $01
68D1: 03          FCB    $03
68D2: B0          ABX
68D3: 60 0D       BRA    $68E2
68D5: 06          FCB    $06
68D6: 01          FCB    $01
68D7: 03          FCB    $03
68D8: F0          FCB    $F0
68D9: 60 0C       BRA    $68E7
68DB: 0D 01       PUSHU  CC
68DD: 04          FCB    $04
68DE: 10 60       LDA    #$60
68E0: 0E 0C       PULLS  B,DP
68E2: 01          FCB    $01
68E3: 04          FCB    $04
68E4: 20 60       SBCA   #$60
68E6: 0A 03       LEAU   ,--?
68E8: 03          FCB    $03
68E9: 04          FCB    $04
68EA: 30 60       ORA    #$60
68EC: 0E 0C       PULLS  B,DP
68EE: 01          FCB    $01
68EF: 04          FCB    $04
68F0: 32 60       ORA    ,S+
68F2: 06          FCB    $06
68F3: 08 01       LEAX   ,?++
68F5: 04          FCB    $04
68F6: 40 30 0D    LDD    #$300D
68F9: 06          FCB    $06
68FA: 01          FCB    $01
68FB: 04          FCB    $04
68FC: 60 50       BRA    $694E
68FE: 0D 06       PUSHU  D
6900: 01          FCB    $01
6901: 04          FCB    $04
6902: 90          TSTA
6903: 60 0C       BRA    $6911
6905: 0D 01       PUSHU  CC
6907: 04          FCB    $04
6908: F0          FCB    $F0
6909: 60 05       BRA    $6910
690B: 07          FCB    $07
690C: 02          FCB    $02
690D: 05          FCB    $05
690E: 10 60       LDA    #$60
6910: 05          FCB    $05
6911: 07          FCB    $07
6912: 04          FCB    $04
6913: 05          FCB    $05
6914: 40 60 0A    LDD    #$600A
6917: 03          FCB    $03
6918: 01          FCB    $01
6919: 05          FCB    $05
691A: 60 60       BRA    $697C
691C: 07          FCB    $07
691D: 06          FCB    $06
691E: 03          FCB    $03
691F: 05          FCB    $05
6920: 60 60       BRA    $6982
6922: 0C 0D       PUSHS  DP,B,CC
6924: 05          FCB    $05
6925: 05          FCB    $05
6926: 68 60 0E    LBRA   $C937
6929: 0C 00       PUSHS  
692B: 01          FCB    $01
692C: 01          FCB    $01
692D: B0          ABX
692E: 30 05       ORA    #$05
6930: 46 02 01    LDU    #$0201
6933: B0          ABX
6934: 30 1A       ORA    #$1A
6936: 46 01 02    LDU    #$0102
6939: 30 30       ORA    #$30
693B: 0C 48       PUSHS  U,DP
693D: 01          FCB    $01
693E: 02          FCB    $02
693F: 90          TSTA
6940: 30 0B       ORA    #$0B
6942: 47 01       LDU    ,?++
6944: 02          FCB    $02
6945: 92 30       TST    ,Y+
6947: 09 49       LEAY   [,?++]
6949: 01          FCB    $01
694A: 02          FCB    $02
694B: C0 30       ROLDI  #$30
694D: 11 49       LDB    #$49
694F: 02          FCB    $02
6950: 02          FCB    $02
6951: D0          BSETW  D,X,U
6952: 30 11       ORA    #$11
6954: 49 03       LDS    ,--?
6956: 02          FCB    $02
6957: D0          BSETW  D,X,U
6958: 30 05       ORA    #$05
695A: 46 01 02    LDU    #$0102
695D: D2          FCB    $D2
695E: 30 05       ORA    #$05
6960: 46 01 02    LDU    #$0102
6963: E0          FCB    $E0
6964: 30 0E       ORA    #$0E
6966: 4C 01 03    CMPX   #$0103
6969: 30 30       ORA    #$30
696B: 1A 46       ADCA   ,?
696D: 01          FCB    $01
696E: 03          FCB    $03
696F: 90          TSTA
6970: 30 09       ORA    #$09
6972: 49 01       LDS    ,?++
6974: 03          FCB    $03
6975: 91          TSTB
6976: 30 0C       ORA    #$0C
6978: 48 04 03    LDS    #$0403
697B: B0          ABX
697C: 30 0C       ORA    #$0C
697E: 48 05 03    LDS    #$0503
6981: B2          SEX
6982: 30 0C       ORA    #$0C
6984: 48 01 04    LDS    #$0104
6987: 00          FCB    $00
6988: 30 09       ORA    #$09
698A: 49 01       LDS    ,?++
698C: 04          FCB    $04
698D: 08 30       LEAX   ,Y+
698F: 0A 4A       LEAU   [,-?]
6991: 03          FCB    $03
6992: 04          FCB    $04
6993: 09 30       LEAY   ,Y+
6995: 0A 43       LEAU   ,--?
6997: 01          FCB    $01
6998: 04          FCB    $04
6999: 10 30       LDA    #$30
699B: 11 49       LDB    #$49
699D: 03          FCB    $03
699E: 04          FCB    $04
699F: 10 30       LDA    #$30
69A1: 05          FCB    $05
69A2: 46 01 04    LDU    #$0104
69A5: 12 30       LDA    ,Y+
69A7: 05          FCB    $05
69A8: 46 01 04    LDU    #$0104
69AB: 30 30       ORA    #$30
69AD: 11 49       LDB    #$49
69AF: 03          FCB    $03
69B0: 04          FCB    $04
69B1: 70 30       BRN    $69E3
69B3: 0B 47 01 04 LEAS   $0104
69B7: D0          BSETW  D,X,U
69B8: 30 09       ORA    #$09
69BA: 49 01       LDS    ,?++
69BC: 05          FCB    $05
69BD: 10 30       LDA    #$30
69BF: 05          FCB    $05
69C0: 46 01 05    LDU    #$0105
69C3: 50 30 0A    CMPU   #$300A
69C6: 4A 04 05    CMPD   #$0405
69C9: 74 30       BVS    $69FB
69CB: 0A 43       LEAU   ,--?
69CD: 05          FCB    $05
69CE: 05          FCB    $05
69CF: 78 30 0C    LBRN   $99DE
69D2: 48 00 01    LDS    #$0001
69D5: 01          FCB    $01
69D6: B0          ABX
69D7: 60 12       BRA    $69EB
69D9: 05          FCB    $05
69DA: 01          FCB    $01
69DB: 01          FCB    $01
69DC: B0          ABX
69DD: 20 13       SBCA   #$13
69DF: 06          FCB    $06
69E0: 01          FCB    $01
69E1: 01          FCB    $01
69E2: B0          ABX
69E3: 50 14 07    CMPU   #$1407
69E6: 01          FCB    $01
69E7: 01          FCB    $01
69E8: B0          ABX
69E9: 30 15       ORA    #$15
69EB: 0F 01       PULLU  CC
69ED: 01          FCB    $01
69EE: B0          ABX
69EF: 40 16 09    LDD    #$1609
69F2: 01          FCB    $01
69F3: 01          FCB    $01
69F4: B0          ABX
69F5: 60 17       BRA    $6A0E
69F7: 0A 01       LEAU   ,?++
69F9: 01          FCB    $01
69FA: B0          ABX
69FB: 20 18       SBCA   #$18
69FD: 0B 01       LEAS   ,?++
69FF: 01          FCB    $01
6A00: B0          ABX
6A01: 60 0B       BRA    $6A0E
6A03: 0E 01       PULLS  CC
6A05: 01          FCB    $01
6A06: B0          ABX
6A07: 40 0A 03    LDD    #$0A03
6A0A: 01          FCB    $01
6A0B: 01          FCB    $01
6A0C: B0          ABX
6A0D: 30 11       ORA    #$11
6A0F: 0D 01       PUSHU  CC
6A11: 01          FCB    $01
6A12: B0          ABX
6A13: 20 0C       SBCA   #$0C
6A15: 08 01       LEAX   ,?++
6A17: 01          FCB    $01
6A18: B0          ABX
6A19: 50 19 0C    CMPU   #$190C
6A1C: 00          FCB    $00
6A1D: 64 BC       BVC    $69DB
6A1F: 65 3B       BPL    $6A5C
6A21: 65 F0       BPL    $6A13
6A23: 66 A5       BGE    $69CA
6A25: 67 3C       BGT    $6A63
6A27: 67 CD       BGT    $69F6
6A29: 68 82 69    LBRA   $EC95
6A2C: 2B 69       BITB   [,S++]
6A2E: D4          FCB    $D4
6A2F: 01          FCB    $01
6A30: 05          FCB    $05
6A31: 70 30       BRN    $6A63
6A33: 12 0F 01 05 LDA    [$0105]
6A37: 70 3C       BRN    $6A75
6A39: 13 0F 01 05 LDB    [$0105]
6A3D: 31 AC       ORB    #$AC
6A3F: 14 4F       ADDA   #$4F
6A41: 01          FCB    $01
6A42: 05          FCB    $05
6A43: 70 80       BRN    $69C5
6A45: 15 4F       ADDB   #$4F
6A47: 01          FCB    $01
6A48: 05          FCB    $05
6A49: 70 22       BRN    $6A6D
6A4B: 16 0F 01 05 ADDA   [$0105]
6A4F: 70 68       BRN    $6AB9
6A51: 17 0F 01 05 ADDB   [$0105]
6A55: 70 60       BRN    $6AB7
6A57: 18 0F       ADCA   #$0F
6A59: 01          FCB    $01
6A5A: 05          FCB    $05
6A5B: 92 60       TST    ,S+
6A5D: 19 4F       ADCB   #$4F
6A5F: 03          FCB    $03
6A60: 05          FCB    $05
6A61: 92 60       TST    ,S+
6A63: 19 4A       ADCB   #$4A
6A65: 08 0C 0C    LEAX   [#$0C,?]
6A68: FF          FCB    $FF
6A69: 10 18       LDA    #$18
6A6B: 18 18       ADCA   #$18
6A6D: 00          FCB    $00
6A6E: 04          FCB    $04
6A6F: 04          FCB    $04
6A70: 08 20       LEAX   ,X+
6A72: 34 36       CMPA   #$36
6A74: 38 36       SETLN  #$36
6A76: 3C 40       ANDCC  #$40
6A78: 40 40 08    LDD    #$4008
6A7B: 00          FCB    $00
6A7C: 01          FCB    $01
6A7D: 01          FCB    $01
6A7E: 00          FCB    $00
6A7F: 03          FCB    $03
6A80: 00          FCB    $00
6A81: 00          FCB    $00
6A82: 00          FCB    $00
6A83: 00          FCB    $00
6A84: 00          FCB    $00
6A85: 00          FCB    $00
6A86: 00          FCB    $00
6A87: 00          FCB    $00
6A88: 00          FCB    $00
6A89: 00          FCB    $00
6A8A: 00          FCB    $00
6A8B: 00          FCB    $00
6A8C: 00          FCB    $00
6A8D: 00          FCB    $00
6A8E: 00          FCB    $00
6A8F: 00          FCB    $00
6A90: 02          FCB    $02
6A91: 6A BB 6A    LBCC   $25FE
6A94: D9          FCB    $D9
6A95: 6A E7 6A    LBCC   $5202
6A98: BB 6A       RORWA  [,-S]
6A9A: F3          FCB    $F3
6A9B: 6A F5 6B    LBCC   $6009
6A9E: 01          FCB    $01
6A9F: 6B 1F 6B    LBNE   $8A0D
6AA2: 2B 6B       BITB   [,--S]
6AA4: 2D 6B       EORB   #$6B
6AA6: 2F 6B       EORB   [,--S]
6AA8: 31 6B       ORB    #$6B
6AAA: 4F 6B       CMPY   [,--S]
6AAC: 55 6B       ADDD   [,--S]
6AAE: 65 6B       BPL    $6B1B
6AB0: 69 6B 6D    LBHI   $D620
6AB3: 6B 75 6B    LBNE   $E021
6AB6: 79 6B 81    LBLS   $D63A
6AB9: 6B 85 6B    LBNE   $F027
6ABC: 8B 03       INC    ,--?
6ABE: 01          FCB    $01
6ABF: 03          FCB    $03
6AC0: 02          FCB    $02
6AC1: 05          FCB    $05
6AC2: 04          FCB    $04
6AC3: 08 08       LEAX   [,?+]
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
6AD7: 07          FCB    $07
6AD8: 07          FCB    $07
6AD9: 0B 0B       LEAS   [,--?]
6ADB: 03          FCB    $03
6ADC: 02          FCB    $02
6ADD: 05          FCB    $05
6ADE: 04          FCB    $04
6ADF: 0F 0E       PULLU  D,DP
6AE1: 03          FCB    $03
6AE2: 01          FCB    $01
6AE3: 0D 06       PUSHU  D
6AE5: 03          FCB    $03
6AE6: 02          FCB    $02
6AE7: 0B 0B       LEAS   [,--?]
6AE9: 03          FCB    $03
6AEA: 02          FCB    $02
6AEB: 03          FCB    $03
6AEC: 01          FCB    $01
6AED: 05          FCB    $05
6AEE: 04          FCB    $04
6AEF: 02          FCB    $02
6AF0: 03          FCB    $03
6AF1: 0D 06       PUSHU  D
6AF3: 05          FCB    $05
6AF4: 04          FCB    $04
6AF5: 0F 0E       PULLU  D,DP
6AF7: 05          FCB    $05
6AF8: 04          FCB    $04
6AF9: 03          FCB    $03
6AFA: 01          FCB    $01
6AFB: 0F 0E       PULLU  D,DP
6AFD: 2B 2A       BITB   [,-X]
6AFF: 05          FCB    $05
6B00: 04          FCB    $04
6B01: FF          FCB    $FF
6B02: FF          FCB    $FF
6B03: 03          FCB    $03
6B04: 02          FCB    $02
6B05: 03          FCB    $03
6B06: 01          FCB    $01
6B07: 0F 0E       PULLU  D,DP
6B09: 2B 2A       BITB   [,-X]
6B0B: 2D 2D       EORB   #$2D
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
6B1D: 2C 2C       EORA   #$2C
6B1F: 0B 0B       LEAS   [,--?]
6B21: 03          FCB    $03
6B22: 01          FCB    $01
6B23: 0D 06       PUSHU  D
6B25: 0F 0E       PULLU  D,DP
6B27: 03          FCB    $03
6B28: 01          FCB    $01
6B29: 05          FCB    $05
6B2A: 04          FCB    $04
6B2B: 0D 06       PUSHU  D
6B2D: FF          FCB    $FF
6B2E: FF          FCB    $FF
6B2F: 03          FCB    $03
6B30: 02          FCB    $02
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
6B49: 3A 3A       STA    [,-Y]
6B4B: 00          FCB    $00
6B4C: 00          FCB    $00
6B4D: 00          FCB    $00
6B4E: 00          FCB    $00
6B4F: 0B 0B       LEAS   [,--?]
6B51: 02          FCB    $02
6B52: 01          FCB    $01
6B53: 01          FCB    $01
6B54: 02          FCB    $02
6B55: 06          FCB    $06
6B56: 0D 03       PUSHU  A,CC
6B58: 01          FCB    $01
6B59: 03          FCB    $03
6B5A: 01          FCB    $01
6B5B: 06          FCB    $06
6B5C: 0D 06       PUSHU  D
6B5E: 0D 0D       PUSHU  DP,B,CC
6B60: 06          FCB    $06
6B61: 03          FCB    $03
6B62: 01          FCB    $01
6B63: 0D 06       PUSHU  D
6B65: 06          FCB    $06
6B66: 0D 0D       PUSHU  DP,B,CC
6B68: 06          FCB    $06
6B69: 05          FCB    $05
6B6A: 04          FCB    $04
6B6B: 05          FCB    $05
6B6C: 04          FCB    $04
6B6D: 0D 06       PUSHU  D
6B6F: 0D 06       PUSHU  D
6B71: 0D 06       PUSHU  D
6B73: 0D 06       PUSHU  D
6B75: 0D 06       PUSHU  D
6B77: 0D 06       PUSHU  D
6B79: 0D 06       PUSHU  D
6B7B: 03          FCB    $03
6B7C: 02          FCB    $02
6B7D: 05          FCB    $05
6B7E: 04          FCB    $04
6B7F: 09 0A       LEAY   [,-?]
6B81: 0D 06       PUSHU  D
6B83: 0F 0F       PULLU  CC,D,DP
6B85: 0F 0E       PULLU  D,DP
6B87: 0A 09       LEAU   [,?++]
6B89: 0D 06       PUSHU  D
6B8B: 05          FCB    $05
6B8C: 04          FCB    $04
6B8D: 0D 06       PUSHU  D
6B8F: 00          FCB    $00
6B90: 00          FCB    $00
6B91: 00          FCB    $00
6B92: 00          FCB    $00
6B93: 00          FCB    $00
6B94: 00          FCB    $00
6B95: 00          FCB    $00
6B96: 00          FCB    $00
6B97: 00          FCB    $00
6B98: 00          FCB    $00
6B99: 00          FCB    $00
6B9A: 00          FCB    $00
6B9B: 00          FCB    $00
6B9C: 00          FCB    $00
6B9D: 00          FCB    $00
6B9E: 00          FCB    $00
6B9F: 00          FCB    $00
6BA0: 00          FCB    $00
6BA1: 00          FCB    $00
6BA2: 00          FCB    $00
6BA3: 40 02 56    LDD    #$0256
6BA6: 00          FCB    $00
6BA7: C0 34       ROLDI  #$34
6BA9: 02          FCB    $02
6BAA: 56 00 C0    SUBD   #$00C0
6BAD: 38 02       SETLN  #$02
6BAF: 00          FCB    $00
6BB0: 00          FCB    $00
6BB1: 80          CLRA
6BB2: 00          FCB    $00
6BB3: 00          FCB    $00
6BB4: 00          FCB    $00
6BB5: 00          FCB    $00
6BB6: 00          FCB    $00
6BB7: 00          FCB    $00
6BB8: 02          FCB    $02
6BB9: 56 00 40    SUBD   #$0040
6BBC: 50 02 E0    CMPU   #$02E0
6BBF: 02          FCB    $02
6BC0: 00          FCB    $00
6BC1: 50 02 E0    CMPU   #$02E0
6BC4: 02          FCB    $02
6BC5: 00          FCB    $00
6BC6: 18 00       ADCA   #$00
6BC8: 00          FCB    $00
6BC9: 00          FCB    $00
6BCA: 00          FCB    $00
6BCB: 18 00       ADCA   #$00
6BCD: 00          FCB    $00
6BCE: 00          FCB    $00
6BCF: 00          FCB    $00
6BD0: 38 02       SETLN  #$02
6BD2: 00          FCB    $00
6BD3: 00          FCB    $00
6BD4: 80          CLRA
6BD5: 40 02 56    LDD    #$0256
6BD8: 00          FCB    $00
6BD9: C0 40       ROLDI  #$40
6BDB: 02          FCB    $02
6BDC: 56 00 C0    SUBD   #$00C0
6BDF: 50 00 00    CMPU   #$0000
6BE2: 00          FCB    $00
6BE3: 00          FCB    $00
6BE4: 50 00 00    CMPU   #$0000
6BE7: 00          FCB    $00
6BE8: 00          FCB    $00
6BE9: 00          FCB    $00
6BEA: 00          FCB    $00
6BEB: 00          FCB    $00
6BEC: 00          FCB    $00
6BED: 00          FCB    $00
6BEE: 60 04       BRA    $6BF4
6BF0: 00          FCB    $00
6BF1: 00          FCB    $00
6BF2: 00          FCB    $00
6BF3: FF          FCB    $FF
6BF4: 08 00       LEAX   ,?+
6BF6: 01          FCB    $01
6BF7: 02          FCB    $02
6BF8: 03          FCB    $03
6BF9: FF          FCB    $FF
6BFA: 00          FCB    $00
6BFB: FF          FCB    $FF
6BFC: 00          FCB    $00
6BFD: 00          FCB    $00
6BFE: 00          FCB    $00
6BFF: FF          FCB    $FF
6C00: 02          FCB    $02
6C01: 01          FCB    $01
6C02: 01          FCB    $01
6C03: 02          FCB    $02
6C04: 03          FCB    $03
6C05: FF          FCB    $FF
6C06: 00          FCB    $00
6C07: 00          FCB    $00
6C08: 00          FCB    $00
6C09: FF          FCB    $FF
6C0A: 02          FCB    $02
6C0B: 01          FCB    $01
6C0C: 03          FCB    $03
6C0D: FF          FCB    $FF
6C0E: 00          FCB    $00
6C0F: FF          FCB    $FF
6C10: 00          FCB    $00
6C11: FF          FCB    $FF
6C12: 00          FCB    $00
6C13: FF          FCB    $FF
6C14: 00          FCB    $00
6C15: FF          FCB    $FF
6C16: 00          FCB    $00
6C17: FF          FCB    $FF
6C18: 00          FCB    $00
6C19: FF          FCB    $FF
6C1A: 00          FCB    $00
6C1B: FF          FCB    $FF
6C1C: 08 FF       LEAX   [D,PC]
6C1E: 08 FF       LEAX   [D,PC]
6C20: 08 FF       LEAX   [D,PC]
6C22: 08 00       LEAX   ,?+
6C24: 00          FCB    $00
6C25: FF          FCB    $FF
6C26: 0C FF       PUSHS  PC,U,Y,X,DP,D,CC
6C28: 0C FF       PUSHS  PC,U,Y,X,DP,D,CC
6C2A: 0C 00       PUSHS  
6C2C: 02          FCB    $02
6C2D: 03          FCB    $03
6C2E: 05          FCB    $05
6C2F: FF          FCB    $FF
6C30: 0C FF       PUSHS  PC,U,Y,X,DP,D,CC
6C32: 0C FF       PUSHS  PC,U,Y,X,DP,D,CC
6C34: 0C 00       PUSHS  
6C36: 09 FF       LEAY   [D,PC]
6C38: 00          FCB    $00
6C39: 04          FCB    $04
6C3A: 04          FCB    $04
6C3B: 04          FCB    $04
6C3C: 04          FCB    $04
6C3D: 04          FCB    $04
6C3E: 04          FCB    $04
6C3F: 00          FCB    $00
6C40: 04          FCB    $04
6C41: FF          FCB    $FF
6C42: 00          FCB    $00
6C43: FF          FCB    $FF
6C44: 00          FCB    $00
6C45: FF          FCB    $FF
6C46: 00          FCB    $00
6C47: FF          FCB    $FF
6C48: 00          FCB    $00
6C49: FF          FCB    $FF
6C4A: 00          FCB    $00
6C4B: FF          FCB    $FF
6C4C: 00          FCB    $00
6C4D: FF          FCB    $FF
6C4E: 10 00       LDA    #$00
6C50: 00          FCB    $00
6C51: FF          FCB    $FF
6C52: 00          FCB    $00
6C53: FF          FCB    $FF
6C54: 00          FCB    $00
6C55: 01          FCB    $01
6C56: 01          FCB    $01
6C57: FF          FCB    $FF
6C58: 04          FCB    $04
6C59: 00          FCB    $00
6C5A: 00          FCB    $00
6C5B: FF          FCB    $FF
6C5C: 00          FCB    $00
6C5D: FF          FCB    $FF
6C5E: 00          FCB    $00
6C5F: FF          FCB    $FF
6C60: 00          FCB    $00
6C61: FF          FCB    $FF
6C62: 04          FCB    $04
6C63: 00          FCB    $00
6C64: 00          FCB    $00
6C65: FF          FCB    $FF
6C66: 00          FCB    $00
6C67: FF          FCB    $FF
6C68: 00          FCB    $00
6C69: FF          FCB    $FF
6C6A: 00          FCB    $00
6C6B: 00          FCB    $00
6C6C: 00          FCB    $00
6C6D: FF          FCB    $FF
6C6E: 02          FCB    $02
6C6F: 01          FCB    $01
6C70: 01          FCB    $01
6C71: 01          FCB    $01
6C72: 01          FCB    $01
6C73: FF          FCB    $FF
6C74: 00          FCB    $00
6C75: 00          FCB    $00
6C76: 07          FCB    $07
6C77: 00          FCB    $00
6C78: 07          FCB    $07
6C79: 00          FCB    $00
6C7A: 07          FCB    $07
6C7B: 00          FCB    $00
6C7C: 07          FCB    $07
6C7D: 00          FCB    $00
6C7E: 07          FCB    $07
6C7F: FF          FCB    $FF
6C80: 08 FF       LEAX   [D,PC]
6C82: 08 00       LEAX   ,?+
6C84: 00          FCB    $00
6C85: 00          FCB    $00
6C86: 01          FCB    $01
6C87: FF          FCB    $FF
6C88: 00          FCB    $00
6C89: FF          FCB    $FF
6C8A: 04          FCB    $04
6C8B: 00          FCB    $00
6C8C: 01          FCB    $01
6C8D: 00          FCB    $00
6C8E: 01          FCB    $01
6C8F: 00          FCB    $00
6C90: 01          FCB    $01
6C91: FF          FCB    $FF
6C92: 00          FCB    $00
6C93: FF          FCB    $FF
6C94: 04          FCB    $04
6C95: 00          FCB    $00
6C96: 03          FCB    $03
6C97: 00          FCB    $00
6C98: 03          FCB    $03
6C99: 00          FCB    $00
6C9A: 03          FCB    $03
6C9B: FF          FCB    $FF
6C9C: 00          FCB    $00
6C9D: 02          FCB    $02
6C9E: 02          FCB    $02
6C9F: 02          FCB    $02
6CA0: 02          FCB    $02
6CA1: 00          FCB    $00
6CA2: 01          FCB    $01
6CA3: 00          FCB    $00
6CA4: 01          FCB    $01
6CA5: FF          FCB    $FF
6CA6: 00          FCB    $00
6CA7: FF          FCB    $FF
6CA8: 08 FF       LEAX   [D,PC]
6CAA: 08 FF       LEAX   [D,PC]
6CAC: 08 00       LEAX   ,?+
6CAE: 05          FCB    $05
6CAF: FF          FCB    $FF
6CB0: 00          FCB    $00
6CB1: FF          FCB    $FF
6CB2: 08 FF       LEAX   [D,PC]
6CB4: 08 00       LEAX   ,?+
6CB6: 00          FCB    $00
6CB7: 00          FCB    $00
6CB8: 01          FCB    $01
6CB9: FF          FCB    $FF
6CBA: 00          FCB    $00
6CBB: FF          FCB    $FF
6CBC: 04          FCB    $04
6CBD: 00          FCB    $00
6CBE: 00          FCB    $00
6CBF: 00          FCB    $00
6CC0: 00          FCB    $00
6CC1: 01          FCB    $01
6CC2: 01          FCB    $01
6CC3: 02          FCB    $02
6CC4: 02          FCB    $02
6CC5: FF          FCB    $FF
6CC6: 04          FCB    $04
6CC7: FF          FCB    $FF
6CC8: 04          FCB    $04
6CC9: 00          FCB    $00
6CCA: 00          FCB    $00
6CCB: 00          FCB    $00
6CCC: 00          FCB    $00
6CCD: FF          FCB    $FF
6CCE: 00          FCB    $00
6CCF: 6C FB 6D    LBVC   $683F
6CD2: 31 6D       ORB    #$6D
6CD4: 59 6C FB    STX    [#$-05,S]
6CD7: 6D 81 6D    LBPL   $EE47
6CDA: 8B 6D BD 6E INC    [#$-4292,S]
6CDE: 17 6E       ADDB   [,S]
6CE0: 47 6E       LDU    [,S]
6CE2: 51 6E       CMPU   [,S]
6CE4: 7B 6E 85    LBEQ   $DB6C
6CE7: 6E 8F 6E    LBGE   $FC58
6CEA: A5 6E       ASRW   [,S]
6CEC: E7          FCB    $E7
6CED: 6E F9 6F    LBGE   $665F
6CF0: 0B 6F 2D 6F LEAS   [$2D6F]
6CF4: 47 6F 75 6F LDU    [$756F]
6CF8: 87          NEGB
6CF9: 6F A1 6D    LBGT   $0E69
6CFC: 13 15 0E 15 LDB    #$0E15,?
6D00: 0E 16       PULLS  D,X
6D02: 04          FCB    $04
6D03: 15 0E       ADDB   #$0E
6D05: 15 0E       ADDB   #$0E
6D07: 14 03       ADDA   #$03
6D09: 14 01       ADDA   #$01
6D0B: 13 02       LDB    ,-?
6D0D: 14 03       ADDA   #$03
6D0F: 14 01       ADDA   #$01
6D11: 13 02       LDB    ,-?
6D13: 14 03       ADDA   #$03
6D15: 0C 02       PUSHS  A
6D17: 0C 02       PUSHS  A
6D19: 0C 02       PUSHS  A
6D1B: 0C 02       PUSHS  A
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
6D2F: 00          FCB    $00
6D30: 02          FCB    $02
6D31: 6D 4B FF    LBPL   $B933
6D34: FF          FCB    $FF
6D35: FF          FCB    $FF
6D36: FF          FCB    $FF
6D37: 14 00       ADDA   #$00
6D39: 13 01       LDB    ,?++
6D3B: 13 01       LDB    ,?++
6D3D: 13 02       LDB    ,-?
6D3F: 16 04 17    ADDA   #$17,?
6D42: 06          FCB    $06
6D43: 15 03       ADDB   #$03
6D45: 16 04 17    ADDA   #$17,?
6D48: 06          FCB    $06
6D49: 16 05 01 02 ADDA   #$0102,?
6D4D: 0C 02       PUSHS  A
6D4F: 0C 02       PUSHS  A
6D51: 0E 02       PULLS  A
6D53: 08 02       LEAX   ,-?
6D55: 08 02       LEAX   ,-?
6D57: 03          FCB    $03
6D58: 02          FCB    $02
6D59: 6D 73 FF    LBPL   $E15B
6D5C: FF          FCB    $FF
6D5D: FF          FCB    $FF
6D5E: FF          FCB    $FF
6D5F: 16 00       ADDA   ,?+
6D61: 17 04 13    ADDB   #$13,?
6D64: 01          FCB    $01
6D65: 14 03       ADDA   #$03
6D67: 13 01       LDB    ,?++
6D69: 14 02       ADDA   #$02
6D6B: 18 05       ADCA   #$05
6D6D: 13 01       LDB    ,?++
6D6F: 14 02       ADDA   #$02
6D71: 19 06       ADCB   #$06
6D73: 01          FCB    $01
6D74: 02          FCB    $02
6D75: 0C 02       PUSHS  A
6D77: 0C 02       PUSHS  A
6D79: 0C 02       PUSHS  A
6D7B: 0C 02       PUSHS  A
6D7D: 0E 02       PULLS  A
6D7F: 0E 02       PULLS  A
6D81: 6D 87 FF    LBPL   $F583
6D84: FF          FCB    $FF
6D85: FF          FCB    $FF
6D86: FF          FCB    $FF
6D87: 13 01       LDB    ,?++
6D89: 38 02       SETLN  #$02
6D8B: 6D AF FF    LBPL   $1D8D
6D8E: FF          FCB    $FF
6D8F: FF          FCB    $FF
6D90: FF          FCB    $FF
6D91: 16 04 14    ADDA   #$14,?
6D94: 02          FCB    $02
6D95: FF          FCB    $FF
6D96: FF          FCB    $FF
6D97: 13 01       LDB    ,?++
6D99: FF          FCB    $FF
6D9A: FF          FCB    $FF
6D9B: FF          FCB    $FF
6D9C: FF          FCB    $FF
6D9D: 15 03       ADDB   #$03
6D9F: 18 06       ADCA   #$06
6DA1: FF          FCB    $FF
6DA2: FF          FCB    $FF
6DA3: 17 05 18 06 ADDB   #$1806,?
6DA7: FF          FCB    $FF
6DA8: FF          FCB    $FF
6DA9: 17 05 18 06 ADDB   #$1806,?
6DAD: FF          FCB    $FF
6DAE: FF          FCB    $FF
6DAF: 17 05 0F 02 ADDB   #$0F02,?
6DB3: 0F 02       PULLU  A
6DB5: 0F 02       PULLU  A
6DB7: 00          FCB    $00
6DB8: 02          FCB    $02
6DB9: 00          FCB    $00
6DBA: 20 00       SBCA   #$00
6DBC: 02          FCB    $02
6DBD: 6D F9 14    LBPL   $66D4
6DC0: 02          FCB    $02
6DC1: 13 01       LDB    ,?++
6DC3: 15 03       ADDB   #$03
6DC5: FF          FCB    $FF
6DC6: FF          FCB    $FF
6DC7: FF          FCB    $FF
6DC8: FF          FCB    $FF
6DC9: 17 05 14 02 ADDB   #$1402,?
6DCD: 13 01       LDB    ,?++
6DCF: 16 04 14    ADDA   #$14,?
6DD2: 02          FCB    $02
6DD3: 13 01       LDB    ,?++
6DD5: 17 05 FF FF ADDB   #$-0001,?
6DD9: FF          FCB    $FF
6DDA: FF          FCB    $FF
6DDB: 15 03       ADDB   #$03
6DDD: FF          FCB    $FF
6DDE: FF          FCB    $FF
6DDF: FF          FCB    $FF
6DE0: FF          FCB    $FF
6DE1: 17 05 FF FF ADDB   #$-0001,?
6DE5: FF          FCB    $FF
6DE6: FF          FCB    $FF
6DE7: 16 04 FF    ADDA   #$-01,?
6DEA: FF          FCB    $FF
6DEB: FF          FCB    $FF
6DEC: FF          FCB    $FF
6DED: 17 05 FF FF ADDB   #$-0001,?
6DF1: FF          FCB    $FF
6DF2: FF          FCB    $FF
6DF3: 18 0E       ADCA   #$0E
6DF5: FF          FCB    $FF
6DF6: FF          FCB    $FF
6DF7: FF          FCB    $FF
6DF8: FF          FCB    $FF
6DF9: 17 05 06 02 ADDB   #$0602,?
6DFD: 06          FCB    $06
6DFE: 02          FCB    $02
6DFF: 0B 02       LEAS   ,-?
6E01: 00          FCB    $00
6E02: 02          FCB    $02
6E03: 06          FCB    $06
6E04: 02          FCB    $02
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
6E15: 00          FCB    $00
6E16: 02          FCB    $02
6E17: 6E 37 13    LBGE   $A52D
6E1A: 01          FCB    $01
6E1B: FF          FCB    $FF
6E1C: FF          FCB    $FF
6E1D: 14 02       ADDA   #$02
6E1F: 16 04 16    ADDA   #$16,?
6E22: 04          FCB    $04
6E23: 15 03       ADDB   #$03
6E25: FF          FCB    $FF
6E26: FF          FCB    $FF
6E27: FF          FCB    $FF
6E28: FF          FCB    $FF
6E29: 17 05 18 06 ADDB   #$1806,?
6E2D: FF          FCB    $FF
6E2E: FF          FCB    $FF
6E2F: 19 00       ADCB   #$00
6E31: FF          FCB    $FF
6E32: FF          FCB    $FF
6E33: FF          FCB    $FF
6E34: FF          FCB    $FF
6E35: 1A 07 27 02 ADCA   $2702
6E39: 06          FCB    $06
6E3A: 02          FCB    $02
6E3B: 08 02       LEAX   ,-?
6E3D: 0A 02       LEAU   ,-?
6E3F: 08 02       LEAX   ,-?
6E41: 12 02       LDA    ,-?
6E43: 0E 02       PULLS  A
6E45: 7F FF 6E    LBLE   $6DB6
6E48: 4D FF       CMPX   [D,PC]
6E4A: FF          FCB    $FF
6E4B: FF          FCB    $FF
6E4C: FF          FCB    $FF
6E4D: 12 01       LDA    ,?++
6E4F: 00          FCB    $00
6E50: 02          FCB    $02
6E51: 6E 5D FF    LBGE   $CC53
6E54: FF          FCB    $FF
6E55: FF          FCB    $FF
6E56: FF          FCB    $FF
6E57: 12 0E       LDA    [,?]
6E59: FF          FCB    $FF
6E5A: FF          FCB    $FF
6E5B: FF          FCB    $FF
6E5C: FF          FCB    $FF
6E5D: 14 01       ADDA   #$01
6E5F: 00          FCB    $00
6E60: 20 FF       SBCA   #$FF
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
6E79: 00          FCB    $00
6E7A: 02          FCB    $02
6E7B: 6E 67 FF    LBGE   $D67D
6E7E: FF          FCB    $FF
6E7F: FF          FCB    $FF
6E80: FF          FCB    $FF
6E81: 12 0E       LDA    [,?]
6E83: 00          FCB    $00
6E84: 02          FCB    $02
6E85: 6E 71 FF    LBGE   $E087
6E88: FF          FCB    $FF
6E89: FF          FCB    $FF
6E8A: FF          FCB    $FF
6E8B: 12 0E       LDA    [,?]
6E8D: 00          FCB    $00
6E8E: 02          FCB    $02
6E8F: 6E 9D FF    LBGE   $0C91
6E92: FF          FCB    $FF
6E93: FF          FCB    $FF
6E94: FF          FCB    $FF
6E95: 12 00       LDA    ,?+
6E97: 12 01       LDA    ,?++
6E99: 12 02       LDA    ,-?
6E9B: 12 03       LDA    ,--?
6E9D: 01          FCB    $01
6E9E: 1E 01       SUBA   ,?++
6EA0: 1E 01       SUBA   ,?++
6EA2: 1E 01       SUBA   ,?++
6EA4: 1E 6E       SUBA   [,S]
6EA6: D5          FCB    $D5
6EA7: FF          FCB    $FF
6EA8: FF          FCB    $FF
6EA9: FF          FCB    $FF
6EAA: FF          FCB    $FF
6EAB: 14 01       ADDA   #$01
6EAD: FF          FCB    $FF
6EAE: FF          FCB    $FF
6EAF: FF          FCB    $FF
6EB0: FF          FCB    $FF
6EB1: 15 02       ADDB   #$02
6EB3: FF          FCB    $FF
6EB4: FF          FCB    $FF
6EB5: FF          FCB    $FF
6EB6: FF          FCB    $FF
6EB7: 16 03       ADDA   ,--?
6EB9: FF          FCB    $FF
6EBA: FF          FCB    $FF
6EBB: FF          FCB    $FF
6EBC: FF          FCB    $FF
6EBD: 17 04 FF    ADDB   #$-01,?
6EC0: FF          FCB    $FF
6EC1: FF          FCB    $FF
6EC2: FF          FCB    $FF
6EC3: 18 05       ADCA   #$05
6EC5: FF          FCB    $FF
6EC6: FF          FCB    $FF
6EC7: FF          FCB    $FF
6EC8: FF          FCB    $FF
6EC9: 19 06       ADCB   #$06
6ECB: FF          FCB    $FF
6ECC: FF          FCB    $FF
6ECD: FF          FCB    $FF
6ECE: FF          FCB    $FF
6ECF: 1A 07 FF FF ADCA   $FFFF
6ED3: FF          FCB    $FF
6ED4: FF          FCB    $FF
6ED5: 1B 08       ADCB   [,?+]
6ED7: 00          FCB    $00
6ED8: 0F 00       PULLU  
6EDA: 0F 00       PULLU  
6EDC: 0F 00       PULLU  
6EDE: 0F 00       PULLU  
6EE0: 0F 00       PULLU  
6EE2: 0F 00       PULLU  
6EE4: 0F 00       PULLU  
6EE6: 0F 6E       PULLU  D,DP,Y,S
6EE8: F3          FCB    $F3
6EE9: FF          FCB    $FF
6EEA: FF          FCB    $FF
6EEB: FF          FCB    $FF
6EEC: FF          FCB    $FF
6EED: 13 01       LDB    ,?++
6EEF: FF          FCB    $FF
6EF0: FF          FCB    $FF
6EF1: FF          FCB    $FF
6EF2: FF          FCB    $FF
6EF3: 14 02       ADDA   #$02
6EF5: 00          FCB    $00
6EF6: 00          FCB    $00
6EF7: 00          FCB    $00
6EF8: 00          FCB    $00
6EF9: 6F 05 FF    LBGT   $74FB
6EFC: FF          FCB    $FF
6EFD: FF          FCB    $FF
6EFE: FF          FCB    $FF
6EFF: 14 01       ADDA   #$01
6F01: FF          FCB    $FF
6F02: FF          FCB    $FF
6F03: FF          FCB    $FF
6F04: FF          FCB    $FF
6F05: 15 02       ADDB   #$02
6F07: 05          FCB    $05
6F08: 10 00       LDA    #$00
6F0A: 28 6F       BITA   #$6F
6F0C: 23 FF       SBCB   [D,PC]
6F0E: FF          FCB    $FF
6F0F: FF          FCB    $FF
6F10: FF          FCB    $FF
6F11: 14 01       ADDA   #$01
6F13: FF          FCB    $FF
6F14: FF          FCB    $FF
6F15: FF          FCB    $FF
6F16: FF          FCB    $FF
6F17: 15 02       ADDB   #$02
6F19: FF          FCB    $FF
6F1A: FF          FCB    $FF
6F1B: FF          FCB    $FF
6F1C: FF          FCB    $FF
6F1D: 16 03       ADDA   ,--?
6F1F: FF          FCB    $FF
6F20: FF          FCB    $FF
6F21: FF          FCB    $FF
6F22: FF          FCB    $FF
6F23: 17 04 00    ADDB   #$00,?
6F26: 00          FCB    $00
6F27: 00          FCB    $00
6F28: 00          FCB    $00
6F29: 00          FCB    $00
6F2A: 00          FCB    $00
6F2B: 00          FCB    $00
6F2C: 00          FCB    $00
6F2D: 6F 3F FF    LBGT   $AF2F
6F30: FF          FCB    $FF
6F31: FF          FCB    $FF
6F32: FF          FCB    $FF
6F33: 14 01       ADDA   #$01
6F35: FF          FCB    $FF
6F36: FF          FCB    $FF
6F37: FF          FCB    $FF
6F38: FF          FCB    $FF
6F39: 15 02       ADDB   #$02
6F3B: FF          FCB    $FF
6F3C: FF          FCB    $FF
6F3D: FF          FCB    $FF
6F3E: FF          FCB    $FF
6F3F: 13 03       LDB    ,--?
6F41: 0A 08       LEAU   [,?+]
6F43: 0C 10       PUSHS  X
6F45: 7F FF 6F    LBLE   $6EB7
6F48: 6B 13 01    LBNE   $824C
6F4B: 13 01       LDB    ,?++
6F4D: 15 03       ADDB   #$03
6F4F: 13 01       LDB    ,?++
6F51: 13 01       LDB    ,?++
6F53: 13 01       LDB    ,?++
6F55: 13 01       LDB    ,?++
6F57: 13 01       LDB    ,?++
6F59: 16 04 13    ADDA   #$13,?
6F5C: 01          FCB    $01
6F5D: 13 01       LDB    ,?++
6F5F: 13 01       LDB    ,?++
6F61: 13 01       LDB    ,?++
6F63: 13 01       LDB    ,?++
6F65: 14 02       ADDA   #$02
6F67: 13 01       LDB    ,?++
6F69: 13 01       LDB    ,?++
6F6B: 13 01       LDB    ,?++
6F6D: 02          FCB    $02
6F6E: 04          FCB    $04
6F6F: 02          FCB    $02
6F70: 08 0B       LEAX   [,--?]
6F72: 07          FCB    $07
6F73: 07          FCB    $07
6F74: 08 6F 81 FF LEAX   [$81FF]
6F78: FF          FCB    $FF
6F79: FF          FCB    $FF
6F7A: FF          FCB    $FF
6F7B: 13 01       LDB    ,?++
6F7D: FF          FCB    $FF
6F7E: FF          FCB    $FF
6F7F: FF          FCB    $FF
6F80: FF          FCB    $FF
6F81: 14 02       ADDA   #$02
6F83: 04          FCB    $04
6F84: 19 04       ADCB   #$04
6F86: 18 6F       ADCA   #$6F
6F88: 99          ASRA
6F89: FF          FCB    $FF
6F8A: FF          FCB    $FF
6F8B: FF          FCB    $FF
6F8C: FF          FCB    $FF
6F8D: 13 01       LDB    ,?++
6F8F: FF          FCB    $FF
6F90: FF          FCB    $FF
6F91: FF          FCB    $FF
6F92: FF          FCB    $FF
6F93: 14 02       ADDA   #$02
6F95: FF          FCB    $FF
6F96: FF          FCB    $FF
6F97: FF          FCB    $FF
6F98: FF          FCB    $FF
6F99: 15 03       ADDB   #$03
6F9B: 00          FCB    $00
6F9C: 05          FCB    $05
6F9D: 06          FCB    $06
6F9E: 07          FCB    $07
6F9F: 10 02       LDA    #$02
6FA1: 6F A7 FF    LBGT   $17A3
6FA4: FF          FCB    $FF
6FA5: FF          FCB    $FF
6FA6: FF          FCB    $FF
6FA7: 12 01       LDA    ,?++
6FA9: 05          FCB    $05
6FAA: 13 6F DB 70 LDB    [$DB70]
6FAE: 70 70       BRN    $7020
6FB0: 70 70       BRN    $7022
6FB2: 79 70 82    LBLS   $E037
6FB5: 70 9B       BRN    $6F52
6FB7: 70 B4       BRN    $6F6D
6FB9: 70 C9       BRN    $6F84
6FBB: 70 E2       BRN    $6F9F
6FBD: 71 0D       BLS    $6FCC
6FBF: 71 3E       BLS    $6FFF
6FC1: 71 6F       BLS    $7032
6FC3: 71 80       BLS    $6F45
6FC5: 71 91       BLS    $6F58
6FC7: 71 A6       BLS    $6F6F
6FC9: 71 B3       BLS    $6F7E
6FCB: 6F E4 70    LBGT   $543E
6FCE: 05          FCB    $05
6FCF: 6F DB 70    LBGT   $4B42
6FD2: 26 70       ANDA   ,PC+
6FD4: 4B 71       CMPD   ,PC++
6FD6: C0 71       ROLDI  #$71
6FD8: D9          FCB    $D9
6FD9: 71 EA       BLS    $6FC5
6FDB: 01          FCB    $01
6FDC: 6F DE 02    LBGT   $4DE1
6FDF: 40 F0 A5    LDD    #$F0A5
6FE2: 20 00       SBCA   #$00
6FE4: 04          FCB    $04
6FE5: 6F ED 6F    LBGT   $5D57
6FE8: F3          FCB    $F3
6FE9: 6F F9 6F    LBGT   $695B
6FEC: FF          FCB    $FF
6FED: 02          FCB    $02
6FEE: 40 F0 A5    LDD    #$F0A5
6FF1: 00          FCB    $00
6FF2: 08 02       LEAX   ,-?
6FF4: 40 F0 A5    LDD    #$F0A5
6FF7: 04          FCB    $04
6FF8: 08 02       LEAX   ,-?
6FFA: 40 F0 A5    LDD    #$F0A5
6FFD: 10 08       LDA    #$08
6FFF: 02          FCB    $02
7000: 40 F0 A5    LDD    #$F0A5
7003: 14 08       ADDA   #$08
7005: 04          FCB    $04
7006: 70 0E       BRN    $7016
7008: 70 14       BRN    $701E
700A: 70 1A       BRN    $7026
700C: 70 20       BRN    $702E
700E: 02          FCB    $02
700F: 40 F0 B5    LDD    #$F0B5
7012: 40 08 02    LDD    #$0802
7015: 40 F0 B5    LDD    #$F0B5
7018: 44 08 02    LDY    #$0802
701B: 40 F0 B5    LDD    #$F0B5
701E: 50 08 02    CMPU   #$0802
7021: 40 F0 B5    LDD    #$F0B5
7024: 54 08 04    ADDD   #$0804
7027: 70 2F       BRN    $7058
7029: 70 35       BRN    $7060
702B: 70 3B       BRN    $7068
702D: 70 45       BRN    $7074
702F: 02          FCB    $02
7030: 40 F0 A5    LDD    #$F0A5
7033: 50 06 02    CMPU   #$0602
7036: 40 F0 A5    LDD    #$F0A5
7039: 54 04 04    ADDD   #$0404
703C: 40 F0 A5    LDD    #$F0A5
703F: 60 30       BRA    $7071
7041: 10 05       LDA    #$05
7043: 85 06       COM    ,?
7045: 02          FCB    $02
7046: 40 F0 A5    LDD    #$F0A5
7049: 64 10       BVC    $705B
704B: 04          FCB    $04
704C: 70 54       BRN    $70A2
704E: 70 5A       BRN    $70AA
7050: 70 60       BRN    $70B2
7052: 70 6A       BRN    $70BE
7054: 02          FCB    $02
7055: 40 F0 A5    LDD    #$F0A5
7058: 30 06       ORA    #$06
705A: 02          FCB    $02
705B: 40 F0 A5    LDD    #$F0A5
705E: 34 06       CMPA   #$06
7060: 04          FCB    $04
7061: 40 F0 A5    LDD    #$F0A5
7064: 40 30 10    LDD    #$3010
7067: 05          FCB    $05
7068: 84          COMB
7069: 06          FCB    $06
706A: 02          FCB    $02
706B: 40 F0 A5    LDD    #$F0A5
706E: 44 10 01    LDY    #$1001
7071: 70 73       BRN    $70E6
7073: 02          FCB    $02
7074: 40 F0 A5    LDD    #$F0A5
7077: 74 0A       BVS    $7083
7079: 01          FCB    $01
707A: 70 7C       BRN    $70F8
707C: 02          FCB    $02
707D: 40 F0 A5    LDD    #$F0A5
7080: 80          CLRA
7081: 0A 03       LEAU   ,--?
7083: 70 89       BRN    $700E
7085: 70 8F       BRN    $7016
7087: 70 95       BRN    $701E
7089: 02          FCB    $02
708A: 40 F0 A5    LDD    #$F0A5
708D: 74 08       BVS    $7097
708F: 03          FCB    $03
7090: 20 F0       SBCA   #$F0
7092: 85 90       COM    A,?
7094: 08 02       LEAX   ,-?
7096: 20 F0       SBCA   #$F0
7098: 85 98       COM    [A,?]
709A: 06          FCB    $06
709B: 03          FCB    $03
709C: 70 A2       BRN    $7040
709E: 70 A8       BRN    $7048
70A0: 70 AE       BRN    $7050
70A2: 02          FCB    $02
70A3: 40 F0 A5    LDD    #$F0A5
70A6: 80          CLRA
70A7: 08 02       LEAX   ,-?
70A9: 20 F0       SBCA   #$F0
70AB: 85 A0       COM    A,X
70AD: 08 02       LEAX   ,-?
70AF: 20 F0       SBCA   #$F0
70B1: 85 A8       COM    [A,X]
70B3: 06          FCB    $06
70B4: 04          FCB    $04
70B5: 70 BD       BRN    $7074
70B7: 70 C3       BRN    $707C
70B9: 70 A8       BRN    $7063
70BB: 70 AE       BRN    $706B
70BD: 02          FCB    $02
70BE: 40 F0 A5    LDD    #$F0A5
70C1: 74 06       BVS    $70C9
70C3: 03          FCB    $03
70C4: 40 F0 A5    LDD    #$F0A5
70C7: 80          CLRA
70C8: 08 03       LEAX   ,--?
70CA: 70 D0       BRN    $709C
70CC: 70 D6       BRN    $70A4
70CE: 70 DC       BRN    $70AC
70D0: 02          FCB    $02
70D1: 40 F0 A5    LDD    #$F0A5
70D4: 24 08       ANDA   #$08
70D6: 02          FCB    $02
70D7: 40 F0 A5    LDD    #$F0A5
70DA: 80          CLRA
70DB: 0A 02       LEAU   ,-?
70DD: 40 F0 A5    LDD    #$F0A5
70E0: 24 20       ANDA   #$20
70E2: 0F 71       PULLU  CC,X,Y,S
70E4: 01          FCB    $01
70E5: 71 07       BLS    $70EE
70E7: 71 01       BLS    $70EA
70E9: 71 07       BLS    $70F2
70EB: 71 01       BLS    $70EE
70ED: 71 07       BLS    $70F6
70EF: 71 01       BLS    $70F2
70F1: 71 07       BLS    $70FA
70F3: 71 01       BLS    $70F6
70F5: 71 07       BLS    $70FE
70F7: 71 01       BLS    $70FA
70F9: 71 01       BLS    $70FC
70FB: 71 07       BLS    $7104
70FD: 71 07       BLS    $7106
70FF: 71 07       BLS    $7108
7101: 02          FCB    $02
7102: 40 F0 A5    LDD    #$F0A5
7105: B0          ABX
7106: 08 02       LEAX   ,-?
7108: 40 F0 A5    LDD    #$F0A5
710B: B4          LMUL
710C: 07          FCB    $07
710D: 06          FCB    $06
710E: 71 1A       BLS    $712A
7110: 71 20       BLS    $7132
7112: 71 26       BLS    $713A
7114: 71 2C       BLS    $7142
7116: 71 32       BLS    $714A
7118: 71 38       BLS    $7152
711A: 02          FCB    $02
711B: 40 F0 AF    LDD    #$F0AF
711E: 00          FCB    $00
711F: 05          FCB    $05
7120: 02          FCB    $02
7121: 30 E0       ORA    #$E0
7123: 8F          RTS
7124: 10 07       LDA    #$07
7126: 02          FCB    $02
7127: 40 E0 AF    LDD    #$E0AF
712A: 04          FCB    $04
712B: 09 02       LEAY   ,-?
712D: 20 D8       SBCA   #$D8
712F: 8F          RTS
7130: 18 0B       ADCA   #$0B
7132: 03          FCB    $03
7133: 20 F0       SBCA   #$F0
7135: 85 90       COM    A,?
7137: 11 02       LDB    #$02
7139: 20 F0       SBCA   #$F0
713B: 85 98       COM    [A,?]
713D: 04          FCB    $04
713E: 06          FCB    $06
713F: 71 4B       BLS    $718C
7141: 71 51       BLS    $7194
7143: 71 57       BLS    $719C
7145: 71 5D       BLS    $71A4
7147: 71 63       BLS    $71AC
7149: 71 69       BLS    $71B4
714B: 03          FCB    $03
714C: 40 F0 AF    LDD    #$F0AF
714F: 20 05       SBCA   #$05
7151: 03          FCB    $03
7152: 30 E0       ORA    #$E0
7154: 8F          RTS
7155: 18 07       ADCA   #$07
7157: 03          FCB    $03
7158: 40 E0 AF    LDD    #$E0AF
715B: 24 09       ANDA   #$09
715D: 02          FCB    $02
715E: 20 D8       SBCA   #$D8
7160: 8F          RTS
7161: 38 0B       SETLN  #$0B
7163: 03          FCB    $03
7164: 20 F0       SBCA   #$F0
7166: 85 A0       COM    A,X
7168: 11 02       LDB    #$02
716A: 20 F0       SBCA   #$F0
716C: 85 A8       COM    [A,X]
716E: 04          FCB    $04
716F: 02          FCB    $02
7170: 71 74       BLS    $71E6
7172: 71 7A       BLS    $71EE
7174: 02          FCB    $02
7175: 20 F0       SBCA   #$F0
7177: 85 90       COM    A,?
7179: 05          FCB    $05
717A: 02          FCB    $02
717B: 20 F0       SBCA   #$F0
717D: 85 98       COM    [A,?]
717F: C0 02       ROLDI  #$02
7181: 71 85       BLS    $7108
7183: 71 8B       BLS    $7110
7185: 02          FCB    $02
7186: 20 F0       SBCA   #$F0
7188: 85 A0       COM    A,X
718A: 05          FCB    $05
718B: 02          FCB    $02
718C: 20 F0       SBCA   #$F0
718E: 85 A8       COM    [A,X]
7190: C0 04       ROLDI  #$04
7192: 71 9A       BLS    $712E
7194: 71 A0       BLS    $7136
7196: 70 8F       BRN    $7127
7198: 70 95       BRN    $712F
719A: 02          FCB    $02
719B: 40 F0 A5    LDD    #$F0A5
719E: 80          CLRA
719F: 06          FCB    $06
71A0: 03          FCB    $03
71A1: 40 F0 A5    LDD    #$F0A5
71A4: 74 08       BVS    $71AE
71A6: 03          FCB    $03
71A7: 71 AD       BLS    $7156
71A9: 70 8F       BRN    $713A
71AB: 70 95       BRN    $7142
71AD: 02          FCB    $02
71AE: 40 F0 A5    LDD    #$F0A5
71B1: 80          CLRA
71B2: 08 03       LEAX   ,--?
71B4: 71 BA       BLS    $7170
71B6: 70 A8       BRN    $7160
71B8: 70 AE       BRN    $7168
71BA: 02          FCB    $02
71BB: 40 F0 A5    LDD    #$F0A5
71BE: 74 08       BVS    $71C8
71C0: 03          FCB    $03
71C1: 71 C7       BLS    $718A
71C3: 71 CD       BLS    $7192
71C5: 71 D3       BLS    $719A
71C7: 02          FCB    $02
71C8: 40 F2 A6    LDD    #$F2A6
71CB: D0          BSETW  D,X,U
71CC: 09 02       LEAY   ,-?
71CE: 40 F2 A6    LDD    #$F2A6
71D1: D4          FCB    $D4
71D2: 0A 02       LEAU   ,-?
71D4: 40 F2 A6    LDD    #$F2A6
71D7: D0          BSETW  D,X,U
71D8: 40 02 71    LDD    #$0271
71DB: DE          FCB    $DE
71DC: 71 E4       BLS    $71C2
71DE: 02          FCB    $02
71DF: 40 F0 A5    LDD    #$F0A5
71E2: 30 08       ORA    #$08
71E4: 02          FCB    $02
71E5: 40 F0 A5    LDD    #$F0A5
71E8: 70 0D       BRN    $71F7
71EA: 01          FCB    $01
71EB: 71 ED       BLS    $71DA
71ED: 02          FCB    $02
71EE: 40 F0 BC    LDD    #$F0BC
71F1: 24 10       ANDA   #$10
71F3: 72 25       BCS    $721A
71F5: 72 36       BCS    $722D
71F7: 72 36       BCS    $722F
71F9: 72 3F       BCS    $723A
71FB: 72 48       BCS    $7245
71FD: 72 61       BCS    $7260
71FF: 72 7A       BCS    $727B
7201: 72 8F       BCS    $7192
7203: 72 A8       BCS    $71AD
7205: 72 D3       BCS    $71DA
7207: 73 04       BEQ    $720D
7209: 73 35       BEQ    $7240
720B: 73 35       BEQ    $7242
720D: 73 46       BEQ    $7255
720F: 73 5B       BEQ    $726C
7211: 73 68       BEQ    $727B
7213: 73 75       BEQ    $728A
7215: 73 96       BEQ    $71AD
7217: 72 25       BCS    $723E
7219: 73 B7       BEQ    $71D2
721B: 73 D6       BEQ    $71F3
721D: 73 E7       BEQ    $7206
721F: 74 06       BVS    $7227
7221: 74 1B       BVS    $723E
7223: 74 30       BVS    $7255
7225: 02          FCB    $02
7226: 72 2A       BCS    $7252
7228: 72 30       BCS    $725A
722A: 02          FCB    $02
722B: 40 F0 A4    LDD    #$F0A4
722E: 00          FCB    $00
722F: 0C 02       PUSHS  A
7231: 40 F0 A4    LDD    #$F0A4
7234: 04          FCB    $04
7235: 00          FCB    $00
7236: 01          FCB    $01
7237: 72 39       BCS    $7272
7239: 02          FCB    $02
723A: 40 F0 A4    LDD    #$F0A4
723D: 80          CLRA
723E: 0A 01       LEAU   ,?++
7240: 72 42       BCS    $7284
7242: 02          FCB    $02
7243: 40 F0 A4    LDD    #$F0A4
7246: 84          COMB
7247: 0A 03       LEAU   ,--?
7249: 72 4F       BCS    $729A
724B: 72 55       BCS    $72A2
724D: 72 5B       BCS    $72AA
724F: 02          FCB    $02
7250: 40 F0 A4    LDD    #$F0A4
7253: 80          CLRA
7254: 08 03       LEAX   ,--?
7256: 20 F0       SBCA   #$F0
7258: 84          COMB
7259: 30 08       ORA    #$08
725B: 02          FCB    $02
725C: 20 F0       SBCA   #$F0
725E: 84          COMB
725F: 38 06       SETLN  #$06
7261: 03          FCB    $03
7262: 72 68       BCS    $72CC
7264: 72 6E       BCS    $72D4
7266: 72 74       BCS    $72DC
7268: 02          FCB    $02
7269: 40 F0 A4    LDD    #$F0A4
726C: 84          COMB
726D: 08 02       LEAX   ,-?
726F: 20 F0       SBCA   #$F0
7271: 84          COMB
7272: 30 08       ORA    #$08
7274: 02          FCB    $02
7275: 20 F0       SBCA   #$F0
7277: 84          COMB
7278: 38 06       SETLN  #$06
727A: 04          FCB    $04
727B: 72 83       BCS    $7200
727D: 72 89       BCS    $7208
727F: 72 6E       BCS    $72EF
7281: 72 74       BCS    $72F7
7283: 02          FCB    $02
7284: 40 F0 A4    LDD    #$F0A4
7287: 80          CLRA
7288: 06          FCB    $06
7289: 03          FCB    $03
728A: 40 F0 A4    LDD    #$F0A4
728D: 84          COMB
728E: 08 03       LEAX   ,--?
7290: 72 96       BCS    $7228
7292: 72 9C       BCS    $7230
7294: 72 A2       BCS    $7238
7296: 02          FCB    $02
7297: 40 F0 A4    LDD    #$F0A4
729A: 00          FCB    $00
729B: 08 02       LEAX   ,-?
729D: 40 F0 A4    LDD    #$F0A4
72A0: 84          COMB
72A1: 0A 02       LEAU   ,-?
72A3: 40 F0 A4    LDD    #$F0A4
72A6: 00          FCB    $00
72A7: 20 0F       SBCA   #$0F
72A9: 72 C7       BCS    $7272
72AB: 72 CD       BCS    $727A
72AD: 72 C7       BCS    $7276
72AF: 72 CD       BCS    $727E
72B1: 72 C7       BCS    $727A
72B3: 72 CD       BCS    $7282
72B5: 72 C7       BCS    $727E
72B7: 72 CD       BCS    $7286
72B9: 72 C7       BCS    $7282
72BB: 72 CD       BCS    $728A
72BD: 72 C7       BCS    $7286
72BF: 72 C7       BCS    $7288
72C1: 72 CD       BCS    $7290
72C3: 72 CD       BCS    $7292
72C5: 72 CD       BCS    $7294
72C7: 02          FCB    $02
72C8: 40 F0 A3    LDD    #$F0A3
72CB: 60 08       BRA    $72D5
72CD: 02          FCB    $02
72CE: 40 F0 A4    LDD    #$F0A4
72D1: 84          COMB
72D2: 07          FCB    $07
72D3: 06          FCB    $06
72D4: 72 E0       BCS    $72B6
72D6: 72 E6       BCS    $72BE
72D8: 72 EC       BCS    $72C6
72DA: 72 F2       BCS    $72CE
72DC: 72 F8       BCS    $72D6
72DE: 72 FE       BCS    $72DE
72E0: 02          FCB    $02
72E1: 40 F0 AF    LDD    #$F0AF
72E4: 40 05 02    LDD    #$0502
72E7: 30 E0       ORA    #$E0
72E9: 8F          RTS
72EA: 50 07 02    CMPU   #$0702
72ED: 40 E0 AF    LDD    #$E0AF
72F0: 44 09 02    LDY    #$0902
72F3: 20 D8       SBCA   #$D8
72F5: 8F          RTS
72F6: 58 0B       STD    [,--?]
72F8: 03          FCB    $03
72F9: 20 F0       SBCA   #$F0
72FB: 84          COMB
72FC: 30 11       ORA    #$11
72FE: 02          FCB    $02
72FF: 20 F0       SBCA   #$F0
7301: 84          COMB
7302: 38 04       SETLN  #$04
7304: 06          FCB    $06
7305: 73 11       BEQ    $7318
7307: 73 17       BEQ    $7320
7309: 73 1D       BEQ    $7328
730B: 73 23       BEQ    $7330
730D: 73 29       BEQ    $7338
730F: 73 2F       BEQ    $7340
7311: 03          FCB    $03
7312: 40 F0 AF    LDD    #$F0AF
7315: 60 07       BRA    $731E
7317: 03          FCB    $03
7318: 30 E0       ORA    #$E0
731A: 8F          RTS
731B: 58 09       STD    [,?++]
731D: 03          FCB    $03
731E: 40 E0 AF    LDD    #$E0AF
7321: 64 0E       BVC    $7331
7323: 03          FCB    $03
7324: 20 D8       SBCA   #$D8
7326: 8F          RTS
7327: 58 03       STD    ,--?
7329: 03          FCB    $03
732A: 20 F0       SBCA   #$F0
732C: 84          COMB
732D: 30 11       ORA    #$11
732F: 02          FCB    $02
7330: 20 F0       SBCA   #$F0
7332: 84          COMB
7333: 38 04       SETLN  #$04
7335: 02          FCB    $02
7336: 73 3A       BEQ    $7372
7338: 73 40       BEQ    $737A
733A: 02          FCB    $02
733B: 20 F0       SBCA   #$F0
733D: 84          COMB
733E: 30 05       ORA    #$05
7340: 02          FCB    $02
7341: 20 F0       SBCA   #$F0
7343: 84          COMB
7344: 38 C0       SETLN  #$C0
7346: 04          FCB    $04
7347: 73 4F       BEQ    $7398
7349: 73 55       BEQ    $73A0
734B: 72 55       BCS    $73A2
734D: 72 5B       BCS    $73AA
734F: 02          FCB    $02
7350: 40 F0 A4    LDD    #$F0A4
7353: 84          COMB
7354: 06          FCB    $06
7355: 03          FCB    $03
7356: 40 F0 A4    LDD    #$F0A4
7359: 80          CLRA
735A: 08 03       LEAX   ,--?
735C: 73 62       BEQ    $73C0
735E: 72 55       BCS    $73B5
7360: 72 5B       BCS    $73BD
7362: 02          FCB    $02
7363: 40 F0 A4    LDD    #$F0A4
7366: 84          COMB
7367: 08 03       LEAX   ,--?
7369: 73 6F       BEQ    $73DA
736B: 72 6E       BCS    $73DB
736D: 72 74       BCS    $73E3
736F: 02          FCB    $02
7370: 40 F0 A4    LDD    #$F0A4
7373: 80          CLRA
7374: 08 04 73    LEAX   #$73,?
7377: 7E 73 84    LBLT   $E6FE
737A: 73 8A       BEQ    $7306
737C: 73 90       BEQ    $730E
737E: 02          FCB    $02
737F: 40 F0 A4    LDD    #$F0A4
7382: 10 08       LDA    #$08
7384: 02          FCB    $02
7385: 40 F0 A4    LDD    #$F0A4
7388: 14 08       ADDA   #$08
738A: 02          FCB    $02
738B: 40 F0 A4    LDD    #$F0A4
738E: 20 08       SBCA   #$08
7390: 02          FCB    $02
7391: 40 F0 A4    LDD    #$F0A4
7394: 24 08       ANDA   #$08
7396: 04          FCB    $04
7397: 73 9F       BEQ    $7338
7399: 73 A5       BEQ    $7340
739B: 73 AB       BEQ    $7348
739D: 73 B1       BEQ    $7350
739F: 02          FCB    $02
73A0: 40 F0 B5    LDD    #$F0B5
73A3: 60 08       BRA    $73AD
73A5: 02          FCB    $02
73A6: 40 F0 B5    LDD    #$F0B5
73A9: 64 08       BVC    $73B3
73AB: 02          FCB    $02
73AC: 40 F0 B5    LDD    #$F0B5
73AF: 70 08       BRN    $73B9
73B1: 02          FCB    $02
73B2: 40 F0 B5    LDD    #$F0B5
73B5: 74 08       BVS    $73BF
73B7: 04          FCB    $04
73B8: 73 C0       BEQ    $737A
73BA: 73 C6       BEQ    $7382
73BC: 73 D0       BEQ    $738E
73BE: 73 C0       BEQ    $7380
73C0: 02          FCB    $02
73C1: 40 F0 A4    LDD    #$F0A4
73C4: 90          TSTA
73C5: 0C 04       PUSHS  B
73C7: 40 F0 A4    LDD    #$F0A4
73CA: 94          LSRB
73CB: 30 10       ORA    #$10
73CD: 05          FCB    $05
73CE: 86          NEGA
73CF: 08 02       LEAX   ,-?
73D1: 40 F0 A4    LDD    #$F0A4
73D4: A0          ROLA
73D5: 0C 02       PUSHS  A
73D7: 73 DB       BEQ    $73B4
73D9: 73 E1       BEQ    $73BC
73DB: 02          FCB    $02
73DC: 40 F0 A3    LDD    #$F0A3
73DF: B4          LMUL
73E0: 08 02       LEAX   ,-?
73E2: 40 F0 A4    LDD    #$F0A4
73E5: A4 18       RORW   [,?+]
73E7: 04          FCB    $04
73E8: 73 F0       BEQ    $73DA
73EA: 73 F6       BEQ    $73E2
73EC: 73 FC       BEQ    $73EA
73EE: 73 F6       BEQ    $73E6
73F0: 02          FCB    $02
73F1: 40 F0 A4    LDD    #$F0A4
73F4: A4 08       RORW   [,?+]
73F6: 02          FCB    $02
73F7: 40 F0 A4    LDD    #$F0A4
73FA: B0          ABX
73FB: 06          FCB    $06
73FC: 04          FCB    $04
73FD: 40 F0 A4    LDD    #$F0A4
7400: B4          LMUL
7401: 28 10       BITA   #$10
7403: 05          FCB    $05
7404: 87          NEGB
7405: 0E 02       PULLS  A
7407: 74 0B       BVS    $7414
7409: 74 11       BVS    $741C
740B: 02          FCB    $02
740C: 40 F0 A4    LDD    #$F0A4
740F: 04          FCB    $04
7410: 05          FCB    $05
7411: 04          FCB    $04
7412: 40 F0 A4    LDD    #$F0A4
7415: C0 30       ROLDI  #$30
7417: 10 05       LDA    #$05
7419: 8C          DECA
741A: 06          FCB    $06
741B: 02          FCB    $02
741C: 74 20       BVS    $743E
741E: 74 26       BVS    $7446
7420: 02          FCB    $02
7421: 40 F0 A4    LDD    #$F0A4
7424: D0          BSETW  D,X,U
7425: 06          FCB    $06
7426: 04          FCB    $04
7427: 40 F0 A4    LDD    #$F0A4
742A: D4          FCB    $D4
742B: 30 10       ORA    #$10
742D: 05          FCB    $05
742E: 8D          DECB
742F: 0E 01       PULLS  CC
7431: 74 33       BVS    $7466
7433: 02          FCB    $02
7434: 40 F0 A4    LDD    #$F0A4
7437: C4          NEGD
7438: 40 74 6D    LDD    #$746D
743B: 74 76       BVS    $74B3
743D: 74 76       BVS    $74B5
743F: 74 7F       BVS    $74C0
7441: 74 88       BVS    $73CB
7443: 74 A9       BVS    $73EE
7445: 74 88       BVS    $73CF
7447: 74 B6       BVS    $73FF
7449: 74 CF       BVS    $741A
744B: 74 FA       BVS    $7447
744D: 75 2B       BMI    $747A
744F: 75 5C       BMI    $74AD
7451: 75 5C       BMI    $74AF
7453: 75 6D       BMI    $74C2
7455: 74 A9       BVS    $7400
7457: 75 82       BMI    $73DB
7459: 75 89       BMI    $73E4
745B: 75 AA       BMI    $7407
745D: 74 6D       BVS    $74CC
745F: 75 CB       BMI    $742C
7461: 75 E0       BMI    $7443
7463: 75 F5       BMI    $745A
7465: 75 FE       BMI    $7465
7467: 76 0F       BLT    $7478
7469: 76 24       BLT    $748F
746B: 76 55       BLT    $74C2
746D: 01          FCB    $01
746E: 74 70       BVS    $74E0
7470: 02          FCB    $02
7471: 40 F0 A6    LDD    #$F0A6
7474: 00          FCB    $00
7475: 00          FCB    $00
7476: 01          FCB    $01
7477: 74 79       BVS    $74F2
7479: 02          FCB    $02
747A: 40 F0 A6    LDD    #$F0A6
747D: A4 0A       RORW   [,-?]
747F: 01          FCB    $01
7480: 74 82       BVS    $7404
7482: 02          FCB    $02
7483: 40 F0 A6    LDD    #$F0A6
7486: B0          ABX
7487: 0A 04 74    LEAU   #$74,?
748A: 91          TSTB
748B: 74 97       BVS    $7424
748D: 74 9D       BVS    $742C
748F: 74 A3       BVS    $7434
7491: 02          FCB    $02
7492: 40 F0 A6    LDD    #$F0A6
7495: A4 08       RORW   [,?+]
7497: 03          FCB    $03
7498: 40 F0 A6    LDD    #$F0A6
749B: B0          ABX
749C: 08 02       LEAX   ,-?
749E: 20 F0       SBCA   #$F0
74A0: 86          NEGA
74A1: C0 08       ROLDI  #$08
74A3: 02          FCB    $02
74A4: 20 F0       SBCA   #$F0
74A6: 86          NEGA
74A7: C8          DECD
74A8: 06          FCB    $06
74A9: 03          FCB    $03
74AA: 74 B0       BVS    $745C
74AC: 74 9D       BVS    $744B
74AE: 74 A3       BVS    $7453
74B0: 02          FCB    $02
74B1: 40 F0 A6    LDD    #$F0A6
74B4: B0          ABX
74B5: 08 03       LEAX   ,--?
74B7: 74 BD       BVS    $7476
74B9: 74 C3       BVS    $747E
74BB: 74 C9       BVS    $7486
74BD: 02          FCB    $02
74BE: 40 F4 A6    LDD    #$F4A6
74C1: 00          FCB    $00
74C2: 08 02       LEAX   ,-?
74C4: 40 F0 A6    LDD    #$F0A6
74C7: B0          ABX
74C8: 0A 02       LEAU   ,-?
74CA: 40 F4 A6    LDD    #$F4A6
74CD: 00          FCB    $00
74CE: 20 0F       SBCA   #$0F
74D0: 74 EE       BVS    $74C0
74D2: 74 F4       BVS    $74C8
74D4: 74 EE       BVS    $74C4
74D6: 74 F4       BVS    $74CC
74D8: 74 EE       BVS    $74C8
74DA: 74 F4       BVS    $74D0
74DC: 74 EE       BVS    $74CC
74DE: 74 F4       BVS    $74D4
74E0: 74 EE       BVS    $74D0
74E2: 74 F4       BVS    $74D8
74E4: 74 EE       BVS    $74D4
74E6: 74 EE       BVS    $74D6
74E8: 74 F4       BVS    $74DE
74EA: 74 F4       BVS    $74E0
74EC: 74 F4       BVS    $74E2
74EE: 02          FCB    $02
74EF: 40 F0 A6    LDD    #$F0A6
74F2: A4 08       RORW   [,?+]
74F4: 02          FCB    $02
74F5: 40 F0 A3    LDD    #$F0A3
74F8: 64 07       BVC    $7501
74FA: 06          FCB    $06
74FB: 75 07       BMI    $7504
74FD: 75 0D       BMI    $750C
74FF: 75 13       BMI    $7514
7501: 75 19       BMI    $751C
7503: 75 1F       BMI    $7524
7505: 75 25       BMI    $752C
7507: 02          FCB    $02
7508: 40 F0 AF    LDD    #$F0AF
750B: 80          CLRA
750C: 07          FCB    $07
750D: 02          FCB    $02
750E: 30 E0       ORA    #$E0
7510: 8F          RTS
7511: 90          TSTA
7512: 09 02       LEAY   ,-?
7514: 40 E0 AF    LDD    #$E0AF
7517: 84          COMB
7518: 0E 02       PULLS  A
751A: 20 D8       SBCA   #$D8
751C: 8F          RTS
751D: 98 03       ROR    ,--?
751F: 03          FCB    $03
7520: 20 F0       SBCA   #$F0
7522: 86          NEGA
7523: C0 11       ROLDI  #$11
7525: 02          FCB    $02
7526: 20 F0       SBCA   #$F0
7528: 86          NEGA
7529: C8          DECD
752A: 04          FCB    $04
752B: 06          FCB    $06
752C: 75 38       BMI    $7566
752E: 75 3E       BMI    $756E
7530: 75 44       BMI    $7576
7532: 75 4A       BMI    $757E
7534: 75 50       BMI    $7586
7536: 75 56       BMI    $758E
7538: 03          FCB    $03
7539: 40 F0 AF    LDD    #$F0AF
753C: A0          ROLA
753D: 05          FCB    $05
753E: 02          FCB    $02
753F: 30 E0       ORA    #$E0
7541: 8F          RTS
7542: B0          ABX
7543: 07          FCB    $07
7544: 02          FCB    $02
7545: 40 E0 AF    LDD    #$E0AF
7548: A4 09       RORW   [,?++]
754A: 02          FCB    $02
754B: 20 D8       SBCA   #$D8
754D: 8F          RTS
754E: B8 0B       LSRDI  #$0B
7550: 02          FCB    $02
7551: 20 F0       SBCA   #$F0
7553: 86          NEGA
7554: C0 11       ROLDI  #$11
7556: 02          FCB    $02
7557: 20 F0       SBCA   #$F0
7559: 86          NEGA
755A: C8          DECD
755B: 04          FCB    $04
755C: 02          FCB    $02
755D: 75 61       BMI    $75C0
755F: 75 67       BMI    $75C8
7561: 02          FCB    $02
7562: 20 F0       SBCA   #$F0
7564: 86          NEGA
7565: C0 05       ROLDI  #$05
7567: 02          FCB    $02
7568: 20 F0       SBCA   #$F0
756A: 86          NEGA
756B: C8          DECD
756C: C0 04       ROLDI  #$04
756E: 74 B0       BVS    $7520
7570: 75 76       BMI    $75E8
7572: 75 7C       BMI    $75F0
7574: 74 A3       BVS    $7519
7576: 03          FCB    $03
7577: 40 F0 A6    LDD    #$F0A6
757A: A4 08       RORW   [,?+]
757C: 03          FCB    $03
757D: 20 F0       SBCA   #$F0
757F: 86          NEGA
7580: C0 08       ROLDI  #$08
7582: 03          FCB    $03
7583: 74 91       BVS    $7516
7585: 74 9D       BVS    $7524
7587: 74 A3       BVS    $752C
7589: 04          FCB    $04
758A: 75 92       BMI    $751E
758C: 75 98       BMI    $7526
758E: 75 9E       BMI    $752E
7590: 75 A4       BMI    $7536
7592: 02          FCB    $02
7593: 40 F0 A6    LDD    #$F0A6
7596: 04          FCB    $04
7597: 08 02       LEAX   ,-?
7599: 40 F0 A6    LDD    #$F0A6
759C: 10 08       LDA    #$08
759E: 02          FCB    $02
759F: 40 F0 A6    LDD    #$F0A6
75A2: 14 08       ADDA   #$08
75A4: 02          FCB    $02
75A5: 40 F0 A6    LDD    #$F0A6
75A8: 20 08       SBCA   #$08
75AA: 04          FCB    $04
75AB: 75 B3       BMI    $7560
75AD: 75 B9       BMI    $7568
75AF: 75 BF       BMI    $7570
75B1: 75 C5       BMI    $7578
75B3: 02          FCB    $02
75B4: 40 F0 B5    LDD    #$F0B5
75B7: 80          CLRA
75B8: 08 02       LEAX   ,-?
75BA: 40 F0 B5    LDD    #$F0B5
75BD: 84          COMB
75BE: 08 02       LEAX   ,-?
75C0: 40 F0 B5    LDD    #$F0B5
75C3: 90          TSTA
75C4: 08 02       LEAX   ,-?
75C6: 40 F0 B5    LDD    #$F0B5
75C9: 94          LSRB
75CA: 08 02       LEAX   ,-?
75CC: 75 D0       BMI    $759E
75CE: 75 D6       BMI    $75A6
75D0: 02          FCB    $02
75D1: 40 F0 A6    LDD    #$F0A6
75D4: 24 08       ANDA   #$08
75D6: 04          FCB    $04
75D7: 40 F0 A6    LDD    #$F0A6
75DA: 30 30       ORA    #$30
75DC: 10 05       LDA    #$05
75DE: 8E 0A       DEC    [,-?]
75E0: 02          FCB    $02
75E1: 75 E5       BMI    $75C8
75E3: 75 EB       BMI    $75D0
75E5: 02          FCB    $02
75E6: 40 F0 A6    LDD    #$F0A6
75E9: 40 08 04    LDD    #$0804
75EC: 40 F0 A6    LDD    #$F0A6
75EF: 44 30 10    LDY    #$3010
75F2: 05          FCB    $05
75F3: 8F          RTS
75F4: 0A 01       LEAU   ,?++
75F6: 75 F8       BMI    $75F0
75F8: 02          FCB    $02
75F9: 40 F0 A6    LDD    #$F0A6
75FC: 34 C0       CMPA   #$C0
75FE: 02          FCB    $02
75FF: 76 03       BLT    $7604
7601: 76 09       BLT    $760C
7603: 02          FCB    $02
7604: 40 F0 A6    LDD    #$F0A6
7607: 64 08       BVC    $7611
7609: 02          FCB    $02
760A: 40 F0 A6    LDD    #$F0A6
760D: 60 18       BRA    $7627
760F: 02          FCB    $02
7610: 76 14       BLT    $7626
7612: 76 1A       BLT    $762E
7614: 02          FCB    $02
7615: 40 F0 A6    LDD    #$F0A6
7618: 50 0A 04    CMPU   #$0A04
761B: 40 F0 A6    LDD    #$F0A6
761E: 54 28 10    ADDD   #$2810
7621: 04          FCB    $04
7622: 70 0A       BRN    $762E
7624: 07          FCB    $07
7625: 76 33       BLT    $765A
7627: 76 39       BLT    $7662
7629: 76 33       BLT    $765E
762B: 76 39       BLT    $7666
762D: 76 3F       BLT    $766E
762F: 76 45       BLT    $7676
7631: 76 4B       BLT    $767E
7633: 02          FCB    $02
7634: 40 F0 A6    LDD    #$F0A6
7637: 80          CLRA
7638: 02          FCB    $02
7639: 02          FCB    $02
763A: 40 F0 A6    LDD    #$F0A6
763D: 84          COMB
763E: 02          FCB    $02
763F: 02          FCB    $02
7640: 40 F0 A6    LDD    #$F0A6
7643: 90          TSTA
7644: 02          FCB    $02
7645: 02          FCB    $02
7646: 40 F0 A6    LDD    #$F0A6
7649: 94          LSRB
764A: 02          FCB    $02
764B: 04          FCB    $04
764C: 40 F0 A6    LDD    #$F0A6
764F: A0          ROLA
7650: 28 10       BITA   #$10
7652: 04          FCB    $04
7653: 72 0E       BCS    $7663
7655: 03          FCB    $03
7656: 76 5C       BLT    $76B4
7658: 76 62       BLT    $76BC
765A: 76 68       BLT    $76C4
765C: 02          FCB    $02
765D: 40 F0 A6    LDD    #$F0A6
7660: 70 06       BRN    $7668
7662: 02          FCB    $02
7663: 40 F0 A6    LDD    #$F0A6
7666: 74 06       BVS    $766E
7668: 04          FCB    $04
7669: 40 F0 A6    LDD    #$F0A6
766C: B4          LMUL
766D: 38 10       SETLN  #$10
766F: 04          FCB    $04
7670: 71 10       BLS    $7682
7672: 76 98       BLT    $760C
7674: 76 A9       BLT    $761F
7676: 76 A9       BLT    $7621
7678: 76 A9       BLT    $7623
767A: 76 A9       BLT    $7625
767C: 76 A9       BLT    $7627
767E: 76 A9       BLT    $7629
7680: 76 A9       BLT    $762B
7682: 76 A9       BLT    $762D
7684: 76 A9       BLT    $762F
7686: 76 A9       BLT    $7631
7688: 76 BA       BLT    $7644
768A: 76 BA       BLT    $7646
768C: 76 A9       BLT    $7637
768E: 76 A9       BLT    $7639
7690: 76 A9       BLT    $763B
7692: 76 C3       BLT    $7657
7694: 76 C3       BLT    $7659
7696: 76 D4       BLT    $766C
7698: 02          FCB    $02
7699: 76 9D       BLT    $7638
769B: 76 A3       BLT    $7640
769D: 02          FCB    $02
769E: 40 F0 A9    LDD    #$F0A9
76A1: E0          FCB    $E0
76A2: 01          FCB    $01
76A3: 02          FCB    $02
76A4: 40 F0 A9    LDD    #$F0A9
76A7: E4          FCB    $E4
76A8: 01          FCB    $01
76A9: 02          FCB    $02
76AA: 76 AE       BLT    $765A
76AC: 76 B4       BLT    $7662
76AE: 02          FCB    $02
76AF: 40 F0 AA    LDD    #$F0AA
76B2: 10 10       LDA    #$10
76B4: 02          FCB    $02
76B5: 20 F0       SBCA   #$F0
76B7: 8A          INCB
76B8: 20 40       SBCA   #$40
76BA: 01          FCB    $01
76BB: 76 BD       BLT    $767A
76BD: 02          FCB    $02
76BE: 20 F0       SBCA   #$F0
76C0: 8A          INCB
76C1: 20 C0       SBCA   #$C0
76C3: 02          FCB    $02
76C4: 76 C8       BLT    $768E
76C6: 76 CE       BLT    $7696
76C8: 02          FCB    $02
76C9: 40 F0 A9    LDD    #$F0A9
76CC: F0          FCB    $F0
76CD: 01          FCB    $01
76CE: 02          FCB    $02
76CF: 40 F0 A9    LDD    #$F0A9
76D2: F4          FCB    $F4
76D3: 01          FCB    $01
76D4: 10 76       LDA    #$76
76D6: F5          FCB    $F5
76D7: 76 FB       BLT    $76D4
76D9: 76 F5       BLT    $76D0
76DB: 76 FB       BLT    $76D8
76DD: 76 F5       BLT    $76D4
76DF: 76 FB       BLT    $76DC
76E1: 76 F5       BLT    $76D8
76E3: 76 FB       BLT    $76E0
76E5: 76 F5       BLT    $76DC
76E7: 76 FB       BLT    $76E4
76E9: 76 F5       BLT    $76E0
76EB: 76 FB       BLT    $76E8
76ED: 76 F5       BLT    $76E4
76EF: 76 FB       BLT    $76EC
76F1: 76 F5       BLT    $76E8
76F3: 76 FB       BLT    $76F0
76F5: 02          FCB    $02
76F6: 40 F0 AA    LDD    #$F0AA
76F9: 00          FCB    $00
76FA: 01          FCB    $01
76FB: 02          FCB    $02
76FC: 40 F0 AA    LDD    #$F0AA
76FF: 04          FCB    $04
7700: 01          FCB    $01
7701: 77 2B       BLE    $772E
7703: 77 3D       BLE    $7742
7705: 77 3D       BLE    $7744
7707: 77 3D       BLE    $7746
7709: 77 3D       BLE    $7748
770B: 77 3D       BLE    $774A
770D: 77 3D       BLE    $774C
770F: 77 34       BLE    $7745
7711: 77 34       BLE    $7747
7713: 77 34       BLE    $7749
7715: 77 34       BLE    $774B
7717: 77 4E       BLE    $7767
7719: 77 4E       BLE    $7769
771B: 77 3D       BLE    $775A
771D: 77 3D       BLE    $775C
771F: 77 3D       BLE    $775E
7721: 77 5F       BLE    $7782
7723: 77 5F       BLE    $7784
7725: 77 88       BLE    $76AF
7727: 77 A9       BLE    $76D2
7729: 77 BA       BLE    $76E5
772B: 01          FCB    $01
772C: 77 2E       BLE    $775C
772E: 02          FCB    $02
772F: 20 E0       SBCA   #$E0
7731: 87          NEGB
7732: 68 00 01    LBRA   $7736
7735: 77 37       BLE    $776E
7737: 02          FCB    $02
7738: 20 E0       SBCA   #$E0
773A: 87          NEGB
773B: 68 01 02    LBRA   $7840
773E: 77 42       BLE    $7782
7740: 77 48       BLE    $778A
7742: 02          FCB    $02
7743: 20 E0       SBCA   #$E0
7745: 87          NEGB
7746: A0          ROLA
7747: 20 02       SBCA   #$02
7749: 20 E0       SBCA   #$E0
774B: 87          NEGB
774C: A8 06       JMP    ,?
774E: 02          FCB    $02
774F: 77 53       BLE    $77A4
7751: 77 59       BLE    $77AC
7753: 02          FCB    $02
7754: 22 E0       SBCA   A,S
7756: 87          NEGB
7757: A8 04 02    JMP    #$02,?
775A: 20 E0       SBCA   #$E0
775C: 87          NEGB
775D: A8 C0       JMP    A,?
775F: 05          FCB    $05
7760: 77 6A       BLE    $77CC
7762: 77 70       BLE    $77D4
7764: 77 76       BLE    $77DC
7766: 77 7C       BLE    $77E4
7768: 77 82       BLE    $76EC
776A: 02          FCB    $02
776B: 20 E0       SBCA   #$E0
776D: 84          COMB
776E: E8          FCB    $E8
776F: 05          FCB    $05
7770: 02          FCB    $02
7771: 20 E0       SBCA   #$E0
7773: 86          NEGA
7774: E0          FCB    $E0
7775: 05          FCB    $05
7776: 02          FCB    $02
7777: 20 E0       SBCA   #$E0
7779: 86          NEGA
777A: E8          FCB    $E8
777B: 05          FCB    $05
777C: 02          FCB    $02
777D: 20 E0       SBCA   #$E0
777F: 86          NEGA
7780: F0          FCB    $F0
7781: 05          FCB    $05
7782: 02          FCB    $02
7783: 20 E0       SBCA   #$E0
7785: 86          NEGA
7786: F8          FCB    $F8
7787: 05          FCB    $05
7788: 07          FCB    $07
7789: 77 97       BLE    $7722
778B: 77 9D       BLE    $772A
778D: 77 97       BLE    $7726
778F: 77 9D       BLE    $772E
7791: 77 97       BLE    $772A
7793: 77 9D       BLE    $7732
7795: 77 A3       BLE    $773A
7797: 02          FCB    $02
7798: 20 D0       SBCA   #$D0
779A: 87          NEGB
779B: 98 05 02 20 ROR    #$0220,?
779F: D0          BSETW  D,X,U
77A0: 96          RORA
77A1: 30 07       ORA    #$07
77A3: 02          FCB    $02
77A4: 20 D0       SBCA   #$D0
77A6: 87          NEGB
77A7: 90          TSTA
77A8: 28 02       BITA   #$02
77AA: 77 AE       BLE    $775A
77AC: 77 B4       BLE    $7762
77AE: 02          FCB    $02
77AF: 20 E0       SBCA   #$E0
77B1: 87          NEGB
77B2: 80          CLRA
77B3: 05          FCB    $05
77B4: 02          FCB    $02
77B5: 20 E0       SBCA   #$E0
77B7: 87          NEGB
77B8: 68 0B 02    LBRA   $82BD
77BB: 77 BF       BLE    $777C
77BD: 77 C5       BLE    $7784
77BF: 02          FCB    $02
77C0: 20 E0       SBCA   #$E0
77C2: 87          NEGB
77C3: 88 20       NEG    ,X+
77C5: 02          FCB    $02
77C6: 20 00       SBCA   #$00
77C8: 67 64       BGT    $782E
77CA: 10 77       LDA    #$77
77CC: F1          FCB    $F1
77CD: 78 03 78    LBRN   $7B48
77D0: 03          FCB    $03
77D1: 78 03 78    LBRN   $7B4C
77D4: 03          FCB    $03
77D5: 78 03 78    LBRN   $7B50
77D8: 03          FCB    $03
77D9: 77 FA       BLE    $77D5
77DB: 77 FA       BLE    $77D7
77DD: 77 FA       BLE    $77D9
77DF: 77 FA       BLE    $77DB
77E1: 78 14 78    LBRN   $8C5C
77E4: 14 78       ADDA   #$78
77E6: 03          FCB    $03
77E7: 78 03 78    LBRN   $7B62
77EA: 03          FCB    $03
77EB: 78 25 78    LBRN   $9D66
77EE: 25 78       ANDB   #$78
77F0: 46 01 77    LDU    #$0177
77F3: F4          FCB    $F4
77F4: 02          FCB    $02
77F5: 20 E0       SBCA   #$E0
77F7: 87          NEGB
77F8: 68 00 01    LBRA   $77FC
77FB: 77 FD       BLE    $77FA
77FD: 02          FCB    $02
77FE: 20 E0       SBCA   #$E0
7800: 87          NEGB
7801: 68 01 02    LBRA   $7906
7804: 78 08 78    LBRN   $807F
7807: 0E 02       PULLS  A
7809: 20 E0       SBCA   #$E0
780B: 87          NEGB
780C: A0          ROLA
780D: 20 02       SBCA   #$02
780F: 20 E0       SBCA   #$E0
7811: 87          NEGB
7812: A8 06       JMP    ,?
7814: 02          FCB    $02
7815: 78 19 78    LBRN   $9190
7818: 1F 02       SUBB   ,-?
781A: 22 E0       SBCA   A,S
781C: 87          NEGB
781D: A8 04 02    JMP    #$02,?
7820: 20 E0       SBCA   #$E0
7822: 87          NEGB
7823: A8 C0       JMP    A,?
7825: 04          FCB    $04
7826: 78 2E 78    LBRN   $A6A1
7829: 34 78       CMPA   #$78
782B: 3A 78       STA    [,PC+]
782D: 40 02 20    LDD    #$0220
7830: E0          FCB    $E0
7831: 87          NEGB
7832: C0 06       ROLDI  #$06
7834: 02          FCB    $02
7835: 20 E0       SBCA   #$E0
7837: 87          NEGB
7838: C8          DECD
7839: 06          FCB    $06
783A: 02          FCB    $02
783B: 20 E0       SBCA   #$E0
783D: 87          NEGB
783E: D0          BSETW  D,X,U
783F: 06          FCB    $06
7840: 02          FCB    $02
7841: 20 E0       SBCA   #$E0
7843: 87          NEGB
7844: D8          FCB    $D8
7845: 06          FCB    $06
7846: 06          FCB    $06
7847: 78 53 78    LBRN   $CBC2
784A: 59 78       STX    [,PC+]
784C: 53 78       CMPS   [,PC+]
784E: 59 78       STX    [,PC+]
7850: 53 78       CMPS   [,PC+]
7852: 59 02       STX    ,-?
7854: 40 F0 A7    LDD    #$F0A7
7857: B0          ABX
7858: 05          FCB    $05
7859: 02          FCB    $02
785A: 40 F0 A7    LDD    #$F0A7
785D: B4          LMUL
785E: 05          FCB    $05
785F: 78 85 78    LBRN   $FDDA
7862: 97          RORB
7863: 78 97 78    LBRN   $0FDE
7866: A0          ROLA
7867: 78 A9 78    LBRN   $21E2
786A: CA          TSTD
786B: 78 A9 78    LBRN   $21E6
786E: 8E 78       DEC    [,PC+]
7870: 8E 78       DEC    [,PC+]
7872: 8E 78       DEC    [,PC+]
7874: 8E 78       DEC    [,PC+]
7876: D7          FCB    $D7
7877: 78 D7 79    LBRN   $4FF3
787A: 08 78       LEAX   [,PC+]
787C: CA          TSTD
787D: 79 17 79    LBLS   $8FF9
7880: 1E 79       SUBA   [,PC++]
7882: 1E 79       SUBA   [,PC++]
7884: 5D          FCB    $5D
7885: 01          FCB    $01
7886: 78 88 02    LBRN   $008B
7889: 40 F0 A4    LDD    #$F0A4
788C: F0          FCB    $F0
788D: 00          FCB    $00
788E: 01          FCB    $01
788F: 78 91 02    LBRN   $0994
7892: 40 F0 A4    LDD    #$F0A4
7895: F0          FCB    $F0
7896: 01          FCB    $01
7897: 01          FCB    $01
7898: 78 9A 02    LBRN   $129D
789B: 40 F0 B3    LDD    #$F0B3
789E: D4          FCB    $D4
789F: 0A 01       LEAU   ,?++
78A1: 78 A3 02    LBRN   $1BA6
78A4: 40 F0 B3    LDD    #$F0B3
78A7: E0          FCB    $E0
78A8: 0A 04 78    LEAU   #$78,?
78AB: B2          SEX
78AC: 78 B8 78    LBRN   $3127
78AF: BE 78       ASLDI  #$78
78B1: C4          NEGD
78B2: 02          FCB    $02
78B3: 40 F0 B3    LDD    #$F0B3
78B6: D4          FCB    $D4
78B7: 08 03       LEAX   ,--?
78B9: 40 F0 B3    LDD    #$F0B3
78BC: E4          FCB    $E4
78BD: 08 02       LEAX   ,-?
78BF: 20 F0       SBCA   #$F0
78C1: 93          LSRA
78C2: F0          FCB    $F0
78C3: 08 02       LEAX   ,-?
78C5: 20 F0       SBCA   #$F0
78C7: 93          LSRA
78C8: F8          FCB    $F8
78C9: 06          FCB    $06
78CA: 03          FCB    $03
78CB: 78 D1 78    LBRN   $4A46
78CE: BE 78       ASLDI  #$78
78D0: C4          NEGD
78D1: 02          FCB    $02
78D2: 40 F0 B3    LDD    #$F0B3
78D5: E0          FCB    $E0
78D6: 08 06       LEAX   ,?
78D8: 78 E4 78    LBRN   $5D53
78DB: EA          FCB    $EA
78DC: 78 F0 78    LBRN   $6957
78DF: F6          FCB    $F6
78E0: 78 FC 79    LBRN   $755C
78E3: 02          FCB    $02
78E4: 02          FCB    $02
78E5: 20 F0       SBCA   #$F0
78E7: 93          LSRA
78E8: F0          FCB    $F0
78E9: 04          FCB    $04
78EA: 02          FCB    $02
78EB: 20 F0       SBCA   #$F0
78ED: 93          LSRA
78EE: F8          FCB    $F8
78EF: 05          FCB    $05
78F0: 02          FCB    $02
78F1: 20 F0       SBCA   #$F0
78F3: 93          LSRA
78F4: F0          FCB    $F0
78F5: 06          FCB    $06
78F6: 02          FCB    $02
78F7: 20 F0       SBCA   #$F0
78F9: 93          LSRA
78FA: F8          FCB    $F8
78FB: 07          FCB    $07
78FC: 02          FCB    $02
78FD: 20 F0       SBCA   #$F0
78FF: 93          LSRA
7900: F0          FCB    $F0
7901: 08 02       LEAX   ,-?
7903: 20 F0       SBCA   #$F0
7905: 93          LSRA
7906: F8          FCB    $F8
7907: C0 04       ROLDI  #$04
7909: 78 D1 78    LBRN   $4A84
790C: B8 79       LSRDI  #$79
790E: 11 78       LDB    #$78
7910: C4          NEGD
7911: 03          FCB    $03
7912: 20 F0       SBCA   #$F0
7914: 93          LSRA
7915: F0          FCB    $F0
7916: 08 03       LEAX   ,--?
7918: 78 B2 78    LBRN   $2B93
791B: BE 78       ASLDI  #$78
791D: C4          NEGD
791E: 0D 79       PUSHU  S,Y,X,DP,CC
7920: 39 79       SETLN  [,PC++]
7922: 3F 79       TFR    B,PC
7924: 45 79       LDY    [,PC++]
7926: 4B 79       CMPD   [,PC++]
7928: 39 79       SETLN  [,PC++]
792A: 3F 79       TFR    B,PC
792C: 45 79       LDY    [,PC++]
792E: 4B 79       CMPD   [,PC++]
7930: 51 79       CMPU   [,PC++]
7932: 57 79       SUBD   [,PC++]
7934: 51 79       CMPU   [,PC++]
7936: 57 79       SUBD   [,PC++]
7938: 51 02       CMPU   ,-?
793A: 40 F0 B1    LDD    #$F0B1
793D: F4          FCB    $F4
793E: 08 02       LEAX   ,-?
7940: 40 F0 B3    LDD    #$F0B3
7943: B4          LMUL
7944: 08 02       LEAX   ,-?
7946: 40 F0 B3    LDD    #$F0B3
7949: C0 08       ROLDI  #$08
794B: 02          FCB    $02
794C: 40 F0 B3    LDD    #$F0B3
794F: C4          NEGD
7950: 08 02       LEAX   ,-?
7952: 40 F0 A4    LDD    #$F0A4
7955: F0          FCB    $F0
7956: 0A 02       LEAU   ,-?
7958: 40 F0 A4    LDD    #$F0A4
795B: F4          FCB    $F4
795C: 0A 01       LEAU   ,?++
795E: 79 60 02    LBLS   $D963
7961: 40 F0 B3    LDD    #$F0B3
7964: D0          BSETW  D,X,U
7965: 38 79       SETLN  #$79
7967: 8C          DECA
7968: 79 9E 79    LBLS   $17E4
796B: 9E 79       ASL    [,PC++]
796D: A7 79       ROLW   [,PC++]
796F: B0          ABX
7970: 79 D1 79    LBLS   $4AEC
7973: B0          ABX
7974: 79 95 79    LBLS   $0EF0
7977: 95 79       LSR    [,PC++]
7979: 95 79       LSR    [,PC++]
797B: 95 79       LSR    [,PC++]
797D: DE          FCB    $DE
797E: 79 DE 7A    LBLS   $57FB
7981: 0F 79       PULLU  CC,DP,X,Y,S
7983: D1          FCB    $D1
7984: 7A 1E 7A    LBCS   $9801
7987: 25 7A       ANDB   #$7A
7989: 25 7A       ANDB   #$7A
798B: 46 01 79    LDU    #$0179
798E: 8F          RTS
798F: 02          FCB    $02
7990: 40 F0 B4    LDD    #$F0B4
7993: F0          FCB    $F0
7994: 00          FCB    $00
7995: 01          FCB    $01
7996: 79 98 02    LBLS   $119B
7999: 40 F0 B4    LDD    #$F0B4
799C: F0          FCB    $F0
799D: 01          FCB    $01
799E: 01          FCB    $01
799F: 79 A1 02    LBLS   $1AA4
79A2: 40 F0 B6    LDD    #$F0B6
79A5: 04          FCB    $04
79A6: 10 01       LDA    #$01
79A8: 79 AA 02    LBLS   $23AD
79AB: 40 F0 B6    LDD    #$F0B6
79AE: 10 10       LDA    #$10
79B0: 04          FCB    $04
79B1: 79 B9 79    LBLS   $332D
79B4: BF 79       ASLWA  [,PC++]
79B6: C5 79       NEGW   [,PC++]
79B8: CB 02       TSTW   ,-?
79BA: 40 F0 B6    LDD    #$F0B6
79BD: 04          FCB    $04
79BE: 08 03       LEAX   ,--?
79C0: 40 F0 AD    LDD    #$F0AD
79C3: 84          COMB
79C4: 08 02       LEAX   ,-?
79C6: 20 F0       SBCA   #$F0
79C8: 8F          RTS
79C9: D8          FCB    $D8
79CA: 08 02       LEAX   ,-?
79CC: 20 F0       SBCA   #$F0
79CE: 8F          RTS
79CF: F8          FCB    $F8
79D0: 06          FCB    $06
79D1: 03          FCB    $03
79D2: 79 D8 79    LBLS   $524E
79D5: C5 79       NEGW   [,PC++]
79D7: CB 02       TSTW   ,-?
79D9: 40 F0 B6    LDD    #$F0B6
79DC: 10 08       LDA    #$08
79DE: 06          FCB    $06
79DF: 79 EB 79    LBLS   $655B
79E2: F1          FCB    $F1
79E3: 79 F7 79    LBLS   $715F
79E6: FD          FCB    $FD
79E7: 7A 03 7A    LBCS   $7D64
79EA: 09 02       LEAY   ,-?
79EC: 20 F0       SBCA   #$F0
79EE: 8F          RTS
79EF: D8          FCB    $D8
79F0: 04          FCB    $04
79F1: 02          FCB    $02
79F2: 20 F0       SBCA   #$F0
79F4: 8F          RTS
79F5: F8          FCB    $F8
79F6: 05          FCB    $05
79F7: 02          FCB    $02
79F8: 20 F0       SBCA   #$F0
79FA: 8F          RTS
79FB: D8          FCB    $D8
79FC: 06          FCB    $06
79FD: 02          FCB    $02
79FE: 20 F0       SBCA   #$F0
7A00: 8F          RTS
7A01: F8          FCB    $F8
7A02: 07          FCB    $07
7A03: 02          FCB    $02
7A04: 20 F0       SBCA   #$F0
7A06: 8F          RTS
7A07: D8          FCB    $D8
7A08: 08 02       LEAX   ,-?
7A0A: 20 F0       SBCA   #$F0
7A0C: 8F          RTS
7A0D: F8          FCB    $F8
7A0E: C0 04       ROLDI  #$04
7A10: 79 D8 79    LBLS   $528C
7A13: BF 7A       ASLWA  [,-PC]
7A15: 18 79       ADCA   #$79
7A17: CB 03       TSTW   ,--?
7A19: 20 F0       SBCA   #$F0
7A1B: 8F          RTS
7A1C: D8          FCB    $D8
7A1D: 08 03       LEAX   ,--?
7A1F: 79 B9 79    LBLS   $339B
7A22: C5 79       NEGW   [,PC++]
7A24: CB 04 7A    TSTW   #$7A,?
7A27: 2E 7A       EORA   [,-PC]
7A29: 34 7A       CMPA   #$7A
7A2B: 3A 7A       STA    [,-PC]
7A2D: 40 02 40    LDD    #$0240
7A30: F0          FCB    $F0
7A31: BA F0       RORDI  #$F0
7A33: 08 02       LEAX   ,-?
7A35: 40 F0 BA    LDD    #$F0BA
7A38: F4          FCB    $F4
7A39: 08 02       LEAX   ,-?
7A3B: 40 F0 BC    LDD    #$F0BC
7A3E: 80          CLRA
7A3F: 08 02       LEAX   ,-?
7A41: 40 F0 BC    LDD    #$F0BC
7A44: 84          COMB
7A45: 08 04 7A    LEAX   #$7A,?
7A48: 4F 7A       CMPY   [,-PC]
7A4A: 5D          FCB    $5D
7A4B: 7A 67 7A    LBCS   $E1C8
7A4E: 71 06       BLS    $7A56
7A50: 40 F0 B4    LDD    #$F0B4
7A53: F4          FCB    $F4
7A54: 50 E0 55    CMPU   #$E055
7A57: 34 30       CMPA   #$30
7A59: E0          FCB    $E0
7A5A: 55 35 05 04 ADDD   #$0504,Y
7A5E: 40 F0 B5    LDD    #$F0B5
7A61: C0 40       ROLDI  #$40
7A63: 10 55       LDA    #$55
7A65: 31 08       ORB    #$08
7A67: 04          FCB    $04
7A68: 40 F0 B6    LDD    #$F0B6
7A6B: 00          FCB    $00
7A6C: 30 10       ORA    #$10
7A6E: 7A 48 08    LBCS   $C279
7A71: 04          FCB    $04
7A72: 40 F0 B6    LDD    #$F0B6
7A75: 00          FCB    $00
7A76: 18 10       ADCA   #$10
7A78: 7A 4C 10    LBCS   $C68B
7A7B: 7A A5 7A    LBCS   $1FF8
7A7E: BF 7A       ASLWA  [,-PC]
7A80: BF 7A       ASLWA  [,-PC]
7A82: C8          DECD
7A83: 7A BF 7A    LBCS   $3A00
7A86: C8          DECD
7A87: 7A BF 7A    LBCS   $3A04
7A8A: B2          SEX
7A8B: 7A B2 7A    LBCS   $2D08
7A8E: B2          SEX
7A8F: 7A B2 7B    LBCS   $2D0D
7A92: 44 7A B2    LDY    #$7AB2
7A95: 7A C8 7A    LBCS   $4312
7A98: C8          DECD
7A99: 7A BF 7A    LBCS   $3A16
7A9C: D1          FCB    $D1
7A9D: 7B 02 7B    LBEQ   $7D1B
7AA0: 33 7B       ORB    [,--PC]
7AA2: 4D 7B       CMPX   [,--PC]
7AA4: 80          CLRA
7AA5: 01          FCB    $01
7AA6: 7A A8 04    LBCS   $22AD
7AA9: 50 F0 2D    CMPU   #$F02D
7AAC: 80          CLRA
7AAD: 40 F0 AD    LDD    #$F0AD
7AB0: 10 00       LDA    #$00
7AB2: 01          FCB    $01
7AB3: 7A B5 04    LBCS   $2FBA
7AB6: 50 F0 2D    CMPU   #$F02D
7AB9: 80          CLRA
7ABA: 40 F0 AD    LDD    #$F0AD
7ABD: 10 01       LDA    #$01
7ABF: 01          FCB    $01
7AC0: 7A C2 02    LBCS   $3CC5
7AC3: 40 F0 AD    LDD    #$F0AD
7AC6: 54 06 01    ADDD   #$0601
7AC9: 7A CB 02    LBCS   $45CE
7ACC: 40 F0 AD    LDD    #$F0AD
7ACF: 60 06       BRA    $7AD7
7AD1: 04          FCB    $04
7AD2: 7A DA 7A    LBCS   $554F
7AD5: E4          FCB    $E4
7AD6: 7A EE 7A    LBCS   $6953
7AD9: F8          FCB    $F8
7ADA: 04          FCB    $04
7ADB: 50 F0 2D    CMPU   #$F02D
7ADE: 80          CLRA
7ADF: 40 F0 AD    LDD    #$F0AD
7AE2: 10 0E       LDA    #$0E
7AE4: 04          FCB    $04
7AE5: 50 F0 2D    CMPU   #$F02D
7AE8: 88 40       NEG    ,?+
7AEA: F0          FCB    $F0
7AEB: AD 20       DXJNZ  $7B0D
7AED: 0E 04       PULLS  B
7AEF: 50 F0 2D    CMPU   #$F02D
7AF2: 80          CLRA
7AF3: 40 F0 AD    LDD    #$F0AD
7AF6: 24 0E       ANDA   #$0E
7AF8: 04          FCB    $04
7AF9: 50 F0 2D    CMPU   #$F02D
7AFC: 88 40       NEG    ,?+
7AFE: F0          FCB    $F0
7AFF: AD 30       DXJNZ  $7B31
7B01: 0E 04       PULLS  B
7B03: 7B 0B 7B    LBEQ   $8681
7B06: 15 7B       ADDB   #$7B
7B08: 1F 7B       SUBB   [,--PC]
7B0A: 29 04       BITB   #$04
7B0C: 50 F0 2D    CMPU   #$F02D
7B0F: 8A          INCB
7B10: 40 F0 AD    LDD    #$F0AD
7B13: 34 0E       CMPA   #$0E
7B15: 04          FCB    $04
7B16: 50 F0 2D    CMPU   #$F02D
7B19: 9A          ASRB
7B1A: 40 F0 AD    LDD    #$F0AD
7B1D: 40 0E 04    LDD    #$0E04
7B20: 50 F0 2D    CMPU   #$F02D
7B23: 8A          INCB
7B24: 40 F0 AD    LDD    #$F0AD
7B27: 44 0E 04    LDY    #$0E04
7B2A: 50 F0 2D    CMPU   #$F02D
7B2D: 9A          ASRB
7B2E: 40 F0 AD    LDD    #$F0AD
7B31: 50 0E 02    CMPU   #$0E02
7B34: 7B 38 7B    LBEQ   $B3B2
7B37: 3E 02       EXG    X,A
7B39: 40 F0 AD    LDD    #$F0AD
7B3C: 64 3C       BVC    $7B7A
7B3E: 03          FCB    $03
7B3F: 20 F0       SBCA   #$F0
7B41: 8D          DECB
7B42: 70 1C       BRN    $7B60
7B44: 01          FCB    $01
7B45: 7B 47 02    LBEQ   $C24A
7B48: 20 F0       SBCA   #$F0
7B4A: 8D          DECB
7B4B: 78 00 05    LBRN   $7B53
7B4E: 7B 58 7B    LBEQ   $D3CC
7B51: 62 7B       BCC    $7BCE
7B53: 6C 7B 76    LBVC   $F6CC
7B56: 7B 6C 04    LBEQ   $E75D
7B59: 40 F0 AD    LDD    #$F0AD
7B5C: C0 50       ROLDI  #$50
7B5E: D0          BSETW  D,X,U
7B5F: 6D 9C 06    LBPL   $1768
7B62: 04          FCB    $04
7B63: 40 F0 AD    LDD    #$F0AD
7B66: C4          NEGD
7B67: 30 D0       ORA    #$D0
7B69: 6D A0 04    LBPL   $1B70
7B6C: 04          FCB    $04
7B6D: 40 F0 AD    LDD    #$F0AD
7B70: D0          BSETW  D,X,U
7B71: 30 10       ORA    #$10
7B73: 6D A4 04    LBPL   $1F7A
7B76: 04          FCB    $04
7B77: 40 F0 AD    LDD    #$F0AD
7B7A: D4          FCB    $D4
7B7B: 28 E0       BITA   #$E0
7B7D: 0C 2A       PUSHS  Y,DP,A
7B7F: 06          FCB    $06
7B80: 07          FCB    $07
7B81: 7B 8F 7B    LBEQ   $0AFF
7B84: 9D          ASLB
7B85: 7B A7 7B    LBEQ   $2303
7B88: B1          DAA
7B89: 7B BB 7B    LBEQ   $3707
7B8C: C9 7B       DECW   [,--PC]
7B8E: 58 06       STD    ,?
7B90: 50 F0 2D    CMPU   #$F02D
7B93: 98 40       ROR    ,?+
7B95: F0          FCB    $F0
7B96: AD E0       DXJNZ  $7B78
7B98: 50 D0 6D    CMPU   #$D06D
7B9B: AC 08       DBJNZ  $7BA5
7B9D: 04          FCB    $04
7B9E: 60 F0       BRA    $7B90
7BA0: 6D B0 40    LBPL   $2BE3
7BA3: F0          FCB    $F0
7BA4: AD E4       DXJNZ  $7B8A
7BA6: 05          FCB    $05
7BA7: 04          FCB    $04
7BA8: 40 F0 AD    LDD    #$F0AD
7BAB: F0          FCB    $F0
7BAC: 40 10 6D    LDD    #$106D
7BAF: B4          LMUL
7BB0: 04          FCB    $04
7BB1: 04          FCB    $04
7BB2: 40 F0 AD    LDD    #$F0AD
7BB5: F4          FCB    $F4
7BB6: 20 10       SBCA   #$10
7BB8: 6D B8 08    LBPL   $33C3
7BBB: 06          FCB    $06
7BBC: 40 F0 AE    LDD    #$F0AE
7BBF: 00          FCB    $00
7BC0: 30 10       ORA    #$10
7BC2: 2D BC       EORB   #$BC
7BC4: 20 10       SBCA   #$10
7BC6: 6E 10 10    LBGE   $8BD9
7BC9: 06          FCB    $06
7BCA: 40 F0 AE    LDD    #$F0AE
7BCD: 04          FCB    $04
7BCE: 30 10       ORA    #$10
7BD0: 2D BE       EORB   #$BE
7BD2: 20 10       SBCA   #$10
7BD4: 6E 14 20    LBGE   $8FF7
7BD7: 7C 05 7C    LBVS   $8156
7BDA: 1F 7C 1F    SUBB   [#$1F,PC]
7BDD: 7C 2C 7C    LBVS   $A85C
7BE0: 1F 7C 2C    SUBB   [#$2C,PC]
7BE3: 7C 1F 7C    LBVS   $9B62
7BE6: 12 7C 12    LDA    [#$12,PC]
7BE9: 7C 12 7C    LBVS   $8E68
7BEC: 12 7C A8    LDA    [#$-58,PC]
7BEF: 7C 12 7C    LBVS   $8E6E
7BF2: 2C 7C       EORA   #$7C
7BF4: 2C 7C       EORA   #$7C
7BF6: 1F 7C 35    SUBB   [#$35,PC]
7BF9: 7C 66 7C    LBVS   $E278
7BFC: 97          RORB
7BFD: 7C B1 7C    LBVS   $2D7C
7C00: E6          FCB    $E6
7C01: 7D 0F 7D    LBMI   $8B81
7C04: 52 01 7C    CMPS   #$017C
7C07: 08 04 50    LEAX   #$50,?
7C0A: F0          FCB    $F0
7C0B: 34 00       CMPA   #$00
7C0D: 40 F0 B4    LDD    #$F0B4
7C10: 40 00 01    LDD    #$0001
7C13: 7C 15 04    LBVS   $911A
7C16: 50 F0 34    CMPU   #$F034
7C19: 00          FCB    $00
7C1A: 40 F0 B4    LDD    #$F0B4
7C1D: 40 01 01    LDD    #$0101
7C20: 7C 22 04    LBVS   $9E27
7C23: 50 F0 34    CMPU   #$F034
7C26: 0A 40       LEAU   ,?+
7C28: F0          FCB    $F0
7C29: B4          LMUL
7C2A: 84          COMB
7C2B: 06          FCB    $06
7C2C: 01          FCB    $01
7C2D: 7C 2F 02    LBVS   $AB32
7C30: 40 F0 B4    LDD    #$F0B4
7C33: 90          TSTA
7C34: 06          FCB    $06
7C35: 04          FCB    $04
7C36: 7C 3E 7C    LBVS   $BAB5
7C39: 48 7C 52    LDS    #$7C52
7C3C: 7C 5C 04    LBVS   $D843
7C3F: 50 F0 34    CMPU   #$F034
7C42: 02          FCB    $02
7C43: 40 F0 B4    LDD    #$F0B4
7C46: 44 0E 04    LDY    #$0E04
7C49: 50 F0 34    CMPU   #$F034
7C4C: 04          FCB    $04
7C4D: 40 F0 B4    LDD    #$F0B4
7C50: 50 0E 04    CMPU   #$0E04
7C53: 50 F0 34    CMPU   #$F034
7C56: 02          FCB    $02
7C57: 40 F0 B4    LDD    #$F0B4
7C5A: 54 0E 04    ADDD   #$0E04
7C5D: 50 F0 34    CMPU   #$F034
7C60: 04          FCB    $04
7C61: 40 F0 B4    LDD    #$F0B4
7C64: 60 0E       BRA    $7C74
7C66: 04          FCB    $04
7C67: 7C 6F 7C    LBVS   $EBE6
7C6A: 79 7C 83    LBLS   $F8F0
7C6D: 7C 8D 04    LBVS   $0974
7C70: 50 F0 34    CMPU   #$F034
7C73: 06          FCB    $06
7C74: 40 F0 B4    LDD    #$F0B4
7C77: 64 0E       BVC    $7C87
7C79: 04          FCB    $04
7C7A: 50 F0 34    CMPU   #$F034
7C7D: 08 40       LEAX   ,?+
7C7F: F0          FCB    $F0
7C80: B4          LMUL
7C81: 70 0E       BRN    $7C91
7C83: 04          FCB    $04
7C84: 50 F0 34    CMPU   #$F034
7C87: 06          FCB    $06
7C88: 40 F0 B4    LDD    #$F0B4
7C8B: 74 0E       BVS    $7C9B
7C8D: 04          FCB    $04
7C8E: 50 F0 34    CMPU   #$F034
7C91: 08 40       LEAX   ,?+
7C93: F0          FCB    $F0
7C94: B4          LMUL
7C95: 80          CLRA
7C96: 0E 02       PULLS  A
7C98: 7C 9C 7C    LBVS   $1917
7C9B: A2 02       ROL    ,-?
7C9D: 40 F0 B4    LDD    #$F0B4
7CA0: 94          LSRB
7CA1: 3C 02       ANDCC  #$02
7CA3: 20 F0       SBCA   #$F0
7CA5: 94          LSRB
7CA6: A0          ROLA
7CA7: 1C 02       SUBA   #$02
7CA9: 7C AB 02    LBVS   $27AE
7CAC: 20 F0       SBCA   #$F0
7CAE: 94          LSRB
7CAF: A8 00       JMP    ,?+
7CB1: 04          FCB    $04
7CB2: 7C BA 7C    LBVS   $3731
7CB5: C8          DECD
7CB6: 7C D6 7C    LBVS   $5335
7CB9: DC          FCB    $DC
7CBA: 06          FCB    $06
7CBB: 50 F0 34    CMPU   #$F034
7CBE: 3C 40       ANDCC  #$40
7CC0: F0          FCB    $F0
7CC1: B4          LMUL
7CC2: D4          FCB    $D4
7CC3: 40 10 74    LDD    #$1074
7CC6: 2C 05       EORA   #$05
7CC8: 06          FCB    $06
7CC9: 50 F0 34    CMPU   #$F034
7CCC: 3E 40       EXG    A,DP
7CCE: F0          FCB    $F0
7CCF: B4          LMUL
7CD0: E0          FCB    $E0
7CD1: 30 10       ORA    #$10
7CD3: 14 23       ADDA   #$23
7CD5: 05          FCB    $05
7CD6: 02          FCB    $02
7CD7: 40 F0 B6    LDD    #$F0B6
7CDA: 20 05       SBCA   #$05
7CDC: 04          FCB    $04
7CDD: 40 F0 B4    LDD    #$F0B4
7CE0: E4          FCB    $E4
7CE1: 30 10       ORA    #$10
7CE3: 74 38       BVS    $7D1D
7CE5: 1C 03       SUBA   #$03
7CE7: 7C ED 7C    LBVS   $6A66
7CEA: FB          FCB    $FB
7CEB: 7D 05 06    LBMI   $81F4
7CEE: 50 F0 34    CMPU   #$F034
7CF1: 20 40       SBCA   #$40
7CF3: F0          FCB    $F0
7CF4: B4          LMUL
7CF5: C0 50       ROLDI  #$50
7CF7: E0          FCB    $E0
7CF8: 14 22       ADDA   #$22
7CFA: 06          FCB    $06
7CFB: 04          FCB    $04
7CFC: 40 F0 B4    LDD    #$F0B4
7CFF: C4          NEGD
7D00: 40 10 74    LDD    #$1074
7D03: 24 05       ANDA   #$05
7D05: 04          FCB    $04
7D06: 40 F0 B4    LDD    #$F0B4
7D09: D0          BSETW  D,X,U
7D0A: 30 10       ORA    #$10
7D0C: 74 28       BVS    $7D36
7D0E: 0A 05 7D 1A LEAU   #$7D1A,?
7D12: 7D 28 7D    LBMI   $A592
7D15: 36 7D 44 7D CMPA   [#$447D,PC]
7D19: 1A 06       ADCA   ,?
7D1B: 50 F0 34    CMPU   #$F034
7D1E: 0C 40       PUSHS  U
7D20: F0          FCB    $F0
7D21: B4          LMUL
7D22: B0          ABX
7D23: 40 10 74    LDD    #$1074
7D26: 10 10       LDA    #$10
7D28: 06          FCB    $06
7D29: 50 F0 34    CMPU   #$F034
7D2C: 0C 40       PUSHS  U
7D2E: F0          FCB    $F0
7D2F: B4          LMUL
7D30: B0          ABX
7D31: 40 10 74    LDD    #$1074
7D34: 14 02       ADDA   #$02
7D36: 06          FCB    $06
7D37: 50 F0 34    CMPU   #$F034
7D3A: 0E 40       PULLS  U
7D3C: F0          FCB    $F0
7D3D: B4          LMUL
7D3E: B4          LMUL
7D3F: 50 10 74    CMPU   #$1074
7D42: 18 02       ADCA   #$02
7D44: 06          FCB    $06
7D45: 50 F0 34    CMPU   #$F034
7D48: 0E 40       PULLS  U
7D4A: F0          FCB    $F0
7D4B: B4          LMUL
7D4C: B4          LMUL
7D4D: 50 10 74    CMPU   #$1074
7D50: 1C 02       SUBA   #$02
7D52: 03          FCB    $03
7D53: 7D 59 7D    LBMI   $D6D3
7D56: 5F          FCB    $5F
7D57: 7D 65 02    LBMI   $E25C
7D5A: 40 20 B5    LDD    #$20B5
7D5D: F0          FCB    $F0
7D5E: 00          FCB    $00
7D5F: 02          FCB    $02
7D60: 40 F0 B5    LDD    #$F0B5
7D63: F0          FCB    $F0
7D64: 08 02       LEAX   ,-?
7D66: 40 F0 B5    LDD    #$F0B5
7D69: F4          FCB    $F4
7D6A: 08 7D 91 7D LEAX   [#$-6E83,PC]
7D6E: A3 7D A3 7D LSRW   [#$-5C83,PC]
7D72: B0          ABX
7D73: 7D BD 7D    LBMI   $3AF3
7D76: DA          FCB    $DA
7D77: 7D F7 7D    LBMI   $74F7
7D7A: 9A          ASRB
7D7B: 7D 9A 7D    LBMI   $17FB
7D7E: 9A          ASRB
7D7F: 7D 9A 7E    LBMI   $1800
7D82: 25 7E       ANDB   #$7E
7D84: 25 7E       ANDB   #$7E
7D86: 36 7E       CMPA   [,PC]
7D88: 53 7E       CMPS   [,PC]
7D8A: 64 7E       BVC    $7E0A
7D8C: 75 7E       BMI    $7E0C
7D8E: A6 7E       ASLW   [,PC]
7D90: D7          FCB    $D7
7D91: 01          FCB    $01
7D92: 7D 94 02    LBMI   $1197
7D95: 40 F0 B5    LDD    #$F0B5
7D98: 00          FCB    $00
7D99: 00          FCB    $00
7D9A: 01          FCB    $01
7D9B: 7D 9D 02    LBMI   $1AA0
7D9E: 40 F0 B5    LDD    #$F0B5
7DA1: 00          FCB    $00
7DA2: 01          FCB    $01
7DA3: 01          FCB    $01
7DA4: 7D A6 04    LBMI   $23AB
7DA7: 40 F0 A5    LDD    #$F0A5
7DAA: 74 1F       BVS    $7DCB
7DAC: F0          FCB    $F0
7DAD: 35 3E       CMPB   #$3E
7DAF: 0A 01       LEAU   ,?++
7DB1: 7D B3 04    LBMI   $30B8
7DB4: 40 F0 A5    LDD    #$F0A5
7DB7: 80          CLRA
7DB8: 1F EE       SUBB   [?,S]
7DBA: 35 3E       CMPB   #$3E
7DBC: 0A 03       LEAU   ,--?
7DBE: 7D C4 7D    LBMI   $423E
7DC1: CE          ABSD
7DC2: 7D D4 04    LBMI   $51C9
7DC5: 40 F0 A5    LDD    #$F0A5
7DC8: 74 1F       BVS    $7DE9
7DCA: F0          FCB    $F0
7DCB: 35 3E       CMPB   #$3E
7DCD: 08 03       LEAX   ,--?
7DCF: 20 F0       SBCA   #$F0
7DD1: 85 90       COM    A,?
7DD3: 08 02       LEAX   ,-?
7DD5: 20 F0       SBCA   #$F0
7DD7: 85 98       COM    [A,?]
7DD9: 06          FCB    $06
7DDA: 03          FCB    $03
7DDB: 7D E1 7D    LBMI   $5F5B
7DDE: EB          FCB    $EB
7DDF: 7D F1 04    LBMI   $6EE6
7DE2: 40 F0 A5    LDD    #$F0A5
7DE5: 80          CLRA
7DE6: 1F EE       SUBB   [?,S]
7DE8: 35 3E       CMPB   #$3E
7DEA: 08 02       LEAX   ,-?
7DEC: 20 F0       SBCA   #$F0
7DEE: 85 A0       COM    A,X
7DF0: 08 02       LEAX   ,-?
7DF2: 20 F0       SBCA   #$F0
7DF4: 85 A8       COM    [A,X]
7DF6: 06          FCB    $06
7DF7: 04          FCB    $04
7DF8: 7E 00 7E    LBLT   $7E79
7DFB: 0A 7D EB 7D LEAU   [#$-1483,PC]
7DFF: F1          FCB    $F1
7E00: 04          FCB    $04
7E01: 40 F0 A5    LDD    #$F0A5
7E04: 74 1F       BVS    $7E25
7E06: F0          FCB    $F0
7E07: 35 3E       CMPB   #$3E
7E09: 06          FCB    $06
7E0A: 05          FCB    $05
7E0B: 40 F0 A5    LDD    #$F0A5
7E0E: 80          CLRA
7E0F: 1F EE       SUBB   [?,S]
7E11: 35 3E       CMPB   #$3E
7E13: 08 02       LEAX   ,-?
7E15: 7E 19 7E    LBLT   $9796
7E18: 1F 02       SUBB   ,-?
7E1A: 20 F0       SBCA   #$F0
7E1C: 85 90       COM    A,?
7E1E: 05          FCB    $05
7E1F: 02          FCB    $02
7E20: 20 F0       SBCA   #$F0
7E22: 85 98       COM    [A,?]
7E24: C0 02       ROLDI  #$02
7E26: 7E 2A 7E    LBLT   $A8A7
7E29: 30 02       ORA    #$02
7E2B: 20 F0       SBCA   #$F0
7E2D: 85 A0       COM    A,X
7E2F: 05          FCB    $05
7E30: 02          FCB    $02
7E31: 20 F0       SBCA   #$F0
7E33: 85 A8       COM    [A,X]
7E35: C0 04       ROLDI  #$04
7E37: 7E 3F 7E    LBLT   $BDB8
7E3A: 49 7D CE 7D LDS    [#$-3183,PC]
7E3E: D4          FCB    $D4
7E3F: 04          FCB    $04
7E40: 40 F0 A5    LDD    #$F0A5
7E43: 80          CLRA
7E44: 1F EE       SUBB   [?,S]
7E46: 35 3E       CMPB   #$3E
7E48: 06          FCB    $06
7E49: 05          FCB    $05
7E4A: 40 F0 A5    LDD    #$F0A5
7E4D: 74 1F       BVS    $7E6E
7E4F: F0          FCB    $F0
7E50: 35 3E       CMPB   #$3E
7E52: 08 03       LEAX   ,--?
7E54: 7E 5A 7D    LBLT   $D8D4
7E57: CE          ABSD
7E58: 7D D4 04    LBMI   $525F
7E5B: 40 F0 A5    LDD    #$F0A5
7E5E: 80          CLRA
7E5F: 1F EE       SUBB   [?,S]
7E61: 35 3E       CMPB   #$3E
7E63: 08 03       LEAX   ,--?
7E65: 7E 6B 7D    LBLT   $E9E5
7E68: EB          FCB    $EB
7E69: 7D F1 04    LBMI   $6F70
7E6C: 40 F0 A5    LDD    #$F0A5
7E6F: 74 1F       BVS    $7E90
7E71: F0          FCB    $F0
7E72: 35 3E       CMPB   #$3E
7E74: 08 04 7E    LEAX   #$7E,?
7E77: 7E 7E 88    LBLT   $FD02
7E7A: 7E 92 7E    LBLT   $10FB
7E7D: 9C          ASLA
7E7E: 04          FCB    $04
7E7F: 20 F0       SBCA   #$F0
7E81: 35 38       CMPB   #$38
7E83: 40 F0 A5    LDD    #$F0A5
7E86: 00          FCB    $00
7E87: 08 04 20    LEAX   #$20,?
7E8A: F0          FCB    $F0
7E8B: 35 3A       CMPB   #$3A
7E8D: 40 F0 A5    LDD    #$F0A5
7E90: 04          FCB    $04
7E91: 08 04 20    LEAX   #$20,?
7E94: F0          FCB    $F0
7E95: 35 3C       CMPB   #$3C
7E97: 40 F0 A5    LDD    #$F0A5
7E9A: 10 08       LDA    #$08
7E9C: 04          FCB    $04
7E9D: 20 F0       SBCA   #$F0
7E9F: 35 3E       CMPB   #$3E
7EA1: 40 F0 A5    LDD    #$F0A5
7EA4: 14 08       ADDA   #$08
7EA6: 04          FCB    $04
7EA7: 7E AF 7E    LBLT   $2E28
7EAA: B9 7E       LSRWA  [,PC]
7EAC: C3 7E       CLRW   [,PC]
7EAE: CD          ABSB
7EAF: 04          FCB    $04
7EB0: 40 F0 B5    LDD    #$F0B5
7EB3: 40 23 F3    LDD    #$23F3
7EB6: 35 38       CMPB   #$38
7EB8: 08 04 40    LEAX   #$40,?
7EBB: F0          FCB    $F0
7EBC: B5          DIV    X,B
7EBD: 44 21 FC    LDY    #$21FC
7EC0: 35 3A       CMPB   #$3A
7EC2: 08 04 40    LEAX   #$40,?
7EC5: F0          FCB    $F0
7EC6: B5          DIV    X,B
7EC7: 50 20 01    CMPU   #$2001
7ECA: 35 3C       CMPB   #$3C
7ECC: 08 04 40    LEAX   #$40,?
7ECF: F0          FCB    $F0
7ED0: B5          DIV    X,B
7ED1: 54 23 FA    ADDD   #$23FA
7ED4: 35 3E       CMPB   #$3E
7ED6: 08 05 7E E2 LEAX   #$7EE2,?
7EDA: 7E E8 7E    LBLT   $675B
7EDD: F2          FCB    $F2
7EDE: 7E FC 7F    LBLT   $7B60
7EE1: 06          FCB    $06
7EE2: 02          FCB    $02
7EE3: 40 F0 B5    LDD    #$F0B5
7EE6: 00          FCB    $00
7EE7: 05          FCB    $05
7EE8: 04          FCB    $04
7EE9: 40 F0 B5    LDD    #$F0B5
7EEC: 04          FCB    $04
7EED: 20 D0       SBCA   #$D0
7EEF: 35 24       CMPB   #$24
7EF1: 06          FCB    $06
7EF2: 04          FCB    $04
7EF3: 40 F0 B5    LDD    #$F0B5
7EF6: 10 30       LDA    #$30
7EF8: 10 75       LDA    #$75
7EFA: 2C 03       EORA   #$03
7EFC: 04          FCB    $04
7EFD: 40 F0 B5    LDD    #$F0B5
7F00: 14 30       ADDA   #$30
7F02: 10 35       LDA    #$35
7F04: 26 04 04    ANDA   #$04,?
7F07: 40 F0 B5    LDD    #$F0B5
7F0A: 20 40       SBCA   #$40
7F0C: E0          FCB    $E0
7F0D: 55 30       ADDD   ,Y+
7F0F: 14 60       ADDA   #$60
7F11: 26 60       ANDA   ,S+
7F13: 80          CLRA
7F14: 60 33       BRA    $7F49
7F16: 60 40       BRA    $7F58
7F18: 60 80       BRA    $7E9A
7F1A: 60 4C       BRA    $7F68
7F1C: 60 80       BRA    $7E9E
7F1E: 60 57       BRA    $7F77
7F20: 15 13       ADDB   #$13
7F22: 16 13       ADDA   ,--?
7F24: 13 17 17 16 LDB    $1716
7F28: 13 13       LDB    ,--?
7F2A: 14 13       ADDA   #$13
7F2C: 13 17 13 13 LDB    $1313
7F30: 13 13       LDB    ,--?
7F32: 17 17 13 13 ADDB   $1313
7F36: 17 17 60 8A ADDB   $608A
7F3A: 61 74       BHI    $7FB0
7F3C: 60 C0       BRA    $7EFE
7F3E: 60 F5       BRA    $7F35
7F40: 61 74       BHI    $7FB6
7F42: 61 21       BHI    $7F65
7F44: 61 74       BHI    $7FBA
7F46: 61 4C       BHI    $7F94
7F48: 61 7B       BHI    $7FC5
7F4A: 61 8D       BHI    $7ED9
7F4C: 62 14       BCC    $7F62
7F4E: 62 66       BCC    $7FB6
7F50: 62 77       BCC    $7FC9
7F52: 62 98       BCC    $7EEC
7F54: 62 A2       BCC    $7EF8
7F56: 62 B6       BCC    $7F0E
7F58: 62 D0       BCC    $7F2A
7F5A: 62 E4       BCC    $7F40
7F5C: 28 E8       BITA   #$E8
7F5E: 30 18       ORA    #$18
7F60: 20 28       SBCA   #$28
7F62: 00          FCB    $00
7F63: 28 38       BITA   #$38
7F65: E0          FCB    $E0
7F66: 28 E0       BITA   #$E0
7F68: 18 F0       ADCA   #$F0
7F6A: 10 00       LDA    #$00
7F6C: 1C 10       SUBA   #$10
7F6E: 30 20       ORA    #$20
7F70: 40 10 40    LDD    #$1040
7F73: F0          FCB    $F0
7F74: 7F 78 7F    LBLE   $F7F6
7F77: 82 34 E8    CLR    #$-18,Y
7F7A: 1C E8       SUBA   #$E8
7F7C: 20 28       SBCA   #$28
7F7E: 7F 00 20    LBLE   $7FA1
7F81: 28 50       BITA   #$50
7F83: D8          FCB    $D8
7F84: 50 F8 30    CMPU   #$F830
7F87: 28 7F       BITA   #$7F
7F89: 00          FCB    $00
7F8A: 7F 00 7F    LBLE   $800C
7F8D: 00          FCB    $00
7F8E: 34 E8       CMPA   #$E8
7F90: 7F 98 7F    LBLE   $1812
7F93: 9E 7F A8 7F ASL    [$A87F]
7F97: B2          SEX
7F98: 08 00       LEAX   ,?+
7F9A: 20 18       SBCA   #$18
7F9C: 30 28       ORA    #$28
7F9E: 08 00       LEAX   ,?+
7FA0: 20 18       SBCA   #$18
7FA2: 30 28       ORA    #$28
7FA4: 40 18 20    LDD    #$1820
7FA7: 28 08       BITA   #$08
7FA9: 00          FCB    $00
7FAA: 30 20       ORA    #$20
7FAC: 48 00 30    LDS    #$0030
7FAF: 20 08       SBCA   #$08
7FB1: 08 08       LEAX   [,?+]
7FB3: 00          FCB    $00
7FB4: 20 18       SBCA   #$18
7FB6: 30 28       ORA    #$28
7FB8: 40 18 48    LDD    #$1848
7FBB: 00          FCB    $00
7FBC: 30 20       ORA    #$20
7FBE: 08 08       LEAX   [,?+]
7FC0: 7F C4 7F    LBLE   $4442
7FC3: CC          ABSA
7FC4: 28 00       BITA   #$00
7FC6: 28 00       BITA   #$00
7FC8: 28 28       BITA   #$28
7FCA: 28 08       BITA   #$08
7FCC: 28 00       BITA   #$00
7FCE: 28 28       BITA   #$28
7FD0: 1C 20       SUBA   #$20
7FD2: 10 08       LDA    #$08
7FD4: 30 20       ORA    #$20
7FD6: 30 28       ORA    #$28
7FD8: 28 18       BITA   #$18
7FDA: 30 18       ORA    #$18
7FDC: 20 20       SBCA   #$20
7FDE: 28 28       BITA   #$28
7FE0: 7F E4 7F    LBLE   $6462
7FE3: EA          FCB    $EA
7FE4: 28 18       BITA   #$18
7FE6: 28 18       BITA   #$18
7FE8: 28 18       BITA   #$18
7FEA: 7F 00 28    LBLE   $8015
7FED: 28 20       BITA   #$20
7FEF: 28 7F       BITA   #$7F
7FF1: 00          FCB    $00
7FF2: 1C E0       SUBA   #$E0
7FF4: 20 20       SBCA   #$20
7FF6: 28 18       BITA   #$18
7FF8: 3C F0       ANDCC  #$F0
7FFA: FF          FCB    $FF
7FFB: FF          FCB    $FF
7FFC: FF          FCB    $FF
7FFD: FF          FCB    $FF
7FFE: FF          FCB    $FF
7FFF: FF          FCB    $FF
