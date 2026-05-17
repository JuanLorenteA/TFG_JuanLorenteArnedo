extends CharacterBody2D

@export var bullet_scene: PackedScene
@export var fireball_scene: PackedScene

var speed := 250.0
var health := 100.0
var max_health := 100.0
var attack_range := 350.0
var pickup_range := 50.0
var damage := 30.0
var fire_rate := 1.0
var min_fire_rate := 0.1
var fire_timer := 0.0

var timer := 0
var xp := 0
var level := 1
var xp_to_next := 5

var power_ups = ["fireball", "360_shot", "shotgun", "en proceso 3 ", "en proceso 4"]
var fireball_fire_rate := 3.0
var fireball_fire_timer := 0.0
var shoot_abilities = ["bullet"]

var shot_360_mode = false
var shotgun_mode = false

var enemies_inside = []
var damage_timer := 0.5
var damage_interval := 0.5

func _ready():
	apply_upgrade_levels()

func apply_upgrade_levels():
	speed = speed * (1 + (UpgradeManager.move_speed_level * 0.1))
	damage = damage * (1 + (UpgradeManager.damage_level * 0.2))
	fire_rate = max(min_fire_rate, fire_rate - (UpgradeManager.attack_speed_level * 0.05))
	max_health = max_health * (1 + (UpgradeManager.health_level * 0.2))
	health = max_health
	attack_range = attack_range + (UpgradeManager.range_level * 50)
	pickup_range = pickup_range + (UpgradeManager.pickup_range_level * 15)
	$PickupRange/CollisionShape2D.shape.radius = pickup_range

func _process(delta):
	if enemies_inside.size() == 0:
		damage_timer = 0.5
		return

	damage_timer += delta

	if damage_timer >= damage_interval:
		damage_timer = 0

		for enemy in enemies_inside:
			if is_instance_valid(enemy):
				take_damage(20)

func _physics_process(delta):
	var direction = Vector2.ZERO
	direction.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	direction.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")

	velocity = direction.normalized() * speed
	move_and_slide()

	for attack in shoot_abilities:
		match attack:
			"bullet":
				fire_timer += delta
				if fire_timer >= fire_rate:
					fire_timer = 0
					shoot()
			"fireball":
				fireball_fire_timer += delta
				if fireball_fire_timer >= fireball_fire_rate:
					fireball_fire_timer = 0
					shoot_fireball()
	

func find_closest_enemy():
	var enemies = get_tree().get_nodes_in_group("enemy")
	
	if enemies.is_empty():
		return
	
	var closest_enemy = null
	var closest_distance = attack_range
	
	for enemy in enemies:
		if enemy == null:
			continue
		
		var distance = global_position.distance_to(enemy.global_position)
		
		if distance <= closest_distance:
			closest_distance = distance
			closest_enemy = enemy
	
	if !is_instance_valid(closest_enemy):
		return null
	
	if global_position.distance_to(closest_enemy.global_position) > attack_range:
		return null
	return closest_enemy
 
func shoot():
	var closest_enemy = find_closest_enemy()
	
	if closest_enemy == null:
		return
	
	var base_direction = (closest_enemy.global_position - global_position).normalized()

	if shot_360_mode:
		var bullets_count = 8
		var angle_step = TAU / bullets_count
		var base_angle = base_direction.angle()

		for i in range(bullets_count):
			var angle = angle_step * i
			var dir = Vector2.RIGHT.rotated(base_angle + angle)

			spawn_bullet(dir, damage * 0.9)

		return
	
	if shotgun_mode:
		var pellets = 6
		var spread = deg_to_rad(12)

		for i in pellets:
			var angle_offset = randf_range(-spread, spread)
			var dir = base_direction.rotated(angle_offset)

			spawn_bullet(dir, damage * 0.75)

		return
	
	spawn_bullet(base_direction, damage)

func spawn_bullet(direction: Vector2, dmg: float):
	var bullet = bullet_scene.instantiate()

	bullet.global_position = global_position
	bullet.direction = direction.normalized()
	bullet.damage_base = dmg
	bullet.distance = attack_range

	get_tree().current_scene.add_child(bullet)

func shoot_fireball():
	var closest_enemy = find_closest_enemy()
	
	if closest_enemy == null:
		return
	
	var direction = (closest_enemy.global_position - global_position).normalized()
	var fireball = fireball_scene.instantiate()

	fireball.global_position = global_position
	fireball.direction = direction.normalized()
	fireball.damage = damage
	fireball.distance = attack_range
	
	get_tree().current_scene.add_child(fireball)

func take_damage(amount):
	health -= amount
	if health <= 0:
		
		get_tree().paused = true
		var ui = get_tree().get_first_node_in_group("ui2")
		ui.calc_upgrade_points()

func add_xp(amount):
	xp += amount
	
	while xp >= xp_to_next:
		xp -= xp_to_next
		level_up()

func add_health(amount):
	health = min(health + amount, max_health)

func level_up():
	level += 1
	xp = xp - xp_to_next
	xp_to_next += 3

	get_tree().paused = true
	var ui = get_tree().get_first_node_in_group("ui")

	if level == 5 or level == 10 or level == 15:
		ui.show_upgrades(get_random_upgrades(true))
		return

	ui.show_upgrades(get_random_upgrades(false))

func get_random_upgrades(is_powerup: bool):
	var options
	
	if is_powerup:
		options = power_ups
	else:
		options = ["speed", "damage", "fire_rate", "max_health", "attack_range", "pickup_range"]

	options.shuffle()

	return options.slice(0, 3)


func apply_upgrade(type):
	match type:
		"speed":
			speed += 50

		"damage":
			damage += 10

		"fire_rate":
			fire_rate = max(min_fire_rate, fire_rate - 0.1)

		"max_health":
			max_health += 20
			health += 20
		
		"attack_range":
			attack_range += 50
		
		"pickup_range":
			pickup_range += 15
		
		"fireball":
			shoot_abilities.append("fireball")
			power_ups.erase("fireball")
		
		"360_shot":
			shot_360_mode = true
			power_ups.erase("360_shot")
			power_ups.erase("shotgun")
			fire_rate += 0.2
		
		"shotgun":
			shotgun_mode = true
			power_ups.erase("shotgun")
			power_ups.erase("360_shot")
			fire_rate += 0.2
			attack_range -= 100

func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		enemies_inside.append(body)

func _on_hitbox_body_exited(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		enemies_inside.erase(body)


func _on_pickup_range_area_shape_entered(_area_rid: RID, area: Area2D, _area_shape_index: int, _local_shape_index: int) -> void:
	if (area.is_in_group("pickup")):
		if (area.type == "xp"):
			add_xp(area.xp_value)
		
		if (area.type == "health"):
			add_health(area.amount)
			
		area.queue_free()

func _on_timer_timeout() -> void:
	timer += 1
