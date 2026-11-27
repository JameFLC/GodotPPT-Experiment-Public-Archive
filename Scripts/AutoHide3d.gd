extends Node3D

@export var auto_hide: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if auto_hide:
		visible = false
