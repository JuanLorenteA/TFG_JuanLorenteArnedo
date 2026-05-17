extends Node2D

@export var enemy_scene: PackedScene
@export var spawn_time := 3.0
@export var min_spawn_time := 0.3
@export var difficulty_increase_time := 20.0

var timer := 0.0
var difficulty_timer := 0.0

var player = null
var enemy_health := 50
var enemy_speed := 150
var max_enemy_speed := 500

var max_group_size := 10
var group_size := 3.0

func _process(delta):
	if player == null:
		player = get_tree().get_first_node_in_group("player")
		return

	timer += delta
	difficulty_timer += delta

	if timer >= spawn_time:
		timer = 0
		spawn_enemy_event()
	
	if difficulty_timer >= difficulty_increase_time:
		difficulty_timer = 0

		spawn_time = max(min_spawn_time, spawn_time - 0.1)
		enemy_health += 5
		enemy_speed = min(max_enemy_speed, enemy_speed + 10)
		
		group_size = min(max_group_size, group_size + 5)

func spawn_enemy_event():
	if randf() <= 0.10:
		for i in floor(group_size):
			spawn_enemy(true)
	else:
		spawn_enemy(false)

func spawn_enemy(is_group: bool):
	var enemy = enemy_scene.instantiate()
	var distance := randf_range(700, 1000)
	var direction := Vector2.RIGHT.rotated(randf() * TAU)
	var offset := direction * distance

	if is_group:
		offset += Vector2(
			randf_range(-100, 100),
			randf_range(-100, 100)
		)

	enemy.global_position = player.global_position + offset

	if randf() <= 0.01:
		enemy.health = enemy_health * 10
		enemy.speed = enemy_speed * 0.5
		enemy.xp_value = int(enemy_health * 10 / 50.0)
		enemy.scale = Vector2(2, 2)
	else:
		enemy.health = enemy_health
		enemy.xp_value = int(enemy_health / 50.0)
		enemy.speed = enemy_speed

	get_tree().current_scene.add_child(enemy)
