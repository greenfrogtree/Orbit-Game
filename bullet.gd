extends CharacterBody2D

var direction: Vector2
@export var speed = 1
@export var damage = 12.5
@export var icon: Sprite2D
@export var time = 3
@export var launch = false
@export var launched = false
@export var appear_time = 0
@export var player_bullet = true
var appear_stopwatch = 0
var damaged = false
func _ready():
	
	print(str($Line2D.points[1]))
	print(str(to_global($Line2D.points[1])))
	direction = to_global($Line2D.points[1])-global_position
	$Line2D.queue_free()
	if icon:
		tree_exited.connect(icon.queue_free)
		Global.add_to_group.emit(icon, "pp")
	
func _physics_process(delta):
	if appear_stopwatch < appear_time:
		scale = Vector2(1,1)*appear_stopwatch/appear_time
		appear_stopwatch += delta
		
		return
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
			if thing.is_in_group("planet"):
				thing.damage(damage)
				print("damaged" + str(i))
				damaged = true
				die()
			if thing.is_in_group("bullet"):
				thing.kill()
		if !player_bullet:
			if thing.is_in_group("player"):
				thing.damage(damage)
				damaged = true
				die()
	velocity = direction *speed
	if launch and !launched:
		velocity = Vector2(0,0)
	move_and_slide()
func die():
	queue_free()
