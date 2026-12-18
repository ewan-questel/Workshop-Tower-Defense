extends Node
enum States{BASIC, BUILD}

@export var GameMode : States = States.BASIC 
@export var TurretToBuild : PackedScene
@export var SelectedTurret : tourelle
var built_turret : Node3D 
var BuildPosition : Vector3

signal on_new_turret_selected(selected_turret : tourelle)

func _input(event: InputEvent) -> void:
	if GameMode == States.BASIC :
		basic_input(event)
	else :
		build_input(event)
	pass 

func basic_input(basic_input_event:InputEvent):
	pass

func build_input(event:InputEvent):
	if built_turret && event.is_action_pressed("left_click") :
		print("clic")
		built_turret.global_position = BuildPosition
		built_turret = null
		GameMode = States.BASIC
	pass 

func select_new_turret(selected_turret : tourelle) :
	SelectedTurret = selected_turret
	on_new_turret_selected.emit(SelectedTurret)

	# ici dans la ui, on récupère la tourelle selectionnée pour afficher le bouton de destruction par exemple
	print("new turret selected")

func build_turret(build_turret : PackedScene):
	TurretToBuild = build_turret
	built_turret = TurretToBuild.instantiate()
	get_tree().root.add_child(built_turret)

func _process(delta: float) -> void:
	if GameMode == States.BUILD && built_turret:
		built_turret.global_position = BuildPosition
		
