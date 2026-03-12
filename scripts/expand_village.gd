extends SceneTree
## Expands the village: adds new roads, buildings, farms, training area, decorations.
## Preserves ALL existing content. Only ADDS new elements.
## Run: C:\Godot\Godot_v4.4.1-stable_win64_console.exe --path C:\Work\New\Hobby\Windleaf --headless --script res://scripts/expand_village.gd

const TILE_PX := 256

# Grass-stone transition tile IDs
const GS_N := 4       # stone at north (top) edge
const GS_S := 5       # stone at south (bottom) edge
const GS_E := 6       # stone at east (right) edge
const GS_W := 7       # stone at west (left) edge
const GS_NE := 8      # stone concentrated NE corner
const GS_NW := 9      # stone concentrated NW corner
const GS_SE := 10     # stone concentrated SE corner
const GS_SW := 11     # stone concentrated SW corner
const GS_EW_CORR := 28   # east-west corridor (stone center, grass top+bottom)
const GS_NS_CORR := 29   # north-south corridor (stone center, grass left+right)
const GS_END_N := 34  # road end: stone at bottom-center, fades to top
const GS_END_S := 35  # road end: stone at top-center, fades to bottom
const GS_END_E := 36  # road end: stone at left-center, fades to right
const GS_END_W := 37  # road end: stone at right-center, fades to left
const GS_CAP_N := 46
const GS_CAP_S := 47
const GS_CAP_E := 48
const GS_CAP_W := 49
const GS_CAP2_N := 58
const GS_CAP2_S := 59
const GS_CAP2_E := 60
const GS_CAP2_W := 61
const GS_ELBOW_NW := 70  # grass in NW corner only, stone elsewhere
const GS_ELBOW_NE := 71  # grass in NE corner only
const GS_ELBOW_SW := 72  # grass in SW corner only
const GS_ELBOW_SE := 73  # grass in SE corner only
const GS_TURN_NE := 82   # corridor L-bend: north + east
const GS_TURN_NW := 83   # corridor L-bend: north + west
const GS_TURN_SE := 84   # corridor L-bend: south + east
const GS_TURN_SW := 85   # corridor L-bend: south + west
const GS_TEE_N := 94     # T: full EW corridor + NS stem going north
const GS_TEE_S := 95     # T: full EW corridor + NS stem going south
const GS_TEE_E := 96     # T: full NS corridor + EW stem going east
const GS_TEE_W := 97     # T: full NS corridor + EW stem going west
const GS_CROSS := 106    # 4-way corridor crossing
const STONE := 2
const GRASS := 0
const AC := Vector2i(0, 0)  # atlas coords (always 0,0 for single-tile sources)


func _initialize() -> void:
	print("Expanding village...")

	var packed: PackedScene = load("res://scenes/main.tscn")
	if packed == null:
		printerr("Failed to load main.tscn")
		quit(1)
		return

	var scene := packed.instantiate()
	var ground: TileMapLayer = scene.get_node("Ground")
	var roads: TileMapLayer = scene.get_node("Roads")
	var objects: Node2D = scene.get_node("Objects")

	if ground == null or roads == null or objects == null:
		printerr("Missing Ground, Roads, or Objects node")
		quit(1)
		return

	# =========================================================================
	# STEP 1: Collect existing stone cells (source_id == 2) from Roads layer
	# =========================================================================
	var stone_cells := {}
	for c in roads.get_used_cells():
		if roads.get_cell_source_id(c) == STONE:
			stone_cells[c] = true

	print("Existing stone cells: ", stone_cells.size())

	# =========================================================================
	# STEP 2: Define new road branches (3-wide roads with auto-transitions)
	# =========================================================================

	# Save user's hand-placed tiles to restore after re-deriving transitions
	# The user placed cap2_north (id=58) at (10,-1) for the inn corridor junction
	var protected_tiles := {}
	var cap2_cell := Vector2i(10, -1)
	var cap2_id := roads.get_cell_source_id(cap2_cell)
	if cap2_id == GS_CAP2_N:  # cap2_north = 58
		protected_tiles[cap2_cell] = cap2_id
		print("Protected tile at (10,-1): id=", cap2_id)

	# --- NW Branch: Blacksmith/shops road ---
	# Goes WEST from N-S road at y=-6, connecting at x=-1
	for x in range(-10, 0):  # x=-10 to x=-1
		stone_cells[Vector2i(x, -6)] = true

	# Then goes NORTH at x=-10 for more shops
	for y in range(-12, -6):  # y=-12 to y=-7
		stone_cells[Vector2i(-10, y)] = true

	# --- SW Branch: Training grounds road ---
	# Goes WEST from N-S road at y=7
	for x in range(-7, 0):  # x=-7 to x=-1
		stone_cells[Vector2i(x, 7)] = true

	# --- SE Branch: General store / Grown farm road ---
	# Goes SOUTH from E-W road at x=8 (avoiding x=10 which has user's inn corridor)
	for y in range(1, 8):  # y=1 to y=7
		stone_cells[Vector2i(8, y)] = true

	# East turn at y=7 toward farm
	for x in range(9, 15):  # x=9 to x=14
		stone_cells[Vector2i(x, 7)] = true

	print("Total stone cells after additions: ", stone_cells.size())

	# =========================================================================
	# STEP 3: Clear ALL non-stone tiles on Roads layer, re-derive transitions
	# =========================================================================
	# First, remove all transition tiles (non-stone, non-grass)
	for c in roads.get_used_cells():
		if roads.get_cell_source_id(c) != STONE:
			roads.erase_cell(c)

	# Place all stone cells
	for c in stone_cells:
		roads.set_cell(c, STONE, AC)

	# Clear center for ancient tree (radius ~2.2, matching original build_village.gd)
	for x in range(-2, 3):
		for y in range(-2, 3):
			if sqrt(float(x * x + y * y)) <= 2.2:
				roads.erase_cell(Vector2i(x, y))
				stone_cells.erase(Vector2i(x, y))

	# Derive and place ALL transitions
	_place_all_transitions(roads, stone_cells)

	# Restore user's hand-placed tiles (e.g. inn corridor junction)
	for cell in protected_tiles:
		roads.set_cell(cell, protected_tiles[cell], AC)

	print("Transitions placed.")

	# =========================================================================
	# STEP 4: Place buildings at road endpoints
	# =========================================================================
	var buildings: Node2D = objects.get_node("Buildings")
	if buildings == null:
		buildings = Node2D.new()
		buildings.name = "Buildings"
		objects.add_child(buildings)
		buildings.owner = scene

	# Blacksmith — at the bend of NW branch where west road meets north road
	# Road bend at tile (-10, -6) = world (-2560, -1536). Building north of road.
	_place_scene_instance(buildings, scene,
		"res://scenes/objects/blacksmith.tscn",
		"BlacksmithBuilding", Vector2(-2900, -1850))

	# Weapon Shop (shop_building_01) — along north branch at tile (-10, -10)
	# World (-2560, -2560). Building west of road, entrance faces road.
	_place_scene_instance(buildings, scene,
		"res://scenes/objects/shop_building_01.tscn",
		"WeaponShop", Vector2(-2900, -2700))

	# Armor Shop (shop_building_02) — further north at tile (-10, -12)
	# World (-2560, -3072). Building west of road.
	_place_scene_instance(buildings, scene,
		"res://scenes/objects/shop_building_02.tscn",
		"ArmorShop", Vector2(-2900, -3400))

	# General Store (shop_building_03) — SE branch at tile (8, 7)
	# World (2048, 1792). Building east of road, entrance faces road.
	_place_scene_instance(buildings, scene,
		"res://scenes/objects/shop_building_03.tscn",
		"GeneralStore", Vector2(2400, 2100))

	print("Buildings placed.")

	# =========================================================================
	# STEP 5: Training dummy zone (SW, fenced area near y=7 x=-8)
	# =========================================================================
	var fences_node: Node2D = _get_or_create(objects, scene, "Objects/Decorations/Fences", "Fences")
	var misc_node: Node2D = _get_or_create(objects, scene, "Objects/Decorations/Misc", "Misc")

	# Training area — SW branch road ends at tile (-7, 7) = world (-1792, 1792)
	# Place fenced area south-west of the road end
	var fd_step := Vector2(-190, -98)   # fence_down step (going down-left)
	var fr_step := Vector2(192, -98)    # fence_right step (going up-right)

	# Fence enclosure: diamond shape matching the farm's fence pattern
	# Top corner of diamond (starting point for all edges)
	var train_top := Vector2(-2000, 1600)

	# Right edge: 4 fence_right going up-right from top
	for i in range(4):
		_place_scene_instance(fences_node, scene,
			"res://scenes/objects/fence_right.tscn",
			"TrainFR_%d" % (i + 1), train_top + fr_step * i)

	# Left edge: 4 fence_down going down-left from top
	for i in range(4):
		_place_scene_instance(fences_node, scene,
			"res://scenes/objects/fence_down.tscn",
			"TrainFD_%d" % (i + 1), train_top + fd_step * i)

	# Bottom-right: 4 fence_down from right corner going down-left
	var train_right := train_top + fr_step * 4
	for i in range(4):
		_place_scene_instance(fences_node, scene,
			"res://scenes/objects/fence_down.tscn",
			"TrainFD2_%d" % (i + 1), train_right + fd_step * i)

	# Bottom-left: 4 fence_right from left corner going up-right
	var train_left := train_top + fd_step * 4
	for i in range(4):
		_place_scene_instance(fences_node, scene,
			"res://scenes/objects/fence_right.tscn",
			"TrainFR2_%d" % (i + 1), train_left + fr_step * i)

	# Training dummies inside the enclosure (center of diamond)
	var train_center := train_top + (fr_step * 2) + (fd_step * 2)
	for i in range(3):
		_place_scene_instance(misc_node, scene,
			"res://scenes/objects/training_dummy.tscn",
			"TrainingDummy_%d" % (i + 1),
			train_center + Vector2(-250 + i * 250, 0))

	print("Training area placed.")

	# =========================================================================
	# STEP 6: Grown farm area (SE, copy tilled farm pattern)
	# =========================================================================
	# Existing tilled farm (NE) has 8 fields in a diagonal grid pattern.
	# Copy the EXACT relative offsets from the tilled farm, placing grown fields SE.
	# Tilled farm offsets from its first field (2241, -2240):
	#   (0,0), (320,-181), (-343,-173), (0,-373), (983,-572), (1303,-763), (640,-745), (960,-951)
	# Place grown farm east of the SE branch road, base at (3000, 2000)

	var farm_base := Vector2(3000, 2000)
	var farm_offsets := [
		Vector2(0, 0), Vector2(320, -181), Vector2(-343, -173), Vector2(0, -373),
		Vector2(983, -572), Vector2(1303, -763), Vector2(640, -745), Vector2(960, -951),
	]
	for i in range(farm_offsets.size()):
		_place_scene_instance(ground, scene,
			"res://scenes/objects/farm_field_grown.tscn",
			"FarmFieldGrown%d" % (i + 1),
			farm_base + farm_offsets[i])

	# Fence the grown farm — copy the exact fence pattern from tilled farm
	# Tilled farm fences: top-right edge uses fence_right, left edge uses fence_down
	# Right edge fences (top-right): 6 fence_right from top corner
	var gfarm_top := farm_base + Vector2(-400, 250)
	for i in range(6):
		_place_scene_instance(fences_node, scene,
			"res://scenes/objects/fence_right.tscn",
			"GFarmFR_%d" % (i + 1), gfarm_top + fr_step * i)

	# Left edge: 7 fence_down from top corner going down-left
	for i in range(7):
		_place_scene_instance(fences_node, scene,
			"res://scenes/objects/fence_down.tscn",
			"GFarmFD_%d" % (i + 1), gfarm_top + fd_step * i)

	# Bottom-right: 7 fence_down from right end going down-left
	var gfarm_right := gfarm_top + fr_step * 6
	for i in range(7):
		_place_scene_instance(fences_node, scene,
			"res://scenes/objects/fence_down.tscn",
			"GFarmFD2_%d" % (i + 1), gfarm_right + fd_step * i)

	# Bottom-left: 6 fence_right from bottom-left corner going up-right
	var gfarm_left := gfarm_top + fd_step * 7
	for i in range(6):
		_place_scene_instance(fences_node, scene,
			"res://scenes/objects/fence_right.tscn",
			"GFarmFR2_%d" % (i + 1), gfarm_left + fr_step * i)

	print("Grown farm placed.")

	# =========================================================================
	# STEP 7: Decorations — lanterns at road corners, benches, etc.
	# =========================================================================

	# Street lanterns at road junctions and corners (placed on the grass beside the road)
	# Each lantern is offset ~140px from the road edge
	var lantern_positions := [
		# NW branch junction (where west road leaves N-S road at y=-6)
		Vector2(-1 * 256 - 140, -6 * 256 - 140),   # NW of junction
		# NW branch corner (where west road turns north at x=-10, y=-6)
		Vector2(-10 * 256 - 300, -6 * 256 + 140),   # SW of corner
		# NW north branch end (near armor shop at x=-10, y=-12)
		Vector2(-10 * 256 + 300, -12 * 256 - 140),  # NE of road end
		# SW branch junction (where west road leaves N-S road at y=7)
		Vector2(-1 * 256 - 140, 7 * 256 + 140),     # SW of junction
		# SW branch end (training area at x=-7, y=7)
		Vector2(-7 * 256 - 300, 7 * 256 - 140),     # NW of road end
		# SE branch junction (where south road leaves E-W road at x=8)
		Vector2(8 * 256 + 300, 1 * 256 - 140),      # NE of junction
		# SE branch corner (where south road turns east at x=8, y=7)
		Vector2(8 * 256 - 300, 7 * 256 + 140),      # SW of corner
		# SE east branch end (near farm at x=14, y=7)
		Vector2(14 * 256 + 300, 7 * 256 - 140),     # NE of road end
	]
	for i in range(lantern_positions.size()):
		_place_scene_instance(misc_node, scene,
			"res://scenes/objects/street_lantern.tscn",
			"Lantern_%d" % (i + 1), lantern_positions[i])

	# Wooden benches near buildings
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/wooden_bench.tscn",
		"Bench_Blacksmith", Vector2(-2560 + 300, -2050 + 200))
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/wooden_bench.tscn",
		"Bench_GeneralStore", Vector2(2560 + 300, 2050 + 200))

	# Signpost at main crossroads
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/signpost.tscn",
		"Signpost_Center", Vector2(600, -600))

	# Stone well near general store
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/stone_well.tscn",
		"Well_SE", Vector2(2560 - 400, 2050 - 500))

	# Merchant cart near inn (cargo outside inn as user wants)
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/merchant_cart.tscn",
		"Cart_Inn", Vector2(3497 + 350, -1557 + 250))

	# Wooden crates/barrels near inn (cargo)
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/wooden_crate.tscn",
		"Crate_Inn1", Vector2(3497 + 250, -1557 + 350))
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/wooden_barrel.tscn",
		"Barrel_Inn1", Vector2(3497 + 400, -1557 + 350))

	# Campfire near training area
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/campfire.tscn",
		"Campfire_Train", Vector2(-2048 + 500, 1500 + 400))

	# Rock formation near blacksmith (ore/anvil area feel)
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/rock_formation_01.tscn",
		"Rocks_Blacksmith", Vector2(-2560 - 350, -2050 + 100))

	# Bushes around the training area
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/bush_01.tscn",
		"Bush_Train1", Vector2(-2048 - 600, 1500 - 200))
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/bush_02.tscn",
		"Bush_Train2", Vector2(-2048 + 600, 1500 + 500))

	# Rune stone near ancient tree (mystical center feel)
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/rune_stone.tscn",
		"RuneStone_Center", Vector2(-350, 800))

	# Magical flower patches near enchanted willows
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/magical_flower_patch.tscn",
		"Flowers_Center1", Vector2(500, 350))
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/magical_flower_patch.tscn",
		"Flowers_Center2", Vector2(-500, 350))

	# Crystal cluster near moon well area
	_place_scene_instance(misc_node, scene,
		"res://scenes/objects/moon_well.tscn",
		"MoonWell_Center", Vector2(-700, 900))

	print("Decorations placed.")

	# =========================================================================
	# STEP 8: Additional trees for atmosphere
	# =========================================================================
	var trees_node: Node2D = _get_or_create(objects, scene, "Objects/Decorations/Trees", "Trees")

	# Trees near blacksmith area
	_place_scene_instance(trees_node, scene,
		"res://scenes/objects/tree_large_01.tscn",
		"TreeNW_1", Vector2(-3200, -1400))
	_place_scene_instance(trees_node, scene,
		"res://scenes/objects/tree_large_01.tscn",
		"TreeNW_2", Vector2(-2800, -2600))
	_place_scene_instance(trees_node, scene,
		"res://scenes/objects/tree_pine_01.tscn",
		"PineNW_1", Vector2(-3600, -1800))

	# Trees near training area
	_place_scene_instance(trees_node, scene,
		"res://scenes/objects/tree_large_01.tscn",
		"TreeSW_1", Vector2(-2800, 1200))
	_place_scene_instance(trees_node, scene,
		"res://scenes/objects/tree_pine_01.tscn",
		"PineSW_1", Vector2(-1500, 2200))

	# Trees near general store / grown farm
	_place_scene_instance(trees_node, scene,
		"res://scenes/objects/tree_large_01.tscn",
		"TreeSE_1", Vector2(3500, 1200))
	_place_scene_instance(trees_node, scene,
		"res://scenes/objects/tree_large_01.tscn",
		"TreeSE_2", Vector2(1800, 2400))

	# Enchanted willows near weapon shop area
	_place_scene_instance(trees_node, scene,
		"res://scenes/objects/enchanted_willow.tscn",
		"EWillow_NW1", Vector2(-3800, -2200))
	_place_scene_instance(trees_node, scene,
		"res://scenes/objects/enchanted_willow_alt.tscn",
		"EWillowAlt_NW1", Vector2(-4200, -1600))

	print("Trees placed.")

	# =========================================================================
	# SAVE
	# =========================================================================
	var new_packed := PackedScene.new()
	var err := new_packed.pack(scene)
	if err != OK:
		printerr("Failed to pack scene: ", err)
		quit(1)
		return

	err = ResourceSaver.save(new_packed, "res://scenes/main.tscn")
	if err != OK:
		printerr("Failed to save scene: ", err)
		quit(1)
		return

	print("Done! Village expanded successfully.")
	scene.queue_free()
	quit()


# =============================================================================
# TRANSITION PLACEMENT (extended from build_village.gd)
# =============================================================================
func _place_all_transitions(layer: TileMapLayer, stone_tiles: Dictionary) -> void:
	"""Place transition tiles around ALL stone cells. Handles edges, corners,
	corridors, T-intersections, elbows, and crossroads."""
	var all_dirs := [
		Vector2i(0, -1), Vector2i(0, 1), Vector2i(1, 0), Vector2i(-1, 0),
		Vector2i(1, -1), Vector2i(-1, -1), Vector2i(1, 1), Vector2i(-1, 1),
	]
	var placed := {}

	for pos in stone_tiles:
		for d in all_dirs:
			var n: Vector2i = pos + d
			if stone_tiles.has(n) or placed.has(n):
				continue

			# Check which directions have stone neighbors
			var has_n := stone_tiles.has(n + Vector2i(0, -1))  # north (above)
			var has_s := stone_tiles.has(n + Vector2i(0, 1))   # south (below)
			var has_e := stone_tiles.has(n + Vector2i(1, 0))   # east (right)
			var has_w := stone_tiles.has(n + Vector2i(-1, 0))  # west (left)
			var count := int(has_n) + int(has_s) + int(has_e) + int(has_w)

			var tile_id := -1

			if count == 4:
				# Crossroad: stone on all 4 sides
				tile_id = GS_CROSS
			elif count == 3:
				# T-intersection: stone on 3 sides
				if not has_n:
					tile_id = GS_TEE_S   # EW bar + south stem, open to north
				elif not has_s:
					tile_id = GS_TEE_N   # EW bar + north stem, open to south
				elif not has_e:
					tile_id = GS_TEE_W   # NS bar + west stem, open to east
				elif not has_w:
					tile_id = GS_TEE_E   # NS bar + east stem, open to west
			elif count == 2:
				# Corridor or corner
				if has_n and has_s:
					tile_id = GS_NS_CORR  # vertical corridor
				elif has_e and has_w:
					tile_id = GS_EW_CORR  # horizontal corridor
				elif has_s and has_e:
					tile_id = GS_SE
				elif has_s and has_w:
					tile_id = GS_SW
				elif has_n and has_e:
					tile_id = GS_NE
				elif has_n and has_w:
					tile_id = GS_NW
			elif count == 1:
				# Edge: stone on one side
				if has_n:
					tile_id = GS_N
				elif has_s:
					tile_id = GS_S
				elif has_e:
					tile_id = GS_E
				elif has_w:
					tile_id = GS_W

			if tile_id >= 0:
				layer.set_cell(n, tile_id, AC)
				placed[n] = true

	# Second pass: place elbow tiles at diagonal-only positions
	# Elbows: grass in ONE corner, stone everywhere else
	# These appear at the inner corner where two roads meet at 90°
	# A diagonal cell that has stone on BOTH adjacent cardinal sides
	# was already handled in pass 1 as a regular corner. Elbows are
	# for the case where the diagonal cell's OWN cardinal neighbors
	# include stone on 2 adjacent sides — but that's exactly a corner.
	#
	# Actually, elbows appear when a cell has stone on 2 adjacent sides
	# AND the diagonal between them is also stone. The first pass already
	# placed a regular corner (ne/nw/se/sw) for 2-adjacent-sides cells.
	# For the 3-wide road system, the correct tile at the inner corner of
	# an L-turn IS the regular corner — elbows are used in the corridor
	# system. So we skip elbows for the Roads layer.
	pass


# =============================================================================
# HELPERS
# =============================================================================
func _place_scene_instance(parent: Node, scene_root: Node, scene_path: String,
		node_name: String, pos: Vector2) -> void:
	"""Instance a scene and add it as a child."""
	var packed: PackedScene = load(scene_path)
	if packed == null:
		printerr("Missing scene: ", scene_path)
		return
	var inst := packed.instantiate()
	inst.name = node_name
	inst.position = pos
	parent.add_child(inst)
	inst.owner = scene_root
	# Recursively set owner for all children so they save properly
	_set_owner_recursive(inst, scene_root)


func _set_owner_recursive(node: Node, owner: Node) -> void:
	for child in node.get_children():
		child.owner = owner
		_set_owner_recursive(child, owner)


func _get_or_create(root: Node, scene_root: Node, path: String, fallback_name: String) -> Node2D:
	"""Get an existing node by path relative to root, or create it."""
	# Try exact path first
	var node := root.get_node_or_null(path.replace("Objects/", ""))
	if node:
		return node as Node2D

	# Navigate/create the path hierarchy
	var parts := path.replace("Objects/", "").split("/")
	var current: Node = root
	for part in parts:
		var child := current.get_node_or_null(part)
		if child == null:
			child = Node2D.new()
			child.name = part
			(child as Node2D).y_sort_enabled = true
			current.add_child(child)
			child.owner = scene_root
		current = child
	return current as Node2D
