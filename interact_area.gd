extends Area2D

var player
func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body) -> void:
	if body is Player:
		if Input.is_action_just_pressed("interact"):
			print("Points: ", body.points)
