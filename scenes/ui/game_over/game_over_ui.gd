extends Control

@onready var final_score_label = %FinalScoreLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.game_over.connect(_on_game_over)


func _on_game_over() -> void:
	visible = true
	final_score_label.text = "Yor Score: " + str(GameManager.get_current_score())
