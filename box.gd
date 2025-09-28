extends Area2D

@export var cost: int = 5

func _on_body_entered(player):
	if player.has_variable("points"):
		player.points -= cost
		queue_free()
