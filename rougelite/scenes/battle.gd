extends Control

var enemy_hp : int = 50

func _ready() -> void:
	$AttackButton.pressed.connect(attack)
	update_hp()
	
func attack() -> void:
	enemy_hp -= 10
	enemy_hp = max(0,enemy_hp)
	update_hp()
	
	if enemy_hp == 0:
		$AttackButton.disabled =true

func update_hp() -> void:
	$EnemyHP.text = "Enemy HP: " + str(enemy_hp)
