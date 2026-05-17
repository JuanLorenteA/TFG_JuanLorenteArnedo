extends Control

var player = null

func _ready():
	player = get_tree().get_first_node_in_group("player")
	hide()

func calc_upgrade_points():
	show()
	var time = player.timer
	var minutes = int(time / 60)
	var points = 0
	
	if minutes >= 3:
		points = 1
		points += minutes - 3
	else:
		points = 0
	
	$VBoxContainer/Label2.text = "Puntos conseguidos: " + str(points)
	UpgradeManager.add_points(points)

func _on_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/screens/main_menu.tscn")


func _on_re_run_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
