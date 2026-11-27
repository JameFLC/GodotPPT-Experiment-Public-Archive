extends LineDrawerBase

@export var positions: Array[Node3D]
@export var color: Color = Color.BLACK
@export var thickness: float = 4
@export var size: float = 3
@export var angle: float = 45
@export var amount: float = 1
@export var relative: bool = true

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
	if amount == 0:
		return
	if positions.size() < 2:
		return

	var relative_distance: float = compute_relative_distance()
	var max_distance: float = relative_distance * amount if relative else amount
	var current_distance: float = 0

	var screen_positions: Array[Vector2]
	screen_positions.append(get_screen_position(positions[0]))

	for i in range(1, positions.size()):
		var previous_pos: Vector3 = positions[i - 1].global_position
		var current_pos: Vector3 = positions[i].global_position

		var current_length: float = (current_pos - previous_pos).length()
		var new_distance = current_distance + current_length

		var is_under_max_dist: bool = new_distance <= max_distance

		if is_under_max_dist:
			screen_positions.append(get_screen_position(positions[i]))
		else:
			var segment_amount: float = remap(max_distance, current_distance, new_distance, 0, 1)
			screen_positions.append(_camera.unproject_position(lerp(previous_pos, current_pos, segment_amount)))
			break
		current_distance = new_distance

	draw_multiline_arrow(screen_positions, size, angle,color, thickness)

func get_screen_position(node: Node3D) -> Vector2:
	return _camera.unproject_position(node.global_position)

func compute_relative_distance() -> float:
	if positions.size() < 2:
		return 0

	if positions.size() == 2:
		return (positions[0].global_position - positions[1].global_position).length()

	var total_length: float = 0
	for i in positions.size() - 1:
		total_length += (positions[i].global_position - positions[i + 1].global_position).length()

	return total_length
