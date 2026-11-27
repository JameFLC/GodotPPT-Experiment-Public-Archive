extends Control

signal on_slide_chosen(new_frame: int)
signal on_back_button_pressed()
signal on_forward_button_pressed()

func update_label(new_frame: int, total: int) -> void:
	%Label.show()
	%Label.text = formated_int(new_frame) + "/" + formated_int(total)

func formated_int(value: int) -> String:
	return ("" if value >= 10 else "0") + str(value)


func _on_back_button_pressed() -> void:
	on_back_button_pressed.emit()
	pass # Replace with function body.


func _on_forward_button_pressed() -> void:
	on_forward_button_pressed.emit()
	print("front")
	pass # Replace with function body.

func _on_number_input_text_submitted(new_text: String) -> void:
	if %NumberInput.text.is_valid_int():
		var new_frame = int(%NumberInput.text)
		on_slide_chosen.emit(new_frame)
		print("text submited")

	reset_number_input()

func _on_number_input_focus_exited() -> void:
	reset_number_input()
	pass # Replace with function body.

func reset_number_input() -> void:
	# Force unfocus
	%NumberInput.hide()
	%NumberInput.show()
	%NumberInput.text = ""
	%Label.show()


func _on_number_input_focus_entered() -> void:
	%Label.hide()
