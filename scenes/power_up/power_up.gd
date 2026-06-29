extends Area2D


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		for asteroid in get_tree().get_nodes_in_group("asteroids"):
			asteroid.destroy()

		queue_free()
