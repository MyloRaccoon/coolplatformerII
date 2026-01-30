extends StaticBody2D
class_name Slime

@onready var sprite := $AnimatedSprite2D

func _ready() -> void:
	sprite.play()

func die():
	queue_free()
