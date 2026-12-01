extends Label

var passed_time : float = 0

func _ready() -> void:
	set_process(false)

func start() -> void:
	set_process(true)

func _process(delta: float) -> void:
	passed_time += delta
	
	text = str(roundf(passed_time*10)/10)
