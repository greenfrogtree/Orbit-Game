extends CharacterBody2D

var direction: Vector2
var speed = 2
var damage = 25
@export var icon: Sprite2D
func _ready():
	print(str($Line2D.points[1]))
	print(str(to_global($Line2D.points[1])))
	direction = to_global($Line2D.points[1])-global_position
	$Line2D.queue_free()
	if icon:
		tree_exited.connect(icon.queue_free)
		Global.add_to_group.emit(icon, "pp")
	
func _physics_process(delta):
	# Add the gravity.
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var thing = collision.get_collider()
		if thing.is_in_group("planet"):
			thing.damage(damage)
			queue_free()
		if thing.is_in_group("bullet"):
			thing.kill()
	
	velocity = direction *speed
	move_and_slide()
