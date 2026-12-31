import os,pathlib,shutil,json,sys

from shared import *


def add(contents,code,clut,nb_cluts):
    contents[code*nb_cluts+clut] = 1
def rem(contents,code,clut,nb_cluts):
    contents[code*nb_cluts+clut] = 0

def merge(used_name,nb_items,nb_cluts,context,overwrite=False,filter_out=None):
    merged_path_file = used_graphics_dir


    used_dump = data_dir / f'{pathlib.Path(used_name).name}_{context}'
    print(used_dump.absolute())
    if used_dump.exists():
        with used_dump.open("rb") as f:
            new_contents = f.read()
    else:
        new_contents = bytearray(nb_cluts*nb_items)

    old_used = merged_path_file / used_name
    if old_used.exists() and not overwrite:
        with open(old_used,"rb") as f:
            old_contents = bytearray(f.read())
    else:
        old_contents = bytearray(nb_cluts*nb_items)

    contents = bytearray([a|b for a,b in zip(new_contents,old_contents)])

    if filter_out:
        for code,cluts in filter_out.items():
            for c in cluts:
                # cancel usage
                contents[code*nb_cluts+c]=0

    if old_contents == contents:
        print(f"Nothing new for {used_name}")
        rc = 0
    else:
        for i,(a,b) in enumerate(zip(old_contents,contents)):
            if a!=b:
                code,clut = divmod(i,nb_cluts)
                status = "New" if b else "Deleted"
                print(f"{used_name}: {status}: code={code:02x}, clut={clut:02x}")
        rc = 1

        out = merged_path_file / used_name
        out.parent.mkdir(exist_ok=True)
        with out.open("wb") as f:
            f.write(contents)
    return rc



ovw = False

rc = 0
context = 0

rc |= merge("tile_a_used_tiles",BG_NB_TILES,BG_NB_CLUTS,context,overwrite=ovw)
##rc |= merge("fg_used_tiles",BG_NB_TILES,BG_NB_CLUTS,overwrite=ovw)
##rc |= merge("used_sprites",SPRITE_NB_TILES,SPRITE_NB_CLUTS,overwrite=ovw)

sys.exit(not rc)
