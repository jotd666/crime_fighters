from shared import *

tilegen = dump_dir / "tilegen"

def doit(nb_colors,color_offset=0):
    cluts_file = sheets_path / "cluts.txt"

    cluts = []
    current = []
    reach_offset = 0

    with open(cluts_file) as f:
        for line in f:
            if '#' in line:
                continue
            reach_offset += 1
            if reach_offset > color_offset:
                toks = line.split(",")
                if len(toks)==4:
                    toks = tuple([int(x) for x in toks[0:3]])
                    current.append(toks)
                    if len(current)==nb_colors:
                        cluts.append(current)
                        current=[]
    return cluts

if __name__ == "__main__":
    cluts = doit(16,0)