extends Node2D

var radius := 40
var color := Color.ORANGE

func _draw():
	draw_circle(Vector2.ZERO, radius, color)

func _ready():
	queue_redraw()

	await get_tree().create_timer(0.2).timeout
	queue_free()

func _process(delta):
	radius += 200 * delta
	queue_redraw()
