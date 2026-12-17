extends Node3D
class_name Tourelle

var targetClasses : Array = [Mobs]
var towerLevel : int = 200
signal Destroyed


func _on_destroyed() -> void:
	if towerLevel <= 0:
		queue_free()
	pass # Replace with function body.
