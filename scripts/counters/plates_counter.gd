class_name PlatesCounter
extends BaseCounter

signal plate_spawned
signal plate_removed

@export var plate_kitchen_object_res: KitchenObjectsResource
var spawn_plate_timer: float = 0.0
var spawn_plate_timer_max: float = 4.0
var plates_spawned_amount: int = 0
var plates_spawned_amount_max: int = 4
@onready var kitchen_manager: KitchenManager = %KitchenManager

func _process(delta: float) -> void:
	spawn_plate_timer += delta
	if spawn_plate_timer > spawn_plate_timer_max:
		spawn_plate_timer = 0.0
		if kitchen_manager and kitchen_manager.is_game_playing() and plates_spawned_amount < plates_spawned_amount_max:
			plates_spawned_amount += 1
			plate_spawned.emit()

func interact(player: Player) -> void:
	if not player.picked_object and plates_spawned_amount > 0 and plate_kitchen_object_res != null:
		plates_spawned_amount -= 1
		var new_kitchen_object := KitchenObject.spawn(plate_kitchen_object_res, player.kitchen_object_parent)
		player.set_kitchen_object(new_kitchen_object)
		plate_removed.emit()
