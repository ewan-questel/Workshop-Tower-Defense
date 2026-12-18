extends Node3D

var spawner : PackedScene = preload("res://_Scenes/SpawnerScenes/Spawner.tscn")

@export var debugMode : bool = false

@export var spawnAreaRadius : float = 10

@export var waveArray : Array[WaveResource]

@export var mobAmount : int

var waveIndex : int
var spawnQuantity : int
var spawnerAmount : int
var waveCooldown : float
var timer : Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer = $Timer
	waveIndex = 0
	spawnWave(waveArray)
	pass # Replace with function body.
	
func onWaveStart():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func spawnWave(waveArray) -> void:
	# Get the data from the currently used Ressouce wave
	var currentWave = waveArray[waveIndex]
	var mobsToSpawn : Dictionary = currentWave.mobAmount
	spawnQuantity = currentWave.mobSpawnRate
	spawnerAmount = currentWave.spawnerAmount
	waveCooldown = currentWave.waveCooldownAmount
	
	if debugMode:
		print("Current wave resource -> ",currentWave)
		print("Mobs to spawn -> ",mobsToSpawn)
		print("Spawn rate -> ",spawnQuantity)
		print("Amount of spawners -> ",spawnerAmount)
		print("Wave cooldown -> ",waveCooldown)
	
	# Create the pool of spawners
	var pool : Array = []
	
	
	if spawnerAmount == 1 : # If there is only one spawner, skip most of the logic and add the ressource to the single spawner
		var emptyArray = []
		pool.append(emptyArray)
		for enemy in mobsToSpawn:
			var enemyAmount = mobsToSpawn[enemy]
			var unitSquadDictionary = {enemy : enemyAmount / spawnerAmount}
			
			pool[0].append(unitSquadDictionary)
		pass
	else : # If there are multiple spawners, divide the amount of each enemy type amongst all the spawners
		for i in range(spawnerAmount):
			var emptyArray = []
			pool.append(emptyArray)
		
		for enemy in mobsToSpawn:
			var enemyAmount = mobsToSpawn[enemy]
			
			if enemyAmount % spawnerAmount == 0: 		# Checks if the number of enemes can be divided equally between the spawners
				for i in range(pool.size()):
					var unitSquadDictionary = {enemy : enemyAmount / spawnerAmount}
					pool[i].append(unitSquadDictionary)
			else :				# The enemies can't be equally divided, we need to manage the remainder
				var remainder = enemyAmount % spawnerAmount
				var hasRemainder = true
				for i in range(pool.size()):
					if hasRemainder:
						var unitSquadDictionary = {enemy : (enemyAmount / spawnerAmount) + remainder}
						pool[i].append(unitSquadDictionary)
						hasRemainder = false
					else:
						var unitSquadDictionary = {enemy : enemyAmount / spawnerAmount}
						pool[i].append(unitSquadDictionary)
			
	if debugMode:
		print("Filled out pool -> \n", pool)
	
	createSpawners(pool)
	
	pass

func createSpawners(squadronList):
	for i in range(squadronList.size()):
		var newSpawner = spawner.instantiate()
		newSpawner.mobsToSpawn = squadronList[i]
		var randomPosition = createRandomSpawnerPosition()
		newSpawner.position = self.position + randomPosition
		newSpawner.spawnRate = spawnQuantity
		add_child(newSpawner)
	pass

func createRandomSpawnerPosition():
	var randomAngle = randf_range(0, 2 * PI)
	var newVector = Vector3(cos(randomAngle), 0, sin(randomAngle)).normalized() * spawnAreaRadius
	
	return newVector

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
