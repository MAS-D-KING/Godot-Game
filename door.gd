extends Area2D
@export var cost := 3
var opened := false

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))
	connect("body_exited", Callable(self, "_on_body_exited"))

func _on_body_entered(body):
	if body is Player:
		body.near_door = self

func _on_body_exited(body):
	if body is Player:
		if body.near_door == self:
			body.near_door = null

func try_open(player):
	if opened:
		return
	if player.points >= cost:
		player.points -= cost
		opened = true
		$CollisionShape2D.disabled = true
		print("Door opened! Points left: ", player.points)
	else:
		print("Not enough points!")
