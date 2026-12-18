extends Node

@export var use_pooling: bool = true
@export_range(0, 100) var max_inactive_per_type: int = 12
@export_range(0, 500) var initial_pool_size: int = 0

@export var alien_factory_path: NodePath

var alien_factory: Node
var alien_container: Node2D

var available_aliens: Dictionary = {
	0: [],
	1: [],
	2: []
}

var total_created: int = 0
var total_reused: int = 0
var total_discarded: int = 0

func _ready() -> void:
	alien_factory = get_node(alien_factory_path)

	if use_pooling:
		initialize_pool()

func initialize_pool() -> void:
	for alien_type in range(3):
		for i in range(initial_pool_size):
			var alien = create_new_enemy(alien_type)
			deactivate_enemy(alien)
			available_aliens[alien_type].append(alien)

func create_new_enemy(alien_type: int) -> Area2D:
	var alien = alien_factory.create_enemy(
		alien_type,
		Vector2.ZERO
	)

	alien_container.add_child(alien)

	alien.pool = self
	alien.alien_type = alien_type

	total_created += 1

	return alien

func get_enemy(enemy_type: int, spawn_position: Vector2) -> Area2D:
	var enemy: Area2D

	if available_aliens[enemy_type].is_empty():
		enemy = create_new_enemy(enemy_type)
	else:
		enemy = available_aliens[enemy_type].pop_back()
		total_reused += 1

	enemy.activate_enemy(spawn_position)

	return enemy

func deactivate_enemy(enemy: Area2D) -> void:
	enemy.deactivate_for_pool()

func release_enemy(enemy: Area2D) -> void:
	if not is_instance_valid(enemy):
		return

	if available_aliens[enemy.enemy_type].has(enemy):
		return

	deactivate_enemy(enemy)
	
	if available_aliens[enemy.enemy_type].size() >= max_inactive_per_type:
		total_discarded += 1
		enemy.queue_free()
		return

	available_aliens[enemy.enemy_type].append(enemy)
