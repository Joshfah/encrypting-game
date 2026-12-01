class_name Countdown extends Control

@export var timer : Timer
@export var timer_label : RichTextLabel

signal finished

func _ready() -> void:
	set_process(false)

func start(wait_time : float) -> void:
	set_process(true)
	timer.start(wait_time)

func _process(delta : float) -> void:
	timer_label.text = "Naechstes Level in: " + str(round(timer.time_left))

func _on_timer_timeout() -> void:
	finished.emit()
	queue_free()
