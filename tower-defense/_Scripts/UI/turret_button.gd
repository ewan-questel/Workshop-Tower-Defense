extends Control

@export var turret_to_build : PackedScene 
signal on_turret_button_pressed(turret : PackedScene)

func press_button() -> void:
	on_turret_button_pressed.emit(turret_to_build)
