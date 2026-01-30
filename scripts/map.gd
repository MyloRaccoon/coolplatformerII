extends Node2D
class_name Map

@export var spawn_point: Vector2

func _on_dead_zone_body_entered(body: Node2D) -> void:
	if body is Player:
		body.die()
