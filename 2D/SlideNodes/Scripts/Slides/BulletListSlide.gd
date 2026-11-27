@tool
extends Control

@export var title: String = "Slide title":
	set(new_value):
		title = new_value
		if Engine.is_editor_hint() and %Title != null:
			%Title.text = title

@export var list_title: String = "Bullet list title":
	set(new_value):
		list_title = new_value
		if Engine.is_editor_hint() and %ListTitle != null:
			%ListTitle.text = list_title

@export var list_elements: Array[String] = ["Element one", "Element Two", "Element Three"]:
	set(new_value):
		list_elements = new_value
		if Engine.is_editor_hint() and %ListBuilder != null:
			setup_parts(list_elements)

@export_category("Layout")
@export_enum("Left", "Center","Right") var text_position: String = "Left":
	set(new_value):
		text_position = new_value
		if Engine.is_editor_hint() and %ListPositioner != null:
			setup_text_position(text_position)

func _ready() -> void:
	%Title.text = title
	%ListTitle.text = list_title
	setup_parts(list_elements)
	setup_text_position(text_position)

func setup_parts(new_sections: Array[String]) -> void:
	(%ListBuilder as ListBuilder).setup_elements(new_sections)

func setup_text_position(new_position: String) -> void:
	if new_position == "Right":
		(%Title as Label).horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		(%ListPositioner as HBoxContainer).alignment = BoxContainer.ALIGNMENT_END
	elif new_position == "Center":
		(%Title as Label).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		(%ListPositioner as HBoxContainer).alignment = BoxContainer.ALIGNMENT_CENTER
	else:
		(%Title as Label).horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		(%ListPositioner as HBoxContainer).alignment = BoxContainer.ALIGNMENT_BEGIN
	pass
