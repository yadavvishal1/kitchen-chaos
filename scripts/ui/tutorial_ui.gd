class_name TutorialUI
extends Control

@onready var move_up_text: Label = $KeyMoveUp/KeyMoveUpText
@onready var move_down_text: Label = $KeyMoveDown/KeyMoveDownText
@onready var move_left_text: Label = $KeyMoveLeft/KeyMoveLeftText
@onready var move_right_text: Label = $KeyMoveRight/KeyMoveRightText
@onready var interact_text: Label = $KeyInteract/KeyInteractText
@onready var interact_alternate_text: Label = $KeyInteractAlternate/KeyInteractAlternateText
@onready var pause_text: Label = $KeyPause/KeyPauseText

func _ready() -> void:
	if has_node("%KitchenManager"):
		%KitchenManager.state_changed.connect(_on_state_changed)
	update_key_labels()
	show()

func _on_state_changed() -> void:
	if %KitchenManager.is_countdown_to_start_active():
		hide()

func update_key_labels() -> void:
	_set_action_label("Up", move_up_text)
	_set_action_label("Down", move_down_text)
	_set_action_label("Left", move_left_text)
	_set_action_label("Right", move_right_text)
	_set_action_label("Interact", interact_text)
	_set_action_label("InteractAlternate", interact_alternate_text)
	_set_action_label("Pause", pause_text)

func _set_action_label(action: String, label: Label) -> void:
	if label and InputMap.has_action(action):
		for ev in InputMap.action_get_events(action):
			if ev is InputEventKey:
				var code: Key = ev.physical_keycode if ev.physical_keycode != KEY_NONE else ev.keycode
				label.text = OS.get_keycode_string(code)
				return

func _on_move_up_button_remapped(_text: String) -> void:
	update_key_labels()
