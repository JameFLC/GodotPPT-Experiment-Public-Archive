
extends PropertyKeyframe

@export var end_value : Color = Color.WHITE

func _ready() -> void:
	_end_value = end_value
	super()
