extends StaticBody2D
@export var health = 1000
@export var radius = 75
@export var player: CharacterBody2D
@export var CENTER = Vector2(240,135)
@onready var missiles = preload("res://missileattack.tscn")
@onready var homing = preload("res://homingbullet.tscn")
@onready var spread = preload("res://spreadbullet.tscn")
var rng = RandomNumberGenerator.new()
var elapsed_time= 0
var missiletimer = 1
@onready var mlaunch = $Rotation/MissileLaunchPoint
var angle = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	$CanvasLayer/ProgressBar.max_value = health
	$CanvasLayer/ProgressBar.value = health
	
	mlaunch.get_parent().global_position = CENTER

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	elapsed_time += delta
	$Land.material.set_shader_parameter("time", elapsed_time *$Land.material.get_shader_parameter("time_speed")*2)
	missiletimer -= delta
	if missiletimer <= 0:
		homing_attack()
		missiletimer = 2
	$CanvasLayer/ProgressBar.value = health
	var direction = player.global_position-CENTER
	if direction.x <= 0:
		angle = atan(direction.y/direction.x)+PI/2 +PI
	else:
		angle = atan(direction.y/direction.x)+PI/2
	
func damage(num):
	health-= num
	#Health bar stuff
func missile_attack():
	pass
	#var direction = player.global_position-CENTER
	#var ratio = radius/direction.length()
	#var launchpoint = direction *ratio
	var offset = rng.randf_range(0.25,2.0)
	mlaunch.get_parent().rotation = angle+PI/2* offset
	var spawnedmissiles = missiles.instantiate()
	spawnedmissiles.global_position = mlaunch.global_position
	spawnedmissiles.global_rotation = angle+PI/2 * offset
	get_tree().get_root().add_child(spawnedmissiles)
func homing_attack():
	var offset = rng.randf_range(0.25,1.0)
	mlaunch.get_parent().rotation = angle+PI/2* offset
	var spawnedmissiles = homing.instantiate()
	spawnedmissiles.global_position = mlaunch.global_position
	spawnedmissiles.global_rotation = angle+PI/2 * offset
	get_tree().get_root().add_child(spawnedmissiles)
	
	#var thing = object.instantiate()
	#thing.global_position = $BulletExitPoint.global_position
	#thing.rotation = $BulletExitPoint.global_rotation
#
	#.add_child(thing)
	
