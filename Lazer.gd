extends Line2D
var on = false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	if on:
		$CPUParticles2D.position = points[0]
		$CPUParticles2D2.position = points[1]
	else:
		points[1] = points[0]
		$CPUParticles2D.position = points[0]
		$CPUParticles2D2.position = points[1]
func start():
	$CPUParticles2D.emitting = true
	$CPUParticles2D2.emitting = true
	$CPUParticles2D.position = points[0]
	$CPUParticles2D2.position = points[1]
	on = true
	
func end():
	$CPUParticles2D.emitting = false
	$CPUParticles2D2.emitting = false
	on =false
