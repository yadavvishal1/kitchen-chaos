class_name StoveCounterVisual
extends Node

@export var stove_on_visual: Node3D
@export var sizzling_particles: GPUParticles3D

func _on_stove_counter_state_changed(state: StoveCounter.State) -> void:
	var show_visual: bool = (state == StoveCounter.State.FRYING or state == StoveCounter.State.FRIED)
	if stove_on_visual:
		stove_on_visual.visible = show_visual
	if sizzling_particles:
		sizzling_particles.visible = show_visual
		sizzling_particles.emitting = show_visual
