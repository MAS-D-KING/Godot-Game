extends Node

signal key_count_changed(new_count: int)

var key_count: int = 0  

func _set_key_count(value: int) -> void:
	key_count = value
	emit_signal("key_count_changed", key_count)

func add_keys(amount: int = 1) -> void:
	_set_key_count(key_count + amount)

func has_keys(amount: int = 1) -> bool:
	return key_count >= amount

func consume_keys(amount: int = 1) -> bool:
	if has_keys(amount):
		_set_key_count(key_count - amount)
		return true
	return false
