class_name Level extends Node2D

@export var hbox : HBoxContainer
@export var animation : AnimationPlayer
@export var announcement_label : RichTextLabel
@export var countdown : Countdown
@export var offset_range_label : Label
@export var timer_label : Label
@export var level_count : int = 1
@export_category("Options")
@export_range(1, 4) var difficulty : int = 2
@export var offset_overwrite : int = 0

signal try

var available_verifies : int:
	set(value):
		available_verifies = value
		available_verifies = clamp(available_verifies, 0, 10)
		try.emit()
var desired_length : int = 4:
	set(value):
		desired_length = value
		desired_length = clamp(desired_length, 4, 7)
var word : String
var selected_char : int

func _ready() -> void:
	set_process(false)
	
	@warning_ignore("integer_division")
	desired_length = round(level_count/5) + 4
	if level_count != 1:
		countdown.start(3)
	
	Signals.char_selected.connect(on_char_selected)
	available_verifies = difficulty
	print("tries", available_verifies)
	
	var category : Array[String] = WordList.get_random_list()
	var category2 : Array[String] 
	if difficulty > 2 && randi_range(0, 1) == 0 || difficulty == 4:
		category2 = WordList.get_random_list()
		while category[0] == category2[0]:
			category2 = WordList.get_random_list()
	
	countdown.start(0.1)
	await countdown.finished
	
	announcement_label.set_announcement_text(category, category2)
	
	if category2 && randi_range(0, 1) == 0:
		category = category2
	
	word = category.pick_random()
	
	while !is_in_range(word.length(), desired_length - 2, desired_length + 1):
		word = category.pick_random()
	
	word = word.to_upper()
	var ascii_buffer : PackedByteArray = word.to_ascii_buffer()
	
	animation.play("start")
	
	var true_offset_idx : Array[int]
	@warning_ignore("integer_division")
	var half_size : float = ascii_buffer.size()/2
	for i in ceil(half_size):
		var contender : int = randi_range(0, ascii_buffer.size() - 1)
		while true_offset_idx.has(contender):
			contender = randi_range(0, ascii_buffer.size() - 1)
		true_offset_idx.append(contender)
	
	print(true_offset_idx)
	
	for i in range(ascii_buffer.size()):
		var c : String = char(ascii_buffer[i])
		var label_scene : PackedScene = preload("res://minigame/char_label.tscn")
		var label : CharLabel = label_scene.instantiate()
		label.initial_offset = _get_char_offset()
		_set_offset_range(true_offset_idx, i, label)
		label.c = c
		hbox.add_child(label)

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if Input.is_action_pressed("CTRL"):
		if Input.is_action_just_pressed("INCREASE"):
			if hbox.get_child_count() >= selected_char + 2:
				Signals.char_selected.emit(hbox.get_child(selected_char + 1))
		if Input.is_action_just_pressed("DECREASE"):
			if selected_char - 1 >= 0:
				Signals.char_selected.emit(hbox.get_child(selected_char - 1))
	
	if Input.is_action_just_pressed("ui_accept"):
		_verify()

func _verify() -> void:
	var final : String = ""
	for c in hbox.get_children():
		if !c is CharLabel:
			return
		c = c as CharLabel
		final += c.get_current_letter()
	available_verifies -= 1
	if final != word:
		_lose()
		animation.play("fail")
		return
	
	_win()

func _lose() -> void:
	_stop_timer()
	set_process(false)
	hbox.get_child(selected_char).set_process(false)
	get_tree().change_scene_to_file("res://ui/loser_screen.tscn")

func _win() -> void:
	animation.play("win")
	_stop_timer()
	set_process(false)
	hbox.get_child(selected_char).set_process(false)

func next_level() -> void:
	var next_level_scene : PackedScene = preload("res://minigame/level.tscn")
	var next_level_node : Level = next_level_scene.instantiate()
	next_level_node.level_count = level_count+1
	next_level_node.difficulty = difficulty
	if next_level_node.level_count % 5 == 0 || next_level_node.level_count == 2:
		next_level_node.difficulty = difficulty + 1
	get_tree().change_scene_to_node(next_level_node)

func _set_offset_range(toi : Array[int], char_idx : int, label : CharLabel) -> void:
	print(char_idx)
	if toi.has(char_idx):
		label.offset_rangex = label.initial_offset
		label.offset_rangey = label.initial_offset
	else:
		label.offset_rangex = label.initial_offset - randi_range(1, difficulty)
		label.offset_rangey = label.initial_offset + randi_range(1, difficulty)
		if label.offset_rangex < 0 && label.offset_rangey < 0:
			var x : int = label.offset_rangex
			label.offset_rangex = label.offset_rangey
			label.offset_rangey = x
	
	label.offset_rangex *= -1
	label.offset_rangey *= -1

func _get_char_offset(offset_range : int = 5) -> int:
	if offset_overwrite == 0:
		return randi_range(offset_range*(-1), offset_range)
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

func _stop_timer() -> void:
	timer_label.set_process(false)

func is_in_range(value: int, min_value: int, max_value: int) -> bool:
	return value >= min_value and value <= max_value
