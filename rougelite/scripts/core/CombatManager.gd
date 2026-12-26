class_name CombatManager
extends RefCounted

var player: Character
var enemy: Character

var current_turn: Character
var turn_number: int = 0
var combat_active: bool = false

func start_combat(p: Character, e: Character) -> void:
	player = p
	enemy = e
	combat_active = true
	turn_number = 1

	determine_first_turn()
	start_turn()

#obecnie coin flip ustala kolejnosc
func determine_first_turn() -> void:
	if randi() % 2 == 0:
		current_turn = player
	else:
		current_turn = enemy


func start_turn() -> void:
	current_turn.is_blocking = false
	
	if current_turn == player:
		print("Player turn")
	else:
		print("Enemy turn")
		process_enemy_turn()


func perform_attack(part_name : String) -> void:
	if not combat_active:
		return
	
	if current_turn == player:
		player.attack(enemy,part_name)
	else:
		enemy.attack(player,part_name)
	end_turn()

func perform_block() -> void:
	current_turn.block()
	end_turn()

func perform_item() -> void:
	#current_turn.use_item()
	#end_turn()
	pass

func perform_flee() -> void:
	#current_turn.flee()
	#end_turn()
	pass

#na razie przeciwnik moze tylko atakowac
func process_enemy_turn() -> void:
	var targets : Array[BodyPart] = player.get_available_targets()
	
	if targets.is_empty():
		end_turn()
		return
	var target : BodyPart = targets.pick_random()
	perform_attack(target.part_name)

func end_turn() -> void:
	if check_end_combat():
		end_combat()
		return
	
	if current_turn == player:
		current_turn = enemy
	else:
		current_turn = player
	turn_number += 1
	start_turn()

func check_end_combat() -> bool:
	return not player.is_alive() or not enemy.is_alive()


signal combat_finished(playerWon : bool)

func end_combat() -> void:
	combat_active = false
	combat_finished.emit(player.is_alive())
