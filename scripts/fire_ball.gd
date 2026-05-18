extends Area2D

@export var explosion_fx_scene: PackedScene

@export var speed := 500
@export var damage := 30
@export var explosion_radius := 80

var direction := Vector2.ZERO
var distance := 350.0

func _ready():
	area_entered.connect(_on_hit)
	body_entered.connect(_on_hit)

func _process(delta):
	position += direction * speed * delta
	distance -= speed * delta
	if distance <= 0:
		queue_free()

func _on_hit(target):
	if target.is_in_group("enemy"):
		spawn_explosion_fx()
		explode()
		queue_free()

func explode():
	var space_state = get_world_2d().direct_space_state
	var query = PhysicsShapeQueryParameters2D.new()
	var shape = CircleShape2D.new()
	
	shape.radius = explosion_radius
	query.shape = shape
	query.transform = Transform2D(0, global_position)
	query.collide_with_bodies = true

	var result = space_state.intersect_shape(query)

	for hit in result:
		var obj = hit.collider
		
		if obj.has_method("take_damage"):
			obj.take_damage(damage * 2)

func spawn_explosion_fx():
	var fx = explosion_fx_scene.instantiate()
	get_tree().current_scene.add_child(fx)
	fx.global_position = global_position
