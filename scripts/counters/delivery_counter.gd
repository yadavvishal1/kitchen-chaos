class_name DeliveryCounter
extends BaseCounter

@export var delivery_manager: DeliveryManager

func _ready() -> void:
	if has_node("DeliveryResultTexture/SubViewport"):
		$DeliveryResultTexture.texture = $DeliveryResultTexture/SubViewport.get_texture()

func interact(player: Player) -> void:
	if player.picked_object != null and player.picked_object is PlateKitchenObject:
		if delivery_manager:
			delivery_manager.deliver_recipe(player.picked_object as PlateKitchenObject)
		player.picked_object.queue_free()
		player.clear_kitchen_object()
