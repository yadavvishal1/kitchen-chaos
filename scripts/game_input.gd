class_name GameInputHandler
extends Node

signal interact_pressed
signal interact_alternate_pressed
signal pause_pressed

const SETTINGS_FILE_PATH: String = "user://settings.cfg"

var keymaps: Dictionary = {}

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_populate_default_keymaps()
	load_keymap()

func get_movement_vector_normalized() -> Vector3:
	var input_2d := Input.get_vector("Left", "Right", "Up", "Down")
	return Vector3(input_2d.x, 0.0, input_2d.y)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Interact"):
		interact_pressed.emit()
	if event.is_action_pressed("InteractAlternate"):
		interact_alternate_pressed.emit()
	if event.is_action_pressed("Pause"):
		pause_pressed.emit()

func remap_action(action_name: String, new_event: InputEvent) -> void:
	if not InputMap.has_action(action_name):
		return

	var joypad_events: Array[InputEvent] = []
	for ev: InputEvent in InputMap.action_get_events(action_name):
		if not (ev is InputEventKey):
			joypad_events.append(ev)

	InputMap.action_erase_events(action_name)
	InputMap.action_add_event(action_name, new_event)
	for ev: InputEvent in joypad_events:
		InputMap.action_add_event(action_name, ev)

	keymaps[action_name] = new_event
	save_keymap()

func _populate_default_keymaps() -> void:
	for action: StringName in InputMap.get_actions():
		for ev: InputEvent in InputMap.action_get_events(action):
			if ev is InputEventKey:
				keymaps[action] = ev
				break

func load_keymap() -> void:
	var config := ConfigFile.new()
	var err := config.load(SETTINGS_FILE_PATH)
	if err != OK or not config.has_section("input"):
		return

	for action: String in config.get_section_keys("input"):
		if not InputMap.has_action(action):
			continue
		var key_string: String = config.get_value("input", action, "")
		var keycode := OS.find_keycode_from_string(key_string)
		if keycode != KEY_NONE:
			var new_event := InputEventKey.new()
			new_event.physical_keycode = keycode

			var joypad_events: Array[InputEvent] = []
			for ev: InputEvent in InputMap.action_get_events(action):
				if not (ev is InputEventKey):
					joypad_events.append(ev)

			InputMap.action_erase_events(action)
			InputMap.action_add_event(action, new_event)
			for ev: InputEvent in joypad_events:
				InputMap.action_add_event(action, ev)
			keymaps[action] = new_event

func save_keymap() -> void:
	var config := ConfigFile.new()
	config.load(SETTINGS_FILE_PATH)
	for action: String in ["Up", "Down", "Left", "Right", "Interact", "InteractAlternate", "Pause"]:
		if InputMap.has_action(action):
			for ev: InputEvent in InputMap.action_get_events(action):
				if ev is InputEventKey:
					var code: Key = ev.physical_keycode if ev.physical_keycode != KEY_NONE else ev.keycode
					config.set_value("input", action, OS.get_keycode_string(code))
					break
	var err := config.save(SETTINGS_FILE_PATH)
	if err != OK:
		push_error("Failed to save input config: %d" % err)
