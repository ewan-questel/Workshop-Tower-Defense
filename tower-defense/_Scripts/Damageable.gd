extends Node3D
class_name Damageable

@export var HP : int = 100
signal onHPChange(HP : int)
signal onDamageableDeath(damageable : Damageable)
signal onDeath()

func take_damage(damage : int) -> void:
	HP = HP - damage
	onHPChange.emit(HP, 100)
	print(self.get_parent().name, " ", HP, " hp")
	if HP <= 0 : 
		onDeath.emit()
		onDamageableDeath.emit(self)
		
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
