extends Button

func _on_pressed() -> void:
	var next_level_scene : PackedScene = preload("res://ui/start_menu.tscn")
	var next_level_node : Control = next_level_scene.instantiate()
	get_tree().change_scene_to_node(next_level_node)
