extends StaticBody2D
@export var health = 1000
@export var radius = 75
@export var player: CharacterBody2D
@export var CENTER = Vector2(240,135)
@onready var missiles = preload("res://missileattack.tscn")
@onready var homing = preload("res://homingbullet.tscn")
@onready var spread = preload("res://spreadbullet.tscn")
@onready var orbit = preload("res://orbitingbullet.tscn")
@onready var spreadshot = preload("res://AsteroidSpray.tscn")
@export var radiation_gap = 30
@export var radiation_damage = 30
@export var bullet_damage = 30
@onready var stations = [$SpaceStation, $SpaceStation2, $SpaceStation3, $SpaceStation4]
var rng = RandomNumberGenerator.new()
var elapsed_time= 0
var missiletimer = 1
@export var radiation_rotation = 0
var attack = "missiles"
var attack_timer = 1
var orbit_distance = 100
var orbit_speed = 1
var radiation_timer = 0
var radiation_active= false
var radiation_speed = 1
@onready var mlaunch = $Rotation/MissileLaunchPoint
var angle = 0
var stopped = false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	$CanvasLayer/ProgressBar.max_value = health
	$CanvasLayer/ProgressBar.value = health
	
	mlaunch.get_parent().global_position = CENTER

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if stopped:
		return
	if health <= 0:
		win()
	radiation_timer -= delta
	if radiation_active:
		if radiation_timer <=0:
			radiation_active = false
			$Radiation.enabled = false
			$Radiation/RayCast2D.enabled = false
			$Radiation.visible = false
		$Radiation.rotation += TAU/4 *delta * radiation_speed
		if $Radiation.is_colliding() and $Radiation.get_collider().is_in_group("player"):
			$Radiation.get_collider().damage(radiation_damage)
		if $Radiation/RayCast2D.is_colliding() and $Radiation/RayCast2D.get_collider().is_in_group("player"):
			$Radiation/RayCast2D.get_collider().damage(radiation_damage)
	pass
	attack_timer -= delta
	if attack_timer <= 0:
		var random = rng.randi_range(0,2)
		#print("reroll:" +str(random))
		if random == 0:
			attack= "radiation"
			attack_timer = 6
		elif random == 1:
			attack = "spread"
			attack_timer = 5
		elif random == 2:
			attack ="lazer"
			attack_timer = 5
			lazer_attack()
	
	elapsed_time += delta
	$Land.material.set_shader_parameter("time", elapsed_time *$Land.material.get_shader_parameter("time_speed")*10)
	$Lakes.material.set_shader_parameter("time", elapsed_time *$Lakes.material.get_shader_parameter("time_speed")*2)
	$Cloud.material.set_shader_parameter("time", elapsed_time *$Cloud.material.get_shader_parameter("time_speed")*2)
	missiletimer -= delta
	if missiletimer <= 0 and attack == "radiation":
		var gap = rng.randi_range(80,200)
		radiation_attack(gap)
		missiletimer = 6
	elif missiletimer <= 0 and attack == "spread":
		spread_pattern()
		missiletimer = 5

	$CanvasLayer/ProgressBar.value = health
	var direction = player.global_position-CENTER
	if direction.x <= 0:
		angle = atan(direction.y/direction.x)+PI/2 +PI
	else:
		angle = atan(direction.y/direction.x)+PI/2
	
func damage(num):
	health-= num
	#Health bar stuff
func missile_attack():
	pass
	#var direction = player.global_position-CENTER
	#var ratio = radius/direction.length()
	#var launchpoint = direction *ratio
	var offset = rng.randf_range(0.25,2.0) *player.rotation_direction
	mlaunch.get_parent().rotation = angle+PI/2* offset
	var spawnedmissiles = missiles.instantiate()
	spawnedmissiles.global_position = mlaunch.global_position
	spawnedmissiles.global_rotation = angle+PI/2 * offset
	get_tree().get_root().add_child(spawnedmissiles)
func homing_attack():
	var offset = rng.randf_range(0.25,1.0)*player.rotation_direction
	mlaunch.get_parent().rotation = angle+PI/2* offset
	var spawnedmissiles = homing.instantiate()
	spawnedmissiles.global_position = mlaunch.global_position
	spawnedmissiles.global_rotation = angle+PI/2 * offset
	get_tree().get_root().add_child(spawnedmissiles)
func orbiting_attack(speed,target_radius):
	var offset = player.rotation_direction
	mlaunch.get_parent().rotation = angle+PI/2* offset
	var spawnedmissiles = orbit.instantiate()
	spawnedmissiles.global_position = mlaunch.global_position
	spawnedmissiles.global_rotation = angle+PI/2 * offset
	spawnedmissiles.speed = speed
	spawnedmissiles.target_radius = target_radius
	get_tree().get_root().add_child(spawnedmissiles)
	#var thing = object.instantiate()
	#thing.global_position = $BulletExitPoint.global_position
	#thing.rotation = $BulletExitPoint.global_rotation
func radiation_attack(gap_distance):
	$Radiation.rotation = angle + 3*PI/2*player.rotation_direction
	$Radiation.visible = true
	$Radiation.enabled = true
	$Radiation/RayCast2D.enabled = true
	$Radiation.target_position = Vector2(0, -gap_distance)
	$Radiation/RayCast2D.position = Vector2(0,-gap_distance - radiation_gap)
	$Radiation/Line2D.points[1].y = -gap_distance
	radiation_active = true
	radiation_timer = 6
	
	#.add_child(thing)
func spread_shot(offset):
	print("spreadshot")
	#var offset =  player.rotation_direction#rng.randf_range(0.25,2.0)
	mlaunch.get_parent().rotation = offset
	var spawnedmissiles = spreadshot.instantiate()
	spawnedmissiles.global_position = mlaunch.global_position
	spawnedmissiles.global_rotation = offset
	for i in spawnedmissiles.get_children():
		i.damage = bullet_damage
	get_tree().get_root().add_child(spawnedmissiles)
func spread_pattern():
	var offset = player.rotation_direction *rng.randf_range(1,1.2)
	offset  = angle+PI* offset
	spread_shot(offset)
	await get_tree().create_timer(1).timeout
	spread_shot(offset)
	await get_tree().create_timer(1).timeout
	spread_shot(offset)
	await get_tree().create_timer(1).timeout
func lazer_attack():
	for i in stations:
		i.lazers()
	await get_tree().create_timer(5).timeout
	for i in stations:
		i.lazers_end()
func win():
	stopped = true
	await get_tree().create_timer(0.5).timeout
	Global.round += 1
	get_tree().change_scene_to_file("res://SelectionScreen.tscn")


