extends Node

@export var rect: TextureRect

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rect.texture = self.get_viewport().get_texture()
