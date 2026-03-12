extends Sprite2D
## Simple NPC idle animation — cycles through spritesheet frames.

@export var fps: float = 10.0

var _timer: float = 0.0
var _total_frames: int = 0

func _ready() -> void:
	_total_frames = hframes * vframes

func _process(delta: float) -> void:
	_timer += delta
	if _timer >= 1.0 / fps:
		_timer -= 1.0 / fps
		frame = (frame + 1) % _total_frames
