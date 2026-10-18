class_name CuttingCounterVisual
extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_cutting_counter_cut() -> void:
	if not animation_player:
		return
	animation_player.play("cutting_counter_cut")
	await animation_player.animation_finished
	if is_instance_valid(animation_player):
		animation_player.play("RESET")
