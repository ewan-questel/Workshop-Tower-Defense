extends Node3D

@export var animation : AnimationTree

func start_attack_anim():
	animation.set("parameters/blend_position", 1)

func stop_attack_anim():
	animation.set("parameters/blend_position", 0)
