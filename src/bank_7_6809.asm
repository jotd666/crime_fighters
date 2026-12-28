lb7_6000:   ; [global]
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
6020: 46 7E EC    LDU    #jump_table_7eec
6023: 9C          ASLA
6024: A8 D8       JMP    [A,U]        ; [indirect_jump] [nb_entries=0]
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
lb7_6081:		; [global]
6081: 42 7F 14    LDX    #jump_table_7f14
6084: 12 34 33    LDA    #$33,Y
6087: 9C          ASLA
6088: A8 A8       JMP    [A,X]        ; [indirect_jump] [nb_entries=6]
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

lb7_6175:   ; [global]
6175: 42 7F 26    LDX    #jump_table_7f26
6178: 9C          ASLA
6179: A8 A8       JMP    [A,X]        ; [indirect_jump] [nb_entries=0]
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
jump_table_7eec:
jump_table_7f14:
	dc.w	$6033	; $7f14
	dc.w	$6040	; $7f16
	dc.w	$6080	; $7f18
	dc.w	$604c	; $7f1a
	dc.w	$6080	; $7f1c
	dc.w	$6057	; $7f1e
jump_table_7f26:
