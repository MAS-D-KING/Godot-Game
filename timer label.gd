extends Label

func _ready() -> void:
	text = str(global.points)
	global.connect("points_changed", Callable(self, "_on_points_changed"))

func _on_points_changed(new_points: int) -> void:
	text = str(new_points)
