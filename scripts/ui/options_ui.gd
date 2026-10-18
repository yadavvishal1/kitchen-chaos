class_name OptionsUI
extends Control

const MusicManagerScript = preload("res://scripts/music_manager.gd")

@export var sound_effect_button: Button
@export var music_button: Button
@export var close_button: Button
@export var sound_manager: SoundManager
@export var music_manager: MusicManagerScript

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if has_node("%KitchenManager"):
		%KitchenManager.game_unpaused.connect(_kitchen_manager_on_game_unpaused)
	visibility_changed.connect(_on_visibility_changed)
	hide()

func _on_visibility_changed() -> void:
	if visible:
		update_visuals()

func update_visuals() -> void:
	if sound_manager:
		sound_manager.load_volume()
		if sound_effect_button:
			sound_effect_button.text = "Sound Effect: %d" % roundi(sound_manager.get_volume() * 10.0)
	if music_manager:
		music_manager.load_volume()
		if music_button:
			music_button.text = "Music: %d" % roundi(music_manager.get_volume() * 10.0)

	for child in find_children("*", "ActionRemapButton", true, false):
		if child is ActionRemapButton:
			child.display_current_key()

func _on_sound_effects_button_pressed() -> void:
	if sound_manager:
		sound_manager.change_volume()
	update_visuals()

func _on_music_button_pressed() -> void:
	if music_manager:
		music_manager.change_volume()
	update_visuals()

func _on_close_button_pressed() -> void:
	hide()

func _kitchen_manager_on_game_unpaused() -> void:
	hide()
