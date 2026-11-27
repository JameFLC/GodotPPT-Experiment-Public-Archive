@tool
extends Control

@export var title: String = "Slide title":
	set(new_value):
		title = new_value
		if Engine.is_editor_hint() and %Title != null:
			%Title.text = title

@export_multiline var rich_text: String = "Hi":
	set(new_value):
		rich_text = new_value
		if Engine.is_editor_hint() and %RichText != null:
			%RichText.text = rich_text

@export_category("Layout")
@export_enum("Left", "Center","Right") var text_position: String = "Left":
	set(new_value):
		text_position = new_value
		if Engine.is_editor_hint() and %TextPositioner != null:
			setup_text_position(text_position)

func _ready() -> void:
	%Title.text = title
	%RichText.text = rich_text
	setup_text_position(text_position)

func setup_text_position(new_position: String) -> void:
	if new_position == "Right":
		(%Title as Label).horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		(%TextPositioner as HBoxContainer).alignment = BoxContainer.ALIGNMENT_END
	elif new_position == "Center":
		(%Title as Label).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		(%TextPositioner as HBoxContainer).alignment = BoxContainer.ALIGNMENT_CENTER
	else:
		(%Title as Label).horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		(%TextPositioner as HBoxContainer).alignment = BoxContainer.ALIGNMENT_BEGIN
	pass
