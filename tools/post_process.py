import re,pathlib

gamename = "pacland"

# game_specific: replace or remove I/O addresses
# if not done it will write in ROM here!!
input_dict = {
"watchdog_7800" : "",
"irq_disable_7800":"",
"irq_enable_7000":"",
"flip_screen_on_9000":"",
"flip_screen_off_9800":"",
"bankswitch_3c00":"bank_switch",
"mcu_ready_6982":["mcu_ready",""],
"mcu_ready2_6984":["mcu_ready",""],
"dsw_service_6a4d":["read_service",""],
}

# mcu_status_6985 ???

single_line_to_cc_protect = {0xc09e,0xc0ea}
remove_error_in_next_line = {0x842a,0xb735,0xb77a,0xc0a0,0xc0ec,0xcdfa}

remove_error_in_prev_line = {0Xde39,0xde49,0xde40,0xde50}
line_to_push_cc_protect = set() | single_line_to_cc_protect
line_to_pull_cc_protect = set() | single_line_to_cc_protect
line_to_pull_cc_prev_protect = set()

jtre = re.compile("#jump_table_(\w+)")
access_bank = re.compile("GET_ADDRESS\s+0x[4-5]\w\w\w",flags=re.I)


store_to_video = re.compile("GET_ADDRESS\s+(0x[01]\w\w\w|video_ram_d)",flags=re.I)   # game_specific: here pacland has video mem at 0x0000-0x1FFF



def process_jump_table(line):
    m = jtre.search(line)
    if m:
        # move.w  #jump_table...,dX => lea jump_table...,a2
        # in debug mode, leave register address
        line2 = line.replace("jump_table_","0x")

        line = f"""\t.ifndef\tRELEASE
{line2}\t.endif
""" + re.sub(r",d\d",",a2",line.replace("move.w\t#","lea\t"))  # using only a2

    if "indirect_j" in line:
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
    return line


def game_specific(address,lines,i):
    line = lines[i]

    if address in {0xb733,0xb778}:
        line = change_instruction("movem.l\td0,-(sp)",lines,i)
    elif address in {0xddbc,0xddcf,0xdddc,0xe0c0,0xe0c3,0xcfbc,0xcfc9}:
        line = remove_instruction(lines,i)
    elif address == 0xde92:
        line = change_instruction("rts",lines,i)
    elif address == 0xca8e:
        lines[i+1] = remove_error(lines[i+1]) + "\tmove.b\t(a0),d7\n"
        lines[i+2] = change_instruction("addx.b\td7,d1",lines,i+2)
    elif address in [0xf095,0Xd308,0Xd3e0]:
        lines[i+2] = remove_error(lines[i+2])
    elif address == 0xcfc6:
        line = change_instruction("jmp\tosd_set_bg_scroll",lines,i)

    elif address == 0xcfb9:
        line = change_instruction("jbsr\tosd_set_fg_scroll",lines,i)
    elif address == 0xcdf1:
        line += "\tscc\td7\n"
    elif address in [0xcdf6,0xcdfa]:  # interleaved Z & C tests
        line = change_instruction("tst.b\td7",lines,i)+line.replace("jcc","jne")

    # skip memory test
    elif address == 0xDEE6:
        line = change_instruction("jra\tl_df42",lines,i)
    elif address == 0xdf42:
        line = "l_df42:\n"+line
    # skip RAM test/write that also corrupts MCU shared memory (should be zero)
    elif address == 0xdf52:
        line = """\tmoveq\t#0,d0
\tjra\tcontinue_boot_e022
"""
    elif address == 0Xe16d:
        line = change_instruction("jra\tl_ddcc",lines,i)
    # skip freeze
    elif address == 0xDE73:
        line = remove_instruction(lines,i)
    # skip ROM checksum
    elif address == 0xE080:
        line = change_instruction("jra\trom_checksum_ok_e0ac",lines,i)
    # skip mcu check
    elif address == 0xE13C:
        line = remove_instruction(lines,i)
    if "((entry_" in line:
        line = remove_instruction(lines,i,False)
        # next line needs address "compression", subtracting base
        # should work as the addresses are high enough (plus 2 divide as delta is even)
        lines[i+1] = lines[i+1].replace("move.w","move.l")

    if address == 0xde36:
        # replace routine completely
        line = """\tmove.l\ttask_stack_pointer,a0        | [$de36: ldu    task_stack_pointer_3690] load pointer
\tlea\tnative_stack-0x3000*4,a1   | lowest top stack is 35BE
\tadd.l\td2,d2
\tadd.l\td2,d2       | expand offsets * 4 to be more comfy
\tadd.l\td2,a1
\tmove.l\ta1,-(a0)
\tmove.l\ta0,task_stack_pointer              | [$de3b: stu    task_stack_pointer_3690] store updated pointer
\tmove.l\t(a1),d1
\tmove.l\ta7,(a1)
\tmove.l\td1,a7
\tmoveq\t#0,d1
\tmoveq\t#0,d2    | clear MSBs
\trts                                        | [$de45: rts] and return (to other context)

"""
        for j in range(i+1,i+21):
            lines[j] = ""

    elif address == 0xde0a:
        if ">>" in line:
            line = change_instruction("move.l    #slot_stack_top,task_stack_pointer",lines,i)
        else:
            line = ""
        for j in range(i+1,i+5):
            lines[j] = ""


    elif address == 0xde46:
        # replace routine completely
        line = """\tmove.l\ttask_stack_pointer,a0        | [$de36: ldu    task_stack_pointer_3690] load pointer
\tmove.l\t(a0)+,a1
\tmove.l\ta0,task_stack_pointer              | [$de4b: stu    task_stack_pointer_3690] store updated pointer
\tmove.l\t(a1),d1
\tmove.l\ta7,(a1)
\tmove.l\td1,a7
\tmoveq\t#0,d1
\tmoveq\t#0,d2    | clear MSBs
\trts                                        | [$de55: rts] and return (to other context)

"""
        for j in range(i+1,i+21):
            lines[j] = ""

    if address == 0xde19:
        # replace routine completely
        lines[i-1] = """\tlea\tnative_stack-0x3000*4,a0   | lowest top stack is 35BE
\tadd.l\td2,d2
\tadd.l\td2,d2       | expand offsets * 4 to be more comfy
\tlea     (-4,a0,d2.l),a1     | a1 = initial task SP, points at the entry longword
\tmove.l  d1,(a1)             | entry point
\tmove.l  a1,(4,a1)           | slot = that SP
\tmoveq\t#0,d1
\tmoveq\t#0,d2    | clear MSBs
\trts

"""
        for j in range(i,i+8):
            lines[j] = ""
        line=""

    elif address == 0xdea4:
        # skip problematic auto-fixed sequence that doesn't get fixed properly
        line = change_instruction("jra\tl_deb4",lines,i)
    # game_specific
    return line


def remove_code_range(lines,i,address,start,end):
    line = lines[i]
    if address is not None:
        if start <= address < end:
            line = remove_instruction(lines,i)
    return line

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




def get_original_instruction(line):
    toks = line.split("| [")
    if len(toks)==1:
        return ""
    inst = toks[1][7:].split("]")[0]
    return inst


def remove_code(pattern,lines,i):
    if pattern in lines[i]:
        lines[i] = remove_instruction(lines,i)
        remove_continuing_lines(lines,i)
    return lines[i]

def rebuild_lines(lines):
    return "".join(lines).splitlines(True)

def swap_lines(lines,i,j):
    lines[i],lines[j] = lines[j].rstrip()+ "| swapped\n",lines[i].rstrip()+ "| swapped\n"
    return lines[i]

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
global_symbols = []
equates_re = re.compile("(\w+)\s*=\s*(\$?\w+)")
this_dir = pathlib.Path(__file__).absolute().parent

source_dir = this_dir / "../src"



# various dirty but at least automatic patches applying on the converted code
with open(source_dir / "conv.s") as f:
    lines = list(f)

    for i,line in enumerate(lines):
        m = equates_re.match(line)
        if m:
            equates.append(line)
            line = ""


##        elif "review stray daa" in line:
##            line = """\tCLR_XC_FLAGS
##\tmove.b\t(a0),d6
##\tabcd\td6,d0
##"""
        address = get_line_address(line)


        if "[return]" in line:
            if "MAKE_" in line:
                line = ""
            else:
                line = change_instruction("rts",lines,i)

        elif "[nop]" in line:
            line = remove_instruction(lines,i)

        elif "[push_function]" in line:
            toks = line.split()
            line = remove_instruction(lines,i)
            pa = toks[1].strip("#")
            lines[i+1] = change_instruction(f"pea\t{pa}",lines,i+1)
        elif "[breakpoint]" in line and address:
            line = f'\tBREAKPOINT "{address:04x}"\n{line}'

        elif "[cc_ok]" in line:
            if "rts" in line and "ret]" not in line: # conditional return
                lines[i-1] = remove_error(lines[i-1],True)
            else:
                lines[i+1] = remove_error(lines[i+1],True)


        line = process_jump_table(line)


        # pre-add video_address tag if we find a store instruction to an explicit 3000-3FFF address
        m = store_to_video.search(line)
        if m:
            g = m.group(1)
            okay = True
            if g.startswith("0x"):
                target_address = int(g,16)  # not used
                if "ix," not in line and "iy," not in line:
                    line = line.rstrip() + " [video_address]\n"

        if access_bank.search(line):
            line = line.rstrip() + " [bank_address]\n"

        if "[bank_address" in line:
            # give me the original instruction
            line = line.replace("_ADDRESS","_BANK_ADDRESS")

        if "[video_address" in line or "[unchecked_address" in line:
            # give me the original instruction
            line = line.replace("_ADDRESS","_UNCHECKED_ADDRESS")
            if "MAKE" in line:
                line = re.sub(r"(MAKE_AR)",r"\1_UNCHECKED",line)
                line = re.sub(r"(MAKE_[HDB]\w)",r"\1_UNCHECKED",line)
            elif "MAKE" in lines[i-1] and "UNCHECKED" not in lines[i-1]:
                lines[i-1] = re.sub(r"(MAKE_AR)",r"\1_UNCHECKED",lines[i-1])
                lines[i-1] = re.sub(r"(MAKE_[HDB]\w)",r"\1_UNCHECKED",lines[i-1])

##                if "ldir" in line:   #z80 only
##                    line = line.replace("ldir","ldir_video" if "[video_address" in line else "ldir_unchecked")
            if "[video_address" in line:
                # give me the original instruction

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
        if "[pop_stack]" in line:
            line = change_instruction("addq\t#4,sp",lines,i)

        line = re.sub("#(i[xy][hl])",r"\1",line)

        ###############################################
        # game_specific
        lines[i] = line
        line = game_specific(address,lines,i)


        ###############################################
        if address in remove_error_in_prev_line:
            lines[i-1] = remove_error(lines[i-1].strip()+f" ({address:04x})")
        if address in remove_error_in_next_line:
            lines[i+1] = remove_error(lines[i+1].strip()+f" ({address:04x})")
        if address in line_to_pull_cc_protect:
            # protect the sub instructions if any
            for j in range(i+1,len(lines)):
                if not "[...]" in lines[j]:
                    break

            lines[j-1] += "\tPOP_SR\n"
            if j-1==i:
                line = lines[i]

        if address in line_to_push_cc_protect:
            # protect the sub instructions
            line = "\tPUSH_SR\n"+line
        if address in line_to_pull_cc_prev_protect:
            # protect the sub instructions
            line = "\tPOP_SR\n"+line

        if "GET_ADDRESS" in line:
            val = line.split()[1].split(",")[0]
            osd_call = input_dict.get(val)
            if osd_call is not None:

                if osd_call:
                    clear =  "clr" in line.split()
                    if isinstance(osd_call,list):

                        # choose depending on read/write
                        if clear:
                            osd_call = osd_call[1]   # write
                        elif "a,(" in line:
                            osd_call = osd_call[1]   # write
                        else:
                            osd_call = osd_call[0]   # read
                    if osd_call:

                        line = change_instruction(f"jbsr\tosd_{osd_call}",lines,i)
                        if clear:
                            line = f"""\tmove.w\td0,-(a7)
\tmoveq\t#0,d0
{line}\tmove.w\t(a7)+,d0
"""
                    else:
                        line = remove_instruction(lines,i)
                else:
                    line = remove_instruction(lines,i)
                lines[i+1] = remove_instruction(lines,i+1)

        if "[global]" in line:
            label = line.split(":")[0]
            global_symbols.append(label)

        lines[i] = line

    # remove duplicate VIDEO_BYTE_DIRTY
    lines = rebuild_lines(lines)
    new_lines = []
    prev_line = ""
    for line in lines:
        if "VIDEO_BYTE_DIRTY" in line and "VIDEO_BYTE_DIRTY" in prev_line:
            pass
        else:
            new_lines.append(line)
        prev_line = line

with open(source_dir / "data.inc","w") as fw:
    fw.writelines(equates)

with open(source_dir / f"{gamename}.68k","w") as fw:

    fw.write(f"""\t.include "data.inc"
""")
    for g in global_symbols:
        fw.write(f"\t.global\t{g}\n")
    fw.write("l_0000:\n\trts\n")

    fw.writelines(new_lines)
