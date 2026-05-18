extends Area2D

var enemies_inside := []
var radius := 250.0

func _ready():
	queue_redraw()
	$CollisionShape2D.shape.radius = radius

func _draw():
	draw_circle(Vector2.ZERO, radius, Color(0.3, 0.6, 1.0, 0.15))
	draw_arc(Vector2.ZERO, radius, 0, TAU, 64, Color(0.3, 0.6, 1.0, 0.4), 1.5)

func _on_body_entered(body):
	if body.is_in_group("enemy"):
		body.slowed = true

func _on_body_exited(body):
	if body.is_in_group("enemy"):
		body.slowed = false
