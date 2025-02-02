extends StaticBody2D
@export var health = 1700
@export var radius = 75
@export var player: CharacterBody2D
@export var CENTER = Vector2(240,135)
@onready var missiles = preload("res://missileattack.tscn")
@onready var homing = preload("res://homingbullet.tscn")
@onready var spread = preload("res://spreadbullet.tscn")
@onready var orbit = preload("res://orbitingbullet.tscn")
@onready var spreadshot = preload("res://AsteroidSpray.tscn")
@onready var ringshot = preload("res://ringbullets.tscn")
@onready var ufo = preload("res://ufo.tscn")
@export var radiation_gap = 30
@onready var stations = [$SpaceStation, $SpaceStation2, $SpaceStation3, $SpaceStation4]
@export var sandstorm_damage = 30
@export var sand_bullet_damage = 30
@export var sandstorm_particles: CPUParticles2D
@export var hurt_sound: AudioStreamPlayer2D
@export var death_sound: AudioStreamPlayer2D
@export var attack_sound: AudioStreamPlayer2D
@export var portal_particles: CPUParticles2D
@export var death_particles: Array[CPUParticles2D]
var spawned_bullets = []
var rng = RandomNumberGenerator.new()
var in_sandstorm= false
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
var stopped = true
@onready var mlaunch = $Rotation/MissileLaunchPoint
var angle = 0
var storm_growing = false
var storm_shrinking = false
var stormbig = false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	
	$CanvasLayer/ProgressBar.max_value = health
	$CanvasLayer/ProgressBar.value = health
	
	mlaunch.get_parent().global_position = CENTER
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	elapsed_time += delta
	$Land.material.set_shader_parameter("time", elapsed_time *$Land.material.get_shader_parameter("time_speed")*10)
	if stopped:
		return
	if health <= 0:
		win()
	if in_sandstorm:
		player.damage(sandstorm_damage)
	radiation_timer -= delta
	if radiation_active:
		if radiation_timer <=0:
			radiation_active = false
			$Radiation.enabled = false
			$Radiation/RayCast2D.enabled = false
			$Radiation.visible = false
		$Radiation.rotation += TAU/4 *delta * radiation_speed
	pass
	attack_timer -= delta
	if attack_timer <= 0:
		var random = rng.randi_range(0,4)
		#print("reroll:" +str(random))
		if random == 0:
			attack= "ufo"
			attack_timer = 2
		elif random == 1:
			attack = "ring"
			attack_timer = 2
		elif random == 2:
			attack ="ring_combo"
			attack_timer = 5
		elif random == 3:
			attack = "ufo_combo"
			attack_timer = 6
		elif random == 4:
			if !stormbig:
				attack = "sandstorm"
				attack_timer = 2

	
	
	missiletimer -= delta
	if missiletimer <= 0 and attack == "ufo":
		ufo_attack()
		missiletimer = 2
	elif missiletimer <= 0 and attack == "ring":
		ring_shot()
		missiletimer = 2
	elif missiletimer <= 0 and attack == "ring_combo":
		ring_combo()
		missiletimer = 5
	elif missiletimer <= 0 and attack == "ufo_combo":
		ufo_combo()
		missiletimer = 6
	elif missiletimer <= 0 and attack == "sandstorm" and !stormbig:
		sandstorm()
		missiletimer = 2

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
	get_tree().get_root().add_child(spawnedmissiles)
func ufo_attack():
	var offset= PI/2 *player.rotation_direction
	var spawnedufo = ufo.instantiate()
	if stopped:
		return
	spawnedufo.global_position = global_position
	spawnedufo.rotation = angle+PI/2 * offset
	spawnedufo.player = player
	spawnedufo.radius = radius
	spawned_bullets.append(spawnedufo)
	get_tree().get_root().add_child(spawnedufo)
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
func ring_shot():
	var spawnedmissiles = ringshot.instantiate()
	if stopped:
		return
	spawnedmissiles.global_position = CENTER
	spawned_bullets.append(spawnedmissiles)
	for i in spawnedmissiles.get_children():
		i.damage = sand_bullet_damage
	#spawnedmissiles.global_rotation = angle+PI/2 * offset
	get_tree().get_root().add_child(spawnedmissiles)
	await get_tree().create_timer(2).timeout
	attack_sound.play2()
func ring_combo():
	ring_shot()
	await get_tree().create_timer(1.5).timeout
	ring_shot()
	await get_tree().create_timer(1.5).timeout
	ring_shot()
func ufo_combo():
	for i in range(5):
		ufo_attack()
		await get_tree().create_timer(1).timeout
func sandstorm():
	pass
	var spawnedmissiles = ringshot.instantiate()
	spawnedmissiles.global_position = CENTER
	spawned_bullets.append(spawnedmissiles)
	#spawnedmissiles.global_rotation = angle+PI/2 * offset
	get_tree().get_root().add_child(spawnedmissiles)
	await get_tree().create_timer(0.2).timeout
	spawnedmissiles = ringshot.instantiate()
	spawnedmissiles.global_position = CENTER
	spawned_bullets.append(spawnedmissiles)
	spawnedmissiles.rotation = PI/16
	#spawnedmissiles.global_rotation = angle+PI/2 * offset
	get_tree().get_root().add_child(spawnedmissiles)
	await get_tree().create_timer(0.2).timeout
	spawnedmissiles = ringshot.instantiate()
	spawnedmissiles.global_position = CENTER
	spawned_bullets.append(spawnedmissiles)
	spawnedmissiles.rotation = PI/8
	#spawnedmissiles.global_rotation = angle+PI/2 * offset
	get_tree().get_root().add_child(spawnedmissiles)
	await get_tree().create_timer(1.6).timeout
	attack_sound.play2()
	await get_tree().create_timer(0.2).timeout
	attack_sound.play2()
	await get_tree().create_timer(0.2).timeout
	attack_sound.play2()
func win():
	player.won = true
	stopped = true
	death_sound.play2()
	for i in spawned_bullets:
		if i != null:
			i.queue_free()
	$Rotation/Area2D/CollisionShape2D.disabled = false
	$Area2D2/CollisionShape2D.disabled = true
	mlaunch.get_parent().rotation = angle + PI/2
	for i in death_particles:
		i.emitting = true
	$CollisionShape2D.disabled = true
	$Land.visible = false
	portal_particles.emitting = true
	sandstorm_particles.visible = false
	$Area2D2.visible = false
func _on_area_2d_2_body_entered(body):
	pass # Replace with function body.
	if body.is_in_group("player"):
		in_sandstorm = true

func _on_area_2d_2_body_exited(body):
	pass # Replace with function body.
	if body.is_in_group("player"):
		in_sandstorm = false
func lose():
	for i in spawned_bullets:
		if i != null:
			i.queue_free()
	stopped = true
	
