extends Node2D

@export var first: Node3D
@export var middle: Node3D
@export var end: Node3D

@export var color: Color = Color.BLACK

var _camera: Camera3D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_camera = get_viewport().get_camera_3d()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	queue_redraw()

func _draw() -> void:
	draw_polygon(process_coordinates(), [color])
	pass

func process_coordinates() -> PackedVector2Array:
	return [get_screen_position(first),
			get_screen_position(middle),
			get_screen_position(end)]

func get_screen_position(node: Node3D) -> Vector2:
	return _camera.unproject_position(node.global_position)
