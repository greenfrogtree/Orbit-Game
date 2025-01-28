extends CharacterBody2D

var direction: Vector2
@export var speed:float= 1
@export var original_speed: float = 1
@export var damage = 12.5
@export var icon: Sprite2D
@export var time = 3
@export var launch = false
@export var launched = false
@export var appear_time: float = 0
@export var player_bullet = true
@export var homing = false
@export var homing_time = 1
@export var target_radius_true = false
@export var target_radius = 100
var radius = Vector2(0,0)
var CENTER = Vector2(240,135)
@export var r_direction = 1
@export var planet_radius = 75
@export var target_distance = 150
var relposition
var tangent= Vector2(0,0)

var appear_stopwatch = 0
var damaged = false
var original_scale: Vector2
var scaled = false
var target = null
var target_rotation = 0
func _ready():
	original_scale = icon.scale
	icon.scale = Vector2(0,0)
	#print(str($Line2D.points[1]))
	#print(str(to_global($Line2D.points[1])))
	direction = to_global($Line2D.points[1])-global_position
	$Line2D.queue_free()
	if icon:
		tree_exited.connect(icon.queue_free)
		Global.add_to_group.emit(icon, "pp")
	
func _physics_process(delta):

	
	if Input.is_key_pressed(KEY_0):
		speed = 0.0
	if Input.is_key_pressed(KEY_1):
		speed = 1.0
	if appear_stopwatch < appear_time:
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
					die()
				if thing.is_in_group("bullet"):
					thing.kill()
		if !player_bullet:
			if thing != null:
				if thing.is_in_group("player"):
					thing.damage(damage)
					damaged = true
					die()
	relposition = CENTER - global_position
	#print(str(global_position))
	radius = relposition.length()
	tangent.y = -relposition.x
	tangent.x= relposition.y 
	velocity = r_direction*tangent * (speed*100/radius)
	#print(str(radius))
	if target_radius_true and radius < target_radius:
		velocity += speed * -1* relposition
	if !target_radius_true:
		velocity -= speed*relposition/10
	if launch and !launched:
		velocity = Vector2(0,0)
	move_and_slide()
func die():
	#print("orbit dead")
	queue_free()


func _on_area_2d_body_entered(thing):
	pass # Replace with function body.
	if player_bullet:
		if thing != null:
			if thing.is_in_group("planet"):
				thing.damage(damage)
				damaged = true
				die()
			if thing.is_in_group("bullet"):
				thing.kill()
	if !player_bullet:
		if thing != null:
			if thing.is_in_group("player"):
				thing.damage(damage)
				print("side")
				damaged = true
				die()


func _on_homing_area_body_entered(body):
	if body.is_in_group("player"):
		target = body
		
	pass # Replace with function body.
