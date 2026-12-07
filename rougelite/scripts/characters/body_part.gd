class_name BodyPart
extends RefCounted

var part_name : String
var max_hp : int
var hp : int
var is_vital : bool

func _init(p_name: String, p_hp: int, p_vital: bool = false):
	part_name = p_name
	max_hp = p_hp
	hp = p_hp
	is_vital = p_vital

func take_damage(amount: int)-> void:
	if amount > 0:
		hp = maxi(0,hp - amount)

func heal(amount: int)->void:
	if amount > 0 and not is_destroyed():
		hp = mini(max_hp,hp+amount)

func is_destroyed()->bool:
	return hp == 0
