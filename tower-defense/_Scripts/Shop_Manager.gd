extends Node

func enable_build_mode(selected_turret : PackedScene):
	GameManager.GameMode = GameManager.States.BUILD
	print("enable build mode")
	GameManager.build_turret(selected_turret)
	pass
