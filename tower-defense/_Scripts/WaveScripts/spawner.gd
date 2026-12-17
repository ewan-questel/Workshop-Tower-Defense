extends Node3D
class_name Spawner

var spawnerCoord : Vector3

var mobList : Array
var timer : Timer
@export var spawnerTimer : float = 5.0
var spawnRate : int
var mobsToSpawn : Array

@export var spawnRadius : int = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawnerCoord = self.global_position
	mobsToSpawn = prepareMobList(mobsToSpawn)
	timer = $Timer
	prepapreTimer()

func prepareMobList(mobList) -> Array:
	var mobSquadron : Array
	
	for i in range(mobList.size()) :
		for key in mobList[i]:
			for x in range(mobList[i][key]):
				mobSquadron.append(key)
	mobSquadron.shuffle()
	return mobSquadron

func prepapreTimer():
	print("Preparing timer")
	self.timer.wait_time = spawnerTimer
	self.timer.autostart = true

func spawn(mobsToSpawn, spawnRate):
	if mobsToSpawn.size() > 0 :			# If there are still mobs in the list of mobs to spawn
		spawnRate = min(spawnRate, mobsToSpawn.size())
		for i in range(spawnRate):
			var newTroop = mobsToSpawn.pop_back()
			var newTroopInstance = newTroop.instantiate()
			get_tree().root.add_child(newTroopInstance)
			
			var randomVector = createRandomVectorPosition()
			newTroopInstance.position = spawnerCoord + randomVector
	else :				# If the spawner is empty
		print("Spawner empty. Destroying spawner.")
		queue_free()
	pass

func createRandomVectorPosition():
	var randomAngle = randf_range(0, 2 * PI)
	var newVector = Vector3(cos(randomAngle), 0, sin(randomAngle)) * randf_range(0, 1) * spawnRadius
	
	return newVector

func _on_timer_timeout() -> void:
	spawn(mobsToSpawn, spawnRate)
	pass
