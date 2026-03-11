extends SceneTree
## Builds the village scene centered at (0,0) with symmetric tree rows and transition tiles.
## Run: C:\Godot\Godot_v4.4.1-stable_win64_console.exe --path C:\Work\New\Hobby\Windleaf --headless --script res://scripts/build_village.gd

const TILE_PX := 256
const FOREST_HALF := 30          # half-extent in tiles
const TILEMAP_OFFSET := Vector2(-128, -128)  # centers cell(0,0) at world (0,0)

# Tree placement
const TREE_SPACING := 280.0      # px between tree centers
const TREE_COUNT := 10           # trees per side per row
const TREE_START_X := 1400.0     # first tree X from center (clears ancient tree canopy at 4x)
const TREE_ROW_Y := 300.0        # distance from road center to tree row


func _initialize() -> void:
	printerr("BUILD SCRIPT DISABLED — scene is manually edited. See top of file to re-enable.")
	quit(1)
	return
	# --- Uncomment below to rebuild ---
	print("Building village scene...")
	var scene := _build_scene()

	var packed := PackedScene.new()
	var err := packed.pack(scene)
	if err != OK:
		printerr("Failed to pack scene: ", err)
		quit(1)
		return

	err = ResourceSaver.save(packed, "res://scenes/main.tscn")
	if err != OK:
		printerr("Failed to save scene: ", err)
		quit(1)
		return

	print("Done! scenes/main.tscn rebuilt — centered at (0,0).")
	quit()


func _build_scene() -> Node2D:
	var root := Node2D.new()
	root.name = "Main"
	root.set_script(load("res://scripts/main.gd"))

	var tileset := _create_tileset()

	# Ground layer — grass base
	var ground := TileMapLayer.new()
	ground.name = "Ground"
	ground.position = TILEMAP_OFFSET
	ground.tile_set = tileset
	root.add_child(ground)
	ground.owner = root

	# Roads layer — stone roads on top
	var roads := TileMapLayer.new()
	roads.name = "Roads"
	roads.position = TILEMAP_OFFSET
	roads.tile_set = tileset
	root.add_child(roads)
	roads.owner = root

	# Paint tiles
	_paint_terrain(ground, roads)

	# Objects container (y-sorted)
	var objects := Node2D.new()
	objects.name = "Objects"
	objects.y_sort_enabled = true
	root.add_child(objects)
	objects.owner = root

	# Trees container
	var trees := Node2D.new()
	trees.name = "Trees"
	trees.y_sort_enabled = true
	objects.add_child(trees)
	trees.owner = root

	# Decorations container
	var decorations := Node2D.new()
	decorations.name = "Decorations"
	decorations.y_sort_enabled = true
	objects.add_child(decorations)
	decorations.owner = root

	# Ancient Tree — world center
	_add_sprite(trees, root, "res://assets/img/trees/ancient_tree_nobg.png",
		Vector2(0, 0), Vector2(4, 4), "AncientTree")

	# Guardian Statue — just south of center
	_add_sprite(decorations, root, "res://assets/img/decorations/guardian_statue_nobg.png",
		Vector2(0, 350), Vector2(0.35, 0.35), "GuardianStatue")

	# Symmetric tree rows along E/W road
	_place_tree_rows(trees, root)

	# Player
	var player := (load("res://scenes/player.tscn") as PackedScene).instantiate()
	player.position = Vector2(0, 0)
	objects.add_child(player)
	player.owner = root

	# UI Layer
	var ui := CanvasLayer.new()
	ui.name = "UILayer"
	root.add_child(ui)
	ui.owner = root

	var hotbar := (load("res://scenes/hotbar.tscn") as PackedScene).instantiate()
	ui.add_child(hotbar)
	hotbar.owner = root

	return root


func _place_tree_rows(parent: Node, scene_owner: Node) -> void:
	"""Place TREE_COUNT trees on each side of the E/W road, above and below."""
	var tex_path := "res://assets/img/trees/tree_large_02_nobg.png"
	var scale := Vector2(0.5, 0.5)
	var idx := 0

	for i in range(TREE_COUNT):
		var x_offset: float = TREE_START_X + i * TREE_SPACING

		# Right side, above road
		idx += 1
		_add_sprite(parent, scene_owner, tex_path,
			Vector2(x_offset, -TREE_ROW_Y), scale, "TreeRow_R_Top_%d" % idx)

		# Right side, below road
		idx += 1
		_add_sprite(parent, scene_owner, tex_path,
			Vector2(x_offset, TREE_ROW_Y), scale, "TreeRow_R_Bot_%d" % idx)

		# Left side, above road (mirrored)
		idx += 1
		_add_sprite(parent, scene_owner, tex_path,
			Vector2(-x_offset, -TREE_ROW_Y), scale, "TreeRow_L_Top_%d" % idx)

		# Left side, below road (mirrored)
		idx += 1
		_add_sprite(parent, scene_owner, tex_path,
			Vector2(-x_offset, TREE_ROW_Y), scale, "TreeRow_L_Bot_%d" % idx)


func _create_tileset() -> TileSet:
	var tileset := TileSet.new()
	tileset.tile_size = Vector2i(TILE_PX, TILE_PX)

	var paths := [
		"res://assets/img/tiles/grass.png",        # ID 0
		"res://assets/img/tiles/dirt_path.png",     # ID 1
		"res://assets/img/tiles/stone_floor.png",   # ID 2
		"res://assets/img/tiles/water.png",         # ID 3
	]
	for i in range(paths.size()):
		var tex: Texture2D = load(paths[i])
		if tex == null:
			printerr("Missing texture: ", paths[i])
			continue
		var img := tex.get_image()
		img.resize(TILE_PX, TILE_PX, Image.INTERPOLATE_BILINEAR)
		var resized := ImageTexture.create_from_image(img)

		var src := TileSetAtlasSource.new()
		src.texture = resized
		src.texture_region_size = Vector2i(TILE_PX, TILE_PX)
		src.create_tile(Vector2i(0, 0))
		tileset.add_source(src, i)

	# Transition tiles: 8 per terrain pair (N, S, E, W, NE, NW, SE, SW)
	var transition_sets := [
		["grass_stone", 4],
		["grass_dirt", 12],
		["dirt_stone", 20],
	]
	var dir_names := ["north", "south", "east", "west", "ne_corner", "nw_corner", "se_corner", "sw_corner"]
	for ts in transition_sets:
		var label: String = ts[0]
		var base_id: int = ts[1]
		for i in range(dir_names.size()):
			var path := "res://assets/img/transitions/%s/T_%s_%s.png" % [label, label, dir_names[i]]
			var tex: Texture2D = load(path)
			if tex == null:
				printerr("Missing transition: ", path)
				continue
			var img := tex.get_image()
			img.resize(TILE_PX, TILE_PX, Image.INTERPOLATE_BILINEAR)
			var resized := ImageTexture.create_from_image(img)
			var src := TileSetAtlasSource.new()
			src.texture = resized
			src.texture_region_size = Vector2i(TILE_PX, TILE_PX)
			src.create_tile(Vector2i(0, 0))
			tileset.add_source(src, base_id + i)

	# Corridor tiles: 2 per terrain pair (ew_corridor, ns_corridor)
	# IDs: 28-29 grass_stone, 30-31 grass_dirt, 32-33 dirt_stone
	# End cap tiles: 4 per terrain pair (end_north, end_south, end_east, end_west)
	# IDs: 34-37 grass_stone, 38-41 grass_dirt, 42-45 dirt_stone
	var corridor_sets := [
		["grass_stone", 28],
		["grass_dirt", 30],
		["dirt_stone", 32],
	]
	var corridor_dirs := ["ew_corridor", "ns_corridor"]
	for cs in corridor_sets:
		var label: String = cs[0]
		var base_id: int = cs[1]
		for i in range(corridor_dirs.size()):
			var path := "res://assets/img/transitions/%s/T_%s_%s.png" % [label, label, corridor_dirs[i]]
			var tex: Texture2D = load(path)
			if tex == null:
				printerr("Missing corridor: ", path)
				continue
			var img := tex.get_image()
			img.resize(TILE_PX, TILE_PX, Image.INTERPOLATE_BILINEAR)
			var resized := ImageTexture.create_from_image(img)
			var src := TileSetAtlasSource.new()
			src.texture = resized
			src.texture_region_size = Vector2i(TILE_PX, TILE_PX)
			src.create_tile(Vector2i(0, 0))
			tileset.add_source(src, base_id + i)

	# End cap tiles: 4 per terrain pair
	var endcap_sets := [
		["grass_stone", 34],
		["grass_dirt", 38],
		["dirt_stone", 42],
	]
	var endcap_dirs := ["end_north", "end_south", "end_east", "end_west"]
	for es in endcap_sets:
		var label: String = es[0]
		var base_id: int = es[1]
		for i in range(endcap_dirs.size()):
			var path := "res://assets/img/transitions/%s/T_%s_%s.png" % [label, label, endcap_dirs[i]]
			var tex: Texture2D = load(path)
			if tex == null:
				printerr("Missing end cap: ", path)
				continue
			var img := tex.get_image()
			img.resize(TILE_PX, TILE_PX, Image.INTERPOLATE_BILINEAR)
			var resized := ImageTexture.create_from_image(img)
			var src := TileSetAtlasSource.new()
			src.texture = resized
			src.texture_region_size = Vector2i(TILE_PX, TILE_PX)
			src.create_tile(Vector2i(0, 0))
			tileset.add_source(src, base_id + i)

	return tileset


func _paint_terrain(ground: TileMapLayer, roads: TileMapLayer) -> void:
	var ac := Vector2i(0, 0)

	# Grass everywhere
	for x in range(-FOREST_HALF, FOREST_HALF):
		for y in range(-FOREST_HALF, FOREST_HALF):
			ground.set_cell(Vector2i(x, y), 0, ac)

	var road_tiles := {}

	# Stone cross-roads — 1 tile wide, 4 cardinal directions
	# North road (negative Y = up)
	for y in range(-FOREST_HALF, 0):
		roads.set_cell(Vector2i(0, y), 2, ac)
		road_tiles[Vector2i(0, y)] = true
	# South road
	for y in range(1, FOREST_HALF):
		roads.set_cell(Vector2i(0, y), 2, ac)
		road_tiles[Vector2i(0, y)] = true
	# East road
	for x in range(1, FOREST_HALF):
		roads.set_cell(Vector2i(x, 0), 2, ac)
		road_tiles[Vector2i(x, 0)] = true
	# West road
	for x in range(-FOREST_HALF, 0):
		roads.set_cell(Vector2i(x, 0), 2, ac)
		road_tiles[Vector2i(x, 0)] = true

	# Clear center — grass under ancient tree (radius ~2 tiles)
	for x in range(-2, 3):
		for y in range(-2, 3):
			if sqrt(float(x * x + y * y)) <= 2.2:
				roads.erase_cell(Vector2i(x, y))
				road_tiles.erase(Vector2i(x, y))

	# Place grass↔stone transitions around roads
	_place_transitions(roads, road_tiles, 4, ac)


func _place_transitions(layer: TileMapLayer, source_tiles: Dictionary, base_id: int, ac: Vector2i) -> void:
	"""Place transition tiles around edges of source_tiles."""
	var all_dirs := [
		Vector2i(0, -1), Vector2i(0, 1), Vector2i(1, 0), Vector2i(-1, 0),
		Vector2i(1, -1), Vector2i(-1, -1), Vector2i(1, 1), Vector2i(-1, 1),
	]
	var placed := {}
	for pos in source_tiles:
		for d in all_dirs:
			var n: Vector2i = pos + d
			if source_tiles.has(n) or placed.has(n):
				continue
			var has_south := source_tiles.has(n + Vector2i(0, 1))
			var has_north := source_tiles.has(n + Vector2i(0, -1))
			var has_east := source_tiles.has(n + Vector2i(1, 0))
			var has_west := source_tiles.has(n + Vector2i(-1, 0))

			var tile_id := -1
			# Corners (two adjacent sides)
			if has_south and has_east:
				tile_id = base_id + 6  # se_corner
			elif has_south and has_west:
				tile_id = base_id + 7  # sw_corner
			elif has_north and has_east:
				tile_id = base_id + 4  # ne_corner
			elif has_north and has_west:
				tile_id = base_id + 5  # nw_corner
			# Edges (one side)
			elif has_south:
				tile_id = base_id + 1  # south
			elif has_north:
				tile_id = base_id + 0  # north
			elif has_east:
				tile_id = base_id + 2  # east
			elif has_west:
				tile_id = base_id + 3  # west

			if tile_id >= 0:
				layer.set_cell(n, tile_id, ac)
				placed[n] = true


func _add_sprite(parent: Node, scene_owner: Node, tex_path: String, pos: Vector2, sc: Vector2, node_name: String) -> void:
	var tex: Texture2D = load(tex_path)
	if tex == null:
		printerr("Missing: ", tex_path)
		return
	var spr := Sprite2D.new()
	spr.name = node_name
	spr.texture = tex
	spr.position = pos
	spr.scale = sc
	spr.offset = Vector2(0, -tex.get_size().y / 2.0)
	parent.add_child(spr)
	spr.owner = scene_owner
