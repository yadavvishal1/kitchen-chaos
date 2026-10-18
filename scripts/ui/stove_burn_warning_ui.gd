class_name StoveBurnWarningUI
extends Sprite3D

@export var stove_counter: StoveCounter

func _ready() -> void:
	if has_node("SubViewport"):
		texture = $SubViewport.get_texture()
	hide()

func _on_stove_counter_progress_changed(progress_normalized: float) -> void:
	if not stove_counter:
		return
	var burn_show_progress_amount: float = 0.5
	visible = stove_counter.is_fried() and progress_normalized >= burn_show_progress_amount
