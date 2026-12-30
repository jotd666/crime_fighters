from PIL import Image,ImageOps
import os,sys,bitplanelib
import generate_tiles

from shared import *


all_tile_cluts = False



nb_colors = 32
dump_it = True

fg_tile_cluts = {}
bg_tile_cluts = {}

sprite_cluts = {}

with open(used_graphics_dir / "used_sprites","rb") as f:
    for index in range(SPRITE_NB_TILES):
        d = f.read(SPRITE_NB_CLUTS)
        cluts = [i for i,c in enumerate(d) if c]
        if cluts:
            add_tile(sprite_cluts,index,cluts=cluts)



with open(used_graphics_dir / "fg_used_tiles","rb") as f:
    for index in range(FG_NB_TILES):
        d = f.read(FG_NB_CLUTS)
        cluts = [i for i,c in enumerate(d) if c]
        if cluts:
            add_tile(fg_tile_cluts,index,cluts=cluts)

with open(used_graphics_dir / "bg_used_tiles","rb") as f:
    for index in range(BG_NB_TILES):
        d = f.read(BG_NB_CLUTS)
        cluts = [i for i,c in enumerate(d) if c]
        if cluts:
            add_tile(bg_tile_cluts,index,cluts=cluts)

# now gather all cluts used by letter/digit tiles, logging probably
# missed some
used_cluts = set()


for atc in alphanum_tile_codes:
    cluts = fg_tile_cluts.get(atc)
    if cluts:
        used_cluts.update(cluts)
# now set cluts for all alphanum tiles
for atc in alphanum_tile_codes:
    fg_tile_cluts[atc] = sorted(used_cluts)



if dump_it:
    if not all_tile_cluts:
        with open(dump_dir / "used_sprites.json","w") as f:
            sprite_cluts_dict = {hex(k):[hex(x) for x in v] for k,v in sprite_cluts.items() if v}
            json.dump(sprite_cluts_dict,f,indent=2)
        with open(dump_dir / "used_fg_tiles.json","w") as f:
            tile_cluts_dict = {hex(k):[hex(x) for x in v] for k,v in fg_tile_cluts.items() if v}
            json.dump(tile_cluts_dict,f,indent=2)
        with open(dump_dir / "used_bg_tiles.json","w") as f:
            tile_cluts_dict = {hex(k):[hex(x) for x in v] for k,v in bg_tile_cluts.items() if v}
            json.dump(tile_cluts_dict,f,indent=2)




fg_tile_sheet_dict = {i:img for i,img in enumerate(generate_tiles.doit_fg_tiles())}
bg_tile_sheet_dict = {i:img for i,img in enumerate(generate_tiles.doit_bg_tiles())}
sprite_sheet_dict = {i:img for i,img in enumerate(generate_tiles.doit_sprites())}

bg_tile_palette = set()
bg_tile_set_list = []

for i,tsd in bg_tile_sheet_dict.items():
    tp,tile_set,_ = load_tileset(tsd,i,8,8,"bg_tiles",dump_dir,dump=dump_it,
    cluts=bg_tile_cluts,
    name_dict=None)
    bg_tile_set_list.append(tile_set)
    bg_tile_palette.update(tp)

fg_tile_palette = set()
fg_tile_set_list = []

for i,tsd in fg_tile_sheet_dict.items():
    tp,tile_set,_ = load_tileset(tsd,i,8,8,"fg_tiles",dump_dir,dump=dump_it,
    cluts=fg_tile_cluts,
    name_dict=None)
    fg_tile_set_list.append(tile_set)
    fg_tile_palette.update(tp)



sprite_palette = set()
sprite_set_list = [[] for _ in range(SPRITE_NB_CLUTS)]
sprite_set_list_x_size = [[] for _ in range(SPRITE_NB_CLUTS)]

hw_sprite_set_list = [[] for _ in range(SPRITE_NB_CLUTS)]

sprite_dump_dir = dump_dir / "sprites"

for p in sprite_dump_dir.glob("*"):
    p.unlink()
sprite_dump_dir.mkdir(exist_ok=True)

cluts = sprite_cluts

for clut_index,tsd in sprite_sheet_dict.items():
    # BOBs
    sp,sprite_set,sprite_set_x_size = load_tileset(tsd,clut_index,16,16,"sprites",dump_dir,dump=dump_it,
    name_dict=sprite_names,cluts=sprite_cluts,is_bob=True)
    sprite_set_list[clut_index] = sprite_set
    sprite_set_list_x_size[clut_index] = sprite_set_x_size
    sprite_palette.update(sp)



# temporary: put magenta as first color to be able to decode the frames properly

total_nb_colors = 16


fg_tile_palette.update(sprite_palette)
fg_tile_palette = sorted(fg_tile_palette)

# (magenta is moved to index 0 later, after sort/quantization: sorting here
# would put it back at the end)

fg_tile_palette += (16-len(fg_tile_palette)) * [(0x10,0x20,0x30)]

fg_tile_palette = sorted(fg_tile_palette)
print(f"Used fg colors: {len(fg_tile_palette)}")
if len(fg_tile_palette)>total_nb_colors:
    print(f"Too many colors in fg tiles ({len(fg_tile_palette)-1}), quantizing")
    # if we specify 16 right away, the algorithm can provide less colors, wasting entries
    # by attempting to quantize with higher values, we guarantee not to waste colors
    for attempt_nb_colors in reversed(range(4)):
        attempt_nb_colors += total_nb_colors

        sprite_replacement_dict = quantize_palette(fg_tile_palette,"fg_tiles",attempt_nb_colors,transparent=magenta,dump_it=dump_it)
        new_sprite_palette = sorted(set(sprite_replacement_dict.values()))
        if len(new_sprite_palette)<=total_nb_colors:
            print(f"Quantization achieved {len(new_sprite_palette)} colors with start colors = {attempt_nb_colors}")
            fg_tile_palette = new_sprite_palette
            break
    else:
        raise Exception("quantize error")  # not really possible since we try 32 as last chance!

    apply_color_replacement(fg_tile_set_list,sprite_replacement_dict)
    apply_color_replacement(sprite_set_list,sprite_replacement_dict)

# pad
bg_tile_palette = sorted(bg_tile_palette)
bg_tile_palette += (16-len(bg_tile_palette)) * [(0x10,0x20,0x30)]

print(f"Used bg colors: {len(bg_tile_palette)}")
if len(bg_tile_palette)>total_nb_colors:
    print(f"Too many colors in fg tiles ({len(bg_tile_palette)-1}), quantizing")
    # if we specify 16 right away, the algorithm can provide less colors, wasting entries
    # by attempting to quantize with higher values, we guarantee not to waste colors
    for attempt_nb_colors in reversed(range(4)):
        attempt_nb_colors += total_nb_colors+1
        sprite_replacement_dict = quantize_palette(bg_tile_palette,"bg_tiles",attempt_nb_colors,dump_it=dump_it)
        new_sprite_palette = sorted(set(sprite_replacement_dict.values()))
        if len(new_sprite_palette)<=total_nb_colors:
            print(f"Quantization achieved {len(new_sprite_palette)} colors with start colors = {attempt_nb_colors}")
            bg_tile_palette = new_sprite_palette
            break
    else:
        raise Exception("quantize error")  # not really possible since we try 32 as last chance!

    apply_color_replacement(bg_tile_set_list,sprite_replacement_dict)

#print(f"Used sprite colors: {len(sprite_palette)}")
#sprite_palette += (16-len(sprite_palette)) * [(0x10,0x20,0x30)]

# sprite_set_list is now a 16x512 matrix of sprite tiles

    # Hardware sprites
##    cluts = hw_sprite_cluts
##    _,hw_sprite_set = load_tileset(tsd,i,16,"hw_sprites",dump_dir,dump=dump_it,name_dict=sprite_names,cluts=cluts)
##    hw_sprite_set_list.append(hw_sprite_set)


# magenta must be pen 0 of the fg playfield: in dual playfield, color 0 of PF1
# is transparent. Do it after all the sorts/quantization above, else magenta
# (254,0,254) sorts last and becomes an opaque pen 15
fg_tile_palette.remove(magenta)
fg_tile_palette.insert(0,magenta)
fg_tile_palette += (16-len(fg_tile_palette)) * [(0x10,0x20,0x30)]
if len(fg_tile_palette) > 16:
    raise Exception(f"too many fg colors: {len(fg_tile_palette)}")

full_palette = bg_tile_palette+fg_tile_palette

nb_total = len(set(full_palette))
# shit, 20 colors, this is going to be a pain for ECS :) well from 20 to 16
# it will probably be okay. We're lucky that no layer has more than 16 colors, which
# makes a perfect port for AGA color-wise
print(f"Number of unique total colors (tiles+sprites) {nb_total}")

# pad just in case we don't have 16+16 colors
full_palette += (nb_colors-len(full_palette)) * [(0x10,0x20,0x30)]

# most sprites are eligible to hw sprites except X-sized (>16)
# but it's not worth using them in AGA, the priorities are a nightmare
# let's do it only for ECS





tile_plane_cache = {}
bg_tile_table,next_item = read_tileset(bg_tile_set_list,bg_tile_palette,[True,False,False,False],cache=tile_plane_cache, is_bob=False)
fg_tile_table,_ = read_tileset(fg_tile_set_list,fg_tile_palette,[True,False,False,False],cache=tile_plane_cache, is_bob=False,next_cache_id=next_item)

bob_plane_cache = {}

sprite_palette = full_palette[16:]
sprite_table,_ = read_tileset(sprite_set_list,sprite_palette,[True,False,True,False],cache=bob_plane_cache, is_bob=True)






# now that the sprites were decoded, put black as first color too (else for some priority reason
# the background is magenta or whatever the color is)
full_palette[16] = (0,0,0)

bitplanelib.palette_dump(bg_tile_palette,dump_dir / "bg_tile_palette.png",pformat=bitplanelib.PALETTE_FORMAT_PNG)
bitplanelib.palette_dump(sprite_palette,dump_dir / "sprite_palette.png",pformat=bitplanelib.PALETTE_FORMAT_PNG)

mixed_palette = sorted(set(bg_tile_palette) | set(sprite_palette))
bitplanelib.palette_dump(sprite_palette,dump_dir / "mixed_palette.png",pformat=bitplanelib.PALETTE_FORMAT_PNG)

##specific_tile_colors = sorted(set(fg_tile_palette) - set(sprite_palette))
##bitplanelib.palette_dump(specific_tile_colors,dump_dir / "tiles_only_palette.png",pformat=bitplanelib.PALETTE_FORMAT_PNG)

with open(os.path.join(aga_src_dir,"palette.68k"),"w") as f:
	bitplanelib.palette_dump(full_palette,f,bitplanelib.PALETTE_FORMAT_ASMGNU)

write_output(aga_src_dir,bg_tile_table,fg_tile_table,sprite_table,bob_plane_cache,tile_plane_cache)

