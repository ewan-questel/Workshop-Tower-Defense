extends Control

@export var turret_to_build : PackedScene 

@export var turret_icon : Texture2D

var default_icon: Texture2D = load("res://_Assets/icon.svg")

signal on_turret_button_pressed(turret : PackedScene)

func _ready() -> void :
	if turret_icon :
		$Button.icon = turret_icon
	else :
		$Button.icon = default_icon
	pass

func press_button() -> void:
	on_turret_button_pressed.emit(turret_to_build)
