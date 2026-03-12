extends SceneTree
## Rebuilds the starter village scene with proper layout, roads, transitions, and object placement.
## Run: C:\Godot\Godot_v4.4.1-stable_win64_console.exe --path C:\Work\New\Hobby\Windleaf --headless --script res://scripts/rebuild_village.gd

const TILE_PX := 256
const HALF := 30  # half-extent in tiles (60x60 grid)
const TILEMAP_OFFSET := Vector2(-128, -128)

# Base tile IDs
const GRASS := 0
const DIRT := 1
const STONE := 2

# Grass↔Stone edge transitions (direction = where STONE is relative to this tile)
const GS_N := 4       # stone on north edge
const GS_S := 5       # stone on south edge
const GS_E := 6       # stone on east edge
const GS_W := 7       # stone on west edge
# Grass↔Stone corner transitions (direction = where stone approaches from)
const GS_NE := 8
const GS_NW := 9
const GS_SE := 10
const GS_SW := 11
# Grass↔Stone elbows (stone fills 2 adjacent sides + inner corner, grass in opposite corner)
const GS_ELBOW_NW := 70
const GS_ELBOW_NE := 71
const GS_ELBOW_SW := 72
const GS_ELBOW_SE := 73

# Isometric fence step vectors (derived from existing scene placement)
const FENCE_A := Vector2(-190, -98)   # fence_down step: goes upper-left in screen
const FENCE_B := Vector2(193, -98)    # fence_right step: goes upper-right in screen

var ac := Vector2i(0, 0)  # atlas coords (always 0,0 for single-tile sources)


func _initialize() -> void:
	print("Rebuilding Windleaf starter village...")

	# Load existing scene to preserve the tileset (with all embedded ImageTextures)
	var old_packed: PackedScene = load("res://scenes/main.tscn")
	if old_packed == null:
		printerr("Failed to load main.tscn")
		quit(1)
		return
	var old_scene = old_packed.instantiate()
	var tileset: TileSet = old_scene.get_node("Ground").tile_set
	old_scene.queue_free()

	# === Build new scene ===
	var root := Node2D.new()
	root.name = "Main"
	root.set_script(load("res://scripts/main.gd"))

	# Ground layer — grass base
	var ground := TileMapLayer.new()
	ground.name = "Ground"
	ground.position = TILEMAP_OFFSET
	ground.tile_set = tileset
	root.add_child(ground)
	ground.owner = root

	# Roads layer — stone roads + transitions (renders on top of grass)
	var roads := TileMapLayer.new()
	roads.name = "Roads"
	roads.position = TILEMAP_OFFSET
	roads.tile_set = tileset
	root.add_child(roads)
	roads.owner = root

	# Paint terrain
	_paint_ground(ground)
	var road_tiles := _paint_roads(roads)
	_paint_transitions(roads, road_tiles)

	# Ground-level decorations (farm fields — flat, always behind objects)
	var ground_decor := Node2D.new()
	ground_decor.name = "GroundDecor"
	root.add_child(ground_decor)
	ground_decor.owner = root
	_place_farm_fields(ground_decor, root)

	# Objects container (y-sorted for depth ordering)
	var objects := Node2D.new()
	objects.name = "Objects"
	objects.y_sort_enabled = true
	root.add_child(objects)
	objects.owner = root

	# Buildings
	var buildings := Node2D.new()
	buildings.name = "Buildings"
	buildings.y_sort_enabled = true
	objects.add_child(buildings)
	buildings.owner = root
	_place_buildings(buildings, root)

	# Decorations
	var decorations := Node2D.new()
	decorations.name = "Decorations"
	decorations.y_sort_enabled = true
	objects.add_child(decorations)
	decorations.owner = root

	# Trees (z_index=1 so they draw over fences)
	var trees := Node2D.new()
	trees.name = "Trees"
	trees.y_sort_enabled = true
	trees.z_index = 1
	decorations.add_child(trees)
	trees.owner = root
	_place_trees(trees, root)

	# Fences
	var fences := Node2D.new()
	fences.name = "Fences"
	decorations.add_child(fences)
	fences.owner = root
	_place_fences(fences, root)

	# Misc decorations (lanterns, benches, wells, etc.)
	var misc := Node2D.new()
	misc.name = "Misc"
	misc.y_sort_enabled = true
	decorations.add_child(misc)
	misc.owner = root
	_place_misc(misc, root)

	# Player
	var player = (load("res://scenes/player.tscn") as PackedScene).instantiate()
	player.position = Vector2(0, 300)
	objects.add_child(player)
	player.owner = root

	# UI Layer
	var ui := CanvasLayer.new()
	ui.name = "UILayer"
	root.add_child(ui)
	ui.owner = root
	var hotbar = (load("res://scenes/hotbar.tscn") as PackedScene).instantiate()
	ui.add_child(hotbar)
	hotbar.owner = root

	# Pack and save
	var packed := PackedScene.new()
	var err := packed.pack(root)
	if err != OK:
		printerr("Failed to pack scene: ", err)
		quit(1)
		return
	err = ResourceSaver.save(packed, "res://scenes/main.tscn")
	if err != OK:
		printerr("Failed to save scene: ", err)
		quit(1)
		return

	print("Village rebuilt! Open main.tscn in Godot editor to see it.")
	quit()


# =====================================================================
# TERRAIN PAINTING
# =====================================================================

func _paint_ground(ground: TileMapLayer) -> void:
	for x in range(-HALF, HALF):
		for y in range(-HALF, HALF):
			ground.set_cell(Vector2i(x, y), GRASS, ac)


func _paint_roads(roads: TileMapLayer) -> Dictionary:
	var road_tiles := {}

	# Helper lambda
	var add = func(x: int, y: int):
		var pos := Vector2i(x, y)
		roads.set_cell(pos, STONE, ac)
		road_tiles[pos] = true

	# === Central plaza — stone ring around ancient tree ===
	# Center (0,0) stays grass (tree sits there)
	for pos in [
		Vector2i(-1, -1), Vector2i(0, -1), Vector2i(1, -1),
		Vector2i(-1, 0),                    Vector2i(1, 0),
		Vector2i(-1, 1),  Vector2i(0, 1),  Vector2i(1, 1),
	]:
		roads.set_cell(pos, STONE, ac)
		road_tiles[pos] = true

	# === Main cross roads (stone, 1 tile wide) ===
	# North road
	for y in range(-12, -1):
		add.call(0, y)
	# South road
	for y in range(2, 12):
		add.call(0, y)
	# East road
	for x in range(2, 12):
		add.call(x, 0)
	# West road
	for x in range(-12, -1):
		add.call(x, 0)

	# === Branch: Inn (NE) ===
	# North spur off E road at x=8
	for y in range(-6, 0):
		add.call(8, y)
	# East extension to inn entrance
	for x in range(9, 12):
		add.call(x, -6)

	# === Branch: Blacksmith (NW) ===
	# North spur off W road at x=-7
	for y in range(-5, 0):
		add.call(-7, y)
	# West spur to blacksmith entrance
	for x in range(-9, -7):
		add.call(x, -5)

	# === Branch: Market/shops (south off E road) ===
	for y in range(1, 4):
		add.call(4, y)

	# === Branch: Farm path (SW) ===
	# West at y=6 from main S road
	for x in range(-8, 0):
		add.call(x, 6)
	# South spur toward farm gate
	for y in range(7, 9):
		add.call(-8, y)

	# === Branch: Training ground (SE) ===
	# East at y=5 from main S road
	for x in range(1, 8):
		add.call(x, 5)
	# South spur into training ground
	for y in range(6, 8):
		add.call(7, y)

	return road_tiles


func _paint_transitions(roads: TileMapLayer, road_tiles: Dictionary) -> void:
	"""Place grass↔stone transition tiles around all road edges."""
	var all_dirs := [
		Vector2i(0, -1), Vector2i(0, 1), Vector2i(1, 0), Vector2i(-1, 0),
		Vector2i(1, -1), Vector2i(-1, -1), Vector2i(1, 1), Vector2i(-1, 1),
	]
	var placed := {}

	for pos in road_tiles:
		for d in all_dirs:
			var n: Vector2i = pos + d
			if road_tiles.has(n) or placed.has(n):
				continue

			# Check cardinal neighbors of candidate tile n
			var has_n := road_tiles.has(n + Vector2i(0, -1))
			var has_s := road_tiles.has(n + Vector2i(0, 1))
			var has_e := road_tiles.has(n + Vector2i(1, 0))
			var has_w := road_tiles.has(n + Vector2i(-1, 0))

			var tile_id := -1

			# Two perpendicular neighbors → corner
			if has_s and has_e:
				tile_id = GS_SE
			elif has_s and has_w:
				tile_id = GS_SW
			elif has_n and has_e:
				tile_id = GS_NE
			elif has_n and has_w:
				tile_id = GS_NW
			# Single neighbor → edge
			elif has_s:
				tile_id = GS_S
			elif has_n:
				tile_id = GS_N
			elif has_e:
				tile_id = GS_E
			elif has_w:
				tile_id = GS_W
			# No cardinal neighbors → check diagonals for elbow
			else:
				var has_se := road_tiles.has(n + Vector2i(1, 1))
				var has_sw := road_tiles.has(n + Vector2i(-1, 1))
				var has_ne := road_tiles.has(n + Vector2i(1, -1))
				var has_nw := road_tiles.has(n + Vector2i(-1, -1))
				if has_se:
					tile_id = GS_ELBOW_SE
				elif has_sw:
					tile_id = GS_ELBOW_SW
				elif has_ne:
					tile_id = GS_ELBOW_NE
				elif has_nw:
					tile_id = GS_ELBOW_NW

			if tile_id >= 0:
				roads.set_cell(n, tile_id, ac)
				placed[n] = true


# =====================================================================
# FARM FIELDS (flat ground decorations, render below objects)
# =====================================================================

func _place_farm_fields(parent: Node, root: Node) -> void:
	var tilled = "res://scenes/objects/farm_field_tilled.tscn"
	var grown = "res://scenes/objects/farm_field_grown.tscn"

	# Farm diamond center ≈ (-1590, 1860) based on fence geometry
	# 3x3 grid: rows of tilled / grown / tilled
	var cx := -1590.0
	var cy := 1860.0
	var dx := 350.0  # column spacing
	var dy := 300.0  # row spacing
	var idx := 0

	# Row 1: tilled
	for col in range(-1, 2):
		idx += 1
		_inst(parent, root, tilled, "FarmTilled%d" % idx,
			Vector2(cx + col * dx, cy - dy))

	# Row 2: grown
	for col in range(-1, 2):
		idx += 1
		_inst(parent, root, grown, "FarmGrown%d" % idx,
			Vector2(cx + col * dx, cy))

	# Row 3: tilled
	for col in range(-1, 2):
		idx += 1
		_inst(parent, root, tilled, "FarmTilled%d" % idx,
			Vector2(cx + col * dx, cy + dy))


# =====================================================================
# BUILDINGS
# =====================================================================

func _place_buildings(parent: Node, root: Node) -> void:
	# Inn — NE area, road leads to entrance from the west
	# Tile (11,-6) → world (2816, -1536). Place slightly south so entrance aligns with road.
	_inst(parent, root, "res://scenes/objects/inn_building.tscn",
		"InnBuilding", Vector2(2816, -1500))

	# Blacksmith — NW area
	# Road ends at tile (-9,-5) → world (-2304, -1280). Place west of road end.
	_inst(parent, root, "res://scenes/objects/blacksmith.tscn",
		"Blacksmith", Vector2(-2400, -1280))

	# Shop 01 — south of E road, near market spur
	# Market road at tile (4, 1-3) → world (1024, 256-768)
	_inst(parent, root, "res://scenes/objects/shop_building_01.tscn",
		"ShopBuilding01", Vector2(1100, 600))

	# Shop 02 — further south along market road
	_inst(parent, root, "res://scenes/objects/shop_building_02.tscn",
		"ShopBuilding02", Vector2(1200, 900))

	# Shop 03 — west of N road, north side of village
	_inst(parent, root, "res://scenes/objects/shop_building_03.tscn",
		"ShopBuilding03", Vector2(-500, -700))


# =====================================================================
# TREES — border ring + interior accents
# =====================================================================

func _place_trees(parent: Node, root: Node) -> void:
	var L01 = "res://scenes/objects/tree_large_01.tscn"
	var L02 = "res://scenes/objects/tree_large_02.tscn"
	var PIN = "res://scenes/objects/tree_pine_01.tscn"
	var WIL = "res://scenes/objects/enchanted_willow.tscn"
	var WIA = "res://scenes/objects/enchanted_willow_alt.tscn"
	var SML = "res://scenes/objects/tree_small_01.tscn"

	# Ancient Tree — village center landmark
	_inst(parent, root, "res://scenes/objects/ancient_tree.tscn",
		"AncientTree", Vector2(0, 0))

	var idx := 0

	# ---- FOREST BORDER ----
	# Dense tree ring at ~2800-3600px from center
	# Gaps at road exits: N(x≈0), S(x≈0), E(y≈0), W(y≈0)
	var border := [
		# North border (y ≈ -2800 to -3400)
		[L02, Vector2(-2700, -2900)],
		[WIL, Vector2(-2100, -3100)],
		[L01, Vector2(-1500, -2800)],
		[PIN, Vector2(-900, -3000)],
		[L02, Vector2(-500, -3200)],
		# gap at x≈0 for N road
		[PIN, Vector2(500, -3100)],
		[L01, Vector2(1000, -2900)],
		[WIA, Vector2(1600, -3200)],
		[L02, Vector2(2200, -3000)],
		[PIN, Vector2(2800, -2800)],

		# South border (y ≈ 2800 to 3400)
		[L01, Vector2(-2800, 3000)],
		[PIN, Vector2(-2200, 3200)],
		[WIL, Vector2(-1600, 2900)],
		[L02, Vector2(-1000, 3100)],
		[L01, Vector2(-400, 3300)],
		# gap at x≈0 for S road
		[PIN, Vector2(500, 3200)],
		[L02, Vector2(1100, 2900)],
		[WIA, Vector2(1700, 3100)],
		[L01, Vector2(2300, 3000)],
		[PIN, Vector2(2900, 3200)],

		# East border (x ≈ 2800 to 3400)
		[L02, Vector2(3000, -2400)],
		[PIN, Vector2(3200, -1800)],
		[L01, Vector2(2900, -1200)],
		[WIL, Vector2(3100, -600)],
		# gap at y≈0 for E road
		[L02, Vector2(3000, 600)],
		[PIN, Vector2(3200, 1200)],
		[L01, Vector2(2900, 1800)],
		[WIA, Vector2(3100, 2400)],

		# West border (x ≈ -2800 to -3400)
		[L01, Vector2(-3100, -2300)],
		[WIA, Vector2(-2900, -1700)],
		[PIN, Vector2(-3200, -1100)],
		[L02, Vector2(-3000, -500)],
		# gap at y≈0 for W road
		[L01, Vector2(-3100, 500)],
		[PIN, Vector2(-2900, 1100)],
		[L02, Vector2(-3200, 1700)],
		[WIL, Vector2(-3000, 2300)],

		# Corner clusters (dense, fill the diagonal gaps)
		# NE
		[L02, Vector2(2800, -2700)],
		[PIN, Vector2(3200, -2900)],
		[L01, Vector2(3000, -3300)],
		# NW
		[WIL, Vector2(-2900, -2800)],
		[L02, Vector2(-3300, -2600)],
		[PIN, Vector2(-3100, -3100)],
		# SE
		[L01, Vector2(2900, 2700)],
		[PIN, Vector2(3300, 2900)],
		[L02, Vector2(3100, 3200)],
		# SW
		[WIA, Vector2(-2800, 2800)],
		[L01, Vector2(-3200, 2600)],
		[PIN, Vector2(-3000, 3100)],

		# Outer ring (further out, fills the edges)
		[L02, Vector2(-3600, -1400)],
		[L01, Vector2(-3600, 0)],
		[PIN, Vector2(-3600, 1400)],
		[L02, Vector2(3600, -1500)],
		[L01, Vector2(3600, 100)],
		[PIN, Vector2(3600, 1500)],
		[L01, Vector2(-1400, -3500)],
		[L02, Vector2(0, -3600)],
		[PIN, Vector2(1400, -3500)],
		[L01, Vector2(-1400, 3500)],
		[L02, Vector2(100, 3600)],
		[PIN, Vector2(1500, 3500)],
	]

	for entry in border:
		idx += 1
		_inst(parent, root, entry[0], "BorderTree%d" % idx, entry[1])

	# ---- INTERIOR TREES ----
	# Scattered within the village for atmosphere (not blocking roads)
	var interior := [
		# Along N road sides
		[SML, Vector2(400, -1800)],
		[PIN, Vector2(-500, -2200)],
		# Near blacksmith
		[L01, Vector2(-2000, -1800)],
		[SML, Vector2(-1600, -800)],
		# Near inn
		[L02, Vector2(2200, -2200)],
		[SML, Vector2(3000, -800)],
		# Along S road
		[SML, Vector2(400, 1600)],
		[PIN, Vector2(-400, 2200)],
		# Near market
		[SML, Vector2(1600, 400)],
		# West side accent
		[WIL, Vector2(-1800, 600)],
		[SML, Vector2(-2200, -200)],
		# SE area near training ground
		[PIN, Vector2(2400, 1000)],
		[L02, Vector2(1400, 2200)],
	]

	idx = 0
	for entry in interior:
		idx += 1
		_inst(parent, root, entry[0], "InteriorTree%d" % idx, entry[1])


# =====================================================================
# FENCES — farm enclosure + training ground enclosure
# =====================================================================

func _place_fences(parent: Node, root: Node) -> void:
	var fd = "res://scenes/objects/fence_down.tscn"
	var fr = "res://scenes/objects/fence_right.tscn"

	var fd_idx := 0
	var fr_idx := 0

	# ---- FARM FENCE (SW area) ----
	# Diamond with origin P at bottom/south corner
	# Edges go along FENCE_A (upper-left) and FENCE_B (upper-right)
	var farm_P := Vector2(-1500, 2450)
	var farm_na := 7   # fence_down segments along A axis
	var farm_nb := 5   # fence_right segments along B axis

	# Bottom-left edge: fence_down from P going along A
	for i in range(farm_na):
		fd_idx += 1
		_inst(parent, root, fd, "FarmFD%d" % fd_idx,
			farm_P + FENCE_A * i)

	# Bottom-right edge: fence_right from P going along B
	for i in range(farm_nb):
		fr_idx += 1
		_inst(parent, root, fr, "FarmFR%d" % fr_idx,
			farm_P + FENCE_B * i)

	# Top-left edge: fence_right from (P + na*A) going along B
	var farm_TL := farm_P + FENCE_A * farm_na
	for i in range(farm_nb):
		fr_idx += 1
		_inst(parent, root, fr, "FarmFR%d" % fr_idx,
			farm_TL + FENCE_B * i)

	# Top-right edge: fence_down from (P + nb*B) going along A
	# Skip segments 3-4 for the gate (entrance from road)
	var farm_TR := farm_P + FENCE_B * farm_nb
	for i in range(farm_na):
		if i == 3 or i == 4:
			continue  # gate opening
		fd_idx += 1
		_inst(parent, root, fd, "FarmFD%d" % fd_idx,
			farm_TR + FENCE_A * i)

	# ---- TRAINING GROUND FENCE (SE area) ----
	var train_P := Vector2(2100, 1900)
	var train_na := 5
	var train_nb := 4

	# Bottom-left edge
	for i in range(train_na):
		fd_idx += 1
		_inst(parent, root, fd, "TrainFD%d" % fd_idx,
			train_P + FENCE_A * i)

	# Bottom-right edge
	for i in range(train_nb):
		fr_idx += 1
		_inst(parent, root, fr, "TrainFR%d" % fr_idx,
			train_P + FENCE_B * i)

	# Top-left edge
	var train_TL := train_P + FENCE_A * train_na
	for i in range(train_nb):
		fr_idx += 1
		_inst(parent, root, fr, "TrainFR%d" % fr_idx,
			train_TL + FENCE_B * i)

	# Top-right edge (gate at segments 2-3)
	var train_TR := train_P + FENCE_B * train_nb
	for i in range(train_na):
		if i == 2 or i == 3:
			continue  # gate
		fd_idx += 1
		_inst(parent, root, fd, "TrainFD%d" % fd_idx,
			train_TR + FENCE_A * i)


# =====================================================================
# MISC DECORATIONS
# =====================================================================

func _place_misc(parent: Node, root: Node) -> void:
	# Guardian Statue — south of ancient tree, overlooking the plaza
	_inst(parent, root, "res://scenes/objects/guardian_statue.tscn",
		"GuardianStatue", Vector2(-100, 550))

	# Stone Well — northeast of center plaza, near the E road
	_inst(parent, root, "res://scenes/objects/stone_well.tscn",
		"StoneWell", Vector2(500, -350))

	# Moon Well — west side, mystical feel
	_inst(parent, root, "res://scenes/objects/moon_well.tscn",
		"MoonWell", Vector2(-600, 250))

	# Merchant Cart — market area near shops
	_inst(parent, root, "res://scenes/objects/merchant_cart.tscn",
		"MerchantCart", Vector2(1400, 350))

	# Signpost — east of center, at plaza edge pointing to destinations
	_inst(parent, root, "res://scenes/objects/signpost.tscn",
		"Signpost", Vector2(350, -200))

	# Campfire — near the inn, travelers' gathering spot
	_inst(parent, root, "res://scenes/objects/campfire.tscn",
		"Campfire", Vector2(2500, -1100))

	# Training Dummies — inside the training ground fence
	_inst(parent, root, "res://scenes/objects/training_dummy.tscn",
		"TrainingDummy1", Vector2(1900, 1450))
	_inst(parent, root, "res://scenes/objects/training_dummy.tscn",
		"TrainingDummy2", Vector2(2100, 1350))
	_inst(parent, root, "res://scenes/objects/training_dummy.tscn",
		"TrainingDummy3", Vector2(2300, 1450))

	# Street Lanterns — along main roads, offset ~200px to the side
	var lantern = "res://scenes/objects/street_lantern.tscn"
	var lanterns := [
		Vector2(200, -900),     # N road
		Vector2(200, -1800),    # N road further
		Vector2(200, 900),      # S road
		Vector2(200, 1800),     # S road further
		Vector2(1200, -200),    # E road
		Vector2(2200, -200),    # E road further
		Vector2(-1200, -200),   # W road
		Vector2(-2200, -200),   # W road further
		Vector2(2300, -1400),   # Near inn
		Vector2(-2200, -1200),  # Near blacksmith
	]
	var li := 0
	for pos in lanterns:
		li += 1
		_inst(parent, root, lantern, "Lantern%d" % li, pos)

	# Wooden Benches — resting spots
	_inst(parent, root, "res://scenes/objects/wooden_bench.tscn",
		"Bench1", Vector2(500, 200))
	_inst(parent, root, "res://scenes/objects/wooden_bench.tscn",
		"Bench2", Vector2(-400, -300))
	_inst(parent, root, "res://scenes/objects/wooden_bench.tscn",
		"Bench3", Vector2(2600, -1400))
	_inst(parent, root, "res://scenes/objects/wooden_bench.tscn",
		"Bench4", Vector2(1300, 1100))

	# Wooden Barrels — near inn (storage)
	_inst(parent, root, "res://scenes/objects/wooden_barrel.tscn",
		"Barrel1", Vector2(2700, -1200))
	_inst(parent, root, "res://scenes/objects/wooden_barrel.tscn",
		"Barrel2", Vector2(2800, -1300))

	# Wooden Crates — near blacksmith (materials)
	_inst(parent, root, "res://scenes/objects/wooden_crate.tscn",
		"Crate1", Vector2(-2200, -1000))
	_inst(parent, root, "res://scenes/objects/wooden_crate.tscn",
		"Crate2", Vector2(-2300, -1100))

	# Bushes — scattered naturally
	var b01 = "res://scenes/objects/bush_01.tscn"
	var b02 = "res://scenes/objects/bush_02.tscn"
	var bushes := [
		[b01, "Bush1", Vector2(700, -1300)],
		[b02, "Bush2", Vector2(-600, -1500)],
		[b01, "Bush3", Vector2(1800, 200)],
		[b02, "Bush4", Vector2(-1100, 900)],
		[b01, "Bush5", Vector2(600, 1500)],
		[b02, "Bush6", Vector2(-1500, -300)],
		[b01, "Bush7", Vector2(2700, -700)],
		[b02, "Bush8", Vector2(-2100, 500)],
	]
	for b in bushes:
		_inst(parent, root, b[0], b[1], b[2])

	# Rock features
	_inst(parent, root, "res://scenes/objects/rock_cluster.tscn",
		"RockCluster1", Vector2(1700, -900))
	_inst(parent, root, "res://scenes/objects/rock_formation_01.tscn",
		"RockFormation1", Vector2(-1300, 700))

	# Crystal Cluster — mystical accent near ancient tree
	_inst(parent, root, "res://scenes/objects/crystal_cluster.tscn",
		"CrystalCluster", Vector2(-350, 200))

	# Rune Stone — near center
	_inst(parent, root, "res://scenes/objects/rune_stone.tscn",
		"RuneStone", Vector2(400, 500))

	# Mushroom Cluster — shady forest edge
	_inst(parent, root, "res://scenes/objects/mushroom_cluster.tscn",
		"MushroomCluster", Vector2(-800, 1500))

	# Magical Flower Patches — color accents
	_inst(parent, root, "res://scenes/objects/magical_flower_patch.tscn",
		"FlowerPatch1", Vector2(600, -100))
	_inst(parent, root, "res://scenes/objects/magical_flower_patch.tscn",
		"FlowerPatch2", Vector2(-400, -500))
	_inst(parent, root, "res://scenes/objects/magical_flower_patch.tscn",
		"FlowerPatch3", Vector2(900, 1300))

	# Clutter Clump — near inn
	_inst(parent, root, "res://scenes/objects/clutter_clump.tscn",
		"ClutterClump", Vector2(2600, -1500))


# =====================================================================
# HELPER
# =====================================================================

func _inst(parent: Node, root: Node, path: String, node_name: String, pos: Vector2) -> void:
	var scene = load(path) as PackedScene
	if scene == null:
		printerr("Missing scene: ", path)
		return
	var inst = scene.instantiate()
	inst.name = node_name
	inst.position = pos
	parent.add_child(inst)
	inst.owner = root
