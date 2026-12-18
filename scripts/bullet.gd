extends Area2D

const SPEED = 4 
const TOP = 36 

func _physics_process(_delta):
	position.y -= SPEED
	if position.y < TOP:
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	area.queue_free()
	queue_free() 
