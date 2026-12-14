extends GutTest

func test_character_name():
	var character = Character.new("Player", 10)
	assert_eq(character.character_name, "Player")

func test_attack_damage():
	var character = Character.new("Player", 10)
	assert_eq(character.attack_damage, 10)

func test_add_body_part():
	var character = Character.new("Player", 10)
	var part = BodyPart.new("Head", 30, true)
	character.add_body_part(part)
	assert_eq(character.get_body_part("Head"), part)


func test_attack():
	var player = Character.new("Player", 10)
	var enemy = Character.new("Enemy", 5)
	enemy.add_body_part(BodyPart.new("Head", 30))

	player.attack(enemy, "Head")

	assert_eq(enemy.get_body_part("Head").hp, 20)


func test_destroyed_vital_part():
	var character = Character.new("Player", 10)
	character.add_body_part(BodyPart.new("Head", 30, true))
	character.take_damage("Head", 30)

	assert_false(character.is_alive())


func test_destroyed_non_vital_part():
	var character = Character.new("Player", 10)
	character.add_body_part(BodyPart.new("Arm", 30))
	character.take_damage("Arm", 30)

	assert_true(character.is_alive())


func test_nonexistent_body_part():
	var character = Character.new("Player", 10)
	assert_null(character.get_body_part("Wing"))


func test_available_targets():
	var character = Character.new("Player", 10)
	character.add_body_part(BodyPart.new("Head", 30, true))
	character.add_body_part(BodyPart.new("Arm", 20))

	character.take_damage("Arm", 20)

	assert_eq(character.get_available_targets().size(), 1)
	assert_eq(
		character.get_available_targets()[0].part_name,
		"Head"
	)
