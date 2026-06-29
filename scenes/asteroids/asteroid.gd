extends Area2D

@export var explosion_scene: PackedScene
@export var min_speed: float
@export var max_speed: float
@export var min_rotation: float
@export var max_rotation: float
@export var points: int

var _speed: float
var _rotation: float


func _ready() -> void:
	_speed = randf_range(min_speed, max_speed)
	_rotation = randf_range(min_rotation, max_rotation)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x -= _speed * delta
	rotation_degrees += _rotation * delta


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("laser"):
		GameManager.add_score(points)

	if area.is_in_group("laser") or area.is_in_group("player"):
		destroy()


func destroy():
	var explosion := explosion_scene.instantiate()
	add_sibling(explosion)
	explosion.position = position
	queue_free()
