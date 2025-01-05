extends CharacterBody2D

var direction: Vector2
var speed = 2


func _ready():
	print(str($Line2D.points[1]))
	print(str(to_global($Line2D.points[1])))
	direction = to_global($Line2D.points[1])-global_position
	$Line2D.queue_free()
func _physics_process(delta):
	# Add the gravity.
	
	
	velocity = direction *speed
	move_and_slide()
