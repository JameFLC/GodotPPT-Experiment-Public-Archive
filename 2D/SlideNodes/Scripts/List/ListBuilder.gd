@tool
class_name ListBuilder
extends Control

@export var scene: PackedScene:
	set(new_value):
		scene = new_value
		if Engine.is_editor_hint() and $ElementContainer != null:
			setup_elements(elements)

@export var elements: Array[String] = ["Part one", "Part Two", "Part Three"]:
	set(new_value):
		elements = new_value
		if Engine.is_editor_hint() and $ElementContainer != null:
			setup_elements(elements)

func _ready() -> void:
	setup_elements(elements)

func setup_elements(new_elements: Array[String]) -> void:
	var container = $ElementContainer

	for node in container.get_children():
		container.remove_child(node)

	var index: int = 1
	if not scene:
		return

	for part in new_elements:
		var element_scene_instance = scene.instantiate()
		container.add_child(element_scene_instance)
		var list_base = element_scene_instance as ListElement
		if not list_base:
			return
		list_base.update_text(index, part)
		index += 1
