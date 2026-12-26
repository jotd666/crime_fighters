
;	map(0x0000, 0x03ff).m(m_bank0000, FUNC(address_map_bank_device::amap8));
;	map(0x0400, 0x1fff).ram();
;	map(0x2000, 0x5fff).rw(FUNC(crimfght_state::k052109_051960_r), FUNC(crimfght_state::k052109_051960_w));   /* video RAM + sprite RAM */
; 2000-27ff: layer FIX tilemap (code)
; 2800-2fff: layer A tilemap (code)
; 3000-37ff: layer B tilemap (code)
; 380c-3833: B y scroll
; 3a00-3bff: B x scroll

;	map(0x3f80, 0x3f80).portr("SYSTEM");
;	map(0x3f81, 0x3f81).portr("P1");
;	map(0x3f82, 0x3f82).portr("P2");
;	map(0x3f83, 0x3f83).portr("DSW2");
;	map(0x3f84, 0x3f84).portr("DSW3");
;	map(0x3f85, 0x3f85).portr("P3");
;	map(0x3f86, 0x3f86).portr("P4");
;	map(0x3f87, 0x3f87).portr("DSW1");
;	map(0x3f88, 0x3f88).mirror(0x03).r("watchdog", FUNC(watchdog_timer_device::reset_r)).w(FUNC(crimfght_state::crimfght_coin_w)); // 051550
;	map(0x3f8c, 0x3f8c).mirror(0x03).w(FUNC(crimfght_state::sound_w));
;	map(0x6000, 0x7fff).bankr("rombank");                        /* banked ROM */
;	map(0x8000, 0xffff).rom().region("maincpu", 0x18000);
;}

;
;void crimfght_state::bank0000_map(address_map &map)
;{
;	map(0x0000, 0x03ff).ram();
;	map(0x0400, 0x07ff).ram().w(m_palette, FUNC(palette_device::write8)).share("palette");
;}
;
; there are 16 banks
;
; banks which contain code are 1,3,7,9,10. Valid banks range from [0-12[
; higher banks show a slice of ROM.


watchdog_3f88 = $3f88
current_bank_ba = $ba
sound_3f8c = $3f8c
x_scroll_shadow_0552= $552
x_scroll_3a00 = $3a00
system_3f80 = $3f80
player_2_port_3f81 = $3f81
player_2_port_3f82 = $3f82
dsw2_3f83 = $3f83
dsw3_3f84 = $3f84

boot_8000:  ; [global]
8000: 10 12       LDA    #$12
8002: 3A 07 7C 00 STA    $7C00
8006: 48 1F FF    LDS    #$1FFF		; set stack
8009: 10 04       LDA    #$04
800B: 0C 02       PUSHS  A
800D: 0E 08       PULLS  DP
800F: 10 80       LDA    #$80
8011: 3A 07 3F 9C STA    $3F9C
8015: 12 07 3F 88 LDA    watchdog_3f88
8019: 80          CLRA
801A: 89          INCA
801B: 63 FD       BNE    $801A
801D: 42 F0 00    LDX    #$F000
8020: 10 00       LDA    #$00
8022: 3A 07 3E 80 STA    $3E80
8026: 3A 07 58 00 STA    $5800
802A: 3A 07 58 01 STA    $5801
802E: 3A 07 3C 80 STA    $3C80
8032: AE          NOP
8033: AE          NOP
8034: AE          NOP
8035: AE          NOP
8036: AE          NOP
8037: AE          NOP
8038: AE          NOP
8039: AE          NOP
803A: 08 24 01    LEAX   #$01,X
803D: 63 E1       BNE    $8020
803F: 12 07 3F 88 LDA    watchdog_3f88
8043: 80          CLRA
8044: 81          CLRB
8045: 42 00 00    LDX    #$0000
8048: 58 21       STD    ,X++
804A: 4C 3B FF    CMPX   #$3BFF
804D: 72 F9       BCS    $8048
804F: 12 07 3F 88 LDA    watchdog_3f88
8053: 80          CLRA
8054: 81          CLRB
8055: 42 40 00    LDX    #$4000
8058: 58 21       STD    ,X++
805A: 4C 5F FF    CMPX   #$5FFF
805D: 72 F9       BCS    $8058
805F: 38 A0       SETLN  #$A0		; bit 5 switches memory/color
8061: 43 07 3F 88 LDX    watchdog_3f88
8065: 42 00 00    LDX    #$0000
8068: 58 21       STD    ,X++
806A: 4C 03 FF    CMPX   #$03FF
806D: 72 F9       BCS    $8068
806F: 38 80       SETLN  #$80
8071: 82 C4 01    CLR    <$01
8074: 38 80       SETLN  #$80
8076: 12 07 3F 88 LDA    watchdog_3f88
807A: 40 00 00    LDD    #$0000
807D: 42 00 00    LDX    #$0000
8080: 58 26       STD    ,X
8082: 4B 21       CMPD   ,X++
8084: 73 0A       BEQ    $8090
8086: 12 C4 01    LDA    <$01
8089: 30 01       ORA    #$01
808B: 3A C4 01    STA    <$01
808E: 60 0A       BRA    $809A
8090: 4C 1F FF    CMPX   #$1FFF
8093: 72 EB       BCS    $8080
8095: 54 55 55    ADDD   #$5555
8098: 62 E3       BCC    $807D
809A: 38 A0       SETLN  #$A0
809C: 12 07 3F 88 LDA    watchdog_3f88
80A0: 40 00 00    LDD    #$0000
80A3: 42 00 00    LDX    #$0000
80A6: 3A 26       STA    ,X
80A8: 36 21       CMPA   ,X++
80AA: 73 0A       BEQ    $80B6
80AC: 12 C4 01    LDA    <$01
80AF: 30 02       ORA    #$02
80B1: 3A C4 01    STA    <$01
80B4: 60 09       BRA    $80BF
80B6: 4C 03 FF    CMPX   #$03FF
80B9: 72 EB       BCS    $80A6
80BB: 14 55       ADDA   #$55
80BD: 62 E4       BCC    $80A3
80BF: 12 07 3F 88 LDA    watchdog_3f88
80C3: 80          CLRA
80C4: 81          CLRB
80C5: 42 00 01    LDX    #$0001
80C8: 3A 26       STA    ,X
80CA: 36 21       CMPA   ,X++
80CC: 73 0A       BEQ    $80D8
80CE: 12 C4 01    LDA    <$01
80D1: 30 04       ORA    #$04
80D3: 3A C4 01    STA    <$01
80D6: 60 09       BRA    $80E1
80D8: 4C 04 00    CMPX   #$0400
80DB: 72 EB       BCS    $80C8
80DD: 14 55       ADDA   #$55
80DF: 62 E4       BCC    $80C5
80E1: 12 07 3F 88 LDA    watchdog_3f88
80E5: 80          CLRA
80E6: 81          CLRB
80E7: 42 20 00    LDX    #$2000
80EA: 58 26       STD    ,X
80EC: 4B 21       CMPD   ,X++
80EE: 73 0A       BEQ    $80FA
80F0: 12 C4 01    LDA    <$01
80F3: 30 08       ORA    #$08
80F5: 3A C4 01    STA    <$01
80F8: 60 0A       BRA    $8104
80FA: 4C 3B FC    CMPX   #$3BFC
80FD: 72 EB       BCS    $80EA
80FF: 54 55 55    ADDD   #$5555
8102: 62 E3       BCC    $80E7
8104: 12 07 3F 88 LDA    watchdog_3f88
8108: 80          CLRA
8109: 81          CLRB
810A: 42 40 00    LDX    #$4000
810D: 58 26       STD    ,X
810F: 4B 21       CMPD   ,X++
8111: 73 0A       BEQ    $811D
8113: 12 C4 01    LDA    <$01
8116: 30 10       ORA    #$10
8118: 3A C4 01    STA    <$01
811B: 60 2D       BRA    $814A
811D: 4C 57 FF    CMPX   #$57FF
8120: 72 EB       BCS    $810D
8122: 54 55 55    ADDD   #$5555
8125: 62 E3       BCC    $810A
8127: 12 07 3F 88 LDA    watchdog_3f88
812B: 80          CLRA
812C: 81          CLRB
812D: 42 58 08    LDX    #$5808
8130: 58 26       STD    ,X
8132: 4B 21       CMPD   ,X++
8134: 73 0A       BEQ    $8140
8136: 12 C4 01    LDA    <$01
8139: 30 10       ORA    #$10
813B: 3A C4 01    STA    <$01
813E: 60 0A       BRA    $814A
8140: 4C 5B FF    CMPX   #$5BFF
8143: 72 EB       BCS    $8130
8145: 54 55 55    ADDD   #$5555
8148: 62 E3       BCC    $812D
814A: 12 07 3F 88 LDA    watchdog_3f88
814E: 80          CLRA
814F: 81          CLRB
8150: 42 5C 00    LDX    #$5C00
8153: 58 26       STD    ,X
8155: 4B 21       CMPD   ,X++
8157: 73 0A       BEQ    $8163
8159: 12 C4 01    LDA    <$01
815C: 30 20       ORA    #$20
815E: 3A C4 01    STA    <$01
8161: 60 0A       BRA    $816D
8163: 4C 5F FF    CMPX   #$5FFF
8166: 72 EB       BCS    $8153
8168: 54 55 55    ADDD   #$5555
816B: 62 E3       BCC    $8150
816D: 38 A0       SETLN  #$A0
816F: 12 07 3F 88 LDA    watchdog_3f88
8173: 40 00 00    LDD    #$0000
8176: 42 00 00    LDX    #$0000
8179: 58 21       STD    ,X++
817B: 4C 03 FF    CMPX   #$03FF
817E: 72 F9       BCS    $8179
8180: 38 80       SETLN  #$80
8182: 12 07 3F 88 LDA    watchdog_3f88
8186: 40 00 00    LDD    #$0000
8189: 42 00 00    LDX    #$0000
818C: 58 21       STD    ,X++
818E: 58 21       STD    ,X++
8190: 4C 3B FC    CMPX   #$3BFC
8193: 72 F7       BCS    $818C
8195: 12 07 3F 88 LDA    watchdog_3f88
8199: 40 00 00    LDD    #$0000
819C: 42 40 00    LDX    #$4000
819F: 58 21       STD    ,X++
81A1: 58 21       STD    ,X++
81A3: 4C 5F FF    CMPX   #$5FFF
81A6: 72 F7       BCS    $819F
81A8: 12 07 3F 88 LDA    watchdog_3f88
81AC: 42 40 00    LDX    #$4000
81AF: 40 10 10    LDD    #$1010
81B2: 58 21       STD    ,X++
81B4: 58 21       STD    ,X++
81B6: 4C 57 FF    CMPX   #$57FF
81B9: 71 F7       BLS    $81B2
81BB: 38 A0       SETLN  #$A0
81BD: 42 00 80    LDX    #$0080
81C0: 46 EF 2A    LDU    #$EF2A
81C3: 41 51       LDD    ,U++
81C5: 58 21       STD    ,X++
81C7: 4C 00 9F    CMPX   #$009F
81CA: 72 F7       BCS    $81C3
81CC: 38 80       SETLN  #$80
81CE: 44 EF 26    LDY    #$EF26
81D1: 10 80       LDA    #$80
81D3: 3A C4 BA    STA    <current_bank_ba
81D6: 42 80 00    LDX    #$8000
81D9: 40 00 00    LDD    #$0000
81DC: 58 C4 AD    STD    <$AD
81DF: AB 01 02    LBSR   $82E4
81E2: 0C 06       PUSHS  D
81E4: 0E 40       PULLS  U
81E6: 12 07 3F 88 LDA    watchdog_3f88
81EA: 39 C4 BA    SETLN  <current_bank_ba
81ED: 8B C4 BA    INC    <current_bank_ba
81F0: AB 00 E8    LBSR   $82DB
81F3: 0A D7       LEAU   D,U
81F5: 12 07 3F 88 LDA    watchdog_3f88
81F9: 12 C4 BA    LDA    <current_bank_ba
81FC: 34 8C       CMPA   #$8C
81FE: 63 E6       BNE    $81E6
8200: 0C 40       PUSHS  U
8202: 0E 06       PULLS  D
8204: AE          NOP
8205: AE          NOP
8206: 4B 36       CMPD   ,Y
8208: 73 08       BEQ    $8212
820A: 12 C4 00    LDA    <$00
820D: 30 01       ORA    #$01
820F: 3A C4 00    STA    <$00
8212: 46 EF CC    LDU    #$EFCC
8215: AB 02 34    LBSR   $844C
8218: 12 C4 01    LDA    <$01
821B: 63 08       BNE    $8225
821D: 46 EF E5    LDU    #$EFE5
8220: AB 02 29    LBSR   $844C
8223: 60 4E       BRA    $8273
8225: 12 C4 01    LDA    <$01
8228: 28 01       BITA   #$01
822A: 73 03       BEQ    $822F
822C: 46 EF F9    LDU    #$EFF9
822F: AB 02 1A    LBSR   $844C
8232: 12 C4 01    LDA    <$01
8235: 28 02       BITA   #$02
8237: 73 03       BEQ    $823C
8239: 46 F0 0D    LDU    #$F00D
823C: AB 02 0D    LBSR   $844C
823F: 12 C4 01    LDA    <$01
8242: 28 04       BITA   #$04
8244: 73 03       BEQ    $8249
8246: 46 F0 21    LDU    #$F021
8249: AB 02 00    LBSR   $844C
824C: 12 C4 01    LDA    <$01
824F: 28 08       BITA   #$08
8251: 73 03       BEQ    $8256
8253: 46 F0 35    LDU    #$F035
8256: AB 01 F3    LBSR   $844C
8259: 12 C4 01    LDA    <$01
825C: 28 10       BITA   #$10
825E: 73 03       BEQ    $8263
8260: 46 F0 49    LDU    #$F049
8263: AB 01 E6    LBSR   $844C
8266: 12 C4 01    LDA    <$01
8269: 28 20       BITA   #$20
826B: 73 03       BEQ    $8270
826D: 46 F0 5D    LDU    #$F05D
8270: AB 01 D9    LBSR   $844C
8273: 12 C4 00    LDA    <$00
8276: 63 08       BNE    $8280
8278: 46 F0 85    LDU    #$F085
827B: AB 01 CE    LBSR   $844C
827E: 60 06       BRA    $8286
8280: 46 F0 99    LDU    #$F099
8283: AB 01 C6    LBSR   $844C
8286: 12 07 3F 88 LDA    watchdog_3f88
828A: 80          CLRA
828B: 81          CLRB
828C: 3A C4 DD    STA    <$DD
828F: 3A 07 58 00 STA    $5800
8293: 3A C4 BC    STA    <$BC
8296: 3A 07 58 01 STA    $5801
829A: 3A C4 BD    STA    <$BD
829D: 3A C4 BB    STA    <$BB
82A0: 40 10 32    LDD    #$1032
82A3: 58 07 05 4E STD    $054E
82A7: 3A 07 3D 80 STA    $3D80
82AB: 3B 07 3F 00 STB    $3F00
82AF: 10 80       LDA    #$80
82B1: 3A C4 BA    STA    <current_bank_ba
82B4: 39 C4 BA    SETLN  <current_bank_ba
82B7: 80          CLRA
82B8: 46 00 00    LDU    #$0000
82BB: 42 00 00    LDX    #$0000
82BE: 11 0F       LDB    #$0F
82C0: 08 24 01    LEAX   #$01,X
82C3: 63 FB       BNE    $82C0
82C5: 12 07 3F 88 LDA    watchdog_3f88
82C9: 8D          DECB
82CA: 63 F4       BNE    $82C0
82CC: 41 C4 00    LDD    <$00
82CF: 6B FD 6D    LBNE   $803F
82D2: 40 00 00    LDD    #$0000
82D5: 58 C4 00    STD    <$00
82D8: 68 00 4B    LBRA   $8326
82DB: 42 60 00    LDX    #$6000
82DE: 40 80 00    LDD    #$8000
82E1: 58 C4 AD    STD    <$AD
82E4: 80          CLRA
82E5: 81          CLRB
82E6: 17 20       ADDB   ,X+
82E8: 62 01       BCC    $82EB
82EA: 89          INCA
82EB: 4D C4 AD    CMPX   <$AD
82EE: 63 F6       BNE    $82E6
82F0: 8F          RTS
82F1: 43 C4 12    LDX    <$12
82F4: 58 21       STD    ,X++
82F6: 4C 04 7F    CMPX   #$047F
82F9: 71 03       BLS    $82FE
82FB: 42 04 40    LDX    #$0440
82FE: 59 C4 12    STX    <$12
8301: 8F          RTS
8302: 24 7F       ANDA   #$7F
8304: 44 FF FF    LDY    #$FFFF
8307: 5A 21       STY    ,X++
8309: 4C 04 7F    CMPX   #$047F
830C: 71 03       BLS    $8311
830E: 42 04 40    LDX    #$0440
8311: 59 C4 14    STX    <$14
8314: AA 0B       BSR    $8321
8316: 80          CLRA
8317: 43 C4 14    LDX    <$14
831A: 41 26       LDD    ,X
831C: 9C          ASLA
831D: 62 E3       BCC    $8302
831F: 60 F5       BRA    $8316
8321: 42 EF 4A    LDX    #jump_table_ef4a
8324: A8 A8       JMP    [A,X]	; [indirect_jump] [nb_entries=15]
8326: 12 07 3F 88 LDA    watchdog_3f88
832A: 80          CLRA
832B: 42 04 40    LDX    #$0440
832E: 59 C4 14    STX    <$14
8331: 59 C4 12    STX    <$12
8334: 40 FF FF    LDD    #$FFFF
8337: 58 21       STD    ,X++
8339: 4C 04 7F    CMPX   #$047F
833C: 71 F9       BLS    $8337
833E: 12 07 3F 88 LDA    watchdog_3f88
8342: 42 04 80    LDX    #$0480
8345: 59 C4 16    STX    <$16
8348: 59 C4 18    STX    <$18
834B: 12 07 3F 87 LDA    $3F87
834F: 83          COMA
8350: 3A C4 A0    STA    <$A0
8353: 12 07 3F 83 LDA    dsw2_3f83
8357: 83          COMA
8358: 3A C4 A1    STA    <$A1
835B: 12 07 3F 84 LDA    dsw3_3f84
835F: 11 00       LDB    #$00
8361: 24 40       ANDA   #$40
8363: 63 02       BNE    $8367
8365: 11 FF       LDB    #$FF
8367: 3B 07 05 1A STB    $051A
836B: 12 07 3F 88 LDA    watchdog_3f88
836F: 80          CLRA
8370: 12 C4 A0    LDA    <$A0
8373: 24 0F       ANDA   #$0F
8375: 34 0F       CMPA   #$0F
8377: 63 03       BNE    $837C
8379: 3A C4 1D    STA    <$1D
837C: 42 EF AC    LDX    #$EFAC
837F: 12 A0       LDA    A,X
8381: 3F 90       TFR    A,B
8383: 24 F0       ANDA   #$F0
8385: 93          LSRA
8386: 93          LSRA
8387: 93          LSRA
8388: 93          LSRA
8389: 25 0F       ANDB   #$0F
838B: 58 C4 1E    STD    <$1E
838E: 12 C4 A0    LDA    <$A0
8391: 24 F0       ANDA   #$F0
8393: 93          LSRA
8394: 93          LSRA
8395: 93          LSRA
8396: 93          LSRA
8397: 42 EF BC    LDX    #$EFBC
839A: 12 A0       LDA    A,X
839C: 3F 90       TFR    A,B
839E: 24 F0       ANDA   #$F0
83A0: 93          LSRA
83A1: 93          LSRA
83A2: 93          LSRA
83A3: 93          LSRA
83A4: 25 0F       ANDB   #$0F
83A6: 58 C4 23    STD    <$23
83A9: 12 07 3F 88 LDA    watchdog_3f88
83AD: 12 C4 A1    LDA    <$A1
83B0: 24 03       ANDA   #$03
83B2: 89          INCA
83B3: 3A 07 06 02 STA    $0602
83B7: 12 C4 A1    LDA    <$A1
83BA: 24 60       ANDA   #$60
83BC: 93          LSRA
83BD: 93          LSRA
83BE: 93          LSRA
83BF: 93          LSRA
83C0: 93          LSRA
83C1: 3A 07 05 15 STA    $0515
83C5: 13 C4 A1    LDB    <$A1
83C8: 25 80       ANDB   #$80
83CA: B2          SEX
83CB: 3A 07 06 03 STA    $0603
83CF: 81          CLRB
83D0: 12 07 3F 84 LDA    dsw3_3f84
83D4: 28 01       BITA   #$01
83D6: 63 0D       BNE    $83E5
83D8: 11 01       LDB    #$01
83DA: 3B 07 3E 80 STB    $3E80
83DE: 12 C4 BC    LDA    <$BC
83E1: 30 08       ORA    #$08
83E3: 60 09       BRA    $83EE
83E5: 3B 07 3E 80 STB    $3E80
83E9: 12 C4 BC    LDA    <$BC
83EC: 24 F7       ANDA   #$F7
83EE: 3A 07 58 00 STA    $5800
83F2: 3A C4 BC    STA    <$BC
83F5: 12 07 3F 84 LDA    dsw3_3f84
83F9: 28 04       BITA   #$04
83FB: 73 04       BEQ    $8401
83FD: 8B 07 05 1A INC    $051A
8401: 12 07 3F 88 LDA    watchdog_3f88
8405: 80          CLRA
8406: 12 C4 BC    LDA    <$BC
8409: 30 01       ORA    #$01
840B: 3A C4 BC    STA    <$BC
840E: 3A 07 58 00 STA    $5800
8412: 12 07 3E 80 LDA    $3E80
8416: 30 02       ORA    #$02
8418: 3A 07 3E 80 STA    $3E80
841C: 3C EF       ANDCC  #$EF
841E: 10 00       LDA    #$00
8420: 3A 07 3C 80 STA    $3C80
8424: 40 70 70    LDD    #$7070
8427: 58 07 05 A2 STD    $05A2
842B: 58 07 05 A4 STD    $05A4
842F: 46 EF 66    LDU    #$EF66
8432: 42 1A 40    LDX    #$1A40
8435: 10 23       LDA    #$23
8437: 3A C4 AA    STA    <$AA
843A: 41 51       LDD    ,U++
843C: 58 21       STD    ,X++
843E: 8E C4 AA    DEC    <$AA
8441: 63 F7       BNE    $843A
8443: 42 60 00    LDX    #$6000
8446: AB 29 22    LBSR   $AD6B
8449: 68 FE CA    LBRA   $8316
844C: 81          CLRB
844D: 43 51       LDX    ,U++
844F: 12 50       LDA    ,U+
8451: 34 2F       CMPA   #$2F
8453: 73 F8       BEQ    $844D
8455: 34 3F       CMPA   #$3F
8457: 73 0D       BEQ    $8466
8459: 1C 30       SUBA   #$30
845B: 3A 26       STA    ,X
845D: 3B 25 E0 00 STB    #$-2000,X
8461: 08 24 01    LEAX   #$01,X
8464: 60 E9       BRA    $844F
8466: 8F          RTS
8467: 8F          RTS
8468: 12 30       LDA    ,Y+
846A: 34 3F       CMPA   #$3F
846C: 73 09       BEQ    $8477
846E: 1C 30       SUBA   #$30
8470: 3A 26       STA    ,X
8472: 08 24 E0    LEAX   #$-20,X
8475: 60 F1       BRA    $8468
8477: 8F          RTS
8478: 92 C4 1D    TST    <$1D
847B: 73 06       BEQ    $8483
847D: 35 0C       CMPB   #$0C
847F: 63 02       BNE    $8483
8481: 11 0E       LDB    #$0E
8483: 42 F0 AD    LDX    #$F0AD
8486: 9D          ASLB
8487: 47 A1       LDU    B,X
8489: 12 07 05 13 LDA    $0513
848D: 43 51       LDX    ,U++
848F: 13 50       LDB    ,U+
8491: 35 3F       CMPB   #$3F
8493: 73 11       BEQ    $84A6
8495: 35 2F       CMPB   #$2F
8497: 73 F4       BEQ    $848D
8499: 1D 30       SUBB   #$30
849B: 3A 25 E0 00 STA    #$-2000,X
849F: 3B 26       STB    ,X
84A1: 08 24 01    LEAX   #$01,X
84A4: 60 E9       BRA    $848F
84A6: 8F          RTS
84A7: 3B 07 05 13 STB    $0513
84AB: 8F          RTS
84AC: 3B 07 05 14 STB    $0514
84B0: 8F          RTS
84B1: 8F          RTS
84B2: 8F          RTS
84B3: 8F          RTS
84B4: 8F          RTS

irq_84b5:  		; [global]
84B5: 12 07 3F 88 LDA    watchdog_3f88
84B9: 12 C4 BC    LDA    <$BC
84BC: 24 FE       ANDA   #$FE
84BE: 3A C4 BC    STA    <$BC
84C1: 3A 07 58 00 STA    $5800
84C5: 30 01       ORA    #$01
84C7: 3A C4 BC    STA    <$BC
84CA: 3A 07 58 00 STA    $5800
84CE: 12 C4 DD    LDA    <$DD
84D1: 6B 00 EB    LBNE   $85BF
84D4: 8B C4 DD    INC    <$DD
84D7: 60 14       BRA    $84ED
84D9: 42 40 0F    LDX    #$400F
84DC: 40 05 00    LDD    #$0500
84DF: 3A 26       STA    ,X
84E1: 3B 25 E0 00 STB    #$-2000,X
84E5: 08 24 40    LEAX   #$40,X
84E8: 4C 47 CF    CMPX   #$47CF
84EB: 71 F2       BLS    $84DF
84ED: 12 C4 C0    LDA    <$C0
84F0: 73 03       BEQ    $84F5
84F2: 68 28 89    LBRA   $AD7E
84F5: 12 07 05 24 LDA    $0524
84F9: 73 03       BEQ    $84FE
84FB: AB 2A 99    LBSR   $AF97
84FE: AB 29 49    LBSR   $AE4A
8501: 12 C4 0F    LDA    <$0F
8504: 34 02       CMPA   #$02
8506: 63 03       BNE    $850B
8508: AB 2A 20    LBSR   $AF2B
850B: 12 C4 D4    LDA    <$D4
850E: 34 02       CMPA   #$02
8510: 73 04       BEQ    $8516
8512: 34 07       CMPA   #$07
8514: 63 23       BNE    $8539
8516: 12 C4 3C    LDA    <$3C
8519: 73 1E       BEQ    $8539
851B: 42 05 6A    LDX    #$056A
851E: 46 3A 20    LDU    #$3A20
8521: 10 1C       LDA    #$1C
8523: 3A C4 AA    STA    <$AA
8526: 41 26       LDD    ,X
8528: 3E 10       EXG    A,B
852A: 25 01       ANDB   #$01
852C: 58 56       STD    ,U
852E: 08 24 02    LEAX   #$02,X
8531: 0A 54 10    LEAU   #$10,U
8534: 8E C4 AA    DEC    <$AA
8537: 63 ED       BNE    $8526
8539: AB 10 41    LBSR   $957D
853C: 12 07 05 50 LDA    $0550
8540: 3A 07 38 0C STA    $380C
8544: 41 07 05 52 LDD    x_scroll_shadow_0552
8548: 3E 10       EXG    A,B
854A: 58 07 3A 00 STD    x_scroll_3a00
854E: 12 07 05 55 LDA    $0555
8552: 3A 07 58 0C STA    $580C
8556: 41 07 05 57 LDD    $0557
855A: 3E 10       EXG    A,B
855C: 58 07 5A 00 STD    $5A00
8560: 41 C4 10    LDD    <$10
8563: 54 00 01    ADDD   #$0001
8566: 58 C4 10    STD    <$10
8569: AE          NOP
856A: AE          NOP
856B: AE          NOP
856C: AE          NOP
856D: 12 07 58 00 LDA    $5800
8571: 24 01       ANDA   #$01
8573: 63 F4       BNE    $8569
8575: 12 C4 BC    LDA    <$BC
8578: 30 10       ORA    #$10
857A: 3A 07 58 00 STA    $5800
857E: 3A C4 BC    STA    <$BC
8581: 12 C4 BC    LDA    <$BC
8584: 24 EF       ANDA   #$EF
8586: 3A 07 58 00 STA    $5800
858A: 3A C4 BC    STA    <$BC
858D: AB 00 54    LBSR   $85E4
8590: 12 07 05 1A LDA    $051A
8594: 63 30       BNE    $85C6
8596: AB 01 BE    LBSR   $8757
8599: AB 02 7A    LBSR   $8816
859C: AA 31       BSR    $85CF
859E: 60 0F       BRA    $85AF
85A0: 42 47 CF    LDX    #$47CF
85A3: 10 10       LDA    #$10
85A5: 3A 26       STA    ,X
85A7: 08 24 C0    LEAX   #$-40,X
85AA: 4C 40 0F    CMPX   #$400F
85AD: 62 F6       BCC    $85A5
85AF: 12 C4 BC    LDA    <$BC
85B2: 24 EF       ANDA   #$EF
85B4: 3A 07 58 00 STA    $5800
85B8: 3A C4 BC    STA    <$BC
85BB: 82 C4 DD    CLR    <$DD
85BE: 9F          RTI
85BF: 82 C4 DD    CLR    <$DD
85C2: AB 01 92    LBSR   $8757
85C5: 9F          RTI

85C6: 38 81       SETLN  #$81
85C8: AB DA 35    LBSR   lb1_6000
85CB: 38 80       SETLN  #$80
85CD: 60 E0       BRA    $85AF
85CF: 12 C4 06    LDA    <$06
85D2: 9C          ASLA
85D3: 42 F3 49    LDX    #jump_table_f349
85D6: A9 A8       JSR    [A,X]	; [indirect_jump] [nb_entries=42]
85D8: 10 83       LDA    #$83
85DA: 3A C4 BA    STA    <current_bank_ba
85DD: 39 C4 BA    SETLN  <current_bank_ba
85E0: AB DA 1D    LBSR   lb3_6000
85E3: 8F          RTS
85E4: 12 07 3F 87 LDA    $3F87
85E8: 83          COMA
85E9: 3A C4 A0    STA    <$A0
85EC: 12 07 3F 83 LDA    dsw2_3f83
85F0: 83          COMA
85F1: 3A C4 A1    STA    <$A1
85F4: 12 07 3F 84 LDA    dsw3_3f84
85F8: 83          COMA
85F9: 3A C4 A2    STA    <$A2
85FC: 12 C4 1C    LDA    <$1C
85FF: 6B 00 95    LBNE   $8697
8602: 12 C4 2B    LDA    <$2B
8605: 3A C4 2C    STA    <$2C
8608: 12 07 3F 81 LDA    player_1_port_3f81
860C: 83          COMA
860D: 92 C4 DF    TST    <$DF
8610: 73 01       BEQ    $8613
8612: 80          CLRA
8613: 3A C4 2B    STA    <$2B
8616: 2E C4 2C    EORA   <$2C
8619: 3F 90       TFR    A,B
861B: 26 C4 2B    ANDA   <$2B
861E: 3A C4 2D    STA    <$2D
8621: 27 C4 2C    ANDB   <$2C
8624: 3B C4 2E    STB    <$2E
8627: 12 C4 2F    LDA    <$2F
862A: 3A C4 30    STA    <$30
862D: 12 07 3F 82 LDA    player_2_port_3f82
8631: 83          COMA
8632: 92 C4 DF    TST    <$DF
8635: 73 01       BEQ    $8638
8637: 80          CLRA
8638: 3A C4 2F    STA    <$2F
863B: 2E C4 30    EORA   <$30
863E: 3F 90       TFR    A,B
8640: 26 C4 2F    ANDA   <$2F
8643: 3A C4 31    STA    <$31
8646: 27 C4 30    ANDB   <$30
8649: 3B C4 32    STB    <$32
864C: 12 C4 33    LDA    <$33
864F: 3A C4 34    STA    <$34
8652: 12 07 3F 85 LDA    $3F85
8656: 83          COMA
8657: 92 C4 DF    TST    <$DF
865A: 73 01       BEQ    $865D
865C: 80          CLRA
865D: 3A C4 33    STA    <$33
8660: 2E C4 34    EORA   <$34
8663: 3F 90       TFR    A,B
8665: 26 C4 33    ANDA   <$33
8668: 3A C4 35    STA    <$35
866B: 27 C4 34    ANDB   <$34
866E: 3B C4 36    STB    <$36
8671: 12 C4 37    LDA    <$37
8674: 3A C4 38    STA    <$38
8677: 12 07 3F 86 LDA    $3F86
867B: 83          COMA
867C: 92 C4 DF    TST    <$DF
867F: 73 01       BEQ    $8682
8681: 80          CLRA
8682: 3A C4 37    STA    <$37
8685: 2E C4 38    EORA   <$38
8688: 3F 90       TFR    A,B
868A: 26 C4 37    ANDA   <$37
868D: 3A C4 39    STA    <$39
8690: 27 C4 38    ANDB   <$38
8693: 3B C4 3A    STB    <$3A
8696: 8F          RTS
8697: 12 C4 2B    LDA    <$2B
869A: 3A C4 2C    STA    <$2C
869D: 12 07 05 08 LDA    $0508
86A1: 83          COMA
86A2: 3A C4 2B    STA    <$2B
86A5: 2E C4 2C    EORA   <$2C
86A8: 3F 90       TFR    A,B
86AA: 26 C4 2B    ANDA   <$2B
86AD: 3A C4 2D    STA    <$2D
86B0: 27 C4 2C    ANDB   <$2C
86B3: 3B C4 2E    STB    <$2E
86B6: 12 C4 2F    LDA    <$2F
86B9: 3A C4 30    STA    <$30
86BC: 12 07 05 09 LDA    $0509
86C0: 83          COMA
86C1: 3A C4 2F    STA    <$2F
86C4: 2E C4 30    EORA   <$30
86C7: 3F 90       TFR    A,B
86C9: 26 C4 2F    ANDA   <$2F
86CC: 3A C4 31    STA    <$31
86CF: 27 C4 30    ANDB   <$30
86D2: 3B C4 32    STB    <$32
86D5: 12 C4 33    LDA    <$33
86D8: 3A C4 34    STA    <$34
86DB: 12 07 05 0A LDA    $050A
86DF: 83          COMA
86E0: 3A C4 33    STA    <$33
86E3: 2E C4 34    EORA   <$34
86E6: 3F 90       TFR    A,B
86E8: 26 C4 33    ANDA   <$33
86EB: 3A C4 35    STA    <$35
86EE: 27 C4 34    ANDB   <$34
86F1: 3B C4 36    STB    <$36
86F4: 12 C4 37    LDA    <$37
86F7: 3A C4 38    STA    <$38
86FA: 12 07 05 0B LDA    $050B
86FE: 83          COMA
86FF: 3A C4 37    STA    <$37
8702: 2E C4 38    EORA   <$38
8705: 3F 90       TFR    A,B
8707: 26 C4 37    ANDA   <$37
870A: 3A C4 39    STA    <$39
870D: 27 C4 38    ANDB   <$38
8710: 3B C4 3A    STB    <$3A
8713: 12 C4 06    LDA    <$06
8716: 34 04       CMPA   #$04
8718: 63 0F       BNE    $8729
871A: AB 66 D0    LBSR   $EDED
871D: 41 C4 E8    LDD    <$E8
8720: 7B 03 9C    LBEQ   $8ABF
8723: 56 00 01    SUBD   #$0001
8726: 58 C4 E8    STD    <$E8
8729: 11 04       LDB    #$04
872B: 42 04 00    LDX    #$0400
872E: 12 20       LDA    ,X+
8730: 63 05       BNE    $8737
8732: AC FA       DBJNZ  $872E
8734: 68 0A 4A    LBRA   $9181
8737: 40 02 00    LDD    #$0200
873A: 3A C4 06    STA    <$06
873D: 3B C4 09    STB    <$09
8740: 3B C4 1C    STB    <$1C
8743: 80          CLRA
8744: 58 07 05 62 STD    $0562
8748: 58 07 05 64 STD    $0564
874C: 58 07 05 66 STD    $0566
8750: 58 07 05 68 STD    $0568
8754: 68 03 EE    LBRA   $8B45
8757: 12 C4 29    LDA    <$29
875A: 3A C4 2A    STA    <$2A
875D: 12 C4 28    LDA    <$28
8760: 3A C4 29    STA    <$29
8763: 12 07 3F 80 LDA    system_3f80
8767: 83          COMA
8768: 3A C4 28    STA    <$28
876B: 42 04 27    LDX    #$0427
876E: 10 02       LDA    #$02
8770: 3A C4 AA    STA    <$AA
8773: 83          COMA
8774: 3A C4 AB    STA    <$AB
8777: 12 26       LDA    ,X
8779: 73 17       BEQ    $8792
877B: 8E 26       DEC    ,X
877D: 12 26       LDA    ,X
877F: 34 04       CMPA   #$04
8781: 63 28       BNE    $87AB
8783: 13 C4 DE    LDB    <$DE
8786: 27 C4 AB    ANDB   <$AB
8789: 3B C4 DE    STB    <$DE
878C: 3B 07 3F 88 STB    $3F88
8790: 60 19       BRA    $87AB
8792: 13 24 FF    LDB    #$-01,X
8795: 73 14       BEQ    $87AB
8797: 8E 24 FF    DEC    #$-01,X
879A: 13 C4 DE    LDB    <$DE
879D: 33 C4 AA    ORB    <$AA
87A0: 3B C4 DE    STB    <$DE
87A3: 3B 07 3F 88 STB    $3F88
87A7: 11 08       LDB    #$08
87A9: 3B 26       STB    ,X
87AB: 08 24 FB    LEAX   #$-05,X
87AE: 12 C4 AA    LDA    <$AA
87B1: 1C 01       SUBA   #$01
87B3: 3A C4 AA    STA    <$AA
87B6: 63 BB       BNE    $8773
87B8: 13 C4 28    LDB    <$28
87BB: 33 C4 29    ORB    <$29
87BE: 84          COMB
87BF: 27 C4 2A    ANDB   <$2A
87C2: 63 01       BNE    $87C5
87C4: 8F          RTS
87C5: 0C 06       PUSHS  D
87C7: AB 62 87    LBSR   $EA51
87CA: 0E 06       PULLS  D
87CC: 08 24 05    LEAX   #$05,X
87CF: 10 02       LDA    #$02
87D1: 3A C4 AA    STA    <$AA
87D4: 94          LSRB
87D5: 62 20       BCC    $87F7
87D7: 8B 24 FF    INC    #$-01,X
87DA: 8B 24 FE    INC    #$-02,X
87DD: 12 24 FE    LDA    #$-02,X
87E0: 36 24 FC    CMPA   #$-04,X
87E3: 63 12       BNE    $87F7
87E5: 82 24 FE    CLR    #$-02,X
87E8: 12 24 FD    LDA    #$-03,X
87EB: 16 C4 00    ADDA   <$00
87EE: 34 0A       CMPA   #$0A
87F0: 72 02       BCS    $87F4
87F2: 10 09       LDA    #$09
87F4: 3A C4 00    STA    <$00
87F7: 08 24 05    LEAX   #$05,X
87FA: 8E C4 AA    DEC    <$AA
87FD: 63 D5       BNE    $87D4
87FF: 94          LSRB
8800: 94          LSRB
8801: 94          LSRB
8802: 62 0E       BCC    $8812
8804: 10 01       LDA    #$01
8806: 16 C4 00    ADDA   <$00
8809: 34 0A       CMPA   #$0A
880B: 72 02       BCS    $880F
880D: 10 09       LDA    #$09
880F: 3A C4 00    STA    <$00
8812: 91          TSTB
8813: 63 EC       BNE    $8801
8815: 8F          RTS
8816: 43 C4 18    LDX    <$18
8819: 4D C4 16    CMPX   <$16
881C: 63 01       BNE    $881F
881E: 8F          RTS
881F: 12 20       LDA    ,X+
8821: 3A 07 3F 8C STA    sound_3f8c
8825: 4C 04 9F    CMPX   #$049F
8828: 71 03       BLS    $882D
882A: 42 04 80    LDX    #$0480
882D: 59 C4 18    STX    <$18
8830: 8F          RTS
8831: 42 48 80    LDX    #$4880
8834: 40 00 10    LDD    #$0010
8837: 3A 25 E0 00 STA    #$-2000,X
883B: 3B 20       STB    ,X+
883D: 4C 4F 7F    CMPX   #$4F7F
8840: 71 F5       BLS    $8837
8842: 42 50 80    LDX    #$5080
8845: 40 00 10    LDD    #$0010
8848: 3A 25 E0 00 STA    #$-2000,X
884C: 3B 20       STB    ,X+
884E: 4C 57 7F    CMPX   #$577F
8851: 71 F5       BLS    $8848
8853: 42 40 C0    LDX    #$40C0
8856: 40 00 10    LDD    #$0010
8859: 3A 25 E0 00 STA    #$-2000,X
885D: 3B 20       STB    ,X+
885F: 4C 47 7F    CMPX   #$477F
8862: 71 F5       BLS    $8859
8864: 8F          RTS
8865: 42 40 80    LDX    #$4080
8868: 40 00 10    LDD    #$0010
886B: 3A 25 E0 00 STA    #$-2000,X
886F: 3B 20       STB    ,X+
8871: 4C 40 BF    CMPX   #$40BF
8874: 71 F5       BLS    $886B
8876: 8F          RTS
8877: 80          CLRA
8878: 81          CLRB
8879: 42 06 10    LDX    #$0610
887C: 58 21       STD    ,X++
887E: 58 21       STD    ,X++
8880: 4C 06 FF    CMPX   #$06FF
8883: 72 F7       BCS    $887C
8885: 80          CLRA
8886: 81          CLRB
8887: 42 16 00    LDX    #$1600
888A: 58 21       STD    ,X++
888C: 58 21       STD    ,X++
888E: 4C 1A 40    CMPX   #$1A40
8891: 72 F7       BCS    $888A
8893: 10 80       LDA    #$80
8895: 3A C4 BA    STA    <current_bank_ba
8898: 39 C4 BA    SETLN  <current_bank_ba
889B: 42 00 00    LDX    #$0000
889E: 58 21       STD    ,X++
88A0: 58 21       STD    ,X++
88A2: 4C 03 FF    CMPX   #$03FF
88A5: 72 F7       BCS    $889E
88A7: 8F          RTS
88A8: 80          CLRA
88A9: 81          CLRB
88AA: 42 05 50    LDX    #$0550
88AD: 58 21       STD    ,X++
88AF: 4C 05 5A    CMPX   #$055A
88B2: 72 F9       BCS    $88AD
88B4: 42 05 6A    LDX    #$056A
88B7: 58 21       STD    ,X++
88B9: 4C 05 A2    CMPX   #$05A2
88BC: 72 F9       BCS    $88B7
88BE: 42 3A 00    LDX    #x_scroll_3a00
88C1: 58 21       STD    ,X++
88C3: 4C 3B F1    CMPX   #$3BF1
88C6: 72 F9       BCS    $88C1
88C8: 42 5A 00    LDX    #$5A00
88CB: 58 21       STD    ,X++
88CD: 4C 5B F1    CMPX   #$5BF1
88D0: 72 F9       BCS    $88CB
88D2: 42 38 0C    LDX    #$380C
88D5: 58 21       STD    ,X++
88D7: 4C 38 34    CMPX   #$3834
88DA: 72 F9       BCS    $88D5
88DC: 42 58 0C    LDX    #$580C
88DF: 58 21       STD    ,X++
88E1: 4C 58 34    CMPX   #$5834
88E4: 72 F9       BCS    $88DF
88E6: 8F          RTS
88E7: 42 07 00    LDX    #$0700
88EA: 40 00 00    LDD    #$0000
88ED: 58 21       STD    ,X++
88EF: 4C 10 C0    CMPX   #$10C0
88F2: 72 F9       BCS    $88ED
88F4: 42 5C 00    LDX    #$5C00
88F7: 10 80       LDA    #$80
88F9: 11 00       LDB    #$00
88FB: 46 00 00    LDU    #$0000
88FE: 8C          DECA
88FF: 58 21       STD    ,X++
8901: 5B 21       STU    ,X++
8903: 5B 21       STU    ,X++
8905: 5B 21       STU    ,X++
8907: 34 00       CMPA   #$00
8909: 63 F3       BNE    $88FE
890B: 8F          RTS
890C: 40 00 00    LDD    #$0000
890F: 42 07 00    LDX    #$0700
8912: 58 21       STD    ,X++
8914: 4C 0B C0    CMPX   #$0BC0
8917: 72 F9       BCS    $8912
8919: 42 0E 40    LDX    #$0E40
891C: 58 21       STD    ,X++
891E: 4C 10 C0    CMPX   #$10C0
8921: 72 F9       BCS    $891C
8923: 8F          RTS
8924: 12 C4 09    LDA    <$09
8927: 9C          ASLA
8928: 42 F3 53    LDX    #jump_table_f353
892B: A8 A8       JMP    [A,X]	; [indirect_jump] [nb_entries=37]
892D: 42 00 00    LDX    #$0000
8930: 40 00 00    LDD    #$0000
8933: 58 21       STD    ,X++
8935: 4C 03 FF    CMPX   #$03FF
8938: 72 F9       BCS    $8933
893A: 10 01       LDA    #$01
893C: 3A C4 09    STA    <$09
893F: AB FE EF    LBSR   $8831
8942: AB FF A2    LBSR   $88E7
8945: 42 60 32    LDX    #$6032
8948: AB 24 20    LBSR   $AD6B
894B: 8F          RTS
894C: 40 00 01    LDD    #$0001
894F: 58 C4 07    STD    <$07
8952: 10 02       LDA    #$02
8954: 3A C4 09    STA    <$09
8957: 8F          RTS
8958: 41 C4 07    LDD    <$07
895B: 56 00 01    SUBD   #$0001
895E: 58 C4 07    STD    <$07
8961: 73 21       BEQ    $8984
8963: 11 01       LDB    #$01
8965: 42 04 00    LDX    #$0400
8968: 12 20       LDA    ,X+
896A: 63 03       BNE    $896F
896C: AC FA       DBJNZ  $8968
896E: 8F          RTS
896F: 82 07 05 04 CLR    $0504
8973: 82 07 05 00 CLR    $0500
8977: 82 07 05 01 CLR    $0501
897B: 82 C4 09    CLR    <$09
897E: 10 02       LDA    #$02
8980: 3A C4 06    STA    <$06
8983: 8F          RTS
8984: 82 07 05 04 CLR    $0504
8988: 82 07 05 00 CLR    $0500
898C: 82 07 05 01 CLR    $0501
8990: 80          CLRA
8991: 3A C4 09    STA    <$09
8994: 3A C4 1C    STA    <$1C
8997: 10 01       LDA    #$01
8999: 3A C4 06    STA    <$06
899C: 8F          RTS
899D: 12 C4 09    LDA    <$09
89A0: 9C          ASLA
89A1: 42 F3 59    LDX    #jump_table_f359
89A4: A9 A8       JSR    [A,X]	; [indirect_jump] [nb_entries=34]
89A6: 12 C4 1D    LDA    <$1D
89A9: 73 0F       BEQ    $89BA
89AB: 12 C4 2D    LDA    <$2D
89AE: 28 80       BITA   #$80
89B0: 63 24       BNE    $89D6
89B2: 12 C4 31    LDA    <$31
89B5: 28 80       BITA   #$80
89B7: 63 1D       BNE    $89D6
89B9: 8F          RTS
89BA: 12 C4 1C    LDA    <$1C
89BD: 63 16       BNE    $89D5
89BF: 11 01       LDB    #$01
89C1: 42 04 00    LDX    #$0400
89C4: 12 20       LDA    ,X+
89C6: 63 0E       BNE    $89D6
89C8: AC FA       DBJNZ  $89C4
89CA: 11 04       LDB    #$04
89CC: 42 05 62    LDX    #$0562
89CF: 12 21       LDA    ,X++
89D1: 63 03       BNE    $89D6
89D3: AC FA       DBJNZ  $89CF
89D5: 8F          RTS
89D6: 82 07 05 04 CLR    $0504
89DA: 82 07 05 00 CLR    $0500
89DE: 82 07 05 01 CLR    $0501
89E2: 82 C4 09    CLR    <$09
89E5: 10 02       LDA    #$02
89E7: 3A C4 06    STA    <$06
89EA: 8F          RTS
89EB: AB FE F9    LBSR   $88E7
89EE: AB FE 40    LBSR   $8831
89F1: AB FE 71    LBSR   $8865
89F4: AB FE B1    LBSR   $88A8
89F7: AB FE 7D    LBSR   $8877
89FA: 82 C4 D4    CLR    <$D4
89FD: 8B C4 09    INC    <$09
8A00: 8F          RTS
8A01: 40 02 00    LDD    #$0200
8A04: AB F8 EA    LBSR   $82F1
8A07: 40 01 11    LDD    #$0111
8A0A: AB F8 E4    LBSR   $82F1
8A0D: 40 03 00    LDD    #$0300
8A10: 58 C4 07    STD    <$07
8A13: 8B C4 09    INC    <$09
8A16: 82 07 16 4C CLR    $164C
8A1A: 10 0A       LDA    #$0A
8A1C: 3A C4 D4    STA    <$D4
8A1F: 42 60 7A    LDX    #$607A
8A22: AB 23 46    LBSR   $AD6B
8A25: 10 24       LDA    #$24
8A27: 3A 07 05 4D STA    $054D
8A2B: 10 04       LDA    #$04
8A2D: 3A 07 05 31 STA    $0531
8A31: 8F          RTS
8A32: AB 0E 95    LBSR   $98CA
8A35: 41 C4 07    LDD    <$07
8A38: 56 00 01    SUBD   #$0001
8A3B: 58 C4 07    STD    <$07
8A3E: 73 0E       BEQ    $8A4E
8A40: 4A 00 01    CMPD   #$0001
8A43: 73 06       BEQ    $8A4B
8A45: 4A 01 40    CMPD   #$0140
8A48: 73 1A       BEQ    $8A64
8A4A: 8F          RTS
8A4B: 68 FE 99    LBRA   $88E7
8A4E: 10 83       LDA    #$83
8A50: 3A C4 BA    STA    <current_bank_ba
8A53: 39 C4 BA    SETLN  <current_bank_ba
8A56: AB D7 B7    LBSR   lb3_6210
8A59: 82 07 05 24 CLR    $0524
8A5D: 8B C4 1C    INC    <$1C
8A60: 8B C4 09    INC    <$09
8A63: 8F          RTS
8A64: 8B 07 05 24 INC    $0524
8A68: 8F          RTS
8A69: 10 83       LDA    #$83
8A6B: 3A C4 BA    STA    <current_bank_ba
8A6E: 39 C4 BA    SETLN  <current_bank_ba
8A71: AB D7 9C    LBSR   lb3_6210
8A74: 12 07 18 B2 LDA    $18B2
8A78: 34 05       CMPA   #$05
8A7A: 63 13       BNE    $8A8F
8A7C: 82 C4 1C    CLR    <$1C
8A7F: 82 07 18 B2 CLR    $18B2
8A83: AB FD AB    LBSR   $8831
8A86: AB FD DC    LBSR   $8865
8A89: AB FE 1C    LBSR   $88A8
8A8C: 8B C4 09    INC    <$09
8A8F: 8F          RTS
8A90: 42 60 00    LDX    #$6000
8A93: AB 22 D5    LBSR   $AD6B
8A96: 8B C4 09    INC    <$09
8A99: 8F          RTS
8A9A: AB 62 C1    LBSR   $ED5E
8A9D: 40 03 0B    LDD    #$030B
8AA0: 3A C4 06    STA    <$06
8AA3: 3B C4 09    STB    <$09
8AA6: 40 02 40    LDD    #$0240
8AA9: AB F8 45    LBSR   $82F1
8AAC: 40 01 0D    LDD    #$010D
8AAF: AB F8 3F    LBSR   $82F1
8AB2: 40 02 80    LDD    #$0280
8AB5: AB F8 39    LBSR   $82F1
8AB8: 40 01 0C    LDD    #$010C
8ABB: AB F8 33    LBSR   $82F1
8ABE: 8F          RTS
8ABF: 8B 07 05 35 INC    $0535
8AC3: 12 07 05 35 LDA    $0535
8AC7: 1C 05       SUBA   #$05
8AC9: 63 04       BNE    $8ACF
8ACB: 3A 07 05 35 STA    $0535
8ACF: 42 60 32    LDX    #$6032
8AD2: AB 22 96    LBSR   $AD6B
8AD5: AB FD 59    LBSR   $8831
8AD8: AB FD 8A    LBSR   $8865
8ADB: AB FD CA    LBSR   $88A8
8ADE: AB FE 06    LBSR   $88E7
8AE1: AB FD 93    LBSR   $8877
8AE4: 40 00 00    LDD    #$0000
8AE7: 58 C4 E8    STD    <$E8
8AEA: 3A C4 1C    STA    <$1C
8AED: 3A C4 3B    STA    <$3B
8AF0: 3A C4 1A    STA    <$1A
8AF3: 58 07 05 5A STD    $055A
8AF7: 58 07 05 5C STD    $055C
8AFB: 58 07 05 5E STD    $055E
8AFF: 58 07 05 60 STD    $0560
8B03: 58 07 05 62 STD    $0562
8B07: 58 07 05 64 STD    $0564
8B0B: 58 07 05 66 STD    $0566
8B0F: 58 07 05 68 STD    $0568
8B13: 3A C4 C5    STA    <$C5
8B16: 3A C4 D4    STA    <$D4
8B19: 42 5C 00    LDX    #$5C00
8B1C: 12 26       LDA    ,X
8B1E: 24 7F       ANDA   #$7F
8B20: 3A 26       STA    ,X
8B22: 8C          DECA
8B23: 3A 24 08    STA    #$08,X
8B26: 8C          DECA
8B27: 3A 24 10    STA    #$10,X
8B2A: 40 01 07    LDD    #$0107
8B2D: 3A C4 06    STA    <$06
8B30: 3B C4 09    STB    <$09
8B33: 8F          RTS
8B34: 10 08       LDA    #$08
8B36: 3A C4 09    STA    <$09
8B39: 8F          RTS
8B3A: 10 01       LDA    #$01
8B3C: 3A C4 06    STA    <$06
8B3F: 11 00       LDB    #$00
8B41: 3B C4 09    STB    <$09
8B44: 8F          RTS
8B45: 12 C4 09    LDA    <$09
8B48: 9C          ASLA
8B49: 42 F3 6B    LDX    #jump_table_f36b
8B4C: A9 A8       JSR    [A,X]	; [indirect_jump] [nb_entries=25]
8B4E: 12 C4 1D    LDA    <$1D
8B51: 63 0D       BNE    $8B60
8B53: 12 C4 00    LDA    <$00
8B56: 3A 07 40 A4 STA    $40A4
8B5A: 10 80       LDA    #$80
8B5C: 3A 07 20 A4 STA    $20A4
8B60: 8F          RTS
8B61: 10 10       LDA    #$10
8B63: 3A 07 40 A4 STA    $40A4
8B67: 8F          RTS
8B68: AB FC C6    LBSR   $8831
8B6B: AB FD 79    LBSR   $88E7
8B6E: AB FD 37    LBSR   $88A8
8B71: AB FD 03    LBSR   $8877
8B74: 80          CLRA
8B75: 81          CLRB
8B76: 58 07 05 00 STD    $0500
8B7A: 3A 07 05 04 STA    $0504
8B7E: 58 C4 E8    STD    <$E8
8B81: 3A C4 1C    STA    <$1C
8B84: 3A C4 3B    STA    <$3B
8B87: 3A C4 1A    STA    <$1A
8B8A: 3A 07 05 A8 STA    $05A8
8B8E: 3A C4 2B    STA    <$2B
8B91: 3A C4 2F    STA    <$2F
8B94: 58 07 05 5A STD    $055A
8B98: 58 07 05 5C STD    $055C
8B9C: 58 07 05 5E STD    $055E
8BA0: 58 07 05 60 STD    $0560
8BA4: 3A 07 0F C0 STA    $0FC0
8BA8: 3A 07 10 00 STA    $1000
8BAC: 3A 07 10 40 STA    $1040
8BB0: 3A 07 10 80 STA    $1080
8BB4: 3A 07 05 24 STA    $0524
8BB8: 3A 07 05 3E STA    $053E
8BBC: 3A 07 05 4D STA    $054D
8BC0: 3A 07 05 42 STA    $0542
8BC4: 3A C4 C5    STA    <$C5
8BC7: 3A C4 1A    STA    <$1A
8BCA: 3A C4 3B    STA    <$3B
8BCD: 3A C4 D4    STA    <$D4
8BD0: 42 5C 00    LDX    #$5C00
8BD3: 12 26       LDA    ,X
8BD5: 24 7F       ANDA   #$7F
8BD7: 3A 26       STA    ,X
8BD9: 8C          DECA
8BDA: 3A 24 08    STA    #$08,X
8BDD: 8C          DECA
8BDE: 3A 24 10    STA    #$10,X
8BE1: 42 60 32    LDX    #$6032
8BE4: AB 21 84    LBSR   $AD6B
8BE7: 40 02 00    LDD    #$0200
8BEA: AB F7 04    LBSR   $82F1
8BED: 40 01 0A    LDD    #$010A
8BF0: AB F6 FE    LBSR   $82F1
8BF3: 11 12       LDB    #$12
8BF5: AB F6 F9    LBSR   $82F1
8BF8: 40 02 40    LDD    #$0240
8BFB: AB F6 F3    LBSR   $82F1
8BFE: 40 01 0D    LDD    #$010D
8C01: AB F6 ED    LBSR   $82F1
8C04: 40 02 80    LDD    #$0280
8C07: AB F6 E7    LBSR   $82F1
8C0A: 40 01 0C    LDD    #$010C
8C0D: AB F6 E1    LBSR   $82F1
8C10: 10 0F       LDA    #$0F
8C12: 3A 07 05 04 STA    $0504
8C16: 80          CLRA
8C17: 3A C4 AA    STA    <$AA
8C1A: AB 03 23    LBSR   $8F40
8C1D: 10 01       LDA    #$01
8C1F: 3A C4 AA    STA    <$AA
8C22: AB 03 1B    LBSR   $8F40
8C25: 40 05 05    LDD    #$0505
8C28: 58 07 05 05 STD    $0505
8C2C: 10 01       LDA    #$01
8C2E: 3A C4 09    STA    <$09
8C31: 8F          RTS
8C32: AB 05 75    LBSR   $91AA
8C35: 10 00       LDA    #$00
8C37: 3A C4 AA    STA    <$AA
8C3A: 42 05 2B    LDX    #$052B
8C3D: 12 C4 2B    LDA    <$2B
8C40: 28 80       BITA   #$80
8C42: 63 0E       BNE    $8C52
8C44: 8B C4 AA    INC    <$AA
8C47: 42 05 2C    LDX    #$052C
8C4A: 12 C4 2F    LDA    <$2F
8C4D: 28 80       BITA   #$80
8C4F: 63 01       BNE    $8C52
8C51: 8F          RTS
8C52: 12 07 06 02 LDA    $0602
8C56: 89          INCA
8C57: 3A 26       STA    ,X
8C59: 8E C4 00    DEC    <$00
8C5C: 12 C4 AA    LDA    <$AA
8C5F: 89          INCA
8C60: 3A C4 3B    STA    <$3B
8C63: 8B C4 C5    INC    <$C5
8C66: AB 03 57    LBSR   $8FC0
8C69: 10 02       LDA    #$02
8C6B: 3A C4 09    STA    <$09
8C6E: 8F          RTS
8C6F: 10 03       LDA    #$03
8C71: 3A C4 09    STA    <$09
8C74: 8F          RTS
8C75: 80          CLRA
8C76: 3A C4 09    STA    <$09
8C79: 10 03       LDA    #$03
8C7B: 3A C4 06    STA    <$06
8C7E: 8F          RTS
8C7F: 12 C4 09    LDA    <$09
8C82: 9C          ASLA
8C83: 42 F3 73    LDX    #jump_table_f373
8C86: A9 A8       JSR    [A,X]	; [indirect_jump] [nb_entries=21]
8C88: AB FE C3    LBSR   $8B4E
8C8B: 68 21 7B    LBRA   $AE09
8C8E: 40 00 00    LDD    #$0000
8C91: 58 07 05 00 STD    $0500
8C95: 3A 07 05 04 STA    $0504
8C99: 3A 07 16 4C STA    $164C
8C9D: AB FB 91    LBSR   $8831
8CA0: AB FC 05    LBSR   $88A8
8CA3: AB FB D1    LBSR   $8877
8CA6: 40 10 32    LDD    #$1032
8CA9: 58 07 05 4E STD    $054E
8CAD: 10 01       LDA    #$01
8CAF: 3A C4 09    STA    <$09
8CB2: 8F          RTS
8CB3: 40 30 02    LDD    #$3002
8CB6: 58 C4 08    STD    <$08
8CB9: 10 01       LDA    #$01
8CBB: 3A C4 D4    STA    <$D4
8CBE: 42 60 00    LDX    #$6000
8CC1: AB 20 A7    LBSR   $AD6B
8CC4: 8F          RTS
8CC5: 8E C4 08    DEC    <$08
8CC8: 63 37       BNE    $8D01
8CCA: 40 02 40    LDD    #$0240
8CCD: AB F6 21    LBSR   $82F1
8CD0: 40 01 0D    LDD    #$010D
8CD3: AB F6 1B    LBSR   $82F1
8CD6: 40 02 80    LDD    #$0280
8CD9: AB F6 15    LBSR   $82F1
8CDC: 40 01 0C    LDD    #$010C
8CDF: AB F6 0F    LBSR   $82F1
8CE2: 40 02 00    LDD    #$0200
8CE5: AB F6 09    LBSR   $82F1
8CE8: 40 01 0A    LDD    #$010A
8CEB: AB F6 03    LBSR   $82F1
8CEE: 11 12       LDB    #$12
8CF0: AB F5 FE    LBSR   $82F1
8CF3: AB 03 7A    LBSR   $9070
8CF6: 10 03       LDA    #$03
8CF8: 3A C4 09    STA    <$09
8CFB: 3A C4 3C    STA    <$3C
8CFE: AB 5E 1D    LBSR   $EB1E
8D01: 8F          RTS
8D02: 12 C4 3B    LDA    <$3B
8D05: 63 57       BNE    $8D5E
8D07: AB 03 66    LBSR   $9070
8D0A: 12 C4 1D    LDA    <$1D
8D0D: 63 05       BNE    $8D14
8D0F: 12 C4 00    LDA    <$00
8D12: 73 24       BEQ    $8D38
8D14: 12 C4 3D    LDA    <$3D
8D17: 63 1F       BNE    $8D38
8D19: 10 01       LDA    #$01
8D1B: 3A C4 AA    STA    <$AA
8D1E: 42 05 2B    LDX    #$052B
8D21: 46 04 2D    LDU    #$042D
8D24: 12 56       LDA    ,U
8D26: 28 80       BITA   #$80
8D28: 63 0F       BNE    $8D39
8D2A: 9E C4 AA    ASL    <$AA
8D2D: 0A 54 04    LEAU   #$04,U
8D30: 08 24 01    LEAX   #$01,X
8D33: 50 04 35    CMPU   #$0435
8D36: 63 EC       BNE    $8D24
8D38: 8F          RTS
8D39: 12 C4 3B    LDA    <$3B
8D3C: 2A C4 AA    BITA   <$AA
8D3F: 73 01       BEQ    $8D42
8D41: 8F          RTS
8D42: 12 C4 3B    LDA    <$3B
8D45: 32 C4 AA    ORA    <$AA
8D48: 3A C4 3B    STA    <$3B
8D4B: 8B C4 C5    INC    <$C5
8D4E: 8E C4 00    DEC    <$00
8D51: 12 07 06 02 LDA    $0602
8D55: 89          INCA
8D56: 3A 26       STA    ,X
8D58: 95 C4 AA    LSR    <$AA
8D5B: 68 02 62    LBRA   $8FC0
8D5E: 10 04       LDA    #$04
8D60: 3A C4 09    STA    <$09
8D63: 82 C4 0C    CLR    <$0C
8D66: 82 C4 B7    CLR    <$B7
8D69: AB 5D C1    LBSR   $EB2D
8D6C: 42 60 8C    LDX    #$608C
8D6F: AB 1F F9    LBSR   $AD6B
8D72: 8F          RTS
8D73: AB FF 94    LBSR   $8D0A
8D76: 10 10       LDA    #$10
8D78: 3A 07 43 20 STA    $4320
8D7C: 10 01       LDA    #$01
8D7E: 3A C4 AA    STA    <$AA
8D81: 42 05 62    LDX    #$0562
8D84: 46 04 2D    LDU    #$042D
8D87: 41 26       LDD    ,X
8D89: 73 06       BEQ    $8D91
8D8B: 12 56       LDA    ,U
8D8D: 28 F0       BITA   #$F0
8D8F: 63 10       BNE    $8DA1
8D91: 9E C4 AA    ASL    <$AA
8D94: 08 24 02    LEAX   #$02,X
8D97: 0A 54 04    LEAU   #$04,U
8D9A: 50 04 35    CMPU   #$0435
8D9D: 63 E8       BNE    $8D87
8D9F: 60 06       BRA    $8DA7
8DA1: 40 41 04    LDD    #$4104
8DA4: 58 C4 0B    STD    <$0B
8DA7: AB 02 C6    LBSR   $9070
8DAA: 10 89       LDA    #$89
8DAC: 3A C4 BA    STA    <current_bank_ba
8DAF: 39 C4 BA    SETLN  <current_bank_ba
8DB2: AB D2 4B    LBSR   lb9_6000
8DB5: 12 C4 0C    LDA    <$0C
8DB8: 34 05       CMPA   #$05
8DBA: 63 0C       BNE    $8DC8
8DBC: 82 C4 0C    CLR    <$0C
8DBF: AB 5C 3F    LBSR   $EA01
8DC2: 40 01 05    LDD    #$0105
8DC5: 58 C4 08    STD    <$08
8DC8: 8F          RTS
8DC9: AB FF 3E    LBSR   $8D0A
8DCC: AB 02 A1    LBSR   $9070
8DCF: 8E C4 08    DEC    <$08
8DD2: 63 15       BNE    $8DE9
8DD4: 42 60 32    LDX    #$6032
8DD7: AB 1F 91    LBSR   $AD6B
8DDA: 10 06       LDA    #$06
8DDC: 3A C4 09    STA    <$09
8DDF: 80          CLRA
8DE0: 81          CLRB
8DE1: 3A 07 05 04 STA    $0504
8DE5: 58 07 05 00 STD    $0500
8DE9: 8F          RTS
8DEA: AB FF 1D    LBSR   $8D0A
8DED: AB FA 41    LBSR   $8831
8DF0: 40 00 00    LDD    #$0000
8DF3: 58 07 05 57 STD    $0557
8DF7: 3A 07 05 55 STA    $0555
8DFB: 42 5C D8    LDX    #$5CD8
8DFE: 40 00 30    LDD    #$0030
8E01: 3A 20       STA    ,X+
8E03: AC FC       DBJNZ  $8E01
8E05: 40 01 0A    LDD    #$010A
8E08: AB F4 E6    LBSR   $82F1
8E0B: 11 12       LDB    #$12
8E0D: AB F4 E1    LBSR   $82F1
8E10: 81          CLRB
8E11: 3B 07 16 4C STB    $164C
8E15: 12 C4 D4    LDA    <$D4
8E18: 34 09       CMPA   #$09
8E1A: 63 02       BNE    $8E1E
8E1C: 10 10       LDA    #$10
8E1E: 3A 07 05 04 STA    $0504
8E22: 40 C0 07    LDD    #$C007
8E25: 58 C4 08    STD    <$08
8E28: AB 02 45    LBSR   $9070
8E2B: 82 C4 11    CLR    <$11
8E2E: 8F          RTS
8E2F: AB FE D8    LBSR   $8D0A
8E32: 80          CLRA
8E33: 3A C4 AA    STA    <$AA
8E36: 12 C4 3B    LDA    <$3B
8E39: 28 01       BITA   #$01
8E3B: 73 03       BEQ    $8E40
8E3D: AB 01 80    LBSR   $8FC0
8E40: 8B C4 AA    INC    <$AA
8E43: 12 C4 3B    LDA    <$3B
8E46: 28 02       BITA   #$02
8E48: 73 03       BEQ    $8E4D
8E4A: AB 01 73    LBSR   $8FC0
8E4D: AB 02 20    LBSR   $9070
8E50: 12 C4 D4    LDA    <$D4
8E53: 34 09       CMPA   #$09
8E55: 63 17       BNE    $8E6E
8E57: 81          CLRB
8E58: 80          CLRA
8E59: 43 07 05 62 LDX    $0562
8E5D: 73 03       BEQ    $8E62
8E5F: AB 5B 16    LBSR   $E978
8E62: 81          CLRB
8E63: 10 01       LDA    #$01
8E65: 43 07 05 64 LDX    $0564
8E69: 73 03       BEQ    $8E6E
8E6B: AB 5B 0A    LBSR   $E978
8E6E: 8E C4 08    DEC    <$08
8E71: 63 08       BNE    $8E7B
8E73: AB F9 DD    LBSR   $8853
8E76: 10 08       LDA    #$08
8E78: 3A C4 09    STA    <$09
8E7B: 8F          RTS
8E7C: 10 09       LDA    #$09
8E7E: 3A C4 09    STA    <$09
8E81: AB 01 EC    LBSR   $9070
8E84: 8F          RTS
8E85: 12 C4 3D    LDA    <$3D
8E88: 63 16       BNE    $8EA0
8E8A: 12 C4 3B    LDA    <$3B
8E8D: 28 01       BITA   #$01
8E8F: 73 04       BEQ    $8E95
8E91: 8E 07 05 2B DEC    $052B
8E95: 12 C4 3B    LDA    <$3B
8E98: 28 02       BITA   #$02
8E9A: 73 04       BEQ    $8EA0
8E9C: 8E 07 05 2C DEC    $052C
8EA0: 10 0A       LDA    #$0A
8EA2: 3A C4 09    STA    <$09
8EA5: AB 01 C8    LBSR   $9070
8EA8: 8F          RTS
8EA9: AB 01 C4    LBSR   $9070
8EAC: 12 C4 3D    LDA    <$3D
8EAF: 63 00       BNE    $8EB1
8EB1: 82 C4 3E    CLR    <$3E
8EB4: 82 C4 3D    CLR    <$3D
8EB7: 82 07 06 93 CLR    $0693
8EBB: 10 0B       LDA    #$0B
8EBD: 3A C4 09    STA    <$09
8EC0: 8F          RTS
8EC1: 12 C4 D4    LDA    <$D4
8EC4: 34 01       CMPA   #$01
8EC6: 63 13       BNE    $8EDB
8EC8: 40 00 00    LDD    #$0000
8ECB: 58 07 06 95 STD    $0695
8ECF: 58 07 06 97 STD    $0697
8ED3: 58 07 06 99 STD    $0699
8ED7: 58 07 06 9B STD    $069B
8EDB: 12 C4 1C    LDA    <$1C
8EDE: 63 0A       BNE    $8EEA
8EE0: 12 07 05 15 LDA    $0515
8EE4: 3A 07 05 26 STA    $0526
8EE8: 60 06       BRA    $8EF0
8EEA: 82 C4 AA    CLR    <$AA
8EED: AB 00 D0    LBSR   $8FC0
8EF0: 40 04 00    LDD    #$0400
8EF3: 3A C4 06    STA    <$06
8EF6: 3B C4 09    STB    <$09
8EF9: 3A C4 3C    STA    <$3C
8EFC: AB F9 32    LBSR   $8831
8EFF: 10 87       LDA    #$87
8F01: 3A C4 BA    STA    <current_bank_ba
8F04: 39 C4 BA    SETLN  <current_bank_ba
8F07: 42 6A 1B    LDX    #$6A1B
8F0A: 12 C4 D4    LDA    <$D4
8F0D: 9C          ASLA
8F0E: 43 A0       LDX    A,X			; [bank_address]
8F10: 59 07 06 80 STX    $0680
8F14: AA 14       BSR    $8F2A
8F16: 12 C4 D4    LDA    <$D4
8F19: 8C          DECA
8F1A: 9C          ASLA
8F1B: 42 F3 9D    LDX    #$F39D
8F1E: 43 A0       LDX    A,X
8F20: 68 1E 48    LBRA   $AD6B
8F23: 8F          RTS
8F24: 12 07 16 37 LDA    $1637
8F28: 73 09       BEQ    $8F33
8F2A: 12 C4 D4    LDA    <$D4
8F2D: 9C          ASLA
8F2E: 42 F3 89    LDX    #jump_table_f389
8F31: A8 A8       JMP    [A,X]	; [indirect_jump] [nb_entries=10]
8F33: 12 C4 D4    LDA    <$D4
8F36: 34 08       CMPA   #$08
8F38: 73 03       BEQ    $8F3D
8F3A: 68 5B E6    LBRA   $EB23
8F3D: 68 5C 0B    LBRA   $EB4B
8F40: 46 41 D2    LDU    #$41D2
8F43: 42 5C 18    LDX    #$5C18
8F46: 40 00 80    LDD    #$0080
8F49: 58 C4 AB    STD    <$AB
8F4C: 10 80       LDA    #$80
8F4E: 3A C4 AD    STA    <$AD
8F51: 12 C4 AA    LDA    <$AA
8F54: 73 11       BEQ    $8F67
8F56: 46 41 EB    LDU    #$41EB
8F59: 42 5C 38    LDX    #$5C38
8F5C: 40 01 48    LDD    #$0148
8F5F: 58 C4 AB    STD    <$AB
8F62: 10 83       LDA    #$83
8F64: 3A C4 AD    STA    <$AD
8F67: 12 24 02    LDA    #$02,X
8F6A: 34 78       CMPA   #$78
8F6C: 73 51       BEQ    $8FBF
8F6E: 12 26       LDA    ,X
8F70: 30 80       ORA    #$80
8F72: 3A 26       STA    ,X
8F74: 8C          DECA
8F75: 3A 24 08    STA    #$08,X
8F78: 12 24 10    LDA    #$10,X
8F7B: 24 7F       ANDA   #$7F
8F7D: 3A 24 10    STA    #$10,X
8F80: 8C          DECA
8F81: 3A 24 18    STA    #$18,X
8F84: 10 22       LDA    #$22
8F86: 3A 24 01    STA    #$01,X
8F89: 3A 24 09    STA    #$09,X
8F8C: 40 78 7A    LDD    #$787A
8F8F: 3A 24 02    STA    #$02,X
8F92: 3B 24 0A    STB    #$0A,X
8F95: 12 C4 AD    LDA    <$AD
8F98: 3A 24 03    STA    #$03,X
8F9B: 3A 24 0B    STA    #$0B,X
8F9E: 80          CLRA
8F9F: 11 E4       LDB    #$E4
8FA1: 58 24 04    STD    #$04,X
8FA4: 58 24 0C    STD    #$0C,X
8FA7: 41 C4 AB    LDD    <$AB
8FAA: 58 24 06    STD    #$06,X
8FAD: 54 00 20    ADDD   #$0020
8FB0: 58 24 0E    STD    #$0E,X
8FB3: 12 24 40    LDA    #$40,X
8FB6: 24 7F       ANDA   #$7F
8FB8: 3A 24 40    STA    #$40,X
8FBB: 8C          DECA
8FBC: 3A 24 48    STA    #$48,X
8FBF: 8F          RTS
8FC0: 12 C4 1C    LDA    <$1C
8FC3: 10 04       LDA    #$04
8FC5: 3A C4 AE    STA    <$AE
8FC8: 46 05 62    LDU    #$0562
8FCB: 42 5C 18    LDX    #$5C18
8FCE: 40 00 80    LDD    #$0080
8FD1: 58 C4 AB    STD    <$AB
8FD4: 10 80       LDA    #$80
8FD6: 3A C4 AD    STA    <$AD
8FD9: 12 C4 AA    LDA    <$AA
8FDC: 73 11       BEQ    $8FEF
8FDE: 46 05 64    LDU    #$0564
8FE1: 42 5C 38    LDX    #$5C38
8FE4: 40 01 48    LDD    #$0148
8FE7: 58 C4 AB    STD    <$AB
8FEA: 10 83       LDA    #$83
8FEC: 3A C4 AD    STA    <$AD
8FEF: 10 30       LDA    #$30
8FF1: 3A 56       STA    ,U
8FF3: 12 26       LDA    ,X
8FF5: 30 80       ORA    #$80
8FF7: 3A 26       STA    ,X
8FF9: 40 01 26    LDD    #$0126
8FFC: 58 24 01    STD    #$01,X
8FFF: 12 C4 AD    LDA    <$AD
9002: 3A 24 03    STA    #$03,X
9005: 80          CLRA
9006: 11 E4       LDB    #$E4
9008: 58 24 04    STD    #$04,X
900B: 41 C4 AB    LDD    <$AB
900E: 58 24 06    STD    #$06,X
9011: 54 00 10    ADDD   #$0010
9014: 58 C4 AB    STD    <$AB
9017: 08 24 08    LEAX   #$08,X
901A: 8E C4 AE    DEC    <$AE
901D: 63 D0       BNE    $8FEF
901F: 08 24 20    LEAX   #$20,X
9022: 12 26       LDA    ,X
9024: 30 80       ORA    #$80
9026: 3A 26       STA    ,X
9028: 8C          DECA
9029: 3A 24 08    STA    #$08,X
902C: 40 16 1C    LDD    #$161C
902F: 58 24 01    STD    #$01,X
9032: 40 02 40    LDD    #$0240
9035: 58 24 09    STD    #$09,X
9038: 12 C4 AD    LDA    <$AD
903B: 3A 24 0B    STA    #$0B,X
903E: 1C 80       SUBA   #$80
9040: 3A 24 03    STA    #$03,X
9043: 80          CLRA
9044: 11 D0       LDB    #$D0
9046: 58 24 04    STD    #$04,X
9049: 58 24 0C    STD    #$0C,X
904C: 41 C4 AB    LDD    <$AB
904F: 56 00 40    SUBD   #$0040
9052: 58 24 06    STD    #$06,X
9055: 54 60 10    ADDD   #$6010
9058: 58 24 0E    STD    #$0E,X
905B: 13 07 05 2B LDB    $052B
905F: 12 C4 AA    LDA    <$AA
9062: 73 04       BEQ    $9068
9064: 13 07 05 2C LDB    $052C
9068: 8D          DECB
9069: 15 40       ADDB   #$40
906B: 3B 24 0A    STB    #$0A,X
906E: 8F          RTS
906F: 8F          RTS
9070: 12 C4 1C    LDA    <$1C
9073: 73 00       BEQ    $9075
9075: 80          CLRA
9076: 3A C4 AA    STA    <$AA
9079: 89          INCA
907A: 3A C4 AB    STA    <$AB
907D: 12 C4 3B    LDA    <$3B
9080: 34 03       CMPA   #$03
9082: 73 EB       BEQ    $906F
9084: 28 01       BITA   #$01
9086: 63 02       BNE    $908A
9088: AA 10       BSR    $909A
908A: 10 01       LDA    #$01
908C: 3A C4 AA    STA    <$AA
908F: 89          INCA
9090: 3A C4 AB    STA    <$AB
9093: 12 C4 3B    LDA    <$3B
9096: 28 02       BITA   #$02
9098: 63 D5       BNE    $906F
909A: 12 C4 AB    LDA    <$AB
909D: 26 C4 1B    ANDA   <$1B
90A0: 63 CD       BNE    $906F
90A2: 12 C4 00    LDA    <$00
90A5: 73 03       BEQ    $90AA
90A7: 68 FE 96    LBRA   $8F40
90AA: 46 41 D2    LDU    #$41D2
90AD: 42 5C 18    LDX    #$5C18
90B0: 40 00 80    LDD    #$0080
90B3: 58 C4 AB    STD    <$AB
90B6: 10 80       LDA    #$80
90B8: 3A C4 AD    STA    <$AD
90BB: 12 C4 AA    LDA    <$AA
90BE: 73 11       BEQ    $90D1
90C0: 46 41 EB    LDU    #$41EB
90C3: 42 5C 38    LDX    #$5C38
90C6: 40 01 48    LDD    #$0148
90C9: 58 C4 AB    STD    <$AB
90CC: 10 83       LDA    #$83
90CE: 3A C4 AD    STA    <$AD
90D1: 12 24 02    LDA    #$02,X
90D4: 34 70       CMPA   #$70
90D6: 73 50       BEQ    $9128
90D8: 12 26       LDA    ,X
90DA: 30 80       ORA    #$80
90DC: 3A 26       STA    ,X
90DE: 8C          DECA
90DF: 3A 24 08    STA    #$08,X
90E2: 12 24 10    LDA    #$10,X
90E5: 24 7F       ANDA   #$7F
90E7: 3A 24 10    STA    #$10,X
90EA: 8C          DECA
90EB: 3A 24 18    STA    #$18,X
90EE: 10 22       LDA    #$22
90F0: 3A 24 01    STA    #$01,X
90F3: 3A 24 09    STA    #$09,X
90F6: 40 70 72    LDD    #$7072
90F9: 3A 24 02    STA    #$02,X
90FC: 3B 24 0A    STB    #$0A,X
90FF: 12 C4 AD    LDA    <$AD
9102: 3A 24 03    STA    #$03,X
9105: 3A 24 0B    STA    #$0B,X
9108: 10 E4       LDA    #$E4
910A: 3A 24 05    STA    #$05,X
910D: 3A 24 0D    STA    #$0D,X
9110: 41 C4 AB    LDD    <$AB
9113: 58 24 06    STD    #$06,X
9116: 54 00 20    ADDD   #$0020
9119: 58 24 0E    STD    #$0E,X
911C: 12 24 40    LDA    #$40,X
911F: 24 7F       ANDA   #$7F
9121: 3A 24 40    STA    #$40,X
9124: 8C          DECA
9125: 3A 24 48    STA    #$48,X
9128: 8F          RTS
9129: 12 C4 3D    LDA    <$3D
912C: 63 52       BNE    $9180
912E: 46 5C 00    LDU    #$5C00
9131: 10 FF       LDA    #$FF
9133: 3A 56       STA    ,U
9135: 8C          DECA
9136: 3A 54 08    STA    #$08,U
9139: 8C          DECA
913A: 3A 54 10    STA    #$10,U
913D: 40 00 80    LDD    #$0080
9140: 58 54 04    STD    #$04,U
9143: 58 54 0C    STD    #$0C,U
9146: 58 54 14    STD    #$14,U
9149: 11 D0       LDB    #$D0
914B: 58 54 06    STD    #$06,U
914E: 11 F0       LDB    #$F0
9150: 58 54 0E    STD    #$0E,U
9153: 40 01 30    LDD    #$0130
9156: 58 54 16    STD    #$16,U
9159: 40 6C 70    LDD    #$6C70
915C: 3A 54 02    STA    #$02,U
915F: 3B 54 0A    STB    #$0A,U
9162: 10 79       LDA    #$79
9164: 3A 54 12    STA    #$12,U
9167: 40 7F 9F    LDD    #$7F9F
916A: 3A 54 01    STA    #$01,U
916D: 3B 54 09    STB    #$09,U
9170: 10 4B       LDA    #$4B
9172: 3A 54 11    STA    #$11,U
9175: 10 14       LDA    #$14
9177: 3A 54 03    STA    #$03,U
917A: 3A 54 0B    STA    #$0B,U
917D: 3A 54 13    STA    #$13,U
9180: 8F          RTS
9181: 46 5C 00    LDU    #$5C00
9184: 12 C4 1C    LDA    <$1C
9187: 73 14       BEQ    $919D
9189: 12 C4 11    LDA    <$11
918C: 24 10       ANDA   #$10
918E: 63 0D       BNE    $919D
9190: 10 FF       LDA    #$FF
9192: 3A 56       STA    ,U
9194: 8C          DECA
9195: 3A 54 08    STA    #$08,U
9198: 8C          DECA
9199: 3A 54 10    STA    #$10,U
919C: 8F          RTS
919D: 10 7F       LDA    #$7F
919F: 3A 56       STA    ,U
91A1: 8C          DECA
91A2: 3A 54 08    STA    #$08,U
91A5: 8C          DECA
91A6: 3A 54 10    STA    #$10,U
91A9: 8F          RTS
91AA: 42 5C 18    LDX    #$5C18
91AD: 12 C4 3B    LDA    <$3B
91B0: 28 01       BITA   #$01
91B2: 63 09       BNE    $91BD
91B4: 12 C4 1B    LDA    <$1B
91B7: 28 01       BITA   #$01
91B9: 63 02       BNE    $91BD
91BB: AA 11       BSR    $91CE
91BD: 42 5C 38    LDX    #$5C38
91C0: 12 C4 3B    LDA    <$3B
91C3: 28 02       BITA   #$02
91C5: 63 32       BNE    $91F9
91C7: 12 C4 1B    LDA    <$1B
91CA: 28 02       BITA   #$02
91CC: 63 2B       BNE    $91F9
91CE: 12 07 05 3C LDA    $053C
91D2: 63 17       BNE    $91EB
91D4: 12 C4 11    LDA    <$11
91D7: 24 08       ANDA   #$08
91D9: 63 10       BNE    $91EB
91DB: 12 26       LDA    ,X
91DD: 30 80       ORA    #$80
91DF: 3A 26       STA    ,X
91E1: 12 24 08    LDA    #$08,X
91E4: 30 80       ORA    #$80
91E6: 3A 24 08    STA    #$08,X
91E9: 60 0E       BRA    $91F9
91EB: 12 26       LDA    ,X
91ED: 24 7F       ANDA   #$7F
91EF: 3A 26       STA    ,X
91F1: 12 24 08    LDA    #$08,X
91F4: 24 7F       ANDA   #$7F
91F6: 3A 24 08    STA    #$08,X
91F9: 8F          RTS
91FA: 8F          RTS
91FB: 8F          RTS
91FC: 8F          RTS
91FD: 12 C4 09    LDA    <$09
9200: 9C          ASLA
9201: 42 F3 AF    LDX    #jump_table_f3af
9204: A8 A8       JMP    [A,X]	; [indirect_jump] [nb_entries=15]
9206: 12 C4 3D    LDA    <$3D
9209: 63 40       BNE    $924B
920B: 13 C4 3B    LDB    <$3B
920E: 63 05       BNE    $9215
9210: 13 C4 1B    LDB    <$1B
9213: 73 36       BEQ    $924B
9215: 12 07 05 2A LDA    $052A
9219: 63 03       BNE    $921E
921B: AB 06 AC    LBSR   $98CA
921E: AB 1E 2E    LBSR   $B04F
9221: 12 07 05 2A LDA    $052A
9225: 63 12       BNE    $9239
9227: AB 41 9D    LBSR   $D3C7
922A: AB 39 4F    LBSR   $CB7C
922D: AB 38 31    LBSR   $CA61
9230: 12 07 05 3C LDA    $053C
9234: 63 03       BNE    $9239
9236: AB 42 AE    LBSR   $D4E7
9239: AB FF 6E    LBSR   $91AA
923C: AB 1B CA    LBSR   $AE09
923F: AB FE 2E    LBSR   $9070
9242: AB F9 09    LBSR   $8B4E
9245: AB FF B4    LBSR   $91FC
9248: 68 5A A8    LBRA   $ECF3
924B: 82 07 05 00 CLR    $0500
924F: 82 07 05 01 CLR    $0501
9253: 82 07 05 04 CLR    $0504
9257: 11 FF       LDB    #$FF
9259: 3B C4 08    STB    <$08
925C: 8B C4 09    INC    <$09
925F: 34 00       CMPA   #$00
9261: 63 06       BNE    $9269
9263: AB FE C3    LBSR   $9129
9266: 68 58 C9    LBRA   $EB32
9269: 12 C4 D4    LDA    <$D4
926C: 34 08       CMPA   #$08
926E: 73 03       BEQ    $9273
9270: 68 58 AB    LBRA   $EB1E
9273: 8F          RTS
9274: AB 00 5C    LBSR   $92D3
9277: 82 07 05 2A CLR    $052A
927B: AB 1B 8B    LBSR   $AE09
927E: 10 01       LDA    #$01
9280: 3A C4 3F    STA    <$3F
9283: 12 C4 3D    LDA    <$3D
9286: 73 0A       BEQ    $9292
9288: 12 07 05 3D LDA    $053D
928C: 63 04       BNE    $9292
928E: 8B C4 09    INC    <$09
9291: 8F          RTS
9292: 10 01       LDA    #$01
9294: 3A 07 05 23 STA    $0523
9298: 12 C4 1B    LDA    <$1B
929B: 73 11       BEQ    $92AE
929D: 10 80       LDA    #$80
929F: 3A C4 08    STA    <$08
92A2: AB FD CB    LBSR   $9070
92A5: AB F8 A6    LBSR   $8B4E
92A8: AB 1D A4    LBSR   $B04F
92AB: 68 37 B3    LBRA   $CA61
92AE: 12 07 05 3D LDA    $053D
92B2: 63 13       BNE    $92C7
92B4: AB FE 72    LBSR   $9129
92B7: AB FE F0    LBSR   $91AA
92BA: 12 C4 D4    LDA    <$D4
92BD: 34 08       CMPA   #$08
92BF: 73 0C       BEQ    $92CD
92C1: 10 03       LDA    #$03
92C3: 3A C4 09    STA    <$09
92C6: 8F          RTS
92C7: 10 07       LDA    #$07
92C9: 3A C4 09    STA    <$09
92CC: 8F          RTS
92CD: 10 04       LDA    #$04
92CF: 3A C4 09    STA    <$09
92D2: 8F          RTS
92D3: 12 07 05 A8 LDA    $05A8
92D7: 73 17       BEQ    $92F0
92D9: 42 09 00    LDX    #$0900
92DC: 44 05 A9    LDY    #$05A9
92DF: 12 C4 3B    LDA    <$3B
92E2: AA 03       BSR    $92E7
92E4: 42 09 40    LDX    #$0940
92E7: 81          CLRB
92E8: 93          LSRA
92E9: 62 03       BCC    $92EE
92EB: 13 24 18    LDB    #$18,X
92EE: 3B 30       STB    ,Y+
92F0: 8F          RTS
92F1: 12 07 05 3D LDA    $053D
92F5: 73 30       BEQ    $9327
92F7: 3A C4 3B    STA    <$3B
92FA: 40 02 40    LDD    #$0240
92FD: AB EF F1    LBSR   $82F1
9300: 40 01 0D    LDD    #$010D
9303: AB EF EB    LBSR   $82F1
9306: 40 02 80    LDD    #$0280
9309: AB EF E5    LBSR   $82F1
930C: 40 01 0C    LDD    #$010C
930F: AB EF DF    LBSR   $82F1
9312: 40 02 00    LDD    #$0200
9315: AB EF D9    LBSR   $82F1
9318: 40 01 0A    LDD    #$010A
931B: AB EF D3    LBSR   $82F1
931E: 11 12       LDB    #$12
9320: AB EF CE    LBSR   $82F1
9323: 82 07 05 3D CLR    $053D
9327: 12 C4 FF    LDA    <$FF
932A: 63 06       BNE    $9332
932C: AB 05 9B    LBSR   $98CA
932F: 68 01 92    LBRA   $94C4
9332: AB F5 0D    LBSR   $8842
9335: AB F5 AF    LBSR   $88E7
9338: 82 C4 0C    CLR    <$0C
933B: 82 C4 3F    CLR    <$3F
933E: 82 C4 FF    CLR    <$FF
9341: 82 07 16 4C CLR    $164C
9345: 12 C4 D4    LDA    <$D4
9348: 1C 09       SUBA   #$09
934A: 63 03       BNE    $934F
934C: 3A C4 D4    STA    <$D4
934F: 8B C4 D4    INC    <$D4
9352: 42 60 32    LDX    #$6032
9355: AB 1A 13    LBSR   $AD6B
9358: 40 03 06    LDD    #$0306
935B: 3A C4 06    STA    <$06
935E: 3B C4 09    STB    <$09
9361: 8F          RTS
9362: AB 1A A4    LBSR   $AE09
9365: 12 C4 08    LDA    <$08
9368: 73 04       BEQ    $936E
936A: 8E C4 08    DEC    <$08
936D: 8F          RTS
936E: 12 C4 FF    LDA    <$FF
9371: 63 03       BNE    $9376
9373: 68 01 4E    LBRA   $94C4
9376: 12 07 05 3D LDA    $053D
937A: 73 07       BEQ    $9383
937C: 10 05       LDA    #$05
937E: 3A C4 09    STA    <$09
9381: 60 47       BRA    $93CA
9383: 80          CLRA
9384: 81          CLRB
9385: 3A C4 C5    STA    <$C5
9388: 3A C4 3D    STA    <$3D
938B: 3A C4 FF    STA    <$FF
938E: 3A C4 3C    STA    <$3C
9391: 3A C4 0C    STA    <$0C
9394: 3A C4 3F    STA    <$3F
9397: 3A 07 05 23 STA    $0523
939B: 42 5C 00    LDX    #$5C00
939E: 12 26       LDA    ,X
93A0: 24 7F       ANDA   #$7F
93A2: 3A 26       STA    ,X
93A4: 8C          DECA
93A5: 3A 24 08    STA    #$08,X
93A8: 8C          DECA
93A9: 3A 24 10    STA    #$10,X
93AC: 10 05       LDA    #$05
93AE: 3A C4 09    STA    <$09
93B1: 8F          RTS
93B2: 8F          RTS
93B3: 12 C4 08    LDA    <$08
93B6: 73 04       BEQ    $93BC
93B8: 8E C4 08    DEC    <$08
93BB: 8F          RTS
93BC: AB 58 99    LBSR   $EC58
93BF: 12 C4 0C    LDA    <$0C
93C2: 34 02       CMPA   #$02
93C4: 63 03       BNE    $93C9
93C6: 8E C4 09    DEC    <$09
93C9: 8F          RTS
93CA: 12 C4 00    LDA    <$00
93CD: 63 2D       BNE    $93FC
93CF: 12 07 05 62 LDA    $0562
93D3: 73 07       BEQ    $93DC
93D5: 12 C4 2B    LDA    <$2B
93D8: 28 F0       BITA   #$F0
93DA: 63 20       BNE    $93FC
93DC: 12 07 05 62 LDA    $0562
93E0: 73 07       BEQ    $93E9
93E2: 12 C4 2F    LDA    <$2F
93E5: 28 F0       BITA   #$F0
93E7: 63 13       BNE    $93FC
93E9: 10 83       LDA    #$83
93EB: 3A C4 BA    STA    <current_bank_ba
93EE: 39 C4 BA    SETLN  <current_bank_ba
93F1: AB CE 1C    LBSR   lb3_6210
93F4: 12 07 18 B2 LDA    $18B2
93F8: 34 05       CMPA   #$05
93FA: 63 1D       BNE    $9419
93FC: 40 00 00    LDD    #$0000
93FF: 58 07 05 00 STD    $0500
9403: 3A 07 05 04 STA    $0504
9407: 40 70 70    LDD    #$7070
940A: 58 07 05 A2 STD    $05A2
940E: 58 07 05 A4 STD    $05A4
9412: 82 07 18 B2 CLR    $18B2
9416: 8B C4 09    INC    <$09
9419: 8F          RTS
941A: AB 55 E4    LBSR   $EA01
941D: 40 00 00    LDD    #$0000
9420: 3A 07 05 3C STA    $053C
9424: 3A 07 06 80 STA    $0680
9428: 92 07 05 3D TST    $053D
942C: 6B FE C2    LBNE   $92F1
942F: 58 07 05 5A STD    $055A
9433: 58 07 05 5C STD    $055C
9437: 3A C4 1C    STA    <$1C
943A: 3A C4 3C    STA    <$3C
943D: 12 C4 3B    LDA    <$3B
9440: 28 01       BITA   #$01
9442: 73 04       BEQ    $9448
9444: 82 07 05 62 CLR    $0562
9448: 12 C4 3B    LDA    <$3B
944B: 28 02       BITA   #$02
944D: 73 04       BEQ    $9453
944F: 82 07 05 64 CLR    $0564
9453: 82 C4 3B    CLR    <$3B
9456: 40 01 08    LDD    #$0108
9459: 3A C4 06    STA    <$06
945C: 3B C4 09    STB    <$09
945F: 40 00 02    LDD    #$0002
9462: 58 C4 07    STD    <$07
9465: 8F          RTS
9466: AB 57 0F    LBSR   $EB78
9469: 12 C4 0C    LDA    <$0C
946C: 34 02       CMPA   #$02
946E: 63 11       BNE    $9481
9470: 10 03       LDA    #$03
9472: 3A C4 09    STA    <$09
9475: 8B 07 05 A8 INC    $05A8
9479: 12 07 05 A8 LDA    $05A8
947D: 34 02       CMPA   #$02
947F: 73 01       BEQ    $9482
9481: 8F          RTS
9482: 82 07 05 A8 CLR    $05A8
9486: 82 07 05 3D CLR    $053D
948A: 82 C4 3D    CLR    <$3D
948D: 68 FC 99    LBRA   $9129
9490: 40 02 00    LDD    #$0200
9493: 3A C4 06    STA    <$06
9496: 3B C4 09    STB    <$09
9499: 80          CLRA
949A: 58 C4 02    STD    <$02
949D: 58 07 05 62 STD    $0562
94A1: 58 07 05 64 STD    $0564
94A5: 58 07 05 66 STD    $0566
94A9: 58 07 05 68 STD    $0568
94AD: 58 07 05 5A STD    $055A
94B1: 58 07 05 5C STD    $055C
94B5: 58 07 05 5E STD    $055E
94B9: 58 07 05 60 STD    $0560
94BD: 58 C4 1A    STD    <$1A
94C0: 3A C4 3B    STA    <$3B
94C3: 8F          RTS
94C4: 42 5C D8    LDX    #$5CD8
94C7: 12 C4 0F    LDA    <$0F
94CA: 9C          ASLA
94CB: 46 F3 C1    LDU    #jump_table_f3c1
94CE: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=6]
94D0: 12 C4 3D    LDA    <$3D
94D3: 63 03       BNE    $94D8
94D5: AB 56 64    LBSR   $EB3C
94D8: AB 00 7E    LBSR   $9559
94DB: AB F4 2E    LBSR   $890C
94DE: 12 C4 D4    LDA    <$D4
94E1: 34 08       CMPA   #$08
94E3: 73 03       BEQ    $94E8
94E5: AB 00 9B    LBSR   $9583
94E8: 42 5C D8    LDX    #$5CD8
94EB: 46 F3 C9    LDU    #$F3C9
94EE: 10 18       LDA    #$18
94F0: 3A C4 AA    STA    <$AA
94F3: 41 51       LDD    ,U++
94F5: 58 21       STD    ,X++
94F7: 8E C4 AA    DEC    <$AA
94FA: 63 F7       BNE    $94F3
94FC: 8B C4 0F    INC    <$0F
94FF: 8F          RTS
9500: 10 03       LDA    #$03
9502: 3A C4 AB    STA    <$AB
9505: 10 02       LDA    #$02
9507: 3A C4 AA    STA    <$AA
950A: 41 24 06    LDD    #$06,X
950D: 56 00 04    SUBD   #$0004
9510: 58 24 06    STD    #$06,X
9513: 08 24 08    LEAX   #$08,X
9516: 8E C4 AA    DEC    <$AA
9519: 63 EF       BNE    $950A
951B: 8E C4 AB    DEC    <$AB
951E: 73 09       BEQ    $9529
9520: 41 24 FE    LDD    #$-02,X
9523: 4A 01 20    CMPD   #$0120
9526: 72 DD       BCS    $9505
9528: 8F          RTS
9529: 41 24 FE    LDD    #$-02,X
952C: 4A 01 60    CMPD   #$0160
952F: 61 F7       BHI    $9528
9531: AB F2 FD    LBSR   $8831
9534: AB F3 71    LBSR   $88A8
9537: 40 50 02    LDD    #$5002
953A: 58 C4 0E    STD    <$0E
953D: 8F          RTS
953E: 8E C4 0E    DEC    <$0E
9541: 63 06       BNE    $9549
9543: 40 10 03    LDD    #$1003
9546: 58 C4 0E    STD    <$0E
9549: 8F          RTS
954A: 8E C4 0E    DEC    <$0E
954D: 63 09       BNE    $9558
954F: 8B C4 FF    INC    <$FF
9552: 82 C4 0F    CLR    <$0F
9555: 82 C4 BF    CLR    <$BF
9558: 8F          RTS
9559: 42 5C 18    LDX    #$5C18
955C: 12 26       LDA    ,X
955E: 24 7F       ANDA   #$7F
9560: 3A 26       STA    ,X
9562: 08 24 08    LEAX   #$08,X
9565: 4C 5C D8    CMPX   #$5CD8
9568: 72 F2       BCS    $955C
956A: 8F          RTS
956B: 42 5C 18    LDX    #$5C18
956E: 12 26       LDA    ,X
9570: 30 80       ORA    #$80
9572: 3A 26       STA    ,X
9574: 08 24 08    LEAX   #$08,X
9577: 4C 5C D8    CMPX   #$5CD8
957A: 72 F2       BCS    $956E
957C: 8F          RTS
957D: 12 C4 3F    LDA    <$3F
9580: 73 01       BEQ    $9583
9582: 8F          RTS
9583: 10 27       LDA    #$27
9585: 3A C4 AA    STA    <$AA
9588: 42 07 00    LDX    #$0700
958B: 13 24 00    LDB    #$00,X
958E: 73 2C       BEQ    $95BC
9590: 80          CLRA
9591: 81          CLRB
9592: 58 24 3E    STD    #$3E,X
9595: 13 24 0E    LDB    #$0E,X
9598: 1D 10       SUBB   #$10
959A: 62 06       BCC    $95A2
959C: 11 10       LDB    #$10
959E: 3B 24 0E    STB    #$0E,X
95A1: 81          CLRB
95A2: 9D          ASLB
95A3: A0          ROLA
95A4: 46 19 00    LDU    #$1900
95A7: 0A D7       LEAU   D,U
95A9: 45 56       LDY    ,U
95AB: 73 0D       BEQ    $95BA
95AD: 47 34 3E    LDU    #$3E,Y
95B0: 73 05       BEQ    $95B7
95B2: 45 34 3E    LDY    #$3E,Y
95B5: 60 F6       BRA    $95AD
95B7: 0A 34 3E    LEAU   #$3E,Y
95BA: 59 56       STX    ,U
95BC: 08 24 40    LEAX   #$40,X
95BF: 8E C4 AA    DEC    <$AA
95C2: 63 C7       BNE    $958B
95C4: 40 40 A0    LDD    #$40A0
95C7: 3A C4 AA    STA    <$AA
95CA: 3B C4 AB    STB    <$AB
95CD: 82 C4 AC    CLR    <$AC
95D0: 46 5D 08    LDU    #$5D08
95D3: 40 19 00    LDD    #$1900
95D6: 58 C4 AD    STD    <$AD
95D9: 43 CC AD    LDX    [<$AD]
95DC: 73 0A       BEQ    $95E8
95DE: AA 2A       BSR    $960A
95E0: 43 24 3E    LDX    #$3E,X
95E3: 63 F9       BNE    $95DE
95E5: 59 CC AD    STX    [<$AD]
95E8: 41 C4 AD    LDD    <$AD
95EB: 54 00 02    ADDD   #$0002
95EE: 58 C4 AD    STD    <$AD
95F1: 8E C4 AB    DEC    <$AB
95F4: 63 E3       BNE    $95D9
95F6: 92 C4 AA    TST    <$AA
95F9: 73 0E       BEQ    $9609
95FB: 12 56       LDA    ,U
95FD: 24 7F       ANDA   #$7F
95FF: 3A 56       STA    ,U
9601: 0A 54 08    LEAU   #$08,U
9604: 8E C4 AA    DEC    <$AA
9607: 63 F2       BNE    $95FB
9609: 8F          RTS
960A: 41 24 0B    LDD    #$0B,X
960D: 55 24 09    ADDD   #$09,X
9610: 58 24 09    STD    #$09,X
9613: 13 24 0B    LDB    #$0B,X
9616: B2          SEX
9617: 1A 24 08    ADCA   #$08,X
961A: 3A 24 08    STA    #$08,X
961D: 4C 09 00    CMPX   #$0900
9620: 62 16       BCC    $9638
9622: 41 24 08    LDD    #$08,X
9625: 75 06       BMI    $962D
9627: 34 02       CMPA   #$02
9629: 73 07       BEQ    $9632
962B: 60 0B       BRA    $9638
962D: 40 00 00    LDD    #$0000
9630: 60 03       BRA    $9635
9632: 40 01 FF    LDD    #$01FF
9635: 58 24 08    STD    #$08,X
9638: 41 24 10    LDD    #$10,X
963B: 55 24 0E    ADDD   #$0E,X
963E: 58 24 0E    STD    #$0E,X
9641: 13 24 10    LDB    #$10,X
9644: B2          SEX
9645: 1A 24 0D    ADCA   #$0D,X
9648: 3A 24 0D    STA    #$0D,X
964B: 41 24 14    LDD    #$14,X
964E: 63 05       BNE    $9655
9650: 45 24 12    LDY    #$12,X
9653: 73 25       BEQ    $967A
9655: 54 FF D2    ADDD   #$FFD2
9658: 58 24 14    STD    #$14,X
965B: 55 24 12    ADDD   #$12,X
965E: 65 17       BPL    $9677
9660: 92 24 35    TST    #$35,X
9663: 65 0D       BPL    $9672
9665: 41 24 14    LDD    #$14,X
9668: 4A FD D8    CMPD   #$FDD8
966B: 67 05       BGT    $9672
966D: 40 01 CC    LDD    #$01CC
9670: 60 02       BRA    $9674
9672: 80          CLRA
9673: 81          CLRB
9674: 58 24 14    STD    #$14,X
9677: 58 24 12    STD    #$12,X
967A: 92 C4 AA    TST    <$AA
967D: 63 01       BNE    $9680
967F: 8F          RTS
9680: 92 24 03    TST    #$03,X
9683: 65 03       BPL    $9688
9685: 80          CLRA
9686: 60 30       BRA    $96B8
9688: 12 24 06    LDA    #$06,X
968B: 73 2E       BEQ    $96BB
968D: 8E 24 06    DEC    #$06,X
9690: 63 29       BNE    $96BB
9692: 3A 24 03    STA    #$03,X
9695: 12 24 05    LDA    #$05,X
9698: 89          INCA
9699: 36 24 04    CMPA   #$04,X
969C: 72 1A       BCS    $96B8
969E: 44 F8 E1    LDY    #$F8E1
96A1: 12 24 33    LDA    #$33,X
96A4: 9C          ASLA
96A5: 45 B0       LDY    A,Y
96A7: 12 24 02    LDA    #$02,X
96AA: 12 B0       LDA    A,Y
96AC: 3A 24 02    STA    #$02,X
96AF: 10 FF       LDA    #$FF
96B1: 3A 24 03    STA    #$03,X
96B4: 80          CLRA
96B5: 3A 24 35    STA    #$35,X
96B8: 3A 24 05    STA    #$05,X
96BB: 0C 40       PUSHS  U
96BD: 44 F8 5D    LDY    #$F85D
96C0: 12 24 33    LDA    #$33,X
96C3: 9C          ASLA
96C4: 16 24 33    ADDA   #$33,X
96C7: 47 B0       LDU    A,Y
96C9: 47 56       LDU    ,U
96CB: 89          INCA
96CC: 89          INCA
96CD: 12 B0       LDA    A,Y
96CF: 3A C4 BA    STA    <current_bank_ba
96D2: 39 C4 BA    SETLN  <current_bank_ba
96D5: 3F B5       TFR    U,Y
96D7: 0E 40       PULLS  U
96D9: 12 24 02    LDA    #$02,X
96DC: 09 B0       LEAY   A,Y
96DE: 45 B0       LDY    A,Y
96E0: 12 30       LDA    ,Y+
96E2: 3A 24 04    STA    #$04,X
96E5: 12 24 05    LDA    #$05,X
96E8: 9C          ASLA
96E9: 45 B0       LDY    A,Y
96EB: 80          CLRA
96EC: 13 36       LDB    ,Y
96EE: 94          LSRB
96EF: 25 0F       ANDB   #$0F
96F1: 3B C4 AF    STB    <$AF
96F4: 3B C4 B0    STB    <$B0
96F7: 13 24 03    LDB    #$03,X
96FA: 73 07       BEQ    $9703
96FC: A0          ROLA
96FD: 2E 24 07    EORA   #$07,X
9700: 3A 24 07    STA    #$07,X
9703: 82 C4 B1    CLR    <$B1
9706: 82 C4 B2    CLR    <$B2
9709: 12 30       LDA    ,Y+
970B: 9C          ASLA
970C: 62 03       BCC    $9711
970E: 8E C4 B0    DEC    <$B0
9711: 9C          ASLA
9712: A2 C4 B1    ROL    <$B1
9715: 9C          ASLA
9716: A2 C4 B2    ROL    <$B2
9719: 9E C4 B2    ASL    <$B2
971C: 41 24 12    LDD    #$12,X
971F: 55 24 0E    ADDD   #$0E,X
9722: 3F 90       TFR    A,B
9724: A0          ROLA
9725: 17 30       ADDB   ,Y+
9727: 1A 24 0D    ADCA   #$0D,X
972A: 24 01       ANDA   #$01
972C: 3B 54 05    STB    #$05,U
972F: 13 C4 AF    LDB    <$AF
9732: 37 C4 B0    CMPB   <$B0
9735: 63 03       BNE    $973A
9737: 32 C4 B2    ORA    <$B2
973A: 3A 54 04    STA    #$04,U
973D: 13 30       LDB    ,Y+
973F: 12 24 07    LDA    #$07,X
9742: 63 08       BNE    $974C
9744: B2          SEX
9745: 55 24 08    ADDD   #$08,X
9748: 24 01       ANDA   #$01
974A: 60 1B       BRA    $9767
974C: 0C 14       PUSHS  X,B			; [manual_stack_push]
974E: 42 97 F1    LDX    #$97F1
9751: 13 36       LDB    ,Y
9753: A1          ROLB
9754: A1          ROLB
9755: A1          ROLB
9756: A1          ROLB
9757: 25 07       ANDB   #$07
9759: 13 A1       LDB    B,X
975B: 1F 60       SUBB   ,S+		; [local]
975D: 0E 10       PULLS  X			; [manual_stack_pull]
975F: B2          SEX
9760: 55 24 08    ADDD   #$08,X
9763: 24 01       ANDA   #$01
9765: 30 02       ORA    #$02
9767: 58 54 06    STD    #$06,U
976A: 41 31       LDD    ,Y++
976C: 58 54 01    STD    #$01,U
976F: 12 24 34    LDA    #$34,X
9772: 13 C4 AF    LDB    <$AF
9775: 37 C4 B0    CMPB   <$B0
9778: 63 09       BNE    $9783
977A: 13 C4 B1    LDB    <$B1
977D: 73 04       BEQ    $9783
977F: 12 07 06 94 LDA    $0694
9783: 3A 54 03    STA    #$03,U
9786: 12 56       LDA    ,U
9788: 13 24 01    LDB    #$01,X
978B: 25 07       ANDB   #$07
978D: 35 04       CMPB   #$04
978F: 71 04       BLS    $9795
9791: 24 7F       ANDA   #$7F
9793: 60 02       BRA    $9797
9795: 30 80       ORA    #$80
9797: 3A 56       STA    ,U
9799: 12 C4 AC    LDA    <$AC
979C: 3A 24 3D    STA    #$3D,X
979F: 8B C4 AC    INC    <$AC
97A2: 8E C4 AA    DEC    <$AA
97A5: 73 09       BEQ    $97B0
97A7: 0A 54 08    LEAU   #$08,U
97AA: 8E C4 AF    DEC    <$AF
97AD: 6B FF 6C    LBNE   $971C
97B0: 12 24 03    LDA    #$03,X
97B3: 73 08       BEQ    $97BD
97B5: 12 36       LDA    ,Y
97B7: 3A 24 06    STA    #$06,X
97BA: 82 24 03    CLR    #$03,X
97BD: 41 54 F9    LDD    #$-07,U
97C0: 4A 7A 48    CMPD   #$7A48
97C3: 73 12       BEQ    $97D7
97C5: 4A 7A 4C    CMPD   #$7A4C
97C8: 73 01       BEQ    $97CB
97CA: 8F          RTS
97CB: 12 24 06    LDA    #$06,X
97CE: 1C 05       SUBA   #$05
97D0: 34 07       CMPA   #$07
97D2: 61 1C       BHI    $97F0
97D4: 9C          ASLA
97D5: 60 0F       BRA    $97E6
97D7: 12 24 06    LDA    #$06,X
97DA: 1C 08       SUBA   #$08
97DC: 9C          ASLA
97DD: 3F 90       TFR    A,B
97DF: 17 54 FD    ADDB   #$-03,U
97E2: 3B 54 FD    STB    #$-03,U
97E5: 86          NEGA
97E6: 9C          ASLA
97E7: 9C          ASLA
97E8: 9C          ASLA
97E9: 9C          ASLA
97EA: 32 54 FC    ORA    #$-04,U
97ED: 3A 54 FC    STA    #$-04,U
97F0: 8F          RTS

97F9: 12 C4 06    LDA    <$06
97FC: 13 C4 09    LDB    <$09
97FF: 4A 04 05    CMPD   #$0405
9802: 73 0A       BEQ    $980E
9804: 8B 07 16 5B INC    $165B
9808: 42 60 40    LDX    #$6040
980B: 68 15 5D    LBRA   $AD6B
980E: 42 63 C0    LDX    #$63C0
9811: 68 15 57    LBRA   $AD6B
9814: 46 28 8C    LDU    #$288C
9817: 5B 07 16 00 STU    $1600
981B: 46 48 8C    LDU    #$488C
981E: 5B 07 16 02 STU    $1602
9822: 46 64 17    LDU    #$6417
9825: 5B 07 16 0A STU    $160A
9829: 46 07 00    LDU    #$0700
982C: 5B 07 16 54 STU    $1654
9830: 46 64 5D    LDU    #$645D
9833: 5B 07 16 6E STU    $166E
9837: 68 0F 30    LBRA   $A76A
983A: 46 28 8C    LDU    #$288C
983D: 5B 07 16 00 STU    $1600
9841: 46 48 8C    LDU    #$488C
9844: 5B 07 16 02 STU    $1602
9848: 46 6C 73    LDU    #$6C73
984B: 5B 07 16 0A STU    $160A
984F: 46 07 00    LDU    #$0700
9852: 5B 07 16 54 STU    $1654
9856: 46 6D 45    LDU    #$6D45
9859: 5B 07 16 6E STU    $166E
985D: AB 0F 0A    LBSR   $A76A
9860: 46 30 8C    LDU    #$308C
9863: 5B 07 16 00 STU    $1600
9867: 46 50 8C    LDU    #$508C
986A: 5B 07 16 02 STU    $1602
986E: 46 6C B9    LDU    #$6CB9
9871: 5B 07 16 0A STU    $160A
9875: 46 04 00    LDU    #$0400
9878: 5B 07 16 54 STU    $1654
987C: AB 0E EB    LBSR   $A76A
987F: AB 52 C4    LBSR   $EB46
9882: 12 C4 C5    LDA    <$C5
9885: 34 04       CMPA   #$04
9887: 72 01       BCS    $988A
9889: 8F          RTS
988A: 40 03 02    LDD    #$0302
988D: 58 C4 AA    STD    <$AA
9890: 10 93       LDA    #$93
9892: 3A C4 AC    STA    <$AC
9895: 46 34 A4    LDU    #$34A4
9898: 5B C4 AD    STU    <$AD
989B: 46 54 A4    LDU    #$54A4
989E: 5B C4 AF    STU    <$AF
98A1: 68 14 6A    LBRA   $AD0E
98A4: 46 28 8C    LDU    #$288C
98A7: 5B 07 16 00 STU    $1600
98AB: 46 48 8C    LDU    #$488C
98AE: 5B 07 16 02 STU    $1602
98B2: 46 6C FF    LDU    #$6CFF
98B5: 5B 07 16 0A STU    $160A
98B9: 46 07 00    LDU    #$0700
98BC: 5B 07 16 54 STU    $1654
98C0: 46 6D 45    LDU    #$6D45
98C3: 5B 07 16 6E STU    $166E
98C7: 68 0E A0    LBRA   $A76A
98CA: AB 0B A4    LBSR   $A471
98CD: 12 07 16 4C LDA    $164C
98D1: 63 04       BNE    $98D7
98D3: 82 07 16 4A CLR    $164A
98D7: 12 07 16 4A LDA    $164A
98DB: 9C          ASLA
98DC: 42 F4 78    LDX    #jump_table_f478
98DF: A8 A8       JMP    [A,X]	; [indirect_jump] [nb_entries=30]
98E1: 10 04       LDA    #$04
98E3: 3A C4 AA    STA    <$AA
98E6: 42 05 82    LDX    #$0582
98E9: 41 26       LDD    ,X
98EB: 55 C4 AF    ADDD   <$AF
98EE: 58 21       STD    ,X++
98F0: 8E C4 AA    DEC    <$AA
98F3: 63 F9       BNE    $98EE
98F5: 8F          RTS
98F6: 10 0C       LDA    #$0C
98F8: 3A C4 AA    STA    <$AA
98FB: 42 05 6A    LDX    #$056A
98FE: 41 26       LDD    ,X
9900: 55 07 18 F6 ADDD   $18F6
9904: 58 21       STD    ,X++
9906: 8E C4 AA    DEC    <$AA
9909: 63 F9       BNE    $9904
990B: 10 04       LDA    #$04
990D: 3A C4 AA    STA    <$AA
9910: 42 05 9A    LDX    #$059A
9913: 12 07 16 5B LDA    $165B
9917: 34 03       CMPA   #$03
9919: 72 06       BCS    $9921
991B: 40 00 0A    LDD    #$000A
991E: 58 C4 AF    STD    <$AF
9921: 41 26       LDD    ,X
9923: 55 C4 AF    ADDD   <$AF
9926: 58 21       STD    ,X++
9928: 8E C4 AA    DEC    <$AA
992B: 63 F9       BNE    $9926
992D: 8F          RTS
992E: 42 0B C0    LDX    #$0BC0
9931: 12 24 00    LDA    #$00,X
9934: 73 0F       BEQ    $9945
9936: 12 24 20    LDA    #$20,X
9939: 63 0A       BNE    $9945
993B: 41 24 08    LDD    #$08,X
993E: 57 07 18 F6 SUBD   $18F6
9942: 58 24 08    STD    #$08,X
9945: 08 24 40    LEAX   #$40,X
9948: 4C 10 00    CMPX   #$1000
994B: 72 E4       BCS    $9931
994D: 8F          RTS
994E: 42 0B C0    LDX    #$0BC0
9951: 12 24 00    LDA    #$00,X
9954: 73 0F       BEQ    $9965
9956: 12 24 20    LDA    #$20,X
9959: 73 0A       BEQ    $9965
995B: 41 24 08    LDD    #$08,X
995E: 57 07 18 F6 SUBD   $18F6
9962: 58 24 08    STD    #$08,X
9965: 08 24 40    LEAX   #$40,X
9968: 4C 10 00    CMPX   #$1000
996B: 72 E4       BCS    $9951
996D: 8F          RTS
996E: 42 0B C0    LDX    #$0BC0
9971: 12 24 00    LDA    #$00,X
9974: 73 0F       BEQ    $9985
9976: 12 24 20    LDA    #$20,X
9979: 63 0A       BNE    $9985
997B: 41 24 08    LDD    #$08,X
997E: 55 07 18 F6 ADDD   $18F6
9982: 58 24 08    STD    #$08,X
9985: 08 24 40    LEAX   #$40,X
9988: 4C 10 00    CMPX   #$1000
998B: 72 E4       BCS    $9971
998D: 8F          RTS
998E: 42 0B C0    LDX    #$0BC0
9991: 12 24 00    LDA    #$00,X
9994: 73 0F       BEQ    $99A5
9996: 12 24 20    LDA    #$20,X
9999: 73 0A       BEQ    $99A5
999B: 41 24 08    LDD    #$08,X
999E: 55 07 18 F6 ADDD   $18F6
99A2: 58 24 08    STD    #$08,X
99A5: 08 24 40    LEAX   #$40,X
99A8: 4C 10 00    CMPX   #$1000
99AB: 72 E4       BCS    $9991
99AD: 8F          RTS
99AE: 42 07 00    LDX    #$0700
99B1: 41 24 08    LDD    #$08,X
99B4: 57 07 18 F6 SUBD   $18F6
99B8: 58 24 08    STD    #$08,X
99BB: 08 24 40    LEAX   #$40,X
99BE: 4C 0B 80    CMPX   #$0B80
99C1: 72 EE       BCS    $99B1
99C3: 8F          RTS
99C4: 42 09 00    LDX    #$0900
99C7: 41 24 08    LDD    #$08,X
99CA: 57 07 18 F6 SUBD   $18F6
99CE: 58 24 08    STD    #$08,X
99D1: 08 24 40    LEAX   #$40,X
99D4: 4C 09 80    CMPX   #$0980
99D7: 72 EE       BCS    $99C7
99D9: 8F          RTS
99DA: 42 07 00    LDX    #$0700
99DD: 41 24 08    LDD    #$08,X
99E0: 55 07 18 F6 ADDD   $18F6
99E4: 58 24 08    STD    #$08,X
99E7: 08 24 40    LEAX   #$40,X
99EA: 4C 0B 80    CMPX   #$0B80
99ED: 72 EE       BCS    $99DD
99EF: 8F          RTS
99F0: 82 07 16 3B CLR    $163B
99F4: 40 00 01    LDD    #$0001
99F7: 58 07 18 F6 STD    $18F6
99FB: AB FF B0    LBSR   $99AE
99FE: 60 10       BRA    $9A10
9A00: 10 01       LDA    #$01
9A02: 3A 07 16 3B STA    $163B
9A06: 40 00 01    LDD    #$0001
9A09: 58 07 18 F6 STD    $18F6
9A0D: AB FF CA    LBSR   $99DA
9A10: 46 F4 80    LDU    #jump_table_f480
9A13: 12 C4 D4    LDA    <$D4
9A16: 8C          DECA
9A17: 9C          ASLA
9A18: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=26]
9A1A: 41 07 16 22 LDD    $1622
9A1E: 55 07 16 40 ADDD   $1640
9A22: 75 07       BMI    $9A2B
9A24: 3A 07 16 33 STA    $1633
9A28: 80          CLRA
9A29: 60 04       BRA    $9A2F
9A2B: 82 07 16 33 CLR    $1633
9A2F: 58 07 16 40 STD    $1640
9A33: AB 0E AA    LBSR   $A8E0
9A36: 8F          RTS
9A37: 41 07 16 24 LDD    $1624
9A3B: 55 07 16 42 ADDD   $1642
9A3F: 75 07       BMI    $9A48
9A41: 3A 07 16 33 STA    $1633
9A45: 80          CLRA
9A46: 60 04       BRA    $9A4C
9A48: 82 07 16 33 CLR    $1633
9A4C: 58 07 16 42 STD    $1642
9A50: 68 0F E9    LBRA   $AA3C
9A53: 41 07 16 40 LDD    $1640
9A57: 57 07 16 22 SUBD   $1622
9A5B: 65 0A       BPL    $9A67
9A5D: 86          NEGA
9A5E: 8C          DECA
9A5F: 3A 07 16 33 STA    $1633
9A63: 10 FF       LDA    #$FF
9A65: 60 04       BRA    $9A6B
9A67: 82 07 16 33 CLR    $1633
9A6B: 58 07 16 40 STD    $1640
9A6F: 68 10 A0    LBRA   $AB12
9A72: 41 07 16 42 LDD    $1642
9A76: 57 07 16 24 SUBD   $1624
9A7A: 65 0A       BPL    $9A86
9A7C: 86          NEGA
9A7D: 8C          DECA
9A7E: 3A 07 16 33 STA    $1633
9A82: 10 FF       LDA    #$FF
9A84: 60 04       BRA    $9A8A
9A86: 82 07 16 33 CLR    $1633
9A8A: 58 07 16 42 STD    $1642
9A8E: 68 10 FD    LBRA   $AB8E
9A91: 12 07 16 3B LDA    $163B
9A95: 63 03       BNE    $9A9A
9A97: 68 FF 80    LBRA   $9A1A
9A9A: 68 FF B6    LBRA   $9A53
9A9D: 12 07 16 3B LDA    $163B
9AA1: 63 03       BNE    $9AA6
9AA3: 68 FF 91    LBRA   $9A37
9AA6: 68 FF C9    LBRA   $9A72
9AA9: 12 07 16 4D LDA    $164D
9AAD: 63 08       BNE    $9AB7
9AAF: 8B 07 16 5A INC    $165A
9AB3: 8B 07 18 B0 INC    $18B0
9AB7: 8F          RTS
9AB8: 12 07 16 37 LDA    $1637
9ABC: 63 0E       BNE    $9ACC
9ABE: 82 07 16 3B CLR    $163B
9AC2: 12 07 16 5A LDA    $165A
9AC6: 9C          ASLA
9AC7: 42 F5 32    LDX    #jump_table_f532
9ACA: A8 A8       JMP    [A,X]	; [indirect_jump] [nb_entries=43]
9ACC: 12 07 16 3A LDA    $163A
9AD0: 73 03       BEQ    $9AD5
9AD2: 68 FF BC    LBRA   $9A91
9AD5: 8F          RTS
9AD6: 12 07 16 38 LDA    $1638
9ADA: 34 06       CMPA   #$06
9ADC: 72 0A       BCS    $9AE8
9ADE: 8B 07 16 5A INC    $165A
9AE2: 10 30       LDA    #$30
9AE4: 3A 07 16 4B STA    $164B
9AE8: 68 FF B2    LBRA   $9A9D
9AEB: 12 07 16 4B LDA    $164B
9AEF: 34 30       CMPA   #$30
9AF1: 61 17       BHI    $9B0A
9AF3: 10 40       LDA    #$40
9AF5: 3A 07 16 4B STA    $164B
9AF9: AB 50 09    LBSR   $EB05
9AFC: 60 0C       BRA    $9B0A
9AFE: 41 07 16 24 LDD    $1624
9B02: 4A 01 90    CMPD   #$0190
9B05: 72 E4       BCS    $9AEB
9B07: AB 00 AC    LBSR   $9BB6
9B0A: 41 07 16 24 LDD    $1624
9B0E: 56 00 04    SUBD   #$0004
9B11: 72 34       BCS    $9B47
9B13: 58 07 16 24 STD    $1624
9B17: 68 FF 83    LBRA   $9A9D
9B1A: AB 00 99    LBSR   $9BB6
9B1D: 41 07 16 24 LDD    $1624
9B21: 54 00 08    ADDD   #$0008
9B24: 58 07 16 24 STD    $1624
9B28: 4A 04 80    CMPD   #$0480
9B2B: 72 04       BCS    $9B31
9B2D: 8B 07 16 5A INC    $165A
9B31: AB FF 69    LBSR   $9A9D
9B34: 12 07 16 4F LDA    $164F
9B38: 73 0C       BEQ    $9B46
9B3A: 13 07 16 33 LDB    $1633
9B3E: 80          CLRA
9B3F: 58 07 18 F6 STD    $18F6
9B43: 68 FE 7E    LBRA   $99C4
9B46: 8F          RTS
9B47: 8B 07 16 5A INC    $165A
9B4B: 8F          RTS
9B4C: AB 00 67    LBSR   $9BB6
9B4F: 12 07 16 38 LDA    $1638
9B53: 34 03       CMPA   #$03
9B55: 63 DA       BNE    $9B31
9B57: 8B 07 16 5A INC    $165A
9B5B: 8F          RTS
9B5C: 12 07 16 38 LDA    $1638
9B60: 34 06       CMPA   #$06
9B62: 63 CD       BNE    $9B31
9B64: 8B 07 16 5A INC    $165A
9B68: 8F          RTS
9B69: 40 00 02    LDD    #$0002
9B6C: 58 07 18 F6 STD    $18F6
9B70: 41 07 05 57 LDD    $0557
9B74: 57 07 18 F6 SUBD   $18F6
9B78: 58 07 05 57 STD    $0557
9B7C: AB FE 0F    LBSR   $998E
9B7F: 8B 07 16 5A INC    $165A
9B83: 40 02 00    LDD    #$0200
9B86: 3A 07 16 4E STA    $164E
9B8A: 3B 07 18 F8 STB    $18F8
9B8E: AB 4F 88    LBSR   $EB19
9B91: 40 04 FF    LDD    #$04FF
9B94: 42 0D C0    LDX    #$0DC0
9B97: 46 0E 00    LDU    #$0E00
9B9A: 58 24 02    STD    #$02,X
9B9D: 58 54 02    STD    #$02,U
9BA0: 12 07 16 5A LDA    $165A
9BA4: 34 0C       CMPA   #$0C
9BA6: 63 0D       BNE    $9BB5
9BA8: 8B 07 18 AB INC    $18AB
9BAC: 10 02       LDA    #$02
9BAE: 3A 07 18 9E STA    $189E
9BB2: 68 00 17    LBRA   $9BCC
9BB5: 8F          RTS
9BB6: 8E 07 16 4B DEC    $164B
9BBA: 63 F9       BNE    $9BB5
9BBC: 10 30       LDA    #$30
9BBE: 3A 07 16 4B STA    $164B
9BC2: 12 C4 D4    LDA    <$D4
9BC5: 93          LSRA
9BC6: 7A 4E D3    LBCS   $EA9C
9BC9: 68 4E 49    LBRA   $EA15
9BCC: 11 02       LDB    #$02
9BCE: 42 09 00    LDX    #$0900
9BD1: 12 24 00    LDA    #$00,X
9BD4: 73 08       BEQ    $9BDE
9BD6: 10 05       LDA    #$05
9BD8: 3A 24 37    STA    #$37,X
9BDB: 82 24 17    CLR    #$17,X
9BDE: 08 24 40    LEAX   #$40,X
9BE1: 8D          DECB
9BE2: 63 ED       BNE    $9BD1
9BE4: 8F          RTS
9BE5: 12 07 16 4E LDA    $164E
9BE9: 13 07 18 F8 LDB    $18F8
9BED: 56 00 01    SUBD   #$0001
9BF0: 63 05       BNE    $9BF7
9BF2: 8B 07 16 5A INC    $165A
9BF6: 8F          RTS
9BF7: 4A 00 80    CMPD   #$0080
9BFA: 73 09       BEQ    $9C05
9BFC: 3A 07 16 4E STA    $164E
9C00: 3B 07 18 F8 STB    $18F8
9C04: 8F          RTS
9C05: 3A 07 16 4E STA    $164E
9C09: 3B 07 18 F8 STB    $18F8
9C0D: 12 07 16 5A LDA    $165A
9C11: 34 0C       CMPA   #$0C
9C13: 73 03       BEQ    $9C18
9C15: 68 00 0A    LBRA   $9C22
9C18: 8F          RTS
9C19: 8B 07 16 5A INC    $165A
9C1D: 8B 07 16 4F INC    $164F
9C21: 8F          RTS
9C22: 40 05 FF    LDD    #$05FF
9C25: 42 0D C0    LDX    #$0DC0
9C28: 46 0E 00    LDU    #$0E00
9C2B: 58 24 02    STD    #$02,X
9C2E: 58 54 02    STD    #$02,U
9C31: 68 4E 13    LBRA   $EA47
9C34: 8B 07 16 5A INC    $165A
9C38: AB FF 11    LBSR   $9B4C
9C3B: 10 01       LDA    #$01
9C3D: 3A C4 3D    STA    <$3D
9C40: 8F          RTS
9C41: 41 07 05 57 LDD    $0557
9C45: 56 00 02    SUBD   #$0002
9C48: 58 07 05 57 STD    $0557
9C4C: 12 07 18 AE LDA    $18AE
9C50: 14 02       ADDA   #$02
9C52: 3A 07 18 AE STA    $18AE
9C56: 40 00 02    LDD    #$0002
9C59: 58 07 18 F6 STD    $18F6
9C5D: AB FD 7A    LBSR   $99DA
9C60: 68 FD 2B    LBRA   $998E
9C63: 41 07 05 57 LDD    $0557
9C67: 54 00 02    ADDD   #$0002
9C6A: 58 07 05 57 STD    $0557
9C6E: 12 07 18 AE LDA    $18AE
9C72: 1C 02       SUBA   #$02
9C74: 3A 07 18 AE STA    $18AE
9C78: 40 00 02    LDD    #$0002
9C7B: 58 07 18 F6 STD    $18F6
9C7F: AB FD 2C    LBSR   $99AE
9C82: 68 FC C9    LBRA   $994E
9C85: 41 07 05 57 LDD    $0557
9C89: 56 00 01    SUBD   #$0001
9C8C: 58 07 05 57 STD    $0557
9C90: 8B 07 18 AE INC    $18AE
9C94: 40 00 01    LDD    #$0001
9C97: 58 07 18 F6 STD    $18F6
9C9B: AB FD 3C    LBSR   $99DA
9C9E: 68 FC ED    LBRA   $998E
9CA1: 41 07 05 57 LDD    $0557
9CA5: 54 00 01    ADDD   #$0001
9CA8: 58 07 05 57 STD    $0557
9CAC: 8E 07 18 AE DEC    $18AE
9CB0: 40 00 01    LDD    #$0001
9CB3: 58 07 18 F6 STD    $18F6
9CB7: AB FC F4    LBSR   $99AE
9CBA: 68 FC 91    LBRA   $994E
9CBD: 8F          RTS
9CBE: AB FE F5    LBSR   $9BB6
9CC1: 12 07 16 5B LDA    $165B
9CC5: 9C          ASLA
9CC6: 46 F5 92    LDU    #jump_table_f592
9CC9: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=5]
9CCB: 8B 07 16 5B INC    $165B
9CCF: 8B 07 16 5A INC    $165A
9CD3: 68 00 5C    LBRA   $9D32
9CD6: 41 07 16 22 LDD    $1622
9CDA: 4A 0A 00    CMPD   #$0A00
9CDD: 6A FF EB    LBCC   $9CCB
9CE0: 54 00 06    ADDD   #$0006
9CE3: 58 07 16 22 STD    $1622
9CE7: 68 00 48    LBRA   $9D32
9CEA: 41 07 05 57 LDD    $0557
9CEE: 34 F0       CMPA   #$F0
9CF0: 62 40       BCC    $9D32
9CF2: 4A 01 00    CMPD   #$0100
9CF5: 72 3B       BCS    $9D32
9CF7: 8B 07 16 5B INC    $165B
9CFB: 82 07 16 5A CLR    $165A
9CFF: 60 31       BRA    $9D32
9D01: 41 07 16 12 LDD    $1612
9D05: 4A 6E E7    CMPD   #$6EE7
9D08: 63 28       BNE    $9D32
9D0A: 40 02 00    LDD    #$0200
9D0D: 58 07 16 22 STD    $1622
9D11: 10 03       LDA    #$03
9D13: 3A 07 16 51 STA    $1651
9D17: 8B 07 18 A9 INC    $18A9
9D1B: 8B 07 16 5B INC    $165B
9D1F: 60 11       BRA    $9D32
9D21: 40 6F 11    LDD    #$6F11
9D24: 4B 07 16 12 CMPD   $1612
9D28: 63 08       BNE    $9D32
9D2A: 8B 07 16 5B INC    $165B
9D2E: 8B 07 16 5A INC    $165A
9D32: 12 07 16 37 LDA    $1637
9D36: 73 09       BEQ    $9D41
9D38: 12 07 16 3A LDA    $163A
9D3C: 73 03       BEQ    $9D41
9D3E: AB FD 5C    LBSR   $9A9D
9D41: 12 07 16 4E LDA    $164E
9D45: 13 07 16 4D LDB    $164D
9D49: 42 F5 54    LDX    #jump_table_f554
9D4C: 9D          ASLB
9D4D: A8 A9       JMP    [B,X]	; [indirect_jump] [nb_entries=26]
9D4F: 10 3F       LDA    #$3F
9D51: 3A 07 16 4E STA    $164E
9D55: 10 02       LDA    #$02
9D57: 3A 07 16 4D STA    $164D
9D5B: 12 07 16 4E LDA    $164E
9D5F: 63 07       BNE    $9D68
9D61: 8B C4 3D    INC    <$3D
9D64: 8B 07 16 4D INC    $164D
9D68: 24 07       ANDA   #$07
9D6A: 34 08       CMPA   #$08
9D6C: 62 06       BCC    $9D74
9D6E: 9C          ASLA
9D6F: 42 F5 78    LDX    #jump_table_f578
9D72: A9 A8       JSR    [A,X]	; [indirect_jump] [nb_entries=8]
9D74: 82 07 16 3B CLR    $163B
9D78: 8E 07 16 4E DEC    $164E
9D7C: 62 06       BCC    $9D84
9D7E: 10 50       LDA    #$50
9D80: 3A 07 16 4E STA    $164E
9D84: 68 FD 0A    LBRA   $9A91
9D87: 12 07 16 37 LDA    $1637
9D8B: 73 44       BEQ    $9DD1
9D8D: 12 07 16 3A LDA    $163A
9D91: 7B 00 3D    LBEQ   $9DD1
9D94: AB FC FA    LBSR   $9A91
9D97: 12 07 16 36 LDA    $1636
9D9B: 63 34       BNE    $9DD1
9D9D: 12 07 16 3B LDA    $163B
9DA1: 63 17       BNE    $9DBA
9DA3: 41 07 05 58 LDD    $0558
9DA7: 55 07 16 24 ADDD   $1624
9DAB: 58 07 05 58 STD    $0558
9DAF: 12 07 05 57 LDA    $0557
9DB3: 18 00       ADCA   #$00
9DB5: 3A 07 05 57 STA    $0557
9DB9: 8F          RTS
9DBA: 41 07 05 58 LDD    $0558
9DBE: 57 07 16 24 SUBD   $1624
9DC2: 58 07 05 58 STD    $0558
9DC6: 12 07 05 57 LDA    $0557
9DCA: 20 00       SBCA   #$00
9DCC: 3A 07 05 57 STA    $0557
9DD0: 8F          RTS
9DD1: 12 07 18 B0 LDA    $18B0
9DD5: 9C          ASLA
9DD6: 46 F5 5C    LDU    #jump_table_f55c
9DD9: A8 D8       JMP    [A,U]		; [indirect_jump] [nb_entries=22]
9DDB: 12 07 16 37 LDA    $1637
9DDF: 7B FF EF    LBEQ   $9DD1
9DE2: 12 07 16 3A LDA    $163A
9DE6: 73 0C       BEQ    $9DF4
9DE8: AB FC A6    LBSR   $9A91
9DEB: 12 07 16 36 LDA    $1636
9DEF: 63 03       BNE    $9DF4
9DF1: 68 FC A9    LBRA   $9A9D
9DF4: 8F          RTS
9DF5: 12 07 16 37 LDA    $1637
9DF9: 7B FF D5    LBEQ   $9DD1
9DFC: 12 07 16 3A LDA    $163A
9E00: 73 0C       BEQ    $9E0E
9E02: AB FC 98    LBSR   $9A9D
9E05: 12 07 16 36 LDA    $1636
9E09: 63 03       BNE    $9E0E
9E0B: 68 FC 83    LBRA   $9A91
9E0E: 8F          RTS
9E0F: 12 07 16 37 LDA    $1637
9E13: 7B FF BB    LBEQ   $9DD1
9E16: 12 07 16 3A LDA    $163A
9E1A: 73 0C       BEQ    $9E28
9E1C: AB FC 72    LBSR   $9A91
9E1F: 12 07 16 36 LDA    $1636
9E23: 63 03       BNE    $9E28
9E25: 68 FF 75    LBRA   $9D9D
9E28: 8F          RTS
9E29: 12 07 16 37 LDA    $1637
9E2D: 73 13       BEQ    $9E42
9E2F: 12 07 16 3A LDA    $163A
9E33: 73 0C       BEQ    $9E41
9E35: AB FC 59    LBSR   $9A91
9E38: 12 07 16 36 LDA    $1636
9E3C: 63 03       BNE    $9E41
9E3E: 68 FC 5C    LBRA   $9A9D
9E41: 8F          RTS
9E42: 12 07 16 5A LDA    $165A
9E46: 46 F5 62    LDU    #jump_table_f562
9E49: 9C          ASLA
9E4A: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=19]
9E4C: 12 07 16 4D LDA    $164D
9E50: 63 EF       BNE    $9E41
9E52: 8B 07 16 5A INC    $165A
9E56: 40 A0 02    LDD    #$A002
9E59: 3A 07 16 5B STA    $165B
9E5D: 3B 07 18 AB STB    $18AB
9E61: 68 4D 00    LBRA   $EB64
9E64: 46 66 E9    LDU    #$66E9
9E67: 5B 07 16 3C STU    $163C
9E6B: 8B 07 18 AB INC    $18AB
9E6F: 8B 07 16 5A INC    $165A
9E73: 8F          RTS
9E74: 46 66 DB    LDU    #$66DB
9E77: 51 07 16 12 CMPU   $1612
9E7B: 72 0D       BCS    $9E8A
9E7D: 40 00 01    LDD    #$0001
9E80: 58 07 18 F6 STD    $18F6
9E84: AB FB 27    LBSR   $99AE
9E87: 68 FC 07    LBRA   $9A91
9E8A: 8B 07 16 5A INC    $165A
9E8E: 8F          RTS
9E8F: 82 07 18 AB CLR    $18AB
9E93: 12 07 18 B3 LDA    $18B3
9E97: AB 35 E0    LBSR   $D47A
9E9A: 46 0B C0    LDU    #$0BC0
9E9D: 40 FA 80    LDD    #$FA80
9EA0: 58 54 0B    STD    #$0B,U
9EA3: 8B 07 16 5A INC    $165A
9EA7: 68 4B B6    LBRA   $EA60
9EAA: 46 0B C0    LDU    #$0BC0
9EAD: 41 54 0B    LDD    #$0B,U
9EB0: 63 0D       BNE    $9EBF
9EB2: 8B 54 06    INC    #$06,U
9EB5: 8B 07 16 5A INC    $165A
9EB9: AB 4B A9    LBSR   $EA65
9EBC: 68 4C 8C    LBRA   $EB4B
9EBF: 54 00 1D    ADDD   #$001D
9EC2: 62 03       BCC    $9EC7
9EC4: 40 00 00    LDD    #$0000
9EC7: 58 54 0B    STD    #$0B,U
9ECA: 8F          RTS
9ECB: 8E 07 16 5B DEC    $165B
9ECF: 63 F9       BNE    $9ECA
9ED1: 8B 07 16 5A INC    $165A
9ED5: 82 07 18 AB CLR    $18AB
9ED9: 8B C4 DF    INC    <$DF
9EDC: 8F          RTS
9EDD: 46 66 E9    LDU    #$66E9
9EE0: 51 07 16 12 CMPU   $1612
9EE4: 72 0D       BCS    $9EF3
9EE6: 40 00 01    LDD    #$0001
9EE9: 58 07 18 F6 STD    $18F6
9EED: AB FA BE    LBSR   $99AE
9EF0: 68 FB 9E    LBRA   $9A91
9EF3: 46 0B C0    LDU    #$0BC0
9EF6: 10 20       LDA    #$20
9EF8: 3A 54 06    STA    #$06,U
9EFB: 8B 07 16 5A INC    $165A
9EFF: 8F          RTS
9F00: 41 21       LDD    ,X++
9F02: 58 51       STD    ,U++
9F04: 8E C4 AA    DEC    <$AA
9F07: 63 F7       BNE    $9F00
9F09: 8F          RTS
9F0A: AB 4B 58    LBSR   $EA65
9F0D: 46 0B C0    LDU    #$0BC0
9F10: 12 54 06    LDA    #$06,U
9F13: 63 31       BNE    $9F46
9F15: 8B 07 05 3C INC    $053C
9F19: 42 F4 43    LDX    #$F443
9F1C: 46 07 00    LDU    #$0700
9F1F: 10 0B       LDA    #$0B
9F21: 3A C4 AA    STA    <$AA
9F24: AB FF D9    LBSR   $9F00
9F27: 46 07 00    LDU    #$0700
9F2A: 10 08       LDA    #$08
9F2C: 11 4D       LDB    #$4D
9F2E: 58 54 33    STD    #$33,U
9F31: 10 FF       LDA    #$FF
9F33: 3A 54 35    STA    #$35,U
9F36: 82 54 3C    CLR    #$3C,U
9F39: 82 54 17    CLR    #$17,U
9F3C: 82 54 1F    CLR    #$1F,U
9F3F: 82 54 25    CLR    #$25,U
9F42: 8B 07 16 5A INC    $165A
9F46: 8F          RTS
9F47: 12 C4 3B    LDA    <$3B
9F4A: 73 FA       BEQ    $9F46
9F4C: 46 07 00    LDU    #$0700
9F4F: 12 54 17    LDA    #$17,U
9F52: 44 F3 F9    LDY    #jump_table_f3f9
9F55: 9C          ASLA
9F56: A8 B8       JMP    [A,Y]	; [indirect_jump] [nb_entries=11]
9F58: 12 54 35    LDA    #$35,U
9F5B: 63 23       BNE    $9F80
9F5D: 82 C4 DF    CLR    <$DF
9F60: 8B 54 17    INC    #$17,U
9F63: 40 04 00    LDD    #$0400
9F66: 58 54 18    STD    #$18,U
9F69: 46 0A 00    LDU    #$0A00
9F6C: 42 F4 0F    LDX    #$F40F
9F6F: 10 0D       LDA    #$0D
9F71: 3A C4 AA    STA    <$AA
9F74: AB FF 89    LBSR   $9F00
9F77: 46 0A 00    LDU    #$0A00
9F7A: 40 04 40    LDD    #$0440
9F7D: 58 54 33    STD    #$33,U
9F80: 8F          RTS
9F81: 46 07 00    LDU    #$0700
9F84: 12 54 35    LDA    #$35,U
9F87: 75 38       BMI    $9FC1
9F89: AB 02 B6    LBSR   $A242
9F8C: 41 54 18    LDD    #$18,U
9F8F: 56 00 01    SUBD   #$0001
9F92: 63 1E       BNE    $9FB2
9F94: 8B 54 17    INC    #$17,U
9F97: 11 06       LDB    #$06
9F99: 3B 07 16 4B STB    $164B
9F9D: 11 09       LDB    #$09
9F9F: 58 54 1A    STD    #$1A,U
9FA2: 10 01       LDA    #$01
9FA4: 3A 54 1C    STA    #$1C,U
9FA7: 12 54 25    LDA    #$25,U
9FAA: 63 14       BNE    $9FC0
9FAC: 8B 54 25    INC    #$25,U
9FAF: 68 4B 99    LBRA   $EB4B
9FB2: 58 54 18    STD    #$18,U
9FB5: 4A 00 20    CMPD   #$0020
9FB8: 63 06       BNE    $9FC0
9FBA: 40 15 FF    LDD    #$15FF
9FBD: 58 54 02    STD    #$02,U
9FC0: 8F          RTS
9FC1: 12 54 1F    LDA    #$1F,U
9FC4: 34 04       CMPA   #$04
9FC6: 62 2D       BCC    $9FF5
9FC8: 12 54 17    LDA    #$17,U
9FCB: 3A C4 B9    STA    <$B9
9FCE: 40 04 03    LDD    #$0403
9FD1: 3A 54 17    STA    #$17,U
9FD4: 3B 54 3C    STB    #$3C,U
9FD7: 12 C4 B9    LDA    <$B9
9FDA: 8C          DECA
9FDB: 73 E3       BEQ    $9FC0
9FDD: 46 0A 40    LDU    #$0A40
9FE0: 42 F4 29    LDX    #$F429
9FE3: 10 0D       LDA    #$0D
9FE5: 3A C4 AA    STA    <$AA
9FE8: AB FF 15    LBSR   $9F00
9FEB: 46 0A 40    LDU    #$0A40
9FEE: 40 04 4D    LDD    #$044D
9FF1: 58 54 33    STD    #$33,U
9FF4: 8F          RTS
9FF5: 40 17 FF    LDD    #$17FF
9FF8: 58 54 02    STD    #$02,U
9FFB: 82 54 18    CLR    #$18,U
9FFE: 40 05 03    LDD    #$0503
A001: 60 CE       BRA    $9FD1
A003: 46 07 00    LDU    #$0700
A006: 12 07 16 4B LDA    $164B
A00A: 8C          DECA
A00B: 3A 07 16 4B STA    $164B
A00F: 63 09       BNE    $A01A
A011: AB 4A 65    LBSR   $EA79
A014: 10 06       LDA    #$06
A016: 3A 07 16 4B STA    $164B
A01A: 12 54 35    LDA    #$35,U
A01D: 75 A2       BMI    $9FC1
A01F: 8E 54 1B    DEC    #$1B,U
A022: 63 28       BNE    $A04C
A024: 10 09       LDA    #$09
A026: 3A 54 1B    STA    #$1B,U
A029: 12 54 1A    LDA    #$1A,U
A02C: 89          INCA
A02D: 34 10       CMPA   #$10
A02F: 63 18       BNE    $A049
A031: 8E 54 1C    DEC    #$1C,U
A034: 63 12       BNE    $A048
A036: 10 01       LDA    #$01
A038: 3A 54 1C    STA    #$1C,U
A03B: 8B 54 17    INC    #$17,U
A03E: 40 14 FF    LDD    #$14FF
A041: 58 54 02    STD    #$02,U
A044: 82 54 1A    CLR    #$1A,U
A047: 8F          RTS
A048: 80          CLRA
A049: 3A 54 1A    STA    #$1A,U
A04C: 42 09 00    LDX    #$0900
A04F: 12 24 00    LDA    #$00,X
A052: 73 19       BEQ    $A06D
A054: 12 24 3C    LDA    #$3C,X
A057: 63 14       BNE    $A06D
A059: 12 54 1A    LDA    #$1A,U
A05C: 44 F5 C5    LDY    #$F5C5
A05F: 12 B0       LDA    A,Y
A061: AB BF 9C    LBSR   lb10_6000
A064: 12 07 16 31 LDA    $1631
A068: 63 03       BNE    $A06D
A06A: AB 01 A9    LBSR   $A216
A06D: 08 24 40    LEAX   #$40,X
A070: 4C 09 60    CMPX   #$0960
A073: 72 DA       BCS    $A04F
A075: 12 54 1A    LDA    #$1A,U
A078: 44 F5 C5    LDY    #$F5C5
A07B: 12 B0       LDA    A,Y
A07D: 34 05       CMPA   #$05
A07F: 63 03       BNE    $A084
A081: AB 00 01    LBSR   $A085
A084: 8F          RTS
A085: 44 0D 40    LDY    #$0D40
A088: 13 36       LDB    ,Y
A08A: 63 F8       BNE    $A084
A08C: 42 F4 59    LDX    #$F459
A08F: 46 0D 40    LDU    #$0D40
A092: 10 0B       LDA    #$0B
A094: 3A C4 AA    STA    <$AA
A097: AB FE 66    LBSR   $9F00
A09A: 46 0D 40    LDU    #$0D40
A09D: 40 04 4E    LDD    #$044E
A0A0: 58 54 33    STD    #$33,U
A0A3: 42 F4 59    LDX    #$F459
A0A6: 46 0D 80    LDU    #$0D80
A0A9: 10 0B       LDA    #$0B
A0AB: 3A C4 AA    STA    <$AA
A0AE: AB FE 4F    LBSR   $9F00
A0B1: 46 0D 80    LDU    #$0D80
A0B4: 40 04 4E    LDD    #$044E
A0B7: 58 54 33    STD    #$33,U
A0BA: 8B 54 02    INC    #$02,U
A0BD: 8F          RTS
A0BE: 46 07 00    LDU    #$0700
A0C1: 12 54 35    LDA    #$35,U
A0C4: 7D FE FA    LBMI   $9FC1
A0C7: 12 54 02    LDA    #$02,U
A0CA: 63 03       BNE    $A0CF
A0CC: 8E 54 17    DEC    #$17,U
A0CF: 8F          RTS
A0D0: 82 54 18    CLR    #$18,U
A0D3: AB 49 99    LBSR   $EA6F
A0D6: 40 05 02    LDD    #$0502
A0D9: 3A 54 17    STA    #$17,U
A0DC: 3B 54 3C    STB    #$3C,U
A0DF: 8F          RTS
A0E0: 46 07 00    LDU    #$0700
A0E3: 40 00 00    LDD    #$0000
A0E6: 58 54 0B    STD    #$0B,U
A0E9: 58 54 10    STD    #$10,U
A0EC: 40 01 47    LDD    #$0147
A0EF: 58 54 08    STD    #$08,U
A0F2: 12 54 35    LDA    #$35,U
A0F5: 73 D9       BEQ    $A0D0
A0F7: 8F          RTS
A0F8: 46 07 00    LDU    #$0700
A0FB: 8E 54 18    DEC    #$18,U
A0FE: 12 54 18    LDA    #$18,U
A101: 13 54 02    LDB    #$02,U
A104: 34 80       CMPA   #$80
A106: 63 09       BNE    $A111
A108: 35 13       CMPB   #$13
A10A: 73 30       BEQ    $A13C
A10C: AB 48 F2    LBSR   $EA01
A10F: 60 2B       BRA    $A13C
A111: 90          TSTA
A112: 63 28       BNE    $A13C
A114: 35 13       CMPB   #$13
A116: 63 14       BNE    $A12C
A118: 10 01       LDA    #$01
A11A: 3A 54 17    STA    #$17,U
A11D: 40 00 20    LDD    #$0020
A120: 58 54 18    STD    #$18,U
A123: 3A 54 3C    STA    #$3C,U
A126: 8B 54 1F    INC    #$1F,U
A129: 68 FE 86    LBRA   $9FB2
A12C: 8B 54 17    INC    #$17,U
A12F: 12 07 05 A8 LDA    $05A8
A133: 63 0C       BNE    $A141
A135: 10 11       LDA    #$11
A137: 3A 07 05 04 STA    $0504
A13B: 8F          RTS
A13C: 12 54 35    LDA    #$35,U
A13F: 73 95       BEQ    $A0D6
A141: 8F          RTS
A142: 12 07 18 AB LDA    $18AB
A146: 34 03       CMPA   #$03
A148: 73 F7       BEQ    $A141
A14A: 10 03       LDA    #$03
A14C: 3A 07 18 AB STA    $18AB
A150: AB FA 79    LBSR   $9BCC
A153: 68 4A 04    LBRA   $EB5A
A156: 42 60 7E    LDX    #$607E
A159: 59 C4 E0    STX    <$E0
A15C: 59 C4 E2    STX    <$E2
A15F: 59 C4 E4    STX    <$E4
A162: 59 C4 E6    STX    <$E6
A165: 8B 54 17    INC    #$17,U
A168: 10 FF       LDA    #$FF
A16A: 3A 54 18    STA    #$18,U
A16D: 42 09 00    LDX    #$0900
A170: 12 24 00    LDA    #$00,X
A173: 73 27       BEQ    $A19C
A175: 12 24 33    LDA    #$33,X
A178: 24 01       ANDA   #$01
A17A: 3A 24 07    STA    #$07,X
A17D: 63 0A       BNE    $A189
A17F: 12 24 40    LDA    #$40,X
A182: 73 12       BEQ    $A196
A184: 40 00 FF    LDD    #$00FF
A187: 60 08       BRA    $A191
A189: 12 24 C0    LDA    #$-40,X
A18C: 73 08       BEQ    $A196
A18E: 40 01 FF    LDD    #$01FF
A191: 58 24 02    STD    #$02,X
A194: 60 06       BRA    $A19C
A196: 40 02 FF    LDD    #$02FF
A199: 58 24 02    STD    #$02,X
A19C: 08 24 40    LEAX   #$40,X
A19F: 4C 09 60    CMPX   #$0960
A1A2: 72 CC       BCS    $A170
A1A4: 8F          RTS
A1A5: 8E 54 18    DEC    #$18,U
A1A8: 63 FA       BNE    $A1A4
A1AA: 8B 54 17    INC    #$17,U
A1AD: 8F          RTS
A1AE: 8B 54 17    INC    #$17,U
A1B1: 8B C4 3D    INC    <$3D
A1B4: 12 C4 3B    LDA    <$3B
A1B7: 3A C4 1B    STA    <$1B
A1BA: 3A 07 05 3D STA    $053D
A1BE: 40 06 20    LDD    #$0620
A1C1: 58 C4 B6    STD    <$B6
A1C4: 82 C4 B8    CLR    <$B8
A1C7: 10 04       LDA    #$04
A1C9: 3A C4 B9    STA    <$B9
A1CC: 95 C4 3B    LSR    <$3B
A1CF: 62 33       BCC    $A204
A1D1: 42 05 5A    LDX    #$055A
A1D4: 12 C4 B8    LDA    <$B8
A1D7: 9C          ASLA
A1D8: 47 A0       LDU    A,X
A1DA: 42 1A 7F    LDX    #$1A7F
A1DD: 51 24 01    CMPU   #$01,X
A1E0: 72 10       BCS    $A1F2
A1E2: 45 C4 B6    LDY    <$B6
A1E5: 5B 34 02    STU    #$02,Y
A1E8: 11 09       LDB    #$09
A1EA: 3B 34 04    STB    #$04,Y
A1ED: 8B 34 08    INC    #$08,Y
A1F0: 60 12       BRA    $A204
A1F2: 45 C4 B6    LDY    <$B6
A1F5: 10 04       LDA    #$04
A1F7: 3A 34 08    STA    #$08,Y
A1FA: 42 05 A2    LDX    #$05A2
A1FD: 12 C4 B8    LDA    <$B8
A200: 11 70       LDB    #$70
A202: 3B A0       STB    A,X
A204: 45 C4 B6    LDY    <$B6
A207: 09 34 10    LEAY   #$10,Y
A20A: 5A C4 B6    STY    <$B6
A20D: 8B C4 B8    INC    <$B8
A210: 8E C4 B9    DEC    <$B9
A213: 63 B7       BNE    $A1CC
A215: 8F          RTS
A216: 40 06 FF    LDD    #$06FF
A219: 1E 24 07    SUBA   #$07,X
A21C: 58 24 02    STD    #$02,X
A21F: 40 FF 70    LDD    #$FF70
A222: 58 24 35    STD    #$35,X
A225: 10 03       LDA    #$03
A227: 3A 24 3C    STA    #$3C,X
A22A: 40 FF 00    LDD    #$FF00
A22D: 58 24 0B    STD    #$0B,X
A230: 80          CLRA
A231: 58 24 10    STD    #$10,X
A234: 40 02 80    LDD    #$0280
A237: 58 24 14    STD    #$14,X
A23A: 12 24 33    LDA    #$33,X
A23D: 11 0A       LDB    #$0A
A23F: 68 47 2D    LBRA   $E96F
A242: 42 09 00    LDX    #$0900
A245: 12 24 3C    LDA    #$3C,X
A248: 63 42       BNE    $A28C
A24A: 10 83       LDA    #$83
A24C: 3A C4 BA    STA    <current_bank_ba
A24F: 39 C4 BA    SETLN  <current_bank_ba
A252: AB BF 44    LBSR   lb3_6199
A255: 10 8A       LDA    #$8A
A257: 3A C4 BA    STA    <current_bank_ba
A25A: 39 C4 BA    SETLN  <current_bank_ba
A25D: 45 24 39    LDY    #$39,X
A260: 73 2A       BEQ    $A28C
A262: 12 34 18    LDA    #$18,Y
A265: 63 25       BNE    $A28C
A267: 40 37 FF    LDD    #$37FF
A26A: 58 24 02    STD    #$02,X
A26D: 40 00 03    LDD    #$0003
A270: 3B 24 20    STB    #$20,X
A273: 3A 24 35    STA    #$35,X
A276: 11 21       LDB    #$21
A278: 58 54 18    STD    #$18,U
A27B: 81          CLRB
A27C: 58 24 0B    STD    #$0B,X
A27F: 58 24 10    STD    #$10,X
A282: 0C 40       PUSHS  U
A284: 46 0A 00    LDU    #$0A00
A287: AB 32 34    LBSR   $D4BE
A28A: 0E C0       PULLS  U,PC
A28C: 08 24 40    LEAX   #$40,X
A28F: 4C 09 60    CMPX   #$0960
A292: 72 B1       BCS    $A245
A294: 8F          RTS
A295: 12 07 16 5A LDA    $165A
A299: 9C          ASLA
A29A: 46 F4 94    LDU    #jump_table_f494
A29D: A9 D8       JSR    [A,U]	; [indirect_jump] [nb_entries=16]
A29F: 41 07 05 52 LDD    x_scroll_shadow_0552
A2A3: 58 07 05 57 STD    $0557
A2A7: 8F          RTS
A2A8: 12 07 16 37 LDA    $1637
A2AC: 73 12       BEQ    $A2C0
A2AE: 82 07 16 3B CLR    $163B
A2B2: 13 C4 A1    LDB    <$A1
A2B5: 29 80       BITB   #$80
A2B7: 7B F7 D7    LBEQ   $9A91
A2BA: AB F8 F9    LBSR   $9BB6
A2BD: 68 F7 D1    LBRA   $9A91
A2C0: 41 07 16 22 LDD    $1622
A2C4: 4A 06 00    CMPD   #$0600
A2C7: 62 0E       BCC    $A2D7
A2C9: 8B 07 16 5A INC    $165A
A2CD: 13 C4 A1    LDB    <$A1
A2D0: 29 80       BITB   #$80
A2D2: 73 03       BEQ    $A2D7
A2D4: AB 48 2E    LBSR   $EB05
A2D7: 41 07 16 22 LDD    $1622
A2DB: 56 00 18    SUBD   #$0018
A2DE: 62 0C       BCC    $A2EC
A2E0: 10 08       LDA    #$08
A2E2: 3A 07 16 4E STA    $164E
A2E6: 80          CLRA
A2E7: 81          CLRB
A2E8: 8B 07 16 5A INC    $165A
A2EC: 58 07 16 22 STD    $1622
A2F0: 41 07 05 52 LDD    x_scroll_shadow_0552
A2F4: 4A 0B C0    CMPD   #$0BC0
A2F7: 72 37       BCS    $A330
A2F9: 44 0C 00    LDY    #$0C00
A2FC: 12 34 00    LDA    #$00,Y
A2FF: 63 2F       BNE    $A330
A301: 8B 34 00    INC    #$00,Y
A304: 40 42 FF    LDD    #$42FF
A307: 58 34 02    STD    #$02,Y
A30A: 40 01 CE    LDD    #$01CE
A30D: 58 34 08    STD    #$08,Y
A310: 40 00 50    LDD    #$0050
A313: 58 34 0D    STD    #$0D,Y
A316: 40 04 40    LDD    #$0440
A319: 58 34 33    STD    #$33,Y
A31C: 44 55 47    LDY    #$5547
A31F: 40 0A 0A    LDD    #$0A0A
A322: 58 31       STD    ,Y++
A324: 58 36       STD    ,Y
A326: 44 35 47    LDY    #$3547
A329: 40 1E 1E    LDD    #$1E1E
A32C: 58 31       STD    ,Y++
A32E: 58 36       STD    ,Y
A330: 13 C4 A1    LDB    <$A1
A333: 29 80       BITB   #$80
A335: 7B F7 59    LBEQ   $9A91
A338: AB F8 7B    LBSR   $9BB6
A33B: 68 F7 53    LBRA   $9A91
A33E: 8E 07 16 4E DEC    $164E
A342: 63 04       BNE    $A348
A344: 8B 07 16 5A INC    $165A
A348: 46 0C 00    LDU    #$0C00
A34B: 12 07 16 4E LDA    $164E
A34F: 1C 02       SUBA   #$02
A351: 34 02       CMPA   #$02
A353: 72 15       BCS    $A36A
A355: 41 07 05 52 LDD    x_scroll_shadow_0552
A359: 56 00 02    SUBD   #$0002
A35C: 58 07 05 52 STD    x_scroll_shadow_0552
A360: 41 54 08    LDD    #$08,U
A363: 54 00 02    ADDD   #$0002
A366: 58 54 08    STD    #$08,U
A369: 8F          RTS
A36A: 41 07 05 52 LDD    x_scroll_shadow_0552
A36E: 54 00 02    ADDD   #$0002
A371: 58 07 05 52 STD    x_scroll_shadow_0552
A375: 41 54 08    LDD    #$08,U
A378: 56 00 02    SUBD   #$0002
A37B: 58 54 08    STD    #$08,U
A37E: 8F          RTS
A37F: 44 0B C0    LDY    #$0BC0
A382: 8B 34 00    INC    #$00,Y
A385: 40 43 FF    LDD    #$43FF
A388: 58 34 02    STD    #$02,Y
A38B: 40 01 00    LDD    #$0100
A38E: 58 34 08    STD    #$08,Y
A391: 40 00 10    LDD    #$0010
A394: 58 34 0D    STD    #$0D,Y
A397: 40 04 00    LDD    #$0400
A39A: 58 34 10    STD    #$10,Y
A39D: 40 04 01    LDD    #$0401
A3A0: 58 34 33    STD    #$33,Y
A3A3: 8B 07 16 5A INC    $165A
A3A7: 10 09       LDA    #$09
A3A9: 3A 07 16 4E STA    $164E
A3AD: 8F          RTS
A3AE: 8E 07 16 4E DEC    $164E
A3B2: 63 16       BNE    $A3CA
A3B4: 8B 07 16 5A INC    $165A
A3B8: 46 0B C0    LDU    #$0BC0
A3BB: 80          CLRA
A3BC: 81          CLRB
A3BD: 58 54 10    STD    #$10,U
A3C0: 13 C4 A1    LDB    <$A1
A3C3: 29 80       BITB   #$80
A3C5: 73 03       BEQ    $A3CA
A3C7: 68 47 95    LBRA   $EB5F
A3CA: 8F          RTS
A3CB: 12 C4 D4    LDA    <$D4
A3CE: 8C          DECA
A3CF: 42 F5 88    LDX    #$F588
A3D2: 13 A0       LDB    A,X
A3D4: 3B 07 16 4F STB    $164F
A3D8: 9C          ASLA
A3D9: 42 F4 A0    LDX    #$F4A0
A3DC: 43 A0       LDX    A,X
A3DE: 46 16 64    LDU    #$1664
A3E1: 10 07       LDA    #$07
A3E3: 3A 07 16 31 STA    $1631
A3E7: 41 21       LDD    ,X++
A3E9: 58 51       STD    ,U++
A3EB: 8E 07 16 31 DEC    $1631
A3EF: 63 F6       BNE    $A3E7
A3F1: 10 02       LDA    #$02
A3F3: 3A 07 16 31 STA    $1631
A3F7: 46 16 72    LDU    #$1672
A3FA: 43 07 16 68 LDX    $1668
A3FE: 08 24 3F    LEAX   #$3F,X
A401: 10 03       LDA    #$03
A403: 3A 07 16 32 STA    $1632
A407: 59 51       STX    ,U++
A409: 08 24 46    LEAX   #$46,X
A40C: 8E 07 16 32 DEC    $1632
A410: 63 F5       BNE    $A407
A412: 43 07 16 6A LDX    $166A
A416: 08 24 3F    LEAX   #$3F,X
A419: 8E 07 16 31 DEC    $1631
A41D: 63 E2       BNE    $A401
A41F: 12 C4 D4    LDA    <$D4
A422: 8C          DECA
A423: 63 0B       BNE    $A430
A425: 43 07 16 7C LDX    $167C
A429: 08 24 F2    LEAX   #$-0E,X
A42C: 59 07 16 7C STX    $167C
A430: 43 07 16 6C LDX    $166C
A434: 08 25 01 1F LEAX   #$011F,X
A438: 12 C4 D4    LDA    <$D4
A43B: 34 08       CMPA   #$08
A43D: 63 03       BNE    $A442
A43F: 08 24 23    LEAX   #$23,X
A442: 59 07 16 7E STX    $167E
A446: 8F          RTS
A447: 41 07 16 50 LDD    $1650
A44B: 58 07 16 54 STD    $1654
A44F: 8F          RTS
A450: 41 07 16 52 LDD    $1652
A454: 58 07 16 54 STD    $1654
A458: 8F          RTS
A459: 12 C4 D4    LDA    <$D4
A45C: 8C          DECA
A45D: 9C          ASLA
A45E: 42 F5 DF    LDX    #$F5DF
A461: 47 A0       LDU    A,X
A463: 5B 07 16 50 STU    $1650
A467: 42 F5 F3    LDX    #$F5F3
A46A: 47 A0       LDU    A,X
A46C: 5B 07 16 52 STU    $1652
A470: 8F          RTS
A471: 12 C4 D4    LDA    <$D4
A474: 73 0C       BEQ    $A482
A476: 8C          DECA
A477: 46 F5 D5    LDU    #$F5D5
A47A: 12 D0       LDA    A,U
A47C: 3A C4 BA    STA    <current_bank_ba
A47F: 39 C4 BA    SETLN  <current_bank_ba
A482: 8F          RTS
A483: 42 F5 9B    LDX    #$F59B
A486: 12 C4 D4    LDA    <$D4
A489: 12 A0       LDA    A,X
A48B: 3A 07 06 94 STA    $0694
A48F: 40 60 00    LDD    #$6000
A492: 58 C4 E0    STD    <$E0
A495: 58 C4 E2    STD    <$E2
A498: 58 C4 E4    STD    <$E4
A49B: 58 C4 E6    STD    <$E6
A49E: 8B 07 16 4C INC    $164C
A4A2: 12 C4 D4    LDA    <$D4
A4A5: 34 0A       CMPA   #$0A
A4A7: 63 06       BNE    $A4AF
A4A9: 10 03       LDA    #$03
A4AB: 3A 07 16 4A STA    $164A
A4AF: 82 07 05 41 CLR    $0541
A4B3: 82 07 18 A8 CLR    $18A8
A4B7: 82 07 18 AB CLR    $18AB
A4BB: 40 01 2C    LDD    #$012C
A4BE: 58 07 18 9E STD    $189E
A4C2: AB FF 06    LBSR   $A3CB
A4C5: 42 10 32    LDX    #$1032
A4C8: 12 C4 D4    LDA    <$D4
A4CB: 34 06       CMPA   #$06
A4CD: 72 03       BCS    $A4D2
A4CF: 42 54 76    LDX    #$5476
A4D2: 0C 10       PUSHS  X
A4D4: 0E 06       PULLS  D
A4D6: 3A 07 3D 80 STA    $3D80
A4DA: 3B 07 3F 00 STB    $3F00
A4DE: AB FF 90    LBSR   $A471
A4E1: 82 07 3C 80 CLR    $3C80
A4E5: AB E3 C0    LBSR   $88A8
A4E8: AB FF 6E    LBSR   $A459
A4EB: 46 16 80    LDU    #$1680
A4EE: 0A 54 03    LEAU   #$03,U
A4F1: 5B 07 16 08 STU    $1608
A4F5: 47 07 16 6C LDU    $166C
A4F9: 5B 07 16 0C STU    $160C
A4FD: AB 07 1C    LBSR   $AC1C
A500: 47 07 16 08 LDU    $1608
A504: 5B 07 16 0E STU    $160E
A508: 47 07 16 0C LDU    $160C
A50C: 5B 07 16 10 STU    $1610
A510: 46 28 8C    LDU    #$288C
A513: 5B 07 16 00 STU    $1600
A517: 46 48 8C    LDU    #$488C
A51A: 5B 07 16 02 STU    $1602
A51E: 47 07 16 68 LDU    $1668
A522: 5B 07 16 0A STU    $160A
A526: AB FF 1E    LBSR   $A447
A529: AB 02 3E    LBSR   $A76A
A52C: 47 07 16 0A LDU    $160A
A530: 5B 07 16 12 STU    $1612
A534: 47 07 16 00 LDU    $1600
A538: 5B 07 16 16 STU    $1616
A53C: 47 07 16 02 LDU    $1602
A540: 5B 07 16 18 STU    $1618
A544: 82 07 16 1E CLR    $161E
A548: 82 07 16 20 CLR    $1620
A54C: 82 07 16 56 CLR    $1656
A550: 82 07 18 AE CLR    $18AE
A554: 12 C4 D4    LDA    <$D4
A557: 34 03       CMPA   #$03
A559: 63 05       BNE    $A560
A55B: AB 07 37    LBSR   $AC95
A55E: 60 40       BRA    $A5A0
A560: 34 06       CMPA   #$06
A562: 73 3C       BEQ    $A5A0
A564: 34 09       CMPA   #$09
A566: 73 38       BEQ    $A5A0
A568: 34 0A       CMPA   #$0A
A56A: 73 34       BEQ    $A5A0
A56C: 46 30 8C    LDU    #$308C
A56F: 5B 07 16 00 STU    $1600
A573: 46 50 8C    LDU    #$508C
A576: 5B 07 16 02 STU    $1602
A57A: 47 07 16 6A LDU    $166A
A57E: 5B 07 16 0A STU    $160A
A582: AB FE CB    LBSR   $A450
A585: AB 01 E2    LBSR   $A76A
A588: 47 07 16 0A LDU    $160A
A58C: 5B 07 16 14 STU    $1614
A590: 47 07 16 00 LDU    $1600
A594: 5B 07 16 1A STU    $161A
A598: 47 07 16 02 LDU    $1602
A59C: 5B 07 16 1C STU    $161C
A5A0: 80          CLRA
A5A1: 81          CLRB
A5A2: 3A 07 05 2F STA    $052F
A5A6: 3A 07 16 1F STA    $161F
A5AA: 3A 07 16 21 STA    $1621
A5AE: 3A 07 06 3E STA    $063E
A5B2: 3A 07 16 3A STA    $163A
A5B6: 3A 07 16 5A STA    $165A
A5BA: 3A 07 16 5B STA    $165B
A5BE: 3A 07 18 B0 STA    $18B0
A5C2: 58 07 16 40 STD    $1640
A5C6: 58 07 16 42 STD    $1642
A5CA: 8A          INCB
A5CB: 3B 07 16 4B STB    $164B
A5CF: 58 07 05 27 STD    $0527
A5D3: 10 01       LDA    #$01
A5D5: 3A 07 16 37 STA    $1637
A5D9: 3A 07 16 36 STA    $1636
A5DD: 3A 07 16 4D STA    $164D
A5E1: 12 C4 D4    LDA    <$D4
A5E4: 34 0A       CMPA   #$0A
A5E6: 73 22       BEQ    $A60A
A5E8: AB 00 52    LBSR   $A63D
A5EB: 12 C4 D4    LDA    <$D4
A5EE: 34 02       CMPA   #$02
A5F0: 63 0B       BNE    $A5FD
A5F2: 10 64       LDA    #$64
A5F4: 3A 07 16 4E STA    $164E
A5F8: AB 00 57    LBSR   $A652
A5FB: 60 0D       BRA    $A60A
A5FD: 34 07       CMPA   #$07
A5FF: 63 09       BNE    $A60A
A601: 10 04       LDA    #$04
A603: 3A 07 16 50 STA    $1650
A607: AB 00 48    LBSR   $A652
A60A: AB 00 4E    LBSR   $A65B
A60D: AB 00 DE    LBSR   $A6EE
A610: AB 24 B4    LBSR   $CAC7
A613: 42 6B 94    LDX    #$6B94
A616: 12 C4 D4    LDA    <$D4
A619: 3A 07 05 40 STA    $0540
A61D: 8C          DECA
A61E: 9C          ASLA
A61F: 9C          ASLA
A620: 47 A0       LDU    A,X
A622: 5B 07 18 B4 STU    $18B4
A626: 14 02       ADDA   #$02
A628: 41 A0       LDD    A,X
A62A: 58 07 18 B6 STD    $18B6
A62E: 42 F4 6E    LDX    #$F46E
A631: 12 C4 D4    LDA    <$D4
A634: 12 A0       LDA    A,X
A636: 3A 07 18 B3 STA    $18B3
A63A: 68 0F F3    LBRA   $B630
A63D: 42 5C C8    LDX    #$5CC8
A640: 46 F5 A5    LDU    #$F5A5
A643: 10 08       LDA    #$08
A645: 3A C4 B4    STA    <$B4
A648: 41 51       LDD    ,U++
A64A: 58 21       STD    ,X++
A64C: 8E C4 B4    DEC    <$B4
A64F: 63 F7       BNE    $A648
A651: 8F          RTS
A652: 10 02       LDA    #$02
A654: 3A 07 3C 80 STA    $3C80
A658: 68 E2 4D    LBRA   $88A8
A65B: 42 F6 11    LDX    #$F611
A65E: 12 C4 D4    LDA    <$D4
A661: 8C          DECA
A662: 12 A0       LDA    A,X
A664: 3A 07 16 34 STA    $1634
A668: 63 0F       BNE    $A679
A66A: 10 09       LDA    #$09
A66C: 3A 07 16 39 STA    $1639
A670: 82 07 16 38 CLR    $1638
A674: AB 00 50    LBSR   $A6C7
A677: 60 08       BRA    $A681
A679: 43 07 16 64 LDX    $1664
A67D: 59 07 16 3C STX    $163C
A681: 42 F6 07    LDX    #$F607
A684: 12 C4 D4    LDA    <$D4
A687: 8C          DECA
A688: 12 A0       LDA    A,X
A68A: 3A 07 16 35 STA    $1635
A68E: 63 0F       BNE    $A69F
A690: 10 09       LDA    #$09
A692: 3A 07 16 39 STA    $1639
A696: 82 07 16 38 CLR    $1638
A69A: AB 00 0B    LBSR   $A6A8
A69D: 60 08       BRA    $A6A7
A69F: 43 07 16 66 LDX    $1666
A6A3: 59 07 16 3E STX    $163E
A6A7: 8F          RTS
A6A8: 12 07 16 38 LDA    $1638
A6AC: 34 0A       CMPA   #$0A
A6AE: 63 06       BNE    $A6B6
A6B0: 10 00       LDA    #$00
A6B2: 3A 07 16 38 STA    $1638
A6B6: 9C          ASLA
A6B7: 42 F6 2F    LDX    #$F62F
A6BA: 43 A0       LDX    A,X
A6BC: 43 26       LDX    ,X
A6BE: 59 07 16 3E STX    $163E
A6C2: 8B 07 16 38 INC    $1638
A6C6: 8F          RTS
A6C7: 12 07 16 38 LDA    $1638
A6CB: 34 0A       CMPA   #$0A
A6CD: 63 06       BNE    $A6D5
A6CF: 10 06       LDA    #$06
A6D1: 3A 07 16 38 STA    $1638
A6D5: 9C          ASLA
A6D6: 42 F6 43    LDX    #$F643
A6D9: 43 A0       LDX    A,X
A6DB: 43 26       LDX    ,X
A6DD: 59 07 16 3C STX    $163C
A6E1: 12 07 16 5B LDA    $165B
A6E5: 34 02       CMPA   #$02
A6E7: 72 04       BCS    $A6ED
A6E9: 8B 07 16 38 INC    $1638
A6ED: 8F          RTS
A6EE: 12 C4 D4    LDA    <$D4
A6F1: 8C          DECA
A6F2: 9C          ASLA
A6F3: 3A 07 16 29 STA    $1629
A6F7: 42 F6 7F    LDX    #$F67F
A6FA: 41 A0       LDD    A,X
A6FC: 58 07 16 22 STD    $1622
A700: 12 07 16 29 LDA    $1629
A704: 42 F6 6B    LDX    #$F66B
A707: 41 A0       LDD    A,X
A709: 58 07 16 24 STD    $1624
A70D: 8F          RTS
A70E: 43 07 16 16 LDX    $1616
A712: 08 24 04    LEAX   #$04,X
A715: 59 07 16 16 STX    $1616
A719: 43 07 16 18 LDX    $1618
A71D: 08 24 04    LEAX   #$04,X
A720: 59 07 16 18 STX    $1618
A724: 46 28 BF    LDU    #$28BF
A727: 51 07 16 16 CMPU   $1616
A72B: 62 0E       BCC    $A73B
A72D: 46 28 80    LDU    #$2880
A730: 5B 07 16 16 STU    $1616
A734: 46 48 80    LDU    #$4880
A737: 5B 07 16 18 STU    $1618
A73B: 8F          RTS
A73C: 43 07 16 1A LDX    $161A
A740: 08 24 04    LEAX   #$04,X
A743: 59 07 16 1A STX    $161A
A747: 43 07 16 1C LDX    $161C
A74B: 08 24 04    LEAX   #$04,X
A74E: 59 07 16 1C STX    $161C
A752: 46 30 BF    LDU    #$30BF
A755: 51 07 16 1A CMPU   $161A
A759: 62 0E       BCC    $A769
A75B: 46 30 80    LDU    #$3080
A75E: 5B 07 16 1A STU    $161A
A762: 46 50 80    LDU    #$5080
A765: 5B 07 16 1C STU    $161C
A769: 8F          RTS
A76A: 10 0A       LDA    #$0A
A76C: 3A 07 16 26 STA    $1626
A770: AB 00 28    LBSR   $A79B
A773: 43 07 16 0A LDX    $160A
A777: 08 24 07    LEAX   #$07,X
A77A: 59 07 16 0A STX    $160A
A77E: 43 07 16 00 LDX    $1600
A782: 08 24 04    LEAX   #$04,X
A785: 59 07 16 00 STX    $1600
A789: 43 07 16 02 LDX    $1602
A78D: 08 24 04    LEAX   #$04,X
A790: 59 07 16 02 STX    $1602
A794: 8E 07 16 26 DEC    $1626
A798: 63 D6       BNE    $A770
A79A: 8F          RTS
A79B: 10 07       LDA    #$07
A79D: 3A 07 16 27 STA    $1627
A7A1: 43 07 16 00 LDX    $1600
A7A5: 59 07 16 04 STX    $1604
A7A9: 43 07 16 02 LDX    $1602
A7AD: 59 07 16 06 STX    $1606
A7B1: 43 07 16 0A LDX    $160A
A7B5: 12 20       LDA    ,X+
A7B7: 59 07 16 2A STX    $162A
A7BB: 13 07 16 27 LDB    $1627
A7BF: 37 07 16 54 CMPB   $1654
A7C3: 61 0D       BHI    $A7D2
A7C5: 37 07 16 55 CMPB   $1655
A7C9: 73 29       BEQ    $A7F4
A7CB: 3A 07 16 28 STA    $1628
A7CF: AB 00 5B    LBSR   $A82D
A7D2: 43 07 16 04 LDX    $1604
A7D6: 08 25 01 00 LEAX   #$0100,X
A7DA: 59 07 16 04 STX    $1604
A7DE: 43 07 16 06 LDX    $1606
A7E2: 08 25 01 00 LEAX   #$0100,X
A7E6: 59 07 16 06 STX    $1606
A7EA: 43 07 16 2A LDX    $162A
A7EE: 8E 07 16 27 DEC    $1627
A7F2: 63 C1       BNE    $A7B5
A7F4: 8F          RTS
A7F5: 43 07 16 10 LDX    $1610
A7F9: 59 07 16 0C STX    $160C
A7FD: 43 07 16 0E LDX    $160E
A801: 59 07 16 08 STX    $1608
A805: AB 04 3A    LBSR   $AC42
A808: 43 07 16 10 LDX    $1610
A80C: 08 24 07    LEAX   #$07,X
A80F: 4D 07 16 7E CMPX   $167E
A813: 62 17       BCC    $A82C
A815: 59 07 16 10 STX    $1610
A819: 43 07 16 0E LDX    $160E
A81D: 08 24 01    LEAX   #$01,X
A820: 4C 16 90    CMPX   #$1690
A823: 72 03       BCS    $A828
A825: 42 16 80    LDX    #$1680
A828: 59 07 16 0E STX    $160E
A82C: 8F          RTS
A82D: 43 07 16 04 LDX    $1604
A831: 45 07 16 06 LDY    $1606
A835: 47 07 16 6E LDU    $166E
A839: 12 07 16 28 LDA    $1628
A83D: 11 15       LDB    #$15
A83F: B3          MUL
A840: 0A D7       LEAU   D,U
A842: 12 56       LDA    ,U
A844: 3A 07 16 30 STA    $1630
A848: 5B 07 16 2E STU    $162E
A84C: 0A 54 05    LEAU   #$05,U
A84F: 10 04       LDA    #$04
A851: 3A 07 16 31 STA    $1631
A855: 10 02       LDA    #$02
A857: 3A 07 16 32 STA    $1632
A85B: 41 07 16 2E LDD    $162E
A85F: 54 00 01    ADDD   #$0001
A862: 58 07 16 2E STD    $162E
A866: 12 0F 16 2E LDA    [$162E]
A86A: 3A 07 16 46 STA    $1646
A86E: 24 C0       ANDA   #$C0
A870: 32 07 16 30 ORA    $1630
A874: 13 07 16 46 LDB    $1646
A878: 9D          ASLB
A879: 9D          ASLB
A87A: 3B 07 16 46 STB    $1646
A87E: 25 C0       ANDB   #$C0
A880: 33 07 16 30 ORB    $1630
A884: 58 21       STD    ,X++
A886: 41 51       LDD    ,U++
A888: 58 31       STD    ,Y++
A88A: 12 07 16 46 LDA    $1646
A88E: 9C          ASLA
A88F: 9C          ASLA
A890: 8E 07 16 32 DEC    $1632
A894: 63 D4       BNE    $A86A
A896: 08 24 3C    LEAX   #$3C,X
A899: 09 34 3C    LEAY   #$3C,Y
A89C: 8E 07 16 31 DEC    $1631
A8A0: 63 B3       BNE    $A855
A8A2: 8F          RTS
A8A3: 12 07 16 39 LDA    $1639
A8A7: 34 00       CMPA   #$00
A8A9: 67 06       BGT    $A8B1
A8AB: 10 04       LDA    #$04
A8AD: 3A 07 16 39 STA    $1639
A8B1: 42 F6 25    LDX    #$F625
A8B4: 10 0A       LDA    #$0A
A8B6: 1E 07 16 39 SUBA   $1639
A8BA: 12 A0       LDA    A,X
A8BC: 8C          DECA
A8BD: 43 07 16 68 LDX    $1668
A8C1: 11 46       LDB    #$46
A8C3: B3          MUL
A8C4: 08 A7       LEAX   D,X
A8C6: 59 07 16 12 STX    $1612
A8CA: 12 07 16 5B LDA    $165B
A8CE: 34 02       CMPA   #$02
A8D0: 72 04       BCS    $A8D6
A8D2: 8E 07 16 39 DEC    $1639
A8D6: 68 FD EE    LBRA   $A6C7
A8D9: 10 01       LDA    #$01
A8DB: 3A 07 16 36 STA    $1636
A8DF: 8F          RTS
A8E0: 12 07 16 33 LDA    $1633
A8E4: 73 F3       BEQ    $A8D9
A8E6: 12 07 16 20 LDA    $1620
A8EA: 1E 07 16 33 SUBA   $1633
A8EE: 62 61       BCC    $A951
A8F0: 43 07 16 12 LDX    $1612
A8F4: 4D 07 16 3C CMPX   $163C
A8F8: 71 0A       BLS    $A904
A8FA: 12 07 16 34 LDA    $1634
A8FE: 6B 00 CE    LBNE   $A9CF
A901: AB FF 9F    LBSR   $A8A3
A904: 12 C4 D4    LDA    <$D4
A907: 34 02       CMPA   #$02
A909: 63 07       BNE    $A912
A90B: 12 07 16 5A LDA    $165A
A90F: 6B 00 1E    LBNE   $A930
A912: 43 07 16 12 LDX    $1612
A916: 59 07 16 0A STX    $160A
A91A: 43 07 16 16 LDX    $1616
A91E: 59 07 16 00 STX    $1600
A922: 43 07 16 18 LDX    $1618
A926: 59 07 16 02 STX    $1602
A92A: AB FB 1A    LBSR   $A447
A92D: AB FE 6B    LBSR   $A79B
A930: AB FD DB    LBSR   $A70E
A933: 43 07 16 12 LDX    $1612
A937: 08 24 07    LEAX   #$07,X
A93A: 59 07 16 12 STX    $1612
A93E: 12 07 16 20 LDA    $1620
A942: 14 20       ADDA   #$20
A944: 3A 07 16 20 STA    $1620
A948: 12 07 16 4F LDA    $164F
A94C: 63 03       BNE    $A951
A94E: AB FE A4    LBSR   $A7F5
A951: 13 07 16 33 LDB    $1633
A955: 80          CLRA
A956: 58 07 18 F6 STD    $18F6
A95A: 12 C4 D4    LDA    <$D4
A95D: 46 F6 55    LDU    #jump_table_f655
A960: 9C          ASLA
A961: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=0]
A963: 41 07 18 F6 LDD    $18F6
A967: 58 C4 AF    STD    <$AF
A96A: AB EF 74    LBSR   $98E1
A96D: 60 18       BRA    $A987
A96F: 41 07 18 F6 LDD    $18F6
A973: 58 C4 AF    STD    <$AF
A976: AB EF 7D    LBSR   $98F6
A979: 60 0C       BRA    $A987
A97B: 41 07 18 F6 LDD    $18F6
A97F: 55 07 05 52 ADDD   x_scroll_shadow_0552
A983: 58 07 05 52 STD    x_scroll_shadow_0552
A987: AB EF A4    LBSR   $992E
A98A: 13 C4 D4    LDB    <$D4
A98D: 12 07 16 4F LDA    $164F
A991: 63 1B       BNE    $A9AE
A993: 35 0A       CMPB   #$0A
A995: 73 17       BEQ    $A9AE
A997: 41 07 05 52 LDD    x_scroll_shadow_0552
A99B: 4A 03 C0    CMPD   #$03C0
A99E: 73 2F       BEQ    $A9CF
A9A0: 12 07 16 56 LDA    $1656
A9A4: 73 08       BEQ    $A9AE
A9A6: 1E 07 16 33 SUBA   $1633
A9AA: 3A 07 16 56 STA    $1656
A9AE: 82 07 16 36 CLR    $1636
A9B2: 12 07 16 1E LDA    $161E
A9B6: 34 78       CMPA   #$78
A9B8: 62 08       BCC    $A9C2
A9BA: 16 07 16 33 ADDA   $1633
A9BE: 3A 07 16 1E STA    $161E
A9C2: 12 07 16 20 LDA    $1620
A9C6: 1E 07 16 33 SUBA   $1633
A9CA: 3A 07 16 20 STA    $1620
A9CE: 8F          RTS
A9CF: 12 C4 D4    LDA    <$D4
A9D2: 34 0A       CMPA   #$0A
A9D4: 63 0F       BNE    $A9E5
A9D6: 82 07 16 37 CLR    $1637
A9DA: 41 07 16 68 LDD    $1668
A9DE: 58 07 16 12 STD    $1612
A9E2: 68 FF 1F    LBRA   $A904
A9E5: 12 07 16 37 LDA    $1637
A9E9: 73 0D       BEQ    $A9F8
A9EB: AB 40 13    LBSR   $EA01
A9EE: 10 80       LDA    #$80
A9F0: 3A 07 06 4F STA    $064F
A9F4: 82 07 16 37 CLR    $1637
A9F8: 40 01 70    LDD    #$0170
A9FB: 58 07 18 9E STD    $189E
A9FF: 10 01       LDA    #$01
AA01: 3A 07 16 36 STA    $1636
AA05: 8F          RTS
AA06: 12 07 16 39 LDA    $1639
AA0A: 34 00       CMPA   #$00
AA0C: 67 06       BGT    $AA14
AA0E: 10 0A       LDA    #$0A
AA10: 3A 07 16 39 STA    $1639
AA14: 42 F6 1B    LDX    #$F61B
AA17: 10 0A       LDA    #$0A
AA19: 1E 07 16 39 SUBA   $1639
AA1D: 12 A0       LDA    A,X
AA1F: 8C          DECA
AA20: 43 07 16 6A LDX    $166A
AA24: 11 46       LDB    #$46
AA26: B3          MUL
AA27: 08 A7       LEAX   D,X
AA29: 59 07 16 14 STX    $1614
AA2D: 8E 07 16 39 DEC    $1639
AA31: AB FC 74    LBSR   $A6A8
AA34: 8F          RTS
AA35: 10 01       LDA    #$01
AA37: 3A 07 16 36 STA    $1636
AA3B: 8F          RTS
AA3C: 12 07 16 33 LDA    $1633
AA40: 73 F3       BEQ    $AA35
AA42: 12 07 16 21 LDA    $1621
AA46: 1E 07 16 33 SUBA   $1633
AA4A: 62 53       BCC    $AA9F
AA4C: 43 07 16 14 LDX    $1614
AA50: 4D 07 16 3E CMPX   $163E
AA54: 71 0A       BLS    $AA60
AA56: 12 07 16 35 LDA    $1635
AA5A: 6B 00 94    LBNE   $AAF1
AA5D: AB FF A6    LBSR   $AA06
AA60: 43 07 16 14 LDX    $1614
AA64: 59 07 16 0A STX    $160A
AA68: 43 07 16 1A LDX    $161A
AA6C: 59 07 16 00 STX    $1600
AA70: 43 07 16 1C LDX    $161C
AA74: 59 07 16 02 STX    $1602
AA78: AB F9 D5    LBSR   $A450
AA7B: AB FD 1D    LBSR   $A79B
AA7E: AB FC BB    LBSR   $A73C
AA81: 43 07 16 14 LDX    $1614
AA85: 08 24 07    LEAX   #$07,X
AA88: 59 07 16 14 STX    $1614
AA8C: 12 07 16 21 LDA    $1621
AA90: 14 20       ADDA   #$20
AA92: 3A 07 16 21 STA    $1621
AA96: 12 07 16 4F LDA    $164F
AA9A: 73 03       BEQ    $AA9F
AA9C: AB FD 56    LBSR   $A7F5
AA9F: 13 07 16 33 LDB    $1633
AAA3: 80          CLRA
AAA4: 58 07 18 F6 STD    $18F6
AAA8: 55 07 05 57 ADDD   $0557
AAAC: 58 07 05 57 STD    $0557
AAB0: AB EE 9B    LBSR   $994E
AAB3: 12 07 16 4F LDA    $164F
AAB7: 73 17       BEQ    $AAD0
AAB9: 41 07 05 57 LDD    $0557
AABD: 4A 03 C0    CMPD   #$03C0
AAC0: 73 2F       BEQ    $AAF1
AAC2: 12 07 16 56 LDA    $1656
AAC6: 73 08       BEQ    $AAD0
AAC8: 1E 07 16 33 SUBA   $1633
AACC: 3A 07 16 56 STA    $1656
AAD0: 82 07 16 36 CLR    $1636
AAD4: 12 07 16 1F LDA    $161F
AAD8: 34 78       CMPA   #$78
AADA: 62 08       BCC    $AAE4
AADC: 16 07 16 33 ADDA   $1633
AAE0: 3A 07 16 1F STA    $161F
AAE4: 12 07 16 21 LDA    $1621
AAE8: 1E 07 16 33 SUBA   $1633
AAEC: 3A 07 16 21 STA    $1621
AAF0: 8F          RTS
AAF1: 12 07 16 37 LDA    $1637
AAF5: 73 0D       BEQ    $AB04
AAF7: AB 3F 07    LBSR   $EA01
AAFA: 10 80       LDA    #$80
AAFC: 3A 07 06 4F STA    $064F
AB00: 82 07 16 37 CLR    $1637
AB04: 40 01 70    LDD    #$0170
AB07: 58 07 18 9E STD    $189E
AB0B: 10 01       LDA    #$01
AB0D: 3A 07 16 36 STA    $1636
AB11: 8F          RTS
AB12: 12 07 16 4F LDA    $164F
AB16: 63 11       BNE    $AB29
AB18: 12 07 16 1E LDA    $161E
AB1C: 36 07 16 33 CMPA   $1633
AB20: 62 07       BCC    $AB29
AB22: 10 01       LDA    #$01
AB24: 3A 07 16 36 STA    $1636
AB28: 8F          RTS
AB29: 13 07 16 33 LDB    $1633
AB2D: 73 F3       BEQ    $AB22
AB2F: 80          CLRA
AB30: 58 07 16 44 STD    $1644
AB34: 58 07 18 F6 STD    $18F6
AB38: 12 C4 D4    LDA    <$D4
AB3B: 34 07       CMPA   #$07
AB3D: 63 11       BNE    $AB50
AB3F: 41 07 18 F6 LDD    $18F6
AB43: 83          COMA
AB44: 84          COMB
AB45: 54 00 01    ADDD   #$0001
AB48: 58 C4 AF    STD    <$AF
AB4B: AB ED 93    LBSR   $98E1
AB4E: 60 0C       BRA    $AB5C
AB50: 41 07 05 52 LDD    x_scroll_shadow_0552
AB54: 57 07 16 44 SUBD   $1644
AB58: 58 07 05 52 STD    x_scroll_shadow_0552
AB5C: AB EE 0F    LBSR   $996E
AB5F: 12 07 16 4F LDA    $164F
AB63: 63 0C       BNE    $AB71
AB65: 12 07 16 56 LDA    $1656
AB69: 16 07 16 33 ADDA   $1633
AB6D: 3A 07 16 56 STA    $1656
AB71: 82 07 16 36 CLR    $1636
AB75: 12 07 16 1E LDA    $161E
AB79: 1E 07 16 33 SUBA   $1633
AB7D: 3A 07 16 1E STA    $161E
AB81: 12 07 16 20 LDA    $1620
AB85: 16 07 16 33 ADDA   $1633
AB89: 3A 07 16 20 STA    $1620
AB8D: 8F          RTS
AB8E: 12 07 16 4F LDA    $164F
AB92: 73 11       BEQ    $ABA5
AB94: 12 07 16 1F LDA    $161F
AB98: 36 07 16 33 CMPA   $1633
AB9C: 62 07       BCC    $ABA5
AB9E: 10 01       LDA    #$01
ABA0: 3A 07 16 36 STA    $1636
ABA4: 8F          RTS
ABA5: 13 07 16 33 LDB    $1633
ABA9: 73 F3       BEQ    $AB9E
ABAB: 80          CLRA
ABAC: 58 07 16 44 STD    $1644
ABB0: 58 07 18 F6 STD    $18F6
ABB4: 41 07 05 57 LDD    $0557
ABB8: 57 07 16 44 SUBD   $1644
ABBC: 58 07 05 57 STD    $0557
ABC0: AB ED CB    LBSR   $998E
ABC3: 12 07 16 4F LDA    $164F
ABC7: 73 0C       BEQ    $ABD5
ABC9: 12 07 16 56 LDA    $1656
ABCD: 16 07 16 33 ADDA   $1633
ABD1: 3A 07 16 56 STA    $1656
ABD5: 82 07 16 36 CLR    $1636
ABD9: 12 07 16 1F LDA    $161F
ABDD: 1E 07 16 33 SUBA   $1633
ABE1: 3A 07 16 1F STA    $161F
ABE5: 12 07 16 21 LDA    $1621
ABE9: 16 07 16 33 ADDA   $1633
ABED: 3A 07 16 21 STA    $1621
ABF1: 8F          RTS
ABF2: 12 07 16 37 LDA    $1637
ABF6: 63 10       BNE    $AC08
ABF8: 12 07 06 4F LDA    $064F
ABFC: 73 0A       BEQ    $AC08
ABFE: 8C          DECA
ABFF: 3A 07 06 4F STA    $064F
AC03: 63 03       BNE    $AC08
AC05: AB 3F 1B    LBSR   $EB23
AC08: 82 07 16 3A CLR    $163A
AC0C: 12 C4 D4    LDA    <$D4
AC0F: 9C          ASLA
AC10: 46 F4 7E    LDU    #jump_table_f47e
AC13: A9 D8       JSR    [A,U]	; [indirect_jump] [nb_entries=27]
AC15: 10 01       LDA    #$01
AC17: 3A 07 16 3A STA    $163A
AC1B: 8F          RTS
AC1C: 10 0A       LDA    #$0A
AC1E: 3A 07 16 31 STA    $1631
AC22: AB 00 1D    LBSR   $AC42
AC25: 43 07 16 08 LDX    $1608
AC29: 08 24 01    LEAX   #$01,X
AC2C: 59 07 16 08 STX    $1608
AC30: 43 07 16 0C LDX    $160C
AC34: 08 24 07    LEAX   #$07,X
AC37: 59 07 16 0C STX    $160C
AC3B: 8E 07 16 31 DEC    $1631
AC3F: 63 E1       BNE    $AC22
AC41: 8F          RTS
AC42: 10 07       LDA    #$07
AC44: 3A 07 16 32 STA    $1632
AC48: 43 07 16 08 LDX    $1608
AC4C: 59 07 16 48 STX    $1648
AC50: 43 07 16 0C LDX    $160C
AC54: 12 20       LDA    ,X+
AC56: 59 07 16 2A STX    $162A
AC5A: 3A 07 16 47 STA    $1647
AC5E: AB 00 16    LBSR   $AC77
AC61: 43 07 16 48 LDX    $1648
AC65: 08 24 40    LEAX   #$40,X
AC68: 59 07 16 48 STX    $1648
AC6C: 43 07 16 2A LDX    $162A
AC70: 8E 07 16 32 DEC    $1632
AC74: 63 DE       BNE    $AC54
AC76: 8F          RTS
AC77: 47 07 16 48 LDU    $1648
AC7B: 43 07 16 70 LDX    $1670
AC7F: 12 07 16 47 LDA    $1647
AC83: 11 04       LDB    #$04
AC85: B3          MUL
AC86: 08 A7       LEAX   D,X
AC88: 11 04       LDB    #$04
AC8A: 12 20       LDA    ,X+
AC8C: 3A 56       STA    ,U
AC8E: 0A 54 10    LEAU   #$10,U
AC91: 8D          DECB
AC92: 63 F6       BNE    $AC8A
AC94: 8F          RTS
AC95: 46 33 D1    LDU    #$33D1
AC98: 42 53 D1    LDX    #$53D1
AC9B: 10 08       LDA    #$08
AC9D: 3A C4 AA    STA    <$AA
ACA0: 40 00 0C    LDD    #$000C
ACA3: 3A 26       STA    ,X
ACA5: 3B 56       STB    ,U
ACA7: 08 24 40    LEAX   #$40,X
ACAA: 0A 54 40    LEAU   #$40,U
ACAD: 89          INCA
ACAE: 8E C4 AA    DEC    <$AA
ACB1: 63 F0       BNE    $ACA3
ACB3: 46 34 CC    LDU    #$34CC
ACB6: 42 54 CC    LDX    #$54CC
ACB9: 10 02       LDA    #$02
ACBB: 3A C4 AA    STA    <$AA
ACBE: 10 05       LDA    #$05
ACC0: 3A C4 AB    STA    <$AB
ACC3: 10 08       LDA    #$08
ACC5: 3A 20       STA    ,X+
ACC7: 3B 50       STB    ,U+
ACC9: 89          INCA
ACCA: 8E C4 AB    DEC    <$AB
ACCD: 63 F6       BNE    $ACC5
ACCF: 08 24 3B    LEAX   #$3B,X
ACD2: 0A 54 3B    LEAU   #$3B,U
ACD5: 44 05 00    LDY    #$0500
ACD8: 5A C4 AB    STY    <$AB
ACDB: 8E C4 AA    DEC    <$AA
ACDE: 63 E5       BNE    $ACC5
ACE0: 46 35 CF    LDU    #$35CF
ACE3: 42 55 CF    LDX    #$55CF
ACE6: 10 07       LDA    #$07
ACE8: 3A C4 AA    STA    <$AA
ACEB: 10 05       LDA    #$05
ACED: 3A C4 AB    STA    <$AB
ACF0: 10 12       LDA    #$12
ACF2: 3A 20       STA    ,X+
ACF4: 3B 50       STB    ,U+
ACF6: 89          INCA
ACF7: 8E C4 AB    DEC    <$AB
ACFA: 63 F6       BNE    $ACF2
ACFC: 08 24 3B    LEAX   #$3B,X
ACFF: 0A 54 3B    LEAU   #$3B,U
AD02: 44 05 00    LDY    #$0500
AD05: 5A C4 AB    STY    <$AB
AD08: 8E C4 AA    DEC    <$AA
AD0B: 63 E5       BNE    $ACF2
AD0D: 8F          RTS
AD0E: 47 C4 AD    LDU    <$AD
AD11: 5B 07 16 04 STU    $1604
AD15: 47 C4 AF    LDU    <$AF
AD18: 5B 07 16 06 STU    $1606
AD1C: 12 C4 AA    LDA    <$AA
AD1F: 0C 02       PUSHS  A
AD21: 12 C4 AC    LDA    <$AC
AD24: 3A 07 16 28 STA    $1628
AD28: 8B C4 AC    INC    <$AC
AD2B: AB FA FF    LBSR   $A82D
AD2E: 47 07 16 04 LDU    $1604
AD32: 0A 55 01 00 LEAU   #$0100,U
AD36: 5B 07 16 04 STU    $1604
AD3A: 47 07 16 06 LDU    $1606
AD3E: 0A 55 01 00 LEAU   #$0100,U
AD42: 5B 07 16 06 STU    $1606
AD46: 8E C4 AA    DEC    <$AA
AD49: 63 D6       BNE    $AD21
AD4B: 47 C4 AD    LDU    <$AD
AD4E: 0A 54 04    LEAU   #$04,U
AD51: 5B C4 AD    STU    <$AD
AD54: 47 C4 AF    LDU    <$AF
AD57: 0A 54 04    LEAU   #$04,U
AD5A: 5B C4 AF    STU    <$AF
AD5D: 0E 02       PULLS  A
AD5F: 3A C4 AA    STA    <$AA
AD62: 8E C4 AB    DEC    <$AB
AD65: 63 A7       BNE    $AD0E
AD67: 8F          RTS
AD68: 42 63 82    LDX    #$6382
AD6B: 12 C4 C0    LDA    <$C0
AD6E: 63 0D       BNE    $AD7D
AD70: 59 C4 CF    STX    <$CF
AD73: 10 01       LDA    #$01
AD75: 3A C4 C0    STA    <$C0
AD78: 80          CLRA
AD79: 81          CLRB
AD7A: 58 C4 CD    STD    <$CD
AD7D: 8F          RTS
AD7E: 10 A4       LDA    #$A4
AD80: 3A C4 BA    STA    <current_bank_ba
AD83: 39 C4 BA    SETLN  <current_bank_ba
AD86: AA 15       BSR    $AD9D
AD88: 10 80       LDA    #$80
AD8A: 3A C4 BA    STA    <current_bank_ba
AD8D: 39 C4 BA    SETLN  <current_bank_ba
AD90: 12 C4 C0    LDA    <$C0
AD93: 7B D7 5F    LBEQ   $84F5
AD96: AB D9 BE    LBSR   $8757
AD99: 82 C4 DD    CLR    <$DD
AD9C: 9F          RTI
AD9D: 45 C4 CF    LDY    <$CF
ADA0: 41 C4 CD    LDD    <$CD
ADA3: 9D          ASLB
ADA4: A0          ROLA
ADA5: 9D          ASLB
ADA6: A0          ROLA
ADA7: 09 B7       LEAY   D,Y
ADA9: 43 31       LDX    ,Y++
ADAB: 4C 38 40    CMPX   #$3840
ADAE: 73 50       BEQ    $AE00
ADB0: 47 31       LDU    ,Y++
ADB2: 41 21       LDD    ,X++
ADB4: 58 51       STD    ,U++
ADB6: 41 21       LDD    ,X++
ADB8: 58 51       STD    ,U++
ADBA: 41 21       LDD    ,X++
ADBC: 58 51       STD    ,U++
ADBE: 41 21       LDD    ,X++
ADC0: 58 51       STD    ,U++
ADC2: 41 21       LDD    ,X++
ADC4: 58 51       STD    ,U++
ADC6: 41 21       LDD    ,X++
ADC8: 58 51       STD    ,U++
ADCA: 41 21       LDD    ,X++
ADCC: 58 51       STD    ,U++
ADCE: 41 21       LDD    ,X++
ADD0: 58 51       STD    ,U++
ADD2: 41 21       LDD    ,X++
ADD4: 58 51       STD    ,U++
ADD6: 41 21       LDD    ,X++
ADD8: 58 51       STD    ,U++
ADDA: 41 21       LDD    ,X++
ADDC: 58 51       STD    ,U++
ADDE: 41 21       LDD    ,X++
ADE0: 58 51       STD    ,U++
ADE2: 41 21       LDD    ,X++
ADE4: 58 51       STD    ,U++
ADE6: 41 21       LDD    ,X++
ADE8: 58 51       STD    ,U++
ADEA: 41 21       LDD    ,X++
ADEC: 58 51       STD    ,U++
ADEE: 41 21       LDD    ,X++
ADF0: 58 51       STD    ,U++
ADF2: 41 C4 CD    LDD    <$CD
ADF5: 54 00 01    ADDD   #$0001
ADF8: 58 C4 CD    STD    <$CD
ADFB: 29 07       BITB   #$07
ADFD: 63 9E       BNE    $AD9D
ADFF: 8F          RTS
AE00: 80          CLRA
AE01: 81          CLRB
AE02: 58 C4 CD    STD    <$CD
AE05: 3A C4 C0    STA    <$C0
AE08: 8F          RTS
AE09: 42 5C 18    LDX    #$5C18
AE0C: 81          CLRB
AE0D: 3B C4 AA    STB    <$AA
AE10: 11 80       LDB    #$80
AE12: 12 C4 3C    LDA    <$3C
AE15: 73 32       BEQ    $AE49
AE17: 12 C4 11    LDA    <$11
AE1A: 24 03       ANDA   #$03
AE1C: 73 0E       BEQ    $AE2C
AE1E: 3B 24 03    STB    #$03,X
AE21: 3B 24 0B    STB    #$0B,X
AE24: 3B 24 13    STB    #$13,X
AE27: 3B 24 1B    STB    #$1B,X
AE2A: 60 0E       BRA    $AE3A
AE2C: 10 84       LDA    #$84
AE2E: 3A 24 03    STA    #$03,X
AE31: 3A 24 0B    STA    #$0B,X
AE34: 3A 24 13    STA    #$13,X
AE37: 3A 24 1B    STA    #$1B,X
AE3A: 11 83       LDB    #$83
AE3C: 08 24 20    LEAX   #$20,X
AE3F: 8B C4 AA    INC    <$AA
AE42: 12 C4 AA    LDA    <$AA
AE45: 34 02       CMPA   #$02
AE47: 63 C9       BNE    $AE12
AE49: 8F          RTS
AE4A: 12 C4 3B    LDA    <$3B
AE4D: 73 1B       BEQ    $AE6A
AE4F: 12 C4 06    LDA    <$06
AE52: 34 04       CMPA   #$04
AE54: 63 14       BNE    $AE6A
AE56: 10 A4       LDA    #$A4
AE58: 3A C4 BA    STA    <current_bank_ba
AE5B: 39 C4 BA    SETLN  <current_bank_ba
AE5E: 12 C4 D4    LDA    <$D4
AE61: 73 07       BEQ    $AE6A
AE63: 8C          DECA
AE64: 9C          ASLA
AE65: 42 F6 93    LDX    #jump_table_f693
AE68: A8 A8       JMP    [A,X]	; [indirect_jump] [nb_entries=9]
AE6A: 8F          RTS
AE6B: 42 78 D4    LDX    #$78D4
AE6E: 46 03 FC    LDU    #$03FC
AE71: 10 02       LDA    #$02
AE73: 3A C4 AA    STA    <$AA
AE76: 10 03       LDA    #$03
AE78: 3A C4 AB    STA    <$AB
AE7B: 12 C4 BE    LDA    <$BE
AE7E: AB 00 D2    LBSR   $AF53
AE81: 34 02       CMPA   #$02
AE83: 63 01       BNE    $AE86
AE85: 80          CLRA
AE86: 3A C4 BE    STA    <$BE
AE89: 8F          RTS
AE8A: 42 78 B8    LDX    #$78B8
AE8D: 46 01 62    LDU    #$0162
AE90: 10 09       LDA    #$09
AE92: 3A C4 AA    STA    <$AA
AE95: 10 03       LDA    #$03
AE97: 3A C4 AB    STA    <$AB
AE9A: 12 07 05 4B LDA    $054B
AE9E: AB 00 B2    LBSR   $AF53
AEA1: 34 05       CMPA   #$05
AEA3: 63 01       BNE    $AEA6
AEA5: 80          CLRA
AEA6: 3A 07 05 4B STA    $054B
AEAA: 42 78 C2    LDX    #$78C2
AEAD: 46 01 24    LDU    #$0124
AEB0: 10 04       LDA    #$04
AEB2: 3A C4 AA    STA    <$AA
AEB5: 10 07       LDA    #$07
AEB7: 3A C4 AB    STA    <$AB
AEBA: 12 07 05 4C LDA    $054C
AEBE: AB 00 92    LBSR   $AF53
AEC1: 34 02       CMPA   #$02
AEC3: 63 01       BNE    $AEC6
AEC5: 80          CLRA
AEC6: 3A 07 05 4C STA    $054C
AECA: 8F          RTS
AECB: 42 78 C6    LDX    #$78C6
AECE: 46 00 BA    LDU    #$00BA
AED1: 10 03       LDA    #$03
AED3: 3A C4 AA    STA    <$AA
AED6: 10 03       LDA    #$03
AED8: 3A C4 AB    STA    <$AB
AEDB: 12 07 05 43 LDA    $0543
AEDF: AB 00 71    LBSR   $AF53
AEE2: 34 03       CMPA   #$03
AEE4: 63 01       BNE    $AEE7
AEE6: 80          CLRA
AEE7: 3A 07 05 43 STA    $0543
AEEB: 42 78 CC    LDX    #$78CC
AEEE: 46 00 9C    LDU    #$009C
AEF1: 10 02       LDA    #$02
AEF3: 3A C4 AA    STA    <$AA
AEF6: 10 0F       LDA    #$0F
AEF8: 3A C4 AB    STA    <$AB
AEFB: 12 07 05 44 LDA    $0544
AEFF: AB 00 51    LBSR   $AF53
AF02: 34 02       CMPA   #$02
AF04: 63 01       BNE    $AF07
AF06: 80          CLRA
AF07: 3A 07 05 44 STA    $0544
AF0B: 8F          RTS
AF0C: 42 78 D0    LDX    #$78D0
AF0F: 46 00 D8    LDU    #$00D8
AF12: 10 04       LDA    #$04
AF14: 3A C4 AA    STA    <$AA
AF17: 10 07       LDA    #$07
AF19: 3A C4 AB    STA    <$AB
AF1C: 12 C4 BE    LDA    <$BE
AF1F: AB 00 31    LBSR   $AF53
AF22: 34 02       CMPA   #$02
AF24: 63 01       BNE    $AF27
AF26: 80          CLRA
AF27: 3A C4 BE    STA    <$BE
AF2A: 8F          RTS
AF2B: 11 A4       LDB    #$A4
AF2D: 3B C4 BA    STB    <current_bank_ba
AF30: 39 C4 BA    SETLN  <current_bank_ba
AF33: 42 78 D8    LDX    #$78D8
AF36: 46 02 88    LDU    #$0288
AF39: 10 03       LDA    #$03
AF3B: 3A C4 AA    STA    <$AA
AF3E: 10 01       LDA    #$01
AF40: 3A C4 AB    STA    <$AB
AF43: 12 C4 BF    LDA    <$BF
AF46: AB 00 0A    LBSR   $AF53
AF49: 34 20       CMPA   #$20
AF4B: 63 02       BNE    $AF4F
AF4D: 10 1F       LDA    #$1F
AF4F: 3A C4 BF    STA    <$BF
AF52: 8F          RTS
AF53: 13 C4 11    LDB    <$11
AF56: 2B C4 AB    BITB   <$AB
AF59: 63 0E       BNE    $AF69
AF5B: 9C          ASLA
AF5C: 43 A0       LDX    A,X
AF5E: 45 21       LDY    ,X++
AF60: 5A 51       STY    ,U++
AF62: 8E C4 AA    DEC    <$AA
AF65: 63 F7       BNE    $AF5E
AF67: 93          LSRA
AF68: 89          INCA
AF69: 8F          RTS
AF6A: 41 C4 D9    LDD    <$D9
AF6D: 25 1F       ANDB   #$1F
AF6F: 3B 07 05 49 STB    $0549
AF73: 24 7C       ANDA   #$7C
AF75: 93          LSRA
AF76: 93          LSRA
AF77: 3A 07 05 45 STA    $0545
AF7B: 41 C4 D9    LDD    <$D9
AF7E: 24 03       ANDA   #$03
AF80: 9C          ASLA
AF81: 9C          ASLA
AF82: 9C          ASLA
AF83: 25 E0       ANDB   #$E0
AF85: 94          LSRB
AF86: 94          LSRB
AF87: 94          LSRB
AF88: 94          LSRB
AF89: 94          LSRB
AF8A: 3B 07 05 47 STB    $0547
AF8E: 32 07 05 47 ORA    $0547
AF92: 3A 07 05 47 STA    $0547
AF96: 8F          RTS
AF97: 11 A0       LDB    #$A0
AF99: 3B C4 BA    STB    <current_bank_ba
AF9C: 39 C4 BA    SETLN  <current_bank_ba
AF9F: 12 07 05 4D LDA    $054D
AFA3: 73 63       BEQ    $B008
AFA5: 8C          DECA
AFA6: 3A 07 05 4D STA    $054D
AFAA: 10 10       LDA    #$10
AFAC: 3A 07 05 42 STA    $0542
AFB0: 42 F6 A5    LDX    #$F6A5
AFB3: 12 07 05 3E LDA    $053E
AFB7: 9C          ASLA
AFB8: 43 A0       LDX    A,X
AFBA: 41 26       LDD    ,X
AFBC: 58 C4 D9    STD    <$D9
AFBF: AA A9       BSR    $AF6A
AFC1: 12 07 05 49 LDA    $0549
AFC5: 73 01       BEQ    $AFC8
AFC7: 8C          DECA
AFC8: 3A 07 05 49 STA    $0549
AFCC: 12 07 05 45 LDA    $0545
AFD0: 73 01       BEQ    $AFD3
AFD2: 8C          DECA
AFD3: 3A 07 05 45 STA    $0545
AFD7: 12 07 05 47 LDA    $0547
AFDB: 73 01       BEQ    $AFDE
AFDD: 8C          DECA
AFDE: 3A 07 05 47 STA    $0547
AFE2: 12 07 05 49 LDA    $0549
AFE6: 13 07 05 47 LDB    $0547
AFEA: 0C 06       PUSHS  D
AFEC: 0E 40       PULLS  U
AFEE: 12 07 05 45 LDA    $0545
AFF2: AA 19       BSR    $B00D
AFF4: 58 21       STD    ,X++
AFF6: 8E 07 05 42 DEC    $0542
AFFA: 63 BE       BNE    $AFBA
AFFC: 12 07 05 3E LDA    $053E
B000: 89          INCA
B001: 36 07 05 31 CMPA   $0531
B005: 63 01       BNE    $B008
B007: 80          CLRA
B008: 3A 07 05 3E STA    $053E
B00C: 8F          RTS
B00D: 5B C4 AA    STU    <$AA
B010: 3A C4 AD    STA    <$AD
B013: 13 C4 AB    LDB    <$AB
B016: 25 07       ANDB   #$07
B018: 9D          ASLB
B019: 9D          ASLB
B01A: 9D          ASLB
B01B: 9D          ASLB
B01C: 9D          ASLB
B01D: 33 C4 AA    ORB    <$AA
B020: 3B C4 AA    STB    <$AA
B023: 12 C4 AB    LDA    <$AB
B026: 24 18       ANDA   #$18
B028: 93          LSRA
B029: 93          LSRA
B02A: 93          LSRA
B02B: 3A C4 AB    STA    <$AB
B02E: 12 C4 AD    LDA    <$AD
B031: 9C          ASLA
B032: 9C          ASLA
B033: 32 C4 AB    ORA    <$AB
B036: 3A C4 AB    STA    <$AB
B039: 8F          RTS
B03A: 0C 02       PUSHS  A
B03C: 10 83       LDA    #$83
B03E: 3A C4 BA    STA    <current_bank_ba
B041: 39 C4 BA    SETLN  <current_bank_ba
B044: 0E 82       PULLS  A,PC
B046: AB 05 D0    LBSR   $B619
B049: AB 05 2A    LBSR   $B576
B04C: 68 07 02    LBRA   $B751
B04F: AB FF E8    LBSR   $B03A
B052: 8B 07 18 F9 INC    $18F9
B056: 10 03       LDA    #$03
B058: 3A 07 16 4A STA    $164A
B05C: 12 C4 1B    LDA    <$1B
B05F: 28 F0       BITA   #$F0
B061: 73 0C       BEQ    $B06F
B063: 11 01       LDB    #$01
B065: 3B C4 3F    STB    <$3F
B068: 34 F0       CMPA   #$F0
B06A: 63 03       BNE    $B06F
B06C: AB B0 01    LBSR   $6070
B06F: 12 C4 3B    LDA    <$3B
B072: 3A 07 16 27 STA    $1627
B076: 73 0D       BEQ    $B085
B078: 12 07 18 AB LDA    $18AB
B07C: 16 07 06 3E ADDA   $063E
B080: 63 03       BNE    $B085
B082: AB B0 75    LBSR   $60FA
B085: 82 07 16 30 CLR    $1630
B089: 42 09 00    LDX    #$0900
B08C: 59 07 16 2E STX    $162E
B090: 10 02       LDA    #$02
B092: 3A 07 16 33 STA    $1633
B096: 12 07 16 30 LDA    $1630
B09A: 44 7E 06    LDY    #$7E06
B09D: 9C          ASLA
B09E: 45 B0       LDY    A,Y
B0A0: 5A 07 06 2E STY    $062E
B0A4: 8B 07 16 30 INC    $1630
B0A8: 95 07 16 27 LSR    $1627
B0AC: 62 12       BCC    $B0C0
B0AE: 12 07 18 AB LDA    $18AB
B0B2: 73 06       BEQ    $B0BA
B0B4: AB 00 CA    LBSR   $B181
B0B7: 68 00 B4    LBRA   $B16E
B0BA: AB FF 89    LBSR   $B046
B0BD: 68 00 AE    LBRA   $B16E
B0C0: 43 07 16 2E LDX    $162E
B0C4: 45 07 06 2E LDY    $062E
B0C8: 12 34 08    LDA    #$08,Y
B0CB: 73 09       BEQ    $B0D6
B0CD: AB 05 49    LBSR   $B619
B0D0: AB 02 B9    LBSR   $B38C
B0D3: 68 00 98    LBRA   $B16E
B0D6: 12 07 18 AB LDA    $18AB
B0DA: 73 08       BEQ    $B0E4
B0DC: 16 C4 D4    ADDA   <$D4
B0DF: 34 09       CMPA   #$09
B0E1: 6B 00 8A    LBNE   $B16E
B0E4: 12 C4 1C    LDA    <$1C
B0E7: 63 14       BNE    $B0FD
B0E9: 12 07 05 3D LDA    $053D
B0ED: 32 07 05 3C ORA    $053C
B0F1: 63 7B       BNE    $B16E
B0F3: 12 C4 1D    LDA    <$1D
B0F6: 63 05       BNE    $B0FD
B0F8: 12 C4 00    LDA    <$00
B0FB: 73 71       BEQ    $B16E
B0FD: AB 05 19    LBSR   $B619
B100: 12 07 16 49 LDA    $1649
B104: 24 80       ANDA   #$80
B106: 73 66       BEQ    $B16E
B108: 13 C4 1B    LDB    <$1B
B10B: 29 F0       BITB   #$F0
B10D: 73 08       BEQ    $B117
B10F: 25 0F       ANDB   #$0F
B111: 3B C4 1B    STB    <$1B
B114: AB DE 0D    LBSR   $8F24
B117: 13 C4 3B    LDB    <$3B
B11A: 42 7B 84    LDX    #$7B84
B11D: 12 07 16 30 LDA    $1630
B121: 8C          DECA
B122: 33 A0       ORB    A,X
B124: 3B C4 3B    STB    <$3B
B127: 8B C4 C5    INC    <$C5
B12A: 43 07 16 2E LDX    $162E
B12E: 12 07 16 30 LDA    $1630
B132: 44 05 2A    LDY    #$052A
B135: 13 07 06 02 LDB    $0602
B139: 3B B0       STB    A,Y
B13B: 40 00 01    LDD    #$0001
B13E: 58 07 05 27 STD    $0527
B142: 12 C4 1C    LDA    <$1C
B145: 63 0D       BNE    $B154
B147: 8E C4 00    DEC    <$00
B14A: 82 C4 3F    CLR    <$3F
B14D: 82 07 05 2A CLR    $052A
B151: AB B0 33    LBSR   $6187
B154: 12 07 16 30 LDA    $1630
B158: 8C          DECA
B159: 3F 90       TFR    A,B
B15B: 9D          ASLB
B15C: 44 05 5A    LDY    #$055A
B15F: 46 00 00    LDU    #$0000
B162: 5B B1       STU    B,Y
B164: 81          CLRB
B165: AB 38 10    LBSR   $E978
B168: AB AF 8F    LBSR   $60FA
B16B: AB 05 20    LBSR   $B68E
B16E: 43 07 16 2E LDX    $162E
B172: 08 24 40    LEAX   #$40,X
B175: 59 07 16 2E STX    $162E
B179: 8E 07 16 33 DEC    $1633
B17D: 6B FF 16    LBNE   $B096
B180: 8F          RTS
B181: 12 C4 D4    LDA    <$D4
B184: 46 F6 E7    LDU    #jump_table_f6e7
B187: 9C          ASLA
B188: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=38]
B18A: 43 07 16 2E LDX    $162E
B18E: 12 24 17    LDA    #$17,X
B191: 9C          ASLA
B192: 46 F6 C7    LDU    #jump_table_f6c7
B195: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=54]
B197: 47 24 19    LDU    #$19,X
B19A: 73 09       BEQ    $B1A5
B19C: AB 23 1F    LBSR   $D4BE
B19F: 40 00 00    LDD    #$0000
B1A2: 58 24 19    STD    #$19,X
B1A5: 8B 24 17    INC    #$17,X
B1A8: 82 24 01    CLR    #$01,X
B1AB: 68 0C B3    LBRA   $BE61
B1AE: 43 07 16 2E LDX    $162E
B1B2: 46 7B 58    LDU    #$7B58
B1B5: AB 00 03    LBSR   $B1BB
B1B8: 68 00 54    LBRA   $B20F
B1BB: 12 07 16 30 LDA    $1630
B1BF: 9C          ASLA
B1C0: 9C          ASLA
B1C1: 0C 02       PUSHS  A
B1C3: 41 D0       LDD    A,U
B1C5: 58 C4 AB    STD    <$AB
B1C8: 0E 02       PULLS  A
B1CA: 89          INCA
B1CB: 89          INCA
B1CC: 41 D0       LDD    A,U
B1CE: 3B C4 AD    STB    <$AD
B1D1: 82 C4 AA    CLR    <$AA
B1D4: 12 24 0E    LDA    #$0E,X
B1D7: 36 C4 AD    CMPA   <$AD
B1DA: 73 11       BEQ    $B1ED
B1DC: 72 07       BCS    $B1E5
B1DE: 13 C4 AA    LDB    <$AA
B1E1: 31 08       ORB    #$08
B1E3: 60 05       BRA    $B1EA
B1E5: 13 C4 AA    LDB    <$AA
B1E8: 31 04       ORB    #$04
B1EA: 3B C4 AA    STB    <$AA
B1ED: 41 24 08    LDD    #$08,X
B1F0: 4B C4 AB    CMPD   <$AB
B1F3: 73 11       BEQ    $B206
B1F5: 72 07       BCS    $B1FE
B1F7: 13 C4 AA    LDB    <$AA
B1FA: 31 01       ORB    #$01
B1FC: 60 05       BRA    $B203
B1FE: 13 C4 AA    LDB    <$AA
B201: 31 02       ORB    #$02
B203: 3B C4 AA    STB    <$AA
B206: 12 C4 AA    LDA    <$AA
B209: 63 03       BNE    $B20E
B20B: 8B 24 17    INC    #$17,X
B20E: 8F          RTS
B20F: 12 C4 AA    LDA    <$AA
B212: 73 FA       BEQ    $B20E
B214: 46 F7 E7    LDU    #jump_table_f7e7
B217: 9C          ASLA
B218: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=13]
B21A: AB 13 F8    LBSR   $C615
B21D: AB 0C 33    LBSR   $BE53
B220: 12 07 16 4E LDA    $164E
B224: 13 07 18 F8 LDB    $18F8
B228: 4A 01 90    CMPD   #$0190
B22B: 6A 0C 2C    LBCC   $BE5A
B22E: 40 01 00    LDD    #$0100
B231: 58 24 10    STD    #$10,X
B234: 8B 24 17    INC    #$17,X
B237: 8F          RTS
B238: 12 24 0E    LDA    #$0E,X
B23B: 34 94       CMPA   #$94
B23D: 72 06       BCS    $B245
B23F: AB 0C 18    LBSR   $BE5A
B242: 8B 24 17    INC    #$17,X
B245: 8F          RTS
B246: 8B 24 17    INC    #$17,X
B249: 68 0C 41    LBRA   $BE8D
B24C: 11 04       LDB    #$04
B24E: 46 09 00    LDU    #$0900
B251: 12 56       LDA    ,U
B253: 73 07       BEQ    $B25C
B255: 12 54 17    LDA    #$17,U
B258: 34 05       CMPA   #$05
B25A: 63 24       BNE    $B280
B25C: 0A 54 40    LEAU   #$40,U
B25F: 8D          DECB
B260: 63 EF       BNE    $B251
B262: 82 07 16 4E CLR    $164E
B266: 10 18       LDA    #$18
B268: 3A 07 18 F8 STA    $18F8
B26C: AB E9 B3    LBSR   $9C22
B26F: 42 09 00    LDX    #$0900
B272: 8B 24 17    INC    #$17,X
B275: 8B 24 57    INC    #$57,X
B278: 8B 25 00 97 INC    #$0097,X
B27C: 8B 25 00 D7 INC    #$00D7,X
B280: 8F          RTS
B281: 41 24 08    LDD    #$08,X
B284: 65 FA       BPL    $B280
B286: 82 24 00    CLR    #$00,X
B289: 8B 24 17    INC    #$17,X
B28C: 8F          RTS
B28D: 43 07 16 2E LDX    $162E
B291: 47 24 19    LDU    #$19,X
B294: 73 09       BEQ    $B29F
B296: AB 22 25    LBSR   $D4BE
B299: 40 00 00    LDD    #$0000
B29C: 58 24 19    STD    #$19,X
B29F: 12 07 18 AB LDA    $18AB
B2A3: 44 F6 D5    LDY    #jump_table_f6d5
B2A6: 9C          ASLA
B2A7: A8 B8       JMP    [A,Y]	; [indirect_jump] [nb_entries=47]
B2A9: 41 24 08    LDD    #$08,X
B2AC: 4A 00 A0    CMPD   #$00A0
B2AF: 6A FD 94    LBCC   $B046
B2B2: 12 24 37    LDA    #$37,X
B2B5: 0C 02       PUSHS  A
B2B7: 10 05       LDA    #$05
B2B9: 3A 24 37    STA    #$37,X
B2BC: 40 00 00    LDD    #$0000
B2BF: 58 07 16 48 STD    $1648
B2C3: 10 02       LDA    #$02
B2C5: 3A 07 16 46 STA    $1646
B2C9: 3A 07 16 47 STA    $1647
B2CD: AB FD 79    LBSR   $B049
B2D0: 0E 02       PULLS  A
B2D2: 3A 24 37    STA    #$37,X
B2D5: 8F          RTS
B2D6: 43 07 16 2E LDX    $162E
B2DA: 82 24 01    CLR    #$01,X
B2DD: 82 24 3C    CLR    #$3C,X
B2E0: 12 24 17    LDA    #$17,X
B2E3: 63 1D       BNE    $B302
B2E5: 12 24 37    LDA    #$37,X
B2E8: 0C 02       PUSHS  A
B2EA: 10 05       LDA    #$05
B2EC: 3A 24 37    STA    #$37,X
B2EF: 46 7B 68    LDU    #$7B68
B2F2: AB FE C6    LBSR   $B1BB
B2F5: AB FF 17    LBSR   $B20F
B2F8: 0E 02       PULLS  A
B2FA: 43 07 16 2E LDX    $162E
B2FE: 3A 24 37    STA    #$37,X
B301: 8F          RTS
B302: 82 24 07    CLR    #$07,X
B305: 40 00 FF    LDD    #$00FF
B308: 58 24 02    STD    #$02,X
B30B: 81          CLRB
B30C: 58 24 20    STD    #$20,X
B30F: 3A 24 25    STA    #$25,X
B312: 3A 24 22    STA    #$22,X
B315: 3A 24 3C    STA    #$3C,X
B318: 68 0B 46    LBRA   $BE61
B31B: 8F          RTS
B31C: 43 07 16 2E LDX    $162E
B320: 44 F6 DF    LDY    #jump_table_f6df
B323: 12 24 17    LDA    #$17,X
B326: 9C          ASLA
B327: A8 B8       JMP    [A,Y]	; [indirect_jump] [nb_entries=42]
B329: 8B 24 17    INC    #$17,X
B32C: 41 24 0E    LDD    #$0E,X
B32F: 34 65       CMPA   #$65
B331: 72 03       BCS    $B336
B333: 8B 24 17    INC    #$17,X
B336: 8F          RTS
B337: 82 24 01    CLR    #$01,X
B33A: 46 7E 0A    LDU    #$7E0A
B33D: AB FE 7B    LBSR   $B1BB
B340: 68 FE CC    LBRA   $B20F
B343: 82 24 01    CLR    #$01,X
B346: 46 7E 1A    LDU    #$7E1A
B349: AB FE 6F    LBSR   $B1BB
B34C: 68 FE C0    LBRA   $B20F
B34F: 40 00 FF    LDD    #$00FF
B352: 58 24 02    STD    #$02,X
B355: 81          CLRB
B356: 58 24 20    STD    #$20,X
B359: 3A 24 25    STA    #$25,X
B35C: 3A 24 22    STA    #$22,X
B35F: 3A 24 3C    STA    #$3C,X
B362: 8B 24 17    INC    #$17,X
B365: 68 0A F9    LBRA   $BE61
B368: 46 09 00    LDU    #$0900
B36B: 12 54 00    LDA    #$00,U
B36E: 73 07       BEQ    $B377
B370: 12 54 17    LDA    #$17,U
B373: 34 04       CMPA   #$04
B375: 63 14       BNE    $B38B
B377: 0A 54 40    LEAU   #$40,U
B37A: 50 09 E0    CMPU   #$09E0
B37D: 72 EC       BCS    $B36B
B37F: 46 07 00    LDU    #$0700
B382: 10 07       LDA    #$07
B384: 3A 54 17    STA    #$17,U
B387: 8B 07 18 AB INC    $18AB
B38B: 8F          RTS
B38C: 43 07 06 2E LDX    $062E
B390: 44 F6 FB    LDY    #jump_table_f6fb
B393: 12 24 08    LDA    #$08,X
B396: 8C          DECA
B397: 9C          ASLA
B398: A8 B8       JMP    [A,Y]	; [indirect_jump] [nb_entries=28]
B39A: 46 5C 18    LDU    #$5C18
B39D: 12 07 16 30 LDA    $1630
B3A1: 8C          DECA
B3A2: 9C          ASLA
B3A3: 9C          ASLA
B3A4: 9C          ASLA
B3A5: 9C          ASLA
B3A6: 9C          ASLA
B3A7: 0A D0       LEAU   A,U
B3A9: 8F          RTS
B3AA: AB FF ED    LBSR   $B39A
B3AD: 40 02 6F    LDD    #$026F
B3B0: 58 54 01    STD    #$01,U
B3B3: 58 54 11    STD    #$11,U
B3B6: 58 54 19    STD    #$19,U
B3B9: 11 4A       LDB    #$4A
B3BB: 58 54 09    STD    #$09,U
B3BE: 8B 24 08    INC    #$08,X
B3C1: 82 24 07    CLR    #$07,X
B3C4: 40 06 00    LDD    #$0600
B3C7: 58 24 09    STD    #$09,X
B3CA: 8F          RTS
B3CB: 12 C4 11    LDA    <$11
B3CE: 24 08       ANDA   #$08
B3D0: 73 07       BEQ    $B3D9
B3D2: 11 80       LDB    #$80
B3D4: 33 56       ORB    ,U
B3D6: 3B 56       STB    ,U
B3D8: 8F          RTS
B3D9: 11 7F       LDB    #$7F
B3DB: 27 56       ANDB   ,U
B3DD: 3B 56       STB    ,U
B3DF: 8F          RTS
B3E0: 47 24 09    LDU    #$09,X
B3E3: 0A 54 FF    LEAU   #$-01,U
B3E6: 5B 24 09    STU    #$09,X
B3E9: 7B 00 49    LBEQ   $B435
B3EC: 12 24 06    LDA    #$06,X
B3EF: 6B 00 65    LBNE   $B457
B3F2: AB FF A5    LBSR   $B39A
B3F5: 12 24 07    LDA    #$07,X
B3F8: 9C          ASLA
B3F9: 44 F7 05    LDY    #jump_table_f705
B3FC: A8 B8       JMP    [A,Y]	; [indirect_jump] [nb_entries=23]
B3FE: 0A 54 08    LEAU   #$08,U
B401: AB FF C7    LBSR   $B3CB
B404: AB 00 5F    LBSR   $B466
B407: 12 24 06    LDA    #$06,X
B40A: 73 08       BEQ    $B414
B40C: 0A 54 08    LEAU   #$08,U
B40F: 10 4A       LDA    #$4A
B411: 3A 54 02    STA    #$02,U
B414: 8F          RTS
B415: 0A 54 10    LEAU   #$10,U
B418: AB FF B0    LBSR   $B3CB
B41B: AB 00 48    LBSR   $B466
B41E: 12 24 06    LDA    #$06,X
B421: 73 08       BEQ    $B42B
B423: 0A 54 08    LEAU   #$08,U
B426: 10 4A       LDA    #$4A
B428: 3A 54 02    STA    #$02,U
B42B: 8F          RTS
B42C: 0A 54 18    LEAU   #$18,U
B42F: AB FF 99    LBSR   $B3CB
B432: 68 00 31    LBRA   $B466
B435: 8B 24 08    INC    #$08,X
B438: 10 40       LDA    #$40
B43A: 3A 24 07    STA    #$07,X
B43D: 12 07 05 3D LDA    $053D
B441: 73 E8       BEQ    $B42B
B443: 12 C4 1B    LDA    <$1B
B446: 24 0F       ANDA   #$0F
B448: 44 F5 B5    LDY    #$F5B5
B44B: 12 B0       LDA    A,Y
B44D: 63 DC       BNE    $B42B
B44F: 10 80       LDA    #$80
B451: 3A 24 07    STA    #$07,X
B454: 68 35 AA    LBRA   $EA01
B457: 12 07 16 46 LDA    $1646
B45B: 24 30       ANDA   #$30
B45D: 63 06       BNE    $B465
B45F: 82 24 06    CLR    #$06,X
B462: 8B 24 07    INC    #$07,X
B465: 8F          RTS
B466: 12 24 05    LDA    #$05,X
B469: 73 0E       BEQ    $B479
B46B: 12 07 16 49 LDA    $1649
B46F: 73 04       BEQ    $B475
B471: 82 24 05    CLR    #$05,X
B474: 8F          RTS
B475: 8E 24 05    DEC    #$05,X
B478: 8F          RTS
B479: 12 07 16 46 LDA    $1646
B47D: 24 30       ANDA   #$30
B47F: 73 10       BEQ    $B491
B481: 8B 24 06    INC    #$06,X
B484: 12 56       LDA    ,U
B486: 30 80       ORA    #$80
B488: 3A 56       STA    ,U
B48A: 0C 50       PUSHS  U,X
B48C: AB 36 35    LBSR   $EAC4
B48F: 0E D0       PULLS  X,U,PC
B491: 12 07 16 46 LDA    $1646
B495: 24 03       ANDA   #$03
B497: 73 29       BEQ    $B4C2
B499: 34 01       CMPA   #$01
B49B: 73 0C       BEQ    $B4A9
B49D: 12 54 02    LDA    #$02,U
B4A0: 89          INCA
B4A1: 34 70       CMPA   #$70
B4A3: 63 0E       BNE    $B4B3
B4A5: 10 4A       LDA    #$4A
B4A7: 60 0A       BRA    $B4B3
B4A9: 12 54 02    LDA    #$02,U
B4AC: 8C          DECA
B4AD: 34 49       CMPA   #$49
B4AF: 63 02       BNE    $B4B3
B4B1: 10 6F       LDA    #$6F
B4B3: 3A 54 02    STA    #$02,U
B4B6: 0C 40       PUSHS  U
B4B8: AB 35 82    LBSR   $EA3D
B4BB: 0E 40       PULLS  U
B4BD: 10 10       LDA    #$10
B4BF: 3A 24 05    STA    #$05,X
B4C2: 8F          RTS
B4C3: 12 24 07    LDA    #$07,X
B4C6: 63 04       BNE    $B4CC
B4C8: 8B 24 08    INC    #$08,X
B4CB: 8F          RTS
B4CC: 8E 24 07    DEC    #$07,X
B4CF: 8F          RTS
B4D0: 82 24 08    CLR    #$08,X
B4D3: 47 24 02    LDU    #$02,X
B4D6: 10 0A       LDA    #$0A
B4D8: 44 1A 7F    LDY    #$1A7F
B4DB: 51 34 01    CMPU   #$01,Y
B4DE: 72 06       BCS    $B4E6
B4E0: 09 34 F9    LEAY   #$-07,Y
B4E3: 8C          DECA
B4E4: 63 F5       BNE    $B4DB
B4E6: 34 0A       CMPA   #$0A
B4E8: 73 58       BEQ    $B542
B4EA: 3A C4 B5    STA    <$B5
B4ED: 09 34 07    LEAY   #$07,Y
B4F0: 5A 24 00    STY    #$00,X
B4F3: AB 01 03    LBSR   $B5F9
B4F6: 46 05 A1    LDU    #$05A1
B4F9: 12 07 16 30 LDA    $1630
B4FD: 0A D0       LEAU   A,U
B4FF: 5B C4 B7    STU    <$B7
B502: 13 C4 B5    LDB    <$B5
B505: 3B 56       STB    ,U
B507: AB 00 D1    LBSR   $B5DB
B50A: 45 24 00    LDY    #$00,X
B50D: 41 24 02    LDD    #$02,X
B510: 58 34 01    STD    #$01,Y
B513: 12 24 04    LDA    #$04,X
B516: 3A 34 03    STA    #$03,Y
B519: AB FE 7E    LBSR   $B39A
B51C: 0A 54 08    LEAU   #$08,U
B51F: 42 7E 2E    LDX    #$7E2E
B522: 12 54 02    LDA    #$02,U
B525: 1C 40       SUBA   #$40
B527: 12 A0       LDA    A,X
B529: 3A 34 04    STA    #$04,Y
B52C: 12 54 0A    LDA    #$0A,U
B52F: 1C 40       SUBA   #$40
B531: 12 A0       LDA    A,X
B533: 3A 34 05    STA    #$05,Y
B536: 12 54 12    LDA    #$12,U
B539: 1C 40       SUBA   #$40
B53B: 12 A0       LDA    A,X
B53D: 3A 34 06    STA    #$06,Y
B540: 60 0B       BRA    $B54D
B542: 44 05 A1    LDY    #$05A1
B545: 12 07 16 30 LDA    $1630
B549: 11 70       LDB    #$70
B54B: 3B B0       STB    A,Y
B54D: 12 07 16 30 LDA    $1630
B551: 8C          DECA
B552: 44 7B 84    LDY    #$7B84
B555: 13 B0       LDB    A,Y
B557: 84          COMB
B558: 27 C4 1B    ANDB   <$1B
B55B: 3B C4 1B    STB    <$1B
B55E: 13 B0       LDB    A,Y
B560: 3A C4 AA    STA    <$AA
B563: 68 DB 3C    LBRA   $90A2
B566: 10 07       LDA    #$07
B568: 3A C4 AA    STA    <$AA
B56B: 80          CLRA
B56C: 81          CLRB
B56D: 58 21       STD    ,X++
B56F: 8E C4 AA    DEC    <$AA
B572: 63 F7       BNE    $B56B
B574: 60 D7       BRA    $B54D
B576: 43 07 16 2E LDX    $162E
B57A: 47 24 19    LDU    #$19,X
B57D: 73 03       BEQ    $B582
B57F: AB 00 0E    LBSR   $B590
B582: 12 24 01    LDA    #$01,X
B585: 73 08       BEQ    $B58F
B587: 8E 24 01    DEC    #$01,X
B58A: 63 03       BNE    $B58F
B58C: 82 24 3C    CLR    #$3C,X
B58F: 8F          RTS
B590: 12 54 20    LDA    #$20,U
B593: 8C          DECA
B594: 3A 54 20    STA    #$20,U
B597: 73 26       BEQ    $B5BF
B599: 13 54 02    LDB    #$02,U
B59C: 35 2F       CMPB   #$2F
B59E: 63 09       BNE    $B5A9
B5A0: 24 1F       ANDA   #$1F
B5A2: 34 1F       CMPA   #$1F
B5A4: 63 03       BNE    $B5A9
B5A6: AB 35 2A    LBSR   $EAD3
B5A9: 12 54 02    LDA    #$02,U
B5AC: 34 2F       CMPA   #$2F
B5AE: 63 18       BNE    $B5C8
B5B0: 44 05 60    LDY    #$0560
B5B3: 12 07 16 30 LDA    $1630
B5B7: 9C          ASLA
B5B8: 12 B0       LDA    A,Y
B5BA: 4A 00 30    CMPD   #$0030
B5BD: 71 09       BLS    $B5C8
B5BF: 40 00 00    LDD    #$0000
B5C2: 58 24 19    STD    #$19,X
B5C5: 68 1E F6    LBRA   $D4BE
B5C8: 41 24 08    LDD    #$08,X
B5CB: 58 54 08    STD    #$08,U
B5CE: 41 24 0D    LDD    #$0D,X
B5D1: 58 54 0D    STD    #$0D,U
B5D4: 12 24 12    LDA    #$12,X
B5D7: 3A 54 12    STA    #$12,U
B5DA: 8F          RTS
B5DB: 46 05 A2    LDU    #$05A2
B5DE: 11 04       LDB    #$04
B5E0: 51 C4 B7    CMPU   <$B7
B5E3: 73 0D       BEQ    $B5F2
B5E5: 12 56       LDA    ,U
B5E7: 34 70       CMPA   #$70
B5E9: 73 07       BEQ    $B5F2
B5EB: 36 C4 B5    CMPA   <$B5
B5EE: 72 02       BCS    $B5F2
B5F0: 8B 56       INC    ,U
B5F2: 0A 54 01    LEAU   #$01,U
B5F5: 8D          DECB
B5F6: 63 E8       BNE    $B5E0
B5F8: 8F          RTS
B5F9: 44 1A 7F    LDY    #$1A7F
B5FC: 4F 24 00    CMPY   #$00,X
B5FF: 71 17       BLS    $B618
B601: 41 34 FA    LDD    #$-06,Y
B604: 58 34 01    STD    #$01,Y
B607: 41 34 FC    LDD    #$-04,Y
B60A: 58 34 03    STD    #$03,Y
B60D: 41 34 FE    LDD    #$-02,Y
B610: 58 34 05    STD    #$05,Y
B613: 09 34 F9    LEAY   #$-07,Y
B616: 60 E4       BRA    $B5FC
B618: 8F          RTS
B619: 42 7B 7C    LDX    #$7B7C
B61C: 12 07 16 30 LDA    $1630
B620: 8C          DECA
B621: 9C          ASLA
B622: 43 A0       LDX    A,X
B624: 46 16 46    LDU    #$1646
B627: 41 21       LDD    ,X++
B629: 58 51       STD    ,U++
B62B: 41 21       LDD    ,X++
B62D: 58 51       STD    ,U++
B62F: 8F          RTS
B630: AB FA 07    LBSR   $B03A
B633: 12 C4 3B    LDA    <$3B
B636: 3A 07 16 27 STA    $1627
B63A: 82 07 16 30 CLR    $1630
B63E: 42 09 00    LDX    #$0900
B641: 59 07 16 2E STX    $162E
B645: 10 02       LDA    #$02
B647: 3A 07 16 33 STA    $1633
B64B: 8B 07 16 30 INC    $1630
B64F: 95 07 16 27 LSR    $1627
B653: 62 27       BCC    $B67C
B655: AB 00 3F    LBSR   $B697
B658: 12 07 05 A8 LDA    $05A8
B65C: 73 1E       BEQ    $B67C
B65E: 44 05 A8    LDY    #$05A8
B661: 12 07 16 30 LDA    $1630
B665: 3F 90       TFR    A,B
B667: 12 B0       LDA    A,Y
B669: 43 07 16 2E LDX    $162E
B66D: 3A 24 18    STA    #$18,X
B670: 44 04 DE    LDY    #$04DE
B673: 9D          ASLB
B674: 42 F8 1F    LDX    #$F81F
B677: 9C          ASLA
B678: 43 A0       LDX    A,X
B67A: 59 B1       STX    B,Y
B67C: 43 07 16 2E LDX    $162E
B680: 08 24 40    LEAX   #$40,X
B683: 59 07 16 2E STX    $162E
B687: 8E 07 16 33 DEC    $1633
B68B: 63 BE       BNE    $B64B
B68D: 8F          RTS
B68E: 81          CLRB
B68F: 12 07 16 30 LDA    $1630
B693: 8C          DECA
B694: AB 32 E1    LBSR   $E978
B697: 43 07 16 2E LDX    $162E
B69B: 44 7B 88    LDY    #$7B88
B69E: 12 07 16 30 LDA    $1630
B6A2: 8C          DECA
B6A3: 9C          ASLA
B6A4: 47 B0       LDU    A,Y
B6A6: 10 0B       LDA    #$0B
B6A8: 3A 07 16 29 STA    $1629
B6AC: 41 51       LDD    ,U++
B6AE: 58 21       STD    ,X++
B6B0: 8E 07 16 29 DEC    $1629
B6B4: 63 F6       BNE    $B6AC
B6B6: 10 08       LDA    #$08
B6B8: 3A 07 16 29 STA    $1629
B6BC: 40 00 00    LDD    #$0000
B6BF: 58 21       STD    ,X++
B6C1: 8E 07 16 29 DEC    $1629
B6C5: 63 F8       BNE    $B6BF
B6C7: 43 07 16 2E LDX    $162E
B6CB: 08 24 33    LEAX   #$33,X
B6CE: 10 05       LDA    #$05
B6D0: 3A 07 16 29 STA    $1629
B6D4: 41 51       LDD    ,U++
B6D6: 58 21       STD    ,X++
B6D8: 8E 07 16 29 DEC    $1629
B6DC: 63 F6       BNE    $B6D4
B6DE: 43 07 16 2E LDX    $162E
B6E2: 82 24 37    CLR    #$37,X
B6E5: 12 C4 D4    LDA    <$D4
B6E8: 8C          DECA
B6E9: 46 7C 10    LDU    #$7C10
B6EC: 9C          ASLA
B6ED: 47 D0       LDU    A,U
B6EF: 12 07 16 30 LDA    $1630
B6F3: 8C          DECA
B6F4: 12 D0       LDA    A,U
B6F6: 0C 02       PUSHS  A
B6F8: 3A 24 34    STA    #$34,X
B6FB: 10 FF       LDA    #$FF
B6FD: 3A 24 32    STA    #$32,X
B700: 46 7A C8    LDU    #$7AC8
B703: 12 C4 D4    LDA    <$D4
B706: 9C          ASLA
B707: 47 D0       LDU    A,U
B709: 13 07 16 30 LDB    $1630
B70D: 8D          DECB
B70E: 9D          ASLB
B70F: 9D          ASLB
B710: 0A D1       LEAU   B,U
B712: 41 51       LDD    ,U++
B714: 58 24 08    STD    #$08,X
B717: 41 51       LDD    ,U++
B719: 58 24 0D    STD    #$0D,X
B71C: 12 07 16 30 LDA    $1630
B720: 46 7A C0    LDU    #$7AC0
B723: 9C          ASLA
B724: 47 D0       LDU    A,U
B726: 8B 54 00    INC    #$00,U
B729: 12 07 16 30 LDA    $1630
B72D: 14 2A       ADDA   #$2A
B72F: 11 7F       LDB    #$7F
B731: 3B 54 20    STB    #$20,U
B734: 58 54 02    STD    #$02,U
B737: 81          CLRB
B738: 3B 54 07    STB    #$07,U
B73B: 10 04       LDA    #$04
B73D: 3A 54 33    STA    #$33,U
B740: 0E 02       PULLS  A
B742: 3A 54 34    STA    #$34,U
B745: 5B 24 19    STU    #$19,X
B748: 12 24 33    LDA    #$33,X
B74B: 3A C4 AA    STA    <$AA
B74E: 68 D8 6F    LBRA   $8FC0
B751: 43 07 16 2E LDX    $162E
B755: 12 24 35    LDA    #$35,X
B758: 89          INCA
B759: 9C          ASLA
B75A: 46 F7 C1    LDU    #jump_table_f7c1
B75D: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=32]
B75F: 46 0A 00    LDU    #$0A00
B762: 12 54 00    LDA    #$00,U
B765: 63 4D       BNE    $B7B4
B767: 8B 54 00    INC    #$00,U
B76A: 12 24 18    LDA    #$18,X
B76D: 3A 54 18    STA    #$18,U
B770: 14 27       ADDA   #$27
B772: 11 FF       LDB    #$FF
B774: 58 54 02    STD    #$02,U
B777: 44 7C 28    LDY    #$7C28
B77A: 12 C4 D4    LDA    <$D4
B77D: 9C          ASLA
B77E: 45 B0       LDY    A,Y
B780: 12 24 18    LDA    #$18,X
B783: 8C          DECA
B784: 12 B0       LDA    A,Y
B786: 3A 54 34    STA    #$34,U
B789: 41 24 08    LDD    #$08,X
B78C: 58 54 08    STD    #$08,U
B78F: 41 24 0D    LDD    #$0D,X
B792: 58 54 0D    STD    #$0D,U
B795: 40 28 04    LDD    #$2804
B798: 3A 54 12    STA    #$12,U
B79B: 3B 54 33    STB    #$33,U
B79E: 3B 54 14    STB    #$14,U
B7A1: 12 24 07    LDA    #$07,X
B7A4: 73 07       BEQ    $B7AD
B7A6: 40 01 80    LDD    #$0180
B7A9: 58 54 0B    STD    #$0B,U
B7AC: 8F          RTS
B7AD: 40 FE 80    LDD    #$FE80
B7B0: 58 54 0B    STD    #$0B,U
B7B3: 8F          RTS
B7B4: 0A 54 40    LEAU   #$40,U
B7B7: 50 0B C0    CMPU   #$0BC0
B7BA: 72 A6       BCS    $B762
B7BC: 8F          RTS
B7BD: 45 24 39    LDY    #$39,X
B7C0: 73 48       BEQ    $B80A
B7C2: 4D 34 39    CMPX   #$39,Y
B7C5: 63 43       BNE    $B80A
B7C7: 12 34 38    LDA    #$38,Y
B7CA: 34 0E       CMPA   #$0E
B7CC: 63 3C       BNE    $B80A
B7CE: 12 24 02    LDA    #$02,X
B7D1: 63 0A       BNE    $B7DD
B7D3: 41 24 05    LDD    #$05,X
B7D6: 63 05       BNE    $B7DD
B7D8: 10 80       LDA    #$80
B7DA: 3A 24 06    STA    #$06,X
B7DD: 12 07 16 48 LDA    $1648
B7E1: 24 70       ANDA   #$70
B7E3: 73 25       BEQ    $B80A
B7E5: 12 24 1B    LDA    #$1B,X
B7E8: 89          INCA
B7E9: 3A 24 1B    STA    #$1B,X
B7EC: 12 34 33    LDA    #$33,Y
B7EF: 1C 0B       SUBA   #$0B
B7F1: 34 06       CMPA   #$06
B7F3: 62 08       BCC    $B7FD
B7F5: 34 04       CMPA   #$04
B7F7: 6A 00 B0    LBCC   $B8AA
B7FA: 68 00 77    LBRA   $B874
B7FD: 12 24 1B    LDA    #$1B,X
B800: 34 08       CMPA   #$08
B802: 72 06       BCS    $B80A
B804: 82 24 1B    CLR    #$1B,X
B807: AB 00 B0    LBSR   $B8BA
B80A: 12 24 18    LDA    #$18,X
B80D: 73 13       BEQ    $B822
B80F: AB FF 4D    LBSR   $B75F
B812: 82 24 18    CLR    #$18,X
B815: 44 04 DE    LDY    #$04DE
B818: 12 07 16 30 LDA    $1630
B81C: 9C          ASLA
B81D: 46 60 00    LDU    #$6000
B820: 5B B0       STU    A,Y
B822: 10 02       LDA    #$02
B824: 3A 24 20    STA    #$20,X
B827: 82 C4 B2    CLR    <$B2
B82A: 12 24 36    LDA    #$36,X
B82D: 63 12       BNE    $B841
B82F: 12 24 02    LDA    #$02,X
B832: 73 08       BEQ    $B83C
B834: 34 2C       CMPA   #$2C
B836: 73 04       BEQ    $B83C
B838: 34 3A       CMPA   #$3A
B83A: 63 37       BNE    $B873
B83C: 8B C4 B2    INC    <$B2
B83F: 60 0D       BRA    $B84E
B841: 12 24 02    LDA    #$02,X
B844: 34 3E       CMPA   #$3E
B846: 63 06       BNE    $B84E
B848: 40 00 2E    LDD    #$002E
B84B: 58 24 14    STD    #$14,X
B84E: 46 05 60    LDU    #$0560
B851: 12 07 16 30 LDA    $1630
B855: 9C          ASLA
B856: 12 D0       LDA    A,U
B858: 63 19       BNE    $B873
B85A: 12 C4 B2    LDA    <$B2
B85D: 73 03       BEQ    $B862
B85F: AB 00 58    LBSR   $B8BA
B862: 12 24 1F    LDA    #$1F,X
B865: 63 0C       BNE    $B873
B867: 12 07 16 30 LDA    $1630
B86B: AB 11 ED    LBSR   $CA5B
B86E: 10 01       LDA    #$01
B870: 3A 24 1F    STA    #$1F,X
B873: 8F          RTS
B874: 12 34 33    LDA    #$33,Y
B877: 34 0B       CMPA   #$0B
B879: 73 10       BEQ    $B88B
B87B: 40 06 FF    LDD    #$06FF
B87E: 58 34 05    STD    #$05,Y
B881: 3B 24 06    STB    #$06,X
B884: 87          NEGB
B885: 3B 24 05    STB    #$05,X
B888: 68 FF 72    LBRA   $B7FD
B88B: 41 24 05    LDD    #$05,X
B88E: 4A 01 09    CMPD   #$0109
B891: 7B FF 69    LBEQ   $B7FD
B894: 10 FF       LDA    #$FF
B896: 3A 34 06    STA    #$06,Y
B899: 3A 24 06    STA    #$06,X
B89C: 12 34 05    LDA    #$05,Y
B89F: 2C 01       EORA   #$01
B8A1: 3A 34 05    STA    #$05,Y
B8A4: 3A 24 05    STA    #$05,X
B8A7: 68 FF 53    LBRA   $B7FD
B8AA: 12 24 1B    LDA    #$1B,X
B8AD: 24 04       ANDA   #$04
B8AF: 93          LSRA
B8B0: 93          LSRA
B8B1: 89          INCA
B8B2: 11 80       LDB    #$80
B8B4: 58 24 05    STD    #$05,X
B8B7: 68 FF 43    LBRA   $B7FD
B8BA: 40 00 FF    LDD    #$00FF
B8BD: 58 24 02    STD    #$02,X
B8C0: 3A 24 35    STA    #$35,X
B8C3: 45 24 39    LDY    #$39,X
B8C6: 68 05 60    LBRA   $BE29
B8C9: AB 2E 26    LBSR   $E6F2
B8CC: 46 05 60    LDU    #$0560
B8CF: 12 07 16 30 LDA    $1630
B8D3: 9C          ASLA
B8D4: 12 D0       LDA    A,U
B8D6: 63 22       BNE    $B8FA
B8D8: 12 24 1F    LDA    #$1F,X
B8DB: 63 0C       BNE    $B8E9
B8DD: 12 07 16 30 LDA    $1630
B8E1: AB 11 77    LBSR   $CA5B
B8E4: 10 01       LDA    #$01
B8E6: 3A 24 1F    STA    #$1F,X
B8E9: 10 03       LDA    #$03
B8EB: 3A 24 3C    STA    #$3C,X
B8EE: 12 24 36    LDA    #$36,X
B8F1: 34 01       CMPA   #$01
B8F3: 73 27       BEQ    $B91C
B8F5: 3A 24 01    STA    #$01,X
B8F8: 60 1B       BRA    $B915
B8FA: 82 24 01    CLR    #$01,X
B8FD: 12 07 16 49 LDA    $1649
B901: 32 07 16 48 ORA    $1648
B905: 24 70       ANDA   #$70
B907: 73 0C       BEQ    $B915
B909: 12 24 36    LDA    #$36,X
B90C: 34 0F       CMPA   #$0F
B90E: 72 05       BCS    $B915
B910: 1C 0E       SUBA   #$0E
B912: 3A 24 36    STA    #$36,X
B915: 8E 24 36    DEC    #$36,X
B918: 7B 00 98    LBEQ   $B9B3
B91B: 8F          RTS
B91C: 47 24 19    LDU    #$19,X
B91F: 73 03       BEQ    $B924
B921: AB 1B 9A    LBSR   $D4BE
B924: 12 24 33    LDA    #$33,X
B927: 44 05 2B    LDY    #$052B
B92A: 8E B0       DEC    A,Y
B92C: 6F FD 68    LBGT   $B697
B92F: 8E C4 C5    DEC    <$C5
B932: AB 00 A5    LBSR   $B9DA
B935: 13 C4 3B    LDB    <$3B
B938: 42 7B 84    LDX    #$7B84
B93B: 12 07 16 30 LDA    $1630
B93F: 8C          DECA
B940: 12 A0       LDA    A,X
B942: 3A C4 AB    STA    <$AB
B945: 83          COMA
B946: 3A C4 AA    STA    <$AA
B949: 27 C4 AA    ANDB   <$AA
B94C: 3B C4 3B    STB    <$3B
B94F: 63 21       BNE    $B972
B951: 13 07 05 3C LDB    $053C
B955: 73 05       BEQ    $B95C
B957: 8B C4 3F    INC    <$3F
B95A: 60 16       BRA    $B972
B95C: 12 C4 1B    LDA    <$1B
B95F: 30 F0       ORA    #$F0
B961: 3A C4 1B    STA    <$1B
B964: 8B 07 05 2A INC    $052A
B968: 40 02 7F    LDD    #$027F
B96B: 58 07 05 27 STD    $0527
B96F: AB 31 E3    LBSR   $EB55
B972: 12 C4 1B    LDA    <$1B
B975: 32 C4 AB    ORA    <$AB
B978: 3A C4 1B    STA    <$1B
B97B: 42 05 58    LDX    #$0558
B97E: 12 07 16 30 LDA    $1630
B982: 9C          ASLA
B983: 47 A0       LDU    A,X
B985: 42 1A 7F    LDX    #$1A7F
B988: 51 24 01    CMPU   #$01,X
B98B: 72 11       BCS    $B99E
B98D: 45 07 06 2E LDY    $062E
B991: 5B 34 02    STU    #$02,Y
B994: 13 C4 D4    LDB    <$D4
B997: 3B 34 04    STB    #$04,Y
B99A: 8B 34 08    INC    #$08,Y
B99D: 8F          RTS
B99E: 43 07 06 2E LDX    $062E
B9A2: 10 05       LDA    #$05
B9A4: 3A 24 08    STA    #$08,X
B9A7: 42 05 A1    LDX    #$05A1
B9AA: 12 07 16 30 LDA    $1630
B9AE: 11 70       LDB    #$70
B9B0: 3B A0       STB    A,X
B9B2: 8F          RTS
B9B3: 10 03       LDA    #$03
B9B5: 3A 24 20    STA    #$20,X
B9B8: 10 21       LDA    #$21
B9BA: 3A 24 02    STA    #$02,X
B9BD: 10 FF       LDA    #$FF
B9BF: 3A 24 03    STA    #$03,X
B9C2: 10 03       LDA    #$03
B9C4: 3A 24 3C    STA    #$3C,X
B9C7: 12 24 32    LDA    #$32,X
B9CA: 63 08       BNE    $B9D4
B9CC: 12 24 07    LDA    #$07,X
B9CF: 2C 01       EORA   #$01
B9D1: 3A 24 07    STA    #$07,X
B9D4: 11 FF       LDB    #$FF
B9D6: 3B 24 32    STB    #$32,X
B9D9: 8F          RTS
B9DA: 10 20       LDA    #$20
B9DC: 3A C4 AC    STA    <$AC
B9DF: 80          CLRA
B9E0: 81          CLRB
B9E1: 58 21       STD    ,X++
B9E3: 8E C4 AC    DEC    <$AC
B9E6: 63 F9       BNE    $B9E1
B9E8: 8F          RTS
B9E9: 12 24 02    LDA    #$02,X
B9EC: 73 15       BEQ    $BA03
B9EE: 8F          RTS
B9EF: 12 24 20    LDA    #$20,X
B9F2: 9C          ASLA
B9F3: 46 F7 C7    LDU    #jump_table_f7c7
B9F6: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=29]
B9F8: 8E 24 20    DEC    #$20,X
B9FB: 12 24 36    LDA    #$36,X
B9FE: 73 03       BEQ    $BA03
BA00: 68 04 5E    LBRA   $BE61
BA03: 82 24 3C    CLR    #$3C,X
BA06: 82 24 20    CLR    #$20,X
BA09: 10 01       LDA    #$01
BA0B: 3A 24 21    STA    #$21,X
BA0E: 82 24 22    CLR    #$22,X
BA11: 82 24 25    CLR    #$25,X
BA14: 82 24 38    CLR    #$38,X
BA17: 12 24 21    LDA    #$21,X
BA1A: 9C          ASLA
BA1B: 46 F7 BB    LDU    #jump_table_f7bb
BA1E: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=35]
BA20: 8F          RTS
BA21: 13 24 38    LDB    #$38,X
BA24: 35 0E       CMPB   #$0E
BA26: 73 F8       BEQ    $BA20
BA28: 13 07 16 28 LDB    $1628
BA2C: 25 03       ANDB   #$03
BA2E: 73 F0       BEQ    $BA20
BA30: 35 01       CMPB   #$01
BA32: 73 0C       BEQ    $BA40
BA34: 13 24 07    LDB    #$07,X
BA37: 73 06       BEQ    $BA3F
BA39: 82 24 07    CLR    #$07,X
BA3C: 82 24 22    CLR    #$22,X
BA3F: 8F          RTS
BA40: 13 24 07    LDB    #$07,X
BA43: 63 08       BNE    $BA4D
BA45: 11 01       LDB    #$01
BA47: 3B 24 07    STB    #$07,X
BA4A: 82 24 22    CLR    #$22,X
BA4D: 8F          RTS
BA4E: 43 07 16 2E LDX    $162E
BA52: AB 03 8F    LBSR   $BDE4
BA55: 80          CLRA
BA56: 81          CLRB
BA57: 58 24 0B    STD    #$0B,X
BA5A: 58 24 14    STD    #$14,X
BA5D: 40 05 FF    LDD    #$05FF
BA60: 58 24 02    STD    #$02,X
BA63: 3B 24 35    STB    #$35,X
BA66: 10 03       LDA    #$03
BA68: 3A 24 3C    STA    #$3C,X
BA6B: 82 24 38    CLR    #$38,X
BA6E: 59 24 39    STX    #$39,X
BA71: 10 7F       LDA    #$7F
BA73: 3A 24 36    STA    #$36,X
BA76: AB 03 E8    LBSR   $BE61
BA79: 12 24 1F    LDA    #$1F,X
BA7C: 63 CF       BNE    $BA4D
BA7E: 10 01       LDA    #$01
BA80: 3A 24 1F    STA    #$1F,X
BA83: 12 07 16 30 LDA    $1630
BA87: 68 0F D1    LBRA   $CA5B
BA8A: 12 24 25    LDA    #$25,X
BA8D: 73 0E       BEQ    $BA9D
BA8F: 8C          DECA
BA90: 3A 24 25    STA    #$25,X
BA93: 12 07 16 48 LDA    $1648
BA97: 7B FF 86    LBEQ   $BA20
BA9A: 82 24 25    CLR    #$25,X
BA9D: 46 05 60    LDU    #$0560
BAA0: 12 07 16 30 LDA    $1630
BAA4: 9C          ASLA
BAA5: 12 D0       LDA    A,U
BAA7: 63 03       BNE    $BAAC
BAA9: 68 FF A2    LBRA   $BA4E
BAAC: 12 07 16 46 LDA    $1646
BAB0: 3A 07 16 28 STA    $1628
BAB4: 93          LSRA
BAB5: 93          LSRA
BAB6: 93          LSRA
BAB7: 93          LSRA
BAB8: 24 07       ANDA   #$07
BABA: 73 0A       BEQ    $BAC6
BABC: AB FF 62    LBSR   $BA21
BABF: 42 F7 0D    LDX    #jump_table_f70d
BAC2: 8C          DECA
BAC3: 9C          ASLA
BAC4: A8 A8       JMP    [A,X]	; [indirect_jump] [nb_entries=19]
BAC6: 12 07 16 28 LDA    $1628
BACA: 24 0F       ANDA   #$0F
BACC: 42 F7 E7    LDX    #jump_table_f7e7
BACF: 9C          ASLA
BAD0: A8 A8       JMP    [A,X]	; [indirect_jump] [nb_entries=13]	
BAD2: 12 54 33    LDA    #$33,U
BAD5: 34 04       CMPA   #$04
BAD7: 72 03       BCS    $BADC
BAD9: 82 54 27    CLR    #$27,U
BADC: 8F          RTS
BADD: AB 00 36    LBSR   $BB16
BAE0: 10 01       LDA    #$01
BAE2: 13 24 02    LDB    #$02,X
BAE5: 35 14       CMPB   #$14
BAE7: 63 02       BNE    $BAEB
BAE9: 10 03       LDA    #$03
BAEB: AB 01 7D    LBSR   $BC6B
BAEE: 12 54 32    LDA    #$32,U
BAF1: 63 06       BNE    $BAF9
BAF3: 12 24 28    LDA    #$28,X
BAF6: 68 00 E7    LBRA   $BBE0
BAF9: 12 24 29    LDA    #$29,X
BAFC: 68 00 E1    LBRA   $BBE0
BAFF: 12 24 38    LDA    #$38,X
BB02: 34 0E       CMPA   #$0E
BB04: 73 0F       BEQ    $BB15
BB06: 10 04       LDA    #$04
BB08: 3A 24 28    STA    #$28,X
BB0B: 10 05       LDA    #$05
BB0D: 3A 24 29    STA    #$29,X
BB10: 10 8F       LDA    #$8F
BB12: 3A 24 26    STA    #$26,X
BB15: 8F          RTS
BB16: 12 24 18    LDA    #$18,X
BB19: 34 03       CMPA   #$03
BB1B: 63 07       BNE    $BB24
BB1D: 12 24 02    LDA    #$02,X
BB20: 34 14       CMPA   #$14
BB22: 73 F1       BEQ    $BB15
BB24: 12 24 38    LDA    #$38,X
BB27: 9C          ASLA
BB28: 44 F8 2F    LDY    #jump_table_f82f
BB2B: A8 B8       JMP    [A,Y]	; [indirect_jump] [nb_entries=23]
BB2D: 80          CLRA
BB2E: 81          CLRB
BB2F: 58 24 2A    STD    #$2A,X
BB32: 58 24 2E    STD    #$2E,X
BB35: 58 24 2C    STD    #$2C,X
BB38: 58 24 30    STD    #$30,X
BB3B: 12 24 26    LDA    #$26,X
BB3E: 73 15       BEQ    $BB55
BB40: 13 54 20    LDB    #$20,U
BB43: 35 01       CMPB   #$01
BB45: 61 08       BHI    $BB4F
BB47: 10 12       LDA    #$12
BB49: 3A 24 28    STA    #$28,X
BB4C: 3A 24 29    STA    #$29,X
BB4F: 82 24 26    CLR    #$26,X
BB52: 8B C4 B4    INC    <$B4
BB55: 12 54 33    LDA    #$33,U
BB58: 34 12       CMPA   #$12
BB5A: 63 0D       BNE    $BB69
BB5C: 41 54 1B    LDD    #$1B,U
BB5F: 56 00 40    SUBD   #$0040
BB62: 62 02       BCC    $BB66
BB64: 80          CLRA
BB65: 81          CLRB
BB66: 58 54 1B    STD    #$1B,U
BB69: 8F          RTS
BB6A: 12 24 26    LDA    #$26,X
BB6D: 63 35       BNE    $BBA4
BB6F: 10 08       LDA    #$08
BB71: 3A 54 22    STA    #$22,U
BB74: 60 2E       BRA    $BBA4
BB76: 82 C4 B4    CLR    <$B4
BB79: AB 02 83    LBSR   $BDFF
BB7C: 12 54 3C    LDA    #$3C,U
BB7F: 34 02       CMPA   #$02
BB81: 7B FF 59    LBEQ   $BADD
BB84: 41 54 12    LDD    #$12,U
BB87: 73 0A       BEQ    $BB93
BB89: 12 54 33    LDA    #$33,U
BB8C: 34 0C       CMPA   #$0C
BB8E: 73 85       BEQ    $BB15
BB90: AB FF 6C    LBSR   $BAFF
BB93: AB FF 80    LBSR   $BB16
BB96: 12 54 33    LDA    #$33,U
BB99: 34 12       CMPA   #$12
BB9B: 72 07       BCS    $BBA4
BB9D: 34 1A       CMPA   #$1A
BB9F: 73 C9       BEQ    $BB6A
BBA1: AB FF 89    LBSR   $BB2D
BBA4: 34 0D       CMPA   #$0D
BBA6: 63 1C       BNE    $BBC4
BBA8: 8B 24 26    INC    #$26,X
BBAB: 45 54 1D    LDY    #$1D,U
BBAE: 12 34 00    LDA    #$00,Y
BBB1: 13 34 02    LDB    #$02,Y
BBB4: 4A 01 3E    CMPD   #$013E
BBB7: 63 0B       BNE    $BBC4
BBB9: 40 3F FF    LDD    #$3FFF
BBBC: 58 34 02    STD    #$02,Y
BBBF: 10 20       LDA    #$20
BBC1: 3A 34 12    STA    #$12,Y
BBC4: 12 24 07    LDA    #$07,X
BBC7: 36 54 07    CMPA   #$07,U
BBCA: 73 0B       BEQ    $BBD7
BBCC: 41 24 2C    LDD    #$2C,X
BBCF: 58 54 14    STD    #$14,U
BBD2: 12 24 28    LDA    #$28,X
BBD5: 60 09       BRA    $BBE0
BBD7: 41 24 30    LDD    #$30,X
BBDA: 58 54 14    STD    #$14,U
BBDD: 12 24 29    LDA    #$29,X
BBE0: 3A 54 02    STA    #$02,U
BBE3: AB FE EC    LBSR   $BAD2
BBE6: 10 FF       LDA    #$FF
BBE8: 3A 54 03    STA    #$03,U
BBEB: 3A 54 35    STA    #$35,U
BBEE: 50 09 00    CMPU   #$0900
BBF1: 62 08       BCC    $BBFB
BBF3: 12 24 38    LDA    #$38,X
BBF6: 63 03       BNE    $BBFB
BBF8: 3A 54 35    STA    #$35,U
BBFB: 12 24 38    LDA    #$38,X
BBFE: 63 0F       BNE    $BC0F
BC00: 12 54 36    LDA    #$36,U
BC03: 1E 07 05 26 SUBA   $0526
BC07: 16 24 26    ADDA   #$26,X
BC0A: 3A 54 36    STA    #$36,U
BC0D: 60 2A       BRA    $BC39
BC0F: 12 24 26    LDA    #$26,X
BC12: 3A 54 36    STA    #$36,U
BC15: 73 18       BEQ    $BC2F
BC17: 11 03       LDB    #$03
BC19: 3B 54 3C    STB    #$3C,U
BC1C: 10 06       LDA    #$06
BC1E: 13 24 38    LDB    #$38,X
BC21: 35 04       CMPB   #$04
BC23: 62 05       BCC    $BC2A
BC25: 44 7C 57    LDY    #$7C57
BC28: 12 B1       LDA    B,Y
BC2A: AB 00 3E    LBSR   $BC6B
BC2D: 60 0A       BRA    $BC39
BC2F: 12 C4 B4    LDA    <$B4
BC32: 63 E8       BNE    $BC1C
BC34: 10 01       LDA    #$01
BC36: AB 00 32    LBSR   $BC6B
BC39: 12 54 07    LDA    #$07,U
BC3C: 63 14       BNE    $BC52
BC3E: 36 24 07    CMPA   #$07,X
BC41: 73 05       BEQ    $BC48
BC43: 41 24 2A    LDD    #$2A,X
BC46: 60 03       BRA    $BC4B
BC48: 41 24 2E    LDD    #$2E,X
BC4B: 83          COMA
BC4C: 84          COMB
BC4D: 54 00 01    ADDD   #$0001
BC50: 60 0D       BRA    $BC5F
BC52: 36 24 07    CMPA   #$07,X
BC55: 73 05       BEQ    $BC5C
BC57: 41 24 2A    LDD    #$2A,X
BC5A: 60 03       BRA    $BC5F
BC5C: 41 24 2E    LDD    #$2E,X
BC5F: 58 54 0B    STD    #$0B,U
BC62: 80          CLRA
BC63: 81          CLRB
BC64: 58 54 10    STD    #$10,U
BC67: 59 54 39    STX    #$39,U
BC6A: 8F          RTS
BC6B: 3A C4 B3    STA    <$B3
BC6E: 13 54 33    LDB    #$33,U
BC71: 35 04       CMPB   #$04
BC73: 72 50       BCS    $BCC5
BC75: 12 54 20    LDA    #$20,U
BC78: 1E C4 B3    SUBA   <$B3
BC7B: 3A 54 20    STA    #$20,U
BC7E: 61 53       BHI    $BCD3
BC80: 82 54 20    CLR    #$20,U
BC83: 12 54 33    LDA    #$33,U
BC86: 34 12       CMPA   #$12
BC88: 72 10       BCS    $BC9A
BC8A: 34 1A       CMPA   #$1A
BC8C: 73 0C       BEQ    $BC9A
BC8E: 12 24 28    LDA    #$28,X
BC91: 34 12       CMPA   #$12
BC93: 73 0C       BEQ    $BCA1
BC95: 8B 54 20    INC    #$20,U
BC98: 60 39       BRA    $BCD3
BC9A: 12 24 26    LDA    #$26,X
BC9D: 73 F6       BEQ    $BC95
BC9F: 60 0C       BRA    $BCAD
BCA1: 8B 54 01    INC    #$01,U
BCA4: AB 00 2D    LBSR   $BCD4
BCA7: 82 54 01    CLR    #$01,U
BCAA: AB 2D C7    LBSR   $EA74
BCAD: 40 30 03    LDD    #$3003
BCB0: 3B 54 3C    STB    #$3C,U
BCB3: 13 24 38    LDB    #$38,X
BCB6: 63 03       BNE    $BCBB
BCB8: 3A 54 01    STA    #$01,U
BCBB: 12 07 16 30 LDA    $1630
BCBF: 8C          DECA
BCC0: 11 01       LDB    #$01
BCC2: 68 2C B3    LBRA   $E978
BCC5: 0C 50       PUSHS  U,X
BCC7: 3E 10       EXG    A,B
BCC9: 42 7A B7    LDX    #$7AB7
BCCC: 13 A1       LDB    B,X
BCCE: AB 2C 9E    LBSR   $E96F
BCD1: 0E 50       PULLS  X,U
BCD3: 8F          RTS
BCD4: 0C 40       PUSHS  U
BCD6: 46 07 00    LDU    #$0700
BCD9: 11 07       LDB    #$07
BCDB: 12 54 00    LDA    #$00,U
BCDE: 73 05       BEQ    $BCE5
BCE0: 12 54 01    LDA    #$01,U
BCE3: 73 09       BEQ    $BCEE
BCE5: 0A 54 40    LEAU   #$40,U
BCE8: 8D          DECB
BCE9: 63 F0       BNE    $BCDB
BCEB: AB 2D 0E    LBSR   $E9FC
BCEE: 0E C0       PULLS  U,PC
BCF0: 41 24 0B    LDD    #$0B,X
BCF3: 75 03       BMI    $BCF8
BCF5: 8B C4 AC    INC    <$AC
BCF8: 8E 24 27    DEC    #$27,X
BCFB: 63 73       BNE    $BD70
BCFD: 60 1F       BRA    $BD1E
BCFF: 82 C4 AC    CLR    <$AC
BD02: 43 07 16 2E LDX    $162E
BD06: 12 24 02    LDA    #$02,X
BD09: 34 22       CMPA   #$22
BD0B: 73 E3       BEQ    $BCF0
BD0D: 34 24       CMPA   #$24
BD0F: 73 DF       BEQ    $BCF0
BD11: 8E 24 27    DEC    #$27,X
BD14: 63 5A       BNE    $BD70
BD16: 34 29       CMPA   #$29
BD18: 73 32       BEQ    $BD4C
BD1A: 34 1E       CMPA   #$1E
BD1C: 73 2E       BEQ    $BD4C
BD1E: 12 24 38    LDA    #$38,X
BD21: 63 09       BNE    $BD2C
BD23: 12 24 02    LDA    #$02,X
BD26: 34 14       CMPA   #$14
BD28: 63 1F       BNE    $BD49
BD2A: 60 1A       BRA    $BD46
BD2C: 34 12       CMPA   #$12
BD2E: 72 19       BCS    $BD49
BD30: 34 15       CMPA   #$15
BD32: 61 15       BHI    $BD49
BD34: 46 F6 B9    LDU    #jump_table_f6b9
BD37: 1C 12       SUBA   #$12
BD39: 9C          ASLA
BD3A: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=61]
BD3C: AB 2D 76    LBSR   $EAB5
BD3F: 60 08       BRA    $BD49
BD41: AB 2D 53    LBSR   $EA97
BD44: 60 03       BRA    $BD49
BD46: AB 2D 30    LBSR   $EA79
BD49: AB 2A 52    LBSR   $E79E
BD4C: 47 24 39    LDU    #$39,X
BD4F: 73 15       BEQ    $BD66
BD51: AB FE 22    LBSR   $BB76
BD54: 12 24 02    LDA    #$02,X
BD57: 34 29       CMPA   #$29
BD59: 63 15       BNE    $BD70
BD5B: 40 02 80    LDD    #$0280
BD5E: 58 24 14    STD    #$14,X
BD61: 82 24 38    CLR    #$38,X
BD64: 60 0A       BRA    $BD70
BD66: 12 24 22    LDA    #$22,X
BD69: 34 03       CMPA   #$03
BD6B: 73 03       BEQ    $BD70
BD6D: 82 24 22    CLR    #$22,X
BD70: 41 24 0B    LDD    #$0B,X
BD73: 73 25       BEQ    $BD9A
BD75: AB 0B 18    LBSR   $C890
BD78: 12 24 3B    LDA    #$3B,X
BD7B: 75 0D       BMI    $BD8A
BD7D: 41 24 0B    LDD    #$0B,X
BD80: 83          COMA
BD81: 84          COMB
BD82: 54 00 01    ADDD   #$0001
BD85: 58 24 0B    STD    #$0B,X
BD88: 60 10       BRA    $BD9A
BD8A: 12 C4 AC    LDA    <$AC
BD8D: 73 0B       BEQ    $BD9A
BD8F: 41 07 16 2A LDD    $162A
BD93: 4B 07 18 9E CMPD   $189E
BD97: 6A 00 27    LBCC   $BDC1
BD9A: 12 24 04    LDA    #$04,X
BD9D: 8C          DECA
BD9E: 36 24 05    CMPA   #$05,X
BDA1: 63 1D       BNE    $BDC0
BDA3: 12 24 22    LDA    #$22,X
BDA6: 34 03       CMPA   #$03
BDA8: 73 16       BEQ    $BDC0
BDAA: 8E 24 21    DEC    #$21,X
BDAD: 82 24 35    CLR    #$35,X
BDB0: AB 00 AE    LBSR   $BE61
BDB3: 10 10       LDA    #$10
BDB5: 3A 24 25    STA    #$25,X
BDB8: 12 24 01    LDA    #$01,X
BDBB: 63 03       BNE    $BDC0
BDBD: 82 24 3C    CLR    #$3C,X
BDC0: 8F          RTS
BDC1: AB 07 64    LBSR   $C528
BDC4: 68 FF D3    LBRA   $BD9A
BDC7: 12 24 25    LDA    #$25,X
BDCA: 63 05       BNE    $BDD1
BDCC: AB 00 BE    LBSR   $BE8D
BDCF: 60 03       BRA    $BDD4
BDD1: 8E 24 25    DEC    #$25,X
BDD4: 12 07 16 46 LDA    $1646
BDD8: 24 70       ANDA   #$70
BDDA: 63 07       BNE    $BDE3
BDDC: 43 07 16 2E LDX    $162E
BDE0: 82 24 21    CLR    #$21,X
BDE3: 8F          RTS
BDE4: 12 24 35    LDA    #$35,X
BDE7: 75 15       BMI    $BDFE
BDE9: 12 24 38    LDA    #$38,X
BDEC: 34 0E       CMPA   #$0E
BDEE: 63 0E       BNE    $BDFE
BDF0: 45 24 39    LDY    #$39,X
BDF3: 4D 34 39    CMPX   #$39,Y
BDF6: 63 06       BNE    $BDFE
BDF8: 82 24 38    CLR    #$38,X
BDFB: 68 00 2B    LBRA   $BE29
BDFE: 8F          RTS
BDFF: 45 54 39    LDY    #$39,U
BE02: 12 34 01    LDA    #$01,Y
BE05: 73 01       BEQ    $BE08
BE07: 8F          RTS
BE08: 12 54 35    LDA    #$35,U
BE0B: 75 0A       BMI    $BE17
BE0D: 51 34 39    CMPU   #$39,Y
BE10: 63 33       BNE    $BE45
BE12: 12 54 38    LDA    #$38,U
BE15: 60 03       BRA    $BE1A
BE17: 12 34 38    LDA    #$38,Y
BE1A: 34 0E       CMPA   #$0E
BE1C: 63 27       BNE    $BE45
BE1E: 4F 07 16 2E CMPY   $162E
BE22: 73 21       BEQ    $BE45
BE24: 12 34 3C    LDA    #$3C,Y
BE27: 63 1C       BNE    $BE45
BE29: 40 00 FF    LDD    #$00FF
BE2C: 58 34 02    STD    #$02,Y
BE2F: 3A 34 38    STA    #$38,Y
BE32: 3A 34 35    STA    #$35,Y
BE35: 13 34 33    LDB    #$33,Y
BE38: 35 04       CMPB   #$04
BE3A: 62 0A       BCC    $BE46
BE3C: 3A 34 21    STA    #$21,Y
BE3F: 3A 34 20    STA    #$20,Y
BE42: 3A 34 22    STA    #$22,Y
BE45: 8F          RTS
BE46: 1D 0E       SUBB   #$0E
BE48: 35 02       CMPB   #$02
BE4A: 61 06       BHI    $BE52
BE4C: 40 00 40    LDD    #$0040
BE4F: 58 34 21    STD    #$21,Y
BE52: 8F          RTS
BE53: 82 24 0B    CLR    #$0B,X
BE56: 82 24 0C    CLR    #$0C,X
BE59: 8F          RTS
BE5A: 82 24 10    CLR    #$10,X
BE5D: 82 24 11    CLR    #$11,X
BE60: 8F          RTS
BE61: 12 07 18 AB LDA    $18AB
BE65: 73 07       BEQ    $BE6E
BE67: 12 C4 D4    LDA    <$D4
BE6A: 8C          DECA
BE6B: 7B FF EC    LBEQ   $BE5A
BE6E: AB FF E2    LBSR   $BE53
BE71: 68 FF E6    LBRA   $BE5A
BE74: 3A 24 38    STA    #$38,X
BE77: 10 01       LDA    #$01
BE79: 3A 24 35    STA    #$35,X
BE7C: 8F          RTS
BE7D: 12 24 3C    LDA    #$3C,X
BE80: 34 03       CMPA   #$03
BE82: 63 08       BNE    $BE8C
BE84: 12 24 01    LDA    #$01,X
BE87: 63 03       BNE    $BE8C
BE89: 82 24 3C    CLR    #$3C,X
BE8C: 8F          RTS
BE8D: 43 07 16 2E LDX    $162E
BE91: AB FF 50    LBSR   $BDE4
BE94: AA E7       BSR    $BE7D
BE96: 40 00 00    LDD    #$0000
BE99: 58 24 39    STD    #$39,X
BE9C: 3A 24 1B    STA    #$1B,X
BE9F: AB FF BF    LBSR   $BE61
BEA2: 12 24 02    LDA    #$02,X
BEA5: 34 01       CMPA   #$01
BEA7: 63 08       BNE    $BEB1
BEA9: 12 07 16 47 LDA    $1647
BEAD: 24 0F       ANDA   #$0F
BEAF: 63 0B       BNE    $BEBC
BEB1: 82 24 02    CLR    #$02,X
BEB4: 10 FF       LDA    #$FF
BEB6: 3A 24 03    STA    #$03,X
BEB9: 82 24 22    CLR    #$22,X
BEBC: 8F          RTS
BEBD: 43 07 16 2E LDX    $162E
BEC1: AB FF 9D    LBSR   $BE61
BEC4: AB FF 1D    LBSR   $BDE4
BEC7: 12 07 16 47 LDA    $1647
BECB: 93          LSRA
BECC: 93          LSRA
BECD: 93          LSRA
BECE: 93          LSRA
BECF: 24 03       ANDA   #$03
BED1: 9C          ASLA
BED2: 46 F7 D7    LDU    #jump_table_f7d7
BED5: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=21]
BED7: 47 07 16 2E LDU    $162E
BEDB: 12 54 18    LDA    #$18,U
BEDE: 73 06       BEQ    $BEE6
BEE0: 44 F6 BF    LDY    #jump_table_f6bf
BEE3: 9C          ASLA
BEE4: A8 B8       JMP    [A,Y]	; [indirect_jump] [nb_entries=58]
BEE6: 12 54 22    LDA    #$22,U
BEE9: 34 01       CMPA   #$01
BEEB: 63 16       BNE    $BF03
BEED: 12 54 23    LDA    #$23,U
BEF0: 9C          ASLA
BEF1: 42 F7 23    LDX    #jump_table_f723
BEF4: 43 A0       LDX    A,X
BEF6: 12 54 24    LDA    #$24,U
BEF9: 8B 54 24    INC    #$24,U
BEFC: 9C          ASLA
BEFD: 43 A0       LDX    A,X
BEFF: 73 02       BEQ    $BF03
BF01: A8 26       JMP    ,X		; [direct_jump] [nb_entries=111]
BF03: 82 54 24    CLR    #$24,U
BF06: 10 01       LDA    #$01
BF08: 3A 54 22    STA    #$22,U
BF0B: 12 07 18 F9 LDA    $18F9
BF0F: 24 07       ANDA   #$07
BF11: 3A 54 23    STA    #$23,U
BF14: 60 C1       BRA    $BED7
BF16: 43 07 16 2E LDX    $162E
BF1A: AB FF 44    LBSR   $BE61
BF1D: 12 07 16 47 LDA    $1647
BF21: 93          LSRA
BF22: 93          LSRA
BF23: 93          LSRA
BF24: 93          LSRA
BF25: 24 03       ANDA   #$03
BF27: 9C          ASLA
BF28: 46 F7 DF    LDU    #jump_table_f7df
BF2B: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=17]
BF2D: 47 07 16 2E LDU    $162E
BF31: 12 54 22    LDA    #$22,U
BF34: 34 02       CMPA   #$02
BF36: 63 16       BNE    $BF4E
BF38: 12 54 23    LDA    #$23,U
BF3B: 9C          ASLA
BF3C: 42 F7 73    LDX    #jump_table_f773
BF3F: 43 A0       LDX    A,X
BF41: 12 54 24    LDA    #$24,U
BF44: 8B 54 24    INC    #$24,U
BF47: 9C          ASLA
BF48: 43 A0       LDX    A,X
BF4A: 73 02       BEQ    $BF4E
BF4C: A8 26       JMP    ,X		; [direct_jump] [nb_entries=71]	
BF4E: 40 00 00    LDD    #$0000
BF51: 58 54 39    STD    #$39,U
BF54: 82 54 24    CLR    #$24,U
BF57: 10 02       LDA    #$02
BF59: 3A 54 22    STA    #$22,U
BF5C: 12 07 18 F9 LDA    $18F9
BF60: 24 07       ANDA   #$07
BF62: 3A 54 23    STA    #$23,U
BF65: 60 C6       BRA    $BF2D
BF67: 43 07 16 2E LDX    $162E
BF6B: AB FE 76    LBSR   $BDE4
BF6E: AB FE F0    LBSR   $BE61
BF71: 10 03       LDA    #$03
BF73: 3A 24 22    STA    #$22,X
BF76: 10 02       LDA    #$02
BF78: 3A 24 21    STA    #$21,X
BF7B: 12 07 16 46 LDA    $1646
BF7F: 24 03       ANDA   #$03
BF81: 9C          ASLA
BF82: 46 F7 B3    LDU    #jump_table_f7b3
BF85: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=39]
BF87: 40 FF 00    LDD    #$FF00
BF8A: 58 24 0B    STD    #$0B,X
BF8D: AB FE CA    LBSR   $BE5A
BF90: 8F          RTS
BF91: 10 01       LDA    #$01
BF93: AB FE DE    LBSR   $BE74
BF96: 10 04       LDA    #$04
BF98: 3A 24 20    STA    #$20,X
BF9B: 10 10       LDA    #$10
BF9D: 3A 24 02    STA    #$02,X
BFA0: 10 FF       LDA    #$FF
BFA2: 3A 24 03    STA    #$03,X
BFA5: 82 24 27    CLR    #$27,X
BFA8: 8F          RTS
BFA9: 43 07 16 2E LDX    $162E
BFAD: 46 7C F7    LDU    #$7CF7
BFB0: AB 00 96    LBSR   $C049
BFB3: 10 05       LDA    #$05
BFB5: 3A 24 20    STA    #$20,X
BFB8: 10 01       LDA    #$01
BFBA: 3A 24 35    STA    #$35,X
BFBD: 40 03 10    LDD    #$0310
BFC0: 58 24 14    STD    #$14,X
BFC3: 12 24 07    LDA    #$07,X
BFC6: 28 01       BITA   #$01
BFC8: 63 03       BNE    $BFCD
BFCA: 68 00 16    LBRA   $BFE3
BFCD: 45 24 08    LDY    #$08,X
BFD0: 10 10       LDA    #$10
BFD2: 86          NEGA
BFD3: 09 B0       LEAY   A,Y
BFD5: 4E 00 92    CMPY   #$0092
BFD8: 72 03       BCS    $BFDD
BFDA: 68 FF AA    LBRA   $BF87
BFDD: AB FE 73    LBSR   $BE53
BFE0: 68 FE 77    LBRA   $BE5A
BFE3: 40 01 00    LDD    #$0100
BFE6: 58 24 0B    STD    #$0B,X
BFE9: AB FE 6E    LBSR   $BE5A
BFEC: 8F          RTS
BFED: 10 02       LDA    #$02
BFEF: AB FE 82    LBSR   $BE74
BFF2: 10 06       LDA    #$06
BFF4: 3A 24 20    STA    #$20,X
BFF7: 10 11       LDA    #$11
BFF9: 3A 24 02    STA    #$02,X
BFFC: 10 FF       LDA    #$FF
BFFE: 3A 24 03    STA    #$03,X
C001: 82 24 27    CLR    #$27,X
C004: 8F          RTS
C005: 43 07 16 2E LDX    $162E
C009: 46 7D 03    LDU    #$7D03
C00C: AB 00 3A    LBSR   $C049
C00F: 10 07       LDA    #$07
C011: 3A 24 20    STA    #$20,X
C014: 10 01       LDA    #$01
C016: 3A 24 35    STA    #$35,X
C019: 40 03 10    LDD    #$0310
C01C: 58 24 14    STD    #$14,X
C01F: 12 24 07    LDA    #$07,X
C022: 28 01       BITA   #$01
C024: 63 03       BNE    $C029
C026: 68 FF BA    LBRA   $BFE3
C029: 45 24 08    LDY    #$08,X
C02C: 10 10       LDA    #$10
C02E: 86          NEGA
C02F: 09 B0       LEAY   A,Y
C031: 4E 00 92    CMPY   #$0092
C034: 72 A7       BCS    $BFDD
C036: 68 FF 4E    LBRA   $BF87
C039: 43 07 16 2E LDX    $162E
C03D: 82 24 27    CLR    #$27,X
C040: 82 24 22    CLR    #$22,X
C043: 82 24 20    CLR    #$20,X
C046: 68 FE 0A    LBRA   $BE53
C049: 09 24 26    LEAY   #$26,X
C04C: 10 06       LDA    #$06
C04E: 3A C4 AA    STA    <$AA
C051: 41 51       LDD    ,U++
C053: 58 31       STD    ,Y++
C055: 8E C4 AA    DEC    <$AA
C058: 63 F7       BNE    $C051
C05A: 8F          RTS
C05B: AB 27 40    LBSR   $E79E
C05E: 41 24 39    LDD    #$39,X
C061: 63 29       BNE    $C08C
C063: AB A1 33    LBSR   $6199
C066: 41 24 39    LDD    #$39,X
C069: 73 21       BEQ    $C08C
C06B: 47 24 39    LDU    #$39,X
C06E: 12 54 18    LDA    #$18,U
C071: 3A 24 18    STA    #$18,X
C074: 82 54 00    CLR    #$00,U
C077: 44 F8 1F    LDY    #$F81F
C07A: 9C          ASLA
C07B: 47 B0       LDU    A,Y
C07D: 44 04 DE    LDY    #$04DE
C080: 12 07 16 30 LDA    $1630
C084: 9C          ASLA
C085: 5B B0       STU    A,Y
C087: AB 2A 44    LBSR   $EACE
C08A: 60 01       BRA    $C08D
C08C: 8F          RTS
C08D: 10 03       LDA    #$03
C08F: 3A 24 20    STA    #$20,X
C092: 10 FF       LDA    #$FF
C094: 3A 24 03    STA    #$03,X
C097: 12 24 18    LDA    #$18,X
C09A: 63 02       BNE    $C09E
C09C: 10 03       LDA    #$03
C09E: 14 34       ADDA   #$34
C0A0: 3A 24 02    STA    #$02,X
C0A3: 82 24 35    CLR    #$35,X
C0A6: 8B C4 AA    INC    <$AA
C0A9: 8F          RTS
C0AA: 43 07 16 2E LDX    $162E
C0AE: 10 08       LDA    #$08
C0B0: AB FD C1    LBSR   $BE74
C0B3: 82 C4 AA    CLR    <$AA
C0B6: AB FF A2    LBSR   $C05B
C0B9: 12 C4 AA    LDA    <$AA
C0BC: 73 01       BEQ    $C0BF
C0BE: 8F          RTS
C0BF: 10 17       LDA    #$17
C0C1: 3A 24 02    STA    #$02,X
C0C4: 46 7C C7    LDU    #$7CC7
C0C7: AB FF 7F    LBSR   $C049
C0CA: 68 01 F0    LBRA   $C2BD
C0CD: 43 07 16 2E LDX    $162E
C0D1: 10 12       LDA    #$12
C0D3: AB FD 9E    LBSR   $BE74
C0D6: 82 C4 AA    CLR    <$AA
C0D9: AB FF 7F    LBSR   $C05B
C0DC: 12 C4 AA    LDA    <$AA
C0DF: 73 01       BEQ    $C0E2
C0E1: 8F          RTS
C0E2: 10 13       LDA    #$13
C0E4: 3A 24 02    STA    #$02,X
C0E7: 46 7C 5B    LDU    #$7C5B
C0EA: AB FF 5C    LBSR   $C049
C0ED: 68 01 CD    LBRA   $C2BD
C0F0: 43 07 16 2E LDX    $162E
C0F4: 10 15       LDA    #$15
C0F6: AB FD 7B    LBSR   $BE74
C0F9: 82 C4 AA    CLR    <$AA
C0FC: AB FF 5C    LBSR   $C05B
C0FF: 12 C4 AA    LDA    <$AA
C102: 73 01       BEQ    $C105
C104: 8F          RTS
C105: 47 24 39    LDU    #$39,X
C108: 73 0E       BEQ    $C118
C10A: 10 14       LDA    #$14
C10C: 3A 24 02    STA    #$02,X
C10F: 46 7C 67    LDU    #$7C67
C112: AB FF 34    LBSR   $C049
C115: 68 01 A5    LBRA   $C2BD
C118: 10 13       LDA    #$13
C11A: AB FD 57    LBSR   $BE74
C11D: 10 13       LDA    #$13
C11F: 3A 24 02    STA    #$02,X
C122: 46 7C 67    LDU    #$7C67
C125: AB FF 21    LBSR   $C049
C128: 68 01 92    LBRA   $C2BD
C12B: 43 07 16 2E LDX    $162E
C12F: 12 24 22    LDA    #$22,X
C132: 34 01       CMPA   #$01
C134: 73 0D       BEQ    $C143
C136: 80          CLRA
C137: 81          CLRB
C138: 58 24 39    STD    #$39,X
C13B: 3A 24 24    STA    #$24,X
C13E: 10 01       LDA    #$01
C140: 3A 24 22    STA    #$22,X
C143: 12 24 24    LDA    #$24,X
C146: 8B 24 24    INC    #$24,X
C149: 46 F7 1B    LDU    #jump_table_f71b
C14C: 9C          ASLA
C14D: 47 D0       LDU    A,U
C14F: 73 E5       BEQ    $C136
C151: A8 56       JMP    ,U	; [direct_jump] [nb_entries=12]

C153: 43 07 16 2E LDX    $162E
C157: 10 00       LDA    #$00
C159: AB FD 18    LBSR   $BE74
C15C: 82 C4 AA    CLR    <$AA
C15F: AB FE F9    LBSR   $C05B
C162: 12 C4 AA    LDA    <$AA
C165: 73 01       BEQ    $C168
C167: 8F          RTS
C168: 47 24 39    LDU    #$39,X
C16B: 73 11       BEQ    $C17E
C16D: 10 14       LDA    #$14
C16F: 3A 24 02    STA    #$02,X
C172: 82 24 22    CLR    #$22,X
C175: 46 7D 87    LDU    #$7D87
C178: AB FE CE    LBSR   $C049
C17B: 68 01 3F    LBRA   $C2BD
C17E: 10 14       LDA    #$14
C180: AB FC F1    LBSR   $BE74
C183: 10 13       LDA    #$13
C185: 3A 24 02    STA    #$02,X
C188: 46 7C 73    LDU    #$7C73
C18B: AB FE BB    LBSR   $C049
C18E: 68 01 2C    LBRA   $C2BD
C191: 43 07 16 2E LDX    $162E
C195: 10 14       LDA    #$14
C197: AB FC DA    LBSR   $BE74
C19A: 10 13       LDA    #$13
C19C: 3A 24 02    STA    #$02,X
C19F: 46 7C 7F    LDU    #$7C7F
C1A2: AB FE A4    LBSR   $C049
C1A5: 68 01 15    LBRA   $C2BD
C1A8: 43 07 16 2E LDX    $162E
C1AC: 10 14       LDA    #$14
C1AE: AB FC C3    LBSR   $BE74
C1B1: 10 13       LDA    #$13
C1B3: 3A 24 02    STA    #$02,X
C1B6: 46 7C 8B    LDU    #$7C8B
C1B9: AB FE 8D    LBSR   $C049
C1BC: 68 00 FE    LBRA   $C2BD
C1BF: 43 07 16 2E LDX    $162E
C1C3: 10 04       LDA    #$04
C1C5: AB FC AC    LBSR   $BE74
C1C8: 82 C4 AA    CLR    <$AA
C1CB: AB FE 8D    LBSR   $C05B
C1CE: 12 C4 AA    LDA    <$AA
C1D1: 73 01       BEQ    $C1D4
C1D3: 8F          RTS
C1D4: 10 13       LDA    #$13
C1D6: 3A 24 02    STA    #$02,X
C1D9: 46 7C 97    LDU    #$7C97
C1DC: AB FE 6A    LBSR   $C049
C1DF: 68 00 DB    LBRA   $C2BD
C1E2: 43 07 16 2E LDX    $162E
C1E6: 10 05       LDA    #$05
C1E8: AB FC 89    LBSR   $BE74
C1EB: 10 14       LDA    #$14
C1ED: 3A 24 02    STA    #$02,X
C1F0: 46 7C A3    LDU    #$7CA3
C1F3: AB FE 53    LBSR   $C049
C1F6: 68 00 C4    LBRA   $C2BD
C1F9: 43 07 16 2E LDX    $162E
C1FD: 10 09       LDA    #$09
C1FF: AB FC 72    LBSR   $BE74
C202: 10 18       LDA    #$18
C204: 3A 24 02    STA    #$02,X
C207: 46 7C D3    LDU    #$7CD3
C20A: AB FE 3C    LBSR   $C049
C20D: 68 00 AD    LBRA   $C2BD
C210: 43 07 16 2E LDX    $162E
C214: 10 06       LDA    #$06
C216: AB FC 5B    LBSR   $BE74
C219: 10 15       LDA    #$15
C21B: 3A 24 02    STA    #$02,X
C21E: 46 7C AF    LDU    #$7CAF
C221: AB FE 25    LBSR   $C049
C224: 68 00 96    LBRA   $C2BD
C227: 43 07 16 2E LDX    $162E
C22B: 10 07       LDA    #$07
C22D: AB FC 44    LBSR   $BE74
C230: 10 16       LDA    #$16
C232: 3A 24 02    STA    #$02,X
C235: 46 7C BB    LDU    #$7CBB
C238: AB FE 0E    LBSR   $C049
C23B: 68 00 7F    LBRA   $C2BD
C23E: 43 07 16 2E LDX    $162E
C242: 10 0A       LDA    #$0A
C244: AB FC 2D    LBSR   $BE74
C247: 10 19       LDA    #$19
C249: 3A 24 02    STA    #$02,X
C24C: 46 7C DF    LDU    #$7CDF
C24F: AB FD F7    LBSR   $C049
C252: 68 00 68    LBRA   $C2BD
C255: 43 07 16 2E LDX    $162E
C259: 10 11       LDA    #$11
C25B: AB FC 16    LBSR   $BE74
C25E: 10 2E       LDA    #$2E
C260: 3A 24 02    STA    #$02,X
C263: 46 7C EB    LDU    #$7CEB
C266: AB FD E0    LBSR   $C049
C269: AB 25 32    LBSR   $E79E
C26C: 47 24 39    LDU    #$39,X
C26F: 73 9F       BEQ    $C210
C271: 12 54 33    LDA    #$33,U
C274: 44 7D EB    LDY    #$7DEB
C277: 12 B0       LDA    A,Y
C279: 34 20       CMPA   #$20
C27B: 6A FF 92    LBCC   $C210
C27E: 12 24 07    LDA    #$07,X
C281: 73 08       BEQ    $C28B
C283: 41 24 08    LDD    #$08,X
C286: 56 00 10    SUBD   #$0010
C289: 60 06       BRA    $C291
C28B: 41 24 08    LDD    #$08,X
C28E: 54 00 10    ADDD   #$0010
C291: 58 C4 AD    STD    <$AD
C294: 0C 50       PUSHS  U,X
C296: 45 C4 AD    LDY    <$AD
C299: 47 24 0D    LDU    #$0D,X
C29C: AB 06 F8    LBSR   $C997
C29F: 0E 50       PULLS  X,U
C2A1: 12 07 16 31 LDA    $1631
C2A5: 7B FF 68    LBEQ   $C210
C2A8: 41 C4 AD    LDD    <$AD
C2AB: 58 54 08    STD    #$08,U
C2AE: 41 24 0D    LDD    #$0D,X
C2B1: 58 54 0D    STD    #$0D,U
C2B4: 47 24 39    LDU    #$39,X
C2B7: AB F8 BC    LBSR   $BB76
C2BA: 68 00 00    LBRA   $C2BD
C2BD: 10 02       LDA    #$02
C2BF: 3A 24 21    STA    #$21,X
C2C2: 10 FF       LDA    #$FF
C2C4: 3A 24 03    STA    #$03,X
C2C7: AB FB 89    LBSR   $BE53
C2CA: AB FB 8D    LBSR   $BE5A
C2CD: 8F          RTS
C2CE: 43 07 16 2E LDX    $162E
C2D2: 12 24 22    LDA    #$22,X
C2D5: 34 04       CMPA   #$04
C2D7: 73 0D       BEQ    $C2E6
C2D9: 80          CLRA
C2DA: 81          CLRB
C2DB: 58 24 39    STD    #$39,X
C2DE: 3A 24 24    STA    #$24,X
C2E1: 10 04       LDA    #$04
C2E3: 3A 24 22    STA    #$22,X
C2E6: 12 24 24    LDA    #$24,X
C2E9: 8B 24 24    INC    #$24,X
C2EC: 46 F7 83    LDU    #jump_table_f783
C2EF: 9C          ASLA
C2F0: 47 D0       LDU    A,U
C2F2: 73 E5       BEQ    $C2D9
C2F4: A8 56       JMP    ,U		; [direct_jump] [nb_entries=7]
C2F6: AB FA EB    LBSR   $BDE4
C2F9: 10 03       LDA    #$03
C2FB: AB FB 76    LBSR   $BE74
C2FE: 10 12       LDA    #$12
C300: 3A 24 02    STA    #$02,X
C303: 46 7D 0F    LDU    #$7D0F
C306: AB FD 40    LBSR   $C049
C309: 12 07 16 37 LDA    $1637
C30D: 7B FF AD    LBEQ   $C2BD
C310: 12 C4 D4    LDA    <$D4
C313: 34 09       CMPA   #$09
C315: 7B FF A5    LBEQ   $C2BD
C318: 12 24 01    LDA    #$01,X
C31B: 6B FF 9F    LBNE   $C2BD
C31E: 10 01       LDA    #$01
C320: 3A 24 3C    STA    #$3C,X
C323: 68 FF 97    LBRA   $C2BD
C326: AB FA BB    LBSR   $BDE4
C329: 10 16       LDA    #$16
C32B: AB FB 46    LBSR   $BE74
C32E: 10 3D       LDA    #$3D
C330: 3A 24 02    STA    #$02,X
C333: 46 7D 1B    LDU    #$7D1B
C336: AB FD 10    LBSR   $C049
C339: 12 07 16 37 LDA    $1637
C33D: 7B FF 7D    LBEQ   $C2BD
C340: 12 C4 D4    LDA    <$D4
C343: 34 09       CMPA   #$09
C345: 7B FF 75    LBEQ   $C2BD
C348: 12 24 01    LDA    #$01,X
C34B: 6B FF 6F    LBNE   $C2BD
C34E: 10 01       LDA    #$01
C350: 3A 24 3C    STA    #$3C,X
C353: 68 FF 67    LBRA   $C2BD
C356: 43 07 16 2E LDX    $162E
C35A: 10 0B       LDA    #$0B
C35C: AB FB 15    LBSR   $BE74
C35F: AB 24 3C    LBSR   $E79E
C362: 12 24 39    LDA    #$39,X
C365: 63 12       BNE    $C379
C367: 10 00       LDA    #$00
C369: 3A 24 38    STA    #$38,X
C36C: AB 24 2F    LBSR   $E79E
C36F: 47 24 39    LDU    #$39,X
C372: 63 13       BNE    $C387
C374: 10 0B       LDA    #$0B
C376: 3A 24 38    STA    #$38,X
C379: 10 1A       LDA    #$1A
C37B: 3A 24 02    STA    #$02,X
C37E: 46 7D 27    LDU    #$7D27
C381: AB FC C5    LBSR   $C049
C384: 68 FF 36    LBRA   $C2BD
C387: 82 24 22    CLR    #$22,X
C38A: 47 24 39    LDU    #$39,X
C38D: 41 54 0D    LDD    #$0D,U
C390: 4B 24 0D    CMPD   #$0D,X
C393: 61 04       BHI    $C399
C395: 10 34       LDA    #$34
C397: 60 02       BRA    $C39B
C399: 10 20       LDA    #$20
C39B: 3A 24 02    STA    #$02,X
C39E: 46 7D 7B    LDU    #$7D7B
C3A1: AB FC A5    LBSR   $C049
C3A4: 68 FF 16    LBRA   $C2BD
C3A7: 43 07 16 2E LDX    $162E
C3AB: 10 0C       LDA    #$0C
C3AD: AB FA C4    LBSR   $BE74
C3B0: 10 1B       LDA    #$1B
C3B2: 3A 24 02    STA    #$02,X
C3B5: 46 7D 33    LDU    #$7D33
C3B8: AB FC 8E    LBSR   $C049
C3BB: 68 FE FF    LBRA   $C2BD
C3BE: 43 07 16 2E LDX    $162E
C3C2: 10 0D       LDA    #$0D
C3C4: AB FA AD    LBSR   $BE74
C3C7: 10 1C       LDA    #$1C
C3C9: 3A 24 02    STA    #$02,X
C3CC: 46 7D 3F    LDU    #$7D3F
C3CF: AB FC 77    LBSR   $C049
C3D2: 68 FE E8    LBRA   $C2BD
C3D5: 43 07 16 2E LDX    $162E
C3D9: 10 0E       LDA    #$0E
C3DB: AB FA 96    LBSR   $BE74
C3DE: 47 24 39    LDU    #$39,X
C3E1: 63 12       BNE    $C3F5
C3E3: AB 23 B8    LBSR   $E79E
C3E6: 47 24 39    LDU    #$39,X
C3E9: 63 0A       BNE    $C3F5
C3EB: 8B 07 18 F9 INC    $18F9
C3EF: 82 24 22    CLR    #$22,X
C3F2: 68 FB 21    LBRA   $BF16
C3F5: 12 54 33    LDA    #$33,U
C3F8: 44 7D EB    LDY    #$7DEB
C3FB: 12 B0       LDA    A,Y
C3FD: 34 21       CMPA   #$21
C3FF: 62 EA       BCC    $C3EB
C401: 12 24 07    LDA    #$07,X
C404: 73 08       BEQ    $C40E
C406: 41 24 08    LDD    #$08,X
C409: 56 00 10    SUBD   #$0010
C40C: 60 06       BRA    $C414
C40E: 41 24 08    LDD    #$08,X
C411: 54 00 10    ADDD   #$0010
C414: 58 C4 AD    STD    <$AD
C417: 0C 50       PUSHS  U,X
C419: 45 C4 AD    LDY    <$AD
C41C: 47 24 0D    LDU    #$0D,X
C41F: AB 05 75    LBSR   $C997
C422: 0E 50       PULLS  X,U
C424: 12 07 16 31 LDA    $1631
C428: 63 0A       BNE    $C434
C42A: 8B 07 18 F9 INC    $18F9
C42E: 82 24 22    CLR    #$22,X
C431: 68 FA E2    LBRA   $BF16
C434: 41 C4 AD    LDD    <$AD
C437: 58 54 08    STD    #$08,U
C43A: 41 24 0D    LDD    #$0D,X
C43D: 58 54 0D    STD    #$0D,U
C440: 12 54 07    LDA    #$07,U
C443: 36 24 07    CMPA   #$07,X
C446: 63 05       BNE    $C44D
C448: 2C 01       EORA   #$01
C44A: 3A 54 07    STA    #$07,U
C44D: 40 00 00    LDD    #$0000
C450: 58 54 12    STD    #$12,U
C453: 58 54 14    STD    #$14,U
C456: 10 1D       LDA    #$1D
C458: 3A 24 02    STA    #$02,X
C45B: 46 7D 4B    LDU    #$7D4B
C45E: AB FB E8    LBSR   $C049
C461: 47 24 39    LDU    #$39,X
C464: AB F7 0F    LBSR   $BB76
C467: 68 FE 53    LBRA   $C2BD
C46A: 43 07 16 2E LDX    $162E
C46E: 10 0E       LDA    #$0E
C470: 3A 24 38    STA    #$38,X
C473: 10 03       LDA    #$03
C475: 3A 24 22    STA    #$22,X
C478: 10 02       LDA    #$02
C47A: 3A 24 21    STA    #$21,X
C47D: 46 7D 4B    LDU    #$7D4B
C480: AB FB C6    LBSR   $C049
C483: 47 24 39    LDU    #$39,X
C486: AB F6 ED    LBSR   $BB76
C489: 46 7D 57    LDU    #$7D57
C48C: AB FB BA    LBSR   $C049
C48F: 10 29       LDA    #$29
C491: 3A 24 02    STA    #$02,X
C494: 10 FF       LDA    #$FF
C496: 3A 24 03    STA    #$03,X
C499: 10 05       LDA    #$05
C49B: 3A 24 20    STA    #$20,X
C49E: 10 01       LDA    #$01
C4A0: 3A 24 35    STA    #$35,X
C4A3: 8F          RTS
C4A4: 43 07 16 2E LDX    $162E
C4A8: 10 0F       LDA    #$0F
C4AA: AB F9 C7    LBSR   $BE74
C4AD: 10 1E       LDA    #$1E
C4AF: 3A 24 02    STA    #$02,X
C4B2: 46 7D 63    LDU    #$7D63
C4B5: AB FB 91    LBSR   $C049
C4B8: 68 FE 02    LBRA   $C2BD
C4BB: 43 07 16 2E LDX    $162E
C4BF: 10 10       LDA    #$10
C4C1: AB F9 B0    LBSR   $BE74
C4C4: 10 1F       LDA    #$1F
C4C6: 3A 24 02    STA    #$02,X
C4C9: 46 7D 6F    LDU    #$7D6F
C4CC: AB FB 7A    LBSR   $C049
C4CF: 68 FD EB    LBRA   $C2BD
C4D2: 43 07 16 2E LDX    $162E
C4D6: 82 24 22    CLR    #$22,X
C4D9: AB F9 08    LBSR   $BDE4
C4DC: AB F9 7B    LBSR   $BE5A
C4DF: 12 24 02    LDA    #$02,X
C4E2: 34 38       CMPA   #$38
C4E4: 73 0A       BEQ    $C4F0
C4E6: 10 38       LDA    #$38
C4E8: 3A 24 02    STA    #$02,X
C4EB: 10 FF       LDA    #$FF
C4ED: 3A 24 03    STA    #$03,X
C4F0: 46 7D BB    LDU    #$7DBB
C4F3: 12 24 37    LDA    #$37,X
C4F6: 9C          ASLA
C4F7: 41 D0       LDD    A,U
C4F9: 9D          ASLB
C4FA: A0          ROLA
C4FB: 58 24 0B    STD    #$0B,X
C4FE: 82 24 07    CLR    #$07,X
C501: AB 03 8C    LBSR   $C890
C504: 82 07 16 31 CLR    $1631
C508: AB 03 75    LBSR   $C880
C50B: 41 24 0B    LDD    #$0B,X
C50E: 99          ASRA
C50F: 97          RORB
C510: 58 24 0B    STD    #$0B,X
C513: 12 07 16 31 LDA    $1631
C517: 63 0A       BNE    $C523
C519: 41 07 16 2A LDD    $162A
C51D: 4B 07 18 9E CMPD   $189E
C521: 62 05       BCC    $C528
C523: 8F          RTS
C524: AB F9 2C    LBSR   $BE53
C527: 8F          RTS
C528: 12 07 16 37 LDA    $1637
C52C: 73 F6       BEQ    $C524
C52E: 12 07 16 56 LDA    $1656
C532: 63 06       BNE    $C53A
C534: 12 07 05 41 LDA    $0541
C538: 63 EA       BNE    $C524
C53A: 12 07 16 30 LDA    $1630
C53E: 8C          DECA
C53F: 9C          ASLA
C540: 9C          ASLA
C541: 9C          ASLA
C542: 46 7D 93    LDU    #$7D93
C545: 0A D0       LEAU   A,U
C547: 45 51       LDY    ,U++
C549: 4E FF FF    CMPY   #$FFFF
C54C: 73 0F       BEQ    $C55D
C54E: 12 34 00    LDA    #$00,Y
C551: 73 F4       BEQ    $C547
C553: 41 34 08    LDD    #$08,Y
C556: 4A 00 92    CMPD   #$0092
C559: 72 C9       BCS    $C524
C55B: 60 EA       BRA    $C547
C55D: 10 01       LDA    #$01
C55F: 3A 07 16 4A STA    $164A
C563: 40 01 00    LDD    #$0100
C566: 58 24 0B    STD    #$0B,X
C569: 60 B8       BRA    $C523
C56B: 43 07 16 2E LDX    $162E
C56F: 82 24 22    CLR    #$22,X
C572: AB F8 6F    LBSR   $BDE4
C575: AB F8 E2    LBSR   $BE5A
C578: 12 24 02    LDA    #$02,X
C57B: 34 38       CMPA   #$38
C57D: 73 0A       BEQ    $C589
C57F: 10 38       LDA    #$38
C581: 3A 24 02    STA    #$02,X
C584: 10 FF       LDA    #$FF
C586: 3A 24 03    STA    #$03,X
C589: 46 7D BB    LDU    #$7DBB
C58C: 12 24 37    LDA    #$37,X
C58F: 9C          ASLA
C590: 41 D0       LDD    A,U
C592: 9D          ASLB
C593: A0          ROLA
C594: 83          COMA
C595: 84          COMB
C596: 54 00 01    ADDD   #$0001
C599: 58 24 0B    STD    #$0B,X
C59C: 10 01       LDA    #$01
C59E: 3A 24 07    STA    #$07,X
C5A1: AB 02 EC    LBSR   $C890
C5A4: 82 07 16 31 CLR    $1631
C5A8: AB 02 D5    LBSR   $C880
C5AB: 41 24 0B    LDD    #$0B,X
C5AE: 99          ASRA
C5AF: 97          RORB
C5B0: 58 24 0B    STD    #$0B,X
C5B3: 12 07 16 31 LDA    $1631
C5B7: 63 09       BNE    $C5C2
C5B9: 41 07 16 2A LDD    $162A
C5BD: 4A 00 90    CMPD   #$0090
C5C0: 72 05       BCS    $C5C7
C5C2: 8F          RTS
C5C3: AB F8 8D    LBSR   $BE53
C5C6: 8F          RTS
C5C7: 12 07 16 37 LDA    $1637
C5CB: 73 F6       BEQ    $C5C3
C5CD: 12 07 16 30 LDA    $1630
C5D1: 8C          DECA
C5D2: 9C          ASLA
C5D3: 9C          ASLA
C5D4: 9C          ASLA
C5D5: 46 7D 93    LDU    #$7D93
C5D8: 0A D0       LEAU   A,U
C5DA: 45 51       LDY    ,U++
C5DC: 4E FF FF    CMPY   #$FFFF
C5DF: 73 0F       BEQ    $C5F0
C5E1: 12 34 00    LDA    #$00,Y
C5E4: 73 F4       BEQ    $C5DA
C5E6: 41 34 08    LDD    #$08,Y
C5E9: 4A 01 6E    CMPD   #$016E
C5EC: 62 D5       BCC    $C5C3
C5EE: 60 EA       BRA    $C5DA
C5F0: 12 07 16 4F LDA    $164F
C5F4: 73 08       BEQ    $C5FE
C5F6: 12 07 16 1F LDA    $161F
C5FA: 73 C7       BEQ    $C5C3
C5FC: 60 06       BRA    $C604
C5FE: 12 07 16 1E LDA    $161E
C602: 73 BF       BEQ    $C5C3
C604: 10 02       LDA    #$02
C606: 3A 07 16 4A STA    $164A
C60A: 41 24 08    LDD    #$08,X
C60D: 56 00 01    SUBD   #$0001
C610: 58 24 08    STD    #$08,X
C613: 60 AE       BRA    $C5C3
C615: 12 24 02    LDA    #$02,X
C618: 34 39       CMPA   #$39
C61A: 73 0A       BEQ    $C626
C61C: 10 39       LDA    #$39
C61E: 3A 24 02    STA    #$02,X
C621: 10 FF       LDA    #$FF
C623: 3A 24 03    STA    #$03,X
C626: 8F          RTS
C627: 43 07 16 2E LDX    $162E
C62B: 82 24 22    CLR    #$22,X
C62E: AB F7 B3    LBSR   $BDE4
C631: AB F8 1F    LBSR   $BE53
C634: AB FF DE    LBSR   $C615
C637: 46 7D C7    LDU    #$7DC7
C63A: 12 24 37    LDA    #$37,X
C63D: 9C          ASLA
C63E: 41 D0       LDD    A,U
C640: 9D          ASLB
C641: A0          ROLA
C642: 58 24 10    STD    #$10,X
C645: AB 02 48    LBSR   $C890
C648: 82 07 16 31 CLR    $1631
C64C: AB 02 31    LBSR   $C880
C64F: 41 24 10    LDD    #$10,X
C652: 99          ASRA
C653: 97          RORB
C654: 58 24 10    STD    #$10,X
C657: 12 07 16 31 LDA    $1631
C65B: 63 09       BNE    $C666
C65D: 41 07 16 44 LDD    $1644
C661: 4A 00 AE    CMPD   #$00AE
C664: 62 01       BCC    $C667
C666: 8F          RTS
C667: AB F7 F0    LBSR   $BE5A
C66A: 8F          RTS
C66B: 43 07 16 2E LDX    $162E
C66F: 82 24 22    CLR    #$22,X
C672: AB F7 6F    LBSR   $BDE4
C675: AB F7 DB    LBSR   $BE53
C678: 12 24 02    LDA    #$02,X
C67B: 34 38       CMPA   #$38
C67D: 73 0A       BEQ    $C689
C67F: 10 38       LDA    #$38
C681: 3A 24 02    STA    #$02,X
C684: 10 FF       LDA    #$FF
C686: 3A 24 03    STA    #$03,X
C689: 46 7D C7    LDU    #$7DC7
C68C: 12 24 37    LDA    #$37,X
C68F: 9C          ASLA
C690: 41 D0       LDD    A,U
C692: 9D          ASLB
C693: A0          ROLA
C694: 83          COMA
C695: 84          COMB
C696: 54 00 01    ADDD   #$0001
C699: 58 24 10    STD    #$10,X
C69C: AB 01 F1    LBSR   $C890
C69F: 82 07 16 31 CLR    $1631
C6A3: AB 01 DA    LBSR   $C880
C6A6: 41 24 10    LDD    #$10,X
C6A9: 99          ASRA
C6AA: 97          RORB
C6AB: 58 24 10    STD    #$10,X
C6AE: 12 07 16 31 LDA    $1631
C6B2: 63 09       BNE    $C6BD
C6B4: 41 07 16 44 LDD    $1644
C6B8: 4A 00 10    CMPD   #$0010
C6BB: 72 01       BCS    $C6BE
C6BD: 8F          RTS
C6BE: AB F7 99    LBSR   $BE5A
C6C1: 8F          RTS
C6C2: 43 07 16 2E LDX    $162E
C6C6: 82 24 22    CLR    #$22,X
C6C9: AB F7 18    LBSR   $BDE4
C6CC: 12 24 02    LDA    #$02,X
C6CF: 34 38       CMPA   #$38
C6D1: 73 0A       BEQ    $C6DD
C6D3: 10 38       LDA    #$38
C6D5: 3A 24 02    STA    #$02,X
C6D8: 10 FF       LDA    #$FF
C6DA: 3A 24 03    STA    #$03,X
C6DD: 46 7D D3    LDU    #$7DD3
C6E0: 12 24 37    LDA    #$37,X
C6E3: 9C          ASLA
C6E4: 9C          ASLA
C6E5: 0A D0       LEAU   A,U
C6E7: 41 51       LDD    ,U++
C6E9: 9D          ASLB
C6EA: A0          ROLA
C6EB: 58 24 0B    STD    #$0B,X
C6EE: 41 56       LDD    ,U
C6F0: 9D          ASLB
C6F1: A0          ROLA
C6F2: 83          COMA
C6F3: 84          COMB
C6F4: 54 00 01    ADDD   #$0001
C6F7: 58 24 10    STD    #$10,X
C6FA: 82 24 07    CLR    #$07,X
C6FD: AB 01 90    LBSR   $C890
C700: AB 01 7D    LBSR   $C880
C703: 41 24 0B    LDD    #$0B,X
C706: 99          ASRA
C707: 97          RORB
C708: 58 24 0B    STD    #$0B,X
C70B: 41 24 10    LDD    #$10,X
C70E: 99          ASRA
C70F: 97          RORB
C710: 58 24 10    STD    #$10,X
C713: 41 07 16 44 LDD    $1644
C717: 4A 00 10    CMPD   #$0010
C71A: 62 03       BCC    $C71F
C71C: AB F7 3B    LBSR   $BE5A
C71F: 12 24 3B    LDA    #$3B,X
C722: 34 02       CMPA   #$02
C724: 73 11       BEQ    $C737
C726: 34 03       CMPA   #$03
C728: 73 0D       BEQ    $C737
C72A: 41 07 16 2A LDD    $162A
C72E: 4B 07 18 9E CMPD   $189E
C732: 72 03       BCS    $C737
C734: 68 FD F1    LBRA   $C528
C737: 8F          RTS
C738: 43 07 16 2E LDX    $162E
C73C: 82 24 22    CLR    #$22,X
C73F: AB F6 A2    LBSR   $BDE4
C742: 12 24 02    LDA    #$02,X
C745: 34 38       CMPA   #$38
C747: 73 0A       BEQ    $C753
C749: 10 38       LDA    #$38
C74B: 3A 24 02    STA    #$02,X
C74E: 10 FF       LDA    #$FF
C750: 3A 24 03    STA    #$03,X
C753: 46 7D D3    LDU    #$7DD3
C756: 12 24 37    LDA    #$37,X
C759: 9C          ASLA
C75A: 9C          ASLA
C75B: 0A D0       LEAU   A,U
C75D: 41 51       LDD    ,U++
C75F: 9D          ASLB
C760: A0          ROLA
C761: 83          COMA
C762: 84          COMB
C763: 54 00 01    ADDD   #$0001
C766: 58 24 0B    STD    #$0B,X
C769: 41 56       LDD    ,U
C76B: 9D          ASLB
C76C: A0          ROLA
C76D: 83          COMA
C76E: 84          COMB
C76F: 54 00 01    ADDD   #$0001
C772: 58 24 10    STD    #$10,X
C775: 10 01       LDA    #$01
C777: 3A 24 07    STA    #$07,X
C77A: AB 01 13    LBSR   $C890
C77D: AB 01 00    LBSR   $C880
C780: 41 24 0B    LDD    #$0B,X
C783: 99          ASRA
C784: 97          RORB
C785: 58 24 0B    STD    #$0B,X
C788: 41 24 10    LDD    #$10,X
C78B: 99          ASRA
C78C: 97          RORB
C78D: 58 24 10    STD    #$10,X
C790: 41 07 16 44 LDD    $1644
C794: 4A 00 10    CMPD   #$0010
C797: 62 03       BCC    $C79C
C799: AB F6 BE    LBSR   $BE5A
C79C: 12 24 3B    LDA    #$3B,X
C79F: 34 06       CMPA   #$06
C7A1: 73 10       BEQ    $C7B3
C7A3: 34 05       CMPA   #$05
C7A5: 73 0C       BEQ    $C7B3
C7A7: 41 07 16 2A LDD    $162A
C7AB: 4A 00 90    CMPD   #$0090
C7AE: 62 03       BCC    $C7B3
C7B0: 68 FE 14    LBRA   $C5C7
C7B3: 8F          RTS
C7B4: 43 07 16 2E LDX    $162E
C7B8: 82 24 22    CLR    #$22,X
C7BB: AB F6 26    LBSR   $BDE4
C7BE: AB FE 54    LBSR   $C615
C7C1: 46 7D D3    LDU    #$7DD3
C7C4: 12 24 37    LDA    #$37,X
C7C7: 9C          ASLA
C7C8: 9C          ASLA
C7C9: 0A D0       LEAU   A,U
C7CB: 41 51       LDD    ,U++
C7CD: 9D          ASLB
C7CE: A0          ROLA
C7CF: 58 24 0B    STD    #$0B,X
C7D2: 41 56       LDD    ,U
C7D4: 9D          ASLB
C7D5: A0          ROLA
C7D6: 58 24 10    STD    #$10,X
C7D9: 82 24 07    CLR    #$07,X
C7DC: AB 00 B1    LBSR   $C890
C7DF: AB 00 9E    LBSR   $C880
C7E2: 41 24 0B    LDD    #$0B,X
C7E5: 99          ASRA
C7E6: 97          RORB
C7E7: 58 24 0B    STD    #$0B,X
C7EA: 41 24 10    LDD    #$10,X
C7ED: 99          ASRA
C7EE: 97          RORB
C7EF: 58 24 10    STD    #$10,X
C7F2: 41 07 16 44 LDD    $1644
C7F6: 4A 00 AE    CMPD   #$00AE
C7F9: 72 03       BCS    $C7FE
C7FB: AB F6 5C    LBSR   $BE5A
C7FE: 12 24 3B    LDA    #$3B,X
C801: 34 01       CMPA   #$01
C803: 73 11       BEQ    $C816
C805: 34 02       CMPA   #$02
C807: 73 0D       BEQ    $C816
C809: 41 07 16 2A LDD    $162A
C80D: 4B 07 18 9E CMPD   $189E
C811: 72 03       BCS    $C816
C813: 68 FD 12    LBRA   $C528
C816: 8F          RTS
C817: 43 07 16 2E LDX    $162E
C81B: 82 24 22    CLR    #$22,X
C81E: AB F5 C3    LBSR   $BDE4
C821: AB FD F1    LBSR   $C615
C824: 46 7D D3    LDU    #$7DD3
C827: 12 24 37    LDA    #$37,X
C82A: 9C          ASLA
C82B: 9C          ASLA
C82C: 0A D0       LEAU   A,U
C82E: 41 51       LDD    ,U++
C830: 9D          ASLB
C831: A0          ROLA
C832: 83          COMA
C833: 84          COMB
C834: 54 00 01    ADDD   #$0001
C837: 58 24 0B    STD    #$0B,X
C83A: 41 56       LDD    ,U
C83C: 9D          ASLB
C83D: A0          ROLA
C83E: 58 24 10    STD    #$10,X
C841: 10 01       LDA    #$01
C843: 3A 24 07    STA    #$07,X
C846: AB 00 47    LBSR   $C890
C849: AB 00 34    LBSR   $C880
C84C: 41 24 0B    LDD    #$0B,X
C84F: 99          ASRA
C850: 97          RORB
C851: 58 24 0B    STD    #$0B,X
C854: 41 24 10    LDD    #$10,X
C857: 99          ASRA
C858: 97          RORB
C859: 58 24 10    STD    #$10,X
C85C: 41 07 16 44 LDD    $1644
C860: 4A 00 AE    CMPD   #$00AE
C863: 72 03       BCS    $C868
C865: AB F5 F2    LBSR   $BE5A
C868: 12 24 3B    LDA    #$3B,X
C86B: 34 06       CMPA   #$06
C86D: 73 10       BEQ    $C87F
C86F: 34 07       CMPA   #$07
C871: 73 0C       BEQ    $C87F
C873: 41 07 16 2A LDD    $162A
C877: 4A 00 90    CMPD   #$0090
C87A: 62 03       BCC    $C87F
C87C: 68 FD 48    LBRA   $C5C7
C87F: 8F          RTS
C880: 12 24 3B    LDA    #$3B,X
C883: 75 0A       BMI    $C88F
C885: 8B 07 16 31 INC    $1631
C889: 46 F8 0F    LDU    #jump_table_f80f
C88C: 9C          ASLA
C88D: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=8]
C88F: 8F          RTS
C890: 82 24 3B    CLR    #$3B,X
C893: 5B 07 18 FC STU    $18FC
C897: 5A 07 18 FE STY    $18FE
C89B: 59 07 16 04 STX    $1604
C89F: 41 24 0B    LDD    #$0B,X
C8A2: 73 41       BEQ    $C8E5
C8A4: 55 24 09    ADDD   #$09,X
C8A7: 58 07 16 58 STD    $1658
C8AB: 13 24 0B    LDB    #$0B,X
C8AE: B2          SEX
C8AF: 1A 24 08    ADCA   #$08,X
C8B2: 3A 07 16 57 STA    $1657
C8B6: 45 07 16 57 LDY    $1657
C8BA: 5A 07 16 2A STY    $162A
C8BE: 47 24 0D    LDU    #$0D,X
C8C1: AB 00 D3    LBSR   $C997
C8C4: 43 07 16 04 LDX    $1604
C8C8: 12 07 16 31 LDA    $1631
C8CC: 63 17       BNE    $C8E5
C8CE: 41 24 0B    LDD    #$0B,X
C8D1: 75 0A       BMI    $C8DD
C8D3: 12 24 3B    LDA    #$3B,X
C8D6: 30 02       ORA    #$02
C8D8: 3A 24 3B    STA    #$3B,X
C8DB: 60 08       BRA    $C8E5
C8DD: 12 24 3B    LDA    #$3B,X
C8E0: 30 01       ORA    #$01
C8E2: 3A 24 3B    STA    #$3B,X
C8E5: 41 24 10    LDD    #$10,X
C8E8: 73 46       BEQ    $C930
C8EA: 55 24 0E    ADDD   #$0E,X
C8ED: 58 07 16 58 STD    $1658
C8F1: 13 24 10    LDB    #$10,X
C8F4: B2          SEX
C8F5: 1A 24 0D    ADCA   #$0D,X
C8F8: 3A 07 16 57 STA    $1657
C8FC: 47 07 16 57 LDU    $1657
C900: 5B 07 16 44 STU    $1644
C904: 50 00 12    CMPU   #$0012
C907: 72 1F       BCS    $C928
C909: 45 24 08    LDY    #$08,X
C90C: AB 00 88    LBSR   $C997
C90F: 43 07 16 04 LDX    $1604
C913: 12 07 16 31 LDA    $1631
C917: 63 17       BNE    $C930
C919: 41 24 10    LDD    #$10,X
C91C: 75 0A       BMI    $C928
C91E: 12 24 3B    LDA    #$3B,X
C921: 30 08       ORA    #$08
C923: 3A 24 3B    STA    #$3B,X
C926: 60 08       BRA    $C930
C928: 12 24 3B    LDA    #$3B,X
C92B: 30 04       ORA    #$04
C92D: 3A 24 3B    STA    #$3B,X
C930: 12 24 3B    LDA    #$3B,X
C933: 46 F7 FF    LDU    #$F7FF
C936: 12 D0       LDA    A,U
C938: 3A 24 3B    STA    #$3B,X
C93B: 47 07 18 FC LDU    $18FC
C93F: 45 07 18 FE LDY    $18FE
C943: 43 07 16 04 LDX    $1604
C947: 8F          RTS
C948: 59 07 16 04 STX    $1604
C94C: 0C 60       PUSHS  U,Y
C94E: 10 FF       LDA    #$FF
C950: 3A 24 3B    STA    #$3B,X
C953: 41 24 0B    LDD    #$0B,X
C956: 55 24 09    ADDD   #$09,X
C959: 58 07 16 58 STD    $1658
C95D: 13 24 0B    LDB    #$0B,X
C960: B2          SEX
C961: 1A 24 08    ADCA   #$08,X
C964: 3A 07 16 57 STA    $1657
C968: 45 07 16 57 LDY    $1657
C96C: 41 24 10    LDD    #$10,X
C96F: 55 24 0E    ADDD   #$0E,X
C972: 58 07 16 58 STD    $1658
C976: 13 24 10    LDB    #$10,X
C979: B2          SEX
C97A: 1A 24 0D    ADCA   #$0D,X
C97D: 3A 07 16 57 STA    $1657
C981: 47 07 16 57 LDU    $1657
C985: AB 00 0F    LBSR   $C997
C988: 43 07 16 04 LDX    $1604
C98C: 12 07 16 31 LDA    $1631
C990: 63 03       BNE    $C995
C992: 3A 24 3B    STA    #$3B,X
C995: 0E E0       PULLS  Y,U,PC
C997: 12 07 16 56 LDA    $1656
C99B: 16 07 18 AE ADDA   $18AE
C99F: 3A 07 18 AF STA    $18AF
C9A3: 12 07 18 AF LDA    $18AF
C9A7: 24 1F       ANDA   #$1F
C9A9: 3A 07 16 29 STA    $1629
C9AD: 12 07 18 AF LDA    $18AF
C9B1: 93          LSRA
C9B2: 93          LSRA
C9B3: 93          LSRA
C9B4: 93          LSRA
C9B5: 93          LSRA
C9B6: 86          NEGA
C9B7: 43 07 16 0E LDX    $160E
C9BB: 08 A0       LEAX   A,X
C9BD: 12 07 16 4F LDA    $164F
C9C1: 63 06       BNE    $C9C9
C9C3: 41 07 05 52 LDD    x_scroll_shadow_0552
C9C7: 60 04       BRA    $C9CD
C9C9: 41 07 05 57 LDD    $0557
C9CD: 5A 07 16 2C STY    $162C
C9D1: 25 1F       ANDB   #$1F
C9D3: 3B 07 16 32 STB    $1632
C9D7: 87          NEGB
C9D8: 25 1F       ANDB   #$1F
C9DA: 37 07 16 29 CMPB   $1629
C9DE: 62 03       BCC    $C9E3
C9E0: 08 24 FF    LEAX   #$-01,X
C9E3: 4C 16 80    CMPX   #$1680
C9E6: 62 03       BCC    $C9EB
C9E8: 08 24 10    LEAX   #$10,X
C9EB: 80          CLRA
C9EC: 13 07 16 32 LDB    $1632
C9F0: 73 0B       BEQ    $C9FD
C9F2: 55 07 16 2C ADDD   $162C
C9F6: 56 00 20    SUBD   #$0020
C9F9: 58 07 16 2C STD    $162C
C9FD: 41 07 16 2C LDD    $162C
CA01: 93          LSRA
CA02: 97          RORB
CA03: 93          LSRA
CA04: 97          RORB
CA05: 93          LSRA
CA06: 97          RORB
CA07: 58 07 16 2C STD    $162C
CA0B: 94          LSRB
CA0C: 94          LSRB
CA0D: 08 A1       LEAX   B,X
CA0F: 08 24 F3    LEAX   #$-0D,X
CA12: 4C 16 80    CMPX   #$1680
CA15: 62 03       BCC    $CA1A
CA17: 08 24 10    LEAX   #$10,X
CA1A: 41 07 16 2C LDD    $162C
CA1E: 25 03       ANDB   #$03
CA20: 3B 07 16 29 STB    $1629
CA24: 5B 07 16 2C STU    $162C
CA28: 41 07 16 2C LDD    $162C
CA2C: 94          LSRB
CA2D: 94          LSRB
CA2E: 94          LSRB
CA2F: 3B 07 16 32 STB    $1632
CA33: 10 1E       LDA    #$1E
CA35: 1E 07 16 32 SUBA   $1632
CA39: 8C          DECA
CA3A: 8C          DECA
CA3B: 11 10       LDB    #$10
CA3D: B3          MUL
CA3E: 08 A7       LEAX   D,X
CA40: 12 26       LDA    ,X
CA42: 11 03       LDB    #$03
CA44: 1F 07 16 29 SUBB   $1629
CA48: 73 04       BEQ    $CA4E
CA4A: 93          LSRA
CA4B: 8D          DECB
CA4C: 63 FC       BNE    $CA4A
CA4E: 82 07 16 31 CLR    $1631
CA52: 24 01       ANDA   #$01
CA54: 63 04       BNE    $CA5A
CA56: 8B 07 16 31 INC    $1631
CA5A: 8F          RTS
CA5B: 46 F8 25    LDU    #jump_table_f825
CA5E: 9C          ASLA
CA5F: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=0]
CA61: 12 07 16 4D LDA    $164D
CA65: 8C          DECA
CA66: 63 03       BNE    $CA6B
CA68: AB 00 65    LBSR   $CAD0
CA6B: 46 0A 00    LDU    #$0A00
CA6E: 12 54 00    LDA    #$00,U
CA71: 73 22       BEQ    $CA95
CA73: 41 54 0B    LDD    #$0B,U
CA76: 73 3A       BEQ    $CAB2
CA78: 41 54 14    LDD    #$14,U
CA7B: 63 21       BNE    $CA9E
CA7D: 58 54 0B    STD    #$0B,U
CA80: 58 54 10    STD    #$10,U
CA83: 12 54 02    LDA    #$02,U
CA86: 34 30       CMPA   #$30
CA88: 63 05       BNE    $CA8F
CA8A: AB 20 1E    LBSR   $EAAB
CA8D: 60 06       BRA    $CA95
CA8F: AB 20 28    LBSR   $EABA
CA92: 82 54 00    CLR    #$00,U
CA95: 0A 54 40    LEAU   #$40,U
CA98: 50 0B C0    CMPU   #$0BC0
CA9B: 72 D1       BCS    $CA6E
CA9D: 8F          RTS
CA9E: 12 54 18    LDA    #$18,U
CAA1: 73 F2       BEQ    $CA95
CAA3: 3F A5       TFR    U,X
CAA5: AB FD E8    LBSR   $C890
CAA8: 12 24 3B    LDA    #$3B,X
CAAB: 75 E8       BMI    $CA95
CAAD: 40 00 00    LDD    #$0000
CAB0: 60 CB       BRA    $CA7D
CAB2: 12 54 18    LDA    #$18,U
CAB5: 73 DE       BEQ    $CA95
CAB7: 41 54 25    LDD    #$25,U
CABA: 56 00 01    SUBD   #$0001
CABD: 58 54 25    STD    #$25,U
CAC0: 61 D3       BHI    $CA95
CAC2: 82 54 00    CLR    #$00,U
CAC5: 60 CE       BRA    $CA95
CAC7: 11 85       LDB    #$85
CAC9: 3B C4 BA    STB    <current_bank_ba
CACC: 39 C4 BA    SETLN  <current_bank_ba
CACF: 8F          RTS
CAD0: 12 C4 D4    LDA    <$D4
CAD3: 34 09       CMPA   #$09
CAD5: 73 06       BEQ    $CADD
CAD7: 12 07 16 37 LDA    $1637
CADB: 63 1B       BNE    $CAF8
CADD: 12 07 06 3E LDA    $063E
CAE1: 63 6C       BNE    $CB4F
CAE3: 12 C4 D4    LDA    <$D4
CAE6: 34 08       CMPA   #$08
CAE8: 63 14       BNE    $CAFE
CAEA: 12 07 16 5A LDA    $165A
CAEE: 73 05       BEQ    $CAF5
CAF0: 34 05       CMPA   #$05
CAF2: 62 0A       BCC    $CAFE
CAF4: 8F          RTS
CAF5: AB 00 6C    LBSR   $CB64
CAF8: 12 07 05 41 LDA    $0541
CAFC: 73 3D       BEQ    $CB3B
CAFE: 46 07 00    LDU    #$0700
CB01: 11 08       LDB    #$08
CB03: 12 54 00    LDA    #$00,U
CB06: 73 05       BEQ    $CB0D
CB08: 12 54 01    LDA    #$01,U
CB0B: 73 2E       BEQ    $CB3B
CB0D: 0A 54 40    LEAU   #$40,U
CB10: 8D          DECB
CB11: 63 F0       BNE    $CB03
CB13: 12 07 16 37 LDA    $1637
CB17: 63 23       BNE    $CB3C
CB19: 12 07 05 2F LDA    $052F
CB1D: 73 1C       BEQ    $CB3B
CB1F: 10 40       LDA    #$40
CB21: 13 C4 D4    LDB    <$D4
CB24: 35 02       CMPB   #$02
CB26: 63 02       BNE    $CB2A
CB28: 10 10       LDA    #$10
CB2A: 3A 07 06 3E STA    $063E
CB2E: 82 07 05 40 CLR    $0540
CB32: 12 C4 D4    LDA    <$D4
CB35: 8C          DECA
CB36: 63 03       BNE    $CB3B
CB38: 68 1E C6    LBRA   $EA01
CB3B: 8F          RTS
CB3C: 12 C4 D4    LDA    <$D4
CB3F: 34 09       CMPA   #$09
CB41: 73 D6       BEQ    $CB19
CB43: 40 01 2C    LDD    #$012C
CB46: 58 07 18 9E STD    $189E
CB4A: 82 07 05 41 CLR    $0541
CB4E: 8F          RTS
CB4F: 8E 07 06 3E DEC    $063E
CB53: 63 0E       BNE    $CB63
CB55: 82 07 16 4D CLR    $164D
CB59: 12 C4 D4    LDA    <$D4
CB5C: 34 09       CMPA   #$09
CB5E: 63 03       BNE    $CB63
CB60: 8B C4 3D    INC    <$3D
CB63: 8F          RTS
CB64: 46 07 00    LDU    #$0700
CB67: 11 07       LDB    #$07
CB69: 80          CLRA
CB6A: 16 54 00    ADDA   #$00,U
CB6D: 0A 54 40    LEAU   #$40,U
CB70: 8D          DECB
CB71: 63 F7       BNE    $CB6A
CB73: 34 04       CMPA   #$04
CB75: 62 04       BCC    $CB7B
CB77: 8B 07 16 5A INC    $165A
CB7B: 8F          RTS
CB7C: 12 C4 D4    LDA    <$D4
CB7F: 34 09       CMPA   #$09
CB81: 73 F8       BEQ    $CB7B
CB83: 9C          ASLA
CB84: 42 FB 77    LDX    #jump_table_fb77
CB87: A8 A8       JMP    [A,X]	; [indirect_jump] [nb_entries=0]
CB89: 12 07 18 A8 LDA    $18A8
CB8D: 9C          ASLA
CB8E: 46 FB B9    LDU    #jump_table_fbb9
CB91: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=10]
CB93: 12 07 18 A8 LDA    $18A8
CB97: 9C          ASLA
CB98: 46 FB C1    LDU    #jump_table_fbc1
CB9B: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=6]
CB9D: 46 0D 00    LDU    #$0D00
CBA0: 41 54 12    LDD    #$12,U
CBA3: 63 07       BNE    $CBAC
CBA5: 8B 07 18 A8 INC    $18A8
CBA9: AB 01 00    LBSR   $CCAC
CBAC: 8F          RTS
CBAD: 46 0D 00    LDU    #$0D00
CBB0: AB 00 1E    LBSR   $CBD1
CBB3: 46 0D 40    LDU    #$0D40
CBB6: 60 E8       BRA    $CBA0
CBB8: 46 0D 00    LDU    #$0D00
CBBB: AB 00 13    LBSR   $CBD1
CBBE: 46 0D 40    LDU    #$0D40
CBC1: AB 00 0D    LBSR   $CBD1
CBC4: 12 54 00    LDA    #$00,U
CBC7: 32 54 C0    ORA    #$-40,U
CBCA: 63 04       BNE    $CBD0
CBCC: 8B 07 18 A8 INC    $18A8
CBD0: 8F          RTS
CBD1: 40 00 2E    LDD    #$002E
CBD4: 58 54 14    STD    #$14,U
CBD7: 41 54 12    LDD    #$12,U
CBDA: 54 01 00    ADDD   #$0100
CBDD: 58 54 12    STD    #$12,U
CBE0: 4A 7E FF    CMPD   #$7EFF
CBE3: 72 03       BCS    $CBE8
CBE5: 82 54 00    CLR    #$00,U
CBE8: 8F          RTS
CBE9: 8E 07 18 A9 DEC    $18A9
CBED: 63 0F       BNE    $CBFE
CBEF: 46 0D 40    LDU    #$0D40
CBF2: 8B 54 06    INC    #$06,U
CBF5: 10 60       LDA    #$60
CBF7: 3A 54 12    STA    #$12,U
CBFA: 8B 07 18 A8 INC    $18A8
CBFE: 8F          RTS
CBFF: 46 0D 00    LDU    #$0D00
CC02: 12 54 00    LDA    #$00,U
CC05: 73 F7       BEQ    $CBFE
CC07: 40 40 3F    LDD    #$403F
CC0A: 58 C4 AF    STD    <$AF
CC0D: 80          CLRA
CC0E: 81          CLRB
CC0F: 58 C4 B1    STD    <$B1
CC12: 11 40       LDB    #$40
CC14: 58 C4 B3    STD    <$B3
CC17: 42 09 00    LDX    #$0900
CC1A: 60 24       BRA    $CC40
CC1C: 46 0D 40    LDU    #$0D40
CC1F: 12 54 00    LDA    #$00,U
CC22: 7B 00 73    LBEQ   $CC98
CC25: 12 54 02    LDA    #$02,U
CC28: 34 06       CMPA   #$06
CC2A: 6B 00 6B    LBNE   $CC98
CC2D: 40 00 30    LDD    #$0030
CC30: 58 C4 AF    STD    <$AF
CC33: 11 10       LDB    #$10
CC35: 58 C4 B1    STD    <$B1
CC38: 11 20       LDB    #$20
CC3A: 58 C4 B3    STD    <$B3
CC3D: 42 09 00    LDX    #$0900
CC40: 12 24 00    LDA    #$00,X
CC43: 7B 00 4A    LBEQ   $CC90
CC46: 12 54 0E    LDA    #$0E,U
CC49: 16 C4 AF    ADDA   <$AF
CC4C: 36 24 0E    CMPA   #$0E,X
CC4F: 72 3F       BCS    $CC90
CC51: 1E C4 B0    SUBA   <$B0
CC54: 36 24 0E    CMPA   #$0E,X
CC57: 62 37       BCC    $CC90
CC59: 41 54 08    LDD    #$08,U
CC5C: 55 C4 B1    ADDD   <$B1
CC5F: 4B 24 08    CMPD   #$08,X
CC62: 62 2C       BCC    $CC90
CC64: 55 C4 B3    ADDD   <$B3
CC67: 4B 24 08    CMPD   #$08,X
CC6A: 72 24       BCS    $CC90
CC6C: 8B 07 18 A8 INC    $18A8
CC70: 8B 54 06    INC    #$06,U
CC73: 10 08       LDA    #$08
CC75: 3A 07 18 A9 STA    $18A9
CC79: 12 C4 D4    LDA    <$D4
CC7C: 34 08       CMPA   #$08
CC7E: 63 0F       BNE    $CC8F
CC80: 10 60       LDA    #$60
CC82: 3A 54 12    STA    #$12,U
CC85: 40 0A FE    LDD    #$0AFE
CC88: 3A 07 18 A9 STA    $18A9
CC8C: 3B 54 14    STB    #$14,U
CC8F: 8F          RTS
CC90: 08 24 40    LEAX   #$40,X
CC93: 4C 09 E0    CMPX   #$09E0
CC96: 72 A8       BCS    $CC40
CC98: 8F          RTS
CC99: 8E 07 18 A9 DEC    $18A9
CC9D: 63 F9       BNE    $CC98
CC9F: 46 0D 40    LDU    #$0D40
CCA2: 10 60       LDA    #$60
CCA4: 3A 54 12    STA    #$12,U
CCA7: 8B 07 18 A8 INC    $18A8
CCAB: 8F          RTS
CCAC: 40 00 40    LDD    #$0040
CCAF: 58 C4 AF    STD    <$AF
CCB2: 40 2D 2D    LDD    #$2D2D
CCB5: 58 C4 B1    STD    <$B1
CCB8: 60 17       BRA    $CCD1
CCBA: 46 0D 40    LDU    #$0D40
CCBD: 41 54 12    LDD    #$12,U
CCC0: 63 D6       BNE    $CC98
CCC2: 40 00 2D    LDD    #$002D
CCC5: 58 C4 B1    STD    <$B1
CCC8: 11 80       LDB    #$80
CCCA: 58 C4 AF    STD    <$AF
CCCD: 8B 07 18 A8 INC    $18A8
CCD1: 42 09 00    LDX    #$0900
CCD4: 80          CLRA
CCD5: 81          CLRB
CCD6: 3A C4 B9    STA    <$B9
CCD9: 40 00 08    LDD    #$0008
CCDC: 58 C4 AA    STD    <$AA
CCDF: 12 54 00    LDA    #$00,U
CCE2: 73 29       BEQ    $CD0D
CCE4: 12 54 0E    LDA    #$0E,U
CCE7: 16 C4 B1    ADDA   <$B1
CCEA: 36 24 0E    CMPA   #$0E,X
CCED: 72 1E       BCS    $CD0D
CCEF: 1E C4 B2    SUBA   <$B2
CCF2: 36 24 0E    CMPA   #$0E,X
CCF5: 62 16       BCC    $CD0D
CCF7: 41 54 08    LDD    #$08,U
CCFA: 57 C4 AA    SUBD   <$AA
CCFD: 4B 24 08    CMPD   #$08,X
CD00: 62 0B       BCC    $CD0D
CD02: 55 C4 AF    ADDD   <$AF
CD05: 4B 24 08    CMPD   #$08,X
CD08: 72 03       BCS    $CD0D
CD0A: AB 00 38    LBSR   $CD45
CD0D: 08 24 40    LEAX   #$40,X
CD10: 4C 0A 00    CMPX   #$0A00
CD13: 63 15       BNE    $CD2A
CD15: 42 07 00    LDX    #$0700
CD18: 12 C4 D4    LDA    <$D4
CD1B: 8C          DECA
CD1C: 63 0C       BNE    $CD2A
CD1E: 40 00 18    LDD    #$0018
CD21: 58 C4 AA    STD    <$AA
CD24: 40 00 98    LDD    #$0098
CD27: 58 C4 AF    STD    <$AF
CD2A: 4C 09 00    CMPX   #$0900
CD2D: 63 B0       BNE    $CCDF
CD2F: 10 04       LDA    #$04
CD31: 13 C4 B9    LDB    <$B9
CD34: 73 02       BEQ    $CD38
CD36: 10 20       LDA    #$20
CD38: 13 C4 D4    LDB    <$D4
CD3B: 8D          DECB
CD3C: 6B 1D B2    LBNE   $EAF1
CD3F: 3A 54 06    STA    #$06,U
CD42: 68 1D 84    LBRA   $EAC9
CD45: 82 24 07    CLR    #$07,X
CD48: 41 54 08    LDD    #$08,U
CD4B: 54 00 20    ADDD   #$0020
CD4E: 4B 24 08    CMPD   #$08,X
CD51: 72 03       BCS    $CD56
CD53: 8B 24 07    INC    #$07,X
CD56: 80          CLRA
CD57: 81          CLRB
CD58: 58 24 10    STD    #$10,X
CD5B: 58 24 12    STD    #$12,X
CD5E: 8C          DECA
CD5F: 3A 24 32    STA    #$32,X
CD62: 12 24 33    LDA    #$33,X
CD65: 34 04       CMPA   #$04
CD67: 72 32       BCS    $CD9B
CD69: 40 05 FF    LDD    #$05FF
CD6C: 58 24 02    STD    #$02,X
CD6F: 40 FF 7F    LDD    #$FF7F
CD72: 58 24 35    STD    #$35,X
CD75: 10 03       LDA    #$03
CD77: 3A 24 3C    STA    #$3C,X
CD7A: 40 02 A0    LDD    #$02A0
CD7D: 58 24 14    STD    #$14,X
CD80: 58 C4 AD    STD    <$AD
CD83: 12 24 07    LDA    #$07,X
CD86: 73 0C       BEQ    $CD94
CD88: 41 C4 AD    LDD    <$AD
CD8B: 83          COMA
CD8C: 84          COMB
CD8D: 54 00 01    ADDD   #$0001
CD90: 58 24 0B    STD    #$0B,X
CD93: 8F          RTS
CD94: 41 C4 AD    LDD    <$AD
CD97: 58 24 0B    STD    #$0B,X
CD9A: 8F          RTS
CD9B: 8B C4 B9    INC    <$B9
CD9E: 12 24 3C    LDA    #$3C,X
CDA1: 34 02       CMPA   #$02
CDA3: 73 C4       BEQ    $CD69
CDA5: 40 26 FF    LDD    #$26FF
CDA8: 58 24 02    STD    #$02,X
CDAB: 3B 24 35    STB    #$35,X
CDAE: 80          CLRA
CDAF: 81          CLRB
CDB0: 58 24 14    STD    #$14,X
CDB3: 40 01 00    LDD    #$0100
CDB6: 58 C4 AD    STD    <$AD
CDB9: 60 C8       BRA    $CD83
CDBB: 12 07 18 A8 LDA    $18A8
CDBF: 9C          ASLA
CDC0: 46 FB A1    LDU    #jump_table_fba1
CDC3: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=22]
CDC5: 40 76 00    LDD    #$7600
CDC8: 58 C4 B8    STD    <$B8
CDCB: 46 0B C0    LDU    #$0BC0
CDCE: 12 54 00    LDA    #$00,U
CDD1: 7B 00 58    LBEQ   $CE2C
CDD4: 12 54 02    LDA    #$02,U
CDD7: 34 1E       CMPA   #$1E
CDD9: 6B 00 50    LBNE   $CE2C
CDDC: 40 75 FF    LDD    #$75FF
CDDF: 58 C4 AF    STD    <$AF
CDE2: 42 09 00    LDX    #$0900
CDE5: 12 24 00    LDA    #$00,X
CDE8: 7B 00 37    LBEQ   $CE22
CDEB: 12 24 3C    LDA    #$3C,X
CDEE: 34 03       CMPA   #$03
CDF0: 7B 00 2F    LBEQ   $CE22
CDF3: 41 24 0E    LDD    #$0E,X
CDF6: 4B C4 AF    CMPD   <$AF
CDF9: 7A 00 26    LBCS   $CE22
CDFC: 41 54 08    LDD    #$08,U
CDFF: 56 00 18    SUBD   #$0018
CE02: 4B 24 08    CMPD   #$08,X
CE05: 62 1B       BCC    $CE22
CE07: 54 00 10    ADDD   #$0010
CE0A: 4B 24 08    CMPD   #$08,X
CE0D: 72 13       BCS    $CE22
CE0F: 12 C4 D4    LDA    <$D4
CE12: 34 03       CMPA   #$03
CE14: 7B 01 CC    LBEQ   $CFE3
CE17: AA 14       BSR    $CE2D
CE19: 10 40       LDA    #$40
CE1B: 3A 07 16 4B STA    $164B
CE1F: 68 1C CA    LBRA   $EAEC
CE22: 08 24 40    LEAX   #$40,X
CE25: 4C 09 E0    CMPX   #$09E0
CE28: 72 BB       BCS    $CDE5
CE2A: 60 2E       BRA    $CE5A
CE2C: 8F          RTS
CE2D: 8B 07 18 A8 INC    $18A8
CE31: 8B 54 06    INC    #$06,U
CE34: AB 01 97    LBSR   $CFCE
CE37: 44 0C 40    LDY    #$0C40
CE3A: 41 34 08    LDD    #$08,Y
CE3D: 56 00 10    SUBD   #$0010
CE40: 58 24 08    STD    #$08,X
CE43: 10 67       LDA    #$67
CE45: 3A 24 0E    STA    #$0E,X
CE48: 40 3C FF    LDD    #$3CFF
CE4B: 58 24 02    STD    #$02,X
CE4E: 40 FF 40    LDD    #$FF40
CE51: 58 24 35    STD    #$35,X
CE54: 10 03       LDA    #$03
CE56: 3A 24 3C    STA    #$3C,X
CE59: 8F          RTS
CE5A: 43 54 39    LDX    #$39,U
CE5D: 7B 00 CB    LBEQ   $CF2B
CE60: 41 54 08    LDD    #$08,U
CE63: 4A 00 D0    CMPD   #$00D0
CE66: 62 08       BCC    $CE70
CE68: 40 00 00    LDD    #$0000
CE6B: 58 54 39    STD    #$39,U
CE6E: 60 52       BRA    $CEC2
CE70: 12 24 3C    LDA    #$3C,X
CE73: 34 02       CMPA   #$02
CE75: 62 4B       BCC    $CEC2
CE77: 12 24 00    LDA    #$00,X
CE7A: 73 46       BEQ    $CEC2
CE7C: 12 24 02    LDA    #$02,X
CE7F: 34 39       CMPA   #$39
CE81: 73 09       BEQ    $CE8C
CE83: 40 39 FF    LDD    #$39FF
CE86: 58 24 02    STD    #$02,X
CE89: 3B 24 35    STB    #$35,X
CE8C: 41 24 0E    LDD    #$0E,X
CE8F: 4B C4 B8    CMPD   <$B8
CE92: 62 08       BCC    $CE9C
CE94: 40 00 B0    LDD    #$00B0
CE97: 58 24 10    STD    #$10,X
CE9A: 60 06       BRA    $CEA2
CE9C: 40 00 00    LDD    #$0000
CE9F: 58 24 10    STD    #$10,X
CEA2: 41 54 08    LDD    #$08,U
CEA5: 56 00 10    SUBD   #$0010
CEA8: 57 24 08    SUBD   #$08,X
CEAB: 73 12       BEQ    $CEBF
CEAD: 62 0A       BCC    $CEB9
CEAF: 10 01       LDA    #$01
CEB1: 3A 24 07    STA    #$07,X
CEB4: 40 FF 00    LDD    #$FF00
CEB7: 60 06       BRA    $CEBF
CEB9: 82 24 07    CLR    #$07,X
CEBC: 40 01 00    LDD    #$0100
CEBF: 58 24 0B    STD    #$0B,X
CEC2: 8F          RTS
CEC3: 8E 07 18 A9 DEC    $18A9
CEC7: 63 12       BNE    $CEDB
CEC9: 44 0C 00    LDY    #$0C00
CECC: 10 89       LDA    #$89
CECE: 3A 34 0E    STA    #$0E,Y
CED1: 8B 07 18 A8 INC    $18A8
CED5: 10 2F       LDA    #$2F
CED7: 3A 07 18 A9 STA    $18A9
CEDB: 8F          RTS
CEDC: 8E 07 18 A9 DEC    $18A9
CEE0: 63 F9       BNE    $CEDB
CEE2: 44 0E 00    LDY    #$0E00
CEE5: 10 76       LDA    #$76
CEE7: 3A 34 0E    STA    #$0E,Y
CEEA: AB 1B 6E    LBSR   $EA5B
CEED: 8B 07 18 A8 INC    $18A8
CEF1: 10 22       LDA    #$22
CEF3: 3A 07 18 A9 STA    $18A9
CEF7: 68 00 7F    LBRA   $CF79
CEFA: 8E 07 18 A9 DEC    $18A9
CEFE: 63 12       BNE    $CF12
CF00: 44 0E 00    LDY    #$0E00
CF03: 10 88       LDA    #$88
CF05: 3A 34 0E    STA    #$0E,Y
CF08: 8B 07 18 A8 INC    $18A8
CF0C: 10 66       LDA    #$66
CF0E: 3A 07 18 A9 STA    $18A9
CF12: 12 07 18 A9 LDA    $18A9
CF16: 34 11       CMPA   #$11
CF18: 62 10       BCC    $CF2A
CF1A: 68 00 57    LBRA   $CF74
CF1D: 8E 07 18 A9 DEC    $18A9
CF21: 63 07       BNE    $CF2A
CF23: 8B 07 18 A8 INC    $18A8
CF27: 68 1B 2C    LBRA   $EA56
CF2A: 8F          RTS
CF2B: 41 54 08    LDD    #$08,U
CF2E: 4A 01 40    CMPD   #$0140
CF31: 62 F7       BCC    $CF2A
CF33: 4A 00 C0    CMPD   #$00C0
CF36: 72 F2       BCS    $CF2A
CF38: 42 09 00    LDX    #$0900
CF3B: 12 24 00    LDA    #$00,X
CF3E: 7B 00 2A    LBEQ   $CF6B
CF41: 12 24 3C    LDA    #$3C,X
CF44: 34 02       CMPA   #$02
CF46: 6A 00 22    LBCC   $CF6B
CF49: 41 24 0E    LDD    #$0E,X
CF4C: 4A 40 00    CMPD   #$4000
CF4F: 7A 00 19    LBCS   $CF6B
CF52: 41 54 08    LDD    #$08,U
CF55: 56 00 60    SUBD   #$0060
CF58: 4B 24 08    CMPD   #$08,X
CF5B: 62 0E       BCC    $CF6B
CF5D: 54 01 20    ADDD   #$0120
CF60: 4B 24 08    CMPD   #$08,X
CF63: 72 06       BCS    $CF6B
CF65: 59 54 39    STX    #$39,U
CF68: 68 FF 05    LBRA   $CE70
CF6B: 08 24 40    LEAX   #$40,X
CF6E: 4C 09 E0    CMPX   #$09E0
CF71: 72 C8       BCS    $CF3B
CF73: 8F          RTS
CF74: 82 C4 AC    CLR    <$AC
CF77: 60 05       BRA    $CF7E
CF79: 10 01       LDA    #$01
CF7B: 3A C4 AC    STA    <$AC
CF7E: 42 07 00    LDX    #$0700
CF81: 46 0E 00    LDU    #$0E00
CF84: 12 24 00    LDA    #$00,X
CF87: 7B 00 3B    LBEQ   $CFC5
CF8A: 12 24 3C    LDA    #$3C,X
CF8D: 34 02       CMPA   #$02
CF8F: 6A 00 33    LBCC   $CFC5
CF92: 41 24 0E    LDD    #$0E,X
CF95: 4A 70 00    CMPD   #$7000
CF98: 7A 00 2A    LBCS   $CFC5
CF9B: 41 54 08    LDD    #$08,U
CF9E: 56 00 20    SUBD   #$0020
CFA1: 4B 24 08    CMPD   #$08,X
CFA4: 62 1F       BCC    $CFC5
CFA6: 54 00 3A    ADDD   #$003A
CFA9: 4B 24 08    CMPD   #$08,X
CFAC: 72 17       BCS    $CFC5
CFAE: 12 C4 AC    LDA    <$AC
CFB1: 73 0C       BEQ    $CFBF
CFB3: 12 24 33    LDA    #$33,X
CFB6: 34 04       CMPA   #$04
CFB8: 62 05       BCC    $CFBF
CFBA: AB 00 6B    LBSR   $D028
CFBD: 60 06       BRA    $CFC5
CFBF: 12 C4 AC    LDA    <$AC
CFC2: AB 01 90    LBSR   $D155
CFC5: 08 24 40    LEAX   #$40,X
CFC8: 4C 09 A0    CMPX   #$09A0
CFCB: 72 B7       BCS    $CF84
CFCD: 8F          RTS
CFCE: 80          CLRA
CFCF: 81          CLRB
CFD0: 58 24 10    STD    #$10,X
CFD3: 58 24 14    STD    #$14,X
CFD6: 58 24 0B    STD    #$0B,X
CFD9: 58 24 09    STD    #$09,X
CFDC: 3A 24 38    STA    #$38,X
CFDF: 3A 24 07    STA    #$07,X
CFE2: 8F          RTS
CFE3: 8B 07 18 A8 INC    $18A8
CFE7: 44 0E 00    LDY    #$0E00
CFEA: 8B 34 06    INC    #$06,Y
CFED: 44 0C 00    LDY    #$0C00
CFF0: 8B 34 06    INC    #$06,Y
CFF3: 44 0B C0    LDY    #$0BC0
CFF6: 40 1F FF    LDD    #$1FFF
CFF9: 58 34 02    STD    #$02,Y
CFFC: 10 50       LDA    #$50
CFFE: 3A 07 18 A9 STA    $18A9
D002: AB FF C9    LBSR   $CFCE
D005: 44 0B C0    LDY    #$0BC0
D008: 41 34 08    LDD    #$08,Y
D00B: 54 00 10    ADDD   #$0010
D00E: 58 24 08    STD    #$08,X
D011: 10 77       LDA    #$77
D013: 3A 24 0E    STA    #$0E,X
D016: 40 31 FF    LDD    #$31FF
D019: 58 24 02    STD    #$02,X
D01C: 40 FF 00    LDD    #$FF00
D01F: 58 24 35    STD    #$35,X
D022: 10 03       LDA    #$03
D024: 3A 24 3C    STA    #$3C,X
D027: 8F          RTS
D028: AB FF D7    LBSR   $D002
D02B: 10 32       LDA    #$32
D02D: 3A 24 02    STA    #$02,X
D030: 8F          RTS
D031: 12 07 18 A8 LDA    $18A8
D035: 9C          ASLA
D036: 46 FB 89    LDU    #jump_table_fb89
D039: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=34]
D03B: 41 07 05 52 LDD    x_scroll_shadow_0552
D03F: 4A 00 D0    CMPD   #$00D0
D042: 72 35       BCS    $D079
D044: 10 01       LDA    #$01
D046: 3A 07 16 4B STA    $164B
D04A: 40 0E 40    LDD    #$0E40
D04D: 58 C4 AA    STD    <$AA
D050: 12 07 18 B3 LDA    $18B3
D054: 8B 07 18 B3 INC    $18B3
D058: AB 04 1F    LBSR   $D47A
D05B: 12 07 18 B3 LDA    $18B3
D05F: 8B 07 18 B3 INC    $18B3
D063: AB 04 14    LBSR   $D47A
D066: 47 C4 AA    LDU    <$AA
D069: 40 FE 80    LDD    #$FE80
D06C: 58 54 0B    STD    #$0B,U
D06F: 0A 54 40    LEAU   #$40,U
D072: 58 54 0B    STD    #$0B,U
D075: 8B 07 18 A8 INC    $18A8
D079: 8F          RTS
D07A: 46 0E 40    LDU    #$0E40
D07D: 41 54 08    LDD    #$08,U
D080: 4A 00 40    CMPD   #$0040
D083: 62 09       BCC    $D08E
D085: 40 0E C0    LDD    #$0EC0
D088: 58 C4 AA    STD    <$AA
D08B: AB FF C2    LBSR   $D050
D08E: 68 00 14    LBRA   $D0A5
D091: 46 0E C0    LDU    #$0EC0
D094: 41 54 08    LDD    #$08,U
D097: 4A 01 00    CMPD   #$0100
D09A: 62 09       BCC    $D0A5
D09C: 40 0F 40    LDD    #$0F40
D09F: 58 C4 AA    STD    <$AA
D0A2: AB FF AB    LBSR   $D050
D0A5: 8E 07 16 4B DEC    $164B
D0A9: 63 09       BNE    $D0B4
D0AB: 10 08       LDA    #$08
D0AD: 3A 07 16 4B STA    $164B
D0B1: AB 19 8E    LBSR   $EA42
D0B4: 46 0E 40    LDU    #$0E40
D0B7: AB 00 09    LBSR   $D0C3
D0BA: 46 0E C0    LDU    #$0EC0
D0BD: AB 00 03    LBSR   $D0C3
D0C0: 46 0F 40    LDU    #$0F40
D0C3: 12 54 00    LDA    #$00,U
D0C6: 73 28       BEQ    $D0F0
D0C8: 5B C4 AC    STU    <$AC
D0CB: 41 54 08    LDD    #$08,U
D0CE: 4A 00 78    CMPD   #$0078
D0D1: 72 03       BCS    $D0D6
D0D3: AB 00 1B    LBSR   $D0F1
D0D6: 47 C4 AC    LDU    <$AC
D0D9: 41 54 08    LDD    #$08,U
D0DC: 65 12       BPL    $D0F0
D0DE: 50 0F 40    CMPU   #$0F40
D0E1: 63 04       BNE    $D0E7
D0E3: 8B 07 18 A8 INC    $18A8
D0E7: AB 03 D4    LBSR   $D4BE
D0EA: 0A 54 40    LEAU   #$40,U
D0ED: 68 03 CE    LBRA   $D4BE
D0F0: 8F          RTS
D0F1: 42 07 00    LDX    #$0700
D0F4: 12 24 00    LDA    #$00,X
D0F7: 7B 00 51    LBEQ   $D14B
D0FA: 12 24 3C    LDA    #$3C,X
D0FD: 34 03       CMPA   #$03
D0FF: 7B 00 49    LBEQ   $D14B
D102: 41 54 08    LDD    #$08,U
D105: 4B 24 08    CMPD   #$08,X
D108: 6A 00 40    LBCC   $D14B
D10B: 54 00 64    ADDD   #$0064
D10E: 4B 24 08    CMPD   #$08,X
D111: 7A 00 37    LBCS   $D14B
D114: 12 54 0E    LDA    #$0E,U
D117: 36 24 0E    CMPA   #$0E,X
D11A: 6A 00 2E    LBCC   $D14B
D11D: 14 1E       ADDA   #$1E
D11F: 36 24 0E    CMPA   #$0E,X
D122: 7A 00 26    LBCS   $D14B
D125: 45 24 10    LDY    #$10,X
D128: 73 14       BEQ    $D13E
D12A: 1C 02       SUBA   #$02
D12C: 36 24 0E    CMPA   #$0E,X
D12F: 72 07       BCS    $D138
D131: 1C 1A       SUBA   #$1A
D133: 36 24 0E    CMPA   #$0E,X
D136: 72 06       BCS    $D13E
D138: 80          CLRA
D139: AB 00 19    LBSR   $D155
D13C: 60 0D       BRA    $D14B
D13E: 12 24 33    LDA    #$33,X
D141: 34 04       CMPA   #$04
D143: 62 F3       BCC    $D138
D145: AB 00 46    LBSR   $D18E
D148: AB 19 0B    LBSR   $EA56
D14B: 08 24 40    LEAX   #$40,X
D14E: 4C 09 A0    CMPX   #$09A0
D151: 7A FF A0    LBCS   $D0F4
D154: 8F          RTS
D155: 3A 24 07    STA    #$07,X
D158: 80          CLRA
D159: 81          CLRB
D15A: 58 24 10    STD    #$10,X
D15D: 3A 24 38    STA    #$38,X
D160: 8C          DECA
D161: 3A 24 32    STA    #$32,X
D164: 40 06 FF    LDD    #$06FF
D167: 58 24 02    STD    #$02,X
D16A: 40 FF 7F    LDD    #$FF7F
D16D: 58 24 35    STD    #$35,X
D170: 10 03       LDA    #$03
D172: 3A 24 3C    STA    #$3C,X
D175: 40 02 80    LDD    #$0280
D178: 58 24 14    STD    #$14,X
D17B: 12 24 07    LDA    #$07,X
D17E: 63 07       BNE    $D187
D180: 40 FD 80    LDD    #$FD80
D183: 58 24 0B    STD    #$0B,X
D186: 8F          RTS
D187: 40 02 80    LDD    #$0280
D18A: 58 24 0B    STD    #$0B,X
D18D: 8F          RTS
D18E: 80          CLRA
D18F: 81          CLRB
D190: 3A 24 07    STA    #$07,X
D193: 58 24 0B    STD    #$0B,X
D196: 58 24 10    STD    #$10,X
D199: 58 24 14    STD    #$14,X
D19C: 58 24 12    STD    #$12,X
D19F: 3A 24 38    STA    #$38,X
D1A2: 40 30 FF    LDD    #$30FF
D1A5: 58 24 02    STD    #$02,X
D1A8: 40 FF 2F    LDD    #$FF2F
D1AB: 58 24 35    STD    #$35,X
D1AE: 10 03       LDA    #$03
D1B0: 3A 24 3C    STA    #$3C,X
D1B3: 8F          RTS
D1B4: 12 07 16 37 LDA    $1637
D1B8: 63 18       BNE    $D1D2
D1BA: 8B 07 18 A8 INC    $18A8
D1BE: 12 07 18 B3 LDA    $18B3
D1C2: AB 02 B5    LBSR   $D47A
D1C5: 40 7F 00    LDD    #$7F00
D1C8: 42 0B C0    LDX    #$0BC0
D1CB: 58 24 12    STD    #$12,X
D1CE: 3A 07 18 A9 STA    $18A9
D1D2: 8F          RTS
D1D3: 8B 07 18 A8 INC    $18A8
D1D7: 68 18 CC    LBRA   $EAA6
D1DA: 42 0B C0    LDX    #$0BC0
D1DD: 40 00 2E    LDD    #$002E
D1E0: 58 24 14    STD    #$14,X
D1E3: 12 07 18 A9 LDA    $18A9
D1E7: 3A 24 12    STA    #$12,X
D1EA: 12 C4 11    LDA    <$11
D1ED: 24 03       ANDA   #$03
D1EF: 63 0A       BNE    $D1FB
D1F1: 8E 07 18 A9 DEC    $18A9
D1F5: 63 04       BNE    $D1FB
D1F7: 8B 07 18 A8 INC    $18A8
D1FB: 8F          RTS
D1FC: 42 0B C0    LDX    #$0BC0
D1FF: 82 24 12    CLR    #$12,X
D202: 8B 07 18 A8 INC    $18A8
D206: 8F          RTS
D207: 42 0B C0    LDX    #$0BC0
D20A: 12 24 00    LDA    #$00,X
D20D: 73 38       BEQ    $D247
D20F: 46 09 00    LDU    #$0900
D212: 12 54 00    LDA    #$00,U
D215: 73 28       BEQ    $D23F
D217: 12 54 02    LDA    #$02,U
D21A: 34 2D       CMPA   #$2D
D21C: 73 05       BEQ    $D223
D21E: 12 54 3C    LDA    #$3C,U
D221: 63 1C       BNE    $D23F
D223: 41 24 08    LDD    #$08,X
D226: 75 05       BMI    $D22D
D228: 4B 54 08    CMPD   #$08,U
D22B: 62 12       BCC    $D23F
D22D: 54 01 28    ADDD   #$0128
D230: 4B 54 08    CMPD   #$08,U
D233: 72 0A       BCS    $D23F
D235: 12 54 0E    LDA    #$0E,U
D238: 34 55       CMPA   #$55
D23A: 72 03       BCS    $D23F
D23C: AB 00 09    LBSR   $D248
D23F: 0A 54 40    LEAU   #$40,U
D242: 50 09 E0    CMPU   #$09E0
D245: 72 CB       BCS    $D212
D247: 8F          RTS
D248: 12 54 02    LDA    #$02,U
D24B: 34 2D       CMPA   #$2D
D24D: 73 0A       BEQ    $D259
D24F: 12 54 35    LDA    #$35,U
D252: 75 F3       BMI    $D247
D254: 40 2F FF    LDD    #$2FFF
D257: 60 03       BRA    $D25C
D259: 40 3E FF    LDD    #$3EFF
D25C: 58 54 02    STD    #$02,U
D25F: 80          CLRA
D260: 81          CLRB
D261: 58 54 0B    STD    #$0B,U
D264: 58 54 10    STD    #$10,U
D267: 3A 54 38    STA    #$38,U
D26A: 40 54 80    LDD    #$5480
D26D: 58 54 0E    STD    #$0E,U
D270: 40 FF 7F    LDD    #$FF7F
D273: 58 54 35    STD    #$35,U
D276: 10 03       LDA    #$03
D278: 3A 54 3C    STA    #$3C,U
D27B: 68 18 14    LBRA   $EA92
D27E: 12 07 18 A8 LDA    $18A8
D282: 9C          ASLA
D283: 46 FB 9B    LDU    #jump_table_fb9b
D286: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=25]
D288: 8B 07 18 A8 INC    $18A8
D28C: 82 07 18 A9 CLR    $18A9
D290: 8F          RTS
D291: 12 07 18 A9 LDA    $18A9
D295: 73 11       BEQ    $D2A8
D297: 8B 07 18 A8 INC    $18A8
D29B: 10 1C       LDA    #$1C
D29D: AB 01 DA    LBSR   $D47A
D2A0: 42 0E 40    LDX    #$0E40
D2A3: 10 FC       LDA    #$FC
D2A5: 3A 24 0B    STA    #$0B,X
D2A8: 8F          RTS
D2A9: 12 07 18 A8 LDA    $18A8
D2AD: 9C          ASLA
D2AE: 46 FB AD    LDU    #jump_table_fbad
D2B1: A8 D8       JMP    [A,U]	; [indirect_jump] [nb_entries=16]
D2B3: 58 54 0B    STD    #$0B,U
D2B6: 8F          RTS
D2B7: 8B 07 18 A8 INC    $18A8
D2BB: 46 0D 00    LDU    #$0D00
D2BE: 40 FD 00    LDD    #$FD00
D2C1: AA F0       BSR    $D2B3
D2C3: 0A 54 40    LEAU   #$40,U
D2C6: 40 FE E0    LDD    #$FEE0
D2C9: 60 E8       BRA    $D2B3
D2CB: 41 54 08    LDD    #$08,U
D2CE: 4B C4 AD    CMPD   <$AD
D2D1: 62 1D       BCC    $D2F0
D2D3: 41 54 0B    LDD    #$0B,U
D2D6: 73 18       BEQ    $D2F0
D2D8: 4A FE 50    CMPD   #$FE50
D2DB: 62 05       BCC    $D2E2
D2DD: 54 00 0C    ADDD   #$000C
D2E0: 60 0B       BRA    $D2ED
D2E2: 54 00 04    ADDD   #$0004
D2E5: 62 06       BCC    $D2ED
D2E7: 40 00 00    LDD    #$0000
D2EA: 3A 54 06    STA    #$06,U
D2ED: 58 54 0B    STD    #$0B,U
D2F0: 8F          RTS
D2F1: 46 0D 00    LDU    #$0D00
D2F4: 40 01 80    LDD    #$0180
D2F7: 58 C4 AD    STD    <$AD
D2FA: AA CF       BSR    $D2CB
D2FC: 41 54 0B    LDD    #$0B,U
D2FF: 63 04       BNE    $D305
D301: 8B 07 18 A8 INC    $18A8
D305: 0A 54 40    LEAU   #$40,U
D308: 40 01 80    LDD    #$0180
D30B: 58 C4 AD    STD    <$AD
D30E: 60 BB       BRA    $D2CB
D310: 41 07 05 52 LDD    x_scroll_shadow_0552
D314: 4A 01 30    CMPD   #$0130
D317: 72 2B       BCS    $D344
D319: 11 03       LDB    #$03
D31B: 3B C4 B9    STB    <$B9
D31E: 12 07 18 B3 LDA    $18B3
D322: 8B 07 18 B3 INC    $18B3
D326: AB 01 51    LBSR   $D47A
D329: 8E C4 B9    DEC    <$B9
D32C: 63 F0       BNE    $D31E
D32E: 8B 07 18 A8 INC    $18A8
D332: 46 0D C0    LDU    #$0DC0
D335: 40 FF FE    LDD    #$FFFE
D338: 3A 54 35    STA    #$35,U
D33B: 3A 54 F5    STA    #$-0B,U
D33E: 3B 54 CB    STB    #$-35,U
D341: 3B 54 4B    STB    #$4B,U
D344: 8F          RTS
D345: 46 0D C0    LDU    #$0DC0
D348: 12 54 00    LDA    #$00,U
D34B: 16 54 C0    ADDA   #$-40,U
D34E: 16 54 40    ADDA   #$40,U
D351: 63 05       BNE    $D358
D353: 8B 07 18 A8 INC    $18A8
D357: 8F          RTS
D358: 12 54 00    LDA    #$00,U
D35B: 73 02       BEQ    $D35F
D35D: AA 08       BSR    $D367
D35F: 0A 54 C0    LEAU   #$-40,U
D362: 12 54 00    LDA    #$00,U
D365: 73 DD       BEQ    $D344
D367: 12 54 35    LDA    #$35,U
D36A: 63 12       BNE    $D37E
D36C: 12 54 02    LDA    #$02,U
D36F: 34 1C       CMPA   #$1C
D371: 73 06       BEQ    $D379
D373: 81          CLRB
D374: 3B 54 0B    STB    #$0B,U
D377: 60 05       BRA    $D37E
D379: 11 FE       LDB    #$FE
D37B: 3B 54 0B    STB    #$0B,U
D37E: 8F          RTS
D37F: 46 0C 40    LDU    #$0C40
D382: 12 54 00    LDA    #$00,U
D385: 73 F7       BEQ    $D37E
D387: 8B 07 18 A8 INC    $18A8
D38B: 40 03 01    LDD    #$0301
D38E: 58 C4 AA    STD    <$AA
D391: 10 8D       LDA    #$8D
D393: 3A C4 AC    STA    <$AC
D396: 46 31 BC    LDU    #$31BC
D399: 5B C4 AD    STU    <$AD
D39C: 46 51 BC    LDU    #$51BC
D39F: 5B C4 AF    STU    <$AF
D3A2: 10 80       LDA    #$80
D3A4: 3A C4 BA    STA    <current_bank_ba
D3A7: 39 C4 BA    SETLN  <current_bank_ba
D3AA: AB D9 61    LBSR   $AD0E
D3AD: 40 03 02    LDD    #$0302
D3B0: 58 C4 AA    STD    <$AA
D3B3: 10 90       LDA    #$90
D3B5: 3A C4 AC    STA    <$AC
D3B8: 46 31 80    LDU    #$3180
D3BB: 5B C4 AD    STU    <$AD
D3BE: 46 51 80    LDU    #$5180
D3C1: 5B C4 AF    STU    <$AF
D3C4: 68 D9 47    LBRA   $AD0E
D3C7: AB F6 FD    LBSR   $CAC7
D3CA: AB 00 06    LBSR   $D3D3
D3CD: AB 00 3F    LBSR   $D40F
D3D0: 68 00 89    LBRA   $D45C
D3D3: 12 C4 D4    LDA    <$D4
D3D6: 34 02       CMPA   #$02
D3D8: 7B 00 33    LBEQ   $D40E
D3DB: 43 07 18 B4 LDX    $18B4
D3DF: 41 07 05 52 LDD    x_scroll_shadow_0552
D3E3: 4B 26       CMPD   ,X
D3E5: 72 27       BCS    $D40E
D3E7: 12 24 02    LDA    #$02,X
D3EA: 3A C4 AA    STA    <$AA
D3ED: 73 1F       BEQ    $D40E
D3EF: 47 07 18 B4 LDU    $18B4
D3F3: 0A 54 03    LEAU   #$03,U
D3F6: 5B 07 18 B4 STU    $18B4
D3FA: 34 F0       CMPA   #$F0
D3FC: 73 52       BEQ    $D450
D3FE: 12 07 18 B3 LDA    $18B3
D402: 8B 07 18 B3 INC    $18B3
D406: AB 00 71    LBSR   $D47A
D409: 8E C4 AA    DEC    <$AA
D40C: 63 F0       BNE    $D3FE
D40E: 8F          RTS
D40F: 12 C4 D4    LDA    <$D4
D412: 34 02       CMPA   #$02
D414: 63 06       BNE    $D41C
D416: 41 07 05 57 LDD    $0557
D41A: 75 33       BMI    $D44F
D41C: 43 07 18 B6 LDX    $18B6
D420: 41 07 05 57 LDD    $0557
D424: 4B 26       CMPD   ,X
D426: 72 27       BCS    $D44F
D428: 12 24 02    LDA    #$02,X
D42B: 3A C4 AA    STA    <$AA
D42E: 73 1F       BEQ    $D44F
D430: 47 07 18 B6 LDU    $18B6
D434: 0A 54 03    LEAU   #$03,U
D437: 5B 07 18 B6 STU    $18B6
D43B: 34 F0       CMPA   #$F0
D43D: 73 11       BEQ    $D450
D43F: 12 07 18 B3 LDA    $18B3
D443: 8B 07 18 B3 INC    $18B3
D447: AB 00 30    LBSR   $D47A
D44A: 8E C4 AA    DEC    <$AA
D44D: 63 F0       BNE    $D43F
D44F: 8F          RTS
D450: 40 01 70    LDD    #$0170
D453: 58 07 18 9E STD    $189E
D457: 8B 07 05 41 INC    $0541
D45B: 8F          RTS
D45C: 46 0A 00    LDU    #$0A00
D45F: 12 54 00    LDA    #$00,U
D462: 73 0D       BEQ    $D471
D464: 41 54 08    LDD    #$08,U
D467: 65 08       BPL    $D471
D469: 4A FF B0    CMPD   #$FFB0
D46C: 62 03       BCC    $D471
D46E: AB 00 4D    LBSR   $D4BE
D471: 0A 54 40    LEAU   #$40,U
D474: 50 0E 40    CMPU   #$0E40
D477: 72 E6       BCS    $D45F
D479: 8F          RTS
D47A: 0C 70       PUSHS  U,Y,X
D47C: AB F6 48    LBSR   $CAC7
D47F: 44 6C 93    LDY    #$6C93
D482: 9C          ASLA
D483: 3F 90       TFR    A,B
D485: 80          CLRA
D486: 45 B7       LDY    D,Y
D488: 43 31       LDX    ,Y++
D48A: 41 31       LDD    ,Y++
D48C: 3A 24 00    STA    #$00,X
D48F: 3B 24 02    STB    #$02,X
D492: 41 31       LDD    ,Y++
D494: 3A 24 20    STA    #$20,X
D497: 3B 24 07    STB    #$07,X
D49A: 41 31       LDD    ,Y++
D49C: 3A 24 33    STA    #$33,X
D49F: 3B 24 34    STB    #$34,X
D4A2: 13 07 18 AE LDB    $18AE
D4A6: 73 05       BEQ    $D4AD
D4A8: 80          CLRA
D4A9: 55 31       ADDD   ,Y++
D4AB: 60 02       BRA    $D4AF
D4AD: 41 31       LDD    ,Y++
D4AF: 58 24 08    STD    #$08,X
D4B2: 41 31       LDD    ,Y++
D4B4: 58 24 0D    STD    #$0D,X
D4B7: 10 FF       LDA    #$FF
D4B9: 3A 24 03    STA    #$03,X
D4BC: 0E F0       PULLS  X,Y,U,PC
D4BE: 5B 07 18 EE STU    $18EE
D4C2: 59 07 18 F0 STX    $18F0
D4C6: 5A 07 18 F2 STY    $18F2
D4CA: 10 20       LDA    #$20
D4CC: 3A 07 18 F4 STA    $18F4
D4D0: 80          CLRA
D4D1: 81          CLRB
D4D2: 58 51       STD    ,U++
D4D4: 8E 07 18 F4 DEC    $18F4
D4D8: 63 F8       BNE    $D4D2
D4DA: 47 07 18 EE LDU    $18EE
D4DE: 43 07 18 F0 LDX    $18F0
D4E2: 45 07 18 F2 LDY    $18F2
D4E6: 8F          RTS
D4E7: 10 87       LDA    #$87
D4E9: 3A C4 BA    STA    <current_bank_ba
D4EC: 39 C4 BA    SETLN  <current_bank_ba
D4EF: 12 07 05 06 LDA    $0506
D4F3: 73 2A       BEQ    $D51F
D4F5: 12 C4 D4    LDA    <$D4
D4F8: 8C          DECA
D4F9: 63 24       BNE    $D51F
D4FB: 44 0E 40    LDY    #$0E40
D4FE: 10 05       LDA    #$05
D500: 3A C4 AA    STA    <$AA
D503: 12 34 00    LDA    #$00,Y
D506: 73 0F       BEQ    $D517
D508: 41 34 05    LDD    #$05,Y
D50B: 56 0B 01    SUBD   #$0B01
D50E: 63 07       BNE    $D517
D510: 3A 34 00    STA    #$00,Y
D513: 8E 07 05 06 DEC    $0506
D517: 09 34 40    LEAY   #$40,Y
D51A: 8E C4 AA    DEC    <$AA
D51D: 63 E4       BNE    $D503
D51F: 42 06 94    LDX    #$0694
D522: 13 C4 D4    LDB    <$D4
D525: 12 A1       LDA    B,X
D527: 63 25       BNE    $D54E
D529: 42 6A 29    LDX    #$6A29
D52C: 9D          ASLB
D52D: 17 C4 D4    ADDB   <$D4
D530: 9D          ASLB
D531: B0          ABX
D532: AB 02 8F    LBSR   $D7C4
D535: 12 C4 B1    LDA    <$B1
D538: 73 14       BEQ    $D54E
D53A: 42 06 94    LDX    #$0694
D53D: 12 C4 D4    LDA    <$D4
D540: 8B A0       INC    A,X
D542: 12 C4 D4    LDA    <$D4
D545: 34 08       CMPA   #$08
D547: 63 05       BNE    $D54E
D549: 42 6A 5F    LDX    #$6A5F
D54C: 60 09       BRA    $D557
D54E: 43 07 06 80 LDX    $0680
D552: 12 26       LDA    ,X
D554: 7B 01 37    LBEQ   $D68E
D557: 12 C4 C5    LDA    <$C5
D55A: 13 C4 1C    LDB    <$1C
D55D: 73 03       BEQ    $D562
D55F: 89          INCA
D560: 60 04       BRA    $D566
D562: 16 07 05 26 ADDA   $0526
D566: 36 26       CMPA   ,X
D568: 7A 01 1C    LBCS   $D687
D56B: 12 C4 A2    LDA    <$A2
D56E: 24 08       ANDA   #$08
D570: 73 0D       BEQ    $D57F
D572: 12 24 04    LDA    #$04,X
D575: 34 10       CMPA   #$10
D577: 7B 01 0D    LBEQ   $D687
D57A: 34 0F       CMPA   #$0F
D57C: 7B 01 08    LBEQ   $D687
D57F: AB 02 42    LBSR   $D7C4
D582: 12 C4 B1    LDA    <$B1
D585: 7B 01 06    LBEQ   $D68E
D588: 12 C4 D4    LDA    <$D4
D58B: 34 07       CMPA   #$07
D58D: 73 57       BEQ    $D5E6
D58F: 34 03       CMPA   #$03
D591: 6B 00 EF    LBNE   $D683
D594: 3A C4 AA    STA    <$AA
D597: 47 07 06 80 LDU    $0680
D59B: 41 54 01    LDD    #$01,U
D59E: 46 FB CD    LDU    #$FBCD
D5A1: 4B 56       CMPD   ,U
D5A3: 73 0A       BEQ    $D5AF
D5A5: 0A 54 04    LEAU   #$04,U
D5A8: 8E C4 AA    DEC    <$AA
D5AB: 63 F4       BNE    $D5A1
D5AD: 60 2A       BRA    $D5D9
D5AF: 47 54 02    LDU    #$02,U
D5B2: 40 17 01    LDD    #$1701
D5B5: 3B 54 06    STB    #$06,U
D5B8: 87          NEGB
D5B9: 58 24 C2    STD    #$-3E,X
D5BC: 3B 24 D0    STB    #$-30,X
D5BF: 41 54 08    LDD    #$08,U
D5C2: 54 00 1D    ADDD   #$001D
D5C5: 58 24 C8    STD    #$-38,X
D5C8: 40 17 00    LDD    #$1700
D5CB: 58 24 D2    STD    #$-2E,X
D5CE: 10 10       LDA    #$10
D5D0: 3A 24 E1    STA    #$-1F,X
D5D3: AB 14 B2    LBSR   $EA88
D5D6: 68 00 AA    LBRA   $D683
D5D9: 40 49 48    LDD    #$4948
D5DC: 58 C4 AD    STD    <$AD
D5DF: 10 04       LDA    #$04
D5E1: 46 FB D9    LDU    #$FBD9
D5E4: 60 0B       BRA    $D5F1
D5E6: 40 0B 09    LDD    #$0B09
D5E9: 58 C4 AD    STD    <$AD
D5EC: 10 03       LDA    #$03
D5EE: 46 FB E1    LDU    #$FBE1
D5F1: 3A C4 AA    STA    <$AA
D5F4: 5B C4 AB    STU    <$AB
D5F7: 47 07 06 80 LDU    $0680
D5FB: 41 54 01    LDD    #$01,U
D5FE: 47 C4 AB    LDU    <$AB
D601: 4B 56       CMPD   ,U
D603: 73 0B       BEQ    $D610
D605: 0A 54 02    LEAU   #$02,U
D608: 8E C4 AA    DEC    <$AA
D60B: 63 F4       BNE    $D601
D60D: 68 00 73    LBRA   $D683
D610: 8B 24 E0    INC    #$-20,X
D613: 10 10       LDA    #$10
D615: 3A 24 C2    STA    #$-3E,X
D618: 12 24 CE    LDA    #$-32,X
D61B: 3A C4 AA    STA    <$AA
D61E: 08 24 DD    LEAX   #$-23,X
D621: 59 C4 AB    STX    <$AB
D624: 42 0E 40    LDX    #$0E40
D627: 12 24 00    LDA    #$00,X
D62A: 73 06       BEQ    $D632
D62C: 08 25 00 80 LEAX   #$0080,X
D630: 60 F5       BRA    $D627
D632: 09 34 C0    LEAY   #$-40,Y
D635: 46 00 40    LDU    #$0040
D638: B6          BMOVE  Y,X,U    ; => Y+=U, X+=U, U=0
D639: 40 01 E0    LDD    #$01E0
D63C: 58 24 C8    STD    #$-38,X
D63F: 12 C4 AA    LDA    <$AA
D642: 3A 24 CE    STA    #$-32,X
D645: 10 04       LDA    #$04
D647: 13 C4 AD    LDB    <$AD
D64A: 58 24 F3    STD    #$-0D,X
D64D: 40 FA 3E    LDD    #$FA3E
D650: 3A 24 CB    STA    #$-35,X
D653: 3B 24 C2    STB    #$-3E,X
D656: 09 34 C0    LEAY   #$-40,Y
D659: 46 00 40    LDU    #$0040
D65C: B6          BMOVE  Y,X,U
D65D: 40 01 E0    LDD    #$01E0
D660: 58 24 C8    STD    #$-38,X
D663: 12 C4 AA    LDA    <$AA
D666: 3A 24 CE    STA    #$-32,X
D669: 10 04       LDA    #$04
D66B: 13 C4 AE    LDB    <$AE
D66E: 58 24 F3    STD    #$-0D,X
D671: 40 FA 41    LDD    #$FA41
D674: 3A 24 CB    STA    #$-35,X
D677: 3B 24 C2    STB    #$-3E,X
D67A: 08 24 80    LEAX   #$-80,X
D67D: 59 CC AB    STX    [<$AB]
D680: AB 13 FB    LBSR   $EA7E
D683: 43 07 06 80 LDX    $0680
D687: 08 24 06    LEAX   #$06,X
D68A: 59 07 06 80 STX    $0680
D68E: 12 C4 D4    LDA    <$D4
D691: 34 09       CMPA   #$09
D693: 6A 00 7C    LBCC   $D712
D696: 46 FC 49    LDU    #$FC49
D699: 9C          ASLA
D69A: 41 D8       LDD    [A,U]
D69C: 4A 03 85    CMPD   #$0385
D69F: 6A 00 70    LBCC   $D712
D6A2: 4A 01 C4    CMPD   #$01C4
D6A5: 62 07       BCC    $D6AE
D6A7: 12 C4 D4    LDA    <$D4
D6AA: 8C          DECA
D6AB: 7B 00 64    LBEQ   $D712
D6AE: 1D 04       SUBB   #$04
D6B0: 25 3F       ANDB   #$3F
D6B2: 6B 00 5D    LBNE   $D712
D6B5: 12 C4 C5    LDA    <$C5
D6B8: 7B 00 57    LBEQ   $D712
D6BB: 7D 00 54    LBMI   $D712
D6BE: 1E 07 06 93 SUBA   $0693
D6C2: 79 00 4D    LBLS   $D712
D6C5: 11 07       LDB    #$07
D6C7: 58 C4 AC    STD    <$AC
D6CA: 42 FC 37    LDX    #$FC37
D6CD: 12 C4 D4    LDA    <$D4
D6D0: 9C          ASLA
D6D1: 41 A0       LDD    A,X
D6D3: 58 C4 AA    STD    <$AA
D6D6: 40 01 B0    LDD    #$01B0
D6D9: 58 C4 AE    STD    <$AE
D6DC: 11 45       LDB    #$45
D6DE: 12 C4 D4    LDA    <$D4
D6E1: 34 03       CMPA   #$03
D6E3: 73 06       BEQ    $D6EB
D6E5: 24 03       ANDA   #$03
D6E7: 73 02       BEQ    $D6EB
D6E9: 11 05       LDB    #$05
D6EB: 3B C4 B0    STB    <$B0
D6EE: 42 07 00    LDX    #$0700
D6F1: 44 FC 27    LDY    #$FC27
D6F4: 12 24 00    LDA    #$00,X
D6F7: 63 11       BNE    $D70A
D6F9: 09 34 C0    LEAY   #$-40,Y
D6FC: AB 01 3F    LBSR   $D83E
D6FF: 8B 07 06 93 INC    $0693
D703: 8E C4 AC    DEC    <$AC
D706: 63 05       BNE    $D70D
D708: 60 08       BRA    $D712
D70A: 08 24 40    LEAX   #$40,X
D70D: 8E C4 AD    DEC    <$AD
D710: 63 E2       BNE    $D6F4
D712: 82 07 06 82 CLR    $0682
D716: 44 07 00    LDY    #$0700
D719: 12 34 00    LDA    #$00,Y
D71C: 73 27       BEQ    $D745
D71E: 12 34 0E    LDA    #$0E,Y
D721: 1C 10       SUBA   #$10
D723: 34 A0       CMPA   #$A0
D725: 72 05       BCS    $D72C
D727: 82 34 00    CLR    #$00,Y
D72A: 60 19       BRA    $D745
D72C: AB 02 B9    LBSR   $D9E8
D72F: 12 34 01    LDA    #$01,Y
D732: 63 11       BNE    $D745
D734: 41 34 14    LDD    #$14,Y
D737: 63 0C       BNE    $D745
D739: 42 06 81    LDX    #$0681
D73C: 8B 24 01    INC    #$01,X
D73F: 12 24 01    LDA    #$01,X
D742: 9C          ASLA
D743: 5A A0       STY    A,X
D745: 09 34 40    LEAY   #$40,Y
D748: 4E 08 C0    CMPY   #$08C0
D74B: 71 CC       BLS    $D719
D74D: 44 06 83    LDY    #$0683
D750: 12 34 FF    LDA    #$-01,Y
D753: 7B 00 6B    LBEQ   $D7C1
D756: 8C          DECA
D757: 7B 00 67    LBEQ   $D7C1
D75A: 8C          DECA
D75B: 3A C4 AA    STA    <$AA
D75E: 12 C4 AA    LDA    <$AA
D761: 3A C4 AB    STA    <$AB
D764: 89          INCA
D765: 9C          ASLA
D766: 43 B0       LDX    A,Y
D768: 12 C4 AB    LDA    <$AB
D76B: 9C          ASLA
D76C: 47 B0       LDU    A,Y
D76E: 41 24 08    LDD    #$08,X
D771: 57 54 08    SUBD   #$08,U
D774: 54 00 18    ADDD   #$0018
D777: 4A 00 30    CMPD   #$0030
D77A: 61 39       BHI    $D7B5
D77C: 41 24 0D    LDD    #$0D,X
D77F: 57 54 0D    SUBD   #$0D,U
D782: 54 00 0C    ADDD   #$000C
D785: 4A 00 18    CMPD   #$0018
D788: 61 2B       BHI    $D7B5
D78A: 12 C4 10    LDA    <$10
D78D: 2E C4 11    EORA   <$11
D790: 2E 24 3D    EORA   #$3D,X
D793: 24 3F       ANDA   #$3F
D795: 13 24 35    LDB    #$35,X
D798: 63 0D       BNE    $D7A7
D79A: 13 24 3C    LDB    #$3C,X
D79D: 63 16       BNE    $D7B5
D79F: 3A 24 22    STA    #$22,X
D7A2: 3B 24 21    STB    #$21,X
D7A5: 60 0E       BRA    $D7B5
D7A7: 13 54 35    LDB    #$35,U
D7AA: 33 54 3C    ORB    #$3C,U
D7AD: 63 06       BNE    $D7B5
D7AF: 3A 54 22    STA    #$22,U
D7B2: 3B 54 21    STB    #$21,U
D7B5: 8E C4 AB    DEC    <$AB
D7B8: 6D FF AD    LBPL   $D768
D7BB: 8E C4 AA    DEC    <$AA
D7BE: 6D FF 9D    LBPL   $D75E
D7C1: 68 0D 9D    LBRA   $E561
D7C4: 82 C4 B1    CLR    <$B1
D7C7: 46 FC 49    LDU    #$FC49
D7CA: 13 C4 D4    LDB    <$D4
D7CD: 9D          ASLB
D7CE: 47 D9       LDU    [B,U]
D7D0: 0A 55 01 B0 LEAU   #$01B0,U
D7D4: 51 24 01    CMPU   #$01,X
D7D7: 72 4E       BCS    $D827
D7D9: 12 24 05    LDA    #$05,X
D7DC: 3A C4 B0    STA    <$B0
D7DF: 43 24 03    LDX    #$03,X
D7E2: 59 C4 AA    STX    <$AA
D7E5: 42 FC 25    LDX    #$FC25
D7E8: B0          ABX
D7E9: 40 01 B0    LDD    #$01B0
D7EC: 51 26       CMPU   ,X
D7EE: 71 03       BLS    $D7F3
D7F0: 40 00 50    LDD    #$0050
D7F3: 58 C4 AE    STD    <$AE
D7F6: 12 C4 AB    LDA    <$AB
D7F9: 34 12       CMPA   #$12
D7FB: 72 1A       BCS    $D817
D7FD: 34 19       CMPA   #$19
D7FF: 62 16       BCC    $D817
D801: 13 C4 D4    LDB    <$D4
D804: 35 09       CMPB   #$09
D806: 73 0F       BEQ    $D817
D808: 34 14       CMPA   #$14
D80A: 73 06       BEQ    $D812
D80C: 12 07 16 37 LDA    $1637
D810: 63 15       BNE    $D827
D812: 42 08 C0    LDX    #$08C0
D815: 60 11       BRA    $D828
D817: 42 07 00    LDX    #$0700
D81A: 10 07       LDA    #$07
D81C: 13 24 00    LDB    #$00,X
D81F: 73 07       BEQ    $D828
D821: 08 24 40    LEAX   #$40,X
D824: 8C          DECA
D825: 63 F5       BNE    $D81C
D827: 8F          RTS
D828: 44 FB E7    LDY    #$FBE7
D82B: AA 11       BSR    $D83E
D82D: 8B C4 B1    INC    <$B1
D830: 12 C4 AB    LDA    <$AB
D833: 34 12       CMPA   #$12
D835: 72 F0       BCS    $D827
D837: 34 19       CMPA   #$19
D839: 61 EC       BHI    $D827
D83B: 68 87 C2    LBRA   $6000
D83E: 46 00 40    LDU    #$0040
D841: B6          BMOVE  Y,X,U
D842: 41 C4 AE    LDD    <$AE
D845: 58 24 C8    STD    #$-38,X
D848: 12 C4 AA    LDA    <$AA
D84B: 3A 24 CE    STA    #$-32,X
D84E: 12 C4 AB    LDA    <$AB
D851: 13 C4 B0    LDB    <$B0
D854: 58 24 F3    STD    #$-0D,X
D857: 13 C4 D4    LDB    <$D4
D85A: 35 09       CMPB   #$09
D85C: 63 0F       BNE    $D86D
D85E: 34 12       CMPA   #$12
D860: 72 0B       BCS    $D86D
D862: 12 C4 C5    LDA    <$C5
D865: 9C          ASLA
D866: 9C          ASLA
D867: 9C          ASLA
D868: 9C          ASLA
D869: 14 10       ADDA   #$10
D86B: 60 10       BRA    $D87D
D86D: 46 6A 60    LDU    #$6A60
D870: 12 D0       LDA    A,U
D872: 13 07 05 26 LDB    $0526
D876: 9D          ASLB
D877: 9D          ASLB
D878: 9D          ASLB
D879: 9D          ASLB
D87A: 15 CF       ADDB   #$CF
D87C: B3          MUL
D87D: 3A 24 E0    STA    #$-20,X
D880: 8F          RTS

D9E8: 12 34 20    LDA    #$20,Y
D9EB: 6B 00 A6    LBNE   $DA94
D9EE: 12 34 01    LDA    #$01,Y
D9F1: 63 08       BNE    $D9FB
D9F3: 08 36       LEAX   ,Y
D9F5: AB 0C FA    LBSR   $E6F2
D9F8: 68 00 88    LBRA   $DA83
D9FB: 8E 34 01    DEC    #$01,Y
D9FE: 6B 00 81    LBNE   $DA82
DA01: 82 34 00    CLR    #$00,Y
DA04: 12 34 34    LDA    #$34,Y
DA07: 24 0F       ANDA   #$0F
DA09: 34 05       CMPA   #$05
DA0B: 63 0A       BNE    $DA17
DA0D: 8E 07 06 93 DEC    $0693
DA11: 65 04       BPL    $DA17
DA13: 82 07 06 93 CLR    $0693
DA17: 42 6A 76    LDX    #$6A76
DA1A: 12 34 33    LDA    #$33,Y
DA1D: 12 A0       LDA    A,X
DA1F: 73 61       BEQ    $DA82
DA21: 42 0A 00    LDX    #$0A00
DA24: 11 07       LDB    #$07
DA26: 92 24 00    TST    #$00,X
DA29: 73 08       BEQ    $DA33
DA2B: 8D          DECB
DA2C: 73 54       BEQ    $DA82
DA2E: 08 24 40    LEAX   #$40,X
DA31: 60 F3       BRA    $DA26
DA33: 3A 24 18    STA    #$18,X
DA36: 14 35       ADDA   #$35
DA38: 11 FF       LDB    #$FF
DA3A: 58 24 02    STD    #$02,X
DA3D: 3B 24 3B    STB    #$3B,X
DA40: 40 02 00    LDD    #$0200
DA43: 58 24 25    STD    #$25,X
DA46: 82 24 01    CLR    #$01,X
DA49: 8B 24 00    INC    #$00,X
DA4C: 12 34 08    LDA    #$08,Y
DA4F: 3A 24 08    STA    #$08,X
DA52: 41 34 09    LDD    #$09,Y
DA55: 58 24 09    STD    #$09,X
DA58: 12 34 0D    LDA    #$0D,Y
DA5B: 3A 24 0D    STA    #$0D,X
DA5E: 41 34 0E    LDD    #$0E,Y
DA61: 58 24 0E    STD    #$0E,X
DA64: 80          CLRA
DA65: 81          CLRB
DA66: 58 24 0B    STD    #$0B,X
DA69: 58 24 10    STD    #$10,X
DA6C: 58 24 14    STD    #$14,X
DA6F: 58 24 12    STD    #$12,X
DA72: 13 34 34    LDB    #$34,Y
DA75: 12 24 18    LDA    #$18,X
DA78: 8C          DECA
DA79: 63 02       BNE    $DA7D
DA7B: 25 40       ANDB   #$40
DA7D: 10 04       LDA    #$04
DA7F: 58 24 33    STD    #$33,X
DA82: 8F          RTS
DA83: AB EE C2    LBSR   $C948
DA86: 12 24 3B    LDA    #$3B,X
DA89: 75 08       BMI    $DA93
DA8B: 80          CLRA
DA8C: 81          CLRB
DA8D: 58 34 0B    STD    #$0B,Y
DA90: 58 34 10    STD    #$10,Y
DA93: 8F          RTS
DA94: 12 34 33    LDA    #$33,Y
DA97: 34 15       CMPA   #$15
DA99: 63 11       BNE    $DAAC
DA9B: 12 C4 11    LDA    <$11
DA9E: 24 07       ANDA   #$07
DAA0: 63 0A       BNE    $DAAC
DAA2: 12 C4 D4    LDA    <$D4
DAA5: 34 09       CMPA   #$09
DAA7: 73 03       BEQ    $DAAC
DAA9: AB 10 13    LBSR   $EABF
DAAC: 12 34 35    LDA    #$35,Y
DAAF: 7B 03 D4    LBEQ   $DE86
DAB2: 65 22       BPL    $DAD6
DAB4: 08 36       LEAX   ,Y
DAB6: AB ED D7    LBSR   $C890
DAB9: 12 24 3B    LDA    #$3B,X
DABC: 75 17       BMI    $DAD5
DABE: 46 00 00    LDU    #$0000
DAC1: 93          LSRA
DAC2: 62 07       BCC    $DACB
DAC4: 5B 24 0B    STU    #$0B,X
DAC7: 5B 24 10    STU    #$10,X
DACA: 8F          RTS
DACB: 93          LSRA
DACC: 62 04       BCC    $DAD2
DACE: 5B 24 0B    STU    #$0B,X
DAD1: 8F          RTS
DAD2: 5B 24 10    STU    #$10,X
DAD5: 8F          RTS
DAD6: 41 34 05    LDD    #$05,Y
DAD9: 4A 00 01    CMPD   #$0001
DADC: 63 1F       BNE    $DAFD
DADE: 42 FC 5D    LDX    #table_fc5d
DAE1: 10 16       LDA    #$16
DAE3: 3A C4 AA    STA    <$AA
DAE6: 12 34 33    LDA    #$33,Y
DAE9: 13 34 02    LDB    #$02,Y
DAEC: 4B 26       CMPD   ,X
DAEE: 63 05       BNE    $DAF5
DAF0: A9 2C 02    JSR    [#$02,X]
DAF3: 60 08       BRA    $DAFD
DAF5: 08 24 04    LEAX   #$04,X
DAF8: 8E C4 AA    DEC    <$AA
DAFB: 63 EF       BNE    $DAEC
DAFD: 12 34 33    LDA    #$33,Y
DB00: 13 34 02    LDB    #$02,Y
DB03: 34 0C       CMPA   #$0C
DB05: 63 08       BNE    $DB0F
DB07: 1D 19       SUBB   #$19
DB09: 35 01       CMPB   #$01
DB0B: 61 38       BHI    $DB45
DB0D: 60 0A       BRA    $DB19
DB0F: 4A 0A 17    CMPD   #$0A17
DB12: 73 05       BEQ    $DB19
DB14: 4A 0E 14    CMPD   #$0E14
DB17: 63 2C       BNE    $DB45
DB19: 08 36       LEAX   ,Y
DB1B: AB EE 2A    LBSR   $C948
DB1E: 09 26       LEAY   ,X
DB20: 12 34 3B    LDA    #$3B,Y
DB23: 75 20       BMI    $DB45
DB25: 13 34 33    LDB    #$33,Y
DB28: 35 0C       CMPB   #$0C
DB2A: 73 14       BEQ    $DB40
DB2C: 35 0E       CMPB   #$0E
DB2E: 73 10       BEQ    $DB40
DB30: 8C          DECA
DB31: 3A 34 2B    STA    #$2B,Y
DB34: 3A 34 2A    STA    #$2A,Y
DB37: 82 34 35    CLR    #$35,Y
DB3A: AB 04 CD    LBSR   $E00A
DB3D: 68 05 63    LBRA   $E0A3
DB40: 80          CLRA
DB41: 81          CLRB
DB42: 58 34 0B    STD    #$0B,Y
DB45: 12 34 33    LDA    #$33,Y
DB48: 34 10       CMPA   #$10
DB4A: 71 03       BLS    $DB4F
DB4C: AB 86 26    LBSR   $6175
DB4F: 41 34 2A    LDD    #$2A,Y
DB52: 7B 00 F9    LBEQ   $DC4E
DB55: 8E 34 2A    DEC    #$2A,Y
DB58: 65 29       BPL    $DB83
DB5A: 8E 34 2B    DEC    #$2B,Y
DB5D: 75 25       BMI    $DB84
DB5F: 6B 00 EC    LBNE   $DC4E
DB62: 82 34 27    CLR    #$27,Y
DB65: 12 34 02    LDA    #$02,Y
DB68: 34 16       CMPA   #$16
DB6A: 63 17       BNE    $DB83
DB6C: 12 34 33    LDA    #$33,Y
DB6F: 34 0A       CMPA   #$0A
DB71: 73 04       BEQ    $DB77
DB73: 34 0B       CMPA   #$0B
DB75: 63 0C       BNE    $DB83
DB77: 40 00 FF    LDD    #$00FF
DB7A: 58 34 02    STD    #$02,Y
DB7D: 3A 34 21    STA    #$21,Y
DB80: 3A 34 35    STA    #$35,Y
DB83: 8F          RTS
DB84: 12 34 33    LDA    #$33,Y
DB87: 13 34 02    LDB    #$02,Y
DB8A: 4A 0A 16    CMPD   #$0A16
DB8D: 73 05       BEQ    $DB94
DB8F: 4A 0B 16    CMPD   #$0B16
DB92: 63 51       BNE    $DBE5
DB94: 41 34 05    LDD    #$05,Y
DB97: 4A 01 01    CMPD   #$0101
DB9A: 63 48       BNE    $DBE4
DB9C: 10 3B       LDA    #$3B
DB9E: 13 34 07    LDB    #$07,Y
DBA1: 63 01       BNE    $DBA4
DBA3: 86          NEGA
DBA4: 43 34 28    LDX    #$28,Y
DBA7: 3A 24 0B    STA    #$0B,X
DBAA: 41 24 08    LDD    #$08,X
DBAD: 99          ASRA
DBAE: 97          RORB
DBAF: 35 60       CMPB   #$60
DBB1: 72 04       BCS    $DBB7
DBB3: 35 A0       CMPB   #$A0
DBB5: 72 05       BCS    $DBBC
DBB7: 2F 24 0B    EORB   #$0B,X
DBBA: 75 0E       BMI    $DBCA
DBBC: 5A C4 AA    STY    <$AA
DBBF: AB ED 86    LBSR   $C948
DBC2: 45 C4 AA    LDY    <$AA
DBC5: 12 24 3B    LDA    #$3B,X
DBC8: 75 0A       BMI    $DBD4
DBCA: 12 34 07    LDA    #$07,Y
DBCD: 2C 01       EORA   #$01
DBCF: 3A 34 07    STA    #$07,Y
DBD2: 60 0A       BRA    $DBDE
DBD4: 13 24 0B    LDB    #$0B,X
DBD7: B2          SEX
DBD8: 55 24 08    ADDD   #$08,X
DBDB: 58 24 08    STD    #$08,X
DBDE: 82 24 0B    CLR    #$0B,X
DBE1: 82 34 3C    CLR    #$3C,Y
DBE4: 8F          RTS
DBE5: 12 34 38    LDA    #$38,Y
DBE8: 34 0E       CMPA   #$0E
DBEA: 63 32       BNE    $DC1E
DBEC: 43 34 39    LDX    #$39,Y
DBEF: 73 4B       BEQ    $DC3C
DBF1: 4F 24 39    CMPY   #$39,X
DBF4: 63 46       BNE    $DC3C
DBF6: 12 24 35    LDA    #$35,X
DBF9: 65 41       BPL    $DC3C
DBFB: 12 34 2A    LDA    #$2A,Y
DBFE: 13 34 33    LDB    #$33,Y
DC01: 4A E4 05    CMPD   #$E405
DC04: 73 19       BEQ    $DC1F
DC06: 4A E2 0F    CMPD   #$E20F
DC09: 7B 06 A7    LBEQ   $E2B3
DC0C: 4A DC 0E    CMPD   #$DC0E
DC0F: 7B 06 A1    LBEQ   $E2B3
DC12: 4A D0 10    CMPD   #$D010
DC15: 7B 06 9B    LBEQ   $E2B3
DC18: 4A D0 0B    CMPD   #$D00B
DC1B: 7B 06 95    LBEQ   $E2B3
DC1E: 8F          RTS
DC1F: 12 34 27    LDA    #$27,Y
DC22: 34 02       CMPA   #$02
DC24: 6B 06 8C    LBNE   $E2B3
DC27: 40 00 FF    LDD    #$00FF
DC2A: 58 24 02    STD    #$02,X
DC2D: 3A 24 35    STA    #$35,X
DC30: 3A 24 20    STA    #$20,X
DC33: 3A 24 21    STA    #$21,X
DC36: 3A 24 22    STA    #$22,X
DC39: 68 06 77    LBRA   $E2B3
DC3C: 40 00 FF    LDD    #$00FF
DC3F: 58 34 02    STD    #$02,Y
DC42: 3A 34 21    STA    #$21,Y
DC45: 3A 34 35    STA    #$35,Y
DC48: 11 40       LDB    #$40
DC4A: 3B 34 22    STB    #$22,Y
DC4D: 8F          RTS
DC4E: 08 36       LEAX   ,Y
DC50: AB 0B 4B    LBSR   $E79E
DC53: 09 26       LEAY   ,X
DC55: 47 34 39    LDU    #$39,Y
DC58: 73 2A       BEQ    $DC84
DC5A: 12 54 35    LDA    #$35,U
DC5D: 65 26       BPL    $DC85
DC5F: 12 34 38    LDA    #$38,Y
DC62: 1C 0E       SUBA   #$0E
DC64: 63 1E       BNE    $DC84
DC66: 4F 54 39    CMPY   #$39,U
DC69: 73 46       BEQ    $DCB1
DC6B: 43 54 39    LDX    #$39,U
DC6E: 13 24 38    LDB    #$38,X
DC71: 1D 0E       SUBB   #$0E
DC73: 63 3C       BNE    $DCB1
DC75: 8D          DECB
DC76: 58 34 02    STD    #$02,Y
DC79: 3A 34 21    STA    #$21,Y
DC7C: 3A 34 35    STA    #$35,Y
DC7F: 10 40       LDA    #$40
DC81: 3A 34 22    STA    #$22,Y
DC84: 8F          RTS
DC85: 12 54 38    LDA    #$38,U
DC88: 1C 0E       SUBA   #$0E
DC8A: 63 25       BNE    $DCB1
DC8C: 43 54 39    LDX    #$39,U
DC8F: 73 20       BEQ    $DCB1
DC91: 13 24 35    LDB    #$35,X
DC94: 65 1B       BPL    $DCB1
DC96: 51 24 39    CMPU   #$39,X
DC99: 63 16       BNE    $DCB1
DC9B: 58 24 02    STD    #$02,X
DC9E: 3A 24 21    STA    #$21,X
DCA1: 3A 24 35    STA    #$35,X
DCA4: 13 24 33    LDB    #$33,X
DCA7: 35 03       CMPB   #$03
DCA9: 61 06       BHI    $DCB1
DCAB: 3A 24 20    STA    #$20,X
DCAE: 3A 24 22    STA    #$22,X
DCB1: 12 34 38    LDA    #$38,Y
DCB4: 1C 0E       SUBA   #$0E
DCB6: 73 05       BEQ    $DCBD
DCB8: 80          CLRA
DCB9: 81          CLRB
DCBA: 58 34 39    STD    #$39,Y
DCBD: 42 D8 77    LDX    #table_d877
DCC0: 13 34 33    LDB    #$33,Y
DCC3: 9D          ASLB
DCC4: 43 A1       LDX    B,X
DCC6: 13 34 38    LDB    #$38,Y
DCC9: 9D          ASLB
DCCA: 17 34 38    ADDB   #$38,Y
DCCD: B0          ABX
DCCE: 13 26       LDB    ,X
DCD0: 73 0D       BEQ    $DCDF
DCD2: 12 54 33    LDA    #$33,U
DCD5: AB 0C 97    LBSR   $E96F
DCD8: 43 24 01    LDX    #$01,X	; [breakpoint]
DCDB: 73 02       BEQ    $DCDF
DCDD: A9 26       JSR    ,X			; [direct_jump] [nb_entries=127]
DCDF: 12 34 38    LDA    #$38,Y
DCE2: 34 0E       CMPA   #$0E
DCE4: 63 7D       BNE    $DD63
DCE6: 12 34 07    LDA    #$07,Y
DCE9: 2C 01       EORA   #$01
DCEB: 13 34 33    LDB    #$33,Y
DCEE: 35 10       CMPB   #$10
DCF0: 73 04       BEQ    $DCF6
DCF2: 35 0F       CMPB   #$0F
DCF4: 63 05       BNE    $DCFB
DCF6: 3A 54 07    STA    #$07,U
DCF9: 60 7F       BRA    $DD7A
DCFB: 08 56       LEAX   ,U
DCFD: 3A 54 07    STA    #$07,U
DD00: 73 0A       BEQ    $DD0C
DD02: 40 00 10    LDD    #$0010
DD05: 58 C4 AA    STD    <$AA
DD08: 3E 10       EXG    A,B
DD0A: 60 09       BRA    $DD15
DD0C: 40 FF F0    LDD    #$FFF0
DD0F: 58 C4 AA    STD    <$AA
DD12: 40 F0 00    LDD    #$F000
DD15: 55 34 09    ADDD   #$09,Y
DD18: 57 24 09    SUBD   #$09,X
DD1B: 58 24 0B    STD    #$0B,X
DD1E: 41 34 0E    LDD    #$0E,Y
DD21: 57 24 0E    SUBD   #$0E,X
DD24: 58 24 10    STD    #$10,X
DD27: AB EC 1E    LBSR   $C948
DD2A: 12 24 3B    LDA    #$3B,X
DD2D: 65 17       BPL    $DD46
DD2F: 41 34 08    LDD    #$08,Y
DD32: 55 C4 AA    ADDD   <$AA
DD35: 58 24 08    STD    #$08,X
DD38: 12 34 0A    LDA    #$0A,Y
DD3B: 3A 24 0A    STA    #$0A,X
DD3E: 41 34 0E    LDD    #$0E,Y
DD41: 58 24 0E    STD    #$0E,X
DD44: 60 15       BRA    $DD5B
DD46: 41 24 08    LDD    #$08,X
DD49: 57 C4 AA    SUBD   <$AA
DD4C: 58 34 08    STD    #$08,Y
DD4F: 12 24 0A    LDA    #$0A,X
DD52: 3A 34 0A    STA    #$0A,Y
DD55: 41 24 0E    LDD    #$0E,X
DD58: 58 34 0E    STD    #$0E,Y
DD5B: 80          CLRA
DD5C: 81          CLRB
DD5D: 58 24 0B    STD    #$0B,X
DD60: 58 24 10    STD    #$10,X
DD63: 12 34 02    LDA    #$02,Y
DD66: 34 16       CMPA   #$16
DD68: 63 24       BNE    $DD8E
DD6A: 12 34 33    LDA    #$33,Y
DD6D: 34 0A       CMPA   #$0A
DD6F: 73 04       BEQ    $DD75
DD71: 34 0B       CMPA   #$0B
DD73: 63 19       BNE    $DD8E
DD75: 10 03       LDA    #$03
DD77: 3A 34 3C    STA    #$3C,Y
DD7A: 41 34 08    LDD    #$08,Y
DD7D: 58 54 08    STD    #$08,U
DD80: 41 34 0D    LDD    #$0D,Y
DD83: 58 54 0D    STD    #$0D,U
DD86: 80          CLRA
DD87: 81          CLRB
DD88: 58 54 0B    STD    #$0B,U
DD8B: 58 54 10    STD    #$10,U
DD8E: 41 34 2A    LDD    #$2A,Y
DD91: 73 0F       BEQ    $DDA2
DD93: 12 34 27    LDA    #$27,Y
DD96: 75 0A       BMI    $DDA2
DD98: 8B 34 27    INC    #$27,Y
DD9B: 12 34 27    LDA    #$27,Y
DD9E: 34 02       CMPA   #$02
DDA0: 71 03       BLS    $DDA5
DDA2: 82 34 27    CLR    #$27,Y
DDA5: 82 34 2B    CLR    #$2B,Y
DDA8: 5A 54 39    STY    #$39,U
DDAB: 5B 34 28    STU    #$28,Y
DDAE: 42 6A 87    LDX    #$6A87
DDB1: 12 34 33    LDA    #$33,Y
DDB4: 9C          ASLA
DDB5: 43 A0       LDX    A,X
DDB7: 81          CLRB
DDB8: 12 34 38    LDA    #$38,Y
DDBB: 63 03       BNE    $DDC0
DDBD: 13 54 32    LDB    #$32,U
DDC0: 3B C4 AA    STB    <$AA
DDC3: 9C          ASLA
DDC4: 16 34 07    ADDA   #$07,Y
DDC7: 2E 54 07    EORA   #$07,U
DDCA: 12 A0       LDA    A,X
DDCC: 7D 00 B6    LBMI   $DE85
DDCF: 16 C4 AA    ADDA   <$AA
DDD2: 11 FF       LDB    #$FF
DDD4: 58 54 02    STD    #$02,U
DDD7: 3B 54 35    STB    #$35,U
DDDA: 80          CLRA
DDDB: 81          CLRB
DDDC: 58 54 0B    STD    #$0B,U
DDDF: 58 54 10    STD    #$10,U
DDE2: 58 54 14    STD    #$14,U
DDE5: 58 54 12    STD    #$12,U
DDE8: 12 34 33    LDA    #$33,Y
DDEB: 13 34 02    LDB    #$02,Y
DDEE: 4A 0C 18    CMPD   #$0C18
DDF1: 63 09       BNE    $DDFC
DDF3: 40 40 03    LDD    #$4003
DDF6: 3A 54 36    STA    #$36,U
DDF9: 3B 54 3C    STB    #$3C,U
DDFC: 12 34 27    LDA    #$27,Y
DDFF: 6B 00 83    LBNE   $DE85
DE02: 12 34 38    LDA    #$38,Y
DE05: 73 09       BEQ    $DE10
DE07: 34 0E       CMPA   #$0E
DE09: 73 05       BEQ    $DE10
DE0B: 10 03       LDA    #$03
DE0D: 3A 54 3C    STA    #$3C,U
DE10: 42 6B 8F    LDX    #$6B8F
DE13: 13 54 02    LDB    #$02,U
DE16: 9D          ASLB
DE17: 9D          ASLB
DE18: 17 54 02    ADDB   #$02,U
DE1B: 35 D2       CMPB   #$D2
DE1D: 72 0B       BCS    $DE2A
DE1F: 1D 82       SUBB   #$82
DE21: 35 5F       CMPB   #$5F
DE23: 63 05       BNE    $DE2A
DE25: 10 03       LDA    #$03
DE27: 3A 54 10    STA    #$10,U
DE2A: B0          ABX
DE2B: 12 26       LDA    ,X
DE2D: 16 54 36    ADDA   #$36,U
DE30: 3A 54 36    STA    #$36,U
DE33: 41 24 01    LDD    #$01,X
DE36: 58 54 14    STD    #$14,U
DE39: 12 34 33    LDA    #$33,Y
DE3C: 13 34 02    LDB    #$02,Y
DE3F: 4A 0E 12    CMPD   #$0E12
DE42: 63 03       BNE    $DE47
DE44: 82 54 36    CLR    #$36,U
DE47: 82 C4 AA    CLR    <$AA
DE4A: 4A 19 13    CMPD   #$1913
DE4D: 63 03       BNE    $DE52
DE4F: 8B C4 AA    INC    <$AA
DE52: 41 24 03    LDD    #$03,X
DE55: 92 C4 AA    TST    <$AA
DE58: 73 05       BEQ    $DE5F
DE5A: 83          COMA
DE5B: 84          COMB
DE5C: 54 00 01    ADDD   #$0001
DE5F: 92 34 07    TST    #$07,Y
DE62: 73 05       BEQ    $DE69
DE64: 83          COMA
DE65: 84          COMB
DE66: 54 00 01    ADDD   #$0001
DE69: 58 54 0B    STD    #$0B,U
DE6C: 41 54 08    LDD    #$08,U
DE6F: 99          ASRA
DE70: 97          RORB
DE71: 35 40       CMPB   #$40
DE73: 72 04       BCS    $DE79
DE75: 35 C0       CMPB   #$C0
DE77: 72 0C       BCS    $DE85
DE79: 2F 54 0B    EORB   #$0B,U
DE7C: 65 07       BPL    $DE85
DE7E: 81          CLRB
DE7F: 58 54 0B    STD    #$0B,U
DE82: 58 54 10    STD    #$10,U
DE85: 8F          RTS
DE86: 12 34 2D    LDA    #$2D,Y
DE89: 73 19       BEQ    $DEA4
DE8B: AB 81 F3    LBSR   $6081
DE8E: 12 34 33    LDA    #$33,Y
DE91: 34 17       CMPA   #$17
DE93: 63 F0       BNE    $DE85
DE95: 41 34 02    LDD    #$02,Y
DE98: 8A          INCB
DE99: 63 EA       BNE    $DE85
DE9B: 1C 13       SUBA   #$13
DE9D: 34 03       CMPA   #$03
DE9F: 61 E4       BHI    $DE85
DEA1: 68 0C 0C    LBRA   $EAB0
DEA4: 41 34 08    LDD    #$08,Y
DEA7: 4A 01 F0    CMPD   #$01F0
DEAA: 62 20       BCC    $DECC
DEAC: 4A 00 10    CMPD   #$0010
DEAF: 71 19       BLS    $DECA
DEB1: 90          TSTA
DEB2: 73 34       BEQ    $DEE8
DEB4: 12 C4 D4    LDA    <$D4
DEB7: 34 02       CMPA   #$02
DEB9: 63 2D       BNE    $DEE8
DEBB: 8C          DECA
DEBC: 55 07 05 57 ADDD   $0557
DEC0: 4A 05 40    CMPD   #$0540
DEC3: 72 23       BCS    $DEE8
DEC5: 8E 34 09    DEC    #$09,Y
DEC8: 60 1E       BRA    $DEE8
DECA: 11 40       LDB    #$40
DECC: 25 C0       ANDB   #$C0
DECE: 58 34 08    STD    #$08,Y
DED1: 12 34 33    LDA    #$33,Y
DED4: 1C 0D       SUBA   #$0D
DED6: 63 04       BNE    $DEDC
DED8: 3A 34 00    STA    #$00,Y
DEDB: 8F          RTS
DEDC: 42 FC 37    LDX    #$FC37
DEDF: 12 C4 D4    LDA    <$D4
DEE2: 9C          ASLA
DEE3: 12 A0       LDA    A,X
DEE5: 3A 34 0E    STA    #$0E,Y
DEE8: 11 12       LDB    #$12
DEEA: 12 C4 D4    LDA    <$D4
DEED: 34 02       CMPA   #$02
DEEF: 63 02       BNE    $DEF3
DEF1: 11 2A       LDB    #$2A
DEF3: 80          CLRA
DEF4: 4B 34 0D    CMPD   #$0D,Y
DEF7: 71 03       BLS    $DEFC
DEF9: 58 34 0D    STD    #$0D,Y
DEFC: 12 34 33    LDA    #$33,Y
DEFF: 34 12       CMPA   #$12
DF01: 63 0C       BNE    $DF0F
DF03: 43 34 1B    LDX    #$1B,Y
DF06: 73 07       BEQ    $DF0F
DF08: 08 24 FF    LEAX   #$-01,X
DF0B: 59 34 1B    STX    #$1B,Y
DF0E: 8F          RTS
DF0F: 34 10       CMPA   #$10
DF11: 63 19       BNE    $DF2C
DF13: 12 34 02    LDA    #$02,Y
DF16: 1C 10       SUBA   #$10
DF18: 34 01       CMPA   #$01
DF1A: 61 10       BHI    $DF2C
DF1C: 12 34 05    LDA    #$05,Y
DF1F: 34 08       CMPA   #$08
DF21: 72 09       BCS    $DF2C
DF23: 80          CLRA
DF24: 81          CLRB
DF25: 58 34 0B    STD    #$0B,Y
DF28: 58 34 10    STD    #$10,Y
DF2B: 8F          RTS
DF2C: 34 0D       CMPA   #$0D
DF2E: 7B 05 82    LBEQ   $E4B3
DF31: 12 34 2B    LDA    #$2B,Y
DF34: 34 C0       CMPA   #$C0
DF36: 77 0D       BLE    $DF45
DF38: 8E 34 2B    DEC    #$2B,Y
DF3B: 12 34 2B    LDA    #$2B,Y
DF3E: 1C C0       SUBA   #$C0
DF40: 63 03       BNE    $DF45
DF42: 3A 34 27    STA    #$27,Y
DF45: 12 34 36    LDA    #$36,Y
DF48: 73 1D       BEQ    $DF67
DF4A: 08 36       LEAX   ,Y
DF4C: AB 07 A3    LBSR   $E6F2
DF4F: 8E 34 36    DEC    #$36,Y
DF52: 63 12       BNE    $DF66
DF54: 40 03 08    LDD    #$0308
DF57: 3A 34 3C    STA    #$3C,Y
DF5A: 3B 34 21    STB    #$21,Y
DF5D: 40 03 FF    LDD    #$03FF
DF60: 58 34 02    STD    #$02,Y
DF63: 3B 34 32    STB    #$32,Y
DF66: 8F          RTS
DF67: AB 00 A0    LBSR   $E00A
DF6A: 12 34 21    LDA    #$21,Y
DF6D: 73 19       BEQ    $DF88
DF6F: 8E 34 21    DEC    #$21,Y
DF72: 73 01       BEQ    $DF75
DF74: 8F          RTS
DF75: 12 34 27    LDA    #$27,Y
DF78: 63 0E       BNE    $DF88
DF7A: 46 FC B5    LDU    #$FCB5
DF7D: 12 34 20    LDA    #$20,Y
DF80: 93          LSRA
DF81: 93          LSRA
DF82: 93          LSRA
DF83: 12 D0       LDA    A,U
DF85: 3A 34 22    STA    #$22,Y
DF88: 81          CLRB
DF89: 12 34 33    LDA    #$33,Y
DF8C: 1C 0E       SUBA   #$0E
DF8E: 34 01       CMPA   #$01
DF90: 61 02       BHI    $DF94
DF92: 11 02       LDB    #$02
DF94: 3B 34 3C    STB    #$3C,Y
DF97: 82 34 07    CLR    #$07,Y
DF9A: 41 34 08    LDD    #$08,Y
DF9D: 4B 24 08    CMPD   #$08,X
DFA0: 76 03       BLT    $DFA5
DFA2: 8B 34 07    INC    #$07,Y
DFA5: 12 34 22    LDA    #$22,Y
DFA8: 7B 00 E4    LBEQ   $E08F
DFAB: 12 34 33    LDA    #$33,Y
DFAE: 34 0E       CMPA   #$0E
DFB0: 63 23       BNE    $DFD5
DFB2: 8E 34 22    DEC    #$22,Y
DFB5: 10 13       LDA    #$13
DFB7: 36 34 02    CMPA   #$02,Y
DFBA: 73 0E       BEQ    $DFCA
DFBC: 11 FF       LDB    #$FF
DFBE: 58 34 02    STD    #$02,Y
DFC1: 80          CLRA
DFC2: 81          CLRB
DFC3: 58 34 0B    STD    #$0B,Y
DFC6: 58 34 10    STD    #$10,Y
DFC9: 8F          RTS
DFCA: 41 34 05    LDD    #$05,Y
DFCD: 4A 00 05    CMPD   #$0005
DFD0: 63 F7       BNE    $DFC9
DFD2: 68 0A 45    LBRA   $EA1A
DFD5: 8E 34 22    DEC    #$22,Y
DFD8: 63 0B       BNE    $DFE5
DFDA: 12 34 23    LDA    #$23,Y
DFDD: 11 FF       LDB    #$FF
DFDF: 3B 34 23    STB    #$23,Y
DFE2: 68 01 45    LBRA   $E12A
DFE5: 12 34 23    LDA    #$23,Y
DFE8: 6D 01 3F    LBPL   $E12A
DFEB: 46 FC BD    LDU    #$FCBD
DFEE: 12 C4 10    LDA    <$10
DFF1: 2E C4 11    EORA   <$11
DFF4: 2E 34 3D    EORA   #$3D,Y
DFF7: 24 0F       ANDA   #$0F
DFF9: 12 D0       LDA    A,U
DFFB: 13 34 07    LDB    #$07,Y
DFFE: 63 04       BNE    $E004
E000: 14 04       ADDA   #$04
E002: 24 07       ANDA   #$07
E004: 3A 34 23    STA    #$23,Y
E007: 68 01 20    LBRA   $E12A
E00A: 42 09 C0    LDX    #$09C0
E00D: 12 25 FF 40 LDA    #$-00C0,X
E011: 32 24 80    ORA    #$-80,X
E014: 32 24 C0    ORA    #$-40,X
E017: 32 24 00    ORA    #$00,X
E01A: 63 13       BNE    $E02F
E01C: 3A 34 21    STA    #$21,Y
E01F: 3A 34 36    STA    #$36,Y
E022: 81          CLRB
E023: 58 34 0B    STD    #$0B,Y
E026: 58 34 10    STD    #$10,Y
E029: 58 34 14    STD    #$14,Y
E02C: 0E 10       PULLS  X
E02E: 8F          RTS
E02F: 40 03 FF    LDD    #$03FF
E032: 58 C4 AB    STD    <$AB
E035: 3A C4 AD    STA    <$AD
E038: 12 24 00    LDA    #$00,X
E03B: 73 3E       BEQ    $E07B
E03D: 41 34 0D    LDD    #$0D,Y
E040: 57 24 0D    SUBD   #$0D,X
E043: 65 05       BPL    $E04A
E045: 83          COMA
E046: 84          COMB
E047: 54 00 01    ADDD   #$0001
E04A: 9D          ASLB
E04B: A0          ROLA
E04C: 58 C4 AE    STD    <$AE
E04F: 41 34 08    LDD    #$08,Y
E052: 57 24 08    SUBD   #$08,X
E055: 65 05       BPL    $E05C
E057: 83          COMA
E058: 84          COMB
E059: 54 00 01    ADDD   #$0001
E05C: 55 C4 AE    ADDD   <$AE
E05F: 4B C4 AC    CMPD   <$AC
E062: 62 17       BCC    $E07B
E064: 58 C4 AC    STD    <$AC
E067: 57 C4 AE    SUBD   <$AE
E06A: 58 C4 B6    STD    <$B6
E06D: 41 C4 AE    LDD    <$AE
E070: 99          ASRA
E071: 97          RORB
E072: 58 C4 B8    STD    <$B8
E075: 13 C4 AB    LDB    <$AB
E078: 3B C4 AA    STB    <$AA
E07B: 08 24 C0    LEAX   #$-40,X
E07E: 8E C4 AB    DEC    <$AB
E081: 65 B5       BPL    $E038
E083: 08 24 40    LEAX   #$40,X
E086: 13 C4 AA    LDB    <$AA
E089: 80          CLRA
E08A: 97          RORB
E08B: 97          RORB
E08C: 97          RORB
E08D: B0          ABX
E08E: 8F          RTS
E08F: 41 C4 B8    LDD    <$B8
E092: 4A 00 04    CMPD   #$0004
E095: 61 0C       BHI    $E0A3
E097: 41 34 08    LDD    #$08,Y
E09A: 56 00 80    SUBD   #$0080
E09D: 4A 01 00    CMPD   #$0100
E0A0: 79 01 11    LBLS   $E1B4
E0A3: 41 C4 B6    LDD    <$B6
E0A6: 4A 00 17    CMPD   #$0017
E0A9: 71 1B       BLS    $E0C6
E0AB: 41 C4 B8    LDD    <$B8
E0AE: 4A 00 04    CMPD   #$0004
E0B1: 71 13       BLS    $E0C6
E0B3: 12 34 24    LDA    #$24,Y
E0B6: 75 0E       BMI    $E0C6
E0B8: AB 03 72    LBSR   $E42D
E0BB: 13 34 3B    LDB    #$3B,Y
E0BE: 65 75       BPL    $E135
E0C0: 3B 34 24    STB    #$24,Y
E0C3: 68 00 80    LBRA   $E146
E0C6: 40 00 03    LDD    #$0003
E0C9: 58 C4 AA    STD    <$AA
E0CC: 41 24 0D    LDD    #$0D,X
E0CF: 57 34 0D    SUBD   #$0D,Y
E0D2: 65 08       BPL    $E0DC
E0D4: 8B C4 AA    INC    <$AA
E0D7: 83          COMA
E0D8: 84          COMB
E0D9: 54 00 01    ADDD   #$0001
E0DC: 4A 00 14    CMPD   #$0014
E0DF: 61 11       BHI    $E0F2
E0E1: 8E C4 AB    DEC    <$AB
E0E4: 35 0C       CMPB   #$0C
E0E6: 61 0A       BHI    $E0F2
E0E8: 8E C4 AB    DEC    <$AB
E0EB: 35 04       CMPB   #$04
E0ED: 61 03       BHI    $E0F2
E0EF: 8E C4 AB    DEC    <$AB
E0F2: 12 34 07    LDA    #$07,Y
E0F5: 95 C4 AA    LSR    <$AA
E0F8: A0          ROLA
E0F9: 9C          ASLA
E0FA: 9C          ASLA
E0FB: 32 C4 AB    ORA    <$AB
E0FE: 46 FC CD    LDU    #$FCCD
E101: 12 D0       LDA    A,U
E103: 95 C4 AB    LSR    <$AB
E106: 62 22       BCC    $E12A
E108: 3A C4 AA    STA    <$AA
E10B: 41 C4 B6    LDD    <$B6
E10E: 95 C4 AB    LSR    <$AB
E111: 72 07       BCS    $E11A
E113: 4A 00 17    CMPD   #$0017
E116: 71 07       BLS    $E11F
E118: 60 0D       BRA    $E127
E11A: 4A 00 40    CMPD   #$0040
E11D: 71 08       BLS    $E127
E11F: 12 C4 AA    LDA    <$AA
E122: 89          INCA
E123: 24 04       ANDA   #$04
E125: 60 03       BRA    $E12A
E127: 12 C4 AA    LDA    <$AA
E12A: AB 03 00    LBSR   $E42D
E12D: 3A 34 24    STA    #$24,Y
E130: 13 34 3B    LDB    #$3B,Y
E133: 75 11       BMI    $E146
E135: AB 03 1B    LBSR   $E453
E138: AB 02 F2    LBSR   $E42D
E13B: 13 34 3B    LDB    #$3B,Y
E13E: 75 06       BMI    $E146
E140: 3A 34 24    STA    #$24,Y
E143: AB 03 0D    LBSR   $E453
E146: 13 34 33    LDB    #$33,Y
E149: 35 0E       CMPB   #$0E
E14B: 73 47       BEQ    $E194
E14D: 82 C4 AA    CLR    <$AA
E150: 09 34 10    LEAY   #$10,Y
E153: 9C          ASLA
E154: 46 FC DD    LDU    #$FCDD
E157: 41 D0       LDD    A,U
E159: 3A C4 AC    STA    <$AC
E15C: 12 07 05 26 LDA    $0526
E160: 9C          ASLA
E161: 9C          ASLA
E162: 14 34       ADDA   #$34
E164: 3A C4 AB    STA    <$AB
E167: 82 C4 AD    CLR    <$AD
E16A: 91          TSTB
E16B: 65 04       BPL    $E171
E16D: 3B C4 AD    STB    <$AD
E170: 87          NEGB
E171: B3          MUL
E172: 99          ASRA
E173: 97          RORB
E174: 99          ASRA
E175: 97          RORB
E176: 99          ASRA
E177: 97          RORB
E178: 99          ASRA
E179: 97          RORB
E17A: 92 C4 AD    TST    <$AD
E17D: 73 05       BEQ    $E184
E17F: 83          COMA
E180: 84          COMB
E181: 54 00 01    ADDD   #$0001
E184: 58 36       STD    ,Y
E186: 09 34 FB    LEAY   #$-05,Y
E189: 41 C4 AB    LDD    <$AB
E18C: 85 C4 AA    COM    <$AA
E18F: 63 D6       BNE    $E167
E191: 09 34 FA    LEAY   #$-06,Y
E194: 12 34 02    LDA    #$02,Y
E197: 34 11       CMPA   #$11
E199: 73 09       BEQ    $E1A4
E19B: 34 10       CMPA   #$10
E19D: 73 05       BEQ    $E1A4
E19F: 10 FF       LDA    #$FF
E1A1: 3A 34 03    STA    #$03,Y
E1A4: 41 34 0D    LDD    #$0D,Y
E1A7: 4B 24 0D    CMPD   #$0D,X
E1AA: 10 10       LDA    #$10
E1AC: 62 02       BCC    $E1B0
E1AE: 10 11       LDA    #$11
E1B0: 3A 34 02    STA    #$02,Y
E1B3: 8F          RTS
E1B4: 12 34 20    LDA    #$20,Y
E1B7: 8C          DECA
E1B8: 63 0D       BNE    $E1C7
E1BA: 81          CLRB
E1BB: 58 34 0B    STD    #$0B,Y
E1BE: 58 34 10    STD    #$10,Y
E1C1: 10 02       LDA    #$02
E1C3: 3A 34 22    STA    #$22,Y
E1C6: 8F          RTS
E1C7: 12 34 33    LDA    #$33,Y
E1CA: 34 0E       CMPA   #$0E
E1CC: 63 05       BNE    $E1D3
E1CE: 40 00 30    LDD    #$0030
E1D1: 60 0A       BRA    $E1DD
E1D3: 1C 12       SUBA   #$12
E1D5: 32 34 18    ORA    #$18,Y
E1D8: 63 09       BNE    $E1E3
E1DA: 40 00 50    LDD    #$0050
E1DD: 4B C4 B6    CMPD   <$B6
E1E0: 7A FE C0    LBCS   $E0A3
E1E3: 46 6B C1    LDU    #$6BC1
E1E6: 13 34 33    LDB    #$33,Y
E1E9: 9D          ASLB
E1EA: 9D          ASLB
E1EB: 17 34 33    ADDB   #$33,Y
E1EE: 80          CLRA
E1EF: 9D          ASLB
E1F0: A0          ROLA
E1F1: 0A D7       LEAU   D,U
E1F3: 41 C4 B6    LDD    <$B6
E1F6: 4A 00 17    CMPD   #$0017
E1F9: 71 49       BLS    $E244
E1FB: 12 34 33    LDA    #$33,Y
E1FE: 34 19       CMPA   #$19
E200: 73 24       BEQ    $E226
E202: 34 0A       CMPA   #$0A
E204: 63 3A       BNE    $E240
E206: 12 34 27    LDA    #$27,Y
E209: 63 14       BNE    $E21F
E20B: 12 24 3C    LDA    #$3C,X
E20E: 34 01       CMPA   #$01
E210: 69 FE 90    LBHI   $E0A3
E213: 12 34 34    LDA    #$34,Y
E216: 24 0F       ANDA   #$0F
E218: 34 03       CMPA   #$03
E21A: 73 24       BEQ    $E240
E21C: 68 FE 84    LBRA   $E0A3
E21F: 10 02       LDA    #$02
E221: 3A 34 27    STA    #$27,Y
E224: 60 1A       BRA    $E240
E226: 10 08       LDA    #$08
E228: 1E C4 C5    SUBA   <$C5
E22B: 3A C4 AA    STA    <$AA
E22E: 12 C4 11    LDA    <$11
E231: A0          ROLA
E232: A0          ROLA
E233: A0          ROLA
E234: A0          ROLA
E235: 16 34 34    ADDA   #$34,Y
E238: 24 07       ANDA   #$07
E23A: 36 C4 AA    CMPA   <$AA
E23D: 7A FE 63    LBCS   $E0A3
E240: 10 08       LDA    #$08
E242: 60 1E       BRA    $E262
E244: 4A 00 14    CMPD   #$0014
E247: 71 04       BLS    $E24D
E249: 10 06       LDA    #$06
E24B: 60 15       BRA    $E262
E24D: 4A 00 04    CMPD   #$0004
E250: 71 04       BLS    $E256
E252: 10 04       LDA    #$04
E254: 60 0C       BRA    $E262
E256: 82 34 27    CLR    #$27,Y
E259: 12 24 3C    LDA    #$3C,X
E25C: 1C 02       SUBA   #$02
E25E: 73 02       BEQ    $E262
E260: 10 02       LDA    #$02
E262: 13 34 27    LDB    #$27,Y
E265: 8D          DECB
E266: 65 2E       BPL    $E296
E268: 82 34 27    CLR    #$27,Y
E26B: 0A D0       LEAU   A,U
E26D: 13 56       LDB    ,U
E26F: 65 12       BPL    $E283
E271: 12 54 01    LDA    #$01,U
E274: 7B FE 2C    LBEQ   $E0A3
E277: 58 34 22    STD    #$22,Y
E27A: 80          CLRA
E27B: 81          CLRB
E27C: 58 34 0B    STD    #$0B,Y
E27F: 58 34 10    STD    #$10,Y
E282: 8F          RTS
E283: 8B 34 2C    INC    #$2C,Y
E286: 17 34 2C    ADDB   #$2C,Y
E289: 37 54 01    CMPB   #$01,U
E28C: 71 05       BLS    $E293
E28E: 82 34 2C    CLR    #$2C,Y
E291: 13 56       LDB    ,U
E293: 3B 34 25    STB    #$25,Y
E296: 80          CLRA
E297: 81          CLRB
E298: 58 34 10    STD    #$10,Y
E29B: 58 34 0B    STD    #$0B,Y
E29E: 58 34 14    STD    #$14,Y
E2A1: 58 34 12    STD    #$12,Y
E2A4: 3E 32       EXG    X,Y
E2A6: AB E6 9F    LBSR   $C948
E2A9: 3E 32       EXG    X,Y
E2AB: 12 34 3B    LDA    #$3B,Y
E2AE: 75 03       BMI    $E2B3
E2B0: 68 FD F0    LBRA   $E0A3
E2B3: 46 6C C5    LDU    #$6CC5
E2B6: 12 34 33    LDA    #$33,Y
E2B9: 9C          ASLA
E2BA: 47 D0       LDU    A,U
E2BC: 41 51       LDD    ,U++
E2BE: 58 C4 AA    STD    <$AA
E2C1: 12 34 25    LDA    #$25,Y
E2C4: 9C          ASLA
E2C5: 16 34 25    ADDA   #$25,Y
E2C8: 9C          ASLA
E2C9: 16 34 27    ADDA   #$27,Y
E2CC: 16 34 27    ADDA   #$27,Y
E2CF: 0A D0       LEAU   A,U
E2D1: 41 51       LDD    ,U++
E2D3: 65 05       BPL    $E2DA
E2D5: 3A 34 27    STA    #$27,Y
E2D8: 60 F7       BRA    $E2D1
E2DA: 3B 34 38    STB    #$38,Y
E2DD: 11 FF       LDB    #$FF
E2DF: 58 34 02    STD    #$02,Y
E2E2: 87          NEGB
E2E3: 3B 34 35    STB    #$35,Y
E2E6: 12 34 33    LDA    #$33,Y
E2E9: 34 10       CMPA   #$10
E2EB: 79 00 7D    LBLS   $E36B
E2EE: 11 7F       LDB    #$7F
E2F0: 3B 34 30    STB    #$30,Y
E2F3: 82 34 31    CLR    #$31,Y
E2F6: 13 34 02    LDB    #$02,Y
E2F9: 34 1A       CMPA   #$1A
E2FB: 63 10       BNE    $E30D
E2FD: 13 C4 D4    LDB    <$D4
E300: 35 02       CMPB   #$02
E302: 69 01 0C    LBHI   $E411
E305: 10 30       LDA    #$30
E307: 3A 34 22    STA    #$22,Y
E30A: 68 01 0E    LBRA   $E41B
E30D: 34 19       CMPA   #$19
E30F: 63 0E       BNE    $E31F
E311: 35 15       CMPB   #$15
E313: 6B 00 FB    LBNE   $E411
E316: 40 FF FF    LDD    #$FFFF
E319: 58 34 30    STD    #$30,Y
E31C: 68 00 F2    LBRA   $E411
E31F: 34 17       CMPA   #$17
E321: 63 13       BNE    $E336
E323: 41 C4 10    LDD    <$10
E326: 93          LSRA
E327: 97          RORB
E328: 93          LSRA
E329: 97          RORB
E32A: 37 34 20    CMPB   #$20,Y
E32D: 11 04       LDB    #$04
E32F: 6A 00 E6    LBCC   $E418
E332: 81          CLRB
E333: 68 00 E2    LBRA   $E418
E336: 34 16       CMPA   #$16
E338: 63 12       BNE    $E34C
E33A: 35 13       CMPB   #$13
E33C: 6B 00 0D    LBNE   $E34C
E33F: 46 03 98    LDU    #$0398
E342: 81          CLRB
E343: 12 34 07    LDA    #$07,Y
E346: 9C          ASLA
E347: 8C          DECA
E348: 86          NEGA
E349: 68 00 96    LBRA   $E3E2
E34C: 34 14       CMPA   #$14
E34E: 63 08       BNE    $E358
E350: 10 28       LDA    #$28
E352: 3A 34 30    STA    #$30,Y
E355: 68 00 B9    LBRA   $E411
E358: 81          CLRB
E359: 34 12       CMPA   #$12
E35B: 7B 00 BA    LBEQ   $E418
E35E: 34 11       CMPA   #$11
E360: 6B 00 AE    LBNE   $E411
E363: 12 34 38    LDA    #$38,Y
E366: 73 3B       BEQ    $E3A3
E368: 68 00 AD    LBRA   $E418
E36B: 13 34 02    LDB    #$02,Y
E36E: 4A 0E 14    CMPD   #$0E14
E371: 63 0B       BNE    $E37E
E373: 82 34 3C    CLR    #$3C,Y
E376: 40 03 98    LDD    #$0398
E379: 58 34 14    STD    #$14,Y
E37C: 60 2E       BRA    $E3AC
E37E: 34 0C       CMPA   #$0C
E380: 63 10       BNE    $E392
E382: 35 19       CMPB   #$19
E384: 73 30       BEQ    $E3B6
E386: 35 1A       CMPB   #$1A
E388: 73 4C       BEQ    $E3D6
E38A: 1D 17       SUBB   #$17
E38C: 73 40       BEQ    $E3CE
E38E: 81          CLRB
E38F: 68 00 86    LBRA   $E418
E392: 4A 0A 17    CMPD   #$0A17
E395: 73 15       BEQ    $E3AC
E397: 13 34 38    LDB    #$38,Y
E39A: 73 07       BEQ    $E3A3
E39C: 56 0A 06    SUBD   #$0A06
E39F: 63 70       BNE    $E411
E3A1: 60 75       BRA    $E418
E3A3: 12 24 07    LDA    #$07,X
E3A6: 3A 34 07    STA    #$07,Y
E3A9: 68 00 6C    LBRA   $E418
E3AC: 10 FE       LDA    #$FE
E3AE: 13 34 07    LDB    #$07,Y
E3B1: 63 35       BNE    $E3E8
E3B3: 86          NEGA
E3B4: 60 32       BRA    $E3E8
E3B6: 46 03 98    LDU    #$0398
E3B9: 81          CLRB
E3BA: 12 34 07    LDA    #$07,Y
E3BD: 2E 24 07    EORA   #$07,X
E3C0: 2C 01       EORA   #$01
E3C2: 73 1E       BEQ    $E3E2
E3C4: 11 20       LDB    #$20
E3C6: 92 34 07    TST    #$07,Y
E3C9: 73 17       BEQ    $E3E2
E3CB: 83          COMA
E3CC: 60 13       BRA    $E3E1
E3CE: 46 02 56    LDU    #$0256
E3D1: 5B 34 14    STU    #$14,Y
E3D4: 60 42       BRA    $E418
E3D6: 46 04 50    LDU    #$0450
E3D9: 11 EB       LDB    #$EB
E3DB: 12 34 07    LDA    #$07,Y
E3DE: 73 02       BEQ    $E3E2
E3E0: 86          NEGA
E3E1: 87          NEGB
E3E2: 5B 34 14    STU    #$14,Y
E3E5: 3B 34 0C    STB    #$0C,Y
E3E8: 3A 34 0B    STA    #$0B,Y
E3EB: 0C 10       PUSHS  X
E3ED: 08 36       LEAX   ,Y
E3EF: AB E5 56    LBSR   $C948
E3F2: 09 26       LEAY   ,X
E3F4: 0E 10       PULLS  X
E3F6: 11 FF       LDB    #$FF
E3F8: 1F 34 3B    SUBB   #$3B,Y
E3FB: 73 1B       BEQ    $E418
E3FD: 3B 34 2B    STB    #$2B,Y
E400: 3B 34 2A    STB    #$2A,Y
E403: 80          CLRA
E404: 81          CLRB
E405: 3A 34 35    STA    #$35,Y
E408: 58 34 14    STD    #$14,Y
E40B: AB FB FC    LBSR   $E00A
E40E: 68 FC 92    LBRA   $E0A3
E411: 11 09       LDB    #$09
E413: 1F 07 05 26 SUBB   $0526
E417: 9D          ASLB
E418: 3B 34 21    STB    #$21,Y
E41B: 10 30       LDA    #$30
E41D: 3A 34 26    STA    #$26,Y
E420: 47 C4 AA    LDU    <$AA
E423: 12 34 38    LDA    #$38,Y
E426: 9C          ASLA
E427: 41 D0       LDD    A,U
E429: 58 34 2A    STD    #$2A,Y
E42C: 8F          RTS
E42D: 0C 12       PUSHS  X,A
E42F: 08 36       LEAX   ,Y
E431: 46 FC DD    LDU    #$FCDD
E434: 9C          ASLA
E435: 0A D0       LEAU   A,U
E437: 13 56       LDB    ,U
E439: B2          SEX
E43A: 9D          ASLB
E43B: 9D          ASLB
E43C: A0          ROLA
E43D: 9D          ASLB
E43E: A0          ROLA
E43F: 58 24 0B    STD    #$0B,X
E442: 13 54 01    LDB    #$01,U
E445: B2          SEX
E446: 9D          ASLB
E447: 9D          ASLB
E448: A0          ROLA
E449: 9D          ASLB
E44A: A0          ROLA
E44B: 58 24 10    STD    #$10,X
E44E: AB E4 3F    LBSR   $C890
E451: 0E 92       PULLS  A,X,PC
E453: 25 03       ANDB   #$03
E455: 63 30       BNE    $E487
E457: 12 34 07    LDA    #$07,Y
E45A: 13 34 22    LDB    #$22,Y
E45D: 63 21       BNE    $E480
E45F: 13 C4 B6    LDB    <$B6
E462: 63 1E       BNE    $E482
E464: 13 C4 B7    LDB    <$B7
E467: 35 17       CMPB   #$17
E469: 61 17       BHI    $E482
E46B: 46 FC EB    LDU    #$FCEB
E46E: 13 C4 D4    LDB    <$D4
E471: 9D          ASLB
E472: 0A D1       LEAU   B,U
E474: 13 34 0E    LDB    #$0E,Y
E477: 37 56       CMPB   ,U
E479: 72 07       BCS    $E482
E47B: 37 54 01    CMPB   #$01,U
E47E: 61 02       BHI    $E482
E480: 2C 01       EORA   #$01
E482: 9C          ASLA
E483: 9C          ASLA
E484: 14 02       ADDA   #$02
E486: 8F          RTS
E487: 46 FC FE    LDU    #$FCFE
E48A: 13 C4 D4    LDB    <$D4
E48D: 13 D1       LDB    B,U
E48F: 80          CLRA
E490: 4B 34 0D    CMPD   #$0D,Y
E493: 62 02       BCC    $E497
E495: 10 04       LDA    #$04
E497: 13 34 22    LDB    #$22,Y
E49A: 63 16       BNE    $E4B2
E49C: 13 34 24    LDB    #$24,Y
E49F: 25 04       ANDB   #$04
E4A1: 9A          ASRB
E4A2: 9A          ASRB
E4A3: 2F 34 07    EORB   #$07,Y
E4A6: 73 0A       BEQ    $E4B2
E4A8: 41 24 0D    LDD    #$0D,X
E4AB: 57 34 0D    SUBD   #$0D,Y
E4AE: 65 02       BPL    $E4B2
E4B0: 10 04       LDA    #$04
E4B2: 8F          RTS
E4B3: 43 34 1D    LDX    #$1D,Y
E4B6: 41 24 48    LDD    #$48,X
E4B9: 54 FF FA    ADDD   #$FFFA
E4BC: 58 34 08    STD    #$08,Y
E4BF: 12 34 02    LDA    #$02,Y
E4C2: 34 10       CMPA   #$10
E4C4: 73 01       BEQ    $E4C7
E4C6: 8F          RTS
E4C7: 12 34 08    LDA    #$08,Y
E4CA: 63 FA       BNE    $E4C6
E4CC: 40 12 10    LDD    #$1210
E4CF: 3A 34 02    STA    #$02,Y
E4D2: 3B 34 04    STB    #$04,Y
E4D5: 47 34 1D    LDU    #$1D,Y
E4D8: 40 3F FF    LDD    #$3FFF
E4DB: 58 54 02    STD    #$02,U
E4DE: 10 20       LDA    #$20
E4E0: 3A 54 12    STA    #$12,U
E4E3: 40 03 6A    LDD    #$036A
E4E6: 58 54 14    STD    #$14,U
E4E9: AB FB 1E    LBSR   $E00A
E4EC: 41 24 0E    LDD    #$0E,X
E4EF: 57 34 0E    SUBD   #$0E,Y
E4F2: 0C 01       PUSHS  CC
E4F4: 62 05       BCC    $E4FB
E4F6: 83          COMA
E4F7: 84          COMB
E4F8: 54 00 01    ADDD   #$0001
E4FB: 58 C4 AC    STD    <$AC
E4FE: 41 34 09    LDD    #$09,Y
E501: 93          LSRA
E502: 97          RORB
E503: 3A C4 AE    STA    <$AE
E506: 12 34 08    LDA    #$08,Y
E509: 93          LSRA
E50A: 96          RORA
E50B: 16 C4 AE    ADDA   <$AE
E50E: 58 C4 AA    STD    <$AA
E511: 41 24 09    LDD    #$09,X
E514: 93          LSRA
E515: 97          RORB
E516: 3A C4 AE    STA    <$AE
E519: 12 24 08    LDA    #$08,X
E51C: 93          LSRA
E51D: 96          RORA
E51E: 16 C4 AE    ADDA   <$AE
E521: 57 C4 AA    SUBD   <$AA
E524: 0C 01       PUSHS  CC
E526: 62 05       BCC    $E52D
E528: 83          COMA
E529: 84          COMB
E52A: 54 00 01    ADDD   #$0001
E52D: 58 C4 AA    STD    <$AA
E530: 43 C4 AA    LDX    <$AA
E533: 11 17       LDB    #$17
E535: B5          DIV    X,B
E536: 59 C4 AA    STX    <$AA
E539: 43 C4 AC    LDX    <$AC
E53C: 11 2E       LDB    #$2E
E53E: B5          DIV    X,B
E53F: 59 C4 AC    STX    <$AC
E542: 41 C4 AA    LDD    <$AA
E545: 0E 01       PULLS  CC
E547: 62 05       BCC    $E54E
E549: 83          COMA
E54A: 84          COMB
E54B: 54 00 01    ADDD   #$0001
E54E: 58 54 0B    STD    #$0B,U
E551: 41 C4 AC    LDD    <$AC
E554: 0E 01       PULLS  CC
E556: 62 05       BCC    $E55D
E558: 83          COMA
E559: 84          COMB
E55A: 54 00 01    ADDD   #$0001
E55D: 58 54 10    STD    #$10,U
E560: 8F          RTS
E561: 12 C4 D4    LDA    <$D4
E564: 34 03       CMPA   #$03
E566: 73 04       BEQ    $E56C
E568: 34 07       CMPA   #$07
E56A: 63 3C       BNE    $E5A8
E56C: 44 0E 40    LDY    #$0E40
E56F: 10 0A       LDA    #$0A
E571: 3A C4 AA    STA    <$AA
E574: 12 34 33    LDA    #$33,Y
E577: 34 04       CMPA   #$04
E579: 63 25       BNE    $E5A0
E57B: 12 34 02    LDA    #$02,Y
E57E: 1C 3E       SUBA   #$3E
E580: 34 03       CMPA   #$03
E582: 61 1C       BHI    $E5A0
E584: 3A C4 AB    STA    <$AB
E587: 41 34 08    LDD    #$08,Y
E58A: 56 00 10    SUBD   #$0010
E58D: 4A 01 E0    CMPD   #$01E0
E590: 71 05       BLS    $E597
E592: 82 34 00    CLR    #$00,Y
E595: 60 09       BRA    $E5A0
E597: 42 FD 08    LDX    #jump_table_fd08
E59A: 12 C4 AB    LDA    <$AB
E59D: 9C          ASLA
E59E: A9 A8       JSR    [A,X]	; [indirect_jump] [nb_entries=48]
E5A0: 09 34 40    LEAY   #$40,Y
E5A3: 8E C4 AA    DEC    <$AA
E5A6: 63 CC       BNE    $E574
E5A8: 8F          RTS
E5A9: 41 34 12    LDD    #$12,Y
E5AC: 63 FA       BNE    $E5A8
E5AE: 58 34 0B    STD    #$0B,Y
E5B1: 58 34 10    STD    #$10,Y
E5B4: 58 34 14    STD    #$14,Y
E5B7: 40 40 FF    LDD    #$40FF
E5BA: 58 34 02    STD    #$02,Y
E5BD: AB 05 27    LBSR   $EAE7
E5C0: AB 04 89    LBSR   $EA4C
E5C3: 46 09 00    LDU    #$0900
E5C6: 10 04       LDA    #$04
E5C8: 3A C4 AB    STA    <$AB
E5CB: 12 54 00    LDA    #$00,U
E5CE: 7B 00 82    LBEQ   $E653
E5D1: 12 54 01    LDA    #$01,U
E5D4: 63 7D       BNE    $E653
E5D6: 12 54 35    LDA    #$35,U
E5D9: 75 78       BMI    $E653
E5DB: 12 54 3C    LDA    #$3C,U
E5DE: 34 03       CMPA   #$03
E5E0: 73 71       BEQ    $E653
E5E2: 41 54 12    LDD    #$12,U
E5E5: 63 6C       BNE    $E653
E5E7: 12 54 0E    LDA    #$0E,U
E5EA: 1E 34 0E    SUBA   #$0E,Y
E5ED: 14 08       ADDA   #$08
E5EF: 34 10       CMPA   #$10
E5F1: 61 60       BHI    $E653
E5F3: 41 54 08    LDD    #$08,U
E5F6: 57 34 08    SUBD   #$08,Y
E5F9: 3A C4 AC    STA    <$AC
E5FC: 54 00 18    ADDD   #$0018
E5FF: 4A 00 30    CMPD   #$0030
E602: 61 4F       BHI    $E653
E604: 11 70       LDB    #$70
E606: 17 54 36    ADDB   #$36,U
E609: 3B 54 36    STB    #$36,U
E60C: 12 54 33    LDA    #$33,U
E60F: 11 0A       LDB    #$0A
E611: AB 03 5B    LBSR   $E96F
E614: 12 54 3C    LDA    #$3C,U
E617: 34 02       CMPA   #$02
E619: 63 0E       BNE    $E629
E61B: 40 0B FF    LDD    #$0BFF
E61E: 16 54 32    ADDA   #$32,U
E621: 58 54 02    STD    #$02,U
E624: 3B 54 35    STB    #$35,U
E627: 60 2A       BRA    $E653
E629: 12 C4 AC    LDA    <$AC
E62C: 24 01       ANDA   #$01
E62E: 2E 54 07    EORA   #$07,U
E631: 14 09       ADDA   #$09
E633: 11 FF       LDB    #$FF
E635: 58 54 02    STD    #$02,U
E638: 3B 54 35    STB    #$35,U
E63B: 10 03       LDA    #$03
E63D: 3A 54 3C    STA    #$3C,U
E640: 40 02 E0    LDD    #$02E0
E643: 58 54 14    STD    #$14,U
E646: 80          CLRA
E647: 81          CLRB
E648: 58 54 10    STD    #$10,U
E64B: 12 C4 AC    LDA    <$AC
E64E: 9C          ASLA
E64F: 89          INCA
E650: AB F8 16    LBSR   $DE69
E653: 0A 54 40    LEAU   #$40,U
E656: 8E C4 AB    DEC    <$AB
E659: 6B FF 6F    LBNE   $E5CB
E65C: 8F          RTS
E65D: 41 34 05    LDD    #$05,Y
E660: 56 03 01    SUBD   #$0301
E663: 63 03       BNE    $E668
E665: 3A 34 00    STA    #$00,Y
E668: 8F          RTS
E669: 46 09 00    LDU    #$0900
E66C: 10 04       LDA    #$04
E66E: 3A C4 AB    STA    <$AB
E671: 12 54 00    LDA    #$00,U
E674: 73 73       BEQ    $E6E9
E676: 12 54 01    LDA    #$01,U
E679: 63 6E       BNE    $E6E9
E67B: 12 54 35    LDA    #$35,U
E67E: 75 69       BMI    $E6E9
E680: 12 54 3C    LDA    #$3C,U
E683: 34 03       CMPA   #$03
E685: 73 62       BEQ    $E6E9
E687: 41 54 12    LDD    #$12,U
E68A: 63 5D       BNE    $E6E9
E68C: 12 54 0E    LDA    #$0E,U
E68F: 1E 34 0E    SUBA   #$0E,Y
E692: 14 04       ADDA   #$04
E694: 34 08       CMPA   #$08
E696: 61 51       BHI    $E6E9
E698: 41 54 08    LDD    #$08,U
E69B: 57 34 08    SUBD   #$08,Y
E69E: 54 00 30    ADDD   #$0030
E6A1: 4A 00 48    CMPD   #$0048
E6A4: 61 43       BHI    $E6E9
E6A6: 11 70       LDB    #$70
E6A8: 17 54 36    ADDB   #$36,U
E6AB: 3B 54 36    STB    #$36,U
E6AE: 12 54 33    LDA    #$33,U
E6B1: 11 0A       LDB    #$0A
E6B3: AB 02 B9    LBSR   $E96F
E6B6: 11 FF       LDB    #$FF
E6B8: 3B 54 35    STB    #$35,U
E6BB: 12 54 3C    LDA    #$3C,U
E6BE: 34 02       CMPA   #$02
E6C0: 63 0A       BNE    $E6CC
E6C2: 10 0B       LDA    #$0B
E6C4: 16 54 32    ADDA   #$32,U
E6C7: 58 54 02    STD    #$02,U
E6CA: 60 1D       BRA    $E6E9
E6CC: 10 09       LDA    #$09
E6CE: 16 54 07    ADDA   #$07,U
E6D1: 58 54 02    STD    #$02,U
E6D4: 10 03       LDA    #$03
E6D6: 3A 54 3C    STA    #$3C,U
E6D9: 40 02 E0    LDD    #$02E0
E6DC: 58 54 14    STD    #$14,U
E6DF: 80          CLRA
E6E0: 81          CLRB
E6E1: 58 54 10    STD    #$10,U
E6E4: 10 FF       LDA    #$FF
E6E6: AB F7 80    LBSR   $DE69
E6E9: 0A 54 40    LEAU   #$40,U
E6EC: 8E C4 AB    DEC    <$AB
E6EF: 63 80       BNE    $E671
E6F1: 8F          RTS
E6F2: 12 24 32    LDA    #$32,X
E6F5: 65 45       BPL    $E73C
E6F7: 12 24 02    LDA    #$02,X
E6FA: 34 0B       CMPA   #$0B
E6FC: 72 3E       BCS    $E73C
E6FE: 34 0D       CMPA   #$0D
E700: 6A 00 83    LBCC   $E786
E703: 41 24 12    LDD    #$12,X
E706: 4A 03 00    CMPD   #$0300
E709: 61 31       BHI    $E73C
E70B: 12 24 02    LDA    #$02,X
E70E: 1C 0B       SUBA   #$0B
E710: 3A 24 32    STA    #$32,X
E713: 40 FF 02    LDD    #$FF02
E716: 3A 24 03    STA    #$03,X
E719: 3B 24 3C    STB    #$3C,X
E71C: 80          CLRA
E71D: 81          CLRB
E71E: 58 24 0B    STD    #$0B,X
E721: 58 24 10    STD    #$10,X
E724: AB 02 E9    LBSR   $EA10
E727: 12 24 33    LDA    #$33,X
E72A: 34 04       CMPA   #$04
E72C: 72 0E       BCS    $E73C
E72E: 12 24 20    LDA    #$20,X
E731: 63 0A       BNE    $E73D
E733: 40 30 03    LDD    #$3003
E736: 3A 24 01    STA    #$01,X
E739: 3B 24 3C    STB    #$3C,X
E73C: 8F          RTS
E73D: 13 07 05 05 LDB    $0505
E741: 73 42       BEQ    $E785
E743: 12 C4 D4    LDA    <$D4
E746: 8C          DECA
E747: 63 3C       BNE    $E785
E749: 8D          DECB
E74A: 3B 07 05 05 STB    $0505
E74E: 35 04       CMPB   #$04
E750: 72 05       BCS    $E757
E752: 42 0F 40    LDX    #$0F40
E755: 60 08       BRA    $E75F
E757: 42 0E 40    LDX    #$0E40
E75A: 80          CLRA
E75B: 94          LSRB
E75C: 97          RORB
E75D: 97          RORB
E75E: B0          ABX
E75F: 8B 24 00    INC    #$00,X
E762: 40 44 FF    LDD    #$44FF
E765: 58 24 02    STD    #$02,X
E768: 40 04 8F    LDD    #$048F
E76B: 58 24 33    STD    #$33,X
E76E: 41 34 0D    LDD    #$0D,Y
E771: 58 24 0D    STD    #$0D,X
E774: 41 34 08    LDD    #$08,Y
E777: 54 00 10    ADDD   #$0010
E77A: 92 34 07    TST    #$07,Y
E77D: 73 03       BEQ    $E782
E77F: 56 00 20    SUBD   #$0020
E782: 58 24 08    STD    #$08,X
E785: 8F          RTS
E786: 13 24 33    LDB    #$33,X
E789: 35 04       CMPB   #$04
E78B: 62 10       BCC    $E79D
E78D: 34 27       CMPA   #$27
E78F: 72 0C       BCS    $E79D
E791: 34 29       CMPA   #$29
E793: 62 08       BCC    $E79D
E795: 1C 1C       SUBA   #$1C
E797: 3A 24 02    STA    #$02,X
E79A: 68 FF 66    LBRA   $E703
E79D: 8F          RTS
E79E: 0C 66       PUSHS  U,Y,D
E7A0: 59 07 18 FA STX    $18FA
E7A4: 10 01       LDA    #$01
E7A6: 3A 07 16 31 STA    $1631
E7AA: AA 07       BSR    $E7B3
E7AC: 43 07 18 FA LDX    $18FA
E7B0: 0E 66       PULLS  D,Y,U
E7B2: 8F          RTS
E7B3: AB 00 59    LBSR   $E80F
E7B6: 12 24 38    LDA    #$38,X
E7B9: 34 0E       CMPA   #$0E
E7BB: 63 0E       BNE    $E7CB
E7BD: 47 24 39    LDU    #$39,X
E7C0: 73 0E       BEQ    $E7D0
E7C2: AB 01 06    LBSR   $E8CB
E7C5: 12 07 16 31 LDA    $1631
E7C9: 73 3E       BEQ    $E809
E7CB: 80          CLRA
E7CC: 81          CLRB
E7CD: 58 24 39    STD    #$39,X
E7D0: 12 24 33    LDA    #$33,X
E7D3: 34 04       CMPA   #$04
E7D5: 62 16       BCC    $E7ED
E7D7: 46 07 00    LDU    #$0700
E7DA: AB 00 EE    LBSR   $E8CB
E7DD: 12 07 16 31 LDA    $1631
E7E1: 73 26       BEQ    $E809
E7E3: 0A 54 40    LEAU   #$40,U
E7E6: 50 08 FF    CMPU   #$08FF
E7E9: 62 02       BCC    $E7ED
E7EB: 60 ED       BRA    $E7DA
E7ED: 46 09 00    LDU    #$0900
E7F0: 51 07 18 FA CMPU   $18FA
E7F4: 73 09       BEQ    $E7FF
E7F6: AB 00 D2    LBSR   $E8CB
E7F9: 12 07 16 31 LDA    $1631
E7FD: 73 0A       BEQ    $E809
E7FF: 0A 54 40    LEAU   #$40,U
E802: 50 09 7F    CMPU   #$097F
E805: 62 02       BCC    $E809
E807: 60 E7       BRA    $E7F0
E809: 8F          RTS
E80A: 09 24 30    LEAY   #$30,X
E80D: 60 13       BRA    $E822
E80F: 12 24 33    LDA    #$33,X
E812: 34 11       CMPA   #$11
E814: 62 F4       BCC    $E80A
E816: 9C          ASLA
E817: 44 FD 10    LDY    #$FD10
E81A: 45 B0       LDY    A,Y
E81C: 12 24 38    LDA    #$38,X
E81F: 9C          ASLA
E820: 09 B0       LEAY   A,Y
E822: 41 36       LDD    ,Y
E824: 56 FF FF    SUBD   #$FFFF
E827: 73 25       BEQ    $E84E
E829: 13 30       LDB    ,Y+
E82B: 17 24 12    ADDB   #$12,X
E82E: 3B 07 16 06 STB    $1606
E832: 13 36       LDB    ,Y
E834: B2          SEX
E835: 58 07 16 57 STD    $1657
E839: 12 24 07    LDA    #$07,X
E83C: 63 09       BNE    $E847
E83E: 41 24 08    LDD    #$08,X
E841: 55 07 16 57 ADDD   $1657
E845: 60 07       BRA    $E84E
E847: 41 24 08    LDD    #$08,X
E84A: 57 07 16 57 SUBD   $1657
E84E: 58 07 16 04 STD    $1604
E852: 8F          RTS
E853: 12 54 33    LDA    #$33,U
E856: 34 04       CMPA   #$04
E858: 72 10       BCS    $E86A
E85A: 1C 04       SUBA   #$04
E85C: 9C          ASLA
E85D: 44 FD 3A    LDY    #$FD3A
E860: 45 B0       LDY    A,Y
E862: 12 54 3C    LDA    #$3C,U
E865: 9C          ASLA
E866: 09 B0       LEAY   A,Y
E868: 60 0D       BRA    $E877
E86A: 9C          ASLA
E86B: 44 FD 32    LDY    #$FD32
E86E: 45 B0       LDY    A,Y
E870: 12 54 3C    LDA    #$3C,U
E873: 9C          ASLA
E874: 9C          ASLA
E875: 09 B0       LEAY   A,Y
E877: 13 30       LDB    ,Y+
E879: 17 54 12    ADDB   #$12,U
E87C: 3B 07 16 5C STB    $165C
E880: 13 30       LDB    ,Y+
E882: 17 54 12    ADDB   #$12,U
E885: 3B 07 16 5E STB    $165E
E889: 12 54 3C    LDA    #$3C,U
E88C: 34 02       CMPA   #$02
E88E: 73 15       BEQ    $E8A5
E890: 13 30       LDB    ,Y+
E892: B2          SEX
E893: 55 54 08    ADDD   #$08,U
E896: 58 07 16 60 STD    $1660
E89A: 13 30       LDB    ,Y+
E89C: B2          SEX
E89D: 55 54 08    ADDD   #$08,U
E8A0: 58 07 16 62 STD    $1662
E8A4: 8F          RTS
E8A5: 12 54 07    LDA    #$07,U
E8A8: 73 E6       BEQ    $E890
E8AA: 13 30       LDB    ,Y+
E8AC: B2          SEX
E8AD: 58 C4 AD    STD    <$AD
E8B0: 41 54 08    LDD    #$08,U
E8B3: 57 C4 AD    SUBD   <$AD
E8B6: 58 07 16 62 STD    $1662
E8BA: 13 30       LDB    ,Y+
E8BC: B2          SEX
E8BD: 58 C4 AD    STD    <$AD
E8C0: 41 54 08    LDD    #$08,U
E8C3: 57 C4 AD    SUBD   <$AD
E8C6: 58 07 16 60 STD    $1660
E8CA: 8F          RTS
E8CB: 12 54 00    LDA    #$00,U
E8CE: 73 5F       BEQ    $E92F
E8D0: 12 24 38    LDA    #$38,X
E8D3: 73 09       BEQ    $E8DE
E8D5: 12 54 3C    LDA    #$3C,U
E8D8: 34 02       CMPA   #$02
E8DA: 62 53       BCC    $E92F
E8DC: 60 15       BRA    $E8F3
E8DE: 12 54 3C    LDA    #$3C,U
E8E1: 34 02       CMPA   #$02
E8E3: 63 4A       BNE    $E92F
E8E5: 13 54 0E    LDB    #$0E,U
E8E8: 1F 24 0E    SUBB   #$0E,X
E8EB: 15 06       ADDB   #$06
E8ED: 35 0C       CMPB   #$0C
E8EF: 61 3E       BHI    $E92F
E8F1: 60 12       BRA    $E905
E8F3: 13 54 0E    LDB    #$0E,U
E8F6: 1F 24 0E    SUBB   #$0E,X
E8F9: 15 04       ADDB   #$04
E8FB: 35 08       CMPB   #$08
E8FD: 61 30       BHI    $E92F
E8FF: 41 07 16 04 LDD    $1604
E903: 73 2B       BEQ    $E930
E905: AB FF 4B    LBSR   $E853
E908: 12 07 16 06 LDA    $1606
E90C: 36 07 16 5C CMPA   $165C
E910: 61 1D       BHI    $E92F
E912: 36 07 16 5E CMPA   $165E
E916: 72 17       BCS    $E92F
E918: 41 07 16 04 LDD    $1604
E91C: 4B 07 16 60 CMPD   $1660
E920: 72 0D       BCS    $E92F
E922: 4B 07 16 62 CMPD   $1662
E926: 61 07       BHI    $E92F
E928: 5B 24 39    STU    #$39,X
E92B: 82 07 16 31 CLR    $1631
E92F: 8F          RTS
E930: 12 24 07    LDA    #$07,X
E933: 63 1D       BNE    $E952
E935: 41 24 08    LDD    #$08,X
E938: 54 00 0C    ADDD   #$000C
E93B: 4B 54 08    CMPD   #$08,U
E93E: 62 EF       BCC    $E92F
E940: 45 24 39    LDY    #$39,X
E943: 73 08       BEQ    $E94D
E945: 45 34 08    LDY    #$08,Y
E948: 4F 54 08    CMPY   #$08,U
E94B: 72 E2       BCS    $E92F
E94D: 5B 24 39    STU    #$39,X
E950: 60 DD       BRA    $E92F
E952: 41 24 08    LDD    #$08,X
E955: 56 00 0C    SUBD   #$000C
E958: 4B 54 08    CMPD   #$08,U
E95B: 72 D2       BCS    $E92F
E95D: 45 24 39    LDY    #$39,X
E960: 73 08       BEQ    $E96A
E962: 45 34 08    LDY    #$08,Y
E965: 4F 54 08    CMPY   #$08,U
E968: 62 C5       BCC    $E92F
E96A: 5B 24 39    STU    #$39,X
E96D: 60 C0       BRA    $E92F
E96F: 38 81       SETLN  #$81
E971: AB 7D 86    LBSR   $66FA
E974: 39 C4 BA    SETLN  <current_bank_ba
E977: 8F          RTS
E978: 0C 70       PUSHS  U,Y,X
E97A: 42 05 5C    LDX    #$055C
E97D: 46 FE 4E    LDU    #$FE4E
E980: 9C          ASLA
E981: 08 A0       LEAX   A,X
E983: 47 D0       LDU    A,U
E985: 91          TSTB
E986: 63 05       BNE    $E98D
E988: 08 24 FE    LEAX   #$-02,X
E98B: 60 0E       BRA    $E99B
E98D: 12 22       LDA    ,-X
E98F: 18 01       ADCA   #$01
E991: B1          DAA
E992: 3A 26       STA    ,X
E994: 12 22       LDA    ,-X
E996: 18 00       ADCA   #$00
E998: B1          DAA
E999: 3A 26       STA    ,X
E99B: AA 03       BSR    $E9A0
E99D: 0E 70       PULLS  X,Y,U
E99F: 8F          RTS
E9A0: 12 26       LDA    ,X
E9A2: 63 08       BNE    $E9AC
E9A4: 10 10       LDA    #$10
E9A6: AA 2A       BSR    $E9D2
E9A8: AA 28       BSR    $E9D2
E9AA: 60 10       BRA    $E9BC
E9AC: 93          LSRA
E9AD: 93          LSRA
E9AE: 93          LSRA
E9AF: 93          LSRA
E9B0: 63 02       BNE    $E9B4
E9B2: 10 10       LDA    #$10
E9B4: AA 1C       BSR    $E9D2
E9B6: 12 26       LDA    ,X
E9B8: 24 0F       ANDA   #$0F
E9BA: AA 16       BSR    $E9D2
E9BC: 12 24 01    LDA    #$01,X
E9BF: 93          LSRA
E9C0: 93          LSRA
E9C1: 93          LSRA
E9C2: 93          LSRA
E9C3: 63 06       BNE    $E9CB
E9C5: 92 26       TST    ,X
E9C7: 63 02       BNE    $E9CB
E9C9: 10 10       LDA    #$10
E9CB: AA 05       BSR    $E9D2
E9CD: 12 24 01    LDA    #$01,X
E9D0: 24 0F       ANDA   #$0F
E9D2: 3A 50       STA    ,U+
E9D4: 8F          RTS
E9D5: 92 C4 1C    TST    <$1C
E9D8: 73 07       BEQ    $E9E1
E9DA: 13 C4 A1    LDB    <$A1
E9DD: 29 80       BITB   #$80
E9DF: 73 1A       BEQ    $E9FB
E9E1: 0C 20       PUSHS  Y
E9E3: 45 C4 16    LDY    <$16
E9E6: 3A 30       STA    ,Y+
E9E8: 4E 04 9F    CMPY   #$049F
E9EB: 71 03       BLS    $E9F0
E9ED: 44 04 80    LDY    #$0480
E9F0: 5A C4 16    STY    <$16
E9F3: 0E 20       PULLS  Y
E9F5: 8F          RTS
E9F6: 92 C4 1C    TST    <$1C
E9F9: 73 E6       BEQ    $E9E1
E9FB: 8F          RTS
E9FC: 10 00       LDA    #$00
E9FE: 68 FF E0    LBRA   $E9E1
EA01: 10 FF       LDA    #$FF
EA03: 68 FF CF    LBRA   $E9D5
EA06: 10 50       LDA    #$50
EA08: 68 FF CA    LBRA   $E9D5
EA0B: 10 52       LDA    #$52
EA0D: 68 FF C5    LBRA   $E9D5
EA10: 10 5B       LDA    #$5B
EA12: 68 FF C0    LBRA   $E9D5
EA15: 10 62       LDA    #$62
EA17: 68 FF DC    LBRA   $E9F6
EA1A: 10 54       LDA    #$54
EA1C: 68 FF B6    LBRA   $E9D5
EA1F: 10 6B       LDA    #$6B
EA21: 68 FF B1    LBRA   $E9D5
EA24: 10 55       LDA    #$55
EA26: 68 FF AC    LBRA   $E9D5
EA29: 10 56       LDA    #$56
EA2B: 68 FF A7    LBRA   $E9D5
EA2E: 10 56       LDA    #$56
EA30: 68 FF A2    LBRA   $E9D5
EA33: 10 56       LDA    #$56
EA35: 68 FF 9D    LBRA   $E9D5
EA38: 10 56       LDA    #$56
EA3A: 68 FF 98    LBRA   $E9D5
EA3D: 10 04       LDA    #$04
EA3F: 68 FF 93    LBRA   $E9D5
EA42: 10 05       LDA    #$05
EA44: 68 FF 8E    LBRA   $E9D5
EA47: 10 0C       LDA    #$0C
EA49: 68 FF 89    LBRA   $E9D5
EA4C: 10 07       LDA    #$07
EA4E: 68 FF 84    LBRA   $E9D5
EA51: 10 64       LDA    #$64
EA53: 68 FF 8B    LBRA   $E9E1
EA56: 10 0A       LDA    #$0A
EA58: 68 FF 7A    LBRA   $E9D5
EA5B: 10 5F       LDA    #$5F
EA5D: 68 FF 75    LBRA   $E9D5
EA60: 10 51       LDA    #$51
EA62: 68 FF 70    LBRA   $E9D5
EA65: 10 68       LDA    #$68
EA67: 68 FF 6B    LBRA   $E9D5
EA6A: 10 53       LDA    #$53
EA6C: 68 FF 66    LBRA   $E9D5
EA6F: 10 5D       LDA    #$5D
EA71: 68 FF 61    LBRA   $E9D5
EA74: 10 5C       LDA    #$5C
EA76: 68 FF 5C    LBRA   $E9D5
EA79: 10 5E       LDA    #$5E
EA7B: 68 FF 57    LBRA   $E9D5
EA7E: 10 60       LDA    #$60
EA80: 68 FF 52    LBRA   $E9D5
EA83: 10 61       LDA    #$61
EA85: 68 FF 4D    LBRA   $E9D5
EA88: 10 63       LDA    #$63
EA8A: 68 FF 48    LBRA   $E9D5
EA8D: 10 65       LDA    #$65
EA8F: 68 FF 43    LBRA   $E9D5
EA92: 10 67       LDA    #$67
EA94: 68 FF 3E    LBRA   $E9D5
EA97: 10 6C       LDA    #$6C
EA99: 68 FF 39    LBRA   $E9D5
EA9C: 10 6F       LDA    #$6F
EA9E: 68 FF 34    LBRA   $E9D5
EAA1: 10 66       LDA    #$66
EAA3: 68 FF 2F    LBRA   $E9D5
EAA6: 10 69       LDA    #$69
EAA8: 68 FF 2A    LBRA   $E9D5
EAAB: 10 6A       LDA    #$6A
EAAD: 68 FF 25    LBRA   $E9D5
EAB0: 10 6D       LDA    #$6D
EAB2: 68 FF 20    LBRA   $E9D5
EAB5: 10 70       LDA    #$70
EAB7: 68 FF 1B    LBRA   $E9D5
EABA: 10 71       LDA    #$71
EABC: 68 FF 16    LBRA   $E9D5
EABF: 10 72       LDA    #$72
EAC1: 68 FF 11    LBRA   $E9D5
EAC4: 10 76       LDA    #$76
EAC6: 68 FF 0C    LBRA   $E9D5
EAC9: 10 73       LDA    #$73
EACB: 68 FF 07    LBRA   $E9D5
EACE: 10 74       LDA    #$74
EAD0: 68 FF 02    LBRA   $E9D5
EAD3: 10 06       LDA    #$06
EAD5: 68 FE FD    LBRA   $E9D5
EAD8: 10 08       LDA    #$08
EADA: 68 FE F8    LBRA   $E9D5
EADD: 10 75       LDA    #$75
EADF: 68 FE F3    LBRA   $E9D5
EAE2: 10 5A       LDA    #$5A
EAE4: 68 FE EE    LBRA   $E9D5
EAE7: 10 77       LDA    #$77
EAE9: 68 FE E9    LBRA   $E9D5
EAEC: 10 78       LDA    #$78
EAEE: 68 FE E4    LBRA   $E9D5
EAF1: 10 79       LDA    #$79
EAF3: 68 FE DF    LBRA   $E9D5
EAF6: 10 7B       LDA    #$7B
EAF8: 68 FE DA    LBRA   $E9D5
EAFB: 10 7C       LDA    #$7C
EAFD: 68 FE D5    LBRA   $E9D5
EB00: 10 7D       LDA    #$7D
EB02: 68 FE D0    LBRA   $E9D5
EB05: 10 7E       LDA    #$7E
EB07: 68 FE CB    LBRA   $E9D5
EB0A: 10 7A       LDA    #$7A
EB0C: 68 FE C6    LBRA   $E9D5
EB0F: 10 58       LDA    #$58
EB11: 68 FE C1    LBRA   $E9D5
EB14: 10 57       LDA    #$57
EB16: 68 FE BC    LBRA   $E9D5
EB19: 10 0D       LDA    #$0D
EB1B: 68 FE B7    LBRA   $E9D5
EB1E: 10 80       LDA    #$80
EB20: 68 FE D3    LBRA   $E9F6
EB23: 10 81       LDA    #$81
EB25: 68 FE CE    LBRA   $E9F6
EB28: 10 82       LDA    #$82
EB2A: 68 FE C9    LBRA   $E9F6
EB2D: 10 83       LDA    #$83
EB2F: 68 FE C4    LBRA   $E9F6
EB32: 10 84       LDA    #$84
EB34: 68 FE BF    LBRA   $E9F6
EB37: 10 85       LDA    #$85
EB39: 68 FE BA    LBRA   $E9F6
EB3C: 10 86       LDA    #$86
EB3E: 68 FE B5    LBRA   $E9F6
EB41: 10 87       LDA    #$87
EB43: 68 FE B0    LBRA   $E9F6
EB46: 10 88       LDA    #$88
EB48: 68 FE AB    LBRA   $E9F6
EB4B: 10 8A       LDA    #$8A
EB4D: 68 FE A6    LBRA   $E9F6
EB50: 10 8B       LDA    #$8B
EB52: 68 FE A1    LBRA   $E9F6
EB55: 10 8C       LDA    #$8C
EB57: 68 FE 9C    LBRA   $E9F6
EB5A: 10 8D       LDA    #$8D
EB5C: 68 FE 97    LBRA   $E9F6
EB5F: 10 8E       LDA    #$8E
EB61: 68 FE 71    LBRA   $E9D5
EB64: 10 8F       LDA    #$8F
EB66: 68 FE 8D    LBRA   $E9F6
EB69: 10 90       LDA    #$90
EB6B: 68 FE 88    LBRA   $E9F6
EB6E: 10 91       LDA    #$91
EB70: 68 FE 83    LBRA   $E9F6
EB73: 10 92       LDA    #$92
EB75: 68 FE 7E    LBRA   $E9F6
EB78: 42 FE 52    LDX    #jump_table_fe52
EB7B: 12 C4 0C    LDA    <$0C
EB7E: 9C          ASLA
EB7F: A8 A8       JMP    [A,X]	; [indirect_jump] [nb_entries=3]
EB81: 80          CLRA
EB82: 3A 07 05 3C STA    $053C
EB86: 8B 07 05 24 INC    $0524
EB8A: AB 9D 1B    LBSR   $88A8
EB8D: 42 60 D4    LDX    #$60D4
EB90: AB C1 D8    LBSR   $AD6B
EB93: 10 89       LDA    #$89
EB95: 3A C4 BA    STA    <current_bank_ba
EB98: 39 C4 BA    SETLN  <current_bank_ba
EB9B: AB AC 9C    LBSR   $983A
EB9E: AB 9C B2    LBSR   $8853
EBA1: AB 9C C1    LBSR   $8865
EBA4: AB 9D 40    LBSR   $88E7
EBA7: 40 09 80    LDD    #$0980
EBAA: 58 C4 0A    STD    <$0A
EBAD: 8B C4 0C    INC    <$0C
EBB0: 10 04       LDA    #$04
EBB2: 3A C4 AA    STA    <$AA
EBB5: 46 5D 08    LDU    #$5D08
EBB8: 42 FE 56    LDX    #$FE56
EBBB: 41 21       LDD    ,X++
EBBD: 58 54 01    STD    #$01,U
EBC0: 12 20       LDA    ,X+
EBC2: 3A 54 03    STA    #$03,U
EBC5: 0A 54 08    LEAU   #$08,U
EBC8: 8E C4 AA    DEC    <$AA
EBCB: 63 EE       BNE    $EBBB
EBCD: 10 04       LDA    #$04
EBCF: 3A C4 AA    STA    <$AA
EBD2: 42 FE 62    LDX    #$FE62
EBD5: 46 5D 08    LDU    #$5D08
EBD8: 12 C4 C5    LDA    <$C5
EBDB: 8C          DECA
EBDC: 9C          ASLA
EBDD: 43 A0       LDX    A,X
EBDF: 11 01       LDB    #$01
EBE1: 2B 07 05 3D BITB   $053D
EBE5: 73 10       BEQ    $EBF7
EBE7: 0C 04       PUSHS  B
EBE9: 41 21       LDD    ,X++
EBEB: 3A 56       STA    ,U
EBED: 3B 54 05    STB    #$05,U
EBF0: 41 21       LDD    ,X++
EBF2: 58 54 06    STD    #$06,U
EBF5: 0E 04       PULLS  B
EBF7: 0A 54 08    LEAU   #$08,U
EBFA: 9D          ASLB
EBFB: 8E C4 AA    DEC    <$AA
EBFE: 63 E1       BNE    $EBE1
EC00: 8F          RTS
EC01: 41 C4 0A    LDD    <$0A
EC04: 56 00 01    SUBD   #$0001
EC07: 58 C4 0A    STD    <$0A
EC0A: 63 1B       BNE    $EC27
EC0C: 80          CLRA
EC0D: 3A 07 05 3E STA    $053E
EC11: 3A 07 05 4D STA    $054D
EC15: 3A 07 05 42 STA    $0542
EC19: 3A 07 05 31 STA    $0531
EC1D: 8B C4 0C    INC    <$0C
EC20: 3B 07 05 24 STB    $0524
EC24: 3B C4 3F    STB    <$3F
EC27: 4A 00 C0    CMPD   #$00C0
EC2A: 73 1F       BEQ    $EC4B
EC2C: 4A 08 C0    CMPD   #$08C0
EC2F: 73 06       BEQ    $EC37
EC31: 4A 06 E0    CMPD   #$06E0
EC34: 73 08       BEQ    $EC3E
EC36: 8F          RTS
EC37: 10 0E       LDA    #$0E
EC39: 3A 07 05 04 STA    $0504
EC3D: 8F          RTS
EC3E: 10 30       LDA    #$30
EC40: 3A 07 05 4D STA    $054D
EC44: 10 06       LDA    #$06
EC46: 3A 07 05 31 STA    $0531
EC4A: 8F          RTS
EC4B: 10 FF       LDA    #$FF
EC4D: 3A 07 05 4D STA    $054D
EC51: 10 0A       LDA    #$0A
EC53: 3A 07 05 31 STA    $0531
EC57: 8F          RTS
EC58: 12 C4 11    LDA    <$11
EC5B: 24 07       ANDA   #$07
EC5D: 63 11       BNE    $EC70
EC5F: 12 07 05 25 LDA    $0525
EC63: 89          INCA
EC64: 3A 07 05 25 STA    $0525
EC68: 34 03       CMPA   #$03
EC6A: 63 04       BNE    $EC70
EC6C: 82 07 05 25 CLR    $0525
EC70: 11 02       LDB    #$02
EC72: 42 5D 08    LDX    #$5D08
EC75: 46 FE 92    LDU    #$FE92
EC78: 12 07 05 25 LDA    $0525
EC7C: 9C          ASLA
EC7D: 41 D0       LDD    A,U
EC7F: 3A 24 02    STA    #$02,X
EC82: 3B 24 0A    STB    #$0A,X
EC85: 12 C4 0C    LDA    <$0C
EC88: 9C          ASLA
EC89: 42 FE A8    LDX    #jump_table_fea8
EC8C: A8 A8       JMP    [A,X]        ; [indirect_jump] [nb_entries=6]
EC8E: 82 07 05 3C CLR    $053C
EC92: 82 07 05 25 CLR    $0525
EC96: AB 9C 0F    LBSR   $88A8
EC99: 42 60 C2    LDX    #$60C2
EC9C: AB C0 CC    LBSR   $AD6B
EC9F: 10 89       LDA    #$89
ECA1: 3A C4 BA    STA    <current_bank_ba
ECA4: 39 C4 BA    SETLN  <current_bank_ba
ECA7: AB AB FA    LBSR   $98A4
ECAA: AB 9B 95    LBSR   $8842
ECAD: AB 9B B5    LBSR   $8865
ECB0: AB 9C 34    LBSR   $88E7
ECB3: 10 0D       LDA    #$0D
ECB5: 3A 07 05 04 STA    $0504
ECB9: 40 01 FF    LDD    #$01FF
ECBC: 58 C4 0A    STD    <$0A
ECBF: 3A C4 0C    STA    <$0C
ECC2: 10 08       LDA    #$08
ECC4: 3A C4 AA    STA    <$AA
ECC7: 42 5D 08    LDX    #$5D08
ECCA: 46 FE 98    LDU    #$FE98
ECCD: 41 51       LDD    ,U++
ECCF: 58 21       STD    ,X++
ECD1: 8E C4 AA    DEC    <$AA
ECD4: 63 F7       BNE    $ECCD
ECD6: 68 FE 68    LBRA   $EB41
ECD9: 41 C4 0A    LDD    <$0A
ECDC: 73 0C       BEQ    $ECEA
ECDE: 56 00 01    SUBD   #$0001
ECE1: 58 C4 0A    STD    <$0A
ECE4: 4A 01 00    CMPD   #$0100
ECE7: 73 05       BEQ    $ECEE
ECE9: 8F          RTS
ECEA: 8B C4 0C    INC    <$0C
ECED: 8F          RTS
ECEE: 68 FD EC    LBRA   $EADD
ECF1: 8F          RTS
ECF2: 8F          RTS
ECF3: 42 09 00    LDX    #$0900
ECF6: 12 24 00    LDA    #$00,X
ECF9: 73 4A       BEQ    $ED45
ECFB: 12 24 35    LDA    #$35,X
ECFE: 65 45       BPL    $ED45
ED00: 41 24 0B    LDD    #$0B,X
ED03: 63 07       BNE    $ED0C
ED05: 41 24 10    LDD    #$10,X
ED08: 63 02       BNE    $ED0C
ED0A: 60 39       BRA    $ED45
ED0C: AB DB 81    LBSR   $C890
ED0F: 12 24 3B    LDA    #$3B,X
ED12: 65 1B       BPL    $ED2F
ED14: 41 24 0B    LDD    #$0B,X
ED17: 73 2C       BEQ    $ED45
ED19: 75 0B       BMI    $ED26
ED1B: 41 07 16 2A LDD    $162A
ED1F: 4A 01 72    CMPD   #$0172
ED22: 72 21       BCS    $ED45
ED24: 60 09       BRA    $ED2F
ED26: 41 07 16 2A LDD    $162A
ED2A: 4A 00 88    CMPD   #$0088
ED2D: 62 16       BCC    $ED45
ED2F: 80          CLRA
ED30: 81          CLRB
ED31: 58 24 0B    STD    #$0B,X
ED34: 58 24 10    STD    #$10,X
ED37: 12 24 02    LDA    #$02,X
ED3A: 1C 2D       SUBA   #$2D
ED3C: 63 07       BNE    $ED45
ED3E: 89          INCA
ED3F: 3A 24 06    STA    #$06,X
ED42: AB FD 16    LBSR   $EA5B
ED45: 08 24 40    LEAX   #$40,X
ED48: 4C 09 60    CMPX   #$0960
ED4B: 72 A9       BCS    $ECF6
ED4D: 8F          RTS
ED4E: 12 07 05 35 LDA    $0535
ED52: 42 FF A8    LDX    #$FFA8
ED55: 12 A0       LDA    A,X
ED57: 3A C4 BA    STA    <current_bank_ba
ED5A: 39 C4 BA    SETLN  <current_bank_ba
ED5D: 8F          RTS
ED5E: 82 07 18 F9 CLR    $18F9
ED62: 82 07 16 4C CLR    $164C
ED66: 10 03       LDA    #$03
ED68: 3A 07 05 26 STA    $0526
ED6C: 12 07 05 35 LDA    $0535
ED70: 42 FF AD    LDX    #$FFAD
ED73: 12 A0       LDA    A,X
ED75: 3A C4 D4    STA    <$D4
ED78: 40 03 FF    LDD    #$03FF
ED7B: 3A 07 05 2B STA    $052B
ED7F: 10 01       LDA    #$01
ED81: 3A C4 3B    STA    <$3B
ED84: 3A C4 1C    STA    <$1C
ED87: 3A C4 C5    STA    <$C5
ED8A: 12 07 05 35 LDA    $0535
ED8E: 34 04       CMPA   #$04
ED90: 63 02       BNE    $ED94
ED92: 11 FD       LDB    #$FD
ED94: 3B 07 05 08 STB    $0508
ED98: 3B 07 05 09 STB    $0509
ED9C: 10 30       LDA    #$30
ED9E: 3A 07 05 62 STA    $0562
EDA2: 40 FF FE    LDD    #$FFFE
EDA5: 58 C4 10    STD    <$10
EDA8: AB FF A3    LBSR   $ED4E
EDAB: 12 07 05 35 LDA    $0535
EDAF: 42 FF B2    LDX    #$FFB2
EDB2: 9C          ASLA
EDB3: 41 A0       LDD    A,X
EDB5: 58 C4 E8    STD    <$E8
EDB8: 10 02       LDA    #$02
EDBA: 3A C4 AA    STA    <$AA
EDBD: 44 1B 00    LDY    #$1B00
EDC0: 42 FF 94    LDX    #$FF94
EDC3: 12 07 05 35 LDA    $0535
EDC7: 9C          ASLA
EDC8: 9C          ASLA
EDC9: 08 A0       LEAX   A,X
EDCB: 59 C4 AB    STX    <$AB
EDCE: 43 26       LDX    ,X
EDD0: 59 36       STX    ,Y
EDD2: 41 26       LDD    ,X
EDD4: 58 34 08    STD    #$08,Y
EDD7: 09 34 02    LEAY   #$02,Y
EDDA: 43 C4 AB    LDX    <$AB
EDDD: 08 24 02    LEAX   #$02,X
EDE0: 59 C4 AB    STX    <$AB
EDE3: 43 26       LDX    ,X
EDE5: 8E C4 AA    DEC    <$AA
EDE8: 63 E6       BNE    $EDD0
EDEA: 68 A3 3C    LBRA   $9129
EDED: 42 09 00    LDX    #$0900
EDF0: 46 05 62    LDU    #$0562
EDF3: AB 00 3D    LBSR   $EE33
EDF6: 42 09 40    LDX    #$0940
EDF9: 46 05 64    LDU    #$0564
EDFC: AB 00 34    LBSR   $EE33
EDFF: AB FF 4C    LBSR   $ED4E
EE02: 42 05 08    LDX    #$0508
EE05: 46 1B 00    LDU    #$1B00
EE08: 44 1B 08    LDY    #$1B08
EE0B: 41 36       LDD    ,Y
EE0D: 8C          DECA
EE0E: 3A 36       STA    ,Y
EE10: 63 0F       BNE    $EE21
EE12: 0C 14       PUSHS  X,B
EE14: 43 56       LDX    ,U
EE16: 08 24 02    LEAX   #$02,X
EE19: 59 56       STX    ,U
EE1B: 41 26       LDD    ,X
EE1D: 58 36       STD    ,Y
EE1F: 0E 14       PULLS  B,X
EE21: 84          COMB
EE22: 3B 26       STB    ,X
EE24: 08 24 01    LEAX   #$01,X
EE27: 0A 54 02    LEAU   #$02,U
EE2A: 09 34 02    LEAY   #$02,Y
EE2D: 4C 05 0A    CMPX   #$050A
EE30: 72 D9       BCS    $EE0B
EE32: 8F          RTS
EE33: 12 24 00    LDA    #$00,X
EE36: 73 0A       BEQ    $EE42
EE38: 12 56       LDA    ,U
EE3A: 63 06       BNE    $EE42
EE3C: 40 00 01    LDD    #$0001
EE3F: 58 C4 E8    STD    <$E8
EE42: 8F          RTS

jump_table_ef4a:
	dc.w	$8467	; $ef4a
	dc.w	$8478	; $ef4c
	dc.w	$84a7	; $ef4e
	dc.w	$84ac	; $ef50
	dc.w	$84b1	; $ef52
	dc.w	$84b2	; $ef54
	dc.w	$84b3	; $ef56
	dc.w	$84b4	; $ef58
	dc.w	$84b4	; $ef5a
	dc.w	$84b4	; $ef5c
	dc.w	$84b4	; $ef5e
	dc.w	$84b4	; $ef60
	dc.w	$84b4	; $ef62
	dc.w	$84b4	; $ef64
	dc.w	$0000	; $ef66
jump_table_f349:
	dc.w	$8924	; $f349
	dc.w	$899d	; $f34b
	dc.w	$8b45	; $f34d
	dc.w	$8c7f	; $f34f
	dc.w	$91fd	; $f351
	dc.w	$892d	; $f353
	dc.w	$894c	; $f355
	dc.w	$8958	; $f357
	dc.w	$89eb	; $f359
	dc.w	$8a01	; $f35b
	dc.w	$8a32	; $f35d
	dc.w	$8a69	; $f35f
	dc.w	$8a90	; $f361
	dc.w	$8a9a	; $f363
	dc.w	$8abf	; $f365
	dc.w	$8b34	; $f367
	dc.w	$8b3a	; $f369
	dc.w	$8b68	; $f36b
	dc.w	$8c32	; $f36d
	dc.w	$8c6f	; $f36f
	dc.w	$8c75	; $f371
	dc.w	$8c8e	; $f373
	dc.w	$8cb3	; $f375
	dc.w	$8cc5	; $f377
	dc.w	$8d02	; $f379
	dc.w	$8d73	; $f37b
	dc.w	$8dc9	; $f37d
	dc.w	$8dea	; $f37f
	dc.w	$8e2f	; $f381
	dc.w	$8e7c	; $f383
	dc.w	$8e85	; $f385
	dc.w	$8ea9	; $f387
	dc.w	$8ec1	; $f389
	dc.w	$eb28	; $f38b
	dc.w	$eb37	; $f38d
	dc.w	$eb50	; $f38f
	dc.w	$eb6e	; $f391
	dc.w	$eb28	; $f393
	dc.w	$eb37	; $f395
	dc.w	$eb50	; $f397
	dc.w	$eb6e	; $f399
	dc.w	$eb73	; $f39b
jump_table_f353:
	dc.w	$892d	; $f353
	dc.w	$894c	; $f355
	dc.w	$8958	; $f357
	dc.w	$89eb	; $f359
	dc.w	$8a01	; $f35b
	dc.w	$8a32	; $f35d
	dc.w	$8a69	; $f35f
	dc.w	$8a90	; $f361
	dc.w	$8a9a	; $f363
	dc.w	$8abf	; $f365
	dc.w	$8b34	; $f367
	dc.w	$8b3a	; $f369
	dc.w	$8b68	; $f36b
	dc.w	$8c32	; $f36d
	dc.w	$8c6f	; $f36f
	dc.w	$8c75	; $f371
	dc.w	$8c8e	; $f373
	dc.w	$8cb3	; $f375
	dc.w	$8cc5	; $f377
	dc.w	$8d02	; $f379
	dc.w	$8d73	; $f37b
	dc.w	$8dc9	; $f37d
	dc.w	$8dea	; $f37f
	dc.w	$8e2f	; $f381
	dc.w	$8e7c	; $f383
	dc.w	$8e85	; $f385
	dc.w	$8ea9	; $f387
	dc.w	$8ec1	; $f389
	dc.w	$eb28	; $f38b
	dc.w	$eb37	; $f38d
	dc.w	$eb50	; $f38f
	dc.w	$eb6e	; $f391
	dc.w	$eb28	; $f393
	dc.w	$eb37	; $f395
	dc.w	$eb50	; $f397
	dc.w	$eb6e	; $f399
	dc.w	$eb73	; $f39b
jump_table_f359:
	dc.w	$89eb	; $f359
	dc.w	$8a01	; $f35b
	dc.w	$8a32	; $f35d
	dc.w	$8a69	; $f35f
	dc.w	$8a90	; $f361
	dc.w	$8a9a	; $f363
	dc.w	$8abf	; $f365
	dc.w	$8b34	; $f367
	dc.w	$8b3a	; $f369
	dc.w	$8b68	; $f36b
	dc.w	$8c32	; $f36d
	dc.w	$8c6f	; $f36f
	dc.w	$8c75	; $f371
	dc.w	$8c8e	; $f373
	dc.w	$8cb3	; $f375
	dc.w	$8cc5	; $f377
	dc.w	$8d02	; $f379
	dc.w	$8d73	; $f37b
	dc.w	$8dc9	; $f37d
	dc.w	$8dea	; $f37f
	dc.w	$8e2f	; $f381
	dc.w	$8e7c	; $f383
	dc.w	$8e85	; $f385
	dc.w	$8ea9	; $f387
	dc.w	$8ec1	; $f389
	dc.w	$eb28	; $f38b
	dc.w	$eb37	; $f38d
	dc.w	$eb50	; $f38f
	dc.w	$eb6e	; $f391
	dc.w	$eb28	; $f393
	dc.w	$eb37	; $f395
	dc.w	$eb50	; $f397
	dc.w	$eb6e	; $f399
	dc.w	$eb73	; $f39b
jump_table_f36b:
	dc.w	$8b68	; $f36b
	dc.w	$8c32	; $f36d
	dc.w	$8c6f	; $f36f
	dc.w	$8c75	; $f371
	dc.w	$8c8e	; $f373
	dc.w	$8cb3	; $f375
	dc.w	$8cc5	; $f377
	dc.w	$8d02	; $f379
	dc.w	$8d73	; $f37b
	dc.w	$8dc9	; $f37d
	dc.w	$8dea	; $f37f
	dc.w	$8e2f	; $f381
	dc.w	$8e7c	; $f383
	dc.w	$8e85	; $f385
	dc.w	$8ea9	; $f387
	dc.w	$8ec1	; $f389
	dc.w	$eb28	; $f38b
	dc.w	$eb37	; $f38d
	dc.w	$eb50	; $f38f
	dc.w	$eb6e	; $f391
	dc.w	$eb28	; $f393
	dc.w	$eb37	; $f395
	dc.w	$eb50	; $f397
	dc.w	$eb6e	; $f399
	dc.w	$eb73	; $f39b
jump_table_f373:
	dc.w	$8c8e	; $f373
	dc.w	$8cb3	; $f375
	dc.w	$8cc5	; $f377
	dc.w	$8d02	; $f379
	dc.w	$8d73	; $f37b
	dc.w	$8dc9	; $f37d
	dc.w	$8dea	; $f37f
	dc.w	$8e2f	; $f381
	dc.w	$8e7c	; $f383
	dc.w	$8e85	; $f385
	dc.w	$8ea9	; $f387
	dc.w	$8ec1	; $f389
	dc.w	$eb28	; $f38b
	dc.w	$eb37	; $f38d
	dc.w	$eb50	; $f38f
	dc.w	$eb6e	; $f391
	dc.w	$eb28	; $f393
	dc.w	$eb37	; $f395
	dc.w	$eb50	; $f397
	dc.w	$eb6e	; $f399
	dc.w	$eb73	; $f39b
jump_table_f389:
	dc.w	$8ec1	; $f389
	dc.w	$eb28	; $f38b
	dc.w	$eb37	; $f38d
	dc.w	$eb50	; $f38f
	dc.w	$eb6e	; $f391
	dc.w	$eb28	; $f393
	dc.w	$eb37	; $f395
	dc.w	$eb50	; $f397
	dc.w	$eb6e	; $f399
	dc.w	$eb73	; $f39b
jump_table_f3af:
	dc.w	$9206	; $f3af
	dc.w	$9274	; $f3b1
	dc.w	$92f1	; $f3b3
	dc.w	$9362	; $f3b5
	dc.w	$93b3	; $f3b7
	dc.w	$93ca	; $f3b9
	dc.w	$941a	; $f3bb
	dc.w	$9466	; $f3bd
	dc.w	$9490	; $f3bf
	dc.w	$94d0	; $f3c1
	dc.w	$9500	; $f3c3
	dc.w	$953e	; $f3c5
	dc.w	$954a	; $f3c7
	dc.w	$e4ff	; $f3c9
	dc.w	$8014	; $f3cb
jump_table_f3c1:
	dc.w	$94d0	; $f3c1
	dc.w	$9500	; $f3c3
	dc.w	$953e	; $f3c5
	dc.w	$954a	; $f3c7
	dc.w	$e4ff	; $f3c9
	dc.w	$8014	; $f3cb
jump_table_f478:
	dc.w	$a483	; $f478
	dc.w	$99f0	; $f47a
	dc.w	$9a00	; $f47c
	dc.w	$abf2	; $f47e
	dc.w	$9ab8	; $f480
	dc.w	$9cbe	; $f482
	dc.w	$9d87	; $f484
	dc.w	$9ddb	; $f486
	dc.w	$9df5	; $f488
	dc.w	$9e0f	; $f48a
	dc.w	$9df5	; $f48c
	dc.w	$9e29	; $f48e
	dc.w	$9e0f	; $f490
	dc.w	$a295	; $f492
	dc.w	$a2a8	; $f494
	dc.w	$a2d7	; $f496
	dc.w	$a33e	; $f498
	dc.w	$a37f	; $f49a
	dc.w	$a3ae	; $f49c
	dc.w	$a3ca	; $f49e
	dc.w	$f4c2	; $f4a0
	dc.w	$f4d0	; $f4a2
	dc.w	$f4de	; $f4a4
	dc.w	$f4ec	; $f4a6
	dc.w	$f4fa	; $f4a8
	dc.w	$f508	; $f4aa
	dc.w	$f516	; $f4ac
	dc.w	$f524	; $f4ae
	dc.w	$f508	; $f4b0
	dc.w	$f4b4	; $f4b2
jump_table_f480:
	dc.w	$9ab8	; $f480
	dc.w	$9cbe	; $f482
	dc.w	$9d87	; $f484
	dc.w	$9ddb	; $f486
	dc.w	$9df5	; $f488
	dc.w	$9e0f	; $f48a
	dc.w	$9df5	; $f48c
	dc.w	$9e29	; $f48e
	dc.w	$9e0f	; $f490
	dc.w	$a295	; $f492
	dc.w	$a2a8	; $f494
	dc.w	$a2d7	; $f496
	dc.w	$a33e	; $f498
	dc.w	$a37f	; $f49a
	dc.w	$a3ae	; $f49c
	dc.w	$a3ca	; $f49e
	dc.w	$f4c2	; $f4a0
	dc.w	$f4d0	; $f4a2
	dc.w	$f4de	; $f4a4
	dc.w	$f4ec	; $f4a6
	dc.w	$f4fa	; $f4a8
	dc.w	$f508	; $f4aa
	dc.w	$f516	; $f4ac
	dc.w	$f524	; $f4ae
	dc.w	$f508	; $f4b0
	dc.w	$f4b4	; $f4b2
jump_table_f532:
	dc.w	$9ad6	; $f532
	dc.w	$9afe	; $f534
	dc.w	$9b69	; $f536
	dc.w	$9b69	; $f538
	dc.w	$9be5	; $f53a
	dc.w	$9b1a	; $f53c
	dc.w	$9b4c	; $f53e
	dc.w	$9b5c	; $f540
	dc.w	$9aa9	; $f542
	dc.w	$9afe	; $f544
	dc.w	$9b69	; $f546
	dc.w	$9b69	; $f548
	dc.w	$9be5	; $f54a
	dc.w	$9c19	; $f54c
	dc.w	$9b1a	; $f54e
	dc.w	$9c34	; $f550
	dc.w	$9b4c	; $f552
	dc.w	$9d4f	; $f554
	dc.w	$9d6a	; $f556
	dc.w	$9d5b	; $f558
	dc.w	$9d74	; $f55a
	dc.w	$9aa9	; $f55c
	dc.w	$9c3b	; $f55e
	dc.w	$9df4	; $f560
	dc.w	$9e41	; $f562
	dc.w	$9e64	; $f564
	dc.w	$9e74	; $f566
	dc.w	$9e8f	; $f568
	dc.w	$9eaa	; $f56a
	dc.w	$9e4c	; $f56c
	dc.w	$9ecb	; $f56e
	dc.w	$9edd	; $f570
	dc.w	$9f0a	; $f572
	dc.w	$9f47	; $f574
	dc.w	$9e41	; $f576
	dc.w	$9ca1	; $f578
	dc.w	$9c85	; $f57a
	dc.w	$9c18	; $f57c
	dc.w	$9c18	; $f57e
	dc.w	$9c63	; $f580
	dc.w	$9c18	; $f582
	dc.w	$9c18	; $f584
	dc.w	$9c41	; $f586
jump_table_f592:
	dc.w	$9cd6	; $f592
	dc.w	$9cea	; $f594
	dc.w	$9d01	; $f596
	dc.w	$9d21	; $f598
	dc.w	$9d32	; $f59a
jump_table_f554:
	dc.w	$9d4f	; $f554
	dc.w	$9d6a	; $f556
	dc.w	$9d5b	; $f558
	dc.w	$9d74	; $f55a
	dc.w	$9aa9	; $f55c
	dc.w	$9c3b	; $f55e
	dc.w	$9df4	; $f560
	dc.w	$9e41	; $f562
	dc.w	$9e64	; $f564
	dc.w	$9e74	; $f566
	dc.w	$9e8f	; $f568
	dc.w	$9eaa	; $f56a
	dc.w	$9e4c	; $f56c
	dc.w	$9ecb	; $f56e
	dc.w	$9edd	; $f570
	dc.w	$9f0a	; $f572
	dc.w	$9f47	; $f574
	dc.w	$9e41	; $f576
	dc.w	$9ca1	; $f578
	dc.w	$9c85	; $f57a
	dc.w	$9c18	; $f57c
	dc.w	$9c18	; $f57e
	dc.w	$9c63	; $f580
	dc.w	$9c18	; $f582
	dc.w	$9c18	; $f584
	dc.w	$9c41	; $f586
jump_table_f578:
	dc.w	$9ca1	; $f578
	dc.w	$9c85	; $f57a
	dc.w	$9c18	; $f57c
	dc.w	$9c18	; $f57e
	dc.w	$9c63	; $f580
	dc.w	$9c18	; $f582
	dc.w	$9c18	; $f584
	dc.w	$9c41	; $f586
jump_table_f55c:
	dc.w	$9aa9	; $f55c
	dc.w	$9c3b	; $f55e
	dc.w	$9df4	; $f560
	dc.w	$9e41	; $f562
	dc.w	$9e64	; $f564
	dc.w	$9e74	; $f566
	dc.w	$9e8f	; $f568
	dc.w	$9eaa	; $f56a
	dc.w	$9e4c	; $f56c
	dc.w	$9ecb	; $f56e
	dc.w	$9edd	; $f570
	dc.w	$9f0a	; $f572
	dc.w	$9f47	; $f574
	dc.w	$9e41	; $f576
	dc.w	$9ca1	; $f578
	dc.w	$9c85	; $f57a
	dc.w	$9c18	; $f57c
	dc.w	$9c18	; $f57e
	dc.w	$9c63	; $f580
	dc.w	$9c18	; $f582
	dc.w	$9c18	; $f584
	dc.w	$9c41	; $f586
jump_table_f562:
	dc.w	$9e41	; $f562
	dc.w	$9e64	; $f564
	dc.w	$9e74	; $f566
	dc.w	$9e8f	; $f568
	dc.w	$9eaa	; $f56a
	dc.w	$9e4c	; $f56c
	dc.w	$9ecb	; $f56e
	dc.w	$9edd	; $f570
	dc.w	$9f0a	; $f572
	dc.w	$9f47	; $f574
	dc.w	$9e41	; $f576
	dc.w	$9ca1	; $f578
	dc.w	$9c85	; $f57a
	dc.w	$9c18	; $f57c
	dc.w	$9c18	; $f57e
	dc.w	$9c63	; $f580
	dc.w	$9c18	; $f582
	dc.w	$9c18	; $f584
	dc.w	$9c41	; $f586
jump_table_f3f9:
	dc.w	$9f58	; $f3f9
	dc.w	$9f81	; $f3fb
	dc.w	$a003	; $f3fd
	dc.w	$a0be	; $f3ff
	dc.w	$a0e0	; $f401
	dc.w	$a0f8	; $f403
	dc.w	$a142	; $f405
	dc.w	$a156	; $f407
	dc.w	$a1a5	; $f409
	dc.w	$a1ae	; $f40b
	dc.w	$a215	; $f40d
jump_table_f494:
	dc.w	$a2a8	; $f494
	dc.w	$a2d7	; $f496
	dc.w	$a33e	; $f498
	dc.w	$a37f	; $f49a
	dc.w	$a3ae	; $f49c
	dc.w	$a3ca	; $f49e
	dc.w	$f4c2	; $f4a0
	dc.w	$f4d0	; $f4a2
	dc.w	$f4de	; $f4a4
	dc.w	$f4ec	; $f4a6
	dc.w	$f4fa	; $f4a8
	dc.w	$f508	; $f4aa
	dc.w	$f516	; $f4ac
	dc.w	$f524	; $f4ae
	dc.w	$f508	; $f4b0
	dc.w	$f4b4	; $f4b2
jump_table_f655:
jump_table_f47e:
	dc.w	$abf2	; $f47e
	dc.w	$9ab8	; $f480
	dc.w	$9cbe	; $f482
	dc.w	$9d87	; $f484
	dc.w	$9ddb	; $f486
	dc.w	$9df5	; $f488
	dc.w	$9e0f	; $f48a
	dc.w	$9df5	; $f48c
	dc.w	$9e29	; $f48e
	dc.w	$9e0f	; $f490
	dc.w	$a295	; $f492
	dc.w	$a2a8	; $f494
	dc.w	$a2d7	; $f496
	dc.w	$a33e	; $f498
	dc.w	$a37f	; $f49a
	dc.w	$a3ae	; $f49c
	dc.w	$a3ca	; $f49e
	dc.w	$f4c2	; $f4a0
	dc.w	$f4d0	; $f4a2
	dc.w	$f4de	; $f4a4
	dc.w	$f4ec	; $f4a6
	dc.w	$f4fa	; $f4a8
	dc.w	$f508	; $f4aa
	dc.w	$f516	; $f4ac
	dc.w	$f524	; $f4ae
	dc.w	$f508	; $f4b0
	dc.w	$f4b4	; $f4b2
jump_table_f693:
	dc.w	$ae6a	; $f693
	dc.w	$ae6a	; $f695
	dc.w	$aecb	; $f697
	dc.w	$ae6b	; $f699
	dc.w	$ae8a	; $f69b
	dc.w	$ae6a	; $f69d
	dc.w	$af0c	; $f69f
	dc.w	$ae6a	; $f6a1
	dc.w	$ae6b	; $f6a3
jump_table_f6e7:
	dc.w	$b368	; $f6e7
	dc.w	$b18a	; $f6e9
	dc.w	$b31b	; $f6eb
	dc.w	$b31b	; $f6ed
	dc.w	$b31b	; $f6ef
	dc.w	$b31b	; $f6f1
	dc.w	$b31b	; $f6f3
	dc.w	$b31b	; $f6f5
	dc.w	$b28d	; $f6f7
	dc.w	$b31b	; $f6f9
	dc.w	$b3aa	; $f6fb
	dc.w	$b3e0	; $f6fd
	dc.w	$b4c3	; $f6ff
	dc.w	$b4d0	; $f701
	dc.w	$b566	; $f703
	dc.w	$b3fe	; $f705
	dc.w	$b415	; $f707
	dc.w	$b42c	; $f709
	dc.w	$b435	; $f70b
	dc.w	$bebd	; $f70d
	dc.w	$bf16	; $f70f
	dc.w	$bf67	; $f711
	dc.w	$c2ce	; $f713
	dc.w	$c2ce	; $f715
	dc.w	$c2ce	; $f717
	dc.w	$c2ce	; $f719
jump_table_f71b:
	dc.w	$c153	; $f71b
	dc.w	$c191	; $f71d
	dc.w	$c1a8	; $f71f
	dc.w	$0000	; $f721
	dc.w	$f733	; $f723
	dc.w	$f73b	; $f725
	dc.w	$f743	; $f727
	dc.w	$f74b	; $f729
	dc.w	$f753	; $f72b
	dc.w	$f75b	; $f72d
	dc.w	$f763	; $f72f
	dc.w	$f76b	; $f731
jump_table_f6c7:
	dc.w	$b197	; $f6c7
	dc.w	$b1ae	; $f6c9
	dc.w	$b21a	; $f6cb
	dc.w	$b238	; $f6cd
	dc.w	$b246	; $f6cf
	dc.w	$b24c	; $f6d1
	dc.w	$b281	; $f6d3
	dc.w	$b31b	; $f6d5
	dc.w	$b2a9	; $f6d7
	dc.w	$b2d6	; $f6d9
	dc.w	$b31c	; $f6db
	dc.w	$b38b	; $f6dd
	dc.w	$b329	; $f6df
	dc.w	$b337	; $f6e1
	dc.w	$b343	; $f6e3
	dc.w	$b34f	; $f6e5
	dc.w	$b368	; $f6e7
	dc.w	$b18a	; $f6e9
	dc.w	$b31b	; $f6eb
	dc.w	$b31b	; $f6ed
	dc.w	$b31b	; $f6ef
	dc.w	$b31b	; $f6f1
	dc.w	$b31b	; $f6f3
	dc.w	$b31b	; $f6f5
	dc.w	$b28d	; $f6f7
	dc.w	$b31b	; $f6f9
	dc.w	$b3aa	; $f6fb
	dc.w	$b3e0	; $f6fd
	dc.w	$b4c3	; $f6ff
	dc.w	$b4d0	; $f701
	dc.w	$b566	; $f703
	dc.w	$b3fe	; $f705
	dc.w	$b415	; $f707
	dc.w	$b42c	; $f709
	dc.w	$b435	; $f70b
	dc.w	$bebd	; $f70d
	dc.w	$bf16	; $f70f
	dc.w	$bf67	; $f711
	dc.w	$c2ce	; $f713
	dc.w	$c2ce	; $f715
	dc.w	$c2ce	; $f717
	dc.w	$c2ce	; $f719
	dc.w	$c153	; $f71b
	dc.w	$c191	; $f71d
	dc.w	$c1a8	; $f71f
	dc.w	$0000	; $f721
	dc.w	$f733	; $f723
	dc.w	$f73b	; $f725
	dc.w	$f743	; $f727
	dc.w	$f74b	; $f729
	dc.w	$f753	; $f72b
	dc.w	$f75b	; $f72d
	dc.w	$f763	; $f72f
	dc.w	$f76b	; $f731
jump_table_f7e7:
	dc.w	$be8d	; $f7e7
	dc.w	$c56b	; $f7e9
	dc.w	$c4d2	; $f7eb
	dc.w	$ca5a	; $f7ed
	dc.w	$c627	; $f7ef
	dc.w	$c817	; $f7f1
	dc.w	$c7b4	; $f7f3
	dc.w	$ca5a	; $f7f5
	dc.w	$c66b	; $f7f7
	dc.w	$c738	; $f7f9
	dc.w	$c6c2	; $f7fb
	dc.w	$ca5a	; $f7fd
	dc.w	$ff06	; $f7ff
jump_table_f6d5:
	dc.w	$b31b	; $f6d5
	dc.w	$b2a9	; $f6d7
	dc.w	$b2d6	; $f6d9
	dc.w	$b31c	; $f6db
	dc.w	$b38b	; $f6dd
	dc.w	$b329	; $f6df
	dc.w	$b337	; $f6e1
	dc.w	$b343	; $f6e3
	dc.w	$b34f	; $f6e5
	dc.w	$b368	; $f6e7
	dc.w	$b18a	; $f6e9
	dc.w	$b31b	; $f6eb
	dc.w	$b31b	; $f6ed
	dc.w	$b31b	; $f6ef
	dc.w	$b31b	; $f6f1
	dc.w	$b31b	; $f6f3
	dc.w	$b31b	; $f6f5
	dc.w	$b28d	; $f6f7
	dc.w	$b31b	; $f6f9
	dc.w	$b3aa	; $f6fb
	dc.w	$b3e0	; $f6fd
	dc.w	$b4c3	; $f6ff
	dc.w	$b4d0	; $f701
	dc.w	$b566	; $f703
	dc.w	$b3fe	; $f705
	dc.w	$b415	; $f707
	dc.w	$b42c	; $f709
	dc.w	$b435	; $f70b
	dc.w	$bebd	; $f70d
	dc.w	$bf16	; $f70f
	dc.w	$bf67	; $f711
	dc.w	$c2ce	; $f713
	dc.w	$c2ce	; $f715
	dc.w	$c2ce	; $f717
	dc.w	$c2ce	; $f719
	dc.w	$c153	; $f71b
	dc.w	$c191	; $f71d
	dc.w	$c1a8	; $f71f
	dc.w	$0000	; $f721
	dc.w	$f733	; $f723
	dc.w	$f73b	; $f725
	dc.w	$f743	; $f727
	dc.w	$f74b	; $f729
	dc.w	$f753	; $f72b
	dc.w	$f75b	; $f72d
	dc.w	$f763	; $f72f
	dc.w	$f76b	; $f731
jump_table_f6df:
	dc.w	$b329	; $f6df
	dc.w	$b337	; $f6e1
	dc.w	$b343	; $f6e3
	dc.w	$b34f	; $f6e5
	dc.w	$b368	; $f6e7
	dc.w	$b18a	; $f6e9
	dc.w	$b31b	; $f6eb
	dc.w	$b31b	; $f6ed
	dc.w	$b31b	; $f6ef
	dc.w	$b31b	; $f6f1
	dc.w	$b31b	; $f6f3
	dc.w	$b31b	; $f6f5
	dc.w	$b28d	; $f6f7
	dc.w	$b31b	; $f6f9
	dc.w	$b3aa	; $f6fb
	dc.w	$b3e0	; $f6fd
	dc.w	$b4c3	; $f6ff
	dc.w	$b4d0	; $f701
	dc.w	$b566	; $f703
	dc.w	$b3fe	; $f705
	dc.w	$b415	; $f707
	dc.w	$b42c	; $f709
	dc.w	$b435	; $f70b
	dc.w	$bebd	; $f70d
	dc.w	$bf16	; $f70f
	dc.w	$bf67	; $f711
	dc.w	$c2ce	; $f713
	dc.w	$c2ce	; $f715
	dc.w	$c2ce	; $f717
	dc.w	$c2ce	; $f719
	dc.w	$c153	; $f71b
	dc.w	$c191	; $f71d
	dc.w	$c1a8	; $f71f
	dc.w	$0000	; $f721
	dc.w	$f733	; $f723
	dc.w	$f73b	; $f725
	dc.w	$f743	; $f727
	dc.w	$f74b	; $f729
	dc.w	$f753	; $f72b
	dc.w	$f75b	; $f72d
	dc.w	$f763	; $f72f
	dc.w	$f76b	; $f731
jump_table_f6fb:
	dc.w	$b3aa	; $f6fb
	dc.w	$b3e0	; $f6fd
	dc.w	$b4c3	; $f6ff
	dc.w	$b4d0	; $f701
	dc.w	$b566	; $f703
	dc.w	$b3fe	; $f705
	dc.w	$b415	; $f707
	dc.w	$b42c	; $f709
	dc.w	$b435	; $f70b
	dc.w	$bebd	; $f70d
	dc.w	$bf16	; $f70f
	dc.w	$bf67	; $f711
	dc.w	$c2ce	; $f713
	dc.w	$c2ce	; $f715
	dc.w	$c2ce	; $f717
	dc.w	$c2ce	; $f719
	dc.w	$c153	; $f71b
	dc.w	$c191	; $f71d
	dc.w	$c1a8	; $f71f
	dc.w	$0000	; $f721
	dc.w	$f733	; $f723
	dc.w	$f73b	; $f725
	dc.w	$f743	; $f727
	dc.w	$f74b	; $f729
	dc.w	$f753	; $f72b
	dc.w	$f75b	; $f72d
	dc.w	$f763	; $f72f
	dc.w	$f76b	; $f731
jump_table_f705:
	dc.w	$b3fe	; $f705
	dc.w	$b415	; $f707
	dc.w	$b42c	; $f709
	dc.w	$b435	; $f70b
	dc.w	$bebd	; $f70d
	dc.w	$bf16	; $f70f
	dc.w	$bf67	; $f711
	dc.w	$c2ce	; $f713
	dc.w	$c2ce	; $f715
	dc.w	$c2ce	; $f717
	dc.w	$c2ce	; $f719
	dc.w	$c153	; $f71b
	dc.w	$c191	; $f71d
	dc.w	$c1a8	; $f71f
	dc.w	$0000	; $f721
	dc.w	$f733	; $f723
	dc.w	$f73b	; $f725
	dc.w	$f743	; $f727
	dc.w	$f74b	; $f729
	dc.w	$f753	; $f72b
	dc.w	$f75b	; $f72d
	dc.w	$f763	; $f72f
	dc.w	$f76b	; $f731
jump_table_f7c1:
	dc.w	$b7bd	; $f7c1
	dc.w	$b9ef	; $f7c3
	dc.w	$ba17	; $f7c5
	dc.w	$ba17	; $f7c7
	dc.w	$b8c9	; $f7c9
	dc.w	$b9f8	; $f7cb
	dc.w	$b9e9	; $f7cd
	dc.w	$bfa9	; $f7cf
	dc.w	$c039	; $f7d1
	dc.w	$c005	; $f7d3
	dc.w	$c039	; $f7d5
	dc.w	$bebc	; $f7d7
	dc.w	$bed7	; $f7d9
	dc.w	$bf67	; $f7db
	dc.w	$bf67	; $f7dd
	dc.w	$bebc	; $f7df
	dc.w	$bf67	; $f7e1
	dc.w	$bf2d	; $f7e3
	dc.w	$bf67	; $f7e5
	dc.w	$be8d	; $f7e7
	dc.w	$c56b	; $f7e9
	dc.w	$c4d2	; $f7eb
	dc.w	$ca5a	; $f7ed
	dc.w	$c627	; $f7ef
	dc.w	$c817	; $f7f1
	dc.w	$c7b4	; $f7f3
	dc.w	$ca5a	; $f7f5
	dc.w	$c66b	; $f7f7
	dc.w	$c738	; $f7f9
	dc.w	$c6c2	; $f7fb
	dc.w	$ca5a	; $f7fd
	dc.w	$ff06	; $f7ff
jump_table_f7c7:
	dc.w	$ba17	; $f7c7
	dc.w	$b8c9	; $f7c9
	dc.w	$b9f8	; $f7cb
	dc.w	$b9e9	; $f7cd
	dc.w	$bfa9	; $f7cf
	dc.w	$c039	; $f7d1
	dc.w	$c005	; $f7d3
	dc.w	$c039	; $f7d5
	dc.w	$bebc	; $f7d7
	dc.w	$bed7	; $f7d9
	dc.w	$bf67	; $f7db
	dc.w	$bf67	; $f7dd
	dc.w	$bebc	; $f7df
	dc.w	$bf67	; $f7e1
	dc.w	$bf2d	; $f7e3
	dc.w	$bf67	; $f7e5
	dc.w	$be8d	; $f7e7
	dc.w	$c56b	; $f7e9
	dc.w	$c4d2	; $f7eb
	dc.w	$ca5a	; $f7ed
	dc.w	$c627	; $f7ef
	dc.w	$c817	; $f7f1
	dc.w	$c7b4	; $f7f3
	dc.w	$ca5a	; $f7f5
	dc.w	$c66b	; $f7f7
	dc.w	$c738	; $f7f9
	dc.w	$c6c2	; $f7fb
	dc.w	$ca5a	; $f7fd
	dc.w	$ff06	; $f7ff
jump_table_f7bb:
	dc.w	$ba8a	; $f7bb
	dc.w	$bdc7	; $f7bd
	dc.w	$bcff	; $f7bf
	dc.w	$b7bd	; $f7c1
	dc.w	$b9ef	; $f7c3
	dc.w	$ba17	; $f7c5
	dc.w	$ba17	; $f7c7
	dc.w	$b8c9	; $f7c9
	dc.w	$b9f8	; $f7cb
	dc.w	$b9e9	; $f7cd
	dc.w	$bfa9	; $f7cf
	dc.w	$c039	; $f7d1
	dc.w	$c005	; $f7d3
	dc.w	$c039	; $f7d5
	dc.w	$bebc	; $f7d7
	dc.w	$bed7	; $f7d9
	dc.w	$bf67	; $f7db
	dc.w	$bf67	; $f7dd
	dc.w	$bebc	; $f7df
	dc.w	$bf67	; $f7e1
	dc.w	$bf2d	; $f7e3
	dc.w	$bf67	; $f7e5
	dc.w	$be8d	; $f7e7
	dc.w	$c56b	; $f7e9
	dc.w	$c4d2	; $f7eb
	dc.w	$ca5a	; $f7ed
	dc.w	$c627	; $f7ef
	dc.w	$c817	; $f7f1
	dc.w	$c7b4	; $f7f3
	dc.w	$ca5a	; $f7f5
	dc.w	$c66b	; $f7f7
	dc.w	$c738	; $f7f9
	dc.w	$c6c2	; $f7fb
	dc.w	$ca5a	; $f7fd
	dc.w	$ff06	; $f7ff
jump_table_f70d:
	dc.w	$bebd	; $f70d
	dc.w	$bf16	; $f70f
	dc.w	$bf67	; $f711
	dc.w	$c2ce	; $f713
	dc.w	$c2ce	; $f715
	dc.w	$c2ce	; $f717
	dc.w	$c2ce	; $f719
	dc.w	$c153	; $f71b
	dc.w	$c191	; $f71d
	dc.w	$c1a8	; $f71f
	dc.w	$0000	; $f721
	dc.w	$f733	; $f723
	dc.w	$f73b	; $f725
	dc.w	$f743	; $f727
	dc.w	$f74b	; $f729
	dc.w	$f753	; $f72b
	dc.w	$f75b	; $f72d
	dc.w	$f763	; $f72f
	dc.w	$f76b	; $f731
jump_table_f82f:
	dc.w	$ea0b	; $f82f
	dc.w	$ea0b	; $f831
	dc.w	$ea0b	; $f833
	dc.w	$ea0b	; $f835
	dc.w	$ea06	; $f837
	dc.w	$ea06	; $f839
	dc.w	$ea6a	; $f83b
	dc.w	$ea6a	; $f83d
	dc.w	$ea06	; $f83f
	dc.w	$ea06	; $f841
	dc.w	$ea6a	; $f843
	dc.w	$ea0b	; $f845
	dc.w	$ea0b	; $f847
	dc.w	$ea0b	; $f849
	dc.w	$ea0b	; $f84b
	dc.w	$eae2	; $f84d
	dc.w	$ea0b	; $f84f
	dc.w	$b7ac	; $f851
	dc.w	$ea24	; $f853
	dc.w	$eaa1	; $f855
	dc.w	$b7ac	; $f857
	dc.w	$eaa1	; $f859
	dc.w	$ea0b	; $f85b
jump_table_f6b9:
	dc.w	$bd3c	; $f6b9
	dc.w	$bd41	; $f6bb
	dc.w	$bd46	; $f6bd
	dc.w	$bd41	; $f6bf
	dc.w	$c0cd	; $f6c1
	dc.w	$c0f0	; $f6c3
	dc.w	$c12b	; $f6c5
	dc.w	$b197	; $f6c7
	dc.w	$b1ae	; $f6c9
	dc.w	$b21a	; $f6cb
	dc.w	$b238	; $f6cd
	dc.w	$b246	; $f6cf
	dc.w	$b24c	; $f6d1
	dc.w	$b281	; $f6d3
	dc.w	$b31b	; $f6d5
	dc.w	$b2a9	; $f6d7
	dc.w	$b2d6	; $f6d9
	dc.w	$b31c	; $f6db
	dc.w	$b38b	; $f6dd
	dc.w	$b329	; $f6df
	dc.w	$b337	; $f6e1
	dc.w	$b343	; $f6e3
	dc.w	$b34f	; $f6e5
	dc.w	$b368	; $f6e7
	dc.w	$b18a	; $f6e9
	dc.w	$b31b	; $f6eb
	dc.w	$b31b	; $f6ed
	dc.w	$b31b	; $f6ef
	dc.w	$b31b	; $f6f1
	dc.w	$b31b	; $f6f3
	dc.w	$b31b	; $f6f5
	dc.w	$b28d	; $f6f7
	dc.w	$b31b	; $f6f9
	dc.w	$b3aa	; $f6fb
	dc.w	$b3e0	; $f6fd
	dc.w	$b4c3	; $f6ff
	dc.w	$b4d0	; $f701
	dc.w	$b566	; $f703
	dc.w	$b3fe	; $f705
	dc.w	$b415	; $f707
	dc.w	$b42c	; $f709
	dc.w	$b435	; $f70b
	dc.w	$bebd	; $f70d
	dc.w	$bf16	; $f70f
	dc.w	$bf67	; $f711
	dc.w	$c2ce	; $f713
	dc.w	$c2ce	; $f715
	dc.w	$c2ce	; $f717
	dc.w	$c2ce	; $f719
	dc.w	$c153	; $f71b
	dc.w	$c191	; $f71d
	dc.w	$c1a8	; $f71f
	dc.w	$0000	; $f721
	dc.w	$f733	; $f723
	dc.w	$f73b	; $f725
	dc.w	$f743	; $f727
	dc.w	$f74b	; $f729
	dc.w	$f753	; $f72b
	dc.w	$f75b	; $f72d
	dc.w	$f763	; $f72f
	dc.w	$f76b	; $f731
jump_table_f7d7:
	dc.w	$bebc	; $f7d7
	dc.w	$bed7	; $f7d9
	dc.w	$bf67	; $f7db
	dc.w	$bf67	; $f7dd
	dc.w	$bebc	; $f7df
	dc.w	$bf67	; $f7e1
	dc.w	$bf2d	; $f7e3
	dc.w	$bf67	; $f7e5
	dc.w	$be8d	; $f7e7
	dc.w	$c56b	; $f7e9
	dc.w	$c4d2	; $f7eb
	dc.w	$ca5a	; $f7ed
	dc.w	$c627	; $f7ef
	dc.w	$c817	; $f7f1
	dc.w	$c7b4	; $f7f3
	dc.w	$ca5a	; $f7f5
	dc.w	$c66b	; $f7f7
	dc.w	$c738	; $f7f9
	dc.w	$c6c2	; $f7fb
	dc.w	$ca5a	; $f7fd
	dc.w	$ff06	; $f7ff
jump_table_f6bf:
	dc.w	$bd41	; $f6bf
	dc.w	$c0cd	; $f6c1
	dc.w	$c0f0	; $f6c3
	dc.w	$c12b	; $f6c5
	dc.w	$b197	; $f6c7
	dc.w	$b1ae	; $f6c9
	dc.w	$b21a	; $f6cb
	dc.w	$b238	; $f6cd
	dc.w	$b246	; $f6cf
	dc.w	$b24c	; $f6d1
	dc.w	$b281	; $f6d3
	dc.w	$b31b	; $f6d5
	dc.w	$b2a9	; $f6d7
	dc.w	$b2d6	; $f6d9
	dc.w	$b31c	; $f6db
	dc.w	$b38b	; $f6dd
	dc.w	$b329	; $f6df
	dc.w	$b337	; $f6e1
	dc.w	$b343	; $f6e3
	dc.w	$b34f	; $f6e5
	dc.w	$b368	; $f6e7
	dc.w	$b18a	; $f6e9
	dc.w	$b31b	; $f6eb
	dc.w	$b31b	; $f6ed
	dc.w	$b31b	; $f6ef
	dc.w	$b31b	; $f6f1
	dc.w	$b31b	; $f6f3
	dc.w	$b31b	; $f6f5
	dc.w	$b28d	; $f6f7
	dc.w	$b31b	; $f6f9
	dc.w	$b3aa	; $f6fb
	dc.w	$b3e0	; $f6fd
	dc.w	$b4c3	; $f6ff
	dc.w	$b4d0	; $f701
	dc.w	$b566	; $f703
	dc.w	$b3fe	; $f705
	dc.w	$b415	; $f707
	dc.w	$b42c	; $f709
	dc.w	$b435	; $f70b
	dc.w	$bebd	; $f70d
	dc.w	$bf16	; $f70f
	dc.w	$bf67	; $f711
	dc.w	$c2ce	; $f713
	dc.w	$c2ce	; $f715
	dc.w	$c2ce	; $f717
	dc.w	$c2ce	; $f719
	dc.w	$c153	; $f71b
	dc.w	$c191	; $f71d
	dc.w	$c1a8	; $f71f
	dc.w	$0000	; $f721
	dc.w	$f733	; $f723
	dc.w	$f73b	; $f725
	dc.w	$f743	; $f727
	dc.w	$f74b	; $f729
	dc.w	$f753	; $f72b
	dc.w	$f75b	; $f72d
	dc.w	$f763	; $f72f
	dc.w	$f76b	; $f731
jump_table_f7df:
	dc.w	$bebc	; $f7df
	dc.w	$bf67	; $f7e1
	dc.w	$bf2d	; $f7e3
	dc.w	$bf67	; $f7e5
	dc.w	$be8d	; $f7e7
	dc.w	$c56b	; $f7e9
	dc.w	$c4d2	; $f7eb
	dc.w	$ca5a	; $f7ed
	dc.w	$c627	; $f7ef
	dc.w	$c817	; $f7f1
	dc.w	$c7b4	; $f7f3
	dc.w	$ca5a	; $f7f5
	dc.w	$c66b	; $f7f7
	dc.w	$c738	; $f7f9
	dc.w	$c6c2	; $f7fb
	dc.w	$ca5a	; $f7fd
	dc.w	$ff06	; $f7ff
jump_table_f7b3:
	dc.w	$bf91	; $f7b3
	dc.w	$bfed	; $f7b5
	dc.w	$bfed	; $f7b7
	dc.w	$bf91	; $f7b9
	dc.w	$ba8a	; $f7bb
	dc.w	$bdc7	; $f7bd
	dc.w	$bcff	; $f7bf
	dc.w	$b7bd	; $f7c1
	dc.w	$b9ef	; $f7c3
	dc.w	$ba17	; $f7c5
	dc.w	$ba17	; $f7c7
	dc.w	$b8c9	; $f7c9
	dc.w	$b9f8	; $f7cb
	dc.w	$b9e9	; $f7cd
	dc.w	$bfa9	; $f7cf
	dc.w	$c039	; $f7d1
	dc.w	$c005	; $f7d3
	dc.w	$c039	; $f7d5
	dc.w	$bebc	; $f7d7
	dc.w	$bed7	; $f7d9
	dc.w	$bf67	; $f7db
	dc.w	$bf67	; $f7dd
	dc.w	$bebc	; $f7df
	dc.w	$bf67	; $f7e1
	dc.w	$bf2d	; $f7e3
	dc.w	$bf67	; $f7e5
	dc.w	$be8d	; $f7e7
	dc.w	$c56b	; $f7e9
	dc.w	$c4d2	; $f7eb
	dc.w	$ca5a	; $f7ed
	dc.w	$c627	; $f7ef
	dc.w	$c817	; $f7f1
	dc.w	$c7b4	; $f7f3
	dc.w	$ca5a	; $f7f5
	dc.w	$c66b	; $f7f7
	dc.w	$c738	; $f7f9
	dc.w	$c6c2	; $f7fb
	dc.w	$ca5a	; $f7fd
	dc.w	$ff06	; $f7ff
jump_table_f80f:
	dc.w	$be5a	; $f80f
	dc.w	$be61	; $f811
	dc.w	$be53	; $f813
	dc.w	$be61	; $f815
	dc.w	$be5a	; $f817
	dc.w	$be61	; $f819
	dc.w	$be53	; $f81b
	dc.w	$be61	; $f81d
jump_table_f825:
jump_table_fb77:
jump_table_fbb9:
	dc.w	$cc1c	; $fbb9
	dc.w	$cc99	; $fbbb
	dc.w	$ccba	; $fbbd
	dc.w	$cc98	; $fbbf
	dc.w	$cbff	; $fbc1
	dc.w	$cbe9	; $fbc3
	dc.w	$cb9d	; $fbc5
	dc.w	$cbad	; $fbc7
	dc.w	$cbb8	; $fbc9
	dc.w	$cc98	; $fbcb
jump_table_fbc1:
	dc.w	$cbff	; $fbc1
	dc.w	$cbe9	; $fbc3
	dc.w	$cb9d	; $fbc5
	dc.w	$cbad	; $fbc7
	dc.w	$cbb8	; $fbc9
	dc.w	$cc98	; $fbcb
jump_table_fba1:
	dc.w	$cdc5	; $fba1
	dc.w	$cec3	; $fba3
	dc.w	$cedc	; $fba5
	dc.w	$cefa	; $fba7
	dc.w	$cf1d	; $fba9
	dc.w	$cf2a	; $fbab
	dc.w	$d2b7	; $fbad
	dc.w	$d2f1	; $fbaf
	dc.w	$d310	; $fbb1
	dc.w	$d345	; $fbb3
	dc.w	$d37f	; $fbb5
	dc.w	$d344	; $fbb7
	dc.w	$cc1c	; $fbb9
	dc.w	$cc99	; $fbbb
	dc.w	$ccba	; $fbbd
	dc.w	$cc98	; $fbbf
	dc.w	$cbff	; $fbc1
	dc.w	$cbe9	; $fbc3
	dc.w	$cb9d	; $fbc5
	dc.w	$cbad	; $fbc7
	dc.w	$cbb8	; $fbc9
	dc.w	$cc98	; $fbcb
jump_table_fb89:
	dc.w	$d03b	; $fb89
	dc.w	$d07a	; $fb8b
	dc.w	$d091	; $fb8d
	dc.w	$d0a5	; $fb8f
	dc.w	$d1b4	; $fb91
	dc.w	$d1d3	; $fb93
	dc.w	$d1da	; $fb95
	dc.w	$d1fc	; $fb97
	dc.w	$d1d2	; $fb99
	dc.w	$d288	; $fb9b
	dc.w	$d291	; $fb9d
	dc.w	$d2a8	; $fb9f
	dc.w	$cdc5	; $fba1
	dc.w	$cec3	; $fba3
	dc.w	$cedc	; $fba5
	dc.w	$cefa	; $fba7
	dc.w	$cf1d	; $fba9
	dc.w	$cf2a	; $fbab
	dc.w	$d2b7	; $fbad
	dc.w	$d2f1	; $fbaf
	dc.w	$d310	; $fbb1
	dc.w	$d345	; $fbb3
	dc.w	$d37f	; $fbb5
	dc.w	$d344	; $fbb7
	dc.w	$cc1c	; $fbb9
	dc.w	$cc99	; $fbbb
	dc.w	$ccba	; $fbbd
	dc.w	$cc98	; $fbbf
	dc.w	$cbff	; $fbc1
	dc.w	$cbe9	; $fbc3
	dc.w	$cb9d	; $fbc5
	dc.w	$cbad	; $fbc7
	dc.w	$cbb8	; $fbc9
	dc.w	$cc98	; $fbcb
jump_table_fb9b:
	dc.w	$d288	; $fb9b
	dc.w	$d291	; $fb9d
	dc.w	$d2a8	; $fb9f
	dc.w	$cdc5	; $fba1
	dc.w	$cec3	; $fba3
	dc.w	$cedc	; $fba5
	dc.w	$cefa	; $fba7
	dc.w	$cf1d	; $fba9
	dc.w	$cf2a	; $fbab
	dc.w	$d2b7	; $fbad
	dc.w	$d2f1	; $fbaf
	dc.w	$d310	; $fbb1
	dc.w	$d345	; $fbb3
	dc.w	$d37f	; $fbb5
	dc.w	$d344	; $fbb7
	dc.w	$cc1c	; $fbb9
	dc.w	$cc99	; $fbbb
	dc.w	$ccba	; $fbbd
	dc.w	$cc98	; $fbbf
	dc.w	$cbff	; $fbc1
	dc.w	$cbe9	; $fbc3
	dc.w	$cb9d	; $fbc5
	dc.w	$cbad	; $fbc7
	dc.w	$cbb8	; $fbc9
	dc.w	$cc98	; $fbcb
jump_table_fbad:
	dc.w	$d2b7	; $fbad
	dc.w	$d2f1	; $fbaf
	dc.w	$d310	; $fbb1
	dc.w	$d345	; $fbb3
	dc.w	$d37f	; $fbb5
	dc.w	$d344	; $fbb7
	dc.w	$cc1c	; $fbb9
	dc.w	$cc99	; $fbbb
	dc.w	$ccba	; $fbbd
	dc.w	$cc98	; $fbbf
	dc.w	$cbff	; $fbc1
	dc.w	$cbe9	; $fbc3
	dc.w	$cb9d	; $fbc5
	dc.w	$cbad	; $fbc7
	dc.w	$cbb8	; $fbc9
	dc.w	$cc98	; $fbcb

jump_table_fd08:
	dc.w	$e5a8	; $fd08
	dc.w	$e5a9	; $fd0a
	dc.w	$e65d	; $fd0c
	dc.w	$e669	; $fd0e
	dc.w	$fd68	; $fd10
	dc.w	$fd68	; $fd12
	dc.w	$fd68	; $fd14
	dc.w	$fd68	; $fd16
	dc.w	$fda8	; $fd18
	dc.w	$fda8	; $fd1a
	dc.w	$fdc6	; $fd1c
	dc.w	$fdd4	; $fd1e
	dc.w	$fd68	; $fd20
	dc.w	$fde0	; $fd22
	dc.w	$fde2	; $fd24
	dc.w	$fdee	; $fd26
	dc.w	$fe0c	; $fd28
	dc.w	$fe1a	; $fd2a
	dc.w	$fe1c	; $fd2c
	dc.w	$fe1e	; $fd2e
	dc.w	$fe20	; $fd30
	dc.w	$fd96	; $fd32
	dc.w	$fd96	; $fd34
	dc.w	$fd96	; $fd36
	dc.w	$fd96	; $fd38
	dc.w	$fe3e	; $fd3a
	dc.w	$fe3e	; $fd3c
	dc.w	$fe3e	; $fd3e
	dc.w	$fe3e	; $fd40
	dc.w	$fda2	; $fd42
	dc.w	$fe3e	; $fd44
	dc.w	$fe3e	; $fd46
	dc.w	$fe3e	; $fd48
	dc.w	$fe3e	; $fd4a
	dc.w	$fe3e	; $fd4c
	dc.w	$fe46	; $fd4e
	dc.w	$fe46	; $fd50
	dc.w	$fe3e	; $fd52
	dc.w	$fe3e	; $fd54
	dc.w	$fe3e	; $fd56
	dc.w	$fe3e	; $fd58
	dc.w	$fe3e	; $fd5a
	dc.w	$fe3e	; $fd5c
	dc.w	$fe3e	; $fd5e
	dc.w	$fe3e	; $fd60
	dc.w	$fe3e	; $fd62
	dc.w	$fe3e	; $fd64
	dc.w	$fe3e	; $fd66
jump_table_fe52:
	dc.w	$eb81	; $fe52
	dc.w	$ec01	; $fe54
	dc.w	$fb00	; $fe56
jump_table_fea8:
	dc.w	$ec8e	; $fea8
	dc.w	$ecd9	; $feaa
	dc.w	$ecf1	; $feac
	dc.w	$ecf2	; $feae
	dc.w	$0000	; $feb0
	dc.w	$0000	; $feb2

table_fc5d:
	dc.w	$0616 
	dc.w	$EAB5 
	dc.w	$0617 
	dc.w	$EAB5 
	dc.w	$0718 
	dc.w	$EAB5 
	dc.w	$0913 
	dc.w	$EA79
	dc.w	$0C13 
	dc.w	$EAFB 
	dc.w	$0C15 
	dc.w	$EAFB 
	dc.w	$0C16 
	dc.w	$EAFB 
	dc.w	$0C17 
	dc.w	$EB0F
	dc.w	$0C18 
	dc.w	$EB0F 
	dc.w	$1112 
	dc.w	$EAB0 
	dc.w	$1214 
	dc.w	$EA97 
	dc.w	$1313 
	dc.w	$EA97
	dc.w	$1314 
	dc.w	$EA97 
	dc.w	$1415 
	dc.w	$EAB0 
	dc.w	$1713 
	dc.w	$EAB0 
	dc.w	$1714 
	dc.w	$EAB0
	dc.w	$1715 
	dc.w	$EAB0 
	dc.w	$1716 
	dc.w	$EAB0 
	dc.w	$1813 
	dc.w	$EAB5 
	dc.w	$1814 
	dc.w	$EAB5
	dc.w	$1915 
	dc.w	$EA79 
	dc.w	$1A12 
	dc.w	$EA97
jump_table_f783:
	dc.w	$C2F6 
	dc.w	$C2F6 
	dc.w	$C326 
	dc.w	$0000 
	dc.w	$C3D5 
	dc.w	$C3D5 
	dc.w	$C46A
	
jump_table_f723:
	dc.w	$F733 
	dc.w	$F73B 
	dc.w	$F743 
	dc.w	$F74B 
	dc.w	$F753 
	dc.w	$F75B 
	dc.w	$F763 
	dc.w	$F76B
	dc.w	$C1BF 
	dc.w	$C1E2 
	dc.w	$C210 
	dc.w	$0000 
	dc.w	$C0AA 
	dc.w	$C1F9 
	dc.w	$C210 
	dc.w	$0000
	dc.w	$C1BF 
	dc.w	$C1E2 
	dc.w	$C227 
	dc.w	$0000 
	dc.w	$C0AA 
	dc.w	$C1F9 
	dc.w	$C227 
	dc.w	$0000
	dc.w	$C0AA 
	dc.w	$C1F9 
	dc.w	$C255 
	dc.w	$0000 
	dc.w	$C1BF 
	dc.w	$C1E2 
	dc.w	$C255 
	dc.w	$0000
	dc.w	$C0AA 
	dc.w	$C1F9 
	dc.w	$C23E 
	dc.w	$0000 
	dc.w	$C1BF 
	dc.w	$C1E2 
	dc.w	$C23E 
	dc.w	$0000
jump_table_f773:
	dc.w	$F78B 
	dc.w	$F793 
	dc.w	$F79B 
	dc.w	$F7A3 
	dc.w	$F78B 
	dc.w	$F793 
	dc.w	$F79B 
	dc.w	$F7AB
	dc.w	$C2F6 
	dc.w	$C2F6 
	dc.w	$C326 
	dc.w	$0000 
	dc.w	$C3D5 
	dc.w	$C3D5 
	dc.w	$C46A 
	dc.w	$0000
	dc.w	$C356 
	dc.w	$C356 
	dc.w	$C3A7 
	dc.w	$0000 
	dc.w	$C356 
	dc.w	$C356 
	dc.w	$C3BE 
	dc.w	$0000
	dc.w	$C3D5 
	dc.w	$C3D5 
	dc.w	$C4A4 
	dc.w	$0000 
	dc.w	$C356 
	dc.w	$C356 
	dc.w	$C4BB
	dc.w	$0000
	dc.w	$BF91 
	dc.w	$BFED 
	dc.w	$BFED 
	dc.w	$BF91 
	dc.w	$BA8A 
	dc.w	$BDC7 
	dc.w	$BCFF 
	dc.w	$B7BD
	dc.w	$B9EF 
	dc.w	$BA17 
	dc.w	$BA17 
	dc.w	$B8C9 
	dc.w	$B9F8 
	dc.w	$B9E9 
	dc.w	$BFA9 
	dc.w	$C039
	dc.w	$C005 
	dc.w	$C039 
	dc.w	$BEBC 
	dc.w	$BED7 
	dc.w	$BF67 
	dc.w	$BF67 
	dc.w	$BEBC 
	dc.w	$BF67
	dc.w	$BF2D 
	dc.w	$BF67 
	dc.w	$BE8D 
	dc.w	$C56B 
	dc.w	$C4D2 
	dc.w	$CA5A 
	dc.w	$C627 
	dc.w	$C817
	dc.w	$C7B4 
	dc.w	$CA5A 
	dc.w	$C66B 
	dc.w	$C738 
	dc.w	$C6C2 
	dc.w	$CA5A 
	dc.w	$FF06 
	
table_d877:
;9D 9D9D
;15 CFB3 
;3A 24E0 
;8F D8AA 
;D8 D7D8 
;EC D8AA
;D8 FED9 
;01 D913
;D9 40D9
;52 D955 
;D9 58D9 
;5B D988 
;D9 91D9 
;A9 D9AF 
;D9 B5D9 
;C1 D9C7
;D9 D3D9
;D9 D9E2 
;01 EA06
;01 EA06 
;02 EA6A 
;02 EAE2 
