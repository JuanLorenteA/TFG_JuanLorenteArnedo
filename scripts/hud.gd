extends Control

var player = null

func _ready():
	player = get_tree().get_first_node_in_group("player")

func _process(_delta):
	if player == null:
		return

	$XPBar.max_value = player.xp_to_next
	$XPBar.value = player.xp
	$HealthLabel.text = "HP: " + str(int(player.health)) + "/" + str(int(player.max_health))
	$LevelLabel.text = "Nivel: " + str(player.level)
	$Time.text = "%02d:%02d" % [player.timer / 60, player.timer % 60]


func _on_salir_pressed() -> void:
		if player == null:
			return
		
		player.take_damage(player.max_health)
