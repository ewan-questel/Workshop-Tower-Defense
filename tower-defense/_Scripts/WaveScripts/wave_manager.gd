extends Node3D

var spawner : PackedScene = preload("res://_Scenes/SpawnerScenes/Spawner.tscn")

@export var waveArray : Array[WaveResource]

@export var waveIndex : int = 1
@export var mobAmount : int
var spawnRate : int
var spawnerAmount : int
var waveCooldown : float
var timer : Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer = $Timer
	spawnWave(waveArray)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func spawnWave(waveArray) -> void:
	var currentWave = waveArray[waveIndex]
	var mobsToSpawn : Dictionary = currentWave.mobAmount
	spawnRate = currentWave.mobSpawnRate
	spawnerAmount = currentWave.spawnerAmount
	waveCooldown = currentWave.waveCooldownAmount
	
	print(mobsToSpawn.size())
	
	for mob in mobsToSpawn:
		var amount = mobsToSpawn[mob]
		print("Index = ", waveIndex, ", with -> ", mob, amount)
		var testMob = mob.instantiate()
		add_child(testMob)
	
	# get the total amount of mobs
	var totalCount = 0
	for mob in mobsToSpawn:
		var amount = mobsToSpawn[mob]
		totalCount = totalCount + amount
	
	if totalCount % spawnerAmount == 0: 	# if the total count is a number that is divisible by the amount of spawners to place in this wave
		pass
	else:									# if not, then we must reattribute the remainder to one of the spawners
		pass
		
	print("TOTAL COUNT = ", totalCount)
	
	pass

func removeMob(killedMob) -> void:
	mobAmount -= 1
	killedMob.queue_free()
	if mobAmount <= 0:
		endWave()

func endWave() -> void:
	timer.wait_time = waveCooldown
	timer.start()
	waveIndex += 1
	pass
