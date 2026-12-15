extends CharacterBody3D
class_name mob

@export var points : int = 100
@export var moveSpeed : int = 300
@export var basePosition = 0
var base : CharacterBody3D

func _physics_process(delta: float) -> void:
	var basePosition = base.global_position
	var mobPosition = self.global_position
	var direction = basePosition - mobPosition
	move_and_collide(direction * moveSpeed)
	pass
