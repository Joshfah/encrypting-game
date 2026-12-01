extends Button

@export var line_edit : LineEdit

func _on_pressed() -> void:
	var playername : String = line_edit.text
