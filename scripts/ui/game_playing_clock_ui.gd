class_name GamePlayingClockUI
extends Control

@export var timer: TextureProgressBar
@onready var kitchen_manager: KitchenManager = %KitchenManager

func _process(_delta: float) -> void:
	if timer and kitchen_manager:
		timer.value = kitchen_manager.get_game_playing_timer_normalized() * 100.0
