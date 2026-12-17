extends Node3D

var target : Node3D
var progress : float
@export var particle : GPUParticles3D

func set_target(_target : Node3D) -> void:
	target = _target
	pass

func start_particle() -> void : 
	particle.restart()
	
func _process(delta: float) -> void:
	if target: 
		look_at(target.global_position, Vector3.UP, true)
