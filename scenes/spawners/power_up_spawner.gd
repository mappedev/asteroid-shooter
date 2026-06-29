extends Marker2D

@export var power_up_scene: PackedScene

@onready var timer = $Timer

var min_x: float
var max_x: float
var min_y: float
var max_y: float


func _ready() -> void:
	var temp := power_up_scene.instantiate()
	var shape := temp.get_node("CollisionShape2D").shape as RectangleShape2D
	var half := shape.size / 2
	temp.free()

	min_x = half.x
	min_y = half.y
	max_x = (get_viewport().size.x / 2) - half.x
	max_y = get_viewport().size.y - half.y


func _create_power_up() -> void:
	var power_up: Node = power_up_scene.instantiate()
	add_child(power_up)

	var rand_x_position = randf_range(min_x, max_x)
	var rand_y_position = randf_range(min_y, max_y)
	power_up.global_position = Vector2(rand_x_position, rand_y_position)


func _on_timer_timeout() -> void:
	if GameManager.get_is_game_over():
		timer.stop()
	
	_create_power_up()
