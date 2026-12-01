extends Control

@export var vbox : VBoxContainer

const SAVE_PATH := "user://leaderboard.json"
var entries: Array[Dictionary] = []

func save_leaderboard() -> void:
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		push_error("Could not open leaderboard file for writing.")
		return
	
	file.store_string(JSON.stringify({"entries": entries}))

func load_leaderboard() -> void:
	entries.clear()
	
	if not FileAccess.file_exists(SAVE_PATH):
		return
	
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		push_error("Could not open leaderboard file for reading.")
		return
	
	var parsed = JSON.parse_string(file.get_as_text())
	if parsed is Dictionary and parsed.get("entries", []) is Array:
		entries = parsed["entries"]
