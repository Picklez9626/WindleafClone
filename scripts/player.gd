extends CharacterBody2D
## Player controller with WASD 8-direction movement.
## Supports 5 directional sprites: N, S, E, NE, SE
## (W/NW/SW mirror E/NE/SE via flip_h)

const SPEED := 800.0

## Current facing direction as a string: "N", "S", "E", "NE", "SE"
## West-facing variants are handled by flipping the sprite horizontally.
var facing_direction: String = "S"
var facing_flipped: bool = false

## Number of occluding objects the player is currently behind.
var _occluder_count: int = 0

@onready var sprite: Sprite2D = $Sprite2D
@onready var silhouette: Sprite2D = $Silhouette


func _ready() -> void:
	add_to_group("player")
	# Generate a placeholder texture if the sprite has none
	if sprite and sprite.texture == null:
		var img := Image.create(24, 32, false, Image.FORMAT_RGBA8)
		for y in range(32):
			for x in range(24):
				if y < 8:
					img.set_pixel(x, y, Color(0.87, 0.72, 0.53))  # Head
				elif y < 24:
					img.set_pixel(x, y, Color(0.3, 0.55, 0.3))  # Torso
				else:
					img.set_pixel(x, y, Color(0.45, 0.32, 0.2))  # Legs
		sprite.texture = ImageTexture.create_from_image(img)
	# Share the same texture with the silhouette
	if silhouette and sprite:
		silhouette.texture = sprite.texture
	_update_silhouette()


func _physics_process(_delta: float) -> void:
	var input_dir := Vector2.ZERO
	input_dir.x = Input.get_axis("move_left", "move_right")
	input_dir.y = Input.get_axis("move_up", "move_down")

	if input_dir.length() > 0.0:
		input_dir = input_dir.normalized()
		_update_facing(input_dir)

	velocity = input_dir * SPEED
	move_and_slide()

	# Keep silhouette in sync with main sprite
	if silhouette and sprite:
		silhouette.flip_h = sprite.flip_h


## Called by occluder objects when the player enters their occlusion area.
func enter_occlusion() -> void:
	_occluder_count += 1
	_update_silhouette()


## Called by occluder objects when the player leaves their occlusion area.
func exit_occlusion() -> void:
	_occluder_count = max(0, _occluder_count - 1)
	_update_silhouette()


func _update_silhouette() -> void:
	if silhouette:
		silhouette.visible = _occluder_count > 0


func _update_facing(dir: Vector2) -> void:
	var angle := dir.angle()
	var deg := rad_to_deg(angle)

	facing_flipped = false

	if deg >= -22.5 and deg < 22.5:
		facing_direction = "E"
	elif deg >= 22.5 and deg < 67.5:
		facing_direction = "SE"
	elif deg >= 67.5 and deg < 112.5:
		facing_direction = "S"
	elif deg >= 112.5 and deg < 157.5:
		facing_direction = "SE"
		facing_flipped = true
	elif deg >= 157.5 or deg < -157.5:
		facing_direction = "E"
		facing_flipped = true
	elif deg >= -157.5 and deg < -112.5:
		facing_direction = "NE"
		facing_flipped = true
	elif deg >= -112.5 and deg < -67.5:
		facing_direction = "N"
	elif deg >= -67.5 and deg < -22.5:
		facing_direction = "NE"

	if sprite:
		sprite.flip_h = facing_flipped
