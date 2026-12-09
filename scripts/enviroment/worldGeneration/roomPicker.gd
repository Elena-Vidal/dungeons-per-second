extends Node2D

#@onready var floor_list := %floors
#@onready var wall_list := %walls

@onready var room_list := %'0'
@onready var center := Vector2i(640, 380)

@export var _spawner : PackedScene = preload("res://tscn/misc/enemySpawner.tscn")
@export var _door_scene : PackedScene = preload("res://tscn/misc/door.tscn")


var door : Array[Node2D] = [_door_scene.instantiate(), _door_scene.instantiate(), _door_scene.instantiate(), _door_scene.instantiate()]

var _rng = RandomNumberGenerator.new()

func _add_door(direction: int) -> void:
	door[direction].queue_free()

#doors[i].rotation_degrees += 90*i
#doors[i].global_position = Vector2i(current.y*get_viewport_rect().size.x, current.x*get_viewport_rect().size.y)
#doors[0].global_position += Vector2(get_viewport_rect().size.x/2, 0)
#doors[1].global_position += Vector2(get_viewport_rect().size.x, get_viewport_rect().size.y/2)
#doors[2].global_position += Vector2(get_viewport_rect().size.x/2, get_viewport_rect().size.y)
#doors[3].global_position += Vector2(0, get_viewport_rect().size.y/2)

func _ready() -> void:
	#_generate_room([1,1,1,1],wall_list, floor_list)
	_generate_room(room_list, 1)
	
	add_child(door[0])
	door[0].rotation_degrees = 90
	door[0].position = Vector2i(get_viewport_rect().size.x, get_viewport_rect().size.y/2)
	add_child(door[1])
	door[1].rotation_degrees = 0
	door[1].position = Vector2i(get_viewport_rect().size.x/2, 0)
	add_child(door[2])
	door[2].rotation_degrees = -90
	door[2].position = Vector2i(0, get_viewport_rect().size.y/2)
	add_child(door[3])
	door[3].rotation_degrees = 180
	door[3].position = Vector2i(get_viewport_rect().size.x/2, get_viewport_rect().size.y)
	pass

#func _generate_room(doors: Array[int], wall_list: Node2D, floor_list: Node2D) -> void:
func _generate_room(room_list: Node2D, room_category: int) -> void:
	#var walls := wall_list.get_children(false)
	#var floors := floor_list.get_children(false)
	#var wall_types_total := walls[0].get_child(0, false).get_child_count(false)-2
	#var floor_types_total := floors.size()-1
	var layouts := room_list.get_children(false)
	var rooms_total_A := layouts[0].get_child_count(false)-2
	var rooms_total_E := layouts[1].get_child_count(false)-2
	
	#var wall_type := _rng.randi_range(0, wall_types_total)
	#var floor_type := _rng.randi_range(0, floor_types_total)
	if(room_category == 1):
		var room_type := _rng.randi_range(0, rooms_total_A)
		
		#floors[floor_type].visible = true
		layouts[0].get_child(room_type, false).enabled = true
		layouts[0].get_child(rooms_total_A+1, false).get_child(0, false).enabled = true
		layouts[0].get_child(rooms_total_A+1, false).get_child(1, false).enabled = true
		
	elif(room_category == 5):
		var room_type := _rng.randi_range(0, rooms_total_E)
		
		layouts[1].get_child(room_type, false).enabled = true
		layouts[1].get_child(rooms_total_E+1, false).get_child(0, false).enabled = true
		layouts[1].get_child(rooms_total_E+1, false).get_child(1, false).enabled = true
	
	#for i in doors.size():
		#var current_side : Node2D
		#if doors[i] == 1:
			#current_side = walls[i].get_child(0)
		#else:
			#current_side = walls[i].get_child(1) 
		#current_side.get_child(wall_type).visible = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
