extends Node

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Handle fullscreen toggle
	if Input.is_action_just_pressed("FullscreenToggle"):
		if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		else :
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
