extends Node2D

@export var _level_dimensions := Vector2i(8, 8)
@export var _start_room := Vector2i(-1, -1)
@export var _level_length : int = 10
@export var _item_rooms : int = 1
@export var _item_path_lenght := Vector2i(1, 4)

#const BOTTOM_LEFT_CORNER:= Vector2(10240, )

@export var _room_list : PackedScene = preload("res://tscn/misc/roomPicker.tscn")
@export var _player : PackedScene = preload("res://tscn/entities/player/playerCharacter.tscn")
@export var _door : PackedScene = preload("res://tscn/misc/door.tscn")

enum Doors{RIGHT = 1, UP = 2, LEFT = 4, DOWN = 8}
const DIRECTIONS: Array[Vector2i] = [
	Vector2i.RIGHT,
	Vector2i(0, 1),
	Vector2i.LEFT,
	Vector2i(0, -1)
]

var level_layout : Array
var possible_branches : Array[Vector2i]

var _rng = RandomNumberGenerator.new()

func _ready() -> void:

	_initialize_level()
	_gen_start()
	_gen_path(_start_room, _level_length, "R")
	_gen_item_rooms()
	_print_layout()


func _spawn_room(level_position: Vector2i, category: int, deleting: bool) -> Node2D:
	if deleting:
		get_child(get_child_count()-1).queue_free()
		return
	else:
		var room = _room_list.instantiate()
		add_child(room)
		room.position = level_position
		room._generate_room(room.room_list, category)
		return room

func _better_spawn_room() -> void:
	pass

func _spawn_player(pos: Vector2):
	var player = _player.instantiate()
	%randomWalker.add_child(player)
	player.position = pos
	

func _gen_item_rooms() -> void:
	var created_branches : int = 0
	var candidate : Vector2i
	while created_branches < _item_rooms and possible_branches.size():
		candidate = possible_branches[_rng.randi_range(0, possible_branches.size() - 1)]
		if _gen_path(candidate, _rng.randi_range(_item_path_lenght.x, _item_path_lenght.y), str(created_branches + 1)):
			created_branches += 1
		else:
			possible_branches.erase(candidate)
func _gen_path(current: Vector2i, length: int, type: String) -> bool:
	if length == 0:
		return true
	var current_room := current
	var move_direction : Vector2i
	#if length == 1:
		#_spawn_room(Vector2i(current.y*get_viewport_rect().size.x, current.x*get_viewport_rect().size.y), 5)
	var doors : Array
	for i in 4:
		doors.push_back(_door.instantiate())
		add_child(doors[i])
		doors[i].rotation_degrees += 90*i
		doors[i].global_position = Vector2i(current.y*get_viewport_rect().size.x, current.x*get_viewport_rect().size.y)
	doors[0].global_position += Vector2(get_viewport_rect().size.x/2, 0)
	doors[1].global_position += Vector2(get_viewport_rect().size.x, get_viewport_rect().size.y/2)
	doors[2].global_position += Vector2(get_viewport_rect().size.x/2, get_viewport_rect().size.y)
	doors[3].global_position += Vector2(0, get_viewport_rect().size.y/2)
	
	var random_move = _rng.randi_range(0, 3)
	move_direction = DIRECTIONS[random_move]

	for i in 4:
		if (current_room.x + move_direction.x >= 0 and current_room.x + move_direction.x < _level_dimensions.x
		and current_room.y + move_direction.y >= 0 and current_room.y + move_direction.y < _level_dimensions.y
		and not level_layout[current_room.x + move_direction.x][current_room.y + move_direction.y]):
			level_layout[current_room.x][current_room.y] |= Doors.values()[random_move]
			_spawn_room(Vector2i(current.y*get_viewport_rect().size.x, current.x*get_viewport_rect().size.y), 1, false)
			current_room += move_direction
			level_layout[current_room.x][current_room.y] |= Doors.values()[(random_move+2)%4]
			if length > 1:
				possible_branches.append(current_room)
			if _gen_path(current_room, length - 1,  "R"):
				return true
			else:
				possible_branches.erase(current_room)
				level_layout[current_room.x][current_room.y] = 0
				_spawn_room(Vector2i(current.y*get_viewport_rect().size.x, current.x*get_viewport_rect().size.y), 1, true)
				current_room -= move_direction
				level_layout[current_room.x][current_room.y] &= ~Doors.values()[random_move]
				
		move_direction = Vector2i(move_direction.y, -move_direction.x)
		
		random_move += 1
		random_move %= 4
		move_direction = DIRECTIONS[random_move]
	return false

func _print_layout() -> void:
	var layout : String = ""
	for y in range(_level_dimensions.y -1, -1, -1):
		for x in _level_dimensions.x:
			layout += "[" + str(level_layout[x][y]) + "]"
		layout += '\n'
	print(layout)

func _gen_start() -> void:
	if _start_room.x < 0 or _start_room.x >= _level_dimensions.x:
		_start_room.x = _rng.randi_range(0, _level_dimensions.x - 1)
	if _start_room.y < 0 or _start_room.y >= _level_dimensions.y:
		_start_room.y = _rng.randi_range(0, _level_dimensions.y - 1)
	#level_layout[_start_room.x][_start_room.y] = "S"
	var pos = Vector2(get_viewport_rect().size.x, get_viewport_rect().size.y)
	var room = _spawn_room(Vector2i(_start_room.y*pos.x, _start_room.x*pos.y), 1, false)
	_spawn_player(Vector2i(_start_room.y*pos.x+room.center.x, _start_room.x*pos.y+room.center.y))

func _initialize_level() -> void:
	for x in _level_dimensions.x:
		level_layout.append([])
		for y in _level_dimensions.y:
			level_layout[x].append(0)
