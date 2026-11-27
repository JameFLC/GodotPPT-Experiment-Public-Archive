class_name PropertyKeyframe
extends Keyframe

@export_category("Reference")
@export var node : Node
@export var property : String

@export_category("Tweening")
@export var duration: float = .5
@export var delay: float = 0
@export var transition = Tween.TRANS_SINE
@export var ease = Tween.EASE_IN_OUT

@export_category("Misc")
@export var make_visible_at_launch: bool = true

@onready var _default_value
@onready var _end_value

var _is_valid = true
var _is_previous_enabled = true

var _previous_keyframe: PropertyKeyframe
var _next_keyframe: PropertyKeyframe

func _ready() -> void:
	# Unhide at launch
	if make_visible_at_launch:
		if "visible" in node:
			node.visible = true
	var parsed_value = node.get_indexed(property)
	if parsed_value == null:
		_is_valid = false
		#printerr(str(self.get_path()) + " property is not set correctly")
	_default_value = parsed_value

func on_is_active() -> void:
	if _previous_keyframe:
		_previous_keyframe.stop_keyframe()
	if _next_keyframe:
		_next_keyframe.stop_keyframe()
	tween_property(node, property, _end_value ,duration, delay, transition, ease)

# TODO : désactiver cette fonction si à la frame d'avant il y a une autre frame du type, sinon on rique d'avoir un overide chelou
func on_previous_is_active() -> void:
		#if _default_value != null and node != null and "property" != "":
	if _is_previous_enabled:
		#print(str(get_path()) + " previous is active")
		tween_property(node, property, _default_value ,duration, 0, transition, ease)

func get_node_path() -> NodePath:
	return str(node.get_path()) + ":" + property

func get_default_value():
	return _default_value

func get_end_value():
	return _end_value

func override_default_value(new_default_value) -> void:
	#print(str(get_path()) + " new default value is " + str(new_default_value))
	_default_value = new_default_value

func disable_on_previous() -> void:
	_is_previous_enabled = false

func set_next_keyframe_ref(next_keyframe : PropertyKeyframe) -> void:
	_next_keyframe = next_keyframe

func set_previous_keyframe_ref(previous_keyframe : PropertyKeyframe) -> void:
	_previous_keyframe = previous_keyframe
