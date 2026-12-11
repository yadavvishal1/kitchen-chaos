@tool
extends EditorScenePostImport

const MATERIAL_PATHS_BY_MODEL: Dictionary = {
	"bread_bottom": "res://assets/materials/bread.tres",
	"bread_top": "res://assets/materials/bread.tres",
	"burned_meat_patty": "res://assets/materials/meat.tres",
	"cabbage": "res://assets/materials/lettuce.tres",
	"cabbage_slice_flat": "res://assets/materials/lettuce.tres",
	"cabbage_slice_shaped": "res://assets/materials/lettuce.tres",
	"cheese_block": "res://assets/materials/cheese.tres",
	"cheese_slice": "res://assets/materials/cheese.tres",
	"chopping_board": "res://assets/materials/chopping_board.tres",
	"cooked_meat_patty": "res://assets/materials/meat.tres",
	"counter_hole": "res://assets/materials/kitchen_counter_wood.tres",
	"counter_solid": "res://assets/materials/kitchen_counter_wood.tres",
	"double_doors": "res://assets/materials/kitchen_counter_wood.tres",
	"frying_pan": "res://assets/materials/frying_pan.tres",
	"knife": "res://assets/materials/knife.tres",
	"plate": "res://assets/materials/plate.tres",
	"single_door": "res://assets/materials/kitchen_counter_wood.tres",
	"stove_counter": "res://assets/materials/stove.tres",
	"tomato": "res://assets/materials/tomato.tres",
	"tomato_slice": "res://assets/materials/tomato.tres",
	"trash_bin": "res://assets/materials/trash_bin.tres",
	"uncooked_meat_patty": "res://assets/materials/meat.tres",
}


func _post_import(scene: Node) -> Object:
	var model_name := get_source_file().get_file().get_basename()
	var material_path: String = MATERIAL_PATHS_BY_MODEL.get(model_name, "")
	if material_path.is_empty():
		return scene

	var material := load(material_path) as Material
	if material == null:
		push_error("Could not load imported mesh material: %s" % material_path)
		return scene

	_apply_material_to_meshes(scene, material)
	return scene


func _apply_material_to_meshes(node: Node, material: Material) -> void:
	if node is MeshInstance3D and node.mesh != null:
		for surface_index in range(node.mesh.get_surface_count()):
			node.set_surface_override_material(surface_index, material)

	for child in node.get_children():
		_apply_material_to_meshes(child, material)
