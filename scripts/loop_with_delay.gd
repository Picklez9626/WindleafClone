extends AudioStreamPlayer2D
## Loops audio with a configurable pause between plays.
## Resets parent sprite animation to frame 0 each loop to stay in sync.
## Optionally fades out before the track ends to avoid abrupt cutoffs.

@export var delay_seconds: float = 2.0
@export var start_offset: float = 0.0
@export var fade_out_duration: float = 0.0

var _base_volume_db: float
var _fading: bool = false

func _ready() -> void:
	_base_volume_db = volume_db
	finished.connect(_on_finished)
	if autoplay:
		stop()
		_sync_play()

func _process(_delta: float) -> void:
	if not playing or fade_out_duration <= 0.0:
		return
	var time_left := stream.get_length() - get_playback_position()
	if time_left <= fade_out_duration and not _fading:
		_fading = true
		var tween := create_tween()
		tween.tween_property(self, "volume_db", -40.0, time_left).set_ease(Tween.EASE_IN)

func _on_finished() -> void:
	volume_db = _base_volume_db
	_fading = false
	await get_tree().create_timer(delay_seconds).timeout
	_sync_play()

func _sync_play() -> void:
	var parent := get_parent()
	if parent is Sprite2D:
		parent.frame = 0
	play(start_offset)
