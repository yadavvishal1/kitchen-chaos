class_name PlateIconUI
extends Node

@export var plate_kitchen_object: PlateKitchenObject
@export var icon_template: PackedScene

func _ready() -> void:
	if plate_kitchen_object and not plate_kitchen_object.ingredient_added.is_connected(on_ingredient_added):
		plate_kitchen_object.ingredient_added.connect(on_ingredient_added)

func on_ingredient_added(_kitchen_object_res: KitchenObjectsResource) -> void:
	update_visual()

func update_visual() -> void:
	if not icon_template or not plate_kitchen_object:
		return

	for child in get_children():
		remove_child(child)
		child.queue_free()

	var kitchen_object_res_array := plate_kitchen_object.get_kitchen_object_res_array()
	for kitchen_object_res: KitchenObjectsResource in kitchen_object_res_array:
		var icon_template_node := icon_template.instantiate()
		if icon_template_node.has_method("set_kitchen_object_res"):
			icon_template_node.set_kitchen_object_res(kitchen_object_res)
		add_child(icon_template_node)
