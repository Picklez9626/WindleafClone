extends AudioStreamPlayer2D
## Loops audio with a configurable pause between plays.
## Resets parent sprite animation to frame 0 each loop to stay in sync.

@export var delay_seconds: float = 2.0
@export var start_offset: float = 0.0

func _ready() -> void:
	finished.connect(_on_finished)
	if autoplay:
		stop()
		_sync_play()

func _on_finished() -> void:
	await get_tree().create_timer(delay_seconds).timeout
	_sync_play()

func _sync_play() -> void:
	var parent := get_parent()
	if parent is Sprite2D:
		parent.frame = 0
	play(start_offset)
