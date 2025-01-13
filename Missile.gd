extends CharacterBody2D

var direction: Vector2
var speed = 1
var damage = 10
var damaged = false
@export var explosionsize = 25
@export var radius = 1
@export var icon: Sprite2D
@export var player_bullet = true

func _ready():
	var originalshape = $Area2D/CollisionShape2D.shape
	var newshape = $Area2D/CollisionShape2D.shape.duplicate()
	$Area2D/CollisionShape2D.shape = newshape
	#print(str($Line2D.points[1]))
	#print(str(to_global($Line2D.points[1])))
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
		if thing != null:
			if damaged:
				return
			if thing.is_in_group("planet"):
				thing.damage(damage)
				explode()
			if thing.is_in_group("bullet"):
				thing.kill()
				explode()
	$Area2D/CollisionShape2D.shape.radius = radius
	velocity = direction *speed
	move_and_slide()
func explode():
	radius = explosionsize
	icon.visible= false
	$CollisionShape2D.disabled = true
	direction = Vector2(0,0)
	await get_tree().create_timer(0.5).timeout
	queue_free()
	pass
	
	


func _on_area_2d_area_entered(area):
	pass # Replace with function body.
	
func _on_area_2d_body_entered(body):
	pass # Replace with function body.
	if body.is_in_group("planet"):
		body.damage(damage)
	if body.is_in_group("bullet"):
		body.kill()
	


func _on_area_2d_2_body_entered(thing):
	if player_bullet:
		if thing != null:
			if thing.is_in_group("planet"):
				thing.damage(damage)
				damaged = true
				explode()
			if thing.is_in_group("bullet"):
				thing.die()
	if !player_bullet:
		if thing != null:
			if thing.is_in_group("player"):
				thing.damage(damage)
				#print("side")
				damaged = true
				explode()
	pass # Replace with function body.
