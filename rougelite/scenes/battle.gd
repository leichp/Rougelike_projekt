extends Control

var enemy_hp : int = 50

func _ready() -> void:
	$AttackButton1.pressed.connect(attack1)
	update_hp()
	
func attack1() -> void:
	enemy_hp -= 10
	enemy_hp = max(0,enemy_hp)
	update_hp()
	
	if enemy_hp == 0:
		$AttackButton1.disabled =true

func update_hp() -> void:
	$EnemyHP.text = "Enemy HP: " + str(enemy_hp)
