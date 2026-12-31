from PIL import Image,ImageOps
import os,sys,bitplanelib,subprocess,json,pathlib

this_dir = pathlib.Path(__file__).absolute().parent

data_dir = this_dir / ".." / ".." / "data"

dump_it = True
src_dir = this_dir / ".." / ".." / "src" / "amiga"
aga_src_dir = src_dir / "aga"
ecs_src_dir = src_dir / "ecs"

magenta = (254,0,254)
black = (0,0,0)
nb_planes = 4

sheets_path = this_dir / ".." / "sheets"
dump_dir = this_dir / "dumps"

used_sprite_cluts_file = this_dir / "used_sprite_cluts.json"
fg_used_tile_cluts_file = this_dir / "fg_used_tile_cluts.json"
used_graphics_dir = this_dir / "used_graphics"

bank_dir = src_dir / "banks"
bank_dir.mkdir(exist_ok=True)



plane_orientations = [("standard",lambda x:x),
("flip",ImageOps.flip),
("mirror",ImageOps.mirror),
("flip_mirror",lambda x:ImageOps.flip(ImageOps.mirror(x)))]

FG_NB_TILES = 0x200
FG_NB_CLUTS = 0x100

BG_NB_TILES = 0x4000
BG_NB_CLUTS = 0x20

SPRITE_NB_CLUTS = 0x20
SPRITE_NB_TILES = 0x2000


def palette_pad(palette,pad_nb):
    palette += (pad_nb-len(palette)) * [(0x10,0x20,0x30)]

def ensure_empty(d):
    if os.path.exists(d):
        for f in os.listdir(d):
            x = os.path.join(d,f)
            if os.path.isfile(x):
                os.remove(x)
    else:
        os.makedirs(d)

def ensure_exists(d):
    if os.path.exists(d):
        pass
    else:
        os.makedirs(d)

def get_sprite_names():
    rval = {}
    return rval

sr = lambda a,b : set(range(a,b))
sr2 = lambda a,b : set(range(a,b,2))
sr3 = lambda a,b : set(range(a,b,3))
sr4 = lambda a,b : set(range(a,b,4))

group_sprite_pairs ={}

sprite_names = get_sprite_names()



def add_tile(table,index,cluts=[0],merge_cluts=True):
    if isinstance(index,range):
        pass
    elif not isinstance(index,(list,tuple)):
        index = [index]
    for idx in index:
        cluts = list(cluts)
        if idx in table and merge_cluts:
            cluts += table[idx]
        table[idx] = sorted(set(cluts))



def dump_asm_bytes(*args,**kwargs):
    bitplanelib.dump_asm_bytes(*args,**kwargs,mit_format=True)
def read_used_tiles(used_tiles_name,tile_cluts,nb_tiles,nb_cluts):
    with open(used_graphics_dir / used_tiles_name,"rb") as f:
        for index in range(nb_tiles):
            d = f.read(nb_cluts)
            cluts = [i for i,c in enumerate(d) if c]
            if cluts:
                add_tile(tile_cluts,index,cluts=cluts)


def load_tileset(image_name,palette_index,width,height,tileset_name,dumpdir,
dump=False,name_dict=None,cluts=None,tile_number=0,is_bob=False):

##    if isinstance(image_name,str):
##        full_image_path = os.path.join(this_dir,os.path.pardir,"sheets",
##                            tile_type,image_name)
##        tiles_1 = Image.open(full_image_path)
##    else:
    tiles_1 = image_name
    nb_rows = tiles_1.size[1] // height
    nb_cols = tiles_1.size[0] // width


    tileset_1 = []
    tileset_xsize = []
    if dump:
        dump_subdir = os.path.join(dumpdir,tileset_name)
        if palette_index == 0 and tile_number == 0:
            ensure_empty(dump_subdir)

    palette = set()

    # first read ALL data
    for j in range(nb_rows):
        for i in range(nb_cols):
            img = Image.new("RGB",(width,height))
            img.paste(tiles_1,(-i*width,-j*height))
            tileset_1.append(img)
            tileset_xsize.append(None)

    other_tile_failure = False
    # now we can rework it
    if not is_bob:
        for tile_number,img in enumerate(tileset_1):
            if cluts is not None and (tile_number not in cluts or palette_index not in cluts[tile_number]):
                # no clut declared for that tile
                tileset_1[tile_number] = None
            else:

                # only consider colors of used tiles
                palette.update(set(bitplanelib.palette_extract(img)))

                # dump tiles not bobs (must group by size first)
                if dump:
                    img = ImageOps.scale(img,5,resample=Image.Resampling.NEAREST)
                    if name_dict:
                        name = name_dict.get(tile_number,"unknown")
                    else:
                        name = "unknown"

                    img.save(os.path.join(dump_subdir,f"{name}_{tile_number:02x}_{palette_index:02x}.png"))

    else:
        # rework & dump grouped / non grouped sprites
        # rework tiles which are grouped
        #
        # special case for horiz grouped tiles
        # do not display grouped unless
        dsx_sprites = set()
        dsy_sprites = set()
        dsxy_sprites = set()

        for tile_number,wtile in enumerate(tileset_1):

            # special case for X-grouped:
            # 1) some tiles can be displayed X-grouped or not
            # (not the case with Y-grouped or XY-grouped) so we have to
            # create another tileset array for those
            if wtile and tile_number in dsx_sprites:
                new_tile = Image.new("RGB",(wtile.size[0]*2,wtile.size[1]))
                from_game = dsx_sprites[tile_number]
                if from_game:
                    # change wtile, fetch code +2
                    other_tile_index = tile_number+2
                else:
                    # extra grouping, helps faster display too
                    other_tile_index = tile_number+1

                other_tile = tileset_1[other_tile_index]

                if from_game:
                    new_tile.paste(wtile,(wtile.size[1],0))
                    new_tile.paste(other_tile)

                    tileset_xsize[tile_number] = new_tile
                else:
                    # normal grouping with next tile (artificial, not coded by graphic driver)
                    new_tile.paste(wtile)
                    new_tile.paste(other_tile,(wtile.size[1],0))

                    tileset_1[tile_number] = new_tile
                    tileset_1[other_tile_index] = None  # discard
                wtile = new_tile

            if wtile and tile_number in dsy_sprites:
                # change wtile, fetch code +1
                other_tile_index = tile_number+1
                other_tile = tileset_1[other_tile_index]
                if not other_tile:
                    print(f"warn: other tile index 0x{other_tile_index:02x} not found (palette ${palette_index:x})")
                    other_tile_failure = True
                new_tile = Image.new("RGB",(wtile.size[0],wtile.size[1]*2))

                new_tile.paste(wtile)
                if other_tile:
                    new_tile.paste(other_tile,(0,wtile.size[1]))
                tileset_1[tile_number] = new_tile
                tileset_1[other_tile_index] = None  # discard
                wtile = new_tile
            if wtile and tile_number in dsxy_sprites:
                # change wtile, fetch code +1
                new_tile = Image.new("RGB",(wtile.size[0]*2,wtile.size[1]*2))

                new_tile.paste(wtile,(wtile.size[0],0))
                new_tile.paste(tileset_1[tile_number+1],(wtile.size[0],wtile.size[1]))
                new_tile.paste(tileset_1[tile_number+2],(0,0))
                new_tile.paste(tileset_1[tile_number+3],(0,wtile.size[1]))

                tileset_1[tile_number] = new_tile
                tileset_1[tile_number+1] = None  # discard
                tileset_1[tile_number+2] = None  # discard
                tileset_1[tile_number+3] = None  # discard
                wtile = new_tile


            if (tile_number not in cluts or palette_index not in cluts[tile_number]):
                # no clut declared for that tile: cancel it
                tileset_1[tile_number] = None
                wtile = None

            if wtile:
                palette.update(set(bitplanelib.palette_extract(wtile)))

            if dump_it and wtile:
                img = ImageOps.scale(wtile,5,resample=Image.Resampling.NEAREST)
                if sprite_names:
                    name = sprite_names.get(tile_number,"unknown")
                else:
                    name = "unknown"
                outfile = os.path.join(dump_subdir,f"{name}_{tile_number:02x}_{palette_index:02x}.png")
                img.save(outfile)


    return sorted(set(palette)),tileset_1,tileset_xsize

def split_bitplane_data(bitplane_data,actual_nb_planes,cache,width,height,y_start,next_cache_id):
    plane_size = len(bitplane_data) // actual_nb_planes
    bitplane_plane_ids = []
    for j in range(actual_nb_planes):
        offset = j*plane_size
        bitplane = bitplane_data[offset:offset+plane_size]

        cache_id = cache.get(bitplane)
        if cache_id is not None:
            bitplane_plane_ids.append(cache_id)
        else:
            if any(bitplane):
                cache[bitplane] = next_cache_id
                bitplane_plane_ids.append(next_cache_id)
                next_cache_id += 1
            else:
                bitplane_plane_ids.append(0)  # blank
    return {"width":width,"height":height,"y_start":y_start,"bitplanes":bitplane_plane_ids},next_cache_id


def read_tileset(img_set_list,palette,plane_orientation_flags,cache,is_bob,next_cache_id=1):
    tile_table = []
    for n,img_set in enumerate(img_set_list):
        tile_entry = []
        for i,tile in enumerate(img_set):
            entry = dict()
            if tile:

                for b,(plane_name,plane_func) in zip(plane_orientation_flags,plane_orientations):
                    if b:

                        bitplane_sprite_data = None
                        actual_nb_planes = nb_planes


                        wtile = plane_func(tile)

                        if is_bob:
                            actual_nb_planes += 1


                            # only 4 planes + mask => 5 planes
                            orig_wtile = wtile
                            y_start,wtile = bitplanelib.autocrop_y(wtile,mask_color=magenta)

                            height = wtile.size[1]
                            width = wtile.size[0]//8 + 2
                            bitplane_data = bitplanelib.palette_image2raw(wtile,None,palette,generate_mask=True,mask_color=magenta)
##
##                            if i in possible_hw_sprites:
##                                # using original, uncropped bitplane data to create 16x16 or 16x32 hw sprite
##                                bitplane_sprite_data = bitplanelib.palette_image2attached_sprites(orig_wtile,None,palette,with_control_words=True)

                        else:
                            # 4 planes, no mask
                            height = 8
                            width = 1
                            y_start = 0
                            # mask_color defaults to black in bitplanelib: black pixels would be skipped
                            # (left at pen 0 = transparent in dual playfield). Transparent is magenta here
                            bitplane_data = bitplanelib.palette_image2raw(wtile,None,palette,mask_color=magenta)

                        e,next_cache_id = split_bitplane_data(bitplane_data,actual_nb_planes,cache,width,height,y_start,next_cache_id)

                        entry[plane_name] = e
                        if bitplane_sprite_data:
                            entry[plane_name]["sprdat"] = bitplane_sprite_data

            tile_entry.append(entry)

        tile_table.append(tile_entry)

    # transpose
    new_tile_table = [[[] for _ in range(SPRITE_NB_CLUTS if is_bob else BG_NB_CLUTS)] for _ in range(len(tile_table[0]))]

    # reorder/transpose. We have 16 * 256 we need 256 * 16
    for i,u in enumerate(tile_table):
        for j,v in enumerate(u):
            new_tile_table[j][i] = v

    return new_tile_table,next_cache_id


def write_output(src_dir,bg_tile_table,fg_tile_table,sprite_table,bob_plane_cache,tile_plane_cache):

    def write_tiles(prefix,tile_table):
        for i,tile_entry in enumerate(tile_table):
            f.write("\t.long\t")
            if tile_entry and any(tile_entry):
                f.write(f"{prefix}tile_{i:02x}")
            else:
                f.write("0")
            f.write("\n")

        for i,tile_entry in enumerate(tile_table):
            if tile_entry and any(tile_entry):
                f.write(f"{prefix}tile_{i:02x}:\n")
                for j,t in enumerate(tile_entry):
                    f.write("\t.long\t")
                    if t:
                        f.write(f"{prefix}tile_{i:02x}_{j:02x}")
                    else:
                        f.write("0")
                    f.write("\n")


        for i,tile_entry in enumerate(tile_table):
            if tile_entry and any(tile_entry):
                for j,t in enumerate(tile_entry):
                    if t:
                        name = f"{prefix}tile_{i:02x}_{j:02x}"

                        f.write(f"{name}:\n")
                        for orientation,_ in plane_orientations:
                            f.write("* orientation={}\n".format(orientation))
                            if orientation in t:
                                data = t[orientation]
                                for bitplane_id in data["bitplanes"]:
                                    f.write("\t.long\t")
                                    if bitplane_id:
                                        f.write(f"tile_plane_{bitplane_id:02d}")
                                    else:
                                        f.write("0")
                                    f.write("\n")
                                if len(t)==1:
                                    # optim: only standard
                                    break
                            else:
                                for _ in range(nb_planes):
                                    f.write("\t.long\t0\n")

    with open(src_dir/"graphics.68k","w") as f:
        f.write("\t.global\tbg_tile_table\n")
        f.write("\t.global\tfg_tile_table\n")
        f.write("\t.global\thws_table\n")
        f.write("\t.global\tbob_table\n")

        f.write("bg_tile_table:\n")

        write_tiles("bg_",bg_tile_table)
        f.write("fg_tile_table:\n")

        write_tiles("fg_",fg_tile_table)


        for k,v in tile_plane_cache.items():
            f.write(f"tile_plane_{v:02d}:")
            dump_asm_bytes(k,f)

        sprite_table_no_size = sprite_table
        for sprite_table,suffix in [(sprite_table_no_size,"")]:
            f.write(f"bob_table{suffix}:\n")
            for i,tile_entry in enumerate(sprite_table):
                f.write("\t.long\t")
                if any(tile_entry):
                    prefix = sprite_names.get(i,"bob")
                    f.write(f"{prefix}_{i:02x}{suffix}")
                else:
                    f.write("0")
                f.write("\n")


            for i,tile_entry in enumerate(sprite_table):
                if any(tile_entry):
                    prefix = sprite_names.get(i,"bob")
                    f.write(f"{prefix}_{i:02x}{suffix}:\n")
                    for j,t in enumerate(tile_entry):
                        f.write("\t.long\t")
                        if t:
                            f.write(f"{prefix}_{i:02x}_{j:02x}{suffix}")
                        else:
                            f.write("0")
                        f.write("\n")


            for i,tile_entry in enumerate(sprite_table):
                if tile_entry:
                    prefix = sprite_names.get(i,"bob")
                    for j,t in enumerate(tile_entry):
                        if t:
                            name = f"{prefix}_{i:02x}_{j:02x}{suffix}"

                            f.write(f"{name}:\n")
                            height = 0

                            offset = 0
                            for orientation,_ in plane_orientations:
                                if orientation in t:
                                    width = t[orientation]["width"]
                                    height = t[orientation]["height"]
                                    offset = t[orientation]["y_start"]
                                    break
                            else:
                                raise Exception(f"height not found for {name}!!")
                            for orientation,_ in plane_orientations:
                                if orientation in t:
                                    f.write("* orientation={}\n".format(orientation))
                                    active_planes = 0
                                    bitplanes = t[orientation]["bitplanes"]

                                    for j,bitplane_id in enumerate(bitplanes):
                                        if bitplane_id:
                                            active_planes |= 1<<j

                                    f.write(f"\t.word\t{height},{width},{offset},0x{active_planes:x}\n")
                                    for bitplane_id in bitplanes:
                                        f.write("\t.long\t")
                                        if bitplane_id:
                                            f.write(f"bob_plane_{bitplane_id:02d}")
                                        else:
                                            f.write("0")
                                        f.write("\n")
                                elif orientation == "mirror":
                                    f.write(f"\t.word\t-1  | no mirror declared\n")


##        f.write("hws_table:\n")
##        for i,tile_entry in enumerate(sprite_table_no_size):
##            for orientation in ['standard','mirror']:
##                f.write("\t.long\t")
##                if possible_hw_sprites and any(t and "sprdat" in t[orientation] for t in tile_entry):
##                    prefix = sprite_names.get(i,"bob")
##                    prefix = f"hws_{prefix}_{i:02x}_{orientation}"
##                    f.write(prefix)
##                else:
##                    f.write("0")
##                f.write("\n")
##
##        # HW sprites clut declaration
##        for i,tile_entry in enumerate(sprite_table_no_size):
##            for orientation in ['standard','mirror']:
##                if any(t and "sprdat" in t[orientation] for t in tile_entry):
##                    prefix = sprite_names.get(i,"bob")
##                    f.write(f"hws_{prefix}_{i:02x}_{orientation}:\n")
##                    for j,t in enumerate(tile_entry):
##                        f.write("\t.long\t")
##                        if t:
##                            z = f"hws_{prefix}_{i:02x}_{j:02x}_{orientation}"
##                            f.write(f"{z}_0,{z}_1")
##                        else:
##                            f.write("0,0")
##                        f.write("\n")


        f.write("\n\t.section\t.datachip\n")

        for k,v in bob_plane_cache.items():
            f.write(f"bob_plane_{v:02d}:")
            dump_asm_bytes(k,f)

##        if possible_hw_sprites:
##            for i,tile_entry in enumerate(sprite_table_no_size):
##                for orientation in ['standard','mirror']:
##                    if any(t and "sprdat" in t[orientation] for t in tile_entry):
##                        prefix = sprite_names.get(i,"bob")
##                        for j,t in enumerate(tile_entry):
##
##                            if t:
##                                data = t[orientation]["sprdat"]
##                                for k,d in enumerate(data):
##                                    f.write(f"hws_{prefix}_{i:02x}_{j:02x}_{orientation}_{k}:")
##                                    bitplanelib.dump_asm_bytes(d,f,mit_format=True)

def get_sprite_names():

    rval = {}
    return rval

def get_mirror_sprites():
    """ return the index of the sprites that need mirroring
as opposed to Gyruss, most of the sprites don't

"""
    rval = {}
    return rval


def apply_color_replacement(sprite_set_list,quantized,subset=slice(None)):
    """ change colors for list of tilesets (tiles, sprites)
    quantized: RGB => RGB color replacement dictionary
    """
    used_colors = set()
    for sset in sprite_set_list:
        for tile in sset[subset]:
            if tile:
                bitplanelib.replace_color_from_dict(tile,quantized)
                used_colors.update(bitplanelib.palette_extract(tile))
    return used_colors

def quantize_palette(rgb_tuples,img_type,nb_quantize,transparent=None,dump_it=False):
    rgb_configs = set(rgb_tuples)

    nb_target_colors = nb_quantize
    if transparent:
        rgb_configs.remove(transparent)
        # remove black, white, we don't want it quantized
        immutable_colors = (transparent,black)
    else:
        immutable_colors = (black,)

    for c in immutable_colors:
        rgb_configs.discard(c)
        nb_quantize -= 1

    dump_graphics = False
    # now compose an image with the colors
    clut_img = Image.new("RGB",(len(rgb_configs),1))
    for i,rgb in enumerate(rgb_configs):
        #rgb_value = (rgb[0]<<16)+(rgb[1]<<8)+rgb[2]
        clut_img.putpixel((i,0),rgb)

    reduced_colors_clut_img = clut_img.quantize(colors=nb_quantize,dither=0).convert('RGB')

    # get the reduced palette
    reduced_palette = [reduced_colors_clut_img.getpixel((i,0)) for i,_ in enumerate(rgb_configs)]
    # apply rounding now, else possible color duplicates, which would be a pity
    reduced_palette = bitplanelib.palette_round(reduced_palette,0xF0)

    # now create a dictionary by associating the original & reduced colors
    rval = dict(zip(rgb_configs,reduced_palette))

    # add black & white & transparent back
    for c in immutable_colors:
        rval[c] = c


    if dump_it:  # debug it, create 2 rows, 1 non-quantized, and 1 quantized, separated by bloack
        s = clut_img.size
        ns = (s[0]*30,s[1]*30)
        clut_img = clut_img.resize(ns,resample=0)
        whole_image = Image.new("RGB",(clut_img.size[0],clut_img.size[1]*3))
        whole_image.paste(clut_img,(0,0))
        reduced_colors_clut_img = reduced_colors_clut_img.resize(ns,resample=0)
        whole_image.paste(reduced_colors_clut_img,(0,clut_img.size[1]*2))
        whole_image.save(dump_dir / "{}_colors.png".format(img_type))

    result_nb = len(set(reduced_palette))
    if nb_quantize < result_nb:
        raise Exception(f"quantize: {img_type}: {nb_quantize} expected, found {result_nb}")
    # return it
    return rval


alphanum_tile_codes = set(range(0x1C0,0X1E4))

##import json
##
##with open("sprites_per_level.json","r") as f:
##    spl = json.load(f)
##sn = get_sprite_names()
##snv = {k:{"pre_mirror":None,"levels":spl.get(k)} for k in set(sn.values())}
##for k,v in snv.items():
##    if v and v["levels"]=="*":
##        v["levels"] = None
##        v["on_last_level"] = False
##
##with open("sprites_per_level_all.json","w") as f:
##    json.dump(snv,f,indent=2)

if __name__ == "__main__":
    raise Exception("no main!")