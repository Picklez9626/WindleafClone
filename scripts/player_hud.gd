extends Control
## Player HUD — Style 2 (Fantasy Warm)
## Displays player name, level, HP bar, and MP bar in the top-left corner.

@export var player_name: String = "Windleaf"
@export var player_level: int = 12
@export var hp_current: int = 362
@export var hp_max: int = 500
@export var mp_current: int = 138
@export var mp_max: int = 250

const BAR_WIDTH := 190
const BAR_HEIGHT := 12
const BAR_MARGIN := 5

var hp_bar_fill: ColorRect
var mp_bar_fill: ColorRect
var hp_label: Label
var mp_label: Label
var name_label: Label


func _ready() -> void:
	offset_left = 12
	offset_top = 12

	# Name + Level
	name_label = Label.new()
	name_label.text = "%s  Lv. %d" % [player_name, player_level]
	name_label.add_theme_font_size_override("font_size", 15)
	name_label.add_theme_color_override("font_color", Color(0.94, 0.90, 0.78))
	name_label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.8))
	name_label.add_theme_constant_override("shadow_offset_x", 0)
	name_label.add_theme_constant_override("shadow_offset_y", 1)
	add_child(name_label)

	# HP bar
	var hp_y := 24.0
	_create_bar(hp_y, Color(0.77, 0.29, 0.16), Color(0.54, 0.16, 0.07), true)

	# MP bar
	var mp_y := hp_y + BAR_HEIGHT + BAR_MARGIN
	_create_bar(mp_y, Color(0.16, 0.41, 0.66), Color(0.09, 0.22, 0.38), false)

	_update_bars()


func _create_bar(y_pos: float, color_top: Color, _color_bottom: Color, is_hp: bool) -> void:
	# Background
	var bg := Panel.new()
	bg.position = Vector2(0, y_pos)
	bg.size = Vector2(BAR_WIDTH, BAR_HEIGHT)
	var bg_style := StyleBoxFlat.new()
	bg_style.bg_color = Color(0.08, 0.05, 0.02, 0.7)
	bg_style.border_color = Color(0.63, 0.51, 0.31, 0.4)
	bg_style.border_width_top = 1
	bg_style.border_width_bottom = 1
	bg_style.border_width_left = 1
	bg_style.border_width_right = 1
	bg_style.corner_radius_top_left = 2
	bg_style.corner_radius_top_right = 2
	bg_style.corner_radius_bottom_left = 2
	bg_style.corner_radius_bottom_right = 2
	bg_style.content_margin_left = 1
	bg_style.content_margin_right = 1
	bg_style.content_margin_top = 1
	bg_style.content_margin_bottom = 1
	bg.add_theme_stylebox_override("panel", bg_style)
	add_child(bg)

	# Fill bar
	var fill := ColorRect.new()
	fill.position = Vector2(1, 1)
	fill.size = Vector2(BAR_WIDTH - 2, BAR_HEIGHT - 2)
	fill.color = color_top
	bg.add_child(fill)

	# Text overlay (right-aligned inside bar)
	var text := Label.new()
	text.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	text.position = Vector2(0, 0)
	text.size = Vector2(BAR_WIDTH - 4, BAR_HEIGHT)
	text.add_theme_font_size_override("font_size", 9)
	text.add_theme_color_override("font_color", Color(1, 1, 1, 0.7))
	text.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9))
	text.add_theme_constant_override("shadow_offset_x", 0)
	text.add_theme_constant_override("shadow_offset_y", 1)
	bg.add_child(text)

	if is_hp:
		hp_bar_fill = fill
		hp_label = text
	else:
		mp_bar_fill = fill
		mp_label = text


func _update_bars() -> void:
	var hp_ratio := float(hp_current) / float(hp_max) if hp_max > 0 else 0.0
	var mp_ratio := float(mp_current) / float(mp_max) if mp_max > 0 else 0.0
	hp_bar_fill.size.x = (BAR_WIDTH - 2) * hp_ratio
	mp_bar_fill.size.x = (BAR_WIDTH - 2) * mp_ratio
	hp_label.text = "%d / %d" % [hp_current, hp_max]
	mp_label.text = "%d / %d" % [mp_current, mp_max]


func set_hp(current: int, maximum: int) -> void:
	hp_current = current
	hp_max = maximum
	_update_bars()


func set_mp(current: int, maximum: int) -> void:
	mp_current = current
	mp_max = maximum
	_update_bars()
