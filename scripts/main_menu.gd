extends Control

@export var game_scene: PackedScene

func _on_jugar_pressed():
	get_tree().change_scene_to_packed(game_scene)

func _on_mejoras_pressed():
	get_tree().change_scene_to_file("res://scenes/screens/upgrade_menu.tscn")

func _on_salir_pressed():
	UpgradeManager.save_game()
	get_tree().quit()
