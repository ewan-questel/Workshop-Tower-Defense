extends CharacterBody3D

@export var points : int = 100
@export var moveSpeed = 1
var can_move : bool = true

func _physics_process(delta: float) -> void:
	if !can_move : return
	var direction = (BaseGpe.global_position - global_position)
	direction = direction.limit_length(1)
	velocity = direction * moveSpeed
	move_and_collide(velocity*delta)
	look_at(BaseGpe.global_position, Vector3.UP, true)

func _on_damageable_on_death() -> void:
	queue_free()
	process_mode = Node.PROCESS_MODE_DISABLED
	pass # Replace with function body.

func stop_movement():
	can_move = false
	
func resume_movement():
	can_move = true
