extends Label


@export var amount: float:
	set(value):
		amount = value
		text = generate_text()
	get:
		return amount

func generate_text() -> String:
	return "%.1f" % amount
