extends StaticBody2D
@export var health = 1000
@export var radius = 60
@export var player: CharacterBody2D
@export var CENTER = Vector2(240,135)
@onready var missiles = preload("res://missileattack.tscn")
@onready var spread = preload("res://spreadbullet.tscn")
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
	missiletimer -= delta
	if missiletimer <= 0:
		missile_attack()
		missiletimer = 2
	$CanvasLayer/ProgressBar.value = health
	var direction = player.global_position-CENTER
	if direction.x <= 0:
		angle = atan(direction.y/direction.x)+PI/2 +PI
	else:
		angle = atan(direction.y/direction.x)+PI/2
	mlaunch.get_parent().rotation = angle
func damage(num):
	health-= num
	#Health bar stuff
func missile_attack():
	pass
	#var direction = player.global_position-CENTER
	#var ratio = radius/direction.length()
	#var launchpoint = direction *ratio
	var spawnedmissiles = missiles.instantiate()
	spawnedmissiles.global_position = mlaunch.global_position
	spawnedmissiles.global_rotation = angle
	get_tree().get_root().add_child(spawnedmissiles)
	
	
	#var thing = object.instantiate()
	#thing.global_position = $BulletExitPoint.global_position
	#thing.rotation = $BulletExitPoint.global_rotation
#
	#.add_child(thing)
	
