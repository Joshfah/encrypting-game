extends Button

func _on_pressed() -> void:
	var next_level_scene : PackedScene = preload("res://minigame/level.tscn")
	var next_level_node : Level = next_level_scene.instantiate()
	next_level_node.level_count = 1
	next_level_node.difficulty = 1
	get_tree().change_scene_to_node(next_level_node)
