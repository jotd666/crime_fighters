# we're trying to work cleanly this time: instead of generating pics and storing them, we generate them
# and return the list, it takes 1 or 2 seconds

import glob,shutil,os,re,pathlib
from PIL import Image
from shared import *
import bitplanelib
import gen_cluts



def doit(nb_colors,offset,nb_cluts,kind,ref_clut_index,black_color=None,dump_it=False):
    cluts = gen_cluts.doit(nb_colors,offset)

    tilegen = dump_dir / "tilegen" / kind
    pal4_file = sheets_path / f"{kind}_color_{ref_clut_index:02x}.png"  # reference sheet with all colors represented




    rval = []
    if dump_it:
        tilegen.mkdir(exist_ok=True,parents=True)

    source = Image.open(pal4_file)
    black_coords = None
    if black_color:
        black_coords = get_black_coords(source,black_color)
    src = source.load()

    # this reference clut has all 4 colors different. We can use that to generate
    # the other cluts (mame gfx save only saves up to 32 cluts, we need 64)
    ref_clut = cluts[ref_clut_index]
    for i in range(0,nb_cluts):
        this_clut = cluts[i]
        dest = Image.new("RGB",source.size)

        if len(set(this_clut))>1:  # avoid all black
            rep_dict = {k:v for k,v in zip(ref_clut,this_clut)}
            rep_dict[magenta] = magenta

            dest_file = tilegen / f"pal_{i:02x}.png"

            if i==ref_clut_index and not black_coords:
                dest.paste(source)
            else:
                dst = dest.load()

                width, height = source.size

                for y in range(height):
                    for x in range(width):
                        pix = src[x, y]
                        if black_coords and (x,y) in black_coords:
                            pix = magenta


                        newpix = rep_dict.get(pix)
                        if not newpix:
                            print(f"{pal4_file}:{i} color {pix} not found at {x},{y}")
                            newpix = pix
                        dst[x, y] = newpix
            if dump_it:
                dest.save(dest_file)

        rval.append(dest)
    return rval

def get_black_coords(black_file,ref_black):
    blk = Image.open(black_file) if isinstance(black_file,(str,pathlib.Path)) else black_file
    blkp = blk.load()
    # extract a map of pixels that are black on real palettes. on that clut, it's not black which allows to differentiate
    # from the background (MAME gfx ripper limitation)
    width, height = blk.size
    black_coords = set()
    for y in range(height):
        for x in range(width):
            pix = blkp[x, y]
            if pix == ref_black:
                black_coords.add((x,y))
    return black_coords



def doit_tiles(dump_it=False):
    return doit(nb_colors=16,offset=0,nb_cluts=32,kind="tiles",ref_clut_index=0xB,dump_it=dump_it)
def doit_sprites(dump_it=False):
    return doit(nb_colors=16,offset=0,nb_cluts=32,kind="sprites",ref_clut_index=9,black_color=(0,90,0),dump_it=dump_it)

if __name__ == "__main__":
    doit_tiles(True)
    doit_sprites(True)
