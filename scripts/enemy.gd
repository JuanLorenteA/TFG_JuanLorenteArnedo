extends CharacterBody2D

@export var speed := 120.0
@export var xp_scene: PackedScene
@export var health_scene: PackedScene

var player = null
var health := 50
var max_health := 50
var xp_value := 1
var dead := false
var slowed := false
var slow_factor := 0.65
var stunned := false
var stun_timer := 0.0

func _ready():
	player = get_tree().get_first_node_in_group("player")
	max_health = health

func _physics_process(delta):
	if player == null or stunned or dead:
		return
	
	var to_player = player.global_position - global_position
	var direction = to_player.normalized()
	if slowed:
		velocity = direction * speed * slow_factor
	else:
		velocity = direction * speed
		
	move_and_slide()
	
	for i in get_slide_collision_count():
		var col = get_slide_collision(i)
		if col.get_collider() == player:
			var push_dir = (global_position - player.global_position).normalized()
			global_position += push_dir * speed * delta

func _process(delta):
	if stunned:
		stun_timer -= delta
		if stun_timer <= 0:
			stunned = false
			modulate = Color(1, 1, 1, 1)

func take_damage(amount):
	if dead:
		return
	
	health -= amount

	if health <= 0:
		dead = true
		call_deferred("die")
		return
	
	flash()

func flash():
	if stunned:
		return
	
	modulate = Color(0, 0, 0)
	await get_tree().create_timer(0.1).timeout
	modulate = Color(1, 1, 1)

func die():
	spawn_xp()
	if (randi_range(1, 30) == 1):
		spawn_health()
	
	queue_free()

func stun(duration: float):
	stunned = true
	stun_timer = duration
	modulate = Color(0.6, 0.55, 0.55, 1.0)

func spawn_xp():
	if xp_scene == null:
		return

	var xp = xp_scene.instantiate()
	xp.global_position = global_position
	xp.xp_value = xp_value
	get_tree().current_scene.add_child(xp)

func spawn_health():
	if health_scene == null:
		return

	var health_pickup = health_scene.instantiate()
	health_pickup.global_position = global_position + Vector2(0, 20)
	health_pickup.amount = player.max_health * 0.2
	
	get_tree().current_scene.add_child(health_pickup)
