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

### Units (placeholder phase)
- All player characters, NPCs, and mobs use placeholder sprites for now
- Animated sprite sheets are a future milestone (waiting for better AI sprite gen)

## Project Structure
```
Windleaf/
├── CLAUDE.md              # This file
├── concepts/              # Reference/concept art
│   └── starter_village.png
├── assets/img/
│   ├── tiles/             # Base terrain tiles (grass, dirt, stone, water, swamp) — 256px, seamlessly tileable
│   ├── transitions/       # Terrain blend tiles (8 per pair: 4 edges + 4 corners)
│   │   ├── grass_stone/   # Grass↔stone blends
│   │   ├── grass_dirt/    # Grass↔dirt blends
│   │   ├── dirt_stone/    # Dirt↔stone blends
│   │   └── reference/     # Old reference samples (T1, T2, T3)
│   ├── buildings/         # Buildings + raw/ subfolder for originals with backgrounds
│   ├── decorations/       # Fences, bushes, statues, etc + raw/
│   ├── trees/             # Trees + raw/
│   ├── sprites/           # Character/object sprites
│   ├── approved_samples/  # 3x3 reference grids for tile quality checks
│   └── ui/                # UI elements
├── scripts/               # GDScript game scripts + Python tools
├── scenes/                # Godot scene files
├── godogen/               # Godogen repo (tools only)
│   └── skills/godogen/tools/
└── project.godot
```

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
  - Edges (4): linear gradient on one axis (N, S, E, W)
  - Corners (4): multiply gradients for 2-side blending (NE, NW, SE, SW)
  - Corner formula: `a * b` (stone in one quadrant, blends on 2 sides)
  - Smoothstep applied to all gradients for natural curves
  - Source tiles are made seamlessly tileable via offset-and-blend before generating transitions
- **Terrain pairs:** grass↔stone, grass↔dirt, dirt↔stone (8 tiles each = 24 total)
- **Tileset IDs in build_village.gd:**
  - 0=grass, 1=dirt, 2=stone, 3=water
  - 4-11=grass_stone transitions, 12-19=grass_dirt, 20-27=dirt_stone
  - Within each set: +0=N, +1=S, +2=E, +3=W, +4=NE, +5=NW, +6=SE, +7=SW

## Build Pipeline
```bash
# Generate/regenerate all transition tiles (from source tiles)
python scripts/gen_transitions.py

# Reimport new assets into Godot (required after adding new image files)
C:/Godot/Godot_v4.4.1-stable_win64_console.exe --path "C:/Work/New/Hobby/Windleaf" --headless --import

# Rebuild the village scene (bakes tilemap + objects into scenes/main.tscn)
C:/Godot/Godot_v4.4.1-stable_win64_console.exe --path "C:/Work/New/Hobby/Windleaf" --headless --script res://scripts/build_village.gd
```

## Current Phase: World & Asset Generation
1. ✅ Art direction locked (concept image)
2. ✅ Generate ground tilesets (grass, dirt, stone, water, swamp)
3. ✅ Generate environment objects (trees, rocks, bushes, buildings)
4. ✅ Set up Godot project with tilemap
5. ✅ Tile transition system (edges + corners for 3 terrain pairs)
6. 🔲 Refine transitions and road layouts
7. 🔲 Build starter village based on concept
8. 🔲 Placeholder player movement (WASD)
9. 🔲 Placeholder combat & mob spawning

## Important Notes
- Windows 10 development environment
- Godogen's full pipeline is Linux-only; we use its Python tools standalone
- No animated sprites yet — use static placeholders
- Focus on world/environment first, gameplay systems second
- After adding new image files, must run Godot `--import` before `--script` (generates .import files)
- RID leak warnings from headless Godot builds are normal — ignore them
