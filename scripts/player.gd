extends CharacterBody2D

const SPEED = 4
const LEFT_EDGE = 100
const RIGHT_EDGE = 2050 
const SHOT_Y = 950
const SHOT_SCENE = preload("res://scenes/bullet.tscn")

var shot = null 

func _physics_process(_delta):
	if Input.is_action_pressed("move_left"):
		position.x -= SPEED
	if Input.is_action_pressed("move_right"):
		position.x += SPEED
	position.x = clamp(position.x, LEFT_EDGE, RIGHT_EDGE)

	if Input.is_action_just_pressed("fire") and not is_instance_valid(shot):
		shot = SHOT_SCENE.instantiate()
		shot.position = Vector2(position.x, SHOT_Y)
		get_parent().add_child(shot)
