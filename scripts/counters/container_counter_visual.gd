class_name ContainerCounterVisual
extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_container_counter_player_grabbed_object() -> void:
	if animation_player:
		animation_player.play("container_counter_open_close")
