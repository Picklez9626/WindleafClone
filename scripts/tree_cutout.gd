extends Sprite2D
## Occlusion cutout — attach to any Sprite2D that should become transparent
## when the player walks behind it. Add an Area2D child named "OcclusionArea"
## with a CollisionShape2D/CollisionPolygon2D to define the detection zone.
##
## Requires a ShaderMaterial with shaders/tree_cutout.gdshader on this sprite.
## The material must be local to scene (resource_local_to_scene = true) so
## each instance gets its own shader parameters.

var _player: Node2D = null
var _occluder_count: int = 0


func _ready() -> void:
	# Ensure each instance has its own material copy
	if material:
		material = material.duplicate()

	var area := get_node_or_null("OcclusionArea")
	if area and area is Area2D:
		area.body_entered.connect(_on_body_entered)
		area.body_exited.connect(_on_body_exited)


func _process(_delta: float) -> void:
	if _occluder_count > 0 and _player and material:
		material.set_shader_parameter("player_pos", _player.global_position)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		_player = body
		_occluder_count += 1
		if material:
			material.set_shader_parameter("player_behind", true)


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		_occluder_count = max(0, _occluder_count - 1)
		if _occluder_count == 0:
			_player = null
			if material:
				material.set_shader_parameter("player_behind", false)
