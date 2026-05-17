extends Area2D

@export var speed := 500.0
var direction := Vector2.ZERO
var damage_base := 10
var distance := 350.0

func _process(delta):
	position += direction * speed * delta
	distance -= speed * delta
	if distance <= 0:
		queue_free()
	

func _on_body_entered(body):
	if body.is_in_group("enemy"):
		body.take_damage(damage_base)
		queue_free()
