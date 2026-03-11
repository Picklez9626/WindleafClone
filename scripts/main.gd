extends Node2D
## Main scene script — sets up the ground tilemap with placeholder tiles at runtime.

@onready var ground: TileMapLayer = $Ground


func _ready() -> void:
	_setup_tileset()
	_fill_ground()


func _setup_tileset() -> void:
	var tileset := TileSet.new()
	tileset.tile_size = Vector2i(64, 64)

	# Grass tile (source 0)
	var grass_img := Image.create(64, 64, false, Image.FORMAT_RGBA8)
	grass_img.fill(Color(0.35, 0.55, 0.25))
	for i in range(50):
		var px := randi() % 64
		var py := randi() % 64
		grass_img.set_pixel(px, py, Color(0.3, 0.50, 0.20))
	var grass_tex := ImageTexture.create_from_image(grass_img)

	var grass_source := TileSetAtlasSource.new()
	grass_source.texture = grass_tex
	grass_source.texture_region_size = Vector2i(64, 64)
	grass_source.create_tile(Vector2i(0, 0))
	tileset.add_source(grass_source, 0)

	# Dirt tile (source 1)
	var dirt_img := Image.create(64, 64, false, Image.FORMAT_RGBA8)
	dirt_img.fill(Color(0.55, 0.40, 0.25))
	for i in range(30):
		var px := randi() % 64
		var py := randi() % 64
		dirt_img.set_pixel(px, py, Color(0.50, 0.36, 0.22))
	var dirt_tex := ImageTexture.create_from_image(dirt_img)

	var dirt_source := TileSetAtlasSource.new()
	dirt_source.texture = dirt_tex
	dirt_source.texture_region_size = Vector2i(64, 64)
	dirt_source.create_tile(Vector2i(0, 0))
	tileset.add_source(dirt_source, 1)

	ground.tile_set = tileset


func _fill_ground() -> void:
	# Fill a 30x30 area. Dirt cross-path through center, grass elsewhere.
	for x in range(-15, 15):
		for y in range(-15, 15):
			if abs(x) <= 1 or abs(y) <= 1:
				ground.set_cell(Vector2i(x, y), 1, Vector2i(0, 0))
			else:
				ground.set_cell(Vector2i(x, y), 0, Vector2i(0, 0))
