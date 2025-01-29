extends CharacterBody2D

var direction: Vector2
@export var speed:float= 1
@export var original_speed: float = 1
@export var damage = 12.5
@export var icon: Sprite2D
@export var particles: CPUParticles2D
@export var time = 3
@export var launch = false
@export var launched = false
@export var appear_time: float = 0
@export var player_bullet = true
@export var homing = false
@export var homing_time = 1
@export var collision_disabled = false
@export var override_scale = false
@export var realscale: Vector2
@export var persistent = false
var appear_stopwatch = 0
var damaged = false
var original_scale: Vector2
var scaled = false
var target = null
var target_rotation = 0
func _ready():
	
	if collision_disabled:
		$CollisionShape2D.disabled = true

	if override_scale:
		original_scale = realscale
	else:
		original_scale = icon.scale
	icon.scale = Vector2(0,0)
	#print(str($Line2D.points[1]))
	#print(str(to_global($Line2D.points[1])))
	direction = to_global($Line2D.points[1])-global_position
	$Line2D.queue_free()
	if icon:
		tree_exited.connect(icon.queue_free)
		Global.add_to_group.emit(icon, "pp")
	if particles:
		tree_exited.connect(particles.queue_free)
		Global.add_to_group.emit(particles, "pp")
func _physics_process(delta):

	if target  != null and homing:
		direction = target.global_position - global_position
		speed = original_speed * max(1.5,direction.length()/75)
		if direction.x <= 0:
			target_rotation = atan(direction.y/direction.x)+PI/2 +PI
			if icon != null:
				icon.rotation = target_rotation
		else:
			target_rotation= atan(direction.y/direction.x)+PI/2
			icon.rotation = target_rotation
	
	#if Input.is_key_pressed(KEY_0):
		#speed = 0.0
	#if Input.is_key_pressed(KEY_1):
		#speed = 1.0
	if appear_stopwatch < appear_time:
		if icon != null:
			icon.scale = original_scale*appear_stopwatch/appear_time
		scale = Vector2(1,1)*appear_stopwatch/appear_time
		appear_stopwatch += delta
	if appear_time == 0 and !scaled:
		icon.scale = original_scale
		scale = Vector2(1,1)
		scaled = true
	# Add the gravity.
	time -= delta
	if time <= 0:
		die()
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var thing = collision.get_collider()
		if damaged:
			return	
		if player_bullet:
			if thing != null:
				if thing.is_in_group("planet"):
					thing.damage(damage)
					#print("damaged" + str(i))
					damaged = true
					if !persistent: die()
				if thing.is_in_group("bullet"):
					thing.kill()
		if !player_bullet:
			if thing != null:
				if thing.is_in_group("player"):
					thing.damage(damage)
					damaged = true
					if !persistent: die()
	velocity = direction *speed
	if launch and !launched:
		velocity = Vector2(0,0)
	move_and_slide()
func die():
	queue_free()


func _on_area_2d_body_entered(thing):
	pass # Replace with function body.
	if player_bullet:
		if thing != null:
			if thing.is_in_group("planet"):
				thing.damage(damage)
				damaged = true
				if !persistent: die()
			if thing.is_in_group("bullet"):
				thing.die()
	if !player_bullet:
		if thing == null:
			print("null!")
		if thing != null:
			print(thing)
			if thing.is_in_group("player"):
				thing.damage(damage)
				#print("side")
				damaged = true
				if !persistent: die()
			if thing.is_in_group("station"):
				damaged = true
				if !persistent: die()

func _on_homing_area_body_entered(body):
	if body.is_in_group("player"):
		target = body
		
	pass # Replace with function body.


func _on_area_2d_area_entered(thing):
	pass # Replace with function body.
	if player_bullet:
		if thing != null:
			if thing.is_in_group("planet"):
				thing.damage(damage)
				damaged = true
				if !persistent: die()
			if thing.is_in_group("bullet"):
				thing.die()
	if !player_bullet:
		if thing == null:
			print("null!")
		if thing != null:
			print(thing)
			if thing.is_in_group("player"):
				thing.damage(damage)
				#print("side")
				damaged = true
				die()
			if thing.is_in_group("station"):
				damaged = true
				die()
