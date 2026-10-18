class_name GameOverUI
extends Control

@export var recipes_delivered_text: Label
@onready var delivery_manager: DeliveryManager = %DeliveryManager
@onready var kitchen_manager: KitchenManager = %KitchenManager

func _ready() -> void:
	if kitchen_manager:
		kitchen_manager.state_changed.connect(_on_state_changed)
	hide()

func _on_state_changed() -> void:
	if kitchen_manager and kitchen_manager.is_game_over():
		show()
		if recipes_delivered_text and delivery_manager:
			recipes_delivered_text.text = str(delivery_manager.get_successful_recipes_amount())
	else:
		hide()
