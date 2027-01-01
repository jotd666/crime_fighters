import re,pathlib



# post-conversion automatic patches, allowing not to change the asm file by hand


def subt(m):
    tn = m.group(1)
    rn = m.group(2)
    offset = tn.split("_")[-1]
    rval = f"""
\t.ifndef\tRELEASE
\tmove.w\t#0x{offset},d{rn}
\t.endif
\tlea\t{tn},a{rn}"""
    return rval

equates = []

this_dir = pathlib.Path(__file__).absolute().parent

source_dir = this_dir / "../src"

class SourceChanger:
    def __init__(self):
        self.remove_error_in_next_line = set()
        self.remove_error_in_prev_line =set()
        self.line_to_push_cc_protect = set()
        self.line_to_pull_cc_protect = set()
        self.line_to_pull_cc_prev_protect = set()
        self.remove_instruction = set()
    def single_line_to_cc_protect(self,arg):
       self.line_to_push_cc_protect.update(arg)
       self.line_to_pull_cc_protect.update(arg)

def game_specific_main(address,lines,i):
    line = lines[i]
    if line.startswith("rom_checksum_82e4:"):
        return ""  # remove label, we duplicate the routine

    m= re.search("(\s+\.long\s+)l_([01]\w+)",line)
    if m:
        line = f"\t.word\t0x{m.group(2)}\n"   # entry => data for ram pointers
    if address == 0xdade:
        line = change_instruction("lea\ttable_fc5d,a2",lines,i)
    elif address == 0xdaec:
        line = change_instruction("cmp.w\t(a2),d1",lines,i)
    elif address == 0xdaf5:
        line = change_instruction("addq.w\t#6,a2",lines,i)
    elif address == 0xdaf0:
        line = change_instruction("jsr\t(2,a2)",lines,i)
    elif address in {0xad9c,0x85be,0x85c5}:
        line = change_instruction("rts",lines,i)
    elif address == 0x816D:
        line = change_instruction("jra\tl_8180",lines,i)  # skip palette RAM checksum
    elif address == 0x8202:
        line = change_instruction("move.l\t(a7)+,d1",lines,i)+"\tMAKE_A\n"
    elif address == 0x81e2:
        line = "MAKE_D\n"+change_instruction("move.l\td1,-(a7)",lines,i)
    elif address == 0x809a:
        line = change_instruction("jra\tl_80bf",lines,i)  # skip palette RAM checksum
    elif address == 0x800b:
        line = change_instruction("lsl.w\t#8,d0",lines,i)+"\tlea\t(a6,d0.w),a5  | set dp\n"
        lines[i+1] = ""
    elif address == 0xa4d2:
        line = change_instruction("move.w\td2,d1",lines,i)
    elif address == 0xa4d4:
        line = change_instruction("MAKE_A",lines,i)
    elif address == 0xafea:
        line = "\tMAKE_D\n"+change_instruction("move.w\td1,d2",lines,i)

    elif address == 0x974c:
        # patch manual stack push because sizes are different
        line = """\tsubq.w\t#3,d5
\tGET_REG_ADDRESS    0,d5
\tmove.b\td1,(a0)+
\tmove.w\td2,(a0)  | okay for 68020
"""
    elif address == 0x82f0:
        line += """
rom_checksum_82e4:
    moveq    #0,d0                                | [$82e4: clra]
    moveq    #0,d1                                | [$82e5: clrb]
0:
    GET_REG_ADDRESS    0,d2                       | [$82e6: addb   ,x+] [bank_address]
    addq.w    #1,d2                               | [...]
    add.b    (a0),d1                              | [...]
    jcc    1f                                 | [$82e8: bcc    $82eb]
    addq.b    #1,d0                               | [$82ea: inca]
1:
    GET_DP_ADDRESS    0xad                        | [$82eb: cmpx   <$ad]
    CMP_W_TO_REG    a0,d2                              | [...]
    jne    0b                                 | [$82ee: bne    $82e6]
    rts
"""

    elif address == 0xe1aa:
        lines[i-1],line = line,lines[i-1]
    elif address in {0xe4ef,0xe4f4,0Xe4f6,0xe4f7,0xe4f8}:
        line = remove_instruction(lines,i)
        if address == 0xe4ef:
            line = """    GET_REG_ADDRESS    0x0e,d3
\tSUB_W_TO_REG    a0,d1                              | [...]
    jcc    l_e4fb                                 | [$e4f4: bcc    $e4fb]
    neg.w    d1                                     | [$e4f6: coma]
    MAKE_A                                     | [...]
"""
    elif address in {0xe521,0xe526,0Xe528,0xe529,0xe52a}:
        line = remove_instruction(lines,i)
        if address == 0xe521:
            line = """    GET_DP_ADDRESS    0xaa
\tSUB_W_TO_REG    a0,d1                              | [...]
    jcc    l_e52d                                 | [$e4f4: bcc    $e4fb]
    neg.w    d1                                     | [$e4f6: coma]
    MAKE_A                                     | [...]
"""
    elif address == 0xdcbd:
        line = change_instruction("lea\ttable_d877,a2",lines,i)

    elif address == 0xbef1:
        line = change_instruction("lea\ttable_f723,a2",lines,i,False)
    elif address == 0xbef4:
        line = change_instruction("add.w\td6,d6",lines,i) + "\tmove.l\t(a2,d6.w),a2\n"


    elif address == 0xBF3C:
        line = change_instruction("lea\ttable_f773,a2",lines,i,False)
    elif address == 0xbef4:
        line = change_instruction("add.w\td6,d6",lines,i) + "\tmove.l\t(a2,d6.w),a2\n"
    elif address in {0xe98d,0xe994}:
        lines[i-1] = f"\tPUSH_SR\n{lines[i-1]}\tPOP_SR\n"

    elif "review stray bcc/bcs test" in line:
        # remove all of those lines now that we handled everything
        line = remove_error(line)
    elif "subq/addq + abcd/sbcd/subx/addx mix" in line:
        # remove all of those lines now that we handled everything
        line = remove_error(line)
    return line

def game_specific_bank_1(address,lines,i):
    line = lines[i]
    if address == 0x6000:
        line = "\tCHECK_BANK\t1\n"+line
    return line

def game_specific_bank_3(address,lines,i):
    line = lines[i]
    if address == 0x6000:
        line = "\tCHECK_BANK\t3\n"+line
    elif address == 0x69a8:
        lines[i-1] = ""
        line = change_instruction("add.b\t#0xd0,(a0)",lines,i)
        lines[i+1] = remove_instruction(lines,i+1)
    elif address == 0x69c0:
        lines[i-1] = ""
        line = change_instruction("add.b\t#0x53,(a0)",lines,i)
        lines[i+1] = remove_instruction(lines,i+1)
    elif address == 0x69d8:
        lines[i-1] = ""
        line = change_instruction("add.b\t#0x35,(a0)",lines,i)
        lines[i+1] = remove_instruction(lines,i+1)
    elif address == 0x69f0:
        lines[i-1] = ""
        line = change_instruction("add.b\t#0x2e,(a0)",lines,i)
        lines[i+1] = remove_instruction(lines,i+1)
    return line

def game_specific_bank_7(address,lines,i):
    line = lines[i]
    if address == 0x6000:
        line = "\tCHECK_BANK\t7\n"+line
    return line

def game_specific_bank_9(address,lines,i):
    line = lines[i]
    if address == 0x6000:
        line = "\tCHECK_BANK\t9\n"+line
    elif address == 0x60ae:
        lines[i-1] = ""
        line = change_instruction("sub.b\t#0x03,(a0)",lines,i)
        lines[i+1] = remove_instruction(lines,i+1)
    return line

def game_specific_bank_10(address,lines,i):
    line = lines[i]
    if address == 0x6000:
        line = "\tCHECK_BANK\t10\n"+line
    return line


sc_dict = {k:{"source_changer":SourceChanger()} for k in [-1,1,3,7,9,10]}
sc_dict[-1]["function"] = game_specific_main
sc_dict[1]["function"] = game_specific_bank_1
sc_dict[3]["function"] = game_specific_bank_3
sc_dict[7]["function"] = game_specific_bank_7
sc_dict[9]["function"] = game_specific_bank_9
sc_dict[10]["function"] = game_specific_bank_10

# main
scs = sc_dict[-1]["source_changer"]
scs.remove_error_in_next_line = {0x9d7c,0xe1ac,0xe32f,0xe32a,0x800d}
scs.remove_instruction = {0x8068,0x806a,0x806d,0x8571,0x8573,0xafec}
scs.single_line_to_cc_protect({0xe32d})
# bank #9
scs = sc_dict[9]["source_changer"]
scs.remove_error_in_next_line = {0x60b4}
# bank #3
scs = sc_dict[3]["source_changer"]
scs.remove_error_in_next_line = {0x69ae,0x69c6,0x69de,0x69f6}

dreg_dict = {'a':'d0','b':'d1'}
areg_dict = {'x':'a2','y':'a3','u':'a4'}

jtre = re.compile("#jump_table_(\w+)")
access_bank = re.compile("GET_ADDRESS\s+0x[6-7]\w\w\w",flags=re.I)


def process_jump_table(line):
    m = jtre.search(line)
    if m:
        # move.w  #jump_table...,dX => lea jump_table...,a2
        # in debug mode, leave register address
        line2 = line.replace("jump_table_","0x")

        line = f"""\t.ifndef\tRELEASE
{line2}\t.endif
""" + re.sub(r",d\d",",a2",line.replace("move.w\t#","lea\t"))  # using only a2

    if "[indirect_j" in line:
        # grab original code in comments, dirty but works as long as converter
        # presents it like this
        comment = line.split('|')[1]
        nb_entries = ""
        m = re.search("\[nb_entries=(\d+)",comment)
        if m:
            nb_entries = m.group(1)

        orig_inst = line.split(":")[1].split("]")[0].replace('[','')
        # parse code: Jxx [R1,R2], R1 = A or B, R2 = X,Y,U
        toks = orig_inst.split()

        dreg,areg = toks[1].split(",")

        areg = "a2"   # fixing a2
        line = remove_error(line)
        macro = f"{toks[0].upper()}_{dreg.upper()}_INDEXED"
        line = f"""\t{macro}\t{areg},{nb_entries}  |{comment}
"""
    if "[direct_j" in line:
        # grab original code in comments, dirty but works as long as converter
        # presents it like this
        comment = line.split('|')[1]
        nb_entries = ""
        m = re.search("\[nb_entries=(\d+)",comment)
        if m:
            nb_entries = m.group(1)

        orig_inst = line.split(":")[1]
        # parse code: Jxx [R1,R2], R1 = A or B, R2 = X,Y,U
        toks = orig_inst.split()

        areg = "a2"   # fixing a2
        line = remove_error(line)
        dreg = "D6"
        macro = f"{toks[0].upper()}_{dreg.upper()}_INDEXED"
        line = f"""\t{macro}\t{areg},{nb_entries}  |{comment}
"""
    return line


def remove_continuing_lines(lines,i):
    for j in range(i+1,i+4):
        if "[...]" in lines[j]:
            lines[j] = ""
        else:
            break

def kill_code(lines,start_line,end_address):
    rval = lines[start_line]
    while True:
        address = get_line_address(lines[start_line])
        lines[start_line] = remove_instruction(lines,start_line)
        if "|" not in lines[start_line]:
            lines[start_line] = ""
        if address == end_address:
            break
        start_line+=1
    return rval

def get_line_address(line):
    try:
        toks = line.split("|")
        address = toks[1].strip(" [$").split(":")[0]
        return int(address,16)
    except (ValueError,IndexError):
        return None

def remove_continuing_lines(lines,i):
    for j in range(i+1,i+4):
        if "[...]" in lines[j]:
            lines[j] = ""
        else:
            break


def change_instruction(code,lines,i,continuing_lines=True):
    line = lines[i]
    toks = line.split("|")
    if len(toks)==2:
        toks[0] = f"\t{code}"
        if continuing_lines:
            remove_continuing_lines(lines,i)
        return " | ".join(toks)
    return line

def remove_error(line,ignore=False):
    if "ERROR" in line:
        return ""
    elif not ignore:
        raise Exception(f"No ERROR to remove in {line}")
    else:
        return line
def remove_instruction(lines,i,continuing_lines=True):
    return change_instruction("",lines,i,continuing_lines=continuing_lines)

def remove_continuing_lines(lines,i):
    for j in range(i+1,i+4):
        if "[...]" in lines[j]:
            lines[j] = ""
        else:
            break


def check_stack_usage(lines,i):
    line = lines[i]
    if any(x in line for x in ("[alloc_locals]","[free_locals]","[local]","[local_no_irq]","[local_select]","[pushed_parameter]")):
        for j in range(1,4):
            if "ERROR" in lines[i-j] and " S " in lines[i-j]:
               lines[i-j]=remove_error(lines[i-j],True)


    if "[manual_stack_push]" in line:
        # native/target word D, or byte A,B stack mix goes crashy crashy
        arg = line.split()[1].lower()
        param = arg.split(",")[0]
        if "[irq_stack_address]" in line:
            inst = "GET_REG_ROM_ADDRESS"  # irq stack reloc hack in top ROM
        else:
            inst = "GET_REG_ADDRESS"

        if param == "d0/d1":
            line = "\tsubq.w\t#2,d5\n"+change_instruction(f"{inst}\t0,d5",lines,i) + "\tMAKE_D\n\tMOVE_W_FROM_REG\td1,a0\n"
        else:
            # native/target byte A/B stack mix goes crashy crashy
            line = "\tsubq.w\t#1,d5\n" + change_instruction(f"{inst}\t0,d5",lines,i) + f"\tmove.b\t{param},(a0)\n"

    elif "[manual_stack_pull]" in line:
        # native/target word D, or byte A,B stack mix goes crashy crashy
        arg = line.split()[1].lower()
        param = arg.split(",")[1]
        if "[irq_stack_address]" in line:
            inst = "GET_REG_ROM_ADDRESS"  # irq stack reloc hack in top ROM
        else:
            inst = "GET_REG_ADDRESS"
        line = change_instruction(f"{inst}\t0,d5",lines,i)
        if param == "d0/d1":
             line += "\taddq.w\t#2,d5\n\tMOVE_W_TO_REG\ta0,d1\n"
        else:
            # native/target byte A/B stack mix goes crashy crashy
            line += f"\taddq.w\t#2,d5\n\tmove.w\t(a0),{param}\n"
        line = f"\tPUSH_SR\n{line}\tPOP_SR\n"
        if ",pc" in lines[i].lower():  # puls ...,pc
            line += "\trts\n"
    return line

def handle_special_addresses(input_dict,store_to_video,lines,i):
    line = lines[i]

    if "[address_pop_rts]" in line:
        line = change_instruction("addq.w\t#4,sp",lines,i,False)  # leave RTS


    # pre-add video_address tag if we find a store instruction to an explicit 3000-3FFF address
    if store_to_video.search(line):
        line = line.rstrip() + " [video_address]\n"
    # pre-add bank_address tag if we find a read instruction to an explicit 4000-5FFF address
    if access_bank.search(line):
        line = line.rstrip() + " [bank_address]\n"

    if "GET_ADDRESS" in line:
        val = line.split()[1]
        is_stb = ": stb" in line

        osd_call = input_dict.get(val)
        if osd_call is not None:
            if osd_call:
                line = change_instruction(f"jbsr\tosd_{osd_call}",lines,i)
                if is_stb:
                    line = f"\texg\td0,d1\n{line}\texg\td0,d1\n"
            else:
                line = remove_instruction(lines,i)
            lines[i+1] = remove_instruction(lines,i+1)

    if "[unchecked_address" in line:
        # give me the original instruction
        line = line.replace("_ADDRESS","_UNCHECKED_ADDRESS")
    if "[palette_address" in line:
        # give me the original instruction
        line = line.replace("_ADDRESS","_PALETTE_ADDRESS")
    elif "[video_address" in line:
        # give me the original instruction
        line = line.replace("_ADDRESS","_UNCHECKED_ADDRESS")
        # if it's a write, insert a "VIDEO_DIRTY" macro after the write
        for j in range(i+1,len(lines)):
            next_line = lines[j]
            if "[...]" not in next_line:
                break
            if ",(a0)" in next_line or "clr" in next_line or "MOVE_W_FROM_REG" in next_line:
                if any(x in next_line for x in ["address_word","MOVE_W_FROM_REG"]):
                    lines[j] = next_line+"\tVIDEO_WORD_DIRTY | [...]\n"
                else:
                    lines[j] = next_line+"\tVIDEO_BYTE_DIRTY | [...]\n"
                break
    if "[bank_address" in line:
        # give me the original instruction
        line = line.replace("_ADDRESS","_BANK_ADDRESS")

    if any(","+x in line for x in ("dp_sem_cpu1_06","dp_sem_cpu2_07","dp_sem_cpu_d2")):
        toks = line.split()
        if (toks[0] == "OP_W_ON_DP_ADDRESS") or (toks[0] == "OP_1_ON_DP_ADDRESS" and toks[1].startswith("clr")):
            # write into semaphore variable: we need a sync point to try to switch to other cpu
            line += "\tjbsr\tosd_yield   | sync after semaphore write\n"

    return line

def doit(bank):
    global_symbols = []
    # game_specific: replace or remove I/O addresses
    input_dict = {
    "system_3f80":"read_system",
    "x_scroll_3a00":"set_x_scroll_register",
    "watchdog_3f88":"",
    "flip_control_3e80":"",
    "k052109_mapping_at_reset_7c00":"",
"sprite_shadow_mode_5801":"",
"row_col_scroll_mode_3c80":"",
"sprite_irq_control_5800":"",
"player_1_port_3f81":"read_p1_inputs",
"player_2_port_3f82":"read_p2_inputs",
"dsw2_3f83":"read_dsw2",
"dsw3_3f84":"read_dsw3",

    }
    sco = sc_dict[bank]
    sc = sco["source_changer"]
    store_to_video = r"GET_ADDRESS\s+0x[2-5]\w\w\w"
    store_to_video = re.compile(store_to_video,flags=re.I)

    game_specific = sco["function"]
    # various dirty but at least automatic patches applying on the converted code
    in_source = source_dir / (f"conv_bank_{bank}.s" if bank>=0 else "main.s")
    with open(in_source) as f:
        lines = list(f)

    for i,line in enumerate(lines):
        address = get_line_address(line)

        line = handle_special_addresses(input_dict,store_to_video,lines,i)
        lines[i] = line
        line = check_stack_usage(lines,i)

        if "move + push cc had to be swapped" in line:
            line = remove_error(line)
        ###############################################
        # game_specific
        line = process_jump_table(line)
        lines[i] = line

        line = game_specific(address,lines,i)

    ##    if "addx mix" in line:
    ##        # errors have been fixed
    ##        line = ""


    ##    if any(x in line for x in ( "check explicit S usage",)):
    ##        line = remove_error(line,ignore_missing=True)
        if "[breakpoint]" in line:
            address = get_line_address(line)
            line = f'\tBREAKPOINT  "{address:04x}"\n'+line
        if address in sc.remove_instruction:
            line = remove_instruction(lines,i)
        if address in sc.remove_error_in_prev_line:
            lines[i-1] = remove_error(lines[i-1].strip()+f" ({address:04x})")
        if address in sc.remove_error_in_next_line:
            lines[i+1] = remove_error(lines[i+1].strip()+f" ({address:04x})")
        if address in sc.line_to_push_cc_protect:
            # protect the sub instructions
            line = "\tPUSH_SR\n"+line
            lines[i] = line
        if address in sc.line_to_pull_cc_protect:
            # protect the sub instructions if any
            for j in range(i+1,len(lines)):
                if not "[...]" in lines[j]:
                    break

            lines[j-1] += "\tPOP_SR\n"
            if j-1==i:
                line = lines[i]

        if "[global]" in line:
            label = line.split(":")[0]
            global_symbols.append(label)
            line = f"{label}:\n"

        m = re.match("(\w+)\s*=\s*(\w+)",line)
        if m:
            equates.append(line)

        lines[i] = line

    with open(in_source.with_suffix(".68k"),"w") as fw:
        inc = source_dir / f"{in_source.stem}_data.inc"
        # game_specific: fill global symbols
        fw.write(f"""\t.include "{inc.name}"
    """)
        for g in global_symbols:
            fw.write(f"\t.global\t{g}\n")

        fw.write("\n")


        fw.writelines(lines)


    with inc.open("w") as fw:
        fw.writelines(equates)

for b in [-1,1,3,7,9,10]:
    doit(bank=b)

