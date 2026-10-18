class_name KitchenObjectsResource
extends Resource

@export var object_name: String = ""
@export_file("*.tscn") var scene: String = ""
@export var icon: Texture2D

func get_scene() -> PackedScene:
	return load(scene) as PackedScene
