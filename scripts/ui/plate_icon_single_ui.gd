class_name PlateIconSingleUI
extends PanelContainer

@export var texture_rect: TextureRect

func set_kitchen_object_res(kitchen_object_res: KitchenObjectsResource) -> void:
	if texture_rect and kitchen_object_res:
		texture_rect.texture = kitchen_object_res.icon
