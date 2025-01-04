extends CharacterBody2D
var relposition = Vector2(0,0)
@export var CENTER = Vector2(240,135)
@export var accel_factor = 1
@export var max_adjustment = 20
@export var decel_factor = 0.5
var state = "static"
var radius = 100
var theta = 0
var tangent = Vector2()
var adjustment = Vector2()
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	position = CENTER - Vector2(radius,0)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	pass
	$SubViewport/Moon.rotation += 2*delta
	#if relposition.x !=0:
		#theta = atan(relposition.y/relposition.x)
	#else:
		#if relposition.y > 0:
			#theta = PI/2
		#else:
			#theta = 3*PI/2
	#if relposition.x > 0:
		#theta = -theta
	#$Label.text =str()
	relposition = CENTER - global_position
	radius = relposition.length()
	tangent.y = -relposition.x
	tangent.x= relposition.y 
	velocity = tangent * max(0,(2-radius/100))
	
	if Input.is_action_pressed("further"):
		adjustment = adjustment - (relposition *delta * accel_factor)
		state = "moving_out"
		if adjustment.length() > max_adjustment:
			adjustment = adjustment * (max_adjustment/adjustment.length())
	elif Input.is_action_pressed("closer"):
		adjustment = adjustment + (relposition *delta * accel_factor)
		state = "moving_in"
		if adjustment.length() > max_adjustment:
			adjustment = adjustment * (max_adjustment/adjustment.length())
	else:
		adjustment -= adjustment *delta *decel_factor
		pass
	velocity += adjustment
	move_and_slide()
