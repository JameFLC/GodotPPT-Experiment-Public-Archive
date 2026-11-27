class_name Percent
extends Label

@export_range(0,1) var amount: float:
	set(value):
		amount = value
		text = generate_text()
	get:
		return amount

func generate_text() -> String:
	return "%d%%" % int(amount * 100)
