extends Node

func _ready() -> void:
	var player = Character.new("Player", 15)
	var enemy = Character.new("Ghoul", 10)

	player.add_body_part(BodyPart.new("Head", 30, true))
	player.add_body_part(BodyPart.new("Torso", 50, true))
	player.add_body_part(BodyPart.new("Left arm", 25))

	enemy.add_body_part(BodyPart.new("Head", 20, true))
	enemy.add_body_part(BodyPart.new("Torso", 40, true))
	enemy.add_body_part(BodyPart.new("Left arm", 25))

	player.attack(enemy, "Head")

	print(enemy.get_body_part("Head").hp)
	print(enemy.is_alive())

	player.attack(enemy, "Head")

	print(enemy.get_body_part("Head").hp)
	print(enemy.is_alive())
