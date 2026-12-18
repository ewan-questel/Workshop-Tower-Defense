extends Node
enum States{BASIC, BUILD}

@export var GameMode : States = States.BASIC 
@export var TurretToBuild : PackedScene #scene ou les tourelle vont être rajouter
@export var SelectedTurret : tourelle 
var built_turret : Node3D #nouvelle tourelle
var BuildPosition : Vector3 = Vector3(0, -1000 ,0) #position pour placer les tours
#var someVector3 : Vector3 = Vector3.ZERO;


signal on_new_turret_selected(selected_turret : tourelle)

func _unhandled_input(event: InputEvent) -> void:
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
		print(built_turret)
		built_turret = null
		#BuildPosition = someVector3
		GameMode = States.BASIC
		#if event.is_action_pressed("escape")||("right_click"):
			#GameMode = States.BASIC
			#built_turret = null
			#queue_free()
		#if event : 
			
				
				
	pass 

func select_new_turret(selected_turret : tourelle) :
	SelectedTurret = selected_turret
	on_new_turret_selected.emit(SelectedTurret)

	# ici dans la ui, on récupère la tourelle selectionnée pour afficher le bouton de destruction par exemple
	print("new turret selected")

func build_turret(build_turret : PackedScene):
	TurretToBuild = build_turret
	built_turret = TurretToBuild.instantiate()
	print(built_turret.global_position)
	if built_turret.global_position.y < -1000:
		print("Invadlid coordinates : object was not added to scene")
		pass
	else: 
		get_tree().root.add_child(built_turret)

func _process(delta: float) -> void:
	if GameMode == States.BUILD && built_turret:
		built_turret.global_position = BuildPosition
		
