extends Node3D
class_name Main

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var base_position = $Base.get_position()
	print("Base position", base_position)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
