class_name TrashCounter
extends BaseCounter

signal any_object_trashed(pos: Vector3)

func interact(player: Player) -> void:
	if player.picked_object:
		var pos := global_position
		player.picked_object.queue_free()
		player.clear_kitchen_object()
		any_object_trashed.emit(pos)
