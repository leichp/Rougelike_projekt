class_name Character
extends RefCounted

var character_name : String
var attack_damage : int
var body_parts : Array[BodyPart] = []
var is_blocking : bool = false

func _init(p_name: String, p_damage:int) -> void:
	character_name = p_name
	attack_damage = p_damage


func add_body_part(part:BodyPart)-> void:
	body_parts.append(part)

func get_body_part(part_name:String)->BodyPart:
	for part in body_parts:
		if part.part_name == part_name:
			return part
	return null

func take_damage(part_name:String,amount:int)->void:
	var part: BodyPart = get_body_part(part_name)
	
	if part == null:
		return
	
	if is_blocking:
		amount = ceili(amount*0.5)
	part.take_damage(amount)

func attack(target: Character, part_name: String) -> void:
	target.take_damage(part_name,attack_damage)

func block() -> void:
	is_blocking = true

func is_alive()->bool:
	for part in body_parts:
		if part.is_vital and part.is_destroyed():
			return false
	return true
	
func get_available_targets() -> Array[BodyPart]:
	var live_parts: Array[BodyPart] = []
	for part in body_parts:
		if not part.is_destroyed():
			live_parts.append(part)
	
	return live_parts
