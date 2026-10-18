class_name GameStartCountdownUI
extends Control

const NUMBER_POPUP: StringName = &"number_popup"

@export var countdown_text: Label
@export var sound_manager: SoundManager
@onready var animator: AnimationPlayer = $AnimationPlayer
@onready var kitchen_manager: KitchenManager = %KitchenManager

var previous_countdown_number: int = -1

func _ready() -> void:
	set_process(false)
	if kitchen_manager:
		kitchen_manager.state_changed.connect(_on_state_changed)
	hide()

func _on_state_changed() -> void:
	if kitchen_manager and kitchen_manager.is_countdown_to_start_active():
		show()
		set_process(true)
	else:
		hide()
		set_process(false)

func _process(_delta: float) -> void:
	if not kitchen_manager:
		return
	var countdown_number := ceili(kitchen_manager.get_countdown_to_start_timer())
	if countdown_number > 0 and countdown_text:
		countdown_text.text = str(countdown_number)
		if previous_countdown_number != countdown_number:
			previous_countdown_number = countdown_number
			if animator:
				animator.play(NUMBER_POPUP)
			if sound_manager:
				sound_manager.play_countdown_sound()
