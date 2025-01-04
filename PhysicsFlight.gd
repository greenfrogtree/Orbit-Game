extends RigidBody2D

var centripetal = Vector2(0,0)
var radius =100
var velocity = 200
var theta = 0
var relposition = Vector2(0,0)
@export var CENTER = Vector2(240,135)
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	position = CENTER + Vector2(0, -radius)
	set_axis_velocity(Vector2(-velocity,0))
	Engine.time_scale = 0.2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_key_pressed(KEY_0):
		set_position(CENTER + Vector2(0, -radius))
		set_axis_velocity(Vector2(-velocity,0))

	if Input.is_key_pressed(KEY_9):
		Engine.time_scale = 0
	if Input.is_key_pressed(KEY_8):
		Engine.time_scale = 0.2
		
		
	relposition = global_position-CENTER
	radius = relposition.length()
	velocity = linear_velocity.length()
	
	$Label.text = str(radius)
	centripetal = Vector2((mass*pow(velocity,2)*cos(theta))/radius, (mass*pow(velocity,2)*sin(theta))/radius)
	if relposition.x >0:
		centripetal.x = -centripetal.x
	if Input.is_key_pressed(KEY_W):
		centripetal= centripetal/4
	if Input.is_key_pressed(KEY_S):
		centripetal = centripetal*4
	self.apply_force(centripetal,global_position)
	#self.apply_force(tangential/2, global_position)


