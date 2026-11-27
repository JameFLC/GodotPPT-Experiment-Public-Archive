extends LineDrawerBase

@export var positions: Array[Node3D]
@export var color: Color = Color.WHITE
@export var thickness: float = 4
@export var size: float = 3
@export var angle: float = 45

var _camera: Camera3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_camera = get_viewport().get_camera_3d()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if _camera != null:
		queue_redraw()

func _draw() -> void:
	var screen_positions: Array[Vector2]
	for node in positions:
		screen_positions.append(_camera.unproject_position(node.global_position))
	draw_multiline_arrow(screen_positions, size, angle,color, thickness)
