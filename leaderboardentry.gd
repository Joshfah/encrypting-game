class_name Leaderboardentry extends RichTextLabel

var player : String
var score : int

func _ready() -> void:
	text = player + " - " + str(score)
