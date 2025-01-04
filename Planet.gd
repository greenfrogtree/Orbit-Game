extends CharacterBody2D
var relposition = Vector2(0,0)
@export var CENTER = Vector2(240,135)
var radius = 100
var theta = 0
var tangent = Vector2()
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	position = CENTER - Vector2(radius,0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	#if relposition.x !=0:
		#theta = atan(relposition.y/relposition.x)
	#else:
		#if relposition.y > 0:
			#theta = PI/2
		#else:
			#theta = 3*PI/2
	#if relposition.x > 0:
		#theta = -theta
	#$Label.text =str(theta)
	
	relposition = CENTER - global_position
	tangent.y = -relposition.x
	tangent.x= relposition.y 
	velocity = tangent
	if Input.is_action_pressed("further"):
		velocity -= relposition
	if Input.is_action_pressed("closer"):
		velocity += relposition
	
	move_and_slide()
