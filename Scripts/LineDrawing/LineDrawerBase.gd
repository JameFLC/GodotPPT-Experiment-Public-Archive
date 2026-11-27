class_name LineDrawerBase
extends Node2D

func draw_arrow(from: Vector2, to: Vector2, size: float, angle: float,  color: Color, thickness: float) -> void:
	draw_capped_line(from, to, color, thickness)
	draw_arrow_head(to, to - from, size, angle, color, thickness)

func draw_multiline_arrow(positions: Array[Vector2], size: float, angle: float, color: Color, thickness: float, draw_last_cap: bool = true) -> void:
	if positions.size() < 2:
		push_warning("not able to draw multiline arrow without at least two positions")
		return

	draw_capped_multi_line(positions, color, thickness)
	draw_arrow_head(positions[-1],positions[-1] - positions[-2], size, angle, color, thickness)

func draw_arrow_head(position: Vector2, direction: Vector2, size: float, angle: float, color: Color, thickness: float) -> void:
	var left_branch_pos = position + direction.normalized().rotated(PI + deg_to_rad(angle)) * size * thickness
	var right_branch_pos = position + direction.normalized().rotated(PI + deg_to_rad(-angle)) * size * thickness

	var positions: Array[Vector2] = [left_branch_pos, position, right_branch_pos]
	draw_capped_multi_line(positions, color, thickness)

func draw_capped_line(from: Vector2, to: Vector2, color: Color, thickness: float) -> void:
	draw_line(from, to, color, thickness, false)
	draw_circle(from,thickness / 2, color)
	draw_circle(to,thickness / 2, color)

func draw_capped_multi_line(positions: Array[Vector2], color: Color, thickness: float, draw_last_cap: bool = true) -> void:

	if positions.size() < 2:
		push_warning("not able to draw multiline without at least two positions")
		return
	for i in positions.size() - 1:
		draw_circle(positions[i], thickness / 2, color)
		draw_line(positions[i], positions[i+1],color, thickness, false)

	if draw_last_cap:
		draw_circle(positions[-1], thickness / 2, color)
