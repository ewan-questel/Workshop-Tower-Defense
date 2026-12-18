extends Node3D

var towers_target : Node3D
var progress : float
@export var particle : GPUParticles3D

func set_target(_target : Node3D) -> void:
	towers_target = _target
	pass

func start_particle() -> void :
	particle.restart()
	
func _process(delta: float) -> void:
	if towers_target: 
		look_at(towers_target.global_position, Vector3.UP, false)
		
func _ready() -> void:
	#$"../../../AttackBehavior".on_attack_started.connect(start_particle)
	pass


func _on_attack_behavior_on_target_selected(target: Node3D) -> void:
	pass # Replace with function body.
