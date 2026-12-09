extends CharacterBody2D

@export var health_points = 300
@export var points = 2500

@onready var explosion_scene : PackedScene = preload("res://tscn/entities/enemies/explosion.tscn")
@onready var slime_scene : PackedScene = preload("res://tscn/entities/enemies/slimelingEnemy.tscn")

func _physics_process(delta: float) -> void:
	if health_points <= 0:
		get_tree().change_scene_to_file("res://tscn/screens/gameOver.tscn")
	else:
		var phase = 5
		if health_points/60 == phase:
			var markers = get_parent().get_child(1).get_children(false)
			for i in markers.size():
				var explode = explosion_scene.instantiate()
				var slime = slime_scene.instantiate()
				add_child(explode)
				add_child(slime)
		phase -= 1
