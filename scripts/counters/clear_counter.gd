class_name ClearCounter
extends BaseCounter

func interact(player: Player) -> void:
	if kitchen_object:
		if player.picked_object != null:
			if try_add_counter_object_to_player_plate(player):
				return
			if try_add_player_object_to_counter_plate(player):
				return
		else:
			pick_up_kitchen_object(player)
	else:
		if player.picked_object != null:
			drop_kitchen_object(player)
