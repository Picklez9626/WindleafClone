# Image Generation Prompts for Windleaf
Save all images to: C:\Work\New\Hobby\Windleaf\assets\img\
The filename for each image is listed next to the ### heading (e.g. "### 1. grass.png" means save as C:\Work\New\Hobby\Windleaf\assets\img\grass.png).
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

## DONE generating? Tell me and I'll process them!
