extends Node2D

var damage := 50.0
var stun_duration := 2.0
var cone_angle := PI / 3.0
var cone_range := 300.0
var cooldown := 7.0
var timer := 0.0
var player = null
var is_showing := false
var show_timer := 0.0
var show_duration := 0.3
var firing_direction := Vector2.RIGHT

func init():
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	timer += delta
	
	if timer >= cooldown:
		timer = 0.0
		fire()
	
	if is_showing:
		show_timer += delta
		if show_timer >= show_duration:
			is_showing = false
			show_timer = 0.0
		queue_redraw()

func fire():
	if player == null:
		return
	
	var closest = player.find_closest_enemy()
	if closest == null:
		return
	
	is_showing = true
	show_timer = 0.0
	firing_direction = (closest.global_position - player.global_position).normalized()
	queue_redraw()
	
	var enemies = get_tree().get_nodes_in_group("enemy")
	for enemy in enemies:
		if not is_instance_valid(enemy):
			continue
		
		var to_enemy = enemy.global_position - player.global_position
		var dist = to_enemy.length()
		
		if dist > cone_range:
			continue
		
		var angle_to_enemy = firing_direction.angle_to(to_enemy.normalized())
		if abs(angle_to_enemy) <= cone_angle / 2.0:
			enemy.stun(stun_duration)
			enemy.take_damage(damage)

func _draw():
	if not is_showing or player == null:
		return
	
	var local_facing = firing_direction.rotated(-global_rotation)
	var base_angle = local_facing.angle()
	
	var points := [Vector2.ZERO]
	var steps := 16
	for i in range(steps + 1):
		var a = base_angle - cone_angle / 2.0 + (cone_angle / steps) * i
		points.append(Vector2(cos(a), sin(a)) * cone_range)
	
	draw_colored_polygon(points, Color(0.8, 0.9, 1.0, 0.35))
	
	var left = Vector2(cos(base_angle - cone_angle / 2.0), sin(base_angle - cone_angle / 2.0)) * cone_range
	var right = Vector2(cos(base_angle + cone_angle / 2.0), sin(base_angle + cone_angle / 2.0)) * cone_range
	draw_line(Vector2.ZERO, left, Color(0.8, 0.9, 1.0, 0.8), 1.5)
	draw_line(Vector2.ZERO, right, Color(0.8, 0.9, 1.0, 0.8), 1.5)
	draw_arc(Vector2.ZERO, cone_range, base_angle - cone_angle / 2.0, base_angle + cone_angle / 2.0, steps, Color(0.8, 0.9, 1.0, 0.8), 1.5)
