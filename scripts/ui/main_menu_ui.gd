class_name MainMenuUI
extends Control

@export var play_button: Button
@export var quit_button: Button

func _ready() -> void:
	get_tree().paused = false

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_play_button_pressed() -> void:
	Loader.load_scene(Loader.Scene.LOADING_SCENE)
