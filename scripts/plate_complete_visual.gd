class_name PlateCompleteVisual
extends Node3D

@export var kitchen_object_res_kitchen_object_list: Array[KitchenObjectResKitchenObject]
@export var plate_kitchen_object: PlateKitchenObject

func on_ingredient_added(new_ingredient: KitchenObjectsResource) -> void:
	for item: KitchenObjectResKitchenObject in kitchen_object_res_kitchen_object_list:
		if item.kitchen_object_res == new_ingredient:
			var node := get_node_or_null(item.kitchen_object)
			if node:
				node.visible = true
