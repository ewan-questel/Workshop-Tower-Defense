extends StaticBody3D


func _on_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if GameManager.GameMode == GameManager.States.BUILD:
		print("Event position = ", event_position)
		GameManager.BuildPosition = event_position
		pass # Replace with function body.
