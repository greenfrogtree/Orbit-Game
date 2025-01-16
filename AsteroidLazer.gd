extends RayCast2D
var on = false
@export var lazer: Line2D
@export var particles: CPUParticles2D
@export var particles2: CPUParticles2D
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
	await blink(3)
	if lazer != null:
		particles.emitting = true
		particles2.emitting = true
		lazer.visible = true
	#$CPUParticles2D.position = points[0]
	#$CPUParticles2D2.position = points[1]
	on = true
	
func end():
	lazer.visible = false
	particles.emitting = false
	particles2.emitting = false
	on =false
func blink(num):
	for i in range(num):
		lazer.visible = true
		await get_tree().create_timer(0.1).timeout
		lazer.visible = false
		await get_tree().create_timer(0.1).timeout
