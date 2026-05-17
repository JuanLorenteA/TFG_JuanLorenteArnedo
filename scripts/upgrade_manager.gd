extends Node

const SAVE_PATH = "user://savegame.json"	

var upgrade_points := 10

var damage_level := 0
var health_level := 0
var attack_speed_level := 0
var move_speed_level := 0
var range_level := 0
var pickup_range_level := 0

func _ready():
	load_game()

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_game()

func add_points(points):
	upgrade_points += points

func spend_point():
	if upgrade_points > 0:
		upgrade_points -= 1
		return true
	return false

func get_level(stat):
	return self[stat]

func set_level(stat, value):
	self[stat] = value

func save_game():
	var data = {
		"upgrade_points": upgrade_points,
		"damage_level": damage_level,
		"health_level": health_level,
		"attack_speed_level": attack_speed_level,
		"move_speed_level": move_speed_level,
		"range_level": range_level,
		"pickup_range_level": pickup_range_level,
	}

	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(data))

func load_game():
	if not FileAccess.file_exists(SAVE_PATH):
		return

	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())

	if data == null:
		return

	upgrade_points = data["upgrade_points"]
	damage_level = data["damage_level"]
	health_level = data["health_level"]
	attack_speed_level = data["attack_speed_level"]
	move_speed_level = data["move_speed_level"]
	range_level = data["range_level"]
	pickup_range_level = data["pickup_range_level"]
