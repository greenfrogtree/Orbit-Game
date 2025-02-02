extends RayCast2D
var on = false
@export var lazer: Line2D
@export var particles: CPUParticles2D
@export var particles2: CPUParticles2D
@export var damagetick = 0.2
@export var damage = 35
@export var blink_noise: AudioStreamPlayer2D
@export var lazer_noise: AudioStreamPlayer2D
var damage_timer = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	damage_timer -= delta
	if is_colliding() and get_collider().is_in_group("player") and on:
		if damage_timer <= 0:
			get_collider().damage(damage)
			damage_timer = damagetick
	if is_colliding() and get_collider().is_in_group("shield") and get_collider().get_parent().value == 9 and on:
		end()
		get_collider().get_parent().shield_factor = 0
		get_collider().get_parent().get_parent().sounds[6].play2()
	#if on:
		#$CPUParticles2D.position = points[0]
		#$CPUParticles2D2.position = points[1]
	#else:
		#$CPUParticles2D.position = points[0]
		#$CPUParticles2D2.position = points[1]
func start():
	if lazer != null:
		particles.emitting = true
		particles2.emitting = true
	on = true
	await blink(3)
	lazer_noise.play()
	enabled = true
	print("blinking done")
	if lazer != null:
		lazer.visible = true
	#$CPUParticles2D.position = points[0]
	#$CPUParticles2D2.position = points[1]
	
func end():
	enabled = false
	if lazer != null:
		lazer.visible = false
	if particles != null:
		particles.emitting = false
		particles2.emitting = false
	on =false
func blink(num):
	for i in range(num):
		if !on:
			break
		lazer.visible = true
		blink_noise.play()
		await get_tree().create_timer(0.1).timeout
		lazer.visible = false
		await get_tree().create_timer(0.1).timeout

		
