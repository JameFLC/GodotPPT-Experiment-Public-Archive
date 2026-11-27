
@tool
extends ListElement

func update_text(number: int, title: String):
	var number_node = $SectionNumber as Label
	var title_node = $SectionTitle as Label
	if number_node and title_node:
		number_node.text = str(number) if number >= 10 else "0" + str(number)
		title_node.text = title
