extends Node3D
class_name AttackBehavior

@export var damage : int = 1
@export var attack_speed : int = 1
@export var attack_timer : Timer  
var current_target : Damageable 
signal on_attack_started()
signal on_attack_finished()

func attack(target : Damageable):
	on_attack_started.emit()
	target.take_damage(damage)
	attack_timer.start()
	pass
	
func try_cast_attack():
	if current_target :
		attack(current_target)
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	attack_timer.wait_time = attack_speed
	attack_timer.timeout.connect(try_cast_attack)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#onRangeEntered():
	pass


func _on_3d_body_detected(body: Node3D) -> void:
	if current_target : return
	var bodyChildren : Array[Node] = body.get_children()
	for child in bodyChildren : 
		if child is Damageable :
			current_target = child
			attack(child)
			return
	


func _on_area_3d_body_exited(body: Node3D) -> void:
	if current_target : 
		current_target = null 
