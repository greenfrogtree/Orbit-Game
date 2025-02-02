extends StaticBody2D
@export var health = 1200
@export var radius = 75
@export var player: CharacterBody2D
@export var CENTER = Vector2(240,135)
@onready var missiles = preload("res://missileattack.tscn")
@onready var homing = preload("res://homingbullet.tscn")
@onready var spread = preload("res://spreadbullet.tscn")
@onready var orbit = preload("res://orbitingbullet.tscn")
@export var missile_damage = 20
@export var homing_damage = 30
@export var orbit_damage = 10
@export var hurt_sound: AudioStreamPlayer2D
@export var death_sound: AudioStreamPlayer2D
@export var attack_sound: AudioStreamPlayer2D
@export var portal_particles :CPUParticles2D
@export var death_particles: Array[CPUParticles2D]
var spawned_bullets = []
var rng = RandomNumberGenerator.new()
var elapsed_time= 0
var stopped = true
var missiletimer = 1
var attack = "missiles"
var attack_timer = 5
var orbit_distance = 100
var orbit_speed = 1
@onready var mlaunch = $Rotation/MissileLaunchPoint
var angle = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	$CanvasLayer/ProgressBar.max_value = health
	$CanvasLayer/ProgressBar.value = health

	mlaunch.get_parent().global_position = CENTER

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	elapsed_time += delta
	$Land.material.set_shader_parameter("time", elapsed_time *$Land.material.get_shader_parameter("time_speed")*2)
	$Cloud.material.set_shader_parameter("time", elapsed_time *$Cloud.material.get_shader_parameter("time_speed")*2)
	pass
	if stopped:
		return
	if health <= 0:
		win()
	attack_timer -= delta
	if attack_timer <= 0:
		var random = rng.randi_range(0,3)
		#print("reroll:" +str(random))
		if random == 0:
			attack= "missiles"
			attack_timer = 5
		elif random == 1 or random == 3:
			attack = "orbit"
			attack_timer = 2.5
			orbit_speed = rng.randf_range(1.5,2)
			orbit_distance= rng.randi_range(80,130)
		elif random == 2:
			attack ="homing"
			attack_timer = 5
	
	
	
	missiletimer -= delta
	if missiletimer <= 0 and attack == "missiles":
		missile_attack()
		missiletimer = 1.5
	elif missiletimer <= 0 and attack == "homing":
		homing_attack()
		missiletimer = 1.5
	elif missiletimer <= 0 and attack == "orbit":
		orbiting_attack(orbit_speed,orbit_distance)
		missiletimer = 2.5
	$CanvasLayer/ProgressBar.value = health
	var direction = player.global_position-CENTER
	if direction.x <= 0:
		angle = atan(direction.y/direction.x)+PI/2 +PI
	else:
		angle = atan(direction.y/direction.x)+PI/2
	
func damage(num):
	health-= num
	hurt_sound.play2()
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
	spawnedmissiles.damage = missile_damage
	spawned_bullets.append(spawnedmissiles)
	get_tree().get_root().add_child(spawnedmissiles)
	await get_tree().create_timer(0.5).timeout
	attack_sound.play2()
	await get_tree().create_timer(0.1).timeout
	attack_sound.play2()
	await get_tree().create_timer(0.1).timeout
	attack_sound.play2()
	await get_tree().create_timer(0.1).timeout
	attack_sound.play2()
func homing_attack():
	var offset = rng.randf_range(0.25,1.0)*player.rotation_direction
	mlaunch.get_parent().rotation = angle+PI/2* offset
	var spawnedmissiles = homing.instantiate()
	spawnedmissiles.global_position = mlaunch.global_position
	spawnedmissiles.global_rotation = angle+PI/2 * offset
	spawnedmissiles.damage = homing_damage
	spawned_bullets.append(spawnedmissiles)
	attack_sound.play2()
	get_tree().get_root().add_child(spawnedmissiles)
func orbiting_attack(speed,target_radius):
	var offset = player.rotation_direction
	var locked_radius = player.radius
	var locked_angle = angle
	for i in range(8):
		mlaunch.get_parent().rotation = locked_angle+PI/2* offset
		var spawnedmissiles = orbit.instantiate()
		spawnedmissiles.global_position = mlaunch.global_position
		spawnedmissiles.global_rotation = locked_angle+PI/2 * offset
		spawnedmissiles.speed = speed
		spawnedmissiles.target_radius = locked_radius
		spawnedmissiles.damage = orbit_damage
		spawnedmissiles.r_direction = player.rotation_direction
		spawned_bullets.append(spawnedmissiles)
		attack_sound.play2()
		if stopped:
			break
		get_tree().get_root().add_child(spawnedmissiles)
		await get_tree().create_timer(0.3).timeout
	#var thing = object.instantiate()
	#thing.global_position = $BulletExitPoint.global_position
	#thing.rotation = $BulletExitPoint.global_rotation
#
	#.add_child(thing)
	
func lose():
	for i in spawned_bullets:
		if i != null:
			i.queue_free()
	stopped = true
	

func win():
	player.won = true
	stopped = true
	player.stopped = true
	death_sound.play()
	for i in death_particles:
		i.emitting=  true
	$Cloud.visible = false
	$Land.visible= false
	for i in spawned_bullets:
		if i != null:
			i.queue_free()
	$Rotation/Area2D/CollisionShape2D.disabled = false
	$CollisionShape2D.disabled = true
	mlaunch.get_parent().rotation = angle + PI/2
	portal_particles.emitting = true




