class_name PlatesCounterVisual
extends Node

@export var kitchen_object_parent: Node3D
@export var plate_visual_scene: PackedScene

var plate_visual_game_object_list: Array[Node3D] = []

func _on_plate_spawned() -> void:
	if not plate_visual_scene or not kitchen_object_parent:
		return
	var plate_visual := plate_visual_scene.instantiate() as Node3D
	var plate_offset_y: float = 0.1
	plate_visual.position = Vector3(0.0, plate_offset_y * plate_visual_game_object_list.size(), 0.0)
	kitchen_object_parent.add_child(plate_visual)
	plate_visual_game_object_list.append(plate_visual)

func _on_plates_counter_plate_removed() -> void:
	if plate_visual_game_object_list.is_empty():
		return
	var plate_game_object: Node3D = plate_visual_game_object_list.pop_back()
	if is_instance_valid(plate_game_object):
		plate_game_object.queue_free()
