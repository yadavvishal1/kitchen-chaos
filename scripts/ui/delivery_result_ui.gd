class_name DeliveryResultUI
extends Control

@export var delivery_counter: BaseCounter
@export var delivery_manager: DeliveryManager

@export var background_image: TextureRect
@export var icon_image: TextureRect
@export var message_text: Label
@export var success_color: Color
@export var failed_color: Color
@export var success_sprite: Texture2D
@export var failed_sprite: Texture2D
@export var animation_player: AnimationPlayer

func _ready() -> void:
	_setup_delivery_manager()
	hide()

func _setup_delivery_manager() -> void:
	if not delivery_manager and delivery_counter and "delivery_manager" in delivery_counter:
		delivery_manager = delivery_counter.delivery_manager
	if not delivery_manager and has_node("%DeliveryManager"):
		delivery_manager = %DeliveryManager
	if not delivery_manager:
		var scene_tree := get_tree()
		if scene_tree and scene_tree.current_scene:
			delivery_manager = scene_tree.current_scene.get_node_or_null("DeliveryManager") as DeliveryManager

	if delivery_manager:
		if not delivery_manager.recipe_succeeded.is_connected(_delivery_manager_on_recipe_succeeded):
			delivery_manager.recipe_succeeded.connect(_delivery_manager_on_recipe_succeeded)
		if not delivery_manager.recipe_failed.is_connected(_delivery_manager_on_recipe_failed):
			delivery_manager.recipe_failed.connect(_delivery_manager_on_recipe_failed)

func _delivery_manager_on_recipe_succeeded() -> void:
	show()
	if animation_player:
		animation_player.play("pop_up")
	if background_image:
		background_image.modulate = success_color
	if icon_image:
		icon_image.texture = success_sprite
	if message_text:
		message_text.text = "DELIVERY\nSUCCESS"

func _delivery_manager_on_recipe_failed() -> void:
	show()
	if animation_player:
		animation_player.play("pop_up")
	if background_image:
		background_image.modulate = failed_color
	if icon_image:
		icon_image.texture = failed_sprite
	if message_text:
		message_text.text = "DELIVERY\nFAILED"
