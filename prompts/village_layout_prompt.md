# Windleaf Starter Village — Layout & Asset Planning Prompt

## Your Task
I'm building a starter village for a top-down 2.5D MMORPG in Godot. I need you to:

1. **Design a village layout** using my existing assets (listed below) — describe where everything goes, how the spaces flow, what areas connect to what. Think like a level designer. Give me a layout I can build in Godot tile-by-tile.
2. **Identify any missing assets** you think the village needs to feel alive and complete — things like props, structures, or details I don't have yet. Be creative. Think about what a cozy medieval fantasy starter village needs that I'm missing.
3. **For each missing asset, write me a generation prompt** I can use to create it (following the art rules below).

## The Village Vision
A cozy medieval fantasy starter village nestled in a forest clearing. Inspired by Albion Online's visual style and Lineage 1's gameplay feel. This is where new players spawn and begin their adventure. It should have:
- A central town square with the guardian statue (respawn/spawn point)
- An ancient enchanted tree as the village landmark
- Shops and services clustered together (weapon, armor, potion, blacksmith)
- An inn/tavern as the social hub
- Organic dirt paths connecting everything (NOT grid-aligned, natural feeling)
- Dense forest border surrounding the village (trees, bushes, rocks)
- A training area with dummies for new players to practice combat
- Overall warm, inviting, "you're safe here" feeling

## My Existing Assets

### Ground Tiles (256px, seamless, tileable)
- **grass.png** — lush green base terrain
- **dirt_path.png** — warm brown dirt with scattered pebbles
- **stone_floor.png** — cobblestone with moss in cracks
- **water.png** — calm blue-green water
- **swamp.png** — swamp terrain
- **24 transition tiles** — smooth blends between grass/stone, grass/dirt, dirt/stone (edges + corners)

### Buildings (background-removed, isometric ~35 deg)
- **inn_building** — cozy two-story tavern, thatched roof, chimney smoke, warm lit windows, wooden sign
- **shop_building_01** — weapon shop, thatched roof, sword & shield sign, weapon rack, crates & barrel outside
- **shop_building_02** — armor shop, thatched roof, shield sign, armor stand at door, garden bed, barrels
- **shop_building_03** — potion/apothecary shop, herbs on eaves, colorful bottles in windows, cauldrons outside
- **blacksmith** — open-front forge, glowing fire, anvil, coal pile, logs, thatched roof

### Trees (background-removed, isometric ~35 deg)
- **tree_large_01** — sprawling ancient oak, wide canopy with visible branches, gnarled trunk, exposed roots
- **tree_large_02** — tall leafy elm, dense dark green foliage, straight trunk
- **tree_small_01** — young sapling, light green leaves, thin trunk
- **ancient_tree** — enchanted tree with glowing blue-green bark, magical vines (village landmark)

### Decorations & Props (background-removed, isometric ~35 deg)
- **bush_01** — round low berry bush, knee-height, dark green with small berries
- **rock_cluster** — 3-4 mossy grey stones grouped together
- **guardian_statue** — stone angel with spread wings on circular cobblestone pedestal (spawn point)
- **training_dummy** — straw-stuffed practice target on wooden cross frame, on dirt patch
- **fence_right** — multi-post rustic fence section (diagonal/right-facing, longer piece)
- **fence_section_horizontal** — single repeatable post + two horizontal crossbeams (tiles left-to-right)
- **fence_section_vertical** — single repeatable post + two crossbeams going into depth (tiles up-down)

## Art Rules for Any New Assets You Suggest
If you identify missing assets and write generation prompts for them, they MUST follow these rules exactly:
- Hand-drawn storybook fantasy style with thick outlines
- Warm earthy color palette (greens, browns, tans, warm yellows)
- Soft shading with visible but gentle brush strokes
- Top-down isometric angle (~35 degrees from above) — same as inn_building.png
- Centered on a solid **#C87533** orange-brown background
- Cozy medieval fantasy — illustrated children's book meets classic RPG
- Each prompt should specify the object, the angle, the style, and end with "Centered on a solid #C87533 orange-brown background."

## What I Want Back
1. **A written village layout** — describe zones/areas, what goes where, how paths connect them. Be specific enough that I can place things in a tile editor. Cardinal directions, relative positions, rough sizes.
2. **A list of missing assets** you think would really help, with a generation prompt for each one.
3. **Placement notes** — for each existing and new asset, say roughly how many copies and where they'd go in the layout.

Be creative. Think about what makes a village feel lived-in. Carts, barrels, lanterns, flowers, signs, bridges, whatever you think fits — just tell me what's missing and give me the prompt to make it.
