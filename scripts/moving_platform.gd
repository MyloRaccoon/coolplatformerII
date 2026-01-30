extends AnimatableBody2D
 
@export var speed := 2.0
@export var distance_threeshold := 0.5
@export var goal_point: Vector2

@onready var origin_point = position

func _process(delta: float) -> void:
	
	position = position.lerp(goal_point, speed * delta)
	
	if position.distance_to(goal_point) <= distance_threeshold:
		var temp_point = origin_point
		origin_point = goal_point
		goal_point = temp_point
