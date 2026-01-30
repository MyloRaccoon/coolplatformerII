extends Area2D
class_name Coin

@onready var sprite := $AnimatedSprite2D

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.win()

func _ready() -> void:
	sprite.play()
