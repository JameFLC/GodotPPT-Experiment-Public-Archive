@tool
extends ListElement

func update_text(number: int, title: String):
	var title_node = $BulletTitle as Label
	if title_node:
		title_node.text = title
