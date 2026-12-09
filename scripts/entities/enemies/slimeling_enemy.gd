extends CharacterBody2D

@export var health_points = 10
@export var damage_points = 15
@export var points = randi_range(50, 250)

var moving = false
var player : Node2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if(health_points <= 0):
		queue_free()
	#if !velocity:
		#var direction = Vector2i(randi_range(-64, 64), randi_range(-64,64))
		#velocity.x = move_toward(position.y, position.y + direction.y, 8)
		#velocity.y = move_toward(position.x, position.x + direction.x, 8)

func _on_attack_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.health_points -= damage_points
		body._gets_hit()


func _on_view_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("players"):
		moving = true
		player = body
