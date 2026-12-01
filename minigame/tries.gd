extends Label

@export var context : Level

func _ready() -> void:
	text = "Versuche: " + str(context.available_verifies)
	context.try.connect(_on_try)

func _on_try() -> void:
	text = "Versuche: " + str(context.available_verifies)
