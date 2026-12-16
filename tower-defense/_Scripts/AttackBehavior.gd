extends Node3D
class_name AttackBehavior

@export var damage : int = 1
@export var attack_speed = 1.0
@export var particle_projectile : GPUParticles3D
@onready var attack_timer : Timer = $Timer
var current_target : Damageable 
signal on_attack_started()
signal on_attack_finished()

func attack(target : Damageable):
	particle_projectile.emitting = true
	particle_projectile.process_material.set("direction", current_target.global_position - global_position)
	on_attack_started.emit()
	target.take_damage(damage)
	attack_timer.start()
	pass
	
func try_cast_attack():
	if current_target :
		attack(current_target)
		print(str(current_target))
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	attack_timer.wait_time = attack_speed
	attack_timer.timeout.connect(try_cast_attack)
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_3d_body_detected(body: Node3D) -> void:
	print("AGHAGHAGA", body.name)
	if current_target : return
	var bodyChildren : Array[Node] = body.get_children()
	for child in bodyChildren : 
		if child is Damageable :
			current_target = child
			attack(child)
			print(current_target)
			return
	

func _on_area_3d_body_exited(body: Node3D) -> void:
	if current_target : 
		current_target = null 
