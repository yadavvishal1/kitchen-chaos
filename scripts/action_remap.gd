class_name ActionRemapButton
extends Button

signal remapped(text: String)

@export var action: String = "Up"

func _ready() -> void:
	assert(InputMap.has_action(action))
	set_process_unhandled_key_input(false)
	display_current_key()

func _toggled(is_button_pressed: bool) -> void:
	set_process_unhandled_key_input(is_button_pressed)
	if is_button_pressed:
		text = "..."
		release_focus()
	else:
		display_current_key()

func _unhandled_key_input(event: InputEvent) -> void:
	remap_action_to(event)
	button_pressed = false

func remap_action_to(event: InputEvent) -> void:
	GameInput.remap_action(action, event)
	if event is InputEventKey:
		var key_name := OS.get_keycode_string(event.physical_keycode if event.physical_keycode != KEY_NONE else event.keycode)
		text = key_name if not key_name.is_empty() else event.as_text()
	else:
		text = event.as_text()
	remapped.emit(text)

func display_current_key() -> void:
	if not InputMap.has_action(action):
		return
	for event: InputEvent in InputMap.action_get_events(action):
		if event is InputEventKey:
			var key_name := OS.get_keycode_string(event.physical_keycode if event.physical_keycode != KEY_NONE else event.keycode)
			text = key_name if not key_name.is_empty() else event.as_text()
			return
	text = "None"
