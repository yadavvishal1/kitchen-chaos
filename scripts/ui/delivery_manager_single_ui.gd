class_name DeliveryManagerSingleUI
extends Node

@export var label: Label
@export var icon_container: HBoxContainer
@export var icon_template: TextureRect

func _ready() -> void:
	if icon_template:
		icon_template.hide()

func set_recipe_res(recipe_res: RecipeRes) -> void:
	if label and recipe_res:
		label.text = recipe_res.recipe_name

	if not icon_container or not icon_template or not recipe_res:
		return

	for child in icon_container.get_children():
		if child == icon_template:
			continue
		icon_container.remove_child(child)
		child.queue_free()

	for kitchen_object_res: KitchenObjectsResource in recipe_res.kitchen_object_res_list:
		var icon_template_node := icon_template.duplicate() as TextureRect
		icon_template_node.show()
		icon_container.add_child(icon_template_node)
		icon_template_node.texture = kitchen_object_res.icon
