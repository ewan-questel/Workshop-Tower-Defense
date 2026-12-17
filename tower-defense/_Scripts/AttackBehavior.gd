extends Node3D
class_name AttackBehavior

@export var damage : int = 1
@export var attack_speed = 1.0
@onready var attack_timer : Timer = $Timer
var current_target : Damageable 
var PriorityList : Array = []
signal on_target_selected(target: Node3D)
signal on_attack_started()
signal on_attack_finished()

func stop_attack():
	attack_timer.stop()

func attack(target : Damageable):
	on_attack_started.emit()
	attack_timer.start()
	pass
	
func try_cast_attack():
	if current_target :
		current_target.take_damage(damage)
	select_new_target()		
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	attack_timer.wait_time = attack_speed
	attack_timer.timeout.connect(try_cast_attack)
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func removeFromList(Damageable) : 
	PriorityList.erase(Damageable)
	if Damageable == current_target :
		select_new_target()

func _on_3d_body_detected(body: Node3D) -> void:
	print("AGHAGHAGA ", body.name)
	var bodyChildren : Array[Node] = body.get_children()
	for child in bodyChildren : 
		if child is Damageable :
			PriorityList.append(child)
			child.onDamageableDeath.connect(removeFromList)
			if !current_target: 
				select_new_target()
				print(current_target)
			return
	

func _on_area_3d_body_exited(body: Node3D) -> void:
	var bodyChildren : Array[Node] = body.get_children()
	for child in bodyChildren : 
		if child is Damageable :
			PriorityList.erase(child)
			child.onDamageableDeath.disconnect(removeFromList)
			if child == current_target :
				current_target = null
				select_new_target() 

func select_new_target() :
	if PriorityList.size() > 0 : 
		current_target = PriorityList[0]
		on_target_selected.emit(current_target)
		attack(current_target)
	else :
		current_target = null
