extends Area3D
class_name mob
@export var points : int = 100
@export var moveSpeed : int = 300
@export var basePosition = 0


func _physics_process(delta: float) -> void:
	var globale_position = basePosition
	#globale_position = target_globale_position
	#move_and_slide(basePostion * moveSpeed)
	pass
