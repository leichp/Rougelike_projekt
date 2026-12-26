extends Node

var combat_manager: CombatManager = CombatManager.new()

func _ready() -> void:
	var player = Character.new("Player", 10)
	var enemy = Character.new("Enemy", 5)

	player.add_body_part(BodyPart.new("Head", 30, true))
	player.add_body_part(BodyPart.new("Arm", 20, false))

	enemy.add_body_part(BodyPart.new("Head", 20, true))
	enemy.add_body_part(BodyPart.new("Arm", 15, false))

	combat_manager.combat_finished.connect(_on_combat_finished)
	combat_manager.start_combat(player, enemy)

	while combat_manager.combat_active:
		combat_manager.perform_attack("Head")


func _on_combat_finished(player_won: bool) -> void:
	if player_won:
		print("Victory!")
	else:
		print("Defeat!")
