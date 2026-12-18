extends Node3D
class_name tourelle

var towerLevel : int = 200
signal Destroyed


func _on_destroyed() -> void:
	if towerLevel <= 0:
		queue_free()
	pass # Replace with function body.



func on_turret_selected(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if(event.is_action_pressed("left_click")):
		print("select turret : " + name)
		GameManager.select_new_turret(self)
	pass # Replace with function body.
