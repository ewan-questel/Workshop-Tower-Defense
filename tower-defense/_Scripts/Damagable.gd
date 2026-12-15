extends Node

@export var hp : int = 100
@export var dmg : int = 10
signal onDeath 
signal onHpChange

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	

func _takeDamage(dmg): 
	#if collision:
		#hp = hp - dmg
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
