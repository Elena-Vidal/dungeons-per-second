extends Camera2D

@onready var _player := %playerBody
@onready var _camera_size : Vector2i = get_viewport_rect().size
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	_update_camera()
	pass

func _update_camera():
	var current_room : Vector2i = Vector2i(_player.global_position) / _camera_size
	var next_room : Vector2i = current_room * _camera_size
	global_position = Vector2i(move_toward(global_position.x, next_room.x, 35),
	 move_toward(global_position.y, next_room.y, 35))
