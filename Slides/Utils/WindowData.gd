extends Label

func update_label(new_frame: int, total: int) -> void:
	text = formated_int(new_frame) + "/" + formated_int(total)

func formated_int(value: int) -> String:
	return ("" if value >= 10 else "0") + str(value)
