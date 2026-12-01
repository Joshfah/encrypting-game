class_name CharLabel extends Control

@onready var select_animation : AnimationPlayer = $SelectAnimation
@onready var ascii_label: Label = $AsciiPosition
@onready var label : Label = $Label
@onready var select : Node2D = $Node2D
@onready var offset_label : Label = $Offset

var selected : bool = false:
	set(value):
		if value == true:
			set_process(true)
			select.show()
			select_animation.play("blink")
		else:
			set_process(false)
			select_animation.stop()
			select.hide()

var c : String
var initial_offset : int
var offset_rangex : int
var offset_rangey : int
var char_offset : int:
	set(value):
		char_offset = value
		_update_char()

func _ready() -> void:
	char_offset = initial_offset
	_update_char()
	select.hide()
	set_process(false)

func _update_char() -> void:
	if c.is_empty():
		return
	
	var alphabet_index : int = c.to_ascii_buffer()[0] - 65
	var shifted_index : int = posmod(alphabet_index + char_offset, 26)
	
	if offset_label != null:
		offset_label.text = str(char_offset - initial_offset)
	
	label.text = char(shifted_index + 65)
	ascii_label.text = str(shifted_index)

func _process(delta: float) -> void:
	select_animation.play("blink")
	_handle_input()

func _handle_input() -> void:
	if Input.is_action_pressed("CTRL"):
		return
	if Input.is_action_just_pressed("DECREASE"):
		if Input.is_action_pressed("MODIFIER"):
			char_offset -= 5
		else:
			char_offset -= 1
	if Input.is_action_just_pressed("INCREASE"):
		if Input.is_action_pressed("MODIFIER"):
			char_offset += 5
		else:
			char_offset += 1

func get_current_letter() -> String:
	return label.text

func _on_button_button_down() -> void:
	Signals.char_selected.emit(self)
