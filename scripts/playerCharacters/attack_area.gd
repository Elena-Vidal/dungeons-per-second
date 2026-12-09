extends Area2D

@onready var playerRoot := %playerBody
@onready var cooldown := $attackCooldown
@onready var UI : Label
@onready var tree := get_tree()

@export var damage_points := 10

#
#func _physics_process(delta: float) -> void:
	#if playerRoot.animation_player.current_animation == "piercing_attack":
		#cooldown.start()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies"):
		#UI.text = str(damage_points)
		#UI.visible = true
		body.health_points -= damage_points
		%playerBody.points  += body.points
		#var i = 20
		#while(i > 0):
			#print(i, UI.text)
			#i -= get_process_delta_time()
		#UI.visible = false
#
#func _on_attack_cooldown_timeout() -> void:
	#playerRoot.state_machine.travel("movement")
