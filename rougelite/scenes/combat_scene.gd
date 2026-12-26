extends Control

var combat_manager: CombatManager = CombatManager.new()
var body_part_index: int = 0

func _ready() -> void:
	
	var player = Character.new("Player", 10)
	var enemy = Character.new("Enemy", 5)

	player.add_body_part(BodyPart.new("Head", 30, true))
	player.add_body_part(BodyPart.new("Arm", 20, false))

	enemy.add_body_part(BodyPart.new("Head", 20, true))
	enemy.add_body_part(BodyPart.new("Arm", 15, false))
	
	$GameState.hide()
	
	combat_manager.combat_finished.connect(_on_combat_finished)
	
	$NextBodyPart.pressed.connect(cycle_body_part)
	$AttackButton.pressed.connect(attack_selected_part)
	
	
	combat_manager.start_combat(player, enemy)
	update_ui()

func update_ui() -> void:
	update_body_part()
	player_stats()
	$TurnNumber.text = str(combat_manager.turn_number)

func _on_combat_finished(player_won: bool) -> void:
	if player_won:
		$GameState.text = "Victory"
	else:
		$GameState.text = "Defeat"
	
	$GameState.show()
	$AttackButton.disabled = true
	$NextBodyPart.disabled = true

func cycle_body_part() -> void:
	var targets = combat_manager.enemy.get_available_targets()
	
	if targets.is_empty():
		return
	
	body_part_index = (body_part_index+1) % targets.size()
	update_body_part()

func update_body_part() -> void:
	var targets = combat_manager.enemy.get_available_targets()
	
	if targets.is_empty():
		return
	
	body_part_index = body_part_index % targets.size()
	var part : BodyPart = targets[body_part_index]
	
	$CurrentBodyPartLabel.text = part.part_name
	$CurrentBodyPartHpLabel.text = str(part.hp)
	
func attack_selected_part() -> void:
	var targets = combat_manager.enemy.get_available_targets()
	
	if targets.is_empty() or not combat_manager.combat_active:
		return
	
	var part : BodyPart = targets[body_part_index]
	combat_manager.perform_attack(part.part_name)
	update_ui()

func player_stats() -> void:
	var stats: String = ""
	
	for part in combat_manager.player.body_parts:
		stats += part.part_name + ": " + str(part.hp) + "\n"
	
	$PlayerBodyPartAndHp.text = stats
	
