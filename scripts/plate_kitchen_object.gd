class_name PlateKitchenObject
extends KitchenObject

signal ingredient_added(kitchen_object_res: KitchenObjectsResource)

@export var valid_kitchen_object_res_array: Array[KitchenObjectsResource] = []
var kitchen_object_res_array: Array[KitchenObjectsResource] = []

func _ready() -> void:
	if has_node("Sprite3D/SubViewport"):
		$Sprite3D.texture = $Sprite3D/SubViewport.get_texture()

func try_add_ingredient(_kitchen_object_res: KitchenObjectsResource) -> bool:
	if not valid_kitchen_object_res_array.has(_kitchen_object_res):
		return false
	if kitchen_object_res_array.has(_kitchen_object_res):
		return false
	kitchen_object_res_array.append(_kitchen_object_res)
	ingredient_added.emit(_kitchen_object_res)
	return true

func get_kitchen_object_res_array() -> Array[KitchenObjectsResource]:
	return kitchen_object_res_array
