extends PropertyKeyframe

@export var end_value : float

func _ready() -> void:
	_end_value = end_value
	super()

func on_is_active() -> void:
	if _previous_keyframe:
		_previous_keyframe.stop_keyframe()
	if _next_keyframe:
		_next_keyframe.stop_keyframe()
	tween_property(node, property, _end_value ,duration, delay, transition, ease)
