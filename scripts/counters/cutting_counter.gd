class_name CuttingCounter
extends BaseCounter

signal progress_changed(progress_normalized: float)
signal cut
signal any_cut(pos: Vector3)

@export var cutting_recipe_res_array: Array[CuttingRecipeResource] = []

var _cutting_progress: int = 0

func _ready() -> void:
	if has_node("ProgressBarUI/SubViewport"):
		$ProgressBarUI.texture = $ProgressBarUI/SubViewport.get_texture()

func interact(player: Player) -> void:
	if kitchen_object == null:
		if player.picked_object != null:
			if _has_recipe_with_input(player.picked_object.kitchen_object_res):
				drop_kitchen_object(player)
				_cutting_progress = 0
				var cutting_recipe_res := _get_cutting_recipe_res_with_input(kitchen_object.kitchen_object_res)
				var normalized_progress := float(_cutting_progress) / float(cutting_recipe_res.cutting_progress_max)
				progress_changed.emit(normalized_progress)
	else:
		if player.picked_object != null:
			if try_add_counter_object_to_player_plate(player):
				progress_changed.emit(0.0)
		else:
			pick_up_kitchen_object(player)
			progress_changed.emit(0.0)

func interact_alternate(_player: Player) -> void:
	if kitchen_object and _has_recipe_with_input(kitchen_object.kitchen_object_res):
		_cutting_progress += 1
		cut.emit()
		any_cut.emit(global_position)
		var cutting_recipe_res := _get_cutting_recipe_res_with_input(kitchen_object.kitchen_object_res)
		var normalized_progress := float(_cutting_progress) / float(cutting_recipe_res.cutting_progress_max)
		progress_changed.emit(normalized_progress)
		if _cutting_progress >= cutting_recipe_res.cutting_progress_max:
			var output_kitchen_object_res := _get_output_for_input(kitchen_object.kitchen_object_res)
			kitchen_object.queue_free()
			kitchen_object = null
			var new_kitchen_object := KitchenObject.spawn(output_kitchen_object_res, kitchen_object_parent)
			kitchen_object = new_kitchen_object

func _get_output_for_input(input_kitchen_object_res: KitchenObjectsResource) -> KitchenObjectsResource:
	var cutting_recipe_res := _get_cutting_recipe_res_with_input(input_kitchen_object_res)
	return cutting_recipe_res.output if cutting_recipe_res != null else null

func _has_recipe_with_input(input_kitchen_object_res: KitchenObjectsResource) -> bool:
	return _get_cutting_recipe_res_with_input(input_kitchen_object_res) != null

func _get_cutting_recipe_res_with_input(input_kitchen_object_res: KitchenObjectsResource) -> CuttingRecipeResource:
	for cutting_recipe_res: CuttingRecipeResource in cutting_recipe_res_array:
		if cutting_recipe_res.input == input_kitchen_object_res:
			return cutting_recipe_res
	return null
