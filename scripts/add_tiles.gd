extends SceneTree
## Adds corridor, end cap, and cap tiles to the existing TileSet in main.tscn.
## Run: C:\Godot\Godot_v4.4.1-stable_win64_console.exe --path C:\Work\New\Hobby\Windleaf --headless --script res://scripts/add_tiles.gd

const TILE_PX := 256

# New tiles to add: [path, id]
var NEW_TILES := [
	# Corridors
	["res://assets/img/transitions/grass_stone/T_grass_stone_ew_corridor.png", 28],
	["res://assets/img/transitions/grass_stone/T_grass_stone_ns_corridor.png", 29],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_ew_corridor.png", 30],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_ns_corridor.png", 31],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_ew_corridor.png", 32],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_ns_corridor.png", 33],
	# End caps
	["res://assets/img/transitions/grass_stone/T_grass_stone_end_north.png", 34],
	["res://assets/img/transitions/grass_stone/T_grass_stone_end_south.png", 35],
	["res://assets/img/transitions/grass_stone/T_grass_stone_end_east.png", 36],
	["res://assets/img/transitions/grass_stone/T_grass_stone_end_west.png", 37],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_end_north.png", 38],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_end_south.png", 39],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_end_east.png", 40],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_end_west.png", 41],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_end_north.png", 42],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_end_south.png", 43],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_end_east.png", 44],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_end_west.png", 45],
	# Caps (road ends with full-width base connecting to road)
	["res://assets/img/transitions/grass_stone/T_grass_stone_cap_north.png", 46],
	["res://assets/img/transitions/grass_stone/T_grass_stone_cap_south.png", 47],
	["res://assets/img/transitions/grass_stone/T_grass_stone_cap_east.png", 48],
	["res://assets/img/transitions/grass_stone/T_grass_stone_cap_west.png", 49],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_cap_north.png", 50],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_cap_south.png", 51],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_cap_east.png", 52],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_cap_west.png", 53],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_cap_north.png", 54],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_cap_south.png", 55],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_cap_east.png", 56],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_cap_west.png", 57],
	# Cap2 (full-width stone, only corners rounded — no corridor narrowing)
	["res://assets/img/transitions/grass_stone/T_grass_stone_cap2_north.png", 58],
	["res://assets/img/transitions/grass_stone/T_grass_stone_cap2_south.png", 59],
	["res://assets/img/transitions/grass_stone/T_grass_stone_cap2_east.png", 60],
	["res://assets/img/transitions/grass_stone/T_grass_stone_cap2_west.png", 61],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_cap2_north.png", 62],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_cap2_south.png", 63],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_cap2_east.png", 64],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_cap2_west.png", 65],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_cap2_north.png", 66],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_cap2_south.png", 67],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_cap2_east.png", 68],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_cap2_west.png", 69],
	# Elbows (stone on 2 adjacent sides, grass in opposite corner — for road turns)
	["res://assets/img/transitions/grass_stone/T_grass_stone_elbow_nw.png", 70],
	["res://assets/img/transitions/grass_stone/T_grass_stone_elbow_ne.png", 71],
	["res://assets/img/transitions/grass_stone/T_grass_stone_elbow_sw.png", 72],
	["res://assets/img/transitions/grass_stone/T_grass_stone_elbow_se.png", 73],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_elbow_nw.png", 74],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_elbow_ne.png", 75],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_elbow_sw.png", 76],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_elbow_se.png", 77],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_elbow_nw.png", 78],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_elbow_ne.png", 79],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_elbow_sw.png", 80],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_elbow_se.png", 81],
	# Corridor turns (L-shaped bends, edges match corridor tiles)
	["res://assets/img/transitions/grass_stone/T_grass_stone_turn_ne.png", 82],
	["res://assets/img/transitions/grass_stone/T_grass_stone_turn_nw.png", 83],
	["res://assets/img/transitions/grass_stone/T_grass_stone_turn_se.png", 84],
	["res://assets/img/transitions/grass_stone/T_grass_stone_turn_sw.png", 85],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_turn_ne.png", 86],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_turn_nw.png", 87],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_turn_se.png", 88],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_turn_sw.png", 89],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_turn_ne.png", 90],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_turn_nw.png", 91],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_turn_se.png", 92],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_turn_sw.png", 93],
	# T-intersections (3-way junctions, edges match corridor tiles)
	["res://assets/img/transitions/grass_stone/T_grass_stone_tee_north.png", 94],
	["res://assets/img/transitions/grass_stone/T_grass_stone_tee_south.png", 95],
	["res://assets/img/transitions/grass_stone/T_grass_stone_tee_east.png", 96],
	["res://assets/img/transitions/grass_stone/T_grass_stone_tee_west.png", 97],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_tee_north.png", 98],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_tee_south.png", 99],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_tee_east.png", 100],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_tee_west.png", 101],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_tee_north.png", 102],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_tee_south.png", 103],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_tee_east.png", 104],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_tee_west.png", 105],
	# Crossroads (4-way junction)
	["res://assets/img/transitions/grass_stone/T_grass_stone_cross.png", 106],
	["res://assets/img/transitions/grass_dirt/T_grass_dirt_cross.png", 107],
	["res://assets/img/transitions/dirt_stone/T_dirt_stone_cross.png", 108],
]


func _initialize() -> void:
	print("Adding new tiles to existing scene...")

	# Load existing scene
	var packed: PackedScene = load("res://scenes/main.tscn")
	if packed == null:
		printerr("Failed to load main.tscn")
		quit(1)
		return

	var scene := packed.instantiate()

	# Get the TileMapLayer to access the tileset
	var ground: TileMapLayer = scene.get_node("Ground")
	if ground == null:
		printerr("Ground TileMapLayer not found")
		quit(1)
		return

	var tileset: TileSet = ground.tile_set
	if tileset == null:
		printerr("TileSet not found")
		quit(1)
		return

	# Add new tile sources
	var added := 0
	for entry in NEW_TILES:
		var path: String = entry[0]
		var id: int = entry[1]

		# Skip if already exists
		if tileset.has_source(id):
			print("Skipping ID %d (already exists)" % id)
			continue

		var tex: Texture2D = load(path)
		if tex == null:
			printerr("Missing texture: ", path)
			continue

		var img := tex.get_image()
		img.resize(TILE_PX, TILE_PX, Image.INTERPOLATE_BILINEAR)
		var resized := ImageTexture.create_from_image(img)

		var src := TileSetAtlasSource.new()
		src.texture = resized
		src.texture_region_size = Vector2i(TILE_PX, TILE_PX)
		src.create_tile(Vector2i(0, 0))
		tileset.add_source(src, id)
		print("Added tile ID %d: %s" % [id, path])
		added += 1

	# Re-pack and save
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

	print("Done! Added %d new tiles." % added)
	quit()
