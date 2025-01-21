extends Node2D
var started = false

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	$Area2D2/CollisionShape2D.scale = Vector2(0,0)
	await get_tree().create_timer(1).timeout
	$Area2D2/CPUParticles2D.emitting = true
	started = true
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	if started and $Area2D2/CollisionShape2D.scale <= Vector2(1,1):
		$Area2D2/CollisionShape2D.scale += Vector2(1,1)*delta/16
