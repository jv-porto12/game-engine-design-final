extends CharacterBody2D

const SPEED = 4
const LEFT_EDGE = 100
const RIGHT_EDGE = 2050

func _physics_process(_delta):
	if Input.is_action_pressed("move_left"):
		position.x -= SPEED
	if Input.is_action_pressed("move_right"):
		position.x += SPEED
	position.x = clamp(position.x, LEFT_EDGE, RIGHT_EDGE)
