class_name GamePauseUI
extends Control

@export var main_menu_button: Button
@export var resume_button: Button
@export var options_ui: Control
@onready var kitchen_manager: KitchenManager = %KitchenManager

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if kitchen_manager:
		kitchen_manager.game_paused.connect(_on_game_paused)
		kitchen_manager.game_unpaused.connect(_on_game_unpaused)
	hide()
	if options_ui:
		options_ui.hide()

func _on_game_paused() -> void:
	show()

func _on_game_unpaused() -> void:
	hide()

func _on_main_menu_button_pressed() -> void:
	get_tree().paused = false
	Loader.load_scene(Loader.Scene.MAIN_MENU_SCENE)

func _on_resume_button_pressed() -> void:
	if kitchen_manager:
		kitchen_manager.toggle_pause_game()

func _on_options_button_pressed() -> void:
	if options_ui:
		options_ui.show()
