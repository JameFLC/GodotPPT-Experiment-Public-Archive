class_name Keyframe
extends Node

var _tween: Tween

func on_previous_is_active() -> void:
	pass

func on_is_active() -> void:
	pass

func on_next_is_active() -> void:
	pass

func tween_property(node_ref: Node, property_path: String, value, tween_duration: float,tween_delay: float, transition_type = Tween.TRANS_SINE, ease_type = Tween.EASE_IN_OUT ) -> void:
	if _tween:
		_tween.kill()
	_tween = create_tween().bind_node(self)
	var default_value = node_ref.get_indexed(property_path)
	_tween.tween_property(node_ref,property_path,default_value,tween_delay)
	_tween.set_trans(transition_type).set_ease(ease_type).tween_property(node_ref,property_path, value, tween_duration)

func stop_keyframe() -> void:
	if _tween:
		_tween.kill()
