lb9_6000:   ; [global]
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
601C: 42 63 05    LDX    #jump_table_6305
601F: A8 A8       JMP    [A,X]	; [indirect_jump] [nb_entries=5]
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
jump_table_6305:
	dc.w	$6021	; $6305
	dc.w	$604a	; $6307
	dc.w	$6064	; $6309
	dc.w	$608a	; $630b
	dc.w	$60d8	; $630d
