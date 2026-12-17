extends CharacterBody3D
class_name Mobs

@export var points : int = 100
@export var moveSpeed = 1
var targetClasses : Array = [Base, Tourelle]
@onready var BasePosition =$"../Base"
@onready var Base = get_parent().get_parent().get_node("Base")

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	var direction = (Base.global_position - global_position).normalized() * moveSpeed
	direction = direction.clampf(0, (Base.global_position - global_position).length())
	velocity = direction
	move_and_slide()

func _on_damageable_on_death() -> void:
	queue_free()
	process_mode = Node.PROCESS_MODE_DISABLED
	pass # Replace with function body.
