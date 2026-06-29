extends Marker2D

@export var asteroid_scenes: Array[PackedScene]
@export var min_y: float
@export var max_y: float

@onready var timer = $Timer


func _create_asteroid() -> void:
	var big_asteroid: Node = asteroid_scenes.pick_random().instantiate()
	add_child(big_asteroid)
	big_asteroid.global_position.y = randf_range(min_y, max_y)


func _on_timer_timeout() -> void:
	if GameManager.get_is_game_over():
		timer.stop()

	_create_asteroid()
