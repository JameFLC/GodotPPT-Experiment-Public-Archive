extends Label

@export var font_size_step: int = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	if Input.is_action_just_pressed("NoteZoomIn"):
		var current_font_size: float = self.get("theme_override_font_sizes/font_size")
		self.set("theme_override_font_sizes/font_size", current_font_size + font_size_step)
		get_theme_font_size("font_size")

	if Input.is_action_just_pressed("NoteZoomOut"):
		var current_font_size: float = self.get("theme_override_font_sizes/font_size")
		self.set("theme_override_font_sizes/font_size", current_font_size - font_size_step)
