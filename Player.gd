extends CharacterBody2D
var relposition = Vector2(0,0)
@export var CENTER = Vector2(240,135)
@export var accel_factor = 20
@export var max_adjustment = 100
@export var decel_factor = 20
@export var health_tick = 0.2
@export var dash_accel = 10
@export var dash_decel = 10
@export var max_dash = 1.75
@export var base_speed = 1.2
@export var direction_change_speed = 1
@export var thrusters_limit = 0.5
@export var thrusters_cooldown = 0.5
@export var dash_particles: CPUParticles2D
@export var hurt_noise: AudioStreamPlayer2D
@export var death_noise: AudioStreamPlayer2D
@export var dash_noise: AudioStreamPlayer2D
@export var death_particles: CPUParticles2D
var stopped = true
var final_recalc = false
var impact_timer = 0
var switch_cooldown = 0
var dash_cooldown = 0.5
var dash_held_since_start = true
var cur_dash = 0
var state = "static"
var radius = 100
var theta = 0
var tangent = Vector2()
var adjustment = Vector2()
var health_timer = 0
var rotationdirection = 1
var lockedrotation = 1
var rotationlock = true
var good_rotation = 0
var recalculationtimer = 0.5
var velocity_factor = 1
var to_ccw = false
var changing_factor = 1
var changing_direction = false
var rotation_direction = 1
var dash_held = 0
var collided = false
var collision_normal = Vector2(0,0)
var collision_timer = 0
var collision_type = 0
var lost = false
var won = false
@export var max_health = 250
var health = 250
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	position = CENTER - Vector2(radius+50,0) 
	if Global.round == 2:
		position = CENTER - Vector2(radius,0)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	#print(str(position))
	print(str(radius))
	#print(str(changing_factor))
	pass
	if health <= 0 and !lost and !won:
		get_parent().lose()
		$SubViewport/Graphics.visible = false
		dash_particles.visible = false
		death_particles.global_position = global_position
		death_particles.emitting = true
		$Ports.die()
	$SubViewport/Graphics.position = Vector2(128,128)
	$TextureRect.position = Vector2(-128,-129)
	dash_cooldown -= delta
	switch_cooldown -= delta
	if Input.is_action_just_released("Switch") and switch_cooldown <= 0 and impact_timer <=0:
		changing_factor = -changing_factor
		switch_cooldown = 1
		dash_noise.play2()
		rotationdirection = abs(rotationdirection * abs(((TAU/(TAU*radius/velocity.length()))/rotationdirection)))*changing_factor
	#if Input.is_action_just_released("Switch") and switch_cooldown <= 0 and impact_timer <=0:
		#dash_noise.play2()
		#switch_cooldown = 1
		#changing_direction = true
		#if to_ccw:
			#to_ccw = false
			#rotation_direction = 1
		#else:
			#to_ccw = true
			#rotation_direction = -1
	#var exact = false
	#if changing_direction:
		#if to_ccw:
			#changing_factor -= direction_change_speed * delta*15
			#if changing_factor < -1 :
				#print("alreadyccw")
				#changing_factor = -1
				#exact = true
				#changing_direction = false
				#
		#if !to_ccw:
			#changing_factor += direction_change_speed * delta*15
			#if changing_factor > 1:
				#print("alreadycw")
				#changing_factor = 1
				#exact = true
				#changing_direction = false	 
	dash_particles.emitting = false
	if !Input.is_action_pressed("dash"):
		dash_held_since_start = false
	if Input.is_action_pressed("dash") and cur_dash <thrusters_limit and dash_cooldown <= 0 and abs(changing_factor) == 1 and !dash_held_since_start:
		dash_particles.emitting = true
		if !dash_noise.playing:
			dash_noise.playing = true
		#print("dash")
		cur_dash += delta
		dash_held += delta
		if velocity_factor < max_dash:
			velocity_factor += dash_accel *delta
			rotationdirection = rotationdirection * abs(((TAU/(TAU*radius/velocity.length()))/rotationdirection))
	elif cur_dash >= thrusters_limit:
		dash_cooldown = thrusters_cooldown
		cur_dash = 0
		velocity_factor = 1
	elif !Input.is_action_pressed("dash"):
		dash_cooldown = max(cur_dash,dash_cooldown)
		cur_dash = 0
		velocity_factor = 1
	else:
		dash_cooldown = max(cur_dash,dash_cooldown)
		cur_dash  =0
		
		dash_held = 0
		if velocity_factor > 1:
			final_recalc = false
			velocity_factor = (max(1, velocity_factor- dash_decel*delta))
			rotationdirection = rotationdirection * abs(((TAU/(TAU*radius/velocity.length()))/rotationdirection))
		if final_recalc == false:
			rotationdirection = rotationdirection * abs(((TAU/(TAU*radius/velocity.length()))/rotationdirection))
			final_recalc = true
	#print(str(dash_cooldown))
	health_timer -= delta
	$Ports.rotation+= rotationdirection*delta*rotation_direction
	$SubViewport/Graphics.rotation = $Ports.rotation
	recalculationtimer-=delta
	if recalculationtimer <= 0:
		
		recalculationtimer= 0.25
		if rotationlock:
			rotationdirection = abs(rotationdirection * abs(((TAU/(TAU*radius/velocity.length()))/rotationdirection)))*changing_factor
	#if rotationlock:
		#rotationdirection = rotationdirection * abs(((TAU/(TAU*radius/velocity.length()))/rotationdirection))
	#if relposition.x !=0:
		#theta = atan(relposition.y/relposition.x)
	#else:
		#if relposition.y > 0:
			#theta = PI/2
		#else:
			#theta = 3*PI/2
	#if relposition.x > 0:
		#theta = -theta

	$Label.text =str(radius)
	relposition = CENTER - global_position
	radius = relposition.length()
	tangent.y = -relposition.x
	tangent.x= relposition.y 
	velocity = tangent * (100/radius) * velocity_factor * base_speed*changing_factor
			#--------------------------------Collision detection-------------------------------------
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider() != null && collision.get_collider().is_in_group("planet"):
			damage(50)
			print("collision")
			collision_timer = 0.1
			impact_timer = 0.2
			collision_normal = collision.get_normal()*100
			if collision.get_collider().is_in_group("station"):
				collision_type = 1
			else:
				collision_type = 0
			#planet collision (needs juice)
	if Input.is_action_pressed("further") and changing_factor != 0 and radius <= 275:
		adjustment = adjustment - (relposition *delta * accel_factor)
		state = "moving_out"
		if adjustment.length() > max_adjustment:
			adjustment = adjustment * (max_adjustment/adjustment.length())
		rotationdirection = rotationdirection * abs(((TAU/(TAU*radius/velocity.length()))/rotationdirection))
	elif Input.is_action_pressed("closer")and changing_factor != 0:
		adjustment = adjustment + (relposition *delta * accel_factor)
		state = "moving_in"
		if adjustment.length() > max_adjustment:
			adjustment = adjustment * (max_adjustment/adjustment.length())
		rotationdirection = rotationdirection * abs(((TAU/(TAU*radius/velocity.length()))/rotationdirection))
	else:
		adjustment -= adjustment *delta *decel_factor
		pass
	if Input.is_action_pressed("cw"):
		rotationlock = false
		if rotation_direction == 1:
			rotationdirection += 10*delta
			rotationdirection = max(2,rotationdirection)
			rotationdirection = min(10, rotationdirection)
		else:
			rotationdirection -= 10*delta 
			rotationdirection = min(-2,rotationdirection)
			rotationdirection = max(-10, rotationdirection)
		
	elif Input.is_action_pressed("ccw"):
		rotationlock = false
		if rotation_direction == 1:
			rotationdirection -= 10*delta 
			rotationdirection = min(-2,rotationdirection)
			rotationdirection = max(-10, rotationdirection)
		else:
			rotationdirection += 10*delta
			rotationdirection = max(2,rotationdirection)
			rotationdirection = min(10, rotationdirection)
			
	else:
		if !rotationlock:
			rotationdirection = rotationdirection * abs(((TAU/(TAU*radius/velocity.length()))/rotationdirection))
			rotationlock = true
	
	collision_timer -= delta
	impact_timer -= delta
	velocity += adjustment
	if collision_timer >= 0 and collision_type == 1:
		velocity = collision_normal
	elif collision_timer >= 0 and collision_type == 0:
		velocity = -relposition
	move_and_slide()
func damage(num):
	if health_timer <= 0:
		health -= num
		health_timer = health_tick
		hurt_noise.play2()
		print("player_hit")
		#print(health)
func die():
	death_noise.play()
	
