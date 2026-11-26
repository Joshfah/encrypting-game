extends Node2D

@export var hbox : HBoxContainer
@onready var offset_range_label : Label = $Control/OffsetRange
@export_category("Options")
@export_range(1, 5) var difficulty : int
@export var offset_overwrite : int = 0

var word : String
var selected_char : int

func _ready() -> void:
	Signals.char_selected.connect(on_char_selected)
	
	word = WordList.WORDS.pick_random()
	word = word.to_upper()
	
	for c in word.to_ascii_buffer():
		var label_scene : PackedScene = preload("res://minigame/char_label.tscn")
		var label : CharLabel = label_scene.instantiate()
		label.initial_offset = _get_char_offset()
		_set_offset_range(char(c), word, label)
		label.c = char(c)
		hbox.add_child(label)

func _process(delta: float) -> void:
	if Input.is_action_pressed("CTRL"):
		if Input.is_action_just_pressed("INCREASE"):
			if hbox.get_child_count() >= selected_char + 2:
				Signals.char_selected.emit(hbox.get_child(selected_char + 1))
				print(selected_char)
		if Input.is_action_just_pressed("DECREASE"):
			if selected_char - 1 >= 0:
				Signals.char_selected.emit(hbox.get_child(selected_char - 1))
				print(selected_char)

func _set_offset_range(c : String, word : String, label : CharLabel) -> void:
	var true_offset : int
	true_offset = randi_range(0, word.length())
	if word[true_offset - 1] == c:
		label.offset_rangex = label.initial_offset
		label.offset_rangey = label.initial_offset
	else:
		if randi_range(0, difficulty) == 0:
			label.offset_rangex = label.initial_offset
			label.offset_rangey = label.initial_offset
		else:
			label.offset_rangex = label.initial_offset - randi_range(1, 2)
			label.offset_rangey = label.initial_offset + randi_range(1, 2)

func _get_char_offset(range : int = 20) -> int:
	if offset_overwrite == 0:
		return randi_range(0, range)
	return offset_overwrite

func on_char_selected(c : CharLabel) -> void:
	selected_char = c.get_index()
	for child in hbox.get_children():
		child = child as CharLabel
		if child.get_index() == selected_char:
			child.selected = true
		else:
			child.selected = false
	offset_range_label.text = str(c.offset_rangex) + " bis " + str(c.offset_rangey)
