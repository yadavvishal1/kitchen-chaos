class_name StoveBurnFlashingBarUI
extends Sprite3D

const ANIM_FLASH: StringName = &"stove_burn_flashing_bar_Flash"
const ANIM_RESET: StringName = &"RESET"

@export var stove_counter: StoveCounter
@export var animator: AnimationPlayer

var _is_flashing: bool = false

func _ready() -> void:
	if has_node("SubViewport"):
		texture = $SubViewport.get_texture()
	if animator:
		animator.play(ANIM_RESET)

func _on_stove_counter_progress_changed(progress_normalized: float) -> void:
	if not stove_counter or not animator:
		return
	var burn_show_progress_amount: float = 0.5
	var should_flash: bool = stove_counter.is_fried() and progress_normalized >= burn_show_progress_amount
	if should_flash != _is_flashing:
		_is_flashing = should_flash
		if _is_flashing:
			animator.play(ANIM_FLASH)
		else:
			animator.play(ANIM_RESET)
