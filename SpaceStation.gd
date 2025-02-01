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
@export var damageamount = 5
@export var damage_tick = 0.1
@export var seed:float = 1
@onready var lazerlist = [$RayCast2D, $RayCast2D2, $RayCast2D3, $RayCast2D4]
var player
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
var won = false
@export var health = 100
@export var num = 0
var elapsed_time = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	$SubViewport/Graphics/Moon2.material.set_shader_parameter("seed", seed)
	match num:
		0:
			global_position = CENTER - Vector2(radius,0)
		1:
			global_position = CENTER - Vector2(0,radius)
		2:
			global_position = CENTER + Vector2(radius,0)
		3:
			global_position = CENTER + Vector2(0, radius)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	#print(str(self))
	elapsed_time += delta
	$SubViewport/Graphics/Moon.material.set_shader_parameter("time", elapsed_time *$SubViewport/Graphics/Moon.material.get_shader_parameter("time_speed")*12)
	$SubViewport/Graphics/Moon2.material.set_shader_parameter("time", elapsed_time *$SubViewport/Graphics/Moon2.material.get_shader_parameter("time_speed")*12)
	pass
	if player and damage_tick <= 0:
		player.damage(damageamount)
		print("asteroid")
		damage_tick = 0.1
	damage_tick -= delta
	relposition = CENTER - global_position
	radius = relposition.length()
	tangent.y = -relposition.x
	tangent.x= relposition.y 
	velocity = tangent * (100/radius) * base_speed
	#print(str(abs(radius-target_radius)))
	if abs(radius-target_radius) >= 1:
		if radius-target_radius >= 0:
			velocity += relposition*delta*10
		elif radius-target_radius <= 0:
			velocity -= relposition* delta*10
			#--------------------------------Collision detection-------------------------------------

	velocity += adjustment
	move_and_slide()
func damage(num):
	get_parent().damage(num)
		#print(health)



func _on_area_2d_body_entered(body):
	if won: 
		return
	if body != null and body.is_in_group("player"):
		player = body
		player.base_speed/=4
	pass # Replace with function body.


func _on_area_2d_body_exited(body):
	pass # Replace with function body.
	if won:
		return
	if body == player:
		body.base_speed*= 4
		player = null
func lazers():
	for i in lazerlist:
		i.enabled = true
		i.start()
func lazers_end():
	for i in lazerlist:
		i.end()

