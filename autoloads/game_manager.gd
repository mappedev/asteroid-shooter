extends Node

signal game_over
signal score_changed

var _current_score: int = 0
var _is_game_over: bool = false


func _process(_delta: float) -> void:
	if _is_game_over and Input.is_action_just_pressed("shoot"):
		get_tree().reload_current_scene()
		_current_score = 0
		_is_game_over = false


func add_score(points: int) -> void:
	if not _is_game_over:
		_current_score += points
		score_changed.emit()


func set_is_game_over(value: bool) -> void:
	_is_game_over = value
	if _is_game_over:
		game_over.emit()


func get_current_score() -> int:
	return _current_score


func get_is_game_over() -> bool:
	return _is_game_over
