extends Node3D
class_name Spawner

var mobList : Array
var timer : Timer
@export var spawnerTimer : float = 5.0
var spawnRate : int

var mobsToSpawn : Array

var testList : Array = [{"Soldier": 6},{"Archer": 8}]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mobsToSpawn = prepareMobList(testList)
	# print(mobsToSpawn)
	timer = $Timer
	prepapreTimer()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func prepareMobList(mobList) -> Array:
	var mobSquadron : Array
	
	# print(mobList) // gets the mob slice from the WaveManager
	for i in range(mobList.size()) :
		# print(mobList[i]) // gets the single enemy type
		for key in mobList[i]:
			# print(key) 				// gets the enemy type name 
			# print(mobList[i][key])	// gets the enemy type amount
			for x in range(mobList[i][key]):
				mobSquadron.append(key)
				# print("New Enemy type! It's a ", key) // the enemy is appended to the new list
	# print(mobSquadron) // total list of units for this spawner
	mobSquadron.shuffle()
	print(mobSquadron)
	return mobSquadron

func prepapreTimer():
	print("Preparing timer")
	self.timer.wait_time = spawnerTimer
	self.timer.autostart = true

func spawn(mobsToSpawn, spawnRate):
	if mobsToSpawn.size() > 0 :
		for i in range(spawnRate):
			if i != null :
				var newTroop = mobsToSpawn.pop_back()
				print(newTroop)
	else :
		print("Spawner empty. Destroying spawner.")
		queue_free()
	pass

func _on_timer_timeout() -> void:
	spawn(mobsToSpawn, 5)
	pass # Replace with function body.
