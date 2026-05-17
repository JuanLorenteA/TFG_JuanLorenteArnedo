extends CharacterBody2D

@export var speed := 120.0
@export var xp_scene: PackedScene
@export var health_scene: PackedScene

var player = null
var health := 50
var xp_value := 1
var dead := false

func _ready():
	player = get_tree().get_first_node_in_group("player")

func _physics_process(_delta):
	if player == null:
		return

	var direction = (player.global_position - global_position).normalized()

	velocity = direction * speed
	move_and_slide()

func take_damage(amount):
	if dead:
		return
	
	health -= amount

	if health <= 0:
		dead = true
		call_deferred("die")

func die():
	spawn_xp()
	if (randi_range(1, 50) == 1):
		spawn_health()
	
	queue_free()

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
	health_pickup.global_position = global_position
	health_pickup.amount = player.max_health * 0.2
	
	get_tree().current_scene.add_child(health_pickup)
