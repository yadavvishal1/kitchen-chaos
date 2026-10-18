class_name DeliveryManagerUI
extends Control

@export var container: VBoxContainer
@export var recipe_template: PackedScene
@onready var delivery_manager: DeliveryManager = %DeliveryManager

func _ready() -> void:
	update_visual()

func update_visual() -> void:
	if not container or not delivery_manager or not recipe_template:
		return

	for child in container.get_children():
		container.remove_child(child)
		child.queue_free()

	for recipe_res: RecipeRes in delivery_manager.get_waiting_recipe_res_list():
		var recipe_node := recipe_template.instantiate()
		container.add_child(recipe_node)
		if recipe_node.has_method("set_recipe_res"):
			recipe_node.set_recipe_res(recipe_res)

func _on_delivery_manager_recipe_spawned() -> void:
	update_visual()

func _on_delivery_manager_recipe_completed() -> void:
	update_visual()
