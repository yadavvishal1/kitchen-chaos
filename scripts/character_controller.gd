class_name Player
extends CharacterBody3D

signal picked_something(pos: Vector3)

@export var move_speed: float = 6.0
@export var rot_speed: float = 10.0

var is_walking: bool = false
var selected_counter: BaseCounter = null
var picked_object: KitchenObject = null

@onready var kitchen_object_parent: Node3D = $KitchenObjectParent
@onready var raycast: RayCast3D = $RayCast3D
@onready var kitchen_manager: KitchenManager = %KitchenManager if has_node("%KitchenManager") else null

func _ready() -> void:
	GameInput.interact_pressed.connect(_on_interact_pressed)
	GameInput.interact_alternate_pressed.connect(_on_interact_alternate_pressed)

func _on_interact_pressed() -> void:
	if kitchen_manager and not kitchen_manager.is_game_playing():
		return
	if is_instance_valid(selected_counter):
		selected_counter.interact(self)

func _on_interact_alternate_pressed() -> void:
	if kitchen_manager and not kitchen_manager.is_game_playing():
		return
	if is_instance_valid(selected_counter):
		selected_counter.interact_alternate(self)

func _physics_process(delta: float) -> void:
	handle_movement(delta)
	handle_interactions()

func handle_interactions() -> void:
	var new_selected_counter: BaseCounter = null
	if raycast and raycast.is_colliding():
		var counter = raycast.get_collider()
		if counter is BaseCounter:
			new_selected_counter = counter

	if new_selected_counter != selected_counter:
		if is_instance_valid(selected_counter):
			selected_counter.deselect()
		if new_selected_counter != null:
			new_selected_counter.select()
		selected_counter = new_selected_counter

func handle_movement(delta: float) -> void:
	var input_vector := GameInput.get_movement_vector_normalized()
	if not input_vector.is_zero_approx():
		var move_dir := Vector3(input_vector.x, 0.0, input_vector.z) * move_speed
		velocity = move_dir
		rotation.y = lerp_angle(rotation.y, atan2(move_dir.x, move_dir.z), delta * rot_speed)
	else:
		velocity = Vector3.ZERO

	move_and_slide()
	is_walking = velocity.length_squared() > 0.01

func get_kitchen_object() -> KitchenObject:
	return picked_object

func set_kitchen_object(new_picked_object: KitchenObject) -> void:
	picked_object = new_picked_object
	if new_picked_object != null:
		picked_something.emit(global_position)

func clear_kitchen_object() -> void:
	picked_object = null
