@tool
extends Control

@export var number: int = 1:
	set(new_value):
		number = new_value
		if Engine.is_editor_hint() and %Number != null:
			set_number_text(number)

@export var title: String = "This is the section title":
	set(new_value):
		title = new_value
		if Engine.is_editor_hint() and %Title != null:
			%Title.text = title

@export var description: String = "This is the section description":
	set(new_value):
		description = new_value
		if Engine.is_editor_hint() and %Description != null:
			%Description.text = description

func _ready() -> void:
	set_number_text(number)
	%Title.text = title
	%Description.text = description

func set_number_text(new_number: int) -> void:
	%Number.text = str(new_number) if new_number >= 9 else "0" + str(new_number)
