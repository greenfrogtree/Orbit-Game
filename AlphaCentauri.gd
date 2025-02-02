extends StaticBody2D
@export var health = 2500
@export var radius = 75
@export var player: CharacterBody2D
@export var CENTER = Vector2(240,135)
@onready var missiles = preload("res://missileattack.tscn")
@onready var homing = preload("res://homingbullet.tscn")
@onready var spread = preload("res://spreadbullet.tscn")
@onready var orbit = preload("res://orbitingbullet.tscn")
@onready var spiral = preload("res://sunorbitbullet.tscn")
@onready var spreadshot = preload("res://AsteroidSpray.tscn")
@onready var ringshot = preload("res://ringbullets.tscn")
@onready var flare_bullet = preload("res://solarflare.tscn")
@onready var fireball = preload("res://fireball.tscn")
@onready var ufo = preload("res://ufo.tscn")
@export var hurt_sound: AudioStreamPlayer2D
@export var death_sound: AudioStreamPlayer2D
@export var attack_sound: AudioStreamPlayer2D
@export var attack_2: AudioStreamPlayer2D
@export var radiation_gap = 30
@export var radiation_damage = 50
@export var fireball_damage = 50
@export var bullet_damage = 20
@onready var stations = [$SpaceStation, $SpaceStation2, $SpaceStation3, $SpaceStation4]
@export var sandstorm_damage = 30
@export var sandstorm_particles: CPUParticles2D
@export var fire_particles1: CPUParticles2D
@export var fire_particles2: CPUParticles2D
@export var portal_particles: CPUParticles2D
@export var death_particles: Array[CPUParticles2D]
var spawned_bullets = []
var rng = RandomNumberGenerator.new()
var in_sandstorm= false
var elapsed_time= 0
var missiletimer = 1
var stopped = true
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
	$Star.material.set_shader_parameter("time", elapsed_time *$Star.material.get_shader_parameter("time_speed")*10)
	$Blobs.material.set_shader_parameter("time", elapsed_time *$Blobs.material.get_shader_parameter("time_speed")*100)
	$Flares.material.set_shader_parameter("time", elapsed_time *$Flares.material.get_shader_parameter("time_speed")*10)
	if stopped:
		return
	print($Radiation)
	if health <= 0:
		win()
	if stopped:
		return
	if $Radiation.is_colliding() and $Radiation.get_collider().is_in_group("player"):
		$Radiation.get_collider().damage(radiation_damage)
	if $Radiation2.is_colliding() and $Radiation2.get_collider().is_in_group("player"):
		$Radiation2.get_collider().damage(radiation_damage)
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
		#(-2,6)
		var random = rng.randi_range(-2,6)
		#print("reroll:" +str(random))
		if random <= 0:
			attack= "solarflare"
			attack_timer = 2
		elif random == 1:
			attack = "pinball"
			attack_timer = 10
		elif random == 2:
			attack ="spiral"
			attack_timer = 4
		elif random == 3:
			attack = "fireball"
			attack_timer = 6
		elif random >=4:
			if !stormbig:
				attack = "flare_combo"
				attack_timer = 5

	
	
	missiletimer -= delta
	if missiletimer <= 0 and attack == "solarflare":
		flare_attack()
		missiletimer = 2
	elif missiletimer <= 0 and attack == "pinball":
		pinball()
		missiletimer = 10
	elif missiletimer <= 0 and attack == "spiral":
		spiral_combo(3)
		missiletimer = 1
	elif missiletimer <= 0 and attack == "fireball":
		fireballshot()
		missiletimer = 6
	elif missiletimer <= 0 and attack == "flare_combo":
		flare_combo()
		missiletimer = 5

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
	spawnedufo.global_position = global_position
	spawnedufo.rotation = angle+PI/2 * offset
	spawnedufo.player = player
	spawnedufo.radius = radius
	get_tree().get_root().add_child(spawnedufo)
func homing_attack():
	var offset = rng.randf_range(0.25,1.0)*player.rotation_direction
	mlaunch.get_parent().rotation = angle+PI/2* offset
	var spawnedmissiles = homing.instantiate()
	spawnedmissiles.global_position = mlaunch.global_position
	spawnedmissiles.global_rotation = angle+PI/2 * offset
	get_tree().get_root().add_child(spawnedmissiles)
func orbiting_attack(speed,target_radius):
	if stopped:
		return
	var offset = player.rotation_direction
	mlaunch.get_parent().rotation = angle+PI/4* offset
	var spawnedmissiles = spiral.instantiate()
	spawnedmissiles.global_position = mlaunch.global_position
	spawnedmissiles.global_rotation = angle+PI/4 * offset
	spawnedmissiles.damage = bullet_damage
	spawnedmissiles.speed = speed
	spawnedmissiles.target_radius_true = true
	spawnedmissiles.target_radius = target_radius
	spawned_bullets.append(spawnedmissiles)
	attack_sound.play2()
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
	spawnedmissiles.global_position = CENTER
	#spawnedmissiles.global_rotation = angle+PI/2 * offset
	get_tree().get_root().add_child(spawnedmissiles)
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
	#spawnedmissiles.global_rotation = angle+PI/2 * offset
	get_tree().get_root().add_child(spawnedmissiles)
	await get_tree().create_timer(0.2).timeout
	spawnedmissiles = ringshot.instantiate()
	spawnedmissiles.global_position = CENTER
	spawnedmissiles.rotation = PI/16
	#spawnedmissiles.global_rotation = angle+PI/2 * offset
	get_tree().get_root().add_child(spawnedmissiles)
	await get_tree().create_timer(0.2).timeout
	spawnedmissiles = ringshot.instantiate()
	spawnedmissiles.global_position = CENTER
	spawnedmissiles.rotation = PI/8
	#spawnedmissiles.global_rotation = angle+PI/2 * offset
	get_tree().get_root().add_child(spawnedmissiles)
func flare_attack():
	print("flareattack")
	var original_angle = angle
	for i in range(10):
		if i not in [4,5,6]:
			if stopped:return
			var offset = i*player.rotation_direction*PI/10
			mlaunch.get_parent().rotation = original_angle+ offset
			var spawnedmissiles = flare_bullet.instantiate()
			spawnedmissiles.global_position = mlaunch.global_position
			spawnedmissiles.damage = bullet_damage
			spawnedmissiles.global_rotation = original_angle+ offset
			spawned_bullets.append(spawnedmissiles)
			get_tree().get_root().add_child(spawnedmissiles)
			await get_tree().create_timer(0.2).timeout
func pinball():
	$Radiation.visible = true
	fire_particles1.visible = true
	fire_particles2.visible = true
	fire_particles1.emitting = true
	fire_particles2.emitting = true
	attack_2.play()
	$Radiation.enabled = true
	$Radiation2.visible = true
	$Radiation2.enabled = true
	$Radiation.rotation = angle- PI/4
	$Radiation2.rotation = angle+PI/4
	orbiting_attack(2, 100)
	orbiting_attack(2, 150)
	await get_tree().create_timer(0.5).timeout
	orbiting_attack(2, 150)
	orbiting_attack(2, 100)
	await get_tree().create_timer(0.5).timeout
	orbiting_attack(2, 200)
	orbiting_attack(2,150)
	await get_tree().create_timer(0.5).timeout
	orbiting_attack(2, 200)
	orbiting_attack(2, 100)
	await get_tree().create_timer(0.5).timeout
	orbiting_attack(2, 150)
	orbiting_attack(2,100)
	await get_tree().create_timer(8).timeout
	$Radiation.visible = false
	$Radiation.enabled = false
	$Radiation2.visible = false
	$Radiation2.enabled = false
	fire_particles1.emitting = false
	fire_particles2.emitting = false
	
func spiral_attack(speed):
	if stopped:
		return
	var offset = player.rotation_direction
	mlaunch.get_parent().rotation = angle+PI/2* offset
	var spawnedmissiles = spiral.instantiate()
	spawnedmissiles.global_position = mlaunch.global_position
	spawnedmissiles.global_rotation = angle+PI/2 * offset
	spawnedmissiles.r_direction = -player.rotation_direction
	spawnedmissiles.speed = speed
	spawnedmissiles.damage = bullet_damage
	spawned_bullets.append(spawnedmissiles)
	attack_sound.play2()
	get_tree().get_root().add_child(spawnedmissiles)
func spiral_combo(num):
	var rand = rng. randf_range(1.5,3)
	for i in range(num):
		spiral_attack(rand)
		await get_tree().create_timer(0.2).timeout
func _on_area_2d_2_body_exited(body):
	pass # Replace with function body.
	if body.is_in_group("player"):
		in_sandstorm = false
func fireballshot():
	var offset = rng.randf_range(0.25,0.5)*player.rotation_direction
	mlaunch.get_parent().rotation = angle+PI/2* offset
	var spawnedmissiles = fireball.instantiate()
	spawnedmissiles.global_position = mlaunch.global_position
	spawnedmissiles.global_rotation = angle+PI/2 * offset
	spawnedmissiles.damage = fireball_damage
	spawned_bullets.append(spawnedmissiles)
	get_tree().get_root().add_child(spawnedmissiles)	
	await get_tree().create_timer(1).timeout
	if spawnedmissiles!= null:
		spawnedmissiles.launched = true
	attack_2.play()
func flare_combo():
	for i in range(3):
		flare_attack()
		await get_tree().create_timer(1.5).timeout
func win():
	stopped = true
	player.won  = true
	death_sound.play()
	$CollisionShape2D.disabled = true
	$Blobs.visible= false
	$Star.visible = false
	$Flares.visible = false
	for i in death_particles:
		i.emitting = true
	#$Radiation.visible =false
	#$Radiation2.visible = false
	#$Radiation.queue_free()
	#$Radiation2.queue_free()
	for i in spawned_bullets:
		if i!= null:
			i.queue_free()
	$Rotation/Area2D/CollisionShape2D.disabled = false
	mlaunch.get_parent().rotation = angle + PI/2
	portal_particles.emitting = true
	#win stuff
func lose():
	for i in spawned_bullets:
		if i != null:
			i.queue_free()
	stopped = true
