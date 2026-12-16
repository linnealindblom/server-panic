PtDesigns — Salvage Workshop v1.0

24 static 2D wasteland survival pixel-art props. A salvage bench, drill press,
generator, engine block, tyres and tools.

Designed by PtDesigns, Packaged with AI tools. Released under CC0 1.0 (see
LICENSE.txt) — free for personal and commercial use, no attribution required.

WHAT THESE ARE (AND ARE NOT)
- Individual transparent PNG props (RGBA), mixed sizes (110–211 px wide,
  144–199 px tall).
- Painted pixel-art style with soft, anti-aliased edges and an
  isometric-inspired viewpoint.
- Not a tile set or grid-aligned, and not animated (single frame per prop).
- Every prop was generated at roughly the same pixel size, so relative scale
  is not coordinated: small items are as large as furniture. Scale individual
  props down in-engine (the furnished example does this).

CONTENTS
- sprites/ — 24 trimmed PNGs, 8 px transparent padding on every side, named
  NN_name.png.
- atlas.png — all sprites in one sheet (844×1194).
- manifest.json — per sprite: file, size, suggested pivot, atlas_rect [x, y,
  w, h] (top-left origin), sha256.
- asset_index.csv — same data as a spreadsheet.
- previews/ — labelled contact sheets on dark and light backgrounds (1x and 2x
  nearest-neighbour).
- Example renders of these props placed in rooms built from the separate free
  Wasteland Survival Foundations tile pack (the floor/wall tiles are not
  included here):
- examples/03_salvage_workshop_furnished.png
- examples/03_salvage_workshop_furnished_2x.png
- source/source_sheet.png — the original generated sheet the sprites were cut
  from (alpha-cleaned).
- LICENSE.txt, README.txt.

SPRITES
  No.  name                   size (px)
  01   salvage_workbench      188×195
  02   drill_press            125×199
  03   rusty_tool_cabinet     138×181
  04   generator              174×165
  05   bench_vise             173×144
  06   hydraulic_floor_jack   178×164
  07   spare_tire_stack       179×160
  08   engine_block           175×154
  09   scrap_metal_bin        191×187
  10   cable_spool            160×165
  11   welding_mask_on_stand  113×174
  12   welding_cylinder       116×193
  13   socket_tool_tray       191×158
  14   battery_bank           172×159
  15   oil_drum               114×178
  16   fuel_can               124×161
  17   pulley_block           114×170
  18   metal_pipe_bundle      198×152
  19   broken_fan             172×170
  20   portable_work_light    160×180
  21   wheelbarrow            205×170
  22   wooden_pallet          211×154
  23   chain_coil             189×151
  24   bolt_jar               110×174

USING IN GODOT 4
Tested in Godot 4.7.2 (Compatibility renderer): all 24 sprites import, match
their atlas regions pixel-for-pixel and display correctly.
- Set Project Settings → Rendering → Textures → Default Texture Filter =
  Nearest (or set the filter per Sprite2D) to keep edges crisp.
- Leave mipmaps off for 2D use.
- For a bottom-centre anchor, set the Sprite2D centered = false and offset =
  -pivot_pixels.
- To use the atlas, create an AtlasTexture from atlas.png with region =
  Rect2(atlas_rect).

PIVOTS
pivot_pixels is a suggested bottom-centre point (width/2, height−8), not a
measured ground-contact point. Wall decor, rugs and items placed on tables
need manual adjustment.

KNOWN LIMITATIONS
- Every prop was generated at roughly the same pixel size, so relative scale
  is not coordinated: small items are as large as furniture. Scale individual
  props down in-engine (the furnished example does this).
- 15 oil_drum and 16 fuel_can: barrels/cans repeat across Wasteland packs.
- 21 wheelbarrow overlaps the Country Farm wheelbarrows.
- 19 broken_fan: thin blades, soft edges.
- Softest edges after cleanup (share of visible pixels that stay
  semi-transparent): 02 drill_press (22%), 06 hydraulic_floor_jack (20%), 20
  portable_work_light (20%), 21 wheelbarrow (18%).

QC APPLIED FOR V1.0
- Opaque areas made fully opaque: body pixels stored at alpha 224–254 (faintly
  see-through) were snapped to 255. Edge anti-aliasing is kept.
- Invisible alpha haze (alpha 1–8) removed around every sprite; hidden RGB
  under fully transparent pixels zeroed (prevents halos when filtering).
- Tiny detached specks removed where found; every sprite re-trimmed with 8 px
  padding and the atlas rebuilt.
- Verified: every PNG opens, RGBA, consistent 8 px padding, no clipping, no
  duplicate sprites, manifest/CSV sizes and atlas rects match the sprites
  pixel-for-pixel.
- The bundled custom permission text was replaced with CC0 1.0.

PtDesigns


NOTES AND DETAILS FROM THE STORE PAGE

SALVAGE WORKSHOP (24 PROPS)
A salvage bench, drill press, generator, engine block, tyres and tools.
Includes: salvage workbench, drill press, rusty tool cabinet, generator, bench
vise, hydraulic floor jack, spare tire stack, engine block, scrap metal bin,
cable spool, welding mask on stand, welding cylinder, socket tool tray,
battery bank, oil drum, fuel can, pulley block, metal pipe bundle, broken fan,
portable work light, wheelbarrow, wooden pallet, chain coil, bolt jar.
Notes: 15 oil_drum and 16 fuel_can: barrels/cans repeat across Wasteland
packs. 21 wheelbarrow overlaps the Country Farm wheelbarrows. 19 broken_fan:
thin blades, soft edges.
Download: wasteland_survival_salvage_workshop_sprites_v1.0.zip

ABOUT THE WASTELAND SURVIVAL SET
A complete free wasteland survival set for 2D games: five themed prop packs of
24 sprites each, plus a Foundations pack of 51 isometric floor, wall, door,
window, fence and edge tiles on a 128x64 grid. Everything is released under
CC0.
Each pack is a separate download on the PtDesigns itch.io page, so grab only
what you need. There is no all-in-one zip.

WHAT'S IN EVERY ZIP (WHOLE SET)
- Individual transparent PNGs (sprites/ or tiles/)
- atlas.png: every asset in one sheet
- manifest.json: size, pivot / anchor, atlas_rect and sha256 for each asset
- asset_index.csv: the same data as a spreadsheet
- Contact sheets on dark and light backgrounds (1x and 2x)
- Furnished example renders
- README.txt with Godot 4 import notes (Nearest filter, pivots, AtlasTexture
  regions) and LICENSE.txt

KNOWN LIMITATIONS (WHOLE SET)
- Every prop was generated at roughly the same pixel size, so relative scale
  is not coordinated: small items (cups, tools, animals) are as large as
  furniture. Scale props individually in your engine; the furnished examples
  do this.
- Props are a painted pixel-art style with soft, anti-aliased edges and an
  isometric-inspired viewpoint. They are static (one frame each), not
  animated, and not grid-aligned.
- Foundations floor tiles have a thin dark outline, so the grid stays visible.
  Material patterns are not edge-seamless and there are no autotile rules.
  Floor variants are subtle, and special walls only come in the primary wall
  material.
- Prop scales in the example scenes were chosen by eye; the props are not
  calibrated to the tile grid.
- Some items repeat in spirit across packs (barrels, baskets, wall clocks,
  blank signs). Signs and screens are intentionally blank, with no readable
  text.

LICENSE
CC0 1.0 (public domain): use in personal and commercial projects, modify
freely, no attribution required (credit is appreciated but optional).

AI DISCLOSURE
Designed by PtDesigns, Packaged with AI tools.
