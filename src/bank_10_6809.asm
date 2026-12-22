6000: 82 07 16 31 CLR    $1631
6004: 0C 70       PUSHS  U,Y,X
6006: 9C          ASLA
6007: 46 77 2E    LDU    #$772E
600A: A9 D8       JSR    [A,U]
600C: 0E F0       PULLS  X,Y,U,PC
600E: 41 C4 AC    LDD    <$AC
6011: 9D          ASLB
6012: A0          ROLA
6013: 4B C4 AA    CMPD   <$AA
6016: 72 04       BCS    $601C
6018: 8B 07 16 31 INC    $1631
601C: 8F          RTS
601D: 41 C4 AC    LDD    <$AC
6020: 9D          ASLB
6021: A0          ROLA
6022: 4B C4 AA    CMPD   <$AA
6025: 62 04       BCC    $602B
6027: 8B 07 16 31 INC    $1631
602B: 8F          RTS
602C: 41 C4 AA    LDD    <$AA
602F: 4B C4 AC    CMPD   <$AC
6032: 62 04       BCC    $6038
6034: 8B 07 16 31 INC    $1631
6038: 8F          RTS
6039: 41 C4 AA    LDD    <$AA
603C: 4B C4 AC    CMPD   <$AC
603F: 72 04       BCS    $6045
6041: 8B 07 16 31 INC    $1631
6045: 8F          RTS
6046: 41 C4 AC    LDD    <$AC
6049: 9D          ASLB
604A: A0          ROLA
604B: 9D          ASLB
604C: A0          ROLA
604D: 4B C4 AA    CMPD   <$AA
6050: 72 04       BCS    $6056
6052: 8B 07 16 31 INC    $1631
6056: 8F          RTS
6057: 41 C4 AC    LDD    <$AC
605A: 9D          ASLB
605B: A0          ROLA
605C: 9D          ASLB
605D: A0          ROLA
605E: 4B C4 AA    CMPD   <$AA
6061: 62 04       BCC    $6067
6063: 8B 07 16 31 INC    $1631
6067: 8F          RTS
6068: 40 01 57    LDD    #$0157
606B: 57 24 08    SUBD   #$08,X
606E: 62 05       BCC    $6075
6070: 83          COMA
6071: 84          COMB
6072: 54 00 01    ADDD   #$0001
6075: 58 C4 AA    STD    <$AA
6078: 40 00 53    LDD    #$0053
607B: 57 24 0D    SUBD   #$0D,X
607E: 62 05       BCC    $6085
6080: 83          COMA
6081: 84          COMB
6082: 54 00 01    ADDD   #$0001
6085: 58 C4 AC    STD    <$AC
6088: 8F          RTS
6089: 41 24 0D    LDD    #$0D,X
608C: 4A 00 53    CMPD   #$0053
608F: 61 0A       BHI    $609B
6091: 8F          RTS
6092: 41 24 0D    LDD    #$0D,X
6095: 4A 00 53    CMPD   #$0053
6098: 72 01       BCS    $609B
609A: 8F          RTS
609B: 8B 07 16 31 INC    $1631
609F: 8F          RTS
60A0: 41 24 08    LDD    #$08,X
60A3: 4A 01 57    CMPD   #$0157
60A6: 61 F3       BHI    $609B
60A8: 8F          RTS
60A9: AB FF DD    LBSR   $6089
60AC: 12 07 16 31 LDA    $1631
60B0: 63 11       BNE    $60C3
60B2: 60 09       BRA    $60BD
60B4: AB FF DB    LBSR   $6092
60B7: 12 07 16 31 LDA    $1631
60BB: 63 06       BNE    $60C3
60BD: AB FF A8    LBSR   $6068
60C0: AB FF 76    LBSR   $6039
60C3: 8F          RTS
60C4: AB FF C2    LBSR   $6089
60C7: 12 07 16 31 LDA    $1631
60CB: 63 1A       BNE    $60E7
60CD: 60 09       BRA    $60D8
60CF: AB FF C0    LBSR   $6092
60D2: 12 07 16 31 LDA    $1631
60D6: 63 0F       BNE    $60E7
60D8: AB FF C5    LBSR   $60A0
60DB: 12 07 16 31 LDA    $1631
60DF: 63 06       BNE    $60E7
60E1: AB FF 84    LBSR   $6068
60E4: AB FF 36    LBSR   $601D
60E7: 8F          RTS
60E8: AB FF 9E    LBSR   $6089
60EB: 12 07 16 31 LDA    $1631
60EF: 63 23       BNE    $6114
60F1: 60 09       BRA    $60FC
60F3: AB FF 9C    LBSR   $6092
60F6: 12 07 16 31 LDA    $1631
60FA: 63 18       BNE    $6114
60FC: AB FF A1    LBSR   $60A0
60FF: 12 07 16 31 LDA    $1631
6103: 63 0F       BNE    $6114
6105: AB FF 60    LBSR   $6068
6108: AB FF 21    LBSR   $602C
610B: 12 07 16 31 LDA    $1631
610F: 63 03       BNE    $6114
6111: AB FF 43    LBSR   $6057
6114: 8F          RTS
6115: AB FF 71    LBSR   $6089
6118: 12 07 16 31 LDA    $1631
611C: 63 1A       BNE    $6138
611E: 60 09       BRA    $6129
6120: AB FF 6F    LBSR   $6092
6123: 12 07 16 31 LDA    $1631
6127: 63 0F       BNE    $6138
6129: AB FF 74    LBSR   $60A0
612C: 12 07 16 31 LDA    $1631
6130: 63 06       BNE    $6138
6132: AB FF 33    LBSR   $6068
6135: AB FE D6    LBSR   $600E
6138: 8F          RTS
6139: AB FF 64    LBSR   $60A0
613C: 12 07 16 31 LDA    $1631
6140: 63 06       BNE    $6148
6142: AB FF 23    LBSR   $6068
6145: AB FE FE    LBSR   $6046
6148: 8F          RTS
6149: FF          FCB    $FF
614A: FF          FCB    $FF
614B: FF          FCB    $FF
614C: FF          FCB    $FF
614D: FF          FCB    $FF
614E: FF          FCB    $FF
614F: FF          FCB    $FF
6150: FF          FCB    $FF
6151: FF          FCB    $FF
6152: FF          FCB    $FF
6153: FF          FCB    $FF
6154: FF          FCB    $FF
6155: FF          FCB    $FF
6156: FF          FCB    $FF
6157: FF          FCB    $FF
6158: FF          FCB    $FF
6159: FF          FCB    $FF
615A: FF          FCB    $FF
615B: FF          FCB    $FF
615C: FF          FCB    $FF
615D: FF          FCB    $FF
615E: FF          FCB    $FF
615F: FF          FCB    $FF
6160: FF          FCB    $FF
6161: FF          FCB    $FF
6162: FF          FCB    $FF
6163: FF          FCB    $FF
6164: FF          FCB    $FF
6165: FF          FCB    $FF
6166: FF          FCB    $FF
6167: FF          FCB    $FF
6168: FF          FCB    $FF
6169: FF          FCB    $FF
616A: FF          FCB    $FF
616B: FF          FCB    $FF
616C: FF          FCB    $FF
616D: FF          FCB    $FF
616E: FF          FCB    $FF
616F: FF          FCB    $FF
6170: FF          FCB    $FF
6171: FF          FCB    $FF
6172: FF          FCB    $FF
6173: FF          FCB    $FF
6174: FF          FCB    $FF
6175: FF          FCB    $FF
6176: FF          FCB    $FF
6177: FF          FCB    $FF
6178: FF          FCB    $FF
6179: FF          FCB    $FF
617A: FF          FCB    $FF
617B: FF          FCB    $FF
617C: FF          FCB    $FF
617D: FF          FCB    $FF
617E: FF          FCB    $FF
617F: FF          FCB    $FF
6180: FF          FCB    $FF
6181: FF          FCB    $FF
6182: FF          FCB    $FF
6183: FF          FCB    $FF
6184: FF          FCB    $FF
6185: FF          FCB    $FF
6186: FF          FCB    $FF
6187: FF          FCB    $FF
6188: FF          FCB    $FF
6189: FF          FCB    $FF
618A: FF          FCB    $FF
618B: FF          FCB    $FF
618C: FF          FCB    $FF
618D: FF          FCB    $FF
618E: FF          FCB    $FF
618F: FF          FCB    $FF
6190: FF          FCB    $FF
6191: FF          FCB    $FF
6192: FF          FCB    $FF
6193: FF          FCB    $FF
6194: FF          FCB    $FF
6195: FF          FCB    $FF
6196: FF          FCB    $FF
6197: FF          FCB    $FF
6198: FF          FCB    $FF
6199: FF          FCB    $FF
619A: FF          FCB    $FF
619B: FF          FCB    $FF
619C: FF          FCB    $FF
619D: FF          FCB    $FF
619E: FF          FCB    $FF
619F: FF          FCB    $FF
61A0: FF          FCB    $FF
61A1: FF          FCB    $FF
61A2: FF          FCB    $FF
61A3: FF          FCB    $FF
61A4: FF          FCB    $FF
61A5: FF          FCB    $FF
61A6: FF          FCB    $FF
61A7: FF          FCB    $FF
61A8: FF          FCB    $FF
61A9: FF          FCB    $FF
61AA: FF          FCB    $FF
61AB: FF          FCB    $FF
61AC: FF          FCB    $FF
61AD: FF          FCB    $FF
61AE: FF          FCB    $FF
61AF: FF          FCB    $FF
61B0: FF          FCB    $FF
61B1: FF          FCB    $FF
61B2: FF          FCB    $FF
61B3: FF          FCB    $FF
61B4: FF          FCB    $FF
61B5: FF          FCB    $FF
61B6: FF          FCB    $FF
61B7: FF          FCB    $FF
61B8: FF          FCB    $FF
61B9: FF          FCB    $FF
61BA: FF          FCB    $FF
61BB: FF          FCB    $FF
61BC: FF          FCB    $FF
61BD: FF          FCB    $FF
61BE: FF          FCB    $FF
61BF: FF          FCB    $FF
61C0: FF          FCB    $FF
61C1: FF          FCB    $FF
61C2: FF          FCB    $FF
61C3: FF          FCB    $FF
61C4: FF          FCB    $FF
61C5: FF          FCB    $FF
61C6: FF          FCB    $FF
61C7: FF          FCB    $FF
61C8: FF          FCB    $FF
61C9: FF          FCB    $FF
61CA: FF          FCB    $FF
61CB: FF          FCB    $FF
61CC: FF          FCB    $FF
61CD: FF          FCB    $FF
61CE: FF          FCB    $FF
61CF: FF          FCB    $FF
61D0: FF          FCB    $FF
61D1: FF          FCB    $FF
61D2: FF          FCB    $FF
61D3: FF          FCB    $FF
61D4: FF          FCB    $FF
61D5: FF          FCB    $FF
61D6: FF          FCB    $FF
61D7: FF          FCB    $FF
61D8: FF          FCB    $FF
61D9: FF          FCB    $FF
61DA: FF          FCB    $FF
61DB: FF          FCB    $FF
61DC: FF          FCB    $FF
61DD: FF          FCB    $FF
61DE: FF          FCB    $FF
61DF: FF          FCB    $FF
61E0: FF          FCB    $FF
61E1: FF          FCB    $FF
61E2: FF          FCB    $FF
61E3: FF          FCB    $FF
61E4: FF          FCB    $FF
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
64BC: FF          FCB    $FF
64BD: FF          FCB    $FF
64BE: FF          FCB    $FF
64BF: FF          FCB    $FF
64C0: FF          FCB    $FF
64C1: FF          FCB    $FF
64C2: FF          FCB    $FF
64C3: FF          FCB    $FF
64C4: FF          FCB    $FF
64C5: FF          FCB    $FF
64C6: FF          FCB    $FF
64C7: FF          FCB    $FF
64C8: FF          FCB    $FF
64C9: FF          FCB    $FF
64CA: FF          FCB    $FF
64CB: FF          FCB    $FF
64CC: FF          FCB    $FF
64CD: FF          FCB    $FF
64CE: FF          FCB    $FF
64CF: FF          FCB    $FF
64D0: FF          FCB    $FF
64D1: FF          FCB    $FF
64D2: FF          FCB    $FF
64D3: FF          FCB    $FF
64D4: FF          FCB    $FF
64D5: FF          FCB    $FF
64D6: FF          FCB    $FF
64D7: FF          FCB    $FF
64D8: FF          FCB    $FF
64D9: FF          FCB    $FF
64DA: FF          FCB    $FF
64DB: FF          FCB    $FF
64DC: FF          FCB    $FF
64DD: FF          FCB    $FF
64DE: FF          FCB    $FF
64DF: FF          FCB    $FF
64E0: FF          FCB    $FF
64E1: FF          FCB    $FF
64E2: FF          FCB    $FF
64E3: FF          FCB    $FF
64E4: FF          FCB    $FF
64E5: FF          FCB    $FF
64E6: FF          FCB    $FF
64E7: FF          FCB    $FF
64E8: FF          FCB    $FF
64E9: FF          FCB    $FF
64EA: FF          FCB    $FF
64EB: FF          FCB    $FF
64EC: FF          FCB    $FF
64ED: FF          FCB    $FF
64EE: FF          FCB    $FF
64EF: FF          FCB    $FF
64F0: FF          FCB    $FF
64F1: FF          FCB    $FF
64F2: FF          FCB    $FF
64F3: FF          FCB    $FF
64F4: FF          FCB    $FF
64F5: FF          FCB    $FF
64F6: FF          FCB    $FF
64F7: FF          FCB    $FF
64F8: FF          FCB    $FF
64F9: FF          FCB    $FF
64FA: FF          FCB    $FF
64FB: FF          FCB    $FF
64FC: FF          FCB    $FF
64FD: FF          FCB    $FF
64FE: FF          FCB    $FF
64FF: FF          FCB    $FF
6500: FF          FCB    $FF
6501: FF          FCB    $FF
6502: FF          FCB    $FF
6503: FF          FCB    $FF
6504: FF          FCB    $FF
6505: FF          FCB    $FF
6506: FF          FCB    $FF
6507: FF          FCB    $FF
6508: FF          FCB    $FF
6509: FF          FCB    $FF
650A: FF          FCB    $FF
650B: FF          FCB    $FF
650C: FF          FCB    $FF
650D: FF          FCB    $FF
650E: FF          FCB    $FF
650F: FF          FCB    $FF
6510: FF          FCB    $FF
6511: FF          FCB    $FF
6512: FF          FCB    $FF
6513: FF          FCB    $FF
6514: FF          FCB    $FF
6515: FF          FCB    $FF
6516: FF          FCB    $FF
6517: FF          FCB    $FF
6518: FF          FCB    $FF
6519: FF          FCB    $FF
651A: FF          FCB    $FF
651B: FF          FCB    $FF
651C: FF          FCB    $FF
651D: FF          FCB    $FF
651E: FF          FCB    $FF
651F: FF          FCB    $FF
6520: FF          FCB    $FF
6521: FF          FCB    $FF
6522: FF          FCB    $FF
6523: FF          FCB    $FF
6524: FF          FCB    $FF
6525: FF          FCB    $FF
6526: FF          FCB    $FF
6527: FF          FCB    $FF
6528: FF          FCB    $FF
6529: FF          FCB    $FF
652A: FF          FCB    $FF
652B: FF          FCB    $FF
652C: FF          FCB    $FF
652D: FF          FCB    $FF
652E: FF          FCB    $FF
652F: FF          FCB    $FF
6530: FF          FCB    $FF
6531: FF          FCB    $FF
6532: FF          FCB    $FF
6533: FF          FCB    $FF
6534: FF          FCB    $FF
6535: FF          FCB    $FF
6536: FF          FCB    $FF
6537: FF          FCB    $FF
6538: FF          FCB    $FF
6539: FF          FCB    $FF
653A: FF          FCB    $FF
653B: FF          FCB    $FF
653C: FF          FCB    $FF
653D: FF          FCB    $FF
653E: FF          FCB    $FF
653F: FF          FCB    $FF
6540: FF          FCB    $FF
6541: FF          FCB    $FF
6542: FF          FCB    $FF
6543: FF          FCB    $FF
6544: FF          FCB    $FF
6545: FF          FCB    $FF
6546: FF          FCB    $FF
6547: FF          FCB    $FF
6548: FF          FCB    $FF
6549: FF          FCB    $FF
654A: FF          FCB    $FF
654B: FF          FCB    $FF
654C: FF          FCB    $FF
654D: FF          FCB    $FF
654E: FF          FCB    $FF
654F: FF          FCB    $FF
6550: FF          FCB    $FF
6551: FF          FCB    $FF
6552: FF          FCB    $FF
6553: FF          FCB    $FF
6554: FF          FCB    $FF
6555: FF          FCB    $FF
6556: FF          FCB    $FF
6557: FF          FCB    $FF
6558: FF          FCB    $FF
6559: FF          FCB    $FF
655A: FF          FCB    $FF
655B: FF          FCB    $FF
655C: FF          FCB    $FF
655D: FF          FCB    $FF
655E: FF          FCB    $FF
655F: FF          FCB    $FF
6560: FF          FCB    $FF
6561: FF          FCB    $FF
6562: FF          FCB    $FF
6563: FF          FCB    $FF
6564: FF          FCB    $FF
6565: FF          FCB    $FF
6566: FF          FCB    $FF
6567: FF          FCB    $FF
6568: FF          FCB    $FF
6569: FF          FCB    $FF
656A: FF          FCB    $FF
656B: FF          FCB    $FF
656C: FF          FCB    $FF
656D: FF          FCB    $FF
656E: FF          FCB    $FF
656F: FF          FCB    $FF
6570: FF          FCB    $FF
6571: FF          FCB    $FF
6572: FF          FCB    $FF
6573: FF          FCB    $FF
6574: FF          FCB    $FF
6575: FF          FCB    $FF
6576: FF          FCB    $FF
6577: FF          FCB    $FF
6578: FF          FCB    $FF
6579: FF          FCB    $FF
657A: FF          FCB    $FF
657B: FF          FCB    $FF
657C: FF          FCB    $FF
657D: FF          FCB    $FF
657E: FF          FCB    $FF
657F: FF          FCB    $FF
6580: FF          FCB    $FF
6581: FF          FCB    $FF
6582: FF          FCB    $FF
6583: FF          FCB    $FF
6584: FF          FCB    $FF
6585: FF          FCB    $FF
6586: FF          FCB    $FF
6587: FF          FCB    $FF
6588: FF          FCB    $FF
6589: FF          FCB    $FF
658A: FF          FCB    $FF
658B: FF          FCB    $FF
658C: FF          FCB    $FF
658D: FF          FCB    $FF
658E: FF          FCB    $FF
658F: FF          FCB    $FF
6590: FF          FCB    $FF
6591: FF          FCB    $FF
6592: FF          FCB    $FF
6593: FF          FCB    $FF
6594: FF          FCB    $FF
6595: FF          FCB    $FF
6596: FF          FCB    $FF
6597: FF          FCB    $FF
6598: FF          FCB    $FF
6599: FF          FCB    $FF
659A: FF          FCB    $FF
659B: FF          FCB    $FF
659C: FF          FCB    $FF
659D: FF          FCB    $FF
659E: FF          FCB    $FF
659F: FF          FCB    $FF
65A0: FF          FCB    $FF
65A1: FF          FCB    $FF
65A2: FF          FCB    $FF
65A3: FF          FCB    $FF
65A4: FF          FCB    $FF
65A5: FF          FCB    $FF
65A6: FF          FCB    $FF
65A7: FF          FCB    $FF
65A8: FF          FCB    $FF
65A9: FF          FCB    $FF
65AA: FF          FCB    $FF
65AB: FF          FCB    $FF
65AC: FF          FCB    $FF
65AD: FF          FCB    $FF
65AE: FF          FCB    $FF
65AF: FF          FCB    $FF
65B0: FF          FCB    $FF
65B1: FF          FCB    $FF
65B2: FF          FCB    $FF
65B3: FF          FCB    $FF
65B4: FF          FCB    $FF
65B5: 01          FCB    $01
65B6: 02          FCB    $02
65B7: 03          FCB    $03
65B8: 04          FCB    $04
65B9: 05          FCB    $05
65BA: 96          RORA
65BB: 97          RORB
65BC: 06          FCB    $06
65BD: 08 0C 10    LEAX   [#$10,?]
65C0: 15 96       ADDB   #$96
65C2: 97          RORB
65C3: 07          FCB    $07
65C4: 09 0D 11 16 LEAY   [#$1116,?]
65C8: 96          RORA
65C9: 97          RORB
65CA: 06          FCB    $06
65CB: 08 0E       LEAX   [,?]
65CD: 12 17 96 97 LDA    $9697
65D1: 07          FCB    $07
65D2: 09 0D 13 16 LEAY   [#$1316,?]
65D6: 96          RORA
65D7: 97          RORB
65D8: 06          FCB    $06
65D9: 08 0E       LEAX   [,?]
65DB: 12 17 96 97 LDA    $9697
65DF: 0A 0B       LEAU   [,--?]
65E1: 0F 14       PULLU  B,X
65E3: 18 96       ADCA   #$96
65E5: 97          RORB
65E6: 19 1E       ADCB   #$1E
65E8: 23 28       SBCB   [,X+]
65EA: 2D 30       EORB   #$30
65EC: 97          RORB
65ED: 1A 1F 24 29 ADCA   [$2429]
65F1: A2 96       ROL    ?,?
65F3: 97          RORB
65F4: 1B 20       ADCB   ,X+
65F6: 25 2A       ANDB   #$2A
65F8: A2 96       ROL    ?,?
65FA: 97          RORB
65FB: 1C 21       SUBA   #$21
65FD: 26 2B       ANDA   [,--X]
65FF: 2E 31       EORA   ,Y++
6601: 97          RORB
6602: 1D 22       SUBB   #$22
6604: 27 2C 2F    ANDB   [#$2F,X]
6607: 32 97       ORA    D,?
6609: 33 36       ORB    ,Y
660B: 39 3E       SETLN  [,Y]
660D: 95 96       LSR    ?,?
660F: 97          RORB
6610: 34 37       CMPA   #$37
6612: 3A 3F 95 96 STA    [$9596]
6616: 97          RORB
6617: 34 37       CMPA   #$37
6619: 3B 3F 95 96 STB    [$9596]
661D: 97          RORB
661E: 35 38       CMPB   #$38
6620: 3C 40       ANDCC  #$40
6622: 95 96       LSR    ?,?
6624: 97          RORB
6625: 35 38       CMPB   #$38
6627: 3D 9B       ORCC   #$9B
6629: 95 96       LSR    ?,?
662B: 97          RORB
662C: 35 38       CMPB   #$38
662E: 3D 9B       ORCC   #$9B
6630: 95 96       LSR    ?,?
6632: 97          RORB
6633: 41 42       LDD    ,-?
6635: 43 44 95    LDX    #$-6B,?
6638: 96          RORA
6639: 97          RORB
663A: 45 46       LDY    ,?
663C: 47 48       LDU    [,?+]
663E: 95 96       LSR    ?,?
6640: 97          RORB
6641: 49 4C 4E    LDS    [#$4E,?]
6644: 51 95       CMPU   ?,?
6646: 96          RORA
6647: 97          RORB
6648: 4A 4D 4F    CMPD   #$4D4F
664B: 52 95 96    CMPS   #$9596
664E: 97          RORB
664F: 4B 4D 50 53 CMPD   [#$5053,?]
6653: 95 96       LSR    ?,?
6655: 97          RORB
6656: 4A 4D 4F    CMPD   #$4D4F
6659: 54 95 96    ADDD   #$9596
665C: 97          RORB
665D: 55 56       ADDD   ,U
665F: 57 58       SUBD   [,U+]
6661: 95 96       LSR    ?,?
6663: 97          RORB
6664: 45 46       LDY    ,?
6666: 47 48       LDU    [,?+]
6668: 95 96       LSR    ?,?
666A: 97          RORB
666B: 59 5D 5E 5F STX    [#$5E5F,U]
666F: 95 96       LSR    ?,?
6671: 97          RORB
6672: 5A 60       STY    ,S+
6674: 5E          FCB    $5E
6675: 5F          FCB    $5F
6676: 95 96       LSR    ?,?
6678: 97          RORB
6679: 5B 60       STU    ,S+
667B: 5E          FCB    $5E
667C: 5F          FCB    $5F
667D: 95 96       LSR    ?,?
667F: 97          RORB
6680: 5A 61       STY    ,S++
6682: 64 5F       BVC    $66E3
6684: 95 96       LSR    ?,?
6686: 97          RORB
6687: 5B 62       STU    ,-S
6689: 65 5F       BPL    $66EA
668B: 95 96       LSR    ?,?
668D: 97          RORB
668E: 5C 63       STS    ,--S
6690: 5E          FCB    $5E
6691: 5F          FCB    $5F
6692: 95 96       LSR    ?,?
6694: 97          RORB
6695: 66 67       BGE    $66FE
6697: 68 69 95    LBRA   $D02F
669A: 96          RORA
669B: 97          RORB
669C: 6A 6B 6C    LBCC   $D20B
669F: 6D 95 96    LBPL   $FC38
66A2: 97          RORB
66A3: 6E 6E 6F    LBGE   $D515
66A6: 9B 95       ASR    ?,?
66A8: 96          RORA
66A9: 97          RORB
66AA: 70 75       BRN    $6721
66AC: 7A 9B 95    LBCS   $0244
66AF: 96          RORA
66B0: 97          RORB
66B1: 71 76       BLS    $6729
66B3: 7B 9B 95    LBEQ   $024B
66B6: 96          RORA
66B7: 97          RORB
66B8: 72 77       BCS    $6731
66BA: 7C 9B 95    LBVS   $0252
66BD: 96          RORA
66BE: 97          RORB
66BF: 73 78       BEQ    $6739
66C1: 7D 9B 95    LBMI   $0259
66C4: 96          RORA
66C5: 97          RORB
66C6: 74 79       BVS    $6741
66C8: 7E 9B 95    LBLT   $0260
66CB: 96          RORA
66CC: 87          NEGB
66CD: 7F 7F 80    LBLE   $E650
66D0: 81          CLRB
66D1: 84          COMB
66D2: 86          NEGA
66D3: 88 82       NEG    ?,?
66D5: 82 82       CLR    ?,?
66D7: 83          COMA
66D8: 85 8E       COM    [?,?]
66DA: 8F          RTS
66DB: 89          INCA
66DC: 8A          INCB
66DD: 8B 8C 8D    INC    [<$8D]
66E0: 8E 8F       DEC    [D,?]
66E2: 90          TSTA
66E3: 91          TSTB
66E4: 92 93       TST    ?,?
66E6: 8D          DECB
66E7: 8E 8F       DEC    [D,?]
66E9: 94          LSRB
66EA: 91          TSTB
66EB: 92 93       TST    ?,?
66ED: 8D          DECB
66EE: 8E 8F       DEC    [D,?]
66F0: 00          FCB    $00
66F1: 00          FCB    $00
66F2: 00          FCB    $00
66F3: 00          FCB    $00
66F4: 00          FCB    $00
66F5: 00          FCB    $00
66F6: 00          FCB    $00
66F7: 00          FCB    $00
66F8: 00          FCB    $00
66F9: 00          FCB    $00
66FA: 00          FCB    $00
66FB: 00          FCB    $00
66FC: 00          FCB    $00
66FD: 00          FCB    $00
66FE: 00          FCB    $00
66FF: 00          FCB    $00
6700: 00          FCB    $00
6701: 00          FCB    $00
6702: 00          FCB    $00
6703: 00          FCB    $00
6704: 00          FCB    $00
6705: 00          FCB    $00
6706: 00          FCB    $00
6707: 00          FCB    $00
6708: 00          FCB    $00
6709: 00          FCB    $00
670A: 00          FCB    $00
670B: 00          FCB    $00
670C: 00          FCB    $00
670D: 00          FCB    $00
670E: 00          FCB    $00
670F: 00          FCB    $00
6710: 00          FCB    $00
6711: 00          FCB    $00
6712: 00          FCB    $00
6713: 00          FCB    $00
6714: 00          FCB    $00
6715: 00          FCB    $00
6716: 00          FCB    $00
6717: 00          FCB    $00
6718: 00          FCB    $00
6719: 00          FCB    $00
671A: 00          FCB    $00
671B: 00          FCB    $00
671C: 00          FCB    $00
671D: 00          FCB    $00
671E: 00          FCB    $00
671F: 00          FCB    $00
6720: 9C          ASLA
6721: 00          FCB    $00
6722: 00          FCB    $00
6723: 00          FCB    $00
6724: 00          FCB    $00
6725: 00          FCB    $00
6726: 00          FCB    $00
6727: 9D          ASLB
6728: 00          FCB    $00
6729: 00          FCB    $00
672A: 00          FCB    $00
672B: 00          FCB    $00
672C: 00          FCB    $00
672D: 00          FCB    $00
672E: 9E 00       ASL    ,?+
6730: 00          FCB    $00
6731: 00          FCB    $00
6732: 00          FCB    $00
6733: 00          FCB    $00
6734: 00          FCB    $00
6735: 9F          RTI
6736: 00          FCB    $00
6737: 00          FCB    $00
6738: 00          FCB    $00
6739: 00          FCB    $00
673A: 00          FCB    $00
673B: 00          FCB    $00
673C: 9C          ASLA
673D: 00          FCB    $00
673E: 00          FCB    $00
673F: 00          FCB    $00
6740: 00          FCB    $00
6741: 00          FCB    $00
6742: 00          FCB    $00
6743: 9D          ASLB
6744: 00          FCB    $00
6745: 00          FCB    $00
6746: 00          FCB    $00
6747: 00          FCB    $00
6748: 00          FCB    $00
6749: 00          FCB    $00
674A: 9E 00       ASL    ,?+
674C: 00          FCB    $00
674D: 00          FCB    $00
674E: 00          FCB    $00
674F: 00          FCB    $00
6750: 00          FCB    $00
6751: A1          ROLB
6752: 00          FCB    $00
6753: 00          FCB    $00
6754: 00          FCB    $00
6755: 00          FCB    $00
6756: 00          FCB    $00
6757: 00          FCB    $00
6758: A0          ROLA
6759: 00          FCB    $00
675A: 00          FCB    $00
675B: 00          FCB    $00
675C: 00          FCB    $00
675D: 00          FCB    $00
675E: 00          FCB    $00
675F: 9E 00       ASL    ,?+
6761: 00          FCB    $00
6762: 00          FCB    $00
6763: 00          FCB    $00
6764: 00          FCB    $00
6765: 00          FCB    $00
6766: 9F          RTI
6767: 00          FCB    $00
6768: 00          FCB    $00
6769: 00          FCB    $00
676A: 00          FCB    $00
676B: 00          FCB    $00
676C: 00          FCB    $00
676D: 00          FCB    $00
676E: 00          FCB    $00
676F: 00          FCB    $00
6770: 00          FCB    $00
6771: 00          FCB    $00
6772: 00          FCB    $00
6773: 00          FCB    $00
6774: 9C          ASLA
6775: 00          FCB    $00
6776: 00          FCB    $00
6777: 00          FCB    $00
6778: 00          FCB    $00
6779: 00          FCB    $00
677A: 00          FCB    $00
677B: 9D          ASLB
677C: 00          FCB    $00
677D: 00          FCB    $00
677E: 00          FCB    $00
677F: 00          FCB    $00
6780: 00          FCB    $00
6781: 00          FCB    $00
6782: 9E 00       ASL    ,?+
6784: 00          FCB    $00
6785: 00          FCB    $00
6786: 00          FCB    $00
6787: 00          FCB    $00
6788: 00          FCB    $00
6789: A1          ROLB
678A: 00          FCB    $00
678B: 00          FCB    $00
678C: 00          FCB    $00
678D: 00          FCB    $00
678E: 00          FCB    $00
678F: 00          FCB    $00
6790: A0          ROLA
6791: 00          FCB    $00
6792: 00          FCB    $00
6793: 00          FCB    $00
6794: 00          FCB    $00
6795: 00          FCB    $00
6796: 00          FCB    $00
6797: 9E 00       ASL    ,?+
6799: 00          FCB    $00
679A: 00          FCB    $00
679B: 00          FCB    $00
679C: 00          FCB    $00
679D: 00          FCB    $00
679E: 9F          RTI
679F: 00          FCB    $00
67A0: 00          FCB    $00
67A1: 00          FCB    $00
67A2: 00          FCB    $00
67A3: 00          FCB    $00
67A4: 00          FCB    $00
67A5: 00          FCB    $00
67A6: 00          FCB    $00
67A7: 00          FCB    $00
67A8: 00          FCB    $00
67A9: 00          FCB    $00
67AA: 00          FCB    $00
67AB: 00          FCB    $00
67AC: 00          FCB    $00
67AD: 00          FCB    $00
67AE: 00          FCB    $00
67AF: 00          FCB    $00
67B0: 00          FCB    $00
67B1: 00          FCB    $00
67B2: 00          FCB    $00
67B3: 9C          ASLA
67B4: 00          FCB    $00
67B5: 00          FCB    $00
67B6: 00          FCB    $00
67B7: 00          FCB    $00
67B8: 00          FCB    $00
67B9: 00          FCB    $00
67BA: 9D          ASLB
67BB: 00          FCB    $00
67BC: 00          FCB    $00
67BD: 00          FCB    $00
67BE: 00          FCB    $00
67BF: 00          FCB    $00
67C0: 00          FCB    $00
67C1: 9E 00       ASL    ,?+
67C3: 00          FCB    $00
67C4: 00          FCB    $00
67C5: 00          FCB    $00
67C6: 00          FCB    $00
67C7: 00          FCB    $00
67C8: 9F          RTI
67C9: 00          FCB    $00
67CA: 00          FCB    $00
67CB: 00          FCB    $00
67CC: 00          FCB    $00
67CD: 00          FCB    $00
67CE: 00          FCB    $00
67CF: 00          FCB    $00
67D0: 00          FCB    $00
67D1: 00          FCB    $00
67D2: 00          FCB    $00
67D3: 00          FCB    $00
67D4: 00          FCB    $00
67D5: 00          FCB    $00
67D6: 00          FCB    $00
67D7: 00          FCB    $00
67D8: 00          FCB    $00
67D9: 00          FCB    $00
67DA: 00          FCB    $00
67DB: 00          FCB    $00
67DC: 00          FCB    $00
67DD: 00          FCB    $00
67DE: 00          FCB    $00
67DF: 00          FCB    $00
67E0: 00          FCB    $00
67E1: 00          FCB    $00
67E2: 00          FCB    $00
67E3: 00          FCB    $00
67E4: 00          FCB    $00
67E5: 00          FCB    $00
67E6: 00          FCB    $00
67E7: 00          FCB    $00
67E8: 00          FCB    $00
67E9: 00          FCB    $00
67EA: 00          FCB    $00
67EB: 00          FCB    $00
67EC: 00          FCB    $00
67ED: 00          FCB    $00
67EE: 00          FCB    $00
67EF: 00          FCB    $00
67F0: 00          FCB    $00
67F1: 00          FCB    $00
67F2: 00          FCB    $00
67F3: 00          FCB    $00
67F4: 00          FCB    $00
67F5: 00          FCB    $00
67F6: 00          FCB    $00
67F7: 00          FCB    $00
67F8: 00          FCB    $00
67F9: 00          FCB    $00
67FA: 00          FCB    $00
67FB: 00          FCB    $00
67FC: 00          FCB    $00
67FD: 00          FCB    $00
67FE: 00          FCB    $00
67FF: 00          FCB    $00
6800: 00          FCB    $00
6801: 00          FCB    $00
6802: 00          FCB    $00
6803: 00          FCB    $00
6804: 00          FCB    $00
6805: 00          FCB    $00
6806: 00          FCB    $00
6807: 00          FCB    $00
6808: 00          FCB    $00
6809: 00          FCB    $00
680A: 00          FCB    $00
680B: 00          FCB    $00
680C: 00          FCB    $00
680D: 00          FCB    $00
680E: 00          FCB    $00
680F: 00          FCB    $00
6810: 00          FCB    $00
6811: 00          FCB    $00
6812: 00          FCB    $00
6813: 00          FCB    $00
6814: 00          FCB    $00
6815: 00          FCB    $00
6816: 00          FCB    $00
6817: 00          FCB    $00
6818: 00          FCB    $00
6819: 00          FCB    $00
681A: 00          FCB    $00
681B: 00          FCB    $00
681C: 00          FCB    $00
681D: 00          FCB    $00
681E: 00          FCB    $00
681F: 00          FCB    $00
6820: 00          FCB    $00
6821: 00          FCB    $00
6822: 00          FCB    $00
6823: 00          FCB    $00
6824: 00          FCB    $00
6825: 00          FCB    $00
6826: 00          FCB    $00
6827: 00          FCB    $00
6828: 00          FCB    $00
6829: 00          FCB    $00
682A: 00          FCB    $00
682B: 00          FCB    $00
682C: 00          FCB    $00
682D: 00          FCB    $00
682E: 00          FCB    $00
682F: 00          FCB    $00
6830: 00          FCB    $00
6831: 00          FCB    $00
6832: 00          FCB    $00
6833: 00          FCB    $00
6834: 00          FCB    $00
6835: 00          FCB    $00
6836: 00          FCB    $00
6837: 00          FCB    $00
6838: 00          FCB    $00
6839: 00          FCB    $00
683A: 00          FCB    $00
683B: 00          FCB    $00
683C: 00          FCB    $00
683D: 00          FCB    $00
683E: 00          FCB    $00
683F: 00          FCB    $00
6840: 00          FCB    $00
6841: 00          FCB    $00
6842: 00          FCB    $00
6843: 00          FCB    $00
6844: 00          FCB    $00
6845: 00          FCB    $00
6846: 00          FCB    $00
6847: 00          FCB    $00
6848: 00          FCB    $00
6849: 00          FCB    $00
684A: 00          FCB    $00
684B: 00          FCB    $00
684C: 00          FCB    $00
684D: 00          FCB    $00
684E: 00          FCB    $00
684F: 00          FCB    $00
6850: 00          FCB    $00
6851: 00          FCB    $00
6852: 00          FCB    $00
6853: 00          FCB    $00
6854: 00          FCB    $00
6855: 00          FCB    $00
6856: 00          FCB    $00
6857: 00          FCB    $00
6858: 00          FCB    $00
6859: 00          FCB    $00
685A: 00          FCB    $00
685B: 00          FCB    $00
685C: 00          FCB    $00
685D: 00          FCB    $00
685E: 00          FCB    $00
685F: 00          FCB    $00
6860: 00          FCB    $00
6861: 00          FCB    $00
6862: 00          FCB    $00
6863: 00          FCB    $00
6864: 00          FCB    $00
6865: 00          FCB    $00
6866: 00          FCB    $00
6867: 00          FCB    $00
6868: 00          FCB    $00
6869: 00          FCB    $00
686A: 00          FCB    $00
686B: 00          FCB    $00
686C: 00          FCB    $00
686D: 00          FCB    $00
686E: 00          FCB    $00
686F: 00          FCB    $00
6870: 00          FCB    $00
6871: 00          FCB    $00
6872: 00          FCB    $00
6873: 00          FCB    $00
6874: 00          FCB    $00
6875: 00          FCB    $00
6876: 00          FCB    $00
6877: 00          FCB    $00
6878: 00          FCB    $00
6879: 00          FCB    $00
687A: 00          FCB    $00
687B: 00          FCB    $00
687C: 00          FCB    $00
687D: 00          FCB    $00
687E: 00          FCB    $00
687F: 00          FCB    $00
6880: 00          FCB    $00
6881: 00          FCB    $00
6882: 00          FCB    $00
6883: 00          FCB    $00
6884: 00          FCB    $00
6885: 00          FCB    $00
6886: 00          FCB    $00
6887: 00          FCB    $00
6888: 00          FCB    $00
6889: 00          FCB    $00
688A: 00          FCB    $00
688B: 00          FCB    $00
688C: 00          FCB    $00
688D: 00          FCB    $00
688E: 00          FCB    $00
688F: 00          FCB    $00
6890: 00          FCB    $00
6891: 00          FCB    $00
6892: 00          FCB    $00
6893: 00          FCB    $00
6894: 01          FCB    $01
6895: 01          FCB    $01
6896: 01          FCB    $01
6897: 01          FCB    $01
6898: 01          FCB    $01
6899: 00          FCB    $00
689A: 00          FCB    $00
689B: 01          FCB    $01
689C: 01          FCB    $01
689D: 01          FCB    $01
689E: 01          FCB    $01
689F: 09 00       LEAY   ,?+
68A1: 00          FCB    $00
68A2: 01          FCB    $01
68A3: 01          FCB    $01
68A4: 01          FCB    $01
68A5: 01          FCB    $01
68A6: 09 00       LEAY   ,?+
68A8: 00          FCB    $00
68A9: 01          FCB    $01
68AA: 01          FCB    $01
68AB: 01          FCB    $01
68AC: 01          FCB    $01
68AD: 09 00       LEAY   ,?+
68AF: 00          FCB    $00
68B0: 01          FCB    $01
68B1: 01          FCB    $01
68B2: 01          FCB    $01
68B3: 01          FCB    $01
68B4: 09 00       LEAY   ,?+
68B6: 00          FCB    $00
68B7: 01          FCB    $01
68B8: 01          FCB    $01
68B9: 01          FCB    $01
68BA: 01          FCB    $01
68BB: 09 00       LEAY   ,?+
68BD: 00          FCB    $00
68BE: 01          FCB    $01
68BF: 01          FCB    $01
68C0: 01          FCB    $01
68C1: 01          FCB    $01
68C2: 09 00       LEAY   ,?+
68C4: 00          FCB    $00
68C5: 01          FCB    $01
68C6: 01          FCB    $01
68C7: 01          FCB    $01
68C8: 01          FCB    $01
68C9: 01          FCB    $01
68CA: 2B 00       BITB   ,?+
68CC: 01          FCB    $01
68CD: 01          FCB    $01
68CE: 01          FCB    $01
68CF: 01          FCB    $01
68D0: 01          FCB    $01
68D1: 00          FCB    $00
68D2: 00          FCB    $00
68D3: 01          FCB    $01
68D4: 01          FCB    $01
68D5: 01          FCB    $01
68D6: 01          FCB    $01
68D7: 01          FCB    $01
68D8: 00          FCB    $00
68D9: 00          FCB    $00
68DA: 01          FCB    $01
68DB: 01          FCB    $01
68DC: 01          FCB    $01
68DD: 01          FCB    $01
68DE: 01          FCB    $01
68DF: 09 00       LEAY   ,?+
68E1: 01          FCB    $01
68E2: 01          FCB    $01
68E3: 01          FCB    $01
68E4: 01          FCB    $01
68E5: 01          FCB    $01
68E6: 0A 00       LEAU   ,?+
68E8: 01          FCB    $01
68E9: 01          FCB    $01
68EA: 01          FCB    $01
68EB: 01          FCB    $01
68EC: 28 00       BITA   #$00
68EE: 00          FCB    $00
68EF: 01          FCB    $01
68F0: 01          FCB    $01
68F1: 01          FCB    $01
68F2: 01          FCB    $01
68F3: 00          FCB    $00
68F4: 00          FCB    $00
68F5: 00          FCB    $00
68F6: 01          FCB    $01
68F7: 01          FCB    $01
68F8: 01          FCB    $01
68F9: 01          FCB    $01
68FA: 00          FCB    $00
68FB: 00          FCB    $00
68FC: 00          FCB    $00
68FD: 01          FCB    $01
68FE: 01          FCB    $01
68FF: 01          FCB    $01
6900: 0C 00       PUSHS  
6902: 00          FCB    $00
6903: 00          FCB    $00
6904: 01          FCB    $01
6905: 01          FCB    $01
6906: 09 00       LEAY   ,?+
6908: 00          FCB    $00
6909: 00          FCB    $00
690A: 00          FCB    $00
690B: 01          FCB    $01
690C: 01          FCB    $01
690D: 09 00       LEAY   ,?+
690F: 00          FCB    $00
6910: 00          FCB    $00
6911: 00          FCB    $00
6912: 01          FCB    $01
6913: 01          FCB    $01
6914: 01          FCB    $01
6915: 0A 00       LEAU   ,?+
6917: 00          FCB    $00
6918: 00          FCB    $00
6919: 01          FCB    $01
691A: 01          FCB    $01
691B: 01          FCB    $01
691C: 09 00       LEAY   ,?+
691E: 00          FCB    $00
691F: 00          FCB    $00
6920: 01          FCB    $01
6921: 01          FCB    $01
6922: 01          FCB    $01
6923: 2A 00       BITA   ,?+
6925: 00          FCB    $00
6926: 00          FCB    $00
6927: 01          FCB    $01
6928: 01          FCB    $01
6929: 01          FCB    $01
692A: 03          FCB    $03
692B: 00          FCB    $00
692C: 00          FCB    $00
692D: 00          FCB    $00
692E: 01          FCB    $01
692F: 01          FCB    $01
6930: 01          FCB    $01
6931: 03          FCB    $03
6932: 00          FCB    $00
6933: 00          FCB    $00
6934: 00          FCB    $00
6935: 01          FCB    $01
6936: 01          FCB    $01
6937: 01          FCB    $01
6938: 03          FCB    $03
6939: 00          FCB    $00
693A: 00          FCB    $00
693B: 00          FCB    $00
693C: 01          FCB    $01
693D: 01          FCB    $01
693E: 01          FCB    $01
693F: 09 00       LEAY   ,?+
6941: 00          FCB    $00
6942: 00          FCB    $00
6943: 01          FCB    $01
6944: 01          FCB    $01
6945: 01          FCB    $01
6946: 09 00       LEAY   ,?+
6948: 00          FCB    $00
6949: 00          FCB    $00
694A: 01          FCB    $01
694B: 01          FCB    $01
694C: 01          FCB    $01
694D: 01          FCB    $01
694E: 00          FCB    $00
694F: 00          FCB    $00
6950: 00          FCB    $00
6951: 01          FCB    $01
6952: 01          FCB    $01
6953: 01          FCB    $01
6954: 01          FCB    $01
6955: 00          FCB    $00
6956: 00          FCB    $00
6957: 00          FCB    $00
6958: 01          FCB    $01
6959: 01          FCB    $01
695A: 01          FCB    $01
695B: 01          FCB    $01
695C: 00          FCB    $00
695D: 00          FCB    $00
695E: 00          FCB    $00
695F: 01          FCB    $01
6960: 01          FCB    $01
6961: 01          FCB    $01
6962: 01          FCB    $01
6963: 00          FCB    $00
6964: 00          FCB    $00
6965: 00          FCB    $00
6966: 01          FCB    $01
6967: 01          FCB    $01
6968: 01          FCB    $01
6969: 01          FCB    $01
696A: 00          FCB    $00
696B: 00          FCB    $00
696C: 00          FCB    $00
696D: 01          FCB    $01
696E: 01          FCB    $01
696F: 01          FCB    $01
6970: 01          FCB    $01
6971: 00          FCB    $00
6972: 00          FCB    $00
6973: 00          FCB    $00
6974: 01          FCB    $01
6975: 01          FCB    $01
6976: 01          FCB    $01
6977: 23 00       SBCB   ,?+
6979: 00          FCB    $00
697A: 00          FCB    $00
697B: 01          FCB    $01
697C: 01          FCB    $01
697D: 01          FCB    $01
697E: 00          FCB    $00
697F: 00          FCB    $00
6980: 00          FCB    $00
6981: 00          FCB    $00
6982: 01          FCB    $01
6983: 01          FCB    $01
6984: 01          FCB    $01
6985: 00          FCB    $00
6986: 00          FCB    $00
6987: 00          FCB    $00
6988: 00          FCB    $00
6989: 01          FCB    $01
698A: 01          FCB    $01
698B: 01          FCB    $01
698C: 00          FCB    $00
698D: 00          FCB    $00
698E: 00          FCB    $00
698F: 00          FCB    $00
6990: 01          FCB    $01
6991: 01          FCB    $01
6992: 01          FCB    $01
6993: 00          FCB    $00
6994: 00          FCB    $00
6995: 00          FCB    $00
6996: 00          FCB    $00
6997: 01          FCB    $01
6998: 01          FCB    $01
6999: 01          FCB    $01
699A: 37 38       CMPB   [,Y+]
699C: 00          FCB    $00
699D: 00          FCB    $00
699E: 01          FCB    $01
699F: 01          FCB    $01
69A0: 01          FCB    $01
69A1: 1F 09       SUBB   [,?++]
69A3: 00          FCB    $00
69A4: 00          FCB    $00
69A5: 01          FCB    $01
69A6: 01          FCB    $01
69A7: 01          FCB    $01
69A8: 1F 09       SUBB   [,?++]
69AA: 00          FCB    $00
69AB: 00          FCB    $00
69AC: 01          FCB    $01
69AD: 01          FCB    $01
69AE: 01          FCB    $01
69AF: 1F 09       SUBB   [,?++]
69B1: 00          FCB    $00
69B2: 00          FCB    $00
69B3: 01          FCB    $01
69B4: 01          FCB    $01
69B5: 01          FCB    $01
69B6: 1F 01       SUBB   ,?++
69B8: 00          FCB    $00
69B9: 00          FCB    $00
69BA: 01          FCB    $01
69BB: 01          FCB    $01
69BC: 01          FCB    $01
69BD: 1F 01       SUBB   ,?++
69BF: 01          FCB    $01
69C0: 01          FCB    $01
69C1: 01          FCB    $01
69C2: 01          FCB    $01
69C3: 01          FCB    $01
69C4: 01          FCB    $01
69C5: 01          FCB    $01
69C6: 01          FCB    $01
69C7: 01          FCB    $01
69C8: 01          FCB    $01
69C9: 01          FCB    $01
69CA: 01          FCB    $01
69CB: 01          FCB    $01
69CC: 01          FCB    $01
69CD: 01          FCB    $01
69CE: 01          FCB    $01
69CF: 00          FCB    $00
69D0: 00          FCB    $00
69D1: 00          FCB    $00
69D2: 00          FCB    $00
69D3: 00          FCB    $00
69D4: 10 10       LDA    #$10
69D6: 10 10       LDA    #$10
69D8: 10 10       LDA    #$10
69DA: 10 10       LDA    #$10
69DC: 10 10       LDA    #$10
69DE: 10 10       LDA    #$10
69E0: 10 10       LDA    #$10
69E2: 10 10       LDA    #$10
69E4: 0D 50       PUSHU  S,X
69E6: 50 50 50    CMPU   #$5050
69E9: 0B 0C 00    LEAS   [#$00,?]
69EC: 01          FCB    $01
69ED: 0B 0C 00    LEAS   [#$00,?]
69F0: 01          FCB    $01
69F1: 0B 0C 00    LEAS   [#$00,?]
69F4: 01          FCB    $01
69F5: 0B 0C 00    LEAS   [#$00,?]
69F8: 01          FCB    $01
69F9: 0D 50       PUSHU  S,X
69FB: 50 50 50    CMPU   #$5050
69FE: 0B 0C 00    LEAS   [#$00,?]
6A01: 01          FCB    $01
6A02: 0B 0C 10    LEAS   [#$10,?]
6A05: 11 0B       LDB    #$0B
6A07: 0C 20       PUSHS  Y
6A09: 21 0B       SBCB   #$0B
6A0B: 0C 30       PUSHS  Y,X
6A0D: 31 0D       ORB    #$0D
6A0F: 55 55 55 55 ADDD   #$5555,U
6A13: 0B 0B       LEAS   [,--?]
6A15: 1B 1C 0B    ADCB   [#$0B,?]
6A18: 0B 2B       LEAS   [,--X]
6A1A: 2C 0B       EORA   #$0B
6A1C: 0B 3B       LEAS   [,--Y]
6A1E: 3C 0B       ANDCC  #$0B
6A20: 0D 4B       PUSHU  S,DP,A,CC
6A22: 4C 0D 55    CMPX   #$0D55
6A25: 55 55 55 0B ADDD   #$550B,U
6A29: 0B 0E       LEAS   [,?]
6A2B: 4C 0B 0B    CMPX   #$0B0B
6A2E: 0E 4C       PULLS  B,DP,U
6A30: 0B 0B       LEAS   [,--?]
6A32: 0E 0F       PULLS  CC,D,DP
6A34: 0B 0B       LEAS   [,--?]
6A36: 1E 1F 0D 55 SUBA   [$0D55]
6A3A: 55 55 54 5D ADDD   #$545D,U
6A3E: 1D 2E       SUBB   #$2E
6A40: 4C 0B 2D    CMPX   #$0B2D
6A43: 3E 3F       EXG    PC,Y
6A45: 0B 3D 4E 4F LEAS   [#$4E4F,Y]
6A49: 2F 4D 5E 5F EORB   [#$5E5F,?]
6A4D: 0D 00       PUSHU  
6A4F: 00          FCB    $00
6A50: 00          FCB    $00
6A51: 00          FCB    $00
6A52: E6          FCB    $E6
6A53: E7          FCB    $E7
6A54: E6          FCB    $E6
6A55: E7          FCB    $E7
6A56: F6          FCB    $F6
6A57: F7          FCB    $F7
6A58: F6          FCB    $F6
6A59: F7          FCB    $F7
6A5A: E6          FCB    $E6
6A5B: E7          FCB    $E7
6A5C: E6          FCB    $E6
6A5D: E7          FCB    $E7
6A5E: F6          FCB    $F6
6A5F: F7          FCB    $F7
6A60: F6          FCB    $F6
6A61: F7          FCB    $F7
6A62: 0D 00       PUSHU  
6A64: 00          FCB    $00
6A65: 00          FCB    $00
6A66: 00          FCB    $00
6A67: E6          FCB    $E6
6A68: E7          FCB    $E7
6A69: 09 01       LEAY   ,?++
6A6B: F6          FCB    $F6
6A6C: F7          FCB    $F7
6A6D: 09 01       LEAY   ,?++
6A6F: E6          FCB    $E6
6A70: E7          FCB    $E7
6A71: 09 01       LEAY   ,?++
6A73: F6          FCB    $F6
6A74: F7          FCB    $F7
6A75: 09 01       LEAY   ,?++
6A77: 0D 00       PUSHU  
6A79: 00          FCB    $00
6A7A: 00          FCB    $00
6A7B: 00          FCB    $00
6A7C: E6          FCB    $E6
6A7D: E7          FCB    $E7
6A7E: E6          FCB    $E6
6A7F: E7          FCB    $E7
6A80: 12 13       LDA    ,--?
6A82: 12 13       LDA    ,--?
6A84: 22 23       SBCA   ,--X
6A86: 22 23       SBCA   ,--X
6A88: 32 31       ORA    ,Y++
6A8A: 32 31       ORA    ,Y++
6A8C: 0D 00       PUSHU  
6A8E: 00          FCB    $00
6A8F: 00          FCB    $00
6A90: 00          FCB    $00
6A91: E6          FCB    $E6
6A92: E7          FCB    $E7
6A93: 09 01       LEAY   ,?++
6A95: 14 15       ADDA   #$15
6A97: 16 11       ADDA   ,?++
6A99: 24 25       ANDA   #$25
6A9B: 26 21       ANDA   ,X++
6A9D: 34 35       CMPA   #$35
6A9F: 36 31       CMPA   ,Y++
6AA1: 0D 00       PUSHU  
6AA3: 00          FCB    $00
6AA4: 00          FCB    $00
6AA5: 00          FCB    $00
6AA6: E6          FCB    $E6
6AA7: E7          FCB    $E7
6AA8: 09 0A       LEAY   [,-?]
6AAA: F6          FCB    $F6
6AAB: F7          FCB    $F7
6AAC: 09 0A       LEAY   [,-?]
6AAE: E6          FCB    $E6
6AAF: E7          FCB    $E7
6AB0: 09 0A       LEAY   [,-?]
6AB2: F6          FCB    $F6
6AB3: F7          FCB    $F7
6AB4: 09 0A       LEAY   [,-?]
6AB6: 0D 00       PUSHU  
6AB8: 00          FCB    $00
6AB9: 00          FCB    $00
6ABA: 00          FCB    $00
6ABB: E6          FCB    $E6
6ABC: E7          FCB    $E7
6ABD: 09 0A       LEAY   [,-?]
6ABF: 17 18       ADDB   [,?+]
6AC1: 19 1A       ADCB   #$1A
6AC3: 27 28       ANDB   [,X+]
6AC5: 29 2A       BITB   #$2A
6AC7: 37 38       CMPB   [,Y+]
6AC9: 39 3A       SETLN  [,-Y]
6ACB: 0D 55       PUSHU  S,X,B,CC
6ACD: 55 55 55 40 ADDD   #$5540,U
6AD1: 41 42       LDD    ,-?
6AD3: 43 50       LDX    ,U+
6AD5: 51 52       CMPU   ,-U
6AD7: 53 60       CMPS   ,S+
6AD9: 61 62       BHI    $6B3D
6ADB: 63 70       BNE    $6B4D
6ADD: 71 72       BLS    $6B51
6ADF: 73 0D       BEQ    $6AEE
6AE1: 55 55 55 55 ADDD   #$5555,U
6AE5: 44 45 46    LDY    #$4546
6AE8: 47 54 55    LDU    #$55,U
6AEB: 56 57 64    SUBD   #$5764
6AEE: 65 66       BPL    $6B56
6AF0: 67 74       BGT    $6B66
6AF2: 75 76       BMI    $6B6A
6AF4: 77 0D       BLE    $6B03
6AF6: 55 55 55 55 ADDD   #$5555,U
6AFA: 40 41 42    LDD    #$4142
6AFD: 43 50       LDX    ,U+
6AFF: 51 52       CMPU   ,-U
6B01: 53 60       CMPS   ,S+
6B03: 61 62       BHI    $6B67
6B05: 63 78       BNE    $6B7F
6B07: 79 7A 58    LBLS   $E562
6B0A: 0D 56       PUSHU  S,X,D
6B0C: 56 55 54    SUBD   #$5554
6B0F: 44 45 46    LDY    #$4546
6B12: 4A 54 55    CMPD   #$5455
6B15: 56 5A 64    SUBD   #$5A64
6B18: 65 66       BPL    $6B80
6B1A: 6A 58 79    LBCC   $C396
6B1D: 7A 48 0D    LBCS   $B32D
6B20: 55 55 55 55 ADDD   #$5555,U
6B24: 80          CLRA
6B25: 81          CLRB
6B26: 82 83       CLR    ?,?
6B28: 80          CLRA
6B29: 91          TSTB
6B2A: 92 83       TST    ?,?
6B2C: A0          ROLA
6B2D: A1          ROLB
6B2E: A2 A3       ROL    ?,X
6B30: B0          ABX
6B31: B1          DAA
6B32: B2          SEX
6B33: B3          MUL
6B34: 0D 55       PUSHU  S,X,B,CC
6B36: 55 55 55 74 ADDD   #$5574,U
6B3A: 85 86       COM    ?,?
6B3C: 87          NEGB
6B3D: 94          LSRB
6B3E: 95 96       LSR    ?,?
6B40: 97          RORB
6B41: A4 A5       RORW   ?,X
6B43: A6 A7       ASLW   D,X
6B45: 74 B5       BVS    $6AFC
6B47: B6          BMOVE  Y,X,U
6B48: B7          MOVE   Y,X,U
6B49: 0D 55       PUSHU  S,X,B,CC
6B4B: 55 55 55 91 ADDD   #$5591,U
6B4F: 89          INCA
6B50: 8A          INCB
6B51: B8 98       LSRDI  #$98
6B53: 99          ASRA
6B54: 9A          ASRB
6B55: B8 B4       LSRDI  #$B4
6B57: A9 AA       JSR    [?,X]
6B59: A8 91       JMP    B,?
6B5B: B9 D0       LSRWA  A,U
6B5D: 90          TSTA
6B5E: 0D 55       PUSHU  S,X,B,CC
6B60: 55 55 55 74 ADDD   #$5574,U
6B64: C1 C2       ROLWA  ?,?
6B66: C3 94 D1    CLRW   <$D1
6B69: D2          FCB    $D2
6B6A: 97          RORB
6B6B: E0          FCB    $E0
6B6C: E1          FCB    $E1
6B6D: E2          FCB    $E2
6B6E: E3          FCB    $E3
6B6F: F0          FCB    $F0
6B70: B5          DIV    X,B
6B71: F2          FCB    $F2
6B72: F3          FCB    $F3
6B73: 0D 54       PUSHU  S,X,B
6B75: 54 54 54    ADDD   #$5454
6B78: B8 08       LSRDI  #$08
6B7A: 33 5B       ORB    [,--U]
6B7C: B8 91       LSRDI  #$91
6B7E: 03          FCB    $03
6B7F: 6B A8 A9    LBNE   $142B
6B82: C0 7B       ROLDI  #$7B
6B84: B8 B9       LSRDI  #$B9
6B86: D0          BSETW  D,X,U
6B87: 8B 0D 55 55 INC    [#$5555,?]
6B8B: 00          FCB    $00
6B8C: 00          FCB    $00
6B8D: 80          CLRA
6B8E: E4          FCB    $E4
6B8F: E5          FCB    $E5
6B90: 5C F1       STS    B,PC
6B92: F4          FCB    $F4
6B93: F5          FCB    $F5
6B94: BB EC ED    RORWA  [<$ED]
6B97: EE          FCB    $EE
6B98: EF          FCB    $EF
6B99: FC          FCB    $FC
6B9A: FD          FCB    $FD
6B9B: FE          FCB    $FE
6B9C: FF          FCB    $FF
6B9D: 0D 55       PUSHU  S,X,B,CC
6B9F: 55 00       ADDD   ,?+
6BA1: 00          FCB    $00
6BA2: C4          NEGD
6BA3: C5 C6       NEGW   ?,?
6BA5: C7 D4 D5    INCW   <$D5
6BA8: D6          FCB    $D6
6BA9: D7          FCB    $D7
6BAA: EE          FCB    $EE
6BAB: ED          FCB    $ED
6BAC: EE          FCB    $EE
6BAD: EF          FCB    $EF
6BAE: FC          FCB    $FC
6BAF: FD          FCB    $FD
6BB0: FE          FCB    $FE
6BB1: FF          FCB    $FF
6BB2: 0D 55       PUSHU  S,X,B,CC
6BB4: 55 00       ADDD   ,?+
6BB6: 00          FCB    $00
6BB7: 91          TSTB
6BB8: 02          FCB    $02
6BB9: 03          FCB    $03
6BBA: D3          FCB    $D3
6BBB: 84          COMB
6BBC: 06          FCB    $06
6BBD: 07          FCB    $07
6BBE: 88 EE       NEG    [?,S]
6BC0: ED          FCB    $ED
6BC1: EE          FCB    $EE
6BC2: EF          FCB    $EF
6BC3: FC          FCB    $FC
6BC4: FD          FCB    $FD
6BC5: FE          FCB    $FE
6BC6: FF          FCB    $FF
6BC7: 0D 54       PUSHU  S,X,B
6BC9: 54 00 00    ADDD   #$0000
6BCC: B8 02       LSRDI  #$02
6BCE: 03          FCB    $03
6BCF: 9B 93       ASR    ?,?
6BD1: 04          FCB    $04
6BD2: 05          FCB    $05
6BD3: AB EE ED    LBSR   $5AC3
6BD6: EE          FCB    $EE
6BD7: EF          FCB    $EF
6BD8: FC          FCB    $FC
6BD9: FD          FCB    $FD
6BDA: FE          FCB    $FE
6BDB: FF          FCB    $FF
6BDC: 0E AA       PULLS  A,DP,Y,PC
6BDE: AA AA       BSR    $6B8A
6BE0: AA 00       BSR    $6BE2
6BE2: 01          FCB    $01
6BE3: 02          FCB    $02
6BE4: 03          FCB    $03
6BE5: 00          FCB    $00
6BE6: 11 12       LDB    #$12
6BE8: 13 00       LDB    ,?+
6BEA: 21 22       SBCB   #$22
6BEC: 23 30       SBCB   ,Y+
6BEE: 31 32       ORB    #$32
6BF0: 33 0E       ORB    [,?]
6BF2: AA AA       BSR    $6B9E
6BF4: AA AA       BSR    $6BA0
6BF6: 04          FCB    $04
6BF7: 05          FCB    $05
6BF8: 06          FCB    $06
6BF9: 07          FCB    $07
6BFA: 14 15       ADDA   #$15
6BFC: 16 17 24 25 ADDA   $2425
6C00: 26 27 34 35 ANDA   $3435
6C04: B7          MOVE   Y,X,U
6C05: 07          FCB    $07
6C06: 0E AA       PULLS  A,DP,Y,PC
6C08: AA AA       BSR    $6BB4
6C0A: AA 08       BSR    $6C14
6C0C: 09 08       LEAY   [,?+]
6C0E: 0A 18       LEAU   [,?+]
6C10: 19 18       ADCB   #$18
6C12: 1A 28       ADCA   [,X+]
6C14: 29 28       BITB   #$28
6C16: 2A 08       BITA   [,?+]
6C18: 09 08       LEAY   [,?+]
6C1A: 3A 0E       STA    [,?]
6C1C: AA AA       BSR    $6BC8
6C1E: AA AA       BSR    $6BCA
6C20: 0B 39       LEAS   [,Y++]
6C22: 0C 0D       PUSHS  DP,B,CC
6C24: 1B 08       ADCB   [,?+]
6C26: 1C 1D       SUBA   #$1D
6C28: 2B 18       BITB   [,?+]
6C2A: 2C 2D       EORA   #$2D
6C2C: 3B 28       STB    [,X+]
6C2E: 3C 3D       ANDCC  #$3D
6C30: 0E AA       PULLS  A,DP,Y,PC
6C32: AA AA       BSR    $6BDE
6C34: AA C0       BSR    $6BF6
6C36: C1 C2       ROLWA  ?,?
6C38: C3 D0       CLRW   A,U
6C3A: D1          FCB    $D1
6C3B: 2D D3       EORB   #$D3
6C3D: D3          FCB    $D3
6C3E: E1          FCB    $E1
6C3F: E2          FCB    $E2
6C40: E3          FCB    $E3
6C41: F0          FCB    $F0
6C42: F1          FCB    $F1
6C43: F2          FCB    $F2
6C44: F3          FCB    $F3
6C45: 0E AA       PULLS  A,DP,Y,PC
6C47: AA AA       BSR    $6BF3
6C49: AA 40       BSR    $6C8B
6C4B: 41 42       LDD    ,-?
6C4D: 43 50       LDX    ,U+
6C4F: 51 52       CMPU   ,-U
6C51: 53 60       CMPS   ,S+
6C53: 61 62       BHI    $6CB7
6C55: 63 70       BNE    $6CC7
6C57: 71 72       BLS    $6CCB
6C59: 73 0E       BEQ    $6C69
6C5B: AA AA       BSR    $6C07
6C5D: AA AA       BSR    $6C09
6C5F: 44 45 46    LDY    #$4546
6C62: 47 54 55    LDU    #$55,U
6C65: 56 57 64    SUBD   #$5764
6C68: 65 66       BPL    $6CD0
6C6A: 67 74       BGT    $6CE0
6C6C: 75 74       BMI    $6CE2
6C6E: 76 0E       BLT    $6C7E
6C70: AA AA       BSR    $6C1C
6C72: AA AA       BSR    $6C1E
6C74: 48 49 4A    LDS    #$494A
6C77: 4B 58       CMPD   [,U+]
6C79: 59 5A       STX    [,-U]
6C7B: 5B 68       STU    [,S+]
6C7D: 69 6A 6B    LBHI   $D6EB
6C80: 74 75       BVS    $6CF7
6C82: 74 76       BVS    $6CFA
6C84: 0E AA       PULLS  A,DP,Y,PC
6C86: AA AA       BSR    $6C32
6C88: AA 4B       BSR    $6CD5
6C8A: 4C 4D 4E    CMPX   #$4D4E
6C8D: 5B 5C 5D    STU    [#$5D,U]
6C90: 5E          FCB    $5E
6C91: 6B 6C 6D    LBNE   $D901
6C94: 6E 74 75    LBGE   $E10C
6C97: 74 76       BVS    $6D0F
6C99: 0E AA       PULLS  A,DP,Y,PC
6C9B: AA AA       BSR    $6C47
6C9D: AA C4       BSR    $6C63
6C9F: C5 C6       NEGW   ?,?
6CA1: C7 D4 D5    INCW   <$D5
6CA4: D6          FCB    $D6
6CA5: D7          FCB    $D7
6CA6: E4          FCB    $E4
6CA7: E5          FCB    $E5
6CA8: E6          FCB    $E6
6CA9: E7          FCB    $E7
6CAA: 74 75       BVS    $6D21
6CAC: 74 76       BVS    $6D24
6CAE: 0E AA       PULLS  A,DP,Y,PC
6CB0: AA 55       BSR    $6D07
6CB2: 02          FCB    $02
6CB3: 80          CLRA
6CB4: 81          CLRB
6CB5: 82 83       CLR    ?,?
6CB7: 90          TSTA
6CB8: 91          TSTB
6CB9: 92 93       TST    ?,?
6CBB: A0          ROLA
6CBC: A1          ROLB
6CBD: A2 A3       ROL    ?,X
6CBF: B0          ABX
6CC0: B1          DAA
6CC1: B2          SEX
6CC2: 26 0E       ANDA   [,?]
6CC4: AA AA       BSR    $6C70
6CC6: 55 AA       ADDD   [?,X]
6CC8: 84          COMB
6CC9: 85 86       COM    ?,?
6CCB: 87          NEGB
6CCC: 94          LSRB
6CCD: 95 96       LSR    ?,?
6CCF: 97          RORB
6CD0: A4 A5       RORW   ?,X
6CD2: A6 A7       ASLW   D,X
6CD4: 27 B5       ANDB   ?,Y
6CD6: 3A 3B       STA    [,--Y]
6CD8: 0E AA       PULLS  A,DP,Y,PC
6CDA: A8 55 00 80 JMP    #$0080,U
6CDE: 81          CLRB
6CDF: 82 8B       CLR    [?,?]
6CE1: 98 99       ROR    [B,?]
6CE3: 9A          ASRB
6CE4: 9B A8       ASR    [A,X]
6CE6: A9 AA       JSR    [?,X]
6CE8: A3 B8       LSRW   [A,Y]
6CEA: B9 BA       LSRWA  [?,Y]
6CEC: BB 0E       RORWA  [,?]
6CEE: AA 00       BSR    $6CF0
6CF0: 55 00       ADDD   ,?+
6CF2: 84          COMB
6CF3: 8D          DECB
6CF4: 8E 8F       DEC    [D,?]
6CF6: 9C          ASLA
6CF7: 9D          ASLB
6CF8: 9E 78       ASL    [,PC+]
6CFA: A4 A5       RORW   ?,X
6CFC: A6 AB       ASLW   [?,X]
6CFE: 7C 7D 7E    LBVS   $EA7F
6D01: 7F 0E AA    LBLE   $7BAE
6D04: 00          FCB    $00
6D05: 55 02       ADDD   ,-?
6D07: 80          CLRA
6D08: 81          CLRB
6D09: 82 8C 78    CLR    [<$78]
6D0C: 79 7A 7B    LBLS   $E78A
6D0F: AC A9       DBJNZ  $6CBA
6D11: AA A3       BSR    $6CB6
6D13: B3          MUL
6D14: B4          LMUL
6D15: B2          SEX
6D16: B6          BMOVE  Y,X,U
6D17: 0F 02       PULLU  A
6D19: 02          FCB    $02
6D1A: 02          FCB    $02
6D1B: 02          FCB    $02
6D1C: 4D 4E       CMPX   [,?]
6D1E: CE          ABSD
6D1F: 16 5D 5E CE ADDA   [#$5ECE,U]
6D23: 26 6D 6E CE ANDA   [#$6ECE,S]
6D27: 36 6D 7E DE CMPA   [#$7EDE,S]
6D2B: 7D 0F AA    LBMI   $7CD8
6D2E: A8 A0       JMP    A,X
6D30: AA 17       BSR    $6D49
6D32: 81          CLRB
6D33: 82 83       CLR    ?,?
6D35: 27 91       ANDB   B,?
6D37: 92 93       TST    ?,?
6D39: 37 A1       CMPB   B,X
6D3B: A2 A3       ROL    ?,X
6D3D: B0          ABX
6D3E: B1          DAA
6D3F: B2          SEX
6D40: B3          MUL
6D41: 0D 00       PUSHU  
6D43: 00          FCB    $00
6D44: 00          FCB    $00
6D45: AA 6C       BSR    $6DB3
6D47: 6D 6E 6F    LBPL   $DBB9
6D4A: 7C 7D 7E    LBVS   $EACB
6D4D: 7F 8C 8D    LBLE   $F9DD
6D50: 8E 8F       DEC    [D,?]
6D52: 9C          ASLA
6D53: 9D          ASLB
6D54: 9E 9F       ASL    [D,?]
6D56: 0D 00       PUSHU  
6D58: 00          FCB    $00
6D59: 02          FCB    $02
6D5A: 82 AC AD    CLR    [<$AD]
6D5D: AE          NOP
6D5E: AF          FCB    $AF
6D5F: BC BD       ASRDI  #$BD
6D61: BE BF       ASLDI  #$BF
6D63: CC          ABSA
6D64: CD          ABSB
6D65: CE          ABSD
6D66: CF          BSET   A,X,U
6D67: DC          FCB    $DC
6D68: DD          FCB    $DD
6D69: DE          FCB    $DE
6D6A: DF          FCB    $DF
6D6B: 0F 02       PULLU  A
6D6D: 02          FCB    $02
6D6E: 80          CLRA
6D6F: 80          CLRA
6D70: 8C          DECA
6D71: 8D          DECB
6D72: CE          ABSD
6D73: 4F 9C 9D    CMPY   [<$9D]
6D76: CE          ABSD
6D77: 5F          FCB    $5F
6D78: AC AD       DBJNZ  $6D27
6D7A: CE          ABSD
6D7B: 6F BC BD    LBGT   $2A3B
6D7E: DE          FCB    $DE
6D7F: 7F 0F 00    LBLE   $7C82
6D82: 00          FCB    $00
6D83: 00          FCB    $00
6D84: 00          FCB    $00
6D85: 4C CD CE    CMPX   #$CDCE
6D88: CF          BSET   A,X,U
6D89: 5C DD       STS    [?,U]
6D8B: DE          FCB    $DE
6D8C: DF          FCB    $DF
6D8D: 6C ED EE    LBVC   $5B7E
6D90: EF          FCB    $EF
6D91: 7C FD FE    LBVS   $6B92
6D94: FF          FCB    $FF
6D95: 0F 80       PULLU  PC
6D97: 80          CLRA
6D98: 00          FCB    $00
6D99: 00          FCB    $00
6D9A: C8          DECD
6D9B: C9 CA       DECW   [?,?]
6D9D: CB D8       TSTW   [A,U]
6D9F: D9          FCB    $D9
6DA0: DA          FCB    $DA
6DA1: DB          FCB    $DB
6DA2: E8          FCB    $E8
6DA3: E9          FCB    $E9
6DA4: EA          FCB    $EA
6DA5: EB          FCB    $EB
6DA6: F8          FCB    $F8
6DA7: F9          FCB    $F9
6DA8: FA          FCB    $FA
6DA9: FB          FCB    $FB
6DAA: 0F 00       PULLU  
6DAC: 00          FCB    $00
6DAD: 00          FCB    $00
6DAE: 00          FCB    $00
6DAF: CC          ABSA
6DB0: CD          ABSB
6DB1: CE          ABSD
6DB2: CF          BSET   A,X,U
6DB3: DC          FCB    $DC
6DB4: DD          FCB    $DD
6DB5: DE          FCB    $DE
6DB6: DF          FCB    $DF
6DB7: EC          FCB    $EC
6DB8: ED          FCB    $ED
6DB9: EE          FCB    $EE
6DBA: EF          FCB    $EF
6DBB: FC          FCB    $FC
6DBC: FD          FCB    $FD
6DBD: FE          FCB    $FE
6DBE: FF          FCB    $FF
6DBF: 0F 00       PULLU  
6DC1: 00          FCB    $00
6DC2: 00          FCB    $00
6DC3: 00          FCB    $00
6DC4: 88 89       NEG    [B,?]
6DC6: 8A          INCB
6DC7: 8B 98       INC    [A,?]
6DC9: 99          ASRA
6DCA: 9A          ASRB
6DCB: 9B A8       ASR    [A,X]
6DCD: A9 AA       JSR    [?,X]
6DCF: AB B8 B9    LBSR   $268B
6DD2: BA BB       RORDI  #$BB
6DD4: 0F 00       PULLU  
6DD6: 00          FCB    $00
6DD7: 00          FCB    $00
6DD8: 00          FCB    $00
6DD9: 57 58       SUBD   [,U+]
6DDB: 59 5A       STX    [,-U]
6DDD: 67 68       BGT    $6E47
6DDF: 69 6A 77    LBHI   $D859
6DE2: 78 79 7A    LBRN   $E75F
6DE5: B8 B9       LSRDI  #$B9
6DE7: BA BB       RORDI  #$BB
6DE9: 0F 00       PULLU  
6DEB: 00          FCB    $00
6DEC: 00          FCB    $00
6DED: 00          FCB    $00
6DEE: 5B 89       STU    [B,?]
6DF0: 8A          INCB
6DF1: 8B 6B       INC    [,--S]
6DF3: 99          ASRA
6DF4: 9A          ASRB
6DF5: 9B 7B       ASR    [,--PC]
6DF7: A9 AA       JSR    [?,X]
6DF9: AB B8 B9    LBSR   $26B5
6DFC: BA BB       RORDI  #$BB
6DFE: 0F AA       PULLU  A,DP,Y,PC
6E00: AA AA       BSR    $6DAC
6E02: AA 00       BSR    $6E04
6E04: 01          FCB    $01
6E05: 02          FCB    $02
6E06: 03          FCB    $03
6E07: 10 11       LDA    #$11
6E09: 12 13       LDA    ,--?
6E0B: 20 21       SBCA   #$21
6E0D: 22 23       SBCA   ,--X
6E0F: 30 31       ORA    #$31
6E11: 32 33       ORA    ,--Y
6E13: 0F AA       PULLU  A,DP,Y,PC
6E15: AA AA       BSR    $6DC1
6E17: AA 04       BSR    $6E1D
6E19: 01          FCB    $01
6E1A: 02          FCB    $02
6E1B: 03          FCB    $03
6E1C: 10 14       LDA    #$14
6E1E: 15 16       ADDB   #$16
6E20: 24 25       ANDA   #$25
6E22: 26 27 34 35 ANDA   $3435
6E26: 36 37 0F AA CMPA   $0FAA
6E2A: AA AA       BSR    $6DD6
6E2C: AA 08       BSR    $6E36
6E2E: 09 0A       LEAY   [,-?]
6E30: 0B 18       LEAS   [,?+]
6E32: 19 1A       ADCB   #$1A
6E34: 1B 28       ADCB   [,X+]
6E36: 29 2A       BITB   #$2A
6E38: 2B 38       BITB   [,Y+]
6E3A: 39 3A       SETLN  [,-Y]
6E3C: 3B 0F AA AA STB    [$AAAA]
6E40: AA AA       BSR    $6DEC
6E42: 14 11       ADDA   #$11
6E44: 12 13       LDA    ,--?
6E46: 20 21       SBCA   #$21
6E48: 22 23       SBCA   ,--X
6E4A: 30 31       ORA    #$31
6E4C: 32 33       ORA    ,--Y
6E4E: C0 C1       ROLDI  #$C1
6E50: C2          CLRD
6E51: C3 0F AA AA CLRW   [$AAAA]
6E55: AA AA       BSR    $6E01
6E57: 14 11       ADDA   #$11
6E59: 12 13       LDA    ,--?
6E5B: 20 21       SBCA   #$21
6E5D: 22 23       SBCA   ,--X
6E5F: 30 31       ORA    #$31
6E61: 32 33       ORA    ,--Y
6E63: D0          BSETW  D,X,U
6E64: D1          FCB    $D1
6E65: D2          FCB    $D2
6E66: D3          FCB    $D3
6E67: 0F AA       PULLU  A,DP,Y,PC
6E69: AA AA       BSR    $6E15
6E6B: AA 48       BSR    $6EB5
6E6D: 49 4A       LDS    [,-?]
6E6F: 4B 1A       CMPD   [,-?]
6E71: 1B 18       ADCB   [,?+]
6E73: 19 2A       ADCB   #$2A
6E75: 2B 28       BITB   [,X+]
6E77: 29 38       BITB   #$38
6E79: 39 3A       SETLN  [,-Y]
6E7B: 3B 0F 2A 0A STB    [$2A0A]
6E7F: 00          FCB    $00
6E80: AA 40       BSR    $6EC2
6E82: 41 42       LDD    ,-?
6E84: 43 50       LDX    ,U+
6E86: 51 52       CMPU   ,-U
6E88: 53 60       CMPS   ,S+
6E8A: 61 62       BHI    $6EEE
6E8C: 63 70       BNE    $6EFE
6E8E: 71 72       BLS    $6F02
6E90: 73 0F       BEQ    $6EA1
6E92: 0A 0A       LEAU   [,-?]
6E94: 00          FCB    $00
6E95: AA 44       BSR    $6EDB
6E97: 45 46       LDY    ,?
6E99: 47 54 55    LDU    #$55,U
6E9C: 52 53 64    CMPS   #$5364
6E9F: 64 64       BVC    $6F05
6EA1: 64 0A       BVC    $6EAD
6EA3: 0B 0A       LEAS   [,-?]
6EA5: 09 0F 00 00 LEAY   [$0000]
6EA9: 00          FCB    $00
6EAA: AA 0C       BSR    $6EB8
6EAC: 0D 0E       PUSHU  DP,D
6EAE: 0F 1C       PULLU  B,DP,X
6EB0: 1D 1E       SUBB   #$1E
6EB2: 1F 2C 2D    SUBB   [#$2D,X]
6EB5: 2E 2F 0A 09 EORA   [$0A09]
6EB9: 0A 0B       LEAU   [,--?]
6EBB: 0F AA       PULLU  A,DP,Y,PC
6EBD: AA 00       BSR    $6EBF
6EBF: A0          ROLA
6EC0: 48 49 4A    LDS    #$494A
6EC3: 4B 05 D1 D2 CMPD   #$-2E2E,?
6EC7: 06          FCB    $06
6EC8: E0          FCB    $E0
6EC9: E1          FCB    $E1
6ECA: E2          FCB    $E2
6ECB: E3          FCB    $E3
6ECC: 0A 73       LEAU   ,--PC
6ECE: 74 65       BVS    $6F35
6ED0: 0F AA       PULLU  A,DP,Y,PC
6ED2: AA 00       BSR    $6ED4
6ED4: 00          FCB    $00
6ED5: 48 49 4A    LDS    #$494A
6ED8: 4B 05 D1 D2 CMPD   #$-2E2E,?
6EDC: 06          FCB    $06
6EDD: E0          FCB    $E0
6EDE: E1          FCB    $E1
6EDF: E2          FCB    $E2
6EE0: E3          FCB    $E3
6EE1: F0          FCB    $F0
6EE2: F1          FCB    $F1
6EE3: F2          FCB    $F2
6EE4: F3          FCB    $F3
6EE5: 0F AA       PULLU  A,DP,Y,PC
6EE7: AA 2A       BSR    $6F13
6EE9: 2A C4 C5    BITA   <$C5
6EEC: C6          INCD
6EED: C7 D4 D5    INCW   <$D5
6EF0: 09 0A       LEAY   [,-?]
6EF2: E4          FCB    $E4
6EF3: 18 19       ADCA   #$19
6EF5: 1A F4 F5    ADCA   <$F5
6EF8: F6          FCB    $F6
6EF9: F7          FCB    $F7
6EFA: 0F AA       PULLU  A,DP,Y,PC
6EFC: AA AA       BSR    $6EA8
6EFE: AA 3C       BSR    $6F3C
6F00: 3D 3E       ORCC   #$3E
6F02: 3F 0B       TFR    Y,A
6F04: 0A 0B       LEAU   [,--?]
6F06: 0A 1B       LEAU   [,--?]
6F08: 18 19       ADCA   #$19
6F0A: 1A 07 F5 F6 ADCA   $F5F6
6F0E: F7          FCB    $F7
6F0F: 0F A0       PULLU  Y,PC
6F11: A0          ROLA
6F12: 80          CLRA
6F13: 80          CLRA
6F14: 84          COMB
6F15: 85 86       COM    ?,?
6F17: 87          NEGB
6F18: 94          LSRB
6F19: 95 96       LSR    ?,?
6F1B: 97          RORB
6F1C: A4 A5       RORW   ?,X
6F1E: A6 A7       ASLW   D,X
6F20: B4          LMUL
6F21: B5          DIV    X,B
6F22: B6          BMOVE  Y,X,U
6F23: B7          MOVE   Y,X,U
6F24: 10 55       LDA    #$55
6F26: 55 55 55 00 ADDD   #$5500,U
6F2A: 01          FCB    $01
6F2B: 02          FCB    $02
6F2C: 03          FCB    $03
6F2D: 10 11       LDA    #$11
6F2F: 12 13       LDA    ,--?
6F31: 20 21       SBCA   #$21
6F33: 04          FCB    $04
6F34: 05          FCB    $05
6F35: 30 31       ORA    #$31
6F37: 14 15       ADDA   #$15
6F39: 10 55       LDA    #$55
6F3B: 55 55 55 20 ADDD   #$5520,U
6F3F: 21 22       SBCB   #$22
6F41: 23 30       SBCB   ,Y+
6F43: 31 32       ORB    #$32
6F45: 33 20       ORB    ,X+
6F47: 21 04       SBCB   #$04
6F49: 05          FCB    $05
6F4A: 30 31       ORA    #$31
6F4C: 14 15       ADDA   #$15
6F4E: 10 55       LDA    #$55
6F50: 55 55 55 20 ADDD   #$5520,U
6F54: 21 24       SBCB   #$24
6F56: 23 30       SBCB   ,Y+
6F58: 31 32       ORB    #$32
6F5A: 25 20       ANDB   #$20
6F5C: 21 06       SBCB   #$06
6F5E: 07          FCB    $07
6F5F: 30 31       ORA    #$31
6F61: 16 17 10 55 ADDA   $1055
6F65: 55 50       ADDD   ,U+
6F67: 00          FCB    $00
6F68: 20 21       SBCA   #$21
6F6A: 22 27 30 31 SBCA   $3031
6F6E: 36 37 CC CD CMPA   $CCCD
6F72: CE          ABSD
6F73: CF          BSET   A,X,U
6F74: DC          FCB    $DC
6F75: DD          FCB    $DD
6F76: DE          FCB    $DE
6F77: DF          FCB    $DF
6F78: 10 55       LDA    #$55
6F7A: 55 55 55 0C ADDD   #$550C,U
6F7E: 0D 0E       PUSHU  DP,D
6F80: 0F 1C       PULLU  B,DP,X
6F82: 1D 1E       SUBB   #$1E
6F84: 1F 2C 2D    SUBB   [#$2D,X]
6F87: 2E 2F 3C 3D EORA   [$3C3D]
6F8B: 3E 3F       EXG    PC,Y
6F8D: 10 55       LDA    #$55
6F8F: 55 55 55 2C ADDD   #$552C,U
6F93: 4C 4D 2F    CMPX   #$4D2F
6F96: 3C 5C       ANDCC  #$5C
6F98: 5D          FCB    $5D
6F99: 3F 2C       TFR    DP,X
6F9B: 6C 6D 2F    LBVC   $DCCD
6F9E: 3C 7C       ANDCC  #$7C
6FA0: 7D 3F 10    LBMI   $AEB3
6FA3: 55 55 55 55 ADDD   #$5555,U
6FA7: 4E 4F 87    CMPY   #$4F87
6FAA: 2F 5E       EORB   [,U]
6FAC: 5F          FCB    $5F
6FAD: 97          RORB
6FAE: 3F 6E       TFR    S,S
6FB0: 6F A7 2F    LBGT   $16E2
6FB3: 7E 7F B7    LBLT   $EF6D
6FB6: 3F 10       TFR    A,B
6FB8: 55 55 00 00 ADDD   #$0000,U
6FBC: 58 59       STD    [,U++]
6FBE: 5A 2F 68 69 STY    [$6869]
6FC2: 6A 6B EC    LBCC   $DBB1
6FC5: ED          FCB    $ED
6FC6: EE          FCB    $EE
6FC7: EF          FCB    $EF
6FC8: FC          FCB    $FC
6FC9: FD          FCB    $FD
6FCA: FE          FCB    $FE
6FCB: FF          FCB    $FF
6FCC: 10 55       LDA    #$55
6FCE: 55 55 55 40 ADDD   #$5540,U
6FD2: 41 41       LDD    ,?++
6FD4: 41 50       LDD    ,U+
6FD6: 51 51       CMPU   ,U++
6FD8: 52 60 61    CMPS   #$6061
6FDB: 62 05       BCC    $6FE2
6FDD: 70 71       BRN    $7050
6FDF: 72 73       BCS    $7054
6FE1: 10 55       LDA    #$55
6FE3: 55 55 55 0C ADDD   #$550C,U
6FE7: 41 41       LDD    ,?++
6FE9: 41 53       LDD    ,--U
6FEB: 51 51       CMPU   ,U++
6FED: 52 2C 63    CMPS   #$2C63
6FF0: 62 05       BCC    $6FF7
6FF2: 74 75       BVS    $7069
6FF4: 76 77       BLT    $706D
6FF6: 10 55       LDA    #$55
6FF8: 55 55 55 0C ADDD   #$550C,U
6FFC: 41 41       LDD    ,?++
6FFE: 41 53       LDD    ,--U
7000: 51 51       CMPU   ,U++
7002: 52 2C 29    CMPS   #$2C29
7005: 62 05       BCC    $700C
7007: 78 79 72    LBRN   $E97C
700A: 73 0E       BEQ    $701A
700C: 00          FCB    $00
700D: 00          FCB    $00
700E: 00          FCB    $00
700F: 00          FCB    $00
7010: 00          FCB    $00
7011: 0E 0F       PULLS  CC,D,DP
7013: 0F 36       PULLU  D,X,Y
7015: 1E 1F 1F 37 SUBA   [$1F37]
7019: 2E 2F 2F 38 EORA   [$2F38]
701D: 3E 3F       EXG    PC,Y
701F: 3F 0E       TFR    S,A
7021: 00          FCB    $00
7022: 00          FCB    $00
7023: 00          FCB    $00
7024: 00          FCB    $00
7025: 0F 0F       PULLU  CC,D,DP
7027: 0F 0F       PULLU  CC,D,DP
7029: 1F 1F 1F 1F SUBB   [$1F1F]
702D: 2F 2F 2F 2F EORB   [$2F2F]
7031: 3F 3F       TFR    PC,Y
7033: 3F 3F       TFR    PC,Y
7035: 0E 00       PULLS  
7037: 00          FCB    $00
7038: 00          FCB    $00
7039: 00          FCB    $00
703A: 38 10       SETLN  #$10
703C: E0          FCB    $E0
703D: E0          FCB    $E0
703E: 38 10       SETLN  #$10
7040: E0          FCB    $E0
7041: E0          FCB    $E0
7042: 38 20       SETLN  #$20
7044: E0          FCB    $E0
7045: E0          FCB    $E0
7046: 38 20       SETLN  #$20
7048: E0          FCB    $E0
7049: E0          FCB    $E0
704A: 0E 00       PULLS  
704C: 00          FCB    $00
704D: 00          FCB    $00
704E: 00          FCB    $00
704F: E0          FCB    $E0
7050: E0          FCB    $E0
7051: E0          FCB    $E0
7052: E0          FCB    $E0
7053: E0          FCB    $E0
7054: E0          FCB    $E0
7055: E0          FCB    $E0
7056: E0          FCB    $E0
7057: E0          FCB    $E0
7058: E0          FCB    $E0
7059: E0          FCB    $E0
705A: E0          FCB    $E0
705B: E0          FCB    $E0
705C: E0          FCB    $E0
705D: E0          FCB    $E0
705E: E0          FCB    $E0
705F: 0E 00       PULLS  
7061: 00          FCB    $00
7062: 00          FCB    $00
7063: 00          FCB    $00
7064: E0          FCB    $E0
7065: E0          FCB    $E0
7066: E0          FCB    $E0
7067: E0          FCB    $E0
7068: E0          FCB    $E0
7069: E0          FCB    $E0
706A: E0          FCB    $E0
706B: E0          FCB    $E0
706C: F4          FCB    $F4
706D: F5          FCB    $F5
706E: E0          FCB    $E0
706F: E0          FCB    $E0
7070: F6          FCB    $F6
7071: F7          FCB    $F7
7072: E0          FCB    $E0
7073: E0          FCB    $E0
7074: 0E 00       PULLS  
7076: 00          FCB    $00
7077: 00          FCB    $00
7078: 00          FCB    $00
7079: C8          DECD
707A: C9 CA       DECW   [?,?]
707C: CB BC BD    TSTW   [<$BD]
707F: DA          FCB    $DA
7080: DB          FCB    $DB
7081: E8          FCB    $E8
7082: E9          FCB    $E9
7083: EA          FCB    $EA
7084: EB          FCB    $EB
7085: F8          FCB    $F8
7086: F9          FCB    $F9
7087: FA          FCB    $FA
7088: FB          FCB    $FB
7089: 0E 00       PULLS  
708B: 00          FCB    $00
708C: 00          FCB    $00
708D: 00          FCB    $00
708E: CB CB       TSTW   [?,?]
7090: CB BE       TSTW   [?,Y]
7092: D8          FCB    $D8
7093: D9          FCB    $D9
7094: DA          FCB    $DA
7095: DB          FCB    $DB
7096: E8          FCB    $E8
7097: E9          FCB    $E9
7098: EA          FCB    $EA
7099: EB          FCB    $EB
709A: F8          FCB    $F8
709B: F9          FCB    $F9
709C: FA          FCB    $FA
709D: FB          FCB    $FB
709E: 0E 00       PULLS  
70A0: 00          FCB    $00
70A1: 00          FCB    $00
70A2: 00          FCB    $00
70A3: BF AD       ASLWA  [?,X]
70A5: AE          NOP
70A6: AF          FCB    $AF
70A7: D8          FCB    $D8
70A8: D9          FCB    $D9
70A9: DA          FCB    $DA
70AA: DB          FCB    $DB
70AB: E8          FCB    $E8
70AC: E9          FCB    $E9
70AD: EA          FCB    $EA
70AE: EB          FCB    $EB
70AF: F8          FCB    $F8
70B0: F9          FCB    $F9
70B1: FA          FCB    $FA
70B2: FB          FCB    $FB
70B3: 0E 00       PULLS  
70B5: 00          FCB    $00
70B6: 00          FCB    $00
70B7: 00          FCB    $00
70B8: AF          FCB    $AF
70B9: AF          FCB    $AF
70BA: AF          FCB    $AF
70BB: AF          FCB    $AF
70BC: D8          FCB    $D8
70BD: D9          FCB    $D9
70BE: DA          FCB    $DA
70BF: DB          FCB    $DB
70C0: E8          FCB    $E8
70C1: E9          FCB    $E9
70C2: EA          FCB    $EA
70C3: EB          FCB    $EB
70C4: F8          FCB    $F8
70C5: F9          FCB    $F9
70C6: FA          FCB    $FA
70C7: FB          FCB    $FB
70C8: 10 55       LDA    #$55
70CA: 55 55 55 0C ADDD   #$550C,U
70CE: 41 54 55    LDD    #$55,U
70D1: 1C C7       SUBA   #$C7
70D3: 64 65       BVC    $713A
70D5: 2C 29       EORA   #$29
70D7: 56 57 7A    SUBD   #$577A
70DA: 7B 66 67    LBEQ   $D744
70DD: 10 55       LDA    #$55
70DF: 55 55 55 08 ADDD   #$5508,U
70E3: 09 0A       LEAY   [,-?]
70E5: 0B 3C 19    LEAS   [#$19,Y]
70E8: 1A 1B       ADCA   [,--?]
70EA: 2C 29       EORA   #$29
70EC: 2A 2B       BITA   [,--X]
70EE: 3C 39       ANDCC  #$39
70F0: 3A 3B       STA    [,--Y]
70F2: 0D 55       PUSHU  S,X,B,CC
70F4: 55 55 55 C8 ADDD   #$55C8,U
70F8: C9 CA       DECW   [?,?]
70FA: CB D8       TSTW   [A,U]
70FC: D9          FCB    $D9
70FD: DA          FCB    $DA
70FE: DB          FCB    $DB
70FF: E8          FCB    $E8
7100: E9          FCB    $E9
7101: EA          FCB    $EA
7102: EB          FCB    $EB
7103: F8          FCB    $F8
7104: F9          FCB    $F9
7105: FA          FCB    $FA
7106: FB          FCB    $FB
7107: 0C 55       PUSHS  U,X,B,CC
7109: 55 00       ADDD   ,?+
710B: 00          FCB    $00
710C: 80          CLRA
710D: 81          CLRB
710E: 82 83       CLR    ?,?
7110: 90          TSTA
7111: 91          TSTB
7112: 92 93       TST    ?,?
7114: A0          ROLA
7115: A1          ROLB
7116: A2 A3       ROL    ?,X
7118: B0          ABX
7119: B1          DAA
711A: B2          SEX
711B: B3          MUL
711C: 0C 55       PUSHS  U,X,B,CC
711E: 55 55 55 84 ADDD   #$5584,U
7122: 85 86       COM    ?,?
7124: 87          NEGB
7125: 94          LSRB
7126: 95 96       LSR    ?,?
7128: 97          RORB
7129: A4 A5       RORW   ?,X
712B: A6 A7       ASLW   D,X
712D: B4          LMUL
712E: B5          DIV    X,B
712F: B6          BMOVE  Y,X,U
7130: B7          MOVE   Y,X,U
7131: 0C 00       PUSHS  
7133: 00          FCB    $00
7134: 55 55 88 89 ADDD   #$-7777,U
7138: 8A          INCB
7139: 8B 98       INC    [A,?]
713B: 99          ASRA
713C: 9A          ASRB
713D: 9B A7       ASR    D,X
713F: A7 A7       ROLW   D,X
7141: A7 08       ROLW   [,?+]
7143: 09 0A       LEAY   [,-?]
7145: 0B 0C 00    LEAS   [#$00,?]
7148: 00          FCB    $00
7149: 55 55 8C 8D ADDD   #$-7373,U
714D: 8E 8F       DEC    [D,?]
714F: 9C          ASLA
7150: 9D          ASLB
7151: 9E 9F       ASL    [D,?]
7153: A7 A7       ROLW   D,X
7155: A7 A7       ROLW   D,X
7157: 18 19       ADCA   #$19
7159: 1A 1B       ADCA   [,--?]
715B: 08 55 55 5A LEAX   #$555A,U
715F: 5A A3       STY    ?,X
7161: A4 80       RORW   A,?
7163: 81          CLRB
7164: A3 A4 90    LSRW   <$90
7167: 91          TSTB
7168: A2 A4 A0    ROL    <$A0
716B: A1          ROLB
716C: B2          SEX
716D: B3          MUL
716E: B0          ABX
716F: B1          DAA
7170: 0C 6A       PUSHS  U,Y,DP,A
7172: AA AA       BSR    $711E
7174: AA C4       BSR    $713A
7176: C5 C6       NEGW   ?,?
7178: C7 D4 D5    INCW   <$D5
717B: D6          FCB    $D6
717C: D7          FCB    $D7
717D: E4          FCB    $E4
717E: E5          FCB    $E5
717F: E6          FCB    $E6
7180: E7          FCB    $E7
7181: F4          FCB    $F4
7182: F5          FCB    $F5
7183: F6          FCB    $F6
7184: F7          FCB    $F7
7185: 0C AA       PUSHS  PC,Y,DP,A
7187: AA AA       BSR    $7133
7189: AA 0C       BSR    $7197
718B: 0D 0E       PUSHU  DP,D
718D: 0F E4       PULLU  B,Y,S,PC
718F: E5          FCB    $E5
7190: E6          FCB    $E6
7191: E7          FCB    $E7
7192: F4          FCB    $F4
7193: F5          FCB    $F5
7194: F6          FCB    $F6
7195: F7          FCB    $F7
7196: 0C 0D       PUSHS  DP,B,CC
7198: 0E 0F       PULLS  CC,D,DP
719A: 0C AA       PUSHS  PC,Y,DP,A
719C: AA AA       BSR    $7148
719E: AA E4       BSR    $7184
71A0: E5          FCB    $E5
71A1: E6          FCB    $E6
71A2: E7          FCB    $E7
71A3: A8 A9       JMP    [B,X]
71A5: D8          FCB    $D8
71A6: D9          FCB    $D9
71A7: B8 B9       LSRDI  #$B9
71A9: E8          FCB    $E8
71AA: E9          FCB    $E9
71AB: C8          DECD
71AC: C9 F8       DECW   [A,PC]
71AE: F9          FCB    $F9
71AF: 0C AA       PUSHS  PC,Y,DP,A
71B1: AA AA       BSR    $715D
71B3: AA 1C       BSR    $71D1
71B5: 1D 1E       SUBB   #$1E
71B7: 1F EA       SUBB   [?,S]
71B9: EB          FCB    $EB
71BA: D6          FCB    $D6
71BB: D7          FCB    $D7
71BC: E4          FCB    $E4
71BD: E5          FCB    $E5
71BE: E6          FCB    $E6
71BF: E7          FCB    $E7
71C0: F4          FCB    $F4
71C1: F5          FCB    $F5
71C2: F6          FCB    $F6
71C3: F7          FCB    $F7
71C4: 0C AA       PUSHS  PC,Y,DP,A
71C6: AA AA       BSR    $7172
71C8: AA 1C       BSR    $71E6
71CA: 1C 1C       SUBA   #$1C
71CC: 1C C0       SUBA   #$C0
71CE: C1 C2       ROLWA  ?,?
71D0: C3 D0       CLRW   A,U
71D2: D1          FCB    $D1
71D3: D2          FCB    $D2
71D4: D3          FCB    $D3
71D5: E0          FCB    $E0
71D6: E1          FCB    $E1
71D7: E2          FCB    $E2
71D8: E3          FCB    $E3
71D9: 0C AA       PUSHS  PC,Y,DP,A
71DB: AA AA       BSR    $7187
71DD: AA 1C       BSR    $71FB
71DF: 1C 1C       SUBA   #$1C
71E1: 1C C2       SUBA   #$C2
71E3: C3 C2       CLRW   ?,?
71E5: C3 AE       CLRW   [?,X]
71E7: AF          FCB    $AF
71E8: D2          FCB    $D2
71E9: D3          FCB    $D3
71EA: BE BF       ASLDI  #$BF
71EC: E2          FCB    $E2
71ED: E3          FCB    $E3
71EE: 0C AA       PUSHS  PC,Y,DP,A
71F0: AA AA       BSR    $719C
71F2: AA 1C       BSR    $7210
71F4: 1C 1C       SUBA   #$1C
71F6: 1C FA       SUBA   #$FA
71F8: D5          FCB    $D5
71F9: D6          FCB    $D6
71FA: D7          FCB    $D7
71FB: E4          FCB    $E4
71FC: E5          FCB    $E5
71FD: E6          FCB    $E6
71FE: E7          FCB    $E7
71FF: F4          FCB    $F4
7200: F5          FCB    $F5
7201: F6          FCB    $F6
7202: F7          FCB    $F7
7203: 0C AA       PUSHS  PC,Y,DP,A
7205: AA AA       BSR    $71B1
7207: AA F0       BSR    $71F9
7209: F1          FCB    $F1
720A: F2          FCB    $F2
720B: F3          FCB    $F3
720C: E4          FCB    $E4
720D: E5          FCB    $E5
720E: E6          FCB    $E6
720F: E7          FCB    $E7
7210: F4          FCB    $F4
7211: F5          FCB    $F5
7212: F6          FCB    $F6
7213: F7          FCB    $F7
7214: AA 0D       BSR    $7223
7216: 0E 0F       PULLS  CC,D,DP
7218: 0C AA       PUSHS  PC,Y,DP,A
721A: AA AA       BSR    $71C6
721C: AA C0       BSR    $71DE
721E: C1 C2       ROLWA  ?,?
7220: C3 D0       CLRW   A,U
7222: D1          FCB    $D1
7223: D2          FCB    $D2
7224: D3          FCB    $D3
7225: E0          FCB    $E0
7226: E1          FCB    $E1
7227: E2          FCB    $E2
7228: E3          FCB    $E3
7229: F0          FCB    $F0
722A: F1          FCB    $F1
722B: F2          FCB    $F2
722C: F3          FCB    $F3
722D: 10 55       LDA    #$55
722F: 55 55 A5 C0 ADDD   #$-5A40,U
7233: C1 41       ROLWA  ,?++
7235: 03          FCB    $03
7236: D0          BSETW  D,X,U
7237: D1          FCB    $D1
7238: 41 03       LDD    ,--?
723A: E0          FCB    $E0
723B: E1          FCB    $E1
723C: 41 03       LDD    ,--?
723E: F0          FCB    $F0
723F: F1          FCB    $F1
7240: C6          INCD
7241: 03          FCB    $03
7242: 10 A5       LDA    #$A5
7244: A5 A5       ASRW   ?,X
7246: A5 C2       ASRW   ?,?
7248: C3 C6       CLRW   ?,?
724A: 03          FCB    $03
724B: D2          FCB    $D2
724C: D3          FCB    $D3
724D: C6          INCD
724E: 03          FCB    $03
724F: E2          FCB    $E2
7250: E3          FCB    $E3
7251: C6          INCD
7252: 03          FCB    $03
7253: F2          FCB    $F2
7254: F3          FCB    $F3
7255: C6          INCD
7256: 03          FCB    $03
7257: 10 A5       LDA    #$A5
7259: A5 A5       ASRW   ?,X
725B: A5 C4 C5    ASRW   <$C5
725E: C6          INCD
725F: 03          FCB    $03
7260: D4          FCB    $D4
7261: D5          FCB    $D5
7262: D6          FCB    $D6
7263: 03          FCB    $03
7264: E4          FCB    $E4
7265: E5          FCB    $E5
7266: E6          FCB    $E6
7267: 03          FCB    $03
7268: F4          FCB    $F4
7269: F5          FCB    $F5
726A: F6          FCB    $F6
726B: F7          FCB    $F7
726C: 10 A0       LDA    #$A0
726E: A0          ROLA
726F: 80          CLRA
7270: 80          CLRA
7271: C8          DECD
7272: C9 CA       DECW   [?,?]
7274: CB D8       TSTW   [A,U]
7276: D9          FCB    $D9
7277: DA          FCB    $DA
7278: DB          FCB    $DB
7279: E8          FCB    $E8
727A: E9          FCB    $E9
727B: EA          FCB    $EA
727C: EB          FCB    $EB
727D: F8          FCB    $F8
727E: F9          FCB    $F9
727F: FA          FCB    $FA
7280: FB          FCB    $FB
7281: 10 55       LDA    #$55
7283: 55 55 55 80 ADDD   #$5580,U
7287: 81          CLRB
7288: 82 83       CLR    ?,?
728A: 90          TSTA
728B: 91          TSTB
728C: 92 93       TST    ?,?
728E: A0          ROLA
728F: A1          ROLB
7290: 82 83       CLR    ?,?
7292: B0          ABX
7293: B1          DAA
7294: B2          SEX
7295: 93          LSRA
7296: 10 55       LDA    #$55
7298: 55 55 55 84 ADDD   #$5584,U
729C: 85 82       COM    ?,?
729E: 83          COMA
729F: 84          COMB
72A0: 95 92       LSR    ?,?
72A2: 93          LSRA
72A3: 84          COMB
72A4: A5 A6       ASRW   ?,X
72A6: A3 84 B5    LSRW   <$B5
72A9: B6          BMOVE  Y,X,U
72AA: B3          MUL
72AB: 10 55       LDA    #$55
72AD: 55 55 55 84 ADDD   #$5584,U
72B1: B5          DIV    X,B
72B2: 35 18       CMPB   #$18
72B4: 84          COMB
72B5: B5          DIV    X,B
72B6: 45 28       LDY    [,X+]
72B8: 84          COMB
72B9: B5          DIV    X,B
72BA: B5          DIV    X,B
72BB: 38 49       SETLN  #$49
72BD: 4A 4B 48    CMPD   #$4B48
72C0: 10 00       LDA    #$00
72C2: 00          FCB    $00
72C3: 00          FCB    $00
72C4: 00          FCB    $00
72C5: 88 89       NEG    [B,?]
72C7: 8A          INCB
72C8: 8B 98       INC    [A,?]
72CA: 99          ASRA
72CB: 9A          ASRB
72CC: 9B A8       ASR    [A,X]
72CE: A9 AA       JSR    [?,X]
72D0: AB B8 B9    LBSR   $2B8C
72D3: BA BB       RORDI  #$BB
72D5: 10 55       LDA    #$55
72D7: 55 55 55 2C ADDD   #$552C,U
72DB: 82 23       CLR    ,--X
72DD: 86          NEGA
72DE: 3C 92       ANDCC  #$92
72E0: 33 96       ORB    ?,?
72E2: 2C 82       EORA   #$82
72E4: 05          FCB    $05
72E5: 96          RORA
72E6: 3C 92       ANDCC  #$92
72E8: 15 96       ADDB   #$96
72EA: 10 55       LDA    #$55
72EC: 55 55 55 2C ADDD   #$552C,U
72F0: 82 23       CLR    ,--X
72F2: 86          NEGA
72F3: 3C 92       ANDCC  #$92
72F5: 33 96       ORB    ?,?
72F7: 2C 82       EORA   #$82
72F9: 05          FCB    $05
72FA: 96          RORA
72FB: 3C 92       ANDCC  #$92
72FD: 15 26       ADDB   #$26
72FF: 11 FF       LDB    #$FF
7301: FF          FCB    $FF
7302: FF          FCB    $FF
7303: FF          FCB    $FF
7304: 00          FCB    $00
7305: 01          FCB    $01
7306: 02          FCB    $02
7307: 03          FCB    $03
7308: 10 11       LDA    #$11
730A: 12 13       LDA    ,--?
730C: 20 21       SBCA   #$21
730E: 22 23       SBCA   ,--X
7310: 30 31       ORA    #$31
7312: 32 33       ORA    ,--Y
7314: 11 FF       LDB    #$FF
7316: FF          FCB    $FF
7317: FF          FCB    $FF
7318: FF          FCB    $FF
7319: 04          FCB    $04
731A: 05          FCB    $05
731B: 06          FCB    $06
731C: 07          FCB    $07
731D: 14 15       ADDA   #$15
731F: 16 17 24 25 ADDA   $2425
7323: 26 27 34 35 ANDA   $3435
7327: 36 37 11 FF CMPA   $11FF
732B: FF          FCB    $FF
732C: FF          FCB    $FF
732D: FF          FCB    $FF
732E: 08 09       LEAX   [,?++]
7330: 0A 0B       LEAU   [,--?]
7332: 18 19       ADCA   #$19
7334: 1A 1B       ADCA   [,--?]
7336: 28 29       BITA   #$29
7338: 2A 2B       BITA   [,--X]
733A: 38 39       SETLN  #$39
733C: 3A 3B       STA    [,--Y]
733E: 11 FF       LDB    #$FF
7340: FF          FCB    $FF
7341: FF          FCB    $FF
7342: FF          FCB    $FF
7343: 0C 0D       PUSHS  DP,B,CC
7345: 0E 0F       PULLS  CC,D,DP
7347: 1C 1D       SUBA   #$1D
7349: 1E 1F 2C 2D SUBA   [$2C2D]
734D: 2E 2F 3C 3D EORA   [$3C3D]
7351: 3E 3F       EXG    PC,Y
7353: 11 FF       LDB    #$FF
7355: FF          FCB    $FF
7356: FF          FCB    $FF
7357: FF          FCB    $FF
7358: 40 41 42    LDD    #$4142
735B: 43 50       LDX    ,U+
735D: 51 52       CMPU   ,-U
735F: 53 60       CMPS   ,S+
7361: 61 62       BHI    $73C5
7363: 63 70       BNE    $73D5
7365: 71 72       BLS    $73D9
7367: 73 11       BEQ    $737A
7369: FF          FCB    $FF
736A: FF          FCB    $FF
736B: FF          FCB    $FF
736C: FF          FCB    $FF
736D: 44 45 46    LDY    #$4546
7370: 47 54 55    LDU    #$55,U
7373: 56 57 64    SUBD   #$5764
7376: 65 66       BPL    $73DE
7378: 67 74       BGT    $73EE
737A: 75 76       BMI    $73F2
737C: 77 11       BLE    $738F
737E: FF          FCB    $FF
737F: FF          FCB    $FF
7380: FF          FCB    $FF
7381: FF          FCB    $FF
7382: 48 49 4A    LDS    #$494A
7385: 4B 58       CMPD   [,U+]
7387: 59 5A       STX    [,-U]
7389: 5B 68       STU    [,S+]
738B: 69 6A 6B    LBHI   $DDF9
738E: 78 79 7A    LBRN   $ED0B
7391: 7B 11 FF    LBEQ   $8593
7394: FF          FCB    $FF
7395: FF          FCB    $FF
7396: FF          FCB    $FF
7397: 4C 4D 4E    CMPX   #$4D4E
739A: 4F 5C 5D    CMPY   [#$5D,U]
739D: 5E          FCB    $5E
739E: 5F          FCB    $5F
739F: 6C 6D 6E    LBVC   $E110
73A2: 6F 7C 7D    LBGT   $F022
73A5: 7E 7F 11    LBLT   $F2B9
73A8: FF          FCB    $FF
73A9: FF          FCB    $FF
73AA: FF          FCB    $FF
73AB: FF          FCB    $FF
73AC: 80          CLRA
73AD: 81          CLRB
73AE: 82 83       CLR    ?,?
73B0: 90          TSTA
73B1: 91          TSTB
73B2: 92 93       TST    ?,?
73B4: A0          ROLA
73B5: A1          ROLB
73B6: A2 A3       ROL    ?,X
73B8: B0          ABX
73B9: B1          DAA
73BA: B2          SEX
73BB: B3          MUL
73BC: 11 FF       LDB    #$FF
73BE: FF          FCB    $FF
73BF: FF          FCB    $FF
73C0: FF          FCB    $FF
73C1: 84          COMB
73C2: 85 86       COM    ?,?
73C4: 87          NEGB
73C5: 94          LSRB
73C6: 95 96       LSR    ?,?
73C8: 97          RORB
73C9: A4 A5       RORW   ?,X
73CB: A6 A7       ASLW   D,X
73CD: B4          LMUL
73CE: B5          DIV    X,B
73CF: B6          BMOVE  Y,X,U
73D0: B7          MOVE   Y,X,U
73D1: 11 FF       LDB    #$FF
73D3: FF          FCB    $FF
73D4: FF          FCB    $FF
73D5: 55 88       ADDD   [A,?]
73D7: 89          INCA
73D8: 8A          INCB
73D9: 8B 98       INC    [A,?]
73DB: 99          ASRA
73DC: 9A          ASRB
73DD: 9B A8       ASR    [A,X]
73DF: A9 AA       JSR    [?,X]
73E1: AB B8 B9    LBSR   $2C9D
73E4: BA BB       RORDI  #$BB
73E6: 11 FF       LDB    #$FF
73E8: FF          FCB    $FF
73E9: FF          FCB    $FF
73EA: 55 8C 8D    ADDD   [<$8D]
73ED: 8E 8F       DEC    [D,?]
73EF: 9C          ASLA
73F0: 9D          ASLB
73F1: 9E 9F       ASL    [D,?]
73F3: AC AD       DBJNZ  $73A2
73F5: AE          NOP
73F6: AF          FCB    $AF
73F7: BC BD       ASRDI  #$BD
73F9: BE BF       ASLDI  #$BF
73FB: 11 FF       LDB    #$FF
73FD: FF          FCB    $FF
73FE: FF          FCB    $FF
73FF: 55 C0       ADDD   A,?
7401: C1 C2       ROLWA  ?,?
7403: C3 D0       CLRW   A,U
7405: D1          FCB    $D1
7406: D2          FCB    $D2
7407: D3          FCB    $D3
7408: E0          FCB    $E0
7409: E1          FCB    $E1
740A: E2          FCB    $E2
740B: E3          FCB    $E3
740C: F0          FCB    $F0
740D: F1          FCB    $F1
740E: F2          FCB    $F2
740F: F3          FCB    $F3
7410: 11 FF       LDB    #$FF
7412: FF          FCB    $FF
7413: FF          FCB    $FF
7414: 55 C4 C5    ADDD   <$C5
7417: C6          INCD
7418: C7 D4 D5    INCW   <$D5
741B: D6          FCB    $D6
741C: D7          FCB    $D7
741D: E4          FCB    $E4
741E: E5          FCB    $E5
741F: E6          FCB    $E6
7420: E7          FCB    $E7
7421: F4          FCB    $F4
7422: F5          FCB    $F5
7423: F6          FCB    $F6
7424: F7          FCB    $F7
7425: 11 FF       LDB    #$FF
7427: FF          FCB    $FF
7428: FF          FCB    $FF
7429: 55 C8       ADDD   [A,?]
742B: C9 CA       DECW   [?,?]
742D: CB D8       TSTW   [A,U]
742F: D9          FCB    $D9
7430: DA          FCB    $DA
7431: DB          FCB    $DB
7432: E8          FCB    $E8
7433: E9          FCB    $E9
7434: EA          FCB    $EA
7435: EB          FCB    $EB
7436: F8          FCB    $F8
7437: F9          FCB    $F9
7438: FA          FCB    $FA
7439: FB          FCB    $FB
743A: 11 55       LDB    #$55
743C: 55 55 55 CC ADDD   #$55CC,U
7440: CD          ABSB
7441: CE          ABSD
7442: CF          BSET   A,X,U
7443: DC          FCB    $DC
7444: DD          FCB    $DD
7445: DE          FCB    $DE
7446: DF          FCB    $DF
7447: CC          ABSA
7448: CD          ABSB
7449: CE          ABSD
744A: CF          BSET   A,X,U
744B: DC          FCB    $DC
744C: DD          FCB    $DD
744D: DE          FCB    $DE
744E: DF          FCB    $DF
744F: 11 55       LDB    #$55
7451: 55 55 55 CC ADDD   #$55CC,U
7455: CD          ABSB
7456: CE          ABSD
7457: CF          BSET   A,X,U
7458: DC          FCB    $DC
7459: DD          FCB    $DD
745A: DE          FCB    $DE
745B: DF          FCB    $DF
745C: EC          FCB    $EC
745D: ED          FCB    $ED
745E: EE          FCB    $EE
745F: EF          FCB    $EF
7460: FC          FCB    $FC
7461: FD          FCB    $FD
7462: FE          FCB    $FE
7463: FF          FCB    $FF
7464: 0E 00       PULLS  
7466: 00          FCB    $00
7467: 00          FCB    $00
7468: 00          FCB    $00
7469: CC          ABSA
746A: CD          ABSB
746B: CE          ABSD
746C: CF          BSET   A,X,U
746D: DC          FCB    $DC
746E: DD          FCB    $DD
746F: DE          FCB    $DE
7470: DF          FCB    $DF
7471: EC          FCB    $EC
7472: ED          FCB    $ED
7473: EE          FCB    $EE
7474: EF          FCB    $EF
7475: FC          FCB    $FC
7476: FD          FCB    $FD
7477: FE          FCB    $FE
7478: FF          FCB    $FF
7479: 0F 00       PULLU  
747B: 00          FCB    $00
747C: 00          FCB    $00
747D: 00          FCB    $00
747E: 8E 8F       DEC    [D,?]
7480: 80          CLRA
7481: 56 9E 9F    SUBD   #$9E9F
7484: 90          TSTA
7485: 56 8E 8F    SUBD   #$8E8F
7488: 80          CLRA
7489: 56 AE AF    SUBD   #$AEAF
748C: 90          TSTA
748D: 56 0F 00    SUBD   #$0F00
7490: 00          FCB    $00
7491: 00          FCB    $00
7492: 00          FCB    $00
7493: 8E 8F       DEC    [D,?]
7495: 80          CLRA
7496: 56 9E 9F    SUBD   #$9E9F
7499: 90          TSTA
749A: 56 8E 8F    SUBD   #$8E8F
749D: 80          CLRA
749E: 66 BE       BGE    $745E
74A0: BF A0       ASLWA  A,X
74A2: 76 12       BLT    $74B6
74A4: 00          FCB    $00
74A5: 00          FCB    $00
74A6: 00          FCB    $00
74A7: 00          FCB    $00
74A8: 80          CLRA
74A9: 81          CLRB
74AA: 00          FCB    $00
74AB: 01          FCB    $01
74AC: 90          TSTA
74AD: 91          TSTB
74AE: 10 11       LDA    #$11
74B0: A0          ROLA
74B1: A1          ROLB
74B2: 20 21       SBCA   #$21
74B4: B0          ABX
74B5: B1          DAA
74B6: 30 31       ORA    #$31
74B8: 12 00       LDA    ,?+
74BA: 00          FCB    $00
74BB: 00          FCB    $00
74BC: 00          FCB    $00
74BD: 02          FCB    $02
74BE: 03          FCB    $03
74BF: 42 43 12    LDX    #$4312
74C2: 13 52       LDB    ,-U
74C4: 53 22       CMPS   ,-X
74C6: 23 62       SBCB   ,-S
74C8: 63 32       BNE    $74FC
74CA: 33 72       ORB    ,-PC
74CC: 73 12       BEQ    $74E0
74CE: 00          FCB    $00
74CF: 00          FCB    $00
74D0: 00          FCB    $00
74D1: 00          FCB    $00
74D2: 04          FCB    $04
74D3: 05          FCB    $05
74D4: 06          FCB    $06
74D5: 07          FCB    $07
74D6: 14 15       ADDA   #$15
74D8: 16 17 24 25 ADDA   $2425
74DC: 26 27 34 35 ANDA   $3435
74E0: 36 37 12 00 CMPA   $1200
74E4: 00          FCB    $00
74E5: 00          FCB    $00
74E6: 00          FCB    $00
74E7: 88 89       NEG    [B,?]
74E9: 08 09       LEAX   [,?++]
74EB: 98 99       ROR    [B,?]
74ED: 18 19       ADCA   #$19
74EF: A8 A9       JMP    [B,X]
74F1: 28 29       BITA   #$29
74F3: B8 B9       LSRDI  #$B9
74F5: 38 39       SETLN  #$39
74F7: 12 00       LDA    ,?+
74F9: 00          FCB    $00
74FA: 00          FCB    $00
74FB: 00          FCB    $00
74FC: 0A 0B       LEAU   [,--?]
74FE: 4A 4B 1A    CMPD   #$4B1A
7501: 1B 5A       ADCB   [,-U]
7503: 5B 2A       STU    [,-X]
7505: 2B 6A       BITB   [,-S]
7507: 6B 3A 3B    LBNE   $AF45
750A: 7A 7B 12    LBCS   $F01F
750D: 02          FCB    $02
750E: 02          FCB    $02
750F: 02          FCB    $02
7510: 02          FCB    $02
7511: 0C 0D       PUSHS  DP,B,CC
7513: 1E 8F       SUBA   [D,?]
7515: 0C 0D       PUSHS  DP,B,CC
7517: 1E 9F       SUBA   [D,?]
7519: 0C 0D       PUSHS  DP,B,CC
751B: 1E AF       SUBA   [D,X]
751D: 0C 0D       PUSHS  DP,B,CC
751F: 1E BF       SUBA   [D,Y]
7521: 12 02       LDA    ,-?
7523: 02          FCB    $02
7524: 02          FCB    $02
7525: 02          FCB    $02
7526: 0C 0D       PUSHS  DP,B,CC
7528: 1E 0F 0C 0D SUBA   [$0C0D]
752C: 1E 1F 0C 0D SUBA   [$0C0D]
7530: 2E 2F 0C 0D EORA   [$0C0D]
7534: 3E 3F       EXG    PC,Y
7536: 12 00       LDA    ,?+
7538: 00          FCB    $00
7539: 00          FCB    $00
753A: 00          FCB    $00
753B: 4C 4D 4E    CMPX   #$4D4E
753E: C3 5C 5D    CLRW   [#$5D,U]
7541: 5E          FCB    $5E
7542: D3          FCB    $D3
7543: 6C 6D 6E    LBVC   $E2B4
7546: E3          FCB    $E3
7547: 7C 7D 7E    LBVS   $F2C8
754A: F3          FCB    $F3
754B: 12 00       LDA    ,?+
754D: 00          FCB    $00
754E: 00          FCB    $00
754F: 00          FCB    $00
7550: 4F C5       CMPY   ?,?
7552: C6          INCD
7553: C7 5F D5 D6 INCW   [$D5D6]
7557: D7          FCB    $D7
7558: 6F E5 26    LBGT   $5A81
755B: E7          FCB    $E7
755C: 7F F5 F6    LBLE   $6B55
755F: F7          FCB    $F7
7560: 12 00       LDA    ,?+
7562: 00          FCB    $00
7563: 00          FCB    $00
7564: 00          FCB    $00
7565: 40 41 42    LDD    #$4142
7568: 43 50       LDX    ,U+
756A: 51 52       CMPU   ,-U
756C: 53 60       CMPS   ,S+
756E: 61 62       BHI    $75D2
7570: 63 70       BNE    $75E2
7572: 71 72       BLS    $75E6
7574: 73 12       BEQ    $7588
7576: 00          FCB    $00
7577: 00          FCB    $00
7578: 00          FCB    $00
7579: 00          FCB    $00
757A: 44 45 46    LDY    #$4546
757D: 47 54 55    LDU    #$55,U
7580: 56 57 64    SUBD   #$5764
7583: 65 66       BPL    $75EB
7585: 67 74       BGT    $75FB
7587: 75 76       BMI    $75FF
7589: 77 12       BLE    $759D
758B: 00          FCB    $00
758C: 00          FCB    $00
758D: 00          FCB    $00
758E: 00          FCB    $00
758F: 48 49 4A    LDS    #$494A
7592: 4B 58       CMPD   [,U+]
7594: 59 5A       STX    [,-U]
7596: 5B 68       STU    [,S+]
7598: 69 6A 6B    LBHI   $E006
759B: 78 79 7A    LBRN   $EF18
759E: 7B 0C AA    LBEQ   $824B
75A1: AA AA       BSR    $754D
75A3: AA AA       BSR    $754F
75A5: AB AC AD    LBSR   $2255
75A8: BA BB       RORDI  #$BB
75AA: BC BD       ASRDI  #$BD
75AC: CA          TSTD
75AD: CB CC CD    TSTW   [<$CD]
75B0: DA          FCB    $DA
75B1: DB          FCB    $DB
75B2: FE          FCB    $FE
75B3: FF          FCB    $FF
75B4: 0C AA       PUSHS  PC,Y,DP,A
75B6: AA AA       BSR    $7562
75B8: AA BA       BSR    $7574
75BA: BB DC DD    RORWA  [<$DD]
75BD: EC          FCB    $EC
75BE: ED          FCB    $ED
75BF: EE          FCB    $EE
75C0: EF          FCB    $EF
75C1: FC          FCB    $FC
75C2: FD          FCB    $FD
75C3: FE          FCB    $FE
75C4: FF          FCB    $FF
75C5: CE          ABSD
75C6: CF          BSET   A,X,U
75C7: DE          FCB    $DE
75C8: DF          FCB    $DF
75C9: 12 00       LDA    ,?+
75CB: 00          FCB    $00
75CC: 00          FCB    $00
75CD: 00          FCB    $00
75CE: C0 C1       ROLDI  #$C1
75D0: C2          CLRD
75D1: C3 D0       CLRW   A,U
75D3: D1          FCB    $D1
75D4: D2          FCB    $D2
75D5: D3          FCB    $D3
75D6: E0          FCB    $E0
75D7: E1          FCB    $E1
75D8: E2          FCB    $E2
75D9: E3          FCB    $E3
75DA: F0          FCB    $F0
75DB: F1          FCB    $F1
75DC: F2          FCB    $F2
75DD: F3          FCB    $F3
75DE: 12 00       LDA    ,?+
75E0: 00          FCB    $00
75E1: 00          FCB    $00
75E2: 00          FCB    $00
75E3: C4          NEGD
75E4: C5 C6       NEGW   ?,?
75E6: C7 D4 D5    INCW   <$D5
75E9: D6          FCB    $D6
75EA: D7          FCB    $D7
75EB: E4          FCB    $E4
75EC: E5          FCB    $E5
75ED: E6          FCB    $E6
75EE: E7          FCB    $E7
75EF: F4          FCB    $F4
75F0: F5          FCB    $F5
75F1: F6          FCB    $F6
75F2: F7          FCB    $F7
75F3: 0C AA       PUSHS  PC,Y,DP,A
75F5: AA AA       BSR    $75A1
75F7: AA AA       BSR    $75A3
75F9: AB AC AD    LBSR   $22A9
75FC: BA BB       RORDI  #$BB
75FE: BC BD       ASRDI  #$BD
7600: EC          FCB    $EC
7601: ED          FCB    $ED
7602: EE          FCB    $EE
7603: EF          FCB    $EF
7604: FC          FCB    $FC
7605: FD          FCB    $FD
7606: FE          FCB    $FE
7607: FF          FCB    $FF
7608: 12 00       LDA    ,?+
760A: 00          FCB    $00
760B: 00          FCB    $00
760C: 00          FCB    $00
760D: 80          CLRA
760E: 81          CLRB
760F: 82 83       CLR    ?,?
7611: 90          TSTA
7612: 91          TSTB
7613: 92 93       TST    ?,?
7615: A0          ROLA
7616: A1          ROLB
7617: A2 A3       ROL    ?,X
7619: B0          ABX
761A: B1          DAA
761B: B2          SEX
761C: B3          MUL
761D: 12 00       LDA    ,?+
761F: 00          FCB    $00
7620: 00          FCB    $00
7621: 00          FCB    $00
7622: 84          COMB
7623: 85 86       COM    ?,?
7625: 87          NEGB
7626: 94          LSRB
7627: 95 96       LSR    ?,?
7629: 97          RORB
762A: A4 A5       RORW   ?,X
762C: A6 A7       ASLW   D,X
762E: B4          LMUL
762F: B5          DIV    X,B
7630: B6          BMOVE  Y,X,U
7631: B7          MOVE   Y,X,U
7632: 12 00       LDA    ,?+
7634: 00          FCB    $00
7635: 00          FCB    $00
7636: 00          FCB    $00
7637: 88 89       NEG    [B,?]
7639: 8A          INCB
763A: 8B 98       INC    [A,?]
763C: 99          ASRA
763D: 9A          ASRB
763E: 9B A8       ASR    [A,X]
7640: A9 AA       JSR    [?,X]
7642: AB B8 B9    LBSR   $2EFE
7645: BA BB       RORDI  #$BB
7647: 12 00       LDA    ,?+
7649: 00          FCB    $00
764A: 00          FCB    $00
764B: 00          FCB    $00
764C: 80          CLRA
764D: 81          CLRB
764E: C8          DECD
764F: C9 90       DECW   A,?
7651: 91          TSTB
7652: D8          FCB    $D8
7653: D9          FCB    $D9
7654: A0          ROLA
7655: A1          ROLB
7656: E8          FCB    $E8
7657: E9          FCB    $E9
7658: B0          ABX
7659: B1          DAA
765A: F8          FCB    $F8
765B: F9          FCB    $F9
765C: 12 00       LDA    ,?+
765E: 00          FCB    $00
765F: 00          FCB    $00
7660: 00          FCB    $00
7661: CA          TSTD
7662: CB CC CD    TSTW   [<$CD]
7665: DA          FCB    $DA
7666: DB          FCB    $DB
7667: DC          FCB    $DC
7668: DD          FCB    $DD
7669: EA          FCB    $EA
766A: EB          FCB    $EB
766B: EC          FCB    $EC
766C: ED          FCB    $ED
766D: FA          FCB    $FA
766E: FB          FCB    $FB
766F: FC          FCB    $FC
7670: FD          FCB    $FD
7671: 12 00       LDA    ,?+
7673: 00          FCB    $00
7674: 00          FCB    $00
7675: 00          FCB    $00
7676: CE          ABSD
7677: CF          BSET   A,X,U
7678: 82 83       CLR    ?,?
767A: DE          FCB    $DE
767B: DF          FCB    $DF
767C: 92 93       TST    ?,?
767E: EE          FCB    $EE
767F: EF          FCB    $EF
7680: A2 A3       ROL    ?,X
7682: FE          FCB    $FE
7683: FF          FCB    $FF
7684: B2          SEX
7685: B3          MUL
7686: 10 00       LDA    #$00
7688: 00          FCB    $00
7689: 00          FCB    $00
768A: 00          FCB    $00
768B: 8C          DECA
768C: 8D          DECB
768D: 8E 8F       DEC    [D,?]
768F: 9C          ASLA
7690: 9D          ASLB
7691: 9E 9F       ASL    [D,?]
7693: AC AD       DBJNZ  $7642
7695: AE          NOP
7696: AF          FCB    $AF
7697: BC BD       ASRDI  #$BD
7699: BE BF       ASLDI  #$BF
769B: 0C 00       PUSHS  
769D: 00          FCB    $00
769E: 00          FCB    $00
769F: 00          FCB    $00
76A0: 20 20       SBCA   #$20
76A2: 20 20       SBCA   #$20
76A4: 20 20       SBCA   #$20
76A6: 20 20       SBCA   #$20
76A8: 20 21       SBCA   #$21
76AA: 22 23       SBCA   ,--X
76AC: 30 31       ORA    #$31
76AE: 32 33       ORA    ,--Y
76B0: 0C 00       PUSHS  
76B2: 00          FCB    $00
76B3: 00          FCB    $00
76B4: 00          FCB    $00
76B5: 20 20       SBCA   #$20
76B7: 20 20       SBCA   #$20
76B9: 20 20       SBCA   #$20
76BB: 20 20       SBCA   #$20
76BD: 24 25       ANDA   #$25
76BF: 26 27 34 35 ANDA   $3435
76C3: 36 37 0C 00 CMPA   $0C00
76C7: 00          FCB    $00
76C8: 00          FCB    $00
76C9: 00          FCB    $00
76CA: 20 20       SBCA   #$20
76CC: 20 20       SBCA   #$20
76CE: 20 20       SBCA   #$20
76D0: 20 20       SBCA   #$20
76D2: 28 29       BITA   #$29
76D4: 2A 2B       BITA   [,--X]
76D6: 38 39       SETLN  #$39
76D8: 3A 3B       STA    [,--Y]
76DA: 0C 00       PUSHS  
76DC: 00          FCB    $00
76DD: 00          FCB    $00
76DE: 00          FCB    $00
76DF: 20 20       SBCA   #$20
76E1: 20 20       SBCA   #$20
76E3: 20 20       SBCA   #$20
76E5: 20 20       SBCA   #$20
76E7: 2C 2D       EORA   #$2D
76E9: 20 20       SBCA   #$20
76EB: 3C 3D       ANDCC  #$3D
76ED: 30 30       ORA    #$30
76EF: 0C 00       PUSHS  
76F1: 00          FCB    $00
76F2: 00          FCB    $00
76F3: 00          FCB    $00
76F4: 20 20       SBCA   #$20
76F6: 20 20       SBCA   #$20
76F8: 20 20       SBCA   #$20
76FA: 20 20       SBCA   #$20
76FC: 06          FCB    $06
76FD: 07          FCB    $07
76FE: 2E 2F 16 17 EORA   [$1617]
7702: 3E 3F       EXG    PC,Y
7704: 0C 00       PUSHS  
7706: 00          FCB    $00
7707: 00          FCB    $00
7708: 00          FCB    $00
7709: 20 20       SBCA   #$20
770B: 20 20       SBCA   #$20
770D: 20 20       SBCA   #$20
770F: 20 20       SBCA   #$20
7711: 00          FCB    $00
7712: 01          FCB    $01
7713: 23 24 10    SBCB   #$10,X
7716: 11 33       LDB    #$33
7718: 34 0F       CMPA   #$0F
771A: AA AA       BSR    $76C6
771C: AA AA       BSR    $76C8
771E: 18 19       ADCA   #$19
7720: 1A 1B       ADCA   [,--?]
7722: 28 29       BITA   #$29
7724: 2A 2B       BITA   [,--X]
7726: 38 39       SETLN  #$39
7728: 3A 3B       STA    [,--Y]
772A: D6          FCB    $D6
772B: D7          FCB    $D7
772C: E6          FCB    $E6
772D: E7          FCB    $E7
772E: 60 A9       BRA    $76D9
7730: 60 C4       BRA    $76F6
7732: 60 E8       BRA    $771C
7734: 61 15       BHI    $774B
7736: 61 39       BHI    $7771
7738: 61 20       BHI    $775A
773A: 60 F3       BRA    $772F
773C: 60 CF       BRA    $770D
773E: 60 B4       BRA    $76F4
7740: 36 00       CMPA   ,?+
7742: 4D 02       CMPX   ,-?
7744: 23 00       SBCB   ,?+
7746: 04          FCB    $04
7747: 10 04       LDA    #$04
7749: 00          FCB    $00
774A: 04          FCB    $04
774B: 10 05       LDA    #$05
774D: 00          FCB    $00
774E: 04          FCB    $04
774F: 10 04       LDA    #$04
7751: 00          FCB    $00
7752: 05          FCB    $05
7753: 10 05       LDA    #$05
7755: 00          FCB    $00
7756: 05          FCB    $05
7757: 10 05       LDA    #$05
7759: 00          FCB    $00
775A: 05          FCB    $05
775B: 10 05       LDA    #$05
775D: 00          FCB    $00
775E: 05          FCB    $05
775F: 10 05       LDA    #$05
7761: 00          FCB    $00
7762: 04          FCB    $04
7763: 10 05       LDA    #$05
7765: 00          FCB    $00
7766: 05          FCB    $05
7767: 10 05       LDA    #$05
7769: 00          FCB    $00
776A: 05          FCB    $05
776B: 10 05       LDA    #$05
776D: 00          FCB    $00
776E: 06          FCB    $06
776F: 10 0E       LDA    #$0E
7771: 00          FCB    $00
7772: 0D 01       PUSHU  CC
7774: 02          FCB    $02
7775: 00          FCB    $00
7776: 03          FCB    $03
7777: 02          FCB    $02
7778: 04          FCB    $04
7779: 22 01       SBCA   ,?++
777B: 20 04       SBCA   #$04
777D: 00          FCB    $00
777E: 06          FCB    $06
777F: 20 03       SBCA   #$03
7781: 00          FCB    $00
7782: 05          FCB    $05
7783: 20 04       SBCA   #$04
7785: 00          FCB    $00
7786: 05          FCB    $05
7787: 20 05       SBCA   #$05
7789: 00          FCB    $00
778A: 04          FCB    $04
778B: 20 04       SBCA   #$04
778D: 00          FCB    $00
778E: 06          FCB    $06
778F: 20 13       SBCA   #$13
7791: 00          FCB    $00
7792: 0A 01       LEAU   ,?++
7794: 0B 09       LEAS   [,?++]
7796: 01          FCB    $01
7797: 08 01       LEAX   ,?++
7799: 00          FCB    $00
779A: 01          FCB    $01
779B: 02          FCB    $02
779C: 04          FCB    $04
779D: 06          FCB    $06
779E: 02          FCB    $02
779F: 16 02       ADDA   ,-?
77A1: 12 01       LDA    ,?++
77A3: 10 05       LDA    #$05
77A5: 00          FCB    $00
77A6: 04          FCB    $04
77A7: 10 10       LDA    #$10
77A9: 00          FCB    $00
77AA: 14 01       ADDA   #$01
77AC: 01          FCB    $01
77AD: 00          FCB    $00
77AE: 01          FCB    $01
77AF: 04          FCB    $04
77B0: 03          FCB    $03
77B1: 06          FCB    $06
77B2: 06          FCB    $06
77B3: 02          FCB    $02
77B4: 04          FCB    $04
77B5: 10 04       LDA    #$04
77B7: 00          FCB    $00
77B8: 05          FCB    $05
77B9: 10 04       LDA    #$04
77BB: 00          FCB    $00
77BC: 04          FCB    $04
77BD: 10 05       LDA    #$05
77BF: 00          FCB    $00
77C0: 05          FCB    $05
77C1: 10 04       LDA    #$04
77C3: 00          FCB    $00
77C4: 05          FCB    $05
77C5: 10 05       LDA    #$05
77C7: 00          FCB    $00
77C8: 05          FCB    $05
77C9: 10 04       LDA    #$04
77CB: 00          FCB    $00
77CC: 05          FCB    $05
77CD: 10 05       LDA    #$05
77CF: 00          FCB    $00
77D0: 05          FCB    $05
77D1: 10 04       LDA    #$04
77D3: 00          FCB    $00
77D4: 07          FCB    $07
77D5: 10 0F       LDA    #$0F
77D7: 00          FCB    $00
77D8: 31 02       ORB    #$02
77DA: 05          FCB    $05
77DB: 12 03       LDA    ,--?
77DD: 10 07       LDA    #$07
77DF: 00          FCB    $00
77E0: 30 04       ORA    #$04
77E2: 28 06       BITA   #$06
77E4: 0D 04       PUSHU  B
77E6: 02          FCB    $02
77E7: 05          FCB    $05
77E8: 0D 01       PUSHU  CC
77EA: 21 00       SBCB   #$00
77EC: 18 10       ADCA   #$10
77EE: 02          FCB    $02
77EF: 00          FCB    $00
77F0: 20 01       SBCA   #$01
77F2: 06          FCB    $06
77F3: 21 03       SBCB   #$03
77F5: 01          FCB    $01
77F6: 05          FCB    $05
77F7: 21 04       SBCB   #$04
77F9: 01          FCB    $01
77FA: 05          FCB    $05
77FB: 21 08       SBCB   #$08
77FD: 01          FCB    $01
77FE: 1A 00       ADCA   ,?+
7800: 08 02       LEAX   ,-?
7802: 11 00       LDB    #$00
7804: 0F 02       PULLU  A
7806: 02          FCB    $02
7807: 32 02       ORA    ,-?
7809: 30 01       ORA    #$01
780B: 20 24       SBCA   #$24
780D: 00          FCB    $00
780E: 4D 02       CMPX   ,-?
7810: 03          FCB    $03
7811: 22 01       SBCA   ,?++
7813: 20 05       SBCA   #$05
7815: 00          FCB    $00
7816: 04          FCB    $04
7817: 20 04       SBCA   #$04
7819: 00          FCB    $00
781A: 04          FCB    $04
781B: 20 04       SBCA   #$04
781D: 00          FCB    $00
781E: 05          FCB    $05
781F: 20 03       SBCA   #$03
7821: 00          FCB    $00
7822: 05          FCB    $05
7823: 20 04       SBCA   #$04
7825: 00          FCB    $00
7826: 04          FCB    $04
7827: 20 04       SBCA   #$04
7829: 00          FCB    $00
782A: 04          FCB    $04
782B: 20 04       SBCA   #$04
782D: 00          FCB    $00
782E: 05          FCB    $05
782F: 20 04       SBCA   #$04
7831: 00          FCB    $00
7832: 05          FCB    $05
7833: 20 0E       SBCA   #$0E
7835: 00          FCB    $00
7836: 27 01       ANDB   ,?++
7838: 01          FCB    $01
7839: 00          FCB    $00
783A: 01          FCB    $01
783B: 02          FCB    $02
783C: 04          FCB    $04
783D: 12 08       LDA    [,?+]
783F: 10 0D       LDA    #$0D
7841: 00          FCB    $00
7842: 05          FCB    $05
7843: 02          FCB    $02
7844: 56 0A 3B    SUBD   #$0A3B
7847: 02          FCB    $02
7848: 02          FCB    $02
7849: 12 10       LDA    ,?+
784B: 10 06       LDA    #$06
784D: 00          FCB    $00
784E: 02          FCB    $02
784F: 01          FCB    $01
7850: 3B 09       STB    [,?++]
7852: 05          FCB    $05
7853: 49 05 09 04 LDS    #$0904,?
7857: 49 04 09    LDS    #$09,?
785A: 05          FCB    $05
785B: 49 04 09    LDS    #$09,?
785E: 05          FCB    $05
785F: 49 04 09    LDS    #$09,?
7862: 06          FCB    $06
7863: 49 03       LDS    ,--?
7865: 09 06       LEAY   ,?
7867: 49 04 09    LDS    #$09,?
786A: 05          FCB    $05
786B: 49 04 09    LDS    #$09,?
786E: 05          FCB    $05
786F: 49 05 09 07 LDS    #$0907,?
7873: 49 0B       LDS    [,--?]
7875: 09 0A       LEAY   [,-?]
7877: 01          FCB    $01
7878: 01          FCB    $01
7879: 00          FCB    $00
787A: 03          FCB    $03
787B: 04          FCB    $04
787C: 04          FCB    $04
787D: 02          FCB    $02
787E: 03          FCB    $03
787F: 22 01       SBCA   ,?++
7881: 20 04       SBCA   #$04
7883: 00          FCB    $00
7884: 04          FCB    $04
7885: 20 04       SBCA   #$04
7887: 00          FCB    $00
7888: 05          FCB    $05
7889: 20 04       SBCA   #$04
788B: 00          FCB    $00
788C: 05          FCB    $05
788D: 20 04       SBCA   #$04
788F: 00          FCB    $00
7890: 04          FCB    $04
7891: 20 04       SBCA   #$04
7893: 00          FCB    $00
7894: 06          FCB    $06
7895: 20 02       SBCA   #$02
7897: 00          FCB    $00
7898: 07          FCB    $07
7899: 20 02       SBCA   #$02
789B: 00          FCB    $00
789C: 06          FCB    $06
789D: 20 11       SBCA   #$11
789F: 00          FCB    $00
78A0: 35 02       CMPB   #$02
78A2: 04          FCB    $04
78A3: 12 05 10 14 LDA    #$1014,?
78A7: 00          FCB    $00
78A8: 25 02       ANDB   #$02
78AA: 1B 00       ADCB   ,?+
78AC: 11 01       LDB    #$01
78AE: 01          FCB    $01
78AF: 00          FCB    $00
78B0: 03          FCB    $03
78B1: 02          FCB    $02
78B2: 05          FCB    $05
78B3: 12 06       LDA    ,?
78B5: 00          FCB    $00
78B6: 03          FCB    $03
78B7: 10 09       LDA    #$09
78B9: 00          FCB    $00
78BA: 01          FCB    $01
78BB: 01          FCB    $01
78BC: 0E 05       PULLS  CC,B
78BE: 04          FCB    $04
78BF: 04          FCB    $04
78C0: 07          FCB    $07
78C1: 06          FCB    $06
78C2: 11 02       LDB    #$02
78C4: 0F 0A       PULLU  A,DP
78C6: 02          FCB    $02
78C7: 1A 02       ADCA   ,-?
78C9: 18 08       ADCA   #$08
78CB: 10 0B       LDA    #$0B
78CD: 00          FCB    $00
78CE: 0B 01       LEAS   ,?++
78D0: 01          FCB    $01
78D1: 00          FCB    $00
78D2: 02          FCB    $02
78D3: 04          FCB    $04
78D4: 01          FCB    $01
78D5: 06          FCB    $06
78D6: 15 02       ADDB   #$02
78D8: 04          FCB    $04
78D9: 12 0C 10    LDA    [#$10,?]
78DC: 0D 00       PUSHU  
78DE: 01          FCB    $01
78DF: 04          FCB    $04
78E0: 0F 05       PULLU  CC,B
78E2: 06          FCB    $06
78E3: 01          FCB    $01
78E4: 0E 00       PULLS  
78E6: 0A 02       LEAU   ,-?
78E8: 0E 0A       PULLS  A,DP
78EA: 0C 02       PUSHS  A
78EC: 0C 12       PUSHS  X,A
78EE: 06          FCB    $06
78EF: 10 0A       LDA    #$0A
78F1: 00          FCB    $00
78F2: 14 01       ADDA   #$01
78F4: 16 09       ADDA   [,?++]
78F6: 01          FCB    $01
78F7: 08 0E       LEAX   [,?]
78F9: 00          FCB    $00
78FA: 05          FCB    $05
78FB: 04          FCB    $04
78FC: 04          FCB    $04
78FD: 06          FCB    $06
78FE: 04          FCB    $04
78FF: 02          FCB    $02
7900: 0E 0A       PULLS  A,DP
7902: 05          FCB    $05
7903: 02          FCB    $02
7904: 09 06       LEAY   ,?
7906: 0C 04       PUSHS  B
7908: 01          FCB    $01
7909: 06          FCB    $06
790A: 03          FCB    $03
790B: 16 01       ADDA   ,?++
790D: 12 01       LDA    ,?++
790F: 02          FCB    $02
7910: 02          FCB    $02
7911: 00          FCB    $00
7912: 05          FCB    $05
7913: 10 04       LDA    #$04
7915: 00          FCB    $00
7916: 05          FCB    $05
7917: 10 03       LDA    #$03
7919: 00          FCB    $00
791A: 05          FCB    $05
791B: 10 04       LDA    #$04
791D: 00          FCB    $00
791E: 06          FCB    $06
791F: 10 04       LDA    #$04
7921: 00          FCB    $00
7922: 05          FCB    $05
7923: 10 04       LDA    #$04
7925: 00          FCB    $00
7926: 05          FCB    $05
7927: 10 04       LDA    #$04
7929: 00          FCB    $00
792A: 06          FCB    $06
792B: 10 15       LDA    #$15
792D: 00          FCB    $00
792E: 0E 01       PULLS  CC
7930: 01          FCB    $01
7931: 05          FCB    $05
7932: 03          FCB    $03
7933: 04          FCB    $04
7934: 08 06       LEAX   ,?
7936: 03          FCB    $03
7937: 04          FCB    $04
7938: 05          FCB    $05
7939: 05          FCB    $05
793A: 11 01       LDB    #$01
793C: 04          FCB    $04
793D: 11 01       LDB    #$01
793F: 01          FCB    $01
7940: 03          FCB    $03
7941: 00          FCB    $00
7942: 05          FCB    $05
7943: 10 05       LDA    #$05
7945: 00          FCB    $00
7946: 04          FCB    $04
7947: 10 13       LDA    #$13
7949: 00          FCB    $00
794A: 08 01       LEAX   ,?++
794C: 05          FCB    $05
794D: 11 05       LDB    #$05
794F: 01          FCB    $01
7950: 05          FCB    $05
7951: 11 15       LDB    #$15
7953: 00          FCB    $00
7954: 17 01       ADDB   ,?++
7956: 06          FCB    $06
7957: 09 01       LEAY   ,?++
7959: 00          FCB    $00
795A: 04          FCB    $04
795B: 02          FCB    $02
795C: 03          FCB    $03
795D: 12 02       LDA    ,-?
795F: 10 05       LDA    #$05
7961: 00          FCB    $00
7962: 04          FCB    $04
7963: 10 05       LDA    #$05
7965: 00          FCB    $00
7966: 05          FCB    $05
7967: 10 04       LDA    #$04
7969: 00          FCB    $00
796A: 05          FCB    $05
796B: 10 04       LDA    #$04
796D: 00          FCB    $00
796E: 05          FCB    $05
796F: 10 04       LDA    #$04
7971: 00          FCB    $00
7972: 05          FCB    $05
7973: 10 05       LDA    #$05
7975: 00          FCB    $00
7976: 03          FCB    $03
7977: 10 13       LDA    #$13
7979: 00          FCB    $00
797A: 46 01 05    LDU    #$0105
797D: 21 04       SBCB   #$04
797F: 01          FCB    $01
7980: 05          FCB    $05
7981: 21 04       SBCB   #$04
7983: 01          FCB    $01
7984: 05          FCB    $05
7985: 21 03       SBCB   #$03
7987: 01          FCB    $01
7988: 05          FCB    $05
7989: 21 04       SBCB   #$04
798B: 01          FCB    $01
798C: 05          FCB    $05
798D: 21 04       SBCB   #$04
798F: 01          FCB    $01
7990: 05          FCB    $05
7991: 21 03       SBCB   #$03
7993: 01          FCB    $01
7994: 05          FCB    $05
7995: 21 04       SBCB   #$04
7997: 01          FCB    $01
7998: 06          FCB    $06
7999: 21 04       SBCB   #$04
799B: 01          FCB    $01
799C: 05          FCB    $05
799D: 21 03       SBCB   #$03
799F: 01          FCB    $01
79A0: 11 00       LDB    #$00
79A2: 22 09       SBCA   [,?++]
79A4: 01          FCB    $01
79A5: 19 01       ADCB   #$01
79A7: 11 09       LDB    #$09
79A9: 10 0C       LDA    #$0C
79AB: 00          FCB    $00
79AC: 08 04 0B    LEAX   #$0B,?
79AF: 00          FCB    $00
79B0: 09 10       LEAY   ,?+
79B2: 0A 00       LEAU   ,?+
79B4: 22 02       SBCA   ,-?
79B6: 05          FCB    $05
79B7: 12 04 02    LDA    #$02,?
79BA: 04          FCB    $04
79BB: 12 04 02    LDA    #$02,?
79BE: 05          FCB    $05
79BF: 12 03       LDA    ,--?
79C1: 02          FCB    $02
79C2: 06          FCB    $06
79C3: 12 04 02    LDA    #$02,?
79C6: 05          FCB    $05
79C7: 12 03       LDA    ,--?
79C9: 02          FCB    $02
79CA: 08 12       LEAX   ,-?
79CC: 9D          ASLB
79CD: 02          FCB    $02
79CE: 19 00       ADCB   #$00
79D0: 05          FCB    $05
79D1: 10 05       LDA    #$05
79D3: 00          FCB    $00
79D4: 04          FCB    $04
79D5: 10 04       LDA    #$04
79D7: 00          FCB    $00
79D8: 05          FCB    $05
79D9: 10 04       LDA    #$04
79DB: 00          FCB    $00
79DC: 05          FCB    $05
79DD: 10 05       LDA    #$05
79DF: 00          FCB    $00
79E0: 04          FCB    $04
79E1: 10 04       LDA    #$04
79E3: 00          FCB    $00
79E4: 07          FCB    $07
79E5: 10 0A       LDA    #$0A
79E7: 00          FCB    $00
79E8: 0D 02       PUSHU  A
79EA: 04          FCB    $04
79EB: 10 05       LDA    #$05
79ED: 00          FCB    $00
79EE: 05          FCB    $05
79EF: 10 05       LDA    #$05
79F1: 00          FCB    $00
79F2: 05          FCB    $05
79F3: 10 04       LDA    #$04
79F5: 00          FCB    $00
79F6: 05          FCB    $05
79F7: 10 06       LDA    #$06
79F9: 00          FCB    $00
79FA: 05          FCB    $05
79FB: 10 1E       LDA    #$1E
79FD: 00          FCB    $00
79FE: 16 04 01    ADDA   #$01,?
7A01: 00          FCB    $00
7A02: 02          FCB    $02
7A03: 10 17       LDA    #$17
7A05: 00          FCB    $00
7A06: 0A 08       LEAU   [,?+]
7A08: 03          FCB    $03
7A09: 00          FCB    $00
7A0A: 04          FCB    $04
7A0B: 10 03       LDA    #$03
7A0D: 00          FCB    $00
7A0E: 05          FCB    $05
7A0F: 10 04       LDA    #$04
7A11: 00          FCB    $00
7A12: 05          FCB    $05
7A13: 10 03       LDA    #$03
7A15: 00          FCB    $00
7A16: 06          FCB    $06
7A17: 10 04       LDA    #$04
7A19: 00          FCB    $00
7A1A: 05          FCB    $05
7A1B: 10 04       LDA    #$04
7A1D: 00          FCB    $00
7A1E: 04          FCB    $04
7A1F: 10 04       LDA    #$04
7A21: 00          FCB    $00
7A22: 05          FCB    $05
7A23: 10 15       LDA    #$15
7A25: 00          FCB    $00
7A26: 28 02       BITA   #$02
7A28: 03          FCB    $03
7A29: 12 06       LDA    ,?
7A2B: 10 21       LDA    #$21
7A2D: 00          FCB    $00
7A2E: 0C 10       PUSHS  X
7A30: 13 00       LDB    ,?+
7A32: 06          FCB    $06
7A33: 10 04       LDA    #$04
7A35: 00          FCB    $00
7A36: 04          FCB    $04
7A37: 10 05       LDA    #$05
7A39: 00          FCB    $00
7A3A: 05          FCB    $05
7A3B: 10 01       LDA    #$01
7A3D: 00          FCB    $00
7A3E: FE          FCB    $FE
7A3F: 00          FCB    $00
7A40: FF          FCB    $FF
7A41: 00          FCB    $00
7A42: FF          FCB    $FF
7A43: 00          FCB    $00
7A44: FF          FCB    $FF
7A45: 00          FCB    $00
7A46: FF          FCB    $FF
7A47: 00          FCB    $00
7A48: FF          FCB    $FF
7A49: 00          FCB    $00
7A4A: FF          FCB    $FF
7A4B: 00          FCB    $00
7A4C: FF          FCB    $FF
7A4D: 00          FCB    $00
7A4E: FF          FCB    $FF
7A4F: 00          FCB    $00
7A50: FF          FCB    $FF
7A51: 00          FCB    $00
7A52: FF          FCB    $FF
7A53: 00          FCB    $00
7A54: FF          FCB    $FF
7A55: 00          FCB    $00
7A56: FF          FCB    $FF
7A57: 00          FCB    $00
7A58: 8A          INCB
7A59: 00          FCB    $00
7A5A: 2B 00       BITB   ,?+
7A5C: 45 02       LDY    ,-?
7A5E: 0B 32       LEAS   ,-Y
7A60: 20 02       SBCA   #$02
7A62: 38 00       SETLN  #$00
7A64: 13 08       LDB    [,?+]
7A66: 1D 00       SUBB   #$00
7A68: 25 02       ANDB   #$02
7A6A: 0B 00       LEAS   ,?+
7A6C: 08 10       LEAX   ,?+
7A6E: 13 00       LDB    ,?+
7A70: 06          FCB    $06
7A71: 10 04       LDA    #$04
7A73: 00          FCB    $00
7A74: 04          FCB    $04
7A75: 10 05       LDA    #$05
7A77: 00          FCB    $00
7A78: 04          FCB    $04
7A79: 10 04       LDA    #$04
7A7B: 00          FCB    $00
7A7C: 05          FCB    $05
7A7D: 10 03       LDA    #$03
7A7F: 00          FCB    $00
7A80: 05          FCB    $05
7A81: 10 04       LDA    #$04
7A83: 00          FCB    $00
7A84: 04          FCB    $04
7A85: 10 04       LDA    #$04
7A87: 00          FCB    $00
7A88: 04          FCB    $04
7A89: 10 05       LDA    #$05
7A8B: 00          FCB    $00
7A8C: 04          FCB    $04
7A8D: 10 05       LDA    #$05
7A8F: 00          FCB    $00
7A90: 04          FCB    $04
7A91: 10 04       LDA    #$04
7A93: 00          FCB    $00
7A94: 04          FCB    $04
7A95: 10 05       LDA    #$05
7A97: 00          FCB    $00
7A98: 04          FCB    $04
7A99: 10 04       LDA    #$04
7A9B: 00          FCB    $00
7A9C: 04          FCB    $04
7A9D: 10 05       LDA    #$05
7A9F: 00          FCB    $00
7AA0: 04          FCB    $04
7AA1: 10 04       LDA    #$04
7AA3: 00          FCB    $00
7AA4: 04          FCB    $04
7AA5: 10 05       LDA    #$05
7AA7: 00          FCB    $00
7AA8: 04          FCB    $04
7AA9: 10 04       LDA    #$04
7AAB: 00          FCB    $00
7AAC: 04          FCB    $04
7AAD: 10 04       LDA    #$04
7AAF: 00          FCB    $00
7AB0: 05          FCB    $05
7AB1: 10 04       LDA    #$04
7AB3: 00          FCB    $00
7AB4: 04          FCB    $04
7AB5: 10 04       LDA    #$04
7AB7: 00          FCB    $00
7AB8: 04          FCB    $04
7AB9: 10 05       LDA    #$05
7ABB: 00          FCB    $00
7ABC: 04          FCB    $04
7ABD: 10 05       LDA    #$05
7ABF: 00          FCB    $00
7AC0: 04          FCB    $04
7AC1: 10 05       LDA    #$05
7AC3: 00          FCB    $00
7AC4: 04          FCB    $04
7AC5: 10 05       LDA    #$05
7AC7: 00          FCB    $00
7AC8: 04          FCB    $04
7AC9: 10 05       LDA    #$05
7ACB: 00          FCB    $00
7ACC: 04          FCB    $04
7ACD: 10 04       LDA    #$04
7ACF: 00          FCB    $00
7AD0: 05          FCB    $05
7AD1: 10 04       LDA    #$04
7AD3: 00          FCB    $00
7AD4: 05          FCB    $05
7AD5: 10 14       LDA    #$14
7AD7: 00          FCB    $00
7AD8: 2B 01       BITB   ,?++
7ADA: 02          FCB    $02
7ADB: 00          FCB    $00
7ADC: 0C 02       PUSHS  A
7ADE: 01          FCB    $01
7ADF: 12 04 10    LDA    #$10,?
7AE2: 05          FCB    $05
7AE3: 00          FCB    $00
7AE4: 04          FCB    $04
7AE5: 10 05       LDA    #$05
7AE7: 00          FCB    $00
7AE8: 05          FCB    $05
7AE9: 10 04       LDA    #$04
7AEB: 00          FCB    $00
7AEC: 05          FCB    $05
7AED: 10 04       LDA    #$04
7AEF: 00          FCB    $00
7AF0: 04          FCB    $04
7AF1: 10 04       LDA    #$04
7AF3: 00          FCB    $00
7AF4: 05          FCB    $05
7AF5: 10 03       LDA    #$03
7AF7: 00          FCB    $00
7AF8: 08 10       LEAX   ,?+
7AFA: 13 00       LDB    ,?+
7AFC: 09 01       LEAY   ,?++
7AFE: 02          FCB    $02
7AFF: 00          FCB    $00
7B00: 04          FCB    $04
7B01: 02          FCB    $02
7B02: 05          FCB    $05
7B03: 12 05 02 04 LDA    #$0204,?
7B07: 12 04 02    LDA    #$02,?
7B0A: 05          FCB    $05
7B0B: 12 04 02    LDA    #$02,?
7B0E: 04          FCB    $04
7B0F: 12 04 02    LDA    #$02,?
7B12: 05          FCB    $05
7B13: 12 03       LDA    ,--?
7B15: 02          FCB    $02
7B16: 05          FCB    $05
7B17: 12 05 02 06 LDA    #$0206,?
7B1B: 12 10       LDA    ,?+
7B1D: 02          FCB    $02
7B1E: 0E 00       PULLS  
7B20: 7C 02 18    LBVS   $7D3B
7B23: 00          FCB    $00
7B24: 16 01       ADDA   ,?++
7B26: 1A 00       ADCA   ,?+
7B28: 27 02       ANDB   ,-?
7B2A: 07          FCB    $07
7B2B: 00          FCB    $00
7B2C: 12 01       LDA    ,?++
7B2E: 01          FCB    $01
7B2F: 11 0B       LDB    #$0B
7B31: 31 23       ORB    #$23
7B33: 01          FCB    $01
7B34: 14 00       ADDA   #$00
7B36: 2C 01       EORA   #$01
7B38: 05          FCB    $05
7B39: 21 02       SBCB   #$02
7B3B: 01          FCB    $01
7B3C: 03          FCB    $03
7B3D: 00          FCB    $00
7B3E: 04          FCB    $04
7B3F: 20 03       SBCA   #$03
7B41: 00          FCB    $00
7B42: 04          FCB    $04
7B43: 20 04       SBCA   #$04
7B45: 00          FCB    $00
7B46: 04          FCB    $04
7B47: 20 05       SBCA   #$05
7B49: 00          FCB    $00
7B4A: 04          FCB    $04
7B4B: 20 2D       SBCA   #$2D
7B4D: 00          FCB    $00
7B4E: 06          FCB    $06
7B4F: 10 13       LDA    #$13
7B51: 00          FCB    $00
7B52: E6          FCB    $E6
7B53: 02          FCB    $02
7B54: 1A 00       ADCA   ,?+
7B56: 20 01       SBCA   #$01
7B58: 04          FCB    $04
7B59: 00          FCB    $00
7B5A: 0B 02       LEAS   ,-?
7B5C: 02          FCB    $02
7B5D: 00          FCB    $00
7B5E: 0B 10       LEAS   ,?+
7B60: 12 00       LDA    ,?+
7B62: 3D 01       ORCC   #$01
7B64: 4C 00 21    CMPX   #$0021
7B67: 02          FCB    $02
7B68: 05          FCB    $05
7B69: 00          FCB    $00
7B6A: 0A 10       LEAU   ,?+
7B6C: 16 00       ADDA   ,?+
7B6E: 1B 01       ADCB   ,?++
7B70: 09 00       LEAY   ,?+
7B72: 17 01       ADDB   ,?++
7B74: 04          FCB    $04
7B75: 00          FCB    $00
7B76: 0A 02       LEAU   ,-?
7B78: 06          FCB    $06
7B79: 32 01       ORA    ,?++
7B7B: 22 26       SBCA   ,X
7B7D: 00          FCB    $00
7B7E: 04          FCB    $04
7B7F: 10 06       LDA    #$06
7B81: 00          FCB    $00
7B82: 04          FCB    $04
7B83: 10 05       LDA    #$05
7B85: 00          FCB    $00
7B86: 04          FCB    $04
7B87: 10 04       LDA    #$04
7B89: 00          FCB    $00
7B8A: 05          FCB    $05
7B8B: 10 04       LDA    #$04
7B8D: 00          FCB    $00
7B8E: 04          FCB    $04
7B8F: 10 05       LDA    #$05
7B91: 00          FCB    $00
7B92: 04          FCB    $04
7B93: 10 05       LDA    #$05
7B95: 00          FCB    $00
7B96: 04          FCB    $04
7B97: 10 04       LDA    #$04
7B99: 00          FCB    $00
7B9A: 04          FCB    $04
7B9B: 10 04       LDA    #$04
7B9D: 00          FCB    $00
7B9E: 04          FCB    $04
7B9F: 10 05       LDA    #$05
7BA1: 00          FCB    $00
7BA2: 04          FCB    $04
7BA3: 10 04       LDA    #$04
7BA5: 00          FCB    $00
7BA6: 05          FCB    $05
7BA7: 10 04       LDA    #$04
7BA9: 00          FCB    $00
7BAA: 05          FCB    $05
7BAB: 10 16       LDA    #$16
7BAD: 00          FCB    $00
7BAE: 05          FCB    $05
7BAF: 02          FCB    $02
7BB0: 06          FCB    $06
7BB1: 12 05 02 05 LDA    #$0205,?
7BB5: 12 05 02 05 LDA    #$0205,?
7BB9: 12 04 02    LDA    #$02,?
7BBC: 05          FCB    $05
7BBD: 12 04 02    LDA    #$02,?
7BC0: 06          FCB    $06
7BC1: 12 05 02 07 LDA    #$0207,?
7BC5: 12 03       LDA    ,--?
7BC7: 02          FCB    $02
7BC8: 06          FCB    $06
7BC9: 12 03       LDA    ,--?
7BCB: 02          FCB    $02
7BCC: 05          FCB    $05
7BCD: 12 05 02 04 LDA    #$0204,?
7BD1: 12 04 02    LDA    #$02,?
7BD4: 05          FCB    $05
7BD5: 12 04 02    LDA    #$02,?
7BD8: 05          FCB    $05
7BD9: 12 07 02 01 LDA    $0201
7BDD: 12 05 02 0E LDA    #$020E,?
7BE1: 00          FCB    $00
7BE2: 0D 01       PUSHU  CC
7BE4: 24 00       ANDA   #$00
7BE6: 08 10       LEAX   ,?+
7BE8: 0A 00       LEAU   ,?+
7BEA: 5F          FCB    $5F
7BEB: 02          FCB    $02
7BEC: 1B 00       ADCB   ,?+
7BEE: 22 01       SBCA   ,?++
7BF0: 09 11       LEAY   ,?++
7BF2: 06          FCB    $06
7BF3: 01          FCB    $01
7BF4: 05          FCB    $05
7BF5: 11 05       LDB    #$05
7BF7: 01          FCB    $01
7BF8: 05          FCB    $05
7BF9: 11 05       LDB    #$05
7BFB: 01          FCB    $01
7BFC: 05          FCB    $05
7BFD: 11 04       LDB    #$04
7BFF: 01          FCB    $01
7C00: 05          FCB    $05
7C01: 11 04       LDB    #$04
7C03: 01          FCB    $01
7C04: 05          FCB    $05
7C05: 11 03       LDB    #$03
7C07: 01          FCB    $01
7C08: 08 11       LEAX   ,?++
7C0A: 75 01       BMI    $7C0D
7C0C: 0D 09       PUSHU  DP,CC
7C0E: 07          FCB    $07
7C0F: 39 0B       SETLN  [,--?]
7C11: 09 23       LEAY   ,--X
7C13: 01          FCB    $01
7C14: 03          FCB    $03
7C15: 00          FCB    $00
7C16: 05          FCB    $05
7C17: 02          FCB    $02
7C18: 05          FCB    $05
7C19: 12 05 02 05 LDA    #$0205,?
7C1D: 12 05 02 04 LDA    #$0204,?
7C21: 12 05 02 04 LDA    #$0204,?
7C25: 12 05 02 04 LDA    #$0204,?
7C29: 12 04 02    LDA    #$02,?
7C2C: 04          FCB    $04
7C2D: 12 05 02 04 LDA    #$0204,?
7C31: 12 05 02 05 LDA    #$0205,?
7C35: 12 0A       LDA    [,-?]
7C37: 02          FCB    $02
7C38: 0D 00       PUSHU  
7C3A: 02          FCB    $02
7C3B: 01          FCB    $01
7C3C: 24 05       ANDA   #$05
7C3E: 01          FCB    $01
7C3F: 04          FCB    $04
7C40: 01          FCB    $01
7C41: 00          FCB    $00
7C42: 08 02       LEAX   ,-?
7C44: 06          FCB    $06
7C45: 32 08       ORA    [,?+]
7C47: 02          FCB    $02
7C48: 2A 00       BITA   ,?+
7C4A: 26 02       ANDA   ,-?
7C4C: 05          FCB    $05
7C4D: 22 04 00    SBCA   #$00,?
7C50: 04          FCB    $04
7C51: 20 04       SBCA   #$04
7C53: 00          FCB    $00
7C54: 05          FCB    $05
7C55: 20 03       SBCA   #$03
7C57: 00          FCB    $00
7C58: 04          FCB    $04
7C59: 20 04       SBCA   #$04
7C5B: 00          FCB    $00
7C5C: 05          FCB    $05
7C5D: 20 16       SBCA   #$16
7C5F: 00          FCB    $00
7C60: 3A 01       STA    ,?++
7C62: 04          FCB    $04
7C63: 00          FCB    $00
7C64: 16 02       ADDA   ,-?
7C66: 24 00       ANDA   #$00
7C68: 12 08       LDA    [,?+]
7C6A: 0F 09       PULLU  CC,DP
7C6C: 03          FCB    $03
7C6D: 01          FCB    $01
7C6E: 02          FCB    $02
7C6F: 00          FCB    $00
7C70: 02          FCB    $02
7C71: 02          FCB    $02
7C72: 06          FCB    $06
7C73: 32 01       ORA    ,?++
7C75: 22 26       SBCA   ,X
7C77: 02          FCB    $02
7C78: 0F 00       PULLU  
7C7A: 2A 02       BITA   ,-?
7C7C: 05          FCB    $05
7C7D: 22 03       SBCA   ,--?
7C7F: 02          FCB    $02
7C80: 04          FCB    $04
7C81: 20 04       SBCA   #$04
7C83: 00          FCB    $00
7C84: 04          FCB    $04
7C85: 20 04       SBCA   #$04
7C87: 00          FCB    $00
7C88: 03          FCB    $03
7C89: 20 04       SBCA   #$04
7C8B: 00          FCB    $00
7C8C: 04          FCB    $04
7C8D: 20 04       SBCA   #$04
7C8F: 00          FCB    $00
7C90: 03          FCB    $03
7C91: 20 04       SBCA   #$04
7C93: 00          FCB    $00
7C94: 03          FCB    $03
7C95: 20 04       SBCA   #$04
7C97: 00          FCB    $00
7C98: 04          FCB    $04
7C99: 20 04       SBCA   #$04
7C9B: 00          FCB    $00
7C9C: 04          FCB    $04
7C9D: 20 03       SBCA   #$03
7C9F: 00          FCB    $00
7CA0: 04          FCB    $04
7CA1: 20 04       SBCA   #$04
7CA3: 00          FCB    $00
7CA4: 04          FCB    $04
7CA5: 20 04       SBCA   #$04
7CA7: 00          FCB    $00
7CA8: 03          FCB    $03
7CA9: 20 04       SBCA   #$04
7CAB: 00          FCB    $00
7CAC: 04          FCB    $04
7CAD: 20 04       SBCA   #$04
7CAF: 00          FCB    $00
7CB0: 05          FCB    $05
7CB1: 20 0D       SBCA   #$0D
7CB3: 00          FCB    $00
7CB4: 03          FCB    $03
7CB5: 10 05       LDA    #$05
7CB7: 00          FCB    $00
7CB8: 05          FCB    $05
7CB9: 10 05       LDA    #$05
7CBB: 00          FCB    $00
7CBC: 04          FCB    $04
7CBD: 10 04       LDA    #$04
7CBF: 00          FCB    $00
7CC0: 04          FCB    $04
7CC1: 10 05       LDA    #$05
7CC3: 00          FCB    $00
7CC4: 04          FCB    $04
7CC5: 10 05       LDA    #$05
7CC7: 00          FCB    $00
7CC8: 04          FCB    $04
7CC9: 10 05       LDA    #$05
7CCB: 00          FCB    $00
7CCC: 03          FCB    $03
7CCD: 10 06       LDA    #$06
7CCF: 00          FCB    $00
7CD0: 04          FCB    $04
7CD1: 10 23       LDA    #$23
7CD3: 00          FCB    $00
7CD4: 07          FCB    $07
7CD5: 10 04       LDA    #$04
7CD7: 00          FCB    $00
7CD8: 05          FCB    $05
7CD9: 10 06       LDA    #$06
7CDB: 00          FCB    $00
7CDC: 06          FCB    $06
7CDD: 10 0E       LDA    #$0E
7CDF: 00          FCB    $00
7CE0: 0E 01       PULLS  CC
7CE2: 06          FCB    $06
7CE3: 11 05       LDB    #$05
7CE5: 01          FCB    $01
7CE6: 04          FCB    $04
7CE7: 11 05       LDB    #$05
7CE9: 01          FCB    $01
7CEA: 04          FCB    $04
7CEB: 11 06       LDB    #$06
7CED: 01          FCB    $01
7CEE: 03          FCB    $03
7CEF: 11 06       LDB    #$06
7CF1: 01          FCB    $01
7CF2: 01          FCB    $01
7CF3: 11 01       LDB    #$01
7CF5: 31 03       ORB    #$03
7CF7: 11 24       LDB    #$24
7CF9: 01          FCB    $01
7CFA: 05          FCB    $05
7CFB: 11 06       LDB    #$06
7CFD: 01          FCB    $01
7CFE: 06          FCB    $06
7CFF: 11 04       LDB    #$04
7D01: 01          FCB    $01
7D02: 7D 00 05    LBMI   $7D0A
7D05: 80          CLRA
7D06: 23 00       SBCB   ,?+
7D08: 0A 02       LEAU   ,-?
7D0A: 21 06       SBCB   #$06
7D0C: 1F 02       SUBB   ,-?
7D0E: 33 00       ORB    ,?+
7D10: 01          FCB    $01
7D11: 20 05       SBCA   #$05
7D13: 30 2C       ORA    #$2C
7D15: 00          FCB    $00
7D16: 05          FCB    $05
7D17: 20 04       SBCA   #$04
7D19: 00          FCB    $00
7D1A: 04          FCB    $04
7D1B: 20 04       SBCA   #$04
7D1D: 00          FCB    $00
7D1E: 05          FCB    $05
7D1F: 20 04       SBCA   #$04
7D21: 00          FCB    $00
7D22: 04          FCB    $04
7D23: 20 04       SBCA   #$04
7D25: 00          FCB    $00
7D26: 04          FCB    $04
7D27: 20 05       SBCA   #$05
7D29: 00          FCB    $00
7D2A: 04          FCB    $04
7D2B: 20 0C       SBCA   #$0C
7D2D: 00          FCB    $00
7D2E: 28 01       BITA   #$01
7D30: 02          FCB    $02
7D31: 00          FCB    $00
7D32: 04          FCB    $04
7D33: 02          FCB    $02
7D34: 0C 00       PUSHS  
7D36: 14 01       ADDA   #$01
7D38: 15 00       ADDB   #$00
7D3A: 19 02       ADCB   #$02
7D3C: 19 00       ADCB   #$00
7D3E: 32 02       ORA    ,-?
7D40: 03          FCB    $03
7D41: 12 01       LDA    ,?++
7D43: 10 06       LDA    #$06
7D45: 00          FCB    $00
7D46: 04          FCB    $04
7D47: 10 06       LDA    #$06
7D49: 00          FCB    $00
7D4A: 04          FCB    $04
7D4B: 10 04       LDA    #$04
7D4D: 00          FCB    $00
7D4E: 05          FCB    $05
7D4F: 10 04       LDA    #$04
7D51: 00          FCB    $00
7D52: 05          FCB    $05
7D53: 10 05       LDA    #$05
7D55: 00          FCB    $00
7D56: 04          FCB    $04
7D57: 10 05       LDA    #$05
7D59: 00          FCB    $00
7D5A: 05          FCB    $05
7D5B: 10 0B       LDA    #$0B
7D5D: 00          FCB    $00
7D5E: 07          FCB    $07
7D5F: 01          FCB    $01
7D60: 02          FCB    $02
7D61: 00          FCB    $00
7D62: 02          FCB    $02
7D63: 02          FCB    $02
7D64: 05          FCB    $05
7D65: 22 03       SBCA   ,--?
7D67: 02          FCB    $02
7D68: 02          FCB    $02
7D69: 22 03       SBCA   ,--?
7D6B: 20 04       SBCA   #$04
7D6D: 00          FCB    $00
7D6E: 05          FCB    $05
7D6F: 20 04       SBCA   #$04
7D71: 00          FCB    $00
7D72: 04          FCB    $04
7D73: 20 05       SBCA   #$05
7D75: 00          FCB    $00
7D76: 04          FCB    $04
7D77: 20 04       SBCA   #$04
7D79: 00          FCB    $00
7D7A: 05          FCB    $05
7D7B: 20 03       SBCA   #$03
7D7D: 00          FCB    $00
7D7E: 06          FCB    $06
7D7F: 20 16       SBCA   #$16
7D81: 00          FCB    $00
7D82: 25 02       ANDB   #$02
7D84: 07          FCB    $07
7D85: 12 04 10    LDA    #$10,?
7D88: 0D 00       PUSHU  
7D8A: 02          FCB    $02
7D8B: 02          FCB    $02
7D8C: 25 0A       ANDB   #$0A
7D8E: 46 02 01    LDU    #$0201
7D91: 12 0C 10    LDA    [#$10,?]
7D94: 0E 00       PULLS  
7D96: 27 02       ANDB   ,-?
7D98: 01          FCB    $01
7D99: 22 03       SBCA   ,--?
7D9B: 20 04       SBCA   #$04
7D9D: 00          FCB    $00
7D9E: 04          FCB    $04
7D9F: 20 04       SBCA   #$04
7DA1: 00          FCB    $00
7DA2: 05          FCB    $05
7DA3: 20 03       SBCA   #$03
7DA5: 00          FCB    $00
7DA6: 04          FCB    $04
7DA7: 20 04       SBCA   #$04
7DA9: 00          FCB    $00
7DAA: 04          FCB    $04
7DAB: 20 04       SBCA   #$04
7DAD: 00          FCB    $00
7DAE: 04          FCB    $04
7DAF: 20 04       SBCA   #$04
7DB1: 00          FCB    $00
7DB2: 04          FCB    $04
7DB3: 20 05       SBCA   #$05
7DB5: 00          FCB    $00
7DB6: 04          FCB    $04
7DB7: 20 04       SBCA   #$04
7DB9: 00          FCB    $00
7DBA: 04          FCB    $04
7DBB: 20 04       SBCA   #$04
7DBD: 00          FCB    $00
7DBE: 04          FCB    $04
7DBF: 20 04       SBCA   #$04
7DC1: 00          FCB    $00
7DC2: 04          FCB    $04
7DC3: 20 04       SBCA   #$04
7DC5: 00          FCB    $00
7DC6: 06          FCB    $06
7DC7: 20 35       SBCA   #$35
7DC9: 00          FCB    $00
7DCA: 09 10       LEAY   ,?+
7DCC: 11 00       LDB    #$00
7DCE: 23 02       SBCB   ,-?
7DD0: 07          FCB    $07
7DD1: 00          FCB    $00
7DD2: 2E 01       EORA   ,?++
7DD4: 0A 00       LEAU   ,?+
7DD6: 1E 02       SUBA   ,-?
7DD8: 1C 00       SUBA   #$00
7DDA: 32 02       ORA    ,-?
7DDC: 2A 00       BITA   ,?+
7DDE: 15 10       ADDB   #$10
7DE0: 08 00       LEAX   ,?+
7DE2: 06          FCB    $06
7DE3: 01          FCB    $01
7DE4: 0B 00       LEAS   ,?+
7DE6: 30 02       ORA    #$02
7DE8: 01          FCB    $01
7DE9: 22 03       SBCA   ,--?
7DEB: 20 04       SBCA   #$04
7DED: 00          FCB    $00
7DEE: 05          FCB    $05
7DEF: 20 03       SBCA   #$03
7DF1: 00          FCB    $00
7DF2: 05          FCB    $05
7DF3: 20 0A       SBCA   #$0A
7DF5: 00          FCB    $00
7DF6: 04          FCB    $04
7DF7: 40 03 00    LDD    #$0300
7DFA: 04          FCB    $04
7DFB: 01          FCB    $01
7DFC: 05          FCB    $05
7DFD: 41 02       LDD    ,-?
7DFF: 01          FCB    $01
7E00: 06          FCB    $06
7E01: 41 04 01    LDD    #$01,?
7E04: 06          FCB    $06
7E05: 41 05 01 03 LDD    #$0103,?
7E09: 41 04 01    LDD    #$01,?
7E0C: 0F 00       PULLU  
7E0E: 2D 01       EORB   #$01
7E10: 04          FCB    $04
7E11: 41 04 01    LDD    #$01,?
7E14: 05          FCB    $05
7E15: 41 04 01    LDD    #$01,?
7E18: 06          FCB    $06
7E19: 41 04 01    LDD    #$01,?
7E1C: 05          FCB    $05
7E1D: 41 04 01    LDD    #$01,?
7E20: 06          FCB    $06
7E21: 41 03       LDD    ,--?
7E23: 01          FCB    $01
7E24: 06          FCB    $06
7E25: 41 05 01 05 LDD    #$0105,?
7E29: 41 04 01    LDD    #$01,?
7E2C: 08 41       LEAX   ,?++
7E2E: 2D 01       EORB   #$01
7E30: 02          FCB    $02
7E31: 00          FCB    $00
7E32: 07          FCB    $07
7E33: 02          FCB    $02
7E34: 20 00       SBCA   #$00
7E36: 03          FCB    $03
7E37: 04          FCB    $04
7E38: 06          FCB    $06
7E39: 02          FCB    $02
7E3A: 01          FCB    $01
7E3B: 08 0A       LEAX   [,-?]
7E3D: 00          FCB    $00
7E3E: 0E 10       PULLS  X
7E40: 1B 00       ADCB   ,?+
7E42: 04          FCB    $04
7E43: 10 05       LDA    #$05
7E45: 00          FCB    $00
7E46: 04          FCB    $04
7E47: 10 0F       LDA    #$0F
7E49: 00          FCB    $00
7E4A: 08 02       LEAX   ,-?
7E4C: 01          FCB    $01
7E4D: 00          FCB    $00
7E4E: 05          FCB    $05
7E4F: 10 04       LDA    #$04
7E51: 00          FCB    $00
7E52: 05          FCB    $05
7E53: 10 0B       LDA    #$0B
7E55: 00          FCB    $00
7E56: 1D 02       SUBB   #$02
7E58: 24 00       ANDA   #$00
7E5A: 0D 01       PUSHU  CC
7E5C: 01          FCB    $01
7E5D: 00          FCB    $00
7E5E: 0B 04 01    LEAS   #$01,?
7E61: 06          FCB    $06
7E62: 07          FCB    $07
7E63: 02          FCB    $02
7E64: 04          FCB    $04
7E65: 12 04 02    LDA    #$02,?
7E68: 05          FCB    $05
7E69: 12 03       LDA    ,--?
7E6B: 02          FCB    $02
7E6C: 06          FCB    $06
7E6D: 12 0A       LDA    [,-?]
7E6F: 00          FCB    $00
7E70: 05          FCB    $05
7E71: 10 06       LDA    #$06
7E73: 00          FCB    $00
7E74: 04          FCB    $04
7E75: 10 05       LDA    #$05
7E77: 00          FCB    $00
7E78: 04          FCB    $04
7E79: 10 06       LDA    #$06
7E7B: 00          FCB    $00
7E7C: 05          FCB    $05
7E7D: 10 08       LDA    #$08
7E7F: 00          FCB    $00
7E80: 05          FCB    $05
7E81: 10 05       LDA    #$05
7E83: 00          FCB    $00
7E84: 04          FCB    $04
7E85: 10 06       LDA    #$06
7E87: 00          FCB    $00
7E88: 04          FCB    $04
7E89: 10 05       LDA    #$05
7E8B: 00          FCB    $00
7E8C: 05          FCB    $05
7E8D: 10 05       LDA    #$05
7E8F: 00          FCB    $00
7E90: 05          FCB    $05
7E91: 10 10       LDA    #$10
7E93: 00          FCB    $00
7E94: 04          FCB    $04
7E95: 10 05       LDA    #$05
7E97: 00          FCB    $00
7E98: 05          FCB    $05
7E99: 10 04       LDA    #$04
7E9B: 00          FCB    $00
7E9C: 06          FCB    $06
7E9D: 10 05       LDA    #$05
7E9F: 00          FCB    $00
7EA0: 22 08       SBCA   [,?+]
7EA2: 0D 09       PUSHU  DP,CC
7EA4: 12 01       LDA    ,?++
7EA6: 10 00       LDA    #$00
7EA8: 04          FCB    $04
7EA9: 40 05 00    LDD    #$0500
7EAC: 04          FCB    $04
7EAD: 40 10 00    LDD    #$1000
7EB0: 02          FCB    $02
7EB1: 02          FCB    $02
7EB2: 18 0A       ADCA   #$0A
7EB4: 0C 02       PUSHS  A
7EB6: 08 06       LEAX   ,?
7EB8: 3D 02       ORCC   #$02
7EBA: 01          FCB    $01
7EBB: 42 03 4A    LDX    #$034A
7EBE: 04          FCB    $04
7EBF: 0A 04 4A    LEAU   #$4A,?
7EC2: 05          FCB    $05
7EC3: 0A 05 4A 03 LEAU   #$4A03,?
7EC7: 0A 06       LEAU   ,?
7EC9: 4A 05 0A    CMPD   #$050A
7ECC: 05          FCB    $05
7ECD: 4A 05 0A    CMPD   #$050A
7ED0: 06          FCB    $06
7ED1: 4A 04 0A    CMPD   #$040A
7ED4: 06          FCB    $06
7ED5: 4A 04 0A    CMPD   #$040A
7ED8: 06          FCB    $06
7ED9: 4A 04 0A    CMPD   #$040A
7EDC: 08 4A       LEAX   [,-?]
7EDE: 0D 0A       PUSHU  DP,A
7EE0: 04          FCB    $04
7EE1: 4A 06 0A    CMPD   #$060A
7EE4: 05          FCB    $05
7EE5: 4A 05 0A    CMPD   #$050A
7EE8: 06          FCB    $06
7EE9: 4A 05 0A    CMPD   #$050A
7EEC: 06          FCB    $06
7EED: 4A 03 0A    CMPD   #$030A
7EF0: 01          FCB    $01
7EF1: 02          FCB    $02
7EF2: 09 00       LEAY   ,?+
7EF4: 3E 01       EXG    B,A
7EF6: 09 00       LEAY   ,?+
7EF8: 0C 02       PUSHS  A
7EFA: 02          FCB    $02
7EFB: 00          FCB    $00
7EFC: 06          FCB    $06
7EFD: 01          FCB    $01
7EFE: 05          FCB    $05
7EFF: 41 04 01    LDD    #$01,?
7F02: 05          FCB    $05
7F03: 41 04 01    LDD    #$01,?
7F06: 05          FCB    $05
7F07: 41 06       LDD    ,?
7F09: 01          FCB    $01
7F0A: 05          FCB    $05
7F0B: 41 06       LDD    ,?
7F0D: 01          FCB    $01
7F0E: 05          FCB    $05
7F0F: 41 05 01 05 LDD    #$0105,?
7F13: 41 06       LDD    ,?
7F15: 01          FCB    $01
7F16: 04          FCB    $04
7F17: 41 05 01 05 LDD    #$0105,?
7F1B: 41 06       LDD    ,?
7F1D: 01          FCB    $01
7F1E: 05          FCB    $05
7F1F: 41 05 01 05 LDD    #$0105,?
7F23: 41 05 01 05 LDD    #$0105,?
7F27: 41 05 01 06 LDD    #$0106,?
7F2B: 41 08       LDD    [,?+]
7F2D: 01          FCB    $01
7F2E: 04          FCB    $04
7F2F: 41 07 01 06 LDD    $0106
7F33: 41 05 01 05 LDD    #$0105,?
7F37: 41 06       LDD    ,?
7F39: 01          FCB    $01
7F3A: 06          FCB    $06
7F3B: 41 05 01 05 LDD    #$0105,?
7F3F: 41 05 01 06 LDD    #$0106,?
7F43: 41 01       LDD    ,?++
7F45: 01          FCB    $01
7F46: 06          FCB    $06
7F47: 00          FCB    $00
7F48: 30 0A       ORA    #$0A
7F4A: 04          FCB    $04
7F4B: 00          FCB    $00
7F4C: 05          FCB    $05
7F4D: 10 05       LDA    #$05
7F4F: 00          FCB    $00
7F50: 06          FCB    $06
7F51: 10 0C       LDA    #$0C
7F53: 00          FCB    $00
7F54: 11 01       LDB    #$01
7F56: 26 09       ANDA   [,?++]
7F58: 20 01       SBCA   #$01
7F5A: 03          FCB    $03
7F5B: 00          FCB    $00
7F5C: 05          FCB    $05
7F5D: 02          FCB    $02
7F5E: 07          FCB    $07
7F5F: 32 02       ORA    ,-?
7F61: 02          FCB    $02
7F62: 26 00       ANDA   ,?+
7F64: 04          FCB    $04
7F65: 10 06       LDA    #$06
7F67: 00          FCB    $00
7F68: 05          FCB    $05
7F69: 10 06       LDA    #$06
7F6B: 00          FCB    $00
7F6C: 05          FCB    $05
7F6D: 10 06       LDA    #$06
7F6F: 00          FCB    $00
7F70: 05          FCB    $05
7F71: 10 05       LDA    #$05
7F73: 00          FCB    $00
7F74: 04          FCB    $04
7F75: 10 06       LDA    #$06
7F77: 00          FCB    $00
7F78: 04          FCB    $04
7F79: 10 06       LDA    #$06
7F7B: 00          FCB    $00
7F7C: 04          FCB    $04
7F7D: 10 06       LDA    #$06
7F7F: 00          FCB    $00
7F80: 05          FCB    $05
7F81: 10 06       LDA    #$06
7F83: 00          FCB    $00
7F84: 04          FCB    $04
7F85: 10 07       LDA    #$07
7F87: 00          FCB    $00
7F88: 04          FCB    $04
7F89: 10 17       LDA    #$17
7F8B: 00          FCB    $00
7F8C: 05          FCB    $05
7F8D: 10 07       LDA    #$07
7F8F: 00          FCB    $00
7F90: 04          FCB    $04
7F91: 10 03       LDA    #$03
7F93: 00          FCB    $00
7F94: 03          FCB    $03
7F95: 02          FCB    $02
7F96: 05          FCB    $05
7F97: 12 07 0A 05 LDA    $0A05
7F9B: 1A 0B       ADCA   [,--?]
7F9D: 0A 04 1A    LEAU   #$1A,?
7FA0: 08 0A       LEAX   [,-?]
7FA2: 03          FCB    $03
7FA3: 1A 03       ADCA   ,--?
7FA5: 0A 07 02 2A LEAU   $022A
7FA9: 0A 1F 02 02 LEAU   [$0202]
7FAD: 00          FCB    $00
7FAE: 02          FCB    $02
7FAF: 01          FCB    $01
7FB0: 1E 31       SUBA   ,Y++
7FB2: 02          FCB    $02
7FB3: 11 16       LDB    #$16
7FB5: 00          FCB    $00
7FB6: 03          FCB    $03
7FB7: 10 0F       LDA    #$0F
7FB9: 00          FCB    $00
7FBA: 04          FCB    $04
7FBB: 10 06       LDA    #$06
7FBD: 00          FCB    $00
7FBE: 05          FCB    $05
7FBF: 10 06       LDA    #$06
7FC1: 00          FCB    $00
7FC2: 04          FCB    $04
7FC3: 10 06       LDA    #$06
7FC5: 00          FCB    $00
7FC6: 05          FCB    $05
7FC7: 10 06       LDA    #$06
7FC9: 00          FCB    $00
7FCA: 05          FCB    $05
7FCB: 10 07       LDA    #$07
7FCD: 00          FCB    $00
7FCE: 04          FCB    $04
7FCF: 10 07       LDA    #$07
7FD1: 00          FCB    $00
7FD2: 04          FCB    $04
7FD3: 10 07       LDA    #$07
7FD5: 00          FCB    $00
7FD6: 03          FCB    $03
7FD7: 10 08       LDA    #$08
7FD9: 00          FCB    $00
7FDA: 04          FCB    $04
7FDB: 10 06       LDA    #$06
7FDD: 00          FCB    $00
7FDE: 05          FCB    $05
7FDF: 10 07       LDA    #$07
7FE1: 00          FCB    $00
7FE2: 05          FCB    $05
7FE3: 10 06       LDA    #$06
7FE5: 00          FCB    $00
7FE6: 05          FCB    $05
7FE7: 10 08       LDA    #$08
7FE9: 00          FCB    $00
7FEA: 0A 01       LEAU   ,?++
7FEC: 02          FCB    $02
7FED: 09 05 08 16 LEAY   #$0816,?
7FF1: 0A 07 02 06 LEAU   $0206
7FF5: 06          FCB    $06
7FF6: 06          FCB    $06
7FF7: 02          FCB    $02
7FF8: 03          FCB    $03
7FF9: 00          FCB    $00
7FFA: 15 01       ADDB   #$01
7FFC: 01          FCB    $01
7FFD: 00          FCB    $00
7FFE: 01          FCB    $01
7FFF: 02          FCB    $02
