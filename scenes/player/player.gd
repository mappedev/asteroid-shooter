extends CharacterBody2D

@export var laser_scene: PackedScene
@export var speed: float 
@export var acceleration: float
@export var deceleration: float


func _physics_process(delta: float) -> void:
	if GameManager.get_is_game_over():
		return

	if Input.is_action_just_pressed("shoot"):
		_create_laser()

	_process_inputs(delta)
	move_and_slide()


func _process_inputs(delta: float) -> void:
	# Físicas
	# Movimiento de cuerpos físicos (CharacterBody2D, RigidBody2D)
	var input = Input.get_vector("left", "right", "up", "down")
	var dir = input.normalized()

	if dir != Vector2.ZERO:
		velocity = lerp(velocity, dir * speed, acceleration * delta)
	else:
		velocity = lerp(velocity, Vector2.ZERO, deceleration * delta)


func _create_laser() -> void:
	var laser = laser_scene.instantiate()
	add_sibling(laser)
	laser.position = position


func _on_detection_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("asteroids"):
		GameManager.set_is_game_over(true)
		queue_free()
