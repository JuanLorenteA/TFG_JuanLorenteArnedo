extends Control

const MAX_LEVEL := 5

@onready var points_label = $PuntosMejora

@onready var buttons = {
	"damage_level": $"HBoxContainer/VBoxContainer/Daño",
	"health_level": $HBoxContainer/VBoxContainer2/Vida,
	"attack_speed_level": $HBoxContainer/VBoxContainer2/Cadencia,
	"move_speed_level": $HBoxContainer/VBoxContainer/Velocidad,
	"range_level": $HBoxContainer/VBoxContainer/RangoAtaque,
	"pickup_range_level": $HBoxContainer/VBoxContainer2/RangoRecoleccion
}

func _process(_delta):
	update_ui()


func update_ui():
	points_label.text = "Puntos: " + str(UpgradeManager.upgrade_points)

	update_button("damage_level", "Daño")
	update_button("health_level", "Vida")
	update_button("attack_speed_level", "Vel. Ataque")
	update_button("move_speed_level", "Velocidad")
	update_button("range_level", "Rango")
	update_button("pickup_range_level", "Recolección")

func update_button(stat, label):
	var button = buttons[stat]
	var level = UpgradeManager.get_level(stat)

	button.text = label + " [" + str(level) + "/" + str(MAX_LEVEL) + "]"

	button.disabled = (level >= MAX_LEVEL or UpgradeManager.upgrade_points <= 0)

	if level >= MAX_LEVEL:
		button.text += " (MAX)"

func _on_daño_pressed() -> void:
	try_upgrade("damage_level")


func _on_velocidad_pressed() -> void:
	try_upgrade("move_speed_level")


func _on_rango_ataque_pressed() -> void:
	try_upgrade("range_level")


func _on_vida_pressed() -> void:
	try_upgrade("health_level")


func _on_cadencia_pressed() -> void:
	try_upgrade("attack_speed_level")


func _on_rango_recoleccion_pressed() -> void:
	try_upgrade("pickup_range_level")

func _on_volver_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/screens/main_menu.tscn")

func try_upgrade(stat):
	if UpgradeManager.upgrade_points <= 0:
		return

	var level = UpgradeManager.get_level(stat)

	if level >= MAX_LEVEL:
		return

	if UpgradeManager.spend_point():
		UpgradeManager.set_level(stat, level + 1)
