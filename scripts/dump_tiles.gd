extends SceneTree
## Dumps all tile placements from Ground and Roads layers to understand the current layout.
## Run: C:\Godot\Godot_v4.4.1-stable_win64_console.exe --path C:\Work\New\Hobby\Windleaf --headless --script res://scripts/dump_tiles.gd

func _initialize() -> void:
	var packed: PackedScene = load("res://scenes/main.tscn")
	if packed == null:
		printerr("Failed to load main.tscn")
		quit(1)
		return

	var scene := packed.instantiate()

	# Dump Ground layer
	var ground: TileMapLayer = scene.get_node("Ground")
	if ground:
		print("=== GROUND LAYER ===")
		print("Position: ", ground.position)
		var cells := ground.get_used_cells()
		print("Total cells: ", cells.size())
		# Sort by position for readability
		var sorted_cells := []
		for c in cells:
			var src := ground.get_cell_source_id(c)
			sorted_cells.append({"x": c.x, "y": c.y, "src": src})
		# Print all non-grass tiles (src != 0) - these are the interesting ones
		print("\n--- Non-grass tiles on Ground ---")
		for entry in sorted_cells:
			if entry["src"] != 0:
				print("  (%d, %d) -> source_id=%d" % [entry["x"], entry["y"], entry["src"]])

	# Dump Roads layer
	var roads: TileMapLayer = scene.get_node("Roads")
	if roads:
		print("\n=== ROADS LAYER ===")
		print("Position: ", roads.position)
		var cells := roads.get_used_cells()
		print("Total cells: ", cells.size())
		var sorted_cells := []
		for c in cells:
			var src := roads.get_cell_source_id(c)
			sorted_cells.append({"x": c.x, "y": c.y, "src": src})
		print("\n--- All tiles on Roads ---")
		for entry in sorted_cells:
			print("  (%d, %d) -> source_id=%d" % [entry["x"], entry["y"], entry["src"]])

	scene.queue_free()
	quit()
