extends Node2D

const ALIEN_SCENE: PackedScene = preload("res://scenes/alien.tscn")
const COLUMNS = 11 
const ROWS = 5 
const SPACING = 120

enum EnemyType {
	BASIC,
	FAST,
	SPECIAL
}

func create_enemy(
	enemy_type: EnemyType,
	spawn_position: Vector2
) -> Area2D:
	var enemy: Area2D = ALIEN_SCENE.instantiate()
	
	match enemy_type:
		
		EnemyType.BASIC:
			enemy.score_value = 10
			enemy.modulate = Color("0da900ff")
			
		EnemyType.FAST:
			enemy.score_value = 20
			enemy.modulate = Color("#B22222")
			
		EnemyType.SPECIAL:
			enemy.score_value = 30
			enemy.modulate = Color("ffff00ff")

	enemy.position = spawn_position
		
	return enemy

func _ready():
	for row in range(ROWS):
		for column in range(COLUMNS):
			var alien = ALIEN_SCENE.instantiate()
			alien.position = Vector2(column * SPACING, -row * SPACING)
			add_child(alien)
