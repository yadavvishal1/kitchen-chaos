class_name PlayerAnimator
extends Node3D

const PARAM_IDLE: StringName = &"parameters/conditions/Idle"
const PARAM_IS_WALKING: StringName = &"parameters/conditions/IsWalking"

@onready var animation_tree: AnimationTree = $AnimationTree
@export var player: Player

func _process(_delta: float) -> void:
	update_animation_parameters()

func update_animation_parameters() -> void:
	if player and animation_tree:
		var walking := player.is_walking
		animation_tree[PARAM_IDLE] = not walking
		animation_tree[PARAM_IS_WALKING] = walking
