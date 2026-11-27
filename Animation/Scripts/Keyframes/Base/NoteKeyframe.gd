extends PropertyKeyframe

@export_multiline var end_value : String

func _ready() -> void:
	duration = 0;
	delay = 0
	_end_value = end_value
	super()

func on_is_active() -> void:
	node.text = _end_value

# TODO : désactiver cette fonction si à la frame d'avant il y a une autre frame du type, sinon on rique d'avoir un overide chelou
func on_previous_is_active() -> void:
	if _default_value != null and node != null and "property" != "":
		if _is_previous_enabled:
			#print(str(get_path()) + " previous is active")
				node.text = _default_value
