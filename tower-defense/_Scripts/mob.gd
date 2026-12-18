extends CharacterBody3D

@export var points : int = 100
@export var moveSpeed = 1

func _physics_process(delta: float) -> void:
	var direction = (Base.global_position - global_position).normalized() * moveSpeed
	direction = direction.clampf(0, (Base.global_position - global_position).length())
	velocity = direction
	move_and_collide(velocity*delta)

func _on_damageable_on_death() -> void:
	queue_free()
	process_mode = Node.PROCESS_MODE_DISABLED
	pass # Replace with function body.
