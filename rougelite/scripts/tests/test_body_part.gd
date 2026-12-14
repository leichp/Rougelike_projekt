extends GutTest

func test_initial_hp():
	var part = BodyPart.new("Head", 30, true)
	assert_eq(part.hp, 30)
	assert_eq(part.max_hp, 30)
	assert_true(part.is_vital)


func test_take_damage():
	var part = BodyPart.new("Head", 30)
	part.take_damage(10)
	assert_eq(part.hp, 20)


func test_excessive_damage():
	var part = BodyPart.new("Head", 30)
	part.take_damage(100)
	assert_eq(part.hp, 0)
	assert_true(part.is_destroyed())


func test_negative_damage():
	var part = BodyPart.new("Head", 30)
	part.take_damage(-10)
	assert_eq(part.hp, 30)


func test_healing():
	var part = BodyPart.new("Arm", 30)
	part.take_damage(20)
	part.heal(10)
	assert_eq(part.hp, 20)


func test_healing_above_max_hp():
	var part = BodyPart.new("Arm", 30)
	part.take_damage(10)
	part.heal(100)
	assert_eq(part.hp, 30)


func test_destroyed_body_part_cannot_heal():
	var part = BodyPart.new("Arm", 30)
	part.take_damage(30)
	part.heal(20)
	assert_eq(part.hp, 0)


func test_negative_healing():
	var part = BodyPart.new("Arm", 30)
	part.take_damage(10)
	part.heal(-5)
	assert_eq(part.hp, 20)
