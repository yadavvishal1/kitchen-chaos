class_name StoveCounterSound
extends AudioStreamPlayer3D

@export_group("References")
@export var stove_counter: StoveCounter
@export var warning_sound_clip: AudioStream

@export_group("Warning Sound Tuning")
## Progress threshold (0.0 to 1.0) of the FRIED state at which warning beeps begin (0.5 = 50% towards burning).
@export_range(0.0, 1.0, 0.05) var burn_warning_progress_threshold: float = 0.5
## Interval in seconds between warning beeps.
@export_range(0.05, 1.0, 0.05) var warning_sound_interval: float = 0.2

@export_group("Spatial Audio")
## 3D attenuation unit size for stove sizzle.
@export_range(1.0, 100.0, 1.0) var spatial_unit_size: float = 30.0

var warning_sound_timer: float = 0.0
var play_warning_sound: bool = false
var sound_manager: SoundManager = null

func _ready() -> void:
	bus = &"SFX"
	unit_size = spatial_unit_size
	_get_sound_manager()

func _get_sound_manager() -> SoundManager:
	if not is_instance_valid(sound_manager):
		var sm_nodes := get_tree().get_nodes_in_group("sound_manager")
		if not sm_nodes.is_empty():
			sound_manager = sm_nodes[0] as SoundManager
	return sound_manager

func _on_stove_counter_state_changed(state: StoveCounter.State) -> void:
	var play_sizzle: bool = (state == StoveCounter.State.FRYING or state == StoveCounter.State.FRIED)
	if play_sizzle and not playing:
		play()
	elif not play_sizzle and playing:
		stop()

func _on_stove_counter_progress_changed(progress_normalized: float) -> void:
	play_warning_sound = stove_counter and stove_counter.is_fried() and progress_normalized >= burn_warning_progress_threshold

func _process(delta: float) -> void:
	if play_warning_sound:
		warning_sound_timer -= delta
		if warning_sound_timer <= 0.0:
			warning_sound_timer = warning_sound_interval
			var sm := _get_sound_manager()
			if sm:
				sm.play_warning_sound(global_position)
	else:
		warning_sound_timer = 0.0
