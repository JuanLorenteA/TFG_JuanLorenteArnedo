extends Node2D

@export var grid_size := 64
@onready var cam := get_viewport().get_camera_2d()

func _process(_delta):
	queue_redraw()

func _draw():
	if cam == null:
		return
	
	var screen_size = get_viewport_rect().size
	var cam_pos = cam.global_position
	
	var offset = Vector2(
		fposmod(cam_pos.x, grid_size),
		fposmod(cam_pos.y, grid_size)
	)
	
	for x in range(-15, int(screen_size.x / grid_size) + 3):
		draw_line(
			Vector2(x * grid_size, -1000) - offset,
			Vector2(x * grid_size, 1000) - offset,
			Color(1, 1, 1, 0.05)
		)
	
	for y in range(-10, int(screen_size.y / grid_size) + 3):
		draw_line(
			Vector2(-1000, y * grid_size) - offset,
			Vector2(1000, y * grid_size) - offset,
			Color(1, 1, 1, 0.05)
		)
