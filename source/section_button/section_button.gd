@tool
extends Button

@export_enum("🏨","🚕","🍖","👕") var section: String = "🏨":
	set(_section):
		section = _section
		text = section
