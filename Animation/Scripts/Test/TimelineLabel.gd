extends Label

func _ready() -> void:
	text = ""

func update_label(new_frame: int, total: int) -> void:
	text = str(new_frame) + "/" + str(total)
