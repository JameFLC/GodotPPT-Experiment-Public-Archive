extends PropertyKeyframe

@export var end_value : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if node is AnimationPlayer:
		var animations: PackedStringArray = node.get_animation_list()
		if not animations.is_empty():
			node.play(animations[0])
			node.speed_scale = 0

	_end_value = end_value
	super()
	_default_value = 0

func on_is_active() -> void:
	if _previous_keyframe:
		_previous_keyframe.stop_keyframe()
	if _next_keyframe:
		_next_keyframe.stop_keyframe()
	tween_time(_end_value ,duration, transition, ease)

func on_previous_is_active() -> void:
		#if _default_value != null and node != null and "property" != "":
	if _is_previous_enabled:
		#print(str(get_path()) + " previous is active")
		tween_time(_default_value ,duration, transition, ease)


func tween_time(end_seconds: float, tween_duration: float, transition_type = Tween.TRANS_SINE, ease_type = Tween.EASE_IN_OUT ) -> void:
	if _tween:
		_tween.kill()
	_tween = create_tween().bind_node(self)
	_tween.set_trans(transition_type).set_ease(ease_type).tween_method(seek_to,node.current_animation_position, end_seconds,tween_duration)

func seek_to(second: float):
	node.seek(second, true)
