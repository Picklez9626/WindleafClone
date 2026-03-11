extends Camera2D
## Smooth follow camera with optional zoom controls.

## How quickly the camera catches up to the target (lower = smoother).
@export var smoothing_speed: float = 5.0

## Zoom limits
@export var zoom_min: float = 0.5
@export var zoom_max: float = 3.0
@export var zoom_step: float = 0.1

var target_zoom: float = 1.0


func _ready() -> void:
	target_zoom = zoom.x


func _process(delta: float) -> void:
	# Smooth zoom interpolation
	var current_zoom := lerpf(zoom.x, target_zoom, smoothing_speed * delta)
	zoom = Vector2(current_zoom, current_zoom)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.pressed:
			if mb.button_index == MOUSE_BUTTON_WHEEL_UP:
				target_zoom = clampf(target_zoom + zoom_step, zoom_min, zoom_max)
			elif mb.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				target_zoom = clampf(target_zoom - zoom_step, zoom_min, zoom_max)
