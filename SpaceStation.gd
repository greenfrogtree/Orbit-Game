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
@export var target_radius = 150
var dash_cooldown = 0
var cur_dash = 0
var state = "static"
var radius = target_radius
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
@export var health = 100

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	global_position = CENTER - Vector2(radius,0)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	pass

	relposition = CENTER - global_position
	radius = relposition.length()
	tangent.y = -relposition.x
	tangent.x= relposition.y 
	velocity = tangent * (100/radius) * base_speed
	print(str(abs(radius-target_radius)))
	if abs(radius-target_radius) >= 1:
		velocity += relposition
			#--------------------------------Collision detection-------------------------------------

	velocity += adjustment
	move_and_slide()
func damage(num):
	if health_timer <= 0:
		health -= num
		health_timer = health_tick
		#print(health)

