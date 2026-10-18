class_name MusicManager
extends AudioStreamPlayer

const SETTINGS_FILE_PATH: String = "user://settings.cfg"

@export_group("Default Audio Levels")
## Default background music volume when no user settings config exists.
@export_range(0.0, 1.0, 0.05) var default_volume: float = 0.3

var config := ConfigFile.new()
var volume: float = 0.3

func _enter_tree() -> void:
	load_volume()

func _ready() -> void:
	bus = &"Music"
	load_volume()

func change_volume() -> void:
	volume += 0.1
	if volume > 1.05:
		volume = 0.0
	_apply_volume()

	config.load(SETTINGS_FILE_PATH)
	config.set_value("audio", "music_volume", snappedf(volume, 0.1))
	var save_err := config.save(SETTINGS_FILE_PATH)
	if save_err != OK:
		push_error("Error saving music config: %d" % save_err)

func get_volume() -> float:
	return snappedf(volume, 0.1)

func load_volume() -> void:
	var err := config.load(SETTINGS_FILE_PATH)
	if err != OK:
		volume = default_volume
	else:
		volume = config.get_value("audio", "music_volume", default_volume)
	_apply_volume()

func _apply_volume() -> void:
	var bus_idx := AudioServer.get_bus_index(&"Music")
	if bus_idx != -1:
		if volume <= 0.001:
			AudioServer.set_bus_mute(bus_idx, true)
		else:
			AudioServer.set_bus_mute(bus_idx, false)
			AudioServer.set_bus_volume_db(bus_idx, linear_to_db(volume))
