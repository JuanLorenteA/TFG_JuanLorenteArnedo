extends Control

var player = null

var diccionario = {
	"speed": "+Velocidad",
	"damage": "+Daño",
	"fire_rate": "+Vel. Ataque",
	"max_health": "+Vida maxima",
	"attack_range": "+Rango Atq.",
	"pickup_range": "+Rango Rec.",
	"fireball": "BOLA DE FUEGO\n(daño en area \ncada 3 segundos)",
	"360_shot": "DISPARO 360\nDisparo en 8\ndirecciones\n-Vel. Ataque",
	"shotgun": "ESCOPETA\nDispara 6 proyectiles\nen cono\n-Vel. Ataque\n-Daño",
	"orbiting_star": "ESTRELLA ORBITANTE\nDaño por contacto",
	"star": "ESTRELLA ORBITANTE\n+1 Estrella",
	"slow_area": "CAMPO DE HIELO\nRalentiza enemigos\ncercanos",
	"stone_gaze": "OJO DE MEDUSA\nConvierte en piedra\na los enemigos"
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
