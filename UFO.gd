extends Node2D
var player
@export var trigger_timer:float = 1
@export var active_time = 2.5
@export var lazer: Line2D
@export var icon: Sprite2D
@export var particles2: CPUParticles2D
@export var activated = false
@export var appear_noise: AudioStreamPlayer2D
var disappear_timer = 0
var radius = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	$Spawn.play2()
	if lazer:
		tree_exited.connect(lazer.queue_free)
		Global.add_to_group.emit(lazer, "pp")
	if icon:
		tree_exited.connect(icon.queue_free)
		Global.add_to_group.emit(icon, "pp")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	pass
	trigger_timer -= delta
	if trigger_timer<= 0 and !activated:
		$Node2D/RayCast2D.start()
		activated = true
	if activated:
		active_time -= delta
		if active_time <= 0:
			$Node2D/RayCast2D.end()
	if player != null and active_time >= 0:
		$Node2D.position = $Node2D.position.lerp(Vector2(0, -player.radius-50), 0.5)
		$Node2D/RayCast2D.target_position = -$Node2D.position
		particles2.position = -$Node2D.position -Vector2(0,radius)- Vector2(0,-10)
		lazer.points[1] = -$Node2D.position -Vector2(0,radius) -Vector2(0,-10)
	elif active_time <=0:
		$Node2D.position = $Node2D.position.lerp(Vector2(0, -3*player.radius), 0.05)
		disappear_timer+=delta
		if disappear_timer >= 0.5:
			queue_free()
	
