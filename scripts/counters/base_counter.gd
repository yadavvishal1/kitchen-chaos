class_name BaseCounter
extends StaticBody3D

signal any_object_placed(pos: Vector3)

@export var selected_counter_visual: Node3D

var kitchen_object: KitchenObject = null
@onready var kitchen_object_parent: Node3D = $KitchenObjectParent

func interact(_player: Player) -> void:
	pass

func interact_alternate(_player: Player) -> void:
	pass

func pick_up_kitchen_object(player: Player) -> void:
	if kitchen_object:
		if player.picked_object == null:
			kitchen_object.reparent(player.kitchen_object_parent)
			kitchen_object.position = Vector3.ZERO
			player.set_kitchen_object(kitchen_object)
			kitchen_object = null
		else:
			print("Player is already holding an object")

func drop_kitchen_object(player: Player) -> void:
	if player.picked_object != null and kitchen_object == null:
		var dropped_object := player.picked_object
		dropped_object.reparent(kitchen_object_parent)
		dropped_object.position = Vector3.ZERO
		set_kitchen_object(dropped_object)
		player.clear_kitchen_object()

func try_add_counter_object_to_player_plate(player: Player) -> bool:
	if kitchen_object == null:
		return false
	if player.picked_object is PlateKitchenObject:
		var plate_kitchen_object := player.picked_object as PlateKitchenObject
		if plate_kitchen_object.try_add_ingredient(kitchen_object.kitchen_object_res):
			kitchen_object.queue_free()
			kitchen_object = null
			return true
	return false

func try_add_player_object_to_counter_plate(player: Player) -> bool:
	if player.picked_object == null:
		return false
	if kitchen_object is PlateKitchenObject:
		var plate_kitchen_object := kitchen_object as PlateKitchenObject
		if plate_kitchen_object.try_add_ingredient(player.picked_object.kitchen_object_res):
			player.picked_object.queue_free()
			player.clear_kitchen_object()
			return true
	return false

func set_kitchen_object(new_kitchen_object: KitchenObject) -> void:
	kitchen_object = new_kitchen_object
	if new_kitchen_object != null:
		any_object_placed.emit(new_kitchen_object.global_position)

func select() -> void:
	if selected_counter_visual:
		selected_counter_visual.visible = true

func deselect() -> void:
	if selected_counter_visual:
		selected_counter_visual.visible = false
