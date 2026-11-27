@tool
extends Control

@export var title: String = "Summary":
	set(new_value):
		title = new_value
		if Engine.is_editor_hint() and $Container/Title != null:
			$Container/Title.text = title

@export var sections: Array[String] = ["Part one", "Part Two", "Part Three"]:
	set(new_value):
		sections = new_value
		if Engine.is_editor_hint() and %SectionBuilder != null:
			setup_parts(sections)

func _ready() -> void:
	$Container/Title.text = title
	setup_parts(sections)

func setup_parts(new_sections: Array[String]) -> void:
	(%SectionBuilder as ListBuilder).setup_elements(new_sections)
