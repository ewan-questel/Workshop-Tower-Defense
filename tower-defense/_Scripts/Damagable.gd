extends Node

@export var hp : int = 100
@export var dmg : int = 10
signal Death
signal HpChange

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
func _takeDamage(dmg): 
	var collision = Area3D
	if collision :
		hp = hp - dmg
		pass
		
func _on_death() -> void:
	if hp == 0:
		queue_free()
	pass # Replace with function body.


func _on_hp_change() -> void:
	
	pass # Replace with function body.
