class_name ProgressBarUI
extends TextureProgressBar

func _ready() -> void:
	value = 0.0
	hide()

func _on_cutting_counter_progress_changed(progress_normalized: float) -> void:
	_apply_progress(progress_normalized)

func _on_stove_counter_progress_changed(progress_normalized: float) -> void:
	_apply_progress(progress_normalized)

func _on_progress_handler_progress_changed(progress_normalized: float) -> void:
	_apply_progress(progress_normalized)

func _apply_progress(progress_normalized: float) -> void:
	if progress_normalized <= 0.0 or progress_normalized >= 1.0:
		hide()
	else:
		show()
	value = progress_normalized * 100.0
