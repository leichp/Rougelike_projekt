class_name  DungeonMap
extends  RefCounted

var rooms: Dictionary[Vector2i, Room] = {}

func add_room(room: Room) -> void:
	rooms[room.position] = room

func get_room(position: Vector2i) -> Room:
	return rooms.get(position)

func has_room(position: Vector2i) -> bool:
	return rooms.has(position)

func connect_room(pos1: Vector2i,pos2: Vector2i) -> void:
	if not has_room(pos1) or not has_room(pos2):
		return
	
	var room1: Room = get_room(pos1)
	var room2: Room = get_room(pos2)
	
	room1.add_connection(pos2)
	room2.add_connection(pos1)

func get_neighbors(position: Vector2i) -> Array[Room]:
	var neighbors: Array[Room] = []
	var room: Room = get_room(position)
	
	if room == null:
		return neighbors
	
	for connection in room.connections:
		if has_room(connection):
			neighbors.append(get_room(connection))
	
	return neighbors
	
