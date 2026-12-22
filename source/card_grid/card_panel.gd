@tool
extends PanelContainer

const CardButton = preload("res://card_grid/card_button/card_button.tscn")

@export_multiline var button_string: String = "":
	set(_button_string):
		button_string = _button_string
		remove_buttons()
		var emojis = split_emojis(button_string)
		for emoji in emojis:
			var button = create_button(emoji)
			%Grid.add_child(button)

func remove_buttons():
	for button in %Grid.get_children():
		button.queue_free()

func create_button(button_char):
	var button = CardButton.instantiate()
	button.text = button_char
	return button
	
func split_emojis(text: String) -> PackedStringArray:
	var result: PackedStringArray = []
	if text.is_empty():
		return result
	var ts := TextServerManager.get_primary_interface()
	# Returns the end index of every Unicode grapheme cluster in the string
	var breaks := ts.string_get_character_breaks(text)
	var start := 0
	for end in breaks:
		result.append(text.substr(start, end - start))
		start = end
	# Append the final segment after the last break
	if start < text.length():
		result.append(text.substr(start))
	return result
