extends HBoxContainer
## Basic hotbar UI with 8 slots — Style B (Minimal Flat).
## Responds to 1-8 (primary), Shift+1-8 (secondary), Ctrl+1-8 (tertiary).

const SLOT_COUNT := 8
const SLOT_SIZE := Vector2(44, 44)
const SLOT_MARGIN := 2

var slots: Array[Panel] = []


func _ready() -> void:
	add_theme_constant_override("separation", SLOT_MARGIN)
	anchor_left = 0.5
	anchor_right = 0.5
	anchor_top = 1.0
	anchor_bottom = 1.0
	offset_left = -(SLOT_SIZE.x * SLOT_COUNT + SLOT_MARGIN * (SLOT_COUNT - 1)) / 2.0
	offset_right = (SLOT_SIZE.x * SLOT_COUNT + SLOT_MARGIN * (SLOT_COUNT - 1)) / 2.0
	offset_top = -(SLOT_SIZE.y + 20)
	offset_bottom = -20
	grow_horizontal = Control.GROW_DIRECTION_BOTH

	for i in range(SLOT_COUNT):
		var slot := Panel.new()
		slot.custom_minimum_size = SLOT_SIZE

		# Style: dark flat box with subtle border
		var style := StyleBoxFlat.new()
		style.bg_color = Color(0.0, 0.0, 0.0, 0.6)
		style.border_color = Color(1.0, 1.0, 1.0, 0.08)
		style.border_width_top = 1
		style.border_width_bottom = 1
		style.border_width_left = 1
		style.border_width_right = 1
		style.corner_radius_top_left = 3
		style.corner_radius_top_right = 3
		style.corner_radius_bottom_left = 3
		style.corner_radius_bottom_right = 3
		slot.add_theme_stylebox_override("panel", style)

		add_child(slot)
		slots.append(slot)

		# Key number — bottom right
		var label := Label.new()
		label.text = str(i + 1)
		label.add_theme_font_size_override("font_size", 10)
		label.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0, 0.3))
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		label.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
		label.set_anchors_preset(Control.PRESET_FULL_RECT)
		label.offset_right = -4
		label.offset_bottom = -2
		slot.add_child(label)


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_pressed() or event.is_echo():
		return

	for i in range(SLOT_COUNT):
		var slot_num := i + 1
		if event.is_action_pressed("hotbar_ctrl_%d" % slot_num):
			_activate_slot(slot_num, "Ctrl")
			get_viewport().set_input_as_handled()
			return
		elif event.is_action_pressed("hotbar_shift_%d" % slot_num):
			_activate_slot(slot_num, "Shift")
			get_viewport().set_input_as_handled()
			return
		elif event.is_action_pressed("hotbar_%d" % slot_num):
			_activate_slot(slot_num, "Primary")
			get_viewport().set_input_as_handled()
			return


func _activate_slot(slot_num: int, bar_name: String) -> void:
	print("[Hotbar] %s bar, slot %d activated" % [bar_name, slot_num])
	if bar_name == "Primary" and slot_num >= 1 and slot_num <= SLOT_COUNT:
		var slot := slots[slot_num - 1]
		var style: StyleBoxFlat = slot.get_theme_stylebox("panel")
		var original_border := style.border_color
		style.border_color = Color(1.0, 1.0, 1.0, 0.3)
		var tween := create_tween()
		tween.tween_property(style, "border_color", original_border, 0.2)
