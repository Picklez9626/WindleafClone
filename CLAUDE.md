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
├── assets/
│   ├── img/               # Generated images (raw)
│   ├── tilesets/           # Processed tileable textures
│   ├── sprites/            # Character/object sprites
│   └── ui/                 # UI elements
├── scripts/                # GDScript game scripts
├── scenes/                 # Godot scene files
├── godogen/                # Godogen repo (tools only)
│   └── skills/godogen/tools/  # asset_gen.py, rembg_matting.py, etc.
└── project.godot           # Godot project file (TBD)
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

## Current Phase: World & Asset Generation
1. ✅ Art direction locked (concept image)
2. ⬜ Generate ground tilesets (grass, dirt, stone, water)
3. ⬜ Generate environment objects (trees, rocks, bushes, buildings)
4. ⬜ Set up Godot project with isometric tilemap
5. ⬜ Build starter village based on concept
6. ⬜ Placeholder player movement (WASD)
7. ⬜ Placeholder combat & mob spawning

## Important Notes
- Windows 10 development environment
- Godogen's full pipeline is Linux-only; we use its Python tools standalone
- No animated sprites yet — use static placeholders
- Focus on world/environment first, gameplay systems second
