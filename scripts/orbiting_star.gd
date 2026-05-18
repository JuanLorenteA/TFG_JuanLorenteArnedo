extends Area2D

var damage := 35.0
var angle := 0.0
var orbit_radius := 200.0
var orbit_speed := 2.5
var spin_speed := 15.0
var player = null

func init():
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	if player == null:
		return
	
	angle += orbit_speed * delta
	global_position = player.global_position + Vector2(
		cos(angle) * orbit_radius,
		sin(angle) * orbit_radius
	)
	rotation += spin_speed * delta

func _on_body_entered(body):
	if body.is_in_group("enemy"):
		body.take_damage(damage)
