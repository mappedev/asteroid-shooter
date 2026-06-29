extends Label


func _ready() -> void:
	GameManager.score_changed.connect(_on_score)


func _on_score() -> void:
	text = "SCORE: " + str(GameManager.get_current_score())

