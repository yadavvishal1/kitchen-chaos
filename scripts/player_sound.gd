class_name PlayerSound
extends AudioStreamPlayer3D

@export_group("References")
@export var player: Player
@export var audio_clip_ref_res: AudioClipRefRes

@export_group("Cadence & Timing")
## Time in seconds between footsteps. Set to 0.15s to match the 0.15s visual walk bob cycle.
@export_range(0.05, 1.0, 0.01) var foot_step_timer_max: float = 0.15

@export_group("Audio Tuning")
## Volume boost in dB to compensate for low mastered footstep audio files (-13 dB peak).
@export_range(-20.0, 20.0, 0.5) var volume_offset_db: float = 6.0
## 3D attenuation unit size. Set higher (~30m) so footsteps remain audible from the top-down camera.
@export_range(1.0, 100.0, 1.0) var spatial_unit_size: float = 30.0

@export_group("Pitch Variation")
## Minimum pitch scale applied to each random footstep to prevent repetitive robotic playback.
@export_range(0.5, 2.0, 0.01) var min_pitch: float = 0.92
## Maximum pitch scale applied to each random footstep.
@export_range(0.5, 2.0, 0.01) var max_pitch: float = 1.08

var foot_step_timer: float = 0.0

func _ready() -> void:
	bus = &"SFX"
	unit_size = spatial_unit_size
	volume_db = volume_offset_db

func _process(delta: float) -> void:
	if not player or not audio_clip_ref_res:
		return

	foot_step_timer -= delta
	if player.is_walking and foot_step_timer <= 0.0:
		foot_step_timer = foot_step_timer_max
		if not audio_clip_ref_res.footstep.is_empty():
			pitch_scale = randf_range(min_pitch, max_pitch)
			stream = audio_clip_ref_res.footstep.pick_random()
			play()
