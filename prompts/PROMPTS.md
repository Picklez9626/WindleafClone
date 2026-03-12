# Image Generation Prompts for Windleaf
Save all images to: C:\Work\New\Hobby\Windleaf\assets\img\unassigned-raw
The filename for each image is listed next to the ### heading (e.g. "### 1. grass.png" means save as C:\Work\New\Hobby\Windleaf\assets\img\unassigned-raw\grass.png).
Generate in Gemini via Antigravity. Square aspect ratio unless noted.
Generate them one at a time, show me each result, and wait for my approval before moving to the next.

## 🎨 CONCEPT REFERENCE IMAGE
Look at `C:\Work\New\Hobby\Windleaf\assets\concepts\starter_village.jpg` — this is the target art style for EVERYTHING. All generated images must match this style: hand-drawn storybook, thick outlines, warm earthy tones, soft shading. Use it as your visual anchor.

## 📁 APPROVED EXAMPLES
If you're new to this session or switching accounts, look at the already approved images in `C:\Work\New\Hobby\Windleaf\assets\img\` to see the style we're going for. Tiled samples are in `assets\img\approved_samples\`. Match these.

## ⚠️ CRITICAL — READ BEFORE GENERATING ANYTHING ⚠️
**ALL images MUST share the same consistent art style and perspective:**
- Hand-drawn storybook fantasy style with thick outlines
- Warm earthy color palette (greens, browns, tans, warm yellows)
- Soft shading with visible but gentle brush strokes
- Top-down tiles must look FLAT (directly from above, no angled brush strokes)
- Environment objects and buildings use a consistent isometric angle (~35 degrees from above)
- If an image doesn't match the style of previously approved images, REDO it
- Reference concept: This is a cozy medieval fantasy village in a forest — think illustrated children's book meets classic RPG

**Ground tiles approved.** Continue through ALL remaining prompts without stopping — generate #7 through #17 back to back. Show each result but don't wait for approval unless something looks clearly wrong. Remember to match the style of the approved tiles, plus the concept image.

---

## Ground Tiles (seamless, tileable)

### 1. grass.png ✅ APPROVED (post-processed for seamless tiling)

### 2. dirt_path.png ✅ APPROVED (tiles well in 3x3 test)
Seamless tileable dirt path texture, hand-drawn storybook style, warm brown and tan earth tones, soft shading with gentle brush strokes. Scattered pebbles and stones of varying sizes with subtle depth and dimension — the stones should feel like they sit ON the dirt, with tiny highlights and soft shadows, similar to how the grass blades in grass.png have depth. Match the same perspective and art style as the approved grass.png tile. Uniform lighting, clean edges suitable for game engine tiling.

---

## Transition Tiles (generate AFTER base tiles are all approved)
We need these so grass/dirt/stone blend naturally instead of hard-cutting.
Each transition tile should seamlessly merge the two textures it connects.

### T1. grass_to_dirt.png ✅ APPROVED
Seamless tileable transition texture, top half is grass (matching grass.png style), bottom half gradually blends into dirt (matching dirt_path.png style). Hand-drawn storybook style, the grass thins out and gives way to exposed dirt with scattered pebbles. The transition should feel natural and organic, not a hard line. Uniform lighting, clean edges suitable for game engine tiling.

### T2. grass_to_stone.png ✅ APPROVED
Seamless tileable transition texture, top half is grass (matching grass.png style), bottom half gradually blends into cobblestone (matching stone_floor.png style). Hand-drawn storybook style, grass grows between stones at the edges. The transition should feel natural and organic. Uniform lighting, clean edges suitable for game engine tiling.

### T3. dirt_to_stone.png ✅ APPROVED
Seamless tileable transition texture, top half is dirt path (matching dirt_path.png style), bottom half gradually blends into cobblestone (matching stone_floor.png style). Hand-drawn storybook style, pebbles and loose dirt scatter onto the stone edges. The transition should feel natural and organic. Uniform lighting, clean edges suitable for game engine tiling.

NOTE: We will rotate these transition tiles in-engine to handle all edge directions. Just generate the top-to-bottom version.

---

### 3. stone_floor.png ✅ APPROVED (tiles well in 3x3 test)
Seamless tileable cobblestone floor texture, top-down view, hand-drawn storybook style, grey and warm tan stones with moss between cracks, soft shading, uniform lighting, no shadows, clean edges suitable for game engine tiling. Medieval village plaza feel.

### 4. water.png ✅ APPROVED
Seamless tileable calm water, seen from the SAME slight isometric angle (~35 degrees) as all the other tiles — NOT straight top-down. Look at grass.png for the correct angle. Calm blue-green water with soft horizontal wavelet lines stretching across the surface — NO circular ripples. Simple and smooth, subtle light reflections. Hand-drawn storybook style matching the other tiles. Think gentle river or pond — you can slightly see the direction the water flows via soft streaky highlights. Keep it simple.

---

## Environment Objects (on solid green background for removal)
These need a solid background so I can remove it. Include the background instruction.

### 5. tree_large_01.png ✅ APPROVED (bg removal clean)
Large ancient oak tree seen from a top-down isometric angle (about 35 degrees), hand-drawn storybook fantasy style with thick outlines. Wide sprawling canopy with visible branches reaching outward through gaps in the foliage — NOT a solid round blob of leaves. Thick gnarled trunk with exposed roots, branches spreading wide with clusters of leaves along them. Lush greens with warm golden highlights, soft shading. Like the trees in the concept image (starter_village.jpg). Centered on a solid #C87533 orange-brown background.

### 6. tree_large_02.png ✅ APPROVED
Large leafy elm tree seen from a top-down isometric angle (about 35 degrees), hand-drawn storybook fantasy style with thick outlines, dense dark green foliage with yellow-green highlights, tall straight trunk, soft shading. Centered on a solid #C87533 orange-brown background.

### 7. tree_small_01.png ✅ APPROVED
Small young sapling tree seen from a top-down isometric angle (about 35 degrees), hand-drawn storybook fantasy style with thick outlines, light green leaves, thin trunk, soft shading. Centered on a solid #C87533 orange-brown background.

### 8. bush_01.png ✅ APPROVED
Small LOW ground-level bush, NO trunk visible, NO tree shape. Just a round clump of leaves sitting directly on the ground, about knee-height. Seen from a top-down isometric angle (about 35 degrees), hand-drawn storybook fantasy style with thick outlines, dark green leaves with a few small berries, soft shading. Should be much smaller and flatter than the trees — this is ground cover decoration, not another tree. Centered on a solid #C87533 orange-brown background.

### 9. rock_cluster.png ✅ APPROVED
Cluster of 3-4 mossy rocks seen from a top-down isometric angle (about 35 degrees), hand-drawn storybook fantasy style with thick outlines, grey stones with green moss patches, soft shading. Centered on a solid #C87533 orange-brown background.

---

## Buildings (on solid green background for removal)

### 10. inn_building.png ✅ APPROVED
Cozy two-story medieval inn/tavern seen from a top-down isometric angle (about 35 degrees), hand-drawn storybook fantasy style with thick outlines, thatched roof with warm yellow-brown tones, timber frame walls, wooden sign hanging out front, chimney with subtle smoke, warm light from windows. Centered on a solid #C87533 orange-brown background.

### 11. shop_building_01.png ✅ APPROVED (Weapon Shop)
Small medieval weapon shop seen from a top-down isometric angle (about 35 degrees), hand-drawn storybook fantasy style with thick outlines, thatched roof, timber frame, sword and shield sign hanging outside, weapon rack visible near entrance, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 12. shop_building_02.png ✅ APPROVED (Armor Shop)
Small medieval armor shop seen from a top-down isometric angle (about 35 degrees), hand-drawn storybook fantasy style with thick outlines, thatched roof, timber frame, anvil or shield sign outside, armor stand visible near door, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 13. shop_building_03.png ✅ APPROVED (Potion Shop)
Small medieval potion/apothecary shop seen from a top-down isometric angle (about 35 degrees), hand-drawn storybook fantasy style with thick outlines, thatched roof with herbs hanging from eaves, timber frame, colorful bottles in window, cauldron sign outside, mystical warm tones. Centered on a solid #C87533 orange-brown background.

### 14. blacksmith.png ✅ APPROVED
Medieval blacksmith forge seen from a top-down isometric angle (about 35 degrees), hand-drawn storybook fantasy style with thick outlines, open-front workshop with glowing forge fire, anvil visible, thatched roof, smoke rising, warm orange and brown tones. Centered on a solid #C87533 orange-brown background.

---

## Landmarks

### 15. guardian_statue.png ✅ APPROVED
Stone angel/guardian statue on a circular cobblestone pedestal seen from a top-down isometric angle (about 35 degrees), hand-drawn storybook fantasy style with thick outlines, weathered grey stone, wings spread. NO glow effects, NO magic auras, NO light rings — just the plain stone statue and cobblestone base. We will add the magical respawn glow as an animated shader effect in the game engine. Centered on a solid #C87533 orange-brown background.

### 16. ancient_tree.png ✅ APPROVED
The current ancient_tree.png is 90% there. Keep EVERYTHING about it — the tree shape, the enchanted glowing green-blue bark, the magical vine textures on the trunk, the canopy shape, the roots, the framing. The enchanted look of the wood itself is great. But remove TWO things:
1. NO sparkle/star effects in the background around the tree — those cause problems when we remove the background. Nothing outside the tree silhouette.
2. NO hanging fruits/orbs — the colorful water-droplet shaped fruits look out of place. Remove them entirely.
Just the enchanted-looking tree by itself, clean edges, nothing floating around it. IMPORTANT: the viewing angle needs to match the other assets — seen from a top-down isometric angle (about 35 degrees from above), so you can see the top of the canopy, not a side view. Look at tree_large_01.png or inn_building.png for the correct angle. Hand-drawn storybook fantasy style with thick outlines. Centered on a solid #C87533 orange-brown background.

### 17. training_dummy.png ✅ APPROVED
Wooden training dummy on a small dirt patch seen from a top-down isometric angle (about 35 degrees), hand-drawn storybook fantasy style with thick outlines, straw-stuffed practice target with wooden cross frame, slightly beaten up. Centered on a solid #C87533 orange-brown background.

---

---

## Additional Props

### 18. fence_right.png ✅ KEPT (might be useful later)

### 19. fence_section_horizontal.png ✅ APPROVED
ONE single fence section that we can repeat sideways to build longer fences. Just one wooden post with two horizontal crossbeam planks going left-to-right. Seen from a top-down isometric angle (about 35 degrees from above), same angle as inn_building.png. Rustic weathered brown wood, hand-drawn storybook fantasy style with thick outlines. The edges should connect cleanly when placed next to copies of itself. Centered on a solid #C87533 orange-brown background.

### 20. fence_section_vertical.png ✅ APPROVED
ONE single fence section that we can repeat going up/down the screen (away from the camera) to build longer fences. Just one wooden post with two crossbeam planks going into the distance. Seen from a top-down isometric angle (about 35 degrees from above), same angle as inn_building.png. Rustic weathered brown wood, hand-drawn storybook fantasy style with thick outlines. The edges should connect cleanly when placed next to copies of itself. Centered on a solid #C87533 orange-brown background.

---

## Modular Fence Pieces

**IMPORTANT RULES FOR FENCES:**
- REFERENCE: Look at the APPROVED fences `fence_section_horizontal_nobg.png` and `fence_section_vertical_nobg.png` in `assets/img/decorations/`. Match their EXACT viewing angle, style, and proportions. These are the gold standard.
- The viewing angle is TOP-DOWN ISOMETRIC (~35 degrees from above) — you can see the TOPS of the fence posts. The planks go diagonally on the canvas because of the perspective. This is NOT a front/side view — do NOT draw the fence as if you are standing in front of it at eye level.
- Each image contains ONE single fence piece — NOT a full fence, NOT a scene
- The fence piece must be CENTERED in the image with plenty of empty background around it
- The fence must NOT touch any edge of the image — leave at least 20% margin on all sides
- NO grass, NO ground, NO dirt — just the fence piece floating on the background color
- Background: solid #C87533 orange-brown (for background removal)

### 21. fence_diagonal_topleft_bottomright.png ✅ APPROVED
Diagonal fence section going from top-left to bottom-right, isometric top-down angle (~35 degrees). Three posts with two crossbeam planks. Rustic weathered brown wood, hand-drawn storybook fantasy style with thick outlines. On solid #C87533 background.

### 22a. fence_post_horizontal.png ✅ APPROVED
Look at the approved `fence_section_horizontal_nobg.png` and draw a fence segment in the SAME style and angle. A single wooden fence segment: one upright post on the left with two horizontal crossbeam planks extending to the right. Seen from above at ~35 degrees (you can see the flat top of the post). The planks run diagonally on the canvas from upper-left to lower-right due to the isometric perspective — NOT straight horizontal. Rustic weathered brown wood, hand-drawn storybook fantasy style with thick outlines, soft shading. The right end of the planks should be a clean cut where another post would connect. Centered on a solid #C87533 orange-brown background.

### 22b. fence_post_vertical.png ✅ APPROVED
Look at the approved `fence_section_vertical_nobg.png` and draw a fence segment in the SAME style and angle. A single wooden fence segment: one upright post at the front with two crossbeam planks extending away from the camera (into the background). Seen from above at ~35 degrees (you can see the flat top of the post). The planks run diagonally on the canvas from lower-left to upper-right due to the isometric perspective — NOT straight vertical. Rustic weathered brown wood, hand-drawn storybook fantasy style with thick outlines, soft shading. The far end of the planks should be a clean cut where another post would connect. Centered on a solid #C87533 orange-brown background.

### 22c. fence_corner.png ✅ APPROVED
A single wooden fence corner piece combining both fence directions into an "L" seen from above at ~35 degrees. One upright corner post with planks extending in two directions: one set going upper-left to lower-right (like fence_section_horizontal), and one set going lower-left to upper-right (like fence_section_vertical). You can see the flat top of the corner post. Rustic weathered brown wood, hand-drawn storybook fantasy style with thick outlines, soft shading. Centered on a solid #C87533 orange-brown background.

---

## Farm / Crop Tiles (seamless, tileable — same rules as ground tiles)

**IMPORTANT RULES FOR FARM TILES:**
- These are FLAT top-down ground textures, exactly like grass.png, dirt_path.png, and stone_floor.png
- Must be seamlessly tileable — the pattern repeats perfectly when placed in a grid
- NO perspective, NO isometric angle — viewed from DIRECTLY ABOVE (same as grass.png)
- NO grass borders or edges — the ENTIRE tile is the farm texture, edge to edge
- The tile should look correct when repeated in a 3x3 grid with no visible seams

### 24. farm_field_tilled.png ✅ APPROVED
A complete square farm plot seen from a top-down isometric angle (~35 degrees from above), same angle as inn_building.png. This is a SELF-CONTAINED object, NOT a tileable texture. The farm plot is a neat rectangular patch of tilled dark brown earth with parallel furrow rows and small green seedling sprouts. The entire farm plot must be FULLY VISIBLE — all four edges/corners of the plot must be within the image, nothing cut off. The plot should have a clear defined border where the tilled earth ends (slight raised dirt edge around the perimeter). NO grass around it — just the farm plot floating on the background. Hand-drawn storybook fantasy style with thick outlines, warm earthy brown tones, soft shading. Centered on a solid #C87533 orange-brown background with generous empty space around it.

### 25. farm_field_grown.png ✅ APPROVED    
A complete square farm plot seen from a top-down isometric angle (~35 degrees from above), same angle as inn_building.png. This is a SELF-CONTAINED object, NOT a tileable texture. The farm plot is a neat rectangular patch of mature golden wheat/grain crops in parallel rows, dense and ready for harvest. The entire farm plot must be FULLY VISIBLE — all four edges/corners of the plot must be within the image, nothing cut off. The plot should have a clear defined border where the crops end. NO grass around it — just the farm plot floating on the background. Hand-drawn storybook fantasy style with thick outlines, warm golden-yellow and green tones, soft shading. Centered on a solid #C87533 orange-brown background with generous empty space around it.

---

## DONE generating? Tell me and I'll process them!

## Magical Elven Realm Decorations  ✅ APPROVED    
These are for populating a mystical, enchanted elven forest village. They must maintain the same ~35 degree top-down isometric view, storybook hand-drawn style, thick outlines, and solid #C87533 background as the rest of the assets.

### 26. enchanted_willow.png ✅ APPROVED    
Large mystical willow tree seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines. Sweeping, drooping branches with glowing teal/blue leaves. Visible gnarled trunk with soft magical luminescence. Beautiful, serene elven aesthetic. Centered on a solid #C87533 orange-brown background.

### 27. rune_stone.png ✅ APPROVED    
Ancient standing stone with glowing magical runes carved into it, seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines. Weathered grey stone, glowing bright purple/blue runes, small patches of moss at the base. Centered on a solid #C87533 orange-brown background.

### 28. crystal_cluster.png ✅ APPROVED    
Cluster of large, glowing, jagged magical crystals jutting out of the ground. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines. Translucent cyan and magenta colors with bright magical inner glows. Centered on a solid #C87533 orange-brown background.

### 29. magical_flower_patch.png ✅ APPROVED    
Small patch of exotic, oversized glowing woodland flowers. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines. Vibrant luminescent pinks, blues, and bright greens, lighting up the ground around them. Centered on a solid #C87533 orange-brown background.

### 30. moon_well.png ✅ APPROVED    
A mystical circular elven moon well/fountain. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines. Elegant carved white stone basin filled with glowing, shimmering silvery-blue liquid. Small glowing motes floating above it. Centered on a solid #C87533 orange-brown background.


### 31. elven_lantern_post.png ✅ APPROVED    
Tall, elegant elven street lantern made of pale, twisting wood and silver metal. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines. The lantern head is shaped like a delicate glowing blue flower or crystal emitting soft magical light. Centered on a solid #C87533 orange-brown background.

### 32. glowing_lily_pad.png ✅ APPROVED    
A huge, oversized magical lily pad meant to float on the water tiles. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines. Vibrant lush green with a massive, softly glowing pink/purple lotus-like flower resting on it. Centered on a solid #C87533 orange-brown background.

### 33. wisp_cluster.png ✅ APPROVED
A small group of 3-4 glowing magical woodland wisps/spirits hovering over a tiny patch of moss. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines. The wisps look like bright, stylized teardrops of pure cyan and yellow light with soft trails. Centered on a solid #C87533 orange-brown background.

### 34. ancient_runebox.png ✅ APPROVED
A small, heavily ornate wooden and silver lockbox sitting on the ground. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines. Elaborate magical elven carvings, glowing blue seams where magic leaks out, overgrown with a single glowing vine. Centered on a solid #C87533 orange-brown background.

### 35. magical_bridge_segment.png ✅ APPROVED
A very short, single modular segment of an elven footbridge (just a few planks wide). Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines. Made of pale enchanted wood with glowing silver borders, curved elegantly. The side railings features small floating crystals instead of wooden posts. The ends should be completely flat/clean so another piece can connect. Centered on a solid #C87533 orange-brown background.


---

## NPCs (Characters)
These are characters for the game. They must match the hand-drawn storybook fantasy style, thick outlines, and warm earthy tones. 
**IMPORTANT:** The perspective should be consistent with the environment (isometric top-down ~35 degrees) but since they are characters, they can be viewed slightly more from a 3/4 angle (typical top-down RPG character sprite angle). Keep them simple, expressive, and easily readable. 
Centered on a solid #C87533 orange-brown background.

### 36. npc_blacksmith.png ✅ APPROVED
Male medieval blacksmith NPC character sprite. Seen from a slightly top-down 3/4 RPG angle. He should be burly, wearing a leather apron over a tunic, holding a smithing hammer. Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 37. npc_potion_seller.png ✅ APPROVED
Female medieval apothecary/potion seller NPC character sprite. Seen from a slightly top-down 3/4 RPG angle. She should wear flowing robes in mystical greens or purples, perhaps holding a glowing vial. Hand-drawn storybook fantasy style with thick outlines. Centered on a solid #C87533 orange-brown background.

### 38. npc_weapon_merchant.png ✅ APPROVED
Male medieval weapon merchant NPC character sprite. Seen from a slightly top-down 3/4 RPG angle. He should look like a retired adventurer or seasoned veteran, wearing simple clothes with chainmail accents, maybe resting on a sword. Hand-drawn storybook fantasy style with thick outlines. Centered on a solid #C87533 orange-brown background.

### 39. npc_armor_merchant.png ✅ APPROVED
Female medieval armor merchant NPC character sprite. Seen from a slightly top-down 3/4 RPG angle. She should look tough and practical, wearing a padded gambeson or simple leather armor, carrying a shield or inspecting a helmet. Hand-drawn storybook fantasy style with thick outlines. Centered on a solid #C87533 orange-brown background.

### 40. npc_goddess_elf.png ✅ APPROVED
A divine elven goddess lookalike NPC character sprite (tied to the guardian statue). Seen from a slightly top-down 3/4 RPG angle. She should look ethereal and majestic, wearing ancient flowing white/silver garments, gentle glowing aura, long flowing hair, looking like a quest giver. Hand-drawn storybook fantasy style with thick outlines. Centered on a solid #C87533 orange-brown background.

---

## Player Characters
These are base player character sprites. They must match the hand-drawn storybook fantasy style with thick outlines and warm earthy tones, same as the NPC sprites.

**IMPORTANT:** Both male and female characters should share the same proportions, stance, and visual weight so they feel like they belong in the same game.

### 41. player_male_bow.png ✅ APPROVED
Male human archer player character sprite. Seen from a slightly top-down 3/4 RPG angle. A lean, athletic young male adventurer in simple leather armor — fitted leather chest piece, bracers, sturdy boots, a quiver of arrows on his back. He holds a wooden recurve bow at rest in his left hand, right hand relaxed at his side. Hand-drawn storybook fantasy style with thick outlines, warm earthy brown and forest green tones. Centered on a solid #C87533 orange-brown background.

### 42. player_female_bow.png ✅ APPROVED
Female human archer player character sprite. Seen from a slightly top-down 3/4 RPG angle. A lean, athletic young female adventurer in simple leather armor — fitted leather chest piece, bracers, sturdy boots, a quiver of arrows on her back. She holds a wooden recurve bow at rest in her left hand, right hand relaxed at her side. Hand-drawn storybook fantasy style with thick outlines, warm earthy brown and forest green tones. Centered on a solid #C87533 orange-brown background.

### 43. player_male_base.png ✅ APPROVED
Male human player character sprite. Seen from a slightly top-down 3/4 RPG angle. A lean, athletic young male adventurer in simple leather armor — fitted leather chest piece, bracers, sturdy boots. He stands unarmed at rest, hands relaxed at his sides. Hand-drawn storybook fantasy style with thick outlines, warm earthy brown and forest green tones. Centered on a solid #C87533 orange-brown background.

### 44. player_female_base.png ✅ APPROVED
Female human player character sprite. Seen from a slightly top-down 3/4 RPG angle. A lean, athletic young female adventurer in simple leather armor — fitted leather chest piece, bracers, sturdy boots. She stands unarmed at rest, hands relaxed at her sides. Hand-drawn storybook fantasy style with thick outlines, warm earthy brown and forest green tones. Centered on a solid #C87533 orange-brown background.

---

## Additional Environment Objects

### 45. market_stall.png
Open-air medieval market stall with a colorful cloth canopy (warm red and gold stripes), wooden counter displaying wares, crates and barrels stacked behind it. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 46. hay_cart.png
Wooden farm cart filled with golden hay, two large wooden wheels, simple handles for pulling. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 47. stone_archway.png
Medieval stone archway entrance gate, wide enough for a road to pass through, weathered grey stone with moss, iron lantern hanging from the top center. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 48. notice_board.png
Wooden community notice board on two posts, covered with pinned parchment notes and wanted posters, slightly weathered. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 49. horse_stable.png
Small open-front wooden horse stable with a thatched roof, hay on the ground, a wooden fence pen attached to the side. No horse — just the empty building. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 50. water_wheel_mill.png
Medieval water mill building with a large wooden water wheel on one side, stone and timber construction, thatched roof, flour sacks stacked near the door. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 51. graveyard_fence_gate.png
Small wrought iron gate entrance to a graveyard, flanked by short stone pillars with moss, slightly rusty and overgrown. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 52. gravestone_cluster.png
Group of 3-4 weathered stone gravestones of varying sizes, some tilted, moss and small wildflowers growing around them. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

---

## Decorative Props

### 53. log_pile.png
Stack of chopped firewood logs neatly piled, with a woodcutting axe embedded in a stump beside it. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 54. hanging_banner.png
Medieval cloth banner hanging from a horizontal wooden pole mounted on a stone wall bracket. Deep red fabric with a simple gold crest/emblem. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 55. weapon_rack.png
Wooden weapon display rack holding swords, a spear, and a shield, standing upright on its own. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 56. potion_shelf.png
Small freestanding wooden shelf filled with colorful potion bottles, flasks, and jars of various sizes and colors — reds, blues, greens, purples. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 57. fishing_dock.png
Small wooden fishing dock extending out over water, a few planks wide, with a rope-tied post and a hanging lantern at the end. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 58. scarecrow.png
Ragged scarecrow on a wooden cross frame in a farm field, wearing a tattered hat and patched burlap clothes, straw poking out at the joints. Seen from a top-down isometric angle (~35 degrees). Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

---

## Monsters / Mobs

### 59. mob_forest_wolf.png
Wild forest wolf in an aggressive stance, fur bristled, teeth bared. Dark grey and brown fur with golden eyes. Seen from a slightly top-down 3/4 RPG angle. Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 60. mob_skeleton_warrior.png
Undead skeleton warrior holding a rusty sword and a cracked wooden shield, wearing tattered remnants of old armor. Seen from a slightly top-down 3/4 RPG angle. Hand-drawn storybook fantasy style with thick outlines, pale bone whites and rusty brown tones. Centered on a solid #C87533 orange-brown background.

### 61. mob_forest_spider.png
Large forest spider about the size of a dog, dark green and brown coloring with hairy legs, multiple glowing red eyes. Seen from a slightly top-down 3/4 RPG angle. Hand-drawn storybook fantasy style with thick outlines, dark earthy tones. Centered on a solid #C87533 orange-brown background.

### 62. mob_goblin.png
Small green goblin holding a crude wooden club, wearing a ragged loincloth and a scavenged leather shoulder pad, sneering expression. Seen from a slightly top-down 3/4 RPG angle. Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 63. mob_slime.png
Round translucent green slime creature with a simple cute face (two dots for eyes, small open mouth), slightly wobbling, small particles floating inside its body. Seen from a slightly top-down 3/4 RPG angle. Hand-drawn storybook fantasy style with thick outlines. Centered on a solid #C87533 orange-brown background.

### 64. mob_red_slime.png ✅ APPROVED
Round translucent red slime creature with a simple menacing face (two glowing orange dots for eyes, a wide jagged grin), slightly wobbling, small ember-like particles floating inside its gelatinous body. Darker and more aggressive looking than a green slime — this is a tougher variant. Seen from a slightly top-down 3/4 RPG angle. Hand-drawn storybook fantasy style with thick outlines, warm reds and deep crimson tones. Centered on a solid #C87533 orange-brown background.

### 65. mob_bandit.png
Human bandit with a cloth mask covering the lower face, wearing mismatched scavenged leather armor, holding a short dagger in one hand. Scruffy and dangerous looking. Seen from a slightly top-down 3/4 RPG angle. Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 65. mob_treant.png
Ancient animated tree creature (treant), gnarled bark body with glowing green eyes formed in knotholes, mossy patches, branch-like arms reaching out. Taller than a player character. Seen from a slightly top-down 3/4 RPG angle. Hand-drawn storybook fantasy style with thick outlines, deep greens and browns. Centered on a solid #C87533 orange-brown background.

---

## Additional NPCs

### 66. npc_quest_elder.png
Elderly male village elder NPC with a long white beard, leaning on a wooden walking staff, wearing simple brown robes with a fur-trimmed cloak. Wise and kind expression. Seen from a slightly top-down 3/4 RPG angle. Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 67. npc_stable_master.png
Sturdy middle-aged male stable master NPC, wearing a wide-brimmed leather hat, simple work clothes, holding a coil of rope. Friendly, sun-weathered face. Seen from a slightly top-down 3/4 RPG angle. Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 68. npc_fisherman.png
Old male fisherman NPC sitting on a stool, wearing a floppy hat and a vest over a loose shirt, holding a fishing rod. Relaxed, peaceful posture. Seen from a slightly top-down 3/4 RPG angle. Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 69. npc_guard.png
Village guard NPC standing at attention, wearing simple iron chainmail over a tabard, holding a spear upright, a round shield on his back. Stern but not menacing. Seen from a slightly top-down 3/4 RPG angle. Hand-drawn storybook fantasy style with thick outlines, warm earthy tones. Centered on a solid #C87533 orange-brown background.

### 45. player_male_tpose.png ✅ APPROVED
Male human player character sprite in a perfect T-pose for 3D rigging. FRONT VIEW, straight on, full body visible head to toe. He is standing perfectly straight with both arms extended horizontally out to his sides, palms facing down, feet shoulder-width apart. PROPORTIONS ARE CRITICAL: he must be TALL and LEAN — the legs should make up roughly HALF of his total height. Long legs, slim thighs, narrow calves. Do NOT make him stocky, short, or dwarf-like. Think: tall athletic human, about 7-8 heads tall. Simple leather armor — fitted leather chest piece, bracers, sturdy boots. He is unarmed (NO BOW, NO QUIVER, NO WEAPON, nothing in hands). Hand-drawn storybook fantasy style with thick outlines, warm earthy brown and forest green tones. Centered on a solid #C87533 orange-brown background.

### 46. player_female_tpose.png
Female human player character sprite. FRONT VIEW straight on. She is standing perfectly straight in a rigid T-pose: both arms extended perfectly straight out to her sides horizontally, feet shoulder-width apart, facing the camera. PROPORTIONS ARE CRITICAL: she must be TALL and LEAN — the legs should make up roughly HALF of her total height. Long legs, slim thighs, narrow calves. Do NOT make her stocky, short, or dwarf-like. Think: tall athletic human, about 7-8 heads tall. A lean, athletic young female adventurer in simple leather armor — fitted leather chest piece, bracers, sturdy boots. She is unarmed (NO BOW, NO QUIVER, NO WEAPON). Hand-drawn storybook fantasy style with thick outlines, warm earthy brown and forest green tones. Centered on a solid #C87533 orange-brown background.

---

## Gear (for 3D model generation)
These are individual gear/weapon items for converting to 3D models via Tencent HY3D. Each item should be shown ALONE — no character holding it, no other items in the image. Front view, straight on, floating in the center. These get attached to player 3D models in Blender.

**IMPORTANT:** Generate each item SEPARATELY — one image per item. Keep them simple and clean so the 3D model generator produces a usable mesh.

### G1. bow_starter.png ✅ APPROVED
Simple wooden recurve bow, plain curved wood with a taut string, no ornaments or decorations. A modest starter weapon. Seen from the front, straight on, floating with nothing else in the image. Hand-drawn storybook fantasy style with thick outlines, warm earthy brown tones. Centered on a solid #C87533 orange-brown background.

### G2. quiver_starter.png ✅ APPROVED
Simple brown leather quiver filled with 6-8 arrows, feather fletching visible at the top, a leather strap attached for wearing on the back. Seen from the front, straight on, floating with nothing else in the image. Hand-drawn storybook fantasy style with thick outlines, warm earthy brown tones. Centered on a solid #C87533 orange-brown background.

### G3. sword_short.png
Simple short sword with a straight double-edged blade, plain leather-wrapped grip, basic cross-guard. A starter melee weapon. Seen from the front, straight on, floating with nothing else in the image. Hand-drawn storybook fantasy style with thick outlines, warm earthy brown and grey steel tones. Centered on a solid #C87533 orange-brown background.

### G4. shield_wooden.png
Round wooden shield with iron rim and a simple iron boss in the center, leather arm straps visible on the back side slightly angled. A basic starter shield. Seen from the front, straight on, floating with nothing else in the image. Hand-drawn storybook fantasy style with thick outlines, warm earthy brown tones. Centered on a solid #C87533 orange-brown background.

### G5. staff_wooden.png
Tall wooden mage staff, slightly gnarled natural wood, a simple glowing blue crystal mounted at the top held by twisted wooden branches. A starter magic weapon. Seen from the front, straight on, floating with nothing else in the image. Hand-drawn storybook fantasy style with thick outlines, warm earthy brown tones with blue glow at the top. Centered on a solid #C87533 orange-brown background.

### G6. dagger_iron.png
Simple iron dagger with a short straight blade, plain leather-wrapped handle, small cross-guard. A basic rogue weapon. Seen from the front, straight on, floating with nothing else in the image. Hand-drawn storybook fantasy style with thick outlines, grey steel and brown leather tones. Centered on a solid #C87533 orange-brown background.
