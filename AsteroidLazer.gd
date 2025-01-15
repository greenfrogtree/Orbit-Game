extends RayCast2D
var on = false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	await get_tree().create_timer(1).timeout


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	#if on:
		#$CPUParticles2D.position = points[0]
		#$CPUParticles2D2.position = points[1]
	#else:
		#$CPUParticles2D.position = points[0]
		#$CPUParticles2D2.position = points[1]
func start():
	if $Lazer/CPUParticles2D != null:
		$Lazer/CPUParticles2D.emitting = true
		$Lazer/CPUParticles2D2.emitting = true
		$Lazer.visible = true
	#$CPUParticles2D.position = points[0]
	#$CPUParticles2D2.position = points[1]
	on = true
	
func end():
	visible = false
	$Lazer/CPUParticles2D.emitting = false
	$Lazer/CPUParticles2D2.emitting = false
	on =false
