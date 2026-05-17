extends Control

var player = null

var diccionario = {
	"speed": "Velocidad",
	"damage": "Daño",
	"fire_rate": "Vel. Ataque",
	"max_health": "Vida maxima",
	"attack_range": "Rango Atq.",
	"pickup_range": "Rango Rec.",
	"fireball": "Bola de fuego\n(daño en area cada 3 segundos)"
}

func _ready():
	player = get_tree().get_first_node_in_group("player")
	hide()

func show_upgrades(upgrades_list):
	show()
	
	$VBoxContainer/HBoxContainer/Button1.text = diccionario[upgrades_list[0]]
	$VBoxContainer/HBoxContainer/Button2.text = diccionario[upgrades_list[1]]
	$VBoxContainer/HBoxContainer/Button3.text = diccionario[upgrades_list[2]]

	$VBoxContainer/HBoxContainer/Button1.set_meta("upgrade", upgrades_list[0])
	$VBoxContainer/HBoxContainer/Button2.set_meta("upgrade", upgrades_list[1])
	$VBoxContainer/HBoxContainer/Button3.set_meta("upgrade", upgrades_list[2])

func _on_button_1_pressed():
	apply_upgrade($VBoxContainer/HBoxContainer/Button1.get_meta("upgrade"))

func _on_button_2_pressed():
	apply_upgrade($VBoxContainer/HBoxContainer/Button2.get_meta("upgrade"))

func _on_button_3_pressed():
	apply_upgrade($VBoxContainer/HBoxContainer/Button3.get_meta("upgrade"))

func apply_upgrade(type):
	player.apply_upgrade(type)
	hide()
	get_tree().paused = false
