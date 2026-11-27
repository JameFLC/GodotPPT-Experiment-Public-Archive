extends Node3D

@export var color: Color = Color.BLACK:
	set(new_value):
		color = new_value
		$Drawer.color = color
	get:
		return color
@export var thickness: float = 4:
	set(new_value):
		thickness = new_value
		$Drawer.thickness = thickness
	get:
		return thickness

func _ready() -> void:
	$Drawer.color = color
	$Drawer.thickness = thickness
