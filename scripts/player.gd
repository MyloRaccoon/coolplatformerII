extends CharacterBody2D
class_name Player

signal dead
signal won

const SPEED := 150
const GRAVITY := 30
const JUMP_FORCE := 400

@onready var sprite := $AnimatedSprite2D

enum States {IDLE, RUN, JUMP, DEAD, WIN}
var state := States.IDLE


func _physics_process(_delta: float) -> void:
	
	if state == States.DEAD:
		return
	
	if state != States.WIN: 
		state = States.IDLE
		
		var direction = Input.get_axis("ui_left", "ui_right")
		velocity.x = direction * SPEED
		if velocity.x != 0:
			state = States.RUN
	else:
		velocity.x = 0
	
	if not is_on_floor():
		velocity.y += GRAVITY
		if state != States.WIN: state = States.JUMP
		
	if Input.is_action_just_pressed("ui_up") and is_on_floor() and state != States.WIN:
		jump()
	
	process_animation()
	move_and_slide()


func jump():
	velocity.y = -JUMP_FORCE


func process_animation():
	match state:
		States.IDLE:
			sprite.play('idle')
		States.RUN:
			sprite.play("run")
		States.JUMP:
			sprite.play("jump")
	if velocity.x != 0:
		sprite.flip_h = velocity.x < 0


func die():
	state = States.DEAD
	sprite.play('dead')
	await get_tree().create_timer(1).timeout
	dead.emit()


func undead():
	state = States.IDLE


func win():
	state = States.WIN
	sprite.play('idle')
	await get_tree().create_timer(1).timeout
	won.emit()


func _on_hurt_box_body_entered(body: Node2D) -> void:
	if body.is_in_group("Enemie"):
		die()


func _on_hit_box_body_entered(body: Node2D) -> void:
	if body.is_in_group("Enemie"):
		jump()
		body.die()
