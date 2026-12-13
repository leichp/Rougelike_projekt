extends GutTest

func test_character_name():
	var character = Character.new("Player", 10)
	assert_eq(character.character_name, "Player")

func test_attack_damage():
	var character = Character.new("Player", 10)
	assert_eq(character.attack_damage, 10)
