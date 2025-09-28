extends Area2D

@export var cost: int = 5  # Points needed to dissolve the boundary

# Called when the player tries to dissolve this boundary
func dissolve(player):
	if player.points >= cost:
		player.points -= cost
		queue_free()  # Remove the boundary
		print("Boundary dissolved, remaining points:", player.points)
	else:
		print("Not enough points! Need", cost)

# Automatically called when a body enters this Area2D
func _on_body_entered(body):
	if body.has_variable("points"):
		dissolve(body)
