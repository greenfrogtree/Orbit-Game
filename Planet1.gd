extends StaticBody2D
@export var health = 1000
@export var radius = 60
@export var player: CharacterBody2D
@export var CENTER = Vector2(240,135)
@onready var missiles = preload("res://missileattack.gd")
var missiletimer = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	$CanvasLayer/ProgressBar.max_value = health
	$CanvasLayer/ProgressBar.value = health
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	missiletimer -= delta
	if missiletimer <= 0:
		missile_attack()
		missiletimer = 2
	$CanvasLayer/ProgressBar.value = health
func damage(num):
	health-= num
	#Health bar stuff
func missile_attack():
	pass
	var direction = CENTER - player.global_position
	var ratio = radius/direction.length()
	var launchpoint = direction *ratio
	var spawnedmissiles = missiles.instantiate()
	spawnedmissiles.position = launchpoint
	spawnedmissiles.rotation = atan(direction.y/direction.x)
