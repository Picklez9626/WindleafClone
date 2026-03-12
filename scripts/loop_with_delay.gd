extends AudioStreamPlayer2D
## Loops audio with a configurable pause between plays.

@export var delay_seconds: float = 2.0
@export var start_offset: float = 0.0

func _ready() -> void:
	finished.connect(_on_finished)
	if autoplay:
		stop()
		play(start_offset)

func _on_finished() -> void:
	await get_tree().create_timer(delay_seconds).timeout
	play(start_offset)
