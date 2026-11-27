extends LineDrawerBase

@export var positions: Array[Node3D]
@export var color: Color = Color.WHITE
@export var thickness: float = 4

var _camera: Camera3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_camera = get_viewport().get_camera_3d()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if _camera != null:
		queue_redraw()

func _draw() -> void:
	for i in range(0, positions.size() - 1, 2):
		var edge_start = _camera.unproject_position(positions[i].global_position)
		var edge_end = _camera.unproject_position(positions[i + 1].global_position)
		draw_capped_line(edge_start, edge_end, color, thickness)
