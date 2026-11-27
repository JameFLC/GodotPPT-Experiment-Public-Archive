extends Node2D

@export var keyframe: Keyframe

var is_launched = false


func _process(delta: float) -> void:
	if not is_launched:
		is_launched = true
		keyframe.on_is_active()
