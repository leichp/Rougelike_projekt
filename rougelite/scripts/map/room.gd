class_name Room
extends  RefCounted

enum RoomType {
	START,
	EMPTY,
	COMBAT,
	TREASURE,
	BOSS
}

var position: Vector2i
var room_type: RoomType
var connections: Array[Vector2i] = []

var visited: bool = false
var cleared: bool = false

func _init(p_position: Vector2i,p_type: RoomType) -> void:
	position = p_position
	room_type = p_type

func add_connection(target: Vector2i) -> void:
	if not connections.has(target):
		connections.append(target)

func is_connected_to(target: Vector2i) -> bool:
	return connections.has(target)
