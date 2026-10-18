class_name KitchenObject
extends Node3D

@export var kitchen_object_res: KitchenObjectsResource

static func spawn(kitchen_object_resource: KitchenObjectsResource, parent_node: Node3D) -> KitchenObject:
	if kitchen_object_resource == null or parent_node == null:
		return null
	var new_kitchen_object := kitchen_object_resource.get_scene().instantiate() as KitchenObject
	parent_node.add_child(new_kitchen_object)
	new_kitchen_object.position = Vector3.ZERO
	return new_kitchen_object
