extends CharacterBody3D
class_name tourelle

var towerLevel : int = 200
signal Destroyed


func _on_destroyed() -> void:
	if towerLevel <= 0:
		queue_free()
	pass # Replace with function body.
