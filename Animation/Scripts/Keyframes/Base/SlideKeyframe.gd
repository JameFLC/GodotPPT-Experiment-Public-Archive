class_name SlideKeyframe
extends PropertyKeyframe

@export_category("Parameters")
@export var color: Color = Color.WHITE
@export var hidden_by_default: bool = true
@export var hide_next_frame: bool = true
@export_category("Reference")

var _base_color: Color

func _ready() -> void:
	if hidden_by_default and node is Control:
		(node as Control).modulate = Color.TRANSPARENT
	property = "modulate"
	_end_value = color
	super()

func on_next_is_active() -> void:
	print(str(get_path()) + "Next Active")
	if hide_next_frame:
		print(str(get_path()) + " Should Hide")
		tween_property(node, "modulate", Color.TRANSPARENT , duration, delay, transition, ease)
