extends SceneTree
## Removes all non-grass tiles from the Ground layer (corridors, turns, etc.)
## Preserves grass (id=0) and all child nodes (farm fields).
## Run: C:\Godot\Godot_v4.4.1-stable_win64_console.exe --path C:\Work\New\Hobby\Windleaf --headless --script res://scripts/clear_ground_corridors.gd

func _initialize() -> void:
	var packed: PackedScene = load("res://scenes/main.tscn")
	var scene := packed.instantiate()
	var ground: TileMapLayer = scene.get_node("Ground")

	var removed := 0
	for c in ground.get_used_cells():
		if ground.get_cell_source_id(c) != 0:  # not grass
			print("Removing (%d, %d) source_id=%d" % [c.x, c.y, ground.get_cell_source_id(c)])
			ground.erase_cell(c)
			removed += 1

	print("Removed %d corridor tiles from Ground layer." % removed)

	var new_packed := PackedScene.new()
	new_packed.pack(scene)
	ResourceSaver.save(new_packed, "res://scenes/main.tscn")
	print("Saved.")
	scene.queue_free()
	quit()
