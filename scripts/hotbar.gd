extends HBoxContainer
## Basic hotbar UI with 8 slots.
## Responds to 1-8 (primary), Shift+1-8 (secondary), Ctrl+1-8 (tertiary).

const SLOT_COUNT := 8
const SLOT_SIZE := Vector2(56, 56)
const SLOT_MARGIN := 4

var slots: Array[ColorRect] = []


func _ready() -> void:
	# Set up the container
	add_theme_constant_override("separation", SLOT_MARGIN)
	anchor_left = 0.5
	anchor_right = 0.5
	anchor_top = 1.0
	anchor_bottom = 1.0
	offset_left = -(SLOT_SIZE.x * SLOT_COUNT + SLOT_MARGIN * (SLOT_COUNT - 1)) / 2.0
	offset_right = (SLOT_SIZE.x * SLOT_COUNT + SLOT_MARGIN * (SLOT_COUNT - 1)) / 2.0
	offset_top = -(SLOT_SIZE.y + 16)
	offset_bottom = -16
	grow_horizontal = Control.GROW_DIRECTION_BOTH

	for i in range(SLOT_COUNT):
		var slot := ColorRect.new()
		slot.custom_minimum_size = SLOT_SIZE
		slot.color = Color(0.2, 0.2, 0.25, 0.85)
		add_child(slot)
		slots.append(slot)

		# Add number label
		var label := Label.new()
		label.text = str(i + 1)
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		label.set_anchors_preset(Control.PRESET_FULL_RECT)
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
	# Flash the slot briefly
	if bar_name == "Primary" and slot_num >= 1 and slot_num <= SLOT_COUNT:
		var slot := slots[slot_num - 1]
		var original_color := slot.color
		slot.color = Color(0.6, 0.6, 0.2, 0.9)
		var tween := create_tween()
		tween.tween_property(slot, "color", original_color, 0.2)
