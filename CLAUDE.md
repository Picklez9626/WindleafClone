# Windleaf — Top-Down 2.5D MMORPG

## Project Overview
A top-down 2.5D MMORPG inspired by **Albion Online's visual style** and **Lineage 1's gameplay feel**.
Built in Godot 4.4.1. Currently in early development — world/asset generation phase.

## Engine & Tools
- **Godot 4.4.1** — `C:/Godot/Godot_v4.4.1-stable_win64.exe` (console: `_console.exe`)
- **Python 3.12** — asset generation scripts
- **Google Gemini API** — image generation via Godogen's asset_gen.py tools
- **Godogen toolkit** — cloned at `./godogen/` for asset generation tools only (pipeline is Linux-only, we use tools standalone)
- **GOOGLE_API_KEY**: `AIzaSyA3JBGMx059rAHp7P6m5KoYz5bfmkfwKgk`

## Art Direction
**Style:** Hand-drawn storybook / painterly top-down. Warm earthy palette — greens, browns, tans, warm yellows.
Thick outlines, soft shading, organic shapes. NOT pixel art, NOT photorealistic.
Think: illustrated fantasy map come to life.

**Camera:** Top-down isometric-ish (~30-40° angle), similar to Albion Online.

**Reference:** `concepts/starter_village.png` — anchor image for all art direction decisions.
- Giant ancient trees as landmarks
- Thatched-roof cottages, timber-frame buildings
- Market stalls with colorful canopies
- Organic dirt paths (not grid-aligned)
- Dense forest borders
- Warm lighting, earthy tones

## Gameplay Design (Lineage 1 inspired)

### Movement & Controls
- **WASD movement** (not click-to-move)
- **Hotbar skills:** 1-8 (primary bar), Shift+1-8 (secondary), Ctrl+1-8 (tertiary)
- Additional bars can be added as skill count grows
- Camera follows player

### Combat & Loot
- **Slow, deliberate combat** — mobs take time to kill, fights are dangerous
- **Corpse looting** — drops stay on the corpse, not scattered on floor
- **Most damage = loot rights** (party counts as single entity for damage calc)
- **No floor drops** — players cannot drop items on the ground
- **Trade or Auction House only** for item exchange

### Economy
- **Mob drop-based economy** — mobs drop items and currency
- **NPC shop system** — buy/sell with vendors, gear progression via shops + drops
- **Auction House** for player-to-player trading
- **Grind is the game** — leveling through mob farming

### Quests
- Quests exist to guide players around the world and teach mechanics
- NOT the primary progression — grinding mobs is

### Units
- NPC spritesheets generated via external AI tools (8x8 grids, 512px frames, 4096x4096 total)
- Animated via `scripts/npc_idle.gd` — cycles spritesheet frames at configurable FPS
- Player character still uses a static placeholder sprite

## Project Structure
```
Windleaf/
├── CLAUDE.md              # This file
├── concepts/              # Reference/concept art
│   └── starter_village.png
├── assets/
│   ├── PROMPTS.md         # All image generation prompts (style rules, approved assets)
│   ├── img/
│   │   ├── tiles/             # Base terrain tiles (grass, dirt, stone, water, swamp) — 256px, seamlessly tileable
│   │   ├── transitions/       # Terrain blend tiles (18 types per pair — see Tile Transition System)
│   │   │   ├── grass_stone/   # Grass↔stone blends
│   │   │   ├── grass_dirt/    # Grass↔dirt blends
│   │   │   ├── dirt_stone/    # Dirt↔stone blends
│   │   │   └── reference/     # Old reference samples (T1, T2, T3)
│   │   ├── buildings/         # Buildings (bg-removed _nobg.png) + raw/ for originals
│   │   ├── decorations/       # Props, fences, furniture (bg-removed) + raw/ for originals
│   │   ├── trees/             # Trees (bg-removed) + raw/ for originals
│   │   ├── unassigned-raw/    # Inbox for newly generated assets (process & move out)
│   │   ├── approved_samples/  # 3x3 reference grids for tile quality checks
│   │   └── ui/                # UI elements
│   ├── sprites/
│   │   └── npc/               # NPC spritesheets (8x8 grids, 512px frames)
│   │       ├── Blacksmith-idle.png         # Standing idle animation
│   │       └── base/                       # Isometric/action spritesheets
│   └── sounds/
│       └── idle/              # Ambient/idle NPC sounds (Blacksmith.mp3, etc.)
├── prompts/               # Prompts for external AI tools (village layout, etc.)
├── scripts/               # GDScript game scripts + Python tools
├── scenes/
│   ├── main.tscn          # Main game scene
│   ├── player.tscn        # Player character scene
│   ├── hotbar.tscn        # UI hotbar
│   ├── guardian_statue.tscn  # (old, replaced by objects/ version)
│   └── objects/           # Reusable object scenes with cutout shader + collision
│       ├── ancient_tree.tscn, enchanted_willow*.tscn
│       ├── tree_large_01/02.tscn, tree_small_01.tscn, tree_pine_01.tscn
│       ├── inn_building.tscn, shop_building_01-03.tscn, blacksmith.tscn
│       ├── guardian_statue.tscn, moon_well.tscn, rune_stone.tscn
│       ├── stone_well.tscn, street_lantern.tscn, elven_lantern_post*.tscn
│       ├── merchant_cart.tscn, signpost.tscn, training_dummy.tscn
│       ├── wooden_bench.tscn, wooden_barrel.tscn, wooden_crate.tscn
│       ├── rock_cluster.tscn, rock_formation_01.tscn, crystal_cluster.tscn
│       ├── fence_*.tscn, circular_fence_area.tscn
│       ├── bush_01/02.tscn, clutter_clump.tscn, campfire.tscn
│       ├── magical_flower_patch*.tscn, magical_pond_*.tscn, magical_bridge_segment.tscn
│       ├── farm_field_*.tscn, magical_farm_field_*.tscn
│       ├── ancient_runebox.tscn, wisp_cluster.tscn, glowing_lily_pad*.tscn
│       ├── npc_blacksmith.tscn          # Idle standing NPC
│       └── npc_blacksmith_hammering.tscn # Hammering anvil NPC with positional audio
├── shaders/
│   ├── tree_cutout.gdshader   # Transparency circle shader for occlusion
│   └── silhouette.gdshader    # Player silhouette (currently unused, cutout preferred)
├── scripts/
│   ├── player.gd              # Player movement (WASD)
│   ├── camera.gd              # Camera follow
│   ├── tree_cutout.gd         # Object occlusion/transparency script
│   ├── npc_idle.gd            # Spritesheet frame animation (configurable FPS)
│   ├── loop_with_delay.gd     # Audio loop with delay + animation sync
│   ├── gen_transitions.py     # Python: generate transition tiles
│   ├── add_tiles.gd           # Headless: embed tiles into tileset
│   └── build_village.gd       # DISABLED — was programmatic village builder
├── godogen/               # Godogen repo (tools only)
│   └── skills/godogen/tools/
└── project.godot
```

## Object Scene System (scenes/objects/)

Every placeable object has a reusable `.tscn` scene with:
1. **Sprite2D** with `tree_cutout.gd` script + `tree_cutout.gdshader` material
2. **OcclusionArea** (Area2D, blue debug color) — defines where player triggers transparency
3. **Collision** (StaticBody2D, red debug color) — blocks player movement

**Cutout transparency system:**
- When player walks behind an object, a circular transparent hole appears around the player
- Shader: `shaders/tree_cutout.gdshader` — uses `cutout_radius` (default 120px) and `edge_softness` (30px)
- Script: `scripts/tree_cutout.gd` — detects player via OcclusionArea, passes position to shader
- Each instance gets its own material copy (duplicated in `_ready()`)
- Player must be in group `"player"` and on collision layer 1

**To place objects:** Drag `.tscn` from `scenes/objects/` into the scene. Right-click → "Editable Children" to adjust collision/occlusion polygons visually.

**Color scheme in editor:**
- **Red** = physical collision (blocks movement)
- **Blue** = occlusion area (triggers transparency cutout)
- Debug colors only show in editor (or if Debug → Visible Collision Shapes is checked)

## NPC System

NPC scenes live in `scenes/objects/` alongside other objects. They use a different setup than static objects:

**Scene structure:**
1. Root **Sprite2D** with `npc_idle.gd` script (NOT tree_cutout.gd)
2. `hframes = 8, vframes = 8` — slices 4096x4096 spritesheet into 64 frames (512px each)
3. `scale = Vector2(0.25, 0.25)` — brings 512px frames down to ~128px game size
4. `offset = Vector2(0, -1024)` — positions feet at the node origin
5. `flip_h = true` — mirror sprite if needed
6. **Collision** (StaticBody2D) — blocks player movement
7. Optional **AudioStreamPlayer2D** for ambient sounds

**Audio looping — two options:**
- **Default (new NPCs): Godot native loop** — Enable `Loop` in the mp3's Import settings and hit Reimport. No script needed. Use this for pre-made seamless loops (e.g. from ElevenLabs).
- **`loop_with_delay.gd`** — For audio that needs delay between plays, start offset, fade-out, or animation sync (resets parent sprite to frame 0 each loop). Attach to the AudioStreamPlayer2D. Keep mp3 loop **disabled** in import settings when using this script.

**Scripts:**
- `npc_idle.gd` — cycles spritesheet frames at `@export fps` rate. Attach to the Sprite2D root.
- `loop_with_delay.gd` — plays audio, waits `delay_seconds` after finishing, replays from `start_offset`. Has `fade_out_duration` for smooth endings. Only use when native loop isn't sufficient.

**Spritesheet format:** 8x8 grid, 4096x4096px total, 512x512px per frame, transparent background.
Stored in `assets/sprites/npc/` (processed) or `assets/sprites/npc/base/` (raw/isometric variants).

**Ambient sounds:** Stored in `assets/sounds/idle/`. Set loop to **disabled** in Godot's import settings when using `loop_with_delay.gd` (it handles looping with delay). Use `AudioStreamPlayer2D` for positional audio (fades with distance via `max_distance`).

## Asset File Organization Rules

Every non-tile image asset (buildings, decorations, trees) follows the same two-folder pattern:

```
category/
├── raw/                   # Original generated images WITH #C87533 background
│   └── asset_name.png     # e.g. inn_building.png, stone_well.png
└── asset_name_nobg.png    # Background-removed version (used by Godot)
```

**Rules:**
1. **Raw originals** go in `category/raw/asset_name.png` — clean lowercase_snake_case, no timestamps or IDs
2. **Background removal** produces `category/asset_name_nobg.png` — same name with `_nobg` suffix
3. **Godot uses the `_nobg.png` files only** — raw/ is for reference and re-processing
4. **Category folders:** `buildings/` (structures you enter/interact with), `trees/` (all tree types), `decorations/` (everything else — props, furniture, fences, landmarks, clutter)
5. **Tiles** are flat textures with no background — they go directly in `tiles/` with no raw/ subfolder
6. **New assets land in `unassigned-raw/`** — this is the inbox. Process them by: renaming (clean snake_case, no timestamps), moving to the correct `category/raw/`, running bg removal, placing `_nobg.png` in the parent. The inbox should be empty after processing.

**Background removal command:**
```bash
python godogen/skills/godogen/tools/rembg_matting.py category/raw/asset_name.png -o category/asset_name_nobg.png
```

**After adding any new image files**, run Godot import:
```bash
C:/Godot/Godot_v4.4.1-stable_win64_console.exe --path "C:/Work/New/Hobby/Windleaf" --headless --import
```

**After import, create a `.tscn` object scene** in `scenes/objects/` for each new non-tile asset. Every scene needs:
1. Root **Sprite2D** with `tree_cutout.gd` script + `tree_cutout.gdshader` material
2. **OcclusionArea** (Area2D) with a CollisionPolygon2D child — triggers transparency cutout
3. **Collision** (StaticBody2D) with a CollisionPolygon2D child — blocks player movement
4. Use existing scenes as templates (copy structure, swap texture + adjust scale/offset)

## Asset Generation Commands
```bash
# Generate image (7-15 cents)
python godogen/skills/godogen/tools/asset_gen.py image --prompt "..." -o assets/img/name.png

# Generate spritesheet (7 cents, 4x4 = 16 cells)
python godogen/skills/godogen/tools/asset_gen.py spritesheet --prompt "..." --bg "#4A6741" -o assets/img/name_raw.png

# Remove background
python godogen/skills/godogen/tools/rembg_matting.py assets/img/input.png -o assets/img/output.png

# Slice spritesheet
python godogen/skills/godogen/tools/spritesheet_slice.py clean-bg assets/img/raw.png -o assets/img/clean.png
```

## Tile Transition System
- **Size:** All tiles are 256×256px (matching TILE_PX in build_village.gd)
- **Generator:** `scripts/gen_transitions.py` — blends source textures with gradient masks
- **Terrain pairs:** grass↔stone, grass↔dirt, dirt↔stone (18 tiles each = 54 total)
- **Tile types (18 per pair):**
  - **Edges (4):** N, S, E, W — linear gradient on one axis
  - **Corners (4):** NE, NW, SE, SW — multiply gradients for 2-side blending
  - **Corridors (2):** ew_corridor (horizontal road), ns_corridor (vertical road) — blend on both sides
  - **End caps (4):** end_north/south/east/west — road tapers to nothing on 3 sides
  - **Road caps (4):** cap_north/south/east/west — full-width road on one edge, narrows + blends corners on opposite edge (for road endings that connect seamlessly to adjacent road tiles)
  - **Cap2 / Corner caps (4):** cap2_north/south/east/west — full-width stone everywhere, grass only rounds off corners on one edge (no corridor narrowing)
  - **Elbows (4):** elbow_nw/ne/sw/se — stone on 2 adjacent sides, grass rounds off the opposite corner (for wide road turns)
  - **Corridor turns (4):** turn_ne/nw/se/sw — L-shaped corridor bend, edges match adjacent corridors
  - **T-intersections (4):** tee_north/south/east/west — 3-way corridor junction (named by open direction)
  - **Crossroads (1):** cross — 4-way corridor junction
- **Tileset IDs:**
  - 0=grass, 1=dirt, 2=stone, 3=water
  - 4-11=grass_stone edges+corners, 12-19=grass_dirt, 20-27=dirt_stone
  - 28-33=corridors (28-29 grass_stone, 30-31 grass_dirt, 32-33 dirt_stone)
  - 34-45=end caps (34-37 grass_stone, 38-41 grass_dirt, 42-45 dirt_stone)
  - 46-57=road caps (46-49 grass_stone, 50-53 grass_dirt, 54-57 dirt_stone)
  - 58-69=cap2 / corner-only caps (58-61 grass_stone, 62-65 grass_dirt, 66-69 dirt_stone)
  - 70-81=elbows (70-73 grass_stone, 74-77 grass_dirt, 78-81 dirt_stone)
  - 82-93=corridor turns (82-85 grass_stone, 86-89 grass_dirt, 90-93 dirt_stone)
  - 94-105=T-intersections (94-97 grass_stone, 98-101 grass_dirt, 102-105 dirt_stone)
  - 106-108=crossroads (106 grass_stone, 107 grass_dirt, 108 dirt_stone)

**Adding new tiles to the tileset:**
```bash
# Use scripts/add_tiles.gd to add tiles properly (embeds ImageTexture like existing tiles)
C:/Godot/Godot_v4.4.1-stable_win64_console.exe --path "C:/Work/New/Hobby/Windleaf" --headless --script res://scripts/add_tiles.gd
```
**IMPORTANT:** Do NOT add tiles to main.tscn via ExtResource — they show as gray boxes. Use the add_tiles.gd script which embeds ImageTexture sub_resources matching the existing tile format.

## Build Pipeline
```bash
# Generate/regenerate all transition tiles (from source tiles)
python scripts/gen_transitions.py

# Reimport new assets into Godot (required after adding new image files)
C:/Godot/Godot_v4.4.1-stable_win64_console.exe --path "C:/Work/New/Hobby/Windleaf" --headless --import

# Add new tiles to tileset (after generating new transition types)
C:/Godot/Godot_v4.4.1-stable_win64_console.exe --path "C:/Work/New/Hobby/Windleaf" --headless --script res://scripts/add_tiles.gd

# Rebuild the village scene (DISABLED — scene is manually edited now)
# C:/Godot/Godot_v4.4.1-stable_win64_console.exe --path "C:/Work/New/Hobby/Windleaf" --headless --script res://scripts/build_village.gd
```

## Current Phase: NPCs & Gameplay Systems
1. ✅ Art direction locked (concept image)
2. ✅ Generate ground tilesets (grass, dirt, stone, water, swamp)
3. ✅ Generate environment objects (trees, rocks, bushes, buildings)
4. ✅ Set up Godot project with tilemap
5. ✅ Tile transition system (edges + corners + corridors + caps for 3 terrain pairs)
6. ✅ Object occlusion/cutout transparency system
7. ✅ Reusable object scenes with collision + occlusion (60+ scenes in scenes/objects/)
8. ✅ Placeholder player movement (WASD)
9. ✅ Road layouts and transition tile painting
10. ✅ Starter village object placement complete
11. ✅ NPC spritesheet animation system (npc_idle.gd)
12. ✅ Positional audio with sync (loop_with_delay.gd)
13. ✅ First NPC: Blacksmith (idle + hammering with anvil sound)
14. 🔲 More NPCs (armor merchant, weapon merchant, potion seller — assets in unassigned-raw/)
15. 🔲 Placeholder combat & mob spawning

## Important Notes
- Windows 10 development environment
- Godogen's full pipeline is Linux-only; we use its Python tools standalone
- NPC spritesheets are 8x8 grids (4096x4096, 512px frames) — animated via npc_idle.gd
- Focus on world/environment first, gameplay systems second
- After adding new image files, must run Godot `--import` before `--script` (generates .import files)
- RID leak warnings from headless Godot builds are normal — ignore them
- `build_village.gd` is DISABLED (line 17 quits early) — scene is manually edited in Godot editor
- The `python` command works on this system (not `python3`)

## Last Session Summary (2026-03-12)

### What was done:
1. **Starter village complete** — All buildings, decorations, farm fields, trees, and props placed manually in Godot editor.
2. **Batch asset processing** — Processed ~30 new assets through the full pipeline (rename, bg removal, import, .tscn creation).
3. **NPC system** — Created `npc_idle.gd` for spritesheet frame animation and `loop_with_delay.gd` for audio looping with sync.
4. **Blacksmith NPC** — Two variants: idle standing (`npc_blacksmith.tscn`) and hammering anvil (`npc_blacksmith_hammering.tscn`) with positional audio.
5. **Audio sync** — `loop_with_delay.gd` resets parent sprite to frame 0 each audio loop to prevent animation/sound drift.

### Known issues / in-progress:
- Three NPC assets in `unassigned-raw/`: npc_armor_merchant, npc_weapon_merchant, npc_potion_seller (raw images, need processing)
- The old `scenes/guardian_statue.tscn` (root level) is outdated — the new one is in `scenes/objects/guardian_statue.tscn`
- Silhouette system in player.gd (`enter_occlusion`/`exit_occlusion`) is still present but unused — can be removed
