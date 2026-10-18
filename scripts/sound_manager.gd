class_name SoundManager
extends Node

const SETTINGS_FILE_PATH: String = "user://settings.cfg"

@export_group("Resources")
@export var audio_clip_ref_res: AudioClipRefRes

@export_group("3D Audio Spatial Tuning")
## The distance in meters at which 3D sound effects attenuate naturally.
## Set higher (e.g. 25-35m) for top-down distant cameras so SFX remain audible across the kitchen.
@export_range(1.0, 100.0, 1.0) var spatial_unit_size: float = 30.0

@export_group("Default Audio Levels")
## Default sound effects volume when no user settings config exists.
@export_range(0.0, 1.0, 0.05) var default_volume: float = 1.0

var config := ConfigFile.new()
var _volume: float = 1.0

func _enter_tree() -> void:
	load_volume()

func _ready() -> void:
	load_volume()
	var cutting_counters := get_tree().get_nodes_in_group("cutting_counters")
	for counter in cutting_counters:
		if counter is CuttingCounter:
			counter.any_cut.connect(_on_any_cut)
	var counters := get_tree().get_nodes_in_group("counters")
	for counter in counters:
		if counter.has_signal("any_object_placed"):
			counter.connect("any_object_placed", _on_any_object_placed)

func _play_sound_3d(audio_clip: AudioStream, pos: Vector3, volume_multiplier: float = 1.0) -> void:
	if audio_clip == null:
		return
	var player := AudioStreamPlayer3D.new()
	player.stream = audio_clip
	player.bus = &"SFX"
	player.unit_size = spatial_unit_size
	player.volume_db = linear_to_db(volume_multiplier)
	add_child(player)
	player.global_position = pos
	player.finished.connect(player.queue_free)
	player.play()

func _play_sound_2d(audio_clip: AudioStream, volume_multiplier: float = 1.0) -> void:
	if audio_clip == null:
		return
	var player := AudioStreamPlayer.new()
	player.stream = audio_clip
	player.bus = &"SFX"
	player.volume_db = linear_to_db(volume_multiplier)
	add_child(player)
	player.finished.connect(player.queue_free)
	player.play()

func play_sound(audio_clip_array: Array[AudioStream], pos: Vector3, volume_mult: float = 1.0) -> void:
	if audio_clip_array.is_empty():
		return
	_play_sound_3d(audio_clip_array.pick_random(), pos, volume_mult)

func _on_delivery_manager_recipe_succeeded() -> void:
	if audio_clip_ref_res and not audio_clip_ref_res.delivery_success.is_empty():
		_play_sound_2d(audio_clip_ref_res.delivery_success.pick_random())

func _on_delivery_manager_recipe_failed() -> void:
	if audio_clip_ref_res and not audio_clip_ref_res.delivery_fail.is_empty():
		_play_sound_2d(audio_clip_ref_res.delivery_fail.pick_random())

func _on_any_cut(pos: Vector3) -> void:
	if audio_clip_ref_res and not audio_clip_ref_res.chop.is_empty():
		play_sound(audio_clip_ref_res.chop, pos)

func _on_player_picked_something(pos: Vector3) -> void:
	if audio_clip_ref_res and not audio_clip_ref_res.object_pickup.is_empty():
		play_sound(audio_clip_ref_res.object_pickup, pos)

func _on_any_object_placed(pos: Vector3) -> void:
	if audio_clip_ref_res and not audio_clip_ref_res.object_drop.is_empty():
		play_sound(audio_clip_ref_res.object_drop, pos)

func _on_trash_counter_any_object_trashed(pos: Vector3) -> void:
	if audio_clip_ref_res and not audio_clip_ref_res.trash.is_empty():
		play_sound(audio_clip_ref_res.trash, pos)

func play_countdown_sound() -> void:
	if audio_clip_ref_res and not audio_clip_ref_res.warning.is_empty():
		_play_sound_2d(audio_clip_ref_res.warning.pick_random())

func play_warning_sound(pos: Vector3) -> void:
	if audio_clip_ref_res and not audio_clip_ref_res.warning.is_empty():
		play_sound(audio_clip_ref_res.warning, pos)

func change_volume() -> void:
	_volume += 0.1
	if _volume > 1.05:
		_volume = 0.0
	_apply_volume()

	config.load(SETTINGS_FILE_PATH)
	config.set_value("audio", "sound_effects_volume", snappedf(_volume, 0.1))
	var save_err := config.save(SETTINGS_FILE_PATH)
	if save_err != OK:
		push_error("Error saving sound config: %d" % save_err)

func get_volume() -> float:
	return snappedf(_volume, 0.1)

func load_volume() -> void:
	var err := config.load(SETTINGS_FILE_PATH)
	if err != OK:
		_volume = default_volume
	else:
		_volume = config.get_value("audio", "sound_effects_volume", default_volume)
	_apply_volume()

func _apply_volume() -> void:
	var bus_idx := AudioServer.get_bus_index(&"SFX")
	if bus_idx != -1:
		if _volume <= 0.001:
			AudioServer.set_bus_mute(bus_idx, true)
		else:
			AudioServer.set_bus_mute(bus_idx, false)
			AudioServer.set_bus_volume_db(bus_idx, linear_to_db(_volume))
