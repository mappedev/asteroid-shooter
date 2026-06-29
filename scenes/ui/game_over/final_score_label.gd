extends Label


func _ready() -> void:
	GameManager.game_over.connect(_on_game_over)

func _on_game_over() -> void:
	text = "Your Score: " + str(GameManager.get_current_score())
