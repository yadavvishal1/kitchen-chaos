class_name KitchenManager
extends Node

signal state_changed
signal game_paused
signal game_unpaused

enum State {
	WAITING_TO_START,
	COUNTDOWN_TO_START,
	GAME_PLAYING,
	GAME_OVER
}

var state: State = State.WAITING_TO_START

var countdown_to_start_timer: float = 3.0
var game_playing_timer: float = 0.0
var game_playing_timer_max: float = 300.0
var is_game_paused: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	GameInput.pause_pressed.connect(_on_pause_pressed)
	GameInput.interact_pressed.connect(_on_interact_pressed)

func _process(delta: float) -> void:
	if is_game_paused:
		return

	match state:
		State.COUNTDOWN_TO_START:
			countdown_to_start_timer -= delta
			if countdown_to_start_timer <= 0.0:
				state = State.GAME_PLAYING
				game_playing_timer = game_playing_timer_max
				state_changed.emit()

		State.GAME_PLAYING:
			game_playing_timer -= delta
			if game_playing_timer <= 0.0:
				state = State.GAME_OVER
				state_changed.emit()

		State.WAITING_TO_START, State.GAME_OVER:
			pass

func is_game_playing() -> bool:
	return state == State.GAME_PLAYING

func is_countdown_to_start_active() -> bool:
	return state == State.COUNTDOWN_TO_START

func get_countdown_to_start_timer() -> float:
	return countdown_to_start_timer

func is_game_over() -> bool:
	return state == State.GAME_OVER

func get_game_playing_timer_normalized() -> float:
	if game_playing_timer_max <= 0.0:
		return 0.0
	return 1.0 - (game_playing_timer / game_playing_timer_max)

func toggle_pause_game() -> void:
	is_game_paused = !is_game_paused
	get_tree().paused = is_game_paused
	if is_game_paused:
		game_paused.emit()
	else:
		game_unpaused.emit()

func _on_pause_pressed() -> void:
	toggle_pause_game()

func _on_interact_pressed() -> void:
	if state == State.WAITING_TO_START:
		state = State.COUNTDOWN_TO_START
		state_changed.emit()
