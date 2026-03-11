extends SceneTree
## Scene builder — generates .tscn files for the project.
## Run with: Godot --headless --script res://scripts/build_scenes.gd

func _initialize() -> void:
	print("Building scenes...")
	_build_player_scene()
	_build_hotbar_scene()
	_build_main_scene()
	print("All scenes built successfully.")
	quit(0)


func _build_player_scene() -> void:
	# Root: CharacterBody2D
	var player = CharacterBody2D.new()
	player.name = "Player"

	# Attach player script
	var script = load("res://scripts/player.gd")
	player.set_script(script)

	# Placeholder sprite — a colored rectangle via Sprite2D with a generated texture
	var sprite = Sprite2D.new()
	sprite.name = "Sprite2D"
	var img = Image.create(24, 32, false, Image.FORMAT_RGBA8)
	# Body (green)
	for y in range(0, 32):
		for x in range(0, 24):
			if y < 8:
				# Head area (skin tone)
				img.set_pixel(x, y, Color(0.87, 0.72, 0.53))
			elif y < 24:
				# Torso (earthy green)
				img.set_pixel(x, y, Color(0.3, 0.55, 0.3))
			else:
				# Legs (brown)
				img.set_pixel(x, y, Color(0.45, 0.32, 0.2))
	var tex = ImageTexture.create_from_image(img)
	sprite.texture = tex
	sprite.offset = Vector2(0, -16)  # Anchor at feet
	player.add_child(sprite)
	sprite.owner = player

	# Collision shape
	var collision = CollisionShape2D.new()
	collision.name = "CollisionShape2D"
	var shape = RectangleShape2D.new()
	shape.size = Vector2(20, 12)
	collision.shape = shape
	collision.position = Vector2(0, 0)
	player.add_child(collision)
	collision.owner = player

	# Camera
	var camera = Camera2D.new()
	camera.name = "Camera2D"
	var cam_script = load("res://scripts/camera.gd")
	camera.set_script(cam_script)
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 8.0
	player.add_child(camera)
	camera.owner = player

	# Save
	var scene = PackedScene.new()
	scene.pack(player)
	ResourceSaver.save(scene, "res://scenes/player.tscn")
	print("  -> scenes/player.tscn")


func _build_hotbar_scene() -> void:
	var hotbar = HBoxContainer.new()
	hotbar.name = "Hotbar"
	var script = load("res://scripts/hotbar.gd")
	hotbar.set_script(script)

	var scene = PackedScene.new()
	scene.pack(hotbar)
	ResourceSaver.save(scene, "res://scenes/hotbar.tscn")
	print("  -> scenes/hotbar.tscn")


func _build_main_scene() -> void:
	var root = Node2D.new()
	root.name = "Main"

	# --- TileMapLayer for ground ---
	var tilemap = TileMapLayer.new()
	tilemap.name = "Ground"

	# Create a TileSet with two simple colored tile sources
	var tileset = TileSet.new()
	tileset.tile_size = Vector2i(64, 64)

	# We need to create tile atlas sources from images
	# Source 0: grass (green), Source 1: dirt (brown)
	var grass_img = Image.create(64, 64, false, Image.FORMAT_RGBA8)
	grass_img.fill(Color(0.35, 0.55, 0.25))
	# Add some variation pixels for visual interest
	for i in range(40):
		var px = randi() % 64
		var py = randi() % 64
		grass_img.set_pixel(px, py, Color(0.3, 0.5, 0.2))
	var grass_tex = ImageTexture.create_from_image(grass_img)

	var dirt_img = Image.create(64, 64, false, Image.FORMAT_RGBA8)
	dirt_img.fill(Color(0.55, 0.4, 0.25))
	for i in range(30):
		var px = randi() % 64
		var py = randi() % 64
		dirt_img.set_pixel(px, py, Color(0.5, 0.36, 0.22))
	var dirt_tex = ImageTexture.create_from_image(dirt_img)

	# Atlas source for grass
	var grass_source = TileSetAtlasSource.new()
	grass_source.texture = grass_tex
	grass_source.texture_region_size = Vector2i(64, 64)
	grass_source.create_tile(Vector2i(0, 0))
	var grass_id = tileset.add_source(grass_source)

	# Atlas source for dirt
	var dirt_source = TileSetAtlasSource.new()
	dirt_source.texture = dirt_tex
	dirt_source.texture_region_size = Vector2i(64, 64)
	dirt_source.create_tile(Vector2i(0, 0))
	var dirt_id = tileset.add_source(dirt_source)

	tilemap.tile_set = tileset

	# Fill a 30x30 area with grass, add a dirt path through the middle
	for x in range(-15, 15):
		for y in range(-15, 15):
			# Dirt path: a horizontal and vertical cross pattern
			if abs(x) <= 1 or abs(y) <= 1:
				tilemap.set_cell(Vector2i(x, y), dirt_id, Vector2i(0, 0))
			else:
				tilemap.set_cell(Vector2i(x, y), grass_id, Vector2i(0, 0))

	root.add_child(tilemap)
	tilemap.owner = root

	# --- Player instance ---
	var player_scene = load("res://scenes/player.tscn")
	var player = player_scene.instantiate()
	player.name = "Player"
	player.position = Vector2(0, 0)
	root.add_child(player)
	player.owner = root

	# --- UI Layer ---
	var ui_layer = CanvasLayer.new()
	ui_layer.name = "UILayer"
	root.add_child(ui_layer)
	ui_layer.owner = root

	var hotbar_scene = load("res://scenes/hotbar.tscn")
	var hotbar = hotbar_scene.instantiate()
	hotbar.name = "Hotbar"
	ui_layer.add_child(hotbar)
	hotbar.owner = root

	# Save
	var scene = PackedScene.new()
	scene.pack(root)
	ResourceSaver.save(scene, "res://scenes/main.tscn")
	print("  -> scenes/main.tscn")
