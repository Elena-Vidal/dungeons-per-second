extends Marker2D

@onready var _enemy : PackedScene = preload('res://tscn/entities/enemies/slimelingEnemy.tscn')

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_spawn_radius_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		var enemy = _enemy.instantiate()
		add_sibling(enemy)
		enemy.position = position
		queue_free()
