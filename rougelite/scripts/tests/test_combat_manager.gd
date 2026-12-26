extends GutTest

var combat_manager: CombatManager
var player: Character
var enemy: Character


func before_each() -> void:
	player = Character.new("Player", 10)
	enemy = Character.new("Enemy", 5)

	# Jeden cel gracza umożliwia deterministyczne testowanie losowego ataku wroga.
	player.add_body_part(BodyPart.new("Head", 30, true))
	enemy.add_body_part(BodyPart.new("Head", 20, true))
	enemy.add_body_part(BodyPart.new("Arm", 15, false))

	combat_manager = CombatManager.new()

	# Nie wywołujemy start_combat(), aby losowanie nie wpływało na testy.
	combat_manager.player = player
	combat_manager.enemy = enemy
	combat_manager.current_turn = player
	combat_manager.turn_number = 1
	combat_manager.combat_active = true


func test_start_combat() -> void:
	combat_manager.start_combat(player, enemy)

	assert_eq(combat_manager.player, player)
	assert_eq(combat_manager.enemy, enemy)
	assert_true(combat_manager.combat_active)
	# Jeśli wróg zaczyna, wykonuje swój atak automatycznie.
	assert_eq(combat_manager.current_turn, player)
	assert_true(combat_manager.turn_number == 1 or combat_manager.turn_number == 2)


func test_determine_first_turn() -> void:
	combat_manager.determine_first_turn()

	assert_true(
		combat_manager.current_turn == player or combat_manager.current_turn == enemy
	)
	assert_eq(combat_manager.turn_number, 1)


func test_attack_selected_body_part() -> void:
	combat_manager.perform_attack("Arm")

	assert_eq(enemy.get_body_part("Arm").hp, 5)
	assert_eq(enemy.get_body_part("Head").hp, 20)


func test_enemy_turn() -> void:
	combat_manager.current_turn = enemy
	combat_manager.process_enemy_turn()

	assert_eq(player.get_body_part("Head").hp, 25)
	assert_eq(combat_manager.current_turn, player)
	assert_eq(combat_manager.turn_number, 2)


func test_turn_number_after_player_attack() -> void:
	combat_manager.perform_attack("Head")

	# Tura gracza, automatyczna tura wroga, ponownie tura gracza.
	assert_eq(combat_manager.current_turn, player)
	assert_eq(combat_manager.turn_number, 3)
	assert_eq(player.get_body_part("Head").hp, 25)


func test_combat_continues_when_both_characters_are_alive() -> void:
	assert_false(combat_manager.check_end_combat())


func test_combat_ends_when_player_dies() -> void:
	player.take_damage("Head", 30)

	assert_true(combat_manager.check_end_combat())


func test_combat_ends_when_enemy_dies() -> void:
	enemy.take_damage("Head", 20)

	assert_true(combat_manager.check_end_combat())


func test_victory() -> void:
	# Przygotowujemy wroga do otrzymania śmiertelnego ciosu.
	enemy.take_damage("Head", 10)

	var results: Array[bool] = []
	combat_manager.combat_finished.connect(
		func(player_won: bool) -> void: results.append(player_won)
	)

	combat_manager.perform_attack("Head")

	assert_false(enemy.is_alive())
	assert_false(combat_manager.combat_active)
	assert_eq(results.size(), 1)
	assert_eq(results, [true])
	# Martwy przeciwnik nie może wykonać kontrataku.
	assert_eq(player.get_body_part("Head").hp, 30)


func test_defeat() -> void:
	player.take_damage("Head", 25)
	combat_manager.current_turn = enemy

	var results: Array[bool] = []
	combat_manager.combat_finished.connect(
		func(player_won: bool) -> void: results.append(player_won)
	)

	combat_manager.process_enemy_turn()

	assert_false(player.is_alive())
	assert_false(combat_manager.combat_active)
	assert_eq(results.size(), 1)
	assert_eq(results, [false])


# Odkomentuj po implementacji blokowania redukującego obrażenia o 50%.
# func test_block_reduces_damage() -> void:
# 	combat_manager.perform_block()
#
# 	# 5 obrażeń * 0.5 = 2.5, zaokrąglone w górę do 3.
# 	assert_eq(player.get_body_part("Head").hp, 27)
# 	assert_eq(combat_manager.current_turn, player)
# 	assert_false(player.is_blocking)
